import AnchorIndependent

/-! Gaussian hinge and exceptional-square charges for independent copies. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {T h y c : ℝ}

theorem farther (ty : T ≤ y) (f : ℝ → ℝ) :
        (∫ x in Ioi y, f x ∂law T) = (law T).real (Ioi y) * ∫ x, f x ∂law y := by
    rw [tail ty,div_mul_eq_mul_div,physical,← integral_indicator measurableSet_Ioi,integral,
        setIntegral_indicator measurableSet_Ioi,inter_eq_right.mpr (Ioi_subset_Ioi ty)]

theorem independent_bound (t : 39 < T) {f : ℝ → ℝ} (zero : f 0 = 0)
        (i : Integrable (fun z => f |z.1-z.2|) ((law T).prod (law T)))
        (p : 0 ≤ c) (one : ∀ y, 39 < y → (∫ x, f (x-y) ∂law y) ≤ c) :
        (∫ z, f |z.1-z.2| ∂(law T).prod (law T)) ≤ c := by
    let A := {z : ℝ × ℝ | z.2 < z.1}
    have m : MeasurableSet A := measurableSet_lt measurable_snd measurable_fst
    let F := A.indicator (fun z => f |z.1-z.2|)
    let G := A.indicator (fun _ => c)
    let μ := law T
    have a : Integrable F (μ.prod μ) := i.indicator m
    have b : Integrable G (μ.prod μ) := (integrable_const _).indicator m
    have d : (∫ z, F z ∂μ.prod μ) ≤ ∫ z, G z ∂μ.prod μ := by
        rw [integral_prod_symm F a,integral_prod_symm G b]
        apply integral_mono_ae a.integral_prod_right b.integral_prod_right
        filter_upwards [above T] with y u
        have e : (fun x => F (x,y)) = (Ioi y).indicator (fun x => f (x-y)) := by
            funext x
            by_cases h : y < x
            · simp [F,A,h,abs_of_pos (sub_pos.mpr h)]
            · simp [F,A,h]
        rw [e]
        change _ ≤ ∫ x, (Ioi y).indicator (fun _ => c) x ∂law T
        rw [integral_indicator measurableSet_Ioi,integral_indicator measurableSet_Ioi,
            farther u.le,setIntegral_const,smul_eq_mul]
        exact mul_le_mul_of_nonneg_left (one y (t.trans u)) measureReal_nonneg
    have e : (fun z : ℝ × ℝ => f |z.1-z.2|) = fun z => F z+F z.swap := by
        funext ⟨x,y⟩
        rcases lt_trichotomy x y with h|h|h
        · simp [F,A,h,not_lt.mpr h.le,abs_sub_comm x y]
        · simp [F,A,h,zero]
        · simp [F,A,h,not_lt.mpr h.le]
    have v := integral_mono (b.add b.swap) (integrable_const c) (by
        rintro ⟨x,y⟩
        rcases lt_trichotomy x y with h|h|h
        · simp [G,A,h,not_lt.mpr h.le]
        · simp [G,A,h,p]
        · simp [G,A,h,not_lt.mpr h.le])
    simp only [Pi.add_apply] at v
    rw [integral_add b b.swap,Moments.constant] at v
    simp only [Function.comp_def,integral_prod_swap G] at v
    have a' : Integrable (fun z => F z.swap) (μ.prod μ) := a.swap
    rw [e,integral_add a a',integral_prod_swap]
    exact (add_le_add d d).trans v

def decay (h : ℝ) := Real.exp (-39*h/25-h^2/50)
def hinge (h z : ℝ) := max (z-h) 0
def charge (h : ℝ) := 25/(39+h)*decay h

theorem decay_bound (t : 39 < y) (p : 0 ≤ h) :
        (law y).real (Ioi (y+h)) ≤ decay h := by
    apply (survival_le p y).trans
    exact Real.exp_le_exp.mpr (by nlinarith)

theorem hinge_one (p : 0 ≤ h) (t : 39 < y) :
        (∫ x, hinge h (x-y) ∂law y) ≤ charge h := by
    have e : (fun x => hinge h (x-y)) = (Ioi (y+h)).indicator (fun x => x-(y+h)) := by
        funext x
        unfold hinge
        rw [sub_sub]
        by_cases r : y+h < x
        · simp [r,max_eq_left (sub_nonneg.mpr r.le)]
        · simp [r,max_eq_right (sub_nonpos.mpr (not_lt.mp r))]
    rw [e,integral_indicator measurableSet_Ioi,farther (le_add_of_nonneg_right p),average,
        charge,mul_comm]
    exact mul_le_mul ((mean_le (show 0 < y+h by linarith)).trans (by gcongr))
        (decay_bound t p) measureReal_nonneg (by positivity)

theorem hinge_bound (t : 39 < T) (p : 0 ≤ h) :
        Integrable (fun z => hinge h |z.1-z.2|) ((law T).prod (law T)) ∧
        (∫ z, hinge h |z.1-z.2| ∂(law T).prod (law T)) ≤ charge h := by
    have i := (id_lp T).integrable (by norm_num)
    have a : Integrable (fun z => hinge h |z.1-z.2|) ((law T).prod (law T)) :=
        ((i.comp_fst _).sub (i.comp_snd _)).abs.mono' (by unfold hinge; fun_prop) (by
            filter_upwards with z
            simp only [Real.norm_eq_abs,Pi.sub_apply,id,hinge]
            rw [abs_of_nonneg (le_max_right _ _)]
            exact max_le (sub_le_self _ p) (abs_nonneg _))
    exact ⟨a,independent_bound t (by simp [hinge,p]) a (by unfold charge decay; positivity)
        (fun _ h => hinge_one p h)⟩

def rare (h : ℝ) := (Ioi h).indicator (fun z => z^2)
def premium (h : ℝ) :=
    (h^2+2*(25/39)*h+2*(25/39)^2) * Real.exp (-39*h/25)

theorem moment_cap (t : 39 < y) :
        mean y-y ≤ 25/39 ∧ raw y ≤ 2*(25/39)^2 := by
    have a := (mean_le (show 0 < y by linarith)).trans (by gcongr : 25/y ≤ 25/39)
    refine ⟨a,?_⟩
    apply le_of_mul_le_mul_left _ (show 0 < y by linarith)
    linarith [moment_bound y]

theorem offset_sq (t : 39 < y) (p : 0 ≤ h) :
        (∫ x, (x-y+h)^2 ∂law y) ≤ h^2+2*(25/39)*h+2*(25/39)^2 := by
    have i : Integrable (fun x => (x-y)^2) (law y) := moderate _ (by fun_prop)
    have j : Integrable (fun x => x-y) (law y) := moderate _ (by fun_prop)
    have k := i.add (j.mul_const (2*h))
    have e (x : ℝ) : (x-y+h)^2 = ((x-y)^2+(x-y)*(2*h)) + h^2 := by ring
    simp_rw [e]
    rw [integral_add (show Integrable (fun x => (x-y)^2+(x-y)*(2*h)) (law y) from k)
            (integrable_const _),integral_add i (j.mul_const _),integral_mul_const,
        average,Moments.constant]
    obtain ⟨a,b⟩ := moment_cap t
    unfold raw at b
    linarith [mul_le_mul_of_nonneg_right a p]

theorem rare_one (p : 0 ≤ h) (t : 39 < y) :
        (∫ x, rare h (x-y) ∂law y) ≤ premium h := by
    have e : (fun x => rare h (x-y)) =
            (Ioi (y+h)).indicator (fun x => (x-(y+h)+h)^2) := by
        funext x
        by_cases r : y+h < x
        · simp [rare,r,show h < x-y by linarith,sub_add_eq_sub_sub]
        · simp [rare,r,show ¬h < x-y by linarith]
    rw [e,integral_indicator measurableSet_Ioi,farther (le_add_of_nonneg_right p),
        premium,mul_comm]
    exact mul_le_mul (offset_sq (by linarith) p)
        ((decay_bound t p).trans (Real.exp_le_exp.mpr (sub_le_self _ (by positivity))))
        measureReal_nonneg (by positivity)

theorem rare_bound (t : 39 < T) (p : 0 ≤ h) :
        Integrable (fun z => rare h |z.1-z.2|) ((law T).prod (law T)) ∧
        (∫ z, rare h |z.1-z.2| ∂(law T).prod (law T)) ≤ premium h := by
    have i := id_lp T
    have a : Integrable (fun z => |z.1-z.2|^2) ((law T).prod (law T)) := by
        simp_rw [sq_abs]
        exact ((i.comp_fst _).sub (i.comp_snd _)).integrable_sq
    have b : Integrable (fun z => rare h |z.1-z.2|) ((law T).prod (law T)) :=
        a.indicator (measurableSet_lt measurable_const (by fun_prop))
    exact ⟨b,independent_bound t (by simp [rare]) b (by unfold premium; positivity)
        (fun _ h => rare_one p h)⟩

end Excess

end

end Witsenhausen.Anchor
