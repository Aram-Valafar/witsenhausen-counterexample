import Discharge.ValueFirstSheetR
import Discharge.ValueSecondReceiver
import Discharge.ValueSecondAcc

/-! Signed site sums and the polynomial they certify on all eight bands. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR

open Frozen Set MeasureTheory ValueSecondGrid
open scoped Interval
noncomputable section
set_option exponentiation.threshold 1024

structure Checked : Prop where
    grid : Verified
    blocks : ∀ q : Fin 86, chunk q = receipt q

private def partialSum : ℕ → SheetRState
    | 0 => sheetR_k0
    | q + 1 => sheetRAdd (partialSum q) (receipt q)

set_option maxRecDepth 30000 in
set_option maxHeartbeats 30000000 in
private theorem partialSum_eq : partialSum 86 = sheetRFinal := by decide +kernel

private theorem sheetR_complete (ok : Checked) : SheetR (72 * 608) sheetRFinal := by
    have step (q : ℕ) (hq : q ≤ 86) : SheetR (min 43776 (512*q)) (partialSum q) := by
        induction q with
        | zero => exact .start
        | succ q ih =>
            have e : min 43776 (512*(q+1)) = min 43776 (512*q) + chunkLen q := by
                unfold chunkLen
                omega
            rw [e]
            refine SheetR.step (b := receipt q) (ih (by omega)) ?_ rfl
            rw [min_eq_right (by omega : 512*q ≤ 43776)]
            exact ok.blocks ⟨q, by omega⟩
    rw [← partialSum_eq]
    exact step 86 le_rfl

private theorem bandSpec_c0 (i : Fin 8) :
        large.coeff i (0 : Fin 26) = ((packedBand i).c0Int : ℝ) / E28N := by
    have h : 0 ≤ coefficients i 0 := by revert i; decide +kernel
    change (coefficients i 0 : ℝ) / 10^28 = (↑(coefficients i 0).toNat : ℝ) / (↑(10^28 : ℕ) : ℝ)
    rw [← Int.cast_natCast, Int.toNat_of_nonneg h, Nat.cast_pow, Nat.cast_ofNat]

private theorem check_c0_meta (i : Fin 8) :
        (packedBand i).c0sc < 55 * sc192 ∧
        (packedBand i).c0T = (packedBand i).c0Int * 608 ∧
        (packedBand i).c0sc = ((packedBand i).c0Int * sc192) / 10^28 ∧
        (packedBand i).c0Int ≤ 542 * 10^27 := by revert i; decide +kernel

private theorem mref_c0_bounds (i : Fin 8) :
        0 ≤ large.coeff i (0 : Fin 26) ∧ large.coeff i (0 : Fin 26) ≤ 54.2 := by
    rw [bandSpec_c0]
    have h : ((packedBand i).c0Int : ℝ) ≤ 542 * 10^27 := by
        exact_mod_cast (check_c0_meta i).2.2.2
    unfold E28N
    push_cast
    exact ⟨by positivity, by linarith⟩

private theorem sc192_pos : 0 < sc192 := by decide +kernel
private theorem sc192_rpos : (0 : ℝ) < sc192 := Nat.cast_pos.mpr sc192_pos
private theorem sc192_ge : (2e57 : ℝ) ≤ sc192 := by
    have h : 2 * 10^57 ≤ sc192 := by decide +kernel
    rw [show (2e57 : ℝ) = ((2 * 10^57 : ℕ) : ℝ) by norm_num]
    exact_mod_cast h

private theorem val192_nonneg (n : ℕ) : 0 ≤ val192 n :=
    div_nonneg (Nat.cast_nonneg _) sc192_rpos.le

private theorem val192_le {n : ℕ} (h : n ≤ sc192) : |val192 n| ≤ 1 := by
    rw [abs_of_nonneg (val192_nonneg _), val192, div_le_one sc192_rpos]
    exact_mod_cast h

private theorem val192_round (a : ℕ) {b : ℕ} (hb : 0 < b) :
        |val192 (a / b) - (a : ℝ) / b / sc192| ≤ 5e-58 := by
    rw [val192, ← sub_div, abs_div, abs_of_pos sc192_rpos]
    have hr := ScalarIntegrals.Fixed.rounded a hb
    have h1 : |(((a / b : ℕ) : ℝ) - (a : ℝ) / b)| / sc192 ≤ 1 / (sc192 : ℝ) :=
        div_le_div_of_nonneg_right hr sc192_rpos.le
    have h2 : 1 / (sc192 : ℝ) ≤ 5e-58 := by
        rw [div_le_iff₀ sc192_rpos]
        linarith [sc192_ge]
    exact h1.trans h2

private theorem trunc_mul192 (a b : ℕ) :
        |val192 ((a * b) >>> 192) - val192 a * val192 b| ≤ 5e-58 := by
    rw [Nat.shiftRight_eq_div_pow]
    have eq : val192 a * val192 b = ((a * b : ℕ) : ℝ) / sc192 / sc192 := by
        unfold val192; push_cast; ring
    rw [eq]
    exact val192_round (a * b) sc192_pos

private theorem shr192_mul_le (a u2 : ℕ) (hu : u2 ≤ sc192) : (a * u2) >>> 192 ≤ a := by
    rw [Nat.shiftRight_eq_div_pow]
    have hsc : sc192 = 2^192 := rfl
    exact (Nat.div_le_div_right (Nat.mul_le_mul_left a (hsc ▸ hu))).trans_eq
        (Nat.mul_div_cancel a (Nat.pow_pos (by decide : 0 < 2)))
private theorem sq_le_of_abs_le {x a : ℝ} (h : |x| ≤ a) : x ^ 2 ≤ a ^ 2 := by
    rw [← sq_abs x]; exact pow_le_pow_left₀ (abs_nonneg _) h 2

private theorem decay192_spec (a : ℕ) {b : ℕ} (hb : 0 < b) :
        decay192 a b ≤ sc192 ∧
        |val192 (decay192 a b) - Real.exp (-((a : ℝ) / b))| ≤ 1e-57 := by
    obtain ⟨h, e⟩ := ScalarIntegrals.Fixed.decay_spec a hb
    refine ⟨(Nat.div_le_div_right h).trans (by decide +kernel), ?_⟩
    have r := val192_round (ScalarIntegrals.Fixed.decay a b) (by decide : 0 < 2^320)
    have eq : (↑(ScalarIntegrals.Fixed.decay a b) : ℝ) / ↑(2^320 : ℕ) / sc192 =
            ScalarIntegrals.Fixed.value (ScalarIntegrals.Fixed.decay a b) := by
        unfold ScalarIntegrals.Fixed.value ScalarIntegrals.Fixed.scale sc192
        push_cast
        ring
    rw [eq] at r
    exact (abs_sub_le _ _ _).trans ((add_le_add r e).trans (by norm_num))


def bandState (st : SheetRState) (i : Fin 8) : SheetRBand :=
    match i with
    | ⟨0, _⟩ => st.b0
    | ⟨1, _⟩ => st.b1
    | ⟨2, _⟩ => st.b2
    | ⟨3, _⟩ => st.b3
    | ⟨4, _⟩ => st.b4
    | ⟨5, _⟩ => st.b5
    | ⟨6, _⟩ => st.b6
    | ⟨7, _⟩ => st.b7

private def bandField (slot : Fin 8) (b : SheetRBand) : ℕ :=
    match slot with
    | ⟨0, _⟩ => b.a0
    | ⟨1, _⟩ => b.a1
    | ⟨2, _⟩ => b.c0
    | ⟨3, _⟩ => b.c1
    | ⟨4, _⟩ => b.b0p
    | ⟨5, _⟩ => b.b0n
    | ⟨6, _⟩ => b.b1p
    | ⟨7, _⟩ => b.b1n

private theorem bandState_add (x y : SheetRState) (i : Fin 8) :
        bandState (sheetRAdd x y) i = sheetRAddBand (bandState x i) (bandState y i) := by
    fin_cases i <;> rfl

private theorem bandField_add (x y : SheetRBand) (slot : Fin 8) :
        bandField slot (sheetRAddBand x y) = bandField slot x + bandField slot y := by
    fin_cases slot <;> rfl

private theorem sheetRStepBand_field (c0T c0sc y_T g_nat : ℕ) (sgn : Bool) (st : SheetRBand) (slot : Fin 8) :
        bandField slot (sheetRStepBand c0T c0sc y_T g_nat sgn st) =
            bandField slot st + bandField slot (sheetRDeltaBand c0T c0sc y_T g_nat sgn) := by
    rcases st with ⟨a0, a1, c0, c1, b0p, b0n, b1p, b1n⟩
    unfold sheetRStepBand sheetRDeltaBand
    set p_t := if sgn then (true, y_T + c0T) else if y_T ≥ c0T then (false, y_T - c0T) else (true, c0T - y_T)
    dsimp only
    by_cases hcut : p_t.2 > CUT15
    · rw [if_pos hcut, if_pos hcut]; fin_cases slot <;> simp [bandField, sheetRZero]
    · rw [if_neg hcut, if_neg hcut]
      set p_d := if sgn then (false, c0sc + g_nat) else if c0sc ≥ g_nat then (false, c0sc - g_nat) else (true, g_nat - c0sc)
      rcases p_t.1 with _ | _ <;> rcases p_d.1 with _ | _ <;> fin_cases slot <;> simp [bandField]

private theorem sheetRStepPair_field (c0T c0sc y_T g_nat : ℕ) (b : SheetRBand) (slot : Fin 8) :
        bandField slot (sheetRStepBand c0T c0sc y_T g_nat true
            (sheetRStepBand c0T c0sc y_T g_nat false b)) =
        bandField slot b + bandField slot (sheetRAddBand
            (sheetRDeltaBand c0T c0sc y_T g_nat false)
            (sheetRDeltaBand c0T c0sc y_T g_nat true)) := by
    rw [sheetRStepBand_field, sheetRStepBand_field, bandField_add, Nat.add_assoc]

private theorem sheetRStepSiteGen_field (c0T0 c0sc0 c0T1 c0sc1 c0T2 c0sc2 c0T3 c0sc3 c0T4 c0sc4 c0T5 c0sc5 c0T6 c0sc6 c0T7 c0sc7 y_T g_nat : ℕ)
        (st : SheetRState) (i : Fin 8) (slot : Fin 8) :
        bandField slot (bandState (sheetRStepSiteGen c0T0 c0sc0 c0T1 c0sc1 c0T2 c0sc2 c0T3 c0sc3 c0T4 c0sc4 c0T5 c0sc5 c0T6 c0sc6 c0T7 c0sc7 y_T g_nat st) i) =
            bandField slot (bandState st i) +
            bandField slot (bandState (sheetRSiteGen c0T0 c0sc0 c0T1 c0sc1 c0T2 c0sc2 c0T3 c0sc3 c0T4 c0sc4 c0T5 c0sc5 c0T6 c0sc6 c0T7 c0sc7 y_T g_nat) i) := by
    rcases i with ⟨i, hi⟩
    match i, hi with
    | 0, _ => exact sheetRStepPair_field c0T0 c0sc0 y_T g_nat st.b0 slot
    | 1, _ => exact sheetRStepPair_field c0T1 c0sc1 y_T g_nat st.b1 slot
    | 2, _ => exact sheetRStepPair_field c0T2 c0sc2 y_T g_nat st.b2 slot
    | 3, _ => exact sheetRStepPair_field c0T3 c0sc3 y_T g_nat st.b3 slot
    | 4, _ => exact sheetRStepPair_field c0T4 c0sc4 y_T g_nat st.b4 slot
    | 5, _ => exact sheetRStepPair_field c0T5 c0sc5 y_T g_nat st.b5 slot
    | 6, _ => exact sheetRStepPair_field c0T6 c0sc6 y_T g_nat st.b6 slot
    | 7, _ => exact sheetRStepPair_field c0T7 c0sc7 y_T g_nat st.b7 slot

private theorem sheetRStepSite_field (k : ℕ) (st : SheetRState) (i : Fin 8) (slot : Fin 8) :
        bandField slot (bandState (sheetRStepSite k st) i) =
            bandField slot (bandState st i) + bandField slot (bandState (sheetRSite k) i) :=
    sheetRStepSiteGen_field (packedBand 0).c0T (packedBand 0).c0sc (packedBand 1).c0T (packedBand 1).c0sc
        (packedBand 2).c0T (packedBand 2).c0sc (packedBand 3).c0T (packedBand 3).c0sc
        (packedBand 4).c0T (packedBand 4).c0sc (packedBand 5).c0T (packedBand 5).c0sc
        (packedBand 6).c0T (packedBand 6).c0sc (packedBand 7).c0T (packedBand 7).c0sc (k * 10^28) (evalG192 k) st i slot

private theorem iterNat_zero {α : Type} (step : ℕ → α → α) (k : ℕ) (st : α) :
        iterNat step 0 k st = st := rfl
private theorem iterNat_succ {α : Type} (step : ℕ → α → α) (n k : ℕ) (st : α) :
        iterNat step (n + 1) k st = iterNat step n (k + 1) (step k st) := rfl

private theorem sheetRRun_zero (k : ℕ) (st : SheetRState) : sheetRRun 0 k st = st :=
    iterNat_zero sheetRStepSite k st
private theorem sheetRRun_succ (n k : ℕ) (st : SheetRState) :
        sheetRRun (n + 1) k st = sheetRRun n (k + 1) (sheetRStepSite k st) :=
    iterNat_succ sheetRStepSite n k st

private theorem sheetRRun_field (n : ℕ) :
        ∀ (k : ℕ) (st : SheetRState) (i : Fin 8) (slot : Fin 8),
        bandField slot (bandState (sheetRRun n k st) i) =
            bandField slot (bandState st i) +
            ∑ j ∈ Finset.range n, bandField slot (bandState (sheetRSite (k + j)) i) := by
    induction n with
    | zero => intro k st i slot; rw [sheetRRun_zero, Finset.sum_range_zero, Nat.add_zero]
    | succ n ih =>
        intro k st i slot
        rw [sheetRRun_succ, ih (k + 1), sheetRStepSite_field, Finset.sum_range_succ']
        have hcongr : (∑ j ∈ Finset.range n, bandField slot (bandState (sheetRSite (k + 1 + j)) i)) =
                ∑ j ∈ Finset.range n, bandField slot (bandState (sheetRSite (k + (j + 1))) i) :=
            Finset.sum_congr rfl fun j _ => by rw [show k + 1 + j = k + (j + 1) by omega]
        rw [hcongr, Nat.add_zero]; omega

private theorem sheetR_field {p : ℕ} {s : SheetRState} (h : SheetR p s) (i : Fin 8) (slot : Fin 8) :
        bandField slot (bandState s i) =
            bandField slot (bandState sheetR_k0 i) +
            ∑ j ∈ Finset.range p, bandField slot (bandState (sheetRSite (j + 1)) i) := by
    induction h with
    | start => rw [Finset.sum_range_zero, Nat.add_zero]
    | @step p n s b t _ hb hadd ih =>
        rw [← hadd, bandState_add, bandField_add, ih, ← hb, sheetRRun_field,
            show bandField slot (bandState sheetRZeroState i) = 0 by fin_cases i <;> fin_cases slot <;> rfl,
            Nat.zero_add, Finset.sum_range_add]
        have hcongr : (∑ j ∈ Finset.range n, bandField slot (bandState (sheetRSite (p + 1 + j)) i)) =
                ∑ j ∈ Finset.range n, bandField slot (bandState (sheetRSite (p + j + 1)) i) :=
            Finset.sum_congr rfl fun j _ => by rw [show p + 1 + j = p + j + 1 by omega]
        rw [hcongr, Nat.add_assoc]

private theorem sheetRFinal_field (ok : Checked) (i : Fin 8) (slot : Fin 8) :
        bandField slot (bandState sheetRFinal i) =
            bandField slot (bandState sheetR_k0 i) +
            ∑ j : Fin (72 * 608), bandField slot (bandState (sheetRSite (j.val + 1)) i) := by
    have h := sheetR_field (sheetR_complete ok) i slot
    rw [h, Fin.sum_univ_eq_sum_range (fun j => bandField slot (bandState (sheetRSite (j + 1)) i))]

private def pack75 (f : Fin 75 → ℕ) : ℕ := ∑ m : Fin 75, f m * B416R ^ m.val
private def lane416 (x m : ℕ) : ℕ := (x >>> (416 * m)) &&& MASK416

private theorem pack75_zero : pack75 (fun _ => 0) = 0 := by simp [pack75]

private theorem pack75_add (f g : Fin 75 → ℕ) :
        pack75 f + pack75 g = pack75 (fun m => f m + g m) := by
    unfold pack75; rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun m _ => (Nat.add_mul _ _ _).symm

private theorem pack75_mul (w : ℕ) (f : Fin 75 → ℕ) :
        w * pack75 f = pack75 (fun m => w * f m) := by
    unfold pack75; rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun m _ => (Nat.mul_assoc _ _ _).symm

private theorem pack75_sum {α : Type*} (s : Finset α) (f : α → Fin 75 → ℕ) :
        (∑ a ∈ s, pack75 (f a)) = pack75 (fun m => ∑ a ∈ s, f a m) := by
    unfold pack75; rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun m _ => (Finset.sum_mul _ _ _).symm

private theorem packPowsLoop_eq (u : ℕ) :
        ∀ (n k acc : ℕ),
        packPowsLoop u n (pow192 u k) (416 * k) acc =
            acc + ∑ j ∈ Finset.range n, pow192 u (k + j) * B416R ^ (k + j) := by
    intro n
    induction n with
    | zero => intro k acc; simp [packPowsLoop]
    | succ n ih =>
        intro k acc
        have hsh : pow192 u k <<< (416 * k) = pow192 u k * B416R ^ k := by
            rw [Nat.shiftLeft_eq, B416R, B208, ← pow_add, ← pow_mul, show (208 + 208) * k = 416 * k by omega]
        have hstep : ((pow192 u k * u) >>> 192) = pow192 u (k + 1) := rfl
        have h416 : 416 * k + 416 = 416 * (k + 1) := by ring
        rw [packPowsLoop, hstep, h416, hsh, ih (k + 1), Finset.sum_range_succ']
        simp only [Nat.add_zero]
        have hcongr : (∑ j ∈ Finset.range n, pow192 u (k + 1 + j) * B416R ^ (k + 1 + j)) =
                ∑ j ∈ Finset.range n, pow192 u (k + (j + 1)) * B416R ^ (k + (j + 1)) :=
            Finset.sum_congr rfl fun j _ => by rw [show k + 1 + j = k + (j + 1) by omega]
        rw [hcongr]; ring

private theorem packPows416_eq_pack75 (u : ℕ) :
        packPows416 u = pack75 (fun m => pow192 u m.val) := by
    unfold packPows416 pack75
    have h := packPowsLoop_eq u 75 0 0
    simp only [pow192, Nat.mul_zero, Nat.zero_add] at h
    rw [h, Fin.sum_univ_eq_sum_range (fun x => pow192 u x * B416R ^ x)]

private theorem sum_lt_pow_base {b : ℕ} :
        ∀ (n : ℕ) (f : ℕ → ℕ), (∀ k < n, f k < b) →
        (∑ k ∈ Finset.range n, f k * b ^ k) < b ^ n := by
    intro n
    induction n with
    | zero => intro f _; simp
    | succ n ih =>
        intro f hf
        rw [Finset.sum_range_succ, pow_succ]
        have h1 : (∑ k ∈ Finset.range n, f k * b ^ k) < b ^ n :=
            ih f (fun k hk => hf k (Nat.lt_succ_of_lt hk))
        have h2 : f n + 1 ≤ b := hf n (Nat.lt_succ_self n)
        calc (∑ k ∈ Finset.range n, f k * b ^ k) + f n * b ^ n
            < b ^ n + f n * b ^ n := Nat.add_lt_add_right h1 _
          _ = (f n + 1) * b ^ n := by ring
          _ ≤ b * b ^ n := Nat.mul_le_mul_right _ h2
          _ = b ^ n * b := Nat.mul_comm _ _

private theorem lane416_pack75_gen (b : ℕ) (hb : 0 < b) (f : Fin 75 → ℕ) (hf : ∀ m, f m < b) (m : Fin 75) :
        ((∑ k : Fin 75, f k * b ^ k.val) / b ^ m.val) % b = f m := by
    let g : ℕ → ℕ := fun k => if h : k < 75 then f ⟨k, h⟩ else 0
    have hsum_eq : (∑ k : Fin 75, f k * b ^ k.val) = ∑ k ∈ Finset.range 75, g k * b ^ k := by
        rw [← Fin.sum_univ_eq_sum_range (fun k => g k * b ^ k)]
        refine Finset.sum_congr rfl fun k _ => ?_
        simp only [g, dif_pos k.isLt, Fin.eta]
    have hsplit : ∑ k ∈ Finset.range 75, g k * b ^ k =
            (∑ k ∈ Finset.range m.val, g k * b ^ k) +
            (f m + (∑ j ∈ Finset.range (74 - m.val), g (m.val + 1 + j) * b ^ j) * b) * b ^ m.val := by
        have h1 : 75 = m.val + (1 + (74 - m.val)) := by omega
        conv_lhs => rw [h1, Finset.sum_range_add, Finset.sum_range_add]
        simp only [Finset.sum_range_one, Nat.add_zero, g, dif_pos m.isLt, Fin.eta]
        rw [add_mul, mul_assoc, Finset.sum_mul]
        refine congrArg (fun x => (∑ k ∈ Finset.range m.val, g k * b ^ k) + (f m * b ^ m.val + x)) ?_
        refine Finset.sum_congr rfl fun j _ => ?_
        have he : m.val + (1 + j) = m.val + 1 + j := by omega
        rw [he, mul_assoc]
        refine congrArg (g (m.val + 1 + j) * ·) ?_
        rw [← mul_assoc, ← pow_succ, ← pow_add, show m.val + 1 + j = j + 1 + m.val by omega]
    have hlo : (∑ k ∈ Finset.range m.val, g k * b ^ k) < b ^ m.val := by
        refine sum_lt_pow_base m.val g fun k hk => ?_
        have hk31 : k < 75 := hk.trans m.isLt
        simp only [g, dif_pos hk31]; exact hf ⟨k, hk31⟩
    rw [hsum_eq, hsplit, Nat.add_mul_div_right _ _ (Nat.pow_pos hb),
        Nat.div_eq_of_lt hlo, Nat.zero_add,
        Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt (hf m)]

private theorem and_mul_pow2 (a b n : ℕ) : n &&& (2^a * 2^b - 1) = n % (2^a * 2^b) := by
    rw [← pow_add]; exact Nat.and_two_pow_sub_one_eq_mod n (a + b)

private theorem lane416_pack75 (f : Fin 75 → ℕ) (hf : ∀ m, f m < B416R) (m : Fin 75) :
        lane416 (pack75 f) m.val = f m := by
    have hBpos : 0 < B416R := Nat.mul_pos (Nat.two_pow_pos 208) (Nat.two_pow_pos 208)
    have hBpow : B416R ^ m.val = 2 ^ (416 * m.val) := by
        rw [B416R, B208, ← pow_add, ← pow_mul, show (208 + 208) * m.val = 416 * m.val by omega]
    have hmask : ∀ n : ℕ, n &&& MASK416 = n % B416R := fun n => and_mul_pow2 208 208 n
    unfold lane416 pack75
    rw [Nat.shiftRight_eq_div_pow, hmask, ← hBpow]
    exact lane416_pack75_gen B416R hBpos f hf m

/-! ### Real-Valued `Rfun`, Derivatives, and Site Indexing on `[-43776, 43776]` -/

def Rfun (t : ℝ) : ℝ :=
    (1 / 608 : ℝ) * (Frozen.square 0 0 t +
        ∑ j : Fin (72 * 608),
            (Frozen.square (large.siteAt j) (large.g j) t +
             Frozen.square (-large.siteAt j) (-large.g j) t))

private def sq1 (y g t : ℝ) : ℝ :=
    phi (y - t) * ((y - t) * (g - t)^2 - 2 * (g - t))

private def sq2 (y g t : ℝ) : ℝ :=
    phi (y - t) * (((y - t)^2 - 1) * (g - t)^2 - 4 * (y - t) * (g - t) + 2)

private theorem hasDerivAt_square (y g t : ℝ) :
        HasDerivAt (Frozen.square y g) (sq1 y g t) t := by
    unfold Frozen.square sq1
    have hsub1 : HasDerivAt (fun x => y - x) (-1) t := by
        simpa using (hasDerivAt_const t y).sub (hasDerivAt_id t)
    have hsub2 : HasDerivAt (fun x => g - x) (-1) t := by
        simpa using (hasDerivAt_const t g).sub (hasDerivAt_id t)
    have h1 : HasDerivAt (fun x => phi (y - x)) ((y - t) * phi (y - t)) t :=
        ((phi_deriv (y - t)).comp t hsub1).congr_deriv (by ring)
    have h2 : HasDerivAt (fun x => (g - x)^2) (-2 * (g - t)) t :=
        (hsub2.pow 2).congr_deriv (by ring)
    exact (h1.mul h2).congr_deriv (by ring)

private theorem hasDerivAt_sq1 (y g t : ℝ) :
        HasDerivAt (sq1 y g) (sq2 y g t) t := by
    unfold sq1 sq2
    have hsub1 : HasDerivAt (fun x => y - x) (-1) t := by
        simpa using (hasDerivAt_const t y).sub (hasDerivAt_id t)
    have hsub2 : HasDerivAt (fun x => g - x) (-1) t := by
        simpa using (hasDerivAt_const t g).sub (hasDerivAt_id t)
    have h1 : HasDerivAt (fun x => phi (y - x)) ((y - t) * phi (y - t)) t :=
        ((phi_deriv (y - t)).comp t hsub1).congr_deriv (by ring)
    have hsub2_sq : HasDerivAt (fun x => (g - x)^2) (-2 * (g - t)) t :=
        (hsub2.pow 2).congr_deriv (by ring)
    have h2 : HasDerivAt (fun x => (y - x) * (g - x)^2 - 2 * (g - x))
            (-(g - t)^2 - 2 * (y - t) * (g - t) + 2) t :=
        ((hsub1.mul hsub2_sq).sub (hsub2.const_mul 2)).congr_deriv (by ring)
    exact (h1.mul h2).congr_deriv (by ring)

private def siteSet : Finset ℤ := Finset.Icc (-43776 : ℤ) 43776

private theorem siteSet_card : siteSet.card = 87553 := by
    unfold siteSet; rw [Int.card_Icc]; rfl

private def siteZ (z : ℤ) : ℝ := (z : ℝ) / 608

private def gZ (z : ℤ) : ℝ :=
    if z = 0 then 0
    else if hlt : z.natAbs - 1 < 72 * 608 then
        if 0 < z then large.g ⟨z.natAbs - 1, hlt⟩ else -large.g ⟨z.natAbs - 1, hlt⟩
    else 0

def Rfun1 (t : ℝ) : ℝ :=
    (1 / 608 : ℝ) * ∑ z ∈ siteSet, sq1 (siteZ z) (gZ z) t

def Rfun2 (t : ℝ) : ℝ :=
    (1 / 608 : ℝ) * ∑ z ∈ siteSet, sq2 (siteZ z) (gZ z) t

theorem price_eq_move_add_Rfun (x t : ℝ) :
        Frozen.price large.h large.g x t = Frozen.move x t + Rfun t := by
    unfold Frozen.price Rfun large; rfl

private theorem sum_siteSet_eq {α : Type*} [AddCommMonoid α] (F : ℤ → α) :
        (∑ z ∈ siteSet, F z) =
            F 0 + ∑ j : Fin (72 * 608), (F ((j.val + 1 : ℕ) : ℤ) + F (-((j.val + 1 : ℕ) : ℤ))) := by
    have hcard : siteSet = insert (0 : ℤ)
            ((Finset.univ.image (fun j : Fin (72 * 608) => ((j.val + 1 : ℕ) : ℤ))) ∪
             (Finset.univ.image (fun j : Fin (72 * 608) => -((j.val + 1 : ℕ) : ℤ)))) := by
        ext z; simp only [siteSet, Finset.mem_Icc, Finset.mem_insert, Finset.mem_union,
            Finset.mem_image, Finset.mem_univ, true_and]
        constructor
        · intro ⟨hl, hr⟩
          by_cases hz : z = 0
          · exact Or.inl hz
          · right
            by_cases hp : 0 < z
            · left; refine ⟨⟨z.natAbs - 1, by omega⟩, by simp; omega⟩
            · right; refine ⟨⟨z.natAbs - 1, by omega⟩, by simp; omega⟩
        · rintro (rfl | ⟨j, rfl⟩ | ⟨j, rfl⟩)
          · omega
          · have := j.isLt; omega
          · have := j.isLt; omega
    have h0_nmem : (0 : ℤ) ∉
            (Finset.univ.image (fun j : Fin (72 * 608) => ((j.val + 1 : ℕ) : ℤ))) ∪
            (Finset.univ.image (fun j : Fin (72 * 608) => -((j.val + 1 : ℕ) : ℤ))) := by
        simp only [Finset.mem_union, Finset.mem_image, Finset.mem_univ, true_and, not_or, not_exists]
        exact ⟨fun j => by omega, fun j => by omega⟩
    have hdisj : Disjoint
            (Finset.univ.image (fun j : Fin (72 * 608) => ((j.val + 1 : ℕ) : ℤ)))
            (Finset.univ.image (fun j : Fin (72 * 608) => -((j.val + 1 : ℕ) : ℤ))) := by
        rw [Finset.disjoint_left]
        intro z h1 h2
        rcases Finset.mem_image.mp h1 with ⟨j1, _, rfl⟩
        rcases Finset.mem_image.mp h2 with ⟨j2, _, h2'⟩
        omega
    rw [hcard, Finset.sum_insert h0_nmem, Finset.sum_union hdisj,
        Finset.sum_image (fun a _ b _ h => Fin.ext (by omega)),
        Finset.sum_image (fun a _ b _ h => Fin.ext (by omega)),
        Finset.sum_add_distrib]

private theorem Rfun_eq_sumZ (t : ℝ) :
        Rfun t = (1 / 608 : ℝ) * ∑ z ∈ siteSet, Frozen.square (siteZ z) (gZ z) t := by
    unfold Rfun
    refine congrArg (fun x => (1 / 608 : ℝ) * x) ?_
    rw [sum_siteSet_eq]
    have h0 : Frozen.square (siteZ 0) (gZ 0) t = Frozen.square 0 0 t := by
        simp [siteZ, gZ]
    rw [h0]
    refine congrArg (fun x => Frozen.square 0 0 t + x) ?_
    refine Finset.sum_congr rfl fun j _ => ?_
    have hp_s : siteZ ((j.val + 1 : ℕ) : ℤ) = large.siteAt j := by
        unfold siteZ Model.siteAt site large; push_cast; ring
    have hn_s : siteZ (-((j.val + 1 : ℕ) : ℤ)) = -large.siteAt j := by
        unfold siteZ Model.siteAt site large; push_cast; ring
    have hnat1 : (((j.val + 1 : ℕ) : ℤ)).natAbs = j.val + 1 := Int.natAbs_natCast _
    have hnat2 : (-((j.val + 1 : ℕ) : ℤ)).natAbs = j.val + 1 := by
        rw [Int.natAbs_neg, Int.natAbs_natCast]
    have hp_g : gZ ((j.val + 1 : ℕ) : ℤ) = large.g j := by
        unfold gZ
        rw [if_neg (by omega), dif_pos (by rw [hnat1]; exact j.isLt), if_pos (by omega)]
        exact congrArg large.g (Fin.ext (by dsimp only; rw [hnat1]; omega))
    have hn_g : gZ (-((j.val + 1 : ℕ) : ℤ)) = -large.g j := by
        unfold gZ
        rw [if_neg (by omega), dif_pos (by rw [hnat2]; exact j.isLt), if_neg (by omega)]
        exact congrArg (fun x => -large.g x) (Fin.ext (by dsimp only; rw [hnat2]; omega))
    rw [hp_s, hn_s, hp_g, hn_g]

theorem hasDerivAt_Rfun (t : ℝ) : HasDerivAt Rfun (Rfun1 t) t := by
    have hfun : Rfun = fun x => (1 / 608 : ℝ) * ∑ z ∈ siteSet, Frozen.square (siteZ z) (gZ z) x :=
        funext Rfun_eq_sumZ
    rw [hfun]; unfold Rfun1
    exact (HasDerivAt.fun_sum fun z _ => hasDerivAt_square (siteZ z) (gZ z) t).const_mul _

theorem hasDerivAt_Rfun1 (t : ℝ) : HasDerivAt Rfun1 (Rfun2 t) t := by
    unfold Rfun1 Rfun2
    exact (HasDerivAt.fun_sum fun z _ => hasDerivAt_sq1 (siteZ z) (gZ z) t).const_mul _

/-! ### Extracted Polynomial `Qpoly` and `Rpoly` with Derivatives -/

def sheetRInt (st : SheetRBand) (m : Fin 75) : ℤ × ℤ × ℤ :=
    let a0 := (lane416 st.a0 m.val : ℤ); let a1 := (lane416 st.a1 m.val : ℤ)
    let c0 := (lane416 st.c0 m.val : ℤ); let c1 := (lane416 st.c1 m.val : ℤ)
    let b0 := (lane416 st.b0p m.val : ℤ) - (lane416 st.b0n m.val : ℤ)
    let b1 := (lane416 st.b1p m.val : ℤ) - (lane416 st.b1n m.val : ℤ)
    if m.val % 2 = 0 then (a0 + a1, b0 + b1, c0 + c1)
    else (a0 - a1, b0 - b1, c0 - c1)

def modeScale (m : ℕ) : ℝ := (16 : ℝ) ^ m / ((Nat.factorial m : ℝ) * (sc192 : ℝ) ^ 2)

def Qpoly (i : Fin 8) (z : ℝ) : ℝ :=
    let st := bandState sheetRFinal i
    (phi 0 / 608) * ∑ m : Fin 75,
        let t := sheetRInt st m
        ((t.1 : ℝ) + 2 * (t.2.1 : ℝ) * z + (t.2.2 : ℝ) * z^2) * modeScale m.val * z ^ m.val

def Qpoly1 (i : Fin 8) (z : ℝ) : ℝ :=
    let st := bandState sheetRFinal i
    (phi 0 / 608) * ∑ m : Fin 75,
        let t := sheetRInt st m
        ((2 * (t.2.1 : ℝ) + 2 * (t.2.2 : ℝ) * z) * z ^ m.val +
         ((t.1 : ℝ) + 2 * (t.2.1 : ℝ) * z + (t.2.2 : ℝ) * z^2) * ((m.val : ℝ) * z ^ (m.val - 1))) *
        modeScale m.val

def Qpoly2 (i : Fin 8) (z : ℝ) : ℝ :=
    let st := bandState sheetRFinal i
    (phi 0 / 608) * ∑ m : Fin 75,
        let t := sheetRInt st m
        (2 * (t.2.2 : ℝ) * z ^ m.val +
         2 * (2 * (t.2.1 : ℝ) + 2 * (t.2.2 : ℝ) * z) * ((m.val : ℝ) * z ^ (m.val - 1)) +
         ((t.1 : ℝ) + 2 * (t.2.1 : ℝ) * z + (t.2.2 : ℝ) * z^2) *
             ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * z ^ (m.val - 2))) *
        modeScale m.val

def Rpoly (i : Fin 8) (z : ℝ) : ℝ := Real.exp (-(z^2 / 2)) * Qpoly i z
def Rpoly1 (i : Fin 8) (z : ℝ) : ℝ := Real.exp (-(z^2 / 2)) * (Qpoly1 i z - z * Qpoly i z)
def Rpoly2 (i : Fin 8) (z : ℝ) : ℝ :=
    Real.exp (-(z^2 / 2)) * (Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z)

private theorem hasDerivAt_quad (A B C z : ℝ) :
        HasDerivAt (fun x => A + 2 * B * x + C * x^2) (2 * B + 2 * C * z) z := by
    have h1 : HasDerivAt (fun x => 2 * B * x) (2 * B) z := by
        simpa using (hasDerivAt_id z).const_mul (2 * B)
    have h2 : HasDerivAt (fun x => C * x^2) (2 * C * z) z := by
        exact (((hasDerivAt_id z).pow 2).const_mul C).congr_deriv (by simp only [id_eq]; ring)
    exact (((hasDerivAt_const z A).add h1).add h2).congr_deriv (by ring)

theorem hasDerivAt_Qpoly (i : Fin 8) (z : ℝ) : HasDerivAt (Qpoly i) (Qpoly1 i z) z := by
    unfold Qpoly Qpoly1
    refine (HasDerivAt.fun_sum fun m _ => ?_).const_mul _
    set t := sheetRInt (bandState sheetRFinal i) m
    have h1 := hasDerivAt_quad (t.1 : ℝ) (t.2.1 : ℝ) (t.2.2 : ℝ) z
    have h2 : HasDerivAt (fun x => x ^ m.val) ((m.val : ℝ) * z ^ (m.val - 1)) z := by
        simpa using (hasDerivAt_id z).pow m.val
    exact ((h1.mul_const (modeScale m.val)).mul h2).congr_deriv (by ring)

theorem hasDerivAt_Qpoly1 (i : Fin 8) (z : ℝ) : HasDerivAt (Qpoly1 i) (Qpoly2 i z) z := by
    unfold Qpoly1 Qpoly2
    refine (HasDerivAt.fun_sum fun m _ => ?_).const_mul _
    set t := sheetRInt (bandState sheetRFinal i) m
    have ha : HasDerivAt (fun x => 2 * (t.2.1 : ℝ) + 2 * (t.2.2 : ℝ) * x) (2 * (t.2.2 : ℝ)) z := by
        have h := (hasDerivAt_const z (2 * (t.2.1 : ℝ))).add ((hasDerivAt_id z).const_mul (2 * (t.2.2 : ℝ)))
        exact h.congr_deriv (by ring)
    have hb := hasDerivAt_quad (t.1 : ℝ) (t.2.1 : ℝ) (t.2.2 : ℝ) z
    have hp1 : HasDerivAt (fun x => x ^ m.val) ((m.val : ℝ) * z ^ (m.val - 1)) z := by
        simpa using (hasDerivAt_id z).pow m.val
    have hp2 : HasDerivAt (fun x => (m.val : ℝ) * x ^ (m.val - 1))
            ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * z ^ (m.val - 2)) z := by
        have h := ((hasDerivAt_id z).pow (m.val - 1)).const_mul (m.val : ℝ)
        rw [show m.val - 1 - 1 = m.val - 2 by omega] at h
        exact h.congr_deriv (by simp only [id_eq]; ring)
    exact (((ha.mul hp1).add (hb.mul hp2)).mul_const (modeScale m.val)).congr_deriv (by ring)

private theorem hasDerivAt_exp_neg_half_sq (z : ℝ) :
        HasDerivAt (fun x => Real.exp (-(x^2 / 2))) (-z * Real.exp (-(z^2 / 2))) z := by
    have h1 : HasDerivAt (fun x => -(x^2 / 2)) (-z) z := by
        have h := (((hasDerivAt_id z).pow 2).div_const 2).neg
        exact h.congr_deriv (by simp only [id_eq]; ring)
    exact (Real.hasDerivAt_exp _).comp z h1 |>.congr_deriv (by ring)

private theorem hasDerivAt_Rpoly (i : Fin 8) (z : ℝ) : HasDerivAt (Rpoly i) (Rpoly1 i z) z := by
    unfold Rpoly Rpoly1
    exact ((hasDerivAt_exp_neg_half_sq z).mul (hasDerivAt_Qpoly i z)).congr_deriv (by ring)

private theorem hasDerivAt_Rpoly1 (i : Fin 8) (z : ℝ) : HasDerivAt (Rpoly1 i) (Rpoly2 i z) z := by
    unfold Rpoly1 Rpoly2
    have hq : HasDerivAt (fun x => Qpoly1 i x - x * Qpoly i x)
            (Qpoly2 i z - (1 * Qpoly i z + z * Qpoly1 i z)) z :=
        (hasDerivAt_Qpoly1 i z).sub ((hasDerivAt_id z).mul (hasDerivAt_Qpoly i z))
    exact ((hasDerivAt_exp_neg_half_sq z).mul hq).congr_deriv (by ring)

/-! ### Helper Bounds for `sheetR_final_spec` -/

private theorem pow192_spec (u : ℕ) (hu : u ≤ sc192) (x : ℝ) (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
        (hux : |val192 u - x| ≤ 5e-58) :
        ∀ m : ℕ, pow192 u m ≤ sc192 ∧ |val192 (pow192 u m) - x ^ m| ≤ 2 * (m : ℝ) * 5e-58 := by
    have hsc_pos : (0 : ℝ) < sc192 := by norm_num [sc192]
    have hsc_inv : 1 / (sc192 : ℝ) ≤ 5e-58 := by unfold sc192; norm_num
    intro m
    induction m with
    | zero =>
        refine ⟨le_rfl, ?_⟩
        simp [pow192, val192, hsc_pos.ne']
    | succ m ih =>
        have hle : pow192 u (m + 1) ≤ sc192 := (shr192_mul_le (pow192 u m) u hu).trans ih.1
        refine ⟨hle, ?_⟩
        have hval_le : val192 (pow192 u m) ≤ 1 := by
            unfold val192; exact (div_le_one hsc_pos).mpr (by exact_mod_cast ih.1)
        have hval_nn : 0 ≤ val192 (pow192 u m) := by unfold val192; positivity
        have hround : |val192 ((pow192 u m * u) >>> 192) - val192 (pow192 u m) * val192 u| ≤ 5e-58 := by
            rw [Nat.shiftRight_eq_div_pow]
            have hsc_eq : (2^192 : ℕ) = sc192 := rfl
            rw [hsc_eq]
            have hq := Nat.div_add_mod (pow192 u m * u) sc192
            have hmod : (pow192 u m * u) % sc192 < sc192 := Nat.mod_lt _ (by decide +kernel : 0 < sc192)
            have hreal : (sc192 : ℝ) * ((pow192 u m * u / sc192 : ℕ) : ℝ) +
                    ((pow192 u m * u % sc192 : ℕ) : ℝ) = (pow192 u m : ℝ) * (u : ℝ) := by
                exact_mod_cast hq
            have hdiff : val192 (pow192 u m * u / sc192) - val192 (pow192 u m) * val192 u =
                    -((pow192 u m * u % sc192 : ℕ) : ℝ) / ((sc192 : ℝ) ^ 2) := by
                unfold val192; field_simp [hsc_pos.ne']; linarith only [hreal]
            rw [hdiff, neg_div, abs_neg, abs_of_nonneg (by positivity)]
            have hmod_r : ((pow192 u m * u % sc192 : ℕ) : ℝ) ≤ (sc192 : ℝ) := by exact_mod_cast hmod.le
            have h1 : ((pow192 u m * u % sc192 : ℕ) : ℝ) / (sc192 : ℝ) ^ 2 ≤ 1 / (sc192 : ℝ) := by
                rw [div_le_div_iff₀ (sq_pos_of_pos hsc_pos) hsc_pos]; nlinarith only [hmod_r, hsc_pos]
            exact h1.trans hsc_inv
        have hprod : |val192 (pow192 u m) * val192 u - x ^ (m + 1)| ≤
                (2 * (m : ℝ) + 1) * 5e-58 := by
            have hsp : val192 (pow192 u m) * val192 u - x ^ (m + 1) =
                    val192 (pow192 u m) * (val192 u - x) + (val192 (pow192 u m) - x ^ m) * x := by
                rw [pow_succ]; ring
            rw [hsp]
            refine (abs_add_le _ _).trans ?_
            rw [abs_mul, abs_mul, abs_of_nonneg hval_nn, abs_of_nonneg hx0]
            have h1 : val192 (pow192 u m) * |val192 u - x| ≤ 1 * 5e-58 :=
                mul_le_mul hval_le hux (abs_nonneg _) zero_le_one
            have h2 : |val192 (pow192 u m) - x ^ m| * x ≤ (2 * (m : ℝ) * 5e-58) * 1 :=
                mul_le_mul ih.2 hx1 hx0 (by positivity)
            linarith only [h1, h2]
        have htri := (abs_sub_le (val192 (pow192 u (m + 1))) (val192 (pow192 u m) * val192 u)
            (x ^ (m + 1))).trans (add_le_add hround hprod)
        have hm1 : ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 := by push_cast; ring
        rw [hm1]; linarith only [htri]

private theorem gZ_bounds (ok : Checked) (z : ℤ) (hz : z ∈ siteSet) (i : Fin 8) :
        |gZ z| ≤ 60 ∧ evalG192 z.natAbs ≤ 60 * sc192 ∧
        Real.exp (-((siteZ z - large.coeff i (0 : Fin 26))^2 / 2)) *
        |(if decide (z < 0) then -val192 (evalG192 z.natAbs) else val192 (evalG192 z.natAbs))
            - gZ z| ≤ 1e-37 := by
    have hm := Finset.mem_Icc.mp hz
    have hn : z.natAbs ≤ 43776 := by omega
    have hx : (z.natAbs : ℝ) / 608 - 54.2 ≤ |siteZ z - large.coeff i (0 : Fin 26)| := by
        have c := mref_c0_bounds i
        have a := abs_sub_abs_le_abs_sub (siteZ z) (large.coeff i (0 : Fin 26))
        rw [abs_of_nonneg c.1, siteZ, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 608),
            ← Int.cast_abs, ← Int.cast_natAbs] at a
        exact le_trans (by linarith only [c.2]) a
    obtain ⟨ha,hb,hc⟩ := evalG192_spec ok.grid _ hn hx
    refine ⟨?_, hb, ?_⟩
    all_goals
        by_cases h0 : z = 0
        · subst z
          simp [gZ, evalG192_zero, val192]
          <;> norm_num
        have hj : z.natAbs - 1 < 72 * 608 := by omega
        have eq : large.g ⟨z.natAbs - 1,hj⟩ =
                large.num ((z.natAbs : ℝ) / 608) / large.den ((z.natAbs : ℝ) / 608) := by
            unfold Model.g Model.siteAt site large
            congr 2 <;> (dsimp only; rw [Nat.cast_sub (by omega : 1 ≤ z.natAbs)]; push_cast; ring)
        unfold gZ
        rw [if_neg h0, dif_pos hj, eq]
        rcases lt_or_gt_of_ne h0 with neg | pos
        · simp only [if_neg (not_lt.mpr neg.le), neg, decide_true, if_true, neg_sub_neg,
            abs_neg]
          first | exact ha | rw [abs_sub_comm]; exact hc
        · simp only [pos, if_true, not_lt.mpr pos.le, decide_false, Bool.false_eq_true,
            if_false]
          first | exact ha | exact hc

private def siteDelta (i : Fin 8) (z : ℤ) : SheetRBand :=
    let b := packedBand i
    sheetRDeltaBand b.c0T b.c0sc (z.natAbs * 10^28) (evalG192 z.natAbs) (decide (z < 0))

private theorem sheetR_k0_band (i : Fin 8) :
        bandState sheetR_k0 i = sheetRDeltaBand (packedBand i).c0T (packedBand i).c0sc 0 0 false := by
    fin_cases i <;> simp only [bandState, sheetR_k0, packedBand] <;> rfl

private theorem sheetRFinal_eq_sum_siteDelta (ok : Checked) (i : Fin 8) (slot : Fin 8) :
        bandField slot (bandState sheetRFinal i) =
            ∑ z ∈ siteSet, bandField slot (siteDelta i z) := by
    rw [sheetRFinal_field ok i slot, sum_siteSet_eq]
    have hk0 : bandField slot (bandState sheetR_k0 i) = bandField slot (siteDelta i 0) := by
        unfold siteDelta
        have h0 : (0 : ℤ).natAbs = 0 := rfl
        have hd : decide ((0 : ℤ) < 0) = false := rfl
        rw [h0, Nat.zero_mul, evalG192_zero, hd, sheetR_k0_band i]
    rw [hk0]
    refine congrArg (fun x => bandField slot (siteDelta i 0) + x) ?_
    refine Finset.sum_congr rfl fun j _ => ?_
    have hp : decide (((j.val + 1 : ℕ) : ℤ) < 0) = false := decide_eq_false (by omega)
    have hn : decide (-((j.val + 1 : ℕ) : ℤ) < 0) = true := decide_eq_true (by omega)
    have ha1 : (((j.val + 1 : ℕ) : ℤ)).natAbs = j.val + 1 := Int.natAbs_natCast _
    have ha2 : (-((j.val + 1 : ℕ) : ℤ)).natAbs = j.val + 1 := by rw [Int.natAbs_neg, Int.natAbs_natCast]
    unfold siteDelta
    rw [hp, hn, ha1, ha2]
    fin_cases i <;> simp only [bandState, sheetRSite, sheetRSiteGen, bandField_add, packedBand] <;> rfl

private def siteWeights (i : Fin 8) (z : ℤ) : Bool × Bool × ℕ × ℕ × ℕ × ℕ :=
    let b := packedBand i
    let y_T := z.natAbs * 10^28
    let g_nat := evalG192 z.natAbs
    let sgn := decide (z < 0)
    let (tNeg, at_T) :=
        if sgn then (true, y_T + b.c0T)
        else if y_T ≥ b.c0T then (false, y_T - b.c0T)
        else (true, b.c0T - y_T)
    if at_T > CUT15 then (false, false, 0, 0, 0, 0)
    else
        let e := decay192 (at_T * at_T) D_T_SQ2
        let u := (at_T * sc192) / D16
        let (dNeg, dMag) :=
            if sgn then (false, b.c0sc + g_nat)
            else if b.c0sc ≥ g_nat then (false, b.c0sc - g_nat)
            else (true, g_nat - b.c0sc)
        let wC := e
        let wB := (e * dMag) >>> 192
        let wA := (wB * dMag) >>> 192
        (tNeg, dNeg, wA, wB, wC, u)

private def siteSlotVal (i : Fin 8) (z : ℤ) (slot : Fin 8) (m : Fin 75) : ℕ :=
    let (tNeg, dNeg, wA, wB, wC, u) := siteWeights i z
    let pw := pow192 u m.val
    match slot with
    | ⟨0, _⟩ => if !tNeg then wA * pw else 0
    | ⟨1, _⟩ => if tNeg then wA * pw else 0
    | ⟨2, _⟩ => if !tNeg then wC * pw else 0
    | ⟨3, _⟩ => if tNeg then wC * pw else 0
    | ⟨4, _⟩ => if !tNeg && !dNeg then wB * pw else 0
    | ⟨5, _⟩ => if !tNeg && dNeg then wB * pw else 0
    | ⟨6, _⟩ => if tNeg && !dNeg then wB * pw else 0
    | ⟨7, _⟩ => if tNeg && dNeg then wB * pw else 0

private theorem siteDelta_eq_pack75 (i : Fin 8) (z : ℤ) (slot : Fin 8) :
        bandField slot (siteDelta i z) = pack75 (siteSlotVal i z slot) := by
    unfold siteDelta sheetRDeltaBand siteSlotVal siteWeights
    set b := packedBand i
    set y_T := z.natAbs * 10^28
    set g_nat := evalG192 z.natAbs
    set sgn := decide (z < 0)
    set p_t := if sgn then (true, y_T + b.c0T) else if y_T ≥ b.c0T then (false, y_T - b.c0T) else (true, b.c0T - y_T)
    dsimp only
    by_cases hcut : p_t.2 > CUT15
    · rw [if_pos hcut, if_pos hcut]
      fin_cases slot <;> simp [bandField, sheetRZero, pack75_zero]
    · rw [if_neg hcut, if_neg hcut]
      set p_d := if sgn then (false, b.c0sc + g_nat) else if b.c0sc ≥ g_nat then (false, b.c0sc - g_nat) else (true, g_nat - b.c0sc)
      dsimp only
      rw [packPows416_eq_pack75]
      rcases hp1 : p_t.1 with _ | _ <;> rcases hp2 : p_d.1 with _ | _ <;>
        fin_cases slot <;> simp [bandField, pack75_zero, pack75_mul]

private theorem siteSlotVal_case_lt (tNeg dNeg : Bool) (wA wB wC pw B : ℕ) (slot : Fin 8)
        (h0 : 0 < B) (hA : wA * pw < B) (hB : wB * pw < B) (hC : wC * pw < B) :
        (match slot with
         | ⟨0, _⟩ => if !tNeg then wA * pw else 0
         | ⟨1, _⟩ => if tNeg then wA * pw else 0
         | ⟨2, _⟩ => if !tNeg then wC * pw else 0
         | ⟨3, _⟩ => if tNeg then wC * pw else 0
         | ⟨4, _⟩ => if !tNeg && !dNeg then wB * pw else 0
         | ⟨5, _⟩ => if !tNeg && dNeg then wB * pw else 0
         | ⟨6, _⟩ => if tNeg && !dNeg then wB * pw else 0
         | ⟨7, _⟩ => if tNeg && dNeg then wB * pw else 0) < B := by
    cases tNeg <;> cases dNeg <;> fin_cases slot <;>
        simp only [Bool.not_false, Bool.not_true, Bool.and_self, Bool.and_false, Bool.false_and,
            ↓reduceIte, Bool.false_eq_true] <;> assumption

private def P398 : ℕ := 2^206 * sc192

private theorem siteSlotVal_lt (ok : Checked) (i : Fin 8) (z : ℤ) (hz : z ∈ siteSet) (slot : Fin 8) (m : Fin 75) :
        siteSlotVal i z slot m < P398 := by
    have hmem := Finset.mem_Icc.mp hz
    have hnat : z.natAbs ≤ 43776 := by omega
    unfold siteSlotVal siteWeights
    set b := packedBand i
    set y_T := z.natAbs * 10^28
    set g_nat := evalG192 z.natAbs
    set sgn := decide (z < 0)
    set p_t := if sgn then (true, y_T + b.c0T) else if y_T ≥ b.c0T then (false, y_T - b.c0T) else (true, b.c0T - y_T)
    dsimp only
    have h0lt : 0 < P398 := Nat.mul_pos (Nat.two_pow_pos 206) (Nat.two_pow_pos 192)
    by_cases hcut : p_t.2 > CUT15
    · rw [if_pos hcut]
      exact siteSlotVal_case_lt false false 0 0 0 (pow192 0 m.val) P398 slot h0lt
          (by simp [h0lt]) (by simp [h0lt]) (by simp [h0lt])
    · rw [if_neg hcut]
      set p_d := if sgn then (false, b.c0sc + g_nat) else if b.c0sc ≥ g_nat then (false, b.c0sc - g_nat) else (true, g_nat - b.c0sc)
      dsimp only
      set e := decay192 (p_t.2 * p_t.2) D_T_SQ2
      set uu := (p_t.2 * sc192) / D16
      set wB := (e * p_d.2) >>> 192
      set wA := (wB * p_d.2) >>> 192
      have he : e ≤ sc192 := (decay192_spec _ (by decide +kernel)).1
      have hu : uu ≤ sc192 := by
          have hat : p_t.2 ≤ 16 * D_T := le_trans (Nat.le_of_not_lt hcut) (by decide +kernel : CUT15 ≤ 16 * D_T)
          have hD16 : D16 = 16 * D_T := rfl
          unfold uu; rw [hD16]
          exact (Nat.div_le_div_right (Nat.mul_le_mul_right sc192 hat)).trans_eq
              (Nat.mul_div_cancel_left sc192 (by decide +kernel : 0 < 16 * D_T))
      have hpw : pow192 uu m.val ≤ sc192 :=
          (pow192_spec uu hu (val192 uu) (by unfold val192; positivity)
              (by unfold val192; exact (div_le_one (by norm_num [sc192])).mpr (by exact_mod_cast hu))
              (by rw [sub_self, abs_zero]; norm_num) m.val).1
      have hc0 : b.c0sc < 55 * sc192 := (check_c0_meta i).1
      have hg : g_nat < 61 * sc192 := by
          have hg := (gZ_bounds ok z hz i).2.1
          unfold g_nat; exact hg.trans_lt (Nat.mul_lt_mul_of_pos_right (by decide) sc192_pos)
      have hdMag : p_d.2 < 116 * sc192 := by
          unfold p_d
          by_cases h1 : sgn = true
          · rw [if_pos h1]; dsimp only
            have hadd := Nat.add_lt_add hc0 hg
            rwa [show 55 * sc192 + 61 * sc192 = 116 * sc192 by ring] at hadd
          · rw [if_neg h1]
            by_cases h2 : b.c0sc ≥ g_nat
            · rw [if_pos h2]; dsimp only
              exact (Nat.sub_le _ _).trans_lt (hc0.trans_le (Nat.mul_le_mul_right sc192 (by decide)))
            · rw [if_neg h2]; dsimp only
              exact (Nat.sub_le _ _).trans_lt (hg.trans_le (Nat.mul_le_mul_right sc192 (by decide)))
      have h91_128 : 116 * sc192 ≤ 2^199 := by
          rw [sc192, show (199 : ℕ) = 7 + 192 by rfl, pow_add]
          exact Nat.mul_le_mul_right _ (by decide : 116 ≤ 2^7)
      have hd199 : p_d.2 < 2^199 := hdMag.trans_le h91_128
      have hwB : wB < 2^199 := by
          have h1 : wB ≤ p_d.2 := by unfold wB; rw [Nat.mul_comm]; exact shr192_mul_le _ _ he
          exact h1.trans_lt hd199
      have hwA : wA < 2^206 := by
          unfold wA; rw [Nat.shiftRight_eq_div_pow]
          have h1 := Nat.mul_lt_mul'' hwB hd199
          have h2 : 2^199 * 2^199 = 2^206 * 2^192 := by rw [← pow_add, ← pow_add]
          exact (Nat.div_lt_iff_lt_mul (Nat.two_pow_pos 192)).mpr (h2 ▸ h1)
      have hsc206 : sc192 < 2^206 := by rw [sc192]; exact Nat.pow_lt_pow_right (by decide) (by decide)
      have h199_206 : 2^199 ≤ 2^206 := Nat.pow_le_pow_right (by decide) (by decide)
      have hmul_lt (w : ℕ) (hw : w < 2^206) : w * pow192 uu m.val < P398 := by
          have h1 : w * pow192 uu m.val ≤ w * sc192 := Nat.mul_le_mul_left w hpw
          have h2 : w * sc192 < 2^206 * sc192 := Nat.mul_lt_mul_of_pos_right hw (Nat.two_pow_pos 192)
          exact h1.trans_lt h2
      exact siteSlotVal_case_lt p_t.1 p_d.1 wA wB e (pow192 uu m.val) P398 slot h0lt
          (hmul_lt wA hwA) (hmul_lt wB (hwB.trans_le h199_206)) (hmul_lt e (he.trans_lt hsc206))

private theorem lane416_sum_pack75_aux (s : Finset ℤ) (hs : s.card = 87553)
        (f : ℤ → Fin 75 → ℕ) (hf : ∀ z ∈ s, ∀ k, f z k < P398) (m : Fin 75) :
        lane416 (∑ z ∈ s, pack75 (f z)) m.val = ∑ z ∈ s, f z m := by
    rw [pack75_sum]
    refine lane416_pack75 _ (fun k => ?_) m
    have hsum : (∑ z ∈ s, f z k) ≤ s.card * P398 := by
        calc (∑ z ∈ s, f z k)
            ≤ ∑ _z ∈ s, P398 := Finset.sum_le_sum fun z hz => (hf z hz k).le
          _ = s.card * P398 := by rw [Finset.sum_const, smul_eq_mul]
    have hlt : 87553 * P398 < B416R := by
        have hB : B416R = 262144 * P398 := by
            have h1 : B208 = 2^2 * 2^206 := by rw [B208, ← pow_add]
            have h2 : B208 = 2^16 * sc192 := by rw [B208, sc192, ← pow_add]
            calc B416R = B208 * B208 := rfl
              _ = (2^2 * 2^206) * (2^16 * sc192) := by rw [← h1, ← h2]
              _ = (2^2 * 2^16) * (2^206 * sc192) := by ring
              _ = 262144 * P398 := rfl
        rw [hB]
        exact Nat.mul_lt_mul_of_pos_right (by decide : 87553 < 262144)
            (Nat.mul_pos (Nat.two_pow_pos 206) (Nat.two_pow_pos 192))
    rw [hs] at hsum
    exact hsum.trans_lt hlt

private theorem lane416_sheetRFinal (ok : Checked) (i : Fin 8) (slot : Fin 8) (m : Fin 75) :
        lane416 (bandField slot (bandState sheetRFinal i)) m.val =
            ∑ z ∈ siteSet, siteSlotVal i z slot m := by
    rw [sheetRFinal_eq_sum_siteDelta ok]
    have heq : (∑ z ∈ siteSet, bandField slot (siteDelta i z)) =
            ∑ z ∈ siteSet, pack75 (siteSlotVal i z slot) :=
        Finset.sum_congr rfl fun z _ => siteDelta_eq_pack75 i z slot
    rw [heq]
    exact lane416_sum_pack75_aux siteSet siteSet_card (fun z => siteSlotVal i z slot)
        (fun z hz k => siteSlotVal_lt ok i z hz slot k) m

/-! ### Site-Level Polynomial Identity & Error Bounds -/

private def siteQpoly (i : Fin 8) (z : ℤ) (u : ℝ) : ℝ :=
    ∑ m : Fin 75,
        let (tNeg, dNeg, wA, wB, wC, uu) := siteWeights i z
        let pw : ℝ := (pow192 uu m.val : ℝ)
        let tsgn : ℝ := if tNeg then (-1 : ℝ) ^ m.val else 1
        let dsgn : ℝ := if dNeg then -1 else 1
        tsgn * (((wA : ℝ) + 2 * dsgn * (wB : ℝ) * u + (wC : ℝ) * u^2) * pw) *
            modeScale m.val * u ^ m.val

private def siteQpoly1 (i : Fin 8) (z : ℤ) (u : ℝ) : ℝ :=
    ∑ m : Fin 75,
        let (tNeg, dNeg, wA, wB, wC, uu) := siteWeights i z
        let pw : ℝ := (pow192 uu m.val : ℝ)
        let tsgn : ℝ := if tNeg then (-1 : ℝ) ^ m.val else 1
        let dsgn : ℝ := if dNeg then -1 else 1
        tsgn * pw *
        ((2 * dsgn * (wB : ℝ) + 2 * (wC : ℝ) * u) * u ^ m.val +
         ((wA : ℝ) + 2 * dsgn * (wB : ℝ) * u + (wC : ℝ) * u^2) * ((m.val : ℝ) * u ^ (m.val - 1))) *
        modeScale m.val

private def siteQpoly2 (i : Fin 8) (z : ℤ) (u : ℝ) : ℝ :=
    ∑ m : Fin 75,
        let (tNeg, dNeg, wA, wB, wC, uu) := siteWeights i z
        let pw : ℝ := (pow192 uu m.val : ℝ)
        let tsgn : ℝ := if tNeg then (-1 : ℝ) ^ m.val else 1
        let dsgn : ℝ := if dNeg then -1 else 1
        tsgn * pw *
        (2 * (wC : ℝ) * u ^ m.val +
         2 * (2 * dsgn * (wB : ℝ) + 2 * (wC : ℝ) * u) * ((m.val : ℝ) * u ^ (m.val - 1)) +
         ((wA : ℝ) + 2 * dsgn * (wB : ℝ) * u + (wC : ℝ) * u^2) *
             ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * u ^ (m.val - 2))) *
        modeScale m.val

private theorem neg_one_pow_eq_ite (n : ℕ) :
        (if n % 2 = 0 then (1 : ℝ) else -1) = (-1 : ℝ) ^ n := by
    rcases Nat.even_or_odd' n with ⟨k, hk | hk⟩
    · rw [hk, if_pos (by omega), pow_mul]; norm_num
    · rw [hk, if_neg (by omega), pow_add, pow_mul]; norm_num

private theorem sheetRInt_cast (ok : Checked) (i : Fin 8) (m : Fin 75) :
        let t := sheetRInt (bandState sheetRFinal i) m
        (t.1 : ℝ) = ∑ z ∈ siteSet,
            (let (tNeg, _, wA, _, _, uu) := siteWeights i z
             (if tNeg then (-1 : ℝ) ^ m.val else 1) * ((wA : ℝ) * (pow192 uu m.val : ℝ))) ∧
        (t.2.1 : ℝ) = ∑ z ∈ siteSet,
            (let (tNeg, dNeg, _, wB, _, uu) := siteWeights i z
             (if tNeg then (-1 : ℝ) ^ m.val else 1) * (if dNeg then -1 else 1) *
                 ((wB : ℝ) * (pow192 uu m.val : ℝ))) ∧
        (t.2.2 : ℝ) = ∑ z ∈ siteSet,
            (let (tNeg, _, _, _, wC, uu) := siteWeights i z
             (if tNeg then (-1 : ℝ) ^ m.val else 1) * ((wC : ℝ) * (pow192 uu m.val : ℝ))) := by
    have hl (slot : Fin 8) := lane416_sheetRFinal ok i slot m
    have h0 : (lane416 (bandState sheetRFinal i).a0 m.val : ℝ) = ∑ z ∈ siteSet, (siteSlotVal i z 0 m : ℝ) := by exact_mod_cast hl 0
    have h1 : (lane416 (bandState sheetRFinal i).a1 m.val : ℝ) = ∑ z ∈ siteSet, (siteSlotVal i z 1 m : ℝ) := by exact_mod_cast hl 1
    have h2 : (lane416 (bandState sheetRFinal i).c0 m.val : ℝ) = ∑ z ∈ siteSet, (siteSlotVal i z 2 m : ℝ) := by exact_mod_cast hl 2
    have h3 : (lane416 (bandState sheetRFinal i).c1 m.val : ℝ) = ∑ z ∈ siteSet, (siteSlotVal i z 3 m : ℝ) := by exact_mod_cast hl 3
    have h4 : (lane416 (bandState sheetRFinal i).b0p m.val : ℝ) = ∑ z ∈ siteSet, (siteSlotVal i z 4 m : ℝ) := by exact_mod_cast hl 4
    have h5 : (lane416 (bandState sheetRFinal i).b0n m.val : ℝ) = ∑ z ∈ siteSet, (siteSlotVal i z 5 m : ℝ) := by exact_mod_cast hl 5
    have h6 : (lane416 (bandState sheetRFinal i).b1p m.val : ℝ) = ∑ z ∈ siteSet, (siteSlotVal i z 6 m : ℝ) := by exact_mod_cast hl 6
    have h7 : (lane416 (bandState sheetRFinal i).b1n m.val : ℝ) = ∑ z ∈ siteSet, (siteSlotVal i z 7 m : ℝ) := by exact_mod_cast hl 7
    have hneg1 := neg_one_pow_eq_ite m.val
    dsimp only; unfold sheetRInt
    split_ifs with hev
    · have hp1 : (-1 : ℝ) ^ m.val = 1 := by rw [← hneg1, if_pos hev]
      refine ⟨?_, ?_, ?_⟩
      · push_cast; rw [h0, h1, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun z _ => ?_
        unfold siteSlotVal; dsimp only; rw [hp1]
        rcases (siteWeights i z).1 with _ | _ <;> simp
      · push_cast; rw [h4, h5, h6, h7, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun z _ => ?_
        unfold siteSlotVal; dsimp only; rw [hp1]
        rcases (siteWeights i z).1 with _ | _ <;> rcases (siteWeights i z).2.1 with _ | _ <;> simp
      · push_cast; rw [h2, h3, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun z _ => ?_
        unfold siteSlotVal; dsimp only; rw [hp1]
        rcases (siteWeights i z).1 with _ | _ <;> simp
    · have hp1 : (-1 : ℝ) ^ m.val = -1 := by rw [← hneg1, if_neg hev]
      refine ⟨?_, ?_, ?_⟩
      · push_cast; rw [h0, h1, ← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun z _ => ?_
        unfold siteSlotVal; dsimp only; rw [hp1]
        rcases (siteWeights i z).1 with _ | _ <;> simp
      · push_cast; rw [h4, h5, h6, h7, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun z _ => ?_
        unfold siteSlotVal; dsimp only; rw [hp1]
        rcases (siteWeights i z).1 with _ | _ <;> rcases (siteWeights i z).2.1 with _ | _ <;> simp
      · push_cast; rw [h2, h3, ← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun z _ => ?_
        unfold siteSlotVal; dsimp only; rw [hp1]
        rcases (siteWeights i z).1 with _ | _ <;> simp

private theorem linear_comb_sum {α : Type*} (s : Finset α) (f g h : α → ℝ) (c1 c2 c3 : ℝ) :
        c1 * (∑ x ∈ s, f x) + c2 * (∑ x ∈ s, g x) + c3 * (∑ x ∈ s, h x) =
            ∑ x ∈ s, (c1 * f x + c2 * g x + c3 * h x) := by
    rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]

private theorem Qpoly_eq_sum_site (ok : Checked) (i : Fin 8) (u : ℝ) :
        Qpoly i u = (phi 0 / 608) * ∑ z ∈ siteSet, siteQpoly i z u ∧
        Qpoly1 i u = (phi 0 / 608) * ∑ z ∈ siteSet, siteQpoly1 i z u ∧
        Qpoly2 i u = (phi 0 / 608) * ∑ z ∈ siteSet, siteQpoly2 i z u := by
    refine ⟨?_, ?_, ?_⟩
    · unfold Qpoly siteQpoly
      refine congrArg (fun x => (phi 0 / 608) * x) ?_
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun m _ => ?_
      have hc := sheetRInt_cast ok i m
      set sc := modeScale m.val * u ^ m.val
      have hrew : (((sheetRInt (bandState sheetRFinal i) m).1 : ℝ) +
              2 * ((sheetRInt (bandState sheetRFinal i) m).2.1 : ℝ) * u +
              ((sheetRInt (bandState sheetRFinal i) m).2.2 : ℝ) * u ^ 2) * modeScale m.val * u ^ m.val =
              sc * ((sheetRInt (bandState sheetRFinal i) m).1 : ℝ) +
              (2 * u * sc) * ((sheetRInt (bandState sheetRFinal i) m).2.1 : ℝ) +
              (u^2 * sc) * ((sheetRInt (bandState sheetRFinal i) m).2.2 : ℝ) := by ring
      rw [hrew, hc.1, hc.2.1, hc.2.2, linear_comb_sum]
      refine Finset.sum_congr rfl fun z _ => by ring
    · unfold Qpoly1 siteQpoly1
      refine congrArg (fun x => (phi 0 / 608) * x) ?_
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun m _ => ?_
      have hc := sheetRInt_cast ok i m
      set s0 := modeScale m.val
      set p0 := u ^ m.val
      set p1 := (m.val : ℝ) * u ^ (m.val - 1)
      have hrew : ((2 * ((sheetRInt (bandState sheetRFinal i) m).2.1 : ℝ) +
              2 * ((sheetRInt (bandState sheetRFinal i) m).2.2 : ℝ) * u) * p0 +
              (((sheetRInt (bandState sheetRFinal i) m).1 : ℝ) +
               2 * ((sheetRInt (bandState sheetRFinal i) m).2.1 : ℝ) * u +
               ((sheetRInt (bandState sheetRFinal i) m).2.2 : ℝ) * u^2) * p1) * s0 =
              (p1 * s0) * ((sheetRInt (bandState sheetRFinal i) m).1 : ℝ) +
              ((2 * p0 + 2 * u * p1) * s0) * ((sheetRInt (bandState sheetRFinal i) m).2.1 : ℝ) +
              ((2 * u * p0 + u^2 * p1) * s0) * ((sheetRInt (bandState sheetRFinal i) m).2.2 : ℝ) := by ring
      rw [hrew, hc.1, hc.2.1, hc.2.2, linear_comb_sum]
      refine Finset.sum_congr rfl fun z _ => by ring
    · unfold Qpoly2 siteQpoly2
      refine congrArg (fun x => (phi 0 / 608) * x) ?_
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun m _ => ?_
      have hc := sheetRInt_cast ok i m
      set s0 := modeScale m.val
      set p0 := u ^ m.val
      set p1 := (m.val : ℝ) * u ^ (m.val - 1)
      set p2 := (m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * u ^ (m.val - 2)
      have hrew : (2 * ((sheetRInt (bandState sheetRFinal i) m).2.2 : ℝ) * p0 +
              2 * (2 * ((sheetRInt (bandState sheetRFinal i) m).2.1 : ℝ) +
                   2 * ((sheetRInt (bandState sheetRFinal i) m).2.2 : ℝ) * u) * p1 +
              (((sheetRInt (bandState sheetRFinal i) m).1 : ℝ) +
               2 * ((sheetRInt (bandState sheetRFinal i) m).2.1 : ℝ) * u +
               ((sheetRInt (bandState sheetRFinal i) m).2.2 : ℝ) * u^2) * p2) * s0 =
              (p2 * s0) * ((sheetRInt (bandState sheetRFinal i) m).1 : ℝ) +
              ((4 * p1 + 2 * u * p2) * s0) * ((sheetRInt (bandState sheetRFinal i) m).2.1 : ℝ) +
              ((2 * p0 + 4 * u * p1 + u^2 * p2) * s0) * ((sheetRInt (bandState sheetRFinal i) m).2.2 : ℝ) := by ring
      rw [hrew, hc.1, hc.2.1, hc.2.2, linear_comb_sum]
      refine Finset.sum_congr rfl fun z _ => by ring

open ValueFirstSheetR (exp_taylor_tail)

set_option maxHeartbeats 10000000
set_option maxRecDepth 8000

private theorem card_siteSet_band {c : ℝ} {B : ℕ} :
        (siteSet.filter (fun z => |siteZ z - c| ≤ (B : ℝ))).card ≤ 1216 * B + 1 := by
    set S := siteSet.filter (fun z => |siteZ z - c| ≤ (B : ℝ))
    by_cases hne : S.Nonempty
    · let m := S.min' hne
      have hm : m ∈ S := Finset.min'_mem S hne
      have hsub : S ⊆ Finset.Icc m (m + (1216 * B : ℤ)) := by
          intro z hz
          refine Finset.mem_Icc.mpr ⟨Finset.min'_le S z hz, ?_⟩
          have h1 := (Finset.mem_filter.mp hz).2
          have h2 := (Finset.mem_filter.mp hm).2
          have hle : (z : ℝ) ≤ (m : ℝ) + ((1216 * B : ℤ) : ℝ) := by
              unfold siteZ at h1 h2
              have : (z : ℝ) / 608 - (m : ℝ) / 608 ≤ 2 * (B : ℝ) := by
                  linarith [(abs_le.mp h1).2, (abs_le.mp h2).1]
              push_cast; linarith
          exact_mod_cast hle
      refine (Finset.card_le_card hsub).trans ?_
      rw [Int.card_Icc]; omega
    · rw [Finset.not_nonempty_iff_eq_empty.mp hne]; simp

private theorem exp_neg_one_le : Real.exp (-1) ≤ 10 / 27 := by
    rw [Real.exp_neg, inv_le_comm₀ (Real.exp_pos 1) (by norm_num)]
    have h5 := Real.sum_le_exp_of_nonneg (by norm_num : (0 : ℝ) ≤ 1) 5
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, Nat.factorial] at h5
    norm_num at h5 ⊢; linarith

private theorem exp_neg_106_le : Real.exp (-106) ≤ 4e-46 := by
    calc Real.exp (-106) = (Real.exp (-1)) ^ 106 := by rw [← Real.exp_nat_mul]; norm_num
      _ ≤ (10 / 27 : ℝ) ^ 106 := pow_le_pow_left₀ (Real.exp_pos _).le exp_neg_one_le 106
      _ ≤ 4e-46 := by norm_num

private theorem phi0_le : phi 0 ≤ 0.4 := by
    have h0 : phi 0 = 1 / Real.sqrt (2 * Real.pi) := by
        unfold phi ProbabilityTheory.gaussianPDFReal; norm_num
    rw [h0, div_le_iff₀ (Real.sqrt_pos.mpr (by positivity))]
    have hpi : (3.14 : ℝ) < Real.pi := Real.pi_gt_d2
    have hsq : (2.5 : ℝ) ≤ Real.sqrt (2 * Real.pi) := by
        rw [Real.le_sqrt (by norm_num) (by positivity)]; linarith
    linarith

private theorem site_t_eq (i : Fin 8) (z : ℤ) :
        let b := packedBand i
        let y_T := z.natAbs * 10^28
        let sgn := decide (z < 0)
        let (tNeg, at_T) :=
            if sgn then (true, y_T + b.c0T)
            else if y_T ≥ b.c0T then (false, y_T - b.c0T)
            else (true, b.c0T - y_T)
        siteZ z - large.coeff i (0 : Fin 26) = (if tNeg then -((at_T : ℝ) / D_T) else (at_T : ℝ) / D_T) ∧
        |siteZ z - large.coeff i (0 : Fin 26)| = (at_T : ℝ) / D_T ∧
        (at_T ≤ CUT15 ↔ |siteZ z - large.coeff i (0 : Fin 26)| ≤ 15) := by
    have hc0T := (check_c0_meta i).2.1
    have hc0r := bandSpec_c0 i
    have hDT : (D_T : ℝ) = 608 * 10^28 := by unfold D_T E28N; push_cast; ring
    have hE : (E28N : ℝ) = 10^28 := by unfold E28N; push_cast; ring
    have hDT_pos : (0 : ℝ) < D_T := by rw [hDT]; positivity
    have hiff (n : ℕ) : (n ≤ CUT15 ↔ (n : ℝ) / D_T ≤ 15) := by
        rw [div_le_iff₀ hDT_pos]; unfold CUT15
        constructor
        · intro h; have : (n : ℝ) ≤ ((15 * D_T : ℕ) : ℝ) := Nat.cast_le.mpr h; push_cast at this; linarith
        · intro h; have : ((n : ℝ)) ≤ ((15 * D_T : ℕ) : ℝ) := by push_cast; linarith
          exact Nat.cast_le.mp this
    dsimp only
    by_cases h1 : z < 0
    · have hd : decide (z < 0) = true := decide_eq_true h1
      simp only [hd, ↓reduceIte]
      have hzc : (z : ℝ) = -(z.natAbs : ℝ) := by
          have : -(z.natAbs : ℤ) = z := by omega
          exact_mod_cast this.symm
      have heq : siteZ z - large.coeff i (0 : Fin 26) = -(((z.natAbs * 10^28 + (packedBand i).c0T : ℕ) : ℝ) / D_T) := by
          unfold siteZ; rw [hzc, hc0r, hE, hc0T, hDT]; push_cast; field_simp; ring
      have habs : |siteZ z - large.coeff i (0 : Fin 26)| = ((z.natAbs * 10^28 + (packedBand i).c0T : ℕ) : ℝ) / D_T := by
          rw [heq, abs_neg, abs_of_nonneg (div_nonneg (Nat.cast_nonneg _) hDT_pos.le)]
      exact ⟨heq, habs, by rw [habs]; exact hiff _⟩
    · have hd : decide (z < 0) = false := decide_eq_false h1
      simp only [hd, Bool.false_eq_true, ↓reduceIte]
      have hz_nn : 0 ≤ z := by omega
      have hzc : (z : ℝ) = (z.natAbs : ℝ) := by
          have hzi := congrArg (Int.cast (R := ℝ)) (Int.natAbs_of_nonneg hz_nn)
          simpa using hzi.symm
      by_cases h2 : z.natAbs * 10^28 ≥ (packedBand i).c0T
      · simp only [h2, ↓reduceIte, Bool.false_eq_true]
        have heq : siteZ z - large.coeff i (0 : Fin 26) = ((z.natAbs * 10^28 - (packedBand i).c0T : ℕ) : ℝ) / D_T := by
            unfold siteZ; rw [hzc, hc0r, hE, Nat.cast_sub h2, hc0T, hDT]; push_cast; field_simp; ring
        have habs : |siteZ z - large.coeff i (0 : Fin 26)| = ((z.natAbs * 10^28 - (packedBand i).c0T : ℕ) : ℝ) / D_T := by
            rw [heq, abs_of_nonneg (div_nonneg (Nat.cast_nonneg _) hDT_pos.le)]
        exact ⟨heq, habs, by rw [habs]; exact hiff _⟩
      · simp only [h2, ↓reduceIte]
        have hlt : z.natAbs * 10^28 ≤ (packedBand i).c0T := by omega
        have heq : siteZ z - large.coeff i (0 : Fin 26) = -((((packedBand i).c0T - z.natAbs * 10^28 : ℕ) : ℝ) / D_T) := by
            unfold siteZ; rw [hzc, hc0r, hE, Nat.cast_sub hlt, hc0T, hDT]; push_cast; field_simp; ring
        have habs : |siteZ z - large.coeff i (0 : Fin 26)| = (((packedBand i).c0T - z.natAbs * 10^28 : ℕ) : ℝ) / D_T := by
            rw [heq, abs_neg, abs_of_nonneg (div_nonneg (Nat.cast_nonneg _) hDT_pos.le)]
        exact ⟨heq, habs, by rw [habs]; exact hiff _⟩

private theorem tail_site_bounds (ok : Checked) (i : Fin 8) (z : ℤ) (hz : z ∈ siteSet)
        (hgt : 15 < |siteZ z - large.coeff i (0 : Fin 26)|) (u : ℝ) (hu : |u| ≤ 0.4) :
        |Frozen.square (siteZ z) (gZ z) (large.coeff i (0 : Fin 26) + u)| ≤ 1e-40 ∧
        |sq1 (siteZ z) (gZ z) (large.coeff i (0 : Fin 26) + u)| ≤ 1e-38 ∧
        |sq2 (siteZ z) (gZ z) (large.coeff i (0 : Fin 26) + u)| ≤ 1e-36 := by
    set c := large.coeff i (0 : Fin 26)
    set t := siteZ z - c
    set d := c - gZ z
    have hmem := Finset.mem_Icc.mp hz
    have hsite_le : |siteZ z| ≤ 72 := by
        unfold siteZ; rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 608), div_le_iff₀ (by norm_num)]
        have : |(z : ℝ)| ≤ 43776 := abs_le.mpr ⟨by exact_mod_cast hmem.1, by exact_mod_cast hmem.2⟩
        linarith
    have hc_b := mref_c0_bounds i
    have hg_b := (gZ_bounds ok z hz i).1
    have hd_le : |d + u| ≤ 116 := by
        have : |d| ≤ 115 := (abs_sub _ _).trans (by rw [abs_of_nonneg hc_b.1]; linarith)
        exact (abs_add_le _ _).trans (by linarith)
    have htu_ge : 14.6 ≤ |t - u| := by
        have := abs_sub_abs_le_abs_sub t u; linarith
    have htu_le : |t - u| ≤ 128 := by
        have : |t| ≤ 127 := (abs_sub _ _).trans (by rw [abs_of_nonneg hc_b.1]; linarith)
        exact (abs_sub _ _).trans (by linarith)
    have hphi_le : phi (t - u) ≤ 2e-46 := by
        rw [phi_exp]
        have hsq : 106 ≤ (t - u)^2 / 2 := by
            have : (14.6 : ℝ)^2 ≤ |t - u|^2 := pow_le_pow_left₀ (by norm_num) htu_ge 2
            rw [sq_abs] at this; linarith
        calc phi 0 * Real.exp (-((t - u)^2 / 2))
            ≤ 0.4 * Real.exp (-106) := mul_le_mul phi0_le (Real.exp_le_exp.mpr (by linarith)) (Real.exp_pos _).le (by norm_num)
          _ ≤ 0.4 * 4e-46 := mul_le_mul_of_nonneg_left exp_neg_106_le (by norm_num)
          _ ≤ 2e-46 := by norm_num
    have hgt_eq : gZ z - (c + u) = -(d + u) := by ring
    have hyt_eq : siteZ z - (c + u) = t - u := by ring
    have hphi_nn : 0 ≤ phi (t - u) := (phi_pos _).le
    have hdsq : (d + u)^2 ≤ 116^2 := sq_le_of_abs_le hd_le
    have htusq : (t - u)^2 ≤ 128^2 := sq_le_of_abs_le htu_le
    refine ⟨?_, ?_, ?_⟩
    · unfold Frozen.square; rw [hyt_eq, hgt_eq, abs_mul, abs_of_nonneg hphi_nn, neg_sq, abs_of_nonneg (sq_nonneg (d + u))]
      calc phi (t - u) * (d + u)^2 ≤ 2e-46 * 116^2 := mul_le_mul hphi_le hdsq (sq_nonneg _) (by norm_num)
        _ ≤ 1e-40 := by norm_num
    · unfold sq1; rw [hyt_eq, hgt_eq, abs_mul, abs_of_nonneg hphi_nn]
      have hbr : |(t - u) * (-(d + u))^2 - 2 * -(d + u)| ≤ 128 * 116^2 + 2 * 116 := by
          rw [neg_sq, mul_neg, sub_neg_eq_add]
          refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
          · rw [abs_mul, abs_of_nonneg (sq_nonneg (d + u))]; exact mul_le_mul htu_le hdsq (sq_nonneg _) (by norm_num)
          · rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]; linarith
      calc phi (t - u) * |(t - u) * (-(d + u))^2 - 2 * -(d + u)|
          ≤ 2e-46 * (128 * 116^2 + 2 * 116) := mul_le_mul hphi_le hbr (abs_nonneg _) (by norm_num)
        _ ≤ 1e-38 := by norm_num
    · unfold sq2; rw [hyt_eq, hgt_eq, abs_mul, abs_of_nonneg hphi_nn]
      have hbr : |((t - u)^2 - 1) * (-(d + u))^2 - 4 * (t - u) * -(d + u) + 2| ≤
              128^2 * 116^2 + 4 * 128 * 116 + 2 := by
          rw [neg_sq]
          have h1 : |((t - u)^2 - 1) * (d + u)^2| ≤ 128^2 * 116^2 := by
              rw [abs_mul, abs_of_nonneg (sq_nonneg (d + u))]
              have ha : |(t - u)^2 - 1| ≤ 128^2 := abs_le.mpr ⟨by nlinarith, by linarith⟩
              exact mul_le_mul ha hdsq (sq_nonneg _) (by norm_num)
          have h2 : |4 * (t - u) * (d + u)| ≤ 4 * 128 * 116 := by
              rw [abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 4)]
              have := mul_le_mul htu_le hd_le (abs_nonneg _) (by norm_num); linarith
          have hrew : ((t - u)^2 - 1) * (d + u)^2 - 4 * (t - u) * -(d + u) + 2 =
              ((t - u)^2 - 1) * (d + u)^2 + 4 * (t - u) * (d + u) + 2 := by ring
          rw [hrew]
          refine (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add h1 h2)) (by norm_num))
      calc phi (t - u) * |((t - u)^2 - 1) * (-(d + u))^2 - 4 * (t - u) * -(d + u) + 2|
          ≤ 2e-46 * (128^2 * 116^2 + 4 * 128 * 116 + 2) := mul_le_mul hphi_le hbr (abs_nonneg _) (by norm_num)
        _ ≤ 1e-36 := by norm_num

private theorem inactive_siteQpoly_zero (i : Fin 8) (z : ℤ)
        (hgt : 15 < |siteZ z - large.coeff i (0 : Fin 26)|) (u : ℝ) :
        siteQpoly i z u = 0 ∧ siteQpoly1 i z u = 0 ∧ siteQpoly2 i z u = 0 := by
    have hst := site_t_eq i z
    have hw : siteWeights i z = (false, false, 0, 0, 0, 0) := by
        unfold siteWeights
        set p_t := if decide (z < 0) then (true, z.natAbs * 10^28 + (packedBand i).c0T)
                   else if z.natAbs * 10^28 ≥ (packedBand i).c0T then (false, z.natAbs * 10^28 - (packedBand i).c0T)
                   else (true, (packedBand i).c0T - z.natAbs * 10^28)
        dsimp only
        have hcut : p_t.2 > CUT15 := by
            by_contra hle
            have h1 : p_t.2 ≤ CUT15 := Nat.le_of_not_lt hle
            exact hgt.not_ge (hst.2.2.mp h1)
        rw [if_pos hcut]
    refine ⟨?_, ?_, ?_⟩ <;> simp [siteQpoly, siteQpoly1, siteQpoly2, hw]

private theorem active_site_factor (y g c u : ℝ) :
        let t := y - c
        let d := c - g
        let Q := Real.exp (-(t^2 / 2)) * Real.exp (t * u) * (d + u)^2
        let Q1 := Real.exp (-(t^2 / 2)) * (t * Real.exp (t * u) * (d + u)^2 + Real.exp (t * u) * (2 * (d + u)))
        let Q2 := Real.exp (-(t^2 / 2)) * (t^2 * Real.exp (t * u) * (d + u)^2 +
            4 * t * Real.exp (t * u) * (d + u) + 2 * Real.exp (t * u))
        Frozen.square y g (c + u) = phi 0 * Real.exp (-(u^2 / 2)) * Q ∧
        sq1 y g (c + u) = phi 0 * Real.exp (-(u^2 / 2)) * (Q1 - u * Q) ∧
        sq2 y g (c + u) = phi 0 * Real.exp (-(u^2 / 2)) * (Q2 - 2 * u * Q1 + (u^2 - 1) * Q) := by
    have hexp : phi (y - (c + u)) = phi 0 * Real.exp (-(u^2 / 2)) * (Real.exp (-((y - c)^2 / 2)) * Real.exp ((y - c) * u)) := by
        rw [phi_exp (y - (c + u)), mul_assoc (phi 0), ← Real.exp_add, ← Real.exp_add]
        congr 2; ring
    refine ⟨?_, ?_, ?_⟩
    · unfold Frozen.square; rw [hexp]; ring
    · unfold sq1; rw [hexp]; ring
    · unfold sq2; rw [hexp]; ring

private def taylorSum (N : ℕ) (x : ℝ) : ℝ := ∑ m ∈ Finset.range N, x ^ m / (Nat.factorial m : ℝ)

private theorem sum_deriv1_eq (t u : ℝ) :
        (∑ m : Fin 75, t ^ m.val / (Nat.factorial m.val : ℝ) * ((m.val : ℝ) * u ^ (m.val - 1))) =
        t * taylorSum 74 (t * u) := by
    rw [Fin.sum_univ_eq_sum_range (fun m => t ^ m / (Nat.factorial m : ℝ) * ((m : ℝ) * u ^ (m - 1))),
        Finset.sum_range_succ']
    simp only [Nat.cast_zero, zero_mul, mul_zero, add_zero]
    unfold taylorSum; rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [Nat.add_sub_cancel, Nat.factorial_succ, Nat.cast_mul, pow_succ', mul_pow]
    have hm : ((m + 1 : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero m)
    field_simp [hm]

private theorem sum_deriv2_eq (t u : ℝ) :
        (∑ m : Fin 75, t ^ m.val / (Nat.factorial m.val : ℝ) *
            ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * u ^ (m.val - 2))) =
        t^2 * taylorSum 73 (t * u) := by
    rw [Fin.sum_univ_eq_sum_range (fun m => t ^ m / (Nat.factorial m : ℝ) *
            ((m : ℝ) * ((m - 1 : ℕ) : ℝ) * u ^ (m - 2))),
        Finset.sum_range_succ', Finset.sum_range_succ']
    simp only [Nat.cast_zero, zero_mul, mul_zero, add_zero, Nat.sub_self]
    unfold taylorSum; rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun m _ => ?_
    have hsub1 : m + 1 + 1 - 1 = m + 1 := by omega
    have hsub2 : m + 1 + 1 - 2 = m := by omega
    rw [hsub1, hsub2, Nat.factorial_succ, Nat.factorial_succ, Nat.cast_mul, Nat.cast_mul,
        pow_succ', pow_succ', mul_pow]
    have hm1 : ((m + 1 : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero m)
    have hm2 : ((m + 2 : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero (m + 1))
    push_cast at hm1 hm2 ⊢
    field_simp [hm1, hm2]

private theorem active_site_taylor_err (t d u rad : ℝ) (hu : |u| ≤ rad) (hrad : 0 ≤ rad)
        (hd : |d| ≤ 115) :
        let Q := Real.exp (-(t^2 / 2)) * Real.exp (t * u) * (d + u)^2
        let Q1 := Real.exp (-(t^2 / 2)) * (t * Real.exp (t * u) * (d + u)^2 + Real.exp (t * u) * (2 * (d + u)))
        let Q2 := Real.exp (-(t^2 / 2)) * (t^2 * Real.exp (t * u) * (d + u)^2 +
            4 * t * Real.exp (t * u) * (d + u) + 2 * Real.exp (t * u))
        let QT := Real.exp (-(t^2 / 2)) * taylorSum 75 (t * u) * (d + u)^2
        let QT1 := Real.exp (-(t^2 / 2)) * (t * taylorSum 74 (t * u) * (d + u)^2 + taylorSum 75 (t * u) * (2 * (d + u)))
        let QT2 := Real.exp (-(t^2 / 2)) * (t^2 * taylorSum 73 (t * u) * (d + u)^2 +
            4 * t * taylorSum 74 (t * u) * (d + u) + 2 * taylorSum 75 (t * u))
        let E := Real.exp (-(t^2 / 2) + |t| * rad)
        let r31 := (|t| * rad)^75 / (Nat.factorial 75 : ℝ)
        let r30 := (|t| * rad)^74 / (Nat.factorial 74 : ℝ)
        let r29 := (|t| * rad)^73 / (Nat.factorial 73 : ℝ)
        |Q - QT| ≤ E * (115 + rad)^2 * r31 ∧
        |Q1 - QT1| ≤ E * (|t| * (115 + rad)^2 * r30 + 2 * (115 + rad) * r31) ∧
        |Q2 - QT2| ≤ E * (t^2 * (115 + rad)^2 * r29 + 4 * |t| * (115 + rad) * r30 + 2 * r31) := by
    have htu_abs : |t * u| ≤ |t| * rad := by
        rw [abs_mul]; exact mul_le_mul_of_nonneg_left hu (abs_nonneg _)
    have hdu : |d + u| ≤ 115 + rad := (abs_add_le d u).trans (add_le_add hd hu)
    have hdu_sq : (d + u)^2 ≤ (115 + rad)^2 := sq_le_of_abs_le hdu
    have htail (N : ℕ) : |Real.exp (t * u) - taylorSum N (t * u)| ≤
            Real.exp (|t| * rad) * ((|t| * rad) ^ N / (Nat.factorial N : ℝ)) := by
        have h := exp_taylor_tail (t * u) N
        have he1 : Real.exp |t * u| ≤ Real.exp (|t| * rad) := Real.exp_le_exp.mpr htu_abs
        have hp1 : |t * u| ^ N ≤ (|t| * rad) ^ N := pow_le_pow_left₀ (abs_nonneg _) htu_abs N
        have hf : (0 : ℝ) < (Nat.factorial N : ℝ) := Nat.cast_pos.mpr (Nat.factorial_pos N)
        unfold taylorSum
        calc |Real.exp (t * u) - ∑ k ∈ Finset.range N, (t * u) ^ k / (Nat.factorial k : ℝ)|
            ≤ (|t * u| ^ N / (Nat.factorial N : ℝ)) * Real.exp |t * u| := h
          _ ≤ ((|t| * rad) ^ N / (Nat.factorial N : ℝ)) * Real.exp (|t| * rad) :=
              mul_le_mul (div_le_div_of_nonneg_right hp1 hf.le) he1 (Real.exp_pos _).le (by positivity)
          _ = Real.exp (|t| * rad) * ((|t| * rad) ^ N / (Nat.factorial N : ℝ)) := mul_comm _ _
    have hE_eq : Real.exp (-(t^2 / 2)) * Real.exp (|t| * rad) = Real.exp (-(t^2 / 2) + |t| * rad) :=
        (Real.exp_add _ _).symm
    have he_pos : 0 ≤ Real.exp (-(t^2 / 2)) := (Real.exp_pos _).le
    refine ⟨?_, ?_, ?_⟩
    · have hsp : Real.exp (-(t^2 / 2)) * Real.exp (t * u) * (d + u)^2 -
              Real.exp (-(t^2 / 2)) * taylorSum 75 (t * u) * (d + u)^2 =
              Real.exp (-(t^2 / 2)) * (d + u)^2 * (Real.exp (t * u) - taylorSum 75 (t * u)) := by ring
      rw [hsp, abs_mul, abs_mul, abs_of_nonneg he_pos, abs_of_nonneg (sq_nonneg _)]
      calc Real.exp (-(t^2 / 2)) * (d + u)^2 * |Real.exp (t * u) - taylorSum 75 (t * u)|
          ≤ Real.exp (-(t^2 / 2)) * (115 + rad)^2 * (Real.exp (|t| * rad) * ((|t| * rad)^75 / (Nat.factorial 75 : ℝ))) :=
              mul_le_mul (mul_le_mul_of_nonneg_left hdu_sq he_pos) (htail 75) (abs_nonneg _) (by positivity)
        _ = Real.exp (-(t^2 / 2) + |t| * rad) * (115 + rad)^2 * ((|t| * rad)^75 / (Nat.factorial 75 : ℝ)) := by
              rw [← hE_eq]; ring
    · have hsp : Real.exp (-(t^2 / 2)) * (t * Real.exp (t * u) * (d + u)^2 + Real.exp (t * u) * (2 * (d + u))) -
              Real.exp (-(t^2 / 2)) * (t * taylorSum 74 (t * u) * (d + u)^2 + taylorSum 75 (t * u) * (2 * (d + u))) =
              Real.exp (-(t^2 / 2)) * (t * (d + u)^2 * (Real.exp (t * u) - taylorSum 74 (t * u)) +
                  2 * (d + u) * (Real.exp (t * u) - taylorSum 75 (t * u))) := by ring
      rw [hsp, abs_mul, abs_of_nonneg he_pos]
      have h1 : |t * (d + u)^2 * (Real.exp (t * u) - taylorSum 74 (t * u))| ≤
              |t| * (115 + rad)^2 * (Real.exp (|t| * rad) * ((|t| * rad)^74 / (Nat.factorial 74 : ℝ))) := by
          rw [abs_mul, abs_mul, abs_of_nonneg (sq_nonneg (d + u))]
          exact mul_le_mul (mul_le_mul_of_nonneg_left hdu_sq (abs_nonneg _)) (htail 74) (abs_nonneg _) (by positivity)
      have h2 : |2 * (d + u) * (Real.exp (t * u) - taylorSum 75 (t * u))| ≤
              2 * (115 + rad) * (Real.exp (|t| * rad) * ((|t| * rad)^75 / (Nat.factorial 75 : ℝ))) := by
          rw [abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
          exact mul_le_mul (by linarith) (htail 75) (abs_nonneg _) (by positivity)
      have htri := (abs_add_le _ _).trans (add_le_add h1 h2)
      calc Real.exp (-(t^2 / 2)) * _ ≤ Real.exp (-(t^2 / 2)) *
              (|t| * (115 + rad)^2 * (Real.exp (|t| * rad) * ((|t| * rad)^74 / (Nat.factorial 74 : ℝ))) +
               2 * (115 + rad) * (Real.exp (|t| * rad) * ((|t| * rad)^75 / (Nat.factorial 75 : ℝ)))) :=
              mul_le_mul_of_nonneg_left htri he_pos
        _ = _ := by rw [← hE_eq]; ring
    · have hsp : Real.exp (-(t^2 / 2)) * (t^2 * Real.exp (t * u) * (d + u)^2 + 4 * t * Real.exp (t * u) * (d + u) + 2 * Real.exp (t * u)) -
              Real.exp (-(t^2 / 2)) * (t^2 * taylorSum 73 (t * u) * (d + u)^2 + 4 * t * taylorSum 74 (t * u) * (d + u) + 2 * taylorSum 75 (t * u)) =
              Real.exp (-(t^2 / 2)) * (t^2 * (d + u)^2 * (Real.exp (t * u) - taylorSum 73 (t * u)) +
                  4 * t * (d + u) * (Real.exp (t * u) - taylorSum 74 (t * u)) +
                  2 * (Real.exp (t * u) - taylorSum 75 (t * u))) := by ring
      rw [hsp, abs_mul, abs_of_nonneg he_pos]
      have h1 : |t^2 * (d + u)^2 * (Real.exp (t * u) - taylorSum 73 (t * u))| ≤
              t^2 * (115 + rad)^2 * (Real.exp (|t| * rad) * ((|t| * rad)^73 / (Nat.factorial 73 : ℝ))) := by
          rw [abs_mul, abs_mul, abs_of_nonneg (sq_nonneg t), abs_of_nonneg (sq_nonneg (d + u))]
          exact mul_le_mul (mul_le_mul_of_nonneg_left hdu_sq (sq_nonneg _)) (htail 73) (abs_nonneg _) (by positivity)
      have h2 : |4 * t * (d + u) * (Real.exp (t * u) - taylorSum 74 (t * u))| ≤
              4 * |t| * (115 + rad) * (Real.exp (|t| * rad) * ((|t| * rad)^74 / (Nat.factorial 74 : ℝ))) := by
          rw [abs_mul, abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 4)]
          exact mul_le_mul (mul_le_mul (by linarith) hdu (abs_nonneg _) (by positivity)) (htail 74) (abs_nonneg _) (by positivity)
      have h3 : |2 * (Real.exp (t * u) - taylorSum 75 (t * u))| ≤
              2 * (Real.exp (|t| * rad) * ((|t| * rad)^75 / (Nat.factorial 75 : ℝ))) := by
          rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
          exact mul_le_mul_of_nonneg_left (htail 75) (by norm_num)
      have htri := (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add h1 h2)) h3)
      calc Real.exp (-(t^2 / 2)) * _ ≤ Real.exp (-(t^2 / 2)) * _ := mul_le_mul_of_nonneg_left htri he_pos
        _ = _ := by rw [← hE_eq]; ring

private theorem exp_64_le : Real.exp 6.4 ≤ 1110 := by
    have h1 : Real.exp 1 ≤ 2.72 := by have := Real.exp_one_lt_d9; linarith
    calc Real.exp 6.4 ≤ Real.exp 7 := Real.exp_le_exp.mpr (by norm_num)
      _ = (Real.exp 1) ^ 7 := by rw [← Real.exp_nat_mul]; norm_num
      _ ≤ 2.72 ^ 7 := pow_le_pow_left₀ (Real.exp_pos _).le h1 7
      _ ≤ 1110 := by norm_num

private theorem sum_pow_fac_le_exp (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (N : ℕ) :
        (∑ m ∈ Finset.range N, (a ^ m / (Nat.factorial m : ℝ)) * b ^ m) ≤ Real.exp (a * b) := by
    calc (∑ m ∈ Finset.range N, (a ^ m / (Nat.factorial m : ℝ)) * b ^ m)
        = ∑ m ∈ Finset.range N, (a * b) ^ m / (Nat.factorial m : ℝ) :=
            Finset.sum_congr rfl fun m _ => by rw [mul_pow, mul_div_right_comm]
      _ ≤ Real.exp (a * b) := Real.sum_le_exp_of_nonneg (mul_nonneg ha hb) N

private theorem sum_deriv1_bound (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
        (∑ m : Fin 75, (a ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * b ^ (m.val - 1))) ≤
        a * Real.exp (a * b) := by
    rw [Fin.sum_univ_eq_sum_range (fun m => (a ^ m / (Nat.factorial m : ℝ)) * ((m : ℝ) * b ^ (m - 1))),
        Finset.sum_range_succ']
    simp only [Nat.cast_zero, zero_mul, mul_zero, add_zero]
    have hrew : (∑ m ∈ Finset.range 74, a ^ (m + 1) / (Nat.factorial (m + 1) : ℝ) *
            (((m + 1 : ℕ) : ℝ) * b ^ (m + 1 - 1))) =
            a * ∑ m ∈ Finset.range 74, (a ^ m / (Nat.factorial m : ℝ)) * b ^ m := by
        rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun m _ => ?_
        rw [Nat.add_sub_cancel, Nat.factorial_succ, Nat.cast_mul, pow_succ']
        have hm : ((m + 1 : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero m)
        field_simp [hm]
    rw [hrew]; exact mul_le_mul_of_nonneg_left (sum_pow_fac_le_exp a b ha hb 74) ha

private theorem sum_deriv2_bound (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
        (∑ m : Fin 75, (a ^ m.val / (Nat.factorial m.val : ℝ)) *
            ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * b ^ (m.val - 2))) ≤
        a ^ 2 * Real.exp (a * b) := by
    rw [Fin.sum_univ_eq_sum_range (fun m => (a ^ m / (Nat.factorial m : ℝ)) *
            ((m : ℝ) * ((m - 1 : ℕ) : ℝ) * b ^ (m - 2))),
        Finset.sum_range_succ', Finset.sum_range_succ']
    simp only [Nat.cast_zero, zero_mul, mul_zero, add_zero, Nat.sub_self]
    have hrew : (∑ m ∈ Finset.range 73, a ^ (m + 1 + 1) / (Nat.factorial (m + 1 + 1) : ℝ) *
            (((m + 1 + 1 : ℕ) : ℝ) * ((m + 1 + 1 - 1 : ℕ) : ℝ) * b ^ (m + 1 + 1 - 2))) =
            a ^ 2 * ∑ m ∈ Finset.range 73, (a ^ m / (Nat.factorial m : ℝ)) * b ^ m := by
        rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun m _ => ?_
        rw [show m + 1 + 1 - 1 = m + 1 by omega, show m + 1 + 1 - 2 = m by omega,
            Nat.factorial_succ, Nat.factorial_succ, Nat.cast_mul, Nat.cast_mul, pow_succ', pow_succ']
        have hm1 : (m : ℝ) + 1 ≠ 0 := by positivity
        have hm2 : (m : ℝ) + 1 + 1 ≠ 0 := by positivity
        push_cast; field_simp [hm1, hm2]
    rw [hrew]; exact mul_le_mul_of_nonneg_left (sum_pow_fac_le_exp a b ha hb 73) (sq_nonneg a)

private theorem mode_sum_diff_bounds (t u rad : ℝ) (tNeg : Bool) (uu : ℕ)
        (hu : |u| ≤ rad) (hrad35 : rad ≤ 0.4)
        (ht_sgn : t = (if tNeg then -|t| else |t|))
        (hpow_err : ∀ m : ℕ, |val192 (pow192 uu m) - (|t| / 16) ^ m| ≤ 2 * (m : ℝ) * 5e-58)
        (X Y eps0 : ℝ) (hX : |X| ≤ 14000) (hXY : |X - Y| ≤ eps0) (heps : 0 ≤ eps0) :
        |(∑ m : Fin 75, X * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
            (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val) -
         (∑ m : Fin 75, Y * (t ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val)| ≤
        eps0 * Real.exp (|t| * rad) + 14000 * (148 * 5e-58) * 1110 ∧
        |(∑ m : Fin 75, X * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
            (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * u ^ (m.val - 1))) -
         (∑ m : Fin 75, Y * (t ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * u ^ (m.val - 1)))| ≤
        eps0 * (|t| * Real.exp (|t| * rad)) + 14000 * (148 * 5e-58) * (16 * 1110) ∧
        |(∑ m : Fin 75, X * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
            (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * u ^ (m.val - 2))) -
         (∑ m : Fin 75, Y * (t ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * u ^ (m.val - 2)))| ≤
        eps0 * (t^2 * Real.exp (|t| * rad)) + 14000 * (148 * 5e-58) * (256 * 1110) := by
    have hu35 : |u| ≤ 0.4 := hu.trans hrad35
    have hExp_u : Real.exp (|t| * |u|) ≤ Real.exp (|t| * rad) :=
        Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hu (abs_nonneg t))
    have hExp_16u : Real.exp (16 * |u|) ≤ 1110 :=
        (Real.exp_le_exp.mpr (by linarith only [hu35])).trans exp_64_le
    have hsum_t (N : ℕ) : (∑ m ∈ Finset.range N, (|t| ^ m / (Nat.factorial m : ℝ)) * |u| ^ m) ≤ Real.exp (|t| * rad) :=
        (sum_pow_fac_le_exp |t| |u| (abs_nonneg t) (abs_nonneg u) N).trans hExp_u
    have hsum_16 (N : ℕ) : (∑ m ∈ Finset.range N, ((16 : ℝ) ^ m / (Nat.factorial m : ℝ)) * |u| ^ m) ≤ 1110 :=
        (sum_pow_fac_le_exp 16 |u| (by norm_num) (abs_nonneg u) N).trans hExp_16u
    have hsum_16_1 : (∑ m : Fin 75, ((16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * |u| ^ (m.val - 1))) ≤ 16 * 1110 :=
        (sum_deriv1_bound 16 |u| (by norm_num) (abs_nonneg u)).trans (mul_le_mul_of_nonneg_left hExp_16u (by norm_num))
    have hsum_16_2 : (∑ m : Fin 75, ((16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) *
            ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * |u| ^ (m.val - 2))) ≤ 256 * 1110 := by
        have h := (sum_deriv2_bound 16 |u| (by norm_num) (abs_nonneg u)).trans
            (mul_le_mul_of_nonneg_left hExp_16u (by norm_num))
        linarith only [h]
    have hsum_t_1 : (∑ m : Fin 75, (|t| ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * |u| ^ (m.val - 1))) ≤
            |t| * Real.exp (|t| * rad) :=
        (sum_deriv1_bound |t| |u| (abs_nonneg t) (abs_nonneg u)).trans (mul_le_mul_of_nonneg_left hExp_u (abs_nonneg t))
    have hsum_t_2 : (∑ m : Fin 75, (|t| ^ m.val / (Nat.factorial m.val : ℝ)) *
            ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * |u| ^ (m.val - 2))) ≤
            t^2 * Real.exp (|t| * rad) := by
        have h := (sum_deriv2_bound |t| |u| (abs_nonneg t) (abs_nonneg u)).trans
            (mul_le_mul_of_nonneg_left hExp_u (sq_nonneg |t|))
        rwa [sq_abs] at h
    have hcoeff_m (m : Fin 75) :
            ((if tNeg then (-1 : ℝ) ^ m.val else 1) * (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) *
            (|t| / 16) ^ m.val = t ^ m.val / (Nat.factorial m.val : ℝ) := by
        have htpow : (if tNeg then (-1 : ℝ) ^ m.val else 1) * |t| ^ m.val = t ^ m.val := by
            conv_rhs => rw [ht_sgn]
            split_ifs
            · rw [show -|t| = (-1 : ℝ) * |t| by ring, mul_pow]
            · rw [one_mul]
        rw [div_pow, mul_div_assoc, ← mul_div_assoc, mul_assoc]
        have h16 : (16 : ℝ) ^ m.val ≠ 0 := by positivity
        field_simp [h16]; rw [← htpow]
    have hmode_bound (m : Fin 75) :
            |X * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
                (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) -
             Y * (t ^ m.val / (Nat.factorial m.val : ℝ))| ≤
            eps0 * (|t| ^ m.val / (Nat.factorial m.val : ℝ)) +
            (14000 * (148 * 5e-58)) * ((16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) := by
        rw [← hcoeff_m m]
        have htsgn : |(if tNeg then (-1 : ℝ) ^ m.val else 1)| = 1 := by split_ifs <;> simp
        have hfac_pos : (0 : ℝ) < (Nat.factorial m.val : ℝ) := Nat.cast_pos.mpr (Nat.factorial_pos m.val)
        have h16_pos : (0 : ℝ) < (16 : ℝ) ^ m.val := by positivity
        have hsp : X * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
                (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) -
                Y * (((if tNeg then (-1 : ℝ) ^ m.val else 1) * (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) *
                    (|t| / 16) ^ m.val) =
                (X - Y) * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ) *
                    (|t| / 16) ^ m.val) +
                X * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * (val192 (pow192 uu m.val) - (|t| / 16) ^ m.val) *
                    (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) := by ring
        rw [hsp]
        refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
        · rw [abs_mul, hcoeff_m m, abs_div, abs_pow, abs_of_pos hfac_pos]
          exact mul_le_mul_of_nonneg_right hXY (div_nonneg (pow_nonneg (abs_nonneg t) m.val) hfac_pos.le)
        · rw [abs_mul, abs_div, abs_mul, abs_mul, htsgn, one_mul,
              abs_of_pos h16_pos, abs_of_pos hfac_pos, mul_div_assoc]
          have hm30 : (m.val : ℝ) ≤ 74 := by exact_mod_cast Nat.le_of_lt_succ m.isLt
          have hp : |val192 (pow192 uu m.val) - (|t| / 16) ^ m.val| ≤ 148 * 5e-58 :=
              (hpow_err m.val).trans (by linarith only [hm30])
          rw [← mul_assoc]
          exact mul_le_mul_of_nonneg_right (mul_le_mul hX hp (abs_nonneg _) (by norm_num))
              (div_nonneg h16_pos.le hfac_pos.le)
    refine ⟨?_, ?_, ?_⟩
    · rw [← Finset.sum_sub_distrib]
      refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
      calc (∑ m : Fin 75, _) ≤ ∑ m : Fin 75,
              (eps0 * ((|t| ^ m.val / (Nat.factorial m.val : ℝ)) * |u| ^ m.val) +
               (14000 * (148 * 5e-58)) * (((16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * |u| ^ m.val)) := by
              refine Finset.sum_le_sum fun m _ => ?_
              rw [← sub_mul, abs_mul, abs_pow]
              have h1 := mul_le_mul_of_nonneg_right (hmode_bound m) (pow_nonneg (abs_nonneg u) m.val)
              linarith only [h1]
        _ = eps0 * (∑ m ∈ Finset.range 75, (|t| ^ m / (Nat.factorial m : ℝ)) * |u| ^ m) +
            (14000 * (148 * 5e-58)) * (∑ m ∈ Finset.range 75, ((16 : ℝ) ^ m / (Nat.factorial m : ℝ)) * |u| ^ m) := by
              rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
                  Fin.sum_univ_eq_sum_range (fun m => (|t| ^ m / (Nat.factorial m : ℝ)) * |u| ^ m),
                  Fin.sum_univ_eq_sum_range (fun m => ((16 : ℝ) ^ m / (Nat.factorial m : ℝ)) * |u| ^ m)]
        _ ≤ eps0 * Real.exp (|t| * rad) + (14000 * (148 * 5e-58)) * 1110 :=
              add_le_add (mul_le_mul_of_nonneg_left (hsum_t 75) heps)
                  (mul_le_mul_of_nonneg_left (hsum_16 75) (by norm_num))
    · rw [← Finset.sum_sub_distrib]
      refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
      calc (∑ m : Fin 75, _) ≤ ∑ m : Fin 75,
              (eps0 * ((|t| ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * |u| ^ (m.val - 1))) +
               (14000 * (148 * 5e-58)) * (((16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * |u| ^ (m.val - 1)))) := by
              refine Finset.sum_le_sum fun m _ => ?_
              rw [← sub_mul, abs_mul, abs_mul, abs_of_nonneg (a := (m.val : ℝ)) (Nat.cast_nonneg m.val), abs_pow]
              have h1 := mul_le_mul_of_nonneg_right (hmode_bound m)
                  (mul_nonneg (Nat.cast_nonneg m.val) (pow_nonneg (abs_nonneg u) (m.val - 1)))
              linarith only [h1]
        _ = eps0 * (∑ m : Fin 75, (|t| ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * |u| ^ (m.val - 1))) +
            (14000 * (148 * 5e-58)) * (∑ m : Fin 75, ((16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * |u| ^ (m.val - 1))) := by
              rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
        _ ≤ eps0 * (|t| * Real.exp (|t| * rad)) + (14000 * (148 * 5e-58)) * (16 * 1110) :=
              add_le_add (mul_le_mul_of_nonneg_left hsum_t_1 heps)
                  (mul_le_mul_of_nonneg_left hsum_16_1 (by norm_num))
    · rw [← Finset.sum_sub_distrib]
      refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
      calc (∑ m : Fin 75, _) ≤ ∑ m : Fin 75,
              (eps0 * ((|t| ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * |u| ^ (m.val - 2))) +
               (14000 * (148 * 5e-58)) * (((16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * |u| ^ (m.val - 2)))) := by
              refine Finset.sum_le_sum fun m _ => ?_
              rw [← sub_mul, abs_mul, abs_mul, abs_mul,
                  abs_of_nonneg (a := (m.val : ℝ)) (Nat.cast_nonneg m.val),
                  abs_of_nonneg (a := ((m.val - 1 : ℕ) : ℝ)) (Nat.cast_nonneg (m.val - 1)), abs_pow]
              have h1 := mul_le_mul_of_nonneg_right (hmode_bound m)
                  (mul_nonneg (mul_nonneg (Nat.cast_nonneg m.val) (Nat.cast_nonneg (m.val - 1)))
                      (pow_nonneg (abs_nonneg u) (m.val - 2)))
              linarith only [h1]
        _ = eps0 * (∑ m : Fin 75, (|t| ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * |u| ^ (m.val - 2))) +
            (14000 * (148 * 5e-58)) * (∑ m : Fin 75, ((16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * |u| ^ (m.val - 2))) := by
              rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
        _ ≤ eps0 * (t^2 * Real.exp (|t| * rad)) + (14000 * (148 * 5e-58)) * (256 * 1110) :=
              add_le_add (mul_le_mul_of_nonneg_left hsum_t_2 heps)
                  (mul_le_mul_of_nonneg_left hsum_16_2 (by norm_num))

private theorem active_site_disc_finish (t u rad Ahat Aex Bhat Bex wCval : ℝ)
        (tNeg : Bool) (uu : ℕ)
        (hle : |t| ≤ 15) (hu : |u| ≤ rad) (hrad : 0 ≤ rad) (hrad35 : rad ≤ 0.4)
        (ht_sgn : t = (if tNeg then -|t| else |t|))
        (hpow_err : ∀ m : ℕ, |val192 (pow192 uu m) - (|t| / 16) ^ m| ≤ 2 * (m : ℝ) * 5e-58)
        (hA_le : |Ahat| ≤ 14000) (hA_err' : |Ahat - Aex| ≤ 5e-35)
        (hB_le : |Bhat| ≤ 250) (hB_err : |Bhat - Bex| ≤ 5e-37)
        (hwC_nn : 0 ≤ wCval) (hwC_le : wCval ≤ 2) (hwC_err : |wCval - Real.exp (-(t^2 / 2))| ≤ 1e-57) :
        |(∑ m : Fin 75, Ahat * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
            (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val) -
         (∑ m : Fin 75, Aex * (t ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val)| ≤
            6e-32 ∧
        |((∑ m : Fin 75, Bhat * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
            (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val) +
          (∑ m : Fin 75, Ahat * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
            (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * u ^ (m.val - 1)))) -
         ((∑ m : Fin 75, Bex * (t ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val) +
          (∑ m : Fin 75, Aex * (t ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * u ^ (m.val - 1))))| ≤
            9e-31 ∧
        |((∑ m : Fin 75, (2 * wCval) * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
            (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val) +
          (∑ m : Fin 75, (2 * Bhat) * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
            (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * u ^ (m.val - 1))) +
          (∑ m : Fin 75, Ahat * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
            (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * u ^ (m.val - 2)))) -
         ((∑ m : Fin 75, (2 * Real.exp (-(t^2 / 2))) * (t ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val) +
          (∑ m : Fin 75, (2 * Bex) * (t ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * u ^ (m.val - 1))) +
          (∑ m : Fin 75, Aex * (t ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * u ^ (m.val - 2))))| ≤
            2e-29 := by
    have hexp_trad : Real.exp (|t| * rad) ≤ 1110 :=
        (Real.exp_le_exp.mpr (by nlinarith only [hle, hrad, hrad35, abs_nonneg t])).trans exp_64_le
    have hmsdA := mode_sum_diff_bounds t u rad tNeg uu hu hrad35 ht_sgn hpow_err
        Ahat Aex (5e-35) hA_le hA_err'
        (by norm_num)
    have hmsdB := mode_sum_diff_bounds t u rad tNeg uu hu hrad35 ht_sgn hpow_err
        Bhat Bex (5e-37) (hB_le.trans (by norm_num)) hB_err
        (by norm_num)
    refine ⟨?_, ?_, ?_⟩

    · exact hmsdA.1.trans (by linarith only [hexp_trad])
    · have h1 := hmsdB.1
      have h2 := hmsdA.2.1
      rw [show ∀ a1 a2 b1 b2 : ℝ, a1 + a2 - (b1 + b2) = (a1 - b1) + (a2 - b2) by intros; ring]
      have htri := (abs_add_le _ _).trans (add_le_add h1 h2)

      have hx := mul_le_mul hle hexp_trad (Real.exp_pos _).le (by norm_num)
      exact htri.trans (by linarith only [hexp_trad, hx])
    · have h2wC_le : |2 * wCval| ≤ 14000 := by
          rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2), abs_of_nonneg hwC_nn]; linarith only [hwC_le]
      have h2wC_err : |2 * wCval - 2 * Real.exp (-(t^2 / 2))| ≤ 2e-57 := by
          rw [← mul_sub, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]; linarith only [hwC_err]
      have h2B_le : |2 * Bhat| ≤ 14000 := by
          rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]; linarith only [hB_le]
      have h2B_err : |2 * Bhat - 2 * Bex| ≤ 1e-36 := by
          rw [← mul_sub, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]; linarith only [hB_err]
      have h1 := (mode_sum_diff_bounds t u rad tNeg uu hu hrad35 ht_sgn hpow_err
          (2 * wCval) (2 * Real.exp (-(t^2 / 2))) 2e-57 h2wC_le h2wC_err (by norm_num)).1
      have h2 := (mode_sum_diff_bounds t u rad tNeg uu hu hrad35 ht_sgn hpow_err
          (2 * Bhat) (2 * Bex) (1e-36) h2B_le h2B_err
          (by norm_num)).2.1
      have h3 := hmsdA.2.2
      rw [show ∀ a1 a2 a3 b1 b2 b3 : ℝ, a1 + a2 + a3 - (b1 + b2 + b3) = (a1 - b1) + (a2 - b2) + (a3 - b3) by intros; ring]
      have htri := (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add h1 h2)) h3)
      have htsq : t^2 ≤ 225 := (sq_le_of_abs_le hle).trans (by norm_num)

      have hx := mul_le_mul hle hexp_trad (Real.exp_pos _).le (by norm_num)
      have hy := mul_le_mul htsq hexp_trad (Real.exp_pos _).le (by norm_num)
      exact htri.trans (by linarith only [hexp_trad, hx, hy])

private theorem active_site_disc_err (ok : Checked) (i : Fin 8) (z : ℤ) (hz : z ∈ siteSet)
        (hle : |siteZ z - large.coeff i (0 : Fin 26)| ≤ 15) (u rad : ℝ) (hu : |u| ≤ rad)
        (hrad : 0 ≤ rad) (hrad35 : rad ≤ 0.4) :
        let c := large.coeff i (0 : Fin 26)
        let t := siteZ z - c
        let d := c - gZ z
        let QT := Real.exp (-(t^2 / 2)) * taylorSum 75 (t * u) * (d + u)^2
        let QT1 := Real.exp (-(t^2 / 2)) * (t * taylorSum 74 (t * u) * (d + u)^2 + taylorSum 75 (t * u) * (2 * (d + u)))
        let QT2 := Real.exp (-(t^2 / 2)) * (t^2 * taylorSum 73 (t * u) * (d + u)^2 +
            4 * t * taylorSum 74 (t * u) * (d + u) + 2 * taylorSum 75 (t * u))
        |QT - siteQpoly i z u| ≤ 6e-32 ∧
        |QT1 - siteQpoly1 i z u| ≤ 9e-31 ∧
        |QT2 - siteQpoly2 i z u| ≤ 2e-29 := by
    set c := large.coeff i (0 : Fin 26)
    set t := siteZ z - c
    set d := c - gZ z
    have hst := site_t_eq i z
    set b := packedBand i
    set y_T := z.natAbs * 10^28
    set g_nat := evalG192 z.natAbs
    set sgn := decide (z < 0)
    set p_t := if sgn then (true, y_T + b.c0T) else if y_T ≥ b.c0T then (false, y_T - b.c0T) else (true, b.c0T - y_T)
    set tNeg := p_t.1
    set at_T := p_t.2
    have hnotcut : ¬ (at_T > CUT15) := not_lt.mpr (hst.2.2.mpr hle)
    set e := decay192 (at_T * at_T) D_T_SQ2
    set uu := (at_T * sc192) / D16
    set p_d := if sgn then (false, b.c0sc + g_nat) else if b.c0sc ≥ g_nat then (false, b.c0sc - g_nat) else (true, g_nat - b.c0sc)
    set dNeg := p_d.1
    set dMag := p_d.2
    set wC := e
    set wB := (e * dMag) >>> 192
    set wA := (wB * dMag) >>> 192
    have hw_eq : siteWeights i z = (tNeg, dNeg, wA, wB, wC, uu) := by
        unfold siteWeights; dsimp only; rw [if_neg hnotcut]
    have hsc_pos : (0 : ℝ) < sc192 := by norm_num [sc192]
    have hsc_inv : 1 / (sc192 : ℝ) ≤ 5e-58 := by unfold sc192; norm_num
    have hat_eq : |t| = (at_T : ℝ) / D_T := hst.2.1
    have ht_sgn : t = (if tNeg then -|t| else |t|) := by
        rw [hat_eq]; exact hst.1
    have he_err : |val192 e - Real.exp (-(t^2 / 2))| ≤ 1e-57 := by
        have hspec := (decay192_spec (at_T * at_T) (by decide +kernel : 0 < D_T_SQ2)).2
        have harg : ((at_T * at_T : ℕ) : ℝ) / (D_T_SQ2 : ℝ) = t^2 / 2 := by
            have h1 : (D_T_SQ2 : ℝ) = 2 * (D_T : ℝ)^2 := by unfold D_T_SQ2; push_cast; ring
            rw [h1, ← sq_abs t, hat_eq]; push_cast; field_simp
        rwa [harg] at hspec
    have huu_le : uu ≤ sc192 := by
        have h1 : at_T ≤ 16 * D_T := (Nat.le_of_not_lt hnotcut).trans (by decide +kernel : CUT15 ≤ 16 * D_T)
        have hD16 : D16 = 16 * D_T := rfl
        unfold uu; rw [hD16]
        exact (Nat.div_le_div_right (Nat.mul_le_mul_right sc192 h1)).trans_eq
            (Nat.mul_div_cancel_left sc192 (by decide +kernel : 0 < 16 * D_T))
    have huu_err : |val192 uu - |t| / 16| ≤ 5e-58 := by
        have hr := val192_round (at_T * sc192) (by decide +kernel : 0 < D16)
        have hcast : ((at_T * sc192 : ℕ) : ℝ) / (D16 : ℝ) / (sc192 : ℝ) = |t| / 16 := by
            rw [hat_eq]; unfold D16; push_cast; field_simp
        rwa [hcast] at hr
    have hpow_err (m : ℕ) : |val192 (pow192 uu m) - (|t| / 16) ^ m| ≤ 2 * (m : ℝ) * 5e-58 :=
        (pow192_spec uu huu_le (|t| / 16) (by positivity) (by linarith) huu_err m).2
    set d_hat : ℝ := if dNeg then -val192 dMag else val192 dMag
    have hc0sc_err : |val192 b.c0sc - c| ≤ 5e-58 := by
        have hm := check_c0_meta i
        change |val192 (packedBand i).c0sc - large.coeff i (0 : Fin 26)| ≤ 5e-58
        rw [hm.2.2.1, bandSpec_c0 i]
        have hr := val192_round ((packedBand i).c0Int * sc192) (by decide +kernel : 0 < 10^28)
        have hcast : (((packedBand i).c0Int * sc192 : ℕ) : ℝ) / ((10^28 : ℕ) : ℝ) / (sc192 : ℝ) =
                ((packedBand i).c0Int : ℝ) / E28N := by unfold E28N; push_cast; field_simp
        rwa [hcast] at hr
    have hg_spec := gZ_bounds ok z hz i
    have hd_hat_eq : d_hat = val192 b.c0sc - (if sgn then -val192 g_nat else val192 g_nat) := by
        by_cases h1 : sgn = true
        · simp only [d_hat, dNeg, dMag, p_d, h1, ↓reduceIte, Bool.false_eq_true, val192]; push_cast; ring
        · have h1f : sgn = false := Bool.eq_false_iff.mpr h1
          by_cases h2 : b.c0sc ≥ g_nat
          · simp only [d_hat, dNeg, dMag, p_d, h1f, h2, ↓reduceIte, Bool.false_eq_true, val192, Nat.cast_sub h2]; ring
          · simp only [d_hat, dNeg, dMag, p_d, h1f, h2, ↓reduceIte, Bool.false_eq_true, val192,
                Nat.cast_sub (by omega : b.c0sc ≤ g_nat)]; ring

    have he_nn : 0 ≤ Real.exp (-(t^2 / 2)) := (Real.exp_pos _).le
    have he_le : Real.exp (-(t^2 / 2)) ≤ 1 :=
        Real.exp_le_one_iff.mpr (by linarith only [sq_nonneg t])
    have hg_signed_err : Real.exp (-(t^2 / 2)) *
            |(if sgn then -val192 g_nat else val192 g_nat) - gZ z| ≤ 1e-37 := hg_spec.2.2
    have hd_err : Real.exp (-(t^2 / 2)) * |d_hat - d| ≤ 1.1e-37 := by
        have hsp : d_hat - d = (val192 b.c0sc - c) - ((if sgn then -val192 g_nat else val192 g_nat) - gZ z) := by
            rw [hd_hat_eq]; ring

        rw [hsp]
        refine (mul_le_mul_of_nonneg_left (abs_sub _ _) he_nn).trans ?_
        rw [mul_add]
        exact (add_le_add (mul_le_mul he_le hc0sc_err (abs_nonneg _) (by norm_num))
            hg_signed_err).trans (by norm_num)
    have hd_abs : |d| ≤ 115 := by
        have hc_b := mref_c0_bounds i
        exact (abs_sub _ _).trans (by rw [abs_of_nonneg hc_b.1]; linarith [hg_spec.1])
    have hdhat_abs : |d_hat| ≤ 115 := by
        have hc : |val192 b.c0sc| ≤ 55 := by
            rw [abs_of_nonneg (by unfold val192; positivity)]
            linarith only [(abs_le.mp hc0sc_err).2, (mref_c0_bounds i).2]
        have hg : |val192 g_nat| ≤ 60 := by
            rw [abs_of_nonneg (by unfold val192; positivity), val192, div_le_iff₀ hsc_pos]
            exact_mod_cast hg_spec.2.1
        rw [hd_hat_eq]
        refine (abs_sub _ _).trans ?_
        split_ifs <;> first | linarith only [hc, hg] | rw [abs_neg]; linarith only [hc, hg]
    have hround_shr (a b_nat : ℕ) : |val192 ((a * b_nat) >>> 192) - val192 a * val192 b_nat| ≤ 5e-58 := by
        rw [Nat.shiftRight_eq_div_pow]
        have hsc_eq : (2^192 : ℕ) = sc192 := rfl
        rw [hsc_eq]
        have hq := Nat.div_add_mod (a * b_nat) sc192
        have hmod : (a * b_nat) % sc192 < sc192 := Nat.mod_lt _ (by decide +kernel : 0 < sc192)
        have hreal : (sc192 : ℝ) * ((a * b_nat / sc192 : ℕ) : ℝ) + ((a * b_nat % sc192 : ℕ) : ℝ) =
                (a : ℝ) * (b_nat : ℝ) := by exact_mod_cast hq
        have hdiff : val192 (a * b_nat / sc192) - val192 a * val192 b_nat =
                -((a * b_nat % sc192 : ℕ) : ℝ) / ((sc192 : ℝ) ^ 2) := by
            unfold val192; field_simp [hsc_pos.ne']; linarith only [hreal]
        rw [hdiff, neg_div, abs_neg, abs_of_nonneg (by positivity)]
        have hmod_r : ((a * b_nat % sc192 : ℕ) : ℝ) ≤ (sc192 : ℝ) := by exact_mod_cast hmod.le
        have h1 : ((a * b_nat % sc192 : ℕ) : ℝ) / (sc192 : ℝ) ^ 2 ≤ 1 / (sc192 : ℝ) := by
            rw [div_le_div_iff₀ (sq_pos_of_pos hsc_pos) hsc_pos]; nlinarith only [hmod_r, hsc_pos]
        exact h1.trans hsc_inv
    set dsgn : ℝ := if dNeg then -1 else 1
    have hdmag_eq : dsgn * val192 dMag = d_hat := by
        unfold dsgn d_hat; split_ifs <;> ring
    have hwC_err : |val192 wC - Real.exp (-(t^2 / 2))| ≤ 1e-57 := he_err
    have hwB_err : |dsgn * val192 wB - Real.exp (-(t^2 / 2)) * d| ≤
            2e-37 := by
        have hr := hround_shr e dMag
        have hdsgn_abs : |dsgn| = 1 := by unfold dsgn; split_ifs <;> norm_num
        have h1 : |dsgn * val192 wB - val192 e * d_hat| ≤ 5e-58 := by
            rw [← hdmag_eq, show dsgn * val192 wB - val192 e * (dsgn * val192 dMag) =
                dsgn * (val192 wB - val192 e * val192 dMag) by ring, abs_mul, hdsgn_abs, one_mul]
            exact hr
        have h2 : |val192 e * d_hat - Real.exp (-(t^2 / 2)) * d| ≤
                1.5e-37 := by
            have hsp : val192 e * d_hat - Real.exp (-(t^2 / 2)) * d =
                    (val192 e - Real.exp (-(t^2 / 2))) * d_hat + Real.exp (-(t^2 / 2)) * (d_hat - d) := by ring
            rw [hsp]
            have h1' : |(val192 e - Real.exp (-(t^2 / 2))) * d_hat| ≤ 2e-55 := by
                rw [abs_mul]; exact (mul_le_mul he_err hdhat_abs (abs_nonneg _) (by norm_num)).trans (by norm_num)
            have h2' : |Real.exp (-(t^2 / 2)) * (d_hat - d)| ≤ 1.1e-37 := by
                rw [abs_mul, abs_of_nonneg he_nn]; exact hd_err
            have := (abs_add_le _ _).trans (add_le_add h1' h2'); linarith only [this]
        exact (abs_sub_le _ (val192 e * d_hat) _).trans (by linarith)
    have hwA_err : |val192 wA - Real.exp (-(t^2 / 2)) * d^2| ≤
            4e-35 := by
        have hr := hround_shr wB dMag
        have hdsgn2 : dsgn * dsgn = 1 := by unfold dsgn; split_ifs <;> norm_num
        have hwb_dmag : val192 wB * val192 dMag = (dsgn * val192 wB) * d_hat := by
            rw [← hdmag_eq]; calc val192 wB * val192 dMag = (dsgn * dsgn) * (val192 wB * val192 dMag) := by rw [hdsgn2, one_mul]
              _ = (dsgn * val192 wB) * (dsgn * val192 dMag) := by ring
        have h2 : |(dsgn * val192 wB) * d_hat - Real.exp (-(t^2 / 2)) * d^2| ≤
                3.8e-35 := by
            have hsp : (dsgn * val192 wB) * d_hat - Real.exp (-(t^2 / 2)) * d^2 =
                    (dsgn * val192 wB - Real.exp (-(t^2 / 2)) * d) * d_hat +
                    (Real.exp (-(t^2 / 2)) * d) * (d_hat - d) := by ring
            rw [hsp]
            have ha : |(dsgn * val192 wB - Real.exp (-(t^2 / 2)) * d) * d_hat| ≤
                    (2e-37) * 115 := by
                rw [abs_mul]; exact mul_le_mul hwB_err hdhat_abs (abs_nonneg _) (by positivity)
            have hb : |(Real.exp (-(t^2 / 2)) * d) * (d_hat - d)| ≤

                    115 * 1.1e-37 := by
                rw [abs_mul, abs_mul, abs_of_nonneg he_nn, mul_comm _ |d|, mul_assoc]
                exact mul_le_mul hd_abs hd_err (mul_nonneg he_nn (abs_nonneg _)) (by norm_num)
            have htri := (abs_add_le _ _).trans (add_le_add ha hb)
            linarith only [htri, he_nn]
        rw [← hwb_dmag] at h2
        exact (abs_sub_le _ (val192 wB * val192 dMag) _).trans (by linarith only [hr, h2])
    have hwC_le : val192 wC ≤ 2 := by
        have h2 := (abs_le.mp hwC_err).2
        have h1 : Real.exp (-(t^2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith only [sq_nonneg t])
        linarith only [h1, h2]
    have hwB_le : |dsgn * val192 wB| ≤ 116 := by
        have h1 : Real.exp (-(t^2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith only [sq_nonneg t])
        have h2 : |Real.exp (-(t^2 / 2)) * d| ≤ 115 := by
            rw [abs_mul, abs_of_nonneg he_nn]; nlinarith only [h1, hd_abs, he_nn, abs_nonneg d]
        have h3 := abs_sub_abs_le_abs_sub (dsgn * val192 wB) (Real.exp (-(t^2 / 2)) * d)
        nlinarith only [h1, h2, h3, hwB_err]
    have hwA_le : val192 wA ≤ 13500 := by
        have h2 := (abs_le.mp hwA_err).2
        have h1 : Real.exp (-(t^2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith only [sq_nonneg t])
        have hd2 : d^2 ≤ 13225 := (sq_le_of_abs_le hd_abs).trans (by norm_num)
        nlinarith only [h1, h2, hd2, he_nn, sq_nonneg d]
    set Ahat := val192 wA + 2 * (dsgn * val192 wB) * u + val192 wC * u^2
    set Aex := Real.exp (-(t^2 / 2)) * (d + u)^2
    set Bhat := 2 * (dsgn * val192 wB) + 2 * val192 wC * u
    set Bex := Real.exp (-(t^2 / 2)) * (2 * (d + u))
    have hu35 : |u| ≤ 0.4 := hu.trans hrad35
    have husq : u^2 ≤ 0.4^2 := sq_le_of_abs_le hu35
    have hA_err' : |Ahat - Aex| ≤ 5e-35 := by
        have hsp : Ahat - Aex = (val192 wA - Real.exp (-(t^2 / 2)) * d^2) +
            2 * u * (dsgn * val192 wB - Real.exp (-(t^2 / 2)) * d) +
            u^2 * (val192 wC - Real.exp (-(t^2 / 2))) := by unfold Ahat Aex; ring
        rw [hsp]
        have h1 : |2 * u * (dsgn * val192 wB - Real.exp (-(t^2 / 2)) * d)| ≤
                0.8 * (2e-37) := by
            rw [abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
            exact mul_le_mul (by linarith only [hu35]) hwB_err (abs_nonneg _) (by norm_num)
        have h2 : |u^2 * (val192 wC - Real.exp (-(t^2 / 2)))| ≤ 0.4^2 * 1e-57 := by
            rw [abs_mul, abs_of_nonneg (sq_nonneg _)]
            exact mul_le_mul husq hwC_err (abs_nonneg _) (by norm_num)
        have htri := (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add hwA_err h1)) h2)
        linarith only [htri, he_nn]
    have hA_le : |Ahat| ≤ 14000 := by
        unfold Ahat
        have h1 : |val192 wA| ≤ 13500 := by rw [abs_of_nonneg (by unfold val192; positivity)]; exact hwA_le
        have h2 : |2 * (dsgn * val192 wB) * u| ≤ 2 * 116 * 0.4 := by
            rw [abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
            exact mul_le_mul (mul_le_mul_of_nonneg_left hwB_le (by norm_num)) hu35 (abs_nonneg _) (by norm_num)
        have h3 : |val192 wC * u^2| ≤ 2 * 0.4^2 := by
            rw [abs_mul, abs_of_nonneg (by unfold val192; positivity), abs_of_nonneg (sq_nonneg _)]
            exact mul_le_mul hwC_le husq (sq_nonneg _) (by norm_num)
        have htri := (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add h1 h2)) h3)
        linarith only [htri]
    have hB_err : |Bhat - Bex| ≤ 5e-37 := by
        have hsp : Bhat - Bex = 2 * (dsgn * val192 wB - Real.exp (-(t^2 / 2)) * d) +
            2 * u * (val192 wC - Real.exp (-(t^2 / 2))) := by unfold Bhat Bex; ring
        rw [hsp]
        have h1 : |2 * (dsgn * val192 wB - Real.exp (-(t^2 / 2)) * d)| ≤
                2 * (2e-37) := by
            rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
            exact mul_le_mul_of_nonneg_left hwB_err (by norm_num)
        have h2 : |2 * u * (val192 wC - Real.exp (-(t^2 / 2)))| ≤ 0.8 * 1e-57 := by
            rw [abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
            exact mul_le_mul (by linarith only [hu35]) hwC_err (abs_nonneg _) (by norm_num)
        have htri := (abs_add_le _ _).trans (add_le_add h1 h2); linarith only [htri, he_nn]
    have hB_le : |Bhat| ≤ 250 := by
        unfold Bhat
        have h1 : |2 * (dsgn * val192 wB)| ≤ 2 * 116 := by
            rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]; linarith only [hwB_le]
        have h2 : |2 * val192 wC * u| ≤ 2 * 2 * 0.4 := by
            rw [abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2),
                abs_of_nonneg (by unfold val192; positivity)]
            exact mul_le_mul (by linarith only [hwC_le]) hu35 (abs_nonneg _) (by norm_num)
        have htri := (abs_add_le _ _).trans (add_le_add h1 h2); linarith only [htri]
    have hsp0 : siteQpoly i z u = ∑ m : Fin 75,
            Ahat * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
                (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val := by
        unfold siteQpoly; rw [hw_eq]; refine Finset.sum_congr rfl fun m _ => ?_
        unfold Ahat val192 modeScale dsgn
        simp only [div_eq_mul_inv, mul_inv, pow_two]; ring
    have hqt0 : Real.exp (-(t^2 / 2)) * taylorSum 75 (t * u) * (d + u)^2 = ∑ m : Fin 75,
            Aex * (t ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val := by
        unfold taylorSum Aex
        rw [Fin.sum_univ_eq_sum_range (fun m => Real.exp (-(t^2 / 2)) * (d + u)^2 * (t ^ m / (Nat.factorial m : ℝ)) * u ^ m),
            Finset.mul_sum, Finset.sum_mul]
        refine Finset.sum_congr rfl fun m _ => by rw [mul_pow]; ring
    have hsp1 : siteQpoly1 i z u = (∑ m : Fin 75,
            Bhat * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
                (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val) +
            (∑ m : Fin 75,
            Ahat * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
                (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * u ^ (m.val - 1))) := by
        unfold siteQpoly1; rw [hw_eq, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun m _ => ?_
        unfold Ahat Bhat val192 modeScale dsgn
        simp only [div_eq_mul_inv, mul_inv, pow_two]; ring
    have hqt1 : Real.exp (-(t^2 / 2)) * (t * taylorSum 74 (t * u) * (d + u)^2 + taylorSum 75 (t * u) * (2 * (d + u))) =
            (∑ m : Fin 75, Bex * (t ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val) +
            (∑ m : Fin 75, Aex * (t ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * u ^ (m.val - 1))) := by
        have h1 : (∑ m : Fin 75, Bex * (t ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val) =
                Bex * taylorSum 75 (t * u) := by
            unfold taylorSum
            rw [Fin.sum_univ_eq_sum_range (fun m => Bex * (t ^ m / (Nat.factorial m : ℝ)) * u ^ m), Finset.mul_sum]
            refine Finset.sum_congr rfl fun m _ => by rw [mul_pow]; ring
        have h2 : (∑ m : Fin 75, Aex * (t ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * u ^ (m.val - 1))) =
                Aex * (t * taylorSum 74 (t * u)) := by
            rw [← sum_deriv1_eq t u, Finset.mul_sum]
            refine Finset.sum_congr rfl fun m _ => by ring
        rw [h1, h2]; unfold Aex Bex; ring
    have hsp2 : siteQpoly2 i z u = (∑ m : Fin 75,
            (2 * val192 wC) * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
                (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val) +
            (∑ m : Fin 75,
            (2 * Bhat) * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
                (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * u ^ (m.val - 1))) +
            (∑ m : Fin 75,
            Ahat * ((if tNeg then (-1 : ℝ) ^ m.val else 1) * val192 (pow192 uu m.val) *
                (16 : ℝ) ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * u ^ (m.val - 2))) := by
        unfold siteQpoly2; rw [hw_eq, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun m _ => ?_
        unfold Ahat Bhat val192 modeScale dsgn
        simp only [div_eq_mul_inv, mul_inv, pow_two]; ring
    have hqt2 : Real.exp (-(t^2 / 2)) * (t^2 * taylorSum 73 (t * u) * (d + u)^2 +
            4 * t * taylorSum 74 (t * u) * (d + u) + 2 * taylorSum 75 (t * u)) =
            (∑ m : Fin 75, (2 * Real.exp (-(t^2 / 2))) * (t ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val) +
            (∑ m : Fin 75, (2 * Bex) * (t ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * u ^ (m.val - 1))) +
            (∑ m : Fin 75, Aex * (t ^ m.val / (Nat.factorial m.val : ℝ)) *
                ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * u ^ (m.val - 2))) := by
        have h1 : (∑ m : Fin 75, (2 * Real.exp (-(t^2 / 2))) * (t ^ m.val / (Nat.factorial m.val : ℝ)) * u ^ m.val) =
                2 * Real.exp (-(t^2 / 2)) * taylorSum 75 (t * u) := by
            unfold taylorSum
            rw [Fin.sum_univ_eq_sum_range (fun m => 2 * Real.exp (-(t^2 / 2)) * (t ^ m / (Nat.factorial m : ℝ)) * u ^ m), Finset.mul_sum]
            refine Finset.sum_congr rfl fun m _ => by rw [mul_pow]; ring
        have h2 : (∑ m : Fin 75, (2 * Bex) * (t ^ m.val / (Nat.factorial m.val : ℝ)) * ((m.val : ℝ) * u ^ (m.val - 1))) =
                2 * Bex * (t * taylorSum 74 (t * u)) := by
            rw [← sum_deriv1_eq t u, Finset.mul_sum]
            refine Finset.sum_congr rfl fun m _ => by ring
        have h3 : (∑ m : Fin 75, Aex * (t ^ m.val / (Nat.factorial m.val : ℝ)) *
                ((m.val : ℝ) * ((m.val - 1 : ℕ) : ℝ) * u ^ (m.val - 2))) =
                Aex * (t^2 * taylorSum 73 (t * u)) := by
            rw [← sum_deriv2_eq t u, Finset.mul_sum]
            refine Finset.sum_congr rfl fun m _ => by ring
        rw [h1, h2, h3]; unfold Aex Bex; ring
    have hfin := active_site_disc_finish t u rad Ahat Aex Bhat Bex (val192 wC) tNeg uu
        hle hu hrad hrad35 ht_sgn hpow_err hA_le hA_err' hB_le hB_err
        (div_nonneg (Nat.cast_nonneg _) hsc_pos.le) hwC_le hwC_err
    refine ⟨?_, ?_, ?_⟩
    · rw [abs_sub_comm, hsp0, hqt0]; exact hfin.1
    · rw [abs_sub_comm, hsp1, hqt1]; exact hfin.2.1
    · rw [abs_sub_comm, hsp2, hqt2]; exact hfin.2.2

private theorem sheetR_assemble (ok : Checked) (i : Fin 8) (u : ℝ) (hu : |u| ≤ 0.4)
        (B0 B1 B2 : ℝ)
        (hsum_Q0 : |∑ z ∈ siteSet.filter (fun z => |siteZ z - large.coeff i (0 : Fin 26)| ≤ 15),
            (Real.exp (-((siteZ z - large.coeff i (0 : Fin 26))^2 / 2)) *
             Real.exp ((siteZ z - large.coeff i (0 : Fin 26)) * u) *
             ((large.coeff i (0 : Fin 26) - gZ z) + u)^2 - siteQpoly i z u)| ≤ B0)
        (hsum_Q1 : |∑ z ∈ siteSet.filter (fun z => |siteZ z - large.coeff i (0 : Fin 26)| ≤ 15),
            (Real.exp (-((siteZ z - large.coeff i (0 : Fin 26))^2 / 2)) *
             ((siteZ z - large.coeff i (0 : Fin 26)) * Real.exp ((siteZ z - large.coeff i (0 : Fin 26)) * u) *
              ((large.coeff i (0 : Fin 26) - gZ z) + u)^2 +
              Real.exp ((siteZ z - large.coeff i (0 : Fin 26)) * u) * (2 * ((large.coeff i (0 : Fin 26) - gZ z) + u))) -
             siteQpoly1 i z u)| ≤ B1)
        (hsum_Q2 : |∑ z ∈ siteSet.filter (fun z => |siteZ z - large.coeff i (0 : Fin 26)| ≤ 15),
            (Real.exp (-((siteZ z - large.coeff i (0 : Fin 26))^2 / 2)) *
             ((siteZ z - large.coeff i (0 : Fin 26))^2 * Real.exp ((siteZ z - large.coeff i (0 : Fin 26)) * u) *
              ((large.coeff i (0 : Fin 26) - gZ z) + u)^2 +
              4 * (siteZ z - large.coeff i (0 : Fin 26)) * Real.exp ((siteZ z - large.coeff i (0 : Fin 26)) * u) *
              ((large.coeff i (0 : Fin 26) - gZ z) + u) +
              2 * Real.exp ((siteZ z - large.coeff i (0 : Fin 26)) * u)) -
             siteQpoly2 i z u)| ≤ B2) :
        |Rfun (large.coeff i (0 : Fin 26) + u) - Rpoly i u| ≤ (0.4 / 608) * B0 + 1e-36 ∧
        |Rfun1 (large.coeff i (0 : Fin 26) + u) - Rpoly1 i u| ≤ (0.4 / 608) * (B1 + |u| * B0) + 1e-34 ∧
        |Rfun2 (large.coeff i (0 : Fin 26) + u) - Rpoly2 i u| ≤ (0.4 / 608) * (B2 + 2 * |u| * B1 + B0) + 1e-32 := by
    set c := large.coeff i (0 : Fin 26)
    let A := siteSet.filter (fun z => |siteZ z - c| ≤ 15)
    let T := siteSet.filter (fun z => ¬ (|siteZ z - c| ≤ 15))
    have hQ := Qpoly_eq_sum_site ok i u
    have heu_le : Real.exp (-(u^2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith)
    have heu_nn : 0 ≤ Real.exp (-(u^2 / 2)) := (Real.exp_pos _).le
    have hpref : phi 0 * Real.exp (-(u^2 / 2)) / 608 ≤ 0.4 / 608 := by
        have := mul_le_mul phi0_le heu_le heu_nn (by norm_num); linarith
    have hpref_nn : 0 ≤ phi 0 * Real.exp (-(u^2 / 2)) / 608 :=
        div_nonneg (mul_nonneg (phi_pos 0).le heu_nn) (by norm_num)
    have hcard_T : (T.card : ℝ) ≤ 87553 := by
        exact_mod_cast (Finset.card_le_card (Finset.filter_subset _ _)).trans_eq siteSet_card
    have hT0 : |∑ z ∈ T, Frozen.square (siteZ z) (gZ z) (c + u)| ≤ 87553 * 1e-40 := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        calc (∑ z ∈ T, _) ≤ ∑ _z ∈ T, (1e-40 : ℝ) := Finset.sum_le_sum fun z hz => by
                have hz' := Finset.mem_filter.mp hz; exact (tail_site_bounds ok i z hz'.1 (not_le.mp hz'.2) u hu).1
          _ = (T.card : ℝ) * 1e-40 := by rw [Finset.sum_const, nsmul_eq_mul]
          _ ≤ 87553 * 1e-40 := mul_le_mul_of_nonneg_right hcard_T (by norm_num)
    have hT1 : |∑ z ∈ T, sq1 (siteZ z) (gZ z) (c + u)| ≤ 87553 * 1e-38 := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        calc (∑ z ∈ T, _) ≤ ∑ _z ∈ T, (1e-38 : ℝ) := Finset.sum_le_sum fun z hz => by
                have hz' := Finset.mem_filter.mp hz; exact (tail_site_bounds ok i z hz'.1 (not_le.mp hz'.2) u hu).2.1
          _ = (T.card : ℝ) * 1e-38 := by rw [Finset.sum_const, nsmul_eq_mul]
          _ ≤ 87553 * 1e-38 := mul_le_mul_of_nonneg_right hcard_T (by norm_num)
    have hT2 : |∑ z ∈ T, sq2 (siteZ z) (gZ z) (c + u)| ≤ 87553 * 1e-36 := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        calc (∑ z ∈ T, _) ≤ ∑ _z ∈ T, (1e-36 : ℝ) := Finset.sum_le_sum fun z hz => by
                have hz' := Finset.mem_filter.mp hz; exact (tail_site_bounds ok i z hz'.1 (not_le.mp hz'.2) u hu).2.2
          _ = (T.card : ℝ) * 1e-36 := by rw [Finset.sum_const, nsmul_eq_mul]
          _ ≤ 87553 * 1e-36 := mul_le_mul_of_nonneg_right hcard_T (by norm_num)
    have hQT0 : (∑ z ∈ siteSet, siteQpoly i z u) = ∑ z ∈ A, siteQpoly i z u := by
        have hs := (Finset.sum_filter_add_sum_filter_not siteSet (fun z => |siteZ z - c| ≤ 15) (fun z => siteQpoly i z u)).symm
        have hz : (∑ z ∈ T, siteQpoly i z u) = 0 := Finset.sum_eq_zero fun z hz =>
            (inactive_siteQpoly_zero i z (not_le.mp (Finset.mem_filter.mp hz).2) u).1
        rw [hs, show (∑ z ∈ siteSet.filter (fun z => ¬|siteZ z - c| ≤ 15), siteQpoly i z u) = 0 from hz, add_zero]
    have hQT1 : (∑ z ∈ siteSet, siteQpoly1 i z u) = ∑ z ∈ A, siteQpoly1 i z u := by
        have hs := (Finset.sum_filter_add_sum_filter_not siteSet (fun z => |siteZ z - c| ≤ 15) (fun z => siteQpoly1 i z u)).symm
        have hz : (∑ z ∈ T, siteQpoly1 i z u) = 0 := Finset.sum_eq_zero fun z hz =>
            (inactive_siteQpoly_zero i z (not_le.mp (Finset.mem_filter.mp hz).2) u).2.1
        rw [hs, show (∑ z ∈ siteSet.filter (fun z => ¬|siteZ z - c| ≤ 15), siteQpoly1 i z u) = 0 from hz, add_zero]
    have hQT2 : (∑ z ∈ siteSet, siteQpoly2 i z u) = ∑ z ∈ A, siteQpoly2 i z u := by
        have hs := (Finset.sum_filter_add_sum_filter_not siteSet (fun z => |siteZ z - c| ≤ 15) (fun z => siteQpoly2 i z u)).symm
        have hz : (∑ z ∈ T, siteQpoly2 i z u) = 0 := Finset.sum_eq_zero fun z hz =>
            (inactive_siteQpoly_zero i z (not_le.mp (Finset.mem_filter.mp hz).2) u).2.2
        rw [hs, show (∑ z ∈ siteSet.filter (fun z => ¬|siteZ z - c| ≤ 15), siteQpoly2 i z u) = 0 from hz, add_zero]
    set S0 := ∑ z ∈ A, (Real.exp (-((siteZ z - c)^2 / 2)) * Real.exp ((siteZ z - c) * u) *
        ((c - gZ z) + u)^2 - siteQpoly i z u)
    set S1 := ∑ z ∈ A, (Real.exp (-((siteZ z - c)^2 / 2)) *
        ((siteZ z - c) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2 +
         Real.exp ((siteZ z - c) * u) * (2 * ((c - gZ z) + u))) - siteQpoly1 i z u)
    set S2 := ∑ z ∈ A, (Real.exp (-((siteZ z - c)^2 / 2)) *
        ((siteZ z - c)^2 * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2 +
         4 * (siteZ z - c) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u) +
         2 * Real.exp ((siteZ z - c) * u)) - siteQpoly2 i z u)
    refine ⟨?_, ?_, ?_⟩
    · rw [Rfun_eq_sumZ, Rpoly, hQ.1, hQT0,
          ← Finset.sum_filter_add_sum_filter_not siteSet (fun z => |siteZ z - c| ≤ 15)]
      have hA : (∑ z ∈ A, Frozen.square (siteZ z) (gZ z) (c + u)) =
              phi 0 * Real.exp (-(u^2 / 2)) * ∑ z ∈ A, (Real.exp (-((siteZ z - c)^2 / 2)) *
                  Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2) := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun z _ => (active_site_factor _ _ c u).1
      have hsp : (1 / 608 : ℝ) * ((∑ z ∈ A, Frozen.square (siteZ z) (gZ z) (c + u)) +
              (∑ z ∈ T, Frozen.square (siteZ z) (gZ z) (c + u))) -
              Real.exp (-(u^2 / 2)) * ((phi 0 / 608) * ∑ z ∈ A, siteQpoly i z u) =
              (phi 0 * Real.exp (-(u^2 / 2)) / 608) * S0 +
              (1 / 608 : ℝ) * (∑ z ∈ T, Frozen.square (siteZ z) (gZ z) (c + u)) := by
          unfold S0; rw [hA, Finset.sum_sub_distrib]; ring
      rw [hsp]
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul, abs_mul, abs_of_nonneg hpref_nn, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 608)]
      have h1 := mul_le_mul hpref hsum_Q0 (abs_nonneg _) (by norm_num)
      have h2 := mul_le_mul_of_nonneg_left hT0 (by norm_num : (0 : ℝ) ≤ 1 / 608)
      linarith only [h1, h2]
    · rw [Rfun1, Rpoly1, hQ.1, hQ.2.1, hQT0, hQT1,
          ← Finset.sum_filter_add_sum_filter_not siteSet (fun z => |siteZ z - c| ≤ 15)]
      have hA : (∑ z ∈ A, sq1 (siteZ z) (gZ z) (c + u)) =
              phi 0 * Real.exp (-(u^2 / 2)) * ((∑ z ∈ A, Real.exp (-((siteZ z - c)^2 / 2)) *
                  ((siteZ z - c) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2 +
                   Real.exp ((siteZ z - c) * u) * (2 * ((c - gZ z) + u)))) -
              u * ∑ z ∈ A, Real.exp (-((siteZ z - c)^2 / 2)) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2) := by
          rw [mul_sub, Finset.mul_sum, ← mul_assoc, Finset.mul_sum, ← Finset.sum_sub_distrib]
          refine Finset.sum_congr rfl fun z _ => ?_
          have hf := (active_site_factor (siteZ z) (gZ z) c u).2.1; rw [hf]; ring
      have hsp : (1 / 608 : ℝ) * ((∑ z ∈ A, sq1 (siteZ z) (gZ z) (c + u)) + (∑ z ∈ T, sq1 (siteZ z) (gZ z) (c + u))) -
              Real.exp (-(u^2 / 2)) * ((phi 0 / 608) * (∑ z ∈ A, siteQpoly1 i z u) -
                  u * ((phi 0 / 608) * ∑ z ∈ A, siteQpoly i z u)) =
              (phi 0 * Real.exp (-(u^2 / 2)) / 608) * (S1 - u * S0) +
              (1 / 608 : ℝ) * (∑ z ∈ T, sq1 (siteZ z) (gZ z) (c + u)) := by
          unfold S0 S1; rw [hA, Finset.sum_sub_distrib, Finset.sum_sub_distrib]; ring
      rw [hsp]
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul, abs_mul, abs_of_nonneg hpref_nn, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 608)]
      have hbr : |S1 - u * S0| ≤ B1 + |u| * B0 := by
          refine (abs_sub _ _).trans (add_le_add hsum_Q1 ?_)
          rw [abs_mul]; exact mul_le_mul_of_nonneg_left hsum_Q0 (abs_nonneg _)
      have h1 := mul_le_mul hpref hbr (abs_nonneg _) (by norm_num)
      have h2 := mul_le_mul_of_nonneg_left hT1 (by norm_num : (0 : ℝ) ≤ 1 / 608)
      linarith only [h1, h2]
    · rw [Rfun2, Rpoly2, hQ.1, hQ.2.1, hQ.2.2, hQT0, hQT1, hQT2,
          ← Finset.sum_filter_add_sum_filter_not siteSet (fun z => |siteZ z - c| ≤ 15)]
      have hA : (∑ z ∈ A, sq2 (siteZ z) (gZ z) (c + u)) =
              phi 0 * Real.exp (-(u^2 / 2)) * ((∑ z ∈ A, Real.exp (-((siteZ z - c)^2 / 2)) *
                  ((siteZ z - c)^2 * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2 +
                   4 * (siteZ z - c) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u) +
                   2 * Real.exp ((siteZ z - c) * u))) -
              2 * u * (∑ z ∈ A, Real.exp (-((siteZ z - c)^2 / 2)) *
                  ((siteZ z - c) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2 +
                   Real.exp ((siteZ z - c) * u) * (2 * ((c - gZ z) + u)))) +
              (u^2 - 1) * ∑ z ∈ A, Real.exp (-((siteZ z - c)^2 / 2)) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2) := by
          rw [mul_add, mul_sub, Finset.mul_sum, ← mul_assoc, Finset.mul_sum, ← mul_assoc, Finset.mul_sum,
              Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
          refine Finset.sum_congr rfl fun z _ => ?_
          have hf := (active_site_factor (siteZ z) (gZ z) c u).2.2; rw [hf]; ring
      have hsp : (1 / 608 : ℝ) * ((∑ z ∈ A, sq2 (siteZ z) (gZ z) (c + u)) + (∑ z ∈ T, sq2 (siteZ z) (gZ z) (c + u))) -
              Real.exp (-(u^2 / 2)) * ((phi 0 / 608) * (∑ z ∈ A, siteQpoly2 i z u) -
                  2 * u * ((phi 0 / 608) * ∑ z ∈ A, siteQpoly1 i z u) +
                  (u^2 - 1) * ((phi 0 / 608) * ∑ z ∈ A, siteQpoly i z u)) =
              (phi 0 * Real.exp (-(u^2 / 2)) / 608) * (S2 - 2 * u * S1 + (u^2 - 1) * S0) +
              (1 / 608 : ℝ) * (∑ z ∈ T, sq2 (siteZ z) (gZ z) (c + u)) := by
          unfold S0 S1 S2; rw [hA, Finset.sum_sub_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib]; ring
      rw [hsp]
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul, abs_mul, abs_of_nonneg hpref_nn, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 608)]
      have hu2_1 : |u^2 - 1| ≤ 1 := by
          have : u^2 ≤ 0.4^2 := sq_le_of_abs_le hu
          exact abs_le.mpr ⟨by nlinarith only [sq_nonneg u], by linarith only [this]⟩
      have hbr : |S2 - 2 * u * S1 + (u^2 - 1) * S0| ≤ B2 + 2 * |u| * B1 + B0 := by
          refine (abs_add_le _ _).trans (add_le_add ((abs_sub _ _).trans (add_le_add hsum_Q2 ?_)) ?_)
          · rw [abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
            exact mul_le_mul_of_nonneg_left hsum_Q1 (mul_nonneg (by norm_num) (abs_nonneg u))
          · rw [abs_mul]; exact (mul_le_mul hu2_1 hsum_Q0 (abs_nonneg _) zero_le_one).trans (by rw [one_mul])
      have h1 := mul_le_mul hpref hbr (abs_nonneg _) (by norm_num)
      have h2 := mul_le_mul_of_nonneg_left hT2 (by norm_num : (0 : ℝ) ≤ 1 / 608)
      linarith only [h1, h2]

private theorem sheetR_site_err_40 (ok : Checked) (i : Fin 8) (u : ℝ) (hu : |u| ≤ 0.4)
        (z : ℤ) (hz_mem : z ∈ siteSet) (hle15 : |siteZ z - large.coeff i (0 : Fin 26)| ≤ 15) :
        let c := large.coeff i (0 : Fin 26)
        |Real.exp (-((siteZ z - c)^2 / 2)) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2 - siteQpoly i z u| ≤ 1e-31 ∧
        |Real.exp (-((siteZ z - c)^2 / 2)) * ((siteZ z - c) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2 +
            Real.exp ((siteZ z - c) * u) * (2 * ((c - gZ z) + u))) - siteQpoly1 i z u| ≤ 1e-30 ∧
        |Real.exp (-((siteZ z - c)^2 / 2)) * ((siteZ z - c)^2 * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2 +
            4 * (siteZ z - c) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u) +
            2 * Real.exp ((siteZ z - c) * u)) - siteQpoly2 i z u| ≤ 3e-29 := by
    set c := large.coeff i (0 : Fin 26)
    have hd115 : |c - gZ z| ≤ 115 := by
        have hc := mref_c0_bounds i; have hg := (gZ_bounds ok z hz_mem i).1
        exact (abs_sub _ _).trans (by rw [abs_of_nonneg hc.1]; linarith)
    have htay := active_site_taylor_err (siteZ z - c) (c - gZ z) u 0.4 hu (by norm_num) hd115
    have hdisc := active_site_disc_err ok i z hz_mem hle15 u 0.4 hu (by norm_num) (by norm_num)
    have hE_nn : 0 ≤ Real.exp (-((siteZ z - c)^2 / 2) + |siteZ z - c| * 0.4) := (Real.exp_pos _).le
    have htsq : (siteZ z - c)^2 ≤ 225 := (sq_le_of_abs_le hle15).trans (by norm_num)
    set t := siteZ z - c
    set E := Real.exp (-(t^2 / 2) + |t| * 0.4)

    have hE : E ≤ 1110 := by
        refine (Real.exp_le_exp.mpr ?_).trans exp_64_le
        linarith only [hle15, sq_nonneg t]
    have r73 : (|t| * 0.4)^73 / (Nat.factorial 73 : ℝ) ≤ 1e-47 := by
        calc
            _ ≤ (15 * 0.4 : ℝ)^73 / (Nat.factorial 73 : ℝ) := by gcongr
            _ ≤ 1e-47 := by norm_num [Nat.factorial]
    have r74 : (|t| * 0.4)^74 / (Nat.factorial 74 : ℝ) ≤ 1e-47 := by
        calc
            _ ≤ (15 * 0.4 : ℝ)^74 / (Nat.factorial 74 : ℝ) := by gcongr
            _ ≤ 1e-47 := by norm_num [Nat.factorial]
    have r75 : (|t| * 0.4)^75 / (Nat.factorial 75 : ℝ) ≤ 1e-47 := by
        calc
            _ ≤ (15 * 0.4 : ℝ)^75 / (Nat.factorial 75 : ℝ) := by gcongr
            _ ≤ 1e-47 := by norm_num [Nat.factorial]

    refine ⟨?_, ?_, ?_⟩
    · refine (abs_sub_le _ _ _).trans ((add_le_add htay.1 hdisc.1).trans ?_)
      calc
        _ ≤ (1110 : ℝ) * (115 + 0.4)^2 * 1e-47 + 6e-32 := by gcongr
        _ ≤ 1e-31 := by norm_num
    · refine (abs_sub_le _ _ _).trans ((add_le_add htay.2.1 hdisc.2.1).trans ?_)
      calc
        _ ≤ (1110 : ℝ) * (15 * (115 + 0.4)^2 * 1e-47 + 2 * (115 + 0.4) * 1e-47) +
            9e-31 := by gcongr
        _ ≤ 1e-30 := by norm_num
    · refine (abs_sub_le _ _ _).trans ((add_le_add htay.2.2 hdisc.2.2).trans ?_)
      calc
        _ ≤ (1110 : ℝ) * (225 * (115 + 0.4)^2 * 1e-47 +
            4 * 15 * (115 + 0.4) * 1e-47 + 2 * 1e-47) + 2e-29 := by gcongr
        _ ≤ 3e-29 := by norm_num

theorem sheetR_final_spec_40 (ok : Checked) (i : Fin 8) (u : ℝ) (hu : |u| ≤ 0.4) :
        |Rfun (large.coeff i (0 : Fin 26) + u) - Rpoly i u| ≤ 2e-30 ∧
        |Rfun1 (large.coeff i (0 : Fin 26) + u) - Rpoly1 i u| ≤ 2e-29 ∧
        |Rfun2 (large.coeff i (0 : Fin 26) + u) - Rpoly2 i u| ≤ 1e-27 := by
    set c := large.coeff i (0 : Fin 26)
    let A := siteSet.filter (fun z => |siteZ z - c| ≤ 15)
    have hcard_A : (A.card : ℝ) ≤ 18241 := by
        have hsub : A ⊆ siteSet.filter (fun z => |siteZ z - c| ≤ (15 : ℕ)) := by
            intro z hz; simp only [A, Finset.mem_filter] at hz ⊢; exact ⟨hz.1, by exact_mod_cast hz.2⟩
        exact_mod_cast (Finset.card_le_card hsub).trans card_siteSet_band
    have hsum_Q0 : |∑ z ∈ A, (Real.exp (-((siteZ z - c)^2 / 2)) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2 - siteQpoly i z u)| ≤ 18241 * 1e-31 := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        calc (∑ z ∈ A, _) ≤ ∑ _z ∈ A, (1e-31 : ℝ) := Finset.sum_le_sum fun z hz => by
                have hz' := Finset.mem_filter.mp hz; exact (sheetR_site_err_40 ok i u hu z hz'.1 hz'.2).1
          _ = (A.card : ℝ) * 1e-31 := by rw [Finset.sum_const, nsmul_eq_mul]
          _ ≤ 18241 * 1e-31 := mul_le_mul_of_nonneg_right hcard_A (by norm_num)
    have hsum_Q1 : |∑ z ∈ A, (Real.exp (-((siteZ z - c)^2 / 2)) * ((siteZ z - c) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2 +
            Real.exp ((siteZ z - c) * u) * (2 * ((c - gZ z) + u))) - siteQpoly1 i z u)| ≤ 18241 * 1e-30 := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        calc (∑ z ∈ A, _) ≤ ∑ _z ∈ A, (1e-30 : ℝ) := Finset.sum_le_sum fun z hz => by
                have hz' := Finset.mem_filter.mp hz; exact (sheetR_site_err_40 ok i u hu z hz'.1 hz'.2).2.1
          _ = (A.card : ℝ) * 1e-30 := by rw [Finset.sum_const, nsmul_eq_mul]
          _ ≤ 18241 * 1e-30 := mul_le_mul_of_nonneg_right hcard_A (by norm_num)
    have hsum_Q2 : |∑ z ∈ A, (Real.exp (-((siteZ z - c)^2 / 2)) * ((siteZ z - c)^2 * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u)^2 +
            4 * (siteZ z - c) * Real.exp ((siteZ z - c) * u) * ((c - gZ z) + u) +
            2 * Real.exp ((siteZ z - c) * u)) - siteQpoly2 i z u)| ≤ 18241 * 3e-29 := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        calc (∑ z ∈ A, _) ≤ ∑ _z ∈ A, (3e-29 : ℝ) := Finset.sum_le_sum fun z hz => by
                have hz' := Finset.mem_filter.mp hz; exact (sheetR_site_err_40 ok i u hu z hz'.1 hz'.2).2.2
          _ = (A.card : ℝ) * 3e-29 := by rw [Finset.sum_const, nsmul_eq_mul]
          _ ≤ 18241 * 3e-29 := mul_le_mul_of_nonneg_right hcard_A (by norm_num)
    have hass := sheetR_assemble ok i u hu (18241 * 1e-31) (18241 * 1e-30) (18241 * 3e-29)
        hsum_Q0 hsum_Q1 hsum_Q2
    exact ⟨by linarith only [hass.1], by linarith only [hass.2.1, hu], by linarith only [hass.2.2, hu]⟩


end
end Witsenhausen.Anchor.Discharge.ValueSecondSheetR
