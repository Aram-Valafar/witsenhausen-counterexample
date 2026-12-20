import AnchorDiscrepancy

/-! The conditional budget from a constant-tail competitor, and its
pointwise consequence by comparison to a fresh draw. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T a b ξ x u : ℝ}

def center (s : ℝ → ℝ) (T : ℝ) := ∫ x, s x ∂law T
def stdev (s : ℝ → ℝ) (T : ℝ) := Real.sqrt (variance s (law T))
def delta (s : ℝ → ℝ) (T : ℝ) := 0.08*covariance id s (law T)

theorem center_ge (j : Edge s g T a b) : b ≤ center s T := by
    have t := integral_mono_ae (integrable_const b)
        ((signal_lp j.facing T).integrable (by norm_num)) ((above T).mono fun _ => j.next)
    rwa [Moments.constant] at t

theorem stdev_nn (s : ℝ → ℝ) (T : ℝ) : 0 ≤ stdev s T := Real.sqrt_nonneg _

theorem stdev_sq (s : ℝ → ℝ) (T : ℝ) : stdev s T ^ 2 = variance s (law T) :=
    Real.sq_sqrt (variance_nonneg _ _)

theorem delta_le (w : Facing s g) (h : 39 < T) :
        delta s T ≤ 0.08*(25/39)*stdev s T := by
    unfold delta
    rw [mul_assoc]
    apply mul_le_mul_of_nonneg_left _ (by norm_num)
    apply (Moments.covariance_bound (id_lp T) (signal_lp w T)).trans
    exact mul_le_mul_of_nonneg_right ((deviates (show 0 < T by linarith)).trans
        (by gcongr : (25:ℝ)/T ≤ 25/39)) (stdev_nn _ _)

structure Current (s g : ℝ → ℝ) (T a b ξ : ℝ) : Prop extends Edge s g T a b where
    start : 39 < T
    ready : (facing.past T).Ready a b
    contact : (facing.past T).Contact b (mean T) ξ
    scalar : T+3.15 ≤ ξ

namespace Current

variable (j : Current s g T a b ξ)

def regret (u : ℝ) :=
    j.past.objective (mean T) u + j.past.R g u - j.past.objective (mean T) ξ

def L := ∫ x, j.past.R g (s x) ∂law T

include j

theorem large : 2.5 ≤ ξ-mean T := by
    have p : 0 < T := by linarith only [j.start]
    have h : (25:ℝ)/T ≤ 25/39 := by gcongr; exact j.start.le
    linarith only [mean_le p,h,j.scalar]

theorem lower (k : Past.AtomCells) (p : b ≤ u) :
        Past.J (u-ξ) + j.past.R g u ≤ j.regret u := by
    unfold regret
    linarith only [j.contact.growth j.ready k j.large p]

theorem lower_sq (k : Past.AtomCells) (p : b ≤ u) :
        (u-ξ)^2/25 + j.past.R g u ≤ j.regret u := by
    have h := j.lower k p
    unfold Past.J at h
    linarith only [h,Past.remainder_nn (u-ξ)]

theorem regret_eq (x u : ℝ) :
        j.regret u = conditional g x u + j.past.C g -
            ((ξ-x)^2/25+j.past.A ξ) + 0.08*((x-mean T)*(u-ξ)) := by
    have h : j.past.A u + j.past.R g u = j.past.C g + risk g u := j.facing.identity T u
    unfold regret conditional Past.objective
    linarith only [h]

theorem budget : Integrable (fun x => j.regret (s x)) (law T) ∧
        (∫ x, j.regret (s x) ∂law T) ≤ delta s T := by
    let m := law T
    let P := j.past
    have e := j.facing.envelope_int T
    have r : Integrable (fun x => (ξ-x)^2/25) m :=
        moderate T (((moderate_const ξ).sub moderate_id).sq.div_const 25)
    have t : Integrable (fun x => (x-mean T)*(s x-ξ)) m :=
        (Moments.center_lp (id_lp T) (mean T)).integrable_mul
            (Moments.center_lp (signal_lp j.facing T) ξ)
    have f : Integrable (fun x => envelope s g x + P.C g) m :=
        e.add (integrable_const _)
    have p : Integrable (fun x => (ξ-x)^2/25 + P.A ξ) m :=
        r.add (integrable_const _)
    have q : Integrable (fun x => envelope s g x + P.C g - ((ξ-x)^2/25 + P.A ξ)) m :=
        f.sub p
    have h : (fun x => j.regret (s x)) = fun x =>
            envelope s g x + P.C g - ((ξ-x)^2/25+P.A ξ) + 0.08*((x-mean T)*(s x-ξ)) :=
        funext fun _ => j.regret_eq _ _
    have c : (∫ x, (x-mean T)*(s x-ξ) ∂m) = covariance id s m := by
        have i := Moments.center_lp (id_lp T) (mean T)
        have y : Integrable (fun x => x-mean T) m := i.integrable (by norm_num)
        have v : Integrable (fun x => (x-mean T)*(s x-center s T)) m :=
            i.integrable_mul (Moments.center_lp (signal_lp j.facing T) _)
        have z : (∫ x, x-mean T ∂m) = 0 :=
            Moments.centered (moderate T moderate_id)
        have r₁ (x : ℝ) : (x-mean T)*(s x-ξ) =
                (x-mean T)*(s x-center s T)+(x-mean T)*(center s T-ξ) := by ring
        simp_rw [r₁]
        rw [integral_add v (y.mul_const _),integral_mul_const,z,zero_mul,add_zero]
        rfl
    rw [h]
    refine ⟨q.add (t.const_mul _),?_⟩
    change (∫ x, _ ∂m) ≤ _
    rw [integral_add q (t.const_mul _),integral_sub f p,integral_add e (integrable_const _),
        integral_add r (integrable_const _),Moments.constant,Moments.constant,integral_const_mul,c]
    exact add_le_of_nonpos_left (sub_nonpos.mpr (j.facing.replace_tail T ξ))

theorem pointwise (h : Best g x u) :
        j.regret u ≤ 0.08*(x-mean T)*(u-center s T) + delta s T := by
    have q (v : ℝ) : j.regret u ≤ j.regret v + 0.08*(x-mean T)*(u-v) := by
        rw [j.regret_eq x u,j.regret_eq x v]
        linarith only [h v]
    have i := (signal_lp j.facing T).integrable (by norm_num)
    have t : Integrable (fun v => u-s v) (law T) := (integrable_const _).sub i
    have e := integral_mono (integrable_const _) (j.budget.1.add (t.const_mul _))
        (fun v => q (s v))
    simp only [Pi.add_apply] at e
    rw [Moments.constant,integral_add j.budget.1 (t.const_mul _),integral_const_mul,
        integral_sub (integrable_const _) i,Moments.constant] at e
    exact e.trans (by rw [add_comm];exact add_le_add le_rfl j.budget.2)

theorem residual_int (k : Past.AtomCells) :
        Integrable (fun x => j.past.R g (s x)) (law T) := by
    have c : Continuous (j.past.R g) := by
        have e : j.past.R g = fun u => j.past.C g + risk g u - j.past.A u := by
            funext u
            have h : j.past.A u+j.past.R g u = j.past.C g+risk g u := j.facing.identity T u
            linarith
        rw [e]
        have m := (risk_differentiable j.facing.moderate).continuous
        have v : Continuous j.past.A := continuous_iff_continuousAt.mpr
            fun u => (j.past.deriv_A u).continuousAt
        fun_prop
    apply j.budget.1.mono' (c.measurable.comp j.facing.measurable).aestronglyMeasurable
    filter_upwards [above T] with x h
    rw [Real.norm_eq_abs,comp_apply,abs_of_nonneg (j.past.R_nn _ _)]
    exact (le_add_of_nonneg_left (by positivity : 0 ≤ (s x-ξ)^2/25)).trans
        (j.lower_sq k (j.next h))

theorem movement (k : Past.AtomCells) :
        (stdev s T^2 + (center s T-ξ)^2)/25 + j.L ≤ delta s T := by
    have p : Integrable (fun x => (s x-ξ)^2) (law T) :=
        (Moments.center_lp (signal_lp j.facing T) ξ).integrable_sq
    have h := integral_mono_ae ((p.div_const 25).add (j.residual_int k)) j.budget.1
        ((above T).mono fun _ t => j.lower_sq k (j.next t))
    simp only [Pi.add_apply] at h
    rw [integral_add (p.div_const _) (j.residual_int k),integral_div,
        Moments.square (signal_lp j.facing T)] at h
    rw [stdev_sq]
    exact h.trans j.budget.2

theorem L_bound (k : Past.AtomCells) {r : ℝ} (hr : stdev s T ≤ r) (e : r ≤ 25/39) :
        j.L ≤ 0.08*(25/39)*r-r^2/25 := by
    have t := (j.movement k).trans (delta_le j.facing j.start)
    linarith only [t,sq_nonneg (center s T-ξ),
        mul_nonneg (sub_nonneg.mpr hr) (sub_nonneg.mpr e),sq_nonneg (r-stdev s T)]

end Current
end Excess

end

end Witsenhausen.Anchor
