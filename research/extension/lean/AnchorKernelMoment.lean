import AnchorKernel

/-! One Gaussian integration by parts gives the moment form of the
interaction kernel. All terms paired with an inverse likelihood have
integrable majorants on the whole observation line. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

theorem Moderate.div_const {f : ℝ → ℝ} (h : Moderate f) (t : ℝ) :
        Moderate (fun x => f x / t) := by
    simp only [div_eq_mul_inv]
    exact h.mul (moderate_const _)

namespace Cloud

def bare (b y g : ℝ) := (1-b^2-y*g)^2 - b^2*(y+g)^2

def moment (b y U : ℝ) :=
    b^4 - 1.5*b^2*(1+y^2) + (y^4-y^2)/2 + (y^2-b^2)*U/2

def primitive (b y g : ℝ) := (y^2-b^2)*(g-y)/2 - y

def primitiveSlope (b y g v : ℝ) := (2*y*(g-y) + (y^2-b^2)*(v-1))/2-1

def drift (A : Cloud) (p q : ℝ → ℝ) (y : ℝ) := ((y+A.predict y)*p y - q y) * A.invW y

variable {A : Cloud} {l r : ℝ} {f g : ℝ → ℝ}

theorem Within.drift_zero (w : A.Within l r) (p : Moderate f) (q : Moderate g)
        (d : ∀ y, HasDerivAt f (g y) y) :
        Integrable (A.drift f g) noise ∧ (∫ y, A.drift f g y ∂noise) = 0 := by
    let P (y : ℝ) := f y*A.invW y
    let Q (y : ℝ) := g y*A.invW y + f y * -(A.predict y * A.invW y)
    have m : Moderate P := p.mul w.inv_bound
    have n : Moderate Q := (q.mul w.inv_bound).add
        (p.mul (w.bounded_predict.mul w.inv_bound).neg)
    have e : A.drift f g = fun y => y*P y-Q y := by
        ext y
        unfold P Q drift
        ring
    have h : ∀ y, HasDerivAt P (Q y) y := fun y => (d y).mul (A.invW_deriv y)
    rw [e]
    have i := (moderate_id.mul m).integrable 0 1
    have j := n.integrable 0 1
    exact ⟨i.sub' j,by rw [integral_sub i j,stein m n h,sub_self]⟩

theorem Within.bare_mod (w : A.Within l r) (b : ℝ) :
        Moderate (fun y => bare b y (A.predict y) * A.invW y) :=
    (((moderate_const (1-b^2)).sub (moderate_id.mul w.bounded_predict)).sq.sub
        ((moderate_const _).mul (moderate_id.add w.bounded_predict).sq)).mul w.inv_bound

theorem kernel_bare (A : Cloud) (b : ℝ) :
        A.kernel (-b) b = Real.exp (-(b^2)) *
            ∫ y, bare b y (A.predict y) * A.invW y ∂noise := by
    rw [kernel,← integral_const_mul]
    apply integral_congr_ae
    filter_upwards with y
    have z : tilt (-b) y * tilt b y = Real.exp (-(b^2)) := by
        rw [tilt,tilt,← Real.exp_add]
        congr 1
        ring
    rw [← z,product,score,score,bare]
    ring

theorem Within.moment_form (w : A.Within l r) (b : ℝ) :
        Integrable (fun y => moment b y (A.second y)*A.invW y) noise ∧
        A.kernel (-b) b = Real.exp (-(b^2)) *
            ∫ y, moment b y (A.second y)*A.invW y ∂noise := by
    let f (y : ℝ) := primitive b y (A.predict y)
    let q (y : ℝ) := primitiveSlope b y (A.predict y) (A.spread y)
    have M := (moderate_pow 2).sub (moderate_const (b^2))
    have N := w.bounded_predict.sub moderate_id
    have p : Moderate f := ((M.mul N).div_const 2).sub moderate_id
    have t : Moderate q := (((((moderate_const 2).mul moderate_id).mul N).add
        (M.mul (w.bounded_spread.sub (moderate_const 1)))).div_const 2).sub (moderate_const 1)
    have d (y : ℝ) : HasDerivAt f (q y) y := by
        have j := hasDerivAt_id' y
        have h := ((j.pow 2).sub_const (b^2)).mul ((A.predict_deriv y).sub j)
        apply ((h.div_const 2).sub j).congr_deriv
        norm_num [q,primitiveSlope]
    obtain ⟨i,h⟩ := w.drift_zero p t d
    have e : (fun y => moment b y (A.second y)*A.invW y) =
            fun y => bare b y (A.predict y)*A.invW y - A.drift f q y := by
        ext y
        unfold moment bare drift f q primitive primitiveSlope Cloud.spread
        ring
    rw [e]
    have j := (w.bare_mod b).integrable 0 1
    refine ⟨j.sub' i,?_⟩
    rw [integral_sub j i,h,sub_zero]
    exact A.kernel_bare b

end Cloud

end

end Witsenhausen.Anchor
