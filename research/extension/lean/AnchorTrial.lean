import AnchorCompact
import AnchorReference

/-! The feasible witness used before the geometry. Numerical input concerns
two fixed scalar integrals, with no free functions and no optimizing variables. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Trial

def edges : Fin 14 → ℤ :=
    ![-49000000000000000, -40371663097874120, -31972096890738512, -24168841239031836,
          -16872317120805412, -9963610305449920, -3294624623518282, 3294624623518282,
          9963610305449920, 16872317120805412, 24168841239031836, 31972096890738512,
          40371663097874120, 49000000000000000]

def curves : Fin 13 → Fin 16 → ℤ :=
    ![![
          -44718960195615008, 129455597331963, -2112450948449, -12425317476,
          2596885053, -22215553, -5276493, 185741,
          9544, -797, -6, 3,
          0, -1, 0, 0],
      ![
          -36005743639739480, 129863755517932, -1830297262760, -14570645267,
          2084677345, -2805003, -4085740, 89493,
          8094, -416, -12, 1,
          1, -1, 0, -1],
      ![
          -27919069037686392, 124234701786773, -1416183339901, -13024158993,
          1373116158, 6334771, -2247450, 23628,
          4131, -122, -7, 0,
          0, 0, 0, 0],
      ![
          -20387387102097348, 120046705269991, -1068019647827, -12387273599,
          948175470, 9949097, -1229888, -1042,
          2049, -20, -3, 0,
          0, 0, 0, 0],
      ![
          -13312425405511106, 117704303640186, -747246062678, -14266673334,
          705233826, 13588698, -744292, -7949,
          952, 13, -1, 0,
          0, 0, 0, 0],
      ![
          -6568198954059679, 117000741059931, -398239187781, -18393734918,
          442090265, 21630411, -483959, -13403,
          472, 18, 0, 0,
          0, 0, 0, 0],
      ![
          0, 116979305863607, 0, -20788517351,
          0, 27385453, 0, -19668,
          0, 21, 0, 0,
          0, 0, 0, 0],
      ![
          6568198954059679, 117000741059931, 398239187781, -18393734918,
          -442090265, 21630411, 483959, -13403,
          -472, 18, 0, 0,
          0, 0, 0, 0],
      ![
          13312425405511106, 117704303640186, 747246062678, -14266673334,
          -705233826, 13588698, 744292, -7949,
          -952, 13, 1, 0,
          0, 0, 0, 0],
      ![
          20387387102097348, 120046705269991, 1068019647827, -12387273599,
          -948175470, 9949097, 1229888, -1042,
          -2049, -20, 3, 0,
          0, 0, 0, 0],
      ![
          27919069037686392, 124234701786773, 1416183339901, -13024158993,
          -1373116158, 6334771, 2247450, 23628,
          -4131, -122, 7, 0,
          0, 0, 0, 0],
      ![
          36005743639739480, 129863755517932, 1830297262760, -14570645267,
          -2084677345, -2805003, 4085740, 89493,
          -8094, -416, 12, 1,
          -1, -1, 0, -1],
      ![
          44718960195615008, 129455597331963, 2112450948449, -12425317476,
          -2596885053, -22215553, 5276493, 185741,
          -9544, -797, 6, 3,
          0, -1, 0, 0]]

def edge (i : Fin 14) : ℝ := edges i / (10:ℝ)^15

def band (i : Fin 13) (x : ℝ) : ℝ :=
    let a := edge i.castSucc
    let b := edge i.succ
    let w := 2 * (x - a) / (b - a) - 1
    ∑ j : Fin 16, (curves i j : ℝ) / 10^15 * Reference.mode w j

def fixed (x : ℝ) : ℝ :=
    if x < -49 then band 0 (-49)
    else if 49 ≤ x then band 12 49
    else ∑ i : Fin 13,
        (Ico (edge i.castSucc) (edge i.succ)).indicator (band i) x

theorem continuous_mode (n : ℕ) : Continuous (fun x => Reference.mode x n) := by
    induction n using Nat.twoStepInduction with
    | zero => simp only [Reference.mode]; fun_prop
    | one => simp only [Reference.mode]; fun_prop
    | more n h k => simp only [Reference.mode]; fun_prop

theorem measurable_fixed : Measurable fixed := by
    have hb (i : Fin 13) : Continuous (band i) := by
        unfold band
        apply continuous_finset_sum
        intro j _
        exact continuous_const.mul ((continuous_mode j).comp (by fun_prop))
    apply Measurable.ite (measurableSet_lt measurable_id measurable_const) measurable_const
    apply Measurable.ite (measurableSet_le measurable_const measurable_id) measurable_const
    exact Finset.measurable_fun_sum _ fun i _ => (hb i).measurable.indicator measurableSet_Ico

def moment (n : ℕ) (y : ℝ) := ∫ x, phi (y - fixed x) * (fixed x)^n ∂source

structure Cells : Prop where
    quadratic : (∫⁻ x, ENNReal.ofReal ((fixed x - x)^2) ∂source) ≤
        ENNReal.ofReal (25 * 0.134835410349775135695915354)
    moments : (∫⁻ y, ENNReal.ofReal (moment 2 y - (moment 1 y)^2 / moment 0 y)) ≤
        ENNReal.ofReal 0.032086899745765511986717410

theorem moment_identity (h : Integrable (fun x => fixed x ^ 2) source) (y : ℝ) :
        observed fixed (posterior fixed) y =
            ENNReal.ofReal (moment 2 y - (moment 1 y)^2 / moment 0 y) := by
    have e := posterior_identity measurable_fixed h y 0
    have em : moment 2 y = ∫ x, likelihoodLoss fixed y 0 x ∂source := by
        simp [moment, likelihoodLoss]
    have en : moment 1 y = density fixed y * posterior fixed y := by
        rw [density_mul_posterior measurable_fixed]
        simp [moment, numerator, mul_comm]
    have ed : moment 0 y = density fixed y := by simp [moment, density]
    rw [em, en, ed, e, observed, ← ofReal_integral_eq_lintegral_ofReal
        (likelihoodLoss_integrable measurable_fixed h _ _)
        (.of_forall (likelihoodLoss_nonneg _ _ _))]
    congr 1
    have hd := (density_pos measurable_fixed y).ne'
    field_simp
    ring

theorem feasible (b : Cells) : Feasible := by
    let p : Policy := ⟨fixed, posterior fixed, measurable_fixed,
        (posterior_continuous measurable_fixed).measurable⟩
    have m : movement fixed ≤ ENNReal.ofReal 0.134835410349775135695915354 := by
        refine (mul_le_mul_of_nonneg_left b.quadratic (bot_le : 0 ≤ ((1/25 : ℝ≥0) : ℝ≥0∞))).trans ?_
        rw [show ((1/25 : ℝ≥0) : ℝ≥0∞) = ENNReal.ofReal (1/25) by
            rw [ENNReal.ofReal_div_of_pos (by norm_num)]
            norm_num, ← ENNReal.ofReal_mul (by norm_num)]
        norm_num
    have a := movement_sq measurable_fixed (ne_top_of_le_ne_top ENNReal.ofReal_ne_top m)
    have h := (memLp_two_iff_integrable_sq
        (by have := measurable_fixed; fun_prop)).mpr a
    have id2 : MemLp id 2 source := memLp_id_gaussianReal' _ (by norm_num)
    have h2 : Integrable (fun x => fixed x ^ 2) source := by
        simpa only [Pi.add_apply, id_eq, sub_add_cancel] using (h.add id2).integrable_sq
    refine ⟨p, ?_⟩
    rw [observed_cost]
    change movement fixed + (∫⁻ y, observed fixed (posterior fixed) y) < _
    simp_rw [moment_identity h2]
    refine (add_le_add m b.moments).trans_lt ?_
    rw [← ENNReal.ofReal_add (by norm_num) (by norm_num),
        ENNReal.ofReal_lt_ofReal_iff (by norm_num [trialCap])]
    norm_num [trialCap]

end Trial

end

end Witsenhausen.Anchor
