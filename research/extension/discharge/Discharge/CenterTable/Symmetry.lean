import Discharge.CenterTable.Mesh
import Discharge.CenterTable.Rows

/-! Reflection symmetry reductions (`finish_of_start`, `stepR_of_stepL`, `endR_of_endL`,
`passes_mirror`, `retained_mirror`), exact integer site-sum bridges (`outRayInt`, `inRayInt`,
`shortCumInt`, `boxLinkLb`), and analytic boundary cases (`i < 192`, `i ≥ 912`) for `D`. -/

open Set
open scoped Classical
open Witsenhausen.Anchor
open Witsenhausen.Anchor.CGrid
open Witsenhausen.Anchor.Mesh
open Witsenhausen.Anchor.Tariff

namespace Witsenhausen.Anchor.Discharge.CenterTable

/-! ### Section 1: Basic `Nat` helpers and exact reflection symmetry -/

private theorem nat_add_eq (a b : ℕ) : Nat.add a b = a + b := rfl
private theorem nat_mul_eq (a b : ℕ) : Nat.mul a b = a * b := rfl
private theorem nat_sub_eq (a b : ℕ) : Nat.sub a b = a - b := rfl
private theorem nat_div_eq (a b : ℕ) : Nat.div a b = a / b := rfl

def cornerH (x : Corner) : ℕ := Nat.mod x.val 2

theorem mirrorIdx_invol (i : Fin 1664) : mirrorIdx (mirrorIdx i) = i := by
  ext; simp only [mirrorIdx]; omega

theorem mirrorCell_invol (c : Cell) : mirrorCell (mirrorCell c) = c := by
  cases c; simp only [mirrorCell, mirrorIdx_invol]

theorem flipCorner_invol (x : Corner) : flipCorner (flipCorner x) = x := by
  fin_cases x <;> decide

theorem cornerPos_flip (x : Corner) : cornerPos (flipCorner x) = 1 - cornerPos x := by
  fin_cases x <;> decide

theorem cornerH_flip (x : Corner) : cornerH (flipCorner x) = cornerH x := by
  fin_cases x <;> decide

theorem mirrorCell_left (c : Cell) : (mirrorCell c).left = -c.right := by
  unfold mirrorCell mirrorIdx Cell.right Cell.left
  have h1 : ((1663 - c.i.val : ℕ) : ℝ) = 1663 - (c.i.val : ℝ) := by
    rw [Nat.cast_sub (by omega)]; norm_num
  dsimp only
  rw [h1]; ring

theorem mirrorCell_right (c : Cell) : (mirrorCell c).right = -c.left := by
  unfold Cell.right
  rw [mirrorCell_left]
  unfold Cell.right; ring

theorem mirrorCell_mid (c : Cell) : (mirrorCell c).mid = -c.mid := by
  unfold Cell.mid
  rw [mirrorCell_left]
  unfold Cell.right; ring

theorem mirrorCell_pos (c : Cell) (x : Corner) : (mirrorCell c).pos (flipCorner x) = -c.pos x := by
  fin_cases x <;>
    simp [Cell.pos, flipCorner, mirrorCell_left, mirrorCell_right,
      show Nat.mod 2 4 = 2 from rfl, show Nat.mod 3 4 = 3 from rfl,
      show Nat.mod 4 4 = 0 from rfl, show Nat.mod 5 4 = 1 from rfl]

theorem mirrorCell_follows {i j : Cell} (h : i.follows j) : (mirrorCell j).follows (mirrorCell i) := by
  unfold Cell.follows at h ⊢
  unfold mirrorCell mirrorIdx
  dsimp only
  omega

theorem D_w_symm (k : ℤ) (hk : k ∈ sites) : D.w (-1 - k) = D.w k := by
  obtain ⟨hlo, hhi⟩ := Finset.mem_Icc.mp hk
  have h1 : (k + 1344).toNat < 2688 := by omega
  have h2 : (-1 - k + 1344).toNat < 2688 := by omega
  unfold Table.w D
  dsimp only
  rw [dif_pos h2, dif_pos h1]
  unfold massAt
  simp only [Nat.blt_eq, nat_sub_eq]
  split_ifs with ha hb hb
  · exfalso; omega
  · exact congrArg massHalf (by omega)
  · exact congrArg massHalf (by omega)
  · exfalso; omega

theorem Mesh_x_symm (k : ℤ) : Mesh.x (-1 - k) = -Mesh.x k := by
  unfold Mesh.x; push_cast; ring

theorem Mesh_x_ne_mid (k : ℤ) (c : Cell) : Mesh.x k ≠ c.mid := by
  unfold Mesh.x Cell.mid Cell.left
  intro h
  have h2 : 2 * (k : ℝ) + 1 = 4 * (c.i.val : ℝ) - 3326 := by linarith
  have h2z : 2 * k + 1 = 4 * (c.i.val : ℤ) - 3326 := by exact_mod_cast h2
  omega

theorem rateAt_mirror (i : Fin 1664) (p : Tag) : rateAt (mirrorIdx i) p = rateAt i p := by
  unfold rateAt mirrorIdx
  dsimp only
  simp only [Nat.blt_eq, nat_sub_eq]
  split_ifs with h1 h2 h2
  · exfalso; omega
  · exact congrArg (fun n => rateHalf n p.val) (by omega)
  · exact congrArg (fun n => rateHalf n p.val) (by omega)
  · exfalso; omega

theorem D_p_mirror (c : Cell) (p : Tag) : D.p (mirrorCell c) p = D.p c p := by
  unfold Table.p D mirrorCell
  dsimp only
  rw [rateAt_mirror]

theorem D_h_mirror (c : Cell) (x : Corner) : D.h (mirrorCell c) (flipCorner x) = D.h c x := by
  fin_cases x <;> rfl

theorem D_R_eq (c : Cell) (p : Tag) (x : Corner) : D.R c p x = D.L (mirrorCell c) p (flipCorner x) :=
  rfl

theorem D_L_eq_R_mirror (c : Cell) (p : Tag) (x : Corner) :
    D.L c p x = D.R (mirrorCell c) p (flipCorner x) := by
  rw [D_R_eq, mirrorCell_invol, flipCorner_invol]

theorem price_symm (f : ℝ → ℝ) : price D.w (fun u => f (-u)) = price D.w f := by
  unfold price
  refine Finset.sum_bij (fun k _ => -1 - k) ?_ ?_ ?_ ?_
  · intro k hk
    obtain ⟨h1, h2⟩ := Finset.mem_Icc.mp hk
    dsimp only; exact Finset.mem_Icc.mpr ⟨by omega, by omega⟩
  · intro k1 _ k2 _ h; dsimp only at h; omega
  · intro k hk
    obtain ⟨h1, h2⟩ := Finset.mem_Icc.mp hk
    exact ⟨-1 - k, Finset.mem_Icc.mpr ⟨by omega, by omega⟩, by dsimp only; omega⟩
  · intro k hk
    dsimp only
    rw [weight, ← D_w_symm k hk, ← weight, Mesh_x_symm]

theorem D_outRay_mirror (c : Cell) (x : Corner) : D.outRay c x = D.inRay (mirrorCell c) (flipCorner x) := by
  unfold Table.outRay Table.inRay rightSum leftSum block
  rw [← price_symm]
  unfold price
  refine Finset.sum_congr rfl fun k _ => ?_
  congr 1; dsimp only
  have hne := Mesh_x_ne_mid k (mirrorCell c)
  have hmem : -Mesh.x k ∈ rightOf c ↔ Mesh.x k ∈ leftOf (mirrorCell c) := by
    unfold rightOf leftOf
    rw [mirrorCell_mid]
    simp only [mem_Ioi, mem_Iic]
    constructor
    · intro h; linarith
    · intro h
      rcases lt_or_eq_of_le h with hlt | heq
      · linarith
      · exfalso; rw [mirrorCell_mid] at hne; exact hne heq
  by_cases h : -Mesh.x k ∈ rightOf c
  · rw [indicator_of_mem h, indicator_of_mem (hmem.mp h)]
    have hrow : D.row (mirrorCell c).j = D.row c.j := rfl
    rw [hrow, D_h_mirror, mirrorCell_pos]
    congr 2; ring
  · rw [indicator_of_notMem h, indicator_of_notMem (mt hmem.mpr h)]

theorem D_inRay_mirror (c : Cell) (x : Corner) : D.inRay c x = D.outRay (mirrorCell c) (flipCorner x) := by
  rw [D_outRay_mirror, mirrorCell_invol, flipCorner_invol]

theorem D_short_mirror (i j : Cell) : D.short (mirrorCell j) (mirrorCell i) = D.short i j := by
  unfold Table.short
  have heq : (mirrorCell i).right - (mirrorCell j).left = j.right - i.left := by
    rw [mirrorCell_right, mirrorCell_left]; ring
  have hrow : (D.row (mirrorCell j).j).reach + (D.row (mirrorCell i).j).reach =
      (D.row i.j).reach + (D.row j.j).reach := by
    show (D.row j.j).reach + (D.row i.j).reach = _; ring
  rw [heq, hrow]

theorem D_link_mirror (i j : Cell) (x y : Corner) :
    D.link (mirrorCell j) (mirrorCell i) (flipCorner y) (flipCorner x) = D.link i j x y := by
  unfold Table.link gapSum block
  rw [← price_symm]
  unfold price
  refine Finset.sum_congr rfl fun k _ => ?_
  congr 1; dsimp only
  have hnei := Mesh_x_ne_mid k i
  have hnej := Mesh_x_ne_mid k j
  have hmem : -Mesh.x k ∈ gapOf (mirrorCell j) (mirrorCell i) ↔ Mesh.x k ∈ gapOf i j := by
    unfold gapOf
    rw [mirrorCell_mid, mirrorCell_mid]
    simp only [mem_Ioc]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨lt_of_le_of_ne (by linarith) hnei.symm, by linarith⟩
    · rintro ⟨h1, h2⟩
      exact ⟨lt_of_le_of_ne (by linarith) (fun heq => hnej (by linarith)), by linarith⟩
  by_cases h : Mesh.x k ∈ gapOf i j
  · rw [indicator_of_mem h, indicator_of_mem (hmem.mpr h), D_short_mirror, D_h_mirror, D_h_mirror,
      mirrorCell_pos, mirrorCell_pos]
    show (D.row j.j).between (D.row i.j) (D.short i j) (D.h j y) (D.h i x) (-j.pos y) (-i.pos x) (-Mesh.x k) - 0.305 = _
    unfold Tariff.between
    cases D.short i j
    · simp only [Bool.false_eq_true, ↓reduceIte]
      have h1 : -Mesh.x k - -j.pos y = j.pos y - Mesh.x k := by ring
      have h2 : -i.pos x - -Mesh.x k = Mesh.x k - i.pos x := by ring
      rw [h1, h2]; ring
    · simp only [↓reduceIte]
      have h1 : -Mesh.x k - -j.pos y = j.pos y - Mesh.x k := by ring
      have h2 : -i.pos x - -Mesh.x k = Mesh.x k - i.pos x := by ring
      rw [h1, h2, min_comm]
  · rw [indicator_of_notMem h, indicator_of_notMem (mt hmem.mp h)]

theorem D_Q_mirror (i j : Cell) (p q : Tag) (x y : Corner) :
    D.Q (mirrorCell j) (mirrorCell i) q p (flipCorner y) (flipCorner x) = D.Q i j p q x y := by
  unfold Table.Q D mirrorCell chargeAt
  dsimp only
  have hpi : rateAt (mirrorIdx j.i) q = rateAt j.i q := rateAt_mirror j.i q
  have hpj : rateAt (mirrorIdx i.i) p = rateAt i.i p := rateAt_mirror i.i p
  rw [hpi, hpj]
  have hmin : min (rateAt j.i q) (rateAt i.i p) = min (rateAt i.i p) (rateAt j.i q) := min_comm _ _
  have hmax : max (rateAt j.i q) (rateAt i.i p) = max (rateAt i.i p) (rateAt j.i q) := max_comm _ _
  have hadd : Nat.add (rateAt j.i q) (rateAt i.i p) = Nat.add (rateAt i.i p) (rateAt j.i q) := Nat.add_comm _ _
  have hcond : (Nat.ble (Nat.add (mirrorIdx j.i).val 122) (mirrorIdx i.i).val &&
      Nat.ble (Nat.sub (mirrorIdx i.i).val (mirrorIdx j.i).val) 352) =
      (Nat.ble (Nat.add i.i.val 122) j.i.val && Nat.ble (Nat.sub j.i.val i.i.val) 352) := by
    apply Bool.eq_iff_iff.mpr
    simp only [mirrorIdx, Bool.and_eq_true, Nat.ble_eq, nat_add_eq, nat_sub_eq]
    have hi := i.i.isLt; have hj := j.i.isLt
    omega
  have hdel : Nat.sub (mirrorIdx i.i).val (mirrorIdx j.i).val = Nat.sub j.i.val i.i.val := by
    simp only [mirrorIdx, nat_sub_eq]
    by_cases hle : i.i.val ≤ j.i.val <;> omega
  have hz : Nat.sub (Nat.add 1 (cornerPos (flipCorner x))) (cornerPos (flipCorner y)) =
      Nat.sub (Nat.add 1 (cornerPos y)) (cornerPos x) := by
    fin_cases x <;> fin_cases y <;> decide
  rw [hcond, hmin, hmax, hadd, hdel, hz]

/-! ### Section 2: Master symmetry reductions -/

theorem finish_of_start
    (hstart : ∀ i p x, D.L i p x ≤ D.inRay i x - D.p i p * D.h i x) :
    ∀ i p x, D.R i p x ≤ D.outRay i x - D.p i p * D.h i x := by
  intro i p x
  rw [D_R_eq, D_outRay_mirror, ← D_p_mirror, ← D_h_mirror]
  exact hstart (mirrorCell i) p (flipCorner x)

theorem stepR_of_stepL
    (hstepL : ∀ i j : Cell, i.follows j → ∀ q, ∃ p, ∀ x y,
      D.L j q y ≤ D.L i p x + D.link i j x y + D.Q i j p q x y - D.p j q * D.h j y) :
    ∀ i j : Cell, i.follows j → ∀ p, ∃ q, ∀ y x,
      D.R i p x ≤ D.R j q y + D.link i j x y + D.Q i j p q x y - D.p i p * D.h i x := by
  intro i j hfol p
  obtain ⟨q, hq⟩ := hstepL (mirrorCell j) (mirrorCell i) (mirrorCell_follows hfol) p
  refine ⟨q, fun y x => ?_⟩
  have h := hq (flipCorner y) (flipCorner x)
  rw [D_link_mirror, D_Q_mirror, D_p_mirror, D_h_mirror, ← D_R_eq, ← D_R_eq] at h
  exact h

theorem endR_of_endL
    (hendL : ∀ i : Cell, i.left < 2.5 → ∃ p, ∀ x, 0.166923 - baseline ≤ D.L i p x + D.outRay i x) :
    ∀ i : Cell, -2.5 < i.right → ∃ p, ∀ x, 0.166923 - baseline ≤ D.R i p x + D.inRay i x := by
  intro i hi
  have hml : (mirrorCell i).left < 2.5 := by rw [mirrorCell_left]; linarith
  obtain ⟨p, hp⟩ := hendL (mirrorCell i) hml
  refine ⟨p, fun x => ?_⟩
  rw [D_R_eq, D_inRay_mirror]
  exact hp (flipCorner x)

theorem passes_mirror {i j : Cell} (h : Passes D i j) : Passes D (mirrorCell j) (mirrorCell i) := by
  intro q p
  obtain ⟨x, y, hxy⟩ := h p q
  refine ⟨flipCorner y, flipCorner x, ?_⟩
  rw [← D_R_eq, ← D_L_eq_R_mirror, D_link_mirror, D_Q_mirror]
  linarith

theorem retained_mirror {i j : Cell} (h : RetainedPair D (mirrorCell j) (mirrorCell i)) :
    RetainedPair D i j := by
  have hd : (mirrorCell i).left - (mirrorCell j).right = j.left - i.right := by
    rw [mirrorCell_left, mirrorCell_right]; ring
  have hD : (mirrorCell i).right - (mirrorCell j).left = j.right - i.left := by
    rw [mirrorCell_left, mirrorCell_right]; ring
  have hml : (mirrorCell j).left = -j.right := mirrorCell_left j
  have hmr : -(mirrorCell i).right = i.left := by rw [mirrorCell_right]; ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [← hd]; exact h.least
  · rw [← hD]; exact h.most
  · simpa only [max_comm] using h.small
  · rw [← hD]; simpa only [max_comm] using h.nearest
  · have hr := h.right
    rw [hd, hD, hmr] at hr
    exact hr
  · have hl := h.left
    rw [hd, hD, hml] at hl
    exact hl

/-! ### Section 3: Pure-`Nat` exact site-sum definitions & soundness -/

def massAtNat (m : ℕ) : ℕ :=
  if Nat.blt m 1344 then massHalf (Nat.sub 1343 m)
  else if Nat.blt m 2688 then massHalf (Nat.sub m 1344)
  else 0

def siteMassShift (n : ℕ) : ℕ :=
  if Nat.ble 319 n then massAtNat (Nat.sub n 319) else 0

theorem siteMassShift_eq (n : ℕ) :
    (siteMassShift n : ℝ) / 2 ^ 29 =
      if (n : ℤ) - 1663 ∈ sites then weight D.w ((n : ℤ) - 1663) else 0 := by
  unfold siteMassShift massAtNat weight Table.w D
  dsimp only
  simp only [Nat.ble_eq, Nat.blt_eq, nat_sub_eq, sites, Finset.mem_Icc]
  by_cases hmem : -1344 ≤ (n : ℤ) - 1663 ∧ (n : ℤ) - 1663 ≤ 1343
  · rw [if_pos hmem, if_pos (by omega)]
    have hlt2688 : n - 319 < 2688 := by omega
    have hto : ((n : ℤ) - 1663 + 1344).toNat = n - 319 := by omega
    rw [dif_pos (by omega)]
    simp only [massAt, Nat.blt_eq, nat_sub_eq, hto]
    by_cases h1344 : n - 319 < 1344
    · rw [if_pos h1344, if_pos h1344]
    · rw [if_neg h1344, if_pos hlt2688, if_neg h1344]
  · rw [if_neg hmem]
    by_cases h1 : 319 ≤ n
    · rw [if_pos h1]
      have hge : ¬(n - 319 < 2688) := by omega
      have hge2 : ¬(n - 319 < 1344) := by omega
      rw [if_neg hge2, if_neg hge]; norm_num
    · rw [if_neg h1]; norm_num

def rowSpecNat (r : ℕ) : RowSpec :=
  if h : r < 29 then rowSpecs ⟨r, h⟩ else rowSpecs ⟨28, by decide⟩

def rowLoM (r : ℕ) : ℕ := (rowSpecNat r).loM
def rowHiM (r : ℕ) : ℕ := (rowSpecNat r).hiM
def rowQU (r : ℕ) : ℕ := (rowSpecNat r).qU
def rowReach128 (r : ℕ) : ℕ := (rowSpecNat r).reach128
def rowBrU (r : ℕ) : ℕ := (rowSpecNat r).brU

def rowH (r hl : ℕ) : ℕ :=
  if Nat.beq hl 0 then rowLoM r else rowHiM r

theorem rowSpecNat_eq (j : Fin 29) : rowSpecNat j.val = rowSpecs j := by
  unfold rowSpecNat; rw [dif_pos j.isLt]

theorem D_h_eq_rowH (c : Cell) (x : Corner) :
    D.h c x = (rowH c.j.val (cornerH x) : ℝ) / 1000 := by
  fin_cases x <;>
    simp [Table.h, D, rowTariff, rowH, rowLoM, rowHiM, cornerH, rowSpecNat_eq]

theorem rowReach128_le_690 (j : Fin 29) : rowReach128 j.val ≤ 690 := by
  have h : (List.range 29).all (fun r => Nat.ble (rowReach128 r) 690) = true := by decide +kernel
  exact Nat.ble_eq.mp (List.all_eq_true.mp h j.val (List.mem_range.mpr j.isLt))

theorem rowLoM_mono {r1 r2 : ℕ} (h1 : r1 ≤ r2) (h2 : r2 < 29) : rowLoM r1 ≤ rowLoM r2 := by
  have h : (List.range 28).all (fun r => Nat.ble (rowLoM r) (rowLoM (r + 1))) = true := by decide +kernel
  have hstep : ∀ k < 28, rowLoM k ≤ rowLoM (k + 1) := fun k hk =>
    Nat.ble_eq.mp (List.all_eq_true.mp h k (List.mem_range.mpr hk))
  induction h1 with
  | refl => exact le_rfl
  | @step m hm ih => exact (ih (by omega)).trans (hstep m (by omega))

theorem rowQU_antitone {r1 r2 : ℕ} (h1 : r1 ≤ r2) (h2 : r2 < 29) : rowQU r2 ≤ rowQU r1 := by
  have h : (List.range 28).all (fun r => Nat.ble (rowQU (r + 1)) (rowQU r)) = true := by decide +kernel
  have hstep : ∀ k < 28, rowQU (k + 1) ≤ rowQU k := fun k hk =>
    Nat.ble_eq.mp (List.all_eq_true.mp h k (List.mem_range.mpr hk))
  induction h1 with
  | refl => exact le_rfl
  | @step m hm ih => exact (hstep m (by omega)).trans (ih (by omega))

theorem rowReach128_antitone {r1 r2 : ℕ} (h1 : r1 ≤ r2) (h2 : r2 < 29) :
    rowReach128 r2 ≤ rowReach128 r1 := by
  have h : (List.range 28).all (fun r => Nat.ble (rowReach128 (r + 1)) (rowReach128 r)) = true := by
    decide +kernel
  have hstep : ∀ k < 28, rowReach128 (k + 1) ≤ rowReach128 k := fun k hk =>
    Nat.ble_eq.mp (List.all_eq_true.mp h k (List.mem_range.mpr hk))
  induction h1 with
  | refl => exact le_rfl
  | @step m hm ih => exact (hstep m (by omega)).trans (ih (by omega))

/-- Shifted curve value `min(480000*16384, hm*16384000 + qU*x^2) ≥ 0` (= `(near h t) * 10^6 * 128^2`). -/
def xSqNat (a s : ℕ) : ℕ :=
  let x := if Nat.beq a 0 then Nat.add 3 (Nat.mul 2 s)
           else if Nat.beq s 0 then 1 else Nat.sub (Nat.mul 2 s) 1
  Nat.mul x x

def curveZPos (a r hl s : ℕ) : ℕ :=
  min 7864320000 (Nat.add (Nat.mul (rowH r hl) 16384000) (Nat.mul (rowQU r) (xSqNat a s)))

/-- Shifted ray value `= (ray h t) * 10^6 * 128^2 ≥ 0`. -/
def rayZPos (a r hl s : ℕ) : ℕ :=
  let rad := Nat.sub (rowReach128 r) 4
  let rm := if Nat.beq a 0 then Nat.sub rad (Nat.add 3 (Nat.mul 2 s))
            else if Nat.beq s 0 then Nat.add rad 1
            else Nat.sub rad (Nat.sub (Nat.mul 2 s) 1)
  min (curveZPos a r hl s) (Nat.add 4997120000 (Nat.mul 40000 (Nat.mul rm rm)))

/-- Pure-`Nat` tail-recursive accumulator for `outRay`: sums over `s ∈ [0, n)` returning `(sumPos, sumMass)`. -/
def outRayLoop (twoI a r hl : ℕ) : ℕ → ℕ → ℕ → ℕ × ℕ
  | 0, accP, accM => (accP, accM)
  | s + 1, accP, accM =>
    let w := siteMassShift (Nat.add twoI s)
    if Nat.beq w 0 then outRayLoop twoI a r hl s accP accM
    else outRayLoop twoI a r hl s
      (Nat.add accP (Nat.mul w (rayZPos a r hl s)))
      (Nat.add accM w)

def outRayInt (i a r hl : ℕ) : ℤ :=
  let nSteps := Nat.div (Nat.add (rowReach128 r) 2) 2
  let p := outRayLoop (Nat.mul 2 i) a r hl nSteps 0 0
  ((p.1 : ℤ) - 4997120000 * (p.2 : ℤ)) / 1000000

def inRayInt (i a r hl : ℕ) : ℤ :=
  outRayInt (Nat.sub 1663 i) (Nat.sub 1 a) r hl

/-- Pure-`Nat` tail-recursive accumulator for `shortCum`: sums `curveZPos` over `s ∈ [0, len)`. -/
def shortCumLoop (twoI a r hl : ℕ) : ℕ → ℕ → ℕ → ℕ × ℕ
  | 0, accP, accM => (accP, accM)
  | s + 1, accP, accM =>
    let w := siteMassShift (Nat.add twoI s)
    if Nat.beq w 0 then shortCumLoop twoI a r hl s accP accM
    else shortCumLoop twoI a r hl s
      (Nat.add accP (Nat.mul w (curveZPos a r hl s)))
      (Nat.add accM w)

def shortCumInt (i a r hl len : ℕ) : ℤ :=
  let p := shortCumLoop (Nat.mul 2 i) a r hl len 0 0
  ((p.1 : ℤ) - 4997120000 * (p.2 : ℤ)) / 1000000

private theorem outRayLoop_spec (twoI a r hl : ℕ) :
    ∀ n accP accM,
      outRayLoop twoI a r hl n accP accM =
        (accP + ∑ s ∈ Finset.range n, siteMassShift (twoI + s) * rayZPos a r hl s,
         accM + ∑ s ∈ Finset.range n, siteMassShift (twoI + s)) := by
  intro n
  induction n with
  | zero => intro accP accM; simp [outRayLoop]
  | succ m ih =>
    intro accP accM
    unfold outRayLoop
    dsimp only
    rw [Finset.sum_range_succ, Finset.sum_range_succ]
    by_cases hw : siteMassShift (twoI + m) = 0
    · have hb : Nat.beq (siteMassShift (Nat.add twoI m)) 0 = true := Nat.beq_eq.mpr hw
      rw [if_pos hb, ih, hw]; simp
    · have hb : Nat.beq (siteMassShift (Nat.add twoI m)) 0 = false := by
        rw [Bool.eq_false_iff]; intro h; exact hw (Nat.beq_eq.mp h)
      rw [hb, if_neg Bool.false_ne_true, ih]
      simp only [nat_add_eq, nat_mul_eq]
      exact Prod.ext (by ring) (by ring)

private theorem shortCumLoop_spec (twoI a r hl : ℕ) :
    ∀ n accP accM,
      shortCumLoop twoI a r hl n accP accM =
        (accP + ∑ s ∈ Finset.range n, siteMassShift (twoI + s) * curveZPos a r hl s,
         accM + ∑ s ∈ Finset.range n, siteMassShift (twoI + s)) := by
  intro n
  induction n with
  | zero => intro accP accM; simp [shortCumLoop]
  | succ m ih =>
    intro accP accM
    unfold shortCumLoop
    dsimp only
    rw [Finset.sum_range_succ, Finset.sum_range_succ]
    by_cases hw : siteMassShift (twoI + m) = 0
    · have hb : Nat.beq (siteMassShift (Nat.add twoI m)) 0 = true := Nat.beq_eq.mpr hw
      rw [if_pos hb, ih, hw]; simp
    · have hb : Nat.beq (siteMassShift (Nat.add twoI m)) 0 = false := by
        rw [Bool.eq_false_iff]; intro h; exact hw (Nat.beq_eq.mp h)
      rw [hb, if_neg Bool.false_ne_true, ih]
      simp only [nat_add_eq, nat_mul_eq]
      exact Prod.ext (by ring) (by ring)

private theorem cell_dist_eq (c : Cell) (x : Corner) (s : ℕ) :
    Mesh.x ((2 * c.i.val + s : ℕ) - 1663) - c.pos x =
      ((if cornerPos x = 0 then (3 : ℤ) + 2 * s else -1 + 2 * s) : ℝ) / 128 := by
  have hpos : c.pos x = ((c.i.val : ℝ) - 832) / 32 + (cornerPos x : ℝ) / 32 := by
    fin_cases x <;> dsimp [Cell.pos, Cell.right, Cell.left, cornerPos] <;>
      simp only [nat_div_eq] <;> norm_num
  rw [hpos, Mesh.x]
  fin_cases x <;> simp [cornerPos, nat_div_eq] <;> ring

private theorem curveZPos_eq (c : Cell) (x : Corner) (s : ℕ) :
    (D.row c.j).near (D.h c x) (Mesh.x ((2 * c.i.val + s : ℕ) - 1663) - c.pos x) =
      (curveZPos (cornerPos x) c.j.val (cornerH x) s : ℝ) / (1000000 * 16384) := by
  rw [cell_dist_eq, D_h_eq_rowH]
  unfold Tariff.near curveZPos
  show min 0.48 ((rowH c.j.val (cornerH x) : ℝ) / 1000 +
      ((rowSpecs c.j).qU : ℝ) / 1000000 *
        (((if cornerPos x = 0 then (3 : ℤ) + 2 * s else -1 + 2 * s) : ℝ) / 128) ^ 2) = _
  have hq : rowQU c.j.val = (rowSpecs c.j).qU := by unfold rowQU; rw [rowSpecNat_eq]
  have hxsq : ((xSqNat (cornerPos x) s : ℕ) : ℝ) =
      ((if cornerPos x = 0 then (3 : ℤ) + 2 * s else -1 + 2 * s) : ℝ) ^ 2 := by
    unfold xSqNat
    simp only [Nat.beq_eq, nat_add_eq, nat_mul_eq, nat_sub_eq]
    by_cases ha : cornerPos x = 0
    · rw [if_pos ha, if_pos ha]; push_cast; ring
    · rw [if_neg ha, if_neg ha]
      cases s with
      | zero => simp
      | succ m =>
        simp only [Nat.succ_ne_zero, ↓reduceIte]
        rw [Nat.cast_mul, Nat.cast_sub (by omega)]; push_cast; ring
  rw [hq]
  simp only [nat_add_eq, nat_mul_eq, Nat.cast_min, Nat.cast_add, Nat.cast_mul, hxsq]
  rw [← min_div_div_right (by norm_num : (0 : ℝ) ≤ 1000000 * 16384)]
  congr 1
  · norm_num
  · push_cast; ring

private theorem rayZPos_eq (c : Cell) (x : Corner) (s : ℕ) :
    (D.row c.j).ray (D.h c x) (Mesh.x ((2 * c.i.val + s : ℕ) - 1663) - c.pos x) =
      (rayZPos (cornerPos x) c.j.val (cornerH x) s : ℝ) / (1000000 * 16384) := by
  unfold Tariff.ray rayZPos
  rw [curveZPos_eq]
  have hr : rowReach128 c.j.val = (rowSpecs c.j).reach128 := by
    unfold rowReach128; rw [rowSpecNat_eq]
  have hrad_ge4 : 4 ≤ rowReach128 c.j.val := by
    have hv := (rows_valid c.j).range.1
    have hv' : (3 + 1 / 32 : ℝ) ≤ ((rowReach128 c.j.val : ℕ) : ℝ) / 128 := by
      rw [hr]; exact hv
    have : (4 : ℝ) ≤ rowReach128 c.j.val := by linarith
    exact_mod_cast this
  rw [cell_dist_eq]
  set rad := Nat.sub (rowReach128 c.j.val) 4
  have hrad_real : (D.row c.j).radius = (rad : ℝ) / 128 := by
    unfold Tariff.radius D rowTariff
    dsimp only
    rw [← hr]
    change (rowReach128 c.j.val : ℝ) / 128 - 1 / 32 = ((rowReach128 c.j.val - 4 : ℕ) : ℝ) / 128
    rw [Nat.cast_sub hrad_ge4]; push_cast; ring
  rw [hrad_real]
  set rm := if Nat.beq (cornerPos x) 0 then Nat.sub rad (Nat.add 3 (Nat.mul 2 s))
            else if Nat.beq s 0 then Nat.add rad 1
            else Nat.sub rad (Nat.sub (Nat.mul 2 s) 1)
  have hrm : max ((rad : ℝ) / 128 - ((if cornerPos x = 0 then (3 : ℤ) + 2 * s else -1 + 2 * s) : ℝ) / 128) 0 =
      (rm : ℝ) / 128 := by
    unfold rm
    simp only [Nat.beq_eq, nat_add_eq, nat_mul_eq, nat_sub_eq]
    by_cases ha : cornerPos x = 0
    · rw [if_pos ha, if_pos ha]
      rcases le_or_gt (3 + 2 * s) rad with hle | hlt
      · have hler : ((3 + 2 * s : ℕ) : ℝ) ≤ rad := by exact_mod_cast hle
        rw [Nat.cast_sub hle, max_eq_left (by push_cast at hler ⊢; linarith)]
        push_cast; ring
      · have hltr : (rad : ℝ) < ((3 + 2 * s : ℕ) : ℝ) := by exact_mod_cast hlt
        rw [Nat.sub_eq_zero_of_le hlt.le, max_eq_right (by push_cast at hltr ⊢; linarith)]
        simp
    · rw [if_neg ha, if_neg ha]
      cases s with
      | zero =>
        simp only [↓reduceIte, Nat.cast_zero, mul_zero, add_zero]
        have hrad_nn : (0 : ℝ) ≤ (rad : ℝ) / 128 - (-1 : ℝ) / 128 := by
          have : (0 : ℝ) ≤ rad := Nat.cast_nonneg rad; linarith
        rw [max_eq_left hrad_nn]; push_cast; ring
      | succ m =>
        simp only [Nat.succ_ne_zero, ↓reduceIte]
        rcases le_or_gt (2 * (m + 1) - 1) rad with hle | hlt
        · have hler : ((2 * (m + 1) - 1 : ℕ) : ℝ) ≤ rad := by exact_mod_cast hle
          rw [Nat.cast_sub hle, Nat.cast_sub (by omega)]
          rw [Nat.cast_sub (by omega)] at hler
          push_cast at hler ⊢
          rw [max_eq_left (by linarith)]; ring
        · have hltr : (rad : ℝ) < ((2 * (m + 1) - 1 : ℕ) : ℝ) := by exact_mod_cast hlt
          rw [Nat.cast_sub (by omega)] at hltr
          push_cast at hltr
          rw [Nat.sub_eq_zero_of_le hlt.le, max_eq_right (by push_cast; linarith)]
          simp
  rw [hrm]
  change min _ _ =
    ((min (curveZPos (cornerPos x) c.j.val (cornerH x) s) (4997120000 + 40000 * (rm * rm)) : ℕ) : ℝ) /
      (1000000 * 16384)
  rw [Nat.cast_min, ← min_div_div_right (by norm_num : (0 : ℝ) ≤ 1000000 * 16384)]
  congr 1
  push_cast; ring

private theorem int_ediv_le_div (z : ℤ) : ((z / 1000000 : ℤ) : ℝ) ≤ (z : ℝ) / 1000000 := by
  have h : (z / 1000000) * 1000000 ≤ z := by omega
  have hr : ((z / 1000000 : ℤ) : ℝ) * 1000000 ≤ (z : ℝ) := by exact_mod_cast h
  linarith

theorem outRayInt_le (c : Cell) (x : Corner) :
    (outRayInt c.i.val (cornerPos x) c.j.val (cornerH x) : ℝ) / 2 ^ 43 ≤ D.outRay c x := by
  set nSteps := Nat.div (Nat.add (rowReach128 c.j.val) 2) 2
  have hloop := outRayLoop_spec (2 * c.i.val) (cornerPos x) c.j.val (cornerH x) nSteps 0 0
  have hout_eq : outRayInt c.i.val (cornerPos x) c.j.val (cornerH x) =
      (((∑ s ∈ Finset.range nSteps, siteMassShift (2 * c.i.val + s) * rayZPos (cornerPos x) c.j.val (cornerH x) s : ℕ) : ℤ) -
        4997120000 * ((∑ s ∈ Finset.range nSteps, siteMassShift (2 * c.i.val + s) : ℕ) : ℤ)) / 1000000 := by
    unfold outRayInt
    show (((outRayLoop (2 * c.i.val) (cornerPos x) c.j.val (cornerH x) nSteps 0 0).1 : ℤ) -
        4997120000 * ((outRayLoop (2 * c.i.val) (cornerPos x) c.j.val (cornerH x) nSteps 0 0).2 : ℤ)) / 1000000 = _
    rw [hloop]; simp
  rw [hout_eq]
  refine (div_le_div_of_nonneg_right (int_ediv_le_div _) (by positivity)).trans (le_of_eq ?_)
  -- Show the exact real sum equals `D.outRay c x`!
  have hsum_eq :
      ((((∑ s ∈ Finset.range nSteps, siteMassShift (2 * c.i.val + s) * rayZPos (cornerPos x) c.j.val (cornerH x) s : ℕ) : ℤ) -
          4997120000 * ((∑ s ∈ Finset.range nSteps, siteMassShift (2 * c.i.val + s) : ℕ) : ℤ) : ℤ) : ℝ) /
        1000000 / 2 ^ 43 =
      ∑ s ∈ Finset.range nSteps,
        ((siteMassShift (2 * c.i.val + s) : ℝ) / 2 ^ 29) *
          ((D.row c.j).ray (D.h c x) (Mesh.x ((2 * c.i.val + s : ℕ) - 1663) - c.pos x) - 0.305) := by
    rw [Int.cast_sub, Int.cast_mul, Int.cast_natCast, Int.cast_natCast, Nat.cast_sum, Nat.cast_sum]
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib, Finset.sum_div, Finset.sum_div]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [Nat.cast_mul, rayZPos_eq]; norm_num; ring
  rw [hsum_eq]
  -- Compare with `D.outRay c x = ∑ k ∈ sites, weight D.w k * (rightOf c).indicator (ray - 0.305) (Mesh.x k)`
  unfold Table.outRay rightSum block price
  have hplateau : ∀ k ∈ sites, Mesh.x k ∈ rightOf c →
      ¬((k + 1663 - 2 * (c.i.val : ℤ)) < (nSteps : ℤ)) →
      (D.row c.j).ray (D.h c x) (Mesh.x k - c.pos x) - 0.305 = 0 := by
    intro k _ hk hge
    have hv := rows_valid c.j
    have hrad_eq : (D.row c.j).radius = ((rowReach128 c.j.val : ℝ) - 4) / 128 := by
      unfold Tariff.radius D rowTariff rowReach128
      rw [rowSpecNat_eq]; dsimp only; ring
    have hpos_le : c.pos x ≤ c.right := (c.pos_mem x).2
    have hdist : (D.row c.j).radius ≤ Mesh.x k - c.pos x := by
      rw [hrad_eq]
      have hge' : (nSteps : ℤ) ≤ k + 1663 - 2 * (c.i.val : ℤ) := by omega
      have h2n : (rowReach128 c.j.val : ℤ) + 1 ≤ 2 * (nSteps : ℤ) := by
        unfold nSteps; simp only [nat_add_eq, nat_div_eq]; omega
      have hk_ge : (rowReach128 c.j.val : ℝ) + 1 ≤ 2 * ((k : ℝ) + 1663 - 2 * (c.i.val : ℝ)) := by
        exact_mod_cast (show (rowReach128 c.j.val : ℤ) + 1 ≤ 2 * (k + 1663 - 2 * (c.i.val : ℤ)) by omega)
      have hcr : c.right = ((c.i.val : ℝ) - 832) / 32 + 1 / 32 := rfl
      unfold Mesh.x
      linarith
    rw [hv.plateau (D.h_mem c hv x) hdist, sub_self]
  -- Reindex both sides to `sites ∩ {k | 2*i - 1663 ≤ k < 2*i - 1663 + nSteps}`
  have h_s_mem : ∀ s ∈ Finset.range nSteps,
      (siteMassShift (2 * c.i.val + s) : ℝ) / 2 ^ 29 =
        if ((2 * c.i.val + s : ℕ) : ℤ) - 1663 ∈ sites then weight D.w (((2 * c.i.val + s : ℕ) : ℤ) - 1663) else 0 :=
    fun s _ => siteMassShift_eq _
  have hrew : ∑ s ∈ Finset.range nSteps,
        ((siteMassShift (2 * c.i.val + s) : ℝ) / 2 ^ 29) *
          ((D.row c.j).ray (D.h c x) (Mesh.x ((2 * c.i.val + s : ℕ) - 1663) - c.pos x) - 0.305) =
      ∑ s ∈ (Finset.range nSteps).filter (fun s => ((2 * c.i.val + s : ℕ) : ℤ) - 1663 ∈ sites),
        weight D.w (((2 * c.i.val + s : ℕ) : ℤ) - 1663) *
          ((D.row c.j).ray (D.h c x) (Mesh.x ((2 * c.i.val + s : ℕ) - 1663) - c.pos x) - 0.305) := by
    rw [Finset.sum_filter]
    refine Finset.sum_congr rfl fun s hs => ?_
    rw [h_s_mem s hs, ite_mul, zero_mul]
  rw [hrew]
  -- Now compare with `sites` filtered to `k ∈ rightOf c ∧ k < 2*i - 1663 + nSteps`
  symm
  rw [← Finset.sum_filter_add_sum_filter_not sites (fun k => Mesh.x k ∈ rightOf c ∧ k + 1663 - 2 * (c.i.val : ℤ) < nSteps)]
  have hzero : ∑ k ∈ sites.filter (fun k => ¬(Mesh.x k ∈ rightOf c ∧ k + 1663 - 2 * (c.i.val : ℤ) < nSteps)),
      weight D.w k * (rightOf c).indicator (fun u => (D.row c.j).ray (D.h c x) (u - c.pos x) - 0.305) (Mesh.x k) = 0 := by
    refine Finset.sum_eq_zero fun k hk => ?_
    obtain ⟨hks, hnot⟩ := Finset.mem_filter.mp hk
    by_cases hrc : Mesh.x k ∈ rightOf c
    · rw [indicator_of_mem hrc]
      have hge : ¬(k + 1663 - 2 * (c.i.val : ℤ) < nSteps) := fun hlt => hnot ⟨hrc, hlt⟩
      rw [hplateau k hks hrc hge, mul_zero]
    · rw [indicator_of_notMem hrc, mul_zero]
  rw [hzero, add_zero]
  refine Finset.sum_bij (fun k _ => (k + 1663 - 2 * (c.i.val : ℤ)).toNat) ?_ ?_ ?_ ?_
  · intro k hk
    dsimp only
    obtain ⟨hks, hrc, hlt⟩ := Finset.mem_filter.mp hk
    have hgt : 2 * (c.i.val : ℤ) - 1663 ≤ k := by
      unfold rightOf Cell.mid Cell.left Mesh.x at hrc
      simp only [mem_Ioi] at hrc
      have : (4 * (c.i.val : ℝ) - 3326) < 2 * (k : ℝ) + 1 := by linarith
      have : 4 * (c.i.val : ℤ) - 3326 < 2 * k + 1 := by exact_mod_cast this
      omega
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), ?_⟩
    have heq : ((2 * c.i.val + (k + 1663 - 2 * (c.i.val : ℤ)).toNat : ℕ) : ℤ) - 1663 = k := by omega
    rw [heq]; exact hks
  · intro k1 hk1 k2 hk2 heq
    dsimp only at heq
    obtain ⟨_, hrc1, _⟩ := Finset.mem_filter.mp hk1
    obtain ⟨_, hrc2, _⟩ := Finset.mem_filter.mp hk2
    have hgt1 : 2 * (c.i.val : ℤ) - 1663 ≤ k1 := by
      unfold rightOf Cell.mid Cell.left Mesh.x at hrc1; simp only [mem_Ioi] at hrc1
      have : 4 * (c.i.val : ℤ) - 3326 < 2 * k1 + 1 := by exact_mod_cast (show (4 * (c.i.val : ℝ) - 3326) < 2 * (k1 : ℝ) + 1 by linarith)
      omega
    have hgt2 : 2 * (c.i.val : ℤ) - 1663 ≤ k2 := by
      unfold rightOf Cell.mid Cell.left Mesh.x at hrc2; simp only [mem_Ioi] at hrc2
      have : 4 * (c.i.val : ℤ) - 3326 < 2 * k2 + 1 := by exact_mod_cast (show (4 * (c.i.val : ℝ) - 3326) < 2 * (k2 : ℝ) + 1 by linarith)
      omega
    omega
  · intro s hs
    obtain ⟨hsr, hks⟩ := Finset.mem_filter.mp hs
    have hlt := Finset.mem_range.mp hsr
    refine ⟨((2 * c.i.val + s : ℕ) : ℤ) - 1663, Finset.mem_filter.mpr ⟨hks, ?_, by omega⟩, by dsimp only; omega⟩
    unfold rightOf Cell.mid Cell.left Mesh.x
    have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
    simp only [mem_Ioi]; push_cast; linarith
  · intro k hk
    dsimp only
    obtain ⟨_, hrc, _⟩ := Finset.mem_filter.mp hk
    have hgt : 2 * (c.i.val : ℤ) - 1663 ≤ k := by
      unfold rightOf Cell.mid Cell.left Mesh.x at hrc; simp only [mem_Ioi] at hrc
      have : 4 * (c.i.val : ℤ) - 3326 < 2 * k + 1 := by exact_mod_cast (show (4 * (c.i.val : ℝ) - 3326) < 2 * (k : ℝ) + 1 by linarith)
      omega
    have heq : ((2 * c.i.val + (k + 1663 - 2 * (c.i.val : ℤ)).toNat : ℕ) : ℤ) - 1663 = k := by omega
    rw [indicator_of_mem hrc, heq]

theorem inRayInt_le (c : Cell) (x : Corner) :
    (inRayInt c.i.val (cornerPos x) c.j.val (cornerH x) : ℝ) / 2 ^ 43 ≤ D.inRay c x := by
  rw [D_inRay_mirror]
  have h := outRayInt_le (mirrorCell c) (flipCorner x)
  unfold inRayInt
  simpa only [mirrorCell, mirrorIdx, cornerPos_flip, cornerH_flip, nat_sub_eq] using h

/-! ### Section 4: `D.link` exact long-gap separation & short-gap split -/

theorem D_short_iff (i j : Cell) :
    D.short i j = true ↔ 4 * (j.i.val - i.i.val + 1) ≤ rowReach128 i.j.val + rowReach128 j.j.val := by
  by_cases hle : i.i.val ≤ j.i.val
  · unfold Table.short Cell.right Cell.left D rowTariff rowReach128
    rw [rowSpecNat_eq, rowSpecNat_eq]
    simp only [decide_eq_true_eq]
    have hsub : ((j.i.val - i.i.val + 1 : ℕ) : ℝ) = (j.i.val : ℝ) - i.i.val + 1 := by
      rw [Nat.cast_add, Nat.cast_sub hle]; norm_num
    constructor
    · intro h
      have hr : 4 * ((j.i.val - i.i.val + 1 : ℕ) : ℝ) ≤ (rowSpecs i.j).reach128 + (rowSpecs j.j).reach128 := by
        rw [hsub]; linarith
      exact_mod_cast hr
    · intro h
      have hr : 4 * ((j.i.val - i.i.val + 1 : ℕ) : ℝ) ≤ (rowSpecs i.j).reach128 + (rowSpecs j.j).reach128 := by
        exact_mod_cast h
      rw [hsub] at hr; linarith
  · -- Only used when i.follows j, so wait: for i > j, LHS is always true and RHS is 4 ≤ reach+reach (true!)
    unfold Table.short Cell.right Cell.left D rowTariff rowReach128
    rw [rowSpecNat_eq, rowSpecNat_eq]
    simp only [decide_eq_true_eq]
    have hge1 : 4 ≤ (rowSpecs i.j).reach128 := by
      have hv := (rows_valid i.j).range.1
      have : (4 : ℝ) ≤ (rowSpecs i.j).reach128 := by
        change (3 + 1 / 32 : ℝ) ≤ ((rowSpecs i.j).reach128 : ℝ) / 128 at hv; linarith
      exact_mod_cast this
    have hsub0 : j.i.val - i.i.val = 0 := by omega
    have hjle : (j.i.val : ℝ) + 1 ≤ i.i.val := by exact_mod_cast (show j.i.val + 1 ≤ i.i.val by omega)
    constructor
    · intro _; omega
    · intro _
      have hr1 : (0 : ℝ) ≤ (rowSpecs i.j).reach128 := by positivity
      have hr2 : (0 : ℝ) ≤ (rowSpecs j.j).reach128 := by positivity
      linarith

theorem D_short_of_gt_368 {i j : Cell} (h : 368 < j.i.val - i.i.val) : D.short i j = false := by
  rw [Bool.eq_false_iff]; intro hs
  have hle := (D_short_iff i j).mp hs
  have h1 := rowReach128_le_690 i.j
  have h2 := rowReach128_le_690 j.j
  omega

theorem D_link_long_eq {i j : Cell} (hfol : i.follows j) (hlong : D.short i j = false)
    (x y : Corner) : D.link i j x y = D.outRay i x + D.inRay j y := by
  have hsep := Table.separate hlong
  have hvi := rows_valid i.j
  have hvj := rows_valid j.j
  unfold Table.link Table.outRay Table.inRay gapSum rightSum leftSum block
  rw [← price_add]
  unfold price
  refine Finset.sum_congr rfl fun k _ => ?_
  congr 1; dsimp only
  have hmi : i.mid ≤ j.mid := Cell.mid_order hfol
  have hne_i := Mesh_x_ne_mid k i
  have hne_j := Mesh_x_ne_mid k j
  by_cases h1 : Mesh.x k ≤ i.mid
  · have hnot_gap : Mesh.x k ∉ gapOf i j := by unfold gapOf; simp [h1]
    have hnot_r : Mesh.x k ∉ rightOf i := by unfold rightOf; simp [h1]
    have hmem_l : Mesh.x k ∈ leftOf j := by unfold leftOf; exact h1.trans hmi
    rw [indicator_of_notMem hnot_gap, indicator_of_notMem hnot_r, indicator_of_mem hmem_l, zero_add]
    have hdist : (D.row j.j).radius ≤ j.pos y - Mesh.x k := by
      have hi1 : i.mid ≤ i.right := by unfold Cell.mid Cell.right; linarith
      have hj1 : j.left ≤ j.pos y := (j.pos_mem y).1
      have hri : 0 ≤ (D.row i.j).radius := by linarith [hvi.radius_ge]
      linarith
    rw [hvj.plateau (D.h_mem j hvj y) hdist, sub_self]
  · push_neg at h1
    by_cases h2 : Mesh.x k ≤ j.mid
    · have hmem_gap : Mesh.x k ∈ gapOf i j := ⟨h1, h2⟩
      have hmem_r : Mesh.x k ∈ rightOf i := h1
      have hmem_l : Mesh.x k ∈ leftOf j := h2
      rw [indicator_of_mem hmem_gap, indicator_of_mem hmem_r, indicator_of_mem hmem_l]
      unfold Tariff.between
      rw [hlong]; simp only [Bool.false_eq_true, ↓reduceIte]; ring
    · push_neg at h2
      have hnot_gap : Mesh.x k ∉ gapOf i j := by unfold gapOf; simp [not_le.mpr h2]
      have hmem_r : Mesh.x k ∈ rightOf i := h1
      have hnot_l : Mesh.x k ∉ leftOf j := by unfold leftOf; simp [not_le.mpr h2]
      rw [indicator_of_notMem hnot_gap, indicator_of_mem hmem_r, indicator_of_notMem hnot_l, add_zero]
      have hdist : (D.row i.j).radius ≤ Mesh.x k - i.pos x := by
        have hi2 : i.pos x ≤ i.right := (i.pos_mem x).2
        have hj2 : j.left ≤ j.mid := by unfold Cell.mid; linarith
        have hrj : 0 ≤ (D.row j.j).radius := by linarith [hvj.radius_ge]
        linarith
      rw [hvi.plateau (D.h_mem i hvi x) hdist, sub_self]

theorem curveZPos_mono (a r hl : ℕ) : ∀ s1 s2, s1 ≤ s2 → curveZPos a r hl s1 ≤ curveZPos a r hl s2 := by
  intro s1 s2 hle
  unfold curveZPos
  refine min_le_min_left _ (Nat.add_le_add_left (Nat.mul_le_mul_left _ ?_) _)
  unfold xSqNat
  simp only [Nat.beq_eq, nat_add_eq, nat_mul_eq, nat_sub_eq]
  split_ifs with ha h1 h2 h2
  · exact Nat.mul_le_mul (by omega) (by omega)
  · exact le_rfl
  · exact Nat.mul_le_mul (by omega) (by omega)
  · omega
  · exact Nat.mul_le_mul (by omega) (by omega)

theorem shortCumInt_le_gap_prefix (c : Cell) (x : Corner) (len : ℕ) :
    (shortCumInt c.i.val (cornerPos x) c.j.val (cornerH x) len : ℝ) / 2 ^ 43 ≤
      ∑ s ∈ Finset.range len,
        ((siteMassShift (2 * c.i.val + s) : ℝ) / 2 ^ 29) *
          ((D.row c.j).near (D.h c x) (Mesh.x ((2 * c.i.val + s : ℕ) - 1663) - c.pos x) - 0.305) := by
  have hloop := shortCumLoop_spec (2 * c.i.val) (cornerPos x) c.j.val (cornerH x) len 0 0
  have heq : shortCumInt c.i.val (cornerPos x) c.j.val (cornerH x) len =
      (((∑ s ∈ Finset.range len, siteMassShift (2 * c.i.val + s) * curveZPos (cornerPos x) c.j.val (cornerH x) s : ℕ) : ℤ) -
        4997120000 * ((∑ s ∈ Finset.range len, siteMassShift (2 * c.i.val + s) : ℕ) : ℤ)) / 1000000 := by
    unfold shortCumInt
    show (((shortCumLoop (2 * c.i.val) (cornerPos x) c.j.val (cornerH x) len 0 0).1 : ℤ) -
        4997120000 * ((shortCumLoop (2 * c.i.val) (cornerPos x) c.j.val (cornerH x) len 0 0).2 : ℤ)) / 1000000 = _
    rw [hloop]; simp
  rw [heq]
  refine (div_le_div_of_nonneg_right (int_ediv_le_div _) (by positivity)).trans (le_of_eq ?_)
  rw [Int.cast_sub, Int.cast_mul, Int.cast_natCast, Int.cast_natCast, Nat.cast_sum, Nat.cast_sum]
  rw [Finset.mul_sum, ← Finset.sum_sub_distrib, Finset.sum_div, Finset.sum_div]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [Nat.cast_mul, curveZPos_eq]; norm_num; ring

theorem D_link_short_ge {i j : Cell} (hfol : i.follows j) (hsh : D.short i j = true)
    (x y : Corner) (ct : ℕ) (hct : ct ≤ 2 * (j.i.val - i.i.val))
    (hL : ct = 0 ∨ curveZPos (cornerPos x) i.j.val (cornerH x) (ct - 1) ≤
      curveZPos (1 - cornerPos y) j.j.val (cornerH y) (2 * (j.i.val - i.i.val) - ct))
    (hR : ct = 2 * (j.i.val - i.i.val) ∨
      curveZPos (1 - cornerPos y) j.j.val (cornerH y) (2 * (j.i.val - i.i.val) - 1 - ct) ≤
      curveZPos (cornerPos x) i.j.val (cornerH x) ct) :
    ((shortCumInt i.i.val (cornerPos x) i.j.val (cornerH x) ct +
      shortCumInt (1663 - j.i.val) (1 - cornerPos y) j.j.val (cornerH y) (2 * (j.i.val - i.i.val) - ct) : ℤ) : ℝ) / 2 ^ 43 ≤
      D.link i j x y := by
  set ns := 2 * (j.i.val - i.i.val)
  have h1 := shortCumInt_le_gap_prefix i x ct
  have h2 := shortCumInt_le_gap_prefix (mirrorCell j) (flipCorner y) (ns - ct)
  simp only [mirrorCell, mirrorIdx, cornerPos_flip, cornerH_flip] at h2
  rw [Int.cast_add, add_div]
  refine (add_le_add h1 h2).trans ?_
  -- Express `D.link i j x y` as sum over `s ∈ Finset.range ns`
  have hlink_eq : D.link i j x y =
      ∑ s ∈ Finset.range ns,
        ((siteMassShift (2 * i.i.val + s) : ℝ) / 2 ^ 29) *
          (min ((D.row i.j).near (D.h i x) (Mesh.x ((2 * i.i.val + s : ℕ) - 1663) - i.pos x))
               ((D.row j.j).near (D.h j y) (j.pos y - Mesh.x ((2 * i.i.val + s : ℕ) - 1663))) - 0.305) := by
    unfold Table.link gapSum block price
    simp_rw [siteMassShift_eq, ite_mul, zero_mul]
    rw [← Finset.sum_filter]
    rw [← Finset.sum_filter_add_sum_filter_not sites (fun k => Mesh.x k ∈ gapOf i j)]
    have hz : ∑ k ∈ sites.filter (fun k => ¬(Mesh.x k ∈ gapOf i j)),
        weight D.w k * (gapOf i j).indicator
          (fun u => (D.row i.j).between (D.row j.j) (D.short i j) (D.h i x) (D.h j y) (i.pos x) (j.pos y) u - 0.305)
          (Mesh.x k) = 0 :=
      Finset.sum_eq_zero fun k hk => by rw [indicator_of_notMem (Finset.mem_filter.mp hk).2, mul_zero]
    rw [hz, add_zero]
    refine Finset.sum_bij (fun k _ => (k + 1663 - 2 * (i.i.val : ℤ)).toNat) ?_ ?_ ?_ ?_
    · intro k hk
      dsimp only
      obtain ⟨hks, hg⟩ := Finset.mem_filter.mp hk
      unfold gapOf Cell.mid Cell.left Mesh.x at hg
      have hgt : 2 * (i.i.val : ℤ) - 1663 ≤ k := by
        have : 4 * (i.i.val : ℤ) - 3326 < 2 * k + 1 := by exact_mod_cast (show (4 * (i.i.val : ℝ) - 3326) < 2 * (k : ℝ) + 1 by linarith [hg.1])
        omega
      have hlt : k < 2 * (j.i.val : ℤ) - 1663 := by
        have : 2 * k + 1 ≤ 4 * (j.i.val : ℤ) - 3326 := by exact_mod_cast (show 2 * (k : ℝ) + 1 ≤ 4 * (j.i.val : ℝ) - 3326 by linarith [hg.2])
        omega
      refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by unfold ns; omega), ?_⟩
      have heq : ((2 * i.i.val + (k + 1663 - 2 * (i.i.val : ℤ)).toNat : ℕ) : ℤ) - 1663 = k := by omega
      rw [heq]; exact hks
    · intro k1 hk1 k2 hk2 heq
      dsimp only at heq
      obtain ⟨_, hg1⟩ := Finset.mem_filter.mp hk1
      obtain ⟨_, hg2⟩ := Finset.mem_filter.mp hk2
      unfold gapOf Cell.mid Cell.left Mesh.x at hg1 hg2
      have hgt1 : 2 * (i.i.val : ℤ) - 1663 ≤ k1 := by
        have : 4 * (i.i.val : ℤ) - 3326 < 2 * k1 + 1 := by exact_mod_cast (show (4 * (i.i.val : ℝ) - 3326) < 2 * (k1 : ℝ) + 1 by linarith [hg1.1])
        omega
      have hgt2 : 2 * (i.i.val : ℤ) - 1663 ≤ k2 := by
        have : 4 * (i.i.val : ℤ) - 3326 < 2 * k2 + 1 := by exact_mod_cast (show (4 * (i.i.val : ℝ) - 3326) < 2 * (k2 : ℝ) + 1 by linarith [hg2.1])
        omega
      omega
    · intro s hs
      obtain ⟨hsr, hks⟩ := Finset.mem_filter.mp hs
      have hlt := Finset.mem_range.mp hsr
      have hij : i.i.val ≤ j.i.val := by unfold Cell.follows at hfol; omega
      refine ⟨((2 * i.i.val + s : ℕ) : ℤ) - 1663, Finset.mem_filter.mpr ⟨hks, ?_⟩, by dsimp only; omega⟩
      unfold gapOf Cell.mid Cell.left Mesh.x
      have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
      have hs_le : (s : ℝ) + 1 ≤ 2 * ((j.i.val : ℝ) - i.i.val) := by
        have hle : s + 1 ≤ 2 * (j.i.val - i.i.val) := by omega
        have hr : ((s + 1 : ℕ) : ℝ) ≤ ((2 * (j.i.val - i.i.val) : ℕ) : ℝ) := by exact_mod_cast hle
        rw [Nat.cast_add, Nat.cast_one, Nat.cast_mul, Nat.cast_sub hij] at hr; push_cast at hr; exact hr
      constructor <;> (push_cast; linarith)
    · intro k hk
      dsimp only
      obtain ⟨_, hg⟩ := Finset.mem_filter.mp hk
      unfold gapOf Cell.mid Cell.left Mesh.x at hg
      have hgt : 2 * (i.i.val : ℤ) - 1663 ≤ k := by
        have : 4 * (i.i.val : ℤ) - 3326 < 2 * k + 1 := by exact_mod_cast (show (4 * (i.i.val : ℝ) - 3326) < 2 * (k : ℝ) + 1 by linarith [hg.1])
        omega
      have heq : ((2 * i.i.val + (k + 1663 - 2 * (i.i.val : ℤ)).toNat : ℕ) : ℤ) - 1663 = k := by omega
      rw [indicator_of_mem (Finset.mem_filter.mp hk).2, heq]
      unfold Tariff.between; rw [hsh]; simp only [↓reduceIte]
  rw [hlink_eq]
  -- Split `Finset.range ns` at `ct`: `range ct` + shifted `range (ns - ct)`
  have hsplit : ∀ f : ℕ → ℝ, ∑ s ∈ Finset.range ns, f s =
      (∑ s ∈ Finset.range ct, f s) + ∑ s' ∈ Finset.range (ns - ct), f (ns - 1 - s') := by
    intro f
    have h1 := Finset.sum_range_add f ct (ns - ct)
    rw [Nat.add_sub_of_le hct] at h1
    rw [h1]
    refine congrArg (fun t => (∑ s ∈ Finset.range ct, f s) + t) ?_
    refine Finset.sum_bij (fun a _ => ns - 1 - (ct + a)) ?_ ?_ ?_ ?_
    · intro a ha; dsimp only; exact Finset.mem_range.mpr (by have := Finset.mem_range.mp ha; omega)
    · intro a1 ha1 a2 ha2 heq
      dsimp only at heq
      have := Finset.mem_range.mp ha1; have := Finset.mem_range.mp ha2; omega
    · intro b hb
      have := Finset.mem_range.mp hb
      exact ⟨ns - 1 - ct - b, Finset.mem_range.mpr (by omega), by dsimp only; omega⟩
    · intro a ha
      dsimp only
      have := Finset.mem_range.mp ha
      exact congrArg f (by omega)
  rw [hsplit]
  refine add_le_add ?_ ?_
  · refine Finset.sum_le_sum fun s hs => ?_
    have hlt := Finset.mem_range.mp hs
    refine mul_le_mul_of_nonneg_left (sub_le_sub_right (le_min le_rfl ?_) _)
      (div_nonneg (Nat.cast_nonneg _) (by norm_num))
    -- Show near_i(s) ≤ near_j(ns - 1 - s)
    have hmonoL : curveZPos (cornerPos x) i.j.val (cornerH x) s ≤
        curveZPos (cornerPos x) i.j.val (cornerH x) (ct - 1) :=
      curveZPos_mono _ _ _ _ _ (by omega)
    have hmonoR : curveZPos (1 - cornerPos y) j.j.val (cornerH y) (ns - ct) ≤
        curveZPos (1 - cornerPos y) j.j.val (cornerH y) (ns - 1 - s) :=
      curveZPos_mono _ _ _ _ _ (by omega)
    have hmid : curveZPos (cornerPos x) i.j.val (cornerH x) (ct - 1) ≤
        curveZPos (1 - cornerPos y) j.j.val (cornerH y) (ns - ct) := by
      rcases hL with rfl | hle
      · omega
      · exact hle
    have hcz := (hmonoL.trans hmid).trans hmonoR
    have hczr : (curveZPos (cornerPos x) i.j.val (cornerH x) s : ℝ) / (1000000 * 16384) ≤
        (curveZPos (1 - cornerPos y) j.j.val (cornerH y) (ns - 1 - s) : ℝ) / (1000000 * 16384) :=
      div_le_div_of_nonneg_right (by exact_mod_cast hcz) (by norm_num)
    rw [curveZPos_eq i x s]
    have hj_eq : (D.row j.j).near (D.h j y) (j.pos y - Mesh.x ((2 * i.i.val + s : ℕ) - 1663)) =
        (curveZPos (1 - cornerPos y) j.j.val (cornerH y) (ns - 1 - s) : ℝ) / (1000000 * 16384) := by
      have hczj := curveZPos_eq (mirrorCell j) (flipCorner y) (ns - 1 - s)
      rw [D_h_mirror, mirrorCell_pos] at hczj
      simp only [mirrorCell, mirrorIdx, cornerPos_flip, cornerH_flip] at hczj
      rw [← hczj]
      refine congrArg ((D.row j.j).near (D.h j y)) ?_
      have hneg : Mesh.x (((2 * (1663 - j.i.val) + (ns - 1 - s) : ℕ) : ℤ) - 1663) =
          -Mesh.x (((2 * i.i.val + s : ℕ) : ℤ) - 1663) := by
        rw [← Mesh_x_symm]; exact congrArg Mesh.x (by
          have hij : i.i.val ≤ j.i.val := by unfold Cell.follows at hfol; omega
          omega)
      rw [hneg]; ring
    rw [hj_eq]; exact hczr
  · refine Finset.sum_le_sum fun s' hs' => ?_
    have hlt := Finset.mem_range.mp hs'
    set s := ns - 1 - s'
    have hmass_eq : (siteMassShift (2 * (1663 - j.i.val) + s') : ℝ) / 2 ^ 29 =
        (siteMassShift (2 * i.i.val + s) : ℝ) / 2 ^ 29 := by
      rw [siteMassShift_eq, siteMassShift_eq]
      have hidx : ((2 * (1663 - j.i.val) + s' : ℕ) : ℤ) - 1663 = -1 - (((2 * i.i.val + s : ℕ) : ℤ) - 1663) := by
        have hij : i.i.val ≤ j.i.val := by unfold Cell.follows at hfol; omega
        omega
      rw [hidx]
      have hmem : -1 - (((2 * i.i.val + s : ℕ) : ℤ) - 1663) ∈ sites ↔ ((2 * i.i.val + s : ℕ) : ℤ) - 1663 ∈ sites := by
        simp only [sites, Finset.mem_Icc]; omega
      by_cases hm : ((2 * i.i.val + s : ℕ) : ℤ) - 1663 ∈ sites
      · rw [if_pos (hmem.mpr hm), if_pos hm, weight, D_w_symm _ hm, ← weight]
      · rw [if_neg (mt hmem.mp hm), if_neg hm]
    rw [hmass_eq]
    refine mul_le_mul_of_nonneg_left (sub_le_sub_right ?_ _)
      (div_nonneg (Nat.cast_nonneg _) (by norm_num))
    have hj_eq : (D.row j.j).near (D.h j y) (j.pos y - Mesh.x ((2 * i.i.val + s : ℕ) - 1663)) =
        (D.row (mirrorCell j).j).near (D.h (mirrorCell j) (flipCorner y))
          (Mesh.x ((2 * (1663 - j.i.val) + s' : ℕ) - 1663) - (mirrorCell j).pos (flipCorner y)) := by
      rw [D_h_mirror, mirrorCell_pos]
      show (D.row j.j).near (D.h j y) _ = (D.row j.j).near (D.h j y) _
      refine congrArg ((D.row j.j).near (D.h j y)) ?_
      have hneg : Mesh.x (((2 * (1663 - j.i.val) + s' : ℕ) : ℤ) - 1663) =
          -Mesh.x (((2 * i.i.val + s : ℕ) : ℤ) - 1663) := by
        rw [← Mesh_x_symm]; exact congrArg Mesh.x (by
          have hij : i.i.val ≤ j.i.val := by unfold Cell.follows at hfol; omega
          omega)
      rw [hneg]; ring
    rw [hj_eq]
    refine le_min ?_ le_rfl
    have hmonoR : curveZPos (1 - cornerPos y) j.j.val (cornerH y) s' ≤
        curveZPos (1 - cornerPos y) j.j.val (cornerH y) (ns - 1 - ct) :=
      curveZPos_mono _ _ _ _ _ (by omega)
    have hmonoL : curveZPos (cornerPos x) i.j.val (cornerH x) ct ≤
        curveZPos (cornerPos x) i.j.val (cornerH x) s :=
      curveZPos_mono _ _ _ _ _ (by omega)
    have hmid : curveZPos (1 - cornerPos y) j.j.val (cornerH y) (ns - 1 - ct) ≤
        curveZPos (cornerPos x) i.j.val (cornerH x) ct := by
      rcases hR with hct_eq | hle
      · omega
      · exact hle
    have hcz := (hmonoR.trans hmid).trans hmonoL
    have hczr : (curveZPos (1 - cornerPos y) j.j.val (cornerH y) s' : ℝ) / (1000000 * 16384) ≤
        (curveZPos (cornerPos x) i.j.val (cornerH x) s : ℝ) / (1000000 * 16384) :=
      div_le_div_of_nonneg_right (by exact_mod_cast hcz) (by norm_num)
    rw [curveZPos_eq i x s]
    have hczj := curveZPos_eq (mirrorCell j) (flipCorner y) s'
    simp only [mirrorCell, mirrorIdx, cornerPos_flip, cornerH_flip] at hczj
    rw [hczj]
    exact hczr

/-! ### Section 5: Analytic bounds (`i < 192`, `i ≥ 912`, `D.Q ≥ 0`) -/

theorem D_Q_nonneg (i j : Cell) (p q : Tag) (x y : Corner) : 0 ≤ D.Q i j p q x y := by
  unfold Table.Q D chargeAt
  dsimp only
  split_ifs <;> simp only [Int.ofNat_eq_coe, Int.cast_natCast, Int.cast_zero, zero_div] <;>
    first | exact le_rfl | exact div_nonneg (Nat.cast_nonneg _) (by norm_num)

theorem rateAt_lt (i : Fin 1664) (p : Tag) : rateAt i p < 1048576 := by
  unfold rateAt rateHalf
  dsimp only
  split_ifs <;> first | exact Nat.mod_lt _ (by decide) | decide

theorem rateAt_zero_lt_192 (i : Fin 1664) (hi : i.val < 192) (p : Tag) : rateAt i p = 0 := by
  unfold rateAt rateHalf
  have h1 : Nat.blt i.val 832 = true := Nat.blt_eq.mpr (by omega)
  have h2 : Nat.blt (Nat.sub 831 i.val) 640 = false := by
    rw [Bool.eq_false_iff]; intro h; have := Nat.blt_eq.mp h; simp only [nat_sub_eq] at this; omega
  dsimp only
  rw [h1, if_pos rfl, h2, if_neg (by decide)]

theorem D_p_lt_four (c : Cell) (p : Tag) : D.p c p < 4 := by
  unfold Table.p D
  have h : (rateAt c.i p : ℝ) < 1048576 := by exact_mod_cast rateAt_lt c.i p
  linarith

theorem D_h_le_305 (c : Cell) (x : Corner) : D.h c x ≤ 0.305 :=
  (D.h_mem c (rows_valid c.j) x).2.trans (rows_valid c.j).hi

theorem D_h_nonneg (c : Cell) (x : Corner) : 0 ≤ D.h c x :=
  (rows_valid c.j).lo.trans (D.h_mem c (rows_valid c.j) x).1

theorem near_nonneg (j : Fin 29) {h t : ℝ} (hh : 0 ≤ h) : 0 ≤ (D.row j).near h t := by
  unfold Tariff.near
  exact le_min (by norm_num) (by have := (rows_valid j).positive.le; positivity)

theorem ray_nonneg (j : Fin 29) {h t : ℝ} (hh : 0 ≤ h) : 0 ≤ (D.row j).ray h t :=
  le_min (near_nonneg j hh) (by positivity)

theorem D_inRay_ge (c : Cell) (x : Corner) : -0.305 ≤ D.inRay c x := by
  unfold Table.inRay leftSum block price
  have h1 : ∑ k ∈ sites, weight D.w k * (-0.305 : ℝ) ≤
      ∑ k ∈ sites, weight D.w k * (leftOf c).indicator (fun u => (D.row c.j).ray (D.h c x) (c.pos x - u) - 0.305) (Mesh.x k) := by
    refine Finset.sum_le_sum fun k _ => mul_le_mul_of_nonneg_left ?_ (weight_nonneg _ _)
    by_cases hm : Mesh.x k ∈ leftOf c
    · rw [indicator_of_mem hm]; linarith [ray_nonneg c.j (D_h_nonneg c x) (t := c.pos x - Mesh.x k)]
    · rw [indicator_of_notMem hm]; norm_num
  have h2 : ∑ k ∈ sites, weight D.w k * (-0.305 : ℝ) = (∑ k ∈ sites, weight D.w k) * (-0.305) :=
    (Finset.sum_mul _ _ _).symm
  have hmass := mesh_verified.mass
  linarith

theorem D_outRay_ge (c : Cell) (x : Corner) : -0.305 ≤ D.outRay c x := by
  rw [D_outRay_mirror]; exact D_inRay_ge _ _

theorem D_link_ge (i j : Cell) (x y : Corner) : -0.305 ≤ D.link i j x y := by
  unfold Table.link gapSum block price
  have h1 : ∑ k ∈ sites, weight D.w k * (-0.305 : ℝ) ≤
      ∑ k ∈ sites, weight D.w k * (gapOf i j).indicator
        (fun u => (D.row i.j).between (D.row j.j) (D.short i j) (D.h i x) (D.h j y) (i.pos x) (j.pos y) u - 0.305)
        (Mesh.x k) := by
    refine Finset.sum_le_sum fun k _ => mul_le_mul_of_nonneg_left ?_ (weight_nonneg _ _)
    by_cases hm : Mesh.x k ∈ gapOf i j
    · rw [indicator_of_mem hm]
      unfold Tariff.between
      cases hs : D.short i j
      · simp only [Bool.false_eq_true, ↓reduceIte]
        have hr1 := ray_nonneg i.j (D_h_nonneg i x) (t := Mesh.x k - i.pos x)
        have hr2 := ray_nonneg j.j (D_h_nonneg j y) (t := j.pos y - Mesh.x k)
        have hsep := Table.separate hs
        rcases le_total (i.right + (D.row i.j).radius) (Mesh.x k) with hge | hle
        · have hvi := rows_valid i.j
          rw [hvi.plateau (D.h_mem i hvi x) (by linarith [(i.pos_mem x).2])]; linarith
        · have hvj := rows_valid j.j
          rw [hvj.plateau (D.h_mem j hvj y) (by linarith [(j.pos_mem y).1])]; linarith
      · simp only [↓reduceIte]
        have hnn : 0 ≤ min ((D.row i.j).near (D.h i x) (Mesh.x k - i.pos x))
            ((D.row j.j).near (D.h j y) (j.pos y - Mesh.x k)) :=
          le_min (near_nonneg i.j (D_h_nonneg i x)) (near_nonneg j.j (D_h_nonneg j y))
        linarith
    · rw [indicator_of_notMem hm]; norm_num
  have h2 : ∑ k ∈ sites, weight D.w k * (-0.305 : ℝ) = (∑ k ∈ sites, weight D.w k) * (-0.305) :=
    (Finset.sum_mul _ _ _).symm
  have hmass := mesh_verified.mass
  linarith

/-- Check that `cumMass192Tree` stores the exact cumulative mass `∑_{m < 2*i - 319} massAtNat m` for `i < 192`. -/
private def sumMassPrefix (n : ℕ) : ℕ :=
  (List.range n).foldl (fun acc m => Nat.add acc (massAtNat m)) 0

private def checkCumMass192 : Bool :=
  (List.range 192).all fun i =>
    let nl := Nat.sub (Nat.mul 2 i) 319
    Nat.beq (cumMass192Tree.get 128 i) (sumMassPrefix nl)

private theorem checkCumMass192_true : checkCumMass192 = true := by decide +kernel

private theorem foldl_add_mass (n : ℕ) (acc : ℕ) :
    (List.range n).foldl (fun a m => Nat.add a (massAtNat m)) acc =
      acc + ∑ m ∈ Finset.range n, massAtNat m := by
  induction n generalizing acc with
  | zero => simp
  | succ k ih =>
    rw [List.range_succ, List.foldl_append, ih, Finset.sum_range_succ]
    simp; ring

theorem cumMass192_eq (i : ℕ) (hi : i < 192) :
    cumMass192Tree.get 128 i = ∑ m ∈ Finset.range (2 * i - 319), massAtNat m := by
  have hok := Nat.beq_eq.mp (List.all_eq_true.mp checkCumMass192_true i (List.mem_range.mpr hi))
  rw [hok]
  unfold sumMassPrefix
  simpa using foldl_add_mass (2 * i - 319) 0

theorem leftMass_eq_cumMass192 (c : Cell) (hc : c.i.val < 192) :
    ∑ k ∈ sites, weight D.w k * (leftOf c).indicator (fun _ => (1 : ℝ)) (Mesh.x k) =
      (cumMass192Tree.get 128 c.i.val : ℝ) / 2 ^ 29 := by
  rw [cumMass192_eq c.i.val hc, Nat.cast_sum, Finset.sum_div]
  rw [← Finset.sum_filter_add_sum_filter_not sites (fun k => Mesh.x k ∈ leftOf c)]
  have hz : ∑ k ∈ sites.filter (fun k => ¬(Mesh.x k ∈ leftOf c)),
      weight D.w k * (leftOf c).indicator (fun _ => (1 : ℝ)) (Mesh.x k) = 0 :=
    Finset.sum_eq_zero fun k hk => by rw [indicator_of_notMem (Finset.mem_filter.mp hk).2, mul_zero]
  rw [hz, add_zero]
  refine Finset.sum_bij (fun k _ => (k + 1344).toNat) ?_ ?_ ?_ ?_
  · intro k hk
    dsimp only
    obtain ⟨hks, hl⟩ := Finset.mem_filter.mp hk
    obtain ⟨hlo, _⟩ := Finset.mem_Icc.mp hks
    unfold leftOf Cell.mid Cell.left Mesh.x at hl
    have h2 : 2 * k + 1 ≤ 4 * (c.i.val : ℤ) - 3326 := by
      exact_mod_cast (show 2 * (k : ℝ) + 1 ≤ 4 * (c.i.val : ℝ) - 3326 by linarith [mem_Iic.mp hl])
    exact Finset.mem_range.mpr (by omega)
  · intro k1 hk1 k2 hk2 heq
    dsimp only at heq
    have h1 := (Finset.mem_Icc.mp (Finset.mem_filter.mp hk1).1).1
    have h2 := (Finset.mem_Icc.mp (Finset.mem_filter.mp hk2).1).1
    omega
  · intro m hm
    have hlt := Finset.mem_range.mp hm
    refine ⟨(m : ℤ) - 1344, Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨by omega, by omega⟩, ?_⟩, by dsimp only; omega⟩
    unfold leftOf Cell.mid Cell.left Mesh.x
    simp only [mem_Iic]
    have h2 : (2 * (m : ℝ) - 2687) ≤ 4 * (c.i.val : ℝ) - 3326 := by
      exact_mod_cast (show 2 * (m : ℤ) - 2687 ≤ 4 * (c.i.val : ℤ) - 3326 by omega)
    push_cast; linarith
  · intro k hk
    dsimp only
    obtain ⟨hks, hl⟩ := Finset.mem_filter.mp hk
    obtain ⟨hlo, hhi⟩ := Finset.mem_Icc.mp hks
    rw [indicator_of_mem hl, mul_one, weight, Table.w]
    show ((if h : (k + 1344).toNat < 2688 then massAt ⟨(k + 1344).toNat, h⟩ else 0 : ℕ) : ℝ) / 2 ^ 29 = _
    rw [dif_pos (by omega)]
    refine congrArg (fun n : ℕ => (n : ℝ) / 2 ^ 29) ?_
    unfold massAt massAtNat
    simp only [Nat.blt_eq, nat_sub_eq]
    by_cases h1 : (k + 1344).toNat < 1344
    · rw [if_pos h1, if_pos h1]
    · rw [if_neg h1, if_neg h1, if_pos (by omega)]

private lemma int_neg_ofNat_cast (n : ℕ) : ((Int.ofNat n).neg : ℝ) = -(n : ℝ) := by
  change ((-(n : ℤ) : ℤ) : ℝ) = -(n : ℝ)
  simp

theorem leftBaseInt_le (c : Cell) :
    (leftBaseInt c.i.val : ℝ) / 2 ^ 43 ≤
      -0.305 * ((cumMass192Tree.get 128 c.i.val : ℝ) / 2 ^ 29) - (c.i.val : ℝ) / 2 ^ 43 := by
  unfold leftBaseInt
  dsimp only
  rw [int_neg_ofNat_cast]
  set cm := cumMass192Tree.get 128 c.i.val
  have hdiv : 124928 * cm ≤ 25 * ((124928 * cm + 24) / 25) := by omega
  have hdivr : (124928 : ℝ) * cm ≤ 25 * (((124928 * cm + 24) / 25 : ℕ) : ℝ) := by exact_mod_cast hdiv
  have hnat : ((Nat.add (Nat.div (Nat.add (Nat.mul 124928 cm) 24) 25) c.i.val : ℕ) : ℝ) =
      (((124928 * cm + 24) / 25 : ℕ) : ℝ) + (c.i.val : ℝ) := by
    rw [show Nat.add (Nat.div (Nat.add (Nat.mul 124928 cm) 24) 25) c.i.val =
        (124928 * cm + 24) / 25 + c.i.val from rfl, Nat.cast_add]
  rw [hnat]
  linarith

theorem start_lt_192 (c : Cell) (hc : c.i.val < 192) (p : Tag) (x : Corner) :
    D.L c p x ≤ D.inRay c x - D.p c p * D.h c x := by
  have hp0 : D.p c p = 0 := by unfold Table.p D; dsimp only; rw [rateAt_zero_lt_192 c.i hc p]; simp
  rw [hp0, zero_mul, sub_zero]
  have hL : D.L c p x = (leftBaseInt c.i.val : ℝ) / 2 ^ 43 := by
    unfold Table.L D leftAt; dsimp only; rw [if_pos (Nat.blt_eq.mpr hc)]
  rw [hL]
  have hlb := leftBaseInt_le c
  have hin : -0.305 * ((cumMass192Tree.get 128 c.i.val : ℝ) / 2 ^ 29) ≤ D.inRay c x := by
    rw [← leftMass_eq_cumMass192 c hc]
    unfold Table.inRay leftSum block price
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun k _ => ?_
    by_cases hm : Mesh.x k ∈ leftOf c
    · rw [indicator_of_mem hm, indicator_of_mem hm, mul_one]
      have hnn := ray_nonneg c.j (D_h_nonneg c x) (t := c.pos x - Mesh.x k)
      have hw := weight_nonneg D.w k
      nlinarith
    · rw [indicator_of_notMem hm, indicator_of_notMem hm, mul_zero, mul_zero]
  have h0 : (0 : ℝ) ≤ (c.i.val : ℝ) / 2 ^ 43 := div_nonneg (Nat.cast_nonneg _) (by norm_num)
  linarith

theorem start_ge_912 (c : Cell) (hc : 912 ≤ c.i.val) (p : Tag) (x : Corner) :
    D.L c p x ≤ D.inRay c x - D.p c p * D.h c x := by
  have hL : D.L c p x = -(2 * (c.i.val : ℝ)) := by
    unfold Table.L D leftAt; dsimp only
    have h1 : Nat.blt c.i.val 192 = false := by
      rw [Bool.eq_false_iff]; intro h; have := Nat.blt_eq.mp h; omega
    have h2 : Nat.blt c.i.val 912 = false := by
      rw [Bool.eq_false_iff]; intro h; have := Nat.blt_eq.mp h; omega
    rw [h1, h2]; simp only [Bool.false_eq_true, ↓reduceIte]
    rw [int_neg_ofNat_cast]
    have hsh : Nat.shiftLeft (Nat.mul 2 c.i.val) 43 = (2 * c.i.val) * 2 ^ 43 := Nat.shiftLeft_eq _ _
    rw [hsh]; push_cast; ring
  rw [hL]
  have hci : (912 : ℝ) ≤ c.i.val := by exact_mod_cast hc
  have hin := D_inRay_ge c x
  have hp := D_p_lt_four c p
  have hh := D_h_le_305 c x
  have hhn := D_h_nonneg c x
  have hpn := D.p_nn c p
  nlinarith

theorem stepL_lt_192 (i j : Cell) (hfol : i.follows j) (hj : j.i.val < 192) (q : Tag) :
    ∃ p, ∀ x y, D.L j q y ≤ D.L i p x + D.link i j x y + D.Q i j p q x y - D.p j q * D.h j y := by
  refine ⟨q, fun x y => ?_⟩
  have hi : i.i.val < 70 := by unfold Cell.follows at hfol; omega
  have hp0 : D.p j q = 0 := by unfold Table.p D; dsimp only; rw [rateAt_zero_lt_192 j.i hj q]; simp
  rw [hp0, zero_mul, sub_zero]
  have hLj : D.L j q y = (leftBaseInt j.i.val : ℝ) / 2 ^ 43 := by
    unfold Table.L D leftAt; dsimp only; rw [if_pos (Nat.blt_eq.mpr hj)]
  have hLi : D.L i q x = -(i.i.val : ℝ) / 2 ^ 43 := by
    unfold Table.L D leftAt; dsimp only; rw [if_pos (Nat.blt_eq.mpr (by omega : i.i.val < 192))]
    unfold leftBaseInt
    have hcm0 : cumMass192Tree.get 128 i.i.val = 0 := by
      rw [cumMass192_eq i.i.val (by omega)]
      have : 2 * i.i.val - 319 = 0 := by omega
      rw [this]; simp
    rw [hcm0]
    dsimp only
    rw [int_neg_ofNat_cast]
    have hnat : Nat.add (Nat.div (Nat.add (Nat.mul 124928 0) 24) 25) i.i.val = i.i.val := by
      change (124928 * 0 + 24) / 25 + i.i.val = i.i.val; omega
    rw [hnat]
  rw [hLj, hLi]
  have hlb := leftBaseInt_le j
  have hgap : -0.305 * ((cumMass192Tree.get 128 j.i.val : ℝ) / 2 ^ 29) ≤ D.link i j x y := by
    rw [← leftMass_eq_cumMass192 j hj]
    unfold Table.link gapSum block price
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun k hk => ?_
    by_cases hlj : Mesh.x k ∈ leftOf j
    · have hni : Mesh.x k ∉ leftOf i := by
        unfold leftOf Cell.mid Cell.left Mesh.x
        have hlo := (Finset.mem_Icc.mp hk).1
        have hkr : (-1344 : ℝ) ≤ k := by exact_mod_cast hlo
        have hir : (i.i.val : ℝ) < 70 := by exact_mod_cast hi
        simp only [mem_Iic]; linarith
      have hmg : Mesh.x k ∈ gapOf i j := by
        unfold leftOf at hlj hni; unfold gapOf; exact ⟨not_le.mp hni, hlj⟩
      rw [indicator_of_mem hlj, indicator_of_mem hmg, mul_one, mul_comm (-0.305)]
      refine mul_le_mul_of_nonneg_left ?_ (weight_nonneg _ _)
      unfold Tariff.between
      cases hs : D.short i j
      · simp only [Bool.false_eq_true, ↓reduceIte]
        have hsep := Table.separate hs
        rcases le_total (i.right + (D.row i.j).radius) (Mesh.x k) with hge | hle
        · have hvi := rows_valid i.j
          rw [hvi.plateau (D.h_mem i hvi x) (by linarith [(i.pos_mem x).2])]
          linarith [ray_nonneg j.j (D_h_nonneg j y) (t := j.pos y - Mesh.x k)]
        · have hvj := rows_valid j.j
          rw [hvj.plateau (D.h_mem j hvj y) (by linarith [(j.pos_mem y).1])]
          linarith [ray_nonneg i.j (D_h_nonneg i x) (t := Mesh.x k - i.pos x)]
      · simp only [↓reduceIte]
        linarith [le_min (near_nonneg i.j (D_h_nonneg i x) (t := Mesh.x k - i.pos x))
                         (near_nonneg j.j (D_h_nonneg j y) (t := j.pos y - Mesh.x k))]
    · have hng : Mesh.x k ∉ gapOf i j := fun hm => hlj hm.2
      rw [indicator_of_notMem hlj, indicator_of_notMem hng, mul_zero, mul_zero]
  have hij : (i.i.val : ℝ) ≤ j.i.val := by
    exact_mod_cast (show i.i.val ≤ j.i.val by unfold Cell.follows at hfol; omega)
  have hQ := D_Q_nonneg i j q q x y
  linarith

private theorem dpLookup_ge_neg1 (idx r p x : ℕ) : -2 ^ 43 ≤ dpLookup idx r p x := by
  unfold dpLookup
  dsimp only
  set v := Nat.mod (Nat.shiftRight (dpTree.get 4096 (Nat.add (Nat.mul idx 8) (Nat.div r 4)))
      (Nat.mul (Nat.add (Nat.mul (Nat.add (Nat.mul (Nat.mod r 4) 12) p) 4) x) 27)) 134217728
  have hv0 : (0 : ℤ) ≤ Int.ofNat v := Int.natCast_nonneg v
  change -2 ^ 43 ≤ ((Int.ofNat v - 100000000) * 32768)
  omega

theorem D_L_ge_lt_912 (c : Cell) (hc : c.i.val < 912) (p : Tag) (x : Corner) : -2 ≤ D.L c p x := by
  unfold Table.L D leftAt; dsimp only
  by_cases h192 : c.i.val < 192
  · rw [if_pos (Nat.blt_eq.mpr h192)]
    unfold leftBaseInt
    dsimp only
    rw [int_neg_ofNat_cast]
    have hcm : cumMass192Tree.get 128 c.i.val ≤ 2 ^ 29 := by
      have hle : (cumMass192Tree.get 128 c.i.val : ℝ) / 2 ^ 29 ≤ 1 := by
        rw [← leftMass_eq_cumMass192 c h192]
        refine (Finset.sum_le_sum fun k _ => ?_).trans mesh_verified.mass
        by_cases hm : Mesh.x k ∈ leftOf c
        · rw [indicator_of_mem hm, mul_one]
        · rw [indicator_of_notMem hm, mul_zero]; exact weight_nonneg _ _
      have hr : (cumMass192Tree.get 128 c.i.val : ℝ) ≤ 2 ^ 29 := by linarith
      exact_mod_cast hr
    set cm := cumMass192Tree.get 128 c.i.val
    have hbd : Nat.add (Nat.div (Nat.add (Nat.mul 124928 cm) 24) 25) c.i.val ≤ 2 * 2 ^ 43 := by
      change (124928 * cm + 24) / 25 + c.i.val ≤ 2 * 2 ^ 43; omega
    have hbdr : ((Nat.add (Nat.div (Nat.add (Nat.mul 124928 cm) 24) 25) c.i.val : ℕ) : ℝ) ≤ 2 * 2 ^ 43 := by
      exact_mod_cast hbd
    linarith
  · rw [if_neg (by rw [Nat.blt_eq]; exact h192), if_pos (Nat.blt_eq.mpr hc)]
    have h := dpLookup_ge_neg1 (Nat.sub c.i.val 192) c.j.val p.val x.val
    have hr : (-2 ^ 43 : ℝ) ≤ (dpLookup (Nat.sub c.i.val 192) c.j.val p.val x.val : ℝ) := by exact_mod_cast h
    linarith

theorem stepL_ge_912 (i j : Cell) (hfol : i.follows j) (hj : 912 ≤ j.i.val) (q : Tag) :
    ∃ p, ∀ x y, D.L j q y ≤ D.L i p x + D.link i j x y + D.Q i j p q x y - D.p j q * D.h j y := by
  refine ⟨q, fun x y => ?_⟩
  have hLj : D.L j q y = -(2 * (j.i.val : ℝ)) := by
    unfold Table.L D leftAt; dsimp only
    have h1 : Nat.blt j.i.val 192 = false := by rw [Bool.eq_false_iff]; intro h; have := Nat.blt_eq.mp h; omega
    have h2 : Nat.blt j.i.val 912 = false := by rw [Bool.eq_false_iff]; intro h; have := Nat.blt_eq.mp h; omega
    rw [h1, h2]; simp only [Bool.false_eq_true, ↓reduceIte]
    rw [int_neg_ofNat_cast]
    have hsh : Nat.shiftLeft (Nat.mul 2 j.i.val) 43 = (2 * j.i.val) * 2 ^ 43 := Nat.shiftLeft_eq _ _
    rw [hsh]; push_cast; ring
  rw [hLj]
  have hlink := D_link_ge i j x y
  have hQ := D_Q_nonneg i j q q x y
  have hp := D_p_lt_four j q
  have hh := D_h_le_305 j y
  have hhn := D_h_nonneg j y
  have hpn := D.p_nn j q
  have hph : D.p j q * D.h j y ≤ 2 := by nlinarith
  by_cases hi : i.i.val < 912
  · have hLi := D_L_ge_lt_912 i hi q x
    have hjr : (912 : ℝ) ≤ j.i.val := by exact_mod_cast hj
    linarith
  · push_neg at hi
    have hLi : D.L i q x = -(2 * (i.i.val : ℝ)) := by
      unfold Table.L D leftAt; dsimp only
      have h1 : Nat.blt i.i.val 192 = false := by rw [Bool.eq_false_iff]; intro h; have := Nat.blt_eq.mp h; omega
      have h2 : Nat.blt i.i.val 912 = false := by rw [Bool.eq_false_iff]; intro h; have := Nat.blt_eq.mp h; omega
      rw [h1, h2]; simp only [Bool.false_eq_true, ↓reduceIte]
      rw [int_neg_ofNat_cast]
      have hsh : Nat.shiftLeft (Nat.mul 2 i.i.val) 43 = (2 * i.i.val) * 2 ^ 43 := Nat.shiftLeft_eq _ _
      rw [hsh]; push_cast; ring
    rw [hLi]
    have hij : (i.i.val : ℝ) + 122 ≤ j.i.val := by
      exact_mod_cast (show i.i.val + 122 ≤ j.i.val from hfol)
    linarith

end Witsenhausen.Anchor.Discharge.CenterTable
