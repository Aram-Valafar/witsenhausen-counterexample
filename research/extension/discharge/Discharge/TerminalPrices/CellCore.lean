import Discharge.TerminalPrices.Core

/-! Pure-`Nat`/`SN` cell checker and soundness proof for `LocationCells.prices.cells`
(all 5,569 ticks `i : Fin 5569`), using the 526-point shared `h = 1/64` grid (`GridPt`),
two-pointer `nominal` lower bound, and exact concave-in-`s(R)` endpoint reduction. -/

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.NormalScaled
open Witsenhausen.Anchor.TerminalGrid
open Witsenhausen.Anchor.Cal

/-! ### 1. Exact `Nat` Bounds on `TerminalGrid.knot k` and `TerminalGrid.slope j` -/

def knotNum (k : ℕ) : ℕ := Nat.mul (Nat.mul 384 (2 ^ (k / 48))) (Nat.add 48 (k % 48))

def knotDn (k : ℕ) : ℕ := Nat.div (Nat.mul (knotNum k) S) 48
def knotUp (k : ℕ) : ℕ := ndivUp (Nat.mul (knotNum k) S) 48

theorem knot_eq_div48 (k : Fin 289) : TerminalGrid.knot k = (knotNum k.val : ℝ) / 48 := by
  unfold TerminalGrid.knot knotNum
  simp only [Nat.mul_eq, Nat.add_eq, Nat.cast_mul, Nat.cast_add, Nat.cast_pow, Nat.cast_ofNat]
  ring

theorem knotDn_le (k : Fin 289) : (knotDn k.val : ℝ) / S ≤ TerminalGrid.knot k := by
  rw [knot_eq_div48]; unfold knotDn
  have h1 : ((Nat.div (Nat.mul (knotNum k.val) S) 48 : ℕ) : ℝ) * 48 ≤ ((knotNum k.val : ℝ) * S) := by
    have := Nat.div_mul_le_self (Nat.mul (knotNum k.val) S) 48
    exact_mod_cast this
  have h2 := div_le_div_of_nonneg_right (div_le_div_of_nonneg_right h1 (by norm_num : (0 : ℝ) ≤ 48)) S_pos.le
  rw [mul_div_cancel_right₀ _ (by norm_num : (48 : ℝ) ≠ 0)] at h2
  exact h2.trans_eq (by field_simp [S_pos.ne'])

theorem le_knotUp (k : Fin 289) : TerminalGrid.knot k ≤ (knotUp k.val : ℝ) / S := by
  rw [knot_eq_div48]; unfold knotUp
  have h1 := le_ndivUp (Nat.mul (knotNum k.val) S) (by decide : 0 < 48)
  refine (le_of_eq ?_).trans h1
  rw [Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne']; push_cast; rfl

def slopeNat (j : ℕ) : ℕ := Nat.div (Nat.mul j S) 512
def quadNat (j : ℕ) : ℕ := Nat.div (Nat.mul (Nat.mul 25 (Nat.mul j j)) S) 1048576

theorem slopeNat_eq (j : Fin 205) : (slopeNat j.val : ℝ) / S = TerminalGrid.slope j := by
  unfold slopeNat TerminalGrid.slope
  have hdiv : Nat.div (Nat.mul j.val S) 512 * 512 = Nat.mul j.val S := by
    have : S = 512 * 34359738368 := by decide
    change (j.val * S) / 512 * 512 = j.val * S
    rw [this, ← Nat.mul_assoc, Nat.mul_comm j.val 512, Nat.mul_assoc,
        Nat.mul_div_cancel_left _ (by decide : 0 < 512)]; ring
  have hcast : ((Nat.div (Nat.mul j.val S) 512 : ℕ) : ℝ) * 512 = (j.val : ℝ) * S := by exact_mod_cast hdiv
  have hS : (S : ℝ) ≠ 0 := S_pos.ne'
  field_simp; linarith

theorem quadNat_eq (j : Fin 205) : (quadNat j.val : ℝ) / S = 25 * TerminalGrid.slope j ^ 2 / 4 := by
  unfold quadNat TerminalGrid.slope
  have hdiv : Nat.div (Nat.mul (Nat.mul 25 (Nat.mul j.val j.val)) S) 1048576 * 1048576 =
      Nat.mul (Nat.mul 25 (Nat.mul j.val j.val)) S := by
    have : S = 1048576 * 16777216 := by decide
    change (25 * (j.val * j.val) * S) / 1048576 * 1048576 = 25 * (j.val * j.val) * S
    rw [this, ← Nat.mul_assoc, Nat.mul_comm (25 * (j.val * j.val)) 1048576, Nat.mul_assoc,
        Nat.mul_div_cancel_left _ (by decide : 0 < 1048576)]; ring
  have hcast : ((Nat.div (Nat.mul (Nat.mul 25 (Nat.mul j.val j.val)) S) 1048576 : ℕ) : ℝ) * 1048576 =
      25 * (j.val : ℝ) * (j.val : ℝ) * S := by
    have : ((Nat.mul (Nat.mul 25 (Nat.mul j.val j.val)) S : ℕ) : ℝ) = 25 * (j.val : ℝ) * (j.val : ℝ) * S := by
      simp only [Nat.mul_eq, Nat.cast_mul, Nat.cast_ofNat]; ring
    rw [← this]; exact_mod_cast hdiv
  have hS : (S : ℝ) ≠ 0 := S_pos.ne'
  field_simp; linarith

/-! ### 2. Certified `GridTable` & Two-Pointer `nominal` Lower Bound -/

/-- Valid shared grid of `nGrid + 1 = 527` points `Z_k = (1906 + k) / 64` in `exp(20)` units. -/
def GridTableValid (gridFn : ℕ → GridPt) : Prop :=
  ∀ k < 527,
    let z : ℝ := ((1906 + k : ℕ) : ℝ) / 64
    let pt := gridFn k
    (pt.sDn : ℝ) / S ≤ Real.exp 20 * survival z ∧
    Real.exp 20 * survival z ≤ (pt.sUp : ℝ) / S ∧
    (pt.fDn : ℝ) / S ≤ Real.exp 20 * sourcePDF z ∧
    Real.exp 20 * sourcePDF z ≤ (pt.fUp : ℝ) / S

/-- Pure-`Nat` single-bin contribution `max(0, aDn[j] * dS - slope[j] * dF)`. -/
def binTermNat (aDn : Array ℕ) (dS dF j : ℕ) : ℕ :=
  Nat.sub (nmulDn (aDn.getD j 0) dS) (nmulUp (slopeNat j) dF)

theorem binTermNat_le {C : Cell} {aDn : Array ℕ} {a b : ℝ} {dS dF : ℕ}
    (haDn : ∀ j : Fin 205, (aDn.getD j.val 0 : ℝ) / S ≤
      C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4)
    (hab : a ≤ b)
    (hdS : (dS : ℝ) / S ≤ Real.exp 20 * (survival a - survival b))
    (hdF : Real.exp 20 * (25 * (sourcePDF a - sourcePDF b)) ≤ (dF : ℝ) / S)
    (hC0 : 0 ≤ C.ref 0) (j : Fin 205) :
    (binTermNat aDn dS dF j.val : ℝ) / S ≤ Real.exp 20 * ∫ x in Ioc a b, C.price x ∂source := by
  have he20p : (0 : ℝ) < Real.exp 20 := Real.exp_pos 20
  have hint_nn : 0 ≤ ∫ x in Ioc a b, C.price x ∂source := by
    refine setIntegral_nonneg measurableSet_Ioc fun x _ => ?_
    have h0 : C.line 0 x ≤ C.price x := Finset.le_sup' (fun k => C.line k x) (Finset.mem_univ 0)
    have hl0 : C.line 0 x = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
    linarith only [h0, hl0, hC0]
  unfold binTermNat
  by_cases hle : nmulUp (slopeNat j.val) dF ≤ nmulDn (aDn.getD j.val 0) dS
  · change ((nmulDn (aDn.getD j.val 0) dS - nmulUp (slopeNat j.val) dF : ℕ) : ℝ) / S ≤ _
    rw [Nat.cast_sub hle, sub_div]
    have hbin := mul_le_mul_of_nonneg_left (nominal_bin_le C j hab) he20p.le
    have ht1 : (nmulDn (aDn.getD j.val 0) dS : ℝ) / S ≤
        (C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4) *
        (Real.exp 20 * (survival a - survival b)) :=
      (nmulDn_le _ _).trans (mul_le_mul (haDn j) hdS (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        ((div_nonneg (Nat.cast_nonneg _) S_pos.le).trans (haDn j)))
    have ht2 : TerminalGrid.slope j * (Real.exp 20 * (25 * (sourcePDF a - sourcePDF b))) ≤
        (nmulUp (slopeNat j.val) dF : ℝ) / S := by
      rw [← slopeNat_eq j]
      exact (mul_le_mul_of_nonneg_left hdF (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    linarith only [hbin, ht1, ht2]
  · change ((nmulDn (aDn.getD j.val 0) dS - nmulUp (slopeNat j.val) dF : ℕ) : ℝ) / S ≤ _
    rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
    exact mul_nonneg he20p.le hint_nn

/-- Pick best `j ≤ jCur` for bin `(dS, dF)` by walking `jCur` downward while `binTermNat` improves. -/
def scanDown (aDn : Array ℕ) (dS dF : ℕ) : ℕ → ℕ → ℕ × ℕ
  | 0, curV => (0, curV)
  | j + 1, curV =>
    let nxtV := binTermNat aDn dS dF j
    if Nat.ble curV nxtV then scanDown aDn dS dF j nxtV else (j + 1, curV)

theorem scanDown_le {C : Cell} {aDn : Array ℕ} {a b : ℝ} {dS dF : ℕ}
    (haDn : ∀ j : Fin 205, (aDn.getD j.val 0 : ℝ) / S ≤
      C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4)
    (hab : a ≤ b)
    (hdS : (dS : ℝ) / S ≤ Real.exp 20 * (survival a - survival b))
    (hdF : Real.exp 20 * (25 * (sourcePDF a - sourcePDF b)) ≤ (dF : ℝ) / S)
    (hC0 : 0 ≤ C.ref 0) :
    ∀ (j : ℕ) (curV : ℕ), j < 205 →
      (curV : ℝ) / S ≤ Real.exp 20 * ∫ x in Ioc a b, C.price x ∂source →
      ((scanDown aDn dS dF j curV).1 < 205 ∧
       ((scanDown aDn dS dF j curV).2 : ℝ) / S ≤ Real.exp 20 * ∫ x in Ioc a b, C.price x ∂source) := by
  intro j; induction j with
  | zero => intro curV _ hcur; simp only [scanDown]; exact ⟨by decide, hcur⟩
  | succ j ih =>
    intro curV hj hcur
    unfold scanDown; dsimp only; split_ifs with h
    · exact ih (binTermNat aDn dS dF j) (by omega)
        (binTermNat_le haDn hab hdS hdF hC0 ⟨j, by omega⟩)
    · exact ⟨hj, hcur⟩

/-- Two-pointer accumulation of `nominal` over grid bins `k = kStart .. kStart + rem - 1` (`kStart + rem ≤ 526`). -/
def nominalGridLoop (gridFn : ℕ → GridPt) (aDn : Array ℕ) : ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, _, acc => acc
  | rem + 1, k, jCur, acc =>
    let p0 := gridFn k
    let p1 := gridFn (Nat.add k 1)
    let dS := Nat.sub p0.sDn p1.sUp
    let dF := Nat.mul 25 (Nat.sub p0.fUp p1.fDn)
    let initV := binTermNat aDn dS dF jCur
    let (jNext, v) := scanDown aDn dS dF jCur initV
    if jNext == 0 then Nat.add acc v
    else nominalGridLoop gridFn aDn rem (Nat.add k 1) jNext (Nat.add acc v)

theorem nominalGridLoop_le {C : Cell} {gridFn : ℕ → GridPt} {aDn : Array ℕ}
    (hgrid : GridTableValid gridFn)
    (haDn : ∀ j : Fin 205, (aDn.getD j.val 0 : ℝ) / S ≤
      C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4)
    (hC0 : 0 ≤ C.ref 0) :
    ∀ (rem k jCur acc : ℕ), k + rem ≤ 526 → jCur < 205 →
      ((nominalGridLoop gridFn aDn rem k jCur acc : ℝ) - (acc : ℝ)) / S ≤
        Real.exp 20 * ∫ x in Ioi (((1906 + k : ℕ) : ℝ) / 64), C.price x ∂source := by
  intro rem; induction rem with
  | zero =>
    intro k jCur acc _ _
    simp only [nominalGridLoop, sub_self, zero_div]
    refine mul_nonneg (Real.exp_pos 20).le (setIntegral_nonneg measurableSet_Ioi fun x _ => ?_)
    have h0 : C.line 0 x ≤ C.price x := Finset.le_sup' (fun j => C.line j x) (Finset.mem_univ 0)
    have hl0 : C.line 0 x = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
    linarith only [h0, hl0, hC0]
  | succ rem ih =>
    intro k jCur acc hkr hjCur
    set z0 : ℝ := ((1906 + k : ℕ) : ℝ) / 64
    set z1 : ℝ := ((1906 + (k + 1) : ℕ) : ℝ) / 64
    have hz_le : z0 ≤ z1 := by unfold z0 z1; push_cast; linarith
    have hp0 := hgrid k (by omega)
    have hp1 := hgrid (k + 1) (by omega)
    set p0 := gridFn k
    set p1 := gridFn (Nat.add k 1)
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
    have hinit := binTermNat_le haDn hz_le hdS hdF hC0 ⟨jCur, hjCur⟩
    have hsd := scanDown_le haDn hz_le hdS hdF hC0 jCur (binTermNat aDn dS dF jCur) hjCur hinit
    set pair := scanDown aDn dS dF jCur (binTermNat aDn dS dF jCur)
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
    unfold nominalGridLoop
    dsimp only
    split_ifs with h0
    · rw [Nat.add_eq, Nat.cast_add, add_sub_cancel_left]
      rw [hsplit, mul_add]
      linarith only [hsd.2, mul_nonneg (Real.exp_pos 20).le htail_nn]
    · have hrec := ih (k + 1) pair.1 (Nat.add acc pair.2) (by omega) hsd.1
      rw [hsplit, mul_add]
      have hadd : ((Nat.add acc pair.2 : ℕ) : ℝ) = (acc : ℝ) + (pair.2 : ℝ) := by
        rw [Nat.add_eq, Nat.cast_add]
      rw [hadd] at hrec
      have halg : ((nominalGridLoop gridFn aDn rem (k + 1) pair.1 (Nat.add acc pair.2) : ℝ) - (acc : ℝ)) / S =
          ((nominalGridLoop gridFn aDn rem (k + 1) pair.1 (Nat.add acc pair.2) : ℝ) - ((acc : ℝ) + (pair.2 : ℝ))) / S +
          (pair.2 : ℝ) / S := by ring
      rw [halg]
      linarith only [hrec, hsd.2]

/-- Max `binTermNat` over all `j ∈ [0, 205)` for the partial first bin `[y1, Z_{k0}]`. -/
def partialBinMax (aDn : Array ℕ) (dS dF : ℕ) : ℕ → ℕ → ℕ
  | 0, best => best
  | j + 1, best => partialBinMax aDn dS dF j (Nat.max best (binTermNat aDn dS dF j))

theorem partialBinMax_le {C : Cell} {aDn : Array ℕ} {a b : ℝ} {dS dF : ℕ}
    (haDn : ∀ j : Fin 205, (aDn.getD j.val 0 : ℝ) / S ≤
      C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4)
    (hab : a ≤ b)
    (hdS : (dS : ℝ) / S ≤ Real.exp 20 * (survival a - survival b))
    (hdF : Real.exp 20 * (25 * (sourcePDF a - sourcePDF b)) ≤ (dF : ℝ) / S)
    (hC0 : 0 ≤ C.ref 0) :
    ∀ (n best : ℕ), n ≤ 205 →
      (best : ℝ) / S ≤ Real.exp 20 * ∫ x in Ioc a b, C.price x ∂source →
      (partialBinMax aDn dS dF n best : ℝ) / S ≤ Real.exp 20 * ∫ x in Ioc a b, C.price x ∂source := by
  intro n; induction n with
  | zero => intro best _ hb; exact hb
  | succ n ih =>
    intro best hn hb
    unfold partialBinMax
    apply ih _ (by omega)
    have h1 := binTermNat_le haDn hab hdS hdF hC0 ⟨n, by omega⟩
    change ((max best (binTermNat aDn dS dF n) : ℕ) : ℝ) / S ≤ _
    rw [Nat.max_def]; split_ifs <;> assumption

/-! ### 3. Pure-`Nat` Cell Check (`terminalBillCheck` & `checkTerminalCell`) -/

def termG1Dn (x1 s1Up f1Dn nomDn : ℕ) : SN :=
  let ctHxDn := SN.sub (SN.pos (nmulDn cTailSDn sHxDn)) (SN.pos (nmulUp (Nat.sub cTwoBUp xHx) fHxUp))
  let ct1Up := SN.sub (SN.pos (nmulUp cTailSUp s1Up)) (SN.pos (nmulDn (Nat.sub cTwoBDn x1) f1Dn))
  SN.add (SN.sub ctHxDn ct1Up) (SN.pos nomDn)

def termEvalEnd (i gamUp chUp dxHi : ℕ) (g1Dn : SN) (sDn sUp : ℕ) (slTerm : SN) : SN × ℕ :=
  let dqUp := if Nat.ble 3776 i then Nat.sub sHxUp sDn else Nat.sub sUp sHxDn
  let drUp := Nat.add (nmulUp sUp (Nat.add (nmulUp c119Up gamUp) (nmulUp c115Up chUp)))
                      (nmulUp cHdriftUp dqUp)
  let sc := nmulUp sUp chUp
  let sg := nmulUp sUp gamUp
  let qpUp := Nat.add (Nat.add (Nat.add (Nat.add (Nat.add (Nat.add
      (nmulUp cHsqUp (nmulUp dqUp dqUp))
      (nmulUp c2e8Up dqUp))
      (nmulUp c2e8Up sUp))
      (nmulUp cCutUp (nmulUp sc sc)))
      (nmulUp cSensUp (nmulUp sg sg)))
      (nmulUp cStiffUp (nmulUp drUp drUp)))
      (nmulUp (nmulUp cHshapeUp dxHi) dqUp)
  (SN.sub (SN.add g1Dn slTerm) (SN.pos qpUp), drUp)

def termLSlope (x1 p1Dn : ℕ) : SN :=
  let dHb := Nat.sub x1 cHbDn
  let pen1Up := Nat.add (ndivUp (nmulUp dHb dHb) 25) cHrUp
  SN.sub (SN.pos p1Dn) (SN.pos pen1Up)

def termSlTerm (x1 s0Dn s0Up s1Dn s1Up p1Dn : ℕ) : SN :=
  let lSlope := termLSlope x1 p1Dn
  if lSlope.neg then SN.negOf (nmulUp lSlope.mag (Nat.sub s0Up s1Dn))
  else SN.pos (nmulDn lSlope.mag (Nat.sub s0Dn s1Up))

def termEndpointPair (i x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn : ℕ) : SN × ℕ :=
  let g1Dn := termG1Dn x1 s1Up f1Dn nomDn
  let gamUp := if i == 5568 then cGam1Up else cGam0Up
  let dxHi := if Nat.ble 3776 i then Nat.sub x1 xHx else Nat.sub xHx x0
  if i == 5568 then termEvalEnd i gamUp chUp dxHi g1Dn s0Dn s0Up SN.zero
  else
    let slTerm := termSlTerm x1 s0Dn s0Up s1Dn s1Up p1Dn
    let r1 := termEvalEnd i gamUp chUp dxHi g1Dn s1Dn s1Up SN.zero
    let r0 := termEvalEnd i gamUp chUp dxHi g1Dn s0Dn s0Up slTerm
    (SN.smin r0.1 r1.1, Nat.max r0.2 r1.2)

def termEndpointFlags (i : ℕ) (minDn : SN) (driftUp : ℕ) : Bool :=
  let okFloor := (!minDn.neg) && Nat.ble cEarlySideUp minDn.mag
  let okRoot := Nat.ble cGapProvUp (Nat.mul 2 minDn.mag) ||
    (Nat.ble driftUp c2StiffRadDn &&
      Nat.ble (nmulUp c2StiffUp (Nat.sub cGapProvUp (Nat.mul 2 minDn.mag)))
        (nmulDn (Nat.sub c2StiffRadDn driftUp) (Nat.sub c2StiffRadDn driftUp)))
  let okOut := (Nat.ble 4091 i && Nat.ble i 4995) ||
    Nat.ble cGapProvUp (Nat.add minDn.mag cEarlySideDn)
  okFloor && okRoot && okOut

def terminalEndpointCheck (i x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn : ℕ) : Bool :=
  let pair := termEndpointPair i x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn
  termEndpointFlags i pair.1 pair.2

private theorem mul_exp20_sq_div (c x : ℝ) :
    Real.exp 20 * (x ^ 2 / c) = (1 / c * Real.exp (-20)) * (Real.exp 20 * x) ^ 2 := by
  have h : Real.exp (-20) * Real.exp 20 = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
  have he : Real.exp 20 * (x ^ 2 / c) = (Real.exp (-20) * Real.exp 20) * (Real.exp 20 * (x ^ 2 / c)) := by
    rw [h, one_mul]
  rw [he]; ring

private theorem termEvalEnd_sound {i gamUp chUp dxHi : ℕ} {g1Dn : SN} {ch : ℝ}
    {sDn sUp : ℕ} {slTerm : SN} {s : ℝ}
    (hch_nn : 0 ≤ ch) (hch_le : ch ≤ (chUp : ℝ) / S)
    (hsDn : (sDn : ℝ) / S ≤ s) (hsUp : s ≤ (sUp : ℝ) / S) (hs0 : 0 ≤ s)
    (hge3776 : 3776 ≤ i → s ≤ Real.exp 20 * survival 31.625)
    (hlt3776 : i < 3776 → Real.exp 20 * survival 31.625 ≤ s) :
    let dqR := |Real.exp 20 * survival 31.625 - s|
    let drR := s * (1.19 * ((gamUp : ℝ) / S) + 1.15 * ch) + 0.45 * dqR
    drR ≤ ((termEvalEnd i gamUp chUp dxHi g1Dn sDn sUp slTerm).2 : ℝ) / S ∧
    ((termEvalEnd i gamUp chUp dxHi g1Dn sDn sUp slTerm).1.toReal ≤
      g1Dn.toReal + slTerm.toReal -
        (5.2e7 * Real.exp (-20) * dqR ^ 2 + 2e-8 * dqR + 2e-8 * s +
         (1 / (4 * Terms.early.cut) * Real.exp (-20)) * (s * ch) ^ 2 +
         (1 / (4 * Terms.early.sensitivity) * Real.exp (-20)) * (s * ((gamUp : ℝ) / S)) ^ 2 +
         (1 / (4 * Terms.early.stiffness) * Real.exp (-20)) * drR ^ 2 +
         0.006 * ((dxHi : ℝ) / S) * dqR)) := by
  intro dqR drR
  have hc := terminal_constants_sound
  have hosh := orig_stop_hx_bounds
  set dqUp := if Nat.ble 3776 i then Nat.sub sHxUp sDn else Nat.sub sUp sHxDn
  have hdq : dqR ≤ (dqUp : ℝ) / S := by
    unfold dqR dqUp; split_ifs with h
    · have hle37 := Nat.ble_eq.mp h
      have hsle : s ≤ Real.exp 20 * survival 31.625 := hge3776 hle37
      rw [abs_of_nonneg (sub_nonneg.mpr hsle)]
      have hnat : sDn ≤ sHxUp := by
        have : (sDn : ℝ) / S ≤ (sHxUp : ℝ) / S := hsDn.trans (hsle.trans hosh.2.2.2.2.2.2.1)
        exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
      change _ ≤ ((sHxUp - sDn : ℕ) : ℝ) / S; rw [Nat.cast_sub hnat, sub_div]; linarith only [hsDn, hosh.2.2.2.2.2.2.1]
    · have hlt37 : i < 3776 := by by_contra hc'; push_neg at hc'; exact h (Nat.ble_eq.mpr hc')
      have hsge : Real.exp 20 * survival 31.625 ≤ s := hlt3776 hlt37
      rw [abs_of_nonpos (sub_nonpos.mpr hsge), neg_sub]
      have hnat : sHxDn ≤ sUp := by
        have : (sHxDn : ℝ) / S ≤ (sUp : ℝ) / S := hosh.2.2.2.2.2.1.trans (hsge.trans hsUp)
        exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
      change _ ≤ ((sUp - sHxDn : ℕ) : ℝ) / S; rw [Nat.cast_sub hnat, sub_div]; linarith only [hsUp, hosh.2.2.2.2.2.1]
  have hc119 : (1.19 : ℝ) ≤ (c119Up : ℝ) / S := by unfold c119Up S; norm_num
  have hc115 : (1.15 : ℝ) ≤ (c115Up : ℝ) / S := by unfold c115Up S; norm_num
  have hchd : (0.45 : ℝ) ≤ (cHdriftUp : ℝ) / S := by unfold cHdriftUp S; norm_num
  have hc2e8 : (2e-8 : ℝ) ≤ (c2e8Up : ℝ) / S := by unfold c2e8Up S; norm_num
  have hcsh : (0.006 : ℝ) ≤ (cHshapeUp : ℝ) / S := by unfold cHshapeUp S; norm_num
  have hdq_nn : 0 ≤ dqR := abs_nonneg _
  have hlin_dr : 1.19 * ((gamUp : ℝ) / S) + 1.15 * ch ≤
      ((Nat.add (nmulUp c119Up gamUp) (nmulUp c115Up chUp) : ℕ) : ℝ) / S := by
    rw [Nat.add_eq, Nat.cast_add, add_div]
    have h1 := (mul_le_mul_of_nonneg_right hc119 (div_nonneg (Nat.cast_nonneg gamUp) S_pos.le)).trans (le_nmulUp c119Up gamUp)
    have h2 := (mul_le_mul hc115 hch_le hch_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    linarith only [h1, h2]
  have hdr_le : drR ≤ ((termEvalEnd i gamUp chUp dxHi g1Dn sDn sUp slTerm).2 : ℝ) / S := by
    unfold drR termEvalEnd; dsimp only; rw [Nat.add_eq, Nat.cast_add, add_div]
    have hlin_nn : 0 ≤ 1.19 * ((gamUp : ℝ) / S) + 1.15 * ch :=
      add_nonneg (mul_nonneg (by norm_num) (div_nonneg (Nat.cast_nonneg _) S_pos.le))
        (mul_nonneg (by norm_num) hch_nn)
    have h1 := (mul_le_mul hsUp hlin_dr hlin_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    have h2 := (mul_le_mul hchd hdq hdq_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    linarith only [h1, h2]
  refine ⟨hdr_le, ?_⟩
  unfold termEvalEnd; dsimp only
  rw [SN.toReal_sub, SN.toReal_add, SN.toReal_pos]
  simp only [Nat.add_eq, Nat.cast_add, add_div]
  have hdq2 : dqR ^ 2 ≤ (nmulUp dqUp dqUp : ℝ) / S := by
    rw [sq]; exact (mul_le_mul hdq hdq hdq_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have ht1 := (mul_le_mul hc.2.2.2.2.2.2.2.1 hdq2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have ht2 := (mul_le_mul hc2e8 hdq hdq_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have ht3 := (mul_le_mul hc2e8 hsUp hs0 (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have hsc : s * ch ≤ (nmulUp sUp chUp : ℝ) / S :=
    (mul_le_mul hsUp hch_le hch_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have hsc2 : (s * ch) ^ 2 ≤ (nmulUp (nmulUp sUp chUp) (nmulUp sUp chUp) : ℝ) / S := by
    rw [sq]; exact (mul_le_mul hsc hsc (mul_nonneg hs0 hch_nn) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have ht4 := (mul_le_mul hc.2.2.2.2.2.2.2.2.1 hsc2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have hsg : s * ((gamUp : ℝ) / S) ≤ (nmulUp sUp gamUp : ℝ) / S :=
    (mul_le_mul_of_nonneg_right hsUp (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have hsg2 : (s * ((gamUp : ℝ) / S)) ^ 2 ≤ (nmulUp (nmulUp sUp gamUp) (nmulUp sUp gamUp) : ℝ) / S := by
    rw [sq]; exact (mul_le_mul hsg hsg (mul_nonneg hs0 (div_nonneg (Nat.cast_nonneg _) S_pos.le))
      (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have ht5 := (mul_le_mul hc.2.2.2.2.2.2.2.2.2.1 hsg2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have hdr_nn : 0 ≤ drR :=
    add_nonneg (mul_nonneg hs0 (add_nonneg (mul_nonneg (by norm_num) (div_nonneg (Nat.cast_nonneg _) S_pos.le))
      (mul_nonneg (by norm_num) hch_nn))) (mul_nonneg (by norm_num) hdq_nn)
  have hdr2 : drR ^ 2 ≤ (nmulUp (termEvalEnd i gamUp chUp dxHi g1Dn sDn sUp slTerm).2 (termEvalEnd i gamUp chUp dxHi g1Dn sDn sUp slTerm).2 : ℝ) / S := by
    rw [sq]; exact (mul_le_mul hdr_le hdr_le hdr_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have ht6 := (mul_le_mul hc.2.2.2.2.2.2.2.2.2.2.1 hdr2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  dsimp only [termEvalEnd] at ht6
  simp only [Nat.add_eq] at ht6
  have hsh1 : 0.006 * ((dxHi : ℝ) / S) ≤ (nmulUp cHshapeUp dxHi : ℝ) / S :=
    (mul_le_mul_of_nonneg_right hcsh (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have ht7 := (mul_le_mul hsh1 hdq hdq_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  linarith only [ht1, ht2, ht3, ht4, ht5, ht6, ht7]

private theorem termEndpointFlags_sound {i : Fin 5569} {C : Cell} {minDn : SN} {driftUp : ℕ}
    (hchk : termEndpointFlags i.val minDn driftUp = true)
    (hcell_bound : ∀ R, cell i R →
      minDn.toReal ≤ Real.exp 20 * (C.bill R).minimum Terms.early ∧
      Real.exp 20 * (C.bill R).drift ≤ (driftUp : ℝ) / S) :
    (∀ R, cell i R → (C.bill R).Test Terms.early earlyFloor provisional 0.004047) ∧
    (∀ R, cell i R → earlyFloor + (C.bill R).minimum Terms.early + earlySide < provisional →
      31.7788 < tick i ∧ tick i + 1 / 2048 < 32.221) := by
  have he20p : (0 : ℝ) < Real.exp 20 := Real.exp_pos 20
  have hc := terminal_constants_sound
  unfold termEndpointFlags at hchk
  have hp1_b := Bool.and_eq_true _ _ |>.mp hchk
  have hp2_b := Bool.and_eq_true _ _ |>.mp hp1_b.1
  have hokFloor := hp2_b.1
  have hokRoot := hp2_b.2
  have hokOut := hp1_b.2
  simp only [Bool.and_eq_true, Bool.not_eq_true', Nat.ble_eq] at hokFloor
  have hmin_eq : minDn.toReal = (minDn.mag : ℝ) / S := by
    rw [SN.toReal, hokFloor.1]; simp only [Bool.false_eq_true, if_false]
  refine ⟨fun R hR => ?_, fun R hR hlt => ?_⟩
  · obtain ⟨hminR0, hdriftR⟩ := hcell_bound R hR
    have hminR : (minDn.mag : ℝ) / S ≤ Real.exp 20 * (C.bill R).minimum Terms.early := hmin_eq ▸ hminR0
    constructor
    · change earlySide ≤ (C.bill R).minimum Terms.early
      exact le_of_mul_le_mul_left (hc.2.2.2.2.2.1.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hokFloor.2) S_pos.le).trans hminR)) he20p
    · intro hlt2
      simp only [Bool.or_eq_true, Bool.and_eq_true, Nat.ble_eq] at hokRoot
      rcases hokRoot with hge | ⟨hdr_le, hsq_le⟩
      · exfalso
        have hgap_e := mul_lt_mul_of_pos_left (show 2 * (C.bill R).minimum Terms.early < provisional - earlyFloor by linarith only [hlt2]) he20p
        have h1 : (cGapProvUp : ℝ) / S ≤ ((Nat.mul 2 minDn.mag : ℕ) : ℝ) / S :=
          div_le_div_of_nonneg_right (by exact_mod_cast hge) S_pos.le
        rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc] at h1
        have h2 : ((2 : ℕ) : ℝ) = 2 := by norm_num
        rw [h2] at h1; linarith only [hc.2.2.2.2.2.2.1, hminR, h1, hgap_e]
      · have h2r : Real.exp 20 * (C.bill R).drift ≤ 2 * Terms.early.stiffness * 0.004047 * Real.exp 20 :=
          hdriftR.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hdr_le) S_pos.le).trans hc.2.2.2.2.2.2.2.2.2.2.2.2)
        refine ⟨le_of_mul_le_mul_left (by linarith only [h2r]) he20p, ?_⟩
        apply le_of_mul_le_mul_left _ (sq_pos_of_pos he20p)
        have hlhs_eq : (Real.exp 20) ^ 2 * (2 * Terms.early.stiffness * (provisional - earlyFloor - 2 * (C.bill R).minimum Terms.early)) =
            (2 * Terms.early.stiffness * Real.exp 20) *
            (Real.exp 20 * (provisional - earlyFloor) - 2 * (Real.exp 20 * (C.bill R).minimum Terms.early)) := by ring
        have hrhs_eq : (Real.exp 20) ^ 2 * (2 * Terms.early.stiffness * 0.004047 - (C.bill R).drift) ^ 2 =
            (2 * Terms.early.stiffness * 0.004047 * Real.exp 20 - Real.exp 20 * (C.bill R).drift) ^ 2 := by ring
        rw [hlhs_eq, hrhs_eq]
        have hgap_nn : 0 ≤ Real.exp 20 * (provisional - earlyFloor) - 2 * (Real.exp 20 * (C.bill R).minimum Terms.early) := by
          have := mul_lt_mul_of_pos_left (show 2 * (C.bill R).minimum Terms.early < provisional - earlyFloor by linarith only [hlt2]) he20p
          linarith only [this]
        have hgap_le : Real.exp 20 * (provisional - earlyFloor) - 2 * (Real.exp 20 * (C.bill R).minimum Terms.early) ≤
            ((Nat.sub cGapProvUp (Nat.mul 2 minDn.mag) : ℕ) : ℝ) / S := by
          by_cases hsub : Nat.mul 2 minDn.mag ≤ cGapProvUp
          · change _ ≤ ((cGapProvUp - Nat.mul 2 minDn.mag : ℕ) : ℝ) / S
            rw [Nat.cast_sub hsub, Nat.mul_eq, Nat.cast_mul, sub_div, mul_div_assoc]
            have h2 : ((2 : ℕ) : ℝ) = 2 := by norm_num
            rw [h2]; linarith only [hc.2.2.2.2.2.2.1, hminR]
          · exfalso
            have hgt : (cGapProvUp : ℝ) / S < ((Nat.mul 2 minDn.mag : ℕ) : ℝ) / S :=
              div_lt_div_of_pos_right (by exact_mod_cast lt_of_not_ge hsub) S_pos
            rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc] at hgt
            have h2 : ((2 : ℕ) : ℝ) = 2 := by norm_num
            rw [h2] at hgt; linarith only [hc.2.2.2.2.2.2.1, hminR, hgap_nn, hgt]
        have hlhs := (mul_le_mul hc.2.2.2.2.2.2.2.2.2.2.2.1 hgap_le hgap_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
        have hdiff_ge : ((Nat.sub c2StiffRadDn driftUp : ℕ) : ℝ) / S ≤
            2 * Terms.early.stiffness * 0.004047 * Real.exp 20 - Real.exp 20 * (C.bill R).drift := by
          change ((c2StiffRadDn - driftUp : ℕ) : ℝ) / S ≤ _
          rw [Nat.cast_sub hdr_le, sub_div]; linarith only [hc.2.2.2.2.2.2.2.2.2.2.2.2, hdriftR]
        have hrhs : (nmulDn (Nat.sub c2StiffRadDn driftUp) (Nat.sub c2StiffRadDn driftUp) : ℝ) / S ≤
            (2 * Terms.early.stiffness * 0.004047 * Real.exp 20 - Real.exp 20 * (C.bill R).drift) ^ 2 := by
          rw [sq]; exact (nmulDn_le _ _).trans (mul_le_mul hdiff_ge hdiff_ge (div_nonneg (Nat.cast_nonneg _) S_pos.le) (by linarith only [h2r]))
        exact hlhs.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hsq_le) S_pos.le).trans hrhs)
  · obtain ⟨hminR0, _⟩ := hcell_bound R hR
    have hminR : (minDn.mag : ℝ) / S ≤ Real.exp 20 * (C.bill R).minimum Terms.early := hmin_eq ▸ hminR0
    simp only [Bool.or_eq_true, Bool.and_eq_true, Nat.ble_eq] at hokOut
    rcases hokOut with ⟨hlo, hhi⟩ | hge
    · unfold tick
      have h1 : (4091 : ℝ) ≤ i.val := by exact_mod_cast hlo
      have h2 : (i.val : ℝ) ≤ 4995 := by exact_mod_cast hhi
      constructor <;> linarith
    · exfalso
      have hgap_e := mul_lt_mul_of_pos_left (show (C.bill R).minimum Terms.early + earlySide < provisional - earlyFloor by linarith only [hlt]) he20p
      have h1 : (cGapProvUp : ℝ) / S ≤ ((Nat.add minDn.mag cEarlySideDn : ℕ) : ℝ) / S :=
        div_le_div_of_nonneg_right (by exact_mod_cast hge) S_pos.le
      rw [Nat.add_eq, Nat.cast_add, add_div] at h1
      linarith only [hc.2.2.2.2.2.2.1, hc.2.2.2.2.1, hminR, h1, hgap_e]

private theorem termBill_bounds {C : Cell} {R : ℝ} {gam dx : ℝ}
    (hch_nn : 0 ≤ C.change) (hgamR : gamma R ≤ gam) (hdxR : |R - 31.625| ≤ dx) :
    let sR := Real.exp 20 * survival R
    let sHx := Real.exp 20 * survival 31.625
    Real.exp 20 * (C.bill R).drift ≤ sR * (1.19 * gam + 1.15 * C.change) + 0.45 * |sHx - sR| ∧
    Real.exp 20 * (toll 31.625 R 28.03320904 0.085739478 + TerminalGrid.nominal C R) -
        (5.2e7 * Real.exp (-20) * |sHx - sR| ^ 2 + 2e-8 * |sHx - sR| + 2e-8 * sR +
         (1 / (4 * Terms.early.cut) * Real.exp (-20)) * (sR * C.change) ^ 2 +
         (1 / (4 * Terms.early.sensitivity) * Real.exp (-20)) * (sR * gam) ^ 2 +
         (1 / (4 * Terms.early.stiffness) * Real.exp (-20)) *
           (sR * (1.19 * gam + 1.15 * C.change) + 0.45 * |sHx - sR|) ^ 2 +
         0.006 * dx * |sHx - sR|) ≤
      Real.exp 20 * (C.bill R).minimum Terms.early := by
  intro sR sHx
  have he20p : (0 : ℝ) < Real.exp 20 := Real.exp_pos 20
  have hdq_eq : Real.exp 20 * |dq 31.625 R| = |sHx - sR| := by
    rw [dq, Cal.F_tail, Cal.F_tail]
    conv_lhs => rw [← abs_of_pos he20p]
    rw [← abs_mul]; congr 1; ring
  have hbill_drift : Real.exp 20 * (C.bill R).drift ≤
      sR * (1.19 * gam + 1.15 * C.change) + 0.45 * |sHx - sR| := by
    unfold Cell.bill Quote.price Cell.offer Endpoint.early; dsimp only
    rw [mul_add, ← mul_assoc, mul_left_comm (Real.exp 20) 0.45, hdq_eq]
    have h1 : 1.19 * gamma R + 1.15 * C.change ≤ 1.19 * gam + 1.15 * C.change := by linarith only [hgamR]
    linarith only [mul_le_mul_of_nonneg_left h1 (mul_pos he20p (survival_pos R)).le]
  refine ⟨hbill_drift, ?_⟩
  unfold Price.minimum Cell.bill Quote.price Cell.offer Endpoint.charge Endpoint.penalty Endpoint.rate
    Endpoint.early squareDebit; dsimp only
  have hsq1 : Real.exp 20 * (5.2e7 * dq 31.625 R ^ 2) = 5.2e7 * Real.exp (-20) * |sHx - sR| ^ 2 := by
    rw [← sq_abs (dq 31.625 R), ← hdq_eq, mul_pow, sq (Real.exp 20)]
    have h1 : Real.exp (-20) * Real.exp 20 = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
    calc Real.exp 20 * (5.2e7 * |dq 31.625 R| ^ 2)
        = 5.2e7 * (1 * (Real.exp 20 * |dq 31.625 R| ^ 2)) := by ring
      _ = 5.2e7 * ((Real.exp (-20) * Real.exp 20) * (Real.exp 20 * |dq 31.625 R| ^ 2)) := by rw [h1]
      _ = _ := by ring
  have hsq_cut : Real.exp 20 * ((survival R * C.change) ^ 2 / (4 * Terms.early.cut)) =
      (1 / (4 * Terms.early.cut) * Real.exp (-20)) * (sR * C.change) ^ 2 := by
    rw [mul_exp20_sq_div]; congr 1; unfold sR; ring
  have hsq_sens : Real.exp 20 * ((survival R * gamma R) ^ 2 / (4 * Terms.early.sensitivity)) ≤
      (1 / (4 * Terms.early.sensitivity) * Real.exp (-20)) * (sR * gam) ^ 2 := by
    rw [mul_exp20_sq_div]
    have hle : (Real.exp 20 * (survival R * gamma R)) ^ 2 ≤ (sR * gam) ^ 2 := by
      apply pow_le_pow_left₀ (mul_nonneg he20p.le (mul_nonneg (survival_pos R).le (gamma_bounds R).1))
      unfold sR; rw [← mul_assoc]; exact mul_le_mul_of_nonneg_left hgamR (mul_pos he20p (survival_pos R)).le
    exact mul_le_mul_of_nonneg_left hle (mul_nonneg (div_nonneg (by norm_num) (by unfold Terms.early; norm_num)) (Real.exp_pos _).le)
  have hsq_stiff : Real.exp 20 * ((C.bill R).drift ^ 2 / (4 * Terms.early.stiffness)) ≤
      (1 / (4 * Terms.early.stiffness) * Real.exp (-20)) *
        (sR * (1.19 * gam + 1.15 * C.change) + 0.45 * |sHx - sR|) ^ 2 := by
    rw [mul_exp20_sq_div]
    have hdr0 : 0 ≤ Real.exp 20 * (C.bill R).drift := by
      unfold Cell.bill Quote.price Cell.offer Endpoint.early; dsimp only
      have hgnn := (gamma_bounds R).1
      exact mul_nonneg he20p.le (add_nonneg (mul_nonneg (survival_pos R).le (by linarith only [hgnn, hch_nn]))
        (mul_nonneg (by norm_num) (abs_nonneg _)))
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hdr0 hbill_drift 2)
      (mul_nonneg (div_nonneg (by norm_num) (by unfold Terms.early; norm_num)) (Real.exp_pos _).le)
  have hsh_t : Real.exp 20 * (0.006 * |R - 31.625| * |dq 31.625 R|) ≤ 0.006 * dx * |sHx - sR| := by
    have heq : Real.exp 20 * (0.006 * |R - 31.625| * |dq 31.625 R|) = 0.006 * |R - 31.625| * |sHx - sR| := by
      rw [← hdq_eq]; ring
    rw [heq]; exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hdxR (by norm_num)) (abs_nonneg _)
  have h2e8_1 : Real.exp 20 * ((2e-8 + 0.45 * |0|) * |dq 31.625 R|) = 2e-8 * |sHx - sR| := by
    simp only [abs_zero, mul_zero, add_zero]; rw [← hdq_eq]; ring
  have h2e8_2 : Real.exp 20 * (2e-8 * survival R) = 2e-8 * sR := by unfold sR; ring
  have hbill_dr_eq : (survival R * (1.19 * gamma R + 1.15 * C.change) + 0.45 * |dq 31.625 R|) = (C.bill R).drift := rfl
  rw [hbill_dr_eq]
  linarith only [hsq1, hsq_cut, hsq_sens, hsq_stiff, hsh_t, h2e8_1, h2e8_2]

private theorem termConcave_step {s1 s0 sR sHx g1 lSlope ch gam dx σ mVal dVal : ℝ}
    (hsR_mem : sR ∈ Icc s1 s0)
    (hdq_lin : ∀ s ∈ Icc s1 s0, |sHx - s| = σ * (s - sHx))
    (hm1 : mVal ≤ g1 -
      (5.2e7 * Real.exp (-20) * |sHx - s1| ^ 2 + 2e-8 * |sHx - s1| + 2e-8 * s1 +
       (1 / (4 * Terms.early.cut) * Real.exp (-20)) * (s1 * ch) ^ 2 +
       (1 / (4 * Terms.early.sensitivity) * Real.exp (-20)) * (s1 * gam) ^ 2 +
       (1 / (4 * Terms.early.stiffness) * Real.exp (-20)) *
         (s1 * (1.19 * gam + 1.15 * ch) + 0.45 * |sHx - s1|) ^ 2 +
       0.006 * dx * |sHx - s1|))
    (hm0 : mVal ≤ g1 + lSlope * (s0 - s1) -
      (5.2e7 * Real.exp (-20) * |sHx - s0| ^ 2 + 2e-8 * |sHx - s0| + 2e-8 * s0 +
       (1 / (4 * Terms.early.cut) * Real.exp (-20)) * (s0 * ch) ^ 2 +
       (1 / (4 * Terms.early.sensitivity) * Real.exp (-20)) * (s0 * gam) ^ 2 +
       (1 / (4 * Terms.early.stiffness) * Real.exp (-20)) *
         (s0 * (1.19 * gam + 1.15 * ch) + 0.45 * |sHx - s0|) ^ 2 +
       0.006 * dx * |sHx - s0|))
    (hd1 : s1 * (1.19 * gam + 1.15 * ch) + 0.45 * |sHx - s1| ≤ dVal)
    (hd0 : s0 * (1.19 * gam + 1.15 * ch) + 0.45 * |sHx - s0| ≤ dVal) :
    mVal ≤ g1 + lSlope * (sR - s1) -
      (5.2e7 * Real.exp (-20) * |sHx - sR| ^ 2 + 2e-8 * |sHx - sR| + 2e-8 * sR +
       (1 / (4 * Terms.early.cut) * Real.exp (-20)) * (sR * ch) ^ 2 +
       (1 / (4 * Terms.early.sensitivity) * Real.exp (-20)) * (sR * gam) ^ 2 +
       (1 / (4 * Terms.early.stiffness) * Real.exp (-20)) *
         (sR * (1.19 * gam + 1.15 * ch) + 0.45 * |sHx - sR|) ^ 2 +
       0.006 * dx * |sHx - sR|) ∧
    sR * (1.19 * gam + 1.15 * ch) + 0.45 * |sHx - sR| ≤ dVal := by
  have hs10 : s1 ≤ s0 := hsR_mem.1.trans hsR_mem.2
  set α : ℝ := (1.19 * gam + 1.15 * ch) + 0.45 * σ
  set β : ℝ := -0.45 * σ * sHx
  have hD_eq : ∀ s ∈ Icc s1 s0, s * (1.19 * gam + 1.15 * ch) + 0.45 * |sHx - s| = α * s + β := by
    intro s hs; rw [hdq_lin s hs]; unfold α β; ring
  have hdrift : sR * (1.19 * gam + 1.15 * ch) + 0.45 * |sHx - sR| ≤ dVal := by
    rw [hD_eq sR hsR_mem]
    rw [hD_eq s1 ⟨le_rfl, hs10⟩] at hd1
    rw [hD_eq s0 ⟨hs10, le_rfl⟩] at hd0
    by_cases ha : 0 ≤ α
    · exact (add_le_add_right (mul_le_mul_of_nonneg_left hsR_mem.2 ha) β).trans hd0
    · exact (add_le_add_right (mul_le_mul_of_nonpos_left hsR_mem.1 (le_of_not_ge ha)) β).trans hd1
  refine ⟨?_, hdrift⟩
  set c1 : ℝ := 5.2e7 * Real.exp (-20)
  set c2 : ℝ := 1 / (4 * Terms.early.cut) * Real.exp (-20)
  set c3 : ℝ := 1 / (4 * Terms.early.sensitivity) * Real.exp (-20)
  set c4 : ℝ := 1 / (4 * Terms.early.stiffness) * Real.exp (-20)
  set A_q : ℝ := c1 * σ ^ 2 + c2 * ch ^ 2 + c3 * gam ^ 2 + c4 * α ^ 2
  have hAq_nn : 0 ≤ A_q := by
    have he_nn : (0 : ℝ) ≤ Real.exp (-20) := (Real.exp_pos (-20)).le
    have h1 : 0 ≤ c1 * σ ^ 2 := mul_nonneg (mul_nonneg (by norm_num) he_nn) (sq_nonneg _)
    have h2 : 0 ≤ c2 * ch ^ 2 := mul_nonneg (mul_nonneg (div_nonneg (by norm_num) (by unfold Terms.early; norm_num)) he_nn) (sq_nonneg _)
    have h3 : 0 ≤ c3 * gam ^ 2 := mul_nonneg (mul_nonneg (div_nonneg (by norm_num) (by unfold Terms.early; norm_num)) he_nn) (sq_nonneg _)
    have h4 : 0 ≤ c4 * α ^ 2 := mul_nonneg (mul_nonneg (div_nonneg (by norm_num) (by unfold Terms.early; norm_num)) he_nn) (sq_nonneg _)
    unfold A_q; linarith only [h1, h2, h3, h4]
  set B_q : ℝ := lSlope + c1 * 2 * σ ^ 2 * sHx - 2e-8 * σ - 2e-8 - c4 * (2 * α * β) - 0.006 * dx * σ
  set C_q : ℝ := g1 - lSlope * s1 - c1 * σ ^ 2 * sHx ^ 2 + 2e-8 * σ * sHx - c4 * β ^ 2 + 0.006 * dx * σ * sHx
  have hQ_eq : ∀ s ∈ Icc s1 s0,
      g1 + lSlope * (s - s1) -
        (c1 * |sHx - s| ^ 2 + 2e-8 * |sHx - s| + 2e-8 * s +
         c2 * (s * ch) ^ 2 + c3 * (s * gam) ^ 2 +
         c4 * (s * (1.19 * gam + 1.15 * ch) + 0.45 * |sHx - s|) ^ 2 +
         0.006 * dx * |sHx - s|) = C_q + B_q * s - A_q * s ^ 2 := by
    intro s hs; rw [hD_eq s hs, hdq_lin s hs]; unfold A_q B_q C_q; ring
  have hQ1 := hQ_eq s1 ⟨le_rfl, hs10⟩
  have hQ0 := hQ_eq s0 ⟨hs10, le_rfl⟩
  have hQR := hQ_eq sR hsR_mem
  have hmin_le : mVal ≤ min (C_q + B_q * s1 - A_q * s1 ^ 2) (C_q + B_q * s0 - A_q * s0 ^ 2) :=
    le_min (by linarith only [hm1, hQ1]) (by linarith only [hm0, hQ0])
  have hQ_sR := concave_quad_min (b := B_q) (c := C_q) hAq_nn hsR_mem
  linarith only [hmin_le, hQ_sR, hQR]

private theorem termG1Dn_sound {C : Cell} {y1 : ℝ} {x1 s1Up f1Dn nomDn : ℕ}
    (hy1_le : y1 ≤ 32.5) (hx1 : (x1 : ℝ) / S = y1)
    (hs1Up : Real.exp 20 * survival y1 ≤ (s1Up : ℝ) / S)
    (hf1Dn : (f1Dn : ℝ) / S ≤ Real.exp 20 * sourcePDF y1)
    (hnom : (nomDn : ℝ) / S ≤ Real.exp 20 * TerminalGrid.nominal C y1) :
    (termG1Dn x1 s1Up f1Dn nomDn).toReal ≤
      Real.exp 20 * (toll 31.625 y1 28.03320904 0.085739478 + TerminalGrid.nominal C y1) := by
  have he20p : (0 : ℝ) < Real.exp 20 := Real.exp_pos 20
  have hc := terminal_constants_sound
  have hosh := orig_stop_hx_bounds
  have hxHx_eq : (xHx : ℝ) / S = 31.625 := by unfold xHx S; norm_num
  set ctHxDn := SN.sub (SN.pos (nmulDn cTailSDn sHxDn)) (SN.pos (nmulUp (Nat.sub cTwoBUp xHx) fHxUp))
  set ct1Up := SN.sub (SN.pos (nmulUp cTailSUp s1Up)) (SN.pos (nmulDn (Nat.sub cTwoBDn x1) f1Dn))
  rw [mul_add, toll_tail, mul_sub]
  have hHx : ctHxDn.toReal ≤ Real.exp 20 * tailPrice 28.03320904 0.085739478 31.625 := by
    unfold tailPrice ctHxDn; rw [SN.toReal_sub, SN.toReal_pos, SN.toReal_pos]
    have h1 : (nmulDn cTailSDn sHxDn : ℝ) / S ≤
        (1 + 28.03320904 ^ 2 / 25 + 0.085739478) * (Real.exp 20 * survival 31.625) :=
      (nmulDn_le _ _).trans (mul_le_mul hc.1 hosh.2.2.2.2.2.1 (div_nonneg (Nat.cast_nonneg _) S_pos.le) (by norm_num))
    have h2 : (2 * 28.03320904 - 31.625) * (Real.exp 20 * sourcePDF 31.625) ≤
        (nmulUp (Nat.sub cTwoBUp xHx) fHxUp : ℝ) / S := by
      have hsub : 2 * (28.03320904 : ℝ) - 31.625 ≤ ((Nat.sub cTwoBUp xHx : ℕ) : ℝ) / S := by
        have hle : xHx ≤ cTwoBUp := by unfold xHx cTwoBUp; omega
        change _ ≤ ((cTwoBUp - xHx : ℕ) : ℝ) / S
        rw [Nat.cast_sub hle, sub_div, hxHx_eq]; linarith only [hc.2.2.2.1]
      exact (mul_le_mul hsub hosh.2.2.2.2.2.2.2 (mul_pos he20p (sourcePDF_pos _)).le
        (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    linarith only [h1, h2]
  have hy1_tp : Real.exp 20 * tailPrice 28.03320904 0.085739478 y1 ≤ ct1Up.toReal := by
    unfold tailPrice ct1Up; rw [SN.toReal_sub, SN.toReal_pos, SN.toReal_pos]
    have h1 : (1 + 28.03320904 ^ 2 / 25 + 0.085739478) * (Real.exp 20 * survival y1) ≤
        (nmulUp cTailSUp s1Up : ℝ) / S :=
      (mul_le_mul hc.2.1 hs1Up (mul_pos he20p (survival_pos _)).le (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
        (le_nmulUp _ _)
    have hx1_le : x1 ≤ cTwoBDn := by
      have h56 : (56 : ℝ) ≤ (cTwoBDn : ℝ) / S := by unfold cTwoBDn S; norm_num
      have : (x1 : ℝ) / S ≤ (cTwoBDn : ℝ) / S := by rw [hx1]; linarith only [hy1_le, h56]
      exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
    have h2 : (nmulDn (Nat.sub cTwoBDn x1) f1Dn : ℝ) / S ≤
        (2 * 28.03320904 - y1) * (Real.exp 20 * sourcePDF y1) := by
      have hsub : ((Nat.sub cTwoBDn x1 : ℕ) : ℝ) / S ≤ 2 * (28.03320904 : ℝ) - y1 := by
        change ((cTwoBDn - x1 : ℕ) : ℝ) / S ≤ _; rw [Nat.cast_sub hx1_le, sub_div, hx1]; linarith only [hc.2.2.1]
      exact (nmulDn_le _ _).trans (mul_le_mul hsub hf1Dn (div_nonneg (Nat.cast_nonneg _) S_pos.le) (by linarith only [hy1_le]))
    linarith only [h1, h2]
  unfold termG1Dn; rw [SN.toReal_add, SN.toReal_sub, SN.toReal_pos]
  change ctHxDn.toReal - ct1Up.toReal + (nomDn : ℝ) / S ≤ _
  linarith only [hHx, hy1_tp, hnom]

private theorem termEndpointPair_eq_5568 (i x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn : ℕ)
    (hbt : (i == 5568) = true) :
    termEndpointPair i x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn =
      termEvalEnd i (if i == 5568 then cGam1Up else cGam0Up) chUp
        (if Nat.ble 3776 i then Nat.sub x1 xHx else Nat.sub xHx x0)
        (termG1Dn x1 s1Up f1Dn nomDn) s0Dn s0Up SN.zero := by
  unfold termEndpointPair; dsimp only; rw [if_pos hbt]

private theorem sn_scale_le (a : SN) {s0Dn s0Up s1Dn s1Up : ℕ} {s0 s1 : ℝ}
    (hs0Dn : (s0Dn : ℝ) / S ≤ s0) (hs0Up : s0 ≤ (s0Up : ℝ) / S)
    (hs1Dn : (s1Dn : ℝ) / S ≤ s1) (hs1Up : s1 ≤ (s1Up : ℝ) / S)
    (hs10 : s1 ≤ s0) :
    (if a.neg then SN.negOf (nmulUp a.mag (Nat.sub s0Up s1Dn))
     else SN.pos (nmulDn a.mag (Nat.sub s0Dn s1Up))).toReal ≤ a.toReal * (s0 - s1) := by
  have hs01_nn : 0 ≤ s0 - s1 := sub_nonneg.mpr hs10
  split_ifs with hn
  · rw [SN.toReal_negOf]
    have hl_eq : a.toReal = -((a.mag : ℝ) / S) := by rw [SN.toReal, if_pos hn]
    have hs_le : s0 - s1 ≤ ((Nat.sub s0Up s1Dn : ℕ) : ℝ) / S := by
      have hle : s1Dn ≤ s0Up := by
        have : (s1Dn : ℝ) / S ≤ (s0Up : ℝ) / S := hs1Dn.trans (hs10.trans hs0Up)
        exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
      change _ ≤ ((s0Up - s1Dn : ℕ) : ℝ) / S; rw [Nat.cast_sub hle, sub_div]; linarith only [hs0Up, hs1Dn]
    have hm := (mul_le_mul_of_nonneg_left hs_le (div_nonneg (Nat.cast_nonneg a.mag) S_pos.le)).trans
      (le_nmulUp a.mag (Nat.sub s0Up s1Dn))
    rw [hl_eq]; linarith only [hm]
  · rw [SN.toReal_pos]
    have hl_eq : a.toReal = (a.mag : ℝ) / S := by rw [SN.toReal, if_neg hn]
    have hs_ge : ((Nat.sub s0Dn s1Up : ℕ) : ℝ) / S ≤ s0 - s1 := by
      by_cases hle : s1Up ≤ s0Dn
      · change ((s0Dn - s1Up : ℕ) : ℝ) / S ≤ _; rw [Nat.cast_sub hle, sub_div]; linarith only [hs0Dn, hs1Up]
      · change ((s0Dn - s1Up : ℕ) : ℝ) / S ≤ _; rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]; exact hs01_nn
    have hm := (nmulDn_le a.mag (Nat.sub s0Dn s1Up)).trans
      (mul_le_mul_of_nonneg_left hs_ge (div_nonneg (Nat.cast_nonneg a.mag) S_pos.le))
    rw [hl_eq]; exact hm

private theorem termSlTerm_le (x1 s0Dn s0Up s1Dn s1Up p1Dn : ℕ) {s0 s1 : ℝ}
    (hs0Dn : (s0Dn : ℝ) / S ≤ s0) (hs0Up : s0 ≤ (s0Up : ℝ) / S)
    (hs1Dn : (s1Dn : ℝ) / S ≤ s1) (hs1Up : s1 ≤ (s1Up : ℝ) / S)
    (hs10 : s1 ≤ s0) :
    (termSlTerm x1 s0Dn s0Up s1Dn s1Up p1Dn).toReal ≤ (termLSlope x1 p1Dn).toReal * (s0 - s1) :=
  sn_scale_le (termLSlope x1 p1Dn) hs0Dn hs0Up hs1Dn hs1Up hs10

private theorem termLSlope_le {C : Cell} {y1 : ℝ} {x1 p1Dn : ℕ}
    (hy1_ge : 29.78125 ≤ y1) (hx1 : (x1 : ℝ) / S = y1) (hp1 : (p1Dn : ℝ) / S ≤ C.price y1) :
    (termLSlope x1 p1Dn).toReal ≤ C.price y1 - ((y1 - 28.03320904) ^ 2 / 25 + 0.085739478) := by
  have hhb : (cHbDn : ℝ) / S ≤ 28.03320904 := by unfold cHbDn S; norm_num
  have hhr : (0.085739478 : ℝ) ≤ (cHrUp : ℝ) / S := by unfold cHrUp S; norm_num
  have hx1_ge : cHbDn ≤ x1 := by
    have : (cHbDn : ℝ) / S ≤ (x1 : ℝ) / S := by rw [hx1]; linarith only [hy1_ge, hhb]
    exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
  set dHb := Nat.sub x1 cHbDn
  set pen1Up := Nat.add (ndivUp (nmulUp dHb dHb) 25) cHrUp
  have hd_le : y1 - 28.03320904 ≤ (dHb : ℝ) / S := by
    unfold dHb; change _ ≤ ((x1 - cHbDn : ℕ) : ℝ) / S
    rw [Nat.cast_sub hx1_ge, sub_div, hx1]; linarith only [hhb]
  have hd_sq : (y1 - 28.03320904) ^ 2 ≤ (nmulUp dHb dHb : ℝ) / S := by
    rw [sq]; exact (mul_le_mul hd_le hd_le (by linarith only [hy1_ge])
      (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have hpen_le : (y1 - 28.03320904) ^ 2 / 25 + 0.085739478 ≤ (pen1Up : ℝ) / S := by
    unfold pen1Up; rw [Nat.add_eq, Nat.cast_add, add_div]
    have hdiv := (div_le_div_of_nonneg_right hd_sq (by norm_num : (0 : ℝ) ≤ 25)).trans (le_ndivUp _ (by decide : 0 < 25))
    linarith only [hdiv, hhr]
  unfold termLSlope; rw [SN.toReal_sub, SN.toReal_pos, SN.toReal_pos]; linarith only [hp1, hpen_le]

private theorem termEndpointPair_eq_ne (i x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn : ℕ)
    (hbf : (i == 5568) = false) :
    (termEndpointPair i x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn).1 =
      SN.smin
        (termEvalEnd i (if i == 5568 then cGam1Up else cGam0Up) chUp
          (if Nat.ble 3776 i then Nat.sub x1 xHx else Nat.sub xHx x0)
          (termG1Dn x1 s1Up f1Dn nomDn) s0Dn s0Up (termSlTerm x1 s0Dn s0Up s1Dn s1Up p1Dn)).1
        (termEvalEnd i (if i == 5568 then cGam1Up else cGam0Up) chUp
          (if Nat.ble 3776 i then Nat.sub x1 xHx else Nat.sub xHx x0)
          (termG1Dn x1 s1Up f1Dn nomDn) s1Dn s1Up SN.zero).1 ∧
    (termEndpointPair i x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn).2 =
      Nat.max
        (termEvalEnd i (if i == 5568 then cGam1Up else cGam0Up) chUp
          (if Nat.ble 3776 i then Nat.sub x1 xHx else Nat.sub xHx x0)
          (termG1Dn x1 s1Up f1Dn nomDn) s0Dn s0Up (termSlTerm x1 s0Dn s0Up s1Dn s1Up p1Dn)).2
        (termEvalEnd i (if i == 5568 then cGam1Up else cGam0Up) chUp
          (if Nat.ble 3776 i then Nat.sub x1 xHx else Nat.sub xHx x0)
          (termG1Dn x1 s1Up f1Dn nomDn) s1Dn s1Up SN.zero).2 := by
  unfold termEndpointPair; dsimp only
  simp only [hbf, Bool.false_eq_true, if_false]; exact ⟨trivial, trivial⟩

set_option maxHeartbeats 800000 in
theorem terminalEndpointCheck_sound {i : Fin 5569} {C : Cell}
    {x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn : ℕ}
    (_hy : C.y = tick i)
    (hch_nn : 0 ≤ C.change) (hch_le : C.change ≤ (chUp : ℝ) / S)
    (hx0 : (x0 : ℝ) / S = tick i)
    (hx1 : (x1 : ℝ) / S = if i.val = 5568 then 32.5 else tick i + 1 / 2048)
    (hs0Dn : (s0Dn : ℝ) / S ≤ Real.exp 20 * survival (tick i))
    (hs0Up : Real.exp 20 * survival (tick i) ≤ (s0Up : ℝ) / S)
    (hs1Dn : (s1Dn : ℝ) / S ≤ Real.exp 20 * survival (if i.val = 5568 then 32.5 else tick i + 1 / 2048))
    (hs1Up : Real.exp 20 * survival (if i.val = 5568 then 32.5 else tick i + 1 / 2048) ≤ (s1Up : ℝ) / S)
    (hf1Dn : (f1Dn : ℝ) / S ≤ Real.exp 20 * sourcePDF (if i.val = 5568 then 32.5 else tick i + 1 / 2048))
    (hnom : (nomDn : ℝ) / S ≤ Real.exp 20 * TerminalGrid.nominal C (if i.val = 5568 then 32.5 else tick i + 1 / 2048))
    (hp1 : (p1Dn : ℝ) / S ≤ C.price (if i.val = 5568 then 32.5 else tick i + 1 / 2048))
    (hchk : terminalEndpointCheck i.val x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn = true) :
    (∀ R, cell i R → (C.bill R).Test Terms.early earlyFloor provisional 0.004047) ∧
    (∀ R, cell i R → earlyFloor + (C.bill R).minimum Terms.early + earlySide < provisional →
      31.7788 < tick i ∧ tick i + 1 / 2048 < 32.221) := by
  have he20p : (0 : ℝ) < Real.exp 20 := Real.exp_pos 20
  have hc := terminal_constants_sound
  have hosh := orig_stop_hx_bounds
  set y0 : ℝ := tick i
  set y1 : ℝ := if i.val = 5568 then 32.5 else tick i + 1 / 2048
  have hy0_ge : 29.78125 ≤ y0 := by
    unfold y0 tick; linarith [div_nonneg (Nat.cast_nonneg (α := ℝ) i.val) (by norm_num : (0 : ℝ) ≤ 2048)]
  have hy1_le : y1 ≤ 32.5 := by
    unfold y1; split_ifs with h
    · exact le_rfl
    · unfold tick; have hi : (i.val : ℝ) + 1 ≤ 5568 := by exact_mod_cast (show i.val + 1 ≤ 5568 by omega)
      linarith
  have hy0_le_y1 : y0 ≤ y1 := by
    unfold y0 y1; split_ifs with h
    · unfold tick; rw [h]; norm_num
    · linarith
  have hxHx_eq : (xHx : ℝ) / S = 31.625 := by unfold xHx S; norm_num
  -- Set up abbreviations matching termEndpointPair without expanding hchk!
  set pair := termEndpointPair i.val x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn
  set minDn := pair.1
  set driftUp := pair.2
  set g1Dn := termG1Dn x1 s1Up f1Dn nomDn
  set gamUp := if i.val == 5568 then cGam1Up else cGam0Up
  set dxHi := if Nat.ble 3776 i.val then Nat.sub x1 xHx else Nat.sub xHx x0
  have hg1 : g1Dn.toReal ≤ Real.exp 20 * (toll 31.625 y1 28.03320904 0.085739478 + TerminalGrid.nominal C y1) :=
    termG1Dn_sound hy1_le hx1 hs1Up hf1Dn hnom
  -- Bound gamma R ≤ gamUp / S and |R - 31.625| ≤ dxHi / S for any R with cell i R:
  have hgam_le : ∀ R, cell i R → gamma R ≤ (gamUp : ℝ) / S := by
    intro R hR; unfold gamma gamUp
    by_cases h5568 : i.val = 5568
    · simp only [h5568, beq_self_eq_true, if_true]
      split_ifs with hEq
      · rw [hEq]; unfold TerminalGrid.rate cGam1Up S; norm_num
      · unfold TerminalGrid.rate cGam1Up S; norm_num
    · have hne : R ≠ 32.5 := by
        intro hEq; subst hEq
        have : tick i + 1 / 2048 ≤ 32.5 := by
          unfold tick; have : (i.val : ℝ) + 1 ≤ 5568 := by exact_mod_cast (show i.val + 1 ≤ 5568 by omega)
          linarith
        linarith [hR.2.1]
      have hbf : (i.val == 5568) = false := beq_false_of_ne h5568
      simp only [hbf, Bool.false_eq_true, if_false, hne, if_false]
      unfold TerminalGrid.rate cGam0Up S; norm_num
  have hdx_le : ∀ R, cell i R → |R - 31.625| ≤ (dxHi : ℝ) / S := by
    intro R hR
    have hR_le : R ≤ y1 := by
      unfold y1; split_ifs with h
      · exact hR.2.2
      · exact hR.2.1.le
    unfold dxHi; split_ifs with hge
    · have h3776 : 3776 ≤ i.val := Nat.ble_eq.mp hge
      have hge31 : 31.625 ≤ y0 := by
        unfold y0 tick; have : (3776 : ℝ) ≤ i.val := by exact_mod_cast h3776
        linarith
      have hxle : xHx ≤ x1 := by
        have : (xHx : ℝ) / S ≤ (x1 : ℝ) / S := by rw [hxHx_eq, hx1]; linarith [hy0_le_y1]
        exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
      change _ ≤ ((x1 - xHx : ℕ) : ℝ) / S
      rw [Nat.cast_sub hxle, sub_div, hx1, hxHx_eq, abs_of_nonneg (by linarith [hR.1])]
      linarith
    · have hlt3776 : i.val < 3776 := by
        by_contra hc'; push_neg at hc'; exact hge (Nat.ble_eq.mpr hc')
      have hle31 : y1 ≤ 31.625 := by
        unfold y1; split_ifs with h
        · omega
        · unfold tick; have : (i.val : ℝ) + 1 ≤ 3776 := by exact_mod_cast (show i.val + 1 ≤ 3776 by omega)
          linarith
      have hxle : x0 ≤ xHx := by
        have : (x0 : ℝ) / S ≤ (xHx : ℝ) / S := by rw [hx0, hxHx_eq]; linarith [hy0_le_y1]
        exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
      change _ ≤ ((xHx - x0 : ℕ) : ℝ) / S
      rw [Nat.cast_sub hxle, sub_div, hx0, hxHx_eq, abs_of_nonpos (by linarith [hR_le])]
      linarith [hR.1]
  set evalEnd := termEvalEnd i.val gamUp chUp dxHi g1Dn
  -- Now prove for EVERY R with `cell i R`:
  --   `minDn.toReal ≤ exp 20 * (C.bill R).minimum Terms.early` and `exp 20 * (C.bill R).drift ≤ driftUp / S`!
  have hcell_bound : ∀ R, cell i R →
      minDn.toReal ≤ Real.exp 20 * (C.bill R).minimum Terms.early ∧
      Real.exp 20 * (C.bill R).drift ≤ (driftUp : ℝ) / S := by
    intro R hR
    have hR_mem : R ∈ Icc y0 y1 := by
      refine ⟨hR.1, ?_⟩
      unfold y1; split_ifs with h
      · exact hR.2.2
      · exact hR.2.1.le
    set sR := Real.exp 20 * survival R
    set s0 := Real.exp 20 * survival y0
    set s1 := Real.exp 20 * survival y1
    set sHx := Real.exp 20 * survival 31.625
    have hsR_mem : sR ∈ Icc s1 s0 :=
      ⟨mul_le_mul_of_nonneg_left (survival_mono hR_mem.2) he20p.le,
       mul_le_mul_of_nonneg_left (survival_mono hR_mem.1) he20p.le⟩
    have hsign_ge : 3776 ≤ i.val → ∀ x ∈ Icc y0 y1, Real.exp 20 * survival x ≤ sHx := by
      intro h37 x hx
      have hge31 : 31.625 ≤ y0 := by
        unfold y0 tick; have : (3776 : ℝ) ≤ i.val := by exact_mod_cast h37
        linarith
      exact mul_le_mul_of_nonneg_left (survival_mono (hge31.trans hx.1)) he20p.le
    have hsign_lt : i.val < 3776 → ∀ x ∈ Icc y0 y1, sHx ≤ Real.exp 20 * survival x := by
      intro h37 x hx
      have hle31 : y1 ≤ 31.625 := by
        unfold y1; split_ifs with h; · omega
        · unfold tick; have : (i.val : ℝ) + 1 ≤ 3776 := by exact_mod_cast (show i.val + 1 ≤ 3776 by omega)
          linarith
      exact mul_le_mul_of_nonneg_left (survival_mono (hx.2.trans hle31)) he20p.le
    -- Rewrite (C.bill R).drift and (C.bill R).minimum in terms of sR via `termBill_bounds`!
    have hbill := termBill_bounds hch_nn (hgam_le R hR) (hdx_le R hR)
    have hbill_drift := hbill.1
    have hbill_min := hbill.2
    -- Case split: i = 5568 (single point R = 32.5) vs i < 5568 (concave quadratic on [s1, s0])!
    by_cases h5568 : i.val = 5568
    · have hR_eq : R = 32.5 := by
        have htick : tick i = 32.5 := by unfold tick; rw [h5568]; norm_num
        exact le_antisymm hR.2.2 (htick ▸ hR.1)
      have hy0_eq : y0 = 32.5 := by unfold y0 tick; rw [h5568]; norm_num
      have hy1_eq : y1 = 32.5 := by unfold y1; simp [h5568]
      have hsR_eq : sR = s0 := by unfold sR s0; rw [hR_eq, hy0_eq]
      have hbt : (i.val == 5568) = true := beq_iff_eq.mpr h5568
      have hpeq := termEndpointPair_eq_5568 i.val x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn hbt
      have hpair : minDn = (evalEnd s0Dn s0Up SN.zero).1 ∧ driftUp = (evalEnd s0Dn s0Up SN.zero).2 :=
        ⟨congrArg Prod.fst hpeq, congrArg Prod.snd hpeq⟩
      have he0 := termEvalEnd_sound (i := i.val) (gamUp := gamUp) (chUp := chUp) (dxHi := dxHi) (g1Dn := g1Dn)
        (sDn := s0Dn) (sUp := s0Up) (slTerm := SN.zero) hch_nn hch_le hs0Dn hs0Up (mul_pos he20p (survival_pos _)).le
        (fun h => hsign_ge h y0 ⟨le_rfl, hy0_le_y1⟩) (fun h => hsign_lt h y0 ⟨le_rfl, hy0_le_y1⟩)
      rw [hpair.1, hpair.2]
      have hg1' : g1Dn.toReal ≤ Real.exp 20 * (toll 31.625 R 28.03320904 0.085739478 + TerminalGrid.nominal C R) := by
        rwa [hy1_eq, ← hR_eq] at hg1
      have hsHx : Real.exp 20 * survival 31.625 = sHx := rfl
      have hsR' : Real.exp 20 * survival R = s0 := hsR_eq
      dsimp only at he0 hbill_min hbill_drift
      rw [hsHx, SN.toReal_zero, add_zero] at he0
      rw [hsHx, hsR'] at hbill_min hbill_drift
      exact ⟨he0.2.trans (by linarith only [hg1', hbill_min]), hbill_drift.trans he0.1⟩
    · have hbf : (i.val == 5568) = false := beq_false_of_ne h5568
      set lSlope := termLSlope x1 p1Dn
      set slTerm := termSlTerm x1 s0Dn s0Up s1Dn s1Up p1Dn
      have hpair : minDn = SN.smin (evalEnd s0Dn s0Up slTerm).1 (evalEnd s1Dn s1Up SN.zero).1 ∧
          driftUp = Nat.max (evalEnd s0Dn s0Up slTerm).2 (evalEnd s1Dn s1Up SN.zero).2 :=
        termEndpointPair_eq_ne i.val x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn hbf
      have hL_ge : lSlope.toReal ≤ C.price y1 - ((y1 - 28.03320904) ^ 2 / 25 + 0.085739478) :=
        termLSlope_le (hy0_ge.trans hy0_le_y1) hx1 hp1
      have hsl_le : slTerm.toReal ≤ lSlope.toReal * (s0 - s1) :=
        termSlTerm_le x1 s0Dn s0Up s1Dn s1Up p1Dn hs0Dn hs0Up hs1Dn hs1Up
          (mul_le_mul_of_nonneg_left (survival_mono hy0_le_y1) he20p.le)
      set σ : ℝ := if 3776 ≤ i.val then -1 else 1
      have hdq_lin : ∀ s ∈ Icc s1 s0, |sHx - s| = σ * (s - sHx) := by
        intro s hs; unfold σ; split_ifs with h37
        · have hsle : s ≤ sHx := hs.2.trans (hsign_ge h37 y0 ⟨le_rfl, hy0_le_y1⟩)
          rw [abs_of_nonneg (sub_nonneg.mpr hsle)]; ring
        · have hlt37 : i.val < 3776 := Nat.lt_of_not_ge h37
          have hsge : sHx ≤ s := (hsign_lt hlt37 y1 ⟨hy0_le_y1, le_rfl⟩).trans hs.1
          rw [abs_of_nonpos (sub_nonpos.mpr hsge)]; ring
      have he0 := termEvalEnd_sound (i := i.val) (gamUp := gamUp) (chUp := chUp) (dxHi := dxHi) (g1Dn := g1Dn)
        (sDn := s0Dn) (sUp := s0Up) (slTerm := slTerm) hch_nn hch_le hs0Dn hs0Up (mul_pos he20p (survival_pos _)).le
        (fun h => hsign_ge h y0 ⟨le_rfl, hy0_le_y1⟩) (fun h => hsign_lt h y0 ⟨le_rfl, hy0_le_y1⟩)
      have he1 := termEvalEnd_sound (i := i.val) (gamUp := gamUp) (chUp := chUp) (dxHi := dxHi) (g1Dn := g1Dn)
        (sDn := s1Dn) (sUp := s1Up) (slTerm := SN.zero) hch_nn hch_le hs1Dn hs1Up (mul_pos he20p (survival_pos _)).le
        (fun h => hsign_ge h y1 ⟨hy0_le_y1, le_rfl⟩) (fun h => hsign_lt h y1 ⟨hy0_le_y1, le_rfl⟩)
      have hsHx : Real.exp 20 * survival 31.625 = sHx := rfl
      dsimp only at he0 he1 hbill_min hbill_drift
      rw [hsHx] at he0 he1 hbill_min hbill_drift
      rw [SN.toReal_zero, add_zero] at he1
      have hm1 : minDn.toReal ≤ g1Dn.toReal -
          (5.2e7 * Real.exp (-20) * |sHx - s1| ^ 2 + 2e-8 * |sHx - s1| + 2e-8 * s1 +
           (1 / (4 * Terms.early.cut) * Real.exp (-20)) * (s1 * C.change) ^ 2 +
           (1 / (4 * Terms.early.sensitivity) * Real.exp (-20)) * (s1 * ((gamUp : ℝ) / S)) ^ 2 +
           (1 / (4 * Terms.early.stiffness) * Real.exp (-20)) *
             (s1 * (1.19 * ((gamUp : ℝ) / S) + 1.15 * C.change) + 0.45 * |sHx - s1|) ^ 2 +
           0.006 * ((dxHi : ℝ) / S) * |sHx - s1|) := by
        rw [hpair.1]; exact (SN.smin_le_right _ _).trans he1.2
      have hm0 : minDn.toReal ≤ g1Dn.toReal + lSlope.toReal * (s0 - s1) -
          (5.2e7 * Real.exp (-20) * |sHx - s0| ^ 2 + 2e-8 * |sHx - s0| + 2e-8 * s0 +
           (1 / (4 * Terms.early.cut) * Real.exp (-20)) * (s0 * C.change) ^ 2 +
           (1 / (4 * Terms.early.sensitivity) * Real.exp (-20)) * (s0 * ((gamUp : ℝ) / S)) ^ 2 +
           (1 / (4 * Terms.early.stiffness) * Real.exp (-20)) *
             (s0 * (1.19 * ((gamUp : ℝ) / S) + 1.15 * C.change) + 0.45 * |sHx - s0|) ^ 2 +
           0.006 * ((dxHi : ℝ) / S) * |sHx - s0|) := by
        rw [hpair.1]; have h0 := (SN.smin_le_left (evalEnd s0Dn s0Up slTerm).1 (evalEnd s1Dn s1Up SN.zero).1).trans he0.2
        linarith only [h0, hsl_le]
      have hd1 : s1 * (1.19 * ((gamUp : ℝ) / S) + 1.15 * C.change) + 0.45 * |sHx - s1| ≤ (driftUp : ℝ) / S := by
        rw [hpair.2]; exact he1.1.trans (div_le_div_of_nonneg_right
          (Nat.cast_le.mpr (Nat.le_max_right (evalEnd s0Dn s0Up slTerm).2 (evalEnd s1Dn s1Up SN.zero).2)) S_pos.le)
      have hd0 : s0 * (1.19 * ((gamUp : ℝ) / S) + 1.15 * C.change) + 0.45 * |sHx - s0| ≤ (driftUp : ℝ) / S := by
        rw [hpair.2]; exact he0.1.trans (div_le_div_of_nonneg_right
          (Nat.cast_le.mpr (Nat.le_max_left (evalEnd s0Dn s0Up slTerm).2 (evalEnd s1Dn s1Up SN.zero).2)) S_pos.le)
      have hconc := termConcave_step hsR_mem hdq_lin hm1 hm0 hd1 hd0
      have hsl_R := mul_le_mul_of_nonneg_left (toll_nominal_slope_bound C hy0_ge hR_mem) he20p.le
      have hLR_ge : lSlope.toReal * (sR - s1) ≤
          (C.price y1 - ((y1 - 28.03320904) ^ 2 / 25 + 0.085739478)) * (sR - s1) :=
        mul_le_mul_of_nonneg_right hL_ge (sub_nonneg.mpr hsR_mem.1)
      have htot_R : g1Dn.toReal + lSlope.toReal * (sR - s1) ≤
          Real.exp 20 * (toll 31.625 R 28.03320904 0.085739478 + TerminalGrid.nominal C R) := by
        have h1 : Real.exp 20 * ((C.price y1 - ((y1 - 28.03320904) ^ 2 / 25 + 0.085739478)) * (survival R - survival y1)) =
            (C.price y1 - ((y1 - 28.03320904) ^ 2 / 25 + 0.085739478)) * (sR - s1) := by unfold sR s1; ring
        linarith only [hg1, hsl_R, hLR_ge, h1]
      exact ⟨by linarith only [hconc.1, htot_R, hbill_min], hbill_drift.trans hconc.2⟩
  -- Deduce Check.price (floor + root) and Check.outside from hcell_bound!
  exact termEndpointFlags_sound hchk hcell_bound

/-! ### 4. Complete Single-Cell & Range Checker for `LocationCells.prices.cells` -/

/-- Find knot index `k ∈ [0, 288)` by linear scan (fast for 288 knots; or pass hint `k`!).
Even faster: binary search on `0..287` (`9` steps)! -/
def findKnotAux (rDn : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, lo, _ => lo
  | fuel + 1, lo, hi =>
    if Nat.ble hi lo then lo
    else
      let mid := Nat.div (Nat.add (Nat.add lo hi) 1) 2
      if Nat.ble (knotUp mid) rDn then findKnotAux rDn fuel mid hi
      else findKnotAux rDn fuel lo (Nat.sub mid 1)

def findKnot (rDn : ℕ) : ℕ := findKnotAux rDn 10 0 287

/-- Compute interpolated `[vDn, vUp]` across `j = 0..204` for `(1-t)*T[k] + t*T[k+1]`. -/
def interpRowDn (row0Dn row1Dn : Array ℕ) (tDn tUp : ℕ) : Array ℕ :=
  Array.ofFn (n := 205) fun j =>
    let a0 := row0Dn.getD j.val 0
    let a1 := row1Dn.getD j.val 0
    if Nat.ble a0 a1 then Nat.add a0 (nmulDn tDn (Nat.sub a1 a0))
    else Nat.sub a0 (nmulUp tUp (Nat.sub a0 a1))

def interpRowUp (row0Up row1Up : Array ℕ) (tDn tUp : ℕ) : Array ℕ :=
  Array.ofFn (n := 205) fun j =>
    let a0 := row0Up.getD j.val 0
    let a1 := row1Up.getD j.val 0
    if Nat.ble a0 a1 then Nat.add a0 (nmulUp tUp (Nat.sub a1 a0))
    else Nat.sub a0 (nmulDn tDn (Nat.sub a0 a1))

theorem interpRowDn_le {T : Samples} {k : Fin 288} {t : ℝ} {row0Dn row1Dn : Array ℕ} {tDn tUp : ℕ}
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (htDn : (tDn : ℝ) / S ≤ t) (htUp : t ≤ (tUp : ℝ) / S)
    (h0 : ∀ j : Fin 205, (row0Dn.getD j.val 0 : ℝ) / S ≤ T k.castSucc j)
    (h1 : ∀ j : Fin 205, (row1Dn.getD j.val 0 : ℝ) / S ≤ T k.succ j) :
    ∀ j : Fin 205, ((interpRowDn row0Dn row1Dn tDn tUp).getD j.val 0 : ℝ) / S ≤
      (1 - t) * T k.castSucc j + t * T k.succ j := by
  intro j
  have hget : (interpRowDn row0Dn row1Dn tDn tUp).getD j.val 0 =
      (let a0 := row0Dn.getD j.val 0; let a1 := row1Dn.getD j.val 0
       if Nat.ble a0 a1 then Nat.add a0 (nmulDn tDn (Nat.sub a1 a0))
       else Nat.sub a0 (nmulUp tUp (Nat.sub a0 a1))) := by
    unfold interpRowDn; simp [Array.getD, j.isLt]
  rw [hget]; dsimp only
  set a0 := row0Dn.getD j.val 0; set a1 := row1Dn.getD j.val 0
  have hbase : (1 - t) * ((a0 : ℝ) / S) + t * ((a1 : ℝ) / S) ≤ (1 - t) * T k.castSucc j + t * T k.succ j :=
    add_le_add (mul_le_mul_of_nonneg_left (h0 j) (sub_nonneg.mpr ht1)) (mul_le_mul_of_nonneg_left (h1 j) ht0)
  split_ifs with hle
  · have hle' := Nat.ble_eq.mp hle
    rw [Nat.add_eq, Nat.cast_add, add_div]
    have hsub : ((Nat.sub a1 a0 : ℕ) : ℝ) / S = (a1 : ℝ) / S - (a0 : ℝ) / S := by
      change ((a1 - a0 : ℕ) : ℝ) / S = _; rw [Nat.cast_sub hle', sub_div]
    have hm := (nmulDn_le tDn (Nat.sub a1 a0)).trans
      (mul_le_mul_of_nonneg_right htDn (div_nonneg (Nat.cast_nonneg _) S_pos.le))
    rw [hsub] at hm; linarith only [hm, hbase]
  · have hgt : a1 ≤ a0 := le_of_lt (Nat.lt_of_not_ge fun hc => hle (Nat.ble_eq.mpr hc))
    have hsub : ((Nat.sub a0 a1 : ℕ) : ℝ) / S = (a0 : ℝ) / S - (a1 : ℝ) / S := by
      change ((a0 - a1 : ℕ) : ℝ) / S = _; rw [Nat.cast_sub hgt, sub_div]
    have hm := (mul_le_mul_of_nonneg_right htUp (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp tUp (Nat.sub a0 a1))
    rw [hsub] at hm
    by_cases hns : nmulUp tUp (Nat.sub a0 a1) ≤ a0
    · change ((a0 - nmulUp tUp (Nat.sub a0 a1) : ℕ) : ℝ) / S ≤ _
      rw [Nat.cast_sub hns, sub_div]; linarith only [hm, hbase]
    · change ((a0 - nmulUp tUp (Nat.sub a0 a1) : ℕ) : ℝ) / S ≤ _
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hns), Nat.cast_zero, zero_div]
      have h0nn : 0 ≤ (1 - t) * ((a0 : ℝ) / S) + t * ((a1 : ℝ) / S) :=
        add_nonneg (mul_nonneg (sub_nonneg.mpr ht1) (div_nonneg (Nat.cast_nonneg _) S_pos.le))
          (mul_nonneg ht0 (div_nonneg (Nat.cast_nonneg _) S_pos.le))
      exact h0nn.trans hbase

theorem interpRowUp_ge {T : Samples} {k : Fin 288} {t : ℝ} {row0Up row1Up : Array ℕ} {tDn tUp : ℕ}
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (htDn : (tDn : ℝ) / S ≤ t) (htUp : t ≤ (tUp : ℝ) / S)
    (h0 : ∀ j : Fin 205, T k.castSucc j ≤ (row0Up.getD j.val 0 : ℝ) / S)
    (h1 : ∀ j : Fin 205, T k.succ j ≤ (row1Up.getD j.val 0 : ℝ) / S) :
    ∀ j : Fin 205, (1 - t) * T k.castSucc j + t * T k.succ j ≤
      ((interpRowUp row0Up row1Up tDn tUp).getD j.val 0 : ℝ) / S := by
  intro j
  have hget : (interpRowUp row0Up row1Up tDn tUp).getD j.val 0 =
      (let a0 := row0Up.getD j.val 0; let a1 := row1Up.getD j.val 0
       if Nat.ble a0 a1 then Nat.add a0 (nmulUp tUp (Nat.sub a1 a0))
       else Nat.sub a0 (nmulDn tDn (Nat.sub a0 a1))) := by
    unfold interpRowUp; simp [Array.getD, j.isLt]
  rw [hget]; dsimp only
  set a0 := row0Up.getD j.val 0; set a1 := row1Up.getD j.val 0
  have hbase : (1 - t) * T k.castSucc j + t * T k.succ j ≤ (1 - t) * ((a0 : ℝ) / S) + t * ((a1 : ℝ) / S) :=
    add_le_add (mul_le_mul_of_nonneg_left (h0 j) (sub_nonneg.mpr ht1)) (mul_le_mul_of_nonneg_left (h1 j) ht0)
  split_ifs with hle
  · have hle' := Nat.ble_eq.mp hle
    rw [Nat.add_eq, Nat.cast_add, add_div]
    have hsub : ((Nat.sub a1 a0 : ℕ) : ℝ) / S = (a1 : ℝ) / S - (a0 : ℝ) / S := by
      change ((a1 - a0 : ℕ) : ℝ) / S = _; rw [Nat.cast_sub hle', sub_div]
    have hm := (mul_le_mul_of_nonneg_right htUp (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp tUp (Nat.sub a1 a0))
    rw [hsub] at hm; linarith only [hm, hbase]
  · have hgt : a1 ≤ a0 := le_of_lt (Nat.lt_of_not_ge fun hc => hle (Nat.ble_eq.mpr hc))
    have hsub : ((Nat.sub a0 a1 : ℕ) : ℝ) / S = (a0 : ℝ) / S - (a1 : ℝ) / S := by
      change ((a0 - a1 : ℕ) : ℝ) / S = _; rw [Nat.cast_sub hgt, sub_div]
    have hm := (nmulDn_le tDn (Nat.sub a0 a1)).trans
      (mul_le_mul_of_nonneg_right htDn (div_nonneg (Nat.cast_nonneg _) S_pos.le))
    rw [hsub] at hm
    have hns : nmulDn tDn (Nat.sub a0 a1) ≤ a0 := by
      have h1 : (nmulDn tDn (Nat.sub a0 a1) : ℝ) / S ≤ (a0 : ℝ) / S := by
        have ht1' : t * ((a0 : ℝ) / S - (a1 : ℝ) / S) ≤ 1 * ((a0 : ℝ) / S - (a1 : ℝ) / S) :=
          mul_le_mul_of_nonneg_right ht1 (by rw [← hsub]; exact div_nonneg (Nat.cast_nonneg _) S_pos.le)
        linarith only [hm, ht1', div_nonneg (Nat.cast_nonneg a1) S_pos.le]
      exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp h1
    change _ ≤ ((a0 - nmulDn tDn (Nat.sub a0 a1) : ℕ) : ℝ) / S
    rw [Nat.cast_sub hns, sub_div]; linarith only [hm, hbase]

def maxDiffLoop (refUp lowDn : Array ℕ) : ℕ → ℕ → ℕ
  | 0, best => best
  | j + 1, best => maxDiffLoop refUp lowDn j (Nat.max best (Nat.sub (refUp.getD j 0) (lowDn.getD j 0)))

theorem le_maxDiffLoop (refUp lowDn : Array ℕ) :
    ∀ n best, ∀ j < n, Nat.sub (refUp.getD j 0) (lowDn.getD j 0) ≤ maxDiffLoop refUp lowDn n best := by
  intro n; induction n with
  | zero => intro _ j hj; omega
  | succ n ih =>
    intro best j hj; unfold maxDiffLoop
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
    · exact ih _ j hlt
    · have hmono : ∀ m b, b ≤ maxDiffLoop refUp lowDn m b := by
        intro m; induction m with
        | zero => intro b; exact le_rfl
        | succ m ihm => intro b; unfold maxDiffLoop; exact (Nat.le_max_left _ _).trans (ihm _)
      exact (Nat.le_max_right _ _).trans (hmono j _)

def checkTopLoop (refUp : Array ℕ) (dxTop : ℕ) : ℕ → Bool
  | 0 => true
  | j + 1 =>
    let ljUp := Nat.sub (refUp.getD j 0) (Nat.add (nmulDn (slopeNat j) dxTop) (quadNat j))
    if Nat.ble ljUp cTopRhsDn then checkTopLoop refUp dxTop j else false

theorem checkTopLoop_sound {refUp : Array ℕ} {dxTop : ℕ} :
    ∀ n, checkTopLoop refUp dxTop n = true →
      ∀ j < n, Nat.sub (refUp.getD j 0) (Nat.add (nmulDn (slopeNat j) dxTop) (quadNat j)) ≤ cTopRhsDn := by
  intro n; induction n with
  | zero => intro _ j hj; omega
  | succ n ih =>
    intro h j hj; unfold checkTopLoop at h; dsimp only at h; split_ifs at h with hc
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
    · exact ih h j hlt
    · exact Nat.ble_eq.mp hc

def maxPriceAtLoop (refDn : Array ℕ) (dx1Up : ℕ) : ℕ → ℕ → ℕ
  | 0, best => best
  | j + 1, best =>
    let v := Nat.sub (refDn.getD j 0) (Nat.add (nmulUp (slopeNat j) dx1Up) (quadNat j))
    maxPriceAtLoop refDn dx1Up j (Nat.max best v)

theorem maxPriceAtLoop_le {C : Cell} {refDn : Array ℕ} {y1 : ℝ} {dx1Up : ℕ}
    (hrefDn : ∀ j : Fin 205, (refDn.getD j.val 0 : ℝ) / S ≤ C.ref j)
    (hdx1 : y1 - mean ≤ (dx1Up : ℝ) / S) (hC0 : 0 ≤ C.ref 0) :
    ∀ (n best : ℕ), n ≤ 205 → (best : ℝ) / S ≤ C.price y1 →
      (maxPriceAtLoop refDn dx1Up n best : ℝ) / S ≤ C.price y1 := by
  intro n; induction n with
  | zero => intro best _ hb; exact hb
  | succ n ih =>
    intro best hn hb; unfold maxPriceAtLoop
    apply ih _ (by omega)
    set j : Fin 205 := ⟨n, by omega⟩
    have hv : ((Nat.sub (refDn.getD n 0) (Nat.add (nmulUp (slopeNat n) dx1Up) (quadNat n)) : ℕ) : ℝ) / S ≤ C.price y1 := by
      have h0 : C.line 0 y1 ≤ C.price y1 := Finset.le_sup' (fun k => C.line k y1) (Finset.mem_univ 0)
      have h0eq : C.line 0 y1 = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
      by_cases hle : Nat.add (nmulUp (slopeNat n) dx1Up) (quadNat n) ≤ refDn.getD n 0
      · change ((refDn.getD n 0 - Nat.add (nmulUp (slopeNat n) dx1Up) (quadNat n) : ℕ) : ℝ) / S ≤ _
        rw [Nat.cast_sub hle, Nat.add_eq, Nat.cast_add, sub_div, add_div]
        have hl : C.line j y1 ≤ C.price y1 := Finset.le_sup' (fun k => C.line k y1) (Finset.mem_univ j)
        unfold Cell.line at hl
        have ht1 : TerminalGrid.slope j * (y1 - mean) ≤ (nmulUp (slopeNat n) dx1Up : ℝ) / S := by
          rw [← slopeNat_eq j]
          by_cases hy : 0 ≤ y1 - mean
          · exact (mul_le_mul_of_nonneg_left hdx1 (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
          · exact (mul_nonpos_of_nonneg_of_nonpos (div_nonneg (Nat.cast_nonneg _) S_pos.le) (le_of_not_ge hy)).trans
              (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        have ht2 := quadNat_eq j
        linarith only [hl, hrefDn j, ht1, ht2]
      · change ((refDn.getD n 0 - Nat.add (nmulUp (slopeNat n) dx1Up) (quadNat n) : ℕ) : ℝ) / S ≤ _
        rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]; linarith only [h0, h0eq, hC0]
    change ((max best _ : ℕ) : ℝ) / S ≤ _
    rw [Nat.max_def]; split_ifs <;> assumption

/-- Pure-`Nat` single-cell certificate check for tick `i ∈ [0, 5569)`. -/
def checkTerminalCell (gridFn : ℕ → GridPt) (fDn fUp : ℕ → Array ℕ) (i : ℕ) : Bool :=
  let x0 := Nat.mul (Nat.add 60992 i) (Nat.div S 2048)
  let x1 := if i == 5568 then x0 else Nat.add x0 (Nat.div S 2048)
  let okN := termNormOk x0 && (i == 5568 || termNormOk x1)
  let s0Dn := survScaledDn 20 x0; let s0Up := survScaledUp 20 x0
  let s1Dn := if i == 5568 then s0Dn else survScaledDn 20 x1
  let s1Up := if i == 5568 then s0Up else survScaledUp 20 x1
  let f1Dn := if i == 5568 then pdfScaledDn 20 x0 else pdfScaledDn 20 x1
  let f1Up := if i == 5568 then pdfScaledUp 20 x0 else pdfScaledUp 20 x1
  let okS := Nat.blt 0 s0Dn && Nat.blt 0 s0Up && Nat.blt sStopUp sOrigDn
  -- Ratio bounds for ref (origin) and low (stop):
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
  let refDn := interpRowDn (fDn kRef) (fDn (Nat.add kRef 1)) tRefDn tRefUp
  let refUp := interpRowUp (fUp kRef) (fUp (Nat.add kRef 1)) tRefDn tRefUp
  let lowDn := interpRowDn (fDn kLow) (fDn (Nat.add kLow 1)) tLowDn tLowUp
  let maxDiff := maxDiffLoop refUp lowDn 205 0
  let chUp := nsdivUp (nmulUp maxDiff fOrigUp) (Nat.sub sOrigDn sStopUp)
  let okTop := !(i == 5568) || checkTopLoop refUp (Nat.sub x0 cMeanUp) 205
  -- Two-pointer nominal lower bound on shared h = 1/64 grid:
  let aDn := Array.ofFn (n := 205) fun j =>
    Nat.sub (Nat.add (refDn.getD j.val 0) (nmulDn (slopeNat j.val) cMeanDn)) (quadNat j.val)
  let exactG := !(i == 5568) && ((Nat.add i 1) % 32 == 0)
  let k0 := if exactG then Nat.div (Nat.add i 1) 32 else Nat.add (Nat.div i 32) 1
  let nom0 :=
    if exactG then 0
    else
      let pt0 := gridFn k0
      partialBinMax aDn (Nat.sub s1Dn pt0.sUp) (Nat.mul 25 (Nat.sub f1Up pt0.fDn)) 205 0
  let nomDn := nominalGridLoop gridFn aDn (Nat.sub 526 k0) k0 204 nom0
  let p1Dn := maxPriceAtLoop refDn (Nat.sub x1 cMeanDn) 205 0
  okN && okS && okK && okTop &&
    terminalEndpointCheck i x0 x1 s0Dn s0Up s1Dn s1Up f1Dn chUp nomDn p1Dn

def checkTerminalRange (gridFn : ℕ → GridPt) (fDn fUp : ℕ → Array ℕ) (lo : ℕ) : ℕ → Bool
  | 0 => true
  | n + 1 =>
    let ok := checkTerminalCell gridFn fDn fUp (Nat.add lo n)
    if ok then checkTerminalRange gridFn fDn fUp lo n else false

/-- Table validity predicate connecting `T : Samples` to integer row functions `fDn, fUp`. -/
def SampleTableBounds (T : Samples) (fDn fUp : ℕ → Array ℕ) : Prop :=
  ∀ (k : Fin 289) (j : Fin 205),
    ((fDn k.val).getD j.val 0 : ℝ) / S ≤ T k j ∧
    T k j ≤ ((fUp k.val).getD j.val 0 : ℝ) / S

set_option maxHeartbeats 800000 in
theorem checkTerminalCell_sound {T : Samples} {gridFn : ℕ → GridPt} {fDn fUp : ℕ → Array ℕ}
    {i : Fin 5569}
    (hgrid : GridTableValid gridFn)
    (htab : SampleTableBounds T fDn fUp)
    (hchk : checkTerminalCell gridFn fDn fUp i.val = true) :
    ∃ C : Cell, TerminalGrid.Check T i C := by
  unfold checkTerminalCell at hchk; dsimp only at hchk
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
  set refDn := interpRowDn (fDn kRef) (fDn (Nat.add kRef 1)) tRefDn tRefUp
  set refUp := interpRowUp (fUp kRef) (fUp (Nat.add kRef 1)) tRefDn tRefUp
  set lowDn := interpRowDn (fDn kLow) (fDn (Nat.add kLow 1)) tLowDn tLowUp
  set maxDiff := maxDiffLoop refUp lowDn 205 0
  set chUp := nsdivUp (nmulUp maxDiff fOrigUp) (Nat.sub sOrigDn sStopUp)
  set aDn := Array.ofFn (n := 205) fun j =>
    Nat.sub (Nat.add (refDn.getD j.val 0) (nmulDn (slopeNat j.val) cMeanDn)) (quadNat j.val)
  set exactG := !(i.val == 5568) && ((Nat.add i.val 1) % 32 == 0)
  set k0 := if exactG then Nat.div (Nat.add i.val 1) 32 else Nat.add (Nat.div i.val 32) 1
  set nom0 := if exactG then 0 else
    let pt0 := gridFn k0
    partialBinMax aDn (Nat.sub s1Dn pt0.sUp) (Nat.mul 25 (Nat.sub f1Up pt0.fDn)) 205 0
  set nomDn := nominalGridLoop gridFn aDn (Nat.sub 526 k0) k0 204 nom0
  set p1Dn := maxPriceAtLoop refDn (Nat.sub x1 cMeanDn) 205 0
  have hc1 := Bool.and_eq_true _ _ |>.mp hchk
  have hc2 := Bool.and_eq_true _ _ |>.mp hc1.1
  have hc3 := Bool.and_eq_true _ _ |>.mp hc2.1
  have hc4 := Bool.and_eq_true _ _ |>.mp hc3.1
  have hokN := hc4.1; have hokS := hc4.2; have hokK := hc3.2; have hokTop := hc2.2; have hokEnd := hc1.2
  simp only [Bool.and_eq_true, Bool.or_eq_true, Nat.blt_eq, Nat.ble_eq, beq_iff_eq] at hokN hokS hokK
  have he20p : (0 : ℝ) < Real.exp 20 := Real.exp_pos 20
  have hosh := orig_stop_hx_bounds
  -- 1. Coordinates x0 = tick i, x1 = y1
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
  -- 2. NormalScaled bounds at x0, x1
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
  -- 3. Ratios & exact Cell construction!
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
  -- Exact interpolation parameters tRef, tLow ∈ [0, 1] and bounds [tRefDn/S, tRefUp/S], [tLowDn/S, tLowUp/S]!
  have hMR_lt : knot kR.castSucc < knot kR.succ := by
    have h1 := le_knotUp kR.castSucc; have h2 := knotDn_le kR.succ
    have h3 : (knotUp kRef : ℝ) / S < (knotDn (Nat.add kRef 1) : ℝ) / S :=
      div_lt_div_of_pos_right (by exact_mod_cast hdRef_pos) S_pos
    exact (h1.trans_lt h3).trans_le h2
  have hML_lt : knot kL.castSucc < knot kL.succ := by
    have h1 := le_knotUp kL.castSucc; have h2 := knotDn_le kL.succ
    have h3 : (knotUp kLow : ℝ) / S < (knotDn (Nat.add kLow 1) : ℝ) / S :=
      div_lt_div_of_pos_right (by exact_mod_cast hdLow_pos) S_pos
    exact (h1.trans_lt h3).trans_le h2
  set tRef : ℝ := (TerminalGrid.ratio origin (tick i) - knot kR.castSucc) / (knot kR.succ - knot kR.castSucc)
  set tLow : ℝ := (TerminalGrid.ratio stop (tick i) - knot kL.castSucc) / (knot kL.succ - knot kL.castSucc)
  have htRef_mem : tRef ∈ Icc (0 : ℝ) 1 := by
    have hlo : knot kR.castSucc ≤ TerminalGrid.ratio origin (tick i) :=
      (le_knotUp kR.castSucc).trans ((div_le_div_of_nonneg_right (by exact_mod_cast hkRef_lo) S_pos.le).trans hrRef_bounds.1)
    have hhi : TerminalGrid.ratio origin (tick i) ≤ knot kR.succ :=
      hrRef_bounds.2.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hkRef_hi) S_pos.le).trans (knotDn_le kR.succ))
    exact ⟨div_nonneg (sub_nonneg.mpr hlo) (sub_pos.mpr hMR_lt).le,
           (div_le_one (sub_pos.mpr hMR_lt)).mpr (sub_le_sub_right hhi _)⟩
  have htLow_mem : tLow ∈ Icc (0 : ℝ) 1 := by
    have hlo : knot kL.castSucc ≤ TerminalGrid.ratio stop (tick i) :=
      (le_knotUp kL.castSucc).trans ((div_le_div_of_nonneg_right (by exact_mod_cast hkLow_lo) S_pos.le).trans hrLow_bounds.1)
    have hhi : TerminalGrid.ratio stop (tick i) ≤ knot kL.succ :=
      hrLow_bounds.2.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hkLow_hi) S_pos.le).trans (knotDn_le kL.succ))
    exact ⟨div_nonneg (sub_nonneg.mpr hlo) (sub_pos.mpr hML_lt).le,
           (div_le_one (sub_pos.mpr hML_lt)).mpr (sub_le_sub_right hhi _)⟩
  -- Prove tRef ∈ [tRefDn/S, tRefUp/S] and tLow ∈ [tLowDn/S, tLowUp/S]!
  have hknR0_dn : (knotDn kRef : ℝ) / S ≤ knot kR.castSucc := knotDn_le kR.castSucc
  have hknR0_up : knot kR.castSucc ≤ (knotUp kRef : ℝ) / S := le_knotUp kR.castSucc
  have hknR1_dn : (knotDn (Nat.add kRef 1) : ℝ) / S ≤ knot kR.succ := knotDn_le kR.succ
  have hknR1_up : knot kR.succ ≤ (knotUp (Nat.add kRef 1) : ℝ) / S := le_knotUp kR.succ
  have hknL0_dn : (knotDn kLow : ℝ) / S ≤ knot kL.castSucc := knotDn_le kL.castSucc
  have hknL0_up : knot kL.castSucc ≤ (knotUp kLow : ℝ) / S := le_knotUp kL.castSucc
  have hknL1_dn : (knotDn (Nat.add kLow 1) : ℝ) / S ≤ knot kL.succ := knotDn_le kL.succ
  have hknL1_up : knot kL.succ ≤ (knotUp (Nat.add kLow 1) : ℝ) / S := le_knotUp kL.succ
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
  -- Construct C : Cell!
  set C : Cell := {
    y := tick i
    ref := fun j => (1 - tRef) * T kR.castSucc j + tRef * T kR.succ j
    low := fun j => (1 - tLow) * T kL.castSucc j + tLow * T kL.succ j
    change := (chUp : ℝ) / S
  }
  have hrefDn_le : ∀ j : Fin 205, (refDn.getD j.val 0 : ℝ) / S ≤ C.ref j :=
    interpRowDn_le htRef_mem.1 htRef_mem.2 htRef_b.1 htRef_b.2 (fun j => (htab kR.castSucc j).1) (fun j => (htab kR.succ j).1)
  have hrefUp_ge : ∀ j : Fin 205, C.ref j ≤ (refUp.getD j.val 0 : ℝ) / S :=
    interpRowUp_ge htRef_mem.1 htRef_mem.2 htRef_b.1 htRef_b.2 (fun j => (htab kR.castSucc j).2) (fun j => (htab kR.succ j).2)
  have hlowDn_le : ∀ j : Fin 205, (lowDn.getD j.val 0 : ℝ) / S ≤ C.low j :=
    interpRowDn_le htLow_mem.1 htLow_mem.2 htLow_b.1 htLow_b.2 (fun j => (htab kL.castSucc j).1) (fun j => (htab kL.succ j).1)
  have hC0 : 0 ≤ C.ref 0 := (div_nonneg (Nat.cast_nonneg _) S_pos.le).trans (hrefDn_le 0)
  -- 4. Prove Tested T C
  have hTested : Tested T C := by
    refine ⟨by unfold C tick; linarith [div_nonneg (Nat.cast_nonneg (α := ℝ) i.val) (by norm_num : (0 : ℝ) ≤ 2048)],
      ⟨kR, tRef, htRef_mem, ?_, fun _ => rfl⟩,
      ⟨kL, tLow, htLow_mem, ?_, fun _ => rfl⟩,
      div_nonneg (Nat.cast_nonneg _) S_pos.le, fun j => ?_⟩
    · unfold tRef; field_simp [(sub_pos.mpr hMR_lt).ne']; ring
    · unfold tLow; field_simp [(sub_pos.mpr hML_lt).ne']; ring
    · apply le_of_mul_le_mul_left _ he20p
      have hdiff_le : C.ref j - C.low j ≤ (maxDiff : ℝ) / S := by
        have h1 : C.ref j - C.low j ≤ ((Nat.sub (refUp.getD j.val 0) (lowDn.getD j.val 0) : ℕ) : ℝ) / S := by
          by_cases hle : lowDn.getD j.val 0 ≤ refUp.getD j.val 0
          · change _ ≤ ((refUp.getD j.val 0 - lowDn.getD j.val 0 : ℕ) : ℝ) / S
            rw [Nat.cast_sub hle, sub_div]; linarith only [hrefUp_ge j, hlowDn_le j]
          · change _ ≤ ((refUp.getD j.val 0 - lowDn.getD j.val 0 : ℕ) : ℝ) / S
            rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
            have : (refUp.getD j.val 0 : ℝ) / S < (lowDn.getD j.val 0 : ℝ) / S :=
              div_lt_div_of_pos_right (by exact_mod_cast lt_of_not_ge hle) S_pos
            linarith only [hrefUp_ge j, hlowDn_le j, this]
        exact h1.trans (div_le_div_of_nonneg_right (by exact_mod_cast le_maxDiffLoop refUp lowDn 205 0 j.val j.isLt) S_pos.le)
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
  -- 5. Top check for i = 5568
  have hTop : cell i 32.5 → C.price 32.5 ≤ (32.5 - mean - 0.406) ^ 2 / 25 := by
    intro hcell
    have h55 : i.val = 5568 := by
      have h1 : tick i ≤ 32.5 := hcell.1; have h2 : 32.5 < tick i + 1 / 2048 := hcell.2.1
      unfold tick at h1 h2
      have hlt : 5567 < (i.val : ℝ) := by linarith
      have : 5567 < i.val := by exact_mod_cast hlt
      omega
    have htop_ok : checkTopLoop refUp (Nat.sub x0 cMeanUp) 205 = true := by
      simp only [h55, beq_self_eq_true, Bool.not_true, Bool.false_or] at hokTop; exact hokTop
    obtain ⟨j, hj_eq⟩ := C.best 32.5
    rw [hj_eq]; unfold Cell.line
    have hjl := checkTopLoop_sound 205 htop_ok j.val j.isLt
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
    have hjR : ((Nat.sub (refUp.getD j.val 0) (Nat.add (nmulDn (slopeNat j.val) (Nat.sub x0 cMeanUp)) (quadNat j.val)) : ℕ) : ℝ) / S ≤
        (cTopRhsDn : ℝ) / S := div_le_div_of_nonneg_right (by exact_mod_cast hjl) S_pos.le
    by_cases hsub : Nat.add (nmulDn (slopeNat j.val) (Nat.sub x0 cMeanUp)) (quadNat j.val) ≤ refUp.getD j.val 0
    · change ((refUp.getD j.val 0 - Nat.add (nmulDn (slopeNat j.val) (Nat.sub x0 cMeanUp)) (quadNat j.val) : ℕ) : ℝ) / S ≤ _ at hjR
      rw [Nat.cast_sub hsub, Nat.add_eq, Nat.cast_add, sub_div, add_div] at hjR
      linarith only [hrefUp_ge j, hterm1, hq, hjR, hrhs]
    · have hgt : (refUp.getD j.val 0 : ℝ) / S <
          (nmulDn (slopeNat j.val) (Nat.sub x0 cMeanUp) : ℝ) / S + (quadNat j.val : ℝ) / S := by
        have hlt_r : (refUp.getD j.val 0 : ℝ) < ((Nat.add (nmulDn (slopeNat j.val) (Nat.sub x0 cMeanUp)) (quadNat j.val) : ℕ) : ℝ) :=
          Nat.cast_lt.mpr (lt_of_not_ge hsub)
        have := div_lt_div_of_pos_right hlt_r S_pos
        rwa [Nat.add_eq, Nat.cast_add, add_div] at this
      have hrhs_nn : 0 ≤ (32.5 - mean - 0.406) ^ 2 / 25 := div_nonneg (sq_nonneg _) (by norm_num)
      linarith only [hrefUp_ge j, hterm1, hq, hgt, hrhs_nn]
  -- 6. Nominal bound `nomDn / S ≤ exp 20 * nominal C y1` and `p1Dn / S ≤ C.price y1`
  have haDn : ∀ j : Fin 205, (aDn.getD j.val 0 : ℝ) / S ≤
      C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4 := by
    intro j
    have hget : aDn.getD j.val 0 = Nat.sub (Nat.add (refDn.getD j.val 0) (nmulDn (slopeNat j.val) cMeanDn)) (quadNat j.val) := by
      unfold aDn; simp [Array.getD, j.isLt]
    rw [hget]
    have hcm : (cMeanDn : ℝ) / S ≤ mean := by unfold cMeanDn mean S; norm_num
    have hsm : (nmulDn (slopeNat j.val) cMeanDn : ℝ) / S ≤ TerminalGrid.slope j * mean := by
      rw [← slopeNat_eq j]
      exact (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_left hcm (div_nonneg (Nat.cast_nonneg _) S_pos.le))
    have hq := quadNat_eq j
    by_cases hsub : quadNat j.val ≤ Nat.add (refDn.getD j.val 0) (nmulDn (slopeNat j.val) cMeanDn)
    · change ((Nat.add (refDn.getD j.val 0) (nmulDn (slopeNat j.val) cMeanDn) - quadNat j.val : ℕ) : ℝ) / S ≤ _
      rw [Nat.cast_sub hsub, Nat.add_eq, Nat.cast_add, sub_div, add_div]
      linarith only [hrefDn_le j, hsm, hq]
    · change ((Nat.add (refDn.getD j.val 0) (nmulDn (slopeNat j.val) cMeanDn) - quadNat j.val : ℕ) : ℝ) / S ≤ _
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hsub), Nat.cast_zero, zero_div]
      have hsl := slope_range j
      have hpos_m : 0 ≤ TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4 := by
        unfold mean; nlinarith only [hsl.1, hsl.2]
      have hcr_nn : 0 ≤ C.ref j := (div_nonneg (Nat.cast_nonneg _) S_pos.le).trans (hrefDn_le j)
      linarith only [hpos_m, hcr_nn]
  have hk0_eq : k0 = if exactG then (i.val + 1) / 32 else i.val / 32 + 1 := rfl
  have hk0_le : k0 ≤ 526 := by
    rw [hk0_eq]; split_ifs <;> omega
  have hy1_le_zk0 : y1 ≤ ((1906 + k0 : ℕ) : ℝ) / 64 := by
    rw [hk0_eq]; unfold y1 exactG
    by_cases h55 : i.val = 5568
    · simp only [h55, beq_self_eq_true, Bool.not_true, Bool.false_and, Bool.false_eq_true, if_false, if_true]
      norm_num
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
  have hnom : (nomDn : ℝ) / S ≤ Real.exp 20 * TerminalGrid.nominal C y1 := by
    have hk0_sum : k0 + Nat.sub 526 k0 ≤ 526 := by change k0 + (526 - k0) ≤ 526; omega
    have hloop := nominalGridLoop_le hgrid haDn hC0 (Nat.sub 526 k0) k0 204 nom0 hk0_sum (by decide)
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
    have hnom0 : (nom0 : ℝ) / S ≤ Real.exp 20 * ∫ x in Ioc y1 (((1906 + k0 : ℕ) : ℝ) / 64), C.price x ∂source := by
      unfold nom0; split_ifs with hex
      · simp only [Nat.cast_zero, zero_div]
        refine mul_nonneg he20p.le (setIntegral_nonneg measurableSet_Ioc fun x _ => ?_)
        have h0 : C.line 0 x ≤ C.price x := Finset.le_sup' (fun k => C.line k x) (Finset.mem_univ 0)
        have hl0 : C.line 0 x = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
        linarith only [h0, hl0, hC0]
      · have hpt := hgrid k0 (by omega)
        set pt0 := gridFn k0
        have hdS : ((Nat.sub s1Dn pt0.sUp : ℕ) : ℝ) / S ≤ Real.exp 20 * (survival y1 - survival (((1906 + k0 : ℕ) : ℝ) / 64)) := by
          by_cases hle : pt0.sUp ≤ s1Dn
          · change ((s1Dn - pt0.sUp : ℕ) : ℝ) / S ≤ _
            rw [Nat.cast_sub hle, sub_div]; linarith only [hs1_b.1, hpt.2.1]
          · change ((s1Dn - pt0.sUp : ℕ) : ℝ) / S ≤ _
            rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
            exact mul_nonneg he20p.le (sub_nonneg.mpr (survival_mono hy1_le_zk0))
        have hdF : Real.exp 20 * (25 * (sourcePDF y1 - sourcePDF (((1906 + k0 : ℕ) : ℝ) / 64))) ≤
            ((Nat.mul 25 (Nat.sub f1Up pt0.fDn) : ℕ) : ℝ) / S := by
          have hy1_nn : 0 ≤ y1 := by
            unfold y1; split_ifs
            · norm_num
            · unfold tick; linarith [div_nonneg (Nat.cast_nonneg (α := ℝ) i.val) (by norm_num : (0 : ℝ) ≤ 2048)]
          have hfp : pt0.fDn ≤ f1Up := by
            have h1 : (pt0.fDn : ℝ) / S ≤ (f1Up : ℝ) / S :=
              hpt.2.2.1.trans ((mul_le_mul_of_nonneg_left (sourcePDF_mono hy1_nn hy1_le_zk0) he20p.le).trans hs1_b.2.2.2)
            exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp h1
          rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc]
          change _ ≤ 25 * (((f1Up - pt0.fDn : ℕ) : ℝ) / S)
          rw [Nat.cast_sub hfp, sub_div]; linarith only [hs1_b.2.2.2, hpt.2.2.1]
        have h0nn : ((0 : ℕ) : ℝ) / S ≤ Real.exp 20 * ∫ x in Ioc y1 (((1906 + k0 : ℕ) : ℝ) / 64), C.price x ∂source := by
          simp only [Nat.cast_zero, zero_div]
          refine mul_nonneg he20p.le (setIntegral_nonneg measurableSet_Ioc fun x _ => ?_)
          have h0 : C.line 0 x ≤ C.price x := Finset.le_sup' (fun k => C.line k x) (Finset.mem_univ 0)
          have hl0 : C.line 0 x = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
          linarith only [h0, hl0, hC0]
        exact partialBinMax_le haDn hy1_le_zk0 hdS hdF hC0 205 0 le_rfl h0nn
    rw [hsplit, mul_add]
    have halg : (nomDn : ℝ) / S = ((nomDn : ℝ) - (nom0 : ℝ)) / S + (nom0 : ℝ) / S := by ring
    rw [halg]; linarith only [hloop, hnom0]
  have hp1 : (p1Dn : ℝ) / S ≤ C.price y1 := by
    have hcm : (cMeanDn : ℝ) / S ≤ mean := by unfold cMeanDn mean S; norm_num
    have hcm_le : cMeanDn ≤ x1 := by
      have : (cMeanDn : ℝ) / S ≤ (x1 : ℝ) / S := by
        rw [hx1]; unfold y1; split_ifs
        · unfold cMeanDn S; norm_num
        · unfold tick cMeanDn S; linarith [div_nonneg (Nat.cast_nonneg (α := ℝ) i.val) (by norm_num : (0 : ℝ) ≤ 2048),
            show (489515509229602 : ℝ) / 17592186044416 ≤ 29.78125 by norm_num]
      exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
    have hdx1 : y1 - mean ≤ ((Nat.sub x1 cMeanDn : ℕ) : ℝ) / S := by
      change _ ≤ ((x1 - cMeanDn : ℕ) : ℝ) / S; rw [Nat.cast_sub hcm_le, sub_div, hx1]; linarith only [hcm]
    have h0le : ((0 : ℕ) : ℝ) / S ≤ C.price y1 := by
      simp only [Nat.cast_zero, zero_div]
      have h0 : C.line 0 y1 ≤ C.price y1 := Finset.le_sup' (fun k => C.line k y1) (Finset.mem_univ 0)
      have hl0 : C.line 0 y1 = C.ref 0 := by unfold Cell.line TerminalGrid.slope; simp
      linarith only [h0, hl0, hC0]
    exact maxPriceAtLoop_le hrefDn_le hdx1 hC0 205 0 le_rfl h0le
  -- 7. Conclude via `terminalEndpointCheck_sound`!
  have hend := terminalEndpointCheck_sound (C := C) rfl (div_nonneg (Nat.cast_nonneg _) S_pos.le) le_rfl
    hx0 hx1 hN0.1 hN0.2.1 hs1_b.1 hs1_b.2.1 hs1_b.2.2.1 hnom hp1 hokEnd
  exact ⟨C, rfl, hTested, hTop, hend.1, hend.2⟩

theorem checkTerminalRange_sound {T : Samples} {gridFn : ℕ → GridPt} {fDn fUp : ℕ → Array ℕ}
    {lo n : ℕ}
    (hgrid : GridTableValid gridFn)
    (htab : SampleTableBounds T fDn fUp)
    (hchk : checkTerminalRange gridFn fDn fUp lo n = true) :
    ∀ i : Fin 5569, lo ≤ i.val → i.val < lo + n → ∃ C : Cell, TerminalGrid.Check T i C := by
  have helim : ∀ m, checkTerminalRange gridFn fDn fUp lo m = true →
      ∀ j, lo ≤ j → j < lo + m → checkTerminalCell gridFn fDn fUp j = true := by
    intro m; induction m with
    | zero => intro _ j h1 h2; omega
    | succ m ih =>
      intro hm j h1 h2; simp only [checkTerminalRange] at hm; split_ifs at hm with hc
      rcases Nat.lt_succ_iff_lt_or_eq.mp (show j < (lo + m) + 1 by omega) with hlt | rfl
      · exact ih hm j h1 hlt
      · exact hc
  intro i h1 h2
  exact checkTerminalCell_sound hgrid htab (helim n hchk i.val h1 h2)

end Witsenhausen.Anchor.Discharge.TerminalPrices
