import AnchorHalfCost

/-! Telescoping of adjacent integrals under an arbitrary simultaneous
motion of the interior cuts. The source measure has no atoms. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

abbrev Cuts (n : ℕ) := Fin n → ℝ
abbrev Slot (n : ℕ) := Fin (n+1)

def start (T : Cuts n) := Fin.cons (α := fun _ => ℝ) 0 T
def stop (T : Cuts n) (R : ℝ) := Fin.snoc (α := fun _ => ℝ) T R
def part (T : Cuts n) (R : ℝ) (i : Slot n) := Ioo (start T i) (stop T R i)
def valid (T : Cuts n) (R : ℝ) := ∀ i : Slot n, start T i < stop T R i

variable {T V : Cuts n}

theorem primitive (f : ℝ → ℝ) (a b : ℝ) (i : IntervalIntegrable f source 0 a)
        (k : IntervalIntegrable f source 0 b) :
        (∫ x in a..b, f x ∂source) =
            (∫ x in (0:ℝ)..b, f x ∂source) - ∫ x in (0:ℝ)..a, f x ∂source := by
    rw [← intervalIntegral.integral_add_adjacent_intervals i (i.symm.trans k),add_sub_cancel_left]

theorem parts (e : valid T R) (f : Slot n → ℝ → ℝ)
        (c : ∀ i x, IntervalIntegrable (f i) source 0 x) :
        (∑ i, ∫ x in part T R i, f i x ∂source) =
        (∫ x in (0:ℝ)..R, f (Fin.last n) x ∂source) +
        ∑ j : Fin n, ((∫ x in (0:ℝ)..T j, f j.castSucc x ∂source) -
            ∫ x in (0:ℝ)..T j, f j.succ x ∂source) := by
    have k (i : Slot n) : (∫ x in part T R i, f i x ∂source) =
            (∫ x in (0:ℝ)..stop T R i, f i x ∂source) -
            ∫ x in (0:ℝ)..start T i, f i x ∂source := by
        rw [part,source_inside,← intervalIntegral.integral_of_le (e i).le,
            primitive _ _ _ (c i _) (c i _)]
    simp only [k,Finset.sum_sub_distrib,stop,start]
    rw [Fin.sum_univ_castSucc,Fin.sum_univ_succ (fun i =>
        ∫ x in (0:ℝ)..Fin.cons (α := fun _ => ℝ) 0 T i, f i x ∂source)]
    simp only [Fin.snoc_castSucc,Fin.cons_zero,Fin.cons_succ,Fin.snoc_last,
        intervalIntegral.integral_same,zero_add]
    ring

theorem cut_up (d : 0 < R) (e : valid T R) {f : ℝ → ℝ} (k : Integrable f source) :
        (∫ x in Ioo 0 R, f x ∂source) = ∑ i, ∫ x in part T R i, f x ∂source := by
    rw [parts e (fun _ => f) (fun _ _ => k.intervalIntegrable),source_inside,
        intervalIntegral.integral_of_le d.le]
    simp

theorem shift (e : valid T R) (k : valid V R) (f : Slot n → ℝ → ℝ)
        (c : ∀ i, Continuous (f i)) :
        (∑ i, ∫ x in part T R i, f i x ∂source) =
        (∑ i, ∫ x in part V R i, f i x ∂source) +
        ∑ j : Fin n, ∫ x in V j..T j, (f j.castSucc x - f j.succ x) ∂source := by
    have w (i : Slot n) (a b : ℝ) := (c i).intervalIntegrable (μ := source) a b
    rw [parts e f (fun i => w i 0),parts k f (fun i => w i 0),add_assoc,add_right_inj,
        ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [intervalIntegral.integral_sub (w _ _ _) (w _ _ _),
        primitive _ (V j) (T j) (w _ _ _) (w _ _ _),
        primitive _ (V j) (T j) (w _ _ _) (w _ _ _)]
    ring

end Frozen

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

open Cal
open scoped Interval

variable {f : ℝ → ℝ} {c H t T : ℝ}

/-! An oriented second-order debit in source probability. The endpoint
density reappears only when converting back to physical distance. -/

theorem integral_grad (k : Continuous f) (t x : ℝ) :
        HasDerivAt (fun y => ∫ z in t..y, f z ∂source) (sourcePDF x*f x) x := by
    have w := sourcePDF_cont.mul k
    simp_rw [density_form]
    exact intervalIntegral.integral_hasDerivAt_right (w.intervalIntegrable _ _)
        (w.stronglyMeasurableAtFilter _ _) w.continuousAt

theorem prob_grad (t x : ℝ) : HasDerivAt (dq t) (sourcePDF x) x :=
    (F_deriv _).sub_const _

theorem prob_bound
        (w : ∀ z ∈ [[t,T]], |f z| ≤ H) :
        |∫ z in t..T, f z ∂source| ≤ H*|dq t T| := by
    obtain ⟨y,j,p⟩ := density_secant t T
    rw [p,abs_mul,abs_of_pos (sourcePDF_pos _)]
    have bound (a b : ℝ) (h : a ≤ b) (e : [[a,b]] = [[t,T]]) :
            |∫ z in a..b, f z ∂source| ≤ H*dq a b := by
        rw [density_form,dq,← prob_integral,← intervalIntegral.integral_const_mul]
        have m : ∀ᵐ z : ℝ, z ∈ Ioc a b → ‖sourcePDF z*f z‖ ≤ H*sourcePDF z := by
            filter_upwards with z hz
            rw [Real.norm_eq_abs,abs_mul,abs_of_pos (sourcePDF_pos _),mul_comm]
            exact mul_le_mul_of_nonneg_right (w z (by
                rw [← e,uIcc_of_le h]; exact Ioc_subset_Icc_self hz)) (sourcePDF_pos _).le
        exact intervalIntegral.norm_integral_le_of_norm_le h m
            ((continuous_const.mul sourcePDF_cont).intervalIntegrable _ _)
    rcases le_total t T with a|a
    · rw [abs_of_nonneg (sub_nonneg.mpr a),← p]
      exact bound _ _ a rfl
    rw [intervalIntegral.integral_symm,abs_neg,abs_of_nonpos (sub_nonpos.mpr a),
        mul_neg,← p]
    rw [show -dq t T = dq T t by unfold dq; ring]
    exact bound _ _ a (uIcc_comm _ _)

theorem slope_order (k : Differentiable ℝ f)
        (w : ∀ z ∈ [[t,T]], 2*c*sourcePDF z ≤ deriv f z)
        (u : x ∈ [[t,T]]) :
        0 ≤ (f x-f t-2*c*dq t x)*(T-t) := by
    by_cases i : x = t
    · simp [i,dq]
    have e (z : ℝ) := (k z).hasDerivAt.sub ((prob_grad t z).const_mul (2*c))
    obtain ⟨y,j,p⟩ := between e i
    rw [slope_def_field] at p
    have v := (eq_div_iff (sub_ne_zero.mpr i)).mp p
    have b : y ∈ [[t,T]] := uIcc_subset_uIcc left_mem_uIcc u j
    simp only [Pi.sub_apply,show dq t t = 0 by simp [dq],mul_zero,sub_zero] at v
    linarith only [congrArg (· * (T-t)) v,mul_nonneg (sub_nonneg.mpr (w _ b)) (same_order u)]

theorem moving_cut (k : Differentiable ℝ f) (i : |f t| ≤ 2*H)
        (w : ∀ z ∈ [[t,T]], 2*c*sourcePDF z ≤ deriv f z) :
        c*dq t T^2 - 2*H*|dq t T| ≤ ∫ z in t..T, f z ∂source := by
    let g x := (∫ z in t..x, f z ∂source) - f t*dq t x - c*dq t x^2
    have m (x : ℝ) : HasDerivAt g
            ((f x-f t-2*c*dq t x)*sourcePDF x) x := by
        apply (((integral_grad k.continuous t x).sub ((prob_grad t x).const_mul (f t))).sub
            (((prob_grad t x).pow 2).const_mul c)).congr_deriv
        norm_num
        ring
    have p : g t ≤ g T := compare_both m fun z u => by
        rw [mul_right_comm]
        exact mul_nonneg (slope_order k w u) (sourcePDF_pos _).le
    have b := (abs_mul (f t) (dq t T)).trans_le (mul_le_mul_of_nonneg_right i (abs_nonneg _))
    rw [show g t = 0 by simp [g,dq] ] at p
    unfold g at p
    linarith only [p,(abs_le.mp b).1]

theorem physical (a : 0 ≤ t) (b : 0 ≤ T) :
        sourcePDF (max t T)*|T-t| ≤ |dq t T| := by
    obtain ⟨z,e,h⟩ := density_secant t T
    rw [h,abs_mul,abs_of_pos (sourcePDF_pos _)]
    exact mul_le_mul_of_nonneg_right
        (sourcePDF_mono ((le_min a b).trans e.1) e.2) (abs_nonneg _)

end Frozen

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

open Real

/-! A scalar dual form of Cauchy–Schwarz for the Gram columns.
The zero-energy case is proved before any division. -/

theorem dual_sq {x U V : ℝ} (p : 0 ≤ V)
        (k : ∀ t : ℝ, 2*t*x-t^2*V ≤ U) : x^2 ≤ U*V := by
    rcases p.eq_or_lt with i|i
    · rw [← i,mul_zero]
      have u : x = 0 := by
          by_contra b
          have w := k ((U+1)/(2*x))
          rw [← i,mul_zero,sub_zero,show 2*((U+1)/(2*x))*x = U+1 by field_simp] at w
          linarith
      rw [u]
      norm_num
    have w := k (x/V)
    field_simp at w
    linarith only [w]

theorem test_sq {x U V : ℝ} (p : 0 ≤ U) (q : 0 ≤ V)
        (k : ∀ t : ℝ, 2*t*x-t^2*V ≤ U) : |x| ≤ √U*√V := by
    rw [← sqrt_mul p]
    exact le_sqrt_of_sq_le (by rw [sq_abs]; exact dual_sq q k)

theorem square_average {e f : ℝ → ℝ} {M : ℝ}
        (i : IntegrableOn e S source) (j : IntegrableOn f S source)
        (k : ∀ᵐ x ∂source.restrict S, f x ^ 2 ≤ e x)
        (l : (∫ x in S, e x ∂source) ≤ M) :
        |∫ x in S, f x ∂source| ≤ √(source.real S)*√M := by
    have d : 0 ≤ (∫ x in S, e x ∂source) :=
        integral_nonneg_of_ae (k.mono fun x r => (sq_nonneg (f x)).trans r)
    apply test_sq measureReal_nonneg (d.trans l)
    intro t
    apply le_trans (sub_le_sub_left (mul_le_mul_of_nonneg_left l (sq_nonneg t)) _)
    rw [← integral_const_mul,← integral_const_mul,
        ← integral_sub (j.const_mul _) (i.const_mul _)]
    have b := integral_mono_ae (μ := source.restrict S)
        ((j.const_mul (2*t)).sub (i.const_mul (t^2))) (integrable_const (1:ℝ))
        (k.mono fun x r => show 2*t*f x-t^2*e x ≤ 1 by
            linarith only [sq_nonneg (1-t*f x),mul_le_mul_of_nonneg_left r (sq_nonneg t)])
    rwa [setIntegral_const,smul_eq_mul,mul_one] at b

def coefficient (S : Set ℝ) (box : ℝ → ℝ → Prop) (E N : ℝ → ℝ → ℝ) :=
    ∫⁻ x in S, ⨆ u : {t // box x t}, ENNReal.ofReal ((N x u.val)^2/E x u.val) ∂source

theorem positive_part {μ : Measure ℝ} {f : ℝ → ℝ} (i : Integrable f μ) :
        ENNReal.ofReal (∫ x, f x ∂μ) ≤ ∫⁻ x, ENNReal.ofReal (f x) ∂μ := by
    have b : Integrable (fun x => max (f x) 0) μ := i.sup (integrable_zero _ _ _)
    refine (ENNReal.ofReal_le_ofReal (integral_mono i b (fun x => le_max_left _ _))).trans ?_
    rw [ofReal_integral_eq_lintegral_ofReal b (ae_of_all _ (fun x => le_max_right _ _))]
    simp

theorem divided {n e : ℝ} (i : 0 ≤ e) (k : e = 0 → n = 0) (t : ℝ) :
        2*t*n-t^2*e ≤ n^2/e := by
    rcases i.eq_or_lt with a|a
    · simp [a.symm,k a.symm]
    rw [le_div_iff₀ a]
    linarith only [sq_nonneg (n-t*e)]

theorem column {E N : ℝ → ℝ → ℝ} {box : ℝ → ℝ → Prop} {L : ℝ}
        (i : IntegrableOn (fun x => E x (s x)) S source)
        (j : IntegrableOn (fun x => N x (s x)) S source)
        (q : ∀ᵐ x ∂source.restrict S, box x (s x))
        (k : ∀ᵐ x ∂source.restrict S, 0 ≤ E x (s x))
        (r : ∀ᵐ x ∂source.restrict S, E x (s x) = 0 → N x (s x) = 0)
        (a : 0 ≤ L) (b : coefficient S box E N ≤ ENNReal.ofReal (L^2)) :
        |∫ x in S, N x (s x) ∂source| ≤ L*√(∫ x in S, E x (s x) ∂source) := by
    conv_rhs => lhs; rw [← sqrt_sq a]
    apply test_sq (sq_nonneg _) (integral_nonneg_of_ae k)
    intro t
    rw [← integral_const_mul,← integral_const_mul,← integral_sub (j.const_mul _) (i.const_mul _)]
    refine (ENNReal.ofReal_le_ofReal_iff (sq_nonneg _)).mp
        ((positive_part (by exact (j.const_mul _).sub (i.const_mul _))).trans
            (le_trans (lintegral_mono_ae ?_) b))
    filter_upwards [q,k,r] with x m p w
    exact (ENNReal.ofReal_le_ofReal (divided p w t)).trans
        (le_iSup (fun u : {v // box x v} => ENNReal.ofReal
            ((N x u.val)^2/E x u.val)) ⟨s x,m⟩)

end Frozen

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

/-! The retained receiver samples are quotients of explicit finite
sums of scalar integrals of the reference polynomials. -/

/-- A positive half-line model includes the polynomial's original left
and right endpoints even when only part of a band is used. -/
structure Model (n m : ℕ) where
    R : ℝ
    h : ℝ
    cuts : Cuts n
    first : ℝ
    last : ℝ
    modes : ℕ
    coeff : Slot n → Fin modes → ℝ

namespace Model

variable (P : Model n m)

def arg (i : Slot n) (x : ℝ) :=
    let l := Fin.cons (α := fun _ => ℝ) P.first P.cuts i
    let r := stop P.cuts P.last i
    2*(x-l)/(r-l)-1

def curve (i : Slot n) (x : ℝ) :=
    ∑ j, P.coeff i j * Reference.mode (P.arg i x) j

theorem smooth (i : Slot n) : Differentiable ℝ (P.curve i) := by
    unfold curve
    refine Differentiable.fun_sum fun j _ => ?_
    have b : Differentiable ℝ (P.arg i) := by unfold arg; fun_prop
    exact (((Cal.mode_smooth j).differentiable le_rfl).comp b).const_mul _

theorem cont (i : Slot n) : Continuous (P.curve i) := (P.smooth i).continuous

def referenceSum (f : Slot n → ℝ → ℝ) :=
    ∑ i, ∫ x in part P.cuts P.R i, f i x ∂source

def den (y : ℝ) := P.referenceSum (fun i x => both y (P.curve i x))
def num (y : ℝ) := P.referenceSum (fun i x => residual y 0 (P.curve i x))
def siteAt (j : Fin m) := site P.h j
def g (j : Fin m) := P.num (P.siteAt j)/P.den (P.siteAt j)

def bill (i : Slot n) (x : ℝ) := price P.h P.g x (P.curve i x)
def base := 2 * P.referenceSum P.bill

def Q (j : Fin m) (t : ℝ) := residual (P.siteAt j) (P.g j) t
def target (j : Fin m) (i : Slot n) (x : ℝ) := P.Q j (P.curve i x)

def fee (k : Fin n) (x : ℝ) := P.bill k.castSucc x - P.bill k.succ x
def swap (j : Fin m) (k : Fin n) (x : ℝ) :=
    P.target j k.castSucc x - P.target j k.succ x

theorem bill_diff (i : Slot n) : Differentiable ℝ (P.bill i) := by
    have d : Differentiable ℝ phi := fun x => (phi_deriv x).differentiableAt
    have c := P.smooth i
    unfold bill price square move
    fun_prop

theorem fee_diff (k : Fin n) : Differentiable ℝ (P.fee k) :=
    (P.bill_diff _).sub (P.bill_diff _)

theorem target_cont (j : Fin m) (i : Slot n) : Continuous (P.target j i) := by
    have c := P.cont i
    unfold target Q residual Panel.term
    fun_prop

end Model

end Frozen

namespace Frozen

/-! The two exact integer trials. The first uses the existing thirteen-band
array. The second stores only the nonnegative half and uses odd reflection. -/

def small : Model 6 (60*384) where
    R := 47.55
    h := 1/384
    cuts i := Trial.edge ⟨7+i.val,by omega⟩
    first := Trial.edge 6
    last := Trial.edge 13
    modes := 16
    coeff i j := (Trial.curves ⟨6+i.val,by omega⟩ j : ℝ) / 10^15

theorem fifth_knot : small.cuts 4 = 31.972096890738512 := by
    norm_num [small,Trial.edge,Trial.edges,Matrix.cons_val]

theorem sixth_knot : small.cuts 5 = 40.371663097874120 := by
    norm_num [small,Trial.edge,Trial.edges,Matrix.cons_val]

def knots : Fin 7 → ℤ :=
    ![32946246235182816645415760748, 99636103054499198934723907767,
        168723171208054127648972387173, 241688412390318356513284141148,
        319720968907385478925999073126, 403716631109235662545275115222,
        494400840507420157937557022706]

/-- From fifteen-band-trial.json, central polynomial first. -/
def coefficients : Slot 7 → Fin 26 → ℤ :=
    ![
        ![0, 1169793058636073308020255172, 0, -207885173508467949669485, 0,
            273854528286462519420, 0, -196680660682623759, 0, 205930444261058, 0,
            -120627259483, 0, 5276140, 0, 260349, 0, -687, 0, 1, 0, 0, 0, 0, 0, 0],
        ![65681989540596788156588969690, 1170007410599306807579340353,
            3982391877812829827336616, -183937349178561691017383, -4420902647747735098840,
            216304112112877705991, 4839589087722505188, -134032321155763203, -4720792432090016,
            177258563461300, 4041753098230, -238169652286, -3097315119, 447163882, 2764621,
            -804980, -4506, 1427, 10, -2, 0, 0, 0, 0, 0, 0],
        ![133124254055111058847703669871, 1177043036401857291346011071,
            7472460626786081252364148, -142666733343835837716747, -7052338256367528821897,
            135886979725042020994, 7442917548389283134, -79491628314237728, -9520137116745405,
            126731743265909, 15705583615152, -115897181057, -28167849046, -3769356, 49781860,
            433766, -85025, -1465, 142, 4, 0, 0, 0, 0, 0, 0],
        ![203873871020973533253357610752, 1200467052699909205101264720,
            10680196478272519473397237, -123872735989426654770591, -9481754698650189239492,
            99490960834923546910, 12298880358463500487, -10421236628857756, -20491487168865473,
            -200262653749421, 35666471185039, 881653432989, -57155698311, -2548076484,
            79398780, 6352220, -75096, -14475, -48, 31, 1, 0, 0, 0, 0, 0],
        ![279190690376863921759520087186, 1242347017867739556253503433,
            14161833399005125525111896, -130241589928961099219713, -13731161579877954895756,
            63347709359553598833, 22474496875964065345, 236286039994129325, -41312528747129809,
            -1224089451257631, 68928572527059, 4096009123014, -83429163823, -11430789832,
            -18521819, 28087717, 603688, -59799, -2763, 100, 9, 0, 0, 0, 0, 0],
        ![360057436399470947744068070793, 1298637557309332568601546366,
            18302972682888080674903252, -145706453611033752889124, -20846773578472133675878,
            -28050024509994053477, 40857414131174185904, 894936539612424564,
            -80949554564058308, -4155684786256812, 122335072358280, 14576468252430, 775535423,
            -43015449338, -1071453719, 104858964, 5981348, -177750, -23592, -36, 76, 2, 0, 0,
            0, 0],
        ![447257919574348988205615322336, 1365053720123868306828716050,
            23278413956848015036189100, -156658619080105873351813, -31772081769453145202410,
            -241457320905394615495, 72737866745324412134, 2506100342039585482,
            -152747734622550704, -12288869905416473, 157809405966079, 47193753255915,
            846033390949, -146533821740, -7626037110, 319147243, 39199723, -14060, -154605,
            -4838, 466, 34, -1, 0, 0, 0],
        ![541218426318845736607520166114, 1173939480802657946556914699,
            20113094815316329926116908, -48852397736582015890707, -21854921991674873330822,
            -369649723032729764495, 35434207826808930220, 1834947610631383934,
            -35469157160304566, -5968686814384360, -87356843759029, 14447397758359,
            726816017480, -20113908161, -2920674851, -34146140, 8201615, 388812, -13643, -1756,
            -15, 5, 0, 0, 0, 0]]

def large : Model 7 (72*608) where
    R := 57.55
    h := 1/608
    cuts i := (knots i : ℝ)/10^28
    first := -(knots 0 : ℝ)/10^28
    last := 57.55
    modes := 26
    coeff i j := (coefficients i j : ℝ)/10^28

end Frozen

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

variable {T : Cuts n} {P : Model n m}

/-! Every frozen residual sums to zero on the reference partition,
including the half-central interval. -/

theorem local_int {f : ℝ → ℝ} (k : Continuous f) (T : Cuts n) (R : ℝ) (i : Slot n) :
        IntegrableOn f (part T R i) source :=
    (k.integrableOn_Icc).mono_set Ioo_subset_Icc_self

theorem both_pos (y u : ℝ) : 0 < both y u := add_pos (phi_pos _) (phi_pos _)

theorem shift_residual (y g u : ℝ) :
        residual y g u = residual y 0 u - g * both y u := by
    simp only [residual,Panel.term,both,sub_neg_eq_add]
    ring

theorem residual_int (hs : Measurable s) (y z : ℝ) :
        Integrable (fun x => residual y z (s x)) source :=
    (Panel.term_int hs _ _).add (Panel.term_int hs.neg _ _)

theorem both_int (hs : Measurable s) (y : ℝ) :
        Integrable (fun x => both y (s x)) source := by
    simpa only [both,Pi.neg_apply,sub_neg_eq_add] using
        (kernel_integrable hs y).add (kernel_integrable hs.neg y)

namespace Model

theorem den_pos (d : valid P.cuts P.R) (y : ℝ) : 0 < P.den y := by
    unfold den referenceSum
    refine Finset.sum_pos ?_ Finset.univ_nonempty
    intro i _
    have k : Continuous (fun x => both y (P.curve i x)) := by
        have := P.cont i
        unfold both
        fun_prop
    refine (integral_pos_iff_support_of_nonneg (fun x => (both_pos _ _).le)
        (local_int k _ _ _)).mpr ?_
    rw [show support (fun x => both y (P.curve i x)) = univ from
        eq_univ_of_forall (fun _ => (both_pos _ _).ne'),Measure.restrict_apply_univ]
    exact ENNReal.toReal_pos_iff.mp (source_Ioo (d i)) |>.1

theorem balance (d : valid P.cuts P.R) (j : Fin m) :
        P.referenceSum (P.target j) = 0 := by
    let y := P.siteAt j
    have e : P.referenceSum (P.target j) = P.num y - P.g j * P.den y := by
        unfold referenceSum num den
        rw [referenceSum,referenceSum,Finset.mul_sum,← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun i _ => ?_
        have c := P.cont i
        have r : Continuous (fun x => residual y 0 (P.curve i x)) := by
            unfold residual Panel.term
            fun_prop
        have b : Continuous (fun x => both y (P.curve i x)) := by unfold both; fun_prop
        rw [← integral_const_mul,← integral_sub (local_int r _ _ _)
            ((local_int b _ _ _).const_mul _)]
        exact integral_congr_ae (ae_of_all _ fun _ => shift_residual _ _ _)
    rw [e,g,div_mul_cancel₀ _ (den_pos d y).ne',sub_self]

def priceDiff (P : Model n m) (i : Slot n) (x u : ℝ) :=
    price P.h P.g x u - P.bill i x
def change (P : Model n m) (j : Fin m) (i : Slot n) (x u : ℝ) :=
    P.Q j u - P.target j i x

theorem price_int (P : Model n m) (i : Slot n) (hs : Measurable s)
        (k : Integrable (fun x => s x^2) source) (T : Cuts n) :
        IntegrableOn (fun x => P.priceDiff i x (s x)) (part T P.R i) source :=
    (Frozen.price_int hs k P.h P.g).integrableOn.sub
        (local_int (P.bill_diff i).continuous T P.R i)

theorem change_int (P : Model n m) (j : Fin m) (i : Slot n)
        (hs : Measurable s) (T : Cuts n) :
        IntegrableOn (fun x => P.change j i x (s x)) (part T P.R i) source :=
    (residual_int hs (P.siteAt j) (P.g j)).integrableOn.sub
        (local_int (P.target_cont j i) T P.R i)

end Model

/-! Subtract the continued polynomial on the actual interval first.
One telescoping formula applies to the loss and to every posterior numerator. -/

theorem transfer (d : 0 < R) {V : Cuts n} (k : valid V R) (e : valid T R)
        {f : ℝ → ℝ} (i : Integrable f source) (r : Slot n → ℝ → ℝ)
        (c : ∀ j, Continuous (r j)) :
        (∫ x in Ioo 0 R, f x ∂source) =
        (∑ j, ∫ x in part V R j, r j x ∂source) +
        ((∑ j, ∫ x in part T R j, (f x - r j x) ∂source) +
         ∑ j : Fin n, ∫ x in V j..T j, (r j.castSucc x-r j.succ x) ∂source) := by
    have a : (∑ j, ∫ x in part T R j, (f x - r j x) ∂source) =
            (∫ x in Ioo 0 R, f x ∂source) - ∑ j, ∫ x in part T R j, r j x ∂source := by
        rw [cut_up d e i,← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl fun j _ =>
            integral_sub i.integrableOn (local_int (c j) _ _ _)
    rw [a,shift e k r c]
    ring

namespace Model

theorem reprice (d : 0 < P.R) (k : valid P.cuts P.R) (e : valid T P.R)
        (hs : Measurable s) (i : Integrable (fun x => s x^2) source) :
        (∫ x in Ioo 0 P.R, price P.h P.g x (s x) ∂source) = P.base/2 +
            ((∑ j, ∫ x in part T P.R j, P.priceDiff j x (s x) ∂source) +
            ∑ j : Fin n, ∫ x in P.cuts j..T j, P.fee j x ∂source) := by
    rw [base,mul_div_cancel_left₀ _ (by norm_num : (2:ℝ) ≠ 0)]
    exact transfer d k e (Frozen.price_int hs i _ _) P.bill (fun j =>
        (P.bill_diff j).continuous)

theorem recompute (d : 0 < P.R) (k : valid P.cuts P.R) (e : valid T P.R)
        (o : Mirrors s (Ioo (-P.R) P.R) (Ioo 0 P.R)) (j : Fin m) :
        defect (population o.measurable (source_Ioo (neg_lt_self d))) (P.siteAt j) (P.g j) =
            (∑ i, ∫ x in part T P.R i, P.change j i x (s x) ∂source) +
            ∑ i : Fin n, ∫ x in P.cuts i..T i, P.swap j i x ∂source := by
    rw [o.centered,transfer d k e (residual_int o.measurable _ _) (P.target j)
        (P.target_cont j)]
    have b := balance k j
    unfold referenceSum at b
    rw [b,zero_add]
    rfl

end Model

end Frozen

end

end Witsenhausen.Anchor
