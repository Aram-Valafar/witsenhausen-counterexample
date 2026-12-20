import Discharge.ShapeCert.Trials.Blocks

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

open Shape

set_option exponentiation.threshold 1024

/-- Intermediates are supplied as integers, with separate equalities so
the forward transform is checked only once for each side. -/
structure Forward where
    mass : ℤ
    moment : ℤ

namespace Forward

def computed (T : Columns) (x : Profile Bin) (g : Bin → ℤ) :=
    Blocks.bins (fun i => x.weight i * T.atoms (x.delta i) * g i)

structure Valid (u : Forward) (T : Columns) (x : Profile Bin) : Prop where
    mass : u.mass = computed T x 1
    moment : u.moment = computed T x x.atom

def accepts (n w p : ℤ) : Bool :=
    decide (|p| ≤ 6 * 2 ^ 128 ∧
        |2 ^ 128 * n - w * 81920 * p| * 10 ^ 33 ≤ 81920 * 2 ^ 445)

def tests (T : Columns) (u v : Forward) (a b : ℤ) (l r w : ℤ → ℤ) (j : ℤ) : Bool :=
    let x := T.sites (j - a)
    let y := T.sites (j - b)
    let n := inner u.moment x
    let m := inner u.mass x
    let q := inner v.moment y
    let s := inner v.mass y
    accepts n m (l j) && accepts q s (r j) && accepts (n + q) (m + s) (w j)

variable {x y : Profile Bin} {a b : ℤ} {T : Columns} {u v : Forward} {l r w : ℤ → ℤ}

private theorem fields (e : u.Valid T x) (h : Limits x a) {j : ℤ} (hj : |j| ≤ 900) :
        inner u.moment (T.sites (j - a)) = x.moment x.atom j ∧
        inner u.mass (T.sites (j - a)) = x.moment 1 j := by
    rw [e.moment, e.mass, inner_eq, inner_eq, computed, computed, Blocks.bins_eq,
        Blocks.bins_eq]
    exact ⟨T.forward h _ h.atom j hj, T.forward h _ (by intro; norm_num) j hj⟩

theorem sufficient (eu : u.Valid T x) (ev : v.Valid T y)
        (hx : Limits x a) (hy : Limits y b)
        (ok : Blocks.grid (tests T u v a b l r w) = true) :
        x.Forward l ∧ y.Forward r ∧ (x.join y).Forward w := by
    have each (j : ℤ) (hj : |j| ≤ 900) :
            (Profile.Accept (x.moment x.atom j) (x.moment 1 j) (l j) ∧
            Profile.Accept (y.moment y.atom j) (y.moment 1 j) (r j)) ∧
            Profile.Accept ((x.join y).moment (x.join y).atom j)
                ((x.join y).moment 1 j) (w j) := by
        have e := Blocks.grid_ok ok j hj
        have q : (1 : Bin ⊕ Bin → ℤ) = Sum.elim (1 : Bin → ℤ) (1 : Bin → ℤ) := by
            funext i
            cases i <;> rfl
        change _ ∧ Profile.Accept ((x.join y).moment (Sum.elim x.atom y.atom) j) _ _
        rw [q, Profile.moment_join, Profile.moment_join]
        simpa only [Profile.Accept, tests, accepts, Bool.and_eq_true, decide_eq_true_eq,
            (fields eu hx hj).1, (fields eu hx hj).2,
            (fields ev hy hj).1, (fields ev hy hj).2] using e
    exact ⟨fun j hj => (each j hj).1.1, fun j hj => (each j hj).1.2,
        fun j hj => (each j hj).2⟩

end Forward

structure Backward where
    term : Bool → Fin 4 → ℤ

namespace Backward

def computed (T : Columns) (z : ℤ) (p : ℤ → ℤ) (s : Bool) (r : Fin 4) :=
    Blocks.values fun j => T.sites (j - z) * coeff s (p j) j r

def Valid (q : Backward) (T : Columns) (z : ℤ) (p : ℤ → ℤ) :=
    ∀ s r, q.term s r = computed T z p s r

def applyAt (q : Backward) (s : Bool) (a basis : ℤ) :=
    let m := fun r => inner basis (q.term s r)
    m 0 + a * (m 1 + a * (m 2 + a * m 3))

def roundedAt (x y : ℤ) : Bool :=
    decide (|x| ≤ 100000 * chargeDen ∧
        |39894228040143267794 * x * 2 ^ 56 - y * 10 ^ 20 * chargeDen| * 10 ^ 16 ≤
            chargeDen * 10 ^ 20 * 2 ^ 56)

def both (T : Columns) (x : Profile Bin) (q : Backward) (out : Bin → Bool → ℤ) (i : Bin) :=
    let a := x.atom i
    let t := T.atoms (x.delta i)
    roundedAt (q.applyAt false a t) (out i false) && roundedAt (q.applyAt true a t) (out i true)

variable {T : Columns} {x : Profile Bin} {z : ℤ} {p : ℤ → ℤ} {q : Backward}

theorem evaluation (e : q.Valid T z p) (h : Limits x z) (s : Bool) (i : Bin) :
        q.applyAt s (x.atom i) (T.atoms (x.delta i)) = T.evaluate s (x.atom i) z p := by
    have m (r : Fin 4) : q.term s r = T.collect s z p r := by
        rw [e, computed, Blocks.values_eq]
        rfl
    simp only [applyAt, m, inner_eq, Profile.delta, h.origin, Columns.evaluate]
    rw [Fin.sum_univ_four]
    norm_num
    ring

theorem at_bins (e : q.Valid T z p) (h : Limits x z)
        (hp : ∀ j, |j| ≤ 900 → |p j| ≤ 6 * 2 ^ 128)
        {out : Bin → Bool → ℤ} (ok : ∀ i, both T x q out i = true) :
        ∀ i s, Round (reverseCode s (x.atom i) (x.center i) p) (out i s) := by
    intro i s
    have a := ok i
    rw [h.origin]
    have u := h.shift i
    rw [Profile.delta, h.origin] at u
    rw [← T.backward s h.center u hp, ← evaluation e h]
    simp only [both, Bool.and_eq_true] at a
    unfold Round
    cases s
    · exact of_decide_eq_true a.1
    exact of_decide_eq_true a.2

end Backward

structure Trial where
    u : Forward
    v : Forward
    l : Report Bin
    r : Report Bin
    w : Report (Bin ⊕ Bin)
    q : Backward
    t : Backward
    s : Backward
    h : Backward

namespace Trial

variable (P : Trial)

def accepted (T : Columns) (a b : ℤ) :=
    Forward.tests T P.u P.v a b P.l.prediction P.r.prediction P.w.prediction

def scanned (T : Columns) (x y : Profile Bin) (i : Bin) :=
    Backward.both T x P.q P.l.result i &&
    Backward.both T y P.t P.r.result i &&
    Backward.both T x P.s (fun i => P.w.result (.inl i)) i &&
    Backward.both T y P.h (fun i => P.w.result (.inr i)) i

structure Valid (T : Columns) (x y : Profile Bin) (a b : ℤ) : Prop where
    left : P.u.Valid T x
    right : P.v.Valid T y
    grid : Blocks.grid (P.accepted T a b) = true
    q : P.q.Valid T a P.l.prediction
    t : P.t.Valid T b P.r.prediction
    s : P.s.Valid T a P.w.prediction
    h : P.h.Valid T b P.w.prediction
    bins : Blocks.verify (P.scanned T x y) = true

variable {P} {T : Columns} {x y : Profile Bin} {a b : ℤ}

theorem Valid.results (v : P.Valid T x y a b) (hx : Limits x a) (hy : Limits y b) :
        P.l.Valid x ∧ P.r.Valid y ∧ P.w.Valid (x.join y) := by
    obtain ⟨A, B, C⟩ := Forward.sufficient v.left v.right hx hy v.grid
    have D (i : Bin) := Blocks.verify_ok v.bins i
    simp only [scanned, Bool.and_eq_true] at D
    have l (j : ℤ) (hj : |j| ≤ 900) := (A j hj).1
    have r (j : ℤ) (hj : |j| ≤ 900) := (B j hj).1
    have w (j : ℤ) (hj : |j| ≤ 900) := (C j hj).1
    refine ⟨⟨A, ?_⟩, ⟨B, ?_⟩, ⟨C, ?_⟩⟩
    · exact Backward.at_bins v.q hx l (fun i => (D i).1.1.1)
    · exact Backward.at_bins v.t hy r (fun i => (D i).1.1.2)
    rintro (i | i)
    · exact Backward.at_bins v.s hx w
          (out := fun i => P.w.result (.inl i)) (fun j => (D j).1.2) i
    exact Backward.at_bins v.h hy w
        (out := fun i => P.w.result (.inr i)) (fun j => (D j).2) i

theorem Valid.below {d : Capture} {j : TrialIndex}
        (v : P.Valid T (Fixed.left d j) (Fixed.right d j) (origin d j true) (origin d j false))
        (hs : (first d j P.l P.w).Small) (ht : (second d j P.r P.w).Small) :
        (rounded (first d j P.l P.w) (second d j P.r P.w)).Below (recorded d.book j) := by
    have e : (firstMass d.book j).total + (secondMass d.book j).total = 1 := by
        simp only [firstMass, secondMass, Weights.total_scale, Mesh.unit]
        ring
    obtain ⟨f, g⟩ := close d j
    obtain ⟨l, r, w⟩ := v.results
        ((left_models d j).limits f (by linarith only [e, (secondMass d.book j).positive])
            (fun _ => rfl))
        ((right_models d j).limits g (by linarith only [e, (firstMass d.book j).positive])
            (fun _ => rfl))
    exact rounded_below l r w hs ht

end Trial

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed