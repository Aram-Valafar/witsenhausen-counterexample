import Discharge.ShapeCert.Trials.Integer

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

open Shape Frozen

/-- Means and charges need no division before quantization of the quote. -/
structure Detail where
    share : ℤ
    atom : Bin → ℤ
    gain : Bin → ℤ
    loss : Bin → ℤ

def detail (s : ℤ) (x : Profile Bin) (l : Report Bin) (w : Report (Bin ⊕ Bin))
        (f : Bin → Bin ⊕ Bin) : Detail where
    share := s
    atom := x.atom
    gain i := 2 * w.result (f i) true - l.result i true
    loss i := 2 * w.result (f i) false - l.result i false

def tally (x : Bin → ℤ) : ℤ := ∑ i, binSize i * x i

namespace Detail

variable (d : Detail)

def centered (x : Bin → ℤ) (i : Bin) := 2 ^ 21 * x i - tally x

def shift (i : Bin) := 2 ^ 56 * centered d.atom i

def residual (i : Bin) := 2 * 81920 * centered d.gain i - d.shift i

def cost := tally (fun i => d.shift i ^ 2 + d.residual i ^ 2)

def unit : ℤ := 81920 * 2 ^ 56 * 2 ^ 21

structure Decodes (m : Weights Bin) (a g h : Bin → ℝ) : Prop where
    total : m.total = d.share / (2 ^ 24 : ℝ)
    weights : ∀ i, m.w i = d.share * (binSize i : ℝ) / 2 ^ 45
    act : ∀ i, a i = d.atom i / (81920 : ℝ)
    slope : ∀ i, g i = d.gain i / (2 ^ 57 : ℝ)
    value : ∀ i, h i = d.loss i / (2 ^ 57 : ℝ)

variable {d} {m : Weights Bin} {a g h : Bin → ℝ}

theorem decodes {s : ℤ} {x : Profile Bin} {c : Bin → ℝ}
        (model : x.Models m a c) (mass : m.total = s / (2 ^ 24 : ℝ))
        (weights : ∀ i, x.weight i = s * binSize i)
        (l : Report Bin) (w : Report (Bin ⊕ Bin)) (f : Bin → Bin ⊕ Bin) :
        (detail s x l w f).Decodes m a (diff l.samples w.samples f)
            (fun i => w.samples (f i) false - l.samples i false / 2) := by
    refine ⟨mass, ?_, model.actions, ?_, ?_⟩
    · intro i
      rw [model.weights, weights, Int.cast_mul]
      rfl
    all_goals
        intro i
        simp only [detail, diff, Report.samples, Int.cast_sub, Int.cast_mul, Int.cast_ofNat]
        ring

namespace Decodes

variable (e : d.Decodes m a g h)
include e

private theorem sum {u : Bin → ℝ} (x : Bin → ℤ) (b : ℝ)
        (hx : ∀ i, u i = (x i : ℝ) / b) :
        ∑ i, m.w i * u i = d.share * (tally x : ℝ) / (2 ^ 45 * b) := by
    simp only [tally, Int.cast_sum, Int.cast_mul, Finset.mul_sum, Finset.sum_div]
    apply Finset.sum_congr rfl
    intro i _
    rw [e.weights, hx, div_mul_div_comm, mul_assoc]

private theorem mean {u : Bin → ℝ} (x : Bin → ℤ) (b : ℝ)
        (hx : ∀ i, u i = (x i : ℝ) / b) :
        m.mean u = (tally x : ℝ) / (2 ^ 21 * b) := by
    apply mul_left_cancel₀ m.positive.ne'
    rw [m.mass_mean, e.sum x b hx, e.total]
    ring

theorem location : m.mean a = (tally d.atom : ℝ) / (2 ^ 21 * 81920) :=
    e.mean _ _ e.act

theorem rate : ∑ i, m.w i * g i = d.share * (tally d.gain : ℝ) / (2 ^ 45 * 2 ^ 57) :=
    e.sum _ _ e.slope

theorem benefit : ∑ i, m.w i * h i = d.share * (tally d.loss : ℝ) / (2 ^ 45 * 2 ^ 57) :=
    e.sum _ _ e.value

theorem offset (i : Bin) : m.center a i = d.shift i / (unit : ℝ) := by
    rw [Weights.center, e.location, e.act, shift, centered, unit]
    push_cast
    ring

theorem adjusted (i : Bin) :
        m.center g i - 0.25 * m.center a i = d.residual i / (4 * (unit : ℝ)) := by
    rw [e.offset, Weights.center, e.mean _ _ e.slope, e.slope, residual, centered, unit]
    push_cast
    ring

theorem debit : charge m a g = d.share * (d.cost : ℝ) / (2 ^ 45 * 8 * (unit : ℝ) ^ 2) := by
    unfold charge
    rw [mul_assoc (2 ^ 45 : ℝ) 8]
    apply e.sum (fun i => d.shift i ^ 2 + d.residual i ^ 2) (8 * (unit : ℝ) ^ 2)
    intro i
    rw [e.adjusted, e.offset]
    push_cast
    ring

theorem vector (i : Bin) :
        sensitivity m a g i = (↑(d.shift i - d.residual i) : ℝ) / unit := by
    rw [sensitivity, e.adjusted, e.offset, Int.cast_sub]
    ring

end Decodes

def component (d : Detail) (i : Bin) : ℤ :=
    ((d.shift i - d.residual i) * 2 ^ 30 + unit / 2) / unit

theorem Decodes.component_ok (e : d.Decodes m a g h) (i : Bin) :
        |d.component i / (2 ^ 30 : ℝ) - sensitivity m a g i| ≤ 0.509 / 2 ^ 30 := by
    rw [e.vector]
    let n := d.shift i - d.residual i
    have hn : 2 * |d.component i * unit - n * 2 ^ 30| ≤ unit := by
        change 2 * |(n * 2 ^ 30 + unit / 2) / unit * unit - _| ≤ unit
        unfold unit
        rw [abs_eq_max_neg]
        omega
    have he : (2 : ℝ) * |(d.component i : ℝ) * unit - ↑n * 2 ^ 30| ≤ unit := by
        exact_mod_cast hn
    change |d.component i / (2 ^ 30 : ℝ) - ↑n / unit| ≤ _
    have hg : |(d.component i : ℝ) * unit - ↑n * 2 ^ 30| ≤ (unit : ℝ) / 2 := by
        rw [le_div_iff₀ (by norm_num : (0 : ℝ) < 2), mul_comm]
        exact he
    rw [abs_le] at hg ⊢
    norm_num [unit] at hg ⊢
    constructor <;> linarith only [hg]

def Small (d : Detail) : Prop := ∀ i, |d.residual i| ≤ 16 * unit

theorem Decodes.small (e : d.Decodes m a g h) (u : d.Small) (i : Bin) :
        |m.center g i - 0.25 * m.center a i| ≤ 4 := by
    have hi : |(d.residual i : ℝ)| ≤ 16 * (unit : ℝ) := by exact_mod_cast u i
    rw [e.adjusted, abs_div, abs_of_pos (show 0 < 4 * (unit : ℝ) by norm_num [unit]),
        div_le_iff₀ (by norm_num [unit] : 0 < 4 * (unit : ℝ))]
    linarith only [hi]

end Detail

open Detail

def distance (x y : Detail) := tally y.atom - tally x.atom
def rate (x : Detail) := x.share * tally x.gain

def net (x y : Detail) :=
    (x.share * tally x.loss + y.share * tally y.loss) * 4 * 81920 ^ 2 * 2 ^ 98 -
    x.share * x.cost - y.share * y.cost +
    rate x * distance x y * 4 * unit

def priceDen : ℤ := 2 ^ 45 * 8 * unit ^ 2
def lengthDen : ℤ := 2 ^ 21 * 81920
def rateDen : ℤ := 2 ^ 45 * 2 ^ 57

def tick (n d : ℤ) := (n * 2 ^ 44) / d

theorem tick_le (n d : ℤ) (hd : 0 < d) :
        tick n d / (2 ^ 44 : ℝ) ≤ n / (d : ℝ) := by
    rw [div_le_div_iff₀ (by norm_num) (by exact_mod_cast hd)]
    unfold tick
    have h := Int.ediv_mul_le (n * 2 ^ (44 : ℕ)) hd.ne'
    exact_mod_cast h

def intercept (x y : Detail) :=
    tick ((10 ^ 15 * net x y - 121000 * priceDen) * lengthDen -
        2 * |distance x y| * priceDen) (10 ^ 15 * priceDen * lengthDen)

def slope (x : Detail) :=
    -tick (-(10 ^ 15 * rate x + 2 * rateDen)) (10 ^ 15 * rateDen)

noncomputable def rounded (x y : Detail) : Quote :=
    ⟨intercept x y / (2 ^ 44 : ℝ), slope x / (2 ^ 44 : ℝ),
        fun i => x.component i / (2 ^ 30 : ℝ), fun i => y.component i / (2 ^ 30 : ℝ)⟩

theorem intercept_le (x y : Detail) :
        (rounded x y).intercept + 1.21e-10 + 2e-15 * |distance x y / (lengthDen : ℝ)| ≤
        net x y / (priceDen : ℝ) := by
    let n := (10 ^ 15 * net x y - 121000 * priceDen) * lengthDen -
        2 * |distance x y| * priceDen
    have h := tick_le n (10 ^ 15 * priceDen * lengthDen)
        (by norm_num [priceDen, unit, lengthDen])
    change tick n _ / (2 ^ 44 : ℝ) + _ + _ ≤ _
    rw [abs_div, abs_of_pos (show 0 < (lengthDen : ℝ) by norm_num [lengthDen])]
    apply (add_le_add_right (add_le_add_right h _) _).trans
    unfold n
    push_cast
    norm_num [priceDen, lengthDen, unit]
    linarith

theorem slope_ge (x y : Detail) :
        rate x / (rateDen : ℝ) + 2e-15 ≤ (rounded x y).slope := by
    simpa only [rounded, slope, Int.cast_neg, neg_div] using
        (show rate x / (rateDen : ℝ) + 2e-15 ≤
            -(↑(tick (-(10 ^ 15 * rate x + 2 * rateDen)) (10 ^ 15 * rateDen)) /
              (2 ^ 44 : ℝ)) from by
            apply le_neg.mpr
            apply (tick_le _ _ (by norm_num [rateDen])).trans
            push_cast
            norm_num [rateDen]
            linarith)

theorem net_le {x y : Detail} {m n : Weights Bin} {a b g f u v : Bin → ℝ}
        (l : x.Decodes m a g u) (r : y.Decodes n b f v) :
        (rounded x y).intercept + 1.21e-10 + 2e-15 * |n.mean b - m.mean a| ≤
        (∑ i, m.w i * u i) + (∑ i, n.w i * v i) - charge m a g - charge n b f +
        (∑ i, m.w i * g i) * (n.mean b - m.mean a) := by
    have eq : n.mean b - m.mean a = distance x y / (lengthDen : ℝ) := by
        rw [l.location, r.location, distance, Int.cast_sub, lengthDen]
        push_cast
        ring
    rw [eq, l.rate, l.benefit, r.benefit, l.debit, r.debit]
    apply (intercept_le x y).trans_eq
    unfold net rate priceDen lengthDen unit
    push_cast
    ring

private theorem benefit_add (m n : Weights Bin)
        (l r : Samples Bin) (w : Samples (Bin ⊕ Bin)) :
        loss (m.join n) w - loss m l / 2 - loss n r / 2 =
        (∑ i, m.w i * (w (.inl i) false - l i false / 2)) +
        (∑ i, n.w i * (w (.inr i) false - r i false / 2)) := by
    simp only [loss, Weights.join, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr,
        mul_sub, ← mul_div_assoc, Finset.sum_sub_distrib, ← Finset.sum_div]
    ring

def first (d : Capture) (j : TrialIndex) (l : Report Bin) (w : Report (Bin ⊕ Bin)) :=
    detail (d.share j.1) (left d j) l w .inl

def second (d : Capture) (j : TrialIndex) (r : Report Bin) (w : Report (Bin ⊕ Bin)) :=
    detail (2 ^ 24 - d.share j.1) (right d j) r w .inr

theorem rounded_below {d : Capture} {j : TrialIndex}
        {l r : Report Bin} {w : Report (Bin ⊕ Bin)}
        (hl : l.Valid (left d j)) (hr : r.Valid (right d j))
        (hw : w.Valid ((left d j).join (right d j)))
        (hs : (first d j l w).Small) (ht : (second d j r w).Small) :
        (rounded (first d j l w) (second d j r w)).Below (recorded d.book j) := by
    have m : (firstMass d.book j).total = d.share j.1 / (2 ^ 24 : ℝ) := by
        rw [firstMass, Weights.total_scale, Mesh.unit, mul_one]
        rfl
    have n : (secondMass d.book j).total = ↑(2 ^ 24 - d.share j.1 : ℤ) / (2 ^ 24 : ℝ) := by
        rw [secondMass, Weights.total_scale, Mesh.unit, mul_one]
        change 1 - (d.share j.1 : ℝ) / 2 ^ 24 = _
        push_cast
        ring
    have L := decodes (left_models d j) m (fun _ => rfl) l w .inl
    have R := decodes (right_models d j) n (fun _ => rfl) r w .inr
    apply trial_bound hl hr hw
    refine ⟨?_, ?_, L.component_ok, R.component_ok, L.small hs, R.small ht⟩
    · rw [benefit_add]
      exact net_le L R
    rw [L.rate]
    simpa only [rate, rateDen, Int.cast_mul, Int.cast_pow, Int.cast_ofNat] using
        slope_ge (first d j l w) (second d j r w)

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed