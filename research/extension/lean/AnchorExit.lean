import AnchorLead

/-! Forcing an actual jump before the end of the first test interval.
All comparisons include both trace values. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {t c x y z a b : ℝ}

theorem strict_cross (m : Monotone s) (l : rightLim s a < z) (r : z < leftLim s b) :
        ∃ u ∈ Ioo a b, leftLim s u ≤ z ∧ z ≤ rightLim s u := by
    obtain ⟨u,h,k,j⟩ := level_crossing m ((m.le_rightLim le_rfl).trans_lt l)
        (r.trans_le (m.leftLim_le le_rfl))
    exact ⟨u,⟨h.1.lt_of_ne (by rintro rfl; exact l.not_ge j),
        h.2.lt_of_ne (by rintro rfl; exact r.not_ge k)⟩,k,j⟩

/-- The scalar inequality used by the single-atom comparison on the
entire tested range, without reference to the retained encoder. -/
def FirstExit : Prop :=
    ∀ c : ℝ, c+37/8 ∈ Icc (5.5:ℝ) 14 →
        ExitGain (c+37/8) (0.88*(37/8)^2/25) (pooled (c+37/8) (c+9/16))

structure Lead (s g : ℝ → ℝ) (t c : ℝ) : Prop where
    facing : Facing s g
    inputs : t ∈ Icc (-2.5:ℝ) 5
    center : 1.15 < c
    length : c-t ∈ Ioo (2.7:ℝ) 3.85
    fixed : s c = c
    charge : risk g c ≤ 0.14
    left : |rightLim s t-c| ≤ 0.12*(c-t)
    gap : 5.125 < rightLim s t - leftLim s t
    last : ∀ x, t < x → Jump s x → 5 < x

theorem Central.lead {p : Policy} {d : First} {D : CGrid.Table}
        (h : Central p d) (z : CenterCells D) (r : Regular p) (l : Bool) :
        Lead (enc p l) (dec p l) (d.t l) (d.c l) :=
    ⟨r.facing l,h.outer l,h.center_gt z r l,(h.incident l).position,(h.incident l).fixed,
        (h.incident l).risk_le,(h.incident l).contact,(h.incident l).jump_gap.1,
        fun _ e j => h.last r l j e⟩

namespace Lead

variable (h : Lead s g t c)
include h

theorem flat : velocity g c = 0 := by
    simpa only [h.fixed,sub_self,mul_zero] using
        (h.facing.response c).stationary h.facing.moderate

theorem well : Well g c := ⟨h.charge.trans (by norm_num),h.flat⟩

theorem pin (f : FloorCells) : leftLim s c = c ∧ rightLim s c = c :=
    ⟨h.well.unique f h.facing.moderate (h.facing.response.left h.facing.moderate c),
        h.well.unique f h.facing.moderate (h.facing.response.right h.facing.moderate c)⟩

theorem value : envelope s g c = risk g c := by simp [envelope,conditional,h.fixed]

theorem small (w : IncidentCells) (j : Best g x y) (k : |x-c| ≤ 37/8)
        (l : |y-c| ≤ 13/4) : |y-c| < 9/16 ∧ |y-c| ≤ 0.12 * |x-c| :=
    let z := contact w h.facing.moderate h.flat (h.charge.trans (by norm_num)) k l j
    ⟨z.1,z.2.1⟩

theorem growth (w : IncidentCells) (a : c < b) (d : b ≤ c+37/8)
        (e : leftLim s b ≤ c+13/4) :
        risk g c + 0.88*(b-c)^2/25 ≤ envelope s g b := by
    have u := h.facing.response
    rw [← h.value, show (0.88:ℝ) = 1-0.12 by norm_num]
    apply u.growth h.facing.moderate a
    intro x hx
    obtain ⟨l,r⟩ := hx
    have e₁ := u.monotone.leftLim r
    have e₂ := u.monotone.le_leftLim l
    rw [h.fixed] at e₂
    have j := (h.small w (u.left h.facing.moderate x) (abs_le.mpr ⟨by linarith,by linarith⟩)
        (abs_le.mpr ⟨by linarith,by linarith⟩)).2
    rwa [abs_of_nonneg (sub_nonneg.mpr e₂),abs_of_nonneg (sub_nonneg.mpr l.le)] at j

theorem exit (w : IncidentCells) (z : FirstExit) : c+9/16 < leftLim s (c+37/8) := by
    by_contra! e
    have j := h.growth w (by linarith) le_rfl (e.trans (by linarith))
    apply exit_impossible h.facing
        (le_trans (le_add_of_nonneg_left (risk_nonneg g c))
            (show risk g c + 0.88*(37/8)^2/25 ≤ envelope s g (c+37/8) by
                rwa [add_sub_cancel_left] at j))
        _ (remote_left h.facing.response.monotone e)
    exact z c ⟨by linarith [h.center], by linarith [h.inputs.2,h.length.2]⟩

end Lead

structure FirstCross (s g : ℝ → ℝ) (t c b : ℝ) : Prop extends Lead s g t c where
    span : b-c ∈ Ioo (2.35:ℝ) 4.625
    out : 5 < b
    arriving : leftLim s b - c < 9/16
    leaving : 13/4 < rightLim s b - c

theorem Lead.cross (h : Lead s g t c) (w : IncidentCells) (f : FloorCells)
        (z : FirstExit) : ∃ b, FirstCross s g t c b := by
    have r := h.facing.response
    have m := h.facing.moderate
    obtain ⟨b,⟨l,u⟩,j,k⟩ := strict_cross r.monotone
        (show rightLim s c < c+9/16 by rw [(h.pin f).2];linarith) (h.exit w z)
    have b₀ := r.monotone.le_leftLim l
    rw [h.fixed] at b₀
    have right : 13/4 < rightLim s b - c := by
        by_contra! y
        have i := (h.small w (r.right m b) (abs_le.mpr ⟨by linarith,by linarith⟩)
            (abs_le.mpr ⟨by linarith,y⟩)).1
        linarith [(abs_lt.mp i).2]
    have jump : Jump s b := by unfold Jump; linarith
    have fl := (r.floor m f jump).trans_le (show envelope s g b ≤ conditional g b c from r b c)
    have ell : 2.35 < b-c := by
        by_contra! e
        unfold conditional at fl
        nlinarith [h.charge]
    have left := (h.small w (r.left m b) (abs_le.mpr ⟨by linarith,by linarith⟩)
        (abs_le.mpr ⟨by linarith,by linarith⟩)).1
    exact ⟨b,h,⟨ell,by linarith⟩,h.last b (by linarith [h.length.1]) jump,
        (abs_lt.mp left).2,right⟩

namespace FirstCross

variable (h : FirstCross s g t c b)
include h

theorem lt : t < b := by linarith [h.length.1,h.span.1]

theorem tight (w : IncidentCells) (hx : x ∈ Icc t b) (hc : y ∈ Icc (rightLim s t) (leftLim s b))
        (j : Best g x y) : |y-c| ≤ 0.12*|x-c| := by
    obtain ⟨u,v⟩ := hx
    obtain ⟨r,q⟩ := hc
    exact (h.small w j (abs_le.mpr ⟨by linarith [h.length.2],by linarith [h.span.2]⟩)
        (abs_le.mpr ⟨by linarith [h.length.2,(abs_le.mp h.left).1],by linarith [h.arriving]⟩)).2

theorem wall (w : IncidentCells) :
        risk g c + 0.88*(b-c)^2/25 ≤ envelope s g b :=
    h.growth w (by linarith [h.span.1]) (by linarith [h.span.2]) (by linarith [h.arriving])

theorem jump : Jump s b := by unfold Jump; linarith [h.arriving,h.leaving]

theorem tall : Jump s t := by unfold Jump; linarith [h.gap]

theorem bounds :
        c-0.5 ≤ rightLim s t ∧ rightLim s t ≤ c ∧ c ≤ leftLim s b ∧ leftLim s b ≤ c+0.5625 := by
    have m := h.facing.response.monotone
    have l := m.rightLim_le (show t < c by linarith [h.length.1])
    have r := m.le_leftLim (show c < b by linarith [h.span.1])
    rw [h.fixed] at l r
    exact ⟨by linarith [(abs_le.mp h.left).1,h.length.2],l,r,by linarith [h.arriving]⟩

end FirstCross

end

end Witsenhausen.Anchor
