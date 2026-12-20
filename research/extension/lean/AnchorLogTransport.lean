import AnchorPriceTests

/-! Propagate the joint test to every point of the comparison path.
The normalized force ratio keeps its attenuation factor. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

def nearGap (A B : Pairing) := min A.atPoint.D B.atPoint.D

def allowed (A B : Pairing) (u : ℝ) := u ∈ Icc 0 (0.107*nearGap A B)

theorem Ray.min_gap (h : Ray i A B t) : 8.4 ≤ nearGap A B :=
    le_min h.finish.domain.lower h.begin.domain.lower

theorem Ray.lower (h : Ray i A B t) (e : z ∈ Icc 0 t) :
        nearGap A B ≤ (A.slide B t z).atPoint.D := by
    obtain ⟨m,n⟩ := cast_coeff h.pos e
    change nearGap A B ≤ cast _ _ _ _
    rw [cast_eq]
    refine le_trans (le_of_eq ?_) (add_le_add
        (mul_le_mul_of_nonneg_left (min_le_left _ B.atPoint.D) m)
        (mul_le_mul_of_nonneg_left (min_le_right A.atPoint.D _) n))
    unfold nearGap
    ring

theorem Ray.zero (h : Ray i A B t) : allowed A B 0 :=
    ⟨le_rfl,by linarith only [h.min_gap]⟩

theorem Ray.price_bounds (h : Ray i A B t) (r : AdjacentCells) (k : allowed A B u)
        (e : z ∈ Icc 0 t) :
        let F := A.slide B t z
        let V := A.step B t
        PriceBounds F.atPoint.D F.atPoint.c V.atPoint.D V.atPoint.c u
            (packetOf F u) (rateOf F V u) := by
    have m := (h.fit e).domain
    obtain ⟨a,b⟩ := Nearby.from_ray h e
    exact Nearby.priced r m.lower m.angle
        ⟨k.1,k.2.trans (mul_le_mul_of_nonneg_left (h.lower e) (by norm_num))⟩
        a b (sampled (h.fit e) h.speed profileCells)

def amount (A : Pairing) := (packetOf A 0).j
def amountRate (A V : Pairing) := (rateOf A V 0).j
def omega (A : Pairing) := (packetOf A 0).omega
def fraction (A : Pairing) (u : ℝ) := (packetOf A u).ratio A.atPoint.c u

theorem Ray.posJ (h : Ray i A B t) (r : AdjacentCells) (z : ℝ) (e : z ∈ Icc 0 t) :
        0 < amount (A.slide B t z) :=
    lt_of_lt_of_le (by norm_num) (h.price_bounds r h.zero e).weight.1

theorem Ray.logJ (h : Ray i A B t) (r : AdjacentCells) :
        Varies t (fun z => Real.log (amount (A.slide B t z)))
            (fun z => amountRate (A.slide B t z) (A.step B t)/amount (A.slide B t z)) :=
    (h.columns profileCells 0).2.1.integral.log (h.posJ r)

theorem Ray.omega (h : Ray i A B t) (r : AdjacentCells) :
        Varies t (fun z => Ribbon.omega (A.slide B t z))
            (fun z => (packetOf (A.slide B t z) 0).domega
                (rateOf (A.slide B t z) (A.step B t) 0)) := by
    have x := h.columns profileCells 0
    exact x.1.integral.div x.2.1.integral (h.posJ r)

theorem atten_moves (A B : Pairing) (t u : ℝ) :
        Varies t (fun z => atten (A.slide B t z).atPoint.c u)
            (fun z => atten (A.slide B t z).atPoint.c u*(-(A.step B t).atPoint.c*u)) := by
    refine ⟨?_,fun z _ => ?_⟩
    · exact (((ray_angle A B t).neg.mul continuous_const).sub continuous_const).rexp.continuousOn
    exact (((cast_deriv t A.atPoint.c B.atPoint.c z).neg.mul_const u).sub_const (u^2/2)).exp

theorem Ray.ratio (h : Ray i A B t) (r : AdjacentCells) (u : ℝ) :
        Varies t (fun z => Ribbon.fraction (A.slide B t z) u)
            (fun z => (packetOf (A.slide B t z) u).dratio
                (rateOf (A.slide B t z) (A.step B t) u)
                (A.slide B t z).atPoint.c (A.step B t).atPoint.c u) := by
    have x := h.columns profileCells u
    exact (atten_moves A B t u).mul (x.2.2.integral.div x.2.1.integral (h.posJ r))

end Lateral.Ribbon

namespace Lateral.Ribbon

/-! The geometric interpolation defines the logarithmic mean even
on the diagonal. Its order and scaling follow pointwise under the integral. -/

def blend (x y s : ℝ) := Real.exp (s*Real.log x+(1-s)*Real.log y)

def logMean (x y : ℝ) := ∫ s in (0:ℝ)..1, blend x y s

variable {x y a b r : ℝ}

theorem blend_cont (x y : ℝ) : Continuous (blend x y) := by unfold blend; fun_prop

theorem logMean_diag (h : 0 < x) : logMean x x = x := by
    have k : blend x x = fun _ => x := by
        funext s
        rw [blend,show s*Real.log x+(1-s)*Real.log x = Real.log x by ring,Real.exp_log h]
    rw [logMean,k,intervalIntegral.integral_const,sub_zero,one_smul]

theorem logMean_order (h : 0 < x) (k : 0 < y) (u : x ≤ a) (v : y ≤ b) :
        logMean x y ≤ logMean a b := by
    refine intervalIntegral.integral_mono_on zero_le_one ((blend_cont _ _).intervalIntegrable _ _)
        ((blend_cont _ _).intervalIntegrable _ _) ?_
    intro s e
    exact Real.exp_le_exp.mpr (add_le_add (mul_le_mul_of_nonneg_left
        (Real.log_le_log h u) e.1) (mul_le_mul_of_nonneg_left (Real.log_le_log k v)
            (sub_nonneg.mpr e.2)))

theorem logMean_min (h : 0 < x) (k : 0 < y) : min x y ≤ logMean x y :=
    (logMean_diag (lt_min h k)).symm.trans_le
        (logMean_order (lt_min h k) (lt_min h k) (min_le_left _ _) (min_le_right _ _))

theorem logMean_pos (h : 0 < x) (k : 0 < y) : 0 < logMean x y :=
    (lt_min h k).trans_le (logMean_min h k)

theorem logMean_scale (p : 0 < r) (h : 0 < x) (k : 0 < y) :
        logMean (r*x) (r*y) = r*logMean x y := by
    rw [logMean,logMean,← intervalIntegral.integral_const_mul]
    congr 1
    funext s
    rw [blend,blend,Real.log_mul p.ne' h.ne',Real.log_mul p.ne' k.ne',
        show s*(Real.log r+Real.log x)+(1-s)*(Real.log r+Real.log y) =
            Real.log r+(s*Real.log x+(1-s)*Real.log y) by ring,Real.exp_add,Real.exp_log p]

theorem logMean_diff (h : 0 < x) (k : 0 < y) :
        Real.log x-Real.log y = (x-y)/logMean x y := by
    have d (s : ℝ) : HasDerivAt (blend x y) ((Real.log x-Real.log y)*blend x y s) s := by
        apply ((((hasDerivAt_id' s).mul_const (Real.log x)).add
            (((hasDerivAt_id' s).const_sub 1).mul_const (Real.log y))).exp).congr_deriv
        simp only [blend,Pi.add_apply]
        ring
    rw [eq_div_iff (logMean_pos h k).ne',logMean,← intervalIntegral.integral_const_mul,
        intervalIntegral.integral_eq_sub_of_hasDerivAt (fun s _ => d s)
            (((blend_cont x y).intervalIntegrable _ _).const_mul _)]
    simp [blend,Real.exp_log h,Real.exp_log k]

theorem log_delta (h : 0 < x) (k : 0 < y) (t : ℝ) :
        Delta t (Real.log x) (Real.log y) = Delta t x y/logMean x y := by
    rw [Delta,Delta,logMean_diff h k,div_right_comm]

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

/-! Integrating the partial log-price estimates with the correct
reciprocal-gap weight. The coefficient signs may vary in a row. -/

def coeff (a b x : ℝ) := if 0 ≤ x then a else b

theorem coeff_mem {a b : ℝ} (h : a ≤ b) (x : ℝ) :
        coeff a b x ∈ Icc a b ∧ coeff b a x ∈ Icc a b := by
    unfold coeff
    split <;> exact ⟨by simp [h],by simp [h]⟩

theorem coeff_min {a b : ℝ} (e : a ≤ b) (x : ℝ) :
        min (a*x) (b*x) = coeff a b x*x := by
    unfold coeff
    split
    · next w => exact min_eq_left (mul_le_mul_of_nonneg_right e w)
    next w => exact min_eq_right (mul_le_mul_of_nonpos_right e (not_le.mp w).le)

theorem coeff_max {a b : ℝ} (e : a ≤ b) (x : ℝ) :
        max (a*x) (b*x) = coeff b a x*x := by
    unfold coeff
    split
    · next w => exact max_eq_right (mul_le_mul_of_nonneg_right e w)
    next w => exact max_eq_left (mul_le_mul_of_nonpos_right e (not_le.mp w).le)

theorem coeff_div (a b x : ℝ) (e : 0 < d) : coeff a b (x/d) = coeff a b x := by
    simp only [coeff,le_div_iff₀ e,zero_mul]

theorem Ray.log_weight (h : Ray i A B t) (r : AdjacentCells) (eD : ℝ) :
        let D := logMean A.atPoint.D B.atPoint.D
        let R := (A.step B t).atPoint.D
        ∃ z ∈ Ioo 0 t, Delta t (Real.log (amount A)) (Real.log (amount B))-eD*(R/D) =
            amountRate (A.slide B t z) (A.step B t)/amount (A.slide B t z) -
            eD*(R/(A.slide B t z).atPoint.D) := by
    have u := (ray_distance A B t).log (fun _ e => (h.fit e).domain.pos.1)
    obtain ⟨z,e,k⟩ := ((h.logJ r).sub (u.scale eD)).mvt h.pos
    refine ⟨z,e,?_⟩
    rw [Pairing.begin,Pairing.end _ _ h.pos] at k
    have w := log_delta h.finish.domain.pos.1 h.begin.domain.pos.1 t
    rw [← k]
    rw [show (A.step B t).atPoint.D = Delta t A.atPoint.D B.atPoint.D from rfl,← w]
    unfold Delta
    ring

theorem Ray.log_range (h : Ray i A B t) (r : AdjacentCells) :
        let D := logMean A.atPoint.D B.atPoint.D
        let R := (A.step B t).atPoint.D
        let C := (A.step B t).atPoint.c
        Delta t (Real.log (amount A)) (Real.log (amount B)) ∈
            Icc (logLow C R D-logCap (nearGap A B) C)
                (logHigh C R D+logCap (nearGap A B) C) := by
    intro D R C
    have p : 0 < D := logMean_pos h.finish.domain.pos.1 h.begin.domain.pos.1
    have q : 0 < nearGap A B := lt_of_lt_of_le (by norm_num) h.min_gap
    have m (z : ℝ) (e : z ∈ Ioo 0 t) :
            logCap (A.slide B t z).atPoint.D C ≤ logCap (nearGap A B) C :=
        div_le_div_of_nonneg_left (by positivity) (by positivity)
            (pow_le_pow_left₀ q.le (h.lower (Ioo_subset_Icc_self e)) 2)
    constructor
    · obtain ⟨z,e,k⟩ := h.log_weight r (coeff (-0.01) 0.47 R)
      have w := (h.price_bounds r h.zero (Ioo_subset_Icc_self e)).log.1
      have i := (h.fit (Ioo_subset_Icc_self e)).domain.pos.1
      rw [logLow,coeff_min (by norm_num : (-0.01:ℝ) ≤ 0.47),coeff_div _ _ _ i] at w
      rw [logLow,coeff_min (by norm_num : (-0.01:ℝ) ≤ 0.47),coeff_div _ _ _ p]
      simp only [amountRate,amount] at k
      unfold amount
      linarith only [w,k,m z e]
    obtain ⟨z,e,k⟩ := h.log_weight r (coeff 0.47 (-0.01) R)
    have w := (h.price_bounds r h.zero (Ioo_subset_Icc_self e)).log.2
    have i := (h.fit (Ioo_subset_Icc_self e)).domain.pos.1
    rw [logHigh,coeff_max (by norm_num : (-0.01:ℝ) ≤ 0.47),coeff_div _ _ _ i] at w
    rw [logHigh,coeff_max (by norm_num : (-0.01:ℝ) ≤ 0.47),coeff_div _ _ _ p]
    simp only [amountRate,amount] at k
    unfold amount
    linarith only [w,k,m z e]

/-! An interval of log increments is the image of the scalar box.
All error coefficients come from the same convex interpolation. -/

theorem mix_hit {a b x : ℝ} (h : x ∈ Icc a b) :
        ∃ z ∈ Icc (0:ℝ) 1, Panel.mix a b z = x := by
    rcases (h.1.trans h.2).eq_or_lt with r|r
    · exact ⟨0,left_mem_Icc.mpr zero_le_one,by
          rw [Panel.mix,mul_zero,add_zero]
          exact le_antisymm h.1 (h.2.trans r.ge)⟩
    exact Panel.mix_cover r h

theorem mix_box {a b x y : ℝ} (e : z ∈ Icc 0 1) (h : x ∈ Icc a b) (k : y ∈ Icc a b) :
        Panel.mix x y z ∈ Icc a b := by
    rw [Occupied.mix_alt]
    have i := sub_nonneg.mpr e.2
    constructor
    · linarith only [mul_le_mul_of_nonneg_left h.1 i,mul_le_mul_of_nonneg_left k.1 e.1]
    linarith only [mul_le_mul_of_nonneg_left h.2 i,mul_le_mul_of_nonneg_left k.2 e.1]

structure LogErrors (J C R D H : ℝ) where
    ec : ℝ
    eD : ℝ
    em : ℝ
    c : ec ∈ Icc (-0.07:ℝ) 0.03
    d : eD ∈ Icc (-0.01:ℝ) 0.47
    m : |em| ≤ H
    eq : J = ec*C+eD*R/D+em

theorem log_errors {J C R D H : ℝ} (h : 0 ≤ H)
        (u : J ∈ Icc (logLow C R D-H) (logHigh C R D+H)) :
        Nonempty (LogErrors J C R D H) := by
    have a : (-0.07:ℝ) ≤ 0.03 := by norm_num
    have b : (-0.01:ℝ) ≤ 0.47 := by norm_num
    rw [logLow,logHigh,coeff_min a,coeff_max a,coeff_min b,coeff_max b] at u
    obtain ⟨z,e,w⟩ := mix_hit u
    have x := coeff_mem a C
    have y := coeff_mem b (R/D)
    have m : -H ≤ H := neg_le_self h
    refine ⟨⟨_,_,Panel.mix (-H) H z,mix_box e x.1 x.2,mix_box e y.1 y.2,
        abs_le.mpr (mix_box e (left_mem_Icc.mpr m) (right_mem_Icc.mpr m)),?_⟩⟩
    rw [← w]
    unfold Panel.mix
    ring

theorem Ray.errors (h : Ray i A B t) (r : AdjacentCells) :
        let D := logMean A.atPoint.D B.atPoint.D
        let v := (A.step B t).atPoint
        Nonempty (LogErrors (Delta t (Real.log (amount A)) (Real.log (amount B)))
            v.c v.D D (logCap (nearGap A B) v.c)) :=
    log_errors (by unfold logCap; positivity) (h.log_range r)

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

open Tail

/-! Convert the price-ratio derivatives to the two secants used by
the risk and shape rows. The spacing here is the smaller of the two. -/

theorem profile_scale {D C : ℝ} (a : 8.4 ≤ d) (b : d ≤ D) :
        |C| ≤ |d*C|/8.4 ∧ 0.75+0.07*|C| ≤ profiles (d*C) ∧ 0 < D := by
    have p : 0 < d := by linarith only [a]
    unfold profiles
    rw [abs_mul,abs_of_pos p]
    have h := mul_le_mul_of_nonneg_right a (abs_nonneg C)
    have w : |C| ≤ d*|C|/8.4 := (le_div_iff₀ (by norm_num : (0:ℝ) < 8.4)).mpr
        (by linarith only [h])
    rw [mul_div_assoc 0.07]
    exact ⟨w,by linarith only [w],p.trans_le b⟩

theorem omega_le {D C R : ℝ} (a : 8.4 ≤ d) (b : d ≤ D) (u : |R| ≤ 25/24) :
        omegaCap D R C ≤
            0.17*|d*C|/8.4+0.19*(25/24)/8.4+4.4*profiles (d*C)/8.4^2 := by
    obtain ⟨x,y,z⟩ := profile_scale (C := C) a b
    have p := a.trans b
    rw [omegaCap,mul_div_assoc 0.17]
    gcongr
    unfold profiles
    positivity

theorem ratio_le {D C R P : ℝ} (a : 8.4 ≤ d) (b : d ≤ D) (u : |R| ≤ 25/24)
        (e : P ≤ 0.04417*d) :
        P*ratioCap D R C ≤ strength (d*C) := by
    obtain ⟨_,y,z⟩ := profile_scale (C := C) a b
    have p : 0 < d := by linarith only [a]
    have j : 0 ≤ ratioCap D R C := by unfold ratioCap; positivity
    refine (mul_le_mul_of_nonneg_right e j).trans ?_
    have w : ratioCap D R C ≤ ratioCap d R C := by unfold ratioCap; gcongr
    refine (mul_le_mul_of_nonneg_left w (by positivity)).trans ?_
    rw [ratioCap,strength,abs_mul,abs_of_pos p]
    rw [show 0.04417*d*(1.27*|C|+1.91*|R|/d+10.32*(0.75+0.07*|C|)/d^2) =
        0.04417*(1.27*(d*|C|)+1.91*|R|+10.32*(0.75+0.07*|C|)/d) by field_simp]
    gcongr
    unfold profiles
    positivity

theorem Ray.omega_secant (h : Ray i A B t) (r : AdjacentCells) :
        let x := nearGap A B*(A.step B t).atPoint.c
        |Delta t (Ribbon.omega A) (Ribbon.omega B)| ≤
            0.17*|x|/8.4+0.19*(25/24)/8.4+4.4*profiles x/8.4^2 := by
    obtain ⟨z,e,u⟩ := (h.omega r).mvt h.pos
    rw [Pairing.begin,Pairing.end A B h.pos] at u
    rw [u]
    exact (h.price_bounds r h.zero (Ioo_subset_Icc_self e)).move.trans
        (omega_le h.min_gap (h.lower (Ioo_subset_Icc_self e)) h.speed.rates.speed)

theorem Ray.ratio_secant (h : Ray i A B t) (r : AdjacentCells) (k : allowed A B u)
        {P : ℝ} (a : 0 ≤ P) (b : P ≤ 0.04417*nearGap A B) :
        P*|Delta t (fraction A u) (fraction B u)| ≤
            strength (nearGap A B*(A.step B t).atPoint.c)*min u 0.21 := by
    obtain ⟨z,e,w⟩ := (h.ratio r u).mvt h.pos
    rw [Pairing.begin,Pairing.end A B h.pos] at w
    rw [w]
    have y := Ioo_subset_Icc_self e
    refine (mul_le_mul_of_nonneg_left (h.price_bounds r k y).drift a).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right
        (ratio_le h.min_gap (h.lower y) h.speed.rates.speed b) (le_min k.1 (by norm_num))

end Lateral.Ribbon

end

end Witsenhausen.Anchor
