import Discharge.CalLinksBandsMid

/-! Each integral is checked in short segments. The last point of one segment
is the first point of the next. Only the kernel-checked equalities, together
with the endpoint and variance tests, are used to prove the bound. -/

namespace Witsenhausen.Anchor.Discharge.CalEarly

open CalLinksKernel CalLinksCheck CalLinksDriver CalLinksEval

structure Bands where
    a : BandData
    b : BandData
    ratio : Iv

structure Bin where
    mid : SN
    slope : SN
    radius : ℕ
    sA : ℕ
    sB : ℕ
    result : UBinRes

def Bin.Holds (d : Bands) (x : Bin) : Prop :=
    ∀ {a b : ℝ → ℝ} {m u : ℝ}, d.a.Has a → d.b.Has b → d.ratio.Has m →
        |u - x.mid.toReal| ≤ (x.radius : ℝ) / S → x.result.Holds m a b u

theorem Bin.check {d : Bands} {x : Bin} {p : UBinParams} {acc : YAcc}
        {first : SN} {rest pts : List SN} {last : SN}
        (params : (mkUBinParams d.ratio x.mid x.radius x.slope).2 = p)
        (points : pts = first :: rest) (grid : evalYPts d.a d.b p YAcc.zero pts = acc)
        (ends : listLast first rest = last)
        (fin : ubinFinalOk d.a d.b d.ratio x.mid x.slope x.radius first last acc
            x.sA x.sB x.result = true) : Bin.Holds d x := by
    intro a b m u ha hb hm hu
    exact ubinSoundOk_of_acc (alpha := x.slope) (sA := x.sA) (sB := x.sB)
        (y0 := first) (rest := rest) (acc := acc) ha hb hm hu
        (by rw [params,← points,grid]) (by rw [ends,fin])

theorem joinSegments {α : Type} (f : α → List SN → α)
        (split : ∀ a s x t, f a (s ++ x :: t) = f (f a (s ++ [x])) (x :: t))
        (nil : ∀ a, f a [] = a) (g : List SN) (i : ℕ) {a b c : α}
        (left : f a ((g.drop i).take 17) = b)
        (right : f b (g.drop (i+16)) = c) :
        f a (g.drop i) = c := by
    rw [← List.drop_drop] at right
    generalize g.drop i = u at *
    by_cases h : 16 < u.length
    · rw [List.take_succ_eq_append_getElem h] at left
      rw [List.drop_eq_getElem_cons h] at right
      conv_lhs => arg 2; rw [← List.take_append_drop 16 u,List.drop_eq_getElem_cons h]
      rw [split,left,right]
    rw [List.take_of_length_le (by omega)] at left
    rw [List.drop_eq_nil_of_le (by omega),nil] at right
    exact left.trans right

theorem joinY {a b : BandData} {p : UBinParams} (g : List SN) (i : ℕ)
        {u v w : YAcc} (left : evalYPts a b p u ((g.drop i).take 17) = v)
        (right : evalYPts a b p v (g.drop (i+16)) = w) :
        evalYPts a b p u (g.drop i) = w :=
    joinSegments _ (evalYPts_append a b p) (fun _ => rfl) g i left right

open Lean Elab Command

private def snTerm (x : SN) : CommandElabM Term :=
    `(⟨$(quote x.neg),$(quote x.mag)⟩)

private def ivTerm (x : Iv) : CommandElabM Term := do
    `(⟨$(← snTerm x.lo),$(← snTerm x.hi)⟩)

/-- Materialize the checkpoints as literals so a subsequent segment never
recomputes its predecessors. Each segment is independently reduced by the kernel. -/
def emitBin (d : Bands) (data : Name) (x : Bin) (source : Name)
        (points : List SN) (label : String) : CommandElabM Unit := do
    let dId := mkIdent data
    let xId := mkIdent source
    let p := (mkUBinParams d.ratio x.mid x.radius x.slope).2
    let pId := mkIdent (.mkSimple s!"params{label}")
    let pEq := mkIdent (.mkSimple s!"paramsEq{label}")
    elabCommand (← `(def $pId : UBinParams :=
        ⟨$(← snTerm p.u_m),$(← ivTerm p.du_iv),$(← ivTerm p.u_iv),
         $(← ivTerm p.one_p_u),$(← ivTerm p.inv1u),$(← ivTerm p.inv_one_p_um),
         $(← ivTerm p.q_corr),$(← snTerm p.alpha),$(← ivTerm p.alpha_p_2c),
         $(← ivTerm p.twoC_um),$(← ivTerm p.c_q2_du2),$(← ivTerm p.u_m_div_M),
         $(← ivTerm p.M_div_u_m),$(← ivTerm p.M)⟩))
    elabCommand (← `(theorem $pEq :
        (mkUBinParams ($dId).ratio ($xId).mid ($xId).radius ($xId).slope).2 = $pId := by
        decide +kernel))
    let first :: rest := points | throwError "empty quadrature grid"
    let grid := mkIdent (.mkSimple s!"grid{label}")
    let nodes ← points.toArray.mapM snTerm
    elabCommand (← `(def $grid : List SN := [$nodes,*]))
    let mut acc := YAcc.zero
    let mut prev ← `(YAcc.zero)
    let mut proofs : Array Term := #[]
    for i in [:rest.length:16] do
        let seg := (points.drop i).take 17
        let part ← if i + 16 < rest.length then `((($grid).drop $(quote i)).take 17)
            else `(($grid).drop $(quote i))
        acc := evalYPts d.a d.b p acc seg
        let next := mkIdent (.mkSimple s!"acc{label}_{i}")
        let step := mkIdent (.mkSimple s!"step{label}_{i}")
        let fields ← (#[acc.neg_drB,acc.avg_GB,acc.avg_dGA,acc.avg_dGB] ++
            Array.ofFn acc.CAFn ++ Array.ofFn acc.CBFn).mapM ivTerm
        elabCommand (← `(def $next : YAcc :=
            ⟨true,$fields,*,$(quote acc.remA),$(quote acc.remB)⟩))
        elabCommand (← `(theorem $step :
            evalYPts ($dId).a ($dId).b $pId $prev $part = $next := by decide +kernel))
        prev := next
        proofs := proofs.push step
    let some lastProof := proofs.back? | throwError "expected at least two grid points"
    let mut chain := lastProof
    for i in [:proofs.size - 1] do
        let k := proofs.size - 2 - i
        chain ← `(joinY (a := ($dId).a) (b := ($dId).b) (p := $pId) $grid
            $(quote (16*k)) $(proofs[k]!) $chain)
    let last := listLast first rest
    let tail ← rest.toArray.mapM snTerm
    let firstVal ← snTerm first
    let lastVal ← snTerm last
    let full := mkIdent (.mkSimple s!"integral{label}")
    let fin := mkIdent (.mkSimple s!"bounds{label}")
    elabCommand (← `(theorem $full :
        evalYPts ($dId).a ($dId).b $pId YAcc.zero (($grid).drop 0) = $prev := $chain))
    elabCommand (← `(theorem $fin : ubinFinalOk ($dId).a ($dId).b ($dId).ratio
            ($xId).mid ($xId).slope ($xId).radius $firstVal $lastVal $prev
            ($xId).sA ($xId).sB ($xId).result = true := by decide +kernel))
    let proof := mkIdent (.mkSimple s!"holds{label}")
    elabCommand (← `(theorem $proof : Bin.Holds $dId $xId :=
        Bin.check (d := $dId) (x := $xId) (p := $pId) (first := $firstVal)
            (pts := ($grid).drop 0) (rest := [$tail,*]) (last := $lastVal)
            (acc := $prev) $pEq rfl $full rfl $fin))

end Witsenhausen.Anchor.Discharge.CalEarly
