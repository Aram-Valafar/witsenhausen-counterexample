import AnchorAffineIntegral
import Mathlib.Analysis.Real.Pi.Bounds

/-! Product estimates for the occupied cost and its two primitives.
The width term of the forward primitive is kept signed until the
moving-boundary charge has been subtracted. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Occupied

open Reference Panel CentralNorm Distance

structure Size where
    x : ℝ
    v : ℝ
    w : ℝ
    dx : ℝ
    dv : ℝ
    dw : ℝ

def Size.price (b : Size) :=
    (b.dw+b.w*(b.x/25*b.dx))*((b.v+b.x)^2/25+(2*(b.v+2)^2+8)) +
        b.w*(0.08*(b.v+b.x)*(b.dv+b.dx)+(4*(b.v+2)^2+25)*b.dv)

def Size.flow (b : Size) (P Q R : ℝ) := R + b.w*(P*b.dx)*b.v + b.w*Q*b.dv

structure Within (b : Size) (d x v w X V W : ℝ) : Prop where
    x0 : |x| ≤ b.x
    v0 : |v| ≤ b.v
    w0 : |w| ≤ b.w
    x1 : |X| ≤ b.dx*d
    v1 : |V| ≤ b.dv*d
    w1 : |W| ≤ b.dw*d

variable {b : Size} {d x v w X V W r s f P Q R u : ℝ}

theorem money_eq :
        Kind.money.rate x v w X V W r s =
        sourcePDF x*((W+w*(-x/25*X))*((v-x)^2/25+r)+
            w*(0.08*(v-x)*(V-X)+s*V)) := by
    simp only [Kind.rate,Kind.dot,Kind.weight,Kind.derivWeight,Kind.amount,if_true]
    ring

theorem Within.money (k : Within b d x v w X V W)
        (hr : 0 ≤ r) (rr : r ≤ Fixed.riskCap v) (hs : |s| ≤ Fixed.speedCap v) :
        |Kind.money.rate x v w X V W r s| ≤ sourcePDF x*(b.price*d) := by
    have hx := (abs_nonneg x).trans k.x0
    have a := (abs_sub v x).trans (add_le_add k.v0 k.x0)
    have c := (abs_sub V X).trans (add_le_add k.v1 k.x1)
    have e := (abs_nonneg v).trans k.v0
    have j := (abs_nonneg w).trans k.w0
    have g := (abs_nonneg X).trans k.x1
    have h := (abs_nonneg V).trans k.v1
    have o : |W + w * (-x/25*X)| ≤ b.dw*d + b.w*(b.x/25*(b.dx*d)) := by
        apply (abs_add_le _ _).trans
        simp only [abs_mul,abs_div,abs_neg,show |(25:ℝ)| = 25 by norm_num]
        gcongr
        · exact k.w1
        · exact k.w0
        · exact k.x0
        exact k.x1
    have i : |(v-x)^2/25+r| ≤ (b.v+b.x)^2/25+(2*(b.v+2)^2+8) := by
        rw [abs_of_nonneg (by positivity),← sq_abs]
        apply add_le_add _ (rr.trans ?_)
        · gcongr
        unfold Fixed.riskCap
        gcongr
        exact k.v0
    have m : |0.08*(v-x)*(V-X)+s*V| ≤
            0.08*(b.v+b.x)*(b.dv*d+b.dx*d)+(4*(b.v+2)^2+25)*(b.dv*d) := by
        apply (abs_add_le _ _).trans
        simp only [abs_mul,show |(0.08:ℝ)| = 0.08 by norm_num]
        have t : |s| ≤ 4*(b.v+2)^2+25 := by
            apply hs.trans
            unfold Fixed.speedCap
            gcongr
            exact k.v0
        gcongr
        exact k.v1
    rw [money_eq,abs_mul,abs_of_pos (sourcePDF_pos x)]
    apply mul_le_mul_of_nonneg_left _ (sourcePDF_pos x).le
    apply (abs_add_le _ _).trans
    rw [abs_mul,abs_mul w]
    refine (add_le_add (mul_le_mul o i (abs_nonneg _) ((abs_nonneg _).trans o))
        (mul_le_mul k.w0 m (abs_nonneg _) j)).trans_eq ?_
    unfold Size.price
    ring

theorem Within.flow (k : Within b d x v w X V W) (p : sourcePDF x ≤ P)
        (q : |f| ≤ Q) (a : |W*f*v-u| ≤ R*d) :
        |(W*f+w*(sourcePDF x*X))*v+w*f*V-u| ≤ b.flow P Q R*d := by
    have e := (abs_nonneg v).trans k.v0
    have j := (abs_nonneg w).trans k.w0
    have g := (abs_nonneg X).trans k.x1
    have h := (abs_nonneg V).trans k.v1
    have o := (abs_nonneg f).trans q
    have t := sourcePDF_pos x
    have hp := t.le.trans p
    have l : |w*(sourcePDF x*X)*v| ≤ b.w*(P*(b.dx*d))*b.v := by
        rw [abs_mul,abs_mul,abs_mul,abs_of_pos t]
        gcongr
        all_goals first | exact k.x1 | exact k.w0 | exact k.v0
    have c : |w*f*V| ≤ b.w*Q*(b.dv*d) := by
        rw [abs_mul,abs_mul]
        gcongr
        all_goals first | exact k.v1 | exact k.w0
    rw [show (W*f+w*(sourcePDF x*X))*v+w*f*V-u =
        W*f*v-u+w*(sourcePDF x*X)*v+w*f*V by ring]
    apply (abs_add_le _ _).trans
    refine (add_le_add ((abs_add_le _ _).trans (add_le_add a l)) c).trans_eq ?_
    unfold Size.flow
    ring

theorem Within.stream (k : Within b d x v w X V W) (p : sourcePDF x ≤ P) (q : |f| ≤ Q) :
        |(W*f+w*(sourcePDF x*X))*v+w*f*V| ≤ b.flow P Q (b.dw*Q*b.v)*d := by
    rw [← sub_zero ((W*f+w*(sourcePDF x*X))*v+w*f*V)]
    apply k.flow p q
    rw [sub_zero,abs_mul,abs_mul]
    have e := (abs_nonneg v).trans k.v0
    have o := (abs_nonneg f).trans q
    have hw := (abs_nonneg W).trans k.w1
    refine le_trans (b := b.dw*d*Q*b.v) ?_ (by ring_nf; exact le_rfl)
    gcongr
    all_goals first | exact k.w1 | exact k.v0

theorem density_at_zero : sourcePDF 0 ≤ 0.08 := by
    simp only [sourcePDF,gaussianPDFReal,NNReal.coe_ofNat,sub_zero,zero_pow (by decide : 2 ≠ 0),
        neg_zero,zero_div,Real.exp_zero,mul_one]
    rw [inv_le_comm₀ (by positivity) (by norm_num),
        Real.le_sqrt (by norm_num) (by positivity)]
    linarith [Real.pi_gt_d2]

theorem density_price {n : ℕ} (u : (n:ℝ)/2 ≤ x^2/50) :
        sourcePDF x ≤ 0.08 / 1.5^n := by
    have e := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 1/2+1)
        (Real.add_one_le_exp (1/2)) n
    rw [← Real.exp_nat_mul, show (1:ℝ)/2+1=1.5 by norm_num] at e
    rw [sourcePDF_exp,Real.exp_neg,← div_eq_mul_inv]
    exact div_le_div₀ (by norm_num) density_at_zero (by positivity)
        (e.trans (Real.exp_le_exp.mpr (by linarith)))

end Occupied

namespace Occupied

open Reference Panel CentralNorm Distance

open Lateral

/-! Uniform exterior prices. A fourth power of the relative position
absorbs all the polynomial factors and consumes at most half the
Gaussian decay. -/

def remoteSize (a : ℝ) : Size := ⟨41*a,90*a,41*a,24,2.41,25⟩

variable {a x v w X V W r s : ℝ}

theorem remote_price (ha : 1 ≤ a) : (remoteSize a).price ≤ 1e8*a^4 := by
    have h₁ := le_self_pow₀ ha (by decide : 4 ≠ 0)
    have h₂ : a^2 ≤ a^4 := pow_le_pow_right₀ ha (by decide)
    have h₃ : a^3 ≤ a^4 := pow_le_pow_right₀ ha (by decide)
    unfold Size.price remoteSize
    dsimp only
    linarith only [ha,h₁,h₂,h₃]

theorem remote_flow (ha : 1 ≤ a) (p : 0 ≤ r) :
        (remoteSize a).flow r r ((remoteSize a).dw*r*(remoteSize a).v) ≤ r*(1e8*a^4) := by
    have h₁ := le_self_pow₀ ha (by decide : 4 ≠ 0)
    have h₂ : a^2 ≤ a^4 := pow_le_pow_right₀ ha (by decide)
    simp only [Size.flow,remoteSize]
    linarith only [mul_le_mul_of_nonneg_left h₁ p, mul_le_mul_of_nonneg_left h₂ p,
        mul_nonneg p (zero_le_one.trans ha)]

theorem remote_density (h : H ≤ x) :
        sourcePDF x * (1e8*(x/H)^4) ≤ 0.0001*Real.exp (-exponent H x/2) := by
    have hp : 0 < H := by norm_num [H]
    have p : 1 ≤ x/H := (one_le_div hp).mpr h
    have e : x/H ≤ exponent H x/8 + 1 := by
        apply (div_le_iff₀ hp).mpr
        unfold exponent H at *
        nlinarith only [sq_nonneg (x-40.312),h]
    have q := pow_le_pow_left₀ (zero_le_one.trans p) (e.trans (Real.add_one_le_exp _)) 4
    rw [← Real.exp_nat_mul,show ((4:ℕ):ℝ)*(exponent H x/8) = exponent H x/2 by ring] at q
    have d : sourcePDF H ≤ 1e-12 :=
        (density_price (n := 65) (by norm_num [H])).trans (by norm_num)
    rw [mul_left_comm,density_fall H x,mul_right_comm]
    calc
        _ ≤ 1e8 * (Real.exp (-exponent H x) * Real.exp (exponent H x/2) * 1e-12) := by
            have := sourcePDF_pos H
            gcongr
        _ = _ := by rw [← Real.exp_add,show -exponent H x + exponent H x/2 =
            -exponent H x/2 by ring]; ring

theorem remote_rate (h : H ≤ x) (hv : |v| ≤ 2*x+6) (hw : w ∈ Icc 0 x)
        (hx : |X| ≤ 24) (hu : |V| ≤ 2.41) (hz : |W| ≤ 25) (hr : 0 ≤ r)
        (rr : r ≤ Fixed.riskCap v) (hs : |s| ≤ Fixed.speedCap v)
        (k : Kind) (hk : k ≠ .head) :
        |k.rate x v w X V W r s| ≤ 0.0001 * Real.exp (-exponent H x/2) := by
    have hp : 0 < H := by norm_num [H]
    have p : 1 ≤ x/H := (one_le_div hp).mpr h
    have j := sourcePDF_pos x
    have e : x ≤ 41*(x/H) := by
        rw [← mul_div_assoc,le_div_iff₀ hp]
        unfold H at h ⊢
        linarith only [h]
    have u : Within (remoteSize (x/H)) 1 x v w X V W := by
        simp only [remoteSize]
        refine ⟨(abs_of_pos (hp.trans_le h)).trans_le e,hv.trans ?_,
            (abs_of_nonneg hw.1).trans_le (hw.2.trans e),?_,?_,?_⟩
        · linarith only [p,e]
        · simpa only [mul_one] using hx
        · simpa only [mul_one] using hu
        simpa only [mul_one] using hz
    apply le_trans _ (remote_density h)
    cases k with
    | head => exact False.elim (hk rfl)
    | money =>
        apply (u.money hr rr hs).trans
        rw [mul_one]
        exact mul_le_mul_of_nonneg_left (remote_price p) j.le
    | rest =>
        have t : |-survival x| ≤ sourcePDF x := by
            rw [abs_neg,abs_of_pos (survival_pos x)]
            have v := mills_upper (hp.trans_le h).le
            nlinarith only [v,survival_pos x,show 25 < x by unfold H at h; linarith]
        have b := u.stream le_rfl t
        rw [mul_one] at b
        simpa only [Kind.rate,Kind.amount,Kind.weight,Kind.dot,Kind.derivWeight,
            reduceCtorEq,if_false] using b.trans (remote_flow p j.le)

end Occupied

namespace Occupied

open Reference Panel CentralNorm Distance

/-! Closed rational boxes for both halves of each of the six reference
intervals. The case of a shared endpoint is included on both panels. -/

def radius : Index → ℝ := ![4,10.1,17,25,32.1,41]

def floorX (i : Index) (r : Bool) : ℝ :=
    if r then ![-4,8.89,15.8,23.1,30.9,39.3] i
    else ![-4,3.23,9.9,16.806,24.1,31.9] i

def span (i : Index) (r : Bool) : ℝ :=
    if i = 0 then 3.4 else if r then 1.13 else ![0,5.7,6,6.4,6.9,7.5] i

def startSpeed (i : Index) : ℝ := if i = 5 then 0.00215 else 4e-6

def endSpeed (i : Index) : ℝ :=
    if i = 5 then 1 else if i = 4 then 0.00215 else 4e-6

def signalSpeed (i : Index) (r : Bool) : ℝ :=
    if i = 5 then (if r then 0.110 else 0.00671) else if i = 4 then 0.000112 else 4e-6

def localSize (i : Index) (r : Bool) : Size :=
    let a := if r then endSpeed i else startSpeed i
    ⟨radius i,amplitudeCap i,span i r,a,signalSpeed i r,
        if i = 0 ∨ r = true then a+startSpeed i else 0⟩

def depth (i : Index) (r : Bool) : ℕ :=
    if r then ![0,3,9,21,38,61] i else ![0,0,3,11,23,40] i

def peak (i : Index) (r : Bool) : ℝ := 0.08 / 1.5^(depth i r)

def prob (i : Index) (r : Bool) : ℝ := if i < 4 then 1 else 2*peak i r

def widthFee (i : Index) (r : Bool) : ℝ :=
    if i = 5 ∧ r = true then 0.43+(prob i r+0.00215)*amplitudeCap i
    else (localSize i r).dw*amplitudeCap i

variable {i : Index} {r : Bool} {x : ℝ}

theorem at_peak (h : floorX i r ≤ x) : sourcePDF x ≤ peak i r := by
    have q : (depth i r : ℝ) ≤ (max (floorX i r) 0)^2/25 := by
        fin_cases i <;> cases r <;> norm_num [floorX,depth,Matrix.cons_val,max_def]
    apply density_price
    rcases le_total (floorX i r) 0 with a|a
    · rw [max_eq_right a] at q
      linarith only [q,sq_nonneg x]
    rw [max_eq_left a] at q
    linarith only [q,pow_le_pow_left₀ a h 2]

theorem at_prob (h : floorX i r ≤ x) : |-survival x| ≤ prob i r := by
    rw [abs_neg,abs_of_pos (survival_pos x),prob]
    split
    · exact measureReal_le_one
    next e =>
        have k : 20 ≤ floorX i r := by
            fin_cases i <;> cases r <;>
                first | exact (e (by decide)).elim | norm_num [floorX,Matrix.cons_val]
        have j := k.trans h
        nlinarith only [at_peak h,j,mills_upper (show 0 ≤ x by linarith only [j]),
            survival_pos x]

set_option maxHeartbeats 1200000 in
theorem check_price (i : Index) (r : Bool) :
        peak i r*(localSize i r).price ≤ baseCap .money i r := by
    fin_cases i <;> cases r <;> norm_num [peak,depth,Size.price,localSize,radius,
        startSpeed,endSpeed,signalSpeed,amplitudeCap,span,baseCap,
        Matrix.cons_val,Fin.ext_iff,Fin.lt_def,Fin.val_ofNat]

set_option maxHeartbeats 1200000 in
theorem check_flow (i : Index) (r : Bool) :
        (localSize i r).flow (peak i r) (prob i r)
            ((localSize i r).dw*prob i r*(localSize i r).v) ≤ baseCap .rest i r ∧
        (localSize i r).flow (peak i r) 1 (widthFee i r) ≤ baseCap .head i r := by
    fin_cases i <;> cases r <;> norm_num [Size.flow,widthFee,prob,peak,depth,
        localSize,startSpeed,endSpeed,signalSpeed,amplitudeCap,span,baseCap,
        Matrix.cons_val,Fin.ext_iff,Fin.lt_def,Fin.val_ofNat]

end Occupied

namespace Occupied

open Reference Panel CentralNorm Distance

/-! The position and the width of an interpolated panel stay in a
fixed interval. On the left piece outside the middle band, the
width is exactly the nominal one. -/

structure Inside (i : Index) (r : Bool) (a : Node) : Prop where
    here : a.x ∈ Icc (floorX i r) (radius i)
    action : intervalCap i a.v
    width : |a.w| ≤ span i r

variable {t : Edges} {i : Index} {r : Bool} {u v z y x a b : ℝ}

theorem mix_Icc (j : x ∈ Icc a b) (k : y ∈ Icc a b) (w : z ∈ Icc (0:ℝ) 1) :
        mix x y z ∈ Icc a b := by
    have h : mix x y z = x*(1-z)+y*z := by unfold mix; ring
    rw [h]
    have p := sub_nonneg.mpr w.2
    have q := w.1
    constructor
    · linarith only [mul_le_mul_of_nonneg_right j.1 p,mul_le_mul_of_nonneg_right k.1 q]
    linarith only [mul_le_mul_of_nonneg_right j.2 p,mul_le_mul_of_nonneg_right k.2 q]

theorem mix_abs (j : |x| ≤ b) (k : |y| ≤ b) (w : z ∈ Icc (0:ℝ) 1) :
        |mix x y z| ≤ b := abs_le.mpr (mix_Icc (abs_le.mp j) (abs_le.mp k) w)

theorem Inside.along {A B : Node} (u : Inside i r A) (v : Inside i r B) (h : z ∈ Icc 0 1) :
        Inside i r (A.along B z) :=
    ⟨mix_Icc v.here u.here h,⟨mix_abs v.action.1 u.action.1 h,
        fun e => mix_Icc (v.action.2 e) (u.action.2 e) h⟩,mix_abs v.width u.width h⟩

theorem Inside.position {A : Node} (u : Inside i r A) : |A.x| ≤ radius i := by
    have k : -radius i ≤ floorX i r := by
        fin_cases i <;> cases r <;> norm_num [floorX,radius,Matrix.cons_val]
    exact abs_le.mpr ⟨k.trans u.here.1,u.here.2⟩

theorem prev_array (i : Index) :
        prev i 0 = (![-base 0,base 0,base 1,base ⟨2,by decide⟩,
            base ⟨3,by decide⟩,base ⟨4,by decide⟩] : Index → ℝ) i := by
    fin_cases i <;> simp only [prev,neg_zero,cut_zero] <;> rfl

theorem left_edge (i : Index) (r : Bool) :
        floorX i r ≤ start i r (prev i 0) (base i)-0.0627 := by
    rw [prev_array]
    fin_cases i <;> cases r <;> norm_num [start,splitAt,prev_array,floorX,
        base,Matrix.cons_val,Fin.ext_iff,Fin.val_ofNat]

theorem at_start (j : |u-prev i 0| ≤ 0.0627) (k : |v-base i| ≤ 0.0627) (r : Bool) :
        floorX i r ≤ start i r u v := by
    apply (left_edge i r).trans
    simp only [start,splitAt]
    split_ifs <;> linarith only [(abs_le.mp j).1,(abs_le.mp k).1]

theorem local_width (j : |u-prev i 0| ≤ 0.0627) (k : |v-base i| ≤ 0.0627) (r : Bool) :
        stop i r u v-start i r u v ≤ span i r := by
    have p := (abs_le.mp j).1
    have q := (abs_le.mp k).2
    by_cases e : i = 0
    · subst i
      norm_num [prev_array,base,Matrix.cons_val] at p q
      cases r <;> norm_num [stop,start,splitAt,span] <;> linarith only [p,q]
    cases r
    · simp only [stop,start,Bool.false_eq_true,splitAt,e,if_false,add_sub_cancel_left]
      rw [prev_array]
      fin_cases i <;> first | exact (e rfl).elim |
          norm_num [base,span,Matrix.cons_val,Fin.ext_iff,Fin.val_ofNat]
    simp only [stop,start,splitAt,span,e,if_false,if_true]
    linarith only [p,q]

theorem node_inside (m : Basic t) (l : Bool) (r : Bool) (h : z ∈ Icc 0 1)
        (p : intervalCap i v) : Inside i r (node t l i r z v) := by
    have a := m.limits l i
    have b := m.limit l i
    have k := (m.valid l i).range r
    have e : base i+0.0627 ≤ radius i := by
        fin_cases i <;> norm_num [radius,base,Matrix.cons_val]
    refine ⟨Icc_subset_Icc (at_start a b r) (k.2.2.trans ?_)
        (mix_mem k.2.1.le h),p,?_⟩
    · linarith only [e,(abs_le.mp b).2]
    simp only [node,abs_of_pos (sub_pos.mpr k.2.1)]
    exact local_width a b r

end Occupied

namespace Occupied

open Reference Panel CentralNorm Distance

variable {s t : Edges} {d z v w : ℝ} {i : Index} {r : Bool}

/-! Point and length velocities under affine interpolation. On the
shared face of adjacent panels the left signal bound is still valid. -/

theorem EdgesAt.end_speed (h : EdgesAt s t d) (l : Bool) (i : Index) :
        |s l i-t l i| ≤ endSpeed i*d := by
    induction i using Fin.lastCases with
    | last =>
        change |s l 5-t l 5| ≤ 1*d
        simpa using h.end_le l
    | cast j =>
        apply (h.small l j).trans
        rw [mul_right_comm]
        apply mul_le_mul_of_nonneg_right _ h.pos.le
        fin_cases j <;> norm_num [endSpeed,net,cutRow,Matrix.cons_val,Fin.ext_iff,Fin.val_ofNat]

theorem EdgesAt.start_speed (h : EdgesAt s t d) (l : Bool) (i : Index) :
        |low s l i-low t l i| ≤ startSpeed i*d := by
    by_cases e : i = 0
    · subst i
      simp only [low,if_true,neg_sub_neg,abs_sub_comm (t (!l) 0)]
      exact h.end_speed (!l) 0
    simp only [low,e,if_false]
    have k : endSpeed (i-1) = startSpeed i := by
        fin_cases i <;> first | exact (e rfl).elim | rfl
    rw [← k]
    exact h.end_speed _ _

theorem EdgesAt.travel (h : EdgesAt s t d) (l : Bool) (i : Index) (r : Bool)
        (m : z ∈ Icc 0 1) :
        |point s l i r z-point t l i r z| ≤ (localSize i r).dx*d ∧
        |(stop i r (low s l i) (s l i)-start i r (low s l i) (s l i)) -
          (stop i r (low t l i) (t l i)-start i r (low t l i) (t l i))| ≤
            (localSize i r).dw*d := by
    have a := h.start_speed l i
    have b := h.end_speed l i
    by_cases e : i = 0
    · subst i
      change |low s l 0-low t l 0| ≤ 4e-6*d at a
      change |s l 0-t l 0| ≤ 4e-6*d at b
      have j : |(low s l 0+s l 0)/2 - (low t l 0+t l 0)/2| ≤ 4e-6*d := by
          rw [abs_le]
          constructor <;> linarith only [(abs_le.mp a).1,(abs_le.mp a).2,
              (abs_le.mp b).1,(abs_le.mp b).2]
      cases r
      · refine ⟨mix_sub a j m,?_⟩
        simp only [stop,start,splitAt,localSize,if_true,Bool.false_eq_true,
            if_false,startSpeed,abs_le]
        norm_num [Fin.ext_iff,Fin.val_ofNat]
        constructor <;> linarith only [(abs_le.mp a).1,(abs_le.mp a).2,
            (abs_le.mp b).1,(abs_le.mp b).2,h.pos]
      refine ⟨mix_sub j b m,?_⟩
      norm_num [stop,start,splitAt,localSize,endSpeed,startSpeed,abs_le,
          Fin.ext_iff,Fin.val_ofNat]
      constructor <;> linarith only [(abs_le.mp a).1,(abs_le.mp a).2,
          (abs_le.mp b).1,(abs_le.mp b).2,h.pos]
    have j : |splitAt i (low s l i) (s l i)-splitAt i (low t l i) (t l i)| ≤
            startSpeed i*d := by simpa only [splitAt,e,if_false,add_sub_add_right_eq_sub]
    cases r
    · refine ⟨mix_sub a j m,?_⟩
      simp [stop,start,splitAt,localSize,e]
    have k : startSpeed i ≤ endSpeed i := by
        fin_cases i <;> norm_num [startSpeed,endSpeed,Fin.ext_iff,Fin.val_ofNat]
    refine ⟨mix_sub (j.trans (mul_le_mul_of_nonneg_right k h.pos.le)) b m,?_⟩
    simp only [stop,start,if_true,localSize,or_true,abs_le]
    constructor <;> linarith only [(abs_le.mp j).1,(abs_le.mp j).2,(abs_le.mp b).1,
        (abs_le.mp b).2]

theorem action_speed (h : 0 < d) (m : z ∈ Icc 0 1) (k : close d i r z v w) :
        |v-w| ≤ signalSpeed i r*d := by
    apply k.trans
    rw [mul_right_comm]
    apply mul_le_mul_of_nonneg_right _ h.le
    by_cases e : i = 0
    · subst i
      cases r <;> norm_num [shapeRow,signalSpeed,net,Fin.ext_iff,Fin.val_ofNat]
    cases r
    · have p : coord i false z ≤ base i-1 := by
          apply ((mix_mem (default_valid i).1.le m).2).trans
          rw [splitAt,if_neg e]
          linarith
      simp only [shapeRow,e,if_false,p,if_true]
      fin_cases i <;> first | exact (e rfl).elim |
          norm_num [net,signalSpeed,Matrix.cons_val,Fin.ext_iff,Fin.val_ofNat]
    simp only [shapeRow,e,if_false]
    split <;> fin_cases i <;> first | exact (e rfl).elim |
        norm_num [net,signalSpeed,Matrix.cons_val,Fin.ext_iff,Fin.val_ofNat]

end Occupied

namespace Occupied

open Reference Panel CentralNorm Distance

variable {s t : Edges} {i : Index} {r : Bool}
variable {x y v w u z d C W : ℝ}

/-! The forward primitive at the moving sixth cut. The transported
constant cancels the main width term, leaving one variation over a
short action interval and two charges with small coefficients. -/

theorem abs_F (x : ℝ) : |Shape.F x| ≤ 1 := by
    unfold Shape.F
    rw [abs_of_nonneg measureReal_nonneg]
    exact measureReal_le_one

theorem endpoint_flow (a : |y| ≤ d) (b : |z| ≤ 0.00215*d)
        (j : |v| ≤ amplitudeCap 5) (k : v ∈ Icc (35.87:ℝ) 36.3)
        (c : C ∈ Icc (35.87:ℝ) 36.3) (g : floorX 5 true ≤ x) :
        |(y-z)*Shape.F x*v - C*y| ≤ widthFee 5 true*d := by
    have e : |v-C| ≤ 0.43 := by
        rw [abs_le]
        constructor <;> linarith only [k.1,k.2,c.1,c.2]
    have p := (abs_nonneg y).trans a
    have q := at_prob g
    have i := (abs_nonneg _).trans q
    have r := (abs_nonneg _).trans j
    have eq : (y-z)*Shape.F x*v - C*y =
            y*(v-C)+y*(-survival x)*v-z*Shape.F x*v := by
        rw [Cal.F_tail]
        ring
    rw [eq]
    have e₁ : |y*(v-C)| ≤ d*0.43 := by rw [abs_mul]; gcongr
    have e₂ : |y*(-survival x)*v| ≤ d*prob 5 true*amplitudeCap 5 := by
        rw [abs_mul,abs_mul]
        gcongr
    have e₃ : |z*Shape.F x*v| ≤ 0.00215*d*1*amplitudeCap 5 := by
        rw [abs_mul,abs_mul]
        have := abs_F x
        gcongr
    apply (abs_sub _ _).trans
    refine (add_le_add ((abs_add_le _ _).trans (add_le_add e₁ e₂)) e₃).trans_eq ?_
    rw [widthFee,if_pos ⟨rfl,rfl⟩]
    ring

theorem EdgesAt.fee (h : EdgesAt s t d) (l : Bool) (e : Inside i r ⟨x,v,u⟩)
        (j : |W| ≤ (localSize i r).dw*d)
        (eq : W = (stop i r (low s l i) (s l i)-start i r (low s l i) (s l i)) -
            (stop i r (low t l i) (t l i)-start i r (low t l i) (t l i)))
        (c : C ∈ Icc (35.87:ℝ) 36.3) :
        |W*Shape.F x*v - innerBoundary .head i r (C*(s l 5-t l 5))| ≤ widthFee i r*d := by
    by_cases y : i = 5 ∧ r = true
    · obtain ⟨rfl,rfl⟩ := y
      have a := h.start_speed l 5
      have k : W = (s l 5-t l 5)-(low s l 5-low t l 5) := by
          rw [eq]
          norm_num [stop,start,splitAt,Fin.ext_iff,Fin.val_ofNat]
          ring
      rw [k,innerBoundary,if_pos ⟨rfl,rfl,rfl⟩]
      exact endpoint_flow (h.end_le l) a e.action.1 (e.action.2 rfl) c e.here.1
    rw [innerBoundary,if_neg (fun z => y z.2),sub_zero,widthFee,if_neg y,abs_mul,abs_mul]
    have k : |v| ≤ amplitudeCap i := e.action.1
    have q := (abs_nonneg _).trans k
    have o := (abs_nonneg _).trans j
    refine (mul_le_mul (mul_le_mul j (abs_F _) (abs_nonneg _) o) k
        (abs_nonneg _) (by positivity)).trans_eq ?_
    ring

theorem local_price_pos (i : Index) (r : Bool) : 0 ≤ (localSize i r).price := by
    have a : 0 ≤ amplitudeCap i := by fin_cases i <;> norm_num [amplitudeCap,Matrix.cons_val]
    have b : 0 ≤ radius i := by fin_cases i <;> norm_num [radius,Matrix.cons_val]
    have c : 0 ≤ span i r := by
        fin_cases i <;> cases r <;> norm_num [span,Matrix.cons_val,Fin.ext_iff,Fin.val_ofNat]
    have j : 0 ≤ startSpeed i := by unfold startSpeed; split <;> norm_num
    have k : 0 ≤ endSpeed i := by unfold endSpeed; split_ifs <;> norm_num
    have m : 0 ≤ signalSpeed i r := by unfold signalSpeed; split_ifs <;> norm_num
    simp only [Size.price,localSize]
    split_ifs <;> positivity

theorem changeCells : ChangeCells where
    exterior _ _ _ _ _ _ _ _ h a b c e f g j k := remote_rate h a b c e f g j k
    inner := by
        intro s t d h l i r z m v w a b e C hc k y hy R S hr rr hs
        let A := node s l i r z v
        let B := node t l i r z w
        let L := A.along B y
        have j : Inside i r L := (node_inside h.one l r m a).along (node_inside h.two l r m b) hy
        have u := h.travel l i r m
        have p : Within (localSize i r) d L.x L.v L.w (A.x-B.x) (A.v-B.v) (A.w-B.w) :=
            ⟨j.position,j.action.1,j.width,u.1,action_speed h.pos m e,u.2⟩
        have f := at_peak j.here.1
        cases k with
        | money =>
            rw [innerBoundary,if_neg (by simp),sub_zero]
            apply (p.money hr rr hs).trans
            rw [← mul_assoc]
            exact mul_le_mul_of_nonneg_right
                ((mul_le_mul_of_nonneg_right f (local_price_pos i r)).trans (check_price i r))
                h.pos.le
        | rest =>
            rw [innerBoundary,if_neg (by simp),sub_zero]
            apply le_trans _ (mul_le_mul_of_nonneg_right (check_flow i r).1 h.pos.le)
            exact p.stream f (at_prob j.here.1)
        | head =>
            apply le_trans _ (mul_le_mul_of_nonneg_right (check_flow i r).2 h.pos.le)
            exact p.flow f (abs_F L.x) (h.fee l (u := L.w) j p.w1 rfl hc)

end Occupied

end

end Witsenhausen.Anchor
