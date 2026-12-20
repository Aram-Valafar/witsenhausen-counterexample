import Discharge.CalSheetNumeric

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Short

open Cal Calibration CalSheetResidual.Source CalSheetResidual.Numeric Shape Set
open Real (exp)

set_option maxRecDepth 16000
set_option maxHeartbeats 1600000

noncomputable section

section Gaussian

/-- Integrating a rational multiple of the Gaussian allows one 72-point panel
to cover even the complete interval from zero to the moving exterior. -/
theorem half_mass {x : ℝ} (hx : 0 < x) (h : x ≤ 33) :
        |rule (fun s => x/2 * sourcePDF (x/2*s + x/2)) -
            (1/2 - Discharge.Q (x/5))| ≤ 1e-33 := by
    let f (s : ℝ) := x/2 * sourcePDF (x/2*s + x/2)
    let g (s : ℂ) := (x:ℂ)/2 * s + x/2
    let J (z : ℂ) :=
        (x:ℂ)/2 * sourcePDF 0 * Complex.exp (-(g z ^ 2/50)) / (↑(1e35:ℝ) : ℂ)
    have r (s : ℝ) : (J s).re = f s/1e35 := by
        have z : J s = ↑(f s/1e35) := by
            unfold J f
            rw [sourcePDF_exp (x/2*s + x/2)]
            push_cast
            unfold g
            ring
        rw [z,Complex.ofReal_re]
    have reg : Differentiable ℂ J := by unfold J g; fun_prop
    have m (z : ℂ) (hz : ‖z‖ ≤ 4) : ‖J z‖ ≤ 1e11 := by
        have hb : |(g z).im| ≤ 66 := by
            simp only [g,Complex.add_im,Complex.div_ofNat_im,Complex.ofReal_im,
                Complex.mul_im,Complex.div_ofNat_re,Complex.ofReal_re,zero_div,
                zero_mul,add_zero,abs_mul,abs_of_pos (show 0 < x/2 by positivity)]
            nlinarith only [(Complex.abs_im_le_norm z).trans hz,h,hx]
        have k : (-(g z ^ 2/50)).re ≤ 88 := by
            simp only [sq,Complex.neg_re,Complex.div_ofNat_re,Complex.mul_re]
            nlinarith only [sq_le_sq.mpr (hb.trans (le_abs_self _)),sq_nonneg (g z).re]
        have t : ‖Complex.exp (-(g z ^ 2/50))‖ ≤ 3^88 := by
            rw [Complex.norm_exp]
            refine (Real.exp_le_exp.mpr k).trans ?_
            rw [show (88:ℝ) = (88:ℕ)*1 by norm_num,Real.exp_nat_mul]
            exact pow_le_pow_left₀ (Real.exp_pos _).le (Real.exp_one_lt_d9.le.trans
                (by norm_num)) _
        unfold J
        rw [norm_div,norm_mul,norm_mul,norm_div,Complex.norm_ofNat,Complex.norm_real,
            Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,Real.norm_eq_abs,
            Real.norm_eq_abs,abs_of_pos hx,abs_of_pos (sourcePDF_pos 0),
            abs_of_pos (by norm_num : (0:ℝ) < 1e35)]
        have v : sourcePDF 0 ≤ 0.08 := Grid.density_upper le_rfl
        apply le_trans (b := (33:ℝ)/2 * 0.08 * 3^88 / 1e35)
        · gcongr
          exact (sourcePDF_pos _).le
        norm_num
    have e : |rule (fun s => f s/1e35) -
            ∫ s in (-1:ℝ)..1, f s/1e35| ≤ 1e-68 :=
        CoreStartBase.Source.quadrature reg r m
    have u : ∫ s in (-1:ℝ)..1, f s = 1/2 - Discharge.Q (x/5) := by
        have a := intervalIntegral.integral_comp_mul_add (f := sourcePDF)
            (a := (-1:ℝ)) (b := 1) (c := x/2) (by positivity) (x/2)
        rw [show x/2*(-1)+x/2 = 0 by ring,show x/2*1+x/2 = x by ring,smul_eq_mul] at a
        rw [show (1:ℝ)/2 - Discharge.Q (x/5) = Shape.mass 0 x by
            rw [Discharge.mass_eq hx,zero_div,Q_zero]]
        have b : Shape.mass 0 x = ∫ s in (0:ℝ)..x, sourcePDF s := by
            have t : Shape.mass 0 x = ∫ _ in Ioo 0 x, (1:ℝ) ∂source := by
                rw [MeasureTheory.setIntegral_const,smul_eq_mul,mul_one]
                rfl
            rw [t,source_integral measurableSet_Ioo,intervalIntegral.integral_of_le hx.le,
                MeasureTheory.integral_Ioc_eq_integral_Ioo]
            simp
        rw [b]
        unfold f
        rw [intervalIntegral.integral_const_mul,a,← mul_assoc,
            mul_inv_cancel₀ (by positivity),one_mul]
    rw [intervalIntegral.integral_div,u,rule] at e
    simp only [← mul_div_assoc,← Finset.sum_div,← sub_div,abs_div,
        abs_of_pos (show (0:ℝ) < 1e35 by norm_num)] at e
    exact ((div_le_iff₀ (by norm_num : (0:ℝ) < 1e35)).mp e).trans (by norm_num)

end Gaussian

section Enclosure

open Tabulate (asFraction prior prior_error real precision)

def estimate (f : Fraction) : Calibration.Window :=
    let x := f.round (10^18)
    ⟨x-2,x+2⟩

theorem enclosure (f : Fraction) {x : ℝ} (h : |f.real - x| ≤ 1e-19) :
        (estimate f).Contains x := by
    have t := f.round_error (by norm_num : (0:ℝ) < (↑((10:ℤ)^18):ℝ))
    norm_num [estimate,Window.Contains] at t ⊢
    constructor <;> linarith only [abs_le.mp t,abs_le.mp h]

def nodeTerm (x : Fraction) (i : Fin 72) :=
    let h := x.portion 2 (by decide)
    ((share i).times (h.times (prior ((h.times (argument i)).add h)))).round precision

def tail (x : Fraction) := asFraction (precision / 2 - ∑ i, nodeTerm x i)

theorem share_bound (i : Fin 72) : |weight i| ≤ 1 := by
    have p : ∀ k, |(nodes k).2| ≤ unit := by decide +kernel
    have q : 0 < (unit:ℝ) := by norm_num [unit]
    rw [weight,abs_div,abs_of_pos q,div_le_one q]
    exact_mod_cast p i

theorem term_error {x : Fraction} (hx : 0 < x.real) (h : x.real ≤ 33) (i : Fin 72) :
        |real (nodeTerm x i) - weight i *
            (x.real/2 * sourcePDF (x.real/2 * abscissa i + x.real/2))| ≤ 2e-42 := by
    let w := x.portion 2 (by decide)
    let a := (w.times (argument i)).add w
    have e := Tabulate.round ((share i).times (w.times (prior a)))
    have t : w.real = x.real/2 := by simp [w,Fraction.real_portion]
    rw [Fraction.real_times,Fraction.real_times,t,
        show (share i).real = weight i from rfl] at e
    have m := prior_error a
    have u : a.real = x.real/2*abscissa i+x.real/2 := by
        unfold a
        rw [Fraction.real_add,Fraction.real_times,t]
        rfl
    rw [u] at m
    have s : |weight i * (x.real/2) *
            ((prior a).real-sourcePDF (x.real/2*abscissa i+x.real/2))| ≤ 1*17*2e-90 := by
        rw [abs_mul,abs_mul,abs_of_pos (show 0 < x.real/2 by positivity)]
        exact mul_le_mul (mul_le_mul (share_bound i) (by linarith) (by positivity)
            (by norm_num)) m (abs_nonneg _) (by norm_num)
    change |real (((share i).times (w.times (prior a))).round precision) - _| ≤ _
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp e,abs_le.mp s]

theorem tail_ok {x : Fraction} (hx : 0 < x.real) (h : x.real ≤ 33) :
        (estimate (tail x)).Contains (Discharge.Q (x.real/5)) := by
    let f (s : ℝ) := x.real/2 * sourcePDF (x.real/2*s + x.real/2)
    have e : |(∑ i, real (nodeTerm x i)) - rule f| ≤ 72*2e-42 := by
        rw [rule,← Finset.sum_sub_distrib]
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        apply le_trans (b := ∑ _ : Fin 72, (2e-42 : ℝ))
        · exact Finset.sum_le_sum fun i _ => term_error hx h i
        rw [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
        norm_num
    have u : (tail x).real = 1/2 - ∑ i, real (nodeTerm x i) := by
        change real (precision/2 - ∑ i, nodeTerm x i) = _
        rw [Tabulate.real_sub,show real (precision/2) = 1/2 by norm_num [real,precision]]
        simp only [real,Int.cast_sum,Finset.sum_div]
    have b : |rule f - (1/2-Discharge.Q (x.real/5))| ≤ 1e-33 := half_mass hx h
    apply enclosure
    rw [u,abs_le]
    constructor <;> linarith only [abs_le.mp e,abs_le.mp b]

theorem pdf_ok (x : Fraction) : (estimate (prior x)).Contains (sourcePDF x.real) :=
    enclosure _ ((prior_error x).trans (by norm_num))

end Enclosure

section Endpoints

/-- Pin the positive distance to the center first. Reflection reverses
the order of the pins and exchanges lower and upper tail probabilities. -/
structure Mark where
    left : Bool
    radius : Calibration.Window

namespace Mark

variable {p r : Mark} {x y : ℝ}

def good (p : Mark) := 0 < p.radius.lo ∧ p.radius.hi ≤ 33*10^18

instance (p : Mark) : Decidable p.good := by unfold good; infer_instance

def value (p : Mark) (hi : Bool) : Fraction :=
    ⟨if hi then p.radius.hi else p.radius.lo,10^18,by norm_num⟩

def pin (p : Mark) (hi : Bool) := outward (p.value (hi != p.left)).real p.left

def loc (p : Mark) := if p.left then p.radius.neg else p.radius

def Fits (p : Mark) (x : ℝ) := p.loc.Contains x

def atPDF (p : Mark) (hi : Bool) :=
    estimate (Tabulate.prior (p.value (hi != p.left)))

def density (p : Mark) : Calibration.Window :=
    ⟨(p.atPDF (!p.left)).lo,(p.atPDF p.left).hi⟩

def atTail (p : Mark) (hi : Bool) :=
    let q := estimate (tail (p.value (hi != p.left)))
    if p.left then q.flip else q

def merge (u v : Calibration.Window) : Calibration.Window := ⟨u.lo,v.hi⟩

theorem merge_ok {u v : Calibration.Window} {a b c : ℝ}
        (l : u.Contains a) (r : v.Contains b) (h : a ≤ c) (t : c ≤ b) :
        (merge u v).Contains c :=
    ⟨l.1.trans (by gcongr),le_trans (by gcongr) r.2⟩

def prob (p : Mark) := merge (p.atTail true) (p.atTail false)

theorem bounds (h : p.Fits x) : p.pin false ≤ x ∧ x ≤ p.pin true := by
    obtain ⟨l,u⟩ := p
    cases l <;> simp [Fits,pin,loc,value,Fraction.real,outward,Window.Contains,
        Window.neg] at h ⊢ <;> constructor <;> linarith only [h.1,h.2]

theorem limits (h : p.Fits x) (v : p.good) (hi : Bool) :
        0 < (p.value hi).real ∧ (p.value hi).real ≤ 33 := by
    have a : p.radius.lo ≤ p.radius.hi := by
        obtain ⟨l,u⟩ := p
        cases l <;> simp [Fits,loc,Window.Contains,Window.neg] at h ⊢
        · exact_mod_cast (show (u.lo:ℝ) ≤ u.hi by linarith only [h.1,h.2])
        exact_mod_cast neg_le_neg_iff.mp (h.1.trans h.2)
    have s : 0 < (if hi then p.radius.hi else p.radius.lo) ∧
            (if hi then p.radius.hi else p.radius.lo) ≤ 33*10^18 := by
        unfold good at v
        split <;> exact ⟨by omega,by omega⟩
    rw [value,Fraction.real,Int.cast_pow,Int.cast_ofNat]
    exact ⟨div_pos (by exact_mod_cast s.1) (by norm_num),
        (div_le_iff₀ (by norm_num : (0:ℝ) < 10^18)).mpr (by exact_mod_cast s.2)⟩

theorem atPDF_ok (p : Mark) (hi : Bool) :
        (p.atPDF hi).Contains (sourcePDF (p.pin hi)) := by
    rw [pin,outward]
    split
    · rw [pdf_flip]; exact pdf_ok _
    exact pdf_ok _

theorem atTail_ok (h : p.Fits x) (v : p.good) (hi : Bool) :
        (p.atTail hi).Contains (Discharge.Q (p.pin hi/5)) := by
    have s := limits h v (hi != p.left)
    have b := tail_ok s.1 s.2
    simp only [atTail,pin,outward]
    split
    · rw [neg_div]; exact b.flip
    exact b

theorem density_ok (h : p.Fits x) (v : p.good) :
        p.density.Contains (sourcePDF x) := by
    have u : (p.value false).real ≤ outward x p.left ∧
            outward x p.left ≤ (p.value true).real := by
        have w := bounds h
        cases e : p.left <;> simp [pin,outward,e] at w ⊢ <;> constructor <;>
            linarith only [w.1,w.2]
    have z : sourcePDF (outward x p.left) = sourcePDF x := by
        simp only [outward]; split <;> simp [pdf_flip]
    have a : (p.atPDF p.left).Contains (sourcePDF (p.value false).real) := by
        simp [atPDF,pdf_ok]
    have b : (p.atPDF (!p.left)).Contains (sourcePDF (p.value true).real) := by
        cases e : p.left <;> simp [atPDF,e,pdf_ok]
    have m := (limits h v false).1.le
    rw [← z]
    have l := sourcePDF_mono (m.trans u.1) u.2
    have r := sourcePDF_mono m u.1
    exact ⟨b.1.trans (by gcongr),le_trans (by gcongr) a.2⟩

theorem prob_ok (h : p.Fits x) (v : p.good) :
        p.prob.Contains (Discharge.Q (x/5)) := by
    have l := Q_anti (div_le_div_of_nonneg_right (bounds h).2 (by norm_num : (0:ℝ) ≤ 5))
    have r := Q_anti (div_le_div_of_nonneg_right (bounds h).1 (by norm_num : (0:ℝ) ≤ 5))
    exact merge_ok (atTail_ok h v true) (atTail_ok h v false) l r

end Mark

end Endpoints

section Bands

structure Interval where
    a : Mark
    b : Mark

namespace Interval

variable {I : Interval} {x y : ℝ}

def massBox (I : Interval) := I.a.prob.diff I.b.prob

def atMass (I : Interval) (hi : Bool) := (I.a.atTail hi).diff (I.b.atTail hi)

def atMean (I : Interval) (hi : Bool) :=
    let z := (I.a.atPDF hi).diff (I.b.atPDF hi)
    ((Long.constant 250000).times z).times (I.atMass hi).inv

def meanBox (I : Interval) := Mark.merge (I.atMean false) (I.atMean true)

def Valid (I : Interval) := I.a.good ∧ I.b.good ∧ I.a.loc.hi < I.b.loc.lo ∧
    0 < I.massBox.lo ∧ ∀ hi, 0 < (I.atMass hi).lo

instance (I : Interval) : Decidable I.Valid := by unfold Valid; infer_instance

def Fits (I : Interval) (x y : ℝ) := I.a.Fits x ∧ I.b.Fits y

theorem ordered (h : I.Valid) (w : I.Fits x y) : x < y := by
    have e : (I.a.loc.hi:ℝ) < I.b.loc.lo := by exact_mod_cast h.2.2.1
    exact lt_of_mul_lt_mul_right ((w.1.2.trans_lt e).trans_le w.2.1) (by norm_num)

theorem mass_mem (h : I.Valid) (w : I.Fits x y) : I.massBox.Contains (mass x y) := by
    rw [Discharge.mass_eq (ordered h w)]
    exact (Mark.prob_ok w.1 h.1).diff (Mark.prob_ok w.2 h.2.1)

theorem pin_mem {p : Mark} (v : p.Fits x) (hi : Bool) : p.Fits (p.pin hi) := by
    obtain ⟨l,u⟩ := p
    cases l <;> cases hi <;>
        simp [Mark.Fits,Mark.pin,Mark.loc,Mark.value,Fraction.real,outward,Window.Contains,
            Window.neg] at v ⊢ <;> constructor <;> linarith only [v.1,v.2]

theorem pin_mean (h : I.Valid) (w : I.Fits x y) (hi : Bool) :
        (I.atMean hi).Contains (avg (Shape.Q (I.a.pin hi) (I.b.pin hi))) := by
    have z : (Long.constant 250000).Contains 25 := by
        convert Long.constant_ok 250000 using 1
        norm_num
    have g : I.a.pin hi < I.b.pin hi :=
        ordered h ⟨pin_mem w.1 hi,pin_mem w.2 hi⟩
    have d : (I.atMass hi).Contains (mass (I.a.pin hi) (I.b.pin hi)) := by
        rw [Discharge.mass_eq g]
        exact (Mark.atTail_ok w.1 h.1 hi).diff (Mark.atTail_ok w.2 h.2.1 hi)
    have t := z.mul ((I.a.atPDF_ok hi).diff (I.b.atPDF_ok hi))
    have e := t.div d (h.2.2.2.2 hi)
    convert e using 1
    have p : 0 < mass (I.a.pin hi) (I.b.pin hi) := Witsenhausen.Anchor.source_Ioo g
    rw [eq_div_iff p.ne',mul_comm,first_moment g,Cal.L,Cal.L]
    ring

theorem mean_mem (h : I.Valid) (w : I.Fits x y) : I.meanBox.Contains (avg (Shape.Q x y)) := by
    have o := ordered h w
    have b (hi) := ordered h ⟨pin_mem w.1 hi,pin_mem w.2 hi⟩
    have a := Mark.bounds w.1
    have c := Mark.bounds w.2
    exact Mark.merge_ok (pin_mean h w false) (pin_mean h w true)
        (Long.mean_mono (b false) o a.1 c.1) (Long.mean_mono o (b true) a.2 c.2)

end Interval

end Bands

section Velocity

/-- The second chord bound includes the square of the mean distance to
the boundary. Keep that term when the interval edges are separated from
zero. Both the actual and the intermediate masses are at most U. -/
theorem velocity {x y M R D U : ℝ} {l : Bool} (p : x < y) (hM : 0 < M) (hR : 0 ≤ R)
        (w : M ≤ U) (t : mass x y ≤ U)
        (cert : U ≤ 2*R*sourcePDF (edge l x y) ∨
            0 < Cal.span l x y ∧ 0 ≤ D ∧ D ≤ distTo l x y ∧
            U^2*50 ≤ (R^2+D^2)*mass x y*sourcePDF (edge l x y)*Cal.span l x y) :
        M * Real.sqrt (testVariance l x y) ≤ R * mass x y := by
    rcases cert with a|⟨s,hD,b,c⟩
    · exact Long.velocity p hM hR (.inl (w.trans a))
    have hU := hM.trans_le w
    have m : 0 < mass x y := Witsenhausen.Anchor.source_Ioo p
    have g := sourcePDF_pos (edge l x y)
    apply le_trans (mul_le_mul_of_nonneg_right w (Real.sqrt_nonneg _))
    rw [← le_div_iff₀' hU,Real.sqrt_le_iff]
    refine ⟨by positivity,?_⟩
    simp only [testVariance,if_pos s]
    apply min_le_of_right_le
    have q : mass x y/sourcePDF (edge l x y)*50/Cal.span l x y ≤
            (R^2+D^2)*(mass x y/U)^2 := by
        field_simp
        linarith only [c]
    have d : D*(mass x y/U) ≤ distTo l x y :=
        (mul_le_of_le_one_right hD ((div_le_one hU).mpr t)).trans b
    have j := pow_le_pow_left₀ (by positivity) d 2
    rw [mul_div_assoc R]
    linarith only [q,j]

namespace Interval

def spanBox (I : Interval) (l : Bool) :=
    let s := I.a.loc.plus I.b.loc
    if l then s.neg else s

def distBox (I : Interval) (l : Bool) :=
    if l then I.meanBox.diff I.a.loc else I.b.loc.diff I.meanBox

def pdfBox (I : Interval) (l : Bool) :=
    if l then I.a.density else I.b.density

/-- Read the input two bits at a time. This only proposes a slope.
The integer inequality for the selected slope is checked by Cert. -/
def rootCandidate : ℕ → ℕ → ℕ
    | _, 0 => 0
    | n, k+1 =>
        let t := 2 * rootCandidate (n/4) k
        if (t+1)^2 ≤ n then t+1 else t

def rate (I : Interval) (l : Bool) :=
    let u := I.massBox.hi
    let m := I.massBox.lo
    let g := (I.pdfBox l).lo
    let s := (I.spanBox l).lo
    let d := (I.distBox l).lo
    let a := -((-u*10000)/(2*g))
    let b : ℕ := rootCandidate (u^2*50*10^26/(m*g*s)-d^2/10^28).toNat 32 + 1
    if 0 < s then min a (b:ℤ) else a

def Cert (u m g s d r : ℤ) : Prop :=
    0 < g ∧ 0 ≤ r ∧ (u*10000 ≤ 2*r*g ∨
        0 < s ∧ 0 ≤ d ∧ u^2*50*10^54 ≤ (r^2*10^28+d^2)*m*g*s)

def Safe (I : Interval) (l : Bool) :=
    Cert I.massBox.hi I.massBox.lo (I.pdfBox l).lo (I.spanBox l).lo
        (I.distBox l).lo (I.rate l)

instance (I : Interval) (l : Bool) : Decidable (I.Safe l) := by
    unfold Safe Cert
    infer_instance

theorem sufficient {x y M : ℝ} {l : Bool} (p : x < y) (hM : 0 < M)
        {u m g s d r : ℤ} (c : Cert u m g s d r) (pos : 0 < m)
        (upper : M*10^18 ≤ u) (inter : ((⟨m,u⟩ : Calibration.Window).Contains (mass x y)))
        (pdf : (g:ℝ) ≤ sourcePDF (edge l x y)*10^18)
        (sp : (s:ℝ) ≤ Cal.span l x y*10^18) (dist : (d:ℝ) ≤ distTo l x y*10^18) :
        M*Real.sqrt (testVariance l x y) ≤ ((r:ℝ)/10000) * mass x y := by
    have a := (le_div_iff₀ (by norm_num : (0:ℝ) < 10^18)).mpr upper
    have b : mass x y ≤ (u:ℝ)/10^18 :=
        (le_div_iff₀ (by norm_num : (0:ℝ) < 10^18)).mpr inter.2
    obtain ⟨hg,hr,t⟩ := c
    have pr : (0:ℝ) ≤ r := by exact_mod_cast hr
    apply velocity (D := (d:ℝ)/10^18) p hM (by positivity) a b
    rcases t with k|⟨hs,hd,k⟩
    · have z : (u:ℝ)*10000 ≤ 2*r*g := by exact_mod_cast k
      exact .inl (by linarith only [z,mul_le_mul_of_nonneg_left pdf pr])
    have ps : (0:ℝ) < s := by exact_mod_cast hs
    have pg : (0:ℝ) < g := by exact_mod_cast hg
    have pm : (0:ℝ) < m := by exact_mod_cast pos
    have pd : (0:ℝ) ≤ d := by exact_mod_cast hd
    refine .inr ⟨by linarith only [ps,sp],by positivity,
        (div_le_iff₀ (by norm_num : (0:ℝ) < 10^18)).mpr dist,?_⟩
    have t : (u:ℝ)^2*50*10^54 ≤
            ((r:ℝ)^2*10^28+(d:ℝ)^2)*m*g*s := by exact_mod_cast k
    have q : (m:ℝ) ≤ mass x y*10^18 := inter.1
    have mp := pm.trans_le q
    have gp := pg.trans_le pdf
    have e : ((r:ℝ)^2*10^28+(d:ℝ)^2)*m*g*s ≤
            ((r:ℝ)^2*10^28+(d:ℝ)^2)*(mass x y*10^18)*
            (sourcePDF (edge l x y)*10^18)*(Cal.span l x y*10^18) := by
        gcongr
    linarith only [t,e]

end Interval

end Velocity

section Speed

namespace Interval

variable {I : Interval} {x y M : ℝ}

theorem velocity_ok (h : I.Valid) (l : Bool) (v : I.Safe l) (w : I.Fits x y)
        (p : 0 < M) (u : M*10^18 ≤ I.massBox.hi) :
        M*Real.sqrt (testVariance l x y) ≤ ((I.rate l:ℝ)/10000)*mass x y := by
    have a : I.a.loc.Contains x := w.1
    have b : I.b.loc.Contains y := w.2
    have f : (I.pdfBox l).Contains (sourcePDF (edge l x y)) := by
        cases l
        · exact Mark.density_ok w.2 h.2.1
        exact Mark.density_ok w.1 h.1
    have s : (I.spanBox l).Contains (Cal.span l x y) := by
        cases l
        · exact a.plus b
        exact (a.plus b).neg
    have d : (I.distBox l).Contains (distTo l x y) := by
        cases l
        · exact b.diff (mean_mem h w)
        exact (mean_mem h w).diff a
    exact sufficient (ordered h w) p v h.2.2.2.1 u (mass_mem h w) f.1 s.1 d.1

end Interval

end Speed

section Cells

/-- The 64 cells have exact binary width 3/512. -/
def shiftBox (i : Fin 64) : Calibration.Window :=
    let t := ((i.val:ℤ)-32)*5859375000000000
    ⟨t,t+5859375000000000⟩

theorem cover {t : ℝ} (h : |t| < 3/16) : ∃ i, (shiftBox i).Contains t := by
    let x := t*512/3+32
    have a : 0 ≤ x := by unfold x; linarith only [(abs_lt.mp h).1]
    have b : x < 64 := by unfold x; linarith only [(abs_lt.mp h).2]
    have k : ⌊x⌋₊ < 64 := by exact_mod_cast (Nat.floor_le a).trans_lt b
    refine ⟨⟨⌊x⌋₊,k⟩,?_⟩
    have l : (⌊x⌋₊:ℝ) ≤ t*512/3+32 := Nat.floor_le a
    have u : t*512/3+32 < (⌊x⌋₊:ℝ)+1 := Nat.lt_floor_add_one x
    simp only [shiftBox,Window.Contains,Int.cast_mul,Int.cast_natCast,Int.cast_sub,
        Int.cast_add,Int.cast_ofNat]
    constructor <;> linarith only [l,u]

variable {i : Fin 64} {e : Extended}

structure Sector (i : Fin 64) (e : Extended) : Prop where
    rank : ∀ l, RankBox e l
    shift : Moving e
    phase : (shiftBox i).Contains (midpoint e.toFirst)

def drift (i : Fin 64) (l : Bool) := if l then (shiftBox i).neg else shiftBox i

theorem drift_mem (h : Sector i e) (l : Bool) :
        (drift i l).Contains (outward (midpoint e.toFirst) l) := by
    cases l
    · exact h.phase
    exact h.phase.neg

def nominalRadius (i : Fin 64) (l : Bool) (j : Fin 5) :=
    Fin.lastCases (motive := fun _ => Calibration.Window) (Window.point 31625000000000000000)
      (fun k =>
        let a := shortLine k
        let v : Calibration.Window :=
            ⟨(a.offset-a.error)*10^9,(a.offset+a.error)*10^9⟩
        v.plus ((Window.point (a.slope*10^12)).times (drift i l))) j

def rankRange : Fin 4 → Calibration.Window :=
    ![⟨3294067382812500000,3295227050781250000⟩,
      ⟨9958007812500000000,9969421386718750000⟩,
      ⟨16853271484375000000,16892272949218750000⟩,
      ⟨23990966796875000000,24366882324218750000⟩]

def actualRadius (i : Fin 64) (l : Bool) (j : Fin 5) :=
    Fin.lastCases (motive := fun _ => Calibration.Window)
        ⟨29781250000000000000,32500000000000000000⟩
        (fun k => (rankRange k).plus (drift i l)) j

def location (e : Extended) (l : Bool) (j : Fin 5) :=
    Fin.lastCases (motive := fun _ => ℝ) (e.moving l) (shortCuts e l) j

theorem nominal_mem (h : Sector i e) (l : Bool) (j : Fin 5) :
        (nominalRadius i l j).Contains ((Nine.atPhase (midpoint e.toFirst)).edge l j) := by
    cases j using Fin.lastCases
    · rw [nominalRadius,Fin.lastCases_last]
      have p : (Nine.atPhase (midpoint e.toFirst)).edge l (Fin.last 4) = (31.625:ℝ) := by
          norm_num [Nine.atPhase,Nine.eval,Nine.edges,Fin.sum_univ_succ,Reference.mode,
              Matrix.cons_val,Fin.last]
      rw [p]
      norm_num [Window.Contains,Window.point]
    case cast k =>
        rw [nominalRadius,Fin.lastCases_castSucc]
        let a := shortLine k
        have v := (short_line h.shift.shift l k).1
        have c : (Window.point (a.slope*10^12)).Contains (a.slope/(10:ℝ)^6) := by
            simp only [Window.Contains,Window.point,Int.cast_mul,Int.cast_pow,Int.cast_ofNat]
            constructor <;> linarith
        let b := (Nine.atPhase (midpoint e.toFirst)).edge l k.castSucc
        let t := outward (midpoint e.toFirst) l
        suffices r : (⟨(a.offset-a.error)*10^9,(a.offset+a.error)*10^9⟩ :
                Calibration.Window).Contains (b - a.slope/(10:ℝ)^6*t) by
            have s := r.plus (c.mul (drift_mem h l))
            rwa [sub_add_cancel] at s
        change |b-(a.offset/(10:ℝ)^9+a.slope/(10:ℝ)^6*t)| ≤ a.error/(10:ℝ)^9 at v
        simp only [Window.Contains,Int.cast_add,Int.cast_sub,Int.cast_mul,Int.cast_pow,
            Int.cast_ofNat]
        constructor <;> linarith only [abs_le.mp v]

theorem actual_mem (h : Sector i e) (l : Bool) (j : Fin 5) :
        (actualRadius i l j).Contains (location e l j) := by
    cases j using Fin.lastCases
    · rw [actualRadius,location,Fin.lastCases_last,Fin.lastCases_last]
      norm_num [Window.Contains]
      constructor <;> linarith only [(h.shift.position l).1,(h.shift.position l).2]
    case cast k =>
        rw [actualRadius,location,Fin.lastCases_castSucc,Fin.lastCases_castSucc]
        let t := outward (midpoint e.toFirst) l
        suffices z : (rankRange k).Contains (shortCuts e l k - t) by
            simpa only [t,sub_add_cancel] using z.plus (drift_mem h l)
        have a := h.rank l
        have m : e.t l = (e.t false + e.t true)/2+t := mid_relation e l
        fin_cases k <;> norm_num [rankRange,Window.Contains,shortCuts,Matrix.cons_val] <;>
            constructor <;> linarith only [m,a.center.1,a.center.2,a.first.1,a.first.2,
                a.second.1,a.second.2,a.third.1,a.third.2]

end Cells

section Envelopes

variable {i : Fin 64} {e : Extended}

def mark (i : Fin 64) (actual l : Bool) (k : Fin 5) : Mark :=
    ⟨l,(if actual then actualRadius else nominalRadius) i l k⟩

def edgeAt (i : Fin 64) (actual : Bool) (j : Fin 10) :=
    mark i actual (decide (j.val < 5)) (![4,3,2,1,0,0,1,2,3,4] j)

def slab (i : Fin 64) (actual : Bool) (j : Fin 9) : Interval :=
    ⟨edgeAt i actual j.castSucc,edgeAt i actual j.succ⟩

theorem radial {u : Calibration.Window} {x : ℝ} (l : Bool) (v : u.Contains x) :
        (Mark.mk l u).Fits (outward x l) := by
    cases l
    · exact v
    exact v.neg

private theorem ends {F : Frame 4} {e : Extended}
        (m : Bool → Bool → Fin 5 → Mark)
        (b : ∀ l k, (m false l k).Fits (outward (F.edge l k) l))
        (c : ∀ l k, (m true l k).Fits (outward (location e l k) l))
        (j : Fin 9) :
        let edge (v : Bool) (k : Fin 10) :=
            m v (decide (k.val < 5)) (![4,3,2,1,0,0,1,2,3,4] k)
        let T := (nine e F.short).tile j
        ((edge false j.castSucc).Fits T.P.a ∧ (edge false j.succ).Fits T.P.b) ∧
        (edge true j.castSucc).Fits T.c ∧ (edge true j.succ).Fits T.e := by
    fin_cases j
    · exact ⟨⟨b true 4,b true 3⟩,c true 4,c true 3⟩
    · exact ⟨⟨b true 3,b true 2⟩,c true 3,c true 2⟩
    · exact ⟨⟨b true 2,b true 1⟩,c true 2,c true 1⟩
    · exact ⟨⟨b true 1,b true 0⟩,c true 1,c true 0⟩
    · exact ⟨⟨b true 0,b false 0⟩,c true 0,c false 0⟩
    · exact ⟨⟨b false 0,b false 1⟩,c false 0,c false 1⟩
    · exact ⟨⟨b false 1,b false 2⟩,c false 1,c false 2⟩
    · exact ⟨⟨b false 2,b false 3⟩,c false 2,c false 3⟩
    · exact ⟨⟨b false 3,b false 4⟩,c false 3,c false 4⟩

theorem endpoints (h : Sector i e) (j : Fin 9) :
        let T := (early e).tile j
        (slab i false j).Fits T.P.a T.P.b ∧ (slab i true j).Fits T.c T.e := by
    have b (l : Bool) (k : Fin 5) : (mark i false l k).Fits
            (outward ((Nine.atPhase (midpoint e.toFirst)).edge l k) l) :=
        radial l (nominal_mem h l k)
    have c (l : Bool) (k : Fin 5) : (mark i true l k).Fits (outward (location e l k) l) :=
        radial l (actual_mem h l k)
    exact ends (mark i) b c j

theorem widen {j : Fin 10} {x : ℝ} (h : (edgeAt i false j).Fits x) :
        (edgeAt i true j).Fits x := by
    have ex : ∀ k l, (edgeAt k true l).loc.lo ≤ (edgeAt k false l).loc.lo ∧
            (edgeAt k false l).loc.hi ≤ (edgeAt k true l).loc.hi := by decide +kernel
    exact Window.Contains.weaken h (ex i j)

def valid (i : Fin 64) (j : Fin 9) :=
    (slab i false j).Valid ∧ (slab i true j).Valid ∧
        ∀ l, (slab i true j).Safe l

instance (i : Fin 64) (j : Fin 9) : Decidable (valid i j) := by unfold valid; infer_instance

/-- Unpack the two Gaussian integrations only once per band. The
comparison uses the mass bounds, nominal mean and two speed limits. -/
structure Summary where
    nom : Calibration.Window
    mean : Calibration.Window
    act : Calibration.Window
    left : ℤ
    right : ℤ

def summarize (z : Fin 64) (j : Fin 9) : Summary :=
    let n := slab z false j
    let a := slab z true j
    ⟨n.massBox,n.meanBox,a.massBox,a.rate true,a.rate false⟩

structure Sample where
    phase : Fin 64
    line : Fin 9 → Summary

def sample (z : Fin 64) : Sample := ⟨z,summarize z⟩

def nominal (s : Sample) (j : Fin 9) := (s.line j).nom
def actual (s : Sample) (j : Fin 9) := (s.line j).act

theorem nominal_ok (h : Sector i e) {j : Fin 9} (v : valid i j) :
        (nominal (sample i) j).Contains ((early e).tile j).P.m :=
    Interval.mass_mem v.1 (endpoints h j).1

theorem actual_ok (h : Sector i e) {j : Fin 9} (v : valid i j) :
        (actual (sample i) j).Contains ((early e).tile j).m :=
    Interval.mass_mem v.2.1 (endpoints h j).2

end Envelopes

section Coefficients

variable {i : Fin 64} {e : Extended}

theorem geometry (h : Sector i e) : Geometry (early e) true := early_geometry h.rank h.shift

def start (e : Extended) (j : Fin 9) :=
    let T := (early e).tile j
    if j = 0 then T.P.a else T.c

def stop (e : Extended) (j : Fin 9) :=
    let T := (early e).tile j
    if j = Fin.last 8 then T.P.b else T.e

theorem leg (h : Sector i e) (j : Fin 9) :
        let T := (early e).tile j
        start e j < stop e j ∧
        (slab i true j).Fits T.P.a T.P.b ∧ (slab i true j).Fits (start e j) (stop e j) := by
    obtain ⟨⟨a,b⟩,c,d⟩ := endpoints h j
    have v := geometry h
    have l : (slab i true j).a.Fits ((early e).tile j).P.a := widen a
    have r : (slab i true j).b.Fits ((early e).tile j).P.b := widen b
    by_cases x : j = 0
    · subst j
      exact ⟨(v.left rfl).1,⟨l,r⟩,l,d⟩
    by_cases y : j = Fin.last 8
    · subst j
      exact ⟨(v.right rfl).1,⟨l,r⟩,c,r⟩
    simp only [start,stop,x,y,if_false]
    exact ⟨v.actual j,⟨l,r⟩,c,d⟩

def coefficient (e : Extended) (j : Fin 9) (l : Bool) :=
    let T := (early e).tile j
    T.m / mass (start e j) (stop e j) * peak l T.P.a T.P.b (start e j) (stop e j)

def speedBox (s : Sample) (j : Fin 9) (l : Bool) : Calibration.Window :=
    let a := s.line j
    ⟨0,(if l then a.left else a.right)*10^14⟩

theorem speed_eq (j : Fin 9) (l : Bool) :
        speedBox (sample i) j l = ⟨0,(slab i true j).rate l * 10^14⟩ := by
    cases l <;> rfl

theorem coefficient_ok (h : Sector i e) {j : Fin 9} (v : valid i j) (l : Bool) :
        (speedBox (sample i) j l).Contains (coefficient e j l) := by
    let T := (early e).tile j
    let a := start e j
    let b := stop e j
    obtain ⟨p,⟨x,y⟩,s,t⟩ := leg h j
    have o := ((geometry h).nominal j).ordered
    have m : 0 < mass a b := Witsenhausen.Anchor.source_Ioo p
    have n : 0 < T.m := Witsenhausen.Anchor.source_Ioo ((geometry h).actual j)
    have z : 0 < T.m / mass a b := div_pos n m
    have k : coefficient e j l ≤ ((slab i true j).rate l:ℝ)/10000 := by
        rw [coefficient,← le_div_iff₀' z]
        apply csSup_le
        · exact ⟨_,0,T.P.a,T.P.b,by simp [Segment,line,T],o,rfl⟩
        rintro _ ⟨u,r,w,⟨d,g,f⟩,a',rfl⟩
        have j' : 0 < mass r w := Witsenhausen.Anchor.source_Ioo a'
        have u₁ := Window.Contains.between x s (segment_mem d g)
        have u₂ := Window.Contains.between y t (segment_mem d f)
        rw [le_div_iff₀' z,← mul_div_assoc,← mul_assoc,div_mul_cancel₀ _ m.ne',
            div_le_iff₀ j']
        exact Interval.velocity_ok v.2.1 l (v.2.2 l) ⟨u₁,u₂⟩ n (actual_ok h v).2
    have u : 0 ≤ coefficient e j l := mul_nonneg z.le (peak_pos o l _ _)
    rw [speed_eq]
    simp only [Window.Contains,Int.cast_zero,Int.cast_mul,
        Int.cast_pow,Int.cast_ofNat]
    constructor <;> linarith only [u,k]

end Coefficients

section Directions

open Board.Coordinates
variable {z : Fin 64} {e : Extended}

abbrev coords (e : Extended) := (earlyGrid e).coordinates (early e)

def axisBox (z : Fin 64) (j : Fin 8) (k : Fin 7) : Calibration.Window :=
    let idx : Fin 7 := ![3,2,1,0,0,4,5,6] j
    let p := edgeAt z true j.succ.castSucc
    if idx = k then
        if idx = 0 then (if p.left then p.density.neg else p.density) else Window.point Window.unit
    else Window.point 0

def leftBox (z : Fin 64) (i : Fin 9) : Fin 7 → Calibration.Window :=
    Fin.cases (fun _ => Window.point 0) (axisBox z) i

def rightBox (z : Fin 64) (i : Fin 9) : Fin 7 → Calibration.Window :=
    Fin.lastCases (fun _ => Window.point 0) (axisBox z) i

theorem secant_ok (h : Sector z e) (l : Bool) :
        (mark z true l 0).density.Contains
            (secant ((earlyGrid e).b l 0) ((earlyGrid e).e l 0)) := by
    let p : Mark := ⟨false,actualRadius z l 0⟩
    have a : p.Fits ((earlyGrid e).b l 0) := by
        have u : ∀ i k, (actualRadius i k 0).lo ≤ (nominalRadius i k 0).lo ∧
                (nominalRadius i k 0).hi ≤ (actualRadius i k 0).hi := by decide +kernel
        exact Window.Contains.weaken (nominal_mem h l 0) (u z l)
    have b : p.Fits ((earlyGrid e).e l 0) := actual_mem h l 0
    have g : ∀ i k, (Mark.mk false (actualRadius i k 0)).good := by decide +kernel
    obtain ⟨x,v,w,_⟩ := secant_mem ((earlyGrid e).b l 0) ((earlyGrid e).e l 0)
    rw [w]
    have r := Mark.density_ok (p := p) (Window.Contains.between a b v) (g z l)
    cases l <;> exact r

theorem axis_ok (h : Sector z e) (j : Fin 8) (k : Fin 7) :
        (axisBox z j k).Contains (((coords e).internal j).row k) := by
    have r (l : Bool) (i : Fin 4) :
            (axisBox z (place l i) k).Contains
                (((coords e).internal (place l i)).row k) := by
        rw [internal,coords,Grid.axis_eq,Form.single]
        refine Fin.cases ?_ (fun u => ?_) i
        · by_cases p : k = 0
          · subst k
            cases l
            · exact secant_ok h false
            exact (secant_ok h true).neg
          have a : (0 : Fin 7) ≠ k := Ne.symm p
          cases l <;>
              change (if (0 : Fin 7) = k then _ else Window.point 0).Contains
                  (if (0 : Fin 7) = k then _ else 0) <;>
              rw [if_neg a,if_neg a] <;> exact Window.zero
        have a : (col l u : Fin 7) ≠ 0 := Fin.succ_ne_zero _
        have eq : (![3,2,1,0,0,4,5,6] (place l u.succ) : Fin 7) = col l u := by
            cases l <;> fin_cases u <;> rfl
        simp only [axisBox,eq,a,Grid.axis,Fin.cases_succ,if_false]
        split
        · exact Window.one
        exact Window.zero
    exact Grid.all_places (p := fun j => (axisBox z j k).Contains
        (((coords e).internal j).row k)) r j

theorem left_ok (h : Sector z e) (i : Fin 9) (k : Fin 7) :
        (leftBox z i k).Contains (((coords e).left i).row k) := by
    refine Fin.cases Window.zero (fun j => ?_) i
    simpa only [leftBox,Board.Coordinates.left,Fin.cases_succ] using axis_ok h j k

theorem right_ok (h : Sector z e) (i : Fin 9) (k : Fin 7) :
        (rightBox z i k).Contains (((coords e).right i).row k) := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · rw [rightBox,Board.Coordinates.right,Fin.lastCases_last,Fin.lastCases_last]
      exact Window.zero
    simpa only [rightBox,Board.Coordinates.right,Fin.lastCases_castSucc] using axis_ok h j k

def transportBox (z : Sample) (i : Fin 9) (k : Fin 7) :=
    ((speedBox z i true).times (leftBox z.phase i k).mag).plus
        ((speedBox z i false).times (rightBox z.phase i k).mag)

theorem transport_ok (h : Sector z e) {i : Fin 9} (v : valid z i) (k : Fin 7) :
        (transportBox (sample z) i k).Contains ((forms (coords e) true i).row k) := by
    have a := ((coefficient_ok h v true).mul (left_ok h i k).mag).plus
        ((coefficient_ok h v false).mul (right_ok h i k).mag)
    convert a using 1
    by_cases l : i = 0
    · subst i
      simp only [forms,passage,coefficient,start,stop,Form.plus,Form.bias,Form.mag,
          Form.scale,Pi.add_apply,Pi.zero_apply,magnitude,Board.Coordinates.left,
          Fin.cases_zero,if_true,and_self,
          show (0:Fin 9) ≠ Fin.last 8 by decide,and_false,if_false]
      ring
    by_cases r : i = Fin.last 8
    · subst i
      simp only [forms,passage,coefficient,start,stop,Form.plus,Form.bias,Form.mag,
          Form.scale,Pi.add_apply,Pi.zero_apply,magnitude,Board.Coordinates.right,
          Fin.lastCases_last,if_true,and_self,l,and_false,if_false]
      ring
    simp only [forms,passage,coefficient,start,stop,Form.plus,Form.bias,Form.mag,
        Form.scale,Pi.add_apply,Pi.zero_apply,magnitude,l,r,and_false,if_false]
    ring

end Directions

section Mass

open Board.Coordinates
open Long (constant)
variable {z : Fin 64} {e : Extended}

def fractionalBox (z : Sample) (i : Fin 9) (k : Fin 7) :=
    (nominal z i).inv.times ((rightBox z.phase i k).diff (leftBox z.phase i k))

def reverse (j : Fin 8) := decide (j.val < 4)

def near (j : Fin 8) := if reverse j then j.succ else j.castSucc
def far (j : Fin 8) := if reverse j then j.castSucc else j.succ

def ratioBox (z : Sample) (j : Fin 8) (k : Fin 7) :=
    (fractionalBox z (far j) k).diff (fractionalBox z (near j) k)

def amountBox (z : Sample) (j : Fin 8) (k : Fin 7) :=
    (nominal z (far j)).times (ratioBox z j k)

def Certified (z : Fin 64) := ∀ j, valid z j

theorem masses (v : Certified z) (i : Fin 9) :
        0 < (nominal (sample z) i).lo ∧ 0 < (actual (sample z) i).lo :=
    ⟨(v i).1.2.2.2.1,(v i).2.1.2.2.2.1⟩

theorem fractional_ok (h : Sector z e) (v : Certified z) (i : Fin 9) (k : Fin 7) :
        (fractionalBox (sample z) i k).Contains (((coords e).fractional i).row k) :=
    ((nominal_ok h (v i)).inv (masses v i).1).mul ((right_ok h i k).diff (left_ok h i k))

theorem ratio_ok (h : Sector z e) (v : Certified z) (j : Fin 8) (k : Fin 7) :
        (ratioBox (sample z) j k).Contains (((coords e).ratioRow j).row k) := by
    have s : (early e).rev j = reverse j := rfl
    simp only [ratioBox,near,far,ratioRow,s]
    split <;> exact (fractional_ok h v _ k).diff (fractional_ok h v _ k)

theorem near_eq (e : Extended) (j : Fin 8) :
        ((early e).link j).A = (early e).tile (near j) := by
    unfold Link.A near
    split <;> rename_i e
    · change reverse j = true at e
      rw [if_pos e]
      rfl
    change ¬reverse j = true at e
    rw [if_neg e]
    rfl

theorem far_eq (e : Extended) (j : Fin 8) :
        ((early e).link j).B = (early e).tile (far j) := by
    unfold Link.B far
    split <;> rename_i e
    · change reverse j = true at e
      rw [if_pos e]
      rfl
    change ¬reverse j = true at e
    rw [if_neg e]
    rfl

theorem amount_ok (h : Sector z e) (v : Certified z) (j : Fin 8) (k : Fin 7) :
        (amountBox (sample z) j k).Contains (((coords e).amountRow j).row k) := by
    rw [amountRow,far_eq]
    exact (nominal_ok h (v (far j))).mul (ratio_ok h v j k)

def charges (j : Fin 8) := Long.charges false j.succ.castSucc

def Means (P : Board 8) :=
    ∀ j, let J := P.link j
        J.sign * avg J.hA ∈ Icc J.rates.lowA J.rates.highA ∧
        J.sign * avg J.hB ∈ Icc J.rates.lowB J.rates.highB

theorem charge_data (e : Extended) (j : Fin 8) :
        let J := (early e).link j
        let c := charges j
        c.loss.Contains J.rates.K ∧ c.devA.Contains J.rates.devA ∧
        c.devB.Contains J.rates.devB ∧
        (∀ x ∈ Icc J.rates.lowA J.rates.highA, c.first.Contains x) ∧
        (∀ x ∈ Icc J.rates.lowB J.rates.highB, c.second.Contains x) := by
    have k : ((early e).link j).rates =
            RateBox.common (![3,2,1,0,0,1,2,3] j) := rfl
    let u : Fin 4 → Fin 10 := ![4,3,2,1]
    have d : charges j = Long.charges false (u (![3,2,1,0,0,1,2,3] j)) := by
        fin_cases j <;> rfl
    simp only [k,d]
    generalize (![3,2,1,0,0,1,2,3] j : Fin 4) = r
    have eq : (![4,3,2,1,0,0,1,2,3,4] (u r) : Fin 5) = r.castSucc := by
        fin_cases r <;> rfl
    simp only [Long.charges,eq]
    fin_cases r <;>
        norm_num [RateBox.common,Matrix.cons_val,Fin.last,Fin.castSucc,Fin.castAdd,Fin.castLE,
            constant,Window.point,Window.Contains] <;>
        constructor <;> intro x a b <;> constructor <;> linarith only [a,b]

def signedRate (j : Fin 8) (l : Bool) :=
    let c := charges j
    if reverse j then (if l then c.second.neg else c.first.neg)
    else (if l then c.first else c.second)

def deviation (j : Fin 8) (l : Bool) :=
    let c := charges j
    if reverse j then (if l then c.devB else c.devA)
    else (if l then c.devA else c.devB)

theorem fields (r : Means (early e)) (j : Fin 8) :
        let J := (early e).link j
        (signedRate j true).Contains (avg J.leftH) ∧
        (signedRate j false).Contains (avg J.rightH) ∧
        (deviation j true).Contains J.leftDev ∧
        (deviation j false).Contains J.rightDev := by
    obtain ⟨_,a,b,s,t⟩ := charge_data e j
    have x := s _ (r j).1
    have y := t _ (r j).2
    have z : ((early e).link j).rev = reverse j := rfl
    simp only [Link.sign,z,Link.leftH,Link.rightH,Link.leftDev,Link.rightDev,
        signedRate,deviation,if_true,Bool.false_eq_true,if_false] at x y ⊢
    split_ifs at x y ⊢
    · rw [neg_one_mul] at x y
      exact ⟨by simpa using y.neg,by simpa using x.neg,b,a⟩
    rw [one_mul] at x y
    exact ⟨x,y,a,b⟩

end Mass

section Centers

open Board.Coordinates
open Long (Pair empty zero_pair constant move_price)

variable {z : Fin 64} {e : Extended} {X Y : Vec 9}

def part (z : Sample) (j : Fin 8) (l : Bool) (k : Fin 7) : Pair :=
    ⟨(signedRate j l).times (amountBox z j k),
        (deviation j l).times (amountBox z j k).mag⟩

def before (z : Sample) (i : Fin 9) (k : Fin 7) : Pair :=
    Fin.cases empty (fun j => part z j false k) i
def after (z : Sample) (i : Fin 9) (k : Fin 7) : Pair :=
    Fin.lastCases empty (fun j => part z j true k) i

theorem before_ok (h : Sector z e) (w : Certified z) (r : Means (early e)) (i : Fin 9) (k : Fin 7) :
        (before (sample z) i k).Holds ((early e).left i) (((coords e).leftRow i).row k) := by
    refine Fin.cases (zero_pair _) (fun j => ?_) i
    rw [before,leftRow,Fin.cases_succ,Fin.cases_succ,Board.left_succ]
    obtain ⟨_,a,_,b⟩ := fields r j
    exact ⟨a.mul (amount_ok h w j k),b.mul (amount_ok h w j k).mag⟩

theorem after_ok (h : Sector z e) (w : Certified z) (r : Means (early e)) (i : Fin 9) (k : Fin 7) :
        (after (sample z) i k).Holds ((early e).right i) (((coords e).rightRow i).row k) := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · rw [after,rightRow,Fin.lastCases_last,Fin.lastCases_last]
      exact zero_pair _
    rw [after,rightRow,Fin.lastCases_castSucc,Fin.lastCases_castSucc,Board.right_cast]
    obtain ⟨a,_,b,_⟩ := fields r j
    exact ⟨a.mul (amount_ok h w j k),b.mul (amount_ok h w j k).mag⟩

def centerBox (z : Sample) (i : Fin 9) (k : Fin 7) :=
    let a := ((z.line i).mean.diff (edgeAt z.phase true i.castSucc).loc).times (leftBox z.phase i k)
    let b := ((edgeAt z.phase true i.succ).loc.diff ((z.line i).mean)).times (rightBox z.phase i k)
    ((before z i k).center.plus (after z i k).center).diff ((constant 400).times (a.plus b))

def spreadBox (z : Sample) (i : Fin 9) (k : Fin 7) :=
    ((before z i k).spread.plus (after z i k).spread).plus
        ((constant 400).times (transportBox z i k))

theorem center_ok (h : Sector z e) (w : Certified z) (r : Means (early e))
        (v : (early e).Secants X Y) (i : Fin 9) (k : Fin 7) :
        (centerBox (sample z) i k).Contains (((coords e).meanRow X Y i).row k) := by
    obtain ⟨⟨a,b⟩,c,d⟩ := endpoints h i
    have m := Interval.mean_mem (w i).1 (endpoints h i).1
    have x := Window.Contains.between (widen a) c (v i).1
    have y := Window.Contains.between (widen b) d (v i).2
    have f := (m.diff x).mul (left_ok h i k)
    have g := (y.diff m).mul (right_ok h i k)
    exact ((before_ok h w r i k).1.plus (after_ok h w r i k).1).diff (move_price.mul (f.plus g))

theorem spread_ok (h : Sector z e) (w : Certified z) (r : Means (early e)) (i : Fin 9) (k : Fin 7) :
        let C := coords e
        (spreadBox (sample z) i k).Contains ((C.shapeRow (forms C true i) i).row k) :=
    ((before_ok h w r i k).2.plus (after_ok h w r i k).2).plus
        (move_price.mul (transport_ok h (w i) k))

end Centers

section Gram

open Board.Coordinates
open Long (constant multiplier)

variable {z : Fin 64} {e : Extended} {X Y : Vec 9}

def massScale (z : Sample) (j : Fin 8) := (actual z (near j)).times (nominal z (near j)).inv
def lossWeight (z : Sample) (j : Fin 8) :=
    ((nominal z (far j)).times (massScale z j).inv).times (charges j).loss

def lossInner (j : Fin 8) :=
    if j.val = 0 ∨ j.val+1 = 8 then constant 10800 else Window.point Window.unit

def bandInner (b : Bool) (i : Fin 9) :=
    if endBand i then (if b then constant 22500 else constant 13500)
    else if i.val = 1 ∨ i.val+1 = 8 then constant 10500 else Window.point Window.unit

def margin (i : Fin 9) := if endBand i then constant 280 else constant 380
def meanDen (z : Sample) (i : Fin 9) := (margin i).times (actual z i)
def shapeDen (z : Sample) (i : Fin 9) := (constant 5000).times (actual z i)

def Positive (z : Sample) := (∀ j, 0 < (massScale z j).lo) ∧
    ∀ i, 0 < (meanDen z i).lo ∧ 0 < (shapeDen z i).lo

instance (z : Sample) : Decidable (Positive z) := by unfold Positive; infer_instance

theorem loss_ok (h : Sector z e) (w : Certified z) (d : Positive (sample z)) (j : Fin 8) :
        (lossWeight (sample z) j).Contains ((early e).link j).weight := by
    rw [Link.weight,near_eq,far_eq]
    have a := (actual_ok h (w (near j))).div (nominal_ok h (w (near j))) (masses w _).1
    exact ((nominal_ok h (w (far j))).div a (d.1 j)).mul (charge_data e j).1

theorem mean_weight (h : Sector z e) (w : Certified z) (d : Positive (sample z)) (i : Fin 9) :
        (meanDen (sample z) i).inv.Contains (1/(reserve true i*((early e).tile i).m)) := by
    have a : (margin i).Contains (reserve true i) := by
        simp only [margin,Cal.reserve,true_and]
        split <;> norm_num [constant,Window.point,Window.Contains]
    exact (a.mul (actual_ok h (w i))).inv (d.2 i).1

theorem shape_weight (h : Sector z e) (w : Certified z) (d : Positive (sample z)) (i : Fin 9) :
        (shapeDen (sample z) i).inv.Contains (1/(0.5*((early e).tile i).m)) := by
    have a : (constant 5000).Contains 0.5 := by norm_num [constant,Window.point,Window.Contains]
    exact (a.mul (actual_ok h (w i))).inv (d.2 i).2

theorem loss_inner (j : Fin 8) :
        (lossInner j).Contains (multiplier (feeFactor true j)) := by
    simp only [lossInner,feeFactor,true_and]
    split
    · norm_num [multiplier,Penalty.last,constant,Window.point,Window.Contains]
    exact Window.one

theorem band_inner (b : Bool) (i : Fin 9) :
        (bandInner b i).Contains (multiplier (factor true b i)) := by
    simp only [bandInner,Cal.factor]
    split_ifs <;> first | exact Window.one |
        norm_num [multiplier,Penalty.mean,Penalty.shape,Penalty.previous,
            constant,Window.point,Window.Contains]

structure RowBox where
    charge : Calibration.Window
    vector : Fin 7 → Calibration.Window

def RowBox.Holds (u : RowBox) (r : Row 7) :=
    u.charge.Contains (r.weight*r.inner) ∧ ∀ k, (u.vector k).Contains (r.vector k)

theorem charge {u v : Calibration.Window} {f : Fin 7 → Calibration.Window}
        {p : Form 7} {w : ℝ} {t : Option Penalty}
        (a : u.Contains w) (b : v.Contains (multiplier t))
        (e : ∀ k, (f k).Contains (p.row k)) :
        (RowBox.mk (u.times v) f).Holds (p.charge w t) := by
    cases t <;> exact ⟨a.mul b,e⟩

def debit (z : Sample) (j : Fin 8) : RowBox :=
    ⟨(lossWeight z j).times (lossInner j),ratioBox z j⟩
def center (z : Sample) (i : Fin 9) : RowBox :=
    ⟨(meanDen z i).inv.times (bandInner false i),centerBox z i⟩
def spread (z : Sample) (i : Fin 9) : RowBox :=
    ⟨(shapeDen z i).inv.times (bandInner true i),spreadBox z i⟩

def tally {n : ℕ} (r : Fin n → RowBox) (j k : Fin 7) :=
    Window.total fun i => ((r i).charge.times ((r i).vector j)).times ((r i).vector k)

theorem tally_ok {n : ℕ} {r : Fin n → RowBox} {R : Fin n → Row 7}
        (v : ∀ i, (r i).Holds (R i)) (j k : Fin 7) :
        (tally r j k).Contains (gram R j k) :=
    Window.Contains.sum fun i => ((v i).1.mul ((v i).2 j)).mul ((v i).2 k)

def cell (z : Sample) (j k : Fin 7) :=
    (((tally (debit z) j k).plus (tally (center z) j k)).mag.plus
        (tally (spread z) j k).mag).hi

theorem entry_upper (h : Sector z e) (w : Certified z) (d : Positive (sample z))
        (r : Means (early e))
        (v : (early e).Secants X Y) (j k : Fin 7) :
        let C := coords e
        entry (C.allSigned true X Y) (C.stdRow true (forms C true)) j k *
            10^18 ≤ cell (sample z) j k := by
    let C := coords e
    have a (i) : (debit (sample z) i).Holds (C.debitRow true i) :=
        charge (loss_ok h w d i) (loss_inner i) (ratio_ok h w i)
    have b (i) : (center (sample z) i).Holds (C.centerRow true X Y i) :=
        charge (mean_weight h w d i) (band_inner false i) (center_ok h w r v i)
    have c (i) : (spread (sample z) i).Holds (C.stdRow true (forms C true) i) :=
        charge (shape_weight h w d i) (band_inner true i) (spread_ok h w r i)
    dsimp only
    rw [entry,gram,Fintype.sum_sum_type]
    exact (((tally_ok a j k).plus (tally_ok b j k)).mag.plus (tally_ok c j k).mag).2

end Gram

section Scaling

open Board.Coordinates

variable {z : Fin 64} {e : Extended} {X Y : Vec 9}

def jumpMin : Fin 3 → ℤ := ![6500,6820,7270]

def marginAt (z : Fin 64) (l : Bool) (k : Fin 3) :=
    let R : Mark := ⟨false,actualRadius z l k.succ.castSucc⟩
    jumpMin k * 10^21 / (25 * R.density.hi)

def Qmin (z : Fin 64) :=
    Fin.cases (motive := fun _ : Fin 7 => ℤ) 32522
        (Fin.append (marginAt z true) (marginAt z false))

theorem qmin_ok (h : Sector z e) (j : Fin 7) :
        (Qmin z j : ℝ) ≤ (coords e).Q j * 10^6 := by
    refine Grid.all_cols (m := 3)
        (p := fun j => (Qmin z j:ℝ) ≤ (coords e).Q j * 10^6) ?_ ?_ j
    · dsimp only
      rw [coords,Board.Coordinates.Q,Grid.grouped_zero,Grid.axis_eq,Grid.axis_eq]
      change (32522:ℝ) ≤ ((earlyGrid e).middle true + (earlyGrid e).middle false)*10^6
      have m := (early_bounds h.rank h.shift).center
      change (0.0325222526:ℝ) ≤ _ at m
      linarith only [m]
    intro l k
    dsimp only
    rw [coords,Board.Coordinates.Q,Grid.grouped_col,Grid.axis_eq]
    let g := earlyGrid e
    change (Qmin z (col l k):ℝ) ≤ g.rate l k * 10^6
    let p : Mark := ⟨false,actualRadius z l k.succ.castSucc⟩
    have a : p.Fits (g.b l k.succ) := by
        have u : ∀ i b (t : Fin 3),
                (actualRadius i b t.succ.castSucc).lo ≤ (nominalRadius i b t.succ.castSucc).lo ∧
                (nominalRadius i b t.succ.castSucc).hi ≤ (actualRadius i b t.succ.castSucc).hi :=
            by decide +kernel
        exact Window.Contains.weaken (nominal_mem h l k.succ.castSucc) (u z l k)
    have b : p.Fits (g.e l k.succ) := by
        have u := actual_mem h l k.succ.castSucc
        rw [location,Fin.lastCases_castSucc] at u
        exact u
    have v : p.good := by
        have u : ∀ i b (t : Fin 3), (Mark.mk false (actualRadius i b t.succ.castSucc)).good :=
            by decide +kernel
        exact u z l k
    have d := (Mark.density_ok (Window.Contains.between a b
        (show min (g.b l k.succ) (g.e l k.succ) ∈ uIcc (g.b l k.succ) (g.e l k.succ)
            from left_mem_Icc.mpr min_le_max)) v).2
    have hp : 0 < p.density.hi := by
        have f := (mul_pos (sourcePDF_pos _) (by norm_num : (0:ℝ) < 10^18)).trans_le d
        exact_mod_cast f
    have cost := (early_ranges h.rank h.shift l k.succ).2.2.2
    have q : (jumpMin k:ℝ) ≤ g.j l k.succ * 1000 := by
        have m : (jumpMin k:ℝ) =
                (shortCap (outward (midpoint e.toFirst) l) k.succ).jump * 1000 := by
            fin_cases k
            · change ((6500:ℤ):ℝ) = 6.50*1000
              norm_num
            · change ((6820:ℤ):ℝ) = 6.82*1000
              norm_num
            change ((7270:ℤ):ℝ) = 7.27*1000
            norm_num
        rw [m]
        exact mul_le_mul_of_nonneg_right cost (by norm_num)
    have r : Qmin z (col l k) = jumpMin k * 10^21 / (25 * p.density.hi) := by
        cases l <;> fin_cases k <;> rfl
    have t : (Qmin z (col l k):ℝ) * (25 * p.density.hi) ≤ (jumpMin k:ℝ)*10^21 := by
        rw [r]
        have w := Int.ediv_mul_le (jumpMin k * (10:ℤ)^(21:ℕ))
            (by positivity : 25*p.density.hi ≠ 0)
        have y := Int.cast_le (R := ℝ) |>.mpr w
        simp only [Int.cast_mul,Int.cast_pow,Int.cast_ofNat] at y
        exact y
    have n : (0:ℝ) ≤ Qmin z (col l k) := by
        have s : 0 ≤ jumpMin k := by fin_cases k <;> decide
        exact_mod_cast (show 0 ≤ Qmin z (col l k) by rw [r]; positivity)
    rw [Grid.rate,remote,div_mul_eq_mul_div,le_div_iff₀ (sourcePDF_pos _)]
    linarith only [mul_le_mul_of_nonneg_left d n,t,q]

/-- A quadratic in the phase index supplies positive scales. Each side
uses the same polynomial at reflected phase. -/
def witness (z : Fin 64) (j : Fin 7) :=
    let s := 2*(z.val:ℤ)-63
    let a (k : ℤ) := 3544800000+6140000*k+1840*k^2
    let b (k : ℤ) := 202128000+438000*k+280*k^2
    let c (k : ℤ) := 5698400+2800*k+5*k^2
    ![80000000000,a s,b s,c s,a (-s),b (-s),c (-s)] j

def rowTest (z : Sample) (j : Fin 7) := 0 < witness z.phase j ∧
    100 * (∑ k, cell z j k * witness z.phase k) < 83 * Qmin z.phase j * 10^12 * witness z.phase j

theorem scaled (h : Sector z e) (w : Certified z) (d : Positive (sample z))
        (r : Means (early e)) (check : ∀ j, rowTest (sample z) j)
        (v : (early e).Secants X Y) :
        let C := coords e
        Scaled (C.allSigned true X Y) (C.stdRow true (forms C true)) C.Q
            (fun k => witness z k) := by
    intro C j
    have a (i) : (0:ℝ) < witness z i := by exact_mod_cast (check i).1
    refine ⟨a j,?_⟩
    have t : (100:ℝ) * (∑ k, (cell (sample z) j k:ℝ)*witness z k) <
            83 * (Qmin z j:ℝ) * 10^12 * witness z j := by
        exact_mod_cast (check j).2
    have s := Finset.sum_le_sum (s := Finset.univ) fun k _ =>
        mul_le_mul_of_nonneg_right (entry_upper h w d r v j k) (a k).le
    simp only [mul_right_comm _ ((10:ℝ)^18) (Int.cast _),← Finset.sum_mul] at s
    linarith only [t,s,mul_le_mul_of_nonneg_right (qmin_ok h j) (a j).le]

end Scaling

section Exterior

open Board.Coordinates

variable {sectorId : Fin 64} {e : Extended} {X Y : Vec 9}

def linkAt (l : Bool) : Fin 8 := if l then 0 else 7
def rim (l : Bool) : Fin 9 := if l then 0 else 8
def prevBand (l : Bool) : Fin 9 := if l then 1 else 7
def endTile (e : Extended) (l : Bool) := (early e).tile (rim l)
def delta (e : Extended) (l : Bool) := dq Endpoint.early.x (e.moving l)
def extent (e : Extended) (l : Bool) := |e.moving l-Endpoint.early.x|

def tollAt (e : Extended) (X Y : Vec 9) (l : Bool) :=
    let C := coords e
    let f (i) := (C.centerRow true X Y i).extra + (C.stdRow true (forms C true) i).extra
    (C.debitRow true (linkAt l)).extra + f (rim l) + f (prevBand l)

theorem no_extra {u : Form 7} (h : u.ext = 0) (x : ℝ) (p : Option Penalty) :
        (u.charge x p).extra = 0 := by
    have a : (u.charge x p).outside = u.ext := by cases p <;> rfl
    rw [Row.extra,a,h]
    ring

theorem total_toll (h : Sector sectorId e) (X Y : Vec 9) :
        let C := coords e
        C.extra true (forms C true) X Y = tollAt e X Y false + tollAt e X Y true := by
    let C := coords e
    let f (j) := (C.debitRow true j).extra
    let g (i) := (C.centerRow true X Y i).extra + (C.stdRow true (forms C true) i).extra
    have a (j : Fin 8) (m : j ∉ ({0,7} : Finset _)) : f j = 0 := by
        have p : j.val ≠ 0 ∧ j.val+1 ≠ 8 := by
            simp only [Finset.mem_insert,Finset.mem_singleton,Fin.ext_iff] at m
            change ¬ (j.val = 0 ∨ j.val = 7) at m
            omega
        have z := ratio_ext (geometry h) C j fun _ => p
        exact no_extra z _ _
    have b (i : Fin 9) (m : i ∉ ({0,1,7,8} : Finset _)) : g i = 0 := by
        have p (u) : Cal.factor true u i = none := by
            simp only [Finset.mem_insert,Finset.mem_singleton,Fin.ext_iff] at m
            change ¬ (i.val = 0 ∨ i.val = 1 ∨ i.val = 7 ∨ i.val = 8) at m
            simp only [Cal.factor,endBand,if_true,Fin.ext_iff,Fin.val_last,Fin.val_zero]
            split_ifs <;> first | rfl | omega
        have z := center_ext (geometry h) C X Y i (p false)
        have y := shape_ext (geometry h) C i (p true)
        unfold g
        rw [centerRow,stdRow,no_extra z,no_extra y,add_zero]
    dsimp only
    rw [extra,Fintype.sum_sum_type,add_assoc]
    change (∑ j, f j) + ((∑ i, (C.centerRow true X Y i).extra) +
        ∑ i, (C.stdRow true (forms C true) i).extra) = _
    rw [← Finset.sum_add_distrib]
    change (∑ j, f j) + (∑ i, g i) = (f 7 + g 8 + g 7) + (f 0 + g 0 + g 1)
    rw [← Finset.sum_subset (Finset.subset_univ _) (fun j _ => a j),
        ← Finset.sum_subset (Finset.subset_univ _) (fun i _ => b i),
        Finset.sum_pair (by decide),Finset.sum_insert (by decide),
        Finset.sum_insert (by decide),Finset.sum_pair (by decide)]
    ring

theorem end_ratio (h : Sector sectorId e) (l : Bool) :
        let C := coords e
        (C.ratioRow (linkAt l)).ext = delta e l / (endTile e l).P.m ∧
        (C.amountRow (linkAt l)).ext = delta e l := by
    let C := coords e
    have a : (early e).changeL 0 = -delta e true := by
        rw [Board.changeL,EarlyBoard.early_ends_left e h.rank h.shift]
        exact dq_flip _ _
    have b : (early e).changeR 8 = delta e false := by
        change dq (((early e).tile (Fin.last 8)).P.b) (e.moving false) = _
        rw [EarlyBoard.early_ends_right e h.rank h.shift]
        rfl
    have t : (C.ratioRow (linkAt l)).ext = delta e l / (endTile e l).P.m := by
        cases l
        · change 1/(endTile e false).P.m * ((early e).changeR 8 - 0) -
              1/((early e).tile 7).P.m * (0-0) = _
          rw [b]
          ring
        change 1/(endTile e true).P.m * (0-(early e).changeL 0) -
            1/((early e).tile 1).P.m * (0-0) = _
        rw [a]
        ring
    have f : ((early e).link (linkAt l)).B = endTile e l := by cases l <;> rfl
    refine ⟨t,?_⟩
    change ((early e).link (linkAt l)).B.P.m * (C.ratioRow (linkAt l)).ext = _
    rw [f,t]
    exact mul_div_cancel₀ _ ((geometry h).nominal (rim l)).pos.ne'

def offset (e : Extended) (X Y : Vec 9) (l : Bool) :=
    let I := endTile e l
    (avg (Shape.Q I.P.a I.P.b) - (if l then X (rim l) else Y (rim l)))/25

def outerAllowance (e : Extended) (l : Bool) :=
    let I := endTile e l
    allowanceAt l (start e (rim l)) (stop e (rim l)) I.c I.e

theorem form_ext (h : Sector sectorId e) (l : Bool) :
        (forms (coords e) true (rim l)).ext = outerAllowance e l ∧
        (forms (coords e) true (prevBand l)).ext = 0 := by
    have r (i : Fin 9) (p : i.val ≠ 0) (u : i.val ≠ 8) :
            (forms (coords e) true i).ext = 0 := by
        have a : i ≠ 0 := fun v => p (congrArg Fin.val v)
        have b : i ≠ 8 := fun v => u (congrArg Fin.val v)
        have x := left_ext (geometry h) (coords e) i fun _ => p
        have y := right_ext (geometry h) (coords e) i fun _ => u
        simp [forms,a,b,passage,Form.plus,Form.scale,Form.bias,Form.mag,x,y]
    refine ⟨?_,r _ (by cases l <;> decide) (by cases l <;> decide)⟩
    have z := left_ext (geometry h) (coords e) 8 (by decide)
    have w := right_ext (geometry h) (coords e) 0 (by decide)
    cases l
    · change (forms (coords e) true (Fin.last 8)).ext =
          allowanceAt false ((early e).tile (Fin.last 8)).c
            ((early e).tile (Fin.last 8)).P.b ((early e).tile (Fin.last 8)).c
            ((early e).tile (Fin.last 8)).e
      simp [forms,passage,Form.plus,Form.scale,Form.bias,Form.mag,z]
    change (forms (coords e) true 0).ext =
        allowanceAt true ((early e).tile 0).P.a ((early e).tile 0).e
            ((early e).tile 0).c ((early e).tile 0).e
    simp [forms,passage,Form.plus,Form.scale,Form.bias,Form.mag,w]

def neighbor (l : Bool) : Fin 8 := if l then 1 else 6

theorem charges_ext (h : Sector sectorId e) (l : Bool) (X Y : Vec 9) :
        let C := coords e
        let J := (early e).link (linkAt l)
        let d := delta e l
        (C.meanRow X Y (rim l)).ext = (avg J.hB + offset e X Y l)*d ∧
        (C.meanRow X Y (prevBand l)).ext = avg J.hA*d ∧
        (C.shapeRow (forms C true (rim l)) (rim l)).ext =
            0.0019*|d|+outerAllowance e l/25 ∧
        (C.shapeRow (forms C true (prevBand l)) (prevBand l)).ext = 0.0225*|d| := by
    let C := coords e
    let P := early e
    let J (l) := P.link (linkAt l)
    let m (l) := avg (Shape.Q (endTile e l).P.a (endTile e l).P.b)
    have z : (C.amountRow (neighbor l)).ext = 0 := by
        have v := ratio_ext (geometry h) C (neighbor l) (by cases l <;> decide)
        simp [amountRow,Form.scale,v]
    have k : (C.amountRow (linkAt l)).ext = delta e l := (end_ratio h l).2
    obtain ⟨u,v⟩ := form_ext h l
    dsimp only
    refine ⟨?_,?_,?_,?_⟩
    · cases l
      · have b : P.changeR 8 = delta e false := by
            change dq (((early e).tile (Fin.last 8)).P.b) (e.moving false) = _
            rw [EarlyBoard.early_ends_right e h.rank h.shift]
            rfl
        change avg (J false).hB*(C.amountRow (linkAt false)).ext + avg (P.right 8).H * 0 -
            1/25*((m false-X 8)*0+(Y 8-m false)*P.changeR 8) =
            (avg (J false).hB + (m false-Y 8)/25)*delta e false
        rw [k,b]
        ring
      have a : P.changeL 0 = -delta e true := by
          change (early e).changeL 0 = _
          rw [Board.changeL,EarlyBoard.early_ends_left e h.rank h.shift]
          exact dq_flip _ _
      change avg (P.left 0).H*0 + avg (J true).hB*(C.amountRow (linkAt true)).ext -
          1/25*((m true-X 0)*P.changeL 0+(Y 0-m true)*0) =
          (avg (J true).hB + (m true-X 0)/25)*delta e true
      rw [k,a]
      ring
    · let i := prevBand l
      have x := left_ext (geometry h) C i (by cases l <;> decide)
      have y := right_ext (geometry h) C i (by cases l <;> decide)
      simp only [meanRow,Form.sub,Form.plus,Form.scale,show prevBand l = i from rfl,
          show coords e = C from rfl,x,y,mul_zero,add_zero,sub_zero]
      cases l
      · change avg (P.left 7).H*(C.amountRow (neighbor false)).ext +
            avg (J false).hA*(C.amountRow (linkAt false)).ext = _
        rw [z,k,mul_zero,zero_add]
      change avg (J true).hA*(C.amountRow (linkAt true)).ext +
          avg (P.right 1).H*(C.amountRow (neighbor true)).ext = _
      rw [z,k,mul_zero,add_zero]
    · simp only [shapeRow,Form.plus,Form.mag,Form.scale,u]
      cases l
      · change 0.0019 * |(C.amountRow (linkAt false)).ext| + (P.right 8).dev*|0| +
            1/25*outerAllowance e false = _
        rw [k,abs_zero]
        ring
      change (P.left 0).dev*|0| + 0.0019*|(C.amountRow (linkAt true)).ext| +
          1/25*outerAllowance e true = _
      rw [k,abs_zero]
      ring
    simp only [shapeRow,Form.plus,Form.mag,Form.scale,v,mul_zero,add_zero]
    cases l
    · change (P.left 7).dev*|(C.amountRow (neighbor false)).ext| +
          0.0225*|(C.amountRow (linkAt false)).ext| = _
      rw [z,k,abs_zero,mul_zero,zero_add]
    change 0.0225*|(C.amountRow (linkAt true)).ext| +
        (P.right 1).dev*|(C.amountRow (neighbor true)).ext| = _
    rw [z,k,abs_zero,mul_zero,add_zero]

end Exterior

section Allowance

open Long (high low)

variable {sectorId : Fin 64} {e : Extended} {X Y : Vec 9}

def offsetBox (z : Sample) (l : Bool) :=
    let j := rim l
    let s := if l then (edgeAt z.phase true j.castSucc).loc else (edgeAt z.phase true j.succ).loc
    ((z.line j).mean.diff s).mag

def Fees (z : Sample) (l : Bool) :=
    (lossWeight z (linkAt l)).hi ≤ 60000000000 ∧
    525000000000 ≤ (nominal z (rim l)).lo ∧ 448000000000 ≤ (actual z (rim l)).lo ∧
    300000000000000 ≤ (actual z (prevBand l)).lo ∧
    (offsetBox z l).hi ≤ 8700000000000000000

instance (z : Sample) (l : Bool) : Decidable (Fees z l) := by unfold Fees; infer_instance

theorem offset_bound (h : Sector sectorId e) (w : Certified sectorId)
        (v : (early e).Secants X Y) (l : Bool) (f : Fees (sample sectorId) l) :
        |offset e X Y l| ≤ 8.7/25 := by
    let i := rim l
    obtain ⟨n,c,d⟩ := endpoints h i
    let s := if l then (edgeAt sectorId true i.castSucc).loc
        else (edgeAt sectorId true i.succ).loc
    have z : s.Contains (if l then X i else Y i) := by
        unfold s
        split
        · exact Window.Contains.between (widen n.1) c (v i).1
        exact Window.Contains.between (widen n.2) d (v i).2
    have k := high ((Interval.mean_mem (w i).1 n).diff z).mag 8700000000000000000
        f.2.2.2.2
    norm_num at k
    unfold offset endTile
    rw [abs_div,abs_of_pos (by norm_num : (0:ℝ) < 25)]
    dsimp only [i] at k
    linarith only [k]

theorem exterior_tail (e : Extended) (l : Bool) : delta e l ≤ 2e-10 := by
    let a : Fraction := ⟨253,8,by decide⟩
    have p := tail_ok (x:=a) (by norm_num [a,Fraction.real]) (by norm_num [a,Fraction.real])
    have u := high p 200000000 (by unfold a; decide +kernel)
    rw [show a.real = Endpoint.early.x by norm_num [a,Fraction.real,Endpoint.early]] at u
    have s : 0 ≤ survival (e.moving l) := by unfold survival; positivity
    rw [delta,dq,F_tail,F_tail,survival_eq Endpoint.early.x]
    norm_num at u
    linarith only [u,s]

theorem allowance_bound (h : Sector sectorId e) (l : Bool)
        (pos : 4.48e-7 ≤ (endTile e l).m) :
        (outerAllowance e l)^2 ≤ (endTile e l).m * 0.95 * |delta e l| * extent e l := by
    let I := endTile e l
    let a := start e (rim l)
    let b := stop e (rim l)
    let m := min (mass a b) I.m
    let s := min (Cal.span l a b) (Cal.span l I.c I.e)
    have foot : edge l a b = outward Endpoint.early.x l := by
        cases l
        · exact EarlyBoard.early_ends_right e h.rank h.shift
        exact EarlyBoard.early_ends_left e h.rank h.shift
    have endp : edge l I.c I.e = outward (e.moving l) l := by cases l <;> rfl
    have d : |Cal.portion l a b I.c I.e| = |delta e l| := by
        rw [Cal.portion,foot,endp,delta]
        cases l
        · rfl
        simp only [outward,if_true,dq_flip,abs_neg]
    have t : |distance l a b I.c I.e| = extent e l := by
        rw [distance,endp,foot,extent]
        cases l
        · rfl
        simp only [outward,if_true,neg_sub_neg,abs_sub_comm]
    have mpos : 4.48e-7 ≤ I.m := pos
    have mass_diff : I.m - mass a b = delta e l := by
        have z := mass_change (leg h (rim l)).1
            ((geometry h).actual (rim l))
        change I.m - mass a b = dq b I.e - dq a I.c at z
        rw [z]
        cases l
        · change dq (edge false a b) (edge false I.c I.e) - dq I.c I.c = _
          rw [foot,endp,show dq I.c I.c = 0 by simp [dq],sub_zero]
          rfl
        change dq I.e I.e - dq (edge true a b) (edge true I.c I.e) = _
        rw [foot,endp,show dq I.e I.e = 0 by simp [dq]]
        simp only [outward,if_true,dq_flip,zero_sub,neg_neg,delta]
    have mb : I.m ≤ 1.005*m := by
        unfold m
        rw [mul_min_of_nonneg _ _ (by norm_num : (0:ℝ) ≤ 1.005)]
        exact le_min (by linarith only [mass_diff,mpos,exterior_tail e l])
            (by linarith only [mpos])
    have sb : 53 ≤ s := by
        have y := (h.rank l).w.1
        have z := (h.shift.position l).1
        unfold s
        cases l
        · change 53 ≤ min (e.w false + edge false a b) (e.w false + e.moving false)
          rw [foot]
          norm_num [outward,Endpoint.early]
          constructor <;> linarith only [y,z]
        change 53 ≤ min (-(edge true a b + -e.w true)) (-(-e.moving true + -e.w true))
        rw [foot]
        norm_num [outward,Endpoint.early]
        constructor <;> linarith only [y,z]
    have mp : 0 < m := by linarith only [mpos,mb]
    have sp : 0 < s := by linarith only [sb]
    have n : 0 < I.m := by linarith only [mpos]
    have u : 0 ≤ extraRate l a b I.c I.e := div_nonneg (by positivity) (mul_pos mp sp).le
    have r : extraRate l a b I.c I.e ≤ 0.95 := by
        change I.m*50 / (m*s) ≤ 0.95
        rw [div_le_iff₀ (mul_pos mp sp)]
        linarith only [mb,mul_le_mul_of_nonneg_left sb mp.le,mp]
    change Real.sqrt (I.m*extraRate l a b I.c I.e*|Cal.portion l a b I.c I.e| *
        |distance l a b I.c I.e|)^2 ≤ I.m*0.95*|delta e l| * extent e l
    rw [d,t,Real.sq_sqrt (by unfold extent; positivity)]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left r n.le) (abs_nonneg _)) (abs_nonneg _)

end Allowance

section Budget

open Long (high low)
variable {sectorId : Fin 64} {e : Extended} {X Y : Vec 9}

theorem endpoint_budget {w p n m a b o d r z : ℝ}
        (hw : w ≤ 6e-8) (hp : 5.25e-7 ≤ p) (hn : 4.48e-7 ≤ n) (hm : 3e-4 ≤ m)
        (ha : |a| ≤ 0.146) (hb : |b| ≤ 0.037) (ho : |o| ≤ 8.7/25)
        (hr : r^2 ≤ n*0.95*|d| * z) (hz : 0 ≤ z) :
        w * 13.5 * (d/p)^2 +
        (1/(0.028*n)*3.86*((b+o)*d)^2 + 1/(0.5*n)*1.8*(0.0019*|d| + r/25)^2) +
        (1/(0.038*m)*21*(a*d)^2 + 1/(0.5*m)*21*(0.0225*|d|)^2) ≤
        5.2e7*d^2 + 0.006*z*|d| := by
    have P : 0 < p := by linarith only [hp]
    have N : 0 < n := by linarith only [hn]
    have M : 0 < m := by linarith only [hm]
    have pay : w * 13.5 * (d/p)^2 ≤ 3.1e6*d^2 := by
        rw [div_pow,← mul_div_assoc,div_le_iff₀ (by positivity)]
        have k := pow_le_pow_left₀ (by norm_num) hp 2
        linarith only [mul_le_mul_of_nonneg_right hw (sq_nonneg d),
            mul_le_mul_of_nonneg_right k (sq_nonneg d),sq_nonneg d]
    have center : 1/(0.028*n)*3.86*((b+o)*d)^2 ≤ 4.7e7*d^2 := by
        have u := pow_le_pow_left₀ (abs_nonneg _) ((abs_add_le b o).trans (add_le_add hb ho)) 2
        rw [sq_abs] at u
        rw [div_mul_eq_mul_div,div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
        linarith only [mul_le_mul_of_nonneg_right u (sq_nonneg d),
            mul_le_mul_of_nonneg_right hn (sq_nonneg d),sq_nonneg d]
    have prev : 1/(0.038*m)*21*(a*d)^2 ≤ 1e5*d^2 := by
        have u := pow_le_pow_left₀ (abs_nonneg _) ha 2
        rw [sq_abs] at u
        rw [div_mul_eq_mul_div,div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
        linarith only [mul_le_mul_of_nonneg_right u (sq_nonneg d),
            mul_le_mul_of_nonneg_right hm (sq_nonneg d),sq_nonneg d]
    have std : 1/(0.5*m)*21*(0.0225*|d|)^2 ≤ 1e3*d^2 := by
        rw [mul_pow,sq_abs,div_mul_eq_mul_div,div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
        linarith only [mul_le_mul_of_nonneg_right hm (sq_nonneg d),sq_nonneg d]
    have last : 1/(0.5*n)*1.8*(0.0019*|d| + r/25)^2 ≤
            1e4*d^2 + 0.006*z*|d| := by
        have k : (0.0019*|d| + r/25)^2 ≤ 21*0.0019^2*d^2 + 1.05*(r/25)^2 := by
            linarith only [sq_nonneg (20*0.0019*|d| - r/25),sq_abs d]
        rw [div_mul_eq_mul_div,div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
        linarith only [k,hr,mul_le_mul_of_nonneg_right hn (sq_nonneg d),
            mul_nonneg (mul_nonneg N.le (abs_nonneg d)) hz,sq_nonneg d]
    linarith only [pay,center,prev,std,last,sq_nonneg d]

theorem toll_bound (h : Sector sectorId e) (c : Certified sectorId) (d : Positive (sample sectorId))
        (r : Means (early e))
        (v : (early e).Secants X Y) (l : Bool) (f : Fees (sample sectorId) l) :
        tollAt e X Y l ≤ Endpoint.early.penalty (e.moving l) := by
    let C := coords e
    let J := (early e).link (linkAt l)
    let I := endTile e l
    let m := ((early e).tile (prevBand l)).m
    have a : |avg J.hA| ≤ 0.146 := by
        have u := (r (linkAt l)).1
        have k : J.sign * avg J.hA ∈ Icc (0.115:ℝ) 0.146 := by cases l <;> exact u
        have z : |J.sign| = 1 := by unfold Link.sign; split <;> norm_num
        rw [← one_mul |avg J.hA|,← z,← abs_mul,abs_of_nonneg (by linarith [k.1])]
        exact k.2
    have b : |avg J.hB| ≤ 0.037 := by
        have u := (r (linkAt l)).2
        have k : J.sign * avg J.hB ∈ Icc (-0.037:ℝ) (-0.007) := by cases l <;> exact u
        have z : |J.sign| = 1 := by unfold Link.sign; split <;> norm_num
        rw [← one_mul |avg J.hB|,← z,← abs_mul,abs_of_nonpos (by linarith [k.2])]
        linarith only [k.1]
    have w : J.weight ≤ 6e-8 := by
        have u := high (loss_ok h c d (linkAt l)) 60000000000 f.1
        norm_num at u
        unfold J
        linarith only [u]
    have p : 5.25e-7 ≤ I.P.m := by
        have u := low (nominal_ok h (c (rim l))) 525000000000 f.2.1
        norm_num at u
        unfold I endTile
        linarith only [u]
    have n : 4.48e-7 ≤ I.m := by
        have u := low (actual_ok h (c (rim l))) 448000000000 f.2.2.1
        norm_num at u
        unfold I endTile
        linarith only [u]
    have t : 3e-4 ≤ m := by
        have u := low (actual_ok h (c (prevBand l))) 300000000000000 f.2.2.2.1
        norm_num at u
        unfold m
        linarith only [u]
    have y := endpoint_budget w p n t a b (offset_bound h c v l f)
        (allowance_bound h l n) (abs_nonneg _)
    let L := rim l
    let R := prevBand l
    let T := forms C true
    have k : tollAt e X Y l =
            J.weight*13.5*(C.ratioRow (linkAt l)).ext^2 +
            (1/(0.028*I.m)*3.86*(C.meanRow X Y L).ext^2 +
             1/(0.5*I.m)*1.8*(C.shapeRow (T L) L).ext^2) +
            (1/(0.038*m)*21*(C.meanRow X Y R).ext^2 +
             1/(0.5*m)*21*(C.shapeRow (T R) R).ext^2) := by
        cases l <;> rfl
    obtain ⟨za,zb,zc,zd⟩ := charges_ext h l X Y
    dsimp only [L,R,T,C] at k
    rw [k,(end_ratio h l).1,za,zb,zc,zd]
    exact y

def Accepted (z : Fin 64) : Prop :=
    Certified z ∧ Positive (sample z) ∧ (∀ j, rowTest (sample z) j) ∧ ∀ l, Fees (sample z) l

theorem matrices (h : Sector sectorId e) (r : Means (early e)) (test : Accepted sectorId) :
        Matrices (coords e) true (Board.endCost Endpoint.early e.moving) := by
    obtain ⟨c,d,u,f⟩ := test
    refine ⟨fun X Y v => ⟨_,scaled h c d r u v⟩,?_⟩
    intro _ X Y v
    rw [total_toll h X Y]
    exact add_le_add (toll_bound h c d r v false (f false)) (toll_bound h c d r v true (f true))

theorem all_matrices (test : ∀ z, Accepted z)
        (r : ∀ e, (∀ l, RankBox e l) → Moving e → Means (early e)) :
        ∀ e, (∀ l, RankBox e l) → Moving e →
            Matrices ((earlyGrid e).coordinates (early e)) true
                (Board.endCost Endpoint.early e.moving) := by
    intro e k u
    obtain ⟨z,p⟩ := cover u.shift
    exact matrices (sectorId:=z) ⟨k,u,p⟩ (r e k u) (test z)

end Budget


/- The same mass intervals used for the comparison matrix give sharper
tilt bounds on the three outer links. Use the direct central estimate
from LocationSheets, which retains the common displacement of the cuts. -/
def pairIndex : Fin 8 → Fin 4 := ![3,2,1,0,0,1,2,3]

def units : Fin 4 → ℤ := ![1,3,9,64]

def tiltLimit (p : Fin 4) : ℝ := (units p : ℝ) / 256

def scaleBox (s : Sample) (i : Fin 9) :=
    (actual s i).times (nominal s i).inv

def TiltTest (s : Sample) (j : Fin 8) :=
    let a := scaleBox s (near j)
    let b := scaleBox s (far j)
    let t := (b.times a.inv).diff (Window.point Window.unit)
    pairIndex j ≠ 0 → 0 < a.lo ∧ 256 * t.mag.hi ≤ units (pairIndex j) * 10^18

instance (s : Sample) (j : Fin 8) : Decidable (TiltTest s j) := by
    unfold TiltTest
    infer_instance

def Checked (z : Fin 64) := Accepted z ∧ ∀ j, TiltTest (sample z) j

theorem tilt (test : ∀ z, Checked z) (e : Extended) (h : ∀ l, RankBox e l)
        (v : Moving e) (j : Fin 8) :
        |((early e).link j).t| ≤ tiltLimit (pairIndex j) := by
    by_cases c : pairIndex j = 0
    · refine (LocationSheets.early_ratio e h v j).trans ?_
      change (RateBox.common (pairIndex j)).cap ≤ _
      rw [c]
      norm_num [RateBox.common,tiltLimit,units]
    obtain ⟨z,t⟩ := cover v.shift
    have u : Sector z e := ⟨h,v,t⟩
    have r := (test z).1.1
    have bounds (i) : (scaleBox (sample z) i).Contains
            (((early e).tile i).m / ((early e).tile i).P.m) :=
        (actual_ok u (r i)).div (nominal_ok u (r i)) (masses r i).1
    obtain ⟨p,b⟩ := (test z).2 j c
    have k := (((bounds (far j)).div (bounds (near j)) p).diff Window.one).mag.2
    rw [Link.t,ratio,near_eq,far_eq]
    unfold tiltLimit
    have a := Int.cast_le (R := ℝ) |>.mpr b
    push_cast at a
    linarith only [k,a]

def acceptedData (s : Sample) :=
    Positive s ∧ (∀ j, rowTest s j) ∧ ∀ l, Fees s l

theorem via_table {i : Fin 64} (rows : Fin 9 → Summary)
        (ok : ∀ j, valid i j ∧ summarize i j = rows j)
        (test : acceptedData ⟨i,rows⟩) (bounds : ∀ j, TiltTest ⟨i,rows⟩ j) :
        Checked i := by
    have id : rows = summarize i := funext fun j => (ok j).2.symm
    subst rows
    exact ⟨⟨fun j => (ok j).1,test⟩,bounds⟩

def NominalTest (I : Interval) (a : Summary) :=
    I.Valid ∧ I.massBox = a.nom ∧ I.meanBox = a.mean

def MovingTest (I : Interval) (a : Summary) :=
    I.Valid ∧ (∀ l, I.Safe l) ∧ I.massBox = a.act ∧
    I.rate true = a.left ∧ I.rate false = a.right

instance (I : Interval) (a : Summary) : Decidable (NominalTest I a) := by
    unfold NominalTest
    infer_instance

instance (I : Interval) (a : Summary) : Decidable (MovingTest I a) := by
    unfold MovingTest
    infer_instance

theorem unpack {z : Fin 64} {j : Fin 9} {a : Summary}
        (u : NominalTest (slab z false j) a) (v : MovingTest (slab z true j) a) :
        valid z j ∧ summarize z j = a := by
    obtain ⟨p,b,c⟩ := u
    obtain ⟨h,s,d,f,g⟩ := v
    refine ⟨⟨p,h,s⟩,?_⟩
    rw [summarize]
    rw [b,c,d,f,g]


open Lean Elab Command in
def emitSector (i : ℕ) : CommandElabM Unit := do
    let number := fun x : ℤ => do
        if x < 0 then `(-$(quote x.natAbs)) else `($(quote x.natAbs))
    let interval := fun u : Calibration.Window => do
        `(⟨$(← number u.lo),$(← number u.hi)⟩)
    let mut table : Array Term := #[]
    let mut rows : Array (TSyntax `tactic) := #[]
    for j in [:9] do
        let s := summarize (Fin.ofNat 64 i) (Fin.ofNat 9 j)
        let item ← `(⟨$(← interval s.nom),$(← interval s.mean),$(← interval s.act),
            $(← number s.left),$(← number s.right)⟩)
        table := table.push item
        let n := mkIdent (.mkSimple s!"nominal{i}_{j}")
        let m := mkIdent (.mkSimple s!"moving{i}_{j}")
        elabCommand (← `(theorem $n :
                NominalTest (slab $(quote i) false $(quote j)) $item := by
            decide +kernel))
        elabCommand (← `(theorem $m :
                MovingTest (slab $(quote i) true $(quote j)) $item := by
            decide +kernel))
        rows := rows.push (← `(tactic| exact unpack $n $m))
    let lines := mkIdent (.mkSimple s!"table{i}")
    elabCommand (← `(def $lines : Fin 9 → Summary := ![$table,*]))
    let mut checks : Array (TSyntax `tactic) := #[]
    for k in [:7] do
        let proof := mkIdent (.mkSimple s!"check{i}_{k}")
        elabCommand (← `(theorem $proof : rowTest ⟨$(quote i),$lines⟩ $(quote k) := by
            unfold rowTest
            decide +kernel))
        checks := checks.push (← `(tactic| exact $proof))
    let tag := mkIdent (.mkSimple s!"phase{i}")
    elabCommand (← `(theorem $tag : Checked $(quote i) := by
        refine via_table $lines ?_ ⟨by decide +kernel,?_,by decide +kernel⟩ (by decide +kernel)
        · intro j
          fin_cases j
          $rows:tactic*
        intro k
        fin_cases k
        $checks:tactic*))

end

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Short
