import AnchorGuard

/-! Both side charges for a later exterior band. The remote-side
estimate retains the actual source split whenever a single reciprocal
tail-mass estimate is too coarse. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Cloud

variable {j : Level} {s g : ℝ → ℝ} {a b v L W d X δ : ℝ}
variable {p : Option (ℝ × ℝ)}

namespace Slice

variable (q : Slice)

def ratio := source.real (Ioi q.b) / source.real (Ioo q.a q.b)

def debit (p : Option (ℝ × ℝ)) (v t D : ℝ) :=
    ∀ z : ℝ, t ≤ z → ∀ x : Point, (q.history p).back (v+z) x →
        x.p*(v+D-x.m) ≤ 0.0001*(source.real (Ioo q.a q.b)*phi (z-(q.l-v)))

structure Payments (p : Option (ℝ × ℝ)) (v δ : ℝ) : Prop where
    sides : ∃ α β : ℝ, α+β ≤ δ ∧
        (∀ t x : ℝ, 1.9 ≤ t → x ∈ Icc (q.l-v) (q.r-v) →
            SideBill (q.l-v) (q.r-v) (q.u-v) t x β (q.debit p v t)) ∧
        (∀ t x : ℝ, 1.9 ≤ t → x ∈ Icc (-q.r - -v) (-q.l - -v) →
            SidePayment (-q.r - -v) (-q.l - -v) (-q.prev - -v) (-v - -q.u) q.ratio t x α)

end Slice

inductive Depth
    | single
    | split (first length : ℝ)

def Depth.fits (depth : Depth) (a l : ℝ) (p : Option (ℝ × ℝ)) :=
    match depth with
    | .single => p = none
    | .split first length =>
        ∃ t d, p = some (t,d) ∧ first ≤ t ∧ t < a ∧ a-t ≤ length ∧ d ≤ l-10

structure Screen (j : Level) (L W d X δ : ℝ) (depth : Depth) : Prop where
    check : ∀ (q : Slice) (p : Option (ℝ × ℝ)), depth.fits q.a q.l p →
        q.a ∈ Icc j.minimum j.maximum → L ≤ q.b-q.a → 0 < q.b-q.a →
        j.gap ≤ q.l-q.prev → q.r-q.l ∈ Icc 0 W → d ≤ q.u-q.l →
        Guard q.l q.r q.u q.prev q.ratio j.gap j.risk ∧
        ∀ v ∈ Icc q.l q.r, v-q.l ≤ X → q.Payments p v δ

structure AdjacentData (s : ℝ → ℝ) (a : ℝ) (depth : Depth) (p : Option (ℝ × ℝ)) : Prop where
    earlier : ∀ x d, p = some (x,d) → x < a ∧ leftLim s x ≤ d
    fits : depth.fits a (rightLim s a) p

theorem single_data (s : ℝ → ℝ) (a : ℝ) : AdjacentData s a .single none :=
    ⟨by simp,rfl⟩

theorem split_data {t r : ℝ} (x : r ≤ t) (lt : t < a) (l : a-t ≤ L)
        (gap : leftLim s t ≤ rightLim s a-10) :
        AdjacentData s a (.split r L) (some (t,leftLim s t)) := by
    refine ⟨?_,t,leftLim s t,rfl,x,lt,l,gap⟩
    intro y z h
    simp only [Option.some.injEq,Prod.mk.injEq] at h
    rw [← h.1,← h.2]
    exact ⟨lt,le_rfl⟩

variable {depth : Depth}

theorem Reaches.back (w : Reaches j s g a b) (t : AdjacentData s a depth p) (y : ℝ) :
        (w.slice.history p).back y ((leftPop w.facing.measurable a).point y) := by
    have m := w.facing.response.monotone
    refine ⟨remote_left m le_rfl y,?_⟩
    intro x d h
    obtain ⟨e,k⟩ := t.earlier x d h
    exact ⟨_,_,remote_left m k y,remote_middle m le_rfl e y,add_point m.measurable e y⟩

theorem Reaches.discount (w : Reaches j s g a b) (u : AdjacentData s a depth p)
        {t D : ℝ} (k : w.slice.debit p v t D) (hv : leftLim s b - v ≤ t)
        (z : ℝ) (hz : t ≤ z) :
        let C := leftPop w.facing.measurable a
        C.den (v+z)*(v+D-C.predict (v+z)) ≤
            0.0001*(middlePop w.facing.measurable w.lt).den (v+z) := by
    have i := (pop_support w.facing.response.monotone w.lt)
    have r := i.enlarge (show v+(rightLim s a-v) ≤ rightLim s a by linarith)
        (show leftLim s b ≤ v+(leftLim s b-v) by linarith)
    have j := r.den_near (hv.trans hz)
    rw [population_mass] at j
    exact (k z hz _ (w.back u (v+z))).trans (mul_le_mul_of_nonneg_left j (by norm_num))

theorem Reaches.at_point (w : Reaches j s g a b) (u : AdjacentData s a depth p)
        (y : Jump s b) (z : Screen j L W d X δ depth)
        (l : L ≤ b-a) (k : leftLim s b-rightLim s a ≤ W)
        (sp : d ≤ rightLim s b-rightLim s a) (hv : v ∈ inside s a b)
        (x : v-rightLim s a ≤ X) :
        1 + (middlePop w.facing.measurable w.lt).loss v - δ ≤ curvature g v/2 := by
    have f := w.facing
    have m := f.moderate
    have r := f.strip w.lt w.jump y
    have t := r.side v
    have i := r.mirror.side (-v)
    obtain ⟨guard,e⟩ := z.check w.slice p u.fits w.region l (sub_pos.mpr w.lt) w.gap.le
        ⟨sub_nonneg.mpr r.within.lt,k⟩ sp
    have eq : w.slice.ratio =
            (rightPop f.measurable b).mass / (middlePop f.measurable w.lt).mass := by
        rw [population_mass,population_mass]
        rfl
    rw [eq] at guard
    obtain ⟨α,β,h,hr,hl⟩ := (e v hv x).sides
    obtain ⟨s,hs,rs⟩ := t.root (guard.right r hv)
    obtain ⟨q,hq,rq⟩ := i.root (guard.left r m f.increasing w.risk_lt.le hv.1)
    have hy : err (middlePop f.measurable w.lt).predict v s ∈
            Icc (w.slice.l-v) (w.slice.r-v) :=
        ⟨sub_le_sub_right (r.within.predict _).1 _,sub_le_sub_right (r.within.predict _).2 _⟩
    have hz : err (middlePop f.measurable w.lt).mirror.predict (-v) q ∈
            Icc (-w.slice.r - -v) (-w.slice.l - -v) :=
        ⟨sub_le_sub_right (r.mirror.within.predict _).1 _,
            sub_le_sub_right (r.mirror.within.predict _).2 _⟩
    have a₁ := hr s _ hs hy
    have a₂ := hl q _ hq hz
    rw [eq] at a₂
    have p₁ := t.bill m rs a₁ (fun D _ t' =>
        w.discount u t' (a₁.limits.2.1.trans a₁.limits.2.2.le))
    have p₂ := i.paid_loss (k := α) m.reflect rq
        (by simpa only [mass_mirror] using a₂)
    exact (sub_le_sub_left h _).trans (two_sides r.within m p₂ p₁)

theorem Reaches.pressure (w : Reaches j s g a b) (u : AdjacentData s a depth p)
        (y : Jump s b) (z : Screen j L W d X δ depth)
        (l : L ≤ b-a) (k : leftLim s b-rightLim s a ≤ W)
        (sp : d ≤ rightLim s b-rightLim s a)
        (small : leftLim s b-rightLim s a ≤ X) (one : W ≤ 1) :
        Pressure s g a b 1 δ :=
    ⟨w.facing.response,w.facing.moderate,w.lt,k.trans one,fun _ hv =>
        w.at_point u y z l k sp hv ((sub_le_sub_right hv.2 _).trans small)⟩

end

end Witsenhausen.Anchor
