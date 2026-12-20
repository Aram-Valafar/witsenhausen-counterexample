import AnchorDraw

/-! The two bracketing ticks and their probability weights are defined in
Lean. At any grid point the two ticks coincide, even at a rule change. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape
namespace Draw

def low (n : ℤ) (a : ℝ) : ℤ := ⌊a*8192/n⌋ * n
def high (n : ℤ) (a : ℝ) : ℤ := ⌈a*8192/n⌉ * n

def mixOf (u : ℝ) : Center.Mix Bool where
    w i := if i then clip u else 1-clip u
    positive i := by
        cases i
        · exact sub_nonneg.mpr (clipped u).2
        exact (clipped u).1
    mass := by simp

def grid (n : ℤ) (a : ℝ) : Draw where
    tick i := if i then high n a else low n a
    mix := mixOf ((F a - F (coord (low n a)))/(F (coord (high n a))-F (coord (low n a))))

variable {n s : ℤ} {a b : ℝ}

theorem low_bound (p : 0 < n) (a : ℝ) :
        (low n a : ℝ) ≤ a*8192 ∧ a*8192 < (low n a : ℝ) + n := by
    have h : (0:ℝ) < n := by exact_mod_cast p
    rw [low,Int.cast_mul]
    refine ⟨(le_div_iff₀ h).mp (Int.floor_le _),?_⟩
    simpa only [add_mul,one_mul] using (div_lt_iff₀ h).mp (Int.lt_floor_add_one (a*8192/n))

theorem high_bound (p : 0 < n) (a : ℝ) :
        a*8192 ≤ (high n a : ℝ) ∧ (high n a : ℝ) < a*8192 + n := by
    have h : (0:ℝ) < n := by exact_mod_cast p
    rw [high,Int.cast_mul]
    refine ⟨(div_le_iff₀ h).mp (Int.le_ceil _),?_⟩
    have z := mul_lt_mul_of_pos_right (Int.ceil_lt_add_one (a*8192/n)) h
    simpa only [add_mul,one_mul,div_mul_cancel₀ _ h.ne'] using z

theorem near (p : 0 < n) (a : ℝ) (i : Bool) : NearTick a ((grid n a).tick i) n := by
    rw [NearTick,abs_le]
    have h : (0:ℝ) < n := by exact_mod_cast p
    cases i
    · obtain ⟨u,v⟩ := low_bound p a
      change -↑n ≤ a*8192 - ↑(low n a) ∧ a*8192 - ↑(low n a) ≤ ↑n
      constructor <;> linarith
    obtain ⟨u,v⟩ := high_bound p a
    change -↑n ≤ a*8192 - ↑(high n a) ∧ a*8192 - ↑(high n a) ≤ ↑n
    constructor <;> linarith

theorem fixed (p : 0 < n) (z : ℤ) (h : a*8192 = (z:ℝ)*n) (i : Bool) :
        (grid n a).tick i = z*n := by
    have t : (0:ℝ) < n := by exact_mod_cast p
    simp [grid,low,high,h,mul_div_cancel_right₀ _ t.ne']

theorem mean_mix {l r u : ℝ} (h : l ≤ u) (k : u ≤ r) :
        clip ((u-l)/(r-l))*r + (1-clip ((u-l)/(r-l)))*l = u := by
    rcases (h.trans k).eq_or_lt with e|e
    · subst r
      have t := le_antisymm h k
      rw [t]
      ring
    have p := sub_pos.mpr e
    have q : (u-l)/(r-l) ∈ Icc (0:ℝ) 1 :=
        ⟨div_nonneg (sub_nonneg.mpr h) p.le,(div_le_one p).mpr (sub_le_sub_right k l)⟩
    rw [clip_id q]
    linarith only [div_mul_cancel₀ (u-l) p.ne']

theorem centered (p : 0 < n) (a : ℝ) : (grid n a).Centers a := by
    have x : coord (low n a) ≤ a := (div_le_iff₀ (by norm_num : (0:ℝ) < 8192)).mpr
        (low_bound p a).1
    have y : a ≤ coord (high n a) := (le_div_iff₀ (by norm_num : (0:ℝ) < 8192)).mpr
        (high_bound p a).1
    simp only [Centers,avg,Center.Mix.avg,Fintype.sum_bool,grid,mixOf,if_true,
        Bool.false_eq_true,if_false]
    exact mean_mix (F_strict.monotone x) (F_strict.monotone y)

theorem ordered (p : 0 < n) (q : 0 < s) (h : (n:ℝ)+s < (b-a)*8192) :
        (grid n a).Ordered (grid s b) := by
    intro i j
    obtain ⟨u,_⟩ := abs_le.mp (near p a i)
    obtain ⟨_,v⟩ := abs_le.mp (near q b j)
    unfold pos coord
    linarith only [u,v,h]

end Draw
end Shape

end

end Witsenhausen.Anchor
