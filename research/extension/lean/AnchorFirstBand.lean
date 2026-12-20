import AnchorFirstSlope

/-! The first sharpened slope, gap and outgoing action. These estimates
supply both the second crossing argument and the first pricing band. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Cloud

variable {s g : ℝ → ℝ} {a b c v k W : ℝ}

structure Smooth (s g : ℝ → ℝ) (a b k W : ℝ) : Prop where
    slope : ∃ h < k, Ruling s g a b h
    width : leftLim s b - rightLim s a < W

theorem Smooth.band {p : Policy} {l : Bool} (h : Smooth (enc p l) g a b k W) :
        Band p l a b k W := by
    obtain ⟨t,w,r⟩ := h.slope
    refine ⟨r.ordered,?_,h.width⟩
    intro x hx
    obtain ⟨d,⟨e,f⟩,i⟩ := r.slope hx
    exact ⟨d,⟨e,f.trans_lt w⟩,i⟩

theorem Smooth.ruling (h : Smooth s g a b k W) : Ruling s g a b k := by
    obtain ⟨_,w,r⟩ := h.slope
    exact r.weaken w.le

structure FirstEnd (s g : ℝ → ℝ) (a c b : ℝ) : Prop extends FirstCross s g a c b where
    offset : rightLim s b - b ∈ Ioo (19/8:ℝ) 4
    high : 85/16 < rightLim s b-c
    short : b-c < 31/8
    price : envelope s g b < 0.66
    risk_lt : risk g (rightLim s b) < 0.18

theorem FirstCross.endpoints (w : FirstCross s g a c b) (f : IncidentCells)
        (r : Ruling s g a b 0.0455) (z : FirstSlope) : FirstEnd s g a c b := by
    obtain ⟨p,q,h,u,v⟩ := z.final _ (w.fine r z) (w.distance f z)
    rw [price_eq w.facing] at v
    exact ⟨w,h,q,u,v,p⟩

namespace FirstEnd

variable (w : FirstEnd s g a c b)
include w

theorem start_end : 5.05 < b-a ∧ b-a < 7.725 ∧ b < 12.995 :=
    ⟨by linarith [w.span.1,w.length.1],by linarith [w.length.2,w.short],
        by linarith [w.inputs.2,w.length.2,w.short]⟩

theorem shift (r : Ruling s g a b k) : leftLim s b-c ≤ k*(b-c) := by
    have l : Best g c c := by simpa only [w.fixed] using w.facing.response c
    exact r.compare l (w.facing.response.left w.facing.moderate b)
        w.bounds.2.1 le_rfl w.bounds.2.2.1

theorem pressure (z : FirstSlope) (r : Ruling s g a b 0.0455) :
        Pressure s g a b 1 0.02 := by
    have m := w.facing.moderate
    have t := w.facing.strip w.lt w.tall w.jump
    have y := w.start_end.2.1
    have e : leftLim s b-rightLim s a ≤ 0.406 := by linarith only [r.width,y]
    have g₁ : 5.1 ≤ rightLim s a-leftLim s a := by linarith only [w.gap]
    have g₂ : 5.1 ≤ rightLim s b-leftLim s b :=
        by linarith only [w.shift r,w.high,w.short]
    let A := middlePop w.facing.measurable w.lt
    have b₁ := t.within.center
    have h : A.variance ≤ 0.105 := by
        have p := t.within.variance_le
        have l := sub_nonneg.mpr t.within.lt
        exact p.trans (by nlinarith)
    obtain ⟨j,k⟩ := w.masses z
    have i : (rightPop w.facing.measurable b).mass ≤ 6.4*A.mass :=
        j.trans (mul_le_mul_of_nonneg_right (by norm_num) A.mass_pos.le)
    refine ⟨w.facing.response,m,w.lt,by linarith,?_⟩
    intro v hv
    obtain ⟨l,u⟩ := hv
    have y₁ := t.from_mean m z.sharp (v := v) ⟨l,u⟩ (by linarith only [e,u])
        (by linarith only [e,l]) e g₂ (by linarith only [g₂,u]) (by linarith only [g₁,l])
        (by norm_num) i k (by linarith only [u,e,b₁.1]) h
    have y₂ := t.mirror.from_mean m.reflect z.sharp (v := -v)
        ⟨by linarith only [u],by linarith only [l]⟩
        (by linarith only [l,e]) (by linarith only [u,e]) (by linarith only [e])
        (by linarith only [g₁]) (by linarith only [g₁,l]) (by linarith only [g₂,u])
        (by norm_num) (by simpa only [mass_mirror]) (by simpa only [mass_mirror] using i)
        (by rw [center_mirror];linarith only [l,e,b₁.2]) (by rw [variance_mirror];exact h)
    simpa only [show (0.01:ℝ)+0.01=0.02 by norm_num] using two_sides t.within m y₂ y₁

theorem finish (z : FirstSlope) (n : GaussianCells) (r : Ruling s g a b 0.0455) :
        Smooth s g a b 0.0401 0.322 ∧ 5.157 < rightLim s b-leftLim s b := by
    have y := w.start_end.2.1
    obtain ⟨k,hk,u⟩ := (w.pressure z r).iterate n (by linarith) r z.finish
    have e := u.weaken hk.le
    exact ⟨⟨⟨k,hk,u⟩,by linarith only [e.width,y]⟩,
        by linarith only [w.shift e,w.high,w.short]⟩

end FirstEnd

theorem Lead.first (h : Lead s g a c) (f : FloorCells) (g₀ : IncidentCells)
        (z : FirstSlope) (n : GaussianCells) :
        ∃ b, FirstEnd s g a c b ∧ Smooth s g a b 0.0401 0.322 ∧
            5.157 < rightLim s b-leftLim s b := by
    obtain ⟨b,w⟩ := h.cross g₀ f z.exit
    have u := w.coarse g₀ f z n
    have j := w.endpoints g₀ u z
    exact ⟨b,j,j.finish z n u⟩

end

end Witsenhausen.Anchor
