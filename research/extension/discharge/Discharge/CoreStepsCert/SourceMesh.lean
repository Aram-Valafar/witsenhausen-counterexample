import Discharge.CoreStepsCert.Amounts

/-! Source panes for the compact response estimates.
The signal is increasing on each nominal panel, so endpoint values
suffice for its range. Integrating a polynomial times the source
density gives a relative mass bound, even on the last panel. -/

open MeasureTheory Set
namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.SourceMesh

open Parameters Reference CentralNorm Panel

noncomputable section
set_option maxHeartbeats 2500000
set_option maxRecDepth 4096

structure Pane where
    center : ℤ
    radius : Bound
    source : Bound
    mass : Bound

def Pane.Holds (w : Pane) (x : ℝ) := Fits (x - (w.center:ℝ)/Bound.scale) w.radius

def count (i : Index) : ℕ := if i = 0 then 6 else 12

def knotZ (i : Index) (j : ℕ) : ℝ := (j:ℝ)/count i

namespace Formula

section Series
variable {K : Type} [Field K]

/-- Coefficients of the solution to P'(u) - (a+u)P(u)/25 = 1
at u = 0, normalized by P(0) = 0. -/
def coeff (a : K) : ℕ → K
    | 0 => 0
    | 1 => 1
    | n+2 => (a*coeff a (n+1)+coeff a n)/(25*((n:K)+2))

def poly (a w : K) : ℕ → K
    | 0 => 0
    | n+1 => poly a w n + coeff a (n+1)*w^(n+1)

end Series

def rest (a w : ℝ) (n : ℕ) :=
    (n+1:ℝ)*coeff a (n+1)*w^n + coeff a n/25*w^(n+1)

theorem derivative (a x : ℝ) (n : ℕ) :
        HasDerivAt (fun v => sourcePDF v * poly a (v-a) n)
            (sourcePDF x * (1-rest a (x-a) n)) x := by
    induction n with
    | zero => simpa [poly,coeff,rest] using hasDerivAt_const x (0:ℝ)
    | succ n ih =>
        have d := (sourcePDF_deriv x).mul
            ((((hasDerivAt_id' x).sub_const a).pow (n+1)).const_mul (coeff a (n+1)))
        simp only [poly,mul_add]
        apply (ih.add d).congr_deriv
        simp only [rest,coeff,Pi.pow_apply]
        push_cast
        have h : (n:ℝ)+2 ≠ 0 := by positivity
        rw [show (n:ℝ)+1+1 = (n:ℝ)+2 by ring]
        field_simp
        ring

def residual (a w : ℚ) : ℚ :=
    13*|coeff a 13| * w^12 + |coeff a 12|/25*w^13

theorem coeff_cast (a : ℚ) (n : ℕ) : ↑(coeff a n:ℚ) = coeff (a:ℝ) n := by
    induction n using Nat.twoStepInduction with
    | zero => simp [coeff]
    | one => simp [coeff]
    | more n h k =>
        simp only [coeff]
        push_cast
        rw [h,k]

theorem poly_cast (a w : ℚ) (n : ℕ) : ↑(poly a w n:ℚ) = poly (a:ℝ) (w:ℝ) n := by
    induction n with
    | zero => simp [poly]
    | succ n h =>
        simp only [poly]
        push_cast
        rw [h,coeff_cast]

theorem rest_le (a b : ℚ) (x : ℝ) (hx : x ∈ Icc (a:ℝ) (b:ℝ)) :
        rest a (x-a) 12 ≤ (residual a (b-a):ℝ) := by
    have h : 0 ≤ x-a := sub_nonneg.mpr hx.1
    have h' : x-a ≤ (b:ℝ)-a := sub_le_sub_right hx.2 _
    rw [residual,rest]
    push_cast
    rw [coeff_cast,coeff_cast]
    norm_num only
    refine add_le_add ?_ ?_
    · exact mul_le_mul (mul_le_mul_of_nonneg_left (le_abs_self _) (by norm_num))
          (pow_le_pow_left₀ h h' _) (by positivity) (by positivity)
    exact mul_le_mul (div_le_div_of_nonneg_right (le_abs_self _) (by norm_num))
        (pow_le_pow_left₀ h h' _) (by positivity) (by positivity)

theorem integral_price (a b : ℚ) (hab : (a:ℝ) ≤ b)
        (h : residual a (b-a) ≤ 1/10^7) :
        (1-1/10^7) * (∫ x in (a:ℝ)..(b:ℝ), sourcePDF x) ≤
            sourcePDF b * ↑(poly a (b-a) 12 : ℚ) := by
    let g := fun x : ℝ => sourcePDF x * (1-rest a (x-a) 12)
    have c : Continuous g := by unfold g rest; fun_prop
    have d := intervalIntegral.integral_eq_sub_of_hasDerivAt
        (a := (a:ℝ)) (b := (b:ℝ)) (fun x _ => derivative (a:ℝ) x 12)
        (c.intervalIntegrable _ _)
    have z : poly (a:ℝ) ((a:ℝ)-a) 12 = 0 := by simp [poly]
    rw [z,mul_zero,sub_zero] at d
    rw [poly_cast,Rat.cast_sub,← d,← intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_mono_on hab
        ((continuous_const.mul sourcePDF_cont).intervalIntegrable _ _) (c.intervalIntegrable _ _)
    intro x hx
    have e : (residual a (b-a):ℝ) ≤ ↑((1/10^7):ℚ) := Rat.cast_le.mpr h
    push_cast at e
    rw [mul_comm]
    exact mul_le_mul_of_nonneg_left (sub_le_sub_left ((rest_le a b x hx).trans e) _)
        (sourcePDF_pos _).le

open CoreStartBase.Source.Fixed (decay)

def pdf (x : ℚ) :=
    let u := decay (x.num.natAbs^2) (50*x.den^2)
    ((CoreStartBase.Source.Fixed.Pi.constant:ℚ)/10^90 + 1/10^90)/5 *
        ((u:ℚ)/CoreStartBase.Source.Fixed.scale + 1/10^134)

theorem pdf_le (x : ℚ) : sourcePDF x ≤ (pdf x:ℝ) := by
    let u := decay (x.num.natAbs^2) (50*x.den^2)
    have a := (abs_le.mp CoreStartBase.Source.Fixed.Pi.density).1
    have b := (CoreStartBase.Source.Fixed.decay_spec (x.num.natAbs^2)
        (by have := x.den_pos; positivity : 0 < 50*x.den^2)).2
    have e : Real.exp (-((x:ℝ)^2/50)) ≤ (u:ℝ)/CoreStartBase.Source.Fixed.scale + 1/10^134 := by
        have f : ((x.num.natAbs^2:ℕ):ℝ) / ((50*x.den^2:ℕ):ℝ) = (x:ℝ)^2/50 := by
            rw [Rat.cast_def]
            push_cast
            rw [Int.cast_natAbs,Int.cast_abs,sq_abs,div_pow]
            ring
        rw [f,CoreStartBase.Source.Fixed.value] at b
        unfold u
        linarith only [(abs_le.mp b).1]
    rw [sourcePDF,source_pdf_exp,pdf]
    push_cast
    apply mul_le_mul _ e (Real.exp_pos _).le (by positivity)
    linarith only [a]

def mass (a b : ℚ) : ℚ := pdf b * |poly a (b-a) 12| / (1-1/10^7)

theorem integral_le (a b : ℚ) (hab : (a:ℝ) ≤ b)
        (h : residual a (b-a) ≤ 1/10^7) :
        (∫ x in (a:ℝ)..(b:ℝ), sourcePDF x) ≤ (mass a b:ℝ) := by
    rw [mass]
    push_cast
    rw [le_div_iff₀ (by norm_num : (0:ℝ) < 1-1/10^7),mul_comm]
    refine (integral_price a b hab h).trans ?_
    exact (mul_le_mul_of_nonneg_left (le_abs_self _) (sourcePDF_pos _).le).trans
        (mul_le_mul_of_nonneg_right (pdf_le _) (abs_nonneg _))

def left (i : Index) := (CoreStart.start i:ℚ) / 10^15
def right (i : Index) := (CoreStart.edge i:ℚ) / 10^15

theorem left_eq (i : Index) : (left i:ℝ) = prev i 0 := by
    simpa [left,CoreStart.lower] using (CoreStart.scaledEnds i).1.symm

theorem right_eq (i : Index) : (right i:ℝ) = base i := by
    simpa [right,CoreStart.upper] using (CoreStart.scaledEnds i).2.symm

def width (i : Index) := if i = 0 then (left i+right i)/2 else right i-1

def point (i : Index) (r : Bool) (j : ℕ) :=
    let a := if r then width i else left i
    let b := if r then right i else width i
    a + (b-a)*((j:ℚ)/count i)

theorem point_eq (i : Index) (r : Bool) (j : ℕ) :
        (point i r j:ℝ) = coord i r (knotZ i j) := by
    have e : (width i:ℝ) = splitAt i (prev i 0) (base i) := by
        by_cases h : i = 0
        · simp [width,splitAt,h,left_eq,right_eq]
        simp [width,splitAt,h,right_eq]
        ring
    cases r <;> simp [point,knotZ,coord,pos,start,stop,mix,e,left_eq,right_eq]

def cheb (x : ℚ) : ℕ → ℚ
    | 0 => 1
    | 1 => x
    | n+2 => 2*x*cheb x (n+1) - cheb x n

theorem cheb_eq (x : ℚ) (n : ℕ) : (cheb x n:ℝ) = mode (x:ℝ) n := by
    induction n using Nat.twoStepInduction with
    | zero => simp [cheb,mode]
    | one => simp [cheb,mode]
    | more n a b =>
        rw [cheb,mode]
        push_cast
        rw [a,b]

def value (i : Index) (x : ℚ) :=
    let t := 2*(x-left i)/(right i-left i)-1
    ∑ k : Fin 16, (Panel.coefficient i k:ℚ)/10^15 * cheb t k.val

theorem value_eq (i : Index) (x : ℚ) : (value i x:ℝ) = signal i 0 (x:ℝ) := by
    simp only [value,signal,cut_zero,Rat.cast_sum,Rat.cast_mul,cheb_eq,Panel.scaled]
    push_cast
    simp only [left_eq,right_eq]

def shareQ (i : Index) : ℚ := if i = 0 then 1/2 else 1

theorem share_eq (i : Index) : (shareQ i:ℝ) = share i := by
    by_cases h : i = 0 <;> simp [shareQ,share,h]

theorem knot_mem (i : Index) (j : ℕ) (hj : j ≤ count i) :
        knotZ i j ∈ Icc (0:ℝ) 1 := by
    have hc : 0 < (count i:ℝ) := by unfold count; split <;> norm_num
    rw [knotZ]
    exact ⟨by positivity,(div_le_one hc).mpr (by exact_mod_cast hj)⟩

theorem knot_le (i : Index) (j : ℕ) : knotZ i j ≤ knotZ i (j+1) :=
    div_le_div_of_nonneg_right (by exact_mod_cast Nat.le_succ j) (Nat.cast_nonneg _)

theorem coord_mono (i : Index) (r : Bool) : Monotone (coord i r) := by
    intro x y h
    exact add_le_add le_rfl
        (mul_le_mul_of_nonneg_left h (sub_nonneg.mpr ((default_valid i).range r).2.1.le))

theorem signal_mono (i : Index) : MonotoneOn (signal i 0) (Icc (prev i 0) (base i)) :=
    monotoneOn_of_deriv_nonneg (convex_Icc _ _)
        (smooth_signal i 0).continuous.continuousOn
        ((smooth_signal i 0).differentiable le_rfl).differentiableOn
        fun _ hx => (by norm_num : (0:ℝ) ≤ 0.025).trans
            (ReferenceEnergy.Diagonal.slope_bounds i (interior_subset hx)).1

theorem transform (i : Index) (r : Bool) (j : ℕ) :
        (∫ z in Ioc (knotZ i j) (knotZ i (j+1)), refWeight i r z) =
            share i * (∫ x in (point i r j:ℝ)..(point i r (j+1):ℝ), sourcePDF x) := by
    let a := start i r (prev i 0) (base i)
    let b := stop i r (prev i 0) (base i)
    have c : b-a ≠ 0 := (sub_pos.mpr ((default_valid i).range r).2.1).ne'
    have h := intervalIntegral.integral_comp_add_mul
        (a := knotZ i j) (b := knotZ i (j+1)) sourcePDF c a
    rw [intervalIntegral.integral_of_le (knot_le i j),smul_eq_mul] at h
    rw [point_eq,point_eq]
    change (∫ z in Ioc (knotZ i j) (knotZ i (j+1)),
        share i * ((b-a)*sourcePDF (a+(b-a)*z))) = _
    rw [integral_const_mul,integral_const_mul,h,mul_inv_cancel_left₀ c]
    rfl

def high (q : Bound) (x : ℚ) : Prop := x*Bound.scale ≤ q.n
def close (w : Pane) (x : ℚ) : Prop :=
    |x*Bound.scale-w.center| ≤ (w.radius.n:ℚ)

instance (q : Bound) (x : ℚ) : Decidable (high q x) := by unfold high; infer_instance
instance (w : Pane) (x : ℚ) : Decidable (close w x) := by unfold close; infer_instance

theorem high.sound {q : Bound} {x : ℚ} (h : high q x) : (x:ℝ) ≤ q.val := by
    rw [Bound.val,le_div_iff₀ Bound.scale_real]
    unfold high at h
    exact_mod_cast h

theorem close.sound {w : Pane} {x : ℚ} (h : close w x) : w.Holds x := by
    apply Fits.of_abs
    rw [Bound.val,le_div_iff₀ Bound.scale_real,
        ← abs_of_pos Bound.scale_real,← abs_mul,sub_mul,abs_of_pos Bound.scale_real,
        div_mul_cancel₀ _ Bound.scale_real.ne']
    unfold close at h
    exact_mod_cast h

def Check (w : Pane) (i : Index) (r : Bool) (j : ℕ) : Prop :=
    let a := point i r j
    let b := point i r (j+1)
    close w (value i a) ∧ close w (value i b) ∧
    high w.source |a| ∧ high w.source |b| ∧
    residual a (b-a) ≤ 1/10^7 ∧ high w.mass (shareQ i*mass a b)

instance (w : Pane) (i : Index) (r : Bool) (j : ℕ) : Decidable (Check w i r j) := by
    unfold Check
    infer_instance

theorem sandwich {a b x : ℝ} {q : Bound} (ha : Fits a q) (hb : Fits b q)
        (lo : a ≤ x) (hi : x ≤ b) : Fits x q := by
    apply Fits.of_abs
    exact abs_le.mpr ⟨(abs_le.mp ha.plain).1.trans lo,hi.trans (abs_le.mp hb.plain).2⟩

theorem Check.sound {w : Pane} {i : Index} {r : Bool} {j : ℕ} (h : Check w i r j)
        (hj : j < count i) :
        (∀ z ∈ Icc (knotZ i j) (knotZ i (j+1)),
            w.Holds (signal i 0 (coord i r z)) ∧ Fits (coord i r z) w.source) ∧
        (∫ z in Ioc (knotZ i j) (knotZ i (j+1)), refWeight i r z) ≤ w.mass.val := by
    obtain ⟨l,u,p,q,hk,hm⟩ := h
    constructor
    · intro z hz
      have f := l.sound
      have g := u.sound
      have c := p.sound
      have d := q.sound
      rw [value_eq,point_eq] at f g
      rw [Rat.cast_abs,point_eq] at c d
      have ll := coord_mono i r hz.1
      have uu := coord_mono i r hz.2
      have a := coord_mem i r (knot_mem i j hj.le)
      have b := coord_mem i r (knot_mem i (j+1) hj)
      have m := mem_Icc.mpr ⟨a.1.trans ll,uu.trans b.2⟩
      exact ⟨sandwich f g (sub_le_sub_right (signal_mono i a m ll) _)
          (sub_le_sub_right (signal_mono i m b uu) _),
          sandwich (Fits.of_abs c) (Fits.of_abs d) ll uu⟩
    rw [transform]
    refine le_trans ?_ hm.sound
    rw [Rat.cast_mul,share_eq]
    have hab : (point i r j:ℝ) ≤ (point i r (j+1):ℝ) := by
        rw [point_eq,point_eq]
        exact coord_mono i r (knot_le i j)
    exact mul_le_mul_of_nonneg_left (integral_le _ _ hab hk) (by unfold share; split <;> norm_num)

/-- Candidate generation uses rational arithmetic. The proofs below
check the decoded integers directly, independently of the rounding
procedure and the packing. -/
def up (x : ℚ) : Bound :=
    let z := x*Bound.scale
    ⟨z.num.toNat/z.den+1⟩

def enclose (a b s d : ℚ) : Pane :=
    let z := (a+b)*Bound.scale/2
    let c := z.num/z.den
    let x := (c:ℚ)/Bound.scale
    ⟨c,up (max |x-a| |x-b|),up s,up d⟩

def candidate (i : Index) (r : Bool) (j : ℕ) : Pane :=
    let a := point i r j
    let b := point i r (j+1)
    enclose (value i a) (value i b) (max |a| |b|) (shareQ i*mass a b)

def endValue (i : Index) (r : Bool) : ℚ := (ReferenceEnergy.actionInt i r:ℚ)/10^15

def endPdf (i : Index) (r : Bool) := pdf (if r then right i else left i)

def centerQ (i : Index) : ℚ := (Panel.coefficient i 0:ℚ)/10^15

structure Ledger where
    centers : ℕ
    radii : ℕ
    sources : ℕ
    masses : ℕ

def location (i : Index) (r : Bool) (j : ℕ) :=
    24*i.val + (if r then 12 else 0) + j

def site (i : Index) (r : Bool) := 144 + 2*i.val + (if r then 1 else 0)

def Ledger.put (d : Ledger) (n : ℕ) (p : Pane) : Ledger :=
    let k := 520*n
    ⟨d.centers+((p.center+64*(Bound.scale:ℤ)).toNat <<< k),d.radii+(p.radius.n <<< k),
        d.sources+(p.source.n <<< k),d.masses+(p.mass.n <<< k)⟩

def Ledger.get (d : Ledger) (n : ℕ) : Pane :=
    let read : ℕ → ℕ := fun z => (z >>> (520*n)) % 2^520
    ⟨(read d.centers:ℤ)-64*Bound.scale,⟨read d.radii⟩,⟨read d.sources⟩,⟨read d.masses⟩⟩

open Lean Elab Command in
run_cmd
    let mut d : Ledger := ⟨0,0,0,0⟩
    for k in [:6] do
        let i : Index := Fin.ofNat 6 k
        for r in [false,true] do
            for j in [:count i] do
                d := d.put (location i r j) (candidate i r j)
            let v := endValue i r
            d := d.put (site i r) (enclose v v 0 (endPdf i r))
        d := d.put (156+k) (enclose (centerQ i) (centerQ i) 0 0)
    liftCoreM <| addAndCompile (.defnDecl {
        name := (← getCurrNamespace) ++ `ledger
        levelParams := []
        type := mkConst ``Ledger
        value := mkApp4 (mkConst ``Ledger.mk) (mkNatLit d.centers) (mkNatLit d.radii)
            (mkNatLit d.sources) (mkNatLit d.masses)
        hints := .regular 1
        safety := .safe })

end Formula

open Formula

def pane (i : Index) (r : Bool) (j : ℕ) : Pane := ledger.get (location i r j)
def before (j : Fin 5) : Pane := ledger.get (site j.castSucc true)
def after (j : Fin 5) : Pane := ledger.get (site j.succ false)
def last : Pane := ledger.get (site 5 true)
def origin (i : Index) : Pane := ledger.get (156+i.val)

set_option maxRecDepth 24000
set_option maxHeartbeats 500000000

private theorem panes (i : Index) (r : Bool) :
        ∀ j : Fin (count i), Check (pane i r j.val) i r j.val := by
    fin_cases i <;> cases r <;> decide +kernel

theorem pane_ok (i : Index) (r : Bool) (j : ℕ) (hj : j < count i) :
        let w := pane i r j
        (∀ z ∈ Icc (knotZ i j) (knotZ i (j+1)),
            Fits (signal i 0 (coord i r z) - (w.center:ℝ)/Bound.scale) w.radius ∧
            Fits (coord i r z) w.source) ∧
        (∫ z in Ioc (knotZ i j) (knotZ i (j+1)), refWeight i r z) ≤ w.mass.val :=
    (panes i r ⟨j,hj⟩).sound hj

private theorem ends (i : Index) (r : Bool) :
        let w := ledger.get (site i r)
        w.Holds (signal i 0 (ReferenceEnergy.endAt i r)) ∧
        sourcePDF (ReferenceEnergy.endAt i r) ≤ w.mass.val := by
    have h : ∀ i : Index, ∀ r : Bool, close (ledger.get (site i r)) (endValue i r) ∧
            high (ledger.get (site i r)).mass (endPdf i r) := by decide +kernel
    have a := (h i r).1.sound
    have b := (h i r).2.sound
    rw [endValue] at a
    push_cast at a
    refine ⟨by rw [ReferenceEnergy.action_eq]; exact a,le_trans ?_ b⟩
    have e : ReferenceEnergy.endAt i r = ((if r then right i else left i : ℚ):ℝ) := by
        cases r <;> simp [ReferenceEnergy.endAt,left_eq,right_eq]
    rw [e]
    exact pdf_le _

theorem before_ok (j : Fin 5) :
        (before j).Holds (Baseline.before j) ∧ sourcePDF (base j.castSucc) ≤ (before j).mass.val :=
    ends j.castSucc true

theorem after_ok (j : Fin 5) :
        (after j).Holds (Baseline.after j) ∧ sourcePDF (base j.castSucc) ≤ (after j).mass.val := by
    have h := ends j.succ false
    have e : ReferenceEnergy.endAt j.succ false = base j.castSucc := by
        change prev j.succ 0 = base j.castSucc
        fin_cases j <;> simp only [prev,neg_zero,cut_zero] <;> rfl
    exact ⟨h.1,e ▸ h.2⟩

theorem last_ok : last.Holds (signal 5 0 (base 5)) ∧ sourcePDF (base 5) ≤ last.mass.val :=
    ends 5 true

theorem origin_ok (i : Index) : (origin i).Holds (Panel.center i) := by
    have h : ∀ i : Index, close (origin i) (centerQ i) := by decide +kernel
    rw [Panel.center,Panel.scaled]
    simpa [centerQ] using (h i).sound

end
end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.SourceMesh
