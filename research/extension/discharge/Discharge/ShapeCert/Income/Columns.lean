import Discharge.ShapeCert.Income.Surface

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income

open Shape Cal Gauss Wide Set Packed Transform.Fixed.Debit

set_option maxHeartbeats 2500000
set_option maxRecDepth 2500
set_option exponentiation.threshold 1024

/-- Zero signals failure. Every successful packed word carries an extra unit
so that its lowest digit may be zero. -/
def joinBlock (x : ℕ → ℕ) : ℕ → ℕ → ℕ
    | 0, i => x i
    | n+1, i =>
        let a := joinBlock x n i
        let b := joinBlock x n (i+2^n)
        if 0 < a ∧ 0 < b then a + ((b-1) <<< (76 * 2^n)) else 0



theorem join_ok (x : ℕ → ℕ) (d i : ℕ) (h : 0 < joinBlock x d i) :
        (∀ k < 2^d, 0 < x (i+k)) ∧
        joinBlock x d i - 1 = ∑ k ∈ Finset.range (2^d), (x (i+k)-1)*radix^k := by
    induction d generalizing i with
    | zero =>
        simp only [joinBlock,pow_zero,Finset.range_one,Finset.sum_singleton,add_zero,mul_one] at *
        exact ⟨fun k hk => by rw [show k = 0 by omega,add_zero]; exact h,trivial⟩
    | succ d ih =>
        simp only [joinBlock] at h ⊢
        split at h
        · rename_i a
          rw [if_pos a]
          obtain ⟨l,le⟩ := ih i a.1
          obtain ⟨r,re⟩ := ih (i+2^d) a.2
          rw [pow_succ,mul_two]
          constructor
          · intro k hk
            rcases lt_or_ge k (2^d) with u|u
            · exact l k u
            simpa only [add_assoc,Nat.add_sub_of_le u] using r (k-2^d) (by omega)
          rw [Finset.sum_range_add,show ∀ b, joinBlock x d i+b-1 = joinBlock x d i-1+b
              from fun b => by have := a.1; omega,le,re,Nat.shiftLeft_eq,
              pow_mul,← show radix = 2^76 from rfl,Finset.sum_mul]
          apply congrArg (_ + ·)
          refine Finset.sum_congr rfl fun k _ => ?_
          rw [add_assoc,pow_add]
          ring
        · omega

def slot (u : ℕ → ℕ) (i : ℕ) :=
    if i < 1023 then if 0 < u i then 1 + u i % 2^49 else 0 else 1

def entries (u : ℕ → ℕ) (i : Interior) := u i.val % 2^49

def column (u : ℕ → ℕ) := joinBlock (slot u) 10 0

theorem column_ok {u : ℕ → ℕ} (h : 0 < column u) :
        (∀ i : Interior, 0 < u i.val) ∧ column u - 1 = pack radix (entries u) := by
    obtain ⟨b,e⟩ := join_ok (slot u) 10 0 h
    have up (i : ℕ) (hi : i < 1023) : 0 < u i := by
        have t := b i (show i < 1024 by omega)
        simp only [zero_add,slot,if_pos hi] at t
        split at t
        · assumption
        omega
    refine ⟨fun i => up _ i.isLt,?_⟩
    change _ = ∑ k ∈ Finset.range (1023+1), _ at e
    rw [column,e,Finset.sum_range_succ]
    have w : slot u (0+1023) = 1 := by simp [slot]
    rw [w,Nat.sub_self,zero_mul,add_zero]
    change _ = ∑ i : Fin 1023, (u i.val % 2^49)*radix^i.val
    rw [Fin.sum_univ_eq_sum_range (fun i => (u i % 2^49)*radix^i) 1023]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [zero_add,slot,if_pos (Finset.mem_range.mp hi),
        if_pos (up _ (Finset.mem_range.mp hi)),Nat.add_sub_cancel_left]

variable {u : ℕ → ℕ} {p : PriceData} {v : Bin → ℤ}

private theorem room (u : ℕ → ℕ) : (∑ i, entries u i)*2^17 < radix := by
    have w : (∑ i, entries u i) ≤ ∑ _ : Interior, 2^49 :=
        Finset.sum_le_sum fun _ _ => (Nat.mod_lt _ (by decide : 0 < 2^49)).le
    simp only [Interior,Finset.sum_const,Finset.card_univ,Fintype.card_fin,smul_eq_mul] at w
    exact (Nat.mul_le_mul_right _ w).trans_lt (by decide)

private def padded (u : ℕ → ℕ) (i : Bin) : ℕ :=
    if i.val < 1023 then u i.val % 2^49 else 0

private theorem extend (f : Bin → ℕ) (u : ℕ → ℕ) :
        (∑ i, padded u i * f i) = ∑ i, entries u i * f i.castSucc := by
    rw [Fin.sum_univ_castSucc]
    simp only [padded,Fin.val_last,lt_self_iff_false,if_false,zero_mul,add_zero]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [if_pos (show i.castSucc.val < 1023 from i.isLt)]
    rfl

theorem product_next (hv : p.Valid v) (u : ℕ → ℕ) :
        field (pack radix (entries u)*p.reverse) 1022 =
            ∑ i, entries u i * field p.reverse (1023-i.succ.val) := by
    rw [field_eq]
    have e := dot_eq (by decide : 1 < radix) (entries u)
        (fun i hi => hv.facts.2.bound i (by omega)) (room u)
    refine e.trans (Finset.sum_congr rfl fun i _ => ?_)
    rw [field_eq,Fin.val_succ,show 1023-(i.val+1) = 1022-i.val by omega]

theorem product_current (hv : p.Valid v) (u : ℕ → ℕ) :
        field (pack radix (entries u)*p.reverse) 1023 =
            ∑ i, entries u i * field p.reverse (1023-i.castSucc.val) := by
    have e : (∑ i, padded u i)*2^17 < radix := by
        have h := extend (fun _ => 1) u
        simp only [mul_one] at h
        rw [h]
        exact room u
    have a := dot_eq (by decide : 1 < radix) (padded u) hv.facts.2.bound e
    have b : pack radix (padded u) = pack radix (entries u) :=
        extend (fun i => radix^i.val) u
    rw [b,extend (fun i => digit radix p.reverse (1023-i.val)) u] at a
    simp only [field_eq]
    exact a

theorem entries_eq (hv : p.Valid v) (i : Bin) :
        (field p.reverse (1023-i.val) : ℝ) = 2^18*(reals 18 v i+0.25) := by
    rw [field_eq]
    exact hv.facts.2.digits i

theorem telescope (e : Bin → ℝ) :
        (∑ i : Interior, (e i.succ-e i.castSucc)) = e (Fin.last 1023)-e 0 := by
    have h := (Fin.sum_univ_succ e).symm.trans (Fin.sum_univ_castSucc e)
    rw [Finset.sum_sub_distrib]
    linarith only [h]

def book (p : PriceData) (C : ℕ) : Wide :=
    let u := p.reverse
    let x := C*u
    let a := field x 1022 + bias * field u 1023
    let b := field x 1023 + bias * field u 0
    (nat a - nat b).clean.per (2^64)

def edge (p : PriceData) (i : ℕ) :=
    (nat (field p.reverse i) - nat 65536).per (2^18)

def pivot (C : ℕ → ℕ → ℕ) (l : Bool) (p : PriceData) (z : Wide) (k : ℕ) : Wide :=
    Wide.sum (fun n => book p (C (n+k) (if l then n else k)) * z.power n) (6-k)

def height (C : ℕ → ℕ → ℕ) (p q : PriceData) (x y : Wide) : Wide :=
    Wide.sum (fun k => pivot C true p x k * y.power k + pivot C false q y k * x.power k) 6


noncomputable def delta (e : Bin → ℝ) (i : Interior) := e i.succ - e i.castSucc

theorem edge_ok (hv : p.Valid v) (i : Bin) :
        (edge p (1023-i.val)).Holds (reals 18 v i) := by
    have e := ((nat_ok (field p.reverse (1023-i.val))).sub (nat_ok 65536)).per
        (by decide : 0 < 2^18)
    convert e using 1
    rw [entries_eq hv]
    push_cast
    ring

theorem book_ok (hv : p.Valid v) (u : ℕ → ℕ) :
        (book p (pack radix (entries u))).Holds
            (∑ i : Interior, delta (reals 18 v) i * value (u i.val)) := by
    let C := pack radix (entries u)
    let a := field (C*p.reverse) 1022 + bias * field p.reverse 1023
    let b := field (C*p.reverse) 1023 + bias * field p.reverse 0
    have h := ((nat_ok a).sub (nat_ok b)).clean.per (by decide : 0 < 2^64)
    have l : (field p.reverse 1023:ℝ) = 2^18*(reals 18 v 0+0.25) := entries_eq hv 0
    have r : (field p.reverse 0:ℝ) = 2^18*(reals 18 v (Fin.last 1023)+0.25) :=
        entries_eq hv (Fin.last 1023)
    convert h using 1
    unfold a b C
    rw [product_next hv,product_current hv]
    simp only [Nat.cast_add,Nat.cast_mul,Nat.cast_sum,l,r,Nat.cast_pow,Nat.cast_ofNat]
    have t := telescope (reals 18 v)
    rw [show reals 18 v (Fin.last 1023) = (∑ i, delta (reals 18 v) i) + reals 18 v 0
        from (eq_sub_iff_add_eq.mp t).symm]
    rw [show ∀ A B C D E : ℝ, A + D * (2^18*(E+0.25)) -
            (B + D * (2^18*(C+E+0.25))) = A-B-D*2^18*C by intros; ring]
    rw [Finset.mul_sum,← Finset.sum_sub_distrib,← Finset.sum_sub_distrib,Finset.sum_div]
    apply Finset.sum_congr rfl
    intro i _
    rw [entries_eq hv,entries_eq hv]
    unfold value delta entries
    ring

noncomputable def pivotSum (C : ℕ → ℕ → ℝ) (l : Bool) (x : ℝ) (k : ℕ) :=
    ∑ n ∈ Finset.range (6-k), C (n+k) (if l then n else k) * x^n

private theorem triangle (f : ℕ → ℕ → ℝ) :
        (∑ k ∈ Finset.range 6, ∑ m ∈ Finset.range (6-k), f (m+k) k) =
            ∑ n ∈ Finset.range 6, ∑ k ∈ Finset.range (n+1), f n k := by
    let g (k n : ℕ) := if k ≤ n then f n k else 0
    have h : (∑ k ∈ Finset.range 6, ∑ m ∈ Finset.range (6-k), f (m+k) k) =
            ∑ k ∈ Finset.range 6, ∑ n ∈ Finset.range 6, g k n := by
        refine Finset.sum_congr rfl fun k hk => ?_
        have u := Finset.mem_range.mp hk
        have e := Finset.sum_range_add (g k) k (6-k)
        rw [Nat.add_sub_of_le u.le] at e
        rw [e,Finset.sum_eq_zero (f := g k) (fun n hn => if_neg
            (not_le.mpr (Finset.mem_range.mp hn))),zero_add]
        exact Finset.sum_congr rfl fun n _ => by
            simp only [g,if_pos (Nat.le_add_left k n),add_comm k n]
    rw [h,Finset.sum_comm]
    refine Finset.sum_congr rfl fun n hn => ?_
    have u := Finset.mem_range.mp hn
    symm
    refine (Finset.sum_congr rfl (g := fun k => g k n) ?_).trans
        (Finset.sum_subset (Finset.range_mono (show n+1 ≤ 6 by omega)) ?_)
    · exact fun k hk => (if_pos (Nat.le_of_lt_succ (Finset.mem_range.mp hk))).symm
    exact fun k _ hk => if_neg (by rw [Finset.mem_range] at hk; omega)

private theorem fronts (C : ℕ → ℕ → ℝ) (x y : ℝ) :
        (∑ k ∈ Finset.range 6, pivotSum C true x k * y^k) = eval2 C x y := by
    have h := triangle (fun n k => C n (n-k) * x^(n-k) * y^k)
    simp only [Nat.add_sub_cancel] at h
    simp only [pivotSum,↓reduceIte,Finset.sum_mul,h,eval2]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [← Finset.sum_range_reflect (fun k => C n k*x^k*y^(n-k)) (n+1)]
    refine Finset.sum_congr rfl fun k hk => ?_
    have u := Finset.mem_range.mp hk
    rw [show n+1-1-k = n-k by omega,Nat.sub_sub_self (by omega : k ≤ n)]

private theorem backs (C : ℕ → ℕ → ℝ) (x y : ℝ) :
        (∑ k ∈ Finset.range 6, pivotSum C false y k * x^k) = eval2 C x y := by
    have h := triangle (fun n k => C n k * y^(n-k) * x^k)
    simp only [Nat.add_sub_cancel] at h
    simp only [pivotSum,Bool.false_eq_true,↓reduceIte,Finset.sum_mul,h,eval2]
    exact Finset.sum_congr rfl fun n _ => Finset.sum_congr rfl fun k _ => mul_right_comm _ _ _

noncomputable def weighted (u : ℕ → ℕ → ℕ → ℕ) (e : Bin → ℝ) (n k : ℕ) :=
    ∑ i : Interior, delta e i * value (u n k i.val)

def Encodes (C : ℕ → ℕ → ℕ) (u : ℕ → ℕ → ℕ → ℕ) : Prop :=
    ∀ n < 6, ∀ k ≤ n, C n k = pack radix (entries (u n k))

variable {C : ℕ → ℕ → ℕ} {U : ℕ → ℕ → ℕ → ℕ} {X Y : Wide} {x y : ℝ}

theorem pivot_ok (h : Encodes C U) (hv : p.Valid v) (l : Bool) (hx : X.Holds x) (k : ℕ) :
        (pivot C l p X k).Holds (pivotSum (weighted U (reals 18 v)) l x k) := by
    apply sum_ok
    intro n hn
    rw [h (n+k) (by omega) _ (by split <;> omega)]
    exact (book_ok hv _).mul (hx.power n)

private theorem move (U : ℕ → ℕ → ℕ → ℕ) (e : Bin → ℝ) (x y : ℝ) :
        eval2 (weighted U e) x y =
            ∑ i : Interior, delta e i * eval2 (fun n k => value (U n k i.val)) x y := by
    simp only [eval2,weighted,Finset.sum_mul,Finset.mul_sum]
    conv => rhs; rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun n _ => ?_
    conv => rhs; rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun k _ =>
        Finset.sum_congr rfl fun i _ => by ring

theorem height_ok {q : PriceData} {w : Bin → ℤ} (h : Encodes C U)
        (hv : p.Valid v) (hw : q.Valid w) (hx : X.Holds x) (hy : Y.Holds y) :
        (height C p q X Y).Holds
            (∑ i : Interior, delta (fun j => reals 18 v j + reals 18 w j) i *
                eval2 (fun n k => value (U n k i.val)) x y) := by
    let l := weighted U (reals 18 v)
    let r := weighted U (reals 18 w)
    have u : (height C p q X Y).Holds (∑ k ∈ Finset.range 6,
            (pivotSum l true x k * y^k + pivotSum r false y k * x^k)) :=
        sum_ok _ fun k _ => ((pivot_ok h hv true hx k).mul (hy.power k)).add
            ((pivot_ok h hw false hy k).mul (hx.power k))
    rw [Finset.sum_add_distrib,fronts,backs] at u
    unfold l r at u
    rw [move,move,← Finset.sum_add_distrib] at u
    convert u using 1
    apply Finset.sum_congr rfl
    intro i _
    unfold delta
    ring

end Witsenhausen.Anchor.Discharge.ShapeCert.Income
