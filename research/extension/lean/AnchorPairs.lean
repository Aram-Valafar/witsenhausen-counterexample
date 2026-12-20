import AnchorBellman

/-! The center search applied to a genuine optimizer. The conclusions use
actual center locations, not rounded representatives. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace CGrid

open Tariff Mesh

variable {D : Table} {p : Policy} {a b : ℝ}

structure Candidate (D : Table) (p : Policy) : Prop where
    checks : Checks D
    floor : FloorCells
    regular : Regular p
    cap : (cost p).toReal < 0.166923

namespace Candidate

theorem no_rejection (h : Candidate D p) : ¬Rejected p := by
    rintro ⟨z,t,v,l,u⟩
    linarith [h.cap,v.sound]

theorem nonempty (h : Candidate D p) : {t | Retained p.receiver t}.Nonempty := by
    by_contra y
    apply h.no_rejection
    refine ⟨0,0,CenterBound.empty,by norm_num [baseline],?_⟩
    refine le_trans (add_le_add le_rfl ?_) (h.checks.mesh.adjusted_lower p h.regular)
    rw [← show price D.w (fun _ => 0) = 0 by rw [price_const,mul_zero]]
    apply price_mono
    intro x hx
    have u := empty_floor h.floor h.regular.moderate
        (fun c hc => y ⟨c,hc⟩) hx (p.signal x)
    unfold adjusted envelope
    linarith [show 0 ≤ centerDebit by norm_num [centerDebit]]

theorem has_right (h : Candidate D p) :
        ∃ a, Retained p.receiver a ∧ 2.5 ≤ a := by
    have r := h.regular
    obtain ⟨a,ha,t⟩ := (compact_centers r.moderate).exists_isGreatest h.nonempty
    refine ⟨a,ha,?_⟩
    by_contra! lt
    obtain ⟨u⟩ := h.checks.locate ha
    obtain ⟨k,hk⟩ := h.checks.endL u.i (u.interp.pos.1.trans_lt lt)
    apply h.no_rejection
    have b := prefix_left h.checks h.floor r.moderate r.response u
    let L := u.lnode p.signal r.moderate
    let y := rightSum D u.i (adjusted p.signal p.receiver)
    refine ⟨0.166923-baseline,L.T+y,.ray L b (D.outRay u.i) y _ ?_ ?_,by linarith,?_⟩
    · simp only [L,Located.lnode]
      exact u.finish h.floor r.moderate r.response (fun _ e => t e)
    · refine ⟨k.val,?_⟩
      simpa only [L,Located.lnode,tag_val] using hk
    · simp only [L,Located.lnode,y,left_right]
      exact h.checks.mesh.adjusted_lower p r

theorem has_left (h : Candidate D p) :
        ∃ a, Retained p.receiver a ∧ a ≤ -2.5 := by
    have r := h.regular
    obtain ⟨a,ha,t⟩ := (compact_centers r.moderate).exists_isLeast h.nonempty
    refine ⟨a,ha,?_⟩
    by_contra! lt
    obtain ⟨u⟩ := h.checks.locate ha
    obtain ⟨k,hk⟩ := h.checks.endR u.i (lt.trans_le u.interp.pos.2)
    apply h.no_rejection
    have b := prefix_right h.checks h.floor r.moderate r.response u
    let R := u.rnode p.signal r.moderate
    let y := leftSum D u.i (adjusted p.signal p.receiver)
    refine ⟨0.166923-baseline,R.T+y,.ray R b (D.inRay u.i) y _ ?_ ?_,by linarith,?_⟩
    · simp only [R,Located.rnode]
      exact u.start h.floor r.moderate r.response (fun _ e => t e)
    · refine ⟨k.val,?_⟩
      simpa only [R,Located.rnode,tag_val] using hk
    · simp only [R,Located.rnode,y]
      rw [add_comm (rightSum _ _ _),left_right]
      exact h.checks.mesh.adjusted_lower p r

theorem passes (h : Candidate D p) (u : Located D p.receiver a)
        (v : Located D p.receiver b) (e : Adjacent p.receiver a b) :
        Passes D u.i v.i := by
    have r := h.regular
    have m := r.moderate
    have f := h.floor
    have c := h.checks
    have o := u.follows v f m e.1
    intro t w
    by_contra! bad
    apply h.no_rejection
    have l := prefix_left c f m r.response u
    have j := prefix_right c f m r.response v
    let L := u.lnode p.signal m
    let R := v.rnode p.signal m
    let y := gapSum D u.i v.i (adjusted p.signal p.receiver)
    let Q (i k : ℕ) := D.Q u.i v.i (tag i) (tag k)
    refine ⟨0.166923-baseline,L.T+y+R.T,
        .pair L R l j (D.link u.i v.i) y _ ?_ Q ?_ ?_,by linarith,?_⟩
    · simp only [L,R,Located.lnode,Located.rnode]
      exact u.gap v f m r.response e.2
    · intro i k
      exact u.binary v f m c e.1 (tag i) (tag k)
    · refine ⟨t.val,w.val,fun x y => ?_⟩
      simp only [L,R,Q,Located.lnode,Located.rnode,tag_val]
      linarith [bad x y]
    · simp only [L,R,Located.lnode,Located.rnode,y]
      rw [left_extend D o,add_sub_cancel, left_right]
      exact c.mesh.adjusted_lower p r

theorem pair (h : Candidate D p) (u : Located D p.receiver a) (v : Located D p.receiver b)
        (e : Adjacent p.receiver a b) (l : a < 2.5) (t : -2.5 < b) :
        RetainedPair D u.i v.i :=
    h.checks.pair _ _ (u.follows v h.floor h.regular.moderate e.1)
        (u.interp.pos.1.trans_lt l) (t.trans_le v.interp.pos.2) (h.passes u v e)

end Candidate

variable {r v : Tariff} {d D' l h k t : ℝ}

theorem EndTests.bounds (e : EndTests r v l d D') (u : r.Valid) (w : v.Valid)
        (hh : h ∈ Icc r.lo r.hi) (hk : k ∈ Icc v.lo v.hi)
        (lo : 187/32 ≤ d) (l₁ : d ≤ b-a) (l₂ : b-a ≤ D') (s : t ∈ Icc a b)
        (c₁ : h + r.branch*(t-a)^2 ≤ k + (b-t)^2/25)
        (c₂ : k + v.branch*(b-t)^2 ≤ h + (t-a)^2/25) :
        t-a ∈ Ioo (2.7:ℝ) 3.85 ∧ (-2.5 ≤ l → l < 1.25 → t-a < 3.75) := by
    have upper (y : ℝ) (lt : v.hi + (D'-y)^2/25 < r.lo + r.branch*y^2)
            (p : 0 ≤ y) : t-a < y := by
        by_contra! n
        have i := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ p n 2) u.branch_pos.le
        have j := pow_le_pow_left₀ (sub_nonneg.mpr s.2) (by linarith : b-t ≤ D'-y) 2
        linarith [hh.1,hk.2]
    refine ⟨⟨?_,upper _ e.upper (by norm_num)⟩,fun hl hr => upper _ (e.inner hl hr)
        (by norm_num)⟩
    by_contra! n
    have i := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by linarith : 0 ≤ d-2.7)
        (by linarith : d-2.7 ≤ b-t) 2) w.branch_pos.le
    have j := pow_le_pow_left₀ (sub_nonneg.mpr s.1) n 2
    linarith [hh.2,hk.1,e.lower]

theorem cell_left_bound {i : Cell} (p : a ∈ Icc i.left i.right) (n : ℤ) (e : n/32 < a) :
        (n:ℝ)/32 ≤ i.left := by
    have u := p.2
    unfold Cell.right Cell.left at u
    have y : (n:ℝ)+831 < (i.i.val:ℝ) := by linarith
    have l : n+831 < (i.i.val:ℤ) := by exact_mod_cast y
    have h : (n:ℝ)+832 ≤ (i.i.val:ℝ) := by
        exact_mod_cast (show n+832 ≤ (i.i.val:ℤ) by omega)
    unfold Cell.left
    linarith

theorem cell_right_bound {i : Cell} (p : a ∈ Icc i.left i.right) (n : ℤ)
        (e : n/32 < -a) : (n:ℝ)/32 ≤ -i.right := by
    have u := p.1
    unfold Cell.left at u
    have y : (n:ℝ)+(i.i.val:ℝ) < 832 := by linarith
    have l : n+(i.i.val:ℤ) < 832 := by exact_mod_cast y
    have h : (n:ℝ)+(i.i.val:ℝ) ≤ 831 := by
        exact_mod_cast (show n+(i.i.val:ℤ) ≤ 831 by omega)
    unfold Cell.right Cell.left
    linarith

structure Times (a b t : ℝ) : Prop where
    left : t-a ∈ Ioo (2.7:ℝ) 3.85
    right : b-t ∈ Ioo (2.7:ℝ) 3.85
    innerL : a ∈ Ioo (-2.5:ℝ) 1.25 → t-a < 3.75
    innerR : -b ∈ Ioo (-2.5:ℝ) 1.25 → b-t < 3.75

structure Pair (g : ℝ → ℝ) (a b : ℝ) : Prop where
    first : Well g a
    last : Well g b
    length : b-a ∈ Icc (187/32:ℝ) (239/32)
    heights : risk g a ≤ 0.14 ∧ risk g b ≤ 0.14
    nearest : max (risk g a) (risk g b) + (b-a)^2/100 < 0.59
    left : -5 < a → risk g a ≤ 0.08
    right : b < 5 → risk g b ≤ 0.08
    times : ∀ t ∈ Icc a b, ∀ u v, Best g t u → Best g t v →
        |u-a| ≤ 0.56 → |v-b| ≤ 0.56 → Times a b t

theorem Candidate.physical (c : Candidate D p) (wa : Retained p.receiver a)
        (wb : Retained p.receiver b) (e : Adjacent p.receiver a b)
        (l : a < 2.5) (y : -2.5 < b) : Pair p.receiver a b := by
    obtain ⟨u⟩ := c.checks.locate wa
    obtain ⟨v⟩ := c.checks.locate wb
    have z := c.pair u v e l y
    have s := u.interp.pos
    have r := v.interp.pos
    have l₁ : v.i.left-u.i.right ≤ b-a := sub_le_sub r.1 s.2
    have l₂ : b-a ≤ v.i.right-u.i.left := sub_le_sub r.2 s.1
    have mx := max_le_max u.interp.ht.2 v.interp.ht.2
    refine ⟨wa.1,wb.1,⟨z.least.trans l₁,l₂.trans z.most⟩,
        max_le_iff.mp (mx.trans z.small),?_,?_,?_,?_⟩
    · linarith [z.nearest,pow_le_pow_left₀ (sub_nonneg.mpr e.1.le) l₂ 2]
    · intro ha
      apply u.interp.ht.2.trans
      apply z.left.thin
      have h := cell_left_bound s (-160) (by norm_num; linarith)
      norm_num at h
      linarith
    · intro hb
      apply v.interp.ht.2.trans
      apply z.right.thin
      have h := cell_right_bound r (-160) (by norm_num; linarith)
      norm_num at h
      linarith
    intro t ht x w hx hw lx lw
    have m := c.regular.moderate
    have j₁ := (u.valid.strong_lower m wa.1 u.interp.ht lx t).trans (hx b)
    have j₂ := (v.valid.strong_lower m wb.1 v.interp.ht lw t).trans (hw a)
    unfold conditional at j₁ j₂
    obtain ⟨x₁,x₂⟩ := z.left.bounds u.valid v.valid u.interp.ht v.interp.ht
        z.least l₁ l₂ ht (by linarith) (by linarith)
    obtain ⟨w₁,w₂⟩ := z.right.bounds v.valid u.valid v.interp.ht u.interp.ht
        z.least (by linarith : v.i.left-u.i.right ≤ -a - -b)
        (by linarith) (show -t ∈ Icc (-b) (-a) from ⟨neg_le_neg ht.2,neg_le_neg ht.1⟩)
        (by linarith) (by linarith)
    rw [show -t - -b = b-t by ring] at w₁ w₂
    refine ⟨x₁,w₁,?_,?_⟩
    · intro ha
      apply x₂ _ (s.1.trans_lt ha.2)
      have h := cell_left_bound s (-80) (by norm_num; linarith [ha.1])
      norm_num at h
      linarith
    · intro hb
      apply w₂ _ ((neg_le_neg r.2).trans_lt hb.2)
      have h := cell_right_bound r (-80) (by norm_num; linarith [hb.1])
      norm_num at h
      linarith

end CGrid

end

end Witsenhausen.Anchor
