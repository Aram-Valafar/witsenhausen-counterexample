import Anchor
import CenterChain

/-! The analytic interfaces through the two invocations of the fourth exterior
calculation. All side coordinates increase away from the origin. In the split
case one of the two first coordinates can be negative. -/

open MeasureTheory ProbabilityTheory Filter Function Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

def trialCap : ℝ := 0.166922310095540647682633

def Feasible : Prop := ∃ p : Policy, cost p < ENNReal.ofReal trialCap

theorem Feasible.bound (h : Feasible) {p : Policy} (hp : Minimizes p) :
        cost p < ENNReal.ofReal trialCap := by
    obtain ⟨q, hq⟩ := h
    exact (hp q).trans_lt hq

theorem Feasible.real_bound (h : Feasible) {p : Policy} (hp : Minimizes p) :
        (cost p).toReal < trialCap := by
    have u := h.bound hp
    exact (ENNReal.lt_ofReal_iff_toReal_lt (ne_top_of_lt u)).mp u

def phi (z : ℝ) := gaussianPDFReal 0 1 z

def posterior (s : ℝ → ℝ) (y : ℝ) :=
    (∫ x, s x * phi (y - s x) ∂source) / ∫ x, phi (y - s x) ∂source

def risk (g : ℝ → ℝ) (a : ℝ) := ∫ z, (g (a + z) - a)^2 ∂noise

def conditional (g : ℝ → ℝ) (x a : ℝ) := (a - x)^2 / 25 + risk g a

def Best (g : ℝ → ℝ) (x a : ℝ) : Prop :=
    ∀ u, conditional g x a ≤ conditional g x u

def LinearGrowth (f : ℝ → ℝ) : Prop := ∃ c : ℝ, ∀ x, |f x| ≤ c * (1 + |x|)

def Jump (s : ℝ → ℝ) (x : ℝ) : Prop := leftLim s x < rightLim s x

theorem jump_iff {s : ℝ → ℝ} (hs : Monotone s) (x : ℝ) :
        Jump s x ↔ ¬ ContinuousAt s x := by
    rw [hs.continuousAt_iff_leftLim_eq_rightLim]
    exact ⟨ne_of_lt, (hs.leftLim_le_rightLim le_rfl).lt_of_ne⟩

def TwoJumps (s : ℝ → ℝ) : Prop :=
    ∃ t : ℝ → ℝ, Monotone t ∧ s =ᵐ[source] t ∧
        ∃ a ∈ Ico (-5 : ℝ) 0, ∃ b ∈ Ioc (0 : ℝ) 5,
            ∀ x ∈ Icc (-5 : ℝ) 5, Jump t x ↔ x = a ∨ x = b

def turn (l : Bool) (f : ℝ → ℝ) := if l then reflect f else f

def enc (p : Policy) (l : Bool) := turn l p.signal

def dec (p : Policy) (l : Bool) := turn l p.receiver

def before (p : Policy) (l : Bool) := leftLim (enc p l)
def after (p : Policy) (l : Bool) := rightLim (enc p l)

def gap (p : Policy) (l : Bool) (x : ℝ) := after p l x - before p l x

/-- The choices of a trace at the switching inputs do not enter this condition. -/
structure Stationary (p : Policy) : Prop where
    ordered : Monotone p.signal
    right : ∀ x, p.signal x = rightLim p.signal x
    square : Integrable (fun x => p.signal x ^ 2) source
    bayes : p.receiver = posterior p.signal
    continuous : Continuous p.receiver
    growth : LinearGrowth p.receiver
    finite : ∀ a, Integrable (fun z => (p.receiver (a + z) - a)^2) noise
    euler : ∀ x a, a = leftLim p.signal x ∨ a = rightLim p.signal x →
        HasDerivAt (risk p.receiver) (0.08 * (x - a)) a
    tie : ∀ x, conditional p.receiver x (leftLim p.signal x) =
        conditional p.receiver x (rightLim p.signal x)

structure Regular (p : Policy) : Prop extends Stationary p where
    minimum : Minimizes p
    best : ∀ x a, a = leftLim p.signal x ∨ a = rightLim p.signal x →
        Best p.receiver x a

/-- A band includes both limiting endpoint values, excluding the jumps there. -/
structure Band (p : Policy) (l : Bool) (a b slope width : ℝ) : Prop where
    ordered : a < b
    smooth : ∀ x ∈ Ioo a b, ∃ d ∈ Ioo (0 : ℝ) slope, HasDerivAt (enc p l) d x
    width_lt : before p l b - after p l a < width

structure Incident (p : Policy) (l : Bool) (t c : ℝ) : Prop where
    position : c - t ∈ Ioo (2.7 : ℝ) 3.85
    fixed : enc p l c = c
    risk_le : risk (dec p l) c ≤ 0.14
    contact : |after p l t - c| ≤ 0.12 * (c - t)
    jump_gap : gap p l t ∈ Ioo (5.125 : ℝ) 7.625
    tie_lt : conditional (dec p l) t (after p l t) < 0.59

structure First where
    t : Bool → ℝ
    c : Bool → ℝ

def Window (p : Policy) (d : First) : Prop :=
    ∀ x ∈ Icc (-5 : ℝ) 5, Jump p.signal x ↔ x = -d.t true ∨ x = d.t false

structure Split (d : First) : Prop where
    same : d.t true = -d.t false
    single : |d.t false| < 2.5

structure Middle (p : Policy) (d : First) : Prop where
    sides : ∀ l, d.t l ∈ Ioc (0 : ℝ) 5
    span : d.t false + d.t true ∈ Ioo (5.4 : ℝ) 7.5
    band : Band p false (-d.t true) (d.t false) 0.03915 0.294

structure Central (p : Policy) (d : First) : Prop where
    window : Window p d
    incident : ∀ l, Incident p l (d.t l) (d.c l)
    cases : Split d ∨ Middle p d

theorem Central.two {p q : Policy} {d : First} (h : Central p d) (m : Middle p d)
        (mono : Monotone p.signal) (eq : Agrees q p) : TwoJumps q.signal := by
    obtain ⟨a, b⟩ := m.sides true
    exact ⟨p.signal, mono, eq.1, -d.t true, ⟨by linarith, by linarith⟩, d.t false,
        m.sides false, h.window⟩

theorem Central.outer {p : Policy} {d : First} (h : Central p d) (l : Bool) :
        d.t l ∈ Icc (-2.5 : ℝ) 5 := by
    rcases h.cases with s | m
    · obtain ⟨a, b⟩ := abs_lt.mp s.single
      cases l <;> constructor <;> linarith [s.same]
    · obtain ⟨a, b⟩ := m.sides l
      exact ⟨by linarith, b⟩

abbrev Corner := Fin 4
abbrev CenterNode := Center.Node Corner

def baseline : ℝ := 2682622672731 / 2^43

/-- Unrounded physical debits on the right. Prices cannot depend on the
interpolation corner. Separate closures are allowed at a long gap. -/
inductive CenterBound : ℝ → ℝ → Prop
    | empty : CenterBound 0 0
    | ray (i : CenterNode) (prev : Center.Node.Prefix i)
        (c : Corner → ℝ) (debit z : ℝ) (h : i.mix.avg c ≤ debit)
        (check : ∃ k, ∀ x, z ≤ i.W k x + c x) :
        CenterBound z (i.T + debit)
    | far {x y a b : ℝ} (left : CenterBound x a) (right : CenterBound y b) :
        CenterBound (x + y) (a + b)
    | pair (i j : CenterNode) (left : Center.Node.Prefix i) (right : Center.Node.Prefix j)
        (movement : Corner → Corner → ℝ) (debit z : ℝ)
        (h : i.mix.pair j.mix movement ≤ debit)
        (binary : ℕ → ℕ → Corner → Corner → ℝ)
        (charge : ∀ k m, i.mix.pair j.mix (binary k m) ≤
            i.price k * i.outgoing + j.price m * j.outgoing)
        (check : ∃ k m, ∀ x y, z ≤ i.W k x + j.W m y + movement x y + binary k m x y) :
        CenterBound z (i.T + debit + j.T)

theorem CenterBound.sound {z a : ℝ} (h : CenterBound z a) : z ≤ a := by
    induction h with
    | empty => exact le_rfl
    | ray i prev c d w hc check =>
        exact i.close (Center.Node.valid_of_prefix prev) c d hc w check
    | far _ _ ih₁ ih₂ => exact add_le_add ih₁ ih₂
    | pair i j left right f d w hf b charge check =>
        exact i.join j (Center.Node.valid_of_prefix left) (Center.Node.valid_of_prefix right)
            f d w hf b charge check

def Rejected (p : Policy) : Prop :=
    ∃ z a, CenterBound z a ∧ 0.166923 ≤ baseline + z ∧ baseline + a ≤ (cost p).toReal

structure StageA : Prop where
    attained : ∃ p, Minimizes p
    trial : Feasible
    representative : ∀ q, Minimizes q → cost q < ENNReal.ofReal 0.166923 →
        ∃ p, Regular p ∧ Agrees q p
    centers : ∀ p, Regular p → (cost p).toReal < 0.166923 →
        Rejected p ∨ ∃ d, Central p d

theorem StageA.start (a : StageA) {q : Policy} (hq : Minimizes q) :
        ∃ p, Regular p ∧ Agrees q p ∧ ∃ d, Central p d := by
    have cap : trialCap < 0.166923 := by norm_num [trialCap]
    obtain ⟨p, hp, hqp⟩ := a.representative q hq
        ((a.trial.bound hq).trans ((ENNReal.ofReal_lt_ofReal_iff (by norm_num)).mpr cap))
    have u := (a.trial.real_bound hp.minimum).trans cap
    refine ⟨p, hp, hqp, ?_⟩
    rcases a.centers p hp u with ⟨z, t, h, hz, ht⟩ | ok
    · exact False.elim (u.not_ge (hz.trans ((add_le_add_left h.sound baseline).trans ht)))
    · exact ok

structure Cuts extends First where
    v : Bool → ℝ
    u : Bool → ℝ
    w : Bool → ℝ

structure Exterior (p : Policy) (d : Cuts) (l : Bool) : Prop where
    first : d.v l - d.c l ∈ Ioo (2.35 : ℝ) 3.875
    v_cut : d.v l ∈ Ioo (5 : ℝ) 12.995
    v_gap : 5.157 < gap p l (d.v l)
    v_band : Band p l (d.t l) (d.v l) 0.0401 0.322
    second : d.u l - d.v l ∈ Ioo (4.9375 : ℝ) 8.25
    u_cut : d.u l ∈ Ioo (9.9375 : ℝ) 21.245
    u_gap : 5.168 < gap p l (d.u l)
    u_band : Band p l (d.v l) (d.u l) 0.0402 0.332
    third : d.w l - d.u l ∈ Ioo (5 : ℝ) 8.9375
    w_cut : d.w l ∈ Ioo (15.125 : ℝ) 30.1875
    w_gap : 5.138 < gap p l (d.w l)
    w_offset : after p l (d.w l) - d.w l ∈ Ioo (2.625 : ℝ) 4.625
    w_band : Band p l (d.u l) (d.w l) 0.0405 0.362

structure Early (p : Policy) (d : Cuts) (l : Bool) (y : ℝ) : Prop where
    span : y - d.w l ∈ Ioo (5.3125 : ℝ) 10.125
    y_gap : 4.669 < gap p l y
    band : Band p l (d.w l) y 0.04186 0.424

structure Initial (p : Policy) (d : Cuts) : Prop where
    center : Central p d.toFirst
    exterior : ∀ l, Exterior p d l
    fourth : ∀ l, d.w l ≤ 23 → ∃ y, Early p d l y

def LateInput (d : Cuts) : Prop :=
    ∀ l, d.w l ∈ Icc (22.3125 : ℝ) 27.5 ∧ d.u l ∈ Icc (14.875 : ℝ) 19.1875 ∧
        d.u l - d.v l ≤ 7.5

structure Extended extends Cuts where
    y : Bool → ℝ

def Extended.r (d : Extended) (l : Bool) := min (min (d.y l) (d.w l + 8.5)) 31.5

structure Late (p : Policy) (d : Extended) (l : Bool) : Prop where
    third : d.w l - d.u l < 8.625
    span : d.y l - d.w l ∈ Ioo (5.875 : ℝ) 9.9375
    y_gap : 5.344 < gap p l (d.y l)
    spacing : 5.75 < after p l (d.y l) - after p l (d.w l)
    risk_lt : risk (dec p l) (after p l (d.w l)) < 0.21
    offset : after p l (d.w l) - d.w l ∈ Ioo (2.875 : ℝ) 4.4375
    band : Band p l (d.w l) (d.y l) 0.04081 0.406

structure StageB : Prop where
    early : ∀ p d, Regular p → Central p d →
        ∃ e : Cuts, e.toFirst = d ∧ (∀ l, Exterior p e l) ∧
            ∀ l, e.w l ≤ 23 → ∃ y, Early p e l y
    late : ∀ p d, Regular p → Initial p d → Middle p d.toFirst → LateInput d →
        ∃ e : Extended, e.toCuts = d ∧ ∀ l, Late p e l

theorem StageB.start (b : StageB) {p : Policy} (hp : Regular p) {d : First}
        (hc : Central p d) : ∃ e, Initial p e := by
    obtain ⟨e, he, h₁, h₂⟩ := b.early p d hp hc
    subst d
    exact ⟨e, hc, h₁, h₂⟩

theorem Initial.first_span {p : Policy} {d : Cuts} (i : Initial p d) (l : Bool) :
        d.v l - d.t l ∈ Ioo (5.05 : ℝ) 7.725 := by
    obtain ⟨a,b⟩ := (i.center.incident l).position
    obtain ⟨c,e⟩ := (i.exterior l).first
    constructor <;> linarith

theorem early_width : (0.04186 : ℝ) * 8.5 < 0.356 := by norm_num

theorem late_width : (0.04081 : ℝ) * 8.5 < 0.347 := by norm_num

end

end Witsenhausen.Anchor
