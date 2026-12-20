import AnchorPhysical

/-! Compress the physical derivative equation against the nominal basis.
Only fixed reference quadratures occur in the resulting linear system. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Panel

open Reference CentralNorm

variable {p q : Policy} {a c : Chart} {K : Model} {b : Request} {R : Prices}
    {t z : ℝ} {i : Index} {r l : Bool} {k : Degree}

def segment (i : Index) (r : Bool) : Inner :=
    if i = 0 then 0 else ⟨2*i.val - (if r then 0 else 1),by omega⟩

theorem segment_row (i : Index) (r : Bool) (h : z ∈ Ioo (0:ℝ) 1) :
        (Site.face i r z).row = segment i r := by
    rw [Site.row,shapeRow,segment]
    by_cases w : i = 0
    · simp [w]
    cases r
    · have e := (mix_mem (default_valid i).1.le (Ioo_subset_Icc_self h)).2
      have y : coord i false z ≤ base i-1 := by
          simp only [coord,pos,start,stop,splitAt,w,if_false,Bool.false_eq_true] at e ⊢
          linarith only [e]
      simp [w,y]
    have y : ¬coord i true z ≤ base i-1 := by
        simp only [coord,pos,start,stop,mix,splitAt,w,if_false,if_true]
        linarith only [h.1]
    simp [w,y]

def multiplier (i : Index) (r : Bool) (k : Degree) (z : ℝ) :=
    localMoment i r z k * (slope i (coord i r z)/0.04)

def capacity (i : Index) (r : Bool) (k : Degree) :=
    ∫ z, |multiplier i r k z| ∂Shape.uniform

def momentMatrix (i : Index) (r : Bool) (k j : Degree) :=
    ∫ z, multiplier i r k z * basis i (coord i r z) j ∂Shape.uniform

def discrepancy (K : Model) (D : Edges) (M : Moments) (l : Bool)
        (i : Index) (r : Bool) (k : Degree) :=
    M l i r k - ∑ j, momentMatrix i r k j * K.field D M (l,.inl (i,j))

theorem multiplier_cont (i : Index) (r : Bool) (k : Degree) : Continuous (multiplier i r k) :=
    (continuous_moment i r k).mul (((continuous_slope i).comp
        (continuous_coord i r)).div_const _)

theorem multiplier_diag (h : K.Checked) (i : Index) (r : Bool) (k : Degree)
        (e : z ∈ Icc (0:ℝ) 1) :
        multiplier i r k z * diag (.face i r z) = localMoment i r z k := by
    have v : 0 < 0.04/slope i (coord i r z) := h.positive (.face i r z) e
    have d : slope i (coord i r z) ≠ 0 := by
        intro a
        rw [a,div_zero] at v
        exact lt_irrefl _ v
    rw [multiplier,diag,mul_assoc,div_mul_div_cancel₀ (by norm_num),div_self d,mul_one]

theorem integrate_response (K : Model) (D : Edges) (M : Moments)
        (l : Bool) (i : Index) (r : Bool) (k : Degree) :
        let f := fun z => multiplier i r k z * K.response D M l (.face i r z)
        Integrable f Shape.uniform ∧
        (∫ z, f z ∂Shape.uniform) = ∑ j, momentMatrix i r k j * K.field D M (l,.inl (i,j)) := by
    have g (j : Degree) (_ : j ∈ Finset.univ) :=
        (integ (((multiplier_cont i r k).mul
            ((((smooth_signal i 0).continuous.comp (continuous_coord i r)).sub
                (continuous_const (y := center i))).pow j.val)).continuousOn)).mul_const
            (K.field D M (l,.inl (i,j)))
    simp only [Model.response,Finset.mul_sum,← mul_assoc]
    refine ⟨integrable_finset_sum _ g,?_⟩
    refine (integral_finset_sum _ g).trans ?_
    simp only [integral_mul_const,momentMatrix,basis,comp_apply]

/-! Pass both signed row bounds through the moment integral before
applying any matrix inequality. -/

def Bands (K : Model) (R : Prices) (D : Edges) (M : Moments) :=
    ∀ i r k,
        let e := fun l => discrepancy K D M l i r k
        (∀ l, |e l| ≤ capacity i r k * R.ordinary (segment i r)) ∧
        |(e false-e true)/2| ≤ capacity i r k * R.phase (segment i r)

def weightedError (K : Model) (b : Request) (p : Policy) (a : Chart)
        (q : Policy) (c : Chart) (l : Bool) (i : Index) (r : Bool) (k : Degree) (z : ℝ) :=
    multiplier i r k z * K.applied (shifts b.two a.atCut c.atCut)
        (moments b.two p a q c) l (.face i r z) (speedAt b.two p a q c l i r z)

theorem Actual.weighted (u : Actual K b p a q c) (h : K.Checked)
        (l : Bool) (i : Index) (r : Bool) (k : Degree) :
        let f := weightedError K b p a q c l i r k
        Integrable f Shape.uniform ∧
        (∫ z, f z ∂Shape.uniform) = discrepancy K (shifts b.two a.atCut c.atCut)
            (moments b.two p a q c) l i r k := by
    let D := shifts b.two a.atCut c.atCut
    let M := moments b.two p a q c
    let w := speedAt b.two p a q c l i r
    let f (z : ℝ) := localMoment i r z k*w z
    let g (z : ℝ) := multiplier i r k z*K.response D M l (.face i r z)
    have a₀ : Integrable f Shape.uniform := integ
        ((continuous_moment i r k).continuousOn.mul (u.continuous_speed l i r))
    obtain ⟨a₁,e⟩ := integrate_response K D M l i r k
    have y : weightedError K b p a q c l i r k =ᵐ[Shape.uniform] f-g := by
        filter_upwards [Shape.uniform_ae] with z v
        simp only [weightedError,Model.applied,mul_sub,← mul_assoc,
            multiplier_diag h i r k (Ioo_subset_Icc_self v)]
        rfl
    exact ⟨(a₀.sub a₁).congr y.symm,(integral_congr_ae y).trans
        ((integral_sub' a₀ a₁).trans (congrArg ((∫ z, f z ∂Shape.uniform)-·) e))⟩

theorem price_integral {f : ℝ → ℝ} (m : Integrable f Shape.uniform)
        (u : ∀ z ∈ Ioo (0:ℝ) 1, |f z| ≤ |multiplier i r k z| * t) :
        |∫ z, f z ∂Shape.uniform| ≤ capacity i r k*t := by
    refine abs_integral_le_integral_abs.trans ?_
    rw [capacity,← integral_mul_const]
    exact integral_mono_ae m.abs (((integ (multiplier_cont i r k).continuousOn).abs).mul_const t)
        (Shape.uniform_ae.mono u)

theorem Actual.bands (u : Actual K b p a q c) (h : K.Checked) (m : RowTests K b R) :
        Bands K R (shifts b.two a.atCut c.atCut) (moments b.two p a q c) := by
    intro i r k
    dsimp only
    have e (z : ℝ) (v : z ∈ Ioo (0:ℝ) 1) :=
        u.limits m (.face i r z) (Ioo_subset_Icc_self v)
    have a := u.weighted h false i r k
    have d := u.weighted h true i r k
    constructor
    · intro l
      obtain ⟨j,y⟩ := u.weighted h l i r k
      rw [← y]
      apply price_integral j
      intro z v
      rw [weightedError,abs_mul,← segment_row i r v]
      exact mul_le_mul_of_nonneg_left ((e z v).1 l) (abs_nonneg _)
    rw [← a.2,← d.2,← integral_sub a.1 d.1,← integral_div]
    apply price_integral ((a.1.sub' d.1).div_const 2)
    intro z v
    rw [weightedError,weightedError,← mul_sub,mul_div_assoc,abs_mul,← segment_row i r v]
    exact mul_le_mul_of_nonneg_left (e z v).2 (abs_nonneg _)

end Panel

namespace Panel

open Reference CentralNorm

/-! Elimination of the continuum variables. The remaining unknowns
are twelve scalar endpoint velocities and two panels of 36 moments for
each of twelve oriented bands. Only fixed quadratures, linear
constraints and one-dimensional polynomial envelopes remain. -/

structure FiniteRows (K : Model) (R : Prices) (D : Edges) (M : Moments) : Prop where
    ties : ∀ j, Limits R (.seam j)
        (fun l => K.applied D M l (.seam j) (D l j.castSucc))
    bands : Bands K R D M

structure Return where
    rad : Inner → ℝ
    angle : ℝ

def load (K : Model) (D : Edges) (M : Moments) (l : Bool) (s : Site) :=
    K.response D M l s - diag s*(conversion D l s + phaseAt D l*K.axis s)

/-- Finite matrix norm tests. The last test bounds a linear form of
the moment vector plus the independent local diagonal residual. -/
structure MatrixTest (K : Model) (R : Prices) (edge : ℝ) (L : Return) : Prop where
    phase : ∀ D M, (∀ l, |D l 5| ≤ edge) → FiniteRows K R D M → |mid D| ≤ L.angle
    cut : ∀ D M, (∀ l, |D l 5| ≤ edge) → FiniteRows K R D M → ∀ l j,
        |D l j.castSucc - phaseAt D l*K.tiltCuts j| ≤ L.rad (cutRow j)
    profile : ∀ D M, (∀ l, |D l 5| ≤ edge) → FiniteRows K R D M →
        ∀ l i r z, z ∈ Icc (0:ℝ) 1 →
        let s := Site.face i r z
        |load K D M l s| + R.ordinary s.row ≤ diag s * L.rad s.row

structure Verified (K : Model) (b : Request) (p : Policy) (a : Chart)
        (q : Policy) (c : Chart) (L : Return) : Prop where
    phase : |mid (shifts b.two a.atCut c.atCut)| ≤ L.angle
    off : ∀ l s, s.Valid →
        |vDiff b.two p a q c l s - phaseAt (shifts b.two a.atCut c.atCut) l*K.axis s| ≤
            L.rad s.row

variable {p q : Policy} {a c : Chart} {K : Model} {b : Request} {R : Prices} {L : Return}

theorem Actual.finite (h : Actual K b p a q c) (k : K.Checked)
        (m : RowTests K b R) :
        FiniteRows K R (shifts b.two a.atCut c.atCut) (moments b.two p a q c) :=
    ⟨fun j => h.limits m (.seam j) trivial,h.bands k m⟩

theorem reconstruction (K : Model) (t u : Edges) (M : Moments) (l : Bool) (s : Site)
        (v w : Pair) (two : Bool) :
        let D := shifts two t u
        diag s * (delta two t u l s v w - phaseAt D l*K.axis s) =
            load K D M l s + K.applied D M l s (speeds two t u l s v w) := by
    simp only [load,Model.applied,speeds,velocity_eq,delta]
    ring

theorem Actual.solve (h : Actual K b p a q c) (k : K.Checked)
        (m : RowTests K b R) (w : MatrixTest K R b.delta.edge L) :
        Verified K b p a q c L := by
    have e := h.edges.step.2
    have f := h.finite k m
    refine ⟨w.phase _ _ e f,?_⟩
    intro l s j
    cases s with
    | seam i =>
        have u := w.cut _ _ e f l i
        exact u
    | face i r z =>
        let s := Site.face i r z
        let D := shifts b.two a.atCut c.atCut
        let M := moments b.two p a q c
        have u := w.profile _ _ e f l i r z j
        have v := (h.limits m s j).1 l
        have d := k.positive s j
        apply le_of_mul_le_mul_left _ d
        rw [← abs_of_pos d,← abs_mul]
        change |diag s * (delta b.two a.atCut c.atCut l s (atSite p a l s) (atSite q c l s)
            - phaseAt D l*K.axis s)| ≤ |diag s| * L.rad s.row
        rw [reconstruction K _ _ M,abs_of_pos d]
        exact (abs_add_le _ _).trans ((add_le_add le_rfl v).trans u)

end Panel

namespace Panel

open Reference

/-! Reference ranges at the last two finite bands. Chebyshev coefficients
are accounted for at phase zero, including the even phase terms. -/

theorem mode_cos (x : ℝ) (n : ℕ) : mode (Real.cos x) n = Real.cos (n*x) := by
    induction n using Nat.twoStepInduction with
    | zero => simp [mode]
    | one => simp [mode]
    | more n a b =>
        rw [mode,a,b,Real.two_mul_cos_mul_cos]
        rw [show x-↑(n+1)*x = -((n:ℝ)*x) by push_cast; ring,
            show x+↑(n+1)*x = ↑(n+2)*x by push_cast; ring,Real.cos_neg]
        ring

theorem mode_bound {x : ℝ} (h : x ∈ Icc (-1:ℝ) 1) (n : ℕ) : |mode x n| ≤ 1 := by
    have j := mode_cos (Real.arccos x) n
    rw [Real.cos_arccos h.1 h.2] at j
    rw [j]
    exact Real.abs_cos_le_one _

def amplitude (i : Index) :=
    ∑ k : Fin 15, |phasePoly (curves i k.succ) 0|

theorem range_signal (i : Index) {x : ℝ} (h : x ∈ Icc (prev i 0) (base i)) :
        |signal i 0 x-center i| ≤ amplitude i := by
    have m : 0 < base i - prev i 0 := by linarith [nominal_width i]
    have u : 2*(x-prev i 0)/(base i-prev i 0)-1 ∈ Icc (-1:ℝ) 1 := by
        constructor
        · have z := div_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 2)
              (sub_nonneg.mpr h.1)) m.le
          linarith
        have z : 2*(x-prev i 0)/(base i-prev i 0) ≤ 2 :=
            (div_le_iff₀ m).mpr (by linarith [h.2])
        linarith
    simp only [signal,cut_zero,center]
    rw [Fin.sum_univ_succ,Fin.val_zero,mode,mul_one,add_sub_cancel_left]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
    rw [abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg _) (mode_bound u _)

def coefficient (i : Index) (j : Fin 16) : ℤ :=
    curves i j 0 - curves i j 2 + curves i j 4

def size (i : Index) : ℤ := ∑ j : Fin 15, |coefficient i j.succ|
def atLeft (i : Index) : ℤ := ∑ j : Fin 16, coefficient i j * (-1:ℤ)^j.val

theorem scaled (i : Index) (j : Fin 16) :
        phasePoly (curves i j) 0 = (coefficient i j:ℝ) / 10^15 := by
    let a := curves i j
    change phasePoly a 0 = (↑(a 0 - a ⟨2,by decide⟩ + a ⟨4,by decide⟩):ℝ) / 10^15
    norm_num [phasePoly]
    ring

theorem amp_scaled (i : Index) : amplitude i = (size i:ℝ) / 10^15 := by
    unfold amplitude size
    simp only [Int.cast_sum,Int.cast_abs,Finset.sum_div,scaled,abs_div,abs_pow,
        abs_of_nonneg (by norm_num : (0:ℝ) ≤ 10)]

theorem fourth_amp : |center 4 - 27.92| + amplitude 4 < 0.13 := by
    have k : size 4 = 125665296193802 := by
        simp only [size,Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty,add_zero]
        rfl
    rw [center,scaled,amp_scaled,k,show coefficient 4 0 = 27919069043051018 from rfl]
    norm_num

theorem fifth_amp : |center 5 - 36.006| + amplitude 5 < 0.132 := by
    have k : size 5 = 131767362488989 := by
        simp only [size,Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty,add_zero]
        rfl
    rw [center,scaled,amp_scaled,k,show coefficient 5 0 = 36005799848095650 from rfl]
    norm_num

theorem start_signal (i : Index) :
        signal i 0 (prev i 0) =
            ∑ j : Fin 16, phasePoly (curves i j) 0 * (-1:ℝ)^j.val := by
    have v (n : ℕ) : mode (-1) n = (-1:ℝ)^n := by
        have a := Cal.mode_sign 1 n
        have b := mode_cos 0 n
        simp only [Real.cos_zero,mul_zero] at b
        rw [a,b,mul_one]
    simp only [signal,sub_self,mul_zero,zero_div,zero_sub,v]

theorem left_signal_exact : signal 5 0 (prev 5 0) = 35.877725291343689 := by
    have k : atLeft 5 = 35877725291343689 := by
        simp only [atLeft,Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty,add_zero]
        rfl
    have l : signal 5 0 (prev 5 0) = (atLeft 5:ℝ) / 10^15 := by
        rw [start_signal]
        simp only [atLeft,Int.cast_sum,Int.cast_mul,Int.cast_pow,Int.cast_neg,Int.cast_one,
            Finset.sum_div,scaled,div_mul_eq_mul_div]
    rw [l,k]
    norm_num

end Panel

namespace Panel

open Reference CentralNorm

variable {p q : Policy} {a c : Chart} {K : Model} {b : Request} {R : Prices}
    {t z : ℝ} {i : Index} {r l : Bool} {k : Degree}

/-! Homogeneity of the compressed residuals and the returned physical
coordinates, including the phase and the two exterior endpoints. -/

def Prices.times (R : Prices) (t : ℝ) : Prices :=
    ⟨fun i => t*R.ordinary i,fun i => t*R.phase i⟩

namespace Scaling

variable (t : ℝ) (D : Edges) (M : Moments)

theorem midpoint : mid (t • D) = t*mid D := by
    simp only [mid,Pi.smul_apply,smul_eq_mul]
    ring

theorem phase (l : Bool) : phaseAt (t • D) l = t*phaseAt D l := by
    cases l <;> simp [phaseAt,orient,midpoint]

theorem lower (l : Bool) (i : Index) : low (t • D) l i = t*low D l i := by
    by_cases h : i = 0 <;> simp [low,h]

theorem motion (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        move (t • D) l i r z = t*move D l i r z := by
    by_cases h : i = 0 <;> cases r <;> simp [move,mix,lower,h] <;> ring

theorem convert (l : Bool) (s : Site) :
        conversion (t • D) l s = t*conversion D l s := by
    cases s
    · simp only [conversion,phase,motion]
      ring
    simp [conversion]

theorem column (j : Feature) : columns (t • D) (t • M) j = t*columns D M j := by
    rcases j with ⟨l,⟨i,k⟩|g⟩ <;> simp [columns] <;> ring

theorem field (K : Model) (j : Feature) :
        K.field (t • D) (t • M) j = t*K.field D M j := by
    simp only [Model.field,column,Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring

theorem response (K : Model) (l : Bool) (s : Site) :
        K.response (t • D) (t • M) l s = t*K.response D M l s := by
    cases s
    · simp only [Model.response,field,Finset.mul_sum]
      exact Finset.sum_congr rfl fun _ _ => by ring
    exact field t D M K _

theorem tie (K : Model) (l : Bool) (j : Fin 5) :
        K.applied (t • D) (t • M) l (.seam j) ((t • D) l j.castSucc) =
            t*K.applied D M l (.seam j) (D l j.castSucc) := by
    simp only [Model.applied,response,Pi.smul_apply,smul_eq_mul]
    ring

theorem band (K : Model) (l : Bool) (i : Index) (r : Bool) (k : Degree) :
        discrepancy K (t • D) (t • M) l i r k = t*discrepancy K D M l i r k := by
    simp only [discrepancy,Pi.smul_apply,smul_eq_mul,field,mul_sub,Finset.mul_sum]
    exact congrArg (_-·) (Finset.sum_congr rfl fun _ _ => by ring)

theorem axis (K : Model) (l : Bool) (s : Site) :
        load K (t • D) (t • M) l s = t*load K D M l s := by
    rw [load,load,response,convert,phase]
    ring

theorem normalize {x y t : ℝ} (p : 0 < t) : |t⁻¹*x| ≤ y ↔ |x| ≤ t*y := by
    rw [abs_mul,abs_of_pos (inv_pos.mpr p),inv_mul_le_iff₀ p]

theorem split {x y t : ℝ} : (t*x-t*y)/2 = t*((x-y)/2) := by ring

end Scaling

open Scaling

theorem FiniteRows.unit {D : Edges} {M : Moments} (h : FiniteRows K (R.times t) D M)
        (p : 0 < t) : FiniteRows K R (t⁻¹ • D) (t⁻¹ • M) := by
    constructor
    · intro j
      have a := h.ties j
      simp only [Limits,tie,Scaling.split,normalize p]
      exact a
    intro i r k
    have a := h.bands i r k
    simp only [band,Scaling.split,normalize p]
    simp only [Prices.times] at a
    constructor
    · intro l
      exact (a.1 l).trans_eq (mul_left_comm _ _ _)
    exact a.2.trans_eq (mul_left_comm _ _ _)

def Return.times (L : Return) (t : ℝ) : Return :=
    ⟨fun i => t*L.rad i,t*L.angle⟩

theorem MatrixTest.times {d : ℝ} {L : Return} (h : MatrixTest K R d L) (p : 0 < t) :
        MatrixTest K (R.times t) (t*d) (L.times t) := by
    have e (D : Edges) (b : ∀ l, |D l 5| ≤ t*d) (l : Bool) :
            |(t⁻¹ • D : Edges) l 5| ≤ d := (normalize p).mpr (b l)
    constructor
    · intro D M b f
      have a := h.phase _ _ (e D b) (f.unit p)
      rw [Scaling.midpoint,normalize p] at a
      exact a
    · intro D M b f l j
      have a := h.cut _ _ (e D b) (f.unit p) l j
      rw [Scaling.phase,Pi.smul_apply,Pi.smul_apply,smul_eq_mul,
          mul_assoc,← mul_sub,normalize p] at a
      exact a
    intro D M b f l i r z hz
    have a := h.profile _ _ (e D b) (f.unit p) l i r z hz
    dsimp only at a ⊢
    rw [axis,abs_mul,abs_of_pos (inv_pos.mpr p)] at a
    have g := mul_le_mul_of_nonneg_left a p.le
    rw [mul_add,← mul_assoc,mul_inv_cancel₀ p.ne',one_mul,mul_left_comm t (diag _)] at g
    exact g

end Panel

end

end Witsenhausen.Anchor
