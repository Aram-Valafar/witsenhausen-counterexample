import AnchorBandPath
import AnchorSeventhScale
import AnchorFirstMoments
import AnchorRowPair

/-! Conversion from observation odds to the source mass ratio at both
ends of the adjacent pair. All estimates hold on the closed root region. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Ribbon

open Triple SeventhTest

namespace Brackets

variable {j : Triple} {s t k : ℝ}

theorem integrate (e : s < t) (f : ℝ → ℝ) :
        (∫ x in (0:ℝ)..t-s, sourcePDF (s+x)*f (x/23)) =
        ∫ x in Ioo s t, f (inc s x) ∂source := by
    have a := Distance.translated (fun x => f (inc s x)) s (sub_pos.mpr e).le
    simp only [add_sub_cancel,inc,add_sub_cancel_left] at a
    rw [intervalIntegral.integral_of_le (sub_pos.mpr e).le,integral_Ioc_eq_integral_Ioo]
    exact a.symm

theorem balance (h : Zone j) (k : ℝ) :
        phi (j.D-k)*Shape.mass j.S j.T =
        phi (-k)*survival j.T*Real.exp ((k-j.c)*j.D) := by
    have e : j.S < j.T := sub_pos.mp (zone_past h)
    have d : 0 < j.D := by linarith only [h.here.distance.1]
    rw [show phi (-k) = phi k by rw [phi_exp,phi_exp k,neg_sq]]
    exact atoms e d k

theorem margin (h : Zone j) : j.T/25 ≤ 0.684*j.D-1.315*j.c := by
    have a := h.here.distance.1
    have d : 0 < j.D := by linarith
    have l := h.here.step.1
    have r := h.here.step.2
    have e : j.S < j.T := by linarith
    have z : 8.32 ≤ exponent j.S j.T := by
        unfold exponent
        have u : 6.384 ≤ j.T-j.S := by linarith only [a,l]
        have v : 72 ≤ j.T+j.S := by linarith only [h.start,h.level]
        linarith only [mul_le_mul u v (by norm_num) (by linarith)]
    have g := lower_log_exp e z
    rw [crossing_id d,exponent] at g
    have b : 0.76*j.D*(j.T/25-1.24*j.D/50) - 0.001 ≤ j.D*(j.D/2-j.c) := by
        linarith only [g,mul_le_mul_of_nonneg_right l
            (show 0 ≤ j.T+j.S by linarith only [h.start,h.level]),
            mul_le_mul_of_nonneg_left r d.le]
    apply le_of_mul_le_mul_left _ d
    linarith only [b,mul_le_mul_of_nonneg_left h.here.cross.1 d.le,
        mul_le_mul a a (by norm_num) d.le,d]

theorem finish (h : Zone j) :
        phi (-j.c)*top (here j j.c) ≤ phi (j.D-j.c)*bottom (back j j.c) := by
    have e : j.S < j.T := sub_pos.mp (zone_past h)
    have f : j.T < j.V := sub_pos.mp (zone_here h)
    have b : top (here j j.c) = Shape.mass j.T j.V := by
        simp only [top,here,length,max_eq_right
            (show -j.c ≤ 0 by linarith only [h.here.cross.1]),zero_mul,Real.exp_zero,mul_one]
        simpa only [Shape.mass,setIntegral_const,smul_eq_mul,mul_one] using
            integrate f (fun _ => 1)
    have a : bottom (back j j.c) = Shape.mass j.S j.T := by
        unfold bottom back
        dsimp only [width]
        rw [show Shape.mass j.S j.T = ∫ x in (0:ℝ)..j.T-j.S, sourcePDF (j.S+x) by
            simpa only [Shape.mass,setIntegral_const,smul_eq_mul,mul_one] using
                (integrate e (fun _ => 1)).symm]
        apply intervalIntegral.integral_congr
        intro x hx
        rw [uIcc_of_le (sub_pos.mpr e).le] at hx
        have z : 0 ≤ (j.D-j.c)*(x/23)-(x/23)^2/2 := by
            have k : 0 ≤ j.D-j.c-x/46 := by
                linarith only [h.here.distance.1,h.here.cross.2.1,h.here.step.2,hx.2]
            linarith only [mul_nonneg k hx.1]
        simp [min_eq_left z]
    rw [a,b,balance h,sub_self,zero_mul,Real.exp_zero,mul_one,Cal.mass_tail f.le]
    exact mul_le_mul_of_nonneg_left (sub_le_self _ (survival_pos _).le) (phi_pos _).le

theorem past (h : Zone j) : top (back j 2.54) ≤ 1.485 * Shape.mass j.S j.T := by
    have e : j.S < j.T := sub_pos.mp (zone_past h)
    have a : 0 < j.S := by linarith only [h.start]
    let r := 25/(23*j.S)
    have v : Scale j.S j.T r :=
        ⟨a,e,(mul_div_cancel₀ (25:ℝ) (by positivity : 23*j.S ≠ 0)).symm.le⟩
    have d : 0 ≤ j.D-2.54 := by linarith only [h.here.distance.1]
    have b : r*(j.D-2.54) ≤ 15/46 := by
        unfold r
        rw [div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
        linarith only [h.here.distance.2]
    have o : r*(j.D-2.54) < 1 := by linarith
    simp only [top,back,width,max_eq_left d]
    rw [integrate e (fun x => Real.exp ((j.D-2.54)*x))]
    refine (v.generating d o).trans ?_
    rw [div_le_iff₀ (sub_pos.mpr o)]
    have g : 0 ≤ Shape.mass j.S j.T := (source_Ioo e).le
    linarith only [g,mul_le_mul_of_nonneg_left b g]

theorem current (h : Zone j) : 0.92 * survival j.T ≤ bottom (here j 2.54) := by
    have e : j.T < j.V := sub_pos.mp (zone_here h)
    have a : Scale j.T j.V 0.027 :=
        ⟨by linarith only [h.level],e,by linarith only [h.level]⟩
    have b : survival j.V ≤ 0.001 * survival j.T := by
        apply (div_le_iff₀ (survival_pos _)).mp
        apply h.probability.trans
        rw [Real.exp_neg,← one_div,div_le_iff₀ (Real.exp_pos _)]
        have z := Real.sum_le_exp_of_nonneg (by norm_num : (0:ℝ) ≤ 13.9) 5
        norm_num [Finset.sum_range_succ,Nat.factorial] at z
        linarith only [z]
    let f (x : ℝ) := (-(2.54:ℝ))*x-x^2/2
    have v : IntegrableOn (inc j.T) (Ioo j.T j.V) source :=
        (Continuous.integrableOn_Icc (μ := source) (by unfold inc; fun_prop)).mono_set
            Ioo_subset_Icc_self
    have w : IntegrableOn (fun x => inc j.T x^2) (Ioo j.T j.V) source :=
        (Continuous.integrableOn_Icc (μ := source) (by unfold inc; fun_prop)).mono_set
            Ioo_subset_Icc_self
    have u : IntegrableOn (fun x => f (inc j.T x)) (Ioo j.T j.V) source :=
        (v.const_mul _).sub (w.div_const _)
    have i := (integrable_const (1:ℝ) (μ := source)).integrableOn (s := Ioo j.T j.V)
    simp only [bottom,here,length]
    rw [integrate e (fun x => Real.exp (min 0 (f x)))]
    refine le_trans (b := ∫ x in Ioo j.T j.V, f (inc j.T x)+1 ∂source) ?_
        (setIntegral_mono_on (u.add i) ?_ measurableSet_Ioo ?_)
    · rw [integral_add u i,setIntegral_const,smul_eq_mul,mul_one]
      have r : ∫ x in Ioo j.T j.V, f (inc j.T x) ∂source =
              -2.54*(∫ x in Ioo j.T j.V, inc j.T x ∂source) -
                  (∫ x in Ioo j.T j.V, inc j.T x^2 ∂source)/2 := by
          unfold f
          rw [integral_sub (v.const_mul _) (w.div_const _),integral_const_mul,integral_div]
      rw [r]
      change _ ≤ _ + Shape.mass j.T j.V
      linarith only [a.mean,a.second,Cal.mass_tail e.le,b,survival_pos j.T]
    · apply Continuous.integrableOn_Icc _ |>.mono_set Ioo_subset_Icc_self
      unfold f inc
      fun_prop
    intro x hx
    have q : 0 ≤ inc j.T x := div_nonneg (sub_nonneg.mpr hx.1.le) (by norm_num)
    have k : f (inc j.T x) ≤ 0 := by
        unfold f
        linarith only [q,sq_nonneg (inc j.T x)]
    rw [min_eq_right k]
    exact Real.add_one_le_exp _

theorem start_price (h : Zone j) :
        phi (j.D-2.54)*top (back j 2.54) ≤ phi (-2.54)*bottom (here j 2.54) := by
    have m : Real.exp ((2.54-j.c)*j.D) ≤ 0.605 := by
        have i : (2.54-j.c)*j.D ≤ -0.504 := by
            linarith only [mul_le_mul
                (show 0.06 ≤ j.c-2.54 by linarith only [h.here.cross.1])
                h.here.distance.1 (by norm_num) (by linarith only [h.here.cross.1])]
        apply (Real.exp_le_exp.mpr i).trans
        rw [Real.exp_neg,← one_div,div_le_iff₀ (Real.exp_pos _)]
        have z := Real.sum_le_exp_of_nonneg (by norm_num : (0:ℝ) ≤ 0.504) 6
        norm_num [Finset.sum_range_succ,Nat.factorial] at z
        linarith only [z]
    refine (mul_le_mul_of_nonneg_left (past h) (phi_pos _).le).trans ?_
    rw [mul_left_comm,balance h]
    have i := mul_pos (phi_pos (-2.54)) (survival_pos j.T)
    linarith only [mul_le_mul_of_nonneg_left m i.le,i,
        mul_le_mul_of_nonneg_left (current h) (phi_pos (-2.54)).le]

end Brackets

theorem brackets : Brackets :=
    ⟨fun _ => Brackets.start_price,fun _ => Brackets.finish,fun _ => Brackets.margin⟩

end Lateral.Ribbon

namespace Lateral.RowProof

open Ribbon Distant Distance Occupied

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ} {i : Bool}
variable {d t x y z u v w c e : ℝ}
variable {A B : Pairing} {j k : Triple} {g f : ℝ → ℝ}

variable (h : Paired p a q b d)

/-! Changing orientation transports the mapped coordinate too.
All signed differences are then taken on this ordered pair. -/

include h

theorem reverse : Paired q b p a d := by
    refine ⟨h.toPair.flip,?_,?_,?_,?_⟩
    · rw [abs_sub_comm]
      exact h.core.phase
    · unfold endDiff
      rw [abs_sub_comm,abs_sub_comm (b.h true)]
      exact h.core.ends
    · intro l j
      rw [abs_sub_comm]
      exact h.core.inner.1 l j
    intro l j x y u v e
    rw [abs_sub_comm,e]
    exact h.core.inner.2 l j y x v u e.symm

theorem ordered (s : Tests) (m : ChangeCells)
        (c : |(cost p).toReal-(cost q).toReal| ≤ 0.01*d)
        (l : Bool) (n : ℕ) (i : x ∈ Icc 0 (a.len l n)) (k : x ∈ Icc 0 (b.len l n)) :
        let j := band p a l n
        let r := band q b l n
        let t := Distance.scale d n
        Nonempty (Secants (Delta t j.b r.b) (Delta t j.T r.T) x
            (|displacement p a l n x-displacement q b l n x|/t)) := by
    intro j r t
    obtain ⟨a₀,A⟩ := spotlight h.one brackets l n
    obtain ⟨b₀,B⟩ := spotlight h.two brackets l n
    have H := at_point h s A B i k
    have T := tie_at h.one h.two h.pos (h.all m c l n)
    obtain ⟨e,w,y⟩ := T.bound
    refine assemble H s (spot_eq h.one brackets A) (spot_eq h.two brackets B)
        (Delta t j.b r.b) (Delta t j.B r.B) (tilt j r) e ?_ ?_ ?_ T.shift w y
    · have z : 0 < t := Distance.scale_pos h.pos n
      rw [Delta,abs_div,abs_of_pos z,div_le_iff₀ z]
      simp only [decide_eq_true_eq]
      exact (past_rates h l n).1
    · change Delta t j.D r.D = Delta t j.b r.b-Delta t j.B r.B
      unfold Delta Triple.D
      ring
    rw [at_zero h.one,at_zero h.two]
    change Delta t (0.08*j.h) (0.08*r.h) = 0.08*(Delta t j.b r.b-Delta t j.T r.T)
    unfold Delta Triple.h
    ring

end Lateral.RowProof

end

end Witsenhausen.Anchor
