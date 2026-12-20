import AnchorRank

/-! Terminal price, fifth exterior estimate, and the start of the infinite
continuation. The artificial endpoints for the three prices are distinct. -/

open MeasureTheory ProbabilityTheory Function Set
open scoped ENNReal

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {p : Policy} {e : Extended}

def Extended.moving (e : Extended) (l : Bool) := min (e.y l) 32.5

structure Moving (e : Extended) : Prop where
    shift : |midpoint e.toFirst| < 3/16
    position : ∀ l, e.moving l ∈ Ioc (29.78125 : ℝ) 32.5
    span : ∀ l, e.moving l - e.w l ∈ Ioo (5.875 : ℝ) 8.594
    width : ∀ l, 0.04081 * (e.moving l - e.w l) < 0.362

theorem Ranked.moving (h : Ranked p e) : Moving e where
    shift := h.shift.2
    position l := by
        have a := (h.fourth l).span.1
        exact ⟨lt_min (by linarith [(h.box l).w.1]) (by norm_num), min_le_right _ _⟩
    span l := by
        obtain ⟨a,b⟩ := (h.box l).w
        rw [Extended.moving]
        constructor
        · rw [lt_sub_iff_add_lt]
          exact lt_min (by linarith [(h.fourth l).span.1]) (by linarith)
        · linarith [min_le_right (e.y l) (32.5 : ℝ)]
    width l := by
        rw [Extended.moving]
        linarith [(h.box l).w.1, min_le_right (e.y l) (32.5 : ℝ)]

structure Terminal (p : Policy) (e : Extended) : Prop where
    shift : |midpoint e.toFirst| < 0.004047
    y : ∀ l, e.y l ∈ Ioo (31.7788 : ℝ) 32.221
    w : ∀ l, e.w l ∈ Ioo (24.14714 : ℝ) 24.19053
    action : ∀ l, after p l (e.w l) ∈ Ioo (27.7473 : ℝ) 27.8619

structure FifthInput (p : Policy) (e : Extended) (l : Bool) : Prop where
    w : e.w l ∈ Ioo (24.125 : ℝ) 24.25
    action : after p l (e.w l) ∈ Ioo (27.7473 : ℝ) 27.88
    y : e.y l ∈ Ioo (31.75 : ℝ) 32.25
    spacing : 5.75 < after p l (e.y l) - after p l (e.w l)
    risk_lt : risk (dec p l) (after p l (e.w l)) < 0.21
    offset : after p l (e.w l) - e.w l ∈ Ioo (3.4375 : ℝ) 3.8125
    distance : e.y l - after p l (e.w l) ∈ Ioo (61/16 : ℝ) (73/16)
    width : 0.04081 * (e.y l - e.w l) < 0.362

theorem Terminal.fifth (t : Terminal p e) (h : Ranked p e) (l : Bool) : FifthInput p e l := by
    obtain ⟨a,b⟩ := t.w l
    obtain ⟨c,d⟩ := t.action l
    obtain ⟨f,g⟩ := t.y l
    exact ⟨⟨by linarith, by linarith⟩, ⟨c, by linarith⟩, ⟨by linarith, by linarith⟩,
        (h.fourth l).spacing, (h.fourth l).risk_lt, ⟨by linarith, by linarith⟩,
        ⟨by linarith, by linarith⟩, by linarith⟩

structure SixthStep (p : Policy) (e : Extended) (l : Bool) (h : ℝ) : Prop where
    position : after p l (e.y l) - e.y l ∈ Ioo (53/16 : ℝ) (73/16)
    spacing : 7.5 < after p l (e.y l) - after p l (e.w l)
    distance : h - after p l (e.y l) ∈ Ioo (3.87895 : ℝ) 5.5
    next : 6.5 < after p l h - after p l (e.y l)
    band : Band p l (e.y l) h 0.041 0.412
    jump : 7.138 < gap p l (e.y l)

theorem SixthStep.bounds {l : Bool} {h : ℝ} (v : SixthStep p e l h) (a : FifthInput p e l) :
        h ∈ Ioo (39.125 : ℝ) 42.3125 ∧ 6.088 < gap p l h := by
    obtain ⟨x,y⟩ := v.distance
    refine ⟨⟨by linarith [a.action.1, v.spacing], by linarith [a.y.2, v.position.2]⟩, ?_⟩
    unfold gap
    linarith [v.next, v.band.width_lt]

structure StageD : Prop where
    terminal : ∀ p e, Regular p → Ranked p e → Moving e →
        (cost p).toReal < 0.166922310095540647956366 → Terminal p e
    sixth : ∀ p e l, Regular p → Ranked p e → FifthInput p e l → ∃ h, SixthStep p e l h

structure Six extends Extended where
    h : Bool → ℝ

structure Located (p : Policy) (q : Six) : Prop where
    ranked : Ranked p q.toExtended
    terminal : Terminal p q.toExtended
    step : ∀ l, SixthStep p q.toExtended l (q.h l)

variable {q : Six}

theorem Located.outer (h : Located p q) (l : Bool) :
        q.h l ∈ Ioo (39.125 : ℝ) 42.3125 ∧ 6.088 < gap p l (q.h l) :=
    (h.step l).bounds (h.terminal.fifth h.ranked l)

theorem Located.fixed (h : Located p q) (l : Bool) :
        q.y l < 39.125 ∧ 39.125 < q.h l ∧ 0.041 * (39.125 - q.y l) < 0.31 := by
    obtain ⟨a,b⟩ := h.terminal.y l
    exact ⟨by linarith, (h.outer l).1.1, by linarith⟩

theorem StageD.locate (d : StageD) (hp : Regular p) (h : Ranked p e)
        (cap : (cost p).toReal < trialCap) : ∃ q, Located p q := by
    have t := d.terminal p e hp h h.moving (cap.trans (by norm_num [trialCap]))
    choose u hu using fun l => d.sixth p e l hp h (t.fifth h l)
    exact ⟨⟨e,u⟩, h, t, hu⟩

def survival (t : ℝ) : ℝ := source.real (Ioi t)

def DensityTest (p : Policy) (l : Bool) (t : ℝ) : Prop :=
    (∫ x in Iio t, phi (after p l t - 1.8 - enc p l x) ∂source) ≤ survival t * phi 1.8

def tailMean (p : Policy) (l : Bool) (t : ℝ) :=
    (∫ x in Ioi t, enc p l x ∂source) / survival t

def tailVar (p : Policy) (l : Bool) (t : ℝ) :=
    (∫ x in Ioi t, (enc p l x - tailMean p l t)^2 ∂source) / survival t

/-- Index zero is the sixth cut. The previous cut at index zero is Y. -/
structure Chart extends Six where
    cut : Bool → ℕ → ℝ
    start : ∀ l, cut l 0 = h l

def Chart.prev (a : Chart) (l : Bool) : ℕ → ℝ
    | 0 => a.y l
    | n+1 => a.cut l n

def Chart.len (a : Chart) (l : Bool) (n : ℕ) := a.cut l (n+1) - a.cut l n

structure ChainStep (p : Policy) (l : Bool) (t v : ℝ) : Prop where
    start : 39 < t
    shift : 2.922 < after p l t - t ∧ after p l t - t ≤ 0.06*t + 3.75
    jump : 6 ≤ gap p l t
    risk_lt : risk (dec p l) (after p l t) < 0.1 * (after p l t - t) + 0.04
    length : v - t ∈ Ioo (max (0.005*t) 3.96) (0.12*t + 7.95)
    end_lt : v - after p l t < 0.06*t + 4.2
    branch : Band p l t v (1/13) (gap p l v / 5)
    density : DensityTest p l t
    mean : tailMean p l t ∈ Icc (after p l t) (after p l t + 0.055)
    var : tailVar p l t < 0.203^2
    best : Best (dec p l) t (after p l t)

structure Chain (p : Policy) (a : Chart) : Prop where
    fifth : ∀ l, DensityTest p l (a.y l)
    step : ∀ l n, ChainStep p l (a.cut l n) (a.cut l (n+1))

theorem Stationary.ordered_side (hp : Stationary p) (l : Bool) : Monotone (enc p l) := by
    cases l
    · exact hp.ordered
    · exact fun _ _ h => neg_le_neg (hp.ordered (neg_le_neg h))

theorem next_strip {t v b c r : ℝ} (hs : 2.922 < b - t) (hg : 6 ≤ c - b)
        (hr : r < 0.1 * (b - t) + 0.04) (hm : (c-v)^2 / 25 ≤ (b-v)^2 / 25 + r) :
        5.2 < v - t := by
    by_contra! h
    have a : 1.444 < c - b + 2*(b-v) := by linarith
    nlinarith only [hm, hr, hs, h, hg, a,
        mul_nonneg (sub_nonneg.mpr hg) (by linarith : 0 ≤ c - b + 2*(b-v))]

theorem Chain.strip {a : Chart} (h : Chain p a) (hp : Stationary p) (l : Bool) :
        5.2 < a.cut l 1 - a.h l := by
    have f := h.step l 0
    have g := h.step l 1
    rw [← a.start l]
    have le : after p l (a.cut l 0) ≤ before p l (a.cut l 1) :=
        (hp.ordered_side l).rightLim_le_leftLim f.branch.ordered
    have gap6 := g.jump
    unfold gap at gap6
    refine next_strip f.shift.1 (c := after p l (a.cut l 1)) (by linarith) f.risk_lt ?_
    have test := g.best (after p l (a.cut l 0))
    unfold conditional at test
    have pos : 0 ≤ risk (dec p l) (after p l (a.cut l 1)) :=
        integral_nonneg fun _ => sq_nonneg _
    exact (le_add_of_nonneg_right pos).trans test

end

end Witsenhausen.Anchor
