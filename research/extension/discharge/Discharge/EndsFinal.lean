import Discharge.EndsGlue
import Discharge.EndsData
import Discharge.EndsRisk

/-! The risk of the outer final pair, bounded through the certified model,
and the two endpoint tests of the moving board. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor Real MeasureTheory Set

theorem goodL : Good BdL (eR 5 cA rrA) (alR 5 cA) (eR 4 cB rrB) (alR 4 cB) (kap rrA rrB) :=
    good_of BdL bandA_eq bandB_eq amax_eq.1 amax_eq.2 alCell_ok.1 alCell_ok.2 kap_mem.1 kap_mem.2

/-- The shifted fitted rule of the outer pair. -/
noncomputable abbrev gL (w z : ℝ) : ℝ :=
    gtR (eR 5 cA rrA) (alR 5 cA) (eR 4 cB rrB) (alR 4 cB) (kap rrA rrB) w z

theorem gL_bound {z : ℝ} (hz : |z| ≤ G Z0) (w : ℝ) : |gL w z| ≤ 8.35 := by
    have H := goodL
    have hh5 : 0 < halfR 5 z := by linarith [halfR_ge (hz.trans GZ0_le) 5 (by decide)]
    have hh4 : 0 < halfR 4 z := by linarith [halfR_ge (hz.trans GZ0_le) 4 (by decide)]
    refine gtR_bound (H.cA' z) (H.cB' z) (fun u _ => (eR_pos 5 cA rrA hh5 u).le)
        (fun u _ => (eR_pos 4 cB rrB hh4 u).le) (fun u hu => ?_) (fun u hu => ?_)
        (H.pos z hz _).1 (H.pos z hz _).2
    · have a := H.alA z hz u (abs_le.mpr ⟨hu.1, hu.2⟩)
      have c : |F cA| ≤ 0.14 := by unfold F cA; rw [Bn_eq]; norm_num [abs_le]
      have g : G BdL.aA ≤ 0.14 := by simp only [BdL]; unfold G; rw [Bn_eq]; norm_num
      linarith [abs_add_le (alR 5 cA z u) (F cA)]
    · have a := H.alB z hz u (abs_le.mpr ⟨hu.1, hu.2⟩)
      have c : |F cB| ≤ 8.2001 := by unfold F cB; rw [Bn_eq]; norm_num [abs_le]
      have g : G BdL.aB ≤ 0.1414 := by simp only [BdL]; unfold G; rw [Bn_eq]; norm_num
      linarith [abs_add_le (alR 4 cB z u) (F cB)]

theorem window_total {z θ : ℝ} (hz : |z| ≤ G Z0) (hzθ : |z| = 200 * |θ|) :
        |(∫ y, gL y z ^ 2 * phi y) - 0.101118813| ≤ 1e-8 + 0.0175 * |θ| := by
    have H := goodL
    set f := rI (eR 5 cA rrA) (alR 5 cA) (eR 4 cB rrB) (alR 4 cB) (kap rrA rrB) z with hf
    have hI : (∫ y, gL y z ^ 2 * phi y) = ∫ y, f y := by
        congr 1; funext y; rw [hf]; unfold rI; rw [phi_eq]; ring
    rw [hI]
    have hw := window (rI_cont H hz) (M := 8.35 ^ 2)
        (fun y => by unfold rI; positivity)
        (fun y => by
            unfold rI; rw [phi_eq]
            have b := gL_bound hz y
            have b2 : gL y z ^ 2 ≤ 8.35 ^ 2 := by
                rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) b 2
            have p : 0 < exp (-y ^ 2 / 2) * (√(2 * π))⁻¹ := by positivity
            nlinarith)
    have ht := has_total H uD rfl
    rw [total_eq] at ht
    have k := ht rfl 0 z ⟨by rw [abs_zero]; exact G_nonneg _, hz⟩
    simp only [totLit, eval, aff, mul_zero, add_zero] at k
    have n1 : |F 1865312862698201473 - 0.101118813| ≤ 1e-10 := by
        unfold F; rw [Bn_eq]; norm_num [abs_le]
    have n2 : |F (-1190186452539655)| ≤ 6.46e-5 := by unfold F; rw [Bn_eq]; norm_num [abs_le]
    have n3 : G 2881354051 ≤ 1.6e-10 := by unfold G; rw [Bn_eq]; norm_num
    have n4 : G 18078163573120 ≤ 1e-6 := by unfold G; rw [Bn_eq]; norm_num
    have m1 : |F (-1190186452539655) * z| ≤ 6.46e-5 * |z| := by
        rw [abs_mul]; exact mul_le_mul_of_nonneg_right n2 (abs_nonneg z)
    have m2 : G 18078163573120 * |z| ≤ 1e-6 * |z| := mul_le_mul_of_nonneg_right n4 (abs_nonneg z)
    rw [abs_le] at hw k n1 m1 ⊢
    constructor <;> linarith [abs_nonneg θ]

theorem onBand_left (θ : ℝ) (i : Fin 6) (hi : i ≠ 0) (hz : |200 * Cal.outward θ true| ≤ 1) :
        OnBand ((Cal.finalFrame θ).left i) i (200 * Cal.outward θ true) := by
    have ha : ((Cal.finalFrame θ).left i).a = aR i (200 * Cal.outward θ true) := rfl
    have hb : ((Cal.finalFrame θ).left i).b = aR (i - 1) (200 * Cal.outward θ true) := by
        simp only [Cal.Frame.left, Cal.Frame.prev, hi, if_false]; rfl
    refine ⟨rfl, ?_, ha, hb, fun j => rfl⟩
    rw [ha, hb]; unfold aR
    have := cut_gap hz i hi
    unfold Reference.cut at this; linarith

theorem onRow (θ : ℝ) (i : Fin 6) (hi : i ≠ 0) (hz : |200 * Cal.outward θ false| ≤ 1) :
        OnRow ((Cal.finalFrame θ).row false i) i (200 * Cal.outward θ false) := by
    have ha : ((Cal.finalFrame θ).row false i).a = -aR (i - 1) (200 * Cal.outward θ false) := by
        simp only [Cal.Frame.row, Cal.Frame.prev, hi, if_false, aR, neg_neg]; rfl
    have hb : ((Cal.finalFrame θ).row false i).b = -aR i (200 * Cal.outward θ false) := by
        simp only [Cal.Frame.row, aR, neg_neg]; rfl
    refine ⟨rfl, ?_, ha, hb, fun j => rfl⟩
    rw [ha, hb]; unfold aR
    have := cut_gap hz i hi
    unfold Reference.cut at this; linarith

theorem phase_le {θ : ℝ} (hθ : |θ| < 0.000168175) (l : Bool) :
        |200 * Cal.outward θ l| = 200 * |θ| ∧ |200 * Cal.outward θ l| ≤ G Z0 ∧
            |200 * Cal.outward θ l| ≤ 1 := by
    have e : |200 * Cal.outward θ l| = 200 * |θ| := by
        rw [abs_mul, Cal.abs_outward]; norm_num
    refine ⟨e, ?_, ?_⟩
    · rw [e]; unfold G Z0; rw [Bn_eq]; norm_num; linarith
    · rw [e]; linarith

theorem sum_cof (z : ℝ) : ∑ j : Fin 16, Reference.phasePoly (Reference.curves 5 j) z = -x0R z := by
    rw [x0R, neg_neg, ← Fin.sum_univ_eq_sum_range (fun m => cofN 5 m z) 16]
    simp [cofN]

theorem riskLower_le (θ : ℝ) (hθ : |θ| < 0.000168175) :
        |EndsRisk.riskLower θ - 0.101118813| ≤ 1e-8 + 0.0175 * |θ| := by
    obtain ⟨hzθ, hz, hz1⟩ := phase_le hθ true
    set z := 200 * Cal.outward θ true
    have h5 := onBand_left θ 5 (by decide) hz1
    have h4 := onBand_left θ 4 (by decide) hz1
    have H := goodL
    have s0 : ((Cal.finalFrame θ).left 5).signal 0 = x0R z := by
        rw [EndsRisk.left_signal_zero _ h5.mirror h5.lt, ← neg_neg (x0R z), ← sum_cof z]
        rfl
    have e : EndsRisk.riskLower θ = ∫ y, gL y z ^ 2 * phi y := by
        show risk _ (((Cal.finalFrame θ).left 5).signal 0) = _
        rw [s0]
        exact risk_int fun y => fit_shift h5 h4 rrA rrB y (H.pos z hz _).1 (H.pos z hz _).2
    rw [e]
    exact window_total hz hzθ

theorem riskUpper_le (θ : ℝ) (hθ : |θ| < 0.000168175) :
        |EndsRisk.riskUpper θ - 0.101118813| ≤ 1e-8 + 0.0175 * |θ| := by
    obtain ⟨hzθ, hz, hz1⟩ := phase_le hθ false
    set z := 200 * Cal.outward θ false
    have h5 := onRow θ 5 (by decide) hz1
    have h4 := onRow θ 4 (by decide) hz1
    have H := goodL
    have s1 : ((Cal.finalFrame θ).row false 5).signal 1 = -x0R z := by
        rw [EndsRisk.row_signal_one _ h5.mirror h5.lt, ← sum_cof z]
        rfl
    have e : EndsRisk.riskUpper θ = ∫ y, gL y z ^ 2 * phi y := by
        show risk _ (((Cal.finalFrame θ).row false 5).signal 1) = _
        rw [s1]
        refine risk_int_neg fun y => ?_
        have := fit_row h5 h4 rrA rrB (-y) (H.pos z hz _).1 (H.pos z hz _).2
        rw [show -x0R z + y = -(x0R z + -y) by ring]
        linarith
    rw [e]
    exact window_total hz hzθ

theorem final_lower (q : Six) (hq : Cal.finalZone q) :
        Cal.Endpoint.final.Test (Witsenhausen.Anchor.midpoint q.toFirst) (q.h true)
            (-(((Cal.movingBoard q).tile 0).P.signal 0)) ((Cal.movingBoard q).risk 0 0)
            ((Cal.movingBoard q).drag 3e-14 0) :=
    EndsRisk.final_lower riskLower_le q hq

theorem final_upper (q : Six) (hq : Cal.finalZone q) :
        Cal.Endpoint.final.Test (Witsenhausen.Anchor.midpoint q.toFirst) (q.h false)
            (((Cal.movingBoard q).tile (Fin.last 10)).P.signal 1)
            ((Cal.movingBoard q).risk (Fin.last 10) 1) ((Cal.movingBoard q).drag 3e-14 (Fin.last 10)) :=
    EndsRisk.final_upper riskUpper_le q hq

end Witsenhausen.Anchor.Discharge.EndsTM
