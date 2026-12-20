import AnchorExcess
import AnchorOrdered

/-! Separate and common receivers for an insertion. Express the retained
decoder penalty once, independently of the inserted action. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g f : ℝ → ℝ} {T : ℝ}

theorem observation_integral (u : ℝ) (f : ℝ → ℝ) :
        (∫ y, tilt u y*f y ∂noise) = ∫ y, phi (y-u)*f y := by
    rw [noise,integral_gaussianReal_eq_integral_smul one_ne_zero]
    simp only [smul_eq_mul,phi_tilt u,← mul_assoc]
    rfl

theorem cost_observation (m : Moderate g) (u : ℝ) :
        Integrable (fun y => phi (y-u)*(g y-u)^2) volume ∧
        risk g u = ∫ y, phi (y-u)*(g y-u)^2 := by
    have h := (m.sub (moderate_const u)).sq
    constructor
    · have t := pdf_integrable one_ne_zero (((moderate_tilt u).mul h).integrable 0 1)
      simp only [phi_tilt u,mul_assoc]
      exact t
    rw [← observation_integral]
    have t := smooth_eq h.measurable u
    unfold smooth at t
    simp_rw [mul_comm _ (tilt u _)] at t
    exact t.symm

namespace Past

variable (P : Past)

def intensity (u y : ℝ) := P.combined u y/P.mass
def loss (u y : ℝ) := phi (y-u) * P.unit u y
def retained (g : ℝ → ℝ) (y : ℝ) := P.old.den y/P.mass*(g y-P.old.predict y)^2
def residual (g : ℝ → ℝ) (u y : ℝ) := P.intensity u y * (g y-P.pred u y)^2
def C (g : ℝ → ℝ) := ∫ y, P.retained g y
def R (g : ℝ → ℝ) (u : ℝ) := ∫ y, P.residual g u y

theorem intensity_pos (u y : ℝ) : 0 < P.intensity u y := div_pos (P.positive _ _) P.pos

theorem intensity_eq (u y : ℝ) : P.intensity u y = P.old.den y/P.mass + phi (y-u) := by
    rw [intensity,combined,add_div,mul_div_cancel_left₀ _ P.pos.ne']

theorem retained_nn (g : ℝ → ℝ) (y : ℝ) : 0 ≤ P.retained g y :=
    mul_nonneg (div_pos (P.old.den_pos _) P.pos).le (sq_nonneg _)

theorem residual_nn (g : ℝ → ℝ) (u y : ℝ) : 0 ≤ P.residual g u y :=
    mul_nonneg (P.intensity_pos _ _).le (sq_nonneg _)

theorem C_nn (g : ℝ → ℝ) : 0 ≤ P.C g := integral_nonneg (P.retained_nn g)

theorem R_nn (g : ℝ → ℝ) (u : ℝ) : 0 ≤ P.R g u := integral_nonneg (P.residual_nn g u)

theorem loss_nn (u y : ℝ) : 0 ≤ P.loss u y :=
    mul_nonneg (phi_pos _).le (mul_nonneg (P.share_bounds _ _).1.le (sq_nonneg _))

theorem loss_int (u : ℝ) : Integrable (P.loss u) volume := by
    have k := pdf_integrable one_ne_zero ((Controlled.gaussian.mul P.unit_bound).integrable u)
    unfold loss
    simp only [phi_tilt u,mul_assoc]
    exact k

theorem loss_total (u : ℝ) : P.A u = ∫ y, P.loss u y := observation_integral u _

theorem identity (g : ℝ → ℝ) (u y : ℝ) :
        P.loss u y + P.residual g u y = P.retained g y + phi (y-u)*(g y-u)^2 := by
    unfold loss unit residual retained intensity pred
    have p := P.pos.ne'
    have q := P.weight u y
    unfold combined at q ⊢
    field_simp
    linear_combination
        (2*(g y-u)*(u-P.old.predict y)+(1+P.share u y)*(u-P.old.predict y)^2)*q

theorem loss_pred (u y : ℝ) :
        P.old.den y*(P.pred u y-P.old.predict y)^2 +
            P.mass*(phi (y-u)*(P.pred u y-u)^2) = P.mass*P.loss u y := by
    have e := P.identity (P.pred u) u y
    simp only [residual,sub_self,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow,
        mul_zero,add_zero,retained] at e
    rw [e,mul_add,← mul_assoc _ (_ / _),mul_div_cancel₀ _ P.pos.ne']

theorem residual_int (m : Moderate g) (i : Integrable (P.retained g) volume) (u : ℝ) :
        Integrable (P.residual g u) volume := by
    have j := ((cost_observation m u).1.add i).sub (P.loss_int u)
    refine j.congr (.of_forall fun y => ?_)
    simp only [Pi.add_apply,Pi.sub_apply]
    linarith only [P.identity g u y]

theorem common (m : Moderate g) (i : Integrable (P.retained g) volume) (u : ℝ) :
        P.A u + P.R g u = P.C g + risk g u := by
    rw [loss_total,R,C,(cost_observation m u).2,
        ← integral_add (P.loss_int _) (P.residual_int m i _),
        ← integral_add i (cost_observation m u).1]
    exact integral_congr_ae (.of_forall (P.identity g u))

end Past

namespace Facing

variable (w : Facing s g)

theorem retained_int (T : ℝ) : Integrable ((w.past T).retained g) volume := by
    let P := w.past T
    have m : Measurable (P.retained g) := by
        have := w.moderate.measurable
        unfold Past.retained
        fun_prop
    have j : (∫⁻ y, portion (Iio T) s g y) ≠ ⊤ := by
        have e := w.finite
        rw [expense_split w.measurable w.moderate.measurable T] at e
        exact ne_top_of_le_ne_top e ((le_add_left le_rfl).trans (le_add_right le_rfl))
    have h : (∫⁻ y, ENNReal.ofReal (P.retained g y)) ≤
            ENNReal.ofReal P.mass⁻¹ * ∫⁻ y, portion (Iio T) s g y := by
        rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        apply lintegral_mono
        intro y
        dsimp only
        rw [portion_eq w.measurable w.square,point_square w.measurable,
            ← ENNReal.ofReal_mul (inv_nonneg.mpr P.pos.le)]
        apply ENNReal.ofReal_le_ofReal
        change P.old.den y / P.mass * (g y-P.old.predict y)^2 ≤ P.mass⁻¹ *
            (P.old.den y*P.old.spread y + P.old.den y*(g y-P.old.predict y)^2)
        rw [div_eq_inv_mul,mul_assoc]
        exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_left
            (mul_nonneg (P.old.den_pos _).le (P.old.spread_nn _))) (inv_nonneg.mpr P.pos.le)
    exact ⟨m.aestronglyMeasurable,(hasFiniteIntegral_iff_ofReal
        (.of_forall (P.retained_nn g))).mpr (h.trans_lt
            (lt_top_iff_ne_top.mpr (ENNReal.mul_ne_top ENNReal.ofReal_ne_top j)))⟩

theorem identity (T u : ℝ) : (w.past T).A u + (w.past T).R g u =
        (w.past T).C g + risk g u := (w.past T).common w.moderate (w.retained_int T) u

theorem insert_one (T u y : ℝ) :
        let P := w.past T
        let i : Insertion := ⟨T,u,u⟩
        portion univ (i.replace s) (P.pred u) y +
            ENNReal.ofReal (P.mass*P.retained g y) ≤
        portion (Iio T) s g y + testCharge g u 0 y + ENNReal.ofReal (P.mass*P.loss u y) := by
    intro P i
    let v := P.pred u y
    have r := likelihoodLoss_integrable (i.measurable w.measurable)
        (i.square w.measurable w.square) y v
    have l : (∫ x in Iio T, likelihoodLoss (i.replace s) y v x ∂source) =
            ∫ x in Iio T, likelihoodLoss s y v x ∂source := by
        apply setIntegral_congr_fun measurableSet_Iio
        intro x hx
        simp only [likelihoodLoss,Insertion.replace,if_pos (show x < i.cut from hx)]
    have h : (∫ x in Ioi T, likelihoodLoss (i.replace s) y v x ∂source) =
            P.mass*(phi (y-u)*(v-u)^2) := by
        have e (x : ℝ) (hx : x ∈ Ioi T) : likelihoodLoss (i.replace s) y v x =
                phi (y-u)*(v-u)^2 := by
            simp [likelihoodLoss,i,Insertion.replace,Insertion.send,(mem_Ioi.mp hx).not_gt]
        rw [setIntegral_congr_fun measurableSet_Ioi e,setIntegral_const,smul_eq_mul]
        rfl
    rw [portion_eq (i.measurable w.measurable) (i.square w.measurable w.square),
        Measure.restrict_univ,portion_eq w.measurable w.square,testCharge,ENNReal.ofReal_zero,
        zero_mul,add_zero,← ENNReal.ofReal_add
            (integral_nonneg (likelihoodLoss_nonneg _ _ _))
            (mul_nonneg P.pos.le (P.retained_nn _ _)),
        ← ENNReal.ofReal_add (integral_nonneg (likelihoodLoss_nonneg _ _ _))
            (mul_nonneg P.pos.le (P.loss_nn _ _))]
    apply ENNReal.ofReal_le_ofReal
    conv_lhs => lhs; rw [← source_split T,integral_add_measure r.integrableOn r.integrableOn,l,h]
    rw [point_square w.measurable,point_square w.measurable]
    change P.old.den y*P.old.spread y+P.old.den y*(v-P.old.predict y)^2+
        P.mass*(phi (y-u)*(v-u)^2)+P.mass*(P.old.den y/P.mass*(g y-P.old.predict y)^2) ≤
        P.old.den y*P.old.spread y+P.old.den y*(g y-P.old.predict y)^2+P.mass*P.loss u y
    rw [← mul_assoc _ (_ / _),mul_div_cancel₀ _ P.pos.ne']
    unfold v
    linarith only [P.loss_pred u y]

include w in
theorem envelope_int (T : ℝ) : Integrable (envelope s g) (Excess.law T) :=
    Excess.integrable T (cost_real w.measurable w.moderate w.finite).1

theorem replace_tail (T u : ℝ) :
        let P := w.past T
        (∫ x, envelope s g x ∂Excess.law T) + P.C g ≤
            (∫ x, (u-x)^2/25 ∂Excess.law T) + P.A u := by
    intro P
    let i : Insertion := ⟨T,u,u⟩
    have y := w.test (t := i.replace s) (j := P.pred u)
        (L := fun y => ENNReal.ofReal (P.mass*P.retained g y))
        (U := fun y => ENNReal.ofReal (P.mass*P.loss u y))
        (i.measurable w.measurable) (P.pred_cont u).measurable
        (b := T) (fun x hx => if_pos hx) (fun y => w.insert_one T u y)
    have tr : travel (Ioi T) (i.replace s) = ∫⁻ x in Ioi T, ENNReal.ofReal ((u-x)^2/25) ∂source := by
        rw [i.travel_eq]
        simp [travel,i,Insertion.send]
    have e : Integrable (fun x => (u-x)^2/25) source :=
        (((moderate_const u).sub moderate_id).sq.div_const 25).integrable 0 25
    have old := (cost_real w.measurable w.moderate w.finite).1
    simp_rw [show ∀ x, lossAt s g x = ENNReal.ofReal (envelope s g x) from
        fun x => loss_eq w.moderate s x] at y
    rw [ENNReal.ofReal_zero,zero_mul,add_zero,tr,
        ← ofReal_integral_eq_lintegral_ofReal old.restrict (.of_forall (envelope_nn _ _)),
        ← ofReal_integral_eq_lintegral_ofReal ((w.retained_int T).const_mul P.mass)
            (.of_forall fun _ => mul_nonneg P.pos.le (P.retained_nn _ _)),
        ← ofReal_integral_eq_lintegral_ofReal e.restrict (.of_forall fun _ => by positivity),
        ← ofReal_integral_eq_lintegral_ofReal ((P.loss_int u).const_mul P.mass)
            (.of_forall fun _ => mul_nonneg P.pos.le (P.loss_nn _ _)),
        ← ENNReal.ofReal_add (integral_nonneg (envelope_nn _ _))
            (integral_nonneg fun _ => mul_nonneg P.pos.le (P.retained_nn _ _)),
        ← ENNReal.ofReal_add (integral_nonneg fun _ => by positivity)
            (integral_nonneg fun _ => mul_nonneg P.pos.le (P.loss_nn _ _))] at y
    rw [integral_const_mul,integral_const_mul] at y
    have h := (ENNReal.ofReal_le_ofReal_iff (add_nonneg
        (integral_nonneg fun _ => by positivity)
        (mul_nonneg P.pos.le (integral_nonneg (P.loss_nn u))))).mp y
    apply le_of_mul_le_mul_left _ P.pos
    rw [mul_add,mul_add,P.loss_total]
    change survival T * _ + _ ≤ survival T * _ + _
    rw [Excess.physical,Excess.physical]
    exact h

end Facing

end

end Witsenhausen.Anchor
