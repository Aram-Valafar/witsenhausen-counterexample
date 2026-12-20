import Discharge.ShapeCert.Trials.Invoice

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

open Shape

/-- Reflect a finite experiment through the origin. The likelihood is
even in the two offsets together, and the slope is odd. -/
private theorem sign_pair (n : ℤ) (k : Degree) :
        signCode (-n) k = (-1 : ℤ) ^ k.val * signCode n k ∨ n = 0 := by
    rcases lt_trichotomy n 0 with h | h | h
    · left
      simp only [signCode, if_pos h, if_neg (not_lt.mpr (neg_nonneg.mpr h.le))]
      rw [← sq, ← pow_mul, mul_comm, pow_mul]
      norm_num
    · exact Or.inr h
    left
    simp only [signCode, if_neg h.not_gt, if_pos (neg_neg_of_pos h), mul_one]

theorem atom_neg (n : ℤ) (k : Degree) :
        atomCode (-n) k = (-1 : ℤ) ^ k.val * atomCode n k := by
    rcases sign_pair n k with e | e
    · rw [atomCode, atomCode, e, Int.natAbs_neg, mul_assoc]
    subst n
    cases hk : k.val with
    | zero => simp
    | succ j => simp [atomCode, hk, atomColumn, column, shorten]

theorem site_neg (n : ℤ) (k : Degree) :
        siteCode (-n) k = (-1 : ℤ) ^ k.val * siteCode n k := by
    rcases sign_pair n k with e | e
    · rw [siteCode, siteCode, e, Int.natAbs_neg, mul_assoc]
    subst n
    cases hk : k.val with
    | zero => simp
    | succ j => simp [siteCode, hk, siteColumn, column, shorten]

theorem density_neg (n j : ℤ) : densityCode (-n) (-j) = densityCode n j := by
    apply Finset.sum_congr rfl
    intro k _
    rw [atom_neg, site_neg, mul_mul_mul_comm, ← sq, ← pow_mul, mul_comm k.val, pow_mul]
    norm_num

def reflected (p : ℤ → ℤ) (j : ℤ) := -p (-j)

private theorem reflect_sum (f : ℤ → ℤ) :
        sumSites (fun j => f (-j)) = sumSites f := by
    simp only [sumSites, neg_zero, neg_neg]
    exact congrArg (f 0 + ·) (Finset.sum_congr rfl fun _ _ => add_comm _ _)

theorem reverse_neg (s : Bool) (a z : ℤ) (p : ℤ → ℤ) :
        reverseCode s (-a) (-z) (reflected p) =
        if s then -reverseCode s a z p else reverseCode s a z p := by
    conv => lhs; rw [reverseCode, ← reflect_sum]
    have e (j : ℤ) : -j - -z = -(j-z) := by ring
    have u : -a - 2048 * -z = -(a - 2048 * z) := by ring
    have v (j : ℤ) : polynomial s (-a) (reflected p (-j)) (-j) =
            if s then -polynomial s a (p j) j else polynomial s a (p j) j := by
        cases s <;> simp only [polynomial, reflected, neg_neg, if_true, Bool.false_eq_true,
            if_false] <;> ring
    simp only [u, e, density_neg, v]
    cases s
    · rfl
    simp only [reverseCode, sumSites, if_true, mul_neg, ← neg_add, Finset.sum_neg_distrib]

variable {ι κ : Type}

structure Reflect (x : Profile ι) (y : Profile κ) (f : κ ≃ ι) : Prop where
    weights : ∀ i, y.weight i = x.weight (f i)
    actions : ∀ i, y.atom i = -x.atom (f i)
    centers : ∀ i, y.center i = -x.center (f i)

def Report.reflect (p : Report ι) (f : κ ≃ ι) : Report κ where
    prediction := reflected p.prediction
    result i s := if s then -p.result (f i) s else p.result (f i) s

namespace Reflect

variable {x : Profile ι} {y : Profile κ} {f : κ ≃ ι}

theorem kernel (h : Reflect x y f) (i : κ) (j : ℤ) :
        densityCode (y.delta i) (j - y.center i) =
        densityCode (x.delta (f i)) (-j - x.center (f i)) := by
    have e : y.delta i = -x.delta (f i) := by
        rw [Profile.delta, Profile.delta, h.actions, h.centers]
        ring
    rw [e, h.centers, show j - -x.center (f i) = -(-j - x.center (f i)) by ring, density_neg]

variable [Fintype ι] [Fintype κ]

theorem totals (h : Reflect x y f) (j : ℤ) :
        y.moment 1 j = x.moment 1 (-j) ∧ y.moment y.atom j = -x.moment x.atom (-j) := by
    unfold Profile.moment
    constructor
    · rw [← Equiv.sum_comp f]
      simp only [h.weights, h.kernel, Pi.one_apply]
    rw [← Equiv.sum_comp f, ← Finset.sum_neg_distrib]
    simp only [h.weights, h.actions, h.kernel, mul_neg]

theorem report (h : Reflect x y f) {p : Report ι} (w : p.Valid x) :
        (p.reflect f).Valid y := by
    constructor
    · intro j hj
      have q := w.forward (-j) (by rwa [abs_neg])
      rw [(h.totals j).1, (h.totals j).2]
      have eq (a b c : ℤ) : 2 ^ 128 * -a - b * 81920 * -c =
              -(2 ^ 128 * a - b * 81920 * c) := by ring
      simp only [Profile.Accept, Report.reflect, reflected, eq, abs_neg]
      exact q
    intro i s
    rw [h.actions, h.centers]
    change Round (reverseCode s _ _ (reflected p.prediction))
        (if s then -p.result (f i) s else p.result (f i) s)
    rw [reverse_neg]
    have e := w.reverse (f i) s
    cases s
    · exact e
    have u (a b : ℤ) : 39894228040143267794 * -a * 2 ^ 56 - -b * 10 ^ 20 * chargeDen =
            -(39894228040143267794 * a * 2 ^ 56 - b * 10 ^ 20 * chargeDen) := by ring
    simp only [if_true, Round, u, abs_neg]
    exact e

end Reflect

def opposite (i : TrialIndex) : TrialIndex := (i.1.rev, i.2)

def switch : (Bin ⊕ Bin) ≃ (Bin ⊕ Bin) :=
    (Equiv.sumCongr Fin.revPerm Fin.revPerm).trans (Equiv.sumComm _ _)

theorem swap_pair {x y u v : Profile Bin}
        (h : Reflect y u Fin.revPerm) (g : Reflect x v Fin.revPerm) :
        Reflect (x.join y) (u.join v) switch := by
    constructor
    · rintro (i|i)
      · exact h.weights i
      exact g.weights i
    · rintro (i|i)
      · exact h.actions i
      exact g.actions i
    rintro (i|i)
    · exact h.centers i
    exact g.centers i

set_option maxHeartbeats 1000000 in
set_option maxRecDepth 8192 in
theorem size_reversed (i : Bin) : binSize i = binSize i.rev := by
    suffices ∀ i : Bin, binSize i = binSize i.rev from this i
    decide +kernel

theorem twin (d : Capture) (j : TrialIndex) (hj : 3770 < j.1.val) :
        Reflect (right d j) (left d (opposite j)) Fin.revPerm ∧
        Reflect (left d j) (right d (opposite j)) Fin.revPerm := by
    have lt : (opposite j).1.val < 3770 := by
        simp only [opposite, Fin.val_rev]
        omega
    have ge : ¬ j.1.val < 3770 := by omega
    have eq : d.row (opposite j).1 = d.row j.1 := by
        have e : Capture.index (opposite j).1 = Capture.index j.1 := by
            apply Fin.ext
            simp only [Capture.index, if_pos lt, if_neg ge]
            simp only [opposite, Fin.val_rev]
            omega
        unfold Capture.row
        congr 1
        exact congrArg Fin.val e
    constructor <;> constructor <;> intro i
    all_goals
        simp only [left, right, origin, Capture.share, Capture.atom, Capture.base,
            Capture.side, if_pos lt, if_neg ge, eq, Fin.revPerm_apply, neg_neg, Bool.false_eq_true,
            if_false, if_true, Bool.not_false, Bool.not_true,
            show (opposite j).2 = j.2 from rfl, size_reversed i]
    all_goals first | rfl | ring

theorem Trial.Valid.mirror {d : Capture} {j : TrialIndex} {T : Columns} {P : Trial}
        (v : P.Valid T (Fixed.left d j) (Fixed.right d j) (origin d j true) (origin d j false))
        (hj : 3770 < j.1.val) :
        (P.r.reflect Fin.revPerm).Valid (Fixed.left d (opposite j)) ∧
        (P.l.reflect Fin.revPerm).Valid (Fixed.right d (opposite j)) ∧
        (P.w.reflect switch).Valid
            ((Fixed.left d (opposite j)).join (Fixed.right d (opposite j))) := by
    have e : (firstMass d.book j).total + (secondMass d.book j).total = 1 := by
        simp only [firstMass, secondMass, Weights.total_scale, Mesh.unit]
        ring
    obtain ⟨f, g⟩ := close d j
    obtain ⟨l, r, w⟩ := v.results
        ((left_models d j).limits f (by linarith only [e, (secondMass d.book j).positive])
            (fun _ => rfl))
        ((right_models d j).limits g (by linarith only [e, (firstMass d.book j).positive])
            (fun _ => rfl))
    obtain ⟨a, b⟩ := twin d j hj
    exact ⟨a.report r, b.report l, (swap_pair a b).report w⟩

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed