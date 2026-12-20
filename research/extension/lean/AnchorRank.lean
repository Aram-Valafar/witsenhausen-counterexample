import AnchorSearch

/-! Pass order and the physical intervals sent to calibration. The fourth
band is folded into the early exterior price. The late extension is only
available after the double₂ table has been applied in both directions. -/

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace Witsenhausen.Anchor

open Parameters Pass Layer

noncomputable section

variable {p : Policy} {d : Cuts} {e : Extended} {s : Scores}

structure Starting (d : Cuts) : Prop where
    v : ∀ l, d.v l ∈ Icc (5 : ℝ) 13
    u : ∀ l, d.u l ∈ Icc (9.9375 : ℝ) 21.25
    w : ∀ l, d.w l ∈ Icc (15.125 : ℝ) 30.1875
    first : ∀ l, d.v l - d.t l ∈ Icc (5.05 : ℝ) 7.725
    second : ∀ l, d.u l - d.v l ∈ Icc (4.9375 : ℝ) 8.25
    third : ∀ l, d.w l - d.u l ∈ Icc (5 : ℝ) 8.9375

theorem Initial.starting (h : Initial p d) : Starting d where
    v l := ⟨(h.exterior l).v_cut.1.le, (h.exterior l).v_cut.2.le.trans (by norm_num)⟩
    u l := ⟨(h.exterior l).u_cut.1.le, (h.exterior l).u_cut.2.le.trans (by norm_num)⟩
    w l := Ioo_subset_Icc_self (h.exterior l).w_cut
    first l := Ioo_subset_Icc_self (h.first_span l)
    second l := Ioo_subset_Icc_self (h.exterior l).second
    third l := Ioo_subset_Icc_self (h.exterior l).third

theorem split_start (h : Split d.toFirst) (l : Bool) : d.t l ∈ Icc (-2.5 : ℝ) 2.5 := by
    obtain ⟨a,b⟩ := abs_lt.mp h.single
    cases l <;> constructor <;> linarith [h.same]

theorem middle_start (m : Middle p d.toFirst) (l : Bool) :
        d.t l ∈ Icc (0.4 : ℝ) 5 := by
    refine ⟨?_, (m.sides l).2⟩
    cases l <;> linarith [m.span.1, (m.sides true).2, (m.sides false).2]

theorem early_terminal {l : Bool} {y : ℝ} (h : Early p d l y) (u : d.w l ≤ 23)
        (a : 15.125 < d.w l) :
        min y (d.w l + 8.5) ∈ Icc (20.4375 : ℝ) 31.5 ∧
        min y (d.w l + 8.5) - d.w l ∈ Icc (5.3125 : ℝ) 8.5 := by
    have := h.span.1
    rcases le_total y (d.w l + 8.5) with r|r
    · rw [min_eq_left r]
      exact ⟨⟨by linarith, by linarith⟩, by constructor <;> linarith⟩
    · rw [min_eq_right r]
      exact ⟨⟨by linarith, by linarith⟩, by constructor <;> linarith⟩

theorem terminal_charges :
        (0.36672788 : ℝ) < (8.5 - 4.625 - 0.356)^2 / 25 ∧
        (0.36672788 : ℝ) < (8.5 - 4.4375 - 0.347)^2 / 25 := by norm_num

structure FirstTwo (d : Cuts) : Prop where
    coarse : Covers double₁ d d.w
    fine : Covers double₂ d d.w

theorem FirstTwo.bounds (h : FirstTwo d) (l : Bool) :
        d.w l ∈ Icc (22.5078125 : ℝ) 27.4375 ∧
        d.u l ∈ Icc (15.189453125 : ℝ) 18.6015625 ∧ d.u l - d.v l < 7.14 := by
    have hw := (h.fine l third trivial).2.1
    have hu := (h.fine l second trivial).2
    norm_num [Pass.envelope, Pass.live, Pass.steps, Slab.expand, Box.expand, Box.holds,
        Cuts.endpoints] at hw hu
    obtain ⟨a,b⟩ := hw
    obtain ⟨⟨c,f⟩,_,g⟩ := hu
    exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, by linarith⟩

theorem FirstTwo.late_input (h : FirstTwo d) : LateInput d := by
    intro l
    obtain ⟨⟨a,b⟩,⟨c,f⟩,g⟩ := h.bounds l
    exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, by linarith⟩

structure FourBands (p : Policy) (e : Extended) : Prop where
    initial : Initial p e.toCuts
    middle : Middle p e.toFirst
    prior : FirstTwo e.toCuts
    fourth : ∀ l, Late p e l

structure ExtendedDomain (e : Extended) : Prop where
    r : ∀ l, e.r l ∈ Icc (28.125 : ℝ) 31.5
    third : ∀ l, e.w l - e.u l ∈ Icc (5 : ℝ) 8.625
    fourth : ∀ l, e.r l - e.w l ∈ Icc (4 : ℝ) 8.5

theorem FourBands.domain (h : FourBands p e) : ExtendedDomain e where
    r l := by
        obtain ⟨a,b⟩ := (h.prior.late_input l).1
        have c := (h.fourth l).span.1
        exact ⟨le_min (le_min (by linarith) (by linarith)) (by norm_num), min_le_right _ _⟩
    third l := ⟨(h.initial.exterior l).third.1.le, (h.fourth l).third.le⟩
    fourth l := by
        have a := (h.prior.late_input l).1.2
        have c := (h.fourth l).span.1
        unfold Extended.r
        constructor
        · rw [le_sub_iff_add_le]
          exact le_min (le_min (by linarith) (by linarith)) (by linarith)
        · linarith [(min_le_left (min (e.y l) (e.w l + 8.5)) 31.5).trans
              (min_le_right _ _)]

structure Refined (e : Extended) : Prop where
    first : Covers late₁ e.toCuts e.r
    w : ∀ l, e.w l ∈ Icc (23.7890625 : ℝ) 24.6015625
    r : ∀ l, 29.6640625 ≤ e.r l
    span : ∀ l, 5.875 ≤ e.r l - e.w l

theorem FourBands.refine (h : FourBands p e) (u : Covers late₁ e.toCuts e.r) :
        Refined e := by
    have w (l : Bool) : e.w l ∈ Icc (23.7890625 : ℝ) 24.6015625 := by
        have hw := (u l third trivial).2.1
        norm_num [Pass.envelope, Pass.live, Pass.steps, Slab.expand, Box.expand, Box.holds,
            Cuts.endpoints] at hw
        constructor <;> linarith [hw.1, hw.2]
    have span (l : Bool) : 5.875 ≤ e.r l - e.w l := by
        have a := (w l).2
        have b := (h.fourth l).span.1
        rw [le_sub_iff_add_le]
        exact le_min (le_min (by linarith) (by linarith)) (by linarith)
    exact ⟨u, w, fun l => by linarith [(w l).1, span l], span⟩

def midpoint (d : First) := (d.t false - d.t true) / 2

/-- The physical, outward-rounded enclosures in RANK_PROJECTION. -/
structure RankBox (e : Extended) (l : Bool) : Prop where
    t : e.t l ∈ Icc (3.107666015625 : ℝ) 3.481689453125
    v : e.v l ∈ Icc (9.77197265625 : ℝ) 10.155517578125
    u : e.u l ∈ Icc (16.6708984375 : ℝ) 17.07421875
    w : e.w l ∈ Icc (23.90625 : ℝ) 24.453125
    r : e.r l ∈ Icc (29.78125 : ℝ) 31.5
    center : e.t false + e.t true ∈ Icc (6.588134765625 : ℝ) 6.5904541015625
    first : e.v l - e.t l ∈ Icc (6.6639404296875 : ℝ) 6.6741943359375
    second : e.u l - e.v l ∈ Icc (6.895263671875 : ℝ) 6.9228515625
    third : e.w l - e.u l ∈ Icc (7.1376953125 : ℝ) 7.474609375
    fourth : e.r l - e.w l ∈ Icc (5.875 : ℝ) 7.59765625

theorem Refined.final_box (h : Refined e) (x : ExtendedDomain e)
        (u : Covers late₂ e.toCuts e.r) (l : Bool) : RankBox e l := by
    have c := u false central ⟨by decide, by decide⟩
    have f := u l Layer.first trivial
    have g := u l second trivial
    have b := u l third trivial
    have a := u l fourth (.inr rfl)
    norm_num [Pass.envelope, Pass.live, Pass.steps, Slab.expand, Slab.holds, Box.expand,
        Box.holds, Cuts.endpoints] at c f g b a
    obtain ⟨_,_,cl,cu⟩ := c
    obtain ⟨⟨tl,tu⟩,⟨vl,vu⟩,fl,fu⟩ := f
    obtain ⟨_,⟨ul,uu⟩,gl,gu⟩ := g
    obtain ⟨_,⟨wl,wu⟩,bl,bu⟩ := b
    have rl := h.span l
    refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,(x.r l).2⟩,⟨?_,?_⟩,
        ⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨rl,?_⟩⟩
    · linarith only [tl]
    · linarith only [tu]
    · linarith only [vl]
    · linarith only [vu]
    · linarith only [ul]
    · linarith only [uu]
    · linarith only [wl]
    · linarith only [wu]
    · linarith only [wl, rl]
    · linarith only [cl]
    · linarith only [cu]
    · linarith only [fl]
    · linarith only [fu]
    · linarith only [gl]
    · linarith only [gu]
    · linarith only [bl]
    · linarith only [bu]
    · linarith only [a.2.2.2]

structure Ranked (p : Policy) (e : Extended) : Prop extends FourBands p e where
    box : ∀ l, RankBox e l
    lower : rankFloor ≤ (cost p).toReal

theorem Ranked.shift (h : Ranked p e) :
        |midpoint e.toFirst| ≤ 0.18701171875 ∧ |midpoint e.toFirst| < 3/16 := by
    have t : |midpoint e.toFirst| ≤ 0.18701171875 := by
        rw [midpoint, abs_le]
        obtain ⟨a,b⟩ := (h.box true).t
        obtain ⟨c,f⟩ := (h.box false).t
        constructor <;> linarith
    exact ⟨t, t.trans_lt (by norm_num)⟩

theorem Ranked.retained (h : Ranked p e) (l : Bool) : e.r l = min (e.y l) 31.5 := by
    have a := (h.box l).w.1
    rw [Extended.r, min_assoc, min_eq_right (by linarith : 31.5 ≤ e.w l + 8.5)]

/-- The physical price inequalities are analytic obligations. Sparse integer
table checks are specified separately, with no policy or path arguments. -/
structure StageC (s : Scores) : Prop where
    oneCoarse : ∀ p d, Regular p → Initial p d → Starting d → Split d.toFirst →
        (∀ l, d.t l ∈ Icc (-2.5 : ℝ) 2.5) → Priced s split₁ p d d.w
    oneFine : ∀ p d, Regular p → Initial p d → Starting d → Split d.toFirst →
        Covers split₁ d d.w → Priced s split₂ p d d.w
    twoCoarse : ∀ p d, Regular p → Initial p d → Starting d → Middle p d.toFirst →
        (∀ l, d.t l ∈ Icc (0.4 : ℝ) 5) → Priced s double₁ p d d.w
    twoFine : ∀ p d, Regular p → Initial p d → Starting d → Middle p d.toFirst →
        Covers double₁ d d.w → Priced s double₂ p d d.w
    fourCoarse : ∀ p e, Regular p → FourBands p e → ExtendedDomain e →
        Priced s late₁ p e.toCuts e.r
    fourFine : ∀ p e, Regular p → FourBands p e → ExtendedDomain e → Refined e →
        Priced s late₂ p e.toCuts e.r

theorem StageC.no_split (c : StageC s) (t : SixChecks s) (hp : Regular p)
        (cap : (cost p).toReal < trialCap) (i : Initial p d) : ¬ Split d.toFirst := by
    intro h
    have u := c.oneCoarse p d hp i i.starting h (split_start h)
    have v := c.oneFine p d hp i i.starting h (u.cover t.oneCoarse cap)
    have l := v.lower t.oneFine
    linarith only [l, cap, trial_rounding.1, trial_rounding.2.1, split_margin.1, split_margin.2]

theorem StageC.finish (c : StageC s) (t : SixChecks s) (b : StageB) (hp : Regular p)
        (cap : (cost p).toReal < trialCap) (i : Initial p d) : ∃ e, Ranked p e := by
    have m := i.center.cases.resolve_left (c.no_split t hp cap i)
    have a := c.twoCoarse p d hp i i.starting m (middle_start m)
    have coarse := a.cover t.twoCoarse cap
    have f := c.twoFine p d hp i i.starting m coarse
    have prior : FirstTwo d := ⟨coarse, f.cover t.twoFine cap⟩
    obtain ⟨e, he, h⟩ := b.late p d hp i m prior.late_input
    subst d
    have four : FourBands p e := ⟨i, m, prior, h⟩
    have l := c.fourCoarse p e hp four four.domain
    have refine := four.refine (l.cover t.fourCoarse cap)
    have r := c.fourFine p e hp four four.domain refine
    exact ⟨e, four, refine.final_box four.domain (r.cover t.fourFine cap), r.lower t.fourFine⟩

theorem through_C (a : StageA) (b : StageB) (c : StageC s) (t : SixChecks s)
        {q : Policy} (hq : Minimizes q) : ∃ p, Regular p ∧ Agrees q p ∧ ∃ e, Ranked p e := by
    obtain ⟨p, hp, hqp, d, hc⟩ := a.start hq
    obtain ⟨u, hi⟩ := b.start hp hc
    exact ⟨p, hp, hqp, c.finish t b hp (a.trial.real_bound hp.minimum) hi⟩

def RankConclusion : Prop :=
    (∀ u v : ℝ → ℝ, Optimal u v → TwoJumps u) ∧
    (∀ u v : ℝ → ℝ, Measurable u → Measurable v →
        ENNReal.ofReal 0.166922306766 ≤ gaussianCost u v) ∧
    value < ENNReal.ofReal trialCap ∧
    100 * (trialCap - 0.166922306766) < 0.000002 * (0.166922306766 : ℝ)

theorem rank_connector (a : StageA) (b : StageB) (c : StageC s) (t : SixChecks s) :
        RankConclusion := by
    obtain ⟨q, hq⟩ := a.attained
    refine ⟨?_, ?_, hq.eq_value ▸ a.trial.bound hq, rank_precision.2⟩
    · intro u v h
      let z : Policy := ⟨u, v, h.1, h.2.1⟩
      obtain ⟨p, hp, eq, e, loc⟩ := through_C a b c t ((minimizes_iff z).mpr h)
      exact loc.initial.center.two loc.middle hp.ordered eq
    · intro u v hu hv
      obtain ⟨p, hp, _, e, loc⟩ := through_C a b c t hq
      have low := ENNReal.ofReal_le_ofReal (rank_precision.1.le.trans loc.lower)
      exact (low.trans ENNReal.ofReal_toReal_le).trans (hp.minimum ⟨u, v, hu, hv⟩)

end

end Witsenhausen.Anchor
