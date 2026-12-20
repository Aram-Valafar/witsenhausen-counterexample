import Mathlib.Tactic

/-!
A chain of receiver-risk minima at the Gaussian anchor. The corner weights
represent interpolation. The physical signed errors stay unrounded.
The analytic price estimates and the numerical cell checks are inputs.
-/

namespace Witsenhausen.Center

open Finset

/-- Simultaneous interpolation at the corners of a position and height cell. -/
structure Mix (A : Type) [Fintype A] where
  w : A → ℝ
  positive : ∀ x, 0 ≤ w x
  mass : ∑ x, w x = 1

variable {A : Type} [Fintype A]

namespace Mix

noncomputable def avg (m : Mix A) (f : A → ℝ) : ℝ := ∑ x, m.w x * f x

variable (m : Mix A)

theorem mono {f g : A → ℝ} (h : ∀ a, f a ≤ g a) : m.avg f ≤ m.avg g :=
  sum_le_sum fun a _ => mul_le_mul_of_nonneg_left (h a) (m.positive a)

@[simp] theorem const (c : ℝ) : m.avg (fun _ => c) = c := by
  simp [avg, ← sum_mul, m.mass]

@[simp] theorem add (f g : A → ℝ) :
    m.avg (fun a => f a + g a) = m.avg f + m.avg g := by
  simp [avg, mul_add, sum_add_distrib]

@[simp] theorem sub (f g : A → ℝ) :
    m.avg (fun a => f a - g a) = m.avg f - m.avg g := by
  simp [avg, mul_sub, sum_sub_distrib]

@[simp] theorem scale (c : ℝ) (f : A → ℝ) :
    m.avg (fun a => c * f a) = c * m.avg f := by
  simp [avg, mul_left_comm, mul_sum]

/-- Product interpolation averages the second cell first. -/
noncomputable def pair (n : Mix A) (f : A → A → ℝ) : ℝ :=
  m.avg fun x => n.avg (f x)

/-- Expected increase of a squared distance under centered rounding. -/
theorem squared (f : A → ℝ) (c : ℝ) :
    m.avg (fun i => (c - f i)^2) =
    (c-m.avg f)^2 + m.avg (fun i => (f i-m.avg f)^2) := by
  have e : ∀ a b : ℝ, m.avg (fun i => (f i-a)*(f i-b)) =
      m.avg (fun i => f i ^ 2) - (a+b)*m.avg f + a*b := by
    intro a b
    rw [show (fun i => (f i-a)*(f i-b)) =
      fun i => f i ^ 2 - (a+b)*f i + a*b from funext fun i => by ring]
    rw [add, sub, scale, const]
  rw [show (fun i => (c-f i)^2) = fun i => (f i-c)*(f i-c) from
    funext fun i => by ring, e]
  rw [show (fun i => (f i-m.avg f)^2) = fun i => (f i-m.avg f)*(f i-m.avg f)
    from funext fun i => pow_two _, e]
  ring

/-- The diameter debit applies to the entire row, including endpoints. -/
theorem variance (f : A → ℝ) (l r : ℝ) (h : ∀ i, l ≤ f i ∧ f i ≤ r) :
    m.avg (fun i => (f i-m.avg f)^2) ≤ (r-l)^2/4 := by
  have e : m.avg (fun i => ((l+r)/2-f i)^2) ≤ (r-l)^2/4 := by
    rw [← m.const ((r-l)^2/4)]
    apply m.mono
    intro i
    nlinarith only [mul_nonneg (sub_nonneg.mpr (h i).1) (sub_nonneg.mpr (h i).2)]
  rw [m.squared f] at e
  linarith only [e, sq_nonneg ((l+r)/2-m.avg f)]

/-- Independence gives the sum of the two endpoint variances. -/
theorem gap_variance (n : Mix A) (f g : A → ℝ) :
    m.pair n (fun i j => ((g j-f i)-(n.avg g-m.avg f))^2) =
      m.avg (fun i => (f i-m.avg f)^2) + n.avg (fun j => (g j-n.avg g)^2) := by
  have e (i : A) : n.avg (fun j => ((g j-f i)-(n.avg g-m.avg f))^2) =
      (f i-m.avg f)^2 + n.avg (fun j => (g j-n.avg g)^2) := by
    rw [show (fun j => ((g j-f i)-(n.avg g-m.avg f))^2) =
        fun j => ((f i+n.avg g-m.avg f)-g j)^2 from funext fun j => by ring]
    rw [n.squared g]
    ring
  unfold pair
  simp_rw [e]
  rw [add, const]

/-- With a quadratic tangent upper at the physical separation, the two
independent endpoint roundings cost at most K Δ² / 4 per edge. -/
theorem gap_price (n : Mix A) (f g : A → ℝ) (l r Δ K b q : ℝ)
    (hf : ∀ i, l ≤ f i ∧ f i ≤ l+Δ)
    (hg : ∀ j, r ≤ g j ∧ g j ≤ r+Δ)
    (hk : 0 ≤ K) (price : A → A → ℝ)
    (tangent : ∀ i j, price i j ≤ q + b*((g j-f i)-(n.avg g-m.avg f)) +
      K/2*((g j-f i)-(n.avg g-m.avg f))^2) :
    m.pair n (fun i j => price i j - K*Δ^2/4) ≤ q := by
  have a := m.mono fun i => n.mono (tangent i)
  have v := m.gap_variance n f g
  have vf := m.variance f l (l+Δ) hf
  have vg := n.variance g r (r+Δ) hg
  rw [add_sub_cancel_left] at vf vg
  unfold pair at v ⊢
  simp only [sub, const]
  simp only [add, scale, sub, const] at a
  linarith only [a, congrArg (fun z => K*z) v, mul_le_mul_of_nonneg_left vf hk,
    mul_le_mul_of_nonneg_left vg hk]

end Mix

/-- T is the adjusted source sum through this cell. The incoming and
outgoing risks are the two signs of the error of its true center. -/
structure Node (A : Type) [Fintype A] where
  mix : Mix A
  T : ℝ
  incoming : ℝ
  outgoing : ℝ
  height : A → ℝ
  price : ℕ → ℝ
  W : ℕ → A → ℝ
  in_nonneg : 0 ≤ incoming
  out_nonneg : 0 ≤ outgoing
  price_nonneg : ∀ k, 0 ≤ price k
  height_exact : mix.avg height = incoming + outgoing

namespace Node

variable (i j : Node A)

/-- The directed comparison carried to the next gap. -/
def Valid : Prop := ∀ k, i.mix.avg (i.W k) ≤ i.T - i.price k * i.outgoing

/-- Start at a left ray or after a closed prefix. -/
theorem start (c : A → ℝ) (bound : i.mix.avg c ≤ i.T)
    (check : ∀ k x, i.W k x ≤ c x - i.price k * i.height x) : i.Valid := by
  intro k
  have e := i.mix.mono (check k)
  rw [Mix.sub, Mix.scale, i.height_exact] at e
  linarith only [e, bound, mul_nonneg (i.price_nonneg k) i.in_nonneg]

/-- Price interpolation uses one pair of prices on the entire box. -/
structure Edge where
  gap : A → A → ℝ
  binary : ℕ → ℕ → A → A → ℝ
  charge : ∀ p q, i.mix.pair j.mix (binary p q) ≤
    i.price p * i.outgoing + j.price q * j.incoming

/-- The order of the quantifiers is the one required in the numerical
transition. In particular p cannot be selected after observing a corner. -/
theorem extend (e : i.Edge j) (hi : i.Valid)
    (cost : i.mix.pair j.mix e.gap ≤ j.T-i.T)
    (check : ∀ q, ∃ p, ∀ x y, j.W q y ≤
      i.W p x + e.gap x y + e.binary p q x y - j.price q * j.height y) :
    j.Valid := by
  intro q
  obtain ⟨p,hp⟩ := check q
  have h := i.mix.mono fun x => j.mix.mono (hp x)
  have c := e.charge p q
  unfold Mix.pair at cost c
  simp only [Mix.sub, Mix.add, Mix.const, Mix.scale, j.height_exact] at h
  linarith only [hi p, cost, c, h]

/-- A terminal price never overcharges an unpaired sign of the error. -/
theorem close (hi : i.Valid) (c : A → ℝ) (cost : ℝ)
    (h : i.mix.avg c ≤ cost) (z : ℝ) (check : ∃ p, ∀ x, z ≤ i.W p x + c x) :
    z ≤ i.T + cost := by
  obtain ⟨p,hp⟩ := check
  have a := i.mix.mono hp
  rw [Mix.const, Mix.add] at a
  linarith only [a, hi p, h, mul_nonneg (i.price_nonneg p) i.out_nonneg]

/-- The right node is constructed in reflected coordinates, so the two
outgoing budgets face one another across the tested physical gap. -/
theorem join (hi : i.Valid) (hj : j.Valid) (gap : A → A → ℝ) (cost z : ℝ)
    (h : i.mix.pair j.mix gap ≤ cost)
    (binary : ℕ → ℕ → A → A → ℝ)
    (charge : ∀ p q, i.mix.pair j.mix (binary p q) ≤
      i.price p * i.outgoing + j.price q * j.outgoing)
    (check : ∃ p q, ∀ x y, z ≤ i.W p x + j.W q y + gap x y + binary p q x y) :
    z ≤ i.T + cost + j.T := by
  obtain ⟨p,q,hpq⟩ := check
  have a := i.mix.mono fun x => j.mix.mono (hpq x)
  have b := charge p q
  unfold Mix.pair at h b
  simp only [Mix.add, Mix.const] at a
  linarith only [a, hi p, hj q, h, b]

/-- Recursive certificate for a prefix of any finite length. A reset
is justified by a separately closed prefix and the incoming ray. -/
inductive Prefix : Node A → Prop
  | ray (v : Node A) (c : A → ℝ) (bound : v.mix.avg c ≤ v.T)
      (check : ∀ k x, v.W k x ≤ c x - v.price k * v.height x) : Prefix v
  | next (v w : Node A) (e : v.Edge w) (prev : Prefix v)
      (cost : v.mix.pair w.mix e.gap ≤ w.T-v.T)
      (check : ∀ q, ∃ p, ∀ x y, w.W q y ≤
        v.W p x + e.gap x y + e.binary p q x y - w.price q * w.height y) :
      Prefix w

theorem valid_of_prefix {v : Node A} (cert : Prefix v) : v.Valid := by
  induction cert with
  | ray v c bound check => exact v.start c bound check
  | next v w e _ cost check ih => exact v.extend w e ih cost check

end Node

end Witsenhausen.Center
