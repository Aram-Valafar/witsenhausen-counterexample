import Discharge.ShapeCert.Trials.Exact

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence

open Shape

def accumulate (T : Columns) (z : ℤ) (g : Predict) :=
    Blocks.values fun j => T.sites (j - z) * g j

variable {z n : ℤ} {p w : Predict} {T : Columns}

theorem accumulated (hz : |z| ≤ 200) (g : Predict) :
        accumulate T z g = Signed.reverse base (M z g) := by
    let f (k : Degree) (j : ℤ) := siteCode (j - z) k * g j
    let b (k : Degree) := base ^ (55 - k.val)
    have eq (j : ℤ) (hj : |j| ≤ 900) : T.sites (j - z) * g j = ∑ k, f k j * b k := by
        rw [T.sites_eq _ (site_range hz hj), Signed.reverse, Finset.sum_mul]
        exact Finset.sum_congr rfl fun _ _ => mul_right_comm _ _ _
    have h (i : Fin 900) : |(i.val : ℤ) + 1| ≤ 900 := by rw [abs_le]; omega
    rw [accumulate, Blocks.values_eq]
    simp only [sumSites, eq 0 (by decide), fun i => eq _ (h i),
        fun i : Fin 900 => eq (-(↑i.val + 1)) (by rw [abs_neg]; exact h i),
        ← Finset.sum_add_distrib]
    rw [Finset.sum_comm (s := Finset.univ (α := Fin 900))]
    simp only [← add_mul, ← Finset.sum_mul, ← Finset.sum_add_distrib]
    rfl

private theorem radix : 1 < base := by decide +kernel

private theorem capacity : 2 * 56 * 56 * 2 ^ 618 < base := by decide +kernel

def unpack (a : ℤ) (i : Degree) : ℤ :=
    inner ((↑((2 : ℕ) ^ (640 * i.val))) : ℤ) a

theorem unpack_eq {v : Row} (h : ∀ k, |v k| ≤ 2 ^ 618) :
        unpack (Signed.reverse base v) = v := by
    funext i
    let e (j : Degree) : ℤ := if i = j then 1 else 0
    have id : Signed.encode base e = ↑((2 : ℕ) ^ (640 * i.val)) := by
        simp [e, Signed.encode]
        rw [base, pow_mul]
    have lim (k r : Degree) : |e k * v r| ≤ 2 ^ 618 := by
        unfold e
        split
        · rw [one_mul]; exact h r
        rw [zero_mul, abs_zero]
        positivity
    rw [unpack, inner_eq, project, ← id, Signed.dot radix capacity lim]
    simp [e]

def pack (v : Row) :=
    combine true (fun i => v ⟨i % 56, Nat.mod_lt _ (by decide)⟩) 56

theorem pack_eq (v : Row) : pack v = Signed.reverse base v := by
    rw [pack, combine_reverse, Signed.reverse]
    apply Finset.sum_congr rfl
    intro i _
    rw [show (⟨i.val % 56, Nat.mod_lt _ (by decide)⟩ : Degree) = i from
        Fin.ext (Nat.mod_eq_of_lt i.isLt)]

structure Packet where
    c : ℤ
    b : ℤ
    a : ℤ
    loss : ℤ
    gain : ℤ

def Packet.view (q : Packet) : Blend := ⟨unpack q.c, unpack q.b, unpack q.a⟩

structure Packet.Verified (q : Packet) (T : Columns) (z : ℤ) (p w : Predict) : Prop where
    c : q.c = accumulate T z (intercept p w)
    b : q.b = accumulate T z (gradient p w)
    a : q.a = accumulate T z leading
    loss : q.loss = pack (q.view.line z false)
    gain : q.gain = pack (q.view.line z true)

variable {q : Packet}

theorem Packet.Verified.view_eq (h : q.Verified T z p w) (hz : |z| ≤ 200)
        (hp : Bounded p) (hw : Bounded w) :
        q.view = moments z p w := by
    have f (g : Predict) (e : ℕ) (he : e ≤ 297) (hg : ∀ j, |j| ≤ 900 → |g j| ≤ 2 ^ e) :
            unpack (accumulate T z g) = M z g := by
        rw [accumulated hz]
        apply unpack_eq
        intro k
        refine ((m_small hz hg).bound k).trans ?_
        rw [← pow_add]
        exact pow_le_pow_right₀ (by decide) (by omega)
    rw [Packet.view, h.c, h.b, h.a, f _ 297 (by decide) (intercept_bound hp hw),
        f _ 279 (by decide) (gradient_bound hp hw), f _ 256 (by decide) leading_bound]
    rfl

def Packet.compute (q : Packet) (T : Columns) (n : ℤ) (s : Bool) :=
    inner (T.atoms n) (if s then q.gain else q.loss)

theorem Packet.Verified.evaluation (h : q.Verified T z p w)
        (hn : n.natAbs ≤ 15000) (hz : |z| ≤ 200)
        (hp : Bounded p) (hw : Bounded w) (s : Bool) :
        q.compute T n s = eval n ((moments z p w).line z s) := by
    have t : (if s then q.gain else q.loss) = pack (q.view.line z s) := by
        cases s
        · exact h.loss
        exact h.gain
    rw [Packet.compute, t, h.view_eq hz hp hw, pack_eq, T.atoms_eq _ hn, inner_eq, project]
    apply Signed.dot radix capacity
    intro i j
    rw [abs_mul, show (618 : ℕ) = 137 + 481 by decide, pow_add]
    exact mul_le_mul (atom_limit n hn i) ((line_track hn hz hp hw s).bound j)
        (abs_nonneg _) (by positivity)

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence