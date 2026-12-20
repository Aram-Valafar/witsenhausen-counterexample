import AnchorExterior

/-! The ordered lower in Stage C. All likelihoods in the integrals here
are relative to standard Gaussian observation measure. The population
measures themselves retain their physical masses. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

theorem phi_tilt (a y : ℝ) : phi (y-a) = phi y * tilt a y := by
    rw [phi_exp (y-a),phi_exp y,tilt,mul_assoc,← Real.exp_add]
    congr 2
    ring

namespace Cloud

variable (A B : Cloud) {l r u v : ℝ} {g : ℝ → ℝ}

def merge : Cloud where
    μ := A.μ + B.μ
    finite := inferInstance
    live := by
        rw [measureReal_def,Measure.add_apply,ENNReal.toReal_add (measure_ne_top _ _)
            (measure_ne_top _ _)]
        exact add_pos A.live B.live

theorem merge_den (y : ℝ) : (A.merge B).den y = A.den y + B.den y :=
    integral_add_measure (A.den_int y) (B.den_int y)

theorem merge_num (y : ℝ) : (A.merge B).num y = A.num y + B.num y :=
    integral_add_measure (A.num_int y) (B.num_int y)

theorem merge_second (y : ℝ) :
        (A.merge B).den y * (A.merge B).second y =
        A.den y * A.second y + B.den y * B.second y := by
    rw [den_mul_second,den_mul_second,den_mul_second]
    exact integral_add_measure (A.raw_int (moderate_pow _) _) (B.raw_int (moderate_pow _) _)

theorem merge_predict (y : ℝ) :
        (A.merge B).predict y =
        (A.den y*A.predict y + B.den y*B.predict y)/(A.den y + B.den y) := by
    rw [A.den_mul,B.den_mul, predict,merge_den,merge_num]

def weight (y : ℝ) := A.den y / phi y

theorem weight_pos (y : ℝ) : 0 < A.weight y := div_pos (A.den_pos y) (phi_pos y)

def charge (y v : ℝ) := A.weight y * (A.spread y + (A.predict y-v)^2)

def area (g : ℝ → ℝ) := ∫ a, risk g a ∂A.μ

def D := A.area A.predict

theorem charge_eq (y v : ℝ) :
        A.charge y v = ∫ a, (v-a)^2 * tilt a y ∂A.μ := by
    rw [charge,weight,div_mul_eq_mul_div,← A.raw_square,raw,← integral_div]
    apply integral_congr_ae
    filter_upwards with a
    rw [phi_tilt,sub_sq_comm]
    have := (phi_pos y).ne'
    field_simp

theorem charge_min (y v : ℝ) : A.charge y (A.predict y) ≤ A.charge y v := by
    unfold charge
    apply mul_le_mul_of_nonneg_left _ (A.weight_pos _).le
    rw [sub_self,zero_pow (by decide : 2 ≠ 0),add_zero]
    exact le_add_of_nonneg_right (sq_nonneg _)

variable {A B}

theorem Within.join (h : A.Within l r) (k : B.Within l r) :
        (A.merge B).Within l r :=
    ⟨h.lt,ae_add_measure_iff.mpr ⟨h.bound,k.bound⟩⟩

theorem Within.merge (h : A.Within l r) (k : B.Within u v) :
        (A.merge B).Within (min l u) (max r v) :=
    (h.enlarge (min_le_left _ _) (le_max_left _ _)).join
        (k.enlarge (min_le_right _ _) (le_max_right _ _))

theorem Within.area_int (h : A.Within l r) (m : Moderate g) :
        Integrable (risk g) A.μ :=
    h.integrable (risk_differentiable m).continuous

theorem Within.charge_integral (h : A.Within l r) (m : Moderate g) :
        Integrable (fun y => A.charge y (g y)) noise ∧
        A.area g = ∫ y, A.charge y (g y) ∂noise := by
    let f (a y : ℝ) := (g y-a)^2 * tilt a y
    have meas : Measurable (uncurry f) := by
        unfold uncurry f tilt
        have := m.measurable
        fun_prop
    have e (a : ℝ) : (∫ y, f a y ∂noise) = risk g a :=
        smooth_eq (f := fun y => (g y-a)^2) ((m.sub (moderate_const a)).sq.measurable) a
    have t : Integrable (uncurry f) (A.μ.prod noise) := by
        refine (integrable_prod_iff meas.aestronglyMeasurable).mpr ⟨.of_forall fun a =>
            (((m.sub (moderate_const a)).sq.mul (moderate_tilt a))).integrable 0 1, ?_⟩
        have z (a y : ℝ) : ‖uncurry f (a,y)‖ = f a y :=
            Real.norm_of_nonneg (mul_nonneg (sq_nonneg _) (tilt_pos _ _).le)
        simp_rw [z,e]
        exact h.area_int m
    simp_rw [charge_eq]
    refine ⟨t.integral_prod_right,?_⟩
    rw [← integral_integral_swap t]
    simp_rw [e]
    rfl

theorem Within.optimal (h : A.Within l r) (m : Moderate g) : A.D ≤ A.area g := by
    obtain ⟨i,e⟩ := h.charge_integral h.bounded_predict
    obtain ⟨j,f⟩ := h.charge_integral m
    rw [D,e,f]
    exact integral_mono i j (fun y => A.charge_min y _)

theorem Within.area_merge (h : A.Within l r) (k : B.Within u v) (m : Moderate g) :
        (A.merge B).area g = A.area g + B.area g :=
    integral_add_measure (h.area_int m) (k.area_int m)

theorem Within.charge_merge (h : A.Within l r) (k : B.Within u v) (y c : ℝ) :
        (A.merge B).charge y c = A.charge y c + B.charge y c := by
    simp_rw [charge_eq]
    exact integral_add_measure (h.integrable (by unfold tilt; fun_prop))
        (k.integrable (by unfold tilt; fun_prop))

def C (A B : Cloud) := (A.merge B).D - A.D/2 - B.D/2

def leftBill (A : Cloud) (g : ℝ → ℝ) := A.area (fun y => min (g y) (A.predict y)) - A.D/2

def rightBill (A : Cloud) (g : ℝ → ℝ) := A.area (fun y => max (g y) (A.predict y)) - A.D/2

theorem Within.low_mod (h : A.Within l r) (m : Moderate g) :
        Moderate (fun y => min (g y) (A.predict y)) := by
    have t := m.abs.add h.bounded_predict.abs
    obtain ⟨c,d,p,b⟩ := t.bound
    refine ⟨m.measurable.min A.predict_continuous.measurable,c,d,p,fun y => ?_⟩
    refine le_trans ?_ (b y)
    rw [abs_of_nonneg (add_nonneg (abs_nonneg (g y)) (abs_nonneg (A.predict y)))]
    rcases le_total (g y) (A.predict y) with z|z
    · rw [min_eq_left z]
      exact le_add_of_nonneg_right (abs_nonneg _)
    · rw [min_eq_right z]
      exact le_add_of_nonneg_left (abs_nonneg _)

theorem Within.high_mod (h : A.Within l r) (m : Moderate g) :
        Moderate (fun y => max (g y) (A.predict y)) := by
    have z : (fun y => max (g y) (A.predict y)) =
            fun y => g y + A.predict y - min (g y) (A.predict y) := by
        ext y
        linarith [min_add_max (g y) (A.predict y)]
    rw [z]
    exact (m.add h.bounded_predict).sub (h.low_mod m)

theorem Within.bills (h : A.Within l r) (m : Moderate g) :
        A.leftBill g + A.rightBill g = A.area g := by
    unfold leftBill rightBill D
    obtain ⟨i,a⟩ := h.charge_integral (h.low_mod m)
    obtain ⟨j,b⟩ := h.charge_integral (h.high_mod m)
    obtain ⟨k,c⟩ := h.charge_integral m
    obtain ⟨n,d⟩ := h.charge_integral h.bounded_predict
    rw [a,b,c,d,show ∀ u v w : ℝ, u-w/2+(v-w/2) = u+v-w by intros; ring,
        sub_eq_iff_eq_add,← integral_add i j,← integral_add k n]
    apply integral_congr_ae
    filter_upwards with y
    rcases le_total (g y) (A.predict y) with z|z
    · rw [min_eq_left z,max_eq_right z]
    · rw [min_eq_right z,max_eq_left z,add_comm]

theorem Within.pay_left (h : A.Within l r) (m : Moderate g) : A.D/2 ≤ A.leftBill g := by
    unfold leftBill
    linarith only [h.optimal (h.low_mod m)]

theorem Within.pay_right (h : A.Within l r) (m : Moderate g) : A.D/2 ≤ A.rightBill g := by
    unfold rightBill
    linarith only [h.optimal (h.high_mod m)]

/-- Pay a pair from the two facing halves of a single receiver's excess.
Clamping the receiver between the two conditional means can only lower them. -/
theorem Within.ordered (h : A.Within l r) (k : B.Within u v) (o : r ≤ u)
        (m : Moderate g) : A.C B ≤ A.rightBill g + B.leftBill g := by
    let f (y : ℝ) := min (max (g y) (A.predict y)) (B.predict y)
    have z : Moderate f := k.low_mod (h.high_mod m)
    have e := (h.merge k).optimal z
    obtain ⟨i,a⟩ := h.charge_integral (h.high_mod m)
    obtain ⟨j,b⟩ := k.charge_integral (k.low_mod m)
    obtain ⟨d,c⟩ := (h.merge k).charge_integral z
    have t : (A.merge B).D ≤ A.area (fun y => max (g y) (A.predict y)) +
            B.area (fun y => min (g y) (B.predict y)) := by
        refine e.trans ?_
        rw [a,b,c,← integral_add i j]
        apply integral_mono d (i.add j)
        intro y
        simp only [Pi.add_apply,f,h.charge_merge k]
        have q := (h.predict y).2.trans (o.trans (k.predict y).1)
        rcases le_total (g y) (A.predict y) with w|w
        · rw [max_eq_right w,min_eq_left q,min_eq_left (w.trans q)]
          apply add_le_add le_rfl
          unfold charge
          exact mul_le_mul_of_nonneg_left (add_le_add le_rfl
              (pow_le_pow_left₀ (sub_nonneg.mpr q) (by linarith) 2)) (B.weight_pos _).le
        rw [max_eq_left w]
        rcases le_total (g y) (B.predict y) with p|p
        · rw [min_eq_left p]
        rw [min_eq_right p]
        apply add_le_add _ le_rfl
        unfold charge
        rw [sub_sq_comm (A.predict y),sub_sq_comm (A.predict y) (g y)]
        exact mul_le_mul_of_nonneg_left (add_le_add le_rfl
            (pow_le_pow_left₀ (sub_nonneg.mpr q) (by linarith) 2)) (A.weight_pos _).le
    unfold C rightBill leftBill
    linarith only [t]

end Cloud

end

end Witsenhausen.Anchor
