import AnchorTerminalLines

/-! From the nominal mass and the smallest allowed preceding mass to the
actual one. The only price loss is a one-sided displacement of the fourth cut. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

theorem survival_mono {x y : ℝ} (h : x ≤ y) : survival y ≤ survival x :=
    measureReal_mono (Ioi_subset_Ioi h)

theorem survival_strict {x y : ℝ} (h : x < y) : survival y < survival x := by
    apply sub_pos.mp
    rw [← Cal.mass_tail h.le]
    exact source_Ioo h

theorem survival_secant {x y : ℝ} (s : 0 ≤ x) (h : x ≤ y) :
        survival x - survival y ≤ sourcePDF x*(y-x) := by
    obtain ⟨z,c,e⟩ := Cal.density_secant x y
    rw [uIcc_of_le h] at c
    rw [Cal.dq,Cal.F_tail,Cal.F_tail] at e
    linarith only [e,mul_le_mul_of_nonneg_right (sourcePDF_mono s c.1) (sub_nonneg.mpr h)]

namespace TerminalGrid

open Binary

def ratio (W R : ℝ) := survival W/survival R - 1

theorem ratio_nn {W R : ℝ} (g : W ≤ R) : 0 ≤ ratio W R :=
    sub_nonneg.mpr ((one_le_div (source_Ioi R)).mpr (survival_mono g))

def origin : ℝ := 24.168835
def stop : ℝ := 24.453125
def displacement (W : ℝ) := max (W-origin) 0

structure Cell where
    y : ℝ
    ref : Prices
    low : Prices
    change : ℝ

structure Tested (S : Samples) (C : Cell) : Prop where
    start : 29.78125 ≤ C.y
    ref : Interpolate S (ratio origin C.y) C.ref
    low : Interpolate S (ratio stop C.y) C.low
    nn : 0 ≤ C.change
    loss : ∀ j, sourcePDF origin*(C.ref j-C.low j) ≤
        C.change*(survival origin-survival stop)

variable {C : Cell} {S : Samples} {W R : ℝ}

theorem chord_ratio (C : Cell) (w : W ≤ stop) (s : origin ≤ W) :
        ∃ t ∈ Icc (0:ℝ) 1,
            t*(survival origin - survival stop) = survival origin - survival W ∧
            ratio W C.y = (1-t)*ratio origin C.y + t*ratio stop C.y := by
    let t := (survival origin - survival W)/(survival origin - survival stop)
    have g := sub_pos.mpr (survival_strict (show origin < stop by norm_num [origin,stop]))
    have e : t*(survival origin - survival stop) = survival origin - survival W :=
        div_mul_cancel₀ _ g.ne'
    refine ⟨t,⟨div_nonneg (sub_nonneg.mpr (survival_mono s)) g.le,
        (div_le_one g).mpr (sub_le_sub_left (survival_mono w) _)⟩,e,?_⟩
    have h : 0 < survival C.y := source_Ioi _
    unfold ratio
    field_simp
    linarith only [e]

theorem Tested.price (h : Tested S C) (a : Table S)
        {A : Cloud} {l r u : ℝ} (f : A.Within l r) (b : r-l ≤ 0.362)
        (p : 43/8 ≤ u-A.center) (w : W ≤ stop) (k : C.y ≤ R)
        (j : Fin 205) :
        C.ref j ≤ B A (ratio W R) u + slope j*(u-A.center) + C.change*displacement W := by
    have i : stop ≤ C.y := le_trans (by norm_num [stop]) h.start
    have o : origin ≤ stop := by norm_num [origin,stop]
    have r₀ := ratio_nn (w.trans i)
    have r₁ := ratio_nn (o.trans i)
    have g : ratio W C.y ≤ ratio W R :=
        sub_le_sub (div_le_div_of_nonneg_left (source_Ioi W).le (source_Ioi R)
            (survival_mono k)) le_rfl
    suffices C.ref j ≤ B A (ratio W C.y) u + slope j*(u-A.center) +
            C.change*displacement W by
        linarith only [this,Binary.mono A r₀ g u]
    have q := h.ref.bound a f b p j
    rcases le_total W origin with s|s
    · have e : ratio origin C.y ≤ ratio W C.y :=
          sub_le_sub (div_le_div_of_nonneg_right (survival_mono s) (source_Ioi _).le) le_rfl
      linarith only [q,Binary.mono A r₁ e u,
          mul_nonneg h.nn (show 0 ≤ displacement W from le_max_right _ _)]
    obtain ⟨t,z,e,d⟩ := chord_ratio C w s
    have v := Binary.chord A r₁ (ratio_nn i) u (sub_nonneg.mpr z.2) z.1 (by ring)
    rw [← d] at v
    have y := h.low.bound a f b p j
    have c : t * (C.ref j-C.low j) ≤ C.change*displacement W := by
        apply le_of_mul_le_mul_left _ (sourcePDF_pos origin)
        have m := mul_le_mul_of_nonneg_left (h.loss j) z.1
        have l := survival_secant (by norm_num [origin]) s
        rw [displacement,max_eq_left (sub_nonneg.mpr s)]
        linarith only [m,congrArg (C.change * ·) e,mul_le_mul_of_nonneg_left l h.nn]
    linarith only [v,mul_le_mul_of_nonneg_left q (sub_nonneg.mpr z.2),
        mul_le_mul_of_nonneg_left y z.1,c]

end TerminalGrid

end

end Witsenhausen.Anchor
