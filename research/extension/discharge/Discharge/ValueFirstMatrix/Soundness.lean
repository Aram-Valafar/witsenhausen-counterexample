import Discharge.ValueFirstMatrix.EvalHelpers
import Discharge.ValueFirstMatrix.MomentsSound

/-! Soundness of the two interior quadrature rules used in both Gram matrices.
The center uses the odd part of the Gaussian derivative. Shifted bands
use a polynomial times an exponential and a separate reflected term.
All tabulated moments, rounding bounds and radii enter as explicit hypotheses.
The final comparisons are uniform over every allowed action. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Soundness

open Frozen NatKernel Data SiteEval Analytic EvalHelpers
noncomputable section

set_option maxHeartbeats 1800000


/-- Integrals of functions of the centered nominal signal. The same rule
handles the density moments and the reciprocal-curvature moments. -/
structure WeightedInterval where
  a : ℝ
  b : ℝ
  scale : ℝ
  weight : ℝ → ℝ
  signal : ℝ → ℝ
  ordered : a ≤ b
  positive : 0 ≤ scale
  cont : ContinuousOn weight (Icc a b)
  nonneg : ∀ x ∈ Icc a b, 0 ≤ weight x
  regular : Continuous signal
  bound : ∀ x ∈ Icc a b, |signal x| ≤ 14 / 100

namespace WeightedInterval

variable (I : WeightedInterval)

def avg (f : ℝ → ℝ) : ℝ :=
  I.scale * ∫ x in I.a..I.b, I.weight x * f (I.signal x)

def moment (m : ℕ) : ℝ := I.avg fun z => z ^ m

theorem integrable {f : ℝ → ℝ} (hf : Continuous f) :
    IntervalIntegrable (fun x => I.weight x * f (I.signal x)) volume I.a I.b := by
  apply ContinuousOn.intervalIntegrable
  rw [uIcc_of_le I.ordered]
  exact I.cont.mul (hf.comp I.regular).continuousOn

theorem mono {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g)
    (h : ∀ z, |z| ≤ 14 / 100 → f z ≤ g z) : I.avg f ≤ I.avg g :=
  mul_le_mul_of_nonneg_left
    (intervalIntegral.integral_mono_on I.ordered (I.integrable hf) (I.integrable hg)
      fun x hx => mul_le_mul_of_nonneg_left (h _ (I.bound x hx)) (I.nonneg x hx)) I.positive

theorem avg_nonneg {f : ℝ → ℝ} (hf : ∀ z, 0 ≤ f z) : 0 ≤ I.avg f :=
  mul_nonneg I.positive (intervalIntegral.integral_nonneg I.ordered fun x hx =>
    mul_nonneg (I.nonneg x hx) (hf _))

theorem add {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g) :
    I.avg (fun z => f z + g z) = I.avg f + I.avg g := by
  unfold avg
  simp only [mul_add, intervalIntegral.integral_add (I.integrable hf) (I.integrable hg)]

theorem sub {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g) :
    I.avg (fun z => f z - g z) = I.avg f - I.avg g := by
  unfold avg
  simp only [mul_sub, intervalIntegral.integral_sub (I.integrable hf) (I.integrable hg)]

theorem smul (r : ℝ) (f : ℝ → ℝ) :
    I.avg (fun z => r * f z) = r * I.avg f := by
  unfold avg
  simp_rw [mul_left_comm (I.weight _) r]
  rw [intervalIntegral.integral_const_mul, mul_left_comm]

theorem polynomial (n r : ℕ) (a : ℕ → ℝ) (t : ℝ) :
    I.avg (fun z => z ^ r * ∑ m ∈ Finset.range n, (t * z) ^ m * a m) =
      ∑ m ∈ Finset.range n, I.moment (m + r) * (t ^ m * a m) := by
  induction n with
  | zero => simp [avg]
  | succ n ih =>
    simp only [Finset.sum_range_succ, mul_add]
    rw [I.add (by fun_prop) (by fun_prop), ih]
    have e : (fun z : ℝ => z ^ r * ((t * z) ^ n * a n)) =
        fun z => (t ^ n * a n) * z ^ (n + r) := by
      funext z
      rw [pow_add, mul_pow]
      ring
    rw [e, I.smul, mul_comm]
    rfl

theorem estimate {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g)
    {r : ℕ} (h : ∀ z, |z| ≤ 14 / 100 → |f z - g z| ≤ 2 / 10 ^ 9) :
    |I.avg (fun z => z ^ r * f z) - I.avg (fun z => z ^ r * g z)| ≤
      (2 * (14 / 100 : ℝ) ^ r / 10 ^ 9) * I.moment 0 := by
  let C := 2 * (14 / 100 : ℝ) ^ r / 10 ^ 9
  have hfg (z : ℝ) (hz : |z| ≤ 14 / 100) :
      |z ^ r * f z - z ^ r * g z| ≤ C := by
    rw [← mul_sub, abs_mul, abs_pow]
    refine (mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) hz r) (h z hz)
      (abs_nonneg _) (by positivity)).trans_eq ?_
    unfold C
    ring
  rw [← I.sub (by fun_prop) (by fun_prop), abs_le]
  change - (C * I.avg (fun z => z ^ 0)) ≤ _ ∧ _ ≤ C * I.avg (fun z => z ^ 0)
  rw [← neg_mul, ← I.smul, ← I.smul]
  constructor
  · apply I.mono (by fun_prop) (by fun_prop)
    intro z hz
    simpa only [pow_zero, mul_one] using (abs_le.mp (hfg z hz)).1
  · apply I.mono (by fun_prop) (by fun_prop)
    intro z hz
    simpa only [pow_zero, mul_one] using (abs_le.mp (hfg z hz)).2

end WeightedInterval

/-- One nominal piece, its two quadrature intervals, and the admissible
action tube. The inner interval supplies mass and the outer interval bounds
the change of the response. -/
structure Piece where
  S : Set ℝ
  box : ℝ → ℝ → Prop
  score : ℝ → ℝ → ℝ
  v : ℝ → ℝ
  center : ℝ
  kappa : ℝ → ℝ
  shift : ℕ
  rad : ℕ
  lo : ℝ
  hi : ℝ
  left : ℝ
  right : ℝ
  measurable : MeasurableSet S
  inside : Ioo lo hi ⊆ S
  outside : S ⊆ Ioo left right
  lo_hi : lo < hi
  left_right : left < right
  regular : Continuous v
  k_cont : Continuous kappa
  k_pos : ∀ x ∈ Icc left right, 0 < kappa x
  centered : ∀ x ∈ Icc left right, |v x - center| ≤ 14 / 100
  small_rad : val64 rad ≤ 1 / 100
  tube : ∀ x ∈ S, ∀ u, box x u → |u - v x| ≤ val64 rad
  charge : ∀ x ∈ S, ∀ u, box x u → kappa x * (u - v x)^2 ≤ score x u

namespace Piece

variable (P : Piece)

def inner : WeightedInterval where
  a := P.lo
  b := P.hi
  scale := Real.exp ((P.shift : ℝ) / 1000)
  weight x := sourcePDF x * Real.exp (-((P.v x - P.center)^2) / 2)
  signal x := P.v x - P.center
  ordered := P.lo_hi.le
  positive := (Real.exp_pos _).le
  cont := by
    have := P.regular
    unfold sourcePDF gaussianPDFReal
    fun_prop
  nonneg := fun x _ => mul_nonneg (sourcePDF_pos x).le (Real.exp_pos _).le
  regular := P.regular.sub continuous_const
  bound := by
    have h := Ioo_subset_Ioo_iff P.lo_hi |>.mp (P.inside.trans P.outside)
    exact fun x hx => P.centered x (Icc_subset_Icc h.1 h.2 hx)

def outer : WeightedInterval where
  a := P.left
  b := P.right
  scale := Real.exp ((P.shift : ℝ) / 1000)
  weight x := sourcePDF x * Real.exp (-((P.v x - P.center)^2)) / P.kappa x
  signal x := P.v x - P.center
  ordered := P.left_right.le
  positive := (Real.exp_pos _).le
  cont := by
    refine ContinuousOn.div ?_ P.k_cont.continuousOn fun x hx => (P.k_pos x hx).ne'
    have := P.regular
    unfold sourcePDF gaussianPDFReal
    fun_prop
  nonneg := fun x hx => div_nonneg
    (mul_nonneg (sourcePDF_pos x).le (Real.exp_pos _).le) (P.k_pos x hx).le
  regular := P.regular.sub continuous_const
  bound := P.centered

def change (y g x u : ℝ) := Frozen.residual y g u - Frozen.residual y g (P.v x)

theorem source_interval {a b : ℝ} (hab : a ≤ b) (f : ℝ → ℝ) :
    (∫ x in Ioo a b, f x ∂source) = ∫ x in a..b, f x * sourcePDF x := by
  haveI : NoAtoms source := noAtoms_gaussianReal (μ := 0) (v := 25) (by norm_num)
  rw [intervalIntegral.integral_of_le hab, ← integral_Ioc_eq_integral_Ioo,
      ← integral_indicator measurableSet_Ioc, ← integral_indicator measurableSet_Ioc]
  unfold source
  rw [integral_gaussianReal_eq_integral_smul (by norm_num : (25 : NNReal) ≠ 0)]
  congr 1
  ext x
  by_cases hx : x ∈ Ioc a b
  · simp [Set.indicator, hx, sourcePDF, smul_eq_mul, mul_comm]
  · simp [Set.indicator, hx]

/-- Converting inner quadrature into a lower bound needs only a pointwise
comparison on the smaller interval. -/
theorem floor_of_minorant {y C : ℝ} {f : ℝ → ℝ} (hf : Continuous f)
    (hC : 0 ≤ C) (hf0 : ∀ z, 0 ≤ f z)
    (h : ∀ x ∈ P.S, ∀ u, P.box x u →
      C * Real.exp (-((P.v x - P.center)^2) / 2) * f (P.v x - P.center) ≤ both y u) :
    ENNReal.ofReal (C * (∫ x in P.lo..P.hi, P.inner.weight x * f (P.inner.signal x))) ≤
      floorMass P.S P.box y := by
  let F := fun x => C * Real.exp (-((P.v x - P.center)^2) / 2) * f (P.v x - P.center)
  have hc : Continuous F := by
    have := P.regular
    unfold F
    fun_prop
  have h0 (x : ℝ) : 0 ≤ F x :=
    mul_nonneg (mul_nonneg hC (Real.exp_pos _).le) (hf0 _)
  have e : C * (∫ x in P.lo..P.hi, P.inner.weight x * f (P.inner.signal x)) =
      ∫ x in Ioo P.lo P.hi, F x ∂source := by
    rw [source_interval P.lo_hi.le, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun x _ => ?_
    dsimp only [inner, F]
    ring
  rw [e, ofReal_integral_eq_lintegral_ofReal
    (hc.integrableOn_Icc.mono_set Ioo_subset_Icc_self) (ae_of_all _ h0)]
  unfold floorMass
  refine le_trans ?_ (lintegral_mono_set P.inside)
  refine lintegral_mono_ae ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
  exact le_iInf fun ⟨u, hu⟩ => ENNReal.ofReal_le_ofReal (h x (P.inside hx) u hu)

end Piece

namespace WeightedInterval

variable (I : WeightedInterval)

theorem taylor_lower {ms : List SIv} {z : ℤ × ℤ} {t : ℝ}
    (hlen : ms.length = 20)
    (hm : ∀ i : Fin 20, (ms.getD i.val ⟨SNat.zero, SNat.zero⟩).mem
      (I.moment i.val / (i.val.factorial : ℝ)))
    (ht : zivMem z t) :
    val64 (zivPosDn (bandPSumLoop z ms zivOne zivZero)) ≤ I.avg (fun d => Real.exp (t * d)) := by
  let a (i : ℕ) := I.moment i / (i.factorial : ℝ)
  have hw (i : ℕ) (hi : i < ms.length) : ms[i].mem (a i) := by
    simpa only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi,
      Option.getD_some, a] using hm ⟨i, by omega⟩
  have h := bandPSumLoop_mem ht ms zivOne zivZero 1 0 a zivOne_mem zivZero_mem hw
  rw [hlen] at h
  refine (zivPosDn_le h).trans (max_le ?_ (I.avg_nonneg fun _ => (Real.exp_pos _).le))
  have e := I.polynomial 20 0 (fun m => 1 / (m.factorial : ℝ)) t
  simp only [pow_zero, one_mul, Nat.add_zero] at e
  simp only [zero_add, one_mul, a]
  refine le_trans (b := I.avg (fun d => ∑ m ∈ Finset.range 20,
    (t * d) ^ m * (1 / (m.factorial : ℝ)))) ?_ ?_
  · rw [e]
    exact le_of_eq (Finset.sum_congr rfl fun m _ => by ring)
  · apply I.mono (by fun_prop) (by fun_prop)
    intro d _
    simpa only [mul_one_div, show 2 * 10 = (20 : ℕ) from rfl] using
      exp_ge_sum_even_range 10 (t * d)

theorem even_polynomial (n : ℕ) (y : ℝ) :
    I.avg (fun d => ∑ m ∈ Finset.range n, (y * d) ^ (2 * m) / ((2 * m).factorial : ℝ)) =
      ∑ m ∈ Finset.range n, I.moment (2 * m) / ((2 * m).factorial : ℝ) * (y ^ 2) ^ m := by
  induction n with
  | zero => simp [avg]
  | succ m ih =>
    simp only [Finset.sum_range_succ]
    rw [I.add (by fun_prop) (by fun_prop), ih]
    have e : (fun d => (y * d) ^ (2 * m) / ((2 * m).factorial : ℝ)) =
        fun d => ((y ^ 2) ^ m / ((2 * m).factorial : ℝ)) * d ^ (2 * m) := by
      funext d
      rw [mul_pow, pow_mul y]
      ring
    rw [e, I.smul]
    unfold moment
    ring

theorem even_lower {ms : List ℕ} {yd : ℕ} {y : ℝ}
    (hlen : ms.length = 10)
    (hm : ∀ i : Fin 10, val64 (ms.getD i.val 0) ≤
      I.moment (2 * i.val) / ((2 * i.val).factorial : ℝ))
    (hy : val64 yd ≤ y) :
    val64 (band0PSumLoop (mul64Dn yd yd) ms SC64 0) ≤ I.avg (fun d => Real.cosh (y * d)) := by
  let a (i : ℕ) := I.moment (2 * i) / ((2 * i).factorial : ℝ)
  have hw (i : ℕ) (hi : i < ms.length) : val64 ms[i] ≤ a i := by
    simpa only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi,
      Option.getD_some, a] using hm ⟨i, by omega⟩
  have ha (i : ℕ) : 0 ≤ a i := by
    refine div_nonneg (I.avg_nonneg ?_) (by positivity)
    exact fun d => by rw [pow_mul]; positivity
  have hsq : val64 (mul64Dn yd yd) ≤ y^2 := by
    rw [sq]
    exact (mul64Dn_le _ _).trans (mul_self_le_mul_self (val64_nonneg _) hy)
  have h := band0PSumLoop_le hsq ms SC64 0 1 0 a val64_one.le val64_zero.le hw ha zero_le_one
  simp only [hlen, zero_add, one_mul, a] at h
  rw [← I.even_polynomial] at h
  exact h.trans (I.mono (by fun_prop) (by fun_prop) fun d _ => cosh_ge_sum_even 10 (y * d))

end WeightedInterval

/-- The outer quadrature data used by both the even and the shifted
exponential computations. Each error allowance is indexed by the power
of the centered signal multiplying the Taylor series. -/
structure OuterTable (I : WeightedInterval) where
  moments : List SIv
  errors : List ℕ
  root : ℕ
  length : moments.length = 27
  length_err : errors.length = 5
  enclosed : ∀ i : Fin 27,
    (moments.getD i.val ⟨SNat.zero, SNat.zero⟩).mem (I.moment i.val)
  sqrt_bound : Real.sqrt ((moments.headD ⟨SNat.zero, SNat.zero⟩).hi.toReal) ≤ val64 root
  error : ∀ i : Fin 5, (2 * (14 / 100 : ℝ) ^ i.val / 10 ^ 9) *
    ((moments.headD ⟨SNat.zero, SNat.zero⟩).hi.mag : ℝ) / (SC64 : ℝ) ≤
      val64 (errors.getD i.val 0)

namespace OuterTable

variable {I : WeightedInterval} (T : OuterTable I)

theorem entry (i : ℕ) (hi : i < T.moments.length) : T.moments[i].mem (I.moment i) := by
  have := T.length
  simpa only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some]
    using T.enclosed ⟨i, by omega⟩

theorem mass : I.moment 0 ≤ (T.moments.headD ⟨SNat.zero, SNat.zero⟩).hi.toReal := by
  have h := (T.enclosed 0).2
  cases hm : T.moments <;> rw [hm] at h <;> exact h

theorem sqrt_mass : Real.sqrt (I.moment 0) ≤ val64 T.root :=
  (Real.sqrt_le_sqrt T.mass).trans T.sqrt_bound

theorem radius (r : Fin 5) :
    (2 * (14 / 100 : ℝ) ^ r.val / 10 ^ 9) * I.moment 0 ≤
      val64 (T.errors.getD r.val 0) := by
  refine le_trans ?_ (T.error r)
  rw [mul_div_assoc _ _ (SC64 : ℝ)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  refine T.mass.trans ?_
  generalize (T.moments.headD ⟨SNat.zero, SNat.zero⟩).hi = q
  unfold SNat.toReal
  split
  · have h := val64_nonneg q.mag
    unfold val64 at h ⊢
    linarith
  · exact le_rfl

theorem enclose {F : ℝ → ℝ} (hf : Continuous F)
    (t : ℝ) (n : ℕ) (a : ℕ → ℝ) (r : Fin 5) {z : ℤ × ℤ}
    (hp : zivMem z (∑ m ∈ Finset.range n, I.moment (m + r.val) * (t ^ m * a m)))
    (he : ∀ d, |d| ≤ 14 / 100 →
      |F d - ∑ m ∈ Finset.range n, (t * d) ^ m * a m| ≤ 2 / 10 ^ 9) :
    zivMem (zivWiden z (T.errors.getD r.val 0)) (I.avg fun d => d ^ r.val * F d) := by
  rw [← I.polynomial] at hp
  exact zivWiden_mem hp ((I.estimate hf (by fun_prop) he).trans (T.radius r))

end OuterTable

def invFactorial (m : ℕ) : ℝ := 1 / (m.factorial : ℝ)

theorem fact_mem (m : ℕ) (hm : m < invFactPairs.length) :
    val64 invFactPairs[m].1 ≤ invFactorial m ∧ invFactorial m ≤ val64 invFactPairs[m].2 := by
  have h23 : invFactPairs.length = 23 := by decide
  have h := Certificates.invFactPairs_spec ⟨m, by omega⟩
  simpa only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hm, Option.getD_some,
    invFactorial] using h

theorem fact19_mem (m : ℕ) (hm : m < invFact19.length) :
    val64 invFact19[m].1 ≤ invFactorial m ∧ invFactorial m ≤ val64 invFact19[m].2 := by
  have h19 : invFact19.length = 19 := by decide
  have h23 : invFactPairs.length = 23 := by decide
  simpa only [invFact19, List.getElem_take] using fact_mem m (by omega)

/-- Shared real observation and integer brackets for one grid site. -/
structure Observation where
  y : ℝ
  g : ℝ
  yd : ℕ
  yu : ℕ
  gd : ℕ
  gu : ℕ
  bk : ℕ
  y_lo : val64 yd ≤ y
  y_hi : y ≤ val64 yu
  g_lo : val64 gd ≤ g
  g_hi : g ≤ val64 gu
  y_cap : y ≤ 72
  g_cap : g ≤ 60

structure Central (P : Piece) where
  center : P.center = 0
  shift : P.shift = 0
  inner : List ℕ
  length : inner.length = 10
  enclosed : ∀ i : Fin 10, val64 (inner.getD i.val 0) ≤
    P.inner.moment (2 * i.val) / ((2 * i.val).factorial : ℝ)
  outer : OuterTable P.outer

structure Shifted (P : Piece) where
  cd : ℕ
  cu : ℕ
  lower : val64 cd ≤ P.center
  upper : P.center ≤ val64 cu
  center_min : 6 ≤ P.center
  center_max : P.center ≤ 37
  inner : List SIv
  length : inner.length = 20
  enclosed : ∀ i : Fin 20, (inner.getD i.val ⟨SNat.zero, SNat.zero⟩).mem
    (P.inner.moment i.val / (i.val.factorial : ℝ))
  outer : OuterTable P.outer

def Shifted.safe {P : Piece} (B : Shifted P) (o : Observation) : Prop :=
  let z := max (o.yd - B.cu) (B.cd - o.yu)
  let t := zivAbsUp ((o.yd : ℤ) - (B.cu : ℤ), (o.yu : ℤ) - (B.cd : ℤ))
  let w := o.yd + B.cd - P015_UP
  o.bk * SC64 - (1000 * mul64Dn w w + P.shift * SC64) ≤ 20 * DEN2000 ∧
  o.bk * SC64 + 2000 * mul64Up (t + P014_UP) P.rad -
    (1000 * mul64Dn z z + P.shift * SC64) ≤ 20 * DEN2000

def SoundAt (P : Piece) (o : Observation) (active : Prop) (out : ℕ × ℕ) : Prop :=
  ENNReal.ofReal (Real.exp (-((o.bk : ℝ) / 1000)) * val64 out.1) ≤ floorMass P.S P.box o.y ∧
  (active → coefficient P.S P.box P.score (P.change o.y o.g) ≤
    ENNReal.ofReal ((Real.exp (-((o.bk : ℝ) / 2000)) * val64 out.2)^2))

theorem Observation.y_nn (o : Observation) : 0 ≤ o.y := (val64_nonneg _).trans o.y_lo

theorem Observation.g_nn (o : Observation) : 0 ≤ o.g := (val64_nonneg _).trans o.g_lo

theorem Observation.y_mem (o : Observation) : zivMem (o.yd, o.yu) o.y :=
  by simpa only [zivMem, Int.cast_natCast, val64] using And.intro o.y_lo o.y_hi

theorem Observation.g_mem (o : Observation) : zivMem (o.gd, o.gu) o.g :=
  by simpa only [zivMem, Int.cast_natCast, val64] using And.intro o.g_lo o.g_hi

abbrev ZBox := ℤ × ℤ
abbrev Five := ZBox × ZBox × ZBox × ZBox × ZBox

def component (z : Five) : Fin 5 → ZBox
  | 0 => z.1
  | 1 => z.2.1
  | 2 => z.2.2.1
  | 3 => z.2.2.2.1
  | 4 => z.2.2.2.2

theorem component_mem {a : Five} {u : Fin 5 → ℝ} (h : mem5Z a u) (i : Fin 5) :
    zivMem (component a i) (u i) := by
  rcases h with ⟨h0, h1, h2, h3, h4⟩
  fin_cases i
  · exact h0
  · exact h1
  · exact h2
  · exact h3
  · exact h4

def WeightedInterval.transform (I : WeightedInterval) (f : ℝ → ℝ) (r : Fin 5) :=
  I.avg fun d => d ^ r.val * f d

def evenTerm (i : ℕ) : ℝ := if (i % 2 == 0) == true then invFactorial i else 0

def oddTerm (i : ℕ) : ℝ := if (i % 2 == 0) == true then 0 else invFactorial i

namespace OuterTable

variable {I : WeightedInterval} (T : OuterTable I)

def widen (z : Five) (r : Fin 5) := zivWiden (component z r) (T.errors.getD r.val 0)

def symmetric (yd yu : ℕ) :=
  band0CSLoop (2 * yd) (2 * yu) T.moments invFact19 true SC64 SC64
    zivZero zivZero zivZero zivZero zivZero zivZero zivZero zivZero zivZero zivZero

def shifted (t : ZBox) :=
  bandIrLoop (zivScale2 t) T.moments
    (if zivAbsUp t ≤ EIGHT64 then invFact19 else invFactPairs) zivOne
    zivZero zivZero zivZero zivZero zivZero

theorem symmetric_mem (o : Observation) (hy : o.yu ≤ EIGHT64) (r : Fin 5) :
    zivMem (T.widen (T.symmetric o.yd o.yu).1 r)
      (I.transform (fun d => Real.cosh (2 * o.y * d)) r) ∧
    zivMem (T.widen (T.symmetric o.yd o.yu).2 r)
      (I.transform (fun d => Real.sinh (2 * o.y * d)) r) := by
  have hl : val64 (2 * o.yd) ≤ 2 * o.y := by
    rw [val64_mul_nat, Nat.cast_ofNat]
    exact mul_le_mul_of_nonneg_left o.y_lo (by norm_num)
  have hu : 2 * o.y ≤ val64 (2 * o.yu) := by
    rw [val64_mul_nat, Nat.cast_ofNat]
    exact mul_le_mul_of_nonneg_left o.y_hi (by norm_num)
  have h19 : invFact19.length = 19 := by decide
  have H := band0CSLoop_mem hl hu invFact19 T.moments true SC64 SC64 1
    zivZero zivZero zivZero zivZero zivZero zivZero zivZero zivZero zivZero zivZero
    (fun _ => 0) (fun _ => 0) I.moment invFactorial
    (by rw [T.length, h19]; decide) val64_one.le val64_one.ge
    ⟨zivZero_mem, zivZero_mem, zivZero_mem, zivZero_mem, zivZero_mem⟩
    ⟨zivZero_mem, zivZero_mem, zivZero_mem, zivZero_mem, zivZero_mem⟩
    T.entry fact19_mem
  have bound (d : ℝ) (hd : |d| ≤ 14 / 100) : |2 * o.y * d| ≤ 224 / 100 := by
    have h8 : o.y ≤ 8 := o.y_hi.trans ((val64_mono hy).trans_eq (by
      rw [EIGHT64, val64_nat_mul_sc64, Nat.cast_ofNat]))
    rw [abs_mul, abs_of_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) o.y_nn)]
    exact (mul_le_mul (by linarith : 2 * o.y ≤ 16) hd (abs_nonneg _) (by norm_num)).trans
      (by norm_num)
  constructor
  · refine T.enclose (by fun_prop) (2 * o.y) 19 evenTerm r ?_ ?_
    · simpa only [symmetric, h19, one_mul, zero_add, evenTerm, mul_ite, mul_zero]
        using component_mem H.1 r
    · intro d hd
      simpa only [evenTerm, invFactorial, mul_ite, mul_zero, mul_one_div] using
        taylor19_cosh_err (bound d hd)
  · refine T.enclose (by fun_prop) (2 * o.y) 19 oddTerm r ?_ ?_
    · simpa only [symmetric, h19, one_mul, zero_add, oddTerm, mul_ite, mul_zero]
        using component_mem H.2 r
    · intro d hd
      simpa only [oddTerm, invFactorial, mul_ite, mul_zero, mul_one_div] using
        taylor19_sinh_err (bound d hd)

theorem shifted_mem {z : ZBox} {t : ℝ} (hz : zivMem z t) (hu : zivAbsUp z ≤ TWELVE64)
    (r : Fin 5) : zivMem (T.widen (T.shifted z) r)
      (I.transform (fun d => Real.exp (2 * t * d)) r) := by
  have bound (n : ℕ) (hn : zivAbsUp z ≤ n * SC64) (d : ℝ) (hd : |d| ≤ 14 / 100) :
      |2 * t * d| ≤ 2 * n * (14 / 100 : ℝ) := by
    have ht := (zivAbsUp_ge hz).trans ((val64_mono hn).trans_eq (val64_nat_mul_sc64 _))
    rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
    exact mul_le_mul (mul_le_mul_of_nonneg_left ht (by norm_num)) hd
      (abs_nonneg _) (by positivity)
  let fs := if zivAbsUp z ≤ EIGHT64 then invFact19 else invFactPairs
  have h19 : invFact19.length = 19 := by decide
  have h23 : invFactPairs.length = 23 := by decide
  have he : fs.length + 4 ≤ T.moments.length := by
    unfold fs
    rw [T.length]
    split <;> decide
  have hf (i : ℕ) (hi : i < fs.length) :
      val64 fs[i].1 ≤ invFactorial i ∧ invFactorial i ≤ val64 fs[i].2 := by
    unfold fs at hi ⊢
    split at hi <;> rename_i h
    · simp only [if_pos h]
      exact fact19_mem i hi
    · simp only [if_neg h]
      exact fact_mem i hi
  have H := bandIrLoop_mem (zivScale2_mem hz) fs T.moments zivOne 1
    zivZero zivZero zivZero zivZero zivZero (fun _ => 0) I.moment invFactorial he zivOne_mem
    ⟨zivZero_mem, zivZero_mem, zivZero_mem, zivZero_mem, zivZero_mem⟩ T.entry hf
  refine T.enclose (by fun_prop) (2 * t) fs.length invFactorial r ?_ ?_
  · simpa only [shifted, fs, one_mul, zero_add] using component_mem H r
  · intro d hd
    simp only [fs, invFactorial, mul_one_div]
    split
    · rename_i h
      rw [h19]
      exact taylor19_exp_err ((bound 8 h d hd).trans (by norm_num))
    · rw [h23]
      exact taylor23_exp_err ((bound 12 hu d hd).trans (by norm_num))

end OuterTable

/-- A bound on the weighted L² norm. The weight and its normalization
are kept fixed when several terms are combined. -/
structure Energy (I : WeightedInterval) (f : ℝ → ℝ) (L : ℝ) : Prop where
  cont : Continuous f
  nonneg : 0 ≤ L
  bound : I.avg (fun d => f d ^ 2) ≤ L ^ 2

namespace Energy

variable {I : WeightedInterval} {f g : ℝ → ℝ} {L M : ℝ}

theorem mono (h : Energy I f L) (hLM : L ≤ M) : Energy I f M :=
  ⟨h.cont, h.nonneg.trans hLM, h.bound.trans (pow_le_pow_left₀ h.nonneg hLM 2)⟩

theorem of_sqrt (hf : Continuous f) {v : ℝ} (h : I.avg (fun d => f d^2) ≤ v)
    (hv : Real.sqrt v ≤ L) : Energy I f L := by
  have h0 : 0 ≤ v := (I.avg_nonneg fun _ => sq_nonneg _).trans h
  exact ⟨hf, (Real.sqrt_nonneg _).trans hv, h.trans ((Real.sq_sqrt h0).symm.le.trans
    (pow_le_pow_left₀ (Real.sqrt_nonneg _) hv 2))⟩

theorem of_box (hf : Continuous f) {z : ZBox} (h : zivMem z (I.avg fun d => f d^2)) :
    Energy I f (val64 (sqrt64Up (zivPosUp z))) :=
  of_sqrt hf ((le_max_left _ _).trans (zivPosUp_ge h)) (sqrt64Up_ge _)

theorem of_constant (T : OuterTable I) : Energy I (fun _ => 1) (val64 T.root) :=
  of_sqrt continuous_const (by simp [WeightedInterval.moment]) T.sqrt_mass

theorem abs (h : Energy I f L) : Energy I (fun d => |f d|) L := by
  refine ⟨h.cont.abs, h.nonneg, ?_⟩
  simpa only [sq_abs] using h.bound

theorem scale (h : Energy I f L) {c : ℝ} (hc : 0 ≤ c) :
    Energy I (fun d => c * f d) (c * L) := by
  refine ⟨continuous_const.mul h.cont, mul_nonneg hc h.nonneg, ?_⟩
  simp only [mul_pow]
  rw [I.smul]
  exact mul_le_mul_of_nonneg_left h.bound (sq_nonneg _)

theorem add (h : Energy I f L) (k : Energy I g M) :
    Energy I (fun d => f d + g d) (L + M) := by
  have hf := h.cont
  have hg := k.cont
  let A := I.avg (fun d => f d ^ 2)
  let B := I.avg (fun d => g d ^ 2)
  let C := I.avg (fun d => f d * g d)
  have expand (t : ℝ) :
      I.avg (fun d => (t * f d + g d)^2) = A * (t * t) + 2 * C * t + B := by
    have e : (fun d => (t * f d + g d)^2) =
        fun d => (t * t) * f d^2 + (2 * t) * (f d * g d) + g d^2 := by
      funext d
      ring
    rw [e, I.add (by fun_prop) (by fun_prop), I.add (by fun_prop) (by fun_prop),
      I.smul, I.smul]
    unfold A B C
    ring
  have hd : discrim A (2 * C) B ≤ 0 := by
    apply discrim_le_zero
    intro t
    rw [← expand]
    exact I.avg_nonneg fun _ => sq_nonneg _
  have hAB : A * B ≤ L^2 * M^2 :=
    mul_le_mul h.bound k.bound (I.avg_nonneg fun _ => sq_nonneg _) (sq_nonneg _)
  have hC : C ≤ L * M := by
    apply le_of_sq_le_sq _ (mul_nonneg h.nonneg k.nonneg)
    unfold discrim at hd
    nlinarith only [hd, hAB]
  refine ⟨hf.add hg, add_nonneg h.nonneg k.nonneg, ?_⟩
  have e := expand 1
  simp only [one_mul, mul_one] at e
  rw [e]
  have ha : A ≤ L^2 := h.bound
  have hb : B ≤ M^2 := k.bound
  nlinarith only [ha, hb, hC]

end Energy

namespace Piece

private theorem ratio {k s q a t : ℝ}
    (hk : 0 < k) (hs : k * t^2 ≤ s) (hq : |q| ≤ a * |t|) : q^2 / s ≤ a^2 / k := by
  by_cases ht : t = 0
  · simp only [ht, abs_zero, mul_zero, abs_nonpos_iff] at hq
    rw [hq, zero_pow (by decide : 2 ≠ 0), zero_div]
    exact div_nonneg (sq_nonneg _) hk.le
  have hs0 := (mul_pos hk (sq_pos_of_ne_zero ht)).trans_le hs
  have hh := pow_le_pow_left₀ (abs_nonneg _) hq 2
  rw [sq_abs, mul_pow, sq_abs] at hh
  rw [div_le_div_iff₀ hs0 hk]
  exact (mul_le_mul_of_nonneg_right hh hk.le).trans
    (by rw [mul_assoc, mul_comm (t^2) k]; exact mul_le_mul_of_nonneg_left hs (sq_nonneg _))

/-- Pass from a weighted derivative bound on the outer interval to the
supremum over every legal action. No maximizing action is selected. -/
theorem coefficient_of_majorant (P : Piece) (o : Observation) {f : ℝ → ℝ} {L : ℝ}
    (hf : Energy P.outer f L)
    (h : ∀ x ∈ P.S, ∀ u, P.box x u →
      |P.change o.y o.g x u| ≤
        Real.exp (-((P.v x - P.center)^2) / 2) * f (P.v x - P.center) * |u - P.v x|) :
    coefficient P.S P.box P.score (P.change o.y o.g) ≤
      ENNReal.ofReal ((Real.exp (-((P.shift : ℝ) / 2000)) * L)^2) := by
  let D (x : ℝ) := P.v x - P.center
  let F (x : ℝ) := (Real.exp (-(D x ^ 2) / 2) * f (D x))^2 / P.kappa x
  have F_nn (x : ℝ) (hx : x ∈ Ioo P.left P.right) : 0 ≤ F x :=
    div_nonneg (sq_nonneg _) (P.k_pos x (Ioo_subset_Icc_self hx)).le
  have F_cont : ContinuousOn F (Icc P.left P.right) := by
    apply ContinuousOn.div _ P.k_cont.continuousOn fun x hx => (P.k_pos x hx).ne'
    have hd : Continuous D := P.regular.sub continuous_const
    have hc := hf.cont
    fun_prop
  have F_int : IntegrableOn F (Ioo P.left P.right) source :=
    (F_cont.integrableOn_Icc).mono_set Ioo_subset_Icc_self
  have F_ae : 0 ≤ᵐ[source.restrict (Ioo P.left P.right)] F := by
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
    exact F_nn x hx
  have he : P.outer.avg (fun d => f d^2) =
      Real.exp ((P.shift : ℝ) / 1000) * ∫ x in Ioo P.left P.right, F x ∂source := by
    rw [source_interval P.left_right.le]
    apply congrArg (Real.exp ((P.shift : ℝ) / 1000) * ·)
    refine intervalIntegral.integral_congr fun x _ => ?_
    change sourcePDF x * Real.exp (-(D x ^ 2)) / P.kappa x * f (D x)^2 = F x * sourcePDF x
    unfold F
    rw [mul_pow, ← Real.exp_nat_mul]
    norm_num
    ring_nf
  have hI := hf.bound
  rw [he] at hI
  have estimate : (∫ x in Ioo P.left P.right, F x ∂source) ≤
      (Real.exp (-((P.shift : ℝ) / 2000)) * L)^2 := by
    rw [mul_pow, ← Real.exp_nat_mul, show (↑(2 : ℕ) : ℝ) * -((P.shift : ℝ) / 2000) =
        -((P.shift : ℝ) / 1000) by push_cast; ring, Real.exp_neg, ← div_eq_inv_mul]
    rw [le_div_iff₀ (Real.exp_pos _), mul_comm]
    exact hI
  unfold coefficient
  refine (lintegral_mono_ae (g := fun x => ENNReal.ofReal (F x)) ?_).trans ?_
  · filter_upwards [ae_restrict_mem P.measurable] with x hx
    refine iSup_le fun ⟨u, hu⟩ => ENNReal.ofReal_le_ofReal ?_
    exact ratio (P.k_pos x (Ioo_subset_Icc_self (P.outside hx))) (P.charge x hx u hu)
      (h x hx u hu)
  · refine (lintegral_mono_set P.outside).trans ?_
    rw [← ofReal_integral_eq_lintegral_ofReal F_int F_ae]
    exact ENNReal.ofReal_le_ofReal estimate

end Piece

def penalty (t r : ℝ) := t^2 / 2 + (|t| + 14 / 100) * r + r^2 / 2

theorem phi_tube {t d u r : ℝ} (hd : |d| ≤ 14 / 100) (hu : |u - d| ≤ r) :
    phi 0 * Real.exp (-penalty t r) * Real.exp (-(d^2) / 2) * Real.exp (t * d) ≤
      phi (t - u) := by
  have hp : |(t - d) * (u - d)| ≤ (|t| + 14 / 100) * r := by
    rw [abs_mul]
    exact mul_le_mul ((abs_sub t d).trans (add_le_add le_rfl hd)) hu
      (abs_nonneg _) (by positivity)
  have hs := pow_le_pow_left₀ (abs_nonneg _) hu 2
  rw [sq_abs] at hs
  rw [phi_exp (t - u), mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add]
  refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (phi_pos 0).le
  unfold penalty
  nlinarith only [hs, (abs_le.mp hp).1]

theorem both_tube {y d u r : ℝ} (hd : |d| ≤ 14 / 100) (hu : |u - d| ≤ r) :
    2 * (phi 0 * Real.exp (-penalty y r)) * Real.exp (-(d^2) / 2) * Real.cosh (y * d) ≤
      both y u := by
  have hm := phi_tube (t := y) hd hu
  have hp := phi_tube (t := y) (d := -d) (u := -u) (r := r)
    (by rwa [abs_neg]) (by rwa [neg_sub_neg, abs_sub_comm])
  rw [neg_sq, mul_neg, sub_neg_eq_add] at hp
  unfold both
  rw [Real.cosh_eq]
  linarith only [hm, hp]

def densityArg (z rad shift : ℕ) : ℕ :=
  1000 * (mul64Up z z + 2 * mul64Up (z + P014_UP) rad + mul64Up rad rad) + 2 * shift * SC64

def densityDn (z rad shift bk : ℕ) : ℕ :=
  let num := densityArg z rad shift
  let sub := 2 * bk * SC64
  if num > sub then decay64Dn (num - sub) DEN2000 else SC64

theorem p014_bound : (14 / 100 : ℝ) ≤ val64 P014_UP := by norm_num [P014_UP, val64, SC64]

theorem densityDn_bound {t : ℝ} {z : ℕ} (ht : |t| ≤ val64 z) (rad shift bk : ℕ) :
    val64 (densityDn z rad shift bk) ≤
      Real.exp ((bk : ℝ) / 1000 - (shift : ℝ) / 1000 - penalty t (val64 rad)) := by
  have hz : t^2 ≤ val64 (mul64Up z z) := by
    rw [← sq_abs, sq]
    exact (mul_self_le_mul_self (abs_nonneg _) ht).trans (mul64Up_ge _ _)
  have hr : val64 rad ^ 2 ≤ val64 (mul64Up rad rad) := by
    rw [sq]
    exact mul64Up_ge _ _
  have hx : (|t| + 14 / 100) * val64 rad ≤ val64 (mul64Up (z + P014_UP) rad) := by
    apply le_trans _ (mul64Up_ge _ _)
    rw [val64_add]
    exact mul_le_mul_of_nonneg_right (add_le_add ht p014_bound) (val64_nonneg _)
  let num := densityArg z rad shift
  let sub := 2 * bk * SC64
  have hnum : 2000 * (penalty t (val64 rad) + (shift : ℝ) / 1000 - (bk : ℝ) / 1000) ≤
      val64 num - val64 sub := by
    unfold num sub densityArg penalty
    rw [val64_add, val64_mul_nat, val64_add, val64_add, val64_mul_nat,
      val64_nat_mul_sc64, val64_nat_mul_sc64]
    push_cast
    linarith only [hz, hr, hx]
  change val64 (if num > sub then decay64Dn (num - sub) DEN2000 else SC64) ≤ _
  split
  · rename_i h
    refine (decay64Dn_le _ _ den2000_pos).trans (Real.exp_le_exp.mpr ?_)
    have e : ((num - sub : ℕ) : ℝ) / (DEN2000 : ℝ) =
        (val64 num - val64 sub) / 2000 := by
      unfold val64 DEN2000
      rw [Nat.cast_sub h.le]
      push_cast
      field_simp [sc64_pos_r.ne']
    rw [e]
    linarith only [hnum]
  · rename_i h
    rw [val64_one]
    exact Real.one_le_exp (by linarith only [hnum, val64_mono (le_of_not_gt h)])

def massDn (q z rad shift bk : ℕ) :=
  mul64Dn q (mul64Dn PHI0_DN (densityDn z rad shift bk))

theorem Piece.massDn_le (P : Piece) {t : ℝ} {z q : ℕ} {f : ℝ → ℝ} (bk : ℕ)
    (ht : |t| ≤ val64 z) (hq : val64 q ≤ P.inner.avg f) :
    Real.exp (-((bk : ℝ) / 1000)) * val64 (massDn q z P.rad P.shift bk) ≤
      phi 0 * Real.exp (-penalty t (val64 P.rad)) *
      ∫ x in P.lo..P.hi, P.inner.weight x * f (P.inner.signal x) := by
  have hc := mul_le_mul Geometry.PHI0_DN_le (densityDn_bound ht P.rad P.shift bk)
    (val64_nonneg _) (phi_pos 0).le
  have hm := (mul64Dn_le q _).trans (mul_le_mul hq ((mul64Dn_le _ _).trans hc)
    (val64_nonneg _) ((val64_nonneg _).trans hq))
  apply (mul_le_mul_of_nonneg_left hm (Real.exp_pos (-((bk : ℝ) / 1000))).le).trans_eq
  change Real.exp _ * ((Real.exp ((P.shift : ℝ) / 1000) *
    (∫ x in P.lo..P.hi, P.inner.weight x * f (P.inner.signal x))) * (phi 0 * Real.exp _)) = _
  have he : Real.exp (-((bk : ℝ) / 1000)) * Real.exp ((P.shift : ℝ) / 1000) *
      Real.exp ((bk : ℝ) / 1000 - (P.shift : ℝ) / 1000 - penalty t (val64 P.rad)) =
      Real.exp (-penalty t (val64 P.rad)) := by
    rw [← Real.exp_add, ← Real.exp_add]
    congr 1
    ring
  rw [← he]
  ring

namespace Central

variable {P : Piece} (B : Central P) (o : Observation)

def floorDn : ℕ :=
  2 * massDn (band0PSumLoop (mul64Dn o.yd o.yd) B.inner SC64 0) o.yu P.rad 0 o.bk

theorem floor :
    ENNReal.ofReal (Real.exp (-((o.bk : ℝ) / 1000)) * val64 (B.floorDn o)) ≤
      floorMass P.S P.box o.y := by
  have h := P.massDn_le o.bk
    (show |o.y| ≤ val64 o.yu by rw [abs_of_nonneg o.y_nn]; exact o.y_hi)
    (P.inner.even_lower B.length B.enclosed o.y_lo)
  rw [B.shift] at h
  let C := 2 * (phi 0 * Real.exp (-penalty o.y (val64 P.rad)))
  have hC : 0 ≤ C := mul_nonneg (by norm_num)
    (mul_nonneg (phi_pos _).le (Real.exp_pos _).le)
  refine le_trans ?_ (P.floor_of_minorant (f := fun d => Real.cosh (o.y * d))
    (by fun_prop) hC (fun d => (Real.cosh_pos _).le) ?_)
  · apply ENNReal.ofReal_le_ofReal
    unfold floorDn C
    rw [val64_mul_nat, Nat.cast_ofNat, mul_left_comm, mul_assoc]
    exact mul_le_mul_of_nonneg_left h (by norm_num)
  · intro x hx u hu
    have hd := P.centered x (Ioo_subset_Icc_self (P.outside hx))
    rw [B.center, sub_zero] at hd ⊢
    exact both_tube hd (P.tube x hx u hu)

end Central

namespace Shifted

variable {P : Piece} (B : Shifted P) (o : Observation)

def tBox : ZBox := ((o.yd : ℤ) - (B.cu : ℤ), (o.yu : ℤ) - (B.cd : ℤ))

def gBox : ZBox := ((B.cd : ℤ) - (o.gu : ℤ), (B.cu : ℤ) - (o.gd : ℤ))

theorem center_mem : zivMem (B.cd, B.cu) P.center := by
  simpa only [zivMem, Int.cast_natCast, val64] using And.intro B.lower B.upper

theorem t_mem : zivMem (B.tBox o) (o.y - P.center) := zivSub_mem o.y_mem B.center_mem

theorem g_mem : zivMem (B.gBox o) (P.center - o.g) := zivSub_mem B.center_mem o.g_mem

def floorDn : ℕ :=
  massDn (zivPosDn (bandPSumLoop (B.tBox o) B.inner zivOne zivZero))
    (zivAbsUp (B.tBox o)) P.rad P.shift o.bk

theorem floor :
    ENNReal.ofReal (Real.exp (-((o.bk : ℝ) / 1000)) * val64 (B.floorDn o)) ≤
      floorMass P.S P.box o.y := by
  have h := P.massDn_le o.bk (zivAbsUp_ge (B.t_mem o))
    (P.inner.taylor_lower B.length B.enclosed (B.t_mem o))
  refine (ENNReal.ofReal_le_ofReal h).trans ?_
  refine P.floor_of_minorant (f := fun d => Real.exp ((o.y - P.center) * d))
    (by fun_prop) (mul_nonneg (phi_pos _).le (Real.exp_pos _).le)
    (fun d => (Real.exp_pos _).le) ?_
  intro x hx u hu
  have hd := P.centered x (Ioo_subset_Icc_self (P.outside hx))
  have hh := phi_tube (t := o.y - P.center) (u := u - P.center) (r := val64 P.rad) hd
    (by rw [sub_sub_sub_cancel_right]; exact P.tube x hx u hu)
  rw [sub_sub_sub_cancel_right] at hh
  exact hh.trans (le_add_of_nonneg_right (phi_pos _).le)

end Shifted

def sideSlope (y g u : ℝ) := (1 + (u - g) * (y - u)) * phi (y - u)

def sideCurvature (y g u : ℝ) :=
  ((y - u) * (1 + (u - g) * (y - u)) + (y - u) + (g - u)) * phi (y - u)

def slope (y g u : ℝ) := sideSlope y g u - sideSlope y g (-u)

theorem slope_deriv (y g u : ℝ) : HasDerivAt (residual y g) (slope y g u) u := by
  refine (hasDerivAt_residual y g u).congr_deriv ?_
  unfold slope sideSlope
  rw [sub_neg_eq_add]
  ring

theorem side_deriv (y g u : ℝ) :
    HasDerivAt (sideSlope y g) (sideCurvature y g u) u := by
  have ha : HasDerivAt (fun t => t - g) 1 u := (hasDerivAt_id u).sub_const g
  have hb : HasDerivAt (fun t => y - t) (-1) u := by
    simpa using (hasDerivAt_const u y).sub (hasDerivAt_id u)
  have hq := (hasDerivAt_const u (1 : ℝ)).add (ha.mul hb)
  have hp := (hasDerivAt_phi (y - u)).comp u hb
  refine (hq.mul hp).congr_deriv ?_
  simp only [Function.comp_apply, Pi.add_apply, Pi.mul_apply, sideCurvature]
  ring

theorem curvature_deriv (y g u : ℝ) :
    HasDerivAt (slope y g) (sideCurvature y g u + sideCurvature y g (-u)) u := by
  have hneg : HasDerivAt (fun t : ℝ => -t) (-1) u := (hasDerivAt_id u).neg
  refine ((side_deriv y g u).sub ((side_deriv y g (-u)).comp u hneg)).congr_deriv ?_
  ring

/-- Parameterizing the segment by [0,1] treats both orientations and
the degenerate segment in one application of Rolle's theorem. -/
theorem linear_remainder {f f' f'' : ℝ → ℝ} {v u M : ℝ}
    (hd : ∀ x, HasDerivAt f (f' x) x)
    (hd' : ∀ x, HasDerivAt f' (f'' x) x)
    (hM : ∀ x, |x - v| ≤ |u - v| → |f'' x| ≤ M) :
    |f u - f v - f' v * (u - v)| ≤ M / 2 * (u - v)^2 := by
  let d := u - v
  let R := f u - f v - f' v * d
  let G (t : ℝ) := f (v + t * d) - f v - f' v * (t * d) - R * t^2
  have hG (t : ℝ) :
      HasDerivAt G ((f' (v + t * d) - f' v) * d - 2 * R * t) t := by
    have ht := (hasDerivAt_id' t).mul_const d
    have hc := (hd (v + t * d)).comp t (ht.const_add v)
    refine (((hc.sub_const (f v)).sub (ht.const_mul (f' v))).sub
      (((hasDerivAt_id' t).pow 2).const_mul R)).congr_deriv ?_
    simp only [Nat.reduceSub, pow_one]
    ring
  have hends : G 0 = G 1 := by
    simp [G, R, d]
  obtain ⟨c, hc, he⟩ := exists_hasDerivAt_eq_zero (by norm_num : (0 : ℝ) < 1)
    (fun t _ => (hG t).continuousAt.continuousWithinAt) hends (fun t _ => hG t)
  have hab : |v + c * d - v| = c * |d| := by
    rw [add_sub_cancel_left, abs_mul, abs_of_pos hc.1]
  have hnear : |v + c * d - v| ≤ |d| := by
    rw [hab]
    exact mul_le_of_le_one_left (abs_nonneg _) hc.2.le
  have hdiff := mvt_abs_sub_le hd' (a := v + c * d) (b := v) (B := M) fun x hx =>
    hM x (abs_le.mpr (by
      have hh := uIcc_subset_Icc
        (show v + c * d ∈ Icc (v - |d|) (v + |d|) from by
          constructor <;> linarith [(abs_le.mp hnear).1, (abs_le.mp hnear).2])
        (show v ∈ Icc (v - |d|) (v + |d|) from by
          constructor <;> linarith [abs_nonneg d]) hx
      change -|d| ≤ x - v ∧ x - v ≤ |d|
      constructor <;> linarith [hh.1, hh.2]))
  rw [hab] at hdiff
  have hmul := mul_le_mul_of_nonneg_right hdiff (abs_nonneg d)
  rw [← abs_mul, sub_eq_zero.mp he, abs_mul, abs_mul, abs_of_pos hc.1,
    abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hmul
  have e : M * (c * |d|) * |d| = M * d^2 * c := by
    rw [← sq_abs d]
    ring
  rw [e] at hmul
  change |R| ≤ M / 2 * d^2
  linarith only [le_of_mul_le_mul_right hmul hc.1]

theorem translate_phi (y u : ℝ) :
    phi (y - u) = phi y * Real.exp (-(u^2) / 2) * Real.exp (y * u) := by
  rw [phi_exp (y - u), phi_exp y, mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add]
  congr 2
  ring

theorem half_exp_lower {d : ℝ} (hd : |d| ≤ 14 / 100) :
    (1 : ℝ) ≤ 2 * Real.exp (-(d^2) / 2) := by
  have hs := pow_le_pow_left₀ (abs_nonneg _) hd 2
  rw [sq_abs] at hs
  linarith only [hs, Real.add_one_le_exp (-(d^2) / 2)]

def oddSlope (y g d : ℝ) :=
  (1 - y*g - d^2) * Real.sinh (y*d) + (y + g) * d * Real.cosh (y*d)

def curvatureFactor (y g : ℝ) :=
  (y + 15/100) * ((y + 15/100) * (g + 15/100) + 1) + y + g + 30/100

def curvatureBound (y g : ℝ) := 2 * Real.exp (15/100 * y) * curvatureFactor y g

theorem central_slope (y g d : ℝ) :
    slope y g d = 2 * phi y * Real.exp (-(d^2) / 2) * oddSlope y g d := by
  unfold slope sideSlope oddSlope
  rw [translate_phi y d, translate_phi y (-d), neg_sq, mul_neg, Real.sinh_eq, Real.cosh_eq]
  ring

theorem curvature_nonneg {y g : ℝ} (hy : 0 ≤ y) (hg : 0 ≤ g) :
    0 ≤ curvatureBound y g := by
  unfold curvatureBound curvatureFactor
  positivity

theorem side_curvature_le {y g d u : ℝ} (hy : 0 ≤ y) (hg : 0 ≤ g) (hd : |d| ≤ 14/100)
    (hu : |u| ≤ 15/100) :
    |sideCurvature y g u| ≤ phi y * Real.exp (-(d^2)/2) * curvatureBound y g := by
  have hyu : |y - u| ≤ y + 15/100 := by
    apply (abs_sub y u).trans
    rw [abs_of_nonneg hy]
    exact add_le_add le_rfl hu
  have hgu : |g - u| ≤ g + 15/100 := by
    apply (abs_sub g u).trans
    rw [abs_of_nonneg hg]
    exact add_le_add le_rfl hu
  have hpoly : |1 + (u - g) * (y - u)| ≤ (y + 15/100) * (g + 15/100) + 1 := by
    apply (abs_add_le _ _).trans
    rw [abs_one, abs_mul, abs_sub_comm u g, add_comm, mul_comm]
    exact add_le_add (mul_le_mul hyu hgu (abs_nonneg _) (by positivity)) le_rfl
  have hd2 : |(y - u) * (1 + (u - g) * (y - u)) + (y - u) + (g - u)| ≤
      curvatureFactor y g := by
    apply (abs_add_le _ _).trans
    have h := mul_le_mul hyu hpoly (abs_nonneg _) (by positivity)
    rw [← abs_mul] at h
    apply (add_le_add ((abs_add_le _ _).trans (add_le_add h hyu)) hgu).trans_eq
    unfold curvatureFactor
    ring
  have hphi : phi (y - u) ≤ phi y * Real.exp (15/100 * y) := by
    rw [translate_phi, mul_assoc, ← Real.exp_add]
    refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (phi_pos _).le
    nlinarith only [mul_le_mul_of_nonneg_left (abs_le.mp hu).2 hy, sq_nonneg u]
  unfold sideCurvature
  rw [abs_mul, abs_of_pos (phi_pos _)]
  have hK : 0 ≤ curvatureFactor y g := by unfold curvatureFactor; positivity
  apply (mul_le_mul hd2 hphi (phi_pos _).le hK).trans
  have h0 := mul_nonneg hK (mul_nonneg (phi_pos y).le (Real.exp_pos (15/100 * y)).le)
  unfold curvatureBound
  linarith only [mul_le_mul_of_nonneg_left (half_exp_lower hd) h0]

theorem central_change {y g v u r : ℝ} (hy : 0 ≤ y) (hg : 0 ≤ g) (hv : |v| ≤ 14/100)
    (hu : |u - v| ≤ r) (hr : r ≤ 1/100) :
    |residual y g u - residual y g v| ≤ Real.exp (-(v^2) / 2) *
      (phi y * (2 * |oddSlope y g v| + r * curvatureBound y g)) * |u - v| := by
  let C := phi y * Real.exp (-(v^2) / 2) * curvatureBound y g
  have hC : 0 ≤ C := mul_nonneg (mul_nonneg (phi_pos _).le (Real.exp_pos _).le)
    (curvature_nonneg hy hg)
  have hz (x : ℝ) (hx : |x - v| ≤ |u - v|) :
      |sideCurvature y g x + sideCurvature y g (-x)| ≤ 2 * C := by
    have h : |x| ≤ 15/100 := by
      have he := abs_add_le (x-v) v
      rw [sub_add_cancel] at he
      linarith only [hx, he, hv, hu, hr]
    rw [two_mul]
    exact (abs_add_le _ _).trans (add_le_add (side_curvature_le hy hg hv h)
      (side_curvature_le hy hg hv (by rwa [abs_neg])))
  have hrem := linear_remainder (slope_deriv y g) (curvature_deriv y g) hz
  have hs : |slope y g v * (u - v)| =
      2 * phi y * Real.exp (-(v^2) / 2) * |oddSlope y g v| * |u - v| := by
    rw [central_slope, abs_mul, abs_mul, abs_of_pos
      (mul_pos (mul_pos (by norm_num : (0 : ℝ) < 2) (phi_pos _)) (Real.exp_pos _))]
  have htri := abs_add_le (residual y g u - residual y g v - slope y g v * (u - v))
    (slope y g v * (u - v))
  rw [sub_add_cancel, hs] at htri
  have hsq := mul_le_mul_of_nonneg_right hu (abs_nonneg (u - v))
  rw [← sq, sq_abs] at hsq
  have htail := mul_le_mul_of_nonneg_left hsq hC
  unfold C at htail hrem
  linarith only [htri, hrem, htail]

def centralForm (o : Observation) (c0 c2 c4 s1 s3 w0 w2 w4 : ZBox) : ZBox :=
  let y : ZBox := (o.yd, o.yu)
  let g : ZBox := (o.gd, o.gu)
  let A := zivSub zivOne (zivMul y g)
  let B := zivAdd y g
  let a := zivAdd (zivAdd (zivMul (zivMul A A) (zivSub c0 w0))
    (zivMul (zivNeg (zivScale2 A)) (zivSub c2 w2))) (zivSub c4 w4)
  let b := zivSub (zivMul (zivMul B A) s1) (zivMul B s3)
  let c := zivMul (zivMul B B) (zivAdd c2 w2)
  zivAdd (zivAdd (zivDiv2 a) b) (zivDiv2 c)

theorem central_identity (I : WeightedInterval) (y g : ℝ) :
    let A := 1 - y * g
    let B := y + g
    let C := I.transform (fun d => Real.cosh (2 * y * d))
    let S := I.transform (fun d => Real.sinh (2 * y * d))
    I.avg (fun d => oddSlope y g d ^ 2) =
      (A * A * (C 0 - I.moment 0) + -(2*A) * (C 2 - I.moment 2) + (C 4 - I.moment 4)) / 2 +
      (B * A * S 1 - B * S 3) + B * B * (C 2 + I.moment 2) / 2 := by
  intro A B C S
  let c (r : ℕ) (d : ℝ) := d^r * Real.cosh (2 * y * d)
  let s (r : ℕ) (d : ℝ) := d^r * Real.sinh (2 * y * d)
  have e : (fun d => oddSlope y g d ^ 2) = fun d =>
      (1/2) * (A*A * (c 0 d - d^0) + -(2*A) * (c 2 d - d^2) + (c 4 d - d^4)) +
      (B*A * s 1 d - B * s 3 d) + (1/2) * (B*B * (c 2 d + d^2)) := by
    funext d
    change ((A - d^2) * Real.sinh (y*d) + B*d*Real.cosh (y*d))^2 = _
    simp only [c, s, mul_assoc (2 : ℝ) y d, Real.cosh_two_mul, Real.sinh_two_mul]
    linear_combination
      (-(A - d^2)^2 / 2 + B^2 * d^2 / 2) * Real.cosh_sq_sub_sinh_sq (y*d)
  rw [e]
  unfold c s
  simp (disch := fun_prop) only [I.add, I.sub, I.smul]
  simp only [div_mul_eq_mul_div, one_mul]
  rfl

namespace OuterTable

variable {I : WeightedInterval} (T : OuterTable I)

def raw (r : Fin 27) := sivToZiv (T.moments.getD r.val ⟨SNat.zero, SNat.zero⟩)

def centralBox (o : Observation) : ZBox :=
  let z := T.symmetric o.yd o.yu
  centralForm o (T.widen z.1 0) (T.widen z.1 2) (T.widen z.1 4)
    (T.widen z.2 1) (T.widen z.2 3) (T.raw 0) (T.raw 2) (T.raw 4)

theorem central_energy (o : Observation) (hy : o.yu ≤ EIGHT64) :
    Energy I (oddSlope o.y o.g) (val64 (sqrt64Up (zivPosUp (T.centralBox o)))) := by
  apply Energy.of_box (by unfold oddSlope; fun_prop)
  rw [central_identity]
  have hA := zivSub_mem zivOne_mem (zivMul_mem o.y_mem o.g_mem)
  have hB := zivAdd_mem o.y_mem o.g_mem
  have hw (i : Fin 27) := sivToZiv_mem (T.enclosed i)
  have h := T.symmetric_mem o hy
  have ha := zivAdd_mem (zivAdd_mem
    (zivMul_mem (zivMul_mem hA hA) (zivSub_mem (h 0).1 (hw 0)))
    (zivMul_mem (zivNeg_mem (zivScale2_mem hA)) (zivSub_mem (h 2).1 (hw 2))))
    (zivSub_mem (h 4).1 (hw 4))
  have hb := zivSub_mem (zivMul_mem (zivMul_mem hB hA) (h 1).2) (zivMul_mem hB (h 3).2)
  have hc := zivMul_mem (zivMul_mem hB hB) (zivAdd_mem (h 2).1 (hw 2))
  exact zivAdd_mem (zivAdd_mem (zivDiv2_mem ha) hb) (zivDiv2_mem hc)

end OuterTable

theorem upper_mul {x y : ℝ} {a b : ℕ}
    (hx : x ≤ val64 a) (hy : y ≤ val64 b) (h0 : 0 ≤ y) :
    x * y ≤ val64 (mul64Up a b) :=
  (mul_le_mul hx hy h0 (val64_nonneg _)).trans (mul64Up_ge _ _)

theorem upper_add {x y : ℝ} {a b : ℕ}
    (hx : x ≤ val64 a) (hy : y ≤ val64 b) :
    x + y ≤ val64 (a + b) := (add_le_add hx hy).trans_eq (val64_add _ _).symm

theorem upper_nat (n : ℕ) {x : ℝ} {a : ℕ} (h : x ≤ val64 a) :
    (n : ℝ) * x ≤ val64 (n * a) := by
  rw [val64_mul_nat]
  exact mul_le_mul_of_nonneg_left h (Nat.cast_nonneg _)

theorem p015_bound : (15/100 : ℝ) ≤ val64 P015_UP := by norm_num [val64, P015_UP, SC64]
theorem p030_bound : (30/100 : ℝ) ≤ val64 P030_UP := by norm_num [val64, P030_UP, SC64]
theorem p028_bound : (28/100 : ℝ) ≤ val64 P028_UP := by norm_num [val64, P028_UP, SC64]

def curvatureUp (o : Observation) : ℕ :=
  let y := o.yu + P015_UP
  let g := o.gu + P015_UP
  2 * mul64Up (expPos64Up (mul64Up P015_UP o.yu) SC64)
    (mul64Up y (mul64Up y g + SC64) + o.yu + o.gu + P030_UP)

theorem curvature_up (o : Observation) (hy : o.yu ≤ EIGHT64) :
    curvatureBound o.y o.g ≤ val64 (curvatureUp o) := by
  have hsc : 0 < SC64 := by decide
  have hpos : 0 < decay64Dn (mul64Up P015_UP o.yu) SC64 :=
    decay64Dn_pos_of_le hsc
      ((mul64Up_mono (le_refl P015_UP) hy).trans (by decide +kernel))
  have hex : Real.exp (15/100 * o.y) ≤ val64 (expPos64Up (mul64Up P015_UP o.yu) SC64) :=
    (Real.exp_le_exp.mpr (upper_mul p015_bound o.y_hi o.y_nn)).trans
      (expPos64Up_ge hsc hpos)
  have ha := upper_add o.y_hi p015_bound
  have hb := upper_add o.g_hi p015_bound
  have hy0 := o.y_nn
  have hg0 := o.g_nn
  have hi := upper_add (upper_mul ha hb (by positivity)) val64_one.ge
  have hk := upper_add (upper_add (upper_add (upper_mul ha hi (by positivity)) o.y_hi)
    o.g_hi) p030_bound
  have hnn : 0 ≤ curvatureFactor o.y o.g := by unfold curvatureFactor; positivity
  unfold curvatureUp curvatureBound
  rw [mul_assoc]
  simpa only [Nat.cast_ofNat] using upper_nat 2 (upper_mul hex hk hnn)

theorem central_phi (o : Observation)
    (hs : o.bk * SC64 - (1000 * mul64Dn o.yd o.yd + 0 * SC64) ≤ 20 * DEN2000) :
    phi o.y ≤ Real.exp (-((o.bk : ℝ) / 2000)) *
      val64 (mul64Up PHI0_UP (decayHalfShiftUp o.yd 0 o.bk)) := by
  have h := upper_mul Geometry.PHI0_UP_ge (decayHalfShiftUp_ge o.y_lo hs)
    (Real.exp_pos _).le
  refine le_trans ?_ (mul_le_mul_of_nonneg_left h (Real.exp_pos _).le)
  rw [phi_exp o.y, mul_left_comm, ← Real.exp_add]
  apply le_of_eq
  congr 2
  push_cast
  ring

def centralWidth (o : Observation) (rad root val : ℕ) :=
  mul64Up (mul64Up PHI0_UP (decayHalfShiftUp o.yd 0 o.bk))
    (2 * sqrt64Up val + mul64Up rad (mul64Up (curvatureUp o) root))

namespace Central

variable {P : Piece} (B : Central P) (o : Observation)

def width : ℕ :=
  centralWidth o P.rad B.outer.root (zivPosUp (B.outer.centralBox o))

theorem upper (hy : o.yu ≤ EIGHT64)
    (hs : o.bk * SC64 - (1000 * mul64Dn o.yd o.yd + 0 * SC64) ≤ 20 * DEN2000) :
    coefficient P.S P.box P.score (P.change o.y o.g) ≤
      ENNReal.ofReal ((Real.exp (-((o.bk : ℝ) / 2000)) * val64 (B.width o))^2) := by
  have hq := curvature_nonneg o.y_nn o.g_nn
  have h0 := (B.outer.central_energy o hy).abs.scale (by norm_num : (0 : ℝ) ≤ 2)
  have h1 := ((Energy.of_constant B.outer).scale hq).scale (val64_nonneg P.rad)
  have h := (h0.add h1).scale (phi_pos o.y).le
  refine (P.coefficient_of_majorant o h ?_).trans ?_
  · intro x hx u hu
    have hv := P.centered x (Ioo_subset_Icc_self (P.outside hx))
    rw [B.center, sub_zero] at hv ⊢
    rw [mul_one]
    exact central_change o.y_nn o.g_nn hv (P.tube x hx u hu) P.small_rad
  · apply ENNReal.ofReal_le_ofReal
    rw [B.shift, Nat.cast_zero, zero_div, neg_zero, Real.exp_zero, one_mul]
    refine pow_le_pow_left₀ h.nonneg ?_ 2
    have hr := upper_mul (le_refl (val64 P.rad))
      (upper_mul (curvature_up o hy) (le_refl (val64 B.outer.root)) (val64_nonneg _))
      (mul_nonneg hq (val64_nonneg _))
    have he : 2 * val64 (sqrt64Up (zivPosUp (B.outer.centralBox o))) ≤
        val64 (2 * sqrt64Up (zivPosUp (B.outer.centralBox o))) := by
      rw [val64_mul_nat, Nat.cast_ofNat]
    have hsum := upper_add he hr
    apply (mul_le_mul_of_nonneg_right (central_phi o hs) (h0.add h1).nonneg).trans
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left (upper_mul le_rfl hsum (h0.add h1).nonneg)
      (Real.exp_pos _).le

end Central

namespace Central

variable {P : Piece} (B : Central P) (o : Observation)

def eval : ℕ × ℕ :=
  if o.yu > EIGHT64 then (0, 0) else (B.floorDn o, B.width o)

theorem sound (hs : o.bk * SC64 - (1000 * mul64Dn o.yd o.yd + 0 * SC64) ≤ 20 * DEN2000) :
    SoundAt P o (o.yu ≤ EIGHT64) (B.eval o) := by
  unfold eval
  split
  · rename_i h
    exact ⟨by simp only [val64_zero, mul_zero, ENNReal.ofReal_zero]; exact bot_le,
      fun hy => False.elim (h.not_ge hy)⟩
  · exact ⟨B.floor o, fun hy => B.upper o hy hs⟩

theorem first_eq
    (hr : P.rad = radUp 0) (hi : B.inner = mIn0Even)
    (ho : B.outer.moments = wOutZ0) (hrem : B.outer.errors = wRem0)
    (hw : B.outer.root = w0SqrtUp 0) :
    B.eval o = evalBand0 o.yd o.yu o.gd o.gu o.bk := by
  delta eval floorDn width OuterTable.centralBox OuterTable.raw OuterTable.widen
    OuterTable.symmetric centralWidth centralForm curvatureUp massDn densityDn densityArg
    evalBand0
  generalize mul64Up = up
  generalize mul64Dn = dn
  generalize sqrt64Up = rootFn
  generalize band0CSLoop = loop
  generalize zivMul = prod
  generalize zivAdd = plus
  generalize zivSub = minus
  as_aux_lemma =>
    rw [hr, hi, ho, hrem, hw]
    dsimp only
    generalize loop (2 * o.yd) (2 * o.yu) wOutZ0 invFact19 true SC64 SC64
      zivZero zivZero zivZero zivZero zivZero zivZero zivZero zivZero zivZero zivZero = z
    rcases z with ⟨⟨c0, c1, c2, c3, c4⟩, s0, s1, s2, s3, s4⟩
    as_aux_lemma => rfl

end Central

def shiftedForm (a b : ZBox) (r : Fin 5 → ZBox) : ZBox :=
  let a0 := zivMul a a
  let a1 := zivScale2 (zivMul a b)
  let a2 := zivSub (zivMul b b) (zivScale2 a)
  let a3 := zivNeg (zivScale2 b)
  zivAdd (zivAdd (zivAdd (zivAdd (zivMul a0 (r 0)) (zivMul a1 (r 1)))
    (zivMul a2 (r 2))) (zivMul a3 (r 3))) (r 4)

def expWidth (lo hi rad shift bk : ℕ) :=
  let num := 1000 * mul64Dn lo lo + shift * SC64
  let sub := bk * SC64 + 2000 * mul64Up (hi + P014_UP) rad
  if num ≥ sub then decay64Up (num - sub) DEN2000 else expPos64Up (sub - num) DEN2000

namespace Shifted

variable {P : Piece} (B : Shifted P) (o : Observation)

def aBox := zivAdd zivOne (zivMul (B.tBox o) (B.gBox o))
def bBox := zivSub (B.tBox o) (B.gBox o)
def momentBox := B.outer.widen (B.outer.shifted (B.tBox o))
def slopeBox := shiftedForm (B.aBox o) (B.bBox o) (B.momentBox o)
def variation := mul64Up P.rad (zivAbsUp (B.bBox o) + P028_UP + P.rad)
def distDn := max (o.yd - B.cu) (B.cd - o.yu)

def direct :=
  let z := expWidth (B.distDn o) (zivAbsUp (B.tBox o)) P.rad P.shift o.bk
  mul64Up (mul64Up PHI0_UP z)
    (sqrt64Up (zivPosUp (B.slopeBox o)) + mul64Up (B.variation o)
      (sqrt64Up (zivPosUp (B.momentBox o 0))))

def reflected :=
  let z := decayHalfShiftUp (o.yd + B.cd - P015_UP) P.shift o.bk
  15000 * mul64Up (mul64Up PHI0_UP z) B.outer.root

def eval (i : Fin 6) : ℕ × ℕ :=
  if zivAbsUp (B.tBox o) > bandCutLim i.val then (0, 0)
  else (B.floorDn o, B.direct o + B.reflected o)

end Shifted

def shiftedPoly (t g d : ℝ) := 1 + t * g + (t - g) * d - d^2

theorem shifted_identity (I : WeightedInterval) (t g : ℝ) :
    let a := 1 + t * g
    let b := t - g
    let U := I.transform (fun d => Real.exp (2 * t * d))
    I.avg (fun d => (Real.exp (t * d) * shiftedPoly t g d)^2) =
      a * a * U 0 + 2 * (a * b) * U 1 + (b * b - 2 * a) * U 2 +
        -(2 * b) * U 3 + U 4 := by
  intro a b U
  let F (n : ℕ) (d : ℝ) := d^n * Real.exp (2 * t * d)
  have e : (fun d => (Real.exp (t * d) * shiftedPoly t g d)^2) = fun d =>
      a * a * F 0 d + 2 * (a * b) * F 1 d + (b * b - 2 * a) * F 2 d +
        -(2 * b) * F 3 d + F 4 d := by
    funext d
    change (Real.exp (t * d) * (a + b * d - d^2))^2 = _
    rw [mul_pow, ← Real.exp_nat_mul]
    unfold F
    push_cast
    rw [← mul_assoc]
    ring
  rw [e]
  unfold F
  simp (disch := fun_prop) only [I.add, I.smul]
  rfl

namespace Shifted

variable {P : Piece} (B : Shifted P) (o : Observation)

theorem limit {i : Fin 6} (h : zivAbsUp (B.tBox o) ≤ bandCutLim i.val) :
    zivAbsUp (B.tBox o) ≤ TWELVE64 :=
  h.trans (by fin_cases i <;> decide)

theorem slope_energy (h : zivAbsUp (B.tBox o) ≤ TWELVE64) :
    Energy P.outer (fun d =>
      Real.exp ((o.y - P.center) * d) * shiftedPoly (o.y - P.center) (P.center - o.g) d)
      (val64 (sqrt64Up (zivPosUp (B.slopeBox o)))) := by
  apply Energy.of_box (by unfold shiftedPoly; fun_prop)
  rw [shifted_identity]
  have ha := zivAdd_mem zivOne_mem (zivMul_mem (B.t_mem o) (B.g_mem o))
  have hb := zivSub_mem (B.t_mem o) (B.g_mem o)
  have hr := B.outer.shifted_mem (B.t_mem o) h
  have h0 := zivMul_mem (zivMul_mem ha ha) (hr 0)
  have h1 := zivMul_mem (zivScale2_mem (zivMul_mem ha hb)) (hr 1)
  have h2 := zivMul_mem (zivSub_mem (zivMul_mem hb hb) (zivScale2_mem ha)) (hr 2)
  have h3 := zivMul_mem (zivNeg_mem (zivScale2_mem hb)) (hr 3)
  exact zivAdd_mem (zivAdd_mem (zivAdd_mem (zivAdd_mem h0 h1) h2) h3) (hr 4)

theorem exp_energy (h : zivAbsUp (B.tBox o) ≤ TWELVE64) :
    Energy P.outer (fun d => Real.exp ((o.y - P.center) * d))
      (val64 (sqrt64Up (zivPosUp (B.momentBox o 0)))) := by
  apply Energy.of_box (by fun_prop)
  have h0 := B.outer.shifted_mem (B.t_mem o) h 0
  simpa only [WeightedInterval.transform, Fin.val_zero, pow_zero, one_mul, mul_assoc,
    ← Real.exp_nat_mul, Nat.cast_ofNat, momentBox] using h0

end Shifted

def oscillation (t g r : ℝ) := r * (|t - g| + 28/100 + r)

def envelope (t r : ℝ) := phi 0 * Real.exp (-(t^2) / 2 + (|t| + 14/100) * r)

def directBound (t g r d : ℝ) := envelope t r *
  (|Real.exp (t*d) * shiftedPoly t g d| + oscillation t g r * Real.exp (t*d))

theorem oscillation_nonneg (t g : ℝ) {r : ℝ} (hr : 0 ≤ r) : 0 ≤ oscillation t g r := by
  unfold oscillation
  positivity

theorem envelope_nonneg (t r : ℝ) : 0 ≤ envelope t r :=
  mul_nonneg (phi_pos _).le (Real.exp_pos _).le

theorem poly_tube (t g : ℝ) {d δ r : ℝ} (hd : |d| ≤ 14/100) (hδ : |δ| ≤ r) :
    |1 + (g + d + δ) * (t - d - δ)| ≤ |shiftedPoly t g d| + oscillation t g r := by
  have he : 1 + (g + d + δ) * (t - d - δ) =
      shiftedPoly t g d + δ * ((t - g) - 2*d - δ) := by unfold shiftedPoly; ring
  rw [he]
  refine (abs_add_le _ _).trans (add_le_add le_rfl ?_)
  rw [abs_mul]
  apply mul_le_mul hδ _ (abs_nonneg _) ((abs_nonneg _).trans hδ)
  refine (abs_sub _ _).trans (add_le_add ((abs_sub _ _).trans (add_le_add le_rfl ?_)) hδ)
  rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
  linarith only [hd]

theorem direct_tube (y g c : ℝ) {v u r : ℝ} (hd : |v - c| ≤ 14/100) (hu : |u - v| ≤ r) :
    |sideSlope y g u| ≤
      Real.exp (-((v - c)^2) / 2) * directBound (y - c) (c - g) r (v - c) := by
  let t := y - c
  let d := v - c
  let δ := u - v
  let b := c - g
  have hq : |1 + (u - g) * (y - u)| ≤ |shiftedPoly t b d| + oscillation t b r := by
    rw [show u - g = b + d + δ by unfold b d δ; ring,
      show y - u = t - d - δ by unfold t d δ; ring]
    exact poly_tube t b hd hu
  have hφ : phi (y - u) ≤ envelope t r * Real.exp (-(d^2)/2) * Real.exp (t*d) := by
    have hδ : (t - d)*δ ≤ (|t| + 14/100)*r := by
      apply (le_abs_self _).trans
      rw [abs_mul]
      exact mul_le_mul ((abs_sub _ _).trans (add_le_add le_rfl hd)) hu
        (abs_nonneg _) (by positivity)
    unfold envelope
    rw [phi_exp (y-u), mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    apply Real.exp_le_exp.mpr
    rw [show y - u = t - d - δ by unfold t d δ; ring]
    nlinarith only [hδ, sq_nonneg δ]
  unfold sideSlope
  rw [abs_mul, abs_of_pos (phi_pos _)]
  apply (mul_le_mul hq hφ (phi_pos _).le
    (add_nonneg (abs_nonneg _) (oscillation_nonneg _ _ ((abs_nonneg _).trans hu)))).trans_eq
  unfold directBound
  rw [abs_mul, abs_of_pos (Real.exp_pos _)]
  unfold t b d
  ring

theorem reverse_tube (o : Observation) {v u c r : ℝ} (hc : 6 ≤ c) (hc' : c ≤ 37)
    (hd : |v - c| ≤ 14/100) (hu : |u - v| ≤ r) (hr : r ≤ 1/100) :
    |sideSlope o.y o.g (-u)| ≤
      Real.exp (-((v - c)^2)/2) * (15000 * phi (o.y + c - 15/100)) := by
  have hu' : |u - c| ≤ 15/100 := by
    apply (abs_sub_le u v c).trans
    linarith only [hd, hu, hr]
  obtain ⟨hl, hh⟩ := abs_le.mp hu'
  have hx : 0 ≤ u := by linarith
  have hy := o.y_nn
  have hg := o.g_nn
  have hq : |1 + (-u - o.g) * (o.y - -u)| ≤ 11000 := by
    apply (abs_add_le _ _).trans
    rw [abs_one, abs_mul, sub_neg_eq_add, sub_eq_add_neg (-u), ← neg_add,
      abs_neg, abs_of_nonneg (add_nonneg hx hg),
      abs_of_nonneg (add_nonneg hy hx)]
    have h1 : u + o.g ≤ 98 := by linarith [o.g_cap]
    have h2 : o.y + u ≤ 110 := by linarith [o.y_cap]
    linarith only [mul_le_mul h1 h2 (add_nonneg hy hx) (by norm_num)]
  have hφ : phi (o.y - -u) ≤ phi (o.y + c - 15/100) := by
    rw [phi_exp (o.y - -u), phi_exp (o.y + c - 15/100)]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    refine Real.exp_le_exp.mpr ?_
    linarith only [pow_le_pow_left₀ (by linarith : 0 ≤ o.y + c - 15/100)
      (by linarith : o.y + c - 15/100 ≤ o.y - -u) 2]
  have hs := pow_le_pow_left₀ (abs_nonneg _) hd 2
  rw [sq_abs] at hs
  have hmin : (11000 : ℝ) ≤ Real.exp (-((v-c)^2)/2) * 15000 := by
    linarith only [hs, Real.add_one_le_exp (-((v-c)^2)/2)]
  unfold sideSlope
  rw [abs_mul, abs_of_pos (phi_pos _), ← mul_assoc]
  exact mul_le_mul (hq.trans hmin) hφ (phi_pos _).le (by positivity)

theorem shifted_change (o : Observation) {v u c r : ℝ} (hc : 6 ≤ c) (hc' : c ≤ 37)
    (hd : |v - c| ≤ 14/100) (hu : |u - v| ≤ r) (hr : r ≤ 1/100) :
    |residual o.y o.g u - residual o.y o.g v| ≤ Real.exp (-((v - c)^2)/2) *
      (directBound (o.y - c) (c - o.g) r (v - c) + 15000 * phi (o.y + c - 15/100)) *
      |u - v| := by
  apply mvt_abs_sub_le (slope_deriv o.y o.g)
  intro w hw
  have hw' : |w - v| ≤ r := by
    have hm := uIcc_subset_Icc
      (show u ∈ Icc (v - r) (v + r) from by
        constructor <;> linarith [(abs_le.mp hu).1, (abs_le.mp hu).2])
      (show v ∈ Icc (v - r) (v + r) from by
        constructor <;> linarith [abs_nonneg (u-v)]) hw
    rw [abs_le]
    constructor <;> linarith [hm.1, hm.2]
  rw [mul_add]
  exact (abs_sub _ _).trans (add_le_add (direct_tube o.y o.g c hd hw')
    (reverse_tube o hc hc' hd hw' hr))

theorem exp_width_bound {t : ℝ} {lo hi rad shift bk : ℕ}
    (hl : val64 lo ≤ |t|) (hh : |t| ≤ val64 hi)
    (hs : bk * SC64 + 2000 * mul64Up (hi + P014_UP) rad -
      (1000 * mul64Dn lo lo + shift * SC64) ≤ 20 * DEN2000) :
    Real.exp ((bk : ℝ) / 2000 - (shift : ℝ) / 2000 - t^2/2 + (|t| + 14/100)*val64 rad) ≤
      val64 (expWidth lo hi rad shift bk) := by
  let a := 1000 * mul64Dn lo lo + shift * SC64
  let b := bk * SC64 + 2000 * mul64Up (hi + P014_UP) rad
  have hl2 : val64 (mul64Dn lo lo) ≤ t^2 := by
    rw [← sq_abs, sq]
    exact (mul64Dn_le _ _).trans (mul_self_le_mul_self (val64_nonneg _) hl)
  have hrad := upper_mul (upper_add hh p014_bound) (le_refl (val64 rad)) (val64_nonneg _)
  have h : (bk : ℝ) / 2000 - (shift : ℝ) / 2000 - t^2/2 + (|t| + 14/100)*val64 rad ≤
      (val64 b - val64 a) / 2000 := by
    unfold b a
    rw [val64_add, val64_add, val64_nat_mul_sc64, val64_nat_mul_sc64,
      val64_mul_nat, val64_mul_nat]
    push_cast
    linarith only [hl2, hrad]
  apply (Real.exp_le_exp.mpr h).trans
  change _ ≤ val64 (if a ≥ b then decay64Up (a - b) DEN2000 else expPos64Up (b - a) DEN2000)
  split
  · rename_i hab
    refine le_trans ?_ (decay64Up_ge _ _ den2000_pos)
    apply le_of_eq
    congr 1
    unfold val64 DEN2000
    rw [Nat.cast_sub hab]
    push_cast
    field_simp [sc64_pos_r.ne']
    ring
  · rename_i hab
    refine le_trans ?_ (expPos64Up_ge den2000_pos (decay64Dn_pos_of_le den2000_pos hs))
    apply le_of_eq
    congr 1
    change _ = ((b - a : ℕ) : ℝ) / (DEN2000 : ℝ)
    unfold val64 DEN2000
    rw [Nat.cast_sub (le_of_not_ge hab)]
    push_cast
    field_simp [sc64_pos_r.ne']

theorem shifted_phi_upper {bk shift q : ℕ} {x : ℝ}
    (h : Real.exp ((bk : ℝ) / 2000 - (shift : ℝ) / 2000 + x) ≤ val64 q) :
    Real.exp (-((shift : ℝ) / 2000)) * (phi 0 * Real.exp x) ≤
      Real.exp (-((bk : ℝ) / 2000)) * val64 (mul64Up PHI0_UP q) := by
  apply le_trans _ (mul_le_mul_of_nonneg_left
    (upper_mul Geometry.PHI0_UP_ge h (Real.exp_pos _).le) (Real.exp_pos _).le)
  rw [mul_left_comm, mul_left_comm _ (phi 0), ← Real.exp_add, ← Real.exp_add]
  apply le_of_eq
  congr 2
  ring

namespace Shifted

variable {P : Piece} (B : Shifted P) (o : Observation)

theorem variation_bound :
    oscillation (o.y - P.center) (P.center - o.g) (val64 P.rad) ≤ val64 (B.variation o) := by
  have hb := zivAbsUp_ge (zivSub_mem (B.t_mem o) (B.g_mem o))
  have hr := val64_nonneg P.rad
  exact upper_mul (le_refl _) (upper_add (upper_add hb p028_bound) (le_refl _))
    (by positivity)

theorem direct_scale (h : B.safe o) :
    Real.exp (-((P.shift : ℝ) / 2000)) * envelope (o.y - P.center) (val64 P.rad) ≤
      Real.exp (-((o.bk : ℝ) / 2000)) * val64 (mul64Up PHI0_UP
        (expWidth (B.distDn o) (zivAbsUp (B.tBox o)) P.rad P.shift o.bk)) := by
  apply shifted_phi_upper
  rw [← add_assoc, neg_div, ← sub_eq_add_neg]
  exact exp_width_bound (dist_box_min_le o.y_lo o.y_hi B.lower B.upper)
    (zivAbsUp_ge (B.t_mem o)) h.2

theorem reflected_scale (h : B.safe o) :
    Real.exp (-((P.shift : ℝ) / 2000)) * phi (o.y + P.center - 15/100) ≤
      Real.exp (-((o.bk : ℝ) / 2000)) * val64 (mul64Up PHI0_UP
        (decayHalfShiftUp (o.yd + B.cd - P015_UP) P.shift o.bk)) := by
  have hz : val64 (o.yd + B.cd - P015_UP) ≤ o.y + P.center - 15/100 := by
    by_cases he : P015_UP ≤ o.yd + B.cd
    · rw [val64_sub he, val64_add]
      linarith only [o.y_lo, B.lower, p015_bound]
    · rw [Nat.sub_eq_zero_of_le (le_of_not_ge he), val64_zero]
      linarith only [o.y_nn, B.center_min]
  rw [phi_exp (o.y + P.center - 15/100)]
  apply shifted_phi_upper
  rw [← sub_eq_add_neg]
  exact decayHalfShiftUp_ge hz h.1

end Shifted

namespace Shifted

variable {P : Piece} (B : Shifted P) (o : Observation)

theorem direct_energy (h : B.safe o) (ht : zivAbsUp (B.tBox o) ≤ TWELVE64) :
    ∃ L, Energy P.outer (directBound (o.y - P.center) (P.center - o.g) (val64 P.rad)) L ∧
      Real.exp (-((P.shift : ℝ) / 2000)) * L ≤
        Real.exp (-((o.bk : ℝ) / 2000)) * val64 (B.direct o) := by
  have ha := (B.slope_energy o ht).abs
  have hb := (B.exp_energy o ht).scale (oscillation_nonneg (o.y - P.center)
    (P.center - o.g) (val64_nonneg P.rad))
  have hk := (ha.add hb).scale (envelope_nonneg (o.y - P.center) (val64 P.rad))
  refine ⟨_, hk, ?_⟩
  have hu := upper_add (le_refl (val64 (sqrt64Up (zivPosUp (B.slopeBox o)))))
    (upper_mul (B.variation_bound o) (le_refl _) (B.exp_energy o ht).nonneg)
  rw [← mul_assoc]
  refine (mul_le_mul_of_nonneg_right (B.direct_scale o h) (ha.add hb).nonneg).trans ?_
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left (upper_mul le_rfl hu (ha.add hb).nonneg) (Real.exp_pos _).le

theorem reflected_energy (h : B.safe o) :
    ∃ L, Energy P.outer (fun _ => 15000 * phi (o.y + P.center - 15/100)) L ∧
      Real.exp (-((P.shift : ℝ) / 2000)) * L ≤
        Real.exp (-((o.bk : ℝ) / 2000)) * val64 (B.reflected o) := by
  let z := decayHalfShiftUp (o.yd + B.cd - P015_UP) P.shift o.bk
  have hp := (phi_pos (o.y + P.center - 15/100)).le
  have hk := (Energy.of_constant B.outer).scale (mul_nonneg
    (by norm_num : (0 : ℝ) ≤ 15000) hp)
  simp only [mul_one] at hk
  refine ⟨_, hk, ?_⟩
  have he := mul_le_mul_of_nonneg_right (B.reflected_scale o h) (val64_nonneg B.outer.root)
  have hq := mul_le_mul_of_nonneg_left (mul64Up_ge (mul64Up PHI0_UP z) B.outer.root)
    (Real.exp_pos (-((o.bk : ℝ) / 2000))).le
  unfold reflected
  rw [val64_mul_nat, Nat.cast_ofNat]
  unfold z at hq
  linarith only [he, hq]

theorem coefficient_bound (h : B.safe o) (ht : zivAbsUp (B.tBox o) ≤ TWELVE64) :
    coefficient P.S P.box P.score (P.change o.y o.g) ≤
      ENNReal.ofReal ((Real.exp (-((o.bk : ℝ) / 2000)) *
        val64 (B.direct o + B.reflected o))^2) := by
  obtain ⟨L, hL, hl⟩ := B.direct_energy o h ht
  obtain ⟨M, hM, hm⟩ := B.reflected_energy o h
  refine (P.coefficient_of_majorant o (hL.add hM) ?_).trans ?_
  · intro x hx u hu
    exact shifted_change o B.center_min B.center_max
      (P.centered x (Ioo_subset_Icc_self (P.outside hx))) (P.tube x hx u hu) P.small_rad
  · apply ENNReal.ofReal_le_ofReal
    refine pow_le_pow_left₀ (mul_nonneg (Real.exp_pos _).le (hL.add hM).nonneg) ?_ 2
    rw [val64_add, mul_add, mul_add]
    exact add_le_add hl hm

theorem sound (i : Fin 6) (h : B.safe o) :
    SoundAt P o (zivAbsUp (B.tBox o) ≤ bandCutLim i.val) (B.eval o i) := by
  unfold eval
  split
  · rename_i hfar
    exact ⟨by simp only [val64_zero, mul_zero, ENNReal.ofReal_zero]; exact bot_le,
      fun ht => False.elim (hfar.not_ge ht)⟩
  · exact ⟨B.floor o, fun ht => B.coefficient_bound o h (B.limit o ht)⟩

theorem first_eq (i : Fin 6) (hcd : B.cd = c0Dn i.val) (hcu : B.cu = c0Up i.val)
    (hr : P.rad = radUp i.val) (hs : P.shift = sBand i.val)
    (hi : B.inner = mInZ i.val) (ho : B.outer.moments = wOutZ i.val)
    (hrem : B.outer.errors = wRem i.val) (hw : B.outer.root = w0SqrtUp i.val) :
    B.eval o i = evalBandPos i.val o.yd o.yu o.gd o.gu o.bk := by
  unfold Shifted.eval Shifted.floorDn Shifted.direct Shifted.reflected Shifted.slopeBox
    Shifted.variation Shifted.aBox Shifted.bBox Shifted.momentBox Shifted.distDn
    Shifted.tBox Shifted.gBox OuterTable.widen OuterTable.shifted
  rw [hcd, hcu, hr, hs, hi, ho, hrem, hw]
  unfold evalBandPos
  dsimp only
  split
  · rfl
  · obtain ⟨r0, r1, r2, r3, r4, he⟩ :
        ∃ a b c d e, wRem i.val = [a, b, c, d, e] := by
      fin_cases i <;> exact ⟨_, _, _, _, _, rfl⟩
    rw [he]
    generalize ((o.yd : ℤ) - (c0Up i.val : ℤ), (o.yu : ℤ) - (c0Dn i.val : ℤ)) = t
    generalize bandIrLoop (zivScale2 t) (wOutZ i.val)
      (if zivAbsUp t ≤ EIGHT64 then invFact19 else invFactPairs) zivOne
      zivZero zivZero zivZero zivZero zivZero = z
    rcases z with ⟨z0, z1, z2, z3, z4⟩
    delta shiftedForm expWidth massDn densityDn densityArg
    generalize mul64Up = up
    generalize mul64Dn = dn
    generalize zivMul = imul
    generalize decay64Dn = decay
    generalize sqrt64Up = root
    generalize expPos64Up = expP
    generalize bandPSumLoop = loop
    as_aux_lemma => rfl

end Shifted

end

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Soundness
