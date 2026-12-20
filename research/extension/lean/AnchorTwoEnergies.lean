import AnchorEnergyTable

/-! Positivity of all retained trial widths, including the clipped right end. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Frozen

theorem small_ordered : valid small.cuts small.R := by
    intro i
    fin_cases i
    · change (0:ℝ) < (3294624623518282:ℤ)/(10:ℝ)^15
      norm_num
    · change (3294624623518282:ℤ)/(10:ℝ)^15 < (9963610305449920:ℤ)/(10:ℝ)^15
      norm_num
    · change (9963610305449920:ℤ)/(10:ℝ)^15 < (16872317120805412:ℤ)/(10:ℝ)^15
      norm_num
    · change (16872317120805412:ℤ)/(10:ℝ)^15 < (24168841239031836:ℤ)/(10:ℝ)^15
      norm_num
    · change (24168841239031836:ℤ)/(10:ℝ)^15 < (31972096890738512:ℤ)/(10:ℝ)^15
      norm_num
    · change (31972096890738512:ℤ)/(10:ℝ)^15 < (40371663097874120:ℤ)/(10:ℝ)^15
      norm_num
    · change (40371663097874120:ℤ)/(10:ℝ)^15 < 47.55
      norm_num

theorem large_ordered : valid large.cuts large.R := by
    intro i
    fin_cases i
    · change (0:ℝ) < (32946246235182816645415760748:ℤ)/(10:ℝ)^28
      norm_num
    · change (32946246235182816645415760748:ℤ)/(10:ℝ)^28 <
          (99636103054499198934723907767:ℤ)/(10:ℝ)^28
      norm_num
    · change (99636103054499198934723907767:ℤ)/(10:ℝ)^28 <
          (168723171208054127648972387173:ℤ)/(10:ℝ)^28
      norm_num
    · change (168723171208054127648972387173:ℤ)/(10:ℝ)^28 <
          (241688412390318356513284141148:ℤ)/(10:ℝ)^28
      norm_num
    · change (241688412390318356513284141148:ℤ)/(10:ℝ)^28 <
          (319720968907385478925999073126:ℤ)/(10:ℝ)^28
      norm_num
    · change (319720968907385478925999073126:ℤ)/(10:ℝ)^28 <
          (403716631109235662545275115222:ℤ)/(10:ℝ)^28
      norm_num
    · change (403716631109235662545275115222:ℤ)/(10:ℝ)^28 <
          (494400840507420157937557022706:ℤ)/(10:ℝ)^28
      norm_num
    · change (494400840507420157937557022706:ℤ)/(10:ℝ)^28 < 57.55
      norm_num

end Frozen

namespace Frozen

variable {p : Policy} {a : Chart} {r : Fees 6} {M : Gram 13}
variable {t x : ℝ}

/-! Individual diagonal tests for the two cuts and the last action.
The scale is converted back from probability using a lower density. -/

def coordinateCap (r : Fees 6) (c : Vec 13) (i : Fin 13) :=
    radius r.linear c (trialCap-reference13+1e-26) i

def panelMass (t : ℝ) := source.real (Ioo t (t+0.15))

def release (t V : ℝ) := V/Real.sqrt (panelMass t) + 0.15/40

def cutIndex (k : Fin 6) : Fin 13 := finSumFinEquiv (Sum.inr k : Slot 6 ⊕ Fin 6)
def lastIndex : Fin 13 := finSumFinEquiv (Sum.inl 6 : Slot 6 ⊕ Fin 6)

def cutTest (r : Fees 6) (M : Gram 13) (k : Fin 6) (b range : ℝ) :=
    ∃ w : Weights M 0,
        coordinateCap r w.c (cutIndex k) < range * Real.sqrt (r.c k) * sourcePDF b

structure FirstTest (r : Fees 6) (M : Gram 13) : Prop where
    fifth : cutTest r M 4 (Reference.base 4+0.00004) 4.39e-6
    sixth : cutTest r M 5 40.432 0.002823
    slope : ∀ t x : ℝ, |t-40.371663097874120| < 0.002823 → x ∈ Ioo t (t+0.15) →
        small.curve 6 x - small.curve 6 t ∈ Icc 0 (0.05*(x-t))
    profile : ∃ w : Weights M 0, ∀ t : ℝ, |t-40.371663097874120| < 0.002823 →
        let v := release t (coordinateCap r w.c lastIndex)
        44.57489 < small.curve 6 t - v ∧ small.curve 6 t + v < 44.60836

theorem location {P : Model 6 (60*384)} {X : Layout 6} {k : Fin 6} {d b : ℝ}
        (q : PriceTests P X r 46)
        (h : Projection (coordinates P X r p.signal) r.linear M
            (cost p).toReal reference13 1e-26 (60*384))
        (e : (cost p).toReal ≤ trialCap)
        (x₀ : 0 ≤ X.cuts k) (u : X.cuts k ≤ b)
        (t₀ : 0 ≤ P.cuts k) (v : P.cuts k ≤ b) (c : cutTest r M k b d) :
        |X.cuts k-P.cuts k| < d := by
    obtain ⟨w,i⟩ := c
    have f := h.coordinate w le_rfl e (cutIndex k)
    change vector _ _ (finSumFinEquiv _) ≤ coordinateCap r w.c (cutIndex k) at f
    rw [vector,Equiv.symm_apply_apply] at f
    change slip P X r k ≤ _ at f
    have r₀ := Real.sqrt_pos.mpr (q.slopes k)
    have l := mul_le_mul_of_nonneg_left ((mul_le_mul_of_nonneg_right
        (sourcePDF_mono (le_max_of_le_left t₀) (max_le v u)) (abs_nonneg _)).trans
        (physical t₀ x₀)) r₀.le
    apply (mul_lt_mul_iff_right₀ (mul_pos r₀ (sourcePDF_pos b))).mp
    unfold slip at f
    linarith only [l,f,i]

end Frozen

namespace Frozen

variable {p : Policy} {a : Chart} {r : Fees 6} {M : Gram 13}
variable {t V : ℝ}

/-! On the first 0.15 units the Gaussian density decreases. Subtract the
midpoint density before averaging to recover the half-length factor. -/

theorem short_mass (t : ℝ) : 0 < panelMass t := source_Ioo (by linarith)

theorem mean_offset (q : 0 ≤ t) :
        (∫ x in Ioo t (t+0.15), (x-t) ∂source) ≤ panelMass t * 0.075 := by
    let s := t+0.075
    let f := fun x => x-s
    have c : Continuous f := by unfold f; fun_prop
    have u : (∫ x in Ioo t (t+0.15), f x ∂source) ≤ 0 := by
        rw [source_integral measurableSet_Ioo,Measure.restrict_congr_set Ioo_ae_eq_Ioc,
            ← intervalIntegral.integral_of_le (by linarith)]
        have w (x : ℝ) (k : x ∈ Icc t (t+0.15)) :
                sourcePDF x*f x ≤ sourcePDF s*f x := by
            rcases le_total x s with i|i
            · exact mul_le_mul_of_nonpos_right (sourcePDF_mono (q.trans k.1) i)
                  (sub_nonpos.mpr i)
            exact mul_le_mul_of_nonneg_right (sourcePDF_mono (by unfold s; linarith) i)
                (sub_nonneg.mpr i)
        refine (intervalIntegral.integral_mono_on (by linarith)
            ((sourcePDF_cont.mul c).intervalIntegrable _ _)
            ((continuous_const.mul c).intervalIntegrable _ _) w).trans_eq ?_
        rw [intervalIntegral.integral_const_mul]
        have e (x : ℝ) : HasDerivAt (fun x => (x-s)^2/2) (f x) x := by
            apply ((((hasDerivAt_id' x).sub_const s).pow 2).div_const 2).congr_deriv
            norm_num [f]
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => e x)
            (c.intervalIntegrable _ _)]
        unfold s
        ring
    have j : (fun x => x-t) = fun x => f x+0.075 := by funext x; unfold f s; ring
    simp_rw [j]
    rw [integral_add ((c.integrableOn_Icc).mono_set Ioo_subset_Icc_self)
        (integrable_const _),setIntegral_const,smul_eq_mul]
    exact add_le_of_nonpos_left u

theorem from_average {b : ℝ} {f : ℝ → ℝ} (q : 0 ≤ t)
        (i : IntegrableOn f (Ioo t (t+0.15)) source)
        (k : (∫ x in Ioo t (t+0.15), f x ∂source) ≤ Real.sqrt (panelMass t)*V)
        (e : ∀ x ∈ Ioo t (t+0.15), b ≤ f x + 0.05*(x-t)) :
        b ≤ release t V := by
    have a : IntegrableOn (fun x => x-t) (Ioo t (t+0.15)) source :=
        ((by fun_prop : Continuous fun x : ℝ => x-t).integrableOn_Icc).mono_set
            Ioo_subset_Icc_self
    have p := setIntegral_mono_on (integrable_const b).integrableOn
        (show IntegrableOn (fun x => f x+0.05*(x-t)) (Ioo t (t+0.15)) source from
            i.add (a.const_mul _)) measurableSet_Ioo e
    rw [setIntegral_const,smul_eq_mul,integral_add i (a.const_mul _),integral_const_mul] at p
    apply (mul_le_mul_iff_right₀ (short_mass t)).mp
    have r : panelMass t*(V/Real.sqrt (panelMass t)) = Real.sqrt (panelMass t)*V := by
        have m := Real.sqrt_pos.mpr (short_mass t)
        rw [← mul_div_assoc,div_eq_iff m.ne',mul_right_comm,Real.mul_self_sqrt (short_mass t).le]
    rw [release,mul_add,r]
    unfold panelMass at *
    have z := mean_offset q
    unfold panelMass at z
    linarith only [p,k,z]

end Frozen

namespace Frozen

variable {p : Policy} {a : Chart} {r : Fees 6} {M : Gram 13}

/-! Build both energy certificates. In the first comparison the full
trial cap controls the last profile and the two physical cut positions. -/

theorem recover (q : PriceTests small (front p a) r 46)
        (c : FirstTest r M) (k : Regular p) (h : Root p a)
        (i : Fit small narrow (front p a) p.signal)
        (m : Projection (coordinates small (front p a) r p.signal) r.linear M
            (cost p).toReal reference13 1e-26 (60*384))
        (u : (cost p).toReal ≤ trialCap) (l : |a.h false-40.371663097874120| < 0.002823) :
        after p false (a.h false) ∈ Ioo (44.57489:ℝ) 44.60836 := by
    obtain ⟨w,b⟩ := c.profile
    have f := m.coordinate w le_rfl u lastIndex
    rw [coordinates,lastIndex,vector,Equiv.symm_apply_apply] at f
    let t := a.h false
    let U := Ioo t (t+0.15)
    have g : 0 < t ∧ t+0.15 ≤ 47.55 := by
        unfold t
        constructor <;> linarith only [(h.core.sides false).sixth.1,(h.core.sides false).sixth.2]
    have y : U ⊆ part (front p a).cuts small.R 6 := Ioo_subset_Ioo_right g.2
    have a₀ : |after p false t-small.curve 6 t| ≤
            release t (coordinateCap r w.c lastIndex) := by
        refine from_average g.1.le ((Inside.abs_int k small _ 6).mono_set y)
            ((i.average q k 6 y).trans (mul_le_mul_of_nonneg_left f
                (Real.sqrt_nonneg _))) ?_
        intro x e
        have d := outer h 0 (x := x)
        rw [a.start] at d
        obtain ⟨a₁,a₂⟩ := d ⟨e.1,(e.2.trans_le g.2).trans (h.first_stop false).2⟩
        obtain ⟨j₁,j₂⟩ := c.slope t x l e
        rw [abs_le]
        change after p false t ≤ p.signal x at a₁
        change p.signal x ≤ after p false t+(x-t)/23 at a₂
        constructor <;> linarith only [e.1,j₁,j₂,a₁,a₂,le_abs_self (p.signal x-small.curve 6 x),
            neg_le_abs (p.signal x-small.curve 6 x)]
    have b₀ := b t l
    change after p false t ∈ _
    constructor <;> linarith only [(abs_le.mp a₀).1,(abs_le.mp a₀).2,b₀.1,b₀.2]

theorem thirteen (test : MatrixCells small narrow 46 reference13 0.01 6.12e-27 r M)
        (t : FirstTest r M) (k : Regular p) (h : Root p a) (o : OddCanonical p)
        (e : a.h false < 47.55 ∧ 47.55 < a.cut false 1) (u : (cost p).toReal < trialCap) :
        Thirteen p a := by
    have b := fit_small h o e
    have v : 0 < small.R := by change (0:ℝ) < 47.55; norm_num
    have w : GridTest (60*384) small.h 46 0.03 1e-26 := test13
    obtain ⟨f⟩ := gram test (by norm_num) v small_ordered w b k o
    obtain ⟨z,i⟩ := test.rows
    have q := test.price (front p a) b.within b.pieces
    have c := h.core.sides false
    have y : |a.y false-31.972096890738512| < 4.39e-6 := by
        rw [← fifth_knot]
        refine location q f u.le ?_ ?_ ?_ ?_ t.fifth
        · change 0 ≤ a.y false
          linarith only [c.fifth.1]
        · change a.y false ≤ Reference.base 4+0.00004
          have b : |a.y false - Reference.base 4| ≤ 0.00004 := c.cut 4
          linarith only [(abs_le.mp b).2]
        · rw [fifth_knot]; norm_num
        rw [fifth_knot]
        change _ ≤ (31.972097192235628 : ℝ) + 0.00004
        norm_num
    have s : |a.h false-40.371663097874120| < 0.002823 := by
        rw [← sixth_knot]
        refine location q f u.le ?_ ?_ ?_ ?_ t.sixth
        · change 0 ≤ a.h false
          linarith only [c.sixth.1]
        · change a.h false ≤ 40.432
          linarith only [c.sixth.2]
        · rw [sixth_knot]; norm_num
        rw [sixth_knot]; norm_num
    exact ⟨⟨f.table z i⟩,y,s,recover q t k h b f u.le s⟩

theorem fifteen {r : Fees 7} {M : Gram 15}
        (test : MatrixCells large wider 55 (reference15 - 2e-52) 0.00874 1.80e-52 r M)
        (k : Regular p) (h : Root p a) (o : OddCanonical p) (v : SeventhInput p a)
        (e : Seventh p a) (b : 57.55 < a.cut false 2) :
        Nonempty (Energy 15 (72*608) (cost p).toReal (reference15 - 2e-52)
            1e-37 0.00874 1.80e-52) :=
    certified test (by norm_num) (by change (0:ℝ) < 57.55; norm_num)
        large_ordered test15 (fit_large h o v e b) k o

end Frozen

end

end Witsenhausen.Anchor
