import Discharge.CoreStepsCert.Cases
import Discharge.CoreStepsCert.SourceMesh
import Discharge.CoreStepsCert.GramNominal
import Discharge.CoreStepsCert.ReceiverStrip

/-! Uniform bounds for one observation cell. The panel sums bound both
receiver equations before any division. Each cell contributes to a separate
column for every output subpanel and seam. Packing uses 544 bits per column,
including room to add all 2456 cells without a carry. -/

open MeasureTheory Set
namespace Witsenhausen.Anchor.Discharge.CoreStepsCert
open Parameters Reference CentralNorm Panel CoreShrinkWitness

noncomputable section
set_option maxHeartbeats 1200000

set_option exponentiation.threshold 512
set_option maxRecDepth 2200

namespace Envelope
namespace Numeric

open CoreStart

namespace Score

def index (first : Bool) := if first then 1 else 0

def bend (first : Bool) (y x : ℝ) :=
    let d := x-receiver y
    if first then
        Gram.hermite y 3 x*d^2/2+3*Gram.hermite y 2 x*d+3*Gram.hermite y 1 x
    else
        Gram.hermite y 2 x*d^2/2+2*Gram.hermite y 1 x*d+Gram.hermite y 0 x

theorem density (first : Bool) (y x : ℝ) :
        phi (y-x)*(if first then y-x else 1) = Gram.hermite y (index first) x := by
    cases first <;> simp [index,Gram.hermite,mul_comm]

theorem direct (first : Bool) (y x : ℝ) :
        HasDerivAt (Bayes.scoreAt first y) (Bayes.direct first y x) x := by
    have d := (hasDerivAt_id' x).const_sub (receiver y)
    have e := (hasDerivAt_id' x).const_sub y
    have f := Gram.hermite_deriv y x 0
    cases first
    · apply ((f.mul (d.pow 2)).div_const 2).congr_deriv
      norm_num [Bayes.direct,Gram.hermite]
      ring
    apply ((f.mul ((e.mul (d.pow 2)).sub (d.const_mul 2))).div_const 2).congr_deriv
    norm_num [Bayes.direct,Gram.hermite]
    ring

theorem direct_deriv (first : Bool) (y x : ℝ) :
        HasDerivAt (Bayes.direct first y) (bend first y x) x := by
    have d := (hasDerivAt_id' x).const_sub (receiver y)
    have e := (hasDerivAt_id' x).const_sub y
    have f := Gram.hermite_deriv y x 0
    cases first
    · apply ((f.mul ((e.mul (d.pow 2)).sub (d.const_mul 2))).div_const 2).congr_deriv
      norm_num [bend,Gram.hermite]
      ring
    have h := ((((e.pow 2).sub_const 1).mul (d.pow 2)).sub ((e.const_mul 4).mul d)).add_const 2
    apply ((f.mul h).div_const 2).congr_deriv
    norm_num [bend,Gram.hermite]
    ring

theorem factor_deriv (first : Bool) (y x : ℝ) :
        HasDerivAt (Bayes.factor first y) (Gram.rate y (receiver y) (index first) x) x := by
    have d := (hasDerivAt_id' x).const_sub (receiver y)
    have e := (hasDerivAt_id' x).const_sub y
    have f := Gram.hermite_deriv y x 0
    cases first
    · apply (f.mul d.neg).congr_deriv
      norm_num [index,Gram.rate,Gram.hermite]
      ring
    apply (f.mul ((e.mul d).const_sub 1)).congr_deriv
    norm_num [index,Gram.rate,Gram.hermite]
    ring

def linearError (first : Bool) (y x w : ℝ) :=
    Bayes.scoreAt first y (x+w)-Bayes.scoreAt first y x-Bayes.direct first y x*w

theorem linear_deriv (first : Bool) (y x w : ℝ) :
        HasDerivAt (linearError first y x)
            (Bayes.direct first y (x+w)-Bayes.direct first y x) w := by
    have d := (direct first y (x+w)).comp w ((hasDerivAt_id' w).const_add x)
    simpa only [mul_one,Function.comp_def,linearError,id_eq] using
        (d.sub_const (Bayes.scoreAt first y x)).sub
            ((hasDerivAt_id' w).const_mul (Bayes.direct first y x))

theorem quadratic (first : Bool) (y x w : ℝ) :
        ∃ t ∈ Icc (0:ℝ) 1, linearError first y x w = bend first y (x+w*t)*w^2/2 := by
    let X (t : ℝ) := x+w*t
    let f (t : ℝ) := Bayes.scoreAt first y (X t)+Bayes.direct first y (X t)*(x+w-X t)
    let df (t : ℝ) := bend first y (X t)*w*(x+w-X t)
    have hd (t : ℝ) : HasDerivAt f (df t) t := by
        have p := ((hasDerivAt_id' t).const_mul w).const_add x
        have h₁ := (direct first y (X t)).comp t p
        have h₂ := (direct_deriv first y (X t)).comp t p
        apply (h₁.add (h₂.mul (p.const_sub (x+w)))).congr_deriv
        simp only [df,X,Function.comp_apply]
        ring
    let g (t : ℝ) := (1-t)^2
    have dg (t : ℝ) : HasDerivAt g (-2*(1-t)) t := by
        apply (((hasDerivAt_id' t).const_sub 1).pow 2).congr_deriv
        norm_num
    obtain ⟨t,ht,e⟩ := exists_ratio_hasDerivAt_eq_ratio_slope f df zero_lt_one
        (fun t _ => (hd t).continuousAt.continuousWithinAt) (fun t _ => hd t) g
        (fun t => -2*(1-t)) (fun t _ => (dg t).continuousAt.continuousWithinAt)
        (fun t _ => dg t)
    refine ⟨t,⟨ht.1.le,ht.2.le⟩,?_⟩
    norm_num [f,df,g,X] at e
    apply mul_left_cancel₀ (sub_pos.mpr ht.2).ne'
    unfold linearError
    linear_combination -e / 2

def rest (first : Bool) (y x w d : ℝ) :=
    linearError first y x w -
        (Bayes.factor first y (x+w)-Bayes.factor first y x)*d+
        Gram.hermite y (index first) (x+w)*d^2/2

theorem nonlinear (first : Bool) (y x θ v g : ℝ) :
        Bayes.nonlinear first y x θ v g =
            rest first y x (v-θ-x) (g-θ-receiver y) := by
    unfold Bayes.nonlinear Bayes.delta rest linearError
    dsimp only
    rw [add_sub_cancel,← density]
    ring

structure Curve where
    second : Bound
    factor : Bound
    value : Bound
    slope : Bound

structure Valid (q : Curve) (first : Bool) (y x : ℝ) (E : Bound) : Prop where
    second : ∀ w, Fits w E → Fits (bend first y (x+w)) q.second
    factor : ∀ w, Fits w E → Fits (Gram.rate y (receiver y) (index first) (x+w)) q.factor
    value : ∀ w, Fits w E → Fits (Gram.hermite y (index first) (x+w)) q.value
    slope : ∀ w, Fits w E → Fits (Gram.hermite y (index first+1) (x+w)) q.slope

def Curve.absFee (q : Curve) (E G : Bound) :=
    (q.second*(E*E)).per 2+(q.factor*E)*G+(q.value*(G*G)).per 2

def Curve.secFee (q : Curve) (E F G D : Bound) :=
    (q.second*E)*F+(G*(q.factor*F)+(q.factor*E)*D)+
        (q.value*(G*D)+(G*G*(q.slope*F)).per 2)

variable {q : Curve} {first : Bool} {y x w v d e h : ℝ} {E F G D : Bound}

theorem Valid.factor_change (p : Valid q first y x E) (hw : Fits w E) (hv : Fits v E)
        (hf : Fits (w-v) F h) (hh : 0 ≤ h) :
        Fits (Bayes.factor first y (x+w)-Bayes.factor first y (x+v)) (q.factor*F) h := by
    have hd (t : ℝ) : HasDerivAt (fun a => Bayes.factor first y (x+a))
            (Gram.rate y (receiver y) (index first) (x+t)) t := by
        simpa only [mul_one,Function.comp_def,id_eq] using
            (factor_deriv first y (x+t)).comp t ((hasDerivAt_id' t).const_add x)
    exact Fits.lip (f := fun a => Bayes.factor first y (x+a)) (fun t _ => hd t)
        (fun t ht => p.factor t (Fits.of_abs (abs_le.mpr ht)))
        (abs_le.mp hw.plain) (abs_le.mp hv.plain) hf hh

theorem Valid.factor_offset (p : Valid q first y x E) (hw : Fits w E) :
        Fits (Bayes.factor first y (x+w)-Bayes.factor first y x) (q.factor*E) := by
    simpa using p.factor_change hw (Fits.of_abs (by simpa using E.nonneg : |(0:ℝ)| ≤ E.val))
        (show Fits (w-0) E by simpa using hw) zero_le_one

theorem Valid.absolute (p : Valid q first y x E) (hw : Fits w E) (hd : Fits d G) :
        Fits (rest first y x w d) (q.absFee E G) := by
    obtain ⟨t,ht,eq⟩ := quadratic first y x w
    have small : Fits (w*t) E := by
        apply Fits.of_abs
        rw [abs_mul,abs_of_nonneg ht.1]
        exact (mul_le_of_le_one_right (abs_nonneg _) ht.2).trans hw.plain
    have f := ((p.second _ small).prod (hw.prod hw)).per (by decide : 0 < 2) zero_le_one
    have g := ((p.value _ hw).prod (hd.prod hd)).per (by decide : 0 < 2) zero_le_one
    unfold rest
    rw [eq]
    simpa only [sq,Nat.cast_ofNat] using (f.sub ((p.factor_offset hw).prod hd)).add g

theorem Valid.linear_slope (p : Valid q first y x E) (hw : Fits w E) :
        Fits (Bayes.direct first y (x+w)-Bayes.direct first y x) (q.second*E) := by
    have hd (t : ℝ) : HasDerivAt (fun a => Bayes.direct first y (x+a))
            (bend first y (x+t)) t := by
        simpa only [mul_one,Function.comp_def,id_eq] using
            (direct_deriv first y (x+t)).comp t ((hasDerivAt_id' t).const_add x)
    have e := Fits.lip (m := -E.val) (n := E.val) (fun t _ => hd t)
        (fun t ht => p.second t (Fits.of_abs (abs_le.mpr ht)))
        (abs_le.mp hw.plain) ⟨neg_nonpos.mpr E.nonneg,E.nonneg⟩
        (show Fits (w-0) E by simpa using hw) zero_le_one
    simpa using e

theorem Valid.value_change (p : Valid q first y x E) (hw : Fits w E) (hv : Fits v E)
        (hf : Fits (w-v) F h) (hh : 0 ≤ h) :
        Fits (Gram.hermite y (index first) (x+w)-Gram.hermite y (index first) (x+v))
            (q.slope*F) h := by
    have hd (t : ℝ) : HasDerivAt (fun a => Gram.hermite y (index first) (x+a))
            (Gram.hermite y (index first+1) (x+t)) t := by
        simpa only [mul_one,Function.comp_def,id_eq] using
            (Gram.hermite_deriv y (x+t) (index first)).comp t ((hasDerivAt_id' t).const_add x)
    exact Fits.lip (f := fun a => Gram.hermite y (index first) (x+a))
        (fun t _ => hd t)
        (fun t ht => p.slope t (Fits.of_abs (abs_le.mpr ht)))
        (abs_le.mp hw.plain) (abs_le.mp hv.plain) hf hh

theorem Valid.secant (p : Valid q first y x E) (hw : Fits w E) (hv : Fits v E)
        (hd : Fits d G) (he : Fits e G) (hf : Fits (w-v) F h)
        (hh : 0 ≤ h) (hr : Fits (d-e) D h) :
        Fits (rest first y x w d-rest first y x v e) (q.secFee E F G D) h := by
    have dl := Fits.lip (fun t _ => linear_deriv first y x t)
        (fun _ ht => p.linear_slope (Fits.of_abs (abs_le.mpr ht)))
        (abs_le.mp hw.plain) (abs_le.mp hv.plain) hf hh
    have dc := (hd.mul (p.factor_change hw hv hf hh) hh).add
        ((p.factor_offset hv).mul hr hh)
    have dm : Fits ((d+e)/2) G := by
        apply Fits.of_abs
        rw [abs_div,abs_of_pos (by norm_num : (0:ℝ)<2)]
        linarith only [hd.plain,he.plain,abs_add_le d e]
    have ds := (p.value _ hv).mul (dm.mul hr hh) hh
    have dp := ((hd.prod hd).mul (p.value_change hw hv hf hh) hh).per (by decide : 0 < 2) hh
    norm_num only [Nat.cast_ofNat] at dp
    have q := (dl.sub dc).add (ds.add dp)
    refine Fits.of_le q ?_
    unfold rest
    exact le_of_eq (congrArg abs (by ring))

def Curve.fee (q : Curve) (two : Bool) (E F G D : Bound) :=
    if two then q.secFee E F G D else q.absFee E G

theorem Valid.bound (p : Valid q first y x E) (hw : Fits w E) (hv : Fits v E)
        (hd : Fits d G) (he : Fits e G) {two : Bool}
        (hf : Fits (diff two w v) F h) (hh : 0 ≤ h) (hr : Fits (diff two d e) D h)
        (h1 : ¬two = true → h = 1) :
        Fits (diff two (rest first y x w d) (rest first y x v e)) (q.fee two E F G D) h := by
    cases two
    · rw [h1 (by decide)]
      exact p.absolute hw hd
    exact p.secant hw hv hd he hf hh hr

end Score

namespace Bound

def floorDiv (a : Bound) (k : ℕ) : Bound := ⟨a.n/k⟩

theorem val_floorDiv (a : Bound) (k : ℕ) :
        (a.floorDiv k).val ≤ a.val/k := by
    by_cases h : k = 0
    · simp [h,floorDiv,val]
    have hh : 0 < (k:ℝ) := by exact_mod_cast Nat.pos_of_ne_zero h
    rw [le_div_iff₀ hh,val,val,div_mul_eq_mul_div]
    apply div_le_div_of_nonneg_right _ scale_real.le
    exact_mod_cast Nat.div_mul_le_self a.n k

def squareUp (a : Bound) : ℕ → Bound
  | 0 => a
  | n+1 => let b := squareUp a n; b*b

def squareDown (a : Bound) : ℕ → Bound
  | 0 => a
  | n+1 => let b := squareDown a n; down b b

theorem upper_square {a : Bound} {z : ℝ} (h : Real.exp (-z) ≤ a.val) (m : ℕ) :
        Real.exp (-(z*2^m)) ≤ (a.squareUp m).val := by
    induction m with
    | zero => simpa [squareUp] using h
    | succ n ih =>
        rw [pow_succ,← mul_assoc,mul_two,neg_add,Real.exp_add,squareUp]
        exact (mul_le_mul ih ih (Real.exp_pos _).le (nonneg _)).trans (mul_val ..)

theorem lower_square {a : Bound} {z : ℝ} (h : a.val ≤ Real.exp (-z)) (m : ℕ) :
        (a.squareDown m).val ≤ Real.exp (-(z*2^m)) := by
    induction m with
    | zero => simpa [squareDown] using h
    | succ n ih =>
        rw [pow_succ,← mul_assoc,mul_two,neg_add,Real.exp_add,squareDown]
        exact (val_down ..).trans (mul_le_mul ih ih (nonneg _) (Real.exp_pos _).le)

def expUpper (a : Bound) (m : ℕ) :=
    (div 1 (1+a.floorDiv (2^m))).squareUp m

def expLower (a : Bound) (m : ℕ) :=
    (1-a.per (2^m)).squareDown m

theorem exp_up {a : Bound} {x : ℝ} (hx : a.val ≤ x) (m : ℕ) :
        Real.exp (-x) ≤ (a.expUpper m).val := by
    have hn : 0 < (1+a.floorDiv (2^m)).n := by
        change 0 < 1*scale+(a.floorDiv (2^m)).n
        exact Nat.add_pos_left (by simpa using scale_pos) _
    have k := (val_floorDiv a (2^m)).trans
        (div_le_div_of_nonneg_right hx (Nat.cast_nonneg _))
    push_cast at k
    have e : Real.exp (-(x/2^m)) ≤ (div 1 (1+a.floorDiv (2^m))).val := by
        refine le_trans ?_ (div_val _ _ hn)
        rw [val_one,one_div,Real.exp_neg]
        rw [← one_div,← one_div]
        apply one_div_le_one_div_of_le (pos hn)
        rw [val_add,val_one]
        linarith only [k,Real.add_one_le_exp (x/2^m)]
    simpa [expUpper] using upper_square e m

theorem exp_dn {a : Bound} {x : ℝ} (hx : x ≤ a.val) (m : ℕ) :
        (a.expLower m).val ≤ Real.exp (-x) := by
    have k := (div_le_div_of_nonneg_right hx (Nat.cast_nonneg (2^m))).trans
        (per_val a (by positivity : 0 < 2^m))
    push_cast at k
    have e : (1-a.per (2^m)).val ≤ Real.exp (-(x/2^m)) := by
        rw [val_sub,val_one]
        exact max_le (by linarith only [k,Real.add_one_le_exp (-(x/2^m))]) (Real.exp_pos _).le
    simpa [expLower] using lower_square e m

def upperPhi (a : Bound) :=
    ofRatio 398942281 (10^9)*(((a.down a).floorDiv 2).expUpper 36)

def lowerPhi (a : Bound) :=
    (lowRatio 39894228 (10^8)).down (((a*a).per 2).expLower 36)

theorem phi_up {x : ℝ} {a : Bound} (hx : a.val ≤ |x|) :
        phi x ≤ a.upperPhi.val := by
    rw [phi_exp]
    refine le_trans ?_ (mul_val ..)
    have h₀ : phi 0 ≤ (ofRatio 398942281 (10^9)).val :=
        le_trans (by norm_num; linarith only [phi_zero_lt])
            (ratio_high 398942281 (by decide : 0 < 10^9))
    refine mul_le_mul h₀ (exp_up ?_ 36) (Real.exp_pos _).le (nonneg _)
    apply (val_floorDiv (a.down a) 2).trans
    norm_num only [Nat.cast_ofNat]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    rw [← sq_abs,sq]
    exact (val_down ..).trans (mul_le_mul hx hx a.nonneg (abs_nonneg _))

theorem phi_dn {x : ℝ} {a : Bound} (hx : Fits x a) :
        a.lowerPhi.val ≤ phi x := by
    rw [phi_exp]
    refine (val_down ..).trans ?_
    have h₀ : (lowRatio 39894228 (10^8)).val ≤ phi 0 :=
        (ratio_low 39894228 (by decide : 0 < 10^8)).trans (by norm_num; linarith only [phi_zero_gt])
    refine mul_le_mul h₀ (exp_dn ?_ 36) (nonneg _) (phi_pos _).le
    have r := (a*a).per_val (by decide : 0 < 2)
    norm_num only [Nat.cast_ofNat] at r
    apply le_trans _ r
    apply div_le_div_of_nonneg_right _ (by norm_num)
    rw [← sq_abs,sq]
    exact (mul_le_mul hx.plain hx.plain (abs_nonneg _) a.nonneg).trans (mul_val ..)

end Bound

/-- Signed endpoints in the same units as the nonnegative bounds. -/
structure Span where
    lo : ℤ
    hi : ℤ

namespace Span

def cast (n : ℤ) := (n:ℝ)/Bound.scale
def Holds (w : Span) (x : ℝ) := cast w.lo ≤ x ∧ x ≤ cast w.hi

def around (m : ℤ) (r : Bound) : Span := ⟨m-r.n,m+r.n⟩
def pad (w : Span) (r : Bound) : Span := ⟨w.lo-r.n,w.hi+r.n⟩
def hull (w v : Span) : Span := ⟨min w.lo v.lo,max w.hi v.hi⟩
def swap (w : Span) : Span := ⟨-w.hi,-w.lo⟩
def reflect (w : Span) (l : Bool) := if l then w.swap else w
def sub (w v : Span) : Span := ⟨w.lo-v.hi,w.hi-v.lo⟩
def shift (w : Span) (d : ℤ) : Span := ⟨w.lo+d*Bound.scale,w.hi+d*Bound.scale⟩
def floor (w : Span) : Bound := ⟨max w.lo.toNat (-w.hi).toNat⟩
def height (w : Span) : Bound := ⟨max w.hi.toNat (-w.lo).toNat⟩

def lowerMul (i : ℤ) (a b : Bound) : ℤ :=
    if 0 ≤ i then (Bound.down ⟨i.toNat⟩ a).n
    else -((Bound.mk i.natAbs*b).n : ℤ)

def mulPos (w : Span) (a b : Bound) : Span :=
    ⟨lowerMul w.lo a b,-lowerMul (-w.hi) a b⟩

@[simp] theorem nat (n : ℕ) : cast (n:ℤ) = (n:ℝ)/Bound.scale := by simp [cast]
@[simp] theorem neg (n : ℤ) : cast (-n) = -cast n := by simp [cast,neg_div]
@[simp] theorem add (m n : ℤ) : cast (m+n) = cast m+cast n := by simp [cast,add_div]
@[simp] theorem minus (m n : ℤ) : cast (m-n) = cast m-cast n := by simp [cast,sub_div]

theorem le {m n : ℤ} (h : m ≤ n) : cast m ≤ cast n :=
    div_le_div_of_nonneg_right (Int.cast_le.mpr h) Bound.scale_real.le

theorem nonnegative {m : ℤ} (h : 0 ≤ m) : 0 ≤ cast m :=
    div_nonneg (by exact_mod_cast h) Bound.scale_real.le

theorem clip (m : ℤ) : ((m.toNat:ℕ):ℝ)/Bound.scale = max (cast m) 0 := by
    by_cases h : 0 ≤ m
    · rw [max_eq_left (nonnegative h),cast,← Int.cast_natCast (R := ℝ) m.toNat,
          Int.toNat_of_nonneg h]
    rw [Int.toNat_of_nonpos (not_le.mp h).le,max_eq_right]
    · simp
    exact div_nonpos_of_nonpos_of_nonneg (by exact_mod_cast (not_le.mp h).le) Bound.scale_real.le

theorem lowerMul_le {i : ℤ} {a b : Bound} {x : ℝ} (hx : a.val ≤ x) (hy : x ≤ b.val) :
        cast (lowerMul i a b) ≤ cast i*x := by
    by_cases h : 0 ≤ i
    · rw [lowerMul,if_pos h]
      have e : (Bound.mk i.toNat).val = cast i := by
          exact (clip i).trans (max_eq_left (nonnegative h))
      rw [nat]
      exact (Bound.val_down ⟨i.toNat⟩ a).trans
          (mul_le_mul e.le hx a.nonneg (nonnegative h))
    have h' : (Bound.mk i.natAbs).val = -cast i := by
        rw [← neg,Bound.val]
        rw [← Int.cast_natCast (R := ℝ) i.natAbs,Int.natCast_natAbs,abs_of_neg (not_le.mp h)]
        rfl
    rw [lowerMul,if_neg h,neg,nat]
    have d := (mul_le_mul_of_nonneg_left hy (Bound.mk i.natAbs).nonneg)
    have k := d.trans (Bound.mul_val _ b)
    rw [h',neg_mul] at k
    exact neg_le.mp k

@[simp] theorem val_floor (w : Span) :
        w.floor.val = max (max (cast w.lo) 0) (max (-cast w.hi) 0) := by
    change (max (Bound.mk w.lo.toNat) (Bound.mk (-w.hi).toNat)).val = _
    rw [Bound.val_max]
    simp only [Bound.val,clip,neg]

@[simp] theorem val_height (w : Span) :
        w.height.val = max (max (cast w.hi) 0) (max (-cast w.lo) 0) := by
    change (max (Bound.mk w.hi.toNat) (Bound.mk (-w.lo).toNat)).val = _
    rw [Bound.val_max]
    simp only [Bound.val,clip,neg]

variable {w v : Span} {x y : ℝ} {a b : Bound}

theorem Holds.lower (h : w.Holds x) : w.floor.val ≤ |x| := by
    rw [val_floor]
    exact max_le (max_le (h.1.trans (le_abs_self _)) (abs_nonneg _))
        (max_le ((neg_le_neg h.2).trans (neg_le_abs _)) (abs_nonneg _))

theorem Holds.upper (h : w.Holds x) : Fits x w.height := by
    apply Fits.of_abs
    rw [val_height,abs_le]
    exact ⟨by linarith only [h.1,le_max_left (-cast w.lo) 0,
                le_max_right (max (cast w.hi) 0) (max (-cast w.lo) 0)],
        le_max_of_le_left (le_max_of_le_left h.2)⟩

theorem encloses {m : ℤ} (h : Fits (x-(m:ℝ)/Bound.scale) a) : (around m a).Holds x := by
    have d := abs_le.mp h.plain
    simp only [Holds,around,add,minus,nat]
    unfold cast
    unfold Bound.val at d
    constructor <;> linarith only [d.1,d.2]

theorem Holds.pad (h : w.Holds x) (k : Fits y a) : (w.pad a).Holds (x+y) := by
    have e := abs_le.mp k.plain
    simp only [Holds,Span.pad,minus,nat,add]
    unfold Bound.val at e
    constructor <;> linarith only [h.1,h.2,e.1,e.2]

theorem Holds.sub (h : w.Holds x) (k : v.Holds y) : (w.sub v).Holds (x-y) := by
    simp only [Holds,Span.sub,minus]
    exact ⟨sub_le_sub h.1 k.2,sub_le_sub h.2 k.1⟩

theorem Holds.swap (h : w.Holds x) : w.swap.Holds (-x) := by
    simp only [Holds,Span.swap,neg]
    exact ⟨neg_le_neg h.2,neg_le_neg h.1⟩

theorem Holds.reflect (h : w.Holds x) (l : Bool) : (w.reflect l).Holds (orient l x) := by
    cases l
    · exact h
    exact h.swap

theorem Holds.hull (h : w.Holds x) (k : v.Holds y) {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) :
        (w.hull v).Holds (x+(y-x)*t) := by
    let S := Icc (cast (min w.lo v.lo)) (cast (max w.hi v.hi))
    have hx : x ∈ S := ⟨(le (min_le_left _ _)).trans h.1,h.2.trans (le (le_max_left _ _))⟩
    have hy : y ∈ S := ⟨(le (min_le_right _ _)).trans k.1,k.2.trans (le (le_max_right _ _))⟩
    have r := (convex_Icc (𝕜 := ℝ) (cast (min w.lo v.lo)) (cast (max w.hi v.hi)))
        hx hy (sub_nonneg.mpr ht.2) ht.1 (sub_add_cancel 1 t)
    rw [smul_eq_mul,smul_eq_mul,show (1-t)*x+t*y = x+(y-x)*t by ring] at r
    exact r

theorem Holds.shift (h : w.Holds x) (d : ℤ) : (w.shift d).Holds (x+d) := by
    have e : cast (d*Bound.scale) = d := by
        simp [cast,Bound.scale_real.ne']
    simp only [Holds,Span.shift,add,e]
    exact ⟨add_le_add h.1 le_rfl,add_le_add h.2 le_rfl⟩

theorem Holds.mul (h : w.Holds x) (ha : a.val ≤ y) (hb : y ≤ b.val) :
        (w.mulPos a b).Holds (x*y) := by
    have hy := a.nonneg.trans ha
    simp only [Holds,mulPos,neg]
    refine ⟨(lowerMul_le ha hb).trans (mul_le_mul_of_nonneg_right h.1 hy),?_⟩
    have e := (lowerMul_le (i := -w.hi) ha hb).trans
        (mul_le_mul_of_nonneg_right h.swap.1 hy)
    rw [neg_mul] at e
    exact le_neg.mpr e

end Span

namespace Span

def square (w : Span) : Span :=
    ⟨(w.floor.down w.floor).n,(w.height*w.height).n⟩

theorem Holds.square {w : Span} {x : ℝ} (h : w.Holds x) : w.square.Holds (x^2) := by
    rw [← sq_abs,sq]
    simp only [Span.square,Holds,nat]
    exact ⟨(Bound.val_down ..).trans (mul_le_mul h.lower h.lower w.floor.nonneg (abs_nonneg _)),
        (mul_le_mul h.upper.plain h.upper.plain (abs_nonneg _) w.height.nonneg).trans
            (Bound.mul_val ..)⟩

def evalStep (z w : Span) (a : ℤ) :=
    (w.mulPos (z.floor.down z.floor) (z.height*z.height)).shift a

theorem Holds.eval {z w : Span} {x y : ℝ} (h : z.Holds x) (g : w.Holds y) (n : ℤ) :
        (z.evalStep w n).Holds (y*x^2+n) := by
    apply Holds.shift
    refine g.mul (a := z.floor.down z.floor) (b := z.height*z.height) ?_ ?_
    · simpa only [cast,Int.cast_natCast,Span.square] using h.square.1
    simpa only [cast,Int.cast_natCast,Span.square] using h.square.2

def p0 (z : Span) := z.floor.upperPhi
def p1 (z : Span) := z.height*z.p0
def p2 (z : Span) := (z.square.shift (-1)).height*z.p0
def p3 (z : Span) := ((z.square.shift (-3)).height*z.height)*z.p0

def p8 (z : Span) :=
    let f := z.square.shift (-28)
    let g := z.evalStep f 210
    let h := z.evalStep g (-420)
    (z.evalStep h 105).height*z.p0

def p9 (z : Span) :=
    let f := z.square.shift (-36)
    let g := z.evalStep f 378
    let h := z.evalStep g (-1260)
    ((z.evalStep h 945).height*z.height)*z.p0

namespace Holds

variable {z : Span} {y x : ℝ}

theorem p0 (h : z.Holds (y-x)) : Fits (Gram.hermite y 0 x) z.p0 :=
    Fits.of_pos (phi_pos _).le (Bound.phi_up h.lower)

theorem p1 (h : z.Holds (y-x)) : Fits (Gram.hermite y 1 x) z.p1 :=
    h.upper.prod h.p0

theorem p2 (h : z.Holds (y-x)) : Fits (Gram.hermite y 2 x) z.p2 := by
    refine Fits.of_le (((h.square.shift (-1)).upper).prod h.p0) ?_
    apply le_of_eq
    congr 1
    norm_num [Gram.hermite]
    ring

theorem p3 (h : z.Holds (y-x)) : Fits (Gram.hermite y 3 x) z.p3 := by
    refine Fits.of_le ((((h.square.shift (-3)).upper).prod h.upper).prod h.p0) ?_
    apply le_of_eq
    congr 1
    norm_num [Gram.hermite]
    ring

theorem p8 (h : z.Holds (y-x)) : Fits (Gram.hermite y 8 x) z.p8 := by
    have r := h.eval (h.eval (h.eval (h.square.shift (-28)) 210) (-420)) 105
    refine Fits.of_le (r.upper.prod h.p0) ?_
    apply le_of_eq
    congr 1
    norm_num [Gram.hermite]
    generalize y-x = d
    ring

theorem p9 (h : z.Holds (y-x)) : Fits (Gram.hermite y 9 x) z.p9 := by
    have r := h.eval (h.eval (h.eval (h.square.shift (-36)) 378) (-1260)) 945
    refine Fits.of_le ((r.upper.prod h.upper).prod h.p0) ?_
    apply le_of_eq
    congr 1
    norm_num [Gram.hermite]
    generalize y-x = d
    ring

end Holds

def f0 (z : Span) (k : Bound) := k*z.p0
def f1 (z : Span) (k : Bound) := z.p0+k*z.p1
def f2 (z : Span) (k : Bound) := Bound.times 2 z.p1+k*z.p2
def f9 (z : Span) (k : Bound) := Bound.times 9 z.p8+k*z.p9

def b2 (z : Span) (k : Bound) :=
    (z.p2*(k*k)).per 2+Bound.times 2 (z.p1*k)+z.p0
def b3 (z : Span) (k : Bound) :=
    (z.p3*(k*k)).per 2+Bound.times 3 (z.p2*k)+Bound.times 3 z.p1

def curve (z : Span) (k : Bound) (first : Bool) : Score.Curve :=
    if first then ⟨z.b3 k,z.f2 k,z.p1,z.p2⟩ else ⟨z.b2 k,z.f1 k,z.p0,z.p1⟩

namespace Holds

variable {z : Span} {y x g : ℝ} {k : Bound}

theorem f0 (h : z.Holds (y-x)) (hk : Fits (x-receiver y) k) :
        Fits (Bayes.factor false y x) (z.f0 k) := by
    rw [show Bayes.factor false y x = (x-receiver y)*Gram.hermite y 0 x by
        simp [Bayes.factor,Gram.hermite]; ring]
    exact hk.prod h.p0

theorem f1 (h : z.Holds (y-x)) (hk : Fits (x-g) k) : Fits (Gram.rate y g 0 x) (z.f1 k) := by
    simpa only [Gram.rate,Nat.cast_zero,zero_add,one_mul] using h.p0.add (hk.prod h.p1)

theorem f2 (h : z.Holds (y-x)) (hk : Fits (x-g) k) : Fits (Gram.rate y g 1 x) (z.f2 k) := by
    convert (h.p1.scale 2).add (hk.prod h.p2) using 1
    norm_num [Gram.rate]

theorem f9 (h : z.Holds (y-x)) (hk : Fits (x-g) k) : Fits (Gram.rate y g 8 x) (z.f9 k) := by
    convert (h.p8.scale 9).add (hk.prod h.p9) using 1
    norm_num [Gram.rate]

theorem b2 (h : z.Holds (y-x)) (hk : Fits (x-receiver y) k) :
        Fits (Score.bend false y x) (z.b2 k) := by
    have q := (h.p2.prod (hk.prod hk)).per (by decide : 0 < 2) zero_le_one
    convert (q.add ((h.p1.prod hk).scale 2)).add h.p0 using 1
    norm_num [Score.bend]
    ring

theorem b3 (h : z.Holds (y-x)) (hk : Fits (x-receiver y) k) :
        Fits (Score.bend true y x) (z.b3 k) := by
    have q := (h.p3.prod (hk.prod hk)).per (by decide : 0 < 2) zero_le_one
    convert (q.add ((h.p2.prod hk).scale 3)).add (h.p1.scale 3) using 1
    norm_num [Score.bend]
    ring

end Holds

end Span

namespace SourceMesh

def Pane.view (p : Pane) := Span.around p.center p.radius

theorem Pane.Holds.view {p : Pane} {x : ℝ} (h : p.Holds x) : p.view.Holds x :=
    Span.encloses h

end SourceMesh

/-- Joint interval for an observation and its nominal posterior mean. -/
structure Sample where
    y : Span
    g : Span
    floor : Bound

namespace Sample

def atCell (i : ℕ) : Sample :=
    let r := reading i
    let tickZ := fun j => ((tick j * 2^505 : ℕ) : ℤ)
    ⟨⟨tickZ i,tickZ (i+1)⟩,⟨r.low.n,r.high.n⟩,r.floor⟩

def reflect (s : Sample) (l : Bool) : Sample := ⟨s.y.reflect l,s.g.reflect l,s.floor⟩

structure Holds (s : Sample) (y : ℝ) : Prop where
    obs : s.y.Holds y
    g : s.g.Holds (receiver y)
    den : s.floor.val ≤ fixedTotal false y

variable {q : Sample} {y x : ℝ} {w : Span}

theorem valid (i : ℕ) (hi : i < 2456) (hy : y ∈ Icc (knot i) (knot (i+1))) :
        (atCell i).Holds y := by
    obtain ⟨hg,hp⟩ := reading_valid i hi y hy
    have eq (j : ℕ) : Span.cast (tick j * (2:ℤ)^505) = knot j := by
        norm_num [Span.cast,Bound.scale,knot]
        ring
    refine ⟨?_,?_,hp⟩
    · simp only [atCell,Span.Holds,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,eq]
      exact hy
    simpa only [atCell,Span.Holds,Span.nat,Bound.val] using hg

theorem Holds.reflect (p : q.Holds y) (l : Bool) : (q.reflect l).Holds (orient l y) := by
    have e : orient l (receiver y) = receiver (orient l y) := by
        simpa [show orient l (orient l y) = y by cases l <;> simp [orient]] using
            Bayes.reflect l (orient l y)
    refine ⟨p.obs.reflect l,?_,?_⟩
    · rw [← e]
      exact p.g.reflect l
    change q.floor.val ≤ _
    cases l
    · exact p.den
    simp only [orient,if_true,Bayes.total_neg,Bool.false_eq_true,if_false,one_mul]
    exact p.den

def profile (q : Sample) (w : Span) (e : Bound) (first : Bool) :=
    let u := w.pad e
    (q.y.sub u).curve (u.sub q.g).height first

theorem Holds.profile (h : q.Holds y) (hx : w.Holds x) (e : Bound) (first : Bool) :
        Score.Valid (q.profile w e first) first y x e := by
    have z {t : ℝ} (ht : Fits t e) := h.obs.sub (hx.pad ht)
    have k {t : ℝ} (ht : Fits t e) := ((hx.pad ht).sub h.g).upper
    cases first
    · exact ⟨fun _ ht => (z ht).b2 (k ht),fun _ ht => (z ht).f1 (k ht),
          fun _ ht => (z ht).p0,fun _ ht => (z ht).p1⟩
    exact ⟨fun _ ht => (z ht).b3 (k ht),fun _ ht => (z ht).f2 (k ht),
        fun _ ht => (z ht).p1,fun _ ht => (z ht).p2⟩

def zero (q : Sample) (w : Span) := (q.y.sub w).f0 (w.sub q.g).height
def first (q : Sample) (w : Span) := (q.y.sub w).f1 (w.sub q.g).height

theorem Holds.zero (h : q.Holds y) (hx : w.Holds x) :
        Fits (Bayes.factor false y x) (q.zero w) :=
    (h.obs.sub hx).f0 (hx.sub h.g).upper

theorem Holds.first (h : q.Holds y) (hx : w.Holds x) :
        Fits (Bayes.factor true y x) (q.first w) := by
    refine Fits.of_le ((h.obs.sub hx).f1 (hx.sub h.g).upper) ?_
    apply le_of_eq
    congr 1
    norm_num [Bayes.factor,Gram.rate,Gram.hermite]
    ring

def eighth (z : Bound) :=
    let u := z*z
    let v := u*u
    v*v

theorem fit_eighth {z : Bound} (h : Fits x z) : Fits (x^8) (eighth z) := by
    have a := h.prod h
    have b := a.prod a
    exact (b.prod b).of_le (le_of_eq (congrArg abs (by ring)))

def truncation (q : Sample) (w c : Span) : Bound :=
    let h := c.hull w
    let coeff := (q.y.sub h).f9 (h.sub q.g).height
    (eighth (w.sub c).height*coeff).per 40320

theorem Holds.truncation (h : q.Holds y) (l : Bool) (i : Index) (r : Bool) (z : ℝ)
        (hw : w.Holds (signal i 0 (coord i r z))) :
        Fits (Gram.exactValue y l (.face i r z)-Gram.approx y l (.face i r z))
            ((q.reflect l).truncation w (SourceMesh.origin i).view) := by
    obtain ⟨X,⟨t,ht,rfl⟩,he⟩ := Gram.exact_remainder y l i r z
    have hc := (SourceMesh.origin_ok i).view
    have hx := hc.hull hw ht
    have m := h.reflect l
    have u := (m.obs.sub hx).f9 (hx.sub m.g).upper
    have f := (fit_eighth (hw.sub hc).upper).prod u
    have a := f.per (by decide : 0 < 40320) zero_le_one
    rw [he]
    refine a.of_le ?_
    simp only [Gram.oriented,abs_div,abs_mul,orient_abs,Nat.cast_ofNat,le_refl]

def band (q : Sample) (i : Index) (r : Bool) (j : ℕ) : Band :=
    let p := SourceMesh.pane i r j
    let w := p.view
    let z := q.y.sub w
    let k := (w.sub q.g).height
    ⟨⟨p.source,z.height,k,z.p0⟩,z.f1 k,q.truncation w (SourceMesh.origin i).view⟩

theorem Holds.band (h : q.Holds y) (l : Bool) (i : Index) (r : Bool) (j : ℕ)
        (hj : j < SourceMesh.count i) {z : ℝ}
        (hz : z ∈ Icc (SourceMesh.knotZ i j) (SourceMesh.knotZ i (j+1))) (p : Radii)
        (hs : (track p i r).safe ((q.reflect l).band i r j).size = true) :
        ((q.reflect l).band i r j).Valid p y l i r z := by
    obtain ⟨e,hx⟩ := (SourceMesh.pane_ok i r j hj).1 z hz
    have hu := SourceMesh.Pane.Holds.view e
    have m := h.reflect l
    have hy := m.obs.sub hu
    have hk := hu.sub m.g
    refine ⟨⟨hx,?_,?_,?_⟩,hs,?_,h.truncation l i r z hu⟩
    · refine hy.upper.of_le ?_
      rw [← orient_abs l (y-action l i r z),← orient_sub]
      simp [action,show ∀ x : ℝ, orient l (orient l x) = x by cases l <;> simp [orient]]
    · refine hk.upper.of_le ?_
      rw [← orient_abs l (action l i r z-receiver y),← orient_sub]
      have r := Bayes.reflect l (orient l y)
      simp only [show orient l (orient l y) = y by cases l <;> simp [orient]] at r
      simp only [r,action,show ∀ x : ℝ, orient l (orient l x) = x by cases l <;> simp [orient],
          le_refl]
    · refine hy.p0.of_le ?_
      rw [Gram.hermite]
      cases l <;> simp only [action,orient,Bool.false_eq_true,if_false,if_true,le_refl]
      rw [show -y-signal i 0 (coord i r z) = -(y- -signal i 0 (coord i r z)) by ring,phi_even]
    rw [Gram.exactValue,← Gram.oriented_zero,Gram.oriented]
    rw [Fits,orient_abs]
    exact hy.f1 hk.upper

end Sample

namespace Span

def lower (w : Span) : Bound := ⟨w.lo.toNat⟩
def upper (w : Span) : Bound := ⟨w.hi.toNat⟩
def top (w u : Span) : Span := ⟨max w.lo u.lo,max w.hi u.hi⟩

theorem Holds.positive {w : Span} {x : ℝ} (h : w.Holds x) :
        w.lower.val ≤ max x 0 ∧ max x 0 ≤ w.upper.val := by
    simp only [Span.lower,Span.upper,Bound.val,clip]
    exact ⟨max_le_max h.1 le_rfl,max_le_max h.2 le_rfl⟩

theorem Holds.top {w u : Span} {x y : ℝ} (h : w.Holds x) (k : u.Holds y) :
        (w.top u).Holds (max x y) := by
    constructor
    · change cast (max w.lo u.lo) ≤ _
      rcases le_total w.lo u.lo with a|a
      · rw [max_eq_right a]; exact le_max_of_le_right k.1
      rw [max_eq_left a]; exact le_max_of_le_left h.1
    exact max_le (h.2.trans (le (le_max_left _ _))) (k.2.trans (le (le_max_right _ _)))

def ratio (n m : ℕ) : Span := ⟨(Bound.lowRatio n m).n,(Bound.ofRatio n m).n⟩

theorem contains_ratio (n : ℕ) {m : ℕ} (hm : 0 < m) :
        (ratio n m).Holds ((n:ℝ)/m) := by
    simp only [ratio,Holds,nat]
    exact ⟨Bound.ratio_low n hm,Bound.ratio_high n hm⟩

end Span

namespace Sample

def ray (q : Sample) (p : Radii) : RayBox :=
    let y := q.y.pad p.phase
    let anchor := Span.ratio 4444 100
    let bound := anchor.sub y
    let endDist := max bound.height ((Span.ratio 4481 100).sub y).height
    ⟨bound.lower.upperPhi,endDist.lowerPhi,bound.upper,
        ((anchor.top y).sub q.g).height+p.phase⟩

def rays (q : Sample) (p : Radii) : Rays := fun l => (q.reflect l).ray p

theorem Holds.rays {q : Sample} {o : ℝ} (h : q.Holds o) (p : Radii) :
        (q.rays p).Valid p o := by
    intro l
    have hc : (Span.ratio 4444 100).Holds 44.44 := by
        convert Span.contains_ratio 4444 (by decide : 0 < 100) using 1
        norm_num
    have he : (Span.ratio 4481 100).Holds 44.81 := by
        convert Span.contains_ratio 4481 (by decide : 0 < 100) using 1
        norm_num
    have hb {y : ℝ} (hy : y ∈ RayBox.domain p o l) :
            ((q.reflect l).y.pad p.phase).Holds y := by
        have f : Fits (y-orient l o) p.phase :=
            Fits.of_abs (abs_le.mpr ⟨by linarith only [hy.1],by linarith only [hy.2]⟩)
        simpa using ((h.reflect l).obs.pad f)
    have g (y : ℝ) : gap y = max (44.44-y) 0 := by
        rw [gap,edge,← max_sub_sub_right,sub_self]
    constructor
    · intro y hy
      apply Bound.phi_up
      rw [abs_of_nonneg (gap_nonneg y),g]
      exact (hc.sub (hb hy)).positive.1
    · intro y hy
      apply Bound.phi_dn
      apply Fits.of_abs
      rw [abs_of_nonneg (le_max_of_le_left (abs_nonneg _))]
      change max |y-44.44| |y-44.81| ≤ (max _ _ : Bound).val
      rw [Bound.val_max,abs_sub_comm y 44.44,abs_sub_comm y 44.81]
      exact max_le_max (hc.sub (hb hy)).upper.plain (he.sub (hb hy)).upper.plain
    · intro y hy
      rw [g]
      exact (hc.sub (hb hy)).positive.2
    intro y hy
    have hg := h.g.reflect l
    exact (add_le_add ((hc.top (hb hy)).sub hg).upper.plain le_rfl).trans
        (Bound.val_add _ _).symm.le

end Sample

open SourceMesh

structure Bin where
    ok : Bool
    report : Report

namespace Bin

def join (a b : Bin) := Bin.mk (a.ok && b.ok) (a.report.add b.report)

def pair (f : Bool → Bin) := (f true).join (f false)

def gather : {n : ℕ} → (Fin n → Bin) → Bin
  | 0, _ => ⟨true,Report.nil⟩
  | _+1, f => (f 0).join (gather (fun i => f i.succ))

theorem pair_ok {f : Bool → Bin} (h : (pair f).ok = true) (i : Bool) : (f i).ok = true := by
    have e := Bool.and_eq_true_iff.mp h
    cases i
    · exact e.2
    exact e.1

theorem ok_at {n : ℕ} {f : Fin n → Bin} (h : (gather f).ok = true) (i : Fin n) :
        (f i).ok = true := by
    induction n with
    | zero => exact Fin.elim0 i
    | succ n ih =>
        rw [gather] at h
        have e := Bool.and_eq_true_iff.mp h
        induction i using Fin.cases
        · exact e.1
        exact ih e.2 _

theorem pair_le {w : Price} {f : Bool → Bin} {g : Bool → ℝ}
        (h : ∀ i, g i ≤ w.eval (f i).report) :
        ∑ i, g i ≤ w.eval (pair f).report := by
    rw [Fintype.sum_bool]
    exact (add_le_add (h true) (h false)).trans (w.join ..)

theorem gather_le {n : ℕ} {w : Price} {f : Fin n → Bin} {g : Fin n → ℝ}
        (h : ∀ i, g i ≤ w.eval (f i).report) :
        ∑ i, g i ≤ w.eval (gather f).report := by
    induction n with
    | zero => simpa using w.positive (gather f).report
    | succ n ih =>
        rw [Fin.sum_univ_succ,gather]
        have e := ih (f := fun i => f i.succ) (g := fun i => g i.succ) (fun i => h i.succ)
        exact (add_le_add (h 0) e).trans (w.join ..)

end Bin

namespace Sample

def cell (q : Sample) (two : Bool) (p v : Radii) (i : Index) (r : Bool) (j : ℕ) : Bin :=
    let a := q.band i r j
    ⟨(track p i r).safe a.size,Report.mul (pane i r j).mass (a.bill two p v i r)⟩

def segment (f : ℕ → Bin) : ℕ → Bin
  | 0 => ⟨true,Report.nil⟩
  | n+1 => (segment f n).join (f n)

def side (q : Sample) (two : Bool) (p v : Radii) : Bin :=
    Bin.gather (n := 6) fun i =>
        Bin.pair fun r => segment (q.cell two p v i r) (count i)

def gather (q : Sample) (two : Bool) (p v : Radii) : Bin :=
    Bin.pair fun l => (q.reflect l).side two p v

theorem knot_pos (i : Index) : 0 < (count i : ℝ) := by
    unfold count
    split <;> norm_num

theorem knot_mono (i : Index) : Monotone (knotZ i) := by
    intro a b h
    exact div_le_div_of_nonneg_right (by exact_mod_cast h) (knot_pos i).le

theorem knot_one (i : Index) : knotZ i (count i) = 1 := div_self (knot_pos i).ne'

variable {q : Sample} {o : ℝ} {two : Bool} {p v : Radii} {w : Price} {S : Test}

def Pays (w : Price) (S : Test) (two : Bool) (p v : Radii) (o : ℝ) :=
    ∀ l i r z, z ∈ Ioo (0:ℝ) 1 → ∀ a : Band, a.Valid p o l i r z →
        ∀ x, S l i r z x → x ≤ refWeight i r z*w.eval (a.bill two p v i r)

theorem Holds.cell_bound (hq : q.Holds o) (hs : Pays w S two p v o)
        (l : Bool) (i : Index) (r : Bool) {j : ℕ} (hj : j < count i)
        (h : ((q.reflect l).cell two p v i r j).ok = true) :
        Upper (volume.restrict (Ioc (knotZ i j) (knotZ i (j+1)))) (S l i r)
            (w.eval ((q.reflect l).cell two p v i r j).report) := by
    let a := (q.reflect l).band i r j
    let C := w.eval (a.bill two p v i r)
    have c : Continuous (refWeight i r) := continuous_const.mul (continuous_jac _ _ _ _)
    have d : IntegrableOn (refWeight i r) (Ioc (knotZ i j) (knotZ i (j+1))) :=
        c.integrableOn_Icc.mono_set Ioc_subset_Icc_self
    refine ⟨_,d.mul_const C,?_,?_⟩
    · rw [Measure.restrict_congr_set Ioo_ae_eq_Ioc.symm]
      filter_upwards [ae_restrict_mem measurableSet_Ioo] with z hz
      have hm : z ∈ Ioo (0:ℝ) 1 := by
          have hi := (knot_mono i (Nat.zero_le j)).trans_lt hz.1
          have hk := hz.2.trans_le (knot_mono i (show j+1 ≤ count i from hj))
          exact ⟨by simpa [knotZ] using hi,by rwa [knot_one] at hk⟩
      exact hs l i r z hm a (hq.band l i r j hj (Ioo_subset_Icc_self hz) p h)
    rw [integral_mul_const]
    exact (mul_le_mul_of_nonneg_right (pane_ok i r j hj).2 (w.positive _)).trans (w.mass ..)

theorem Holds.segment_bound (hq : q.Holds o) (hs : Pays w S two p v o)
        (l : Bool) (i : Index) (r : Bool) {n : ℕ} (hn : n ≤ count i)
        (h : (segment ((q.reflect l).cell two p v i r) n).ok = true) :
        Upper (volume.restrict (Ioc 0 (knotZ i n))) (S l i r)
            (w.eval (segment ((q.reflect l).cell two p v i r) n).report) := by
    induction n with
    | zero =>
        simp only [knotZ,Nat.cast_zero,zero_div,Ioc_self,Measure.restrict_empty]
        exact ⟨0,integrable_zero _ _ _,by simp,by simpa using w.positive _⟩
    | succ j ih =>
        rw [segment] at h ⊢
        have e := Bool.and_eq_true_iff.mp h
        have m := Upper.join (by unfold knotZ; positivity) (knot_mono i (Nat.le_succ j))
            (ih ((Nat.le_succ j).trans hn) e.1) (hq.cell_bound hs l i r hn e.2)
        obtain ⟨f,hf,hg,hc⟩ := m
        exact ⟨f,hf,hg,hc.trans (w.join ..)⟩

theorem Holds.collected (hq : q.Holds o) (h : (q.gather two p v).ok = true) :
        Collected two p v o (q.gather two p v).report := by
    intro w S hs
    let f := fun l i r => segment ((q.reflect l).cell two p v i r) (count i)
    refine ⟨fun l i r => w.eval (f l i r).report,?_,?_⟩
    · intro l i r
      have e := hq.segment_bound hs l i r (le_refl (count i))
          (Bin.pair_ok (Bin.ok_at (Bin.pair_ok h l) i) r)
      rwa [knot_one] at e
    unfold sum gather
    apply Bin.pair_le
    intro l
    unfold side
    apply Bin.gather_le
    intro i
    apply Bin.pair_le
    intro r
    exact le_rfl

end Sample

/-- Observation estimates used by every output row in a single pass.
The first two fields bound the centered receiver and its scaled difference.
The remaining fields multiply the score and its degree-eight remainder. -/
structure Costs where
    distance : Bound
    speed : Bound
    linear : Bound
    taylor : Bound

def Report.loss (R : Report) (two : Bool) (g f : Bound) :=
    if two then R.nonlinear+g*R.variation+f*R.drop else R.nonlinear+g*R.drop

def Rays.charge (a : Rays) (two : Bool) (v : Radii) (g f : Bound) :=
    (if two then a.rate v g else a.base)+f*a.label

def five (f : Fin 5 → Bound) := f 0+f 1+f 2+f 3+f 4

namespace Sample

def seam (q : Sample) (j : Fin 5) :=
    q.zero (SourceMesh.before j).view+q.zero (SourceMesh.after j).view

def crosses (q : Sample) (v : Radii) :=
    both fun l => five fun j =>
        (q.reflect l).seam j*((SourceMesh.before j).mass*v.cut j.castSucc)

def finalEdge (q : Sample) (v : Radii) :=
    both fun l => (q.reflect l).zero last.view*(last.mass*v.cut 5)

def guard (q : Sample) (two : Bool) (p v : Radii) :=
    let a := q.gather two p v
    a.ok && (q.floor.n != 0) && (((q.rays p).denominator a.report q.floor).n != 0)

def cap (strip : Bool) : Bound := if strip then .ofRatio 27 2 else 200

def costs (q : Sample) (central strip two : Bool) (p v : Radii) : Costs :=
    let R := (q.gather two p v).report
    let a := q.rays p
    let g := a.distance R q.floor (cap strip)
    let f := if two then a.speed v R q.floor g else g
    let extra := (R.signal+q.crosses v+R.trunc).div q.floor
    let inner := R.loss two g f+a.charge two v g f+q.finalEdge v+R.trunc
    let main := if central then inner.div q.floor else f+Bound.times 1401 v.phase+extra
    ⟨g,f,main,extra⟩

def faceFee (q : Sample) (C : Costs) (two : Bool) (p v : Radii)
        (i : Index) (r : Bool) (j : ℕ) :=
    let w := (pane i r j).view
    let E := p.action (Panel.segment i r)
    let F := v.action (Panel.segment i r)
    (q.profile w E true).fee two E F C.distance C.speed+q.first w*C.linear+
        q.truncation w (origin i).view*C.taylor

def sideFee (q : Sample) (C : Costs) (two : Bool) (p v : Radii)
        (w : Span) (k : Inner) :=
    let E := p.action k
    let F := v.action k
    (q.profile w E false).fee two E F C.distance C.speed+q.zero w*C.linear

def seamFee (q : Sample) (C : Costs) (two : Bool) (p v : Radii) (j : Fin 5) :=
    q.sideFee C two p v (SourceMesh.before j).view (Panel.segment j.castSucc true)+
        q.sideFee C two p v (SourceMesh.after j).view (Panel.segment j.succ false)

end Sample

namespace Mesh

def central (n : ℕ) := decide (n < 2064)
def strip (n : ℕ) := decide (2064 ≤ n ∧ n < 2272)
def width (n : ℕ) := tick (n+1)-tick n

/-- An integer address for every output panel and each seam.
The central band has six subpanels on each side. -/
def address (i : Index) (r : Bool) (j : ℕ) := 24*i.val+(if r then 12 else 0)+j
def cut (j : Fin 5) := 144+j.val

def select {α : Type} (face : Index → Bool → ℕ → α) (edge : Fin 5 → α) (k : ℕ) : α :=
    if k < 144 then
        face (Fin.ofNat 6 (k/24)) (decide (12 ≤ k%24)) (k%12)
    else edge (Fin.ofNat 5 (k-144))

def row := select (fun i r _ => Panel.segment i r) cutRow

def fee (q : Sample) (C : Costs) (two : Bool) (p v : Radii) :=
    select (fun i r j => if j < count i then q.faceFee C two p v i r j else 0)
        (q.seamFee C two p v)

def amounts (n : ℕ) (two : Bool) (p v : Radii) : ℕ → Bound :=
    let q := Sample.atCell n
    let C := q.costs (central n) (strip n) two p v
    fun k => Bound.times (width n) (both (fun l => fee (q.reflect l) C two p v k))

def charges (n : ℕ) (a : Fin 7) := amounts n (a == 6) (Cases.p a) (Cases.v a)

def guard (n : ℕ) (a : Fin 7) :=
    (Sample.atCell n).guard (a == 6) (Cases.p a) (Cases.v a)

/-- All 149 columns in a single natural number. -/
def code (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => code f n+(f n <<< (544*n))

def small (f : ℕ → Bound) : ℕ → Bool
  | 0 => true
  | n+1 => small f n && decide ((f n).n < 2^528)

def approved (i : ℕ) (a : Fin 7) :=
    guard i a && small (charges i a) 149

def payload (i : ℕ) (a : Fin 7) := code (fun k => (charges i a k).n) 149

def digit (z k : ℕ) := (z >>> (544*k)) % 2^544

theorem small_get {f : ℕ → Bound} {n : ℕ} (h : small f n = true) {j : ℕ} (hj : j < n) :
        (f j).n < 2^528 := by
    induction n with
    | zero => omega
    | succ n ih =>
        rw [small,Bool.and_eq_true,decide_eq_true_eq] at h
        rcases Nat.eq_or_lt_of_le (show j ≤ n from Nat.le_of_lt_succ hj) with rfl|e
        · exact h.2
        exact ih h.1 e

theorem code_lt {f : ℕ → ℕ} {n : ℕ} (h : ∀ k < n, f k < 2^544) :
        code f n < 2^(544*n) := by
    induction n with
    | zero => simp [code]
    | succ n ih =>
        have e := ih fun k hk => h k (Nat.lt_succ_of_lt hk)
        rw [code,Nat.shiftLeft_eq, Nat.mul_succ, pow_add, Nat.mul_comm _ (2^544)]
        calc
            _ < 2^(544*n)+f n*2^(544*n) := Nat.add_lt_add_right e _
            _ = (f n+1)*2^(544*n) := by ring
            _ ≤ _ := Nat.mul_le_mul_right _ (h n (Nat.lt_succ_self n))

theorem digit_code {f : ℕ → ℕ} {n : ℕ} (h : ∀ k < n, f k < 2^544) {k : ℕ}
        (hk : k < n) : digit (code f n) k = f k := by
    induction n with
    | zero => omega
    | succ n ih =>
        have he := fun i hi => h i (Nat.lt_succ_of_lt (show i < n from hi))
        rw [digit,code,Nat.shiftRight_eq_div_pow,Nat.shiftLeft_eq]
        rcases Nat.eq_or_lt_of_le (show k ≤ n from Nat.le_of_lt_succ hk) with rfl|e
        · rw [Nat.add_mul_div_right _ _ (by positivity),Nat.div_eq_of_lt (code_lt he),
              zero_add,Nat.mod_eq_of_lt (h _ hk)]
        have hm : 2^(544*n) = 2^(544*(n-k-1))*2^544*2^(544*k) := by
            rw [← pow_add,← pow_add]
            congr 1
            omega
        rw [hm,← mul_assoc,← mul_assoc,Nat.add_mul_div_right _ _ (by positivity),
            Nat.add_mul_mod_self_right]
        simpa only [digit,Nat.shiftRight_eq_div_pow] using ih he e

theorem code_sum {ι : Type} (r : Finset ι) (f : ι → ℕ → ℕ) (n : ℕ) :
        ∑ i ∈ r, code (f i) n = code (fun k => ∑ i ∈ r, f i k) n := by
    induction n with
    | zero => simp [code]
    | succ n ih => simp only [code,Nat.shiftLeft_eq,Finset.sum_add_distrib,ih,Finset.sum_mul]

structure Scan (a : Fin 7) (start len z : ℕ) : Prop where
    checked : ∀ i < len, approved (start+i) a = true
    value : z = ∑ i ∈ Finset.range len, payload (start+i) a

namespace Scan

theorem empty (a : Fin 7) (s : ℕ) : Scan a s 0 0 := by
    constructor <;> simp

theorem step {a : Fin 7} {s n z y : ℕ} (p : Scan a s n z)
        (e : (approved (s+n) a && (z+payload (s+n) a == y)) = true) : Scan a s (n+1) y := by
    rw [Bool.and_eq_true,beq_iff_eq] at e
    constructor
    · intro i hi
      rcases Nat.eq_or_lt_of_le (show i ≤ n from Nat.le_of_lt_succ hi) with rfl|h
      · exact e.1
      exact p.checked i h
    rw [Finset.sum_range_succ,← p.value,e.2]

theorem join {a : Fin 7} {s m n x y : ℕ} (u : Scan a s m x) (v : Scan a (s+m) n y) :
        Scan a s (m+n) (x+y) := by
    constructor
    · intro i hi
      by_cases h : i < m
      · exact u.checked i h
      simpa only [add_assoc,Nat.add_sub_of_le (le_of_not_gt h)] using
          v.checked (i-m) (by omega)
    rw [Finset.sum_range_add,u.value,v.value]
    simp only [add_assoc]

theorem total {a : Fin 7} {z : ℕ} (p : Scan a 0 2456 z) {k : ℕ} (hk : k < 149) :
        digit z k = ∑ i ∈ Finset.range 2456, (charges i a k).n := by
    rw [p.value]
    simp only [zero_add,payload]
    rw [code_sum]
    refine digit_code ?_ hk
    intro j hj
    calc
        _ ≤ ∑ _i ∈ Finset.range 2456, 2^528 := by
            apply Finset.sum_le_sum
            intro i hi
            have t := p.checked i (Finset.mem_range.mp hi)
            rw [zero_add,approved,Bool.and_eq_true] at t
            exact (small_get t.2 hj).le
        _ < 2^544 := by rw [Finset.sum_const,Finset.card_range,smul_eq_mul]; decide +kernel

end Scan

/- Emit only proposed integers. Each step re-evaluates the guard and every
component of the sum in the kernel, without trusting the proposed data. -/
open Lean Elab Command in
def emit (pass start count : ℕ) : CommandElabM Unit := do
    unless pass < 7 ∧ 0 < count ∧ start+count ≤ 2456 do
        throwError "invalid observation range"
    let a := Fin.ofNat 7 pass
    let id := mkIdent `initial
    let index := quote pass
    elabCommand (← `(theorem $id : Scan (Fin.ofNat 7 $index) $(quote start) 0 0 :=
        Scan.empty _ _))
    let mut priorStep := id
    let mut subtotal := 0
    for k in [:count] do
        let q := Sample.atCell (start+k)
        let p := Cases.p a
        let v := Cases.v a
        let two := a == 6
        let C := q.costs (central (start+k)) (strip (start+k)) two p v
        let w := width (start+k)
        let mut x := 0
        for j in [:149] do
            let t := both fun l => fee (q.reflect l) C two p v j
            x := x + ((w*t.n) <<< (544*j))
        subtotal := subtotal+x
        let name := if k+1 == count then `amount else Name.mkSimple s!"partial{k+1}"
        let n := (← getCurrNamespace) ++ name
        liftCoreM <| addDecl (.defnDecl {
            name := n
            levelParams := []
            type := mkConst ``Nat
            value := mkNatLit subtotal
            hints := .regular 1
            safety := .safe })
        let amount := mkIdent n
        let result := mkIdent (if k+1 == count then `checked else Name.mkSimple s!"step{k+1}")
        elabCommand (← `(theorem $result :
                Scan (Fin.ofNat 7 $index) $(quote start) $(quote (k+1)) $amount := by
            exact Scan.step (n := $(quote k)) $priorStep (by decide +kernel)))
        priorStep := result

end Mesh

end Numeric
end Envelope
end
end Witsenhausen.Anchor.Discharge.CoreStepsCert
