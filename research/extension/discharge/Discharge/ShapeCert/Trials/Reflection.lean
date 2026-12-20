import Discharge.ShapeCert.Trials.Output
import Discharge.ShapeCert.Trials.Mirror
import Discharge.ShapeCert.Trials.Split

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence

open Shape Detail

def flip (out : Outputs) (i : Bin) (s : Bool) :=
    if s then -out i.rev s else out i.rev s

private theorem forward_mirror {ι κ : Type} [Fintype ι] [Fintype κ]
        {x : Profile ι} {y : Profile κ} {f : κ ≃ ι} {p : Predict}
        (r : Reflect x y f) (h : x.Forward p) : y.Forward (reflected p) := by
    intro j hj
    have q := h (-j) (by rwa [abs_neg])
    rw [(r.totals j).1, (r.totals j).2]
    have eq (a b c : ℤ) : 2 ^ 128 * -a - b * 81920 * -c =
            -(2 ^ 128 * a - b * 81920 * c) := by ring
    simp only [Profile.Accept, reflected, eq, abs_neg]
    exact q

private theorem correct_mirror {x y : Profile Bin} {p w : Predict} {out : Outputs}
        (r : Reflect x y Fin.revPerm) (h : Correct x p w out) :
        Correct y (reflected p) (reflected w) (flip out) := by
    intro i s
    have e := h i.rev s
    simp only [gridValues, r.actions, r.centers, reverse_neg, Fin.revPerm_apply, flip]
    cases s
    · exact e
    simp only [if_true, gridValues, scale, Int.cast_neg, mul_neg, neg_div, abs_le] at e ⊢
    constructor <;> linarith only [e]

def Check.mirror (h : Check) : Check where
    u := h.v
    v := h.u
    p := reflected h.q
    q := reflected h.p
    w := reflected h.w
    left := h.right
    right := h.left
    one := flip h.two
    two := flip h.one

theorem Check.Results.mirror {h : Check} {d : Capture} {j : TrialIndex}
        (v : h.Results (Fixed.left d j) (Fixed.right d j)) (hj : 3770 < j.1.val) :
        h.mirror.Results (Fixed.left d (opposite j)) (Fixed.right d (opposite j)) := by
    obtain ⟨a, b⟩ := twin d j hj
    exact ⟨forward_mirror a v.r, forward_mirror b v.l, forward_mirror (swap_pair a b) v.w,
        correct_mirror a v.two, correct_mirror b v.one⟩

def flipSummary (s : Summary) : Summary := ⟨-s.atom, -s.gain, s.loss, s.cost⟩

private theorem reverse_size (g : Bin → ℤ) :
        Summary.size (fun i => g i.rev) = Summary.size g := by
    rw [Summary.size_eq, Summary.size_eq, tally, tally]
    conv => rhs; rw [← Equiv.sum_comp Fin.revPerm]
    exact Finset.sum_congr rfl fun i _ => by rw [size_reversed i, Fin.revPerm_apply]

private theorem negate_size (g : Bin → ℤ) :
        Summary.size (fun i => -g i.rev) = -Summary.size g := by
    rw [← reverse_size g, Summary.size_eq, Summary.size_eq]
    simp only [tally, mul_neg, Finset.sum_neg_distrib]

private theorem no_tie {s : Summary} (h : (5 * s.gain) % 2 ^ 21 ≠ 0) (x : Detail) (i : Bin) :
        -(((s.offset x i - s.adjustment x i) * 2 ^ 30 + unit / 2) / unit) =
        ((-s.offset x i - -s.adjustment x i) * 2 ^ 30 + unit / 2) / unit := by
    let p := s.offset x i - s.adjustment x i
    have e : (p * 2 ^ 30 + unit / 2) % unit ≠ 0 := by
        intro he
        let k := (p * 2 ^ 30 + unit / 2) / unit
        have div : p * 2 ^ 30 + unit / 2 = unit * k := by
            have u := Int.emod_add_mul_ediv (p * 2 ^ 30 + unit / 2) unit
            rw [he, zero_add] at u
            exact u.symm
        have d : 5 * s.gain = 2 ^ 21 * (5 * 2 ^ 25 * k - 5 * 2 ^ 24 -
                2 ^ 21 * (2 ^ 21 * x.atom i - s.atom) + 5 * x.gain i) := by
            norm_num [p, Summary.offset, Summary.adjustment, unit] at div
            linarith only [div]
        exact h (Int.emod_eq_zero_of_dvd ⟨_, d⟩)
    change -((p * 2 ^ 30 + unit / 2) / unit) = _
    rw [show -s.offset x i - -s.adjustment x i = -p by unfold p; ring]
    norm_num [unit] at e ⊢
    omega

private theorem summary_mirror {s : Summary} {x y : Detail} {p : Bin → ℤ}
        (v : s.Valid x p) (h : (5 * s.gain) % 2 ^ 21 ≠ 0)
        (a : ∀ i, y.atom i = -x.atom i.rev) (b : ∀ i, y.gain i = -x.gain i.rev)
        (l : ∀ i, y.loss i = x.loss i.rev) :
        (flipSummary s).Valid y (fun i => -p i.rev) := by
    have f (i : Bin) : (flipSummary s).offset y i = -s.offset x i.rev := by
        rw [Summary.offset, Summary.offset, a]
        simp only [flipSummary]
        ring
    have g (i : Bin) : (flipSummary s).adjustment y i = -s.adjustment x i.rev := by
        rw [Summary.adjustment, Summary.adjustment, b, f]
        simp only [flipSummary]
        ring
    constructor
    · rw [funext a, negate_size x.atom, ← v.avg]
      rfl
    · rw [funext b, negate_size x.gain, ← v.grad]
      rfl
    · rw [funext l, reverse_size x.loss, ← v.val]
      rfl
    · change s.cost = _
      rw [v.charge, Summary.costOf, Summary.costOf]
      simp only [f, g, neg_sq]
      exact (reverse_size (fun i => s.offset x i ^ 2 + s.adjustment x i ^ 2)).symm
    apply Blocks.check_intro
    intro k _ _
    let i := Blocks.index k
    have e := Blocks.verify_ok v.projection i.rev
    change (flipSummary s).checks y (fun j => -p j.rev) i = true
    simp only [Summary.checks, decide_eq_true_eq, f, g, abs_neg] at e ⊢
    exact ⟨e.1, (congrArg Neg.neg e.2).trans (no_tie h x i.rev)⟩

def flipBid (u v : ℤ) (B : BidLine) : BidLine :=
    ⟨u, v, fun i => -B.right i.rev, fun i => -B.left i.rev⟩

theorem Check.Results.flipped {h : Check} {d : Capture} {j : TrialIndex} {B : BidLine}
        {l r : Summary} {u v : ℤ}
        (ok : h.Results (Fixed.left d j) (Fixed.right d j))
        (hj : 3770 < j.1.val)
        (hl : l.Valid (h.lData d j) B.left) (hr : r.Valid (h.rData d j) B.right)
        (pl : (5 * l.gain) % 2 ^ 21 ≠ 0) (pr : (5 * r.gain) % 2 ^ 21 ≠ 0)
        (prices : (flipBid u v B).priceOK (h.mirror.lData d (opposite j))
            (h.mirror.rData d (opposite j)) (flipSummary r) (flipSummary l) = true) :
        (flipBid u v B).asQuote.Below (recorded d.book (opposite j)) := by
    obtain ⟨a, b⟩ := twin d j hj
    apply (ok.mirror hj).bid _ _ _ _ _ prices
    · apply summary_mirror hr pr (fun i => a.actions i) _ (fun _ => rfl)
      intro i
      change 2 * -h.two i.rev true = -(2 * h.two i.rev true)
      exact mul_neg _ _
    apply summary_mirror hl pl (fun i => b.actions i) _ (fun _ => rfl)
    intro i
    change 2 * -h.one i.rev true = -(2 * h.one i.rev true)
    exact mul_neg _ _
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence