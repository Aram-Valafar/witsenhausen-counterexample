import Discharge.CoreStepsCert.Nominal0
import Discharge.CoreStepsCert.Nominal1
import Discharge.CoreStepsCert.Nominal2
import Discharge.CoreStepsCert.Nominal3
import Discharge.CoreStepsCert.Nominal4
import Discharge.CoreStepsCert.Nominal5
import Discharge.CoreStepsCert.Nominal6
import Discharge.CoreStepsCert.Nominal7

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric

namespace Nominal

def interior0_768 := Nominal.append 384 Nominal0.cells Nominal1.cells
theorem ok0_768 : Covers interior0_768 0 768 :=
    Nominal0.checked.append Nominal1.checked

def interior768_1344 := Nominal.append 384 Nominal2.cells Nominal3.cells
theorem ok768_1344 : Covers interior768_1344 768 576 :=
    Nominal2.checked.append Nominal3.checked

def interior1344_1728 := Nominal.append 192 Nominal4.cells Nominal5.cells
theorem ok1344_1728 : Covers interior1344_1728 1344 384 :=
    Nominal4.checked.append Nominal5.checked

def interior1728_2272 := Nominal.append 320 Nominal6.cells Nominal7.cells
theorem ok1728_2272 : Covers interior1728_2272 1728 544 :=
    Nominal6.checked.append Nominal7.checked

def interior0_1344 := Nominal.append 768 interior0_768 interior768_1344
theorem ok0_1344 : Covers interior0_1344 0 1344 :=
    ok0_768.append ok768_1344

def interior1344_2272 := Nominal.append 384 interior1344_1728 interior1728_2272
theorem ok1344_2272 : Covers interior1344_2272 1344 928 :=
    ok1344_1728.append ok1728_2272

def interior := Nominal.append 1344 interior0_1344 interior1344_2272
theorem interior_ok : Covers interior 0 2272 :=
    ok0_1344.append ok1344_2272

/- Store the 184 exterior density lower bounds as 512-bit digits.
The receiver enclosure on this part of the mesh is constant. -/
open Lean Elab Command in
run_cmd
    let mut data := 0
    for j in [:184] do
        data := data + ((outer (2272+j)).floor.n <<< (512*j))
    liftCoreM <| addAndCompile (.defnDecl {
        name := (← getCurrNamespace) ++ `floors
        levelParams := []
        type := mkConst ``Nat
        value := mkNatLit data
        hints := .regular 1
        safety := .safe })

def exterior (i : ℕ) : Reading :=
    ⟨.lowRatio 3499 100,.ofRatio 3621 100,⟨(floors >>> (512*(i-2272))) % 2^512⟩⟩

set_option maxHeartbeats 500000000 in
set_option maxRecDepth 30000 in
theorem exterior_eq (i : ℕ) (hi : 2272 ≤ i) (hu : i < 2456) :
        exterior i = outer i := by
    have eq : ∀ j : Fin 184, (exterior (2272+j.val)).floor.n = (outer (2272+j.val)).floor.n :=
        by decide +kernel
    have e := eq ⟨i-2272,by omega⟩
    dsimp only at e
    rw [Nat.add_sub_of_le hi] at e
    exact congrArg (fun n => Reading.mk (.lowRatio 3499 100) (.ofRatio 3621 100) ⟨n⟩) e

end Nominal

def reading (i : ℕ) : Reading :=
    if i < 2272 then Nominal.interior i else Nominal.exterior i

theorem reading_valid (i : ℕ) (hi : i < 2456) : (reading i).Valid i := by
    unfold reading
    split
    · simpa only [zero_add] using Nominal.interior_ok i (by assumption)
    rw [Nominal.exterior_eq i (by omega) hi]
    exact Nominal.outer_valid Nominal.Nominal7.anchor i (by omega)

end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric
