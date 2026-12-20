import Discharge.CenterStepsCert.Fast

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

open CGrid CenterTable
noncomputable section

set_option maxHeartbeats 2000000

theorem Lane.move {i d A a u : ℕ} (h : Lane (i+d) A a u) :
        Lane i (shift A d) a u := by
    obtain ⟨ha, b, l, rfl, hl⟩ := h
    rw [pow_add] at hl ⊢
    have hp : 0 < radix ^ d := by unfold radix; positivity
    refine ⟨ha, b, l / radix ^ d, ?_, ?_⟩
    · have he (n : ℕ) : shift n d = n / radix ^ d := by
          change n >>> (80*d) = _
          rw [Nat.shiftRight_eq_div_pow, pow_mul]
          rfl
      rw [he, mul_comm (radix ^ i), mul_assoc, add_comm,
          Nat.add_mul_div_left _ _ hp, add_comm]
    apply le_of_mul_le_mul_right _ hp
    calc
        _ = l / radix ^ d * radix ^ d * radix := by ring
        _ ≤ l * radix := Nat.mul_le_mul_right _ (Nat.div_mul_le_self _ _)
        _ ≤ _ := hl.trans (by exact le_of_eq (by ring))

theorem Lane.widen {i A a u v : ℕ} (h : Lane i A a u) (hu : u ≤ v) : Lane i A a v := by
    obtain ⟨ha, b, l, he, hl⟩ := h
    exact ⟨ha.trans hu, b, l, he, hl.trans (Nat.mul_le_mul_left _ hu)⟩

def agrees (A u : ℕ) (f : ℕ → ℕ) (n : ℕ) : Bool :=
    every (fun i => Nat.blt (slot A i) u && Nat.beq (slot A i) (f i)) n

theorem agrees_spec {A u n : ℕ} {f : ℕ → ℕ} (h : agrees A u f n = true)
        {i : ℕ} (hi : i < n) : Lane i A (f i) u := by
    have valid (j : ℕ) (hj : j < n) : slot A j < u ∧ slot A j = f j := by
        simpa only [Bool.and_eq_true, Nat.blt_eq, Nat.beq_eq] using every_spec h j hj
    obtain ⟨hl, he⟩ := valid i hi
    exact lane_of_slot he (he ▸ hl.le) fun j hj => (valid j (hj.trans hi)).1

def checkConstant : Bool :=
    agrees ones 2 (fun _ => 1) 912 &&
    agrees (flags 912) (half + 1) (fun _ => half) 912 &&
    every (fun j => Nat.beq (slot (Nat.sub (flags 912) (flags 192)) (Nat.add 192 j)) half) 720

def checkRow (r : ℕ) (rev : Bool) : Bool :=
    every (fun x =>
        agrees (ray rev r x) 17592186044416 (rayValue rev r x) 912 &&
        every (fun p => agrees (table rev r p x) 17592186044416
            (tableValue rev r p x) 912) 12) 4

def checkPrice (Q : NatTree) (d p q : ℕ) : Bool :=
    every (fun z => agrees (qcol Q p q z) 70368744177664
        (qValue d p q z) (Nat.sub 912 d)) 3

def moment (rev : Bool) (k t i : ℕ) :=
    mass rev i t * (if k = 0 then 1 else xSqNat (k - 1) t)

def momentBound (k : ℕ) : ℕ := if k = 0 then 1073741824 else 18014398509481984

def checkTotal (rev : Bool) (k n : ℕ) : Bool :=
    agrees (total rev k n) (momentBound k) (fun i =>
        if Nat.beq n 0 then 0 else
        Nat.add (slot (total rev k (Nat.sub n 1)) i) (moment rev k (Nat.sub n 1) i)) 912

structure Inputs : Prop where
    const : checkConstant = true
    rows : ∀ r < 29, ∀ b, checkRow r b = true
    sums : ∀ k < 3, ∀ b, ∀ n ≤ 736, checkTotal b k n = true

def Prices (Q : NatTree) (d : ℕ) : Prop := ∀ p q : Tag, checkPrice Q d p.val q.val = true

theorem both {a b : Bool} (h : (a && b) = true) : a = true ∧ b = true := by
    rwa [Bool.and_eq_true] at h

theorem Inputs.bias (H : Inputs) {i : ℕ} (hi : i < 912) :
        Lane i (flags 912) half (half+1) :=
    agrees_spec (both (both H.const).1).2 hi

theorem Inputs.unit (H : Inputs) {i : ℕ} (hi : i < 912) : Lane i ones 1 2 :=
    agrees_spec (both (both H.const).1).1 hi

theorem Inputs.marked (H : Inputs) {i d : ℕ} (lo : 192 ≤ i+d) (hi : i+d < 912) :
        (active d).testBit (signal i) = true := by
    have e := every_spec (both H.const).2 (i+d-192) (by omega)
    rw [Nat.beq_eq, show Nat.add 192 (i+d-192) = i+d by change 192 + (i+d-192) = i+d; omega] at e
    rw [bit_iff, active, slot_shift, e]

theorem Inputs.price (H : Inputs) (b : Bool) (r : Fin 29) (p : Tag) (x : Corner)
        {i : ℕ} (hi : i < 912) :
        Lane i (table b r.val p.val x.val) (tableValue b r.val p.val x.val i) 17592186044416 :=
    agrees_spec (every_spec (both
        (every_spec (H.rows r.val r.isLt b) x.val x.isLt)).2 p.val p.isLt) hi

theorem Inputs.ray (H : Inputs) (b : Bool) (r : Fin 29) (x : Corner)
        {i : ℕ} (hi : i < 912) :
        Lane i (ray b r.val x.val) (rayValue b r.val x.val i) 17592186044416 :=
    agrees_spec (both (every_spec (H.rows r.val r.isLt b) x.val x.isLt)).1 hi

def cum (rev : Bool) (k n i : ℕ) := ∑ t ∈ Finset.range n, moment rev k t i

theorem Inputs.cumulative (H : Inputs) (b : Bool) {k n i : ℕ} (hk : k < 3)
        (hn : n ≤ 736) (hi : i < 912) :
        Lane i (total b k n) (cum b k n i) (momentBound k) := by
    induction n with
    | zero =>
        have z := agrees_spec (H.sums k hk b 0 hn) hi
        simpa [cum] using z
    | succ n ih =>
        have prev := (ih (by omega)).read (by unfold momentBound radix; split <;> decide)
        have now := agrees_spec (H.sums k hk b (n+1) hn) hi
        change Lane i (total b k (n+1)) (slot (total b k n) i + moment b k n i) _ at now
        rw [prev] at now
        simpa only [cum, Finset.sum_range_succ] using now

end
end Witsenhausen.Anchor.Discharge.CenterStepsCert
