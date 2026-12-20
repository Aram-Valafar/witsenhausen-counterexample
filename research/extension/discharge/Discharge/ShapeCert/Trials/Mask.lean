import Discharge.ShapeCert.Trials.Columns

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

set_option exponentiation.threshold 650

def stride : ℕ := 2 ^ 640

theorem cast_stride : (stride : ℤ) = base := by
    unfold stride base
    simp only [Nat.cast_pow, Nat.cast_ofNat]

theorem stride_pos : 0 < stride := Nat.two_pow_pos 640

def mask : ℕ → Bool → ℕ
    | 0, _ => 0
    | n + 1, keep => (if keep then stride - 1 else 0) + stride * mask n (!keep)

private theorem mask_small (k : Bool) : (if k then stride - 1 else 0) < stride := by
    have h := stride_pos
    split <;> omega

private theorem step {x : ℕ} (hx : x < stride) (y n : ℕ) (k : Bool) :
        ((x + stride * y) &&& mask (n + 1) k) =
        (if k then x else 0) + stride * (y &&& mask n (!k)) := by
    rw [mask]
    let b := (if k then stride - 1 else 0) + stride * mask n (!k)
    rw [← Nat.mod_add_div ((x + stride * y) &&& b) stride]
    unfold b
    have m (a b : ℕ) : (a &&& b) % stride = a % stride &&& b % stride :=
        Nat.and_mod_two_pow
    have d (a b : ℕ) : (a &&& b) / stride = a / stride &&& b / stride :=
        Nat.and_div_two_pow
    rw [m, d, Nat.add_mul_mod_self_left, Nat.add_mul_mod_self_left,
        Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt (mask_small k),
        Nat.add_mul_div_left _ _ stride_pos, Nat.add_mul_div_left _ _ stride_pos,
        Nat.div_eq_of_lt hx, Nat.div_eq_of_lt (mask_small k), zero_add, zero_add]
    cases k
    · simp only [Bool.false_eq_true, if_false, Nat.and_zero]
    · have a : x &&& (stride - 1) = x :=
          (Nat.and_two_pow_sub_one_eq_mod x 640).trans (Nat.mod_eq_of_lt hx)
      simp only [if_true, a]

def joinDigits {n : ℕ} (f : Fin n → ℕ) := ∑ i, f i * stride ^ i.val

theorem joinDigits_eq {n : ℕ} (f : Fin n → ℕ) :
        (joinDigits f : ℤ) = ∑ i, (f i : ℤ) * base ^ i.val := by
    simp only [joinDigits, Nat.cast_sum, Nat.cast_mul, Nat.cast_pow, cast_stride]

private theorem join_succ {n : ℕ} (f : Fin (n+1) → ℕ) :
        joinDigits f = f 0 + stride * joinDigits (fun i : Fin n => f i.succ) := by
    rw [joinDigits, Fin.sum_univ_succ]
    simp only [joinDigits, Fin.val_zero, Fin.val_succ, pow_zero, mul_one, pow_succ,
        Finset.mul_sum]
    exact congrArg (f 0 + ·) (Finset.sum_congr rfl fun _ _ => by ring)

def select (n : ℕ) (keep : Bool) (x : ℕ) : ℤ := 2 * ↑(x &&& mask n keep : ℕ) - x

theorem select_eq {n : ℕ} (f : Fin n → ℕ) (hf : ∀ i, f i < stride) (keep : Bool) :
        select n keep (joinDigits f) =
        (if keep then (1 : ℤ) else -1) * ∑ i, (-1 : ℤ) ^ i.val * f i * base ^ i.val := by
    induction n generalizing keep with
    | zero => simp [select, mask, joinDigits]
    | succ n ih =>
        let g (i : Fin n) := f i.succ
        have e := ih g (fun i => hf i.succ) (!keep)
        rw [select, join_succ, step (hf 0), Fin.sum_univ_succ]
        simp only [Fin.val_zero, pow_zero, Fin.val_succ, pow_succ, mul_neg_one,
            one_mul, mul_one, neg_mul, Finset.sum_neg_distrib]
        simp only [← mul_assoc, ← Finset.sum_mul]
        unfold select g at e
        cases keep <;> simp only [Bool.not_false, Bool.not_true, if_true,
            Bool.false_eq_true, if_false, Nat.cast_add, Nat.cast_mul, Nat.cast_zero,
            cast_stride] at e ⊢ <;> linear_combination base * e

def walk (rev : Bool) (n : ℕ) (d : ℕ → ℕ) : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ
    | 0, _, _, a, _ => a
    | k+1, i, x, a, factor =>
        let p := if rev then (a <<< 640) + (x >>> 104) else a + ((x >>> 104) <<< factor)
        walk rev n d k (i + 1) (x * n / d i) p (factor + 640)

private theorem walk_eq (rev : Bool) (s n : ℕ) (d : ℕ → ℕ) (k i a : ℕ)
        (h : (a : ℤ) = combine rev (fun j => ↑(shorten (column s n d j))) i) :
        (walk rev n d k i (column s n d i) a (640 * i) : ℤ) =
        combine rev (fun j => ↑(shorten (column s n d j))) (i + k) := by
    induction k generalizing i a with
    | zero => exact h
    | succ k ih =>
        rw [walk, ← Nat.mul_succ, show i + (k + 1) = i + 1 + k by omega]
        refine ih (i + 1) _ ?_
        rw [combine, ← h]
        cases rev <;> simp only [if_true, Bool.false_eq_true, if_false, Nat.shiftLeft_eq,
            Nat.shiftRight_eq_div_pow, Nat.cast_add, Nat.cast_mul, shorten, Nat.cast_pow,
            Nat.cast_ofNat, base]

def rawAtom (n : ℕ) := walk false (4 * n) (fun _ => 81920) 56 0 (gaussian 81920 n) 0 0

def rawSite (n : ℕ) := walk true n (fun k => 160 * (k + 1)) 56 0 (gaussian 40 n) 0 0

theorem rawAtom_eq (n : ℕ) :
        rawAtom n = joinDigits (fun k : Degree => shorten (atomColumn n k.val)) := by
    apply Int.ofNat_inj.mp
    rw [joinDigits_eq]
    have e := walk_eq false (gaussian 81920 n) (4 * n) (fun _ => 81920) 56 0 0 rfl
    rw [Nat.zero_add, combine_forward] at e
    exact e

theorem rawSite_eq (n : ℕ) :
        rawSite n = joinDigits (fun k : Degree => shorten (siteColumn n k.rev.val)) := by
    apply Int.ofNat_inj.mp
    rw [joinDigits_eq]
    have e := walk_eq true (gaussian 40 n) n (fun k => 160 * (k + 1)) 56 0 0 rfl
    rw [Nat.zero_add, combine_reverse] at e
    rw [← Equiv.sum_comp (Fin.revPerm (n := 56))
        (fun k => (↑(shorten (siteColumn n k.rev.val)) : ℤ) * base ^ k.val)]
    simp only [Fin.revPerm_apply, Fin.rev_rev]
    exact e

private theorem bound {i : ℤ} {k : Degree} {v : ℕ}
        (h : |signCode i k * v| ≤ 2 ^ 137) : v < stride := by
    have s : |signCode i k| = 1 := by
        unfold signCode
        split <;> simp [abs_pow]
    rw [abs_mul, s, one_mul, Int.abs_natCast] at h
    have v' : v ≤ 2 ^ 137 := by exact_mod_cast h
    exact v'.trans_lt (pow_lt_pow_right₀ (by decide : (1 : ℕ) < 2) (by decide : (137 : ℕ) < 640))

def readAtom (a : ℕ → ℕ) (n : ℤ) :=
    if n < 0 then select 56 true (a n.natAbs) else (a n.natAbs : ℤ)

def readSite (a : ℕ → ℕ) (n : ℤ) :=
    if n < 0 then select 56 false (a n.natAbs) else (a n.natAbs : ℤ)

theorem readAtom_eq {a : ℕ → ℕ} {n : ℤ} (h : a n.natAbs = rawAtom n.natAbs)
        (hn : n.natAbs ≤ 15000) :
        readAtom a n = Signed.encode base (atomCode n) := by
    rw [readAtom, h, rawAtom_eq]
    let f (i : Degree) := shorten (atomColumn n.natAbs i.val)
    have b (i : Degree) : f i < stride := bound (atom_limit n hn i)
    by_cases neg : n < 0
    · rw [if_pos neg, select_eq f b true]
      simp only [if_true, one_mul, Signed.encode, atomCode, signCode, if_pos neg, f]
    rw [if_neg neg, joinDigits_eq]
    simp only [Signed.encode, atomCode, signCode, if_neg neg, one_mul]

private theorem sign_flip (i : Degree) : -(-1 : ℤ) ^ i.rev.val = (-1 : ℤ) ^ i.val := by
    have e : i.rev.val + i.val = 55 := by
        rw [Fin.val_rev]
        omega
    apply mul_right_cancel₀ (pow_ne_zero i.rev.val (by decide : (-1 : ℤ) ≠ 0))
    rw [mul_comm ((-1 : ℤ) ^ i.val), ← pow_add, e, neg_mul, ← sq, ← pow_mul, mul_comm,
        pow_mul]
    norm_num

theorem readSite_eq {a : ℕ → ℕ} {n : ℤ} (h : a n.natAbs = rawSite n.natAbs)
        (hn : n.natAbs ≤ 1100) :
        readSite a n = Signed.reverse base (siteCode n) := by
    rw [readSite, h, rawSite_eq]
    let f (i : Degree) := shorten (siteColumn n.natAbs i.rev.val)
    have b (i : Degree) : f i < stride := bound (site_limit n hn i.rev)
    by_cases neg : n < 0
    · rw [if_pos neg, select_eq f b false, ← Equiv.sum_comp (Fin.revPerm (n := 56))]
      simp only [Bool.false_eq_true, if_false, neg_one_mul, ← Finset.sum_neg_distrib,
          ← neg_mul, Fin.revPerm_apply, f, Fin.rev_rev, sign_flip, Signed.reverse,
          siteCode, signCode, if_pos neg]
      rfl
    rw [if_neg neg, joinDigits_eq, ← Equiv.sum_comp (Fin.revPerm (n := 56))]
    simp only [Fin.revPerm_apply, Fin.rev_rev, Signed.reverse, siteCode, signCode,
        if_neg neg, one_mul]
    rfl

def verified (a s : ℕ → ℕ) (ha : ∀ i ≤ 15000, a i = rawAtom i)
        (hs : ∀ i ≤ 1100, s i = rawSite i) : Columns where
    atoms := readAtom a
    sites := readSite s
    atoms_eq _ h := readAtom_eq (ha _ h) h
    sites_eq _ h := readSite_eq (hs _ h) h

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed