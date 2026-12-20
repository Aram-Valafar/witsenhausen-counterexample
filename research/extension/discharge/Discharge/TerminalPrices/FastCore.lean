import Discharge.TerminalPrices.CellCore

/-! Single-pass strict-`List` fast checkers for `LocationCells.prices`:
  1. `checkCloseRowFast` (8 bins on `[43/8, 6]` in one `O(205)` `List` pass — 300× faster)
  2. `checkCellFast` / `checkCellRangeFast` (single-pass `List` zip + reverse `(a, s)` two-pointer
     `nomLoopL` — ~80× faster, zero `Array.ofFn` call-by-name re-evaluation). -/

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.NormalScaled
open Witsenhausen.Anchor.TerminalGrid
open Witsenhausen.Anchor.Cal

/-! ### Part 1: Single-Pass 8-Bin `checkCloseRowFast` -/

def buildCloseBins8 (lnMLo : ℕ) : ℕ → List (ℕ × ℕ) → List (ℕ × ℕ)
  | 0, acc => acc
  | b + 1, acc =>
    let dLo := Nat.div (Nat.mul (Nat.add 688 (Nat.mul 10 b)) S) 128
    let dHi := Nat.div (Nat.mul (Nat.add 688 (Nat.mul 10 (Nat.add b 1))) S) 128
    let c362Up := 288169083842
    let thUp := Nat.sub (ndivUp dHi 2) (nsdivDn (Nat.sub lnMLo c362Up) dHi)
    let qDn := qLowerSmall14 thUp
    let dw := Nat.sub dLo 6368371348079
    let shortDn := nmulDn (nmulDn dw dw) qDn
    buildCloseBins8 lnMLo b ((shortDn, dLo) :: acc)

def checkBinsAt (v sj : ℕ) : List (ℕ × ℕ) → Bool
  | [] => true
  | (sh, dLo) :: rest =>
    if Nat.ble v (Nat.add sh (nmulDn sj dLo)) then checkBinsAt v sj rest else false

def checkCloseList (bins : List (ℕ × ℕ)) : List ℕ → ℕ → Bool
  | [], _ => true
  | v :: vs, sj =>
    if checkBinsAt v sj bins then checkCloseList bins vs (Nat.add sj 34359738368) else false

def checkCloseRowFast (knotDn lnMLo : ℕ) (rowUpL : List ℕ) : Bool :=
  let l8 := ndivUp lnMLo 8
  let okExp := Nat.blt 0 (expNegDn l8) && Nat.ble (pow8Up (expPosUp l8)) knotDn &&
    Nat.ble 288169083842 lnMLo
  let bins := buildCloseBins8 lnMLo 8 []
  okExp && checkCloseList bins rowUpL 0

private theorem slope_step_eq (j : ℕ) : Nat.mul j 34359738368 = slopeNat j := by
  unfold slopeNat
  have hS : S = 512 * 34359738368 := by decide
  change j * 34359738368 = (j * S) / 512
  rw [hS, ← Nat.mul_assoc, Nat.mul_comm j 512, Nat.mul_assoc,
      Nat.mul_div_cancel_left _ (by decide : 0 < 512)]

private theorem quad_step_eq (j : ℕ) : Nat.mul (Nat.mul j j) 419430400 = quadNat j := by
  unfold quadNat
  have hS : S = 1048576 * 16777216 := by decide
  change (j * j) * 419430400 = (25 * (j * j) * S) / 1048576
  rw [hS, show 25 * (j * j) * (1048576 * 16777216) = 1048576 * ((j * j) * 419430400) by ring,
      Nat.mul_div_cancel_left _ (by decide : 0 < 1048576)]

private theorem checkBinsAt_sound {v sj : ℕ} {bins : List (ℕ × ℕ)}
    (h : checkBinsAt v sj bins = true) :
    ∀ p ∈ bins, v ≤ Nat.add p.1 (nmulDn sj p.2) := by
  induction bins with
  | nil => intro _ hp; cases hp
  | cons p ps ih =>
    intro q hq
    simp only [checkBinsAt] at h; split_ifs at h with hc
    rcases List.mem_cons.mp hq with rfl | hmem
    · exact Nat.ble_eq.mp hc
    · exact ih h q hmem

private theorem checkCloseList_sound {bins : List (ℕ × ℕ)} :
    ∀ (xs : List ℕ) (j0 : ℕ),
      checkCloseList bins xs (Nat.mul j0 34359738368) = true →
      ∀ (k : ℕ) (hk : k < xs.length) (p : ℕ × ℕ), p ∈ bins →
        xs[k] ≤ Nat.add p.1 (nmulDn (slopeNat (j0 + k)) p.2) := by
  intro xs; induction xs with
  | nil => intro _ _ k hk; simp at hk
  | cons v vs ih =>
    intro j0 h k hk p hp
    simp only [checkCloseList] at h; split_ifs at h with hc
    cases k with
    | zero =>
      simp only [List.getElem_cons_zero, Nat.add_zero]
      rw [← slope_step_eq j0]
      exact checkBinsAt_sound hc p hp
    | succ k' =>
      simp only [List.getElem_cons_succ]
      have hstep : Nat.add (Nat.mul j0 34359738368) 34359738368 = Nat.mul (j0 + 1) 34359738368 := by
        change j0 * 34359738368 + 34359738368 = (j0 + 1) * 34359738368; ring
      rw [hstep] at h
      have hrec := ih (j0 + 1) h k' (Nat.lt_of_succ_lt_succ hk) p hp
      rwa [show j0 + 1 + k' = j0 + (k' + 1) by omega] at hrec

private theorem mem_buildCloseBins8 (lnMLo : ℕ) :
    ∀ (n : ℕ) (acc : List (ℕ × ℕ)) (b : ℕ), b < n →
      let dLo := Nat.div (Nat.mul (Nat.add 688 (Nat.mul 10 b)) S) 128
      let dHi := Nat.div (Nat.mul (Nat.add 688 (Nat.mul 10 (Nat.add b 1))) S) 128
      let thUp := Nat.sub (ndivUp dHi 2) (nsdivDn (Nat.sub lnMLo 288169083842) dHi)
      let dw := Nat.sub dLo 6368371348079
      let shortDn := nmulDn (nmulDn dw dw) (qLowerSmall14 thUp)
      (shortDn, dLo) ∈ buildCloseBins8 lnMLo n acc := by
  intro n; induction n with
  | zero => intro _ b hb; omega
  | succ n ih =>
    intro acc b hb
    unfold buildCloseBins8
    rcases Nat.lt_succ_iff_lt_or_eq.mp hb with hlt | rfl
    · exact ih _ b hlt
    · have hmem : ∀ (m : ℕ) (xs : List (ℕ × ℕ)) (x : ℕ × ℕ), x ∈ xs → x ∈ buildCloseBins8 lnMLo m xs := by
        intro m; induction m with
        | zero => intro xs x hx; exact hx
        | succ m ihm => intro xs x hx; exact ihm _ x (List.mem_cons_of_mem _ hx)
      exact hmem _ _ _ List.mem_cons_self

theorem checkCloseRowFast_sound {M : ℝ} {v : Prices} {knotDn lnMLo : ℕ} {rowUpL : List ℕ}
    (hM : (knotDn : ℝ) / S ≤ M)
    (hlen : rowUpL.length = 205)
    (hv : ∀ (j : Fin 205) (hj : j.val < rowUpL.length), v j ≤ (rowUpL[j.val] : ℝ) / S)
    (hchk : checkCloseRowFast knotDn lnMLo rowUpL = true) :
    ∀ d ∈ Icc (43 / 8 : ℝ) 6, ∀ j : Fin 205, v j ≤ Binary.short 0.362 M d + TerminalGrid.slope j * d := by
  unfold checkCloseRowFast at hchk; dsimp only at hchk
  have h1 := Bool.and_eq_true _ _ |>.mp hchk
  have hExp := h1.1; simp only [Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq] at hExp
  have hposM : 0 < M := by
    have hpos8 : 0 < (pow8Up (expPosUp (ndivUp lnMLo 8)) : ℝ) / S :=
      lt_of_lt_of_le (Real.exp_pos _) (by
        have he := (Real.exp_le_exp.mpr (le_ndivUp lnMLo (by decide : 0 < 8))).trans (le_expPosUp _ hExp.1.1)
        have hpow : Real.exp ((lnMLo : ℝ) / S) = Real.exp (((lnMLo : ℝ) / S) / 8) ^ 8 := by
          rw [← Real.exp_nat_mul]; congr 1; ring
        rw [hpow]; exact le_pow8Up (Real.exp_pos _).le he)
    exact hpos8.trans_le ((div_le_div_of_nonneg_right (by exact_mod_cast hExp.1.2) S_pos.le).trans hM)
  have hlnM_le : (lnMLo : ℝ) / S ≤ Real.log M := by
    rw [Real.le_log_iff_exp_le hposM]
    have he := (Real.exp_le_exp.mpr (le_ndivUp lnMLo (by decide : 0 < 8))).trans (le_expPosUp _ hExp.1.1)
    have hpow : Real.exp ((lnMLo : ℝ) / S) = Real.exp (((lnMLo : ℝ) / S) / 8) ^ 8 := by
      rw [← Real.exp_nat_mul]; congr 1; ring
    rw [hpow]
    exact ((le_pow8Up (Real.exp_pos _).le he).trans
      (div_le_div_of_nonneg_right (by exact_mod_cast hExp.1.2) S_pos.le)).trans hM
  intro d hd j
  have hb_ex : ∃ b : ℕ, b < 8 ∧ (688 + 10 * (b : ℝ)) / 128 ≤ d ∧ d ≤ (688 + 10 * ((b + 1 : ℕ) : ℝ)) / 128 := by
    rcases eq_or_lt_of_le hd.2 with rfl | hlt
    · exact ⟨7, by decide, by norm_num, by norm_num⟩
    · set t := (d - 43 / 8) * (128 / 10)
      have ht0 : 0 ≤ t := by unfold t; linarith [hd.1]
      have ht8 : t < 8 := by unfold t; linarith
      refine ⟨⌊t⌋₊, (Nat.floor_lt ht0).mpr ht8, ?_, ?_⟩
      · have hfl := Nat.floor_le ht0; have ht_eq : t = (d - 43 / 8) * (128 / 10) := rfl; linarith
      · have hfl := Nat.lt_floor_add_one t; have ht_eq : t = (d - 43 / 8) * (128 / 10) := rfl; push_cast; linarith
  obtain ⟨b, hb_lt, hd_lo, hd_hi⟩ := hb_ex
  set dLo := Nat.div (Nat.mul (Nat.add 688 (Nat.mul 10 b)) S) 128
  set dHi := Nat.div (Nat.mul (Nat.add 688 (Nat.mul 10 (Nat.add b 1))) S) 128
  set thUp := Nat.sub (ndivUp dHi 2) (nsdivDn (Nat.sub lnMLo 288169083842) dHi)
  set dw := Nat.sub dLo 6368371348079
  set shortDn := nmulDn (nmulDn dw dw) (qLowerSmall14 thUp)
  have hS128 : ∀ m : ℕ, ((Nat.div (Nat.mul m S) 128 : ℕ) : ℝ) / S = (m : ℝ) / 128 := by
    intro m
    have hdiv : Nat.div (Nat.mul m S) 128 * 128 = Nat.mul m S := by
      have : S = 128 * 137438953472 := by decide
      change (m * S) / 128 * 128 = m * S
      rw [this, ← Nat.mul_assoc, Nat.mul_comm m 128, Nat.mul_assoc,
          Nat.mul_div_cancel_left _ (by decide : 0 < 128)]; ring
    have hcast : ((Nat.div (Nat.mul m S) 128 : ℕ) : ℝ) * 128 = (m : ℝ) * S := by exact_mod_cast hdiv
    have hS : (S : ℝ) ≠ 0 := S_pos.ne'
    field_simp; linarith
  have hdLo_le : (dLo : ℝ) / S ≤ d := by
    unfold dLo; rw [hS128]; simp only [Nat.add_eq, Nat.mul_eq, Nat.cast_add, Nat.cast_mul]; push_cast; exact hd_lo
  have hdHi_ge : d ≤ (dHi : ℝ) / S := by
    unfold dHi; rw [hS128]; simp only [Nat.add_eq, Nat.mul_eq, Nat.cast_add, Nat.cast_mul]
    exact hd_hi.trans_eq (by push_cast; ring)
  have hdHi_pos : 0 < dHi := by
    have : (0 : ℝ) < (dHi : ℝ) / S := lt_of_lt_of_le (by linarith [hd.1]) hdHi_ge
    exact_mod_cast (div_pos_iff_of_pos_right S_pos).mp this
  have hc362 : (0.362 : ℝ) ^ 2 / 8 ≤ (288169083842 : ℝ) / S := by unfold S; norm_num
  have hth_le : Binary.threshold 0.362 M d ≤ (thUp : ℝ) / S := by
    unfold Binary.threshold thUp
    have hhalf : d / 2 ≤ (ndivUp dHi 2 : ℝ) / S :=
      (div_le_div_of_nonneg_right hdHi_ge (by norm_num)).trans (le_ndivUp dHi (by decide : 0 < 2))
    have hnum : ((Nat.sub lnMLo 288169083842 : ℕ) : ℝ) / S ≤ Real.log M - 0.362 ^ 2 / 8 := by
      change ((lnMLo - 288169083842 : ℕ) : ℝ) / S ≤ _; rw [Nat.cast_sub hExp.2, sub_div]; linarith
    have hfrac : (nsdivDn (Nat.sub lnMLo 288169083842) dHi : ℝ) / S ≤ (Real.log M - 0.362 ^ 2 / 8) / d :=
      (nsdivDn_le _ hdHi_pos).trans (div_le_div₀ ((div_nonneg (Nat.cast_nonneg _) S_pos.le).trans hnum)
        hnum (by linarith [hd.1]) hdHi_ge)
    by_cases hsub : nsdivDn (Nat.sub lnMLo 288169083842) dHi ≤ ndivUp dHi 2
    · change _ ≤ ((ndivUp dHi 2 - nsdivDn (Nat.sub lnMLo 288169083842) dHi : ℕ) : ℝ) / S
      rw [Nat.cast_sub hsub, sub_div, sub_div]; rw [sub_div] at hfrac; linarith only [hhalf, hfrac]
    · change _ ≤ ((ndivUp dHi 2 - nsdivDn (Nat.sub lnMLo 288169083842) dHi : ℕ) : ℝ) / S
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hsub), Nat.cast_zero, zero_div]
      have hgt : (ndivUp dHi 2 : ℝ) / S < (nsdivDn (Nat.sub lnMLo 288169083842) dHi : ℝ) / S :=
        div_lt_div_of_pos_right (by exact_mod_cast lt_of_not_ge hsub) S_pos
      linarith
  have hqDn : (qLowerSmall14 thUp : ℝ) / S ≤ noise.real (Ioi (Binary.threshold 0.362 M d)) := by
    rw [noise_Ioi]
    exact (qLowerSmall14_le _).trans (by rw [← noise_Ioi, ← noise_Ioi]; exact measureReal_mono (Ioi_subset_Ioi hth_le))
  have hdw : (dw : ℝ) / S ≤ d - 0.362 := by
    have h362 : (0.362 : ℝ) ≤ (6368371348079 : ℝ) / S := by unfold S; norm_num
    unfold dw; by_cases hs : 6368371348079 ≤ dLo
    · change ((dLo - 6368371348079 : ℕ) : ℝ) / S ≤ _; rw [Nat.cast_sub hs, sub_div]; linarith
    · change ((dLo - 6368371348079 : ℕ) : ℝ) / S ≤ _
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hs), Nat.cast_zero, zero_div]; linarith [hd.1]
  have hsh : (shortDn : ℝ) / S ≤ Binary.short 0.362 M d := by
    unfold Binary.short shortDn
    have hsq : (nmulDn dw dw : ℝ) / S ≤ (d - 0.362) ^ 2 := by
      rw [sq]; exact (nmulDn_le dw dw).trans
        (mul_le_mul hdw hdw (div_nonneg (Nat.cast_nonneg _) S_pos.le) (by linarith [hd.1]))
    exact (nmulDn_le _ _).trans (mul_le_mul hsq hqDn (div_nonneg (Nat.cast_nonneg _) S_pos.le) (sq_nonneg _))
  have hmem := mem_buildCloseBins8 lnMLo 8 [] b hb_lt
  have hj_lt : j.val < rowUpL.length := by omega
  have hj_le := checkCloseList_sound rowUpL 0 h1.2 j.val hj_lt (shortDn, dLo) hmem
  simp only [Nat.zero_add] at hj_le
  have hterm : (nmulDn (slopeNat j.val) dLo : ℝ) / S ≤ TerminalGrid.slope j * d := by
    rw [← slopeNat_eq j]
    exact (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_left hdLo_le (div_nonneg (Nat.cast_nonneg _) S_pos.le))
  have hadd : (rowUpL[j.val]'hj_lt : ℝ) / S ≤
      (shortDn : ℝ) / S + (nmulDn (slopeNat j.val) dLo : ℝ) / S := by
    have h := div_le_div_of_nonneg_right (Nat.cast_le.mpr hj_le) S_pos.le
    rwa [Nat.add_eq, Nat.cast_add, add_div] at h
  exact (hv j hj_lt).trans (hadd.trans (add_le_add hsh hterm))

/-! ### Part 2: Single-Pass Strict-`List` `checkCellFast` & Soundness -/

def zipInterpDn : List ℕ → List ℕ → ℕ → ℕ → List ℕ
  | a0 :: r0, a1 :: r1, tDn, tUp =>
    let v := if Nat.ble a0 a1 then Nat.add a0 (nmulDn tDn (Nat.sub a1 a0))
             else Nat.sub a0 (nmulUp tUp (Nat.sub a0 a1))
    v :: zipInterpDn r0 r1 tDn tUp
  | _, _, _, _ => []

def zipInterpUp : List ℕ → List ℕ → ℕ → ℕ → List ℕ
  | a0 :: r0, a1 :: r1, tDn, tUp =>
    let v := if Nat.ble a0 a1 then Nat.add a0 (nmulUp tUp (Nat.sub a1 a0))
             else Nat.sub a0 (nmulDn tDn (Nat.sub a0 a1))
    v :: zipInterpUp r0 r1 tDn tUp
  | _, _, _, _ => []

theorem zipInterpDn_length : ∀ (xs ys : List ℕ) (tDn tUp : ℕ),
    (zipInterpDn xs ys tDn tUp).length = min xs.length ys.length := by
  intro xs; induction xs with
  | nil => intro ys _ _; simp [zipInterpDn]
  | cons a r ih =>
    intro ys tDn tUp; cases ys with
    | nil => simp [zipInterpDn]
    | cons b s => simp [zipInterpDn, ih, Nat.succ_min_succ]

theorem zipInterpUp_length : ∀ (xs ys : List ℕ) (tDn tUp : ℕ),
    (zipInterpUp xs ys tDn tUp).length = min xs.length ys.length := by
  intro xs; induction xs with
  | nil => intro ys _ _; simp [zipInterpUp]
  | cons a r ih =>
    intro ys tDn tUp; cases ys with
    | nil => simp [zipInterpUp]
    | cons b s => simp [zipInterpUp, ih, Nat.succ_min_succ]

theorem zipInterpDn_getElem (xs ys : List ℕ) (tDn tUp : ℕ) {j : ℕ}
    (hjx : j < xs.length) (hjy : j < ys.length) :
    let a0 := xs[j]; let a1 := ys[j]
    (zipInterpDn xs ys tDn tUp)[j]'(by rw [zipInterpDn_length]; omega) =
      if Nat.ble a0 a1 then Nat.add a0 (nmulDn tDn (Nat.sub a1 a0))
      else Nat.sub a0 (nmulUp tUp (Nat.sub a0 a1)) := by
  induction xs generalizing ys j with
  | nil => simp at hjx
  | cons a r ih =>
    cases ys with
    | nil => simp at hjy
    | cons b s =>
      cases j with
      | zero => simp [zipInterpDn]
      | succ j' =>
        simp only [zipInterpDn, List.getElem_cons_succ]
        exact ih s (Nat.lt_of_succ_lt_succ hjx) (Nat.lt_of_succ_lt_succ hjy)

theorem zipInterpUp_getElem (xs ys : List ℕ) (tDn tUp : ℕ) {j : ℕ}
    (hjx : j < xs.length) (hjy : j < ys.length) :
    let a0 := xs[j]; let a1 := ys[j]
    (zipInterpUp xs ys tDn tUp)[j]'(by rw [zipInterpUp_length]; omega) =
      if Nat.ble a0 a1 then Nat.add a0 (nmulUp tUp (Nat.sub a1 a0))
      else Nat.sub a0 (nmulDn tDn (Nat.sub a0 a1)) := by
  induction xs generalizing ys j with
  | nil => simp at hjx
  | cons a r ih =>
    cases ys with
    | nil => simp at hjy
    | cons b s =>
      cases j with
      | zero => simp [zipInterpUp]
      | succ j' =>
        simp only [zipInterpUp, List.getElem_cons_succ]
        exact ih s (Nat.lt_of_succ_lt_succ hjx) (Nat.lt_of_succ_lt_succ hjy)

theorem interpScalarDn_le {v0 v1 t : ℝ} {a0 a1 tDn tUp : ℕ}
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (htDn : (tDn : ℝ) / S ≤ t) (htUp : t ≤ (tUp : ℝ) / S)
    (h0 : (a0 : ℝ) / S ≤ v0) (h1 : (a1 : ℝ) / S ≤ v1) :
    ((if Nat.ble a0 a1 then Nat.add a0 (nmulDn tDn (Nat.sub a1 a0))
      else Nat.sub a0 (nmulUp tUp (Nat.sub a0 a1)) : ℕ) : ℝ) / S ≤ (1 - t) * v0 + t * v1 := by
  have hconv : (1 - t) * ((a0 : ℝ) / S) + t * ((a1 : ℝ) / S) ≤ (1 - t) * v0 + t * v1 :=
    add_le_add (mul_le_mul_of_nonneg_left h0 (sub_nonneg.mpr ht1)) (mul_le_mul_of_nonneg_left h1 ht0)
  refine le_trans ?_ hconv
  split_ifs with hle
  · have hle' : a0 ≤ a1 := Nat.ble_eq.mp hle
    rw [Nat.add_eq, Nat.cast_add, add_div]
    have hdiff : ((Nat.sub a1 a0 : ℕ) : ℝ) / S = (a1 : ℝ) / S - (a0 : ℝ) / S := by
      change ((a1 - a0 : ℕ) : ℝ) / S = _; rw [Nat.cast_sub hle', sub_div]
    have hm := (nmulDn_le tDn (Nat.sub a1 a0)).trans (mul_le_mul_of_nonneg_right htDn (div_nonneg (Nat.cast_nonneg _) S_pos.le))
    rw [hdiff] at hm; linarith only [hm]
  · have hgt : a1 ≤ a0 := by by_contra hc; exact hle (Nat.ble_eq.mpr (le_of_not_ge hc))
    have hdiff : ((Nat.sub a0 a1 : ℕ) : ℝ) / S = (a0 : ℝ) / S - (a1 : ℝ) / S := by
      change ((a0 - a1 : ℕ) : ℝ) / S = _; rw [Nat.cast_sub hgt, sub_div]
    have hm := (mul_le_mul_of_nonneg_right htUp (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp tUp (Nat.sub a0 a1))
    rw [hdiff] at hm
    by_cases hns : nmulUp tUp (Nat.sub a0 a1) ≤ a0
    · change ((a0 - nmulUp tUp (Nat.sub a0 a1) : ℕ) : ℝ) / S ≤ _
      rw [Nat.cast_sub hns, sub_div]; linarith only [hm]
    · change ((a0 - nmulUp tUp (Nat.sub a0 a1) : ℕ) : ℝ) / S ≤ _
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hns), Nat.cast_zero, zero_div]
      exact add_nonneg (mul_nonneg (sub_nonneg.mpr ht1) (div_nonneg (Nat.cast_nonneg _) S_pos.le))
        (mul_nonneg ht0 (div_nonneg (Nat.cast_nonneg _) S_pos.le))

theorem interpScalarUp_ge {v0 v1 t : ℝ} {a0 a1 tDn tUp : ℕ}
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (htDn : (tDn : ℝ) / S ≤ t) (htUp : t ≤ (tUp : ℝ) / S)
    (h0 : v0 ≤ (a0 : ℝ) / S) (h1 : v1 ≤ (a1 : ℝ) / S) :
    (1 - t) * v0 + t * v1 ≤
      ((if Nat.ble a0 a1 then Nat.add a0 (nmulUp tUp (Nat.sub a1 a0))
        else Nat.sub a0 (nmulDn tDn (Nat.sub a0 a1)) : ℕ) : ℝ) / S := by
  have hconv : (1 - t) * v0 + t * v1 ≤ (1 - t) * ((a0 : ℝ) / S) + t * ((a1 : ℝ) / S) :=
    add_le_add (mul_le_mul_of_nonneg_left h0 (sub_nonneg.mpr ht1)) (mul_le_mul_of_nonneg_left h1 ht0)
  refine hconv.trans ?_
  split_ifs with hle
  · have hle' : a0 ≤ a1 := Nat.ble_eq.mp hle
    rw [Nat.add_eq, Nat.cast_add, add_div]
    have hdiff : ((Nat.sub a1 a0 : ℕ) : ℝ) / S = (a1 : ℝ) / S - (a0 : ℝ) / S := by
      change ((a1 - a0 : ℕ) : ℝ) / S = _; rw [Nat.cast_sub hle', sub_div]
    have hm := (mul_le_mul_of_nonneg_right htUp (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp tUp (Nat.sub a1 a0))
    rw [hdiff] at hm; linarith only [hm]
  · have hgt : a1 ≤ a0 := by by_contra hc; exact hle (Nat.ble_eq.mpr (le_of_not_ge hc))
    have hdiff : ((Nat.sub a0 a1 : ℕ) : ℝ) / S = (a0 : ℝ) / S - (a1 : ℝ) / S := by
      change ((a0 - a1 : ℕ) : ℝ) / S = _; rw [Nat.cast_sub hgt, sub_div]
    have hm := (nmulDn_le tDn (Nat.sub a0 a1)).trans (mul_le_mul_of_nonneg_right htDn (div_nonneg (Nat.cast_nonneg _) S_pos.le))
    rw [hdiff] at hm
    have hns : nmulDn tDn (Nat.sub a0 a1) ≤ a0 := by
      have h1' : (nmulDn tDn (Nat.sub a0 a1) : ℝ) / S ≤ (a0 : ℝ) / S := by
        have ha1 : (0 : ℝ) ≤ (a1 : ℝ) / S := div_nonneg (Nat.cast_nonneg _) S_pos.le
        have ha0 : (a1 : ℝ) / S ≤ (a0 : ℝ) / S := div_le_div_of_nonneg_right (Nat.cast_le.mpr hgt) S_pos.le
        nlinarith only [hm, ht0, ht1, ha1, ha0]
      exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp h1'
    change _ ≤ ((a0 - nmulDn tDn (Nat.sub a0 a1) : ℕ) : ℝ) / S
    rw [Nat.cast_sub hns, sub_div]; linarith only [hm]

def scanMaxDiff : List ℕ → List ℕ → ℕ → ℕ
  | u :: us, l :: ls, best => scanMaxDiff us ls (Nat.max best (Nat.sub u l))
  | _, _, best => best

private theorem le_scanMaxDiff_acc : ∀ (us ls : List ℕ) (best : ℕ), best ≤ scanMaxDiff us ls best := by
  intro us; induction us with
  | nil => intro _ best; exact le_rfl
  | cons u us ih =>
    intro ls best; cases ls with
    | nil => exact le_rfl
    | cons l ls => exact (Nat.le_max_left best _).trans (ih ls _)

private theorem le_scanMaxDiff : ∀ (us ls : List ℕ) (best j : ℕ) (hju : j < us.length) (hjl : j < ls.length),
    Nat.sub us[j] ls[j] ≤ scanMaxDiff us ls best := by
  intro us; induction us with
  | nil => intro _ _ j hju; simp at hju
  | cons u us ih =>
    intro ls best j hju hjl; cases ls with
    | nil => simp at hjl
    | cons l ls =>
      cases j with
      | zero =>
        simp only [List.getElem_cons_zero, scanMaxDiff]
        exact (Nat.le_max_right best _).trans (le_scanMaxDiff_acc us ls _)
      | succ j' =>
        simp only [List.getElem_cons_succ, scanMaxDiff]
        exact ih ls _ j' (Nat.lt_of_succ_lt_succ hju) (Nat.lt_of_succ_lt_succ hjl)

def scanTop (dxTop : ℕ) : List ℕ → ℕ → ℕ → ℕ → Bool
  | [], _, _, _ => true
  | u :: us, sj, qj, dqj =>
    if Nat.ble (Nat.sub u (Nat.add (nmulDn sj dxTop) qj)) cTopRhsDn
    then scanTop dxTop us (Nat.add sj 34359738368) (Nat.add qj dqj) (Nat.add dqj 838860800)
    else false

private theorem scanTop_sound (dxTop : ℕ) :
    ∀ (us : List ℕ) (j0 : ℕ),
      scanTop dxTop us (Nat.mul j0 34359738368) (Nat.mul (Nat.mul j0 j0) 419430400)
        (Nat.mul (2 * j0 + 1) 419430400) = true →
      ∀ (k : ℕ) (hk : k < us.length),
        Nat.sub us[k] (Nat.add (nmulDn (slopeNat (j0 + k)) dxTop) (quadNat (j0 + k))) ≤ cTopRhsDn := by
  intro us; induction us with
  | nil => intro _ _ k hk; simp at hk
  | cons u us ih =>
    intro j0 h k hk
    simp only [scanTop] at h; split_ifs at h with hc
    cases k with
    | zero =>
      simp only [List.getElem_cons_zero, Nat.add_zero]
      rw [← slope_step_eq j0, ← quad_step_eq j0]; exact Nat.ble_eq.mp hc
    | succ k' =>
      simp only [List.getElem_cons_succ]
      have hs : Nat.add (Nat.mul j0 34359738368) 34359738368 = Nat.mul (j0 + 1) 34359738368 := by
        change j0 * 34359738368 + 34359738368 = (j0 + 1) * 34359738368; ring
      have hq : Nat.add (Nat.mul (Nat.mul j0 j0) 419430400) (Nat.mul (2 * j0 + 1) 419430400) =
          Nat.mul (Nat.mul (j0 + 1) (j0 + 1)) 419430400 := by
        change (j0 * j0) * 419430400 + (2 * j0 + 1) * 419430400 = ((j0 + 1) * (j0 + 1)) * 419430400; ring
      have hdq : Nat.add (Nat.mul (2 * j0 + 1) 419430400) 838860800 =
          Nat.mul (2 * (j0 + 1) + 1) 419430400 := by
        change (2 * j0 + 1) * 419430400 + 838860800 = (2 * (j0 + 1) + 1) * 419430400; ring
      rw [hs, hq, hdq] at h
      have hrec := ih (j0 + 1) h k' (Nat.lt_of_succ_lt_succ hk)
      rwa [show j0 + 1 + k' = j0 + (k' + 1) by omega] at hrec

def scanRefDn (dx1Dn dS0 dF0 : ℕ) (exactG : Bool) :
    List ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → List (ℕ × ℕ) → (ℕ × ℕ × List (ℕ × ℕ))
  | [], _, _, _, p1, nom0, rev => (p1, nom0, rev)
  | v :: vs, sj, qj, dqj, p1, nom0, rev =>
    let p1' := Nat.max p1 (Nat.sub v (Nat.add (nmulUp sj dx1Dn) qj))
    let aj := Nat.sub (Nat.add v (nmulDn sj cMeanDn)) qj
    let nom0' := if exactG then nom0 else Nat.max nom0 (Nat.sub (nmulDn aj dS0) (nmulUp sj dF0))
    scanRefDn dx1Dn dS0 dF0 exactG vs (Nat.add sj 34359738368) (Nat.add qj dqj)
      (Nat.add dqj 838860800) p1' nom0' ((aj, sj) :: rev)

private theorem pair_bin_le {C : Cell} {a b : ℝ} {dS dF aVal : ℕ} {j : Fin 205}
    (ha : (aVal : ℝ) / S ≤ C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4)
    (hab : a ≤ b)
    (hdS : (dS : ℝ) / S ≤ Real.exp 20 * (survival a - survival b))
    (hdF : Real.exp 20 * (25 * (sourcePDF a - sourcePDF b)) ≤ (dF : ℝ) / S)
    (hC0 : 0 ≤ C.ref 0) :
    ((Nat.sub (nmulDn aVal dS) (nmulUp (slopeNat j.val) dF) : ℕ) : ℝ) / S ≤
      Real.exp 20 * ∫ x in Ioc a b, C.price x ∂source := by
  have he20p : (0 : ℝ) < Real.exp 20 := Real.exp_pos 20
  have hint_nn : 0 ≤ ∫ x in Ioc a b, C.price x ∂source := by
    refine setIntegral_nonneg measurableSet_Ioc fun x _ => ?_
    have h0 : C.line 0 x ≤ C.price x := Finset.le_sup' (fun k => C.line k x) (Finset.mem_univ 0)
    have hl0 : C.line 0 x = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
    linarith only [h0, hl0, hC0]
  by_cases hsub : nmulUp (slopeNat j.val) dF ≤ nmulDn aVal dS
  · change ((nmulDn aVal dS - nmulUp (slopeNat j.val) dF : ℕ) : ℝ) / S ≤ _
    rw [Nat.cast_sub hsub, sub_div]
    have h1 : (nmulDn aVal dS : ℝ) / S ≤
        (C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4) *
          (Real.exp 20 * (survival a - survival b)) :=
      (nmulDn_le aVal dS).trans (mul_le_mul ha hdS (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        ((div_nonneg (Nat.cast_nonneg _) S_pos.le).trans ha))
    have h2 : TerminalGrid.slope j * (Real.exp 20 * (25 * (sourcePDF a - sourcePDF b))) ≤
        (nmulUp (slopeNat j.val) dF : ℝ) / S := by
      rw [← slopeNat_eq j]
      exact (mul_le_mul_of_nonneg_left hdF (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    have hnom := mul_le_mul_of_nonneg_left (nominal_bin_le C j hab) he20p.le
    have hring : Real.exp 20 * ((C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4) *
        (survival a - survival b) - TerminalGrid.slope j * (25 * (sourcePDF a - sourcePDF b))) =
        (C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4) *
          (Real.exp 20 * (survival a - survival b)) -
        TerminalGrid.slope j * (Real.exp 20 * (25 * (sourcePDF a - sourcePDF b))) := by ring
    rw [hring] at hnom; linarith only [h1, h2, hnom]
  · change ((nmulDn aVal dS - nmulUp (slopeNat j.val) dF : ℕ) : ℝ) / S ≤ _
    rw [Nat.sub_eq_zero_of_le (le_of_not_ge hsub), Nat.cast_zero, zero_div]
    exact mul_nonneg he20p.le hint_nn

private theorem scanRefDn_sound {C : Cell} {y1 z0 : ℝ} {dx1Dn dS0 dF0 : ℕ} {exactG : Bool}
    (hdx1 : y1 - mean ≤ (dx1Dn : ℝ) / S)
    (hyz : y1 ≤ z0)
    (hdS0 : exactG = false → (dS0 : ℝ) / S ≤ Real.exp 20 * (survival y1 - survival z0))
    (hdF0 : exactG = false → Real.exp 20 * (25 * (sourcePDF y1 - sourcePDF z0)) ≤ (dF0 : ℝ) / S)
    (hC0 : 0 ≤ C.ref 0) :
    ∀ (vs : List ℕ) (j0 p1 nom0 : ℕ) (rev : List (ℕ × ℕ)) (hlen : j0 + vs.length ≤ 205),
      (∀ (k : ℕ) (hk : k < vs.length), (vs[k] : ℝ) / S ≤ C.ref ⟨j0 + k, by omega⟩) →
      (p1 : ℝ) / S ≤ C.price y1 →
      (nom0 : ℝ) / S ≤ Real.exp 20 * ∫ x in Ioc y1 z0, C.price x ∂source →
      (∀ p ∈ rev, ∃ j : Fin 205, p.2 = slopeNat j.val ∧
        (p.1 : ℝ) / S ≤ C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4) →
      let res := scanRefDn dx1Dn dS0 dF0 exactG vs (Nat.mul j0 34359738368)
        (Nat.mul (Nat.mul j0 j0) 419430400) (Nat.mul (2 * j0 + 1) 419430400) p1 nom0 rev
      (res.1 : ℝ) / S ≤ C.price y1 ∧
      (res.2.1 : ℝ) / S ≤ Real.exp 20 * ∫ x in Ioc y1 z0, C.price x ∂source ∧
      (∀ p ∈ res.2.2, ∃ j : Fin 205, p.2 = slopeNat j.val ∧
        (p.1 : ℝ) / S ≤ C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4) := by
  intro vs; induction vs with
  | nil =>
    intro j0 p1 nom0 rev _ _ hp1 hnom0 hrev
    exact ⟨hp1, hnom0, hrev⟩
  | cons v vs ih =>
    intro j0 p1 nom0 rev hlen hvs hp1 hnom0 hrev
    unfold scanRefDn
    have hj_lt : j0 < 205 := by simp at hlen; omega
    set j : Fin 205 := ⟨j0, hj_lt⟩
    have hvj : (v : ℝ) / S ≤ C.ref j := by
      have h0 := hvs 0 (by simp); simp only [List.getElem_cons_zero, Nat.add_zero] at h0; exact h0
    have hsj_eq : Nat.mul j0 34359738368 = slopeNat j.val := slope_step_eq j0
    have hqj_eq : Nat.mul (Nat.mul j0 j0) 419430400 = quadNat j.val := quad_step_eq j0
    have hp1' : (Nat.max p1 (Nat.sub v (Nat.add (nmulUp (Nat.mul j0 34359738368) dx1Dn)
        (Nat.mul (Nat.mul j0 j0) 419430400))) : ℝ) / S ≤ C.price y1 := by
      rw [hsj_eq, hqj_eq]
      have hcand : ((Nat.sub v (Nat.add (nmulUp (slopeNat j.val) dx1Dn) (quadNat j.val)) : ℕ) : ℝ) / S ≤ C.price y1 := by
        have h0 : C.line 0 y1 ≤ C.price y1 := Finset.le_sup' (fun k => C.line k y1) (Finset.mem_univ 0)
        have h0eq : C.line 0 y1 = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
        by_cases hle : Nat.add (nmulUp (slopeNat j.val) dx1Dn) (quadNat j.val) ≤ v
        · change ((v - Nat.add (nmulUp (slopeNat j.val) dx1Dn) (quadNat j.val) : ℕ) : ℝ) / S ≤ _
          rw [Nat.cast_sub hle, Nat.add_eq, Nat.cast_add, sub_div, add_div]
          have hl : C.line j y1 ≤ C.price y1 := Finset.le_sup' (fun k => C.line k y1) (Finset.mem_univ j)
          unfold Cell.line at hl
          have ht1 : TerminalGrid.slope j * (y1 - mean) ≤ (nmulUp (slopeNat j.val) dx1Dn : ℝ) / S := by
            rw [← slopeNat_eq j]
            by_cases hy : 0 ≤ y1 - mean
            · exact (mul_le_mul_of_nonneg_left hdx1 (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
            · exact (mul_nonpos_of_nonneg_of_nonpos (div_nonneg (Nat.cast_nonneg _) S_pos.le) (le_of_not_ge hy)).trans
                (div_nonneg (Nat.cast_nonneg _) S_pos.le)
          have ht2 := quadNat_eq j
          linarith only [hl, hvj, ht1, ht2]
        · change ((v - Nat.add (nmulUp (slopeNat j.val) dx1Dn) (quadNat j.val) : ℕ) : ℝ) / S ≤ _
          rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]; linarith only [h0, h0eq, hC0]
      change ((max p1 _ : ℕ) : ℝ) / S ≤ _
      rw [Nat.max_def]; split_ifs <;> assumption
    set aj := Nat.sub (Nat.add v (nmulDn (Nat.mul j0 34359738368) cMeanDn)) (Nat.mul (Nat.mul j0 j0) 419430400)
    have haj : (aj : ℝ) / S ≤ C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4 := by
      unfold aj; rw [hsj_eq, hqj_eq]
      have hcm : (cMeanDn : ℝ) / S ≤ mean := by unfold cMeanDn mean S; norm_num
      have hsm : (nmulDn (slopeNat j.val) cMeanDn : ℝ) / S ≤ TerminalGrid.slope j * mean := by
        rw [← slopeNat_eq j]
        exact (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_left hcm (div_nonneg (Nat.cast_nonneg _) S_pos.le))
      have hq := quadNat_eq j
      by_cases hsub : quadNat j.val ≤ Nat.add v (nmulDn (slopeNat j.val) cMeanDn)
      · change ((Nat.add v (nmulDn (slopeNat j.val) cMeanDn) - quadNat j.val : ℕ) : ℝ) / S ≤ _
        rw [Nat.cast_sub hsub, Nat.add_eq, Nat.cast_add, sub_div, add_div]; linarith only [hvj, hsm, hq]
      · change ((Nat.add v (nmulDn (slopeNat j.val) cMeanDn) - quadNat j.val : ℕ) : ℝ) / S ≤ _
        rw [Nat.sub_eq_zero_of_le (le_of_not_ge hsub), Nat.cast_zero, zero_div]
        have hsl := slope_range j
        have hpos_m : 0 ≤ TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4 := by
          unfold mean; nlinarith only [hsl.1, hsl.2]
        have hcr_nn : 0 ≤ C.ref j := (div_nonneg (Nat.cast_nonneg _) S_pos.le).trans hvj
        linarith only [hpos_m, hcr_nn]
    have hnom0' : ((if exactG = true then nom0 else Nat.max nom0 (Nat.sub (nmulDn aj dS0)
        (nmulUp (Nat.mul j0 34359738368) dF0)) : ℕ) : ℝ) / S ≤
        Real.exp 20 * ∫ x in Ioc y1 z0, C.price x ∂source := by
      split_ifs with hex
      · exact hnom0
      · have hexF : exactG = false := Bool.eq_false_iff.mpr hex
        rw [hsj_eq]
        have hbin := pair_bin_le haj hyz (hdS0 hexF) (hdF0 hexF) hC0
        change ((max nom0 _ : ℕ) : ℝ) / S ≤ _
        rw [Nat.max_def]; split_ifs <;> assumption
    have hrev' : ∀ p ∈ (aj, Nat.mul j0 34359738368) :: rev, ∃ j' : Fin 205, p.2 = slopeNat j'.val ∧
        (p.1 : ℝ) / S ≤ C.ref j' + TerminalGrid.slope j' * mean - 25 * TerminalGrid.slope j' ^ 2 / 4 := by
      intro p hp
      rcases List.mem_cons.mp hp with rfl | hmem
      · exact ⟨j, hsj_eq, haj⟩
      · exact hrev p hmem
    have hs : Nat.add (Nat.mul j0 34359738368) 34359738368 = Nat.mul (j0 + 1) 34359738368 := by
      change j0 * 34359738368 + 34359738368 = (j0 + 1) * 34359738368; ring
    have hq : Nat.add (Nat.mul (Nat.mul j0 j0) 419430400) (Nat.mul (2 * j0 + 1) 419430400) =
        Nat.mul (Nat.mul (j0 + 1) (j0 + 1)) 419430400 := by
      change (j0 * j0) * 419430400 + (2 * j0 + 1) * 419430400 = ((j0 + 1) * (j0 + 1)) * 419430400; ring
    have hdq : Nat.add (Nat.mul (2 * j0 + 1) 419430400) 838860800 =
        Nat.mul (2 * (j0 + 1) + 1) 419430400 := by
      change (2 * j0 + 1) * 419430400 + 838860800 = (2 * (j0 + 1) + 1) * 419430400; ring
    rw [hs, hq, hdq]
    have hvs' : ∀ (k : ℕ) (hk : k < vs.length), (vs[k] : ℝ) / S ≤ C.ref ⟨j0 + 1 + k, by simp at hlen; omega⟩ := by
      intro k hk
      have h1 := hvs (k + 1) (by simp [hk])
      simp only [List.getElem_cons_succ] at h1
      convert h1 using 2; ext; dsimp only; omega
    exact ih (j0 + 1) _ _ _ (by simp at hlen; omega) hvs' hp1' hnom0' hrev'

def scanDownL (dS dF : ℕ) : List (ℕ × ℕ) → ℕ → (List (ℕ × ℕ) × ℕ)
  | [], best => ([], best)
  | [x], best => ([x], best)
  | x :: y :: rest, best =>
    let cand := Nat.sub (nmulDn y.1 dS) (nmulUp y.2 dF)
    if Nat.ble best cand then scanDownL dS dF (y :: rest) cand
    else (x :: y :: rest, best)

private theorem scanDownL_sound {C : Cell} {a b : ℝ} {dS dF : ℕ}
    (hab : a ≤ b)
    (hdS : (dS : ℝ) / S ≤ Real.exp 20 * (survival a - survival b))
    (hdF : Real.exp 20 * (25 * (sourcePDF a - sourcePDF b)) ≤ (dF : ℝ) / S)
    (hC0 : 0 ≤ C.ref 0) :
    ∀ (xs : List (ℕ × ℕ)) (best : ℕ),
      (∀ p ∈ xs, ∃ j : Fin 205, p.2 = slopeNat j.val ∧
        (p.1 : ℝ) / S ≤ C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4) →
      (best : ℝ) / S ≤ Real.exp 20 * ∫ x in Ioc a b, C.price x ∂source →
      (∀ p ∈ (scanDownL dS dF xs best).1, ∃ j : Fin 205, p.2 = slopeNat j.val ∧
        (p.1 : ℝ) / S ≤ C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4) ∧
      ((scanDownL dS dF xs best).2 : ℝ) / S ≤ Real.exp 20 * ∫ x in Ioc a b, C.price x ∂source := by
  intro xs; induction xs with
  | nil => intro best hxs hbest; exact ⟨hxs, hbest⟩
  | cons x xs ih =>
    intro best hxs hbest
    cases xs with
    | nil => exact ⟨hxs, hbest⟩
    | cons y rest =>
      simp only [scanDownL]; split_ifs with hc
      · have htail : ∀ p ∈ y :: rest, ∃ j : Fin 205, p.2 = slopeNat j.val ∧
            (p.1 : ℝ) / S ≤ C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4 :=
          fun p hp => hxs p (List.mem_cons_of_mem _ hp)
        obtain ⟨jy, hys, hya⟩ := htail y List.mem_cons_self
        have hcand : ((Nat.sub (nmulDn y.1 dS) (nmulUp y.2 dF) : ℕ) : ℝ) / S ≤
            Real.exp 20 * ∫ x in Ioc a b, C.price x ∂source := by
          rw [hys]; exact pair_bin_le hya hab hdS hdF hC0
        exact ih _ htail hcand
      · exact ⟨hxs, hbest⟩

def nomLoopL : List GridPt → List (ℕ × ℕ) → ℕ → ℕ
  | p0 :: p1 :: gRest, (a, s) :: aRest, acc =>
    let dS := Nat.sub p0.sDn p1.sUp
    let dF := Nat.mul 25 (Nat.sub p0.fUp p1.fDn)
    let initV := Nat.sub (nmulDn a dS) (nmulUp s dF)
    match scanDownL dS dF ((a, s) :: aRest) initV with
    | ([], v) => Nat.add acc v
    | ([_], v) => Nat.add acc v
    | (aNext, v) => nomLoopL (p1 :: gRest) aNext (Nat.add acc v)
  | _, _, acc => acc

/-- List-based grid validity for `gAll : List GridPt` of length `527`. -/
def GridListValid (gAll : List GridPt) : Prop :=
  gAll.length = 527 ∧
  ∀ (k : ℕ) (hk : k < gAll.length),
    let z : ℝ := ((1906 + k : ℕ) : ℝ) / 64
    let pt := gAll[k]
    (pt.sDn : ℝ) / S ≤ Real.exp 20 * survival z ∧
    Real.exp 20 * survival z ≤ (pt.sUp : ℝ) / S ∧
    (pt.fDn : ℝ) / S ≤ Real.exp 20 * sourcePDF z ∧
    Real.exp 20 * sourcePDF z ≤ (pt.fUp : ℝ) / S

private theorem nomLoopL_le {C : Cell} (hC0 : 0 ≤ C.ref 0) :
    ∀ (gs : List GridPt) (k : ℕ) (as : List (ℕ × ℕ)) (acc : ℕ),
      (∀ (m : ℕ) (hm : m < gs.length),
        let z : ℝ := ((1906 + (k + m) : ℕ) : ℝ) / 64
        let pt := gs[m]
        (pt.sDn : ℝ) / S ≤ Real.exp 20 * survival z ∧
        Real.exp 20 * survival z ≤ (pt.sUp : ℝ) / S ∧
        (pt.fDn : ℝ) / S ≤ Real.exp 20 * sourcePDF z ∧
        Real.exp 20 * sourcePDF z ≤ (pt.fUp : ℝ) / S) →
      (∀ p ∈ as, ∃ j : Fin 205, p.2 = slopeNat j.val ∧
        (p.1 : ℝ) / S ≤ C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4) →
      ((nomLoopL gs as acc : ℝ) - (acc : ℝ)) / S ≤
        Real.exp 20 * ∫ x in Ioi (((1906 + k : ℕ) : ℝ) / 64), C.price x ∂source := by
  intro gs; induction gs with
  | nil =>
    intro k as acc _ _
    simp only [nomLoopL, sub_self, zero_div]
    refine mul_nonneg (Real.exp_pos 20).le (setIntegral_nonneg measurableSet_Ioi fun x _ => ?_)
    have h0 : C.line 0 x ≤ C.price x := Finset.le_sup' (fun j => C.line j x) (Finset.mem_univ 0)
    have hl0 : C.line 0 x = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
    linarith only [h0, hl0, hC0]
  | cons p0 rest ih =>
    intro k as acc hgs has
    cases rest with
    | nil =>
      simp only [nomLoopL, sub_self, zero_div]
      refine mul_nonneg (Real.exp_pos 20).le (setIntegral_nonneg measurableSet_Ioi fun x _ => ?_)
      have h0 : C.line 0 x ≤ C.price x := Finset.le_sup' (fun j => C.line j x) (Finset.mem_univ 0)
      have hl0 : C.line 0 x = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
      linarith only [h0, hl0, hC0]
    | cons p1 gRest =>
      cases as with
      | nil =>
        simp only [nomLoopL, sub_self, zero_div]
        refine mul_nonneg (Real.exp_pos 20).le (setIntegral_nonneg measurableSet_Ioi fun x _ => ?_)
        have h0 : C.line 0 x ≤ C.price x := Finset.le_sup' (fun j => C.line j x) (Finset.mem_univ 0)
        have hl0 : C.line 0 x = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
        linarith only [h0, hl0, hC0]
      | cons a0 aRest =>
        set z0 : ℝ := ((1906 + k : ℕ) : ℝ) / 64
        set z1 : ℝ := ((1906 + (k + 1) : ℕ) : ℝ) / 64
        have hz_le : z0 ≤ z1 := by unfold z0 z1; push_cast; linarith
        have hp0 := hgs 0 (by simp); simp only [Nat.add_zero, List.getElem_cons_zero] at hp0
        have hp1 := hgs 1 (by simp); simp only [List.getElem_cons_succ, List.getElem_cons_zero] at hp1
        set dS := Nat.sub p0.sDn p1.sUp
        set dF := Nat.mul 25 (Nat.sub p0.fUp p1.fDn)
        have hdS : (dS : ℝ) / S ≤ Real.exp 20 * (survival z0 - survival z1) := by
          unfold dS; by_cases hle : p1.sUp ≤ p0.sDn
          · change ((p0.sDn - p1.sUp : ℕ) : ℝ) / S ≤ _
            rw [Nat.cast_sub hle, sub_div]; linarith only [hp0.1, hp1.2.1]
          · change ((p0.sDn - p1.sUp : ℕ) : ℝ) / S ≤ _
            rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
            exact mul_nonneg (Real.exp_pos 20).le (sub_nonneg.mpr (survival_mono hz_le))
        have hdF : Real.exp 20 * (25 * (sourcePDF z0 - sourcePDF z1)) ≤ (dF : ℝ) / S := by
          unfold dF
          have hfp : p1.fDn ≤ p0.fUp := by
            have h1 : (p1.fDn : ℝ) / S ≤ (p0.fUp : ℝ) / S :=
              hp1.2.2.1.trans ((mul_le_mul_of_nonneg_left
                (sourcePDF_mono (by unfold z0; positivity) hz_le) (Real.exp_pos 20).le).trans hp0.2.2.2)
            exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp h1
          rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc]
          change _ ≤ 25 * (((p0.fUp - p1.fDn : ℕ) : ℝ) / S)
          rw [Nat.cast_sub hfp, sub_div]; linarith only [hp0.2.2.2, hp1.2.2.1]
        obtain ⟨j0, hj0s, hj0a⟩ := has a0 List.mem_cons_self
        have hinit : ((Nat.sub (nmulDn a0.1 dS) (nmulUp a0.2 dF) : ℕ) : ℝ) / S ≤
            Real.exp 20 * ∫ x in Ioc z0 z1, C.price x ∂source := by
          rw [hj0s]; exact pair_bin_le hj0a hz_le hdS hdF hC0
        have hsd := scanDownL_sound hz_le hdS hdF hC0 (a0 :: aRest) _ has hinit
        have hsplit : ∫ x in Ioi z0, C.price x ∂source =
            (∫ x in Ioc z0 z1, C.price x ∂source) + ∫ x in Ioi z1, C.price x ∂source := by
          have hunion : Ioi z0 = Ioc z0 z1 ∪ Ioi z1 := (Ioc_union_Ioi_eq_Ioi hz_le).symm
          have hdisj : Disjoint (Ioc z0 z1) (Ioi z1) := Set.disjoint_left.mpr fun x h1 h2 => not_lt.mpr h1.2 h2
          have hi := cell_integrableOn_Ioi C z0
          rw [hunion, setIntegral_union hdisj measurableSet_Ioi
            (hi.mono_set (by rw [hunion]; exact subset_union_left))
            (hi.mono_set (by rw [hunion]; exact subset_union_right))]
        have htail_nn : 0 ≤ ∫ x in Ioi z1, C.price x ∂source := by
          refine setIntegral_nonneg measurableSet_Ioi fun x _ => ?_
          have h0 : C.line 0 x ≤ C.price x := Finset.le_sup' (fun j => C.line j x) (Finset.mem_univ 0)
          have hl0 : C.line 0 x = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
          linarith only [h0, hl0, hC0]
        unfold nomLoopL; dsimp only
        generalize hsd_eq : scanDownL dS dF (a0 :: aRest) (Nat.sub (nmulDn a0.1 dS) (nmulUp a0.2 dF)) = pair at hsd ⊢
        rcases pair with ⟨aNext, v⟩
        cases aNext with
        | nil =>
          dsimp only; rw [Nat.add_eq, Nat.cast_add, add_sub_cancel_left, hsplit, mul_add]
          linarith only [hsd.2, mul_nonneg (Real.exp_pos 20).le htail_nn]
        | cons x xs =>
          cases xs with
          | nil =>
            dsimp only; rw [Nat.add_eq, Nat.cast_add, add_sub_cancel_left, hsplit, mul_add]
            linarith only [hsd.2, mul_nonneg (Real.exp_pos 20).le htail_nn]
          | cons y ys =>
            have hgs' : ∀ (m : ℕ) (hm : m < (p1 :: gRest).length),
                let z : ℝ := ((1906 + (k + 1 + m) : ℕ) : ℝ) / 64
                let pt := (p1 :: gRest)[m]
                (pt.sDn : ℝ) / S ≤ Real.exp 20 * survival z ∧
                Real.exp 20 * survival z ≤ (pt.sUp : ℝ) / S ∧
                (pt.fDn : ℝ) / S ≤ Real.exp 20 * sourcePDF z ∧
                Real.exp 20 * sourcePDF z ≤ (pt.fUp : ℝ) / S := by
              intro m hm
              have h1 := hgs (m + 1) (by simp at hm ⊢; omega)
              simp only [List.getElem_cons_succ] at h1
              rwa [show k + (m + 1) = k + 1 + m by omega] at h1
            have hrec := ih (k + 1) (x :: y :: ys) (Nat.add acc v) hgs' hsd.1
            rw [hsplit, mul_add]
            have hadd : ((Nat.add acc v : ℕ) : ℝ) = (acc : ℝ) + (v : ℝ) := by rw [Nat.add_eq, Nat.cast_add]
            rw [hadd] at hrec
            have halg : ((nomLoopL (p1 :: gRest) (x :: y :: ys) (Nat.add acc v) : ℝ) - (acc : ℝ)) / S =
                ((nomLoopL (p1 :: gRest) (x :: y :: ys) (Nat.add acc v) : ℝ) - ((acc : ℝ) + (v : ℝ))) / S +
                (v : ℝ) / S := by ring
            rw [halg]; linarith only [hrec, hsd.2]

/-- List-based table bounds connecting `T : Samples` to row list functions `fDnL, fUpL`. -/
def SampleListBounds (T : Samples) (fDnL fUpL : ℕ → List ℕ) : Prop :=
  ∀ k : Fin 289,
    (fDnL k.val).length = 205 ∧ (fUpL k.val).length = 205 ∧
    ∀ (j : Fin 205) (hd : j.val < (fDnL k.val).length) (hu : j.val < (fUpL k.val).length),
      ((fDnL k.val)[j.val] : ℝ) / S ≤ T k j ∧
      T k j ≤ ((fUpL k.val)[j.val] : ℝ) / S

def checkCellFast (gAll : List GridPt) (fDnL fUpL : ℕ → List ℕ) (i : ℕ) : Bool :=
  let x0 := Nat.mul (Nat.add 60992 i) (Nat.div S 2048)
  let x1 := if i == 5568 then x0 else Nat.add x0 (Nat.div S 2048)
  let okN := termNormOk x0 && (i == 5568 || termNormOk x1)
  let s0Dn := survScaledDn 20 x0; let s0Up := survScaledUp 20 x0
  let s1Dn := if i == 5568 then s0Dn else survScaledDn 20 x1
  let s1Up := if i == 5568 then s0Up else survScaledUp 20 x1
  let f1Dn := if i == 5568 then pdfScaledDn 20 x0 else pdfScaledDn 20 x1
  let f1Up := if i == 5568 then pdfScaledUp 20 x0 else pdfScaledUp 20 x1
  let okS := Nat.blt 0 s0Dn && Nat.blt 0 s0Up && Nat.blt sStopUp sOrigDn
  let rRefDn := Nat.sub (nsdivDn sOrigDn s0Up) S
  let rRefUp := Nat.sub (nsdivUp sOrigUp s0Dn) S
  let rLowDn := Nat.sub (nsdivDn sStopDn s0Up) S
  let rLowUp := Nat.sub (nsdivUp sStopUp s0Dn) S
  let kRef := findKnot rRefDn
  let kLow := findKnot rLowDn
  let okK := Nat.blt kRef 288 && Nat.blt kLow 288 &&
    Nat.ble (knotUp kRef) rRefDn && Nat.ble rRefUp (knotDn (Nat.add kRef 1)) &&
    Nat.ble (knotUp kLow) rLowDn && Nat.ble rLowUp (knotDn (Nat.add kLow 1)) &&
    Nat.blt (knotUp kRef) (knotDn (Nat.add kRef 1)) &&
    Nat.blt (knotUp kLow) (knotDn (Nat.add kLow 1))
  let tRefDn := nsdivDn (Nat.sub rRefDn (knotUp kRef)) (Nat.sub (knotUp (Nat.add kRef 1)) (knotDn kRef))
  let tRefUp := Nat.min S (nsdivUp (Nat.sub rRefUp (knotDn kRef)) (Nat.sub (knotDn (Nat.add kRef 1)) (knotUp kRef)))
  let tLowDn := nsdivDn (Nat.sub rLowDn (knotUp kLow)) (Nat.sub (knotUp (Nat.add kLow 1)) (knotDn kLow))
  let tLowUp := Nat.min S (nsdivUp (Nat.sub rLowUp (knotDn kLow)) (Nat.sub (knotDn (Nat.add kLow 1)) (knotUp kLow)))
  let refDnL := zipInterpDn (fDnL kRef) (fDnL (Nat.add kRef 1)) tRefDn tRefUp
  let refUpL := zipInterpUp (fUpL kRef) (fUpL (Nat.add kRef 1)) tRefDn tRefUp
  let lowDnL := zipInterpDn (fDnL kLow) (fDnL (Nat.add kLow 1)) tLowDn tLowUp
  let maxDiff := scanMaxDiff refUpL lowDnL 0
  let chUp := nsdivUp (nmulUp maxDiff fOrigUp) (Nat.sub sOrigDn sStopUp)
  let okTop := !(i == 5568) || scanTop (Nat.sub x0 cMeanUp) refUpL 0 0 419430400
  let exactG := !(i == 5568) && ((Nat.add i 1) % 32 == 0)
  let k0 := if exactG then Nat.div (Nat.add i 1) 32 else Nat.add (Nat.div i 32) 1
  let gTail := gAll.drop k0
  let pt0 := gTail.headD ⟨0, 0, 0, 0⟩
  match scanRefDn (Nat.sub x1 cMeanDn) (Nat.sub s1Dn pt0.sUp) (Nat.mul 25 (Nat.sub f1Up pt0.fDn))
      exactG refDnL 0 0 419430400 0 0 [] with
  | (p1Dn, nom0, aDnRev) =>
    let nomDn := nomLoopL gTail aDnRev nom0
    okN && okS && okK && okTop &&
      terminalEndpointCheck i x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn

def checkCellRangeFast (gAll : List GridPt) (fDnL fUpL : ℕ → List ℕ) (lo : ℕ) : ℕ → Bool
  | 0 => true
  | n + 1 =>
    if checkCellFast gAll fDnL fUpL (Nat.add lo n) then checkCellRangeFast gAll fDnL fUpL lo n else false

set_option maxHeartbeats 800000 in
theorem checkCellFast_sound {T : Samples} {gAll : List GridPt} {fDnL fUpL : ℕ → List ℕ}
    {i : Fin 5569}
    (hgrid : GridListValid gAll)
    (htab : SampleListBounds T fDnL fUpL)
    (hchk : checkCellFast gAll fDnL fUpL i.val = true) :
    ∃ C : Cell, TerminalGrid.Check T i C := by
  unfold checkCellFast at hchk; dsimp only at hchk
  set x0 := Nat.mul (Nat.add 60992 i.val) (Nat.div S 2048)
  set x1 := if i.val == 5568 then x0 else Nat.add x0 (Nat.div S 2048)
  set s0Dn := survScaledDn 20 x0; set s0Up := survScaledUp 20 x0
  set s1Dn := if i.val == 5568 then s0Dn else survScaledDn 20 x1
  set s1Up := if i.val == 5568 then s0Up else survScaledUp 20 x1
  set f1Dn := if i.val == 5568 then pdfScaledDn 20 x0 else pdfScaledDn 20 x1
  set f1Up := if i.val == 5568 then pdfScaledUp 20 x0 else pdfScaledUp 20 x1
  set rRefDn := Nat.sub (nsdivDn sOrigDn s0Up) S
  set rRefUp := Nat.sub (nsdivUp sOrigUp s0Dn) S
  set rLowDn := Nat.sub (nsdivDn sStopDn s0Up) S
  set rLowUp := Nat.sub (nsdivUp sStopUp s0Dn) S
  generalize hkRef_eq : findKnot rRefDn = kRef at hchk
  generalize hkLow_eq : findKnot rLowDn = kLow at hchk
  set tRefDn := nsdivDn (Nat.sub rRefDn (knotUp kRef)) (Nat.sub (knotUp (Nat.add kRef 1)) (knotDn kRef))
  set tRefUp := Nat.min S (nsdivUp (Nat.sub rRefUp (knotDn kRef)) (Nat.sub (knotDn (Nat.add kRef 1)) (knotUp kRef)))
  set tLowDn := nsdivDn (Nat.sub rLowDn (knotUp kLow)) (Nat.sub (knotUp (Nat.add kLow 1)) (knotDn kLow))
  set tLowUp := Nat.min S (nsdivUp (Nat.sub rLowUp (knotDn kLow)) (Nat.sub (knotDn (Nat.add kLow 1)) (knotUp kLow)))
  set refDnL := zipInterpDn (fDnL kRef) (fDnL (Nat.add kRef 1)) tRefDn tRefUp
  set refUpL := zipInterpUp (fUpL kRef) (fUpL (Nat.add kRef 1)) tRefDn tRefUp
  set lowDnL := zipInterpDn (fDnL kLow) (fDnL (Nat.add kLow 1)) tLowDn tLowUp
  set maxDiff := scanMaxDiff refUpL lowDnL 0
  set chUp := nsdivUp (nmulUp maxDiff fOrigUp) (Nat.sub sOrigDn sStopUp)
  set exactG := !(i.val == 5568) && ((Nat.add i.val 1) % 32 == 0)
  set k0 := if exactG then Nat.div (Nat.add i.val 1) 32 else Nat.add (Nat.div i.val 32) 1
  set gTail := gAll.drop k0
  set pt0 := gTail.headD ⟨0, 0, 0, 0⟩
  generalize hscan_eq : scanRefDn (Nat.sub x1 cMeanDn) (Nat.sub s1Dn pt0.sUp)
      (Nat.mul 25 (Nat.sub f1Up pt0.fDn)) exactG refDnL 0 0 419430400 0 0 [] = scanRes at hchk
  rcases scanRes with ⟨p1Dn, nom0, aDnRev⟩
  dsimp only at hchk
  set nomDn := nomLoopL gTail aDnRev nom0
  have hc1 := Bool.and_eq_true _ _ |>.mp hchk
  have hc2 := Bool.and_eq_true _ _ |>.mp hc1.1
  have hc3 := Bool.and_eq_true _ _ |>.mp hc2.1
  have hc4 := Bool.and_eq_true _ _ |>.mp hc3.1
  have hokN := hc4.1; have hokS := hc4.2; have hokK := hc3.2; have hokTop := hc2.2; have hokEnd := hc1.2
  simp only [Bool.and_eq_true, Bool.or_eq_true, Nat.blt_eq, Nat.ble_eq, beq_iff_eq] at hokN hokS hokK
  have he20p : (0 : ℝ) < Real.exp 20 := Real.exp_pos 20
  have hosh := orig_stop_hx_bounds
  have hS2048 : ((Nat.div S 2048 : ℕ) : ℝ) / S = 1 / 2048 := by
    have hd : Nat.div S 2048 = 8589934592 := by decide
    rw [hd]; unfold S; norm_num
  have hx0 : (x0 : ℝ) / S = tick i := by
    unfold x0 tick; rw [Nat.mul_eq, Nat.add_eq, Nat.cast_mul, Nat.cast_add, mul_div_assoc, hS2048]; push_cast; ring
  set y1 : ℝ := if i.val = 5568 then 32.5 else tick i + 1 / 2048
  have hx1 : (x1 : ℝ) / S = y1 := by
    unfold x1 y1; by_cases h55 : i.val = 5568
    · simp only [h55, beq_self_eq_true, if_true]; rw [hx0]; unfold tick; rw [h55]; norm_num
    · have hbf : (i.val == 5568) = false := beq_false_of_ne h55
      simp only [hbf, Bool.false_eq_true, if_false, h55, if_false]
      rw [Nat.add_eq, Nat.cast_add, add_div, hx0, hS2048]
  have hN0 := termNormOk_sound x0 hokN.1; rw [hx0] at hN0
  have hs1_b : (s1Dn : ℝ) / S ≤ Real.exp 20 * survival y1 ∧ Real.exp 20 * survival y1 ≤ (s1Up : ℝ) / S ∧
      (f1Dn : ℝ) / S ≤ Real.exp 20 * sourcePDF y1 ∧ Real.exp 20 * sourcePDF y1 ≤ (f1Up : ℝ) / S := by
    unfold s1Dn s1Up f1Dn f1Up y1; by_cases h55 : i.val = 5568
    · simp only [h55, beq_self_eq_true, if_true]
      have ht : tick i = 32.5 := by unfold tick; rw [h55]; norm_num
      rwa [ht] at hN0
    · have hbf : (i.val == 5568) = false := beq_false_of_ne h55
      simp only [hbf, Bool.false_eq_true, if_false, h55, if_false]
      have hN1 := termNormOk_sound x1 (hokN.2.elim (fun hc => absurd hc h55) id)
      have hx1' : (x1 : ℝ) / S = tick i + 1 / 2048 := by rw [hx1]; unfold y1; simp [h55]
      rwa [hx1'] at hN1
  obtain ⟨⟨⟨⟨⟨⟨⟨hkRef_lt, hkLow_lt⟩, hkRef_lo⟩, hkRef_hi⟩, hkLow_lo⟩, hkLow_hi⟩, hdRef_pos⟩, hdLow_pos⟩ := hokK
  obtain ⟨⟨hs0Dn_pos, hs0Up_pos⟩, hSS_lt⟩ := hokS
  set kR : Fin 288 := ⟨kRef, hkRef_lt⟩
  set kL : Fin 288 := ⟨kLow, hkLow_lt⟩
  have hrRef_bounds : (rRefDn : ℝ) / S ≤ TerminalGrid.ratio origin (tick i) ∧ TerminalGrid.ratio origin (tick i) ≤ (rRefUp : ℝ) / S := by
    unfold TerminalGrid.ratio rRefDn rRefUp
    have hdiv_lo : (nsdivDn sOrigDn s0Up : ℝ) / S ≤ survival origin / survival (tick i) := by
      have h1 := (nsdivDn_le sOrigDn hs0Up_pos).trans
        (div_le_div₀ (mul_pos he20p (survival_pos _)).le hosh.1 (mul_pos he20p (survival_pos _)) hN0.2.1)
      rwa [mul_div_mul_left _ _ he20p.ne'] at h1
    have hdiv_hi : survival origin / survival (tick i) ≤ (nsdivUp sOrigUp s0Dn : ℝ) / S := by
      have h1 : (Real.exp 20 * survival origin) / (Real.exp 20 * survival (tick i)) ≤
          ((sOrigUp : ℝ) / S) / ((s0Dn : ℝ) / S) :=
        div_le_div₀ (div_nonneg (Nat.cast_nonneg _) S_pos.le) hosh.2.1 (div_pos (Nat.cast_pos.mpr hs0Dn_pos) S_pos) hN0.1
      rw [mul_div_mul_left _ _ he20p.ne'] at h1
      exact h1.trans (le_nsdivUp sOrigUp hs0Dn_pos)
    constructor
    · by_cases hle : S ≤ nsdivDn sOrigDn s0Up
      · change ((nsdivDn sOrigDn s0Up - S : ℕ) : ℝ) / S ≤ _
        rw [Nat.cast_sub hle, sub_div, div_self S_pos.ne']; linarith only [hdiv_lo]
      · change ((nsdivDn sOrigDn s0Up - S : ℕ) : ℝ) / S ≤ _
        rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
        exact ratio_nn (by unfold origin tick; linarith [div_nonneg (Nat.cast_nonneg (α := ℝ) i.val) (by norm_num : (0 : ℝ) ≤ 2048)])
    · have hle : S ≤ nsdivUp sOrigUp s0Dn := by
        have h1 : (1 : ℝ) ≤ (nsdivUp sOrigUp s0Dn : ℝ) / S :=
          ((one_le_div (Anchor.source_Ioi (tick i))).mpr (survival_mono (by
            unfold origin tick; linarith [div_nonneg (Nat.cast_nonneg (α := ℝ) i.val) (by norm_num : (0 : ℝ) ≤ 2048)]))).trans hdiv_hi
        have hS_le : (S : ℝ) / S ≤ (nsdivUp sOrigUp s0Dn : ℝ) / S := by rwa [div_self S_pos.ne']
        exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp hS_le
      change _ ≤ ((nsdivUp sOrigUp s0Dn - S : ℕ) : ℝ) / S
      rw [Nat.cast_sub hle, sub_div, div_self S_pos.ne']; linarith only [hdiv_hi]
  have hrLow_bounds : (rLowDn : ℝ) / S ≤ TerminalGrid.ratio stop (tick i) ∧ TerminalGrid.ratio stop (tick i) ≤ (rLowUp : ℝ) / S := by
    unfold TerminalGrid.ratio rLowDn rLowUp
    have hdiv_lo : (nsdivDn sStopDn s0Up : ℝ) / S ≤ survival stop / survival (tick i) := by
      have h1 := (nsdivDn_le sStopDn hs0Up_pos).trans
        (div_le_div₀ (mul_pos he20p (survival_pos _)).le hosh.2.2.2.1 (mul_pos he20p (survival_pos _)) hN0.2.1)
      rwa [mul_div_mul_left _ _ he20p.ne'] at h1
    have hdiv_hi : survival stop / survival (tick i) ≤ (nsdivUp sStopUp s0Dn : ℝ) / S := by
      have h1 : (Real.exp 20 * survival stop) / (Real.exp 20 * survival (tick i)) ≤
          ((sStopUp : ℝ) / S) / ((s0Dn : ℝ) / S) :=
        div_le_div₀ (div_nonneg (Nat.cast_nonneg _) S_pos.le) hosh.2.2.2.2.1 (div_pos (Nat.cast_pos.mpr hs0Dn_pos) S_pos) hN0.1
      rw [mul_div_mul_left _ _ he20p.ne'] at h1
      exact h1.trans (le_nsdivUp sStopUp hs0Dn_pos)
    constructor
    · by_cases hle : S ≤ nsdivDn sStopDn s0Up
      · change ((nsdivDn sStopDn s0Up - S : ℕ) : ℝ) / S ≤ _
        rw [Nat.cast_sub hle, sub_div, div_self S_pos.ne']; linarith only [hdiv_lo]
      · change ((nsdivDn sStopDn s0Up - S : ℕ) : ℝ) / S ≤ _
        rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
        exact ratio_nn (by unfold stop tick; linarith [div_nonneg (Nat.cast_nonneg (α := ℝ) i.val) (by norm_num : (0 : ℝ) ≤ 2048)])
    · have hle : S ≤ nsdivUp sStopUp s0Dn := by
        have h1 : (1 : ℝ) ≤ (nsdivUp sStopUp s0Dn : ℝ) / S :=
          ((one_le_div (Anchor.source_Ioi (tick i))).mpr (survival_mono (by
            unfold stop tick; linarith [div_nonneg (Nat.cast_nonneg (α := ℝ) i.val) (by norm_num : (0 : ℝ) ≤ 2048)]))).trans hdiv_hi
        have hS_le : (S : ℝ) / S ≤ (nsdivUp sStopUp s0Dn : ℝ) / S := by rwa [div_self S_pos.ne']
        exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp hS_le
      change _ ≤ ((nsdivUp sStopUp s0Dn - S : ℕ) : ℝ) / S
      rw [Nat.cast_sub hle, sub_div, div_self S_pos.ne']; linarith only [hdiv_hi]
  have hknR0_dn : (knotDn kRef : ℝ) / S ≤ knot kR.castSucc := knotDn_le kR.castSucc
  have hknR0_up : knot kR.castSucc ≤ (knotUp kRef : ℝ) / S := le_knotUp kR.castSucc
  have hknR1_dn : (knotDn (Nat.add kRef 1) : ℝ) / S ≤ knot kR.succ := knotDn_le kR.succ
  have hknR1_up : knot kR.succ ≤ (knotUp (Nat.add kRef 1) : ℝ) / S := le_knotUp kR.succ
  have hknL0_dn : (knotDn kLow : ℝ) / S ≤ knot kL.castSucc := knotDn_le kL.castSucc
  have hknL0_up : knot kL.castSucc ≤ (knotUp kLow : ℝ) / S := le_knotUp kL.castSucc
  have hknL1_dn : (knotDn (Nat.add kLow 1) : ℝ) / S ≤ knot kL.succ := knotDn_le kL.succ
  have hknL1_up : knot kL.succ ≤ (knotUp (Nat.add kLow 1) : ℝ) / S := le_knotUp kL.succ
  have hMR_lt : knot kR.castSucc < knot kR.succ :=
    (hknR0_up.trans_lt (div_lt_div_of_pos_right (by exact_mod_cast hdRef_pos) S_pos)).trans_le hknR1_dn
  have hML_lt : knot kL.castSucc < knot kL.succ :=
    (hknL0_up.trans_lt (div_lt_div_of_pos_right (by exact_mod_cast hdLow_pos) S_pos)).trans_le hknL1_dn
  set tRef : ℝ := (TerminalGrid.ratio origin (tick i) - knot kR.castSucc) / (knot kR.succ - knot kR.castSucc)
  set tLow : ℝ := (TerminalGrid.ratio stop (tick i) - knot kL.castSucc) / (knot kL.succ - knot kL.castSucc)
  have htRef_mem : tRef ∈ Icc (0 : ℝ) 1 := by
    have hlo : knot kR.castSucc ≤ TerminalGrid.ratio origin (tick i) :=
      hknR0_up.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hkRef_lo) S_pos.le).trans hrRef_bounds.1)
    have hhi : TerminalGrid.ratio origin (tick i) ≤ knot kR.succ :=
      hrRef_bounds.2.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hkRef_hi) S_pos.le).trans hknR1_dn)
    exact ⟨div_nonneg (sub_nonneg.mpr hlo) (sub_pos.mpr hMR_lt).le,
           (div_le_one (sub_pos.mpr hMR_lt)).mpr (sub_le_sub_right hhi _)⟩
  have htLow_mem : tLow ∈ Icc (0 : ℝ) 1 := by
    have hlo : knot kL.castSucc ≤ TerminalGrid.ratio stop (tick i) :=
      hknL0_up.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hkLow_lo) S_pos.le).trans hrLow_bounds.1)
    have hhi : TerminalGrid.ratio stop (tick i) ≤ knot kL.succ :=
      hrLow_bounds.2.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hkLow_hi) S_pos.le).trans hknL1_dn)
    exact ⟨div_nonneg (sub_nonneg.mpr hlo) (sub_pos.mpr hML_lt).le,
           (div_le_one (sub_pos.mpr hML_lt)).mpr (sub_le_sub_right hhi _)⟩
  have htRef_b : (tRefDn : ℝ) / S ≤ tRef ∧ tRef ≤ (tRefUp : ℝ) / S := by
    have hknR0_le : knotDn kRef ≤ knotUp kRef := by
      exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp (hknR0_dn.trans hknR0_up)
    have hknR1_le : knotDn (Nat.add kRef 1) ≤ knotUp (Nat.add kRef 1) := by
      exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp (hknR1_dn.trans hknR1_up)
    have hlt_R : knotDn kRef < knotUp (Nat.add kRef 1) := lt_of_le_of_lt hknR0_le (lt_of_lt_of_le hdRef_pos hknR1_le)
    have hden_up_pos : 0 < Nat.sub (knotUp (Nat.add kRef 1)) (knotDn kRef) := Nat.sub_pos_of_lt hlt_R
    have hden_dn_pos : 0 < Nat.sub (knotDn (Nat.add kRef 1)) (knotUp kRef) := Nat.sub_pos_of_lt hdRef_pos
    constructor
    · have hnum : ((Nat.sub rRefDn (knotUp kRef) : ℕ) : ℝ) / S ≤ TerminalGrid.ratio origin (tick i) - knot kR.castSucc := by
        change ((rRefDn - knotUp kRef : ℕ) : ℝ) / S ≤ _
        rw [Nat.cast_sub hkRef_lo, sub_div]; linarith only [hrRef_bounds.1, hknR0_up]
      have hden : knot kR.succ - knot kR.castSucc ≤ ((Nat.sub (knotUp (Nat.add kRef 1)) (knotDn kRef) : ℕ) : ℝ) / S := by
        change _ ≤ ((knotUp (Nat.add kRef 1) - knotDn kRef : ℕ) : ℝ) / S
        rw [Nat.cast_sub hlt_R.le, sub_div]; linarith only [hknR1_up, hknR0_dn]
      exact (nsdivDn_le _ hden_up_pos).trans (div_le_div₀ ((div_nonneg (Nat.cast_nonneg _) S_pos.le).trans hnum)
        hnum (sub_pos.mpr hMR_lt) hden)
    · unfold tRefUp; change _ ≤ ((min S (nsdivUp (Nat.sub rRefUp (knotDn kRef)) (Nat.sub (knotDn (Nat.add kRef 1)) (knotUp kRef))) : ℕ) : ℝ) / S
      rw [Nat.min_def]; split_ifs
      · rw [div_self S_pos.ne']; exact htRef_mem.2
      · have hle : knotDn kRef ≤ rRefUp := by
          have : (knotDn kRef : ℝ) / S ≤ (rRefUp : ℝ) / S :=
            hknR0_dn.trans (hknR0_up.trans
              ((div_le_div_of_nonneg_right (by exact_mod_cast hkRef_lo) S_pos.le).trans (hrRef_bounds.1.trans hrRef_bounds.2)))
          exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
        have hnum : TerminalGrid.ratio origin (tick i) - knot kR.castSucc ≤ ((Nat.sub rRefUp (knotDn kRef) : ℕ) : ℝ) / S := by
          change _ ≤ ((rRefUp - knotDn kRef : ℕ) : ℝ) / S
          rw [Nat.cast_sub hle, sub_div]; linarith only [hrRef_bounds.2, hknR0_dn]
        have hden : ((Nat.sub (knotDn (Nat.add kRef 1)) (knotUp kRef) : ℕ) : ℝ) / S ≤ knot kR.succ - knot kR.castSucc := by
          change ((knotDn (Nat.add kRef 1) - knotUp kRef : ℕ) : ℝ) / S ≤ _
          rw [Nat.cast_sub hdRef_pos.le, sub_div]; linarith only [hknR1_dn, hknR0_up]
        exact (div_le_div₀ (div_nonneg (Nat.cast_nonneg _) S_pos.le) hnum
          (div_pos (Nat.cast_pos.mpr hden_dn_pos) S_pos) hden).trans (le_nsdivUp _ hden_dn_pos)
  have htLow_b : (tLowDn : ℝ) / S ≤ tLow ∧ tLow ≤ (tLowUp : ℝ) / S := by
    have hknL0_le : knotDn kLow ≤ knotUp kLow := by
      exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp (hknL0_dn.trans hknL0_up)
    have hknL1_le : knotDn (Nat.add kLow 1) ≤ knotUp (Nat.add kLow 1) := by
      exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp (hknL1_dn.trans hknL1_up)
    have hlt_L : knotDn kLow < knotUp (Nat.add kLow 1) := lt_of_le_of_lt hknL0_le (lt_of_lt_of_le hdLow_pos hknL1_le)
    have hden_up_pos : 0 < Nat.sub (knotUp (Nat.add kLow 1)) (knotDn kLow) := Nat.sub_pos_of_lt hlt_L
    have hden_dn_pos : 0 < Nat.sub (knotDn (Nat.add kLow 1)) (knotUp kLow) := Nat.sub_pos_of_lt hdLow_pos
    constructor
    · have hnum : ((Nat.sub rLowDn (knotUp kLow) : ℕ) : ℝ) / S ≤ TerminalGrid.ratio stop (tick i) - knot kL.castSucc := by
        change ((rLowDn - knotUp kLow : ℕ) : ℝ) / S ≤ _
        rw [Nat.cast_sub hkLow_lo, sub_div]; linarith only [hrLow_bounds.1, hknL0_up]
      have hden : knot kL.succ - knot kL.castSucc ≤ ((Nat.sub (knotUp (Nat.add kLow 1)) (knotDn kLow) : ℕ) : ℝ) / S := by
        change _ ≤ ((knotUp (Nat.add kLow 1) - knotDn kLow : ℕ) : ℝ) / S
        rw [Nat.cast_sub hlt_L.le, sub_div]; linarith only [hknL1_up, hknL0_dn]
      exact (nsdivDn_le _ hden_up_pos).trans (div_le_div₀ ((div_nonneg (Nat.cast_nonneg _) S_pos.le).trans hnum)
        hnum (sub_pos.mpr hML_lt) hden)
    · unfold tLowUp; change _ ≤ ((min S (nsdivUp (Nat.sub rLowUp (knotDn kLow)) (Nat.sub (knotDn (Nat.add kLow 1)) (knotUp kLow))) : ℕ) : ℝ) / S
      rw [Nat.min_def]; split_ifs
      · rw [div_self S_pos.ne']; exact htLow_mem.2
      · have hle : knotDn kLow ≤ rLowUp := by
          have : (knotDn kLow : ℝ) / S ≤ (rLowUp : ℝ) / S :=
            hknL0_dn.trans (hknL0_up.trans
              ((div_le_div_of_nonneg_right (by exact_mod_cast hkLow_lo) S_pos.le).trans (hrLow_bounds.1.trans hrLow_bounds.2)))
          exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
        have hnum : TerminalGrid.ratio stop (tick i) - knot kL.castSucc ≤ ((Nat.sub rLowUp (knotDn kLow) : ℕ) : ℝ) / S := by
          change _ ≤ ((rLowUp - knotDn kLow : ℕ) : ℝ) / S
          rw [Nat.cast_sub hle, sub_div]; linarith only [hrLow_bounds.2, hknL0_dn]
        have hden : ((Nat.sub (knotDn (Nat.add kLow 1)) (knotUp kLow) : ℕ) : ℝ) / S ≤ knot kL.succ - knot kL.castSucc := by
          change ((knotDn (Nat.add kLow 1) - knotUp kLow : ℕ) : ℝ) / S ≤ _
          rw [Nat.cast_sub hdLow_pos.le, sub_div]; linarith only [hknL1_dn, hknL0_up]
        exact (div_le_div₀ (div_nonneg (Nat.cast_nonneg _) S_pos.le) hnum
          (div_pos (Nat.cast_pos.mpr hden_dn_pos) S_pos) hden).trans (le_nsdivUp _ hden_dn_pos)
  set C : Cell := {
    y := tick i
    ref := fun j => (1 - tRef) * T kR.castSucc j + tRef * T kR.succ j
    low := fun j => (1 - tLow) * T kL.castSucc j + tLow * T kL.succ j
    change := (chUp : ℝ) / S
  }
  have hlenR0 := htab kR.castSucc; have hlenR1 := htab kR.succ
  have hlenL0 := htab kL.castSucc; have hlenL1 := htab kL.succ
  have hR0d : (fDnL kRef).length = 205 := hlenR0.1
  have hR0u : (fUpL kRef).length = 205 := hlenR0.2.1
  have hR1d : (fDnL (Nat.add kRef 1)).length = 205 := hlenR1.1
  have hR1u : (fUpL (Nat.add kRef 1)).length = 205 := hlenR1.2.1
  have hL0d : (fDnL kLow).length = 205 := hlenL0.1
  have hL1d : (fDnL (Nat.add kLow 1)).length = 205 := hlenL1.1
  have hlen_refDn : refDnL.length = 205 := by
    unfold refDnL; rw [zipInterpDn_length, hR0d, hR1d]; rfl
  have hlen_refUp : refUpL.length = 205 := by
    unfold refUpL; rw [zipInterpUp_length, hR0u, hR1u]; rfl
  have hlen_lowDn : lowDnL.length = 205 := by
    unfold lowDnL; rw [zipInterpDn_length, hL0d, hL1d]; rfl
  have hrefDn_le : ∀ (j : Fin 205) (hj : j.val < refDnL.length), (refDnL[j.val] : ℝ) / S ≤ C.ref j := by
    intro j hj
    have h0 : j.val < (fDnL kRef).length := by omega
    have h1 : j.val < (fDnL (Nat.add kRef 1)).length := by omega
    have hget := zipInterpDn_getElem (fDnL kRef) (fDnL (Nat.add kRef 1)) tRefDn tRefUp h0 h1
    dsimp only [refDnL] at hget ⊢; rw [hget]
    exact interpScalarDn_le htRef_mem.1 htRef_mem.2 htRef_b.1 htRef_b.2
      (hlenR0.2.2 j h0 (by omega)).1 (hlenR1.2.2 j h1 (by omega)).1
  have hrefUp_ge : ∀ (j : Fin 205) (hj : j.val < refUpL.length), C.ref j ≤ (refUpL[j.val] : ℝ) / S := by
    intro j hj
    have h0 : j.val < (fUpL kRef).length := by omega
    have h1 : j.val < (fUpL (Nat.add kRef 1)).length := by omega
    have hget := zipInterpUp_getElem (fUpL kRef) (fUpL (Nat.add kRef 1)) tRefDn tRefUp h0 h1
    dsimp only [refUpL] at hget ⊢; rw [hget]
    exact interpScalarUp_ge htRef_mem.1 htRef_mem.2 htRef_b.1 htRef_b.2
      (hlenR0.2.2 j (by omega) h0).2 (hlenR1.2.2 j (by omega) h1).2
  have hlowDn_le : ∀ (j : Fin 205) (hj : j.val < lowDnL.length), (lowDnL[j.val] : ℝ) / S ≤ C.low j := by
    intro j hj
    have h0 : j.val < (fDnL kLow).length := by omega
    have h1 : j.val < (fDnL (Nat.add kLow 1)).length := by omega
    have hget := zipInterpDn_getElem (fDnL kLow) (fDnL (Nat.add kLow 1)) tLowDn tLowUp h0 h1
    dsimp only [lowDnL] at hget ⊢; rw [hget]
    exact interpScalarDn_le htLow_mem.1 htLow_mem.2 htLow_b.1 htLow_b.2
      (hlenL0.2.2 j h0 (by omega)).1 (hlenL1.2.2 j h1 (by omega)).1
  have hC0 : 0 ≤ C.ref 0 := (div_nonneg (Nat.cast_nonneg _) S_pos.le).trans (hrefDn_le 0 (by omega))
  have hTested : Tested T C := by
    refine ⟨by unfold C tick; linarith [div_nonneg (Nat.cast_nonneg (α := ℝ) i.val) (by norm_num : (0 : ℝ) ≤ 2048)],
      ⟨kR, tRef, htRef_mem, ?_, fun _ => rfl⟩,
      ⟨kL, tLow, htLow_mem, ?_, fun _ => rfl⟩,
      div_nonneg (Nat.cast_nonneg _) S_pos.le, fun j => ?_⟩
    · unfold tRef; field_simp [(sub_pos.mpr hMR_lt).ne']; ring
    · unfold tLow; field_simp [(sub_pos.mpr hML_lt).ne']; ring
    · apply le_of_mul_le_mul_left _ he20p
      have hju : j.val < refUpL.length := by omega
      have hjl_i : j.val < lowDnL.length := by omega
      set u := refUpL[j.val]'hju
      set l := lowDnL[j.val]'hjl_i
      have hdiff_le : C.ref j - C.low j ≤ (maxDiff : ℝ) / S := by
        have h1 : C.ref j - C.low j ≤ ((Nat.sub u l : ℕ) : ℝ) / S := by
          by_cases hle : l ≤ u
          · change _ ≤ ((u - l : ℕ) : ℝ) / S
            rw [Nat.cast_sub hle, sub_div]; linarith only [hrefUp_ge j hju, hlowDn_le j hjl_i]
          · change _ ≤ ((u - l : ℕ) : ℝ) / S
            rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
            have : (u : ℝ) / S < (l : ℝ) / S := div_lt_div_of_pos_right (by exact_mod_cast lt_of_not_ge hle) S_pos
            linarith only [hrefUp_ge j hju, hlowDn_le j hjl_i, this]
        exact h1.trans (div_le_div_of_nonneg_right
          (Nat.cast_le.mpr (le_scanMaxDiff refUpL lowDnL 0 j.val hju hjl_i)) S_pos.le)
      have hden_ge : ((Nat.sub sOrigDn sStopUp : ℕ) : ℝ) / S ≤ Real.exp 20 * (survival origin - survival stop) := by
        change ((sOrigDn - sStopUp : ℕ) : ℝ) / S ≤ _
        rw [Nat.cast_sub hSS_lt.le, sub_div]; linarith only [hosh.1, hosh.2.2.2.2.1]
      have hden_pos : 0 < Nat.sub sOrigDn sStopUp := Nat.sub_pos_of_lt hSS_lt
      have hch_ge : ((nmulUp maxDiff fOrigUp : ℕ) : ℝ) / S / (((Nat.sub sOrigDn sStopUp : ℕ) : ℝ) / S) ≤ (chUp : ℝ) / S :=
        le_nsdivUp _ hden_pos
      have hnum_le : Real.exp 20 * (sourcePDF origin * (C.ref j - C.low j)) ≤ (nmulUp maxDiff fOrigUp : ℝ) / S := by
        by_cases hd0 : 0 ≤ C.ref j - C.low j
        · calc Real.exp 20 * (sourcePDF origin * (C.ref j - C.low j))
              = (C.ref j - C.low j) * (Real.exp 20 * sourcePDF origin) := by ring
            _ ≤ ((maxDiff : ℝ) / S) * ((fOrigUp : ℝ) / S) :=
                mul_le_mul hdiff_le hosh.2.2.1 (mul_pos he20p (sourcePDF_pos _)).le (div_nonneg (Nat.cast_nonneg _) S_pos.le)
            _ ≤ (nmulUp maxDiff fOrigUp : ℝ) / S := le_nmulUp _ _
        · exact (mul_nonpos_of_nonneg_of_nonpos he20p.le
            (mul_nonpos_of_nonneg_of_nonpos (sourcePDF_pos _).le (le_of_not_ge hd0))).trans
            (div_nonneg (Nat.cast_nonneg _) S_pos.le)
      have hdiv_ge := (div_le_iff₀ (div_pos (Nat.cast_pos.mpr hden_pos) S_pos)).mp hch_ge
      have hprod := mul_le_mul_of_nonneg_left hden_ge (div_nonneg (Nat.cast_nonneg chUp) S_pos.le)
      have hrw : Real.exp 20 * (C.change * (survival origin - survival stop)) =
          (chUp : ℝ) / S * (Real.exp 20 * (survival origin - survival stop)) := by unfold C; ring
      rw [hrw]; linarith only [hnum_le, hdiv_ge, hprod]
  have hTop : cell i 32.5 → C.price 32.5 ≤ (32.5 - mean - 0.406) ^ 2 / 25 := by
    intro hcell
    have h55 : i.val = 5568 := by
      have h1 : tick i ≤ 32.5 := hcell.1; have h2 : 32.5 < tick i + 1 / 2048 := hcell.2.1
      unfold tick at h1 h2
      have hlt : 5567 < (i.val : ℝ) := by linarith
      have : 5567 < i.val := by exact_mod_cast hlt
      omega
    have htop_ok : scanTop (Nat.sub x0 cMeanUp) refUpL 0 0 419430400 = true := by
      simp only [h55, beq_self_eq_true, Bool.not_true, Bool.false_or] at hokTop; exact hokTop
    obtain ⟨j, hj_eq⟩ := C.best 32.5
    rw [hj_eq]; unfold Cell.line
    have hju : j.val < refUpL.length := by omega
    have hjl := scanTop_sound (Nat.sub x0 cMeanUp) refUpL 0 htop_ok j.val hju
    simp only [Nat.zero_add] at hjl
    have hx0_325 : (x0 : ℝ) / S = 32.5 := by rw [hx0]; unfold tick; rw [h55]; norm_num
    have hcm : mean ≤ (cMeanUp : ℝ) / S := by unfold mean cMeanUp S; norm_num
    have hcm_le : cMeanUp ≤ x0 := by
      have : (cMeanUp : ℝ) / S ≤ (x0 : ℝ) / S := by rw [hx0_325]; unfold cMeanUp S; norm_num
      exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
    have hdx_le : ((Nat.sub x0 cMeanUp : ℕ) : ℝ) / S ≤ 32.5 - mean := by
      change ((x0 - cMeanUp : ℕ) : ℝ) / S ≤ _; rw [Nat.cast_sub hcm_le, sub_div, hx0_325]; linarith only [hcm]
    have hterm1 : (nmulDn (slopeNat j.val) (Nat.sub x0 cMeanUp) : ℝ) / S ≤ TerminalGrid.slope j * (32.5 - mean) := by
      rw [← slopeNat_eq j]
      exact (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_left hdx_le (div_nonneg (Nat.cast_nonneg _) S_pos.le))
    have hq := quadNat_eq j
    have hrhs : (cTopRhsDn : ℝ) / S ≤ (32.5 - mean - 0.406) ^ 2 / 25 := by unfold cTopRhsDn mean S; norm_num
    set u := refUpL[j.val]'hju
    have hjR : ((Nat.sub u (Nat.add (nmulDn (slopeNat j.val) (Nat.sub x0 cMeanUp)) (quadNat j.val)) : ℕ) : ℝ) / S ≤
        (cTopRhsDn : ℝ) / S := div_le_div_of_nonneg_right (by exact_mod_cast hjl) S_pos.le
    by_cases hsub : Nat.add (nmulDn (slopeNat j.val) (Nat.sub x0 cMeanUp)) (quadNat j.val) ≤ u
    · change ((u - Nat.add (nmulDn (slopeNat j.val) (Nat.sub x0 cMeanUp)) (quadNat j.val) : ℕ) : ℝ) / S ≤ _ at hjR
      rw [Nat.cast_sub hsub, Nat.add_eq, Nat.cast_add, sub_div, add_div] at hjR
      linarith only [hrefUp_ge j hju, hterm1, hq, hjR, hrhs]
    · have hgt : (u : ℝ) / S <
          (nmulDn (slopeNat j.val) (Nat.sub x0 cMeanUp) : ℝ) / S + (quadNat j.val : ℝ) / S := by
        have hlt_r : (u : ℝ) < ((Nat.add (nmulDn (slopeNat j.val) (Nat.sub x0 cMeanUp)) (quadNat j.val) : ℕ) : ℝ) :=
          Nat.cast_lt.mpr (lt_of_not_ge hsub)
        have := div_lt_div_of_pos_right hlt_r S_pos
        rwa [Nat.add_eq, Nat.cast_add, add_div] at this
      have hrhs_nn : 0 ≤ (32.5 - mean - 0.406) ^ 2 / 25 := div_nonneg (sq_nonneg _) (by norm_num)
      linarith only [hrefUp_ge j hju, hterm1, hq, hgt, hrhs_nn]
  have hk0_eq : k0 = if exactG then (i.val + 1) / 32 else i.val / 32 + 1 := rfl
  have hk0_lt : k0 < 527 := by rw [hk0_eq]; split_ifs <;> omega
  have hy1_le_zk0 : y1 ≤ ((1906 + k0 : ℕ) : ℝ) / 64 := by
    rw [hk0_eq]; unfold y1 exactG
    by_cases h55 : i.val = 5568
    · simp only [h55, beq_self_eq_true, Bool.not_true, Bool.false_and, Bool.false_eq_true, if_false, if_true]; norm_num
    · have hbf : (i.val == 5568) = false := beq_false_of_ne h55
      simp only [hbf, Bool.not_false, Bool.true_and, h55, if_false]
      split_ifs with hmod
      · have hm : (i.val + 1) % 32 = 0 := beq_iff_eq.mp hmod
        have hdiv : (i.val + 1) / 32 * 32 = i.val + 1 := Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero hm)
        unfold tick; have hcast : (((i.val + 1) / 32 : ℕ) : ℝ) * 32 = (i.val : ℝ) + 1 := by exact_mod_cast hdiv
        rw [Nat.cast_add]; linarith only [hcast]
      · unfold tick
        have hcast : (i.val : ℝ) + 1 ≤ (((i.val / 32 + 1 : ℕ) : ℝ) * 32) := by
          exact_mod_cast (show i.val + 1 ≤ (i.val / 32 + 1) * 32 by omega)
        rw [Nat.cast_add]; linarith only [hcast]
  have hk0_lt_len : k0 < gAll.length := by rw [hgrid.1]; exact hk0_lt
  have hpt0_eq : pt0 = gAll[k0]'hk0_lt_len := by
    unfold pt0 gTail
    cases hdrop : gAll.drop k0 with
    | nil =>
      exfalso; have := congrArg List.length hdrop; rw [List.length_drop, hgrid.1] at this; simp at this; omega
    | cons x xs =>
      simp only [List.headD_cons]
      have h0 : (gAll.drop k0)[0]'(by rw [hdrop]; simp) = x := by simp [hdrop]
      rw [List.getElem_drop] at h0; simpa using h0.symm
  have hdx1 : y1 - mean ≤ ((Nat.sub x1 cMeanDn : ℕ) : ℝ) / S := by
    have hcm : (cMeanDn : ℝ) / S ≤ mean := by unfold cMeanDn mean S; norm_num
    have hcm_le : cMeanDn ≤ x1 := by
      have : (cMeanDn : ℝ) / S ≤ (x1 : ℝ) / S := by
        rw [hx1]; unfold y1; split_ifs
        · unfold cMeanDn S; norm_num
        · unfold tick cMeanDn S; linarith [div_nonneg (Nat.cast_nonneg (α := ℝ) i.val) (by norm_num : (0 : ℝ) ≤ 2048),
            show (489515509229602 : ℝ) / 17592186044416 ≤ 29.78125 by norm_num]
      exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
    change _ ≤ ((x1 - cMeanDn : ℕ) : ℝ) / S; rw [Nat.cast_sub hcm_le, sub_div, hx1]; linarith only [hcm]
  have hpt0_v := hgrid.2 k0 hk0_lt_len; rw [← hpt0_eq] at hpt0_v
  have hdS0 : exactG = false → ((Nat.sub s1Dn pt0.sUp : ℕ) : ℝ) / S ≤
      Real.exp 20 * (survival y1 - survival (((1906 + k0 : ℕ) : ℝ) / 64)) := by
    intro _; by_cases hle : pt0.sUp ≤ s1Dn
    · change ((s1Dn - pt0.sUp : ℕ) : ℝ) / S ≤ _; rw [Nat.cast_sub hle, sub_div]; linarith only [hs1_b.1, hpt0_v.2.1]
    · change ((s1Dn - pt0.sUp : ℕ) : ℝ) / S ≤ _
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
      exact mul_nonneg he20p.le (sub_nonneg.mpr (survival_mono hy1_le_zk0))
  have hdF0 : exactG = false → Real.exp 20 * (25 * (sourcePDF y1 - sourcePDF (((1906 + k0 : ℕ) : ℝ) / 64))) ≤
      ((Nat.mul 25 (Nat.sub f1Up pt0.fDn) : ℕ) : ℝ) / S := by
    intro _
    have hy1_nn : 0 ≤ y1 := by
      unfold y1; split_ifs
      · norm_num
      · unfold tick; linarith [div_nonneg (Nat.cast_nonneg (α := ℝ) i.val) (by norm_num : (0 : ℝ) ≤ 2048)]
    have hfp : pt0.fDn ≤ f1Up := by
      have h1 : (pt0.fDn : ℝ) / S ≤ (f1Up : ℝ) / S :=
        hpt0_v.2.2.1.trans ((mul_le_mul_of_nonneg_left (sourcePDF_mono hy1_nn hy1_le_zk0) he20p.le).trans hs1_b.2.2.2)
      exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp h1
    rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc]
    change _ ≤ 25 * (((f1Up - pt0.fDn : ℕ) : ℝ) / S)
    rw [Nat.cast_sub hfp, sub_div]; linarith only [hs1_b.2.2.2, hpt0_v.2.2.1]
  have h0_p1 : ((0 : ℕ) : ℝ) / S ≤ C.price y1 := by
    simp only [Nat.cast_zero, zero_div]
    have h0 : C.line 0 y1 ≤ C.price y1 := Finset.le_sup' (fun k => C.line k y1) (Finset.mem_univ 0)
    have hl0 : C.line 0 y1 = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
    linarith only [h0, hl0, hC0]
  have h0_nom : ((0 : ℕ) : ℝ) / S ≤ Real.exp 20 * ∫ x in Ioc y1 (((1906 + k0 : ℕ) : ℝ) / 64), C.price x ∂source := by
    simp only [Nat.cast_zero, zero_div]
    refine mul_nonneg he20p.le (setIntegral_nonneg measurableSet_Ioc fun x _ => ?_)
    have h0 : C.line 0 x ≤ C.price x := Finset.le_sup' (fun k => C.line k x) (Finset.mem_univ 0)
    have hl0 : C.line 0 x = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
    linarith only [h0, hl0, hC0]
  have hscan := scanRefDn_sound hdx1 hy1_le_zk0 hdS0 hdF0 hC0 refDnL 0 0 0 []
    (by omega) (fun k hk => by
      have hfin : (⟨0 + k, by omega⟩ : Fin 205) = ⟨k, by omega⟩ := by ext; exact Nat.zero_add k
      rw [hfin]; exact hrefDn_le ⟨k, by omega⟩ hk)
    h0_p1 h0_nom (fun _ hp => by cases hp)
  dsimp only at hscan
  rw [hscan_eq] at hscan
  have hgs_tail : ∀ (m : ℕ) (hm : m < gTail.length),
      let z : ℝ := ((1906 + (k0 + m) : ℕ) : ℝ) / 64
      let pt := gTail[m]
      (pt.sDn : ℝ) / S ≤ Real.exp 20 * survival z ∧
      Real.exp 20 * survival z ≤ (pt.sUp : ℝ) / S ∧
      (pt.fDn : ℝ) / S ≤ Real.exp 20 * sourcePDF z ∧
      Real.exp 20 * sourcePDF z ≤ (pt.fUp : ℝ) / S := by
    intro m hm
    have hkm : k0 + m < gAll.length := by unfold gTail at hm; rw [List.length_drop] at hm; omega
    have hv := hgrid.2 (k0 + m) hkm
    dsimp only [gTail] at hv ⊢
    rwa [List.getElem_drop]
  have hloop := nomLoopL_le hC0 gTail k0 aDnRev nom0 hgs_tail hscan.2.2
  have hnom : (nomDn : ℝ) / S ≤ Real.exp 20 * TerminalGrid.nominal C y1 := by
    have hsplit : TerminalGrid.nominal C y1 =
        (∫ x in Ioc y1 (((1906 + k0 : ℕ) : ℝ) / 64), C.price x ∂source) +
        ∫ x in Ioi (((1906 + k0 : ℕ) : ℝ) / 64), C.price x ∂source := by
      unfold TerminalGrid.nominal
      have hunion : Ioi y1 = Ioc y1 (((1906 + k0 : ℕ) : ℝ) / 64) ∪ Ioi (((1906 + k0 : ℕ) : ℝ) / 64) :=
        (Ioc_union_Ioi_eq_Ioi hy1_le_zk0).symm
      have hdisj : Disjoint (Ioc y1 (((1906 + k0 : ℕ) : ℝ) / 64)) (Ioi (((1906 + k0 : ℕ) : ℝ) / 64)) :=
        Set.disjoint_left.mpr fun x h1 h2 => not_lt.mpr h1.2 h2
      have hi := cell_integrableOn_Ioi C y1
      rw [hunion, setIntegral_union hdisj measurableSet_Ioi
        (hi.mono_set (by rw [hunion]; exact subset_union_left))
        (hi.mono_set (by rw [hunion]; exact subset_union_right))]
    rw [hsplit, mul_add]
    have halg : (nomDn : ℝ) / S = ((nomDn : ℝ) - (nom0 : ℝ)) / S + (nom0 : ℝ) / S := by ring
    rw [halg]; linarith only [hloop, hscan.2.1]
  have hend := terminalEndpointCheck_sound (C := C) rfl (div_nonneg (Nat.cast_nonneg _) S_pos.le) le_rfl
    hx0 hx1 hN0.1 hN0.2.1 hs1_b.1 hs1_b.2.1 hs1_b.2.2.1 hnom hscan.1 hokEnd
  exact ⟨C, rfl, hTested, hTop, hend.1, hend.2⟩

theorem checkCellRangeFast_sound {T : Samples} {gAll : List GridPt} {fDnL fUpL : ℕ → List ℕ}
    {lo n : ℕ}
    (hgrid : GridListValid gAll)
    (htab : SampleListBounds T fDnL fUpL)
    (hchk : checkCellRangeFast gAll fDnL fUpL lo n = true) :
    ∀ i : Fin 5569, lo ≤ i.val → i.val < lo + n → ∃ C : Cell, TerminalGrid.Check T i C := by
  have helim : ∀ m, checkCellRangeFast gAll fDnL fUpL lo m = true →
      ∀ j, lo ≤ j → j < lo + m → checkCellFast gAll fDnL fUpL j = true := by
    intro m; induction m with
    | zero => intro _ j h1 h2; omega
    | succ m ih =>
      intro h j h1 h2; simp only [checkCellRangeFast] at h; split_ifs at h with hc
      rcases Nat.lt_succ_iff_lt_or_eq.mp (show j < (lo + m) + 1 by omega) with hlt | rfl
      · exact ih h j h1 hlt
      · exact hc
  intro i h1 h2
  exact checkCellFast_sound hgrid htab (helim n hchk i.val h1 h2)

end Witsenhausen.Anchor.Discharge.TerminalPrices
