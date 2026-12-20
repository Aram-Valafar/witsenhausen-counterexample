import Discharge.CoreStepsCert.Amounts

/-! Integrate a row of observation bounds on the symmetric observation
mesh. Endpoints belong to the piece on their left. At the outermost left
endpoint the pointwise requirement is still proved, even though the integral
excludes it. -/

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric

open MeasureTheory Set Parameters Reference CentralNorm Panel

noncomputable section

private def Realizes (T : ℝ → ℝ → Prop) (a b mass : ℝ) : Prop :=
    ∃ f : ℝ → ℝ, IntegrableOn f (Ioc a b) ∧ (∀ y ∈ Icc a b, T y (f y)) ∧
        (∫ y in Ioc a b, f y) = mass

variable {T : ℝ → ℝ → Prop} {a b c p q : ℝ}

private theorem Realizes.cell (hab : a ≤ b) (ht : ∀ y ∈ Icc a b, T y p) :
        Realizes T a b ((b-a)*p) := by
    refine ⟨fun _ => p, continuous_const.integrableOn_Icc.mono_set Ioc_subset_Icc_self, ht, ?_⟩
    rw [setIntegral_const,smul_eq_mul,Real.volume_real_Ioc,max_eq_left (sub_nonneg.mpr hab)]

private theorem Realizes.join (left : Realizes T a b p) (right : Realizes T b c q)
        (hab : a ≤ b) (hbc : b ≤ c) : Realizes T a c (p+q) := by
    obtain ⟨f,hi,hf,hp⟩ := left
    obtain ⟨g,hj,hg,hq⟩ := right
    let w := fun y => if y ≤ b then f y else g y
    have el : w =ᵐ[volume.restrict (Ioc a b)] f := by
        filter_upwards [ae_restrict_mem measurableSet_Ioc] with y hy
        exact if_pos hy.2
    have er : w =ᵐ[volume.restrict (Ioc b c)] g := by
        filter_upwards [ae_restrict_mem measurableSet_Ioc] with y hy
        exact if_neg hy.1.not_ge
    have il := hi.congr el.symm
    have ir := hj.congr er.symm
    have parts : volume.restrict (Ioc a c) =
            volume.restrict (Ioc a b) + volume.restrict (Ioc b c) := by
        rw [← Ioc_union_Ioc_eq_Ioc hab hbc,Measure.restrict_union
            (disjoint_left.mpr fun _ h k => k.1.not_ge h.2) measurableSet_Ioc]
    refine ⟨w, ?_, ?_, ?_⟩
    · rw [IntegrableOn,parts]
      exact il.add_measure ir
    · intro y hy
      by_cases h : y ≤ b
      · simpa only [w,if_pos h] using hf y ⟨hy.1,h⟩
      simpa only [w,if_neg h] using hg y ⟨(lt_of_not_ge h).le,hy.2⟩
    rw [parts,integral_add_measure il ir,integral_congr_ae el,integral_congr_ae er,hp,hq]

private theorem tick_le (i : ℕ) : tick i ≤ tick (i+1) := by
    unfold tick
    split_ifs <;> omega

private theorem knot_le (i : ℕ) : knot i ≤ knot (i+1) :=
    div_le_div_of_nonneg_right (Nat.cast_le.mpr (tick_le i)) (by norm_num)

private theorem realize_mesh (fee : ℕ → Bool → Bound)
        (ht : ∀ i : ℕ, i < 2456 → ∀ y ∈ Icc (knot i) (knot (i+1)),
            ∀ l : Bool, T (orient l y) (fee i l).val) (n : ℕ) (hn : n ≤ 2456) :
        Realizes T (-knot n) (knot n) ((∑ i ∈ Finset.range n,
            ((tick (i+1)-tick i : ℕ) : ℝ)*((fee i true).val+(fee i false).val))/128) := by
    induction n with
    | zero =>
        have hz : knot 0 = 0 := by norm_num [knot,tick]
        rw [hz,neg_zero,Finset.range_zero,Finset.sum_empty,zero_div]
        have h := ht 0 (by decide) 0 ⟨hz.le,hz.ge.trans (knot_le 0)⟩ false
        refine ⟨fun _ => (fee 0 false).val,by simp,?_,by simp⟩
        simpa [orient] using h
    | succ n ih =>
        have ha := knot_le n
        have hb : -knot n ≤ knot n := neg_le_self (by unfold knot; positivity)
        have hc : -knot (n+1) ≤ knot n := (neg_le_neg ha).trans hb
        have left : Realizes T (-knot (n+1)) (-knot n)
                ((-knot n - -knot (n+1))*(fee n true).val) := by
            apply Realizes.cell (neg_le_neg ha)
            intro y hy
            have h := ht n hn (-y) ⟨le_neg.mpr hy.2,neg_le.mp hy.1⟩ true
            simpa [orient] using h
        have right : Realizes T (knot n) (knot (n+1))
                ((knot (n+1)-knot n)*(fee n false).val) := by
            apply Realizes.cell ha
            intro y hy
            exact ht n hn y hy false
        have mid := left.join (ih (Nat.le_of_succ_le hn)) (neg_le_neg ha) hb
        convert mid.join right hc ha using 1
        rw [Finset.sum_range_succ,Nat.cast_sub (tick_le n)]
        unfold knot
        ring

theorem integrate_mesh {h : ℝ} (hh : 0 ≤ h) (fee : ℕ → Bool → Bound)
        (ht : ∀ i : ℕ, i < 2456 → ∀ y ∈ Icc (knot i) (knot (i+1)),
            ∀ l : Bool, T (orient l y) ((fee i l).val*h)) :
        ∃ f : ℝ → ℝ, IntegrableOn f Gram.Window ∧
            (∀ y ∈ Icc (-56:ℝ) 56, T y (f y)) ∧
            (∫ y in Gram.Window, f y) ≤ ((∑ i ∈ Finset.range 2456,
                ((tick (i+1)-tick i : ℕ) : ℝ)*((fee i true).val+(fee i false).val))/128)*h := by
    have part := realize_mesh (T := fun y x => T y (x*h)) fee ht 2456 le_rfl
    rw [show knot 2456 = 56 by norm_num [knot,tick]] at part
    obtain ⟨f,hi,hf,he⟩ := part
    refine ⟨fun y => f y*h,hi.mul_const h,hf,?_⟩
    rw [integral_mul_const]
    exact mul_le_mul_of_nonneg_right he.le hh

end
end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric
