import Discharge.ShapeCert.Trials.Center

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Q3770_12

open Shape Recurrence

set_option maxRecDepth 16384
set_option maxHeartbeats 8000000

def offer : Offer := ⟨(3770, 12), compactData% "Q3770_12.bin"⟩

private theorem prepared :
        offer.check.u.Valid factors offer.x ∧ offer.check.v.Valid factors offer.y := by
    constructor <;> constructor <;> decide +kernel

private theorem tested :
        Blocks.grid (offer.check.observations factors offer.a offer.b) = true := by
    rw [Blocks.grid, Bool.and_eq_true]
    refine ⟨by decide +kernel, ?_⟩
    verify32

private theorem chargedL :
        offer.check.left.Verified factors offer.a offer.check.p offer.check.w := by
    refine ⟨?_, ?_, reusable ?_, ?_, ?_⟩ <;> decide +kernel

private theorem chargedR :
        offer.check.right.Verified factors offer.b offer.check.q offer.check.w := by
    refine ⟨?_, ?_, reusable ?_, ?_, ?_⟩ <;> decide +kernel

private theorem rows :
        Blocks.verify (offer.check.bins factors offer.x offer.y) = true := by
    rw [Blocks.verify]
    verify32

private theorem prior : offer.Passed := by
    refine ⟨⟨prepared.1, prepared.2, tested, chargedL, chargedR, rows⟩, ?_, ?_, ?_, ?_, ?_⟩
    · constructor <;> decide +kernel
    · constructor <;> decide +kernel
    all_goals decide +kernel

private theorem centered : offer.Centered := by
    constructor <;> decide +kernel

def row := offer.compact 8388608 1873306228394129717762981888 266500818476221107716227072

theorem valid : row.Valid (3770, 12) := by
    unfold row
    apply offer.centered_valid prior centered <;> decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Q3770_12
