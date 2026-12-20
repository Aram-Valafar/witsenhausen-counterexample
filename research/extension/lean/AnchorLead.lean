import AnchorChallenge

/-! The last central jump in either orientation. Reuse the adjacent
center proof to justify the lower endpoint of the first exit test. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open CGrid Tariff

variable {p : Policy} {q : First} {D : CGrid.Table} {s g : ℝ → ℝ} {t c x : ℝ}

theorem jump_reflect (r : Response s g) (m : Moderate g) (x : ℝ) :
        Jump (reflect s) x ↔ Jump s (-x) := by
    have a := reflected_left r m (-x)
    have b := reflected_right r m (-x)
    rw [neg_neg] at a b
    rw [Jump,Jump,a,b,neg_lt_neg_iff]

theorem Central.last (h : Central p q) (r : Regular p) (l : Bool)
        (j : Jump (enc p l) x) (e : q.t l < x) : 5 < x := by
    have ix : -2.5 ≤ q.t l := (h.outer l).1
    by_contra! k
    cases l
    · have a := (h.window x ⟨by linarith,k⟩).mp j
      rcases h.cases with u|u
      · rcases a with a|a <;> linarith [u.same]
      · rcases a with a|a <;> linarith [(u.sides true).1,(u.sides false).1]
    · have u := (jump_reflect r.response r.moderate x).mp j
      have a := (h.window (-x) ⟨by linarith,by linarith⟩).mp u
      rcases h.cases with w|w
      · rcases a with a|a <;> linarith [w.same]
      · rcases a with a|a <;> linarith [(w.sides true).1,(w.sides false).1]

theorem Incident.flat {l : Bool} (h : Incident p l t c) (r : Regular p) :
        velocity (dec p l) c = 0 := by
    have f := r.facing l
    simpa only [h.fixed,sub_self,mul_zero] using (f.response c).stationary f.moderate

theorem Central.center_gt (h : Central p q) (z : CenterCells D) (r : Regular p) (l : Bool) :
        1.15 < q.c l := by
    have w : Candidate D p := ⟨z.table,z.floor,r,
        (Trial.feasible z.trial).real_bound r.minimum |>.trans (by norm_num [trialCap])⟩
    have i := h.incident l
    have t := i.position.1
    have k := (h.outer l).1
    have g := i.risk_le
    have e := i.flat r
    by_contra! j
    cases l
    · have u : Retained p.receiver (q.c false) := by
          change risk p.receiver (q.c false) ≤ 0.14 at g
          exact ⟨⟨by linarith,e⟩,by constructor <;> linarith⟩
      obtain ⟨a,ha,ay⟩ := w.has_right
      obtain ⟨b,hb,hc⟩ := successor r.moderate z.floor u ⟨a,ha,by linarith⟩
      obtain ⟨y,m⟩ := w.connect z.pairs z.incident u hb hc (by linarith) (by linarith [hc.1])
      obtain ⟨f₁,f₂⟩ := m.times.left
      have v := (m.unique y ⟨by linarith,by linarith [m.times.right.1]⟩).mpr rfl
      linarith [h.last r false (x := y) v (by linarith)]
    · have u : Retained p.receiver (-q.c true) := by
          change risk (reflect p.receiver) (q.c true) ≤ 0.14 at g
          change velocity (reflect p.receiver) (q.c true) = 0 at e
          rw [risk_reflect p.measurable_receiver] at g
          rw [velocity_reflect r.moderate] at e
          exact ⟨⟨by linarith,by linarith⟩,by constructor <;> linarith⟩
      obtain ⟨a,ha,ay⟩ := w.has_left
      obtain ⟨b,hb,hc⟩ := predecessor r.moderate z.floor u ⟨a,ha,by linarith⟩
      obtain ⟨y,m⟩ := w.connect z.pairs z.incident hb u hc (by linarith [hc.1]) (by linarith)
      obtain ⟨f₁,f₂⟩ := m.times.right
      have v := (m.unique y ⟨by linarith [m.times.left.1],by linarith⟩).mpr rfl
      have v' : Jump (enc p true) (-y) :=
          (jump_reflect r.response r.moderate _).mpr (by rwa [neg_neg])
      linarith [h.last r true v' (by linarith)]

theorem Response.value_at {a : ℝ} (u : Response s g) (w : Best g x a) :
        envelope s g x = conditional g x a :=
    le_antisymm (u x a) (w (s x))

theorem Response.floor (u : Response s g) (m : Moderate g) (f : FloorCells)
        (j : Jump s x) : 0.36672788 < envelope s g x := by
    rw [u.value_at (u.left m x)]
    exact tie_floor f m j (u.left m x) (u.right m x)

/-- Summing the envelope inequalities on dyadic subintervals removes the
quadratic error. No differentiability at interior inputs is assumed. -/
theorem subdivide {F : ℝ → ℝ} {a b K : ℝ} (e : a < b)
        (j : ∀ x y : ℝ, a ≤ x → x < y → y ≤ b → F x - F y ≤ K*(y-x)^2) : F a ≤ F b := by
    have w (n : ℕ) : ∀ x y : ℝ, a ≤ x → x < y → y ≤ b →
            2^n*(F x-F y) ≤ K*(y-x)^2 := by
        induction n with
        | zero => simpa using j
        | succ n ih =>
            intro x y hx xy hy
            have u := ih x ((x+y)/2) hx (by linarith) (by linarith)
            have v := ih ((x+y)/2) y (by linarith) (by linarith) hy
            rw [pow_succ]
            linarith only [u,v]
    by_contra! h
    obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt (K*(b-a)^2/(F a-F b)) (by norm_num : (1:ℝ) < 2)
    exact ((div_lt_iff₀ (sub_pos.mpr h)).mp hn).not_ge (w n a b le_rfl e le_rfl)

theorem Response.growth (u : Response s g) (m : Moderate g) {b k : ℝ} (lt : c < b)
        (j : ∀ y ∈ Ioc c b, leftLim s y - c ≤ k*(y-c)) :
        envelope s g c + (1-k)*(b-c)^2/25 ≤ envelope s g b := by
    let F (x : ℝ) := envelope s g x - (1-k)*(x-c)^2/25
    have h : F c ≤ F b := by
        apply subdivide (K := k/25) lt
        intro x y hx xy hy
        unfold F
        rw [u.value_at (u.left m y)]
        have z : envelope s g x ≤ conditional g x (leftLim s y) := u x _
        have d := mul_le_mul_of_nonneg_right (j y ⟨hx.trans_lt xy,hy⟩) (sub_nonneg.mpr xy.le)
        unfold conditional at z ⊢
        linarith only [z,d]
    unfold F at h
    rw [sub_self] at h
    linarith

theorem Response.growth_right (u : Response s g) (m : Moderate g) {a b k : ℝ} (lt : a < b)
        (j : ∀ y ∈ Ico a b, c - rightLim s y ≤ k*(c-y)) :
        envelope s g b + (1-k)*((c-a)^2-(c-b)^2)/25 ≤ envelope s g a := by
    let F (x : ℝ) := (1-k)*(c-x)^2/25 - envelope s g x
    have h : F a ≤ F b := by
        apply subdivide (K := k/25) lt
        intro x y hx xy hy
        unfold F
        rw [u.value_at (u.right m x)]
        have z : envelope s g y ≤ conditional g y (rightLim s x) := u y _
        have d := mul_le_mul_of_nonneg_right (j x ⟨hx,xy.trans_le hy⟩) (sub_nonneg.mpr xy.le)
        unfold conditional at z ⊢
        linarith only [z,d]
    unfold F at h
    linarith

end

end Witsenhausen.Anchor
