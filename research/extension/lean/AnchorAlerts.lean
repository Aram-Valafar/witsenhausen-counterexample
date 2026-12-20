import AnchorMiss

/-! False positives on the preceding population and on the current branch.
The exponential moment is obtained by integration by parts on the tail. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T a b R C D u : ℝ}

def boost (T x : ℝ) := Real.exp (0.016*T*(x-T))

theorem boost_moderate (T : ℝ) : Moderate (boost T) := by
    have h := (moderate_const (Real.exp (-(0.016*T*T)))).mul
        (moderate_abs_exp |0.016*T|)
    apply h.majorant (f := boost T) (by unfold boost; fun_prop)
    intro x
    unfold boost
    rw [abs_of_pos (Real.exp_pos _),← Real.exp_add,Real.exp_le_exp,← abs_mul]
    linarith only [le_abs_self (0.016*T*x)]

theorem boost_bound (h : 0 < T) : (∫ x, boost T x ∂law T) ≤ 1/0.6 := by
    let t := 0.016*T
    have a := boost_moderate T
    have m := a.sub (moderate_const 1)
    have j := (moderate_const t).mul a
    have d (x : ℝ) : HasDerivAt (fun x => boost T x-1) (t*boost T x) x := by
        apply (((((hasDerivAt_id' x).sub_const T).const_mul t).exp).sub_const 1).congr_deriv
        unfold boost t
        ring
    have w := ibp m j d (T := T) (by simp [boost])
    have v := integral_mono_ae ((moderate T m).const_mul T)
        (moderate T (moderate_id.mul m)) (by
            filter_upwards [above T] with x p
            exact mul_le_mul_of_nonneg_right p.le
                (sub_nonneg.mpr (Real.one_le_exp_iff.mpr (mul_nonneg
                    (show 0 ≤ 0.016*T by positivity) (sub_nonneg.mpr p.le)))))
    rw [integral_const_mul,integral_sub (moderate T a) (integrable_const _),
        Moments.constant] at v
    rw [integral_const_mul] at w
    unfold t at w
    apply le_of_mul_le_mul_left _ h
    norm_num at w v ⊢
    linarith only [v,w]

def earlyFactor := 4*Real.exp (-6*(3.3+1.8))
def baseRate (C D : ℝ) := D^2*phi C/3.3
def earlyPrice (b C D u : ℝ) :=
    baseRate C D*earlyFactor/phi 1.8*phi (b-1.8-u)
def middlePrice (T C D x : ℝ) := baseRate C D*boost T x

structure AlertCells : Prop where
    early : ∀ C D j : ℝ, 3.3 ≤ C → 6.6 ≤ D → 6 ≤ j →
        (D+j)^2*noise.real (Ioi (C+j)) ≤
            baseRate C D*earlyFactor/phi 1.8*phi (j-1.8)
    middle : ∀ C w : ℝ, 3.3 ≤ C → 0 ≤ w →
        noise.real (Ioi (C-w)) ≤ phi C/3.3*Real.exp ((C+1/C)*w)
    small : phi 3.3/3.3*(earlyFactor+1/0.6) ≤ 0.00089

theorem baseRate_nn (C D : ℝ) : 0 ≤ baseRate C D :=
    div_nonneg (mul_nonneg (sq_nonneg _) (phi_pos _).le) (by norm_num)

theorem capped_alert (m : Moderate g) (h : u ≤ b+D) (C : ℝ) :
        risk (capped g b C D) u ≤ risk g u+(b+D-u)^2*noise.real (Ioi (b+C-u)) := by
    have i := (integrable_const (μ := noise) ((b+D-u)^2)).indicator
        (measurableSet_Ioi (a := b+C-u))
    have h' := risk_integrable m u
    have a := integral_mono (risk_integrable (moderate_cap m b C D) u) (h'.add i) (by
        intro z
        simp only [Pi.add_apply,capped]
        by_cases p : b+C < u+z
        · rw [if_pos p,indicator_of_mem (show z ∈ Ioi (b+C-u) from mem_Ioi.mpr (by linarith))]
          exact le_add_of_nonneg_left (sq_nonneg _)
        rw [if_neg p,indicator_of_notMem (show z ∉ Ioi (b+C-u) from
            mt mem_Ioi.mp (by linarith)),add_zero]
        rcases le_total (b+D) (g (u+z)) with l|l
        · rw [min_eq_left l]
          exact pow_le_pow_left₀ (sub_nonneg.mpr h) (sub_le_sub_right l _) 2
        rw [min_eq_right l])
    simp only [Pi.add_apply] at a
    rw [integral_add h' i,integral_indicator measurableSet_Ioi,setIntegral_const,smul_eq_mul,
        mul_comm (noise.real _)] at a
    exact a

structure Test (T R C D : ℝ) : Prop where
    cut : 3.3 ≤ C
    high : C < 0.2*T
    new : C+3.3 ≤ D
    width : (R-T)/13 < D
    density : phi C*survival T ≤ phi 3.3*survival R

namespace Walk

variable (j : Walk s g T a b R)
include j

theorem early (f : AlertCells) (k : Test T R C D) (h : u ≤ a) :
        risk (capped g b C D) u ≤ risk g u+earlyPrice b C D u := by
    have d : 6.6 ≤ D := by linarith only [k.new,k.cut]
    have l : 6 ≤ b-u := by linarith only [h,j.gap]
    refine (capped_alert j.facing.moderate (by linarith) C).trans (add_le_add le_rfl ?_)
    simpa only [earlyPrice,show D+(b-u) = b+D-u by ring,
        show C+(b-u) = b+C-u by ring,show b-u-1.8 = b-1.8-u by ring] using
        f.early C D _ k.cut d l

theorem middle (f : AlertCells) (k : Test T R C D) {x : ℝ} (h : x ∈ Ioo T R) :
        risk (capped g b C D) (s x) ≤ risk g (s x)+middlePrice T C D x := by
    obtain ⟨l,r⟩ := j.action h
    have y : s x ≤ b+D := by linarith only [r,h.2,k.width]
    have E : (C+1/C)*(s x-b) ≤ 0.016*T*(x-T) := by
        have d : 1/C ≤ 1/3.3 := by gcongr; exact k.cut
        have t : C+1/C ≤ 13*(0.016*T) := by norm_num at d ⊢; linarith [k.high,j.start]
        apply (mul_le_mul_of_nonneg_right t l).trans
        linarith only [mul_le_mul_of_nonneg_left r j.positive.le]
    refine (capped_alert j.facing.moderate y C).trans (add_le_add le_rfl ?_)
    have r' : (b+D-s x)^2 ≤ D^2 := pow_le_pow_left₀ (by linarith) (by linarith) 2
    have q := f.middle C _ k.cut l
    rw [show C-(s x-b) = b+C-s x by ring] at q
    refine (mul_le_mul r' q measureReal_nonneg (sq_nonneg D)).trans ?_
    unfold middlePrice baseRate boost
    exact (le_of_eq (by ring : D^2*(phi C/3.3*Real.exp ((C+1/C)*(s x-b))) =
        D^2*phi C/3.3*Real.exp ((C+1/C)*(s x-b)))).trans
        (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr E) (baseRate_nn _ _))

theorem alert (f : AlertCells) (k : Test T R C D) :
        IntegrableOn (fun x => earlyPrice b C D (s x)) (Iio T) source ∧
        IntegrableOn (middlePrice T C D) (Ioo T R) source ∧
        (∫ x in Iio T, earlyPrice b C D (s x) ∂source) +
        (∫ x in Ioo T R, middlePrice T C D x ∂source) ≤
            survival R*(0.00089*D^2) := by
    have a := baseRate_nn C D
    have n : 0 ≤ earlyFactor := by unfold earlyFactor; positivity
    have e := (kernel_integrable j.facing.measurable (b-1.8)).const_mul
        (baseRate C D*earlyFactor/phi 1.8)
    have m := ((boost_moderate T).integrable 0 25).const_mul (baseRate C D)
    refine ⟨e.integrableOn,m.integrableOn,?_⟩
    have l : (∫ x in Iio T, earlyPrice b C D (s x) ∂source) ≤
            baseRate C D*earlyFactor*survival T := by
        unfold earlyPrice
        rw [integral_const_mul,← population_den j.facing.measurable (source_Iio T)]
        have u : (leftPop j.facing.measurable T).den (b-1.8) ≤ survival T*phi 1.8 :=
            j.ready.clear
        have p := phi_pos 1.8
        refine (mul_le_mul_of_nonneg_left u (by positivity :
            0 ≤ baseRate C D*earlyFactor/phi 1.8)).trans_eq ?_
        field_simp
    have r : (∫ x in Ioo T R, middlePrice T C D x ∂source) ≤
            baseRate C D*survival T*(1/0.6) := by
        unfold middlePrice
        rw [integral_const_mul]
        have q := setIntegral_mono_set ((boost_moderate T).integrable 0 25).integrableOn
            (.of_forall (fun x => (Real.exp_pos _).le)) (μ := source)
            (show Ioo T R ≤ᵐ[source] Ioi T from .of_forall (fun _ t => t.1))
        rw [← physical] at q
        rw [mul_assoc]
        exact mul_le_mul_of_nonneg_left (q.trans (mul_le_mul_of_nonneg_left
            (boost_bound j.positive) (show 0 ≤ survival T from (source_Ioi _).le))) a
    apply (add_le_add l r).trans
    have z := mul_le_mul_of_nonneg_right f.small
        (mul_nonneg (sq_nonneg D) (show 0 ≤ survival R from (source_Ioi _).le))
    have w := mul_le_mul_of_nonneg_right k.density
        (show 0 ≤ D^2*(earlyFactor+1/0.6)/3.3 by positivity)
    unfold baseRate
    norm_num at w z ⊢
    linarith only [w,z]

end Walk
end Excess

end

end Witsenhausen.Anchor
