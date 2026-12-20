import AnchorFirstSide

/-! Extending the initial curvature check from the inner action
interval to the entire first exterior band, then tightening twice. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Cloud

variable {s g : ℝ → ℝ} {a b c v k h : ℝ}

theorem Ruling.weaken (r : Ruling s g a b k) (j : k ≤ h) : Ruling s g a b h := by
    refine ⟨r.response,r.moderate,r.ordered,r.pos.trans_le j,fun v hv => ?_⟩
    have t := r.lower v hv
    have y := pos_of_mul_pos_right (lt_of_lt_of_le zero_lt_one t) r.pos.le
    exact t.trans (mul_le_mul_of_nonneg_right j y.le)

theorem Ruling.start (r : Ruling s g a b k) (x : ℝ) (hx : x ∈ Ioo a b) :
        s x-rightLim s a ≤ k*(x-a) :=
    r.compare (r.response.right r.moderate a) (r.response x) le_rfl
        (r.response.monotone.le_leftLim hx.2) (r.response.monotone.rightLim_le hx.1)

theorem Ruling.from_left (r : Ruling s g a b k) (x : ℝ) (hx : x ∈ Ioc a b) :
        leftLim s x-rightLim s a ≤ k*(x-a) :=
    r.compare (r.response.right r.moderate a) (r.response.left r.moderate x)
        le_rfl (r.response.monotone.leftLim hx.2) (r.response.monotone.rightLim_le_leftLim hx.1)

namespace FirstCross

variable (w : FirstCross s g a c b)
include w

theorem inside_low (g₀ : IncidentCells) {x : ℝ} (j : x ∈ Ioo a b)
        (k : v ∈ inside s a b) (z : Best g x v) : risk g v ≤ 0.305 := by
    obtain ⟨y,t⟩ := j
    obtain ⟨u,r⟩ := k
    have e := contact g₀ w.facing.moderate w.flat (w.charge.trans (by norm_num))
        (abs_le.mpr ⟨by linarith [w.length.2],by linarith [w.span.2]⟩ : |x-c| ≤ 37/8)
        (abs_le.mpr ⟨by linarith [w.bounds.1],by linarith [w.arriving]⟩ : |v-c| ≤ 13/4) z
    exact e.2.2.le.trans (by norm_num)

theorem equal (g₀ : IncidentCells) (f : FloorCells) {x : ℝ} (j : x ∈ Ioo a b) :
        leftLim s x = rightLim s x := by
    have u := w.facing.response
    have m := w.facing.moderate
    have l := u.monotone.rightLim_le_leftLim j.1
    have r := u.monotone.rightLim_le_leftLim j.2
    have k := u.monotone.leftLim_le_rightLim (le_refl x)
    rcases k.eq_or_lt with e|e
    · exact e
    have q := u.left m x
    have t := u.right m x
    have y := low_order f m (w.inside_low g₀ j ⟨l,k.trans r⟩ q)
        (w.inside_low g₀ j ⟨l.trans k,r⟩ t) e (by linarith [w.bounds.1,w.arriving])
    rw [q.stationary m,t.stationary m] at y
    linarith

theorem narrow (g₀ : IncidentCells) (f : FloorCells) (z : FirstSlope) :
        c-0.4 ≤ rightLim s a ∧ leftLim s b ≤ c+0.4 := by
    have u := w.facing.response
    have m := w.facing.moderate
    have l : a < c := by linarith [w.length.1]
    have t : c < b := by linarith [w.span.1]
    have p := w.pin f
    have q (y : ℝ) (j : y ∈ inside s a b) (h : |y-c| ≤ 0.4) :
            1 ≤ 0.083*(1+25*(curvature g y/2)) := by
        linarith only [(w.half g₀ z j h).2]
    constructor
    · by_contra! h
      obtain ⟨x,⟨x₁,x₂⟩,i,j⟩ := strict_cross u.monotone h
          (show c-0.4 < leftLim s c by rw [p.1];linarith)
      rw [w.equal g₀ f ⟨x₁,x₂.trans t⟩] at i
      have r : Ruling s g x c 0.083 := by
          refine ⟨u,m,x₂,by norm_num,?_⟩
          intro y hy
          refine q y ⟨(u.monotone.rightLim x₁.le).trans hy.1,
              hy.2.trans (u.monotone.leftLim t.le)⟩ ?_
          exact abs_le.mpr ⟨by linarith [hy.1],by linarith [hy.2,p.1]⟩
      linarith only [r.width,i,x₁,p.1,w.length.2]
    · by_contra! h
      obtain ⟨x,⟨x₁,x₂⟩,i,j⟩ := strict_cross u.monotone
          (show rightLim s c < c+0.4 by rw [p.2];linarith) h
      rw [← w.equal g₀ f ⟨l.trans x₁,x₂⟩] at j
      have r : Ruling s g c x 0.083 := by
          refine ⟨u,m,x₁,by norm_num,?_⟩
          intro y hy
          refine q y ⟨(u.monotone.rightLim l.le).trans hy.1,
              hy.2.trans (u.monotone.leftLim x₂.le)⟩ ?_
          exact abs_le.mpr ⟨by linarith [hy.1,p.2],by linarith [hy.2]⟩
      linarith only [r.width,j,x₂,p.2,w.span.2]

theorem coarse (g₀ : IncidentCells) (f : FloorCells) (z : FirstSlope) (n : GaussianCells) :
        Ruling s g a b 0.0455 := by
    obtain ⟨l,r⟩ := w.narrow g₀ f z
    have y (v : ℝ) (k : v ∈ inside s a b) := w.half g₀ z k
        (abs_le.mpr ⟨by linarith [k.1],by linarith [k.2]⟩)
    have t : Pressure s g a b 1 0.12 :=
        ⟨w.facing.response,w.facing.moderate,w.lt,by linarith,fun v k => (y v k).1⟩
    have u : Ruling s g a b 0.083 :=
        ⟨w.facing.response,w.facing.moderate,w.lt,by norm_num,
            fun v k => by linarith only [(y v k).2]⟩
    obtain ⟨k,p,q⟩ := t.iterate n (by linarith [w.length.2,w.span.2]) u z.rounds
    exact q.weaken p.le

theorem incoming (r : Ruling s g a b k) : Incoming s a b c k := by
    have y := w.facing.response.monotone
    have t : c ∈ Ioo a b := ⟨by linarith [w.length.1],by linarith [w.span.1]⟩
    refine ⟨w.lt,y,w.fixed,r.pos,?_⟩
    intro x hx
    rw [← w.fixed]
    rcases le_total c x with h|h
    · have z := r.lip t hx h
      rw [abs_of_nonneg (sub_nonneg.mpr (y h)),w.fixed,abs_of_nonneg (sub_nonneg.mpr h)]
      rwa [w.fixed] at z
    · have z := r.lip hx t h
      rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr (y h)), w.fixed,abs_sub_comm x c,
          abs_of_nonneg (sub_nonneg.mpr h)]
      rwa [w.fixed] at z

theorem fine (r : Ruling s g a b 0.0455) (z : FirstSlope) :
        FirstFine (sliceOf s g w.facing.response.monotone w.lt c) := by
    have u := w.facing.response
    have m := w.facing.moderate
    have j := (w.incoming r).moments (by norm_num) (by norm_num) (by norm_num)
        (z.fine _ _ _ w.range)
    have l : a < c := by linarith [w.length.1]
    have t : c < b := by linarith [w.span.1]
    have y : Best g c c := by simpa only [w.fixed] using u c
    have left := u.monotone.rightLim_le l
    have right := u.monotone.le_leftLim t
    rw [w.fixed] at left right
    have g₁ := r.compare (u.right m a) y le_rfl right left
    have g₂ := r.compare y (u.left m b) left le_rfl right
    refine ⟨w.base,?_,?_,j.1,j.2,?_⟩
    · change c-0.196 ≤ rightLim s a
      linarith [w.length.2]
    · change leftLim s b ≤ c+0.211
      linarith [w.span.2]
    · rw [price_eq w.facing]
      change risk g c + _ ≤ _
      rw [← w.value]
      apply u.growth m t
      intro x hx
      exact r.compare y (u.left m x) left (u.monotone.leftLim hx.2)
          (by simpa only [w.fixed] using u.monotone.le_leftLim hx.1)

end FirstCross

end

end Witsenhausen.Anchor
