import AnchorBandPath

/-! Exact exponential primitives for the polynomial speed and moment
bounds. The truncation correction at L has the favorable sign even
when the polynomial only starts at the interior cutoff Y. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Ribbon

open Weight

namespace Decay

variable {b s t y x k u v a r L D Y A B C : ℝ} {j : Lane} {w M : Frame} {m : ℝ}
    {z : Moments} {f : ℝ → ℝ}

def weight (b x : ℝ) := Real.exp (-b*x)

@[fun_prop] theorem cont (b : ℝ) : Continuous (weight b) := by unfold weight; fun_prop

theorem live (b : ℝ) (d : 0 < L) : Positive (weight b) L :=
    ⟨d,cont _,fun _ => Real.exp_pos _⟩

theorem mass (b : ℝ) (L : ℝ) : b*size (weight b) L = 1-weight b L := by
    have g (x : ℝ) (_ : x ∈ uIcc 0 L) :
            HasDerivAt (fun t => -weight b t) (b*weight b x) x := by
        apply (((hasDerivAt_id' x).const_mul (-b)).exp.neg).congr_deriv
        unfold weight
        ring
    have e := intervalIntegral.integral_eq_sub_of_hasDerivAt g
        (((cont b).intervalIntegrable _ _).const_mul _)
    rw [intervalIntegral.integral_const_mul,show weight b 0 = 1 by simp [weight]] at e
    rw [size]
    linarith only [e]

structure Cubic where
    a : ℝ
    b₁ : ℝ
    c : ℝ
    d : ℝ

namespace Cubic

variable (p : Cubic)

def val (x : ℝ) := p.a+p.b₁*x+p.c*x^2+p.d*x^3

def rest (b x : ℝ) :=
    p.a + p.b₁*(x+1/b) + p.c*(x^2+2*x/b+2/b^2) +
        p.d*(x^3+3*x^2/b+6*x/b^2+6/b^3)

def Valid : Prop := 0 ≤ p.a ∧ 0 ≤ p.b₁ ∧ 0 ≤ p.c ∧ 0 ≤ p.d

theorem inc (g : p.Valid) (e : 0 < b) (h : 0 ≤ y) (i : y ≤ x) :
        p.rest b y ≤ p.rest b x := by
    obtain ⟨_,j,k,l⟩ := g
    unfold rest
    gcongr

theorem action (d : 0 < b) (x : ℝ) :
        HasDerivAt (fun y => -(weight b y*p.rest b y))
            (b*(p.val x*weight b x)) x := by
    have m := hasDerivAt_id' x
    have t : HasDerivAt (p.rest b)
            (p.b₁+p.c*(2*x+2/b)+p.d*(3*x^2+6*x/b+6/b^2)) x := by
        apply (((((m.add_const (1/b)).const_mul p.b₁).const_add p.a).add
            (((((m.pow 2).add ((m.const_mul 2).div_const b)).add_const (2/b^2))).const_mul
                p.c)).add (((((m.pow 3).add (((m.pow 2).const_mul 3).div_const b)).add
                    ((m.const_mul 6).div_const (b^2))).add_const (6/b^3)).const_mul
                    p.d)).congr_deriv
        norm_num only [Nat.cast_ofNat]
        ring
    apply ((((m.const_mul (-b)).exp).mul t).neg).congr_deriv
    unfold weight rest val
    field_simp
    ring

theorem area (d : 0 < b) (y L : ℝ) :
        b*(∫ x in y..L, p.val x*weight b x) =
            weight b y*p.rest b y-weight b L*p.rest b L := by
    have c : Continuous p.val := by unfold val; fun_prop
    have e := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => p.action d x)
        (((c.mul (cont _)).intervalIntegrable y L).const_mul b)
    rw [intervalIntegral.integral_const_mul] at e
    linarith only [e]

theorem cut {g : ℝ → ℝ} (d : 0 < b) (v : p.Valid) (h : 0 ≤ Y) (e : Y ≤ L)
        (u : 0 < L)
        (a : ∀ x ∈ Ioc (0:ℝ) L, g x = if Y < x then p.val x else 0) :
        mean (weight b) L g ≤ weight b Y*p.rest b Y := by
    have t : sum (weight b) L g = ∫ x in Y..L, p.val x*weight b x := by
        rw [sum,intervalIntegral.integral_of_le u.le,intervalIntegral.integral_of_le e,
            ← integral_indicator measurableSet_Ioc,← integral_indicator measurableSet_Ioc]
        apply integral_congr_ae
        filter_upwards with x
        simp only [indicator,mem_Ioc]
        split
        next i =>
            rw [a x i]
            by_cases j : Y < x
            · rw [if_pos j,if_pos (And.intro j i.2)]
            rw [if_neg j,if_neg (fun r => j r.1),zero_mul]
        next i =>
            rw [if_neg (fun j => i ⟨h.trans_lt j.1,j.2⟩)]
    have m : weight b Y ≤ 1 := Real.exp_le_one_iff.mpr
        (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr d.le) h)
    have j : 0 ≤ p.rest b Y := by
        obtain ⟨q,i,r,z⟩ := v
        unfold rest
        positivity
    have s := (mul_le_of_le_one_left j m).trans (p.inc v d h e)
    rw [mean,div_le_iff₀ (live b u).mass,t]
    apply le_of_mul_le_mul_left _ d
    rw [p.area d,mul_left_comm b,mass b]
    linarith only [mul_le_mul_of_nonneg_left s (show 0 ≤ weight b L from (Real.exp_pos _).le)]

theorem full (d : 0 < b) (v : p.Valid) (u : 0 < L) :
        mean (weight b) L p.val ≤ p.rest b 0 := by
    simpa only [weight,mul_zero,Real.exp_zero,one_mul] using
        p.cut (g := p.val) d v le_rfl u.le u
            (fun x h => (if_pos h.1).symm)

end Cubic

end Decay

end Lateral.Ribbon

namespace Lateral.Ribbon

open Weight

namespace Decay

variable {b s t y x k u v a r L D Y A B C : ℝ} {j : Lane} {w M : Frame} {m : ℝ}
    {z : Moments} {f : ℝ → ℝ}

/-! Closed bounds for a quadratic times a lane's velocity allowance.
The endpoint extension is billed only for x above 7.24. -/

def base : Lane → ℝ
    | .fifth => 0.0135
    | _ => 0

def slope : Lane → ℝ
    | .here => 0.04
    | .previous => 0.04/24
    | .fifth => 0

def edge : Lane → ℝ
    | .here => 25/23
    | .previous => 25/(23*24)
    | .fifth => 0.25

theorem nonneg (j : Lane) : 0 ≤ base j ∧ 0 ≤ slope j ∧ 0 ≤ edge j := by
    cases j <;> norm_num [base,slope,edge]

theorem lane (j : Lane) (x : ℝ) :
        j.cap x ≤ base j+slope j*x+if 7.24 < x then edge j else 0 := by
    cases j <;> simp only [Lane.cap,hereCap,fifthCap,extraCap,base,slope,edge]
    all_goals split_ifs <;> linarith [min_le_left x (8:ℝ)]

def zero (j : Lane) (b : ℝ) :=
    base j + slope j / b + weight b 7.24 * edge j

def one (j : Lane) (b : ℝ) :=
    base j / b + 2*slope j / b^2 + weight b 7.24 * edge j * (7.24+1/b)

def two (j : Lane) (b : ℝ) :=
    2*base j / b^2 + 6*slope j / b^3 +
        weight b 7.24 * edge j * (7.24^2+2*7.24/b+2/b^2)

theorem cap_mean (h : 7.24 ≤ L) (d : 0 < b) (c : 0 ≤ A) (i : 0 ≤ B) (k : 0 ≤ C) :
        mean (weight b) L (fun x => (A+B*x+C*x^2)*j.cap x) ≤
        A*zero j b + B*one j b + C*two j b := by
    let p : Cubic := ⟨A*base j,A*slope j+B*base j,B*slope j+C*base j,C*slope j⟩
    let q : Cubic := ⟨A*edge j,B*edge j,C*edge j,0⟩
    let g (x : ℝ) := if 7.24 < x then q.val x else 0
    have a : 0 < L := by linarith only [h]
    obtain ⟨u,v,e⟩ := nonneg j
    have m := p.full d (by unfold Cubic.Valid p; dsimp; exact
        ⟨by positivity,by positivity,by positivity,by positivity⟩) a
    have n := q.cut (g := g) d (by unfold Cubic.Valid q; dsimp; exact
        ⟨by positivity,by positivity,by positivity,le_rfl⟩)
        (by norm_num : (0:ℝ) ≤ 7.24) h a (fun _ _ => rfl)
    refine le_trans ?_ ((add_le_add m n).trans_eq ?_)
    · have cg : IntervalIntegrable g volume 0 L := by
          have z : Continuous q.val := by unfold Cubic.val; fun_prop
          rw [intervalIntegrable_iff_integrableOn_Ioc_of_le a.le]
          exact (z.integrableOn_Icc.mono_set Ioc_subset_Icc_self).indicator
              (measurableSet_Ioi (a := 7.24))
      have cp : Continuous p.val := by unfold Cubic.val; fun_prop
      have w := cont b
      have e₀ : IntervalIntegrable (fun x => j.cap x) volume 0 L :=
          MonotoneOn.intervalIntegrable (fun _ _ _ _ t => j.le t)
      have e₁ := e₀.continuousOn_mul (show ContinuousOn (fun x => A+B*x+C*x^2)
          (uIcc 0 L) from (by fun_prop : Continuous _).continuousOn)
      rw [mean,mean,mean,← add_div,sum,sum,sum,
          ← intervalIntegral.integral_add ((cp.mul w).intervalIntegrable _ _)
          (cg.mul_continuousOn w.continuousOn)]
      refine div_le_div_of_nonneg_right (intervalIntegral.integral_mono_on a.le
          (e₁.mul_continuousOn w.continuousOn)
          (((cp.mul w).intervalIntegrable _ _).add (cg.mul_continuousOn w.continuousOn)) ?_)
          (live b a).mass.le
      intro x hx
      rw [← add_mul]
      apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
      have := hx.1
      refine (mul_le_mul_of_nonneg_left (lane j x) (by positivity : 0 ≤ A+B*x+C*x^2)).trans_eq ?_
      unfold g
      split <;> simp only [Cubic.val,p,q] <;> ring
    simp only [p,q,Cubic.rest,zero,one,two]
    ring

theorem drive (h : 7.24 ≤ L) (d : 0 < b) :
        mean (weight b) L (driftCap y j) ≤ |y| *zero j b+one j b/23 := by
    have k := cap_mean (j := j) h d (abs_nonneg y) (by norm_num : (0:ℝ) ≤ 1/23) le_rfl
    simp only [zero_mul,add_zero,one_div,inv_mul_eq_div] at k
    exact k

theorem flow (h : 7.24 ≤ L) (d : 0 < b) (p : 0 ≤ m) :
        mean (weight b) L (speedCap y m j) ≤
            (1+m*|y|)*zero j b + ((m+|y|)/23)*one j b + (1/23^2)*two j b := by
    refine le_trans (le_of_eq ?_) (cap_mean (j := j) h d (by positivity) (by positivity)
        (by positivity))
    apply Weight.congr
    intro x
    unfold speedCap
    ring

end Decay

end Lateral.Ribbon

namespace Lateral.Ribbon

open Weight

namespace Decay

variable {b s t y x k u v a r L D Y A B C : ℝ} {j : Lane} {w M : Frame} {m : ℝ}
    {z : Moments} {f : ℝ → ℝ}

variable {p : ℝ}

/-! Compare each exponential remainder to the worst allowed rate
and shortest allowed span. The denominator is the integral on the
finite strip, including its upper endpoint correction. -/

/-- Split the likelihood into n pieces before applying its tangent. -/
theorem power_price (e : 0 ≤ a) (i : a ≤ b) {n : ℕ} (y : 0 < Y) (c : (n:ℝ) ≤ a*Y) :
        b^n*weight b Y ≤ a^n*weight a Y := by
    rcases n.eq_zero_or_pos with g|g
    · simp only [g,pow_zero,one_mul,weight,Real.exp_le_exp]
      exact mul_le_mul_of_nonneg_right (neg_le_neg i) y.le
    have v : (0:ℝ) < n := by exact_mod_cast g
    have d : b ≤ a*Real.exp ((b-a)*Y/n) := by
        refine le_trans ?_ (mul_le_mul_of_nonneg_left (Real.add_one_le_exp _) e)
        rw [mul_add,mul_one,← sub_le_iff_le_add,← mul_div_assoc,le_div_iff₀ v]
        linarith only [mul_le_mul_of_nonneg_left c (sub_nonneg.mpr i)]
    refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (e.trans i) d n)
        (Real.exp_pos _).le).trans_eq ?_
    rw [mul_pow,← Real.exp_nat_mul,mul_div_cancel₀ _ v.ne',mul_assoc]
    unfold weight
    rw [← Real.exp_add,show (b-a)*Y+-b*Y = -a*Y by ring]

structure Control (j : Lane) (D b L a r p : ℝ) : Prop where
    positive : 0 < D
    wide : 7.24 ≤ L
    slow : 3 ≤ 7.24*a
    rate : a ≤ b
    scale : D ≤ r*b
    flat : D*base j ≤ 8.84*base j
    tail : weight a 7.24 ≤ p
    small : p < 1

namespace Control

variable (h : Control j D b L a r p)
include h

theorem start : 0 < a := by linarith only [h.slow]
theorem pos : 0 < b := h.start.trans_le h.rate
theorem span : 0 < L := by linarith only [h.wide]
theorem prob : 0 < p := lt_of_lt_of_le (Real.exp_pos _) h.tail
theorem ratio : 0 < r := pos_of_mul_pos_left (h.positive.trans_le h.scale) h.pos.le

theorem decay (n : ℕ) (v : n ≤ 3) : b^n*weight b 7.24 ≤ a^n*p :=
    (power_price h.start.le h.rate (by norm_num) (by
        have m : (n:ℝ) ≤ 3 := by exact_mod_cast v
        linarith only [m,h.slow])).trans
            (mul_le_mul_of_nonneg_left h.tail (pow_nonneg h.start.le _))

theorem across : b^2*L*weight b L ≤ a^2*7.24*p := by
    have m := power_price (by norm_num : (0:ℝ) ≤ 7.24) h.wide h.pos
        (by norm_num; linarith only [h.rate,h.slow] : ((1:ℕ):ℝ) ≤ 7.24*b)
    have e : weight L b = weight b L := by unfold weight; ring_nf
    have i : weight 7.24 b = weight b 7.24 := by unfold weight; ring_nf
    rw [e,i,pow_one,pow_one] at m
    linarith only [mul_le_mul_of_nonneg_left m (sq_nonneg b),h.decay 2 (by decide)]

theorem end_small : weight b L ≤ p := by
    refine le_trans ?_ h.tail
    unfold weight
    rw [Real.exp_le_exp,neg_mul,neg_mul,neg_le_neg_iff]
    exact mul_le_mul h.rate h.wide (by norm_num) h.pos.le

theorem boundary : weight b L/size (weight b) L ≤ a*p/(1-p) := by
    have d := h.decay 1 (by decide)
    rw [pow_one,pow_one] at d
    have v : b*weight b L ≤ a*p := by
        refine le_trans (mul_le_mul_of_nonneg_left ?_ h.pos.le) d
        exact Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left h.wide (neg_nonpos.mpr h.pos.le))
    have s := h.small
    have y := (live b h.span).mass
    rw [div_le_div_iff₀ y (sub_pos.mpr s)]
    apply le_of_mul_le_mul_left _ h.pos
    have c := h.prob
    have g := h.start
    have k := mul_le_mul_of_nonneg_left (sub_le_sub_left h.end_small 1)
        (show 0 ≤ a*p by positivity)
    rw [← mass] at k
    linarith only [k,mul_le_mul_of_nonneg_right v (sub_nonneg.mpr s.le)]

theorem weighted_end :
        D * (weight b L/size (weight b) L) * (L/23) ≤ r*a^2*7.24*p/(23*(1-p)) := by
    have s := h.small
    have i := (live b h.span).mass
    have u := h.span
    have v := h.pos
    have o := h.ratio
    have t := h.prob
    have j : 0 < weight b L := Real.exp_pos _
    have e := mul_le_mul_of_nonneg_left h.scale (show 0 ≤ b*L*weight b L by positivity)
    have d := mul_le_mul_of_nonneg_left h.across o.le
    have q : D*b*L*weight b L ≤ r*a^2*7.24*p := by linarith only [e,d]
    rw [← mul_div_assoc D,div_mul_eq_mul_div,div_le_div_iff₀ i
        (mul_pos (by norm_num) (sub_pos.mpr s))]
    apply le_of_mul_le_mul_left _ v
    have k := mul_le_mul_of_nonneg_left (sub_le_sub_left h.end_small 1)
        (show 0 ≤ r*a^2*7.24*p by positivity)
    rw [← mass] at k
    linarith only [k,mul_le_mul_of_nonneg_right q (sub_nonneg.mpr s.le)]

end Control

end Decay

end Lateral.Ribbon

namespace Lateral.Ribbon

open Weight

namespace Decay

variable {b s t y x k u v a r L D Y A B C : ℝ} {j : Lane} {w M : Frame} {m : ℝ}
    {z : Moments} {f : ℝ → ℝ}

variable {p : ℝ}

/-! Uniform constants for D times the first three moments of the
velocity allowance. Actual powers of the rate are kept on the left. -/

def cost₀ (j : Lane) (a r p : ℝ) := 8.84*base j + slope j*r + edge j*r*a*p

def cost₁ (j : Lane) (a r p : ℝ) :=
    8.84*base j + 2*slope j*r + edge j*r*(7.24*a^2+a)*p

def cost₂ (j : Lane) (a r p : ℝ) :=
    2*8.84*base j + 6*slope j*r + edge j*r*(7.24^2*a^3+2*7.24*a^2+2*a)*p

theorem density_as_weight (u y : ℝ) : density u y = weight (β u y) := rfl

namespace Control

variable (h : Control j D b L a r p)
include h

theorem scale_edge (n : ℕ) (i : n ≤ 2) :
        D*b^n*weight b 7.24*edge j ≤ r*a^(n+1)*p*edge j := by
    apply mul_le_mul_of_nonneg_right _ (nonneg j).2.2
    have d := h.pos
    have q : 0 < weight b 7.24 := Real.exp_pos _
    have m := mul_le_mul_of_nonneg_right h.scale (show 0 ≤ b^n*weight b 7.24 by positivity)
    have v := mul_le_mul_of_nonneg_left (h.decay (n+1) (by omega)) h.ratio.le
    rw [pow_succ b] at v
    linarith only [m,v]

theorem flat_cap : D*zero j b ≤ cost₀ j a r p := by
    have c := h.scale_edge 0 (by decide)
    have s := mul_le_mul_of_nonneg_left ((div_le_iff₀ h.pos).mpr h.scale) (nonneg j).2.1
    unfold zero cost₀
    simp only [div_eq_mul_inv] at s ⊢
    linarith only [c,s,h.flat]

theorem linear_cap : D*one j b*b ≤ cost₁ j a r p := by
    have s := mul_le_mul_of_nonneg_left ((div_le_iff₀ h.pos).mpr h.scale) (nonneg j).2.1
    have e : D*one j b*b =
            D*base j+2*(slope j*(D/b))+7.24*(D*b^1*weight b 7.24*edge j)+
            D*b^0*weight b 7.24*edge j := by
        unfold one
        have := h.pos
        field_simp
        ring
    rw [e,cost₁]
    linarith only [s,h.flat,h.scale_edge 1 (by decide),h.scale_edge 0 (by decide)]

theorem square_cap : D*two j b*b^2 ≤ cost₂ j a r p := by
    have s := mul_le_mul_of_nonneg_left ((div_le_iff₀ h.pos).mpr h.scale) (nonneg j).2.1
    have e : D*two j b*b^2 =
            2*D*base j+6*(slope j*(D/b))+7.24^2*(D*b^2*weight b 7.24*edge j)+
            2*7.24*(D*b^1*weight b 7.24*edge j)+2*(D*b^0*weight b 7.24*edge j) := by
        unfold two
        have := h.pos
        field_simp
        ring
    rw [e,cost₂]
    linarith only [s,h.flat,h.scale_edge 2 le_rfl,h.scale_edge 1 (by decide),
        h.scale_edge 0 (by decide)]

theorem center (h₁ : Check w j m z) (i : β w.start w.obs = b) (k : w.span = L) :
        m ≤ 1/(23*b) := by
    have g := Cubic.full ⟨0,1/23,0,0⟩ h.pos (by norm_num [Cubic.Valid]) h.span
    refine h₁.center.trans ?_
    rw [upper,density_as_weight,i,k]
    simp only [Cubic.rest,zero_mul,zero_add,add_zero,one_div] at g
    convert g using 1
    · exact Weight.congr (fun _ => by simp only [Cubic.val]; ring)
    ring

theorem meanX (h₁ : Check w j m z) (i : β w.start w.obs = b) (k : w.span = L) :
        z.meanX ≤ 1/b := by
    refine h₁.meanX.2.trans ?_
    rw [upper,density_as_weight,i,k]
    have g := Cubic.full ⟨0,1,0,0⟩ h.pos (by norm_num [Cubic.Valid]) h.span
    convert g using 1
    · exact Weight.congr (fun _ => by simp [Cubic.val])
    simp [Cubic.rest]

theorem second (h₁ : Check w j m z) (i : β w.start w.obs = b) (k : w.span = L) :
        z.cross ≤ 2/(23*b^2) ∧ z.variance ≤ 2/(23^2*b^2) := by
    have g (u : ℝ) (d : 0 < u) : mean (weight b) L (fun x => x^2/u) ≤ 2/(u*b^2) := by
        have e := Cubic.full ⟨0,0,1/u,0⟩ h.pos (by simp [Cubic.Valid,d.le]) h.span
        simp only [Cubic.rest,zero_mul,zero_add,add_zero] at e
        convert e using 1
        · exact Weight.congr (fun _ => by simp only [Cubic.val]; ring)
        ring
    refine ⟨h₁.cross.2.trans ?_,h₁.variance.2.trans ?_⟩
    · rw [upper,density_as_weight,i,k]
      exact le_trans (le_of_eq (Weight.congr (fun _ => by ring))) (g 23 (by norm_num))
    rw [upper,density_as_weight,i,k]
    exact le_trans (le_of_eq (Weight.congr (fun _ => by ring))) (g (23^2) (by norm_num))

end Control

end Decay

end Lateral.Ribbon

namespace Lateral.Ribbon

open Weight

namespace Decay

variable {b s t y x k u v a r L D Y A B C : ℝ} {j : Lane} {w M : Frame} {m : ℝ}
    {z : Moments} {f : ℝ → ℝ}

variable {p : ℝ}

/-! Contribution of the two band normalizers to the crossing equation.
Keep the start velocity separate from the excess part of its coefficient. -/

structure Crossing (D m : ℝ) (v : Frame) (z : Moments) (cost shift : ℝ) : Prop where
    positive : 0 ≤ m
    center : m ≤ 0.006*D
    start : z.meanX ∈ Icc 0 (25*shift*D)
    drift : |z.work+v.span*z.endDensity| ≤ cost*D

def toll (j : Lane) (a p k u : ℝ) :=
    k*(cost₀ j a (8.84/a) p/8.84) + cost₁ j a (8.84/a) p/(a*8.84*23*8.4)
        + u*(a*p/(1-p))/8.4

theorem crossing (i : Check w j m z) (d : 8.4 ≤ D) (g : 7.24 ≤ w.span)
        (l : 0.8 ≤ a) (r : a ≤ β w.start w.obs)
        (h : weight a 7.24 ≤ p) (q : p < 1) (x : |w.obs| ≤ k*D) (e : |M.span| ≤ u)
        (c : 1/(23*a) ≤ 0.006*8.4) (t : 1/a ≤ 25*B*8.4)
        (s : toll j a p k u ≤ A) : Crossing D m M z A B := by
    let b := β w.start w.obs
    have y : 0 < a := by linarith only [l]
    have o : 0 < D := by linarith only [d]
    have j₀ : 0 ≤ u := (abs_nonneg _).trans e
    have k₀ := nonneg_of_mul_nonneg_left ((abs_nonneg _).trans x) o
    have f : Control j 8.84 b w.span a (8.84/a) p := by
        refine ⟨by norm_num,g,by linarith only [l],r,?_,le_rfl,h,q⟩
        rw [div_mul_eq_mul_div,le_div_iff₀ y]
        linarith only [show a ≤ b from r]
    have k₁ := one_div_le_one_div_of_le y r
    have y₁ : 0 ≤ B := by linarith only [t,show 0 < 1/a by positivity]
    refine ⟨i.lower,?_,⟨i.meanX.1,?_⟩,?_⟩
    · have j₁ := (f.center i rfl rfl).trans (one_div_le_one_div_of_le
          (by positivity : 0 < 23*a) (mul_le_mul_of_nonneg_left r (by norm_num)))
      linarith only [j₁,c,d]
    · linarith only [f.meanX i rfl rfl,k₁,t,mul_le_mul_of_nonneg_left d y₁]
    have b₀ := f.prob
    have k₂ := f.pos
    have r₀ := nonneg j
    have a₀ : 0 ≤ cost₀ j a (8.84/a) p := by
        obtain ⟨a,b,c⟩ := r₀
        unfold cost₀
        positivity
    have a₁ : 0 ≤ cost₁ j a (8.84/a) p := by
        obtain ⟨a,b,c⟩ := r₀
        unfold cost₁
        positivity
    have n : |z.work| ≤ |w.obs| *zero j b+one j b/23 :=
        i.work.trans (drive f.wide f.pos)
    have z₀ : 0 ≤ zero j b := by
        obtain ⟨a',b',c'⟩ := r₀
        have : 0 < weight b 7.24 := Real.exp_pos _
        unfold zero
        positivity
    have n₀ := mul_le_mul x ((le_div_iff₀ (by norm_num : (0:ℝ)<8.84)).mpr
        (by linarith only [f.flat_cap] : zero j b*8.84 ≤ cost₀ j a (8.84/a) p))
        z₀ (by positivity)
    have n₁ : one j b/23 ≤ cost₁ j a (8.84/a) p/(a*8.84*23*8.4)*D := by
        have g₀ := (div_le_div_of_nonneg_left a₁ y r)
        have g₁ := (le_div_iff₀ k₂).mpr f.linear_cap
        rw [div_mul_eq_mul_div,le_div_iff₀ (by positivity)]
        have g₂ := (le_div_iff₀ y).mp (g₁.trans g₀)
        linarith only [g₂,mul_le_mul_of_nonneg_left d a₁]
    have n₂ : |M.span*z.endDensity| ≤ u*(a*p/(1-p))/8.4*D := by
        rw [abs_mul,abs_of_nonneg i.density.1]
        have j₁ := mul_le_mul e (i.density.2.trans f.boundary) i.density.1 j₀
        refine j₁.trans ?_
        rw [div_mul_eq_mul_div,le_div_iff₀ (by norm_num)]
        exact mul_le_mul_of_nonneg_left d
            (mul_nonneg j₀ (i.density.1.trans (i.density.2.trans f.boundary)))
    apply (abs_add_le _ _).trans
    unfold toll at s
    linarith only [n,n₀,n₁,n₂,mul_le_mul_of_nonneg_right s o.le]

end Decay

end Lateral.Ribbon

namespace Lateral.Ribbon

namespace Decay

variable {w v : Coord} {i : Bool} {m n x y P : ℝ} {X Y : Moments}

/-! Explicit crossing debits, including the shorter first predecessor.
The coefficient of the free crossing velocity uses the difference of
the means, each of which is nonnegative. -/

theorem crossing_now (a : Domain i w) (b : Rates i v) (j : Check (w.now 0) .here m X) :
        Crossing w.D m (v.now 0) X 0.0098 0.003 := by
    refine crossing (p := 0.00000932) (k := 0.38) j a.lower a.next
        (by norm_num : (0.8:ℝ) ≤ 1.6) ?_ ?_ (by norm_num) ?_ b.length
        (by norm_num) (by norm_num) ?_
    · simp only [β,Coord.now,sub_zero,max_eq_right (neg_nonpos.mpr
          (show 0 ≤ w.c by linarith only [a.angle.1]))]
      linarith only [a.front]
    · rw [weight,neg_mul]
      apply Budget.discount 11 0.584 <;> norm_num
    · simp only [Coord.now,sub_zero,abs_neg,abs_of_nonneg
          (show 0 ≤ w.c by linarith only [a.angle.1])]
      exact a.angle.2
    norm_num [toll,cost₀,cost₁,slope,edge,base]

theorem crossing_past (a : Domain i w) (b : Rates i v)
        (j : Check (w.past 0) (baseLane i) n Y) :
        Crossing w.D n (v.past 0) Y (if i then 0.0142 else 0.0017) 0.006 := by
    have d : 0 ≤ w.D-w.c := by linarith only [a.angle.2,a.lower]
    have k : |(w.past 0).obs| ≤ 1*w.D := by
        simp only [Coord.past,sub_zero,abs_of_nonneg d]
        linarith only [a.angle.1]
    have s : β (w.past 0).start (w.past 0).obs = w.S/25-(w.D-w.c)/23 := by
        simp only [β,Coord.past,sub_zero,max_eq_left d]
    cases i
    · refine crossing (p := 0.000408) j a.lower a.past
          (by norm_num : (0.8:ℝ) ≤ 1.07826) ?_ ?_ (by norm_num) k b.step
          (by norm_num) (by norm_num) ?_
      · rw [s]
        linarith only [a.near,a.others rfl,a.angle.1]
      · rw [weight,neg_mul]
        apply Budget.discount 7 0.8066 <;> norm_num
      norm_num [toll,cost₀,cost₁,slope,edge,base,baseLane]
    refine crossing (p := 0.001541) j a.lower a.past
        (by norm_num : (0.8:ℝ) ≤ 0.89445) ?_ ?_ (by norm_num) k b.step
        (by norm_num) (by norm_num) ?_
    · rw [s]
      linarith only [(a.first rfl).1,(a.first rfl).2,a.angle.1]
    · rw [weight,neg_mul]
      apply Budget.discount 6 0.4758 <;> norm_num
    norm_num [toll,cost₀,cost₁,slope,edge,base,baseLane]

theorem cross_rate (a : Domain i w) (b : Rates i v)
        (j : Check (w.now 0) .here m X) (k : Check (w.past 0) (baseLane i) n Y)
        (e : |P| ≤ (if i then 0.0068 else 1/24)) :
        |(Y.rates (w.past 0) (v.past 0) n).log-(X.rates (w.now 0) (v.now 0) m).log+
            (w.D-w.c)*P-w.T/25*v.T| ≤ (0.089+0.006*|v.c|)*w.D := by
    have g := crossing_now a b j
    have h := crossing_past a b k
    have w₁ : |v.D*n| ≤ 25/24*(0.006*w.D) := by
        rw [abs_mul,abs_of_nonneg h.positive]
        exact mul_le_mul b.speed h.center h.positive (by norm_num)
    have w₂ : |v.c*(m-n)| ≤ |v.c| *(0.006*w.D) := by
        rw [abs_mul]
        apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
        rw [abs_le]
        constructor <;> linarith only [g.center,g.positive,h.center,h.positive]
    have w₃ : |X.meanX*v.T| ≤ 25*0.003*w.D*1 := by
        rw [abs_mul,abs_of_nonneg g.start.1]
        exact mul_le_mul g.start.2 b.main (abs_nonneg _)
            (g.start.1.trans g.start.2)
    have q : 0 ≤ w.S := by linarith only [a.near,a.lower]
    have w₄ : |(w.S+Y.meanX)*v.S| ≤
            25*0.606*w.D*(if i then 0.0022 else 1/24) := by
        rw [abs_mul,abs_of_nonneg (add_nonneg q h.start.1)]
        exact mul_le_mul (by linarith only [a.scale,h.start.2,a.pos.2.1]) b.early
            (abs_nonneg _) (by have := a.pos.1; positivity)
    have w₅ : |(w.D-w.c)*P| ≤ w.D*(if i then 0.0068 else 1/24) := by
        rw [abs_mul,abs_of_nonneg (show 0 ≤ w.D-w.c by linarith only [a.angle.2,a.lower])]
        exact mul_le_mul (by linarith only [a.angle.1]) e (abs_nonneg _) a.pos.1.le
    have w₆ := g.drift
    have w₇ := h.drift
    simp only [Moments.rates,Coord.past,Coord.now,sub_zero] at w₆ w₇ ⊢
    rw [abs_le] at w₁ w₂ w₃ w₄ w₅ w₆ w₇ ⊢
    cases i <;> simp only [Bool.false_eq_true,↓reduceIte] at w₄ w₅ w₇ <;>
        constructor <;> linarith only [a.lower,w₁,w₂,w₃,w₄,w₅,w₆,w₇]

end Decay

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

/-! The crossing equation is used at the endpoints only. The
comparison in the interior keeps the crossing independent of mass. -/

def logRatio (A : Pairing) :=
    Real.log (A.earlier 0).total - Real.log (A.current 0).total

def logRate (A V : Pairing) :=
    (A.earlierRate V 0).log - (A.currentRate V 0).log

def contact (A : Pairing) :=
    logRatio A = A.atPoint.D^2/2-A.atPoint.D*A.atPoint.c

theorem at_crossing (z : Zone j) (h : Flat f) (k : Flat g) (e : EqualLight j f g c) :
        contact ⟨point j c,f,g⟩ := by
    have p := total_pos (w := back j c) (zone_past z) k.cont
    have q := total_pos (w := here j c) (zone_here z) h.cont
    have x := congrArg Real.log e
    rw [Real.log_mul (phi_pos _).ne' p.ne',Real.log_mul (phi_pos _).ne' q.ne',
        phi_exp (j.D-c),phi_exp (-c),Real.log_mul (phi_pos _).ne' (Real.exp_pos _).ne',
        Real.log_mul (phi_pos _).ne' (Real.exp_pos _).ne',Real.log_exp,Real.log_exp] at x
    change Real.log (read ⟨j.S,j.width,j.D-c-0⟩ g).total -
        Real.log (read ⟨j.T,j.length,-c-0⟩ f).total = j.D^2/2-j.D*c
    rw [sub_zero,sub_zero]
    unfold back here at x
    linarith only [x]

theorem Ray.log (h : Ray i A B t) (m : z ∈ Icc 0 t) :
        HasDerivAt (fun y => logRatio (A.slide B t y))
            (logRate (A.slide B t z) (A.step B t)) z :=
    ((h.past 0).log (t := z) (h.fit m).domain.pos.2.1).sub
        ((h.now 0).log (t := z) (h.fit m).domain.pos.2.2)

def CrossCell : Prop :=
    ∀ i w v, Domain i w → Rates i v → ∀ P : ℝ, |P| ≤ (if i then 0.0068 else 1/24) →
        ∀ m n X Y, Range (w.now 0) (v.now 0) .here m X →
        Range (w.past 0) (v.past 0) (baseLane i) n Y →
        |Y.log-X.log+(w.D-w.c)*P-w.T/25*v.T| ≤ (0.089+0.006*|v.c|)*w.D

theorem crossCell : CrossCell := by
    rintro i w v h g P e m n X Y ⟨q,u,rfl⟩ ⟨p,j,rfl⟩
    exact Decay.cross_rate h g u j e

theorem cross_speed (r : CrossCell) (h : Fit i A) (g : Motion i V) {P : ℝ}
        (e : |P| ≤ (if i then 0.0068 else 1/24)) :
        |logRate A V+(A.atPoint.D-A.atPoint.c)*P-A.atPoint.T/25*V.atPoint.T| ≤
            (0.089+0.006*|V.atPoint.c|)*A.atPoint.D :=
    r _ _ _ h.domain g.rates _ e _ _ _ _ (current_range h g 0) (earlier_range h g 0)

def primitive (t x y z : ℝ) := z*(cast t x y z+y)/2

theorem primitive_deriv (t x y z : ℝ) :
        HasDerivAt (primitive t x y) (cast t x y z) z := by
    refine ((((hasDerivAt_id' z).mul ((cast_deriv t x y z).add_const _)).div_const
        2)).congr_deriv ?_
    unfold cast
    ring

def crossPath (A B : Pairing) (t P z : ℝ) :=
    let I := fun k => primitive t (k A.atPoint) (k B.atPoint) z
    logRatio (A.slide B t z)+(I Coord.D-I Coord.c)*P-I Coord.T/25*(A.step B t).atPoint.T

def crossRate (A V : Pairing) (P : ℝ) :=
    logRate A V+(A.atPoint.D-A.atPoint.c)*P-A.atPoint.T/25*V.atPoint.T

theorem Ray.cross (h : Ray i A B t) (m : z ∈ Icc 0 t) (P : ℝ) :
        HasDerivAt (crossPath A B t P)
            (crossRate (A.slide B t z) (A.step B t) P) z :=
    ((h.log m).add (((primitive_deriv _ _ _ _).sub
        (primitive_deriv _ _ _ _)).mul_const _)).sub
            (((primitive_deriv _ _ _ _).div_const _).mul_const _)

/-! Cauchy's mean value theorem with the integrated signal gap.
Its endpoint difference is the arithmetic mean times the chord length. -/

theorem primitive_at (h : 0 < t) (x y : ℝ) : primitive t x y t = t*((x+y)/2) := by
    rw [primitive,cast,Delta,mul_div_cancel₀ _ h.ne',add_sub_cancel,mul_div_assoc]

theorem primitive_zero (t x y : ℝ) : primitive t x y 0 = 0 := by simp [primitive]

theorem Ray.velocity (h : Ray i A B t) (r : CrossCell) {P : ℝ}
        (p : |P| ≤ (if i then 0.0068 else 1/24)) :
        |crossPath A B t P t-crossPath A B t P 0| ≤
        t*((A.atPoint.D+B.atPoint.D)/2)*(0.089+0.006*|(A.step B t).atPoint.c|) := by
    let f := crossPath A B t P
    let f' := fun z => crossRate (A.slide B t z) (A.step B t) P
    let X := A.atPoint.D
    let Y := B.atPoint.D
    have k (x : ℝ) (j : x ∈ Icc 0 t) : HasDerivAt f (f' x) x := h.cross j P
    have u : ContinuousOn f (Icc 0 t) :=
        fun x hx => (k x hx).continuousAt.continuousWithinAt
    have v : Continuous (primitive t X Y) :=
        continuous_iff_continuousAt.mpr fun x => (primitive_deriv t X Y x).continuousAt
    obtain ⟨z,e,w⟩ := exists_ratio_hasDerivAt_eq_ratio_slope f f' h.pos u
        (fun _ a => k _ (Ioo_subset_Icc_self a)) (primitive t X Y) (cast t X Y)
        v.continuousOn (fun x _ => primitive_deriv _ _ _ x)
    rw [primitive_at h.pos,primitive_zero,sub_zero] at w
    have d₁ : 0 < cast t X Y z := (h.fit (Ioo_subset_Icc_self e)).domain.pos.1
    have d₂ : 0 ≤ t*((X+Y)/2) :=
        mul_nonneg h.pos.le (div_nonneg (add_nonneg h.finish.domain.pos.1.le
            h.begin.domain.pos.1.le) (by norm_num))
    have j : |f' z| ≤ (0.089+0.006*|(A.step B t).atPoint.c|)*cast t X Y z :=
        cross_speed r (h.fit (Ioo_subset_Icc_self e)) h.speed p
    apply (mul_le_mul_iff_left₀ d₁).mp
    change |f t-f 0| * _ ≤ t*((X+Y)/2)*_*_
    rw [← abs_of_pos d₁,← abs_mul,← w,abs_mul,abs_of_nonneg d₂,abs_of_pos d₁,
        mul_assoc _ _ (cast t X Y z)]
    exact mul_le_mul_of_nonneg_left j d₂

theorem Ray.angle (h : Ray i A B t) (r : CrossCell) {P U : ℝ}
        (p : |P| ≤ (if i then 0.0068 else 1/24))
        (l : contact A) (m : contact B) (d : (A.step B t).atPoint.D = U-P) :
        let a := A.atPoint
        let b := B.atPoint
        let v := (A.step B t).atPoint
        |(1-(a.c+b.c)/(a.D+b.D))*U-(a.T/25+b.T/25)/(a.D+b.D)*v.T-v.c| ≤
            0.089+0.006*|v.c| := by
    have w := h.velocity r p
    unfold crossPath at w
    simp only [Pairing.end A B h.pos,Pairing.begin,primitive_at h.pos,primitive_zero,
        show logRatio A = _ from l,show logRatio B = _ from m] at w
    let a := A.atPoint
    let b := B.atPoint
    let v := (A.step B t).atPoint
    have g : 0 < a.D+b.D := add_pos h.finish.domain.pos.1 h.begin.domain.pos.1
    have q := h.pos
    have j : 0 < t*((a.D+b.D)/2) := by positivity
    apply (mul_le_mul_iff_right₀ j).mp
    rw [← abs_of_pos j,← abs_mul,abs_of_pos j]
    refine le_trans (le_of_eq (congrArg abs ?_)) w
    rw [show U = (A.step B t).atPoint.D+P by linarith only [d]]
    change 0 < A.atPoint.D+B.atPoint.D at g
    simp only [a,b,Pairing.step,Coord.delta,Delta]
    field_simp
    ring

end Lateral.Ribbon

end

end Witsenhausen.Anchor
