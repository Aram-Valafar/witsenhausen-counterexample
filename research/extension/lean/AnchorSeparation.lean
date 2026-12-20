import AnchorDistance

/-! Zero discrepancy identifies the two physical policies, including the
chosen traces. Right continuity becomes left continuity after reflection. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped Topology

namespace Witsenhausen.Anchor

open Parameters Reference CentralNorm

noncomputable section

variable {p q : Policy} {a b : Chart}

theorem Stationary.left_trace (h : Stationary p) (x : ℝ) :
        enc p true x = before p true x := by
    have k := ((h.ordered.tendsto_rightLim (-x)).comp
        (tendsto_neg_nhdsLT (a := x))).neg
    rw [← h.right] at k
    exact tendsto_nhds_unique k ((h.ordered_side true).tendsto_leftLim x)

theorem Stationary.right_trace (h : Stationary p) (x : ℝ) :
        enc p false x = after p false x := h.right x

theorem Stationary.eq_of_signals (hp : Stationary p) (hq : Stationary q)
        (h : p.signal = q.signal) : p = q := by
    have r : p.receiver = q.receiver := by rw [hp.bayes, hq.bayes, h]
    cases p
    cases q
    congr

namespace Distance

structure SameTail (p : Policy) (a : Chart) (q : Policy) (b : Chart) : Prop where
    cut : a.cut = b.cut
    actions : ∀ l n, after p l (a.cut l n) = after q l (b.cut l n)
    offsets : ∀ l n x, 0 < x → x ≤ a.len l n →
        displacement p a l n x = displacement q b l n x

theorem same_tail (u : Root p a) (v : Root q b) (h : dist p a q b ≤ 0) :
        SameTail p a q b := by
    have each (i : Point) : jumpTerm p a q b i ≤ 0 ∧
            |cutTerm a b i| ≤ 0 ∧ shapeTerm p a q b i ≤ 0 := by
        simpa only [term, max_le_iff] using (le_dist u v i).trans h
    have cuts : a.cut = b.cut := by
        funext l n
        have e := abs_nonpos_iff.mp (each ⟨l,n,1,one_pos⟩).2.1
        change (a.cut l n - b.cut l n) / (24 : ℝ)^n = 0 at e
        exact sub_eq_zero.mp ((div_eq_zero_iff.mp e).resolve_right (by positivity))
    refine ⟨cuts, ?_, ?_⟩
    · intro l n
      have e := (each ⟨l,n,1,one_pos⟩).1
      rw [jumpTerm, div_le_iff₀ (by positivity), zero_mul] at e
      exact sub_eq_zero.mp (abs_nonpos_iff.mp e)
    · intro l n x hx hy
      let i : Point := ⟨l,n,x,hx⟩
      have len : a.len l n = b.len l n := by unfold Chart.len; rw [cuts]
      have c : clip a b i = x := min_eq_left (le_min hy (len ▸ hy))
      have f : 0 < (0.04 : ℝ)*min x 8 := by positivity
      have e := (each i).2.2
      unfold shapeTerm at e
      dsimp only at e
      rw [c, div_le_iff₀ (by positivity), zero_mul, div_le_iff₀ f, zero_mul] at e
      exact sub_eq_zero.mp (abs_nonpos_iff.mp e)

theorem SameTail.ends (s : SameTail p a q b) (l : Bool) : a.h l = b.h l := by
    rw [← a.start, ← b.start, s.cut]

theorem SameTail.exterior (s : SameTail p a q b) (u : Root p a) (v : Root q b)
        (l : Bool) {x : ℝ} (hx : a.h l < x) : enc p l x = enc q l x := by
    obtain ⟨n,lo,hi⟩ := u.band_of_gt l hx
    have t := s.offsets l n (x - a.cut l n) (by linarith) (by unfold Chart.len; linarith)
    unfold displacement at t
    rw [s.actions, sub_left_inj, s.cut, add_sub_cancel] at t
    rw [s.cut] at lo hi
    unfold trace at t
    rw [if_neg lo.ne', if_neg lo.ne'] at t
    rcases hi.eq_or_lt with e|e
    · subst x
      simp only [if_true] at t
      cases l
      · rw [u.equations.right_trace, v.equations.right_trace, ← s.cut, s.actions, s.cut]
      · rw [u.equations.left_trace, v.equations.left_trace]
        exact t
    · simpa only [if_neg e.ne] using t

theorem SameTail.bl (s : SameTail p a q b) (u : Root p a) (v : Root q b) :
        BLBound p a q b 0 := by
    intro l f _ _
    have k : exteriorTest p a l f = exteriorTest q b l f := by
        rw [exteriorTest, exteriorTest, ← s.ends l]
        exact setIntegral_congr_fun measurableSet_Ioi fun _ hx => congrArg f (s.exterior u v l hx)
    rw [k, sub_self, abs_zero, zero_mul]

end Distance

open Distance

theorem zero_cuts (h : Comparison p a q b 0) (s : SameTail p a q b) (l : Bool)
        (i : Index) : a.atCut l i = b.atCut l i := by
    refine Fin.lastCases (s.ends l) (fun j => ?_) i
    have k := h.inner.1 l j
    dsimp only at k
    rw [zero_mul, abs_nonpos_iff, sub_eq_zero] at k
    exact k

theorem zero_profile (h : Comparison p a q b 0) (s : SameTail p a q b)
        (l : Bool) (i : Index) (x : ℝ) (hx : x ∈ Icc (a.atPrev l i) (a.atCut l i)) :
        trace p l (a.atPrev l i) (a.atCut l i) x = trace q l (a.atPrev l i) (a.atCut l i) x := by
    have left : a.atPrev l i = b.atPrev l i := by
        have e : a.t (!l) = b.t (!l) := zero_cuts h s (!l) 0
        rw [Six.atPrev, Six.atPrev, e, zero_cuts h s]
    have right := zero_cuts h s l i
    have hy : x ∈ Icc (b.atPrev l i) (b.atCut l i) := by rw [← left, ← right]; exact hx
    have r : midpoint a.toFirst = midpoint b.toFirst := by
        simpa only [zero_mul, abs_nonpos_iff, sub_eq_zero] using h.phase
    have k := h.inner.2 l i x x hx hy (by rw [mapped, mapped, left, right])
    dsimp only at k
    rw [zero_mul, abs_nonpos_iff, sub_eq_zero, centered, centered, ← left, ← right,
        phase, phase, r, sub_left_inj] at k
    exact k

/-- A tie belongs to the branch on the right before reflection. -/
def below (l : Bool) (x y : ℝ) : Prop := if l then x ≤ y else x < y

theorem band_index (u : Root p a) (l : Bool) {x : ℝ} (hx : 0 ≤ x)
        (last : below l x (a.h l)) :
        ∃ i, ¬ below l x (a.atPrev l i) ∧ below l x (a.atCut l i) := by
    have lo : ¬ below l x (-a.t (!l)) := by
        have k := (u.core.sides (!l)).first.1
        unfold below
        split <;> linarith
    by_cases t : below l x (a.t l)
    · exact ⟨0, lo, t⟩
    by_cases v : below l x (a.v l)
    · exact ⟨1, t, v⟩
    by_cases r : below l x (a.u l)
    · exact ⟨2, v, r⟩
    by_cases w : below l x (a.w l)
    · exact ⟨3, r, w⟩
    by_cases y : below l x (a.y l)
    · exact ⟨4, w, y⟩
    exact ⟨5, y, last⟩

theorem Stationary.trace_eq (h : Stationary p) {l : Bool} {x r t : ℝ}
        (lo : ¬ below l x r) (hi : below l x t) :
        trace p l r t x = enc p l x := by
    cases l
    · have b : x < t := hi
      by_cases e : x = r
      · subst x
        exact (if_pos rfl).trans (h.right_trace r).symm
      · exact (if_neg e).trans (if_neg b.ne)
    · have b : r < x := lt_of_not_ge lo
      rw [trace, if_neg b.ne']
      by_cases e : x = t
      · subst x
        exact (if_pos rfl).trans (h.left_trace t).symm
      · exact if_neg e

theorem same_side (u : Root p a) (v : Root q b) (h : Comparison p a q b 0)
        (s : SameTail p a q b) (l : Bool) {x : ℝ} (hx : 0 ≤ x) :
        enc p l x = enc q l x := by
    by_cases last : below l x (a.h l)
    · obtain ⟨i,lo,hi⟩ := band_index u l hx last
      have z : x ∈ Icc (a.atPrev l i) (a.atCut l i) := by
          cases l <;> simp only [below, Bool.false_eq_true, if_false, if_true, not_lt,
              not_le] at lo hi <;> constructor <;> linarith
      rw [← u.equations.trace_eq lo hi, ← v.equations.trace_eq lo hi]
      exact zero_profile h s l i x z
    cases l
    · have z : a.h false ≤ x := le_of_not_gt last
      rcases z.eq_or_lt with e|e
      · subst x
        rw [u.equations.right_trace, v.equations.right_trace, ← a.start,
            s.actions, s.cut]
      · exact s.exterior u v false e
    · exact s.exterior u v true (lt_of_not_ge last)

theorem separation (f : StageF) (u : Root p a) (v : Root q b) (ne : p ≠ q) :
        0 < dist p a q b := by
    by_contra! hd
    have t := same_tail u v hd
    have c := f.compare u v le_rfl (t.bl u v)
    apply ne
    apply u.equations.eq_of_signals v.equations
    funext x
    rcases le_total 0 x with r|r
    · exact same_side u v c t false r
    · have e := same_side u v c t true (neg_nonneg.mpr r)
      simpa only [enc, turn, if_true, reflect, neg_neg, neg_inj] using e

end

end Witsenhausen.Anchor
