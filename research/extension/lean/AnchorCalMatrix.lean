import AnchorCalOuterMotion

/-! Finite simultaneous phase comparison. The signed Gram entries are
summed before taking absolute values. The shape forms already act on
absolute coordinates. A positive test vector proves strict positivity of the
remaining quadratic form by diagonal scaling. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

variable {d : ℕ}

abbrev Vec (d : ℕ) := Fin d → ℝ

def dot (a x : Vec d) := ∑ i, a i * x i
def magnitude (x : Vec d) : Vec d := fun i => |x i|
def energy (Q x : Vec d) := ∑ i, Q i*x i^2

structure Row (d : ℕ) where
    vector : Vec d
    weight : ℝ
    outside : ℝ
    inner : ℝ
    outer : ℝ

def Row.Valid (r : Row d) :=
    0 ≤ r.weight ∧ 1 ≤ r.inner ∧ 1 ≤ r.outer ∧
    (r.outside = 0 ∨ 1 ≤ (r.inner-1)*(r.outer-1))

def Row.budget (r : Row d) (x : Vec d) :=
    r.weight*(dot r.vector x + r.outside)^2

def Row.debit (r : Row d) (x : Vec d) :=
    r.weight*r.inner * (dot r.vector x)^2

def Row.extra (r : Row d) := r.weight*r.outer*r.outside^2

theorem Row.split {r : Row d} (h : r.Valid) (x : Vec d) :
        r.budget x ≤ r.debit x + r.extra := by
    obtain ⟨p,a,b,g⟩ := h
    unfold budget debit extra
    rw [mul_assoc r.weight,mul_assoc r.weight,← mul_add]
    apply mul_le_mul_of_nonneg_left _ p
    rcases g with g|g
    · rw [g]
      linarith only [mul_le_mul_of_nonneg_right a (sq_nonneg (dot r.vector x))]
    have j : 0 < r.inner-1 := lt_of_le_of_ne (sub_nonneg.mpr a) (by
        intro e
        rw [← e,zero_mul] at g
        norm_num at g)
    apply le_of_mul_le_mul_left _ j
    linarith only [sq_nonneg ((r.inner-1)*dot r.vector x-r.outside),
        mul_le_mul_of_nonneg_right g (sq_nonneg r.outside)]

variable {ι κ : Type} [Fintype ι] [Fintype κ]
variable (A : ι → Row d) (B : κ → Row d)

def gram (i j : Fin d) := ∑ k, (A k).weight*(A k).inner*(A k).vector i*(A k).vector j

theorem gram_sym (i j : Fin d) : gram A i j = gram A j i := by
    apply Finset.sum_congr rfl
    intro k _
    ring

theorem gram_eval (x : Vec d) :
        ∑ k, (A k).debit x = ∑ i, ∑ j, gram A i j * x i * x j := by
    have e (k : ι) : (A k).debit x =
            ∑ i, ∑ j, (A k).weight*(A k).inner*(A k).vector i*(A k).vector j*x i*x j := by
        unfold Row.debit dot
        rw [pow_two,Finset.sum_mul_sum,Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro i _
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j _
        ring
    simp only [e,gram,Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.sum_comm]

def entry (i j : Fin d) := |gram A i j| + |gram B i j|

theorem entry_sym (i j : Fin d) : entry A B i j = entry A B j i := by
    rw [entry,entry,gram_sym A,gram_sym B]

def Scaled (Q v : Vec d) : Prop :=
    ∀ i, 0 < v i ∧ ∑ j, entry A B i j * v j < 0.83*Q i*v i

theorem weighted_compare (x : Vec d) :
        (∑ i, (A i).debit x) + (∑ i, (B i).debit (magnitude x)) ≤
            ∑ i, ∑ j, entry A B i j * |x i| * |x j| := by
    rw [gram_eval,gram_eval,← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i _
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro j _
    rw [entry,add_mul,add_mul]
    apply add_le_add
    · simpa only [abs_mul] using le_abs_self (gram A i j*x i*x j)
    exact mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right (le_abs_self _) (abs_nonneg _)) (abs_nonneg _)

def scaledTerm (x v : Vec d) (i j : Fin d) :=
    entry A B i j*v j*(x i^2/v i)

variable {A B} {Q v : Vec d}

theorem Scaled.pair (h : Scaled A B Q v) (x : Vec d) (i j : Fin d) :
        2*(entry A B i j*|x i| * |x j|) ≤ scaledTerm A B x v i j + scaledTerm A B x v j i := by
    have p := (h i).1
    have q := (h j).1
    have j' : 0 ≤ entry A B i j := add_nonneg (abs_nonneg _) (abs_nonneg _)
    rw [scaledTerm,scaledTerm,entry_sym A B j]
    field_simp
    have w := mul_nonneg j' (sq_nonneg (v j*|x i| - v i*|x j|))
    rw [sub_sq,mul_pow,mul_pow,sq_abs,sq_abs] at w
    linarith only [w]

theorem Scaled.comparison (h : Scaled A B Q v) (x : Vec d) :
        (∑ i, ∑ j, entry A B i j * |x i| * |x j|) ≤
            ∑ i, (∑ j, entry A B i j*v j)*(x i^2/v i) := by
    have w := Finset.sum_le_sum (s := Finset.univ) fun i _ =>
        Finset.sum_le_sum (s := Finset.univ) fun j _ => h.pair x i j
    simp only [← Finset.mul_sum,Finset.sum_add_distrib] at w
    conv_rhs at w => rhs; rw [Finset.sum_comm]
    simp only [Finset.sum_mul]
    unfold scaledTerm at w
    linarith only [w]

theorem Scaled.positive (h : Scaled A B Q v) (x : Vec d) (k : x ≠ 0) :
        (∑ i, (A i).debit x) + (∑ i, (B i).debit (magnitude x)) < 0.83*energy Q x := by
    refine lt_of_le_of_lt ((weighted_compare A B x).trans (h.comparison x)) ?_
    rw [energy,Finset.mul_sum]
    have e (i : Fin d) : 0.83*(Q i*x i^2) = 0.83*Q i*v i*(x i^2/v i) := by
        have := (h i).1
        field_simp
    simp_rw [e]
    apply Finset.sum_lt_sum (fun i _ => mul_le_mul_of_nonneg_right (h i).2.le
        (div_nonneg (sq_nonneg _) (h i).1.le))
    obtain ⟨i,j⟩ := Function.ne_iff.mp k
    exact ⟨i,Finset.mem_univ _,mul_lt_mul_of_pos_right (h i).2
        (div_pos (sq_pos_of_ne_zero j) (h i).1)⟩

theorem Scaled.bound (h : Scaled A B Q v) (x : Vec d) :
        (∑ i, (A i).debit x) + (∑ i, (B i).debit (magnitude x)) ≤ 0.83*energy Q x := by
    by_cases e : x = 0
    · simp [e,energy,Row.debit,magnitude,dot]
    exact (h.positive x e).le

theorem Scaled.spend (h : Scaled A B Q v) (a : ∀ i, (A i).Valid) (b : ∀ i, (B i).Valid)
        (x : Vec d) :
        (∑ i, (A i).budget x) + (∑ i, (B i).budget (magnitude x)) ≤
            0.83*energy Q x + (∑ i, (A i).extra) + (∑ i, (B i).extra) := by
    have j := Finset.sum_le_sum (s := Finset.univ) fun i _ => Row.split (a i) x
    have k := Finset.sum_le_sum (s := Finset.univ) fun i _ => Row.split (b i) (magnitude x)
    rw [Finset.sum_add_distrib] at j k
    linarith only [j,k,h.bound x]

end Cal

end

end Witsenhausen.Anchor
