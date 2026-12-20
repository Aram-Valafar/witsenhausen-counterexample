import Discharge.ShapeCert.Trials.Offer

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit

open Shape

structure Table where
    impulse : ℤ
    left : PriceData
    right : PriceData

def readPrice (v : ℕ → ℕ) (i : ℕ) : PriceData :=
    ⟨v i, v (i+1), scalar v (i+2)⟩

def readTable (v : ℕ → ℕ) : Table := ⟨v 0, readPrice v 1, readPrice v 4⟩

structure Table.Valid (u : Table) (j : ℤ) : Prop where
    impulse : (capture.price j).impulse = u.impulse
    left : u.left.Valid (capture.price j).left
    right : u.right.Valid (capture.price j).right

def Rates (j : ℤ) (row : List Rate) : Prop :=
    ∀ v ∈ row, ∃ k, Paired v j k

theorem Rates.nil (j : ℤ) : Rates j [] := by
    intro _ h
    contradiction

def matchRate (a b : Rate) : Bool :=
    decide (a.share = b.share ∧ a.base = b.base ∧ a.slope = b.slope)

theorem matchRate.eq {a b : Rate} (h : matchRate a b = true) : a = b := by
    cases a
    cases b
    simp only [matchRate, decide_eq_true_eq] at h
    simp only [h.1, h.2.1, h.2.2]

theorem Table.Valid.prepend {u : Table} {j : ℤ} {k : TrialIndex} {q : Pair}
        {v : Rate} {row : List Rate}
        (ok : u.Valid j) (p : q.Valid k)
        (e : matchRate (q.bill u.left.charge u.right.charge) v = true)
        (rest : Rates j row) : Rates j (v :: row) := by
    intro w hw
    rcases List.mem_cons.mp hw with rfl | h
    · rw [← matchRate.eq e]
      exact ⟨k, p j _ _ ⟨u.left, ok.left, rfl⟩ ⟨u.right, ok.right, rfl⟩⟩
    exact rest w h

def flat (p : PriceData) (e : Bin → ℤ) :=
    Blocks.verify (matchPrice p e) = true

theorem fromFields {p : PriceData} {e : Bin → ℤ} (test : flat p e)
        (total : p.total = ↑(inner packedWeights p.reverse) - 2 ^ 37) :
        p.Valid e := by
    have f (i : Bin) := Blocks.verify_ok test i
    simp only [matchPrice, decide_eq_true_eq] at f
    have h (i : Bin) : (field p.reverse (1023 - i.val) : ℤ) = e i + (↑(2 ^ 16 : ℕ) : ℤ) := by
        norm_num
        exact (f i).2.1
    have limit (j : ℕ) (hj : j ≤ 1023) : field p.reverse j ≤ 2 ^ 17 := by
        let i : Bin := ⟨1023-j, by omega⟩
        have a := (f i).2.1.trans_le (f i).2.2
        have b : 1023 - i.val = j := Nat.sub_sub_self hj
        rw [b] at a
        exact_mod_cast a
    refine ⟨test, ?_⟩
    rw [total, ← totals limit (by decide) h]
    norm_num
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit