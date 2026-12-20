import Discharge.ShapeCert.Income.Variance

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income

open Shape Cal Gauss Wide Set Packed Transform.Fixed.Debit

set_option maxHeartbeats 2000000
set_option maxRecDepth 2500
set_option exponentiation.threshold 1024

structure Ledger where
    columns : ℕ → ℕ → ℕ
    residual : Plane

deriving instance DecidableEq for Wide
deriving instance DecidableEq for Plane

def probes (word i : ℕ) : ℤ :=
    (((word >>> (20*i)) % 2^20 : ℕ):ℤ)-294912

def codes (t : Tile) (z : ℕ → ℤ) (n k i : ℕ) :=
    code (form t (place i) (z i) n k)

def checkHeight (t : Tile) (K : ℤ) (C : ℕ → ℕ → ℕ) (z : ℕ → ℤ) : Bool :=
    checkBlock (fun i => if i < 1023 then decide (ValidRank t K i (z i)) else true) 10 0 &&
        (List.range 6).all fun n => (List.range (n+1)).all fun k =>
            decide (column (codes t z n k) = C n k + 1)

def checkVariance (t : Tile) (D : Plane) (v : ℕ → ℤ) : Bool :=
    checkBlock (fun i => decide (probeOK (v i))) 10 0 &&
        decide (D = totalPlane (fun i => variance t i (v i)) 10 0)

structure Ledger.Valid (D : Ledger) (m n : ℤ) : Prop where
    dims : dimensions m n
    heights : ∃ z : ℕ → ℤ, checkHeight (tile m n) (reachTick m n) D.columns z = true
    rest : ∃ v : ℕ → ℤ, checkVariance (tile m n) D.residual v = true

variable {t : Tile} {K : ℤ} {C : ℕ → ℕ → ℕ} {z : ℕ → ℤ} {P : Plane}
    {a b : ℝ} {X Y : Wide} {v w : Bin → ℤ} {p q : PriceData}

theorem checkHeight_ok (h : checkHeight t K C z = true) :
        Encodes C (codes t z) ∧ ∀ i : Interior, ValidRank t K i.val (z i.val) ∧
            ∀ n < 6, ∀ k ≤ n, 0 < codes t z n k i.val := by
    simp only [checkHeight,Bool.and_eq_true,List.all_eq_true,List.mem_range,
        decide_eq_true_eq] at h
    have g (n : ℕ) (hn : n < 6) (k : ℕ) (hk : k ≤ n) :
            (∀ i : Interior, 0 < codes t z n k i.val) ∧
                C n k = pack radix (entries (codes t z n k)) := by
        have e := h.2 n hn k (Nat.lt_succ_of_le hk)
        have p := column_ok (u := codes t z n k) (by rw [e]; omega)
        rw [e,Nat.add_sub_cancel] at p
        exact p
    refine ⟨fun n hn k hk => (g n hn k hk).2,fun i =>
        ⟨?_,fun n hn k hk => (g n hn k hk).1 i⟩⟩
    have e := block_ok (i := i.val) h.1 (by omega) (by
        rw [zero_add]; exact Nat.lt_succ_of_lt i.isLt)
    simpa only [if_pos i.isLt,decide_eq_true_eq] using e

theorem checkVariance_ok (ht : t.Inside a b (coord K)) (h : checkVariance t P z = true)
        (hx : X.Holds (unitPos t.a a)) (hy : Y.Holds (unitPos t.b b)) :
        ∃ u, (P.eval X Y).Holds u ∧
           mass a b ^ 2 * u ≤ ∑ i, rankMesh.m.w i ^ 3 * speed a b (middle i) ^ 2 / 12 := by
    simp only [checkVariance,Bool.and_eq_true,decide_eq_true_eq] at h
    rw [h.2]
    refine variance_sum ht z (fun i hi => ?_) hx hy
    exact of_decide_eq_true (block_ok h.1 (Nat.zero_le i) (by simpa using hi))

set_option maxHeartbeats 300000 in
theorem checkMixed_ok (ht : t.Inside a b (coord K)) (h : checkHeight t K C z = true)
        (hp : p.Valid v) (hq : q.Valid w)
        (hx : X.Holds (unitPos t.a a)) (hy : Y.Holds (unitPos t.b b)) :
        (height C p q X Y).Holds
            (∑ i : Interior, delta (fun j => reals 18 v j + reals 18 w j) i *
                rankValue t i (z i.val) a b) ∧
        ∀ i : Interior, rankValue t i (z i.val) a b ≤ -L (Shape.Q a b (boundary i)) := by
    obtain ⟨e,u⟩ := checkHeight_ok h
    constructor
    · have r := height_ok e hp hq hx hy
      simp only [codes] at r
      unfold rankValue
      exact r
    intro i
    have s := (u i).2
    unfold codes at s
    exact rank_lower ht (u i).1 s

end Witsenhausen.Anchor.Discharge.ShapeCert.Income
