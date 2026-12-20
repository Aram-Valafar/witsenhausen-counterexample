import Discharge.ShapeCert.Trials.Accum

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

/-- Encode the two sets of integer factors in opposite directions. -/
def combine (rev : Bool) (f : ℕ → ℤ) : ℕ → ℤ
    | 0 => 0
    | n + 1 =>
        let a := combine rev f n
        if rev then a * base + f n else a + f n * ↑((2 : ℕ) ^ (640 * n))

theorem combine_forward (n : ℕ) (f : ℕ → ℤ) :
        combine false f n = ∑ i : Fin n, f i.val * base ^ i.val := by
    induction n with
    | zero => simp [combine]
    | succ n ih =>
        rw [combine, Fin.sum_univ_castSucc, ih]
        simp only [Bool.false_eq_true, if_false, Fin.coe_castSucc, Fin.val_last, base,
            Nat.cast_pow, Nat.cast_ofNat, pow_mul]

theorem combine_reverse (n : ℕ) (f : ℕ → ℤ) :
        combine true f n = ∑ i : Fin n, f i.val * base ^ (n - 1 - i.val) := by
    induction n with
    | zero => simp [combine]
    | succ n ih =>
        rw [combine, Fin.sum_univ_castSucc, ih]
        simp only [if_true, Fin.coe_castSucc, Fin.val_last, Nat.add_sub_cancel, Nat.sub_self,
            pow_zero, mul_one, Finset.sum_mul]
        apply congrArg (· + f n)
        apply Finset.sum_congr rfl
        intro i _
        rw [mul_assoc, ← pow_succ, show n - 1 - i.val + 1 = n - i.val by omega]

def makeAtom (i : ℤ) := combine false
    (fun k => (if i < 0 then (-1 : ℤ) ^ k else 1) * shorten (atomColumn i.natAbs k)) 56

def makeSite (j : ℤ) := combine true
    (fun k => (if j < 0 then (-1 : ℤ) ^ k else 1) * shorten (siteColumn j.natAbs k)) 56

def direct : Columns where
    atoms := makeAtom
    sites := makeSite
    atoms_eq i _ := by rw [makeAtom, combine_forward]; rfl
    sites_eq j _ := by rw [makeSite, combine_reverse]; rfl

def inner (x y : ℤ) :=
    let t := (↑((2 : ℕ) ^ 35200) : ℤ)
    let b := (↑((2 : ℕ) ^ 640) : ℤ)
    ((x * y + t / 2) / t + b / 2) % b - b / 2

theorem inner_eq (x y : ℤ) : inner x y = project x y := by
    unfold inner project Signed.take base
    simp only [Nat.cast_pow, Nat.cast_ofNat]
    rw [← pow_mul]

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed