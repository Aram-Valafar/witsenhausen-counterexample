import Discharge.RankMixed
import Discharge.Rough

/-! Uniform rank exclusions for the third, early fourth and late fourth contacts.

The posterior certificate below is adapted from the RankCap checker.
For small displacements we feed its bounds into RankMixed.excludes.
At larger displacements we bound the risk directly by summing squared
shortfalls against the Gaussian distribution.

A proposed upper bound h is tested against (d−h) exp(dy−d²/2).
We bound this signed function on each source interval. Nonnegative
increments between successive bounds let us use conditional tail
probabilities at the smallest possible starting point. -/

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal

namespace Witsenhausen.Anchor.Discharge.ExteriorRank

open Fix RankMixed

noncomputable section

variable {j : Level} {a b a₀ d y h v w t q : ℝ}

private theorem upper_of_score {F : ℝ → ℝ} (i : Integrable F source)
        (test : (∫ x in Ioi a, F x ∂source) ≤ 0)
        (major : ∀ x, a < x → ∀ d, j.accepts a b x d → (d-h)*tilt d y ≤ F x) :
        j.upper a b y h := by
    let f := fun x => phi y * F x
    have int : Integrable f (source.restrict (Ioi a)) := (i.const_mul _).restrict
    have lo : ∫ x in Ioi a, f x ∂source ≤ 0 := by
        unfold f
        rw [integral_const_mul]
        exact mul_nonpos_of_nonneg_of_nonpos (phi_pos _).le test
    have H (x : ℝ) (hx : a < x) (d : ℝ) (hd : j.accepts a b x d) :
            signedWeight y h d ≤ f x := by
        unfold signedWeight f
        rw [phi_tilt, mul_left_comm]
        exact mul_le_mul_of_nonneg_left (major x hx d hd) (phi_pos _).le
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part int, sub_nonpos] at lo
    have s := (ENNReal.toReal_le_toReal int.lintegral_lt_top.ne
        int.neg.lintegral_lt_top.ne).mp lo
    refine le_trans ?_ (s.trans ?_)
    · apply lintegral_mono_ae
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
      exact iSup_le fun d => ENNReal.ofReal_le_ofReal (H x hx d d.property)
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    exact le_iInf fun d => ENNReal.ofReal_le_ofReal (neg_le_neg (H x hx d d.property))

local notation "pdf" => gaussianPDFReal 0 25

private theorem shift_tail (a t : ℝ) : (∫ x in Ioi t, pdf (a+x)) = survival (a+t) := by
    rw [survival, source_real_eq, ← integral_indicator measurableSet_Ioi,
        ← integral_indicator measurableSet_Ioi,
        ← integral_add_left_eq_self ((Ioi (a+t)).indicator pdf) a]
    exact integral_congr_ae (.of_forall fun x => by simp [indicator, add_lt_add_iff_left])

/-- A normalized tail bound propagates to the right by the monotonicity
of the likelihood ratio. This argument works for unbounded final intervals. -/
theorem transfer (ha : a₀ ≤ a) (ht : 0 ≤ t) (hq : q ∈ Icc (0 : ℝ) 1)
        (p : survival (a₀+t) ≤ q * survival a₀) :
        survival (a+t) ≤ q * survival a := by
    let f := fun x u => pdf (x+u) * ((Ioi t).indicator (fun _ => (1:ℝ)) u - q)
    have e (x : ℝ) : f x = fun u =>
            (Ioi t).indicator (fun u => pdf (x+u)) u - pdf (x+u)*q := by
        funext u
        by_cases h : u ∈ Ioi t <;> simp [f,h,mul_sub]
    have i (x : ℝ) : Integrable (fun u => pdf (x+u)) volume :=
        (integrable_gaussianPDFReal 0 25).comp_add_left x
    have k (x : ℝ) : Integrable (f x) volume := by
        rw [e]
        exact ((i x).indicator measurableSet_Ioi).sub ((i x).mul_const q)
    have g (x : ℝ) : ∫ u in Ioi 0, f x u = survival (x+t) - survival x * q := by
        rw [e, integral_sub ((i x).indicator measurableSet_Ioi).restrict
            ((i x).mul_const q).restrict, setIntegral_indicator measurableSet_Ioi,
            Ioi_inter_Ioi, max_eq_right ht, integral_mul_const, shift_tail, shift_tail, add_zero]
    have u : (∫ v in Ioi 0, f a v)*pdf (a₀+t) ≤ (∫ v in Ioi 0, f a₀ v)*pdf (a+t) := by
        rw [← integral_mul_const, ← integral_mul_const]
        refine integral_mono ((k a).restrict.mul_const _) ((k a₀).restrict.mul_const _) fun z =>
            shift_point (y0 := t) ha (fun x => ?_) (fun x => ?_)
        · simp [not_lt.mpr x.le, hq.1]
        · simp [x, hq.2]
    rw [g, g] at u
    have h₀ := gaussianPDFReal_pos 0 25 (a₀+t) (by norm_num)
    have h₁ := gaussianPDFReal_nonneg 0 25 (a+t)
    have h₂ := mul_nonpos_of_nonpos_of_nonneg
        (sub_nonpos.mpr (show survival (a₀+t) ≤ survival a₀ * q by rwa [mul_comm])) h₁
    exact (sub_nonpos.mp (nonpos_of_mul_nonpos_left (u.trans h₂) h₀)).trans_eq (mul_comm _ _)

/- On a bounded interval the larger of the endpoint scores is an
upper bound. For a negative bound use convexity of the reciprocal tilt.
Above h the score is increasing up to 1. -/

private theorem score_increases (hh : 0 ≤ h) (hy : 0 ≤ y)
        (hd : h ≤ d) (hw : d ≤ w) (hu : w ≤ 1) :
        (d-h)*tilt d y ≤ (w-h)*tilt w y := by
    let s := (w-d)*(y-(w+d)/2)
    have a : (w-h)*((w+d)/2-y) ≤ 1 :=
        (mul_le_of_le_one_right (sub_nonneg.mpr (hd.trans hw)) (by linarith)).trans (by linarith)
    have b : d-h ≤ (w-h)*exp s := by
        refine le_trans ?_ (mul_le_mul_of_nonneg_left (add_one_le_exp s)
            (sub_nonneg.mpr (hd.trans hw)))
        unfold s
        linarith only [mul_le_mul_of_nonneg_left a (sub_nonneg.mpr hw)]
    apply (mul_le_mul_of_nonneg_right b (tilt_pos d y).le).trans_eq
    unfold tilt
    rw [mul_assoc, ← exp_add, show s + (d*y-d^2/2) = w*y-w^2/2 by unfold s; ring]

theorem score_bound (hh : 0 ≤ h) (hy : 0 ≤ y) (hd : 0 ≤ d)
        (hw : d ≤ w) (hu : w ≤ 1) (h₀ : -h ≤ v) (h₁ : (w-h)*tilt w y ≤ v) :
        (d-h)*tilt d y ≤ v := by
    rcases le_total 0 v with p|p
    · rcases le_total d h with k|k
      · exact (mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr k) (tilt_pos d _).le).trans p
      exact (score_increases hh hy k hw hu).trans h₁
    rcases (hd.trans hw).eq_or_lt with e|e
    · rwa [show d = w by linarith]
    let r := d/w
    have hr : r ∈ Icc (0 : ℝ) 1 :=
        ⟨div_nonneg hd e.le, (div_le_one e).mpr hw⟩
    have eq : r*w = d := div_mul_cancel₀ _ e.ne'
    have k : -(d*y-d^2/2) ≤ (1-r)*0 + r*(-(w*y-w^2/2)) := by
        linarith only [congrArg (· * y) eq, congrArg (· * w) eq,
            mul_le_mul_of_nonneg_left hw hd]
    have hcvx := convexOn_exp.2 (mem_univ (0:ℝ)) (mem_univ (-(w*y-w^2/2)))
        (sub_nonneg.mpr hr.2) hr.1 (by ring)
    simp only [smul_eq_mul] at hcvx
    rw [tilt, ← le_div_iff₀ (exp_pos _), div_eq_mul_inv, ← exp_neg]
    rw [tilt, ← le_div_iff₀ (exp_pos _), div_eq_mul_inv, ← exp_neg] at h₁
    refine le_trans ?_ (mul_le_mul_of_nonpos_left ((exp_le_exp.mpr k).trans hcvx) p)
    rw [exp_zero]
    linarith only [eq, mul_le_mul_of_nonneg_left h₀ (sub_nonneg.mpr hr.2),
        mul_le_mul_of_nonneg_left h₁ hr.1]

/-- The last source interval has no displacement bound. Any positive v
gives an upper bound by v(d−h) ≤ exp(v(d−h)−1) and square completion. -/
theorem ray_score (hv : 0 < v) (h d y : ℝ) :
        (d-h)*tilt d y ≤ exp ((y+v)^2/2 - h*v - 1) / v := by
    rw [le_div_iff₀ hv, mul_right_comm]
    have e : (d-h)*v ≤ exp ((d-h)*v-1) := by
        simpa only [sub_add_cancel] using add_one_le_exp ((d-h)*v-1)
    apply (mul_le_mul_of_nonneg_right e (tilt_pos d y).le).trans
    rw [tilt, ← exp_add]
    exact exp_le_exp.mpr (by linarith only [sq_nonneg (d-y-v)])

end

/- Add h to every score and use natural numbers. The observation, proposed
bound and the ray parameter have 8, 11 and 13 fractional bits. A finite
displacement bound also has 13 bits. Tilt factors have 40 bits, so scores
have 53 bits. The rounding direction depends on the sign of w−h. -/

def finiteArg (y w : ℕ) : ℤ :=
    Int.subNatNat (524288 * w * y) (8192 * w * w)

def rayArg (y h v : ℕ) : ℤ :=
    Int.subNatNat (8192 * (32*y + v)^2) (65536*h*v + N1)

def bid (y h w : ℕ) : ℕ :=
    if 4*h ≤ w then 4*h*N1 + (w-4*h)*(expUpN (finiteArg y w)).toNat
    else 4*h*N1 - (4*h-w)*(expDnN (finiteArg y w)).toNat

def rayBid (y h v : ℕ) : ℕ :=
    4*h*N1 + cdiv (8192^2 * (expUpN (rayArg y h v)).toNat) v

noncomputable section

def height (w : ℕ) := (w : ℝ) / 8192
def score (u : ℕ) := (u : ℝ) / 2^53
def prob (p : ℕ) := (p : ℝ) / 2^40
def mean (s : ℕ) := (s : ℝ) / 2^93

private theorem cast_sub (m n : ℕ) : (m:ℝ) - n ≤ ((m-n : ℕ) : ℝ) := by
    rcases le_total n m with h|h
    · rw [Nat.cast_sub h]
    exact (sub_nonpos.mpr (by exact_mod_cast h)).trans (by positivity)

private theorem low_exp (x : ℤ) : prob (expDnN x).toNat ≤ exp (val x) := by
    have hx : 0 ≤ expDnN x := by cases x <;> simp [expDnN]
    have e := expDnN_le x
    rw [← Int.toNat_of_nonneg hx] at e
    simpa only [prob, val, Int.cast_natCast] using e

private theorem high_exp (x : ℤ) : exp (val x) ≤ prob (expUpN x).toNat := by
    have hx : 0 ≤ expUpN x := by cases x <;> simp [expUpN]
    have e := le_expUpN x
    rw [← Int.toNat_of_nonneg hx] at e
    simpa only [prob, val, Int.cast_natCast] using e

private theorem finite_tilt (y w : ℕ) :
        tilt (height w) (point y) = exp (val (finiteArg y w)) := by
    unfold tilt height point val finiteArg
    rw [Int.subNatNat_eq_coe]
    push_cast
    congr 1
    ring

private theorem bid_upper (y h w : ℕ) :
        (height w - h/2048)*tilt (height w) (point y) ≤ score (bid y h w) - h/2048 := by
    rw [finite_tilt, bid]
    split_ifs with k
    · have p : 0 ≤ height w - h/2048 := by
          unfold height
          have t : 4*(h : ℝ) ≤ w := by exact_mod_cast k
          linarith
      apply (mul_le_mul_of_nonneg_left (high_exp _) p).trans_eq
      unfold score height prob
      norm_num [N1, Nat.cast_sub k]
      ring
    have p : height w - h/2048 ≤ 0 := by
        unfold height
        have t : (w : ℝ) ≤ 4*h := by exact_mod_cast (le_of_not_ge k)
        linarith
    apply (mul_le_mul_of_nonpos_left (low_exp _) p).trans
    have s := cast_sub (4*h*N1) ((4*h-w)*(expDnN (finiteArg y w)).toNat)
    rw [Nat.cast_mul, Nat.cast_mul (4*h-w), Nat.cast_sub (le_of_not_ge k)] at s
    norm_num [N1] at s
    unfold height prob score N1
    linarith only [s]

private theorem ray_upper (y h v : ℕ) (hv : 0 < v) (d : ℝ) :
        (d-h/2048)*tilt d (point y) + h/2048 ≤ score (rayBid y h v) := by
    have pos : 0 < height v := by unfold height; positivity
    have arg : (point (y : ℤ)+height v)^2/2 - (h:ℝ)/2048 * height v - 1 =
            val (rayArg y h v) := by
        unfold point height val rayArg
        rw [Int.subNatNat_eq_coe]
        norm_num [N1]
        ring
    have k := ray_score pos (h/2048) d (point y)
    rw [arg] at k
    apply (add_le_add_right (k.trans (div_le_div_of_nonneg_right (high_exp _) pos.le)) _).trans
    let n := 8192^2 * (expUpN (rayArg y h v)).toNat
    have bnd : (n:ℝ) / v ≤ (cdiv n v : ℝ) := by
        have ht := le_ediv_up (n:ℤ) (show (0:ℤ) < v by exact_mod_cast hv)
        rw [cdiv_cast _ hv] at ht
        simpa using ht
    unfold n at bnd
    unfold score rayBid prob height
    rw [Nat.cast_add, Nat.cast_mul, Nat.cast_mul]
    rw [div_le_iff₀ (by positivity)] at bnd
    rw [← le_sub_iff_add_le, div_le_iff₀ (by positivity)]
    push_cast at *
    unfold N1
    linarith only [bnd]

end

/-- Each row controls all displacements allowed through its right endpoint.
The conditional probability beyond that endpoint is bounded by mass/2^40. -/
structure Cut where
    edge : ℕ
    width : ℕ
    mass : ℕ

/-- Add only upward changes to the running bound. A downward rounding
fluctuation in a proposed row cannot reduce the price of a later row. -/
def total (y h v : ℕ) : List Cut → ℕ → ℕ → ℕ
    | [], last, q => q * (rayBid y h v - last)
    | c :: cs, last, q =>
        let u := bid y h c.width
        q * (u-last) + total y h v cs u c.mass

noncomputable section

def Cut.Valid (j : Level) (a b : ℝ) (c : Cut) :=
    height c.width ≤ 1 ∧ survival (a + point c.edge) ≤ prob c.mass * survival a ∧
    ∀ x ∈ Ioc a (a+point c.edge), ∀ d, j.accepts a b x d → d ≤ height c.width

theorem cut_valid {c : Cut} (w : c.width ≤ 8192)
        (tail : survival (a + point c.edge) ≤ prob c.mass * survival a)
        (edge : (point c.edge ≤ j.offset ∧ 0 ≤ j.slope ∧
            j.slope * point c.edge ≤ height c.width) ∨
            (a + point c.edge < b ∧ j.height ≤ height c.width)) : c.Valid j a b := by
    refine ⟨(div_le_one (by norm_num : 0 < (8192:ℝ))).mpr (by exact_mod_cast w),
        tail, fun x hx d hd => ?_⟩
    rcases edge with ⟨k,p,s⟩|⟨k,s⟩
    · have z : x-a ≤ point c.edge := by linarith [hx.2]
      exact (hd.2.1 (by linarith)).trans ((mul_le_mul_of_nonneg_left z p).trans s)
    exact (hd.2.2 (hx.2.trans_lt k)).trans s

private def jump (a t : ℝ) (last next : ℕ) :=
    (Ioi (a+t)).indicator (fun _ => score (next-last))

private theorem jump_props {q : ℕ} (last next : ℕ) (ht : 0 ≤ t)
        (mass : survival (a+t) ≤ prob q * survival a) :
        Integrable (jump a t last next) source ∧
        (∀ x, 0 ≤ jump a t last next x) ∧
        (∫ x in Ioi a, jump a t last next x ∂source) ≤ mean (q*(next-last)) * survival a ∧
        ∀ x, a+t < x → score next ≤ score last + jump a t last next x := by
    have pos : 0 ≤ score (next-last) := by unfold score; positivity
    refine ⟨(integrable_const _).indicator measurableSet_Ioi, fun x => ?_, ?_, fun x hx => ?_⟩
    · exact indicator_nonneg (fun _ _ => pos) _
    · unfold jump
      rw [setIntegral_indicator measurableSet_Ioi, Ioi_inter_Ioi, max_eq_right (by linarith),
          setIntegral_const, smul_eq_mul]
      apply (mul_le_mul_of_nonneg_right mass pos).trans_eq
      unfold mean prob score
      push_cast
      ring
    rw [jump, indicator_of_mem (mem_Ioi.mpr hx)]
    unfold score
    linarith only [cast_sub next last]

/-- An integrable majorant for the shifted score on the remaining ray.
The starting mass is always normalized by the original survival at a. -/
private theorem steps (y h v : ℕ) (hv : 0 < v)
        (cs : List Cut) (valid : ∀ c ∈ cs, c.Valid j a b)
        (last q : ℕ) {t : ℝ} (ht : 0 ≤ t)
        (mass : survival (a+t) ≤ prob q * survival a) :
        ∃ f : ℝ → ℝ, Integrable f source ∧ (∀ x, 0 ≤ f x) ∧
            (∫ x in Ioi a, f x ∂source) ≤ mean (total y h v cs last q) * survival a ∧
            ∀ x, a+t < x → ∀ d, j.accepts a b x d →
                (d-h/2048)*tilt d (point y) + h/2048 ≤ score last + f x := by
    induction cs generalizing last q t with
    | nil =>
        obtain ⟨i,n,e,s⟩ := jump_props last (rayBid y h v) ht mass
        exact ⟨_,i,n,e,fun x hx d _ => (ray_upper y h v hv d).trans (s x hx)⟩
    | cons c cs ih =>
        obtain ⟨hw,hm,hc⟩ := valid c (List.mem_cons_self ..)
        let u := bid y h c.width
        obtain ⟨i,n,e,s⟩ := jump_props last u ht mass
        let g := jump a t last u
        obtain ⟨f,i',n',e',s'⟩ := ih (fun k hk => valid k (List.mem_cons_of_mem _ hk))
            u c.mass (by unfold point; positivity) hm
        refine ⟨g+f, i.add i', fun x => add_nonneg (n x) (n' x), ?_, ?_⟩
        · rw [integral_add' i.restrict i'.restrict]
          apply (add_le_add e e').trans_eq
          rw [total]
          unfold mean u
          push_cast
          ring
        intro x hx d hd
        rw [Pi.add_apply, ← add_assoc]
        have k := s x hx
        rcases le_or_gt x (a+point c.edge) with he|he
        · have up := hc x ⟨by linarith,he⟩ d hd
          have hh : 0 ≤ (h:ℝ)/2048 := by positivity
          have p := score_bound hh (by unfold point; positivity) hd.1 up hw
              (show -((h:ℝ)/2048) ≤ score u - h/2048 by
                  have : 0 ≤ score u := by unfold score; positivity
                  linarith) (bid_upper y h c.width)
          exact ((le_sub_iff_add_le.mp p).trans k).trans (le_add_of_nonneg_right (n' x))
        exact (s' x he d hd).trans (add_le_add_right k _)

theorem upper {cs : List Cut} (valid : ∀ c ∈ cs, c.Valid j a b)
        {y h v : ℕ} (hv : 0 < v) (ok : total y h v cs 0 N1 ≤ h*2^82) :
        j.upper a b (point y) ((h : ℝ)/2048) := by
    have mass : survival (a+0) ≤ prob N1 * survival a := by norm_num [prob, N1]
    obtain ⟨f,i,_,e,p⟩ := steps y h v hv cs valid 0 N1 le_rfl mass
    apply upper_of_score (i.sub (integrable_const ((h:ℝ)/2048)))
    · rw [integral_sub' i.restrict (integrable_const _), setIntegral_const, smul_eq_mul]
      apply sub_nonpos.mpr
      apply e.trans
      rw [mul_comm (source.real (Ioi a))]
      apply mul_le_mul_of_nonneg_right _ (survival_pos a).le
      have k : (total y h v cs 0 N1 : ℝ) ≤ (h:ℝ)*2^82 := by exact_mod_cast ok
      unfold mean
      linarith only [k]
    intro x hx d hd
    have u := p x (by simpa) d hd
    simp only [score, Nat.cast_zero, zero_div, zero_add] at u
    exact le_sub_iff_add_le.mpr u

end

/- Standardized source thresholds are integers divided by 1280. Evaluate
the tenth and eleventh Laplace convergents homogeneously. This avoids a
separate expansion of the same polynomial for every tail comparison. -/

def lowerN : List ℕ := [0,2895,0,2640,0,588,0,44,0,1]
def lowerD : List ℕ := [945,0,4725,0,3150,0,630,0,45,0,1]
def upperN : List ℕ := [3840,0,12645,0,6090,0,938,0,54,0,1]
def upperD : List ℕ := [0,10395,0,17325,0,6930,0,990,0,55,0,1]

def scalePoly (x : ℕ) : List ℕ → ℕ
    | [] => 0
    | a :: l => a*1280^(l.length+1) + x * scalePoly x l

def shiftArg (a t : ℕ) : ℤ := -(((2*a*t + t^2)*2^24 / 50 : ℕ) : ℤ)

def tailTest (a t p : ℕ) : Bool :=
    let b := a+t
    let e := (expUpN (shiftArg a t)).toNat
    decide (1280 ≤ a ∧ p ≤ N1 ∧
        e * scalePoly b upperN * scalePoly a lowerD ≤
            p * scalePoly a lowerN * scalePoly b upperD)

noncomputable section

private def evalPoly (c : List ℕ) := pe (c.map Nat.cast)

private theorem eval_scale (x : ℕ) (c : List ℕ) :
        (scalePoly x c : ℝ) = 1280^c.length * evalPoly c (x/1280) := by
    unfold evalPoly
    induction c with
    | nil => simp [scalePoly,pe]
    | cons a l ih =>
        simp only [scalePoly, Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat,
            List.length_cons, List.map_cons, pe, ih, pow_succ]
        ring

private theorem upper_ratio {x : ℝ} (hx : 0 < x) :
        Q x ≤ phi x * evalPoly upperN x / evalPoly upperD x := by
    apply Q_le_ratio (c := 39916800) hx
    · intro y hy
      have : 0 < y := hx.trans_le hy
      norm_num [upperD,pe]
      positivity
    · intro y hy
      have : 0 < y := hx.trans_le hy
      constructor
      · norm_num [upperN,pe]
        positivity
      norm_num [upperN,upperD,pe]
      rw [← sub_nonneg]
      ring_nf
      positivity
    · intro y
      norm_num [upperN,upperD,pe,pd,padd]
      ring
    · norm_num

private theorem lower_ratio {x : ℝ} (hx : 1 ≤ x) :
        phi x * evalPoly lowerN x / evalPoly lowerD x ≤ Q x := by
    have h : 0 < x := by linarith
    apply ratio_le_Q (c := -3628800) h
    · intro y hy
      have : 0 < y := h.trans_le hy
      norm_num [lowerD,pe]
      positivity
    · intro y hy
      have : 0 < y := h.trans_le hy
      constructor
      · norm_num [lowerN,pe]
        positivity
      norm_num [lowerN,lowerD,pe]
      rw [← sub_nonneg]
      ring_nf
      positivity
    · intro y
      norm_num [lowerN,lowerD,pe,pd,padd]
      ring
    · norm_num
    intro y hy
    have z := pe_mono (p := lowerD.map Nat.cast) (by simp)
        (by norm_num : (0:ℝ) ≤ 1) (hx.trans hy)
    apply le_trans _ (pow_le_pow_left₀ _ z 2) <;> norm_num [lowerD,pe]

private theorem shift_exp (i k : ℕ) :
        exp (((i/1280 : ℝ)^2 - (↑(i+k : ℕ) / 1280 : ℝ)^2) / 2)
            ≤ prob (expUpN (shiftArg i k)).toNat := by
    apply le_trans _ (high_exp _)
    apply exp_le_exp.mpr
    have e := Nat.cast_div_le (m := (2*i*k + k^2)*2^24) (n := 50) (α := ℝ)
    unfold val shiftArg
    rw [Int.cast_neg, Int.cast_natCast]
    push_cast at e ⊢
    linarith only [e]

private theorem ratio_bound {x y p e : ℝ} (pos : 1 ≤ x) (hy : 0 < y)
        (hp : 0 ≤ p) (he : exp ((x^2-y^2)/2) ≤ e)
        (price : e * evalPoly upperN y * evalPoly lowerD x ≤
            p * evalPoly lowerN x * evalPoly upperD y) : Q y ≤ p * Q x := by
    have hd : 0 < evalPoly lowerD x := by
        have : 0 < x := by linarith only [pos]
        norm_num [evalPoly,lowerD,pe]
        positivity
    have hg : 0 < evalPoly upperD y := by
        norm_num [evalPoly,upperD,pe]
        positivity
    have hn : 0 ≤ evalPoly upperN y := by
        norm_num [evalPoly,upperN,pe]
        positivity
    apply (upper_ratio hy).trans
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (lower_ratio pos) hp)
    rw [phi_shift y x, ← mul_div_assoc, div_le_div_iff₀ hg hd]
    have charge := (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right he hn) hd.le).trans price
    linarith only [mul_le_mul_of_nonneg_left charge (phi_pos x).le]

private theorem tail_ratio (i k u : ℕ) (ok : tailTest i k u = true) :
        survival (point i + point k) ≤ prob u * survival (point i) := by
    let x := (i:ℝ)/1280
    let y := ((i+k : ℕ):ℝ)/1280
    let e := (expUpN (shiftArg i k)).toNat
    dsimp only [tailTest] at ok
    obtain ⟨hi,_,test⟩ := of_decide_eq_true ok
    have pos : 1 ≤ x := by
        have : (1280:ℝ) ≤ i := by exact_mod_cast hi
        unfold x
        linarith only [this]
    have hy : 0 < y := by
        have : 0 < i := lt_of_lt_of_le (by decide) hi
        exact div_pos (Nat.cast_pos.mpr (Nat.add_pos_left this k)) (by norm_num)
    have price : prob e * evalPoly upperN y * evalPoly lowerD x ≤
            prob u * evalPoly lowerN x * evalPoly upperD y := by
        replace test := (Nat.cast_le (α := ℝ)).mpr test
        simp only [Nat.cast_mul, eval_scale, show upperN.length = 11 from rfl,
            show upperD.length = 12 from rfl, show lowerN.length = 10 from rfl,
            show lowerD.length = 11 from rfl] at test
        unfold x y prob e
        linarith only [test]
    rw [survival_eq, survival_eq, show (point i+point k)/5 = y by
        unfold point y; push_cast; ring,
        show point i/5 = x by unfold point x; push_cast; ring]
    have hp : 0 ≤ prob u := div_nonneg (Nat.cast_nonneg _) (by norm_num)
    exact ratio_bound pos hy hp (shift_exp i k) price

theorem tail_sound {i k u : ℕ} (ok : tailTest i k u = true) (ha : point i ≤ a) :
        survival (a+point k) ≤ prob u * survival a := by
    apply transfer ha (by unfold point; positivity) _ (tail_ratio i k u ok)
    dsimp only [tailTest] at ok
    have h := (of_decide_eq_true ok).2.1
    exact ⟨by unfold prob; positivity, (div_le_one (by positivity : (0:ℝ) < 2^40)).mpr
        (by norm_num [N1] at h; exact_mod_cast h)⟩

end

/-- A profile uses 1/256 for source coordinates and 1/1000 for the
barrier. All three levels have slope at most 0.175. -/
structure Profile where
    origin : ℕ
    offset : ℕ
    barrier : ℕ

def Cut.test (p : Profile) (len : ℕ) (c : Cut) : Bool :=
    tailTest p.origin c.edge c.mass &&
    decide (c.width ≤ 8192 ∧
        ((c.edge ≤ p.offset ∧ 28*c.edge ≤ 5*c.width) ∨
         (c.edge ≤ p.offset + len ∧ 8192*p.barrier ≤ 1000*c.width)))

/-- Observation in 1/256, cap in 1/2048 and ray parameter in 1/8192. -/
structure Entry where
    y : ℕ
    h : ℕ
    v : ℕ

def Entry.test (cs : List Cut) (e : Entry) : Bool :=
    decide (0 < e.v ∧ total e.y e.h e.v cs 0 N1 ≤ e.h*2^82)

structure Table where
    profile : Profile
    length : ℕ
    cuts : List Cut
    entries : List Entry

def Table.test (T : Table) : Bool :=
    T.cuts.all (Cut.test T.profile T.length) && T.entries.all (Entry.test T.cuts)

def lookup (y : ℤ) : List Entry → Option ℕ
    | [] => none
    | e :: es => if y ≤ e.y then some e.h else lookup y es

def Table.cap (T : Table) (y : ℤ) := lookup y T.entries

noncomputable section

def Profile.applies (p : Profile) (j : Level) (a : ℝ) :=
    point p.origin ≤ a ∧ point p.offset ≤ j.offset ∧
    j.slope ∈ Icc (0 : ℝ) 0.175 ∧ j.height ≤ p.barrier/1000

def Table.fits (T : Table) (j : Level) (a b : ℝ) :=
    T.profile.applies j a ∧ a + point (T.profile.offset + T.length : ℕ) < b

private theorem valid_of_test {p : Profile} {len : ℕ} {c : Cut}
        (h : c.test p len = true) (hp : p.applies j a)
        (hb : a + point (p.offset + len : ℕ) < b) : c.Valid j a b := by
    obtain ⟨ht,e⟩ := Bool.and_eq_true _ _ |>.mp h
    obtain ⟨hw,hs⟩ := of_decide_eq_true e
    obtain ⟨hm,ho,⟨hl,hu⟩,hj⟩ := hp
    apply cut_valid hw (tail_sound ht hm)
    rcases hs with ⟨k,s⟩|⟨k,s⟩
    · refine .inl ⟨(point_le (Int.ofNat_le.mpr k)).trans ho, hl, ?_⟩
      apply (mul_le_mul_of_nonneg_right hu (by unfold point; positivity : 0 ≤ point c.edge)).trans
      have n : 28*(c.edge:ℝ) ≤ 5*c.width := by exact_mod_cast s
      unfold point height
      push_cast
      linarith only [n]
    refine .inr ⟨lt_of_le_of_lt (add_le_add_left (point_le (Int.ofNat_le.mpr k)) _) hb, hj.trans ?_⟩
    have n : 8192*(p.barrier:ℝ) ≤ 1000*c.width := by exact_mod_cast s
    unfold height
    linarith only [n]

theorem Table.upper {T : Table} (ok : T.test = true) (hp : T.fits j a b) :
        ∀ e ∈ T.entries, j.upper a b (point e.y) (e.h/2048) := by
    have h : T.cuts.all _ = true ∧ T.entries.all _ = true :=
        (Bool.and_eq_true _ _).mp ok
    have hc := List.all_eq_true.mp h.1
    have he := List.all_eq_true.mp h.2
    intro e hmem
    obtain ⟨hv,ht⟩ := of_decide_eq_true (he e hmem)
    exact ExteriorRank.upper (fun c hc' => valid_of_test (hc c hc') hp.1 hp.2) hv ht

theorem Table.caps {T : Table} (ok : T.test = true) (hp : T.fits j a b) :
        Caps j a b T.cap := by
    intro y
    have h := Table.upper ok hp
    unfold Table.cap
    generalize T.entries = es at h ⊢
    induction es with
    | nil => trivial
    | cons e es ih =>
        rw [lookup]
        split_ifs with he
        · exact ⟨by positivity, point e.y, point_le he, h e (List.mem_cons_self ..)⟩
        exact ih (fun z hz => h z (List.mem_cons_of_mem _ hz))

end

variable {j : Level} {a b d : ℝ}

/- At weight and multiplier zero the integrand is d² − (d−x)².
A cap h on a noise interval therefore saves (d−h)₊². We count only
certified savings. A missing cap, or the end of the histogram, costs
nothing in the lower bound.

Noise bins have width 4/256, starting at −4. Integrating the tangent
of exp about the midpoint, with a debit for the quadratic remainder,
gives a lower mass bound in units of 2⁻⁴⁰. -/

def densityArg (z : ℕ) : ℤ := -(((z : ℤ)-1022)^2 + 4) * 2^23

def weightsOK : ℕ → List ℕ → Bool
    | _, [] => true
    | z, p :: ps =>
        decide (6400000*p ≤ 39894*(expDnN (densityArg z)).toNat) && weightsOK (z+4) ps

noncomputable section

def boundary (z : ℕ) : ℝ := z/256 - 4

private theorem midpoint_mass (m : ℝ) :
        phi 0 * exp (-(m^2 + (1/128)^2)/2) / 64 ≤
            noise.real (Ioc (m-1/128) (m+1/128)) := by
    let A := phi 0 * exp (-(m^2 + (1/128)^2)/2)
    let f := fun x => A * ((1+m^2) - m*x)
    have h : m-1/128 ≤ m+1/128 := by linarith
    have cf : Continuous f := by unfold f; fun_prop
    have cp : Continuous phi := by rw [funext phi_exp]; fun_prop
    have e : ∫ x in m-1/128..m+1/128, f x = A/64 := by
        unfold f
        rw [intervalIntegral.integral_const_mul,
            intervalIntegral.integral_sub intervalIntegrable_const
                ((continuous_const.mul continuous_id').intervalIntegrable _ _),
            intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
            integral_id]
        ring
    rw [noise_real_eq, ← intervalIntegral.integral_of_le h, ← e]
    apply intervalIntegral.integral_mono_on h (cf.intervalIntegrable _ _)
        (cp.intervalIntegrable _ _)
    intro x hx
    have pos : 0 ≤ A := mul_nonneg (phi_pos _).le (exp_pos _).le
    have t : 1+m^2-m*x ≤ exp (m^2-m*x) := by linarith only [add_one_le_exp (m^2-m*x)]
    apply (mul_le_mul_of_nonneg_left t pos).trans
    unfold A
    rw [mul_assoc, ← exp_add, phi_exp x]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    apply exp_le_exp.mpr
    nlinarith only [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hx.2)]

private theorem weight_le {p z : ℕ}
        (h : 6400000*p ≤ 39894*(expDnN (densityArg z)).toNat) :
        prob p ≤ noise.real (Ioc (boundary z) (boundary (z+4))) := by
    let m : ℝ := ((z:ℝ)-1022)/256
    have lo : boundary z = m-1/128 := by unfold boundary m; ring
    have hi : boundary (z+4) = m+1/128 := by unfold boundary m; push_cast; ring
    rw [lo,hi]
    apply le_trans _ (midpoint_mass m)
    have e : val (densityArg z) = -(m^2 + (1/128)^2)/2 := by
        unfold val densityArg m
        push_cast
        ring
    have he := low_exp (densityArg z)
    rw [e] at he
    have c := mul_le_mul (show (0.39894:ℝ) ≤ phi 0 by linarith [phi_zero_gt]) he
        (by unfold prob; positivity) (phi_pos _).le
    replace h := Nat.cast_le (α := ℝ) |>.mpr h
    push_cast at h
    unfold prob at *
    linarith only [c,h]

end

/-- Advance to a cap that covers the entire bin. The cursor only discards
entries, so every subsequent cap is still from the original table. -/
def advance (y : ℕ) : List Entry → List Entry
    | [] => []
    | e :: es => if y ≤ e.y+1024 then e :: es else advance y es

def pay (lo hi : ℕ) : ℕ → List Entry → List ℕ → ℕ
    | _, _, [] => 0
    | z, es, p :: ps =>
        match advance (hi+z+4) es with
        | [] => 0
        | e :: rest => p*(8*lo-e.h)^2 + pay lo hi (z+4) (e :: rest) ps

private theorem advance_spec {y : ℕ} {es : List Entry} {e : Entry} {rest : List Entry}
        (h : advance y es = e :: rest) :
        y ≤ e.y+1024 ∧ ∀ k ∈ e :: rest, k ∈ es := by
    induction es with
    | nil => simp [advance] at h
    | cons x xs ih =>
        rw [advance] at h
        split_ifs at h with h₁
        · cases h
          exact ⟨h₁,fun _ hk => hk⟩
        exact ⟨(ih h).1,fun _ hk => List.mem_cons_of_mem _ ((ih h).2 _ hk)⟩

noncomputable section

def saving (s : ℕ) : ℝ := s / 2^62

private theorem bin_gap {lo hi z : ℕ} {e : Entry}
        (hd : d ∈ Icc (point lo) (point hi)) (hy : hi+z+4 ≤ e.y+1024)
        (hc : j.upper a b (point e.y) (e.h/2048))
        {t : ℝ} (ht : t ≤ boundary (z+4)) :
        let g := ((↑(8*lo-e.h : ℕ) : ℝ)/2048)^2
        g ≤ d^2 ∧ ∀ x, j.allowedValue a b (d+t) x → g ≤ (d-x)^2 := by
    obtain ⟨hl,hr⟩ := hd
    unfold point at hl hr
    unfold boundary at ht
    push_cast at hl hr ht
    have l : (↑(8*lo-e.h : ℕ) : ℝ)/2048 ≤ d := by
        have k : (↑(8*lo-e.h : ℕ) : ℝ) ≤ ↑(8*lo : ℕ) := Nat.cast_le.mpr (Nat.sub_le _ _)
        push_cast at k
        linarith
    refine ⟨pow_le_pow_left₀ (by positivity) l 2, fun x hx => ?_⟩
    rcases le_or_gt e.h (8*lo) with k|k
    · have y : d+t ≤ point e.y := by
          replace hy := Nat.cast_le (α := ℝ) |>.mpr hy
          unfold point
          push_cast at hy ⊢
          linarith
      have cap := hx _ ⟨by positivity, _, y, hc⟩
      apply pow_le_pow_left₀ (by positivity) _ 2
      rw [Nat.cast_sub k]
      push_cast
      linarith
    simp only [Nat.sub_eq_zero_of_le k.le, Nat.cast_zero, zero_div, ne_eq, OfNat.ofNat_ne_zero,
        not_false_eq_true, zero_pow]
    exact sq_nonneg _

private theorem savings {lo hi z : ℕ} {ps : List ℕ} {es : List Entry}
        (hd : d ∈ Icc (point lo) (point hi)) (hw : weightsOK z ps = true)
        (hc : ∀ e ∈ es, j.upper a b (point e.y) (e.h/2048)) :
        ∃ f : ℝ → ℝ, Integrable f noise ∧
            saving (pay lo hi z es ps) ≤ ∫ t, f t ∂noise ∧
            (∀ t ≤ boundary z, f t = 0) ∧
            ∀ t, f t ≤ d^2 ∧ ∀ x, j.allowedValue a b (d+t) x → f t ≤ (d-x)^2 := by
    have empty : ∀ t : ℝ, (0:ℝ) ≤ d^2 ∧ ∀ x, j.allowedValue a b (d+t) x → 0 ≤ (d-x)^2 :=
        fun _ => ⟨sq_nonneg _, fun _ _ => sq_nonneg _⟩
    induction ps generalizing es z with
    | nil =>
        exact ⟨fun _ => 0,integrable_zero _ _ _,by simp [pay,saving],fun _ _ => rfl,empty⟩
    | cons p ps ih =>
        rw [pay]
        cases h : advance (hi+z+4) es with
        | nil =>
            exact ⟨fun _ => 0,integrable_zero _ _ _,by simp [saving],fun _ _ => rfl,empty⟩
        | cons e rest =>
            obtain ⟨hy,sub⟩ := advance_spec h
            obtain ⟨hp,hs⟩ := Bool.and_eq_true _ _ |>.mp hw
            have caps := fun k hk => hc k (sub k hk)
            obtain ⟨f,i,price,vanish,bound⟩ := ih hs caps
            let s := Ioc (boundary z) (boundary (z+4))
            let g := ((↑(8*lo-e.h : ℕ) : ℝ)/2048)^2
            let v := s.indicator (fun _ => g)
            have iv : Integrable v noise := (integrable_const _).indicator measurableSet_Ioc
            refine ⟨v+f,iv.add i,?_,?_,?_⟩
            · rw [integral_add' iv i]
              have w := mul_le_mul_of_nonneg_right (weight_le (of_decide_eq_true hp))
                  (show 0 ≤ g by unfold g; positivity)
              unfold v s
              rw [integral_indicator_const _ measurableSet_Ioc,smul_eq_mul]
              refine le_trans ?_ (add_le_add w price)
              unfold saving prob g
              rw [Nat.cast_add,Nat.cast_mul,Nat.cast_pow]
              exact le_of_eq (by ring)
            · intro t ht
              have ht' : t ≤ boundary (z+4) := by unfold boundary at *; push_cast; linarith
              have hn : t ∉ s := fun h => not_lt.mpr ht h.1
              simp [v,hn,vanish t ht']
            intro t
            by_cases ht : t ∈ s
            · rw [Pi.add_apply, show v t = g from indicator_of_mem ht _,vanish t ht.2,add_zero]
              exact bin_gap hd hy (caps e (List.mem_cons_self ..)) ht.2
            rw [Pi.add_apply, show v t = 0 from indicator_of_notMem ht _,zero_add]
            exact bound t

end

/-- Lower masses for bins covering (−4, 5/2]. -/
private def weights : List ℕ :=
    [2372011,2524376,2685873,2857003,3038296,3230303,3433607,3648814,3876564,4117523,4372393,
     4641905,4926827,5227961,5546147,5882262,6237223,6611990,7007564,7424991,7865363,
     8329819,8819548,9335790,9879837,10453037,11056792,11692564,12361875,13066309,
     13807513,14587201,15407155,16269226,17175339,18127492,19127759,20178293,21281328,
     22439181,23654254,24929035,26266104,27668131,29137880,30678213,32292089,33982567,
     35752811,37606090,39545780,41575365,43698444,45918728,48240044,50666337,53201673,
     55850241,58616351,61504441,64519077,67664953,70946896,74369863,77938947,81659376,
     85536516,89575867,93783073,98163915,102724314,107470335,112408182,117544204,
     122884889,128436872,134206925,140201966,146429052,152895383,159608297,166575270,
     173803916,181301987,189077364,197138063,205492229,214148132,223114168,232398853,
     242010820,251958814,262251692,272898416,283908046,295289740,307052746,319206396,
     331760102,344723347,358105680,371916712,386166102,400863555,416018813,431641644,
     447741838,464329191,481413504,499004567,517112152,535746001,554915817,574631250,
     594901889,615737248,637146755,659139740,681725421,704912889,728711101,753128861,
     778174807,803857399,830184904,857165379,884806658,913116338,942101762,971770004,
     1002127856,1033181807,1064938031,1097402373,1130580326,1164477024,1199097217,
     1234445263,1270525104,1307340258,1344893797,1383188333,1422226002,1462008452,
     1502536819,1543811721,1585833236,1628600893,1672113652,1716369892,1761367400,
     1807103351,1853574301,1900776172,1948704237,1997353114,2046716749,2096788410,
     2147560672,2199025411,2251173796,2303996276,2357482578,2411621695,2466401883,
     2521810657,2577834781,2634460270,2691672385,2749455630,2807793751,2866669739,
     2926065824,2985963486,3046343448,3107185686,3168469433,3230173180,3292274689,
     3354750995,3417578421,3480732580,3544188392,3607920094,3671901251,3736104774,
     3800502930,3865067364,3929769111,3994578615,4059465752,4124399847,4189349694,
     4254283581,4319169315,4383974240,4448665267,4513208899,4577571258,4641718110,
     4705614899,4769226772,4832518610,4895455062,4958000571,5020119412,5081775721,
     5142933531,5203556804,5263609467,5323055447,5381858705,5439983274,5497393293,
     5554053044,5609926989,5664979807,5719176431,5772482082,5824862309,5876283027,
     5926710549,5976111627,6024453486,6071703860,6117831030,6162803857,6206591818,
     6249165040,6290494334,6330551229,6369308004,6406737718,6442814246,6477512305,
     6510807486,6542676279,6573096107,6602045346,6629503354,6655450497,6679868167,
     6702738811,6724045947,6743774185,6761909247,6778437983,6793348387,6806629611,
     6818271980,6828267002,6836607378,6843287014,6848301023,6851645736,6853318706,
     6853318706,6851645736,6848301023,6843287014,6836607378,6828267002,6818271980,
     6806629611,6793348387,6778437983,6761909247,6743774185,6724045947,6702738811,
     6679868167,6655450497,6629503354,6602045346,6573096107,6542676279,6510807486,
     6477512305,6442814246,6406737718,6369308004,6330551229,6290494334,6249165040,
     6206591818,6162803857,6117831030,6071703860,6024453486,5976111627,5926710549,
     5876283027,5824862309,5772482082,5719176431,5664979807,5609926989,5554053044,
     5497393293,5439983274,5381858705,5323055447,5263609467,5203556804,5142933531,
     5081775721,5020119412,4958000571,4895455062,4832518610,4769226772,4705614899,
     4641718110,4577571258,4513208899,4448665267,4383974240,4319169315,4254283581,
     4189349694,4124399847,4059465752,3994578615,3929769111,3865067364,3800502930,
     3736104774,3671901251,3607920094,3544188392,3480732580,3417578421,3354750995,
     3292274689,3230173180,3168469433,3107185686,3046343448,2985963486,2926065824,
     2866669739,2807793751,2749455630,2691672385,2634460270,2577834781,2521810657,
     2466401883,2411621695,2357482578,2303996276,2251173796,2199025411,2147560672,
     2096788410,2046716749,1997353114,1948704237,1900776172,1853574301,1807103351,
     1761367400,1716369892,1672113652,1628600893,1585833236,1543811721,1502536819,
     1462008452,1422226002,1383188333,1344893797,1307340258,1270525104,1234445263,
     1199097217,1164477024,1130580326,1097402373,1064938031,1033181807,1002127856,
     971770004,942101762,913116338,884806658,857165379,830184904,803857399,778174807,
     753128861,728711101,704912889,681725421,659139740,637146755,615737248,594901889,
     574631250,554915817,535746001,517112152,499004567,481413504,464329191,447741838,
     431641644,416018813,400863555,386166102,371916712,358105680,344723347,331760102,
     319206396,307052746]

private theorem weights_ok : weightsOK 0 weights = true := by decide +kernel

/- Displacement endpoints and lengths are in 1/256 units, risks in
hundredths. For r ≤ R the price uses d(2r−d) ≤ R²−(d−R)². The distance
from R to the displacement interval bounds the subtracted square. -/

/-- A saved square has 22 fractional bits and a mass has 40. Clearing
100·256² from the price leaves a factor of 2^(62−16) on its numerator. -/
def payment (es : List Entry) (risk len lo hi : ℕ) : Bool :=
    decide (2^46*(risk*256^2+4*len^2) <
        2^46*4*(max (len-hi) (lo-len))^2 + 100*pay lo hi 0 es weights)

/-- Successive right endpoints cover the displacement interval without gaps. -/
def check (es : List Entry) (risk len stop : ℕ) : ℕ → List ℕ → Bool
    | lo, [] => decide (stop ≤ lo)
    | lo, hi :: ds => payment es risk len lo hi && check es risk len stop hi ds

noncomputable section

variable {risk len stop lo hi : ℕ} {r : ℝ}

private theorem distance_le (hd : d ∈ Icc (point lo) (point hi)) (len : ℕ) :
        (↑(max (len-hi) (lo-len) : ℕ) : ℝ) ≤ |(len:ℝ)-256*d| := by
    obtain ⟨hl,hr⟩ := hd
    unfold point at hl hr
    push_cast at hl hr
    rw [Nat.cast_max]
    apply max_le
    · rcases le_total hi len with k|k
      · rw [Nat.cast_sub k]
        exact le_trans (by linarith) (le_abs_self _)
      rw [Nat.sub_eq_zero_of_le k, Nat.cast_zero]
      exact abs_nonneg _
    rcases le_total len lo with k|k
    · rw [Nat.cast_sub k]
      exact le_trans (by linarith) (neg_le_abs _)
    rw [Nat.sub_eq_zero_of_le k, Nat.cast_zero]
    exact abs_nonneg _

private theorem paid {es : List Entry} (ok : payment es risk len lo hi = true)
        (hd : d ∈ Icc (point lo) (point hi))
        (hr : r ≤ point len) (hρ : j.risk ≤ risk/100) :
        j.risk + d*(2*r-d)/25 < saving (pay lo hi 0 es weights) := by
    have h := Nat.cast_lt (α := ℝ) |>.mpr (of_decide_eq_true ok)
    simp only [Nat.cast_mul, Nat.cast_add, Nat.cast_pow, Nat.cast_ofNat] at h
    have s := pow_le_pow_left₀ (by positivity) (distance_le hd len) 2
    rw [sq_abs] at s
    have pos : 0 ≤ d := le_trans (by unfold point; positivity) hd.1
    unfold point at hr
    push_cast at hr
    unfold saving
    linarith only [h,s,hρ,mul_le_mul_of_nonneg_left hr pos]

private theorem risk_excludes {es : List Entry} (ok : payment es risk len lo hi = true)
        (hd : d ∈ Icc (point lo) (point hi))
        (hr : r ≤ point len) (hρ : j.risk ≤ risk/100)
        (hc : ∀ e ∈ es, j.upper a b (point e.y) (e.h/2048)) :
        j.Excludes a b d r := by
    obtain ⟨f,i,price,_,bound⟩ := savings hd weights_ok hc
    let g := fun t => d^2-f t
    have ig : Integrable g noise := (integrable_const _).sub i
    have nn : 0 ≤ g := fun t => sub_nonneg.mpr (bound t).1
    have eg : ∫ t, g t ∂noise = d^2 - ∫ t, f t ∂noise := by
        unfold g
        rw [integral_sub (integrable_const _) i]
        simp
    refine ⟨0,0,∫ t, g t ∂noise,⟨le_rfl,zero_le_one⟩,le_rfl,integral_nonneg nn,?_,?_⟩
    · rw [ofReal_integral_eq_lintegral_ofReal ig (Filter.Eventually.of_forall nn)]
      apply lintegral_mono
      intro t
      refine iSup_le fun x => ENNReal.ofReal_le_ofReal ?_
      have k := (bound t).2 x x.property
      unfold quad g
      linarith only [k]
    linarith only [eg,price,paid ok hd hr hρ]

private theorem checked {ds : List ℕ} {es : List Entry}
        (ok : check es risk len stop lo ds = true)
        (hd : d ∈ Ioc (point lo) (point stop))
        (hr : r ≤ point len) (hρ : j.risk ≤ risk/100)
        (hc : ∀ e ∈ es, j.upper a b (point e.y) (e.h/2048)) :
        j.Excludes a b d r := by
    induction ds generalizing lo with
    | nil =>
        have e := point_le (Int.ofNat_le.mpr (of_decide_eq_true ok : stop ≤ lo))
        exact False.elim (not_lt.mpr (hd.2.trans e) hd.1)
    | cons hi ds ih =>
        obtain ⟨p,c⟩ := Bool.and_eq_true _ _ |>.mp ok
        rcases le_or_gt d (point hi) with k|k
        · exact risk_excludes p ⟨hd.1.le,k⟩ hr hρ hc
        exact ih c ⟨k,hd.2⟩

/-- A length interval covered for every displacement in (11/8, stop/256].
The profile bounds are uniform in the predecessor and crossing locations. -/
def Covers (p : Profile) (risk lo hi stop : ℕ) :=
    ∀ ⦃j : Level⦄ ⦃a b r d : ℝ⦄, p.applies j a → a + point p.offset + r < b →
        j.risk ≤ risk/100 → r ∈ Icc (point lo) (point hi) →
        d ∈ Ioc (11/8 : ℝ) (point stop) → j.Excludes a b d r

variable {p : Profile}

private theorem cover (T : Table) (ds : List ℕ)
        (ok : T.test = true) (k : check T.entries risk hi stop 352 ds = true) :
        Covers T.profile risk T.length hi stop := by
    intro j a b r d hp hb hρ hr hd
    have fits : T.fits j a b := by
        refine ⟨hp,?_⟩
        have hl := hr.1
        unfold point at *
        push_cast at *
        linarith only [hb,hl]
    have hl : point (352 : ℕ) < d := by norm_num [point]; exact hd.1
    exact checked k ⟨hl,hd.2⟩ hr.2 hρ (Table.upper ok fits)

private theorem Covers.join {mid : ℕ}
        (u : Covers p risk lo mid stop) (v : Covers p risk mid hi stop) :
        Covers p risk lo hi stop := by
    intro j a b r d hp hb hρ hr hd
    rcases le_total r (point mid) with h|h
    · exact u hp hb hρ ⟨hr.1,h⟩ hd
    exact v hp hb hρ ⟨h,hr.2⟩ hd

end

private def thirdProfile : Profile := ⟨2544,640,688⟩
private def earlyProfile : Profile := ⟨3872,672,688⟩
private def lateProfile : Profile := ⟨5712,736,640⟩

/- Short displacements. One profile suffices for both the third and
early fourth contacts, since the latter starts farther out and has a
larger offset. No cap is needed on the shortest source lengths. -/

def Short (cap : ℤ → Option ℕ) (risk len lo hi : ℤ) :=
    ∀ ⦃j : Level⦄ ⦃a b r d : ℝ⦄, Caps j a b cap → j.risk ≤ risk/100 →
        r ≤ point len → d ∈ Icc (point lo) (point hi) → j.Excludes a b d r

private theorem short_span (s : Span) {cap : ℤ → Option ℕ} {risk len : ℤ}
        (ok : s.test cap risk len = true) : Short cap risk len s.l s.r := by
    intro j a b r d
    exact excludes ok

private theorem Short.join {cap : ℤ → Option ℕ} {risk len lo mid hi : ℤ}
        (u : Short cap risk len lo mid) (v : Short cap risk len mid hi) :
        Short cap risk len lo hi := by
    intro j a b r d hc hρ hr hd
    rcases le_total d (point mid) with h|h
    · exact u hc hρ hr ⟨hd.1,h⟩
    exact v hc hρ hr ⟨h,hd.2⟩

private theorem small176 : Short (fun _ => none) 22 608 176 224 :=
    short_span ⟨176,224,256,512⟩ (by decide +kernel)

private theorem small224 : Short (fun _ => none) 22 608 224 288 :=
    short_span ⟨224,288,256,576⟩ (by decide +kernel)

private theorem small288 : Short (fun _ => none) 22 608 288 352 :=
    short_span ⟨288,352,256,640⟩ (by decide +kernel)

private theorem small : Short (fun _ => none) 22 608 176 352 :=
    Short.join small176 (Short.join small224 small288)

private def mediumTable : Table :=
    ⟨thirdProfile, 608,
     [⟨64,359,976069505787⟩,⟨128,717,864447922094⟩,⟨192,1076,763889498317⟩,
      ⟨256,1434,673523426997⟩,⟨320,1792,592519045042⟩,⟨384,2151,520087556974⟩,
      ⟨448,2509,455483202335⟩,⟨512,2868,398003906166⟩,⟨576,3226,346991456276⟩,
      ⟨640,3584,301831254085⟩,⟨1248,5637,71595742339⟩],
     [⟨0,662,9622⟩,⟨32,682,9088⟩,⟨64,703,8583⟩,⟨96,726,8108⟩,⟨128,751,7664⟩,⟨160,779,7251⟩,
      ⟨192,811,6869⟩,⟨224,846,6516⟩,⟨256,887,6193⟩,⟨288,934,5898⟩,⟨320,990,5633⟩,
      ⟨352,1055,5395⟩,⟨384,1134,5187⟩,⟨416,1230,5008⟩,⟨448,1348,4861⟩,⟨480,1504,4759⟩,
      ⟨512,1719,4718⟩,⟨544,1996,4738⟩,⟨576,2466,4961⟩,⟨608,3013,5288⟩,⟨640,3629,5736⟩,
      ⟨672,4303,6322⟩,⟨704,5017,7054⟩,⟨736,5754,7928⟩,⟨768,6499,8933⟩]⟩

private theorem medium_ok : mediumTable.test = true := by decide +kernel

private theorem medium176 : Short mediumTable.cap 22 1060 176 192 :=
    short_span ⟨176,192,256,224⟩ (by decide +kernel)

private theorem medium192 : Short mediumTable.cap 22 1060 192 256 :=
    short_span ⟨192,256,256,224⟩ (by decide +kernel)

private theorem medium256 : Short mediumTable.cap 22 1060 256 352 :=
    short_span ⟨256,352,256,288⟩ (by decide +kernel)

private theorem medium : Short mediumTable.cap 22 1060 176 352 :=
    Short.join medium176 (Short.join medium192 medium256)

private def largeTable : Table :=
    ⟨thirdProfile, 1060,
     [⟨45,252,1011469863899⟩,⟨91,510,927572559397⟩,⟨137,768,849658826330⟩,
      ⟨182,1020,778908229106⟩,⟨228,1277,711858628380⟩,⟨274,1535,649829557680⟩,
      ⟨320,1792,592519045042⟩,⟨365,2044,540740924142⟩,⟨411,2302,491919668767⟩,
      ⟨457,2560,446985235990⟩,⟨502,2812,406542555314⟩,⟨548,3069,368554064369⟩,
      ⟨594,3327,333724103295⟩,⟨640,3584,301831254085⟩,⟨1700,5637,21453582587⟩],
     [⟨0,638,9567⟩,⟨32,654,9027⟩,⟨64,670,8514⟩,⟨96,688,8034⟩,⟨128,706,7581⟩,⟨160,725,7157⟩,
      ⟨192,745,6761⟩,⟨224,767,6395⟩,⟨256,790,6054⟩,⟨288,816,5740⟩,⟨320,844,5450⟩,
      ⟨352,875,5183⟩,⟨384,911,4940⟩,⟨416,953,4719⟩,⟨448,1002,4520⟩,⟨480,1062,4342⟩,
      ⟨512,1135,4186⟩,⟨544,1231,4057⟩,⟨576,1360,3959⟩,⟨608,1543,3904⟩,⟨640,1782,3892⟩,
      ⟨672,2273,4071⟩,⟨704,2898,4381⟩,⟨736,3623,4831⟩,⟨768,4425,5446⟩]⟩

private theorem large_ok : largeTable.test = true := by decide +kernel

private theorem large176 : Short largeTable.cap 22 1408 176 192 :=
    short_span ⟨176,192,256,224⟩ (by decide +kernel)

private theorem large192 : Short largeTable.cap 22 1408 192 256 :=
    short_span ⟨192,256,256,224⟩ (by decide +kernel)

private theorem large256 : Short largeTable.cap 22 1408 256 352 :=
    short_span ⟨256,352,256,224⟩ (by decide +kernel)

private theorem large : Short largeTable.cap 22 1408 176 352 :=
    Short.join large176 (Short.join large192 large256)

private def fourthTable : Table :=
    ⟨lateProfile, 0,
     [⟨46,258,929116783360⟩,⟨92,516,784154554767⟩,⟨138,773,660988110805⟩,
      ⟨184,1031,556475399213⟩,⟨230,1288,467905735460⟩,⟨276,1546,392943929081⟩,
      ⟨322,1804,329581143994⟩,⟨368,2061,276091754591⟩,⟨414,2319,230995529488⟩,
      ⟨460,2576,193024540730⟩,⟨506,2834,161094256087⟩,⟨552,3092,134278327456⟩,
      ⟨598,3349,111786638981⟩,⟨644,3607,92946224831⟩,⟨690,3864,77184708435⟩,
      ⟨736,4122,64015953423⟩],
     [⟨0,398,9027⟩,⟨16,404,8763⟩,⟨32,410,8506⟩,⟨48,416,8256⟩,⟨64,423,8016⟩,⟨80,430,7783⟩,
      ⟨96,438,7559⟩,⟨112,446,7341⟩,⟨128,456,7134⟩,⟨144,465,6932⟩,⟨160,476,6740⟩,
      ⟨176,488,6556⟩,⟨192,501,6379⟩,⟨208,515,6210⟩,⟨224,530,6048⟩,⟨240,547,5894⟩,
      ⟨256,566,5748⟩,⟨272,587,5609⟩,⟨288,610,5477⟩,⟨304,636,5353⟩,⟨320,664,5235⟩,
      ⟨336,696,5125⟩,⟨352,732,5023⟩,⟨368,773,4930⟩,⟨384,818,4842⟩,⟨400,869,4764⟩,
      ⟨416,926,4693⟩,⟨432,991,4631⟩,⟨448,1063,4577⟩,⟨464,1145,4534⟩,⟨480,1239,4502⟩,
      ⟨496,1350,4486⟩,⟨512,1486,4494⟩,⟨528,1652,4529⟩,⟨544,1847,4593⟩,⟨560,2062,4677⟩,
      ⟨576,2298,4785⟩,⟨592,2554,4918⟩,⟨608,2830,5078⟩,⟨624,3124,5268⟩,⟨640,3436,5489⟩,
      ⟨656,3764,5745⟩,⟨672,4107,6038⟩,⟨688,4460,6366⟩,⟨704,4823,6732⟩,⟨720,5193,7136⟩,
      ⟨736,5568,7577⟩,⟨752,5945,8051⟩,⟨768,6323,8558⟩]⟩

private theorem fourth_ok : fourthTable.test = true := by decide +kernel

private theorem fourth163 : Short fourthTable.cap 21 1408 163 176 :=
    short_span ⟨163,176,256,224⟩ (by decide +kernel)

private theorem fourth176 : Short fourthTable.cap 21 1408 176 224 :=
    short_span ⟨176,224,256,224⟩ (by decide +kernel)

private theorem fourth224 : Short fourthTable.cap 21 1408 224 288 :=
    short_span ⟨224,288,256,224⟩ (by decide +kernel)

private theorem fourth288 : Short fourthTable.cap 21 1408 288 352 :=
    short_span ⟨288,352,256,256⟩ (by decide +kernel)

private theorem fourth : Short fourthTable.cap 21 1408 163 352 :=
    Short.join (Short.join fourth163 fourth176) (Short.join fourth224 fourth288)

/- Long displacements. Each level shares its initial cuts. The final
cut is at offset plus the lower length endpoint. The suffix of each
table name records this lower length in ticks of 1/256. A row checks
the cap at every listed observation, then the risk up to each listed
displacement endpoint. Adjacent length intervals share their boundary. -/

private def thirdCuts (edge mass : ℕ) : List Cut :=
    [⟨160,896,812841157420⟩,⟨320,1792,592519045042⟩,⟨480,2688,425895087283⟩,
      ⟨640,3584,301831254085⟩,⟨edge,5637,mass⟩]

private def earlyCuts (edge mass : ℕ) : List Cut :=
    [⟨224,1255,607736606549⟩,⟨448,2509,326430032478⟩,⟨672,3764,170358101478⟩,
      ⟨edge,5637,mass⟩]

private def lateCuts (edge mass : ℕ) : List Cut :=
    [⟨245,1372,442070244144⟩,⟨490,2744,171576230490⟩,⟨736,4122,64015953423⟩,⟨edge,5243,mass⟩]

private def third490Table : Table :=
    ⟨thirdProfile, 490, thirdCuts 1130 96211165312,
     [⟨0,726,9772⟩,⟨128,819,7792⟩,⟨256,970,6315⟩,⟨384,1261,5335⟩,⟨460,1591,5018⟩,
      ⟨496,1856,4993⟩,⟨524,2138,5056⟩,⟨544,2422,5196⟩,⟨560,2670,5336⟩,⟨576,2934,5502⟩,
      ⟨592,3215,5697⟩,⟨604,3436,5863⟩,⟨616,3665,6047⟩,⟨628,3902,6250⟩,⟨640,4144,6469⟩,
      ⟨652,4393,6710⟩,⟨664,4647,6969⟩,⟨676,4905,7248⟩,⟨684,5079,7444⟩,⟨692,5254,7647⟩,
      ⟨700,5431,7861⟩,⟨708,5608,8081⟩,⟨716,5786,8309⟩,⟨724,5964,8543⟩,⟨732,6143,8786⟩,
      ⟨740,6322,9035⟩,⟨748,6502,9293⟩,⟨756,6681,9555⟩,⟨768,6949,9959⟩,⟨780,7216,10373⟩,
      ⟨792,7483,10801⟩,⟨804,7748,11236⟩,⟨816,8013,11684⟩,⟨832,8362,12286⟩,
      ⟨848,8709,12902⟩]⟩

private theorem third490 : Covers thirdProfile 22 490 673 1136 :=
    cover third490Table
        [384,460,600,776,920,1012,1068,1104,1124,1136]
        (by decide +kernel) (by decide +kernel)

private def third673Table : Table :=
    ⟨thirdProfile, 673, thirdCuts 1313 60635884998,
     [⟨0,715,9746⟩,⟨128,792,7741⟩,⟨256,907,6222⟩,⟨384,1112,5162⟩,⟨472,1382,4701⟩,
      ⟨512,1592,4594⟩,⟨540,1803,4581⟩,⟨564,2044,4628⟩,⟨580,2280,4734⟩,⟨596,2537,4866⟩,
      ⟨608,2742,4982⟩,⟨620,2959,5115⟩,⟨632,3186,5265⟩,⟨644,3424,5435⟩,⟨652,3587,5558⟩,
      ⟨660,3754,5690⟩,⟨668,3924,5830⟩,⟨676,4098,5981⟩,⟨684,4275,6141⟩,⟨692,4455,6310⟩,
      ⟨700,4637,6489⟩,⟨708,4820,6676⟩,⟨716,5006,6874⟩,⟨724,5193,7081⟩,⟨732,5381,7297⟩,
      ⟨740,5571,7524⟩,⟨748,5761,7758⟩,⟨756,5951,8000⟩,⟨764,6141,8250⟩,⟨772,6332,8510⟩,
      ⟨780,6522,8775⟩,⟨788,6712,9049⟩,⟨796,6902,9329⟩,⟨804,7091,9615⟩,⟨812,7280,9909⟩,
      ⟨820,7467,10204⟩,⟨832,7747,10660⟩,⟨844,8025,11125⟩,⟨856,8301,11598⟩,
      ⟨872,8666,12242⟩]⟩

private theorem third673 : Covers thirdProfile 22 673 781 1136 :=
    cover third673Table
        [397,504,684,868,992,1064,1100,1120,1132,1136]
        (by decide +kernel) (by decide +kernel)

private def third781Table : Table :=
    ⟨thirdProfile, 781, thirdCuts 1421 45765042090,
     [⟨0,711,9737⟩,⟨128,781,7720⟩,⟨256,880,6183⟩,⟨384,1050,5092⟩,⟨484,1306,4535⟩,
      ⟨524,1485,4405⟩,⟨552,1667,4368⟩,⟨576,1862,4371⟩,⟨592,2059,4432⟩,⟨604,2244,4514⟩,
      ⟨616,2441,4610⟩,⟨628,2650,4720⟩,⟨640,2872,4849⟩,⟨648,3026,4943⟩,⟨656,3185,5046⟩,
      ⟨664,3349,5158⟩,⟨672,3517,5278⟩,⟨680,3690,5408⟩,⟨688,3867,5548⟩,⟨696,4047,5697⟩,
      ⟨704,4230,5855⟩,⟨712,4417,6024⟩,⟨720,4606,6203⟩,⟨728,4797,6392⟩,⟨736,4990,6591⟩,
      ⟨744,5184,6799⟩,⟨752,5380,7018⟩,⟨760,5577,7248⟩,⟨768,5774,7485⟩,⟨776,5972,7734⟩,
      ⟨784,6169,7989⟩,⟨792,6367,8254⟩,⟨800,6564,8527⟩,⟨808,6761,8808⟩,⟨816,6957,9095⟩,
      ⟨824,7153,9390⟩,⟨832,7347,9690⟩,⟨840,7541,9997⟩,⟨848,7733,10307⟩,⟨860,8020,10783⟩,
      ⟨872,8305,11270⟩,⟨888,8680,11929⟩,⟨904,9050,12599⟩]⟩

private theorem third781 : Covers thirdProfile 22 781 857 1136 :=
    cover third781Table
        [400,513,700,888,1008,1072,1108,1124,1132,1136]
        (by decide +kernel) (by decide +kernel)

private def third857Table : Table :=
    ⟨thirdProfile, 857, thirdCuts 1497 37395257876,
     [⟨0,708,9729⟩,⟨128,775,7709⟩,⟨256,866,6162⟩,⟨384,1014,5052⟩,⟨488,1245,4449⟩,
      ⟨532,1418,4290⟩,⟨560,1579,4237⟩,⟨584,1759,4226⟩,⟨600,1901,4238⟩,⟨612,2080,4309⟩,
      ⟨624,2272,4394⟩,⟨636,2477,4493⟩,⟨648,2695,4608⟩,⟨656,2848,4695⟩,⟨664,3006,4789⟩,
      ⟨672,3169,4891⟩,⟨680,3337,5003⟩,⟨688,3510,5123⟩,⟨696,3688,5254⟩,⟨704,3870,5394⟩,
      ⟨712,4055,5543⟩,⟨720,4244,5703⟩,⟨728,4436,5874⟩,⟨736,4631,6055⟩,⟨744,4828,6247⟩,
      ⟨752,5026,6448⟩,⟨760,5227,6662⟩,⟨768,5428,6884⟩,⟨776,5630,7117⟩,⟨784,5833,7361⟩,
      ⟨792,6036,7614⟩,⟨800,6239,7876⟩,⟨808,6441,8146⟩,⟨816,6643,8425⟩,⟨824,6845,8714⟩,
      ⟨832,7046,9009⟩,⟨840,7245,9309⟩,⟨848,7444,9618⟩,⟨856,7642,9932⟩,⟨864,7838,10251⟩,
      ⟨876,8130,10738⟩,⟨888,8419,11234⟩,⟨904,8801,11910⟩]⟩

private theorem third857 : Covers thirdProfile 22 857 915 1136 :=
    cover third857Table
        [400,516,708,896,1016,1080,1112,1128,1132,1136]
        (by decide +kernel) (by decide +kernel)

private def third915Table : Table :=
    ⟨thirdProfile, 915, thirdCuts 1555 31982488745,
     [⟨0,707,9727⟩,⟨128,771,7702⟩,⟨256,856,6148⟩,⟨384,991,5027⟩,⟨496,1219,4368⟩,
      ⟨540,1381,4205⟩,⟨568,1530,4143⟩,⟨592,1701,4126⟩,⟨608,1832,4128⟩,⟨624,2048,4200⟩,
      ⟨636,2242,4283⟩,⟨648,2449,4380⟩,⟨656,2596,4455⟩,⟨664,2748,4537⟩,⟨672,2906,4626⟩,
      ⟨680,3069,4723⟩,⟨688,3238,4830⟩,⟨696,3412,4946⟩,⟨704,3591,5071⟩,⟨712,3775,5206⟩,
      ⟨720,3962,5351⟩,⟨728,4154,5507⟩,⟨736,4348,5672⟩,⟨744,4546,5849⟩,⟨752,4746,6037⟩,
      ⟨760,4949,6237⟩,⟨768,5152,6445⟩,⟨776,5358,6667⟩,⟨784,5564,6897⟩,⟨792,5771,7140⟩,
      ⟨800,5978,7391⟩,⟨808,6185,7653⟩,⟨816,6391,7923⟩,⟨824,6598,8204⟩,⟨832,6803,8491⟩,
      ⟨840,7008,8788⟩,⟨848,7211,9090⟩,⟨856,7414,9402⟩,⟨864,7615,9718⟩,⟨872,7815,10040⟩,
      ⟨880,8014,10368⟩,⟨892,8309,10867⟩,⟨904,8601,11375⟩,⟨920,8985,12063⟩]⟩

private theorem third915 : Covers thirdProfile 22 915 962 1136 :=
    cover third915Table
        [400,516,709,900,1020,1084,1112,1128,1132,1136]
        (by decide +kernel) (by decide +kernel)

private def third962Table : Table :=
    ⟨thirdProfile, 962, thirdCuts 1602 28136792900,
     [⟨0,706,9725⟩,⟨128,768,7696⟩,⟨256,849,6138⟩,⟨384,975,5009⟩,⟨500,1192,4316⟩,
      ⟨544,1343,4147⟩,⟨576,1503,4070⟩,⟨596,1638,4050⟩,⟨612,1762,4047⟩,⟨628,1933,4081⟩,
      ⟨640,2122,4156⟩,⟨652,2325,4245⟩,⟨660,2469,4314⟩,⟨668,2618,4388⟩,⟨676,2774,4472⟩,
      ⟨684,2936,4563⟩,⟨692,3104,4663⟩,⟨700,3277,4772⟩,⟨708,3455,4889⟩,⟨716,3638,5017⟩,
      ⟨724,3826,5155⟩,⟨732,4018,5303⟩,⟨740,4214,5462⟩,⟨748,4413,5632⟩,⟨756,4615,5813⟩,
      ⟨764,4819,6004⟩,⟨772,5026,6209⟩,⟨780,5234,6423⟩,⟨788,5443,6649⟩,⟨796,5653,6886⟩,
      ⟨804,5863,7133⟩,⟨812,6074,7391⟩,⟨820,6284,7659⟩,⟨828,6494,7936⟩,⟨836,6703,8222⟩,
      ⟨844,6911,8516⟩,⟨852,7118,8818⟩,⟨860,7324,9128⟩,⟨868,7529,9445⟩,⟨876,7732,9767⟩,
      ⟨884,7934,10095⟩,⟨896,8234,10597⟩,⟨908,8531,11109⟩,⟨924,8921,11802⟩]⟩

private theorem third962 : Covers thirdProfile 22 962 1004 1136 :=
    cover third962Table
        [396,505,696,892,1020,1084,1112,1128,1132,1136]
        (by decide +kernel) (by decide +kernel)

private def third1004Table : Table :=
    ⟨thirdProfile, 1004, thirdCuts 1644 25066397073,
     [⟨0,705,9722⟩,⟨128,766,7692⟩,⟨256,844,6131⟩,⟨384,962,4995⟩,⟨504,1172,4271⟩,
      ⟨548,1312,4096⟩,⟨576,1440,4020⟩,⟨600,1588,3986⟩,⟨616,1706,3979⟩,⟨632,1840,3983⟩,
      ⟨644,2024,4052⟩,⟨652,2155,4105⟩,⟨660,2293,4165⟩,⟨668,2437,4231⟩,⟨676,2588,4306⟩,
      ⟨684,2745,4387⟩,⟨692,2908,4477⟩,⟨700,3077,4575⟩,⟨708,3252,4683⟩,⟨716,3433,4800⟩,
      ⟨724,3618,4926⟩,⟨732,3808,5063⟩,⟨740,4003,5211⟩,⟨748,4202,5370⟩,⟨756,4404,5539⟩,
      ⟨764,4609,5720⟩,⟨772,4816,5912⟩,⟨780,5025,6115⟩,⟨788,5237,6331⟩,⟨796,5449,6558⟩,
      ⟨804,5662,6795⟩,⟨812,5875,7044⟩,⟨820,6089,7304⟩,⟨828,6302,7573⟩,⟨836,6515,7853⟩,
      ⟨844,6727,8142⟩,⟨852,6938,8440⟩,⟨860,7148,8746⟩,⟨868,7356,9057⟩,⟨876,7563,9377⟩,
      ⟨884,7769,9704⟩,⟨892,7973,10035⟩,⟨904,8277,10544⟩,⟨916,8576,11060⟩,
      ⟨932,8970,11762⟩]⟩

private theorem third1004 : Covers thirdProfile 22 1004 1043 1136 :=
    cover third1004Table
        [396,504,696,892,1020,1084,1112,1128,1132,1136]
        (by decide +kernel) (by decide +kernel)

private def third1043Table : Table :=
    ⟨thirdProfile, 1043, thirdCuts 1683 22495791408,
     [⟨0,704,9720⟩,⟨128,764,7688⟩,⟨256,840,6125⟩,⟨384,951,4983⟩,⟨512,1165,4211⟩,
      ⟨556,1302,4037⟩,⟨584,1428,3962⟩,⟨608,1573,3927⟩,⟨624,1689,3918⟩,⟨640,1819,3919⟩,
      ⟨652,2002,3985⟩,⟨660,2134,4037⟩,⟨668,2273,4097⟩,⟨676,2418,4162⟩,⟨684,2570,4236⟩,
      ⟨692,2729,4317⟩,⟨700,2894,4406⟩,⟨708,3065,4504⟩,⟨716,3242,4611⟩,⟨724,3425,4727⟩,
      ⟨732,3613,4854⟩,⟨740,3806,4991⟩,⟨748,4003,5138⟩,⟨756,4204,5296⟩,⟨764,4409,5466⟩,
      ⟨772,4617,5647⟩,⟨780,4828,5841⟩,⟨788,5040,6045⟩,⟨796,5254,6262⟩,⟨804,5470,6491⟩,
      ⟨812,5686,6731⟩,⟨820,5902,6981⟩,⟨828,6119,7244⟩,⟨836,6335,7516⟩,⟨844,6550,7798⟩,
      ⟨852,6765,8091⟩,⟨860,6978,8390⟩,⟨868,7190,8699⟩,⟨876,7401,9016⟩,⟨884,7611,9341⟩,
      ⟨892,7818,9669⟩,⟨900,8025,10007⟩,⟨912,8331,10519⟩,⟨924,8633,11042⟩,
      ⟨940,9030,11751⟩]⟩

private theorem third1043 : Covers thirdProfile 22 1043 1080 1136 :=
    cover third1043Table
        [392,492,676,876,1012,1080,1112,1128,1132,1136]
        (by decide +kernel) (by decide +kernel)

private def third1080Table : Table :=
    ⟨thirdProfile, 1080, thirdCuts 1720 20284802335,
     [⟨0,703,9718⟩,⟨128,762,7685⟩,⟨256,836,6119⟩,⟨384,942,4973⟩,⟨512,1140,4191⟩,
      ⟨556,1265,4009⟩,⟨588,1398,3915⟩,⟨612,1535,3875⟩,⟨628,1647,3863⟩,⟨644,1772,3861⟩,
      ⟨656,1924,3902⟩,⟨664,2054,3951⟩,⟨672,2190,4006⟩,⟨680,2334,4069⟩,⟨688,2484,4138⟩,
      ⟨696,2641,4215⟩,⟨704,2805,4300⟩,⟨712,2975,4393⟩,⟨720,3151,4495⟩,⟨728,3334,4607⟩,
      ⟨736,3522,4728⟩,⟨744,3715,4860⟩,⟨752,3913,5003⟩,⟨760,4115,5156⟩,⟨768,4321,5321⟩,
      ⟨776,4531,5498⟩,⟨784,4743,5686⟩,⟨792,4958,5887⟩,⟨800,5174,6099⟩,⟨808,5392,6324⟩,
      ⟨816,5610,6559⟩,⟨824,5830,6809⟩,⟨832,6049,7067⟩,⟨840,6268,7338⟩,⟨848,6486,7618⟩,
      ⟨856,6704,7909⟩,⟨864,6920,8208⟩,⟨872,7135,8516⟩,⟨880,7349,8833⟩,⟨888,7561,9157⟩,
      ⟨896,7772,9489⟩,⟨904,7981,9826⟩,⟨912,8188,10168⟩,⟨924,8495,10690⟩,⟨940,8898,11399⟩]⟩

private theorem third1080 : Covers thirdProfile 22 1080 1118 1136 :=
    cover third1080Table
        [388,481,660,864,1004,1076,1112,1128,1132,1136]
        (by decide +kernel) (by decide +kernel)

private def third1118Table : Table :=
    ⟨thirdProfile, 1118, thirdCuts 1758 18225157680,
     [⟨0,703,9718⟩,⟨128,761,7683⟩,⟨256,832,6113⟩,⟨384,933,4964⟩,⟨512,1117,4171⟩,
      ⟨560,1244,3968⟩,⟨592,1369,3871⟩,⟨616,1497,3824⟩,⟨632,1604,3809⟩,⟨648,1724,3804⟩,
      ⟨664,1906,3842⟩,⟨672,2036,3890⟩,⟨680,2174,3945⟩,⟨688,2319,4007⟩,⟨696,2470,4075⟩,
      ⟨704,2629,4152⟩,⟨712,2794,4236⟩,⟨720,2967,4329⟩,⟨728,3145,4431⟩,⟨736,3330,4542⟩,
      ⟨744,3520,4663⟩,⟨752,3716,4795⟩,⟨760,3917,4938⟩,⟨768,4122,5092⟩,⟨776,4331,5257⟩,
      ⟨784,4544,5435⟩,⟨792,4759,5624⟩,⟨800,4977,5826⟩,⟨808,5196,6040⟩,⟨816,5417,6266⟩,
      ⟨824,5639,6505⟩,⟨832,5861,6755⟩,⟨840,6083,7016⟩,⟨848,6305,7290⟩,⟨856,6526,7573⟩,
      ⟨864,6746,7867⟩,⟨872,6965,8170⟩,⟨880,7182,8481⟩,⟨888,7398,8801⟩,⟨896,7613,9130⟩,
      ⟨904,7825,9463⟩,⟨912,8036,9805⟩,⟨920,8245,10151⟩,⟨932,8555,10680⟩,⟨948,8961,11397⟩]⟩

private theorem third1118 : Covers thirdProfile 22 1118 1158 1136 :=
    cover third1118Table
        [385,472,644,850,996,1072,1108,1124,1132,1136]
        (by decide +kernel) (by decide +kernel)

private def third1158Table : Table :=
    ⟨thirdProfile, 1158, thirdCuts 1798 16268065015,
     [⟨0,702,9715⟩,⟨128,760,7681⟩,⟨256,829,6109⟩,⟨384,924,4954⟩,⟨512,1096,4154⟩,
      ⟨560,1210,3942⟩,⟨592,1322,3836⟩,⟨616,1437,3782⟩,⟨636,1560,3756⟩,⟨652,1675,3747⟩,
      ⟨668,1818,3757⟩,⟨676,1945,3801⟩,⟨684,2080,3852⟩,⟨692,2221,3909⟩,⟨700,2371,3973⟩,
      ⟨708,2527,4045⟩,⟨716,2690,4123⟩,⟨724,2861,4211⟩,⟨732,3038,4308⟩,⟨740,3222,4413⟩,
      ⟨748,3412,4529⟩,⟨756,3607,4654⟩,⟨764,3808,4791⟩,⟨772,4014,4939⟩,⟨780,4224,5098⟩,
      ⟨788,4438,5270⟩,⟨796,4655,5454⟩,⟨804,4875,5650⟩,⟨812,5097,5859⟩,⟨820,5320,6079⟩,
      ⟨828,5545,6313⟩,⟨836,5770,6559⟩,⟨844,5995,6817⟩,⟨852,6220,7086⟩,⟨860,6444,7366⟩,
      ⟨868,6668,7659⟩,⟨876,6890,7959⟩,⟨884,7111,8270⟩,⟨892,7330,8589⟩,⟨900,7548,8918⟩,
      ⟨908,7764,9253⟩,⟨916,7977,9592⟩,⟨924,8189,9940⟩,⟨936,8503,10470⟩,⟨948,8813,11011⟩]⟩

private theorem third1158 : Covers thirdProfile 22 1158 1202 1136 :=
    cover third1158Table
        [382,461,626,832,988,1072,1108,1124,1132,1136]
        (by decide +kernel) (by decide +kernel)

private def third1202Table : Table :=
    ⟨thirdProfile, 1202, thirdCuts 1842 14341886090,
     [⟨0,702,9715⟩,⟨128,758,7677⟩,⟨256,825,6103⟩,⟨384,916,4946⟩,⟨512,1074,4136⟩,
      ⟨564,1188,3902⟩,⟨596,1292,3792⟩,⟨620,1398,3732⟩,⟨640,1512,3701⟩,⟨656,1621,3688⟩,
      ⟨672,1743,3684⟩,⟨684,1904,3728⟩,⟨692,2039,3777⟩,⟨700,2180,3832⟩,⟨708,2330,3895⟩,
      ⟨716,2487,3964⟩,⟨724,2651,4041⟩,⟨732,2822,4127⟩,⟨740,3001,4221⟩,⟨748,3186,4325⟩,
      ⟨756,3378,4439⟩,⟨764,3576,4563⟩,⟨772,3779,4698⟩,⟨780,3987,4843⟩,⟨788,4200,5002⟩,
      ⟨796,4417,5172⟩,⟨804,4637,5354⟩,⟨812,4860,5549⟩,⟨820,5086,5758⟩,⟨828,5312,5978⟩,
      ⟨836,5540,6212⟩,⟨844,5769,6459⟩,⟨852,5998,6718⟩,⟨860,6226,6988⟩,⟨868,6454,7270⟩,
      ⟨876,6680,7562⟩,⟨884,6906,7867⟩,⟨892,7130,8180⟩,⟨900,7352,8502⟩,⟨908,7573,8833⟩,
      ⟨916,7791,9170⟩,⟨924,8008,9516⟩,⟨932,8222,9866⟩,⟨944,8540,10403⟩,⟨960,8956,11132⟩]⟩

private theorem third1202 : Covers thirdProfile 22 1202 1252 1136 :=
    cover third1202Table
        [376,443,592,800,968,1060,1104,1124,1132,1136]
        (by decide +kernel) (by decide +kernel)

private def third1252Table : Table :=
    ⟨thirdProfile, 1252, thirdCuts 1892 12411581618,
     [⟨0,701,9713⟩,⟨128,757,7675⟩,⟨256,822,6099⟩,⟨384,908,4937⟩,⟨512,1052,4118⟩,
      ⟨568,1164,3861⟩,⟨600,1260,3748⟩,⟨624,1356,3682⟩,⟨644,1458,3643⟩,⟨660,1560,3626⟩,
      ⟨676,1674,3617⟩,⟨688,1776,3621⟩,⟨696,1906,3665⟩,⟨704,2043,3714⟩,⟨712,2187,3769⟩,
      ⟨720,2340,3832⟩,⟨728,2500,3902⟩,⟨736,2668,3980⟩,⟨744,2843,4067⟩,⟨752,3025,4162⟩,
      ⟨760,3215,4267⟩,⟨768,3411,4382⟩,⟨776,3613,4508⟩,⟨784,3821,4645⟩,⟨792,4034,4793⟩,
      ⟨800,4252,4954⟩,⟨808,4474,5128⟩,⟨816,4699,5314⟩,⟨824,4926,5512⟩,⟨832,5156,5724⟩,
      ⟨840,5387,5949⟩,⟨848,5619,6187⟩,⟨856,5852,6439⟩,⟨864,6085,6703⟩,⟨872,6317,6979⟩,
      ⟨880,6548,7267⟩,⟨888,6778,7566⟩,⟨896,7007,7876⟩,⟨904,7233,8194⟩,⟨912,7458,8522⟩,
      ⟨920,7681,8859⟩,⟨928,7902,9204⟩,⟨936,8121,9555⟩,⟨944,8337,9911⟩,⟨956,8658,10457⟩,
      ⟨972,9077,11197⟩]⟩

private theorem third1252 : Covers thirdProfile 22 1252 1312 1136 :=
    cover third1252Table
        [372,426,554,756,940,1048,1100,1120,1130,1136]
        (by decide +kernel) (by decide +kernel)

private def third1312Table : Table :=
    ⟨thirdProfile, 1312, thirdCuts 1952 10415206448,
     [⟨0,700,9711⟩,⟨128,755,7672⟩,⟨256,819,6095⟩,⟨384,899,4927⟩,⟨512,1030,4101⟩,
      ⟨572,1136,3818⟩,⟨604,1221,3699⟩,⟨628,1306,3628⟩,⟨648,1396,3582⟩,⟨664,1487,3559⟩,
      ⟨680,1592,3544⟩,⟨692,1679,3538⟩,⟨704,1802,3555⟩,⟨712,1936,3600⟩,⟨720,2078,3651⟩,
      ⟨728,2227,3708⟩,⟨736,2385,3773⟩,⟨744,2551,3846⟩,⟨752,2725,3927⟩,⟨760,2906,4016⟩,
      ⟨768,3095,4114⟩,⟨776,3291,4223⟩,⟨784,3494,4342⟩,⟨792,3703,4473⟩,⟨800,3918,4615⟩,
      ⟨808,4137,4768⟩,⟨816,4362,4935⟩,⟨824,4590,5114⟩,⟨832,4821,5307⟩,⟨840,5055,5513⟩,
      ⟨848,5290,5732⟩,⟨856,5527,5965⟩,⟨864,5764,6212⟩,⟨872,6002,6472⟩,⟨880,6239,6745⟩,
      ⟨888,6475,7030⟩,⟨896,6711,7329⟩,⟨904,6944,7636⟩,⟨912,7176,7956⟩,⟨920,7406,8285⟩,
      ⟨928,7634,8623⟩,⟨936,7859,8968⟩,⟨944,8082,9320⟩,⟨952,8303,9680⟩,⟨964,8630,10231⟩,
      ⟨980,9057,10980⟩]⟩

private theorem third1312 : Covers thirdProfile 22 1312 1388 1136 :=
    cover third1312Table
        [363,393,472,636,842,992,1072,1108,1124,1132,1136]
        (by decide +kernel) (by decide +kernel)

private def third1388Table : Table :=
    ⟨thirdProfile, 1388, thirdCuts 2028 8315858224,
     [⟨0,700,9711⟩,⟨128,754,7670⟩,⟨256,815,6089⟩,⟨384,890,4918⟩,⟨512,1006,4082⟩,
      ⟨576,1104,3773⟩,⟨612,1187,3633⟩,⟨636,1261,3557⟩,⟨656,1343,3508⟩,⟨672,1421,3478⟩,
      ⟨688,1516,3458⟩,⟨704,1625,3446⟩,⟨716,1716,3443⟩,⟨724,1834,3476⟩,⟨732,1974,3523⟩,
      ⟨740,2121,3575⟩,⟨748,2277,3635⟩,⟨756,2442,3702⟩,⟨764,2615,3777⟩,⟨772,2796,3861⟩,
      ⟨780,2986,3954⟩,⟨788,3183,4057⟩,⟨796,3387,4170⟩,⟨804,3599,4295⟩,⟨812,3816,4430⟩,
      ⟨816,3927,4502⟩,⟨820,4039,4577⟩,⟨824,4153,4656⟩,⟨828,4268,4738⟩,⟨832,4384,4824⟩,
      ⟨836,4500,4912⟩,⟨840,4618,5004⟩,⟨844,4737,5100⟩,⟨848,4856,5198⟩,⟨852,4976,5301⟩,
      ⟨856,5096,5406⟩,⟨860,5217,5515⟩,⟨864,5338,5628⟩,⟨872,5582,5865⟩,⟨880,5825,6115⟩,
      ⟨888,6069,6379⟩,⟨896,6312,6657⟩,⟨904,6554,6947⟩,⟨912,6795,7251⟩,⟨920,7034,7566⟩,
      ⟨928,7271,7892⟩,⟨936,7506,8228⟩,⟨944,7738,8572⟩,⟨952,7968,8926⟩,⟨960,8195,9286⟩,
      ⟨968,8420,9655⟩,⟨980,8752,10217⟩]⟩

private theorem third1388 : Covers thirdProfile 22 1388 1408 1136 :=
    cover third1388Table
        [367,409,518,720,924,1052,1112,1136]
        (by decide +kernel) (by decide +kernel)

private theorem thirdMain : Covers thirdProfile 22 490 1408 1136 :=
    Covers.join
        (Covers.join
            (Covers.join third490 (Covers.join third673 third781))
            (Covers.join (Covers.join third857 third915) (Covers.join third962 third1004)))
        (Covers.join
            (Covers.join (Covers.join third1043 third1080) (Covers.join third1118 third1158))
            (Covers.join (Covers.join third1202 third1252) (Covers.join third1312 third1388)))

private def early480Table : Table :=
    ⟨earlyProfile, 480, earlyCuts 1152 38353888972,
     [⟨0,635,9560⟩,⟨128,687,7546⟩,⟨256,767,6021⟩,⟨384,913,4942⟩,⟨512,1251,4284⟩,
      ⟨640,2588,4567⟩,⟨672,3212,4937⟩,⟨696,3733,5307⟩,⟨716,4195,5681⟩,⟨732,4579,6027⟩,
      ⟨748,4972,6414⟩,⟨764,5371,6843⟩,⟨780,5775,7315⟩,⟨796,6179,7823⟩,⟨808,6482,8228⟩,
      ⟨820,6784,8652⟩,⟨832,7084,9093⟩,⟨844,7382,9548⟩,⟨856,7678,10018⟩,⟨868,7971,10500⟩,
      ⟨880,8261,10990⟩,⟨892,8548,11489⟩,⟨904,8832,11995⟩,⟨916,9114,12509⟩,
      ⟨928,9392,13025⟩,⟨940,9667,13543⟩,⟨952,9940,14067⟩,⟨964,10210,14591⟩,
      ⟨976,10478,15119⟩,⟨988,10743,15645⟩,⟨1004,11092,16346⟩,⟨1020,11438,17048⟩]⟩

private theorem early480 : Covers earlyProfile 22 480 641 1792 :=
    cover early480Table
        [480,708,940,1100,1200,1264,1308,1340,1368,1392,1416,1444,1484,1560,1792]
        (by decide +kernel) (by decide +kernel)

private def early641Table : Table :=
    ⟨earlyProfile, 641, earlyCuts 1313 22574121051,
     [⟨0,631,9551⟩,⟨128,676,7526⟩,⟨256,739,5982⟩,⟨384,842,4867⟩,⟨512,1065,4129⟩,
      ⟨640,1822,3921⟩,⟨672,2350,4133⟩,⟨696,2816,4365⟩,⟨716,3248,4617⟩,⟨732,3619,4860⟩,
      ⟨748,4009,5145⟩,⟨764,4416,5474⟩,⟨780,4834,5849⟩,⟨792,5154,6162⟩,⟨804,5476,6500⟩,
      ⟨816,5800,6864⟩,⟨828,6125,7255⟩,⟨840,6448,7666⟩,⟨852,6770,8101⟩,⟨860,6984,8403⟩,
      ⟨868,7196,8711⟩,⟨876,7407,9029⟩,⟨884,7616,9352⟩,⟨892,7824,9683⟩,⟨900,8030,10018⟩,
      ⟨908,8234,10359⟩,⟨916,8437,10705⟩,⟨924,8637,11052⟩,⟨932,8837,11407⟩,
      ⟨940,9034,11762⟩,⟨948,9230,12121⟩,⟨956,9424,12481⟩,⟨964,9617,12845⟩,
      ⟨972,9808,13209⟩,⟨980,9997,13572⟩,⟨992,10278,14121⟩,⟨1004,10556,14670⟩,
      ⟨1016,10831,15221⟩,⟨1028,11103,15771⟩,⟨1044,11461,16503⟩]⟩

private theorem early641 : Covers earlyProfile 22 641 682 1792 :=
    cover early641Table
        [516,812,1056,1200,1280,1332,1364,1388,1408,1424,1436,1448,1456,1464,1472,1484,1496,
         1512,1532,1564,1640,1792]
        (by decide +kernel) (by decide +kernel)

private def early682Table : Table :=
    ⟨earlyProfile, 682, earlyCuts 1354 19676237170,
     [⟨0,630,9548⟩,⟨128,674,7522⟩,⟨256,734,5975⟩,⟨384,829,4854⟩,⟨512,1030,4101⟩,
      ⟨640,1693,3827⟩,⟨680,2288,4033⟩,⟨704,2754,4256⟩,⟨724,3188,4499⟩,⟨740,3562,4736⟩,
      ⟨756,3957,5016⟩,⟨772,4369,5340⟩,⟨784,4687,5614⟩,⟨796,5010,5914⟩,⟨808,5337,6242⟩,
      ⟨820,5666,6597⟩,⟨832,5996,6978⟩,⟨840,6216,7246⟩,⟨848,6435,7524⟩,⟨856,6653,7811⟩,
      ⟨864,6871,8110⟩,⟨872,7087,8417⟩,⟨880,7302,8733⟩,⟨888,7515,9055⟩,⟨896,7727,9386⟩,
      ⟨904,7937,9722⟩,⟨912,8145,10064⟩,⟨920,8351,10410⟩,⟨928,8556,10763⟩,
      ⟨936,8758,11117⟩,⟨944,8959,11476⟩,⟨952,9158,11837⟩,⟨960,9355,12201⟩,
      ⟨968,9551,12568⟩,⟨976,9744,12933⟩,⟨984,9936,13301⟩,⟨992,10127,13672⟩,
      ⟨1000,10316,14043⟩,⟨1012,10596,14597⟩,⟨1024,10873,15153⟩,⟨1036,11147,15708⟩,
      ⟨1052,11508,16448⟩]⟩

private theorem early682 : Covers earlyProfile 22 682 688 1792 :=
    cover early682Table
        [525,832,1080,1220,1300,1348,1380,1404,1424,1440,1452,1464,1476,1488,1500,1512,1528,
         1552,1592,1736,1792]
        (by decide +kernel) (by decide +kernel)

private theorem earlyExtra : Covers earlyProfile 22 480 688 1792 :=
    Covers.join early480 (Covers.join early641 early682)

private def early688Table : Table :=
    ⟨earlyProfile, 688, earlyCuts 1360 19282988848,
     [⟨0,630,9548⟩,⟨128,674,7522⟩,⟨256,733,5974⟩,⟨384,828,4853⟩,⟨512,1026,4098⟩,
      ⟨576,1231,3863⟩,⟨608,1407,3806⟩,⟨632,1598,3805⟩,⟨648,1756,3826⟩,⟨660,1919,3875⟩,
      ⟨672,2117,3951⟩,⟨680,2257,4009⟩,⟨688,2405,4074⟩,⟨696,2560,4148⟩,⟨704,2721,4228⟩,
      ⟨712,2889,4317⟩,⟨720,3063,4414⟩,⟨728,3244,4522⟩,⟨736,3431,4639⟩,⟨744,3623,4766⟩,
      ⟨752,3820,4903⟩,⟨760,4021,5051⟩,⟨768,4227,5211⟩,⟨776,4436,5382⟩,⟨784,4649,5566⟩,
      ⟨792,4864,5761⟩,⟨800,5081,5968⟩,⟨808,5300,6188⟩,⟨816,5519,6419⟩,⟨824,5740,6663⟩,
      ⟨832,5960,6917⟩,⟨840,6181,7185⟩,⟨848,6401,7462⟩,⟨856,6620,7749⟩,⟨864,6838,8045⟩,
      ⟨872,7055,8352⟩,⟨880,7271,8667⟩,⟨888,7485,8989⟩,⟨896,7697,9318⟩,⟨904,7908,9655⟩,
      ⟨912,8116,9995⟩,⟨920,8323,10341⟩,⟨928,8528,10692⟩,⟨936,8732,11049⟩,
      ⟨944,8933,11407⟩,⟨952,9133,11770⟩,⟨960,9330,12132⟩,⟨968,9526,12498⟩,
      ⟨976,9721,12867⟩,⟨984,9913,13235⟩,⟨996,10199,13790⟩]⟩

private theorem early688 : Covers earlyProfile 22 688 783 1304 :=
    cover early688Table
        [516,816,1060,1188,1248,1280,1296,1304]
        (by decide +kernel) (by decide +kernel)

private def early783Table : Table :=
    ⟨earlyProfile, 783, earlyCuts 1455 13968111228,
     [⟨0,628,9544⟩,⟨128,670,7515⟩,⟨256,724,5961⟩,⟨384,804,4828⟩,⟨512,961,4046⟩,
      ⟨580,1127,3766⟩,⟨612,1256,3679⟩,⟨636,1399,3647⟩,⟨656,1557,3645⟩,⟨672,1711,3663⟩,
      ⟨684,1869,3704⟩,⟨692,2001,3751⟩,⟨700,2142,3805⟩,⟨708,2290,3865⟩,⟨716,2445,3933⟩,
      ⟨724,2608,4008⟩,⟨732,2778,4091⟩,⟨740,2955,4183⟩,⟨748,3140,4285⟩,⟨756,3330,4396⟩,
      ⟨764,3527,4517⟩,⟨772,3730,4650⟩,⟨780,3938,4793⟩,⟨788,4150,4948⟩,⟨796,4367,5115⟩,
      ⟨804,4587,5295⟩,⟨808,4699,5390⟩,⟨812,4811,5488⟩,⟨816,4923,5588⟩,⟨820,5036,5693⟩,
      ⟨824,5149,5799⟩,⟨828,5263,5910⟩,⟨832,5377,6024⟩,⟨836,5492,6142⟩,⟨840,5606,6262⟩,
      ⟨844,5721,6386⟩,⟨848,5836,6513⟩,⟨852,5950,6641⟩,⟨856,6065,6774⟩,⟨860,6180,6911⟩,
      ⟨864,6294,7049⟩,⟨868,6408,7190⟩,⟨872,6522,7334⟩,⟨876,6636,7482⟩,⟨880,6749,7631⟩,
      ⟨884,6862,7783⟩,⟨888,6975,7938⟩,⟨892,7087,8095⟩,⟨896,7199,8254⟩,⟨900,7310,8415⟩,
      ⟨904,7421,8579⟩,⟨908,7532,8746⟩,⟨912,7642,8913⟩,⟨920,7860,9253⟩,⟨928,8077,9601⟩,
      ⟨936,8291,9954⟩,⟨944,8503,10312⟩,⟨952,8713,10675⟩,⟨960,8921,11042⟩,
      ⟨968,9127,11412⟩,⟨976,9331,11786⟩,⟨984,9532,12159⟩,⟨992,9732,12537⟩,
      ⟨1000,9930,12916⟩,⟨1012,10223,13485⟩]⟩

private theorem early783 : Covers earlyProfile 22 783 845 1304 :=
    cover early783Table
        [523,836,1080,1204,1260,1284,1296,1304]
        (by decide +kernel) (by decide +kernel)

private def early845Table : Table :=
    ⟨earlyProfile, 845, earlyCuts 1517 11285272645,
     [⟨0,628,9544⟩,⟨128,668,7511⟩,⟨256,719,5954⟩,⟨384,792,4816⟩,⟨512,927,4020⟩,
      ⟨584,1077,3710⟩,⟨620,1206,3604⟩,⟨644,1330,3560⟩,⟨664,1467,3546⟩,⟨680,1609,3555⟩,
      ⟨692,1728,3569⟩,⟨700,1844,3603⟩,⟨708,1978,3649⟩,⟨716,2121,3702⟩,⟨724,2272,3761⟩,
      ⟨732,2430,3828⟩,⟨740,2597,3903⟩,⟨748,2771,3986⟩,⟨756,2953,4078⟩,⟨764,3142,4179⟩,
      ⟨772,3337,4289⟩,⟨780,3540,4412⟩,⟨788,3748,4544⟩,⟨796,3962,4689⟩,⟨800,4071,4766⟩,
      ⟨804,4180,4845⟩,⟨808,4291,4927⟩,⟨812,4403,5014⟩,⟨816,4516,5103⟩,⟨820,4630,5196⟩,
      ⟨824,4744,5291⟩,⟨828,4859,5390⟩,⟨832,4975,5493⟩,⟨836,5091,5599⟩,⟨840,5208,5708⟩,
      ⟨844,5325,5821⟩,⟨848,5442,5936⟩,⟨852,5559,6055⟩,⟨856,5677,6178⟩,⟨860,5795,6305⟩,
      ⟨864,5912,6433⟩,⟨868,6030,6565⟩,⟨872,6147,6700⟩,⟨876,6265,6840⟩,⟨880,6382,6981⟩,
      ⟨884,6499,7126⟩,⟨888,6615,7272⟩,⟨892,6732,7424⟩,⟨896,6848,7577⟩,⟨900,6963,7732⟩,
      ⟨904,7078,7890⟩,⟨908,7193,8051⟩,⟨912,7307,8214⟩,⟨916,7420,8378⟩,⟨920,7534,8547⟩,
      ⟨924,7646,8716⟩,⟨928,7758,8887⟩,⟨932,7870,9062⟩,⟨936,7980,9235⟩,⟨940,8091,9413⟩,
      ⟨948,8310,9772⟩,⟨956,8526,10134⟩,⟨964,8740,10502⟩,⟨972,8952,10875⟩,
      ⟨980,9162,11252⟩,⟨988,9369,11630⟩,⟨996,9574,12011⟩,⟨1004,9777,12394⟩,
      ⟨1012,9978,12779⟩,⟨1024,10276,13359⟩]⟩

private theorem early845 : Covers earlyProfile 22 845 890 1304 :=
    cover early845Table
        [524,840,1088,1208,1264,1288,1296,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early890Table : Table :=
    ⟨earlyProfile, 890, earlyCuts 1562 9653241679,
     [⟨0,627,9541⟩,⟨128,667,7509⟩,⟨256,716,5950⟩,⟨384,784,4807⟩,⟨512,907,4004⟩,
      ⟨588,1049,3669⟩,⟨628,1181,3547⟩,⟨652,1298,3500⟩,⟨668,1396,3482⟩,⟨684,1525,3482⟩,
      ⟨696,1636,3492⟩,⟨708,1768,3514⟩,⟨716,1900,3557⟩,⟨724,2041,3606⟩,⟨732,2190,3662⟩,
      ⟨740,2347,3725⟩,⟨748,2513,3796⟩,⟨756,2686,3874⟩,⟨764,2868,3962⟩,⟨772,3057,4059⟩,
      ⟨780,3253,4165⟩,⟨788,3456,4282⟩,⟨792,3560,4344⟩,⟨796,3666,4410⟩,⟨800,3773,4478⟩,
      ⟨804,3882,4550⟩,⟨808,3992,4624⟩,⟨812,4103,4702⟩,⟨816,4215,4782⟩,⟨820,4328,4865⟩,
      ⟨824,4443,4953⟩,⟨828,4558,5043⟩,⟨832,4674,5137⟩,⟨836,4791,5234⟩,⟨840,4908,5334⟩,
      ⟨844,5026,5438⟩,⟨848,5145,5545⟩,⟨852,5264,5656⟩,⟨856,5383,5770⟩,⟨860,5503,5889⟩,
      ⟨864,5622,6009⟩,⟨868,5742,6133⟩,⟨872,5862,6262⟩,⟨876,5982,6393⟩,⟨880,6102,6528⟩,
      ⟨884,6221,6665⟩,⟨888,6340,6805⟩,⟨892,6460,6951⟩,⟨896,6578,7097⟩,⟨900,6697,7248⟩,
      ⟨904,6815,7400⟩,⟨908,6933,7557⟩,⟨912,7050,7715⟩,⟨916,7167,7876⟩,⟨920,7283,8039⟩,
      ⟨924,7399,8206⟩,⟨928,7514,8374⟩,⟨932,7628,8543⟩,⟨936,7742,8716⟩,⟨940,7856,8892⟩,
      ⟨944,7968,9066⟩,⟨948,8081,9246⟩,⟨952,8192,9425⟩,⟨956,8303,9606⟩,⟨964,8523,9973⟩,
      ⟨972,8741,10346⟩,⟨980,8956,10723⟩,⟨988,9168,11101⟩,⟨996,9379,11486⟩,
      ⟨1004,9587,11872⟩,⟨1012,9792,12258⟩,⟨1020,9996,12649⟩,⟨1032,10297,13235⟩]⟩

private theorem early890 : Covers earlyProfile 22 890 925 1304 :=
    cover early890Table
        [520,836,1092,1212,1264,1288,1296,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early925Table : Table :=
    ⟨earlyProfile, 925, earlyCuts 1597 8541896767,
     [⟨0,627,9541⟩,⟨128,666,7507⟩,⟨256,714,5948⟩,⟨384,779,4802⟩,⟨512,893,3993⟩,
      ⟨592,1032,3637⟩,⟨632,1155,3511⟩,⟨656,1262,3459⟩,⟨676,1379,3433⟩,⟨692,1505,3432⟩,
      ⟨704,1615,3440⟩,⟨716,1738,3456⟩,⟨724,1871,3498⟩,⟨732,2012,3547⟩,⟨740,2161,3601⟩,
      ⟨748,2319,3663⟩,⟨756,2485,3732⟩,⟨764,2660,3809⟩,⟨772,2843,3895⟩,⟨780,3033,3990⟩,
      ⟨788,3232,4096⟩,⟨792,3333,4152⟩,⟨796,3437,4211⟩,⟨800,3542,4273⟩,⟨804,3649,4338⟩,
      ⟨808,3758,4406⟩,⟨812,3868,4477⟩,⟨816,3979,4551⟩,⟨820,4091,4627⟩,⟨824,4205,4708⟩,
      ⟨828,4320,4791⟩,⟨832,4436,4878⟩,⟨836,4553,4968⟩,⟨840,4670,5061⟩,⟨844,4789,5158⟩,
      ⟨848,4908,5258⟩,⟨852,5028,5362⟩,⟨856,5148,5470⟩,⟨860,5269,5581⟩,⟨864,5390,5695⟩,
      ⟨868,5511,5813⟩,⟨872,5633,5935⟩,⟨876,5754,6059⟩,⟨880,5876,6188⟩,⟨884,5997,6319⟩,
      ⟨888,6119,6456⟩,⟨892,6240,6594⟩,⟨896,6361,6735⟩,⟨900,6482,6881⟩,⟨904,6602,7028⟩,
      ⟨908,6722,7179⟩,⟨912,6842,7334⟩,⟨916,6961,7491⟩,⟨920,7080,7651⟩,⟨924,7198,7813⟩,
      ⟨928,7315,7977⟩,⟨932,7432,8144⟩,⟨936,7549,8315⟩,⟨940,7665,8487⟩,⟨944,7780,8661⟩,
      ⟨948,7895,8838⟩,⟨952,8009,9016⟩,⟨956,8122,9195⟩,⟨960,8235,9377⟩,⟨964,8347,9560⟩,
      ⟨968,8459,9746⟩,⟨976,8680,10120⟩,⟨984,8898,10497⟩,⟨992,9114,10880⟩,
      ⟨1000,9327,11265⟩,⟨1008,9538,11654⟩,⟨1016,9746,12044⟩,⟨1024,9952,12436⟩,
      ⟨1032,10156,12830⟩]⟩

private theorem early925 : Covers earlyProfile 22 925 953 1304 :=
    cover early925Table
        [520,840,1096,1216,1268,1288,1296,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early953Table : Table :=
    ⟨earlyProfile, 953, earlyCuts 1625 7741681394,
     [⟨0,627,9541⟩,⟨128,666,7507⟩,⟨256,713,5946⟩,⟨384,776,4799⟩,⟨512,883,3986⟩,
      ⟨596,1021,3609⟩,⟨636,1138,3481⟩,⟨660,1239,3426⟩,⟨676,1328,3403⟩,⟨692,1437,3391⟩,
      ⟨704,1539,3395⟩,⟨716,1652,3405⟩,⟨724,1740,3419⟩,⟨732,1875,3462⟩,⟨740,2018,3510⟩,
      ⟨748,2169,3565⟩,⟨756,2329,3627⟩,⟨764,2498,3697⟩,⟨772,2675,3775⟩,⟨780,2860,3861⟩,
      ⟨788,3054,3957⟩,⟨792,3154,4009⟩,⟨796,3255,4063⟩,⟨800,3359,4121⟩,⟨804,3464,4181⟩,
      ⟨808,3571,4243⟩,⟨812,3679,4308⟩,⟨816,3790,4378⟩,⟨820,3901,4449⟩,⟨824,4014,4524⟩,
      ⟨828,4128,4601⟩,⟨832,4244,4683⟩,⟨836,4360,4767⟩,⟨840,4478,4855⟩,⟨844,4596,4946⟩,
      ⟨848,4716,5041⟩,⟨852,4836,5139⟩,⟨856,4956,5240⟩,⟨860,5078,5346⟩,⟨864,5200,5455⟩,
      ⟨868,5322,5567⟩,⟨872,5444,5682⟩,⟨876,5567,5802⟩,⟨880,5690,5925⟩,⟨884,5813,6052⟩,
      ⟨888,5936,6183⟩,⟨892,6059,6316⟩,⟨896,6181,6452⟩,⟨900,6304,6594⟩,⟨904,6426,6737⟩,
      ⟨908,6548,6884⟩,⟨912,6670,7035⟩,⟨916,6791,7188⟩,⟨920,6911,7343⟩,⟨924,7032,7504⟩,
      ⟨928,7151,7664⟩,⟨932,7271,7830⟩,⟨936,7389,7996⟩,⟨940,7507,8166⟩,⟨944,7624,8337⟩,
      ⟨948,7741,8512⟩,⟨952,7857,8688⟩,⟨956,7973,8868⟩,⟨960,8087,9046⟩,⟨964,8202,9230⟩,
      ⟨968,8315,9413⟩,⟨972,8428,9599⟩,⟨976,8540,9786⟩,⟨984,8762,10163⟩,⟨992,8981,10544⟩,
      ⟨1000,9198,10931⟩,⟨1008,9412,11320⟩,⟨1016,9624,11713⟩,⟨1024,9833,12107⟩,
      ⟨1032,10040,12503⟩,⟨1044,10345,13096⟩]⟩

private theorem early953 : Covers earlyProfile 22 953 977 1304 :=
    cover early953Table
        [516,836,1096,1220,1268,1288,1296,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early977Table : Table :=
    ⟨earlyProfile, 977, earlyCuts 1649 7113125959,
     [⟨0,627,9541⟩,⟨128,665,7505⟩,⟨256,712,5945⟩,⟨384,773,4796⟩,⟨512,875,3980⟩,
      ⟨600,1013,3583⟩,⟨640,1126,3454⟩,⟨664,1223,3397⟩,⟨680,1310,3373⟩,⟨696,1413,3359⟩,
      ⟨708,1513,3361⟩,⟨720,1624,3370⟩,⟨732,1762,3394⟩,⟨740,1899,3438⟩,⟨748,2045,3487⟩,
      ⟨756,2199,3543⟩,⟨764,2362,3607⟩,⟨772,2534,3678⟩,⟨780,2715,3758⟩,⟨788,2904,3847⟩,
      ⟨792,3002,3895⟩,⟨796,3101,3945⟩,⟨800,3203,3998⟩,⟨804,3306,4053⟩,⟨808,3412,4112⟩,
      ⟨812,3519,4173⟩,⟨816,3628,4237⟩,⟨820,3738,4304⟩,⟨824,3850,4374⟩,⟨828,3963,4447⟩,
      ⟨832,4078,4524⟩,⟨836,4194,4603⟩,⟨840,4311,4686⟩,⟨844,4429,4772⟩,⟨848,4549,4862⟩,
      ⟨852,4669,4955⟩,⟨856,4790,5052⟩,⟨860,4912,5153⟩,⟨864,5034,5256⟩,⟨868,5157,5364⟩,
      ⟨872,5280,5474⟩,⟨876,5404,5590⟩,⟨880,5528,5708⟩,⟨884,5652,5830⟩,⟨888,5776,5956⟩,
      ⟨892,5900,6085⟩,⟨896,6024,6218⟩,⟨900,6148,6354⟩,⟨904,6272,6494⟩,⟨908,6395,6636⟩,
      ⟨912,6518,6782⟩,⟨916,6641,6932⟩,⟨920,6764,7086⟩,⟨924,6885,7241⟩,⟨928,7007,7400⟩,
      ⟨932,7128,7562⟩,⟨936,7248,7726⟩,⟨940,7368,7894⟩,⟨944,7487,8063⟩,⟨948,7606,8236⟩,
      ⟨952,7724,8411⟩,⟨956,7841,8587⟩,⟨960,7957,8765⟩,⟨964,8073,8946⟩,⟨968,8188,9128⟩,
      ⟨972,8303,9314⟩,⟨976,8417,9500⟩,⟨980,8530,9687⟩,⟨984,8642,9875⟩,⟨992,8865,10258⟩,
      ⟨1000,9085,10645⟩,⟨1008,9302,11034⟩,⟨1016,9516,11426⟩,⟨1024,9728,11821⟩,
      ⟨1032,9938,12220⟩,⟨1040,10145,12618⟩]⟩

private theorem early977 : Covers earlyProfile 22 977 998 1304 :=
    cover early977Table
        [516,836,1096,1220,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early998Table : Table :=
    ⟨earlyProfile, 998, earlyCuts 1670 6603322497,
     [⟨0,626,9539⟩,⟨128,665,7505⟩,⟨256,711,5943⟩,⟨384,771,4794⟩,⟨512,869,3975⟩,⟨600,999,3574⟩,
      ⟨640,1105,3441⟩,⟨664,1192,3379⟩,⟨684,1297,3347⟩,⟨700,1397,3332⟩,⟨712,1495,3333⟩,
      ⟨724,1604,3340⟩,⟨732,1682,3348⟩,⟨740,1798,3378⟩,⟨748,1939,3423⟩,⟨756,2088,3475⟩,
      ⟨764,2247,3533⟩,⟨772,2414,3599⟩,⟨780,2590,3673⟩,⟨788,2775,3755⟩,⟨792,2870,3799⟩,
      ⟨796,2968,3847⟩,⟨800,3068,3896⟩,⟨804,3170,3948⟩,⟨808,3273,4003⟩,⟨812,3379,4060⟩,
      ⟨816,3486,4120⟩,⟨820,3596,4184⟩,⟨824,3706,4249⟩,⟨828,3819,4319⟩,⟨832,3933,4391⟩,
      ⟨836,4048,4466⟩,⟨840,4165,4545⟩,⟨844,4283,4627⟩,⟨848,4402,4713⟩,⟨852,4522,4801⟩,
      ⟨856,4643,4894⟩,⟨860,4765,4990⟩,⟨864,4887,5088⟩,⟨868,5010,5191⟩,⟨872,5134,5298⟩,
      ⟨876,5258,5408⟩,⟨880,5383,5523⟩,⟨884,5508,5641⟩,⟨888,5633,5762⟩,⟨892,5758,5887⟩,
      ⟨896,5883,6016⟩,⟨900,6009,6149⟩,⟨904,6134,6285⟩,⟨908,6258,6423⟩,⟨912,6383,6567⟩,
      ⟨916,6507,6713⟩,⟨920,6631,6863⟩,⟨924,6755,7016⟩,⟨928,6878,7172⟩,⟨932,7000,7331⟩,
      ⟨936,7122,7493⟩,⟨940,7243,7657⟩,⟨944,7364,7825⟩,⟨948,7484,7994⟩,⟨952,7604,8168⟩,
      ⟨956,7723,8343⟩,⟨960,7841,8520⟩,⟨964,7958,8699⟩,⟨968,8075,8881⟩,⟨972,8191,9064⟩,
      ⟨976,8306,9248⟩,⟨980,8421,9436⟩,⟨984,8535,9625⟩,⟨988,8648,9814⟩,⟨996,8872,10197⟩,
      ⟨1004,9093,10584⟩,⟨1012,9312,10977⟩,⟨1020,9528,11373⟩,⟨1028,9741,11770⟩,
      ⟨1036,9952,12170⟩,⟨1044,10160,12571⟩]⟩

private theorem early998 : Covers earlyProfile 22 998 1017 1304 :=
    cover early998Table
        [514,832,1096,1220,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1017Table : Table :=
    ⟨earlyProfile, 1017, earlyCuts 1689 6172256224,
     [⟨0,626,9539⟩,⟨128,665,7505⟩,⟨256,710,5942⟩,⟨384,769,4792⟩,⟨512,863,3970⟩,⟨600,988,3567⟩,
      ⟨640,1087,3430⟩,⟨668,1185,3357⟩,⟨688,1288,3324⟩,⟨704,1386,3307⟩,⟨716,1483,3308⟩,
      ⟨728,1590,3314⟩,⟨736,1668,3322⟩,⟨744,1777,3347⟩,⟨752,1917,3391⟩,⟨760,2066,3442⟩,
      ⟨768,2225,3500⟩,⟨776,2392,3564⟩,⟨784,2568,3637⟩,⟨792,2753,3718⟩,⟨796,2849,3762⟩,
      ⟨800,2947,3809⟩,⟨804,3047,3857⟩,⟨808,3149,3909⟩,⟨812,3253,3963⟩,⟨816,3359,4020⟩,
      ⟨820,3467,4079⟩,⟨824,3577,4142⟩,⟨828,3688,4207⟩,⟨832,3801,4276⟩,⟨836,3916,4348⟩,
      ⟨840,4032,4422⟩,⟨844,4149,4500⟩,⟨848,4268,4582⟩,⟨852,4388,4667⟩,⟨856,4509,4756⟩,
      ⟨860,4630,4847⟩,⟨864,4753,4942⟩,⟨868,4877,5042⟩,⟨872,5001,5145⟩,⟨876,5125,5250⟩,
      ⟨880,5251,5361⟩,⟨884,5376,5474⟩,⟨888,5502,5592⟩,⟨892,5628,5714⟩,⟨896,5754,5838⟩,
      ⟨900,5880,5967⟩,⟨904,6006,6099⟩,⟨908,6132,6235⟩,⟨912,6258,6375⟩,⟨916,6384,6519⟩,
      ⟨920,6509,6665⟩,⟨924,6634,6815⟩,⟨928,6758,6968⟩,⟨932,6882,7124⟩,⟨936,7005,7283⟩,
      ⟨940,7128,7445⟩,⟨944,7250,7610⟩,⟨948,7372,7779⟩,⟨952,7493,7950⟩,⟨956,7613,8122⟩,
      ⟨960,7733,8299⟩,⟨964,7852,8477⟩,⟨968,7970,8656⟩,⟨972,8088,8840⟩,⟨976,8204,9022⟩,
      ⟨980,8320,9208⟩,⟨984,8436,9397⟩,⟨988,8550,9585⟩,⟨992,8664,9776⟩,⟨996,8777,9968⟩,
      ⟨1004,9001,10356⟩,⟨1012,9222,10748⟩,⟨1020,9440,11143⟩,⟨1028,9656,11542⟩,
      ⟨1036,9869,11943⟩,⟨1044,10079,12344⟩,⟨1056,10390,12950⟩]⟩

private theorem early1017 : Covers earlyProfile 22 1017 1035 1304 :=
    cover early1017Table
        [512,832,1096,1220,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1035Table : Table :=
    ⟨earlyProfile, 1035, earlyCuts 1707 5788737029,
     [⟨0,626,9539⟩,⟨128,664,7504⟩,⟨256,709,5941⟩,⟨384,767,4790⟩,⟨512,858,3967⟩,⟨600,977,3560⟩,
      ⟨640,1070,3420⟩,⟨668,1164,3345⟩,⟨688,1259,3308⟩,⟨704,1351,3288⟩,⟨716,1440,3284⟩,
      ⟨728,1542,3287⟩,⟨736,1617,3293⟩,⟨744,1696,3302⟩,⟨752,1829,3341⟩,⟨760,1974,3387⟩,
      ⟨768,2128,3441⟩,⟨776,2291,3501⟩,⟨784,2463,3569⟩,⟨792,2644,3645⟩,⟨796,2738,3686⟩,
      ⟨800,2834,3730⟩,⟨804,2932,3775⟩,⟨808,3033,3824⟩,⟨812,3135,3875⟩,⟨816,3240,3929⟩,
      ⟨820,3347,3986⟩,⟨824,3455,4045⟩,⟨828,3565,4106⟩,⟨832,3677,4171⟩,⟨836,3791,4240⟩,
      ⟨840,3906,4311⟩,⟨844,4023,4386⟩,⟨848,4141,4463⟩,⟨852,4260,4544⟩,⟨856,4381,4629⟩,
      ⟨860,4502,4717⟩,⟨864,4625,4808⟩,⟨868,4749,4904⟩,⟨872,4873,5003⟩,⟨876,4998,5105⟩,
      ⟨880,5124,5212⟩,⟨884,5250,5322⟩,⟨888,5376,5435⟩,⟨892,5503,5553⟩,⟨896,5630,5674⟩,
      ⟨900,5757,5799⟩,⟨904,5884,5928⟩,⟨908,6011,6061⟩,⟨912,6138,6197⟩,⟨916,6264,6336⟩,
      ⟨920,6391,6480⟩,⟨924,6517,6627⟩,⟨928,6643,6778⟩,⟨932,6768,6931⟩,⟨936,6893,7088⟩,
      ⟨940,7017,7248⟩,⟨944,7140,7409⟩,⟨948,7263,7575⟩,⟨952,7386,7745⟩,⟨956,7508,7917⟩,
      ⟨960,7629,8091⟩,⟨964,7749,8266⟩,⟨968,7869,8446⟩,⟨972,7988,8627⟩,⟨976,8106,8810⟩,
      ⟨980,8223,8994⟩,⟨984,8340,9181⟩,⟨988,8456,9370⟩,⟨992,8571,9560⟩,⟨996,8685,9751⟩,
      ⟨1000,8799,9944⟩,⟨1008,9024,10334⟩,⟨1016,9246,10728⟩,⟨1024,9465,11125⟩,
      ⟨1032,9682,11526⟩,⟨1040,9895,11927⟩,⟨1048,10106,12331⟩,⟨1060,10418,12939⟩]⟩

private theorem early1035 : Covers earlyProfile 22 1035 1052 1304 :=
    cover early1035Table
        [511,828,1096,1224,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1052Table : Table :=
    ⟨earlyProfile, 1052, earlyCuts 1724 5447482477,
     [⟨0,626,9539⟩,⟨128,664,7504⟩,⟨256,709,5941⟩,⟨384,765,4788⟩,⟨512,854,3964⟩,⟨608,983,3523⟩,
      ⟨648,1079,3388⟩,⟨672,1160,3324⟩,⟨692,1254,3287⟩,⟨708,1344,3266⟩,⟨720,1433,3262⟩,
      ⟨732,1534,3265⟩,⟨740,1608,3271⟩,⟨748,1688,3279⟩,⟨756,1818,3316⟩,⟨764,1963,3362⟩,
      ⟨772,2117,3415⟩,⟨780,2280,3475⟩,⟨788,2453,3542⟩,⟨792,2542,3578⟩,⟨796,2634,3617⟩,
      ⟨800,2729,3659⟩,⟨804,2825,3702⟩,⟨808,2924,3748⟩,⟨812,3025,3796⟩,⟨816,3128,3847⟩,
      ⟨820,3233,3900⟩,⟨824,3340,3956⟩,⟨828,3449,4015⟩,⟨832,3560,4077⟩,⟨836,3673,4142⟩,
      ⟨840,3787,4210⟩,⟨844,3903,4281⟩,⟨848,4021,4356⟩,⟨852,4139,4432⟩,⟨856,4260,4514⟩,
      ⟨860,4381,4598⟩,⟨864,4503,4686⟩,⟨868,4627,4778⟩,⟨872,4751,4873⟩,⟨876,4876,4971⟩,
      ⟨880,5002,5074⟩,⟨884,5129,5181⟩,⟨888,5256,5291⟩,⟨892,5383,5405⟩,⟨896,5511,5523⟩,
      ⟨900,5639,5645⟩,⟨904,5766,5769⟩,⟨908,5894,5898⟩,⟨912,6022,6031⟩,⟨916,6150,6168⟩,
      ⟨920,6277,6308⟩,⟨924,6405,6452⟩,⟨928,6532,6600⟩,⟨932,6658,6750⟩,⟨936,6784,6904⟩,
      ⟨940,6910,7062⟩,⟨944,7035,7223⟩,⟨948,7159,7386⟩,⟨952,7283,7553⟩,⟨956,7406,7722⟩,
      ⟨960,7528,7894⟩,⟨964,7650,8069⟩,⟨968,7771,8246⟩,⟨972,7891,8425⟩,⟨976,8011,8608⟩,
      ⟨980,8129,8790⟩,⟨984,8247,8976⟩,⟨988,8365,9166⟩,⟨992,8481,9354⟩,⟨996,8597,9546⟩,
      ⟨1000,8712,9739⟩,⟨1004,8826,9932⟩,⟨1012,9052,10324⟩,⟨1020,9275,10720⟩,
      ⟨1028,9495,11119⟩,⟨1036,9712,11521⟩,⟨1044,9927,11927⟩,⟨1052,10138,12331⟩]⟩

private theorem early1052 : Covers earlyProfile 22 1052 1069 1304 :=
    cover early1052Table
        [508,824,1092,1220,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1069Table : Table :=
    ⟨earlyProfile, 1069, earlyCuts 1741 5125477958,
     [⟨0,626,9539⟩,⟨128,664,7504⟩,⟨256,708,5939⟩,⟨384,764,4787⟩,⟨512,850,3961⟩,⟨608,973,3517⟩,
      ⟨648,1064,3379⟩,⟨672,1141,3313⟩,⟨692,1228,3273⟩,⟨708,1315,3250⟩,⟨724,1426,3241⟩,
      ⟨736,1527,3244⟩,⟨744,1600,3249⟩,⟨752,1679,3257⟩,⟨760,1806,3292⟩,⟨768,1951,3337⟩,
      ⟨776,2106,3390⟩,⟨784,2269,3448⟩,⟨792,2442,3515⟩,⟨796,2533,3552⟩,⟨800,2625,3591⟩,
      ⟨804,2720,3632⟩,⟨808,2817,3675⟩,⟨812,2916,3720⟩,⟨816,3017,3768⟩,⟨820,3121,3819⟩,
      ⟨824,3226,3871⟩,⟨828,3334,3927⟩,⟨832,3444,3986⟩,⟨836,3555,4048⟩,⟨840,3669,4113⟩,
      ⟨844,3784,4181⟩,⟨848,3900,4251⟩,⟨852,4018,4325⟩,⟨856,4138,4403⟩,⟨860,4259,4484⟩,
      ⟨864,4381,4568⟩,⟨868,4505,4656⟩,⟨872,4629,4748⟩,⟨876,4754,4842⟩,⟨880,4880,4941⟩,
      ⟨884,5007,5044⟩,⟨888,5134,5150⟩,⟨892,5262,5261⟩,⟨896,5390,5375⟩,⟨900,5519,5493⟩,
      ⟨904,5647,5614⟩,⟨908,5776,5740⟩,⟨912,5905,5869⟩,⟨916,6034,6003⟩,⟨920,6162,6139⟩,
      ⟨924,6291,6281⟩,⟨928,6419,6425⟩,⟨932,6546,6572⟩,⟨936,6674,6724⟩,⟨940,6801,6879⟩,
      ⟨944,6927,7037⟩,⟨948,7053,7199⟩,⟨952,7178,7363⟩,⟨956,7302,7529⟩,⟨960,7426,7700⟩,
      ⟨964,7549,7872⟩,⟨968,7671,8047⟩,⟨972,7793,8226⟩,⟨976,7914,8407⟩,⟨980,8034,8589⟩,
      ⟨984,8153,8773⟩,⟨988,8272,8961⟩,⟨992,8390,9150⟩,⟨996,8507,9341⟩,⟨1000,8623,9532⟩,
      ⟨1004,8738,9725⟩,⟨1008,8853,9921⟩,⟨1016,9080,10314⟩,⟨1024,9304,10713⟩,
      ⟨1032,9525,11114⟩,⟨1040,9743,11518⟩,⟨1048,9958,11924⟩,⟨1056,10170,12331⟩]⟩

private theorem early1069 : Covers earlyProfile 22 1069 1086 1304 :=
    cover early1069Table
        [505,820,1092,1220,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1086Table : Table :=
    ⟨earlyProfile, 1086, earlyCuts 1758 4821691177,
     [⟨0,626,9539⟩,⟨128,664,7504⟩,⟨256,708,5939⟩,⟨384,762,4785⟩,⟨512,846,3957⟩,⟨612,971,3496⟩,
      ⟨652,1061,3359⟩,⟨676,1138,3294⟩,⟨696,1224,3253⟩,⟨712,1309,3230⟩,⟨728,1419,3220⟩,
      ⟨740,1519,3222⟩,⟨748,1592,3227⟩,⟨756,1670,3235⟩,⟨764,1795,3268⟩,⟨772,1940,3313⟩,
      ⟨780,2095,3365⟩,⟨788,2259,3423⟩,⟨796,2432,3489⟩,⟨800,2523,3526⟩,⟨804,2616,3564⟩,
      ⟨808,2711,3605⟩,⟨812,2808,3647⟩,⟨816,2908,3693⟩,⟨820,3010,3741⟩,⟨824,3114,3791⟩,
      ⟨828,3220,3844⟩,⟨832,3328,3899⟩,⟨836,3438,3957⟩,⟨840,3550,4019⟩,⟨844,3664,4083⟩,
      ⟨848,3780,4151⟩,⟨852,3897,4221⟩,⟨856,4016,4295⟩,⟨860,4137,4373⟩,⟨864,4259,4454⟩,
      ⟨868,4382,4539⟩,⟨872,4506,4626⟩,⟨876,4631,4718⟩,⟨880,4757,4813⟩,⟨884,4884,4912⟩,
      ⟨888,5011,5014⟩,⟨892,5140,5121⟩,⟨896,5268,5230⟩,⟨900,5397,5345⟩,⟨904,5527,5463⟩,
      ⟨908,5656,5585⟩,⟨912,5786,5711⟩,⟨916,5916,5841⟩,⟨920,6045,5974⟩,⟨924,6175,6112⟩,
      ⟨928,6304,6253⟩,⟨932,6433,6398⟩,⟨936,6561,6545⟩,⟨940,6689,6697⟩,⟨944,6817,6853⟩,
      ⟨948,6944,7011⟩,⟨952,7071,7174⟩,⟨956,7196,7338⟩,⟨960,7322,7507⟩,⟨964,7446,7677⟩,
      ⟨968,7570,7851⟩,⟨972,7693,8028⟩,⟨976,7815,8206⟩,⟨980,7937,8388⟩,⟨984,8058,8572⟩,
      ⟨988,8177,8756⟩,⟨992,8297,8946⟩,⟨996,8415,9135⟩,⟨1000,8532,9325⟩,⟨1004,8649,9518⟩,
      ⟨1008,8765,9713⟩,⟨1012,8880,9909⟩,⟨1020,9108,10305⟩,⟨1028,9333,10705⟩,
      ⟨1036,9554,11106⟩,⟨1044,9773,11513⟩,⟨1052,9989,11921⟩,⟨1060,10202,12331⟩]⟩

private theorem early1086 : Covers earlyProfile 22 1086 1104 1304 :=
    cover early1086Table
        [504,820,1092,1224,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1104Table : Table :=
    ⟨earlyProfile, 1104, earlyCuts 1776 4518802844,
     [⟨0,626,9539⟩,⟨128,663,7502⟩,⟨256,707,5938⟩,⟨384,761,4784⟩,⟨512,842,3954⟩,⟨612,962,3490⟩,
      ⟨652,1047,3351⟩,⟨680,1133,3273⟩,⟨700,1218,3233⟩,⟨716,1302,3209⟩,⟨732,1410,3198⟩,
      ⟨744,1509,3200⟩,⟨752,1582,3205⟩,⟨760,1659,3212⟩,⟨768,1779,3242⟩,⟨776,1924,3286⟩,
      ⟨784,2078,3337⟩,⟨792,2243,3395⟩,⟨796,2328,3426⟩,⟨800,2417,3461⟩,⟨804,2507,3496⟩,
      ⟨808,2600,3534⟩,⟨812,2695,3574⟩,⟨816,2793,3616⟩,⟨820,2893,3661⟩,⟨824,2995,3708⟩,
      ⟨828,3100,3759⟩,⟨832,3206,3811⟩,⟨836,3315,3866⟩,⟨840,3426,3924⟩,⟨844,3539,3986⟩,
      ⟨848,3653,4049⟩,⟨852,3770,4117⟩,⟨856,3888,4187⟩,⟨860,4007,4260⟩,⟨864,4128,4337⟩,
      ⟨868,4251,4418⟩,⟨872,4375,4502⟩,⟨876,4500,4590⟩,⟨880,4626,4681⟩,⟨884,4753,4776⟩,
      ⟨888,4880,4874⟩,⟨892,5009,4977⟩,⟨896,5138,5083⟩,⟨900,5268,5194⟩,⟨904,5398,5308⟩,
      ⟨908,5528,5425⟩,⟨912,5658,5547⟩,⟨916,5789,5673⟩,⟨920,5920,5804⟩,⟨924,6050,5936⟩,
      ⟨928,6180,6073⟩,⟨932,6311,6216⟩,⟨936,6440,6360⟩,⟨940,6570,6509⟩,⟨944,6699,6662⟩,
      ⟨948,6827,6817⟩,⟨952,6955,6976⟩,⟨956,7082,7138⟩,⟨960,7209,7304⟩,⟨964,7335,7473⟩,
      ⟨968,7460,7644⟩,⟨972,7585,7819⟩,⟨976,7709,7996⟩,⟨980,7832,8176⟩,⟨984,7954,8358⟩,
      ⟨988,8075,8541⟩,⟨992,8196,8728⟩,⟨996,8316,8918⟩,⟨1000,8435,9108⟩,⟨1004,8553,9300⟩,
      ⟨1008,8670,9493⟩,⟨1012,8787,9690⟩,⟨1016,8902,9885⟩,⟨1024,9131,10283⟩,
      ⟨1032,9357,10685⟩,⟨1040,9580,11091⟩,⟨1048,9799,11497⟩,⟨1056,10016,11908⟩,
      ⟨1064,10230,12319⟩]⟩

private theorem early1104 : Covers earlyProfile 22 1104 1123 1304 :=
    cover early1104Table
        [500,812,1088,1220,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1123Table : Table :=
    ⟨earlyProfile, 1123, earlyCuts 1795 4218835782,
     [⟨0,626,9539⟩,⟨128,663,7502⟩,⟨256,706,5936⟩,⟨384,760,4783⟩,⟨512,839,3952⟩,⟨620,966,3454⟩,
      ⟨660,1053,3318⟩,⟨684,1127,3253⟩,⟨704,1210,3211⟩,⟨720,1294,3188⟩,⟨736,1399,3176⟩,
      ⟨748,1497,3177⟩,⟨756,1569,3181⟩,⟨764,1645,3187⟩,⟨772,1758,3213⟩,⟨780,1902,3256⟩,
      ⟨788,2057,3307⟩,⟨796,2221,3364⟩,⟨800,2307,3395⟩,⟨804,2395,3428⟩,⟨808,2486,3464⟩,
      ⟨812,2579,3501⟩,⟨816,2674,3540⟩,⟨820,2772,3582⟩,⟨824,2872,3626⟩,⟨828,2975,3673⟩,
      ⟨832,3079,3722⟩,⟨836,3186,3774⟩,⟨840,3296,3829⟩,⟨844,3407,3887⟩,⟨848,3520,3947⟩,
      ⟨852,3635,4010⟩,⟨856,3752,4077⟩,⟨860,3871,4147⟩,⟨864,3991,4220⟩,⟨868,4113,4296⟩,
      ⟨872,4236,4376⟩,⟨876,4360,4459⟩,⟨880,4486,4546⟩,⟨884,4613,4637⟩,⟨888,4741,4731⟩,
      ⟨892,4869,4829⟩,⟨896,4999,4932⟩,⟨900,5129,5038⟩,⟨904,5259,5147⟩,⟨908,5390,5261⟩,
      ⟨912,5522,5379⟩,⟨916,5653,5501⟩,⟨920,5785,5627⟩,⟨924,5916,5756⟩,⟨928,6048,5890⟩,
      ⟨932,6179,6027⟩,⟨936,6310,6168⟩,⟨940,6441,6313⟩,⟨944,6571,6462⟩,⟨948,6701,6614⟩,
      ⟨952,6831,6771⟩,⟨956,6960,6931⟩,⟨960,7088,7093⟩,⟨964,7215,7258⟩,⟨968,7342,7427⟩,
      ⟨972,7469,7601⟩,⟨976,7594,7775⟩,⟨980,7719,7954⟩,⟨984,7842,8132⟩,⟨988,7965,8315⟩,
      ⟨992,8088,8502⟩,⟨996,8209,8688⟩,⟨1000,8330,8879⟩,⟨1004,8449,9068⟩,⟨1008,8568,9262⟩,
      ⟨1012,8686,9457⟩,⟨1016,8803,9652⟩,⟨1020,8920,9852⟩,⟨1028,9150,10251⟩,
      ⟨1036,9377,10655⟩,⟨1044,9600,11060⟩,⟨1052,9821,11471⟩,⟨1060,10039,11883⟩,
      ⟨1068,10254,12297⟩]⟩

private theorem early1123 : Covers earlyProfile 22 1123 1144 1304 :=
    cover early1123Table
        [496,808,1084,1220,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1144Table : Table :=
    ⟨earlyProfile, 1144, earlyCuts 1816 3909442865,
     [⟨0,626,9539⟩,⟨128,663,7502⟩,⟨256,706,5936⟩,⟨384,758,4781⟩,⟨512,835,3949⟩,⟨620,956,3448⟩,
      ⟨660,1037,3309⟩,⟨684,1107,3242⟩,⟨704,1182,3196⟩,⟨720,1261,3171⟩,⟨736,1354,3152⟩,
      ⟨748,1447,3151⟩,⟨756,1515,3153⟩,⟨764,1588,3158⟩,⟨772,1666,3165⟩,⟨780,1798,3200⟩,
      ⟨788,1947,3246⟩,⟨796,2105,3298⟩,⟨800,2188,3326⟩,⟨804,2274,3357⟩,⟨808,2362,3390⟩,
      ⟨812,2452,3424⟩,⟨816,2545,3461⟩,⟨820,2640,3499⟩,⟨824,2738,3540⟩,⟨828,2838,3583⟩,
      ⟨832,2941,3630⟩,⟨836,3046,3678⟩,⟨840,3153,3729⟩,⟨844,3262,3782⟩,⟨848,3373,3839⟩,
      ⟨852,3487,3898⟩,⟨856,3602,3961⟩,⟨860,3720,4027⟩,⟨864,3839,4095⟩,⟨868,3960,4167⟩,
      ⟨872,4082,4242⟩,⟨876,4206,4321⟩,⟨880,4331,4404⟩,⟨884,4458,4490⟩,⟨888,4585,4579⟩,
      ⟨892,4714,4673⟩,⟨896,4844,4771⟩,⟨900,4974,4872⟩,⟨904,5105,4977⟩,⟨908,5236,5085⟩,
      ⟨912,5368,5198⟩,⟨916,5501,5316⟩,⟨920,5633,5436⟩,⟨924,5766,5562⟩,⟨928,5899,5691⟩,
      ⟨932,6031,5824⟩,⟨936,6164,5961⟩,⟨940,6296,6102⟩,⟨944,6428,6247⟩,⟨948,6559,6395⟩,
      ⟨952,6690,6547⟩,⟨956,6821,6703⟩,⟨960,6951,6863⟩,⟨964,7080,7025⟩,⟨968,7209,7192⟩,
      ⟨972,7337,7361⟩,⟨976,7464,7533⟩,⟨980,7591,7709⟩,⟨984,7716,7886⟩,⟨988,7841,8067⟩,
      ⟨992,7965,8250⟩,⟨996,8088,8436⟩,⟨1000,8211,8625⟩,⟨1004,8332,8814⟩,⟨1008,8453,9007⟩,
      ⟨1012,8572,9199⟩,⟨1016,8691,9395⟩,⟨1020,8809,9592⟩,⟨1024,8926,9790⟩,
      ⟨1028,9043,9992⟩,⟨1036,9273,10396⟩,⟨1044,9499,10801⟩,⟨1052,9723,11213⟩,
      ⟨1060,9943,11625⟩,⟨1068,10161,12041⟩]⟩

private theorem early1144 : Covers earlyProfile 22 1144 1167 1304 :=
    cover early1144Table
        [492,800,1080,1220,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1167Table : Table :=
    ⟨earlyProfile, 1167, earlyCuts 1839 3595489645,
     [⟨0,626,9539⟩,⟨128,663,7502⟩,⟨256,705,5935⟩,⟨384,757,4780⟩,⟨512,831,3946⟩,⟨620,945,3441⟩,
      ⟨660,1020,3299⟩,⟨684,1086,3230⟩,⟨704,1153,3181⟩,⟨720,1227,3153⟩,⟨736,1312,3131⟩,
      ⟨748,1396,3125⟩,⟨756,1460,3125⟩,⟨764,1528,3127⟩,⟨772,1602,3132⟩,⟨780,1688,3143⟩,
      ⟨788,1830,3184⟩,⟨796,1983,3231⟩,⟨800,2062,3256⟩,⟨804,2145,3284⟩,⟨808,2229,3313⟩,
      ⟨812,2317,3345⟩,⟨816,2407,3379⟩,⟨820,2499,3414⟩,⟨824,2594,3451⟩,⟨828,2692,3492⟩,
      ⟨832,2791,3533⟩,⟨836,2894,3578⟩,⟨840,2998,3625⟩,⟨844,3105,3675⟩,⟨848,3215,3728⟩,
      ⟨852,3326,3782⟩,⟨856,3440,3841⟩,⟨860,3555,3901⟩,⟨864,3673,3966⟩,⟨868,3793,4034⟩,
      ⟨872,3914,4104⟩,⟨876,4037,4178⟩,⟨880,4161,4255⟩,⟨884,4287,4336⟩,⟨888,4414,4421⟩,
      ⟨892,4542,4509⟩,⟨896,4672,4601⟩,⟨900,4802,4697⟩,⟨904,4934,4797⟩,⟨908,5066,4901⟩,
      ⟨912,5198,5008⟩,⟨916,5331,5120⟩,⟨920,5465,5236⟩,⟨924,5598,5355⟩,⟨928,5732,5479⟩,
      ⟨932,5866,5608⟩,⟨936,6000,5740⟩,⟨940,6134,5876⟩,⟨944,6267,6016⟩,⟨948,6400,6159⟩,
      ⟨952,6533,6308⟩,⟨956,6666,6460⟩,⟨960,6797,6614⟩,⟨964,6929,6774⟩,⟨968,7059,6936⟩,
      ⟨972,7189,7102⟩,⟨976,7318,7270⟩,⟨980,7447,7444⟩,⟨984,7575,7620⟩,⟨988,7701,7796⟩,
      ⟨992,7827,7977⟩,⟨996,7953,8162⟩,⟨1000,8077,8347⟩,⟨1004,8200,8535⟩,⟨1008,8323,8726⟩,
      ⟨1012,8444,8918⟩,⟨1016,8565,9112⟩,⟨1020,8685,9309⟩,⟨1024,8804,9507⟩,
      ⟨1028,8922,9706⟩,⟨1032,9039,9906⟩,⟨1040,9271,10312⟩,⟨1048,9500,10723⟩,
      ⟨1056,9725,11135⟩,⟨1064,9947,11550⟩,⟨1072,10166,11968⟩]⟩

private theorem early1167 : Covers earlyProfile 22 1167 1193 1304 :=
    cover early1167Table
        [488,792,1076,1220,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1193Table : Table :=
    ⟨earlyProfile, 1193, earlyCuts 1865 3269616453,
     [⟨0,626,9539⟩,⟨128,663,7502⟩,⟨256,705,5935⟩,⟨384,755,4778⟩,⟨512,826,3942⟩,⟨620,934,3435⟩,
      ⟨660,1003,3290⟩,⟨688,1075,3207⟩,⟨708,1139,3157⟩,⟨724,1210,3128⟩,⟨740,1293,3105⟩,
      ⟨752,1370,3095⟩,⟨760,1432,3094⟩,⟨768,1499,3096⟩,⟨776,1571,3100⟩,⟨784,1647,3106⟩,
      ⟨792,1775,3138⟩,⟨800,1925,3183⟩,⟨804,2004,3208⟩,⟨808,2085,3234⟩,⟨812,2169,3262⟩,
      ⟨816,2255,3292⟩,⟨820,2344,3324⟩,⟨824,2435,3358⟩,⟨828,2530,3394⟩,⟨832,2626,3432⟩,
      ⟨836,2725,3473⟩,⟨840,2827,3516⟩,⟨844,2931,3561⟩,⟨848,3038,3609⟩,⟨852,3147,3660⟩,
      ⟨856,3258,3713⟩,⟨860,3371,3769⟩,⟨864,3487,3829⟩,⟨868,3604,3890⟩,⟨872,3724,3956⟩,
      ⟨876,3845,4024⟩,⟨880,3968,4096⟩,⟨884,4093,4171⟩,⟨888,4220,4251⟩,⟨892,4347,4333⟩,
      ⟨896,4476,4419⟩,⟨900,4607,4510⟩,⟨904,4738,4603⟩,⟨908,4870,4701⟩,⟨912,5003,4802⟩,
      ⟨916,5137,4908⟩,⟨920,5271,5018⟩,⟨924,5406,5132⟩,⟨928,5541,5250⟩,⟨932,5676,5372⟩,
      ⟨936,5811,5498⟩,⟨940,5946,5628⟩,⟨944,6081,5762⟩,⟨948,6216,5901⟩,⟨952,6351,6044⟩,
      ⟨956,6485,6190⟩,⟨960,6619,6340⟩,⟨964,6753,6496⟩,⟨968,6885,6652⟩,⟨972,7018,6815⟩,
      ⟨976,7149,6979⟩,⟨980,7280,7148⟩,⟨984,7410,7320⟩,⟨988,7539,7494⟩,⟨992,7667,7672⟩,
      ⟨996,7795,7853⟩,⟨1000,7921,8036⟩,⟨1004,8047,8222⟩,⟨1008,8172,8411⟩,
      ⟨1012,8296,8602⟩,⟨1016,8419,8795⟩,⟨1020,8541,8989⟩,⟨1024,8662,9186⟩,
      ⟨1028,8782,9384⟩,⟨1032,8902,9585⟩,⟨1036,9020,9786⟩,⟨1040,9138,9990⟩,
      ⟨1048,9370,10398⟩,⟨1056,9599,10811⟩,⟨1064,9825,11229⟩,⟨1072,10047,11646⟩,
      ⟨1080,10267,12069⟩]⟩

private theorem early1193 : Covers earlyProfile 22 1193 1225 1304 :=
    cover early1193Table
        [484,785,1072,1216,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1225Table : Table :=
    ⟨earlyProfile, 1225, earlyCuts 1897 2907216479,
     [⟨0,625,9537⟩,⟨128,662,7500⟩,⟨256,704,5934⟩,⟨384,754,4777⟩,⟨512,822,3939⟩,⟨632,939,3381⟩,
      ⟨672,1010,3241⟩,⟨696,1072,3172⟩,⟨716,1135,3122⟩,⟨732,1205,3093⟩,⟨748,1286,3070⟩,
      ⟨760,1363,3060⟩,⟨768,1425,3059⟩,⟨776,1491,3060⟩,⟨784,1561,3063⟩,⟨792,1638,3070⟩,
      ⟨800,1764,3101⟩,⟨808,1914,3144⟩,⟨812,1993,3168⟩,⟨816,2075,3195⟩,⟨820,2160,3223⟩,
      ⟨824,2247,3253⟩,⟨828,2337,3284⟩,⟨832,2429,3318⟩,⟨836,2524,3354⟩,⟨840,2622,3392⟩,
      ⟨844,2722,3432⟩,⟨848,2825,3475⟩,⟨852,2930,3520⟩,⟨856,3038,3568⟩,⟨860,3148,3618⟩,
      ⟨864,3260,3671⟩,⟨868,3375,3728⟩,⟨872,3492,3787⟩,⟨876,3611,3849⟩,⟨880,3732,3914⟩,
      ⟨884,3855,3983⟩,⟨888,3980,4055⟩,⟨892,4106,4130⟩,⟨896,4234,4209⟩,⟨900,4364,4292⟩,
      ⟨904,4495,4379⟩,⟨908,4627,4469⟩,⟨912,4760,4563⟩,⟨916,4894,4661⟩,⟨920,5028,4763⟩,
      ⟨924,5164,4869⟩,⟨928,5300,4980⟩,⟨932,5436,5094⟩,⟨936,5573,5213⟩,⟨940,5710,5336⟩,
      ⟨944,5847,5463⟩,⟨948,5984,5595⟩,⟨952,6121,5731⟩,⟨956,6257,5869⟩,⟨960,6394,6014⟩,
      ⟨964,6529,6161⟩,⟨968,6665,6313⟩,⟨972,6800,6469⟩,⟨976,6934,6628⟩,⟨980,7067,6791⟩,
      ⟨984,7200,6958⟩,⟨988,7332,7127⟩,⟨992,7464,7302⟩,⟨996,7594,7478⟩,⟨1000,7724,7659⟩,
      ⟨1004,7852,7840⟩,⟨1008,7980,8026⟩,⟨1012,8107,8214⟩,⟨1016,8233,8405⟩,
      ⟨1020,8358,8598⟩,⟨1024,8482,8793⟩,⟨1028,8605,8989⟩,⟨1032,8727,9188⟩,
      ⟨1036,8848,9388⟩,⟨1040,8968,9590⟩,⟨1044,9087,9793⟩,⟨1048,9206,9999⟩,
      ⟨1056,9439,10410⟩,⟨1064,9670,10829⟩,⟨1072,9897,11249⟩,⟨1080,10120,11670⟩]⟩

private theorem early1225 : Covers earlyProfile 22 1225 1263 1304 :=
    cover early1225Table
        [476,772,1064,1216,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1263Table : Table :=
    ⟨earlyProfile, 1263, earlyCuts 1935 2526695371,
     [⟨0,625,9537⟩,⟨128,662,7500⟩,⟨256,703,5932⟩,⟨384,752,4775⟩,⟨512,817,3936⟩,⟨632,924,3372⟩,
      ⟨672,987,3229⟩,⟨700,1053,3146⟩,⟨720,1111,3094⟩,⟨736,1175,3062⟩,⟨752,1251,3037⟩,
      ⟨764,1316,3022⟩,⟨772,1374,3019⟩,⟨780,1436,3018⟩,⟨788,1502,3019⟩,⟨796,1574,3023⟩,
      ⟨804,1652,3030⟩,⟨808,1723,3049⟩,⟨812,1797,3069⟩,⟨816,1873,3091⟩,⟨820,1952,3115⟩,
      ⟨824,2033,3140⟩,⟨828,2117,3166⟩,⟨832,2204,3195⟩,⟨836,2294,3226⟩,⟨840,2386,3259⟩,
      ⟨844,2481,3293⟩,⟨848,2579,3330⟩,⟨852,2680,3370⟩,⟨856,2783,3411⟩,⟨860,2888,3455⟩,
      ⟨864,2997,3502⟩,⟨868,3107,3551⟩,⟨872,3221,3603⟩,⟨876,3336,3658⟩,⟨880,3454,3716⟩,
      ⟨884,3574,3777⟩,⟨888,3696,3841⟩,⟨892,3820,3908⟩,⟨896,3946,3979⟩,⟨900,4074,4053⟩,
      ⟨904,4204,4131⟩,⟨908,4335,4213⟩,⟨912,4467,4298⟩,⟨916,4601,4387⟩,⟨920,4736,4481⟩,
      ⟨924,4871,4577⟩,⟨928,5008,4679⟩,⟨932,5145,4784⟩,⟨936,5283,4894⟩,⟨940,5422,5008⟩,
      ⟨944,5560,5125⟩,⟨948,5699,5248⟩,⟨952,5838,5375⟩,⟨956,5977,5505⟩,⟨960,6116,5641⟩,
      ⟨964,6255,5781⟩,⟨968,6393,5924⟩,⟨972,6531,6072⟩,⟨976,6668,6223⟩,⟨980,6805,6379⟩,
      ⟨984,6942,6541⟩,⟨988,7077,6703⟩,⟨992,7212,6871⟩,⟨996,7346,7042⟩,⟨1000,7479,7216⟩,
      ⟨1004,7611,7393⟩,⟨1008,7742,7573⟩,⟨1012,7873,7758⟩,⟨1016,8002,7944⟩,
      ⟨1020,8131,8134⟩,⟨1024,8258,8325⟩,⟨1028,8385,8520⟩,⟨1032,8510,8716⟩,
      ⟨1036,8635,8915⟩,⟨1040,8758,9115⟩,⟨1044,8881,9318⟩,⟨1048,9002,9521⟩,
      ⟨1052,9123,9727⟩,⟨1056,9242,9932⟩,⟨1064,9479,10351⟩,⟨1072,9711,10771⟩,
      ⟨1080,9940,11195⟩,⟨1088,10166,11622⟩]⟩

private theorem early1263 : Covers earlyProfile 22 1263 1313 1304 :=
    cover early1263Table
        [468,752,1052,1208,1272,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1313Table : Table :=
    ⟨earlyProfile, 1313, earlyCuts 1985 2098109956,
     [⟨0,625,9537⟩,⟨128,662,7500⟩,⟨256,703,5932⟩,⟨384,750,4773⟩,⟨512,811,3931⟩,⟨632,908,3363⟩,
      ⟨680,976,3189⟩,⟨708,1038,3106⟩,⟨728,1092,3053⟩,⟨744,1149,3019⟩,⟨760,1220,2992⟩,
      ⟨772,1281,2975⟩,⟨780,1331,2969⟩,⟨788,1390,2966⟩,⟨796,1453,2966⟩,⟨804,1521,2968⟩,
      ⟨812,1594,2972⟩,⟨820,1697,2990⟩,⟨824,1771,3010⟩,⟨828,1847,3031⟩,⟨832,1927,3054⟩,
      ⟨836,2009,3079⟩,⟨840,2094,3106⟩,⟨844,2181,3133⟩,⟨848,2272,3164⟩,⟨852,2365,3196⟩,
      ⟨856,2461,3230⟩,⟨860,2560,3266⟩,⟨864,2662,3305⟩,⟨868,2767,3346⟩,⟨872,2874,3390⟩,
      ⟨876,2984,3436⟩,⟨880,3096,3484⟩,⟨884,3211,3536⟩,⟨888,3328,3590⟩,⟨892,3448,3647⟩,
      ⟨896,3570,3708⟩,⟨900,3695,3772⟩,⟨904,3821,3839⟩,⟨908,3949,3909⟩,⟨912,4080,3983⟩,
      ⟨916,4212,4061⟩,⟨920,4345,4142⟩,⟨924,4480,4227⟩,⟨928,4616,4316⟩,⟨932,4754,4410⟩,
      ⟨936,4892,4507⟩,⟨940,5032,4609⟩,⟨944,5172,4715⟩,⟨948,5312,4824⟩,⟨952,5454,4939⟩,
      ⟨956,5595,5057⟩,⟨960,5737,5181⟩,⟨964,5879,5309⟩,⟨968,6020,5440⟩,⟨972,6162,5577⟩,
      ⟨976,6303,5717⟩,⟨980,6444,5863⟩,⟨984,6584,6011⟩,⟨988,6724,6165⟩,⟨992,6864,6324⟩,
      ⟨996,7002,6485⟩,⟨1000,7140,6651⟩,⟨1004,7277,6820⟩,⟨1008,7413,6993⟩,
      ⟨1012,7548,7169⟩,⟨1016,7683,7350⟩,⟨1020,7816,7533⟩,⟨1024,7948,7719⟩,
      ⟨1028,8080,7909⟩,⟨1032,8210,8101⟩,⟨1036,8339,8295⟩,⟨1040,8467,8491⟩,
      ⟨1044,8594,8690⟩,⟨1048,8720,8892⟩,⟨1052,8845,9095⟩,⟨1056,8969,9300⟩,
      ⟨1060,9092,9507⟩,⟨1064,9214,9715⟩,⟨1068,9335,9925⟩,⟨1076,9574,10349⟩,
      ⟨1084,9809,10776⟩,⟨1092,10040,11205⟩,⟨1100,10268,11638⟩]⟩

private theorem early1313 : Covers earlyProfile 22 1313 1380 1304 :=
    cover early1313Table
        [456,727,1036,1204,1268,1292,1300,1304]
        (by decide +kernel) (by decide +kernel)

private def early1380Table : Table :=
    ⟨earlyProfile, 1380, earlyCuts 2052 1631764484,
     [⟨0,625,9537⟩,⟨128,661,7498⟩,⟨256,702,5931⟩,⟨384,748,4771⟩,⟨512,806,3927⟩,⟨640,898,3321⟩,
      ⟨684,952,3160⟩,⟨712,1005,3073⟩,⟨736,1062,3008⟩,⟨752,1109,2970⟩,⟨768,1173,2940⟩,
      ⟨780,1227,2921⟩,⟨792,1288,2905⟩,⟨800,1342,2901⟩,⟨808,1401,2899⟩,⟨816,1465,2899⟩,
      ⟨824,1534,2901⟩,⟨832,1608,2905⟩,⟨836,1662,2915⟩,⟨840,1736,2934⟩,⟨844,1813,2955⟩,
      ⟨848,1893,2977⟩,⟨852,1976,3001⟩,⟨856,2062,3027⟩,⟨860,2150,3054⟩,⟨864,2242,3084⟩,
      ⟨868,2336,3115⟩,⟨872,2434,3148⟩,⟨876,2534,3184⟩,⟨880,2638,3222⟩,⟨884,2744,3262⟩,
      ⟨888,2853,3304⟩,⟨892,2965,3350⟩,⟨896,3079,3397⟩,⟨900,3197,3448⟩,⟨904,3317,3502⟩,
      ⟨908,3439,3559⟩,⟨912,3564,3618⟩,⟨916,3691,3681⟩,⟨920,3821,3748⟩,⟨924,3952,3818⟩,
      ⟨928,4086,3892⟩,⟨932,4221,3969⟩,⟨936,4358,4050⟩,⟨940,4496,4135⟩,⟨944,4636,4224⟩,
      ⟨948,4777,4317⟩,⟨952,4919,4414⟩,⟨956,5062,4516⟩,⟨960,5206,4622⟩,⟨964,5351,4733⟩,
      ⟨968,5496,4849⟩,⟨972,5641,4968⟩,⟨976,5786,5092⟩,⟨980,5932,5221⟩,⟨984,6077,5354⟩,
      ⟨988,6222,5492⟩,⟨992,6367,5634⟩,⟨996,6512,5782⟩,⟨1000,6655,5932⟩,⟨1004,6799,6089⟩,
      ⟨1008,6941,6248⟩,⟨1012,7083,6413⟩,⟨1016,7224,6581⟩,⟨1020,7364,6753⟩,
      ⟨1024,7503,6929⟩,⟨1028,7641,7109⟩,⟨1032,7778,7292⟩,⟨1036,7914,7478⟩,
      ⟨1040,8049,7668⟩,⟨1044,8183,7861⟩,⟨1048,8316,8057⟩,⟨1052,8447,8254⟩,
      ⟨1056,8578,8456⟩,⟨1060,8707,8659⟩,⟨1064,8835,8863⟩,⟨1068,8962,9071⟩,
      ⟨1072,9088,9280⟩,⟨1076,9213,9491⟩,⟨1080,9337,9704⟩,⟨1088,9581,10132⟩,
      ⟨1096,9821,10564⟩,⟨1104,10057,11001⟩,⟨1112,10289,11439⟩]⟩

private theorem early1380 : Covers earlyProfile 22 1380 1408 1304 :=
    cover early1380Table
        [456,732,1048,1220,1288,1304]
        (by decide +kernel) (by decide +kernel)

private theorem earlyMain : Covers earlyProfile 22 688 1408 1304 :=
    Covers.join
        (Covers.join
            (Covers.join
                (Covers.join early688 early783)
                (Covers.join early845 (Covers.join early890 early925)))
            (Covers.join
                (Covers.join early953 (Covers.join early977 early998))
                (Covers.join early1017 (Covers.join early1035 early1052))))
        (Covers.join
            (Covers.join
                (Covers.join early1069 early1086)
                (Covers.join early1104 (Covers.join early1123 early1144)))
            (Covers.join
                (Covers.join early1167 (Covers.join early1193 early1225))
                (Covers.join early1263 (Covers.join early1313 early1380))))

private def late496Table : Table :=
    ⟨lateProfile, 496, lateCuts 1232 7866008389,
     [⟨0,539,9341⟩,⟨128,563,7322⟩,⟨256,595,5786⟩,⟨384,644,4667⟩,⟨512,744,3881⟩,
      ⟨640,1028,3396⟩,⟨768,2612,3753⟩,⟨836,4391,4798⟩,⟨876,5598,5844⟩,⟨908,6577,6932⟩,
      ⟨940,7533,8218⟩,⟨968,8338,9466⟩,⟨996,9111,10791⟩,⟨1020,9748,11962⟩,
      ⟨1044,10364,13151⟩,⟨1068,10960,14343⟩,⟨1092,11538,15529⟩,⟨1120,12194,16906⟩,
      ⟨1152,12921,18456⟩]⟩

private theorem late496 : Covers lateProfile 21 496 708 1792 :=
    cover late496Table
        [620,976,1204,1328,1400,1448,1484,1516,1548,1588,1660,1792]
        (by decide +kernel) (by decide +kernel)

private def late708Table : Table :=
    ⟨lateProfile, 708, lateCuts 1444 3070879013,
     [⟨0,538,9338⟩,⟨128,560,7316⟩,⟨256,586,5774⟩,⟨384,620,4644⟩,⟨512,675,3831⟩,⟨640,808,3271⟩,
      ⟨768,1366,3031⟩,⟨856,3140,3634⟩,⟨892,4219,4223⟩,⟨920,5142,4880⟩,⟨944,5957,5601⟩,
      ⟨968,6768,6469⟩,⟨992,7559,7473⟩,⟨1012,8196,8394⟩,⟨1032,8809,9372⟩,
      ⟨1052,9399,10391⟩,⟨1072,9967,11433⟩,⟨1092,10516,12492⟩,⟨1112,11046,13552⟩,
      ⟨1136,11661,14820⟩,⟨1160,12255,16075⟩,⟨1188,12927,17522⟩]⟩

private theorem late708 : Covers lateProfile 21 708 768 1792 :=
    cover late708Table
        [676,1084,1312,1424,1484,1520,1544,1560,1572,1584,1592,1600,1608,1616,1624,1632,1640,
         1652,1664,1684,1716,1792]
        (by decide +kernel) (by decide +kernel)

private theorem lateExtra : Covers lateProfile 21 496 768 1792 :=
    Covers.join late496 late708

private def late768Table : Table :=
    ⟨lateProfile, 768, lateCuts 1504 2341791312,
     [⟨0,538,9338⟩,⟨128,559,7315⟩,⟨256,584,5772⟩,⟨384,616,4640⟩,⟨512,665,3824⟩,⟨640,773,3251⟩,
      ⟨768,1187,2947⟩,⟨808,1625,3002⟩,⟨828,2004,3109⟩,⟨844,2356,3225⟩,⟨860,2752,3375⟩,
      ⟨876,3190,3563⟩,⟨888,3545,3734⟩,⟨900,3918,3933⟩,⟨912,4308,4164⟩,⟨924,4712,4430⟩,
      ⟨936,5124,4730⟩,⟨944,5403,4953⟩,⟨952,5682,5191⟩,⟨960,5963,5449⟩,⟨968,6242,5721⟩,
      ⟨976,6521,6013⟩,⟨984,6798,6321⟩,⟨992,7071,6643⟩,⟨1000,7342,6981⟩,⟨1008,7610,7334⟩,
      ⟨1016,7874,7700⟩,⟨1028,8262,8268⟩,⟨1040,8641,8859⟩,⟨1052,9011,9468⟩,
      ⟨1064,9372,10091⟩,⟨1076,9724,10723⟩,⟨1088,10069,11365⟩,⟨1104,10516,12225⟩,
      ⟨1120,10950,13088⟩,⟨1136,11373,13950⟩]⟩

private theorem late768 : Covers lateProfile 21 768 883 1472 :=
    cover late768Table
        [656,1088,1312,1408,1448,1464,1472]
        (by decide +kernel) (by decide +kernel)

private def late883Table : Table :=
    ⟨lateProfile, 883, lateCuts 1619 1384625590,
     [⟨0,537,9336⟩,⟨128,559,7315⟩,⟨256,583,5770⟩,⟨384,611,4635⟩,⟨512,651,3814⟩,⟨640,726,3226⟩,
      ⟨768,970,2850⟩,⟨820,1293,2810⟩,⟨844,1597,2858⟩,⟨860,1906,2939⟩,⟨876,2262,3046⟩,
      ⟨892,2666,3186⟩,⟨904,3000,3315⟩,⟨916,3360,3470⟩,⟨928,3743,3652⟩,⟨936,4010,3791⟩,
      ⟨944,4284,3944⟩,⟨952,4566,4114⟩,⟨960,4852,4299⟩,⟨968,5143,4502⟩,⟨976,5437,4723⟩,
      ⟨984,5732,4963⟩,⟨992,6028,5221⟩,⟨1000,6323,5498⟩,⟨1008,6616,5793⟩,⟨1016,6907,6106⟩,
      ⟨1024,7195,6437⟩,⟨1032,7479,6784⟩,⟨1040,7760,7148⟩,⟨1048,8035,7524⟩,
      ⟨1056,8306,7913⟩,⟨1064,8573,8315⟩,⟨1072,8834,8724⟩,⟨1080,9091,9144⟩,
      ⟨1088,9343,9569⟩,⟨1100,9713,10219⟩,⟨1112,10074,10880⟩,⟨1124,10425,11545⟩,
      ⟨1140,10880,12436⟩,⟨1156,11321,13327⟩]⟩

private theorem late883 : Covers lateProfile 21 883 974 1472 :=
    cover late883Table
        [660,1104,1332,1420,1456,1468,1472]
        (by decide +kernel) (by decide +kernel)

private def late974Table : Table :=
    ⟨lateProfile, 974, lateCuts 1710 908498811,
     [⟨0,537,9336⟩,⟨128,558,7313⟩,⟨256,582,5769⟩,⟨384,609,4633⟩,⟨512,644,3809⟩,⟨640,703,3214⟩,
      ⟨768,867,2806⟩,⟨836,1174,2710⟩,⟨864,1455,2732⟩,⟨880,1727,2791⟩,⟨896,2069,2883⟩,
      ⟨908,2359,2971⟩,⟨920,2678,3078⟩,⟨932,3027,3207⟩,⟨940,3274,3307⟩,⟨948,3533,3420⟩,
      ⟨956,3803,3546⟩,⟨964,4082,3686⟩,⟨972,4370,3842⟩,⟨980,4664,4014⟩,⟨988,4964,4204⟩,
      ⟨996,5268,4412⟩,⟨1004,5575,4639⟩,⟨1012,5883,4885⟩,⟨1020,6191,5151⟩,
      ⟨1028,6498,5438⟩,⟨1036,6803,5744⟩,⟨1044,7104,6068⟩,⟨1052,7402,6411⟩,
      ⟨1060,7695,6771⟩,⟨1068,7984,7148⟩,⟨1076,8267,7538⟩,⟨1084,8545,7942⟩,
      ⟨1092,8818,8358⟩,⟨1100,9085,8782⟩,⟨1108,9348,9217⟩,⟨1116,9605,9657⟩,
      ⟨1124,9857,10103⟩,⟨1136,10226,10778⟩,⟨1148,10586,11463⟩,⟨1164,11051,12378⟩,
      ⟨1180,11501,13293⟩]⟩

private theorem late974 : Covers lateProfile 21 974 1059 1472 :=
    cover late974Table
        [649,1104,1340,1428,1460,1468,1472]
        (by decide +kernel) (by decide +kernel)

private def late1059Table : Table :=
    ⟨lateProfile, 1059, lateCuts 1795 610169619,
     [⟨0,537,9336⟩,⟨128,558,7313⟩,⟨256,581,5768⟩,⟨384,607,4631⟩,⟨512,639,3806⟩,⟨640,688,3206⟩,
      ⟨768,809,2782⟩,⟨848,1062,2630⟩,⟨876,1273,2625⟩,⟨896,1521,2658⟩,⟨912,1839,2732⟩,
      ⟨924,2113,2805⟩,⟨936,2417,2895⟩,⟨944,2638,2966⟩,⟨952,2873,3048⟩,⟨960,3121,3140⟩,
      ⟨968,3381,3243⟩,⟨976,3654,3360⟩,⟨984,3938,3490⟩,⟨992,4231,3636⟩,⟨1000,4533,3799⟩,
      ⟨1008,4842,3979⟩,⟨1016,5156,4177⟩,⟨1024,5473,4395⟩,⟨1032,5793,4633⟩,
      ⟨1040,6113,4891⟩,⟨1048,6432,5171⟩,⟨1056,6749,5471⟩,⟨1064,7063,5791⟩,
      ⟨1072,7374,6133⟩,⟨1080,7679,6492⟩,⟨1088,7979,6869⟩,⟨1096,8274,7263⟩,
      ⟨1104,8562,7670⟩,⟨1112,8845,8091⟩,⟨1120,9122,8522⟩,⟨1128,9393,8963⟩,
      ⟨1136,9659,9413⟩,⟨1144,9919,9868⟩,⟨1152,10173,10327⟩,⟨1164,10546,11024⟩,
      ⟨1176,10908,11724⟩,⟨1192,11377,12663⟩]⟩

private theorem late1059 : Covers lateProfile 21 1059 1152 1472 :=
    cover late1059Table
        [633,1096,1344,1432,1460,1468,1472]
        (by decide +kernel) (by decide +kernel)

private def late1152Table : Table :=
    ⟨lateProfile, 1152, lateCuts 1888 392795984,
     [⟨0,537,9336⟩,⟨128,558,7313⟩,⟨256,581,5768⟩,⟨384,606,4630⟩,⟨512,636,3804⟩,⟨640,678,3200⟩,
      ⟨768,766,2764⟩,⟨864,992,2558⟩,⟨896,1190,2537⟩,⟨916,1392,2552⟩,⟨932,1656,2601⟩,
      ⟨944,1916,2662⟩,⟨952,2108,2712⟩,⟨960,2314,2769⟩,⟨968,2536,2835⟩,⟨976,2772,2911⟩,
      ⟨984,3023,2997⟩,⟨992,3288,3094⟩,⟨1000,3567,3205⟩,⟨1008,3858,3330⟩,⟨1016,4159,3469⟩,
      ⟨1024,4471,3626⟩,⟨1032,4790,3799⟩,⟨1040,5116,3993⟩,⟨1048,5446,4205⟩,
      ⟨1056,5778,4439⟩,⟨1064,6112,4695⟩,⟨1072,6444,4971⟩,⟨1080,6775,5271⟩,
      ⟨1088,7102,5592⟩,⟨1096,7425,5935⟩,⟨1104,7742,6297⟩,⟨1112,8054,6679⟩,
      ⟨1120,8360,7079⟩,⟨1128,8659,7494⟩,⟨1136,8951,7923⟩,⟨1144,9237,8364⟩,
      ⟨1152,9517,8816⟩,⟨1160,9790,9275⟩,⟨1168,10057,9741⟩,⟨1176,10319,10214⟩,
      ⟨1188,10701,10929⟩,⟨1200,11071,11646⟩,⟨1216,11549,12607⟩]⟩

private theorem late1152 : Covers lateProfile 21 1152 1268 1472 :=
    cover late1152Table
        [607,1072,1340,1432,1460,1468,1472]
        (by decide +kernel) (by decide +kernel)

private def late1268Table : Table :=
    ⟨lateProfile, 1268, lateCuts 2004 225134457,
     [⟨0,537,9336⟩,⟨128,558,7313⟩,⟨256,580,5766⟩,⟨384,605,4629⟩,⟨512,634,3802⟩,⟨640,669,3196⟩,
      ⟨768,733,2751⟩,⟨892,955,2468⟩,⟨924,1124,2439⟩,⟨944,1292,2442⟩,⟨960,1505,2470⟩,
      ⟨968,1668,2503⟩,⟨976,1846,2543⟩,⟨984,2040,2589⟩,⟨992,2249,2643⟩,⟨1000,2475,2705⟩,
      ⟨1008,2718,2778⟩,⟨1016,2976,2860⟩,⟨1024,3250,2954⟩,⟨1032,3539,3060⟩,
      ⟨1040,3842,3181⟩,⟨1048,4157,3318⟩,⟨1056,4483,3471⟩,⟨1064,4818,3643⟩,
      ⟨1072,5159,3834⟩,⟨1080,5506,4047⟩,⟨1088,5855,4281⟩,⟨1096,6205,4538⟩,
      ⟨1104,6555,4819⟩,⟨1112,6901,5122⟩,⟨1120,7244,5450⟩,⟨1128,7582,5801⟩,
      ⟨1136,7913,6172⟩,⟨1144,8238,6565⟩,⟨1152,8555,6976⟩,⟨1160,8866,7406⟩,
      ⟨1168,9168,7848⟩,⟨1176,9464,8305⟩,⟨1184,9752,8771⟩,⟨1192,10033,9246⟩,
      ⟨1200,10308,9729⟩,⟨1208,10576,10217⟩,⟨1220,10967,10954⟩,⟨1232,11345,11694⟩]⟩

private theorem late1268 : Covers lateProfile 21 1268 1408 1472 :=
    cover late1268Table
        [571,1032,1332,1436,1468,1472]
        (by decide +kernel) (by decide +kernel)

private theorem lateMain : Covers lateProfile 21 768 1408 1472 :=
    Covers.join
        (Covers.join late768 (Covers.join late883 late974))
        (Covers.join late1059 (Covers.join late1152 late1268))

/- Conclude the six field types with the original open and closed
endpoints. In particular, the length split in the fourth-contact tests
uses the extra rows all the way through displacement seven. -/

private theorem third_applies (ha : Level.third.minimum ≤ a) :
        thirdProfile.applies Level.third a := by
    refine ⟨le_trans ?_ ha,?_⟩ <;>
        norm_num [thirdProfile,Level.third,point,mem_Icc]

private theorem late_applies (ha : Level.late.minimum ≤ a) :
        lateProfile.applies Level.late a := by
    refine ⟨le_trans ?_ ha,?_⟩ <;>
        norm_num [lateProfile,Level.late,point,mem_Icc]

private theorem shared_first {c : ℝ} (hp : thirdProfile.applies j a)
        (hoff : 2.5 < c-a) (hr : b-c < 5.5) (hρ : j.risk ≤ 0.22)
        (hd : d ∈ Icc (0.688 : ℝ) (11/8)) : j.banned a b c d := by
    have h : j.risk ≤ ((22 : ℤ) : ℝ)/100 := by push_cast; linarith
    have u : d ∈ Icc (point 176) (point 352) := by
        obtain ⟨lo,hi⟩ := hd
        unfold point
        push_cast
        constructor <;> linarith
    left
    rcases le_or_gt (b-c) (point 608) with l|l
    · exact small (no_caps j a b) h l u
    rcases le_or_gt (b-c) (point 1060) with m|m
    · have fit : mediumTable.fits j a b := by
          refine ⟨hp,?_⟩
          change a + point 1248 < b
          unfold point at l ⊢
          push_cast at l ⊢
          linarith
      exact medium (Table.caps medium_ok fit) h m u
    have fit : largeTable.fits j a b := by
        refine ⟨hp,?_⟩
        change a + point 1700 < b
        unfold point at m ⊢
        push_cast at m ⊢
        linarith
    exact large (Table.caps large_ok fit) h (hr.le.trans (by norm_num [point])) u

theorem third_first (a b c d : ℝ)
        (ha : a ∈ Icc Level.third.minimum Level.third.maximum)
        (hc : c-a ∈ Ioo Level.third.offset Level.third.top)
        (hr : b-c ∈ Ioo 0 Level.third.length) (hd : d ∈ Icc Level.third.height (11/8)) :
        Level.third.banned a b c d := by
    apply shared_first (third_applies ha.1) _ hr.2 le_rfl hd
    exact lt_of_le_of_lt (by norm_num [Level.third]) hc.1

theorem early_first (a b c d : ℝ)
        (ha : a ∈ Icc Level.early.minimum Level.early.maximum)
        (hc : c-a ∈ Ioo Level.early.offset Level.early.top)
        (hr : b-c ∈ Ioo 0 Level.early.length) (hd : d ∈ Icc Level.early.height (11/8)) :
        Level.early.banned a b c d := by
    have hp : thirdProfile.applies Level.early a := by
        refine ⟨le_trans ?_ ha.1,?_⟩ <;>
            norm_num [thirdProfile,Level.early,point,mem_Icc]
    apply shared_first hp _ hr.2 le_rfl hd
    exact lt_of_le_of_lt (by norm_num [Level.early]) hc.1

theorem late_first (a b c d : ℝ)
        (ha : a ∈ Icc Level.late.minimum Level.late.maximum)
        (hc : c-a ∈ Ioo Level.late.offset Level.late.top)
        (hr : b-c ∈ Ioo 0 Level.late.length) (hd : d ∈ Icc Level.late.height (11/8)) :
        Level.late.banned a b c d := by
    have fit : fourthTable.fits Level.late a b := by
        refine ⟨late_applies ha.1,?_⟩
        change a + point 736 < b
        norm_num [point]
        have k : 2.875 < c-a := hc.1
        linarith only [k,hr.1]
    left
    apply fourth (Table.caps fourth_ok fit) (by norm_num [Level.late])
        (hr.2.le.trans (by norm_num [Level.late,point]))
    have l : 0.64 ≤ d := hd.1
    unfold point
    push_cast
    constructor <;> linarith only [l,hd.2]

theorem third_last (a b c d : ℝ)
        (ha : a ∈ Icc Level.third.minimum Level.third.maximum)
        (hc : c-a ∈ Ioo Level.third.offset Level.third.top)
        (hr : b-c ∈ Ioo 1.915 Level.third.length) (hd : 11/8 < d)
        (upper : d ≤ 71/16 ∨ b-c ≤ 1.915) : Level.third.banned a b c d := by
    left
    apply thirdMain (third_applies ha.1) _ (by norm_num [Level.third])
    · exact ⟨lt_of_le_of_lt (by norm_num [point]) hr.1 |>.le,
          hr.2.le.trans (by norm_num [Level.third,point])⟩
    · exact ⟨hd,(upper.resolve_right (not_le.mpr hr.1)).trans (by norm_num [point])⟩
    have h : 2.5 < c-a := lt_of_le_of_lt (by norm_num [Level.third]) hc.1
    norm_num [thirdProfile,point]
    linarith only [h]

private theorem fourth_last {p : Profile} {risk lo mid stop : ℕ} {c : ℝ}
        (main : Covers p risk mid 1408 stop) (extra : Covers p risk lo mid 1792)
        (hp : p.applies j a) (hc : j.offset < c-a)
        (hρ : j.risk ≤ risk/100) (hmax : j.risk ≤ 0.22) (hq : point mid ≤ 3)
        (hr : b-c ∈ Icc (point lo) (point 1408)) (hd : 11/8 < d)
        (upper : d ≤ point stop ∨ b-c ≤ point mid) : j.banned a b c d := by
    have hb : a + point p.offset + (b-c) < b := by linarith only [hp.2.1,hc]
    rcases le_or_gt (b-c) (point mid) with h|h
    · rcases le_or_gt d 7 with k|k
      · exact .inl (extra hp hb hρ ⟨hr.1,h⟩ ⟨hd,k.trans (by norm_num [point])⟩)
      refine .inr (.inr ?_)
      have p₀ : 0 < d := by linarith
      nlinarith only [hmax,k,mul_le_mul_of_nonneg_left (h.trans hq) p₀.le,
          mul_pos p₀ (sub_pos.mpr k)]
    exact .inl (main hp hb hρ ⟨h.le,hr.2⟩ ⟨hd,upper.resolve_right (not_le.mpr h)⟩)

theorem early_last (a b c d : ℝ)
        (ha : a ∈ Icc Level.early.minimum Level.early.maximum)
        (hc : c-a ∈ Ioo Level.early.offset Level.early.top)
        (hr : b-c ∈ Ioo (30/16) Level.early.length) (hd : 11/8 < d)
        (upper : d ≤ 163/32 ∨ b-c ≤ 43/16) : Level.early.banned a b c d := by
    have hp : earlyProfile.applies Level.early a := by
        refine ⟨le_trans ?_ ha.1,?_⟩ <;>
            norm_num [earlyProfile,Level.early,point,mem_Icc]
    apply fourth_last earlyMain earlyExtra hp hc.1 (by norm_num [Level.early]) le_rfl
        (by norm_num [point]) _ hd
    · exact Or.imp (fun h => h.trans (by norm_num [point]))
          (fun h => h.trans (by norm_num [point])) upper
    exact ⟨le_trans (by norm_num [point]) hr.1.le,
        hr.2.le.trans (by norm_num [Level.early,point])⟩

theorem late_last (a b c d : ℝ)
        (ha : a ∈ Icc Level.late.minimum Level.late.maximum)
        (hc : c-a ∈ Ioo Level.late.offset Level.late.top)
        (hr : b-c ∈ Ioo (31/16) Level.late.length) (hd : 11/8 < d)
        (upper : d ≤ 5.75 ∨ b-c ≤ 3) : Level.late.banned a b c d := by
    apply fourth_last lateMain lateExtra (late_applies ha.1) hc.1
        (by norm_num [Level.late]) (by norm_num [Level.late]) (by norm_num [point]) _ hd
    · exact Or.imp (fun h => h.trans (by norm_num [point]))
          (fun h => h.trans (by norm_num [point])) upper
    exact ⟨le_trans (by norm_num [point]) hr.1.le,
        hr.2.le.trans (by norm_num [Level.late,point])⟩

end Witsenhausen.Anchor.Discharge.ExteriorRank
