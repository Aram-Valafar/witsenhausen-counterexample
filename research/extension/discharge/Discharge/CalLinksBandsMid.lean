import Discharge.CalLinksBands

/-! Mid-canceled (`x_ref = (a + b) / 2`) band-moment & mass-ratio certification
using exact polynomial linear combinations (`midA`, `halfA`, `midB`, `halfB`, `midDiff`)!
Eliminates `O(Δmid * x_ref / 25)` cancellation bloat on wide-phase sheets (`FIXED`, `EARLY`)
and reuses `acc.zw` directly for `M_iv` (no duplicate `s`-integration). -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalLinksBandsMid

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands

/-! ### Section 1: Exact Polynomial Linear Combinations (`phasePoly` & `Nine.eval`) -/

def polyComb6 (s1 : ℤ) (c1 : Fin 6 → ℤ) (s2 : ℤ) (c2 : Fin 6 → ℤ) : Fin 6 → ℤ :=
  fun k => s1 * c1 k + s2 * c2 k

def negReflect6 (c : Fin 6 → ℤ) : Fin 6 → ℤ :=
  fun k => (-1 : ℤ) ^ (k.val + 1) * c k

def polyComb10 (s1 : ℤ) (c1 : Fin 10 → ℤ) (s2 : ℤ) (c2 : Fin 10 → ℤ) : Fin 10 → ℤ :=
  fun k => s1 * c1 k + s2 * c2 k

def negReflect10 (c : Fin 10 → ℤ) : Fin 10 → ℤ :=
  fun k => (-1 : ℤ) ^ (k.val + 1) * c k

theorem phasePoly_comb (s1 : ℤ) (c1 : Fin 6 → ℤ) (s2 : ℤ) (c2 : Fin 6 → ℤ) (z : ℝ) :
    Reference.phasePoly (polyComb6 s1 c1 s2 c2) z =
      (s1 : ℝ) * Reference.phasePoly c1 z + (s2 : ℝ) * Reference.phasePoly c2 z := by
  unfold Reference.phasePoly polyComb6
  push_cast; ring

theorem phasePoly_negReflect (c : Fin 6 → ℤ) (z : ℝ) :
    Reference.phasePoly (negReflect6 c) z = -Reference.phasePoly c (-z) := by
  unfold Reference.phasePoly negReflect6
  simp only [Fin.val_zero, Fin.val_one]
  push_cast; ring

theorem nineEval_comb (s1 : ℤ) (c1 : Fin 10 → ℤ) (s2 : ℤ) (c2 : Fin 10 → ℤ) (z : ℝ) :
    Nine.eval (polyComb10 s1 c1 s2 c2) z =
      (s1 : ℝ) * Nine.eval c1 z + (s2 : ℝ) * Nine.eval c2 z := by
  unfold Nine.eval polyComb10
  rw [← mul_div_assoc, ← mul_div_assoc, ← add_div]
  congr 1
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  push_cast; ring

private lemma mode_neg_aux (x : ℝ) : ∀ k : ℕ, Reference.mode (-x) k = (-1 : ℝ) ^ k * Reference.mode x k
  | 0 => by simp [Reference.mode]
  | 1 => by simp [Reference.mode]
  | k + 2 => by
    simp only [Reference.mode]
    rw [mode_neg_aux x (k + 1), mode_neg_aux x k]
    have h1 : (-1 : ℝ) ^ (k + 2) = (-1 : ℝ) ^ k := by rw [pow_succ, pow_succ]; ring
    have h2 : (-1 : ℝ) ^ (k + 1) = -((-1 : ℝ) ^ k) := by rw [pow_succ]; ring
    rw [h1, h2]; ring

theorem nineEval_negReflect (c : Fin 10 → ℤ) (z : ℝ) :
    Nine.eval (negReflect10 c) z = -Nine.eval c (-z) := by
  unfold Nine.eval negReflect10
  rw [← neg_div]
  congr 1
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [mode_neg_aux]
  push_cast
  have h1 : (-1 : ℝ) ^ (k.val + 1) = -((-1 : ℝ) ^ k.val) := by rw [pow_succ]; ring
  rw [h1]; ring

theorem phasePolyMid_sound (c1 c2 : Fin 6 → ℤ) {zIv : Iv} {z : ℝ} (hz : zIv.Has z) :
    ((phasePolyIv (polyComb6 1 c1 1 c2) zIv).divNat 2).Has
      ((Reference.phasePoly c1 z + Reference.phasePoly c2 z) / 2) := by
  have h := (phasePolyIv_sound (polyComb6 1 c1 1 c2) hz).divNat (by norm_num : 0 < 2)
  rw [phasePoly_comb] at h
  simpa using h

theorem phasePolyHalf_sound (c1 c2 : Fin 6 → ℤ) {zIv : Iv} {z : ℝ} (hz : zIv.Has z) :
    ((phasePolyIv (polyComb6 1 c2 (-1) c1) zIv).divNat 2).Has
      ((Reference.phasePoly c2 z - Reference.phasePoly c1 z) / 2) := by
  have h := (phasePolyIv_sound (polyComb6 1 c2 (-1) c1) hz).divNat (by norm_num : 0 < 2)
  rw [phasePoly_comb] at h
  have heq : ((1 : ℤ) : ℝ) * Reference.phasePoly c2 z + ((-1 : ℤ) : ℝ) * Reference.phasePoly c1 z =
      Reference.phasePoly c2 z - Reference.phasePoly c1 z := by push_cast; ring
  rw [heq] at h; simpa using h

theorem nineEvalMid_sound (c1 c2 : Fin 10 → ℤ) {zIv : Iv} {z : ℝ} (hz : zIv.Has z) :
    ((nineEvalIv (polyComb10 1 c1 1 c2) zIv).divNat 2).Has
      ((Nine.eval c1 z + Nine.eval c2 z) / 2) := by
  have h := (nineEvalIv_sound (polyComb10 1 c1 1 c2) hz).divNat (by norm_num : 0 < 2)
  rw [nineEval_comb] at h
  simpa using h

theorem nineEvalHalf_sound (c1 c2 : Fin 10 → ℤ) {zIv : Iv} {z : ℝ} (hz : zIv.Has z) :
    ((nineEvalIv (polyComb10 1 c2 (-1) c1) zIv).divNat 2).Has
      ((Nine.eval c2 z - Nine.eval c1 z) / 2) := by
  have h := (nineEvalIv_sound (polyComb10 1 c2 (-1) c1) hz).divNat (by norm_num : 0 < 2)
  rw [nineEval_comb] at h
  have heq : ((1 : ℤ) : ℝ) * Nine.eval c2 z + ((-1 : ℤ) : ℝ) * Nine.eval c1 z =
      Nine.eval c2 z - Nine.eval c1 z := by push_cast; ring
  rw [heq] at h; simpa using h

/-! ### Section 2: Mid-Canceled `s`-Grid Quadrature (`x_ref = mid`) -/

private lemma ivPows_getD_sound' {xIv : Iv} {x : ℝ} (hx : xIv.Has x) (n k : ℕ) (hk : k < n) :
    ((ivPows xIv n).getD k Iv.zero).Has (x ^ k) := by
  have hgo : ∀ (m : ℕ) (cur : Iv) (curV : ℝ) (j : ℕ), j < m → cur.Has curV →
      ((ivPows.go xIv m cur).getD j Iv.zero).Has (curV * x ^ j) := by
    intro m; induction m with
    | zero => intro _ _ _ hj; omega
    | succ m ih =>
      intro cur curV j hj hcur
      cases j with
      | zero => simpa [ivPows.go] using hcur
      | succ j =>
        simp only [ivPows.go, List.getD_eq_getElem?_getD, List.getElem?_cons_succ]
        have h1 := ih (cur.mul xIv) (curV * x) j (by omega) (hcur.mul hx)
        simpa [List.getD_eq_getElem?_getD, pow_succ, mul_assoc, mul_comm x] using h1
  cases n with
  | zero => omega
  | succ n =>
    cases n with
    | zero =>
      have hk0 : k = 0 := by omega
      subst hk0; simpa [ivPows] using Iv.Has.one
    | succ n =>
      simpa [ivPows] using hgo (n + 2) Iv.one 1 k hk Iv.Has.one

private lemma ivPows_length' (x : Iv) (n : ℕ) : (ivPows x n).length = n := by
  have hgo : ∀ m cur, (ivPows.go x m cur).length = m := by
    intro m; induction m with
    | zero => intro _; rfl
    | succ m ih => intro cur; simp [ivPows.go, ih]
  cases n with
  | zero => rfl
  | succ n => cases n with | zero => rfl | succ n => exact hgo (n + 2) Iv.one

private lemma jet2Pows_getD_sound' {xJ : Jet2} {f : ℝ → ℝ} {s0 s1 : ℝ}
    (hx : xJ.Has f s0 s1) (n k : ℕ) (hk : k < n) :
    ((jet2Pows xJ n).getD k jet2Zero).Has (fun s => (f s) ^ k) s0 s1 := by
  have hgo : ∀ (m : ℕ) (cur : Jet2) (curF : ℝ → ℝ) (j : ℕ), j < m → cur.Has curF s0 s1 →
      ((jet2Pows.go xJ m cur).getD j jet2Zero).Has (fun s => curF s * (f s) ^ j) s0 s1 := by
    intro m; induction m with
    | zero => intro _ _ _ hj; omega
    | succ m ih =>
      intro cur curF j hj hcur
      cases j with
      | zero => simpa [jet2Pows.go] using hcur
      | succ j =>
        simp only [jet2Pows.go, List.getD_eq_getElem?_getD, List.getElem?_cons_succ]
        have h1 := ih (cur.mul xJ) (fun s => curF s * f s) j (by omega) (hcur.mul hx)
        have heq : (fun s => curF s * f s * f s ^ j) = fun s => curF s * f s ^ (j + 1) := funext fun s => by ring
        simpa [List.getD_eq_getElem?_getD, heq] using h1
  cases n with
  | zero => omega
  | succ n =>
    cases n with
    | zero =>
      have hk0 : k = 0 := by omega
      subst hk0; simpa [jet2Pows] using Jet2.Has.const Iv.Has.one
    | succ n =>
      simpa [jet2Pows] using hgo (n + 2) (Jet2.const Iv.one) (fun _ => 1) k hk (Jet2.Has.const Iv.Has.one)

private lemma jet2Pows_length' (x : Jet2) (n : ℕ) : (jet2Pows x n).length = n := by
  have hgo : ∀ m cur, (jet2Pows.go x m cur).length = m := by
    intro m; induction m with
    | zero => intro _; rfl
    | succ m ih => intro cur; simp [jet2Pows.go, ih]
  cases n with
  | zero => rfl
  | succ n => cases n with | zero => rfl | succ n => exact hgo (n + 2) (Jet2.const Iv.one)

private lemma zipMidAdd_length' (ds : ℕ) : ∀ (as ms : List Iv) (bs : List Jet2),
    as.length = ms.length → ms.length = bs.length → (zipMidAdd ds as ms bs).length = as.length
  | [], [], [], _, _ => rfl
  | _ :: as, _ :: ms, _ :: bs, h1, h2 => by
    simp only [zipMidAdd, List.length_cons] at h1 h2 ⊢
    exact congrArg Nat.succ (zipMidAdd_length' ds as ms bs (by omega) (by omega))
  | [], _ :: _, _, h1, _ => by simp at h1
  | _ :: _, [], _, h1, _ => by simp at h1
  | _ :: _, _ :: _, [], _, h2 => by simp at h2

private lemma zipMidAdd_getD' (ds : ℕ) : ∀ (as ms : List Iv) (bs : List Jet2) (k : ℕ),
    k < as.length → as.length = ms.length → ms.length = bs.length →
    (zipMidAdd ds as ms bs).getD k Iv.zero =
      midAdd (as.getD k Iv.zero) (ms.getD k Iv.zero) (bs.getD k jet2Zero).d2 ds
  | _ :: as, _ :: ms, _ :: bs, 0, _, _, _ => rfl
  | _ :: as, _ :: ms, _ :: bs, k + 1, hk, h1, h2 => by
    simp only [zipMidAdd, List.length_cons, List.getD_eq_getElem?_getD, List.getElem?_cons_succ] at hk h1 h2 ⊢
    simpa [List.getD_eq_getElem?_getD] using zipMidAdd_getD' ds as ms bs k (by omega) (by omega) (by omega)
  | [], _, _, _, hk, _, _ => by simp at hk
  | _ :: _, [], _, _, _, h1, _ => by simp at h1
  | _ :: _, _ :: _, [], _, _, _, h2 => by simp at h2

private lemma sGridEndsOk_sound' {pts : List SN} (h : sGridEndsOk pts = true) :
    ∃ rest, pts = SN.negOf S :: rest ∧ listLast (SN.negOf S) rest = SN.one := by
  cases pts with
  | nil => exact absurd h (by decide)
  | cons s0 rest =>
    simp only [sGridEndsOk, Bool.and_eq_true, beq_iff_eq] at h
    rcases h with ⟨rfl, hlast⟩
    exact ⟨rest, rfl, hlast⟩

/-- Mid-canceled `s`-grid midpoint quadrature (`x_ref = mid`, so `x^2 - mid^2 = half*s*(2*mid + half*s)`). -/
def evalBandSPtsMid (midIv halfIv : Iv) (cIvs : Fin 16 → Iv) (c0 : SN) (R : ℕ) :
    BandAcc → List SN → BandAcc
  | acc, s0 :: s1 :: rest =>
    if !acc.ok then acc
    else if !s0.leB s1 then { acc with ok := false }
    else
      let ds := (s1.sub s0).mag
      let smIv := ((Iv.pt s0).add (Iv.pt s1)).divNat 2
      let sIv : Iv := ⟨s0, s1⟩
      let twoMid := midIv.add midIv
      -- Midpoint evaluation:
      let pm := (chebEvalIv 16 cIvs smIv).sub (Iv.pt c0)
      let hsm := halfIv.mul smIv
      let wmArg := negInv50.mul (hsm.mul (twoMid.add hsm))
      let wm := wmArg.exp
      let emArg := (Iv.pt negHalfSN).mul pm.sq
      let wem := wm.mul emArg.exp
      let pmPows := ivPows pm 15
      let midRaw := pmPows.map (fun p => p.mul wm)
      let midMu := (pmPows.take 12).map (fun p => p.mul wem)
      -- Box `Jet2` evaluation:
      let sJ := Jet2.var sIv
      let pJ := (chebEvalJet2 16 cIvs sJ).sub (Jet2.const (Iv.pt c0))
      let hsJ := (Jet2.const halfIv).mul sJ
      let wJArg := (Jet2.const negInv50).mul (hsJ.mul ((Jet2.const twoMid).add hsJ))
      let wJ := wJArg.exp
      let eJArg := (Jet2.const (Iv.pt negHalfSN)).mul pJ.sq
      let weJ := wJ.mul eJArg.exp
      let pJPows := jet2Pows pJ 15
      let boxRaw := pJPows.map (fun p => p.mul wJ)
      let boxMu := (pJPows.take 12).map (fun p => p.mul weJ)
      let okStep := Nat.ble pJ.v.maxAbs R && expOkB wmArg.hi && expOkB wJArg.v.hi &&
                    expOkB emArg.hi && expOkB eJArg.v.hi
      if !okStep then { acc with ok := false }
      else
        let acc' : BandAcc := {
          ok := true
          zw := midAdd acc.zw wm wJ.d2 ds
          mu := zipMidAdd ds acc.mu midMu boxMu
          raw := zipMidAdd ds acc.raw midRaw boxRaw
        }
        evalBandSPtsMid midIv halfIv cIvs c0 R acc' (s1 :: rest)
  | acc, _ => acc

def certBandMidFinalOk (sPts : List SN) (halfIv : Iv) (acc : BandAcc) (B : BandData) : Bool :=
  sGridEndsOk sPts && posOkB halfIv && acc.ok && posOkB acc.zw &&
    checkListCont 12 acc.zw acc.mu B.mus &&
    checkListCont 15 acc.zw acc.raw B.raws

def certRatioMidFinalOk (midA halfA midB halfB midDiff zwA zwB M_iv : Iv) : Bool :=
  let expArg := negInv50.mul (midDiff.mul (midA.add midB))
  let numA := halfA.mul zwA
  let denB := halfB.mul zwB
  let q := expArg.exp.mul (numA.divPos denB)
  posOkB denB && expOkB expArg.hi && SN.leB M_iv.lo q.lo && SN.leB q.hi M_iv.hi

theorem evalBandSPtsMid_ok_false_eq (midIv halfIv : Iv) (cIvs : Fin 16 → Iv) (c0 : SN) (R : ℕ)
    (acc : BandAcc) (pts : List SN) (h : acc.ok = false) :
    evalBandSPtsMid midIv halfIv cIvs c0 R acc pts = acc := by
  cases pts with
  | nil => rfl
  | cons s0 rest =>
    cases rest with
    | nil => rfl
    | cons s1 rest' => simp [evalBandSPtsMid, h]

theorem evalBandSPtsMid_append (midIv halfIv : Iv) (cIvs : Fin 16 → Iv) (c0 : SN) (R : ℕ)
    (acc : BandAcc) (pts1 : List SN) (sMid : SN) (pts2 : List SN) :
    evalBandSPtsMid midIv halfIv cIvs c0 R acc (pts1 ++ sMid :: pts2) =
    evalBandSPtsMid midIv halfIv cIvs c0 R (evalBandSPtsMid midIv halfIv cIvs c0 R acc (pts1 ++ [sMid])) (sMid :: pts2) := by
  induction pts1 generalizing acc with
  | nil => simp [evalBandSPtsMid]
  | cons s0 rest ih =>
    cases rest with
    | nil =>
      simp only [List.nil_append, List.cons_append, evalBandSPtsMid]
      split_ifs with h1 h2 h3
      · rw [evalBandSPtsMid_ok_false_eq _ _ _ _ _ _ _ (Bool.eq_false_iff.mpr (by simpa using h1))]
      · rw [evalBandSPtsMid_ok_false_eq _ _ _ _ _ _ _ rfl]
      · rw [evalBandSPtsMid_ok_false_eq _ _ _ _ _ _ _ rfl]
      · rfl
    | cons s1 rest' =>
      simp only [List.cons_append, evalBandSPtsMid]
      split_ifs with h1 h2 h3
      · rw [evalBandSPtsMid_ok_false_eq _ _ _ _ _ _ _ (Bool.eq_false_iff.mpr (by simpa using h1))]
      · rw [evalBandSPtsMid_ok_false_eq _ _ _ _ _ _ _ rfl]
      · rw [evalBandSPtsMid_ok_false_eq _ _ _ _ _ _ _ rfl]
      · exact ih _

private def BandAccMidHas (mid half : ℝ) (c : Fin 16 → ℝ) (c0 : ℝ) (R : ℕ)
    (acc : BandAcc) (sStart sCur : ℝ) : Prop :=
  let P : ℝ → ℝ := fun s => (∑ k : Fin 16, c k * Reference.mode s k.val) - c0
  let W : ℝ → ℝ := fun s => Real.exp (-(((mid + half * s) - mid) * ((mid + half * s) + mid)) / 50)
  sStart ≤ sCur ∧
  acc.mu.length = 12 ∧ acc.raw.length = 15 ∧
  (sStart < sCur → ∀ s ∈ Icc sStart sCur, |P s| ≤ (R : ℝ) / S) ∧
  acc.zw.Has (∫ s in sStart..sCur, W s) ∧
  (∀ k : Fin 12, (acc.mu.getD k.val Iv.zero).Has (∫ s in sStart..sCur, (P s) ^ k.val * (W s * Real.exp (-(P s) ^ 2 / 2)))) ∧
  (∀ k : Fin 15, (acc.raw.getD k.val Iv.zero).Has (∫ s in sStart..sCur, (P s) ^ k.val * W s))

set_option maxHeartbeats 600000 in
private lemma evalBandSPtsMid_sound {midIv halfIv : Iv} {cIvs : Fin 16 → Iv} {c0 : SN} {R : ℕ}
    {mid half sStart : ℝ} {c : Fin 16 → ℝ}
    (hmid : midIv.Has mid) (hhalf : halfIv.Has half)
    (hc : ∀ k : Fin 16, (cIvs k).Has (c k)) :
    ∀ (pts : List SN) (s0 : SN) (acc : BandAcc),
      BandAccMidHas mid half c c0.toReal R acc sStart s0.toReal →
      (evalBandSPtsMid midIv halfIv cIvs c0 R acc (s0 :: pts)).ok = true →
      BandAccMidHas mid half c c0.toReal R
        (evalBandSPtsMid midIv halfIv cIvs c0 R acc (s0 :: pts)) sStart (listLast s0 pts).toReal := by
  intro pts; induction pts with
  | nil => intro s0 acc hacc _; simpa [evalBandSPtsMid, listLast] using hacc
  | cons s1 rest ih =>
    intro s0 acc hacc hok
    have hacc_ok : acc.ok = true := by
      cases hc' : acc.ok
      · rw [evalBandSPtsMid_ok_false_eq _ _ _ _ _ _ _ hc'] at hok; rw [hc'] at hok; exact absurd hok (by decide)
      · rfl
    unfold evalBandSPtsMid at hok ⊢
    simp only [hacc_ok, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    have hleB : s0.leB s1 = true := by
      cases hc' : s0.leB s1
      · simp only [hc', Bool.not_false, ↓reduceIte] at hok; exact absurd hok (by decide)
      · rfl
    simp only [hleB, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    have hs01 : s0.toReal ≤ s1.toReal := (SN.leB_iff s0 s1).mp hleB
    have hds : s1.toReal - s0.toReal = ((s1.sub s0).mag : ℝ) / S := by
      have hsub := SN.toReal_sub s1 s0
      have hnn : 0 ≤ (s1.sub s0).toReal := by linarith only [hsub, hs01]
      rw [← hsub]; unfold SN.toReal at hnn ⊢; split_ifs at hnn ⊢
      · have hp : (0 : ℝ) ≤ ((s1.sub s0).mag : ℝ) / S := by positivity
        linarith only [hnn, hp]
      · rfl
    set ds := (s1.sub s0).mag
    set smIv := ((Iv.pt s0).add (Iv.pt s1)).divNat 2
    set sIv : Iv := ⟨s0, s1⟩
    set twoMid := midIv.add midIv
    set pm := (chebEvalIv 16 cIvs smIv).sub (Iv.pt c0)
    set hsm := halfIv.mul smIv
    set wmArg := negInv50.mul (hsm.mul (twoMid.add hsm))
    set wm := wmArg.exp
    set emArg := (Iv.pt negHalfSN).mul pm.sq
    set wem := wm.mul emArg.exp
    set pmPows := ivPows pm 15
    set midRaw := pmPows.map (fun p => p.mul wm)
    set midMu := (pmPows.take 12).map (fun p => p.mul wem)
    set sJ := Jet2.var sIv
    set pJ := (chebEvalJet2 16 cIvs sJ).sub (Jet2.const (Iv.pt c0))
    set halfSJ := (Jet2.const halfIv).mul sJ
    set wJArg := (Jet2.const negInv50).mul (halfSJ.mul ((Jet2.const twoMid).add halfSJ))
    set wJ := wJArg.exp
    set eJArg := (Jet2.const (Iv.pt negHalfSN)).mul pJ.sq
    set weJ := wJ.mul eJArg.exp
    set pJPows := jet2Pows pJ 15
    set boxRaw := pJPows.map (fun p => p.mul wJ)
    set boxMu := (pJPows.take 12).map (fun p => p.mul weJ)
    set okStep := Nat.ble pJ.v.maxAbs R && expOkB wmArg.hi && expOkB wJArg.v.hi &&
                  expOkB emArg.hi && expOkB eJArg.v.hi
    have hstep_ok : okStep = true := by
      cases hc' : okStep
      · simp only [hc', Bool.not_false, ↓reduceIte] at hok; exact absurd hok (by decide)
      · rfl
    simp only [hstep_ok, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    simp only [okStep, Bool.and_eq_true] at hstep_ok
    obtain ⟨⟨⟨⟨hR_le, hwm_ok⟩, hwJ_ok⟩, hem_ok⟩, heJ_ok⟩ := hstep_ok
    let P : ℝ → ℝ := fun s => (∑ k : Fin 16, c k * Reference.mode s k.val) - c0.toReal
    let W : ℝ → ℝ := fun s => Real.exp (-(((mid + half * s) - mid) * ((mid + half * s) + mid)) / 50)
    have harg_eq : ∀ s : ℝ, -(1 / 50 : ℝ) * ((half * s) * ((mid + mid) + half * s)) =
        -(((mid + half * s) - mid) * ((mid + half * s) + mid)) / 50 := fun s => by ring
    have hsm' : smIv.Has ((s0.toReal + s1.toReal) / 2) := by
      simpa using ((Iv.Has.pt (a := s0)).add (Iv.Has.pt (a := s1))).divNat (by norm_num : 0 < 2)
    have htwoMid : twoMid.Has (mid + mid) := hmid.add hmid
    have hpm : pm.Has (P ((s0.toReal + s1.toReal) / 2)) :=
      (chebEvalIv_sound (by norm_num) hc hsm').sub Iv.Has.pt
    have hwmArg : wmArg.Has (-(((mid + half * ((s0.toReal + s1.toReal) / 2)) - mid) *
        ((mid + half * ((s0.toReal + s1.toReal) / 2)) + mid)) / 50) :=
      harg_eq _ ▸ negInv50_sound.mul ((hhalf.mul hsm').mul (htwoMid.add (hhalf.mul hsm')))
    have hwm : wm.Has (W ((s0.toReal + s1.toReal) / 2)) := hwmArg.exp ((expOkB_iff _).mp hwm_ok)
    have hemArg : emArg.Has (-(P ((s0.toReal + s1.toReal) / 2)) ^ 2 / 2) := by
      have h1 := (negHalfSN_eq ▸ Iv.Has.pt).mul hpm.sq
      have heq : (-0.5 : ℝ) * (P ((s0.toReal + s1.toReal) / 2)) ^ 2 = -(P ((s0.toReal + s1.toReal) / 2)) ^ 2 / 2 := by ring
      exact heq ▸ h1
    have hwem : wem.Has (W ((s0.toReal + s1.toReal) / 2) * Real.exp (-(P ((s0.toReal + s1.toReal) / 2)) ^ 2 / 2)) :=
      hwm.mul (hemArg.exp ((expOkB_iff _).mp hem_ok))
    have hsJ : sJ.Has (fun s => s) s0.toReal s1.toReal := by
      simpa only [add_zero] using jet2_var_add (shift := 0) (fun s hs => by simpa only [add_zero] using hs)
    have hpJ : pJ.Has P s0.toReal s1.toReal :=
      (chebEvalJet2_sound (by norm_num) hc (fun s hs => hs)).sub (Jet2.Has.const Iv.Has.pt)
    have hhsJ : halfSJ.Has (fun s => half * s) s0.toReal s1.toReal := (Jet2.Has.const hhalf).mul hsJ
    have hwJArg : wJArg.Has (fun s => -(((mid + half * s) - mid) * ((mid + half * s) + mid)) / 50) s0.toReal s1.toReal :=
      (funext fun s => harg_eq s) ▸
        (Jet2.Has.const negInv50_sound).mul (hhsJ.mul ((Jet2.Has.const htwoMid).add hhsJ))
    have hwJ : wJ.Has W s0.toReal s1.toReal := hwJArg.exp ((expOkB_iff _).mp hwJ_ok)
    have heJArg : eJArg.Has (fun s => -(P s) ^ 2 / 2) s0.toReal s1.toReal := by
      have h1 := (Jet2.Has.const (negHalfSN_eq ▸ Iv.Has.pt)).mul hpJ.sq
      have heq : (fun s => (-0.5 : ℝ) * (P s) ^ 2) = fun s => -(P s) ^ 2 / 2 := funext fun s => by ring
      exact heq ▸ h1
    have hweJ : weJ.Has (fun s => W s * Real.exp (-(P s) ^ 2 / 2)) s0.toReal s1.toReal :=
      hwJ.mul (heJArg.exp ((expOkB_iff _).mp heJ_ok))
    obtain ⟨hstart_le, hlen_mu, hlen_raw, hR_prev, hzw_prev, hmu_prev, hraw_prev⟩ := hacc
    have hpm_len : pmPows.length = 15 := ivPows_length' pm 15
    have hpJ_len : pJPows.length = 15 := jet2Pows_length' pJ 15
    have hlen_midMu : midMu.length = 12 := by simp [midMu, hpm_len]
    have hlen_boxMu : boxMu.length = 12 := by simp [boxMu, hpJ_len]
    have hlen_midRaw : midRaw.length = 15 := by simp [midRaw, hpm_len]
    have hlen_boxRaw : boxRaw.length = 15 := by simp [boxRaw, hpJ_len]
    have hcontP : Continuous P := by
      have hm : ∀ k : ℕ, Continuous (fun s => Reference.mode s k) := fun k => by
        induction k using Nat.strong_induction_on with
        | h k ih =>
          match k with
          | 0 => simp [Reference.mode]; exact continuous_const
          | 1 => simp [Reference.mode]; exact continuous_id
          | n + 2 =>
            have hstep : (fun s => Reference.mode s (n + 2)) =
                fun s => 2 * s * Reference.mode s (n + 1) - Reference.mode s n := rfl
            rw [hstep]
            exact ((continuous_const.mul continuous_id).mul (ih (n + 1) (by omega))).sub (ih n (by omega))
      exact (continuous_finset_sum _ fun k _ => continuous_const.mul (hm k.val)).sub continuous_const
    have hcontW : Continuous W := Real.continuous_exp.comp (by fun_prop)
    have hcontE : Continuous (fun s => Real.exp (-(P s) ^ 2 / 2)) :=
      Real.continuous_exp.comp (((hcontP.pow 2).neg).div_const 2)
    have hnext : BandAccMidHas mid half c c0.toReal R
        ⟨true, midAdd acc.zw wm wJ.d2 ds, zipMidAdd ds acc.mu midMu boxMu, zipMidAdd ds acc.raw midRaw boxRaw⟩
        sStart s1.toReal := by
      refine ⟨hstart_le.trans hs01,
        by rw [zipMidAdd_length' ds acc.mu midMu boxMu (by omega) (by omega), hlen_mu],
        by rw [zipMidAdd_length' ds acc.raw midRaw boxRaw (by omega) (by omega), hlen_raw],
        ?_, ?_, ?_, ?_⟩
      · intro hlt s hs
        by_cases hs_le : s ≤ s0.toReal
        · by_cases hlt0 : sStart < s0.toReal
          · exact hR_prev hlt0 s ⟨hs.1, hs_le⟩
          · have hss0 : s = s0.toReal := le_antisymm hs_le (by linarith only [hs.1, hlt0])
            have h1 := hpJ.2.2.1 s ⟨hss0 ▸ le_rfl, hss0 ▸ hs01⟩
            have h2 := h1.abs_le_maxAbs
            have h3 : (pJ.v.maxAbs : ℝ) / S ≤ (R : ℝ) / S :=
              div_le_div_of_nonneg_right (Nat.cast_le.mpr (Nat.ble_eq.mp hR_le)) S_pos.le
            exact h2.trans h3
        · have h1 := hpJ.2.2.1 s ⟨le_of_not_ge hs_le, hs.2⟩
          have h2 := h1.abs_le_maxAbs
          have h3 : (pJ.v.maxAbs : ℝ) / S ≤ (R : ℝ) / S :=
            div_le_div_of_nonneg_right (Nat.cast_le.mpr (Nat.ble_eq.mp hR_le)) S_pos.le
          exact h2.trans h3
      · have hadd := intervalIntegral.integral_add_adjacent_intervals
          (hcontW.intervalIntegrable (μ := volume) sStart s0.toReal)
          (hcontW.intervalIntegrable (μ := volume) s0.toReal s1.toReal)
        exact hadd ▸ midAdd_sound hzw_prev hwm (jet2_toD2 hwJ) hs01 hds
      · intro k
        rw [zipMidAdd_getD' ds acc.mu midMu boxMu k.val (by omega) (by omega) (by omega)]
        have hmid_get : midMu.getD k.val Iv.zero = (pmPows.getD k.val Iv.zero).mul wem := by
          have hk12 : k.val < (pmPows.take 12).length := by simp [hpm_len]
          have h1 : midMu.getD k.val Iv.zero = ((pmPows.take 12).getD k.val Iv.zero).mul wem := by
            simp only [midMu, List.getD_eq_getElem?_getD, List.getElem?_map,
              List.getElem?_eq_getElem hk12, Option.map_some, Option.getD_some]
          have h2 : (pmPows.take 12).getD k.val Iv.zero = pmPows.getD k.val Iv.zero := by
            simp only [List.getD_eq_getElem?_getD, List.getElem?_take_of_lt k.isLt]
          rw [h1, h2]
        have hbox_get : boxMu.getD k.val jet2Zero = (pJPows.getD k.val jet2Zero).mul weJ := by
          have hk12 : k.val < (pJPows.take 12).length := by simp [hpJ_len]
          have h1 : boxMu.getD k.val jet2Zero = ((pJPows.take 12).getD k.val jet2Zero).mul weJ := by
            simp only [boxMu, List.getD_eq_getElem?_getD, List.getElem?_map,
              List.getElem?_eq_getElem hk12, Option.map_some, Option.getD_some]
          have h2 : (pJPows.take 12).getD k.val jet2Zero = pJPows.getD k.val jet2Zero := by
            simp only [List.getD_eq_getElem?_getD, List.getElem?_take_of_lt k.isLt]
          rw [h1, h2]
        rw [hmid_get, hbox_get]
        have hm_has := (ivPows_getD_sound' hpm 15 k.val (by omega)).mul hwem
        have hb_has := (jet2Pows_getD_sound' hpJ 15 k.val (by omega)).mul hweJ
        have hcf : Continuous (fun s => (P s) ^ k.val * (W s * Real.exp (-(P s) ^ 2 / 2))) :=
          (hcontP.pow k.val).mul (hcontW.mul hcontE)
        have hadd := intervalIntegral.integral_add_adjacent_intervals
          (hcf.intervalIntegrable (μ := volume) sStart s0.toReal)
          (hcf.intervalIntegrable (μ := volume) s0.toReal s1.toReal)
        exact hadd ▸ midAdd_sound (hmu_prev k) hm_has (jet2_toD2 hb_has) hs01 hds
      · intro k
        rw [zipMidAdd_getD' ds acc.raw midRaw boxRaw k.val (by omega) (by omega) (by omega)]
        have hmid_get : midRaw.getD k.val Iv.zero = (pmPows.getD k.val Iv.zero).mul wm := by
          have hk15 : k.val < pmPows.length := by omega
          simp only [midRaw, List.getD_eq_getElem?_getD, List.getElem?_map,
            List.getElem?_eq_getElem hk15, Option.map_some, Option.getD_some]
        have hbox_get : boxRaw.getD k.val jet2Zero = (pJPows.getD k.val jet2Zero).mul wJ := by
          have hk15 : k.val < pJPows.length := by omega
          simp only [boxRaw, List.getD_eq_getElem?_getD, List.getElem?_map,
            List.getElem?_eq_getElem hk15, Option.map_some, Option.getD_some]
        rw [hmid_get, hbox_get]
        have hm_has := (ivPows_getD_sound' hpm 15 k.val k.isLt).mul hwm
        have hb_has := (jet2Pows_getD_sound' hpJ 15 k.val k.isLt).mul hwJ
        have hcf : Continuous (fun s => (P s) ^ k.val * W s) := (hcontP.pow k.val).mul hcontW
        have hadd := intervalIntegral.integral_add_adjacent_intervals
          (hcf.intervalIntegrable (μ := volume) sStart s0.toReal)
          (hcf.intervalIntegrable (μ := volume) s0.toReal s1.toReal)
        exact hadd ▸ midAdd_sound (hraw_prev k) hm_has (jet2_toD2 hb_has) hs01 hds
    exact ih s1 _ hnext hok

/-- Soundness of mid-canceled band certification (`x_ref = (C.a + C.b)/2`): also returns `acc.zw.Has ...`
so `certRatioMidFinalOk_sound` reuses `acc.zw` directly with zero duplicate `s`-integration! -/
theorem certBandMidOk_of_acc {sPts : List SN} {midIv halfIv : Iv} {cIvs : Fin 16 → Iv}
    {acc : BandAcc} {B : BandData} {C : Curve} {δ : ℝ}
    (hmirror : C.mirror = false)
    (hmid : midIv.Has ((C.a + C.b) / 2)) (hhalf : halfIv.Has ((C.b - C.a) / 2))
    (hc0 : (cIvs 0).Has (C.coeff 0 - δ))
    (hcRest : ∀ k : Fin 16, k.val ≠ 0 → (cIvs k).Has (C.coeff k))
    (hacc : evalBandSPtsMid midIv halfIv cIvs B.c0 B.R BandAcc.zero sPts = acc)
    (hfin : certBandMidFinalOk sPts halfIv acc B = true) :
    C.a < C.b ∧
    Arc C.signal (B.c0.toReal - (B.R : ℝ) / S + δ) (B.c0.toReal + (B.R : ℝ) / S + δ) ∧
    B.Has (shift C.signal (-δ)) ∧
    acc.zw.Has (∫ s in (-1 : ℝ)..1,
      Real.exp (-((((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - (C.a + C.b) / 2) *
        (((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) + (C.a + C.b) / 2)) / 50)) := by
  unfold certBandMidFinalOk at hfin
  simp only [Bool.and_eq_true] at hfin
  obtain ⟨⟨⟨⟨⟨hgrid_ok, hhalf_pos⟩, hacc_ok⟩, hzw_pos⟩, hmu_ok⟩, hraw_ok⟩ := hfin
  have hC_lt : C.a < C.b := by
    unfold posOkB at hhalf_pos; simp only [Bool.and_eq_true, Bool.not_eq_true', Nat.blt_eq] at hhalf_pos
    have h1 : halfIv.lo.toReal = (halfIv.lo.mag : ℝ) / S := by simp [SN.toReal, hhalf_pos.1.1.1]
    have h2 : 0 < (C.b - C.a) / 2 := lt_of_lt_of_le (div_pos (Nat.cast_pos.mpr hhalf_pos.1.1.2) S_pos) (h1 ▸ hhalf.1)
    linarith
  let cShift : Fin 16 → ℝ := fun k => if k.val = 0 then C.coeff 0 - δ else C.coeff k
  have hcShift : ∀ k : Fin 16, (cIvs k).Has (cShift k) := fun k => by
    by_cases hk0 : k.val = 0
    · have hk : k = 0 := Fin.ext hk0; subst hk; simpa [cShift] using hc0
    · have hval : cShift k = C.coeff k := if_neg hk0
      rw [hval]; exact hcRest k hk0
  obtain ⟨rest, hgrid, hlast⟩ := sGridEndsOk_sound' hgrid_ok
  rw [hgrid] at hacc
  have hzero : BandAccMidHas ((C.a + C.b) / 2) ((C.b - C.a) / 2) cShift B.c0.toReal B.R
      BandAcc.zero (SN.negOf S).toReal (SN.negOf S).toReal := by
    refine ⟨le_rfl, rfl, rfl, fun h => absurd h (lt_irrefl _),
      by simpa [BandAcc.zero] using Iv.Has.zero, ?_, ?_⟩
    · intro k
      have hk : (BandAcc.zero.mu.getD k.val Iv.zero) = Iv.zero := by fin_cases k <;> rfl
      rw [hk, intervalIntegral.integral_same]; exact Iv.Has.zero
    · intro k
      have hk : (BandAcc.zero.raw.getD k.val Iv.zero) = Iv.zero := by fin_cases k <;> rfl
      rw [hk, intervalIntegral.integral_same]; exact Iv.Has.zero
  have hfin' := evalBandSPtsMid_sound hmid hhalf hcShift rest (SN.negOf S) BandAcc.zero hzero (hacc.symm ▸ hacc_ok)
  rw [hacc] at hfin'
  have hneg1 : (SN.negOf S).toReal = -1 := by rw [SN.toReal_negOf, div_self S_pos.ne']
  rw [hlast, hneg1, SN.toReal_one] at hfin'
  obtain ⟨_, _, _, hR_all, hzw_has, hmu_has, hraw_has⟩ := hfin'
  have hR_Icc := hR_all (by norm_num : (-1 : ℝ) < 1)
  have hphys_eq : ∀ x : ℝ, C.physical x - δ = ∑ k : Fin 16, cShift k * Reference.mode (C.up x) k.val := fun x => by
    simp only [Curve.physical, hmirror, Bool.false_eq_true, ↓reduceIte]
    have hsplit : ∑ k : Fin 16, cShift k * Reference.mode (C.up x) k.val =
        (C.coeff 0 - δ) * Reference.mode (C.up x) 0 +
        ∑ k ∈ Finset.univ.erase (0 : Fin 16), C.coeff k * Reference.mode (C.up x) k.val := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (0 : Fin 16))]
      exact congrArg ((C.coeff 0 - δ) * Reference.mode (C.up x) 0 + ·)
        (Finset.sum_congr rfl fun k hk => by
          have hne : k.val ≠ 0 := fun h => (Finset.mem_erase.mp hk).1 (Fin.ext h)
          have hval : cShift k = C.coeff k := if_neg hne
          rw [hval])
    have hsplit2 : ∑ k : Fin 16, C.coeff k * Reference.mode (C.up x) k.val =
        C.coeff 0 * Reference.mode (C.up x) 0 +
        ∑ k ∈ Finset.univ.erase (0 : Fin 16), C.coeff k * Reference.mode (C.up x) k.val :=
      (Finset.add_sum_erase _ _ (Finset.mem_univ (0 : Fin 16))).symm
    rw [hsplit, hsplit2]; simp only [Reference.mode]; ring
  have hup_eq : ∀ s : ℝ, C.up ((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) = s := fun s => by
    unfold Curve.up; field_simp [(sub_pos.mpr hC_lt).ne']; ring
  have hup_mem : ∀ t : ℝ, C.up (Shape.Q C.a C.b t) ∈ Icc (-1 : ℝ) 1 := fun t => by
    have hq := Shape.Q_in hC_lt t
    have hpos : 0 < C.b - C.a := sub_pos.mpr hC_lt
    unfold Curve.up
    constructor
    · rw [le_sub_iff_add_le, neg_add_cancel]; exact div_nonneg (by linarith [hq.1]) hpos.le
    · rw [sub_le_iff_le_add, div_le_iff₀ hpos]; linarith [hq.2]
  have hcont_phys : Continuous (fun x => C.physical x - δ - B.c0.toReal) :=
    (C.smooth_physical.continuous.sub continuous_const).sub continuous_const
  have hcont_sig : Continuous C.signal := C.smooth_physical.continuous.comp (Cal.Q_cont hC_lt)
  have hR_shift : ∀ t : ℝ, |shift C.signal (-δ) t - B.c0.toReal| ≤ (B.R : ℝ) / S := fun t => by
    have hs := hup_mem t
    have heq : shift C.signal (-δ) t - B.c0.toReal =
        (∑ k : Fin 16, cShift k * Reference.mode (C.up (Shape.Q C.a C.b t)) k.val) - B.c0.toReal := by
      unfold shift Curve.signal; rw [← hphys_eq]; ring
    rw [heq]; exact hR_Icc _ hs
  have hArcC : Arc C.signal (B.c0.toReal - (B.R : ℝ) / S + δ) (B.c0.toReal + (B.R : ℝ) / S + δ) := by
    refine ⟨hcont_sig.measurable, fun t _ => ?_, fun t _ => hcont_sig.continuousAt⟩
    have h1 := abs_le.mp (hR_shift t); unfold shift at h1
    exact ⟨by linarith only [h1.1], by linarith only [h1.2]⟩
  refine ⟨hC_lt, hArcC, ⟨⟨B.c0.toReal - (B.R : ℝ) / S, B.c0.toReal + (B.R : ℝ) / S, by
    simpa [sub_eq_add_neg, add_assoc] using hArcC.shifted (-δ)⟩, fun t _ => hR_shift t, ?_, ?_⟩, hzw_has⟩
  · intro k
    have hcont_g : Continuous (fun x => (C.physical x - δ - B.c0.toReal) ^ k.val *
        Real.exp (-((C.physical x - δ - B.c0.toReal) ^ 2) / 2)) :=
      (hcont_phys.pow k.val).mul (Real.continuous_exp.comp ((hcont_phys.pow 2).neg.div_const 2))
    have havg := avg_Q_eq_scaled_ratio hC_lt ((C.a + C.b) / 2) hcont_g
    dsimp only at havg
    have hshift_eq : (fun t => (shift C.signal (-δ) t - B.c0.toReal) ^ k.val *
          Real.exp (-((shift C.signal (-δ) t - B.c0.toReal) ^ 2) / 2)) =
        fun t => (C.physical (Shape.Q C.a C.b t) - δ - B.c0.toReal) ^ k.val *
          Real.exp (-((C.physical (Shape.Q C.a C.b t) - δ - B.c0.toReal) ^ 2) / 2) := by
      ext t; unfold shift Curve.signal; ring_nf
    rw [hshift_eq, havg]
    have hnum_eq : (∫ s in (-1 : ℝ)..1,
        (C.physical ((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - δ - B.c0.toReal) ^ k.val *
          Real.exp (-((C.physical ((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - δ - B.c0.toReal) ^ 2) / 2) *
          Real.exp (-((((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - (C.a + C.b) / 2) *
            (((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) + (C.a + C.b) / 2)) / 50)) =
        ∫ s in (-1 : ℝ)..1,
          ((∑ j : Fin 16, cShift j * Reference.mode s j.val) - B.c0.toReal) ^ k.val *
            (Real.exp (-((((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - (C.a + C.b) / 2) *
              (((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) + (C.a + C.b) / 2)) / 50) *
            Real.exp (-((∑ j : Fin 16, cShift j * Reference.mode s j.val) - B.c0.toReal) ^ 2 / 2)) := by
      apply intervalIntegral.integral_congr; intro s _; dsimp only
      rw [hphys_eq, hup_eq]; ring
    rw [hnum_eq]
    have hq := (hmu_has k).divPos hzw_has hzw_pos
    unfold checkListCont at hmu_ok
    rw [List.all_eq_true] at hmu_ok
    have hk := hmu_ok k (List.mem_finRange k)
    simp only [Bool.and_eq_true] at hk
    exact ⟨((SN.leB_iff _ _).mp hk.1).trans hq.1, hq.2.trans ((SN.leB_iff _ _).mp hk.2)⟩
  · intro k
    have hcont_g : Continuous (fun x => (C.physical x - δ - B.c0.toReal) ^ k.val) := hcont_phys.pow k.val
    have havg := avg_Q_eq_scaled_ratio hC_lt ((C.a + C.b) / 2) hcont_g
    dsimp only at havg
    have hshift_eq : (fun t => (shift C.signal (-δ) t - B.c0.toReal) ^ k.val) =
        fun t => (C.physical (Shape.Q C.a C.b t) - δ - B.c0.toReal) ^ k.val := by
      ext t; unfold shift Curve.signal; ring_nf
    rw [hshift_eq, havg]
    have hnum_eq : (∫ s in (-1 : ℝ)..1,
        (C.physical ((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - δ - B.c0.toReal) ^ k.val *
          Real.exp (-((((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - (C.a + C.b) / 2) *
            (((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) + (C.a + C.b) / 2)) / 50)) =
        ∫ s in (-1 : ℝ)..1,
          ((∑ j : Fin 16, cShift j * Reference.mode s j.val) - B.c0.toReal) ^ k.val *
            Real.exp (-((((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - (C.a + C.b) / 2) *
              (((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) + (C.a + C.b) / 2)) / 50) := by
      apply intervalIntegral.integral_congr; intro s _; dsimp only
      rw [hphys_eq, hup_eq]
    rw [hnum_eq]
    have hq := (hraw_has k).divPos hzw_has hzw_pos
    unfold checkListCont at hraw_ok
    rw [List.all_eq_true] at hraw_ok
    have hk := hraw_ok k (List.mem_finRange k)
    simp only [Bool.and_eq_true] at hk
    exact ⟨((SN.leB_iff _ _).mp hk.1).trans hq.1, hq.2.trans ((SN.leB_iff _ _).mp hk.2)⟩

/-- Soundness of mid-canceled mass-ratio certification reusing `zwA, zwB` directly from `certBandMidOk_of_acc`! -/
theorem certRatioMidFinalOk_sound {midA halfA midB halfB midDiff zwA zwB M_iv : Iv} {CA CB : Curve}
    (hA_lt : CA.a < CA.b) (hB_lt : CB.a < CB.b)
    (hmidA : midA.Has ((CA.a + CA.b) / 2)) (hhalfA : halfA.Has ((CA.b - CA.a) / 2))
    (hmidB : midB.Has ((CB.a + CB.b) / 2)) (hhalfB : halfB.Has ((CB.b - CB.a) / 2))
    (hmidDiff : midDiff.Has ((CA.a + CA.b) / 2 - (CB.a + CB.b) / 2))
    (hzwA : zwA.Has (∫ s in (-1 : ℝ)..1,
      Real.exp (-((((CA.a + CA.b) / 2 + (CA.b - CA.a) / 2 * s) - (CA.a + CA.b) / 2) *
        (((CA.a + CA.b) / 2 + (CA.b - CA.a) / 2 * s) + (CA.a + CA.b) / 2)) / 50)))
    (hzwB : zwB.Has (∫ s in (-1 : ℝ)..1,
      Real.exp (-((((CB.a + CB.b) / 2 + (CB.b - CB.a) / 2 * s) - (CB.a + CB.b) / 2) *
        (((CB.a + CB.b) / 2 + (CB.b - CB.a) / 2 * s) + (CB.a + CB.b) / 2)) / 50)))
    (hok : certRatioMidFinalOk midA halfA midB halfB midDiff zwA zwB M_iv = true) :
    M_iv.Has (CA.m / CB.m) := by
  unfold certRatioMidFinalOk at hok
  dsimp only at hok
  simp only [Bool.and_eq_true] at hok
  obtain ⟨⟨⟨hden_pos, hexp_ok⟩, hlo⟩, hhi⟩ := hok
  have harg : (negInv50.mul (midDiff.mul (midA.add midB))).Has
      (-(((CA.a + CA.b) / 2 - (CB.a + CB.b) / 2) * ((CA.a + CA.b) / 2 + (CB.a + CB.b) / 2)) / 50) := by
    have h1 := negInv50_sound.mul (hmidDiff.mul (hmidA.add hmidB))
    have heq : -(1 / 50 : ℝ) * (((CA.a + CA.b) / 2 - (CB.a + CB.b) / 2) *
        ((CA.a + CA.b) / 2 + (CB.a + CB.b) / 2)) =
        -(((CA.a + CA.b) / 2 - (CB.a + CB.b) / 2) * ((CA.a + CA.b) / 2 + (CB.a + CB.b) / 2)) / 50 := by ring
    exact heq ▸ h1
  have hq := (harg.exp ((expOkB_iff _).mp hexp_ok)).mul ((hhalfA.mul hzwA).divPos (hhalfB.mul hzwB) hden_pos)
  have hrat := mass_ratio_eq_scaled hA_lt hB_lt ((CA.a + CA.b) / 2) ((CB.a + CB.b) / 2)
  dsimp only at hrat
  rw [← hrat] at hq
  exact ⟨((SN.leB_iff _ _).mp hlo).trans hq.1, hq.2.trans ((SN.leB_iff _ _).mp hhi)⟩

end Witsenhausen.Anchor.Discharge.CalLinksBandsMid
