import Discharge.Calibration

/-! Gaussian mean of the last moving tile. Integrate a polynomial times
the source density by parts. Its boundary terms vanish for every phase.
The residual is an integer polynomial in the phase and the tile coordinate,
checked coefficient by coefficient. -/

namespace Witsenhausen.Anchor.Discharge.Calibration.Mean

open Cal Reference MeasureTheory Set
noncomputable section

/-- The inner list indexes powers of the physical phase. The outer
list indexes powers of the normalized coordinate in [-1,1]. -/
abbrev Poly := List ℤ
abbrev Surface := List Poly

def atPhase : Poly → ℝ → ℝ
    | [], _ => 0
    | c::p, t => c + t * atPhase p t

def eval : Surface → ℝ → ℝ → ℝ
    | [], _, _ => 0
    | c::p, t, u => atPhase c t + u * eval p t u

def merge : Poly → Poly → Poly
    | [], p => p
    | p, [] => p
    | a::p, b::q => (a+b)::merge p q

def scale (k : ℤ) (p : Poly) := p.map (k * ·)

def prod : Poly → Poly → Poly
    | [], _ => []
    | c::p, q => merge (scale c q) (0::prod p q)

def plus : Surface → Surface → Surface
    | [], p => p
    | p, [] => p
    | a::p, b::q => merge a b :: plus p q

def times (q : Poly) (p : Surface) : Surface := p.map (prod q)

def diff : Surface → Surface
    | [] => []
    | _::p => plus p ([]::diff p)

theorem at_merge (p q : Poly) (t : ℝ) : atPhase (merge p q) t = atPhase p t + atPhase q t := by
    induction p generalizing q with
    | nil => simp [merge,atPhase]
    | cons a p ih =>
        cases q with
        | nil => simp [merge,atPhase]
        | cons b q => simp only [merge,atPhase,Int.cast_add,ih]; ring

theorem at_scale (k : ℤ) (p : Poly) (t : ℝ) : atPhase (scale k p) t = k*atPhase p t := by
    induction p with
    | nil => simp [scale,atPhase]
    | cons c p ih =>
        simp only [scale,List.map_cons,atPhase,Int.cast_mul] at ih ⊢
        rw [ih]
        ring

theorem at_prod (p q : Poly) (t : ℝ) : atPhase (prod p q) t = atPhase p t * atPhase q t := by
    induction p with
    | nil => simp [prod,atPhase]
    | cons c p ih =>
        rw [prod,at_merge,at_scale,atPhase,Int.cast_zero,ih,atPhase]
        ring

theorem eval_plus (p q : Surface) (t u : ℝ) :
        eval (plus p q) t u = eval p t u + eval q t u := by
    induction p generalizing q with
    | nil => simp [plus,eval]
    | cons a p ih =>
        cases q with
        | nil => simp [plus,eval]
        | cons b q => simp only [plus,eval,at_merge,ih]; ring

theorem eval_times (q : Poly) (p : Surface) (t u : ℝ) :
        eval (times q p) t u = atPhase q t * eval p t u := by
    induction p with
    | nil => simp [times,eval]
    | cons c p ih =>
        simp only [times,List.map_cons,eval,at_prod] at ih ⊢
        rw [ih]
        ring

theorem eval_deriv (p : Surface) (t u : ℝ) :
        HasDerivAt (eval p t) (eval (diff p) t u) u := by
    induction p with
    | nil =>
        simpa only [diff,eval] using hasDerivAt_const u (0:ℝ)
    | cons c p ih =>
        change HasDerivAt (fun x => atPhase c t + x * eval p t x) _ u
        have h := ((hasDerivAt_id' u).mul ih).const_add (atPhase c t)
        rw [diff,eval_plus,eval,atPhase,zero_add]
        simpa only [one_mul] using h

theorem eval_continuous (p : Surface) (t : ℝ) : Continuous (eval p t) :=
    continuous_iff_continuousAt.mpr fun u => (eval_deriv p t u).continuousAt

/-- Absolute coefficient sums bound each coordinate and the higher phase
powers. A single factor of 1/5000 is enough from the quadratic term on. -/
def norm1 : Poly → ℤ
    | [] => 0
    | c::p => |c| + norm1 p

def constant : Poly → ℤ
    | [] => 0
    | c::_ => |c|

def linear : Poly → ℤ
    | [] => 0
    | c::p => 5000*|c| + norm1 p

def variation : Poly → ℤ
    | [] => 0
    | _::p => linear p

def total (f : Poly → ℤ) : Surface → ℤ
    | [] => 0
    | c::p => f c + total f p

theorem crude_bound (p : Poly) {t : ℝ} (ht : |t| ≤ 1) : |atPhase p t| ≤ (norm1 p:ℝ) := by
    induction p with
    | nil => simp [atPhase,norm1]
    | cons c p ih =>
        rw [atPhase,norm1,Int.cast_add,Int.cast_abs]
        refine (abs_add_le _ _).trans (add_le_add le_rfl ?_)
        rw [abs_mul]
        exact (mul_le_of_le_one_left (abs_nonneg _) ht).trans ih

theorem linear_bound (p : Poly) {t : ℝ} (ht : |t| ≤ 1/5000) :
        |atPhase p t| ≤ (linear p:ℝ)/5000 := by
    cases p with
    | nil => simp [atPhase,linear]
    | cons c p =>
        rw [atPhase,linear,Int.cast_add,Int.cast_mul,Int.cast_ofNat,Int.cast_abs]
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul]
        have r := crude_bound p (ht.trans (by norm_num))
        linarith only [mul_le_mul ht r (abs_nonneg _) (by norm_num)]

theorem phase_bound (p : Poly) {t : ℝ} (ht : |t| ≤ 1/5000) :
        |atPhase p t| ≤ (constant p:ℝ) + |t| * ((variation p:ℝ)/5000) := by
    cases p with
    | nil => simp [atPhase,constant,variation]
    | cons c p =>
        rw [atPhase,constant,variation,Int.cast_abs]
        refine (abs_add_le _ _).trans (add_le_add le_rfl ?_)
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (linear_bound p ht) (abs_nonneg _)

theorem eval_bound (p : Surface) {t u : ℝ} (ht : |t| ≤ 1/5000) (hu : |u| ≤ 1) :
        |eval p t u| ≤ (total constant p:ℝ) + |t| * ((total variation p:ℝ)/5000) := by
    induction p with
    | nil => simp [eval,total]
    | cons c p ih =>
        rw [eval,total,total,Int.cast_add,Int.cast_add]
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul]
        linarith only [phase_bound c ht,(mul_le_of_le_one_left (abs_nonneg _) hu).trans ih]

def edgeValue (x : ℤ) : Surface → Poly
    | [] => []
    | c::p => merge c (scale x (edgeValue x p))

theorem eval_edge (p : Surface) (t : ℝ) (x : ℤ) :
        eval p t x = atPhase (edgeValue x p) t := by
    induction p with
    | nil => rfl
    | cons c p ih => rw [eval,edgeValue,at_merge,at_scale,ih]

/-- Convert the reference phase basis to powers of t, with z = 200 t.
The common factor 10¹⁵ stays outside the polynomial. -/
def phaseCoeffs (c : Fin 6 → ℤ) : Poly :=
    [c 0 - c 2 + c 4, 200*(c 1 - 3*c 3 + 5*c 5),
        200^2*(2*c 2 - 8*c 4), 200^3*(4*c 3 - 20*c 5),
        200^4*(8*c 4), 200^5*(16*c 5)]

theorem at_coeffs (c : Fin 6 → ℤ) (t : ℝ) :
        atPhase (phaseCoeffs c) t = 10^15 * phasePoly c (200*t) := by
    norm_num [atPhase,phaseCoeffs,phasePoly,Fin.reduceFinMk]
    ring!

def basis : ℕ → Poly
    | 0 => [1]
    | 1 => [0,1]
    | n+2 => merge (0::scale 2 (basis (n+1))) (scale (-1) (basis n))

theorem at_basis (u : ℝ) (n : ℕ) : atPhase (basis n) u = mode u n := by
    induction n using Nat.twoStepInduction with
    | zero => simp [basis,atPhase,mode]
    | one => simp [basis,atPhase,mode]
    | more n h k =>
        rw [basis,at_merge,atPhase,at_scale,at_scale,k,h,mode]
        push_cast
        ring

def tensor (c q : Poly) : Surface := q.map fun a => scale a c

theorem eval_tensor (c q : Poly) (t u : ℝ) :
        eval (tensor c q) t u = atPhase c t * atPhase q u := by
    induction q with
    | nil => simp [tensor,eval,atPhase]
    | cons a q ih =>
        change atPhase (scale a c) t + u*eval (tensor c q) t u = _
        rw [at_scale,ih,atPhase]
        ring

def accumulate : {n : ℕ} → (Fin n → Surface) → Surface
    | 0, _ => []
    | n+1, f => plus (f 0) (accumulate (fun j : Fin n => f j.succ))

theorem eval_accumulate {n : ℕ} (f : Fin n → Surface) (t u : ℝ) :
        eval (accumulate f) t u = ∑ i, eval (f i) t u := by
    induction n with
    | zero => simp [accumulate,eval]
    | succ n ih => rw [accumulate,eval_plus,ih,Fin.sum_univ_succ]

def sourceSignal : Surface :=
    accumulate fun i : Fin 16 => tensor (phaseCoeffs (Reference.curves 5 i)) (basis i)

def signal (t u : ℝ) :=
    ∑ i : Fin 16, phasePoly (Reference.curves 5 i) (200*t) * mode u i

theorem eval_signal (t u : ℝ) : eval sourceSignal t u = 10^15 * signal t u := by
    simp only [sourceSignal,eval_accumulate,eval_tensor,at_coeffs,at_basis,signal,
        Finset.mul_sum,mul_assoc]

/-- Coefficients of G₀(u)+t G₁(u) in units of 10⁻¹⁵. To find these,
match the first 34 coefficients of G'−D G against the signal less a
constant, once at zero phase and once to first order. The two endpoint
conditions determine the two free coefficients of each linear system.
Only the exact residual inequalities below are used in the proof. -/
def witness : Surface := [
    [-20132736389271,559110294026], [-18181677787069,448190379914],
    [2608024318858,427025476591], [2232461522980,1207141974632],
    [3838732318516,1347882641300], [4979211574717,1117872915307],
    [5496721880398,509444790584], [5275982073015,-206388855552],
    [4494402632924,-769946788199], [3449770070514,-1048147624493],
    [2414547885834,-1054328339607], [1555863251546,-886480392662],
    [930281176177,-654123159920], [519537973609,-434736108125],
    [272518901940,-264517525187], [134903442858,-149031398871],
    [63283428725,-78409689307], [28233520562,-38779331290],
    [12017914491,-18125502346], [4894490794,-8042005002],
    [1912028304,-3399796775], [718078574,-1373907410],
    [259792884,-532229219], [90711913,-198130559],
    [30620731,-71034666], [10008074,-24575916],
    [3171637,-8219384], [975843,-2661683],
    [291852,-835788], [84940,-254823], [24082,-75530], [6657,-21789],
    [1796,-6124], [473,-1678], [122,-449]]

theorem vanishes (t : ℝ) : eval witness t (-1) = 0 ∧ eval witness t 1 = 0 := by
    have l : edgeValue (-1) witness = [0,0] := by decide +kernel
    have r : edgeValue 1 witness = [0,0] := by decide +kernel
    have m := eval_edge witness t (-1)
    have n := eval_edge witness t 1
    rw [l] at m
    rw [r] at n
    exact ⟨by simpa [atPhase] using m,by simpa [atPhase] using n⟩

def anchor : Poly := phaseCoeffs (Reference.edges 4)
def outer : Poly := [40375000000000000]
def width : Poly := merge outer (scale (-1) anchor)
def sumEnds : Poly := merge outer anchor

/-- Multiply through by 100·(10¹⁵)³ for the residual. The logarithmic
density derivative in u is −(b−a)(a+b+(b−a)u)/100. -/
def residual : Surface :=
    plus (times [10^32] (plus sourceSignal
            (plus [[-35899755560000000]] (times [-1] (diff witness)))))
        (plus (times (prod width sumEnds) witness)
            ([]::times (prod width width) witness))

set_option maxHeartbeats 6000000 in
theorem residual_test :
        total constant residual ≤ 25*10^37 ∧ total variation residual ≤ 6347*10^47 := by
    decide +kernel

def leftEnd (t : ℝ) := cut 4 (200*t)
def rightEnd : ℝ := 40.375
def factor (a b u : ℝ) := (b-a)*(a+b+(b-a)*u)/100
def G (t u : ℝ) := eval witness t u / 10^15
def dG (t u : ℝ) := eval (diff witness) t u / 10^15

theorem residual_eq (t u : ℝ) :
        eval residual t u =
            10^47 * (signal t u - 35.89975556 -
                (dG t u - factor (leftEnd t) rightEnd u * G t u)) := by
    have a : atPhase anchor t = 10^15 * leftEnd t := at_coeffs _ t
    have b : atPhase outer t = 10^15 * rightEnd := by norm_num [outer,atPhase,rightEnd]
    unfold residual
    rw [eval_plus,eval_times,eval_plus,eval_signal,eval_plus,eval_times,eval_plus,
        eval_times,show eval ([]::times (prod width width) witness) t u =
            0+u*eval (times (prod width width) witness) t u from rfl,
        eval_times,at_prod,at_prod]
    simp only [width,sumEnds,at_merge,at_scale,a,b,dG,G,atPhase,eval,factor]
    push_cast
    ring

theorem uniform_residual {t u : ℝ} (ht : |t| ≤ 1/5000) (hu : |u| ≤ 1) :
        |signal t u - 35.89975556 - (dG t u - factor (leftEnd t) rightEnd u * G t u)| ≤
            3e-9 + 1.27*|t| := by
    have c : (total constant residual:ℝ) ≤ 25*10^37 := by exact_mod_cast residual_test.1
    have v : (total variation residual:ℝ) ≤ 6347*10^47 := by exact_mod_cast residual_test.2
    have h := eval_bound residual ht hu
    rw [residual_eq,abs_mul,abs_of_pos (show (0:ℝ) < 10^47 by norm_num)] at h
    linarith only [h,c,mul_le_mul_of_nonneg_left v (abs_nonneg t),abs_nonneg t]

theorem hasDeriv_G (t u : ℝ) : HasDerivAt (G t) (dG t u) u :=
    (eval_deriv witness t u).div_const _

/-- Pull the polynomial back to the physical tile. The correction times
the density is the derivative of a function vanishing at both ends. -/
def correction (P : Curve) (t x : ℝ) :=
    dG t (P.up x) - factor P.a P.b (P.up x)*G t (P.up x)

theorem continuous_correction (P : Curve) (t : ℝ) : Continuous (correction P t) := by
    have cp : Continuous P.up := by unfold Curve.up; fun_prop
    have g : Continuous (G t) := (eval_continuous witness t).div_const _
    have d : Continuous (dG t) := (eval_continuous (diff witness) t).div_const _
    exact (d.comp cp).sub ((show Continuous (fun x => factor P.a P.b (P.up x)) by
        unfold factor; fun_prop).mul (g.comp cp))

theorem correction_zero (P : Curve) (ho : P.a < P.b) (t : ℝ) :
        avg (fun v => correction P t (Shape.Q P.a P.b v)) = 0 := by
    let f := fun x => sourcePDF x*((P.b-P.a)/2*G t (P.up x))
    have delta : 0 < P.b-P.a := sub_pos.mpr ho
    have d (x : ℝ) :
            HasDerivAt f (sourcePDF x * correction P t x) x := by
        have du : HasDerivAt P.up (2/(P.b-P.a)) x := by
            simpa only [Curve.up,mul_one] using
                ((((hasDerivAt_id' x).sub_const P.a).const_mul 2).div_const (P.b-P.a)).sub_const 1
        apply ((sourcePDF_deriv x).mul
            (((hasDeriv_G t (P.up x)).comp x du).const_mul ((P.b-P.a)/2))).congr_deriv
        have fac : factor P.a P.b (P.up x) = x*(P.b-P.a)/50 := by
            unfold factor Curve.up
            field_simp
            ring
        simp only [correction,Function.comp_apply,fac]
        field_simp
        ring
    have l : P.up P.a = -1 := by simp [Curve.up]
    have r : P.up P.b = 1 := by
        rw [Curve.up,mul_div_cancel_right₀ _ delta.ne']
        norm_num
    have z := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f' := fun x => sourcePDF x * correction P t x)
        (fun x _ => d x)
        ((sourcePDF_cont.mul (continuous_correction P t)).intervalIntegrable P.a P.b)
    have e := Shape.Q_push ho (continuous_correction P t).measurable
    rw [source_integral measurableSet_Ioo,Measure.restrict_congr_set Ioo_ae_eq_Ioc,
        ← intervalIntegral.integral_of_le ho.le,z] at e
    have g₁ := (vanishes t).1
    have g₂ := (vanishes t).2
    have m : 0 < Shape.mass P.a P.b := Anchor.source_Ioo ho
    apply mul_left_cancel₀ m.ne'
    rw [mul_zero,avg,← e]
    simp [f,l,r,G,g₁,g₂]

theorem average_tube (P : Curve) {t : ℝ} (ht : |t| ≤ 1/5000)
        (ho : P.a < P.b) (ha : P.a = leftEnd t) (hb : P.b = rightEnd)
        (hs : ∀ x, P.physical x = signal t (P.up x)) :
        |avg P.signal - 35.89975556| ≤ 3e-9 + 1.27*|t| := by
    let f := fun v => correction P t (Shape.Q P.a P.b v)
    have p : Continuous P.signal :=
        P.smooth_physical.continuous.comp (Q_cont ho)
    have k : Cal.Small f := small_cont ((continuous_correction P t).comp (Q_cont ho))
    have z (v : ℝ) : ‖P.signal v - 35.89975556 - f v‖ ≤ 3e-9 + 1.27*|t| := by
        let x := Shape.Q P.a P.b v
        have h : x ∈ Icc P.a P.b := Shape.Q_in ho v
        have u : |P.up x| ≤ 1 := by
            rw [Curve.up,abs_le]
            have d := sub_pos.mpr ho
            constructor
            · rw [le_sub_iff_add_le,le_div_iff₀ d]
              linarith only [h.1]
            · rw [sub_le_iff_le_add,div_le_iff₀ d]
              linarith only [h.2]
        rw [Real.norm_eq_abs]
        change |P.physical x - 35.89975556 - correction P t x| ≤ _
        rw [hs,correction,ha,hb]
        exact uniform_residual ht u
    have h := norm_integral_le_of_norm_le_const (μ := Shape.uniform)
        (f := fun v => P.signal v - 35.89975556 - f v) (Filter.Eventually.of_forall z)
    rw [Real.norm_eq_abs,Shape.uniform_mass,mul_one,← avg,
        avg_sub ((small_cont p).sub (small_const _)) k,
        avg_sub (small_cont p) (small_const _),avg_const] at h
    have zero : avg f = 0 := correction_zero P ho t
    rwa [zero,sub_zero] at h

theorem reflect_avg (F : Frame 5) (i : Fin 6) (h : F.prev true i < F.edge true i) :
        -avg (F.left i).signal = avg (F.row true i).signal := by
    let a := F.prev true i
    let b := F.edge true i
    have l := Shape.Q_push (neg_lt_neg h) (F.left i).smooth_physical.continuous.measurable
    have r := Shape.Q_push h (F.row true i).smooth_physical.continuous.measurable
    have u : (fun x : ℝ => -x) ⁻¹' Ioo (-b) (-a) = Ioo a b := by ext; simp
    rw [neg_source (Ioo (-b) (-a)),u,integral_map measurable_neg.aemeasurable
        (F.left i).smooth_physical.continuous.aestronglyMeasurable,
        Shape.mass_flip] at l
    simp_rw [F.reflect_value i h] at l
    rw [integral_neg,r] at l
    apply mul_left_cancel₀ (Anchor.source_Ioo h).ne'
    rw [mul_neg]
    exact (neg_eq_iff_eq_neg.mp l).symm

theorem mean (q : Six) (h : |midpoint q.toFirst| < 0.000168175) (l : Bool) :
        |(movingBoard q).target l - 35.89975556| ≤
            3e-9 + 1.27 * |midpoint q.toFirst| := by
    let θ := midpoint q.toFirst
    let F := finalFrame θ
    let t := outward θ l
    have ht : |200*θ| ≤ 1 := by
        rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 200)]
        linarith only [h]
    have len (j) : F.prev j 5 < F.edge j 5 :=
        sub_pos.mp (lt_of_lt_of_le (by norm_num : (0:ℝ) < 5.6)
            (length (near_frame true ht) j 5))
    have e : (movingBoard q).target l = avg (F.row l 5).signal := by
        cases l
        · rfl
        · exact reflect_avg F 5 (len true)
    have ht' : |t| ≤ 1/5000 := by
        rw [show |t| = |θ| from Cal.abs_outward θ l]
        linarith only [h]
    have hb : (F.row l 5).b = rightEnd := (last_edge θ l).2
    rw [e,← show |t| = |midpoint q.toFirst| from Cal.abs_outward θ l]
    exact average_tube _ ht' (len l) rfl hb (fun _ => rfl)

end
end Witsenhausen.Anchor.Discharge.Calibration.Mean
