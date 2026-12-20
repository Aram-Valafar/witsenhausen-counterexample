import Discharge.ShapeCert.Trials.Transform

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform

open Shape Set

noncomputable section

variable {ι : Type} [Fintype ι] [Nonempty ι]

abbrev Samples (ι : Type) := ι → Bool → ℝ

def Near (m : Weights ι) (a c : ι → ℝ) (p : Samples ι) : Prop :=
    ∀ i s, |sample m a c i s - p i s| ≤ 9e-16

def Accurate (m : Weights ι) (a : ι → ℝ) (p : Samples ι) : Prop :=
    ∀ i, |m.riskAt a (a i) - p i false| ≤ 1e-15 ∧ |m.slope a (a i) - p i true| ≤ 1e-15

theorem Near.accurate {m : Weights ι} {a c : ι → ℝ} {p : Samples ι}
        (ap : Near m a c p) (hc : Close a c) (h : Quadrature.Evaluated m a) :
        Accurate m a p := by
    have e (i : ι) (s : Bool) := (abs_sub_le _ _ _).trans
        (add_le_add (sample_error m hc i s) (ap i s))
    intro i
    exact ⟨(abs_sub_le _ _ _).trans ((add_le_add (h i).1 (e i false)).trans (by norm_num)),
           (abs_sub_le _ _ _).trans ((add_le_add (h i).2 (e i true)).trans (by norm_num))⟩

omit [Nonempty ι] in
private theorem average {m : Weights ι} {x y : ι → ℝ} {r : ℝ}
        (h : ∀ i, |x i - y i| ≤ r) :
        |(∑ i, m.w i * x i) - ∑ i, m.w i * y i| ≤ m.total * r := by
    rw [← Finset.sum_sub_distrib, Weights.total, Finset.sum_mul]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    apply Finset.sum_le_sum
    intro i _
    rw [← mul_sub, abs_mul, abs_of_pos (m.pos i)]
    exact mul_le_mul_of_nonneg_left (h i) (m.pos i).le

def loss (m : Weights ι) (p : Samples ι) := ∑ i, m.w i * p i false

omit [Nonempty ι] in
theorem Accurate.loss {m : Weights ι} {a : ι → ℝ} {p : Samples ι} (h : Accurate m a p) :
        |m.mmse a - loss m p| ≤ m.total * 1e-15 :=
    average (fun i => (h i).1)

private theorem variation {m : Weights Bin} {g u : Bin → ℝ}
        (h : ∀ i, |g i - u i| ≤ 2e-15) (i : Bin) :
        |m.center g i - m.center u i| ≤ 4e-15 := by
    have w := average (m := m) h
    rw [← m.mass_mean, ← m.mass_mean, ← mul_sub, abs_mul, abs_of_pos m.positive] at w
    have b := le_of_mul_le_mul_left w m.positive
    unfold Weights.center
    rw [abs_le] at *
    constructor <;> linarith only [b, abs_le.mp (h i)]

def charge (m : Weights Bin) (a u : Bin → ℝ) :=
    ∑ i, m.w i * (0.125 * m.center a i ^ 2 +
        2 * (m.center u i - 0.25 * m.center a i) ^ 2)

private theorem charge_le (m : Weights Bin) (a : Bin → ℝ) {g u : Bin → ℝ}
        (h : ∀ i, |g i - u i| ≤ 2e-15)
        (b : ∀ i, |m.center u i - 0.25 * m.center a i| ≤ 4) :
        charge m a g ≤ charge m a u + m.total * 7e-14 := by
    unfold charge Weights.total
    rw [Finset.sum_mul, ← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i _
    rw [← mul_add]
    apply mul_le_mul_of_nonneg_left _ (m.pos i).le
    have err := variation (m := m) h i
    have tot : |m.center g i + m.center u i - 0.5 * m.center a i| ≤ 8.1 := by
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp err, abs_le.mp (b i)]
    have prod := mul_le_mul err tot (abs_nonneg _) (by norm_num)
    rw [← abs_mul] at prod
    linarith only [(abs_le.mp prod).2]

private theorem vector_error (m : Weights Bin) (a : Bin → ℝ) {g u : Bin → ℝ}
        (h : ∀ i, |g i - u i| ≤ 2e-15) {p : Bin → ℝ}
        (v : ∀ i, |p i - sensitivity m a u i| ≤ 0.509 / 2 ^ 30) (i : Bin) :
        |p i - sensitivity m a g i| ≤ 0.51 / 2 ^ 30 := by
    have e := abs_le.mp (variation (m := m) h i)
    have f := abs_le.mp (v i)
    unfold sensitivity at *
    rw [abs_le]
    constructor <;> linarith only [e, f]

def diff (p : Samples Bin) (w : Samples (Bin ⊕ Bin)) (side : Bin → Bin ⊕ Bin) (i : Bin) :=
    w (side i) true - p i true / 2

/-- Only arithmetic on the sample arrays remains after the two transforms.
This allows dyadic rounding of each vector component to 30 fractional bits. -/
structure Fits (m n : Weights Bin) (a b : Bin → ℝ)
        (l r : Samples Bin) (w : Samples (Bin ⊕ Bin)) (p : Quote) : Prop where
    base : p.intercept + 1.21e-10 + 2e-15 * |n.mean b - m.mean a| ≤
        loss (m.join n) w - loss m l / 2 - loss n r / 2 -
        charge m a (diff l w .inl) - charge n b (diff r w .inr) +
        (∑ i, m.w i * diff l w .inl i) * (n.mean b - m.mean a)
    rate : (∑ i, m.w i * diff l w .inl i) + 2e-15 ≤ p.slope
    left : ∀ i, |p.left i - sensitivity m a (diff l w .inl) i| ≤ 0.509 / 2 ^ 30
    right : ∀ i, |p.right i - sensitivity n b (diff r w .inr) i| ≤ 0.509 / 2 ^ 30
    first : ∀ i, |m.center (diff l w .inl) i - 0.25 * m.center a i| ≤ 4
    second : ∀ i, |n.center (diff r w .inr) i - 0.25 * n.center b i| ≤ 4

theorem Fits.below {m n : Weights Bin} {a b : Bin → ℝ}
        {l r : Samples Bin} {w : Samples (Bin ⊕ Bin)} {p : Quote}
        (fit : Fits m n a b l r w p) (mass : m.total + n.total = 1)
        (hl : Accurate m a l) (hr : Accurate n b r)
        (hw : Accurate (m.join n) (Sum.elim a b) w) :
        p.Below (ShapeCert.coefficients m n a b) := by
    let M := m.join n
    let t := Sum.elim a b
    let g i := M.slope t (a i) - m.slope a (a i) / 2
    let h i := M.slope t (b i) - n.slope b (b i) / 2
    have f (i : Bin) : |g i - diff l w .inl i| ≤ 2e-15 := by
        have e : |M.slope t (a i) - w (.inl i) true| ≤ 1e-15 := (hw (.inl i)).2
        unfold g diff
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp e, abs_le.mp (hl i).2]
    have k (i : Bin) : |h i - diff r w .inr i| ≤ 2e-15 := by
        have e : |M.slope t (b i) - w (.inr i) true| ≤ 1e-15 := (hw (.inr i)).2
        unfold h diff
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp e, abs_le.mp (hr i).2]
    have rate : |(∑ i, m.w i * g i) - ∑ i, m.w i * diff l w .inl i| ≤ 2e-15 :=
        (average (m := m) f).trans (by linarith only [mass, n.positive])
    have bound : ∑ i, m.w i * g i ≤ p.slope := by
        linarith only [(abs_le.mp rate).2, fit.rate]
    refine ⟨?_, ?_,
        vector_error m a f fit.left, vector_error n b k fit.right⟩
    case refine_2 =>
        simp only [ShapeCert.coefficients]
        exact bound
    have both : M.total = 1 := by
        simp only [M, Weights.join, Weights.total, Fintype.sum_sum_type,
            Sum.elim_inl, Sum.elim_inr]
        exact mass
    have x : |M.mmse t - loss M w| ≤ 1e-15 :=
        hw.loss.trans (by rw [show (m.join n).total = 1 from both, one_mul])
    have y := mul_le_mul_of_nonneg_right rate (abs_nonneg (n.mean b - m.mean a))
    rw [← abs_mul] at y
    simp only [ShapeCert.coefficients, Weights.quote, Pi.zero_apply, zero_mul, add_zero, sub_zero]
    change p.intercept + 1.2e-10 ≤ M.mmse t - m.mmse a / 2 - n.mmse b / 2 -
        charge m a g - charge n b h + (∑ i, m.w i * g i) * (n.mean b - m.mean a)
    linarith only [mass, fit.base, (abs_le.mp x).1, (abs_le.mp hl.loss).2,
        (abs_le.mp hr.loss).2, charge_le m a f fit.first, charge_le n b k fit.second,
        (abs_le.mp y).1]

theorem trial_below {d : Capture} {j : TrialIndex}
        {l r : Samples Bin} {w : Samples (Bin ⊕ Bin)} {p : Quote}
        (hl : Near (firstMass d.book j) (d.book.a j) (fun _ => center d j true) l)
        (hr : Near (secondMass d.book j) (d.book.b j) (fun _ => center d j false) r)
        (hw : Near ((firstMass d.book j).join (secondMass d.book j))
            (Sum.elim (d.book.a j) (d.book.b j))
            (Sum.elim (fun _ => center d j true) (fun _ => center d j false)) w)
        (fit : Fits (firstMass d.book j) (secondMass d.book j)
            (d.book.a j) (d.book.b j) l r w p) : p.Below (recorded d.book j) := by
    obtain ⟨x, y⟩ := close d j
    obtain ⟨u, v, z⟩ := Quadrature.trials d j
    apply fit.below _ (hl.accurate x u) (hr.accurate y v) (hw.accurate (x.join y) z)
    simp only [firstMass, secondMass, Weights.total_scale, Mesh.unit]
    ring

end
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform