import AnchorStripShort

/-! Finite sixth-cut grid. Each fine cell uses one supporting line for
the scalar two-point cost and the same 155 short bins as its parent. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Cal

abbrev Index := Block × Fin 1024

def mesh : ℝ := 1/16384
def left (i : Index) := base i.1 + i.2.val * mesh
def right (i : Index) := left i + mesh

variable {i : Index} {H v d : ℝ}

theorem mesh_pos : 0 < mesh := by norm_num [mesh]

theorem range (i : Index) : base i.1 ≤ left i ∧ right i ≤ base i.1+1/16 ∧
        base i.1+1/16 ≤ 42.3125 := by
    have h : (i.2.val:ℝ) ≤ 1023 := by exact_mod_cast Nat.le_of_lt_succ i.2.isLt
    have k : (i.1.val:ℝ) ≤ 50 := by exact_mod_cast Nat.le_of_lt_succ i.1.isLt
    unfold right left mesh base
    exact ⟨le_add_of_nonneg_right (by positivity),by linarith only [h],by linarith only [k]⟩

theorem left_range (i : Index) : left i ∈ Icc (39.125:ℝ) 42.3125 :=
    ⟨(base_range i.1).1.trans (range i).1,
        (le_add_of_nonneg_right mesh_pos.le).trans ((range i).2.1.trans (range i).2.2)⟩

theorem cover (h : H ∈ Ioo (39.125:ℝ) 42.3125) :
        ∃ i, H ∈ Ico (left i) (right i) := by
    let t := (H-39.125)*16
    have p : 0 ≤ t := by unfold t; linarith only [h.1]
    have q : ⌊t⌋₊ < 51 := (Nat.floor_lt p).mpr (by unfold t; norm_num; linarith only [h.2])
    let b : Block := ⟨⌊t⌋₊,q⟩
    have u : base b ≤ H := by
        simp only [base,b]
        linarith only [Nat.floor_le p,show t = (H-39.125)*16 from rfl]
    have a : H < base b+1/16 := by
        simp only [base,b]
        linarith only [Nat.lt_floor_add_one t,show t = (H-39.125)*16 from rfl]
    let w := (H-base b)*16384
    have k : 0 ≤ w := by unfold w; linarith only [u]
    have j : ⌊w⌋₊ < 1024 := (Nat.floor_lt k).mpr (by unfold w; norm_num; linarith only [a])
    refine ⟨(b,⟨⌊w⌋₊,j⟩),?_,?_⟩ <;> simp only [left,right,mesh] <;>
        linarith only [Nat.floor_le k,Nat.lt_floor_add_one w,show w = (H-base b)*16384 from rfl]

def travel (i : Index) := mean (left i) + mesh - reference
def variation (i : Index) := variance (left i) * Real.exp (-5.2*mesh/25)

structure Support (i : Index) (v p k : ℝ) : Prop where
    value : v ∈ Ioo (0:ℝ) 1
    slope : 0 < p
    reach : travel i ≤ 10
    tangent : ∀ d ∈ Icc (7.55:ℝ) 10, k-p*d ≤ Binary.Q (ideal (left i)) d
    small : ∀ j, v ≤ fraction (left i)*shortBin i.1 j
    middle : v ≤ fraction (left i)*(k-p*travel i-25*p^2/4+0.03845*variation i)
    far : v ≤ fraction (left i)*((10-travel i)^2/25)

theorem limits (h : H ∈ Ico (left i) (right i)) :
        mean H-reference ≤ travel i ∧ variation i ≤ variance H := by
    let t := H-left i
    have p : 0 ≤ t := sub_nonneg.mpr h.1
    have a : t ≤ mesh := sub_le_iff_le_add'.mpr h.2.le
    have m := mean_shift p (left i)
    have v := variance_shift p (left i)
    rw [show left i+t = H by unfold t; ring] at m v
    refine ⟨sub_le_sub_right (m.trans (add_le_add_left a _)) _,?_⟩
    exact (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by linarith only [a]))
        (variance_nn (left i))).trans v

namespace Support

variable {p k : ℝ} (u : Support i v p k) (h : H ∈ Ico (left i) (right i))
include u h

theorem below {R : ℝ} (e : v ≤ fraction (left i)*R) :
        v ≤ fraction H*R := by
    have a := pos_of_mul_pos_right (u.value.1.trans_le e) (fraction_bounds _).1.le
    exact e.trans (mul_le_mul_of_nonneg_right (fraction_mono h.1) a.le)

theorem short (z : Ratios) (a : d ∈ Icc (6:ℝ) 7.55) :
        v ≤ nominal H d (Binary.short 0.412 (ideal (left i)) d) := by
    obtain ⟨j,b⟩ := bin_cover a
    have e := small_bin z (range i).1 h.1 (h.2.le.trans (range i).2.1) b
    exact (u.below h (u.small j)).trans (mul_le_mul_of_nonneg_left e (fraction_bounds H).1.le)

theorem intermediate (a : d ∈ Icc (7.55:ℝ) 10) :
        v ≤ nominal H d (Binary.Q (ideal (left i)) d + 0.03845*variance H) := by
    obtain ⟨x,y⟩ := limits h
    refine (u.below h u.middle).trans (mul_le_mul_of_nonneg_left ?_ (fraction_bounds H).1.le)
    linarith only [u.tangent d a,mul_le_mul_of_nonneg_left x u.slope.le,y,
        sq_nonneg (d+reference-mean H-25*p/2)]

theorem distant (a : 10 ≤ d) : v ≤ nominal H d 0 := by
    refine (u.below h u.far).trans (mul_le_mul_of_nonneg_left ?_ (fraction_bounds H).1.le)
    rw [add_zero]
    exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (sub_nonneg.mpr u.reach)
        (by linarith only [a,(limits h).1]) 2) (by norm_num)

end Support
end StripPrice

end

end Witsenhausen.Anchor
