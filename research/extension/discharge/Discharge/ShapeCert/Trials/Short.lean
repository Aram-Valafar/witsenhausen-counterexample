import Discharge.ShapeCert.Trials.ReadCompact

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence

theorem together {f : ℕ → Bool} {k i : ℕ}
        (x : Gauss.checkBlock f k i = true)
        (y : Gauss.checkBlock f k (i + 2 ^ k) = true) :
        Gauss.checkBlock f (k + 1) i = true := by
    rw [Gauss.checkBlock, x, y]
    rfl

macro "verify32" : tactic =>
    `(tactic| apply together <;> apply together <;> apply together <;> apply together <;>
        apply together <;> decide +kernel)
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence