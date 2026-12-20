import Discharge.ShapeCert.Quotes

/-! A supporting line characterization of the cut test. At any fixed distance
the two masses can buy arbitrary mixtures of admissible trials. A single
chord gives at least the same return. The two endpoints of the share axis
stand for discarding mass at the prescribed rate. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Set Shape

noncomputable section

private theorem chord_or_separator {ι : Type} [Finite ι] (x y : ι → ℝ)
        (hl : ∃ i, x i < 0) (hr : ∃ j, 0 < x j)
        (h : ∀ s c : ℝ, (∀ i, y i ≤ s * x i + c) → 0 ≤ c) :
        ∃ i j : ι, ∃ p q : ℝ, 0 ≤ p ∧ 0 ≤ q ∧ p + q = 1 ∧
            p * x i + q * x j = 0 ∧ 0 ≤ p * y i + q * y j := by
    classical
    letI := Fintype.ofFinite ι
    obtain ⟨l, hl⟩ := hl
    obtain ⟨r, hr⟩ := hr
    let slope (i : ι) := y i / x i
    let left := Finset.univ.filter fun i => x i < 0
    let right := Finset.univ.filter fun i => 0 < x i
    obtain ⟨i, hi, mi⟩ := Finset.exists_min_image left slope
        ⟨l, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hl⟩⟩
    obtain ⟨j, hj, mj⟩ := Finset.exists_max_image right slope
        ⟨r, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hr⟩⟩
    have li := (Finset.mem_filter.mp hi).2
    have rj := (Finset.mem_filter.mp hj).2
    rcases le_or_gt (slope i) (slope j) with e | e
    · have d : 0 < x j - x i := by linarith
      have u : y j * x i ≤ y i * x j := by
          have g := (div_le_iff_of_neg li).mp e
          rw [div_mul_eq_mul_div, div_le_iff₀ rj] at g
          exact g
      refine ⟨i, j, x j / (x j - x i), -x i / (x j - x i), div_nonneg rj.le d.le,
          div_nonneg (neg_nonneg.mpr li.le) d.le, ?_, ?_, ?_⟩
      · rw [← add_div, ← sub_eq_add_neg, div_self d.ne']
      · field_simp
        ring
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div]
      exact div_nonneg (by linarith only [u]) d.le
    obtain ⟨s, hs, ht⟩ := exists_between e
    obtain ⟨k, _, hk⟩ := Finset.exists_max_image Finset.univ (fun k => y k - s * x k)
        ⟨i, Finset.mem_univ _⟩
    have b := h s (y k - s * x k) fun w => by linarith only [hk w (Finset.mem_univ _)]
    rcases lt_trichotomy (x k) 0 with lk | zk | rk
    · have u := (lt_div_iff_of_neg lk).mp (ht.trans_le
          (mi k (Finset.mem_filter.mpr ⟨Finset.mem_univ _, lk⟩)))
      linarith only [u, b]
    · exact ⟨k, k, 1, 0, by norm_num, le_rfl, by norm_num, by simp [zk],
          by simpa only [zk, mul_zero, sub_zero, one_mul, zero_mul, add_zero] using b⟩
    have u := (div_lt_iff₀ rk).mp ((mj k (Finset.mem_filter.mpr
        ⟨Finset.mem_univ _, rk⟩)).trans_lt hs)
    linarith only [u, b]

variable {B : Book Bin} {e : Bid Bin} {h : Grade} {a b z : ℝ}

/-- A pair of unit prices which pays all allowable trials and also allows
unused mass to be discarded. -/
def Majorizes (B : Book Bin) (e : Bid Bin) (h : Grade) (d u v : ℝ) : Prop :=
    -0.25 ≤ u ∧ -0.25 ≤ v ∧ ∀ i : TrialIndex,
        Grade.Both (B.share i) (1 - B.share i) h.allowance →
        B.value rankMesh.m i e.left e.right d ≤ u * B.share i + v * (1 - B.share i)

def Dual (B : Book Bin) (e : Bid Bin) (h : Grade) (a b z : ℝ) : Prop :=
    ∀ d ∈ Icc (5 : ℝ) 10, ∀ u v, Majorizes B e h d u v →
        z ≤ u * a + v * b + e.impulse * d

theorem dual_of_lines (w : Lines B rankMesh.m e h a b z) : Dual B e h a b z := by
    rintro d hd u v ⟨hu, hv, hp⟩
    obtain ⟨i, j, p, q, hi, hj, lp, lq, x, y, r⟩ := w d hd
    have f := mul_nonneg (sub_nonneg.mpr x) (sub_nonneg.mpr hu)
    have g := mul_nonneg (sub_nonneg.mpr y) (sub_nonneg.mpr hv)
    linarith only [r, f, g, mul_le_mul_of_nonneg_left (hp i hi) lp,
        mul_le_mul_of_nonneg_left (hp j hj) lq]

theorem lines_of_dual (D : Inputs) (ha : 0 < a) (hb : 0 < b)
        (w : Dual D.book e h a b z) : Lines D.book rankMesh.m e h a b z := by
    intro d hd
    let ok (i : TrialIndex) :=
        Grade.Both (D.book.share i) (1 - D.book.share i) h.allowance
    let I := {i // ok i} ⊕ Bool
    let share : I → ℝ := Sum.elim (fun i => D.book.share i.val) (fun l => if l then 1 else 0)
    let value (i : TrialIndex) := D.book.value rankMesh.m i e.left e.right d
    let reward : I → ℝ := Sum.elim (fun i => value i.val) (fun _ => -0.25)
    let m := a + b
    let t := z - e.impulse * d
    have hm : 0 < m := add_pos ha hb
    have pay (s c : ℝ)
            (p : ∀ i : I, m * reward i - t ≤ s * (m * share i - a) + c) : 0 ≤ c := by
        let u := (t + s * b + c) / m
        let v := (t - s * a + c) / m
        have x : m * u = t + s * b + c := mul_div_cancel₀ _ hm.ne'
        have y : m * v = t - s * a + c := mul_div_cancel₀ _ hm.ne'
        have covered : Majorizes D.book e h d u v := by
            refine ⟨?_, ?_, ?_⟩
            · apply le_of_mul_le_mul_left _ hm
              have k := p (.inr true)
              simp only [reward, share, Sum.elim_inr, if_true] at k
              unfold m at *
              linarith only [x, k]
            · apply le_of_mul_le_mul_left _ hm
              have k := p (.inr false)
              simp only [reward, share, Sum.elim_inr, Bool.false_eq_true, if_false] at k
              linarith only [y, k]
            intro i hi
            apply le_of_mul_le_mul_left _ hm
            have k := p (.inl ⟨i, hi⟩)
            simp only [reward, share, value, Sum.elim_inl] at k
            rw [mul_add, ← mul_assoc, ← mul_assoc m v, x, y]
            unfold m at *
            linarith only [k]
        have r := w d hd u v covered
        have o : m * (u * a + v * b) = m * (t + c) := by
            rw [mul_add, ← mul_assoc, ← mul_assoc m v, x, y]
            unfold m
            ring
        have s' := mul_left_cancel₀ hm.ne' o
        unfold t at s'
        linarith only [r, s']
    obtain ⟨i, j, p, q, hp, hq, eq, mx, my⟩ :=
        chord_or_separator (fun i : I => m * share i - a) (fun i => m * reward i - t)
            ⟨.inr false, by simp [share, ha]⟩ ⟨.inr true, by simp [share, m, hb]⟩ pay
    have actual (i : I) (r : ℝ) (hr : 0 ≤ r) :
            ∃ k : TrialIndex, ∃ f : ℝ, ok k ∧ 0 ≤ f ∧
                f * D.book.share k ≤ r * share i ∧
                f * (1 - D.book.share k) ≤ r * (1 - share i) ∧
                r * reward i ≤ f * value k - 0.25 * (r - f) := by
        rcases i with ⟨k, hk⟩ | l
        · exact ⟨k, r, hk, hr, le_rfl, le_rfl, by simp [reward]⟩
        have bal : ok (3770, 0) := by
            unfold ok
            rw [D.balanced]
            cases h <;> norm_num [Grade.Both, Grade.allowance]
        refine ⟨(3770, 0), 0, bal, le_rfl, ?_, ?_, ?_⟩
        · cases l <;> simp [share, hr]
        · cases l <;> simp [share, hr]
        simp only [reward, Sum.elim_inr]
        linarith only
    obtain ⟨k, f, hk, hf, fk, gk, rk⟩ := actual i (p * m) (mul_nonneg hp hm.le)
    obtain ⟨l, g, hl, hg, fl, gl, rl⟩ := actual j (q * m) (mul_nonneg hq hm.le)
    have e1 := congrArg (fun v => v * a) eq
    have e2 := congrArg (fun v => v * m) eq
    have e3 := congrArg (fun v => v * t) eq
    refine ⟨k, l, f, g, hk, hl, hf, hg, ?_, ?_, ?_⟩
    · linarith only [fk, fl, mx, e1]
    · unfold m at *
      linarith only [gk, gl, mx, e1, e2]
    unfold value at rk rl
    unfold m t at *
    linarith only [my, rk, rl, e2, e3]

/-- To certify a vertex it suffices to combine any number of trial rays.
Only the two endpoints of the distance interval need to be checked.
For example, three rays can match the two masses and the impulse. -/
theorem dual_of_trials {ι : Type} [Fintype ι] (t : ι → TrialIndex) (p : ι → ℝ)
        (base rate : ι → ℝ) (pos : ∀ i, 0 ≤ p i)
        (ok : ∀ i, Grade.Both (B.share (t i)) (1 - B.share (t i)) h.allowance)
        (lower : ∀ i, ∀ d ∈ Icc (5 : ℝ) 10,
            base i - rate i * d ≤ B.value rankMesh.m (t i) e.left e.right d)
        (left : ∑ i, p i * B.share (t i) ≤ a)
        (right : ∑ i, p i * (1 - B.share (t i)) ≤ b)
        (ends : ∀ d : ℝ, d = 5 ∨ d = 10 →
            z ≤ (∑ i, p i * base i) + (e.impulse - ∑ i, p i * rate i) * d -
                0.25 * (a + b - ∑ i, p i)) :
        Dual B e h a b z := by
    rintro d hd u v ⟨hu, hv, hvu⟩
    have line : z ≤ (∑ i, p i * base i) + (e.impulse - ∑ i, p i * rate i) * d -
            0.25 * (a + b - ∑ i, p i) := by
        linarith only [mul_le_mul_of_nonneg_left (ends 5 (.inl rfl)) (sub_nonneg.mpr hd.2),
            mul_le_mul_of_nonneg_left (ends 10 (.inr rfl)) (sub_nonneg.mpr hd.1)]
    have pay : (∑ i, p i * base i) - (∑ i, p i * rate i) * d ≤
            u * (∑ i, p i * B.share (t i)) + v * ∑ i, p i * (1 - B.share (t i)) := by
        rw [Finset.sum_mul, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib,
            ← Finset.sum_add_distrib]
        apply Finset.sum_le_sum
        intro i _
        linarith only [mul_le_mul_of_nonneg_left
            ((lower i d hd).trans (hvu _ (ok i))) (pos i)]
    have mass : (∑ i, p i * B.share (t i)) + (∑ i, p i * (1 - B.share (t i))) =
            ∑ i, p i := by
        rw [← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl fun i _ => by ring
    linarith only [line, pay, mass, mul_nonneg (sub_nonneg.mpr left) (sub_nonneg.mpr hu),
        mul_nonneg (sub_nonneg.mpr right) (sub_nonneg.mpr hv)]

/-- One point of a polygonal bound on the debt presented at a cut.
Both coordinates use physical units. -/
structure Vertex where
    mass : ℝ
    debt : ℝ

namespace Vertex

variable {P Q : Set Vertex} {x y : Vertex}

/-- The displayed vertex may depend on the unit price. This permits
interpolation over a polygon, including discarding surplus mass. -/
def Covers (P : Set Vertex) (x : Vertex) : Prop :=
    ∀ u : ℝ, -0.25 ≤ u → ∃ y ∈ P, x.debt - u * x.mass ≤ y.debt - u * y.mass

theorem of_mem (hx : x ∈ P) : Covers P x := fun _ _ => ⟨_, hx, le_rfl⟩

theorem chord {w : Vertex} (hx : Covers P x) (hy : Covers P y)
        {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1)
        (m : (1 - t) * x.mass + t * y.mass ≤ w.mass)
        (c : w.debt + 0.25 * (w.mass - ((1 - t) * x.mass + t * y.mass)) ≤
            (1 - t) * x.debt + t * y.debt) : Covers P w := by
    intro u hu
    obtain ⟨i, hi, li⟩ := hx u hu
    obtain ⟨j, hj, lj⟩ := hy u hu
    have b : w.debt - u * w.mass ≤
            (1 - t) * (i.debt - u * i.mass) + t * (j.debt - u * j.mass) := by
        linarith only [mul_nonneg (sub_nonneg.mpr hu) (sub_nonneg.mpr m), c,
            mul_le_mul_of_nonneg_left li (sub_nonneg.mpr ht.2),
            mul_le_mul_of_nonneg_left lj ht.1]
    rcases le_total (i.debt - u * i.mass) (j.debt - u * j.mass) with h | h
    · exact ⟨j, hj, by linarith only [b, mul_le_mul_of_nonneg_left h (sub_nonneg.mpr ht.2)]⟩
    exact ⟨i, hi, by linarith only [b, mul_le_mul_of_nonneg_left h ht.1]⟩

/-- The two polygons may use distinct partitions. In particular, the
admissible trial pairs need not agree between consecutive vertices. -/
theorem combine (hx : Covers P x) (hy : Covers Q y)
        (checks : ∀ i ∈ P, ∀ j ∈ Q, Dual B e h i.mass j.mass (i.debt + j.debt)) :
        Dual B e h x.mass y.mass (x.debt + y.debt) := by
    intro d hd u v huv
    obtain ⟨i, hi, li⟩ := hx u huv.1
    obtain ⟨j, hj, lj⟩ := hy v huv.2.1
    linarith only [li, lj, checks i hi j hj d hd u v huv]

end Vertex

/-- In each direction move the two entries of the Bellman inequality to
their own side of the cut. The extra half unit on the left covers rounding
the debt up to a multiple of two. -/
def leftDebt (x : Node) (r : Entry) (rev : Bool) : Vertex :=
    ⟨Draw.weight x.2.1 x.2.2, units ((if rev then r.back else -r.front - r.raw) + 1)⟩

def rightDebt (y : Node) (r : Entry) (rev : Bool) : Vertex :=
    ⟨Draw.weight y.2.1 y.2.2, units (if rev then -r.back - r.raw else r.front)⟩

theorem Corner.positive {g x a b} (hx : Corner g x a b) :
        0 < Draw.weight x.2.1 x.2.2 := by
    obtain ⟨ha, ⟨i, hi⟩, ⟨j, hj⟩⟩ := hx
    rw [← hi, ← hj]
    exact source_Ioo (Tag.sorted ha i j)

namespace Inputs

/-- For a fixed shared tick, only the two sets of vertices interact.
The remaining checks concern individual bands. The two directions may
use different polygons, and infeasible grades need no coverage. -/
structure Polygons (D : Inputs) (g : Pass) where
    left : Tag → ℤ → Grade → Bool → Set Vertex
    right : Tag → ℤ → Grade → Bool → Set Vertex
    cut : ∀ t u, Neighbors g t u → ∀ j h rev,
        ∀ i ∈ left t j h rev, ∀ k ∈ right u j h rev,
        Dual D.book (D.prices g j).bid h i.mass k.mass (i.debt + k.debt)
    band : ∀ x, (∃ a b, Corner g x a b) → ∃ r : Entry,
        r.front ≤ initial false x ∧ r.back ≤ initial true x ∧
        units r.raw ≤ D.lowerIncome g x ∧
        (∀ h, (∃ y, Contact g x y h) → ∀ rev,
            Vertex.Covers (left x.1 x.2.2 h rev) (leftDebt x r rev)) ∧
        (∀ h, (∃ y, Contact g y x h) → ∀ rev,
            Vertex.Covers (right x.1 x.2.1 h rev) (rightDebt x r rev)) ∧
        ∀ l, l = x.1.neg ∨ x.1.layer = Layer.central → g.uses x.1.layer →
            2 * targetScore g x.1.layer (outX l x.2.1 x.2.2) (outY l x.2.1 x.2.2) ≤
                r.front + r.raw + r.back

theorem thresholds_of_polygons (D : Inputs) (proofs : ∀ g, Nonempty (D.Polygons g)) :
        D.Thresholds := by
    classical
    intro g z hz l hl hu
    obtain ⟨p⟩ := proofs g
    choose f hf using p.band
    let r (x : Node) := if h : ∃ a b, Corner g x a b then f x h else (⟨0, 0, 0⟩ : Entry)
    have eq (x : Node) (h : ∃ a b, Corner g x a b) : r x = f x h := dif_pos h
    have start (x : Node) : (r x).front ≤ initial false x ∧ (r x).back ≤ initial true x := by
        by_cases h : ∃ a b, Corner g x a b
        · rw [eq x h]
          exact ⟨(hf x h).1, (hf x h).2.1⟩
        simp only [r, dif_neg h, initial]
        split_ifs <;> norm_num
    have band {x} (h : ∃ a b, Corner g x a b) : (r x).raw ≤ D.raw g x := by
        rw [eq x h]
        obtain ⟨a, b, w⟩ := h
        apply D.le_raw g x w
        exact fun _ _ u => (hf x ⟨a, b, w⟩).2.2.1.trans (D.lowerIncome_le u)
    have adjacent {x y h} (hc : Contact g x y h) :
            required (r x) (r y) ≤ D.joint g x y := by
        apply D.le_joint g x y hc
        intro k hk
        obtain ⟨a, b, c, hx, hy, _⟩ := hk.2.2
        apply lines_of_dual D hx.positive hy.positive
        have ex : ∃ a b, Corner g x a b := ⟨a, b, hx⟩
        have ey : ∃ b c, Corner g y b c := ⟨b, c, hy⟩
        have left := (hf x ex).2.2.2.1 k ⟨y, hk⟩
        have right := (hf y ey).2.2.2.2.1 k ⟨x, hk⟩
        rw [← eq x ex] at left
        rw [← eq y ey, ← hk.2.1] at right
        have bound (rev : Bool) := Vertex.combine (left rev) (right rev)
            (p.cut x.1 y.1 hk.1 x.2.2 k rev)
        intro d hd u v huv
        obtain ⟨rev, lower⟩ : ∃ rev, units (2 * required (r x) (r y)) ≤
                (leftDebt x (r x) rev).debt + (rightDebt y (r y) rev).debt := by
            unfold required
            rcases le_total ((r y).front - (r x).front - (r x).raw)
                ((r x).back - (r y).back - (r y).raw) with he | he
            · refine ⟨true, ?_⟩
              simp only [leftDebt, rightDebt, if_true, ← units_add]
              exact units_mono (by omega)
            refine ⟨false, ?_⟩
            simp only [leftDebt, rightDebt, Bool.false_eq_true, if_false, ← units_add]
            exact units_mono (by omega)
        exact lower.trans (bound rev d hd u v huv)
    have total := (hf z hz).2.2.2.2.2 l hl hu
    rw [← eq z hz] at total
    refine total.trans (add_le_add (add_le_add ?_ (band hz)) ?_)
    · apply D.le_label g false (fun x => (r x).front) (fun x => (start x).1)
      rintro x y ⟨h, hc⟩
      change Contact g x y h at hc
      obtain ⟨a, b, _, ha, _⟩ := hc.2.2
      have he := band ⟨a, b, ha⟩
      have hj := adjacent hc
      unfold required at hj
      change (r y).front ≤ (r x).front + (D.raw g x + 2 * D.joint g x y)
      omega
    · apply D.le_label g true (fun x => (r x).back) (fun x => (start x).2)
      rintro y x ⟨h, hc⟩
      change Contact g x y h at hc
      obtain ⟨_, b, d, _, hb, _⟩ := hc.2.2
      have he := band ⟨b, d, hb⟩
      have hj := adjacent hc
      unfold required at hj
      change (r x).back ≤ (r y).back + (D.raw g y + 2 * D.joint g x y)
      omega

end Inputs
end
end Witsenhausen.Anchor.Discharge.ShapeCert