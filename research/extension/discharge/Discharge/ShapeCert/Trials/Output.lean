import Discharge.ShapeCert.Trials.Corrections

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence

open Shape Frozen Detail

def summaryInput (s : ℤ) (x : Profile Bin) (r : Outputs) : Detail :=
    ⟨s, x.atom, fun i => 2 * r i true, fun i => 2 * r i false⟩

noncomputable def adjusted (r : Outputs) (base : Samples Bin) (i : Bin) (s : Bool) :=
    (r i s : ℝ) / 2 ^ 56 + base i s / 2

private theorem decode {s : ℤ} {x : Profile Bin} {m : Weights Bin} {a c : Bin → ℝ}
        (model : x.Models m a c) (mass : m.total = s / (2 ^ 24 : ℝ))
        (weights : ∀ i, x.weight i = s * binSize i)
        (r : Outputs) (b : Samples Bin) (w : Samples (Bin ⊕ Bin)) (f : Bin → Bin ⊕ Bin)
        (eq : ∀ i, w (f i) = adjusted r b i) :
        (summaryInput s x r).Decodes m a (diff b w f)
            (fun i => w (f i) false - b i false / 2) := by
    refine ⟨mass, ?_, model.actions, ?_, ?_⟩
    · intro i
      rw [model.weights, weights, Int.cast_mul]
      rfl
    all_goals
        intro i
        simp only [summaryInput, diff, eq, adjusted, Int.cast_mul, Int.cast_ofNat]
        ring

private theorem near_grid {x : Profile Bin} {m : Weights Bin} {a c : Bin → ℝ}
        {p : Predict} (model : x.Models m a c) (hc : Close a c) (hu : m.total ≤ 1)
        (big : ∀ i, 1e-11 ≤ m.w i) (ok : x.Forward p) :
        Near m a c (gridValues x p) := by
    apply Factors.near hc hu big (model.forward hc ok)
    intro i s
    rw [model.actions, model.centers, reverse_decode, gridValues, scale, sub_self, abs_zero]
    norm_num

private theorem benefit_add (m n : Weights Bin)
        (l r : Samples Bin) (w : Samples (Bin ⊕ Bin)) :
        loss (m.join n) w - loss m l / 2 - loss n r / 2 =
        (∑ i, m.w i * (w (.inl i) false - l i false / 2)) +
        (∑ i, n.w i * (w (.inr i) false - r i false / 2)) := by
    simp only [loss, Weights.join, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr,
        mul_sub, ← mul_div_assoc, Finset.sum_sub_distrib, ← Finset.sum_div]
    ring


namespace Check

variable (h : Check) (d : Capture) (j : TrialIndex)

def lData := summaryInput (d.share j.1) (Fixed.left d j) h.one
def rData := summaryInput (2 ^ 24 - d.share j.1) (Fixed.right d j) h.two

variable {h d j}

private theorem unit_mass (d : Capture) (j : TrialIndex) :
        (firstMass d.book j).total + (secondMass d.book j).total = 1 := by
    simp only [firstMass, secondMass, Weights.total_scale, Mesh.unit]
    ring

theorem Valid.at_trial {T : Columns}
        (v : h.Valid T (Fixed.left d j) (Fixed.right d j) (origin d j true) (origin d j false)) :
        h.Results (Fixed.left d j) (Fixed.right d j) := by
    have e := unit_mass d j
    obtain ⟨f, g⟩ := close d j
    exact v.results
        ((left_models d j).limits f (by linarith only [e, (secondMass d.book j).positive])
            (fun _ => rfl))
        ((right_models d j).limits g (by linarith only [e, (firstMass d.book j).positive])
            (fun _ => rfl))

theorem Results.below
        (v : h.Results (Fixed.left d j) (Fixed.right d j))
        (hs : (h.lData d j).Small) (ht : (h.rData d j).Small) :
        (rounded (h.lData d j) (h.rData d j)).Below (recorded d.book j) := by
    let x := Fixed.left d j
    let y := Fixed.right d j
    let l := gridValues x h.p
    let r := gridValues y h.q
    let w := Sum.elim (adjusted h.one l) (adjusted h.two r)
    have m : (firstMass d.book j).total = d.share j.1 / (2 ^ 24 : ℝ) := by
        rw [firstMass, Weights.total_scale, Mesh.unit, mul_one]
        rfl
    have n : (secondMass d.book j).total = ↑(2 ^ 24 - d.share j.1 : ℤ) / (2 ^ 24 : ℝ) := by
        rw [secondMass, Weights.total_scale, Mesh.unit, mul_one]
        change 1 - (d.share j.1 : ℝ) / 2 ^ 24 = _
        push_cast
        ring
    have L := decode (left_models d j) m (fun _ => rfl) h.one l w .inl (fun _ => rfl)
    have R := decode (right_models d j) n (fun _ => rfl) h.two r w .inr (fun _ => rfl)
    obtain ⟨u, t, z⟩ := masses d j
    obtain ⟨a, b⟩ := close d j
    have e := unit_mass d j
    have mass : ((firstMass d.book j).join (secondMass d.book j)).total ≤ 1 := by
        simp only [Weights.join, Weights.total, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr]
        exact e.le
    have model := (left_models d j).join (right_models d j)
    apply trial_below (w := w)
        (near_grid (left_models d j) a (by linarith only [e, (secondMass d.book j).positive]) u v.l)
        (near_grid (right_models d j) b (by linarith only [e, (firstMass d.book j).positive]) t v.r)
    · apply Factors.near (a.join b) mass z (model.forward (a.join b) v.w)
      intro i s
      rw [model.actions, model.centers, reverse_decode]
      cases i with
      | inl i => exact v.one i s
      | inr i => exact v.two i s
    refine ⟨?_, ?_, L.component_ok, R.component_ok, L.small hs, R.small ht⟩
    · rw [benefit_add]
      exact net_le L R
    change (∑ i, (firstMass d.book j).w i * diff l w .inl i) + _ ≤ _
    rw [L.rate]
    simpa only [rate, rateDen, Int.cast_mul, Int.cast_pow, Int.cast_ofNat] using
        slope_ge (h.lData d j) (h.rData d j)

theorem Results.bid (B : BidLine) (l r : Summary)
        (v : h.Results (Fixed.left d j) (Fixed.right d j))
        (hl : l.Valid (h.lData d j) B.left)
        (hr : r.Valid (h.rData d j) B.right)
        (prices : B.priceOK (h.lData d j) (h.rData d j) l r = true) :
        B.asQuote.Below (recorded d.book j) := by
    rw [B.decode _ _ _ _ hl hr prices]
    exact v.below hl.vector.1 hr.vector.1

end Check
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence