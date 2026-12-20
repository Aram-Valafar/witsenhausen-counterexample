import Discharge.CalLinksCheck

/-! Structural `y`-grid midpoint quadrature (`evalUbin`), chunked per-`u`-bin
soundness (`ubinSoundOk`), uniform `u`-bin aggregation (`checkSideOk`), and
final `Cal.Link.Test` reduction (`link_test_of_sides`). -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalLinksDriver

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck

/-! ### Section 1: Midpoint Accumulator & Structural `y`-Grid Loop -/

/-- Midpoint rule accumulation for a single panel `[y0, y1]` of width `dy / S`.
Uses `(M2 / S) * (dy / S)^3 / 24 ≤ ((23 + nmulUp M2 dy3) / 24) / S`. -/
def midAdd (acc mid d2 : Iv) (dy : ℕ) : Iv :=
  let dyIv := Iv.pt (SN.pos dy)
  let dy3 := nmulUp dy (nmulUp dy dy)
  let err := (Nat.add 23 (nmulUp d2.maxAbs dy3)) / 24
  (acc.add (mid.mul dyIv)).add (Iv.symm err)

theorem midAdd_sound {acc mid d2 : Iv} {f : ℝ → ℝ} {prev y0 y1 : ℝ} {dy : ℕ}
    (hacc : acc.Has prev)
    (hmid : mid.Has (f ((y0 + y1) / 2)))
    (hd2 : D2Has d2 f y0 y1)
    (hy : y0 ≤ y1) (hdy : y1 - y0 = (dy : ℝ) / S) :
    (midAdd acc mid d2 dy).Has (prev + ∫ x in y0..y1, f x) := by
  have hS : (0 : ℝ) < S := by unfold S; norm_num
  have hcont : ContinuousOn f (Icc y0 y1) := fun x _ => (hd2.1 x).continuousAt.continuousWithinAt
  have hm := midpoint_rule_bound hy hcont (fun x _ => (hd2.1 x).hasDerivAt)
    (fun x _ => (hd2.2.1 x).hasDerivAt) (fun x hx => (hd2.2.2 x hx).abs_le_maxAbs)
  have hdy_nn : 0 ≤ (dy : ℝ) / S := by positivity
  have hdy2 : ((dy : ℝ) / S) ^ 2 ≤ (nmulUp dy dy : ℝ) / S := by rw [sq]; exact le_nmulUp dy dy
  have hdy3 : ((dy : ℝ) / S) ^ 3 ≤ (nmulUp dy (nmulUp dy dy) : ℝ) / S := by
    have h1 : ((dy : ℝ) / S) ^ 3 = ((dy : ℝ) / S) * ((dy : ℝ) / S) ^ 2 := by ring
    rw [h1]
    exact (mul_le_mul_of_nonneg_left hdy2 hdy_nn).trans (le_nmulUp dy (nmulUp dy dy))
  have hM2_nn : (0 : ℝ) ≤ (d2.maxAbs : ℝ) / S := by positivity
  have hprod : ((d2.maxAbs : ℝ) / S) * ((dy : ℝ) / S) ^ 3 ≤ (nmulUp d2.maxAbs (nmulUp dy (nmulUp dy dy)) : ℝ) / S :=
    (mul_le_mul_of_nonneg_left hdy3 hM2_nn).trans (le_nmulUp _ _)
  let err := (Nat.add 23 (nmulUp d2.maxAbs (nmulUp dy (nmulUp dy dy)))) / 24
  have herr : ((d2.maxAbs : ℝ) / S) * (y1 - y0) ^ 3 / 24 ≤ (err : ℝ) / S := by
    rw [hdy]
    have h1 : ((d2.maxAbs : ℝ) / S) * ((dy : ℝ) / S) ^ 3 / 24 ≤
        ((nmulUp d2.maxAbs (nmulUp dy (nmulUp dy dy)) : ℝ) / S) / 24 :=
      div_le_div_of_nonneg_right hprod (by norm_num)
    have hnat : nmulUp d2.maxAbs (nmulUp dy (nmulUp dy dy)) ≤ 24 * err := by
      change nmulUp d2.maxAbs (nmulUp dy (nmulUp dy dy)) ≤ 24 * ((23 + nmulUp d2.maxAbs (nmulUp dy (nmulUp dy dy))) / 24)
      omega
    have hR : (nmulUp d2.maxAbs (nmulUp dy (nmulUp dy dy)) : ℝ) ≤ 24 * (err : ℝ) := by exact_mod_cast hnat
    have h2 : ((nmulUp d2.maxAbs (nmulUp dy (nmulUp dy dy)) : ℝ) / S) / 24 ≤ (err : ℝ) / S := by
      rw [div_div, div_le_div_iff₀ (by positivity) hS]; nlinarith
    exact h1.trans h2
  have hdiff : |(∫ x in y0..y1, f x) - (y1 - y0) * f ((y0 + y1) / 2)| ≤ (err : ℝ) / S := hm.trans herr
  have herr_iv : (Iv.symm err).Has ((∫ x in y0..y1, f x) - (y1 - y0) * f ((y0 + y1) / 2)) := by
    have h1 := abs_le.mp hdiff
    exact ⟨by simp only [Iv.symm, SN.toReal_negOf]; linarith, by simp only [Iv.symm, SN.toReal_pos]; linarith⟩
  have hdy_iv : (Iv.pt (SN.pos dy)).Has (y1 - y0) := by
    rw [hdy, ← SN.toReal_pos]; exact Iv.Has.pt
  have hmain := hacc.add (hmid.mul hdy_iv)
  have htot := hmain.add herr_iv
  have heq : prev + f ((y0 + y1) / 2) * (y1 - y0) + ((∫ x in y0..y1, f x) - (y1 - y0) * f ((y0 + y1) / 2)) =
      prev + ∫ x in y0..y1, f x := by ring
  exact heq ▸ htot

theorem boxAdd_sound {acc boxI : Iv} {f : ℝ → ℝ} {prev y0 y1 : ℝ} {dy : ℕ}
    (hacc : acc.Has prev)
    (hbox : ∀ x ∈ Icc y0 y1, boxI.Has (f x))
    (hcont : ContinuousOn f (Icc y0 y1))
    (hy : y0 ≤ y1) (hdy : y1 - y0 = (dy : ℝ) / S) :
    (acc.add (boxI.mul (Iv.pt (SN.pos dy)))).Has (prev + ∫ x in y0..y1, f x) := by
  have hint : IntervalIntegrable f volume y0 y1 := hcont.intervalIntegrable_of_Icc hy
  have hlo : boxI.lo.toReal * (y1 - y0) ≤ ∫ x in y0..y1, f x := by
    have h1 := intervalIntegral.integral_mono_on hy intervalIntegrable_const hint (fun x hx => (hbox x hx).1)
    rw [intervalIntegral.integral_const, smul_eq_mul] at h1; linarith
  have hhi : ∫ x in y0..y1, f x ≤ boxI.hi.toReal * (y1 - y0) := by
    have h1 := intervalIntegral.integral_mono_on hy hint intervalIntegrable_const (fun x hx => (hbox x hx).2)
    rw [intervalIntegral.integral_const, smul_eq_mul] at h1; linarith
  have hdy_nn : 0 ≤ y1 - y0 := by linarith
  have hdy_iv : (Iv.pt (SN.pos dy)).Has (y1 - y0) := by rw [hdy, ← SN.toReal_pos]; exact Iv.Has.pt
  have hmul : (boxI.mul (Iv.pt (SN.pos dy))).Has (∫ x in y0..y1, f x) := by
    have h1 : boxI.Has boxI.lo.toReal := ⟨le_rfl, (hbox y0 ⟨le_rfl, hy⟩).1.trans (hbox y0 ⟨le_rfl, hy⟩).2⟩
    have h2 : boxI.Has boxI.hi.toReal := ⟨(hbox y0 ⟨le_rfl, hy⟩).1.trans (hbox y0 ⟨le_rfl, hy⟩).2, le_rfl⟩
    have hm1 := h1.mul hdy_iv
    have hm2 := h2.mul hdy_iv
    exact ⟨hm1.1.trans hlo, hhi.trans hm2.2⟩
  exact hacc.add hmul

/-- Flat accumulator for all 20 `y`-integrals + 2 Taylor remainder totals. -/
structure YAcc where
  ok : Bool
  neg_drB : Iv
  avg_GB : Iv
  avg_dGA : Iv
  avg_dGB : Iv
  CA0 : Iv
  CA1 : Iv
  CA2 : Iv
  CA3 : Iv
  CA4 : Iv
  CA5 : Iv
  CA6 : Iv
  CA7 : Iv
  CB0 : Iv
  CB1 : Iv
  CB2 : Iv
  CB3 : Iv
  CB4 : Iv
  CB5 : Iv
  CB6 : Iv
  CB7 : Iv
  remA : ℕ
  remB : ℕ
  deriving Repr, DecidableEq

def YAcc.zero : YAcc :=
  ⟨true, Iv.zero, Iv.zero, Iv.zero, Iv.zero,
   Iv.zero, Iv.zero, Iv.zero, Iv.zero, Iv.zero, Iv.zero, Iv.zero, Iv.zero,
   Iv.zero, Iv.zero, Iv.zero, Iv.zero, Iv.zero, Iv.zero, Iv.zero, Iv.zero, 0, 0⟩

def YAcc.CAFn (acc : YAcc) : Fin 8 → Iv
  | ⟨0, _⟩ => acc.CA0
  | ⟨1, _⟩ => acc.CA1
  | ⟨2, _⟩ => acc.CA2
  | ⟨3, _⟩ => acc.CA3
  | ⟨4, _⟩ => acc.CA4
  | ⟨5, _⟩ => acc.CA5
  | ⟨6, _⟩ => acc.CA6
  | ⟨7, _⟩ => acc.CA7

def YAcc.CBFn (acc : YAcc) : Fin 8 → Iv
  | ⟨0, _⟩ => acc.CB0
  | ⟨1, _⟩ => acc.CB1
  | ⟨2, _⟩ => acc.CB2
  | ⟨3, _⟩ => acc.CB3
  | ⟨4, _⟩ => acc.CB4
  | ⟨5, _⟩ => acc.CB5
  | ⟨6, _⟩ => acc.CB6
  | ⟨7, _⟩ => acc.CB7

/-- Structural last element of a nonempty list `x :: xs`. -/
def listLast (x : SN) : List SN → SN
  | [] => x
  | y :: ys => listLast y ys

/-- Structural tail-recursive `y`-grid midpoint quadrature loop. -/
def evalYPts (BA BB : BandData) (P : UBinParams) : YAcc → List SN → YAcc
  | acc, y0 :: y1 :: rest =>
    if !acc.ok then acc
    else if !y0.leB y1 then { acc with ok := false }
    else
      let dy := (y1.sub y0).mag
      let dyIv := Iv.pt (SN.pos dy)
      let ymIv := ((Iv.pt y0).add (Iv.pt y1)).divNat 2
      let yIv : Iv := ⟨y0, y1⟩
      let mv := fusedEvalVal BA BB P ymIv
      let bv := fusedEvalBox BA BB P yIv
      if !mv.ok || !bv.ok then { acc with ok := false }
      else
        let acc' : YAcc := {
          ok := true
          neg_drB := midAdd acc.neg_drB mv.neg_drB bv.neg_drB_d2 dy
          avg_GB  := midAdd acc.avg_GB  mv.avg_GB  bv.avg_GB_d2  dy
          avg_dGA := midAdd acc.avg_dGA mv.avg_dGA bv.avg_dGA_d2 dy
          avg_dGB := midAdd acc.avg_dGB mv.avg_dGB bv.avg_dGB_d2 dy
          CA0 := midAdd acc.CA0 mv.CA0 (bv.CA_d2 0) dy
          CA1 := midAdd acc.CA1 mv.CA1 (bv.CA_d2 1) dy
          CA2 := midAdd acc.CA2 mv.CA2 (bv.CA_d2 2) dy
          CA3 := midAdd acc.CA3 mv.CA3 (bv.CA_d2 3) dy
          CA4 := midAdd acc.CA4 mv.CA4 (bv.CA_d2 4) dy
          CA5 := acc.CA5.add (bv.CA_hi5.mul dyIv)
          CA6 := acc.CA6.add (bv.CA_hi6.mul dyIv)
          CA7 := acc.CA7.add (bv.CA_hi7.mul dyIv)
          CB0 := midAdd acc.CB0 mv.CB0 (bv.CB_d2 0) dy
          CB1 := midAdd acc.CB1 mv.CB1 (bv.CB_d2 1) dy
          CB2 := midAdd acc.CB2 mv.CB2 (bv.CB_d2 2) dy
          CB3 := midAdd acc.CB3 mv.CB3 (bv.CB_d2 3) dy
          CB4 := midAdd acc.CB4 mv.CB4 (bv.CB_d2 4) dy
          CB5 := acc.CB5.add (bv.CB_hi5.mul dyIv)
          CB6 := acc.CB6.add (bv.CB_hi6.mul dyIv)
          CB7 := acc.CB7.add (bv.CB_hi7.mul dyIv)
          remA := acc.remA + nmulUp bv.remA dy
          remB := acc.remB + nmulUp bv.remB dy
        }
        evalYPts BA BB P acc' (y1 :: rest)
  | acc, _ => acc

theorem evalYPts_ok_false_eq (BA BB : BandData) (P : UBinParams) (acc : YAcc) (pts : List SN)
    (h : acc.ok = false) : evalYPts BA BB P acc pts = acc := by
  cases pts with
  | nil => rfl
  | cons y0 rest =>
    cases rest with
    | nil => rfl
    | cons y1 rest' => simp [evalYPts, h]

/-- Chunking lemma: `evalYPts` over `pts1 ++ yMid :: pts2` splits cleanly at `yMid`! -/
theorem evalYPts_append (BA BB : BandData) (P : UBinParams) (acc : YAcc)
    (pts1 : List SN) (yMid : SN) (pts2 : List SN) :
    evalYPts BA BB P acc (pts1 ++ yMid :: pts2) =
    evalYPts BA BB P (evalYPts BA BB P acc (pts1 ++ [yMid])) (yMid :: pts2) := by
  induction pts1 generalizing acc with
  | nil => simp [evalYPts]
  | cons y0 rest ih =>
    cases rest with
    | nil =>
      simp only [List.nil_append, List.cons_append, evalYPts]
      split_ifs with h1 h2 h3
      · rw [evalYPts_ok_false_eq _ _ _ _ _ (Bool.eq_false_iff.mpr (by simpa using h1))]
      · rw [evalYPts_ok_false_eq _ _ _ _ _ rfl]
      · rw [evalYPts_ok_false_eq _ _ _ _ _ rfl]
      · rfl
    | cons y1 rest' =>
      simp only [List.cons_append, evalYPts]
      split_ifs with h1 h2 h3
      · rw [evalYPts_ok_false_eq _ _ _ _ _ (Bool.eq_false_iff.mpr (by simpa using h1))]
      · rw [evalYPts_ok_false_eq _ _ _ _ _ rfl]
      · rw [evalYPts_ok_false_eq _ _ _ _ _ rfl]
      · exact ih _

/-- Invariant for `evalYPts` over `[yStart, yCur]`. -/
def YAccHas (BA BB : BandData) (P : UBinParams) (a b : ℝ → ℝ) (M u : ℝ)
    (acc : YAcc) (yStart yCur : ℝ) : Prop :=
  let α := P.alpha.toReal
  let um := P.u_m.toReal
  yStart ≤ yCur ∧
  acc.neg_drB.Has (∫ yt in yStart..yCur, igNegDrB M a b u α um yt) ∧
  acc.avg_GB.Has  (∫ yt in yStart..yCur, igAvgGB  M a b u α um yt) ∧
  acc.avg_dGA.Has (∫ yt in yStart..yCur, igAvgDGA M a b u α um yt) ∧
  acc.avg_dGB.Has (∫ yt in yStart..yCur, igAvgDGB M a b u α um yt) ∧
  (∀ p : Fin 8, (acc.CAFn p).Has (∫ yt in yStart..yCur, igCA M a b BA.c0.toReal u α um p yt)) ∧
  (∀ p : Fin 8, (acc.CBFn p).Has (∫ yt in yStart..yCur, igCB M a b BB.c0.toReal u α um p yt)) ∧
  (∀ s ∈ Ioo (0 : ℝ) 1,
    let xA := a s - BA.c0.toReal
    |∫ yt in yStart..yCur,
      (let yA := yAFn α um u yt
       M * dhAFn M 0.2 a b u yA * den a yA / Z_fn a BA.c0.toReal yA *
         ((hAFn M 0.2 a b u yA + solo a yA - a s) * (yA - a s) - 1) * Real.exp ((yA - BA.c0.toReal) * xA) -
       ∑ p : Fin 8, igCA M a b BA.c0.toReal u α um p yt * xA ^ p.val)| ≤ (acc.remA : ℝ) / S) ∧
  (∀ s ∈ Ioo (0 : ℝ) 1,
    let xB := b s - BB.c0.toReal
    |∫ yt in yStart..yCur,
      (let yB := yBFn α um u yt
       dhBFn M 0.2 a b u yB * den b yB / Z_fn b BB.c0.toReal yB *
         ((hBFn M 0.2 a b u yB + solo b yB - b s) * (yB - b s) - 1) * Real.exp ((yB - BB.c0.toReal) * xB) -
       ∑ p : Fin 8, igCB M a b BB.c0.toReal u α um p yt * xB ^ p.val)| ≤ (acc.remB : ℝ) / S)

private lemma evalYPts_ok_false (BA BB : BandData) (P : UBinParams) (acc : YAcc) (pts : List SN)
    (h : acc.ok = false) : (evalYPts BA BB P acc pts).ok = false := by
  cases pts with
  | nil => simpa [evalYPts] using h
  | cons y0 rest =>
    cases rest with
    | nil => simpa [evalYPts] using h
    | cons y1 rest' => simp [evalYPts, h]

private lemma cont_igCA {BA BB : BandData} {a b : ℝ → ℝ} {M u α um : ℝ}
    (hBA : BA.Has a) (hBB : BB.Has b) (hM : 0 < M) (h1u : 0 < 1 + u) (p : Fin 8) :
    Continuous (igCA M a b BA.c0.toReal u α um p) := by
  obtain ⟨la, ra, ha⟩ := hBA.1; obtain ⟨lb, rb, hb⟩ := hBB.1
  have hdenA := den_cont ha; have hdenB := den_cont hb
  have hsolA := solo_cont ha; have hsolB := solo_cont hb
  have hvarB := varSolo_cont hb
  have hwBA : Continuous (wBA M 0.2 a b u) := by
    unfold wBA; exact Continuous.div (continuous_const.mul (hdenB.comp (continuous_id.add continuous_const)))
      ((continuous_const.mul hdenA).add (continuous_const.mul (hdenB.comp (continuous_id.add continuous_const))))
      fun z => (add_pos (mul_pos hM (den_pos ha z)) (mul_pos h1u (den_pos hb _))).ne'
  have hwAA : Continuous (wAA M 0.2 a b u) := by
    unfold wAA; exact Continuous.div (continuous_const.mul hdenA)
      ((continuous_const.mul hdenA).add (continuous_const.mul (hdenB.comp (continuous_id.add continuous_const))))
      fun z => (add_pos (mul_pos hM (den_pos ha z)) (mul_pos h1u (den_pos hb _))).ne'
  have hhA : Continuous (hAFn M 0.2 a b u) := by unfold hAFn; fun_prop
  have hdhA : Continuous (dhAFn M 0.2 a b u) := by unfold dhAFn; fun_prop
  have hZA : Continuous (Z_fn a BA.c0.toReal) := by
    have heq : Z_fn a BA.c0.toReal = fun y => den a y / phi (y - BA.c0.toReal) := funext fun y => by
      rw [den_eq_phi_mul_Z_fn BA.c0.toReal y, mul_div_cancel_left₀ _ (phi_pos _).ne']
    rw [heq]; exact hdenA.div (continuous_phi.comp (continuous_id.sub continuous_const)) fun y => (phi_pos _).ne'
  have hyA : Continuous (yAFn α um u) := by unfold yAFn; fun_prop
  have hbase : Continuous (fun yt => M * dhAFn M 0.2 a b u (yAFn α um u yt) * den a (yAFn α um u yt) / Z_fn a BA.c0.toReal (yAFn α um u yt)) :=
    ((continuous_const.mul (hdhA.comp hyA)).mul (hdenA.comp hyA)).div (hZA.comp hyA) fun yt => (Z_fn_pos ha BA.c0.toReal _).ne'
  have hyc : Continuous (fun yt => yAFn α um u yt - BA.c0.toReal) := hyA.sub continuous_const
  have hA0 : Continuous (fun yt => hAFn M 0.2 a b u (yAFn α um u yt) + solo a (yAFn α um u yt) - BA.c0.toReal) :=
    ((hhA.comp hyA).add (hsolA.comp hyA)).sub continuous_const
  have hb0 : Continuous (fun yt => (hAFn M 0.2 a b u (yAFn α um u yt) + solo a (yAFn α um u yt) - BA.c0.toReal) *
      (yAFn α um u yt - BA.c0.toReal) - 1) := (hA0.mul hyc).sub continuous_const
  have hb1 : Continuous (fun yt => -(hAFn M 0.2 a b u (yAFn α um u yt) + solo a (yAFn α um u yt) - BA.c0.toReal +
      (yAFn α um u yt - BA.c0.toReal))) := (hA0.add hyc).neg
  unfold igCA polyCoeff
  rcases p with ⟨p, hp⟩
  match p with
  | 0 => exact hbase.mul hb0
  | 1 => exact hbase.mul (hb1.add (hb0.mul hyc))
  | 2 => exact hbase.mul ((continuous_const.add (hb1.mul hyc)).add ((hb0.mul (hyc.pow 2)).div_const 2))
  | 3 => exact hbase.mul ((hyc.add ((hb1.mul (hyc.pow 2)).div_const 2)).add ((hb0.mul (hyc.pow 3)).div_const 6))
  | 4 => exact hbase.mul (((hyc.pow 2).div_const 2 |>.add ((hb1.mul (hyc.pow 3)).div_const 6)).add ((hb0.mul (hyc.pow 4)).div_const 24))
  | 5 => exact hbase.mul (((hyc.pow 3).div_const 6 |>.add ((hb1.mul (hyc.pow 4)).div_const 24)).add ((hb0.mul (hyc.pow 5)).div_const 120))
  | 6 => exact hbase.mul (((hyc.pow 4).div_const 24).add ((hb1.mul (hyc.pow 5)).div_const 120))
  | 7 => exact hbase.mul ((hyc.pow 5).div_const 120)
  | n + 8 => omega

private lemma cont_igCB {BA BB : BandData} {a b : ℝ → ℝ} {M u α um : ℝ}
    (hBA : BA.Has a) (hBB : BB.Has b) (hM : 0 < M) (h1u : 0 < 1 + u) (p : Fin 8) :
    Continuous (igCB M a b BB.c0.toReal u α um p) := by
  obtain ⟨la, ra, ha⟩ := hBA.1; obtain ⟨lb, rb, hb⟩ := hBB.1
  have hdenA := den_cont ha; have hdenB := den_cont hb
  have hsolA := solo_cont ha; have hsolB := solo_cont hb
  have hvarA := varSolo_cont ha
  have hwBA : Continuous (wBA M 0.2 a b u) := by
    unfold wBA; exact Continuous.div (continuous_const.mul (hdenB.comp (continuous_id.add continuous_const)))
      ((continuous_const.mul hdenA).add (continuous_const.mul (hdenB.comp (continuous_id.add continuous_const))))
      fun z => (add_pos (mul_pos hM (den_pos ha z)) (mul_pos h1u (den_pos hb _))).ne'
  have hwAA : Continuous (wAA M 0.2 a b u) := by
    unfold wAA; exact Continuous.div (continuous_const.mul hdenA)
      ((continuous_const.mul hdenA).add (continuous_const.mul (hdenB.comp (continuous_id.add continuous_const))))
      fun z => (add_pos (mul_pos hM (den_pos ha z)) (mul_pos h1u (den_pos hb _))).ne'
  have hwAB : Continuous (wAB M 0.2 a b u) := by
    have : wAB M 0.2 a b u = fun z => wAA M 0.2 a b u (z - 0.4 * u) := funext fun z => by unfold wAB wAA; ring_nf
    rw [this]; exact hwAA.comp (continuous_id.sub continuous_const)
  have hwBB : Continuous (wBB M 0.2 a b u) := by
    have : wBB M 0.2 a b u = fun z => wBA M 0.2 a b u (z - 0.4 * u) := funext fun z => by unfold wBB wBA; ring_nf
    rw [this]; exact hwBA.comp (continuous_id.sub continuous_const)
  have hhB : Continuous (hBFn M 0.2 a b u) := by unfold hBFn; fun_prop
  have hdhB : Continuous (dhBFn M 0.2 a b u) := by unfold dhBFn; fun_prop
  have hZB : Continuous (Z_fn b BB.c0.toReal) := by
    have heq : Z_fn b BB.c0.toReal = fun y => den b y / phi (y - BB.c0.toReal) := funext fun y => by
      rw [den_eq_phi_mul_Z_fn BB.c0.toReal y, mul_div_cancel_left₀ _ (phi_pos _).ne']
    rw [heq]; exact hdenB.div (continuous_phi.comp (continuous_id.sub continuous_const)) fun y => (phi_pos _).ne'
  have hyB : Continuous (yBFn α um u) := by unfold yBFn; fun_prop
  have hbase : Continuous (fun yt => dhBFn M 0.2 a b u (yBFn α um u yt) * den b (yBFn α um u yt) / Z_fn b BB.c0.toReal (yBFn α um u yt)) :=
    ((hdhB.comp hyB).mul (hdenB.comp hyB)).div (hZB.comp hyB) fun yt => (Z_fn_pos hb BB.c0.toReal _).ne'
  have hyc : Continuous (fun yt => yBFn α um u yt - BB.c0.toReal) := hyB.sub continuous_const
  have hB0 : Continuous (fun yt => hBFn M 0.2 a b u (yBFn α um u yt) + solo b (yBFn α um u yt) - BB.c0.toReal) :=
    ((hhB.comp hyB).add (hsolB.comp hyB)).sub continuous_const
  have hb0 : Continuous (fun yt => (hBFn M 0.2 a b u (yBFn α um u yt) + solo b (yBFn α um u yt) - BB.c0.toReal) *
      (yBFn α um u yt - BB.c0.toReal) - 1) := (hB0.mul hyc).sub continuous_const
  have hb1 : Continuous (fun yt => -(hBFn M 0.2 a b u (yBFn α um u yt) + solo b (yBFn α um u yt) - BB.c0.toReal +
      (yBFn α um u yt - BB.c0.toReal))) := (hB0.add hyc).neg
  unfold igCB polyCoeff
  rcases p with ⟨p, hp⟩
  match p with
  | 0 => exact hbase.mul hb0
  | 1 => exact hbase.mul (hb1.add (hb0.mul hyc))
  | 2 => exact hbase.mul ((continuous_const.add (hb1.mul hyc)).add ((hb0.mul (hyc.pow 2)).div_const 2))
  | 3 => exact hbase.mul ((hyc.add ((hb1.mul (hyc.pow 2)).div_const 2)).add ((hb0.mul (hyc.pow 3)).div_const 6))
  | 4 => exact hbase.mul (((hyc.pow 2).div_const 2 |>.add ((hb1.mul (hyc.pow 3)).div_const 6)).add ((hb0.mul (hyc.pow 4)).div_const 24))
  | 5 => exact hbase.mul (((hyc.pow 3).div_const 6 |>.add ((hb1.mul (hyc.pow 4)).div_const 24)).add ((hb0.mul (hyc.pow 5)).div_const 120))
  | 6 => exact hbase.mul (((hyc.pow 4).div_const 24).add ((hb1.mul (hyc.pow 5)).div_const 120))
  | 7 => exact hbase.mul ((hyc.pow 5).div_const 120)
  | n + 8 => omega

private lemma cont_igFullA {BA BB : BandData} {a b : ℝ → ℝ} {M u α um s : ℝ}
    (hBA : BA.Has a) (hBB : BB.Has b) (hM : 0 < M) (h1u : 0 < 1 + u) :
    Continuous (fun yt =>
      let yA := yAFn α um u yt
      let xA := a s - BA.c0.toReal
      M * dhAFn M 0.2 a b u yA * den a yA / Z_fn a BA.c0.toReal yA *
        ((hAFn M 0.2 a b u yA + solo a yA - a s) * (yA - a s) - 1) * Real.exp ((yA - BA.c0.toReal) * xA)) := by
  obtain ⟨la, ra, ha⟩ := hBA.1; obtain ⟨lb, rb, hb⟩ := hBB.1
  have hdenA := den_cont ha; have hdenB := den_cont hb
  have hsolA := solo_cont ha; have hsolB := solo_cont hb; have hvarB := varSolo_cont hb
  have hwBA : Continuous (wBA M 0.2 a b u) := by
    unfold wBA; exact Continuous.div (continuous_const.mul (hdenB.comp (continuous_id.add continuous_const)))
      ((continuous_const.mul hdenA).add (continuous_const.mul (hdenB.comp (continuous_id.add continuous_const))))
      fun z => (add_pos (mul_pos hM (den_pos ha z)) (mul_pos h1u (den_pos hb _))).ne'
  have hwAA : Continuous (wAA M 0.2 a b u) := by
    unfold wAA; exact Continuous.div (continuous_const.mul hdenA)
      ((continuous_const.mul hdenA).add (continuous_const.mul (hdenB.comp (continuous_id.add continuous_const))))
      fun z => (add_pos (mul_pos hM (den_pos ha z)) (mul_pos h1u (den_pos hb _))).ne'
  have hhA : Continuous (hAFn M 0.2 a b u) := by unfold hAFn; fun_prop
  have hdhA : Continuous (dhAFn M 0.2 a b u) := by unfold dhAFn; fun_prop
  have hZA : Continuous (Z_fn a BA.c0.toReal) := by
    have heq : Z_fn a BA.c0.toReal = fun y => den a y / phi (y - BA.c0.toReal) := funext fun y => by
      rw [den_eq_phi_mul_Z_fn BA.c0.toReal y, mul_div_cancel_left₀ _ (phi_pos _).ne']
    rw [heq]; exact hdenA.div (continuous_phi.comp (continuous_id.sub continuous_const)) fun y => (phi_pos _).ne'
  have hyA : Continuous (yAFn α um u) := by unfold yAFn; fun_prop
  have hbase : Continuous (fun yt => M * dhAFn M 0.2 a b u (yAFn α um u yt) * den a (yAFn α um u yt) / Z_fn a BA.c0.toReal (yAFn α um u yt)) :=
    ((continuous_const.mul (hdhA.comp hyA)).mul (hdenA.comp hyA)).div (hZA.comp hyA) fun yt => (Z_fn_pos ha BA.c0.toReal _).ne'
  have hbr : Continuous (fun yt => (hAFn M 0.2 a b u (yAFn α um u yt) + solo a (yAFn α um u yt) - a s) * (yAFn α um u yt - a s) - 1) :=
    ((((hhA.comp hyA).add (hsolA.comp hyA)).sub continuous_const).mul (hyA.sub continuous_const)).sub continuous_const
  have hexp : Continuous (fun yt => Real.exp ((yAFn α um u yt - BA.c0.toReal) * (a s - BA.c0.toReal))) :=
    Real.continuous_exp.comp ((hyA.sub continuous_const).mul continuous_const)
  exact (hbase.mul hbr).mul hexp

private lemma cont_igFullB {BA BB : BandData} {a b : ℝ → ℝ} {M u α um s : ℝ}
    (hBA : BA.Has a) (hBB : BB.Has b) (hM : 0 < M) (h1u : 0 < 1 + u) :
    Continuous (fun yt =>
      let yB := yBFn α um u yt
      let xB := b s - BB.c0.toReal
      dhBFn M 0.2 a b u yB * den b yB / Z_fn b BB.c0.toReal yB *
        ((hBFn M 0.2 a b u yB + solo b yB - b s) * (yB - b s) - 1) * Real.exp ((yB - BB.c0.toReal) * xB)) := by
  obtain ⟨la, ra, ha⟩ := hBA.1; obtain ⟨lb, rb, hb⟩ := hBB.1
  have hdenA := den_cont ha; have hdenB := den_cont hb
  have hsolA := solo_cont ha; have hsolB := solo_cont hb; have hvarA := varSolo_cont ha
  have hwBA : Continuous (wBA M 0.2 a b u) := by
    unfold wBA; exact Continuous.div (continuous_const.mul (hdenB.comp (continuous_id.add continuous_const)))
      ((continuous_const.mul hdenA).add (continuous_const.mul (hdenB.comp (continuous_id.add continuous_const))))
      fun z => (add_pos (mul_pos hM (den_pos ha z)) (mul_pos h1u (den_pos hb _))).ne'
  have hwAA : Continuous (wAA M 0.2 a b u) := by
    unfold wAA; exact Continuous.div (continuous_const.mul hdenA)
      ((continuous_const.mul hdenA).add (continuous_const.mul (hdenB.comp (continuous_id.add continuous_const))))
      fun z => (add_pos (mul_pos hM (den_pos ha z)) (mul_pos h1u (den_pos hb _))).ne'
  have hwAB : Continuous (wAB M 0.2 a b u) := by
    have : wAB M 0.2 a b u = fun z => wAA M 0.2 a b u (z - 0.4 * u) := funext fun z => by unfold wAB wAA; ring_nf
    rw [this]; exact hwAA.comp (continuous_id.sub continuous_const)
  have hwBB : Continuous (wBB M 0.2 a b u) := by
    have : wBB M 0.2 a b u = fun z => wBA M 0.2 a b u (z - 0.4 * u) := funext fun z => by unfold wBB wBA; ring_nf
    rw [this]; exact hwBA.comp (continuous_id.sub continuous_const)
  have hhB : Continuous (hBFn M 0.2 a b u) := by unfold hBFn; fun_prop
  have hdhB : Continuous (dhBFn M 0.2 a b u) := by unfold dhBFn; fun_prop
  have hZB : Continuous (Z_fn b BB.c0.toReal) := by
    have heq : Z_fn b BB.c0.toReal = fun y => den b y / phi (y - BB.c0.toReal) := funext fun y => by
      rw [den_eq_phi_mul_Z_fn BB.c0.toReal y, mul_div_cancel_left₀ _ (phi_pos _).ne']
    rw [heq]; exact hdenB.div (continuous_phi.comp (continuous_id.sub continuous_const)) fun y => (phi_pos _).ne'
  have hyB : Continuous (yBFn α um u) := by unfold yBFn; fun_prop
  have hbase : Continuous (fun yt => dhBFn M 0.2 a b u (yBFn α um u yt) * den b (yBFn α um u yt) / Z_fn b BB.c0.toReal (yBFn α um u yt)) :=
    ((hdhB.comp hyB).mul (hdenB.comp hyB)).div (hZB.comp hyB) fun yt => (Z_fn_pos hb BB.c0.toReal _).ne'
  have hbr : Continuous (fun yt => (hBFn M 0.2 a b u (yBFn α um u yt) + solo b (yBFn α um u yt) - b s) * (yBFn α um u yt - b s) - 1) :=
    ((((hhB.comp hyB).add (hsolB.comp hyB)).sub continuous_const).mul (hyB.sub continuous_const)).sub continuous_const
  have hexp : Continuous (fun yt => Real.exp ((yBFn α um u yt - BB.c0.toReal) * (b s - BB.c0.toReal))) :=
    Real.continuous_exp.comp ((hyB.sub continuous_const).mul continuous_const)
  exact (hbase.mul hbr).mul hexp

set_option maxHeartbeats 600000 in
/-- Structural induction soundness of `evalYPts` over any sorted grid `y0 :: rest`. -/
theorem evalYPts_sound {BA BB : BandData} {P : UBinParams} {a b : ℝ → ℝ} {M u yStart : ℝ}
    (hBA : BA.Has a) (hBB : BB.Has b) (hP : UBinHas P M u) :
    ∀ (pts : List SN) (y0 : SN) (acc : YAcc),
      YAccHas BA BB P a b M u acc yStart y0.toReal →
      (evalYPts BA BB P acc (y0 :: pts)).ok = true →
      YAccHas BA BB P a b M u (evalYPts BA BB P acc (y0 :: pts)) yStart (listLast y0 pts).toReal := by
  intro pts
  induction pts with
  | nil =>
    intro y0 acc hacc _
    simpa [evalYPts, listLast] using hacc
  | cons y1 rest ih =>
    intro y0 acc hacc hok
    have hacc_ok : acc.ok = true := by
      cases hc : acc.ok
      · rw [evalYPts_ok_false BA BB P acc (y0 :: y1 :: rest) hc] at hok; exact absurd hok (by decide)
      · rfl
    unfold evalYPts at hok ⊢
    simp only [hacc_ok, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    have hleB : y0.leB y1 = true := by
      cases hc : y0.leB y1
      · simp only [hc, Bool.not_false, ↓reduceIte] at hok; exact absurd hok (by decide)
      · rfl
    simp only [hleB, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    have hy01 : y0.toReal ≤ y1.toReal := (SN.leB_iff y0 y1).mp hleB
    have hdy : y1.toReal - y0.toReal = ((y1.sub y0).mag : ℝ) / S := by
      have hsub : (y1.sub y0).toReal = y1.toReal - y0.toReal := SN.toReal_sub y1 y0
      have hnn : 0 ≤ (y1.sub y0).toReal := by linarith only [hsub, hy01]
      rw [← hsub]
      unfold SN.toReal at hnn ⊢
      split_ifs at hnn ⊢
      · have hmag : ((y1.sub y0).mag : ℝ) / S = 0 := by
          have hp : (0 : ℝ) ≤ ((y1.sub y0).mag : ℝ) / S := by positivity
          linarith only [hnn, hp]
        linarith only [hmag]
      · rfl
    set dy := (y1.sub y0).mag
    set dyIv := Iv.pt (SN.pos dy)
    set ymIv := ((Iv.pt y0).add (Iv.pt y1)).divNat 2
    set yIv : Iv := ⟨y0, y1⟩
    set mv := fusedEvalVal BA BB P ymIv
    set bv := fusedEvalBox BA BB P yIv
    have hmv_ok : mv.ok = true := by
      cases hc : mv.ok
      · simp only [hc, Bool.not_false, Bool.true_or, ↓reduceIte] at hok; exact absurd hok (by decide)
      · rfl
    have hbv_ok : bv.ok = true := by
      cases hc : bv.ok
      · simp only [hmv_ok, hc, Bool.not_true, Bool.not_false, Bool.false_or, ↓reduceIte] at hok
        exact absurd hok (by decide)
      · rfl
    simp only [hmv_ok, hbv_ok, Bool.not_true, Bool.or_self, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    have hym : ymIv.Has ((y0.toReal + y1.toReal) / 2) := by
      simpa using (Iv.Has.pt (a := y0)).add (Iv.Has.pt (a := y1)) |>.divNat (by norm_num : 0 < 2)
    have hmv := fusedEvalVal_sound hBA hBB hP hym hmv_ok
    have hbv := fusedEvalBox_sound hBA hBB hP (ytI := yIv) (y0 := y0.toReal) (y1 := y1.toReal) (fun _ hy => hy) hbv_ok
    have ⟨hM, hMpos, _, _, _, h1upos, _⟩ := hP
    obtain ⟨hyStart0, h_nd, h_GB, h_dGA, h_dGB, h_CA, h_CB, h_remA, h_remB⟩ := hacc
    let midStep : ∀ {accI midI d2I : Iv} {f : ℝ → ℝ},
        accI.Has (∫ yt in yStart..y0.toReal, f yt) →
        midI.Has (f ((y0.toReal + y1.toReal) / 2)) →
        D2Has d2I f y0.toReal y1.toReal →
        (midAdd accI midI d2I dy).Has (∫ yt in yStart..y1.toReal, f yt) := fun {accI midI d2I f} ha hm hd => by
      have hc : Continuous f := continuous_iff_continuousAt.mpr fun x => (hd.1 x).continuousAt
      have hadd := intervalIntegral.integral_add_adjacent_intervals
        (hc.intervalIntegrable (μ := volume) yStart y0.toReal)
        (hc.intervalIntegrable (μ := volume) y0.toReal y1.toReal)
      rw [← hadd]; exact midAdd_sound ha hm hd hy01 hdy
    let boxStep : ∀ {accI boxI : Iv} {f : ℝ → ℝ},
        accI.Has (∫ yt in yStart..y0.toReal, f yt) →
        (∀ yt ∈ Icc y0.toReal y1.toReal, boxI.Has (f yt)) →
        Continuous f →
        (accI.add (boxI.mul dyIv)).Has (∫ yt in yStart..y1.toReal, f yt) := fun {accI boxI f} ha hb hc => by
      have hadd := intervalIntegral.integral_add_adjacent_intervals
        (hc.intervalIntegrable (μ := volume) yStart y0.toReal)
        (hc.intervalIntegrable (μ := volume) y0.toReal y1.toReal)
      rw [← hadd]; exact boxAdd_sound ha hb hc.continuousOn hy01 hdy
    refine ih y1 _ ?_ hok
    refine ⟨hyStart0.trans hy01,
      midStep h_nd hmv.1 hbv.1,
      midStep h_GB hmv.2.1 hbv.2.1,
      midStep h_dGA hmv.2.2.1 hbv.2.2.1,
      midStep h_dGB hmv.2.2.2.1 hbv.2.2.2.1,
      ?_, ?_, ?_, ?_⟩
    · intro p; rcases p with ⟨p, hp⟩
      match p with
      | 0 => exact midStep (h_CA 0) hmv.2.2.2.2.1 (hbv.2.2.2.2.1 0)
      | 1 => exact midStep (h_CA 1) hmv.2.2.2.2.2.1 (hbv.2.2.2.2.1 1)
      | 2 => exact midStep (h_CA 2) hmv.2.2.2.2.2.2.1 (hbv.2.2.2.2.1 2)
      | 3 => exact midStep (h_CA 3) hmv.2.2.2.2.2.2.2.1 (hbv.2.2.2.2.1 3)
      | 4 => exact midStep (h_CA 4) hmv.2.2.2.2.2.2.2.2.1 (hbv.2.2.2.2.1 4)
      | 5 => exact boxStep (h_CA 5) hbv.2.2.2.2.2.1 (cont_igCA hBA hBB hMpos h1upos 5)
      | 6 => exact boxStep (h_CA 6) hbv.2.2.2.2.2.2.1 (cont_igCA hBA hBB hMpos h1upos 6)
      | 7 => exact boxStep (h_CA 7) hbv.2.2.2.2.2.2.2.1 (cont_igCA hBA hBB hMpos h1upos 7)
      | n + 8 => omega
    · intro p; rcases p with ⟨p, hp⟩
      match p with
      | 0 => exact midStep (h_CB 0) hmv.2.2.2.2.2.2.2.2.2.1 (hbv.2.2.2.2.2.2.2.2.2.1 0)
      | 1 => exact midStep (h_CB 1) hmv.2.2.2.2.2.2.2.2.2.2.1 (hbv.2.2.2.2.2.2.2.2.2.1 1)
      | 2 => exact midStep (h_CB 2) hmv.2.2.2.2.2.2.2.2.2.2.2.1 (hbv.2.2.2.2.2.2.2.2.2.1 2)
      | 3 => exact midStep (h_CB 3) hmv.2.2.2.2.2.2.2.2.2.2.2.2.1 (hbv.2.2.2.2.2.2.2.2.2.1 3)
      | 4 => exact midStep (h_CB 4) hmv.2.2.2.2.2.2.2.2.2.2.2.2.2 (hbv.2.2.2.2.2.2.2.2.2.1 4)
      | 5 => exact boxStep (h_CB 5) hbv.2.2.2.2.2.2.2.2.2.2.1 (cont_igCB hBA hBB hMpos h1upos 5)
      | 6 => exact boxStep (h_CB 6) hbv.2.2.2.2.2.2.2.2.2.2.2.1 (cont_igCB hBA hBB hMpos h1upos 6)
      | 7 => exact boxStep (h_CB 7) hbv.2.2.2.2.2.2.2.2.2.2.2.2.1 (cont_igCB hBA hBB hMpos h1upos 7)
      | n + 8 => omega
    · intro s hs
      have hcont_diff : Continuous (fun yt =>
          (let yA := yAFn P.alpha.toReal P.u_m.toReal u yt
           M * dhAFn M 0.2 a b u yA * den a yA / Z_fn a BA.c0.toReal yA *
             ((hAFn M 0.2 a b u yA + solo a yA - a s) * (yA - a s) - 1) *
             Real.exp ((yA - BA.c0.toReal) * (a s - BA.c0.toReal))) -
          ∑ p : Fin 8, igCA M a b BA.c0.toReal u P.alpha.toReal P.u_m.toReal p yt * (a s - BA.c0.toReal) ^ p.val) :=
        (cont_igFullA hBA hBB hMpos h1upos).sub
          (continuous_finset_sum _ fun p _ => (cont_igCA hBA hBB hMpos h1upos p).mul continuous_const)
      have hadd := intervalIntegral.integral_add_adjacent_intervals
        (hcont_diff.intervalIntegrable (μ := volume) yStart y0.toReal)
        (hcont_diff.intervalIntegrable (μ := volume) y0.toReal y1.toReal)
      dsimp only; rw [← hadd]
      have hseg : |∫ yt in y0.toReal..y1.toReal,
          ((let yA := yAFn P.alpha.toReal P.u_m.toReal u yt
            M * dhAFn M 0.2 a b u yA * den a yA / Z_fn a BA.c0.toReal yA *
              ((hAFn M 0.2 a b u yA + solo a yA - a s) * (yA - a s) - 1) *
              Real.exp ((yA - BA.c0.toReal) * (a s - BA.c0.toReal))) -
           ∑ p : Fin 8, igCA M a b BA.c0.toReal u P.alpha.toReal P.u_m.toReal p yt * (a s - BA.c0.toReal) ^ p.val)| ≤
          ((nmulUp bv.remA dy : ℕ) : ℝ) / S := by
        calc _ ≤ ∫ yt in y0.toReal..y1.toReal,
              |(let yA := yAFn P.alpha.toReal P.u_m.toReal u yt
                M * dhAFn M 0.2 a b u yA * den a yA / Z_fn a BA.c0.toReal yA *
                  ((hAFn M 0.2 a b u yA + solo a yA - a s) * (yA - a s) - 1) *
                  Real.exp ((yA - BA.c0.toReal) * (a s - BA.c0.toReal))) -
               ∑ p : Fin 8, igCA M a b BA.c0.toReal u P.alpha.toReal P.u_m.toReal p yt * (a s - BA.c0.toReal) ^ p.val| :=
              intervalIntegral.abs_integral_le_integral_abs hy01
          _ ≤ ∫ _ in y0.toReal..y1.toReal, ((bv.remA : ℝ) / S) :=
              intervalIntegral.integral_mono_on hy01 (hcont_diff.abs.intervalIntegrable y0.toReal y1.toReal)
                intervalIntegrable_const (fun yt hyt => hbv.2.2.2.2.2.2.2.2.1 yt hyt s hs)
          _ = ((bv.remA : ℝ) / S) * ((dy : ℝ) / S) := by
              rw [intervalIntegral.integral_const, smul_eq_mul, hdy, mul_comm]
          _ ≤ ((nmulUp bv.remA dy : ℕ) : ℝ) / S := le_nmulUp bv.remA dy
      have hcast : ((acc.remA + nmulUp bv.remA dy : ℕ) : ℝ) / S = (acc.remA : ℝ) / S + (nmulUp bv.remA dy : ℝ) / S := by
        push_cast; ring
      dsimp only; rw [hcast]
      exact (abs_add_le _ _).trans (add_le_add (h_remA s hs) hseg)
    · intro s hs
      have hcont_diff : Continuous (fun yt =>
          (let yB := yBFn P.alpha.toReal P.u_m.toReal u yt
           dhBFn M 0.2 a b u yB * den b yB / Z_fn b BB.c0.toReal yB *
             ((hBFn M 0.2 a b u yB + solo b yB - b s) * (yB - b s) - 1) *
             Real.exp ((yB - BB.c0.toReal) * (b s - BB.c0.toReal))) -
          ∑ p : Fin 8, igCB M a b BB.c0.toReal u P.alpha.toReal P.u_m.toReal p yt * (b s - BB.c0.toReal) ^ p.val) :=
        (cont_igFullB hBA hBB hMpos h1upos).sub
          (continuous_finset_sum _ fun p _ => (cont_igCB hBA hBB hMpos h1upos p).mul continuous_const)
      have hadd := intervalIntegral.integral_add_adjacent_intervals
        (hcont_diff.intervalIntegrable (μ := volume) yStart y0.toReal)
        (hcont_diff.intervalIntegrable (μ := volume) y0.toReal y1.toReal)
      dsimp only; rw [← hadd]
      have hseg : |∫ yt in y0.toReal..y1.toReal,
          ((let yB := yBFn P.alpha.toReal P.u_m.toReal u yt
            dhBFn M 0.2 a b u yB * den b yB / Z_fn b BB.c0.toReal yB *
              ((hBFn M 0.2 a b u yB + solo b yB - b s) * (yB - b s) - 1) *
              Real.exp ((yB - BB.c0.toReal) * (b s - BB.c0.toReal))) -
           ∑ p : Fin 8, igCB M a b BB.c0.toReal u P.alpha.toReal P.u_m.toReal p yt * (b s - BB.c0.toReal) ^ p.val)| ≤
          ((nmulUp bv.remB dy : ℕ) : ℝ) / S := by
        calc _ ≤ ∫ yt in y0.toReal..y1.toReal,
              |(let yB := yBFn P.alpha.toReal P.u_m.toReal u yt
                dhBFn M 0.2 a b u yB * den b yB / Z_fn b BB.c0.toReal yB *
                  ((hBFn M 0.2 a b u yB + solo b yB - b s) * (yB - b s) - 1) *
                  Real.exp ((yB - BB.c0.toReal) * (b s - BB.c0.toReal))) -
               ∑ p : Fin 8, igCB M a b BB.c0.toReal u P.alpha.toReal P.u_m.toReal p yt * (b s - BB.c0.toReal) ^ p.val| :=
              intervalIntegral.abs_integral_le_integral_abs hy01
          _ ≤ ∫ _ in y0.toReal..y1.toReal, ((bv.remB : ℝ) / S) :=
              intervalIntegral.integral_mono_on hy01 (hcont_diff.abs.intervalIntegrable y0.toReal y1.toReal)
                intervalIntegrable_const (fun yt hyt => hbv.2.2.2.2.2.2.2.2.2.2.2.2.2 yt hyt s hs)
          _ = ((bv.remB : ℝ) / S) * ((dy : ℝ) / S) := by
              rw [intervalIntegral.integral_const, smul_eq_mul, hdy, mul_comm]
          _ ≤ ((nmulUp bv.remB dy : ℕ) : ℝ) / S := le_nmulUp bv.remB dy
      have hcast : ((acc.remB + nmulUp bv.remB dy : ℕ) : ℝ) / S = (acc.remB : ℝ) / S + (nmulUp bv.remB dy : ℝ) / S := by
        push_cast; ring
      dsimp only; rw [hcast]
      exact (abs_add_le _ _).trans (add_le_add (h_remB s hs) hseg)

lemma YAccHas.zero (BA BB : BandData) (P : UBinParams) (a b : ℝ → ℝ) (M u yStart : ℝ) :
    YAccHas BA BB P a b M u YAcc.zero yStart yStart := by
  refine ⟨le_rfl, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simpa [YAcc.zero] using Iv.Has.zero
  · simpa [YAcc.zero] using Iv.Has.zero
  · simpa [YAcc.zero] using Iv.Has.zero
  · simpa [YAcc.zero] using Iv.Has.zero
  · intro p; rcases p with ⟨p, hp⟩
    match p with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 => simpa [YAcc.CAFn, YAcc.zero] using Iv.Has.zero
    | n + 8 => omega
  · intro p; rcases p with ⟨p, hp⟩
    match p with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 => simpa [YAcc.CBFn, YAcc.zero] using Iv.Has.zero
    | n + 8 => omega
  · intro s _; simp [YAcc.zero]
  · intro s _; simp [YAcc.zero]

/-! ### Section 2: Chunked Per-`u`-Bin Certificate (`ubinSoundOk`) -/

/-- Pre-verified summary for a single `u`-bin (6 scalar bounds). -/
structure UBinRes where
  D_hi : SN
  H_hi : SN
  aA : Iv
  aB : Iv
  vA : SN
  vB : SN
  deriving Repr, DecidableEq

instance : Inhabited UBinRes := ⟨⟨SN.zero, SN.zero, Iv.zero, Iv.zero, SN.zero, SN.zero⟩⟩

/-- Semantic meaning of a `UBinRes` holding at `(M, a, b, u)`. -/
def UBinRes.Holds (M : ℝ) (a b : ℝ → ℝ) (u : ℝ) (res : UBinRes) : Prop :=
  0 < M ∧ 0 < 1 + u ∧
  -drBFn M 0.2 a b u ≤ res.D_hi.toReal ∧
  0.4 * (M * avg (dGA M 0.2 a b u) - avg (GB M 0.2 a b u) - (1 + u) * avg (dGB M 0.2 a b u)) ≤ res.H_hi.toReal ∧
  res.aA.Has (M * avg (dGA M 0.2 a b u)) ∧
  res.aB.Has (avg (dGB M 0.2 a b u)) ∧
  Cal.variance (fun s => M * dGA M 0.2 a b u s) ≤ res.vA.toReal ∧
  Cal.variance (dGB M 0.2 a b u) ≤ res.vB.toReal

/-- Final check of `ubinSoundOk` given a pre-verified literal accumulator `acc : YAcc`
(avoids recomputing `evalYPts` inside `varCovV`/`expConvCoeffs` in the Lean kernel!). -/
def ubinFinalOk (BA BB : BandData) (M_iv : Iv) (u_m alpha : SN) (half_step : ℕ)
    (y0 yEnd : SN) (acc : YAcc) (sA sB : ℕ) (res : UBinRes) : Bool :=
  let (okP, P) := mkUBinParams M_iv u_m half_step alpha
  let yA_lo := ((Iv.pt y0).add ((Iv.pt P.alpha).mul P.du_iv)).hi
  let yA_hi := ((Iv.pt yEnd).add ((Iv.pt P.alpha).mul P.du_iv)).lo
  let yB_lo := (((Iv.pt y0).add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)).hi
  let yB_hi := (((Iv.pt yEnd).add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)).lo
  let tb := tailBoundsU BA BB P yA_lo yA_hi yB_lo yB_hi
  let neg_drB := acc.neg_drB.add (Iv.symm tb.t_nd)
  let avg_GB  := acc.avg_GB.add  (Iv.symm tb.t_GB)
  let avg_dGA := acc.avg_dGA.add (Iv.symm tb.t_dGA)
  let avg_dGB := acc.avg_dGB.add (Iv.symm tb.t_dGB)
  let H_iv := twoC.mul ((avg_dGA.sub avg_GB).sub (P.one_p_u.mul avg_dGB))
  let DA := expConvCoeffs acc.CAFn
  let totRemA := Nat.add (Nat.add acc.remA (expConvRem acc.CAFn BA.R)) tb.t_varA
  let (okVA, vA_sn) := varCovUpper DA totRemA BA sA
  let DB := expConvCoeffs acc.CBFn
  let totRemB := Nat.add (Nat.add acc.remB (expConvRem acc.CBFn BB.R)) tb.t_varB
  let (okVB, vB_sn) := varCovUpper DB totRemB BB sB
  okP && acc.ok && tb.ok && Nat.ble BA.R S && Nat.ble BB.R S && okVA && okVB &&
  SN.leB neg_drB.hi res.D_hi &&
  SN.leB H_iv.hi res.H_hi &&
  SN.leB res.aA.lo avg_dGA.lo && SN.leB avg_dGA.hi res.aA.hi &&
  SN.leB res.aB.lo avg_dGB.lo && SN.leB avg_dGB.hi res.aB.hi &&
  SN.leB vA_sn res.vA && SN.leB vB_sn res.vB

def ubinSoundOk (BA BB : BandData) (M_iv : Iv) (u_m alpha : SN) (half_step : ℕ)
    (pts : List SN) (sA sB : ℕ) (res : UBinRes) : Bool :=
  let (okP, P) := mkUBinParams M_iv u_m half_step alpha
  match pts with
  | [] => false
  | y0 :: rest =>
    let yEnd := listLast y0 rest
    let acc := evalYPts BA BB P YAcc.zero (y0 :: rest)
    let yA_lo := ((Iv.pt y0).add ((Iv.pt P.alpha).mul P.du_iv)).hi
    let yA_hi := ((Iv.pt yEnd).add ((Iv.pt P.alpha).mul P.du_iv)).lo
    let yB_lo := (((Iv.pt y0).add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)).hi
    let yB_hi := (((Iv.pt yEnd).add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)).lo
    let tb := tailBoundsU BA BB P yA_lo yA_hi yB_lo yB_hi
    let neg_drB := acc.neg_drB.add (Iv.symm tb.t_nd)
    let avg_GB  := acc.avg_GB.add  (Iv.symm tb.t_GB)
    let avg_dGA := acc.avg_dGA.add (Iv.symm tb.t_dGA)
    let avg_dGB := acc.avg_dGB.add (Iv.symm tb.t_dGB)
    let H_iv := twoC.mul ((avg_dGA.sub avg_GB).sub (P.one_p_u.mul avg_dGB))
    let DA := expConvCoeffs acc.CAFn
    let totRemA := Nat.add (Nat.add acc.remA (expConvRem acc.CAFn BA.R)) tb.t_varA
    let (okVA, vA_sn) := varCovUpper DA totRemA BA sA
    let DB := expConvCoeffs acc.CBFn
    let totRemB := Nat.add (Nat.add acc.remB (expConvRem acc.CBFn BB.R)) tb.t_varB
    let (okVB, vB_sn) := varCovUpper DB totRemB BB sB
    okP && acc.ok && tb.ok && Nat.ble BA.R S && Nat.ble BB.R S && okVA && okVB &&
    SN.leB neg_drB.hi res.D_hi &&
    SN.leB H_iv.hi res.H_hi &&
    SN.leB res.aA.lo avg_dGA.lo && SN.leB avg_dGA.hi res.aA.hi &&
    SN.leB res.aB.lo avg_dGB.lo && SN.leB avg_dGB.hi res.aB.hi &&
    SN.leB vA_sn res.vA && SN.leB vB_sn res.vB

private lemma tail_sub_iv {f : ℝ → ℝ} {I : Iv} {t : ℕ} {a b aCut bCut : ℝ}
    (hf : Integrable f volume) (hab : a ≤ b) (ha : a ≤ aCut) (hb : bCut ≤ b)
    (hI : I.Has (∫ z in a..b, f z))
    (htail : (∫ z in Iic aCut, |f z|) + (∫ z in Ioi bCut, |f z|) ≤ (t : ℝ) / S) :
    (I.add (Iv.symm t)).Has (∫ z, f z) := by
  have hdiff : |(∫ z, f z) - ∫ z in a..b, f z| ≤ (t : ℝ) / S :=
    (abs_integral_sub_intervalIntegral_le hf hab ha hb).trans htail
  have hsym : (Iv.symm t).Has ((∫ z, f z) - ∫ z in a..b, f z) := by
    have h2 := abs_le.mp hdiff
    exact ⟨by simp only [Iv.symm, SN.toReal_negOf]; linarith only [h2.1],
           by simp only [Iv.symm, SN.toReal_pos]; linarith only [h2.2]⟩
  have heq : (∫ z in a..b, f z) + ((∫ z, f z) - ∫ z in a..b, f z) = ∫ z, f z := by ring
  exact heq ▸ hI.add hsym

set_option maxHeartbeats 800000 in
/-- Soundness of `ubinSoundOk`: one kernel-verified `Bool` check certifies all 6 bounds
for EVERY `(M, u)` in the `u`-bin! -/
theorem ubinSoundOk_sound {BA BB : BandData} {M_iv : Iv} {u_m alpha : SN} {half_step sA sB : ℕ}
    {pts : List SN} {res : UBinRes} {a b : ℝ → ℝ} {M u : ℝ}
    (hBA : BA.Has a) (hBB : BB.Has b) (hM : M_iv.Has M)
    (hu : |u - u_m.toReal| ≤ (half_step : ℝ) / S)
    (hok : ubinSoundOk BA BB M_iv u_m alpha half_step pts sA sB res = true) :
    res.Holds M a b u := by
  unfold ubinSoundOk at hok
  cases pts with
  | nil => simp at hok
  | cons y0 rest =>
    dsimp only at hok
    simp only [Bool.and_eq_true, Nat.ble_eq] at hok
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hokP, hacc_ok⟩, htb_ok⟩, hRA1⟩, hRB1⟩, hokVA⟩, hokVB⟩,
      hD_le⟩, hH_le⟩, haAlo⟩, haAhi⟩, haBlo⟩, haBhi⟩, hvA_le⟩, hvB_le⟩ := hok
    set P := (mkUBinParams M_iv u_m half_step alpha).2
    have hP : UBinHas P M u := mkUBinParams_sound hM hu hokP
    have ⟨_, hMpos, _, hdu, h1u, h1upos, _, _, _, hap2c, h2cum, _⟩ := hP
    obtain ⟨la, ra, ha⟩ := hBA.1
    obtain ⟨lb, rb, hb⟩ := hBB.1
    set yEnd := listLast y0 rest
    set acc := evalYPts BA BB P YAcc.zero (y0 :: rest)
    have hacc := evalYPts_sound hBA hBB hP rest y0 YAcc.zero (YAccHas.zero BA BB P a b M u y0.toReal) hacc_ok
    obtain ⟨hy0E, h_nd, h_GB, h_dGA, h_dGB, h_CA, h_CB, h_remA, h_remB⟩ := hacc
    set α := P.alpha.toReal
    set um := P.u_m.toReal
    set shA := α * (u - um)
    set shB := 0.4 * um + (α + 0.4) * (u - um)
    set yA_lo := ((Iv.pt y0).add ((Iv.pt P.alpha).mul P.du_iv)).hi
    set yA_hi := ((Iv.pt yEnd).add ((Iv.pt P.alpha).mul P.du_iv)).lo
    set yB_lo := (((Iv.pt y0).add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)).hi
    set yB_hi := (((Iv.pt yEnd).add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)).lo
    have hyA_lo : y0.toReal + shA ≤ yA_lo.toReal :=
      ((Iv.Has.pt (a := y0)).add ((Iv.Has.pt (a := P.alpha)).mul hdu)).2
    have hyA_hi : yA_hi.toReal ≤ yEnd.toReal + shA :=
      ((Iv.Has.pt (a := yEnd)).add ((Iv.Has.pt (a := P.alpha)).mul hdu)).1
    have hyB_lo : y0.toReal + shB ≤ yB_lo.toReal := by
      have h1 := (((Iv.Has.pt (a := y0)).add h2cum).add (hap2c.mul hdu)).2
      have h2 : y0.toReal + shB = y0.toReal + 0.4 * um + (α + 0.4) * (u - um) := by dsimp only [shB]; ring
      linarith only [h1, h2]
    have hyB_hi : yB_hi.toReal ≤ yEnd.toReal + shB := by
      have h1 := (((Iv.Has.pt (a := yEnd)).add h2cum).add (hap2c.mul hdu)).1
      have h2 : yEnd.toReal + shB = yEnd.toReal + 0.4 * um + (α + 0.4) * (u - um) := by dsimp only [shB]; ring
      linarith only [h1, h2]
    have htb := tailBoundsU_sound hBA hBB hP htb_ok
    obtain ⟨⟨hint_nd, htail_nd⟩, ⟨hint_GB, htail_GB⟩, ⟨hint_dGA, htail_dGA⟩, ⟨hint_dGB, htail_dGB⟩,
      htail_varA, htail_varB⟩ := htb
    have hyA_ab : y0.toReal + shA ≤ yEnd.toReal + shA := by linarith only [hy0E]
    have hyB_ab : y0.toReal + shB ≤ yEnd.toReal + shB := by linarith only [hy0E]
    have hshift_int : ∀ (f : ℝ → ℝ) (sh : ℝ),
        (∫ yt in y0.toReal..yEnd.toReal, f (yt + sh)) = ∫ z in (y0.toReal + sh)..(yEnd.toReal + sh), f z :=
      fun f sh => intervalIntegral.integral_comp_add_right f sh
    -- (1) `-drBFn`:
    have h_neg_drB_eq : -drBFn M 0.2 a b u =
        ∫ z, -2 * hBFn M 0.2 a b u z * (dhBFn M 0.2 a b u z * den b z) := by
      unfold drBFn
      rw [← neg_mul, ← integral_const_mul]
      congr 1; ext z; ring
    have h_nd_int : acc.neg_drB.Has (∫ z in (y0.toReal + shB)..(yEnd.toReal + shB),
        -2 * hBFn M 0.2 a b u z * (dhBFn M 0.2 a b u z * den b z)) := by
      rw [← hshift_int (fun z => -2 * hBFn M 0.2 a b u z * (dhBFn M 0.2 a b u z * den b z)) shB]
      have heq : (fun yt => -2 * hBFn M 0.2 a b u (yt + shB) * (dhBFn M 0.2 a b u (yt + shB) * den b (yt + shB))) =
          igNegDrB M a b u α um := funext fun yt => by
        unfold igNegDrB yBFn; have : yt + shB = yt + 0.4 * um + (α + 0.4) * (u - um) := by dsimp only [shB]; ring
        rw [this]
      rw [heq]; exact h_nd
    have h_nd_tot := h_neg_drB_eq ▸ tail_sub_iv hint_nd hyB_ab hyB_lo hyB_hi h_nd_int htail_nd
    -- (2) `avg (GB)`:
    have h_GB_eq : avg (GB M 0.2 a b u) =
        ∫ z, 0.5 * (hBFn M 0.2 a b u z ^ 2 * (z - solo b z) -
          2 * hBFn M 0.2 a b u z * (1 - varSolo b z)) * den b z := by
      rw [avg_GB_eq_1d ha hb hMpos h1upos, ← integral_const_mul]
      congr 1; ext z; ring
    have h_GB_int : acc.avg_GB.Has (∫ z in (y0.toReal + shB)..(yEnd.toReal + shB),
        0.5 * (hBFn M 0.2 a b u z ^ 2 * (z - solo b z) -
          2 * hBFn M 0.2 a b u z * (1 - varSolo b z)) * den b z) := by
      rw [← hshift_int _ shB]
      have heq : (fun yt => 0.5 * (hBFn M 0.2 a b u (yt + shB) ^ 2 * ((yt + shB) - solo b (yt + shB)) -
            2 * hBFn M 0.2 a b u (yt + shB) * (1 - varSolo b (yt + shB))) * den b (yt + shB)) =
          igAvgGB M a b u α um := funext fun yt => by
        unfold igAvgGB yBFn; have : yt + shB = yt + 0.4 * um + (α + 0.4) * (u - um) := by dsimp only [shB]; ring
        rw [this]
      rw [heq]; exact h_GB
    have h_GB_tot := h_GB_eq ▸ tail_sub_iv hint_GB hyB_ab hyB_lo hyB_hi h_GB_int htail_GB
    -- (3) `M * avg (dGA)`:
    have h_dGA_eq : M * avg (dGA M 0.2 a b u) =
        ∫ z, M * dhAFn M 0.2 a b u z * (hAFn M 0.2 a b u z * (z - solo a z) - (1 - varSolo a z)) * den a z := by
      rw [avg_dGA_eq_1d ha hb hMpos h1upos, ← integral_const_mul]
      congr 1; ext z; ring
    have h_dGA_int : acc.avg_dGA.Has (∫ z in (y0.toReal + shA)..(yEnd.toReal + shA),
        M * dhAFn M 0.2 a b u z * (hAFn M 0.2 a b u z * (z - solo a z) - (1 - varSolo a z)) * den a z) := by
      rw [← hshift_int _ shA]
      exact h_dGA
    have h_dGA_tot := h_dGA_eq ▸ tail_sub_iv hint_dGA hyA_ab hyA_lo hyA_hi h_dGA_int htail_dGA
    -- (4) `avg (dGB)`:
    have h_dGB_eq : avg (dGB M 0.2 a b u) =
        ∫ z, dhBFn M 0.2 a b u z * (hBFn M 0.2 a b u z * (z - solo b z) - (1 - varSolo b z)) * den b z :=
      avg_dGB_eq_1d ha hb hMpos h1upos
    have h_dGB_int : acc.avg_dGB.Has (∫ z in (y0.toReal + shB)..(yEnd.toReal + shB),
        dhBFn M 0.2 a b u z * (hBFn M 0.2 a b u z * (z - solo b z) - (1 - varSolo b z)) * den b z) := by
      rw [← hshift_int _ shB]
      have heq : (fun yt => dhBFn M 0.2 a b u (yt + shB) * (hBFn M 0.2 a b u (yt + shB) *
            ((yt + shB) - solo b (yt + shB)) - (1 - varSolo b (yt + shB))) * den b (yt + shB)) =
          igAvgDGB M a b u α um := funext fun yt => by
        unfold igAvgDGB yBFn; have : yt + shB = yt + 0.4 * um + (α + 0.4) * (u - um) := by dsimp only [shB]; ring
        rw [this]
      rw [heq]; exact h_dGB
    have h_dGB_tot := h_dGB_eq ▸ tail_sub_iv hint_dGB hyB_ab hyB_lo hyB_hi h_dGB_int htail_dGB
    -- (5) `H_iv`:
    have h_H_tot := twoC_sound.mul ((h_dGA_tot.sub h_GB_tot).sub (h1u.mul h_dGB_tot))
    -- (6) `Cal.variance (fun s => M * dGA M 0.2 a b u s)`:
    have hvarA_le : Cal.variance (fun s => M * dGA M 0.2 a b u s) ≤
        (varCovUpper (expConvCoeffs acc.CAFn) (Nat.add (Nat.add acc.remA (expConvRem acc.CAFn BA.R))
          (tailBoundsU BA BB P yA_lo yA_hi yB_lo yB_hi).t_varA) BA sA).2.toReal := by
      let C_A : ℕ → ℝ := fun p => if hp : p < 8 then ∫ yt in y0.toReal..yEnd.toReal, igCA M a b BA.c0.toReal u α um ⟨p, hp⟩ yt else 0
      have hCA_has : ∀ p : Fin 8, (acc.CAFn p).Has (C_A p.val) := fun p => by
        simp only [C_A, p.isLt, ↓reduceDIte]; exact h_CA p
      let hA_core : ℝ → ℝ := fun s =>
        ∫ yt in y0.toReal..yEnd.toReal,
          (let yA := yAFn α um u yt
           let xA := a s - BA.c0.toReal
           M * dhAFn M 0.2 a b u yA * den a yA / Z_fn a BA.c0.toReal yA *
             ((hAFn M 0.2 a b u yA + solo a yA - a s) * (yA - a s) - 1) * Real.exp ((yA - BA.c0.toReal) * xA))
      have hA_approx : ∀ s ∈ Ioo (0 : ℝ) 1, |hA_core s - ∑ p ∈ Finset.range 8, C_A p * (a s - BA.c0.toReal) ^ p| ≤ (acc.remA : ℝ) / S := by
        intro s hs
        have hsum_eq : ∑ p ∈ Finset.range 8, C_A p * (a s - BA.c0.toReal) ^ p =
            ∫ yt in y0.toReal..yEnd.toReal, ∑ p : Fin 8, igCA M a b BA.c0.toReal u α um p yt * (a s - BA.c0.toReal) ^ p.val := by
          rw [intervalIntegral.integral_finset_sum fun p _ =>
            ((cont_igCA hBA hBB hMpos h1upos p).mul continuous_const).intervalIntegrable _ _]
          rw [← Fin.sum_univ_eq_sum_range (fun p => C_A p * (a s - BA.c0.toReal) ^ p) 8]
          refine Finset.sum_congr rfl fun p _ => ?_
          rw [intervalIntegral.integral_mul_const]; simp only [C_A, p.isLt, ↓reduceDIte]
        rw [hsum_eq]
        have hi1 := (cont_igFullA hBA hBB hMpos h1upos (α := α) (um := um) (s := s)).intervalIntegrable (μ := volume) y0.toReal yEnd.toReal
        have hi2 := (continuous_finset_sum (Finset.univ : Finset (Fin 8)) fun p _ =>
          (cont_igCA hBA hBB hMpos h1upos (α := α) (um := um) p).mul (continuous_const (y := (a s - BA.c0.toReal) ^ p.val))).intervalIntegrable (μ := volume) y0.toReal yEnd.toReal
        dsimp only [hA_core]
        rw [← intervalIntegral.integral_sub hi1 hi2]
        exact h_remA s hs
      obtain ⟨DA, hDA_has, hDA_approx⟩ := expConv_sound hRA1 hCA_has hBA.2.1 hA_approx
      refine varCovUpper_sound hBA ((small_const M).mul (small_dGA ha hb hMpos h1upos)) hDA_has ?_ hokVA
      intro s hs
      obtain ⟨hint_s, htail_s⟩ := htail_varA s hs
      have hfactor : Real.exp (-(a s - BA.c0.toReal) ^ 2 / 2) * hA_core s =
          ∫ z in (y0.toReal + shA)..(yEnd.toReal + shA),
            M * dhAFn M 0.2 a b u z * ((hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1) * phi (z - a s) := by
        dsimp only [hA_core]
        rw [← intervalIntegral.integral_const_mul, ← hshift_int _ shA]
        congr 1; ext yt
        have hphi_eq : phi (yAFn α um u yt - a s) =
            den a (yAFn α um u yt) / Z_fn a BA.c0.toReal (yAFn α um u yt) *
              Real.exp ((yAFn α um u yt - BA.c0.toReal) * (a s - BA.c0.toReal)) *
              Real.exp (-(a s - BA.c0.toReal) ^ 2 / 2) := by
          have hZ := den_eq_phi_mul_Z_fn (a := a) BA.c0.toReal (yAFn α um u yt)
          have hZp := (Z_fn_pos ha BA.c0.toReal (yAFn α um u yt)).ne'
          rw [hZ, mul_div_cancel_right₀ _ hZp, phi_eq, phi_eq]
          rw [mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add]
          congr 2; ring
        have hy_eq : yt + shA = yAFn α um u yt := rfl
        rw [hy_eq, hphi_eq]; ring
      have hfull_eq : M * dGA M 0.2 a b u s =
          ∫ z, M * dhAFn M 0.2 a b u z * ((hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1) * phi (z - a s) := by
        unfold dGA; rw [← integral_const_mul]; congr 1; ext z; ring
      have htail_diff : |M * dGA M 0.2 a b u s - Real.exp (-(a s - BA.c0.toReal) ^ 2 / 2) * hA_core s| ≤
          ((tailBoundsU BA BB P yA_lo yA_hi yB_lo yB_hi).t_varA : ℝ) / S := by
        rw [hfull_eq, hfactor]
        exact (abs_integral_sub_intervalIntegral_le hint_s hyA_ab hyA_lo hyA_hi).trans htail_s
      have htri : |M * dGA M 0.2 a b u s - ∑ p ∈ Finset.range 8, DA p * (a s - BA.c0.toReal) ^ p| ≤
          |M * dGA M 0.2 a b u s - Real.exp (-(a s - BA.c0.toReal) ^ 2 / 2) * hA_core s| +
          |Real.exp (-(a s - BA.c0.toReal) ^ 2 / 2) * hA_core s - ∑ p ∈ Finset.range 8, DA p * (a s - BA.c0.toReal) ^ p| := by
        have : M * dGA M 0.2 a b u s - ∑ p ∈ Finset.range 8, DA p * (a s - BA.c0.toReal) ^ p =
            (M * dGA M 0.2 a b u s - Real.exp (-(a s - BA.c0.toReal) ^ 2 / 2) * hA_core s) +
            (Real.exp (-(a s - BA.c0.toReal) ^ 2 / 2) * hA_core s - ∑ p ∈ Finset.range 8, DA p * (a s - BA.c0.toReal) ^ p) := by ring
        rw [this]; exact abs_add_le _ _
      have hcast : ((Nat.add (Nat.add acc.remA (expConvRem acc.CAFn BA.R)) (tailBoundsU BA BB P yA_lo yA_hi yB_lo yB_hi).t_varA : ℕ) : ℝ) / S =
          ((Nat.add acc.remA (expConvRem acc.CAFn BA.R) : ℕ) : ℝ) / S +
          ((tailBoundsU BA BB P yA_lo yA_hi yB_lo yB_hi).t_varA : ℝ) / S := by
        simp only [Nat.add_eq, Nat.cast_add, add_div]
      rw [hcast]
      exact htri.trans (by linarith only [htail_diff, hDA_approx s hs])
    -- (7) `Cal.variance (dGB M 0.2 a b u)`:
    have hvarB_le : Cal.variance (dGB M 0.2 a b u) ≤
        (varCovUpper (expConvCoeffs acc.CBFn) (Nat.add (Nat.add acc.remB (expConvRem acc.CBFn BB.R))
          (tailBoundsU BA BB P yA_lo yA_hi yB_lo yB_hi).t_varB) BB sB).2.toReal := by
      let C_B : ℕ → ℝ := fun p => if hp : p < 8 then ∫ yt in y0.toReal..yEnd.toReal, igCB M a b BB.c0.toReal u α um ⟨p, hp⟩ yt else 0
      have hCB_has : ∀ p : Fin 8, (acc.CBFn p).Has (C_B p.val) := fun p => by
        simp only [C_B, p.isLt, ↓reduceDIte]; exact h_CB p
      let hB_core : ℝ → ℝ := fun s =>
        ∫ yt in y0.toReal..yEnd.toReal,
          (let yB := yBFn α um u yt
           let xB := b s - BB.c0.toReal
           dhBFn M 0.2 a b u yB * den b yB / Z_fn b BB.c0.toReal yB *
             ((hBFn M 0.2 a b u yB + solo b yB - b s) * (yB - b s) - 1) * Real.exp ((yB - BB.c0.toReal) * xB))
      have hB_approx : ∀ s ∈ Ioo (0 : ℝ) 1, |hB_core s - ∑ p ∈ Finset.range 8, C_B p * (b s - BB.c0.toReal) ^ p| ≤ (acc.remB : ℝ) / S := by
        intro s hs
        have hsum_eq : ∑ p ∈ Finset.range 8, C_B p * (b s - BB.c0.toReal) ^ p =
            ∫ yt in y0.toReal..yEnd.toReal, ∑ p : Fin 8, igCB M a b BB.c0.toReal u α um p yt * (b s - BB.c0.toReal) ^ p.val := by
          rw [intervalIntegral.integral_finset_sum fun p _ =>
            ((cont_igCB hBA hBB hMpos h1upos p).mul continuous_const).intervalIntegrable _ _]
          rw [← Fin.sum_univ_eq_sum_range (fun p => C_B p * (b s - BB.c0.toReal) ^ p) 8]
          refine Finset.sum_congr rfl fun p _ => ?_
          rw [intervalIntegral.integral_mul_const]; simp only [C_B, p.isLt, ↓reduceDIte]
        rw [hsum_eq]
        have hi1 := (cont_igFullB hBA hBB hMpos h1upos (α := α) (um := um) (s := s)).intervalIntegrable (μ := volume) y0.toReal yEnd.toReal
        have hi2 := (continuous_finset_sum (Finset.univ : Finset (Fin 8)) fun p _ =>
          (cont_igCB hBA hBB hMpos h1upos (α := α) (um := um) p).mul (continuous_const (y := (b s - BB.c0.toReal) ^ p.val))).intervalIntegrable (μ := volume) y0.toReal yEnd.toReal
        dsimp only [hB_core]
        rw [← intervalIntegral.integral_sub hi1 hi2]
        exact h_remB s hs
      obtain ⟨DB, hDB_has, hDB_approx⟩ := expConv_sound hRB1 hCB_has hBB.2.1 hB_approx
      refine varCovUpper_sound hBB (small_dGB ha hb hMpos h1upos) hDB_has ?_ hokVB
      intro s hs
      obtain ⟨hint_s, htail_s⟩ := htail_varB s hs
      have hfactor : Real.exp (-(b s - BB.c0.toReal) ^ 2 / 2) * hB_core s =
          ∫ z in (y0.toReal + shB)..(yEnd.toReal + shB),
            dhBFn M 0.2 a b u z * ((hBFn M 0.2 a b u z + solo b z - b s) * (z - b s) - 1) * phi (z - b s) := by
        dsimp only [hB_core]
        rw [← intervalIntegral.integral_const_mul, ← hshift_int _ shB]
        congr 1; ext yt
        have hphi_eq : phi (yBFn α um u yt - b s) =
            den b (yBFn α um u yt) / Z_fn b BB.c0.toReal (yBFn α um u yt) *
              Real.exp ((yBFn α um u yt - BB.c0.toReal) * (b s - BB.c0.toReal)) *
              Real.exp (-(b s - BB.c0.toReal) ^ 2 / 2) := by
          have hZ := den_eq_phi_mul_Z_fn (a := b) BB.c0.toReal (yBFn α um u yt)
          have hZp := (Z_fn_pos hb BB.c0.toReal (yBFn α um u yt)).ne'
          rw [hZ, mul_div_cancel_right₀ _ hZp, phi_eq, phi_eq]
          rw [mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add]
          congr 2; ring
        have hy_eq : yt + shB = yBFn α um u yt := by unfold yBFn; dsimp only [shB]; ring
        rw [hy_eq, hphi_eq]; ring
      have htail_diff : |dGB M 0.2 a b u s - Real.exp (-(b s - BB.c0.toReal) ^ 2 / 2) * hB_core s| ≤
          ((tailBoundsU BA BB P yA_lo yA_hi yB_lo yB_hi).t_varB : ℝ) / S := by
        unfold dGB; rw [hfactor]
        exact (abs_integral_sub_intervalIntegral_le hint_s hyB_ab hyB_lo hyB_hi).trans htail_s
      have htri : |dGB M 0.2 a b u s - ∑ p ∈ Finset.range 8, DB p * (b s - BB.c0.toReal) ^ p| ≤
          |dGB M 0.2 a b u s - Real.exp (-(b s - BB.c0.toReal) ^ 2 / 2) * hB_core s| +
          |Real.exp (-(b s - BB.c0.toReal) ^ 2 / 2) * hB_core s - ∑ p ∈ Finset.range 8, DB p * (b s - BB.c0.toReal) ^ p| := by
        have : dGB M 0.2 a b u s - ∑ p ∈ Finset.range 8, DB p * (b s - BB.c0.toReal) ^ p =
            (dGB M 0.2 a b u s - Real.exp (-(b s - BB.c0.toReal) ^ 2 / 2) * hB_core s) +
            (Real.exp (-(b s - BB.c0.toReal) ^ 2 / 2) * hB_core s - ∑ p ∈ Finset.range 8, DB p * (b s - BB.c0.toReal) ^ p) := by ring
        rw [this]; exact abs_add_le _ _
      have hcast : ((Nat.add (Nat.add acc.remB (expConvRem acc.CBFn BB.R)) (tailBoundsU BA BB P yA_lo yA_hi yB_lo yB_hi).t_varB : ℕ) : ℝ) / S =
          ((Nat.add acc.remB (expConvRem acc.CBFn BB.R) : ℕ) : ℝ) / S +
          ((tailBoundsU BA BB P yA_lo yA_hi yB_lo yB_hi).t_varB : ℝ) / S := by
        simp only [Nat.add_eq, Nat.cast_add, add_div]
      rw [hcast]
      exact htri.trans (by linarith only [htail_diff, hDB_approx s hs])
    exact ⟨hMpos, h1upos,
      h_nd_tot.2.trans ((SN.leB_iff _ _).mp hD_le),
      h_H_tot.2.trans ((SN.leB_iff _ _).mp hH_le),
      ⟨((SN.leB_iff _ _).mp haAlo).trans h_dGA_tot.1, h_dGA_tot.2.trans ((SN.leB_iff _ _).mp haAhi)⟩,
      ⟨((SN.leB_iff _ _).mp haBlo).trans h_dGB_tot.1, h_dGB_tot.2.trans ((SN.leB_iff _ _).mp haBhi)⟩,
      hvarA_le.trans ((SN.leB_iff _ _).mp hvA_le),
      hvarB_le.trans ((SN.leB_iff _ _).mp hvB_le)⟩

theorem ubinSoundOk_of_acc {BA BB : BandData} {M_iv : Iv} {u_m alpha y0 : SN} {half_step sA sB : ℕ}
    {rest : List SN} {acc : YAcc} {res : UBinRes} {a b : ℝ → ℝ} {M u : ℝ}
    (hBA : BA.Has a) (hBB : BB.Has b) (hM : M_iv.Has M)
    (hu : |u - u_m.toReal| ≤ (half_step : ℝ) / S)
    (hacc : evalYPts BA BB (mkUBinParams M_iv u_m half_step alpha).2 YAcc.zero (y0 :: rest) = acc)
    (hfin : ubinFinalOk BA BB M_iv u_m alpha half_step y0 (listLast y0 rest) acc sA sB res = true) :
    res.Holds M a b u :=
  ubinSoundOk_sound (alpha := alpha) (sA := sA) (sB := sB) (pts := y0 :: rest) hBA hBB hM hu (by
    unfold ubinSoundOk; unfold ubinFinalOk at hfin; dsimp only at hfin ⊢
    rw [hacc]; exact hfin)

/-! ### Section 3: Uniform `u`-Bin Aggregation (`checkSideOk`) -/

/-- Per-bin average enclosure on `t ∈ [m*step, (m+1)*step]` (`t > 0`) for any piecewise-bounded continuous function. -/
private lemma bin_avg_bounds {f : ℝ → ℝ} {cap : ℝ} {Nu m : ℕ} (hNu : 0 < Nu) (hcap : 0 < cap)
    (hm_lt : m < Nu) (L U : ℕ → ℝ) (hf_cont : ContinuousOn f (Icc 0 cap))
    (hf_bd : ∀ j < Nu, ∀ u ∈ Icc ((j : ℝ) * (cap / Nu)) (((j : ℝ) + 1) * (cap / Nu)), L j ≤ f u ∧ f u ≤ U j)
    {t : ℝ} (ht0 : 0 < t) (hm1 : (m : ℝ) * (cap / Nu) ≤ t) (hm2 : t ≤ ((m : ℝ) + 1) * (cap / Nu)) :
    (∀ lo, (if m = 0 then lo ≤ L 0
            else (m : ℝ) * lo ≤ (∑ k ∈ Finset.range m, L k) ∧
                 ((m : ℝ) + 1) * lo ≤ (∑ k ∈ Finset.range (m + 1), L k)) →
      lo ≤ (1 / t) * ∫ u in (0 : ℝ)..t, f u) ∧
    (∀ hi, (if m = 0 then U 0 ≤ hi
            else (∑ k ∈ Finset.range m, U k) ≤ (m : ℝ) * hi ∧
                 (∑ k ∈ Finset.range (m + 1), U k) ≤ ((m : ℝ) + 1) * hi) →
      (1 / t) * ∫ u in (0 : ℝ)..t, f u ≤ hi) := by
  let step : ℝ := cap / Nu
  have hNuR : (0 : ℝ) < Nu := Nat.cast_pos.mpr hNu
  have hstep : 0 < step := div_pos hcap hNuR
  have htc : t ≤ cap := hm2.trans (by
    have h1 : ((m + 1 : ℕ) : ℝ) ≤ Nu := Nat.cast_le.mpr hm_lt
    push_cast at h1
    calc ((m : ℝ) + 1) * step ≤ (Nu : ℝ) * step := mul_le_mul_of_nonneg_right h1 hstep.le
      _ = cap := mul_div_cancel₀ cap hNuR.ne')
  let r := t - (m : ℝ) * step
  have hr0 : 0 ≤ r := sub_nonneg.mpr hm1
  have hrh : r ≤ step := by dsimp only [r]; linarith
  have ht_eq : t = (m : ℝ) * step + r := by dsimp only [r]; ring
  have hf_int : ∀ a b, 0 ≤ a → a ≤ b → b ≤ t → IntervalIntegrable f volume a b := fun a b ha hab hbt =>
    (hf_cont.mono (fun u hu => ⟨ha.trans hu.1, (hu.2.trans hbt).trans htc⟩)).intervalIntegrable_of_Icc hab
  have hsplit : ∀ n : ℕ, n ≤ m →
      ∫ u in (0 : ℝ)..((n : ℝ) * step), f u =
        ∑ k ∈ Finset.range n, ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), f u := by
    intro n; induction n with
    | zero => intro _; simp
    | succ n ih =>
      intro hn
      rw [Finset.sum_range_succ, ← ih (Nat.le_of_succ_le hn)]
      have h1 : (0 : ℝ) ≤ (n : ℝ) * step := by positivity
      have h2 : (n : ℝ) * step ≤ ((n + 1 : ℕ) : ℝ) * step := by push_cast; linarith
      have h3 : ((n + 1 : ℕ) : ℝ) * step ≤ t :=
        (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hn) hstep.le).trans hm1
      have := intervalIntegral.integral_add_adjacent_intervals
        (hf_int 0 ((n : ℝ) * step) le_rfl h1 (h2.trans h3))
        (hf_int ((n : ℝ) * step) (((n + 1 : ℕ) : ℝ) * step) h1 h2 h3)
      push_cast at this ⊢; exact this.symm
  have htot : ∫ u in (0 : ℝ)..t, f u =
      (∑ k ∈ Finset.range m, ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), f u) +
      ∫ u in ((m : ℝ) * step)..t, f u := by
    rw [← hsplit m le_rfl]
    exact (intervalIntegral.integral_add_adjacent_intervals
      (hf_int 0 ((m : ℝ) * step) le_rfl (by positivity) hm1)
      (hf_int ((m : ℝ) * step) t (by positivity) hm1 le_rfl)).symm
  have hsum_lo : step * (∑ k ∈ Finset.range m, L k) ≤
      ∑ k ∈ Finset.range m, ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), f u := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun k hk => ?_
    have hkm := Finset.mem_range.mp hk
    have ha : (k : ℝ) * step ≤ ((k : ℝ) + 1) * step := by linarith
    have hb_le : ((k : ℝ) + 1) * step ≤ t := by
      have : ((k + 1 : ℕ) : ℝ) ≤ (m : ℝ) := Nat.cast_le.mpr hkm
      push_cast at this; exact (mul_le_mul_of_nonneg_right this hstep.le).trans hm1
    have h1 := intervalIntegral.integral_mono_on ha intervalIntegrable_const
      (hf_int _ _ (by positivity) ha hb_le) (fun u hu => (hf_bd k (lt_trans hkm hm_lt) u hu).1)
    rw [intervalIntegral.integral_const, smul_eq_mul] at h1; linarith
  have hsum_hi : ∑ k ∈ Finset.range m, ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), f u ≤
      step * (∑ k ∈ Finset.range m, U k) := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun k hk => ?_
    have hkm := Finset.mem_range.mp hk
    have ha : (k : ℝ) * step ≤ ((k : ℝ) + 1) * step := by linarith
    have hb_le : ((k : ℝ) + 1) * step ≤ t := by
      have : ((k + 1 : ℕ) : ℝ) ≤ (m : ℝ) := Nat.cast_le.mpr hkm
      push_cast at this; exact (mul_le_mul_of_nonneg_right this hstep.le).trans hm1
    have h1 := intervalIntegral.integral_mono_on ha (hf_int _ _ (by positivity) ha hb_le)
      intervalIntegrable_const (fun u hu => (hf_bd k (lt_trans hkm hm_lt) u hu).2)
    rw [intervalIntegral.integral_const, smul_eq_mul] at h1; linarith
  have hpart_lo : r * L m ≤ ∫ u in ((m : ℝ) * step)..t, f u := by
    have h1 := intervalIntegral.integral_mono_on hm1 intervalIntegrable_const
      (hf_int _ _ (by positivity) hm1 le_rfl) (fun u hu => (hf_bd m hm_lt u ⟨hu.1, hu.2.trans hm2⟩).1)
    rw [intervalIntegral.integral_const, smul_eq_mul] at h1; exact h1
  have hpart_hi : ∫ u in ((m : ℝ) * step)..t, f u ≤ r * U m := by
    have h1 := intervalIntegral.integral_mono_on hm1 (hf_int _ _ (by positivity) hm1 le_rfl)
      intervalIntegrable_const (fun u hu => (hf_bd m hm_lt u ⟨hu.1, hu.2.trans hm2⟩).2)
    rw [intervalIntegral.integral_const, smul_eq_mul] at h1; exact h1
  constructor
  · intro lo hlo
    rw [one_div, le_inv_mul_iff₀ ht0]
    by_cases hm0 : m = 0
    · subst hm0; simp only [↓reduceIte] at hlo
      have hr_eq : r = t := by dsimp only [r]; simp
      simp only [Finset.range_zero, Finset.sum_empty, mul_zero, zero_add] at htot hsum_lo
      rw [hr_eq] at hpart_lo; nlinarith [ht0, hlo, hpart_lo, htot]
    · simp only [hm0, ↓reduceIte, Finset.sum_range_succ] at hlo
      have hmul : step * (t * lo - (step * (∑ k ∈ Finset.range m, L k) + r * L m)) =
          (step - r) * (step * ((m : ℝ) * lo - ∑ k ∈ Finset.range m, L k)) +
          r * (step * (((m : ℝ) + 1) * lo - (∑ k ∈ Finset.range m, L k + L m))) := by rw [ht_eq]; ring
      have h1 : (step - r) * (step * ((m : ℝ) * lo - ∑ k ∈ Finset.range m, L k)) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (by linarith) (mul_nonpos_of_nonneg_of_nonpos hstep.le (by linarith [hlo.1]))
      have h2 : r * (step * (((m : ℝ) + 1) * lo - (∑ k ∈ Finset.range m, L k + L m))) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hr0 (mul_nonpos_of_nonneg_of_nonpos hstep.le (by linarith [hlo.2]))
      nlinarith [htot, hsum_lo, hpart_lo, hmul, h1, h2, hstep]
  · intro hi hhi
    rw [one_div, inv_mul_le_iff₀ ht0]
    by_cases hm0 : m = 0
    · subst hm0; simp only [↓reduceIte] at hhi
      have hr_eq : r = t := by dsimp only [r]; simp
      simp only [Finset.range_zero, Finset.sum_empty, mul_zero, zero_add] at htot hsum_hi
      rw [hr_eq] at hpart_hi; nlinarith [ht0, hhi, hpart_hi, htot]
    · simp only [hm0, ↓reduceIte, Finset.sum_range_succ] at hhi
      have hmul : step * (step * (∑ k ∈ Finset.range m, U k) + r * U m - t * hi) =
          (step - r) * (step * (∑ k ∈ Finset.range m, U k - (m : ℝ) * hi)) +
          r * (step * (∑ k ∈ Finset.range m, U k + U m - ((m : ℝ) + 1) * hi)) := by rw [ht_eq]; ring
      have h1 : (step - r) * (step * (∑ k ∈ Finset.range m, U k - (m : ℝ) * hi)) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (by linarith) (mul_nonpos_of_nonneg_of_nonpos hstep.le (by linarith [hhi.1]))
      have h2 : r * (step * (∑ k ∈ Finset.range m, U k + U m - ((m : ℝ) + 1) * hi)) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hr0 (mul_nonpos_of_nonneg_of_nonpos hstep.le (by linarith [hhi.2]))
      nlinarith [htot, hsum_hi, hpart_hi, hmul, h1, h2, hstep]

/-- Running prefix-sum state for `checkSideLoop`. -/
structure SideAcc where
  m : ℕ
  sumD : SN
  sumW : SN
  sumALo : SN
  sumAHi : SN
  sumVA : SN
  sumBLo : SN
  sumBHi : SN
  sumVB : SN
  deriving Repr, DecidableEq

def SideAcc.zero : SideAcc :=
  ⟨0, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero⟩

/-- Pure `Bool` single-pass checker over a uniform `u`-bin list `bins` for one side (`negSide = false` for `t > 0`, `true` for `t < 0`). -/
def checkSideLoop (negSide : Bool) (step K lowA highA lowB highB devA2 devB2 : SN) :
    SideAcc → List UBinRes → Bool
  | _, [] => true
  | st, b :: rest =>
    let m := st.m
    let m1 := m + 1
    let stepIv := Iv.pt step
    let step2Iv := stepIv.sq
    let m_sn := SN.pos (m * S)
    let m1_sn := SN.pos (m1 * S)
    let m2_sn := SN.pos (m * m * S)
    let two_m_sn := SN.pos (2 * m * S)
    -- Debit quadratic on bin m:
    let W_sub := (Iv.pt st.sumW).sub ((Iv.pt K).mul (Iv.pt m2_sn))
    let A_m := (step2Iv.mul (Iv.pt W_sub.hi)).hi
    let B_in := (SN.add st.sumD (SN.mulUp m_sn b.H_hi)).sub (SN.mulDn two_m_sn K)
    let B_m := (stepIv.mul (Iv.pt B_in)).hi
    let C_m := SN.sub (SN.mulUp halfSN (SN.add b.D_hi b.H_hi)) K
    let okQ := quadOkB A_m B_m C_m step
    -- Updated prefix sums:
    let sumALo' := SN.add st.sumALo b.aA.lo
    let sumAHi' := SN.add st.sumAHi b.aA.hi
    let sumVA' := SN.add st.sumVA b.vA
    let sumBLo' := SN.add st.sumBLo b.aB.lo
    let sumBHi' := SN.add st.sumBHi b.aB.hi
    let sumVB' := SN.add st.sumVB b.vB
    -- avgA & sdA prefix checks:
    let okA := SN.leB (SN.mulUp m1_sn lowA) sumALo' &&
               SN.leB sumAHi' (SN.mulDn m1_sn highA) &&
               SN.leB sumVA' (SN.mulDn m1_sn devA2)
    -- 1 + t interval on bin m:
    let t_abs_iv : Iv := ⟨((Iv.pt m_sn).mul stepIv).lo, ((Iv.pt m1_sn).mul stepIv).hi⟩
    let one_p_t : Iv := if negSide then Iv.one.sub t_abs_iv else Iv.one.add t_abs_iv
    -- avgB bin-m average interval & product with (1 + t):
    let avgB_m : Iv :=
      if m == 0 then b.aB
      else ⟨SN.min ((Iv.pt st.sumBLo).divNat m).lo ((Iv.pt sumBLo').divNat m1).lo,
            SN.max ((Iv.pt st.sumBHi).divNat m).hi ((Iv.pt sumBHi').divNat m1).hi⟩
    let prodB := one_p_t.mul avgB_m
    let okB_avg := SN.leB lowB prodB.lo && SN.leB prodB.hi highB
    -- sdB bin-m variance upper bound & product with (1 + t)^2:
    let varB_m : SN :=
      if m == 0 then b.vB
      else SN.max ((Iv.pt st.sumVB).divNat m).hi ((Iv.pt sumVB').divNat m1).hi
    let okB_sd := posOkB one_p_t && SN.leB (one_p_t.sq.mul (Iv.pt varB_m)).hi devB2
    -- Update sumD, sumW for m + 1:
    let sumD' := SN.add st.sumD b.D_hi
    let m_half := SN.add m_sn halfSN
    let sumW' := SN.add (SN.add st.sumW st.sumD) (SN.add (SN.mulUp halfSN b.D_hi) (SN.mulUp m_half b.H_hi))
    let st' : SideAcc := ⟨m1, sumD', sumW', sumALo', sumAHi', sumVA', sumBLo', sumBHi', sumVB'⟩
    okQ && okA && okB_avg && okB_sd &&
      checkSideLoop negSide step K lowA highA lowB highB devA2 devB2 st' rest

def checkSideOk (negSide : Bool) (step K lowA highA lowB highB devA2 devB2 : SN)
    (bins : List UBinRes) : Bool :=
  !bins.isEmpty && checkSideLoop negSide step K lowA highA lowB highB devA2 devB2 SideAcc.zero bins

private lemma nat_mul_S_toReal (k : ℕ) : (SN.pos (k * S)).toReal = (k : ℝ) := by
  have hS : (S : ℝ) ≠ 0 := S_pos.ne'
  rw [SN.toReal_pos]; push_cast; field_simp [hS]

private lemma checkSideLoop_extract {negSide : Bool} {step K lowA highA lowB highB devA2 devB2 : SN}
    {hstep_pos : 0 < step.toReal} :
    ∀ (rem pref : List UBinRes) (st : SideAcc),
      let all := pref ++ rem
      st.m = pref.length →
      st.sumD.toReal = ∑ k ∈ Finset.range st.m, (all.getD k default).D_hi.toReal →
      (∑ k ∈ Finset.range st.m, (((st.m : ℝ) - k - 1 / 2) * (all.getD k default).D_hi.toReal +
        ((k : ℝ) + 1 / 2) * (all.getD k default).H_hi.toReal)) ≤ st.sumW.toReal →
      st.sumALo.toReal = ∑ k ∈ Finset.range st.m, (all.getD k default).aA.lo.toReal →
      st.sumAHi.toReal = ∑ k ∈ Finset.range st.m, (all.getD k default).aA.hi.toReal →
      st.sumVA.toReal = ∑ k ∈ Finset.range st.m, (all.getD k default).vA.toReal →
      st.sumBLo.toReal = ∑ k ∈ Finset.range st.m, (all.getD k default).aB.lo.toReal →
      st.sumBHi.toReal = ∑ k ∈ Finset.range st.m, (all.getD k default).aB.hi.toReal →
      st.sumVB.toReal = ∑ k ∈ Finset.range st.m, (all.getD k default).vB.toReal →
      checkSideLoop negSide step K lowA highA lowB highB devA2 devB2 st rem = true →
      (∀ m, pref.length ≤ m → m < all.length →
        let D : ℕ → ℝ := fun k => (all.getD k default).D_hi.toReal
        let H : ℕ → ℝ := fun k => (all.getD k default).H_hi.toReal
        let s := step.toReal
        let Am := s ^ 2 * ((∑ k ∈ Finset.range m, (((m : ℝ) - k - 1 / 2) * D k + ((k : ℝ) + 1 / 2) * H k)) - K.toReal * (m : ℝ) ^ 2)
        let Bm := s * ((∑ k ∈ Finset.range m, D k) + (m : ℝ) * H m - 2 * K.toReal * (m : ℝ))
        let Cm := (D m + H m) / 2 - K.toReal
        (∀ r ∈ Icc 0 s, Am + Bm * r + Cm * r ^ 2 ≤ 0) ∧
        (((m : ℝ) + 1) * lowA.toReal ≤ ∑ k ∈ Finset.range (m + 1), (all.getD k default).aA.lo.toReal) ∧
        (∑ k ∈ Finset.range (m + 1), (all.getD k default).aA.hi.toReal ≤ ((m : ℝ) + 1) * highA.toReal) ∧
        (∑ k ∈ Finset.range (m + 1), (all.getD k default).vA.toReal ≤ ((m : ℝ) + 1) * devA2.toReal) ∧
        (∀ x y : ℝ,
          (if negSide then 1 - ((m : ℝ) + 1) * s ≤ x ∧ x ≤ 1 - (m : ℝ) * s
           else 1 + (m : ℝ) * s ≤ x ∧ x ≤ 1 + ((m : ℝ) + 1) * s) →
          (if m = 0 then (all.getD 0 default).aB.lo.toReal ≤ y ∧ y ≤ (all.getD 0 default).aB.hi.toReal
           else min ((∑ k ∈ Finset.range m, (all.getD k default).aB.lo.toReal) / m)
                    ((∑ k ∈ Finset.range (m + 1), (all.getD k default).aB.lo.toReal) / (m + 1)) ≤ y ∧
                y ≤ max ((∑ k ∈ Finset.range m, (all.getD k default).aB.hi.toReal) / m)
                        ((∑ k ∈ Finset.range (m + 1), (all.getD k default).aB.hi.toReal) / (m + 1))) →
          lowB.toReal ≤ x * y ∧ x * y ≤ highB.toReal) ∧
        (∀ x v : ℝ,
          (if negSide then 1 - ((m : ℝ) + 1) * s ≤ x ∧ x ≤ 1 - (m : ℝ) * s
           else 1 + (m : ℝ) * s ≤ x ∧ x ≤ 1 + ((m : ℝ) + 1) * s) →
          0 ≤ v →
          (if m = 0 then v ≤ (all.getD 0 default).vB.toReal
           else v ≤ max ((∑ k ∈ Finset.range m, (all.getD k default).vB.toReal) / m)
                        ((∑ k ∈ Finset.range (m + 1), (all.getD k default).vB.toReal) / (m + 1))) →
          0 < x ∧ x ^ 2 * v ≤ devB2.toReal)) := by
  intro rem
  induction rem with
  | nil =>
    intro pref st all _ _ _ _ _ _ _ _ _ _ m hm1 hm2
    dsimp only [all] at hm2; simp only [List.append_nil] at hm2; omega
  | cons b rest ih =>
    intro pref st all hlen hD hW hALo hAHi hVA hBLo hBHi hVB hok
    unfold checkSideLoop at hok; dsimp only at hok
    simp only [Bool.and_eq_true] at hok
    obtain ⟨⟨⟨⟨hokQ, ⟨⟨hokALo, hokAHi⟩, hokVA⟩⟩, ⟨hokBLo, hokBHi⟩⟩, ⟨hokPos, hokVB⟩⟩, hrest⟩ := hok
    have hall_eq : pref ++ b :: rest = (pref ++ [b]) ++ rest := by simp
    have hget_b : all.getD pref.length default = b := by
      simp [all, List.getD_eq_getElem?_getD]
    have hget_lt : ∀ k < pref.length, ((pref ++ [b]) ++ rest).getD k default = all.getD k default := by
      intro k _; rw [← hall_eq]
    -- Establish `st'` invariants for `pref' := pref ++ [b]`:
    set m := st.m
    have hm_eq : m = pref.length := hlen
    have hm1_len : m + 1 = (pref ++ [b]).length := by simp [hm_eq]
    have hget_m : all.getD m default = b := hm_eq ▸ hget_b
    have hD' : (SN.add st.sumD b.D_hi).toReal = ∑ k ∈ Finset.range (m + 1), (((pref ++ [b]) ++ rest).getD k default).D_hi.toReal := by
      rw [← hall_eq, Finset.sum_range_succ, SN.toReal_add, hD, hget_m]
    have hALo' : (SN.add st.sumALo b.aA.lo).toReal = ∑ k ∈ Finset.range (m + 1), (((pref ++ [b]) ++ rest).getD k default).aA.lo.toReal := by
      rw [← hall_eq, Finset.sum_range_succ, SN.toReal_add, hALo, hget_m]
    have hAHi' : (SN.add st.sumAHi b.aA.hi).toReal = ∑ k ∈ Finset.range (m + 1), (((pref ++ [b]) ++ rest).getD k default).aA.hi.toReal := by
      rw [← hall_eq, Finset.sum_range_succ, SN.toReal_add, hAHi, hget_m]
    have hVA' : (SN.add st.sumVA b.vA).toReal = ∑ k ∈ Finset.range (m + 1), (((pref ++ [b]) ++ rest).getD k default).vA.toReal := by
      rw [← hall_eq, Finset.sum_range_succ, SN.toReal_add, hVA, hget_m]
    have hBLo' : (SN.add st.sumBLo b.aB.lo).toReal = ∑ k ∈ Finset.range (m + 1), (((pref ++ [b]) ++ rest).getD k default).aB.lo.toReal := by
      rw [← hall_eq, Finset.sum_range_succ, SN.toReal_add, hBLo, hget_m]
    have hBHi' : (SN.add st.sumBHi b.aB.hi).toReal = ∑ k ∈ Finset.range (m + 1), (((pref ++ [b]) ++ rest).getD k default).aB.hi.toReal := by
      rw [← hall_eq, Finset.sum_range_succ, SN.toReal_add, hBHi, hget_m]
    have hVB' : (SN.add st.sumVB b.vB).toReal = ∑ k ∈ Finset.range (m + 1), (((pref ++ [b]) ++ rest).getD k default).vB.toReal := by
      rw [← hall_eq, Finset.sum_range_succ, SN.toReal_add, hVB, hget_m]
    have hW' : (∑ k ∈ Finset.range (m + 1), ((((m + 1 : ℕ) : ℝ) - k - 1 / 2) * (((pref ++ [b]) ++ rest).getD k default).D_hi.toReal +
        ((k : ℝ) + 1 / 2) * (((pref ++ [b]) ++ rest).getD k default).H_hi.toReal)) ≤
        (SN.add (SN.add st.sumW st.sumD) (SN.add (SN.mulUp halfSN b.D_hi) (SN.mulUp (SN.add (SN.pos (m * S)) halfSN) b.H_hi))).toReal := by
      rw [← hall_eq, Finset.sum_range_succ, hget_m]
      have hsplit : ∑ k ∈ Finset.range m, ((((m + 1 : ℕ) : ℝ) - k - 1 / 2) * (all.getD k default).D_hi.toReal +
          ((k : ℝ) + 1 / 2) * (all.getD k default).H_hi.toReal) =
          (∑ k ∈ Finset.range m, (((m : ℝ) - k - 1 / 2) * (all.getD k default).D_hi.toReal +
            ((k : ℝ) + 1 / 2) * (all.getD k default).H_hi.toReal)) +
          ∑ k ∈ Finset.range m, (all.getD k default).D_hi.toReal := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun k _ => by push_cast; ring
      rw [hsplit, SN.toReal_add, SN.toReal_add, SN.toReal_add]
      have h1 : (0.5 : ℝ) * b.D_hi.toReal ≤ (SN.mulUp halfSN b.D_hi).toReal := by
        rw [← halfSN_eq]; exact SN.le_mulUp halfSN b.D_hi
      have h2 : ((m : ℝ) + 1 / 2) * b.H_hi.toReal ≤ (SN.mulUp (SN.add (SN.pos (m * S)) halfSN) b.H_hi).toReal := by
        have hm_h : (SN.add (SN.pos (m * S)) halfSN).toReal = (m : ℝ) + 1 / 2 := by
          rw [SN.toReal_add, nat_mul_S_toReal, halfSN_eq]; norm_num
        rw [← hm_h]; exact SN.le_mulUp _ b.H_hi
      have h3 : (((m + 1 : ℕ) : ℝ) - (m : ℝ) - 1 / 2) * b.D_hi.toReal = 0.5 * b.D_hi.toReal := by push_cast; ring
      linarith only [hW, hD, h1, h2, h3]
    intro idx hidx_ge hidx_lt
    by_cases hidx_eq : idx = pref.length
    · subst hidx_eq
      rw [← hm_eq]
      -- (1) Quadratic:
      have hQ : ∀ r ∈ Icc 0 step.toReal,
          (step.toReal ^ 2 * ((∑ k ∈ Finset.range m, (((m : ℝ) - k - 1 / 2) * (all.getD k default).D_hi.toReal +
            ((k : ℝ) + 1 / 2) * (all.getD k default).H_hi.toReal)) - K.toReal * (m : ℝ) ^ 2)) +
          (step.toReal * ((∑ k ∈ Finset.range m, (all.getD k default).D_hi.toReal) +
            (m : ℝ) * (all.getD m default).H_hi.toReal - 2 * K.toReal * (m : ℝ))) * r +
          (((all.getD m default).D_hi.toReal + (all.getD m default).H_hi.toReal) / 2 - K.toReal) * r ^ 2 ≤ 0 := by
        refine quadOkB_sound hstep_pos rfl ?_ ?_ ?_ hokQ
        · have hm2 : (SN.pos (m * m * S)).toReal = (m : ℝ) ^ 2 := by
            rw [nat_mul_S_toReal]; push_cast; ring
          have hsub : ((Iv.pt st.sumW).sub ((Iv.pt K).mul (Iv.pt (SN.pos (m * m * S))))).Has
              (st.sumW.toReal - K.toReal * (m : ℝ) ^ 2) :=
            Iv.Has.pt.sub (Iv.Has.pt.mul (hm2 ▸ Iv.Has.pt))
          have h1 : (∑ k ∈ Finset.range m, (((m : ℝ) - k - 1 / 2) * (all.getD k default).D_hi.toReal +
              ((k : ℝ) + 1 / 2) * (all.getD k default).H_hi.toReal)) - K.toReal * (m : ℝ) ^ 2 ≤
              ((Iv.pt st.sumW).sub ((Iv.pt K).mul (Iv.pt (SN.pos (m * m * S))))).hi.toReal :=
            (sub_le_sub_right hW _).trans hsub.2
          have h2 := mul_le_mul_of_nonneg_left h1 (sq_nonneg step.toReal)
          have h3 := ((Iv.Has.pt (a := step)).sq.mul (Iv.Has.pt (a := ((Iv.pt st.sumW).sub ((Iv.pt K).mul (Iv.pt (SN.pos (m * m * S))))).hi))).2
          exact h2.trans h3
        · have hB_le : (∑ k ∈ Finset.range m, (all.getD k default).D_hi.toReal) +
              (m : ℝ) * (all.getD m default).H_hi.toReal - 2 * K.toReal * (m : ℝ) ≤
              ((SN.add st.sumD (SN.mulUp (SN.pos (m * S)) b.H_hi)).sub (SN.mulDn (SN.pos (2 * m * S)) K)).toReal := by
            rw [hget_m, SN.toReal_sub, SN.toReal_add, ← hD]
            have h1 : (m : ℝ) * b.H_hi.toReal ≤ (SN.mulUp (SN.pos (m * S)) b.H_hi).toReal := by
              rw [← nat_mul_S_toReal m]; exact SN.le_mulUp _ _
            have h2 : (SN.mulDn (SN.pos (2 * m * S)) K).toReal ≤ 2 * K.toReal * (m : ℝ) := by
              have h2m : (SN.pos (2 * m * S)).toReal = 2 * (m : ℝ) := by rw [nat_mul_S_toReal]; push_cast; ring
              have := SN.mulDn_le (SN.pos (2 * m * S)) K; rw [h2m] at this; linarith only [this]
            linarith only [h1, h2]
          exact (mul_le_mul_of_nonneg_left hB_le hstep_pos.le).trans ((Iv.Has.pt (a := step)).mul Iv.Has.pt).2
        · rw [hget_m, SN.toReal_sub]
          have h1 : (b.D_hi.toReal + b.H_hi.toReal) / 2 ≤ (SN.mulUp halfSN (SN.add b.D_hi b.H_hi)).toReal := by
            have := SN.le_mulUp halfSN (SN.add b.D_hi b.H_hi)
            rw [halfSN_eq, SN.toReal_add] at this; linarith only [this]
          linarith only [h1]
      -- (2) avgA & sdA prefix bounds:
      have hm1_toReal : (SN.pos ((m + 1) * S)).toReal = (m : ℝ) + 1 := by rw [nat_mul_S_toReal]; push_cast; ring
      have hALo_bd : ((m : ℝ) + 1) * lowA.toReal ≤ ∑ k ∈ Finset.range (m + 1), (all.getD k default).aA.lo.toReal := by
        have h1 := SN.le_mulUp (SN.pos ((m + 1) * S)) lowA
        have h2 := (SN.leB_iff _ _).mp hokALo
        rw [hm1_toReal] at h1; rw [← hall_eq] at hALo'; linarith only [h1, h2, hALo']
      have hAHi_bd : ∑ k ∈ Finset.range (m + 1), (all.getD k default).aA.hi.toReal ≤ ((m : ℝ) + 1) * highA.toReal := by
        have h1 := SN.mulDn_le (SN.pos ((m + 1) * S)) highA
        have h2 := (SN.leB_iff _ _).mp hokAHi
        rw [hm1_toReal] at h1; rw [← hall_eq] at hAHi'; linarith only [h1, h2, hAHi']
      have hVA_bd : ∑ k ∈ Finset.range (m + 1), (all.getD k default).vA.toReal ≤ ((m : ℝ) + 1) * devA2.toReal := by
        have h1 := SN.mulDn_le (SN.pos ((m + 1) * S)) devA2
        have h2 := (SN.leB_iff _ _).mp hokVA
        rw [hm1_toReal] at h1; rw [← hall_eq] at hVA'; linarith only [h1, h2, hVA']
      -- Helper: `one_p_t` encloses `x`:
      have hone_p_t_has : ∀ x : ℝ,
          (if negSide then 1 - ((m : ℝ) + 1) * step.toReal ≤ x ∧ x ≤ 1 - (m : ℝ) * step.toReal
           else 1 + (m : ℝ) * step.toReal ≤ x ∧ x ≤ 1 + ((m : ℝ) + 1) * step.toReal) →
          (if negSide then Iv.one.sub ⟨((Iv.pt (SN.pos (m * S))).mul (Iv.pt step)).lo, ((Iv.pt (SN.pos ((m + 1) * S))).mul (Iv.pt step)).hi⟩
           else Iv.one.add ⟨((Iv.pt (SN.pos (m * S))).mul (Iv.pt step)).lo, ((Iv.pt (SN.pos ((m + 1) * S))).mul (Iv.pt step)).hi⟩).Has x := by
        intro x hx
        have hms : ((Iv.pt (SN.pos (m * S))).mul (Iv.pt step)).Has ((m : ℝ) * step.toReal) :=
          (nat_mul_S_toReal m ▸ Iv.Has.pt).mul Iv.Has.pt
        have hm1s : ((Iv.pt (SN.pos ((m + 1) * S))).mul (Iv.pt step)).Has (((m : ℝ) + 1) * step.toReal) :=
          (hm1_toReal ▸ Iv.Has.pt).mul Iv.Has.pt
        cases negSide
        · simp only [Bool.false_eq_true, ↓reduceIte] at hx ⊢
          have ht_iv : (⟨((Iv.pt (SN.pos (m * S))).mul (Iv.pt step)).lo, ((Iv.pt (SN.pos ((m + 1) * S))).mul (Iv.pt step)).hi⟩ : Iv).Has (x - 1) :=
            ⟨hms.1.trans (by linarith only [hx.1]), le_trans (by linarith only [hx.2]) hm1s.2⟩
          have heq : 1 + (x - 1) = x := by ring
          exact heq ▸ Iv.Has.one.add ht_iv
        · simp only [↓reduceIte] at hx ⊢
          have ht_iv : (⟨((Iv.pt (SN.pos (m * S))).mul (Iv.pt step)).lo, ((Iv.pt (SN.pos ((m + 1) * S))).mul (Iv.pt step)).hi⟩ : Iv).Has (1 - x) :=
            ⟨hms.1.trans (by linarith only [hx.2]), le_trans (by linarith only [hx.1]) hm1s.2⟩
          have heq : 1 - (1 - x) = x := by ring
          exact heq ▸ Iv.Has.one.sub ht_iv
      refine ⟨hQ, hALo_bd, hAHi_bd, hVA_bd, ?_, ?_⟩
      · intro x y hx hy
        have hx_iv := hone_p_t_has x hx
        have hy_iv : (if (m == 0) = true then b.aB
            else ⟨SN.min ((Iv.pt st.sumBLo).divNat m).lo ((Iv.pt (SN.add st.sumBLo b.aB.lo)).divNat (m + 1)).lo,
                  SN.max ((Iv.pt st.sumBHi).divNat m).hi ((Iv.pt (SN.add st.sumBHi b.aB.hi)).divNat (m + 1)).hi⟩).Has y := by
          by_cases hm0 : m = 0
          · simp only [hm0, beq_self_eq_true, ↓reduceIte] at hy ⊢; rw [← hget_m, hm0]; exact hy
          · simp only [hm0, beq_iff_eq, ↓reduceIte] at hy ⊢
            have hm_pos : 0 < m := Nat.pos_of_ne_zero hm0
            have h1 := (Iv.Has.pt (a := st.sumBLo)).divNat hm_pos
            have h2 := (Iv.Has.pt (a := SN.add st.sumBLo b.aB.lo)).divNat (Nat.succ_pos m)
            have h3 := (Iv.Has.pt (a := st.sumBHi)).divNat hm_pos
            have h4 := (Iv.Has.pt (a := SN.add st.sumBHi b.aB.hi)).divNat (Nat.succ_pos m)
            rw [hBLo] at h1; rw [← hall_eq] at hBLo'; rw [hBLo'] at h2
            rw [hBHi] at h3; rw [← hall_eq] at hBHi'; rw [hBHi'] at h4
            push_cast at h2 h4
            exact ⟨by rw [SN.toReal_min]; exact (min_le_min h1.1 h2.1).trans hy.1,
                   by rw [SN.toReal_max]; exact hy.2.trans (max_le_max h3.2 h4.2)⟩
        have hxy := hx_iv.mul hy_iv
        exact ⟨((SN.leB_iff _ _).mp hokBLo).trans hxy.1, hxy.2.trans ((SN.leB_iff _ _).mp hokBHi)⟩
      · intro x v hx hv0 hv
        have hx_iv := hone_p_t_has x hx
        have hx_pos : 0 < x := by
          unfold posOkB at hokPos; simp only [Bool.and_eq_true, Bool.not_eq_true', Nat.blt_eq] at hokPos
          have hlo : (if negSide then Iv.one.sub ⟨((Iv.pt (SN.pos (m * S))).mul (Iv.pt step)).lo, ((Iv.pt (SN.pos ((m + 1) * S))).mul (Iv.pt step)).hi⟩
              else Iv.one.add ⟨((Iv.pt (SN.pos (m * S))).mul (Iv.pt step)).lo, ((Iv.pt (SN.pos ((m + 1) * S))).mul (Iv.pt step)).hi⟩).lo.toReal =
              ((if negSide then Iv.one.sub ⟨((Iv.pt (SN.pos (m * S))).mul (Iv.pt step)).lo, ((Iv.pt (SN.pos ((m + 1) * S))).mul (Iv.pt step)).hi⟩
              else Iv.one.add ⟨((Iv.pt (SN.pos (m * S))).mul (Iv.pt step)).lo, ((Iv.pt (SN.pos ((m + 1) * S))).mul (Iv.pt step)).hi⟩).lo.mag : ℝ) / S := by
            simp [SN.toReal, hokPos.1.1.1]
          exact lt_of_lt_of_le (div_pos (Nat.cast_pos.mpr hokPos.1.1.2) S_pos) (hlo ▸ hx_iv.1)
        have hv_le : v ≤ (if (m == 0) = true then b.vB
            else SN.max ((Iv.pt st.sumVB).divNat m).hi ((Iv.pt (SN.add st.sumVB b.vB)).divNat (m + 1)).hi).toReal := by
          by_cases hm0 : m = 0
          · simp only [hm0, beq_self_eq_true, ↓reduceIte] at hv ⊢; rw [← hget_m, hm0]; exact hv
          · simp only [hm0, beq_iff_eq, ↓reduceIte] at hv ⊢
            have hm_pos : 0 < m := Nat.pos_of_ne_zero hm0
            have h3 := (Iv.Has.pt (a := st.sumVB)).divNat hm_pos
            have h4 := (Iv.Has.pt (a := SN.add st.sumVB b.vB)).divNat (Nat.succ_pos m)
            rw [hVB] at h3; rw [← hall_eq] at hVB'; rw [hVB'] at h4
            push_cast at h4
            rw [SN.toReal_max]; exact hv.trans (max_le_max h3.2 h4.2)
        have hprod := (hx_iv.sq.mul (Iv.Has.pt (a := if (m == 0) = true then b.vB
            else SN.max ((Iv.pt st.sumVB).divNat m).hi ((Iv.pt (SN.add st.sumVB b.vB)).divNat (m + 1)).hi))).2
        exact ⟨hx_pos, (mul_le_mul_of_nonneg_left hv_le (sq_nonneg x)).trans (hprod.trans ((SN.leB_iff _ _).mp hokVB))⟩
    · have hge' : (pref ++ [b]).length ≤ idx := by simp; omega
      have hlt' : idx < ((pref ++ [b]) ++ rest).length := by rw [← hall_eq]; exact hidx_lt
      let st' : SideAcc := {
        m := m + 1
        sumD := SN.add st.sumD b.D_hi
        sumW := SN.add (SN.add st.sumW st.sumD) (SN.add (SN.mulUp halfSN b.D_hi) (SN.mulUp (SN.add (SN.pos (m * S)) halfSN) b.H_hi))
        sumALo := SN.add st.sumALo b.aA.lo
        sumAHi := SN.add st.sumAHi b.aA.hi
        sumVA := SN.add st.sumVA b.vA
        sumBLo := SN.add st.sumBLo b.aB.lo
        sumBHi := SN.add st.sumBHi b.aB.hi
        sumVB := SN.add st.sumVB b.vB }
      have hres := ih (pref ++ [b]) st' hm1_len hD' hW' hALo' hAHi' hVA' hBLo' hBHi' hVB' hrest idx hge' hlt'
      simpa only [← hall_eq] using hres

/-- Variance of any `Small` function is nonnegative. -/
lemma variance_nonneg_small {f : ℝ → ℝ} (hf : Small f) : 0 ≤ Cal.variance f := by
  rw [variance_eq_avg_sq_sub f hf]
  exact integral_nonneg fun _ => sq_nonneg _

set_option maxHeartbeats 600000 in
/-- Soundness of `checkSideOk` for BOTH `negSide = false` (`0 < t ≤ cap`) and `negSide = true` (`-cap ≤ t < 0`)! -/
theorem checkSideOk_sound {negSide : Bool} {step K lowA highA lowB highB devA2 devB2 : SN}
    {bins : List UBinRes} {a b : ℝ → ℝ} {la ra lb rb M cap : ℝ}
    (ha : Arc a la ra) (hb : Arc b lb rb) (hM : 0 < M) (hcap : 0 < cap)
    (hstep_eq : step.toReal = cap / bins.length)
    (hbins : ∀ j < bins.length, ∀ u,
      (if negSide then -(((j : ℝ) + 1) * (cap / bins.length)) ≤ u ∧ u ≤ -((j : ℝ) * (cap / bins.length))
       else (j : ℝ) * (cap / bins.length) ≤ u ∧ u ≤ ((j : ℝ) + 1) * (cap / bins.length)) →
      (bins.getD j default).Holds M a b u)
    (hok : checkSideOk negSide step K lowA highA lowB highB devA2 devB2 bins = true)
    {α β t : ℝ} (ht_side : if negSide then -cap ≤ t ∧ t < 0 else 0 < t ∧ t ≤ cap) :
    0 < 1 + t ∧
    Cal.debit M 0.2 a b t ≤ K.toReal ∧
    avg (HA M 0.2 a b α t) ∈ Icc lowA.toReal highA.toReal ∧
    avg (HB M 0.2 a b β t) ∈ Icc lowB.toReal highB.toReal ∧
    Cal.variance (HA M 0.2 a b α t) ≤ devA2.toReal ∧
    Cal.variance (HB M 0.2 a b β t) ≤ devB2.toReal := by
  unfold checkSideOk at hok
  simp only [Bool.and_eq_true, Bool.not_eq_true', List.isEmpty_eq_false_iff_exists_mem] at hok
  obtain ⟨⟨_, hmem⟩, hloop⟩ := hok
  have hNu : 0 < bins.length := List.length_pos_of_mem hmem
  have hNuR : (0 : ℝ) < bins.length := Nat.cast_pos.mpr hNu
  have hstep_pos : 0 < step.toReal := hstep_eq ▸ div_pos hcap hNuR
  have hex := checkSideLoop_extract (hstep_pos := hstep_pos) bins [] SideAcc.zero
    rfl (by simp [SideAcc.zero, SN.toReal_zero]) (by simp [SideAcc.zero, SN.toReal_zero])
    (by simp [SideAcc.zero, SN.toReal_zero]) (by simp [SideAcc.zero, SN.toReal_zero])
    (by simp [SideAcc.zero, SN.toReal_zero]) (by simp [SideAcc.zero, SN.toReal_zero])
    (by simp [SideAcc.zero, SN.toReal_zero]) (by simp [SideAcc.zero, SN.toReal_zero]) hloop
  simp only [List.nil_append, List.length_nil, zero_le, forall_true_left] at hex
  -- Work in the nonnegative variable `s = |t| ∈ (0, cap]`, `sgn = if negSide then -1 else 1`:
  let s : ℝ := if negSide then -t else t
  have hs0 : 0 < s := by cases negSide <;> simp only [s, ↓reduceIte, Bool.false_eq_true] at ht_side ⊢ <;> linarith
  have hsc : s ≤ cap := by cases negSide <;> simp only [s, ↓reduceIte, Bool.false_eq_true] at ht_side ⊢ <;> linarith
  have ht_ne : t ≠ 0 := by cases negSide <;> simp only [↓reduceIte, Bool.false_eq_true] at ht_side <;> linarith
  -- Locate bin `m < Nu` with `m * step ≤ s ≤ (m + 1) * step`:
  have hNustep : (bins.length : ℝ) * (cap / bins.length) = cap := mul_div_cancel₀ cap hNuR.ne'
  obtain ⟨m, hm_lt, hm1, hm2⟩ : ∃ m < bins.length, (m : ℝ) * (cap / bins.length) ≤ s ∧ s ≤ ((m : ℝ) + 1) * (cap / bins.length) := by
    by_cases htop : s = cap
    · refine ⟨bins.length - 1, Nat.sub_lt hNu zero_lt_one, ?_, ?_⟩
      · have h1 : ((bins.length - 1 : ℕ) : ℝ) + 1 = (bins.length : ℝ) := by rw [Nat.cast_sub hNu, Nat.cast_one]; ring
        nlinarith [div_pos hcap hNuR, hNustep]
      · have h1 : ((bins.length - 1 : ℕ) : ℝ) + 1 = (bins.length : ℝ) := by rw [Nat.cast_sub hNu, Nat.cast_one]; ring
        rw [h1, hNustep, htop]
    · have hs_lt : s < cap := lt_of_le_of_ne hsc htop
      let n := Nat.floor (s / (cap / bins.length))
      have hst : 0 < cap / bins.length := div_pos hcap hNuR
      have hn_lt : n < bins.length := (Nat.floor_lt (div_nonneg hs0.le hst.le)).mpr
        (by rw [div_lt_iff₀ hst, hNustep]; exact hs_lt)
      exact ⟨n, hn_lt, (le_div_iff₀ hst).mp (Nat.floor_le (div_nonneg hs0.le hst.le)),
        (div_le_iff₀ hst).mp (Nat.lt_floor_add_one _).le⟩
  -- For every `v ∈ [0, cap]`, let `uOf v := if negSide then -v else v`:
  let uOf : ℝ → ℝ := fun v => if negSide then -v else v
  have huOf_holds : ∀ j < bins.length, ∀ v ∈ Icc ((j : ℝ) * (cap / bins.length)) (((j : ℝ) + 1) * (cap / bins.length)),
      (bins.getD j default).Holds M a b (uOf v) := fun j hj v hv => by
    apply hbins j hj (uOf v)
    cases negSide <;> simp only [uOf, ↓reduceIte, Bool.false_eq_true] <;> constructor <;> linarith [hv.1, hv.2]
  have h1u_pos : ∀ v ∈ Icc 0 cap, 0 < 1 + uOf v := fun v hv => by
    by_cases hv_top : v = cap
    · have h1 : ((bins.length - 1 : ℕ) : ℝ) + 1 = (bins.length : ℝ) := by rw [Nat.cast_sub hNu, Nat.cast_one]; ring
      refine (huOf_holds (bins.length - 1) (Nat.sub_lt hNu zero_lt_one) v ⟨?_, ?_⟩).2.1
      · nlinarith [div_pos hcap hNuR, hNustep, hv_top]
      · rw [h1, hNustep, hv_top]
    · have hst : 0 < cap / bins.length := div_pos hcap hNuR
      let n := Nat.floor (v / (cap / bins.length))
      have hn_lt : n < bins.length := (Nat.floor_lt (div_nonneg hv.1 hst.le)).mpr
        (by rw [div_lt_iff₀ hst, hNustep]; exact lt_of_le_of_ne hv.2 hv_top)
      exact (huOf_holds n hn_lt v ⟨(le_div_iff₀ hst).mp (Nat.floor_le (div_nonneg hv.1 hst.le)),
        (div_le_iff₀ hst).mp (Nat.lt_floor_add_one _).le⟩).2.1
  have hqt : 0 < 1 + t := by
    have h1 := h1u_pos s ⟨hs0.le, hsc⟩
    cases negSide <;> simp only [uOf, s, ↓reduceIte, Bool.false_eq_true, neg_neg] at h1 ⊢ <;> exact h1
  have h1t_in : if negSide then 1 - ((m : ℝ) + 1) * step.toReal ≤ 1 + t ∧ 1 + t ≤ 1 - (m : ℝ) * step.toReal
      else 1 + (m : ℝ) * step.toReal ≤ 1 + t ∧ 1 + t ≤ 1 + ((m : ℝ) + 1) * step.toReal := by
    rw [hstep_eq]
    cases negSide <;> simp only [s, ↓reduceIte, Bool.false_eq_true] at hm1 hm2 ⊢ <;> constructor <;> linarith
  -- Continuity of `f`, `g`, `M*avg(dGA)`, `avg(dGB)` on `v ∈ [0, cap]`:
  have hcont_uOf : Continuous uOf := by cases negSide <;> simp only [uOf, ↓reduceIte, Bool.false_eq_true] <;> fun_prop
  have hcont_drB : ContinuousOn (fun v => -drBFn M 0.2 a b (uOf v)) (Icc 0 cap) := fun v hv =>
    ((continuousAt_drBFn (c := 0.2) ha hb hM (h1u_pos v hv)).neg.comp hcont_uOf.continuousAt).continuousWithinAt
  have hcont_dGA : ContinuousOn (fun v => M * avg (dGA M 0.2 a b (uOf v))) (Icc 0 cap) := fun v hv =>
    (continuousAt_const.mul ((continuousAt_avg_dGA (c := 0.2) ha hb hM (h1u_pos v hv)).comp hcont_uOf.continuousAt)).continuousWithinAt
  have hcont_GB : ContinuousOn (fun v => avg (GB M 0.2 a b (uOf v))) (Icc 0 cap) := fun v hv =>
    ((hasDerivAt_avg_GB (c := 0.2) ha hb hM (h1u_pos v hv)).continuousAt.comp hcont_uOf.continuousAt).continuousWithinAt
  have hcont_dGB : ContinuousOn (fun v => avg (dGB M 0.2 a b (uOf v))) (Icc 0 cap) := fun v hv =>
    ((continuousAt_avg_dGB (c := 0.2) ha hb hM (h1u_pos v hv)).comp hcont_uOf.continuousAt).continuousWithinAt
  have hcont_g : ContinuousOn (fun v => 0.4 * (M * avg (dGA M 0.2 a b (uOf v)) - avg (GB M 0.2 a b (uOf v)) -
      (1 + uOf v) * avg (dGB M 0.2 a b (uOf v)))) (Icc 0 cap) :=
    continuousOn_const.mul ((hcont_dGA.sub hcont_GB).sub ((continuousOn_const.add hcont_uOf.continuousOn).mul hcont_dGB))
  -- (1) Debit bound:
  have hdebit : Cal.debit M 0.2 a b t ≤ K.toReal := by
    have hrep := debit_eq_weighted_integral (c := 0.2) ha hb hM hqt ht_ne
    have htwo_c : (2 * (0.2 : ℝ)) = 0.4 := by norm_num
    rw [htwo_c] at hrep
    have htsq : 0 < t ^ 2 := sq_pos_of_ne_zero ht_ne
    have hs2 : s ^ 2 = t ^ 2 := by cases negSide <;> simp [s]
    have hint_eq : ∫ u in (0 : ℝ)..t, ((t - u) * (-drBFn M 0.2 a b u) +
          u * (0.4 * (M * avg (dGA M 0.2 a b u) - avg (GB M 0.2 a b u) - (1 + u) * avg (dGB M 0.2 a b u)))) =
        ∫ v in (0 : ℝ)..s, ((s - v) * (-drBFn M 0.2 a b (uOf v)) +
          v * (0.4 * (M * avg (dGA M 0.2 a b (uOf v)) - avg (GB M 0.2 a b (uOf v)) -
            (1 + uOf v) * avg (dGB M 0.2 a b (uOf v))))) := by
      cases negSide
      · rfl
      · simp only [uOf, s, ↓reduceIte]
        have hcomp := intervalIntegral.integral_comp_neg (a := (0 : ℝ)) (b := -t)
          (fun u => ((-t + u) * (-drBFn M 0.2 a b u) + (-u) * (0.4 * (M * avg (dGA M 0.2 a b u) -
            avg (GB M 0.2 a b u) - (1 + u) * avg (dGB M 0.2 a b u)))))
        simp only [neg_zero, neg_neg] at hcomp
        rw [intervalIntegral.integral_symm 0 t] at hcomp
        have hfun : (fun u => -((-t + u) * (-drBFn M 0.2 a b u) + (-u) * (0.4 * (M * avg (dGA M 0.2 a b u) -
            avg (GB M 0.2 a b u) - (1 + u) * avg (dGB M 0.2 a b u))))) =
            fun u => (t - u) * (-drBFn M 0.2 a b u) + u * (0.4 * (M * avg (dGA M 0.2 a b u) -
              avg (GB M 0.2 a b u) - (1 + u) * avg (dGB M 0.2 a b u))) := by ext u; ring
        have hfun2 : (fun v => (-t + -v) * (-drBFn M 0.2 a b (-v)) + v * (0.4 * (M * avg (dGA M 0.2 a b (-v)) -
            avg (GB M 0.2 a b (-v)) - (1 + -v) * avg (dGB M 0.2 a b (-v))))) =
            fun v => (-t - v) * (-drBFn M 0.2 a b (-v)) + v * (0.4 * (M * avg (dGA M 0.2 a b (-v)) -
              avg (GB M 0.2 a b (-v)) - (1 + -v) * avg (dGB M 0.2 a b (-v)))) := by ext v; ring
        rw [hfun2] at hcomp
        rw [← hfun, intervalIntegral.integral_neg]
        linarith only [hcomp]
    have hbd := debit_bin_bound hNu hcap (fun k => (bins.getD k default).D_hi.toReal)
      (fun k => (bins.getD k default).H_hi.toReal) hcont_drB hcont_g
      (fun j hj v hv => (huOf_holds j hj v hv).2.2.1)
      (fun j hj v hv => (huOf_holds j hj v hv).2.2.2.1)
      (fun k hk => by
        have hqk := (hex k hk).1
        rw [hstep_eq] at hqk
        refine ⟨by simpa using hqk 0 ⟨le_rfl, (div_pos hcap hNuR).le⟩,
                by simpa using hqk (cap / bins.length) ⟨(div_pos hcap hNuR).le, le_rfl⟩, ?_⟩
        intro hC hB hBh
        dsimp only at hC hB hBh ⊢
        set A := (cap / bins.length) ^ 2 * ((∑ j ∈ Finset.range k, (((k : ℝ) - j - 1 / 2) * (bins.getD j default).D_hi.toReal +
          ((j : ℝ) + 1 / 2) * (bins.getD j default).H_hi.toReal)) - K.toReal * (k : ℝ) ^ 2)
        set B := (cap / bins.length) * ((∑ j ∈ Finset.range k, (bins.getD j default).D_hi.toReal) +
          (k : ℝ) * (bins.getD k default).H_hi.toReal - 2 * K.toReal * (k : ℝ))
        set C := ((bins.getD k default).D_hi.toReal + (bins.getD k default).H_hi.toReal) / 2 - K.toReal
        set r_star := -B / (2 * C)
        have hC' : C < 0 := hC
        have hB' : 0 < B := hB
        have hBh' : B + 2 * C * (cap / bins.length) < 0 := hBh
        have hr0 : 0 ≤ r_star := div_nonneg_of_nonpos (by linarith only [hB']) (by linarith only [hC'])
        have hrh : r_star ≤ cap / bins.length := by
          dsimp only [r_star]; rw [div_le_iff_of_neg (by linarith only [hC'])]; linarith only [hBh']
        have hval : A + B * r_star + C * r_star ^ 2 ≤ 0 := hqk r_star ⟨hr0, hrh⟩
        have hident : (-4 * C) * (A + B * r_star + C * r_star ^ 2) = B ^ 2 - 4 * A * C := by
          dsimp only [r_star]; field_simp [hC'.ne]; ring
        have hnp : (-4 * C) * (A + B * r_star + C * r_star ^ 2) ≤ 0 :=
          mul_nonpos_of_nonneg_of_nonpos (by linarith only [hC']) hval
        change B ^ 2 ≤ 4 * A * C
        linarith only [hident, hnp])
      hs0 hsc
    rw [← hs2] at hrep
    nlinarith [hrep, hint_eq, hbd, sq_pos_of_pos hs0]
  -- (2) avg(HA):
  have havgA : avg (HA M 0.2 a b α t) ∈ Icc lowA.toReal highA.toReal := by
    have hrep := avg_HA_eq_integral (c := 0.2) (α := α) ha hb hM hqt ht_ne
    have heq : (1 / t) * ∫ u in (0 : ℝ)..t, M * avg (dGA M 0.2 a b u) =
        (1 / s) * ∫ v in (0 : ℝ)..s, M * avg (dGA M 0.2 a b (uOf v)) := by
      cases negSide
      · rfl
      · simp only [uOf, s, ↓reduceIte]
        have hcomp := intervalIntegral.integral_comp_neg (a := (0 : ℝ)) (b := -t) (fun u => M * avg (dGA M 0.2 a b u))
        simp only [neg_zero, neg_neg] at hcomp
        rw [intervalIntegral.integral_symm 0 t] at hcomp
        rw [hcomp]; field_simp [ht_ne]
    rw [hrep, heq]
    refine ⟨avg_bin_lower hNu hcap (fun k => (bins.getD k default).aA.lo.toReal) hcont_dGA
        (fun j hj v hv => (huOf_holds j hj v hv).2.2.2.2.1.1)
        (fun k hk1 hk2 => by
          have hk' := (hex (k - 1) (by omega)).2.1
          have hk_eq : k - 1 + 1 = k := by omega
          have hk_R : ((k - 1 : ℕ) : ℝ) + 1 = (k : ℝ) := by exact_mod_cast hk_eq
          rw [hk_eq, hk_R] at hk'; exact hk')
        hs0 hsc,
      avg_bin_upper hNu hcap (fun k => (bins.getD k default).aA.hi.toReal) hcont_dGA
        (fun j hj v hv => (huOf_holds j hj v hv).2.2.2.2.1.2)
        (fun k hk1 hk2 => by
          have hk' := (hex (k - 1) (by omega)).2.2.1
          have hk_eq : k - 1 + 1 = k := by omega
          have hk_R : ((k - 1 : ℕ) : ℝ) + 1 = (k : ℝ) := by exact_mod_cast hk_eq
          rw [hk_eq, hk_R] at hk'; exact hk')
        hs0 hsc⟩
  -- (3) avg(HB):
  have havgB : avg (HB M 0.2 a b β t) ∈ Icc lowB.toReal highB.toReal := by
    have hrep := avg_HB_eq_integral (c := 0.2) (β := β) ha hb hM hqt ht_ne
    have heq : ((1 + t) / t) * ∫ u in (0 : ℝ)..t, avg (dGB M 0.2 a b u) =
        (1 + t) * ((1 / s) * ∫ v in (0 : ℝ)..s, avg (dGB M 0.2 a b (uOf v))) := by
      cases negSide
      · simp only [uOf, s, Bool.false_eq_true, ↓reduceIte]; ring
      · simp only [uOf, s, ↓reduceIte]
        have hcomp := intervalIntegral.integral_comp_neg (a := (0 : ℝ)) (b := -t) (fun u => avg (dGB M 0.2 a b u))
        simp only [neg_zero, neg_neg] at hcomp
        rw [intervalIntegral.integral_symm 0 t] at hcomp
        rw [hcomp]; field_simp [ht_ne]
    rw [hrep, heq]
    have hbin := bin_avg_bounds hNu hcap hm_lt (fun k => (bins.getD k default).aB.lo.toReal)
      (fun k => (bins.getD k default).aB.hi.toReal) hcont_dGB
      (fun j hj v hv => (huOf_holds j hj v hv).2.2.2.2.2.1) hs0 hm1 hm2
    refine (hex m hm_lt).2.2.2.2.1 (1 + t) ((1 / s) * ∫ v in (0 : ℝ)..s, avg (dGB M 0.2 a b (uOf v))) h1t_in ?_
    by_cases hm0 : m = 0
    · subst hm0; simp only [↓reduceIte] at hbin ⊢
      exact ⟨hbin.1 _ le_rfl, hbin.2 _ le_rfl⟩
    · simp only [hm0, ↓reduceIte] at hbin ⊢
      have hm_pos : (0 : ℝ) < m := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hm0)
      have hm1_pos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
      refine ⟨hbin.1 _ ⟨?_, ?_⟩, hbin.2 _ ⟨?_, ?_⟩⟩
      · exact (mul_le_mul_of_nonneg_left (min_le_left _ _) hm_pos.le).trans_eq (mul_div_cancel₀ _ hm_pos.ne')
      · exact (mul_le_mul_of_nonneg_left (min_le_right _ _) hm1_pos.le).trans_eq (mul_div_cancel₀ _ hm1_pos.ne')
      · exact (mul_div_cancel₀ _ hm_pos.ne').symm.trans_le (mul_le_mul_of_nonneg_left (le_max_left _ _) hm_pos.le)
      · exact (mul_div_cancel₀ _ hm1_pos.ne').symm.trans_le (mul_le_mul_of_nonneg_left (le_max_right _ _) hm1_pos.le)
  -- Helper for variance integral on `min 0 t .. max 0 t`:
  have hvar_int_le : ∀ (V : ℝ → ℝ) (U : ℕ → ℝ),
      (∀ v ∈ Icc 0 cap, 0 ≤ V (uOf v)) →
      (∀ j < bins.length, ∀ v ∈ Icc ((j : ℝ) * (cap / bins.length)) (((j : ℝ) + 1) * (cap / bins.length)), V (uOf v) ≤ U j) →
      (1 / |t|) * ∫ u in (min 0 t)..(max 0 t), V u ≤
        (1 / s) * ((cap / bins.length) * (∑ k ∈ Finset.range m, U k) + (s - (m : ℝ) * (cap / bins.length)) * U m) := by
    intro V U hVnn hVU
    have habs_t : |t| = s := by
      cases negSide
      · simp only [s, Bool.false_eq_true, ↓reduceIte] at ht_side ⊢; exact abs_of_pos ht_side.1
      · simp only [s, ↓reduceIte] at ht_side ⊢; exact abs_of_neg ht_side.2
    have hV_eq : (∫ u in (min 0 t)..(max 0 t), V u) = ∫ v in (0 : ℝ)..s, V (uOf v) := by
      cases negSide
      · simp only [uOf, s, Bool.false_eq_true, ↓reduceIte] at ht_side ⊢
        rw [min_eq_left ht_side.1.le, max_eq_right ht_side.1.le]
      · simp only [uOf, s, ↓reduceIte] at ht_side ⊢
        rw [min_eq_right ht_side.2.le, max_eq_left ht_side.2.le]
        have hcomp := intervalIntegral.integral_comp_neg (a := (0 : ℝ)) (b := -t) V
        simp only [neg_zero, neg_neg] at hcomp; exact hcomp.symm
    rw [habs_t, hV_eq]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    -- Step function dominates `V (uOf v)` on `[0, s]`:
    let stp : ℝ := cap / bins.length
    have hstp : 0 < stp := div_pos hcap hNuR
    by_cases hVint : IntervalIntegrable (fun v => V (uOf v)) volume 0 s
    · have hpart : ∀ a' b' c', 0 ≤ a' → a' ≤ b' → b' ≤ s →
          (∀ v ∈ Icc a' b', V (uOf v) ≤ c') →
          ∫ v in a'..b', V (uOf v) ≤ (b' - a') * c' := fun a' b' c' ha' hab' hbs' hbd => by
        have h1 := intervalIntegral.integral_mono_on hab'
          (hVint.mono_set (uIcc_subset_uIcc (by rw [uIcc_of_le hs0.le]; exact ⟨ha', hab'.trans hbs'⟩)
            (by rw [uIcc_of_le hs0.le]; exact ⟨ha'.trans hab', hbs'⟩)))
          intervalIntegrable_const hbd
        rwa [intervalIntegral.integral_const, smul_eq_mul] at h1
      have hsplit : ∀ n ≤ m, ∫ v in (0 : ℝ)..((n : ℝ) * stp), V (uOf v) =
          ∑ k ∈ Finset.range n, ∫ v in ((k : ℝ) * stp)..(((k : ℝ) + 1) * stp), V (uOf v) := by
        intro n; induction n with
        | zero => intro _; simp
        | succ n ih =>
          intro hn
          rw [Finset.sum_range_succ, ← ih (Nat.le_of_succ_le hn)]
          have h1 : (0 : ℝ) ≤ (n : ℝ) * stp := by positivity
          have h2 : (n : ℝ) * stp ≤ ((n + 1 : ℕ) : ℝ) * stp := by push_cast; linarith
          have h3 : ((n + 1 : ℕ) : ℝ) * stp ≤ s := (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hn) hstp.le).trans hm1
          have hi1 := hVint.mono_set (uIcc_subset_uIcc (by rw [uIcc_of_le hs0.le]; exact ⟨le_rfl, hs0.le⟩)
            (by rw [uIcc_of_le hs0.le]; exact ⟨h1, h2.trans h3⟩))
          have hi2 := hVint.mono_set (uIcc_subset_uIcc (by rw [uIcc_of_le hs0.le]; exact ⟨h1, h2.trans h3⟩)
            (by rw [uIcc_of_le hs0.le]; exact ⟨h1.trans h2, h3⟩))
          have := intervalIntegral.integral_add_adjacent_intervals hi1 hi2
          push_cast at this ⊢; exact this.symm
      have htot : ∫ v in (0 : ℝ)..s, V (uOf v) =
          (∑ k ∈ Finset.range m, ∫ v in ((k : ℝ) * stp)..(((k : ℝ) + 1) * stp), V (uOf v)) +
          ∫ v in ((m : ℝ) * stp)..s, V (uOf v) := by
        rw [← hsplit m le_rfl]
        have hi1 := hVint.mono_set (uIcc_subset_uIcc (by rw [uIcc_of_le hs0.le]; exact ⟨le_rfl, hs0.le⟩)
          (by rw [uIcc_of_le hs0.le]; exact ⟨by positivity, hm1⟩))
        have hi2 := hVint.mono_set (uIcc_subset_uIcc (by rw [uIcc_of_le hs0.le]; exact ⟨by positivity, hm1⟩)
          (by rw [uIcc_of_le hs0.le]; exact ⟨hs0.le, le_rfl⟩))
        exact (intervalIntegral.integral_add_adjacent_intervals hi1 hi2).symm
      rw [htot]
      have h1 : ∑ k ∈ Finset.range m, ∫ v in ((k : ℝ) * stp)..(((k : ℝ) + 1) * stp), V (uOf v) ≤
          stp * ∑ k ∈ Finset.range m, U k := by
        rw [Finset.mul_sum]; refine Finset.sum_le_sum fun k hk => ?_
        have hkm := Finset.mem_range.mp hk
        have hle_s : ((k : ℝ) + 1) * stp ≤ s := by
          have : ((k + 1 : ℕ) : ℝ) ≤ m := Nat.cast_le.mpr hkm; push_cast at this
          exact (mul_le_mul_of_nonneg_right this hstp.le).trans hm1
        have hp := hpart ((k : ℝ) * stp) (((k : ℝ) + 1) * stp) (U k) (by positivity) (by linarith) hle_s
          (hVU k (lt_trans hkm hm_lt))
        linarith only [hp, show (((k : ℝ) + 1) * stp - (k : ℝ) * stp) * U k = stp * U k by ring]
      have h2 := hpart ((m : ℝ) * stp) s (U m) (by positivity) hm1 le_rfl
        (fun v hv => hVU m hm_lt v ⟨hv.1, hv.2.trans hm2⟩)
      linarith only [h1, h2]
    · rw [intervalIntegral.integral_undef hVint]
      have hUnn : ∀ k < bins.length, 0 ≤ U k := fun k hk =>
        (hVnn ((k : ℝ) * stp) ⟨by positivity, by
          have hk' : (k : ℝ) ≤ bins.length := Nat.cast_le.mpr hk.le
          calc (k : ℝ) * stp ≤ (bins.length : ℝ) * stp := mul_le_mul_of_nonneg_right hk' hstp.le
            _ = cap := hNustep⟩).trans (hVU k hk ((k : ℝ) * stp) ⟨le_rfl, by linarith⟩)
      exact add_nonneg (mul_nonneg hstp.le (Finset.sum_nonneg fun k hk => hUnn k (lt_trans (Finset.mem_range.mp hk) hm_lt)))
        (mul_nonneg (sub_nonneg.mpr hm1) (hUnn m hm_lt))
  -- (4) variance(HA):
  have hvarA : Cal.variance (HA M 0.2 a b α t) ≤ devA2.toReal := by
    have h1 := variance_HA_le_integral (c := 0.2) (α := α) ha hb hM hqt ht_ne
    have h2 := hvar_int_le (fun u => Cal.variance (fun s => M * dGA M 0.2 a b u s))
      (fun k => (bins.getD k default).vA.toReal)
      (fun v hv => variance_nonneg_small ((small_const M).mul (small_dGA ha hb hM (h1u_pos v hv))))
      (fun j hj v hv => (huOf_holds j hj v hv).2.2.2.2.2.2.1)
    -- Wait: linear combination of prefix bounds `∑_{k<m} vA ≤ m * devA2` and `∑_{k<m+1} vA ≤ (m+1) * devA2`:
    have h3 : (1 / s) * ((cap / bins.length) * (∑ k ∈ Finset.range m, (bins.getD k default).vA.toReal) +
        (s - (m : ℝ) * (cap / bins.length)) * (bins.getD m default).vA.toReal) ≤ devA2.toReal := by
      let stp := cap / bins.length
      have hstp : 0 < stp := div_pos hcap hNuR
      let r := s - (m : ℝ) * stp
      have hr0 : 0 ≤ r := sub_nonneg.mpr hm1
      have hrh : r ≤ stp := by dsimp only [r, stp]; linarith
      have hs_eq : s = (m : ℝ) * stp + r := by dsimp only [r, stp]; ring
      rw [one_div, inv_mul_le_iff₀ hs0]
      have hB1 : (∑ k ∈ Finset.range m, (bins.getD k default).vA.toReal) + (bins.getD m default).vA.toReal ≤ ((m : ℝ) + 1) * devA2.toReal := by
        rw [← Finset.sum_range_succ]; exact (hex m hm_lt).2.2.2.1
      have hB0 : ∑ k ∈ Finset.range m, (bins.getD k default).vA.toReal ≤ (m : ℝ) * devA2.toReal := by
        by_cases hm0 : m = 0
        · subst hm0; simp
        · have hk' := (hex (m - 1) (by omega)).2.2.2.1
          have hm_eq : m - 1 + 1 = m := by omega
          have hm_R : ((m - 1 : ℕ) : ℝ) + 1 = (m : ℝ) := by exact_mod_cast hm_eq
          rw [hm_eq, hm_R] at hk'; exact hk'
      have hmul : stp * (stp * (∑ k ∈ Finset.range m, (bins.getD k default).vA.toReal) + r * (bins.getD m default).vA.toReal - s * devA2.toReal) =
          (stp - r) * (stp * ((∑ k ∈ Finset.range m, (bins.getD k default).vA.toReal) - (m : ℝ) * devA2.toReal)) +
          r * (stp * ((∑ k ∈ Finset.range m, (bins.getD k default).vA.toReal) + (bins.getD m default).vA.toReal - ((m : ℝ) + 1) * devA2.toReal)) := by
        rw [hs_eq]; ring
      have ha' := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hrh) (mul_nonpos_of_nonneg_of_nonpos hstp.le (sub_nonpos.mpr hB0))
      have hb' := mul_nonpos_of_nonneg_of_nonpos hr0 (mul_nonpos_of_nonneg_of_nonpos hstp.le (sub_nonpos.mpr hB1))
      change stp * (∑ k ∈ Finset.range m, (bins.getD k default).vA.toReal) + r * (bins.getD m default).vA.toReal ≤ s * devA2.toReal
      nlinarith [hmul, ha', hb', hstp]
    exact h1.trans (h2.trans h3)
  -- (5) variance(HB):
  have hvarB : Cal.variance (HB M 0.2 a b β t) ≤ devB2.toReal := by
    have h1 := variance_HB_le_integral (c := 0.2) (β := β) ha hb hM hqt ht_ne
    have h1' : Cal.variance (HB M 0.2 a b β t) ≤ (1 + t) ^ 2 * ((1 / |t|) * ∫ u in (min 0 t)..(max 0 t), Cal.variance (dGB M 0.2 a b u)) := by
      have : ((1 + t) ^ 2 / |t|) * ∫ u in (min 0 t)..(max 0 t), Cal.variance (dGB M 0.2 a b u) =
          (1 + t) ^ 2 * ((1 / |t|) * ∫ u in (min 0 t)..(max 0 t), Cal.variance (dGB M 0.2 a b u)) := by ring
      linarith only [h1, this]
    have h2 := hvar_int_le (fun u => Cal.variance (dGB M 0.2 a b u))
      (fun k => (bins.getD k default).vB.toReal)
      (fun v hv => variance_nonneg_small (small_dGB ha hb hM (h1u_pos v hv)))
      (fun j hj v hv => (huOf_holds j hj v hv).2.2.2.2.2.2.2)
    let V_avg := (1 / s) * ((cap / bins.length) * (∑ k ∈ Finset.range m, (bins.getD k default).vB.toReal) +
      (s - (m : ℝ) * (cap / bins.length)) * (bins.getD m default).vB.toReal)
    have hV_nn : 0 ≤ V_avg := by
      have hUnn : ∀ k < bins.length, 0 ≤ (bins.getD k default).vB.toReal := fun k hk =>
        (variance_nonneg_small (small_dGB ha hb hM (h1u_pos ((k : ℝ) * (cap / bins.length)) ⟨by positivity, by
          have hk' : (k : ℝ) ≤ bins.length := Nat.cast_le.mpr hk.le
          calc (k : ℝ) * (cap / bins.length) ≤ (bins.length : ℝ) * (cap / bins.length) :=
                mul_le_mul_of_nonneg_right hk' (div_pos hcap hNuR).le
            _ = cap := hNustep⟩))).trans
          (huOf_holds k hk _ ⟨le_rfl, by linarith [div_pos hcap hNuR]⟩).2.2.2.2.2.2.2
      exact mul_nonneg (by positivity) (add_nonneg (mul_nonneg (div_pos hcap hNuR).le
        (Finset.sum_nonneg fun k hk => hUnn k (lt_trans (Finset.mem_range.mp hk) hm_lt)))
        (mul_nonneg (sub_nonneg.mpr hm1) (hUnn m hm_lt)))
    have hV_bd : if m = 0 then V_avg ≤ (bins.getD 0 default).vB.toReal
        else V_avg ≤ max ((∑ k ∈ Finset.range m, (bins.getD k default).vB.toReal) / m)
                         ((∑ k ∈ Finset.range (m + 1), (bins.getD k default).vB.toReal) / (m + 1)) := by
      let stp := cap / bins.length
      have hstp : 0 < stp := div_pos hcap hNuR
      let r := s - (m : ℝ) * stp
      have hr0 : 0 ≤ r := sub_nonneg.mpr hm1
      have hrh : r ≤ stp := by dsimp only [r, stp]; linarith
      have hs_eq : s = (m : ℝ) * stp + r := by dsimp only [r, stp]; ring
      by_cases hm0 : m = 0
      · subst hm0; simp only [↓reduceIte, V_avg, Finset.range_zero, Finset.sum_empty, mul_zero,
          zero_add, Nat.cast_zero, zero_mul, sub_zero]
        rw [one_div, inv_mul_cancel_left₀ hs0.ne']
      · simp only [hm0, ↓reduceIte]
        set hi := max ((∑ k ∈ Finset.range m, (bins.getD k default).vB.toReal) / m)
                      ((∑ k ∈ Finset.range (m + 1), (bins.getD k default).vB.toReal) / (m + 1))
        have hm_pos : (0 : ℝ) < m := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hm0)
        have hm1_pos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
        have hB0 : ∑ k ∈ Finset.range m, (bins.getD k default).vB.toReal ≤ (m : ℝ) * hi :=
          (mul_div_cancel₀ _ hm_pos.ne').symm.trans_le (mul_le_mul_of_nonneg_left (le_max_left _ _) hm_pos.le)
        have hB1 : (∑ k ∈ Finset.range m, (bins.getD k default).vB.toReal) + (bins.getD m default).vB.toReal ≤ ((m : ℝ) + 1) * hi := by
          rw [← Finset.sum_range_succ]
          exact (mul_div_cancel₀ _ hm1_pos.ne').symm.trans_le (mul_le_mul_of_nonneg_left (le_max_right _ _) hm1_pos.le)
        dsimp only [V_avg]; rw [one_div, inv_mul_le_iff₀ hs0]
        have hmul : stp * (stp * (∑ k ∈ Finset.range m, (bins.getD k default).vB.toReal) + r * (bins.getD m default).vB.toReal - s * hi) =
            (stp - r) * (stp * ((∑ k ∈ Finset.range m, (bins.getD k default).vB.toReal) - (m : ℝ) * hi)) +
            r * (stp * ((∑ k ∈ Finset.range m, (bins.getD k default).vB.toReal) + (bins.getD m default).vB.toReal - ((m : ℝ) + 1) * hi)) := by
          rw [hs_eq]; ring
        have ha' := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hrh) (mul_nonpos_of_nonneg_of_nonpos hstp.le (sub_nonpos.mpr hB0))
        have hb' := mul_nonpos_of_nonneg_of_nonpos hr0 (mul_nonpos_of_nonneg_of_nonpos hstp.le (sub_nonpos.mpr hB1))
        change stp * (∑ k ∈ Finset.range m, (bins.getD k default).vB.toReal) + r * (bins.getD m default).vB.toReal ≤ s * hi
        nlinarith [hmul, ha', hb', hstp]
    have hres := ((hex m hm_lt).2.2.2.2.2 (1 + t) V_avg h1t_in hV_nn hV_bd).2
    exact (h1'.trans (mul_le_mul_of_nonneg_left h2 (sq_nonneg (1 + t)))).trans hres
  exact ⟨hqt, hdebit, havgA, havgB, hvarA, hvarB⟩

/-! ### Section 4: `t = 0` + Shift Invariance + Reflection Reduction for `Cal.Link.Test` -/

/-- Reduce all 5 integral fields of a positive-side pair `(a, b)` (after common shift `δ`)
from `checkSideOk` on `negSide = false` and `negSide = true`! -/
theorem pair_bounds_of_sides {a b : ℝ → ℝ} {la ra lb rb M δ : ℝ} {rb_box : RateBox}
    {stepP stepN K lowA highA lowB highB devA2 devB2 : SN} {binsP binsN : List UBinRes}
    (ha : Arc a la ra) (hb : Arc b lb rb) (hM : 0 < M)
    (hcap : 0 < rb_box.cap)
    (hK_nn : 0 ≤ rb_box.K) (hA_ord : rb_box.lowA ≤ rb_box.highA) (hB_ord : rb_box.lowB ≤ rb_box.highB)
    (hdA_nn : 0 ≤ rb_box.devA) (hdB_nn : 0 ≤ rb_box.devB)
    (hK : K.toReal ≤ rb_box.K)
    (hlA : rb_box.lowA ≤ lowA.toReal) (hhA : highA.toReal ≤ rb_box.highA)
    (hlB : rb_box.lowB ≤ lowB.toReal) (hhB : highB.toReal ≤ rb_box.highB)
    (hdA : devA2.toReal ≤ rb_box.devA ^ 2) (hdB : devB2.toReal ≤ rb_box.devB ^ 2)
    (hstepP : stepP.toReal = rb_box.cap / binsP.length)
    (hstepN : stepN.toReal = rb_box.cap / binsN.length)
    (hbinsP : ∀ j < binsP.length, ∀ u,
      (j : ℝ) * (rb_box.cap / binsP.length) ≤ u ∧ u ≤ ((j : ℝ) + 1) * (rb_box.cap / binsP.length) →
      (binsP.getD j default).Holds M (shift a (-δ)) (shift b (-δ)) u)
    (hbinsN : ∀ j < binsN.length, ∀ u,
      -(((j : ℝ) + 1) * (rb_box.cap / binsN.length)) ≤ u ∧ u ≤ -((j : ℝ) * (rb_box.cap / binsN.length)) →
      (binsN.getD j default).Holds M (shift a (-δ)) (shift b (-δ)) u)
    (hokP : checkSideOk false stepP K lowA highA lowB highB devA2 devB2 binsP = true)
    (hokN : checkSideOk true  stepN K lowA highA lowB highB devA2 devB2 binsN = true)
    {t : ℝ} (ht_cap : |t| ≤ rb_box.cap) :
    Cal.debit M 0.2 a b t ≤ rb_box.K ∧
    avg (HA M 0.2 a b rb_box.lowA t) ∈ Icc rb_box.lowA rb_box.highA ∧
    avg (HB M 0.2 a b rb_box.lowB t) ∈ Icc rb_box.lowB rb_box.highB ∧
    sd (HA M 0.2 a b rb_box.lowA t) ≤ rb_box.devA ∧
    sd (HB M 0.2 a b rb_box.lowB t) ≤ rb_box.devB := by
  have ha' := ha.shifted (-δ)
  have hb' := hb.shifted (-δ)
  have hsd_of : ∀ {f : ℝ → ℝ} {d : ℝ}, 0 ≤ d → Cal.variance f ≤ d ^ 2 → sd f ≤ d := fun {f d} hd hv => by
    unfold sd; rw [← Real.sqrt_sq hd]; exact Real.sqrt_le_sqrt hv
  rcases lt_trichotomy t 0 with ht_neg | rfl | ht_pos
  · have hside := checkSideOk_sound (negSide := true) ha' hb' hM hcap hstepN
      (fun j hj u hu => hbinsN j hj u (by simpa using hu)) hokN
      (α := rb_box.lowA) (β := rb_box.lowB) ⟨by linarith [(abs_le.mp ht_cap).1], ht_neg⟩
    obtain ⟨hqt, hd, hA, hB, hvA, hvB⟩ := hside
    rw [← debit_shift_both ha hb hM hqt (-δ), ← HA_shift_both ha hb hM hqt (-δ),
        ← HB_shift_both ha hb hM hqt (-δ)]
    exact ⟨hd.trans hK, ⟨hlA.trans hA.1, hA.2.trans hhA⟩, ⟨hlB.trans hB.1, hB.2.trans hhB⟩,
      hsd_of hdA_nn (hvA.trans hdA), hsd_of hdB_nn (hvB.trans hdB)⟩
  · -- `t = 0`: debit = 0, HA = const lowA, HB = const lowB!
    have hd0 : Cal.debit M 0.2 a b 0 = 0 := by unfold Cal.debit; simp
    have hHA0 : HA M 0.2 a b rb_box.lowA 0 = fun _ => rb_box.lowA := by ext s; simp [HA, change]
    have hHB0 : HB M 0.2 a b rb_box.lowB 0 = fun _ => rb_box.lowB := by ext s; simp [HB, change]
    have hsd_const : ∀ c : ℝ, sd (fun _ => c) = 0 := fun c => by
      unfold sd Cal.variance; rw [avg_const, avg_const]; simp
    rw [hd0, hHA0, hHB0, avg_const, avg_const, hsd_const, hsd_const]
    exact ⟨hK_nn, ⟨le_rfl, hA_ord⟩, ⟨le_rfl, hB_ord⟩, hdA_nn, hdB_nn⟩
  · have hside := checkSideOk_sound (negSide := false) ha' hb' hM hcap hstepP
      (fun j hj u hu => hbinsP j hj u (by simpa using hu)) hokP
      (α := rb_box.lowA) (β := rb_box.lowB) ⟨ht_pos, (abs_le.mp ht_cap).2⟩
    obtain ⟨hqt, hd, hA, hB, hvA, hvB⟩ := hside
    rw [← debit_shift_both ha hb hM hqt (-δ), ← HA_shift_both ha hb hM hqt (-δ),
        ← HB_shift_both ha hb hM hqt (-δ)]
    exact ⟨hd.trans hK, ⟨hlA.trans hA.1, hA.2.trans hhA⟩, ⟨hlB.trans hB.1, hB.2.trans hhB⟩,
      hsd_of hdA_nn (hvA.trans hdA), hsd_of hdB_nn (hvB.trans hdB)⟩

/-- Direct reduction of all 5 integral fields of `J : Link` when `J.rev = false`. -/
theorem link_fields_of_pos (J : Link) (hrev : J.rev = false)
    (h : Cal.debit J.M 0.2 J.A.P.signal J.B.P.signal J.t ≤ J.rates.K ∧
      avg (HA J.M 0.2 J.A.P.signal J.B.P.signal J.rates.lowA J.t) ∈ Icc J.rates.lowA J.rates.highA ∧
      avg (HB J.M 0.2 J.A.P.signal J.B.P.signal J.rates.lowB J.t) ∈ Icc J.rates.lowB J.rates.highB ∧
      sd (HA J.M 0.2 J.A.P.signal J.B.P.signal J.rates.lowA J.t) ≤ J.rates.devA ∧
      sd (HB J.M 0.2 J.A.P.signal J.B.P.signal J.rates.lowB J.t) ≤ J.rates.devB) :
    Cal.debit J.M J.c J.A.P.signal J.B.P.signal J.t ≤ J.rates.K ∧
    J.sign * avg J.hA ∈ Icc J.rates.lowA J.rates.highA ∧
    J.sign * avg J.hB ∈ Icc J.rates.lowB J.rates.highB ∧
    sd J.hA ≤ J.rates.devA ∧
    sd J.hB ≤ J.rates.devB := by
  have hs : J.sign = 1 := by simp [Link.sign, hrev]
  have hc : J.c = 0.2 := by simp [Link.c, hs]
  have hhA : J.hA = HA J.M 0.2 J.A.P.signal J.B.P.signal J.rates.lowA J.t := by
    unfold Link.hA; rw [hc, hs, one_mul]
  have hhB : J.hB = HB J.M 0.2 J.A.P.signal J.B.P.signal J.rates.lowB J.t := by
    unfold Link.hB; rw [hc, hs, one_mul]
  rw [hc, hs, one_mul, one_mul, hhA, hhB]; exact h

/-- Direct reduction of all 5 integral fields of `J : Link` when `J.rev = true`,
via reflection onto the positive-side pair `(CA, CB)`. -/
theorem link_fields_of_rev (J : Link) (hrev : J.rev = true) {CA CB : Curve}
    (hA : Reflected J.A.P CA) (hB : Reflected J.B.P CB)
    (hCA : CA.a < CA.b) (hCB : CB.a < CB.b)
    (h : Cal.debit (CA.m / CB.m) 0.2 CA.signal CB.signal J.t ≤ J.rates.K ∧
      avg (HA (CA.m / CB.m) 0.2 CA.signal CB.signal J.rates.lowA J.t) ∈ Icc J.rates.lowA J.rates.highA ∧
      avg (HB (CA.m / CB.m) 0.2 CA.signal CB.signal J.rates.lowB J.t) ∈ Icc J.rates.lowB J.rates.highB ∧
      sd (HA (CA.m / CB.m) 0.2 CA.signal CB.signal J.rates.lowA J.t) ≤ J.rates.devA ∧
      sd (HB (CA.m / CB.m) 0.2 CA.signal CB.signal J.rates.lowB J.t) ≤ J.rates.devB) :
    Cal.debit J.M J.c J.A.P.signal J.B.P.signal J.t ≤ J.rates.K ∧
    J.sign * avg J.hA ∈ Icc J.rates.lowA J.rates.highA ∧
    J.sign * avg J.hB ∈ Icc J.rates.lowB J.rates.highB ∧
    sd J.hA ≤ J.rates.devA ∧
    sd J.hB ≤ J.rates.devB := by
  obtain ⟨e1, e2, e3, e4, e5⟩ := link_of_reflected J hrev hA hB hCA hCB
  rw [e1, e2, e3, e4, e5]; exact h

end Witsenhausen.Anchor.Discharge.CalLinksDriver
