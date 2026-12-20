import Discharge.EndsGGlue
import Discharge.EndsRisk

/-! The early pair: the risk on one phase box through the certified model, generic in the
box, and the numeric closing of each of the seven boxes. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor Real MeasureTheory Set

noncomputable abbrev rrAE : ℝ := F (-(28 * Bn * (28 * Bn) / Bn))
noncomputable abbrev rrBE : ℝ := F (-(20 * Bn * (20 * Bn) / Bn))

/-- The certified model of box `b` of the early pair. -/
abbrev GoodE (b : ℕ) (Bd : Bands) : Prop :=
    GoodG (PE b) Bd (eRG (nineR (zcE b) 4) (x0RG (nineR (zcE b) 4)) (PE b).cA rrAE)
        (alRG (nineR (zcE b) 4) (x0RG (nineR (zcE b) 4)) (PE b).cA)
        (eRG (nineR (zcE b) 3) (x0RG (nineR (zcE b) 4)) (PE b).cB rrBE)
        (alRG (nineR (zcE b) 3) (x0RG (nineR (zcE b) 4)) (PE b).cB) (kapG (PE b) rrAE rrBE)

/-- The shifted fitted rule of box `b`. -/
noncomputable abbrev gE (b : ℕ) (w t : ℝ) : ℝ :=
    gG (PE b) (nineR (zcE b) 4) (nineR (zcE b) 3) (x0RG (nineR (zcE b) 4)) rrAE rrBE w t

theorem kapE (b : ℕ) : F (-397265621606895083059) ≤ kapG (PE b) rrAE rrBE ∧
        kapG (PE b) rrAE rrBE ≤ F (-397265621606895083058) := by
    unfold kapG rrAE rrBE F
    simp only [PE]
    norm_num [Bn, cA9, cB9]

theorem gtRG_bound (P : Par) {EA aA EB aB : ℝ → ℝ → ℝ} {κ w z M : ℝ}
        (hcA : Continuous (aA z) ∧ Continuous (EA z)) (hcB : Continuous (aB z) ∧ Continuous (EB z))
        (hEA : ∀ u ∈ Icc (-1 : ℝ) 1, 0 ≤ EA z u) (hEB : ∀ u ∈ Icc (-1 : ℝ) 1, 0 ≤ EB z u)
        (hMA : ∀ u ∈ Icc (-1 : ℝ) 1, |aA z u + F P.cA| ≤ M) (hMB : ∀ u ∈ Icc (-1 : ℝ) 1, |aB z u + F P.cB| ≤ M)
        (pa : 0 < SX EA aA 0 (w - F P.cA) z) (pb : 0 < SX EB aB 0 (w - F P.cB) z) :
        |gtRG P EA aA EB aB κ w z| ≤ M := by
    have bA := SX_bound hcA hEA hMA (w - F P.cA)
    have bB := SX_bound hcB hEB hMB (w - F P.cB)
    set ρ := exp (κ + F (P.cB - P.cA) * w)
    have hρ : 0 < ρ := exp_pos _
    have hden : 0 < SX EA aA 0 (w - F P.cA) z + ρ * SX EB aB 0 (w - F P.cB) z := add_pos pa (mul_pos hρ pb)
    unfold gtRG
    rw [abs_div, abs_of_pos hden, div_le_iff₀ hden]
    have := abs_add_le (SX EA aA 1 (w - F P.cA) z + F P.cA * SX EA aA 0 (w - F P.cA) z)
        (ρ * (SX EB aB 1 (w - F P.cB) z + F P.cB * SX EB aB 0 (w - F P.cB) z))
    rw [abs_mul, abs_of_pos hρ] at this
    have := mul_le_mul_of_nonneg_left bB hρ.le
    linarith

theorem gE_bound {b : ℕ} {Bd : Bands} (H : GoodE b Bd) (hpA : halfOK (TE b) (MAE b) = true)
        (hpB : halfOK (TE b) (MBE b) = true) (ga : G Bd.aA ≤ 0.125) (gb : G Bd.aB ≤ 0.128)
        {t : ℝ} (ht : |t| ≤ G (TE b)) (w : ℝ) : |gE b w t| ≤ 7.8 := by
    have hA := half_pos (nine_sound (zcE b) 4) hpA ht
    have hB := half_pos (nine_sound (zcE b) 3) hpB ht
    refine gtRG_bound (PE b) (H.cA' t) (H.cB' t) (fun u _ => (eRG_pos _ _ _ _ hA u).le)
        (fun u _ => (eRG_pos _ _ _ _ hB u).le) (fun u hu => ?_) (fun u hu => ?_)
        (H.pos t ht _).1 (H.pos t ht _).2
    · have a := H.alA t ht u (abs_le.mpr ⟨hu.1, hu.2⟩)
      have c : |F (PE b).cA| ≤ 0.1201 := by
          simp only [PE]; unfold F cA9; rw [Bn_eq]; norm_num [abs_le]
      linarith [abs_add_le (alRG (nineR (zcE b) 4) (x0RG (nineR (zcE b) 4)) (PE b).cA t u) (F (PE b).cA)]
    · have a := H.alB t ht u (abs_le.mpr ⟨hu.1, hu.2⟩)
      have c : |F (PE b).cB| ≤ 7.6451 := by
          simp only [PE]; unfold F cB9; rw [Bn_eq]; norm_num [abs_le]
      linarith [abs_add_le (alRG (nineR (zcE b) 3) (x0RG (nineR (zcE b) 4)) (PE b).cB t u) (F (PE b).cB)]

theorem box_window {b : ℕ} {Bd : Bands} {tot : TM} (H : GoodE b Bd) (hpA : halfOK (TE b) (MAE b) = true)
        (hpB : halfOK (TE b) (MBE b) = true) (ga : G Bd.aA ≤ 0.125) (gb : G Bd.aB ≤ 0.128)
        (htot : totalG (PE b) Bd = tot) (hok : tot.ok = true) {t : ℝ} (ht : |t| ≤ G (TE b)) :
        |(∫ y, gE b y t ^ 2 * phi y) - eval tot.c 0 t| ≤ G tot.e0 + G tot.e1 * |t| + 1.71e-10 := by
    set f := rIG (PE b) (eRG (nineR (zcE b) 4) (x0RG (nineR (zcE b) 4)) (PE b).cA rrAE)
        (alRG (nineR (zcE b) 4) (x0RG (nineR (zcE b) 4)) (PE b).cA)
        (eRG (nineR (zcE b) 3) (x0RG (nineR (zcE b) 4)) (PE b).cB rrBE)
        (alRG (nineR (zcE b) 3) (x0RG (nineR (zcE b) 4)) (PE b).cB) (kapG (PE b) rrAE rrBE) t with hf
    have hI : (∫ y, gE b y t ^ 2 * phi y) = ∫ y, f y := by
        have e : ∀ y, gE b y t ^ 2 * phi y = f y := fun y => by
            rw [hf]; unfold rIG; rw [phi_eq]; ring
        exact congrArg (fun g : ℝ → ℝ => ∫ y, g y) (funext e)
    rw [hI]
    have h0 : ∀ y, 0 ≤ f y := fun y => by rw [hf]; unfold rIG; positivity
    have hM : ∀ y, f y ≤ 7.8 ^ 2 * phi y := fun y => by
        rw [hf]; unfold rIG; rw [phi_eq, mul_comm ((√(2 * π))⁻¹)]
        have b2 : gE b y t ^ 2 ≤ 7.8 ^ 2 := by
            rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) (gE_bound H hpA hpB ga gb ht y) 2
        exact mul_le_mul_of_nonneg_right b2 (by positivity)
    have hw := window (f := f) (rIG_cont H ht) h0 hM
    have hk := has_totalG H (uDT (TE b)) rfl
    rw [htot] at hk
    have k : |(∫ w in (-7 : ℝ)..7, f w) - eval tot.c 0 t| ≤ G tot.e0 + G tot.e1 * |t| :=
        hk hok 0 t ⟨by rw [abs_zero]; exact G_nonneg _, ht⟩
    rw [abs_le] at hw k ⊢
    constructor <;> linarith

theorem onBandE (θ : ℝ) (zc : ℤ) (i : Fin 5) (hi : i ≠ 0) {t : ℝ}
        (ht : F zc + t = 16 * Cal.outward θ true / 3) (hh : 0 < halfRG (nineR zc i) t) :
        OnBandG ((Cal.Nine.atPhase θ).left i) (nineR zc i) t := by
    have ha : ((Cal.Nine.atPhase θ).left i).a = (nineR zc i).a t := by
        simp only [Cal.Frame.left, Cal.Nine.atPhase, nineR, ht]
    have hb : ((Cal.Nine.atPhase θ).left i).b = (nineR zc i).b t := by
        simp only [Cal.Frame.left, Cal.Frame.prev, hi, if_false, Cal.Nine.atPhase, nineR, ht]
    refine ⟨rfl, ?_, ha, hb, fun j => ?_⟩
    · rw [ha, hb]; unfold halfRG at hh; linarith
    · simp [Cal.Frame.left, Cal.Nine.atPhase, nineR, ht]

theorem onRowE (θ : ℝ) (zc : ℤ) (i : Fin 5) (hi : i ≠ 0) {t : ℝ}
        (ht : F zc + t = 16 * Cal.outward θ false / 3) (hh : 0 < halfRG (nineR zc i) t) :
        OnRowG ((Cal.Nine.atPhase θ).row false i) (nineR zc i) t := by
    have ha : ((Cal.Nine.atPhase θ).row false i).a = -(nineR zc i).b t := by
        simp only [Cal.Frame.row, Cal.Frame.prev, hi, if_false, Cal.Nine.atPhase, nineR, ht, neg_neg]
    have hb : ((Cal.Nine.atPhase θ).row false i).b = -(nineR zc i).a t := by
        simp only [Cal.Frame.row, Cal.Nine.atPhase, nineR, ht, neg_neg]
    refine ⟨rfl, ?_, ha, hb, fun j => ?_⟩
    · rw [ha, hb]; unfold halfRG at hh; linarith
    · simp [Cal.Frame.row, Cal.Nine.atPhase, nineR, ht]

theorem riskE_lower {b : ℕ} {Bd : Bands} (H : GoodE b Bd) (hpA : halfOK (TE b) (MAE b) = true)
        (hpB : halfOK (TE b) (MBE b) = true) {θ t : ℝ} (ht : |t| ≤ G (TE b))
        (hzt : F (zcE b) + t = 16 * Cal.outward θ true / 3) :
        EndsRisk.riskEarlyLower θ = ∫ y, gE b y t ^ 2 * phi y := by
    have h4 := onBandE θ (zcE b) 4 (by decide) hzt (half_pos (nine_sound (zcE b) 4) hpA ht)
    have h3 := onBandE θ (zcE b) 3 (by decide) hzt (half_pos (nine_sound (zcE b) 3) hpB ht)
    have s0 : ((Cal.Nine.atPhase θ).left 4).signal 0 = x0RG (nineR (zcE b) 4) t := by
        rw [EndsRisk.left_signal_zero _ h4.mirror h4.lt, x0RG,
            ← Fin.sum_univ_eq_sum_range (fun m => (nineR (zcE b) 4).co m t) 16]
        simp only [h4.coeff]
    show risk _ (((Cal.Nine.atPhase θ).left 4).signal 0) = _
    rw [s0]
    exact risk_int fun y => fit_shiftG (PE b) h4 h3 (x0RG (nineR (zcE b) 4)) rrAE rrBE y
        (H.pos t ht _).1 (H.pos t ht _).2

theorem riskE_upper {b : ℕ} {Bd : Bands} (H : GoodE b Bd) (hpA : halfOK (TE b) (MAE b) = true)
        (hpB : halfOK (TE b) (MBE b) = true) {θ t : ℝ} (ht : |t| ≤ G (TE b))
        (hzt : F (zcE b) + t = 16 * Cal.outward θ false / 3) :
        EndsRisk.riskEarlyUpper θ = ∫ y, gE b y t ^ 2 * phi y := by
    have h4 := onRowE θ (zcE b) 4 (by decide) hzt (half_pos (nine_sound (zcE b) 4) hpA ht)
    have h3 := onRowE θ (zcE b) 3 (by decide) hzt (half_pos (nine_sound (zcE b) 3) hpB ht)
    have s1 : ((Cal.Nine.atPhase θ).row false 4).signal 1 = -x0RG (nineR (zcE b) 4) t := by
        rw [EndsRisk.row_signal_one _ h4.mirror h4.lt, x0RG, neg_neg,
            ← Fin.sum_univ_eq_sum_range (fun m => (nineR (zcE b) 4).co m t) 16]
        simp only [h4.coeff]
    show risk _ (((Cal.Nine.atPhase θ).row false 4).signal 1) = _
    rw [s1]
    refine risk_int_neg fun y => ?_
    have := fit_rowG (PE b) h4 h3 (x0RG (nineR (zcE b) 4)) rrAE rrBE (-y) (H.pos t ht _).1 (H.pos t ht _).2
    rw [show -x0RG (nineR (zcE b) 4) t + y = -(x0RG (nineR (zcE b) 4) t + -y) by ring]
    linarith

theorem abs_phase (θ : ℝ) (l : Bool) : |16 * Cal.outward θ l / 3| = 16 * |θ| / 3 := by
    rw [abs_div, abs_mul, Cal.abs_outward, abs_of_pos (by norm_num : (0:ℝ) < 16),
        abs_of_pos (by norm_num : (0:ℝ) < 3)]

/-- The closing numeric check of one box. -/
abbrev NumE (b : ℕ) (tot : TM) : Prop :=
    ∀ {r t θ : ℝ}, |r - eval tot.c 0 t| ≤ G tot.e0 + G tot.e1 * |t| + 1.71e-10 →
        |t| ≤ G (TE b) → |θ| = 3 / 16 * |F (zcE b) + t| → |r - 0.085739478| ≤ 1e-8 + 0.03 * |θ|

theorem early_box {b : ℕ} {Bd : Bands} {tot : TM} (H : GoodE b Bd)
        (hpA : halfOK (TE b) (MAE b) = true) (hpB : halfOK (TE b) (MBE b) = true)
        (ga : G Bd.aA ≤ 0.125) (gb : G Bd.aB ≤ 0.128) (htot : totalG (PE b) Bd = tot)
        (hok : tot.ok = true) (hnum : NumE b tot) {θ : ℝ} (l : Bool)
        (hb : |16 * Cal.outward θ l / 3 - F (zcE b)| ≤ G (TE b)) :
        |(if l then EndsRisk.riskEarlyLower θ else EndsRisk.riskEarlyUpper θ) - 0.085739478| ≤
            1e-8 + 0.03 * |θ| := by
    have hzt : F (zcE b) + (16 * Cal.outward θ l / 3 - F (zcE b)) = 16 * Cal.outward θ l / 3 := by ring
    have e : (if l then EndsRisk.riskEarlyLower θ else EndsRisk.riskEarlyUpper θ) =
            ∫ y, gE b y (16 * Cal.outward θ l / 3 - F (zcE b)) ^ 2 * phi y := by
        cases l
        · exact riskE_upper H hpA hpB hb hzt
        · exact riskE_lower H hpA hpB hb hzt
    rw [e]
    refine hnum (box_window H hpA hpB ga gb htot hok hb) hb ?_
    rw [hzt, abs_phase]; ring

/-! ### The seven boxes -/

theorem zcF0 : F (zcE 0) = 0 := by
    unfold F; rw [show zcE 0 = 0 from rfl, Bn_eq]; norm_num

theorem teG0 : G (TE 0) = 1/8 := by
    unfold G; rw [show TE 0 = 2305843009213693952 from rfl, Bn_eq]; norm_num

theorem zcF1 : F (zcE 1) = 1/4 := by
    unfold F; rw [show zcE 1 = 4611686018427387904 from rfl, Bn_eq]; norm_num

theorem teG1 : G (TE 1) = 1/8 := by
    unfold G; rw [show TE 1 = 2305843009213693952 from rfl, Bn_eq]; norm_num

theorem zcF2 : F (zcE 2) = 5/8 := by
    unfold F; rw [show zcE 2 = 11529215046068469760 from rfl, Bn_eq]; norm_num

theorem teG2 : G (TE 2) = 1/4 := by
    unfold G; rw [show TE 2 = 4611686018427387904 from rfl, Bn_eq]; norm_num

theorem zcF3 : F (zcE 3) = 15/16 := by
    unfold F; rw [show zcE 3 = 17293822569102704640 from rfl, Bn_eq]; norm_num

theorem teG3 : G (TE 3) = 1/16 := by
    unfold G; rw [show TE 3 = 1152921504606846976 from rfl, Bn_eq]; norm_num

theorem zcF4 : F (zcE 4) = -1/4 := by
    unfold F; rw [show zcE 4 = -4611686018427387904 from rfl, Bn_eq]; norm_num

theorem teG4 : G (TE 4) = 1/8 := by
    unfold G; rw [show TE 4 = 2305843009213693952 from rfl, Bn_eq]; norm_num

theorem zcF5 : F (zcE 5) = -5/8 := by
    unfold F; rw [show zcE 5 = -11529215046068469760 from rfl, Bn_eq]; norm_num

theorem teG5 : G (TE 5) = 1/4 := by
    unfold G; rw [show TE 5 = 4611686018427387904 from rfl, Bn_eq]; norm_num

theorem zcF6 : F (zcE 6) = -15/16 := by
    unfold F; rw [show zcE 6 = -17293822569102704640 from rfl, Bn_eq]; norm_num

theorem teG6 : G (TE 6) = 1/16 := by
    unfold G; rw [show TE 6 = 1152921504606846976 from rfl, Bn_eq]; norm_num

theorem box_cover {z : ℝ} (hz : |z| ≤ 1) : ∃ b, b < 7 ∧ |z - F (zcE b)| ≤ G (TE b) := by
    rw [abs_le] at hz
    rcases le_or_gt z (-7/8) with h | h
    · exact ⟨6, by norm_num, by rw [zcF6, teG6, abs_le]; constructor <;> linarith⟩
    rcases le_or_gt z (-3/8) with h' | h'
    · exact ⟨5, by norm_num, by rw [zcF5, teG5, abs_le]; constructor <;> linarith⟩
    rcases le_or_gt z (-1/8) with h'' | h''
    · exact ⟨4, by norm_num, by rw [zcF4, teG4, abs_le]; constructor <;> linarith⟩
    rcases le_or_gt z (1/8) with g | g
    · exact ⟨0, by norm_num, by rw [zcF0, teG0, abs_le]; constructor <;> linarith⟩
    rcases le_or_gt z (3/8) with g' | g'
    · exact ⟨1, by norm_num, by rw [zcF1, teG1, abs_le]; constructor <;> linarith⟩
    rcases le_or_gt z (7/8) with g'' | g''
    · exact ⟨2, by norm_num, by rw [zcF2, teG2, abs_le]; constructor <;> linarith⟩
    · exact ⟨3, by norm_num, by rw [zcF3, teG3, abs_le]; constructor <;> linarith⟩

theorem numE0 : NumE 0 ⟨[(1581614197649716478, -33646549839459162)], 1910382603, 41951598992085520, true⟩ := by
    intro r t θ hk ht hz
    simp only [eval, aff, mul_zero, add_zero] at hk
    rw [zcF0] at hz
    rw [teG0] at ht
    unfold F G at hk; rw [Bn_eq] at hk; push_cast at hk
    rw [hz]
    rw [abs_le] at hk ⊢
    obtain ⟨k1, k2⟩ := hk
    rcases abs_cases t with ⟨e1, s1⟩ | ⟨e1, s1⟩ <;>
    rcases abs_cases (0 + t) with ⟨e2, s2⟩ | ⟨e2, s2⟩ <;>
    rw [e1] at k1 k2 ht <;> rw [e2] <;> constructor <;> linarith

theorem numE1 : NumE 1 ⟨[(1573276403793552493, -33055739449673779)], 1898869826, 41705953024198343, true⟩ := by
    intro r t θ hk ht hz
    simp only [eval, aff, mul_zero, add_zero] at hk
    rw [zcF1] at hz
    rw [teG1] at ht
    unfold F G at hk; rw [Bn_eq] at hk; push_cast at hk
    rw [hz]
    rw [abs_le] at hk ⊢
    obtain ⟨k1, k2⟩ := hk
    rcases abs_cases t with ⟨e1, s1⟩ | ⟨e1, s1⟩ <;>
    rcases abs_cases (1/4 + t) with ⟨e2, s2⟩ | ⟨e2, s2⟩ <;>
    rw [e1] at k1 k2 ht <;> rw [e2] <;> constructor <;> linarith

theorem numE2 : NumE 2 ⟨[(1561046771779680965, -32168822907328880)], 1956440584, 87793900162704038, true⟩ := by
    intro r t θ hk ht hz
    simp only [eval, aff, mul_zero, add_zero] at hk
    rw [zcF2] at hz
    rw [teG2] at ht
    unfold F G at hk; rw [Bn_eq] at hk; push_cast at hk
    rw [hz]
    rw [abs_le] at hk ⊢
    obtain ⟨k1, k2⟩ := hk
    rcases abs_cases t with ⟨e1, s1⟩ | ⟨e1, s1⟩ <;>
    rcases abs_cases (5/8 + t) with ⟨e2, s2⟩ | ⟨e2, s2⟩ <;>
    rw [e1] at k1 k2 ht <;> rw [e2] <;> constructor <;> linarith

theorem numE3 : NumE 3 ⟨[(1551109585584433328, -31429067563277294)], 1842694295, 19973063466596767, true⟩ := by
    intro r t θ hk ht hz
    simp only [eval, aff, mul_zero, add_zero] at hk
    rw [zcF3] at hz
    rw [teG3] at ht
    unfold F G at hk; rw [Bn_eq] at hk; push_cast at hk
    rw [hz]
    rw [abs_le] at hk ⊢
    obtain ⟨k1, k2⟩ := hk
    rcases abs_cases t with ⟨e1, s1⟩ | ⟨e1, s1⟩ <;>
    rcases abs_cases (15/16 + t) with ⟨e2, s2⟩ | ⟨e2, s2⟩ <;>
    rw [e1] at k1 k2 ht <;> rw [e2] <;> constructor <;> linarith

theorem numE4 : NumE 4 ⟨[(1590099648193367412, -34236993965339941)], 1926086120, 42208139160950684, true⟩ := by
    intro r t θ hk ht hz
    simp only [eval, aff, mul_zero, add_zero] at hk
    rw [zcF4] at hz
    rw [teG4] at ht
    unfold F G at hk; rw [Bn_eq] at hk; push_cast at hk
    rw [hz]
    rw [abs_le] at hk ⊢
    obtain ⟨k1, k2⟩ := hk
    rcases abs_cases t with ⟨e1, s1⟩ | ⟨e1, s1⟩ <;>
    rcases abs_cases (-1/4 + t) with ⟨e2, s2⟩ | ⟨e2, s2⟩ <;>
    rw [e1] at k1 k2 ht <;> rw [e2] <;> constructor <;> linarith

theorem numE5 : NumE 5 ⟨[(1603104481984532205, -35121985880860815)], 2039632992, 90361779487763358, true⟩ := by
    intro r t θ hk ht hz
    simp only [eval, aff, mul_zero, add_zero] at hk
    rw [zcF5] at hz
    rw [teG5] at ht
    unfold F G at hk; rw [Bn_eq] at hk; push_cast at hk
    rw [hz]
    rw [abs_le] at hk ⊢
    obtain ⟨k1, k2⟩ := hk
    rcases abs_cases t with ⟨e1, s1⟩ | ⟨e1, s1⟩ <;>
    rcases abs_cases (-5/8 + t) with ⟨e2, s2⟩ | ⟨e2, s2⟩ <;>
    rw [e1] at k1 k2 ht <;> rw [e2] <;> constructor <;> linarith

theorem numE6 : NumE 6 ⟨[(1614195255239840572, -35858871779227852)], 1986670441, 20902486025370893, true⟩ := by
    intro r t θ hk ht hz
    simp only [eval, aff, mul_zero, add_zero] at hk
    rw [zcF6] at hz
    rw [teG6] at ht
    unfold F G at hk; rw [Bn_eq] at hk; push_cast at hk
    rw [hz]
    rw [abs_le] at hk ⊢
    obtain ⟨k1, k2⟩ := hk
    rcases abs_cases t with ⟨e1, s1⟩ | ⟨e1, s1⟩ <;>
    rcases abs_cases (-15/16 + t) with ⟨e2, s2⟩ | ⟨e2, s2⟩ <;>
    rw [e1] at k1 k2 ht <;> rw [e2] <;> constructor <;> linarith

end Witsenhausen.Anchor.Discharge.EndsTM
