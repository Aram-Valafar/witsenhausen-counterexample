import Discharge.ShapeCert.Moments

/-! The four quantities per trial in the support calculation are independent
of the incoming bid. The two vectors can be rounded before the bid is known.
Two different pairs of trials may be needed to cover the distance interval. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Shape Set

noncomputable section

structure Quote where
    intercept : ℝ
    slope : ℝ
    left : Bin → ℝ
    right : Bin → ℝ

def debit (m : Weights Bin) (v e : Bin → ℝ) := ∑ i, m.w i * (e i * (v i + 2 * e i))

def Quote.atBid (c : Quote) (m n : Weights Bin) (e : Bid Bin) (d : ℝ) :=
    c.intercept - c.slope * d - debit m c.left e.left - debit n c.right e.right

def sensitivity (m : Weights Bin) (a g : Bin → ℝ) (i : Bin) :=
    m.center a i - 4 * (m.center g i - 0.25 * m.center a i)

def coefficients (m n : Weights Bin) (a b : Bin → ℝ) : Quote :=
    let w := m.join n
    let u := Sum.elim a b
    let g i := w.slope u (a i) - m.slope a (a i) / 2
    let h i := w.slope u (b i) - n.slope b (b i) / 2
    ⟨m.quote n a 0 b 0 0, ∑ i, m.w i * g i, sensitivity m a g, sensitivity n b h⟩

private theorem penalty (m : Weights Bin) (a g e : Bin → ℝ) :
        (∑ i, m.w i * (0.125 * m.center a i ^ 2 + e i * m.center a i +
            2 * (m.center g i - 0.25 * m.center a i - e i) ^ 2)) =
        (∑ i, m.w i * (0.125 * m.center a i ^ 2 +
            2 * (m.center g i - 0.25 * m.center a i) ^ 2)) + debit m (sensitivity m a g) e := by
    rw [debit, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    unfold sensitivity
    ring

theorem coefficients_eq (m n : Weights Bin) (a b : Bin → ℝ) (e : Bid Bin) (d : ℝ) :
        (coefficients m n a b).atBid m n e d = m.quote n a e.left b e.right d := by
    simp only [coefficients, Quote.atBid, Weights.quote, Pi.zero_apply, zero_mul, add_zero,
        sub_zero]
    rw [penalty m a _ e.left, penalty n b _ e.right]
    ring

/-- Rounding tolerances in the support table. -/
structure Quote.Below (p q : Quote) : Prop where
    base : p.intercept + 1.2e-10 ≤ q.intercept
    rate : q.slope ≤ p.slope
    first : ∀ i, |p.left i - q.left i| ≤ 0.51 / 2 ^ 30
    second : ∀ i, |p.right i - q.right i| ≤ 0.51 / 2 ^ 30

private theorem debit_le (m : Weights Bin) {u v e : Bin → ℝ}
        (h : ∀ i, |u i - v i| ≤ 0.51 / 2 ^ 30) (c : ∀ i, |e i| ≤ 0.25) :
        debit m v e - debit m u e ≤ m.total * (0.25 * (0.51 / 2 ^ 30)) := by
    unfold debit Weights.total
    rw [← Finset.sum_sub_distrib, Finset.sum_mul]
    apply Finset.sum_le_sum
    intro i _
    have u₁ := mul_le_mul (c i) (h i) (abs_nonneg _) (by norm_num)
    rw [← abs_mul] at u₁
    rw [← mul_sub]
    apply mul_le_mul_of_nonneg_left _ (m.pos i).le
    linarith only [(abs_le.mp u₁).1]

theorem Quote.Below.sound {p q : Quote} (h : p.Below q) {m n : Weights Bin}
        (hs : m.total + n.total = 1) {e : Bid Bin} (he : e.capped) {d : ℝ} (hd : 0 ≤ d) :
        p.atBid m n e d ≤ q.atBid m n e d := by
    unfold atBid
    linarith only [h.base, mul_le_mul_of_nonneg_right h.rate hd, hs,
        debit_le m h.first he.1, debit_le n h.second he.2]

def firstMass (B : Book Bin) (i : TrialIndex) := rankMesh.m.scaleBy (B.first_pos i)
def secondMass (B : Book Bin) (i : TrialIndex) := rankMesh.m.scaleBy (B.second_pos i)

def recorded (B : Book Bin) (i : TrialIndex) :=
    coefficients (firstMass B i) (secondMass B i) (B.a i) (B.b i)

def quoted (B : Book Bin) (c : TrialIndex → Quote) (e : Bid Bin) (i : TrialIndex) (d : ℝ) :=
    (c i).atBid (firstMass B i) (secondMass B i) e d

theorem quoted_le {B : Book Bin} {c : TrialIndex → Quote} {e : Bid Bin} (he : e.capped)
        {i : TrialIndex} (hi : (c i).Below (recorded B i)) {d : ℝ} (hd : 0 ≤ d) :
        quoted B c e i d ≤ B.value rankMesh.m i e.left e.right d := by
    have hm : (firstMass B i).total + (secondMass B i).total = 1 := by
        simp only [firstMass, secondMass, Weights.total_scale, Mesh.unit]
        ring
    exact (hi.sound hm he hd).trans_eq (coefficients_eq _ _ _ _ _ _)

structure Pair where
    i : TrialIndex
    j : TrialIndex
    p : ℝ
    q : ℝ

namespace Pair

variable (r : Pair) (B : Book Bin) (c : TrialIndex → Quote) (e : Bid Bin) (a b : ℝ)

structure Valid (h : Grade) : Prop where
    one : (c r.i).Below (recorded B r.i)
    two : (c r.j).Below (recorded B r.j)
    ratio₁ : Grade.Both (B.share r.i) (1 - B.share r.i) h.allowance
    ratio₂ : Grade.Both (B.share r.j) (1 - B.share r.j) h.allowance
    pos₁ : 0 ≤ r.p
    pos₂ : 0 ≤ r.q
    left : r.p * B.share r.i + r.q * B.share r.j ≤ a
    right : r.p * (1 - B.share r.i) + r.q * (1 - B.share r.j) ≤ b

def price (d : ℝ) :=
    r.p * quoted B c e r.i d + r.q * quoted B c e r.j d +
        e.impulse * d - 0.25 * (a + b - r.p - r.q)

theorem chord (d : ℝ) :
        (10 - d) * r.price B c e a b 5 + (d - 5) * r.price B c e a b 10 =
            5 * r.price B c e a b d := by
    unfold price quoted Quote.atBid
    ring

end Pair

structure Certificate (B : Book Bin) (c : TrialIndex → Quote) (e : Bid Bin)
        (h : Grade) (a b z : ℝ) where
    l : Pair
    r : Pair
    w : ℝ
    hw : w ∈ Icc (0 : ℝ) 1
    hl : l.Valid B c a b h
    hr : r.Valid B c a b h
    low : z ≤ (1 - w) * l.price B c e a b 5 + w * r.price B c e a b 5
    high : z ≤ (1 - w) * l.price B c e a b 10 + w * r.price B c e a b 10

theorem Certificate.lines {B : Book Bin} {c : TrialIndex → Quote} {e : Bid Bin}
        {h : Grade} {a b z : ℝ} (v : Certificate B c e h a b z) (he : e.capped) :
        Lines B rankMesh.m e h a b z := by
    intro d hd
    have bound : z ≤ (1 - v.w) * v.l.price B c e a b d + v.w * v.r.price B c e a b d := by
        linarith only [mul_le_mul_of_nonneg_left v.low (sub_nonneg.mpr hd.2),
            mul_le_mul_of_nonneg_left v.high (sub_nonneg.mpr hd.1),
            congrArg (fun t => (1 - v.w) * t) (v.l.chord B c e a b d),
            congrArg (fun t => v.w * t) (v.r.chord B c e a b d)]
    have pick : ∃ p : Pair, p.Valid B c a b h ∧ z ≤ p.price B c e a b d := by
        rcases le_total (v.l.price B c e a b d) (v.r.price B c e a b d) with hle | hle
        · exact ⟨v.r, v.hr, by linarith only [bound,
              mul_le_mul_of_nonneg_left hle (sub_nonneg.mpr v.hw.2)]⟩
        exact ⟨v.l, v.hl, by linarith only [bound, mul_le_mul_of_nonneg_left hle v.hw.1]⟩
    obtain ⟨p, hp, hle⟩ := pick
    have hd' : 0 ≤ d := by linarith only [hd.1]
    refine ⟨p.i, p.j, p.p, p.q, hp.ratio₁, hp.ratio₂, hp.pos₁, hp.pos₂,
        hp.left, hp.right, hle.trans ?_⟩
    exact sub_le_sub (add_le_add (add_le_add
        (mul_le_mul_of_nonneg_left (quoted_le he hp.one hd') hp.pos₁)
        (mul_le_mul_of_nonneg_left (quoted_le he hp.two hd') hp.pos₂)) le_rfl) le_rfl

/-- The least integer price that pays both Bellman inequalities. -/
def required (x y : Entry) : ℤ :=
    (max (y.front - x.front - x.raw) (x.back - y.back - y.raw) + 1) / 2

namespace Inputs

/-- One pass can be certified without reading any entry of the symbolic replay.
The row labels need only be lower bounds, and only used trials require quotes. -/
structure Sheet (D : Inputs) (g : Pass) (c : TrialIndex → Quote) (r : Node → Entry) : Prop where
    start : ∀ x, (r x).front ≤ initial false x ∧ (r x).back ≤ initial true x
    band : ∀ x, (∃ a b, Corner g x a b) → units (r x).raw ≤ D.lowerIncome g x
    cut : ∀ x y h, Contact g x y h →
        Nonempty (Certificate D.book c (D.prices g x.2.2).bid h (Draw.weight x.2.1 x.2.2)
            (Draw.weight y.2.1 y.2.2) (units (2 * required (r x) (r y))))
    total : ∀ x, (∃ a b, Corner g x a b) → ∀ l, l = x.1.neg ∨ x.1.layer = Layer.central →
        g.uses x.1.layer → 2 * targetScore g x.1.layer (outX l x.2.1 x.2.2)
            (outY l x.2.1 x.2.2) ≤ (r x).front + (r x).raw + (r x).back

theorem thresholds_of_sheets (D : Inputs)
        (cap : ∀ g j, (D.prices g j).bid.capped)
        (sheets : ∀ g, ∃ c r, D.Sheet g c r) : D.Thresholds := by
    intro g z hz l hl hu
    obtain ⟨c, r, s⟩ := sheets g
    have local_le {x} (h : ∃ a b, Corner g x a b) : (r x).raw ≤ D.raw g x := by
        obtain ⟨a, b, w⟩ := h
        apply D.le_raw g x w
        exact fun _ _ u => (s.band x ⟨a, b, w⟩).trans (D.lowerIncome_le u)
    have adjacent {x y h} (hc : Contact g x y h) :
            required (r x) (r y) ≤ D.joint g x y := by
        apply D.le_joint g x y hc
        intro k hk
        obtain ⟨v⟩ := s.cut x y k hk
        exact v.lines (cap _ _)
    refine (s.total z hz l hl hu).trans
        (add_le_add (add_le_add ?_ (local_le hz)) ?_)
    · apply D.le_label g false (fun x => (r x).front) (fun x => (s.start x).1)
      rintro x y ⟨h, hc⟩
      change Contact g x y h at hc
      obtain ⟨a, b, _, ha, _⟩ := hc.2.2
      have he := local_le ⟨a, b, ha⟩
      have hj := adjacent hc
      unfold required at hj
      change (r y).front ≤ (r x).front + (D.raw g x + 2 * D.joint g x y)
      omega
    · apply D.le_label g true (fun x => (r x).back) (fun x => (s.start x).2)
      rintro y x ⟨h, hc⟩
      change Contact g x y h at hc
      obtain ⟨_, b, d, _, hb, _⟩ := hc.2.2
      have he := local_le ⟨b, d, hb⟩
      have hj := adjacent hc
      unfold required at hj
      change (r x).back ≤ (r y).back + (D.raw g y + 2 * D.joint g x y)
      omega

end Inputs
end
end Witsenhausen.Anchor.Discharge.ShapeCert
