import AnchorCalChecks

/-! The endpoint tests of the moving boards. The outer signal is an exact
phase polynomial. The risk of the last pair is a separate scalar bound,
taken here as a hypothesis on the phase. -/

open Set

namespace Witsenhausen.Anchor.Discharge.EndsRisk

open Cal

noncomputable section

theorem test_of {H : Endpoint} {θ y b r δ K : ℝ}
        (hz : ∀ z ∈ uIcc H.x y, |2*z - b - H.b| ≤ K)
        (h : |b - H.b| * K / 25 + |r - H.risk| + δ ≤ H.rate θ) : H.Test θ y b r δ := by
    intro z hz'
    have e : ((z-b)^2/25+r) - ((z-H.b)^2/25+H.risk) =
            (H.b - b)*(2*z-b-H.b)/25 + (r - H.risk) := by ring
    have k : |(H.b - b)*(2*z-b-H.b)/25| ≤ |b - H.b| * K / 25 := by
        rw [abs_div, abs_mul, abs_sub_comm, abs_of_pos (by norm_num : (0:ℝ) < 25)]
        exact div_le_div_of_nonneg_right
            (mul_le_mul_of_nonneg_left (hz z hz') (abs_nonneg _)) (by norm_num)
    rw [e]
    linarith [abs_add_le ((H.b - b)*(2*z-b-H.b)/25) (r - H.risk)]

/-- Polynomials as coefficient lists, lowest degree first. -/
def mono : List ℝ → ℝ → ℝ
    | [], _ => 0
    | a :: l, z => a + z * mono l z

def bnd : List ℝ → ℝ → ℝ
    | [], _ => 0
    | a :: l, ρ => |a| + ρ * bnd l ρ

theorem bnd_nonneg (l : List ℝ) {ρ : ℝ} (hρ : 0 ≤ ρ) : 0 ≤ bnd l ρ := by
    induction l with
    | nil => exact le_rfl
    | cons a l ih => exact add_nonneg (abs_nonneg a) (mul_nonneg hρ ih)

theorem mono_le (l : List ℝ) {z ρ : ℝ} (hz : |z| ≤ ρ) : |mono l z| ≤ bnd l ρ := by
    induction l with
    | nil => simp [mono, bnd]
    | cons a l ih =>
        simp only [mono, bnd]
        refine (abs_add_le _ _).trans (add_le_add_left ?_ _)
        rw [abs_mul]
        exact mul_le_mul hz ih (abs_nonneg _) ((abs_nonneg z).trans hz)

/-- The deviation from the constant term is linear in `|z|`. -/
theorem mono_dev (a : ℝ) (l : List ℝ) {z ρ : ℝ} (hz : |z| ≤ ρ) :
        |mono (a :: l) z - a| ≤ bnd l ρ * |z| := by
    simp only [mono, add_sub_cancel_left, abs_mul]
    rw [mul_comm]
    exact mul_le_mul_of_nonneg_right (mono_le l hz) (abs_nonneg z)

theorem mode_one (n : ℕ) : Reference.mode 1 n = 1 := by
    induction n using Nat.strong_induction_on with
    | _ n ih =>
        match n, ih with
        | 0, _ => rfl
        | 1, _ => rfl
        | n+2, ih =>
            show 2*1*Reference.mode 1 (n+1) - Reference.mode 1 n = 1
            rw [ih (n+1) (by omega), ih n (by omega)]
            norm_num

/-- The outer value of a reflected curve is minus the sum of its coefficients. -/
theorem left_signal_zero (p : Curve) (hm : p.mirror = true) (h : p.a < p.b) :
        p.signal 0 = -∑ j, p.coeff j := by
    simp only [Curve.signal, Q_zero h, Curve.physical, hm, if_true, Curve.up, sub_self,
        mul_zero, zero_div, zero_sub, neg_neg, mode_one, mul_one]

theorem row_signal_one (p : Curve) (hm : p.mirror = false) (h : p.a < p.b) :
        p.signal 1 = ∑ j, p.coeff j := by
    have u : 2*(p.b-p.a)/(p.b-p.a) - 1 = 1 := by
        field_simp [(sub_pos.mpr h).ne']
        ring
    simp only [Curve.signal, Q_one h, Curve.physical, hm, Bool.false_eq_true, if_false,
        Curve.up, u, mode_one, mul_one]

/-! ### The final board -/

theorem phase_sum (f : Fin 16 → Fin 6 → ℤ) (z : ℝ) :
        ∑ j, Reference.phasePoly (f j) z = Reference.phasePoly (fun k => ∑ j, f j k) z := by
    simp only [Reference.phasePoly, ← Finset.sum_div, Finset.sum_add_distrib,
        ← Finset.sum_mul, Int.cast_sum]

def outerSum : Fin 6 → ℤ := ![36137533959864841, 6144235861159, 93514643, -2031, -3, -2]

theorem outer_sum : (fun k => ∑ j, Reference.curves 5 j k) = outerSum := by
    funext k
    fin_cases k <;> decide +kernel

theorem outer_mono (z : ℝ) : Reference.phasePoly outerSum z =
        mono [36137533866350195/10^15, 6144235867242/10^15, 187029310/10^15,
            -8084/10^15, -24/10^15, -32/10^15] z := by
    norm_num [Reference.phasePoly, outerSum, mono]
    ring

/-- The outer signal of the final board within its reference. -/
theorem outer_signal {z : ℝ} (hz : |z| ≤ 1/29) :
        |Reference.phasePoly outerSum z - 36.13753387| ≤ 37e-10 + 614425e-8 * |z| := by
    rw [outer_mono]
    have t := mono_dev (36137533866350195/10^15) [6144235867242/10^15, 187029310/10^15,
            -8084/10^15, -24/10^15, -32/10^15] hz
    have k : bnd [6144235867242/10^15, 187029310/10^15,
            -8084/10^15, -24/10^15, -32/10^15] (1/29) ≤ 614425e-8 := by
        norm_num [bnd, abs_of_pos, abs_of_neg]
    have c : |(36137533866350195/10^15 : ℝ) - 36.13753387| ≤ 37e-10 := by
        norm_num [abs_le]
    have u := abs_sub_le (mono [36137533866350195/10^15, 6144235867242/10^15,
        187029310/10^15, -8084/10^15, -24/10^15, -32/10^15] z) (36137533866350195/10^15) 36.13753387
    nlinarith [abs_nonneg z]

theorem cut5 (z : ℝ) : Reference.cut 5 z = 40.375 := by
    have e : Reference.edges 5 = ![40375000000000000, 0, 0, 0, 0, 0] := rfl
    rw [Reference.cut, e]
    norm_num [Reference.phasePoly]

theorem cut4_mono (z : ℝ) : Reference.cut 4 z =
        mono [31972097192235628/10^15, 6125247251865/10^15, 171336646/10^15,
            -8552/10^15, -40/10^15, -48/10^15] z := by
    have e : Reference.edges 4 =
        ![31972097277903936, 6125247245421, 85668303, -2153, -5, -3] := rfl
    rw [Reference.cut, e]
    norm_num [Reference.phasePoly, mono]
    ring

theorem cut4_range {z : ℝ} (hz : |z| ≤ 1/29) : Reference.cut 4 z ∈ Icc (31.97:ℝ) 31.98 := by
    rw [cut4_mono]
    have t := mono_dev (31972097192235628/10^15) [6125247251865/10^15, 171336646/10^15,
            -8552/10^15, -40/10^15, -48/10^15] hz
    have k : bnd [6125247251865/10^15, 171336646/10^15,
            -8552/10^15, -40/10^15, -48/10^15] (1/29) ≤ 1/100 := by
        norm_num [bnd, abs_of_pos, abs_of_neg]
    have m : bnd [6125247251865/10^15, 171336646/10^15,
            -8552/10^15, -40/10^15, -48/10^15] (1/29) * |z| ≤ 1/100 * (1/29) :=
        mul_le_mul k hz (abs_nonneg _) (by norm_num)
    rw [abs_le] at t
    constructor <;> nlinarith [t.1, t.2]

/-- The risk of the outer final pair, on the reflected side. -/
def riskLower (θ : ℝ) : ℝ :=
    let F := finalFrame θ
    risk (fit (F.left 4).m (F.left 5).m (F.left 4).signal (F.left 5).signal)
        ((F.left 5).signal 0)

/-- The risk of the outer final pair, on the positive side. -/
def riskUpper (θ : ℝ) : ℝ :=
    let F := finalFrame θ
    risk (fit (F.row false 4).m (F.row false 5).m (F.row false 4).signal (F.row false 5).signal)
        ((F.row false 5).signal 1)

theorem final_risk_lower (q : Six) :
        (movingBoard q).risk 0 0 = riskLower (midpoint q.toFirst) := by
    show _ + _ - _ = _
    rw [Board.left_zero]
    simp only [Slot.model]
    rw [add_sub_cancel_left]
    rfl

theorem final_risk_upper (q : Six) :
        (movingBoard q).risk (Fin.last 10) 1 = riskUpper (midpoint q.toFirst) := by
    show _ + _ - _ = _
    rw [Board.right_last]
    simp only [Slot.model]
    rw [add_sub_cancel_right]
    rfl

theorem final_core {θ y b r δ : ℝ} (hθ : |θ| < 0.000168175) (hy : y ∈ Ioo (39.125:ℝ) 42.3125)
        (hb : |b - 36.13753387| ≤ 37e-10 + 1.22885*|θ|)
        (hr : |r - 0.101118813| ≤ 1e-8 + 0.0175*|θ|) (hd : δ ≤ 3e-14) :
        Endpoint.final.Test θ y b r δ := by
    have hb' := abs_le.mp (hb.trans (show 37e-10 + 1.22885*|θ| ≤ 21e-5 by linarith))
    apply test_of (K := 12.3502)
    · intro z hz
      simp only [Endpoint.final] at hz ⊢
      rcases Set.mem_uIcc.mp hz with h | h <;> rw [abs_le] <;> constructor <;>
          linarith [hy.1, hy.2, hb'.1, hb'.2, h.1, h.2]
    · simp only [Endpoint.final, Endpoint.rate]
      linarith [abs_nonneg θ]

theorem outer_bound {θ : ℝ} (hθ : |θ| < 0.000168175) (l : Bool) :
        |Reference.phasePoly outerSum (200 * outward θ l) - 36.13753387| ≤
            37e-10 + 1.22885*|θ| := by
    have e : |200 * outward θ l| = 200*|θ| := by
        rw [abs_mul, abs_outward, abs_of_pos (by norm_num : (0:ℝ) < 200)]
    have t := outer_signal (z := 200 * outward θ l) (by rw [e]; linarith)
    rw [e] at t
    linarith

theorem small_phase {θ : ℝ} (hθ : |θ| < 0.000168175) (l : Bool) :
        |200 * outward θ l| ≤ 1/29 := by
    rw [abs_mul, abs_outward, abs_of_pos (by norm_num : (0:ℝ) < 200)]
    linarith

theorem final_lower
        (hR : ∀ θ : ℝ, |θ| < 0.000168175 → |riskLower θ - 0.101118813| ≤ 1e-8 + 0.0175*|θ|)
        (q : Six) (hq : finalZone q) :
        Endpoint.final.Test (midpoint q.toFirst) (q.h true)
            (-(((movingBoard q).tile 0).P.signal 0)) ((movingBoard q).risk 0 0)
            ((movingBoard q).drag 3e-14 0) := by
    have hθ : |midpoint q.toFirst| < 0.000168175 := hq.1
    have c4 := cut4_range (small_phase hθ true)
    let p := (finalFrame (midpoint q.toFirst)).left 5
    have ha : p.a = -40.375 := by
        show -Reference.cut 5 _ = _
        rw [cut5]
    have hb : p.b = -Reference.cut 4 (200 * outward (midpoint q.toFirst) true) := rfl
    have hlt : p.a < p.b := by rw [ha, hb]; linarith [c4.2]
    have sig : -(((movingBoard q).tile 0).P.signal 0) =
            Reference.phasePoly outerSum (200 * outward (midpoint q.toFirst) true) := by
        show -(p.signal 0) = _
        rw [left_signal_zero p rfl hlt, neg_neg]
        show ∑ j, Reference.phasePoly (Reference.curves 5 j) _ = _
        rw [phase_sum, outer_sum]
    have hd : (movingBoard q).drag 3e-14 0 ≤ 3e-14 := by
        show 0.1*3e-14*(p.b - p.a) ≤ 3e-14
        rw [ha, hb]
        nlinarith [c4.1]
    rw [sig, final_risk_lower]
    exact final_core hθ (hq.2.2 true) (outer_bound hθ true) (hR _ hθ) hd

theorem final_upper
        (hR : ∀ θ : ℝ, |θ| < 0.000168175 → |riskUpper θ - 0.101118813| ≤ 1e-8 + 0.0175*|θ|)
        (q : Six) (hq : finalZone q) :
        Endpoint.final.Test (midpoint q.toFirst) (q.h false)
            (((movingBoard q).tile (Fin.last 10)).P.signal 1)
            ((movingBoard q).risk (Fin.last 10) 1) ((movingBoard q).drag 3e-14 (Fin.last 10)) := by
    have hθ : |midpoint q.toFirst| < 0.000168175 := hq.1
    have c4 := cut4_range (small_phase hθ false)
    let p := (finalFrame (midpoint q.toFirst)).row false 5
    have ha : p.a = Reference.cut 4 (200 * outward (midpoint q.toFirst) false) := rfl
    have hb : p.b = 40.375 := by
        show Reference.cut 5 _ = _
        rw [cut5]
    have hlt : p.a < p.b := by rw [ha, hb]; linarith [c4.2]
    have sig : ((movingBoard q).tile (Fin.last 10)).P.signal 1 =
            Reference.phasePoly outerSum (200 * outward (midpoint q.toFirst) false) := by
        show p.signal 1 = _
        rw [row_signal_one p rfl hlt]
        show ∑ j, Reference.phasePoly (Reference.curves 5 j) _ = _
        rw [phase_sum, outer_sum]
    have hd : (movingBoard q).drag 3e-14 (Fin.last 10) ≤ 3e-14 := by
        show 0.1*3e-14*(p.b - p.a) ≤ 3e-14
        rw [ha, hb]
        nlinarith [c4.1]
    rw [sig, final_risk_upper]
    exact final_core hθ (hq.2.2 false) (outer_bound hθ false) (hR _ hθ) hd

/-! ### The early board -/

theorem nine_sum (f : Fin 16 → Fin 10 → ℤ) (z : ℝ) :
        ∑ j, Nine.eval (f j) z = Nine.eval (fun k => ∑ j, f j k) z := by
    simp only [Nine.eval, ← Finset.sum_div, Int.cast_sum, Finset.sum_mul]
    rw [Finset.sum_comm]

def earlySum : Fin 10 → ℤ :=
    ![2803332329242916, 21384368522890, 11424762643, -13854080, -129333, -1810, -19, 1, 0, 0]

theorem early_sum : (fun k => ∑ j, Nine.curves 4 j k) = earlySum := by
    funext k
    fin_cases k <;> decide +kernel

theorem nine_mono (c : Fin 10 → ℤ) (z : ℝ) : Nine.eval c z =
        mono [(c 0 - c 2 + c 4 - c 6 + c 8 : ℝ)/10^14,
            (c 1 - 3*c 3 + 5*c 5 - 7*c 7 + 9*c 9 : ℝ)/10^14,
            (2*c 2 - 8*c 4 + 18*c 6 - 32*c 8 : ℝ)/10^14,
            (4*c 3 - 20*c 5 + 56*c 7 - 120*c 9 : ℝ)/10^14,
            (8*c 4 - 48*c 6 + 160*c 8 : ℝ)/10^14,
            (16*c 5 - 112*c 7 + 432*c 9 : ℝ)/10^14,
            (32*c 6 - 256*c 8 : ℝ)/10^14, (64*c 7 - 576*c 9 : ℝ)/10^14,
            (128*c 8 : ℝ)/10^14, (256*c 9 : ℝ)/10^14] z := by
    simp only [Nine.eval, Fin.sum_univ_succ, Fin.sum_univ_zero, Reference.mode, mono]
    simp only [Fin.succ_zero_eq_one, Fin.succ_one_eq_two, Fin.val_one, Fin.val_two,
        Fin.val_succ]
    norm_num [Reference.mode]
    simp only [show (Fin.succ 2 : Fin 10) = 3 from rfl, show ((Fin.succ 2).succ : Fin 10) = 4 from rfl,
        show ((Fin.succ 2).succ.succ : Fin 10) = 5 from rfl,
        show ((Fin.succ 2).succ.succ.succ : Fin 10) = 6 from rfl,
        show ((Fin.succ 2).succ.succ.succ.succ : Fin 10) = 7 from rfl,
        show ((Fin.succ 2).succ.succ.succ.succ.succ : Fin 10) = 8 from rfl,
        show ((Fin.succ 2).succ.succ.succ.succ.succ.succ : Fin 10) = 9 from rfl]
    ring

theorem nine_vec (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 : ℤ) (z : ℝ) :
        Nine.eval ![c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] z =
        mono [(c0 - c2 + c4 - c6 + c8 : ℝ)/10^14,
            (c1 - 3*c3 + 5*c5 - 7*c7 + 9*c9 : ℝ)/10^14,
            (2*c2 - 8*c4 + 18*c6 - 32*c8 : ℝ)/10^14,
            (4*c3 - 20*c5 + 56*c7 - 120*c9 : ℝ)/10^14,
            (8*c4 - 48*c6 + 160*c8 : ℝ)/10^14,
            (16*c5 - 112*c7 + 432*c9 : ℝ)/10^14,
            (32*c6 - 256*c8 : ℝ)/10^14, (64*c7 - 576*c9 : ℝ)/10^14,
            (128*c8 : ℝ)/10^14, (256*c9 : ℝ)/10^14] z := by
    rw [nine_mono]
    rfl

theorem early_mono (z : ℝ) : Nine.eval earlySum z =
        mono [2803320904350959/10^14, 21384410076073/10^14, 22850559608/10^14,
            -55380064/10^14, -1033752/10^14, -29072/10^14, -608/10^14, 64/10^14, 0, 0] z := by
    have h0 : earlySum 0 = 2803332329242916 := rfl
    have h1 : earlySum 1 = 21384368522890 := rfl
    have h2 : earlySum 2 = 11424762643 := rfl
    have h3 : earlySum 3 = -13854080 := rfl
    have h4 : earlySum 4 = -129333 := rfl
    have h5 : earlySum 5 = -1810 := rfl
    have h6 : earlySum 6 = -19 := rfl
    have h7 : earlySum 7 = 1 := rfl
    have h8 : earlySum 8 = 0 := rfl
    have h9 : earlySum 9 = 0 := rfl
    rw [nine_mono, h0, h1, h2, h3, h4, h5, h6, h7, h8, h9]
    norm_num

theorem early_signal {z : ℝ} (hz : |z| ≤ 1) :
        |Nine.eval earlySum z - 28.03320904| ≤ 36e-10 + 21407318e-8 * |z| := by
    rw [early_mono]
    have t := mono_dev (2803320904350959/10^14) [21384410076073/10^14, 22850559608/10^14,
        -55380064/10^14, -1033752/10^14, -29072/10^14, -608/10^14, 64/10^14, 0, 0] hz
    have k : bnd [21384410076073/10^14, 22850559608/10^14, -55380064/10^14, -1033752/10^14,
        -29072/10^14, -608/10^14, 64/10^14, 0, 0] 1 ≤ 21407318e-8 := by
        norm_num [bnd, abs_of_pos, abs_of_neg]
    have c : |(2803320904350959/10^14 : ℝ) - 28.03320904| ≤ 36e-10 := by norm_num [abs_le]
    have u := abs_sub_le (mono [2803320904350959/10^14, 21384410076073/10^14,
        22850559608/10^14, -55380064/10^14, -1033752/10^14, -29072/10^14, -608/10^14,
        64/10^14, 0, 0] z) (2803320904350959/10^14) 28.03320904
    nlinarith [abs_nonneg z]

theorem nine4 (z : ℝ) : Nine.eval (Nine.edges 4) z = 31.625 := by
    have e : Nine.edges 4 = ![3162500000000000, 0, 0, 0, 0, 0, 0, 0, 0, 0] := rfl
    rw [e, nine_vec]
    norm_num [mono]

theorem nine3_range {z : ℝ} (hz : |z| ≤ 1) : Nine.eval (Nine.edges 3) z ∈ Icc (23.94:ℝ) 24.39 := by
    have e : Nine.edges 3 = ![2416893675220715, 21390712354269, 10240169551, -8850972, -42025,
        -120, 3, 0, 0, 0] := rfl
    have m : Nine.eval (Nine.edges 3) z = mono [2416883435009136/10^14, 21390738906585/10^14,
            20480675356/10^14, -35401488/10^14, -336344/10^14, -1920/10^14, 96/10^14, 0, 0, 0] z := by
        rw [e, nine_vec]
        norm_num
    rw [m]
    have t := mono_dev (2416883435009136/10^14) [21390738906585/10^14,
            20480675356/10^14, -35401488/10^14, -336344/10^14, -1920/10^14, 96/10^14, 0, 0, 0] hz
    have k : bnd [21390738906585/10^14, 20480675356/10^14, -35401488/10^14, -336344/10^14,
            -1920/10^14, 96/10^14, 0, 0, 0] 1 ≤ 22/100 := by
        norm_num [bnd, abs_of_pos, abs_of_neg]
    have n : bnd [21390738906585/10^14, 20480675356/10^14, -35401488/10^14, -336344/10^14,
            -1920/10^14, 96/10^14, 0, 0, 0] 1 * |z| ≤ 22/100 * 1 :=
        mul_le_mul k hz (abs_nonneg _) (by norm_num)
    rw [abs_le] at t
    constructor <;> nlinarith [t.1, t.2]

def riskEarlyLower (θ : ℝ) : ℝ :=
    let F := Nine.atPhase θ
    risk (fit (F.left 3).m (F.left 4).m (F.left 3).signal (F.left 4).signal)
        ((F.left 4).signal 0)

def riskEarlyUpper (θ : ℝ) : ℝ :=
    let F := Nine.atPhase θ
    risk (fit (F.row false 3).m (F.row false 4).m (F.row false 3).signal (F.row false 4).signal)
        ((F.row false 4).signal 1)

theorem early_risk_lower (e : Extended) :
        (early e).risk 0 0 = riskEarlyLower (midpoint e.toFirst) := by
    show _ + _ - _ = _
    rw [Board.left_zero]
    simp only [Slot.model]
    rw [add_sub_cancel_left]
    rfl

theorem early_risk_upper (e : Extended) :
        (early e).risk (Fin.last 8) 1 = riskEarlyUpper (midpoint e.toFirst) := by
    show _ + _ - _ = _
    rw [Board.right_last]
    simp only [Slot.model]
    rw [add_sub_cancel_right]
    rfl

theorem early_core {θ y b r δ : ℝ} (hθ : |θ| < 3/16) (hy : y ∈ Ioc (29.78125:ℝ) 32.5)
        (hb : |b - 28.03320904| ≤ 36e-10 + 1.14173*|θ|)
        (hr : |r - 0.085739478| ≤ 1e-8 + 0.03*|θ|) (hd : δ ≤ 2e-12) :
        Endpoint.early.Test θ y b r δ := by
    have hb' := abs_le.mp (hb.trans (show 36e-10 + 1.14173*|θ| ≤ 2141e-4 by linarith))
    apply test_of (K := 9.148)
    · intro z hz
      simp only [Endpoint.early] at hz ⊢
      rcases Set.mem_uIcc.mp hz with h | h <;> rw [abs_le] <;> constructor <;>
          linarith [hy.1, hy.2, hb'.1, hb'.2, h.1, h.2]
    · simp only [Endpoint.early, Endpoint.rate]
      linarith [abs_nonneg θ]

theorem early_phase {θ : ℝ} (hθ : |θ| < 3/16) (l : Bool) : |16 * outward θ l / 3| ≤ 1 := by
    rw [abs_div, abs_mul, abs_outward, abs_of_pos (by norm_num : (0:ℝ) < 16),
        abs_of_pos (by norm_num : (0:ℝ) < 3)]
    linarith

theorem early_bound {θ : ℝ} (hθ : |θ| < 3/16) (l : Bool) :
        |Nine.eval earlySum (16 * outward θ l / 3) - 28.03320904| ≤ 36e-10 + 1.14173*|θ| := by
    have t := early_signal (early_phase hθ l)
    rw [abs_div, abs_mul, abs_outward, abs_of_pos (by norm_num : (0:ℝ) < 16),
        abs_of_pos (by norm_num : (0:ℝ) < 3)] at t
    linarith [abs_nonneg θ]

theorem early_lower
        (hR : ∀ θ : ℝ, |θ| < 3/16 → |riskEarlyLower θ - 0.085739478| ≤ 1e-8 + 0.03*|θ|)
        (e : Extended) (_ : ∀ l, RankBox e l) (hm : Moving e) :
        Endpoint.early.Test (midpoint e.toFirst) (e.moving true)
            (-(((early e).tile 0).P.signal 0)) ((early e).risk 0 0)
            ((early e).drag 2e-12 0) := by
    have hθ : |midpoint e.toFirst| < 3/16 := hm.shift
    have c3 := nine3_range (early_phase hθ true)
    let p := (Nine.atPhase (midpoint e.toFirst)).left 4
    have ha : p.a = -31.625 := by
        show -Nine.eval (Nine.edges 4) _ = _
        rw [nine4]
    have hb : p.b = -Nine.eval (Nine.edges 3) (16 * outward (midpoint e.toFirst) true / 3) := rfl
    have hlt : p.a < p.b := by rw [ha, hb]; linarith [c3.2]
    have sig : -(((early e).tile 0).P.signal 0) =
            Nine.eval earlySum (16 * outward (midpoint e.toFirst) true / 3) := by
        show -(p.signal 0) = _
        rw [left_signal_zero p rfl hlt, neg_neg]
        show ∑ j, Nine.eval (Nine.curves 4 j) _ = _
        rw [nine_sum, early_sum]
    have hd : (early e).drag 2e-12 0 ≤ 2e-12 := by
        show 0.1*2e-12*(p.b - p.a) ≤ 2e-12
        rw [ha, hb]
        nlinarith [c3.1]
    rw [sig, early_risk_lower]
    exact early_core hθ (hm.position true) (early_bound hθ true) (hR _ hθ) hd

theorem early_upper
        (hR : ∀ θ : ℝ, |θ| < 3/16 → |riskEarlyUpper θ - 0.085739478| ≤ 1e-8 + 0.03*|θ|)
        (e : Extended) (_ : ∀ l, RankBox e l) (hm : Moving e) :
        Endpoint.early.Test (midpoint e.toFirst) (e.moving false)
            (((early e).tile (Fin.last 8)).P.signal 1) ((early e).risk (Fin.last 8) 1)
            ((early e).drag 2e-12 (Fin.last 8)) := by
    have hθ : |midpoint e.toFirst| < 3/16 := hm.shift
    have c3 := nine3_range (early_phase hθ false)
    let p := (Nine.atPhase (midpoint e.toFirst)).row false 4
    have ha : p.a = Nine.eval (Nine.edges 3) (16 * outward (midpoint e.toFirst) false / 3) := rfl
    have hb : p.b = 31.625 := by
        show Nine.eval (Nine.edges 4) _ = _
        rw [nine4]
    have hlt : p.a < p.b := by rw [ha, hb]; linarith [c3.2]
    have sig : ((early e).tile (Fin.last 8)).P.signal 1 =
            Nine.eval earlySum (16 * outward (midpoint e.toFirst) false / 3) := by
        show p.signal 1 = _
        rw [row_signal_one p rfl hlt]
        show ∑ j, Nine.eval (Nine.curves 4 j) _ = _
        rw [nine_sum, early_sum]
    have hd : (early e).drag 2e-12 (Fin.last 8) ≤ 2e-12 := by
        show 0.1*2e-12*(p.b - p.a) ≤ 2e-12
        rw [ha, hb]
        nlinarith [c3.1]
    rw [sig, early_risk_upper]
    exact early_core hθ (hm.position false) (early_bound hθ false) (hR _ hθ) hd

end

end Witsenhausen.Anchor.Discharge.EndsRisk
