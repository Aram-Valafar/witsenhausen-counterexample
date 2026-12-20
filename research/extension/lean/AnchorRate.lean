import AnchorWeights

/-! The derivative of a finite posterior. A simultaneous translation of
all the atoms cancels in the frame of a moving test atom. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Weights

variable {ι : Type} [Fintype ι] [Nonempty ι] (m : Weights ι)

def move (a v : ι → ℝ) (t : ℝ) (i : ι) := a i + t*v i

omit [Fintype ι] [Nonempty ι] in
theorem move_deriv (a v : ι → ℝ) (t : ℝ) (i : ι) :
        HasDerivAt (fun u => move a v u i) (v i) t := by
    simpa only [one_mul] using ((hasDerivAt_id' t).mul_const (v i)).const_add (a i)

def rate (x v : ι → ℝ) (y : ℝ) :=
    (∑ i, m.w i * v i * (m.cloud x).score (x i) y) * (m.cloud x).invW y

theorem den_deriv {x : ℝ → ι → ℝ} {v : ι → ℝ} {t : ℝ}
        (d : ∀ i, HasDerivAt (fun u => x u i) (v i) t) (y : ℝ) :
        HasDerivAt (fun u => (m.cloud (x u)).weight y)
            (∑ i, m.w i*((y-x t i)*tilt (x t i) y*v i)) t := by
    simp_rw [weight]
    exact HasDerivAt.fun_sum (fun i _ =>
        (((tilt_derivative _ y).comp t (d i))).const_mul (m.w i))

theorem predict_rate {x : ℝ → ι → ℝ} {v : ι → ℝ} {t : ℝ}
        (d : ∀ i, HasDerivAt (fun u => x u i) (v i) t) (y : ℝ) :
        HasDerivAt (fun u => (m.cloud (x u)).predict y) (m.rate (x t) v y) t := by
    let p (u : ℝ) := (m.cloud (x u)).weight y
    let n (u : ℝ) := ∑ i, m.w i * (x u i * tilt (x u i) y)
    let D (i : ι) := (y-x t i)*tilt (x t i) y*v i
    let t' := ∑ i, m.w i*(v i*tilt (x t i) y+x t i*D i)
    let p' := ∑ i, m.w i*D i
    have a : HasDerivAt n t' t := HasDerivAt.fun_sum fun i _ =>
        ((d i).mul ((tilt_derivative _ y).comp t (d i))).const_mul (m.w i)
    have b : HasDerivAt p p' t := m.den_deriv d y
    have z : (fun u => (m.cloud (x u)).predict y) = fun u => n u/p u := by
        ext u
        rw [eq_div_iff ((m.cloud _).weight_pos _).ne',mul_comm]
        exact m.first _ _
    rw [z]
    apply (a.div b ((m.cloud _).weight_pos _).ne').congr_deriv
    let g := (m.cloud (x t)).predict y
    have j : n t = p t*g := (m.first _ _).symm
    have o : t' - g*p' =
            ∑ i, m.w i * v i * (m.cloud (x t)).score (x t i) y := by
        unfold t' p'
        rw [Finset.mul_sum,← Finset.sum_sub_distrib]
        apply Finset.sum_congr rfl
        intro i _
        unfold D Cloud.score g
        ring
    have p0 : 0 < p t := (m.cloud _).weight_pos _
    rw [rate,← o,j]
    change _ = _ * (p t)⁻¹
    field_simp

theorem score_ratio (A : Cloud) (x y a : ℝ) :
        (A.rebase a).score (x-a) y * (A.rebase a).invW y =
        A.score x (a+y)*A.invW (a+y) := by
    have w : phi y = phi (a+y)*tilt a (a+y) := by
        rw [← phi_tilt,add_sub_cancel_left]
    have t : tilt (x-a) y = tilt x (a+y) / tilt a (a+y) :=
        (eq_div_iff (tilt_pos _ _).ne').mpr (Cloud.tilt_shift a x y)
    simp only [Cloud.score,Cloud.predict_rebase,err,Cloud.invW,Cloud.weight,Cloud.den_rebase,t]
    rw [w,show y-(x-a) = a+y-x by ring,sub_sub_sub_cancel_right]
    have := (tilt_pos a (a+y)).ne'
    field_simp

theorem moving_error (a v : ι → ℝ) (t z : ℝ) (i : ι) :
        HasDerivAt (fun u => err (m.cloud (move a v u)).predict (move a v u i) z)
            (m.rate (move a v t) (fun j => v j-v i) (move a v t i+z)) t := by
    let x (u : ℝ) (j : ι) := move a v u j - move a v u i
    have d (j : ι) : HasDerivAt (fun u => x u j) (v j-v i) t :=
        (move_deriv a v t j).sub (move_deriv a v t i)
    have k : (fun u => err (m.cloud (move a v u)).predict (move a v u i) z) =
            fun u => (m.cloud (x u)).predict z := by
        ext u
        unfold x
        rw [← rebase,Cloud.predict_rebase]
    rw [k]
    apply (m.predict_rate d z).congr_deriv
    unfold rate x
    rw [← rebase,Finset.sum_mul,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j _
    rw [mul_assoc,score_ratio,mul_assoc (m.w j * _)]

end Weights

end

end Witsenhausen.Anchor
