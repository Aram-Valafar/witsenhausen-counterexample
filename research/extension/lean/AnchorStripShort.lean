import AnchorStripMoments

/-! The 155 centesimal distance brackets used on the 51 coarse
sixteenth intervals. The last bracket includes the shared endpoint 7.55. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Binary

abbrev Block := Fin 51
abbrev Bin := Fin 155

def base (i : Block) : ℝ := 39.125+i.val/16
def start (j : Bin) : ℝ := 6+j.val/100

theorem base_range (i : Block) : base i ∈ Icc (39.125:ℝ) 42.3125 := by
    have a : (i.val:ℝ) < 51 := by exact_mod_cast i.isLt
    unfold base
    constructor <;> linarith [Nat.cast_nonneg (α := ℝ) i.val]

theorem bin_cover {d : ℝ} (u : d ∈ Icc (6:ℝ) 7.55) :
        ∃ j, d ∈ Icc (start j) (start j+0.01) := by
    rcases u.2.eq_or_lt with h|h
    · exact ⟨154,by rw [h]; norm_num [start]⟩
    let s := (d-6)*100
    have p : 0 ≤ s := by unfold s; linarith only [u.1]
    have k : ⌊s⌋₊ < 155 := (Nat.floor_lt p).mpr (by unfold s; norm_num; linarith)
    refine ⟨⟨⌊s⌋₊,k⟩,?_,?_⟩ <;> simp only [start] <;>
        linarith only [Nat.floor_le p,Nat.lt_floor_add_one s,show s = (d-6)*100 from rfl]

def shortBin (i : Block) (j : Bin) :=
    (start j-0.412)^2 *
        noise.real (Ioi (threshold 0.412 (ideal (base i)) (start j+0.01))) +
    max (start j+reference-full (base i+1/16)) 0 ^ 2 / 25

variable {L H d M N : ℝ} {i : Block} {j : Bin}

theorem threshold_mono (m : 30000 ≤ M) (n : M ≤ N)
        {D : ℝ} (p : 6 ≤ d) (e : d ≤ D) :
        threshold 0.412 N d ≤ threshold 0.412 M D := by
    have a : (0:ℝ) < M := by linarith
    have b := Real.log_le_log a n
    have c : 0.412^2/8 ≤ Real.log M := by
        rw [Real.le_log_iff_exp_le a]
        exact (Real.exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)).trans
            (le_trans (by norm_num) m)
    exact sub_le_sub (div_le_div_of_nonneg_right e (by norm_num))
        (div_le_div₀ (sub_nonneg.mpr (c.trans b)) (sub_le_sub_right b _) (by linarith) e)

theorem small_bin (z : Ratios) (a : base i ≤ L) (b : L ≤ H) (c : H ≤ base i+1/16)
        (u : d ∈ Icc (start j) (start j+0.01)) :
        shortBin i j ≤ (d+reference-mean H)^2/25+short 0.412 (ideal L) d := by
    have y : 6 ≤ start j := le_add_of_nonneg_right (by positivity)
    have q := (base_range i).1.trans (a.trans b)
    have m := (ideal_bounds z (base_range i)).1
    have n : ideal (base i) ≤ ideal L :=
        sub_le_sub_right (div_le_div_of_nonneg_left (survival_pos _).le
            (survival_pos _) (survival_mono a)) _
    have e := threshold_mono m n (y.trans u.1) u.2
    rw [shortBin,add_comm]
    apply add_le_add
    · have g := (to_full (show 0 ≤ H by linarith)).trans (full_mono c)
      apply div_le_div_of_nonneg_right _ (by norm_num)
      rw [← sq_abs (d+reference-mean H)]
      apply pow_le_pow_left₀ (le_max_right _ _)
      exact max_le ((sub_le_sub (add_le_add_right u.1 _) g).trans (le_abs_self _))
          (abs_nonneg _)
    exact mul_le_mul (pow_le_pow_left₀ (by linarith only [y]) (sub_le_sub_right u.1 _) 2)
        (measureReal_mono (Ioi_subset_Ioi e)) measureReal_nonneg (sq_nonneg _)

end StripPrice

end

end Witsenhausen.Anchor
