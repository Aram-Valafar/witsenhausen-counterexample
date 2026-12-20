import Discharge.ShapeCert.Trials.KnotTree

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Batch

open Shape

/-- All members of a catalog are reusable for any cut. Its lookup order
is immaterial, since each returned entry carries its own proof. -/
structure Entry where
    pair : Pair
    valid : ∃ k, pair.Valid k

def entry {p : Pair} {k : TrialIndex} (ok : p.Valid k) : Entry := ⟨p,k,ok⟩

abbrev Catalog := ℕ → Entry

/-- Each row header stores tick, impulse and length in 20, 40 and 12 bits.
The 30-byte records store a local catalog index, one sign bit, the share,
the intercept and the slope. Only checked records enter the output. -/
def tick (x : ℕ) : ℕ := x % 2^20
def impulse (x : ℕ) : ℤ := (x >>> 20) % (2^40 : ℕ)
def count (x : ℕ) : ℕ := (x >>> 60) % 2^12
def record (x i : ℕ) := x >>> (72 + 240*i)
def index (r : ℕ) := r % 2^17
def mirror (r : ℕ) := Nat.beq ((r >>> 17) % 2) 1

def rate (r : ℕ) : Rate :=
    ⟨(r >>> 18) % (2^24 : ℕ), (↑((r >>> 42) % 2^99 : ℕ) : ℤ) - 2^98,
        (↑((r >>> 141) % 2^99 : ℕ) : ℤ) - 2^98⟩

noncomputable def bill (p : Pair) (j : ℤ) : Rate :=
    let t := KnotTree.table j
    p.bill t.left.charge t.right.charge

noncomputable def offer (c : Catalog) (j : ℤ) (r : ℕ) : Rate :=
    let e := c (index r)
    if mirror r then (bill e.pair (-j)).flip else bill e.pair j

theorem offer_ok {j : ℤ} (h : KnotTree.needed j = true) (c : Catalog) (r : ℕ) :
        ∃ k, Paired (offer c j r) j k := by
    obtain ⟨k, ok⟩ := (c (index r)).valid
    have p (t : ℤ) (v : KnotTree.needed t = true) :
            Paired (bill (c (index r)).pair t) t k := by
        have a := KnotTree.valid t v
        exact ok t _ _ ⟨_, a.left, rfl⟩ ⟨_, a.right, rfl⟩
    unfold offer
    dsimp only
    split
    · have hm : KnotTree.needed (-j) = true := by
          unfold KnotTree.needed at *
          rwa [Int.natAbs_neg]
      have b := (p _ hm).reverse_pair
      rw [neg_neg] at b
      exact ⟨_, b⟩
    exact ⟨_, p _ h⟩

def values (x : ℕ) : ℕ → ℕ → List Rate
    | 0, _ => []
    | n+1, i => rate (record x i) :: values x n (i+1)

noncomputable def test (c : Catalog) (j : ℤ) (x : ℕ) : ℕ → ℕ → Bool
    | 0, _ => true
    | n+1, i =>
        let r := record x i
        matchRate (offer c j r) (rate r) && test c j x n (i+1)

theorem values_ok {c : Catalog} {j : ℤ} {x n i : ℕ}
        (h : KnotTree.needed j = true) (e : test c j x n i = true) :
        Rates j (values x n i) := by
    induction n generalizing i with
    | zero => exact Rates.nil _
    | succ n ih =>
        rw [test, Bool.and_eq_true] at e
        intro v hv
        rw [values] at hv
        rcases List.mem_cons.mp hv with rfl | m
        · rw [← matchRate.eq e.1]
          exact offer_ok h _ _
        exact ih e.2 _ m

noncomputable def passes (c : Catalog) (x : ℕ) : Bool :=
    let j := tick x
    Nat.beq x 0 ||
        (KnotTree.needed (↑j) && decide (KnotTree.impulse j = impulse x) &&
        test c (↑j) x (count x) 0)

structure Group where
    height : ℕ
    data : ℕ → ℕ
    locate : ℕ → ℕ

namespace Group

variable (g : Group)

def find (j : ℤ) : ℕ := g.data (g.locate j.natAbs % (2 ^ g.height))

def here (j : ℤ) : Bool :=
    let x := g.find j
    decide (x ≠ 0 ∧ tick x = j.natAbs)

def atTick (j : ℤ) : List Rate :=
    let x := g.find j
    let vs := values x (count x) 0
    if g.here j then if j < 0 then vs.map Rate.flip else vs else []

noncomputable def cash (j : ℤ) : ℤ :=
    if g.here j then impulse (g.find j) else capture.impulse j.natAbs

def Passed (c : Catalog) :=
    Gauss.checkBlock (fun i => passes c (g.data i)) g.height 0 = true

variable {g} {c : Catalog}

theorem passed_at (h : g.Passed c) (j : ℤ) (hj : g.here j = true) :
        Rates (↑j.natAbs) (values (g.find j) (count (g.find j)) 0) ∧
        capture.impulse j.natAbs = impulse (g.find j) := by
    have f : passes c (g.find j) = true :=
        Gauss.block_ok (test := fun i => passes c (g.data i)) (depth := g.height)
            (start := 0) (i := g.locate j.natAbs % 2^g.height) h (Nat.zero_le _)
            (by rw [zero_add]; exact Nat.mod_lt _ (Nat.two_pow_pos _))
    simp only [here, decide_eq_true_eq] at hj
    simp only [passes, hj.2, Bool.or_eq_true, Bool.and_eq_true] at f
    rcases f with z | b
    · exact (hj.1 (Nat.eq_of_beq_eq_true z)).elim
    rw [← KnotTree.impulse_eq]
    exact ⟨values_ok b.1.1 b.2, of_decide_eq_true b.1.2⟩

theorem verified (h : g.Passed c) (j : ℤ) : ∀ v ∈ g.atTick j, ∃ k, Paired v j k := by
    simp only [atTick]
    split
    · rename_i hj
      have t := (passed_at h j hj).1
      split
      · rename_i neg
        intro v hv
        obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hv
        obtain ⟨k, r⟩ := t u hu
        have a := r.reverse_pair
        rw [show -(j.natAbs : ℤ) = j by omega] at a
        exact ⟨_, a⟩
      rw [show (j.natAbs : ℤ) = j by omega] at t
      exact t
    exact Rates.nil _

theorem impulse_ok (h : g.Passed c) (j : ℤ) : (capture.price j).impulse = g.cash j := by
    rw [cash]
    split
    · rename_i hj
      exact (passed_at h j hj).2
    rfl

end Group

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Batch
