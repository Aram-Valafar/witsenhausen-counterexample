import AnchorInvestment

/-! Second derivative and tangent debit for the local receiver penalty. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Past

def k (z : ℝ) := 0.37*Real.exp (-z/8)/Real.sqrt (1+z/4)
def ratio (z : ℝ) := -1/8-1/(2*(4+z))
def extra (z : ℝ) := 1/(2*(4+z)^2)
def halfRate (z : ℝ) := k z*(1+5*z*ratio z+2*z^2*(ratio z^2+extra z))
def rateK (r : ℝ) := (2*r+2*r^3*ratio (r^2))*k (r^2)

theorem k_deriv {z : ℝ} (n : 0 ≤ z) : HasDerivAt k (k z*ratio z) z := by
    have a := hasDerivAt_id' z
    have d := (a.neg.div_const 8).exp.const_mul 0.37
    have p : 0 < 1+z/4 := by positivity
    have b := ((a.div_const 4).const_add 1).sqrt p.ne'
    have q := Real.sqrt_pos.mpr p
    apply (d.div b q.ne').congr_deriv
    simp only [k,ratio,Pi.neg_apply]
    generalize h : Real.sqrt (1+z/4) = u at *
    have eq : u^2 = 1+z/4 := h ▸ Real.sq_sqrt p.le
    field_simp
    linear_combination 32 * eq

theorem ratio_deriv {z : ℝ} (n : 0 ≤ z) : HasDerivAt ratio (extra z) z := by
    have a := ((hasDerivAt_id' z).const_add 4).const_mul 2
    apply (((hasDerivAt_const z (1:ℝ)).div a (by positivity)).const_sub (-1/8)).congr_deriv
    unfold extra
    field_simp
    ring

theorem K_deriv (r : ℝ) : HasDerivAt K (rateK r) r := by
    have e : K = fun x => x^2*k (x^2) := by
        funext x
        unfold K k
        ring
    rw [e]
    have a := (hasDerivAt_id' r).pow 2
    apply (a.mul ((k_deriv (sq_nonneg r)).comp (h := fun x : ℝ => x^2) r a)).congr_deriv
    simp only [rateK,Pi.pow_apply,comp_apply]
    ring

theorem rateK_deriv (r : ℝ) : HasDerivAt rateK (2*halfRate (r^2)) r := by
    have a := hasDerivAt_id' r
    have b := a.pow 2
    have p := ((a.pow 3).const_mul 2).mul ((ratio_deriv (sq_nonneg r)).comp (h := fun x : ℝ => x^2) r b)
    apply (((a.const_mul 2).add p).mul ((k_deriv (sq_nonneg r)).comp (h := fun x : ℝ => x^2) r b)).congr_deriv
    simp only [halfRate,Pi.pow_apply,Pi.add_apply,Pi.mul_apply,comp_apply]
    ring

structure SlopeCells : Prop where
    near : ∀ r ∈ Icc (0:ℝ) 8, -0.23 ≤ halfRate (r^2)
    far : 0.37*Real.exp (-8)*64*1.25 < 0.23

theorem SlopeCells.lower (c : SlopeCells) (r : ℝ) : -0.23 ≤ halfRate (r^2) := by
    rcases le_or_gt |r| 8 with v|v
    · simpa only [sq_abs] using c.near |r| ⟨abs_nonneg _,v⟩
    let z := r^2
    have t : 64 < z := by unfold z; nlinarith [sq_abs r]
    have h : 0 ≤ z := sq_nonneg r
    have d : -1/4 ≤ ratio z := by
        unfold ratio
        have j : 1/(2*(4+z)) ≤ (1:ℝ)/8 := by gcongr; linarith
        linarith
    have e : z*Real.exp (-z/8) ≤ 64*Real.exp (-8) := by
        have a := Real.add_one_le_exp (z/8-8)
        have l : z ≤ 64*Real.exp (z/8-8) := by linarith
        apply (mul_le_mul_of_nonneg_right l (Real.exp_pos _).le).trans_eq
        rw [mul_assoc,← Real.exp_add,show z/8-8+ -z/8 = -8 by ring]
    have b : z*k z ≤ 0.37*64*Real.exp (-8) := by
        have f : k z ≤ 0.37*Real.exp (-z/8) :=
            div_le_self (by positivity) (Real.one_le_sqrt.mpr (by linarith))
        linarith only [mul_le_mul_of_nonneg_left f h,e]
    have g : -1.25*z ≤ 1+5*z*ratio z+2*z^2*(ratio z^2+extra z) := by
        have a : 0 ≤ extra z := by unfold extra; positivity
        linarith only [mul_le_mul_of_nonneg_left d h,
            mul_nonneg (sq_nonneg z) (add_nonneg (sq_nonneg (ratio z)) a)]
    have f : 0 ≤ k z := by unfold k; positivity
    change -0.23 ≤ k z*_
    linarith only [mul_le_mul_of_nonneg_left g f,b,c.far]

def corrected (r : ℝ) := K r + 0.23*r^2

theorem corrected_deriv (r : ℝ) : HasDerivAt corrected (rateK r+0.46*r) r := by
    apply ((K_deriv r).add (((hasDerivAt_id' r).pow 2).const_mul 0.23)).congr_deriv
    ring

theorem SlopeCells.convex (c : SlopeCells) : ConvexOn ℝ univ corrected := by
    have e : deriv corrected = fun r => rateK r+0.46*r :=
        funext fun r => (corrected_deriv r).deriv
    have f (r : ℝ) : HasDerivAt (deriv corrected) (2*halfRate (r^2)+0.46) r := by
        rw [e]
        apply ((rateK_deriv r).add ((hasDerivAt_id' r).const_mul 0.46)).congr_deriv
        ring
    apply convexOn_of_deriv2_nonneg' convex_univ
        (fun x _ => (corrected_deriv x).differentiableAt.differentiableWithinAt)
        (fun x _ => (f x).differentiableAt.differentiableWithinAt)
    intro x _
    change 0 ≤ deriv (deriv corrected) x
    rw [(f x).deriv]
    linarith only [c.lower x]

theorem SlopeCells.tangent (c : SlopeCells) (r t : ℝ) :
        K r-rateK r*t-0.23*t^2 ≤ K (r-t) := by
    rcases lt_trichotomy r (r-t) with h|h|h
    · have a := c.convex.le_slope_of_hasDerivAt (mem_univ _) (mem_univ _) h
          (corrected_deriv r)
      rw [slope_def_field,le_div_iff₀ (sub_pos.mpr h)] at a
      unfold corrected at a
      linarith only [a]
    · have e : t = 0 := by linarith
      simp [e]
    · have a := c.convex.slope_le_of_hasDerivAt (mem_univ _) (mem_univ _) h
          (corrected_deriv r)
      rw [slope_def_field,div_le_iff₀ (sub_pos.mpr h)] at a
      unfold corrected at a
      linarith only [a]

end Past

namespace Excess

def budgetAt (r : ℝ) := 2*0.08*(25/39)*r-r^2/25+0.23*r^2

def affordable (r z d v : ℝ) :=
    Past.J (d+v)+Past.K d ≤ 0.08*z*d+budgetAt r

namespace Current

variable {s g : ℝ → ℝ} {T a b ξ u r x : ℝ} (j : Current s g T a b ξ)
include j

theorem support (k : Past.AtomCells) (d : Past.PenaltyCells) (c : Past.SlopeCells)
        (p : b ≤ u) :
        Past.K (u-center s T) ≤ j.past.R g u + j.L + 0.23*stdev s T^2 := by
    let Y (x : ℝ) := s x-center s T
    have m := signal_lp j.facing T
    have z : Accounts (law T) Y 0 := ⟨(Moments.center_lp m _).integrable (by norm_num),
        Moments.centered (m.integrable (by norm_num))⟩
    have y : Accounts (law T) (fun x => Y x^2) (stdev s T^2) := by
        refine ⟨(Moments.center_lp m _).integrable_sq,?_⟩
        unfold Y center
        rw [stdev_sq,Moments.square m,sub_self,zero_pow (by decide : 2 ≠ 0),add_zero]
    let C := Past.K (u-center s T) - j.past.R g u
    have a : Accounts (law T) (fun _ => C) C := ⟨integrable_const _,Moments.constant _⟩
    have b : Accounts (law T) (fun x => j.past.R g (s x)) j.L := ⟨j.residual_int k,rfl⟩
    have e := a.compare ((b.add (y.scale 0.23)).add (z.scale (Past.rateK (u-center s T))))
        (by
            filter_upwards [above T] with x h
            have l := j.ready.local_pair p (j.next h) d j.facing.moderate
                (j.facing.retained_int T)
            have f := c.tangent (u-center s T) (Y x)
            rw [show u-center s T-Y x = u-s x by unfold Y; ring] at f
            unfold C
            linarith only [l,f])
    unfold C at e
    linarith only [e]

theorem price (k : Past.AtomCells) (d : Past.PenaltyCells) (c : Past.SlopeCells)
        (p : b ≤ u) (q : Best g x u) (h : stdev s T ≤ r) (w : r ≤ 25/39) :
        affordable r (x-mean T) (u-center s T) (center s T-ξ) := by
    have t := j.support k d c p
    have l := j.L_bound k h w
    have e := delta_le j.facing j.start
    unfold affordable budgetAt
    rw [sub_add_sub_cancel]
    linarith only [t,l,e,j.pointwise q,j.lower k p,h,pow_le_pow_left₀ (stdev_nn s T) h 2]

end Current
end Excess

end

end Witsenhausen.Anchor
