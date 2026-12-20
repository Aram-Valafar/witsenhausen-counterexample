import Discharge.CenterTable.DpMin.V0
import Discharge.CenterTable.DpMin.V1
import Discharge.CenterTable.DpMin.V2
import Discharge.CenterTable.DpMin.V3
import Discharge.CenterTable.DpMin.V4
import Discharge.CenterTable.DpMin.V5
import Discharge.CenterTable.DpMin.V6
import Discharge.CenterTable.DpMin.V7
import Discharge.CenterTable.DpMin.C0
import Discharge.CenterTable.DpMin.C1
import Discharge.CenterTable.DpMin.C2

/-! Complete O(1) dyadic `dpMinBox` hierarchy (`L0..L5`) verified bottom-up against `dpTree`.
Zero `dpTree` reads needed in `Pairs` or `StepL` box checks! -/

open Witsenhausen.Anchor
open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

theorem dpMin0_le (idx r p x : ℕ) (hi : idx < 720) (hr : r < 29) (hp : p < 12) (hx : x < 4) :
    dpMin0At idx r p ≤ dpRaw idx r p x := by
  by_cases h0 : idx < 90; · exact dpMin0_v0 idx (by omega) h0 r hr p hp x hx
  by_cases h1 : idx < 180; · exact dpMin0_v1 idx (by omega) h1 r hr p hp x hx
  by_cases h2 : idx < 270; · exact dpMin0_v2 idx (by omega) h2 r hr p hp x hx
  by_cases h3 : idx < 360; · exact dpMin0_v3 idx (by omega) h3 r hr p hp x hx
  by_cases h4 : idx < 450; · exact dpMin0_v4 idx (by omega) h4 r hr p hp x hx
  by_cases h5 : idx < 540; · exact dpMin0_v5 idx (by omega) h5 r hr p hp x hx
  by_cases h6 : idx < 630; · exact dpMin0_v6 idx (by omega) h6 r hr p hp x hx
  exact dpMin0_v7 idx (by omega) hi r hr p hp x hx

private theorem coarsen2_ok : checkCoarsenAll dpMin1CellWord dpMin2CellWord 360 15 8 180 = true := by
  decide +kernel
private theorem coarsen3_ok : checkCoarsenAll dpMin2CellWord dpMin3CellWord 180 8 4 90 = true := by
  decide +kernel
private theorem coarsen4_ok : checkCoarsenAll dpMin3CellWord dpMin4CellWord 90 4 2 45 = true := by
  decide +kernel
private theorem coarsen5_ok : checkCoarsenAll dpMin4CellWord dpMin5CellWord 45 2 1 23 = true := by
  decide +kernel

theorem dpMin1_le (bi br idx r p x : ℕ) (hbi : bi < 360) (hbr : br < 15)
    (hi0 : 2 * bi ≤ idx) (hi1 : idx < 2 * (bi + 1)) (hilt : idx < 720)
    (hr0 : 2 * br ≤ r) (hr1 : r < 2 * (br + 1)) (hrlt : r < 29) (hp : p < 12) (hx : x < 4) :
    dpMin1At bi br p ≤ dpRaw idx r p x := by
  have hle : dpMin1At bi br p ≤ dpMin0At idx r p := by
    by_cases h0 : bi < 120
    · exact coarsen1_s0 bi br idx r p (by omega) h0 hbr hi0 hi1 hilt hr0 hr1 hrlt hp
    by_cases h1 : bi < 240
    · exact coarsen1_s1 bi br idx r p (by omega) h1 hbr hi0 hi1 hilt hr0 hr1 hrlt hp
    exact coarsen1_s2 bi br idx r p (by omega) hbi hbr hi0 hi1 hilt hr0 hr1 hrlt hp
  exact hle.trans (dpMin0_le idx r p x hilt hrlt hp hx)

theorem dpMin2_le (bi br idx r p x : ℕ) (hbi : bi < 180) (hbr : br < 8)
    (hi0 : 4 * bi ≤ idx) (hi1 : idx < 4 * (bi + 1)) (hilt : idx < 720)
    (hr0 : 4 * br ≤ r) (hr1 : r < 4 * (br + 1)) (hrlt : r < 29) (hp : p < 12) (hx : x < 4) :
    dpMin2At bi br p ≤ dpRaw idx r p x :=
  (checkCoarsenAll_sound dpMin1CellWord dpMin2CellWord 360 15 180 8 coarsen2_ok
    bi br (idx / 2) (r / 2) p hbi hbr (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hp).trans
    (dpMin1_le (idx / 2) (r / 2) idx r p x (by omega) (by omega) (by omega) (by omega) hilt (by omega) (by omega) hrlt hp hx)

theorem dpMin3_le (bi br idx r p x : ℕ) (hbi : bi < 90) (hbr : br < 4)
    (hi0 : 8 * bi ≤ idx) (hi1 : idx < 8 * (bi + 1)) (hilt : idx < 720)
    (hr0 : 8 * br ≤ r) (hr1 : r < 8 * (br + 1)) (hrlt : r < 29) (hp : p < 12) (hx : x < 4) :
    dpMin3At bi br p ≤ dpRaw idx r p x :=
  (checkCoarsenAll_sound dpMin2CellWord dpMin3CellWord 180 8 90 4 coarsen3_ok
    bi br (idx / 4) (r / 4) p hbi hbr (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hp).trans
    (dpMin2_le (idx / 4) (r / 4) idx r p x (by omega) (by omega) (by omega) (by omega) hilt (by omega) (by omega) hrlt hp hx)

theorem dpMin4_le (bi br idx r p x : ℕ) (hbi : bi < 45) (hbr : br < 2)
    (hi0 : 16 * bi ≤ idx) (hi1 : idx < 16 * (bi + 1)) (hilt : idx < 720)
    (hr0 : 16 * br ≤ r) (hr1 : r < 16 * (br + 1)) (hrlt : r < 29) (hp : p < 12) (hx : x < 4) :
    dpMin4At bi br p ≤ dpRaw idx r p x :=
  (checkCoarsenAll_sound dpMin3CellWord dpMin4CellWord 90 4 45 2 coarsen4_ok
    bi br (idx / 8) (r / 8) p hbi hbr (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hp).trans
    (dpMin3_le (idx / 8) (r / 8) idx r p x (by omega) (by omega) (by omega) (by omega) hilt (by omega) (by omega) hrlt hp hx)

theorem dpMin5_le (bi br idx r p x : ℕ) (hbi : bi < 23) (hbr : br < 1)
    (hi0 : 32 * bi ≤ idx) (hi1 : idx < 32 * (bi + 1)) (hilt : idx < 720)
    (hr0 : 32 * br ≤ r) (hr1 : r < 32 * (br + 1)) (hrlt : r < 29) (hp : p < 12) (hx : x < 4) :
    dpMin5At bi br p ≤ dpRaw idx r p x :=
  (checkCoarsenAll_sound dpMin4CellWord dpMin5CellWord 45 2 23 1 coarsen5_ok
    bi br (idx / 16) (r / 16) p hbi hbr (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hp).trans
    (dpMin4_le (idx / 16) (r / 16) idx r p x (by omega) (by omega) (by omega) (by omega) hilt (by omega) (by omega) hrlt hp hx)

/-- Square-level lookup for `k ∈ {0..5}` on `idx = i - 192 ∈ [0, 720)` and `r ∈ [0, 29)`. -/
def dpMinSquare (k bi br p : ℕ) : ℕ :=
  match k with
  | 0 => if Nat.blt bi 720 && Nat.blt br 29 then dpMin0At bi br p else 0
  | 1 => if Nat.blt bi 360 && Nat.blt br 15 then dpMin1At bi br p else 0
  | 2 => if Nat.blt bi 180 && Nat.blt br 8 then dpMin2At bi br p else 0
  | 3 => if Nat.blt bi 90 && Nat.blt br 4 then dpMin3At bi br p else 0
  | 4 => if Nat.blt bi 45 && Nat.blt br 2 then dpMin4At bi br p else 0
  | 5 => if Nat.blt bi 23 && Nat.blt br 1 then dpMin5At bi br p else 0
  | _ => 0

theorem dpMinSquare_le (k bi br idx r p x : ℕ)
    (hi0 : bi * 2 ^ k ≤ idx) (hi1 : idx < (bi + 1) * 2 ^ k) (hilt : idx < 720)
    (hr0 : br * 2 ^ k ≤ r) (hr1 : r < (br + 1) * 2 ^ k) (hrlt : r < 29) (hp : p < 12) (hx : x < 4) :
    dpMinSquare k bi br p ≤ dpRaw idx r p x := by
  match k with
  | 0 =>
    unfold dpMinSquare
    have h1 : bi = idx := by omega
    have h2 : br = r := by omega
    subst h1; subst h2
    rw [if_pos (by rw [Bool.and_eq_true, Nat.blt_eq, Nat.blt_eq]; exact ⟨hilt, hrlt⟩)]
    exact dpMin0_le bi br p x hilt hrlt hp hx
  | 1 =>
    unfold dpMinSquare; dsimp only
    have hbi : bi < 360 := by omega
    have hbr : br < 15 := by omega
    rw [if_pos (by rw [Bool.and_eq_true, Nat.blt_eq, Nat.blt_eq]; exact ⟨hbi, hbr⟩)]
    exact dpMin1_le bi br idx r p x hbi hbr (by omega) (by omega) hilt (by omega) (by omega) hrlt hp hx
  | 2 =>
    unfold dpMinSquare; dsimp only
    have hbi : bi < 180 := by omega
    have hbr : br < 8 := by omega
    rw [if_pos (by rw [Bool.and_eq_true, Nat.blt_eq, Nat.blt_eq]; exact ⟨hbi, hbr⟩)]
    exact dpMin2_le bi br idx r p x hbi hbr (by omega) (by omega) hilt (by omega) (by omega) hrlt hp hx
  | 3 =>
    unfold dpMinSquare; dsimp only
    have hbi : bi < 90 := by omega
    have hbr : br < 4 := by omega
    rw [if_pos (by rw [Bool.and_eq_true, Nat.blt_eq, Nat.blt_eq]; exact ⟨hbi, hbr⟩)]
    exact dpMin3_le bi br idx r p x hbi hbr (by omega) (by omega) hilt (by omega) (by omega) hrlt hp hx
  | 4 =>
    unfold dpMinSquare; dsimp only
    have hbi : bi < 45 := by omega
    have hbr : br < 2 := by omega
    rw [if_pos (by rw [Bool.and_eq_true, Nat.blt_eq, Nat.blt_eq]; exact ⟨hbi, hbr⟩)]
    exact dpMin4_le bi br idx r p x hbi hbr (by omega) (by omega) hilt (by omega) (by omega) hrlt hp hx
  | 5 =>
    unfold dpMinSquare; dsimp only
    have hbi : bi < 23 := by omega
    have hbr : br < 1 := by omega
    rw [if_pos (by rw [Bool.and_eq_true, Nat.blt_eq, Nat.blt_eq]; exact ⟨hbi, hbr⟩)]
    exact dpMin5_le bi br idx r p x hbi hbr (by omega) (by omega) hilt (by omega) (by omega) hrlt hp hx
  | k + 6 =>
    unfold dpMinSquare; exact Nat.zero_le _

/-- Recursive dyadic box minimum over `idx = i - 192` and `r`: splits the larger of `ki, kr`
at most `|ki - kr|` times until `ki = kr` and reads `dpMinSquare`. -/
def dpMinRectAux : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, ki, bi, kr, br, p => if Nat.beq ki kr then dpMinSquare ki bi br p else 0
  | fuel + 1, ki, bi, kr, br, p =>
    if Nat.beq ki kr then dpMinSquare ki bi br p
    else if Nat.blt kr ki then
      let ki' := Nat.sub ki 1
      let v0 := dpMinRectAux fuel ki' (Nat.mul 2 bi) kr br p
      let b1 := Nat.add (Nat.mul 2 bi) 1
      if Nat.blt (Nat.shiftLeft b1 ki') 720 then
        let v1 := dpMinRectAux fuel ki' b1 kr br p
        if Nat.ble v0 v1 then v0 else v1
      else v0
    else
      let kr' := Nat.sub kr 1
      let v0 := dpMinRectAux fuel ki bi kr' (Nat.mul 2 br) p
      let b1 := Nat.add (Nat.mul 2 br) 1
      if Nat.blt (Nat.shiftLeft b1 kr') 29 then
        let v1 := dpMinRectAux fuel ki bi kr' b1 p
        if Nat.ble v0 v1 then v0 else v1
      else v0

private theorem shiftLeft_eq_mul_pow (a k : ℕ) : Nat.shiftLeft a k = a * 2 ^ k := by
  change a <<< k = a * 2 ^ k
  exact Nat.shiftLeft_eq a k

theorem dpMinRectAux_le :
    ∀ fuel ki bi kr br idx r p x,
      bi * 2 ^ ki ≤ idx → idx < (bi + 1) * 2 ^ ki → idx < 720 →
      br * 2 ^ kr ≤ r → r < (br + 1) * 2 ^ kr → r < 29 → p < 12 → x < 4 →
      dpMinRectAux fuel ki bi kr br p ≤ dpRaw idx r p x := by
  intro fuel
  induction fuel with
  | zero =>
    intro ki bi kr br idx r p x hi0 hi1 hilt hr0 hr1 hrlt hp hx
    unfold dpMinRectAux
    by_cases h : ki = kr
    · subst h; rw [if_pos (Nat.beq_eq.mpr rfl)]
      exact dpMinSquare_le ki bi br idx r p x hi0 hi1 hilt hr0 hr1 hrlt hp hx
    · have hb : Nat.beq ki kr = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.beq_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true]; exact Nat.zero_le _
  | succ f ih =>
    intro ki bi kr br idx r p x hi0 hi1 hilt hr0 hr1 hrlt hp hx
    unfold dpMinRectAux; dsimp only
    by_cases h : ki = kr
    · subst h; rw [if_pos (Nat.beq_eq.mpr rfl)]
      exact dpMinSquare_le ki bi br idx r p x hi0 hi1 hilt hr0 hr1 hrlt hp hx
    · have hb : Nat.beq ki kr = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.beq_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true]
      by_cases hlt : kr < ki
      · rw [if_pos (Nat.blt_eq.mpr hlt)]
        set ki' := Nat.sub ki 1
        have hpow : 2 ^ ki = 2 * 2 ^ ki' := by
          have hk : ki = ki' + 1 := by change ki = ki - 1 + 1; omega
          rw [hk, Nat.pow_succ]; ring
        have hmul : Nat.mul 2 bi = 2 * bi := rfl
        have hadd : Nat.add (Nat.mul 2 bi) 1 = 2 * bi + 1 := rfl
        have hsh : Nat.shiftLeft (2 * bi + 1) ki' = (2 * bi + 1) * 2 ^ ki' := shiftLeft_eq_mul_pow _ _
        by_cases hside : idx < (2 * bi + 1) * 2 ^ ki'
        · have hv0 := ih ki' (2 * bi) kr br idx r p x (by rw [hpow] at hi0; nlinarith) hside hilt hr0 hr1 hrlt hp hx
          rw [hadd, hmul]
          split_ifs with h1 h2
          · exact hv0
          · have h2' : ¬ (dpMinRectAux f ki' (2 * bi) kr br p ≤ dpMinRectAux f ki' (2 * bi + 1) kr br p) := by
              intro hc; exact h2 (Nat.ble_eq.mpr hc)
            exact (le_of_not_ge h2').trans hv0
          · exact hv0
        · have h720 : (2 * bi + 1) * 2 ^ ki' < 720 := by omega
          have hv1 := ih ki' (2 * bi + 1) kr br idx r p x (by omega) (by rw [hpow] at hi1; nlinarith) hilt hr0 hr1 hrlt hp hx
          rw [hadd, hmul, if_pos (by rw [hsh]; exact Nat.blt_eq.mpr h720)]
          split_ifs with h2
          · exact (Nat.ble_eq.mp h2).trans hv1
          · exact hv1
      · have hbg : Nat.blt kr ki = false := by rw [Bool.eq_false_iff]; intro h'; exact hlt (Nat.blt_eq.mp h')
        rw [hbg, if_neg Bool.false_ne_true]
        set kr' := Nat.sub kr 1
        have hpow : 2 ^ kr = 2 * 2 ^ kr' := by
          have hk : kr = kr' + 1 := by change kr = kr - 1 + 1; omega
          rw [hk, Nat.pow_succ]; ring
        have hmul : Nat.mul 2 br = 2 * br := rfl
        have hadd : Nat.add (Nat.mul 2 br) 1 = 2 * br + 1 := rfl
        have hsh : Nat.shiftLeft (2 * br + 1) kr' = (2 * br + 1) * 2 ^ kr' := shiftLeft_eq_mul_pow _ _
        by_cases hside : r < (2 * br + 1) * 2 ^ kr'
        · have hv0 := ih ki bi kr' (2 * br) idx r p x hi0 hi1 hilt (by rw [hpow] at hr0; nlinarith) hside hrlt hp hx
          rw [hadd, hmul]
          split_ifs with h1 h2
          · exact hv0
          · have h2' : ¬ (dpMinRectAux f ki bi kr' (2 * br) p ≤ dpMinRectAux f ki bi kr' (2 * br + 1) p) := by
              intro hc; exact h2 (Nat.ble_eq.mpr hc)
            exact (le_of_not_ge h2').trans hv0
          · exact hv0
        · have h29 : (2 * br + 1) * 2 ^ kr' < 29 := by omega
          have hv1 := ih ki bi kr' (2 * br + 1) idx r p x hi0 hi1 hilt (by omega) (by rw [hpow] at hr1; nlinarith) hrlt hp hx
          rw [hadd, hmul, if_pos (by rw [hsh]; exact Nat.blt_eq.mpr h29)]
          split_ifs with h2
          · exact (Nat.ble_eq.mp h2).trans hv1
          · exact hv1

/-- O(1) shifted lower bound on `leftShiftNat i r p x` for any dyadic box `(ki, bi, kr, br)`
with `192 ≤ i < 912`, `r < 29`, `p < 12`, `x < 4`. -/
def dpMinBoxShift (ki bi kr br p : ℕ) : ℕ :=
  if Nat.ble ki 5 && Nat.ble kr 5 && Nat.ble 192 (Nat.shiftLeft bi ki) then
    let bi' := Nat.sub bi (Nat.shiftRight 192 ki)
    dpMinShift (dpMinRectAux 5 ki bi' kr br p)
  else 0

theorem dpMinBoxShift_le (ki bi kr br i r p x : ℕ)
    (hi0 : bi * 2 ^ ki ≤ i) (hi1 : i < (bi + 1) * 2 ^ ki) (h192 : 192 ≤ i) (h912 : i < 912)
    (hr0 : br * 2 ^ kr ≤ r) (hr1 : r < (br + 1) * 2 ^ kr) (hrlt : r < 29) (hp : p < 12) (hx : x < 4) :
    dpMinBoxShift ki bi kr br p ≤ leftShiftNat i r p x := by
  unfold dpMinBoxShift; dsimp only
  by_cases hc : ki ≤ 5 ∧ kr ≤ 5 ∧ 192 ≤ bi * 2 ^ ki
  · have hsh : Nat.shiftLeft bi ki = bi * 2 ^ ki := shiftLeft_eq_mul_pow bi ki
    have hcond : (Nat.ble ki 5 && Nat.ble kr 5 && Nat.ble 192 (Nat.shiftLeft bi ki)) = true := by
      rw [hsh, Bool.and_eq_true, Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq, Nat.ble_eq]
      exact ⟨⟨hc.1, hc.2.1⟩, hc.2.2⟩
    rw [if_pos hcond]
    have hdiv192 : Nat.shiftRight 192 ki * 2 ^ ki = 192 := by
      have : ki = 0 ∨ ki = 1 ∨ ki = 2 ∨ ki = 3 ∨ ki = 4 ∨ ki = 5 := by omega
      rcases this with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
    have hbi' : Nat.shiftRight 192 ki ≤ bi := by
      have hpow : 0 < 2 ^ ki := Nat.pow_pos (by omega)
      nlinarith
    have hlo : (Nat.sub bi (Nat.shiftRight 192 ki)) * 2 ^ ki ≤ i - 192 := by
      change (bi - Nat.shiftRight 192 ki) * 2 ^ ki ≤ i - 192
      rw [Nat.sub_mul, hdiv192]; omega
    have hhi : i - 192 < (Nat.sub bi (Nat.shiftRight 192 ki) + 1) * 2 ^ ki := by
      change i - 192 < (bi - Nat.shiftRight 192 ki + 1) * 2 ^ ki
      have : (bi - Nat.shiftRight 192 ki + 1) * 2 ^ ki = (bi + 1) * 2 ^ ki - 192 := by
        rw [Nat.add_mul, Nat.sub_mul, hdiv192, Nat.add_mul]; omega
      rw [this]; omega
    have hrec := dpMinRectAux_le 5 ki (Nat.sub bi (Nat.shiftRight 192 ki)) kr br (i - 192) r p x
      hlo hhi (by omega) hr0 hr1 hrlt hp hx
    have hleft : leftShiftNat i r p x = dpMinShift (dpRaw (i - 192) r p x) := by
      unfold leftShiftNat
      have hb : Nat.blt i 192 = false := by rw [Bool.eq_false_iff]; intro h; have := Nat.blt_eq.mp h; omega
      rw [hb, if_neg Bool.false_ne_true]; rfl
    rw [hleft]
    exact dpMinShift_mono hrec
  · have hsh : Nat.shiftLeft bi ki = bi * 2 ^ ki := shiftLeft_eq_mul_pow bi ki
    have hcond : (Nat.ble ki 5 && Nat.ble kr 5 && Nat.ble 192 (Nat.shiftLeft bi ki)) = false := by
      rw [hsh, Bool.eq_false_iff]; intro h
      rw [Bool.and_eq_true, Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq, Nat.ble_eq] at h
      exact hc ⟨h.1.1, h.1.2, h.2⟩
    rw [hcond, if_neg Bool.false_ne_true]
    exact Nat.zero_le _

end Witsenhausen.Anchor.Discharge.CenterTable
