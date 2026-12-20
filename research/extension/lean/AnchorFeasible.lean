import AnchorTwoEnergies

/-! A Borel extension with specified values on the cuts and constant exterior
traces. The retained intervals form an ordered disjoint family. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

variable {T : Cuts n} {P : Model n m} {i j : Slot n}

theorem separated (h : valid T R) (e : i < j) : stop T R i ≤ start T j := by
    induction j using Fin.induction with
    | zero => exact False.elim (Fin.not_lt_zero _ e)
    | succ k ih =>
        rw [show start T k.succ = stop T R k.castSucc by simp [start,stop]]
        rcases lt_or_eq_of_le (show i ≤ k.castSucc from Nat.le_of_lt_succ e) with u|rfl
        · exact (ih u).trans (h _).le
        exact le_rfl

theorem bounds (h : valid T R) (i : Slot n) :
        0 ≤ start T i ∧ stop T R i ≤ R := by
    constructor
    · rcases eq_or_ne i 0 with rfl|e
      · simp [start]
      simpa [start] using (h 0).le.trans (separated h (lt_of_le_of_ne (Fin.zero_le _) e.symm))
    rcases eq_or_ne i (Fin.last n) with rfl|e
    · simp [stop]
    simpa [stop] using (separated h (lt_of_le_of_ne (Fin.le_last _) e)).trans (h _).le

namespace Model

variable (P) in
def finalPoint := P.curve (Fin.last n) P.R

variable (P) in
def half (x : ℝ) :=
    if P.R < x then P.finalPoint else
        ∑ i, (part P.cuts P.R i).indicator (P.curve i) x

variable (P) in
def extension (x : ℝ) := if x < 0 then -P.half (-x) else P.half x

theorem meas (P : Model n m) : Measurable P.extension := by
    have h : Measurable P.half := by
        apply Measurable.ite measurableSet_Ioi measurable_const
        exact Finset.measurable_fun_sum _ fun i _ =>
            (P.cont i).measurable.indicator measurableSet_Ioo
    exact Measurable.ite measurableSet_Iio (h.comp measurable_neg).neg h

theorem band (h : valid P.cuts P.R) (e : x ∈ part P.cuts P.R i) :
        P.half x = P.curve i x := by
    have w := e.2.trans_le (bounds h i).2
    rw [half,if_neg (not_lt.mpr w.le),Finset.sum_eq_single i,indicator_of_mem e]
    · intro j _ k
      apply indicator_of_notMem
      intro f
      rcases lt_or_gt_of_ne k with z|z
      · exact (e.1.trans_le' (separated h z)).not_ge f.2.le
      exact (f.1.trans_le' (separated h z)).not_ge e.2.le
    simp

theorem half_blank (e : x ≤ P.R) (u : ¬∃ i, x ∈ part P.cuts P.R i) :
        P.half x = 0 := by
    rw [half,if_neg (not_lt.mpr e)]
    exact Finset.sum_eq_zero fun i _ => indicator_of_notMem (fun z => u ⟨i,z⟩) _

theorem odd (h : valid P.cuts P.R) (d : 0 < P.R) :
        P.extension =ᵐ[source] reflect P.extension := by
    refine .of_forall fun x => ?_
    unfold reflect extension
    rcases lt_trichotomy x 0 with b|rfl|b
    · simp [b,not_lt.mpr (neg_nonneg.mpr b.le)]
    · have v : P.half 0 = 0 := half_blank d.le fun ⟨i,z⟩ =>
          z.1.not_ge (bounds h i).1
      simp [v]
    simp [not_lt.mpr b.le,neg_lt_zero.mpr b]

theorem cap (h : valid P.cuts P.R) (b : 0 ≤ B)
        (c : ∀ i x, x ∈ Icc (start P.cuts i) (stop P.cuts P.R i) → |P.curve i x| ≤ B)
        (x : ℝ) : |P.extension x| ≤ B := by
    have q (y : ℝ) : |P.half y| ≤ B := by
        by_cases e : P.R < y
        · rw [half,if_pos e,finalPoint]
          exact c _ _ ⟨by simpa [stop] using (h (Fin.last n)).le,by simp [stop]⟩
        by_cases u : ∃ i, y ∈ part P.cuts P.R i
        · obtain ⟨i,k⟩ := u
          rw [band h k]
          exact c _ _ ⟨k.1.le,k.2.le⟩
        rw [half_blank (le_of_not_gt e) u,abs_zero]
        exact b
    unfold extension
    split
    · rw [abs_neg]
      exact q _
    exact q _

end Model

end Frozen

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

variable {P : Model n m} {i : Slot n}

/-! The coefficient norms of all eight positive-half polynomials bound
both the retained signal and its right continuation. -/

theorem abscissa (v : valid P.cuts P.R) (l : P.first ≤ 0) (r : P.last = P.R)
        (e : x ∈ Icc (start P.cuts i) (stop P.cuts P.R i)) : P.arg i x ∈ Icc (-1:ℝ) 1 := by
    have d : Fin.cons (α := fun _ => ℝ) P.first P.cuts i ≤ start P.cuts i := by
        cases i using Fin.cases with
        | zero => simpa [start] using l
        | succ j => simp [start]
    have k := sub_pos.mpr (d.trans_lt (v i))
    unfold Model.arg
    rw [r]
    dsimp only
    constructor
    · rw [le_sub_iff_add_le,le_div_iff₀ k]
      linarith only [d,e.1]
    rw [sub_le_iff_le_add,div_le_iff₀ k]
    linarith only [e.2]

theorem absolute_sum (h : P.arg i x ∈ Icc (-1:ℝ) 1) :
        |P.curve i x| ≤ ∑ j, |P.coeff i j| := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
    rw [abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg _) (Panel.mode_bound h _)

set_option maxRecDepth 4096 in
set_option maxHeartbeats 4000000 in
theorem exact_cap (i : Slot 7) : (∑ j, |coefficients i j|) ≤ 55 * 10^28 := by
    simp only [Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty]
    fin_cases i <;> decide +kernel

theorem large_cap (i : Slot 7) (x : ℝ)
        (e : x ∈ Icc (start large.cuts i) (stop large.cuts large.R i)) :
        |large.curve i x| ≤ 55 := by
    have b : large.first ≤ 0 := by
        change -(32946246235182816645415760748:ℤ)/(10:ℝ)^28 ≤ 0
        norm_num
    apply (absolute_sum (abscissa large_ordered b rfl e)).trans
    change (∑ j : Fin 26, |(coefficients i j : ℝ)/10^28|) ≤ (55:ℝ)
    simp only [abs_div,abs_of_pos (by norm_num : (0:ℝ) < 10^28)]
    rw [← Finset.sum_div,div_le_iff₀ (by norm_num : (0:ℝ) < 10^28)]
    exact_mod_cast exact_cap i

end Frozen

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

open Cal

/-! The movement square and the grid residual on the two missing rays
have an exact primitive. The source tail vanishes at infinity. -/

theorem survival_zero : Tendsto survival atTop (𝓝 0) := by
    have k : Tendsto (fun x => 25*sourcePDF x) atTop (𝓝 0) := by
        simpa using sourcePDF_limit.const_mul (25:ℝ)
    refine squeeze_zero' (.of_forall fun x => (source_Ioi x).le) ?_ k
    filter_upwards [eventually_ge_atTop (1:ℝ)] with x j
    exact (le_mul_of_one_le_right (source_Ioi x).le j).trans (mills_upper (by linarith))

theorem price_zero (u v : ℝ) : Tendsto (tailPrice u v) atTop (𝓝 0) := by
    have k := (survival_zero.const_mul (1+u^2/25+v)).add
        (moderate_id.source_limit.sub (sourcePDF_limit.const_mul (2*u)))
    simp only [mul_zero,sub_zero,add_zero] at k
    exact k.congr' (.of_forall fun x => by
        unfold tailPrice
        ring)

theorem continuation (f : ℝ → ℝ) (k : Integrable f source)
        (e : ∀ x, f x = (u-x)^2/25+v) (R : ℝ) :
        (∫ x in Ioi R, f x ∂source) = tailPrice u v R := by
    have i : Integrable (fun x => sourcePDF x*f x) volume :=
        pdf_integrable (m := 0) (v := 25) (by norm_num) k
    have d (x : ℝ) (_ : x ∈ Ici R) :
            HasDerivAt (fun z => -tailPrice u v z) (sourcePDF x*f x) x := by
        have q : HasDerivAt survival (-sourcePDF x) x := by
            rw [show survival = fun z => 1-Shape.F z from funext fun z =>
                by rw [F_tail]; ring]
            exact (F_deriv _).const_sub _
        apply ((q.const_mul (1+u^2/25+v)).add
            (((hasDerivAt_id' x).sub_const (2*u)).mul (sourcePDF_deriv _))).neg.congr_deriv
        rw [e]
        ring
    rw [source_integral measurableSet_Ioi,
        integral_Ioi_of_hasDerivAt_of_tendsto' d i.integrableOn
            (show Tendsto (fun z => -tailPrice u v z) atTop (𝓝 0) by
                simpa using (price_zero u v).neg),zero_sub,neg_neg]

namespace Model

variable (P : Model n m)

def lastRisk := price P.h P.g P.finalPoint P.finalPoint

theorem charge : (∫ x in Ioi P.R, price P.h P.g x P.finalPoint ∂source) =
        tailPrice P.finalPoint P.lastRisk P.R := by
    refine continuation _ (Frozen.price_int (s := fun _ => P.finalPoint)
        measurable_const (integrable_const _) _ _) (fun x => ?_) _
    simp [price,move,lastRisk]

theorem full_bill (v : valid P.cuts P.R) (d : 0 < P.R)
        (k : Integrable (fun x => P.extension x^2) source) :
        2*(∫ x in Ioi 0, price P.h P.g x (P.extension x) ∂source) =
            P.base + 2*tailPrice P.finalPoint P.lastRisk P.R := by
    have t := Frozen.price_int P.meas k P.h P.g
    rw [Panel.ray_add t d.le,cut_up d v t,mul_add,← P.charge]
    congr 1
    · unfold base referenceSum
      apply congrArg (2 * ·)
      refine Finset.sum_congr rfl fun i _ => setIntegral_congr_fun measurableSet_Ioo fun x e => ?_
      have h := (bounds v i).1.trans_lt e.1
      rw [extension,if_neg h.not_gt,band v e]
      rfl
    apply congrArg (2 * ·)
    refine setIntegral_congr_fun measurableSet_Ioi fun x e => ?_
    rw [extension,if_neg (d.trans e).not_gt,half,if_pos (mem_Ioi.mp e)]

end Model

end Frozen

namespace Frozen

/-! The feasible pair uses the explicit bounded odd signal and its
full continuous Bayes receiver. Only two finite trial prices are inputs. -/

structure UpperCells : Prop where
    base : large.base ≤ reference15 + 2e-52
    exterior : 2*Cal.tailPrice large.finalPoint large.lastRisk large.R ≤
        7.88377440218226e-31 + 3.29e-46

theorem feasible (w : UpperCells) :
        ∃ r : Policy, cost r ≤ ENNReal.ofReal
            (reference15 + 2e-52 + (7.88377440218226e-31 + 3.29e-46) + 1e-37) := by
    have d : 0 < large.R := by change (0:ℝ) < 57.55; norm_num
    have b := Model.cap large_ordered (by norm_num : (0:ℝ) ≤ 55) large_cap
    have i : Integrable (fun x => large.extension x^2) source := by
        apply (integrable_const (55^2:ℝ)).mono' (large.meas.pow_const 2).aestronglyMeasurable
        filter_upwards with x
        rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
        exact sq_le_sq.mpr ((b x).trans (le_abs_self _))
    have c : Bounded (full large.meas) 55 :=
        retained large.meas all_live (by norm_num) (.of_forall b)
    refine ⟨witness large.meas,(possible large.meas (Model.odd large_ordered d)
        i c test15 large.g).trans (ENNReal.ofReal_le_ofReal ?_)⟩
    rw [show (1:ℝ)/608 = large.h from rfl,large.full_bill large_ordered d i]
    exact add_le_add_right (add_le_add w.base w.exterior) _

end Frozen

end

end Witsenhausen.Anchor
