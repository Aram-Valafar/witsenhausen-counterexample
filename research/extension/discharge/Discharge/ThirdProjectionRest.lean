import Discharge.ThirdProjection
import Discharge.Radius

/-! The remaining third projection comparisons. Normalize by the source
mass above the cut. A Gaussian dual bid and a list of decision thresholds
bound the two observation integrals. The old action is priced either by
the cone or by integrating an oscillator bound with one change of slope. -/

namespace Witsenhausen.Anchor.Discharge.ThirdProjectionRest

open MeasureTheory Set Real ProjectionOuter SecondProjection ThirdProjection CrossBounds
open scoped ENNReal

noncomputable section

set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 1600000

private def avg (b : ℝ) := Excess.mean b - b

private def remnant (b x : ℝ) := move (b+x) (b+x) / survival b

private def hinge (b x : ℝ) := excessCall (b+x) / survival b

private def Old (q : Slice) (J : ℝ) :=
    ∃ (n : ℕ) (A : ℕ → ℝ), gridCheck (q.u-q.b) q.h n A ∧
        move q.b q.u + survival q.b*(q.h-J) ≤ ∑ i ∈ Finset.range n, A i * weight q.b i

variable {q : Slice} {b s z h d r k j H T : ℝ}

private theorem remnant_le {x y d z : ℝ} (hx : 5 ≤ x) (hy : x ≤ y)
        (hd : 0 ≤ d) (hz : d ≤ z) : remnant y z ≤ remnant x d := by
    apply (div_le_iff₀ (surv_pos y)).mpr
    rw [mul_comm]
    apply tail_move hx hy hd hz
    unfold remnant
    rw [mul_div_cancel₀ _ (surv_pos _).ne']

private theorem call_pos (hb : 0 < b) : 0 ≤ excessCall b := by
    rw [excessCall,sourcePDF,pdf_eq,survival_eq]
    linarith only [mul_Q_le (show 0 < b/5 by positivity)]

private theorem hinge_le {x y d : ℝ} (hx : 5 ≤ x) (hy : x ≤ y) (hd : 0 ≤ d) :
        hinge y d ≤ hinge x d := by
    have e (a : ℝ) (ha : 0 < a) : excessCall a = survival a * avg a := by
        rw [avg,mul_sub,first_moment ha.le,excessCall,mul_comm a]
    have i : 0 < x := by linarith
    have t := first_moment (show 0 ≤ x+d by positivity)
    rw [sourcePDF,pdf_eq] at t
    have u : avg (y+d) ≤ avg (x+d) :=
        moment_upper (x := x+d) (by positivity) (by linarith) (by unfold avg; linarith only [t])
    have v : 0 ≤ avg (x+d) := nonneg_of_mul_nonneg_right
        ((e (x+d) (by positivity)) ▸ call_pos (b := x+d) (by positivity) :
            0 ≤ survival (x+d)*avg (x+d)) (surv_pos _)
    rw [hinge,hinge,div_le_div_iff₀ (surv_pos y) (surv_pos x),e _ (by linarith),e _ (by linarith)]
    linarith only [mul_le_mul_of_nonneg_left u (mul_nonneg (surv_pos (y+d)).le (surv_pos x).le),
        mul_le_mul_of_nonneg_right (ratio_shift i hy hd) v]

private theorem cone_old (hb : 5 ≤ q.b) {X : ℝ} (hx : 1/64 ≤ X)
        (hp : X^2 ≤ 25*q.price) :
        let R := √(25*q.price)
        Old q (0.08*(R-(q.u-q.b))*avg q.b + remnant q.b (X-1/64) + 0.00001) := by
    intro R
    have bp : 0 < q.b := by linarith
    let n := ⌊64*R⌋₊
    have hr : X ≤ R := le_sqrt_of_sq_le hp
    have a : knot n ≤ R := by
        unfold knot n
        linarith only [Nat.floor_le (show 0 ≤ 64*R by linarith)]
    have c : R < knot n + 1/64 := by
        unfold knot n
        linarith only [Nat.lt_floor_add_one (64*R)]
    have r : R^2 = 25*q.price := sq_sqrt (by linarith only [hp,sq_nonneg X])
    obtain ⟨g,p⟩ := tilted_cone bp a r.le
    refine ⟨n,_,g,le_trans ?_ p⟩
    have t := tail_move (x := q.b) hb le_rfl
        (show 0 ≤ X-1/64 by linarith) (show X-1/64 ≤ knot n by linarith)
        (E := remnant q.b (X-1/64)) (by rw [remnant,mul_div_cancel₀ _ (surv_pos _).ne'])
    have u := pow_le_pow_left₀ (sub_nonneg.mpr a)
        (show R-knot n ≤ 1/64 by linarith) 2
    have m := first_moment bp.le
    unfold Slice.price at r
    unfold move at t ⊢
    unfold avg
    linarith only [t,mul_le_mul_of_nonneg_left u (surv_pos q.b).le,surv_pos q.b,
        congrArg (fun x => survival q.b*x) r,
        congrArg (fun x => (knot n-q.u+q.b)*x) m]

private def curvature (H d : ℝ) :=
    0.04 + (0.33493-H)*1.74^2/2 - max (0.33493-H) 0*1.74^4*d^2/24 +
        0.16*(1.74^2*d/6-1.74^4*d^3/120)

private theorem curved (t : Target 0 z h d r) (hd : d ≤ 1.375)
        (hz : 2 ≤ z) (hh : h ≤ H) :
        h + curvature H d*d^2 ≤ r + d^2/25 + 0.08*z*d := by
    have d0 := t.nonneg
    have a := t.oscillator 1.74 (by norm_num) (by linarith [Real.pi_gt_three])
    have b := cos_le_quartic (x := 1.74*d) (by positivity)
    have c := sin_le_quintic (x := 1.74*d) (by positivity)
    simp only [pe] at b c
    have e := mul_le_mul_of_nonneg_left
        (show 0.33493-H ≤ crest 1.74-h by
            rw [show (1.74:ℝ) = 87/50 by norm_num]
            linarith only [crest_late,hh]) (sub_nonneg.mpr (cos_le_one (1.74*d)))
    have f := mul_le_mul_of_nonneg_right hz
        (sub_nonneg.mpr (sin_le (by positivity : 0 ≤ 1.74*d)))
    have g : (0.33493-H)*(1.74*d)^2/2 - max (0.33493-H) 0*(1.74*d)^4/24 ≤
            (0.33493-H)*(1-cos (1.74*d)) := by
        rcases le_total 0 (0.33493-H) with y|y
        · rw [max_eq_left y]
          linarith only [mul_le_mul_of_nonneg_left b y]
        rw [max_eq_right y]
        linarith only [mul_le_mul_of_nonpos_left
            (one_sub_sq_div_two_le_cos (x := 1.74*d)) y]
    unfold curvature
    rw [div_eq_mul_inv,show (1.74:ℝ)⁻¹ = 50/87 by norm_num] at a
    linarith only [a,e,f,g,c]

private def Profile (H k j : ℝ) : Prop :=
    0 < k ∧ k ≤ 0.02 ∧ 0 ≤ j ∧ H ≤ 0.35 ∧
    2*H+0.04*1.375^2 ≤ 0.61+k*(2*2.75*3.375-2.75^2)+j ∧
    2*H+0.08*1.375^2 ≤ 0.73345+k*(2*2.75*3.375-2.75^2)+j ∧
    ∀ d ∈ Icc (0:ℝ) 1.375, ∀ x : ℝ, 0.08*x*d ≤ curvature H d*d^2+k*x^2+j

private theorem profile {v a y : ℝ}
        (param : 0 < k ∧ k ≤ 0.02 ∧ 0 ≤ j ∧ H ≤ 0.35 ∧
            2*H+0.04*1.375^2 ≤ 0.61+k*(2*2.75*3.375-2.75^2)+j ∧
            2*H+0.08*1.375^2 ≤ 0.73345+k*(2*2.75*3.375-2.75^2)+j ∧
            0.0016 ≤ k*v ∧ 0 ≤ a ∧ 0 ≤ y ∧
            v-1.5*a*y ≤ curvature H 0 ∧
            v-1.5*a*y+1.375*a ≤ curvature H 1.375 ∧ a*y^3/2 ≤ j) :
        Profile H k j := by
    obtain ⟨hk,hu,hj,hH,h₁,h₂,s,ha,hy,p,u,e⟩ := param
    refine ⟨hk,hu,hj,hH,h₁,h₂,?_⟩
    intro d hd x
    have c : v-1.5*a*y+a*d ≤ curvature H d := by
        have t := mul_nonneg hd.1 (sub_nonneg.mpr hd.2)
        unfold curvature at p u ⊢
        linarith only [mul_le_mul_of_nonneg_right p (sub_nonneg.mpr hd.2),
            mul_le_mul_of_nonneg_right u hd.1,mul_nonneg (le_max_right (0.33493-H) 0) t,
            mul_nonneg t (show 0 ≤ 1.375+d by linarith [hd.1])]
    have b : 0.08*x*d ≤ k*x^2+v*d^2 := by
        apply le_of_mul_le_mul_left _ hk
        linarith only [sq_nonneg (k*x-0.04*d),mul_le_mul_of_nonneg_right s (sq_nonneg d)]
    linarith only [b,mul_le_mul_of_nonneg_right c (sq_nonneg d),e,
        mul_nonneg ha (mul_nonneg (show 0 ≤ d+y/2 by linarith [hd.1]) (sq_nonneg (d-y)))]


private theorem supported (p : Profile H k j) (hz : s ≤ z) (hs : 2 ≤ s) (hu : s ≤ 4)
        (hh : h ≤ H) (t : Target 0 z h d r) {x : ℝ} (hx : 0 ≤ x) (xu : x ≤ 7) :
        h + 0.08*(x-z)*d ≤ r + d^2/25 + k*x^2+j+0.4*max (x-(s+1.375)) 0 := by
    obtain ⟨hk,ku,hj,hH,m,n,inner⟩ := p
    have d0 := t.nonneg
    have zd := mul_le_mul_of_nonneg_right hz d0
    let T := s+1.375
    have he : 2*k*T ≤ 0.4 := by
        unfold T
        linarith only [mul_le_mul_of_nonneg_left hu hk.le,ku]
    have tail : 0.35+0.08*(x-z)*5 ≤ 5^2/25+k*x^2+j+0.4*max (x-T) 0 := by
        unfold T
        linarith only [le_max_left (x-(s+1.375)) 0,hz,hj,mul_nonneg hk.le (sq_nonneg x)]
    rcases le_total d 5 with hd|hd
    · have mid (y : ℝ) (hy : 0 ≤ y) (yt : y ≤ T) :
            h + 0.08*(y-z)*d ≤ r + d^2/25 + k*y^2+j := by
          rcases le_total d 1.375 with w|w
          · linarith only [curved t w (hs.trans hz) hh, inner d ⟨d0,w⟩ y]
          have a : 2*k*2.75 ≤ 0.08*d := by linarith
          have b : 0.08*(y-z)*d+k*(2*2.75*3.375-2.75^2) ≤
                  0.08*1.375*d+k*y^2 := by
              unfold T at yt
              linarith only [zd,mul_le_mul_of_nonneg_right a (show 0 ≤ s+1.375-y by linarith),
                  mul_le_mul_of_nonneg_left hs hk.le,mul_nonneg hk.le (sq_nonneg (y-2.75))]
          have tr := t.binary 1 zero_le_one
          rcases le_total d 1.98 with l|l
          · linarith only [b,tr,hh,m,floor_apart d (by linarith) (by linarith),sq_nonneg (d-1.375)]
          linarith only [b,tr,hh,n,floor_long d l,sq_nonneg (d-2.75)]
      rcases le_total x T with u|u
      · exact (mid x hx u).trans (le_add_of_nonneg_right
            (mul_nonneg (by norm_num) (le_max_right _ _)))
      change _ ≤ _ + 0.4*max (x-T) 0
      rw [max_eq_left (sub_nonneg.mpr u)]
      linarith only [mid T (by unfold T; linarith) le_rfl,
          mul_le_mul_of_nonneg_right hd (sub_nonneg.mpr u),
          mul_nonneg hk.le (sub_nonneg.mpr (pow_le_pow_left₀ (by unfold T; linarith) u 2))]
    change _ ≤ _ + 0.4*max (x-T) 0
    linarith only [tail,t.risk_nn,hh,hH,sq_nonneg (d-5),
        mul_le_mul_of_nonneg_right (show x-z ≤ 5 by linarith) (sub_nonneg.mpr hd)]

private theorem ramp_sum (b : ℝ) {m n : ℕ} (h : m ≤ n) :
        ∑ i ∈ Finset.range n, max (knot i - knot m) 0 * weight b i =
        (knot n-knot m)*(∑ i ∈ Finset.range n, weight b i) -
            (knot n*survival b-excessCall b+excessCall (b+knot n)) +
            (knot m*survival b-excessCall b+excessCall (b+knot m)) := by
    have aux : (∑ i ∈ Finset.range n, max (knot m-knot i) 0 * weight b i) =
            knot m*survival b-excessCall b+excessCall (b+knot m) := by
        rw [← Finset.sum_subset (Finset.range_mono h) (by
            intro i _ hi
            have a : m ≤ i := Nat.le_of_not_gt (by simpa using hi)
            rw [max_eq_right (sub_nonpos.mpr (by unfold knot; gcongr)),zero_mul])]
        rw [← linear_sum]
        exact Finset.sum_congr rfl fun i hi => by
            have a : i < m := Finset.mem_range.mp hi
            rw [max_eq_left (sub_nonneg.mpr (by unfold knot; gcongr))]
    rw [← linear_sum,← aux,Finset.mul_sum,← Finset.sum_sub_distrib,← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rcases le_total (knot i) (knot m) with a|a
    · rw [max_eq_right (sub_nonpos.mpr a),max_eq_left (sub_nonneg.mpr a)]
      ring
    rw [max_eq_left (sub_nonneg.mpr a),max_eq_right (sub_nonpos.mpr a)]
    ring

private theorem smooth_old {l : ℕ} (hb : 5 ≤ q.b) (p : Profile H k j)
        (hs : 2 ≤ s) (hu : s ≤ 4) (hz : s ≤ q.u-q.b) (hh : q.h ≤ H)
        (hk : 0.006 ≤ k) (zu : q.u-q.b ≤ 5) (ht : knot l = s+1.375) :
        Old q (25*k*remnant q.b 0+j+0.4*hinge q.b (knot l)+remnant q.b 7) := by
    let z := q.u-q.b
    let X := knot l
    let n : ℕ := 448
    have hn : knot n = 7 := by norm_num [knot,n]
    have hl : l ≤ n := by
        have : knot l ≤ knot n := by linarith
        unfold knot at this
        have u := (div_le_div_iff_of_pos_right (by norm_num : (0:ℝ) < 64)).mp this
        exact_mod_cast u
    let c := 1-25*k
    let a := 0.08*(z-7)+14*k
    let J := (z-7)^2/25+q.h-49*k-j
    let A := fun i => c*parabola n i + a*(knot n-knot i)+J-0.4*max (knot i-X) 0
    have kp := p.1
    have cp : 0 ≤ c := by unfold c; linarith [p.2.1]
    have j0 := p.2.2.1
    have h0 := p.2.2.2.1
    have hT : X = s+1.375 := ht
    refine ⟨n,A,?_,?_⟩
    · intro i hi
      right
      intro d r t
      have b := supported p hz hs hu hh t
          (x := knot i) (by unfold knot; positivity)
          ((show knot i ≤ knot n by unfold knot; gcongr).trans hn.le)
      change A i ≤ (q.u-q.b+d-knot i)^2/25+r
      unfold A parabola c a J z
      rw [hn,hT]
      linarith only [b]
    have bp : 0 < q.b := by linarith
    have w := weights q.b n
    rw [hn,call,max_eq_right (by linarith : q.b ≤ q.b+7-1/64)] at w
    have h : excessCall (q.b+7) ≤ excessCall (q.b+7-1/64) := by
        have v := le_of_deriv_Icc (F := fun t => -excessCall t)
            (show q.b+7-1/64 ≤ q.b+7 by linarith)
            (fun t _ _ => (call_deriv t).neg) (fun t _ _ => by simpa using (surv_pos t).le)
        simpa using v
    have w' : (∑ i ∈ Finset.range n, weight q.b i) ≤ survival q.b := by
        unfold excessCall at w h
        linarith only [w,h]
    have y : J-0.4*(7-X) ≤ 0 := by
        unfold J z
        have a := pow_le_pow_left₀ (show 0 ≤ 7-(q.u-q.b) by linarith)
            (show 7-(q.u-q.b) ≤ 7-s by linarith) 2
        linarith only [a,hT,hk,j0,hh,h0,mul_nonneg (sub_nonneg.mpr hs) (sub_nonneg.mpr hu),hu]
    have g : 0 ≤ a+0.4 := by unfold a z; linarith
    have sum := mul_le_mul_of_nonneg_left (quadratic_sum q.b n) cp
    simp_rw [A,sub_mul (_+J),add_mul,mul_assoc c,mul_assoc a,mul_assoc (0.4:ℝ),
        Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.mul_sum,linear_sum]
    unfold X
    rw [ramp_sum q.b hl]
    rw [hn] at sum ⊢
    have t := mul_le_mul_of_nonpos_left w' y
    have u := mul_nonneg g (call_pos (b := q.b+7) (by linarith))
    have r := mul_nonneg kp.le (move_nonnegative (b := q.b+7) (by linarith) (q.b+7))
    have e : survival q.b*(25*k*remnant q.b 0+j+0.4*hinge q.b (knot l)+remnant q.b 7) =
            25*k*move q.b q.b+survival q.b*j+0.4*excessCall (q.b+knot l)+move (q.b+7) (q.b+7) := by
        unfold remnant hinge
        have := surv_pos q.b
        rw [add_zero]
        field_simp
    rw [mul_sub (survival q.b),e]
    unfold X at t
    simp only [J,c,a,z,move,excessCall] at t sum u r ⊢
    linarith only [t,sum,u,r]


private def tick (x : ℕ) : ℝ := x/10^9

private theorem mono {x y : ℕ} (h : x ≤ y) : tick x ≤ tick y := by unfold tick; gcongr
private theorem nn (x : ℕ) : 0 ≤ tick x := by unfold tick; positivity

/-- A tariff is independent of the source cut. Reuse its two coefficients
for every box with the same observation width. -/
private structure Tariff where
    d : ℕ
    base : ℕ
    slope : ℕ
    last : ℕ

private def Tariff.fee (p : Tariff) (V : ℝ) := tick p.base+V*tick p.slope

private def Ready (W : ℕ) (p : Tariff) :=
    ∃ T : ℕ → ℕ, within T 20 p.d W = true ∧ valid T 20 p.d p.base p.last = true ∧
        validSlope T 20 p.d W p.slope = true

private theorem ready {W : ℕ} {p : Tariff} (hw : 0 < W) (v : Ready W p)
        {V : ℝ} (hv : 0 ≤ V) (hm : 0 ≤ localMass q) :
        ∃ T : ℕ → ℝ, (∀ i < 20, 0 ≤ T i) ∧
        bill (localMass q) (survival q.b) (pos W) V (pos p.d) 20 T ≤
            localMass q*p.fee V+survival q.b*tick p.last := by
    obtain ⟨T,t,a,b⟩ := v
    have h := valid_spec (by decide : 0 < 20) a
    have l := slope_spec (by decide : 0 < 20) hw b
    have wp : 0 < pos W := by unfold pos; positivity
    have u := bill_bound hw le_rfl (within_spec t) (a := 1) (b := 0) zero_le_one le_rfl
        (by norm_num) wp (by ring) hm (surv_pos q.b).le hv
    rw [one_mul,zero_mul,add_zero] at u
    refine ⟨pos ∘ T,fun _ _ => by unfold Function.comp pos; positivity,u.trans ?_⟩
    exact add_le_add (mul_le_mul_of_nonneg_left
        (add_le_add h.1 (mul_le_mul_of_nonneg_left l hv)) hm)
        (mul_le_mul_of_nonneg_left h.2 (surv_pos _).le)

private theorem remote {δ E : ℝ} {i j a m : ℕ} {H : ℝ}
        (hb : b ≤ cut i) (hi : 20000 ≤ i)
        (h : 1 ≤ H*unit m) (hm : m ≤ qLo i) (hp : 0 ≤ H) (hh : H ≤ 10^12)
        (hd : δ ∈ Icc (6.6:ℝ) 9) (hj : 20000 ≤ j) (hz : pos j ≤ δ+0.168)
        (hk : qHi j ≤ a) (he : 2*2.51*0.000032 + 15^2*H*unit a + 10^2*0.000000004 +
            19^2*H*unit 2 + 256/104857600 ≤ E) :
        RemoteBound b δ 0.7 E := by
    refine ⟨H,hh,h.trans (mul_le_mul_of_nonneg_left ?_ hp),?_⟩
    · apply le_trans _ (surv_anti hb)
      rw [survival_eq,cut_eq]
      exact le_trans (by unfold unit; gcongr) (tail_lo hi)
    intro w hw
    have r := tiny_tail (t := 4) (j := 80000) (a := 32000000000000)
        (by norm_num [pos]) (by decide) (by decide +kernel)
    have s := tiny_tail (t := δ+5.168-5) (by linarith only [hz]) hj hk
    have t := tiny_tail (t := δ-w) (j := 118000) (a := 4000000000)
        (by norm_num [pos]; linarith [hd.1]) (by decide) (by decide +kernel)
    have v := tiny_tail (t := δ+5) (j := 200000) (a := 2)
        (by norm_num [pos]; linarith [hd.1]) (by decide) (by decide +kernel)
    have sq (x y : ℝ) (l : 0 ≤ x) (m : x ≤ y) := pow_le_pow_left₀ l m 2
    have a₁ := sq (δ+5.168) 15 (by linarith [hd.1]) (by linarith [hd.2])
    have a₂ := sq (δ+1) 10 (by linarith [hd.1]) (by linarith [hd.2])
    have a₃ := sq (δ+10) 19 (by linarith [hd.1]) (by linarith [hd.2])
    unfold overhead extraCost
    unfold unit at r t v s he
    linarith only [r,he,mul_le_mul_of_nonneg_left s
        (show 0 ≤ (δ+5.168)^2*H by positivity),mul_le_mul_of_nonneg_left t (sq_nonneg (δ+1)),
        mul_le_mul_of_nonneg_left v (show 0 ≤ (δ+10)^2*H by positivity),
        mul_le_mul_of_nonneg_right a₁ (show 0 ≤ H*(a:ℝ) by positivity),
        a₂,mul_le_mul_of_nonneg_right a₃ hp]

private def Far (b δ E : ℝ) : Prop :=
    (b ≤ 23 ∧ 6.6 ≤ δ ∧ 0.0015 ≤ E) ∨ (b ≤ 27.5 ∧ 7.05 ≤ δ ∧ 0.0045 ≤ E) ∨
    (b ≤ 31 ∧ 7.75 ≤ δ ∧ 0.0015 ≤ E)

private theorem far_ok {δ E : ℝ} (u : δ ≤ 9) (v : Far b δ E) : RemoteBound b δ 0.7 E := by
    rcases v with ⟨x,y,z⟩|⟨x,y,z⟩|⟨x,y,z⟩
    · apply remote (i := 92000) (j := 135000) (H := 500000) (a := 8000000)
          (m := 2000000000000)
      all_goals first | decide +kernel | exact ⟨by linarith,u⟩ |
          (norm_num [unit,cut,pos] <;> linarith)
    · apply remote (i := 110000) (j := 144000) (H := 60000000) (a := 302000)
          (m := 17000000000)
      all_goals first | decide +kernel | exact ⟨by linarith,u⟩ |
          (norm_num [unit,cut,pos] <;> linarith)
    apply remote (i := 124000) (j := 158000) (H := 4000000000) (a := 1400) (m := 250000000)
    all_goals first | decide +kernel | exact ⟨by linarith,u⟩ |
          (norm_num [unit,cut,pos] <;> linarith)

private structure Model where
    w : ℕ
    v : ℕ
    lo : ℕ
    hi : ℕ
    scale : ℕ
    add : ℕ
    loss : ℕ
    tilt : ℕ
    rate : ℕ
    norm : ℕ
    radius : ℕ
    left : ℕ
    right : ℕ
    length : ℕ
    stop : ℕ

private def Quality (c : Model) : Prop :=
    0 < c.w ∧ pos c.w ≤ 0.7 ∧ tick c.hi ≤ 1 ∧ 0 < tick c.scale ∧ tick c.add ≤ tick c.loss+0.1 ∧
    tick c.scale ≤ exp (-(tick c.v/2)) ∧
    (∀ x : ℝ, 0 < x → drift x (pos c.w) (tick c.hi) (tick c.v) ≤
        tick c.loss+tick c.tilt*exp (x*pos c.w)-tick c.add) ∧
    ∃ a : ℝ, 2.25 ≤ a ∧ (tick c.tilt = 0 ∨ (pos c.w/a)^2/2 ≤ 0.012) ∧
        ∀ s d, a^2*energy a s d ≤ tick c.norm*exp (tick c.rate*(d-s)^2)

private def Earns (c : Model) (q : Slice) (G : ℝ) :=
    ∃ β : ℝ, 0 ≤ β ∧ ENNReal.ofReal (localMass q*G+β*q.h) ≤
        ∫⁻ y, ENNReal.ofReal (gain q (pos c.w) (tick c.hi) (tick c.v) β y)

private def debit (δ D z m : ℝ) := (δ-D)*(2*(z-m)+δ-D)/25

private structure Entry (c : Model) (q : Slice) : Prop where
    quality : Quality c
    mass : 0 < localMass q
    posA : 0 < q.a
    radius_le : tick c.radius ≤ 0.69
    start : q.a ∈ Icc (cut c.left) (cut c.right)
    offset : q.c-q.a ∈ Icc (2.5:ℝ) 4.1875
    minLength : 1.915 ≤ q.b-q.c
    length : q.b-q.c ∈ Icc (cut c.length) (cut c.stop)
    shift : q.mean-q.c ∈ Icc (tick c.lo) (tick c.hi)
    floor : 0.959*(q.b-q.c-tick c.radius)^2 ≤ 25*q.price
    cap : 25*q.price ≤ (q.b-q.c)^2+5.5
    risk : 0 ≤ q.h
    ordered : q.a < q.b
    compare : ∀ (p : Tariff) (J G E : ℝ), Ready c.w p → pos p.d ≤ 9 →
        Far q.b (pos p.d) E → Old q J → Earns c q G →
        q.h + ratio q*(G-p.fee (tick c.v)) ≤
            J+debit (pos p.d) (q.u-q.mean) (q.u-q.b) (avg q.b)+tick p.last+E

variable {c : Model}

private theorem entry {t d r u W M N k v : ℝ}
        (e : Earlier q.a q.c t d)
        (p : Projection Level.third q (some (t,d)) r u W M N k v)
        (hq : Quality c) (ha : q.a ∈ Icc (cut c.left) (cut c.right))
        (l : q.b-q.c ∈ Icc (cut c.length) (cut c.stop))
        (shift : q.mean-q.c ∈ Icc (tick c.lo) (tick c.hi))
        (hw : W-tick c.lo = pos c.w) (hv : varianceCap W N (tick c.lo) (tick c.hi) = tick c.v)
        (hmin : 1.915 ≤ q.b-q.c) (hr : tick c.radius ≤ 0.69)
        (hf : 0.959*(q.b-q.c-tick c.radius)^2 ≤ 25*q.price) : Entry c q := by
    have hm : 0 < localMass q := Anchor.source_Ioo p.eligible.ordered
    refine ⟨hq,hm,by linarith [show 9.9375 ≤ q.a from p.region.1],hr,ha,
        ⟨p.offset.1.le,p.offset.2.le⟩,hmin,l,shift,hf,?_,
        p.eligible.risk_nn,p.eligible.ordered,?_⟩
    · linarith only [p.eligible.price_upper,show q.base < 0.22 from p.risk]
    intro f J G E ok u far orig win
    obtain ⟨n,A,check,h⟩ := orig
    obtain ⟨β,hβ,credit⟩ := win
    obtain ⟨T,ht,pay⟩ := ready hq.1 ok (nn c.v) hm.le
    obtain ⟨H,hH,hs,remote₀⟩ := far_ok u far
    have hd : 6.6 ≤ pos f.d := by rcases far with a|a|a <;> linarith [a.2.1]
    have hb : 0 ≤ q.b := by
        linarith only [p.eligible.ordered,show 9.9375 ≤ q.a from p.region.1]
    have wp : 0 < pos c.w := by have := hq.1; unfold pos; positivity
    let a := knot n
    let m := avg q.b
    let adj := (q.u-q.b-a)*(q.u-q.b+a-2*m)/25+q.h-J+remnant q.b a
    have lower : move q.b (q.b+knot n) - move (q.b+knot n) (q.b+knot n) +
            survival q.b*adj ≤ ∑ i ∈ Finset.range n, A i * weight q.b i := by
        refine le_trans ?_ h
        unfold adj a m avg remnant
        rw [mul_add (survival q.b),mul_div_cancel₀ _ (surv_pos _).ne']
        unfold move
        linarith only [congrArg (fun x => (q.u-q.b-knot n)*x) (first_moment hb)]
    have rel : survival q.b*ratio q = localMass q := mul_div_cancel₀ _ (surv_pos _).ne'
    have b := ThirdProjection.score (δ := pos f.d) (G := ratio q*G)
        (T := T) (g := n) e p hb shift (nn _) hq.2.2.1 (by linarith)
        (by linarith [hq.2.1]) (by linarith) hH hs (by decide : 0 < 20) ht hβ
        (by rw [hw,hv,← mul_assoc (survival q.b),rel]; exact credit) check lower
    dsimp only at b
    rw [hw,hv] at b
    apply le_of_mul_le_mul_left _ (surv_pos q.b)
    unfold debit
    unfold adj a m avg at b
    have tb : survival q.b * remnant q.b (knot n) = move (q.b+knot n) (q.b+knot n) :=
        mul_div_cancel₀ _ (surv_pos _).ne'
    unfold avg
    linarith only [b,tb,pay,mul_le_mul_of_nonneg_left (remote₀ _ hq.2.1) (surv_pos q.b).le,
        congrArg (fun x => x*f.fee (tick c.v)) rel]


/- On each interval of observation distances use one Gaussian test function.
The credit is concave in the distance. The loss from moving the new action
is convex in the same variable, so it suffices to check both ends. -/
private structure Bid where
    s : ℕ
    t : ℕ
    k : ℕ

private def lower (c : Model) (w : Bid) (D h : ℝ) :=
    tick c.scale * (2*tick w.t*(0.9999*D+tick c.add-tick c.loss-
        tick c.tilt*exp (tick w.s*pos c.w+0.012)) -
        (tick w.t)^2*tick c.norm*(exp (tick c.rate*(tick w.s)^2)+
        exp (tick c.rate*(D-tick w.s)^2)/tick w.k)-tick w.k*h)

private theorem earns (e : Entry c q) {w : Bid} (hs : 2.4 ≤ tick w.s)
        (hk : 0 < tick w.k) (hD : 3 ≤ q.u-q.mean) :
        Earns c q (lower c w (q.u-q.mean) q.h) := by
    let D := q.u-q.mean
    let G := lower c w D q.h
    have hm := e.mass
    rcases le_total G 0 with h|h
    · refine ⟨0,le_rfl,?_⟩
      rw [zero_mul,add_zero,ENNReal.ofReal_of_nonpos (mul_nonpos_of_nonneg_of_nonpos hm.le h)]
      exact bot_le
    obtain ⟨_,_,_,en₀,ad,ef,dr,a,ha,px,u⟩ := e.quality
    let s := tick w.s
    let t := tick w.t
    let k := tick w.k
    let C := D+tick c.add-tick c.loss
    let T := tick c.tilt
    let V := tick c.v
    have ap : 0 < a := by linarith
    have tn : 0 ≤ t := nn _
    have en : 0 ≤ T := nn _
    have j := gain_bound (W := pos c.w) (w := pos c.w) (L := tick c.hi)
        (V := V) (a := a) (c := C) (e := T) (t := a*t) hm (by linarith) hk en
        (fun x hx => by unfold C D T; linarith only [dr x hx]) s (by positivity)
    have tail := tiny_tail (t := a*s) (j := 100000) (a := 1000000000000)
        (by norm_num [pos]; unfold s; nlinarith) (by decide) (by decide +kernel)
    have tilt : T*tiltMass a s (pos c.w) ≤ T*exp (s*pos c.w+0.012) := by
        rcases px with x|x
        · simp [T,x]
        exact mul_le_mul_of_nonneg_left (exp_le_exp.mpr (add_le_add le_rfl x)) en
    have l : 0.9999*D+tick c.add-tick c.loss-T*exp (s*pos c.w+0.012) ≤
            C*(1-Q (a*s))-T*tiltMass a s (pos c.w) := by
        have qc : 0 ≤ Q (a*s) := by
            have v := surv_pos (5*(a*s))
            rw [survival_eq,show 5*(a*s)/5 = a*s by ring] at v
            exact v.le
        unfold unit at tail
        unfold C
        linarith only [tilt,mul_le_mul_of_nonneg_left tail
            (show 0 ≤ D+0.1 by unfold D; linarith),mul_le_mul_of_nonneg_right ad qc,
            show 3 ≤ D from hD]
    have i := u s 0
    rw [zero_sub,neg_sq] at i
    have m := div_le_div_of_nonneg_right (u s D) hk.le
    rw [mul_div_assoc,mul_div_assoc] at m
    have eq : 2*(a*t)*(C*(1-Q (a*s))-T*tiltMass a s (pos c.w))/a =
            2*t*(C*(1-Q (a*s))-T*tiltMass a s (pos c.w)) := by field_simp
    let Z := dual a s D k C T (pos c.w) (a*t)-k*q.h
    have g : G ≤ tick c.scale*Z := by
        unfold G lower Z dual
        rw [eq]
        apply mul_le_mul_of_nonneg_left _ (nn _)
        unfold s t k T at *
        linarith only [mul_le_mul_of_nonneg_left l tn,
            mul_le_mul_of_nonneg_left i (sq_nonneg t),mul_le_mul_of_nonneg_left m (sq_nonneg t)]
    have z : G ≤ exp (-(V/2))*Z := by
        rcases le_total Z 0 with u|u
        · have : Z = 0 := le_antisymm u (nonneg_of_mul_nonneg_right (h.trans g) en₀)
          rw [this,mul_zero] at g ⊢
          exact g
        exact g.trans (mul_le_mul_of_nonneg_right ef u)
    refine ⟨localMass q*exp (-(V/2))*k,by unfold k; positivity,le_trans ?_ j⟩
    apply ENNReal.ofReal_le_ofReal
    change localMass q*G+_ ≤ localMass q*exp (-(V/2))*dual a s D k C T (pos c.w) (a*t)
    unfold Z at z
    linarith only [mul_le_mul_of_nonneg_left z hm.le]


private def expUp (x : ℕ) :=
    Fix.cdiv (10^9 * Fix.nexpPosUp (Fix.cdiv (x*2^40) (10^27))) (2^40)

private theorem expUp_ok (x : ℕ) : exp ((x:ℝ)/10^27) ≤ tick (expUp x) := by
    have a := val_cdiv_ge (x*2^40) (d := 10^27) (by decide)
    have b := le_nexpPosUp (Fix.cdiv (x*2^40) (10^27))
    have c := val_cdiv_ge (10^9 * Fix.nexpPosUp (Fix.cdiv (x*2^40) (10^27)))
        (d := 2^40) (by decide)
    unfold Fix.val at b
    push_cast at a b c
    exact le_trans (exp_le_exp.mpr (by linarith only [a]))
        (b.trans (by unfold tick expUp; linarith only [c]))

private def income (c : Model) (w : Bid) (x g : ℕ) : Bool :=
    let A := expUp (c.rate*w.s^2)
    let B := expUp (c.rate*(x-w.s)^2)
    let E := expUp (w.s*c.w*50000*10^9+12*10^24)
    w.s ≤ x &&
    g*10^33*w.k + 2*c.scale*w.t*(c.loss*10^9+c.tilt*E)*10^9*w.k +
        c.scale*w.t^2*c.norm*(A*w.k+B*10^9) ≤
    10^42*w.k+2*c.scale*w.t*(999900000*x+10^9*c.add)*10^9*w.k

private def value (g : ℕ) := tick g/1000-0.001

private theorem income_ok {w : Bid} {x g : ℕ} (hk : 0 < tick w.k) (v : income c w x g = true)
        (h : ℝ) : value g-tick c.scale*tick w.k*h ≤ lower c w (tick x) h := by
    simp only [income,Bool.and_eq_true,decide_eq_true_eq] at v
    have l := Nat.cast_le (α := ℝ) |>.mpr v.2
    have a := expUp_ok (c.rate*w.s^2)
    have b := expUp_ok (c.rate*(x-w.s)^2)
    have e := expUp_ok (w.s*c.w*50000*10^9+12*10^24)
    rw [Nat.cast_mul,Nat.cast_pow,Nat.cast_sub v.1] at b
    rw [Nat.cast_mul,Nat.cast_pow] at a
    push_cast at l e
    have i : exp (tick c.rate*tick w.s^2) ≤ tick (expUp (c.rate*w.s^2)) := by
        convert a using 2
        unfold tick
        ring
    have u : exp (tick c.rate*(tick x-tick w.s)^2) ≤ tick (expUp (c.rate*(x-w.s)^2)) := by
        convert b using 2
        unfold tick
        ring
    have t : exp (tick w.s*pos c.w+0.012) ≤ tick (expUp (w.s*c.w*50000*10^9+12*10^24)) := by
        convert e using 2
        unfold tick pos
        ring
    unfold lower
    apply le_of_mul_le_mul_right _ hk
    conv_rhs => rw [mul_assoc,sub_mul,sub_mul,mul_assoc _ (_+_),add_mul,div_mul_cancel₀ _ hk.ne']
    have p := mul_le_mul_of_nonneg_left i (mul_nonneg (nn w.k)
        (mul_nonneg (nn c.scale) (mul_nonneg (sq_nonneg (tick w.t)) (nn c.norm))))
    have m := mul_le_mul_of_nonneg_left u
        (mul_nonneg (nn c.scale) (mul_nonneg (sq_nonneg (tick w.t)) (nn c.norm)))
    have n := mul_le_mul_of_nonneg_left t
        (mul_nonneg (mul_nonneg (nn c.scale) (nn w.t)) (mul_nonneg (nn c.tilt) hk.le))
    unfold value tick at p m n ⊢
    linarith only [l,p,m,n]

private structure Box where
    h : ℕ
    H : ℕ
    z : ℕ
    Z : ℕ
    x : ℕ
    y : ℕ
    i : ℕ
    j : ℕ

private def Inside (q : Slice) (b : Box) :=
    q.h ∈ Icc (tick b.h) (tick b.H) ∧
    q.u-q.b+2 ∈ Icc (tick b.z) (tick b.Z) ∧
    q.u-q.mean ∈ Icc (tick b.x) (tick b.y) ∧
    q.b ∈ Icc (cut b.i) (cut b.j)

private structure RowData where
    z : ℕ
    Z : ℕ
    l : ℕ
    u : ℕ
    i : ℕ
    j : ℕ
    r : ℕ
    R : ℕ
    m : ℕ
    M : ℕ
    cost : ℕ
    linear : ℕ
    far : ℕ

private def corner (c : Model) (p : Tariff) (v : RowData) (w : Bid)
        (x g h R : ℕ) (a : ℕ × ℕ) : Bool :=
    let d := 50000*p.d
    let z := a.1
    let m := a.2+2*10^9
    let plus := 2*d*(x+m)+2*x*z
    let minus := d^2+x^2+2*d*z+2*x*m
    decide (25*(10^27*(v.cost+p.last+v.far)+10^18*v.linear*h+
        R*(10^24+c.scale*w.k*h+p.base*10^18+c.v*p.slope*10^9)) + minus*10^18 <
        25*(10^27*h+R*g*10^15)+plus*10^18)

private def corners (c : Model) (p : Tariff) (b : Box) (v : RowData) (w : Bid) (x g : ℕ) :=
    [b.h,b.H].all fun h => [v.r,v.R].all fun R =>
        [(v.z,v.M),(v.Z,v.m)].all (corner c p v w x g h R)

private def Pass (c : Model) (p : Tariff) (v : RowData) (w : Bid) (q : Slice) (D : ℝ) :=
    tick v.cost+tick v.linear*q.h+debit (pos p.d) D (q.u-q.b) (avg q.b)+
        tick p.last+tick v.far < q.h+ratio q*(lower c w D q.h-p.fee (tick c.v))

private theorem endpoint {α : Type} (a b : α) (f : α → ℝ) {x : ℝ}
        (hx : x ∈ Icc (f a) (f b)) (r : ℝ) :
        ∃ t ∈ [a,b], r*f t ≤ r*x := by
    rcases le_total 0 r with h|h
    · exact ⟨a,by simp,mul_le_mul_of_nonneg_left hx.1 h⟩
    exact ⟨b,by simp,mul_le_mul_of_nonpos_left hx.2 h⟩

variable {p : Tariff} {v : RowData} {w : Bid} {box : Box}

private theorem corners_ok {x g : ℕ} (hk : 0 < tick w.k)
        (h : q.h ∈ Icc (tick box.h) (tick box.H))
        (z : q.u-q.b+2 ∈ Icc (tick v.z) (tick v.Z))
        (m : avg q.b ∈ Icc (tick v.m) (tick v.M))
        (r : ratio q ∈ Icc (tick v.r) (tick v.R))
        (u : income c w x g = true) (t : corners c p box v w x g = true) :
        Pass c p v w q (tick x) := by
    have i := income_ok hk u q.h
    obtain ⟨a,ha,ta⟩ := endpoint (v.z,v.M) (v.Z,v.m)
        (fun a => tick a.1-2-tick a.2)
        (x := q.u-q.b-avg q.b) ⟨by linarith [z.1,m.2],by linarith [z.2,m.1]⟩
        (tick x-pos p.d)
    obtain ⟨b,hb,tb⟩ := endpoint box.h box.H tick h
        (1-tick v.linear-ratio q*tick c.scale*tick w.k)
    obtain ⟨d,hd,td⟩ := endpoint v.r v.R tick r
        (value g-tick c.scale*tick w.k*tick b-p.fee (tick c.v))
    simp only [corners, List.all_eq_true] at t
    have f := t b hb d hd a ha
    simp only [corner,decide_eq_true_eq] at f
    have e := Nat.cast_lt (α := ℝ) |>.mpr f
    push_cast at e
    have l := mul_le_mul_of_nonneg_left i ((nn _).trans r.1)
    unfold Pass debit
    simp only [Tariff.fee,value,tick,pos] at ta tb td l ⊢
    linarith only [e,ta,tb,td,l]

private theorem pass_between {x y : ℝ} (hx : Pass c p v w q x)
        (hy : Pass c p v w q y) (i : q.u-q.mean ∈ Icc x y) (hr : 0 ≤ ratio q) :
        Pass c p v w q (q.u-q.mean) := by
    let D := q.u-q.mean
    rcases (i.1.trans i.2).eq_or_lt with h|h
    · rw [le_antisymm (i.2.trans h.ge) i.1]
      exact hx
    let a := (y-D)/(y-x)
    let b := (D-x)/(y-x)
    have ha : 0 ≤ a := div_nonneg (sub_nonneg.mpr i.2) (sub_nonneg.mpr h.le)
    have hb : 0 ≤ b := div_nonneg (sub_nonneg.mpr i.1) (sub_nonneg.mpr h.le)
    have yx : 0 < y-x := sub_pos.mpr h
    have ab : a+b = 1 := by unfold a b; field_simp; ring
    have eq : D = a*x+b*y := by unfold a b; field_simp; ring
    have sq (s : ℝ) : (D-s)^2 ≤ a*(x-s)^2+b*(y-s)^2 := by
        linarith only [mul_nonneg (mul_nonneg ha hb) (sq_nonneg (x-y)),
            congrArg (fun z => (z-s)^2) eq,congrArg (fun z => (a*x^2+b*y^2-s^2)*z) ab]
    have e := convexOn_exp.2 (mem_univ (tick c.rate*(x-tick w.s)^2))
        (mem_univ (tick c.rate*(y-tick w.s)^2)) ha hb ab
    simp only [smul_eq_mul] at e
    have e' := (exp_le_exp.mpr (show tick c.rate*(D-tick w.s)^2 ≤
        a*(tick c.rate*(x-tick w.s)^2)+b*(tick c.rate*(y-tick w.s)^2) by
        linarith only [mul_le_mul_of_nonneg_left (sq (tick w.s)) (nn c.rate)])).trans e
    have g : a*lower c w x q.h+b*lower c w y q.h ≤ lower c w D q.h := by
        have t := div_le_div_of_nonneg_right e' (nn w.k)
        rw [add_div,mul_div_assoc,mul_div_assoc] at t
        have a0 := congrArg (fun z => lower c w 0 q.h*z) ab
        unfold lower at a0 ⊢
        linarith only [mul_le_mul_of_nonneg_left t (mul_nonneg (nn c.scale)
            (mul_nonneg (sq_nonneg (tick w.t)) (nn c.norm))),
            congrArg (fun z => tick c.scale*tick w.t*z) eq,
            a0,
            congrArg (fun z => (tick c.scale*tick w.t^2*tick c.norm*
                (exp (tick c.rate*(0-tick w.s)^2)/tick w.k))*z) ab]
    have f : debit (pos p.d) D (q.u-q.b) (avg q.b) ≤
            a*debit (pos p.d) x (q.u-q.b) (avg q.b)+b*debit (pos p.d) y (q.u-q.b) (avg q.b) := by
        unfold debit
        linarith only [sq (pos p.d),
            congrArg (fun z => (q.u-q.b-avg q.b)*z) eq,
            congrArg (fun z => (q.u-q.b-avg q.b)*pos p.d*z) ab]
    let A := tick v.cost+tick v.linear*q.h+tick p.last+tick v.far-q.h+ratio q*p.fee (tick c.v)
    have h' : a*A+b*A < a*(ratio q*lower c w x q.h-debit (pos p.d) x (q.u-q.b) (avg q.b))+
            b*(ratio q*lower c w y q.h-debit (pos p.d) y (q.u-q.b) (avg q.b)) := by
        have l : A < ratio q*lower c w x q.h-debit (pos p.d) x (q.u-q.b) (avg q.b) := by
            unfold A; unfold Pass at hx; linarith only [hx]
        have r : A < ratio q*lower c w y q.h-debit (pos p.d) y (q.u-q.b) (avg q.b) := by
            unfold A; unfold Pass at hy; linarith only [hy]
        rcases ha.eq_or_lt with u|u
        · exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left l.le ha)
              (mul_lt_mul_of_pos_left r (by linarith))
        exact add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left l u)
            (mul_le_mul_of_nonneg_left r.le hb)
    rw [← add_mul,ab,one_mul] at h'
    unfold A at h'
    unfold D at g f
    unfold Pass
    linarith only [h',f,mul_le_mul_of_nonneg_left g hr]


/- The offset is stored after adding two, so that the initial projection
can include negative offsets. Source positions and lengths use 1/4000. -/
private def clip (c : Model) (b : Box) (z Z : ℕ) : Bool :=
    let x := b.x+c.lo+2*10^9
    let y := b.y+c.hi+2*10^9
    3*10^9 ≤ b.x && c.radius ≤ 10^9 &&
    (z ≤ b.z || z+c.stop*250000 ≤ x ||
        (z+c.radius ≤ x &&
        25*10^12*b.H+1000*(z^2+4*10^18)+1918*x*(z+c.radius) ≤
        959*(x^2+(z+c.radius)^2)+4000*10^9*z)) &&
    (b.Z ≤ Z || y ≤ Z+c.length*250000 ||
        y^2+55*10^17 ≤ 2*Z*(b.y+c.hi)+4*10^18+25*10^9*b.h)

private theorem clip_ok (e : Entry c q) (b : Inside q box) {z Z : ℕ}
        (ok : clip c box z Z = true) :
        q.u-q.b+2 ∈ Icc (tick z) (tick Z) := by
    simp only [clip,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨⟨p,r⟩,a⟩,m⟩ := ok
    obtain ⟨h,o,x,_⟩ := b
    obtain ⟨l,u⟩ := e.shift
    have low : 3 ≤ q.u-q.mean := le_trans (by norm_num [tick]) ((mono p).trans x.1)
    constructor
    · rcases a with (a|a)|⟨i,j⟩
      · exact (mono a).trans o.1
      · have w := Nat.cast_le (α := ℝ) |>.mpr a
        push_cast at w
        have y := e.length.2
        unfold cut at y
        unfold tick at l x ⊢
        linarith only [x.1,y,l,w]
      let A := tick box.x+tick c.lo-tick c.radius
      let t := tick z-2
      let s := q.u-q.b
      have m : 2 ≤ A := by
          have v := mono r
          have w := mono p
          norm_num [tick] at v w
          unfold A tick
          linarith [Nat.cast_nonneg (α := ℝ) c.lo]
      have a : t ≤ A := by
          have y := Nat.cast_le (α := ℝ) |>.mpr i
          push_cast at y
          unfold t A tick
          linarith only [y]
      have u : 25*tick box.H+t^2 ≤ 0.959*(A-t)^2 := by
          have y := Nat.cast_le (α := ℝ) |>.mpr j
          push_cast at y
          unfold A t tick
          linarith only [y]
      by_contra! bad
      have f : s < t := by unfold t s; linarith
      have g : -2 ≤ s := by unfold s; linarith only [o.1,nn box.z]
      have w := e.floor
      unfold Slice.price at w
      have v := pow_le_pow_left₀ (show 0 ≤ A-s by linarith)
          (show A-s ≤ q.b-q.c-tick c.radius by unfold A s; linarith only [l,x.1]) 2
      have y := mul_pos (sub_pos.mpr f) (show 0 < 1.918*A+0.041*(s+t) by linarith)
      unfold s at y v
      linarith only [w,y,v,u,h.2]
    rcases m with (a|a)|a
    · exact o.2.trans (mono a)
    · have w := Nat.cast_le (α := ℝ) |>.mpr a
      push_cast at w
      have y := e.length.1
      unfold cut at y
      unfold tick at u x ⊢
      linarith only [x.2,y,u,w]
    have w := Nat.cast_le (α := ℝ) |>.mpr a
    push_cast at w
    let B := tick box.y+tick c.hi
    have y : (B-(tick Z-2))^2+5.5 ≤ (tick Z-2)^2+25*tick box.h := by
        unfold B tick
        linarith only [w]
    have hc : 0 ≤ cut c.length := by unfold cut; positivity
    have t := pow_le_pow_left₀ (hc.trans e.length.1)
        (show q.b-q.c ≤ B-(q.u-q.b) by unfold B; linarith only [u,x.2]) 2
    have v := e.cap
    unfold Slice.price at v
    by_contra! bad
    have j : 0 < B := by unfold B; linarith only [low,x.2,nn c.hi]
    linarith only [v,t,y,h.1,mul_pos j (sub_pos.mpr bad)]

private def bands (c : Model) (b : Box) (v : RowData) : Bool :=
    (v.l ≤ c.length || v.l*250000+v.Z ≤ b.x+c.lo+2*10^9) &&
    (c.stop ≤ v.u || b.y+c.hi+2*10^9 ≤ v.u*250000+v.z) &&
    (v.i ≤ b.i || v.i ≤ c.left+v.l+10000) &&
    (b.j ≤ v.j || c.right+v.u+16750 ≤ v.j) &&
    20000+v.l+10000 ≤ v.i && 20000+v.u+16750 ≤ v.j &&
    (v.r+10^9)*qHi v.i ≤ 10^9*qLo (v.i-(v.l+10000)) &&
    10^9*qHi (v.j-(v.u+16750)) ≤ (v.R+10^9)*qLo v.j &&
    (250000*v.j+v.m)*qHi v.j ≤ 5000000000*φLo v.j &&
    5000000000*φHi v.i ≤ (250000*v.i+v.M)*qLo v.i

private theorem source_bounds (e : Entry c q) (b : Inside q box)
        (z : q.u-q.b+2 ∈ Icc (tick v.z) (tick v.Z)) (test : bands c box v = true) :
        q.b ∈ Icc (cut v.i) (cut v.j) ∧ 20000 ≤ v.i ∧
        ratio q ∈ Icc (tick v.r) (tick v.R) ∧ avg q.b ∈ Icc (tick v.m) (tick v.M) := by
    simp only [bands,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at test
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨l,u⟩,i⟩,j⟩,pi⟩,pj⟩,rl⟩,ru⟩,ml⟩,mu⟩ := test
    obtain ⟨_,_,d,w⟩ := b
    have t := e.shift
    have L : cut v.l ≤ q.b-q.c := by
        rcases l with l|l
        · exact le_trans (by unfold cut; gcongr) e.length.1
        have h := Nat.cast_le (α := ℝ) |>.mpr l
        push_cast at h
        unfold cut
        unfold tick at t d z
        linarith only [d.1,z.2,t.1,h]
    have U : q.b-q.c ≤ cut v.u := by
        rcases u with u|u
        · exact le_trans e.length.2 (by unfold cut; gcongr)
        have h := Nat.cast_le (α := ℝ) |>.mpr u
        push_cast at h
        unfold cut
        unfold tick at t d z
        linarith only [d.2,z.1,t.2,h]
    have a := e.start
    have lo : cut v.i ≤ q.b := by
        rcases i with i|i
        · exact le_trans (by unfold cut; gcongr) w.1
        have h := Nat.cast_le (α := ℝ) |>.mpr i
        push_cast at h
        unfold cut at L a ⊢
        linarith only [a.1,L,e.offset.1,h]
    have hi : q.b ≤ cut v.j := by
        rcases j with j|j
        · exact le_trans w.2 (by unfold cut; gcongr)
        have h := Nat.cast_le (α := ℝ) |>.mpr j
        push_cast at h
        unfold cut at U a ⊢
        linarith only [a.2,U,e.offset.2,h]
    have ip : 20000 ≤ v.i := by omega
    have jp : 20000 ≤ v.j := by omega
    have hp := Spacing.at_least ip
    have bp : 0 < q.b := by linarith
    have lower (n : ℕ) (hn : 20000 ≤ n) : unit (qLo n) ≤ survival (cut n) := by
        rw [survival_eq,cut_eq]; exact tail_lo hn
    have upper (n : ℕ) (hn : 20000 ≤ n) : survival (cut n) ≤ unit (qHi n) := by
        rw [survival_eq,cut_eq]; exact tail_hi hn
    have l : (tick v.r+1)*survival (cut v.i) ≤ survival (cut (v.i-(v.l+10000))) := by
        have h := Nat.cast_le (α := ℝ) |>.mpr rl
        push_cast at h
        refine (mul_le_mul_of_nonneg_left (upper _ ip) (by unfold tick; positivity)).trans
            (le_trans ?_ (lower _ (by omega)))
        unfold unit tick
        linarith only [h]
    have u : survival (cut (v.j-(v.u+16750))) ≤ (tick v.R+1)*survival (cut v.j) := by
        have h := Nat.cast_le (α := ℝ) |>.mpr ru
        push_cast at h
        refine (upper _ (by omega)).trans
            (le_trans ?_ (mul_le_mul_of_nonneg_left (lower _ jp) (by unfold tick; positivity)))
        unfold unit tick
        linarith only [h]
    rw [show cut (v.i-(v.l+10000)) = cut v.i-(cut v.l+2.5) by
        unfold cut; rw [Nat.cast_sub (by omega)]; push_cast; ring] at l
    rw [show cut (v.j-(v.u+16750)) = cut v.j-(cut v.u+4.1875) by
        unfold cut; rw [Nat.cast_sub (by omega)]; push_cast; ring] at u
    have gap : 0 ≤ cut v.l := by unfold cut; positivity
    have ia : 5 ≤ cut v.i-(cut v.l+2.5) := by
        have h := Nat.cast_le (α := ℝ) |>.mpr pi
        push_cast at h
        unfold cut; linarith only [h]
    refine ⟨⟨lo,hi⟩,ip,⟨?_,?_⟩,⟨?_,?_⟩⟩
    · have r := short_ratio (R := tick v.r) (x := cut v.i-(cut v.l+2.5)) (a := q.b-(cut v.l+2.5))
          (b := q.b) (d := cut v.l+2.5) (by linarith) (by linarith) (by linarith)
          (by linarith) (by rw [sub_add_cancel]; exact l)
      rw [ratio,le_div_iff₀ (surv_pos _),localMass,source_Ioo e.ordered,
          ← survival_eq,← survival_eq]
      linarith only [r,surv_anti (show q.a ≤ q.b-(cut v.l+2.5) by linarith [e.offset.1])]
    · have ap := e.posA
      have h := ratio_shift (x := q.a) (y := cut v.j-(q.b-q.a)) (s := q.b-q.a)
          ap (by linarith) (sub_nonneg.mpr e.ordered.le)
      rw [sub_add_cancel,add_sub_cancel] at h
      have g := surv_anti (show cut v.j-(cut v.u+4.1875) ≤ cut v.j-(q.b-q.a) by
          linarith [e.offset.2])
      rw [ratio,div_le_iff₀ (surv_pos _),localMass,source_Ioo e.ordered,
          ← survival_eq,← survival_eq]
      apply le_of_mul_le_mul_left _ (surv_pos (cut v.j))
      linarith only [h,mul_le_mul_of_nonneg_right (g.trans u) (surv_pos q.b).le]
    · apply mean_lower bp hi
      have h := Nat.cast_le (α := ℝ) |>.mpr ml
      push_cast at h
      rw [cut_eq]
      refine (mul_le_mul_of_nonneg_left (upper _ jp) (by unfold cut tick; positivity)).trans
          (le_trans ?_ (mul_le_mul_of_nonneg_left (phi_lo _) (by norm_num)))
      unfold cut unit tick
      linarith only [h]
    apply moment_upper (by linarith) lo
    have h := Nat.cast_le (α := ℝ) |>.mpr mu
    push_cast at h
    rw [cut_eq]
    refine (mul_le_mul_of_nonneg_left (phi_hi _) (by norm_num : (0:ℝ) ≤ 5)).trans
        (le_trans ?_ (mul_le_mul_of_nonneg_left (lower _ ip) (by unfold cut tick; positivity)))
    unfold cut unit tick
    linarith only [h]


private abbrev remTest (i d n : ℕ) :=
    (400000000+(i+d)^2)*qHi (i+d)*10^9 ≤ 20000*(i+d)*φLo (i+d)*10^9+400000000*n*qLo i

private abbrev hingeTest (i d n : ℕ) :=
    20000*φHi (i+d)*10^9 ≤ (i+d)*qLo (i+d)*10^9+4000*n*qLo i

private theorem rem_ok {i d n : ℕ} (hi : 20000 ≤ i) (h : remTest i d n) :
        remnant (cut i) (cut d) ≤ tick n := by
    unfold remTest at h
    have a := Nat.cast_le (α := ℝ) |>.mpr h
    push_cast at a
    rw [remnant,div_le_iff₀ (surv_pos _),move,sourcePDF,pdf_eq,survival_eq,survival_eq,
        cut_eq,show (cut i+cut d)/5 = pos (i+d) by unfold cut pos; push_cast; ring]
    have t := mul_le_mul_of_nonneg_left (tail_hi (i := i+d) (by omega))
        (show 0 ≤ (cut i+cut d)^2+25 by positivity)
    have u := mul_le_mul_of_nonneg_left (phi_lo (i+d))
        (show 0 ≤ cut i+cut d by unfold cut; positivity)
    have y := mul_le_mul_of_nonneg_left (tail_lo hi) (nn n)
    simp only [tick,cut,unit] at t u y ⊢
    linarith only [a,t,u,y]

private theorem hinge_ok {i d n : ℕ} (hi : 20000 ≤ i) (h : hingeTest i d n) :
        hinge (cut i) (cut d) ≤ tick n := by
    unfold hingeTest at h
    have a := Nat.cast_le (α := ℝ) |>.mpr h
    push_cast at a
    rw [hinge,div_le_iff₀ (surv_pos _),excessCall,sourcePDF,pdf_eq,survival_eq,survival_eq,
        cut_eq,show (cut i+cut d)/5 = pos (i+d) by unfold cut pos; push_cast; ring]
    have t := phi_hi (i+d)
    have u := mul_le_mul_of_nonneg_left (tail_lo (i := i+d) (by omega))
        (show 0 ≤ cut i+cut d by unfold cut; positivity)
    have y := mul_le_mul_of_nonneg_left (tail_lo hi) (nn n)
    simp only [tick,cut,unit] at t u y ⊢
    linarith only [a,t,u,y]

private theorem Old.mono {x y : ℝ} (g : Old q x) (h : x ≤ y) : Old q y := by
    obtain ⟨n,A,check,t⟩ := g
    exact ⟨n,A,check,le_trans (add_le_add le_rfl
        (mul_le_mul_of_nonneg_left (sub_le_sub_left h _) (surv_pos q.b).le)) t⟩

private def coneTest (b : Box) (v : RowData) (d t a : ℕ) : Bool :=
    let X := d*250000+15625000
    (X ≤ 1190000000 || X^2 ≤ 25*10^9*b.h || (2*10^9 ≤ v.z &&
        X^2+4*10^9*v.z ≤ v.z^2+4*10^18+25*10^9*b.h)) &&
    2*10^9 < v.z+t && decide (remTest v.i d a) &&
    2*v.M*t^2+50*10^9*((v.z+t)*(a+10000)+2*10^9*v.cost) ≤
        50*10^9*((v.z+t)*v.cost+2*10^9*(a+10000)) &&
    10^9*v.M+2*10^9*v.linear ≤ (v.z+t)*v.linear

private theorem cone_ok {d t a : ℕ} (e : Entry c q) (b : Inside q box)
        (lo : cut v.i ≤ q.b) (hi : 20000 ≤ v.i) (m : avg q.b ≤ tick v.M)
        (z : tick v.z ≤ q.u-q.b+2) (ok : coneTest box v d t a = true) :
        Old q (tick v.cost+tick v.linear*q.h) := by
    simp only [coneTest,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨⟨⟨f,g⟩,r⟩,x⟩,y⟩ := ok
    have hp := (Spacing.at_least hi).trans lo
    let X := cut d+1/64
    have d0 : 0 ≤ cut d := by unfold cut; positivity
    have h0 : 1/64 ≤ X := by unfold X; linarith
    have p : X^2 ≤ 25*q.price := by
        rcases f with (f|f)|⟨l,u⟩
        · have h := Nat.cast_le (α := ℝ) |>.mpr f
          push_cast at h
          have t : X ≤ 1.19 := by unfold X cut; linarith only [h]
          have k := e.minLength
          linarith only [pow_le_pow_left₀ (show 0 ≤ X by linarith) t 2,
              pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 1.225)
                  (show 1.225 ≤ q.b-q.c-tick c.radius by linarith [e.radius_le]) 2,e.floor]
        · have h := Nat.cast_le (α := ℝ) |>.mpr f
          push_cast at h
          have l := b.1.1
          unfold tick at l
          unfold X cut Slice.price
          linarith only [h,l,sq_nonneg (q.u-q.b)]
        have h := Nat.cast_le (α := ℝ) |>.mpr u
        push_cast at h
        have u : X^2 ≤ (tick v.z-2)^2 + 25*tick box.h := by
            unfold X tick cut
            linarith only [h]
        have g : 2 ≤ tick v.z := le_trans (by norm_num [tick]) (mono l)
        unfold Slice.price
        linarith only [u,b.1.1,pow_le_pow_left₀ (sub_nonneg.mpr g)
            (show tick v.z-2 ≤ q.u-q.b by linarith) 2]
    let R := √(25*q.price)
    let s := tick v.z-2
    have R2 : R^2 = 25*q.price := sq_sqrt (by linarith only [sq_nonneg X,p])
    have Rp : 0 ≤ R-(q.u-q.b) := by
        apply sub_nonneg.mpr
        exact le_sqrt_of_sq_le (by unfold Slice.price; linarith [e.risk])
    have pr : 0 < s+tick t := by
        have g := Nat.cast_lt (α := ℝ) |>.mpr g
        push_cast at g
        unfold s tick; linarith only [g]
    have c₀ : 0.08*tick v.M*tick t^2 ≤ 2*(s+tick t)*(tick v.cost-tick a-0.00001) := by
        have h := Nat.cast_le (α := ℝ) |>.mpr x
        push_cast at h
        unfold s tick
        linarith only [h]
    have c₁ : tick v.M ≤ (s+tick t)*tick v.linear := by
        have h := Nat.cast_le (α := ℝ) |>.mpr y
        push_cast at h
        unfold s tick
        linarith only [h]
    have f : 2*(s+tick t)*(R-(q.u-q.b)) ≤ tick t^2+25*q.h := by
        unfold Slice.price at R2
        linarith only [R2,sq_nonneg (R-(q.u-q.b)-tick t),
            mul_le_mul_of_nonneg_right (show s ≤ q.u-q.b by unfold s; linarith) Rp]
    have rem := (remnant_le (Spacing.at_least hi) lo d0
        (show cut d ≤ X-1/64 by unfold X; linarith)).trans (rem_ok hi r)
    apply (cone_old hp h0 p).mono
    change 0.08*(R-(q.u-q.b))*avg q.b+_+_ ≤ _
    have bound : 0.08*(R-(q.u-q.b))*tick v.M ≤
            tick v.cost-tick a-0.00001+tick v.linear*q.h := by
        apply le_of_mul_le_mul_left _ pr
        linarith only [c₀,mul_le_mul_of_nonneg_right c₁ e.risk,
            mul_le_mul_of_nonneg_right f (nn v.M)]
    linarith only [bound,rem,mul_le_mul_of_nonneg_left m Rp]

private structure Curve where
    H : ℕ
    k : ℕ
    j : ℕ

private def curve : ℕ → Curve
    | 1 => ⟨225000000,7800000,0⟩
    | 2 => ⟨240000000,8800000,0⟩
    | 3 => ⟨265000000,11100000,0⟩
    | 4 => ⟨290000000,14900000,0⟩
    | 5 => ⟨315000000,15500000,2500000⟩
    | 6 => ⟨335000000,17000000,9500000⟩
    | 0 | _+7 => ⟨350000000,19000000,16000000⟩

private theorem curve_ok (i : ℕ) :
        Profile (tick (curve i).H) (tick (curve i).k) (tick (curve i).j) ∧
        0.006 ≤ tick (curve i).k := by
    match i with
    | 1 => exact ⟨profile (v := 0.205129) (a := 0) (y := 0) (by
        norm_num [curve,tick,curvature]),by norm_num [curve,tick]⟩
    | 2 => exact ⟨profile (v := 0.181819) (a := 0) (y := 0) (by
        norm_num [curve,tick,curvature]),by norm_num [curve,tick]⟩
    | 3 => exact ⟨profile (v := 0.144145) (a := 0) (y := 0) (by
        norm_num [curve,tick,curvature]),by norm_num [curve,tick]⟩
    | 4 => exact ⟨profile (v := 0.107383) (a := 0) (y := 0) (by
        norm_num [curve,tick,curvature]),by norm_num [curve,tick]⟩
    | 5 => exact ⟨profile (v := 0.103226) (a := 0.04716) (y := 0.4673) (by
        norm_num [curve,tick,curvature]),by norm_num [curve,tick]⟩
    | 6 => exact ⟨profile (v := 0.094118) (a := 0.05762) (y := 0.6274) (by
        norm_num [curve,tick,curvature]),by norm_num [curve,tick]⟩
    | 0 | _+7 =>
      change Profile (tick 350000000) (tick 19000000) (tick 16000000) ∧
          0.006 ≤ tick 19000000
      exact ⟨profile (v := 0.084211) (a := 0.05762) (y := 0.7755) (by
          norm_num [tick,curvature]),by norm_num [tick]⟩

private def smoothTest (b : Box) (v : RowData) (m s a h u : ℕ) : Bool :=
    let f := curve m
    b.H ≤ f.H && 64 ≤ s && s ≤ 128 && (s+64)*31250000 ≤ v.z && v.Z ≤ 7*10^9 &&
    decide (remTest v.i 0 a) && decide (hingeTest v.i ((s+44)*125) h) &&
    decide (remTest v.i 28000 u) &&
    25*f.k*a+f.j*10^9+400000000*h+10^9*u ≤ v.cost*10^9

private theorem smooth_ok {m s a h u : ℕ} (e : Entry c q) (b : Inside q box)
        (lo : cut v.i ≤ q.b) (hi : 20000 ≤ v.i) (z : q.u-q.b+2 ∈ Icc (tick v.z) (tick v.Z))
        (ok : smoothTest box v m s a h u = true) :
        Old q (tick v.cost+tick v.linear*q.h) := by
    simp only [smoothTest,Bool.and_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨i,l⟩,r⟩,j⟩,x⟩,t⟩,y⟩,g⟩,f⟩ := ok
    have ls := Nat.cast_le (α := ℝ) |>.mpr l
    have rs := Nat.cast_le (α := ℝ) |>.mpr r
    have js := Nat.cast_le (α := ℝ) |>.mpr j
    have xs := Nat.cast_le (α := ℝ) |>.mpr x
    have fs := Nat.cast_le (α := ℝ) |>.mpr f
    push_cast at ls rs js xs fs
    have hp := Spacing.at_least hi
    have ht := curve_ok m
    have w := z
    unfold tick at w
    let X := (s:ℝ)/32
    apply (smooth_old (l := 2*s+88) (hp.trans lo) ht.1
        (show 2 ≤ X by unfold X; linarith) (by unfold X; linarith)
        (by unfold X; linarith [w.1]) (b.1.2.trans (mono i)) ht.2
        (by linarith [w.2]) (by unfold X knot; push_cast; ring)).mono
    have j₀ := rem_ok hi t
    have j₁ := hinge_ok hi y
    have j₂ := rem_ok hi g
    rw [show cut 0 = 0 by norm_num [cut]] at j₀
    rw [show cut ((s+44)*125) = knot (2*s+88) by unfold cut knot; push_cast; ring] at j₁
    rw [show cut 28000 = 7 by norm_num [cut]] at j₂
    have a₀ := (remnant_le (d := 0) hp lo le_rfl le_rfl).trans j₀
    have a₁ := (hinge_le (d := knot (2*s+88)) hp lo (by unfold knot; positivity)).trans j₁
    have a₂ := (remnant_le (d := 7) hp lo (by norm_num) le_rfl).trans j₂
    have t₀ := mul_le_mul_of_nonneg_left a₀ (nn (curve m).k)
    have u₀ := mul_nonneg (nn v.linear) e.risk
    unfold tick at t₀ u₀ a₁ a₂ ⊢
    linarith only [t₀,a₁,a₂,u₀,fs]


private structure Ticket (W : ℕ) where
    p : Tariff
    valid : Ready W p

private inductive Guard
    | cone (d t a : ℕ)
    | smooth (m s a h u : ℕ)

private def guardTest (b : Box) (v : RowData) : Guard → Bool
    | .cone d t a => coneTest b v d t a
    | .smooth m s a h u => smoothTest b v m s a h u

private def remoteTest (v : RowData) (p : Tariff) :=
    (p.d ≤ 180000) && ((v.j ≤ 92000 && 132000 ≤ p.d && 1500000 ≤ v.far) ||
        (v.j ≤ 110000 && 141000 ≤ p.d && 4500000 ≤ v.far) ||
        (v.j ≤ 124000 && 155000 ≤ p.d && 1500000 ≤ v.far))

private theorem remote_ok (h : q.b ≤ cut v.j) (e : remoteTest v p = true) :
        pos p.d ≤ 9 ∧ Far q.b (pos p.d) (tick v.far) := by
    simp only [remoteTest,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at e
    have a (m n : ℕ) (t : m ≤ n) : (m:ℝ) ≤ n := by exact_mod_cast t
    refine ⟨?_,?_⟩
    · have i := a _ _ e.1
      push_cast at i
      unfold pos; linarith
    unfold cut at h
    unfold Far pos tick
    rcases e.2 with (⟨⟨x,y⟩,z⟩|⟨⟨x,y⟩,z⟩)|⟨⟨x,y⟩,z⟩
    · left
      have i := a _ _ x
      have j := a _ _ y
      have k := a _ _ z
      push_cast at i j k
      exact ⟨by linarith,by linarith,by linarith⟩
    · right; left
      have i := a _ _ x
      have j := a _ _ y
      have k := a _ _ z
      push_cast at i j k
      exact ⟨by linarith,by linarith,by linarith⟩
    right; right
    have i := a _ _ x
    have j := a _ _ y
    have k := a _ _ z
    push_cast at i j k
    exact ⟨by linarith,by linarith,by linarith⟩

private def test (c : Model) (b : Box) (v : RowData) (g : Guard) (w : Bid)
        (a f : ℕ) (p : Tariff) : Bool :=
    clip c b v.z v.Z && bands c b v && guardTest b v g && remoteTest v p &&
    2400000000 ≤ w.s && 0 < w.k && income c w b.x a && income c w b.y f &&
    corners c p b v w b.x a && corners c p b v w b.y f

private def Safe (c : Model) (b : Box) := ∀ q, Entry c q → Inside q b → False

private theorem test_ok {g : Guard} {a f : ℕ} (t : Ticket c.w)
        (ok : test c box v g w a f t.p = true) : Safe c box := by
    intro q e b
    simp only [test,Bool.and_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨i,j⟩,k⟩,m⟩,x⟩,y⟩,l⟩,u⟩,r⟩,s⟩ := ok
    have z := clip_ok e b i
    obtain ⟨cut₀,hi,ratio₀,avg₀⟩ := source_bounds e b z j
    have orig : Old q (tick v.cost+tick v.linear*q.h) := by
        cases g with
        | cone d t a =>
            exact cone_ok (v := v) (d := d) (t := t) (a := a) e b cut₀.1 hi avg₀.2 z.1 k
        | smooth m s a h u =>
            exact smooth_ok (v := v) (m := m) (s := s) (a := a)
                (h := h) (u := u) e b cut₀.1 hi z k
    obtain ⟨hδ,far⟩ := remote_ok cut₀.2 m
    have hs : 2.4 ≤ tick w.s := le_trans (by norm_num [tick]) (mono x)
    have hk : 0 < tick w.k := by unfold tick; positivity
    have d : 3 ≤ q.u-q.mean := by
        simp only [clip,Bool.and_eq_true,decide_eq_true_eq] at i
        exact le_trans (by norm_num [tick]) ((mono i.1.1.1).trans b.2.2.1.1)
    have win := e.compare t.p _ _ _ t.valid hδ far orig (earns e hs hk d)
    have pass := pass_between (corners_ok hk b.1 z avg₀ ratio₀ l r)
        (corners_ok hk b.1 z avg₀ ratio₀ u s) b.2.2.1 ((nn _).trans ratio₀.1)
    exact (not_lt_of_ge win) pass

private inductive Cover (W : ℕ)
    | empty (z Z : ℕ)
    | leaf (v : RowData) (g : Guard) (w : Bid) (a f : ℕ) (p : Ticket W)
    | risk (n : ℕ) (l r : Cover W)
    | offset (n : ℕ) (l r : Cover W)
    | distance (n : ℕ) (l r : Cover W)
    | source (n : ℕ) (l r : Cover W)

private def verify (c : Model) (b : Box) : Cover c.w → Bool
    | .empty z Z => clip c b z Z && Z < z
    | .leaf v g w a f p => test c b v g w a f p.p
    | .risk n l r => verify c {b with H := n} l && verify c {b with h := n} r
    | .offset n l r => verify c {b with Z := n} l && verify c {b with z := n} r
    | .distance n l r => verify c {b with y := n} l && verify c {b with x := n} r
    | .source n l r => verify c {b with j := n} l && verify c {b with i := n} r

private theorem risk_split (n : ℕ) (l : Safe c {box with H := n})
        (r : Safe c {box with h := n}) : Safe c box := by
    rintro q e ⟨h,z,x,b⟩
    rcases le_total q.h (tick n) with i|i
    · exact l q e ⟨⟨h.1,i⟩,z,x,b⟩
    exact r q e ⟨⟨i,h.2⟩,z,x,b⟩

private theorem offset_split (n : ℕ) (l : Safe c {box with Z := n})
        (r : Safe c {box with z := n}) : Safe c box := by
    rintro q e ⟨h,z,x,b⟩
    rcases le_total (q.u-q.b+2) (tick n) with i|i
    · exact l q e ⟨h,⟨z.1,i⟩,x,b⟩
    exact r q e ⟨h,⟨i,z.2⟩,x,b⟩

private theorem distance_split (n : ℕ) (l : Safe c {box with y := n})
        (r : Safe c {box with x := n}) : Safe c box := by
    rintro q e ⟨h,z,x,b⟩
    rcases le_total (q.u-q.mean) (tick n) with i|i
    · exact l q e ⟨h,z,⟨x.1,i⟩,b⟩
    exact r q e ⟨h,z,⟨i,x.2⟩,b⟩

private theorem source_split (n : ℕ) (l : Safe c {box with j := n})
        (r : Safe c {box with i := n}) : Safe c box := by
    rintro q e ⟨h,z,x,b⟩
    rcases le_total q.b (cut n) with i|i
    · exact l q e ⟨h,z,x,⟨b.1,i⟩⟩
    exact r q e ⟨h,z,x,⟨i,b.2⟩⟩

private theorem verified (t : Cover c.w) (h : verify c box t = true) : Safe c box := by
    induction t generalizing box with
    | empty z Z =>
        simp only [verify,Bool.and_eq_true,decide_eq_true_eq] at h
        intro q e b
        have j := clip_ok e b h.1
        have l := Nat.cast_lt (α := ℝ) |>.mpr h.2
        unfold tick at j
        linarith only [l,j.1,j.2]
    | leaf v g w a f p => exact test_ok p (v := v) (g := g) (w := w) (a := a) (f := f) h
    | risk n _ _ l r =>
        rw [verify,Bool.and_eq_true] at h
        exact risk_split n (l h.1) (r h.2)
    | offset n _ _ l r =>
        rw [verify,Bool.and_eq_true] at h
        exact offset_split n (l h.1) (r h.2)
    | distance n _ _ l r =>
        rw [verify,Bool.and_eq_true] at h
        exact distance_split n (l h.1) (r h.2)
    | source n _ _ l r =>
        rw [verify,Bool.and_eq_true] at h
        exact source_split n (l h.1) (r h.2)

/- Certificate data. Tariffs are shared across the source intervals. -/

private def fineEarly : Model := ⟨7900,10700000,0,78125000,994664275,26500000,0,27500000,
    535400000,2013000000,180000000,39750,84980,10750,17500⟩

private def fineLate : Model := ⟨7900,10700000,0,78125000,994664275,26500000,0,27500000,
    535400000,2013000000,180000000,39750,84980,10750,19000⟩

private def refined : Model := ⟨7240,7000000,0,62500000,996506107,18900000,0,19500000,535400000,
    2013000000,180000000,59500,76750,10750,17750⟩

private def roughA : Model := ⟨13760,41280000,0,60000000,979571536,0,688000000,0,555000000,
    1676000000,690000000,39750,84980,7660,22000⟩

private def roughB : Model := ⟨12560,94200000,60000000,150000000,953991983,0,628000000,0,
    555000000,1676000000,690000000,39750,84980,7660,22000⟩

private def roughC : Model := ⟨10760,142500000,150000000,320000000,931229045,0,538000000,0,
    555000000,1676000000,690000000,39750,84980,7660,22000⟩

private def tariff0 : Ticket 12560 := by
    refine ⟨⟨138000,901969,25037281,84490930⟩,thresholds [
        69818,73422,75198,76440,77426,78266,79017,79709,80366,81003,
        81633,82270,82928,83622,84375,85218,86209,87458,89249,92893],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff1 : Ticket 7900 := by
    refine ⟨⟨144000,386864,7667184,69700017⟩,thresholds [
        75225,78461,80054,81166,82049,82802,83473,84093,84680,85250,
        85814,86383,86971,87591,88264,89018,89903,91018,92616,95868],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff2 : Ticket 13760 := by
    refine ⟨⟨136000,1392679,40643017,79354931⟩,thresholds [
        67674,71249,73013,74246,75226,76062,76808,77497,78151,78785,
        79413,80048,80703,81395,82145,82987,83976,85223,87013,90659],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff3 : Ticket 10760 := by
    refine ⟨⟨138000,908514,20832439,84039307⟩,thresholds [
        69770,73384,75164,76407,77394,78235,78985,79678,80335,80971,
        81601,82238,82895,83588,84340,85183,86172,87418,89204,92836],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff4 : Ticket 7900 := by
    refine ⟨⟨140000,827117,14681943,68762168⟩,thresholds [
        71215,74541,76179,77322,78230,79003,79694,80331,80934,81520,
        82099,82685,83289,83927,84618,85393,86303,87449,89092,92435],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff5 : Ticket 7900 := by
    refine ⟨⟨148000,141848,3211024,81480975⟩,thresholds [
        80113,83265,84816,85899,86759,87492,88146,88749,89321,89876,
        90425,90980,91552,92156,92811,93545,94407,95493,97050,100216],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff6 : Ticket 7900 := by
    refine ⟨⟨156000,37638,1007393,64779499⟩,thresholds [
        86532,89524,90998,92026,92843,93539,94159,94732,95276,95802,
        96324,96850,97394,97967,98589,99286,100104,101135,102613,105618],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff7 : Ticket 7240 := by
    refine ⟨⟨152000,55621,1316298,87917920⟩,thresholds [
        84547,87602,89106,90156,90990,91700,92334,92919,93473,94010,
        94542,95080,95634,96219,96854,97565,98399,99451,100958,104023],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff8 : Ticket 7900 := by
    refine ⟨⟨146000,234865,4979161,75591030⟩,thresholds [
        77688,80881,82453,83551,84422,85165,85827,86439,87018,87580,
        88137,88699,89279,89891,90554,91298,92172,93272,94849,98057],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff9 : Ticket 7900 := by
    refine ⟨⟨140000,590131,10960714,88131031⟩,thresholds [
        72775,76102,77740,78884,79792,80566,81257,81894,82498,83084,
        83664,84250,84854,85492,86183,86959,87869,89016,90660,94004],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff10 : Ticket 13760 := by
    refine ⟨⟨156000,101196,4853490,32596310⟩,thresholds [
        82021,85155,86700,87780,88638,89369,90022,90624,91195,91749,
        92298,92852,93424,94028,94683,95418,96280,97368,98927,102101],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff11 : Ticket 12560 := by
    refine ⟨⟨156000,65398,2859263,44557998⟩,thresholds [
        83710,86893,88460,89555,90424,91164,91825,92435,93013,93574,
        94129,94690,95268,95879,96541,97283,98154,99252,100825,104024],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff12 : Ticket 7900 := by
    refine ⟨⟨138000,1343401,22175541,62330882⟩,thresholds [
        68640,72013,73674,74833,75753,76538,77238,77884,78496,79090,
        79677,80271,80884,81530,82231,83017,83940,85102,86768,90158],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff13 : Ticket 7240 := by
    refine ⟨⟨148000,132247,2818260,85462270⟩,thresholds [
        80459,83596,85140,86218,87074,87803,88453,89054,89622,90174,
        90720,91272,91841,92442,93093,93823,94680,95760,97307,100454],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff14 : Ticket 10760 := by
    refine ⟨⟨156000,94793,3152397,34200478⟩,thresholds [
        82192,85369,86933,88024,88891,89629,90288,90896,91472,92031,
        92584,93142,93719,94327,94986,95725,96592,97685,99250,102433],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff15 : Ticket 7240 := by
    refine ⟨⟨150000,78077,1773200,92555037⟩,thresholds [
        82915,86011,87535,88598,89443,90163,90805,91397,91959,92503,
        93042,93587,94149,94742,95384,96105,96950,98016,99543,102649],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff16 : Ticket 7240 := by
    refine ⟨⟨156000,31470,797343,72882222⟩,thresholds [
        87297,90275,91740,92764,93576,94268,94886,95456,95996,96520,
        97038,97562,98102,98673,99291,99984,100797,101822,103291,106278],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff17 : Ticket 7900 := by
    refine ⟨⟨150000,93872,2240129,81862696⟩,thresholds [
        82099,85209,86740,87809,88658,89381,90027,90622,91187,91734,
        92276,92824,93389,93985,94631,95356,96206,97278,98814,101939],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff18 : Ticket 7900 := by
    refine ⟨⟨144000,308232,6287470,81982231⟩,thresholds [
        76236,79473,81066,82179,83062,83815,84487,85107,85694,86264,
        86828,87398,87986,88606,89279,90033,90918,92034,93633,96885],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff19 : Ticket 7240 := by
    refine ⟨⟨146000,218519,4372007,79502704⟩,thresholds [
        78050,81228,82793,83885,84753,85492,86151,86759,87336,87895,
        88448,89008,89584,90193,90853,91593,92461,93555,95123,98312],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff20 : Ticket 7900 := by
    refine ⟨⟨146000,186656,4069939,88664202⟩,thresholds [
        78687,81880,83453,84550,85422,86165,86828,87439,88019,88581,
        89138,89700,90280,90892,91556,92300,93174,94274,95852,99061],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff21 : Ticket 7900 := by
    refine ⟨⟨152000,52840,1351613,90921250⟩,thresholds [
        84708,87779,89291,90346,91185,91899,92536,93124,93681,94222,
        94757,95298,95855,96444,97082,97797,98637,99695,101212,104297],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff22 : Ticket 7900 := by
    refine ⟨⟨160000,10362,319937,83840452⟩,thresholds [
        92016,94936,96374,97378,98175,98854,99460,100019,100549,101063,
        101572,102086,102617,103176,103783,104463,105262,106268,107710,110644],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff23 : Ticket 7240 := by
    refine ⟨⟨158000,15642,427232,85972345⟩,thresholds [
        90267,93208,94656,95667,96469,97153,97763,98326,98859,99377,
        99889,100406,100940,101503,102114,102798,103602,104614,106065,109015],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff24 : Ticket 7900 := by
    refine ⟨⟨140000,660858,12090951,81181007⟩,thresholds [
        72255,75582,77220,78363,79271,80045,80736,81373,81977,82562,
        83142,83728,84332,84970,85661,86437,87347,88493,90137,93480],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff25 : Ticket 7900 := by
    refine ⟨⟨156000,20902,595864,94753904⟩,thresholds [
        88871,91865,93339,94369,95186,95882,96503,97077,97620,98147,
        98669,99196,99740,100314,100936,101633,102452,103484,104962,107970],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff26 : Ticket 7240 := by
    refine ⟨⟨148000,104910,2295518,99829546⟩,thresholds [
        81440,84577,86121,87199,88055,88785,89435,90036,90605,91157,
        91703,92255,92824,93425,94076,94806,95663,96743,98291,101438],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff27 : Ticket 7240 := by
    refine ⟨⟨152000,44004,1067965,102333948⟩,thresholds [
        85502,88558,90062,91112,91946,92657,93290,93875,94430,94967,
        95499,96037,96591,97177,97811,98522,99357,100409,101917,104982],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff28 : Ticket 7900 := by
    refine ⟨⟨134000,2020114,31083958,77444279⟩,thresholds [
        66066,69538,71248,72441,73389,74197,74917,75582,76213,76824,
        77429,78041,78671,79337,80059,80868,81818,83015,84730,88221],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff29 : Ticket 7240 := by
    refine ⟨⟨146000,173742,3571619,93112075⟩,thresholds [
        79043,82223,83788,84880,85748,86487,87146,87755,88331,88890,
        89444,90003,90580,91189,91849,92589,93458,94552,96120,99310],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff30 : Ticket 13760 := by
    refine ⟨⟨132000,2395990,62314364,88078705⟩,thresholds [
        64408,68083,69897,71166,72174,73034,73802,74511,75183,75835,
        76482,77135,77809,78522,79294,80161,81179,82463,84306,88062],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff31 : Ticket 7900 := by
    refine ⟨⟨138000,1076510,18331074,73823378⟩,thresholds [
        69694,73068,74729,75889,76809,77594,78294,78940,79553,80146,
        80734,81328,81941,82588,83289,84075,84998,86161,87828,91218],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff32 : Ticket 7900 := by
    refine ⟨⟨142000,452110,8739495,81747993⟩,thresholds [
        74259,77540,79156,80284,81179,81942,82623,83252,83847,84425,
        84997,85574,86170,86799,87481,88246,89143,90274,91895,95192],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff33 : Ticket 7900 := by
    refine ⟨⟨144000,345427,6945488,75612648⟩,thresholds [
        75730,78967,80560,81672,82556,83308,83980,84600,85187,85757,
        86321,86891,87478,88099,88771,89525,90410,91526,93124,96376],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff34 : Ticket 7900 := by
    refine ⟨⟨156000,66885,1679616,43751475⟩,thresholds [
        84194,87185,88657,89685,90501,91197,91817,92390,92932,93459,
        93980,94506,95049,95622,96244,96940,97758,98788,100265,103269],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff35 : Ticket 7900 := by
    refine ⟨⟨164000,3545,122464,91300855⟩,thresholds [
        96443,99294,100698,101678,102456,103119,103711,104257,104775,105276,
        105773,106275,106793,107339,107932,108596,109376,110358,111766,114630],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff36 : Ticket 7240 := by
    refine ⟨⟨144000,286334,5520437,86335431⟩,thresholds [
        76609,79831,81418,82525,83404,84153,84822,85438,86023,86590,
        87151,87718,88303,88920,89589,90339,91219,92328,93918,97151],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff37 : Ticket 7900 := by
    refine ⟨⟨140000,526664,9929854,95615403⟩,thresholds [
        73295,76623,78261,79405,80313,81087,81778,82415,83019,83605,
        84185,84771,85376,86014,86705,87481,88391,89538,91182,94527],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff38 : Ticket 7240 := by
    refine ⟨⟨156000,24905,646514,84781006⟩,thresholds [
        88228,91206,92672,93696,94508,95200,95818,96388,96928,97452,
        97971,98495,99035,99606,100224,100917,101730,102756,104225,107212],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff39 : Ticket 12560 := by
    refine ⟨⟨136000,1195693,31433552,89107073⟩,thresholds [
        68180,71836,73639,74899,75900,76753,77514,78217,78884,79530,
        80170,80817,81485,82189,82953,83810,84816,86084,87903,91603],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff40 : Ticket 7900 := by
    refine ⟨⟨144000,274877,5688171,88837599⟩,thresholds [
        76742,79979,81573,82686,83569,84322,84994,85614,86201,86771,
        87335,87905,88493,89114,89786,90541,91426,92542,94141,97394],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff41 : Ticket 7900 := by
    refine ⟨⟨148000,126341,2899526,88153183⟩,thresholds [
        80606,83758,85309,86392,87253,87986,88640,89243,89815,90370,
        90919,91474,92046,92650,93305,94039,94901,95988,97544,100711],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff42 : Ticket 7900 := by
    refine ⟨⟨150000,83556,2020895,88491831⟩,thresholds [
        82585,85696,87227,88296,89145,89868,90514,91110,91674,92222,
        92764,93311,93876,94473,95119,95843,96694,97766,99303,102428],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff43 : Ticket 7240 := by
    refine ⟨⟨150000,87689,1965918,85684859⟩,thresholds [
        82431,85527,87050,88114,88959,89678,90320,90913,91474,92019,
        92558,93102,93664,94257,94899,95620,96465,97531,99058,102163],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff44 : Ticket 7240 := by
    refine ⟨⟨150000,69479,1598402,99925233⟩,thresholds [
        83399,86495,88019,89083,89928,90647,91289,91882,92443,92988,
        93527,94072,94634,95227,95869,96590,97436,98501,100029,103134],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff45 : Ticket 7900 := by
    refine ⟨⟨140000,739631,13329218,74731309⟩,thresholds [
        71735,75061,76699,77842,78750,79524,80214,80851,81455,82041,
        82621,83206,83810,84448,85139,85914,86824,87971,89614,92957],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff46 : Ticket 7900 := by
    refine ⟨⟨146000,209434,4502975,81891115⟩,thresholds [
        78187,81381,82953,84051,84922,85665,86328,86939,87519,88081,
        88637,89199,89779,90392,91055,91799,92673,93773,95351,98559],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff47 : Ticket 7900 := by
    refine ⟨⟨148000,159159,3553660,75275889⟩,thresholds [
        79621,82772,84323,85406,86266,86999,87652,88256,88828,89382,
        89931,90486,91058,91662,92317,93051,93913,94999,96555,99720],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff48 : Ticket 7240 := by
    refine ⟨⟨152000,49486,1185994,94876146⟩,thresholds [
        85024,88080,89584,90634,91468,92178,92812,93397,93951,94489,
        95021,95558,96113,96698,97332,98043,98878,99930,101438,104503],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff49 : Ticket 7900 := by
    refine ⟨⟨136000,1249585,20724268,85962285⟩,thresholds [
        68694,72117,73802,74979,75913,76709,77420,78075,78697,79299,
        79896,80499,81120,81776,82488,83285,84222,85402,87093,90533],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff50 : Ticket 7900 := by
    refine ⟨⟨160000,8155,257928,97157975⟩,thresholds [
        92929,95850,97288,98292,99089,99769,100375,100934,101465,101979,
        102488,103002,103532,104092,104699,105380,106178,107185,108627,111562],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff51 : Ticket 7240 := by
    refine ⟨⟨154000,39518,973883,83264218⟩,thresholds [
        86162,89179,90663,91700,92523,93224,93849,94427,94974,95504,
        96029,96560,97107,97685,98311,99013,99837,100875,102363,105389],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff52 : Ticket 7900 := by
    refine ⟨⟨138000,962597,16647210,80274929⟩,thresholds [
        70222,73596,75257,76417,77338,78123,78823,79469,80082,80675,
        81263,81858,82470,83117,83818,84605,85528,86691,88358,91749],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff53 : Ticket 7900 := by
    refine ⟨⟨140000,469709,8989577,103675583⟩,thresholds [
        73815,77143,78782,79926,80834,81608,82299,82937,83541,84127,
        84707,85293,85897,86535,87227,88003,88913,90060,91705,95050],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff54 : Ticket 7900 := by
    refine ⟨⟨142000,403446,7914288,88662876⟩,thresholds [
        74772,78054,79669,80797,81693,82456,83137,83766,84361,84939,
        85511,86089,86685,87314,87996,88760,89658,90789,92410,95708],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff55 : Ticket 7900 := by
    refine ⟨⟨158000,13078,392904,96136370⟩,thresholds [
        90913,93870,95326,96342,97149,97837,98451,99017,99554,100074,
        100589,101110,101647,102214,102828,103517,104326,105345,106805,109776],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff56 : Ticket 7240 := by
    refine ⟨⟨148000,117819,2544209,92393226⟩,thresholds [
        80949,84087,85631,86709,87564,88294,88944,89545,90114,90665,
        91212,91763,92333,92933,93585,94315,95172,96251,97799,100946],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff57 : Ticket 13760 := by
    refine ⟨⟨140000,631551,21478081,84059804⟩,thresholds [
        71962,75445,77163,78364,79318,80132,80859,81530,82166,82783,
        83394,84012,84650,85323,86053,86872,87835,89048,90789,94335],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff58 : Ticket 7900 := by
    refine ⟨⟨136000,1743013,27563526,66660105⟩,thresholds [
        67090,70511,72196,73372,74306,75102,75812,76467,77088,77690,
        78287,78889,79511,80167,80878,81675,82611,83790,85481,88919],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff59 : Ticket 7900 := by
    refine ⟨⟨148000,100053,2359863,103015687⟩,thresholds [
        81591,84744,86296,87379,88240,88973,89627,90231,90803,91358,
        91907,92462,93035,93639,94294,95028,95891,96977,98534,101702],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff60 : Ticket 7900 := by
    refine ⟨⟨152000,66761,1663427,77923267⟩,thresholds [
        83749,86819,88330,89385,90223,90937,91574,92162,92719,93260,
        93795,94335,94893,95481,96119,96834,97674,98732,100248,103332],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff61 : Ticket 7900 := by
    refine ⟨⟨156000,29795,817911,75532388⟩,thresholds [
        87467,90461,91934,92963,93780,94476,95097,95670,96213,96740,
        97261,97788,98332,98906,99527,100225,101043,102074,103553,106559],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff62 : Ticket 7240 := by
    refine ⟨⟨152000,62482,1460085,81428117⟩,thresholds [
        84069,87124,88628,89678,90512,91222,91856,92440,92994,93532,
        94064,94601,95156,95741,96375,97086,97921,98972,100479,103544],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff63 : Ticket 12560 := by
    refine ⟨⟨142000,399650,12824219,89513829⟩,thresholds [
        74135,77639,79367,80573,81532,82348,83077,83750,84388,85007,
        85619,86238,86877,87551,88282,89102,90064,91276,93015,96552],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff64 : Ticket 10760 := by
    refine ⟨⟨134000,1411319,29800238,101946963⟩,thresholds [
        67046,70772,72607,73889,74907,75775,76550,77264,77941,78598,
        79249,79906,80584,81299,82075,82944,83965,85252,87095,90844],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff65 : Ticket 7900 := by
    refine ⟨⟨136000,1560978,25081236,72605018⟩,thresholds [
        67625,71047,72731,73908,74842,75638,76348,77003,77624,78227,
        78823,79426,80047,80703,81415,82212,83148,84328,86018,89458],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff66 : Ticket 7900 := by
    refine ⟨⟨142000,566667,10635290,69375617⟩,thresholds [
        73234,76514,78129,79257,80152,80915,81596,82224,82819,83397,
        83968,84546,85142,85770,86452,87216,88114,89244,90865,94161],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff67 : Ticket 7900 := by
    refine ⟨⟨156000,23537,662601,87898165⟩,thresholds [
        88403,91397,92871,93900,94717,95413,96034,96608,97151,97678,
        98200,98727,99270,99844,100466,101163,101982,103014,104492,107500],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff68 : Ticket 7900 := by
    refine ⟨⟨156000,18553,535578,102091247⟩,thresholds [
        89339,92334,93808,94837,95655,96351,96972,97546,98089,98616,
        99138,99665,100209,100783,101405,102103,102922,103953,105432,108440],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff69 : Ticket 7240 := by
    refine ⟨⟨142000,469511,8473920,79554178⟩,thresholds [
        74135,77402,79010,80132,81024,81783,82461,83086,83678,84253,
        84822,85397,85989,86615,87293,88054,88946,90071,91682,94960],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff70 : Ticket 7240 := by
    refine ⟨⟨144000,255406,4992824,93480879⟩,thresholds [
        77113,80336,81922,83029,83908,84658,85326,85943,86527,87094,
        87656,88222,88807,89424,90093,90844,91724,92833,94423,97656],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff71 : Ticket 7240 := by
    refine ⟨⟨146000,194909,3952890,86061178⟩,thresholds [
        78546,81726,83290,84383,85250,85989,86648,87257,87833,88393,
        88946,89505,90082,90691,91351,92091,92959,94054,95622,98811],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff72 : Ticket 7240 := by
    refine ⟨⟨146000,154790,3225225,100682648⟩,thresholds [
        79540,82720,84285,85378,86245,86984,87644,88252,88829,89388,
        89942,90501,91078,91687,92347,93087,93956,95050,96619,99809],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff73 : Ticket 7240 := by
    refine ⟨⟨148000,148352,3119807,79011377⟩,thresholds [
        79969,83105,84649,85727,86583,87312,87962,88563,89131,89683,
        90229,90781,91350,91951,92602,93332,94189,95268,96815,99962],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff74 : Ticket 7240 := by
    refine ⟨⟨150000,98432,2178365,79281541⟩,thresholds [
        81947,85043,86566,87630,88474,89194,89836,90428,90989,91534,
        92073,92617,93179,93772,94414,95135,95980,97046,98572,101677],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff75 : Ticket 7240 := by
    refine ⟨⟨156000,28004,718192,78624495⟩,thresholds [
        87762,90740,92206,93230,94042,94734,95352,95922,96462,96986,
        97504,98028,98569,99139,99757,100450,101264,102289,103758,106745],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff76 : Ticket 7240 := by
    refine ⟨⟨156000,22139,581684,91374176⟩,thresholds [
        88693,91672,93138,94162,94974,95667,96284,96854,97395,97919,
        98437,98961,99502,100072,100690,101383,102197,103222,104692,107679],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff77 : Ticket 12560 := by
    refine ⟨⟨132000,2346189,54030154,89642773⟩,thresholds [
        64263,68026,69883,71180,72211,73090,73874,74599,75285,75952,
        76611,77278,77966,78693,79480,80364,81401,82709,84584,88402],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff78 : Ticket 10760 := by
    refine ⟨⟨140000,605871,14869056,86718255⟩,thresholds [
        71953,75514,77267,78492,79464,80293,81032,81714,82361,82988,
        83609,84236,84883,85566,86306,87136,88110,89337,91096,94672],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff79 : Ticket 7900 := by
    refine ⟨⟨134000,2255126,34139691,71071557⟩,thresholds [
        65523,68995,70705,71898,72846,73653,74374,75039,75669,76280,
        76885,77496,78127,78793,79514,80323,81273,82470,84185,87675],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff80 : Ticket 7900 := by
    refine ⟨⟨138000,1202940,20168543,67856157⟩,thresholds [
        69167,72541,74201,75361,76281,77066,77766,78412,79024,79618,
        80206,80800,81413,82059,82760,83546,84469,85632,87298,90688],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff81 : Ticket 7900 := by
    refine ⟨⟨146000,263216,5502051,69739095⟩,thresholds [
        77189,80382,81954,83051,83922,84665,85327,85939,86518,87080,
        87636,88199,88778,89390,90054,90797,91671,92771,94348,97555],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff82 : Ticket 7900 := by
    refine ⟨⟨148000,178484,3930559,69504285⟩,thresholds [
        79128,82279,83830,84913,85773,86505,87159,87762,88334,88889,
        89438,89992,90564,91168,91823,92557,93418,94504,96060,99225],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff83 : Ticket 7900 := by
    refine ⟨⟨150000,118275,2747453,69949692⟩,thresholds [
        81127,84236,85767,86836,87684,88407,89053,89648,90212,90760,
        91302,91849,92414,93010,93656,94380,95230,96302,97838,100962],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff84 : Ticket 7900 := by
    refine ⟨⟨150000,74333,1822054,95606463⟩,thresholds [
        83071,86182,87714,88783,89632,90356,91001,91597,92162,92709,
        93251,93799,94364,94960,95607,96331,97182,98254,99791,102917],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff85 : Ticket 7900 := by
    refine ⟨⟨152000,59412,1499903,84192117⟩,thresholds [
        84228,87299,88810,89866,90704,91418,92055,92643,93200,93741,
        94276,94816,95374,95962,96600,97316,98155,99213,100730,103814],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff86 : Ticket 7900 := by
    refine ⟨⟨152000,46970,1217300,98136598⟩,thresholds [
        85188,88260,89772,90827,91665,92380,93017,93605,94162,94703,
        95238,95779,96337,96925,97563,98279,99119,100177,101694,104779],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff87 : Ticket 7900 := by
    refine ⟨⟨160000,6405,207504,112379573⟩,thresholds [
        93842,96764,98202,99207,100004,100684,101290,101850,102380,102894,
        103403,103918,104448,105008,105615,106296,107095,108102,109545,112480],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff88 : Ticket 7240 := by
    refine ⟨⟨142000,374234,6948995,93487397⟩,thresholds [
        75156,78424,80032,81155,82046,82806,83483,84109,84701,85276,
        85845,86420,87013,87639,88317,89077,89970,91095,92707,95985],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff89 : Ticket 7240 := by
    refine ⟨⟨154000,35151,877031,89820809⟩,thresholds [
        86634,89650,91135,92172,92995,93696,94322,94899,95446,95977,
        96502,97032,97580,98158,98784,99486,100310,101348,102836,105862],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff90 : Ticket 7240 := by
    refine ⟨⟨158000,12337,345020,99652469⟩,thresholds [
        91186,94128,95576,96587,97390,98074,98684,99247,99780,100298,
        100810,101328,101861,102425,103035,103720,104524,105536,106987,109938],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff91 : Ticket 13760 := by
    refine ⟨⟨140000,345214,12992338,128482128⟩,thresholds [
        74684,78176,79899,81104,82061,82877,83605,84278,84916,85535,
        86147,86767,87406,88081,88813,89634,90599,91815,93560,97114],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff92 : Ticket 7900 := by
    refine ⟨⟨132000,2910143,42141987,75524755⟩,thresholds [
        63939,67463,69198,70409,71371,72190,72922,73597,74236,74856,
        75471,76091,76731,77407,78139,78960,79924,81139,82880,86422],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff93 : Ticket 7900 := by
    refine ⟨⟨136000,1397044,22806350,79029084⟩,thresholds [
        68159,71582,73267,74443,75378,76174,76884,77539,78161,78763,
        79360,79962,80584,81240,81951,82749,83685,84865,86556,89996],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff94 : Ticket 7900 := by
    refine ⟨⟨138000,860301,15109340,87227268⟩,thresholds [
        70749,74124,75785,76945,77866,78651,79351,79997,80610,81204,
        81792,82386,82999,83646,84347,85134,86057,87220,88887,92279],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff95 : Ticket 7900 := by
    refine ⟨⟨140000,1032573,17779608,58103825⟩,thresholds [
        70175,73501,75138,76281,77188,77962,78652,79289,79892,80478,
        81057,81642,82246,82884,83575,84350,85259,86405,88048,91389],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff96 : Ticket 7900 := by
    refine ⟨⟨142000,506308,9643965,75330865⟩,thresholds [
        73746,77027,78642,79770,80666,81429,82109,82738,83333,83911,
        84483,85060,85656,86285,86967,87731,88628,89759,91380,94677],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff97 : Ticket 7900 := by
    refine ⟨⟨140000,418647,8132790,112348117⟩,thresholds [
        74335,77664,79303,80447,81355,82130,82821,83458,84062,84648,
        85228,85815,86419,87057,87749,88525,89435,90583,92228,95573],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff98 : Ticket 7900 := by
    refine ⟨⟨142000,359799,7162296,96106238⟩,thresholds [
        75285,78567,80183,81311,82207,82970,83651,84280,84876,85453,
        86025,86603,87199,87828,88511,89275,90173,91304,92926,96224],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff99 : Ticket 7900 := by
    refine ⟨⟨144000,244972,5142474,96214572⟩,thresholds [
        77248,80486,82080,83192,84076,84829,85501,86121,86709,87279,
        87843,88413,89001,89621,90294,91048,91934,93050,94649,97903],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff100 : Ticket 7900 := by
    refine ⟨⟨146000,294815,6075983,64304831⟩,thresholds [
        76690,79883,81454,82551,83422,84165,84827,85439,86018,86580,
        87136,87698,88278,88890,89553,90297,91170,92270,93847,97054],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff101 : Ticket 7900 := by
    refine ⟨⟨148000,112465,2616640,95319989⟩,thresholds [
        81098,84251,85802,86886,87746,88479,89133,89737,90309,90864,
        91413,91968,92540,93145,93800,94534,95396,96482,98039,101206],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff102 : Ticket 7900 := by
    refine ⟨⟨150000,105402,2481649,75690878⟩,thresholds [
        81613,84723,86253,87322,88171,88894,89540,90135,90700,91247,
        91789,92336,92901,93497,94143,94868,95718,96790,98326,101450],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff103 : Ticket 7900 := by
    refine ⟨⟨152000,74981,1843776,72082364⟩,thresholds [
        83269,86339,87850,88905,89743,90456,91093,91681,92238,92779,
        93313,93854,94411,95000,95637,96353,97192,98250,99766,102850],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff104 : Ticket 7900 := by
    refine ⟨⟨154000,42128,1109424,79864022⟩,thresholds [
        85856,88887,90379,91421,92249,92954,93583,94163,94713,95247,
        95775,96308,96859,97440,98070,98776,99605,100649,102146,105191],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff105 : Ticket 7900 := by
    refine ⟨⟨154000,37461,999289,86208846⟩,thresholds [
        86330,89361,90854,91896,92723,93428,94057,94638,95188,95722,
        96250,96784,97334,97915,98545,99251,100080,101125,102622,105668],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff106 : Ticket 7900 := by
    refine ⟨⟨156000,146331,3356582,24743542⟩,thresholds [
        80923,83912,85383,86410,87225,87920,88540,89112,89654,90180,
        90701,91227,91769,92342,92963,93659,94476,95505,96981,99981],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff107 : Ticket 7900 := by
    refine ⟨⟨156000,53226,1371264,51264012⟩,thresholds [
        85129,88121,89593,90621,91438,92133,92754,93327,93870,94396,
        94917,95444,95987,96560,97182,97878,98696,99727,101204,104208],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff108 : Ticket 7900 := by
    refine ⟨⟨156000,16459,481111,109945182⟩,thresholds [
        89807,92802,94277,95306,96123,96820,97441,98015,98558,99086,
        99607,100135,100678,101253,101875,102572,103391,104423,105903,108911],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff109 : Ticket 7900 := by
    refine ⟨⟨164000,3140,109749,98118194⟩,thresholds [
        96888,99740,101144,102124,102903,103566,104158,104704,105221,105723,
        106220,106722,107240,107786,108379,109043,109823,110805,112214,115077],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff110 : Ticket 7240 := by
    refine ⟨⟨142000,333799,6286483,101257234⟩,thresholds [
        75667,78935,80543,81666,82557,83317,83995,84620,85213,85788,
        86357,86932,87525,88151,88829,89589,90482,91607,93219,96498],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff111 : Ticket 7240 := by
    refine ⟨⟨148000,166325,3451603,73007353⟩,thresholds [
        79479,82615,84159,85236,86092,86821,87471,88072,88640,89192,
        89738,90290,90859,91459,92110,92840,93697,94777,96324,99470],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff112 : Ticket 7240 := by
    refine ⟨⟨148000,93362,2069868,107807450⟩,thresholds [
        81930,85068,86612,87690,88546,89276,89926,90527,91096,91648,
        92194,92746,93315,93916,94568,95298,96155,97235,98783,101930],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff113 : Ticket 7240 := by
    refine ⟨⟨152000,70156,1618726,75376461⟩,thresholds [
        83591,86647,88150,89200,90033,90744,91377,91962,92516,93053,
        93585,94123,94677,95262,95896,96607,97442,98493,100000,103065],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff114 : Ticket 7240 := by
    refine ⟨⟨156000,35349,884769,67524700⟩,thresholds [
        86831,89809,91275,92298,93110,93802,94420,94990,95530,96053,
        96572,97096,97636,98206,98824,99517,100331,101355,102824,105811],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff115 : Ticket 7240 := by
    refine ⟨⟨156000,19668,523045,98435363⟩,thresholds [
        89159,92138,93604,94628,95440,96133,96751,97321,97861,98385,
        98904,99428,99968,100539,101157,101850,102664,103689,105159,108147],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff116 : Ticket 7240 := by
    refine ⟨⟨156000,17465,470087,105986965⟩,thresholds [
        89625,92604,94070,95094,95907,96599,97217,97787,98327,98851,
        99370,99894,100435,101005,101624,102317,103131,104156,105626,108614],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff117 : Ticket 13760 := by
    refine ⟨⟨132000,3018087,75122824,73493721⟩,thresholds [
        63261,66932,68744,70010,71017,71876,72643,73351,74022,74674,
        75319,75972,76645,77357,78128,78994,80011,81293,83134,86886],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff118 : Ticket 13760 := by
    refine ⟨⟨136000,1238621,36917816,86683240⟩,thresholds [
        68232,71809,73574,74808,75789,76625,77372,78061,78715,79349,
        79978,80613,81268,81961,82712,83554,84544,85791,87582,91230],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff119 : Ticket 12560 := by
    refine ⟨⟨138000,799551,22642665,92298720⟩,thresholds [
        70381,73986,75763,77005,77991,78832,79583,80276,80932,81569,
        82200,82838,83495,84190,84942,85787,86778,88027,89818,93463],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff120 : Ticket 12560 := by
    refine ⟨⟨140000,601473,17964590,87181568⟩,thresholds [
        71993,75546,77298,78522,79494,80323,81062,81745,82392,83019,
        83641,84269,84917,85601,86342,87174,88150,89381,91145,94735],
        ?_,?_,?_⟩ <;> decide +kernel

private def tariff121 : Ticket 12560 := by
    refine ⟨⟨144000,233908,8205810,99594560⟩,thresholds [
        76786,80244,81948,83138,84083,84888,85607,86271,86900,87510,
        88114,88724,89354,90019,90739,91547,92496,93691,95405,98890],
        ?_,?_,?_⟩ <;> decide +kernel

private def cellsearlyH0 : Cover 7900 :=
    (.source 80000
      (.risk 290000000
        (.source 68000
          (.distance 5791503906
            (.risk 265000000
              (.leaf ⟨4099824246,4934814463,10948,15080,60698,68000,18477421003,103676029749,
                  1286019433,1403279457,79690981,0,1500000⟩ (.smooth 3 67 148244649 95592896 315932)
                  ⟨3336780000,3009744,43526534⟩ 19732335875 17676231137 tariff92)
              (.leaf ⟨4041430537,4838982170,11331,15313,61081,68000,19757745988,106393827210,
                  1286019433,1396655371,94663347,0,1500000⟩ (.smooth 4 65 146915675 99078581 305825)
                  ⟨3374817000,2588333,31837600⟩ 16722493950 14834598124 tariff28))
            (.risk 265000000
              (.offset 4583431693
                (.leaf ⟨4172234470,4583431693,12832,15269,62582,68000,25728066197,105876212210,
                    1286019433,1371227935,73036895,0,1500000⟩ (.smooth 3 69 141863322 83501396
                        269264)
                    ⟨3434631000,2186979,31386996⟩ 14568769234 12922463477 tariff4)
                (.risk 240000000
                  (.leaf ⟨4583431693,4994628916,11187,13624,60937,68000,19265972674,87944467647,
                      1286019433,1399139299,58174447,0,1500000⟩ (.smooth 2 82 147413401
                          63584777 309587)
                      ⟨3409631000,2343212,35320857⟩ 15577493775 13751653659 tariff28)
                  (.leaf ⟨4583431693,4952887518,11354,13624,61104,68000,19837484060,87944467647,
                      1286019433,1396259366,66284390,0,1500000⟩ (.smooth 3 82 146836392
                          63080155 305229)
                      ⟨3434631000,2098098,29247364⟩ 14054682890 12413876430 tariff28)))
              (.leaf ⟨4115097595,4900710769,11563,15497,61313,68000,20577462483,108580702376,
                  1286019433,1392670091,91958138,0,1500000⟩ (.smooth 4 67 146118660 93072683 299863)
                  ⟨3496594000,1690562,21430396⟩ 11728315994 10553782321 tariff79)))
          (.distance 5791503906
            (.leaf ⟨4041430537,4934814463,10948,15313,68000,80000,26665429687,260069903736,
                1128035306,1286022590,76419178,0,1500000⟩ (.smooth 4 65 125506739 73744083 170284)
                ⟨3349817000,2952287,39868607⟩ 18902175913 16803448168 tariff12)
            (.risk 265000000
              (.leaf ⟨4172234470,4994628916,11187,15269,68000,80000,27566982936,258506596521,
                  1128035306,1286022590,61345174,0,1500000⟩ (.smooth 3 69 125506739 65866923 170284)
                  ⟨3434631000,2186979,31386996⟩ 14568769234 12922463477 tariff12)
              (.leaf ⟨4115097595,4900710769,11563,15497,68000,80000,29037314576,266697339864,
                  1128035306,1286022590,74801269,0,1500000⟩ (.smooth 4 67 125506739 69699310 170284)
                  ⟨3484631000,1783576,22214799⟩ 12055281788 10725652496 tariff4))))
        (.offset 4374856466
          (.source 68000
            (.distance 5791503906
              (.leaf ⟨3901178911,4374856466,13188,15874,62938,68000,27401490844,113175274325,
                  1286019433,1365318979,45966362,399334202,1500000⟩ (.cone 13121 1517809426 9157787)
                  ⟨3424817000,2160840,23476401⟩ 14094385470 12564425696 tariff12)
              (.risk 315000000
                (.leaf ⟨4057936231,4374856466,13666,15726,63416,68000,29828684618,111353169704,
                    1286019433,1357456813,92536936,0,1500000⟩ (.smooth 5 65 139159682 89654169
                        250891)
                    ⟨3509631000,1595281,18422080⟩ 10888749826 9696481444 tariff1)
                (.leaf ⟨3977869121,4374856466,13666,16046,63416,68000,29828684618,115323071718,
                    1286019433,1357456813,43950318,387556755,1500000⟩ (.cone 13670 1524732235
                        7900510)
                    ⟨3534631000,1422067,15214070⟩ 9816668445 8749328443 tariff12)))
            (.leaf ⟨3901178911,4374856466,13188,16353,68000,80000,36176633419,299507893015,
                1128035306,1286022590,41738994,376141263,1500000⟩ (.cone 13121 1517809426 7067645)
                ⟨3512622000,1543615,17671599⟩ 11349420913 9485981816 tariff12))
          (.source 68000
            (.distance 5791503906
              (.leaf ⟨4374856466,4785742007,11544,13980,61294,68000,20509029220,91597283024,
                  1286019433,1392995704,115887601,0,1500000⟩ (.smooth 7 75 146183708 75374980
                      300347)
                  ⟨3424817000,2160840,23476401⟩ 14094385470 12564425696 tariff28)
              (.risk 315000000
                (.leaf ⟨4374856466,4848534020,11771,14458,61521,68000,21342244808,96696337119,
                    1286019433,1389114397,88979520,0,1500000⟩ (.smooth 5 75 145409173 74597119
                        294617)
                    ⟨3509631000,1595281,18422080⟩ 10888749826 9696481444 tariff12)
                (.leaf ⟨4374856466,4796357271,11980,14458,61730,68000,22140356744,96696337119,
                    1286019433,1385557994,114577730,0,1500000⟩ (.smooth 7 75 144701067 73888208
                        289439)
                    ⟨3534631000,1422067,15214070⟩ 9816668445 8749328443 tariff12)))
            (.leaf ⟨4374856466,4848534020,11293,14458,68000,80000,27974986092,231128945407,
                1128035306,1286022590,98002167,0,1500000⟩ (.smooth 7 75 125506739 55540453 170284)
                ⟨3488696000,1717956,18990924⟩ 12107345993 9715123588 tariff58))))
      (.risk 290000000
        (.leaf ⟨4041430537,4994628916,10750,15792,80000,92000,47174888901,697241558839,
            1002531179,1128035976,54188660,0,1500000⟩ (.smooth 4 65 97571678 44452569 62182)
            ⟨3413696000,2358450,32423973⟩ 16254857951 12958020054 tariff4)
        (.leaf ⟨3901178911,4848534020,11293,16353,80000,92000,51598432140,763777338509,
            1002531179,1128035976,34286581,329932678,1500000⟩ (.cone 13121 1517809426 3873344)
            ⟨3562622000,1263898,12687832⟩ 9452332450 7952112102 tariff4)))

private theorem partearlyH0 : Safe fineEarly ⟨220000000,350000000,3375000000,6750000000,
    5671875000,5911132812,60500,92000⟩ :=
    verified cellsearlyH0 (by decide +kernel)

private def cellsearlyH1 : Cover 7900 :=
    (.distance 6030761718
      (.risk 265000000
        (.offset 4649266209
          (.leaf ⟨4244089048,4649266209,13047,15460,62797,68000,26725542303,108138047244,
              1286019433,1367653833,70792333,0,1500000⟩ (.smooth 3 71 141159421 78390477 264402)
              ⟨3519446000,1568084,23557224⟩ 10966936306 9691355715 tariff4)
          (.risk 240000000
            (.distance 5970947265
              (.leaf ⟨4649266209,5024536143,11546,13600,61296,68000,20516221637,87702574026,
                  1286019433,1392961422,56151932,0,1500000⟩ (.smooth 2 84 146176859 59231816 300296)
                  ⟨3475006000,1847663,28422542⟩ 12258746606 11491588778 tariff28)
              (.source 64708
                (.leaf ⟨4649266209,5054443369,11666,13839,61416,64708,20952571245,71472454395,
                    1336603505,1390907299,55921829,0,1500000⟩ (.smooth 2 84 145766730 58889738
                        297253)
                    ⟨3529913000,1525636,23622081⟩ 10387909982 9747540014 tariff28)
                (.leaf ⟨4649266209,5054443369,11666,13839,64708,68000,24840500307,90135939299,
                    1286019433,1336609115,50049665,0,1500000⟩ (.smooth 2 84 135110582 50251104
                        224895)
                    ⟨3529913000,1525636,23622081⟩ 10387909982 9747540014 tariff12)))
            (.leaf ⟨4649266209,5013519383,11590,13839,61340,68000,20675115803,90135939299,
                1286019433,1392207612,64463934,0,1500000⟩ (.smooth 3 84 146026293 59106153 299176)
                ⟨3544446000,1433821,20245244⟩ 10100024488 8954062345 tariff28)))
        (.offset 4575260102
          (.leaf ⟨4188155805,4575260102,13343,15683,63093,68000,28165147334,110828250210,
              1286019433,1362760564,84273448,0,1500000⟩ (.smooth 4 70 140198227 79479390 257852)
              ⟨3569446000,1273304,16585464⟩ 9084787755 8059695036 tariff4)
          (.leaf ⟨4575260102,4962364399,11795,14135,61545,68000,21432360740,93226047453,
              1286019433,1388705174,79135414,0,1500000⟩ (.smooth 4 82 145327616 61767150 294017)
              ⟨3569446000,1273304,16585464⟩ 9084787755 8059695036 tariff28)))
      (.risk 265000000
        (.offset 4714840090
          (.leaf ⟨4315422356,4714840090,13263,15653,63013,68000,27768270826,110463215409,
              1286019433,1364079957,67875613,0,1500000⟩ (.smooth 3 74 140457112 71597896 259606)
              ⟨3629260000,1059557,16125960⟩ 7866880346 6986045161 tariff12)
          (.risk 240000000
            (.distance 6090576172
              (.source 64768
                (.leaf ⟨4714840090,5084350596,11785,13816,61535,64768,21394764695,71597341267,
                    1335649454,1388875657,54462128,0,1500000⟩ (.smooth 2 86 145361590 55470777
                        294267)
                    ⟨3584821000,1255292,19563406⟩ 8799562210 8266920589 tariff79)
                (.leaf ⟨4714840090,5084350596,11785,13816,64768,68000,25307438047,89899386344,
                    1286019433,1335655003,48860117,0,1500000⟩ (.smooth 2 86 134926539 47381302
                        223757)
                    ⟨3584821000,1255292,19563406⟩ 8799562210 8266920589 tariff12))
              (.source 64828
                (.offset 4914548956
                  (.leaf ⟨4714840090,4914548956,12704,14055,62454,64828,25152685400,73767903389,
                      1334696631,1373363762,52789883,0,1500000⟩ (.smooth 2 86 142284700
                          53037617 272202)
                      ⟨3639728000,1029220,16145283⟩ 7456523201 7015049539 tariff12)
                  (.leaf ⟨4914548956,5114257823,11905,13256,61655,64828,21850457614,67670105848,
                      1334696631,1386832332,50411977,0,1500000⟩ (.smooth 2 93 144954622
                          45576685 291286)
                      ⟨3639728000,1029220,16145283⟩ 7456523201 7015049539 tariff28))
                (.leaf ⟨4714840090,5114257823,11905,14055,64828,68000,25786182993,92382461559,
                    1286019433,1334702120,48763292,0,1500000⟩ (.smooth 2 86 134742845 47243107
                        222623)
                    ⟨3639728000,1029220,16145283⟩ 7456523201 7015049539 tariff28)))
            (.distance 6090576172
              (.leaf ⟨4714840090,5043823427,11947,13816,61697,68000,22012313590,89899386344,
                  1286019433,1386118443,62489234,0,1500000⟩ (.smooth 3 86 144812556 55033748 290250)
                  ⟨3609821000,1119231,16125531⟩ 7953916941 7477536890 tariff28)
              (.leaf ⟨4714840090,5074119849,12065,14055,61815,68000,22473729705,92382461559,
                  1286019433,1384116284,62249420,0,1500000⟩ (.smooth 3 86 144414447 54717629 287359)
                  ⟨3664728000,916519,13290632⟩ 6749296997 6354973828 tariff58))))
        (.offset 4642295124
          (.leaf ⟨4260642866,4642295124,13553,15872,63303,68000,29235343063,113150491549,
              1286019433,1359308070,82065222,0,1500000⟩ (.smooth 4 72 139521795 74600119 253305)
              ⟨3679260000,855881,11291236⟩ 6540925782 5836886448 tariff4)
          (.leaf ⟨4642295124,5023947381,12027,14345,61777,68000,22324054318,95470474106,
              1286019433,1384760480,77279464,0,1500000⟩ (.smooth 4 84 144542486 57872752 288287)
              ⟨3672083000,869732,11214234⟩ 6549900039 5792540593 tariff65))))

private theorem partearlyH1 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    5911132812,6150390625,60500,68000⟩ :=
    verified cellsearlyH1 (by decide +kernel)

private def cellsearlyH2 : Cover 7900 :=
    (.distance 6030761718
      (.risk 265000000
        (.offset 4649266209
          (.leaf ⟨4244089048,4649266209,13047,15460,68000,80000,35503688349,265352910966,
              1128035306,1286022590,59892929,0,1500000⟩ (.smooth 3 71 125506739 62236312 170284)
              ⟨3519446000,1568084,23557224⟩ 10966936306 9691355715 tariff4)
          (.leaf ⟨4649266209,5054443369,11426,13839,68000,80000,28494108217,211979002344,
              1128035306,1286022590,52158816,0,1500000⟩ (.smooth 3 84 125506739 42901029 170284)
              ⟨3519446000,1568084,23557224⟩ 10966936306 9691355715 tariff28))
        (.leaf ⟨4188155805,4962364399,11795,15683,68000,80000,29977116345,273546428410,
            1128035306,1286022590,72532360,0,1500000⟩ (.smooth 4 70 125506739 64027039 170284)
            ⟨3569446000,1273304,16585464⟩ 9084787755 8059695036 tariff12))
      (.risk 265000000
        (.offset 4714840090
          (.leaf ⟨4315422356,4714840090,13263,15653,68000,80000,36538939355,272431448534,
              1128035306,1286022590,57857100,0,1500000⟩ (.smooth 3 74 125506739 57146739 170284)
              ⟨3629260000,1059557,16125960⟩ 7866880346 6986045161 tariff4)
          (.source 74000
            (.risk 240000000
              (.leaf ⟨4714840090,5114257823,11666,14055,68000,74000,29451439118,141823666337,
                  1202286749,1286022590,43978792,0,1500000⟩ (.smooth 2 86 125506739 40492562 170284)
                  ⟨3604260000,1138903,18216377⟩ 8402077539 7422278635 tariff12)
              (.leaf ⟨4714840090,5074119849,11826,14055,68000,74000,30104614342,141823666337,
                  1202286749,1286022590,51195429,0,1500000⟩ (.smooth 3 86 125506739 40492562 170284)
                  ⟨3629260000,1014410,14995837⟩ 7593767002 6718419709 tariff12))
            (.leaf ⟨4714840090,5114257823,11666,14055,74000,80000,40180161251,218496630692,
                1128035306,1202288018,42827610,0,1500000⟩ (.smooth 3 86 110307739 30286107 102769)
                ⟨3629260000,1059557,16125960⟩ 7866880346 6986045161 tariff4)))
        (.leaf ⟨4260642866,5023947381,12027,15872,68000,80000,30942443066,280662913625,
            1128035306,1286022590,71118942,0,1500000⟩ (.smooth 4 72 125506739 60493494 170284)
            ⟨3679260000,855881,11291236⟩ 6540925782 5836886448 tariff93)))

private theorem partearlyH2 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    5911132812,6150390625,68000,80000⟩ :=
    verified cellsearlyH2 (by decide +kernel)

private def cellsearlyH3 : Cover 7900 :=
    (.source 68000
      (.distance 6030761718
        (.offset 4482515828
          (.leaf ⟨4053822240,4482515828,13714,16221,63464,68000,30084514469,117542001921,
              1286019433,1356671812,118066017,0,1500000⟩ (.smooth 7 65 139006259 89470426 249873)
              ⟨3619446000,1053924,12110851⟩ 7674847430 6851482832 tariff4)
          (.risk 315000000
            (.leaf ⟨4482515828,4911209415,11999,14506,61749,68000,22214428214,97220931335,
                1286019433,1385235495,85362612,0,1500000⟩ (.smooth 5 79 144636931 66317069 288973)
                ⟨3594446000,1135822,13710522⟩ 8212105150 7295791718 tariff12)
            (.leaf ⟨4482515828,4860054432,12204,14506,61954,68000,23030144639,97220931335,
                1286019433,1381764464,110932478,0,1500000⟩ (.smooth 7 79 143947430 65683644 283991)
                ⟨3619446000,1009627,11285645⟩ 7411866889 6594279957 tariff12)))
        (.risk 315000000
          (.leaf ⟨4205841796,4973774913,12227,16091,61977,68000,23123581499,115890395910,
              1286019433,1381376006,91933050,0,1500000⟩ (.smooth 5 70 143870356 83499622 283438)
              ⟨3704260000,761597,9309884⟩ 5930640209 5302932289 tariff12)
          (.offset 4526343221
            (.leaf ⟨4129083996,4526343221,14017,16398,63767,68000,31753235458,119821201194,
                1286019433,1351735322,114392059,0,1500000⟩ (.smooth 7 68 138043170 81445025 243543)
                ⟨3729260000,675364,7644019⟩ 5373022906 4814356936 tariff1)
            (.leaf ⟨4526343221,4923602445,12428,14809,62178,68000,23957065339,100586279990,
                1286019433,1377989558,109604582,0,1500000⟩ (.smooth 7 80 143199217 63265765 278647)
                ⟨3729260000,675364,7644019⟩ 5373022906 4814356936 tariff12))))
      (.distance 6030761718
        (.offset 4482515828
          (.leaf ⟨4053822240,4482515828,13714,16221,68000,80000,38782682345,294229581389,
              1128035306,1286022590,105283619,0,1500000⟩ (.smooth 7 65 125506739 73744083 170284)
              ⟨3619446000,1053924,12110851⟩ 7674847430 6851482832 tariff1)
          (.leaf ⟨4482515828,4911209415,11999,14506,68000,80000,30824565184,232675448912,
              1128035306,1286022590,95600572,0,1500000⟩ (.smooth 7 79 125506739 49536466 170284)
              ⟨3619446000,1053924,12110851⟩ 7674847430 6851482832 tariff49))
        (.risk 315000000
          (.leaf ⟨4205841796,4973774913,12227,16091,68000,80000,31795536431,289110699620,
              1128035306,1286022590,76914961,0,1500000⟩ (.smooth 5 70 125506739 64027039 170284)
              ⟨3704260000,761597,9309884⟩ 5930640209 5302932289 tariff4)
          (.leaf ⟨4129083996,4923602445,12428,16398,68000,80000,32672792725,301326081936,
              1128035306,1286022590,102888883,0,1500000⟩ (.smooth 7 68 125506739 67757243 170284)
              ⟨3729260000,675364,7644019⟩ 5373022906 4814356936 tariff31))))

private theorem partearlyH3 : Safe fineEarly ⟨290000000,350000000,3375000000,6750000000,
    5911132812,6150390625,60500,80000⟩ :=
    verified cellsearlyH3 (by decide +kernel)

private def cellsearlyH4 : Cover 7900 :=
    (.risk 290000000
      (.leaf ⟨4188155805,5114257823,11187,16162,80000,92000,50706887121,740502001776,
          1002531179,1128035976,51579637,0,1500000⟩ (.smooth 4 70 97571678 37930012 62182)
          ⟨3632251000,1030845,15618217⟩ 8251736704 6877705202 tariff4)
      (.leaf ⟨4053822240,4973774913,11749,16699,80000,92000,55595612079,807643100662,
          1002531179,1128035976,80189757,0,1500000⟩ (.smooth 7 65 97571678 44452569 62182)
          ⟨3683325000,825072,9649981⟩ 6589446425 5321384836 tariff4))

private theorem partearlyH4 : Safe fineEarly ⟨220000000,350000000,3375000000,6750000000,
    5911132812,6150390625,80000,92000⟩ :=
    verified cellsearlyH4 (by decide +kernel)

private def cellsearlyH5 : Cover 7900 :=
    (.risk 400000000
      (.source 80000
        (.offset 4253748504
          (.distance 5791503906
            (.leaf ⟨3784187185,4253748504,13672,16342,63422,80000,29860538762,299064903672,
                1128035306,1357358643,55551907,382076881,1500000⟩ (.cone 13755 1768392710 7748478)
                ⟨3474817000,1733631,16268840⟩ 11505093264 10273960951 tariff4)
            (.leaf ⟨3863403996,4253748504,14151,16504,63901,80000,32521801348,305646977576,
                1128035306,1349562505,52232544,375607000,1500000⟩ (.cone 13921 1729613462 7276468)
                ⟨3559631000,1240675,12151053⟩ 8702926463 7752277950 tariff4))
          (.source 68000
            (.distance 5791503906
              (.risk 375000000
                (.offset 4455857060
                  (.leaf ⟨4253748504,4455857060,12864,14464,62614,68000,25874039088,96761784755,
                      1286019433,1370694911,39638744,364089270,1500000⟩ (.cone 14812 1510973573
                          6379512)
                      ⟨3474817000,1761002,16698144⟩ 11660425444 10427098376 tariff4)
                  (.leaf ⟨4455857060,4657965616,12055,13656,61805,68000,22434240927,88267843644,
                      1286019433,1384285757,35214625,355941225,1500000⟩ (.cone 15316 1433228167
                          5958458)
                      ⟨3474817000,1761002,16698144⟩ 11660425444 10427098376 tariff12))
                (.leaf ⟨4253748504,4604725453,12268,14464,62018,68000,23291119134,96761784755,
                    1286019433,1380684024,42564127,358914370,1500000⟩ (.cone 15145 1593085560
                        6118265)
                    ⟨3499817000,1594861,14184127⟩ 10646826199 9540622350 tariff12))
              (.offset 4488529164
                (.leaf ⟨4253748504,4488529164,13211,14943,62961,68000,27513430310,102104545171,
                    1286019433,1364938797,40978246,358242000,1500000⟩ (.cone 14812 1556354161
                        6258346)
                    ⟨3559631000,1240675,12151053⟩ 8702926463 7752277950 tariff4)
                (.leaf ⟨4488529164,4723309823,12272,14003,62022,68000,23307531535,91837488114,
                    1286019433,1380616547,35765714,349212461,1500000⟩ (.cone 15399 1464985399
                        5776771)
                    ⟨3559631000,1240675,12151053⟩ 8702926463 7752277950 tariff58)))
            (.distance 5791503906
              (.leaf ⟨4253748504,4657965616,12055,14464,68000,80000,31060700889,231321763688,
                  1128035306,1286022590,37458293,337529643,1500000⟩ (.cone 14812 1556354161 4745204)
                  ⟨3474817000,1733631,16268840⟩ 11505093264 10273960951 tariff12)
              (.source 74000
                (.leaf ⟨4253748504,4723309823,12272,14943,68000,74000,31990191001,158560031192,
                    1202286749,1286022590,37458293,337529643,1500000⟩ (.cone 14812 1556354161
                        4745204)
                    ⟨3559631000,1240675,12151053⟩ 8702926463 7752277950 tariff12)
                (.leaf ⟨4253748504,4723309823,12272,14943,74000,80000,43983483180,247177902541,
                    1128035306,1202288018,34010246,315552657,1500000⟩ (.cone 14812 1556354161
                        3426497)
                    ⟨3559631000,1240675,12151053⟩ 8702926463 7752277950 tariff4)))))
        (.leaf ⟨3784187185,4723309823,11794,16821,80000,92000,56004686095,823648373747,
            1002531179,1128035976,43010611,317525858,1500000⟩ (.cone 13755 1768392710 3281774)
            ⟨3538696000,1373867,13113192⟩ 9886236683 7967211559 tariff4))
      (.source 80000
        (.offset 4084422110
          (.leaf ⟨3549887893,4084422110,14349,17500,64099,80000,33693244507,348953561536,
              1128035306,1346363432,74855242,362729248,1500000⟩ (.cone 14024 2161870785 7033948)
              ⟨3588696000,1096286,9073653⟩ 8091172854 6559432648 tariff4)
          (.risk 450000000
            (.source 68000
              (.distance 5791503906
                (.leaf ⟨4084422110,4551485290,12481,15141,62231,68000,24181992595,104382041221,
                    1286019433,1377099099,51795843,355183067,1500000⟩ (.cone 15087 1792730909
                        6125154)
                    ⟨3524817000,1427271,11826941⟩ 9631943792 8642023559 tariff4)
                (.leaf ⟨4084422110,4618956326,12690,15620,62440,68000,25090569949,110062802568,
                    1286019433,1373597731,51608572,354279990,1500000⟩ (.cone 15087 1792730909
                        6053978)
                    ⟨3609631000,1017932,8794998⟩ 7307054422 6545537720 tariff12))
              (.leaf ⟨4084422110,4618956326,12211,15620,68000,80000,31726567060,271209559383,
                  1128035306,1286022590,47095687,331692504,1500000⟩ (.cone 15087 1792730909 4444836)
                  ⟨3588696000,1127788,9501579⟩ 8273705320 6735122212 tariff4))
            (.leaf ⟨4084422110,4514602828,12629,15620,62379,80000,24821779096,271209559383,
                1128035306,1374618006,57110999,340662199,1500000⟩ (.cone 15733 1950713022 5248379)
                ⟨3613696000,979778,7569244⟩ 7336076285 5969730213 tariff4)))
        (.leaf ⟨3549887893,4618956326,12211,17500,80000,92000,59925335855,918113095929,
            1002531179,1128035976,59883041,303908760,1500000⟩ (.cone 14024 2161870785 3058085)
            ⟨3588696000,1096286,9073653⟩ 8091172854 6559432648 tariff4)))

private theorem partearlyH5 : Safe fineEarly ⟨350000000,500000000,3375000000,6750000000,
    5671875000,5911132812,60500,92000⟩ :=
    verified cellsearlyH5 (by decide +kernel)

private def cellsearlyH6 : Cover 7900 :=
    (.source 80000
      (.offset 4397568614
        (.distance 6030761718
          (.source 68000
            (.leaf ⟨3941776239,4397568614,14054,16669,63804,68000,31963534684,123379691755,
                1286019433,1351134735,49646996,371775026,1500000⟩ (.cone 14091 1692504290 7037961)
                ⟨3669446000,837127,8299064⟩ 6301154529 5645924146 tariff4)
            (.leaf ⟨3941776239,4397568614,14054,16669,68000,80000,40549887119,312480276205,
                1128035306,1286022590,46184294,353858922,1500000⟩ (.cone 14091 1692504290 5628136)
                ⟨3669446000,837127,8299064⟩ 6301154529 5645924146 tariff4))
          (.source 68000
            (.leaf ⟨4019356399,4397568614,14532,16837,64282,68000,34815232591,125628035848,
                1286019433,1343418859,46737857,365425283,1500000⟩ (.cone 14263 1656959728 6596625)
                ⟨3754260000,585625,6064211⟩ 4797327081 4303247920 tariff4)
            (.leaf ⟨4019356399,4397568614,14532,16837,68000,80000,43148567872,319574043093,
                1128035306,1286022590,43830857,349812842,1500000⟩ (.cone 14263 1656959728 5404193)
                ⟨3754260000,585625,6064211⟩ 4797327081 4303247920 tariff4)))
        (.source 68000
          (.distance 6030761718
            (.risk 375000000
              (.offset 4593003034
                (.leaf ⟨4397568614,4593003034,13272,14846,63022,68000,27812626956,101003652911,
                    1286019433,1363931411,35742338,354034081,1500000⟩ (.cone 15168 1454974086
                        5753445)
                    ⟨3669446000,850862,8523247⟩ 6382659956 5725647298 tariff12)
                (.distance 5970947265
                  (.leaf ⟨4593003034,4755899908,12620,13825,62370,68000,24782375484,89991889884,
                      1286019433,1374768654,31823075,345670144,1500000⟩ (.cone 15672 1384108322
                          5324291)
                      ⟨3625006000,985169,9937091⟩ 6988907478 6592793218 tariff12)
                  (.leaf ⟨4593003034,4788437455,12730,14064,62480,68000,25268467140,92477051996,
                      1286019433,1372929438,31754239,345207694,1500000⟩ (.cone 15672 1384108322
                          5290892)
                      ⟨3679913000,807175,8191656⟩ 5955000996 5626995595 tariff12)))
              (.leaf ⟨4397568614,4737282471,12695,14846,62445,68000,25112735714,101003652911,
                  1286019433,1373514163,38459196,349243959,1500000⟩ (.cone 15492 1535252925 5522454)
                  ⟨3694446000,767119,7203124⟩ 5848653837 5262173698 tariff12))
            (.offset 4625464802
              (.leaf ⟨4397568614,4625464802,13621,15324,63371,68000,29590906251,106523551447,
                  1286019433,1358193494,36992023,348531716,1500000⟩ (.cone 15168 1499332111 5642096)
                  ⟨3754260000,585625,6064211⟩ 4797327081 4303247920 tariff4)
              (.risk 375000000
                (.distance 6090576172
                  (.leaf ⟨4625464802,4820923993,12839,14173,62589,68000,25759924402,93628952263,
                      1286019433,1371111304,31020935,342919144,1500000⟩ (.cone 15757 1372886787
                          5157326)
                      ⟨3734821000,658984,6728848⟩ 5084581434 4813947163 tariff49)
                  (.leaf ⟨4625464802,4853360990,12948,14413,62698,68000,26261332102,96206630865,
                      1286019433,1369297497,30954586,342465506,1500000⟩ (.cone 15757 1372886787
                          5125178)
                      ⟨3764728000,563892,5978629⟩ 4537518691 4290579716 tariff31))
                (.leaf ⟨4625464802,4803188522,12910,14413,62660,68000,26085386305,96206630865,
                    1286019433,1369929343,33071367,336116336,1500000⟩ (.cone 16070 1450294689
                        4782492)
                    ⟨3779260000,536244,5256965⟩ 4470251348 4028343714 tariff4))))
          (.distance 6030761718
            (.source 74000
              (.leaf ⟨4397568614,4788437455,12490,14846,68000,74000,32947472288,156653825311,
                  1202286749,1286022590,34044508,330011638,1500000⟩ (.cone 15168 1499332111 4359904)
                  ⟨3662268000,872521,8602821⟩ 6439848890 5733166842 tariff80)
              (.leaf ⟨4397568614,4788437455,12490,14846,74000,80000,45426414530,243892165208,
                  1128035306,1202288018,30885671,308524159,1500000⟩ (.cone 15168 1499332111 3133218)
                  ⟨3669446000,837127,8299064⟩ 6301154529 5645924146 tariff4))
            (.source 74000
              (.offset 4625464802
                (.leaf ⟨4397568614,4625464802,13621,15324,68000,74000,38310752498,166239055238,
                    1202286749,1286022590,34044508,330011638,1500000⟩ (.cone 15168 1499332111
                        4359904)
                    ⟨3754260000,585625,6064211⟩ 4797327081 4303247920 tariff4)
                (.leaf ⟨4625464802,4853360990,12709,14413,68000,74000,33933350183,148380353614,
                    1202286749,1286022590,29307901,318235033,1500000⟩ (.cone 15757 1415644628
                        3787547)
                    ⟨3754260000,585625,6064211⟩ 4797327081 4303247920 tariff52))
              (.leaf ⟨4397568614,4853360990,12709,15324,74000,80000,46917329968,260462020620,
                  1128035306,1202288018,30885671,308524159,1500000⟩ (.cone 15168 1499332111 3133218)
                  ⟨3754260000,585625,6064211⟩ 4797327081 4303247920 tariff4)))))
      (.offset 4397568614
        (.leaf ⟨3941776239,4397568614,14054,17147,80000,92000,80353974554,867840980991,
            1002531179,1128035976,38579809,310387701,1500000⟩ (.cone 14091 1692504290 3004707)
            ⟨3733325000,653200,6588577⟩ 5426352083 4420433637 tariff1)
        (.leaf ⟨4397568614,4853360990,12231,15324,80000,92000,60119391751,645824740757,
            1002531179,1128035976,28299920,289470032,1500000⟩ (.cone 15168 1499332111 2260812)
            ⟨3733325000,653200,6588577⟩ 5426352083 4420433637 tariff9)))

private theorem partearlyH6 : Safe fineEarly ⟨350000000,400000000,3375000000,6750000000,
    5911132812,6150390625,60500,92000⟩ :=
    verified cellsearlyH6 (by decide +kernel)

private def cellsearlyH7 : Cover 7900 :=
    (.source 80000
      (.offset 4235211446
        (.risk 450000000
          (.leaf ⟨3829637848,4235211446,14703,17500,64453,80000,35899031625,348953561536,
              1128035306,1340677860,58717575,357863228,1500000⟩ (.cone 14551 1916703655 6119532)
              ⟨3783325000,531515,4726578⟩ 4590740799 3791649447 tariff9)
          (.leaf ⟨3717406837,4235211446,14703,17500,64453,80000,35899031625,348953561536,
              1128035306,1340677860,69226178,347472985,1500000⟩ (.cone 15010 2140958911 5507631)
              ⟨3808325000,459023,3740788⟩ 4109348580 3404631167 tariff1))
        (.risk 450000000
          (.source 68000
            (.distance 6030761718
              (.leaf ⟨4235211446,4686127487,12900,15495,62650,68000,26039288960,108556737569,
                  1286019433,1370095705,46730065,345960929,1500000⟩ (.cone 15427 1725049935 5539681)
                  ⟨3719446000,683152,5973135⟩ 5317165052 4795159500 tariff4)
              (.leaf ⟨4235211446,4753016054,13110,15974,62860,68000,27025389796,114420021197,
                  1286019433,1366609713,46559805,345080686,1500000⟩ (.cone 15427 1725049935 5474198)
                  ⟨3804260000,476335,4346197⟩ 4081911476 3689731802 tariff4))
            (.distance 6030761718
              (.leaf ⟨4235211446,4686127487,12900,15495,68000,80000,34813368938,266624516059,
                  1128035306,1286022590,42762101,324731746,1500000⟩ (.cone 15427 1725049935 4098667)
                  ⟨3719446000,683152,5973135⟩ 5317165052 4795159500 tariff4)
              (.leaf ⟨4235211446,4753016054,13110,15974,68000,80000,35803050527,284570304794,
                  1128035306,1286022590,42762101,324731746,1500000⟩ (.cone 15427 1725049935 4098667)
                  ⟨3804260000,476335,4346197⟩ 4081911476 3689731802 tariff24)))
          (.leaf ⟨4235211446,4652671119,13033,15974,62783,80000,26659381209,284570304794,
              1128035306,1367886055,51756298,332410225,1500000⟩ (.cone 16060 1879842649 4759336)
              ⟨3882251000,342506,2608706⟩ 3391017868 2955222432 tariff45)))
      (.offset 4235211446
        (.leaf ⟨3717406837,4235211446,14703,17500,80000,92000,88906382472,918113095929,
            1002531179,1128035976,53784659,298046087,1500000⟩ (.cone 14331 2067363466 2820799)
            ⟨3783325000,516092,4508667⟩ 4496978251 3702776626 tariff1)
        (.leaf ⟨4235211446,4753016054,12632,15974,80000,92000,64130600364,718224673983,
            1002531179,1128035976,38691852,278793786,1500000⟩ (.cone 15427 1810918830 2110497)
            ⟨3783325000,516092,4508667⟩ 4496978251 3702776626 tariff1)))

private theorem partearlyH7 : Safe fineEarly ⟨400000000,500000000,3375000000,6750000000,
    5911132812,6150390625,60500,92000⟩ :=
    verified cellsearlyH7 (by decide +kernel)

private def cellsearlyH8 : Cover 7900 :=
    (.risk 265000000
      (.offset 4780169132
        (.leaf ⟨4386265988,4780169132,13480,15848,63230,68000,28858592928,112853440443,
            1286019433,1360506434,65896728,0,1500000⟩ (.smooth 3 76 139756421 67148611 254876)
            ⟨3706897000,776599,12323145⟩ 6067419490 5346382772 tariff80)
        (.risk 240000000
          (.distance 6210205078
            (.source 64887
              (.offset 4962167091
                (.leaf ⟨4780169132,4962167091,12752,14033,62502,64887,25366869054,73901992562,
                    1333760885,1372562126,51576431,0,1500000⟩ (.smooth 2 88 142126480 50093770
                        271097)
                    ⟨3669635000,883716,14430052⟩ 6611197180 6206378839 tariff12)
                (.leaf ⟨4962167091,5144165049,12024,13305,61774,64887,22312281908,68310342689,
                    1333760885,1384811360,49720816,0,1500000⟩ (.smooth 2 94 144552601 44077208
                        288360)
                    ⟨3669635000,883716,14430052⟩ 6611197180 6206378839 tariff58))
              (.leaf ⟨4780169132,5144165049,12024,14033,64887,68000,26268862898,92151573774,
                  1286019433,1333766316,47639798,0,1500000⟩ (.smooth 2 88 134562551 44536304 221515)
                  ⟨3669635000,883716,14430052⟩ 6611197180 6206378839 tariff65))
            (.offset 4977120704
              (.leaf ⟨4780169132,4977120704,12932,14272,62682,68000,26187099616,94685316258,
                  1286019433,1369563474,51265053,0,1500000⟩ (.smooth 2 88 141535322 49650725 266992)
                  ⟨3724542000,720722,11846798⟩ 5619501592 5285783147 tariff12)
              (.source 64947
                (.risk 225000000
                  (.leaf ⟨4977120704,5174072276,12144,13485,61894,64947,22788234330,69951702805,
                      1332810493,1382778757,45442638,0,1500000⟩ (.smooth 1 95 144148763
                          42620471 285440)
                      ⟨3724542000,731706,12148908⟩ 5687225527 5352682281 tariff12)
                  (.leaf ⟨4977120704,5164226880,12183,13485,61933,64947,22945174615,69951702805,
                      1332810493,1382119314,48982482,0,1500000⟩ (.smooth 2 95 144017852
                          42535143 284497)
                      ⟨3724542000,712254,11617993⟩ 5567237283 5234242330 tariff12))
                (.leaf ⟨4977120704,5174072276,12144,13485,64947,68000,26765121188,86551063732,
                    1286019433,1332815866,44359540,0,1500000⟩ (.smooth 2 95 134379545 36439116
                        220393)
                    ⟨3724542000,720722,11846798⟩ 5619501592 5285783147 tariff12))))
          (.distance 6210205078
            (.leaf ⟨4780169132,5104408867,12183,14033,61933,68000,22945174615,92151573774,
                1286019433,1382119314,60857826,0,1500000⟩ (.smooth 3 88 144017852 51520937 284497)
                ⟨3719635000,747882,10915716⟩ 5736177634 5410928948 tariff65)
            (.source 65026
              (.leaf ⟨4780169132,5134690690,12302,14272,62052,65026,23431007574,76569433466,
                  1331561008,1380110658,60623661,0,1500000⟩ (.smooth 3 88 143619422 51219075 281641)
                  ⟨3749542000,639984,9720003⟩ 5101780505 4804683966 tariff12)
              (.leaf ⟨4780169132,5134690690,12302,14272,65026,68000,27432344914,94685316258,
                  1286019433,1331566306,55135516,0,1500000⟩ (.smooth 3 88 134139114 44232467 218925)
                  ⟨3749542000,639984,9720003⟩ 5101780505 4804683966 tariff12)))))
      (.offset 4709028564
        (.leaf ⟨4332593421,4709028564,13765,16063,63515,68000,30358845223,115537129943,
            1286019433,1355838645,79962969,0,1500000⟩ (.smooth 4 74 138843504 69987418 248796)
            ⟨3764075000,597250,8246898⟩ 4958502803 4428457101 tariff4)
        (.distance 6210205078
          (.leaf ⟨4709028564,5054713638,12382,14318,62132,68000,23763606152,95179455764,
              1286019433,1378763248,75229525,0,1500000⟩ (.smooth 4 86 143352428 53877523 279736)
              ⟨3744635000,661333,8901439⟩ 5188557584 4899026671 tariff12)
          (.leaf ⟨4709028564,5085463708,12498,14557,62248,68000,24254602637,97780855158,
              1286019433,1376813700,74961381,0,1500000⟩ (.smooth 4 86 142966506 53573397 276998)
              ⟨3799542000,537101,7275928⟩ 4433833633 4196169033 tariff31))))

private theorem partearlyH8 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6150390625,6270019532,60500,68000⟩ :=
    verified cellsearlyH8 (by decide +kernel)

private def cellsearlyH9 : Cover 7900 :=
    (.risk 265000000
      (.offset 4845267879
        (.risk 240000000
          (.leaf ⟨4509239604,4845267879,13699,15835,63449,68000,30004322480,112692801338,
              1286019433,1356917037,54679275,0,1500000⟩ (.smooth 2 80 139054179 59592911 250191)
              ⟨3823889000,501596,8237660⟩ 4385581426 3935020579 tariff4)
          (.leaf ⟨4456649029,4845267879,13699,16045,63449,68000,30004322480,115310490041,
              1286019433,1356917037,64015927,0,1500000⟩ (.smooth 3 78 139054179 62945503 250191)
              ⟨3848889000,444537,6745680⟩ 4000737286 3600321924 tariff4))
        (.risk 240000000
          (.distance 6329833985
            (.source 65007
              (.offset 5024623691
                (.leaf ⟨4845267879,5024623691,12981,14251,62731,65007,26415129077,76294359914,
                    1331861323,1368749214,49609801,0,1500000⟩ (.smooth 2 91 141374986 45603547
                        265885)
                    ⟨3779449000,585728,9691982⟩ 4789376741 4515239284 tariff12)
                (.risk 225000000
                  (.leaf ⟨5024623691,5203979503,12264,13534,62014,65007,23274718720,70619480365,
                      1331861323,1380751507,44796154,0,1500000⟩ (.smooth 1 96 143746486
                          41207598 282550)
                      ⟨3779449000,594596,9938165⟩ 4844554802 4569759417 tariff49)
                  (.leaf ⟨5024623691,5194226007,12303,13534,62053,65007,23435135110,70619480365,
                      1331861323,1380093801,48327014,0,1500000⟩ (.smooth 2 96 143616081
                          41124647 281617)
                      ⟨3779449000,578891,9505532⟩ 4746793888 4473235267 tariff49)))
              (.offset 5024623691
                (.leaf ⟨4845267879,5024623691,12981,14251,65007,68000,29898075737,94460428922,
                    1286019433,1331866639,46016065,0,1500000⟩ (.smooth 2 91 134196884 40683681
                        219278)
                    ⟨3779449000,585728,9691982⟩ 4789376741 4515239284 tariff4)
                (.leaf ⟨5024623691,5203979503,12264,13534,65007,68000,27270421602,87040180198,
                    1286019433,1331866639,43866539,0,1500000⟩ (.smooth 2 96 134196884 35309865
                        219278)
                    ⟨3779449000,585728,9691982⟩ 4789376741 4515239284 tariff49)))
            (.offset 5039577304
              (.leaf ⟨4845267879,5039577304,13161,14491,62911,68000,27270688813,97056746738,
                  1286019433,1365765523,49312577,0,1500000⟩ (.smooth 2 91 140788153 45193310 261859)
                  ⟨3834357000,474352,7901435⟩ 4097258135 3872856128 tariff31)
              (.source 65067
                (.risk 225000000
                  (.leaf ⟨5039577304,5233886729,12383,13713,62133,65067,23767794499,72306852746,
                      1330913375,1378746421,44168583,0,1500000⟩ (.smooth 1 97 143349095
                          39839491 279713)
                      ⟨3834357000,481489,8101382⟩ 4142066571 3917140666 tariff31)
                  (.leaf ⟨5039577304,5224223435,12422,13713,62172,65067,23931739097,72306852746,
                      1330913375,1378090430,47690554,0,1500000⟩ (.smooth 2 97 143219188
                          39758858 278789)
                      ⟨3834357000,468850,7750003⟩ 4062678311 3838737874 tariff31))
                (.leaf ⟨5039577304,5233886729,12383,13713,65067,68000,27781342041,88846272878,
                    1286019433,1330918634,43386654,0,1500000⟩ (.smooth 2 97 134014569 34213204
                        218167)
                    ⟨3840338000,460867,7756628⟩ 4054168394 3843911629 tariff31))))
          (.distance 6329833985
            (.leaf ⟨4845267879,5164965520,12420,14251,62170,68000,23923303194,94460428922,
                1286019433,1378124057,58786642,0,1500000⟩ (.smooth 3 91 143225846 46906582 278836)
                ⟨3800861000,531601,8108659⟩ 4406909638 4153290771 tariff31)
            (.source 65144
              (.leaf ⟨4845267879,5195233551,12538,14491,62288,65144,24426344335,79045535841,
                  1329698625,1376142590,58564187,0,1500000⟩ (.smooth 3 91 142833763 46629394 276060)
                  ⟨3859357000,420157,6465830⟩ 3743217312 3543967427 tariff52)
              (.leaf ⟨4845267879,5195233551,12538,14491,65144,68000,28458973364,97056746738,
                  1286019433,1329703812,53503153,0,1500000⟩ (.smooth 3 91 133781101 40405365 216751)
                  ⟨3859357000,420157,6465830⟩ 3743217312 3543967427 tariff4)))))
      (.offset 4775478220
        (.leaf ⟨4404039361,4775478220,13978,16255,63728,68000,31533133646,117977078650,
            1286019433,1352368895,77964124,0,1500000⟩ (.smooth 4 76 138166611 65631782 244348)
            ⟨3873889000,391644,5478475⟩ 3644729946 3289676183 tariff4)
        (.distance 6329833985
          (.leaf ⟨4775478220,5116198042,12615,14530,62365,68000,24760512680,97484098084,
              1286019433,1374852360,73558304,0,1500000⟩ (.smooth 4 88 142578713 50433672 274264)
              ⟨3829449000,457889,6452536⟩ 3962449092 3746280331 tariff52)
          (.leaf ⟨4775478220,5146917078,12731,14770,62481,68000,25272931334,100147868215,
              1286019433,1372912738,73297756,0,1500000⟩ (.smooth 4 88 142195672 50145720 271580)
              ⟨3884357000,369905,5246782⟩ 3415361802 3238872982 tariff4))))

private theorem partearlyH9 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6270019532,6389648438,60500,68000⟩ :=
    verified cellsearlyH9 (by decide +kernel)

private def cellsearlyH10 : Cover 7900 :=
    (.risk 265000000
      (.offset 4780169132
        (.leaf ⟨4386265988,4780169132,13480,15848,68000,80000,37604472481,279750364233,
            1128035306,1286022590,56589355,0,1500000⟩ (.smooth 3 76 125506739 53977375 170284)
            ⟨3714075000,742582,11840130⟩ 5927500624 5261049310 tariff4)
        (.source 74000
          (.risk 240000000
            (.distance 6210205078
              (.leaf ⟨4780169132,5144165049,12024,14033,68000,74000,30929795138,141428928724,
                  1202286749,1286022590,43067286,0,1500000⟩ (.smooth 2 88 125506739 38213797 170284)
                  ⟨3669635000,883716,14430052⟩ 6611197180 6206378839 tariff12)
              (.leaf ⟨4780169132,5174072276,12144,14272,68000,74000,31439126372,145767804155,
                  1202286749,1286022590,43067286,0,1500000⟩ (.smooth 2 88 125506739 38213797 170284)
                  ⟨3720953000,736847,12080030⟩ 5678988165 5331872791 tariff49))
            (.leaf ⟨4780169132,5134690690,12062,14272,68000,74000,31090324827,145767804155,
                1202286749,1286022590,50283923,0,1500000⟩ (.smooth 3 88 125506739 38213797 170284)
                ⟨3739075000,676269,10128512⟩ 5480404792 4884173179 tariff31))
          (.risk 240000000
            (.leaf ⟨4780169132,5174072276,11905,14272,74000,80000,41644437772,225221126039,
                1128035306,1202288018,35763503,0,1500000⟩ (.smooth 2 88 110307739 28482577 102769)
                ⟨3714075000,761154,12335978⟩ 6042235671 5373108911 tariff4)
            (.leaf ⟨4780169132,5134690690,12062,14272,74000,80000,42631443655,225221126039,
                1128035306,1202288018,42106198,0,1500000⟩ (.smooth 3 88 110307739 28482577 102769)
                ⟨3739075000,676269,10128512⟩ 5480404792 4884173179 tariff4))))
      (.source 74000
        (.offset 4709028564
          (.leaf ⟨4332593421,4709028564,13765,16063,68000,74000,39043553571,182034335585,
              1202286749,1286022590,69780240,0,1500000⟩ (.smooth 4 74 125506739 57146739 170284)
              ⟨3764075000,597250,8246898⟩ 4958502803 4428457101 tariff1)
          (.leaf ⟨4709028564,5085463708,12259,14557,68000,74000,31933854524,151089525516,
              1202286749,1286022590,63118570,0,1500000⟩ (.smooth 4 86 125506739 40492562 170284)
              ⟨3764075000,597250,8246898⟩ 4958502803 4428457101 tariff4))
        (.leaf ⟨4332593421,5085463708,12259,16063,74000,80000,43898713595,288018395735,
            1128035306,1202288018,58649172,0,1500000⟩ (.smooth 4 74 110307739 43641925 102769)
            ⟨3764075000,597250,8246898⟩ 4958502803 4428457101 tariff4)))

private theorem partearlyH10 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6150390625,6270019532,68000,80000⟩ :=
    verified cellsearlyH10 (by decide +kernel)

private def cellsearlyH11 : Cover 7900 :=
    (.risk 265000000
      (.offset 4845267879
        (.source 74000
          (.leaf ⟨4456649029,4845267879,13699,16045,68000,74000,38706235331,181635060510,
              1202286749,1286022590,55388983,0,1500000⟩ (.smooth 3 78 125506739 50976447 170284)
              ⟨3823889000,489514,7909083⟩ 4309594107 3860733024 tariff4)
          (.leaf ⟨4456649029,4845267879,13699,16045,74000,80000,54202008875,287318103175,
              1128035306,1202288018,46177431,0,1500000⟩ (.smooth 3 78 110307739 38660661 102769)
              ⟨3823889000,489514,7909083⟩ 4309594107 3860733024 tariff9))
        (.source 74000
          (.risk 240000000
            (.distance 6329833985
              (.source 71000
                (.leaf ⟨4845267879,5203979503,12264,14251,68000,71000,31955512491,117131075714,
                    1242867231,1286022590,41791509,0,1500000⟩ (.smooth 2 91 125506739 35024355
                        170284)
                    ⟨3779449000,585728,9691982⟩ 4789376741 4515239284 tariff31)
                (.leaf ⟨4845267879,5203979503,12264,14251,71000,74000,37464761394,145382073715,
                    1202286749,1242869182,38057684,0,1500000⟩ (.smooth 2 91 117564206 30153282
                        132245)
                    ⟨3779449000,585728,9691982⟩ 4789376741 4515239284 tariff31))
              (.offset 5039577304
                (.leaf ⟨4845267879,5039577304,13161,14491,68000,74000,36046946401,149842642673,
                    1202286749,1286022590,41791509,0,1500000⟩ (.smooth 2 91 125506739 35024355
                        170284)
                    ⟨3834357000,474352,7901435⟩ 4097258135 3872856128 tariff4)
                (.leaf ⟨5039577304,5233886729,12383,13713,68000,74000,32474639998,135792367213,
                    1202286749,1286022590,39539049,0,1500000⟩ (.smooth 2 97 125506739 29393204
                        170284)
                    ⟨3834357000,474352,7901435⟩ 4097258135 3872856128 tariff52)))
            (.distance 6329833985
              (.leaf ⟨4845267879,5164965520,12420,14251,68000,74000,32637491258,145382073715,
                  1202286749,1286022590,49008147,0,1500000⟩ (.smooth 3 91 125506739 35024355 170284)
                  ⟨3804449000,519462,7941565⟩ 4360465878 4116732807 tariff4)
              (.leaf ⟨4845267879,5195233551,12538,14491,68000,74000,33161462223,149842642673,
                  1202286749,1286022590,49008147,0,1500000⟩ (.smooth 3 91 125506739 35024355 170284)
                  ⟨3859357000,420157,6465830⟩ 3743217312 3543967427 tariff4)))
          (.risk 240000000
            (.distance 6329833985
              (.leaf ⟨4845267879,5203979503,12264,14251,74000,80000,43931300415,224562518794,
                  1128035306,1202288018,34758297,0,1500000⟩ (.smooth 2 91 110307739 25969562 102769)
                  ⟨3779449000,585728,9691982⟩ 4789376741 4515239284 tariff4)
              (.leaf ⟨4845267879,5233886729,12383,14491,74000,80000,44713114099,232191194032,
                  1128035306,1202288018,34758297,0,1500000⟩ (.smooth 2 91 110307739 25969562 102769)
                  ⟨3834357000,474352,7901435⟩ 4097258135 3872856128 tariff4))
            (.leaf ⟨4845267879,5195233551,12299,14491,74000,80000,44159999061,232191194032,
                1128035306,1202288018,41100992,0,1500000⟩ (.smooth 3 91 110307739 25969562 102769)
                ⟨3848889000,444537,6745680⟩ 4000737286 3600321924 tariff4))))
      (.source 74000
        (.offset 4775478220
          (.leaf ⟨4404039361,4775478220,13978,16255,68000,74000,40149098803,186339580748,
              1202286749,1286022590,68512495,0,1500000⟩ (.smooth 4 76 125506739 53977375 170284)
              ⟨3873889000,391644,5478475⟩ 3644729946 3289676183 tariff1)
          (.leaf ⟨4775478220,5146917078,12492,14770,68000,74000,32956365232,155173938628,
              1202286749,1286022590,62207064,0,1500000⟩ (.smooth 4 88 125506739 38213797 170284)
              ⟨3873889000,391644,5478475⟩ 3644729946 3289676183 tariff4))
        (.leaf ⟨4404039361,5146917078,12492,16255,74000,80000,45439841107,295581332636,
            1128035306,1202288018,57623935,0,1500000⟩ (.smooth 4 76 110307739 41078833 102769)
            ⟨3873889000,391644,5478475⟩ 3644729946 3289676183 tariff9)))

private theorem partearlyH11 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6270019532,6389648438,68000,80000⟩ :=
    verified cellsearlyH11 (by decide +kernel)

private def cellsearlyH12 : Cover 7900 :=
    (.source 68000
      (.distance 6270019532
        (.risk 315000000
          (.leaf ⟨4278900557,5036236725,12456,16277,62206,68000,24075622892,118259290400,
              1286019433,1377518998,89573893,0,1500000⟩ (.smooth 5 72 143106070 78355760 277986)
              ⟨3789075000,529992,6777855⟩ 4512702967 4041631944 tariff52)
          (.offset 4595353073
            (.leaf ⟨4203696403,4595353073,14220,16578,63970,68000,32925118639,122175417479,
                1286019433,1348446121,112089839,0,1500000⟩ (.smooth 7 70 137403105 76459930 239392)
                ⟨3839075000,445397,5104725⟩ 3939336479 3563000094 tariff1)
            (.leaf ⟨4595353073,4987009743,12653,15012,62403,68000,24927174008,102893582317,
                1286019433,1374216424,107019147,0,1500000⟩ (.smooth 7 83 142453076 57701384 273382)
                ⟨3839075000,445397,5104725⟩ 3939336479 3563000094 tariff4)))
        (.risk 315000000
          (.leaf ⟨4351410579,5098600605,12685,16466,62435,68000,25068424519,120706238524,
              1286019433,1373681309,86551212,0,1500000⟩ (.smooth 5 75 142347396 71547386 272641)
              ⟨3898889000,346677,4490818⟩ 3341028399 3026301331 tariff45)
          (.offset 4663991132
            (.leaf ⟨4277698130,4663991132,14424,16761,64174,68000,34148428222,124606885238,
                1286019433,1345155232,109898210,0,1500000⟩ (.smooth 7 72 136764030 71750005 235293)
                ⟨3923889000,305782,3665370⟩ 3065111075 2786660187 tariff1)
            (.leaf ⟨4663991132,5050284133,12878,15216,62628,68000,25938172900,105255438630,
                1286019433,1370461831,105200860,0,1500000⟩ (.smooth 7 85 141712311 54048239 268216)
                ⟨3923889000,305782,3665370⟩ 3065111075 2786660187 tariff4))))
      (.distance 6270019532
        (.risk 315000000
          (.leaf ⟨4278900557,5036236725,12456,16277,68000,80000,32796601497,296458877330,
              1128035306,1286022590,75501543,0,1500000⟩ (.smooth 5 72 125506739 60493494 170284)
              ⟨3789075000,529992,6777855⟩ 4512702967 4041631944 tariff4)
          (.offset 4595353073
            (.leaf ⟨4203696403,4595353073,14220,16578,68000,80000,41437009035,308695345139,
                1128035306,1286022590,101396801,0,1500000⟩ (.smooth 7 70 125506739 64027039 170284)
                ⟨3839075000,445397,5104725⟩ 3939336479 3563000094 tariff1)
            (.leaf ⟨4595353073,4987009743,12653,15012,68000,80000,33678917904,249538724301,
                1128035306,1286022590,93448415,0,1500000⟩ (.smooth 7 83 125506739 44156074 170284)
                ⟨3839075000,445397,5104725⟩ 3939336479 3563000094 tariff4)))
        (.risk 315000000
          (.leaf ⟨4351410579,5098600605,12685,16466,68000,80000,33824110095,304091812209,
              1128035306,1286022590,73520327,0,1500000⟩ (.smooth 5 75 125506739 55540453 170284)
              ⟨3898889000,346677,4490818⟩ 3341028399 3026301331 tariff9)
          (.offset 4663991132
            (.leaf ⟨4277698130,4663991132,14424,16761,68000,80000,42549506170,316347793433,
                1128035306,1286022590,99983383,0,1500000⟩ (.smooth 7 72 125506739 60493494 170284)
                ⟨3923889000,305782,3665370⟩ 3065111075 2786660187 tariff1)
            (.leaf ⟨4663991132,5050284133,12878,15216,68000,80000,34711035650,256634445391,
                1128035306,1286022590,92458047,0,1500000⟩ (.smooth 7 85 125506739 41680153 170284)
                ⟨3923889000,305782,3665370⟩ 3065111075 2786660187 tariff9)))))

private theorem partearlyH12 : Safe fineEarly ⟨290000000,350000000,3375000000,6750000000,
    6150390625,6389648438,60500,80000⟩ :=
    verified cellsearlyH12 (by decide +kernel)

private def cellsearlyH13 : Cover 7900 :=
    (.risk 290000000
      (.distance 6270019532
        (.risk 265000000
          (.leaf ⟨4386265988,5174072276,11905,15848,80000,92000,57025258313,703637626668,
              1002531179,1128035976,39664634,0,1500000⟩ (.smooth 3 76 97571678 31315778 62182)
              ⟨3714075000,742582,11840130⟩ 5927500624 5261049310 tariff4)
          (.leaf ⟨4332593421,5085463708,12259,16063,80000,92000,60392013360,728693636003,
              1002531179,1128035976,49762099,0,1500000⟩ (.smooth 4 74 97571678 33386167 62182)
              ⟨3764075000,597250,8246898⟩ 4958502803 4428457101 tariff4))
        (.risk 265000000
          (.offset 4845267879
            (.leaf ⟨4456649029,4845267879,13699,16045,80000,92000,75993534663,726565174644,
                1002531179,1128035976,38886119,0,1500000⟩ (.smooth 3 78 97571678 29369489 62182)
                ⟨3823889000,489514,7909083⟩ 4309594107 3860733024 tariff1)
            (.source 86000
              (.leaf ⟨4845267879,5233886729,12144,14491,80000,86000,59279320095,360968757875,
                  1061840066,1128035976,34852225,0,1500000⟩ (.smooth 3 91 97571678 19284754 62182)
                  ⟨3823889000,489514,7909083⟩ 4309594107 3860733024 tariff24)
              (.leaf ⟨4845267879,5233886729,12144,14491,86000,92000,81495340288,562783895683,
                  1002531179,1061840542,29866240,0,1500000⟩ (.smooth 3 91 86817459 14341692 37718)
                  ⟨3823889000,489514,7909083⟩ 4309594107 3860733024 tariff9)))
          (.leaf ⟨4404039361,5146917078,12492,16255,80000,92000,62703810930,751753130391,
              1002531179,1128035976,48933944,0,1500000⟩ (.smooth 4 76 97571678 31315778 62182)
              ⟨3873889000,391644,5478475⟩ 3644729946 3289676183 tariff9)))
      (.distance 6270019532
        (.leaf ⟨4203696403,5036236725,12456,16578,80000,92000,62341537692,792048842770,
            1002531179,1128035976,77580734,0,1500000⟩ (.smooth 7 70 97571678 37930012 62182)
            ⟨3814075000,490223,5964571⟩ 4240353407 3818332249 tariff9)
        (.risk 315000000
          (.leaf ⟨4351410579,5098600605,12685,16466,80000,92000,64678265540,777859064473,
              1002531179,1128035976,53305207,0,1500000⟩ (.smooth 5 75 97571678 32334997 62182)
              ⟨3898889000,346677,4490818⟩ 3341028399 3026301331 tariff1)
          (.leaf ⟨4277698130,5050284133,12878,16761,80000,92000,66708084157,815741245534,
              1002531179,1128035976,76644025,0,1500000⟩ (.smooth 7 72 97571678 35588238 62182)
              ⟨3923889000,305782,3665370⟩ 3065111075 2786660187 tariff1))))

private theorem partearlyH13 : Safe fineEarly ⟨220000000,350000000,3375000000,6750000000,
    6150390625,6389648438,80000,92000⟩ :=
    verified cellsearlyH13 (by decide +kernel)

private def cellsearlyH14 : Cover 7900 :=
    (.risk 265000000
      (.offset 4910149742
        (.risk 240000000
          (.leaf ⟨4578168507,4910149742,13917,16037,63667,68000,31192063537,115209876539,
              1286019433,1353360942,53016241,0,1500000⟩ (.smooth 2 82 138359994 55828570 245614)
              ⟨3908704000,344057,5924516⟩ 3376372337 3042893478 tariff45)
          (.leaf ⟨4526598303,4910149742,13917,16244,63667,68000,31192063537,117836176618,
              1286019433,1353360942,62234586,0,1500000⟩ (.smooth 3 80 138359994 58985182 245614)
              ⟨3933704000,304039,4835221⟩ 3100109985 2804733694 tariff9))
        (.risk 240000000
          (.distance 6449462891
            (.source 65126
              (.offset 5086971849
                (.leaf ⟨4910149742,5086971849,13210,14470,62960,65126,27508553483,78766940925,
                    1329982413,1364955323,48260500,0,1500000⟩ (.smooth 2 93 140628989 42653369
                        260774)
                    ⟨3889264000,382811,6419249⟩ 3522480722 3339434740 tariff4)
                (.risk 225000000
                  (.leaf ⟨5086971849,5263793956,12503,13763,62253,65126,24276001591,73001021136,
                      1329982413,1376729779,43556437,0,1500000⟩ (.smooth 1 98 142949903
                          38510812 276881)
                      ⟨3864264000,409403,7175497⟩ 3703454007 3499310662 tariff4)
                  (.leaf ⟨5086971849,5254219209,12541,13763,62291,65126,24439275772,73001021136,
                      1329982413,1376092281,47071011,0,1500000⟩ (.smooth 2 98 142823814
                          38434453 275990)
                      ⟨3889264000,378397,6296664⟩ 3494491788 3311813552 tariff4)))
              (.offset 5086971849
                (.leaf ⟨4910149742,5086971849,13210,14470,65126,68000,30981860534,96827268546,
                    1286019433,1329987617,44947070,0,1500000⟩ (.smooth 2 93 133835627 38215377
                        217081)
                    ⟨3889264000,382811,6419249⟩ 3522480722 3339434740 tariff4)
                (.leaf ⟨5086971849,5263793956,12503,13763,65126,68000,28303650573,89356222575,
                    1286019433,1329987617,42920919,0,1500000⟩ (.smooth 2 98 133835627 33149999
                        217081)
                    ⟨3885675000,391606,6549301⟩ 3556454675 3365951645 tariff94)))
            (.offset 5101925462
              (.leaf ⟨4910149742,5101925462,13390,14710,63140,68000,28401065590,99476429561,
                  1286019433,1361986492,47973199,0,1500000⟩ (.smooth 2 93 140046441 42265385 256827)
                  ⟨3919171000,324503,5668659⟩ 3163588121 2998000466 tariff24)
              (.source 65186
                (.risk 225000000
                  (.leaf ⟨5101925462,5293701182,12623,13942,62373,65186,24795502794,74743628002,
                      1329036878,1374718434,42960796,0,1500000⟩ (.smooth 1 99 142552250
                          37222572 274078)
                      ⟨3919171000,329766,5818828⟩ 3197376750 3031180095 tariff4)
                  (.leaf ⟨5101925462,5284213376,12660,13942,62410,65186,24958001715,74743628002,
                      1329036878,1374099335,46467936,0,1500000⟩ (.smooth 2 99 142429950
                          37150320 273219)
                      ⟨3944171000,304328,5098067⟩ 3024443516 2875946978 tariff4))
                (.leaf ⟨5101925462,5293701182,12623,13942,65186,68000,28836981428,91201549526,
                    1286019433,1329042026,42466225,0,1500000⟩ (.smooth 2 99 133653994 32115910
                        215982)
                    ⟨3919171000,324503,5668659⟩ 3163588121 2998000466 tariff45))))
          (.distance 6449462891
            (.source 65203
              (.leaf ⟨4910149742,5225494970,12656,14470,62406,65203,24940381034,79202732986,
                  1328769198,1374166241,57349437,0,1500000⟩ (.smooth 3 93 142443164 43870365 273312)
                  ⟨3914264000,338646,5245951⟩ 3231303690 3068989910 tariff4)
              (.leaf ⟨4910149742,5225494970,12656,14470,65203,68000,28986123004,96827268546,
                  1286019433,1328774330,52517010,0,1500000⟩ (.smooth 3 93 133602593 38066546 215672)
                  ⟨3914264000,338646,5245951⟩ 3231303690 3068989910 tariff4))
            (.leaf ⟨4910149742,5255749956,12774,14710,62524,68000,25465669468,99476429561,
                1286019433,1372194991,57133879,0,1500000⟩ (.smooth 3 93 142054044 43608225 270591)
                ⟨3969171000,271994,4241398⟩ 2808416777 2676655864 tariff24))))
      (.offset 4841660508
        (.leaf ⟨4475010094,4841660508,14191,16450,63941,68000,32754974891,120497522251,
            1286019433,1348915123,75398748,0,1500000⟩ (.smooth 4 79 137494290 59855362 239980)
            ⟨3983704000,253232,3588761⟩ 2741703895 2507204462 tariff9)
        (.leaf ⟨4841660508,5208310922,12725,14983,62475,68000,25246158468,102561355886,
            1286019433,1373012943,72239545,0,1500000⟩ (.smooth 4 90 142215449 47481430 271718)
            ⟨3983704000,253232,3588761⟩ 2741703895 2507204462 tariff24)))

private theorem partearlyH14 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6389648438,6509277344,60500,68000⟩ :=
    verified cellsearlyH14 (by decide +kernel)

private def cellsearlyH15 : Cover 7900 :=
    (.risk 265000000
      (.offset 4974827110
        (.risk 240000000
          (.leaf ⟨4646727391,4974827110,14137,16242,63887,68000,32440601267,117810572656,
              1286019433,1349789221,51437850,0,1500000⟩ (.smooth 2 84 137664307 52276556 241080)
              ⟨4030481000,207327,3686832⟩ 2497164202 2305754440 tariff66)
          (.leaf ⟨4596138584,4974827110,14137,16444,63887,68000,32440601267,120419328632,
              1286019433,1349789221,59939853,0,1500000⟩ (.smooth 3 83 137664307 53742319 241080)
              ⟨4043518000,194989,3142617⟩ 2371368087 2177872752 tariff9))
        (.risk 240000000
          (.distance 6569091797
            (.source 65246
              (.offset 5149217760
                (.leaf ⟨4974827110,5149217760,13440,14690,63190,65246,28654305715,81334098745,
                    1328092558,1361163880,46980848,0,1500000⟩ (.smooth 2 95 139885216 39875897
                        255741)
                    ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff4)
                (.leaf ⟨5149217760,5323608409,12742,13992,62492,65246,25322091614,75467624995,
                    1328092558,1372729064,45936633,0,1500000⟩ (.smooth 2 100 142159423 35975582
                        271327)
                    ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff24))
              (.offset 5149217760
                (.leaf ⟨4974827110,5149217760,13440,14690,65246,68000,32109705321,99253433717,
                    1286019433,1328097651,43932858,0,1500000⟩ (.smooth 2 95 133472702 35884935
                        214889)
                    ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff9)
                (.leaf ⟨5149217760,5323608409,12742,13992,65246,68000,29376257241,91722543165,
                    1286019433,1328097651,42023639,0,1500000⟩ (.smooth 2 100 133472702 31111888
                        214889)
                    ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff24)))
            (.offset 5164171373
              (.leaf ⟨4974827110,5164171373,13619,14929,63369,68000,29580384353,101945053150,
                  1286019433,1358226252,46704601,0,1500000⟩ (.smooth 2 95 139310137 39511195 251892)
                  ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff9)
              (.source 65306
                (.leaf ⟨5164171373,5353515635,12862,14172,62612,65306,25864890591,77275772396,
                    1327149449,1370728214,45362807,0,1500000⟩ (.smooth 2 101 141764811 34764921
                        268580)
                    ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff24)
                (.leaf ⟨5164171373,5353515635,12862,14172,65306,68000,29929138206,93618331292,
                    1286019433,1327154488,41592840,0,1500000⟩ (.smooth 2 101 133291753 30137132
                        213801)
                    ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff9))))
          (.distance 6569091797
            (.leaf ⟨4974827110,5285998683,12893,14690,62643,68000,26007071257,99253433717,
                1286019433,1370212181,55984075,0,1500000⟩ (.smooth 3 95 141663117 41011708 267876)
                ⟨3999078000,229765,3731261⟩ 2545592175 2426864448 tariff9)
            (.risk 252500000
              (.offset 5145534215
                (.leaf ⟨4974827110,5145534215,13694,14929,63444,68000,29977641436,101945053150,
                    1286019433,1356998796,54586024,0,1500000⟩ (.smooth 3 95 139070157 39359395
                        250297)
                    ⟨4053986000,185870,3062020⟩ 2260895376 2164736969 tariff1)
                (.leaf ⟨5145534215,5316241320,13011,14246,62761,68000,26555758082,94406948717,
                    1286019433,1368251118,53656891,0,1500000⟩ (.smooth 3 100 141276946 35468320
                        265210)
                    ⟨4053986000,185870,3062020⟩ 2260895376 2164736969 tariff9))
              (.leaf ⟨4974827110,5292944873,13104,14929,62854,68000,26996682552,101945053150,
                  1286019433,1366709091,55611202,0,1500000⟩ (.smooth 3 95 140973618 40569738 263127)
                  ⟨4078986000,169028,2624969⟩ 2145179930 2059723631 tariff1)))))
      (.offset 4907590604
        (.leaf ⟨4545532782,4907590604,14406,16646,64156,68000,34038600363,123074417008,
            1286019433,1345445022,73630957,0,1500000⟩ (.smooth 4 81 136820253 56074400 235652)
            ⟨4068518000,170807,2536163⟩ 2201726407 2031240812 tariff1)
        (.leaf ⟨4907590604,5269648425,12958,15198,62708,68000,26307838582,105045283720,
            1286019433,1369131309,70237664,0,1500000⟩ (.smooth 4 93 141450215 43202636 266404)
            ⟨4061340000,178707,2633989⟩ 2235872929 2050887652 tariff9)))

private theorem partearlyH15 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6509277344,6628906250,60500,68000⟩ :=
    verified cellsearlyH15 (by decide +kernel)

private def cellsearlyH16 : Cover 7900 :=
    (.risk 265000000
      (.source 74000
        (.offset 4910149742
          (.risk 240000000
            (.leaf ⟨4578168507,4910149742,13917,16037,68000,74000,39829829333,181457842464,
                1202286749,1286022590,45960246,0,1500000⟩ (.smooth 2 82 125506739 45446198 170284)
                ⟨3908704000,344057,5924516⟩ 3376372337 3042893478 tariff9)
            (.leaf ⟨4526598303,4910149742,13917,16244,68000,74000,39829829333,186090627301,
                1202286749,1286022590,54252576,0,1500000⟩ (.smooth 3 80 125506739 48135428 170284)
                ⟨3933704000,304039,4835221⟩ 3100109985 2804733694 tariff9))
          (.risk 240000000
            (.distance 6449462891
              (.source 71000
                (.offset 5086971849
                  (.leaf ⟨4910149742,5086971849,13210,14470,68000,71000,36282594741,120234950483,
                      1242867231,1286022590,40998327,0,1500000⟩ (.smooth 2 93 125506739
                          33041400 170284)
                      ⟨3889264000,382811,6419249⟩ 3522480722 3339434740 tariff4)
                  (.leaf ⟨5086971849,5263793956,12503,13763,68000,71000,33005312607,110454967673,
                      1242867231,1286022590,39199105,0,1500000⟩ (.smooth 2 98 125506739
                          28543344 170284)
                      ⟨3889264000,382811,6419249⟩ 3522480722 3339434740 tariff4))
                (.leaf ⟨4910149742,5263793956,12503,14470,71000,74000,38754470787,149447748163,
                    1202286749,1242869182,37355085,0,1500000⟩ (.smooth 2 93 117564206 28396785
                        132245)
                    ⟨3889264000,382811,6419249⟩ 3522480722 3339434740 tariff4))
              (.source 71000
                (.offset 5101925462
                  (.leaf ⟨4910149742,5101925462,13390,14710,68000,71000,37159413851,123715013424,
                      1242867231,1286022590,40998327,0,1500000⟩ (.smooth 2 93 125506739
                          33041400 170284)
                      ⟨3919171000,324503,5668659⟩ 3163588121 2998000466 tariff9)
                  (.leaf ⟨5101925462,5293701182,12623,13942,68000,71000,33543277736,112865774520,
                      1242867231,1286022590,38868589,0,1500000⟩ (.smooth 2 99 125506739
                          27717055 170284)
                      ⟨3919171000,324503,5668659⟩ 3163588121 2998000466 tariff24))
                (.leaf ⟨4910149742,5293701182,12623,14710,71000,74000,39416264869,154014015445,
                    1202286749,1242869182,37355085,0,1500000⟩ (.smooth 2 93 117564206 28396785
                        132245)
                    ⟨3919171000,324503,5668659⟩ 3163588121 2998000466 tariff24)))
            (.distance 6449462891
              (.leaf ⟨4910149742,5225494970,12656,14470,68000,74000,33692507314,149447748163,
                  1202286749,1286022590,48214965,0,1500000⟩ (.smooth 3 93 125506739 33041400 170284)
                  ⟨3914264000,338646,5245951⟩ 3231303690 3068989910 tariff24)
              (.leaf ⟨4910149742,5255749956,12774,14710,68000,74000,34230703293,154014015445,
                  1202286749,1286022590,48214965,0,1500000⟩ (.smooth 3 93 125506739 33041400 170284)
                  ⟨3969171000,271994,4241398⟩ 2808416777 2676655864 tariff9))))
        (.offset 4910149742
          (.leaf ⟨4526598303,4910149742,13917,16244,74000,80000,55932280694,295143410112,
              1128035306,1202288018,45264990,0,1500000⟩ (.smooth 3 80 110307739 36379558 102769)
              ⟨3933704000,318196,5209862⟩ 3191193751 2893107090 tariff66)
          (.risk 240000000
            (.distance 6449462891
              (.leaf ⟨4910149742,5263793956,12503,14470,74000,80000,45513749115,231514723128,
                  1128035306,1202288018,34136154,0,1500000⟩ (.smooth 2 93 110307739 24414205 102769)
                  ⟨3889264000,382811,6419249⟩ 3522480722 3339434740 tariff45)
              (.source 77000
                (.leaf ⟨4910149742,5293701182,12623,14710,74000,77000,46326849120,191913468720,
                    1164071605,1202288018,34136154,0,1500000⟩ (.smooth 2 93 110307739 24414205
                        102769)
                    ⟨3919171000,324503,5668659⟩ 3163588121 2998000466 tariff9)
                (.leaf ⟨4910149742,5293701182,12623,14710,77000,80000,54460934661,239349841833,
                    1128035306,1164072492,31285354,0,1500000⟩ (.smooth 2 93 103664791 20997961
                        79915)
                    ⟨3919171000,324503,5668659⟩ 3163588121 2998000466 tariff9)))
            (.leaf ⟨4910149742,5255749956,12535,14710,74000,80000,45729350229,239349841833,
                1128035306,1202288018,40478849,0,1500000⟩ (.smooth 3 93 110307739 24414205 102769)
                ⟨3951526000,284422,4185800⟩ 2929866243 2645712746 tariff9))))
      (.source 74000
        (.offset 4841660508
          (.leaf ⟨4475010094,4841660508,14191,16450,68000,74000,41280864043,190799696273,
              1202286749,1286022590,66736131,0,1500000⟩ (.smooth 4 79 125506739 49536466 170284)
              ⟨3983704000,253232,3588761⟩ 2741703895 2507204462 tariff1)
          (.leaf ⟨4841660508,5208310922,12725,14983,68000,74000,34006342004,159351811968,
              1202286749,1286022590,61344773,0,1500000⟩ (.smooth 4 90 125506739 36058071 170284)
              ⟨3983704000,253232,3588761⟩ 2741703895 2507204462 tariff9))
        (.leaf ⟨4475010094,5208310922,12725,16450,74000,80000,47027907425,303439070532,
            1128035306,1202288018,56193782,0,1500000⟩ (.smooth 4 79 110307739 37503450 102769)
            ⟨3995667000,231710,3291550⟩ 2638336045 2434026692 tariff37)))

private theorem partearlyH16 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6389648438,6509277344,68000,80000⟩ :=
    verified cellsearlyH16 (by decide +kernel)

private def cellsearlyH17 : Cover 7900 :=
    (.offset 4974827110
      (.risk 240000000
        (.distance 6569091797
          (.leaf ⟨4646727391,4974827110,14137,16002,68000,74000,40991429683,180684229516,
              1202286749,1286022590,44942179,0,1500000⟩ (.smooth 2 84 125506739 42901029 170284)
              ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff9)
          (.leaf ⟨4680874613,4974827110,14377,16105,68000,74000,42290995222,182968860491,
              1202286749,1286022590,44453828,0,1500000⟩ (.smooth 2 85 125506739 41680153 170284)
              ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff1))
        (.leaf ⟨4596138584,4974827110,14137,16444,68000,74000,40991429683,190661132489,
            1202286749,1286022590,52660834,0,1500000⟩ (.smooth 3 83 125506739 44156074 170284)
            ⟨4043518000,194989,3142617⟩ 2371368087 2177872752 tariff1))
      (.risk 240000000
        (.distance 6569091797
          (.source 71000
            (.offset 5149217760
              (.leaf ⟨4974827110,5149217760,13440,14690,68000,71000,37406117651,123421836255,
                  1242867231,1286022590,40248253,0,1500000⟩ (.smooth 2 95 125506739 31166214 170284)
                  ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff9)
              (.leaf ⟨5149217760,5323608409,12742,13992,68000,71000,34084040782,113547001459,
                  1242867231,1286022590,38547253,0,1500000⟩ (.smooth 2 100 125506739 26913714
                      170284)
                  ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff9))
            (.offset 5149217760
              (.leaf ⟨4974827110,5149217760,13440,14690,71000,74000,44185213660,153629016007,
                  1202286749,1242869182,36691864,0,1500000⟩ (.smooth 2 95 117564206 26738732 132245)
                  ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff9)
              (.leaf ⟨5149217760,5323608409,12742,13992,71000,74000,40082097585,140695781044,
                  1202286749,1242869182,35192486,0,1500000⟩ (.smooth 2 100 117564206 22990287
                      132245)
                  ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff9)))
          (.source 71000
            (.offset 5164171373
              (.leaf ⟨4974827110,5164171373,13619,14929,68000,71000,38300656818,126963463745,
                  1242867231,1286022590,40248253,0,1500000⟩ (.smooth 2 95 125506739 31166214 170284)
                  ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff9)
              (.leaf ⟨5164171373,5353515635,12862,14172,68000,71000,34636770777,116027977673,
                  1242867231,1286022590,38234852,0,1500000⟩ (.smooth 2 101 125506739 26132712
                      170284)
                  ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff37))
            (.offset 5164171373
              (.leaf ⟨4974827110,5164171373,13619,14929,71000,74000,45293668625,158283698342,
                  1202286749,1242869182,36691864,0,1500000⟩ (.smooth 2 95 117564206 26738732 132245)
                  ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff1)
              (.leaf ⟨5164171373,5353515635,12862,14172,71000,74000,40763275485,143938771595,
                  1202286749,1242869182,34917870,0,1500000⟩ (.smooth 2 101 117564206 22303749
                      132245)
                  ⟨4025397000,213458,3769304⟩ 2434722181 2321530650 tariff53))))
        (.distance 6569091797
          (.leaf ⟨4974827110,5285998683,12893,14690,68000,74000,34780780804,153629016007,
              1202286749,1286022590,47464890,0,1500000⟩ (.smooth 3 95 125506739 31166214 170284)
              ⟨3999078000,229765,3731261⟩ 2545592175 2426864448 tariff37)
          (.leaf ⟨4974827110,5316241320,13011,14929,68000,74000,35333573224,158283698342,
              1202286749,1286022590,47464890,0,1500000⟩ (.smooth 3 95 125506739 31166214 170284)
              ⟨4059967000,178029,2941915⟩ 2227195607 2137528255 tariff32))))

private theorem partearlyH17 : Safe fineEarly ⟨220000000,265000000,3375000000,6750000000,
    6509277344,6628906250,68000,74000⟩ :=
    verified cellsearlyH17 (by decide +kernel)

private def cellsearlyH18 : Cover 7900 :=
    (.offset 4974827110
      (.risk 240000000
        (.leaf ⟨4646727391,4974827110,14137,16242,74000,80000,57726968433,295063848635,
            1128035306,1202288018,37250136,0,1500000⟩ (.smooth 2 84 110307739 32199159 102769)
            ⟨4018518000,221216,3860895⟩ 2555737738 2336696456 tariff1)
        (.leaf ⟨4596138584,4974827110,14137,16444,74000,80000,57726968433,303194607255,
            1128035306,1202288018,43992657,0,1500000⟩ (.smooth 3 83 110307739 33198725 102769)
            ⟨4043518000,194989,3142617⟩ 2371368087 2177872752 tariff1))
      (.risk 240000000
        (.distance 6569091797
          (.source 77000
            (.leaf ⟨4974827110,5323608409,12742,14690,74000,77000,47145644735,191408463537,
                1164071605,1202288018,33549937,0,1500000⟩ (.smooth 2 95 110307739 22948662 102769)
                ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff37)
            (.leaf ⟨4974827110,5323608409,12742,14690,77000,80000,55466642095,238688148535,
                1128035306,1164072492,30767369,0,1500000⟩ (.smooth 2 95 103664791 19702999 79915)
                ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff37))
          (.source 77000
            (.offset 5164171373
              (.leaf ⟨4974827110,5164171373,13619,14929,74000,77000,53578839319,197519061025,
                  1164071605,1202288018,33549937,0,1500000⟩ (.smooth 2 95 110307739 22948662 102769)
                  ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff1)
              (.leaf ⟨5164171373,5353515635,12862,14172,74000,77000,47984062045,178723085988,
                  1164071605,1202288018,31987445,0,1500000⟩ (.smooth 2 101 110307739 19042433
                      102769)
                  ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff32))
            (.offset 5164171373
              (.leaf ⟨4974827110,5164171373,13619,14929,77000,80000,63398444015,246701290434,
                  1128035306,1164072492,30767369,0,1500000⟩ (.smooth 2 95 103664791 19702999 79915)
                  ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff1)
              (.leaf ⟨5164171373,5353515635,12862,14172,77000,80000,56497373866,222100027237,
                  1128035306,1164072492,29391620,0,1500000⟩ (.smooth 2 101 103664791 16263627 79915)
                  ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff32))))
        (.distance 6569091797
          (.leaf ⟨4974827110,5285998683,12893,14690,74000,80000,48202753107,238688148535,
              1128035306,1202288018,39892632,0,1500000⟩ (.smooth 3 95 110307739 22948662 102769)
              ⟨3999078000,229765,3731261⟩ 2545592175 2426864448 tariff32)
          (.leaf ⟨4974827110,5316241320,13011,14929,74000,80000,49043154361,246701290434,
              1128035306,1202288018,39892632,0,1500000⟩ (.smooth 3 95 110307739 22948662 102769)
              ⟨4053986000,183564,3001035⟩ 2245814905 2149954445 tariff1))))

private theorem partearlyH18 : Safe fineEarly ⟨220000000,265000000,3375000000,6750000000,
    6509277344,6628906250,74000,80000⟩ :=
    verified cellsearlyH18 (by decide +kernel)

private def cellsearlyH19 : Cover 7900 :=
    (.source 74000
      (.offset 4907590604
        (.leaf ⟨4545532782,4907590604,14406,16646,68000,74000,42450345490,195373001260,
            1202286749,1286022590,65630477,0,1500000⟩ (.smooth 4 81 125506739 46772331 170284)
            ⟨4068518000,170807,2536163⟩ 2201726407 2031240812 tariff1)
        (.leaf ⟨4907590604,5269648425,12958,15198,68000,74000,35084376216,163665378352,
            1202286749,1286022590,60138105,0,1500000⟩ (.smooth 4 93 125506739 33041400 170284)
            ⟨4068518000,170807,2536163⟩ 2201726407 2031240812 tariff32))
      (.offset 4907590604
        (.leaf ⟨4545532782,4907590604,14406,16646,74000,80000,59989305508,311519850999,
            1128035306,1202288018,55307628,0,1500000⟩ (.smooth 4 81 110307739 35288065 102769)
            ⟨4068518000,170807,2536163⟩ 2201726407 2031240812 tariff1)
        (.leaf ⟨4907590604,5269648425,12958,15198,74000,80000,48664120079,256001325634,
            1128035306,1202288018,50958084,0,1500000⟩ (.smooth 4 93 110307739 24414205 102769)
            ⟨4068518000,170807,2536163⟩ 2201726407 2031240812 tariff1)))

private theorem partearlyH19 : Safe fineEarly ⟨265000000,290000000,3375000000,6750000000,
    6509277344,6628906250,68000,80000⟩ :=
    verified cellsearlyH19 (by decide +kernel)

private def cellsearlyH20 : Cover 7900 :=
    (.source 68000
      (.distance 6509277344
        (.risk 315000000
          (.leaf ⟨4423403863,5160871889,12915,16656,62665,68000,26108466812,123207070426,
              1286019433,1369846175,84463380,0,1500000⟩ (.smooth 5 77 141591008 67073718 267377)
              ⟨4008704000,223595,2934006⟩ 2537806240 2330485704 tariff9)
          (.offset 4732278841
            (.leaf ⟨4351124827,4732278841,14629,16946,64379,68000,35425745010,127104301957,
                1286019433,1341862783,107082385,0,1500000⟩ (.smooth 7 75 136125973 65478256 231245)
                ⟨4033704000,196734,2388517⟩ 2353205505 2170256306 tariff1)
            (.leaf ⟨4732278841,5113432855,13104,15421,62854,68000,26996682552,107673050377,
                1286019433,1366709091,103467095,0,1500000⟩ (.smooth 7 87 140973618 50603747 263127)
                ⟨4033704000,196734,2388517⟩ 2353205505 2170256306 tariff9)))
        (.risk 315000000
          (.leaf ⟨4494909968,5223055531,13144,16849,62894,68000,27188665820,125789882825,
              1286019433,1366046815,82482024,0,1500000⟩ (.smooth 5 79 140843432 62857391 262237)
              ⟨4093518000,150389,2066619⟩ 2058006631 1907772173 tariff1)
          (.leaf ⟨4424009415,5176462636,13331,17133,63081,68000,28105240920,129669382618,
              1286019433,1362958327,109189516,0,1500000⟩ (.smooth 7 77 140237018 65797044 258114)
              ⟨4111340000,138265,1745256⟩ 1956084378 1812647043 tariff1)))
      (.distance 6509277344
        (.risk 315000000
          (.leaf ⟨4423403863,5160871889,12915,16656,68000,80000,34883287314,311937111015,
              1128035306,1286022590,72286705,0,1500000⟩ (.smooth 5 77 125506739 52456399 170284)
              ⟨4008704000,223595,2934006⟩ 2537806240 2330485704 tariff32)
          (.source 74000
            (.leaf ⟨4351124827,5113432855,13104,16946,68000,74000,35774448525,202551470505,
                1202286749,1286022590,98002167,0,1500000⟩ (.smooth 7 75 125506739 55540453 170284)
                ⟨4033704000,196734,2388517⟩ 2353205505 2170256306 tariff32)
            (.leaf ⟨4351124827,5113432855,13104,16946,74000,80000,49714471154,324251101702,
                1128035306,1202288018,85435648,0,1500000⟩ (.smooth 7 75 110307739 42341757 102769)
                ⟨4033704000,196734,2388517⟩ 2353205505 2170256306 tariff1)))
        (.risk 315000000
          (.leaf ⟨4494909968,5223055531,13144,16849,68000,80000,35965492730,320086058065,
              1128035306,1286022590,71118732,0,1500000⟩ (.smooth 5 79 125506739 49536466 170284)
              ⟨4093518000,150389,2066619⟩ 2058006631 1907772173 tariff18)
          (.source 74000
            (.leaf ⟨4424009415,5176462636,13331,17133,68000,74000,36870067275,207137223791,
                1202286749,1286022590,96768545,0,1500000⟩ (.smooth 7 77 125506739 52456399 170284)
                ⟨4118518000,131922,1676516⟩ 1928158372 1796043436 tariff18)
            (.leaf ⟨4424009415,5176462636,13331,17133,74000,80000,51386780454,332413735207,
                1128035306,1202288018,84439798,0,1500000⟩ (.smooth 7 77 110307739 39852132 102769)
                ⟨4118518000,131922,1676516⟩ 1928158372 1796043436 tariff8)))))

private theorem partearlyH20 : Safe fineEarly ⟨290000000,350000000,3375000000,6750000000,
    6389648438,6628906250,60500,80000⟩ :=
    verified cellsearlyH20 (by decide +kernel)

private def cellsearlyH21 : Cover 7900 :=
    (.distance 6509277344
      (.risk 265000000
        (.source 86000
          (.offset 4910149742
            (.leaf ⟨4526598303,4910149742,13917,16244,80000,86000,78645436639,469851374108,
                1061840066,1128035976,38154378,0,1500000⟩ (.smooth 3 80 97571678 27540137 62182)
                ⟨3933704000,318196,5209862⟩ 3191193751 2893107090 tariff1)
            (.risk 240000000
              (.distance 6449462891
                (.leaf ⟨4910149742,5263793956,12503,14470,80000,86000,62814880097,359814752680,
                    1061840066,1128035976,28754498,0,1500000⟩ (.smooth 2 93 97571678 18066366 62182)
                    ⟨3889264000,382811,6419249⟩ 3522480722 3339434740 tariff9)
                (.leaf ⟨4910149742,5293701182,12623,14710,80000,86000,64038013289,373202928789,
                    1061840066,1128035976,28754498,0,1500000⟩ (.smooth 2 93 97571678 18066366 62182)
                    ⟨3919171000,324503,5668659⟩ 3163588121 2998000466 tariff9))
              (.leaf ⟨4910149742,5255749956,12535,14710,80000,86000,63138990634,373202928789,
                  1061840066,1128035976,34364870,0,1500000⟩ (.smooth 3 93 97571678 18066366 62182)
                  ⟨3933704000,304039,4835221⟩ 3100109985 2804733694 tariff53)))
          (.offset 4910149742
            (.leaf ⟨4526598303,4910149742,13917,16244,86000,92000,110726368442,750414285745,
                1002531179,1061840542,32482230,0,1500000⟩ (.smooth 3 80 86817459 20881667 37718)
                ⟨3933704000,318196,5209862⟩ 3191193751 2893107090 tariff1)
            (.leaf ⟨4910149742,5293701182,12383,14710,86000,92000,84974968748,583613917514,
                1002531179,1061840542,29484894,0,1500000⟩ (.smooth 3 93 86817459 13388326 37718)
                ⟨3926526000,316986,4997395⟩ 3152702080 2832696526 tariff53)))
        (.leaf ⟨4475010094,5208310922,12725,16450,80000,92000,65094360695,775850941706,
            1002531179,1128035976,47783884,0,1500000⟩ (.smooth 4 79 97571678 28440628 62182)
            ⟨3976526000,250825,3413039⟩ 2701937658 2450817635 tariff97))
      (.risk 265000000
        (.source 86000
          (.offset 4974827110
            (.leaf ⟨4596138584,4974827110,14137,16444,80000,86000,81405117401,483975396379,
                1061840066,1128035976,37138590,0,1500000⟩ (.smooth 3 83 97571678 25000667 62182)
                ⟨4018518000,215545,3701015⟩ 2518500623 2300718428 tariff33)
            (.risk 240000000
              (.distance 6569091797
                (.leaf ⟨4974827110,5323608409,12742,14690,80000,86000,65271924165,372070411075,
                    1061840066,1128035976,28296942,0,1500000⟩ (.smooth 2 95 97571678 16922476 62182)
                    ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff53)
                (.source 83000
                  (.offset 5164171373
                    (.leaf ⟨4974827110,5164171373,13619,14929,80000,83000,75040572467,308389520649,
                        1094009099,1128035976,28296942,0,1500000⟩ (.smooth 2 95 97571678
                            16922476 62182)
                        ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff1)
                    (.leaf ⟨5164171373,5353515635,12862,14172,80000,83000,66537671593,276223392498,
                        1094009099,1128035976,27085989,0,1500000⟩ (.smooth 2 101 97571678
                            13895093 62182)
                        ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff54))
                  (.leaf ⟨4974827110,5353515635,12862,14929,83000,86000,78382294272,385807927962,
                      1061840066,1094009642,26098142,0,1500000⟩ (.smooth 2 95 91972367 14539517
                          48414)
                      ⟨4028986000,208376,3689640⟩ 2414341890 2305728317 tariff54)))
              (.distance 6569091797
                (.leaf ⟨4974827110,5285998683,12893,14690,80000,86000,66868199954,372070411075,
                    1061840066,1128035976,33907314,0,1500000⟩ (.smooth 3 95 97571678 16922476 62182)
                    ⟨3999078000,229765,3731261⟩ 2545592175 2426864448 tariff1)
                (.leaf ⟨4974827110,5316241320,13011,14929,80000,86000,68139800461,385807927962,
                    1061840066,1128035976,33907314,0,1500000⟩ (.smooth 3 95 97571678 16922476 62182)
                    ⟨4053986000,183564,3001035⟩ 2245814905 2149954445 tariff18))))
          (.offset 4974827110
            (.leaf ⟨4596138584,4974827110,14137,16444,86000,92000,114952086356,775099112444,
                1002531179,1061840542,31672100,0,1500000⟩ (.smooth 3 83 86817459 18856341 37718)
                ⟨4018518000,215545,3701015⟩ 2518500623 2300718428 tariff8)
            (.risk 240000000
              (.distance 6569091797
                (.leaf ⟨4974827110,5323608409,12742,14690,86000,92000,90456490670,581682818162,
                    1002531179,1061840542,24136157,0,1500000⟩ (.smooth 2 95 86817459 12496493 37718)
                    ⟨3974078000,260491,4581299⟩ 2752435628 2618091463 tariff32)
                (.leaf ⟨4974827110,5353515635,12862,14929,86000,92000,92359345825,605145927746,
                    1002531179,1061840542,24136157,0,1500000⟩ (.smooth 2 95 86817459 12496493 37718)
                    ⟨4025397000,213458,3769304⟩ 2434722181 2321530650 tariff98))
              (.leaf ⟨4974827110,5316241320,12772,14929,86000,92000,90928827078,605145927746,
                  1002531179,1061840542,29128161,0,1500000⟩ (.smooth 3 95 86817459 12496493 37718)
                  ⟨4055481000,182739,3001254⟩ 2319729055 2150617715 tariff33))))
        (.source 86000
          (.leaf ⟨4545532782,5269648425,12958,16646,80000,86000,67566009889,498624259345,
              1061840066,1128035976,47074506,0,1500000⟩ (.smooth 4 81 97571678 26667183 62182)
              ⟨4068518000,170807,2536163⟩ 2201726407 2031240812 tariff18)
          (.leaf ⟨4545532782,5269648425,12958,16646,86000,92000,93907798110,800778517483,
              1002531179,1061840542,40450908,0,1500000⟩ (.smooth 4 81 86817459 20184216 37718)
              ⟨4068518000,170807,2536163⟩ 2201726407 2031240812 tariff40))))

private theorem partearlyH21 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6389648438,6628906250,80000,92000⟩ :=
    verified cellsearlyH21 (by decide +kernel)

private def cellsearlyH22 : Cover 7900 :=
    (.distance 6509277344
      (.risk 315000000
        (.leaf ⟨4423403863,5160871889,12915,16656,80000,92000,67103657550,802069646748,
            1002531179,1128035976,52502239,0,1500000⟩ (.smooth 5 77 97571678 30327578 62182)
            ⟨4008704000,223595,2934006⟩ 2537806240 2330485704 tariff1)
        (.leaf ⟨4351124827,5113432855,13104,16946,80000,92000,69157169314,840345743774,
            1002531179,1128035976,75342728,0,1500000⟩ (.smooth 7 75 97571678 32334997 62182)
            ⟨4033704000,196734,2388517⟩ 2353205505 2170256306 tariff18))
      (.risk 315000000
        (.leaf ⟨4494909968,5223055531,13144,16849,80000,92000,69598904644,827362154690,
            1002531179,1128035976,51747459,0,1500000⟩ (.smooth 5 79 97571678 28440628 62182)
            ⟨4093518000,150389,2066619⟩ 2058006631 1907772173 tariff8)
        (.leaf ⟨4424009415,5176462636,13331,17133,80000,92000,71697633243,865899738713,
            1002531179,1128035976,74539761,0,1500000⟩ (.smooth 7 77 97571678 30327578 62182)
            ⟨4118518000,131922,1676516⟩ 1928158372 1796043436 tariff46)))

private theorem partearlyH22 : Safe fineEarly ⟨290000000,350000000,3375000000,6750000000,
    6389648438,6628906250,80000,92000⟩ :=
    verified cellsearlyH22 (by decide +kernel)

private def cellsearlyH23 : Cover 7900 :=
    (.distance 6270019532
      (.source 68000
        (.risk 375000000
          (.leaf ⟨4149954731,4539416877,14443,16793,64193,68000,34264760115,125036027377,
              1286019433,1344849466,41255681,363127434,1500000⟩ (.cone 14564 1553564588 6188444)
              ⟨3864075000,392052,4153272⟩ 3588196120 3254857306 tariff45)
          (.leaf ⟨4096192684,4539416877,14443,17008,64193,68000,34264760115,127950204735,
              1286019433,1344849466,45382928,357987189,1500000⟩ (.cone 14780 1660504505 5890159)
              ⟨3889075000,351884,3492203⟩ 3320839716 3024701943 tariff9))
        (.source 74000
          (.risk 375000000
            (.leaf ⟨4149954731,4539416877,14443,16793,68000,74000,42654386924,198863231717,
                1202286749,1286022590,38566474,347243387,1500000⟩ (.cone 14564 1553564588 5032723)
                ⟨3864075000,392052,4153272⟩ 3588196120 3254857306 tariff24)
            (.leaf ⟨4096192684,4539416877,14443,17008,68000,74000,42654386924,204062332682,
                1202286749,1286022590,42547097,342327988,1500000⟩ (.cone 14780 1660504505 4781397)
                ⟨3889075000,351884,3492203⟩ 3320839716 3024701943 tariff9))
          (.leaf ⟨4096192684,4539416877,14443,17008,74000,80000,60306436053,326937906913,
              1128035306,1202288018,37829239,323276031,1500000⟩ (.cone 14439 1622882976 3762120)
              ⟨3864075000,385427,4040922⟩ 3547127149 3215044537 tariff1)))
      (.source 68000
        (.leaf ⟨4172329458,4539416877,14922,17182,64672,68000,37338918801,130348330360,
            1286019433,1337182173,41913465,355395887,1500000⟩ (.cone 14617 1590185030 5956046)
            ⟨3973889000,250091,2654867⟩ 2683839294 2463796134 tariff66)
        (.source 74000
          (.leaf ⟨4172329458,4539416877,14922,17182,68000,74000,45371198342,208353147874,
              1202286749,1286022590,39552003,341798708,1500000⟩ (.cone 14617 1590185030 4969905)
              ⟨3973889000,250091,2654867⟩ 2683839294 2463796134 tariff96)
          (.leaf ⟨4172329458,4539416877,14922,17182,74000,80000,64545549341,334581896235,
              1128035306,1202288018,35929248,319543758,1500000⟩ (.cone 14617 1590185030 3598183)
              ⟨3973889000,250091,2654867⟩ 2683839294 2463796134 tariff1))))

private theorem partearlyH23 : Safe fineEarly ⟨350000000,400000000,3375000000,4539416877,
    6150390625,6389648438,60500,80000⟩ :=
    verified cellsearlyH23 (by decide +kernel)

private def cellsearlyH24 : Cover 7900 :=
    (.source 68000
      (.distance 6270019532
        (.risk 375000000
          (.offset 4728754422
            (.leaf ⟨4539416877,4728754422,13686,15235,63436,68000,29935003273,105477639222,
                1286019433,1357129630,32287064,344240892,1500000⟩ (.cone 15531 1402966676 5174076)
                ⟨3864075000,392052,4153272⟩ 3588196120 3254857306 tariff4)
            (.distance 6210205078
              (.leaf ⟨4728754422,4885749861,13058,14239,62808,68000,26777645937,94332118012,
                  1286019433,1367471423,28873938,336242393,1500000⟩ (.cone 16035 1338167104 4779686)
                  ⟨3819635000,457931,4885474⟩ 3900119150 3697467858 tariff4)
              (.leaf ⟨4728754422,4918091967,13168,14478,62918,68000,27304537869,96914636532,
                  1286019433,1365649727,28811479,335794463,1500000⟩ (.cone 16035 1338167104 4749311)
                  ⟨3874542000,370561,3978078⟩ 3368907073 3203193199 tariff4)))
          (.leaf ⟨4539416877,4868864985,13126,15235,62876,68000,27102097981,105477639222,
              1286019433,1366344768,34809222,339813296,1500000⟩ (.cone 15849 1481452193 4967684)
              ⟨3889075000,351884,3492203⟩ 3320839716 3024701943 tariff4))
        (.risk 375000000
          (.offset 4761028974
            (.leaf ⟨4539416877,4761028974,14035,15714,63785,68000,31855361940,111206478477,
                1286019433,1351443085,32072031,342798479,1500000⟩ (.cone 15531 1402966676 5072608)
                ⟨3948889000,268296,2971248⟩ 2812551514 2566825779 tariff9)
            (.distance 6329833985
              (.leaf ⟨4761028974,4950388616,13278,14588,63028,68000,27842238728,98122484662,
                  1286019433,1363832396,28152188,333565733,1500000⟩ (.cone 16123 1327617623 4624889)
                  ⟨3929449000,298799,3227791⟩ 2927969263 2792941636 tariff24)
              (.leaf ⟨4761028974,4982641070,13388,14827,63138,68000,28390984660,100789150465,
                  1286019433,1362019415,28091450,333122314,1500000⟩ (.cone 16123 1327617623 4595413)
                  ⟨3984357000,240084,2609800⟩ 2563424273 2453790354 tariff9)))
          (.leaf ⟨4539416877,4934324598,13342,15714,63092,68000,28160150053,111206478477,
              1286019433,1362777042,34669978,338925993,1500000⟩ (.cone 15849 1481452193 4906334)
              ⟨3973889000,240384,2492767⟩ 2622363382 2404495288 tariff9)))
      (.distance 6270019532
        (.source 74000
          (.risk 375000000
            (.offset 4728754422
              (.leaf ⟨4539416877,4728754422,13686,15235,68000,74000,38640083896,164417612040,
                  1202286749,1286022590,29690981,326204332,1500000⟩ (.cone 15531 1402966676 3998059)
                  ⟨3864075000,392052,4153272⟩ 3588196120 3254857306 tariff9)
              (.leaf ⟨4728754422,4918091967,12929,14478,68000,74000,34948651199,149598079604,
                  1202286749,1286022590,26202939,316215246,1500000⟩ (.cone 16035 1338167104 3543184)
                  ⟨3864075000,392052,4153272⟩ 3588196120 3254857306 tariff45))
            (.leaf ⟨4539416877,4868864985,13126,15235,68000,74000,35879416742,164417612040,
                1202286749,1286022590,31792794,319836973,1500000⟩ (.cone 15849 1481452193 3704938)
                ⟨3889075000,351884,3492203⟩ 3320839716 3024701943 tariff9))
          (.risk 375000000
            (.leaf ⟨4539416877,4918091967,12929,15235,74000,80000,48457806281,257304224841,
                1128035306,1202288018,26879837,304964751,1500000⟩ (.cone 15531 1402966676 2859163)
                ⟨3864075000,392052,4153272⟩ 3588196120 3254857306 tariff24)
            (.leaf ⟨4539416877,4868864985,13126,15235,74000,80000,49874443061,257304224841,
                1128035306,1202288018,28897879,299011980,1500000⟩ (.cone 15849 1481452193 2638208)
                ⟨3889075000,351884,3492203⟩ 3320839716 3024701943 tariff9)))
        (.source 74000
          (.risk 375000000
            (.offset 4761028974
              (.leaf ⟨4539416877,4761028974,14035,15714,68000,74000,40449375885,174423645980,
                  1202286749,1286022590,29690981,326204332,1500000⟩ (.cone 15531 1402966676 3998059)
                  ⟨3948889000,268296,2971248⟩ 2812551514 2566825779 tariff37)
              (.distance 6329833985
                (.leaf ⟨4761028974,4950388616,13278,14588,68000,74000,36611766091,151678222515,
                    1202286749,1286022590,25654625,314535033,1500000⟩ (.cone 16123 1327617623
                        3469042)
                    ⟨3929449000,298799,3227791⟩ 2927969263 2792941636 tariff9)
                (.leaf ⟨4761028974,4982641070,13388,14827,68000,74000,37149574273,156282734069,
                    1202286749,1286022590,25654625,314535033,1500000⟩ (.cone 16123 1327617623
                        3469042)
                    ⟨3984357000,240084,2609800⟩ 2563424273 2453790354 tariff37)))
            (.leaf ⟨4539416877,4934324598,13342,15714,68000,74000,36923868847,174423645980,
                1202286749,1286022590,31792794,319836973,1500000⟩ (.cone 15849 1481452193 3704938)
                ⟨3973889000,240384,2492767⟩ 2622363382 2404495288 tariff53))
          (.risk 375000000
            (.offset 4761028974
              (.leaf ⟨4539416877,4761028974,14035,15714,74000,80000,56888751113,274702760877,
                  1128035306,1202288018,26879837,304964751,1500000⟩ (.cone 15531 1402966676 2859163)
                  ⟨3948889000,268296,2971248⟩ 2812551514 2566825779 tariff1)
              (.leaf ⟨4761028974,4982641070,13149,14827,74000,80000,50042165695,243253069772,
                  1128035306,1202288018,23202821,294055256,1500000⟩ (.cone 16123 1327617623 2461119)
                  ⟨3985852000,238788,2605227⟩ 2646544334 2452644580 tariff37))
            (.leaf ⟨4539416877,4934324598,13342,15714,74000,80000,51469047185,274702760877,
                1128035306,1202288018,28897879,299011980,1500000⟩ (.cone 15849 1481452193 2638208)
                ⟨3973889000,240384,2492767⟩ 2622363382 2404495288 tariff1)))))

private theorem partearlyH24 : Safe fineEarly ⟨350000000,400000000,4539416877,6750000000,
    6150390625,6389648438,60500,80000⟩ :=
    verified cellsearlyH24 (by decide +kernel)

private def cellsearlyH25 : Cover 7900 :=
    (.offset 4539416877
      (.leaf ⟨4096192684,4539416877,14443,17487,80000,92000,85387258869,916215820658,
          1002531179,1128035976,34705426,303310844,1500000⟩ (.cone 14439 1622882976 2741638)
          ⟨3927954000,296089,3159460⟩ 3099508291 2597451093 tariff100)
      (.distance 6270019532
        (.leaf ⟨4539416877,4918091967,12929,15235,80000,92000,67253879582,636447345892,
            1002531179,1128035976,25744203,283017822,1500000⟩ (.cone 15531 1446324971 2052902)
            ⟨3864075000,385427,4040922⟩ 3547127149 3215044537 tariff37)
        (.source 86000
          (.risk 375000000
            (.offset 4761028974
              (.leaf ⟨4539416877,4761028974,14035,15714,80000,86000,80115062392,434187213779,
                  1061840066,1128035976,24590702,286130449,1500000⟩ (.cone 15531 1402966676 2052902)
                  ⟨3948889000,268296,2971248⟩ 2812551514 2566825779 tariff1)
              (.leaf ⟨4761028974,4982641070,13149,14827,80000,86000,69654298398,379890358871,
                  1061840066,1128035976,21214252,275894713,1500000⟩ (.cone 16123 1327617623 1752918)
                  ⟨3948889000,268296,2971248⟩ 2812551514 2566825779 tariff1))
            (.leaf ⟨4539416877,4934324598,13342,15714,80000,86000,71822829742,434187213779,
                1061840066,1128035976,26524592,280545315,1500000⟩ (.cone 15849 1481452193 1886073)
                ⟨3973889000,240384,2492767⟩ 2622363382 2404495288 tariff1))
          (.leaf ⟨4539416877,4982641070,13149,15714,86000,92000,97059095317,688421021460,
              1002531179,1061840542,23781228,266409764,1500000⟩ (.cone 15531 1446324971 1479594)
              ⟨3973889000,250091,2654867⟩ 2683839294 2463796134 tariff18))))

private theorem partearlyH25 : Safe fineEarly ⟨350000000,400000000,3375000000,6750000000,
    6150390625,6389648438,80000,92000⟩ :=
    verified cellsearlyH25 (by decide +kernel)

private def cellsearlyH26 : Cover 7900 :=
    (.source 80000
      (.offset 4383474198
        (.risk 450000000
          (.distance 6270019532
            (.leaf ⟨3988607368,4383474198,15067,17439,64817,80000,38325480379,346155949077,
                1128035306,1334876724,52707518,348851087,1500000⟩ (.cone 14879 1837887015 5563149)
                ⟨3914075000,311809,2879755⟩ 3056068365 2793923675 tariff1)
            (.leaf ⟨4066883959,4383474198,15546,17500,65296,80000,41783552741,348953561536,
                1128035306,1327311598,49738288,343173873,1500000⟩ (.cone 15048 1800868528 5210023)
                ⟨3998889000,212455,2049309⟩ 2433500235 2241212149 tariff1))
          (.leaf ⟨3880940271,4383474198,15067,17500,64817,80000,38325480379,348953561536,
              1128035306,1334876724,62240342,339328010,1500000⟩ (.cone 15319 2052942836 5025417)
              ⟨4002954000,204978,1764013⟩ 2452599655 2106594438 tariff1))
        (.risk 450000000
          (.source 68000
            (.leaf ⟨4383474198,4886008125,13057,16338,62807,68000,26772904876,119044635043,
                1286019433,1367488004,42440235,338002380,1500000⟩ (.cone 15777 1662319822 5070058)
                ⟨3977954000,238852,2244332⟩ 2688105110 2292907435 tariff24)
            (.distance 6270019532
              (.leaf ⟨4383474198,4819638002,13323,15859,68000,80000,36830980346,280168293943,
                  1128035306,1286022590,38913957,317866551,1500000⟩ (.cone 15777 1662319822 3769439)
                  ⟨3914075000,311809,2879755⟩ 3056068365 2793923675 tariff9)
              (.leaf ⟨4383474198,4886008125,13536,16338,68000,80000,37883656736,298903958266,
                  1128035306,1286022590,38913957,317866551,1500000⟩ (.cone 15777 1662319822 3769439)
                  ⟨3998889000,212455,2049309⟩ 2433500235 2241212149 tariff54)))
          (.leaf ⟨4383474198,4789375179,13444,16338,63194,80000,28674666392,298903958266,
              1128035306,1361098109,46991343,324269119,1500000⟩ (.cone 16396 1813959453 4301704)
              ⟨4002954000,204978,1764013⟩ 2452599655 2106594438 tariff1)))
      (.offset 4383474198
        (.leaf ⟨3880940271,4383474198,15067,17500,80000,92000,94050425937,918113095929,
            1002531179,1128035976,48443114,292106600,1500000⟩ (.cone 14655 1980786843 2589711)
            ⟨3977954000,231594,2137834⟩ 2641833496 2249805266 tariff5)
        (.risk 450000000
          (.distance 6270019532
            (.leaf ⟨4383474198,4819638002,13323,15859,80000,92000,71606703709,704900261144,
                1002531179,1128035976,32750932,278816957,1500000⟩ (.cone 15777 1662319822 1922655)
                ⟨3914075000,311809,2879755⟩ 3056068365 2793923675 tariff1)
            (.leaf ⟨4383474198,4886008125,13536,16338,80000,92000,74063166762,761925626386,
                1002531179,1128035976,32750932,278816957,1500000⟩ (.cone 15777 1662319822 1922655)
                ⟨3998889000,212455,2049309⟩ 2433500235 2241212149 tariff8))
          (.leaf ⟨4383474198,4789375179,13444,16338,80000,92000,72993075743,761925626386,
              1002531179,1128035976,37010886,268744207,1500000⟩ (.cone 16396 1813959453 1629322)
              ⟨4002954000,204978,1764013⟩ 2452599655 2106594438 tariff5))))

private theorem partearlyH26 : Safe fineEarly ⟨400000000,500000000,3375000000,6750000000,
    6150390625,6389648438,60500,92000⟩ :=
    verified cellsearlyH26 (by decide +kernel)

private def cellsearlyH27 : Cover 7900 :=
    (.distance 6509277344
      (.source 68000
        (.risk 375000000
          (.leaf ⟨4299475265,4679520100,14840,17152,64590,68000,36792820635,129932310874,
              1286019433,1338489131,37046579,352951657,1500000⟩ (.cone 14924 1492797997 5575232)
              ⟨4058704000,172207,1931354⟩ 2184877996 2023834981 tariff1)
          (.leaf ⟨4247807616,4679520100,14840,17359,64590,68000,36792820635,132824612367,
              1286019433,1338489131,40790558,348260469,1500000⟩ (.cone 15130 1595548870 5316829)
              ⟨4083704000,153880,1615792⟩ 2057704379 1915307988 tariff1))
        (.source 74000
          (.risk 375000000
            (.offset 4489497682
              (.leaf ⟨4299475265,4489497682,15600,17152,68000,74000,49463928240,207607995560,
                  1202286749,1286022590,34858706,339116541,1500000⟩ (.cone 14924 1492797997 4620591)
                  ⟨4058704000,172207,1931354⟩ 2184877996 2023834981 tariff1)
              (.leaf ⟨4489497682,4679520100,14840,16392,68000,74000,44896066422,189463794775,
                  1202286749,1286022590,30692937,328871093,1500000⟩ (.cone 15402 1420917732 4123212)
                  ⟨4058704000,172207,1931354⟩ 2184877996 2023834981 tariff1))
            (.leaf ⟨4247807616,4679520100,14840,17359,68000,74000,44896066422,212795379545,
                1202286749,1286022590,38483163,334609240,1500000⟩ (.cone 15130 1595548870 4399553)
                ⟨4083704000,153880,1615792⟩ 2057704379 1915307988 tariff1))
          (.leaf ⟨4247807616,4679520100,14840,17359,74000,80000,63802000583,342516454791,
              1128035306,1202288018,34146130,315843718,1500000⟩ (.cone 14798 1558783914 3438555)
              ⟨4058704000,169135,1877312⟩ 2165002176 2004761648 tariff18)))
      (.source 68000
        (.leaf ⟨4322664919,4679520100,15319,17500,65069,68000,40105651565,134824056144,
            1286019433,1330887054,37667372,345571053,1500000⟩ (.cone 14981 1528604005 5358501)
            ⟨4168518000,107066,1203545⟩ 1750835226 1647272068 tariff1)
        (.source 74000
          (.leaf ⟨4322664919,4679520100,15319,17500,68000,74000,47731652905,216390686251,
              1202286749,1286022590,35778455,333921785,1500000⟩ (.cone 14981 1528604005 4558385)
              ⟨4168518000,107066,1203545⟩ 1750835226 1647272068 tariff8)
          (.leaf ⟨4322664919,4679520100,15319,17500,74000,80000,68252879680,348953561536,
              1128035306,1202288018,32472057,312179711,1500000⟩ (.cone 14981 1528604005 3284115)
              ⟨4168518000,107066,1203545⟩ 1750835226 1647272068 tariff8))))

private theorem partearlyH27 : Safe fineEarly ⟨350000000,400000000,3375000000,4679520100,
    6389648438,6628906250,60500,80000⟩ :=
    verified cellsearlyH27 (by decide +kernel)

private def cellsearlyH28 : Cover 7900 :=
    (.source 68000
      (.distance 6509277344
        (.risk 375000000
          (.offset 4863269154
            (.leaf ⟨4679520100,4863269154,14105,15632,63855,68000,32255796138,110208270963,
                1286019433,1350307687,29214531,334727363,1500000⟩ (.cone 15902 1354532201 4638789)
                ⟨4058704000,172207,1931354⟩ 2184877996 2023834981 tariff1)
            (.leaf ⟨4863269154,5047018209,13370,14897,63120,68000,28300424008,101581261301,
                1286019433,1362315788,26302260,327607941,1500000⟩ (.cone 16404 1295103154 4312490)
                ⟨4034778000,189443,2011775⟩ 2232284432 2025232177 tariff9))
          (.leaf ⟨4679520100,4999579175,13560,15632,63310,68000,29271738418,110208270963,
              1286019433,1359193258,31560557,330640563,1500000⟩ (.cone 16212 1431267898 4457501)
              ⟨4083704000,153880,1615792⟩ 2057704379 1915307988 tariff1))
        (.risk 375000000
          (.offset 4895376342
            (.leaf ⟨4679520100,4895376342,14455,16111,64205,68000,34338446564,116143262374,
                1286019433,1344656414,29019261,333326471,1500000⟩ (.cone 15902 1354532201 4546331)
                ⟨4168518000,108984,1237888⟩ 1763459550 1659397488 tariff1)
            (.leaf ⟨4895376342,5111232584,13592,15247,63342,68000,29438720269,105618172644,
                1286019433,1358668627,25650555,324997989,1500000⟩ (.cone 16494 1285168379 4169136)
                ⟨4168518000,108984,1237888⟩ 1763459550 1659397488 tariff1))
          (.leaf ⟨4679520100,5064639689,13778,16111,63528,68000,30429189595,116143262374,
              1286019433,1355626417,31433181,329772885,1500000⟩ (.cone 16212 1431267898 4401224)
              ⟨4193518000,97124,1032716⟩ 1679679200 1587919432 tariff1)))
      (.distance 6509277344
        (.source 74000
          (.risk 375000000
            (.offset 4863269154
              (.leaf ⟨4679520100,4863269154,14105,15632,68000,74000,40820719840,172675046575,
                  1202286749,1286022590,27064360,318791750,1500000⟩ (.cone 15902 1354532201 3658138)
                  ⟨4058704000,172207,1931354⟩ 2184877996 2023834981 tariff1)
              (.leaf ⟨4863269154,5047018209,13370,14897,68000,74000,37061116771,157653615794,
                  1202286749,1286022590,24000991,309261051,1500000⟩ (.cone 16404 1295103154 3242145)
                  ⟨4058704000,172207,1931354⟩ 2184877996 2023834981 tariff54))
            (.leaf ⟨4679520100,4999579175,13560,15632,68000,74000,38003840267,172675046575,
                1202286749,1286022590,29040106,312840894,1500000⟩ (.cone 16212 1431267898 3395575)
                ⟨4083704000,153880,1615792⟩ 2057704379 1915307988 tariff1))
          (.risk 375000000
            (.offset 4863269154
              (.leaf ⟨4679520100,4863269154,14105,15632,74000,80000,57462849034,271653327429,
                  1128035306,1202288018,24485886,298034812,1500000⟩ (.cone 15902 1354532201 2603021)
                  ⟨4058704000,172207,1931354⟩ 2184877996 2023834981 tariff1)
              (.leaf ⟨4863269154,5047018209,13370,14897,74000,80000,51678971224,245614913914,
                  1128035306,1202288018,21699303,289124670,1500000⟩ (.cone 16404 1295103154 2291441)
                  ⟨4058704000,172207,1931354⟩ 2184877996 2023834981 tariff33))
            (.leaf ⟨4679520100,4999579175,13560,15632,74000,80000,53123257581,271653327429,
                1128035306,1202288018,26381541,292471424,1500000⟩ (.cone 16212 1431267898 2406107)
                ⟨4083704000,153880,1615792⟩ 2057704379 1915307988 tariff18)))
        (.source 74000
          (.risk 375000000
            (.offset 4895376342
              (.leaf ⟨4679520100,4895376342,14455,16111,68000,74000,42720739288,183102694114,
                  1202286749,1286022590,27064360,318791750,1500000⟩ (.cone 15902 1354532201 3658138)
                  ⟨4168518000,108984,1237888⟩ 1763459550 1659397488 tariff8)
              (.leaf ⟨4895376342,5111232584,13592,15247,68000,74000,38164584219,164662208472,
                  1202286749,1286022590,23505913,307620819,1500000⟩ (.cone 16494 1285168379 3172540)
                  ⟨4168518000,108984,1237888⟩ 1763459550 1659397488 tariff18))
            (.leaf ⟨4679520100,5064639689,13778,16111,68000,74000,39110285864,183102694114,
                1202286749,1286022590,29040106,312840894,1500000⟩ (.cone 16212 1431267898 3395575)
                ⟨4193518000,97124,1032716⟩ 1679679200 1587919432 tariff1))
          (.risk 375000000
            (.offset 4895376342
              (.leaf ⟨4679520100,4895376342,14455,16111,74000,80000,60409601841,289893127521,
                  1128035306,1202288018,24485886,298034812,1500000⟩ (.cone 15902 1354532201 2603021)
                  ⟨4168518000,108984,1237888⟩ 1763459550 1659397488 tariff8)
              (.leaf ⟨4895376342,5111232584,13592,15247,74000,80000,53369932332,257728031247,
                  1128035306,1202288018,21249617,287591235,1500000⟩ (.cone 16494 1285168379 2239525)
                  ⟨4168518000,108984,1237888⟩ 1763459550 1659397488 tariff18))
            (.leaf ⟨4679520100,5064639689,13778,16111,74000,80000,54823571716,289893127521,
                1128035306,1202288018,26381541,292471424,1500000⟩ (.cone 16212 1431267898 2406107)
                ⟨4193518000,97124,1032716⟩ 1679679200 1587919432 tariff8)))))

private theorem partearlyH28 : Safe fineEarly ⟨350000000,400000000,4679520100,6750000000,
    6389648438,6628906250,60500,80000⟩ :=
    verified cellsearlyH28 (by decide +kernel)

private def cellsearlyH29 : Cover 7900 :=
    (.offset 4679520100
      (.distance 6509277344
        (.leaf ⟨4247807616,4679520100,14840,17359,80000,92000,90812242769,897724040849,
            1002531179,1128035976,31305371,296337542,1500000⟩ (.cone 14798 1558783914 2493646)
            ⟨4095667000,150360,1646815⟩ 2057090342 1930994692 tariff81)
        (.leaf ⟨4322664919,4679520100,15319,17500,80000,92000,97765455152,918113095929,
            1002531179,1128035976,29761671,292899821,1500000⟩ (.cone 14981 1528604005 2375728)
            ⟨4168518000,107066,1203545⟩ 1750835226 1647272068 tariff82))
      (.distance 6509277344
        (.source 86000
          (.risk 375000000
            (.offset 4863269154
              (.leaf ⟨4679520100,4863269154,14105,15632,80000,86000,80998412648,428891251100,
                  1061840066,1128035976,22391594,279628496,1500000⟩ (.cone 15902 1354532201 1859575)
                  ⟨4058704000,172207,1931354⟩ 2184877996 2023834981 tariff8)
              (.leaf ⟨4863269154,5047018209,13370,14897,80000,86000,72142393268,383942596741,
                  1061840066,1128035976,19835701,271268635,1500000⟩ (.cone 16404 1295103154 1625830)
                  ⟨4058704000,172207,1931354⟩ 2184877996 2023834981 tariff18))
            (.leaf ⟨4679520100,4999579175,13560,15632,80000,86000,74344614910,428891251100,
                1061840066,1128035976,24207013,274408697,1500000⟩ (.cone 16212 1431267898 1711659)
                ⟨4083704000,153880,1615792⟩ 2057704379 1915307988 tariff8))
          (.leaf ⟨4679520100,5047018209,13370,15632,86000,92000,100825342179,679257905130,
              1002531179,1061840542,21675399,260482594,1500000⟩ (.cone 15902 1396915594 1333449)
              ⟨4076526000,154202,1568944⟩ 2044788824 1892372650 tariff40))
        (.source 86000
          (.risk 375000000
            (.offset 4895376342
              (.leaf ⟨4679520100,4895376342,14455,16111,80000,86000,85546902464,460663928439,
                  1061840066,1128035976,22391594,279628496,1500000⟩ (.cone 15902 1354532201 1859575)
                  ⟨4168518000,108984,1237888⟩ 1763459550 1659397488 tariff8)
              (.leaf ⟨4895376342,5111232584,13592,15247,80000,86000,74721364699,404791130145,
                  1061840066,1128035976,19423714,269829903,1500000⟩ (.cone 16494 1285168379 1587047)
                  ⟨4168518000,108984,1237888⟩ 1763459550 1659397488 tariff8))
            (.leaf ⟨4679520100,5064639689,13778,16111,80000,86000,76945174052,460663928439,
                1061840066,1128035976,24207013,274408697,1500000⟩ (.cone 16212 1431267898 1711659)
                ⟨4193518000,97124,1032716⟩ 1679679200 1587919432 tariff8))
          (.risk 375000000
            (.offset 4895376342
              (.leaf ⟨4679520100,4895376342,14455,16111,86000,92000,121319833460,734397321377,
                  1002531179,1061840542,20661195,263219330,1500000⟩ (.cone 15902 1354532201 1333449)
                  ⟨4168518000,108984,1237888⟩ 1763459550 1659397488 tariff5)
              (.leaf ⟨4895376342,5111232584,13592,15247,86000,92000,104742141886,637704426147,
                  1002531179,1061840542,17919371,253995739,1500000⟩ (.cone 16494 1285168379 1128809)
                  ⟨4168518000,108984,1237888⟩ 1763459550 1659397488 tariff20))
            (.leaf ⟨4679520100,5064639689,13778,16111,86000,92000,108129882508,734397321377,
                1002531179,1061840542,22398036,258305839,1500000⟩ (.cone 16212 1431267898 1222168)
                ⟨4193518000,97124,1032716⟩ 1679679200 1587919432 tariff5)))))

private theorem partearlyH29 : Safe fineEarly ⟨350000000,400000000,3375000000,6750000000,
    6389648438,6628906250,80000,92000⟩ :=
    verified cellsearlyH29 (by decide +kernel)

private def cellsearlyH30 : Cover 7900 :=
    (.source 80000
      (.offset 4529501284
        (.risk 450000000
          (.leaf ⟨4144417983,4529501284,15440,17500,65190,80000,40991050631,348953561536,
              1128035306,1328979030,47417530,339915365,1500000⟩ (.cone 15220 1765317109 5035794)
              ⟨4172583000,102304,1016809⟩ 1755595549 1569517690 tariff8)
          (.leaf ⟨4040955773,4529501284,15440,17500,65190,80000,40991050631,348953561536,
              1128035306,1328979030,56085253,331180476,1500000⟩ (.cone 15642 1971898631 4564975)
              ⟨4222583000,82481,727288⟩ 1606393201 1461284920 tariff5))
        (.risk 450000000
          (.distance 6509277344
            (.source 68000
              (.leaf ⟨4529501284,4952140142,13750,16232,63500,68000,30277889605,117682620159,
                  1286019433,1356083598,38260227,328070990,1500000⟩ (.cone 16135 1604005308 4487351)
                  ⟨4108704000,135665,1324893⟩ 1932253844 1806901081 tariff1)
              (.leaf ⟨4529501284,4952140142,13750,16232,68000,80000,38966673884,294666321664,
                  1128035306,1286022590,35487591,311121457,1500000⟩ (.cone 16135 1604005308 3459048)
                  ⟨4108704000,135665,1324893⟩ 1932253844 1806901081 tariff18))
            (.leaf ⟨4529501284,5018046794,13964,16711,63714,80000,31454512179,314240747113,
                1128035306,1352596462,38117969,327227363,1500000⟩ (.cone 16135 1604005308 4431914)
                ⟨4218518000,85414,844564⟩ 1597560281 1516992096 tariff46))
          (.leaf ⟨4529501284,4924861005,13859,16711,63609,80000,30871341255,314240747113,
              1128035306,1354305418,42742090,316275664,1500000⟩ (.cone 16741 1752539905 3875776)
              ⟨4222583000,82481,727288⟩ 1606393201 1461284920 tariff8)))
      (.offset 4529501284
        (.leaf ⟨4040955773,4529501284,15440,17500,80000,92000,99595288669,918113095929,
            1002531179,1128035976,43750264,286147826,1500000⟩ (.cone 14992 1901188373 2368814)
            ⟨4197583000,93656,886043⟩ 1688835609 1523574043 tariff5)
        (.risk 450000000
          (.distance 6509277344
            (.leaf ⟨4529501284,4952140142,13750,16232,80000,92000,76606673831,748956203560,
                1002531179,1128035976,29842395,272900491,1500000⟩ (.cone 16135 1604005308 1747299)
                ⟨4108704000,135665,1324893⟩ 1932253844 1806901081 tariff8)
            (.leaf ⟨4529501284,5018046794,13964,16711,80000,92000,79227887014,809204755523,
                1002531179,1128035976,29842395,272900491,1500000⟩ (.cone 16135 1604005308 1747299)
                ⟨4218518000,85414,844564⟩ 1597560281 1516992096 tariff5))
          (.leaf ⟨4529501284,4924861005,13859,16711,80000,92000,77931939098,809204755523,
              1002531179,1128035976,33859582,263434173,1500000⟩ (.cone 16741 1752539905 1485154)
              ⟨4222583000,82481,727288⟩ 1606393201 1461284920 tariff5))))

private theorem partearlyH30 : Safe fineEarly ⟨400000000,500000000,3375000000,6750000000,
    6389648438,6628906250,60500,92000⟩ :=
    verified cellsearlyH30 (by decide +kernel)

private def cellsearlyH31 : Cover 7900 :=
    (.distance 6150390625
      (.risk 700000000
        (.risk 600000000
          (.distance 5911132812
            (.source 80000
              (.offset 3892624666
                (.leaf ⟨3375000000,3892624666,15117,17500,64867,80000,38671980433,348953561536,
                    1128035306,1334083405,95812766,335990800,1500000⟩ (.cone 15111 2595595044
                        5258438)
                    ⟨3663696000,796221,5433768⟩ 6136261278 5048158506 tariff1)
                (.leaf ⟨3892624666,4410249331,13046,16387,62796,80000,26720810846,300880749973,
                    1128035306,1367670418,73252016,327337905,1500000⟩ (.cone 15978 2285536189
                        4845734)
                    ⟨3663696000,796221,5433768⟩ 6136261278 5048158506 tariff4))
              (.leaf ⟨3375000000,4410249331,13046,17500,80000,92000,68521101319,918113095929,
                  1002531179,1128035976,78865134,284097463,1500000⟩ (.cone 15111 2595595044 2295258)
                  ⟨3663696000,796221,5433768⟩ 6136261278 5048158506 tariff1))
            (.source 80000
              (.offset 4044229498
                (.leaf ⟨3536132812,4044229498,15467,17500,65217,80000,41191404662,348953561536,
                    1128035306,1328553948,86859522,329728895,1500000⟩ (.cone 15356 2493098382
                        4871802)
                    ⟨3858325000,369750,2658642⟩ 3497952728 2941946054 tariff1)
                (.leaf ⟨4044229498,4552326183,13435,16738,63185,80000,28628876071,315377030382,
                    1128035306,1361246101,66729571,320369706,1500000⟩ (.cone 16273 2204755586
                        4427562)
                    ⟨3858325000,369750,2658642⟩ 3497952728 2941946054 tariff1))
              (.leaf ⟨3536132812,4552326183,13435,17500,80000,92000,72889138079,918113095929,
                  1002531179,1128035976,71765577,279963081,1500000⟩ (.cone 15356 2493098382 2150713)
                  ⟨3858325000,369750,2658642⟩ 3497952728 2941946054 tariff1)))
          (.distance 5911132812
            (.leaf ⟨3375000000,4201542336,13881,17500,63631,92000,30992587052,918113095929,
                1002531179,1353947029,110707590,316799440,1500000⟩ (.cone 16376 2898830249 4212214)
                ⟨3713696000,619767,3663522⟩ 5002340731 4147655606 tariff1)
            (.leaf ⟨3536132812,4351636312,14237,17500,63987,92000,33025287635,918113095929,
                1002531179,1348171326,101060060,311473906,1500000⟩ (.cone 16603 2792227618 3913370)
                ⟨3908325000,284909,1772320⟩ 2926701631 2494864423 tariff8)))
        (.leaf ⟨3375000000,4150946440,14083,17500,63833,92000,32129381396,918113095929,
            1002531179,1350664341,121727423,298380084,1500000⟩ (.cone 17551 3151657155 3165730)
            ⟨3891455000,297128,1597872⟩ 3100601645 2287571464 tariff5))
      (.risk 700000000
        (.risk 600000000
          (.distance 6389648438
            (.source 80000
              (.leaf ⟨3775390625,4692742233,13830,17500,63580,80000,30712273837,348953561536,
                  1128035306,1354778101,77464204,328321217,1500000⟩ (.cone 15762 2350989371 4866966)
                  ⟨4052954000,163671,1241288⟩ 2156556433 1886092739 tariff18)
              (.leaf ⟨3775390625,4692742233,13830,17500,80000,92000,77577362117,918113095929,
                  1002531179,1128035976,62379055,273371812,1500000⟩ (.cone 15762 2350989371 1930363)
                  ⟨4052954000,163671,1241288⟩ 2156556433 1886092739 tariff5))
            (.leaf ⟨4014648438,4831675216,14231,17500,63981,92000,32989897522,918113095929,
                1002531179,1348268301,67068391,318375810,1500000⟩ (.cone 16214 2220184301 4284635)
                ⟨4296509000,56978,457826⟩ 1434295459 1348334567 tariff5))
          (.leaf ⟨3775390625,4645303638,14020,17500,63770,92000,31770232743,918113095929,
              1002531179,1351686608,89147261,305884955,1500000⟩ (.cone 16979 2643547242 3632113)
              ⟨4255713000,67068,440956⟩ 1518028326 1304851190 tariff41))
        (.leaf ⟨3775390625,4458932059,14765,17500,64515,92000,36300668263,918113095929,
            1002531179,1339686540,98532855,287245662,1500000⟩ (.cone 18115 2888514592 2657297)
            ⟨4305713000,52130,301587⟩ 1401842374 1238494125 tariff5)))

private theorem partearlyH31 : Safe fineEarly ⟨500000000,780000000,3375000000,6750000000,
    5671875000,6628906250,60500,92000⟩ :=
    verified cellsearlyH31 (by decide +kernel)

private def cellsearlyH32 : Cover 7900 :=
    (.distance 6748535156
      (.risk 265000000
        (.offset 5039311442
          (.risk 240000000
            (.leaf ⟨4714936979,5039311442,14358,16447,64108,68000,33747529656,120458420331,
                1286019433,1346218345,49941650,0,1500000⟩ (.smooth 2 86 136970337 48928910 236611)
                ⟨4128333000,140263,2481348⟩ 2004061369 1862187673 tariff1)
            (.leaf ⟨4665292795,5039311442,14358,16646,64108,68000,33747529656,123074417008,
                1286019433,1346218345,58368920,0,1500000⟩ (.smooth 3 85 136970337 50307599 236611)
                ⟨4153333000,123317,2014278⟩ 1882788981 1757797717 tariff1))
          (.risk 240000000
            (.distance 6688720703
              (.offset 5211367152
                (.leaf ⟨5039311442,5211367152,13670,14911,63420,68000,29849916770,101740289985,
                    1286019433,1357391365,45768797,0,1500000⟩ (.smooth 2 97 139146888 37264189
                        250806)
                    ⟨4083893000,166107,2961209⟩ 2137405104 2049899958 tariff32)
                (.source 65366
                  (.leaf ⟨5211367152,5383422862,12981,14222,62731,65366,26415129077,78025493572,
                      1326207550,1368749214,44805701,0,1500000⟩ (.smooth 2 102 141374986
                          33593296 265885)
                      ⟨4083893000,166107,2961209⟩ 2137405104 2049899958 tariff9)
                  (.leaf ⟨5211367152,5383422862,12981,14222,65366,68000,30488191263,94150588136,
                      1286019433,1326212535,41173515,0,1500000⟩ (.smooth 2 102 133111144
                          29190860 212719)
                      ⟨4083893000,166107,2961209⟩ 2137405104 2049899958 tariff9)))
              (.offset 5226320765
                (.leaf ⟨5039311442,5226320765,13849,15150,63599,68000,30816393431,104486536863,
                    1286019433,1354468379,45501612,0,1500000⟩ (.smooth 2 97 138576012 36919642
                        247032)
                    ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff1)
                (.source 65426
                  (.leaf ⟨5226320765,5413330088,13101,14402,62851,65426,26982340841,79893184772,
                      1325266859,1366758785,44261960,0,1500000⟩ (.smooth 2 103 140983388
                          32456050 263194)
                      ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff4)
                  (.leaf ⟨5226320765,5413330088,13101,14402,65426,68000,31061340463,96087233418,
                      1286019433,1325271791,40765359,0,1500000⟩ (.smooth 2 103 132930876
                          28272308 211643)
                      ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff1))))
            (.distance 6688720703
              (.leaf ⟨5039311442,5346478027,13129,14911,62879,68000,27116505993,101740289985,
                  1286019433,1366295101,54690365,0,1500000⟩ (.smooth 3 97 140892232 38325498 262571)
                  ⟨4108893000,146141,2405322⟩ 2000592910 1923466144 tariff9)
              (.leaf ⟨5039311442,5376708960,13248,15150,62998,68000,27694507694,104486536863,
                  1286019433,1364327600,54486055,0,1500000⟩ (.smooth 3 97 140505727 38089447 259936)
                  ⟨4163800000,115942,1921166⟩ 1800773970 1738936574 tariff1))))
        (.offset 4973282550
          (.leaf ⟨4615632551,4973282550,14622,16845,64372,68000,35381314296,125735915237,
              1286019433,1341974968,71950164,0,1500000⟩ (.smooth 4 83 136147692 52509415 231382)
              ⟨4178333000,107754,1621309⟩ 1771647721 1661810824 tariff1)
          (.leaf ⟨4973282550,5330932549,13191,15414,62941,68000,27416064695,107589761356,
              1286019433,1365269379,68824038,0,1500000⟩ (.smooth 4 95 140690676 40388915 261195)
              ⟨4178333000,107754,1621309⟩ 1771647721 1661810824 tariff1)))
      (.risk 265000000
        (.offset 5103613357
          (.risk 240000000
            (.leaf ⟨4782816472,5103613357,14579,16654,64329,68000,35109660076,123180530547,
                1286019433,1342664477,48020260,0,1500000⟩ (.smooth 2 89 136281215 44515416 232226)
                ⟨4213147000,92946,1725799⟩ 1680361336 1579001619 tariff1)
            (.leaf ⟨4734082173,5103613357,14579,16849,64329,68000,35109660076,125789882825,
                1286019433,1342664477,56879792,0,1500000⟩ (.smooth 3 87 136281215 47073820 232226)
                ⟨4238147000,81473,1396120⟩ 1596384738 1507391539 tariff1))
          (.risk 240000000
            (.distance 6808349609
              (.offset 5273425336
                (.leaf ⟨5103613357,5273425336,13900,15132,63650,68000,31097699676,104277630532,
                    1286019433,1353637648,44620807,0,1500000⟩ (.smooth 2 99 138413955 34809421
                        245968)
                    ⟨4193707000,104455,1887639⟩ 1727769863 1671564379 tariff1)
                (.leaf ⟨5273425336,5443237315,13221,14453,62971,68000,27562248155,96641825031,
                    1286019433,1364773560,43732670,0,1500000⟩ (.smooth 2 104 140593292 31354036
                        260531)
                    ⟨4193707000,104455,1887639⟩ 1727769863 1671564379 tariff1))
              (.leaf ⟨5103613357,5473144541,13340,15371,63090,68000,28150158262,107079274843,
                  1286019433,1362810000,45442656,0,1500000⟩ (.smooth 2 99 140207924 35847488 257917)
                  ⟨4248615000,82402,1499301⟩ 1579053158 1534242309 tariff1))
            (.leaf ⟨5103613357,5437154101,13245,15371,62995,68000,27679779587,107079274843,
                1286019433,1364377138,53663712,0,1500000⟩ (.smooth 3 99 140515453 36026679 260002)
                ⟨4238147000,81473,1396120⟩ 1596384738 1507391539 tariff1)))
        (.leaf ⟨4685332681,5392166051,13425,17044,63175,68000,28578087366,128443442668,
            1286019433,1361410569,73434820,0,1500000⟩ (.smooth 4 85 139933556 52633758 256067)
            ⟨4288147000,67035,1022150⟩ 1488467596 1418686555 tariff1)))

private theorem partearlyH32 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6628906250,6868164062,60500,68000⟩ :=
    verified cellsearlyH32 (by decide +kernel)

private def cellsearlyH33 : Cover 7900 :=
    (.offset 5039311442
      (.risk 240000000
        (.leaf ⟨4714936979,5039311442,14358,16447,68000,74000,42186866208,190730403777,
            1202286749,1286022590,43978792,0,1500000⟩ (.smooth 2 86 125506739 40492562 170284)
            ⟨4128333000,140263,2481348⟩ 2004061369 1862187673 tariff33)
        (.leaf ⟨4665292795,5039311442,14358,16646,68000,74000,42186866208,195373001260,
            1202286749,1286022590,51670466,0,1500000⟩ (.smooth 3 85 125506739 41680153 170284)
            ⟨4153333000,123317,2014278⟩ 1882788981 1757797717 tariff1))
      (.risk 240000000
        (.distance 6688720703
          (.source 71000
            (.offset 5211367152
              (.leaf ⟨5039311442,5211367152,13670,14911,68000,71000,38558797418,126693815750,
                  1242867231,1286022590,39539049,0,1500000⟩ (.smooth 2 97 125506739 29393204 170284)
                  ⟨4083893000,166107,2961209⟩ 2137405104 2049899958 tariff1)
              (.leaf ⟨5211367152,5383422862,12981,14222,68000,71000,35192335790,116725127066,
                  1242867231,1286022590,37931150,0,1500000⟩ (.smooth 2 102 125506739 25373457
                      170284)
                  ⟨4071930000,169595,2885839⟩ 2124329809 2025357818 tariff32))
            (.offset 5211367152
              (.leaf ⟨5039311442,5211367152,13670,14911,71000,74000,45613815190,157929014286,
                  1202286749,1242869182,36065907,0,1500000⟩ (.smooth 2 97 117564206 25173841 132245)
                  ⟨4083893000,166107,2961209⟩ 2137405104 2049899958 tariff1)
              (.leaf ⟨5211367152,5383422862,12981,14222,71000,74000,41448561367,144850828154,
                  1202286749,1242869182,34651142,0,1500000⟩ (.smooth 2 102 117564206 21636927
                      132245)
                  ⟨4083893000,166107,2961209⟩ 2137405104 2049899958 tariff54)))
          (.source 71000
            (.offset 5226320765
              (.leaf ⟨5039311442,5226320765,13849,15150,68000,71000,39476443141,130313276527,
                  1242867231,1286022590,39539049,0,1500000⟩ (.smooth 2 97 125506739 29393204 170284)
                  ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff1)
              (.leaf ⟨5226320765,5413330088,13101,14402,68000,71000,35760154746,119263923972,
                  1242867231,1286022590,37635915,0,1500000⟩ (.smooth 2 103 125506739 24635371
                      170284)
                  ⟨4135211000,135225,2420433⟩ 1924937766 1851693963 tariff1))
            (.offset 5226320765
              (.leaf ⟨5039311442,5226320765,13849,15150,71000,74000,46752866408,162693858914,
                  1202286749,1242869182,36065907,0,1500000⟩ (.smooth 2 97 117564206 25173841 132245)
                  ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff1)
              (.leaf ⟨5226320765,5413330088,13101,14402,71000,74000,42149590691,148175114018,
                  1202286749,1242869182,34392082,0,1500000⟩ (.smooth 2 103 117564206 20989279
                      132245)
                  ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff33))))
        (.leaf ⟨5039311442,5376708960,13008,15150,68000,74000,35319428022,162693858914,
            1202286749,1286022590,46755686,0,1500000⟩ (.smooth 3 97 125506739 29393204 170284)
            ⟨4121155000,136507,2290704⟩ 1964573175 1813153964 tariff33)))

private theorem partearlyH33 : Safe fineEarly ⟨220000000,265000000,3375000000,6750000000,
    6628906250,6748535156,68000,74000⟩ :=
    verified cellsearlyH33 (by decide +kernel)

private def cellsearlyH34 : Cover 7900 :=
    (.offset 5039311442
      (.risk 240000000
        (.leaf ⟨4714936979,5039311442,14358,16447,74000,80000,59580054974,303316817439,
            1128035306,1202288018,36484915,0,1500000⟩ (.smooth 2 86 110307739 30286107 102769)
            ⟨4128333000,140263,2481348⟩ 2004061369 1862187673 tariff18)
        (.leaf ⟨4665292795,5039311442,14358,16646,74000,80000,59580054974,311519850999,
            1128035306,1202288018,43204589,0,1500000⟩ (.smooth 3 85 110307739 31228554 102769)
            ⟨4153333000,123317,2014278⟩ 1882788981 1757797717 tariff8))
      (.risk 240000000
        (.distance 6688720703
          (.source 77000
            (.offset 5211367152
              (.leaf ⟨5039311442,5211367152,13670,14911,74000,77000,53975384675,197053053371,
                  1164071605,1202288018,32997654,0,1500000⟩ (.smooth 2 97 110307739 21567954 102769)
                  ⟨4083893000,166107,2961209⟩ 2137405104 2049899958 tariff1)
              (.leaf ⟨5211367152,5383422862,12981,14222,74000,77000,48828292021,179914934766,
                  1164071605,1202288018,31753275,0,1500000⟩ (.smooth 2 102 110307739 18457008
                      102769)
                  ⟨4083893000,166107,2961209⟩ 2137405104 2049899958 tariff1))
            (.offset 5211367152
              (.leaf ⟨5039311442,5211367152,13670,14911,77000,80000,63889038109,246089686741,
                  1128035306,1164072492,30280249,0,1500000⟩ (.smooth 2 97 103664791 18485199 79915)
                  ⟨4083893000,166107,2961209⟩ 2137405104 2049899958 tariff1)
              (.risk 225000000
                (.leaf ⟨5211367152,5383422862,12981,14222,77000,80000,57536182268,223655794601,
                    1128035306,1164072492,26594485,0,1500000⟩ (.smooth 1 102 103664791 15749837
                        79915)
                    ⟨4083893000,168759,3038892⟩ 2154878940 2067067124 tariff1)
                (.leaf ⟨5211367152,5374186653,13018,14222,77000,80000,57862591933,223655794601,
                    1128035306,1164072492,29186104,0,1500000⟩ (.smooth 2 102 103664791 15749837
                        79915)
                    ⟨4083893000,164062,2902375⟩ 2123919157 2036674451 tariff1))))
          (.source 77000
            (.offset 5226320765
              (.leaf ⟨5039311442,5226320765,13849,15150,74000,77000,55387476413,203318632755,
                  1164071605,1202288018,32997654,0,1500000⟩ (.smooth 2 97 110307739 21567954 102769)
                  ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff1)
              (.leaf ⟨5226320765,5413330088,13101,14402,74000,77000,49692691473,184262767225,
                  1164071605,1202288018,31526043,0,1500000⟩ (.smooth 2 103 110307739 17888928
                      102769)
                  ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff18))
            (.offset 5226320765
              (.leaf ⟨5039311442,5226320765,13849,15150,77000,80000,65637547664,254319685657,
                  1128035306,1164072492,30280249,0,1500000⟩ (.smooth 2 97 103664791 18485199 79915)
                  ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff18)
              (.leaf ⟨5226320765,5413330088,13101,14402,77000,80000,58600762616,229336099456,
                  1128035306,1164072492,28986858,0,1500000⟩ (.smooth 2 103 103664791 15251721 79915)
                  ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff18))))
        (.distance 6688720703
          (.leaf ⟨5039311442,5346478027,13129,14911,74000,80000,49896292117,246089686741,
              1128035306,1202288018,39340349,0,1500000⟩ (.smooth 3 97 110307739 21567954 102769)
              ⟨4108893000,146141,2405322⟩ 2000592910 1923466144 tariff18)
          (.leaf ⟨5039311442,5376708960,13248,15150,74000,80000,50769724139,254319685657,
              1128035306,1202288018,39340349,0,1500000⟩ (.smooth 3 97 110307739 21567954 102769)
              ⟨4163800000,115942,1921166⟩ 1800773970 1738936574 tariff18))))

private theorem partearlyH34 : Safe fineEarly ⟨220000000,265000000,3375000000,6750000000,
    6628906250,6748535156,74000,80000⟩ :=
    verified cellsearlyH34 (by decide +kernel)

private def cellsearlyH35 : Cover 7900 :=
    (.source 74000
      (.offset 4973282550
        (.leaf ⟨4615632551,4973282550,14622,16845,68000,74000,43653185135,200110362326,
            1202286749,1286022590,64583974,0,1500000⟩ (.smooth 4 83 125506739 44156074 170284)
            ⟨4178333000,107754,1621309⟩ 1771647721 1661810824 tariff1)
        (.leaf ⟨4973282550,5330932549,13191,15414,68000,74000,36191067320,168098327735,
            1202286749,1286022590,59388030,0,1500000⟩ (.smooth 4 95 125506739 31166214 170284)
            ⟨4178333000,107754,1621309⟩ 1771647721 1661810824 tariff1))
      (.leaf ⟨4615632551,5330932549,13191,16845,74000,80000,50349709936,319915307194,
          1128035306,1202288018,54471892,0,1500000⟩ (.smooth 4 83 110307739 33198725 102769)
          ⟨4190295000,100723,1543855⟩ 1740826390 1644983899 tariff81))

private theorem partearlyH35 : Safe fineEarly ⟨265000000,290000000,3375000000,6750000000,
    6628906250,6748535156,68000,80000⟩ :=
    verified cellsearlyH35 (by decide +kernel)

private def cellsearlyH36 : Cover 7900 :=
    (.risk 265000000
      (.source 74000
        (.offset 5103613357
          (.risk 240000000
            (.leaf ⟨4782816472,5103613357,14579,16654,68000,74000,43411475178,195561610002,
                1202286749,1286022590,42630150,0,1500000⟩ (.smooth 2 89 125506739 37120958 170284)
                ⟨4213147000,92946,1725799⟩ 1680361336 1579001619 tariff8)
            (.leaf ⟨4734082173,5103613357,14579,16849,68000,74000,43411475178,200206567248,
                1202286749,1286022590,50733361,0,1500000⟩ (.smooth 3 87 125506739 39337391 170284)
                ⟨4238147000,81473,1396120⟩ 1596384738 1507391539 tariff8))
          (.risk 240000000
            (.distance 6808349609
              (.source 71000
                (.leaf ⟨5103613357,5443237315,13221,15132,68000,71000,36335673372,130037719239,
                    1242867231,1286022590,38868589,0,1500000⟩ (.smooth 2 99 125506739 27717055
                        170284)
                    ⟨4181744000,106856,1843055⟩ 1720764328 1657080528 tariff33)
                (.leaf ⟨5103613357,5443237315,13221,15132,71000,74000,42860766064,162330802579,
                    1202286749,1242869182,35475210,0,1500000⟩ (.smooth 2 99 117564206 23697099
                        132245)
                    ⟨4156744000,119056,2195763⟩ 1803462080 1731440222 tariff18))
              (.source 71000
                (.leaf ⟨5103613357,5473144541,13340,15371,68000,71000,36914081828,133736274196,
                    1242867231,1286022590,38868589,0,1500000⟩ (.smooth 2 99 125506739 27717055
                        170284)
                    ⟨4248615000,82402,1499301⟩ 1579053158 1534242309 tariff1)
                (.leaf ⟨5103613357,5473144541,13340,15371,71000,74000,43576153577,167207822377,
                    1202286749,1242869182,35475210,0,1500000⟩ (.smooth 2 99 117564206 23697099
                        132245)
                    ⟨4220026000,89461,1680898⟩ 1624023338 1571796383 tariff8)))
            (.leaf ⟨5103613357,5437154101,13245,15371,68000,74000,36451708387,167207822377,
                1202286749,1286022590,46085227,0,1500000⟩ (.smooth 3 99 125506739 27717055 170284)
                ⟨4230969000,85488,1454113⟩ 1614662577 1517820219 tariff18)))
        (.offset 5103613357
          (.risk 240000000
            (.leaf ⟨4782816472,5103613357,14579,16654,74000,80000,61484668666,311853620118,
                1128035306,1202288018,35418468,0,1500000⟩ (.smooth 2 89 110307739 27619990 102769)
                ⟨4213147000,92946,1725799⟩ 1680361336 1579001619 tariff8)
            (.leaf ⟨4734082173,5103613357,14579,16849,74000,80000,61484668666,320086058065,
                1128035306,1202288018,42461581,0,1500000⟩ (.smooth 3 87 110307739 29371035 102769)
                ⟨4238147000,81473,1396120⟩ 1596384738 1507391539 tariff8))
          (.risk 240000000
            (.distance 6808349609
              (.source 77000
                (.leaf ⟨5103613357,5443237315,13221,15132,74000,77000,50570391164,202840834843,
                    1164071605,1202288018,32477418,0,1500000⟩ (.smooth 2 99 110307739 20267366
                        102769)
                    ⟨4181744000,109824,1926637⟩ 1740479856 1676347231 tariff40)
                (.offset 5273425336
                  (.leaf ⟨5103613357,5273425336,13900,15132,77000,80000,66143392619,253691568470,
                      1128035306,1164072492,29822224,0,1500000⟩ (.smooth 2 99 103664791
                          17340135 79915)
                      ⟨4193707000,104455,1887639⟩ 1727769863 1671564379 tariff8)
                  (.leaf ⟨5273425336,5443237315,13221,14453,77000,80000,59682696706,230968371274,
                      1128035306,1164072492,28793697,0,1500000⟩ (.smooth 2 104 103664791
                          14768819 79915)
                      ⟨4193707000,104455,1887639⟩ 1727769863 1671564379 tariff40)))
              (.source 77000
                (.leaf ⟨5103613357,5473144541,13340,15371,74000,77000,51454081071,209264543232,
                    1164071605,1202288018,32477418,0,1500000⟩ (.smooth 2 99 110307739 20267366
                        102769)
                    ⟨4220026000,89461,1680898⟩ 1624023338 1571796383 tariff8)
                (.leaf ⟨5103613357,5473144541,13340,15371,77000,80000,60772991694,262143261552,
                    1128035306,1164072492,29822224,0,1500000⟩ (.smooth 2 99 103664791 17340135
                        79915)
                    ⟨4248615000,82402,1499301⟩ 1579053158 1534242309 tariff46)))
            (.leaf ⟨5103613357,5437154101,13245,15371,74000,80000,50747542287,262143261552,
                1128035306,1202288018,38820113,0,1500000⟩ (.smooth 3 99 110307739 20267366 102769)
                ⟨4238147000,81473,1396120⟩ 1596384738 1507391539 tariff8))))
      (.source 74000
        (.leaf ⟨4685332681,5392166051,13425,17044,68000,74000,37331962111,204943944215,
            1202286749,1286022590,63593606,0,1500000⟩ (.smooth 4 85 125506739 41680153 170284)
            ⟨4255969000,74466,1166063⟩ 1535547417 1450757965 tariff8)
        (.leaf ⟨4685332681,5392166051,13425,17044,74000,80000,52093493946,328506849720,
            1128035306,1202288018,53683824,0,1500000⟩ (.smooth 4 85 110307739 31228554 102769)
            ⟨4288147000,67035,1022150⟩ 1488467596 1418686555 tariff20)))

private theorem partearlyH36 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6748535156,6868164062,68000,80000⟩ :=
    verified cellsearlyH36 (by decide +kernel)

private def cellsearlyH37 : Cover 7900 :=
    (.source 68000
      (.distance 6748535156
        (.risk 315000000
          (.leaf ⟨4565956231,5285156138,13375,17043,63125,68000,28325549492,128429721054,
              1286019433,1362233450,79958969,0,1500000⟩ (.smooth 5 82 140094859 57287642 257154)
              ⟨4203333000,94633,1317621⟩ 1677632038 1581098461 tariff1)
          (.leaf ⟨4496382347,5239379727,13558,17322,63308,68000,29261334924,132303884246,
              1286019433,1359226060,107179371,0,1500000⟩ (.smooth 7 79 139505745 61652362 253197)
              ⟨4228333000,82807,1066109⟩ 1592983254 1508312427 tariff1))
        (.risk 315000000
          (.leaf ⟨4636567982,5347178001,13605,17239,63355,68000,29506840308,131141706852,
              1286019433,1358455599,78205575,0,1500000⟩ (.smooth 5 84 139354997 53633305 252191)
              ⟨4313147000,58722,828456⟩ 1427850156 1366684097 tariff1)
          (.leaf ⟨4568271828,5302189951,13785,17500,63535,68000,30467137819,134824056144,
              1286019433,1355512165,104640911,0,1500000⟩ (.smooth 7 82 138779750 56180385 248375)
              ⟨4338147000,51254,668545⟩ 1373456386 1319949497 tariff1)))
      (.distance 6748535156
        (.risk 315000000
          (.leaf ⟨4565956231,5285156138,13375,17043,68000,80000,37085670486,328463179787,
              1128035306,1286022590,69482625,0,1500000⟩ (.smooth 5 82 125506739 45446198 170284)
              ⟨4203333000,94633,1317621⟩ 1677632038 1581098461 tariff8)
          (.source 74000
            (.leaf ⟨4496382347,5239379727,13558,17322,68000,74000,37993812727,211860269968,
                1202286749,1286022590,95600572,0,1500000⟩ (.smooth 7 79 125506739 49536466 170284)
                ⟨4228333000,82807,1066109⟩ 1592983254 1508312427 tariff8)
            (.leaf ⟨4496382347,5239379727,13558,17322,74000,80000,53107873427,340844450058,
                1128035306,1202288018,83500326,0,1500000⟩ (.smooth 7 79 110307739 37503450 102769)
                ⟨4228333000,82807,1066109⟩ 1592983254 1508312427 tariff8)))
        (.risk 315000000
          (.leaf ⟨4636567982,5347178001,13605,17239,68000,80000,38230049759,337119486313,
              1128035306,1286022590,68464557,0,1500000⟩ (.smooth 5 84 125506739 42901029 170284)
              ⟨4313147000,58722,828456⟩ 1427850156 1366684097 tariff5)
          (.leaf ⟨4568271828,5302189951,13785,17500,68000,80000,39146258381,348953561536,
              1128035306,1286022590,93964465,0,1500000⟩ (.smooth 7 82 125506739 45446198 170284)
              ⟨4338147000,51254,668545⟩ 1373456386 1319949497 tariff5))))

private theorem partearlyH37 : Safe fineEarly ⟨290000000,350000000,3375000000,6750000000,
    6628906250,6868164062,60500,80000⟩ :=
    verified cellsearlyH37 (by decide +kernel)

private def cellsearlyH38 : Cover 7900 :=
    (.risk 265000000
      (.source 86000
        (.offset 5039311442
          (.risk 240000000
            (.leaf ⟨4714936979,5039311442,14358,16447,80000,86000,84264038813,484190111995,
                1061840066,1128035976,30603110,0,1500000⟩ (.smooth 2 86 97571678 22687895 62182)
                ⟨4128333000,140263,2481348⟩ 2004061369 1862187673 tariff40)
            (.leaf ⟨4665292795,5039311442,14358,16646,80000,86000,84264038813,498624259345,
                1061840066,1128035976,36512271,0,1500000⟩ (.smooth 3 85 97571678 23434870 62182)
                ⟨4153333000,123317,2014278⟩ 1882788981 1757797717 tariff8))
          (.risk 240000000
            (.distance 6688720703
              (.source 83000
                (.offset 5211367152
                  (.leaf ⟨5039311442,5211367152,13670,14911,80000,83000,75646844551,307587666862,
                      1094009099,1128035976,27867428,0,1500000⟩ (.smooth 2 97 97571678 15848691
                          62182)
                      ⟨4083893000,166107,2961209⟩ 2137405104 2049899958 tariff1)
                  (.leaf ⟨5211367152,5383422862,12981,14222,80000,83000,67814481035,278252081563,
                      1094009099,1128035976,26905678,0,1500000⟩ (.smooth 2 102 97571678
                          13444315 62182)
                      ⟨4083893000,166107,2961209⟩ 2137405104 2049899958 tariff33))
                (.leaf ⟨5039311442,5383422862,12981,14911,83000,86000,79949984446,384757681493,
                    1061840066,1094009642,25719529,0,1500000⟩ (.smooth 2 97 91972367 13592984 48414)
                    ⟨4089874000,160989,2900277⟩ 2119644284 2037837966 tariff33))
              (.source 83000
                (.offset 5226320765
                  (.leaf ⟨5039311442,5226320765,13849,15150,80000,83000,77809508076,318386742748,
                      1094009099,1128035976,27867428,0,1500000⟩ (.smooth 2 97 97571678 15848691
                          62182)
                      ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff8)
                  (.leaf ⟨5226320765,5413330088,13101,14402,80000,83000,69124140349,285665490960,
                      1094009099,1128035976,26731025,0,1500000⟩ (.smooth 2 103 97571678
                          13007684 62182)
                      ⟨4144781000,127837,2318760⟩ 1896869911 1831215770 tariff18))
                (.offset 5226320765
                  (.leaf ⟨5039311442,5226320765,13849,15150,83000,86000,92268396092,398913811437,
                      1061840066,1094009642,25719529,0,1500000⟩ (.smooth 2 97 91972367 13592984
                          48414)
                      ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff8)
                  (.leaf ⟨5226320765,5413330088,13101,14402,83000,86000,81559450195,356100672126,
                      1061840066,1094009642,24721346,0,1500000⟩ (.smooth 2 103 91972367
                          11097527 48414)
                      ⟨4135211000,135225,2420433⟩ 1924937766 1851693963 tariff40))))
            (.distance 6688720703
              (.leaf ⟨5039311442,5346478027,13129,14911,80000,86000,69432959412,384757681493,
                  1061840066,1128035976,33477800,0,1500000⟩ (.smooth 3 97 97571678 15848691 62182)
                  ⟨4108893000,146141,2405322⟩ 2000592910 1923466144 tariff18)
              (.leaf ⟨5039311442,5376708960,13248,15150,80000,86000,70759235318,398913811437,
                  1061840066,1128035976,33477800,0,1500000⟩ (.smooth 3 97 97571678 15848691 62182)
                  ⟨4163800000,115942,1921166⟩ 1800773970 1738936574 tariff8))))
        (.offset 5039311442
          (.leaf ⟨4665292795,5039311442,14358,16646,86000,92000,119344268577,800778517483,
              1002531179,1061840542,31174856,0,1500000⟩ (.smooth 3 85 86817459 17613232 37718)
              ⟨4121155000,143647,2487465⟩ 2012130854 1858777921 tariff46)
          (.risk 240000000
            (.distance 6688720703
              (.source 89000
                (.leaf ⟨5039311442,5383422862,12981,14911,86000,89000,94282274710,481645273342,
                    1031389458,1061840542,23802499,0,1500000⟩ (.smooth 2 97 86817459 11662350 37718)
                    ⟨4080304000,170192,3025732⟩ 2154021718 2062810823 tariff18)
                (.leaf ⟨5039311442,5383422862,12981,14911,89000,92000,111213485967,603349193110,
                    1002531179,1031389893,22087058,0,1500000⟩ (.smooth 2 97 82063295 10009325 29403)
                    ⟨4083893000,166107,2961209⟩ 2137405104 2049899958 tariff18))
              (.source 89000
                (.leaf ⟨5039311442,5413330088,13101,15150,86000,89000,96258215717,500184679437,
                    1031389458,1061840542,23802499,0,1500000⟩ (.smooth 2 97 86817459 11662350 37718)
                    ⟨4144781000,124667,2226900⟩ 1875654441 1810411541 tariff40)
                (.offset 5226320765
                  (.leaf ⟨5039311442,5226320765,13849,15150,89000,92000,129870000600,627607554754,
                      1002531179,1031389893,22087058,0,1500000⟩ (.smooth 2 97 82063295 10009325
                          29403)
                      ⟨4138800000,131951,2368354⟩ 1911438233 1841185921 tariff8)
                  (.leaf ⟨5226320765,5413330088,13101,14402,89000,92000,113637071709,554514627126,
                      1002531179,1031389893,21317526,0,1500000⟩ (.smooth 2 103 82063295 8085493
                          29403)
                      ⟨4174268000,111725,1907250⟩ 1791913256 1736738807 tariff40))))
            (.distance 6688720703
              (.leaf ⟨5039311442,5346478027,13129,14911,86000,92000,96724660998,603349193110,
                  1002531179,1061840542,28794503,0,1500000⟩ (.smooth 3 97 86817459 11662350 37718)
                  ⟨4108893000,146141,2405322⟩ 2000592910 1923466144 tariff8)
              (.leaf ⟨5039311442,5376708960,13248,15150,86000,92000,98730104292,627607554754,
                  1002531179,1061840542,28794503,0,1500000⟩ (.smooth 3 97 86817459 11662350 37718)
                  ⟨4163800000,115942,1921166⟩ 1800773970 1738936574 tariff8)))))
      (.source 86000
        (.leaf ⟨4615632551,5330932549,13191,16845,80000,86000,70121162991,513441143050,
            1061840066,1128035976,46407899,0,1500000⟩ (.smooth 4 83 97571678 25000667 62182)
            ⟨4190295000,100723,1543855⟩ 1740826390 1644983899 tariff8)
        (.leaf ⟨4615632551,5330932549,13191,16845,86000,92000,97764837246,826830684408,
            1002531179,1061840542,39919758,0,1500000⟩ (.smooth 4 83 86817459 18856341 37718)
            ⟨4178333000,107754,1621309⟩ 1771647721 1661810824 tariff20)))

private theorem partearlyH38 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6628906250,6748535156,80000,92000⟩ :=
    verified cellsearlyH38 (by decide +kernel)

private def cellsearlyH39 : Cover 7900 :=
    (.offset 5103613357
      (.risk 240000000
        (.leaf ⟨4782816472,5103613357,14579,16654,80000,86000,87212213516,499212471714,
            1061840066,1128035976,29760870,0,1500000⟩ (.smooth 2 89 97571678 20582296 62182)
            ⟨4213147000,92946,1725799⟩ 1680361336 1579001619 tariff20)
        (.leaf ⟨4734082173,5103613357,14579,16849,80000,86000,87212213516,513742953189,
            1061840066,1128035976,35923893,0,1500000⟩ (.smooth 3 87 97571678 21963925 62182)
            ⟨4238147000,81473,1396120⟩ 1596384738 1507391539 tariff5))
      (.risk 240000000
        (.distance 6808349609
          (.source 83000
            (.offset 5273425336
              (.leaf ⟨5103613357,5273425336,13900,15132,80000,83000,78435706358,317561872976,
                  1094009099,1128035976,27464298,0,1500000⟩ (.smooth 2 99 97571678 14840866 62182)
                  ⟨4193707000,104455,1887639⟩ 1727769863 1671564379 tariff8)
              (.leaf ⟨5273425336,5443237315,13221,14453,80000,83000,70456346934,287797622103,
                  1094009099,1128035976,26561860,0,1500000⟩ (.smooth 2 104 97571678 12584772 62182)
                  ⟨4193707000,104455,1887639⟩ 1727769863 1671564379 tariff99))
            (.offset 5273425336
              (.leaf ⟨5103613357,5273425336,13900,15132,83000,86000,93042768276,397831627274,
                  1061840066,1094009642,25364816,0,1500000⟩ (.smooth 2 99 91972367 12706203 48414)
                  ⟨4193707000,104455,1887639⟩ 1727769863 1671564379 tariff8)
              (.leaf ⟨5273425336,5443237315,13221,14453,83000,86000,83198098866,358882985728,
                  1061840066,1094009642,24573240,0,1500000⟩ (.smooth 2 104 91972367 10727262 48414)
                  ⟨4193707000,104455,1887639⟩ 1727769863 1671564379 tariff8)))
          (.source 83000
            (.offset 5288378949
              (.leaf ⟨5103613357,5288378949,14079,15371,80000,83000,80669301471,328670238033,
                  1094009099,1128035976,27464298,0,1500000⟩ (.smooth 2 99 97571678 14840866 62182)
                  ⟨4248615000,82402,1499301⟩ 1579053158 1534242309 tariff8)
              (.leaf ⟨5288378949,5473144541,13340,14632,80000,83000,71800052230,295393321861,
                  1094009099,1128035976,26398017,0,1500000⟩ (.smooth 2 105 97571678 12175164 62182)
                  ⟨4248615000,82402,1499301⟩ 1579053158 1534242309 tariff46))
            (.offset 5288378949
              (.leaf ⟨5103613357,5288378949,14079,15371,83000,86000,95807277608,412417345491,
                  1061840066,1094009642,25364816,0,1500000⟩ (.smooth 2 99 91972367 12706203 48414)
                  ⟨4248615000,82402,1499301⟩ 1579053158 1534242309 tariff20)
              (.leaf ⟨5288378949,5473144541,13340,14632,83000,86000,84852373218,368803531128,
                  1061840066,1094009642,24429923,0,1500000⟩ (.smooth 2 105 91972367 10368970 48414)
                  ⟨4220026000,89461,1680898⟩ 1624023338 1571796383 tariff20))))
        (.distance 6808349609
          (.leaf ⟨5103613357,5406934270,13366,15132,80000,86000,72096663727,397831627274,
              1061840066,1128035976,33074670,0,1500000⟩ (.smooth 3 99 97571678 14840866 62182)
              ⟨4218707000,91664,1529146⟩ 1638579087 1589172399 tariff20)
          (.leaf ⟨5103613357,5437154101,13484,15371,80000,86000,73456624182,412417345491,
              1061840066,1128035976,33074670,0,1500000⟩ (.smooth 3 99 97571678 14840866 62182)
              ⟨4273615000,72217,1212907⟩ 1507426777 1468090813 tariff20))))

private theorem partearlyH39 : Safe fineEarly ⟨220000000,265000000,3375000000,6750000000,
    6748535156,6868164062,80000,86000⟩ :=
    verified cellsearlyH39 (by decide +kernel)

private def cellsearlyH40 : Cover 7900 :=
    (.offset 5103613357
      (.risk 240000000
        (.leaf ⟨4782816472,5103613357,14579,16654,86000,92000,123888610979,801811269558,
            1002531179,1061840542,25281833,0,1500000⟩ (.smooth 2 89 86817459 15360684 37718)
            ⟨4213147000,92946,1725799⟩ 1680361336 1579001619 tariff47)
        (.leaf ⟨4734082173,5103613357,14579,16849,86000,92000,123888610979,827362154690,
            1002531179,1061840542,30709425,0,1500000⟩ (.smooth 3 87 86817459 16449654 37718)
            ⟨4238147000,81473,1396120⟩ 1596384738 1507391539 tariff5))
      (.risk 240000000
        (.distance 6808349609
          (.source 89000
            (.offset 5273425336
              (.leaf ⟨5103613357,5273425336,13900,15132,86000,89000,110405795419,498766241952,
                  1031389458,1061840542,23490472,0,1500000⟩ (.smooth 2 99 86817459 10882282 37718)
                  ⟨4193707000,104455,1887639⟩ 1727769863 1671564379 tariff8)
              (.risk 225000000
                (.leaf ⟨5273425336,5443237315,13221,14453,86000,89000,98271796014,447846784136,
                    1031389458,1061840542,20625889,0,1500000⟩ (.smooth 1 104 86817459 9146915 37718)
                    ⟨4168707000,112248,2121705⟩ 1783826900 1720859293 tariff8)
                (.leaf ⟨5273425336,5434161554,13257,14453,86000,89000,98883305664,447846784136,
                    1031389458,1061840542,22796325,0,1500000⟩ (.smooth 2 104 86817459 9146915 37718)
                    ⟨4193707000,103181,1850346⟩ 1719223023 1663180202 tariff8)))
            (.offset 5273425336
              (.leaf ⟨5103613357,5273425336,13900,15132,89000,92000,131050743085,625750034770,
                  1002531179,1031389893,21812648,0,1500000⟩ (.smooth 2 99 82063295 9323298 29403)
                  ⟨4193707000,104455,1887639⟩ 1727769863 1671564379 tariff20)
              (.risk 225000000
                (.leaf ⟨5273425336,5443237315,13221,14453,89000,92000,116109047612,559239506988,
                    1002531179,1031389893,19152508,0,1500000⟩ (.smooth 1 104 82063295 7801904 29403)
                    ⟨4168707000,112248,2121705⟩ 1783826900 1720859293 tariff46)
                (.leaf ⟨5273425336,5434161554,13257,14453,89000,92000,116860206976,559239506988,
                    1002531179,1031389893,21204090,0,1500000⟩ (.smooth 2 104 82063295 7801904 29403)
                    ⟨4193707000,103181,1850346⟩ 1719223023 1663180202 tariff46))))
          (.source 89000
            (.offset 5288378949
              (.leaf ⟨5103613357,5288378949,14079,15371,86000,89000,113824019304,517899938371,
                  1031389458,1061840542,23490472,0,1500000⟩ (.smooth 2 99 86817459 10882282 37718)
                  ⟨4248615000,82402,1499301⟩ 1579053158 1534242309 tariff20)
              (.leaf ⟨5288378949,5473144541,13340,14632,86000,89000,100306399894,460791617832,
                  1031389458,1061840542,22670998,0,1500000⟩ (.smooth 2 105 86817459 8833596 37718)
                  ⟨4248615000,82402,1499301⟩ 1579053158 1534242309 tariff20))
            (.offset 5288378949
              (.leaf ⟨5103613357,5288378949,14079,15371,89000,92000,135273296455,650827540418,
                  1002531179,1031389893,21812648,0,1500000⟩ (.smooth 2 99 82063295 9323298 29403)
                  ⟨4248615000,82402,1499301⟩ 1579053158 1534242309 tariff5)
              (.risk 225000000
                (.leaf ⟨5288378949,5473144541,13340,14632,89000,92000,118609072746,576115590630,
                    1002531179,1031389893,19042940,0,1500000⟩ (.smooth 1 105 82063295 7527984 29403)
                    ⟨4223615000,88686,1687920⟩ 1624619474 1574341218 tariff20)
                (.leaf ⟨5288378949,5464146931,13376,14632,89000,92000,119375058844,576115590630,
                    1002531179,1031389893,21094522,0,1500000⟩ (.smooth 2 105 82063295 7527984 29403)
                    ⟨4248615000,81401,1469756⟩ 1572282317 1527599853 tariff20)))))
        (.distance 6808349609
          (.leaf ⟨5103613357,5406934270,13366,15132,86000,92000,100756008929,625750034770,
              1002531179,1061840542,28482476,0,1500000⟩ (.smooth 3 99 86817459 10882282 37718)
              ⟨4218707000,91664,1529146⟩ 1638579087 1589172399 tariff20)
          (.leaf ⟨5103613357,5437154101,13484,15371,86000,92000,102819694101,650827540418,
              1002531179,1061840542,28482476,0,1500000⟩ (.smooth 3 99 86817459 10882282 37718)
              ⟨4273615000,72217,1212907⟩ 1507426777 1468090813 tariff5))))

private theorem partearlyH40 : Safe fineEarly ⟨220000000,265000000,3375000000,6750000000,
    6748535156,6868164062,86000,92000⟩ :=
    verified cellsearlyH40 (by decide +kernel)

private def cellsearlyH41 : Cover 7900 :=
    (.source 86000
      (.leaf ⟨4685332681,5392166051,13425,17044,80000,86000,72773806823,528649406266,
          1061840066,1128035976,45781581,0,1500000⟩ (.smooth 4 85 97571678 23434870 62182)
          ⟨4288147000,67035,1022150⟩ 1488467596 1418686555 tariff47)
      (.leaf ⟨4685332681,5392166051,13425,17044,86000,92000,101783089698,853650936438,
          1002531179,1061840542,39422515,0,1500000⟩ (.smooth 4 85 86817459 17613232 37718)
          ⟨4288147000,67035,1022150⟩ 1488467596 1418686555 tariff5))

private theorem partearlyH41 : Safe fineEarly ⟨265000000,290000000,3375000000,6750000000,
    6748535156,6868164062,80000,92000⟩ :=
    verified cellsearlyH41 (by decide +kernel)

private def cellsearlyH42 : Cover 7900 :=
    (.distance 6748535156
      (.risk 315000000
        (.leaf ⟨4565956231,5285156138,13375,17043,80000,92000,72199591624,853514208213,
            1002531179,1128035976,50699590,0,1500000⟩ (.smooth 5 82 97571678 25820956 62182)
            ⟨4203333000,94633,1317621⟩ 1677632038 1581098461 tariff20)
        (.leaf ⟨4496382347,5239379727,13558,17322,80000,92000,74321124472,892442240178,
            1002531179,1128035976,73784981,0,1500000⟩ (.smooth 7 79 97571678 28440628 62182)
            ⟨4228333000,82807,1066109⟩ 1592983254 1508312427 tariff47))
      (.risk 315000000
        (.leaf ⟨4636567982,5347178001,13605,17239,80000,92000,74874905652,880696353872,
            1002531179,1128035976,50053429,0,1500000⟩ (.smooth 5 84 97571678 24205553 62182)
            ⟨4313147000,58722,828456⟩ 1427850156 1366684097 tariff5)
        (.leaf ⟨4568271828,5302189951,13785,17500,80000,92000,77030007492,918113095929,
            1002531179,1128035976,72737112,0,1500000⟩ (.smooth 7 82 97571678 25820956 62182)
            ⟨4338147000,51254,668545⟩ 1373456386 1319949497 tariff59)))

private theorem partearlyH42 : Safe fineEarly ⟨290000000,350000000,3375000000,6750000000,
    6628906250,6868164062,80000,92000⟩ :=
    verified cellsearlyH42 (by decide +kernel)

private def cellsearlyH43 : Cover 7900 :=
    (.distance 6987792968
      (.risk 265000000
        (.offset 5167742708
          (.leaf ⟨4802526423,5167742708,14801,17054,64551,68000,36536034710,128580723472,
              1286019433,1339111542,55466522,0,1500000⟩ (.smooth 3 89 135593813 44028339 227903)
              ⟨4322961000,55932,1035860⟩ 1417243253 1353700454 tariff1)
          (.risk 240000000
            (.leaf ⟨5167742708,5532958994,13340,15593,63090,68000,28150158262,109736067414,
                1286019433,1362810000,44661318,0,1500000⟩ (.smooth 2 101 140207924 33894143 257917)
                ⟨4322961000,57502,1082469⟩ 1428182094 1364135368 tariff1)
            (.leaf ⟨5167742708,5497577887,13482,15593,63232,68000,28868847081,109736067414,
                1286019433,1360473577,52491352,0,1500000⟩ (.smooth 3 101 139749986 33639744 254833)
                ⟨4347961000,50274,873310⟩ 1374357097 1318276437 tariff1)))
        (.leaf ⟨4754654770,5453351504,13659,17246,63409,68000,29791566277,131239405077,
            1286019433,1357571360,71256977,0,1500000⟩ (.smooth 4 88 139182076 47901534 251040)
            ⟨4372961000,43669,698346⟩ 1325274373 1276314662 tariff1))
      (.risk 265000000
        (.leaf ⟨4870643854,5592773448,13580,17260,63330,68000,29375985892,131434976361,
            1286019433,1358865321,56647119,0,1500000⟩ (.smooth 3 91 139435154 44252843 252726)
            ⟨4432776000,34132,640924⟩ 1258945457 1219345993 tariff1)
        (.leaf ⟨4823618886,5514491306,13893,17448,63643,68000,31058930706,134083891406,
            1286019433,1353751616,69730737,0,1500000⟩ (.smooth 4 90 138436183 44792862 246114)
            ⟨4482776000,26507,429674⟩ 1200786069 1170441592 tariff1)))

private theorem partearlyH43 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6868164062,7107421875,60500,68000⟩ :=
    verified cellsearlyH43 (by decide +kernel)

private def cellsearlyH44 : Cover 7900 :=
    (.distance 6987792968
      (.risk 265000000
        (.source 74000
          (.offset 5167742708
            (.risk 240000000
              (.leaf ⟨4850383689,5167742708,14801,16863,68000,74000,44671559362,200543590792,
                  1202286749,1286022590,41791509,0,1500000⟩ (.smooth 2 91 125506739 35024355 170284)
                  ⟨4322961000,57502,1082469⟩ 1428182094 1364135368 tariff8)
              (.leaf ⟨4802526423,5167742708,14801,17054,68000,74000,44671559362,205189403298,
                  1202286749,1286022590,49846788,0,1500000⟩ (.smooth 3 89 125506739 37120958 170284)
                  ⟨4347961000,50274,873310⟩ 1374357097 1318276437 tariff5))
            (.risk 240000000
              (.distance 6927978515
                (.leaf ⟨5167742708,5503051768,13460,15354,68000,74000,37505184638,166856866427,
                    1202286749,1286022590,38234852,0,1500000⟩ (.smooth 2 101 125506739 26132712
                        170284)
                    ⟨4278522000,68646,1302386⟩ 1487897628 1448087360 tariff8)
                (.leaf ⟨5167742708,5532958994,13580,15593,68000,74000,38104238287,171848615499,
                    1202286749,1286022590,38234852,0,1500000⟩ (.smooth 2 101 125506739 26132712
                        170284)
                    ⟨4333429000,53864,1029027⟩ 1386070216 1354502157 tariff1))
              (.leaf ⟨5167742708,5497577887,13482,15593,68000,74000,37614413427,171848615499,
                  1202286749,1286022590,45451489,0,1500000⟩ (.smooth 3 101 125506739 26132712
                      170284)
                  ⟨4347961000,50274,873310⟩ 1374357097 1318276437 tariff1)))
          (.offset 5167742708
            (.risk 240000000
              (.leaf ⟨4850383689,5167742708,14801,16863,74000,80000,63450981599,320684310427,
                  1128035306,1202288018,34758297,0,1500000⟩ (.smooth 2 91 110307739 25969562 102769)
                  ⟨4322961000,57502,1082469⟩ 1428182094 1364135368 tariff5)
              (.leaf ⟨4802526423,5167742708,14801,17054,74000,80000,63450981599,328943826604,
                  1128035306,1202288018,41761163,0,1500000⟩ (.smooth 3 89 110307739 27619990 102769)
                  ⟨4347961000,50274,873310⟩ 1374357097 1318276437 tariff5))
            (.risk 240000000
              (.distance 6927978515
                (.source 77000
                  (.leaf ⟨5167742708,5503051768,13460,15354,74000,77000,52358786141,208801903159,
                      1164071605,1202288018,31987445,0,1500000⟩ (.smooth 2 101 110307739
                          19042433 102769)
                      ⟨4278522000,68646,1302386⟩ 1487897628 1448087360 tariff8)
                  (.leaf ⟨5167742708,5503051768,13460,15354,77000,80000,61890216126,261534060482,
                      1128035306,1164072492,29391620,0,1500000⟩ (.smooth 2 101 103664791
                          16263627 79915)
                      ⟨4278522000,68646,1302386⟩ 1487897628 1448087360 tariff20))
                (.source 77000
                  (.leaf ⟨5167742708,5532958994,13580,15593,74000,77000,53277312676,215387665309,
                      1164071605,1202288018,31987445,0,1500000⟩ (.smooth 2 101 110307739
                          19042433 102769)
                      ⟨4333429000,53864,1029027⟩ 1386070216 1354502157 tariff5)
                  (.leaf ⟨5167742708,5532958994,13580,15593,77000,80000,63025530166,270213397015,
                      1128035306,1164072492,29391620,0,1500000⟩ (.smooth 2 101 103664791
                          16263627 79915)
                      ⟨4333429000,53864,1029027⟩ 1386070216 1354502157 tariff5)))
              (.leaf ⟨5167742708,5497577887,13482,15593,74000,80000,52526142761,270213397015,
                  1128035306,1202288018,38330140,0,1500000⟩ (.smooth 3 101 110307739 19042433
                      102769)
                  ⟨4347961000,50274,873310⟩ 1374357097 1318276437 tariff5))))
        (.source 74000
          (.leaf ⟨4754654770,5453351504,13659,17246,68000,74000,38502996509,209950310453,
              1202286749,1286022590,62207064,0,1500000⟩ (.smooth 4 88 125506739 38213797 170284)
              ⟨4372961000,43669,698346⟩ 1325274373 1276314662 tariff5)
          (.leaf ⟨4754654770,5453351504,13659,17246,74000,80000,53889639833,337432269322,
              1128035306,1202288018,52585433,0,1500000⟩ (.smooth 4 88 110307739 28482577 102769)
              ⟨4372961000,43669,698346⟩ 1325274373 1276314662 tariff5)))
      (.risk 265000000
        (.source 74000
          (.offset 5231708651
            (.leaf ⟨4870643854,5231708651,15024,17260,68000,74000,45968100590,210301055615,
                1202286749,1286022590,49008147,0,1500000⟩ (.smooth 3 91 125506739 35024355 170284)
                ⟨4432776000,34132,640924⟩ 1258945457 1219345993 tariff8)
            (.leaf ⟨5231708651,5592773448,13580,15816,68000,74000,38104238287,176619616788,
                1202286749,1286022590,44852553,0,1500000⟩ (.smooth 3 103 125506739 24635371 170284)
                ⟨4432776000,34132,640924⟩ 1258945457 1219345993 tariff8))
          (.offset 5231708651
            (.leaf ⟨4870643854,5231708651,15024,17260,74000,80000,65480951381,338058591297,
                1128035306,1202288018,41100992,0,1500000⟩ (.smooth 3 91 110307739 25969562 102769)
                ⟨4383850000,42490,802940⟩ 1303363553 1244408194 tariff5)
            (.risk 240000000
              (.leaf ⟨5231708651,5592773448,13580,15816,74000,80000,53277312676,278537662397,
                  1128035306,1202288018,31526043,0,1500000⟩ (.smooth 2 103 110307739 17888928
                      102769)
                  ⟨4400598000,39093,766892⟩ 1292054502 1243361817 tariff20)
              (.leaf ⟨5231708651,5557981385,13719,15816,74000,80000,54358783674,278537662397,
                  1128035306,1202288018,37868738,0,1500000⟩ (.smooth 3 103 110307739 17888928
                      102769)
                  ⟨4457776000,30594,538766⟩ 1231676971 1196825902 tariff5))))
        (.leaf ⟨4823618886,5514491306,13893,17448,68000,80000,39704802090,346567484031,
            1128035306,1286022590,61344773,0,1500000⟩ (.smooth 4 90 125506739 36058071 170284)
            ⟨4482776000,26507,429674⟩ 1200786069 1170441592 tariff5)))

private theorem partearlyH44 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6868164062,7107421875,68000,80000⟩ :=
    verified cellsearlyH44 (by decide +kernel)

private def cellsearlyH45 : Cover 7900 :=
    (.distance 6987792968
      (.source 68000
        (.leaf ⟨4639704026,5409125120,13836,17500,63586,68000,30745113952,134824056144,
            1286019433,1354680280,103306486,0,1500000⟩ (.smooth 7 84 138617363 53039833 247305)
            ⟨4422961000,34889,490198⟩ 1259059781 1221158700 tariff1)
        (.risk 315000000
          (.leaf ⟨4706768717,5409125120,13836,17437,68000,80000,39409185358,346064554458,
              1128035306,1286022590,67501171,0,1500000⟩ (.smooth 5 86 125506739 40492562 170284)
              ⟨4397961000,38142,564099⟩ 1284068344 1241295941 tariff5)
          (.leaf ⟨4639704026,5364898736,14013,17500,68000,80000,40333256373,348953561536,
              1128035306,1286022590,92946397,0,1500000⟩ (.smooth 7 84 125506739 42901029 170284)
              ⟨4447961000,31284,413444⟩ 1231867991 1198525128 tariff5)))
      (.source 68000
        (.leaf ⟨4710703250,5471001227,14067,17500,63817,68000,32037768812,134824056144,
            1286019433,1350923832,101588967,0,1500000⟩ (.smooth 7 86 137885135 49627534 242514)
            ⟨4532776000,21060,299858⟩ 1159022381 1135665344 tariff1)
        (.risk 315000000
          (.leaf ⟨4776580268,5471001227,14067,17500,68000,80000,40618778949,348953561536,
              1128035306,1286022590,66589665,0,1500000⟩ (.smooth 5 88 125506739 38213797 170284)
              ⟨4507776000,23092,346136⟩ 1174895154 1148458019 tariff5)
          (.leaf ⟨4710703250,5427511148,14241,17500,68000,80000,41550389333,348953561536,
              1128035306,1286022590,91983010,0,1500000⟩ (.smooth 7 86 125506739 40492562 170284)
              ⟨4532776000,20041,277572⟩ 1151787073 1128803793 tariff5))))

private theorem partearlyH45 : Safe fineEarly ⟨290000000,350000000,3375000000,6750000000,
    6868164062,7107421875,60500,80000⟩ :=
    verified cellsearlyH45 (by decide +kernel)

private def cellsearlyH46 : Cover 7900 :=
    (.risk 265000000
      (.source 86000
        (.offset 5167742708
          (.risk 240000000
            (.leaf ⟨4850383689,5167742708,14801,16863,80000,86000,90266023728,514800534926,
                1061840066,1128035976,29241853,0,1500000⟩ (.smooth 2 91 97571678 19284754 62182)
                ⟨4322961000,57502,1082469⟩ 1428182094 1364135368 tariff5)
            (.leaf ⟨4802526423,5167742708,14801,17054,80000,86000,90266023728,529424126337,
                1061840066,1128035976,35371242,0,1500000⟩ (.smooth 3 89 97571678 20582296 62182)
                ⟨4347961000,50274,873310⟩ 1374357097 1318276437 tariff5))
          (.risk 240000000
            (.distance 6927978515
              (.source 83000
                (.leaf ⟨5167742708,5503051768,13460,15354,80000,83000,73178180685,327868879973,
                    1094009099,1128035976,27085989,0,1500000⟩ (.smooth 2 101 97571678 13895093
                        62182)
                    ⟨4278522000,68646,1302386⟩ 1487897628 1448087360 tariff20)
                (.leaf ⟨5167742708,5503051768,13460,15354,83000,86000,86550548280,411364259694,
                    1061840066,1094009642,25032546,0,1500000⟩ (.smooth 2 101 91972367 11875528
                        48414)
                    ⟨4278522000,68646,1302386⟩ 1487897628 1448087360 tariff47))
              (.source 83000
                (.leaf ⟨5167742708,5532958994,13580,15593,80000,83000,74579884205,339295447977,
                    1094009099,1128035976,27085989,0,1500000⟩ (.smooth 2 101 97571678 13895093
                        62182)
                    ⟨4333429000,53864,1029027⟩ 1386070216 1354502157 tariff5)
                (.leaf ⟨5167742708,5532958994,13580,15593,83000,86000,88279328545,426392788317,
                    1061840066,1094009642,25032546,0,1500000⟩ (.smooth 2 101 91972367 11875528
                        48414)
                    ⟨4333429000,53864,1029027⟩ 1386070216 1354502157 tariff5)))
            (.leaf ⟨5167742708,5497577887,13482,15593,80000,86000,73433384472,426392788317,
                1061840066,1128035976,32696360,0,1500000⟩ (.smooth 3 101 97571678 13895093 62182)
                ⟨4347961000,50274,873310⟩ 1374357097 1318276437 tariff5)))
        (.offset 5167742708
          (.risk 240000000
            (.leaf ⟨4850383689,5167742708,14801,16863,86000,92000,128611447007,829224746720,
                1002531179,1061840542,24874236,0,1500000⟩ (.smooth 2 91 86817459 14341692 37718)
                ⟨4322961000,57502,1082469⟩ 1428182094 1364135368 tariff83)
            (.leaf ⟨4802526423,5167742708,14801,17054,86000,92000,128611447007,855019313474,
                1002531179,1061840542,30273837,0,1500000⟩ (.smooth 3 89 86817459 15360684 37718)
                ⟨4347961000,50274,873310⟩ 1374357097 1318276437 tariff17))
          (.risk 240000000
            (.distance 6927978515
              (.source 89000
                (.offset 5335397238
                  (.leaf ⟨5167742708,5335397238,14131,15354,86000,89000,114834919799,516517345867,
                      1031389458,1061840542,23198717,0,1500000⟩ (.smooth 2 101 86817459
                          10152895 37718)
                      ⟨4278522000,68646,1302386⟩ 1487897628 1448087360 tariff5)
                  (.leaf ⟨5335397238,5503051768,13460,14683,86000,89000,102396870377,464541365498,
                      1031389458,1061840542,22549838,0,1500000⟩ (.smooth 2 106 86817459 8530696
                          37718)
                      ⟨4309503000,62686,1160598⟩ 1451249051 1418015172 tariff47))
                (.offset 5335397238
                  (.leaf ⟨5167742708,5335397238,14131,15354,89000,92000,136523146750,649013951150,
                      1002531179,1031389893,21556531,0,1500000⟩ (.smooth 2 101 82063295 8683006
                          29403)
                      ⟨4278522000,68646,1302386⟩ 1487897628 1448087360 tariff5)
                  (.risk 225000000
                    (.leaf ⟨5335397238,5503051768,13460,14683,89000,92000,121180047393,581008313548,
                        1002531179,1031389893,18937111,0,1500000⟩ (.smooth 1 106 82063295
                            7263412 29403)
                        ⟨4278522000,69826,1338178⟩ 1495982654 1455976912 tariff5)
                    (.leaf ⟨5335397238,5494130975,13496,14683,89000,92000,121961253182,581008313548,
                        1002531179,1031389893,20988693,0,1500000⟩ (.smooth 2 106 82063295
                            7263412 29403)
                        ⟨4303522000,63996,1163417⟩ 1453749275 1418247809 tariff5))))
              (.source 89000
                (.leaf ⟨5167742708,5532958994,13580,15593,86000,89000,104526932377,536264774809,
                    1031389458,1061840542,23198717,0,1500000⟩ (.smooth 2 101 86817459 10152895
                        37718)
                    ⟨4339410000,52069,1005400⟩ 1379357056 1349916719 tariff41)
                (.offset 5350350851
                  (.leaf ⟨5167742708,5350350851,14310,15593,89000,92000,140906949746,674938970100,
                      1002531179,1031389893,21556531,0,1500000⟩ (.smooth 2 101 82063295 8683006
                          29403)
                      ⟨4333429000,53864,1029027⟩ 1386070216 1354502157 tariff41)
                  (.risk 225000000
                    (.leaf ⟨5350350851,5532958994,13580,14863,89000,92000,123802072611,598581687396,
                        1002531179,1031389893,18834898,0,1500000⟩ (.smooth 1 107 82063295
                            7007879 29403)
                        ⟨4333429000,54787,1057240⟩ 1392443437 1360720982 tariff41)
                    (.leaf ⟨5350350851,5524113718,13615,14863,89000,92000,124576577908,598581687396,
                        1002531179,1031389893,20886480,0,1500000⟩ (.smooth 2 107 82063295
                            7007879 29403)
                        ⟨4333429000,53152,1007660⟩ 1381151135 1349711584 tariff41)))))
            (.distance 6927978515
              (.leaf ⟨5167742708,5467368596,13603,15354,86000,92000,104939771542,649013951150,
                  1002531179,1061840542,28190721,0,1500000⟩ (.smooth 3 101 86817459 10152895 37718)
                  ⟨4328522000,56699,958745⟩ 1401781860 1370572001 tariff5)
              (.leaf ⟨5167742708,5497577887,13721,15593,86000,92000,107081254702,674938970100,
                  1002531179,1061840542,28190721,0,1500000⟩ (.smooth 3 101 86817459 10152895 37718)
                  ⟨4358429000,47064,829565⟩ 1337287403 1309671495 tariff17)))))
      (.source 86000
        (.leaf ⟨4754654770,5453351504,13659,17246,80000,86000,75515711301,544496252635,
            1061840066,1128035976,44912545,0,1500000⟩ (.smooth 4 88 97571678 21262280 62182)
            ⟨4372961000,43669,698346⟩ 1325274373 1276314662 tariff5)
        (.leaf ⟨4754654770,5453351504,13659,17246,86000,92000,105951159432,881681523365,
            1002531179,1061840542,38735678,0,1500000⟩ (.smooth 4 88 86817459 15896139 37718)
            ⟨4372961000,43669,698346⟩ 1325274373 1276314662 tariff17)))

private theorem partearlyH46 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6868164062,6987792968,80000,92000⟩ :=
    verified cellsearlyH46 (by decide +kernel)

private def cellsearlyH47 : Cover 7900 :=
    (.risk 265000000
      (.source 86000
        (.offset 5231708651
          (.risk 240000000
            (.leaf ⟨4917655185,5231708651,15024,17072,80000,86000,93429237894,530821172467,
                1061840066,1128035976,28754498,0,1500000⟩ (.smooth 2 93 97571678 18066366 62182)
                ⟨4432776000,35084,669634⟩ 1265683899 1225773522 tariff17)
            (.leaf ⟨4870643854,5231708651,15024,17260,80000,86000,93429237894,545610066034,
                1061840066,1128035976,34852225,0,1500000⟩ (.smooth 3 91 97571678 19284754 62182)
                ⟨4457776000,30594,538766⟩ 1231676971 1196825902 tariff5))
          (.risk 240000000
            (.distance 7047607422
              (.source 83000
                (.leaf ⟨5231708651,5562866221,13699,15577,80000,83000,75993534663,338519622157,
                    1094009099,1128035976,26731025,0,1500000⟩ (.smooth 2 103 97571678 13007684
                        62182)
                    ⟨4388336000,42119,810236⟩ 1304413471 1279467619 tariff5)
                (.leaf ⟨5231708651,5562866221,13699,15577,83000,86000,90024406790,425371552622,
                    1061840066,1094009642,24721346,0,1500000⟩ (.smooth 2 103 91972367 11097527
                        48414)
                    ⟨4388336000,42119,810236⟩ 1304413471 1279467619 tariff41))
              (.leaf ⟨5231708651,5592773448,13819,15816,80000,86000,77443244637,440856500537,
                  1061840066,1128035976,26731025,0,1500000⟩ (.smooth 2 103 97571678 13007684 62182)
                  ⟨4431281000,35546,678527⟩ 1250143579 1227479293 tariff101))
            (.leaf ⟨5231708651,5557981385,13719,15816,80000,86000,76233457179,440856500537,
                1061840066,1128035976,32341397,0,1500000⟩ (.smooth 3 103 97571678 13007684 62182)
                ⟨4457776000,30594,538766⟩ 1231676971 1196825902 tariff5)))
        (.offset 5231708651
          (.risk 240000000
            (.leaf ⟨4917655185,5231708651,15024,17072,86000,92000,133519835513,857487414469,
                1002531179,1061840542,24492890,0,1500000⟩ (.smooth 2 93 86817459 13388326 37718)
                ⟨4432776000,35084,669634⟩ 1265683899 1225773522 tariff42)
            (.leaf ⟨4870643854,5231708651,15024,17260,86000,92000,133519835513,883654864827,
                1002531179,1061840542,29866240,0,1500000⟩ (.smooth 3 91 86817459 14341692 37718)
                ⟨4457776000,30594,538766⟩ 1231676971 1196825902 tariff17))
          (.risk 240000000
            (.distance 7047607422
              (.source 89000
                (.leaf ⟨5231708651,5562866221,13699,15577,86000,89000,106679003314,534921759075,
                    1031389458,1061840542,22925959,0,1500000⟩ (.smooth 2 103 86817459 9470998 37718)
                    ⟨4388336000,42119,810236⟩ 1304413471 1279467619 tariff102)
                (.offset 5397287436
                  (.leaf ⟨5231708651,5397287436,14362,15577,89000,92000,142204442707,673174352771,
                      1002531179,1031389893,21317526,0,1500000⟩ (.smooth 2 103 82063295 8085493
                          29403)
                      ⟨4388336000,42119,810236⟩ 1304413471 1279467619 tariff17)
                  (.leaf ⟨5397287436,5562866221,13699,14914,89000,92000,126453565271,603648310233,
                      1002531179,1031389893,20787763,0,1500000⟩ (.smooth 2 108 82063295 6761087
                          29403)
                      ⟨4388336000,42119,810236⟩ 1304413471 1279467619 tariff59)))
              (.source 89000
                (.leaf ⟨5231708651,5592773448,13819,15816,86000,89000,108889929145,555302977191,
                    1031389458,1061840542,22925959,0,1500000⟩ (.smooth 2 103 86817459 9470998 37718)
                    ⟨4443243000,32821,635763⟩ 1239179022 1219534517 tariff42)
                (.leaf ⟨5231708651,5592773448,13819,15816,89000,92000,129180013579,699976215593,
                    1002531179,1031389893,21317526,0,1500000⟩ (.smooth 2 103 82063295 8085493 29403)
                    ⟨4443243000,32821,635763⟩ 1239179022 1219534517 tariff42)))
            (.leaf ⟨5231708651,5557981385,13719,15816,86000,92000,107044629424,699976215593,
                1002531179,1061840542,27917963,0,1500000⟩ (.smooth 3 103 86817459 9470998 37718)
                ⟨4457776000,30594,538766⟩ 1231676971 1196825902 tariff17))))
      (.leaf ⟨4823618886,5514491306,13893,17448,80000,92000,78349492059,910545321876,
          1002531179,1128035976,44376964,0,1500000⟩ (.smooth 4 90 97571678 19923329 62182)
          ⟨4482776000,26507,429674⟩ 1200786069 1170441592 tariff60))

private theorem partearlyH47 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    6987792968,7107421875,80000,92000⟩ :=
    verified cellsearlyH47 (by decide +kernel)

private def cellsearlyH48 : Cover 7900 :=
    (.distance 6987792968
      (.risk 315000000
        (.leaf ⟨4706768717,5409125120,13836,17437,80000,92000,77650604475,908951718957,
            1002531179,1128035976,49446366,0,1500000⟩ (.smooth 5 86 97571678 22687895 62182)
            ⟨4397961000,38142,564099⟩ 1284068344 1241295941 tariff17)
        (.leaf ⟨4639704026,5364898736,14013,17500,80000,92000,79839219552,918113095929,
            1002531179,1128035976,72090951,0,1500000⟩ (.smooth 7 84 97571678 24205553 62182)
            ⟨4447961000,31284,413444⟩ 1231867991 1198525128 tariff17))
      (.risk 315000000
        (.leaf ⟨4776580268,5471001227,14067,17500,80000,92000,80517806977,918113095929,
            1002531179,1128035976,48876120,0,1500000⟩ (.smooth 5 88 97571678 21262280 62182)
            ⟨4507776000,23092,346136⟩ 1174895154 1148458019 tariff17)
        (.leaf ⟨4710703250,5427511148,14241,17500,80000,92000,82739525422,918113095929,
            1002531179,1128035976,71483888,0,1500000⟩ (.smooth 7 86 97571678 22687895 62182)
            ⟨4532776000,20041,277572⟩ 1151787073 1128803793 tariff21)))

private theorem partearlyH48 : Safe fineEarly ⟨290000000,350000000,3375000000,6750000000,
    6868164062,7107421875,80000,92000⟩ :=
    verified cellsearlyH48 (by decide +kernel)

private def cellsearlyH49 : Cover 7900 :=
    (.source 80000
      (.offset 4818071484
        (.distance 6748535156
          (.source 68000
            (.leaf ⟨4396936287,4818071484,15243,17500,64993,68000,39559814959,134824056144,
                1286019433,1332088016,35916220,341866807,1500000⟩ (.cone 15166 1499575430 5155622)
                ⟨4278333000,66828,760853⟩ 1476992946 1410998746 tariff1)
            (.source 74000
              (.leaf ⟨4396936287,4818071484,15243,17500,68000,74000,47271977200,216390686251,
                  1202286749,1286022590,34059182,330044585,1500000⟩ (.cone 15166 1499575430 4361982)
                  ⟨4278333000,66828,760853⟩ 1476992946 1410998746 tariff82)
              (.leaf ⟨4396936287,4818071484,15243,17500,74000,80000,67529187551,348953561536,
                  1128035306,1202288018,30899025,308554961,1500000⟩ (.cone 15166 1499575430 3134796)
                  ⟨4278333000,66828,760853⟩ 1476992946 1410998746 tariff20)))
          (.source 68000
            (.leaf ⟨4470654064,4818071484,15721,17500,65471,68000,43127334713,134824056144,
                1286019433,1324567025,33922335,335989446,1500000⟩ (.cone 15353 1471633534 4806170)
                ⟨4363147000,43661,520280⟩ 1318575619 1272186563 tariff1)
            (.leaf ⟨4470654064,4818071484,15721,17500,68000,80000,50225913430,348953561536,
                1128035306,1286022590,32440916,326212271,1500000⟩ (.cone 15353 1471633534 4171730)
                ⟨4363147000,43661,520280⟩ 1318575619 1272186563 tariff83)))
        (.distance 6748535156
          (.source 68000
            (.leaf ⟨4818071484,5175292752,13814,16035,63564,68000,30624879199,115184734247,
                1286019433,1355039019,28056291,325041695,1500000⟩ (.cone 16279 1350744522 4324608)
                ⟨4278333000,66828,760853⟩ 1476992946 1410998746 tariff1)
            (.source 74000
              (.leaf ⟨4818071484,5175292752,13814,16035,68000,74000,39295584188,181413560776,
                  1202286749,1286022590,25864721,308486292,1500000⟩ (.cone 16279 1350744522 3341258)
                  ⟨4229407000,82255,941031⟩ 1555163411 1458440154 tariff8)
              (.leaf ⟨4818071484,5175292752,13814,16035,74000,80000,55108867431,286929694047,
                  1128035306,1202288018,23423061,288400356,1500000⟩ (.cone 16279 1350744522 2365478)
                  ⟨4246155000,74349,869375⟩ 1523824624 1443768575 tariff20)))
          (.source 68000
            (.leaf ⟨4818071484,5239206681,14037,16513,63787,68000,31866730501,121321026862,
                1286019433,1351410621,27936816,324171329,1500000⟩ (.cone 16279 1350744522 4268652)
                ⟨4363147000,43661,520280⟩ 1318575619 1272186563 tariff1)
            (.source 74000
              (.leaf ⟨4818071484,5239206681,14037,16513,68000,74000,40459946135,192259746406,
                  1202286749,1286022590,25864721,308486292,1500000⟩ (.cone 16279 1350744522 3341258)
                  ⟨4363147000,43661,520280⟩ 1318575619 1272186563 tariff8)
              (.leaf ⟨4818071484,5239206681,14037,16513,74000,80000,56905084378,306016319135,
                  1128035306,1202288018,23423061,288400356,1500000⟩ (.cone 16279 1350744522 2365478)
                  ⟨4363147000,43661,520280⟩ 1318575619 1272186563 tariff5)))))
      (.offset 4818071484
        (.distance 6748535156
          (.source 86000
            (.leaf ⟨4396936287,4818071484,15243,17500,80000,86000,96631513833,565022126970,
                1061840066,1128035976,28312170,289498931,1500000⟩ (.cone 15166 1499575430 2262013)
                ⟨4278333000,66828,760853⟩ 1476992946 1410998746 tariff5)
            (.leaf ⟨4396936287,4818071484,15243,17500,86000,92000,138505334713,918113095929,
                1002531179,1061840542,26160561,272510548,1500000⟩ (.cone 15166 1499575430 1638493)
                ⟨4278333000,66828,760853⟩ 1476992946 1410998746 tariff5))
          (.leaf ⟨4470654064,4818071484,15721,17500,80000,92000,103962951881,918113095929,
              1002531179,1128035976,26950001,286137414,1500000⟩ (.cone 15353 1471633534 2152428)
              ⟨4363147000,43661,520280⟩ 1318575619 1272186563 tariff17))
        (.distance 6748535156
          (.source 86000
            (.leaf ⟨4818071484,5175292752,13814,16035,80000,86000,77382350609,455486359135,
                1061840066,1128035976,21438928,270589054,1500000⟩ (.cone 16279 1350744522 1681222)
                ⟨4278333000,66828,760853⟩ 1476992946 1410998746 tariff47)
            (.leaf ⟨4818071484,5175292752,13814,16035,86000,92000,108796980903,725385144014,
                1002531179,1061840542,19798201,254710340,1500000⟩ (.cone 16279 1350744522 1199330)
                ⟨4278333000,66828,760853⟩ 1476992946 1410998746 tariff5))
          (.source 86000
            (.leaf ⟨4818071484,5239206681,14037,16513,80000,86000,80140181147,488935424365,
                1061840066,1128035976,21438928,270589054,1500000⟩ (.cone 16279 1350744522 1681222)
                ⟨4363147000,43661,520280⟩ 1318575619 1272186563 tariff41)
            (.leaf ⟨4818071484,5239206681,14037,16513,86000,92000,113013442227,783785301294,
                1002531179,1061840542,19798201,254710340,1500000⟩ (.cone 16279 1350744522 1199330)
                ⟨4363147000,43661,520280⟩ 1318575619 1272186563 tariff59)))))

private theorem partearlyH49 : Safe fineEarly ⟨350000000,400000000,3375000000,6750000000,
    6628906250,6868164062,60500,92000⟩ :=
    verified cellsearlyH49 (by decide +kernel)

private def cellsearlyH50 : Cover 7900 :=
    (.source 80000
      (.risk 450000000
        (.offset 4723328115
          (.leaf ⟨4297425649,4723328115,15622,17500,65372,80000,42361654440,348953561536,
              1128035306,1326118407,42890874,331885901,1500000⟩ (.cone 15572 1698280123 4592453)
              ⟨4367212000,41738,439273⟩ 1321840991 1238466053 tariff5)
          (.leaf ⟨4723328115,5149230581,13918,16892,63668,80000,31197623661,321926641408,
              1128035306,1353344669,33816152,318068715,1500000⟩ (.cone 16630 1531553320 3962965)
              ⟨4319360000,52080,495058⟩ 1364524134 1224631533 tariff5))
        (.leaf ⟨4253906250,5059254481,14278,17500,64028,80000,33268185483,348953561536,
            1128035306,1347508999,50151866,326649956,1500000⟩ (.cone 16101 1871332335 4386246)
            ⟨4417212000,33397,311448⟩ 1256266359 1191759858 tariff5))
      (.risk 450000000
        (.offset 4723328115
          (.leaf ⟨4297425649,4723328115,15622,17500,80000,92000,102405085479,918113095929,
              1002531179,1128035976,34609892,282312073,1500000⟩ (.cone 15572 1698280123 2030616)
              ⟨4367212000,41738,439273⟩ 1321840991 1238466053 tariff17)
          (.leaf ⟨4723328115,5149230581,13918,16892,80000,92000,78657789291,833095101571,
              1002531179,1128035976,26414943,265115725,1500000⟩ (.cone 16630 1531553320 1530135)
              ⟨4367212000,41738,439273⟩ 1321840991 1238466053 tariff17))
        (.leaf ⟨4253906250,5059254481,14278,17500,80000,92000,83218953469,918113095929,
            1002531179,1128035976,40076522,273447452,1500000⟩ (.cone 16101 1871332335 1763264)
            ⟨4417212000,33397,311448⟩ 1256266359 1191759858 tariff17)))

private theorem partearlyH50 : Safe fineEarly ⟨400000000,500000000,3375000000,6750000000,
    6628906250,6868164062,60500,92000⟩ :=
    verified cellsearlyH50 (by decide +kernel)

private def cellsearlyH51 : Cover 7900 :=
    (.risk 400000000
      (.source 80000
        (.offset 4955236644
          (.distance 6987792968
            (.source 68000
              (.leaf ⟨4543848250,4955236644,15651,17500,65401,68000,42584454679,134824056144,
                  1286019433,1325663621,32374766,332365920,1500000⟩ (.cone 15543 1444718400 4616050)
                  ⟨4472961000,26589,320978⟩ 1197340645 1168503578 tariff1)
              (.leaf ⟨4543848250,4955236644,15651,17500,68000,80000,49783906165,348953561536,
                  1128035306,1286022590,30915556,322427254,1500000⟩ (.cone 15543 1444718400 3986604)
                  ⟨4472961000,26589,320978⟩ 1197340645 1168503578 tariff17))
            (.leaf ⟨4616546711,4955236644,16130,17500,65880,80000,46448127343,348953561536,
                1128035306,1318192440,30607780,326663578,1500000⟩ (.cone 15734 1418774428 4295862)
                ⟨4582776000,15968,195284⟩ 1120510828 1102833261 tariff5))
          (.distance 6987792968
            (.source 68000
              (.leaf ⟨4955236644,5302981799,14260,16443,64010,68000,33161318071,120406300337,
                  1286019433,1347799704,25486001,316181792,1500000⟩ (.cone 16662 1307499991 3854779)
                  ⟨4472961000,26589,320978⟩ 1197340645 1168503578 tariff1)
              (.leaf ⟨4955236644,5302981799,14260,16443,68000,80000,41653196181,303153880060,
                  1128035306,1286022590,23686639,301689432,1500000⟩ (.cone 16662 1307499991 3046437)
                  ⟨4472961000,26589,320978⟩ 1197340645 1168503578 tariff5))
            (.leaf ⟨4955236644,5366625038,14484,16922,64234,80000,34517207826,323216213053,
                1128035306,1344190081,25377316,315335006,1500000⟩ (.cone 16662 1307499991 3803999)
                ⟨4582776000,15968,195284⟩ 1120510828 1102833261 tariff5)))
        (.offset 4955236644
          (.leaf ⟨4543848250,4955236644,15651,17500,80000,92000,102859262594,918113095929,
              1002531179,1128035976,25668340,282817382,1500000⟩ (.cone 15543 1444718400 2046355)
              ⟨4522485000,21502,260300⟩ 1167365890 1118008560 tariff85)
          (.distance 6987792968
            (.leaf ⟨4955236644,5302981799,14260,16443,80000,92000,82985409432,774973872028,
                1002531179,1128035976,19622836,264627181,1500000⟩ (.cone 16662 1307499991 1517034)
                ⟨4465784000,28007,336058⟩ 1204217603 1172795319 tariff84)
            (.leaf ⟨4955236644,5366625038,14484,16922,80000,92000,85933807749,837116186259,
                1002531179,1128035976,19622836,264627181,1500000⟩ (.cone 16662 1307499991 1517034)
                ⟨4550598000,17898,224933⟩ 1133258037 1111664312 tariff21))))
      (.source 80000
        (.leaf ⟨4493164062,5279644880,14354,17500,64104,80000,33723391632,348953561536,
            1128035306,1346282824,41583435,320990872,1500000⟩ (.cone 16045 1700982697 4423978)
            ⟨4572485000,16410,171829⟩ 1127599763 1090235912 tariff5)
        (.leaf ⟨4493164062,5279644880,14354,17500,80000,92000,84211507731,918113095929,
            1002531179,1128035976,32927000,268954818,1500000⟩ (.cone 16045 1700982697 1789867)
            ⟨4572485000,16410,171829⟩ 1127599763 1090235912 tariff21)))

private theorem partearlyH51 : Safe fineEarly ⟨350000000,500000000,3375000000,6750000000,
    6868164062,7107421875,60500,92000⟩ :=
    verified cellsearlyH51 (by decide +kernel)

private def cellsearlyH52 : Cover 7900 :=
    (.source 80000
      (.distance 7227050782
        (.source 68000
          (.leaf ⟨4892243697,5652587901,13819,17500,63569,68000,30652162086,134824056144,
              1286019433,1354957473,68912566,0,1500000⟩ (.smooth 4 92 138671463 42524461 247661)
              ⟨4542590000,19982,374490⟩ 1154400895 1130273318 tariff1)
          (.risk 265000000
            (.source 74000
              (.leaf ⟨4938451502,5652587901,13819,17467,68000,74000,39321378405,215544702177,
                  1202286749,1286022590,47834681,0,1500000⟩ (.smooth 3 94 125506739 32090692 170284)
                  ⟨4542590000,20542,391122⟩ 1158446800 1134108917 tariff5)
              (.offset 5295519702
                (.leaf ⟨4938451502,5295519702,15247,17467,74000,80000,67567109796,347437674032,
                    1128035306,1202288018,40181377,0,1500000⟩ (.smooth 3 94 110307739 23670524
                        102769)
                    ⟨4542590000,20542,391122⟩ 1158446800 1134108917 tariff5)
                (.leaf ⟨5295519702,5652587901,13819,16039,74000,80000,55148593869,287085002687,
                    1128035306,1202288018,37434307,0,1500000⟩ (.smooth 3 105 110307739 16802849
                        102769)
                    ⟨4542590000,20542,391122⟩ 1158446800 1134108917 tariff5)))
            (.leaf ⟨4892243697,5575587701,14127,17500,68000,80000,40938018478,348953561536,
                1128035306,1286022590,60529163,0,1500000⟩ (.smooth 4 92 125506739 34019046 170284)
                ⟨4592590000,15868,260734⟩ 1122198028 1103650278 tariff5)))
        (.source 68000
          (.leaf ⟨4960546596,5712402354,14058,17500,63808,68000,31986356783,134824056144,
              1286019433,1351069835,67507082,0,1500000⟩ (.smooth 4 94 137913562 39728955 242698)
              ⟨4652405000,11863,225436⟩ 1093167856 1078540596 tariff1)
          (.risk 265000000
            (.leaf ⟨5005965234,5712402354,14058,17500,68000,80000,40571074128,348953561536,
                1128035306,1286022590,47105315,0,1500000⟩ (.smooth 3 96 125506739 30267276 170284)
                ⟨4652405000,12194,235414⟩ 1095595714 1080841321 tariff5)
            (.leaf ⟨4960546596,5636642786,14361,17500,68000,80000,42203293287,348953561536,
                1128035306,1286022590,59757822,0,1500000⟩ (.smooth 4 94 125506739 32090692 170284)
                ⟨4702405000,9368,156050⟩ 1073325682 1062146104 tariff5))))
      (.distance 7227050782
        (.risk 265000000
          (.source 86000
            (.offset 5295519702
              (.leaf ⟨4938451502,5295519702,15247,17467,80000,86000,96690901439,562317030274,
                  1061840066,1128035976,34132479,0,1500000⟩ (.smooth 3 94 97571678 17485389 62182)
                  ⟨4535413000,21699,410967⟩ 1164305217 1137711772 tariff103)
              (.risk 240000000
                (.leaf ⟨5295519702,5652587901,13819,16039,80000,86000,77443244637,455757560275,
                    1061840066,1128035976,26398017,0,1500000⟩ (.smooth 2 105 97571678 12175164
                        62182)
                    ⟨4517590000,22436,449907⟩ 1173632089 1146132640 tariff17)
                (.leaf ⟨5295519702,5618365590,13956,16039,80000,86000,79128475413,455757560275,
                    1061840066,1128035976,32008389,0,1500000⟩ (.smooth 3 105 97571678 12175164
                        62182)
                    ⟨4567590000,18362,327820⟩ 1141364485 1120004052 tariff5)))
            (.offset 5295519702
              (.leaf ⟨4938451502,5295519702,15247,17467,86000,92000,138597946939,913303881962,
                  1002531179,1061840542,29303549,0,1500000⟩ (.smooth 3 94 86817459 12934964 37718)
                  ⟨4535413000,21699,410967⟩ 1164305217 1137711772 tariff85)
              (.risk 240000000
                (.distance 7167236328
                  (.source 89000
                    (.leaf ⟨5295519702,5622680674,13938,15800,86000,89000,111123539958,553916943313,
                        1031389458,1061840542,22670998,0,1500000⟩ (.smooth 2 105 86817459
                            8833596 37718)
                        ⟨4498151000,25487,497143⟩ 1187260735 1171844868 tariff17)
                    (.leaf ⟨5295519702,5622680674,13938,15800,89000,92000,131936906032,698152027516,
                        1002531179,1031389893,21094522,0,1500000⟩ (.smooth 2 105 82063295
                            7527984 29403)
                        ⟨4486188000,26151,486689⟩ 1185684470 1168179642 tariff84))
                  (.leaf ⟨5295519702,5652587901,14058,16039,86000,92000,113418071776,725856946666,
                      1002531179,1061840542,22670998,0,1500000⟩ (.smooth 2 105 86817459 8833596
                          37718)
                      ⟨4516095000,22750,456238⟩ 1162933184 1147307517 tariff60))
                (.leaf ⟨5295519702,5618365590,13956,16039,86000,92000,111465004208,725856946666,
                    1002531179,1061840542,27663002,0,1500000⟩ (.smooth 3 105 86817459 8833596 37718)
                    ⟨4567590000,18362,327820⟩ 1141364485 1120004052 tariff21))))
          (.leaf ⟨4892243697,5575587701,14127,17500,80000,92000,81277826815,918113095929,
              1002531179,1128035976,43874018,0,1500000⟩ (.smooth 4 92 97571678 18665963 62182)
              ⟨4592590000,15868,260734⟩ 1122198028 1103650278 tariff21))
        (.risk 265000000
          (.source 86000
            (.leaf ⟨5005965234,5712402354,14058,17500,80000,86000,80404352809,565022126970,
                1061840066,1128035976,33689157,0,1500000⟩ (.smooth 3 96 97571678 16377085 62182)
                ⟨4603479000,15366,298549⟩ 1113335719 1091103747 tariff42)
            (.offset 5359183794
              (.leaf ⟨5005965234,5359183794,15471,17500,86000,92000,143874955152,918113095929,
                  1002531179,1061840542,28958540,0,1500000⟩ (.smooth 3 96 86817459 12072442 37718)
                  ⟨4620227000,13734,273299⟩ 1106166058 1088036046 tariff6)
              (.risk 240000000
                (.leaf ⟨5359183794,5712402354,14058,16263,86000,92000,113418071776,752728200809,
                    1002531179,1061840542,22432710,0,1500000⟩ (.smooth 2 107 86817459 8237877 37718)
                    ⟨4620227000,14073,283893⟩ 1108638224 1090357909 tariff21)
                (.leaf ⟨5359183794,5678731435,14193,16263,86000,92000,116050898371,752728200809,
                    1002531179,1061840542,27424714,0,1500000⟩ (.smooth 3 107 86817459 8237877 37718)
                    ⟨4652405000,11580,217158⟩ 1091086348 1076580550 tariff6))))
          (.leaf ⟨4960546596,5636642786,14361,17500,80000,92000,84303456311,918113095929,
              1002531179,1128035976,43401788,0,1500000⟩ (.smooth 4 94 97571678 17485389 62182)
              ⟨4702405000,9368,156050⟩ 1073325682 1062146104 tariff6))))

private theorem partearlyH52 : Safe fineEarly ⟨220000000,290000000,3375000000,6750000000,
    7107421875,7346679688,60500,92000⟩ :=
    verified cellsearlyH52 (by decide +kernel)

private def cellsearlyH53 : Cover 7900 :=
    (.source 80000
      (.distance 7227050782
        (.leaf ⟨4781292111,5532809812,14298,17500,64048,80000,33387349754,348953561536,
            1128035306,1347186126,99443918,0,1500000⟩ (.smooth 7 89 137158264 45139815 237816)
            ⟨4593665000,15789,229273⟩ 1114281880 1092989140 tariff5)
        (.leaf ⟨4852050782,5594554137,14529,17500,64279,80000,34796527344,348953561536,
            1128035306,1343467037,97918912,0,1500000⟩ (.smooth 7 91 136436703 42195667 233211)
            ⟨4727405000,7865,119039⟩ 1061672323 1052091220 tariff5))
      (.distance 7227050782
        (.risk 315000000
          (.leaf ⟨4846022943,5532809812,14298,17500,80000,92000,83479134584,918113095929,
              1002531179,1128035976,48085109,0,1500000⟩ (.smooth 5 91 97571678 19284754 62182)
              ⟨4617590000,13788,209468⟩ 1106162869 1090046573 tariff6)
          (.leaf ⟨4781292111,5490031923,14469,17500,80000,92000,85733489854,918113095929,
              1002531179,1128035976,70641648,0,1500000⟩ (.smooth 7 89 97571678 20582296 62182)
              ⟨4642590000,11935,167524⟩ 1091897766 1077926183 tariff6))
        (.leaf ⟨4852050782,5594554137,14529,17500,80000,92000,86537269255,918113095929,
            1002531179,1128035976,70122631,0,1500000⟩ (.smooth 7 91 97571678 19284754 62182)
            ⟨4727405000,7865,119039⟩ 1061672323 1052091220 tariff6)))

private theorem partearlyH53 : Safe fineEarly ⟨290000000,350000000,3375000000,6750000000,
    7107421875,7346679688,60500,92000⟩ :=
    verified cellsearlyH53 (by decide +kernel)

private def cellsearlyH54 : Cover 7900 :=
    (.risk 290000000
      (.source 80000
        (.leaf ⟨5028543801,5832031260,14058,17500,63808,80000,31986356783,348953561536,
            1128035306,1351069835,66640341,0,1500000⟩ (.smooth 4 96 137913562 37562102 242698)
            ⟨4826099000,4966,97612⟩ 1042941024 1030626763 tariff5)
        (.distance 7466308594
          (.risk 265000000
            (.source 86000
              (.leaf ⟨5073199854,5772216807,14297,17500,80000,86000,83466108309,565022126970,
                  1061840066,1128035976,33273036,0,1500000⟩ (.smooth 3 98 97571678 15336783 62182)
                  ⟨4737219000,7611,154438⟩ 1060952948 1051035234 tariff5)
              (.leaf ⟨5073199854,5772216807,14297,17500,86000,92000,118116940229,918113095929,
                  1002531179,1061840542,28635873,0,1500000⟩ (.smooth 3 98 86817459 11265774 37718)
                  ⟨4737219000,7611,154438⟩ 1060952948 1051035234 tariff21))
            (.leaf ⟨5028543801,5697658526,14596,17500,80000,92000,87442761980,918113095929,
                1002531179,1128035976,42958467,0,1500000⟩ (.smooth 4 96 97571678 16377085 62182)
                ⟨4787219000,5824,101863⟩ 1046558705 1039077599 tariff6))
          (.leaf ⟨5096250462,5832031260,14537,17500,80000,92000,86644946200,918113095929,
              1002531179,1128035976,42343979,0,1500000⟩ (.smooth 4 99 97571678 14840866 62182)
              ⟨4872034000,4011,78388⟩ 1032519366 1027363249 tariff6)))
      (.source 80000
        (.leaf ⟨4971679688,5717862045,14515,17500,64265,80000,34709375221,348953561536,
            1128035306,1343691908,96155990,0,1500000⟩ (.smooth 7 95 136480284 37735920 233487)
            ⟨4901099000,3250,50828⟩ 1028048367 1020087806 tariff5)
        (.leaf ⟨4971679688,5717862045,14515,17500,80000,92000,86349121820,918113095929,
            1002531179,1128035976,69177720,0,1500000⟩ (.smooth 7 95 97571678 16922476 62182)
            ⟨4901099000,3250,50828⟩ 1028048367 1020087806 tariff6)))

private theorem partearlyH54 : Safe fineEarly ⟨220000000,350000000,3375000000,6750000000,
    7346679688,7585937500,60500,92000⟩ :=
    verified cellsearlyH54 (by decide +kernel)

private def cellsearlyH55 : Cover 7900 :=
    (.distance 7346679688
      (.risk 400000000
        (.source 80000
          (.leaf ⟨4732421875,5493541379,14455,17500,64205,80000,34338446564,348953561536,
              1128035306,1344656414,29285192,327055418,1500000⟩ (.cone 16045 1378980477 4398216)
              ⟨4756470000,6814,86008⟩ 1056442932 1041279421 tariff5)
          (.offset 5112981627
            (.leaf ⟨4732421875,5112981627,15977,17500,80000,92000,108089661090,918113095929,
                1002531179,1128035976,22669231,274367693,1500000⟩ (.cone 16045 1378980477 1789867)
                ⟨4756470000,6814,86008⟩ 1056442932 1041279421 tariff6)
            (.leaf ⟨5112981627,5493541379,14455,17248,80000,92000,85546902464,881963184095,
                1002531179,1128035976,17747616,257920828,1500000⟩ (.cone 17114 1260592953 1343192)
                ⟨4756470000,6814,86008⟩ 1056442932 1041279421 tariff21)))
        (.leaf ⟨4732421875,5409364080,14792,17500,64542,92000,36477043573,918113095929,
            1002531179,1339255250,35671952,308538876,1500000⟩ (.cone 16654 1608215095 3742299)
            ⟨4758618000,6120,58035⟩ 1046028831 1027080980 tariff21))
      (.leaf ⟨4971679688,5620002718,14906,17500,64656,92000,37231699713,918113095929,
          1002531179,1337437008,29423361,301762470,1500000⟩ (.cone 16709 1460405619 3669587)
          ⟨4976099000,2090,26042⟩ 1018016329 1012936430 tariff6))

private theorem partearlyH55 : Safe fineEarly ⟨350000000,500000000,3375000000,6750000000,
    7107421875,7585937500,60500,92000⟩ :=
    verified cellsearlyH55 (by decide +kernel)

private def cellsearlyH56 : Cover 7900 :=
    (.distance 7107421875
      (.risk 700000000
        (.risk 600000000
          (.distance 6868164062
            (.leaf ⟨4253906250,4969278381,14638,17500,64388,92000,35482956099,918113095929,
                1002531179,1341718570,58093043,308175754,1500000⟩ (.cone 16708 2099838504 3729200)
                ⟨4467212000,26157,214601⟩ 1200082525 1150664000 tariff17)
            (.leaf ⟨4493164062,5105684565,15049,17500,64799,92000,38201538771,918113095929,
                1002531179,1335162527,50362912,297875508,1500000⟩ (.cone 17242 1989119624 3209979)
                ⟨4661841000,9999,86749⟩ 1079740829 1059029385 tariff6))
          (.leaf ⟨4253906250,4931724250,14788,17500,64538,92000,36450857336,918113095929,
              1002531179,1339319129,68234945,289147118,1500000⟩ (.cone 17861 2378058062 2818014)
              ⟨4644971000,10414,76240⟩ 1088251280 1048395121 tariff5))
        (.leaf ⟨4253906250,4757763935,15484,17500,65234,92000,41318080722,918113095929,
            1002531179,1328286429,76602392,272960642,1500000⟩ (.cone 18944 2612313369 2083077)
            ⟨4694971000,7946,51066⟩ 1067170460 1037231802 tariff5))
      (.leaf ⟨4732421875,5375354400,14928,17500,64678,92000,37379209365,918113095929,
          1002531179,1337086633,53391450,273983215,1500000⟩ (.cone 17810 2147755304 2827679)
          ⟨5034229000,1446,12297⟩ 1013262942 1006920473 tariff5))

private theorem partearlyH56 : Safe fineEarly ⟨500000000,780000000,3375000000,6750000000,
    6628906250,7585937500,60500,92000⟩ :=
    verified cellsearlyH56 (by decide +kernel)

private def cellsearlyH57 : Cover 7900 :=
    (.distance 8542968750
      (.risk 500000000
        (.distance 8064453125
          (.risk 350000000
            (.distance 7825195312
              (.risk 290000000
                (.leaf ⟨5210937500,5951660166,14537,17500,64287,92000,34846431403,918113095929,
                    1002531179,1343338569,63413728,0,1500000⟩ (.smooth 4 102 136411808 30918190
                        233053)
                    ⟨5045728000,1607,32497⟩ 1014345159 1010191095 tariff6)
                (.leaf ⟨5210937500,5840947205,14979,17500,64729,92000,37723524950,918113095929,
                    1002531179,1336275036,92450774,0,1500000⟩ (.smooth 7 102 135046127 30198419
                        224496)
                    ⟨5120728000,1035,16638⟩ 1009219186 1006577697 tariff6))
              (.leaf ⟨5450195312,6071289073,15015,17500,64765,92000,37968572280,918113095929,
                  1002531179,1335702679,89900196,0,1500000⟩ (.smooth 7 110 134935733 23954774
                      223813)
                  ⟨5265356000,460,9224⟩ 1004262379 1002967879 tariff6))
            (.leaf ⟨5210937500,5871720831,14856,17500,64606,92000,36898715233,918113095929,
                1002531179,1338233934,25480706,291177726,1500000⟩ (.cone 17400 1384997620 3129007)
                ⟨5323486000,312,4153⟩ 1003098184 1001501929 tariff5))
          (.leaf ⟨5689453125,6310546885,15015,17500,64765,92000,37968572280,918113095929,
              1002531179,1335702679,16642049,278743233,1500000⟩ (.cone 17424 1102421702 3081408)
              ⟨5662744000,44,812⟩ 1000469769 1000211070 tariff5))
        (.leaf ⟨5210937500,5904565916,14725,17500,64475,92000,36041012274,918113095929,
            1002531179,1340325950,41727359,259584872,1500000⟩ (.cone 19041 1952406342 2136994)
            ⟨5679004000,31,318⟩ 1000350116 999962848 tariff5))
      (.risk 500000000
        (.leaf ⟨6167968750,6750000000,15171,17500,64921,92000,39049893787,918113095929,
            1002531179,1333227578,12418065,257911143,1500000⟩ (.cone 19067 1001360365 2063531)
            ⟨6157520000,1,1⟩ 999972968 999223981 tariff5)
        (.leaf ⟨6167968750,6423646524,16477,17500,66227,92000,49476268035,918113095929,
            1002531179,1312827571,25273555,226074335,1500000⟩ (.cone 21799 1639092770 968475)
            ⟨3000000000,0,1⟩ 1000000000 1000000000 tariff1)))

private theorem partearlyH57 : Safe fineEarly ⟨220000000,780000000,3375000000,6750000000,
    7585937500,9500000000,60500,92000⟩ :=
    verified cellsearlyH57 (by decide +kernel)

private theorem earlyH : Safe fineEarly ⟨220000000,780000000,3375000000,6750000000,5671875000,
    9500000000,60500,92000⟩ :=
    (distance_split 7585937500 (distance_split 6628906250 (risk_split 500000000 (distance_split
    6150390625 (risk_split 350000000 (distance_split 5911132812 partearlyH0 (source_split 80000
    (risk_split 290000000 (source_split 68000 partearlyH1 partearlyH2) partearlyH3)
    partearlyH4)) (distance_split 5911132812 partearlyH5 (risk_split 400000000 partearlyH6
    partearlyH7))) (risk_split 350000000 (distance_split 6389648438 (source_split 80000
    (risk_split 290000000 (source_split 68000 (distance_split 6270019532 partearlyH8
    partearlyH9) (distance_split 6270019532 partearlyH10 partearlyH11)) partearlyH12)
    partearlyH13) (source_split 80000 (risk_split 290000000 (source_split 68000 (distance_split
    6509277344 partearlyH14 partearlyH15) (distance_split 6509277344 partearlyH16 (risk_split
    265000000 (source_split 74000 partearlyH17 partearlyH18) partearlyH19))) partearlyH20)
    (risk_split 290000000 partearlyH21 partearlyH22))) (distance_split 6389648438 (risk_split
    400000000 (source_split 80000 (offset_split 4539416877 partearlyH23 partearlyH24)
    partearlyH25) partearlyH26) (risk_split 400000000 (source_split 80000 (offset_split
    4679520100 partearlyH27 partearlyH28) partearlyH29) partearlyH30)))) partearlyH31)
    (risk_split 500000000 (distance_split 7107421875 (risk_split 350000000 (distance_split
    6868164062 (source_split 80000 (risk_split 290000000 (source_split 68000 partearlyH32
    (distance_split 6748535156 (risk_split 265000000 (source_split 74000 partearlyH33
    partearlyH34) partearlyH35) partearlyH36)) partearlyH37) (risk_split 290000000
    (distance_split 6748535156 partearlyH38 (risk_split 265000000 (source_split 86000
    partearlyH39 partearlyH40) partearlyH41)) partearlyH42)) (source_split 80000 (risk_split
    290000000 (source_split 68000 partearlyH43 partearlyH44) partearlyH45) (risk_split 290000000
    (distance_split 6987792968 partearlyH46 partearlyH47) partearlyH48))) (distance_split
    6868164062 (risk_split 400000000 partearlyH49 partearlyH50) partearlyH51)) (risk_split
    350000000 (distance_split 7346679688 (risk_split 290000000 partearlyH52 partearlyH53)
    partearlyH54) partearlyH55)) partearlyH56)) partearlyH57)

private def cellslateH0 : Cover 7900 :=
    (.distance 5931640625
      (.risk 400000000
        (.distance 5676757812
          (.leaf ⟨3615655194,4703675932,10872,16557,92000,118287,87989241443,6443603610523,
              802814542,1002531597,39687640,295819031,1500000⟩ (.cone 12656 1773347861 2466414)
              ⟨3419263000,2092706,17546820⟩ 14368489799 12056363851 tariff6)
          (.source 110000
            (.leaf ⟨3787437772,4838486983,11353,16890,92000,110000,96489381287,3541417827774,
                857051348,1002531597,35072659,288566310,4500000⟩ (.cone 13018 1686743252 2222626)
                ⟨3621704000,987856,8821953⟩ 7661239232 6431908746 tariff1)
            (.leaf ⟨3787437772,4838486983,11353,16890,110000,118620,244428366647,7130528871782,
                800772072,857051790,29037519,246691749,1500000⟩ (.cone 13018 1686743252 952983)
                ⟨3521216000,1501144,15685723⟩ 10787918390 8556070499 tariff6)))
        (.distance 5676757812
          (.leaf ⟨3369987001,4486469076,11741,17540,92000,119270,103892390048,8696219697150,
              796813796,1002531597,58603780,275397237,1500000⟩ (.cone 13722 2270324027 1813796)
              ⟨3393774000,2223378,17447062⟩ 14777303974 11794659061 tariff34)
          (.source 110000
            (.leaf ⟨3553349978,4630492183,12185,17826,92000,110000,113006400953,4276728849784,
                857051348,1002531597,52048906,269990864,4500000⟩ (.cone 14030 2159855666 1658864)
                ⟨3596216000,1056438,8823140⟩ 7900045607 6309752024 tariff1)
            (.leaf ⟨3553349978,4630492183,12185,17826,110000,119556,296427484056,9493000834608,
                795084004,857051790,43760989,230811831,1500000⟩ (.cone 14030 2159855666 681718)
                ⟨3596216000,1056438,8823140⟩ 7900045607 6309752024 tariff6))))
      (.risk 400000000
        (.distance 6186523438
          (.source 110000
            (.offset 4463914457
              (.leaf ⟨3955130561,4463914457,13870,17239,92000,110000,154746645976,3800437919576,
                  857051348,1002531597,31109322,281344450,4500000⟩ (.cone 13397 1608229582 1992523)
                  ⟨3723657000,687679,7675239⟩ 5720181671 4572808495 tariff1)
              (.leaf ⟨4463914457,4972698353,11835,15203,92000,110000,105763221198,2507306230425,
                  857051348,1002531597,21777246,259320831,4500000⟩ (.cone 14672 1402074996 1376182)
                  ⟨3824146000,442164,4211865⟩ 4142977337 3524895004 tariff32))
            (.leaf ⟨3955130561,4972698353,11835,17239,110000,118969,273385510238,7931472804292,
                798642113,857051790,25733902,240517870,1500000⟩ (.cone 13397 1608229582 840862)
                ⟨3824146000,442164,4211865⟩ 4142977337 3524895004 tariff6))
          (.source 110000
            (.offset 4612820635
              (.leaf ⟨4119260895,4612820635,14294,17602,92000,110000,167288808928,4088707300578,
                  857051348,1002531597,27692328,274216137,4500000⟩ (.cone 13788 1536729633 1779455)
                  ⟨3976587000,249069,2998331⟩ 2855412773 2476428925 tariff5)
              (.risk 350000000
                (.leaf ⟨4612820635,5106380375,12320,15627,92000,110000,115920723933,2736390427588,
                    857051348,1002531597,58614107,0,4500000⟩ (.smooth 7 83 77671225 14243348 22935)
                    ⟨3926099000,310297,3791837⟩ 3229858629 2666844077 tariff8)
                (.distance 6313964844
                  (.leaf ⟨4612820635,4941824476,12978,15118,92000,110000,131146416418,2463614896849,
                      857051348,1002531597,21073707,248587885,4500000⟩ (.cone 15724 1420085472
                          1011188)
                      ⟨3909680000,327123,3410641⟩ 3182151309 2885724532 tariff1)
                  (.leaf ⟨4612820635,5010514587,13213,15627,92000,110000,137017822513,2736390427588,
                      857051348,1002531597,21073707,248587885,4500000⟩ (.cone 15724 1420085472
                          1011188)
                      ⟨3998401000,218054,2388406⟩ 2491385898 2276790314 tariff8))))
            (.offset 4612820635
              (.leaf ⟨4119260895,4612820635,14294,17602,110000,119332,479508062233,8862918744333,
                  796438200,857051790,22892778,234423964,1500000⟩ (.cone 13788 1536729633 738734)
                  ⟨3926099000,298574,3564686⟩ 3154760997 2596704383 tariff6)
              (.risk 350000000
                (.leaf ⟨4612820635,5106380375,12320,15627,110000,117357,305799516560,4862771145804,
                    808571877,857051790,45671812,0,1500000⟩ (.smooth 7 83 57243408 6189904 5231)
                    ⟨3926099000,310297,3791837⟩ 3229858629 2666844077 tariff6)
                (.leaf ⟨4612820635,5010514587,12704,15627,110000,117357,334023826817,4862771145804,
                    808571877,857051790,17539680,212514690,1500000⟩ (.cone 15724 1420085472 387031)
                    ⟨3976099000,247059,2630056⟩ 2772190309 2329882180 tariff34)))))
        (.distance 6186523438
          (.source 110000
            (.leaf ⟨3731572986,4773166007,12633,18133,92000,110000,122946978221,4547660640482,
                857051348,1002531597,46388903,264435127,4500000⟩ (.cone 14358 2059646476 1508031)
                ⟨3823657000,452309,3905120⟩ 4086921890 3364332771 tariff8)
            (.leaf ⟨3731572986,4773166007,12633,18133,110000,119863,328625165547,10432014169296,
                793235153,857051790,38980814,226062300,1500000⟩ (.cone 14358 2059646476 611264)
                ⟨3823657000,452309,3905120⟩ 4086921890 3364332771 tariff6))
          (.source 110000
            (.offset 4409984852
              (.leaf ⟨3905320904,4409984852,15106,18457,92000,110000,193966573088,4851051354577,
                  857051348,1002531597,41481517,258807278,1500000⟩ (.cone 14705 1968339864 1362995)
                  ⟨4026099000,192890,1776447⟩ 2383389992 2038627230 tariff6)
              (.risk 450000000
                (.leaf ⟨4409984852,4914648799,13087,16439,92000,110000,133840208900,3231274788496,
                    857051348,1002531597,27916168,246839679,4500000⟩ (.cone 15841 1651483723 976961)
                    ⟨4001099000,209810,2029427⟩ 2511210390 2124637270 tariff20)
                (.leaf ⟨4409984852,4818783011,13470,16439,92000,110000,143716412176,3231274788496,
                    857051348,1002531597,31755215,237987211,4500000⟩ (.cone 16458 1802559152 814307)
                    ⟨4051099000,170559,1464456⟩ 2222789596 1918783452 tariff5)))
            (.leaf ⟨3905320904,4914648799,13087,18457,110000,120187,364632009539,11526810282330,
                791292867,857051790,34842766,221251122,1500000⟩ (.cone 14705 1968339864 544490)
                ⟨4026099000,192890,1776447⟩ 2383389992 2038627230 tariff6)))))

private theorem partlateH0 : Safe fineLate ⟨300000000,500000000,2750000000,6750000000,
    5421875000,6441406250,92000,121000⟩ :=
    verified cellslateH0 (by decide +kernel)

private def cellslateH1 : Cover 7900 :=
    (.risk 700000000
      (.distance 5931640625
        (.risk 600000000
          (.distance 5676757812
            (.leaf ⟨3123831041,4269262221,12610,18525,92000,120255,122417568031,11771165775088,
                790886377,1002531597,80252703,257670010,1500000⟩ (.cone 14776 2766926753 1335038)
                ⟨3468774000,1636938,10610458⟩ 11117767717 8967960054 tariff6)
            (.leaf ⟨3318840310,4422497383,13017,18764,92000,120494,132104438808,12672968827602,
                789460868,1002531597,71586372,253709224,1500000⟩ (.cone 15031 2632658110 1239156)
                ⟨3671216000,766842,5279141⟩ 5994485801 4865592240 tariff6))
          (.leaf ⟨2877184397,4214502583,12829,19000,92000,120730,127545107159,13633082763558,
              788058054,1002531597,104135147,242123119,1500000⟩ (.cone 15821 3263401608 982731)
              ⟨3676611000,746067,4230406⟩ 6013907419 4106486605 tariff34))
        (.risk 600000000
          (.distance 6186523438
            (.leaf ⟨3507648034,4573633661,13432,19000,92000,120730,142707255738,13633082763558,
                788058054,1002531597,64062540,249481683,1500000⟩ (.cone 15311 2510809704 1141588)
                ⟨3873657000,340555,2493671⟩ 3333792978 2772992362 tariff106)
            (.source 110000
              (.leaf ⟨3691059007,4722917223,13854,19000,92000,110000,154290827697,5402549156994,
                  857051348,1002531597,57506474,245069552,4500000⟩ (.cone 15614 2399745384 1044429)
                  ⟨4101099000,135855,1028026⟩ 1971146880 1734087054 tariff17)
              (.leaf ⟨3691059007,4722917223,13854,19000,110000,120730,434132205091,13633082763558,
                  788058054,857051790,48671757,209506911,1500000⟩ (.cone 15614 2399745384 401606)
                  ⟨4101099000,135855,1028026⟩ 1971146880 1734087054 tariff6)))
          (.distance 6186523438
            (.leaf ⟨3283353888,4374101315,14230,19000,92000,120730,165337353481,13633082763558,
                788058054,1002531597,83742963,236154710,1500000⟩ (.cone 16257 2961878403 864162)
                ⟨3948657000,248923,1531301⟩ 2695686597 2303808885 tariff6)
            (.leaf ⟨3476473747,4531185647,14621,19000,92000,120730,177595807687,13633082763558,
                788058054,1002531597,75426211,232738315,1500000⟩ (.cone 16516 2831074828 800449)
                ⟨4151099000,103455,676501⟩ 1740264053 1558492477 tariff6))))
      (.distance 5931640625
        (.risk 800000000
          (.leaf ⟨2750000000,4006507782,13661,19000,92000,120730,148889381584,13633082763558,
              788058054,1002531597,122479348,227393406,1500000⟩ (.cone 16937 3658798022 706519)
              ⟨3726611000,591437,2948964⟩ 4973448280 3471655897 tariff6)
          (.leaf ⟨2750000000,3798512982,14493,19000,92000,120730,173493359650,13633082763558,
              788058054,1002531597,133001496,214044712,1500000⟩ (.cone 18075 3933748499 503151)
              ⟨3776611000,473925,2100497⟩ 4175632493 2995008386 tariff6))
        (.risk 800000000
          (.distance 6186523438
            (.leaf ⟨3181640625,4174568968,15028,19000,92000,120730,191243078334,13633082763558,
                788058054,1002531597,98855624,222667864,1500000⟩ (.cone 17325 3320722595 629514)
                ⟨3998657000,194717,1051281⟩ 2325109908 2020896979 tariff6)
            (.leaf ⟨3436523438,4339454072,15388,19000,92000,120730,204114515946,13633082763558,
                788058054,1002531597,86955002,219090857,1500000⟩ (.cone 17629 3139348019 574952)
                ⟨4201099000,80114,459125⟩ 1572574824 1433004045 tariff6))
          (.leaf ⟨3181640625,4147722496,15135,19000,92000,120730,194988250739,13633082763558,
              788058054,1002531597,108784486,210089526,1500000⟩ (.cone 18439 3590285042 451094)
              ⟨4181494000,86323,428770⟩ 1645220801 1376229326 tariff35))))

private theorem partlateH1 : Safe fineLate ⟨500000000,900000000,2750000000,6750000000,
    5421875000,6441406250,92000,121000⟩ :=
    verified cellslateH1 (by decide +kernel)

private def cellslateH2 : Cover 7900 :=
    (.source 110000
      (.offset 4759930873
        (.risk 350000000
          (.leaf ⟨4382723262,4759930873,14725,17567,92000,110000,180994803710,4060041201209,
              857051348,1002531597,60231751,0,4500000⟩ (.smooth 7 76 77671225 18287458 22935)
              ⟨4128540000,127962,1675155⟩ 1965692747 1705793778 tariff17)
          (.distance 6568847656
            (.leaf ⟨4280268947,4759930873,14725,17467,92000,110000,180994803710,3979176670927,
                857051348,1002531597,26345032,262041549,4500000⟩ (.cone 14877 1545580824 1296227)
                ⟨4112122000,135980,1515978⟩ 1948796730 1811025419 tariff5)
            (.leaf ⟨4359720193,4759930873,15235,17659,92000,110000,198549492159,4135800100104,
                857051348,1002531597,24963369,258802693,4500000⟩ (.cone 15073 1514009197 1224020)
                ⟨4225842000,83525,947874⟩ 1594328523 1507213262 tariff17)))
        (.risk 350000000
          (.distance 6568847656
            (.leaf ⟨4759930873,5173041910,13073,15549,92000,110000,133491377544,2692817534091,
                857051348,1002531597,57677358,0,4500000⟩ (.smooth 7 88 77671225 11901477 22935)
                ⟨4062122000,171910,2202144⟩ 2201340435 2024665068 tariff20)
            (.source 101000
              (.leaf ⟨4759930873,5239592799,13317,16058,92000,101000,139692988819,1471538415769,
                  924412653,1002531597,57677358,0,4500000⟩ (.smooth 7 88 77671225 11901477 22935)
                  ⟨4175842000,106173,1384949⟩ 1756673474 1644320618 tariff47)
              (.leaf ⟨4759930873,5239592799,13317,16058,101000,110000,231426797204,2989400061156,
                  857051348,924413065,50615940,0,4500000⟩ (.smooth 7 88 66343121 7730086 10923)
                  ⟨4175842000,106173,1384949⟩ 1756673474 1644320618 tariff5)))
          (.distance 6568847656
            (.source 101000
              (.leaf ⟨4759930873,5079014143,13449,15549,92000,101000,143157908175,1339948555979,
                  924412653,1002531597,19130038,242759254,4500000⟩ (.cone 16120 1369805005 899832)
                  ⟨4112122000,135980,1515978⟩ 1948796730 1811025419 tariff20)
              (.leaf ⟨4759930873,5079014143,13449,15549,101000,110000,237821282370,2692817534091,
                  857051348,924413065,17360665,223843145,4500000⟩ (.cone 16120 1369805005 550200)
                  ⟨4112122000,135980,1515978⟩ 1948796730 1811025419 tariff5))
            (.source 101000
              (.risk 375000000
                (.offset 4953632385
                  (.leaf ⟨4759930873,4953632385,14460,16058,92000,101000,172449981519,1471538415769,
                      924412653,1002531597,18209453,245243362,4500000⟩ (.cone 16120 1327974266
                          899832)
                      ⟨4225842000,85021,974925⟩ 1604286528 1516749941 tariff5)
                  (.leaf ⟨4953632385,5147333897,13686,15284,92000,101000,149579061285,1275854424077,
                      924412653,1002531597,16039320,237504760,4500000⟩ (.cone 16658 1267468688
                          767483)
                      ⟨4225842000,85021,974925⟩ 1604286528 1516749941 tariff5))
                (.leaf ⟨4759930873,5101204447,13870,16058,92000,101000,154746645976,1471538415769,
                    924412653,1002531597,19809748,240781999,4500000⟩ (.cone 16426 1403717578 822052)
                    ⟨4225842000,80092,887879⟩ 1571390835 1485395971 tariff17))
              (.leaf ⟨4759930873,5147333897,13686,16058,101000,110000,249720929709,2989400061156,
                  857051348,924413065,17360665,223843145,4500000⟩ (.cone 16120 1369805005 550200)
                  ⟨4225842000,83525,947874⟩ 1594328523 1507213262 tariff59)))))
      (.offset 4759930873
        (.leaf ⟨4280268947,4759930873,14725,17977,110000,119707,528302217618,9943512467444,
            794173585,857051790,20438389,228448667,1500000⟩ (.cone 14192 1471347567 645980)
            ⟨4153540000,116402,1440447⟩ 1875311596 1644566566 tariff6)
        (.risk 350000000
          (.distance 6568847656
            (.leaf ⟨4759930873,5173041910,13073,15549,110000,117279,363467674717,4749767607807,
                809058331,857051790,45209996,0,1500000⟩ (.smooth 7 88 57243408 5035365 5231)
                ⟨4062122000,171910,2202144⟩ 2201340435 2024665068 tariff6)
            (.leaf ⟨4759930873,5239592799,13317,16058,110000,117788,384275810958,5538906538564,
                805893904,857051790,45209996,0,1500000⟩ (.smooth 7 88 57243408 5035365 5231)
                ⟨4175842000,106173,1384949⟩ 1756673474 1644320618 tariff34))
          (.distance 6568847656
            (.leaf ⟨4759930873,5079014143,13449,15549,110000,117279,395999992995,4749767607807,
                809058331,857051790,15924955,207531866,1500000⟩ (.cone 16120 1369805005 338727)
                ⟨4112122000,135980,1515978⟩ 1948796730 1811025419 tariff6)
            (.risk 375000000
              (.offset 4953632385
                (.leaf ⟨4759930873,4953632385,14460,16058,110000,117788,497770842549,5538906538564,
                    805893904,857051790,15137958,209655499,1500000⟩ (.cone 16120 1327974266 338727)
                    ⟨4225842000,85021,974925⟩ 1604286528 1516749941 tariff6)
                (.leaf ⟨4953632385,5147333897,13686,15284,110000,117014,417908883259,4385582505570,
                    810715250,857051790,13339600,203039865,1500000⟩ (.cone 16658 1267468688 282446)
                    ⟨4225842000,85021,974925⟩ 1604286528 1516749941 tariff34))
              (.leaf ⟨4759930873,5101204447,13870,16058,110000,117788,435708135204,5538906538564,
                  805893904,857051790,16539290,205841536,1500000⟩ (.cone 16426 1403717578 305493)
                  ⟨4225842000,80092,887879⟩ 1571390835 1485395971 tariff6))))))

private theorem partlateH2 : Safe fineLate ⟨300000000,400000000,2750000000,6750000000,
    6441406250,6696289062,92000,121000⟩ :=
    verified cellslateH2 (by decide +kernel)

private def cellslateH3 : Cover 7900 :=
    (.offset 4905455890
      (.risk 350000000
        (.distance 6823730468
          (.leaf ⟨4536932939,4905455890,15163,17460,92000,110000,195979408860,3973573298935,
              857051348,1002531597,59036947,0,4500000⟩ (.smooth 7 81 77671225 15300448 22935)
              ⟨4289563000,64593,858071⟩ 1469305673 1398931043 tariff17)
          (.leaf ⟨4613223869,4905455890,15673,17665,92000,110000,214866226180,4140786816519,
              857051348,1002531597,58614107,0,4500000⟩ (.smooth 7 83 77671225 14243348 22935)
              ⟨4403284000,38710,523757⟩ 1286634016 1243215602 tariff21))
        (.distance 6823730468
          (.source 101000
            (.leaf ⟨4438525070,4905455890,15163,17854,92000,101000,195979408860,2037929849569,
                924412653,1002531597,23672234,255602315,4500000⟩ (.cone 15271 1483707014 1155054)
                ⟨4339563000,50536,583849⟩ 1366584155 1312330374 tariff42)
            (.leaf ⟨4438525070,4905455890,15163,17854,101000,110000,337446844338,4300795348715,
                857051348,924413065,21482300,235685458,4500000⟩ (.cone 15271 1483707014 718908)
                ⟨4339563000,50536,583849⟩ 1366584155 1312330374 tariff21))
          (.source 101000
            (.leaf ⟨4516721149,4905455890,15673,18051,92000,101000,214866226180,2111053596493,
                924412653,1002531597,22464258,252442893,4500000⟩ (.cone 15472 1454599203 1088916)
                ⟨4428284000,31971,388685⟩ 1237528509 1200302093 tariff21)
            (.leaf ⟨4516721149,4905455890,15673,18051,101000,110000,373938330185,4473756226260,
                857051348,924413065,20385428,232772223,1500000⟩ (.cone 15472 1454599203 674901)
                ⟨4428284000,31971,388685⟩ 1237528509 1200302093 tariff6))))
      (.risk 350000000
        (.distance 6823730468
          (.source 101000
            (.leaf ⟨4905455890,5306039170,13560,15986,92000,101000,146132883716,1452222025567,
                924412653,1002531597,57037389,0,4500000⟩ (.smooth 7 92 77671225 10301553 22935)
                ⟨4327307000,51372,636954⟩ 1384425146 1331533388 tariff41)
            (.leaf ⟨4905455890,5306039170,13560,15986,101000,110000,243326599526,2945653239692,
                857051348,924413065,50171807,0,4500000⟩ (.smooth 7 92 66343121 6619753 10923)
                ⟨4289563000,64593,858071⟩ 1469305673 1398931043 tariff17))
          (.source 101000
            (.leaf ⟨4905455890,5372386709,13805,16496,92000,101000,152902589643,1594285489553,
                924412653,1002531597,57037389,0,4500000⟩ (.smooth 7 92 77671225 10301553 22935)
                ⟨4403284000,38710,523757⟩ 1286634016 1243215602 tariff42)
            (.risk 315000000
              (.leaf ⟨4905455890,5372386709,13805,16496,101000,110000,255904703049,3269008950774,
                  857051348,924413065,30866784,0,4500000⟩ (.smooth 5 92 66343121 6619753 10923)
                  ⟨4378284000,42320,602327⟩ 1314345343 1265324893 tariff21)
              (.leaf ⟨4905455890,5345712632,13912,16496,101000,110000,261587471115,3269008950774,
                  857051348,924413065,50171807,0,4500000⟩ (.smooth 7 92 66343121 6619753 10923)
                  ⟨4403284000,37624,500789⟩ 1279111510 1236056368 tariff21))))
        (.distance 6823730468
          (.source 101000
            (.risk 375000000
              (.distance 6760009765
                (.leaf ⟨4905455890,5181429491,14059,15731,92000,101000,160225979723,1385689132164,
                    924412653,1002531597,16549854,239408704,4500000⟩ (.cone 16522 1282076072 799028)
                    ⟨4293854000,61949,727237⟩ 1428654376 1394541700 tariff17)
                (.leaf ⟨4905455890,5215483811,14178,15986,92000,101000,163767302036,1452222025567,
                    924412653,1002531597,16549854,239408704,4500000⟩ (.cone 16522 1282076072 799028)
                    ⟨4350714000,48056,569237⟩ 1335642687 1308795847 tariff17))
              (.leaf ⟨4905455890,5170206131,14104,15986,92000,101000,161556732984,1452222025567,
                  924412653,1002531597,18045245,235252951,4500000⟩ (.cone 16821 1356049000 731271)
                  ⟨4339563000,48462,546922⟩ 1352458309 1298906465 tariff17))
            (.risk 375000000
              (.leaf ⟨4905455890,5215483811,13923,15986,101000,110000,262178353987,2945653239692,
                  857051348,924413065,15008751,220753674,4500000⟩ (.cone 16522 1282076072 484470)
                  ⟨4352307000,45579,528254⟩ 1340650121 1294173543 tariff42)
              (.leaf ⟨4905455890,5170206131,14104,15986,101000,110000,272082956490,2945653239692,
                  857051348,924413065,16406246,216921743,4500000⟩ (.cone 16821 1356049000 440620)
                  ⟨4339563000,48462,546922⟩ 1352458309 1298906465 tariff21)))
          (.source 101000
            (.risk 375000000
              (.offset 5094464506
                (.leaf ⟨4905455890,5094464506,14917,16496,92000,101000,187428157734,1594285489553,
                    924412653,1002531597,16549854,239408704,4500000⟩ (.cone 16522 1282076072 799028)
                    ⟨4428284000,32599,400449⟩ 1241902278 1204421233 tariff21)
                (.leaf ⟨5094464506,5283473122,14161,15740,92000,101000,163257010726,1387988273803,
                    924412653,1002531597,14649156,232023613,4500000⟩ (.cone 17060 1226352613 681165)
                    ⟨4428284000,32599,400449⟩ 1241902278 1204421233 tariff60))
              (.leaf ⟨4905455890,5239016328,14338,16496,92000,101000,168642751353,1594285489553,
                  924412653,1002531597,18045245,235252951,4500000⟩ (.cone 16821 1356049000 731271)
                  ⟨4453284000,28883,331880⟩ 1214078424 1181234052 tariff21))
            (.risk 375000000
              (.offset 5094464506
                (.leaf ⟨4905455890,5094464506,14917,16496,101000,110000,321065862796,3269008950774,
                    857051348,924413065,15008751,220753674,4500000⟩ (.cone 16522 1282076072 484470)
                    ⟨4428284000,32599,400449⟩ 1241902278 1204421233 tariff21)
                (.leaf ⟨5094464506,5283473122,14161,15740,101000,110000,275274156662,2800696521333,
                    857051348,924413065,13288747,213944039,4500000⟩ (.cone 17060 1226352613 408380)
                    ⟨4428284000,32599,400449⟩ 1241902278 1204421233 tariff21))
              (.leaf ⟨4905455890,5239016328,14338,16496,101000,110000,285409232950,3269008950774,
                  857051348,924413065,16406246,216921743,4500000⟩ (.cone 16821 1356049000 440620)
                  ⟨4453284000,28883,331880⟩ 1214078424 1181234052 tariff21))))))

private theorem partlateH3 : Safe fineLate ⟨300000000,400000000,2750000000,6750000000,
    6696289062,6951171875,92000,110000⟩ :=
    verified cellslateH3 (by decide +kernel)

private def cellslateH4 : Cover 7900 :=
    (.offset 4905455890
      (.risk 350000000
        (.leaf ⟨4536932939,4905455890,15163,17970,110000,119700,582701810385,9922150718139,
            794215756,857051790,45884234,0,1500000⟩ (.smooth 7 81 57243408 6720959 5231)
            ⟨4355981000,47226,641288⟩ 1370882060 1269182233 tariff6)
        (.distance 6823730468
          (.leaf ⟨4438525070,4905455890,15163,17854,110000,119584,582701810385,9574929512517,
              794915019,857051790,19701696,218511239,1500000⟩ (.cone 15271 1483707014 450588)
              ⟨4339563000,50536,583849⟩ 1366584155 1312330374 tariff6)
          (.leaf ⟨4516721149,4905455890,15673,18051,110000,119781,652749410269,10172243148475,
              793728185,857051790,18696182,215810289,1500000⟩ (.cone 15472 1454599203 421217)
              ⟨4428284000,31971,388685⟩ 1237528509 1200302093 tariff6)))
      (.risk 350000000
        (.distance 6823730468
          (.risk 315000000
            (.leaf ⟨4905455890,5306039170,13560,15986,110000,117716,406121512318,5419574822638,
                806340080,857051790,26393433,0,1500000⟩ (.smooth 5 92 57243408 4265952 5231)
                ⟨4264563000,70425,983947⟩ 1513269065 1434030570 tariff6)
            (.leaf ⟨4905455890,5278872562,13669,15986,110000,117716,416299748484,5419574822638,
                806340080,857051790,44902231,0,1500000⟩ (.smooth 7 92 57243408 4265952 5231)
                ⟨4289563000,62783,820468⟩ 1456999800 1387203802 tariff34))
          (.risk 315000000
            (.leaf ⟨4905455890,5372386709,13805,16496,110000,118226,429339566500,6325323004321,
                803189769,857051790,26393433,0,1500000⟩ (.smooth 5 92 57243408 4265952 5231)
                ⟨4378284000,42320,602327⟩ 1314345343 1265324893 tariff6)
            (.leaf ⟨4905455890,5345712632,13912,16496,110000,118226,439870874117,6325323004321,
                803189769,857051790,44902231,0,1500000⟩ (.smooth 7 92 57243408 4265952 5231)
                ⟨4403284000,37624,500789⟩ 1279111510 1236056368 tariff107)))
        (.distance 6823730468
          (.risk 375000000
            (.distance 6760009765
              (.leaf ⟨4905455890,5181429491,14059,15731,110000,117461,454740260099,5017750561723,
                  807924126,857051790,13762379,204667523,1500000⟩ (.cone 16522 1282076072 295742)
                  ⟨4293854000,61949,727237⟩ 1428654376 1394541700 tariff34)
              (.leaf ⟨4905455890,5215483811,14178,15986,110000,117716,467126168723,5419574822638,
                  806340080,857051790,13762379,204667523,1500000⟩ (.cone 16522 1282076072 295742)
                  ⟨4350714000,48056,569237⟩ 1335642687 1308795847 tariff34))
            (.leaf ⟨4905455890,5170206131,14104,15986,110000,117716,459386836216,5419574822638,
                806340080,857051790,15070232,201114821,1500000⟩ (.cone 16821 1356049000 267280)
                ⟨4339563000,48462,546922⟩ 1352458309 1298906465 tariff6))
          (.risk 375000000
            (.offset 5094464506
              (.leaf ⟨4905455890,5094464506,14917,16496,110000,118226,551526163405,6325323004321,
                  803189769,857051790,13762379,204667523,1500000⟩ (.cone 16522 1282076072 295742)
                  ⟨4428284000,32599,400449⟩ 1241902278 1204421233 tariff6)
              (.distance 6887451172
                (.leaf ⟨5094464506,5249497991,14296,15485,110000,117215,479724254675,4659062040894,
                    809457896,857051790,12188990,198354100,1500000⟩ (.cone 17060 1226352613 246477)
                    ⟨4407574000,37139,443902⟩ 1261803452 1240754207 tariff6)
                (.leaf ⟨5094464506,5283473122,14415,15740,110000,117470,492755811352,5031398427923,
                    807868119,857051790,12188990,198354100,1500000⟩ (.cone 17060 1226352613 246477)
                    ⟨4464435000,28594,344874⟩ 1203424629 1186983734 tariff6)))
            (.leaf ⟨4905455890,5239016328,14338,16496,110000,118226,484285758961,6325323004321,
                803189769,857051790,15070232,201114821,1500000⟩ (.cone 16821 1356049000 267280)
                ⟨4453284000,28883,331880⟩ 1214078424 1181234052 tariff6)))))

private theorem partlateH4 : Safe fineLate ⟨300000000,400000000,2750000000,6750000000,
    6696289062,6951171875,110000,121000⟩ :=
    verified cellslateH4 (by decide +kernel)

private def cellslateH5 : Cover 7900 :=
    (.distance 6696289062
      (.source 110000
        (.offset 4565111650
          (.leaf ⟨4075148304,4565111650,15505,18798,92000,110000,208466846876,5190846332271,
              857051348,1002531597,37211572,253167447,4500000⟩ (.cone 15066 1884806302 1226530)
              ⟨4329028000,48936,419475⟩ 1380750097 1300518684 tariff42)
          (.risk 450000000
            (.distance 6568847656
              (.leaf ⟨4565111650,4984986375,13825,16328,92000,110000,153467817510,3158967519912,
                  857051348,1002531597,25288494,241260310,4500000⟩ (.cone 16224 1590282167 872626)
                  ⟨4162122000,108777,1066903⟩ 1757122004 1649638907 tariff5)
              (.leaf ⟨4565111650,5055074996,14055,16838,92000,110000,160108181955,3504278679812,
                  857051348,1002531597,25288494,241260310,4500000⟩ (.cone 16224 1590282167 872626)
                  ⟨4275842000,66450,663199⟩ 1471650258 1404070614 tariff17))
            (.leaf ⟨4565111650,4962816094,13914,16838,92000,110000,156006569381,3504278679812,
                857051348,1002531597,28891335,232974970,4500000⟩ (.cone 16827 1738061339 729970)
                ⟨4253540000,68527,628119⟩ 1515673530 1379295560 tariff60)))
        (.offset 4565111650
          (.leaf ⟨4075148304,4565111650,15505,18798,110000,120528,628835925460,12806897946943,
              789258479,857051790,31247222,216429701,1500000⟩ (.cone 15066 1884806302 482606)
              ⟨4228540000,77911,766521⟩ 1586558206 1430994228 tariff6)
          (.leaf ⟨4565111650,5055074996,13545,16838,110000,118568,404739503569,7018499611632,
              801090362,857051790,22960172,202263169,1500000⟩ (.cone 16224 1672198555 327052)
              ⟨4228540000,77911,766521⟩ 1586558206 1430994228 tariff6)))
      (.source 110000
        (.offset 4718040509
          (.leaf ⟨4241521484,4718040509,15912,19000,92000,110000,224282742251,5402549156994,
              857051348,1002531597,33482233,247561921,4500000⟩ (.cone 15441 1808098074 1098871)
              ⟨4531470000,19866,189674⟩ 1160820768 1126362426 tariff104)
          (.risk 450000000
            (.distance 6823730468
              (.leaf ⟨4718040509,5124928452,14285,16736,92000,110000,167013106007,3432491929573,
                  857051348,1002531597,22967018,235806615,4500000⟩ (.cone 16616 1533458545 777094)
                  ⟨4364563000,42440,445126⟩ 1308557381 1261756576 tariff21)
              (.leaf ⟨4718040509,5194559534,14516,17246,92000,110000,174224006796,3805811183139,
                  857051348,1002531597,22967018,235806615,1500000⟩ (.cone 16616 1533458545 777094)
                  ⟨4478284000,25226,269327⟩ 1186902623 1158279070 tariff6))
            (.leaf ⟨4718040509,5105645947,14362,17246,92000,110000,169385524249,3805811183139,
                857051348,1002531597,26347464,228052887,1500000⟩ (.cone 17206 1678008195 652218)
                ⟨4480981000,24614,233596⟩ 1192693758 1140825567 tariff6)))
        (.offset 4718040509
          (.leaf ⟨4241521484,4718040509,15912,19000,110000,120730,688261902117,13633082763558,
              788058054,857051790,28111206,211637607,1500000⟩ (.cone 15441 1808098074 425621)
              ⟨4455981000,28135,286707⟩ 1220372945 1160874490 tariff55)
          (.risk 450000000
            (.distance 6823730468
              (.leaf ⟨4718040509,5124928452,14285,16736,110000,118466,478536341938,6803966198204,
                  801715403,857051790,19257830,201588141,1500000⟩ (.cone 16616 1533458545 286488)
                  ⟨4364563000,42440,445126⟩ 1308557381 1261756576 tariff6)
              (.leaf ⟨4718040509,5194559534,14516,17246,110000,118976,504079544336,7948449956789,
                  798599508,857051790,19257830,201588141,1500000⟩ (.cone 16616 1533458545 286488)
                  ⟨4478284000,25226,269327⟩ 1186902623 1158279070 tariff25))
            (.leaf ⟨4718040509,5105645947,14362,17246,110000,118976,486910814376,7948449956789,
                798599508,857051790,22202555,194959576,1500000⟩ (.cone 17206 1678008195 234558)
                ⟨4480981000,24614,233596⟩ 1192693758 1140825567 tariff25)))))

private theorem partlateH5 : Safe fineLate ⟨400000000,500000000,2750000000,6750000000,
    6441406250,6951171875,92000,121000⟩ :=
    verified cellslateH5 (by decide +kernel)

private def cellslateH6 : Cover 7900 :=
    (.offset 5049574588
      (.risk 350000000
        (.distance 7078613282
          (.leaf ⟨4689013391,5049574588,15606,17871,92000,110000,212292676755,4315469244519,
              857051348,1002531597,58032567,0,1500000⟩ (.smooth 7 86 77671225 12789500 22935)
              ⟨4492004000,24289,346277⟩ 1184175510 1154612834 tariff6)
          (.leaf ⟨4764329520,5049574588,16116,18080,92000,110000,232619765980,4499763103321,
              857051348,1002531597,57677358,0,1500000⟩ (.smooth 7 88 77671225 11901477 22935)
              ⟨4605725000,14162,205715⟩ 1109374337 1091633055 tariff25))
        (.distance 7078613282
          (.source 101000
            (.leaf ⟨4594343139,5049574588,15606,18250,92000,101000,212292676755,2187380317781,
                924412653,1002531597,21333379,249326452,1500000⟩ (.cone 15675 1426616488 1025866)
                ⟨4542004000,18821,233024⟩ 1142455726 1119903053 tariff6)
            (.leaf ⟨4594343139,5049574588,15606,18250,101000,110000,368941521590,4655099280181,
                857051348,924413065,19359035,229898619,1500000⟩ (.cone 15675 1426616488 633130)
                ⟨4542004000,18821,233024⟩ 1142455726 1119903053 tariff61))
          (.leaf ⟨4671423152,5049574588,16116,18452,92000,110000,232619765980,4846228192481,
              857051348,1002531597,20273752,246254617,1500000⟩ (.cone 15880 1399694834 965805)
              ⟨4655725000,10914,137627⟩ 1084132484 1070674785 tariff25)))
      (.risk 350000000
        (.distance 7078613282
          (.source 101000
            (.leaf ⟨5049574588,5438640694,14050,16429,92000,101000,159961047252,1574912628249,
                924412653,1002531597,56354153,0,4500000⟩ (.smooth 7 97 77671225 8593464 22935)
                ⟨4492004000,24289,346277⟩ 1184175510 1154612834 tariff21)
            (.leaf ⟨5049574588,5438640694,14050,16429,101000,110000,269091799794,3224697232635,
                857051348,924413065,49703420,0,4500000⟩ (.smooth 7 97 66343121 5448784 10923)
                ⟨4529749000,21206,298527⟩ 1164528042 1141792147 tariff86))
          (.source 101000
            (.leaf ⟨5049574588,5504806036,14295,16939,92000,101000,167319468520,1728051397407,
                924412653,1002531597,56354153,0,1500000⟩ (.smooth 7 97 77671225 8593464 22935)
                ⟨4605725000,14162,205715⟩ 1109374337 1091633055 tariff6)
            (.leaf ⟨5049574588,5504806036,14295,16939,101000,110000,282915300827,3576753334171,
                857051348,924413065,49703420,0,1500000⟩ (.smooth 7 97 66343121 5448784 10923)
                ⟨4605725000,14162,205715⟩ 1109374337 1091633055 tariff61)))
        (.distance 7078613282
          (.source 101000
            (.leaf ⟨5049574588,5351310408,14399,16429,92000,101000,170536554203,1574912628249,
                924412653,1002531597,15874697,231602555,4500000⟩ (.cone 16931 1279097861 707779)
                ⟨4542004000,18821,233024⟩ 1142455726 1119903053 tariff21)
            (.leaf ⟨5049574588,5351310408,14399,16429,101000,110000,288982579331,3224697232635,
                857051348,924413065,14411356,213555791,4500000⟩ (.cone 16931 1279097861 425484)
                ⟨4542004000,18821,233024⟩ 1142455726 1119903053 tariff105))
          (.source 101000
            (.leaf ⟨5049574588,5419003650,14638,16939,92000,101000,178147352073,1728051397407,
                924412653,1002531597,15874697,231602555,1500000⟩ (.cone 16931 1279097861 707779)
                ⟨4655725000,10914,137627⟩ 1084132484 1070674785 tariff6)
            (.leaf ⟨5049574588,5419003650,14638,16939,101000,110000,303391919942,3576753334171,
                857051348,924413065,14411356,213555791,1500000⟩ (.cone 16931 1279097861 425484)
                ⟨4655725000,10914,137627⟩ 1084132484 1070674785 tariff67)))))

private theorem partlateH6 : Safe fineLate ⟨300000000,400000000,2750000000,6750000000,
    6951171875,7206054688,92000,110000⟩ :=
    verified cellslateH6 (by decide +kernel)

private def cellslateH7 : Cover 7900 :=
    (.offset 5049574588
      (.risk 350000000
        (.distance 7078613282
          (.leaf ⟨4689013391,5049574588,15606,17871,110000,119601,643110738837,9625025455553,
              794812463,857051790,45383617,0,1500000⟩ (.smooth 7 86 57243408 5469417 5231)
              ⟨4492004000,24289,346277⟩ 1184175510 1154612834 tariff25)
          (.leaf ⟨4764329520,5049574588,16116,18080,110000,119810,720017915840,10263346465849,
              793553745,857051790,45209996,0,1500000⟩ (.smooth 7 88 57243408 5035365 5231)
              ⟨4605725000,14162,205715⟩ 1109374337 1091633055 tariff25))
        (.distance 7078613282
          (.leaf ⟨4594343139,5049574588,15606,18250,110000,119980,643110738837,10814496105380,
              792532727,857051790,17755550,213146082,1500000⟩ (.cone 15675 1426616488 393458)
              ⟨4542004000,18821,233024⟩ 1142455726 1119903053 tariff25)
          (.leaf ⟨4671423152,5049574588,16116,18452,110000,120182,720017915840,11509049575487,
              791322775,857051790,16874821,210520008,1500000⟩ (.cone 15880 1399694834 367246)
              ⟨4655725000,10914,137627⟩ 1084132484 1070674785 tariff55)))
      (.risk 350000000
        (.distance 7078613282
          (.risk 315000000
            (.leaf ⟨5049574588,5438640694,14050,16429,110000,118159,453816322947,6197973191633,
                803602292,857051790,26072822,0,1500000⟩ (.smooth 5 97 57243408 3464425 5231)
                ⟨4492004000,25051,363251⟩ 1189581507 1159711106 tariff6)
            (.leaf ⟨5049574588,5412441608,14154,16429,110000,118159,464602633737,6197973191633,
                803602292,857051790,44581620,0,1500000⟩ (.smooth 7 97 57243408 3464425 5231)
                ⟨4517004000,22211,301135⟩ 1167868819 1141705913 tariff61))
          (.risk 315000000
            (.leaf ⟨5049574588,5504806036,14295,16939,110000,118669,479616146874,7237774294551,
                800472367,857051790,26072822,0,1500000⟩ (.smooth 5 97 57243408 3464425 5231)
                ⟨4605725000,14608,215827⟩ 1112597914 1094668336 tariff25)
            (.leaf ⟨5049574588,5479065320,14398,16939,110000,118669,490873773652,7237774294551,
                800472367,857051790,44581620,0,1500000⟩ (.smooth 7 97 57243408 3464425 5231)
                ⟨4630725000,12917,178400⟩ 1099428247 1083767320 tariff25)))
        (.distance 7078613282
          (.risk 375000000
            (.leaf ⟨5049574588,5351310408,14399,16429,110000,118159,490984292330,6197973191633,
                803602292,857051790,12542499,199835687,1500000⟩ (.cone 16931 1239207893 257502)
                ⟨4534358000,19288,233210⟩ 1143482649 1119019768 tariff61)
            (.leaf ⟨5049574588,5307645265,14574,16429,110000,118159,510693639724,6197973191633,
                803602292,857051790,13763613,196524711,1500000⟩ (.cone 17223 1311463725 233207)
                ⟨4567004000,16957,198398⟩ 1128042522 1108199960 tariff25))
          (.leaf ⟨5049574588,5419003650,14638,16939,110000,118669,518087660352,7237774294551,
              800472367,857051790,13224963,197994143,1500000⟩ (.cone 16931 1279097861 257502)
              ⟨4693469000,9056,110102⟩ 1071672769 1061524419 tariff25))))

private theorem partlateH7 : Safe fineLate ⟨300000000,400000000,2750000000,6750000000,
    6951171875,7206054688,110000,121000⟩ :=
    verified cellslateH7 (by decide +kernel)

private def cellslateH8 : Cover 7900 :=
    (.source 110000
      (.risk 350000000
        (.distance 7333496094
          (.source 101000
            (.leaf ⟨4839198217,5570887308,14540,18290,92000,101000,174989449969,2203027452556,
                924412653,1002531597,57346157,0,1500000⟩ (.smooth 7 90 77671225 11073475 22935)
                ⟨4719446000,8134,120399⟩ 1063964295 1053477079 tariff25)
            (.leaf ⟨4839198217,5570887308,14540,18290,101000,110000,297403744467,4692374600632,
                857051348,924413065,50385483,0,1500000⟩ (.smooth 7 90 66343121 7153942 10923)
                ⟨4719446000,8134,120399⟩ 1063964295 1053477079 tariff68))
          (.leaf ⟨4913643577,5636888773,14786,18502,92000,110000,183016290151,4894663294684,
              857051348,1002531597,56890951,0,1500000⟩ (.smooth 7 93 77671225 9935460 22935)
              ⟨4833167000,4602,69423⟩ 1036839077 1030733079 tariff55))
        (.offset 5150989082
          (.leaf ⟨4747990945,5150989082,16220,19000,92000,110000,236979104711,5402549156994,
              857051348,1002531597,19280043,243228660,1500000⟩ (.cone 16087 1373774967 908636)
              ⟨4835864000,4381,57534⟩ 1037340981 1026349818 tariff55)
          (.distance 7333496094
            (.leaf ⟨5150989082,5486560278,14877,17043,92000,110000,186070719708,3652854426315,
                857051348,1002531597,14890356,227811426,1500000⟩ (.cone 17225 1249719065 648541)
                ⟨4769446000,6234,80078⟩ 1048930003 1041020738 tariff68)
            (.leaf ⟨5150989082,5553987219,15118,17553,92000,110000,194388735504,4048627804714,
                857051348,1002531597,14890356,227811426,1500000⟩ (.cone 17225 1249719065 648541)
                ⟨4883167000,3508,45903⟩ 1028024731 1023445084 tariff22))))
      (.risk 350000000
        (.distance 7333496094
          (.offset 5205042762
            (.leaf ⟨4839198217,5205042762,16004,18290,110000,120020,702414968671,10948533974867,
                792292858,857051790,45049877,0,1500000⟩ (.smooth 7 90 57243408 4635068 5231)
                ⟨4719446000,8134,120399⟩ 1063964295 1053477079 tariff22)
            (.leaf ⟨5205042762,5570887308,14540,16827,110000,118557,506806474914,6995033480048,
                801157726,857051790,44320194,0,1500000⟩ (.smooth 7 102 57243408 2810860 5231)
                ⟨4719446000,8134,120399⟩ 1063964295 1053477079 tariff108))
          (.offset 5275266175
            (.leaf ⟨4913643577,5275266175,16232,18502,110000,120232,738690676765,11687927094306,
                791023821,857051790,44832785,0,1500000⟩ (.smooth 7 93 57243408 4092337 5231)
                ⟨4833167000,4602,69423⟩ 1036839077 1030733079 tariff22)
            (.leaf ⟨5275266175,5636888773,14786,17056,110000,118786,535577988736,7500596199102,
                799757613,857051790,44229726,0,1500000⟩ (.smooth 7 104 57243408 2584690 5231)
                ⟨4833167000,4602,69423⟩ 1036839077 1030733079 tariff22)))
        (.offset 5150989082
          (.distance 7333496094
            (.leaf ⟨4747990945,5150989082,16220,18655,110000,120385,736737898105,12253210119667,
                790110359,857051790,16049452,207933155,1500000⟩ (.cone 16087 1373774967 342514)
                ⟨4769446000,6234,80078⟩ 1048930003 1041020738 tariff22)
            (.leaf ⟨4824074132,5150989082,16730,18860,110000,120590,824206015058,13054870502372,
                788889646,857051790,15275305,205386352,1500000⟩ (.cone 16296 1348801939 319203)
                ⟨4883167000,3508,45903⟩ 1028024731 1023445084 tariff50))
          (.distance 7333496094
            (.leaf ⟨5150989082,5486560278,14877,17043,110000,118773,546609245932,7470916431351,
                799836981,857051790,12409652,194753154,1500000⟩ (.cone 17225 1249719065 233050)
                ⟨4769446000,6234,80078⟩ 1048930003 1041020738 tariff55)
            (.leaf ⟨5150989082,5553987219,15118,17553,110000,119283,576876583690,8730904191088,
                796735013,857051790,12409652,194753154,1500000⟩ (.cone 17225 1249719065 233050)
                ⟨4883167000,3508,45903⟩ 1028024731 1023445084 tariff50)))))

private theorem partlateH8 : Safe fineLate ⟨300000000,400000000,2750000000,6750000000,
    7206054688,7460937500,92000,121000⟩ :=
    verified cellslateH8 (by decide +kernel)

private def cellslateH9 : Cover 7900 :=
    (.distance 7206054688
      (.source 110000
        (.offset 4869018336
          (.leaf ⟨4404835408,4869018336,16328,19000,92000,110000,241585718101,5402549156994,
              857051348,1002531597,30213964,242025867,1500000⟩ (.cone 15828 1737414384 980708)
              ⟨4683423000,9565,100996⟩ 1077847006 1056429025 tariff25)
          (.leaf ⟨4869018336,5333201264,14471,17661,92000,110000,172797128597,4137461710718,
              857051348,1002531597,22708350,226412616,1500000⟩ (.cone 17016 1558878028 690131)
              ⟨4683423000,9565,100996⟩ 1077847006 1056429025 tariff67))
        (.offset 4869018336
          (.leaf ⟨4404835408,4869018336,16328,19000,110000,120730,754490777452,13633082763558,
              788058054,857051790,25366325,206904903,1500000⟩ (.cone 15828 1737414384 373727)
              ⟨4683423000,9565,100996⟩ 1077847006 1056429025 tariff22)
          (.leaf ⟨4869018336,5333201264,14471,17661,110000,119391,499004098009,9024596333698,
              796081064,857051790,19074737,193557329,1500000⟩ (.cone 17016 1558878028 250184)
              ⟨4708911000,8145,89446⟩ 1069214598 1053413286 tariff68)))
      (.source 110000
        (.leaf ⟨4565426880,5471085665,14939,19000,92000,110000,188178639597,5402549156994,
            857051348,1002531597,27340509,236585570,1500000⟩ (.cone 16225 1672074161 872368)
            ⟨4870571000,3690,41147⟩ 1030453777 1020544963 tariff22)
        (.leaf ⟨4565426880,5471085665,14939,19000,110000,120730,554248354472,13633082763558,
            788058054,857051790,22955676,202254061,1500000⟩ (.cone 16225 1672074161 326941)
            ⟨4936353000,2587,29456⟩ 1022826856 1017511517 tariff50)))

private theorem partlateH9 : Safe fineLate ⟨400000000,500000000,2750000000,6750000000,
    6951171875,7460937500,92000,121000⟩ :=
    verified cellslateH9 (by decide +kernel)

private def cellslateH10 : Cover 7900 :=
    (.risk 700000000
      (.distance 6951171875
        (.risk 600000000
          (.distance 6696289062
            (.source 110000
              (.leaf ⟨3869743998,4870557193,14283,19000,92000,110000,166951895713,5402549156994,
                  857051348,1002531597,51774482,240539485,4500000⟩ (.cone 15935 2298102283 950283)
                  ⟨4303540000,54101,436421⟩ 1405822686 1300486648 tariff86)
              (.leaf ⟨3869743998,4870557193,14283,19000,110000,120730,478320658470,13633082763558,
                  788058054,857051790,43810935,205634214,1500000⟩ (.cone 15935 2298102283 360509)
                  ⟨4303540000,54101,436421⟩ 1405822686 1300486648 tariff6))
            (.leaf ⟨4044266636,5016732360,14718,19000,92000,120730,180764153228,13633082763558,
                788058054,1002531597,46745959,235945141,1500000⟩ (.cone 16273 2204736315 860086)
                ⟨4606470000,12732,96879⟩ 1103308200 1080892118 tariff67))
          (.leaf ⟨3691406250,4838905186,14410,19000,92000,120730,170880142760,13633082763558,
              788058054,1002531597,67118216,228582154,1500000⟩ (.cone 16842 2694463687 726728)
              ⟨4637354000,10885,70499⟩ 1093312963 1064433983 tariff25))
        (.risk 600000000
          (.distance 7206054688
            (.leaf ⟨4215104052,5161596491,15158,19000,92000,120730,195802076009,13633082763558,
                788058054,1002531597,42320730,231329374,1500000⟩ (.cone 16625 2118680202 775024)
                ⟨4733423000,6854,61115⟩ 1056000264 1040266404 tariff22)
            (.leaf ⟨4456054688,5305282556,15603,19000,92000,120730,212178111079,13633082763558,
                788058054,1002531597,36827968,224694752,1500000⟩ (.cone 17157 2005694367 661797)
                ⟨4960864000,2169,20038⟩ 1018394213 1013129539 tariff22))
          (.leaf ⟨4201171875,5139479447,15246,19000,92000,120730,198944871569,13633082763558,
              788058054,1002531597,50930397,217632508,1500000⟩ (.cone 17756 2405362356 553548)
              ⟨4941260000,2326,18038⟩ 1021002234 1010603819 tariff22)))
      (.distance 6951171875
        (.leaf ⟨3691406250,4661078012,15121,19000,92000,120730,194494408532,13633082763558,
            788058054,1002531597,81517650,208540333,1500000⟩ (.cone 17986 3115968824 516743)
            ⟨4586377000,13924,81479⟩ 1114144165 1063202648 tariff22)
        (.leaf ⟨4201171875,4973676338,15909,19000,92000,120730,224162221282,13633082763558,
            788058054,1002531597,63542861,200125812,1500000⟩ (.cone 18845 2808334850 399214)
            ⟨5016260000,1551,9983⟩ 1013906161 1007225882 tariff22)))

private theorem partlateH10 : Safe fineLate ⟨500000000,900000000,2750000000,6750000000,
    6441406250,7460937500,92000,121000⟩ :=
    verified cellslateH10 (by decide +kernel)

private def cellslateH11 : Cover 7900 :=
    (.distance 8480468750
      (.risk 500000000
        (.distance 7970703125
          (.risk 400000000
            (.distance 7715820312
              (.source 110000
                (.risk 350000000
                  (.distance 7588378906
                    (.leaf ⟨4987687992,5702814412,15032,18716,92000,110000,191381881554,
                        5107152123455,
                        857051348,1002531597,56613093,0,1500000⟩ (.smooth 7 95 77671225 9240815
                            22935)
                        ⟨4946887000,2565,39437⟩ 1020894915 1017392565 tariff50)
                    (.leaf ⟨5061352300,5768667943,15278,18931,92000,110000,200099201334,
                        5329339340972,
                        857051348,1002531597,56354153,0,1500000⟩ (.smooth 7 97 77671225 8593464
                            22935)
                        ⟨5060608000,1408,22072⟩ 1011671280 1009693507 tariff22))
                  (.offset 5294087930
                    (.leaf ⟨4899698371,5294087930,16667,19000,92000,110000,256586889965,
                        5402549156994,
                        857051348,1002531597,17471555,237317989,1500000⟩ (.cone 16506
                            1324724743 802822)
                        ⟨5063306000,1342,18294⟩ 1011860965 1008295834 tariff22)
                    (.leaf ⟨5294087930,5688477490,15089,18000,92000,110000,193369958092,
                        4428362551669,
                        857051348,1002531597,13620904,222573234,1500000⟩ (.cone 17646
                            1210189514 572041)
                        ⟨5063306000,1342,18294⟩ 1011860965 1008295834 tariff22)))
                (.risk 350000000
                  (.distance 7588378906
                    (.leaf ⟨4987687992,5702814412,15032,18716,110000,120446,565897509158,
                        12486333136647,
                        789746738,857051790,44702089,0,1500000⟩ (.smooth 7 95 57243408 3765597 5231)
                        ⟨4946887000,2565,39437⟩ 1020894915 1017392565 tariff87)
                    (.leaf ⟨5061352300,5768667943,15278,18931,110000,120661,597843490889,
                        13344895286047,
                        788467712,857051790,44581620,0,1500000⟩ (.smooth 7 97 57243408 3464425 5231)
                        ⟨5060608000,1408,22072⟩ 1011671280 1009693507 tariff35))
                  (.offset 5294087930
                    (.leaf ⟨4899698371,5294087930,16667,19000,110000,120730,812890589748,
                        13633082763558,
                        788058054,857051790,14548688,202880197,1500000⟩ (.cone 16506 1324724743
                            297345)
                        ⟨5063306000,1342,18294⟩ 1011860965 1008295834 tariff35)
                    (.leaf ⟨5294087930,5688477490,15089,18000,110000,119730,573151914869,
                        10014033822747,
                        794035102,857051790,11358714,190275089,1500000⟩ (.cone 17646 1210189514
                            201952)
                        ⟨5012329000,1779,21621⟩ 1014117582 1007611486 tariff87))))
              (.source 110000
                (.leaf ⟨5049663881,5900172384,15262,19000,92000,110000,199521266076,5402549156994,
                    857051348,1002531597,14709031,235155687,1500000⟩ (.cone 16332 1213603620 845221)
                    ⟨5164771000,794,12322⟩ 1006538242 1003343272 tariff50)
                (.risk 350000000
                  (.leaf ⟨5134655916,5900172384,15262,19000,110000,120730,595714659236,
                      13633082763558,
                      788058054,857051790,44418395,0,1500000⟩ (.smooth 7 100 57243408 3056362 5231)
                      ⟨5189771000,688,9931⟩ 1005657670 1002916314 tariff35)
                  (.leaf ⟨5049663881,5822521329,15573,19000,110000,120730,638413174770,
                      13633082763558,
                      788058054,857051790,13224240,197991266,1500000⟩ (.cone 16931 1279071476
                          257502)
                      ⟨5290747000,387,5480⟩ 1003543910 1002455850 tariff35))))
            (.distance 7715820312
              (.leaf ⟨4723584892,5608287038,15410,19000,92000,120730,204926447013,13633082763558,
                  788058054,1002531597,24806178,231260255,1500000⟩ (.cone 16631 1611494653 773648)
                  ⟨5037329000,1563,17827⟩ 1012388487 1006770948 tariff35)
              (.leaf ⟨4965820312,5744870273,15883,19000,92000,120730,223120205172,13633082763558,
                  788058054,1002531597,21424239,223220145,1500000⟩ (.cone 17279 1525403366 638198)
                  ⟨5340747000,283,3442⟩ 1002586561 1001794471 tariff35)))
          (.leaf ⟨5220703125,6162455261,15232,19000,92000,120730,198441787334,13633082763558,
              788058054,1002531597,16134307,220761279,1500000⟩ (.cone 16848 1320544349 725436)
              ⟨5595439000,66,1037⟩ 1000677928 1000192547 tariff109))
        (.leaf ⟨4710937500,5870351199,14362,19000,92000,120730,169385524249,13633082763558,
            788058054,1002531597,43575835,199120555,1500000⟩ (.cone 17758 2323859629 553217)
            ⟨5550645000,78,714⟩ 1000824965 999413302 tariff35))
      (.risk 500000000
        (.leaf ⟨5730468750,6684657943,15183,19000,92000,120730,196690223558,13633082763558,
            788058054,1002531597,11923688,203935164,1500000⟩ (.cone 18448 1185464233 449876)
            ⟨3000000000,0,1⟩ 1000000000 1000000000 tariff22)
        (.leaf ⟨5730468750,6423646524,16227,19000,92000,120730,237275209739,13633082763558,
            788058054,1002531597,26391436,177456185,1500000⟩ (.cone 20496 1918991144 241948)
            ⟨3000000000,0,1⟩ 1000000000 1000000000 tariff22)))

private theorem partlateH11 : Safe fineLate ⟨300000000,900000000,2750000000,6750000000,
    7460937500,9500000000,92000,121000⟩ :=
    verified cellslateH11 (by decide +kernel)

private theorem lateH : Safe fineLate ⟨300000000,900000000,2750000000,6750000000,5421875000,
    9500000000,92000,121000⟩ :=
    (distance_split 7460937500 (distance_split 6441406250 (risk_split 500000000 partlateH0
    partlateH1) (risk_split 500000000 (distance_split 6951171875 (risk_split 400000000
    (distance_split 6696289062 partlateH2 (source_split 110000 partlateH3 partlateH4))
    partlateH5) (risk_split 400000000 (distance_split 7206054688 (source_split 110000 partlateH6
    partlateH7) partlateH8) partlateH9)) partlateH10)) partlateH11)

private def cellssharpH0 : Cover 7240 :=
    (.risk 290000000
      (.distance 6394531250
        (.source 92000
          (.leaf ⟨4354808810,5247874377,11758,16409,89250,92000,90252963482,770726636928,
              1002531179,1028925871,39018564,0,1500000⟩ (.smooth 4 75 81683960 21406222 28800)
              ⟨3811035000,531590,8432346⟩ 4758211861 3964215135 tariff69)
          (.leaf ⟨4354808810,5247874377,11758,16409,92000,109909,104228449068,3188333860311,
              857685649,1002531597,36535219,0,4500000⟩ (.smooth 4 75 77671225 18949381 22935)
              ⟨3811035000,531590,8432346⟩ 4758211861 3964215135 tariff69))
        (.source 92000
          (.risk 240000000
            (.distance 6498046875
              (.leaf ⟨4580973926,5299326738,12380,15919,89250,92000,101122926015,711823767829,
                  1002531179,1028925871,24708001,0,1500000⟩ (.smooth 2 82 81683960 16771824 28800)
                  ⟨3905908000,363792,6339361⟩ 3500855990 3200722409 tariff36)
              (.leaf ⟨4640306417,5350788588,12589,16096,89250,92000,105037073930,732610568078,
                  1002531179,1028925871,24254194,0,1500000⟩ (.smooth 2 84 81683960 15637305 28800)
                  ⟨3982666000,258799,4678852⟩ 2812962301 2586630073 tariff88))
            (.distance 6498046875
              (.leaf ⟨4477897164,5242166869,12609,16331,89250,92000,105418837106,761062892970,
                  1002531179,1028925871,37905928,0,1500000⟩ (.smooth 4 79 81683960 18624631 28800)
                  ⟨3955908000,290930,4390443⟩ 2997726034 2760937161 tariff36)
              (.leaf ⟨4538930648,5294516606,12814,16501,89250,92000,109406065334,782268327822,
                  1002531179,1028925871,37403526,0,1500000⟩ (.smooth 4 81 81683960 17368625 28800)
                  ⟨4032666000,206205,3226209⟩ 2442796338 2264973447 tariff36)))
          (.source 101000
            (.risk 240000000
              (.leaf ⟨4580973926,5350788588,12174,16333,92000,101000,112771947591,1547535335513,
                  924412653,1002531597,23015690,0,4500000⟩ (.smooth 2 82 77671225 14762712 22935)
                  ⟨3964551000,286348,5049305⟩ 3100852317 2639575385 tariff88)
              (.distance 6498046875
                (.leaf ⟨4477897164,5242166869,12609,16331,92000,101000,122394598074,1546969704944,
                    924412653,1002531597,35528896,0,4500000⟩ (.smooth 4 79 77671225 16433573 22935)
                    ⟨3955908000,290930,4390443⟩ 2997726034 2760937161 tariff19)
                (.leaf ⟨4538930648,5294516606,12814,16501,92000,101000,127187670411,1595740063238,
                    924412653,1002531597,35075646,0,4500000⟩ (.smooth 4 81 77671225 15300448 22935)
                    ⟨4032666000,206205,3226209⟩ 2442796338 2264973447 tariff36)))
            (.leaf ⟨4477897164,5350788588,12174,16745,101000,110000,182429932701,3438769892274,
                857051348,924413065,29097133,0,4500000⟩ (.smooth 4 79 66343121 10933492 10923)
                ⟨4010254000,232641,3979440⟩ 2765999411 2440755238 tariff19))))
      (.distance 6394531250
        (.leaf ⟨4226715654,5093004444,12377,16922,89250,110000,101067730708,3564456627621,
            857051348,1028925871,64664176,0,4500000⟩ (.smooth 7 71 81683960 24588737 28800)
            ⟨3886035000,367884,4605527⟩ 3604930946 3049037800 tariff36)
        (.source 92000
          (.distance 6498046875
            (.leaf ⟨4354110105,5146900420,12990,16826,89250,92000,112939258796,824310435587,
                1002531179,1028925871,63391170,0,1500000⟩ (.smooth 7 75 81683960 21406222 28800)
                ⟨4005908000,224867,2889327⟩ 2545070027 2360108229 tariff19)
            (.leaf ⟨4417189405,5200729971,13189,16988,89250,92000,117060227928,846024723395,
                1002531179,1028925871,62816089,0,1500000⟩ (.smooth 7 77 81683960 19968520 28800)
                ⟨4082666000,158537,2110402⟩ 2109945123 1971881001 tariff19))
          (.source 101000
            (.distance 6498046875
              (.leaf ⟨4354110105,5146900420,12990,16826,92000,101000,131440506325,1692974818568,
                  924412653,1002531597,60496520,0,4500000⟩ (.smooth 7 75 77671225 18949381 22935)
                  ⟨4005908000,224867,2889327⟩ 2545070027 2360108229 tariff19)
              (.leaf ⟨4417189405,5200729971,13189,16988,92000,101000,136407238737,1743470214600,
                  924412653,1002531597,59975969,0,4500000⟩ (.smooth 7 77 77671225 17648005 22935)
                  ⟨4082666000,158537,2110402⟩ 2109945123 1971881001 tariff19))
            (.leaf ⟨4354110105,5200729971,12775,17240,101000,110000,206826108701,3801205091139,
                857051348,924413065,52620976,0,4500000⟩ (.smooth 7 75 66343121 12742675 10923)
                ⟨4064551000,175977,2287026⟩ 2290924521 2008180951 tariff13)))))

private theorem partsharpH0 : Safe refined ⟨210000000,350000000,3375000000,6750000000,
    6187500000,6601562500,89250,110000⟩ :=
    verified cellssharpH0 (by decide +kernel)

private def cellssharpH1 : Cover 7240 :=
    (.risk 240000000
      (.distance 6705078125
        (.offset 5050817740
          (.leaf ⟨4699375988,5050817740,14202,16273,89250,92000,140262014108,753948657582,
              1002531179,1028925871,23830223,0,1500000⟩ (.smooth 2 86 81683960 14577379 28800)
              ⟨4084424000,172714,3130111⟩ 2227536399 2075911591 tariff19)
          (.distance 6653320312
            (.leaf ⟨5050817740,5376522934,12900,14661,89250,92000,111119627229,578893090604,
                1002531179,1028925871,21952388,0,1500000⟩ (.smooth 2 97 81683960 9882790 28800)
                ⟨4042603000,201076,3685668⟩ 2373883919 2281712210 tariff36)
            (.leaf ⟨5050817740,5402259491,13004,14868,89250,92000,113224759652,599076692670,
                1002531179,1028925871,21952388,0,1500000⟩ (.smooth 2 97 81683960 9882790 28800)
                ⟨4093481000,163960,3009004⟩ 2128567320 2053265680 tariff110)))
        (.offset 5105967136
          (.leaf ⟨4758195231,5105967136,14396,16452,89250,92000,145160187030,776101698859,
              1002531179,1028925871,23434188,0,1500000⟩ (.smooth 2 88 81683960 13587291 28800)
              ⟨4161182000,120761,2271547⟩ 1874285822 1761941843 tariff19)
          (.distance 6756835938
            (.leaf ⟨5105967136,5427998210,13108,14854,89250,92000,115366464762,597691618973,
                1002531179,1028925871,21680902,0,1500000⟩ (.smooth 2 99 81683960 9204075 28800)
                ⟨4119360000,140872,2680361⟩ 1979134180 1910716953 tariff36)
            (.leaf ⟨5105967136,5453739040,13212,15061,89250,92000,117545319023,618471972061,
                1002531179,1028925871,21680902,0,1500000⟩ (.smooth 2 99 81683960 9204075 28800)
                ⟨4200415000,97326,1722734⟩ 1691188868 1645084420 tariff70))))
      (.distance 6705078125
        (.offset 4973247014
          (.leaf ⟨4599645793,4973247014,14513,16672,89250,92000,148189614423,804139391412,
              1002531179,1028925871,36934048,0,1500000⟩ (.smooth 4 83 81683960 16194931 28800)
              ⟨4109424000,144794,2349551⟩ 2032182988 1899925465 tariff13)
          (.leaf ⟨4973247014,5346848236,13018,15178,89250,92000,113510923241,630507033577,
              1002531179,1028925871,34700070,0,1500000⟩ (.smooth 4 95 81683960 10609986 28800)
              ⟨4109424000,144794,2349551⟩ 2032182988 1899925465 tariff70))
        (.offset 5029610220
          (.leaf ⟨4660057864,5029610220,14701,16845,89250,92000,153179121369,826830684408,
              1002531179,1028925871,36495405,0,1500000⟩ (.smooth 4 85 81683960 15098323 28800)
              ⟨4211182000,95392,1551650⟩ 1689742653 1602281127 tariff13)
          (.leaf ⟨5029610220,5399162576,13223,15366,89250,92000,117777971092,650293652567,
              1002531179,1028925871,34552125,0,1500000⟩ (.smooth 4 96 81683960 10240124 28800)
              ⟨4211182000,95392,1551650⟩ 1689742653 1602281127 tariff19))))

private theorem partsharpH1 : Safe refined ⟨210000000,290000000,3375000000,6750000000,
    6601562500,6808593750,89250,92000⟩ :=
    verified cellssharpH1 (by decide +kernel)

private def cellssharpH2 : Cover 7240 :=
    (.source 101000
      (.risk 240000000
        (.distance 6705078125
          (.offset 5050817740
            (.leaf ⟨4699375988,5050817740,14202,16273,92000,101000,164490221878,1530649720059,
                924412653,1002531597,22226405,0,4500000⟩ (.smooth 2 86 77671225 12789500 22935)
                ⟨4084424000,172714,3130111⟩ 2227536399 2075911591 tariff13)
            (.source 96500
              (.leaf ⟨5050817740,5402259491,12797,14868,92000,96500,126783694935,840568920411,
                  961981180,1002531597,20547991,0,4500000⟩ (.smooth 2 97 77671225 8593464 22935)
                  ⟨4053213000,190172,3549801⟩ 2335927550 2154246850 tariff36)
              (.leaf ⟨5050817740,5402259491,12797,14868,96500,101000,162259032984,1180967390063,
                  924412653,961981589,18523336,0,4500000⟩ (.smooth 2 97 71688066 6840360 15817)
                  ⟨4084424000,172714,3130111⟩ 2227536399 2075911591 tariff19)))
          (.offset 5105967136
            (.leaf ⟨4758195231,5105967136,14396,16452,92000,101000,170442959031,1581538232245,
                924412653,1002531597,21871196,0,4500000⟩ (.smooth 2 88 77671225 11901477 22935)
                ⟨4161182000,120761,2271547⟩ 1874285822 1761941843 tariff29)
            (.source 96500
              (.distance 6756835938
                (.leaf ⟨5105967136,5427998210,13108,14854,92000,96500,134365035980,838503020038,
                    961981180,1002531597,20306717,0,4500000⟩ (.smooth 2 99 77671225 7990279 22935)
                    ⟨4119360000,140872,2680361⟩ 1979134180 1910716953 tariff70)
                (.risk 225000000
                  (.leaf ⟨5105967136,5453739040,13212,15061,92000,96500,136992331171,869531721752,
                      961981180,1002531597,18364936,0,4500000⟩ (.smooth 1 99 77671225 7990279 22935)
                      ⟨4170239000,116353,2239698⟩ 1814144968 1758237305 tariff19)
                  (.leaf ⟨5105967136,5426450808,13321,15061,92000,96500,139796837382,869531721752,
                      961981180,1002531597,20306717,0,4500000⟩ (.smooth 2 99 77671225 7990279 22935)
                      ⟨4195239000,104178,1872207⟩ 1728480042 1679059857 tariff19)))
              (.distance 6756835938
                (.leaf ⟨5105967136,5427998210,13108,14854,96500,101000,172517584767,1177891411932,
                    924412653,961981589,18324496,0,4500000⟩ (.smooth 2 99 71688066 6343261 15817)
                    ⟨4119360000,140872,2680361⟩ 1979134180 1910716953 tariff19)
                (.leaf ⟨5105967136,5453739040,13212,15061,96500,101000,176080918206,1224141425303,
                    924412653,961981589,18324496,0,4500000⟩ (.smooth 2 99 71688066 6343261 15817)
                    ⟨4170239000,114417,2179700⟩ 1801042726 1745368890 tariff71)))))
        (.distance 6705078125
          (.offset 4973247014
            (.leaf ⟨4599645793,4973247014,14513,16672,92000,101000,174128544113,1646234640334,
                924412653,1002531597,34652806,0,4500000⟩ (.smooth 4 83 77671225 14243348 22935)
                ⟨4109424000,144794,2349551⟩ 2032182988 1899925465 tariff13)
            (.risk 265000000
              (.leaf ⟨4973247014,5346848236,13018,15178,92000,101000,132129088327,1251024961312,
                  924412653,1002531597,25273026,0,4500000⟩ (.smooth 3 95 77671225 9240815 22935)
                  ⟨4109424000,148400,2444273⟩ 2056378329 1923288476 tariff19)
              (.leaf ⟨4973247014,5300672190,13203,15178,92000,101000,136763106269,1251024961312,
                  924412653,1002531597,32651793,0,4500000⟩ (.smooth 4 95 77671225 9240815 22935)
                  ⟨4134424000,129822,1969532⟩ 1924464383 1807390196 tariff19)))
          (.offset 5029610220
            (.leaf ⟨4660057864,5029610220,14701,16845,92000,101000,180205131458,1698826054926,
                924412653,1002531597,34258396,0,4500000⟩ (.smooth 4 85 77671225 13257322 22935)
                ⟨4211182000,95392,1551650⟩ 1689742653 1602281127 tariff13)
            (.risk 265000000
              (.leaf ⟨5029610220,5399162576,13223,15366,92000,101000,137272977163,1295375884400,
                  924412653,1002531597,25141272,0,4500000⟩ (.smooth 3 96 77671225 8911428 22935)
                  ⟨4186182000,103354,1766250⟩ 1749451979 1651281228 tariff29)
              (.leaf ⟨5029610220,5353682190,13405,15366,92000,101000,141994207529,1295375884400,
                  924412653,1002531597,32520038,0,4500000⟩ (.smooth 4 96 77671225 8911428 22935)
                  ⟨4236182000,85295,1297100⟩ 1616077684 1538868441 tariff13)))))
      (.risk 240000000
        (.distance 6705078125
          (.leaf ⟨4699375988,5402259491,12797,16273,101000,109773,207774832824,3067838144782,
              858635285,924413065,17946964,0,4500000⟩ (.smooth 2 86 66343121 8351385 10923)
              ⟨4084424000,172714,3130111⟩ 2227536399 2075911591 tariff19)
          (.leaf ⟨4758195231,5453739040,13005,16452,101000,109952,216949002457,3227437722539,
              857385813,924413065,17698445,0,4500000⟩ (.smooth 2 88 66343121 7730086 10923)
              ⟨4161182000,120761,2271547⟩ 1874285822 1761941843 tariff29))
        (.distance 6705078125
          (.leaf ⟨4599645793,5346848236,13018,16672,101000,110000,217534846764,3388159051339,
              857051348,924413065,28473971,0,4500000⟩ (.smooth 4 83 66343121 9375588 10923)
              ⟨4109424000,144794,2349551⟩ 2032182988 1899925465 tariff13)
          (.leaf ⟨4660057864,5399162576,13223,16845,101000,110000,226972035881,3509256723310,
              857051348,924413065,28195749,0,4500000⟩ (.smooth 4 85 66343121 8680033 10923)
              ⟨4204971000,99757,1616854⟩ 1710049944 1615981384 tariff13))))

private theorem partsharpH2 : Safe refined ⟨210000000,290000000,3375000000,6750000000,
    6601562500,6808593750,92000,110000⟩ :=
    verified cellssharpH2 (by decide +kernel)

private def cellssharpH3 : Cover 7240 :=
    (.risk 240000000
      (.distance 6912109375
        (.offset 5161001396
          (.leaf ⟨4816775942,5161001396,14590,16632,89250,92000,150214875374,798974111590,
              1002531179,1028925871,23064304,0,1500000⟩ (.smooth 2 90 81683960 12662580 28800)
              ⟨4237939000,83628,1633344⟩ 1616668410 1534247288 tariff29)
          (.distance 6860351562
            (.leaf ⟨5161001396,5479481935,13316,15048,89250,92000,119761906871,617147767724,
                1002531179,1028925871,21427554,0,1500000⟩ (.smooth 2 101 81683960 8570705 28800)
                ⟨4221118000,92643,1767074⟩ 1653279850 1608115574 tariff19)
            (.risk 225000000
              (.leaf ⟨5161001396,5505226849,13420,15255,89250,92000,122016820806,638543737704,
                  1002531179,1028925871,19385455,0,1500000⟩ (.smooth 1 101 81683960 8570705 28800)
                  ⟨4246997000,80492,1608980⟩ 1572760933 1531788616 tariff29)
              (.leaf ⟨5161001396,5478343623,13528,15255,89250,92000,124399671742,638543737704,
                  1002531179,1028925871,21427554,0,1500000⟩ (.smooth 2 101 81683960 8570705 28800)
                  ⟨4271997000,71972,1342673⟩ 1511783457 1475621063 tariff13))))
        (.offset 5215925873
          (.leaf ⟨4875129191,5215925873,14784,16812,89250,92000,155430589643,822457880319,
              1002531179,1028925871,22718895,0,1500000⟩ (.smooth 2 92 81683960 11799059 28800)
              ⟨4339697000,54264,1062471⟩ 1405674402 1351990979 tariff13)
          (.distance 6963867188
            (.leaf ⟨5215925873,5530973737,13524,15242,89250,92000,124310661482,637180367667,
                1002531179,1028925871,21307311,0,1500000⟩ (.smooth 2 102 81683960 8270098 28800)
                ⟨4328052000,58623,1133006⟩ 1425133709 1397377174 tariff72)
            (.leaf ⟨5215925873,5556722555,13628,15449,89250,92000,126644037800,659208119536,
                1002531179,1028925871,21307311,0,1500000⟩ (.smooth 2 102 81683960 8270098 28800)
                ⟨4348755000,51278,1016968⟩ 1370267164 1343738347 tariff13))))
      (.distance 6912109375
        (.offset 5085820780
          (.leaf ⟨4720181164,5085820780,14891,17018,89250,92000,158377874831,850102461813,
              1002531179,1028925871,36085632,0,1500000⟩ (.smooth 4 87 81683960 14073891 28800)
              ⟨4287939000,65823,1110909⟩ 1484718160 1420812419 tariff13)
          (.leaf ⟨5085820780,5451460397,13428,15556,89250,92000,122191880365,670864675549,
              1002531179,1028925871,34271105,0,1500000⟩ (.smooth 4 98 81683960 9537573 28800)
              ⟨4298291000,62249,1071061⟩ 1469862010 1413126337 tariff111))
        (.offset 5141885764
          (.leaf ⟨4780029107,5141885764,15080,17193,89250,92000,163709368353,874247210056,
              1002531179,1028925871,35890992,0,1500000⟩ (.smooth 4 88 81683960 13587291 28800)
              ⟨4389697000,42496,718970⟩ 1317270311 1275857517 tariff13)
          (.leaf ⟨5141885764,5503742422,13633,15745,89250,92000,126757226003,691914370333,
              1002531179,1028925871,34008840,0,1500000⟩ (.smooth 4 100 81683960 8881910 28800)
              ⟨4389697000,42496,718970⟩ 1317270311 1275857517 tariff56))))

private theorem partsharpH3 : Safe refined ⟨210000000,290000000,3375000000,6750000000,
    6808593750,7015625000,89250,92000⟩ :=
    verified cellssharpH3 (by decide +kernel)

private def cellssharpH4 : Cover 7240 :=
    (.distance 6912109375
      (.offset 5161001396
        (.leaf ⟨4816775942,5161001396,14590,16632,92000,101000,176594107566,1634291867608,
            924412653,1002531597,21539995,0,4500000⟩ (.smooth 2 90 77671225 11073475 22935)
            ⟨4237939000,83628,1633344⟩ 1616668410 1534247288 tariff13)
        (.source 96500
          (.distance 6860351562
            (.risk 225000000
              (.leaf ⟨5161001396,5479481935,13316,15048,92000,96500,139667037821,867552306612,
                  961981180,1002531597,18140157,0,4500000⟩ (.smooth 1 101 77671225 7428331 22935)
                  ⟨4221118000,94185,1815226⟩ 1663788746 1618447046 tariff71)
              (.leaf ⟨5161001396,5452397720,13424,15048,92000,96500,142495637971,867552306612,
                  961981180,1002531597,20081937,0,4500000⟩ (.smooth 2 101 77671225 7428331 22935)
                  ⟨4246118000,84215,1515286⟩ 1593131857 1553105767 tariff29))
            (.risk 225000000
              (.leaf ⟨5161001396,5505226849,13420,15255,92000,96500,142389937875,899570032849,
                  961981180,1002531597,18140157,0,4500000⟩ (.smooth 1 101 77671225 7428331 22935)
                  ⟨4277173000,70880,1345207⟩ 1511020015 1476826038 tariff29)
              (.leaf ⟨5161001396,5478343623,13528,15255,92000,96500,145269424945,899570032849,
                  961981180,1002531597,20081937,0,4500000⟩ (.smooth 2 101 77671225 7428331 22935)
                  ⟨4271997000,71972,1342673⟩ 1511783457 1475621063 tariff13)))
          (.distance 6860351562
            (.leaf ⟨5161001396,5479481935,13316,15048,96500,101000,179712801408,1221187794866,
                924412653,961981589,18139757,0,4500000⟩ (.smooth 2 101 71688066 5881412 15817)
                ⟨4210767000,99093,1869309⟩ 1678260620 1627316368 tariff29)
            (.risk 225000000
              (.leaf ⟨5161001396,5505226849,13420,15255,96500,101000,183414453009,1269016274862,
                  924412653,961981589,16347555,0,4500000⟩ (.smooth 1 101 71688066 5881412 15817)
                  ⟨4246997000,80492,1608980⟩ 1572760933 1531788616 tariff72)
              (.leaf ⟨5161001396,5478343623,13528,15255,96500,101000,187333648523,1269016274862,
                  924412653,961981589,18139757,0,4500000⟩ (.smooth 2 101 71688066 5881412 15817)
                  ⟨4271997000,71972,1342673⟩ 1511783457 1475621063 tariff13)))))
      (.offset 5215925873
        (.source 96500
          (.leaf ⟨4875129191,5215925873,14784,16812,92000,96500,182949682736,1177625618157,
              961981180,1002531597,21231226,0,4500000⟩ (.smooth 2 92 77671225 10301553 22935)
              ⟨4339697000,54264,1062471⟩ 1405674402 1351990979 tariff56)
          (.leaf ⟨4875129191,5215925873,14784,16812,96500,101000,239027560277,1688675356282,
              924412653,961981589,19089157,0,4500000⟩ (.smooth 2 92 71688066 8254913 15817)
              ⟨4339697000,54264,1062471⟩ 1405674402 1351990979 tariff26))
        (.source 96500
          (.distance 6963867188
            (.risk 225000000
              (.leaf ⟨5215925873,5530973737,13524,15242,92000,96500,145161824739,897527620347,
                  961981180,1002531597,18033608,0,4500000⟩ (.smooth 1 102 77671225 7161959 22935)
                  ⟨4328052000,57049,1084050⟩ 1414189915 1386616175 tariff73)
              (.leaf ⟨5215925873,5504288538,13631,15242,92000,96500,148065645032,897527620347,
                  961981180,1002531597,19975389,0,4500000⟩ (.smooth 2 102 77671225 7161959 22935)
                  ⟨4322876000,57952,1082467⟩ 1415015848 1385843205 tariff13))
            (.risk 225000000
              (.leaf ⟨5215925873,5556722555,13628,15449,92000,96500,147983503420,930562787400,
                  961981180,1002531597,18033608,0,4500000⟩ (.smooth 1 102 77671225 7161959 22935)
                  ⟨4348755000,52171,1045465⟩ 1376500981 1349844167 tariff56)
              (.leaf ⟨5215925873,5530232488,13734,15449,92000,96500,150911528386,930562787400,
                  961981180,1002531597,19975389,0,4500000⟩ (.smooth 2 102 77671225 7161959 22935)
                  ⟨4373755000,46520,869998⟩ 1335489921 1312027674 tariff26)))
          (.distance 6963867188
            (.risk 225000000
              (.leaf ⟨5215925873,5530973737,13524,15242,96500,101000,187187111245,1265961982756,
                  924412653,961981589,16260166,0,4500000⟩ (.smooth 1 102 71688066 5662940 15817)
                  ⟨4297876000,64902,1298974⟩ 1465105662 1432006838 tariff13)
              (.leaf ⟨5215925873,5504288538,13631,15242,96500,101000,191144030589,1265961982756,
                  924412653,961981589,18052368,0,4500000⟩ (.smooth 2 102 71688066 5662940 15817)
                  ⟨4322876000,57952,1082467⟩ 1415015848 1385843205 tariff13))
            (.risk 225000000
              (.leaf ⟨5215925873,5556722555,13628,15449,96500,101000,191032034225,1315418147392,
                  924412653,961981589,16260166,0,4500000⟩ (.smooth 1 102 71688066 5662940 15817)
                  ⟨4378931000,45775,870905⟩ 1334656099 1312489891 tariff56)
              (.leaf ⟨5215925873,5530232488,13734,15449,96500,101000,195026584608,1315418147392,
                  924412653,961981589,18052368,0,4500000⟩ (.smooth 2 102 71688066 5662940 15817)
                  ⟨4373755000,46520,869998⟩ 1335489921 1312027674 tariff26))))))

private theorem partsharpH4 : Safe refined ⟨210000000,240000000,3375000000,6750000000,
    6808593750,7015625000,92000,101000⟩ :=
    verified cellssharpH4 (by decide +kernel)

private def cellssharpH5 : Cover 7240 :=
    (.distance 6912109375
      (.offset 5085820780
        (.leaf ⟨4720181164,5085820780,14891,17018,92000,101000,186544787207,1752973206844,
            924412653,1002531597,33890559,0,4500000⟩ (.smooth 4 87 77671225 12337730 22935)
            ⟨4287939000,65823,1110909⟩ 1484718160 1420812419 tariff26)
        (.risk 265000000
          (.leaf ⟨5085820780,5451460397,13428,15556,92000,101000,142601410577,1341681521537,
              924412653,1002531597,24891316,0,4500000⟩ (.smooth 3 98 77671225 8286539 22935)
              ⟨4287939000,67504,1156407⟩ 1496374011 1432013150 tariff13)
          (.leaf ⟨5085820780,5406655020,13607,15556,92000,101000,147409690127,1341681521537,
              924412653,1002531597,32270082,0,4500000⟩ (.smooth 4 98 77671225 8286539 22935)
              ⟨4312939000,58775,927064⟩ 1432335866 1376009318 tariff13)))
      (.offset 5141885764
        (.leaf ⟨4780029107,5141885764,15080,17193,92000,101000,193054789257,1809371902408,
            924412653,1002531597,33716058,0,4500000⟩ (.smooth 4 88 77671225 11901477 22935)
            ⟨4389697000,42496,718970⟩ 1317270311 1275857517 tariff15)
        (.risk 265000000
          (.leaf ⟨5141885764,5503742422,13633,15745,92000,101000,148120429511,1389267106963,
              924412653,1002531597,24658431,0,4500000⟩ (.smooth 3 100 77671225 7704326 22935)
              ⟨4364697000,46194,821391⟩ 1345889089 1299254279 tariff74)
          (.leaf ⟨5141885764,5459592312,13810,15745,92000,101000,153043716000,1389267106963,
              924412653,1002531597,32037197,0,4500000⟩ (.smooth 4 100 77671225 7704326 22935)
              ⟨4414697000,37842,598321⟩ 1282207290 1245805384 tariff15))))

private theorem partsharpH5 : Safe refined ⟨240000000,290000000,3375000000,6750000000,
    6808593750,7015625000,92000,101000⟩ :=
    verified cellssharpH5 (by decide +kernel)

private def cellssharpH6 : Cover 7240 :=
    (.risk 240000000
      (.distance 6912109375
        (.offset 5161001396
          (.leaf ⟨4816775942,5161001396,14590,16632,101000,110000,300444928300,3360725547367,
              857051348,924413065,17467987,0,4500000⟩ (.smooth 2 90 66343121 7153942 10923)
              ⟨4237939000,83628,1633344⟩ 1616668410 1534247288 tariff13)
          (.source 104878
            (.distance 6860351562
              (.leaf ⟨5161001396,5479481935,13316,15048,101000,104878,231378976704,1641224248308,
                  894196942,924413065,16470361,0,4500000⟩ (.smooth 2 101 66343121 4659877 10923)
                  ⟨4221118000,92643,1767074⟩ 1653279850 1608115574 tariff29)
              (.leaf ⟨5161001396,5505226849,13420,15255,101000,104878,236402363225,1708727047936,
                  894196942,924413065,16470361,0,4500000⟩ (.smooth 2 101 66343121 4659877 10923)
                  ⟨4268892000,73762,1374591⟩ 1519794883 1482240878 tariff73))
            (.leaf ⟨5161001396,5505226849,13213,15255,104878,108755,281476318715,2302534852057,
                865807601,894197363,15214375,0,4500000⟩ (.smooth 2 101 62184027 3814855 7947)
                ⟨4237939000,83628,1633344⟩ 1616668410 1534247288 tariff13)))
        (.offset 5215925873
          (.leaf ⟨4875129191,5215925873,14784,16812,101000,110000,312523412388,3485846979449,
              857051348,924413065,17254311,0,4500000⟩ (.smooth 2 92 66343121 6619753 10923)
              ⟨4339697000,54264,1062471⟩ 1405674402 1351990979 tariff43)
          (.source 104974
            (.distance 6963867188
              (.risk 225000000
                (.leaf ⟨5215925873,5530973737,13524,15242,101000,104974,241528104053,1717024894560,
                    893472690,924413065,14740140,0,4500000⟩ (.smooth 1 102 66343121 4480770 10923)
                    ⟨4297876000,64902,1298974⟩ 1465105662 1432006838 tariff13)
                (.leaf ⟨5215925873,5504288538,13631,15242,101000,104974,246910577272,1717024894560,
                    893472690,924413065,16398718,0,4500000⟩ (.smooth 2 102 66343121 4480770 10923)
                    ⟨4322876000,57952,1082467⟩ 1415015848 1385843205 tariff26))
              (.risk 225000000
                (.offset 5386324214
                  (.leaf ⟨5215925873,5386324214,14310,15449,101000,104974,283782943107,
                      1787557597529,
                      893472690,924413065,14740140,0,4500000⟩ (.smooth 1 102 66343121 4480770 10923)
                      ⟨4348755000,52171,1045465⟩ 1376500981 1349844167 tariff26)
                  (.leaf ⟨5386324214,5556722555,13628,14768,101000,104974,246758143292,
                      1565216724076,
                      893472690,924413065,14363436,0,4500000⟩ (.smooth 1 108 66343121 3539011 10923)
                      ⟨4345649000,53340,1066056⟩ 1381497320 1353827141 tariff26))
                (.leaf ⟨5215925873,5530232488,13734,15449,101000,104974,252198135118,1787557597529,
                    893472690,924413065,16398718,0,4500000⟩ (.smooth 2 102 66343121 4480770 10923)
                    ⟨4373755000,46520,869998⟩ 1335489921 1312027674 tariff26)))
            (.distance 6963867188
              (.leaf ⟨5215925873,5530973737,13524,15242,104974,108742,302644915252,2294149419765,
                  865899929,893473111,15125096,0,4500000⟩ (.smooth 2 102 62085875 3645796 7885)
                  ⟨4328052000,58623,1133006⟩ 1425133709 1397377174 tariff56)
              (.risk 225000000
                (.leaf ⟨5215925873,5556722555,13628,15449,104974,108949,309498438837,2431492343410,
                    864432001,893473111,13572950,0,4500000⟩ (.smooth 1 102 62085875 3645796 7885)
                    ⟨4348755000,52171,1045465⟩ 1376500981 1349844167 tariff26)
                (.leaf ⟨5215925873,5530232488,13734,15449,104974,108949,316634528296,2431492343410,
                    864432001,893473111,15125096,0,4500000⟩ (.smooth 2 102 62085875 3645796 7885)
                    ⟨4373755000,46520,869998⟩ 1335489921 1312027674 tariff15))))))
      (.distance 6912109375
        (.offset 5085820780
          (.leaf ⟨4720181164,5085820780,14891,17018,101000,110000,319378861104,3634422914561,
              857051348,924413065,27937689,0,4500000⟩ (.smooth 4 87 66343121 8034882 10923)
              ⟨4287939000,65823,1110909⟩ 1484718160 1420812419 tariff7)
          (.risk 265000000
            (.leaf ⟨5085820780,5451460397,13428,15556,101000,109056,236792992529,2505780081613,
                863675071,924413065,20517194,0,4500000⟩ (.smooth 3 98 66343121 5240136 10923)
                ⟨4287939000,67504,1156407⟩ 1496374011 1432013150 tariff26)
            (.leaf ⟨5085820780,5406655020,13607,15556,101000,109056,245693578797,2505780081613,
                863675071,924413065,26819790,0,4500000⟩ (.smooth 4 98 66343121 5240136 10923)
                ⟨4312939000,58775,927064⟩ 1432335866 1376009318 tariff15)))
        (.offset 5141885764
          (.leaf ⟨4780029107,5141885764,15080,17193,101000,110000,331834190820,3765305187499,
              857051348,924413065,27815770,0,4500000⟩ (.smooth 4 88 66343121 7730086 10923)
              ⟨4389697000,42496,718970⟩ 1317270311 1275857517 tariff7)
          (.risk 265000000
            (.leaf ⟨5141885764,5503742422,13633,15745,101000,109245,247012249077,2642764345368,
                862341139,924413065,20359524,0,4500000⟩ (.smooth 3 100 66343121 4845962 10923)
                ⟨4400049000,41002,716119⟩ 1313211210 1276271706 tariff43)
            (.leaf ⟨5141885764,5459592312,13810,15745,101000,109245,256167648737,2642764345368,
                862341139,924413065,26662121,0,4500000⟩ (.smooth 4 100 66343121 4845962 10923)
                ⟨4414697000,37842,598321⟩ 1282207290 1245805384 tariff15)))))

private theorem partsharpH6 : Safe refined ⟨210000000,290000000,3375000000,6750000000,
    6808593750,7015625000,101000,110000⟩ :=
    verified cellssharpH6 (by decide +kernel)

private def cellssharpH7 : Cover 7240 :=
    (.distance 6808593750
      (.source 92000
        (.distance 6705078125
          (.leaf ⟨4479883569,5254496144,13388,17151,89250,92000,121318883138,868396347163,
              1002531179,1028925871,62278534,0,1500000⟩ (.smooth 7 79 81683960 18624631 28800)
              ⟨4184424000,104869,1399257⟩ 1744892090 1653223535 tariff19)
          (.leaf ⟨4542211093,5308201803,13587,17316,89250,92000,125719388987,891588395191,
              1002531179,1028925871,61776131,0,1500000⟩ (.smooth 7 81 81683960 17368625 28800)
              ⟨4261182000,72664,1004867⟩ 1525700185 1458471506 tariff13))
        (.source 101000
          (.distance 6705078125
            (.leaf ⟨4479883569,5254496144,13388,17151,92000,101000,141546942006,1795684771500,
                924412653,1002531597,59490197,0,4500000⟩ (.smooth 7 79 77671225 16433573 22935)
                ⟨4184424000,104869,1399257⟩ 1744892090 1653223535 tariff29)
            (.leaf ⟨4542211093,5308201803,13587,17316,92000,101000,146865113462,1850014281311,
                924412653,1002531597,59036947,0,4500000⟩ (.smooth 7 81 77671225 15300448 22935)
                ⟨4271533000,68785,969322⟩ 1509801869 1450004699 tariff13))
          (.distance 6705078125
            (.leaf ⟨4479883569,5254496144,13388,17151,101000,110000,234845893553,3733494739005,
                857051348,924413065,51897303,0,4500000⟩ (.smooth 7 79 66343121 10933492 10923)
                ⟨4184424000,104869,1399257⟩ 1744892090 1653223535 tariff13)
            (.leaf ⟨4542211093,5308201803,13587,17316,101000,110000,244683721341,3859938620222,
                857051348,924413065,51574055,0,4500000⟩ (.smooth 7 81 66343121 10125373 10923)
                ⟨4261182000,72664,1004867⟩ 1525700185 1458471506 tariff26))))
      (.source 92000
        (.distance 6912109375
          (.leaf ⟨4604189304,5361849643,13786,17482,89250,92000,130266020199,915487047230,
              1002531179,1028925871,61306654,0,1500000⟩ (.smooth 7 83 81683960 16194931 28800)
              ⟨4362939000,47097,652847⟩ 1345526693 1301790276 tariff13)
          (.leaf ⟨4665834454,5415442201,13986,17650,89250,92000,134987155398,940264067638,
              1002531179,1028925871,60868011,0,1500000⟩ (.smooth 7 85 81683960 15098323 28800)
              ⟨4439697000,32068,460894⟩ 1239535204 1208023476 tariff15))
        (.source 101000
          (.distance 6912109375
            (.leaf ⟨4604189304,5361849643,13786,17482,92000,101000,152367405370,1906207938842,
                924412653,1002531597,58614107,0,4500000⟩ (.smooth 7 83 77671225 14243348 22935)
                ⟨4362939000,47097,652847⟩ 1345526693 1301790276 tariff74)
            (.leaf ⟨4665834454,5415442201,13986,17650,92000,101000,158088722358,1964686257946,
                924412653,1002531597,58219696,0,4500000⟩ (.smooth 7 85 77671225 13257322 22935)
                ⟨4439697000,32068,460894⟩ 1239535204 1208023476 tariff44))
          (.distance 6912109375
            (.leaf ⟨4604189304,5361849643,13786,17482,101000,110000,254907820361,3991208948461,
                857051348,924413065,51274141,0,4500000⟩ (.smooth 7 83 66343121 9375588 10923)
                ⟨4362939000,47097,652847⟩ 1345526693 1301790276 tariff15)
            (.risk 315000000
              (.leaf ⟨4732457894,5415442201,13986,17383,101000,110000,265586730061,3912424376779,
                  857051348,924413065,31432836,0,4500000⟩ (.smooth 5 87 66343121 8034882 10923)
                  ⟨4439697000,33055,483394⟩ 1246494860 1214689227 tariff7)
              (.leaf ⟨4665834454,5371292091,14163,17650,101000,110000,275386764521,4128330619355,
                  857051348,924413065,50995919,0,4500000⟩ (.smooth 7 85 66343121 8680033 10923)
                  ⟨4464697000,28769,388839⟩ 1214550665 1186817326 tariff7))))))

private theorem partsharpH7 : Safe refined ⟨290000000,350000000,3375000000,6750000000,
    6601562500,7015625000,89250,110000⟩ :=
    verified cellssharpH7 (by decide +kernel)

private def cellssharpH8 : Cover 7240 :=
    (.risk 400000000
      (.distance 6394531250
        (.offset 4548367740
          (.leaf ⟨4119883486,4548367740,14556,17349,89250,110000,149317493767,3885706426464,
              857051348,1028925871,30354355,275668164,4500000⟩ (.cone 14494 1612596386 1669715)
              ⟨3936035000,288357,3108824⟩ 3042163134 2606148085 tariff13)
          (.leaf ⟨4548367740,4976851994,12842,15635,89250,109135,109961285779,2562125821937,
              863117026,1028925871,22715941,257782438,4500000⟩ (.cone 15554 1443082891 1232785)
              ⟨3936035000,288357,3108824⟩ 3042163134 2606148085 tariff36))
        (.source 92000
          (.offset 4669530466
            (.leaf ⟨4250874923,4669530466,14900,17653,89250,92000,158628099703,940711989841,
                1002531179,1028925871,27754336,270172488,1500000⟩ (.cone 14805 1557528669 1527926)
                ⟨4114551000,136729,1529116⟩ 2003098430 1783412785 tariff13)
            (.distance 6498046875
              (.leaf ⟨4669530466,5032580682,13447,15565,89250,92000,122608571554,671853651097,
                  1002531179,1028925871,20964490,252815025,1500000⟩ (.cone 15875 1400345811 1123999)
                  ⟨4055908000,175214,1937792⟩ 2203713954 2059624495 tariff19)
              (.leaf ⟨4669530466,5088186008,13639,15979,89250,92000,126893174449,718809166387,
                  1002531179,1028925871,20964490,252815025,1500000⟩ (.cone 15875 1400345811 1123999)
                  ⟨4157666000,116332,1289503⟩ 1811041282 1715017984 tariff19)))
          (.offset 4669530466
            (.leaf ⟨4250874923,4669530466,14900,17653,92000,110000,186850133420,4130819034749,
                857051348,1002531597,26877680,263241953,4500000⟩ (.cone 14805 1557528669 1323780)
                ⟨4114551000,136729,1529116⟩ 2003098430 1783412785 tariff13)
            (.source 100740
              (.distance 6498046875
                (.leaf ⟨4669530466,5032580682,13447,15565,92000,100740,143104822064,1317164875052,
                    926507623,1002531597,20299023,246329748,4500000⟩ (.cone 15875 1400345811 967229)
                    ⟨4055908000,175214,1937792⟩ 2203713954 2059624495 tariff19)
                (.leaf ⟨4669530466,5088186008,13639,15979,92000,100740,148284895355,1421131695024,
                    926507623,1002531597,20299023,246329748,4500000⟩ (.cone 15875 1400345811 967229)
                    ⟨4157666000,116332,1289503⟩ 1811041282 1715017984 tariff29))
              (.leaf ⟨4669530466,5088186008,13225,15979,100740,109479,223783671574,2823119152505,
                  860695025,926508036,18469399,227650173,4500000⟩ (.cone 15875 1400345811 602807)
                  ⟨4114551000,136729,1529116⟩ 2003098430 1783412785 tariff13)))))
      (.distance 6394531250
        (.offset 4393018514
          (.leaf ⟨3905978742,4393018514,15177,17750,89250,110000,166509086529,4212042524629,
              857051348,1028925871,42728810,265598870,4500000⟩ (.cone 14706 1968005637 1571742)
              ⟨3986035000,225629,2103894⟩ 2597670663 2257170627 tariff7)
          (.leaf ⟨4393018514,4880058285,13229,16257,89250,109757,117905050390,3053973886736,
              858747137,1028925871,31372899,248809242,4500000⟩ (.cone 15800 1742382024 1148548)
              ⟨3986035000,225629,2103894⟩ 2597670663 2257170627 tariff29))
        (.offset 4519293514
          (.leaf ⟨4044187656,4519293514,15500,17750,89250,110000,176151387488,4212042524629,
              857051348,1028925871,39114199,260895858,4500000⟩ (.cone 14999 1899630693 1445481)
              ⟨4164551000,106064,1025130⟩ 1777939634 1607961311 tariff15)
          (.risk 450000000
            (.leaf ⟨4519293514,4994399373,13600,16580,89250,110000,126011896989,3325374802435,
                857051348,1028925871,26844007,249299516,4500000⟩ (.cone 16109 1607974324 1050639)
                ⟨4185254000,97427,987066⟩ 1739359037 1603270402 tariff72)
            (.leaf ⟨4519293514,4900612738,13975,16580,89250,110000,134723465620,3325374802435,
                857051348,1028925871,30595197,240627050,4500000⟩ (.cone 16716 1756725641 881376)
                ⟨4189551000,93495,842051⟩ 1685505698 1536148724 tariff15)))))

private theorem partsharpH8 : Safe refined ⟨350000000,500000000,3375000000,6750000000,
    6187500000,6601562500,89250,110000⟩ :=
    verified cellssharpH8 (by decide +kernel)

private def cellssharpH9 : Cover 7240 :=
    (.distance 6808593750
      (.source 92000
        (.offset 4789529392
          (.leaf ⟨4380009910,4789529392,15248,17750,89250,92000,168586118867,955299516328,
              1002531179,1028925871,25428507,264769292,1500000⟩ (.cone 15124 1506112472 1394667)
              ⟨4293066000,62426,724518⟩ 1474019465 1367479254 tariff13)
          (.leaf ⟨4789529392,5199048875,13610,16327,89250,92000,126237328219,760570301683,
              1002531179,1028925871,19379349,247959328,1500000⟩ (.cone 16201 1360045795 1023090)
              ⟨4293066000,62426,724518⟩ 1474019465 1367479254 tariff73))
        (.offset 4789529392
          (.source 101000
            (.leaf ⟨4380009910,4789529392,15248,17750,92000,101000,199016836750,2000279640264,
                924412653,1002531597,24623456,257977362,4500000⟩ (.cone 15124 1506112472 1205882)
                ⟨4293066000,62426,724518⟩ 1474019465 1367479254 tariff43)
            (.leaf ⟨4380009910,4789529392,15248,17750,101000,110000,343287017012,4212042524629,
                857051348,924413065,22346479,237875439,4500000⟩ (.cone 15124 1506112472 752853)
                ⟨4293066000,62426,724518⟩ 1474019465 1367479254 tariff7))
          (.source 100914
            (.distance 6705078125
              (.leaf ⟨4789529392,5143673633,13831,15913,92000,100914,153637761948,1423281088049,
                  925104613,1002531597,18764209,241598610,4500000⟩ (.cone 16201 1360045795 878573)
                  ⟨4234424000,80992,929457⟩ 1575171789 1504435626 tariff13)
              (.leaf ⟨4789529392,5199048875,14024,16327,92000,100914,159197958317,1535357220223,
                  925104613,1002531597,18764209,241598610,4500000⟩ (.cone 16201 1360045795 878573)
                  ⟨4311182000,55856,663876⟩ 1403997181 1352394883 tariff26))
            (.distance 6705078125
              (.leaf ⟨4789529392,5143673633,13831,15913,100914,109413,256007411174,2771001741908,
                  861158708,925105025,17043891,222939695,4500000⟩ (.cone 16201 1360045795 538809)
                  ⟨4234424000,80992,929457⟩ 1575171789 1504435626 tariff13)
              (.leaf ⟨4789529392,5199048875,14024,16327,100914,109827,266333753296,3115110522662,
                  858257984,925105025,17043891,222939695,4500000⟩ (.cone 16201 1360045795 538809)
                  ⟨4311182000,55856,663876⟩ 1403997181 1352394883 tariff15)))))
      (.source 92000
        (.offset 4908473063
          (.leaf ⟨4507464189,4908473063,15600,17750,89250,92000,179238772104,955299516328,
              1002531179,1028925871,23343841,259471979,1500000⟩ (.cone 15448 1457996271 1270906)
              ⟨4471582000,27444,330699⟩ 1215518643 1165785610 tariff7)
          (.leaf ⟨4908473063,5309481937,13996,16679,89250,92000,135227284406,805046430892,
              1002531179,1028925871,17942163,243218956,1500000⟩ (.cone 16531 1321977925 929935)
              ⟨4471582000,27444,330699⟩ 1215518643 1165785610 tariff15))
        (.offset 4908473063
          (.source 101000
            (.leaf ⟨4507464189,4908473063,15600,17750,92000,101000,212063602440,2000279640264,
                924412653,1002531597,22603586,252815936,4500000⟩ (.cone 15448 1457996271 1096615)
                ⟨4471582000,27444,330699⟩ 1215518643 1165785610 tariff7)
            (.leaf ⟨4507464189,4908473063,15600,17750,101000,110000,368497116228,4212042524629,
                857051348,924413065,20511914,233116198,4500000⟩ (.cone 15448 1457996271 680014)
                ⟨4471582000,27444,330699⟩ 1215518643 1165785610 tariff51))
          (.source 101000
            (.distance 6912109375
              (.leaf ⟨4908473063,5254316739,14217,16265,92000,101000,164943542475,1528411282155,
                  924412653,1002531597,17372985,236979840,4500000⟩ (.cone 16531 1321977925 796903)
                  ⟨4412939000,36050,429460⟩ 1264406995 1230978862 tariff15)
              (.leaf ⟨4908473063,5309481937,14410,16679,92000,101000,170880142760,1648332937216,
                  924412653,1002531597,17372985,236979840,4500000⟩ (.cone 16531 1321977925 796903)
                  ⟨4489697000,24429,301536⟩ 1182420352 1158465888 tariff7))
            (.distance 6912109375
              (.leaf ⟨4908473063,5254316739,14217,16265,101000,109765,278443583849,3060897930433,
                  858691208,924413065,15768322,218514071,4500000⟩ (.cone 16531 1321977925 483090)
                  ⟨4412939000,36050,429460⟩ 1264406995 1230978862 tariff7)
              (.leaf ⟨4908473063,5309481937,14410,16679,101000,110000,289631408389,3392981553762,
                  857051348,924413065,15768322,218514071,4500000⟩ (.cone 16531 1321977925 483090)
                  ⟨4489697000,24429,301536⟩ 1182420352 1158465888 tariff27))))))

private theorem partsharpH9 : Safe refined ⟨350000000,400000000,3375000000,6750000000,
    6601562500,7015625000,89250,110000⟩ :=
    verified cellssharpH9 (by decide +kernel)

private def cellssharpH10 : Cover 7240 :=
    (.distance 6808593750
      (.offset 4644077158
        (.leaf ⟨4180066214,4644077158,15829,17750,89250,110000,186496588977,4212042524629,
            857051348,1028925871,35876969,256211148,4500000⟩ (.cone 15301 1835863155 1325673)
            ⟨4343066000,48003,481119⟩ 1364381634 1282716836 tariff7)
        (.risk 450000000
          (.source 92000
            (.leaf ⟨4644077158,5108088102,13973,16909,89250,92000,134675572856,835371555743,
                1002531179,1028925871,24806312,244714449,1500000⟩ (.cone 16425 1560520803 958920)
                ⟨4343066000,49552,505545⟩ 1375075974 1292620119 tariff13)
            (.leaf ⟨4644077158,5108088102,13973,16909,92000,110000,157710889080,3555080141794,
                857051348,1002531597,24058204,238436970,4500000⟩ (.cone 16425 1560520803 822295)
                ⟨4363770000,43871,461058⟩ 1344773206 1279677896 tariff15))
          (.leaf ⟨4644077158,5017127329,14337,16909,89250,110000,143654179155,3555080141794,
              857051348,1028925871,28369252,236496292,4500000⟩ (.cone 17021 1706628994 806653)
              ⟨4368066000,42133,393348⟩ 1319692769 1248262303 tariff7)))
      (.risk 450000000
        (.source 92000
          (.leaf ⟨4410679655,5221181716,14349,17750,89250,92000,143959319232,955299516328,
              1002531179,1028925871,28770667,253312665,1500000⟩ (.cone 15842 1651201239 1134737)
              ⟨4521582000,21607,228689⟩ 1169117996 1130952301 tariff7)
          (.offset 4815930685
            (.leaf ⟨4410679655,4815930685,15970,17750,92000,110000,226624591322,4212042524629,
                857051348,1002531597,27903937,246814622,1500000⟩ (.cone 15842 1651201239 976674)
                ⟨4521582000,21607,228689⟩ 1169117996 1130952301 tariff16)
            (.leaf ⟨4815930685,5221181716,14349,17049,92000,110000,168982814703,3657291068454,
                857051348,1002531597,21608169,232350506,4500000⟩ (.cone 16874 1498807502 719859)
                ⟨4521582000,21607,228689⟩ 1169117996 1130952301 tariff27)))
        (.leaf ⟨4371093750,5132881495,14702,17750,89250,110000,153206068487,4212042524629,
            857051348,1028925871,33494342,245542660,1500000⟩ (.cone 16367 1819322169 975150)
            ⟨4546582000,18280,176984⟩ 1143427182 1110549180 tariff16)))

private theorem partsharpH10 : Safe refined ⟨400000000,500000000,3375000000,6750000000,
    6601562500,7015625000,89250,110000⟩ :=
    verified cellssharpH10 (by decide +kernel)

private def cellssharpH11 : Cover 7240 :=
    (.risk 240000000
      (.distance 7119140625
        (.offset 5270745592
          (.leaf ⟨4933265368,5270745592,14979,16994,89250,92000,160840129516,846838846528,
              1002531179,1028925871,22554875,0,1500000⟩ (.smooth 2 93 81683960 11389008 28800)
              ⟨4416455000,36919,750869⟩ 1281022722 1242338750 tariff43)
          (.distance 7067382812
            (.leaf ⟨5270745592,5582473261,13732,15437,89250,92000,129017566996,657912426947,
                1002531179,1028925871,21078988,0,1500000⟩ (.smooth 2 104 81683960 7699291 28800)
                ⟨4399634000,41104,816201⟩ 1298872578 1277566905 tariff26)
            (.leaf ⟨5270745592,5608225817,13836,15644,89250,92000,131431874740,680591867592,
                1002531179,1028925871,21078988,0,1500000⟩ (.smooth 2 104 81683960 7699291 28800)
                ⟨4450513000,32847,653057⟩ 1240490307 1223432439 tariff43)))
        (.offset 5325465277
          (.leaf ⟨4991194242,5325465277,15174,17176,89250,92000,166421843490,871874704758,
              1002531179,1028925871,22243266,0,1500000⟩ (.smooth 2 95 81683960 10609986 28800)
              ⟨4518213000,23480,478737⟩ 1181117166 1156421442 tariff15)
          (.leaf ⟨5325465277,5659736312,13837,15839,89250,92000,131455289229,702606095134,
              1002531179,1028925871,20866000,0,1500000⟩ (.smooth 2 106 81683960 7166821 28800)
              ⟨4497510000,24825,469475⟩ 1181343234 1150463886 tariff15)))
      (.distance 7119140625
        (.leaf ⟨4839614288,5556009336,13838,17369,89250,92000,131478707546,899156417106,
            1002531179,1028925871,35521108,0,1500000⟩ (.smooth 4 90 81683960 12662580 28800)
            ⟨4466455000,28811,505954⟩ 1218988312 1189264898 tariff15)
        (.leaf ⟨4898948545,5608261782,14043,17545,89250,92000,136361151895,924708147768,
            1002531179,1028925871,35175699,0,1500000⟩ (.smooth 4 92 81683960 11799059 28800)
            ⟨4568213000,18230,320937⟩ 1140421711 1121544561 tariff7)))

private theorem partsharpH11 : Safe refined ⟨210000000,290000000,3375000000,6750000000,
    7015625000,7222656250,89250,92000⟩ :=
    verified cellssharpH11 (by decide +kernel)

private def cellssharpH12 : Cover 7240 :=
    (.distance 7119140625
      (.offset 5270745592
        (.source 96500
          (.leaf ⟨4933265368,5270745592,14979,16994,92000,96500,189550263369,1214836167747,
              961981180,1002531597,21084789,0,4500000⟩ (.smooth 2 93 77671225 9935460 22935)
              ⟨4416455000,36919,750869⟩ 1281022722 1242338750 tariff43)
          (.leaf ⟨4933265368,5270745592,14979,16994,96500,101000,248154865462,1745366980526,
              924412653,961981589,18967565,0,4500000⟩ (.smooth 2 93 71688066 7950933 15817)
              ⟨4451807000,32761,654798⟩ 1254447803 1223873385 tariff15))
        (.source 96500
          (.distance 7067382812
            (.risk 225000000
              (.leaf ⟨5270745592,5582473261,13732,15437,92000,96500,150855790667,928617508109,
                  961981180,1002531597,17831539,0,4500000⟩ (.smooth 1 104 77671225 6656786 22935)
                  ⟨4399634000,41808,838846⟩ 1303822965 1282420799 tariff26)
              (.leaf ⟨5270745592,5556175494,13837,15437,92000,96500,153807880249,928617508109,
                  961981180,1002531597,19773319,0,4500000⟩ (.smooth 2 104 77671225 6656786 22935)
                  ⟨4424634000,37228,697085⟩ 1270355006 1251543825 tariff15))
            (.risk 225000000
              (.leaf ⟨5270745592,5608225817,13836,15644,92000,96500,153779515118,962704712149,
                  961981180,1002531597,17831539,0,4500000⟩ (.smooth 1 104 77671225 6656786 22935)
                  ⟨4425513000,35457,738162⟩ 1260119592 1240932178 tariff43)
              (.leaf ⟨5270745592,5582117576,13941,15644,92000,96500,156784389367,962704712149,
                  961981180,1002531597,19773319,0,4500000⟩ (.smooth 2 104 77671225 6656786 22935)
                  ⟨4450513000,31576,613261⟩ 1231479467 1214616088 tariff15)))
          (.distance 7067382812
            (.risk 225000000
              (.leaf ⟨5270745592,5582473261,13732,15437,96500,101000,194950500216,1312502739288,
                  924412653,961981589,16094772,0,4500000⟩ (.smooth 1 104 71688066 5249454 15817)
                  ⟨4399634000,41808,838846⟩ 1303822965 1282420799 tariff74)
              (.leaf ⟨5270745592,5556175494,13837,15437,96500,101000,198982572655,1312502739288,
                  924412653,961981589,17886974,0,4500000⟩ (.smooth 2 104 71688066 5249454 15817)
                  ⟨4424634000,37228,697085⟩ 1270355006 1251543825 tariff15))
            (.risk 225000000
              (.offset 5439485704
                (.leaf ⟨5270745592,5439485704,14511,15644,96500,101000,226773919876,1363645954331,
                    924412653,961981589,16094772,0,4500000⟩ (.smooth 1 104 71688066 5249454 15817)
                    ⟨4425513000,35457,738162⟩ 1260119592 1240932178 tariff15)
                (.leaf ⟨5439485704,5608225817,13836,14969,96500,101000,198943807916,1203380995257,
                    924412653,961981589,15666093,0,4500000⟩ (.smooth 1 110 71688066 4177757 15817)
                    ⟨4415161000,38010,781039⟩ 1270210710 1248474150 tariff15))
              (.leaf ⟨5270745592,5582117576,13941,15644,96500,101000,203052780273,1363645954331,
                  924412653,961981589,17886974,0,4500000⟩ (.smooth 2 104 71688066 5249454 15817)
                  ⟨4450513000,31576,613261⟩ 1231479467 1214616088 tariff15)))))
      (.offset 5325465277
        (.source 96500
          (.leaf ⟨4991194242,5325465277,15174,17176,92000,96500,196370063013,1253124534982,
              961981180,1002531597,20806931,0,4500000⟩ (.smooth 2 95 77671225 9240815 22935)
              ⟨4518213000,23480,478737⟩ 1181117166 1156421442 tariff62)
          (.leaf ⟨4991194242,5325465277,15174,17176,96500,101000,257606018040,1803820257933,
              924412653,961981589,18737320,0,4500000⟩ (.smooth 2 95 71688066 7375319 15817)
              ⟨4518213000,23480,478737⟩ 1181117166 1156421442 tariff7))
        (.source 96500
          (.distance 7170898438
            (.risk 225000000
              (.leaf ⟨5325465277,5633980180,13940,15632,92000,96500,156755517444,960697578391,
                  961981180,1002531597,17643356,0,4500000⟩ (.smooth 1 106 77671225 6186329 22935)
                  ⟨4476392000,28305,589997⟩ 1209073264 1193726842 tariff15)
              (.leaf ⟨5325465277,5608058754,14044,15632,92000,96500,159784650495,960697578391,
                  961981180,1002531597,19585137,0,4500000⟩ (.smooth 2 106 77671225 6186329 22935)
                  ⟨4501392000,25171,489478⟩ 1185794156 1172326262 tariff7))
            (.leaf ⟨5325465277,5659736312,14044,15839,92000,96500,159784650495,995866979168,
                961981180,1002531597,19585137,0,4500000⟩ (.smooth 2 106 77671225 6186329 22935)
                ⟨4527271000,22127,457047⟩ 1164652880 1152484639 tariff62))
          (.distance 7170898438
            (.risk 225000000
              (.leaf ⟨5325465277,5633980180,13940,15632,96500,101000,203013276744,1360631238120,
                  924412653,961981589,15941165,0,4500000⟩ (.smooth 1 106 71688066 4865436 15817)
                  ⟨4481567000,27449,577425⟩ 1205771430 1191341797 tariff44)
              (.leaf ⟨5325465277,5608058754,14044,15632,96500,101000,207160247122,1360631238120,
                  924412653,961981589,17733366,0,4500000⟩ (.smooth 2 106 71688066 4865436 15817)
                  ⟨4501392000,25171,489478⟩ 1185794156 1172326262 tariff7))
            (.risk 225000000
              (.leaf ⟨5325465277,5659736312,14044,15839,96500,101000,207160247122,1413514024944,
                  924412653,961981589,15941165,0,4500000⟩ (.smooth 1 106 71688066 4865436 15817)
                  ⟨4527271000,22525,470122⟩ 1167518295 1155283070 tariff7)
              (.leaf ⟨5325465277,5633999047,14147,15839,96500,101000,211345067900,1413514024944,
                  924412653,961981589,17733366,0,4500000⟩ (.smooth 2 106 71688066 4865436 15817)
                  ⟨4552271000,20004,389479⟩ 1148659804 1137936225 tariff7))))))

private theorem partsharpH12 : Safe refined ⟨210000000,240000000,3375000000,6750000000,
    7015625000,7222656250,92000,101000⟩ :=
    verified cellssharpH12 (by decide +kernel)

private def cellssharpH13 : Cover 7240 :=
    (.distance 7119140625
      (.offset 5197811812
        (.leaf ⟨4839614288,5197811812,15271,17369,92000,101000,199846164834,1867786475390,
            924412653,1002531597,33384857,0,4500000⟩ (.smooth 4 90 77671225 11073475 22935)
            ⟨4466455000,28811,505954⟩ 1218988312 1189264898 tariff7)
        (.risk 265000000
          (.leaf ⟨5197811812,5556009336,13838,15936,92000,101000,153836250214,1438946814554,
              924412653,1002531597,24441484,0,4500000⟩ (.smooth 3 102 77671225 7161959 22935)
              ⟨4466455000,29568,527064⟩ 1224412924 1194451362 tariff15)
          (.leaf ⟨5197811812,5512495602,14012,15936,92000,101000,158846898924,1438946814554,
              924412653,1002531597,31820250,0,4500000⟩ (.smooth 4 102 77671225 7161959 22935)
              ⟨4491455000,25622,420353⟩ 1194522422 1168435112 tariff7)))
      (.risk 265000000
        (.leaf ⟨4945077830,5608261782,14043,17361,92000,101000,159755268512,1865093774508,
            924412653,1002531597,25409509,0,4500000⟩ (.smooth 3 94 77671225 9582022 22935)
            ⟨4543213000,19877,367918⟩ 1153569368 1132247389 tariff48)
        (.leaf ⟨4898948545,5565366339,14215,17545,92000,101000,164883033126,1927945583663,
            924412653,1002531597,33076088,0,4500000⟩ (.smooth 4 92 77671225 10301553 22935)
            ⟨4593213000,16168,265893⟩ 1124389407 1107865925 tariff7)))

private theorem partsharpH13 : Safe refined ⟨240000000,290000000,3375000000,6750000000,
    7015625000,7222656250,92000,101000⟩ :=
    verified cellssharpH13 (by decide +kernel)

private def cellssharpH14 : Cover 7240 :=
    (.offset 5270745592
      (.source 105500
        (.leaf ⟨4933265368,5270745592,14979,16994,101000,105500,325122536018,2510974816896,
            889524056,924413065,17153391,0,4500000⟩ (.smooth 2 93 66343121 6367452 10923)
            ⟨4435244000,33513,622873⟩ 1250944738 1214558894 tariff113)
        (.leaf ⟨4933265368,5270745592,14979,16994,105500,110000,426262005354,3616811089807,
            857051348,889524479,15590173,0,4500000⟩ (.smooth 2 93 61552017 5102939 7553)
            ⟨4416455000,36919,750869⟩ 1281022722 1242338750 tariff7))
      (.source 105072
        (.distance 7067382812
          (.risk 225000000
            (.offset 5426609426
              (.leaf ⟨5270745592,5426609426,14356,15437,101000,105072,286459323135,1796950679742,
                  892734495,924413065,14604824,0,4500000⟩ (.smooth 1 104 66343121 4142481 10923)
                  ⟨4399634000,41808,838846⟩ 1303822965 1282420799 tariff15)
              (.leaf ⟨5426609426,5582473261,13732,14814,101000,105072,252094458907,1591153424819,
                  892734495,924413065,14308671,0,4500000⟩ (.smooth 1 109 66343121 3402098 10923)
                  ⟨4396528000,42747,855414⟩ 1307886582 1285669774 tariff112))
            (.leaf ⟨5270745592,5556175494,13837,15437,101000,105072,257591947468,1796950679742,
                892734495,924413065,16263403,0,4500000⟩ (.smooth 2 104 66343121 4142481 10923)
                ⟨4424634000,37228,697085⟩ 1270355006 1251543825 tariff15))
          (.risk 225000000
            (.leaf ⟨5270745592,5608225817,13836,15644,101000,105072,257539063250,1870675791446,
                892734495,924413065,14604824,0,4500000⟩ (.smooth 1 104 66343121 4142481 10923)
                ⟨4455688000,31782,636551⟩ 1236088073 1220051527 tariff15)
            (.leaf ⟨5270745592,5582117576,13941,15644,101000,105072,263147958788,1870675791446,
                892734495,924413065,16263403,0,4500000⟩ (.smooth 2 104 66343121 4142481 10923)
                ⟨4450513000,31576,613261⟩ 1231479467 1214616088 tariff44)))
        (.distance 7067382812
          (.risk 225000000
            (.leaf ⟨5270745592,5582473261,13732,15437,105072,108937,318281017960,2423303727516,
                864516969,892734917,13433203,0,4500000⟩ (.smooth 1 104 61985907 3345322 7822)
                ⟨4399634000,41808,838846⟩ 1303822965 1282420799 tariff43)
            (.leaf ⟨5270745592,5556175494,13837,15437,105072,108937,325548496942,2423303727516,
                864516969,892734917,14982851,0,4500000⟩ (.smooth 2 104 61985907 3345322 7822)
                ⟨4424634000,37228,697085⟩ 1270355006 1251543825 tariff15))
          (.risk 225000000
            (.offset 5439485704
              (.leaf ⟨5270745592,5439485704,14511,15644,105072,109144,376067633953,2568627262386,
                  863053493,892734917,13433203,0,4500000⟩ (.smooth 1 104 61985907 3345322 7822)
                  ⟨4425513000,35457,738162⟩ 1260119592 1240932178 tariff44)
              (.distance 7093261718
                (.leaf ⟨5439485704,5595349310,13888,14866,105072,108366,329134737928,2064756230776,
                    868578467,892734917,13143801,0,4500000⟩ (.smooth 1 110 61985907 2621816 7822)
                    ⟨4417102000,37430,769913⟩ 1267712901 1257627952 tariff15)
                (.leaf ⟨5439485704,5608225817,13940,14969,105072,108469,332829718250,2125140015314,
                    867843154,892734917,13143801,0,4500000⟩ (.smooth 1 110 61985907 2621816 7822)
                    ⟨4455042000,32459,656294⟩ 1232811017 1224288943 tariff44)))
            (.leaf ⟨5270745592,5582117576,13941,15644,105072,109144,332901158274,2568627262386,
                863053493,892734917,14982851,0,4500000⟩ (.smooth 2 104 61985907 3345322 7822)
                ⟨4450513000,31576,613261⟩ 1231479467 1214616088 tariff7)))))

private theorem partsharpH14 : Safe refined ⟨210000000,240000000,3375000000,6750000000,
    7015625000,7119140625,101000,110000⟩ :=
    verified cellssharpH14 (by decide +kernel)

private def cellssharpH15 : Cover 7240 :=
    (.offset 5325465277
      (.source 105500
        (.distance 7170898438
          (.leaf ⟨4991194242,5325465277,15174,16969,101000,105500,338197342401,2498962252511,
              889524056,924413065,16962680,0,4500000⟩ (.smooth 2 95 66343121 5890674 10923)
              ⟨4476392000,27797,573426⟩ 1205439556 1190181428 tariff7)
          (.leaf ⟨5020083834,5325465277,15381,17061,101000,105500,352615868173,2543435364587,
              889524056,924413065,16872621,0,4500000⟩ (.smooth 2 96 66343121 5665528 10923)
              ⟨4527271000,22127,457047⟩ 1164652880 1152484639 tariff27))
        (.distance 7170898438
          (.leaf ⟨4991194242,5325465277,15174,16969,105500,110000,444320367572,3598550924905,
              857051348,889524479,15432268,0,4500000⟩ (.smooth 2 95 61552017 4708176 7553)
              ⟨4476392000,27797,573426⟩ 1205439556 1190181428 tariff48)
          (.leaf ⟨5020083834,5325465277,15381,17061,105500,110000,464279716718,3666179580280,
              857051348,889524479,15357856,0,4500000⟩ (.smooth 2 96 61552017 4522146 7553)
              ⟨4527271000,22127,457047⟩ 1164652880 1152484639 tariff27)))
      (.source 105170
        (.distance 7170898438
          (.risk 225000000
            (.offset 5479722728
              (.leaf ⟨5325465277,5479722728,14557,15632,101000,105170,298434488373,1880596697362,
                  891997457,924413065,14479496,0,4500000⟩ (.smooth 1 106 66343121 3829161 10923)
                  ⟨4476392000,28305,589997⟩ 1209073264 1193726842 tariff7)
              (.source 103085
                (.leaf ⟨5479722728,5633980180,13940,15015,101000,103085,263094003595,1422421141686,
                    907931231,924413065,14205274,0,4500000⟩ (.smooth 1 111 66343121 3143604 10923)
                    ⟨4476392000,28305,589997⟩ 1209073264 1193726842 tariff44)
                (.distance 7145019532
                  (.leaf ⟨5479722728,5621102775,13992,14912,103085,105170,299991022874,
                      1634120691250,
                      891997457,907931651,13622824,0,4500000⟩ (.smooth 1 111 64058988 2805289 9205)
                      ⟨4467981000,29887,615526⟩ 1215258229 1207190379 tariff44)
                  (.leaf ⟨5479722728,5633980180,14044,15015,103085,105170,303280946403,
                      1667420566904,
                      891997457,907931651,13622824,0,4500000⟩ (.smooth 1 111 64058988 2805289 9205)
                      ⟨4480920000,27481,576559⟩ 1198758506 1191131659 tariff62))))
            (.leaf ⟨5325465277,5608058754,14044,15632,101000,105170,268761362675,1880596697362,
                891997457,924413065,16138075,0,4500000⟩ (.smooth 2 106 66343121 3829161 10923)
                ⟨4501392000,25171,489478⟩ 1185794156 1172326262 tariff7))
          (.risk 225000000
            (.offset 5492600795
              (.leaf ⟨5325465277,5492600795,14713,15839,101000,105170,308050991894,1957658692563,
                  891997457,924413065,14479496,0,4500000⟩ (.smooth 1 106 66343121 3829161 10923)
                  ⟨4527271000,22525,470122⟩ 1167518295 1155283070 tariff7)
              (.leaf ⟨5492600795,5659736312,14044,15171,101000,105170,268761362675,1719068955740,
                  891997457,924413065,14205274,0,4500000⟩ (.smooth 1 111 66343121 3143604 10923)
                  ⟨4527271000,22525,470122⟩ 1167518295 1155283070 tariff7))
            (.leaf ⟨5325465277,5633999047,14147,15839,101000,105170,274487111929,1957658692563,
                891997457,924413065,16138075,0,4500000⟩ (.smooth 2 106 66343121 3829161 10923)
                ⟨4552271000,20004,389479⟩ 1148659804 1137936225 tariff7)))
        (.distance 7170898438
          (.risk 225000000
            (.offset 5479722728
              (.leaf ⟨5325465277,5479722728,14557,15632,105170,109132,381984450347,2559962444597,
                  863138204,891997878,13303081,0,4500000⟩ (.smooth 1 106 61886171 3068795 7759)
                  ⟨4476392000,28305,589997⟩ 1209073264 1193726842 tariff7)
              (.distance 7145019532
                (.leaf ⟨5479722728,5621102775,13992,14912,105170,108412,338479856133,2091502207676,
                    868249928,891997878,13077051,0,4500000⟩ (.smooth 1 111 61886171 2503721 7759)
                    ⟨4467981000,29887,615526⟩ 1215258229 1207190379 tariff44)
                (.leaf ⟨5479722728,5633980180,14044,15015,105170,108515,342279174665,2152692581640,
                    867515143,891997878,13077051,0,4500000⟩ (.smooth 1 111 61886171 2503721 7759)
                    ⟨4480920000,27481,576559⟩ 1198758506 1191131659 tariff7)))
            (.leaf ⟨5325465277,5608058754,14044,15632,105170,109132,342279174665,2559962444597,
                863138204,891997878,14850235,0,4500000⟩ (.smooth 2 106 61886171 3068795 7759)
                ⟨4501392000,25171,489478⟩ 1185794156 1172326262 tariff7))
          (.risk 225000000
            (.offset 5492600795
              (.leaf ⟨5325465277,5492600795,14713,15839,105170,109339,394896607940,2713744112983,
                  861679160,891997878,13303081,0,4500000⟩ (.smooth 1 106 61886171 3068795 7759)
                  ⟨4527271000,22525,470122⟩ 1167518295 1155283070 tariff48)
              (.distance 7196777344
                (.leaf ⟨5492600795,5646858027,14096,15067,105170,108567,346118774267,2184282673989,
                    867144632,891997878,13077051,0,4500000⟩ (.smooth 1 111 61886171 2503721 7759)
                    ⟨4518860000,23791,490589⟩ 1172541539 1166107091 tariff7)
                (.leaf ⟨5492600795,5659736312,14148,15171,105170,108671,349999055776,2248904061763,
                    866404513,891997878,13077051,0,4500000⟩ (.smooth 1 111 61886171 2503721 7759)
                    ⟨4531799000,21867,459354⟩ 1159249013 1153168790 tariff48)))
            (.leaf ⟨5325465277,5633999047,14147,15839,105170,109339,349924048815,2713744112983,
                861679160,891997878,14850235,0,4500000⟩ (.smooth 2 106 61886171 3068795 7759)
                ⟨4552271000,20004,389479⟩ 1148659804 1137936225 tariff27)))))

private theorem partsharpH15 : Safe refined ⟨210000000,240000000,3375000000,6750000000,
    7119140625,7222656250,101000,110000⟩ :=
    verified cellssharpH15 (by decide +kernel)

private def cellssharpH16 : Cover 7240 :=
    (.distance 7119140625
      (.offset 5197811812
        (.leaf ⟨4839614288,5197811812,15271,17369,101000,110000,344883531190,3901401993199,
            857051348,924413065,27585313,0,4500000⟩ (.smooth 4 90 66343121 7153942 10923)
            ⟨4466455000,28811,505954⟩ 1218988312 1189264898 tariff48)
        (.risk 265000000
          (.leaf ⟨5197811812,5556009336,13838,15936,101000,109436,257644841889,2789050417492,
              860997068,924413065,20213448,0,4500000⟩ (.smooth 3 102 66343121 4480770 10923)
              ⟨4476807000,27781,503722⟩ 1216224552 1189720793 tariff62)
          (.leaf ⟨5197811812,5512495602,14012,15936,101000,109436,267005459703,2789050417492,
              860997068,924413065,26516044,0,4500000⟩ (.smooth 4 102 66343121 4480770 10923)
              ⟨4491455000,25622,420353⟩ 1194522422 1168435112 tariff7)))
      (.risk 265000000
        (.offset 5276669806
          (.leaf ⟨4945077830,5276669806,15369,17361,101000,110000,351764501265,3895116618750,
              857051348,924413065,20870956,0,1500000⟩ (.smooth 3 94 66343121 6124540 10923)
              ⟨4543213000,19877,367918⟩ 1153569368 1132247389 tariff16)
          (.leaf ⟨5276669806,5608261782,14043,16034,101000,109534,268706326896,2867321259240,
              860308985,924413065,20078132,0,4500000⟩ (.smooth 3 104 66343121 4142481 10923)
              ⟨4543213000,19877,367918⟩ 1153569368 1132247389 tariff27))
        (.leaf ⟨4898948545,5565366339,14215,17545,101000,110000,278329802230,4042119427172,
            857051348,924413065,27371637,0,1500000⟩ (.smooth 4 92 66343121 6619753 10923)
            ⟨4593213000,16168,265893⟩ 1124389407 1107865925 tariff16)))

private theorem partsharpH16 : Safe refined ⟨240000000,290000000,3375000000,6750000000,
    7015625000,7222656250,101000,110000⟩ :=
    verified cellssharpH16 (by decide +kernel)

private def cellssharpH17 : Cover 7240 :=
    (.risk 240000000
      (.distance 7326171875
        (.leaf ⟨5048925003,5711253738,14045,17359,89250,92000,136409594593,897724040849,
            1002531179,1028925871,21952388,0,1500000⟩ (.smooth 2 97 81683960 9882790 28800)
            ⟨4574268000,18121,373965⟩ 1134179787 1111647637 tariff7)
        (.leaf ⟨5106466303,5762777806,14253,17543,89250,92000,141534762339,924414124073,
            1002531179,1028925871,21680902,0,1500000⟩ (.smooth 2 99 81683960 9204075 28800)
            ⟨4696729000,9782,207785⟩ 1077798914 1066863350 tariff7))
      (.leaf ⟨4958043014,5712725669,14039,17750,89250,92000,136264313870,955299516328,
          1002531179,1028925871,34853196,0,1500000⟩ (.smooth 4 94 81683960 10992801 28800)
          ⟨4687207000,10062,159072⟩ 1077084822 1049521964 tariff7))

private theorem partsharpH17 : Safe refined ⟨210000000,290000000,3375000000,6750000000,
    7222656250,7429687500,89250,92000⟩ :=
    verified cellssharpH17 (by decide +kernel)

private def cellssharpH18 : Cover 7240 :=
    (.risk 240000000
      (.distance 7326171875
        (.offset 5380089370
          (.leaf ⟨5048925003,5380089370,15370,17359,92000,101000,203452417650,1864421161934,
              924412653,1002531597,20547991,0,4500000⟩ (.smooth 2 97 77671225 8593464 22935)
              ⟨4594971000,15691,332457⟩ 1123197886 1105722220 tariff51)
          (.source 96500
            (.leaf ⟨5380089370,5711253738,14045,16035,92000,96500,159814037469,1030256927532,
                961981180,1002531597,19409912,0,4500000⟩ (.smooth 2 108 77671225 5748268 22935)
                ⟨4574268000,18121,373965⟩ 1134179787 1111647637 tariff7)
            (.distance 7274414062
              (.leaf ⟨5380089370,5685494177,14148,15828,96500,101000,211386080773,1410656429138,
                  924412653,961981589,17590728,0,4500000⟩ (.smooth 2 108 71688066 4508840 15817)
                  ⟨4578149000,17560,363169⟩ 1131552188 1121877234 tariff48)
              (.leaf ⟨5380089370,5711253738,14252,16035,96500,101000,215692161007,1465342098523,
                  924412653,961981589,17590728,0,4500000⟩ (.smooth 2 108 71688066 4508840 15817)
                  ⟨4625923000,14264,295064⟩ 1106579637 1098601560 tariff51))))
        (.offset 5434622054
          (.leaf ⟨5106466303,5434622054,15566,17543,92000,101000,210769816097,1927251982855,
              924412653,1002531597,20306717,0,1500000⟩ (.smooth 2 99 77671225 7990279 22935)
              ⟨4696729000,9782,207785⟩ 1077798914 1066863350 tariff16)
          (.source 96500
            (.leaf ⟨5434622054,5762777806,14253,16231,92000,96500,166036224289,1065737470003,
                961981180,1002531597,19326887,0,4500000⟩ (.smooth 2 109 77671225 5540704 22935)
                ⟨4696729000,9782,207785⟩ 1077798914 1066863350 tariff7)
            (.leaf ⟨5434622054,5762777806,14253,16231,96500,101000,215733959687,1518931807608,
                924412653,961981589,17523281,0,1500000⟩ (.smooth 2 109 71688066 4340223 15817)
                ⟨4651025000,12052,258493⟩ 1090641661 1074775869 tariff16))))
      (.distance 7326171875
        (.risk 265000000
          (.leaf ⟨5003490163,5660500368,14248,17541,92000,101000,165884064150,1926558613353,
              924412653,1002531597,25141272,0,1500000⟩ (.smooth 3 96 77671225 8911428 22935)
              ⟨4644971000,12471,231405⟩ 1097618019 1084190043 tariff16)
          (.leaf ⟨4958043014,5618205892,14417,17723,92000,101000,171099122777,1990610999792,
              924412653,1002531597,32788276,0,1500000⟩ (.smooth 4 94 77671225 9582022 22935)
              ⟨4669971000,10754,183587⟩ 1084202345 1072572299 tariff16))
        (.leaf ⟨5016908179,5712725669,14453,17750,92000,101000,172229405208,2000279640264,
            924412653,1002531597,32520038,0,1500000⟩ (.smooth 4 96 77671225 8911428 22935)
            ⟨4746729000,7530,138001⟩ 1059797949 1051514445 tariff38)))

private theorem partsharpH18 : Safe refined ⟨210000000,290000000,3375000000,6750000000,
    7222656250,7429687500,92000,101000⟩ :=
    verified cellssharpH18 (by decide +kernel)

private def cellssharpH19 : Cover 7240 :=
    (.distance 7326171875
      (.offset 5380089370
        (.source 105500
          (.leaf ⟨5048925003,5380089370,15370,17359,101000,105500,351835374755,2692624016038,
              889524056,924413065,16785924,0,1500000⟩ (.smooth 2 97 66343121 5448784 10923)
              ⟨4594971000,15691,332457⟩ 1123197886 1105722220 tariff114)
          (.distance 7274414062
            (.leaf ⟨5048925003,5380089370,15370,17152,105500,110000,463198107995,3734249181055,
                857051348,889524479,15286319,0,4500000⟩ (.smooth 2 97 61552017 4343304 7553)
                ⟨4578149000,17560,363169⟩ 1131552188 1121877234 tariff51)
            (.leaf ⟨5077718814,5380089370,15577,17244,105500,110000,483956660234,3804275235614,
                857051348,889524479,15217548,0,1500000⟩ (.smooth 2 98 61552017 4171378 7553)
                ⟨4629028000,13893,287689⟩ 1104778542 1097109493 tariff16)))
        (.source 105268
          (.distance 7274414062
            (.risk 225000000
              (.offset 5532791773
                (.leaf ⟨5380089370,5532791773,14759,15828,101000,105268,310941707544,1968518104975,
                    891261571,924413065,14363436,0,4500000⟩ (.smooth 1 108 66343121 3539011 10923)
                    ⟨4578149000,17871,373456⟩ 1133805342 1124079705 tariff27)
                (.leaf ⟨5532791773,5685494177,14148,15217,101000,105268,274543259234,1747679461327,
                    891261571,924413065,14109559,0,4500000⟩ (.smooth 1 113 66343121 2904318 10923)
                    ⟨4578149000,17871,373456⟩ 1133805342 1124079705 tariff27))
              (.leaf ⟨5380089370,5659938474,14250,15828,101000,105268,280327300106,1968518104975,
                  891261571,924413065,16022015,0,4500000⟩ (.smooth 2 108 66343121 3539011 10923)
                  ⟨4603149000,15849,308961⟩ 1118577316 1110064953 tariff27))
            (.risk 225000000
              (.offset 5545671554
                (.leaf ⟨5380089370,5545671554,14914,16035,101000,105268,320870782647,2049082614403,
                    891261571,924413065,14363436,0,1500000⟩ (.smooth 1 108 66343121 3539011 10923)
                    ⟨4604028000,15037,326161⟩ 1113636521 1104987163 tariff16)
                (.leaf ⟨5545671554,5711253738,14252,15373,101000,105268,280441848577,1801743154695,
                    891261571,924413065,14109559,0,4500000⟩ (.smooth 1 113 66343121 2904318 10923)
                    ⟨4604028000,15037,326161⟩ 1113636521 1104987163 tariff51))
              (.leaf ⟨5380089370,5685877053,14354,16035,101000,105268,286342467500,2049082614403,
                  891261571,924413065,16022015,0,1500000⟩ (.smooth 2 108 66343121 3539011 10923)
                  ⟨4629028000,13337,269789⟩ 1100717560 1093148581 tariff16)))
          (.distance 7274414062
            (.risk 225000000
              (.offset 5532791773
                (.leaf ⟨5380089370,5532791773,14759,15828,105268,109328,401123432184,2705337485244,
                    861756577,891261993,13181847,0,4500000⟩ (.smooth 1 108 61786665 2814375 7697)
                    ⟨4578149000,17871,373456⟩ 1133805342 1124079705 tariff27)
                (.leaf ⟨5532791773,5685494177,14148,15217,105268,108717,352004299880,2278111917103,
                    866077535,891261993,12974079,0,4500000⟩ (.smooth 1 113 61786665 2294954 7697)
                    ⟨4583325000,17324,365352⟩ 1131619685 1122478220 tariff27))
              (.leaf ⟨5380089370,5659938474,14250,15828,105268,109328,359788110842,2705337485244,
                  861756577,891261993,14726514,0,4500000⟩ (.smooth 2 108 61786665 2814375 7697)
                  ⟨4603149000,15849,308961⟩ 1118577316 1110064953 tariff51))
            (.risk 225000000
              (.offset 5545671554
                (.leaf ⟨5380089370,5545671554,14914,16035,105268,109535,414576609663,2868131500254,
                    860301969,891261993,13181847,0,1500000⟩ (.smooth 1 108 61786665 2814375 7697)
                    ⟨4604028000,15037,326161⟩ 1113636521 1104987163 tariff16)
                (.leaf ⟨5545671554,5711253738,14252,15373,105268,108873,359942348490,2380108473476,
                    864970400,891261993,12974079,0,4500000⟩ (.smooth 1 113 61786665 2294954 7697)
                    ⟨4604028000,15037,326161⟩ 1113636521 1104987163 tariff89))
              (.leaf ⟨5380089370,5685877053,14354,16035,105268,109535,367891859617,2868131500254,
                  860301969,891261993,14726514,0,1500000⟩ (.smooth 2 108 61786665 2814375 7697)
                  ⟨4629028000,13337,269789⟩ 1100717560 1093148581 tariff16)))))
      (.offset 5434622054
        (.leaf ⟨5106466303,5434622054,15566,17543,101000,110000,365988292291,4040493871907,
            857051348,924413065,16622126,0,1500000⟩ (.smooth 2 99 66343121 5039290 10923)
            ⟨4696729000,9782,207785⟩ 1077798914 1066863350 tariff38)
        (.source 105366
          (.distance 7377929688
            (.leaf ⟨5434622054,5737014959,14356,16024,101000,105366,286459323135,2060548999876,
                890526836,924413065,15967249,0,1500000⟩ (.smooth 2 109 66343121 3402098 10923)
                ⟨4651802000,11989,257416⟩ 1090379651 1083292940 tariff16)
            (.leaf ⟨5434622054,5762777806,14460,16231,101000,105366,292597913032,2144775154245,
                890526836,924413065,15967249,0,1500000⟩ (.smooth 2 109 66343121 3402098 10923)
                ⟨4705786000,9192,197835⟩ 1070434550 1065062475 tariff38))
          (.distance 7377929688
            (.risk 225000000
              (.leaf ⟨5434622054,5737014959,14356,16024,105366,109524,370175932717,2859231804527,
                  860379150,890527259,13111801,0,1500000⟩ (.smooth 1 109 61687390 2687808 7636)
                  ⟨4651802000,12175,263709⟩ 1091749828 1084626873 tariff75)
              (.leaf ⟨5434622054,5711814802,14457,16024,105366,109524,378269315452,2859231804527,
                  860379150,890527259,14653985,0,1500000⟩ (.smooth 2 109 61687390 2687808 7636)
                  ⟨4679907000,10526,213197⟩ 1080019603 1074034798 tariff16))
            (.leaf ⟨5434622054,5762777806,14460,16231,105366,109731,378512251651,3031581954766,
                858928958,890527259,14653985,0,1500000⟩ (.smooth 2 109 61687390 2687808 7636)
                ⟨4705786000,9192,197835⟩ 1070434550 1065062475 tariff38)))))

private theorem partsharpH19 : Safe refined ⟨210000000,240000000,3375000000,6750000000,
    7222656250,7429687500,101000,110000⟩ :=
    verified cellssharpH19 (by decide +kernel)

private def cellssharpH20 : Cover 7240 :=
    (.distance 7326171875
      (.risk 265000000
        (.offset 5331995266
          (.leaf ⟨5003490163,5331995266,15562,17541,101000,110000,365694192574,4038868931849,
              857051348,924413065,20687351,0,1500000⟩ (.smooth 3 96 66343121 5665528 10923)
              ⟨4644971000,12471,231405⟩ 1097618019 1084190043 tariff16)
          (.leaf ⟨5331995266,5660500368,14248,16227,101000,109727,280212795586,3028152081310,
              858956937,924413065,19952804,0,1500000⟩ (.smooth 3 106 66343121 3829161 10923)
              ⟨4644971000,12471,231405⟩ 1097618019 1084190043 tariff16))
        (.leaf ⟨4958043014,5618205892,14417,17723,101000,110000,290045011714,4189284283174,
            857051348,924413065,27173552,0,1500000⟩ (.smooth 4 94 66343121 6124540 10923)
            ⟨4669971000,10754,183587⟩ 1084202345 1072572299 tariff38))
      (.risk 265000000
        (.leaf ⟨5061693131,5712725669,14453,17722,101000,110000,292180891399,4188443611209,
            857051348,924413065,20600653,0,1500000⟩ (.smooth 3 97 66343121 5448784 10923)
            ⟨4746729000,7729,143766⟩ 1061282532 1052928860 tariff76)
        (.leaf ⟨5016908179,5671015554,14620,17750,101000,110000,302283631362,4212042524629,
            857051348,924413065,26989947,0,1500000⟩ (.smooth 4 96 66343121 5665528 10923)
            ⟨4771729000,6651,113829⟩ 1052754334 1045535249 tariff23)))

private theorem partsharpH20 : Safe refined ⟨240000000,290000000,3375000000,6750000000,
    7222656250,7429687500,101000,110000⟩ :=
    verified cellssharpH20 (by decide +kernel)

private def cellssharpH21 : Cover 7240 :=
    (.distance 7222656250
      (.source 92000
        (.leaf ⟨4727161798,5522470897,13972,17750,89250,92000,134651632335,955299516328,
            1002531179,1028925871,60458238,0,1500000⟩ (.smooth 7 87 81683960 14073891 28800)
            ⟨4600098000,15361,223930⟩ 1124684203 1095077314 tariff7)
        (.source 101000
          (.distance 7119140625
            (.leaf ⟨4727161798,5468981868,14186,17750,92000,101000,164007948577,2000279640264,
                924412653,1002531597,57851859,0,4500000⟩ (.smooth 7 87 77671225 12337730 22935)
                ⟨4541455000,20369,293449⟩ 1154217944 1134127752 tariff7)
            (.leaf ⟨4788185674,5522470897,14386,17750,92000,101000,170131317650,2000279640264,
                924412653,1002531597,57508858,0,4500000⟩ (.smooth 7 89 77671225 11480226 22935)
                ⟨4618213000,13626,203621⟩ 1105002463 1090784851 tariff27))
          (.distance 7119140625
            (.leaf ⟨4727161798,5468981868,14186,17750,101000,110000,276684868865,4212042524629,
                857051348,924413065,50737859,0,4500000⟩ (.smooth 7 87 66343121 8034882 10923)
                ⟨4551807000,19210,282074⟩ 1149043885 1131238646 tariff27)
            (.leaf ⟨4788185674,5522470897,14386,17750,101000,110000,288217541413,4212042524629,
                857051348,924413065,50498536,0,1500000⟩ (.smooth 7 89 66343121 7436575 10923)
                ⟨4618213000,13626,203621⟩ 1105002463 1090784851 tariff16))))
      (.source 92000
        (.leaf ⟨4848919567,5629305439,14373,17750,89250,92000,144571384519,955299516328,
            1002531179,1028925871,59718050,0,1500000⟩ (.smooth 7 91 81683960 12223422 28800)
            ⟨4778613000,6319,95788⟩ 1052971513 1040036746 tariff7)
        (.source 101000
          (.leaf ⟨4848919567,5629305439,14373,17750,92000,101000,169726970608,2000279640264,
              924412653,1002531597,57189063,0,1500000⟩ (.smooth 7 91 77671225 10680740 22935)
              ⟨4741191000,7404,114778⟩ 1060795419 1043816755 tariff16)
          (.leaf ⟨4848919567,5629305439,14373,17750,101000,110000,287454406035,4212042524629,
              857051348,924413065,50276624,0,1500000⟩ (.smooth 7 91 66343121 6881794 10923)
              ⟨4778613000,6319,95788⟩ 1052971513 1040036746 tariff76))))

private theorem partsharpH21 : Safe refined ⟨290000000,350000000,3375000000,6750000000,
    7015625000,7429687500,89250,110000⟩ :=
    verified cellssharpH21 (by decide +kernel)

private def cellssharpH22 : Cover 7240 :=
    (.risk 290000000
      (.distance 7636718750
        (.source 92000
          (.leaf ⟨5075553923,5865844799,14255,17750,89250,92000,141584889331,955299516328,
              1002531179,1028925871,34271105,0,1500000⟩ (.smooth 4 98 81683960 9537573 28800)
              ⟨4790723000,6091,125165⟩ 1048153420 1029960041 tariff7)
          (.source 101000
            (.risk 240000000
              (.distance 7533203125
                (.leaf ⟨5163826301,5814308246,14461,17728,92000,101000,172481513709,1992398215149,
                    924412653,1002531597,20081937,0,1500000⟩ (.smooth 2 101 77671225 7428331 22935)
                    ⟨4752783000,7464,160492⟩ 1056882531 1047019379 tariff38)
                (.leaf ⟨5221012689,5865844799,14669,17750,92000,101000,179157183219,2000279640264,
                    924412653,1002531597,19872558,0,1500000⟩ (.smooth 2 103 77671225 6904882 22935)
                    ⟨4875244000,3923,86855⟩ 1032148956 1027488557 tariff16))
              (.leaf ⟨5075553923,5817138559,14450,17750,92000,101000,172134952290,2000279640264,
                  924412653,1002531597,32270082,0,1500000⟩ (.smooth 4 98 77671225 8286539 22935)
                  ⟨4882129000,3637,70111⟩ 1031680996 1023406481 tariff38))
            (.risk 240000000
              (.distance 7533203125
                (.offset 5489067274
                  (.leaf ⟨5163826301,5489067274,15762,17728,101000,110000,380674123307,
                      4193490024790,
                      857051348,924413065,16470361,0,1500000⟩ (.smooth 2 101 66343121 4659877 10923)
                      ⟨4798486000,6024,128283⟩ 1048522477 1041762645 tariff116)
                  (.source 105464
                    (.leaf ⟨5489067274,5814308246,14461,16427,101000,105464,292657533164,
                        2244935681748,
                        889793249,924413065,15863852,0,1500000⟩ (.smooth 2 111 66343121 3143604
                            10923)
                        ⟨4767275000,6749,148210⟩ 1053673195 1045439222 tariff38)
                    (.leaf ⟨5489067274,5814308246,14461,16427,105464,109927,380790090556,
                        3204643197672,
                        857560112,889793672,14542577,0,1500000⟩ (.smooth 2 111 61588343 2463916
                            7575)
                        ⟨4767275000,6749,148210⟩ 1053673195 1045439222 tariff115)))
                (.offset 5543428744
                  (.leaf ⟨5221012689,5543428744,15959,17750,101000,110000,395990658969,
                      4212042524629,
                      857051348,924413065,16329765,0,1500000⟩ (.smooth 2 103 66343121 4308387 10923)
                      ⟨4875244000,3923,86855⟩ 1032148956 1027488557 tariff23)
                  (.leaf ⟨5543428744,5865844799,14669,16624,101000,110000,305309588827,
                      3355264020809,
                      857051348,924413065,15768137,0,1500000⟩ (.smooth 2 113 66343121 2904318 10923)
                      ⟨4829541000,4875,108978⟩ 1037719378 1030899276 tariff23)))
              (.distance 7533203125
                (.leaf ⟨5075553923,5764938228,14658,17750,101000,110000,304627826555,4212042524629,
                    857051348,924413065,26819790,0,1500000⟩ (.smooth 4 98 66343121 5240136 10923)
                    ⟨4823486000,4925,93758⟩ 1039791951 1034058176 tariff23)
                (.leaf ⟨5133989567,5817138559,14864,17750,101000,110000,317635785794,4212042524629,
                    857051348,924413065,26662121,0,1500000⟩ (.smooth 4 100 66343121 4845962 10923)
                    ⟨4925244000,2994,57151⟩ 1024497834 1020999935 tariff23)))))
        (.source 92000
          (.leaf ⟨5199218750,5968935287,14671,17750,89250,92000,152372726862,955299516328,
              1002531179,1028925871,33764115,0,1500000⟩ (.smooth 4 102 81683960 8270098 28800)
              ⟨5060645000,1521,31891⟩ 1013566954 1010072233 tariff7)
          (.source 101000
            (.leaf ⟨5199218750,5968935287,14671,17750,92000,101000,179222514768,2000279640264,
                924412653,1002531597,31820250,0,1500000⟩ (.smooth 4 102 77671225 7161959 22935)
                ⟨5060645000,1521,31891⟩ 1013566954 1010072233 tariff16)
            (.risk 240000000
              (.leaf ⟨5278032732,5968935287,14671,17750,101000,110000,305433699437,4212042524629,
                  857051348,924413065,16263403,0,1500000⟩ (.smooth 2 104 66343121 4142481 10923)
                  ⟨4944238000,2694,61538⟩ 1021959817 1013221309 tariff90)
              (.leaf ⟨5199218750,5921504457,14860,17750,101000,110000,317378313351,4212042524629,
                  857051348,924413065,26516044,0,1500000⟩ (.smooth 4 102 66343121 4480770 10923)
                  ⟨5085645000,1311,25399⟩ 1011690797 1008685705 tariff23)))))
      (.distance 7636718750
        (.leaf ⟨4992187500,5735961491,14774,17750,89250,110000,155157729238,4212042524629,
            857051348,1028925871,59072676,0,1500000⟩ (.smooth 7 95 81683960 10609986 28800)
            ⟨4865723000,3870,62084⟩ 1030605050 1019021995 tariff23)
        (.leaf ⟨5199218750,5842453074,15177,17750,89250,110000,166509086529,4212042524629,
            857051348,1028925871,58136721,0,1500000⟩ (.smooth 7 102 81683960 8270098 28800)
            ⟨5135645000,954,15660⟩ 1008515443 1006314752 tariff23)))

private theorem partsharpH22 : Safe refined ⟨210000000,350000000,3375000000,6750000000,
    7429687500,7843750000,89250,110000⟩ :=
    verified cellssharpH22 (by decide +kernel)

private def cellssharpH23 : Cover 7240 :=
    (.distance 7429687500
      (.risk 400000000
        (.distance 7222656250
          (.source 92000
            (.leaf ⟨4633391953,5419521835,14384,17750,89250,92000,144852711734,955299516328,
                1002531179,1028925871,21470169,254290340,1500000⟩ (.cone 15779 1412872148 1155515)
                ⟨4650098000,11618,145407⟩ 1094284104 1071934065 tariff7)
            (.offset 5026456894
              (.leaf ⟨4633391953,5026456894,15956,17750,92000,110000,226057262093,4212042524629,
                  857051348,1002531597,20788750,247767218,1500000⟩ (.cone 15779 1412872148 994956)
                  ⟨4720801000,8173,93975⟩ 1068514939 1055106818 tariff75)
              (.source 101000
                (.leaf ⟨5026456894,5419521835,14384,17035,92000,101000,170069052560,1758379545553,
                    924412653,1002531597,16109520,232475564,4500000⟩ (.cone 16865 1285960216 721785)
                    ⟨4650098000,11618,145407⟩ 1094284104 1071934065 tariff27)
                (.leaf ⟨5026456894,5419521835,14384,17035,101000,110000,288100012247,3646946787101,
                    857051348,924413065,14623987,214360773,1500000⟩ (.cone 16865 1285960216 434504)
                    ⟨4670801000,10174,131381⟩ 1085895011 1068464470 tariff16))))
          (.source 92000
            (.leaf ⟨4785156250,5529201164,14773,17750,89250,92000,155130467379,955299516328,
                1002531179,1028925871,19434654,248135047,1500000⟩ (.cone 16189 1361480379 1026643)
                ⟨4828613000,4735,61585⟩ 1039685476 1030019316 tariff7)
            (.offset 5157178707
              (.leaf ⟨4785156250,5157178707,16261,17750,92000,110000,238718291534,4212042524629,
                  857051348,1002531597,18817752,241769822,1500000⟩ (.cone 16189 1361480379 881691)
                  ⟨4828613000,4735,61585⟩ 1039685476 1030019316 tariff23)
              (.leaf ⟨5157178707,5529201164,14773,17341,92000,110000,182583741844,3879444858247,
                  857051348,1002531597,14832648,227582122,1500000⟩ (.cone 17243 1247963446 645075)
                  ⟨4828613000,4735,61585⟩ 1039685476 1030019316 tariff23))))
        (.distance 7222656250
          (.leaf ⟨4578125000,5333730951,14727,17750,89250,110000,153881161466,4212042524629,
              857051348,1028925871,27960320,242373909,1500000⟩ (.cone 16257 1667075645 1006667)
              ⟨4700098000,8776,94712⟩ 1071185468 1054377398 tariff38)
          (.leaf ⟨4785156250,5445780935,15107,17750,89250,110000,164484303526,4212042524629,
              857051348,1028925871,24626018,235235477,1500000⟩ (.cone 16793 1588868823 861900)
              ⟨4878613000,3545,39724⟩ 1029692253 1022490884 tariff23)))
      (.risk 400000000
        (.leaf ⟨4992187500,5747591414,14728,17750,89250,110000,153908221860,4212042524629,
            857051348,1028925871,17004251,239930314,1500000⟩ (.cone 16767 1296248816 868429)
            ⟨4966602000,2237,30746⟩ 1018808085 1001600396 tariff90)
        (.leaf ⟨4992187500,5668540030,15044,17750,89250,110000,162681329297,4212042524629,
            857051348,1028925871,21735757,228210055,1500000⟩ (.cone 17351 1516491468 732747)
            ⟨5174414000,728,8678⟩ 1006966671 1003874456 tariff23)))

private theorem partsharpH23 : Safe refined ⟨350000000,500000000,3375000000,6750000000,
    7015625000,7843750000,89250,110000⟩ :=
    verified cellssharpH23 (by decide +kernel)

private def cellssharpH24 : Cover 7240 :=
    (.distance 7015625000
      (.risk 700000000
        (.distance 6601562500
          (.risk 600000000
            (.distance 6394531250
              (.leaf ⟨3750000000,4686470868,14004,17750,89250,110000,135419669863,4212042524629,
                  857051348,1028925871,57145648,250011182,4500000⟩ (.cone 15717 2365519408 1176324)
                  ⟨4061035000,159570,1222058⟩ 2126676670 1891647525 tariff7)
              (.leaf ⟨3957031250,4806826102,14350,17750,89250,110000,143984774401,4212042524629,
                  857051348,1028925871,50611541,244532436,4500000⟩ (.cone 16101 2250696321 1053068)
                  ⟨4239551000,74078,587378⟩ 1541700462 1425906710 tariff7))
            (.leaf ⟨3750000000,4619252831,14272,17750,89250,110000,142011627063,4212042524629,
                857051348,1028925871,66829093,233380134,1500000⟩ (.cone 16937 2658798022 826594)
                ⟨4228320000,73645,497368⟩ 1570451406 1355771749 tariff16))
          (.leaf ⟨4164062500,5044581274,14227,17750,89250,110000,140884591898,4212042524629,
              857051348,1028925871,49734056,230460203,4500000⟩ (.cone 16518 2300594990 933443)
              ⟨4701758000,8095,53346⟩ 1069881658 1050270127 tariff89))
        (.leaf ⟨3750000000,4691380391,13984,17750,89250,110000,134939176592,4212042524629,
            857051348,1028925871,78818598,216316573,1500000⟩ (.cone 18075 3006574398 592941)
            ⟨4720703000,7135,38764⟩ 1062842536 1038766219 tariff16))
      (.leaf ⟨4578125000,5510437263,14020,17750,89250,110000,135805194710,4212042524629,
          857051348,1028925871,45851761,210207242,1500000⟩ (.cone 17440 2316691495 713970)
          ⟨4986328000,1752,10284⟩ 1014990716 975916467 tariff23))

private theorem partsharpH24 : Safe refined ⟨500000000,850000000,3375000000,6750000000,
    6187500000,7843750000,89250,110000⟩ :=
    verified cellssharpH24 (by decide +kernel)

private def cellssharpH25 : Cover 7240 :=
    (.risk 500000000
      (.distance 8671875000
        (.risk 350000000
          (.distance 8257812500
            (.risk 290000000
              (.leaf ⟨5406250000,6175179735,14674,17750,89250,110000,152453190699,4212042524629,
                  857051348,1028925871,33029905,0,1500000⟩ (.smooth 4 109 81683960 6434574 28800)
                  ⟨5356445000,291,6521⟩ 1002967938 1001561838 tariff23)
              (.leaf ⟨5406250000,6054991941,15155,17750,89250,110000,165870276882,4212042524629,
                  857051348,1028925871,57402511,0,1500000⟩ (.smooth 7 109 81683960 6434574 28800)
                  ⟨5431445000,178,3119⟩ 1001819664 1000958383 tariff16))
            (.leaf ⟨5820312500,6381498781,15505,17750,89250,110000,176304591529,4212042524629,
                857051348,1028925871,56435916,0,1500000⟩ (.smooth 7 122 81683960 4018086 28800)
                ⟨5738477000,29,664⟩ 1000316652 1000162035 tariff16))
          (.leaf ⟨5406250000,6181140999,14650,17750,89250,110000,151810569999,4212042524629,
              857051348,1028925871,15955001,217327327,1500000⟩ (.cone 17982 1328202351 609328)
              ⟨5766016000,25,348⟩ 1000280023 1000026463 tariff16))
        (.leaf ⟨6234375000,6750000000,15687,17750,89250,110000,181965054348,4212042524629,
            857051348,1028925871,7986840,197405749,4500000⟩ (.cone 19195 977863640 426328)
            ⟨6180078000,1,1⟩ 999959699 999284006 tariff7))
      (.distance 8671875000
        (.leaf ⟨5406250000,5966471947,15509,17750,89250,110000,176427242688,4212042524629,
            857051348,1028925871,30125699,191347237,4500000⟩ (.cone 19575 1971020596 380933)
            ⟨5766016000,12,142⟩ 1000148164 1000001501 tariff7)
        (.leaf ⟨6234375000,6415236939,17026,17750,89250,110000,229010034628,4212042524629,
            857051348,1028925871,20280956,173320988,4500000⟩ (.cone 22002 1702158638 184134)
            ⟨3000000000,0,1⟩ 1000000000 1000000000 tariff7)))

private theorem partsharpH25 : Safe refined ⟨210000000,850000000,3375000000,6750000000,
    7843750000,9500000000,89250,110000⟩ :=
    verified cellssharpH25 (by decide +kernel)

private theorem sharpH : Safe refined ⟨210000000,850000000,3375000000,6750000000,6187500000,
    9500000000,89250,110000⟩ :=
    (distance_split 7843750000 (risk_split 500000000 (distance_split 7015625000 (risk_split
    350000000 (distance_split 6601562500 partsharpH0 (risk_split 290000000 (distance_split
    6808593750 (source_split 92000 partsharpH1 partsharpH2) (source_split 92000 partsharpH3
    (source_split 101000 (risk_split 240000000 partsharpH4 partsharpH5) partsharpH6)))
    partsharpH7)) (distance_split 6601562500 partsharpH8 (risk_split 400000000 partsharpH9
    partsharpH10))) (risk_split 350000000 (distance_split 7429687500 (risk_split 290000000
    (distance_split 7222656250 (source_split 92000 partsharpH11 (source_split 101000 (risk_split
    240000000 partsharpH12 partsharpH13) (risk_split 240000000 (distance_split 7119140625
    partsharpH14 partsharpH15) partsharpH16))) (source_split 92000 partsharpH17 (source_split
    101000 partsharpH18 (risk_split 240000000 partsharpH19 partsharpH20)))) partsharpH21)
    partsharpH22) partsharpH23)) partsharpH24) partsharpH25)

private def cellsearlyZ0 : Cover 7900 :=
    (.distance 5911132812
      (.source 80000
        (.risk 55000000
          (.source 68000
            (.distance 5791503906
              (.risk 27500000
                (.empty 4653267370 4625000000)
                (.leaf ⟨4589304134,4625000000,12187,13122,61937,68000,22961334286,82997463894,
                    1286019433,1382051711,52614651,0,1500000⟩ (.smooth 1 82 144004435 60623462
                        284401)
                    ⟨2874817000,19261384,1320735186⟩ 116890310455 105085127946 tariff1))
              (.empty 4651221702 4625000000))
            (.distance 5791503906
              (.risk 27500000
                (.empty 4653267370 4625000000)
                (.leaf ⟨4589304134,4625000000,12187,13122,68000,80000,31623349571,191553418256,
                    1128035306,1286022590,42822578,0,1500000⟩ (.smooth 1 82 125506739 45446198
                        170284)
                    ⟨2874817000,19261384,1320735186⟩ 116890310455 105085127946 tariff1))
              (.empty 4651221702 4625000000)))
          (.leaf ⟨4461283908,4625000000,12187,14112,61937,80000,22961334286,220245662314,
              1128035306,1382051711,55377006,0,1500000⟩ (.smooth 1 78 144004435 67529350 284401)
              ⟨3212622000,5267923,150349247⟩ 36303128885 29993320104 tariff1))
        (.risk 55000000
          (.distance 5791503906
            (.risk 27500000
              (.empty 4653267370 4625000000)
              (.leaf ⟨4589304134,4625000000,12187,13122,80000,92000,59693207729,447247292100,
                  1002531179,1128035976,29417042,0,1500000⟩ (.smooth 1 82 97571678 25820956 62182)
                  ⟨2874817000,19261384,1320735186⟩ 116890310455 105085127946 tariff1))
            (.empty 4651221702 4625000000))
          (.leaf ⟨4461283908,4625000000,12187,14112,80000,92000,59693207729,528334360724,
              1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
              ⟨3212622000,5267923,150349247⟩ 36303128885 29993320104 tariff1)))
      (.source 80000
        (.risk 55000000
          (.empty 4713025181 4625000000)
          (.source 68000
            (.distance 6030761718
              (.leaf ⟨4590364123,4625000000,13144,14075,62894,68000,27188665820,92592770142,
                  1286019433,1366046815,50895216,0,1500000⟩ (.smooth 1 82 140843432 57921272 262237)
                  ⟨3306409000,3697334,112378310⟩ 25169763105 22303588043 tariff1)
              (.empty 4654575087 4625000000))
            (.distance 6030761718
              (.leaf ⟨4590364123,4625000000,13144,14075,68000,80000,35965492730,219108930853,
                  1128035306,1286022590,42822578,0,1500000⟩ (.smooth 1 82 125506739 45446198 170284)
                  ⟨3306409000,3697334,112378310⟩ 25169763105 22303588043 tariff1)
              (.empty 4654575087 4625000000))))
        (.risk 55000000
          (.empty 4713025181 4625000000)
          (.distance 6030761718
            (.leaf ⟨4590364123,4625000000,13144,14075,80000,92000,69598904644,525076707507,
                1002531179,1128035976,29417042,0,1500000⟩ (.smooth 1 82 97571678 25820956 62182)
                ⟨3169446000,6262759,279075847⟩ 40995176437 35687985452 tariff1)
            (.empty 4654575087 4625000000)))))

private theorem partearlyZ0 : Safe fineEarly ⟨0,110000000,3375000000,4625000000,5671875000,
    6150390625,60500,92000⟩ :=
    verified cellsearlyZ0 (by decide +kernel)

private def cellsearlyZ1 : Cover 7900 :=
    (.distance 5911132812
      (.source 80000
        (.risk 165000000
          (.leaf ⟨4333138373,4625000000,12187,14625,61937,80000,22961334286,236548711005,
              1128035306,1382051711,58436873,0,1500000⟩ (.smooth 1 74 144004435 75179016 284401)
              ⟨3312622000,3424936,69393629⟩ 24091732336 19809535110 tariff4)
          (.leaf ⟨4204867159,4625000000,12187,15138,61937,80000,22961334286,253900789785,
              1128035306,1382051711,61824280,0,1500000⟩ (.smooth 1 70 144004435 83647534 284401)
              ⟨3412622000,2354842,36119002⟩ 16795770240 13948762026 tariff12))
        (.risk 165000000
          (.leaf ⟨4333138373,4625000000,12187,14625,80000,92000,59693207729,575446986207,
              1002531179,1128035976,32443127,0,1500000⟩ (.smooth 1 74 97571678 33386167 62182)
              ⟨3213696000,5149298,127893503⟩ 34422628324 27003411799 tariff1)
          (.leaf ⟨4204867159,4625000000,12187,15138,80000,92000,59693207729,626368649904,
              1002531179,1128035976,34260665,0,1500000⟩ (.smooth 1 70 97571678 37930012 62182)
              ⟨3313696000,3432027,62036418⟩ 23302686673 18317161863 tariff1)))
      (.source 80000
        (.risk 165000000
          (.source 68000
            (.distance 6030761718
              (.leaf ⟨4467592857,4625000000,13144,14566,62894,68000,27188665820,97879937802,
                  1286019433,1366046815,53562674,0,1500000⟩ (.smooth 1 78 140843432 64589918 262237)
                  ⟨3431409000,2271262,47224749⟩ 15805673822 14084002854 tariff4)
              (.leaf ⟨4534325029,4625000000,13623,14777,63373,68000,29601432056,100226442666,
                  1286019433,1358160738,50690760,0,1500000⟩ (.smooth 1 81 139297324 58189937 251807)
                  ⟨3541223000,1548327,32633776⟩ 11291683216 10091507347 tariff4))
            (.leaf ⟨4467592857,4625000000,13144,15044,68000,80000,35965492730,250640285798,
                1128035306,1286022590,45034677,0,1500000⟩ (.smooth 1 78 125506739 50976447 170284)
                ⟨3532251000,1617687,33674612⟩ 12351699780 10234184698 tariff4))
          (.source 68000
            (.leaf ⟨4344711084,4625000000,13144,15536,62894,68000,27188665820,109048874150,
                1286019433,1366046815,55752431,0,1500000⟩ (.smooth 1 75 140843432 70064310 262237)
                ⟨3557251000,1459614,28205055⟩ 11236634018 9332607721 tariff12)
            (.leaf ⟨4344711084,4625000000,13144,15536,68000,80000,35965492730,268120884228,
                1128035306,1286022590,46860280,0,1500000⟩ (.smooth 1 75 125506739 55540453 170284)
                ⟨3508325000,1703630,32718086⟩ 12607267194 9868310300 tariff12)))
        (.risk 165000000
          (.leaf ⟨4467592857,4625000000,13144,15044,80000,92000,69598904644,616740841181,
              1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
              ⟨3408325000,2609405,69023386⟩ 18762062445 14590876934 tariff1)
          (.leaf ⟨4344711084,4625000000,13144,15536,80000,92000,69598904644,668671702290,
              1002531179,1128035976,32022659,0,1500000⟩ (.smooth 1 75 97571678 32334997 62182)
              ⟨3508325000,1703630,32718086⟩ 12607267194 9868310300 tariff1))))

private theorem partearlyZ1 : Safe fineEarly ⟨110000000,220000000,3375000000,4625000000,
    5671875000,6150390625,60500,92000⟩ :=
    verified cellsearlyZ1 (by decide +kernel)

private def cellsearlyZ2 : Cover 7900 :=
    (.empty 4718584269 4625000000)

private theorem partearlyZ2 : Safe fineEarly ⟨0,110000000,3375000000,4625000000,6150390625,
    6628906250,60500,92000⟩ :=
    verified cellsearlyZ2 (by decide +kernel)

private def cellsearlyZ3 : Cover 7900 :=
    (.source 80000
      (.risk 165000000
        (.distance 6270019532
          (.source 68000
            (.risk 137500000
              (.empty 4659681201 4625000000)
              (.distance 6210205078
                (.leaf ⟨4600753743,4625000000,14101,14751,63851,68000,32232773017,99934847658,
                    1286019433,1350372520,48642491,0,1500000⟩ (.smooth 1 83 137777814 53835003
                        241816)
                    ⟨3544635000,1535398,37108754⟩ 10757654694 10053436569 tariff4)
                (.empty 4633859975 4625000000)))
            (.leaf ⟨4600753743,4625000000,14101,14990,68000,80000,40799423217,248783862823,
                1128035306,1286022590,42306528,0,1500000⟩ (.smooth 1 83 125506739 44156074 170284)
                ⟨3626038000,1093153,24188148⟩ 8448956863 7532244648 tariff4))
          (.empty 4666896971 4625000000))
        (.distance 6270019532
          (.source 68000
            (.risk 210000000
              (.risk 187500000
                (.leaf ⟨4552522205,4625000000,14101,15183,63851,68000,32232773017,104870415157,
                    1286019433,1350372520,49864075,0,1500000⟩ (.smooth 1 81 137777814 56888961
                        241816)
                    ⟨3660010000,971637,20672328⟩ 7717022215 6970500114 tariff12)
                (.leaf ⟨4504274302,4625000000,14101,15376,63851,68000,32232773017,107138532556,
                    1286019433,1350372520,50499357,0,1500000⟩ (.smooth 1 80 137777814 58477166
                        241816)
                    ⟨3664075000,938830,17566341⟩ 7228022998 6390762590 tariff4))
              (.leaf ⟨4482825533,4625000000,14101,15462,63851,68000,32232773017,108161937071,
                  1286019433,1350372520,51151514,0,1500000⟩ (.smooth 1 79 137777814 60107559 241816)
                  ⟨3689075000,835604,14429563⟩ 6543971784 5796456867 tariff4))
            (.leaf ⟨4482825533,4625000000,14101,15462,68000,80000,40799423217,265425430990,
                1128035306,1286022590,44458685,0,1500000⟩ (.smooth 1 79 125506739 49536466 170284)
                ⟨3639075000,1034903,20735486⟩ 7873247232 6938652181 tariff4))
          (.source 68000
            (.risk 210000000
              (.risk 187500000
                (.distance 6329833985
                  (.risk 176250000
                    (.empty 4643259287 4625000000)
                    (.leaf ⟨4619617751,4625000000,14580,15154,64330,68000,35115952745,104533006652,
                        1286019433,1342648435,47852450,0,1500000⟩ (.smooth 1 83 136278108
                            52615032 232206)
                        ⟨3704449000,806205,16588163⟩ 6223501651 5838103499 tariff4))
                  (.empty 4653049699 4625000000))
                (.leaf ⟨4572323118,4625000000,14580,15582,64330,68000,35115952745,109603178625,
                    1286019433,1342648435,48444523,0,1500000⟩ (.smooth 1 82 136278108 54095214
                        232206)
                    ⟨3773889000,622018,11796677⟩ 5204415654 4637504943 tariff4))
              (.leaf ⟨4551298330,4625000000,14580,15666,64330,68000,35115952745,110621277408,
                  1286019433,1342648435,49052456,0,1500000⟩ (.smooth 1 81 136278108 55615045 232206)
                  ⟨3798889000,552221,9664325⟩ 4733077670 4228285875 tariff4))
            (.risk 210000000
              (.source 74000
                (.leaf ⟨4572323118,4625000000,14580,15582,68000,74000,43417083540,171616125788,
                    1202286749,1286022590,42822578,0,1500000⟩ (.smooth 1 82 125506739 45446198
                        170284)
                    ⟨3748889000,695773,14250202⟩ 5704352245 5068876403 tariff95)
                (.leaf ⟨4572323118,4625000000,14580,15582,74000,80000,61493405737,269808470842,
                    1128035306,1202288018,35304010,0,1500000⟩ (.smooth 1 82 110307739 34228078
                        102769)
                    ⟨3748889000,695773,14250202⟩ 5704352245 5068876403 tariff1))
              (.leaf ⟨4551298330,4625000000,14580,15666,68000,80000,43417083540,272914117962,
                  1128035306,1286022590,43353031,0,1500000⟩ (.smooth 1 81 125506739 46772331 170284)
                  ⟨3798889000,552221,9664325⟩ 4733077670 4228285875 tariff1)))))
      (.risk 165000000
        (.leaf ⟨4600753743,4625000000,14101,15469,80000,92000,80947702285,661372779244,
            1002531179,1128035976,29088927,0,1500000⟩ (.smooth 1 83 97571678 25000667 62182)
            ⟨3726880000,762084,16882579⟩ 6607652807 5501889651 tariff1)
        (.leaf ⟨4482825533,4625000000,14101,15940,80000,92000,80947702285,714261592118,
            1002531179,1128035976,30464911,0,1500000⟩ (.smooth 1 79 97571678 28440628 62182)
            ⟨3702954000,806357,16470985⟩ 6753400940 5320521557 tariff1)))

private theorem partearlyZ3 : Safe fineEarly ⟨110000000,220000000,3375000000,4625000000,
    6150390625,6389648438,60500,92000⟩ :=
    verified cellsearlyZ3 (by decide +kernel)

private def cellsearlyZ4 : Cover 7900 :=
    (.source 80000
      (.risk 165000000
        (.empty 4732771289 4625000000)
        (.distance 6509277344
          (.source 68000
            (.risk 210000000
              (.empty 4640029015 4625000000)
              (.leaf ⟨4619411721,4625000000,15058,15872,64808,68000,38263456947,113150491549,
                  1286019433,1335019611,47080074,0,1500000⟩ (.smooth 1 83 134804038 51425713 223001)
                  ⟨3883704000,379189,6961277⟩ 3623329681 3249255706 tariff1))
            (.risk 210000000
              (.empty 4640029015 4625000000)
              (.leaf ⟨4619411721,4625000000,15058,15872,68000,80000,46168526716,280662913625,
                  1128035306,1286022590,42306528,0,1500000⟩ (.smooth 1 83 125506739 44156074 170284)
                  ⟨3883704000,379189,6961277⟩ 3623329681 3249255706 tariff1)))
          (.empty 4687186212 4625000000)))
      (.risk 165000000
        (.empty 4732771289 4625000000)
        (.leaf ⟨4619411721,4625000000,15058,16351,80000,92000,93920106024,763530207174,
            1002531179,1128035976,29088927,0,1500000⟩ (.smooth 1 83 97571678 25000667 62182)
            ⟨3946509000,305811,6691789⟩ 3355565513 2866625967 tariff33)))

private theorem partearlyZ4 : Safe fineEarly ⟨110000000,220000000,3375000000,4625000000,
    6389648438,6628906250,60500,92000⟩ :=
    verified cellsearlyZ4 (by decide +kernel)

private def cellsearlyZ5 : Cover 7900 :=
    (.empty 4754640773 4625000000)

private theorem partearlyZ5 : Safe fineEarly ⟨0,220000000,3375000000,4625000000,6628906250,
    7585937500,60500,92000⟩ :=
    verified cellsearlyZ5 (by decide +kernel)

private def cellsearlyZ6 : Cover 7900 :=
    (.empty 5284629235 4625000000)

private theorem partearlyZ6 : Safe fineEarly ⟨0,220000000,3375000000,4625000000,7585937500,
    9500000000,60500,92000⟩ :=
    verified cellsearlyZ6 (by decide +kernel)

private theorem earlyZ : Safe fineEarly ⟨0,220000000,3375000000,4625000000,5671875000,
    9500000000,60500,92000⟩ :=
    (distance_split 7585937500 (distance_split 6628906250 (distance_split 6150390625 (risk_split
    110000000 partearlyZ0 partearlyZ1) (risk_split 110000000 partearlyZ2 (distance_split
    6389648438 partearlyZ3 partearlyZ4))) partearlyZ5) partearlyZ6)

private def cellslateZ0 : Cover 7900 :=
    (.risk 210000000
      (.risk 105000000
        (.distance 5676757812
          (.source 110000
            (.risk 52500000
              (.leaf ⟨4465600350,4625000000,11187,13158,92000,110000,93473661700,1634701433276,
                  857051348,1002531597,21980937,0,4500000⟩ (.smooth 1 78 77671225 17030282 22935)
                  ⟨2793774000,31123936,2843221921⟩ 178933080273 163834317950 tariff1)
              (.leaf ⟨4337562136,4625000000,11187,13670,92000,110000,93473661700,1821204757103,
                  857051348,1002531597,23022640,0,4500000⟩ (.smooth 1 74 77671225 19634538 22935)
                  ⟨2843774000,17970966,732296010⟩ 112595552836 87828185104 tariff1))
            (.risk 52500000
              (.leaf ⟨4465600350,4625000000,11187,13158,110000,114888,235149628604,2326726398217,
                  824246465,857051790,14208513,0,1500000⟩ (.smooth 1 78 57243408 7602043 5231)
                  ⟨2793774000,31123936,2843221921⟩ 178933080273 163834317950 tariff6)
              (.leaf ⟨4337562136,4625000000,11187,13670,110000,115400,235149628604,2707751982822,
                  820948501,857051790,14749443,0,1500000⟩ (.smooth 1 74 57243408 8954367 5231)
                  ⟨2843774000,17970966,732296010⟩ 112595552836 87828185104 tariff6)))
          (.source 110000
            (.risk 52500000
              (.distance 5804199218
                (.source 101000
                  (.risk 26250000
                    (.empty 4658644138 4625000000)
                    (.leaf ⟨4597644663,4625000000,12207,13139,92000,101000,113476660158,
                        852736154413,
                        924412653,1002531597,20866164,0,4500000⟩ (.smooth 1 83 77671225
                            14243348 22935)
                        ⟨2879797000,19247558,1361249348⟩ 117213611738 104939106490 tariff1))
                  (.leaf ⟨4597644663,4625000000,12207,13139,101000,110000,183696036669,
                      1628140866757,
                      857051348,924413065,16698067,0,4500000⟩ (.smooth 1 83 66343121 9375588 10923)
                      ⟨2917542000,14514388,812135031⟩ 92302029896 81600331112 tariff1))
                (.empty 4663464760 4625000000))
              (.leaf ⟨4475560531,4625000000,12207,14137,92000,110000,113476660158,2008705075364,
                  857051348,1002531597,21742254,0,4500000⟩ (.smooth 1 79 77671225 16433573 22935)
                  ⟨3046216000,9569927,421502833⟩ 63756073737 48755008299 tariff1))
            (.risk 52500000
              (.distance 5804199218
                (.leaf ⟨4597644663,4625000000,12207,13139,110000,114869,297935908387,2313696665775,
                    824369336,857051790,13643658,0,1500000⟩ (.smooth 1 83 57243408 6189904 5231)
                    ⟨2879797000,23781200,2475664931⟩ 140512931426 132142807593 tariff6)
                (.empty 4663464760 4625000000))
              (.leaf ⟨4475560531,4625000000,12207,14137,110000,115867,297935908387,3111159838568,
                  817962305,857051790,14086289,0,1500000⟩ (.smooth 1 79 57243408 7296483 5231)
                  ⟨3046216000,9569927,421502833⟩ 63756073737 48755008299 tariff6))))
        (.distance 5676757812
          (.leaf ⟨4081091280,4625000000,11187,14696,92000,116426,93473661700,3676356614305,
              814414990,1002531597,25589799,0,1500000⟩ (.smooth 1 66 77671225 26052437 22935)
              ⟨3194263000,4947093,75814489⟩ 32882778528 27085309282 tariff6)
          (.source 110000
            (.leaf ⟨4231050424,4625000000,12207,15115,92000,110000,113476660158,2462086059070,
                857051348,1002531597,23903793,0,4500000⟩ (.smooth 1 71 77671225 21837421 22935)
                ⟨3421704000,2330187,37023426⟩ 16730059179 13817302003 tariff1)
            (.leaf ⟨4231050424,4625000000,12207,15115,110000,116845,297935908387,4168419147772,
                811775310,857051790,15215810,0,1500000⟩ (.smooth 1 71 57243408 10120285 5231)
                ⟨3421704000,2330187,37023426⟩ 16730059179 13817302003 tariff6))))
      (.distance 5676757812
        (.leaf ⟨3860838506,4625000000,11187,15577,92000,117307,93473661700,4790019503419,
            808883643,1002531597,24483800,317820370,1500000⟩ (.cone 11744 1293558417 3201531)
            ⟨3193774000,4881115,65956602⟩ 31397572866 24564778614 tariff34)
        (.leaf ⟨4021105960,4625000000,12207,15955,92000,117685,113476660158,5369011669000,
            806532332,1002531597,43800873,0,1500000⟩ (.smooth 5 64 77671225 27950844 22935)
            ⟨3521704000,1495870,17467025⟩ 11125330563 9218651393 tariff6)))

private theorem partlateZ0 : Safe fineLate ⟨0,300000000,2750000000,4625000000,5421875000,
    5931640625,92000,121000⟩ :=
    verified cellslateZ0 (by decide +kernel)

private def cellslateZ1 : Cover 7900 :=
    (.risk 210000000
      (.risk 105000000
        (.distance 6186523438
          (.source 110000
            (.risk 52500000
              (.empty 4729162110 4625000000)
              (.distance 6059082032
                (.leaf ⟨4612502235,4625000000,13226,14099,92000,110000,137349609150,1992791112683,
                    857051348,1002531597,20866164,0,4500000⟩ (.smooth 1 83 77671225 14243348 22935)
                    ⟨3182239000,6078480,282656566⟩ 40135179030 34665381262 tariff1)
                (.empty 4680619924 4625000000)))
            (.risk 52500000
              (.empty 4729162110 4625000000)
              (.leaf ⟨4612502235,4625000000,13226,14609,110000,116339,376386299329,3581898853404,
                  814965142,857051790,13643658,0,1500000⟩ (.smooth 1 83 57243408 6189904 5231)
                  ⟨3424146000,2532911,80856278⟩ 19034184873 15472959171 tariff6)))
          (.empty 4748522217 4625000000))
        (.distance 6186523438
          (.source 110000
            (.risk 157500000
              (.leaf ⟨4495743041,4625000000,13226,15076,92000,110000,137349609150,2442292494354,
                  857051348,1002531597,21742254,0,4500000⟩ (.smooth 1 79 77671225 16433573 22935)
                  ⟨3423657000,2499442,69167799⟩ 18192822711 13935833808 tariff1)
              (.leaf ⟨4378884274,4625000000,13226,15544,92000,110000,137349609150,2690046845543,
                  857051348,1002531597,22483808,0,4500000⟩ (.smooth 1 76 77671225 18287458 22935)
                  ⟨3523657000,1632323,32769391⟩ 12238993741 9444926428 tariff1))
            (.risk 157500000
              (.leaf ⟨4495743041,4625000000,13226,15076,110000,116806,376386299329,4119891842391,
                  812020319,857051790,14086289,0,1500000⟩ (.smooth 1 79 57243408 7296483 5231)
                  ⟨3423657000,2499442,69167799⟩ 18192822711 13935833808 tariff6)
              (.leaf ⟨4378884274,4625000000,13226,15544,110000,117274,376386299329,4742616393332,
                  809089530,857051790,14468161,0,1500000⟩ (.smooth 1 76 57243408 8251162 5231)
                  ⟨3523657000,1632323,32769391⟩ 12238993741 9444926428 tariff6)))
          (.source 110000
            (.risk 157500000
              (.empty 4636737394 4625000000)
              (.leaf ⟨4524865198,4625000000,14246,15979,92000,110000,165823236166,2941432428515,
                  857051348,1002531597,21511698,0,4500000⟩ (.smooth 1 80 77671225 15857185 22935)
                  ⟨3726099000,738713,15952924⟩ 6352142586 4929471961 tariff1))
            (.risk 157500000
              (.empty 4636737394 4625000000)
              (.leaf ⟨4524865198,4625000000,14246,15979,110000,117709,474347145030,5408114774723,
                  806383493,857051790,13968873,0,1500000⟩ (.smooth 1 80 57243408 7002942 5231)
                  ⟨3726099000,738713,15952924⟩ 6352142586 4929471961 tariff6)))))
      (.distance 6186523438
        (.leaf ⟨4178322562,4625000000,13226,16346,92000,118076,137349609150,6043852480028,
            804113881,1002531597,41995470,0,1500000⟩ (.smooth 5 69 77671225 23437336 22935)
            ⟨3724146000,682519,8524702⟩ 5872416169 4893547441 tariff6)
        (.leaf ⟨4332880426,4625000000,14246,16747,92000,118477,165823236166,6826774782754,
            801647946,1002531597,40474350,0,1500000⟩ (.smooth 5 74 77671225 19634538 22935)
            ⟨3876587000,401413,6523304⟩ 3990289443 3380360785 tariff34)))

private theorem partlateZ1 : Safe fineLate ⟨0,300000000,2750000000,4625000000,5931640625,
    6441406250,92000,121000⟩ :=
    verified cellslateZ1 (by decide +kernel)

private def cellslateZ2 : Cover 7900 :=
    (.distance 6951171875
      (.risk 210000000
        (.empty 4669220870 4625000000)
        (.distance 6696289062
          (.source 110000
            (.leaf ⟨4485107100,4625000000,15265,17158,92000,110000,199629511462,3738778848635,
                857051348,1002531597,39193964,0,4500000⟩ (.smooth 5 79 77671225 16433573 22935)
                ⟨4079028000,167014,2915809⟩ 2309395273 2024216167 tariff17)
            (.leaf ⟨4485107100,4625000000,15265,17158,110000,118888,596113265772,7737707585862,
                799135485,857051790,27605645,0,1500000⟩ (.smooth 5 79 57243408 7296483 5231)
                ⟨4053540000,190550,3181566⟩ 2434363840 2053532845 tariff6))
          (.empty 4635278352 4625000000)))
      (.empty 4783628032 4625000000))

private theorem partlateZ2 : Safe fineLate ⟨0,300000000,2750000000,4625000000,6441406250,
    7460937500,92000,121000⟩ :=
    verified cellslateZ2 (by decide +kernel)

private def cellslateZ3 : Cover 7900 :=
    (.empty 5075632959 4625000000)

private theorem partlateZ3 : Safe fineLate ⟨0,300000000,2750000000,4625000000,7460937500,
    9500000000,92000,121000⟩ :=
    verified cellslateZ3 (by decide +kernel)

private theorem lateZ : Safe fineLate ⟨0,300000000,2750000000,4625000000,5421875000,9500000000,
    92000,121000⟩ :=
    (distance_split 7460937500 (distance_split 6441406250 (distance_split 5931640625 partlateZ0
    partlateZ1) partlateZ2) partlateZ3)

private def cellslateU0 : Cover 7900 :=
    (.distance 7460937500
      (.empty 6625000000 6134298100)
      (.risk 400000000
        (.distance 8480468750
          (.empty 6625000000 6600611354)
          (.risk 210000000
            (.distance 8990234375
              (.risk 105000000
                (.distance 8735351562
                  (.source 110000
                    (.leaf ⟨6625000000,6718760452,15046,16754,92000,110000,191868425451,
                        3445058670931,
                        857051348,1002531597,16263016,0,1500000⟩ (.smooth 1 128 77671225
                            2735479 22935)
                        ⟨5273071000,537,90194⟩ 1005583617 1003511729 tariff22)
                    (.leaf ⟨6625000000,6718760452,15046,16754,110000,118484,567671166193,
                        6841330178071,
                        801605037,857051790,333241,179354593,1500000⟩ (.cone 18437 153532725 154129)
                        ⟨5273071000,537,90194⟩ 1005583617 1003511729 tariff50))
                  (.leaf ⟨6625000000,6750000000,15941,17774,92000,119504,225450862852,9342750106039,
                      795397959,1002531597,16263016,0,1500000⟩ (.smooth 1 128 77671225 2735479
                          22935)
                      ⟨5525513000,133,22438⟩ 1001415062 1000898968 tariff35))
                (.leaf ⟨6625000000,6692697897,15151,17774,92000,119504,195554058809,9342750106039,
                    795397959,1002531597,16263016,0,1500000⟩ (.smooth 1 128 77671225 2735479 22935)
                    ⟨5830908000,18,743⟩ 1000204967 1000077876 tariff22))
              (.leaf ⟨6625000000,6750000000,16960,19000,92000,120730,270238979522,13633082763558,
                  788058054,1002531597,16263016,0,1500000⟩ (.smooth 1 128 77671225 2735479 22935)
                  ⟨6085791000,4,358⟩ 1000047994 1000014297 tariff35))
            (.leaf ⟨6625000000,6750000000,14921,19000,92000,120730,187564403134,13633082763558,
                788058054,1002531597,4798403,185358257,1500000⟩ (.cone 20583 783615812 235605)
                ⟨6146582000,1,18⟩ 1000013019 999971283 tariff22)))
        (.empty 6625000000 6554152233)))

private theorem partlateU0 : Safe fineLate ⟨0,900000000,6625000000,6750000000,5421875000,
    9500000000,92000,121000⟩ :=
    verified cellslateU0 (by decide +kernel)

private theorem lateU : Safe fineLate ⟨0,900000000,6625000000,6750000000,5421875000,9500000000,
    92000,121000⟩ :=
    partlateU0

private def cellssharpZ0 : Cover 7240 :=
    (.distance 6394531250
      (.risk 52500000
        (.source 92000
          (.distance 6291015625
            (.risk 26250000
              (.empty 4916528322 4875000000)
              (.leaf ⟨4860721202,4875000000,13249,13972,89250,92000,118329558042,516104626254,
                  1002531179,1028925871,20846541,0,1500000⟩ (.smooth 1 91 81683960 12223422 28800)
                  ⟨3202393000,6220623,578670616⟩ 42508425354 37455739933 tariff7))
            (.empty 4913829055 4875000000))
          (.source 99943
            (.distance 6291015625
              (.risk 26250000
                (.empty 4916528322 4875000000)
                (.leaf ⟨4860721202,4875000000,13249,13972,92000,99943,137938435951,923781162515,
                    932985770,1002531597,19441120,0,4500000⟩ (.smooth 1 91 77671225 10680740 22935)
                    ⟨3202393000,6220623,578670616⟩ 42508425354 37455739933 tariff7))
              (.empty 4913829055 4875000000))
            (.distance 6291015625
              (.risk 26250000
                (.empty 4916528322 4875000000)
                (.leaf ⟨4860721202,4875000000,13249,13972,99943,107472,215069797096,1609433873316,
                    875010789,932986182,16081487,0,4500000⟩ (.smooth 1 91 67545933 7245290 11914)
                    ⟨3202393000,6220623,578670616⟩ 42508425354 37455739933 tariff7))
              (.empty 4913829055 4875000000))))
        (.source 92000
          (.leaf ⟨4749041745,4875000000,13249,14832,89250,92000,118329558042,595520981694,
              1002531179,1028925871,21586729,0,1500000⟩ (.smooth 1 87 81683960 14073891 28800)
              ⟨3606738000,1310520,43883963⟩ 10594220689 8876752382 tariff7)
          (.source 100166
            (.leaf ⟨4749041745,4875000000,13249,14832,92000,100166,137938435951,1101406471597,
                931164586,1002531597,20103916,0,4500000⟩ (.smooth 1 87 77671225 12337730 22935)
                ⟨3606738000,1310520,43883963⟩ 10594220689 8876752382 tariff7)
            (.leaf ⟨4749041745,4875000000,13249,14832,100166,108332,217774185038,2045214191037,
                868821452,931164998,16476998,0,4500000⟩ (.smooth 1 87 67289582 8359579 11697)
                ⟨3606738000,1310520,43883963⟩ 10594220689 8876752382 tariff7))))
      (.risk 52500000
        (.empty 4966873817 4875000000)
        (.source 92000
          (.distance 6498046875
            (.leaf ⟨4858923124,4875000000,14078,14807,89250,92000,137211183150,593063088186,
                1002531179,1028925871,20846541,0,1500000⟩ (.smooth 1 91 81683960 12223422 28800)
                ⟨3691260000,918921,32389741⟩ 7495826220 6751055007 tariff7)
            (.empty 4913680346 4875000000))
          (.source 100360
            (.distance 6498046875
              (.leaf ⟨4858923124,4875000000,14078,14807,92000,100360,160786613296,1112517876988,
                  929585691,1002531597,19441120,0,4500000⟩ (.smooth 1 91 77671225 10680740 22935)
                  ⟨3691260000,918921,32389741⟩ 7495826220 6751055007 tariff7)
              (.empty 4913680346 4875000000))
            (.distance 6498046875
              (.leaf ⟨4858923124,4875000000,14078,14807,100360,108307,260778237443,2030966723302,
                  869000200,929586103,15929560,0,4500000⟩ (.smooth 1 91 67067701 7099614 11512)
                  ⟨3555908000,1627764,84762162⟩ 12254580054 10820234713 tariff7)
              (.empty 4913680346 4875000000))))))

private theorem partsharpZ0 : Safe refined ⟨0,105000000,3375000000,4875000000,6187500000,
    6601562500,89250,110000⟩ :=
    verified cellssharpZ0 (by decide +kernel)

private def cellssharpZ1 : Cover 7240 :=
    (.distance 6394531250
      (.risk 157500000
        (.leaf ⟨4637275164,4875000000,13249,15280,89250,108780,118329558042,2318749565204,
            865630099,1028925871,22212095,0,4500000⟩ (.smooth 1 84 81683960 15637305 28800)
            ⟨3611035000,1264929,36942533⟩ 9969119120 8026647780 tariff69)
        (.leaf ⟨4525421253,4875000000,13249,15727,89250,109227,118329558042,2629392138310,
            862468012,1028925871,23151572,0,4500000⟩ (.smooth 1 80 81683960 17985999 28800)
            ⟨3711035000,811227,17152800⟩ 6755566924 5506238468 tariff19))
      (.risk 157500000
        (.leaf ⟨4750893751,4875000000,14078,15653,89250,109153,137211183150,2575145700784,
            862989971,1028925871,21392089,0,4500000⟩ (.smooth 1 88 81683960 13587291 28800)
            ⟨3885254000,403463,9940159⟩ 4078942009 3495017988 tariff19)
        (.leaf ⟨4642785525,4875000000,14078,16086,89250,109586,137211183150,2909768097885,
            859944303,1028925871,22212095,0,4500000⟩ (.smooth 1 84 81683960 15637305 28800)
            ⟨3889551000,400196,8807896⟩ 3942543326 3285807963 tariff36)))

private theorem partsharpZ1 : Safe refined ⟨105000000,210000000,3375000000,4875000000,
    6187500000,6601562500,89250,110000⟩ :=
    verified cellssharpZ1 (by decide +kernel)

private def cellssharpZ2 : Cover 7240 :=
    (.risk 105000000
      (.empty 4968323167 4875000000)
      (.distance 6808593750
        (.risk 157500000
          (.source 92000
            (.distance 6705078125
              (.leaf ⟨4863788750,4875000000,14906,15616,89250,92000,158795117675,677482995865,
                  1002531179,1028925871,20846541,0,1500000⟩ (.smooth 1 91 81683960 12223422 28800)
                  ⟨3994775000,260189,6498818⟩ 2897265887 2678639826 tariff13)
              (.empty 4919986517 4875000000))
            (.leaf ⟨4863788750,4875000000,14906,16030,92000,109530,187053953826,2864082651962,
                860337049,1002531597,19441120,0,4500000⟩ (.smooth 1 91 77671225 10680740 22935)
                ⟨4054297000,205562,6015455⟩ 2659678062 2380886688 tariff19))
          (.source 92000
            (.leaf ⟨4759182894,4875000000,14906,16448,89250,92000,158795117675,775600258266,
                1002531179,1028925871,21392089,0,1500000⟩ (.smooth 1 88 81683960 13587291 28800)
                ⟨4088770000,170635,4059506⟩ 2348371885 2086413668 tariff19)
            (.leaf ⟨4759182894,4875000000,14906,16448,92000,109948,187053953826,3223779407016,
                857413697,1002531597,19929415,0,4500000⟩ (.smooth 1 88 77671225 11901477 22935)
                ⟨4088770000,170635,4059506⟩ 2348371885 2086413668 tariff71)))
        (.risk 157500000
          (.empty 4976028237 4875000000)
          (.source 92000
            (.distance 6912109375
              (.risk 183750000
                (.empty 4925374467 4875000000)
                (.leaf ⟨4874704449,4875000000,15734,16400,89250,92000,183453632983,769605919515,
                    1002531179,1028925871,20846541,0,1500000⟩ (.smooth 1 91 81683960 12223422 28800)
                    ⟨4212939000,98560,2132209⟩ 1725250608 1630686313 tariff13))
              (.empty 4932162176 4875000000))
            (.source 101000
              (.distance 6912109375
                (.risk 183750000
                  (.empty 4925374467 4875000000)
                  (.leaf ⟨4874704449,4875000000,15734,16400,92000,101000,217234305089,1566595350322,
                      924412653,1002531597,19441120,0,4500000⟩ (.smooth 1 91 77671225 10680740
                          22935)
                      ⟨4212939000,98560,2132209⟩ 1725250608 1630686313 tariff13))
                (.empty 4932162176 4875000000))
              (.leaf ⟨4874704449,4875000000,15734,16814,101000,110000,378542821348,3487261553962,
                  857051348,924413065,15700550,0,4500000⟩ (.smooth 1 91 66343121 6881794 10923)
                  ⟨4267285000,77650,1925168⟩ 1635368497 1508373657 tariff15))))))

private theorem partsharpZ2 : Safe refined ⟨0,210000000,3375000000,4875000000,6601562500,
    7015625000,89250,110000⟩ :=
    verified cellssharpZ2 (by decide +kernel)

private def cellssharpZ3 : Cover 7240 :=
    (.empty 4989430169 4875000000)

private theorem partsharpZ3 : Safe refined ⟨0,210000000,3375000000,4875000000,7015625000,
    7843750000,89250,110000⟩ :=
    verified cellssharpZ3 (by decide +kernel)

private def cellssharpZ4 : Cover 7240 :=
    (.empty 5441670176 4875000000)

private theorem partsharpZ4 : Safe refined ⟨0,210000000,3375000000,4875000000,7843750000,
    9500000000,89250,110000⟩ :=
    verified cellssharpZ4 (by decide +kernel)

private theorem sharpZ : Safe refined ⟨0,210000000,3375000000,4875000000,6187500000,9500000000,
    89250,110000⟩ :=
    (distance_split 7843750000 (distance_split 7015625000 (distance_split 6601562500 (risk_split
    105000000 partsharpZ0 partsharpZ1) partsharpZ2) partsharpZ3) partsharpZ4)

private def cellssharpU0 : Cover 7240 :=
    (.empty 6437500000 6300951097)

private theorem partsharpU0 : Safe refined ⟨0,850000000,6437500000,6750000000,6187500000,
    7843750000,89250,110000⟩ :=
    verified cellssharpU0 (by decide +kernel)

private def cellssharpU1 : Cover 7240 :=
    (.distance 8671875000
      (.risk 210000000
        (.distance 8257812500
          (.risk 105000000
            (.distance 8050781250
              (.empty 6437500000 6395591045)
              (.risk 52500000
                (.source 92000
                  (.leaf ⟨6437500000,6490672692,14240,15532,89250,92000,141209333695,668233892729,
                      1002531179,1028925871,733465,227733897,1500000⟩ (.cone 17687 80605936 664278)
                      ⟨4913379000,4077,615920⟩ 1040399379 1031015605 tariff7)
                  (.source 100516
                    (.distance 8154296875
                      (.risk 26250000
                        (.leaf ⟨6437500000,6443078743,14430,15118,92000,100516,171506487682,
                            1192335296827,
                            928319729,1002531597,16263016,0,4500000⟩ (.smooth 1 128 77671225
                                2735479 22935)
                            ⟨4769385000,8282,1514881⟩ 1075610792 1064372320 tariff48)
                        (.empty 6437500000 6403145298))
                      (.leaf ⟨6437500000,6490672692,14654,15532,92000,100516,178667897081,
                          1286736175160,
                          928319729,1002531597,632748,221892008,4500000⟩ (.cone 17687 80605936
                              565079)
                          ⟨4921143000,3855,590410⟩ 1035529934 1030347521 tariff7))
                    (.distance 8154296875
                      (.risk 26250000
                        (.leaf ⟨6437500000,6443078743,14430,15118,100516,108618,282652355396,
                            2215729442369,
                            866781540,928320141,367464,207307590,1500000⟩ (.cone 17687 40484340
                                343873)
                            ⟨4769385000,8282,1514881⟩ 1075610792 1064372320 tariff16)
                        (.empty 6437500000 6403145298))
                      (.risk 26250000
                        (.leaf ⟨6437500000,6490672692,14654,15532,100516,109032,295762173968,
                            2488916438694,
                            863844740,928320141,13712149,0,1500000⟩ (.smooth 1 128 66890042
                                1643061 11366)
                            ⟨4871143000,5025,922073⟩ 1046397483 1039550218 tariff75)
                        (.source 104774
                          (.leaf ⟨6437500000,6451236073,14812,15532,100516,104774,305350122655,
                              1788660892213,
                              894982806,928320141,13712149,0,1500000⟩ (.smooth 1 128 66890042
                                  1643061 11366)
                              ⟨4910791000,3917,565813⟩ 1035225488 1029333279 tariff16)
                          (.distance 8206054688
                            (.empty 6437500000 6427179209)
                            (.leaf ⟨6437500000,6451236073,15019,15532,104774,109032,
                                411480441174,2488916438694,
                                863844740,894983227,12664439,0,1500000⟩ (.smooth 1 128 62290611
                                    1274385 8015)
                                ⟨4944849000,3430,481725⟩ 1029415301 1026860115 tariff76)))))))
                (.empty 6437500000 6411799453)))
            (.empty 6437500000 6332926214))
          (.risk 105000000
            (.distance 8464843750
              (.risk 52500000
                (.source 92000
                  (.leaf ⟨6437500000,6586163869,14686,16360,89250,92000,152775436015,764642871502,
                      1002531179,1028925871,17247731,0,1500000⟩ (.smooth 1 128 81683960 3226396
                          28800)
                      ⟨4871191000,5093,1591243⟩ 1050526112 1034895786 tariff7)
                  (.source 100930
                    (.leaf ⟨6437500000,6586163869,14686,16360,92000,100930,179713203015,
                        1546593011434,
                        924975802,1002531597,632748,221892008,1500000⟩ (.cone 17687 80605936 565079)
                        ⟨5091895000,1544,245443⟩ 1015803599 1012001406 tariff16)
                    (.leaf ⟨6437500000,6586163869,14686,16360,100930,109860,305094277351,
                        3144367931699,
                        858027568,924976214,398928,204726545,1500000⟩ (.cone 17687 80605936 335721)
                        ⟨5033770000,2122,332360⟩ 1020344872 1013475824 tariff23)))
                (.leaf ⟨6437500000,6509205555,14994,16360,89250,109860,161263317318,3144367931699,
                    858027568,1028925871,1011565,220747801,1500000⟩ (.cone 18269 223592281 560126)
                    ⟨5179785000,916,69870⟩ 1008114027 1004553787 tariff23))
              (.leaf ⟨6437500000,6682035453,15131,17188,89250,110000,165175957198,3761504891955,
                  857051348,1028925871,902885,223810963,1500000⟩ (.cone 17687 159798799 664278)
                  ⟨5249707000,662,106628⟩ 1006679742 1004683111 tariff23))
            (.leaf ⟨6437500000,6531767117,14904,17188,89250,110000,158739427105,3761504891955,
                857051348,1028925871,17247731,0,1500000⟩ (.smooth 1 128 81683960 3226396 28800)
                ⟨5563477000,91,3683⟩ 1000992753 1000491821 tariff23)))
        (.empty 6437500000 6381498781))
      (.leaf ⟨6437500000,6750000000,15687,17750,89250,110000,181965054348,4212042524629,
          857051348,1028925871,3448064,205001898,1500000⟩ (.cone 17687 581604128 664278)
          ⟨6155078000,2,118⟩ 1000026718 1000004870 tariff23))

private theorem partsharpU1 : Safe refined ⟨0,400000000,6437500000,6750000000,7843750000,
    9500000000,89250,110000⟩ :=
    verified cellssharpU1 (by decide +kernel)

private def cellssharpU2 : Cover 7240 :=
    (.distance 8671875000
      (.empty 6437500000 6109584648)
      (.leaf ⟨6437500000,6545955893,16503,17750,89250,110000,209448972338,4212042524629,
          857051348,1028925871,16768637,171776793,4500000⟩ (.cone 21733 1552400354 199719)
          ⟨3000000000,0,1⟩ 1000000000 1000000000 tariff7))

private theorem partsharpU2 : Safe refined ⟨400000000,850000000,6437500000,6750000000,
    7843750000,9500000000,89250,110000⟩ :=
    verified cellssharpU2 (by decide +kernel)

private theorem sharpU : Safe refined ⟨0,850000000,6437500000,6750000000,6187500000,9500000000,
    89250,110000⟩ :=
    (distance_split 7843750000 partsharpU0 (risk_split 400000000 partsharpU1 partsharpU2))

private def cellsinitialA0 : Cover 13760 :=
    (.source 92000
      (.risk 105000000
        (.offset 4209494861
          (.leaf ⟨3460239722,4209494861,8672,13655,58422,92000,12436341297,489364362645,
              1002531179,1443832175,57692748,763510338,1500000⟩ (.cone 5778 430804975 52014663)
              ⟨2400000000,73764631,2223105195⟩ 280467593866 276769622791 tariff2)
          (.source 80000
            (.leaf ⟨4209494861,4958750000,7660,10658,57410,80000,10435580248,133957792367,
                1128035306,1462541804,72591218,0,1500000⟩ (.smooth 1 70 160367748 102254178 417835)
                ⟨2400000000,51773497,955537929⟩ 227221910018 194978864057 tariff2)
            (.leaf ⟨4209494861,4958750000,7660,10658,80000,92000,27843443765,292411141025,
                1002531179,1128035976,34260665,0,1500000⟩ (.smooth 1 70 97571678 37930012 62182)
                ⟨2400000000,73764631,2223105195⟩ 280467593866 276769622791 tariff2)))
        (.offset 3913164641
          (.source 80000
            (.distance 4595625000
              (.leaf ⟨3094506850,3913164641,9857,14245,59607,80000,15277371242,224374656250,
                  1128035306,1422460678,69179234,619827978,1500000⟩ (.cone 7758 1200421307 33442068)
                  ⟨2400000000,52884230,644436300⟩ 208509133461 190074983029 tariff2)
              (.leaf ⟨3243507098,3913164641,10729,14521,60479,80000,17784016527,233160589800,
                  1128035306,1407092481,60187314,593807182,1500000⟩ (.cone 8106 1126104664 30056760)
                  ⟨2600000000,26215696,277251823⟩ 116500323979 103039585656 tariff2))
            (.leaf ⟨3094506850,3913164641,9857,15117,80000,92000,40632331976,624205935451,
                1002531179,1128035976,43517183,491534331,1500000⟩ (.cone 7758 1200421307 15174921)
                ⟨2400000000,48709945,705209951⟩ 209395234534 159285373280 tariff2))
          (.source 80000
            (.distance 4595625000
              (.leaf ⟨3913164641,4636578788,7660,10970,57410,80000,10435580248,140278476492,
                  1128035306,1462541804,39272180,526075492,1500000⟩ (.cone 9965 866934088 23446778)
                  ⟨2400000000,52884230,644436300⟩ 208509133461 190074983029 tariff2)
              (.risk 157500000
                (.leaf ⟨3913164641,4731822433,7660,11843,57410,80000,10435580248,159391830713,
                    1128035306,1462541804,35361004,552509740,1500000⟩ (.cone 9965 733923182
                        23446778)
                    ⟨2400000000,48799055,828026216⟩ 210378259759 180004419431 tariff2)
                (.leaf ⟨3913164641,4597172523,7993,11843,57743,80000,11055511900,159391830713,
                    1128035306,1456337891,37874521,504907250,1500000⟩ (.cone 10963 971202524
                        18814686)
                    ⟨2500000000,35084197,437740790⟩ 151870388208 129598421216 tariff30)))
            (.leaf ⟨3913164641,4731822433,7660,11843,80000,92000,27843443765,359375690055,
                1002531179,1128035976,20927744,405753927,1500000⟩ (.cone 9965 866934088 8719568)
                ⟨2575000000,27985227,293218430⟩ 125670816015 105399311076 tariff2))))
      (.risk 105000000
        (.leaf ⟨3460239722,4958750000,7660,13655,92000,115385,46717576041,2695723823517,
            821044762,1002531597,20772384,530146960,1500000⟩ (.cone 5778 430804975 16826722)
            ⟨2400000000,73764631,2223105195⟩ 280467593866 276769622791 tariff10)
        (.offset 3913164641
          (.leaf ⟨3094506850,3913164641,9857,15117,92000,116847,72274636147,4170923490734,
              811762757,1002531597,34979579,436846615,1500000⟩ (.cone 7758 1200421307 9789542)
              ⟨2400000000,48709945,705209951⟩ 209395234534 159285373280 tariff10)
          (.distance 4595625000
            (.leaf ⟨3913164641,4636578788,7660,10970,92000,112700,46717576041,1225602082983,
                838629675,1002531597,16147141,360610070,1500000⟩ (.cone 9965 866934088 5296124)
                ⟨2400000000,52884230,644436300⟩ 208509133461 190074983029 tariff10)
            (.leaf ⟨3913164641,4731822433,7660,11843,92000,113573,46717576041,1580642885766,
                832833841,1002531597,16147141,360610070,1500000⟩ (.cone 9965 866934088 5296124)
                ⟨2425000000,44261276,683949988⟩ 191441407460 163011872890 tariff10)))))

private theorem partinitialA0 : Safe roughA ⟨0,210000000,900000000,5335000000,4377500000,
    4813750000,57250,124000⟩ :=
    verified cellsinitialA0 (by decide +kernel)

private def cellsinitialA1 : Cover 13760 :=
    (.offset 4443819076
      (.source 80000
        (.distance 5031875000
          (.risk 52500000
            (.leaf ⟨3877656453,4443819076,9479,12857,59229,80000,14305866382,184455452425,
                1128035306,1429216204,37096964,693478235,1500000⟩ (.cone 7448 183282351 36155139)
                ⟨2477766000,66702502,3780331206⟩ 279671326777 275923041534 tariff2)
            (.leaf ⟨3714747370,4443819076,9479,13509,59229,80000,14305866382,202351583637,
                1128035306,1429216204,37953204,640786008,1500000⟩ (.cone 8186 515663700 31127572)
                ⟨2477766000,47616918,1296396832⟩ 214135402605 186557200816 tariff2))
          (.risk 52500000
            (.leaf ⟨3993760662,4443819076,10352,13265,60102,80000,16652286482,195482779064,
                1128035306,1413700106,32559344,652302463,1500000⟩ (.cone 7912 173485650 31764043)
                ⟨2586828000,50113274,3310615870⟩ 223955043290 215943265673 tariff2)
            (.leaf ⟨3839073416,4443819076,10352,13884,60102,80000,16652286482,213322562738,
                1128035306,1413700106,33352216,607428647,1500000⟩ (.cone 8604 488278304 27549394)
                ⟨2586828000,33739939,1070752883⟩ 163271708078 136448665278 tariff2)))
        (.distance 5031875000
          (.risk 52500000
            (.leaf ⟨3877656453,4443819076,9479,12857,80000,92000,38116126943,427568024193,
                1002531179,1128035976,17134152,547340840,1500000⟩ (.cone 7448 183282351 16388691)
                ⟨2477766000,66702502,3780331206⟩ 279671326777 275923041534 tariff2)
            (.leaf ⟨3714747370,4443819076,9479,13509,80000,92000,38116126943,477480487469,
                1002531179,1128035976,19029979,505752501,1500000⟩ (.cone 8186 515663700 13640612)
                ⟨2477766000,47616918,1296396832⟩ 214135402605 186557200816 tariff2))
          (.risk 52500000
            (.leaf ⟨3993760662,4443819076,10352,13265,80000,92000,44151051984,458208211544,
                1002531179,1128035976,15241241,520492743,1500000⟩ (.cone 7912 173485650 14604624)
                ⟨2586828000,50113274,3310615870⟩ 223955043290 215943265673 tariff2)
            (.leaf ⟨3839073416,4443819076,10352,13884,80000,92000,44151051984,508550501211,
                1002531179,1128035976,16919390,484686508,1500000⟩ (.cone 8604 488278304 12287115)
                ⟨2586828000,33739939,1070752883⟩ 163271708078 136448665278 tariff2))))
      (.source 80000
        (.distance 5031875000
          (.risk 52500000
            (.leaf ⟨4443819076,5086013612,7660,10593,57410,80000,10435580248,132673254004,
                1128035306,1462541804,65051044,0,1500000⟩ (.smooth 1 78 160367748 83403744 417835)
                ⟨2477766000,66702502,3780331206⟩ 279671326777 275923041534 tariff2)
            (.leaf ⟨4443819076,4957131815,7660,10593,57410,80000,10435580248,132673254004,
                1128035306,1462541804,65051044,0,1500000⟩ (.smooth 1 78 160367748 83403744 417835)
                ⟨2477766000,47616918,1296396832⟩ 214135402605 186557200816 tariff2))
          (.risk 52500000
            (.leaf ⟨4443819076,5172890783,7660,11465,57410,80000,10435580248,150849976121,
                1128035306,1462541804,65051044,0,1500000⟩ (.smooth 1 78 160367748 83403744 417835)
                ⟨2586828000,50113274,3310615870⟩ 223955043290 215943265673 tariff30)
            (.leaf ⟨4443819076,5049303212,7930,11465,57680,80000,10935468856,150849976121,
                1128035306,1457508005,64419186,0,1500000⟩ (.smooth 1 78 159321760 82357757 408340)
                ⟨2733641000,20797001,460200340⟩ 104102555182 90094740493 tariff2)))
        (.distance 5031875000
          (.risk 52500000
            (.leaf ⟨4443819076,5086013612,7660,10593,80000,92000,27843443765,289093618645,
                1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
                ⟨2477766000,66702502,3780331206⟩ 279671326777 275923041534 tariff2)
            (.leaf ⟨4443819076,4957131815,7660,10593,80000,92000,27843443765,289093618645,
                1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
                ⟨2477766000,47616918,1296396832⟩ 214135402605 186557200816 tariff2))
          (.risk 52500000
            (.leaf ⟨4443819076,5172890783,7660,11465,80000,92000,27843443765,336622617333,
                1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
                ⟨2586828000,50113274,3310615870⟩ 223955043290 215943265673 tariff2)
            (.leaf ⟨4443819076,5049303212,7930,11465,80000,92000,29192405668,336622617333,
                1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
                ⟨2586828000,33739939,1070752883⟩ 163271708078 136448665278 tariff2)))))

private theorem partinitialA1 : Safe roughA ⟨0,105000000,900000000,5335000000,4813750000,
    5250000000,57250,92000⟩ :=
    verified cellsinitialA1 (by decide +kernel)

private def cellsinitialA2 : Cover 13760 :=
    (.offset 4156915561
      (.source 80000
        (.distance 5031875000
          (.risk 157500000
            (.leaf ⟨3551567498,4156915561,10627,14162,60377,80000,17470244516,221790017158,
                1128035306,1408874754,42431455,587325052,1500000⟩ (.cone 8910 847231514 25558149)
                ⟨2552766000,32613483,603069971⟩ 150173897957 125805384828 tariff2)
            (.leaf ⟨3388115481,4156915561,10627,14816,60377,80000,17470244516,242883738455,
                1128035306,1408874754,52518333,548976337,1500000⟩ (.cone 9624 1178251521 22023091)
                ⟨2677766000,22232334,291777795⟩ 102282598195 86515746669 tariff2))
          (.risk 157500000
            (.leaf ⟨3684154403,4156915561,11499,14504,61249,80000,20347886512,232610830433,
                1128035306,1393767438,37208070,560508076,1500000⟩ (.cone 9285 802459973 22760682)
                ⟨2736828000,20059547,388292192⟩ 97838927443 81414394124 tariff2)
            (.leaf ⟨3529002577,4156915561,11499,15124,61249,80000,20347886512,253412841529,
                1128035306,1393767438,46019408,526899067,1500000⟩ (.cone 9957 1116224045 19749683)
                ⟨2933641000,10088589,121158599⟩ 51137083364 44230755766 tariff2)))
        (.distance 5031875000
          (.leaf ⟨3388115481,4156915561,10627,14816,80000,92000,46221227104,593946860587,
              1002531179,1128035976,33436912,460687149,1500000⟩ (.cone 8471 1060478930 12703074)
              ⟨2602766000,28410924,462569584⟩ 130523729811 110111321150 tariff2)
          (.leaf ⟨3529002577,4156915561,11499,15124,80000,92000,53371210983,624926081890,
              1002531179,1128035976,29470312,445665673,1500000⟩ (.cone 8848 1002123433 11557897)
              ⟨2761828000,18018701,317197426⟩ 88231132570 73073747835 tariff57)))
      (.source 80000
        (.distance 5031875000
          (.risk 157500000
            (.leaf ⟨4156915561,4828250018,7941,11740,57691,80000,10956334368,157022878529,
                1128035306,1457303579,72899842,0,1500000⟩ (.smooth 1 69 159279345 103581028 407958)
                ⟨2674578000,22622520,330574615⟩ 107092643243 93450019715 tariff2)
            (.leaf ⟨4156915561,4699368221,8457,11740,58207,80000,11981308734,157022878529,
                1128035306,1447771231,71563952,0,1500000⟩ (.smooth 1 69 157307053 101246614 390431)
                ⟨2677766000,22232334,291777795⟩ 102282598195 86515746669 tariff117))
          (.risk 157500000
            (.source 68000
              (.leaf ⟨4156915561,4925715641,8424,12613,58174,68000,11912966328,78217564882,
                  1286019433,1448377527,71648515,0,1500000⟩ (.smooth 1 69 157432177 101394277
                      391529)
                  ⟨2875000000,12775821,199377055⟩ 65615827304 58086088773 tariff30)
              (.leaf ⟨4156915561,4925715641,8424,12613,68000,80000,18562687326,178126205548,
                  1128035306,1286022590,50990868,0,1500000⟩ (.smooth 1 69 125506739 65866923 170284)
                  ⟨2736828000,20059547,388292192⟩ 97838927443 81414394124 tariff2))
            (.source 68000
              (.distance 5140937500
                (.leaf ⟨4156915561,4750682063,9124,12177,58874,68000,13450700325,74305934803,
                    1286019433,1435613080,69879866,0,1500000⟩ (.smooth 1 69 154807136 98308944
                        368896)
                    ⟨2776383000,16506983,230521499⟩ 76538550400 69524168100 tariff30)
                (.leaf ⟨4156915561,4802128071,9355,12613,59105,68000,14001058824,78217564882,
                    1286019433,1431444808,69307612,0,1500000⟩ (.smooth 1 69 153954122 97312093
                        361721)
                    ⟨2941820000,9774245,118608944⟩ 47776267395 43790169657 tariff30))
              (.leaf ⟨4156915561,4802128071,8918,12613,68000,80000,19959483134,178126205548,
                  1128035306,1286022590,50990868,0,1500000⟩ (.smooth 1 69 125506739 65866923 170284)
                  ⟨2836828000,13933921,197236504⟩ 68389204259 56840099363 tariff2))))
        (.distance 5031875000
          (.leaf ⟨4156915561,4828250018,7941,11740,80000,92000,29248572309,353039694698,
              1002531179,1128035976,34751029,0,1500000⟩ (.smooth 1 69 97571678 39155922 62182)
              ⟨2602766000,28410924,462569584⟩ 130523729811 110111321150 tariff2)
          (.leaf ⟨4156915561,4925715641,8424,12613,80000,92000,31811487549,410153568314,
              1002531179,1128035976,34751029,0,1500000⟩ (.smooth 1 69 97571678 39155922 62182)
              ⟨2933641000,10088589,121158599⟩ 51137083364 44230755766 tariff2))))

private theorem partinitialA2 : Safe roughA ⟨105000000,210000000,900000000,5335000000,
    4813750000,5250000000,57250,92000⟩ :=
    verified cellsinitialA2 (by decide +kernel)

private def cellsinitialA3 : Cover 13760 :=
    (.risk 105000000
      (.offset 4443819076
        (.distance 5031875000
          (.risk 52500000
            (.leaf ⟨3877656453,4443819076,9479,12857,92000,114587,67117352624,2128885264164,
                826197141,1002531597,11325906,486444137,1500000⟩ (.cone 7448 183282351 10662272)
                ⟨2477766000,66702502,3780331206⟩ 279671326777 275923041534 tariff10)
            (.leaf ⟨3714747370,4443819076,9479,13509,92000,115239,67117352624,2581477856418,
                821982839,1002531597,13488489,449482883,1500000⟩ (.cone 8186 515663700 8697626)
                ⟨2477766000,47616918,1296396832⟩ 214135402605 186557200816 tariff10))
          (.source 110000
            (.risk 52500000
              (.leaf ⟨3993760662,4443819076,10352,13265,92000,110000,79582070063,1672117312076,
                  857051348,1002531597,9949059,462583137,1500000⟩ (.cone 7912 173485650 9382159)
                  ⟨2586828000,50113274,3310615870⟩ 223955043290 215943265673 tariff10)
              (.leaf ⟨3839073416,4443819076,10352,13884,92000,110000,79582070063,1904972642136,
                  857051348,1002531597,11863747,430760675,1500000⟩ (.cone 8604 488278304 7745742)
                  ⟨2586828000,33739939,1070752883⟩ 163271708078 136448665278 tariff10))
            (.risk 52500000
              (.leaf ⟨3993760662,4443819076,10352,13265,110000,114995,193338946308,2401525370003,
                  823555155,857051790,5465705,395456569,1500000⟩ (.cone 7912 173485650 4979618)
                  ⟨2586828000,50113274,3310615870⟩ 223955043290 215943265673 tariff10)
              (.leaf ⟨3839073416,4443819076,10352,13884,110000,115614,193338946308,2885485330832,
                  819577515,857051790,7516041,368251942,1500000⟩ (.cone 8604 488278304 3994159)
                  ⟨2586828000,33739939,1070752883⟩ 163271708078 136448665278 tariff10))))
        (.distance 5031875000
          (.risk 52500000
            (.leaf ⟨4443819076,5086013612,7660,10593,92000,112323,46717576041,1098702106292,
                841156410,1002531597,21980937,0,1500000⟩ (.smooth 1 78 77671225 17030282 22935)
                ⟨2477766000,66702502,3780331206⟩ 279671326777 275923041534 tariff10)
            (.leaf ⟨4443819076,4957131815,7660,10593,92000,112323,46717576041,1098702106292,
                841156410,1002531597,21980937,0,1500000⟩ (.smooth 1 78 77671225 17030282 22935)
                ⟨2477766000,47616918,1296396832⟩ 214135402605 186557200816 tariff10))
          (.risk 52500000
            (.leaf ⟨4443819076,5172890783,7660,11465,92000,113195,46717576041,1415463673256,
                835333970,1002531597,21980937,0,1500000⟩ (.smooth 1 78 77671225 17030282 22935)
                ⟨2586828000,50113274,3310615870⟩ 223955043290 215943265673 tariff10)
            (.leaf ⟨4443819076,5049303212,7930,11465,92000,113195,49331297812,1415463673256,
                835333970,1002531597,21980937,0,1500000⟩ (.smooth 1 78 77671225 17030282 22935)
                ⟨2586828000,33739939,1070752883⟩ 163271708078 136448665278 tariff10))))
      (.offset 4156915561
        (.distance 5031875000
          (.leaf ⟨3388115481,4156915561,10627,14816,92000,116546,83930905968,3810858350044,
              813657325,1002531597,26465203,409431466,1500000⟩ (.cone 8471 1060478930 8037083)
              ⟨2602766000,28410924,462569584⟩ 130523729811 110111321150 tariff10)
          (.leaf ⟨3529002577,4156915561,11499,15124,92000,116854,99215841059,4179700866696,
              811718799,1002531597,23158279,396081268,1500000⟩ (.cone 8848 1002123433 7237672)
              ⟨2761828000,18018701,317197426⟩ 88231132570 73073747835 tariff10))
        (.distance 5031875000
          (.leaf ⟨4156915561,4828250018,7941,11740,92000,113470,49440581465,1533760208168,
              833513675,1002531597,24543759,0,1500000⟩ (.smooth 1 69 77671225 23437336 22935)
              ⟨2602766000,28410924,462569584⟩ 130523729811 110111321150 tariff10)
          (.risk 157500000
            (.leaf ⟨4156915561,4925715641,8424,12613,92000,114343,54464840744,1981238187916,
                827784895,1002531597,24543759,0,1500000⟩ (.smooth 1 69 77671225 23437336 22935)
                ⟨2736828000,20059547,388292192⟩ 97838927443 81414394124 tariff10)
            (.leaf ⟨4156915561,4802128071,8918,12613,92000,114343,60086673866,1981238187916,
                827784895,1002531597,24543759,0,1500000⟩ (.smooth 1 69 77671225 23437336 22935)
                ⟨2836828000,13933921,197236504⟩ 68389204259 56840099363 tariff10)))))

private theorem partinitialA3 : Safe roughA ⟨0,210000000,900000000,5335000000,4813750000,
    5250000000,92000,124000⟩ :=
    verified cellsinitialA3 (by decide +kernel)

private def cellsinitialA4 : Cover 13760 :=
    (.offset 3533495035
      (.risk 290000000
        (.leaf ⟨2814822069,3533495035,11376,16236,61126,92000,19914065959,749441944165,
            1002531179,1395880766,92016375,527068977,1500000⟩ (.cone 9664 1833561401 21127247)
            ⟨2550000000,29338634,270434413⟩ 127509441763 96125010639 tariff2)
        (.leaf ⟨2604467458,3533495035,11376,17078,61126,92000,19914065959,858311551840,
            1002531179,1395880766,117737516,480471133,1500000⟩ (.cone 10975 2300765907 15992101)
            ⟨2750000000,15613621,103480937⟩ 70407799587 59455577897 tariff2))
      (.source 80000
        (.risk 290000000
          (.distance 4595625000
            (.leaf ⟨3533495035,4354661752,8091,12489,57841,80000,11244873361,174983794840,
                1128035306,1454521038,58295643,493083278,1500000⟩ (.cone 10965 1416353609 18719505)
                ⟨2450000000,37874859,332601067⟩ 153181460423 133885530805 tariff30)
            (.offset 3998008824
              (.leaf ⟨3533495035,3998008824,10390,13362,60140,80000,16762933489,198188413224,
                  1128035306,1413031569,55235936,479018330,1500000⟩ (.cone 10965 1416353609
                      16788402)
                  ⟨2600000000,25547790,242920241⟩ 110691647892 94875994454 tariff2)
              (.leaf ⟨3998008824,4462522612,8532,11503,58282,80000,12138103841,151689955485,
                  1128035306,1446394966,41166399,449763089,1500000⟩ (.cone 12097 1217895288
                      14471614)
                  ⟨2700000000,18513735,148031019⟩ 82618249822 73078866944 tariff30)))
          (.distance 4595625000
            (.leaf ⟨3533495035,4139867820,8950,12489,58700,80000,13050666126,174983794840,
                1128035306,1438767157,64734298,445573151,1500000⟩ (.cone 12332 1695530673 13486517)
                ⟨2525000000,28858152,202975757⟩ 117271524033 102097862926 tariff2)
            (.leaf ⟨3533495035,4257341797,9353,13362,59103,80000,13996197027,198188413224,
                1128035306,1431480804,64203956,443316633,1500000⟩ (.cone 12332 1695530673 13215659)
                ⟨2775000000,14567241,97377590⟩ 64975172140 57788543284 tariff30)))
        (.risk 290000000
          (.leaf ⟨3533495035,4462522612,7660,13362,80000,92000,27843443765,465782743264,
              1002531179,1128035976,37454179,382404697,1500000⟩ (.cone 10965 1416353609 6759145)
              ⟨2550000000,29338634,270434413⟩ 127509441763 96125010639 tariff2)
          (.leaf ⟨3533495035,4257341797,8480,13362,80000,92000,32121182984,465782743264,
              1002531179,1128035976,44936460,349342520,1500000⟩ (.cone 12332 1695530673 4754525)
              ⟨2625000000,22180626,163472080⟩ 97144485703 72716860871 tariff2))))

private theorem partinitialA4 : Safe roughA ⟨210000000,350000000,900000000,5335000000,
    4377500000,4813750000,57250,92000⟩ :=
    verified cellsinitialA4 (by decide +kernel)

private def cellsinitialA5 : Cover 13760 :=
    (.risk 290000000
      (.distance 5031875000
        (.leaf ⟨3138519344,3814721512,11996,15814,61746,92000,22202715678,699747954822,
            1002531179,1385286407,71487207,500974937,1500000⟩ (.cone 10171 1626661716 18453451)
            ⟨2752766000,16546858,170220941⟩ 76689019697 64478499264 tariff2)
        (.leaf ⟨3292130689,3814721512,12868,16072,62618,92000,25892346183,729759994549,
            1002531179,1370628309,62582253,483997700,1500000⟩ (.cone 10459 1539759443 16672638)
            ⟨3033641000,6897211,62268693⟩ 35278428920 30568448484 tariff2))
      (.distance 5031875000
        (.leaf ⟨2950902525,3814721512,11996,16564,61746,92000,22202715678,790262336840,
            1002531179,1385286407,91689557,462296253,1500000⟩ (.cone 11359 2045631408 14298415)
            ⟨2852766000,11839249,94203128⟩ 54976834504 46603236177 tariff2)
        (.source 80000
          (.leaf ⟨3114118145,3814721512,12868,16784,62618,80000,25892346183,317321155068,
              1128035306,1370628309,80515221,449054358,1500000⟩ (.cone 11593 1938136635 13032583)
              ⟨3083641000,5543502,42907204⟩ 28624270698 24752938177 tariff2)
          (.leaf ⟨3114118145,3814721512,12868,16784,80000,92000,66601530673,818764118629,
              1002531179,1128035976,61293900,369574645,1500000⟩ (.cone 11593 1938136635 5753482)
              ⟨3011828000,7212715,61545369⟩ 35892647709 29962335877 tariff2))))

private theorem partinitialA5 : Safe roughA ⟨210000000,350000000,900000000,3814721512,
    4813750000,5250000000,57250,92000⟩ :=
    verified cellsinitialA5 (by decide +kernel)

private def cellsinitialA6 : Cover 13760 :=
    (.risk 290000000
      (.distance 5031875000
        (.source 68000
          (.offset 4192603968
            (.leaf ⟨3814721512,4192603968,10484,13109,60234,68000,17039888317,82872460956,
                1286019433,1411380249,44809642,454499207,1500000⟩ (.cone 11628 1290630991 14516753)
                ⟨2874578000,11378708,95724520⟩ 54207990647 47578254937 tariff2)
            (.leaf ⟨4192603968,4570486424,8973,11598,58723,68000,13102845534,69362707177,
                1286019433,1438349529,96831066,0,1500000⟩ (.smooth 4 70 155368261 96456810 373664)
                ⟨2874578000,11378708,95724520⟩ 54207990647 47578254937 tariff2))
          (.leaf ⟨3814721512,4570486424,8973,13109,68000,80000,20120315649,191199680155,
              1128035306,1286022590,37597186,414130953,1500000⟩ (.cone 11628 1290630991 9993999)
              ⟨2874578000,11378708,95724520⟩ 54207990647 47578254937 tariff2))
        (.offset 4246631006
          (.source 68000
            (.risk 240000000
              (.leaf ⟨3814721512,4246631006,11140,13982,60890,68000,19108208821,91618149983,
                  1286019433,1399951741,40033094,467802947,1500000⟩ (.cone 11628 1177888413
                      14061506)
                  ⟨2911828000,10681594,122207669⟩ 52608877755 43885458966 tariff2)
              (.distance 5140937500
                (.leaf ⟨3814721512,4246631006,11140,13545,60890,68000,19108208821,87150293108,
                    1286019433,1399951741,44670108,443131126,1500000⟩ (.cone 12131 1344505318
                        12618279)
                    ⟨2901383000,10634871,104624538⟩ 49604424257 45203094987 tariff2)
                (.leaf ⟨3814721512,4246631006,11577,13982,61327,68000,20628037909,91618149983,
                    1286019433,1392430253,44227441,440750326,1500000⟩ (.cone 12131 1344505318
                        12347762)
                    ⟨3041820000,6675254,60866353⟩ 32933044237 30229198390 tariff2)))
            (.leaf ⟨3814721512,4246631006,11140,13982,68000,80000,27387688504,216274477818,
                1128035306,1286022590,37597186,414130953,1500000⟩ (.cone 11628 1290630991 9993999)
                ⟨3033641000,6897211,62268693⟩ 35278428920 30568448484 tariff2))
          (.source 68000
            (.risk 240000000
              (.leaf ⟨4246631006,4678540500,9413,12254,59163,68000,14142799799,74984740301,
                  1286019433,1430401624,71053855,0,1500000⟩ (.smooth 2 71 153740964 92177251 359942)
                  ⟨2958641000,8877379,96633359⟩ 45328717692 38994439329 tariff30)
              (.distance 5140937500
                (.leaf ⟨4246631006,4552400504,9917,11818,59667,68000,15437652503,71207830796,
                    1286019433,1421393622,92979913,0,1500000⟩ (.smooth 4 71 151905729 90125450
                        344848)
                    ⟨2901383000,10634871,104624538⟩ 49604424257 45203094987 tariff2)
                (.leaf ⟨4246631006,4607919031,10132,12254,59882,68000,16026233397,74984740301,
                    1286019433,1417581739,92341089,0,1500000⟩ (.smooth 4 71 151132039 89264498
                        338605)
                    ⟨3041820000,6675254,60866353⟩ 32933044237 30229198390 tariff30)))
            (.leaf ⟨4246631006,4678540500,9413,12254,68000,80000,21446656016,169162486089,
                1128035306,1286022590,71816070,0,1500000⟩ (.smooth 4 71 125506739 62236312 170284)
                ⟨3033641000,6897211,62268693⟩ 35278428920 30568448484 tariff2))))
      (.distance 5031875000
        (.source 68000
          (.distance 4922812500
            (.leaf ⟨3814721512,4315802623,9991,12673,59741,68000,15637699576,78768922096,
                1286019433,1420079557,52119803,421178848,1500000⟩ (.cone 12925 1556956730 11270376)
                ⟨2792320000,13982637,109913069⟩ 61488348146 56416781875 tariff2)
            (.offset 4094408313
              (.leaf ⟨3814721512,4094408313,11313,13109,61063,68000,19695572957,82872460956,
                  1286019433,1396965430,50714307,414323471,1500000⟩ (.cone 12925 1556956730
                      10529609)
                  ⟨2871852000,11036624,89803811⟩ 50113905542 45796783721 tariff2)
              (.leaf ⟨4094408313,4374095115,10194,11990,59944,68000,16200189081,72678537138,
                  1286019433,1416485895,127530572,0,1500000⟩ (.smooth 7 67 150909939 98778810
                      336826)
                  ⟨2871852000,11036624,89803811⟩ 50113905542 45796783721 tariff2)))
          (.leaf ⟨3814721512,4374095115,9758,13109,68000,80000,22537391253,191199680155,
              1128035306,1286022590,44392755,381419133,1500000⟩ (.cone 12925 1556956730 7398612)
              ⟨2852766000,11839249,94203128⟩ 54976834504 46603236177 tariff2))
        (.source 68000
          (.offset 4152469048
            (.distance 5140937500
              (.leaf ⟨3814721512,4152469048,11517,13545,61267,68000,20412186100,87150293108,
                  1286019433,1393458653,50503790,413283402,1500000⟩ (.cone 12925 1556956730
                      10419942)
                  ⟨2951383000,8628683,72712914⟩ 40477634494 36843130475 tariff2)
              (.leaf ⟨3814721512,4152469048,11953,13982,61703,68000,22035537001,91618149983,
                  1286019433,1386016513,50059386,411076151,1500000⟩ (.cone 12925 1556956730
                      10189563)
                  ⟨3091820000,5360448,41894962⟩ 26678704951 24466063075 tariff2))
            (.distance 5140937500
              (.leaf ⟨4152469048,4432229861,10398,12194,60148,68000,16786323431,74455362233,
                  1286019433,1412890896,125824404,0,1500000⟩ (.smooth 7 68 150182335 95391889
                      331039)
                  ⟨2951383000,8628683,72712914⟩ 40477634494 36843130475 tariff2)
              (.risk 315000000
                (.leaf ⟨4152469048,4490216583,10602,12631,60352,68000,17394210643,78382636710,
                    1286019433,1409312202,98558515,0,1500000⟩ (.smooth 5 68 149459568 94543947
                        325353)
                    ⟨3030914000,6850230,60858705⟩ 33156493996 30132197088 tariff2)
                (.leaf ⟨4152469048,4431365359,10838,12631,60588,68000,18125727252,78382636710,
                    1286019433,1405192357,124346930,0,1500000⟩ (.smooth 7 68 148629410 93572656
                        318897)
                    ⟨3055914000,6162722,50791571⟩ 29939420631 27203851752 tariff2))))
          (.offset 4152469048
            (.leaf ⟨3814721512,4152469048,11517,13982,68000,80000,28853958626,216274477818,
                1128035306,1286022590,44392755,381419133,1500000⟩ (.cone 12925 1556956730 7398612)
                ⟨3011828000,7212715,61545369⟩ 35892647709 29962335877 tariff2)
            (.leaf ⟨4152469048,4490216583,10166,12631,68000,80000,23887235527,178586478715,
                1128035306,1286022590,102888883,0,1500000⟩ (.smooth 7 68 125506739 67757243 170284)
                ⟨3011828000,7212715,61545369⟩ 35892647709 29962335877 tariff2)))))

private theorem partinitialA6 : Safe roughA ⟨210000000,350000000,3814721512,5335000000,
    4813750000,5250000000,57250,80000⟩ :=
    verified cellsinitialA6 (by decide +kernel)

private def cellsinitialA7 : Cover 13760 :=
    (.risk 290000000
      (.distance 5031875000
        (.leaf ⟨3814721512,4570486424,8973,13109,80000,92000,34965560328,446262855681,
            1002531179,1128035976,29915299,363255372,1500000⟩ (.cone 11628 1290630991 5701908)
            ⟨2752766000,16546858,170220941⟩ 76689019697 64478499264 tariff2)
        (.leaf ⟨3814721512,4678540500,9413,13982,80000,92000,37691332678,516969513891,
            1002531179,1128035976,29915299,363255372,1500000⟩ (.cone 11628 1290630991 5701908)
            ⟨2936828000,9825122,105404795⟩ 48416784528 40498999106 tariff2))
      (.leaf ⟨3814721512,4490216583,9294,13982,80000,92000,36936067962,516969513891,
          1002531179,1128035976,36526897,334562167,1500000⟩ (.cone 12925 1556956730 4076220)
          ⟨3067281000,5923304,44970629⟩ 31241458749 25240697459 tariff2))

private theorem partinitialA7 : Safe roughA ⟨210000000,350000000,3814721512,5335000000,
    4813750000,5250000000,80000,92000⟩ :=
    verified cellsinitialA7 (by decide +kernel)

private def cellsinitialA8 : Cover 13760 :=
    (.distance 4813750000
      (.offset 3533495035
        (.leaf ⟨2604467458,3533495035,11376,17078,92000,118808,96914244209,7551099402914,
            799623347,1002531597,73160202,365091252,1500000⟩ (.cone 9416 2141507944 6177040)
            ⟨2575000000,27066181,233513030⟩ 117676028631 88905612135 tariff10)
        (.risk 290000000
          (.leaf ⟨3533495035,4462522612,7660,13362,92000,115092,46717576041,2471468428829,
              822929409,1002531597,31275601,339858657,1500000⟩ (.cone 10965 1416353609 3994560)
              ⟨2550000000,29338634,270434413⟩ 127509441763 96125010639 tariff10)
          (.leaf ⟨3533495035,4257341797,8480,13362,92000,115092,55076826791,2471468428829,
              822929409,1002531597,38418947,310474951,1500000⟩ (.cone 12332 1695530673 2706510)
              ⟨2625000000,22180626,163472080⟩ 97144485703 72716860871 tariff10)))
      (.offset 3814721512
        (.risk 290000000
          (.leaf ⟨3138519344,3814721512,11996,16686,92000,118416,109040037025,6701272241474,
              802022138,1002531597,43381409,362555499,1500000⟩ (.cone 10171 1626661716 4998124)
              ⟨2873656000,11827139,124830702⟩ 59263206460 41975687984 tariff10)
          (.leaf ⟨2950902525,3814721512,11996,17437,92000,119167,109040037025,8426360337849,
              797438518,1002531597,59582908,334563740,1500000⟩ (.cone 11359 2045631408 3572185)
              ⟨2948656000,8720322,73246449⟩ 44165735868 31146617654 tariff10))
        (.risk 290000000
          (.distance 5031875000
            (.leaf ⟨3814721512,4570486424,8973,13109,92000,114839,60744622055,2293275848459,
                824563417,1002531597,24829626,322839870,1500000⟩ (.cone 11628 1290630991 3309085)
                ⟨2752766000,16546858,170220941⟩ 76689019697 64478499264 tariff10)
            (.leaf ⟨3814721512,4678540500,9413,13982,92000,115712,66252511612,2970835952672,
                818951133,1002531597,24829626,322839870,1500000⟩ (.cone 11628 1290630991 3309085)
                ⟨2936828000,9825122,105404795⟩ 48416784528 40498999106 tariff10))
          (.leaf ⟨3814721512,4490216583,9294,13982,92000,115712,64719118771,2970835952672,
              818951133,1002531597,31124274,297339048,1500000⟩ (.cone 12925 1556956730 2282921)
              ⟨3067281000,5923304,44970629⟩ 31241458749 25240697459 tariff10))))

private theorem partinitialA8 : Safe roughA ⟨210000000,350000000,900000000,5335000000,
    4377500000,5250000000,92000,124000⟩ :=
    verified cellsinitialA8 (by decide +kernel)

private def cellsinitialA9 : Cover 13760 :=
    (.offset 3089897325
      (.leaf ⟨2076338465,3089897325,13150,19190,62900,92000,27217585728,1197362606360,
          1002531179,1365947524,183834773,415292370,1500000⟩ (.cone 11773 3212784148 12359158)
          ⟨2875000000,9934511,48164582⟩ 45106120835 38279196496 tariff2)
      (.risk 400000000
        (.source 80000
          (.distance 4595625000
            (.leaf ⟨3089897325,3978772371,9594,14263,59344,80000,14594580834,224938658363,
                1128035306,1427154889,94930148,437823383,1500000⟩ (.cone 12547 2169761580 12471607)
                ⟨2600000000,23209444,138227857⟩ 94123363467 82648911785 tariff2)
            (.leaf ⟨3089897325,4103456185,9968,15136,59718,80000,15575240830,253831032567,
                1128035306,1420487750,94310621,435778035,1500000⟩ (.cone 12547 2169761580 12237249)
                ⟨2831875000,11766758,71636251⟩ 53754518335 48549420161 tariff30))
          (.leaf ⟨3089897325,4103456185,9096,15136,80000,92000,35709260082,626162382876,
              1002531179,1128035976,69674930,346059514,1500000⟩ (.cone 12547 2169761580 4496866)
              ⟨2700000000,17730451,110456040⟩ 77365275039 59012603035 tariff2))
        (.source 80000
          (.distance 4595625000
            (.leaf ⟨3089897325,3844526163,10131,14263,59881,80000,16023443371,224938658363,
                1128035306,1417599426,106677153,399953028,1500000⟩ (.cone 13316 2454517462 10283977)
                ⟨2650000000,19278188,100364471⟩ 78409206020 68809249390 tariff2)
            (.leaf ⟨3089897325,3975218175,10481,15136,60231,80000,17030977259,253831032567,
                1128035306,1411432897,106071248,398213241,1500000⟩ (.cone 13316 2454517462 10097336)
                ⟨2900000000,9243212,45174842⟩ 41511237416 37069557051 tariff2))
          (.leaf ⟨3089897325,3975218175,9609,15136,80000,92000,38965347562,626162382876,
              1002531179,1128035976,80386843,318257328,1500000⟩ (.cone 13316 2454517462 3681206)
              ⟨2750000000,14657959,79730156⟩ 64238912675 48974549195 tariff2))))

private theorem partinitialA9 : Safe roughA ⟨350000000,500000000,900000000,5335000000,
    4377500000,4813750000,57250,92000⟩ :=
    verified cellsinitialA9 (by decide +kernel)

private def cellsinitialA10 : Cover 13760 :=
    (.risk 400000000
      (.leaf ⟨2794278682,3414622725,13596,18063,63346,92000,29459662784,1003780263517,
          1002531179,1358603073,107958948,428166637,1500000⟩ (.cone 12188 2378792169 11035105)
          ⟨3117281000,4926150,33011188⟩ 26090539638 21195786874 tariff2)
      (.distance 5031875000
        (.leaf ⟨2480271805,3414622725,13596,18447,63346,92000,29459662784,1066298024917,
            1002531179,1358603073,146406360,398802298,1500000⟩ (.cone 12731 2926436431 9782163)
            ⟨2952766000,7949176,47766772⟩ 37293431787 31616460042 tariff2)
        (.leaf ⟨2667730601,3414622725,14469,18570,64219,92000,34424623792,1087056085439,
            1002531179,1344431251,129143046,391033519,1500000⟩ (.cone 12865 2770417760 9082399)
            ⟨3136828000,4565311,28500805⟩ 22984409310 19432609709 tariff57)))

private theorem partinitialA10 : Safe roughA ⟨350000000,500000000,900000000,3414622725,
    4813750000,5250000000,57250,92000⟩ :=
    verified cellsinitialA10 (by decide +kernel)

private def cellsinitialA11 : Cover 13760 :=
    (.source 80000
      (.distance 5031875000
        (.source 68000
          (.offset 3820712178
            (.leaf ⟨3414622725,3820712178,11972,14710,61722,68000,22109245323,99476429561,
                1286019433,1385693823,73347520,409713010,1500000⟩ (.cone 13053 1967485708 9897557)
                ⟨2902766000,9715592,67034566⟩ 45333531433 38416557970 tariff2)
            (.leaf ⟨3820712178,4226801632,10347,13085,60097,68000,16637783476,82642093278,
                1286019433,1413788113,57619300,395901167,1500000⟩ (.cone 13831 1750351086 9091945)
                ⟨2974578000,7723551,49307390⟩ 37146313595 32622015927 tariff30))
          (.leaf ⟨3414622725,4226801632,10347,14710,68000,80000,24507512743,239349841833,
              1128035306,1286022590,66067633,380242862,1500000⟩ (.cone 13053 1967485708 7180828)
              ⟨2902766000,9715592,67034566⟩ 45333531433 38416557970 tariff2))
        (.offset 3881798185
          (.leaf ⟨3414622725,3881798185,12600,15582,62350,80000,24695044428,269808470842,
              1128035306,1375103533,72547779,406581741,1500000⟩ (.cone 13053 1967485708 9582662)
              ⟨3133641000,4607504,31463214⟩ 23910986324 20758304539 tariff2)
          (.source 68000
            (.distance 5140937500
              (.risk 375000000
                (.offset 4084911638
                  (.leaf ⟨3881798185,4084911638,11787,13277,61537,68000,21402278442,84499870866,
                      1286019433,1388841558,51924431,390720818,1500000⟩ (.cone 13960 1672764293
                          8182763)
                      ⟨3001383000,7151650,52733201⟩ 33701925296 30723073438 tariff2)
                  (.leaf ⟨4084911638,4288025090,10975,12465,60725,68000,18564813979,76871151722,
                      1286019433,1402810640,46014516,382639339,1500000⟩ (.cone 14413 1581231640
                          7736089)
                      ⟨3037289000,6347680,44957353⟩ 30559051681 28146399738 tariff2))
                (.leaf ⟨3881798185,4227939769,11215,13277,60965,68000,19360597130,84499870866,
                    1286019433,1398655693,55386333,384096595,1500000⟩ (.cone 14313 1759618354
                        7805865)
                    ⟨3062289000,5802221,38660123⟩ 27997371933 25818794826 tariff2))
              (.offset 4115385915
                (.leaf ⟨3881798185,4115385915,12102,13713,61852,68000,22620465510,88846272878,
                    1286019433,1383489558,53542008,384026226,1500000⟩ (.cone 13960 1720793161
                        8045958)
                    ⟨3105914000,5208232,38208270⟩ 25407749117 23179531113 tariff2)
                (.risk 375000000
                  (.distance 5195468750
                    (.source 64519
                      (.leaf ⟨4115385915,4318532661,11289,12561,61039,64519,19612989341,61403894425,
                          1339616825,1397379033,44813619,379355672,1500000⟩ (.cone 14483
                              1568173175 7487659)
                          ⟨3063191000,5929102,44326625⟩ 27882195861 26573084198 tariff2)
                      (.leaf ⟨4115385915,4318532661,11289,12561,64519,68000,23416627006,77742301028,
                          1286019433,1339622630,41976921,363676162,1500000⟩ (.cone 14483
                              1568173175 6193302)
                          ⟨3063191000,5929102,44326625⟩ 27882195861 26573084198 tariff2))
                    (.source 64567
                      (.offset 4232179780
                        (.leaf ⟨4115385915,4232179780,11853,12779,61603,64567,21651769853,
                            63095496893,
                            1338850377,1387717110,44328038,376732686,1500000⟩ (.cone 14483
                                1568173175 7260092)
                            ⟨3115457000,5085687,38122381⟩ 24333740107 23204649865 tariff2)
                        (.risk 362500000
                          (.distance 5222734375
                            (.leaf ⟨4232179780,4333761348,11446,12203,61196,64567,20159771745,
                                59214786007,
                                1338850377,1394677355,40504547,374021043,1500000⟩ (.cone 14760
                                    1496694255 6980859)
                                ⟨3081596000,5545677,42592703⟩ 25990868643 25345622554 tariff2)
                            (.source 62906
                              (.leaf ⟨4232179780,4348973645,11495,12312,61245,62906,20333626142,
                                  53621535345,
                                  1365840448,1393836074,40465426,373795431,1500000⟩ (.cone
                                      14760 1496694255 6961954)
                                  ⟨3120229000,5025605,38084146⟩ 23771324528 23202411992 tariff2)
                              (.leaf ⟨4232179780,4348973645,11495,12312,62906,64567,22144246848,
                                  59934048218,
                                  1338850377,1365848245,39182567,366289726,1500000⟩ (.cone
                                      14760 1496694255 6351634)
                                  ⟨3120229000,5025605,38084146⟩ 23771324528 23202411992 tariff2)))
                          (.leaf ⟨4232179780,4319548033,11503,12312,61253,64567,20362157209,
                              59934048218,
                              1338850377,1393698809,41703386,369628052,1500000⟩ (.cone 14928
                                  1538364156 6703444)
                              ⟨3115457000,4996682,37005078⟩ 23938014864 22808698735 tariff2)))
                      (.leaf ⟨4115385915,4348973645,11385,12779,64567,68000,23771416589,79750818800,
                          1286019433,1338856131,41940327,363468075,1500000⟩ (.cone 14483
                              1568173175 6177177)
                          ⟨3115457000,5085687,38122381⟩ 24333740107 23204649865 tariff2)))
                  (.distance 5195468750
                    (.leaf ⟨4115385915,4259070791,11527,12561,61277,68000,20447998732,77742301028,
                        1286019433,1393287158,47236998,369823273,1500000⟩ (.cone 14823
                            1652054538 6852885)
                        ⟨3088191000,5406687,37955164⟩ 25505931335 24324674906 tariff2)
                    (.source 64686
                      (.leaf ⟨4115385915,4290122421,11621,12779,61371,64686,20787827028,63608647826,
                          1336953633,1391676958,47154698,369395874,1500000⟩ (.cone 14823
                              1652054538 6817245)
                          ⟨3140457000,4631808,32601016⟩ 22244677548 21227138429 tariff2)
                      (.leaf ⟨4115385915,4290122421,11621,12779,64686,68000,24666976449,79750818800,
                          1286019433,1336959265,44428066,354872037,1500000⟩ (.cone 14823
                              1652054538 5676200)
                          ⟨3140457000,4631808,32601016⟩ 22244677548 21227138429 tariff2))))))
            (.distance 5140937500
              (.leaf ⟨3881798185,4288025090,10975,13277,68000,80000,26766015896,195815722991,
                  1128035306,1286022590,48096198,356971543,1500000⟩ (.cone 13960 1720793161 5804645)
                  ⟨3026383000,6757566,47904082⟩ 31823002112 29135285992 tariff2)
              (.leaf ⟨3881798185,4348973645,11167,13713,68000,80000,27490566820,208256546214,
                  1128035306,1286022590,48096198,356971543,1500000⟩ (.cone 13960 1720793161 5804645)
                  ⟨3141820000,4454041,30704900⟩ 22305276120 20505671402 tariff2)))))
      (.leaf ⟨3414622725,4348973645,9859,15582,80000,92000,40646030007,673725343346,
          1002531179,1128035976,55596446,333530400,1500000⟩ (.cone 13053 1967485708 3942598)
          ⟨3117281000,4926150,33011188⟩ 26090539638 21195786874 tariff2))

private theorem partinitialA11 : Safe roughA ⟨350000000,400000000,3414622725,5335000000,
    4813750000,5250000000,57250,92000⟩ :=
    verified cellsinitialA11 (by decide +kernel)

private def cellsinitialA12 : Cover 13760 :=
    (.source 80000
      (.distance 5031875000
        (.risk 450000000
          (.source 68000
            (.leaf ⟨3414622725,4104057064,10838,14710,60588,68000,18125727252,99476429561,
                1286019433,1405192357,81708329,394482683,1500000⟩ (.cone 13794 2147491458 8928588)
                ⟨3024578000,6506690,37049347⟩ 31356084936 27667541880 tariff2)
            (.leaf ⟨3414622725,4104057064,10838,14710,68000,80000,26258921912,239349841833,
                1128035306,1286022590,72644333,361027897,1500000⟩ (.cone 13794 2147491458 6035956)
                ⟨2952766000,8163910,49935817⟩ 38178512870 32512165496 tariff2))
          (.leaf ⟨3414622725,3981312495,11329,14710,61079,80000,19750827887,239349841833,
              1128035306,1396689816,87917741,374101539,1500000⟩ (.cone 14498 2318828420 7446502)
              ⟨3002766000,6899978,37741910⟩ 32331340137 27713408721 tariff2))
        (.risk 450000000
          (.offset 3822946961
            (.leaf ⟨3414622725,3822946961,12835,15582,62585,80000,25741714692,269808470842,
                1128035306,1371177948,79047350,384933744,1500000⟩ (.cone 13794 2147491458 8029090)
                ⟨3111828000,4899086,32030293⟩ 24666050297 20720719256 tariff118)
            (.source 68000
              (.distance 5140937500
                (.leaf ⟨3822946961,4167854448,11456,13512,61206,68000,20195127167,86820296968,
                    1286019433,1394505591,62284303,372555810,1500000⟩ (.cone 14537 1920131401
                        7331193)
                    ⟨3051383000,5892663,38069709⟩ 27932204467 25501954843 tariff2)
                (.risk 425000000
                  (.offset 4027109079
                    (.leaf ⟨3822946961,4027109079,12455,13949,62205,68000,24071378223,91274342416,
                        1286019433,1377535799,59290719,372621676,1500000⟩ (.cone 14537
                            1873928155 6940687)
                        ⟨3130914000,4593761,30981573⟩ 22555177081 20547165162 tariff2)
                    (.distance 5195468750
                      (.leaf ⟨4027109079,4199608921,11765,12914,61515,68000,21319777127,81015932369,
                          1286019433,1389216737,52597157,365419896,1500000⟩ (.cone 14962
                              1774590701 6556350)
                          ⟨3113191000,4939792,32643177⟩ 23380805560 22315993687 tariff2)
                      (.leaf ⟨4027109079,4231271197,11856,13132,61606,68000,21663181623,83093725524,
                          1286019433,1387666037,52512599,365012000,1500000⟩ (.cone 14962
                              1774590701 6523174)
                          ⟨3165457000,4226306,28000904⟩ 20377097329 19461063596 tariff2)))
                  (.leaf ⟨3822946961,4172419973,11874,13949,61624,68000,21731783086,91274342416,
                      1286019433,1387359674,62902051,366981610,1500000⟩ (.cone 14876 1957514072
                          6643145)
                      ⟨3191820000,3727275,22874941⟩ 18789691747 17331834225 tariff2)))
              (.leaf ⟨3822946961,4231271197,11202,13949,68000,80000,27624412517,215276480300,
                  1128035306,1286022590,55743927,343573516,1500000⟩ (.cone 14537 1920131401 5065016)
                  ⟨3183641000,3856247,23448546⟩ 20110488963 17555493799 tariff2)))
          (.source 68000
            (.offset 3764095737
              (.leaf ⟨3414622725,3764095737,13071,15582,62821,68000,26839359351,109603178625,
                  1286019433,1367255904,85545589,366217704,1500000⟩ (.cone 14498 2318828420 6769994)
                  ⟨3161828000,4114047,24014050⟩ 20811637557 17615125494 tariff2)
              (.leaf ⟨3764095737,4113568749,11673,14184,61423,68000,20978319159,93745847989,
                  1286019433,1390787643,70570091,358508371,1500000⟩ (.cone 15096 2115277121 6395735)
                  ⟨3161828000,4114047,24014050⟩ 20811637557 17615125494 tariff2))
            (.leaf ⟨3414622725,4113568749,11673,15582,68000,80000,29479763333,269808470842,
                1128035306,1286022590,79207878,344459467,1500000⟩ (.cone 14498 2318828420 5112014)
                ⟨3161828000,4114047,24014050⟩ 20811637557 17615125494 tariff2))))
      (.leaf ⟨3414622725,4231271197,10329,15582,80000,92000,43981721086,673725343346,
          1002531179,1128035976,65312058,308430463,1500000⟩ (.cone 13794 2242720225 3248390)
          ⟨3192281000,3634777,20020865⟩ 19512693217 15920409007 tariff2))

private theorem partinitialA12 : Safe roughA ⟨400000000,500000000,3414622725,5335000000,
    4813750000,5250000000,57250,92000⟩ :=
    verified cellsinitialA12 (by decide +kernel)

private def cellsinitialA13 : Cover 13760 :=
    (.distance 4813750000
      (.leaf ⟨2076338465,4103456185,9096,19190,92000,120920,62240154532,14460079365796,
          786932131,1002531597,129031664,304802136,1500000⟩ (.cone 11773 3212784148 3175177)
          ⟨2875000000,9934511,48164582⟩ 45106120835 38279196496 tariff10)
      (.offset 3414622725
        (.leaf ⟨2480271805,3414622725,13596,19319,92000,121049,147109942485,15050731133350,
            786169468,1002531597,100577300,301683368,1500000⟩ (.cone 11924 2842853382 3041329)
            ⟨3048656000,6180832,40803100⟩ 31385103419 22697290958 tariff10)
        (.risk 400000000
          (.leaf ⟨3414622725,4348973645,9859,15582,92000,117312,72302870828,4797244111654,
              808852456,1002531597,48108332,296422075,1500000⟩ (.cone 13053 1967485708 2200337)
              ⟨3117281000,4926150,33011188⟩ 26090539638 21195786874 tariff10)
          (.leaf ⟨3414622725,4231271197,10329,15582,92000,117312,79227952481,4797244111654,
              808852456,1002531597,56935991,274114736,1500000⟩ (.cone 13794 2242720225 1776364)
              ⟨3192281000,3634777,20020865⟩ 19512693217 15920409007 tariff10))))

private theorem partinitialA13 : Safe roughA ⟨350000000,500000000,900000000,5335000000,
    4377500000,5250000000,92000,124000⟩ :=
    verified cellsinitialA13 (by decide +kernel)

private def cellsinitialA14 : Cover 13760 :=
    (.source 92000
      (.offset 2681482693
        (.distance 4813750000
          (.leaf ⟨1367099085,2681482693,14784,22000,64534,92000,36424690798,1834844128774,
              1002531179,1339383014,291985584,338563236,1500000⟩ (.cone 14079 4588980233 6786983)
              ⟨2850000000,10293070,44246245⟩ 45256845359 34983968615 tariff2)
          (.leaf ⟨1849186589,2681482693,16529,21844,66279,92000,49947650218,1792734918533,
              1002531179,1312027020,227427186,335725426,1500000⟩ (.cone 14079 4058849322 6184097)
              ⟨3173656000,3796521,18339831⟩ 19606025648 14472371863 tariff10))
        (.distance 4813750000
          (.risk 600000000
            (.source 80000
              (.leaf ⟨2681482693,3718742156,10635,16770,60385,80000,17494647348,316728364288,
                  1128035306,1408734822,151509624,372017593,1500000⟩ (.cone 14339 3105259794
                      8010379)
                  ⟨2925000000,7947770,33416482⟩ 36466186567 30791748288 tariff2)
              (.leaf ⟨2681482693,3718742156,10635,16770,80000,92000,46282726288,816922898555,
                  1002531179,1128035976,117723014,297890860,1500000⟩ (.cone 14339 3105259794
                      2814860)
                  ⟨2825000000,11174429,50640897⟩ 49144287171 37762282046 tariff2))
            (.leaf ⟨2681482693,3462266136,11660,16770,61410,92000,20930527605,816922898555,
                1002531179,1391009876,164427805,338974218,1500000⟩ (.cone 15667 3422103380 5631549)
                ⟨2875000000,9002404,35585731⟩ 39904293384 30574283966 tariff2))
          (.risk 600000000
            (.offset 3338674497
              (.leaf ⟨2681482693,3338674497,13900,18515,63650,92000,31097699676,1077729246311,
                  1002531179,1353637648,144595850,357467574,1500000⟩ (.cone 14339 3105259794
                      6708628)
                  ⟨3148656000,4148984,21162857⟩ 21379386738 15660599907 tariff57)
              (.distance 5031875000
                (.leaf ⟨3338674497,3858567927,11820,15013,61570,92000,21526650174,613595454819,
                    1002531179,1388279129,102672674,350738297,1500000⟩ (.cone 15059 2619487881
                        6396000)
                    ⟨3027766000,5978552,29817346⟩ 28251821661 24077422769 tariff2)
                (.source 80000
                  (.risk 550000000
                    (.source 68000
                      (.leaf ⟨3338674497,3995866301,12144,15886,61894,68000,22788234330,
                          113324063187,
                          1286019433,1382778757,97887173,357275573,1500000⟩ (.cone 15059
                              2531667789 6281122)
                          ⟨3186828000,3630899,19587798⟩ 18516249643 15645528587 tariff2)
                      (.leaf ⟨3338674497,3995866301,12144,15886,68000,80000,31439126372,
                          281196433437,
                          1128035306,1286022590,89671430,332276191,1500000⟩ (.cone 15059
                              2531667789 4474563)
                          ⟨3186828000,3630899,19587798⟩ 18516249643 15645528587 tariff2))
                    (.leaf ⟨3338674497,3878163852,12614,15886,62364,80000,24756142524,281196433437,
                        1128035306,1374869102,104069921,341277865,1500000⟩ (.cone 15706
                            2689916995 5285186)
                        ⟨3211828000,3219057,16131791⟩ 16546995288 13975412730 tariff2))
                  (.leaf ⟨3338674497,3995866301,12144,15886,80000,92000,59279320095,708008211221,
                      1002531179,1128035976,80557901,284989819,1500000⟩ (.cone 15059 2619487881
                          2327124)
                      ⟨3211828000,3392495,17553324⟩ 17308428892 14729193692 tariff2))))
            (.distance 5031875000
              (.leaf ⟨2681482693,3613078789,12802,17642,62552,92000,25591994502,939070554042,
                  1002531179,1371727983,161870334,334275427,1500000⟩ (.cone 15667 3422103380
                      5275140)
                  ⟨3102766000,4573445,19338055⟩ 21764495424 18726294913 tariff2)
              (.source 80000
                (.leaf ⟨2681482693,3760461404,13085,18515,62835,80000,26905985605,398464530609,
                    1128035306,1367023874,161248701,333129086,1500000⟩ (.cone 15667 3422103380
                        5190490)
                    ⟨3261828000,2686515,12082452⟩ 13932590224 11865220842 tariff57)
                (.leaf ⟨2681482693,3760461404,13085,18515,80000,92000,68948223736,1077729246311,
                    1002531179,1128035976,130757192,274890293,1500000⟩ (.cone 15667 3422103380
                        1979875)
                    ⟨3261828000,2686515,12082452⟩ 13932590224 11865220842 tariff10))))))
      (.offset 2681482693
        (.distance 4813750000
          (.leaf ⟨1367099085,2681482693,14784,22000,92000,123730,182949682736,34905611736191,
              770633636,1002531597,215109827,253415445,1500000⟩ (.cone 14079 4588980233 1635433)
              ⟨2850000000,10293070,44246245⟩ 45256845359 34983968615 tariff10)
          (.leaf ⟨1849186589,2681482693,16529,21844,92000,123574,250379567899,33222222310370,
              771521385,1002531597,170691618,256530805,1500000⟩ (.cone 14079 4058849322 1635433)
              ⟨3173656000,3796521,18339831⟩ 19606025648 14472371863 tariff10))
        (.distance 4813750000
          (.leaf ⟨2681482693,3718742156,10635,16770,92000,118500,84060643443,6874719358963,
              801506963,1002531597,110534906,252900047,1500000⟩ (.cone 14339 3282658912 1516392)
              ⟨2850000000,10293070,44246245⟩ 45256845359 34983968615 tariff10)
          (.leaf ⟨2681482693,3995866301,11271,18515,92000,120245,94988624667,11734900598435,
              790946134,1002531597,110534906,252900047,1500000⟩ (.cone 14339 3282658912 1516392)
              ⟨3317281000,2186053,8901415⟩ 12089006711 10004781806 tariff10))))

private theorem partinitialA14 : Safe roughA ⟨500000000,700000000,900000000,5335000000,
    4377500000,5250000000,57250,124000⟩ :=
    verified cellsinitialA14 (by decide +kernel)

private def cellsinitialA15 : Cover 13760 :=
    (.risk 1000000000
      (.risk 850000000
        (.offset 2212528254
          (.distance 4813750000
            (.leaf ⟨900000000,2212528254,16659,22000,66409,123730,51146902212,34905611736191,
                770633636,1310029505,371371539,287433044,1500000⟩ (.cone 16670 5657685816 3339067)
                ⟨2950000000,6932251,23430100⟩ 30790510644 23999911984 tariff10)
            (.leaf ⟨1373145309,2212528254,18404,22000,68154,123730,70536627881,34905611736191,
                770633636,1283741226,301304286,287373529,1500000⟩ (.cone 16670 5094006670 3013162)
                ⟨3273656000,2488028,9391162⟩ 13180063013 9885621430 tariff10))
          (.distance 4813750000
            (.source 92000
              (.leaf ⟨2212528254,3205790117,12686,18645,62436,92000,25072851979,1099892200942,
                  1002531179,1373664593,224724480,310218526,1500000⟩ (.cone 16692 4215526427
                      4202924)
                  ⟨2950000000,6932251,23430100⟩ 30790510644 23999911984 tariff2)
              (.leaf ⟨2212528254,3205790117,12686,18645,92000,120375,124174991598,12215421193864,
                  790170004,1002531597,161704127,226404521,1500000⟩ (.cone 16692 4215526427 759789)
                  ⟨2950000000,6932251,23430100⟩ 30790510644 23999911984 tariff10))
            (.source 92000
              (.risk 775000000
                (.leaf ⟨2212528254,3525056508,13154,20390,62904,92000,27236883467,1439996259248,
                    1002531179,1365881337,216927084,316907109,1500000⟩ (.cone 16692 4097508667
                        4087628)
                    ⟨3248656000,2674789,10516643⟩ 14159578939 10480461513 tariff57)
                (.leaf ⟨2212528254,3348502835,13860,20390,63610,92000,30876841664,1439996259248,
                    1002531179,1354289124,225705979,299467486,1500000⟩ (.cone 17564 4309796177
                        3199506)
                    ⟨3298656000,2235347,7952581⟩ 11936839210 8998499081 tariff91))
              (.leaf ⟨2212528254,3525056508,13154,20390,92000,122120,135521310933,21017892680366,
                  779891814,1002531597,161704127,226404521,1500000⟩ (.cone 16692 4215526427 759789)
                  ⟨3273656000,2488028,9391162⟩ 13180063013 9885621430 tariff10))))
        (.distance 4813750000
          (.source 92000
            (.leaf ⟨900000000,2821076088,14225,22000,63975,92000,32954547076,1834844128774,
                1002531179,1348365288,401514150,272285925,1500000⟩ (.cone 18376 6052019790 2584102)
                ⟨3025000000,5197109,14947704⟩ 23254362255 18365969981 tariff10)
            (.leaf ⟨900000000,2821076088,14225,22000,92000,123730,165185785043,34905611736191,
                770633636,1002531597,297073278,202449029,1500000⟩ (.cone 18376 6052019790 459712)
                ⟨3025000000,5197109,14947704⟩ 23254362255 18365969981 tariff10))
          (.source 92000
            (.leaf ⟨1313750000,3171949163,14567,22000,64317,92000,35034240088,1834844128774,
                1002531179,1342857012,343404111,275354669,1500000⟩ (.cone 18376 5563076741 2529010)
                ⟨3348656000,1830322,5851521⟩ 9924418888 7592570415 tariff91)
            (.leaf ⟨1313750000,3171949163,14567,22000,92000,123730,175854284941,34905611736191,
                770633636,1002531597,254948060,205570477,1500000⟩ (.cone 18376 5563076741 459712)
                ⟨3348656000,1830322,5851521⟩ 9924418888 7592570415 tariff10))))
      (.risk 1215000000
        (.distance 4813750000
          (.leaf ⟨900000000,2436362058,15764,22000,65514,123730,43464418685,34905611736191,
              770633636,1323894215,415977741,245139326,1500000⟩ (.cone 19937 6500578673 1608512)
              ⟨3100000000,3876401,9564935⟩ 17524901732 14054176860 tariff10)
          (.leaf ⟨1313750000,2818841818,15979,22000,65729,123730,45191861027,34905611736191,
              770633636,1320539417,360388574,247676277,1500000⟩ (.cone 19937 6017965396 1585729)
              ⟨3398656000,1406507,3930510⟩ 7880798433 6056504424 tariff10))
        (.distance 4813750000
          (.leaf ⟨900000000,1884938617,17970,22000,67720,123730,65083066672,34905611736191,
              770633636,1290189443,428311177,219525240,1500000⟩ (.cone 21982 6977180446 832437)
              ⟨3175000000,2816523,5949454⟩ 12968398069 10542078208 tariff10)
          (.leaf ⟨1313750000,2312721291,18004,22000,67754,123730,65493803330,34905611736191,
              770633636,1289682161,375749306,221824893,1500000⟩ (.cone 21982 6500215004 830437)
              ⟨3473656000,1005964,2392834⟩ 5903638719 4643930996 tariff10))))

private theorem partinitialA15 : Safe roughA ⟨700000000,1430000000,900000000,5335000000,
    4377500000,5250000000,57250,124000⟩ :=
    verified cellsinitialA15 (by decide +kernel)

private theorem initialA : Safe roughA ⟨0,1430000000,900000000,5335000000,4377500000,5250000000,
    57250,124000⟩ :=
    (risk_split 700000000 (risk_split 350000000 (risk_split 210000000 (distance_split 4813750000
    partinitialA0 (source_split 92000 (risk_split 105000000 partinitialA1 partinitialA2)
    partinitialA3)) (source_split 92000 (distance_split 4813750000 partinitialA4 (offset_split
    3814721512 partinitialA5 (source_split 80000 partinitialA6 partinitialA7))) partinitialA8))
    (risk_split 500000000 (source_split 92000 (distance_split 4813750000 partinitialA9
    (offset_split 3414622725 partinitialA10 (risk_split 400000000 partinitialA11
    partinitialA12))) partinitialA13) partinitialA14)) partinitialA15)

private def cellsinitialB0 : Cover 12560 :=
    (.source 92000
      (.risk 105000000
        (.leaf ⟨3442396746,4973750000,7660,13786,57410,92000,10435580248,500257118754,
            1002531179,1462541804,60619652,779066300,1500000⟩ (.cone 5707 434904075 54715499)
            ⟨2400000000,55810618,932934751⟩ 230292332139 205777261908 tariff0)
        (.offset 3906021684
          (.leaf ⟨3073625914,3906021684,9765,15261,59515,92000,15034897165,639173882613,
              1002531179,1424099616,70482879,623226551,1500000⟩ (.cone 7711 1211417325 33888684)
              ⟨2400000000,52757342,691869607⟩ 214035542466 172022341964 tariff0)
          (.source 80000
            (.distance 4513125000
              (.leaf ⟨3906021684,4639832179,7660,11029,57410,80000,10435580248,141503032994,
                  1128035306,1462541804,39487102,527006381,1500000⟩ (.cone 9943 869166356 23552019)
                  ⟨2400000000,56064183,619340178⟩ 210900866559 196917832802 tariff0)
              (.risk 157500000
                (.leaf ⟨3906021684,4738417455,7660,11931,57410,80000,10435580248,161440782586,
                    1128035306,1462541804,35554094,553588420,1500000⟩ (.cone 9943 735908228
                        23552019)
                    ⟨2400000000,53082498,815787085⟩ 218438177067 192160747601 tariff0)
                (.leaf ⟨3906021684,4604180687,7875,11931,57625,80000,10831735921,161440782586,
                    1128035306,1458530904,38213575,506498658,1500000⟩ (.cone 10943 973612609
                        18998736)
                    ⟨2450000000,41419564,499465045⟩ 172953969928 148542114734 tariff0)))
            (.leaf ⟨3906021684,4738417455,7660,11931,80000,92000,27843443765,364871529527,
                1002531179,1128035976,21061108,406471908,1500000⟩ (.cone 9943 869166356 8768337)
                ⟨2400000000,52757342,691869607⟩ 214035542466 172022341964 tariff0))))
      (.risk 105000000
        (.leaf ⟨3442396746,4973750000,7660,13786,92000,115516,46717576041,2802651557102,
            820204804,1002531597,21204163,534028210,1500000⟩ (.cone 5707 434904075 17153885)
            ⟨2400000000,75452307,2059799349⟩ 273251299167 278139062599 tariff11)
        (.leaf ⟨3073625914,4738417455,7660,15261,92000,116991,46717576041,4355357734554,
            810859359,1002531597,35681640,438736380,1500000⟩ (.cone 7711 1211417325 9917254)
            ⟨2400000000,52757342,691869607⟩ 214035542466 172022341964 tariff11)))

private theorem partinitialB0 : Safe roughB ⟨0,210000000,900000000,5335000000,4287500000,
    4738750000,57250,124000⟩ :=
    verified cellsinitialB0 (by decide +kernel)

private def cellsinitialB1 : Cover 12560 :=
    (.offset 4445557344
      (.source 80000
        (.distance 4964375000
          (.risk 52500000
            (.leaf ⟨3869640202,4445557344,9412,12979,59162,80000,14140343677,187693848599,
                1128035306,1430419598,37439726,696529536,1500000⟩ (.cone 7416 183997908 36486479)
                ⟨2442703000,74092711,4002867321⟩ 300413105370 298439107373 tariff0)
            (.leaf ⟨3706133405,4445557344,9412,13633,59162,80000,14140343677,205923043975,
                1128035306,1430419598,38303403,643233441,1500000⟩ (.cone 8157 517662043 31398609)
                ⟨2442703000,54071171,1403299724⟩ 234698788711 206524522680 tariff0))
          (.risk 52500000
            (.leaf ⟨3989782244,4445557344,10315,13401,60065,80000,16545270113,199285508810,
                1128035306,1414351594,32716105,653706851,1500000⟩ (.cone 7896 173804680 31916216)
                ⟨2555516000,55479558,3504963083⟩ 240229303997 233153816891 tariff0)
            (.leaf ⟨3834826131,4445557344,10315,14021,60065,80000,16545270113,217459171126,
                1128035306,1414351594,33512953,608585816,1500000⟩ (.cone 8589 489170842 27677858)
                ⟨2555516000,38358022,1164114265⟩ 179492403310 151449612702 tariff0)))
        (.distance 4964375000
          (.risk 52500000
            (.leaf ⟨3869640202,4445557344,9412,12979,80000,92000,37684928992,436527138554,
                1002531179,1128035976,17273030,549286640,1500000⟩ (.cone 7416 183997908 16519180)
                ⟨2442703000,74092711,4002867321⟩ 300413105370 298439107373 tariff0)
            (.leaf ⟨3706133405,4445557344,9412,13633,80000,92000,37684928992,487556485026,
                1002531179,1128035976,19186935,507257076,1500000⟩ (.cone 8157 517662043 13739666)
                ⟨2442703000,54071171,1403299724⟩ 234698788711 206524522680 tariff0))
          (.risk 52500000
            (.leaf ⟨3989782244,4445557344,10315,13401,80000,92000,43878934184,468860369427,
                1002531179,1128035976,15302888,521373079,1500000⟩ (.cone 7896 173804680 14662901)
                ⟨2555516000,55479558,3504963083⟩ 240229303997 233153816891 tariff0)
            (.leaf ⟨3834826131,4445557344,10315,14021,80000,92000,43878934184,520355260139,
                1002531179,1128035976,16989248,485386165,1500000⟩ (.cone 8589 489170842 12333362)
                ⟨2555516000,38358022,1164114265⟩ 179492403310 151449612702 tariff0))))
      (.source 80000
        (.distance 4964375000
          (.risk 52500000
            (.leaf ⟨4445557344,5094887620,7660,10676,57410,80000,10435580248,134315456534,
                1128035306,1462541804,65051044,0,1500000⟩ (.smooth 1 78 160367748 83403744 417835)
                ⟨2442703000,74092711,4002867321⟩ 300413105370 298439107373 tariff0)
            (.leaf ⟨4445557344,4966572822,7660,10676,57410,80000,10435580248,134315456534,
                1128035306,1462541804,65051044,0,1500000⟩ (.smooth 1 78 160367748 83403744 417835)
                ⟨2442703000,54071171,1403299724⟩ 234698788711 206524522680 tariff0))
          (.risk 52500000
            (.leaf ⟨4445557344,5184981284,7660,11578,57410,80000,10435580248,153359973707,
                1128035306,1462541804,65051044,0,1500000⟩ (.smooth 1 78 160367748 83403744 417835)
                ⟨2555516000,55479558,3504963083⟩ 240229303997 233153816891 tariff0)
            (.leaf ⟨4445557344,5062088025,7849,11578,57599,80000,10783041556,153359973707,
                1128035306,1459014901,64607961,0,1500000⟩ (.smooth 1 78 159634567 82670137 411165)
                ⟨2678078000,24759119,543694809⟩ 120547094614 104190022981 tariff0)))
        (.distance 4964375000
          (.risk 52500000
            (.leaf ⟨4445557344,5094887620,7660,10676,80000,92000,27843443765,293336014373,
                1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
                ⟨2442703000,74092711,4002867321⟩ 300413105370 298439107373 tariff0)
            (.leaf ⟨4445557344,4966572822,7660,10676,80000,92000,27843443765,293336014373,
                1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
                ⟨2442703000,54071171,1403299724⟩ 234698788711 206524522680 tariff0))
          (.risk 52500000
            (.leaf ⟨4445557344,5184981284,7660,11578,80000,92000,27843443765,343281703483,
                1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
                ⟨2555516000,55479558,3504963083⟩ 240229303997 233153816891 tariff0)
            (.leaf ⟨4445557344,5062088025,7849,11578,80000,92000,28781755116,343281703483,
                1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
                ⟨2555516000,38358022,1164114265⟩ 179492403310 151449612702 tariff0)))))

private theorem partinitialB1 : Safe roughB ⟨0,105000000,900000000,5335000000,4738750000,
    5190000000,57250,92000⟩ :=
    verified cellsinitialB1 (by decide +kernel)

private def cellsinitialB2 : Cover 12560 :=
    (.offset 4158745919
      (.distance 4964375000
        (.source 80000
          (.leaf ⟨3378297071,4158745919,10560,14945,60310,80000,17267237454,247246055799,
              1128035306,1410047664,54405112,577168886,1500000⟩ (.cone 8445 1064744643 28222092)
              ⟨2690266000,20564333,233878397⟩ 95046296486 82579713712 tariff0)
          (.leaf ⟨3378297071,4158745919,10560,14945,80000,92000,45709029248,606747124788,
              1002531179,1128035976,33734336,461734227,1500000⟩ (.cone 8445 1064744643 12785960)
              ⟨2542703000,34037539,546960130⟩ 151704651873 127817262879 tariff0))
        (.source 80000
          (.risk 157500000
            (.leaf ⟨3679637038,4158745919,11462,14642,61212,80000,20216371140,237106625623,
                1128035306,1394402551,37384075,561453805,1500000⟩ (.cone 9272 803920004 22859654)
                ⟨2680516000,23950851,459679997⟩ 113594450384 94228661503 tariff0)
            (.leaf ⟨3524213910,4158745919,11462,15264,61212,80000,20216371140,258329469370,
                1128035306,1394402551,46233235,527690763,1500000⟩ (.cone 9946 1118247640 19828611)
                ⟨2780516000,16749802,235165107⟩ 79892336331 66175976926 tariff0))
          (.leaf ⟨3524213910,4158745919,11462,15264,80000,92000,53048846124,639489167770,
              1002531179,1128035976,29596536,446175084,1500000⟩ (.cone 8835 1004022243 11595673)
              ⟨2705516000,21556722,376291193⟩ 102630747791 84718512129 tariff63)))
      (.source 80000
        (.distance 4964375000
          (.risk 157500000
            (.leaf ⟨4158745919,4838258023,7841,11823,57591,80000,10768102734,158929381344,
                1128035306,1459163881,73162138,0,1500000⟩ (.smooth 1 69 159665508 104039795 411445)
                ⟨2615266000,27177765,392405340⟩ 124797075208 108896631407 tariff0)
            (.leaf ⟨4158745919,4709943224,8355,11823,58105,80000,11771333099,158929381344,
                1128035306,1449646703,71825709,0,1500000⟩ (.smooth 1 69 157694245 101703742 393834)
                ⟨2617703000,26771508,346918710⟩ 119453805512 100902386554 tariff77))
          (.risk 157500000
            (.source 68000
              (.leaf ⟨4158745919,4939194767,8340,12726,58090,68000,11740768011,79258616783,
                  1286019433,1449922873,71864299,0,1500000⟩ (.smooth 1 69 157751296 101771146
                      394337)
                  ⟨2778078000,16955372,265678798⟩ 83393644892 71572511023 tariff77)
              (.leaf ⟨4158745919,4939194767,8340,12726,68000,80000,18333543938,181033134852,
                  1128035306,1286022590,50990868,0,1500000⟩ (.smooth 1 69 125506739 65866923 170284)
                  ⟨2680516000,23950851,459679997⟩ 113594450384 94228661503 tariff0))
            (.source 68000
              (.distance 5077187500
                (.leaf ⟨4158745919,4763052719,9045,12274,58795,68000,13267558980,75161889450,
                    1286019433,1437043571,70076858,0,1500000⟩ (.smooth 1 69 155100356 98652262
                        371383)
                    ⟨2718852000,19853629,274579076⟩ 89427094213 81108490737 tariff39)
                (.risk 183750000
                  (.leaf ⟨4158745919,4816301509,9283,12726,59033,68000,13827109860,79258616783,
                      1286019433,1432741688,69485378,0,1500000⟩ (.smooth 1 69 154219300
                          97621681 363942)
                      ⟨2800258000,16015090,236119074⟩ 74241951405 67217229632 tariff0)
                  (.leaf ⟨4158745919,4754854879,9529,12726,59279,68000,14430673549,79258616783,
                      1286019433,1428319327,68880237,0,1500000⟩ (.smooth 1 69 153315869
                          96568081 356410)
                      ⟨2850258000,13543843,173911865⟩ 62882411565 57044983640 tariff39)))
              (.leaf ⟨4158745919,4816301509,8832,12726,68000,80000,19710165425,181033134852,
                  1128035306,1286022590,50990868,0,1500000⟩ (.smooth 1 69 125506739 65866923 170284)
                  ⟨2780516000,16749802,235165107⟩ 79892336331 66175976926 tariff0))))
        (.distance 4964375000
          (.leaf ⟨4158745919,4838258023,7841,11823,80000,92000,28741476654,358137287563,
              1002531179,1128035976,34751029,0,1500000⟩ (.smooth 1 69 97571678 39155922 62182)
              ⟨2542703000,34037539,546960130⟩ 151704651873 127817262879 tariff0)
          (.risk 157500000
            (.leaf ⟨4158745919,4939194767,8340,12726,80000,92000,31351922310,418135938243,
                1002531179,1128035976,34751029,0,1500000⟩ (.smooth 1 69 97571678 39155922 62182)
                ⟨2680516000,23950851,459679997⟩ 113594450384 94228661503 tariff0)
            (.leaf ⟨4158745919,4816301509,8832,12726,80000,92000,34130021569,418135938243,
                1002531179,1128035976,34751029,0,1500000⟩ (.smooth 1 69 97571678 39155922 62182)
                ⟨2780516000,16749802,235165107⟩ 79892336331 66175976926 tariff0)))))

private theorem partinitialB2 : Safe roughB ⟨105000000,210000000,900000000,5335000000,
    4738750000,5190000000,57250,92000⟩ :=
    verified cellsinitialB2 (by decide +kernel)

private def cellsinitialB3 : Cover 12560 :=
    (.risk 105000000
      (.offset 4445557344
        (.distance 4964375000
          (.source 110000
            (.risk 52500000
              (.leaf ⟨3869640202,4445557344,9412,12979,92000,110000,66239487432,1573873736433,
                  857051348,1002531597,11427631,488173448,1500000⟩ (.cone 7416 183997908 10756542)
                  ⟨2442703000,74092711,4002867321⟩ 300413105370 298439107373 tariff11)
              (.leaf ⟨3706133405,4445557344,9412,13633,92000,110000,66239487432,1807079438685,
                  857051348,1002531597,13610041,450820060,1500000⟩ (.cone 8157 517662043 8767718)
                  ⟨2442703000,54071171,1403299724⟩ 234698788711 206524522680 tariff11))
            (.leaf ⟨3706133405,4445557344,9412,13633,110000,115363,154747193616,2678181727129,
                821185987,857051790,9558562,410705840,1500000⟩ (.cone 6761 380644301 7168273)
                ⟨2442703000,66425655,2537561408⟩ 276577855018 262231616946 tariff11))
          (.source 110000
            (.risk 52500000
              (.leaf ⟨3989782244,4445557344,10315,13401,92000,110000,79013116033,1720843927671,
                  857051348,1002531597,9993602,463365528,1500000⟩ (.cone 7896 173804680 9423706)
                  ⟨2555516000,55479558,3504963083⟩ 240229303997 233153816891 tariff11)
              (.leaf ⟨3834826131,4445557344,10315,14021,92000,110000,79013116033,1960498183379,
                  857051348,1002531597,11917069,431382489,1500000⟩ (.cone 8589 489170842 7778080)
                  ⟨2555516000,38358022,1164114265⟩ 179492403310 151449612702 tariff11))
            (.risk 52500000
              (.leaf ⟨3989782244,4445557344,10315,13401,110000,115131,191660666458,2500176648181,
                  822678070,857051790,5493653,396125426,1500000⟩ (.cone 7896 173804680 5005005)
                  ⟨2555516000,55479558,3504963083⟩ 240229303997 233153816891 tariff11)
              (.leaf ⟨3834826131,4445557344,10315,14021,110000,115751,191660666458,3005519481808,
                  818702120,857051790,7553164,368783523,1500000⟩ (.cone 8589 489170842 4013343)
                  ⟨2555516000,38358022,1164114265⟩ 179492403310 151449612702 tariff11))))
        (.distance 4964375000
          (.risk 52500000
            (.leaf ⟨4445557344,5094887620,7660,10676,92000,112406,46717576041,1125429496892,
                840598883,1002531597,21980937,0,1500000⟩ (.smooth 1 78 77671225 17030282 22935)
                ⟨2442703000,74092711,4002867321⟩ 300413105370 298439107373 tariff11)
            (.leaf ⟨4445557344,4966572822,7660,10676,92000,112406,46717576041,1125429496892,
                840598883,1002531597,21980937,0,1500000⟩ (.smooth 1 78 77671225 17030282 22935)
                ⟨2442703000,54071171,1403299724⟩ 234698788711 206524522680 tariff11))
          (.risk 52500000
            (.leaf ⟨4445557344,5184981284,7660,11578,92000,113308,46717576041,1462894642715,
                834585080,1002531597,21980937,0,1500000⟩ (.smooth 1 78 77671225 17030282 22935)
                ⟨2555516000,55479558,3504963083⟩ 240229303997 233153816891 tariff11)
            (.leaf ⟨4445557344,5062088025,7849,11578,92000,113308,48533393105,1462894642715,
                834585080,1002531597,21980937,0,1500000⟩ (.smooth 1 78 77671225 17030282 22935)
                ⟨2555516000,38358022,1164114265⟩ 179492403310 151449612702 tariff11))))
      (.offset 4158745919
        (.distance 4964375000
          (.leaf ⟨3378297071,4158745919,10560,14945,92000,116675,82851596349,3961094526140,
              812844329,1002531597,26714055,410362047,1500000⟩ (.cone 8445 1064744643 8095266)
              ⟨2542703000,34037539,546960130⟩ 151704651873 127817262879 tariff11)
          (.leaf ⟨3524213910,4158745919,11462,15264,92000,116994,98518232078,4359287936240,
              810840561,1002531597,23263120,396534001,1500000⟩ (.cone 8835 1004022243 7263906)
              ⟨2705516000,21556722,376291193⟩ 102630747791 84718512129 tariff11))
        (.distance 4964375000
          (.leaf ⟨4158745919,4838258023,7841,11823,92000,113553,48455235631,1571425572888,
              832965765,1002531597,24543759,0,1500000⟩ (.smooth 1 69 77671225 23437336 22935)
              ⟨2542703000,34037539,546960130⟩ 151704651873 127817262879 tariff11)
          (.risk 157500000
            (.leaf ⟨4158745919,4939194767,8340,12726,92000,114456,53558602079,2048261417787,
                827048861,1002531597,24543759,0,1500000⟩ (.smooth 1 69 77671225 23437336 22935)
                ⟨2680516000,23950851,459679997⟩ 113594450384 94228661503 tariff11)
            (.leaf ⟨4158745919,4816301509,8832,12726,92000,114456,59071044391,2048261417787,
                827048861,1002531597,24543759,0,1500000⟩ (.smooth 1 69 77671225 23437336 22935)
                ⟨2780516000,16749802,235165107⟩ 79892336331 66175976926 tariff11)))))

private theorem partinitialB3 : Safe roughB ⟨0,210000000,900000000,5335000000,4738750000,
    5190000000,92000,124000⟩ :=
    verified cellsinitialB3 (by decide +kernel)

private def cellsinitialB4 : Cover 12560 :=
    (.source 92000
      (.offset 3524709657
        (.distance 4513125000
          (.leaf ⟨2579475396,3524709657,11291,16335,61041,92000,19619857648,761555774573,
              1002531179,1397344557,117722978,509871396,1500000⟩ (.cone 9391 2161106975 22461182)
              ⟨2400000000,42865809,348514486⟩ 167531938702 146386323243 tariff0)
          (.leaf ⟨2763515092,3524709657,12193,16501,61943,92000,22985595920,782268327822,
              1002531179,1381950318,101801632,496156625,1500000⟩ (.cone 9598 2021795536 20666904)
              ⟨2550000000,29026013,257433681⟩ 121970887069 104172309041 tariff0))
        (.source 80000
          (.distance 4513125000
            (.leaf ⟨3524709657,4358368569,7956,12554,57706,80000,10984851545,176624866437,
                1128035306,1457024898,64791246,472727780,1500000⟩ (.cone 10946 1557455092 18914051)
                ⟨2525000000,28442873,179620428⟩ 114678470008 102716243910 tariff39)
            (.risk 290000000
              (.leaf ⟨3524709657,4469943919,8412,13457,58162,80000,11888211911,200870179208,
                  1128035306,1448598111,58220939,491835297,1500000⟩ (.cone 10946 1420581422
                      18508979)
                  ⟨2650000000,21439556,172963059⟩ 94518177062 85068152872 tariff77)
              (.leaf ⟨3524709657,4265392653,9230,13457,58980,80000,13700467255,200870179208,
                  1128035306,1433697678,64760859,444576345,1500000⟩ (.cone 12314 1700153059
                      13348578)
                  ⟨2700000000,18158146,121229805⟩ 78488894992 69593170227 tariff0)))
          (.distance 4513125000
            (.leaf ⟨3524709657,4358368569,7956,12554,80000,92000,29325317820,406041556444,
                1002531179,1128035976,42312687,365988216,1500000⟩ (.cone 10946 1557455092 6792074)
                ⟨2400000000,42865809,348514486⟩ 167531938702 146386323243 tariff0)
            (.leaf ⟨3524709657,4469943919,8412,13457,80000,92000,31745470789,473312105406,
                1002531179,1128035976,42312687,365988216,1500000⟩ (.cone 10946 1557455092 6792074)
                ⟨2550000000,29026013,257433681⟩ 121970887069 104172309041 tariff0))))
      (.offset 3524709657
        (.leaf ⟨2579475396,3524709657,11291,17238,92000,118968,95352659883,7929050539423,
            798648194,1002531597,74569230,365809694,1500000⟩ (.cone 9391 2161106975 6220369)
            ⟨2500000000,33300933,285564420⟩ 140004985075 104996316375 tariff11)
        (.distance 4513125000
          (.leaf ⟨3524709657,4358368569,7956,12554,92000,114284,49589963761,1947143477494,
              828169697,1002531597,35585840,325268660,1500000⟩ (.cone 10946 1557455092 4016110)
              ⟨2400000000,42865809,348514486⟩ 167531938702 146386323243 tariff11)
          (.leaf ⟨3524709657,4469943919,8412,13457,92000,115187,54334518848,2541999116965,
              822317440,1002531597,35585840,325268660,1500000⟩ (.cone 10946 1557455092 4016110)
              ⟨2550000000,29026013,257433681⟩ 121970887069 104172309041 tariff11))))

private theorem partinitialB4 : Safe roughB ⟨210000000,350000000,900000000,5335000000,
    4287500000,4738750000,57250,124000⟩ :=
    verified cellsinitialB4 (by decide +kernel)

private def cellsinitialB5 : Cover 12560 :=
    (.distance 4964375000
      (.risk 290000000
        (.leaf ⟨3127775091,3816433720,11929,15947,61679,92000,21942795284,715075888663,
            1002531179,1386424315,72161606,502186702,1500000⟩ (.cone 10152 1632999557 18584604)
            ⟨2692703000,20045700,203698718⟩ 90066584628 75599511956 tariff0)
        (.leaf ⟨2939459191,3816433720,11929,16700,61679,92000,21942795284,807773133829,
            1002531179,1386424315,92533822,463234325,1500000⟩ (.cone 11344 2053463055 14390820)
            ⟨2792703000,14435683,113524781⟩ 64930687482 54944096899 tariff0))
      (.risk 290000000
        (.leaf ⟨3286926241,3816433720,12831,16213,62581,92000,25723518372,746652846886,
            1002531179,1371244598,62874998,484621054,1500000⟩ (.cone 10449 1542593003 16736959)
            ⟨2978078000,8373518,75089677⟩ 41542571967 35923050856 tariff0)
        (.source 80000
          (.leaf ⟨3108599965,3816433720,12831,16926,62581,80000,25723518372,323388494816,
              1128035306,1371244598,80883748,449552298,1500000⟩ (.cone 11584 1941644924 13081531)
              ⟨3028078000,6754435,51937145⟩ 33793468425 29155524923 tariff0)
          (.leaf ⟨3108599965,3816433720,12831,16926,80000,92000,66208603638,837653661383,
              1002531179,1128035976,61545174,369818168,1500000⟩ (.cone 11584 1941644924 5766816)
              ⟨2955516000,8771918,74285961⟩ 42332031355 35201909337 tariff0))))

private theorem partinitialB5 : Safe roughB ⟨210000000,350000000,900000000,3816433720,
    4738750000,5190000000,57250,92000⟩ :=
    verified cellsinitialB5 (by decide +kernel)

private def cellsinitialB6 : Cover 12560 :=
    (.risk 290000000
      (.source 68000
        (.offset 4199031072
          (.leaf ⟨3816433720,4199031072,10398,13192,60148,68000,16786323431,83673225985,
              1286019433,1412890896,44844196,454839072,1500000⟩ (.cone 11633 1289919682 14562058)
              ⟨2815266000,13854380,115281313⟩ 63934820360 56094701444 tariff0)
          (.leaf ⟨4199031072,4581628425,8868,11662,58618,68000,12866339734,69895334690,
              1286019433,1440257853,97160754,0,1500000⟩ (.smooth 4 70 155760102 96907749 377016)
              ⟨2815266000,13854380,115281313⟩ 63934820360 56094701444 tariff0))
        (.leaf ⟨3816433720,4581628425,8868,13192,68000,80000,19814210625,193468096203,
            1128035306,1286022590,37546393,413997516,1500000⟩ (.cone 11633 1289919682 9982493)
            ⟨2815266000,13854380,115281313⟩ 63934820360 56094701444 tariff0))
      (.source 68000
        (.distance 4851562500
          (.leaf ⟨3816433720,4325835931,9891,12741,59641,68000,15367987620,79397664441,
              1286019433,1421855837,52166705,421590403,1500000⟩ (.cone 12929 1556166384 11318864)
              ⟨2731039000,17051642,132297748⟩ 72628625198 66590509332 tariff0)
          (.offset 4101267416
            (.leaf ⟨3816433720,4101267416,11241,13192,60991,68000,19448891666,83673225985,
                1286019433,1398206898,50728009,414578324,1500000⟩ (.cone 12929 1556166384 10559401)
                ⟨2812445000,13450235,108240143⟩ 59191353547 54026693330 tariff0)
            (.leaf ⟨4101267416,4386101112,10101,12053,59851,68000,15939973144,73223477394,
                1286019433,1418130230,127851752,0,1500000⟩ (.smooth 7 67 151243258 99179266 339498)
                ⟨2812445000,13450235,108240143⟩ 59191353547 54026693330 tariff0)))
        (.leaf ⟨3816433720,4386101112,9650,13192,68000,80000,22191036110,193468096203,
            1128035306,1286022590,44338216,381314876,1500000⟩ (.cone 12929 1556166384 7391711)
            ⟨2792703000,14435683,113524781⟩ 64930687482 54944096899 tariff0)))

private theorem partinitialB6 : Safe roughB ⟨210000000,350000000,3816433720,5335000000,
    4738750000,4964375000,57250,80000⟩ :=
    verified cellsinitialB6 (by decide +kernel)

private def cellsinitialB7 : Cover 12560 :=
    (.risk 290000000
      (.offset 4254920985
        (.source 68000
          (.risk 240000000
            (.leaf ⟨3816433720,4254920985,11077,14095,60827,68000,18898823306,92803470305,
                1286019433,1401042087,40042531,468004871,1500000⟩ (.cone 11633 1177214800 14089435)
                ⟨2855516000,12902067,146448543⟩ 61711211107 51298845785 tariff0)
            (.distance 5077187500
              (.leaf ⟨3816433720,4254920985,11077,13644,60827,68000,18898823306,88146463536,
                  1286019433,1401042087,44678953,443338194,1500000⟩ (.cone 12135 1343776947
                      12646875)
                  ⟨2843852000,12896076,125709938⟩ 58365737177 53101156800 tariff0)
              (.leaf ⟨3816433720,4254920985,11529,14095,61279,68000,20455169042,92803470305,
                  1286019433,1393252864,44220499,440873414,1500000⟩ (.cone 12135 1343776947
                      12366450)
                  ⟨2986539000,8100551,73390076⟩ 38771301388 35526632501 tariff0)))
          (.leaf ⟨3816433720,4254920985,11077,14095,68000,80000,27148901091,219722738402,
              1128035306,1286022590,37546393,413997516,1500000⟩ (.cone 11633 1289919682 9982493)
              ⟨2978078000,8373518,75089677⟩ 41542571967 35923050856 tariff0))
        (.source 68000
          (.risk 240000000
            (.distance 5077187500
              (.leaf ⟨4254920985,4637507194,9547,11890,59297,68000,14475874811,71820447208,
                  1286019433,1427996697,69784046,0,1500000⟩ (.smooth 2 72 153250051 89282922 355865)
                  ⟨2793852000,15360973,171838183⟩ 69368122121 63026258567 tariff0)
              (.leaf ⟨4254920985,4693408250,9775,12341,59525,68000,15061061816,75757860986,
                  1286019433,1423921307,69230419,0,1500000⟩ (.smooth 2 72 152419726 88372610 349035)
                  ⟨2936539000,9975585,105634862⟩ 47449989651 43529246782 tariff0))
            (.distance 5077187500
              (.leaf ⟨4254920985,4565766894,9834,11890,59584,68000,15216381249,71820447208,
                  1286019433,1422870096,92299417,0,1500000⟩ (.smooth 4 72 152205872 88138601 347289)
                  ⟨2843852000,12896076,125709938⟩ 58365737177 53101156800 tariff0)
              (.risk 265000000
                (.leaf ⟨4254920985,4623183531,10056,12341,59806,68000,15815600484,75757860986,
                    1286019433,1418927103,77261170,0,1500000⟩ (.smooth 3 72 151404906 87263773
                        340799)
                    ⟨2925258000,10213322,105023810⟩ 47677289108 43265160930 tariff39)
                (.leaf ⟨4254920985,4564662932,10290,12341,60040,68000,16473360747,75757860986,
                    1286019433,1414792093,90960791,0,1500000⟩ (.smooth 4 72 150566932 86351296
                        334090)
                    ⟨2950258000,9200877,87442106⟩ 43075455920 39062319563 tariff39))))
          (.leaf ⟨4254920985,4693408250,9323,12341,68000,80000,21169541067,171297345995,
              1128035306,1286022590,71118942,0,1500000⟩ (.smooth 4 72 125506739 60493494 170284)
              ⟨2978078000,8373518,75089677⟩ 41542571967 35923050856 tariff0)))
      (.source 68000
        (.offset 4161288027
          (.distance 5077187500
            (.leaf ⟨3816433720,4161288027,11452,13644,61202,68000,20180977323,88146463536,
                1286019433,1394574292,50509904,413501231,1500000⟩ (.cone 12929 1556166384 10445630)
                ⟨2893852000,10502916,87715910⟩ 47771716275 43406405020 tariff0)
            (.leaf ⟨3816433720,4161288027,11903,14095,61653,68000,21842780988,92803470305,
                1286019433,1386866343,50049643,411215769,1500000⟩ (.cone 12929 1556166384 10206753)
                ⟨3061539000,6258125,47193557⟩ 30094475038 27693829672 tariff0))
          (.distance 5077187500
            (.leaf ⟨4161288027,4446199727,10312,12264,60062,68000,16536624043,75073271691,
                1286019433,1414404441,125132165,0,1500000⟩ (.smooth 7 69 150488478 93291676 333467)
                ⟨2893852000,10502916,87715910⟩ 47771716275 43406405020 tariff39)
            (.risk 315000000
              (.leaf ⟨4161288027,4506142333,10524,12715,60274,68000,17159160401,79156776155,
                  1286019433,1410678608,97819718,0,1500000⟩ (.smooth 5 69 149735351 92424385 327515)
                  ⟨2975258000,8319920,73412033⟩ 39056489483 35414495450 tariff0)
              (.distance 5133593750
                (.leaf ⟨4161288027,4417044557,10880,12490,60630,68000,18259190601,77097233630,
                    1286019433,1404461425,123241506,0,1500000⟩ (.smooth 7 69 148482338 90986583
                        317762)
                    ⟨2981926000,8057750,64541160⟩ 36567180220 34819352742 tariff0)
                (.leaf ⟨4161288027,4447621733,10983,12715,60733,68000,18590789800,79156776155,
                    1286019433,1402671785,122903146,0,1500000⟩ (.smooth 7 69 148122513 90574892
                        314995)
                    ⟨3035129000,6913098,55583113⟩ 31894059701 30382661227 tariff0)))))
        (.offset 4161288027
          (.leaf ⟨3816433720,4161288027,11452,14095,68000,80000,28596534189,219722738402,
              1128035306,1286022590,44338216,381314876,1500000⟩ (.cone 12929 1556166384 7391711)
              ⟨2955516000,8771918,74285961⟩ 42332031355 35201909337 tariff0)
          (.leaf ⟨4161288027,4506142333,10072,12715,68000,80000,23570357323,180748331538,
              1128035306,1286022590,102132755,0,1500000⟩ (.smooth 7 69 125506739 65866923 170284)
              ⟨2955516000,8771918,74285961⟩ 42332031355 35201909337 tariff0))))

private theorem partinitialB7 : Safe roughB ⟨210000000,350000000,3816433720,5335000000,
    4964375000,5190000000,57250,80000⟩ :=
    verified cellsinitialB7 (by decide +kernel)

private def cellsinitialB8 : Cover 12560 :=
    (.distance 4964375000
      (.leaf ⟨3816433720,4581628425,8868,13192,80000,92000,34341642618,452582396670,
          1002531179,1128035976,33816311,348544089,1500000⟩ (.cone 11633 1419988913 5694577)
          ⟨2865266000,11279413,80618016⟩ 52383164682 45830138050 tariff0)
      (.leaf ⟨3816433720,4693408250,9323,14095,80000,92000,37118870038,526835312565,
          1002531179,1128035976,33816311,348544089,1500000⟩ (.cone 11633 1419988913 5694577)
          ⟨3028078000,6754435,51937145⟩ 33793468425 29155524923 tariff0))

private theorem partinitialB8 : Safe roughB ⟨210000000,350000000,3816433720,5335000000,
    4738750000,5190000000,80000,92000⟩ :=
    verified cellsinitialB8 (by decide +kernel)

private def cellsinitialB9 : Cover 12560 :=
    (.offset 3816433720
      (.distance 4964375000
        (.leaf ⟨2939459191,3816433720,11929,16700,92000,118430,107665155727,6729865183396,
            801936233,1002531597,56443068,353179641,1500000⟩ (.cone 9843 1899129115 5480669)
            ⟨2717703000,18435328,175141090⟩ 82873117864 69656942744 tariff11)
        (.leaf ⟨3108599965,3816433720,12831,16926,92000,118656,127592835487,7209161121887,
            800551865,1002531597,49422013,345824061,1500000⟩ (.cone 10119 1790364313 5071774)
            ⟨2905516000,10882016,108236927⟩ 52120867171 43514981348 tariff11))
      (.distance 4964375000
        (.leaf ⟨3816433720,4581628425,8868,13192,92000,114922,59494249334,2350231252027,
            824026676,1002531597,28298423,309765353,1500000⟩ (.cone 11633 1419988913 3304378)
            ⟨2717703000,18435328,175141090⟩ 82873117864 69656942744 tariff11)
        (.leaf ⟨3816433720,4693408250,9323,14095,92000,115825,65089753960,3072477129911,
            818230016,1002531597,28298423,309765353,1500000⟩ (.cone 11633 1419988913 3304378)
            ⟨3028078000,6754435,51937145⟩ 33793468425 29155524923 tariff11)))

private theorem partinitialB9 : Safe roughB ⟨210000000,350000000,900000000,5335000000,
    4738750000,5190000000,92000,124000⟩ :=
    verified cellsinitialB9 (by decide +kernel)

private def cellsinitialB10 : Cover 12560 :=
    (.offset 3079421006
      (.leaf ⟨2046862808,3079421006,13072,19368,62822,92000,26844112667,1230847753819,
          1002531179,1367239328,187182730,415754906,1500000⟩ (.cone 11771 3241707721 12411503)
          ⟨2800000000,12492532,60424966⟩ 54759432087 46357034818 tariff0)
      (.risk 400000000
        (.source 80000
          (.distance 4513125000
            (.leaf ⟨3079421006,3983083754,9457,14335,59207,80000,14251299543,227207136738,
                1128035306,1429611149,95821193,439046703,1500000⟩ (.cone 12532 2176750013 12598836)
                ⟨2525000000,28696210,169076718⟩ 112364991279 98542238778 tariff0)
            (.leaf ⟨3079421006,4111979204,9844,15238,59594,80000,15242868056,257410119221,
                1128035306,1422692062,95173631,436921788,1500000⟩ (.cone 12532 2176750013 12354008)
                ⟨2750000000,15360173,90798122⟩ 66437750829 59061723439 tariff39))
          (.leaf ⟨3079421006,4111979204,8942,15238,80000,92000,34780314314,636761403819,
              1002531179,1128035976,70183182,346430200,1500000⟩ (.cone 12532 2176750013 4514396)
              ⟨2625000000,22034912,136490603⟩ 92908304881 70350651327 tariff0))
        (.source 80000
          (.distance 4513125000
            (.leaf ⟨3079421006,3849053463,9993,14335,59743,80000,15643142848,227207136738,
                1128035306,1420044072,107607729,401005624,1500000⟩ (.cone 13303 2461786374 10387675)
                ⟨2575000000,23934994,123309790⟩ 93962800413 82345308458 tariff0)
            (.leaf ⟨3079421006,3984134663,10355,15238,60105,80000,16660994503,257410119221,
                1128035306,1413647306,106974948,399199244,1500000⟩ (.cone 13303 2461786374 10192789)
                ⟨2825000000,11636240,56803683⟩ 50556237348 45002161056 tariff39))
          (.leaf ⟨3079421006,3984134663,9453,15238,80000,92000,37948276925,636761403819,
              1002531179,1128035976,80924171,318545585,1500000⟩ (.cone 13303 2461786374 3693724)
              ⟨2675000000,18289696,98932871⟩ 77422509391 58582829629 tariff0))))

private theorem partinitialB10 : Safe roughB ⟨350000000,500000000,900000000,5335000000,
    4287500000,4738750000,57250,92000⟩ :=
    verified cellsinitialB10 (by decide +kernel)

private def cellsinitialB11 : Cover 12560 :=
    (.risk 400000000
      (.leaf ⟨2782249674,3416377886,13529,18232,63279,92000,29110917030,1030873573999,
          1002531179,1359701843,108934050,428917045,1500000⟩ (.cone 12176 2387831485 11101124)
          ⟨3061156000,6025853,40098172⟩ 30821387205 25002877858 tariff0)
      (.distance 4964375000
        (.leaf ⟨2467062877,3416377886,13529,18590,63279,92000,29110917030,1090465729577,
            1002531179,1359701843,147706555,399340173,1500000⟩ (.cone 12723 2937808300 9832864)
            ⟨2892703000,9765790,58031776⟩ 44315359342 37489095784 tariff0)
        (.leaf ⟨2661420883,3416377886,14431,18715,64181,92000,34191239168,1111996119353,
            1002531179,1345042567,129709915,391350174,1500000⟩ (.cone 12860 2775507627 9110171)
            ⟨3080516000,5595083,34681591⟩ 27242409059 22938665592 tariff63)))

private theorem partinitialB11 : Safe roughB ⟨350000000,500000000,900000000,3416377886,
    4738750000,5190000000,57250,92000⟩ :=
    verified cellsinitialB11 (by decide +kernel)

private def cellsinitialB12 : Cover 12560 :=
    (.offset 3827916756
      (.leaf ⟨3416377886,3827916756,11883,14792,61633,80000,21766168094,242079630362,
          1128035306,1387206537,73376079,410071223,1500000⟩ (.cone 13056 1966465048 9936511)
          ⟨2842703000,11891093,81111936⟩ 53710208010 45426670286 tariff0)
      (.source 68000
        (.distance 4851562500
          (.leaf ⟨3827916756,4175882791,10491,12695,60241,68000,17060699385,78971887811,
              1286019433,1411257417,57188717,394785822,1500000⟩ (.cone 13846 1746825146 8992768)
              ⟨2781039000,14082734,94803296⟩ 60182141611 55162171851 tariff0)
          (.leaf ⟨3827916756,4239455627,10688,13146,60438,68000,17657202591,83228646098,
              1286019433,1407808399,56976756,393820992,1500000⟩ (.cone 13846 1746825146 8898571)
              ⟨2887445000,10630643,72083704⟩ 46857072578 43004689834 tariff0))
        (.leaf ⟨3827916756,4239455627,10237,13146,68000,80000,24128952480,192207989122,
            1128035306,1286022590,49882495,359752572,1500000⟩ (.cone 13846 1746825146 5962562)
            ⟨2842703000,11891093,81111936⟩ 53710208010 45426670286 tariff0)))

private theorem partinitialB12 : Safe roughB ⟨350000000,400000000,3416377886,5335000000,
    4738750000,4964375000,57250,80000⟩ :=
    verified cellsinitialB12 (by decide +kernel)

private def cellsinitialB13 : Cover 12560 :=
    (.source 68000
      (.leaf ⟨3416377886,3891035390,12533,15695,62283,68000,24404807730,110974537384,
          1286019433,1376226447,72546886,406825406,1500000⟩ (.cone 13056 1966465048 9609379)
          ⟨3078078000,5631108,38206857⟩ 28281233755 24492406935 tariff0)
      (.leaf ⟨3416377886,3891035390,12533,15695,68000,80000,33139117078,273993535504,
          1128035306,1286022590,65988763,380160302,1500000⟩ (.cone 13056 1966465048 7175798)
          ⟨3005516000,7164366,52534258⟩ 34784781363 28932235985 tariff0))

private theorem partinitialB13 : Safe roughB ⟨350000000,400000000,3416377886,3891035390,
    4964375000,5190000000,57250,80000⟩ :=
    verified cellsinitialB13 (by decide +kernel)

private def cellsinitialB14 : Cover 12560 :=
    (.risk 375000000
      (.offset 4096877259
        (.leaf ⟨3891035390,4096877259,11709,13345,61459,68000,21111254664,85166010011,
            1286019433,1390172561,51677637,390557009,1500000⟩ (.cone 13980 1668425924 8180753)
            ⟨2943852000,8733972,63838385⟩ 39872958900 36282766491 tariff0)
        (.distance 5020781250
          (.leaf ⟨4096877259,4271124779,11013,12296,60763,68000,18688532768,75357152847,
              1286019433,1402151300,45615454,381749551,1500000⟩ (.cone 14440 1576083977 7674197)
              ⟨2925520000,9365259,67015991⟩ 41246478197 39349942540 tariff0)
          (.leaf ⟨4096877259,4302719127,11112,12522,60862,68000,19014855133,77387419150,
              1286019433,1400436151,45527615,381282585,1500000⟩ (.cone 14440 1576083977 7632756)
              ⟨2978723000,8070449,57964219⟩ 36124588521 34477179356 tariff39)))
      (.offset 4066985467
        (.leaf ⟨3891035390,4066985467,11829,13345,61579,68000,21560699346,85166010011,
            1286019433,1388125811,54439807,380704929,1500000⟩ (.cone 14332 1755163294 7517850)
            ⟨2968852000,7988344,54841243⟩ 36534994215 33285154970 tariff0)
        (.leaf ⟨4066985467,4242935543,11125,12641,60875,68000,19058139345,78474467386,
            1286019433,1400211209,49123586,374340137,1500000⟩ (.cone 14714 1673492968 7178825)
            ⟨3005133000,7102778,46940335⟩ 33175849430 30550947329 tariff0)))

private theorem partinitialB14 : Safe roughB ⟨350000000,400000000,3891035390,5335000000,
    4964375000,5077187500,57250,68000⟩ :=
    verified cellsinitialB14 (by decide +kernel)

private def cellsinitialB15 : Cover 12560 :=
    (.leaf ⟨3891035390,4128364142,12035,13796,61785,68000,22355478879,89694101885,
        1286019433,1384624815,53279101,383826367,1500000⟩ (.cone 13980 1716389571 8039107)
        ⟨3086539000,5441034,37279966⟩ 26368964321 24194156635 tariff0)

private theorem partinitialB15 : Safe roughB ⟨350000000,400000000,3891035390,4128364142,
    5077187500,5190000000,57250,68000⟩ :=
    verified cellsinitialB15 (by decide +kernel)

private def cellsinitialB16 : Cover 12560 :=
    (.source 64481
      (.risk 362500000
        (.offset 4231302604
          (.leaf ⟨4128364142,4231302604,11623,12621,61373,64481,20795120489,61651132140,
              1340224159,1391642735,43273884,379435021,1500000⟩ (.cone 14514 1539306634 7301565)
              ⟨3006926000,7288828,54379678⟩ 33174342442 31591928006 tariff0)
          (.leaf ⟨4231302604,4334241067,11211,12210,60961,64481,19347050076,58920941833,
              1340224159,1398724761,40716913,375159289,1500000⟩ (.cone 14758 1497046402 7075414)
              ⟨3012566000,7002180,51948714⟩ 32286939428 30789835929 tariff0))
        (.leaf ⟨4128364142,4304668392,11330,12621,61080,64481,19754286625,61651132140,
            1340224159,1396672594,44826235,376458759,1500000⟩ (.cone 14684 1581664014 7145346)
            ⟨3037566000,6554434,46436597⟩ 30245110755 28893026501 tariff0))
      (.leaf ⟨4128364142,4334241067,11211,12621,64481,68000,23133284159,78290894697,
          1286019433,1340230003,41639078,363104856,1500000⟩ (.cone 14514 1562663347 6162205)
          ⟨3006926000,7233743,53684909⟩ 32939033150 31356160704 tariff0))

private theorem partinitialB16 : Safe roughB ⟨350000000,375000000,4128364142,5335000000,
    5077187500,5133593750,57250,68000⟩ :=
    verified cellsinitialB16 (by decide +kernel)

private def cellsinitialB17 : Cover 12560 :=
    (.source 64530
      (.offset 4247028518
        (.leaf ⟨4128364142,4247028518,11786,12847,61536,64530,21398521227,63406570810,
            1339441111,1388858607,44000411,376279671,1500000⟩ (.cone 14514 1562663347 7236666)
            ⟨3060129000,6200560,46190001⟩ 28717551134 27350111351 tariff0)
        (.risk 362500000
          (.distance 5161796875
            (.source 62827
              (.risk 356250000
                (.leaf ⟨4247028518,4349975605,11374,12260,61124,62827,19907091380,53042619068,
                    1367148542,1395915176,39751439,374614790,1500000⟩ (.cone 14796 1479239677
                        6952904)
                    ⟨3025963000,6785203,51904765⟩ 30777433809 29996350496 tariff0)
                (.leaf ⟨4247028518,4335267776,11433,12260,61183,62827,20113905200,53042619068,
                    1367148542,1394900705,40321340,372253898,1500000⟩ (.cone 14880 1500147040
                        6801920)
                    ⟨3050963000,6422707,47293781⟩ 29164592880 28459681037 tariff0))
              (.leaf ⟨4247028518,4349975605,11374,12260,62827,64530,21717453485,59442551535,
                  1339441111,1367156454,38852090,365766800,1500000⟩ (.cone 14796 1490753199 6327687)
                  ⟨3025963000,6758672,51564610⟩ 30662947266 29881880344 tariff0))
            (.source 62852
              (.offset 4306360706
                (.leaf ⟨4247028518,4306360706,11661,12372,61411,62852,20934199880,53772266261,
                    1366734344,1390992779,39934483,372143931,1500000⟩ (.cone 14796 1490753199
                        6843193)
                    ⟨3065064000,6124981,46134391⟩ 28034760496 27345355994 tariff0)
                (.risk 356250000
                  (.distance 5175898438
                    (.leaf ⟨4306360706,4357836389,11455,12079,61205,62852,20191588746,52108190892,
                        1366734344,1394522766,38141662,370652585,1500000⟩ (.cone 14941
                            1455983936 6701965)
                        ⟨3060481000,6261209,47032536⟩ 28357872005 28007816134 tariff0)
                    (.source 62041
                      (.offset 4336026800
                        (.leaf ⟨4306360706,4336026800,11599,12135,61349,62041,20707773211,
                            49670407010,
                            1380286951,1392053514,38032435,369996278,1500000⟩ (.cone 14941
                                1455983936 6648390)
                            ⟨3067532000,6087565,46108023⟩ 27684822998 27338596437 tariff0)
                        (.leaf ⟨4336026800,4365692894,11480,12016,61230,62041,20280241606,
                            49047888171,
                            1380286951,1394093512,37374861,368748988,1500000⟩ (.cone 15014
                                1444576156 6584641)
                            ⟨3068942000,6000273,45241879⟩ 27387803414 27046267980 tariff0))
                      (.leaf ⟨4306360706,4365692894,11480,12135,62041,62852,21142232040,52423046362,
                          1366734344,1380296112,37516138,366871259,1500000⟩ (.cone 14941
                              1455983936 6397080)
                          ⟨3067532000,6087565,46108023⟩ 27684822998 27338596437 tariff0)))
                  (.distance 5175898438
                    (.leaf ⟨4306360706,4343167503,11514,12079,61264,62852,20401454947,52108190892,
                        1366734344,1393510108,38697263,368355993,1500000⟩ (.cone 15024
                            1476691925 6557499)
                        ⟨3060481000,6184164,46046648⟩ 28024148536 27673871960 tariff0)
                    (.source 62070
                      (.leaf ⟨4306360706,4351062745,11539,12135,61289,62070,20491059570,49766239676,
                          1379798173,1393081414,38678218,368242674,1500000⟩ (.cone 15024
                              1476691925 6548338)
                          ⟨3067532000,6011720,45134487⟩ 27355230263 27008864143 tariff0)
                      (.leaf ⟨4306360706,4351062745,11539,12135,62070,62852,21331135913,52423046362,
                          1366734344,1379807285,38092578,364733833,1500000⟩ (.cone 15024
                              1476691925 6268756)
                          ⟨3067532000,6011720,45134487⟩ 27355230263 27008864143 tariff0)))))
              (.leaf ⟨4247028518,4365692894,11424,12372,62852,64530,21884253429,60183106679,
                  1339441111,1366742220,38833509,365655976,1500000⟩ (.cone 14796 1490753199 6318958)
                  ⟨3065064000,6124981,46134391⟩ 28034760496 27345355994 tariff0)))
          (.distance 5161796875
            (.leaf ⟨4247028518,4320559947,11492,12260,61242,64530,20322937638,59442551535,
                1339441111,1393887555,41304978,368816411,1500000⟩ (.cone 14963 1532324887 6655452)
                ⟨3050963000,6321425,46028774⟩ 28727930016 28022471297 tariff0)
            (.source 62910
              (.risk 368750000
                (.offset 4291730556
                  (.leaf ⟨4247028518,4291730556,11720,12372,61470,62910,21152047337,53981756425,
                      1365774275,1389984717,40715275,368895150,1500000⟩ (.cone 14963 1520938395
                          6571353)
                      ⟨3065064000,5996066,44500041⟩ 27475279685 26785515863 tariff0)
                  (.distance 5175898438
                    (.leaf ⟨4291730556,4328498616,11573,12137,61323,62910,20613574697,52637118849,
                        1365774275,1392498770,39638231,366949703,1500000⟩ (.cone 15071
                            1503064095 6467695)
                        ⟨3060481000,6107787,45086235⟩ 27693252336 27342868521 tariff0)
                    (.leaf ⟨4291730556,4336432595,11597,12194,61347,62910,20700511406,52960802309,
                        1365774275,1392087755,39619754,366841393,1500000⟩ (.cone 15071
                            1503064095 6459006)
                        ⟨3067532000,5936534,44186107⟩ 27028429388 26682035815 tariff0)))
                (.distance 5175898438
                  (.leaf ⟨4247028518,4313829729,11631,12316,61381,62910,20824320788,53658893535,
                      1365774275,1391505857,41407927,367283333,1500000⟩ (.cone 15046 1541615654
                          6482815)
                      ⟨3060481000,6032063,44150220⟩ 27365111693 27014730920 tariff0)
                  (.leaf ⟨4247028518,4321802445,11656,12372,61406,62910,20915845165,53981756425,
                      1365774275,1391078268,41388136,367170472,1500000⟩ (.cone 15046 1541615654
                          6473753)
                      ⟨3067532000,5861990,43261820⟩ 26704349539 26358037788 tariff0)))
              (.leaf ⟨4247028518,4336432595,11541,12372,62910,64530,22278799977,60183106679,
                  1339441111,1365782067,40016201,361379824,1500000⟩ (.cone 14963 1532324887 6065125)
                  ⟨3065064000,5973513,44219033⟩ 27377356468 26687595301 tariff0)))))
      (.leaf ⟨4128364142,4365692894,11311,12847,64530,68000,23497480965,80386010495,
          1286019433,1339446904,41601955,362892693,1500000⟩ (.cone 14514 1562663347 6145805)
          ⟨3060129000,6200560,46190001⟩ 28717551134 27350111351 tariff0))

private theorem partinitialB17 : Safe roughB ⟨350000000,375000000,4128364142,5335000000,
    5133593750,5190000000,57250,68000⟩ :=
    verified cellsinitialB17 (by decide +kernel)

private def cellsinitialB18 : Cover 12560 :=
    (.distance 5133593750
      (.source 64599
        (.leaf ⟨4128364142,4275095717,11448,12621,61198,64599,20166837714,62145825125,
            1338339851,1394642999,46905750,369467018,1500000⟩ (.cone 14853 1646378753 6837204)
            ⟨3031926000,6606597,46043524⟩ 30160762702 28730230066 tariff0)
        (.leaf ⟨4128364142,4275095717,11448,12621,64599,68000,24007662838,78290894697,
            1286019433,1338345572,44115745,354552776,1500000⟩ (.cone 14853 1646378753 5664239)
            ⟨3031926000,6606597,46043524⟩ 30160762702 28730230066 tariff0))
      (.source 64647
        (.risk 387500000
          (.offset 4217768218
            (.leaf ⟨4128364142,4217768218,11903,12847,61653,64647,21842780988,63914579579,
                1337574720,1386866343,45650209,369643013,1500000⟩ (.cone 14853 1623543229 6666637)
                ⟨3085129000,5695669,40039024⟩ 26446798749 25212967547 tariff0)
            (.distance 5161796875
              (.leaf ⟨4217768218,4291144289,11609,12377,61359,64647,20744121743,60691832310,
                  1337574720,1391882329,43282234,365963469,1500000⟩ (.cone 15060 1585568589 6470541)
                  ⟨3050963000,6167775,44162683⟩ 28065034706 27359460021 tariff0)
              (.source 63028
                (.risk 381250000
                  (.leaf ⟨4217768218,4307172295,11658,12489,61408,63028,20923185054,55097017055,
                      1363824773,1391044072,42827487,366834357,1500000⟩ (.cone 15060 1574254114
                          6452815)
                      ⟨3090064000,5603823,39717720⟩ 25728973796 25106870510 tariff0)
                  (.leaf ⟨4217768218,4292542145,11717,12489,61467,63028,21140913986,55097017055,
                      1363824773,1390035943,43416758,364592981,1500000⟩ (.cone 15142 1594800912
                          6314673)
                      ⟨3090064000,5538091,38930356⟩ 25443736331 24821392562 tariff0))
                (.leaf ⟨4217768218,4307172295,11658,12489,63028,64647,22750598048,61447693912,
                    1337574720,1363832396,41964372,358588384,1500000⟩ (.cone 15060 1585568589
                        5894326)
                    ⟨3090064000,5584047,39479466⟩ 25643168149 25020973577 tariff0))))
          (.distance 5161796875
            (.leaf ⟨4128364142,4261728631,11727,12734,61477,64647,21178048740,63127502374,
                1337574720,1389865203,47124644,366397679,1500000⟩ (.cone 15019 1664960115 6487118)
                ⟨3075963000,5772498,39505277⟩ 26315434178 25678694692 tariff0)
            (.offset 4203138069
              (.leaf ⟨4128364142,4203138069,12074,12847,61824,64647,22509331180,63914579579,
                  1337574720,1383963790,46827604,364841943,1500000⟩ (.cone 15019 1664960115 6362584)
                  ⟨3090064000,5453435,37935126⟩ 25076214726 24453825096 tariff0)
              (.leaf ⟨4203138069,4277911996,11775,12548,61525,64647,21357236867,61848900311,
                  1337574720,1389046178,44847232,362128936,1500000⟩ (.cone 15190 1632639864 6226857)
                  ⟨3090064000,5453435,37935126⟩ 25076214726 24453825096 tariff0))))
        (.leaf ⟨4128364142,4307172295,11545,12847,64647,68000,24374239173,80386010495,
            1286019433,1337580392,44078799,354350066,1500000⟩ (.cone 14853 1646378753 5649271)
            ⟨3085129000,5655818,39563509⟩ 26274479799 25040225522 tariff0)))

private theorem partinitialB18 : Safe roughB ⟨375000000,400000000,4128364142,5335000000,
    5077187500,5190000000,57250,68000⟩ :=
    verified cellsinitialB18 (by decide +kernel)

private def cellsinitialB19 : Cover 12560 :=
    (.distance 5077187500
      (.leaf ⟨3891035390,4302719127,10886,13345,68000,80000,26435659693,197711859357,
          1128035306,1286022590,47796424,356493234,1500000⟩ (.cone 13980 1716389571 5777358)
          ⟨2968852000,8260584,58053787⟩ 37672998887 34431328681 tariff0)
      (.source 74000
        (.leaf ⟨3891035390,4365692894,11085,13796,68000,74000,27179125626,137235602435,
            1202286749,1286022590,47796424,356493234,1500000⟩ (.cone 13980 1716389571 5777358)
            ⟨3086539000,5441034,37279966⟩ 26368964321 24194156635 tariff0)
        (.leaf ⟨3891035390,4365692894,11085,13796,74000,80000,36806183157,210702115023,
            1128035306,1202288018,43502561,333281505,1500000⟩ (.cone 13980 1716389571 4218759)
            ⟨3050258000,6354734,46312391⟩ 30018412242 27322524275 tariff0)))

private theorem partinitialB19 : Safe roughB ⟨350000000,400000000,3891035390,5335000000,
    4964375000,5190000000,68000,80000⟩ :=
    verified cellsinitialB19 (by decide +kernel)

private def cellsinitialB20 : Cover 12560 :=
    (.leaf ⟨3416377886,4365692894,9732,15695,80000,92000,39784333198,686287889502,
        1002531179,1128035976,55528596,333457982,1500000⟩ (.cone 13056 1966465048 3939518)
        ⟨3061156000,6025853,40098172⟩ 30821387205 25002877858 tariff0)

private theorem partinitialB20 : Safe roughB ⟨350000000,400000000,3416377886,5335000000,
    4738750000,5190000000,80000,92000⟩ :=
    verified cellsinitialB20 (by decide +kernel)

private def cellsinitialB21 : Cover 12560 :=
    (.source 80000
      (.risk 450000000
        (.source 68000
          (.offset 3766814472
            (.leaf ⟨3416377886,3766814472,12127,14792,61877,68000,22720173083,100394985615,
                1286019433,1383066383,79880449,388195209,1500000⟩ (.cone 13797 2146433689 8331078)
                ⟨2892703000,10023826,60632042⟩ 45344476498 38537064890 tariff0)
            (.leaf ⟨3766814472,4117251057,10725,13391,60475,68000,17771603355,85619075753,
                1286019433,1407162298,65381548,378670069,1500000⟩ (.cone 14426 1949249760 7820140)
                ⟨2940266000,8339710,48313377⟩ 39058947152 34141169238 tariff0))
          (.leaf ⟨3416377886,4117251057,10725,14792,68000,80000,25846781292,242079630362,
              1128035306,1286022590,72561460,360957229,1500000⟩ (.cone 13797 2146433689 6031698)
              ⟨2892703000,10023826,60632042⟩ 45344476498 38537064890 tariff0))
        (.source 68000
          (.leaf ⟨3416377886,3995046486,11214,14792,60964,68000,19357209450,100394985615,
              1286019433,1398672959,87984025,374565964,1500000⟩ (.cone 14501 2317738652 7488602)
              ⟨2917703000,8850843,49206052⟩ 40259910146 34078270581 tariff0)
          (.leaf ⟨3416377886,3995046486,11214,14792,68000,80000,27670428801,242079630362,
              1128035306,1286022590,79121439,344398087,1500000⟩ (.cone 14501 2317738652 5108384)
              ⟨2917703000,8850843,49206052⟩ 40259910146 34078270581 tariff0)))
      (.leaf ⟨3416377886,4117251057,10725,14792,80000,92000,46979644631,591592802549,
          1002531179,1128035976,65238467,308373192,1500000⟩ (.cone 13797 2241644300 3245835)
          ⟨2892703000,9765790,58031776⟩ 44315359342 37489095784 tariff0))

private theorem partinitialB21 : Safe roughB ⟨400000000,500000000,3416377886,5335000000,
    4738750000,4964375000,57250,92000⟩ :=
    verified cellsinitialB21 (by decide +kernel)

private def cellsinitialB22 : Cover 12560 :=
    (.source 80000
      (.risk 450000000
        (.offset 3832514791
          (.leaf ⟨3416377886,3832514791,12767,15695,62517,80000,25434189642,273993535504,
              1128035306,1372311787,79045801,385176639,1500000⟩ (.cone 13797 2146433689 8052714)
              ⟨3128078000,4726606,28561276⟩ 23821213439 20741887487 tariff0)
          (.source 68000
            (.distance 5077187500
              (.leaf ⟨3832514791,4183151960,11364,13579,61114,68000,19872256274,87491365186,
                  1286019433,1396087252,62004265,372513702,1500000⟩ (.cone 14556 1915232594 7337327)
                  ⟨3055133000,5980620,35222598⟩ 28034688311 25895463563 tariff0)
              (.risk 425000000
                (.offset 4040583244
                  (.leaf ⟨3832514791,4040583244,12386,14030,62136,68000,23780364137,92120125700,
                      1286019433,1378695940,58994657,372459218,1500000⟩ (.cone 14556 1869087627
                          6937376)
                      ⟨3075258000,5616402,37632246⟩ 26679965384 24245088797 tariff0)
                  (.distance 5133593750
                    (.leaf ⟨4040583244,4215950368,11684,12973,61434,68000,21018846272,81574000998,
                        1286019433,1390599650,52218492,365092057,1500000⟩ (.cone 14991
                            1768318169 6543520)
                        ⟨3056926000,6045165,39662564⟩ 27671883981 26380415935 tariff0)
                    (.source 64764
                      (.risk 412500000
                        (.offset 4144617470
                          (.leaf ⟨4040583244,4144617470,12195,13198,61945,64764,22993689036,
                              66947548957,
                              1335713019,1381916523,50859713,364980793,1500000⟩ (.cone 14991
                                  1745688666 6359592)
                              ⟨3085129000,5433598,36995281⟩ 25312092756 24077817742 tariff0)
                          (.leaf ⟨4144617470,4248651696,11779,12782,61529,64764,21372239821,
                              63968404025,
                              1335713019,1388977965,47907282,361398711,1500000⟩ (.cone 15221
                                  1698722106 6182376)
                              ⟨3085129000,5433598,36995281⟩ 25312092756 24077817742 tariff0))
                        (.leaf ⟨4040583244,4219391396,11896,13198,61646,64764,21815934774,
                            66947548957,
                            1335713019,1386985394,52518083,362391048,1500000⟩ (.cone 15156
                                1786733698 6231944)
                            ⟨3110129000,5088657,33155215⟩ 23741919140 22628734520 tariff0))
                      (.leaf ⟨4040583244,4248651696,11779,13198,64764,68000,25282413643,83731358385,
                          1286019433,1335718572,49309977,350683420,1500000⟩ (.cone 14991
                              1768318169 5437208)
                          ⟨3110129000,5168358,34034120⟩ 24086845177 22974048364 tariff0))))
                (.offset 4011322944
                  (.leaf ⟨3832514791,4011322944,12503,14030,62253,68000,24276001591,92120125700,
                      1286019433,1376729779,61866295,363725033,1500000⟩ (.cone 14895 1952569152
                          6387845)
                      ⟨3100258000,5146160,32525665⟩ 24509073685 22313485729 tariff0)
                  (.distance 5133593750
                    (.leaf ⟨4011322944,4156805018,11921,13090,61671,68000,21911971259,82690043037,
                        1286019433,1386560297,55797637,357839350,1500000⟩ (.cone 15258
                            1863489308 6082428)
                        ⟨3081926000,5540065,34295636⟩ 25431654615 24266960090 tariff0)
                    (.leaf ⟨4011322944,4190131097,12013,13315,61763,68000,22269171393,84871595104,
                        1286019433,1384997951,55710163,357436145,1500000⟩ (.cone 15258
                            1863489308 6050961)
                        ⟨3140770000,4487763,27509424⟩ 21284215411 20336235146 tariff0)))))
            (.leaf ⟨3832514791,4248651696,11102,14030,68000,80000,27243446994,217733370546,
                1128035306,1286022590,55400167,343145484,1500000⟩ (.cone 14556 1915232594 5042270)
                ⟨3128078000,4726606,28561276⟩ 23821213439 20741887487 tariff119)))
        (.source 68000
          (.offset 3773994192
            (.leaf ⟨3416377886,3773994192,13001,15695,62751,68000,26508795356,110974537384,
                1286019433,1368417114,85545692,366463420,1500000⟩ (.cone 14501 2317738652 6791315)
                ⟨3105516000,5050614,29274140⟩ 24689399351 20809263119 tariff0)
            (.distance 5077187500
              (.leaf ⟨3773994192,4063584793,11843,13813,61593,68000,21613775529,89868569153,
                  1286019433,1387887376,69950423,357345213,1500000⟩ (.cone 15114 2109889868 6309601)
                  ⟨3043852000,6098834,34895132⟩ 28080159664 25684997674 tariff0)
              (.risk 475000000
                (.offset 3952802344
                  (.leaf ⟨3773994192,3952802344,12737,14265,62487,68000,25299733719,94610305246,
                      1286019433,1372812547,67022803,357561404,1500000⟩ (.cone 15114 2065381459
                          6001377)
                      ⟨3125258000,4721572,28206407⟩ 22547822284 20569964761 tariff0)
                  (.leaf ⟨3952802344,4131610497,12022,13549,61772,68000,22304437207,87190362503,
                      1286019433,1384845283,60688702,352808939,1500000⟩ (.cone 15462 1972396631
                          5776713)
                      ⟨3125258000,4721572,28206407⟩ 22547822284 20569964761 tariff0))
                (.leaf ⟨3773994192,4073089898,12256,14265,62006,68000,23241953816,94610305246,
                    1286019433,1380886491,70627841,352273778,1500000⟩ (.cone 15440 2145929965
                        5728793)
                    ⟨3150258000,4336597,24531751⟩ 20769111729 18989249612 tariff0))))
          (.leaf ⟨3416377886,4131610497,11571,15695,68000,80000,29069302664,273993535504,
              1128035306,1286022590,79121439,344398087,1500000⟩ (.cone 14501 2317738652 5108384)
              ⟨3153078000,4169128,23240696⟩ 21181624423 18403064721 tariff120)))
      (.leaf ⟨3416377886,4248651696,11102,15695,80000,92000,50001938730,686287889502,
          1002531179,1128035976,65238467,308373192,1500000⟩ (.cone 13797 2241644300 3245835)
          ⟨3080516000,5595083,34681591⟩ 27242409059 22938665592 tariff0))

private theorem partinitialB22 : Safe roughB ⟨400000000,500000000,3416377886,5335000000,
    4964375000,5190000000,57250,92000⟩ :=
    verified cellsinitialB22 (by decide +kernel)

private def cellsinitialB23 : Cover 12560 :=
    (.distance 4738750000
      (.leaf ⟨2046862808,4111979204,8942,19368,92000,121098,60372965939,15281519610948,
          785880138,1002531597,131331087,304853306,1500000⟩ (.cone 11771 3241707721 3176988)
          ⟨2800000000,12492532,60424966⟩ 54759432087 46357034818 tariff11)
      (.offset 3416377886
        (.leaf ⟨2467062877,3416377886,13529,19492,92000,121222,145296336510,15881903914507,
            785148894,1002531597,101418609,301854436,1500000⟩ (.cone 11916 2854179019 3048280)
            ⟨2991031000,7569528,49540094⟩ 37156666047 26676882285 tariff11)
        (.risk 400000000
          (.leaf ⟨3416377886,4365692894,9732,15695,92000,117425,70530037847,4963538029094,
              808148227,1002531597,48048868,296357714,1500000⟩ (.cone 13056 1966465048 2198437)
              ⟨3061156000,6025853,40098172⟩ 30821387205 25002877858 tariff11)
          (.leaf ⟨3416377886,4248651696,10200,15695,92000,117425,77268648479,4963538029094,
              808148227,1002531597,56871315,274063838,1500000⟩ (.cone 13797 2241644300 1774821)
              ⟨3136156000,4468254,24445911⟩ 23114848144 18821557052 tariff11))))

private theorem partinitialB23 : Safe roughB ⟨350000000,500000000,900000000,5335000000,
    4287500000,5190000000,92000,124000⟩ :=
    verified cellsinitialB23 (by decide +kernel)

private def cellsinitialB24 : Cover 12560 :=
    (.offset 2673041716
      (.distance 4738750000
        (.leaf ⟨1331514132,2673041716,14697,22000,64447,123730,35860411415,34905611736191,
            770633636,1340773864,297062790,338414497,1500000⟩ (.cone 14079 4630413853 6818602)
            ⟨2925000000,7851324,28310944⟩ 34685539046 29588185097 tariff11)
        (.leaf ⟨1833582874,2673041716,16502,22000,66252,123730,49702307074,34905611736191,
            770633636,1312442580,229244145,335777352,1500000⟩ (.cone 14079 4075086293 6192987)
            ⟨3261156000,2708904,10960737⟩ 14354540700 11843044021 tariff11))
      (.distance 4738750000
        (.source 92000
          (.risk 600000000
            (.distance 4513125000
              (.leaf ⟨2673041716,3580992882,11066,15961,60816,92000,18862506964,716707019090,
                  1002531179,1401232621,151264898,370184029,1500000⟩ (.cone 14333 3112190794
                      7834773)
                  ⟨2650000000,18475044,79472158⟩ 72674420999 63894142745 tariff0)
              (.leaf ⟨2673041716,3728445581,11378,16863,61128,92000,19921043060,829224746720,
                  1002531179,1395846357,150581652,368761062,1500000⟩ (.cone 14333 3112190794
                      7702826)
                  ⟨2900000000,8969501,37019910⟩ 39062094136 34959488719 tariff0))
            (.leaf ⟨2673041716,3472756499,11498,16863,61248,92000,20344320451,829224746720,
                1002531179,1393784597,165515014,339765753,1500000⟩ (.cone 15661 3429151009 5691753)
                ⟨2825000000,10920151,41901894⟩ 46333690201 35909998323 tariff0))
          (.leaf ⟨2673041716,3728445581,10476,16863,92000,118593,81516552905,7072132634869,
              800937315,1002531597,111042708,252992100,1500000⟩ (.cone 14333 3289657509 1519041)
              ⟨2775000000,12945529,55355763⟩ 54909793372 42132470771 tariff11))
        (.source 92000
          (.risk 600000000
            (.offset 3343805508
              (.leaf ⟨2673041716,3343805508,13819,18668,63569,92000,30652162086,1103855991704,
                  1002531179,1354957473,145440997,357958850,1500000⟩ (.cone 14333 3112190794
                      6747264)
                  ⟨3186156000,3530960,16700725⟩ 18564265537 15068379153 tariff0)
              (.distance 4964375000
                (.leaf ⟨3343805508,3872841916,11703,15083,61453,92000,21089038410,620718842460,
                    1002531179,1390275041,102551257,351088364,1500000⟩ (.cone 15066 2616095153
                        6427954)
                    ⟨3015266000,6550671,32391248⟩ 30697369763 27086282633 tariff0)
                (.source 80000
                  (.risk 550000000
                    (.source 68000
                      (.offset 3679187404
                        (.leaf ⟨3343805508,3679187404,13380,15985,63130,68000,28350698235,
                            114557616202,
                            1286019433,1362151122,95812386,351784327,1500000⟩ (.cone 15066
                                2528314485 5852904)
                            ⟨3130516000,4466525,23928914⟩ 21988200150 18495756356 tariff0)
                        (.leaf ⟨3679187404,4014569299,12039,14644,61789,68000,22371208339,
                            98742089422,
                            1286019433,1384556991,80228803,346061714,1500000⟩ (.cone 15593
                                2321708788 5603306)
                            ⟨3130516000,4466525,23928914⟩ 21988200150 18495756356 tariff0))
                      (.leaf ⟨3343805508,4014569299,12039,15985,68000,80000,30993078409,
                          284994512836,
                          1128035306,1286022590,89399457,332123641,1500000⟩ (.cone 15066
                              2528314485 4467114)
                          ⟨3130516000,4466525,23928914⟩ 21988200150 18495756356 tariff0))
                    (.leaf ⟨3343805508,3897528100,12507,15985,62257,80000,24293134870,284994512836,
                        1128035306,1376662649,103929475,341578259,1500000⟩ (.cone 15713
                            2686493891 5309255)
                        ⟨3228078000,3148554,14763580⟩ 16176905517 14162368616 tariff0))
                  (.leaf ⟨3343805508,4014569299,12039,15985,80000,92000,58279419764,719511129127,
                      1002531179,1128035976,80316849,284864716,1500000⟩ (.cone 15066 2616095153
                          2322810)
                      ⟨3155516000,4177789,21468738⟩ 20561213800 17420528023 tariff0))))
            (.distance 4964375000
              (.leaf ⟨2673041716,3628432775,12681,17766,62431,92000,25050722804,957725318784,
                  1002531179,1373748178,162844866,334881433,1500000⟩ (.cone 15661 3429151009
                      5319008)
                  ⟨3042703000,5673541,23743352⟩ 26024513490 22335686266 tariff0)
              (.source 80000
                (.offset 3226764309
                  (.leaf ⟨2673041716,3226764309,15190,18668,64940,80000,39183782967,406430586956,
                      1128035306,1332926689,157455083,324930295,1500000⟩ (.cone 15661
                          3429151009 4609873)
                      ⟨3205516000,3320683,14835052⟩ 16570478742 14043108627 tariff0)
                  (.leaf ⟨3226764309,3780486902,12975,16453,62725,80000,26387096420,303561366545,
                      1128035306,1368848873,121321133,323722097,1500000⟩ (.cone 16187
                          3001704760 4638692)
                      ⟨3205516000,3320683,14835052⟩ 16570478742 14043108627 tariff0))
                (.leaf ⟨2673041716,3780486902,12975,18668,80000,92000,67749583904,1103855991704,
                    1002531179,1128035976,131335202,274983662,1500000⟩ (.cone 15661 3429151009
                        1983043)
                    ⟨3205516000,3320683,14835052⟩ 16570478742 14043108627 tariff11))))
          (.leaf ⟨2673041716,4014569299,11136,18668,92000,120398,92564792248,12302514992683,
              790032847,1002531597,111042708,252992100,1500000⟩ (.cone 14333 3289657509 1519041)
              ⟨3261156000,2708904,10960737⟩ 14354540700 11843044021 tariff11))))

private theorem partinitialB24 : Safe roughB ⟨500000000,700000000,900000000,5335000000,
    4287500000,5190000000,57250,124000⟩ :=
    verified cellsinitialB24 (by decide +kernel)

private def cellsinitialB25 : Cover 12560 :=
    (.risk 1000000000
      (.risk 850000000
        (.offset 2223202252
          (.distance 4738750000
            (.leaf ⟨900000000,2223202252,16497,22000,66247,123730,49657012491,34905611736191,
                770633636,1312519562,372103110,287979386,1500000⟩ (.cone 16670 5657685816 3371114)
                ⟨2875000000,8787374,29552693⟩ 37576811362 29064435643 tariff11)
            (.leaf ⟨1355714164,2223202252,18302,22000,68052,123730,69212976481,34905611736191,
                770633636,1285251436,303845386,287552002,1500000⟩ (.cone 16670 5113917167 3031276)
                ⟨3216031000,3093236,11585970⟩ 15716294200 11681807840 tariff11))
          (.distance 4738750000
            (.source 92000
              (.leaf ⟨2223202252,3217067417,12521,18663,62271,92000,24353200308,1102993200521,
                  1002531179,1376427740,224118855,310805675,1500000⟩ (.cone 16694 4205377571
                      4242427)
                  ⟨2875000000,8787374,29552693⟩ 37576811362 29064435643 tariff0)
              (.leaf ⟨2223202252,3217067417,12521,18663,92000,120393,120388773046,12283527549686,
                  790062674,1002531597,160910720,226377674,1500000⟩ (.cone 16694 4205377571 759338)
                  ⟨2875000000,8787374,29552693⟩ 37576811362 29064435643 tariff11))
            (.source 92000
              (.risk 775000000
                (.offset 2884803378
                  (.leaf ⟨2223202252,2884803378,15655,20468,65405,92000,42615282200,1457202518936,
                      1002531179,1325600914,209039694,307522888,1500000⟩ (.cone 16694
                          4087374188 3522877)
                      ⟨3191031000,3321813,12959020⟩ 16883217194 12381302250 tariff11)
                  (.leaf ⟨2884803378,3546404505,13009,17821,62759,92000,26546358613,966106675417,
                      1002531179,1368284314,157244618,311342786,1500000⟩ (.cone 17040
                          3509980692 3805335)
                      ⟨3191031000,3321813,12959020⟩ 16883217194 12381302250 tariff63))
                (.leaf ⟨2223202252,3370842707,13711,20468,63461,92000,30068458188,1457202518936,
                    1002531179,1356720851,225058443,299971095,1500000⟩ (.cone 17566 4299636375
                        3227342)
                    ⟨3241031000,2783807,9828866⟩ 14236842441 10632376313 tariff63))
              (.leaf ⟨2223202252,3546404505,13009,20468,92000,122198,131907395619,21537689475370,
                  779438357,1002531597,160910720,226377674,1500000⟩ (.cone 16694 4205377571 759338)
                  ⟨3216031000,3093236,11585970⟩ 15716294200 11681807840 tariff11))))
        (.distance 4738750000
          (.source 92000
            (.leaf ⟨900000000,2833533793,14055,22000,63805,92000,31969238612,1834844128774,
                1002531179,1351118510,402356547,272841905,1500000⟩ (.cone 18376 6052019790 2611945)
                ⟨2950000000,6626394,18968059⟩ 28482946538 22321056828 tariff0)
            (.leaf ⟨900000000,2833533793,14055,22000,92000,123730,160108181955,34905611736191,
                770633636,1002531597,297073278,202449029,1500000⟩ (.cone 18376 6052019790 459712)
                ⟨2950000000,6626394,18968059⟩ 28482946538 22321056828 tariff11))
          (.source 92000
            (.leaf ⟨1298750000,3195280909,14413,22000,64163,92000,34081267200,1834844128774,
                1002531179,1345332312,346013570,275741611,1500000⟩ (.cone 18376 5580210090 2553666)
                ⟨3291031000,2286458,7256008⟩ 11834603406 8965788694 tariff121)
            (.leaf ⟨1298750000,3195280909,14413,22000,92000,123730,170973959625,34905611736191,
                770633636,1002531597,256406017,205480590,1500000⟩ (.cone 18376 5580210090 459712)
                ⟨3291031000,2286458,7256008⟩ 11834603406 8965788694 tariff11))))
      (.risk 1215000000
        (.distance 4738750000
          (.leaf ⟨900000000,2450000170,15589,22000,65339,123730,42109611555,34905611736191,
              770633636,1326636264,416854753,245647059,1500000⟩ (.cone 19937 6500578673 1627303)
              ⟨3025000000,4971111,12210536⟩ 21524545500 17126109406 tariff11)
          (.leaf ⟨1298750000,2844157314,15818,22000,65568,123730,43891658616,34905611736191,
              770633636,1323050165,362983507,248056397,1500000⟩ (.cone 19937 6034916803 1602758)
              ⟨3341031000,1764317,4895182⟩ 9389026301 7134752759 tariff11))
        (.distance 4738750000
          (.leaf ⟨900000000,1900268644,17788,22000,67538,123730,62930126835,34905611736191,
              770633636,1292911068,429223701,219988323,1500000⟩ (.cone 21982 6977180446 843226)
              ⟨3100000000,3632483,7639945⟩ 15949322435 12858075705 tariff11)
          (.leaf ⟨1298750000,2340880160,17831,22000,67581,123730,63431921063,34905611736191,
              770633636,1292267107,378337894,222201107,1500000⟩ (.cone 21982 6517004600 840664)
              ⟨3416031000,1268221,2996042⟩ 7008573953 5444456875 tariff11))))

private theorem partinitialB25 : Safe roughB ⟨700000000,1430000000,900000000,5335000000,
    4287500000,5190000000,57250,124000⟩ :=
    verified cellsinitialB25 (by decide +kernel)

private theorem initialB : Safe roughB ⟨0,1430000000,900000000,5335000000,4287500000,5190000000,
    57250,124000⟩ :=
    (risk_split 700000000 (risk_split 350000000 (risk_split 210000000 (distance_split 4738750000
    partinitialB0 (source_split 92000 (risk_split 105000000 partinitialB1 partinitialB2)
    partinitialB3)) (distance_split 4738750000 partinitialB4 (source_split 92000 (offset_split
    3816433720 partinitialB5 (source_split 80000 (distance_split 4964375000 partinitialB6
    partinitialB7) partinitialB8)) partinitialB9))) (risk_split 500000000 (source_split 92000
    (distance_split 4738750000 partinitialB10 (offset_split 3416377886 partinitialB11
    (risk_split 400000000 (source_split 80000 (distance_split 4964375000 partinitialB12
    (offset_split 3891035390 partinitialB13 (source_split 68000 (distance_split 5077187500
    partinitialB14 (offset_split 4128364142 partinitialB15 (risk_split 375000000 (distance_split
    5133593750 partinitialB16 partinitialB17) partinitialB18))) partinitialB19)))
    partinitialB20) (distance_split 4964375000 partinitialB21 partinitialB22)))) partinitialB23)
    partinitialB24)) partinitialB25)

private def cellsinitialC0 : Cover 10760 :=
    (.source 92000
      (.offset 4015595920
        (.risk 105000000
          (.leaf ⟨3394567894,4015595920,9007,14137,58757,92000,13180367331,530545930927,
              1002531179,1437732563,60353438,781033934,1500000⟩ (.cone 5515 446238889 54122373)
              ⟨2400000000,77389325,1785003485⟩ 261367164149 280569699434 tariff3)
          (.leaf ⟨3017441840,4015595920,9007,15646,58757,92000,13180367331,680814426686,
              1002531179,1437732563,75063445,636393036,1500000⟩ (.cone 7590 1241747815 35802310)
              ⟨2400000000,58214335,645025533⟩ 217556286991 190019116544 tariff3))
        (.risk 105000000
          (.leaf ⟨4015595920,5013750000,7660,11653,57410,92000,10435580248,347768059928,
              1002531179,1462541804,79274386,0,1500000⟩ (.smooth 1 64 160367748 118962099 417835)
              ⟨2400000000,77389325,1785003485⟩ 261367164149 280569699434 tariff3)
          (.leaf ⟨4015595920,4756031110,7660,11653,57410,92000,10435580248,347768059928,
              1002531179,1462541804,79274386,0,1500000⟩ (.smooth 1 64 160367748 118962099 417835)
              ⟨2400000000,58214335,645025533⟩ 217556286991 190019116544 tariff3)))
      (.offset 4015595920
        (.leaf ⟨3017441840,4015595920,9007,15646,92000,117376,61154670767,4890713342727,
            808453458,1002531597,41323309,506181411,1500000⟩ (.cone 4697 963135828 22531333)
            ⟨2400000000,70046447,1142428760⟩ 246201438069 244237884131 tariff14)
        (.leaf ⟨4015595920,5013750000,7660,11653,92000,113383,46717576041,1495274694053,
            834088733,1002531597,26349162,0,1500000⟩ (.smooth 1 64 77671225 27950844 22935)
            ⟨2400000000,46228076,462708699⟩ 190534408017 161802540895 tariff14)))

private theorem partinitialC0 : Safe roughC ⟨0,210000000,900000000,5335000000,4117500000,
    4608750000,57250,124000⟩ :=
    verified cellsinitialC0 (by decide +kernel)

private def cellsinitialC1 : Cover 10760 :=
    (.offset 4450249855
      (.distance 4854375000
        (.leaf ⟨3683119626,4450249855,9234,13966,58984,92000,13709983989,515586329284,
            1002531179,1433625488,46805754,693241067,1500000⟩ (.cone 6669 384884648 42687990)
            ⟨2408766000,51964088,1038728305⟩ 229885406437 201031481817 tariff3)
        (.source 80000
          (.risk 52500000
            (.leaf ⟨3979168570,4450249855,10216,13764,59966,80000,16262378630,209756269002,
                1128035306,1416097412,33133456,657478761,1500000⟩ (.cone 7854 174661328 32321158)
                ⟨2507016000,64646487,3815088206⟩ 270769942438 265364108895 tariff3)
            (.leaf ⟨3823490876,4450249855,10216,14387,59966,80000,16262378630,228857950611,
                1128035306,1416097412,33934155,611689796,1500000⟩ (.cone 8551 491567217 28011846)
                ⟨2507016000,46317709,1313093555⟩ 209443585570 178464069891 tariff3))
          (.risk 52500000
            (.leaf ⟨3979168570,4450249855,10216,13764,80000,92000,43158182347,498412434534,
                1002531179,1128035976,15466039,523734942,1500000⟩ (.cone 7854 174661328 14816944)
                ⟨2507016000,64646487,3815088206⟩ 270769942438 265364108895 tariff3)
            (.leaf ⟨3823490876,4450249855,10216,14387,80000,92000,43158182347,553131916995,
                1002531179,1128035976,17170906,487260333,1500000⟩ (.cone 8551 491567217 12451275)
                ⟨2507016000,46317709,1313093555⟩ 209443585570 178464069891 tariff3))))
      (.distance 4854375000
        (.source 80000
          (.risk 52500000
            (.leaf ⟨4450249855,5118652663,7660,10897,57410,80000,10435580248,138776360190,
                1128035306,1462541804,65051044,0,1500000⟩ (.smooth 1 78 160367748 83403744 417835)
                ⟨2400000000,84405805,4129422132⟩ 328574563342 331319907633 tariff3)
            (.leaf ⟨4450249855,4991825752,7660,10897,57410,80000,10435580248,138776360190,
                1128035306,1462541804,65051044,0,1500000⟩ (.smooth 1 78 160367748 83403744 417835)
                ⟨2400000000,64069873,1505773945⟩ 266231616043 238869364595 tariff3))
          (.leaf ⟨4450249855,5118652663,7660,10897,80000,92000,27843443765,304912966690,
              1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
              ⟨2400000000,76618356,2650542642⟩ 305944435162 294951867351 tariff3))
        (.source 80000
          (.risk 52500000
            (.leaf ⟨4450249855,5217380084,7660,11880,57410,80000,10435580248,160250501663,
                1128035306,1462541804,65051044,0,1500000⟩ (.smooth 1 78 160367748 83403744 417835)
                ⟨2507016000,64646487,3815088206⟩ 270769942438 265364108895 tariff3)
            (.leaf ⟨4450249855,5096300749,7660,11880,57410,80000,10435580248,160250501663,
                1128035306,1462541804,65051044,0,1500000⟩ (.smooth 1 78 160367748 83403744 417835)
                ⟨2507016000,46317709,1313093555⟩ 209443585570 178464069891 tariff3))
          (.risk 52500000
            (.leaf ⟨4450249855,5217380084,7660,11880,80000,92000,27843443765,361677109856,
                1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
                ⟨2507016000,64646487,3815088206⟩ 270769942438 265364108895 tariff3)
            (.leaf ⟨4450249855,5096300749,7660,11880,80000,92000,27843443765,361677109856,
                1002531179,1128035976,30836455,0,1500000⟩ (.smooth 1 78 97571678 29369489 62182)
                ⟨2507016000,46317709,1313093555⟩ 209443585570 178464069891 tariff3)))))

private theorem partinitialC1 : Safe roughC ⟨0,105000000,900000000,5335000000,4608750000,
    5100000000,57250,92000⟩ :=
    verified cellsinitialC1 (by decide +kernel)

private def cellsinitialC2 : Cover 10760 :=
    (.offset 4163624385
      (.distance 4854375000
        (.source 80000
          (.leaf ⟨3352027357,4163624385,10380,15290,60130,80000,16733743021,259251691642,
              1128035306,1413207445,55806327,581969695,1500000⟩ (.cone 8378 1076290574 28830146)
              ⟨2608766000,27064394,296062921⟩ 120668347609 105181316083 tariff3)
          (.leaf ⟨3352027357,4163624385,10380,15290,80000,92000,44357979333,642227588300,
              1002531179,1128035976,34536631,464533891,1500000⟩ (.cone 8378 1076290574 13001962)
              ⟨2425000000,46424584,746693949⟩ 201429197435 167027381344 tariff3))
        (.source 80000
          (.risk 157500000
            (.leaf ⟨3667576927,4163624385,11363,15010,61113,80000,19868776224,249470017727,
                1128035306,1396104462,37859837,563987658,1500000⟩ (.cone 9237 807839767 23127388)
                ⟨2582016000,31762334,610838051⟩ 147347373866 120164377145 tariff3)
            (.leaf ⟨3511425644,4163624385,11363,15635,61113,80000,19868776224,271764368540,
                1128035306,1396104462,46820774,529809647,1500000⟩ (.cone 9914 1123680137 20052058)
                ⟨2682016000,22449724,315803608⟩ 104657386542 85198506293 tariff3))
          (.leaf ⟨3511425644,4163624385,11363,15635,80000,92000,52194839866,679591172125,
              1002531179,1128035976,29937481,447536170,1500000⟩ (.cone 8800 1009121415 11697971)
              ⟨2632016000,27646040,467751608⟩ 127920788474 105166719769 tariff3)))
      (.distance 4854375000
        (.source 80000
          (.risk 157500000
            (.leaf ⟨4163624385,4864998840,7660,12044,57410,80000,10435580248,164105971167,
                1128035306,1462541804,73639739,0,1500000⟩ (.smooth 1 69 160367748 104875481 417835)
                ⟨2400000000,51149963,903772230⟩ 221156146619 184376232358 tariff3)
            (.leaf ⟨4163624385,4738171929,8082,12044,57832,80000,11227348355,164105971167,
                1128035306,1454687723,72531892,0,1500000⟩ (.smooth 1 69 158737037 102937696 403091)
                ⟨2500000000,36860697,478082477⟩ 160033031486 133062164638 tariff3))
          (.leaf ⟨4163624385,4864998840,7660,12044,80000,92000,27843443765,372041878900,
              1002531179,1128035976,34751029,0,1500000⟩ (.smooth 1 69 97571678 39155922 62182)
              ⟨2425000000,46424584,746693949⟩ 201429197435 167027381344 tariff3))
        (.source 80000
          (.risk 157500000
            (.leaf ⟨4163624385,4975221413,8116,13026,57866,80000,11293697931,188954743419,
                1128035306,1454058201,72443496,0,1500000⟩ (.smooth 1 69 158606649 102783182 401926)
                ⟨2706578000,21750819,331327260⟩ 103950219854 89182285965 tariff3)
            (.source 68000
              (.leaf ⟨4163624385,4854142077,8600,13026,58350,68000,12282050688,82078012081,
                  1286019433,1445149169,71198879,0,1500000⟩ (.smooth 1 69 156766426 100609291
                      385709)
                  ⟨2781578000,16362137,195987807⟩ 78766105252 67284164757 tariff64)
              (.leaf ⟨4163624385,4854142077,8600,13026,68000,80000,19050598023,188954743419,
                  1128035306,1286022590,50990868,0,1500000⟩ (.smooth 1 69 125506739 65866923 170284)
                  ⟨2682016000,22449724,315803608⟩ 104657386542 85198506293 tariff3)))
          (.leaf ⟨4163624385,4975221413,8116,13026,80000,92000,30155135015,440024277356,
              1002531179,1128035976,34751029,0,1500000⟩ (.smooth 1 69 97571678 39155922 62182)
              ⟨2781578000,16362137,195987807⟩ 78766105252 67284164757 tariff3))))

private theorem partinitialC2 : Safe roughC ⟨105000000,210000000,900000000,5335000000,
    4608750000,5100000000,57250,92000⟩ :=
    verified cellsinitialC2 (by decide +kernel)

private def cellsinitialC3 : Cover 10760 :=
    (.risk 105000000
      (.offset 4450249855
        (.distance 4854375000
          (.leaf ⟨3683119626,4450249855,9234,13966,92000,115696,63958462860,2956725992430,
              819053337,1002531597,16084102,484782169,1500000⟩ (.cone 6669 384884648 13201550)
              ⟨2400000000,76618356,2650542642⟩ 305944435162 294951867351 tariff14)
          (.source 110000
            (.risk 52500000
              (.leaf ⟨3979168570,4450249855,10216,13764,92000,110000,77509207153,1857561733181,
                  857051348,1002531597,10111610,465464612,1500000⟩ (.cone 7854 174661328 9533620)
                  ⟨2507016000,64646487,3815088206⟩ 270769942438 265364108895 tariff14)
              (.leaf ⟨3823490876,4450249855,10216,14387,92000,110000,77509207153,2116434856949,
                  857051348,1002531597,12056233,433048139,1500000⟩ (.cone 8551 491567217 7860591)
                  ⟨2507016000,46317709,1313093555⟩ 209443585570 178464069891 tariff14))
            (.risk 52500000
              (.leaf ⟨3979168570,4450249855,10216,13764,110000,115494,187238016607,2784394345282,
                  820345753,857051790,5567821,397919906,1500000⟩ (.cone 7854 174661328 5072253)
                  ⟨2507016000,64646487,3815088206⟩ 270769942438 265364108895 tariff14)
              (.leaf ⟨3823490876,4450249855,10216,14387,110000,116117,187238016607,3351998045046,
                  816372208,857051790,7650605,370207466,1500000⟩ (.cone 8551 491567217 4062352)
                  ⟨2507016000,46317709,1313093555⟩ 209443585570 178464069891 tariff14))))
        (.distance 4854375000
          (.leaf ⟨4450249855,5118652663,7660,10897,92000,112627,46717576041,1199903686733,
              839117806,1002531597,21980937,0,1500000⟩ (.smooth 1 78 77671225 17030282 22935)
              ⟨2400000000,76618356,2650542642⟩ 305944435162 294951867351 tariff14)
          (.risk 52500000
            (.leaf ⟨4450249855,5217380084,7660,11880,92000,113610,46717576041,1597841692928,
                832589885,1002531597,21980937,0,1500000⟩ (.smooth 1 78 77671225 17030282 22935)
                ⟨2507016000,64646487,3815088206⟩ 270769942438 265364108895 tariff14)
            (.leaf ⟨4450249855,5096300749,7660,11880,92000,113610,46717576041,1597841692928,
                832589885,1002531597,21980937,0,1500000⟩ (.smooth 1 78 77671225 17030282 22935)
                ⟨2507016000,46317709,1313093555⟩ 209443585570 178464069891 tariff14))))
      (.offset 4163624385
        (.distance 4854375000
          (.leaf ⟨3352027357,4163624385,10380,15290,92000,117020,80015143406,4393502589387,
              810677666,1002531597,27386941,412850223,1500000⟩ (.cone 8378 1076290574 8247089)
              ⟨2425000000,46424584,746693949⟩ 201429197435 167027381344 tariff14)
          (.leaf ⟨3511425644,4163624385,11363,15635,92000,117365,96673892284,4874516250917,
              808522007,1002531597,23546304,397743654,1500000⟩ (.cone 8800 1009121415 7334995)
              ⟨2632016000,27646040,467751608⟩ 127920788474 105166719769 tariff14))
        (.distance 4854375000
          (.leaf ⟨4163624385,4864998840,7660,12044,92000,113774,46717576041,1676421356146,
              831510213,1002531597,24543759,0,1500000⟩ (.smooth 1 69 77671225 23437336 22935)
              ⟨2425000000,46424584,746693949⟩ 201429197435 167027381344 tariff14)
          (.leaf ⟨4163624385,4975221413,8116,13026,92000,114756,51209435167,2237737670775,
              825100828,1002531597,24543759,0,1500000⟩ (.smooth 1 69 77671225 23437336 22935)
              ⟨2632016000,27646040,467751608⟩ 127920788474 105166719769 tariff14))))

private theorem partinitialC3 : Safe roughC ⟨0,210000000,900000000,5335000000,4608750000,
    5100000000,92000,124000⟩ :=
    verified cellsinitialC3 (by decide +kernel)

private def cellsinitialC4 : Cover 10760 :=
    (.source 92000
      (.offset 3500857868
        (.distance 4363125000
          (.leaf ⟨2511979326,3500857868,11066,16685,60816,92000,18862506964,805824633625,
              1002531179,1401232621,123842127,513816164,1500000⟩ (.cone 9328 2215129552 22984422)
              ⟨2400000000,49063785,336406534⟩ 178767367465 163801078278 tariff3)
          (.leaf ⟨2715424528,3500857868,12049,16854,61799,92000,22410582172,828026929166,
              1002531179,1384387459,105592851,499325741,1500000⟩ (.cone 9538 2057089179 21064661)
              ⟨2450000000,39310855,333994970⟩ 158489839540 135614473329 tariff3))
        (.distance 4363125000
          (.leaf ⟨3500857868,4368254089,7660,12730,57410,92000,10435580248,418421093452,
              1002531179,1462541804,66341273,476330407,1500000⟩ (.cone 10893 1569577661 19392264)
              ⟨2400000000,49063785,336406534⟩ 178767367465 163801078278 tariff3)
          (.source 80000
            (.risk 290000000
              (.leaf ⟨3500857868,4489736410,8093,13712,57843,80000,11248771529,208227234438,
                  1128035306,1454484001,59693382,495900712,1500000⟩ (.cone 10893 1432156680
                      18998244)
                  ⟨2525000000,31269563,240438385⟩ 129829315385 114873261273 tariff3)
              (.leaf ⟨3500857868,4286845211,8905,13712,58655,80000,12949183175,208227234438,
                  1128035306,1439584881,66280661,447958841,1500000⟩ (.cone 12267 1712796491
                      13704091)
                  ⟨2500000000,32495524,235937354⟩ 131620030498 112025915293 tariff3))
            (.leaf ⟨3500857868,4489736410,8093,13712,80000,92000,30034579683,494076994233,
                1002531179,1128035976,43098082,367386309,1500000⟩ (.cone 10893 1569577661 6884747)
                ⟨2450000000,39310855,333994970⟩ 158489839540 135614473329 tariff3))))
      (.leaf ⟨2511979326,4489736410,7660,17668,92000,119398,46717576041,9043978176236,
          796038720,1002531597,78493781,367617005,1500000⟩ (.cone 9328 2215129552 6330871)
          ⟨2550000000,27642241,180538209⟩ 115394608379 97088739677 tariff14))

private theorem partinitialC4 : Safe roughC ⟨210000000,350000000,900000000,5335000000,
    4117500000,4608750000,57250,124000⟩ :=
    verified cellsinitialC4 (by decide +kernel)

private def cellsinitialC5 : Cover 10760 :=
    (.offset 3820929456
      (.distance 4854375000
        (.leaf ⟨2908796171,3820929456,11751,17063,61501,92000,21267447624,856252556155,
            1002531179,1389455582,92629982,491218781,1500000⟩ (.cone 9797 1919791901 20202526)
            ⟨2758766000,15688491,111300265⟩ 70628202506 61375222446 tariff3)
        (.risk 290000000
          (.leaf ⟨3273022002,3820929456,12733,16588,62483,92000,25281862180,793327166456,
              1002531179,1372879340,63663952,486280966,1500000⟩ (.cone 10422 1550200451 16910263)
              ⟨2782016000,16102998,171726498⟩ 75191409747 61618276085 tariff3)
          (.leaf ⟨3093853626,3820929456,12733,17305,62483,92000,25281862180,890024938613,
              1002531179,1372879340,81869672,450875877,1500000⟩ (.cone 11562 1951062753 13206680)
              ⟨2882016000,11516031,94835753⟩ 53865080751 44565469093 tariff78)))
      (.distance 4854375000
        (.source 80000
          (.risk 290000000
            (.source 68000
              (.offset 4216137236
                (.leaf ⟨3820929456,4216137236,10170,13414,59920,68000,16132623403,85846350029,
                    1286019433,1416909913,44945027,455746870,1500000⟩ (.cone 11644 1288054958
                        14690104)
                    ⟨2600000000,26906965,265498257⟩ 116885016968 97702897654 tariff3)
                (.leaf ⟨4216137236,4611345017,8589,11833,58339,68000,12258649062,71335101003,
                    1286019433,1445350565,98043626,0,1500000⟩ (.smooth 4 70 156807922 98116508
                        386071)
                    ⟨2708766000,19156385,158189066⟩ 85758586717 74765416748 tariff3))
              (.leaf ⟨3820929456,4611345017,8589,13414,68000,80000,19019791531,199652394105,
                  1128035306,1286022590,37418265,413647166,1500000⟩ (.cone 11644 1288054958 9957223)
                  ⟨2600000000,26906965,265498257⟩ 116885016968 97702897654 tariff3))
            (.source 68000
              (.leaf ⟨3820929456,4418084962,9362,13414,59112,68000,14018088627,85846350029,
                  1286019433,1431318834,52587887,424091508,1500000⟩ (.cone 12939 1554094112
                      11607110)
                  ⟨2758766000,15688491,111300265⟩ 70628202506 61375222446 tariff64)
              (.leaf ⟨3820929456,4418084962,9362,13414,68000,80000,21289252002,199652394105,
                  1128035306,1286022590,44196233,381041070,1500000⟩ (.cone 12939 1554094112 7374487)
                  ⟨2700000000,19567761,149627011⟩ 85006532669 71631485646 tariff3)))
          (.leaf ⟨3820929456,4611345017,8589,13414,80000,92000,32731683404,469890376522,
              1002531179,1128035976,33700395,348272334,1500000⟩ (.cone 11644 1418018534 5678481)
              ⟨2625000000,24809766,228947629⟩ 107806138602 90233904775 tariff3))
        (.source 80000
          (.risk 290000000
            (.offset 4276996098
              (.leaf ⟨3820929456,4276996098,10909,14397,60659,80000,18351933359,229176619163,
                  1128035306,1403957132,44149833,451580628,1500000⟩ (.cone 11644 1288054958
                      14171396)
                  ⟨2881578000,11377046,102456777⟩ 55085115785 47112744356 tariff3)
              (.source 68000
                (.risk 240000000
                  (.leaf ⟨4276996098,4733062741,9085,12573,58835,68000,13359970856,77851765244,
                      1286019433,1436318954,70922363,0,1500000⟩ (.smooth 2 72 154951794
                          91157115 370122)
                      ⟨2831578000,13929243,146596990⟩ 67026182914 57488504094 tariff3)
                  (.distance 4977187500
                    (.leaf ⟨4276996098,4601398905,9611,12081,59361,68000,14637760664,73466755825,
                        1286019433,1426850624,92963096,0,1500000⟩ (.smooth 4 72 153016348
                            89026429 353934)
                        ⟨2742102000,17603472,171232164⟩ 77501034319 69937917444 tariff3)
                    (.leaf ⟨4276996098,4663874549,9853,12573,59603,68000,15266746398,77851765244,
                        1286019433,1422531866,92243147,0,1500000⟩ (.smooth 4 72 152137093
                            88063377 346729)
                        ⟨2853508000,13027509,128496355⟩ 59203286427 53442075376 tariff64)))
                (.leaf ⟨4276996098,4733062741,9085,12573,68000,80000,20451198843,177107124143,
                    1128035306,1286022590,71118942,0,1500000⟩ (.smooth 4 72 125506739 60493494
                        170284)
                    ⟨2881578000,11377046,102456777⟩ 55085115785 47112744356 tariff3)))
            (.source 68000
              (.offset 4184745176
                (.leaf ⟨3820929456,4184745176,11278,14397,61028,68000,19575257949,96033001867,
                    1286019433,1397568674,50531112,414091531,1500000⟩ (.cone 12939 1554094112
                        10516416)
                    ⟨2956578000,8864225,66459541⟩ 42944241945 36990794580 tariff3)
                (.distance 4977187500
                  (.leaf ⟨4184745176,4483411765,10083,12450,59833,68000,15890104538,76735765507,
                      1286019433,1418448883,125906432,0,1500000⟩ (.smooth 7 69 151307889
                          94237915 340018)
                      ⟨2817102000,13881145,112320032⟩ 61173472089 55471659075 tariff3)
                  (.leaf ⟨4184745176,4548560896,10314,12942,60064,68000,16542387576,81280385159,
                      1286019433,1414369209,125125433,0,1500000⟩ (.smooth 7 69 150481349
                          93283455 333410)
                      ⟨2965789000,8554382,64832435⟩ 40021529287 36545537846 tariff3)))
              (.offset 4184745176
                (.leaf ⟨3820929456,4184745176,11278,14397,68000,80000,27916942339,229176619163,
                    1128035306,1286022590,44196233,381041070,1500000⟩ (.cone 12939 1554094112
                        7374487)
                    ⟨2882016000,11516031,94835753⟩ 53865080751 44565469093 tariff3)
                (.leaf ⟨4184745176,4548560896,9823,12942,68000,80000,22748031441,186706455274,
                    1128035306,1286022590,102132755,0,1500000⟩ (.smooth 7 69 125506739 65866923
                        170284)
                    ⟨2882016000,11516031,94835753⟩ 53865080751 44565469093 tariff3))))
          (.risk 290000000
            (.leaf ⟨3820929456,4733062741,9085,14397,80000,92000,35642181379,554053373103,
                1002531179,1128035976,29767190,362831017,1500000⟩ (.cone 11644 1288054958 5678481)
                ⟨2782016000,16102998,171726498⟩ 75191409747 61618276085 tariff3)
            (.leaf ⟨3820929456,4548560896,9823,14397,80000,92000,40400094695,554053373103,
                1002531179,1128035976,36360853,334230548,1500000⟩ (.cone 12939 1554094112 4061394)
                ⟨2882016000,11516031,94835753⟩ 53865080751 44565469093 tariff3)))))

private theorem partinitialC5 : Safe roughC ⟨210000000,350000000,900000000,5335000000,
    4608750000,5100000000,57250,92000⟩ :=
    verified cellsinitialC5 (by decide +kernel)

private def cellsinitialC6 : Cover 10760 :=
    (.offset 3820929456
      (.distance 4854375000
        (.leaf ⟨2908796171,3820929456,11751,17063,92000,118793,104089950301,7516627695139,
            799714884,1002531597,57813107,354428278,1500000⟩ (.cone 9797 1919791901 5551859)
            ⟨2625000000,24809766,228947629⟩ 107806138602 90233904775 tariff14)
        (.leaf ⟨3093853626,3820929456,12733,17305,92000,119035,125273460344,8093032954991,
            798240543,1002531597,49999880,346494241,1500000⟩ (.cone 10093 1799503551 5108993)
            ⟨2807016000,14783542,147313407⟩ 69075835651 56701353646 tariff14))
      (.distance 4854375000
        (.leaf ⟨3820929456,4611345017,8589,13414,92000,115144,56286224569,2509822005851,
            822594324,1002531597,28199375,309523834,1500000⟩ (.cone 11644 1418018534 3294044)
            ⟨2625000000,24809766,228947629⟩ 107806138602 90233904775 tariff14)
        (.leaf ⟨3820929456,4733062741,9085,14397,92000,116127,62105037607,3362020634102,
            816308723,1002531597,28199375,309523834,1500000⟩ (.cone 11644 1418018534 3294044)
            ⟨2956578000,8864225,66459541⟩ 42944241945 36990794580 tariff14)))

private theorem partinitialC6 : Safe roughC ⟨210000000,350000000,900000000,5335000000,
    4608750000,5100000000,92000,124000⟩ :=
    verified cellsinitialC6 (by decide +kernel)

private def cellsinitialC7 : Cover 10760 :=
    (.source 92000
      (.offset 3050849854
        (.leaf ⟨1967022898,3050849854,12866,19847,62616,92000,25883190952,1325195661550,
            1002531179,1370661610,196477436,416816930,1500000⟩ (.cone 11769 3321379068 12541815)
            ⟨2675000000,18055348,86342679⟩ 75659122265 63927829103 tariff3)
        (.distance 4363125000
          (.leaf ⟨3050849854,3994571986,9091,14530,58841,92000,13373888768,566442893512,
              1002531179,1436210318,108902846,416043253,1500000⟩ (.cone 12494 2401219875 12939011)
              ⟨2550000000,25702485,112947978⟩ 98561411328 89420145300 tariff3)
          (.risk 400000000
            (.leaf ⟨3050849854,4134676811,9513,15512,59263,92000,14390615210,666048762761,
                1002531179,1428606218,97547360,440002811,1500000⟩ (.cone 12494 2195961723 12665255)
                ⟨2575000000,26231342,161077048⟩ 105957192396 91071950733 tariff3)
            (.leaf ⟨3050849854,4007869811,10021,15512,59771,92000,15719552215,666048762761,
                1002531179,1419547447,109464997,401841748,1500000⟩ (.cone 13266 2481753353 10455661)
                ⟨2700000000,16834323,81497111⟩ 70439054281 62335945953 tariff3))))
      (.leaf ⟨1967022898,4134676811,8531,19847,92000,121577,55639678494,17738059050082,
          783062524,1002531597,137715984,304868933,1500000⟩ (.cone 11769 3321379068 3178800)
          ⟨2675000000,18055348,86342679⟩ 75659122265 63927829103 tariff14))

private theorem partinitialC7 : Safe roughC ⟨350000000,500000000,900000000,5335000000,
    4117500000,4608750000,57250,124000⟩ :=
    verified cellsinitialC7 (by decide +kernel)

private def cellsinitialC8 : Cover 10760 :=
    (.distance 4854375000
      (.leaf ⟨2431625285,3420904898,13351,18971,63101,92000,28205158887,1157294645827,
          1002531179,1362628751,148701078,410870432,1500000⟩ (.cone 11894 2884818652 11917592)
          ⟨2775000000,14784146,91733548⟩ 64544148551 54364678879 tariff3)
      (.leaf ⟨2644549820,3420904898,14333,19102,64083,92000,33596963076,1181114023792,
          1002531179,1346621434,128722751,401879076,1500000⟩ (.cone 12047 2706262689 10980543)
          ⟨3081578000,5531116,30108699⟩ 27100052145 23489923157 tariff3))

private theorem partinitialC8 : Safe roughC ⟨350000000,500000000,900000000,3420904898,
    4608750000,5100000000,57250,92000⟩ :=
    verified cellsinitialC8 (by decide +kernel)

private def cellsinitialC9 : Cover 10760 :=
    (.risk 400000000
      (.source 80000
        (.offset 3847022409
          (.leaf ⟨3420904898,3847022409,11646,15014,61396,80000,20879185624,249607447449,
              1128035306,1391249275,73462134,411035684,1500000⟩ (.cone 13063 1963835968 10043275)
              ⟨2750000000,16217034,107632331⟩ 70694670610 59522738573 tariff3)
          (.leaf ⟨3847022409,4273139920,9942,13310,59692,80000,15504942005,196733896397,
              1128035306,1420949438,57061179,396409542,1500000⟩ (.cone 13886 1737526625 9180782)
              ⟨2852187000,11920037,74217545⟩ 54539405747 48907603672 tariff64))
        (.leaf ⟨3420904898,4273139920,9942,15014,80000,92000,41218144484,613696689907,
            1002531179,1128035976,55354747,333271001,1500000⟩ (.cone 13063 1963835968 3932339)
            ⟨2750000000,16217034,107632331⟩ 70694670610 59522738573 tariff3))
      (.source 80000
        (.risk 450000000
          (.source 68000
            (.leaf ⟨3420904898,4152352385,10425,15014,60175,68000,16865511730,102916526716,
                1286019433,1412416311,81952849,396232646,1500000⟩ (.cone 13804 2143708788 9107564)
                ⟨2858766000,11259659,63015884⟩ 50714005865 44415791134 tariff3)
            (.leaf ⟨3420904898,4152352385,10425,15014,68000,80000,24778968957,249607447449,
                1128035306,1286022590,72349207,360774744,1500000⟩ (.cone 13804 2143708788 6021775)
                ⟨2800000000,13736157,80897494⟩ 59915752496 50691067914 tariff3))
          (.leaf ⟨3420904898,4031564851,10908,15014,60658,80000,18348727281,249607447449,
              1128035306,1403974516,88171347,375812673,1500000⟩ (.cone 14508 2314931117 7603554)
              ⟨2883766000,10010500,51733750⟩ 45320911389 39574461453 tariff3))
        (.leaf ⟨3420904898,4152352385,10425,15014,80000,92000,44692355526,613696689907,
            1002531179,1128035976,65049674,308225296,1500000⟩ (.cone 13804 2238872517 3239883)
            ⟨2800000000,13399426,77525726⟩ 58626859596 49357345199 tariff3)))

private theorem partinitialC9 : Safe roughC ⟨350000000,500000000,3420904898,5335000000,
    4608750000,4854375000,57250,92000⟩ :=
    verified cellsinitialC9 (by decide +kernel)

private def cellsinitialC10 : Cover 10760 :=
    (.source 80000
      (.offset 3915544705
        (.leaf ⟨3420904898,3915544705,12355,15997,62105,80000,23650809848,285457914551,
            1128035306,1379217735,72553361,407481043,1500000⟩ (.cone 13063 1963835968 9682862)
            ⟨3006578000,7418537,49108017⟩ 36030263835 31146846785 tariff3)
        (.source 68000
          (.distance 4977187500
            (.leaf ⟨3915544705,4341827198,10650,13527,60400,68000,17540497027,86970167824,
                1286019433,1408472516,53796611,389045011,1500000⟩ (.cone 14033 1704788362 8559298)
                ⟨2929383000,9444572,60621224⟩ 42664004172 39239351420 tariff3)
            (.offset 4162864608
              (.leaf ⟨3915544705,4162864608,11857,14018,61607,68000,21666986930,91994421228,
                  1286019433,1387649014,52590043,383293192,1500000⟩ (.cone 14033 1704788362 8021391)
                  ⟨2953508000,8708082,63704314⟩ 39965455262 36028118412 tariff3)
              (.risk 375000000
                (.distance 5038593750
                  (.leaf ⟨4162864608,4376045683,11004,12783,60754,68000,18659154461,79788068142,
                      1286019433,1402307409,43657548,377875667,1500000⟩ (.cone 14595 1548163998
                          7419674)
                      ⟨2933551000,9537398,68883327⟩ 42071400690 39983569631 tariff3)
                  (.source 64432
                    (.offset 4286524560
                      (.leaf ⟨4162864608,4286524560,11608,13029,61358,64432,20740483925,64244506004,
                          1341008033,1391899446,43146218,375071064,1500000⟩ (.cone 14595
                              1548163998 7177228)
                          ⟨2964254000,8477131,63455019⟩ 38081274260 36080193648 tariff3)
                      (.leaf ⟨4286524560,4410184512,11113,12534,60863,64432,19018181090,60863156032,
                          1341008033,1400418845,40127182,370047055,1500000⟩ (.cone 14892
                              1497909950 6905692)
                          ⟨2995395000,7677337,54888594⟩ 34965207961 33261582748 tariff3))
                    (.leaf ⟨4162864608,4410184512,11113,13029,64432,68000,22780491197,82106617493,
                        1286019433,1341013930,40719501,361359093,1500000⟩ (.cone 14595
                            1548163998 6065112)
                        ⟨2964254000,8477131,63455019⟩ 38081274260 36080193648 tariff3)))
                (.distance 5038593750
                  (.leaf ⟨4162864608,4317728144,11237,12783,60987,68000,19435280918,79788068142,
                      1286019433,1398275927,46041467,368519863,1500000⟩ (.cone 14932 1631438136
                          6797509)
                      ⟨2958551000,8728002,59216338⟩ 38573826607 36682975858 tariff3)
                  (.source 64547
                    (.leaf ⟨4162864608,4352527686,11344,13029,61094,64547,19802774618,64753137137,
                        1339169634,1396431517,45949289,368033764,1500000⟩ (.cone 14932
                            1631438136 6757083)
                        ⟨2989254000,7752964,54493205⟩ 34901920943 33090943520 tariff3)
                    (.leaf ⟨4162864608,4352527686,11344,13029,64547,68000,23619867607,82106617493,
                        1286019433,1339175409,43163893,352943743,1500000⟩ (.cone 14932
                            1631438136 5578226)
                        ⟨2989254000,7752964,54493205⟩ 34901920943 33090943520 tariff3))))))
          (.leaf ⟨3915544705,4410184512,10376,14018,68000,80000,24608144538,217367838791,
              1128035306,1286022590,47010977,355222177,1500000⟩ (.cone 14033 1704788362 5705640)
              ⟨3006578000,7418537,49108017⟩ 36030263835 31146846785 tariff3)))
      (.leaf ⟨3420904898,4410184512,10376,15997,80000,92000,44328365374,720916928018,
          1002531179,1128035976,55354747,333271001,1500000⟩ (.cone 13063 1963835968 3932339)
          ⟨2932016000,9456871,67476510⟩ 44452873388 36771976442 tariff3))

private theorem partinitialC10 : Safe roughC ⟨350000000,400000000,3420904898,5335000000,
    4854375000,5100000000,57250,92000⟩ :=
    verified cellsinitialC10 (by decide +kernel)

private def cellsinitialC11 : Cover 10760 :=
    (.source 80000
      (.risk 450000000
        (.offset 3857887879
          (.leaf ⟨3420904898,3857887879,12585,15997,62335,80000,24629756009,285457914551,
              1128035306,1375354788,79052307,385835580,1500000⟩ (.cone 13804 2143708788 8118205)
              ⟨2982016000,7945842,50220032⟩ 37429849680 31138535400 tariff3)
          (.source 68000
            (.distance 4977187500
              (.leaf ⟨3857887879,4223840059,11122,13758,60872,68000,19048141680,89305119879,
                  1286019433,1400263113,61265440,372388707,1500000⟩ (.cone 14608 1902331180 7350477)
                  ⟨2917102000,9635240,59885503⟩ 42727946586 38848107649 tariff3)
              (.risk 425000000
                (.offset 4076379369
                  (.leaf ⟨3857887879,4076379369,12203,14249,61953,68000,23026091059,94439033870,
                      1286019433,1381781358,58216085,372023735,1500000⟩ (.cone 14608 1856341162
                          6926296)
                      ⟨3003508000,7409021,48421728⟩ 34076665320 30856239051 tariff3)
                  (.distance 5038593750
                    (.leaf ⟨4076379369,4259410605,11471,13129,61221,68000,20248280371,83064837396,
                        1286019433,1394248016,51225533,364204765,1500000⟩ (.cone 15069
                            1751818808 6507662)
                        ⟨2958551000,8341223,54828750⟩ 36964742670 35068886231 tariff3)
                    (.leaf ⟨4076379369,4294870859,11574,13375,61324,68000,20617189517,85461263625,
                        1286019433,1392481640,51131451,363743353,1500000⟩ (.cone 15069
                            1751818808 6470221)
                        ⟨3014254000,7103848,47000880⟩ 32049885730 30412714646 tariff3)))
                (.offset 4047550956
                  (.leaf ⟨3857887879,4047550956,12318,14249,62068,68000,23497138743,94439033870,
                      1286019433,1379840987,61067987,363361510,1500000⟩ (.cone 14945 1939545119
                          6381741)
                      ⟨3028508000,6799958,41933169⟩ 31330249628 28421569639 tariff3)
                  (.leaf ⟨4047550956,4237214033,11559,13490,61309,68000,20563035903,86600869953,
                      1286019433,1392738629,54879030,357686558,1500000⟩ (.cone 15334 1846189523
                          6103250)
                      ⟨3028508000,6799958,41933169⟩ 31330249628 28421569639 tariff3))))
            (.leaf ⟨3857887879,4294870859,10838,14249,68000,80000,26258921912,224499882602,
                1128035306,1286022590,54497643,342007360,1500000⟩ (.cone 14608 1902331180 4980519)
                ⟨3031578000,6523951,39577764⟩ 31926215573 27485781489 tariff3)))
        (.source 68000
          (.offset 3800231052
            (.leaf ⟨3420904898,3800231052,12816,15997,62566,68000,25655401238,114707872316,
                1286019433,1371494586,85553614,367118520,1500000⟩ (.cone 14508 2314931117 6849467)
                ⟨3007016000,7009133,40693931⟩ 33226494031 27527022811 tariff3)
            (.distance 4977187500
              (.leaf ⟨3800231052,4105852919,11594,13988,61344,68000,20689623632,91680774213,
                  1286019433,1392139120,69112975,357330936,1500000⟩ (.cone 15164 2095706812 6327261)
                  ⟨2942102000,8510906,48601890⟩ 37916444048 34397686566 tariff3)
              (.leaf ⟨3800231052,4179557206,11790,14480,61540,68000,21413554182,96936488580,
                  1286019433,1388790411,68892650,356471397,1500000⟩ (.cone 15164 2095706812 6257939)
                  ⟨3053508000,6175037,35711614⟩ 28534664551 25908773620 tariff3)))
          (.leaf ⟨3420904898,4179557206,11299,15997,68000,80000,27998232076,285457914551,
              1128035306,1286022590,78899825,344239572,1500000⟩ (.cone 14508 2314931117 5099923)
              ⟨3081578000,5531116,30108699⟩ 27100052145 23489923157 tariff3)))
      (.leaf ⟨3420904898,4294870859,10838,15997,80000,92000,47867927028,720916928018,
          1002531179,1128035976,65049674,308225296,1500000⟩ (.cone 13804 2238872517 3239883)
          ⟨2982016000,7744339,48085177⟩ 36605095956 30300043374 tariff3))

private theorem partinitialC11 : Safe roughC ⟨400000000,500000000,3420904898,5335000000,
    4854375000,5100000000,57250,92000⟩ :=
    verified cellsinitialC11 (by decide +kernel)

private def cellsinitialC12 : Cover 10760 :=
    (.offset 3420904898
      (.leaf ⟨2431625285,3420904898,13351,19954,92000,121684,140577978874,18340066836369,
          782435762,1002531597,103706310,302291134,1500000⟩ (.cone 11894 2884818652 3067477)
          ⟨3038156000,6208707,34042974⟩ 31021929269 24943949452 tariff14)
      (.distance 4854375000
        (.leaf ⟨3420904898,4273139920,9942,15014,92000,116744,73483633583,4043936725855,
            812410107,1002531597,54492908,279872258,1500000⟩ (.cone 13063 2161199334 2194009)
            ⟨2775000000,14784146,91733548⟩ 64544148551 54364678879 tariff14)
        (.leaf ⟨3420904898,4410184512,10376,15997,92000,117727,79953142758,5437633861046,
            806271890,1002531597,54492908,279872258,1500000⟩ (.cone 13063 2161199334 2194009)
            ⟨2957016000,8583416,57206134⟩ 40441345320 33478697274 tariff14)))

private theorem partinitialC12 : Safe roughC ⟨350000000,500000000,900000000,5335000000,
    4608750000,5100000000,92000,124000⟩ :=
    verified cellsinitialC12 (by decide +kernel)

private def cellsinitialC13 : Cover 10760 :=
    (.distance 4608750000
      (.source 92000
        (.offset 2494549336
          (.leaf ⟨1234842860,2494549336,15091,22000,64841,92000,38491392229,1834844128774,
              1002531179,1334495824,308646683,335352697,1500000⟩ (.cone 14079 4744537173 6676624)
              ⟨2650000000,18751631,78678424⟩ 75904906808 57449727724 tariff3)
          (.risk 600000000
            (.distance 4363125000
              (.leaf ⟨2494549336,3594198304,10693,16755,60443,92000,17672617844,814954340320,
                  1002531179,1407721057,167768237,374632744,1500000⟩ (.cone 14217 3263053496
                      8201880)
                  ⟨2525000000,26515382,110532375⟩ 99424820029 87368080503 tariff3)
              (.leaf ⟨2494549336,3754255812,11035,17737,60785,92000,18760547040,953332655874,
                  1002531179,1401769830,166942988,373048961,1500000⟩ (.cone 14217 3263053496
                      8051165)
                  ⟨2700000000,16852401,75349687⟩ 68399590207 58978689756 tariff3))
            (.leaf ⟨2494549336,3500641812,11067,17737,60817,92000,18865805478,953332655874,
                1002531179,1401215297,182402976,343712131,1500000⟩ (.cone 15555 3582162457 5973955)
                ⟨2800000000,11531218,41140708⟩ 48548620058 41316302788 tariff3)))
        (.leaf ⟨1234842860,3754255812,10052,22000,92000,123730,75075949043,34905611736191,
            770633636,1002531597,228491029,251931605,1500000⟩ (.cone 14079 4744537173 1635433)
            ⟨2800000000,11531218,41140708⟩ 48548620058 41316302788 tariff14))
      (.source 92000
        (.offset 2927955615
          (.leaf ⟨1791667677,2927955615,15323,22000,65073,92000,40134597842,1834844128774,
              1002531179,1330823900,237552513,340305161,1500000⟩ (.cone 14079 4119010315 6594470)
              ⟨3163156000,3814479,15466038⟩ 19373945391 15769767187 tariff3)
          (.risk 600000000
            (.distance 4854375000
              (.source 80000
                (.leaf ⟨2927955615,3910777316,11391,16986,61141,80000,19966455742,325982317871,
                    1128035306,1395622735,130548234,363560534,1500000⟩ (.cone 14558 2910807418
                        7323209)
                    ⟨2958766000,7702193,33578572⟩ 34964531016 30722913204 tariff3)
                (.leaf ⟨2927955615,3910777316,11391,16986,80000,92000,52435122255,845753507084,
                    1002531179,1128035976,102257556,293854028,1500000⟩ (.cone 14558 2910807418
                        2656902)
                    ⟨2875000000,10210574,49102108⟩ 44845175857 37935989080 tariff3))
              (.source 80000
                (.offset 3496099584
                  (.leaf ⟨2927955615,3496099584,14033,17969,63783,80000,31843997617,371125631814,
                      1128035306,1351475550,125664502,352060166,1500000⟩ (.cone 14558
                          2910807418 6337089)
                      ⟨3057016000,5829241,30004007⟩ 27752340369 23114111043 tariff3)
                  (.risk 550000000
                    (.source 68000
                      (.leaf ⟨3496099584,4064243553,11760,15696,61510,68000,21301072747,
                          110986735036,
                          1286019433,1389302031,89750914,353730596,1500000⟩ (.cone 15293
                              2431471417 6089949)
                          ⟨3106578000,4918611,24840479⟩ 24252271886 20991712415 tariff3)
                      (.leaf ⟨3496099584,4064243553,11760,15696,68000,80000,29833714647,
                          274030823232,
                          1128035306,1286022590,81674317,327434588,1500000⟩ (.cone 15293
                              2431471417 4231888)
                          ⟨3057016000,5958935,31115029⟩ 28286491744 23651492813 tariff3))
                    (.leaf ⟨3496099584,3948929900,12221,15696,61971,80000,23099168831,274030823232,
                        1128035306,1381477324,95745932,338298631,1500000⟩ (.cone 15931
                            2587503478 5137200)
                        ⟨3082016000,5311431,25773606⟩ 25351882248 21174622153 tariff3)))
                (.leaf ⟨2927955615,4064243553,11760,17969,80000,92000,55695360611,988991404512,
                    1002531179,1128035976,102257556,293854028,1500000⟩ (.cone 14558 2910807418
                        2656902)
                    ⟨3057016000,5829241,30004007⟩ 27752340369 23114111043 tariff3)))
            (.distance 4854375000
              (.leaf ⟨2927955615,3669202247,12358,16986,62108,92000,23663315286,845753507084,
                  1002531179,1379167223,143271113,332198299,1500000⟩ (.cone 15867 3223682811
                      5171185)
                  ⟨2925000000,8229032,34462673⟩ 36394609628 30744233787 tariff3)
              (.source 80000
                (.leaf ⟨2927955615,3833616247,12683,17969,62433,80000,25059572037,371125631814,
                    1128035306,1373714743,142629183,330884967,1500000⟩ (.cone 15867 3223682811
                        5075187)
                    ⟨3107016000,4656976,20837946⟩ 22406071598 18654403471 tariff78)
                (.leaf ⟨2927955615,3833616247,12683,17969,80000,92000,64657523305,988991404512,
                    1002531179,1128035976,114832298,271708627,1500000⟩ (.cone 15867 3223682811
                        1877033)
                    ⟨3107016000,4656976,20837946⟩ 22406071598 18654403471 tariff3)))))
        (.offset 2927955615
          (.leaf ⟨1791667677,2927955615,15323,22000,92000,123730,201732936989,34905611736191,
              770633636,1002531597,175622403,256357491,1500000⟩ (.cone 14079 4119010315 1635433)
              ⟨3014031000,6600569,31560162⟩ 31676793541 22445193173 tariff14)
          (.risk 600000000
            (.leaf ⟨2927955615,4064243553,10778,17969,92000,119699,86411193631,9919102885024,
                794221781,1002531597,89942977,261160064,1500000⟩ (.cone 14558 2910807418 1422699)
                ⟨3113156000,4730624,21831877⟩ 23753506142 19309955261 tariff14)
            (.leaf ⟨2927955615,3833616247,11700,17969,92000,119699,103086011773,9919102885024,
                794221781,1002531597,101358575,241478543,1500000⟩ (.cone 15867 3223682811 969510)
                ⟨3064031000,5519482,23610977⟩ 26560715262 19083924942 tariff14)))))

private theorem partinitialC13 : Safe roughC ⟨500000000,700000000,900000000,5335000000,
    4117500000,5100000000,57250,124000⟩ :=
    verified cellsinitialC13 (by decide +kernel)

private def cellsinitialC14 : Cover 10760 :=
    (.risk 1000000000
      (.distance 4608750000
        (.risk 850000000
          (.source 92000
            (.offset 2073513906
              (.leaf ⟨900000000,2073513906,16775,22000,66525,92000,52242599231,1834844128774,
                  1002531179,1308251753,370849367,287042988,1500000⟩ (.cone 16670 5657685816
                      3316313)
                  ⟨2775000000,12413987,40067443⟩ 50159499992 39035068676 tariff3)
              (.leaf ⟨2073513906,3247027813,12081,19421,61831,92000,22537061613,1240980119446,
                  1002531179,1383845205,241175981,312835014,1500000⟩ (.cone 16673 4350048493
                      4375879)
                  ⟨2775000000,12413987,40067443⟩ 50159499992 39035068676 tariff3))
            (.leaf ⟨900000000,3247027813,12081,22000,92000,123730,110807648399,34905611736191,
                770633636,1002531597,282412810,219965052,1500000⟩ (.cone 16670 5657685816 764759)
                ⟨2775000000,12413987,40067443⟩ 50159499992 39035068676 tariff14))
          (.leaf ⟨900000000,2866606814,13603,22000,63353,123730,29496349604,34905611736191,
              770633636,1358488369,404612490,274330158,1500000⟩ (.cone 18376 6052019790 2687482)
              ⟨2900000000,8047534,23222480⟩ 33976608573 29242791112 tariff14))
        (.risk 850000000
          (.source 92000
            (.offset 2455921860
              (.leaf ⟨1308854781,2455921860,17211,22000,66961,92000,56587075899,1834844128774,
                  1002531179,1301608793,313838470,290756644,1500000⟩ (.cone 16670 5167771372
                      3232210)
                  ⟨3114031000,4403318,16459793⟩ 21447236939 15418162576 tariff14)
              (.distance 4854375000
                (.leaf ⟨2455921860,3427627177,13324,18874,63074,92000,28070356867,1139938088166,
                    1002531179,1363073712,199247952,306557540,1500000⟩ (.cone 16769 3990465971
                        3975285)
                    ⟨3000000000,6337690,22640032⟩ 28142199972 24015273003 tariff3)
                (.leaf ⟨2455921860,3602988940,13605,19857,63355,92000,29506840308,1327233010680,
                    1002531179,1358455599,198520440,305518918,1500000⟩ (.cone 16769 3990465971
                        3909326)
                    ⟨3182016000,3547588,13504550⟩ 17231560025 14517751559 tariff78)))
            (.leaf ⟨1308854781,3602988940,12623,22000,92000,123730,122716540354,34905611736191,
                770633636,1002531597,240003755,223948028,1500000⟩ (.cone 16670 5167771372 764759)
                ⟨3114031000,4403318,16459793⟩ 21447236939 15418162576 tariff14))
          (.source 92000
            (.offset 2257898990
              (.leaf ⟨1258750000,2257898990,18003,22000,67753,92000,65481683900,1834844128774,
                  1002531179,1289697076,336329839,264018729,1500000⟩ (.cone 18376 5626119657
                      2038097)
                  ⟨3189031000,3281768,10394500⟩ 16177073011 11856013407 tariff14)
              (.leaf ⟨2257898990,3257047981,14006,20649,63756,92000,31690993357,1497844717153,
                  1002531179,1351913968,236933599,279599236,1500000⟩ (.cone 18405 4577285793
                      2602157)
                  ⟨3189031000,3281768,10394500⟩ 16177073011 11856013407 tariff14))
            (.leaf ⟨1258750000,3257047981,14006,22000,92000,123730,158671637551,34905611736191,
                770633636,1002531597,260319885,205232006,1500000⟩ (.cone 18376 5626119657 459712)
                ⟨3189031000,3281768,10394500⟩ 16177073011 11856013407 tariff14))))
      (.risk 1215000000
        (.distance 4608750000
          (.leaf ⟨900000000,2486185814,15125,22000,64875,123730,38727724648,34905611736191,
              770633636,1333956553,419196812,247002523,1500000⟩ (.cone 19937 6500578673 1678220)
              ⟨2900000000,7432841,17961992⟩ 30440175219 23899268039 tariff14)
          (.leaf ⟨1258750000,2911107022,15390,22000,65140,123730,40622721269,34905611736191,
              770633636,1329766870,369976948,249063245,1500000⟩ (.cone 19937 6080323100 1648944)
              ⟨3264031000,2435451,6589528⟩ 12206751287 9145017041 tariff14))
        (.distance 4608750000
          (.leaf ⟨900000000,1940915716,17306,22000,67056,123730,57583233081,34905611736191,
              770633636,1300169469,431657839,221223337,1500000⟩ (.cone 21982 6977180446 872493)
              ⟨2975000000,5481424,11351204⟩ 22639539746 18006217112 tariff14)
          (.leaf ⟨1258750000,2415258313,17373,22000,67123,123730,58296886311,34905611736191,
              770633636,1299156101,385304322,223195349,1500000⟩ (.cone 21982 6561963149 868363)
              ⟨3339031000,1763412,4067035⟩ 9085801584 6947571176 tariff14))))

private theorem partinitialC14 : Safe roughC ⟨700000000,1430000000,900000000,5335000000,
    4117500000,5100000000,57250,124000⟩ :=
    verified cellsinitialC14 (by decide +kernel)

private theorem initialC : Safe roughC ⟨0,1430000000,900000000,5335000000,4117500000,5100000000,
    57250,124000⟩ :=
    (risk_split 700000000 (risk_split 350000000 (risk_split 210000000 (distance_split 4608750000
    partinitialC0 (source_split 92000 (risk_split 105000000 partinitialC1 partinitialC2)
    partinitialC3)) (distance_split 4608750000 partinitialC4 (source_split 92000 partinitialC5
    partinitialC6))) (risk_split 500000000 (distance_split 4608750000 partinitialC7
    (source_split 92000 (offset_split 3420904898 partinitialC8 (distance_split 4854375000
    partinitialC9 (risk_split 400000000 partinitialC10 partinitialC11))) partinitialC12))
    partinitialC13)) partinitialC14)


/- Assemble the projection hypotheses for each pass. -/
private theorem energy_bound (s d : ℝ) :
        2.75^2 * energy 2.75 s d ≤ 2.013 * exp (0.5354*(d-s)^2) := by
    have p : 0 < (2:ℝ)*2.75^2-1 := by norm_num
    have q : (2.75:ℝ)^2 ≤ 2.013*√(2*2.75^2-1) := by
        apply le_of_sq_le_sq _ (by positivity)
        rw [mul_pow, sq_sqrt p.le]
        norm_num
    have r : 2.75^2 / ((2:ℝ)*2.75^2-1) * (s-d)^2 ≤ 0.5354*(d-s)^2 := by
        rw [sub_sq_comm d s]
        exact mul_le_mul_of_nonneg_right (by norm_num) (sq_nonneg _)
    rw [energy, ← mul_div_assoc, div_le_iff₀ (sqrt_pos.mpr p)]
    linarith only [mul_le_mul q (exp_le_exp.mpr r) (exp_pos _).le (by positivity)]

private theorem fine_quality : Quality fineEarly := by
    refine ⟨by decide,by norm_num [fineEarly,pos],by norm_num [fineEarly,tick],
        by norm_num [fineEarly,tick],by norm_num [fineEarly,tick],?_,?_,2.75,
        by norm_num,Or.inr (by norm_num [fineEarly,pos]),?_⟩
    · norm_num [fineEarly,tick]
      exp_bound
    · intro x hx
      have h := Displacement.drift_estimate x hx
      norm_num [fineEarly,tick,pos] at h ⊢
      exact h
    intro s d
    have h := energy_bound s d
    norm_num [fineEarly,tick] at h ⊢
    exact h

private theorem sharp_quality : Quality refined := by
    refine ⟨by decide,by norm_num [refined,pos],by norm_num [refined,tick],
        by norm_num [refined,tick],by norm_num [refined,tick],?_,?_,2.75,
        by norm_num,Or.inr (by norm_num [refined,pos]),?_⟩
    · norm_num [refined,tick]
      exp_bound
    · intro x hx
      have h : drift x 0.362 (4/64) 0.007 ≤ 0.0195*exp (x*0.362)-0.0189 := by
          apply (min_le_right _ _).trans
          rw [div_le_iff₀ (exp_pos _)]
          have p : 0.996 ≤ exp (-(0.007/2)) := by exp_bound
          have j := one_le_exp (mul_nonneg hx.le (show (0:ℝ) ≤ 0.362 by norm_num))
          rw [show ∀ v : ℝ, v/0.362 = v*500/181 from fun v => by ring]
          linarith only [j,mul_le_mul_of_nonneg_left p
              (show 0 ≤ 0.0195*exp (x*0.362)-0.0189 by linarith)]
      norm_num [refined,tick,pos] at h ⊢
      exact h
    intro s d
    have h := energy_bound s d
    norm_num [refined,tick] at h ⊢
    exact h

private theorem rough_quality (hw : 0 < c.w) (hu : pos c.w ≤ 0.7) (hi : tick c.hi ≤ 1)
        (hp : 0 < tick c.scale) (he : tick c.scale ≤ exp (-(tick c.v/2)))
        (ha : tick c.add = 0) (hl : tick c.loss = pos c.w) (ht : tick c.tilt = 0)
        (hr : tick c.rate = 0.555) (hn : tick c.norm = 1.676) : Quality c := by
    refine ⟨hw,hu,hi,hp,by linarith [nn c.loss],he,?_,2.25,le_rfl,Or.inl ht,?_⟩
    · intro x _
      rw [ha,hl,ht,zero_mul,add_zero,sub_zero]
      exact min_le_left _ _
    rw [hr,hn]
    exact energy_upper

private abbrev Rough (q : Slice) (t d : ℝ) :=
    Projection Level.third q (some (t,d)) 1.915 (71/16) 0.688 0.32 0.165 0 (353/512)

theorem initial (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : Rough q t d) : 5.25 < q.u-q.c := by
    by_contra! h
    have a : q.a ∈ Icc (9.9375:ℝ) 21.245 := p.region
    have o : q.c-q.a ∈ Ioo (2.5:ℝ) 4.1875 := p.offset
    have l : q.b-q.c ∈ Ioo (1.915:ℝ) 5.5 := p.length
    have g := p.displacement
    have v : q.mean-q.c ∈ Icc (0:ℝ) 0.32 := by
        refine ⟨?_,p.moments.mean⟩
        rw [p.start]; exact sub_nonneg.mpr p.eligible.average.1
    have f : 0.959*(q.b-q.c-0.69)^2 ≤ 25*q.price := by
        linarith only [p.floor,sq_nonneg (q.b-q.c-0.69),l.1]
    have r := p.eligible.price_upper
    unfold Slice.price at r
    have y : q.h ≤ 143/100 := by
        linarith only [pow_le_pow_left₀ (show 0 ≤ q.b-q.c by linarith [l.1]) l.2.le 2,
            r,show q.base < 0.22 from p.risk,sq_nonneg (q.u-q.b)]
    have b : q.b ∈ Icc (14.3125:ℝ) 31 := by
        constructor <;> linarith [a.1,a.2,o.1,o.2,l.1,l.2]
    have z : q.u-q.b+2 ∈ Icc (0.9:ℝ) 5.335 := by
        constructor <;> linarith [l.1,l.2]
    rcases le_total (q.mean-q.c) 0.06 with s0|s0
    · refine initialA q (entry e p ?_ ?_ ?_ ?_ ?_ ?_ l.1.le ?_ ?_) ?_
      · apply rough_quality
        all_goals norm_num [roughA,tick,pos]
        exp_bound
      · norm_num [roughA,cut] at a ⊢
        exact a
      · norm_num [roughA,cut]
        constructor <;> linarith [l.1,l.2]
      · norm_num [roughA,tick]
        constructor <;> linarith [v.1,v.2]
      · norm_num [roughA,tick,pos]
      · norm_num [roughA,tick,varianceCap]
      · norm_num [roughA,tick]
      · norm_num [roughA,tick] at f ⊢
        exact f
      norm_num [Inside,tick,cut] at z b ⊢
      exact ⟨⟨p.eligible.risk_nn,y⟩,z,⟨by linarith [v.2],by linarith [v.1]⟩,b⟩
    rcases le_total (q.mean-q.c) 0.15 with s1|s1
    · refine initialB q (entry e p ?_ ?_ ?_ ?_ ?_ ?_ l.1.le ?_ ?_) ?_
      · apply rough_quality
        all_goals norm_num [roughB,tick,pos]
        exp_bound
      · norm_num [roughB,cut] at a ⊢
        exact a
      · norm_num [roughB,cut]
        constructor <;> linarith [l.1,l.2]
      · norm_num [roughB,tick]
        constructor <;> linarith [v.1,v.2]
      · norm_num [roughB,tick,pos]
      · norm_num [roughB,tick,varianceCap]
      · norm_num [roughB,tick]
      · norm_num [roughB,tick] at f ⊢
        exact f
      norm_num [Inside,tick,cut] at z b ⊢
      exact ⟨⟨p.eligible.risk_nn,y⟩,z,⟨by linarith [v.2],by linarith [v.1]⟩,b⟩
    refine initialC q (entry e p ?_ ?_ ?_ ?_ ?_ ?_ l.1.le ?_ ?_) ?_
    · apply rough_quality
      all_goals norm_num [roughC,tick,pos]
      exp_bound
    · norm_num [roughC,cut] at a ⊢
      exact a
    · norm_num [roughC,cut]
      constructor <;> linarith [l.1,l.2]
    · norm_num [roughC,tick]
      constructor <;> linarith [v.1,v.2]
    · norm_num [roughC,tick,pos]
    · norm_num [roughC,tick,varianceCap]
    · norm_num [roughC,tick]
    · norm_num [roughC,tick] at f ⊢
      exact f
    norm_num [Inside,tick,cut] at z b ⊢
    exact ⟨⟨p.eligible.risk_nn,y⟩,z,⟨by linarith [v.2],by linarith [v.1]⟩,b⟩

private theorem early_bounds (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : ThirdProjection.Fine q t d) (i : q.b ≤ 23) :
        Entry fineEarly q ∧ q.h ≤ 0.78 ∧ q.u-q.b+2 ∈ Icc (3.375:ℝ) 6.75 ∧
        q.u-q.mean ∈ Icc (5.671875:ℝ) 9.5 ∧ q.b ∈ Icc (15.125:ℝ) 23 := by
    have L := earlyLength q t d e p i
    have y := earlyPrice q t d e p i
    have D := earlySpacing q t d e p i
    have a : q.a ∈ Icc (9.9375:ℝ) 21.245 := p.region
    have o : q.c-q.a ∈ Ioo (2.5:ℝ) 4.1875 := p.offset
    have m : 0 ≤ q.mean-q.c := by rw [p.start]; exact sub_nonneg.mpr p.eligible.average.1
    have g := Short.lower q t d e p
    have r := p.eligible.risk_nn
    unfold Slice.price at y
    have z : q.u-q.b ≤ 4.75 := by
        by_contra! w
        linarith only [y,r,pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 4.75) w.le 2]
    refine ⟨entry e p fine_quality ?_ ?_ ?_ ?_ ?_ (by linarith) ?_ ?_,
        by linarith only [y,sq_nonneg (q.u-q.b)],⟨by linarith [L.2],by linarith⟩,
        ⟨by linarith [p.moments.mean],by linarith [L.2]⟩,?_⟩
    · norm_num [fineEarly,cut] at a ⊢
      exact a
    · norm_num [fineEarly,cut]
      constructor <;> linarith [L.2]
    · norm_num [fineEarly,tick]
      constructor <;> linarith [p.moments.mean]
    · norm_num [fineEarly,tick,pos]
    · norm_num [fineEarly,tick,varianceCap]
    · norm_num [fineEarly,tick]
    · norm_num [fineEarly,tick]
      linarith only [p.floor,g,sq_nonneg (q.b-q.c-0.18)]
    constructor <;> linarith [L.2,a.1,a.2,o.1,o.2]

theorem earlyRisk (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : ThirdProjection.Fine q t d) (i : q.b ≤ 23) : q.h < 0.22 := by
    by_contra! h
    obtain ⟨u,r,z,x,b⟩ := early_bounds q t d e p i
    apply earlyH q u
    norm_num [Inside,tick,cut] at h r z x b ⊢
    exact ⟨⟨h,r⟩,z,x,b⟩

private theorem early_out (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : ThirdProjection.Fine q t d) (i : q.b ≤ 23) :
        q.u-q.b ∈ Ioo (2.625:ℝ) 4.625 := by
    obtain ⟨u,r,z,x,b⟩ := early_bounds q t d e p i
    have h := earlyRisk q t d e p i
    constructor
    · by_contra! f
      apply earlyZ q u
      norm_num [Inside,tick,cut] at z x b ⊢
      exact ⟨⟨p.eligible.risk_nn,by linarith⟩,⟨z.1,by linarith⟩,x,b⟩
    by_contra! f
    have y := earlyPrice q t d e p i
    unfold Slice.price at y
    linarith only [y,p.eligible.risk_nn,pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 4.625) f 2]

private theorem late_bounds (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : ThirdProjection.Fine q t d) (i : 23 ≤ q.b) :
        Entry fineLate q ∧ q.h ≤ 0.9 ∧ q.u-q.b+2 ∈ Icc (2.75:ℝ) 6.75 ∧
        q.u-q.mean ∈ Icc (5.421875:ℝ) 9.5 ∧ q.b ∈ Icc (23:ℝ) 30.25 := by
    have L := lateLength q t d e p i
    have y := latePrice q t d e p i
    have D := lateSpacing q t d e p i
    have a : q.a ∈ Icc (9.9375:ℝ) 21.245 := p.region
    have o : q.c-q.a ∈ Ioo (2.5:ℝ) 4.1875 := p.offset
    have m : 0 ≤ q.mean-q.c := by rw [p.start]; exact sub_nonneg.mpr p.eligible.average.1
    have g := Short.lower q t d e p
    have r := p.eligible.risk_nn
    unfold Slice.price at y
    have z : q.u-q.b ≤ 4.75 := by
        by_contra! w
        linarith only [y,r,pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 4.75) w.le 2]
    refine ⟨entry e p fine_quality ?_ ?_ ?_ ?_ ?_ (by linarith) ?_ ?_,
        by linarith only [y,sq_nonneg (q.u-q.b)],⟨by linarith [L.2],by linarith⟩,
        ⟨by linarith [p.moments.mean],by linarith [L.2]⟩,?_⟩
    · norm_num [fineLate,cut] at a ⊢
      exact a
    · norm_num [fineLate,cut]
      constructor <;> linarith [L.2]
    · norm_num [fineLate,tick]
      constructor <;> linarith [p.moments.mean]
    · norm_num [fineLate,tick,pos]
    · norm_num [fineLate,tick,varianceCap]
    · norm_num [fineLate,tick]
    · norm_num [fineLate,tick]
      linarith only [p.floor,g,sq_nonneg (q.b-q.c-0.18)]
    constructor <;> linarith [L.2,a.1,a.2,o.1,o.2]

theorem lateRisk (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : ThirdProjection.Fine q t d) (i : 23 ≤ q.b) : q.h < 0.30 := by
    by_contra! h
    obtain ⟨u,r,z,x,b⟩ := late_bounds q t d e p i
    apply lateH q u
    norm_num [Inside,tick,cut] at h r z x b ⊢
    exact ⟨⟨h,r⟩,z,x,b⟩

private theorem late_out (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : ThirdProjection.Fine q t d) (i : 23 ≤ q.b) :
        q.u-q.b ∈ Ioo (2.625:ℝ) 4.625 := by
    obtain ⟨u,r,z,x,b⟩ := late_bounds q t d e p i
    have h := lateRisk q t d e p i
    constructor
    · by_contra! f
      apply lateZ q u
      norm_num [Inside,tick,cut] at z x b ⊢
      exact ⟨⟨p.eligible.risk_nn,by linarith⟩,⟨z.1,by linarith⟩,x,b⟩
    by_contra! f
    apply lateU q u
    norm_num [Inside,tick,cut] at r z x b ⊢
    exact ⟨⟨p.eligible.risk_nn,r⟩,⟨by linarith,z.2⟩,x,b⟩

private theorem sharp_bounds (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (i : q.b ∈ Icc (22.3125:ℝ) 27.5) (j : q.a ∈ Icc (14.875:ℝ) 19.1875)
        (s : q.a-t ≤ 7.5) (l : q.b-q.c < 4.75) (p : Sharp q t d) :
        Entry refined q ∧ q.h ≤ 0.85 ∧ q.u-q.b+2 ∈ Icc (3.375:ℝ) 6.75 ∧
        q.u-q.mean ∈ Icc (6.1875:ℝ) 9.5 ∧ q.b ∈ Icc (22.3125:ℝ) 27.5 := by
    have L := sharpLength q t d e i j s l p
    have y := sharpPrice q t d e i j s l p
    have D := sharpSpacing q t d e i j s l p
    have a : q.a ∈ Icc (9.9375:ℝ) 21.245 := p.region
    have o : q.c-q.a ∈ Ioo (2.5:ℝ) 4.1875 := p.offset
    have m : 0 ≤ q.mean-q.c := by rw [p.start]; exact sub_nonneg.mpr p.eligible.average.1
    have g := Short.lower q t d e (Displacement.weaken p)
    have r := p.eligible.risk_nn
    unfold Slice.price at y
    have z : q.u-q.b ≤ 4.75 := by
        by_contra! w
        linarith only [y,r,pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 4.75) w.le 2]
    refine ⟨entry e p sharp_quality ?_ ?_ ?_ ?_ ?_ (by linarith) ?_ ?_,
        by linarith only [y,sq_nonneg (q.u-q.b)],⟨by linarith [L.2],by linarith⟩,
        ⟨by linarith [p.moments.mean],by linarith [L.2]⟩,i⟩
    · norm_num [refined,cut] at j ⊢
      exact j
    · norm_num [refined,cut]
      constructor <;> linarith [L.2]
    · norm_num [refined,tick]
      constructor <;> linarith [p.moments.mean]
    · norm_num [refined,tick,pos]
    · norm_num [refined,tick,varianceCap]
    · norm_num [refined,tick]
    norm_num [refined,tick]
    linarith only [p.floor,g,sq_nonneg (q.b-q.c-0.18)]

theorem sharpRisk (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (i : q.b ∈ Icc (22.3125:ℝ) 27.5) (j : q.a ∈ Icc (14.875:ℝ) 19.1875)
        (s : q.a-t ≤ 7.5) (l : q.b-q.c < 4.75) (p : Sharp q t d) : q.h < 0.21 := by
    by_contra! h
    obtain ⟨u,r,z,x,b⟩ := sharp_bounds q t d e i j s l p
    apply sharpH q u
    norm_num [Inside,tick,cut] at h r z x b ⊢
    exact ⟨⟨h,r⟩,z,x,b⟩

theorem sharpOutgoing (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (i : q.b ∈ Icc (22.3125:ℝ) 27.5) (j : q.a ∈ Icc (14.875:ℝ) 19.1875)
        (s : q.a-t ≤ 7.5) (l : q.b-q.c < 4.75) (p : Sharp q t d) :
        q.u-q.b ∈ Ioo (2.875:ℝ) 4.4375 := by
    obtain ⟨u,r,z,x,b⟩ := sharp_bounds q t d e i j s l p
    have h := sharpRisk q t d e i j s l p
    constructor
    · by_contra! f
      apply sharpZ q u
      norm_num [Inside,tick,cut] at z x b ⊢
      exact ⟨⟨p.eligible.risk_nn,by linarith⟩,⟨z.1,by linarith⟩,x,b⟩
    by_contra! f
    apply sharpU q u
    norm_num [Inside,tick,cut] at r z x b ⊢
    exact ⟨⟨p.eligible.risk_nn,r⟩,⟨by linarith,z.2⟩,x,b⟩

theorem outgoing (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : ThirdProjection.Fine q t d) : q.u-q.b ∈ Ioo (2.625:ℝ) 4.625 := by
    rcases le_total q.b 23 with i|i
    · exact early_out q t d e p i
    exact late_out q t d e p i

end

end Witsenhausen.Anchor.Discharge.ThirdProjectionRest
