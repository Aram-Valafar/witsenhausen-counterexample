import AnchorCore

/-! The infinite comparison uses the supremum of actual trace discrepancies.
The positive sampling coordinate is clipped to the shorter closed profile.
This gives a common index type for every pair of charts. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {p q : Policy} {a b : Chart}

theorem Root.cut_growth (h : Root p a) (l : Bool) (n : ℕ) :
        40 + (n : ℝ) ≤ a.cut l n ∧ a.cut l n ≤ 41 * 24^n := by
    induction n with
    | zero =>
        rw [a.start, pow_zero, Nat.cast_zero]
        obtain ⟨s,t⟩ := (h.core.sides l).sixth
        exact ⟨by linarith, by linarith⟩
    | succ n ih =>
        have k := h.geometry l n
        have j := h.geometry l (n+1)
        have prev : a.prev l (n+1) = a.cut l n := rfl
        have w := j.step.2
        have g := j.distance.2
        rw [prev] at w g
        rw [Nat.cast_succ, pow_succ]
        constructor
        · linarith [ih.1, k.length]
        · linarith [ih.2, show (0 : ℝ) ≤ 24^n by positivity]

theorem Root.action_growth (h : Root p a) (l : Bool) (n : ℕ) :
        |after p l (a.cut l n)| ≤ 48 * 24^n := by
    obtain ⟨k,u⟩ := h.cut_growth l n
    have w := h.geometry l n
    have g : 1 ≤ (24 : ℝ)^n := one_le_pow₀ (by norm_num)
    rw [abs_le]
    constructor <;> linarith [w.shift.1, w.shift.2, Nat.cast_nonneg (α := ℝ) n]

theorem Root.length (h : Root p a) (l : Bool) (n : ℕ) :
        7.24 ≤ a.len l n ∧ a.len l n ≤ 16 * 24^n := by
    refine ⟨(h.geometry l n).length, ?_⟩
    have w := (h.geometry l (n+1)).step.2
    have g := (h.geometry l (n+1)).distance.2
    rw [show a.prev l (n+1) = a.cut l n from rfl] at w g
    unfold Chart.len
    linarith [(h.cut_growth l n).2, show (0 : ℝ) ≤ 24^n by positivity]

theorem Root.band_of_gt (h : Root p a) (l : Bool) {z : ℝ} (hz : a.h l < z) :
        ∃ n, a.cut l n < z ∧ z ≤ a.cut l (n+1) := by
    classical
    have ex : ∃ n, z ≤ a.cut l n := by
        obtain ⟨n, hn⟩ := exists_nat_gt z
        exact ⟨n, by linarith [(h.cut_growth l n).1]⟩
    have u := Nat.find_spec ex
    cases e : Nat.find ex with
    | zero =>
        rw [e, a.start] at u
        exact False.elim (hz.not_ge u)
    | succ n =>
        rw [e] at u
        refine ⟨n, lt_of_not_ge ?_, u⟩
        intro k
        have w := Nat.find_min' ex k
        omega

namespace Distance

structure Point where
    l : Bool
    n : ℕ
    x : ℝ
    pos : 0 < x

instance : Nonempty Point := ⟨⟨false, 0, 1, one_pos⟩⟩

def clip (a b : Chart) (i : Point) := min i.x (min (a.len i.l i.n) (b.len i.l i.n))

theorem clip_pos (u : Root p a) (v : Root q b) (i : Point) : 0 < clip a b i := by
    exact lt_min i.pos (lt_min ((by norm_num : (0 : ℝ) < 7.24).trans_le
        (u.length i.l i.n).1) ((by norm_num : (0 : ℝ) < 7.24).trans_le (v.length i.l i.n).1))

def displacement (p : Policy) (a : Chart) (l : Bool) (n : ℕ) (x : ℝ) :=
    trace p l (a.cut l n) (a.cut l (n+1)) (a.cut l n + x) - after p l (a.cut l n)

theorem displacement_le (u : Root p a) (l : Bool) (n : ℕ) {x : ℝ}
        (hx : 0 < x) (hy : x ≤ a.len l n) : |displacement p a l n x| ≤ 0.05*x := by
    unfold Chart.len at hy
    have h := (u.geometry l n).lip (a.cut l n + x) ⟨by linarith, by linarith⟩
        (a.cut l n) ⟨le_rfl, by linarith⟩
    rw [show trace p l (a.cut l n) (a.cut l (n+1)) (a.cut l n) = after p l (a.cut l n)
        from if_pos rfl, add_sub_cancel_left, abs_of_pos hx] at h
    exact h.trans (by linarith)

def action (p : Policy) (a : Chart) (i : Point) := after p i.l (a.cut i.l i.n)

def jumpTerm (p : Policy) (a : Chart) (q : Policy) (b : Chart) (i : Point) :=
    |action p a i - action q b i| / 24^i.n

def cutTerm (a b : Chart) (i : Point) := (a.cut i.l i.n - b.cut i.l i.n) / 24^i.n

def shapeTerm (p : Policy) (a : Chart) (q : Policy) (b : Chart) (i : Point) :=
    let x := clip a b i
    |displacement p a i.l i.n x - displacement q b i.l i.n x| /
        (0.04 * min x 8) / 24^i.n

def term (p : Policy) (a : Chart) (q : Policy) (b : Chart) (i : Point) :=
    max (jumpTerm p a q b i) (max |cutTerm a b i| (shapeTerm p a q b i))

def dist (p : Policy) (a : Chart) (q : Policy) (b : Chart) :=
    sSup (range (term p a q b))

theorem term_le (u : Root p a) (v : Root q b) (i : Point) : term p a q b i ≤ 96 := by
    have pn : (0 : ℝ) < 24^i.n := by positivity
    refine max_le ?_ (max_le ?_ ?_)
    · rw [jumpTerm, div_le_iff₀ pn]
      refine (abs_sub _ _).trans ?_
      unfold action
      linarith [u.action_growth i.l i.n, v.action_growth i.l i.n]
    · rw [cutTerm, abs_div, abs_of_pos pn, div_le_iff₀ pn, abs_le]
      obtain ⟨l₁,r₁⟩ := u.cut_growth i.l i.n
      obtain ⟨l₂,r₂⟩ := v.cut_growth i.l i.n
      constructor <;> linarith [Nat.cast_nonneg (α := ℝ) i.n]
    · have hx := clip_pos u v i
      have hy := min_le_left (a.len i.l i.n) (b.len i.l i.n)
      have hz := min_le_right (a.len i.l i.n) (b.len i.l i.n)
      have le : clip a b i ≤ a.len i.l i.n := (min_le_right _ _).trans hy
      have re : clip a b i ≤ b.len i.l i.n := (min_le_right _ _).trans hz
      have m : 0 < (0.04 : ℝ)*min (clip a b i) 8 := by positivity
      unfold shapeTerm
      dsimp only
      rw [div_le_iff₀ pn, div_le_iff₀ m]
      refine (abs_sub _ _).trans ?_
      have t := displacement_le u i.l i.n hx le
      have w := displacement_le v i.l i.n hx re
      rcases le_total (clip a b i) 8 with h|h
      · rw [min_eq_left h]
        nlinarith [mul_le_mul_of_nonneg_right (one_le_pow₀
            (by norm_num : (1 : ℝ) ≤ 24) (n := i.n)) hx.le]
      · rw [min_eq_right h]
        linarith [(u.length i.l i.n).2]

theorem supremum (u : Root p a) (v : Root q b) :
        IsLUB (range (term p a q b)) (dist p a q b) := by
    refine isLUB_csSup (range_nonempty _) ⟨96, ?_⟩
    rintro _ ⟨i,rfl⟩
    exact term_le u v i

theorem le_dist (u : Root p a) (v : Root q b) (i : Point) :
        term p a q b i ≤ dist p a q b := (supremum u v).1 (mem_range_self i)

end Distance

end

end Witsenhausen.Anchor
