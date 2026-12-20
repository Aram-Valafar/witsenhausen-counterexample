import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly

open Cal Shape CalLinksCore CalLinksKernel CalLinksCheck CalLinksDriver
open CalLinksBands CalLinksBandsMid

/-- For the center row the left edge is reflected from the opposite phase. -/
def firstEdge (p : Fin 4) : Fin 10 → ℤ :=
    if p = 0 then negReflect10 (Nine.edges 0) else Nine.edges (p.castSucc - 1)

theorem edge_eq (p : Fin 4) (θ : ℝ) :
        ((Nine.atPhase θ).row false p.castSucc).a = Nine.eval (firstEdge p) (16 * θ / 3) := by
    by_cases h : p = 0
    · subst p
      rw [firstEdge,if_pos rfl,nineEval_negReflect]
      change -Nine.eval (Nine.edges 0) (16 * -θ / 3) = _
      rw [mul_neg,neg_div]
    have ne : p.castSucc ≠ 0 := by simpa using h
    simp [firstEdge,h,Frame.row,Frame.prev,ne,Nine.atPhase,outward]

def Enclosed (p : Fin 4) (d : Bands) (d0 d1 : SN) (θ : ℝ) : Prop :=
    let a := (Nine.atPhase θ).row false p.castSucc
    let b := (Nine.atPhase θ).row false p.succ
    let δ := d0.toReal + d1.toReal * (16 * θ / 3)
    a.a < a.b ∧ b.a < b.b ∧
    Arc a.signal (d.a.c0.toReal - (d.a.R : ℝ) / S + δ)
        (d.a.c0.toReal + (d.a.R : ℝ) / S + δ) ∧
    Arc b.signal (d.b.c0.toReal - (d.b.R : ℝ) / S + δ)
        (d.b.c0.toReal + (d.b.R : ℝ) / S + δ) ∧
    d.a.Has (shift a.signal (-δ)) ∧ d.b.Has (shift b.signal (-δ)) ∧
    d.ratio.Has (a.m / b.m) ∧ 0 < a.m / b.m

theorem joinBand {m h : Iv} {c : Fin 16 → Iv} {u : SN} {r : ℕ}
        (g : List SN) (i : ℕ) {a b f : BandAcc}
        (left : evalBandSPtsMid m h c u r a ((g.drop i).take 17) = b)
        (right : evalBandSPtsMid m h c u r b (g.drop (i+16)) = f) :
        evalBandSPtsMid m h c u r a (g.drop i) = f :=
    joinSegments _ (evalBandSPtsMid_append m h c u r) (fun _ => rfl) g i left right

theorem enclose {p : Fin 4} {d : Bands} {d0 d1 : SN} {z mA hA mB hB diff : Iv}
        {ca cb : Fin 16 → Iv} {grid : List SN} {aa ab : BandAcc}
        (ma : (nineEvalIv
            (polyComb10 1 (firstEdge p) 1 (Nine.edges p.castSucc)) z).divNat 2 = mA)
        (ha : (nineEvalIv
            (polyComb10 1 (Nine.edges p.castSucc) (-1) (firstEdge p)) z).divNat 2 = hA)
        (mb : (nineEvalIv
            (polyComb10 1 (Nine.edges p.castSucc) 1 (Nine.edges p.succ)) z).divNat 2 = mB)
        (hb : (nineEvalIv
            (polyComb10 1 (Nine.edges p.succ) (-1) (Nine.edges p.castSucc)) z).divNat 2 = hB)
        (md : (nineEvalIv
            (polyComb10 1 (firstEdge p) (-1) (Nine.edges p.succ)) z).divNat 2 = diff)
        (a0 : nineEvalShiftIv (Nine.curves p.castSucc 0) d0 d1 z = ca 0)
        (b0 : nineEvalShiftIv (Nine.curves p.succ 0) d0 d1 z = cb 0)
        (ar : ∀ k : Fin 16, k.val ≠ 0 → nineEvalIv (Nine.curves p.castSucc k) z = ca k)
        (br : ∀ k : Fin 16, k.val ≠ 0 → nineEvalIv (Nine.curves p.succ k) z = cb k)
        (ra : evalBandSPtsMid mA hA ca d.a.c0 d.a.R BandAcc.zero grid = aa)
        (rb : evalBandSPtsMid mB hB cb d.b.c0 d.b.R BandAcc.zero grid = ab)
        (fa : certBandMidFinalOk grid hA aa d.a = true)
        (fb : certBandMidFinalOk grid hB ab d.b = true)
        (rat : certRatioMidFinalOk mA hA mB hB diff aa.zw ab.zw d.ratio = true)
        (pos : posOkB d.ratio = true) {θ : ℝ} (hz : z.Has (16 * θ / 3)) :
        Enclosed p d d0 d1 θ := by
    let a := (Nine.atPhase θ).row false p.castSucc
    let b := (Nine.atPhase θ).row false p.succ
    let δ := d0.toReal + d1.toReal * (16 * θ / 3)
    have x : a.a = Nine.eval (firstEdge p) (16 * θ / 3) := edge_eq p θ
    have y : a.b = Nine.eval (Nine.edges p.castSucc) (16 * θ / 3) := rfl
    have prev : p.succ - 1 = p.castSucc := by fin_cases p <;> rfl
    have w : b.a = a.b := by simp [a,b,Frame.row,Frame.prev,prev]
    have v : b.b = Nine.eval (Nine.edges p.succ) (16 * θ / 3) := rfl
    have ma' : mA.Has ((a.a + a.b) / 2) := by
        rw [← ma,x,y]
        exact nineEvalMid_sound _ _ hz
    have ha' : hA.Has ((a.b - a.a) / 2) := by
        rw [← ha,x,y]
        exact nineEvalHalf_sound _ _ hz
    have mb' : mB.Has ((b.a + b.b) / 2) := by
        rw [← mb,w,y,v]
        exact nineEvalMid_sound _ _ hz
    have hb' : hB.Has ((b.b - b.a) / 2) := by
        rw [← hb,w,y,v]
        exact nineEvalHalf_sound _ _ hz
    have md' : diff.Has ((a.a + a.b) / 2 - (b.a + b.b) / 2) := by
        rw [← md,w,show (a.a + a.b) / 2 - (a.b + b.b) / 2 = (a.a - b.b) / 2 by ring,x,v]
        exact nineEvalHalf_sound _ _ hz
    have a0' : (ca 0).Has (a.coeff 0 - δ) := by
        rw [← a0]
        exact nineEvalShiftIv_sound _ _ _ hz
    have b0' : (cb 0).Has (b.coeff 0 - δ) := by
        rw [← b0]
        exact nineEvalShiftIv_sound _ _ _ hz
    have ar' (k : Fin 16) (h : k.val ≠ 0) : (ca k).Has (a.coeff k) := by
        rw [← ar k h]
        exact nineEvalIv_sound _ hz
    have br' (k : Fin 16) (h : k.val ≠ 0) : (cb k).Has (b.coeff k) := by
        rw [← br k h]
        exact nineEvalIv_sound _ hz
    obtain ⟨oa,arcA,ba,wa⟩ := certBandMidOk_of_acc (rfl : a.mirror = false)
        ma' ha' a0' ar' ra fa
    obtain ⟨ob,arcB,bb,wb⟩ := certBandMidOk_of_acc (rfl : b.mirror = false)
        mb' hb' b0' br' rb fb
    have ratio := certRatioMidFinalOk_sound oa ob ma' ha' mb' hb' md' wa wb rat
    refine ⟨oa,ob,arcA,arcB,ba,bb,ratio,lt_of_lt_of_le ?_ ratio.1⟩
    unfold posOkB at pos
    simp only [Bool.and_eq_true,Bool.not_eq_true',Nat.blt_eq] at pos
    simp only [SN.toReal,pos.1.1.1,Bool.false_eq_true,if_false]
    exact div_pos (Nat.cast_pos.mpr pos.1.1.2) S_pos

end Witsenhausen.Anchor.Discharge.CalEarly
