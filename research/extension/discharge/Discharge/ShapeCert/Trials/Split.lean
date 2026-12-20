import Discharge.ShapeCert.Trials.ReadTrial

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Blocks

open Shape

theorem check_intro {test : ℕ → Bool} {depth start : ℕ}
        (h : ∀ i, start ≤ i → i < start + 2 ^ depth → test i = true) :
        Gauss.checkBlock test depth start = true := by
    induction depth generalizing start with
    | zero => exact h _ le_rfl (by rw [pow_zero]; omega)
    | succ k ih =>
        rw [Gauss.checkBlock, Bool.and_eq_true]
        rw [pow_succ] at h
        exact ⟨ih (fun i l u => h i l (by omega)), ih (fun i l u => h i (by omega) (by omega))⟩

theorem check_groups {test : ℕ → Bool}
        (h : ∀ k : Fin 32, Gauss.checkBlock test 5 (k.val * 32) = true) :
        Gauss.checkBlock test 10 0 = true := by
    apply check_intro
    intro i _ u
    let k : Fin 32 := ⟨i / 32, by omega⟩
    apply Gauss.block_ok (h k)
    · change i / 32 * 32 ≤ i
      omega
    change i < i / 32 * 32 + 2 ^ 5
    omega

theorem verify_groups {p : Bin → Bool}
        (h : ∀ k : Fin 32,
            Gauss.checkBlock (fun i => p (index i)) 5 (k.val * 32) = true) :
        verify p = true := check_groups h

theorem grid_groups {p : ℤ → Bool} (z : p 0 = true)
        (h : ∀ k : Fin 32, Gauss.checkBlock
            (fun i => if i < 900 then p (i + 1) && p (-(i + 1)) else true)
            5 (k.val * 32) = true) :
        grid p = true := by
    rw [grid, Bool.and_eq_true]
    exact ⟨z, check_groups h⟩

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Blocks
