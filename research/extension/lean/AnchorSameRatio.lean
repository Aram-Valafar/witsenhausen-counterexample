import AnchorSamePrice

/-! Transfer of the checked observation integrals to a bounded law with
an arbitrary within-band distribution. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

def ratioW (A : Cloud) (y : ℝ) := A.mass * A.invW y / upperW y

theorem upperW_pos (y : ℝ) : 0 < upperW y := Real.exp_pos _

theorem ratioW_deriv (A : Cloud) (y : ℝ) :
        HasDerivAt A.ratioW (-(A.predict y+0.362)*A.ratioW y) y := by
    have d : HasDerivAt upperW (0.362*upperW y) y := by
        apply ((((hasDerivAt_id' y).const_mul 0.362).add_const (0.362^2/2)).exp).congr_deriv
        simp [upperW,mul_comm]
    apply (((A.invW_deriv y).const_mul A.mass).div d (upperW_pos y).ne').congr_deriv
    unfold ratioW
    have := (upperW_pos y).ne'
    field_simp
    ring

theorem ratioW_pos (A : Cloud) (y : ℝ) : 0 < A.ratioW y :=
    div_pos (mul_pos A.mass_pos (A.invW_pos _)) (upperW_pos _)

theorem ratioW_cont (A : Cloud) : Continuous A.ratioW :=
    continuous_iff_continuousAt.mpr fun y => (A.ratioW_deriv y).continuousAt

theorem pane_cont (t d : ℝ) : Continuous (fun y => upperW y * pane t d y) := by
    unfold pane mainPart gainPart lossPart logistic signalFloor upperW
    fun_prop (disch := intros; positivity)

def correction (A B : Cloud) (b y : ℝ) :=
    A.mass*A.invW y * difference b y (A.share B y) (A.second y) (B.second y)

namespace Same

variable {A B : Cloud} {l r u v b t : ℝ} (s : Same A B l r u v b)
include s

theorem ratio_antitone : AntitoneOn A.ratioW (Icc 0 8) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _) A.ratioW_cont.continuousOn
        (fun y _ => (A.ratioW_deriv y).differentiableAt.differentiableWithinAt)
    intro y _
    rw [(A.ratioW_deriv y).deriv]
    exact mul_nonpos_of_nonpos_of_nonneg (by linarith [s.basic.1,(s.left.predict y).1])
        (A.ratioW_pos y).le

theorem inv_max (y : ℝ) : A.mass*A.invW y ≤ upperW |y| := by
    have low : A.mass * (upperW |y|)⁻¹ ≤ A.weight y := by
        rw [← integral_const_mass,weight_eq]
        apply integral_mono_ae (integrable_const _) (s.left.integrable (by unfold tilt; fun_prop))
        filter_upwards [s.left.bound] with a ha
        rw [upperW,← Real.exp_neg,tilt,Real.exp_le_exp]
        have w : |a| ≤ 0.362 :=
            abs_le.mpr ⟨s.basic.1.trans ha.1,ha.2.trans s.basic.2.1⟩
        have k := mul_le_mul_of_nonneg_right w (abs_nonneg y)
        rw [← abs_mul] at k
        have j := pow_le_pow_left₀ (abs_nonneg _) w 2
        rw [sq_abs] at j
        linarith [neg_le_abs (a*y)]
    rw [invW,← div_eq_mul_inv,div_le_iff₀ (A.weight_pos y)]
    rw [← div_eq_mul_inv,div_le_iff₀ (upperW_pos _)] at low
    rwa [mul_comm (upperW _)]

theorem ratio_le {y : ℝ} (p : 0 ≤ y) : A.ratioW y ≤ 1 := by
    rw [ratioW,div_le_one (upperW_pos _)]
    simpa only [abs_of_nonneg p] using s.inv_max y

theorem pane_le (p : A.odds B t = 0) (y : ℝ) :
        A.ratioW y * (upperW y * pane t (B.predict t-A.predict t) y) ≤
        A.correction B b y := by
    let d := B.predict t-A.predict t
    have low := s.log_low t y
    have high := s.log_high t y
    rw [p,zero_add,mul_comm (y-t) (B.predict _-A.predict _)] at low high
    have j : signalFloor t d y ≤ B.predict y := by
        have z := (s.left.predict t).1
        refine max_le (s.basic.2.2.2.1.trans (s.right.predict y).1) ?_
        unfold d
        linarith [s.basic.1,s.right.step s.zone.right t y]
    have k := pow_le_pow_left₀ (show 0 ≤ signalFloor t d y by
        unfold signalFloor; exact le_trans (by norm_num : (0:ℝ) ≤ 5.125) (le_max_left _ _)) j 2
    have q : signalFloor t d y^2 ≤ B.second y := by
        have g := B.spread_nn y
        unfold spread at g
        linarith
    rw [ratioW,← mul_assoc,div_mul_cancel₀ _ (upperW_pos y).ne',correction]
    apply mul_le_mul_of_nonneg_left _ (mul_pos A.mass_pos (A.invW_pos y)).le
    obtain ⟨e,f⟩ := s.second_bounds y
    refine pane_lower s.basic.2.2.2.2.2 ⟨(A.share_pos B y).le,A.share_le B y⟩ e f ?_ ?_ q
    · rw [share_eq]
      exact logistic_mono low
    · rw [share_eq]
      exact logistic_mono high

theorem outside (p : A.odds B t = 0) (k : 1.57 ≤ t) (y : ℝ) :
        -shell y ≤ A.correction B b y := by
    obtain ⟨e,f⟩ := s.second_bounds y
    have j := difference_debit s.basic.2.2.2.2.2
        ⟨(A.share_pos B y).le,A.share_le B y⟩ e f (y := y)
    have w := mul_pos A.mass_pos (A.invW_pos y)
    unfold correction
    refine le_trans ?_ (mul_le_mul_of_nonneg_left j w.le)
    unfold shell
    dsimp only
    rw [mul_neg,neg_le_neg_iff,← mul_assoc]
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    have o := s.inv_max y
    split
    next hn =>
        rw [abs_of_neg hn,upperW] at o
        refine le_trans (mul_le_mul o (s.share_bound p y).2
            (A.share_pos _ _).le (Real.exp_pos _).le) ?_
        rw [← Real.exp_add, Real.exp_le_exp]
        have g := mul_le_mul_of_nonpos_right s.zone.gap (by linarith : y-t ≤ 0)
        linarith [min_le_left ((u-r)*(y-t)) (0:ℝ)]
    next hn =>
        rw [abs_of_nonneg (le_of_not_gt hn)] at o
        exact (mul_le_of_le_one_right w.le (A.share_le B y)).trans o

end Same

end Cloud

end

end Witsenhausen.Anchor
