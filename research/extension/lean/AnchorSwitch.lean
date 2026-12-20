import AnchorPairs
import AnchorIncident

/-! A switch is defined by crossing a level. One-sided actions are compared
as genuine minimizers before counting the discontinuities. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {a b x y z t : ℝ}

theorem Response.reflected (u : Response s g) (m : Moderate g) :
        Response (reflect s) (reflect g) := by
    intro x
    simpa only [neg_neg] using (u (-x)).reflect m

theorem reflected_left (u : Response s g) (m : Moderate g) (x : ℝ) :
        leftLim (reflect s) (-x) = -rightLim s x := by
    have r := u.reflected m
    have t := ((r.left m.reflect) (-x)).reflect m.reflect
    have invol : reflect (reflect g) = g := by ext; simp [reflect]
    rw [invol,neg_neg] at t
    exact le_antisymm (r.bracket (((u.right m) x).reflect m)).1
        (neg_le.mp (u.bracket t).2)

theorem reflected_right (u : Response s g) (m : Moderate g) (x : ℝ) :
        rightLim (reflect s) (-x) = -leftLim s x := by
    have r := u.reflected m
    have t := ((r.right m.reflect) (-x)).reflect m.reflect
    have invol : reflect (reflect g) = g := by ext; simp [reflect]
    rw [invol,neg_neg] at t
    exact le_antisymm (le_neg.mp (u.bracket t).1)
        (r.bracket (((u.left m) x).reflect m)).2

theorem level_crossing (m : Monotone s) (ha : s a < z) (hb : z < s b) :
        ∃ t ∈ Icc a b, leftLim s t ≤ z ∧ z ≤ rightLim s t := by
    let S := {x | z ≤ s x}
    have nz : S.Nonempty := ⟨b,hb.le⟩
    have l : ∀ x ∈ S, a ≤ x := by
        intro x hx
        by_contra! e
        exact (ha.trans_le (show z ≤ s x from hx)).not_ge (m e.le)
    have bd : BddBelow S := ⟨a,l⟩
    refine ⟨sInf S,⟨le_csInf nz l,csInf_le bd hb.le⟩,?_,?_⟩
    · refine le_of_tendsto (m.tendsto_leftLim _) ?_
      filter_upwards [self_mem_nhdsWithin] with y hy
      exact (lt_of_not_ge fun e => (csInf_le bd (show y ∈ S from e)).not_gt hy).le
    · refine ge_of_tendsto (m.tendsto_rightLim _) ?_
      filter_upwards [self_mem_nhdsWithin] with y hy
      obtain ⟨r,hr,ly⟩ := exists_lt_of_csInf_lt nz (show sInf S < y from hy)
      exact (show z ≤ s r from hr).trans (m ly.le)

structure PairCells : Prop where
    away : ∀ d e : ℝ, 11/8 ≤ d → 11/8 ≤ e → d+e ≤ 239/32 →
        ∃ w v : ℝ, 0 ≤ w ∧ 0 ≤ v ∧ 0.59 + 0.14*(w+v) < cross d w 1 + cross e 1 v
    radius : ∀ h ∈ Icc (0:ℝ) 0.14, ∀ d ∈ Icc (0:ℝ) (11/8),
        ∀ y : ℝ, 37/8 ≤ y → Offer d h (0.59 - (y-d)^2 / 25)

structure Near (g : ℝ → ℝ) (x u c : ℝ) : Prop where
    source : |x-c| < 37/8
    action : |u-c| ≤ 0.12*|x-c|
    risk_lt : risk g u < 0.27

theorem Near.bound (h : Near g x y a) : |y-a| < 0.56 := by linarith [h.action,h.source]

theorem near_of_short (t : PairCells) (f : IncidentCells) (m : Moderate g)
        (w : Well g a) (l : risk g a ≤ 0.14)
        (c : conditional g x y < 0.59) (v : Best g x y) (d : |y-a| < 11/8) :
        Near g x y a := by
    have s : |x-a| < 37/8 := by
        by_contra! h
        have k := (t.radius _ ⟨risk_nonneg g _,l⟩ _ ⟨abs_nonneg _,d.le⟩ _ h).sound m w.flat
        unfold conditional at c
        linarith [Tariff.dist_square y a x]
    have h := contact f m w.flat (by linarith) s.le (by linarith) v
    exact ⟨s,h.2.1,h.2.2⟩

theorem low_no_tie (c : FloorCells) (h : Moderate g)
        (vy : Best g x y) (vz : Best g x z) (e : y < z)
        (l : risk g y ≤ 0.305) (r : risk g z ≤ 0.305) (d : z-y ≤ 11/8) : False := by
    linarith [low_order c h l r e d,vy.stationary h,vz.stationary h]

theorem Near.unique (c : FloorCells) (h : Moderate g)
        (vy : Best g x y) (vz : Best g x z) (e : y < z)
        (ny : Near g x y a) (nz : Near g x z a) : False :=
    low_no_tie c h vy vz e (by linarith [ny.risk_lt]) (by linarith [nz.risk_lt])
        (by linarith [(abs_lt.mp ny.bound).1,(abs_lt.mp nz.bound).2])

namespace CGrid.Pair

theorem trial (w : Pair g a b) (hx : x ∈ Icc a b) (vy : Best g x y) :
        conditional g x y < 0.59 := by
    rcases le_total (x-a) (b-x) with l|l
    · apply (vy a).trans_lt
      unfold conditional
      have d := pow_le_pow_left₀ (by linarith [hx.1] : 0 ≤ 2*(x-a))
          (by linarith : 2*(x-a) ≤ b-a) 2
      linarith [w.nearest,le_max_left (risk g a) (risk g b)]
    · apply (vy b).trans_lt
      unfold conditional
      have d := pow_le_pow_left₀ (by linarith [hx.2] : 0 ≤ 2*(b-x))
          (by linarith : 2*(b-x) ≤ b-a) 2
      linarith [w.nearest,le_max_right (risk g a) (risk g b)]

theorem bounded (w : Pair g a b) (c : FloorCells) (m : Moderate g)
        (hx : x ∈ Icc a b) (vy : Best g x y) : y ∈ Icc a b := by
    constructor
    · rcases hx.1.eq_or_lt with l|l
      · subst x
        exact (w.first.unique c m vy).ge
      · exact (w.first.best c m).order vy l
    · rcases hx.2.eq_or_lt with l|l
      · subst x
        exact (w.last.unique c m vy).le
      · exact vy.order (w.last.best c m) l

theorem alternatives (w : Pair g a b) (c : FloorCells) (t : PairCells)
        (f : IncidentCells) (m : Moderate g) (hx : x ∈ Icc a b) (vy : Best g x y) :
        Near g x y a ∨ Near g x y b := by
    have cost := w.trial hx vy
    have hy := w.bounded c m hx vy
    rcases lt_or_ge (y-a) (11/8) with l|l
    · exact Or.inl (near_of_short t f m w.first w.heights.1 cost vy
          (by rwa [abs_of_nonneg (sub_nonneg.mpr hy.1)]))
    rcases lt_or_ge (b-y) (11/8) with r|r
    · exact Or.inr (near_of_short t f m w.last w.heights.2 cost vy
          (by rwa [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr hy.2)]))
    obtain ⟨u,v,hu,hv,z⟩ := t.away _ _ l r (by linarith [w.length.2])
    have p := mul_le_mul_of_nonneg_left ((overRisk_le m a).trans w.heights.1) hu
    have q := mul_le_mul_of_nonneg_left ((underRisk_le m b).trans w.heights.2) hv
    unfold conditional at cost
    exfalso
    linarith [signed_price m hy.1 hu zero_le_one,signed_price m hy.2 zero_le_one hv,
        split_risk m y,sq_nonneg (y-x)]

theorem sides (w : Pair g a b) (c : FloorCells) (t : PairCells)
        (f : IncidentCells) (m : Moderate g) (r : Response s g)
        (hx : x ∈ Icc a b) (e : Jump s x) :
        Near g x (leftLim s x) a ∧ Near g x (rightLim s x) b := by
    have l := r.left m x
    have v := r.right m x
    unfold Jump at e
    rcases w.alternatives c t f m hx l with ha|ha <;>
        rcases w.alternatives c t f m hx v with hb|hb
    · exact (Near.unique c m l v e ha hb).elim
    · exact ⟨ha,hb⟩
    · linarith [w.length.1,(abs_lt.mp ha.bound).1,(abs_lt.mp hb.bound).2]
    · exact (Near.unique c m l v e ha hb).elim

theorem jump_unique (w : Pair g a b) (c : FloorCells) (n : PairCells)
        (f : IncidentCells) (m : Moderate g) (r : Response s g)
        (hx : x ∈ Icc a b) (hy : y ∈ Icc a b) (ex : Jump s x) (ey : Jump s y) : x = y := by
    obtain ⟨xl,xr⟩ := w.sides c n f m r hx ex
    obtain ⟨yl,yr⟩ := w.sides c n f m r hy ey
    rcases lt_trichotomy x y with h|h|h
    · linarith [w.length.1,(abs_lt.mp xr.bound).1,(abs_lt.mp yl.bound).2,
          r.monotone.rightLim_le_leftLim h]
    · exact h
    · linarith [w.length.1,(abs_lt.mp yr.bound).1,(abs_lt.mp xl.bound).2,
          r.monotone.rightLim_le_leftLim h]

theorem jump_exists (w : Pair g a b) (c : FloorCells) (n : PairCells)
        (f : IncidentCells) (m : Moderate g) (r : Response s g) :
        ∃ t ∈ Icc a b, Jump s t := by
    obtain ⟨t,ht,u,v⟩ := level_crossing r.monotone
        (by rw [w.first.fixed c m r]; linarith [w.length.1] : s a < (a+b)/2)
        (by rw [w.last.fixed c m r]; linarith [w.length.1] : (a+b)/2 < s b)
    refine ⟨t,ht,?_⟩
    rcases w.alternatives c n f m ht (r.left m t) with y|y
    · exact lt_of_lt_of_le (by linarith [(abs_lt.mp y.bound).2,w.length.1]) v
    · linarith [(abs_lt.mp y.bound).1,w.length.1]

end CGrid.Pair

namespace CGrid

variable {p : Policy} {D : Table}

structure Connection (p : Policy) (a b t : ℝ) : Prop where
    pair : Pair p.receiver a b
    times : Times a b t
    incidentL : Incident p true (-t) (-a)
    incidentR : Incident p false t b
    unique : ∀ x ∈ Icc a b, Jump p.signal x ↔ x = t

theorem connect (w : Pair p.receiver a b) (c : FloorCells) (n : PairCells)
        (f : IncidentCells) (r : Regular p) : ∃ t, Connection p a b t := by
    have m := r.moderate
    have u := r.response
    obtain ⟨t,ht,e⟩ := w.jump_exists c n f m u
    obtain ⟨l₁,l₂⟩ := w.sides c n f m u ht e
    have v₁ := u.left m t
    have v₂ := u.right m t
    have time := w.times _ ht _ _ v₁ v₂ l₁.bound.le l₂.bound.le
    have l := l₁.action
    have y := l₂.action
    rw [abs_of_nonneg (sub_nonneg.mpr ht.1)] at l
    rw [abs_of_nonpos (sub_nonpos.mpr ht.2),neg_sub] at y
    have dist : rightLim p.signal t - leftLim p.signal t ∈ Ioo (5.125:ℝ) 7.625 := by
        have ll := w.bounded c m ht v₁
        have rr := w.bounded c m ht v₂
        constructor
        · linarith [w.length.1,(abs_le.mp l).2,(abs_le.mp y).1]
        · linarith [w.length.2,ll.1,rr.2]
    refine ⟨t,w,time,?_,?_,?_⟩
    · have left : after p true (-t) = -leftLim p.signal t := reflected_right u m t
      have right : before p true (-t) = -rightLim p.signal t := reflected_left u m t
      have eq : -a - -t = t-a := by ring
      refine ⟨by rw [eq]; exact time.left,?_,?_,?_,?_,?_⟩
      · simp only [enc,turn,if_true,reflect,neg_neg,w.first.fixed c m u]
      · simpa only [dec,turn,if_true,risk_reflect m.measurable,neg_neg] using w.heights.1
      · rw [left,eq,show -leftLim p.signal t - -a = -(leftLim p.signal t-a) by ring,abs_neg]
        exact l
      · rw [gap,left,right,show -leftLim p.signal t - -rightLim p.signal t =
            rightLim p.signal t-leftLim p.signal t by ring]
        exact dist
      · have h := w.trial ht v₁
        rw [left]
        simp only [dec,turn,if_true,conditional,risk_reflect m.measurable,neg_neg]
        unfold conditional at h
        linarith
    · exact ⟨time.right,w.last.fixed c m u,w.heights.2,y,dist,w.trial ht v₂⟩
    · exact fun x hx => ⟨fun k => w.jump_unique c n f m u hx ht k e,fun h => h.symm ▸ e⟩

theorem Candidate.connect (r : Candidate D p) (n : PairCells) (f : IncidentCells)
        (l : Tariff.Retained p.receiver a) (y : Tariff.Retained p.receiver b)
        (e : Adjacent p.receiver a b) (ha : a < 2.5) (hb : -2.5 < b) :
        ∃ t, Connection p a b t :=
    CGrid.connect (r.physical l y e ha hb) r.floor n f r.regular

theorem no_jump_trial (c : FloorCells) (m : Moderate g) (r : Response s g)
        (h : conditional g x a ≤ 0.36672788) : ¬Jump s x := by
    intro e
    have t := tie_floor c m e (r.left m x) (r.right m x)
    exact t.not_ge ((r.left m x a).trans h)

theorem Connection.no_left (w : Connection p a b t) (c : FloorCells) (r : Regular p)
        (ha : a ≤ -2.5) (l : -5 ≤ x) (e : x < a) : ¬Jump p.signal x := by
    apply no_jump_trial (a := a) c r.moderate r.response
    have y := w.pair.left (by linarith)
    unfold conditional
    nlinarith [mul_nonneg (by linarith : 0 ≤ a-x) (by linarith : 0 ≤ 2.5-(a-x))]

theorem Connection.no_right (w : Connection p a b t) (c : FloorCells) (r : Regular p)
        (hb : 2.5 ≤ b) (l : x ≤ 5) (e : b < x) : ¬Jump p.signal x := by
    apply no_jump_trial (a := b) c r.moderate r.response
    have y := w.pair.right (by linarith)
    unfold conditional
    nlinarith [mul_nonneg (by linarith : 0 ≤ x-b) (by linarith : 0 ≤ 2.5-(x-b))]

end CGrid

end

end Witsenhausen.Anchor
