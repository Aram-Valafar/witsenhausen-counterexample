import Discharge.Linear
import Discharge.ProjectionOuter
import Discharge.Incident
import Discharge.Series
import Discharge.Screen
import Discharge.SideSound
import Discharge.Middle
import Discharge.Ceiling

/-! The first exterior projection. Normalize costs by the probability above the cut.
The two replacement actions are separated by 7.25, with their switch seven
units beyond the cut. -/

namespace Witsenhausen.Anchor.Discharge.FirstProjection

open MeasureTheory ProbabilityTheory Set Real Fix ProjectionOuter
open SideCheck (val_zero val_max val_min)
open scoped ENNReal

noncomputable section

set_option maxRecDepth 4096
set_option maxHeartbeats 1500000

/- Fixed-point enclosures at scale 2^40. -/

structure Box where
    lo : ℤ
    hi : ℤ

def pt (n : ℤ) : Box := ⟨n,n⟩
def Box.Has (a : Box) (x : ℝ) := val a.lo ≤ x ∧ x ≤ val a.hi

namespace Box

variable {a b : Box} {x y : ℝ}

theorem exactVal (n : ℤ) : (pt n).Has (val n) := ⟨le_rfl, le_rfl⟩
theorem unit : (pt one).Has 1 := val_one ▸ exactVal one
theorem zero : (pt 0).Has 0 := val_zero ▸ exactVal 0

def plus (a b : Box) : Box := ⟨a.lo+b.lo,a.hi+b.hi⟩
def minus (a b : Box) : Box := ⟨a.lo-b.hi,a.hi-b.lo⟩

theorem Has.add (h : a.Has x) (k : b.Has y) : (a.plus b).Has (x+y) := by
    simp only [Has, plus, val_add]
    exact ⟨add_le_add h.1 k.1, add_le_add h.2 k.2⟩

theorem Has.sub (h : a.Has x) (k : b.Has y) : (a.minus b).Has (x-y) := by
    simp only [Has, minus, val_sub]
    exact ⟨sub_le_sub h.1 k.2, sub_le_sub h.2 k.1⟩

def times (a b : Box) : Box :=
    let p := a.lo * b.lo
    let q := a.lo * b.hi
    let r := a.hi * b.lo
    let s := a.hi * b.hi
    ⟨min (min p q) (min r s) / one, -(-max (max p q) (max r s) / one)⟩

private theorem corners {l r u v : ℝ} (h : l ≤ x ∧ x ≤ r) (k : u ≤ y ∧ y ≤ v) :
        min (min (l*u) (l*v)) (min (r*u) (r*v)) ≤ x*y ∧
        x*y ≤ max (max (l*u) (l*v)) (max (r*u) (r*v)) := by
    have aux (c : ℝ) : min (c*u) (c*v) ≤ c*y ∧ c*y ≤ max (c*u) (c*v) := by
        rcases le_total 0 c with d|d
        · exact ⟨min_le_of_left_le (mul_le_mul_of_nonneg_left k.1 d),
            le_max_of_le_right (mul_le_mul_of_nonneg_left k.2 d)⟩
        exact ⟨min_le_of_right_le (mul_le_mul_of_nonpos_left k.2 d),
            le_max_of_le_left (mul_le_mul_of_nonpos_left k.1 d)⟩
    rcases le_total 0 y with d|d
    · exact ⟨min_le_of_left_le ((aux l).1.trans (mul_le_mul_of_nonneg_right h.1 d)),
        le_max_of_le_right ((mul_le_mul_of_nonneg_right h.2 d).trans (aux r).2)⟩
    exact ⟨min_le_of_right_le ((aux r).1.trans (mul_le_mul_of_nonpos_right h.2 d)),
        le_max_of_le_left ((mul_le_mul_of_nonpos_right h.1 d).trans (aux l).2)⟩

theorem Has.mul (h : a.Has x) (k : b.Has y) : (a.times b).Has (x*y) := by
    have o : (0:ℝ) ≤ one := by rw [one_eq]; norm_num
    have m := corners h k
    unfold times Has
    dsimp only
    constructor
    · refine (val_ediv_le _ Fix.one_pos).trans ?_
      simpa only [val_min, ← min_div_div_right o, val_mul] using m.1
    refine le_trans ?_ (le_val_ediv_up _ Fix.one_pos)
    simpa only [val_max, ← max_div_div_right o, val_mul] using m.2

def frac (p d : ℤ) : Box := ⟨p*one/d, -(-(p*one)/d)⟩

theorem rational (p : ℤ) {d : ℤ} (hd : 0 < d) : (frac p d).Has ((p : ℝ)/d) := by
    have k : val (p*one) = (p:ℝ) := by unfold val; push_cast; rw [one_eq]; ring
    exact ⟨(val_ediv_le _ hd).trans_eq (by rw [k]),
        le_trans (le_of_eq (by rw [k])) (le_val_ediv_up _ hd)⟩

def whole (n : ℤ) := pt (n*one)

theorem integer (n : ℤ) : (whole n).Has n := by
    have h : val (n*one) = (n:ℝ) := by unfold val; push_cast; rw [one_eq]; ring
    exact h ▸ exactVal (n*one)

def byInt (a : Box) (d : ℤ) := mk (a.lo/d) (-(-a.hi/d))

theorem Has.byInt (h : a.Has x) {d : ℤ} (hd : 0 < d) : (a.byInt d).Has (x/d) := by
    have p : 0 < (d:ℝ) := by exact_mod_cast hd
    exact ⟨(val_ediv_le _ hd).trans (div_le_div_of_nonneg_right h.1 p.le),
        (div_le_div_of_nonneg_right h.2 p.le).trans (le_val_ediv_up _ hd)⟩

def expon (a : Box) : Box := ⟨expDnN a.lo, expUpN a.hi⟩

theorem Has.exp (h : a.Has x) : a.expon.Has (Real.exp x) :=
    ⟨(expDnN_le _).trans (exp_le_exp.mpr h.1), (exp_le_exp.mpr h.2).trans (le_expUpN _)⟩

def gauss (x : Box) : Box :=
    (mk 438641676112 438641676113).times ((pt 0).minus ((x.times x).byInt 2)).expon

theorem Has.phi (h : a.Has x) : a.gauss.Has (Anchor.phi x) := by
    have p : (mk 438641676112 438641676113).Has (Anchor.phi 0) := by
        norm_num [Has,val]
        constructor <;> linarith only [phi_zero_lt16, phi_zero_gt16]
    rw [phi_exp]
    have g := p.mul (zero.sub ((h.mul h).byInt (d := 2) (by decide))).exp
    norm_num only [Int.cast_ofNat, zero_sub, ← sq] at g
    exact g

end Box

/- Evaluate the normal tail by the positive series for (1/2 - Q x) / φ x.
The numerator recurrence below works over the integers without rounding.
Use a positive exponential in the denominator to preserve relative accuracy. -/

private def oddProd : ℕ → ℕ
    | 0 => 1
    | n+1 => oddProd n * (2*n+3)

private theorem odd_pos (n : ℕ) : 0 < (oddProd n : ℝ) := by
    induction n with
    | zero => norm_num [oddProd]
    | succ n ih => rw [oddProd, Nat.cast_mul]; positivity

private def pol : ℕ → ℝ → ℝ
    | 0, x => x
    | n+1, x => pol n x + x^(2*n+3)/oddProd (n+1)

private theorem deriv_pol (n : ℕ) (x : ℝ) :
        HasDerivAt (pol n) (x*pol n x + 1 - x^(2*n+2)/oddProd n) x := by
    induction n with
    | zero =>
        simp only [pol]
        convert hasDerivAt_id' x using 1
        norm_num [oddProd]
        ring
    | succ n ih =>
        rw [show pol (n+1) = fun x => pol n x + x^(2*n+3)/oddProd (n+1) from rfl]
        apply (ih.add ((hasDerivAt_pow (2*n+3) x).div_const (oddProd (n+1):ℝ))).congr_deriv
        have h := odd_pos n
        rw [show 2*(n+1)+2 = (2*n+3)+1 by omega, pow_succ x (2*n+3),
            show 2*n+3-1 = 2*n+2 by omega, oddProd]
        push_cast
        field_simp
        ring

private theorem tail_series {x : ℝ} (hx : 0 ≤ x) (h : x ≤ 6) :
        let v := 1/2 - phi 0 * pol 66 x / exp (x^2/2)
        v - 1/10^11 ≤ Q x ∧ Q x ≤ v := by
    let n := 66
    let m := 2*n+2
    let f (y : ℝ) := 1/2 - Q y - phi y * pol n y
    have p := odd_pos n
    have der (y : ℝ) : HasDerivAt f (phi y * (y^m/oddProd n)) y := by
        apply (((hasDerivAt_Q y).const_sub (1/2)).sub
            ((hasDerivAt_phi y).mul (deriv_pol n y))).congr_deriv
        unfold m
        ring
    have po (k : ℕ) : pol k 0 = 0 := by
        induction k with
        | zero => rfl
        | succ k ih => simp [pol, ih]
    have f0 : f 0 = 0 := by simp [f, Q_zero, po]
    have a : f 0 ≤ f x := le_of_deriv_Icc hx (fun y _ _ => der y)
        (fun y hy _ => mul_nonneg (phi_pos _).le (by positivity))
    let C := phi 0 / ((m+1)*oddProd n)
    have u (y : ℝ) : HasDerivAt (fun t => C*t^(m+1)-f t)
            (phi 0 * (y^m/oddProd n) - phi y * (y^m/oddProd n)) y := by
        apply (((hasDerivAt_pow (m+1) y).const_mul C).sub (der y)).congr_deriv
        rw [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one]
        unfold C
        field_simp
    have b := le_of_deriv_Icc hx (fun y _ _ => u y)
        (fun y hy _ => sub_nonneg.mpr (mul_le_mul_of_nonneg_right
            (phi_le_zero _) (by positivity)))
    change C*0^(m+1)-f 0 ≤ C*x^(m+1)-f x at b
    rw [zero_pow (Nat.succ_ne_zero _), mul_zero, f0] at b
    rw [f0] at a
    have small : C*x^(m+1) ≤ 1/10^11 := by
        unfold C
        apply le_trans (mul_le_mul (div_le_div_of_nonneg_right phi_zero_lt16.le
            (by positivity)) (pow_le_pow_left₀ hx h (m+1)) (by positivity) (by positivity))
        have e : oddProd 66 =
                37028500103042282036193617665951885040027545526824631321796 * 10^55 +
                6819668512968338481634393678502844088430422210693359375 := by decide +kernel
        norm_num [m,n,e]
    have eq : f x = 1/2 - phi 0 * pol 66 x / exp (x^2/2) - Q x := by
        unfold f n
        rw [phi_exp x, exp_neg]
        ring
    dsimp only
    rw [sub_zero] at b
    have c := (sub_nonneg.mp b).trans small
    rw [eq] at c a
    exact ⟨sub_le_comm.mp c,sub_nonneg.mp a⟩

private def arg (i : ℤ) : ℝ := i / 100000

private def num (i : ℤ) : ℕ → ℤ
    | 0 => i
    | n+1 => num i n * (2*n+3 : ℕ) * 100000^2 + i^(2*n+3)

private def den (n : ℕ) : ℤ := oddProd n * (100000:ℤ)^(2*n+1)

private theorem num_eq (i : ℤ) (n : ℕ) :
        (num i n : ℝ) = pol n (arg i) * den n := by
    induction n with
    | zero => norm_num [den, num, pol, arg, oddProd]
    | succ n ih =>
        have h := odd_pos (n+1)
        have d : (den (n+1):ℝ) = den n * ((2*n+3:ℕ):ℝ) * 100000^2 := by
            simp only [den, oddProd, Int.cast_mul, Int.cast_natCast, Nat.cast_mul,
                Int.cast_pow, Int.cast_ofNat, show 2*(n+1)+1 = 2*n+1+2 by omega,
                pow_add (100000:ℝ) (2*n+1) 2]
            ring
        rw [num, pol, Int.cast_add, Int.cast_mul, Int.cast_mul, ih, add_mul]
        congr 1
        · rw [d]; push_cast; ring
        simp only [den, arg, Int.cast_mul, Int.cast_natCast, Int.cast_pow, Int.cast_ofNat,
            show 2*(n+1)+1 = 2*n+3 by omega, div_pow]
        field_simp

private def normalAt (i : ℤ) : Box :=
    let x := Box.frac i 100000
    let e := ((x.times x).byInt 2).expon
    let p := (Box.mk 438641676112 438641676113).times (Box.frac (num i 66) (den 66))
    let r := Box.mk (divDn (max 0 p.lo) (max one e.hi)) (divUp p.hi (max one e.lo))
    (Box.mk (one/2-11) (one/2)).minus r

private theorem arg_mem (i : ℤ) : (Box.frac i 100000).Has (arg i) := by
    simpa only [Int.cast_ofNat, arg] using Box.rational i (d := 100000) (by decide)

private theorem normalAt_ok {i : ℤ} (hi : 0 ≤ i) (hu : i ≤ 600000) :
        (normalAt i).Has (Q (arg i)) := by
    let x := arg i
    have hx : 0 ≤ x := by unfold x arg; positivity
    have ux : x ≤ 6 := by
        have h : (i:ℝ) ≤ 600000 := by exact_mod_cast hu
        unfold x arg
        linarith
    let X := Box.frac i 100000
    let E := ((X.times X).byInt 2).expon
    have em : E.Has (exp (x^2/2)) := by
        have u := (((arg_mem i).mul (arg_mem i)).byInt (d := 2) (by decide)).exp
        rw [Int.cast_ofNat, ← sq] at u
        exact u
    have pc : (Box.mk 438641676112 438641676113).Has (phi 0) := by
        norm_num [Box.Has,val]
        constructor <;> linarith only [phi_zero_lt16, phi_zero_gt16]
    have pd : 0 < den 66 := by decide +kernel
    have pm := Box.rational (num i 66) pd
    rw [num_eq, mul_div_cancel_right₀ _ (ne_of_gt (show (0:ℝ) < den 66 by exact_mod_cast pd))]
        at pm
    let P := (Box.mk 438641676112 438641676113).times
        (Box.frac (num i 66) (den 66))
    have p : P.Has (phi 0*pol 66 x) := pc.mul pm
    have pn (j : ℕ) : 0 ≤ pol j x := by
        induction j with
        | zero => exact hx
        | succ j ih =>
            rw [pol]
            exact add_nonneg ih (div_nonneg (pow_nonneg hx _) (odd_pos _).le)
    have v := mul_nonneg (phi_pos 0).le (pn 66)
    let R := Box.mk (divDn (max 0 P.lo) (max one E.hi)) (divUp P.hi (max one E.lo))
    have m : R.Has (phi 0*pol 66 x / exp (x^2/2)) := by
        have e : 1 ≤ exp (x^2/2) := one_le_exp (by positivity)
        have t (a : ℤ) : 0 < max one a := one_pos.trans_le (le_max_left _ _)
        constructor
        · refine (divDn_le _ (t E.hi)).trans ?_
          rw [val_max, val_zero, val_max, val_one]
          exact div_le_div₀ v (max_le v p.1) (exp_pos _) (le_max_of_le_right em.2)
        refine le_trans ?_ (le_divUp _ (t E.lo))
        rw [val_max, val_one]
        exact div_le_div₀ (v.trans p.2) p.2 (by positivity) (max_le e em.1)
    have h := tail_series hx ux
    change 1/2-phi 0*pol 66 x / exp (x^2/2)-1/10^11 ≤ Q x ∧
        Q x ≤ 1/2-phi 0*pol 66 x / exp (x^2/2) at h
    have c : (Box.mk (one/2-11) (one/2)).Has
            (Q x+phi 0*pol 66 x / exp (x^2/2)) := by
        norm_num [Box.Has,val,one]
        constructor <;> linarith only [h.1,h.2]
    have a := c.sub m
    rw [add_sub_cancel_right] at a
    exact a

private def normal (i : ℤ) : Box :=
    if i < 0 then (pt one).minus (normalAt (-i)) else normalAt i

private theorem normal_ok {i : ℤ} (hl : -600000 ≤ i) (hu : i ≤ 600000) :
        (normal i).Has (Q (arg i)) := by
    unfold normal
    split
    · have t := normalAt_ok (i := -i) (by omega) (by omega)
      rw [show arg (-i) = -arg i by simp [arg, neg_div],
          ← sub_eq_of_eq_add' (Q_add_Q_neg _).symm] at t
      simpa using Box.unit.sub t
    exact normalAt_ok (by omega) hu

/- Use the local moment constraints to dominate the density on each observation
interval. The endpoint of the interval bounds the exponential remainder. -/

section Observations

variable {x y w l r m c v : ℝ} {a : Point}

private theorem exp_bounds (hy : 0 ≤ y) (hx : x ≤ w) (hw : 0 < w) :
        x * (exp (y*x) - 1) ≤ x^2 * ((exp (y*w) - 1) / w) ∧
        exp (y*x) - 1 - y*x ≤ x^2 * ((exp (y*w) - 1 - y*w) / w^2) := by
    have first (a : ℝ) : exp (y*a) - 1 = a * ∫ t in (0:ℝ)..y, exp (t*a) := by
        rw [← intervalIntegral.integral_const_mul,
            intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun t => exp (t*a))]
        · simp
        · intro t _
          convert ((hasDerivAt_id' t).mul_const a).exp using 1
          ring
        · exact Continuous.intervalIntegrable (by fun_prop) _ _
    have second (a : ℝ) :
            exp (y*a) - 1 - y*a = a^2 * ∫ t in (0:ℝ)..y, (y-t)*exp (t*a) := by
        rw [← intervalIntegral.integral_const_mul,
            intervalIntegral.integral_eq_sub_of_hasDerivAt
                (f := fun t => ((y-t)*a+1)*exp (t*a))]
        · simp
          ring
        · intro t _
          convert ((((hasDerivAt_id' t).const_sub y).mul_const a).add_const 1).mul
              ((hasDerivAt_id' t).mul_const a).exp using 1
          ring
        · exact Continuous.intervalIntegrable (by fun_prop) _ _
    constructor
    · rw [first x, first w, mul_div_cancel_left₀ _ hw.ne', ← mul_assoc, ← sq]
      apply mul_le_mul_of_nonneg_left _ (sq_nonneg x)
      apply intervalIntegral.integral_mono_on hy
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      exact fun t ht => exp_le_exp.mpr (mul_le_mul_of_nonneg_left hx ht.1)
    · rw [second x, second w, mul_div_cancel_left₀ _ (pow_ne_zero 2 hw.ne')]
      apply mul_le_mul_of_nonneg_left _ (sq_nonneg x)
      apply intervalIntegral.integral_mono_on hy
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      exact fun t ht => mul_le_mul_of_nonneg_left
          (exp_le_exp.mpr (mul_le_mul_of_nonneg_left hx ht.1)) (sub_nonneg.mpr ht.2)

private theorem translate (y t c : ℝ) :
        phi (y-t) = phi (y-c) * exp ((y-c)*(t-c) - (t-c)^2/2) := by
    rw [phi_exp (y-t), phi_exp (y-c), mul_assoc, ← exp_add]
    ring_nf

private theorem density_upper (ha : Point.Local m l r c v y a) (hy : c ≤ y)
        (hw : 0 < w) (hr : r-c ≤ w) (hm : 0 ≤ m) {V : ℝ} (hv : v ≤ V) :
        a.p ≤ m * ProjectionOuter.density (y-c) w V := by
    let p := phi (y-c)
    let k := (exp ((y-c)*w) - 1 - (y-c)*w) / w^2
    have pk : 0 ≤ p*k := mul_nonneg (phi_pos _).le
        (div_nonneg (by linarith [add_one_le_exp ((y-c)*w)]) (sq_nonneg _))
    have h := ha.moments 1 0 (p-p*(y-c)*c) (p*(y-c)) (p*k) (by
        intro t ht
        simp only [one_mul, zero_mul, add_zero]
        rw [translate y t c]
        have e := (exp_bounds (sub_nonneg.mpr hy)
            (show t-c ≤ w by linarith [ht.2]) hw).2
        have f : exp ((y-c)*(t-c)-(t-c)^2/2) ≤ 1+(y-c)*(t-c)+k*(t-c)^2 := by
            apply le_trans (exp_le_exp.mpr (sub_le_self _ (by positivity)))
            unfold k
            linarith
        exact (mul_le_mul_of_nonneg_left f (phi_pos _).le).trans_eq (by unfold p; ring))
    simp only [one_mul, zero_mul, add_zero, sub_add_cancel] at h
    unfold ProjectionOuter.density
    change a.p ≤ m * (p * (1+k*V))
    apply h.trans
    apply mul_le_mul_of_nonneg_left _ hm
    linarith only [mul_le_mul_of_nonneg_left hv pk]

private theorem mean_lower (ha : Point.Local m l r c v y a) (hy : r ≤ y)
        (hc : c ≤ r) : c ≤ a.m := by
    have h := ha.moments c (-1) (phi (y-c)*c) (-(phi (y-c))) 0 (by
        intro t ht
        have hty : 0 ≤ y-t := by linarith [ht.2]
        have hcy : 0 ≤ y-c := by linarith
        rcases le_total t c with h | h
        · have z : phi (y-t) ≤ phi (y-c) := phi_mono (by
              rw [abs_of_nonneg hty, abs_of_nonneg hcy]
              linarith)
          linarith only [mul_le_mul_of_nonneg_left z (sub_nonneg.mpr h)]
        · have z : phi (y-c) ≤ phi (y-t) := phi_mono (by
              rw [abs_of_nonneg hty, abs_of_nonneg hcy]
              linarith)
          linarith only [mul_le_mul_of_nonneg_left z (sub_nonneg.mpr h)])
    apply le_of_mul_le_mul_left _ ha.pos
    linarith only [h]

private theorem pair_sum {a b z : Point} (ha : 0 < a.p) (hb : 0 < b.p) (hz : 0 < z.p) :
        (a.add b).pair z ≤ a.pair z + b.pair z := by
    have hab := add_pos ha hb
    have j : (z.m-(a.add b).m)^2 * (a.p+b.p) ≤
            (z.m-a.m)^2*a.p+(z.m-b.m)^2*b.p := by
        apply le_of_mul_le_mul_right _ hab
        rw [mul_assoc, ← sq, ← mul_pow]
        unfold Point.add
        dsimp
        rw [sub_mul, div_mul_cancel₀ _ hab.ne']
        linarith only [mul_nonneg (mul_pos ha hb).le (sq_nonneg (a.m-b.m))]
    unfold Point.pair inward
    change _ / (a.p+b.p+z.p) ≤ _ + _
    rw [div_le_iff₀ (by positivity)]
    have first : (z.m-a.m)^2*a.p*z.p ≤
            (z.m-a.m)^2*a.p*z.p/(a.p+z.p)*(a.p+b.p+z.p) := by
        nth_rw 1 [← div_mul_cancel₀ ((z.m-a.m)^2*a.p*z.p) (add_pos ha hz).ne']
        exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    have last : (z.m-b.m)^2*b.p*z.p ≤
            (z.m-b.m)^2*b.p*z.p/(b.p+z.p)*(a.p+b.p+z.p) := by
        nth_rw 1 [← div_mul_cancel₀ ((z.m-b.m)^2*b.p*z.p) (add_pos hb hz).ne']
        exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    change (z.m-(a.add b).m)^2*(a.p+b.p)*z.p ≤ _
    linarith only [mul_le_mul_of_nonneg_right j hz.le, first, last]

private theorem fee_pair {a b : Point} (ha : 0 < a.p) (hb : 0 < b.p) (x : ℝ) :
        a.square x + b.square x = a.pair b + (a.add b).square x := by
    unfold Point.square Point.pair Point.add inward
    dsimp
    field_simp
    ring

private theorem fee_le (i : Insertion) (y : ℝ) (ha : 0 < a.p) :
        i.fee y a ≤ a.pair (i.near y) + a.pair (i.far y) + (i.near y).pair (i.far y) := by
    have hn : 0 < (i.near y).p := mul_pos (Anchor.source_Ioo (by linarith)) (phi_pos _)
    have hf : 0 < (i.far y).p := mul_pos (Anchor.source_Ioi _) (phi_pos _)
    unfold Insertion.fee Insertion.average
    dsimp only
    rw [fee_pair ha hn, add_assoc, fee_pair (add_pos ha hn) hf]
    simp only [Point.square, sub_self, zero_pow (by decide : 2 ≠ 0), mul_zero, add_zero,
        add_assoc]
    exact add_le_add le_rfl (pair_sum ha hn hf)

/-- Bound the overlap of the remote population with the new signal by
a wider Gaussian centered 5.6875 units behind the signal. -/
private theorem remote_pair_kernel {d : ℝ} (hd : 11.375 ≤ d) (x : ℝ) :
        d^2 * (18 * (phi 0 * exp (-((x+d)^2/4+x^2/4)))) ≤
            0.000224 * phi ((x+5.6875)/2) := by
    have t : d^2 ≤ 129.390625 * exp ((d^2-129.390625)/16) := by
        nlinarith [add_one_le_exp ((d^2-129.390625)/16)]
    have e : (d^2-129.390625)/16 + -((x+d)^2/4+x^2/4) ≤
            -16.173828125 + -(((x+5.6875)/2)^2/2) := by
        nlinarith only [sq_nonneg (x+5.6875+(d-11.375)*2/3), sq_nonneg (d-11.375), hd]
    have u : exp (-16.173828125) ≤ 0.000000095 := by exp_bound
    have p := phi_pos 0
    calc
        _ ≤ 129.390625 * exp ((d^2-129.390625)/16) * (18 * (phi 0 * exp (-((x+d)^2/4+x^2/4)))) :=
            mul_le_mul_of_nonneg_right t (by positivity)
        _ = 129.390625 * 18 * phi 0 * exp ((d^2-129.390625)/16 + -((x+d)^2/4+x^2/4)) := by
            rw [exp_add]
            ring
        _ ≤ 129.390625 * 18 * phi 0 * exp (-16.173828125 + -(((x+5.6875)/2)^2/2)) :=
            mul_le_mul_of_nonneg_left (exp_le_exp.mpr e) (by positivity)
        _ ≤ _ := by
            rw [exp_add, phi_exp ((x+5.6875)/2)]
            linarith only [mul_le_mul_of_nonneg_right u
                (mul_pos p (exp_pos (-(((x+5.6875)/2)^2/2)))).le,
                mul_pos p (exp_pos (-(((x+5.6875)/2)^2/2)))]

private theorem remote_pair {a b z x : ℝ} {p : Point} (h : pooled a b (x+z) p)
        (hd : 11.375 ≤ z-b) {B : ℝ} (hB : 0.0031 ≤ B) :
        inward p.p (B * phi x) (z-p.m) ≤ B * (0.000112 * phi ((x+5.6875)/2)) := by
    have hp := h.pos
    have hb : 0 < B := by linarith
    have hx := phi_pos x
    have hm : p.p ≤ 18^2 * B * phi (x+(z-p.m)) := by
        rw [show x+(z-p.m) = x+z-p.m by ring]
        exact h.density.trans (mul_le_mul_of_nonneg_right
            (measureReal_le_one.trans (by linarith)) (phi_pos _).le)
    let K := 18 * (phi 0 * exp (-((x+(z-p.m))^2/4+x^2/4)))
    have pk : p.p * (B*phi x) ≤ (B*K)^2 := by
        refine (mul_le_mul_of_nonneg_right hm (by positivity : 0 ≤ B*phi x)).trans_eq ?_
        unfold K
        rw [phi_exp (x+(z-p.m)), phi_exp x, mul_pow B, mul_pow (18:ℝ),
            mul_pow (phi 0), sq (exp _), ← exp_add]
        rw [show -((x+(z-p.m))^2/4+x^2/4) + -((x+(z-p.m))^2/4+x^2/4) =
            -((x+(z-p.m))^2/2) + -(x^2/2) by ring, exp_add]
        ring
    have k0 : 0 ≤ B*K := by
        unfold K
        have := phi_pos 0
        positivity
    have t : 2*(p.p * (B*phi x)) ≤ B*K * (p.p + B*phi x) := by
        apply le_of_sq_le_sq _ (by positivity)
        linarith only [mul_le_mul_of_nonneg_right pk (by positivity : 0 ≤ (p.p+B*phi x)^2),
            mul_nonneg (mul_pos hp (mul_pos hb hx)).le (sq_nonneg (p.p-B*phi x))]
    have u := remote_pair_kernel (d := z-p.m) (by linarith [h.end_le]) x
    unfold inward
    calc
        _ ≤ (z-p.m)^2 * (B*K) / 2 := by
            rw [div_le_iff₀ (by positivity)]
            linarith only [mul_le_mul_of_nonneg_left t (sq_nonneg (z-p.m))]
        _ = B * ((z-p.m)^2 * K) / 2 := by ring
        _ ≤ _ := by unfold K; linarith only [mul_le_mul_of_nonneg_left u hb.le]

end Observations

private def mass (q : Slice) := source.real (Ioo q.a q.b)

private structure Frame (q : Slice) (w : ℝ) : Prop extends FirstBase q where
    span : w ∈ Ioc (0:ℝ) 1
    width : q.r-q.mean ≤ w
    lower : q.mean-q.l ≤ 0.67
    variance : q.variance ≤ 0.157*w^2

private def fee (q : Slice) (D x : ℝ) :=
    ⨆ a : {a // Point.Local (mass q) q.l q.r q.mean q.variance (x+q.mean) a},
        ENNReal.ofReal (inward a.val.p (survival q.b*phi (x-D)) (q.mean+D-a.val.m))

private def factor (w x : ℝ) := 1+0.157*(exp (x*w)-1-x*w)

private theorem factor_ge {x w : ℝ} : 1 ≤ factor w x := by
    unfold factor
    linarith only [add_one_le_exp (x*w)]

private theorem factor_mono {x y w : ℝ} (hw : 0 < w) (hx : 0 ≤ x) (hy : x ≤ y) :
        factor w x ≤ factor w y := by
    have h := mul_le_mul_of_nonneg_right (one_le_exp (mul_nonneg hx hw.le))
        (mul_nonneg (sub_nonneg.mpr hy) hw.le)
    have e := mul_le_mul_of_nonneg_left (add_one_le_exp ((y-x)*w)) (exp_pos (x*w)).le
    rw [← exp_add,show x*w+(y-x)*w = y*w by ring] at e
    unfold factor
    linarith only [h,e]

variable {q : Slice} {w D : ℝ}

private theorem fee_dom (f : Frame q w) (hd : 6.25 ≤ D) {x z : ℝ}
        (hx : 2 ≤ x) (hz : x ≤ z) (t : ℝ) :
        fee q D x ≤ ENNReal.ofReal
            (mass q * ((D*t)^2 * factor w z) * phi x +
             survival q.b * (D*(1-t))^2 * phi (x-D)) := by
    refine iSup_le fun ⟨a,h⟩ => ENNReal.ofReal_le_ofReal ?_
    have M : 0 < mass q := Anchor.source_Ioo f.eligible.ordered
    have B : 0 < survival q.b := Anchor.source_Ioi _
    have F : 1 ≤ factor w z := factor_ge
    have hw := f.span.1
    have h0 : 0 ≤ x := by linarith
    have p : a.p ≤ mass q * (phi x * factor w z) := by
        have j := density_upper h (by linarith) hw f.width M.le f.variance
        rw [add_sub_cancel_right,ProjectionOuter.density] at j
        apply j.trans
        refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left ?_ (phi_pos _).le) M.le
        rw [show 1 + (exp (x*w)-1-x*w)/w^2*(0.157*w^2) = factor w x by
            unfold factor; field_simp]
        exact factor_mono hw h0 hz
    have l := mean_lower h (by linarith only [hx,f.width,f.span.2]) f.eligible.average.2
    have r : 0 ≤ q.mean+D-a.m := by linarith only [h.end_le,hd,f.width,f.span.2]
    have n := mul_pos B (phi_pos (x-D))
    let d := q.mean+D-a.m
    have s : d^2 ≤ D^2 := pow_le_pow_left₀ r (by linarith) 2
    have key := Point.pair_le ⟨a.p,0⟩ ⟨survival q.b*phi (x-D),d⟩ h.pos n.le (d*t)
    simp only [Point.pair, Point.square, sub_zero] at key
    apply key.trans
    have j : 0 ≤ mass q * (phi x * factor w z) := h.pos.le.trans p
    linarith only [mul_le_mul_of_nonneg_right p (sq_nonneg (d*t)),
        mul_le_mul_of_nonneg_left s (mul_nonneg j (sq_nonneg t)),
        mul_le_mul_of_nonneg_left s (mul_nonneg n.le (sq_nonneg (1-t)))]

private theorem fee_cell (f : Frame q w) (hd : 6.25 ≤ D) {a b : ℝ}
        (ha : 2 ≤ a) (hb : a ≤ b) (t : ℝ) :
        (∫⁻ x in Ioc a b, fee q D x) ≤ ENNReal.ofReal
            (mass q * ((D*t)^2 * factor w b * (Q a-Q b)) +
             survival q.b * ((D*(1-t))^2 * (Q (a-D)-Q (b-D)))) := by
    have M : 0 < mass q := Anchor.source_Ioo f.eligible.ordered
    have B : 0 < survival q.b := Anchor.source_Ioi _
    have F : 0 ≤ factor w b := zero_le_one.trans factor_ge
    have i := phi_integrable.integrableOn (s := Ioc a b) |>.const_mul
        (mass q * ((D*t)^2 * factor w b))
    have j := (phi_integrable.comp_sub_right D).integrableOn (s := Ioc a b)
        |>.const_mul (survival q.b * (D*(1-t))^2)
    refine le_trans ?_ (le_of_eq (ofReal_integral_eq_lintegral_ofReal (i.add j)
        (.of_forall fun x => ?_)).symm |>.trans ?_)
    · apply lintegral_mono_ae
      filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
      exact fee_dom f hd (ha.trans hx.1.le) hx.2 t
    · have := phi_pos x
      have := phi_pos (x-D)
      simp only [Pi.add_apply]
      positivity
    simp only [Pi.add_apply]
    rw [integral_add i j, integral_const_mul, integral_const_mul,
        ← intervalIntegral.integral_of_le hb, ← intervalIntegral.integral_of_le hb,
        intervalIntegral.integral_comp_sub_right, integral_phi hb,
        integral_phi (sub_le_sub hb le_rfl)]
    exact le_of_eq (by congr 1; ring)

private theorem gauss_left (d t : ℝ) :
        (∫ x in Iic t, phi (x-d)) = Q (d-t) := by
    have e (x : ℝ) : (Iic t).indicator (fun y => phi (y-d)) x =
            (Iic (-(d-t))).indicator phi (x-d) := by
        simp only [indicator,mem_Iic]
        split_ifs <;> first | rfl | linarith
    rw [← integral_indicator measurableSet_Iic, funext e, integral_sub_right_eq_self,
        integral_indicator measurableSet_Iic, ← noise_real_eq, noise_Iic_neg]

private theorem gauss_right (d t : ℝ) :
        (∫ x in Ioi t, phi (x-d)) = Q (t-d) := by
    have e (x : ℝ) : (Ioi t).indicator (fun y => phi (y-d)) x =
            (Ioi (t-d)).indicator phi (x-d) := by
        simp only [indicator,mem_Ioi]
        split_ifs <;> first | rfl | linarith
    rw [← integral_indicator measurableSet_Ioi, funext e, integral_sub_right_eq_self,
        integral_indicator measurableSet_Ioi, ← noise_real_eq, noise_Ioi]

private theorem fee_left (f : Frame q w) (hd : 6.25 ≤ D) :
        (∫⁻ x in Iic (2:ℝ), fee q D x) ≤
            ENNReal.ofReal (survival q.b * ((D+0.67)^2*Q (D-2))) := by
    have B : 0 < survival q.b := Anchor.source_Ioi _
    have i := ((phi_integrable.comp_sub_right D).const_mul
        (survival q.b*(D+0.67)^2)).integrableOn (s := Iic 2)
    rw [← mul_assoc, ← gauss_left, ← integral_const_mul,
        ofReal_integral_eq_lintegral_ofReal i (.of_forall (fun x => by
            have := phi_pos (x-D); positivity))]
    apply lintegral_mono
    intro x
    refine iSup_le fun ⟨a,h⟩ => ENNReal.ofReal_le_ofReal ?_
    have p := phi_pos (x-D)
    have s : (q.mean+D-a.m)^2 ≤ (D+0.67)^2 :=
        pow_le_pow_left₀ (by linarith [f.span.2,f.width,h.end_le])
            (by linarith [f.lower,h.left]) 2
    have j := Point.pair_le a ⟨survival q.b*phi (x-D),q.mean+D⟩ h.pos (mul_pos B p).le a.m
    simp only [Point.pair,Point.square,sub_self, zero_pow (by decide : 2 ≠ 0),
        mul_zero,zero_add,sub_sq_comm a.m (q.mean+D)] at j
    linarith only [j,mul_le_mul_of_nonneg_right s (mul_pos B p).le]

private theorem fee_right (f : Frame q w) (hd : 6.25 ≤ D) :
        (∫⁻ x in Ioi (5.5:ℝ), fee q D x) ≤
            ENNReal.ofReal (mass q * (D^2*Q (5.5-w))) := by
    have B : 0 < survival q.b := Anchor.source_Ioi _
    have M : 0 < mass q := Anchor.source_Ioo f.eligible.ordered
    have i := ((phi_integrable.comp_sub_right w).const_mul
        (mass q*D^2)).integrableOn (s := Ioi 5.5)
    rw [← mul_assoc, ← gauss_right, ← integral_const_mul,
        ofReal_integral_eq_lintegral_ofReal i (.of_forall (fun x => by
            have := phi_pos (x-w); positivity))]
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    refine iSup_le fun ⟨a,h⟩ => ENNReal.ofReal_le_ofReal ?_
    have p := phi_pos (x-D)
    have l := mean_lower h (by linarith [mem_Ioi.mp hx,f.span.2,f.width]) f.eligible.average.2
    have s : (q.mean+D-a.m)^2 ≤ D^2 :=
        pow_le_pow_left₀ (by linarith [f.span.2,f.width,h.end_le]) (by linarith) 2
    have j := Point.pair_le a ⟨survival q.b*phi (x-D),q.mean+D⟩ h.pos (mul_pos B p).le (q.mean+D)
    simp only [Point.pair,Point.square,sub_self, zero_pow (by decide : 2 ≠ 0),
        mul_zero,add_zero] at j
    have r : a.p ≤ mass q*phi (x-w) := h.density.trans (mul_le_mul_of_nonneg_left
        (phi_anti (by linarith [mem_Ioi.mp hx,f.span.2]) (by linarith [h.end_le,f.width])) M.le)
    linarith only [j,mul_le_mul_of_nonneg_left s h.pos.le,
        mul_le_mul_of_nonneg_right r (sq_nonneg D)]

/- Each observation interval has a constant estimator t. Its two squared
errors give separate coefficients of the local and tail masses. -/

/- The trial estimator is constant on 28 cells of length 1/8 from 2 through 5.5.
The list stores the cells in descending order. The two sums separately charge
the mass of the retained band and the mass above the cut. -/
private def edge (i : ℕ) : ℤ := 200000 + i*12500

private def coeff (W U t : ℤ) (i : ℕ) : Box × Box :=
    let a := edge i
    let b := edge (i+1)
    let d := Box.frac U 100000
    let p := d.times (pt t)
    let r := d.times ((pt one).minus (pt t))
    let u := (Box.frac b 100000).times (Box.frac W 100000)
    let k := (pt one).plus ((Box.frac 157 1000).times ((u.expon.minus (pt one)).minus u))
    (((p.times p).times k).times ((normal a).minus (normal b)),
     (r.times r).times ((normal (a-U)).minus (normal (b-U))))

private theorem factor_ok (W u : ℤ) :
        let z := (Box.frac u 100000).times (Box.frac W 100000)
        ((pt one).plus ((Box.frac 157 1000).times ((z.expon.minus (pt one)).minus z))).Has
            (factor (arg W) (arg u)) := by
    have h := (arg_mem u).mul (arg_mem W)
    have g : (Box.frac 157 1000).Has 0.157 := by
        norm_num [Box.frac,Box.Has,val,one]
    exact Box.unit.add (g.mul ((h.exp.sub Box.unit).sub h))

private theorem arg_le {i j : ℤ} (h : i ≤ j) : arg i ≤ arg j := by unfold arg; gcongr

private theorem cell_bound {W U : ℤ} (f : Frame q (arg W))
        (hd : 625000 ≤ U) (hu : U ≤ 800000) (t : ℤ) (i : ℕ) (hi : i < 28) :
        let p := coeff W U t i
        let a := arg (edge i)
        let b := arg (edge (i+1))
        let cost := mass q * val p.1.hi + survival q.b * val p.2.hi
        0 ≤ cost ∧ (∫⁻ x in Ioc a b, fee q (arg U) x) ≤ ENNReal.ofReal cost := by
    intro p a b cost
    have m : 0 < mass q := Anchor.source_Ioo f.eligible.ordered
    have n : 0 < survival q.b := Anchor.source_Ioi _
    have ha : 2 ≤ a := (show 2 ≤ arg 200000 by norm_num [arg]).trans
        (arg_le (by unfold edge; omega))
    have ab : a ≤ b := arg_le (by unfold edge; omega)
    have d : 6.25 ≤ arg U := (show 6.25 ≤ arg 625000 by norm_num [arg]).trans (arg_le hd)
    have bound := fee_cell f d ha ab (val t)
    have e (j : ℕ) (hj : j ≤ 28) :
            (normal (edge j)).Has (Q (arg (edge j))) ∧
            (normal (edge j-U)).Has (Q (arg (edge j)-arg U)) := by
        rw [show arg (edge j)-arg U = arg (edge j-U) by unfold arg; push_cast; ring]
        constructor <;> apply normal_ok <;> unfold edge <;> omega
    have x := e i hi.le
    have y := e (i+1) hi
    have u := (arg_mem U).mul (Box.exactVal t)
    have v := (arg_mem U).mul (Box.unit.sub (Box.exactVal t))
    have j := (((u.mul u).mul (factor_ok W (edge (i+1)))).mul (x.1.sub y.1)).2
    have k := ((v.mul v).mul (x.2.sub y.2)).2
    have r := add_le_add (mul_le_mul_of_nonneg_left j m.le) (mul_le_mul_of_nonneg_left k n.le)
    simp only [← sq] at r
    refine ⟨le_trans ?_ r,bound.trans (ENNReal.ofReal_le_ofReal r)⟩
    have s : 0 ≤ factor (arg W) (arg (edge (i+1))) := zero_le_one.trans factor_ge
    have g := sub_nonneg.mpr (Q_anti ab)
    have h := sub_nonneg.mpr (Q_anti (sub_le_sub ab (le_refl (arg U))))
    unfold a b at g h
    positivity

private structure Trial where
    U : ℤ
    A : ℤ
    C : ℤ
    weights : List ℤ

private def cumulative (W U : ℤ) : List ℤ → ℤ × ℤ
    | [] =>
        let x := (Box.frac U 100000).plus (Box.frac 67 100)
        (0,((x.times x).times (normal (U-200000))).hi)
    | t::ts =>
        let p := cumulative W U ts
        let z := coeff W U t ts.length
        (p.1 + z.1.hi, p.2 + z.2.hi)

private def valid (W : ℤ) (p : Trial) : Bool :=
    let v := cumulative W p.U p.weights
    let d := Box.frac p.U 100000
    let k := ((d.times d).times (normal (550000-W))).hi
    decide (625000 ≤ p.U ∧ p.U ≤ 800000 ∧ 0 < W ∧ W ≤ 100000 ∧
        p.weights.length = 28 ∧ 0 ≤ p.A ∧ 0 ≤ p.C ∧
        v.1+k ≤ (Box.frac p.A 1000000).lo ∧ v.2 ≤ (Box.frac p.C 1000000).lo)

private theorem cumulative_bound {W U : ℤ} (f : Frame q (arg W))
        (hd : 625000 ≤ U) (hu : U ≤ 800000) (ts : List ℤ) (ht : ts.length ≤ 28) :
        let p := cumulative W U ts
        let cost := mass q * val p.1 + survival q.b * val p.2
        0 ≤ cost ∧ (∫⁻ x in Iic (arg (edge ts.length)), fee q (arg U) x) ≤
            ENNReal.ofReal cost := by
    induction ts with
    | nil =>
        have d : 6.25 ≤ arg U := (show 6.25 ≤ arg 625000 by norm_num [arg]).trans (arg_le hd)
        have b : 0 < survival q.b := Anchor.source_Ioi _
        have g : (Box.frac 67 100).Has 0.67 := by norm_num [Box.frac, Box.Has, one, val]
        have x := (arg_mem U).add g
        have k := normal_ok (i := U-200000) (by omega) (by omega)
        rw [show arg (U-200000) = arg U-2 by unfold arg; push_cast; ring] at k
        have a := mul_le_mul_of_nonneg_left ((x.mul x).mul k).2 b.le
        rw [← sq] at a
        have e : arg (edge 0) = 2 := by norm_num [edge,arg]
        simp only [List.length_nil, e, cumulative, val_zero, mul_zero, zero_add]
        exact ⟨(mul_nonneg b.le (mul_nonneg (sq_nonneg _) (Q_nn _))).trans a,
            (fee_left f d).trans (ENNReal.ofReal_le_ofReal a)⟩
    | cons t ts ih =>
        rw [List.length_cons] at ht
        obtain ⟨z,j⟩ := ih (by omega)
        obtain ⟨y,k⟩ := cell_bound f hd hu t ts.length ht
        have a := add_le_add j k
        rw [← lintegral_union measurableSet_Ioc (Iic_disjoint_Ioc le_rfl),
            Iic_union_Ioc_eq_Iic (arg_le (by unfold edge; omega)), ← ENNReal.ofReal_add z y] at a
        simp only [cumulative,List.length_cons,val_add]
        refine ⟨by linarith only [z,y],a.trans (ENNReal.ofReal_le_ofReal (by linarith))⟩

private def micro (i : ℤ) : ℝ := i/1000000

private theorem micro_mem (i : ℤ) : (Box.frac i 1000000).Has (micro i) := by
    simpa only [Int.cast_ofNat, micro] using Box.rational i (d := 1000000) (by decide)

private theorem total_fee {W : ℤ} {p : Trial} (f : Frame q (arg W))
        (c : valid W p = true) :
        (∫⁻ x, fee q (arg p.U) x) ≤
            ENNReal.ofReal (mass q * micro p.A + survival q.b * micro p.C) := by
    simp only [valid,decide_eq_true_eq] at c
    obtain ⟨hd,hu,hw,hW,l,_,_,am,ac⟩ := c
    have B : 0 < survival q.b := Anchor.source_Ioi _
    have M : 0 < mass q := Anchor.source_Ioo f.eligible.ordered
    obtain ⟨z,j⟩ := cumulative_bound f hd hu p.weights l.le
    rw [l,show arg (edge 28) = 5.5 by norm_num [arg,edge]] at j
    have d : 6.25 ≤ arg p.U :=
        (show 6.25 ≤ arg 625000 by norm_num [arg]).trans (arg_le hd)
    have a := add_le_add j (fee_right f d)
    rw [← lintegral_union measurableSet_Ioi (Iic_disjoint_Ioi le_rfl),
        Iic_union_Ioi, Measure.restrict_univ,
        ← ENNReal.ofReal_add z (mul_nonneg M.le (mul_nonneg (sq_nonneg _) (Q_nn _)))] at a
    refine a.trans (ENNReal.ofReal_le_ofReal ?_)
    have k := normal_ok (i := 550000-W) (by omega) (by omega)
    rw [show arg (550000-W) = 5.5-arg W by unfold arg; push_cast; ring] at k
    have e := (((arg_mem p.U).mul (arg_mem p.U)).mul k).2
    rw [← sq] at e
    have m := (val_le am).trans (micro_mem p.A).1
    rw [val_add] at m
    linarith only [mul_le_mul_of_nonneg_left m M.le,mul_le_mul_of_nonneg_left e M.le,
        mul_le_mul_of_nonneg_left ((val_le ac).trans (micro_mem p.C).1) B.le]

/- The estimator entries run from right to left, in steps of 1/8. -/

private def trial0 : Trial :=
    ⟨675000, 6662, 29061,
        [1099505922060, 1099498610013, 1099481911427, 1099443756903, 1099356535566,
         1099157067241, 1098700802084, 1097657369618, 1095274038266, 1089849080210,
         1077606289208, 1050523140287, 993205476176, 882575270476, 702667472368,
         478395613189, 275827013507, 139673735313, 65361802643, 29362596881,
         12936269873, 5648125510, 2455606292, 1065364217, 461669031,
         199911135, 86516242, 37424006]⟩

private theorem valid0 : valid 31100 trial0 = true := by decide +kernel

private def trial1 : Trial :=
    ⟨687500, 3293, 38126,
        [1099494688687, 1099472372664, 1099420609773, 1099300488627, 1099021639778,
         1098374276500, 1096872237669, 1093394246956, 1085384595808, 1067180547386,
         1027047469014, 944268419390, 794849340937, 580496110419, 356211412309,
         187228501627, 88787247355, 39824529977, 17389501794, 7500011192,
         3216439044, 1375656723, 587522537, 250703922, 106911913,
         45568769, 19413670, 8267219]⟩

private theorem valid1 : valid 31100 trial1 = true := by decide +kernel

private def trial2 : Trial :=
    ⟨693750, 1850, 51941,
        [1099468923183, 1099411889935, 1099278576354, 1098966861228, 1098238001293,
         1096534989236, 1092565428150, 1083371340256, 1062401366472, 1016237768612,
         922150475587, 757404610081, 533403392522, 314588763315, 160072442126,
         74232779249, 32800697047, 14166624260, 6055428492, 2576057030,
         1093357882, 463473095, 196308920, 83098912, 35158433,
         14868309, 6284953, 2655571]⟩

private theorem valid2 : valid 31100 trial2 = true := by decide +kernel

private theorem tails :
        0.0031 ≤ Q 2.7 ∧ Q 3 ≤ 0.00136 ∧ Q 4.25 ≤ 0.000011 := by
    have check : (Box.frac 31 10000).hi ≤ (normal 270000).lo ∧
            (normal 300000).hi ≤ (Box.frac 136 100000).lo ∧
            (normal 425000).hi ≤ (Box.frac 11 1000000).lo := by decide +kernel
    obtain ⟨a,b,c⟩ := check
    have h := ((Box.rational 31 (d := 10000) (by decide)).2.trans
        (val_le a)).trans (normal_ok (i := 270000) (by decide) (by decide)).1
    have j := ((normal_ok (i := 300000) (by decide) (by decide)).2.trans
        (val_le b)).trans (Box.rational 136 (d := 100000) (by decide)).1
    have k := ((normal_ok (i := 425000) (by decide) (by decide)).2.trans
        (val_le c)).trans (micro_mem 11).1
    norm_num [arg, micro] at h j k ⊢
    exact ⟨h,j,k⟩

private def distant (B x : ℝ) := B * (0.000112 * phi ((x+5.6875)/2))

private def rest (B F x : ℝ) :=
    distant B x + distant B (x-7.25) +
    7.25^2 * (B * (Ioi (4.25:ℝ)).indicator phi x +
        F * (Iic (-3:ℝ)).indicator phi (x-7.25))

private theorem rest_bound {B F : ℝ} (hb : 0 < B) (hf : 0 < F) :
        Measurable (fun x => ENNReal.ofReal (rest B F x)) ∧
        (∫⁻ x, ENNReal.ofReal (rest B F x)) ≤ ENNReal.ofReal (B*0.001048 + F*0.072) := by
    have h := continuous_phi.measurable
    have n := h.indicator (measurableSet_Ioi (a := (4.25:ℝ)))
    have f := h.indicator (measurableSet_Iic (a := (-3:ℝ)))
    constructor
    · apply ENNReal.measurable_ofReal.comp
      unfold rest distant
      exact ((measurable_const.mul (measurable_const.mul (h.comp (by fun_prop)))).add
          (measurable_const.mul (measurable_const.mul (h.comp (by fun_prop))))).add
          (measurable_const.mul ((measurable_const.mul n).add
              (measurable_const.mul (f.comp (by fun_prop)))))
    have i : Integrable (distant B) :=
        ((phi_integrable.comp_div (by norm_num : (2:ℝ) ≠ 0)).comp_add_right
            5.6875 |>.const_mul (0.000112:ℝ)).const_mul B
    have j := (phi_integrable.indicator (measurableSet_Ioi (a := (4.25:ℝ)))).const_mul B
    have k := ((phi_integrable.indicator (measurableSet_Iic (a := (-3:ℝ)))).comp_sub_right
        7.25).const_mul F
    have eq : (∫ x, distant B x) = B*0.000224 := by
        unfold distant
        rw [integral_const_mul, integral_const_mul,
            integral_add_right_eq_self (fun x : ℝ => phi (x/2)), Measure.integral_comp_div,
            show (∫ x, phi x) = 1 from integral_gaussianPDFReal_eq_one 0 one_ne_zero,
            smul_eq_mul]
        norm_num
    have pos (x : ℝ) : 0 ≤ rest B F x := by
        have u : 0 ≤ (Ioi (4.25:ℝ)).indicator phi x :=
            indicator_nonneg (fun t _ => (phi_pos t).le) _
        have v : 0 ≤ (Iic (-3:ℝ)).indicator phi (x-7.25) :=
            indicator_nonneg (fun t _ => (phi_pos t).le) _
        have a (x : ℝ) : 0 ≤ distant B x :=
            mul_nonneg hb.le (mul_nonneg (by norm_num) (phi_pos _).le)
        unfold rest
        exact add_nonneg (add_nonneg (a _) (a _)) (by positivity)
    rw [← ofReal_integral_eq_lintegral_ofReal
        (show Integrable (rest B F) volume from (i.add (i.comp_sub_right 7.25)).add
            ((j.add k).const_mul (7.25^2:ℝ))) (.of_forall pos)]
    apply ENNReal.ofReal_le_ofReal
    unfold rest
    rw [integral_add (by exact i.add (i.comp_sub_right 7.25))
            (by exact (j.add k).const_mul (7.25^2:ℝ)),
        integral_add i (i.comp_sub_right 7.25), integral_sub_right_eq_self, eq,
        integral_const_mul, integral_add j k, integral_const_mul, integral_const_mul,
        integral_sub_right_eq_self, integral_indicator measurableSet_Ioi,
        integral_indicator measurableSet_Iic, ← noise_real_eq, ← noise_real_eq,
        noise_Ioi, noise_Iic_neg]
    linarith only [mul_le_mul_of_nonneg_left tails.2.1 hf.le,
        mul_le_mul_of_nonneg_left tails.2.2 hb.le, hb, hf]

private theorem inward_mono {p q P Q d D : ℝ} (hp : 0 < p) (hq : 0 ≤ q)
        (pP : p ≤ P) (qQ : q ≤ Q) (dd : 0 ≤ d) (dD : d ≤ D) :
        inward p q d ≤ inward P Q D := by
    have hP := hp.trans_le pP
    have hQ := hq.trans qQ
    unfold inward
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have e : p*q*(P+Q) ≤ P*Q*(p+q) := by
        linarith only [mul_le_mul_of_nonneg_left qQ (mul_pos hp hP).le,
            mul_le_mul_of_nonneg_left pP (mul_nonneg hq hQ)]
    simp only [mul_assoc]
    apply mul_le_mul (pow_le_pow_left₀ dd dD 2) _ (by positivity) (by positivity)
    linarith only [e]

private theorem separate {s n B F x z : ℝ} (hb : 0 < B) (hf : 0 < F)
        (hn : 0 < n) (hnB : n ≤ B) (hz : z-s = 7.25) :
        Point.pair ⟨n*phi x,s⟩ ⟨F*phi (x-7.25),z⟩ ≤
            7.25^2 * (B * (Ioi (4.25:ℝ)).indicator phi x +
                F * (Iic (-3:ℝ)).indicator phi (x-7.25)) := by
    have a := mul_pos hn (phi_pos x)
    have b := mul_pos hf (phi_pos (x-7.25))
    simp only [Point.pair,hz,inward]
    rw [div_le_iff₀ (add_pos a b)]
    rcases le_or_gt x 4.25 with h|h
    · rw [indicator_of_notMem (show x ∉ Ioi (4.25:ℝ) from not_lt.mpr h),
          indicator_of_mem (show x-7.25 ∈ Iic (-3:ℝ) by
              exact mem_Iic.mpr (by linarith))]
      nlinarith only [sq_nonneg (F*phi (x-7.25))]
    rw [indicator_of_mem (mem_Ioi.mpr h),
        indicator_of_notMem (show x-7.25 ∉ Iic (-3:ℝ) by simp only [mem_Iic]; linarith)]
    linarith only [mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right hnB (phi_pos x).le) b.le,
        mul_nonneg (mul_pos hb (phi_pos x)).le a.le]

private def offer (q : Slice) (D : ℝ) : Insertion :=
    ⟨q.b,q.mean+D,q.mean+D+7.25⟩

private theorem cost_point (f : Frame q w) (hd : 6.25 ≤ D)
        (x : ℝ) :
        surcharge (offer q D) (q.history none).range (x+q.mean) ≤
            fee q D x + ENNReal.ofReal (rest (survival q.b) (survival (q.b+7)) (x-D)) := by
    let B := survival q.b
    let F := survival (q.b+7)
    let n := source.real (Ioo q.b (q.b+7))
    let z := q.mean+D
    let X := x-D
    have b0 : 0 < B := Anchor.source_Ioi _
    have f0 : 0 < F := Anchor.source_Ioi _
    have n0 : 0 < n := Anchor.source_Ioo (by linarith)
    have b : 0.0031 ≤ B := by
        unfold B
        rw [survival_eq]
        exact tails.1.trans (Q_anti (by linarith [f.range.left.2,f.range.right.2,f.range.start.2]))
    have e : n+F = B := by
        unfold n F B
        rw [source_Ioo (by linarith),survival_eq,survival_eq]
        ring
    have l : 11.375 ≤ z-q.prev := by
        unfold z
        linarith only [hd,f.eligible.average.1,f.gap]
    have r : 11.375 ≤ z+7.25-q.r := by
        unfold z
        linarith only [hd,f.span.2,f.width]
    have u : x+q.mean-z = X := by unfold X z; ring
    have v : x+q.mean-(z+7.25) = X-7.25 := by linarith
    refine iSup_le fun ⟨a,ha⟩ => ?_
    obtain ⟨pooledA,y,t,hy,ht,rfl⟩ := ha
    have split := (fee_le (offer q D) (x+q.mean) pooledA.pos).trans
        (add_le_add (add_le_add (pair_sum hy.1.pos ht.pos
            (mul_pos n0 (phi_pos ((x+q.mean)-z)))) le_rfl) le_rfl)
    change (offer q D).fee _ _ ≤ y.pair ⟨n*phi (x+q.mean-z),z⟩ +
        t.pair ⟨n*phi (x+q.mean-z),z⟩ +
        (y.add t).pair ⟨F*phi (x+q.mean-(z+7.25)),z+7.25⟩ +
        Point.pair ⟨n*phi (x+q.mean-z),z⟩ ⟨F*phi (x+q.mean-(z+7.25)),z+7.25⟩ at split
    rw [u,v] at split
    have h1 : pooled q.a q.prev (X+z) y := by
        rw [show X+z = x+q.mean by linarith]
        exact hy.1
    have h2 : pooled q.b q.r (X-7.25+(z+7.25)) (y.add t) := by
        rw [show X-7.25+(z+7.25) = x+q.mean by linarith]
        exact pooledA
    have p := (inward_mono hy.1.pos (mul_pos n0 (phi_pos X)).le le_rfl
        (mul_le_mul_of_nonneg_right (show n ≤ B by linarith) (phi_pos X).le)
        (show 0 ≤ z-y.m by linarith [h1.end_le]) le_rfl).trans (remote_pair h1 l b)
    have j := (inward_mono pooledA.pos (mul_pos f0 (phi_pos (X-7.25))).le le_rfl
        (mul_le_mul_of_nonneg_right (show F ≤ B by linarith) (phi_pos (X-7.25)).le)
        (show 0 ≤ z+7.25-(y.add t).m by linarith [h2.end_le]) le_rfl).trans
            (remote_pair h2 r b)
    have et : t.m ≤ q.r := ht.end_le
    have k := inward_mono ht.pos (mul_pos n0 (phi_pos X)).le le_rfl
        (mul_le_mul_of_nonneg_right (show n ≤ B by linarith) (phi_pos X).le)
        (show 0 ≤ z-t.m by linarith) le_rfl
    have c := separate (x := X) (s := z) (z := z+7.25) b0 f0 n0 (by linarith) (by ring)
    refine le_trans ?_ (add_le_add (le_iSup
        (fun s : {s // Point.Local (mass q) q.l q.r q.mean q.variance (x+q.mean) s} =>
            ENNReal.ofReal (inward s.val.p (B*phi X) (z-s.val.m))) ⟨t,ht⟩) le_rfl)
    refine le_trans ?_ ENNReal.ofReal_add_le
    apply ENNReal.ofReal_le_ofReal
    apply split.trans
    change _ ≤ inward t.p (B*phi X) (z-t.m) + rest B F X
    simp only [rest,distant,Point.pair] at c ⊢
    linarith only [p,j,k,c]

private theorem cost_bound {W : ℤ} {p : Trial} (f : Frame q (arg W))
        (c : valid W p = true) :
        (∫⁻ x, surcharge (offer q (arg p.U)) (q.history none).range x) ≤
            ENNReal.ofReal (mass q * micro p.A + survival q.b * micro p.C +
                (survival q.b*0.001048 + survival (q.b+7)*0.072)) := by
    have h := c
    simp only [valid,decide_eq_true_eq] at h
    have d := (show 6.25 ≤ arg 625000 by norm_num [arg]).trans (arg_le h.1)
    have B : 0 < survival q.b := Anchor.source_Ioi _
    have F : 0 < survival (q.b+7) := Anchor.source_Ioi _
    have M : 0 < mass q := Anchor.source_Ioo f.eligible.ordered
    have a : 0 ≤ micro p.A := by unfold micro; have := h.2.2.2.2.2.1; positivity
    have b : 0 ≤ micro p.C := by unfold micro; have := h.2.2.2.2.2.2.1; positivity
    obtain ⟨m,g⟩ := rest_bound B F
    rw [← lintegral_add_right_eq_self _ q.mean]
    refine (lintegral_mono (cost_point f d)).trans ?_
    have hmeas : Measurable (fun x => ENNReal.ofReal
            (rest (survival q.b) (survival (q.b+7)) (x-arg p.U))) :=
        m.comp (measurable_id.sub_const (arg p.U))
    rw [lintegral_add_right _ hmeas,
        ENNReal.ofReal_add (by positivity) (by positivity)]
    refine add_le_add (total_fee f c) ?_
    simp_rw [show ∀ x, x-arg p.U = x+ -arg p.U from fun x => sub_eq_add_neg _ _]
    rw [lintegral_add_right_eq_self
        (fun x => ENNReal.ofReal (rest (survival q.b) (survival (q.b+7)) x))]
    exact g

/- Moment formulas for the two actions and the truncated cone. -/

private theorem move_eq {b : ℝ} (hb : 0 ≤ b) (u : ℝ) :
        (∫ x in Ioi b, (u-x)^2/25 ∂source) = move b u := by
    have i := Excess.moderate b (moderate_id.sub (moderate_const b))
    have j := (moderate_const (2*(u-b))).mul (moderate_id.sub (moderate_const b))
    have linear : survival b * Excess.mean b = 25*sourcePDF b := by
        rw [Excess.mean, Excess.physical, tail_first hb]
    rw [← Excess.physical, integral_div]
    have ident (x : ℝ) : (u-x)^2 = (x-b)^2 - 2*(u-b)*(x-b) + (u-b)^2 := by ring
    rw [funext ident]
    have part : Integrable (fun x => (x-b)^2 - 2*(u-b)*(x-b)) (Excess.law b) :=
        (Excess.moderate b (moderate_id.sub (moderate_const b)).sq).sub (Excess.moderate b j)
    rw [integral_add part (integrable_const _),
        integral_sub (Excess.moderate b (moderate_id.sub (moderate_const b)).sq)
            (i.const_mul _), integral_const_mul, Excess.average, Moments.constant]
    unfold move
    have h := Excess.moment b
    unfold Excess.raw at h
    linarith only [congrArg (fun a => survival b * a) h,
        congrArg (fun a => (b-2*u) * a) linear]

private theorem movement_eq {b : ℝ} (hb : 0 ≤ b) (u v : ℝ) :
        travel (Ioi b) (Insertion.mk b u v).send = ENNReal.ofReal (ProjectionOuter.movement b u v) ∧
            0 ≤ ProjectionOuter.movement b u v := by
    haveI := no_atoms
    let f (a x : ℝ) := (a-x)^2/25
    have fi (a : ℝ) : Integrable (f a) source :=
        ((moderate_const a).sub moderate_id).sq.integrable 0 25 |>.div_const _
    let diff (x : ℝ) := f v x - f u x
    have di : Integrable diff source := (fi v).sub (fi u)
    let g := (Ici (b+7)).indicator diff
    have gi : Integrable g source := di.indicator measurableSet_Ici
    have eq (x : ℝ) : ((Insertion.mk b u v).send x - x)^2/25 = f u x + g x := by
        simp only [Insertion.send, g, Set.indicator, mem_Ici, diff, f]
        split_ifs <;> linarith
    have eval : (∫ x in Ioi b, g x ∂source) = move (b+7) v - move (b+7) u := by
        have h : 0 ≤ b+7 := by linarith
        have s : Ici (b+7) ⊆ Ioi b :=
            fun _ e => lt_of_lt_of_le (by linarith : b < b+7) e
        unfold g
        rw [setIntegral_indicator measurableSet_Ici, inter_eq_right.mpr s,
            ← Measure.restrict_congr_set Ioi_ae_eq_Ici]
        unfold diff
        rw [integral_sub (fi v).integrableOn (fi u).integrableOn, ← move_eq h, ← move_eq h]
    unfold travel ProjectionOuter.movement
    simp_rw [eq]
    have it : Integrable (fun x => f u x + g x) (source.restrict (Ioi b)) :=
        (fi u).integrableOn.add gi.integrableOn
    have pos (x : ℝ) : 0 ≤ f u x + g x := by rw [← eq]; positivity
    rw [← ofReal_integral_eq_lintegral_ofReal it (.of_forall pos),
        ← move_eq hb, ← eval, ← integral_add (fi u).integrableOn gi.integrableOn]
    exact ⟨rfl,integral_nonneg pos⟩

private theorem move_nn {b : ℝ} (hb : 0 ≤ b) (u : ℝ) : 0 ≤ move b u := by
    rw [← move_eq hb]
    exact integral_nonneg (fun x => by positivity)

private theorem cone_bound {b d h : ℝ} (hb : 0 ≤ b) (hd : 0 ≤ d) (hh : d^2 ≤ 25*h) :
        ENNReal.ofReal (move b (b+d)) ≤ coneCost b h + ENNReal.ofReal (move (b+d) (b+d)) := by
    have d0 : d ≤ Real.sqrt (25*h) := Real.le_sqrt_of_sq_le hh
    let f (x : ℝ) := ENNReal.ofReal ((b+d-x)^2/25)
    have rw_move (t : ℝ) (ht : 0 ≤ t) :
            ENNReal.ofReal (move t (b+d)) = ∫⁻ x in Ioi t, f x ∂source := by
        rw [← move_eq ht]
        exact ofReal_integral_eq_lintegral_ofReal
            ((((moderate_const _).sub moderate_id).sq.integrable 0 25).integrableOn.div_const _)
            (.of_forall fun _ => by positivity)
    have i : Measurable ((Ioi (b+d)).indicator f) := by
        unfold f
        exact Measurable.indicator (by fun_prop) measurableSet_Ioi
    have e : (∫⁻ x in Ioi b, (Ioi (b+d)).indicator f x ∂source) =
            ∫⁻ x in Ioi (b+d), f x ∂source := by
        rw [setLIntegral_indicator measurableSet_Ioi, inter_eq_left.mpr
            (Ioi_subset_Ioi (by linarith : b ≤ b+d))]
    rw [rw_move b hb, rw_move _ (by positivity), ← e, coneCost, ← lintegral_add_right _ i]
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    by_cases h₁ : x ∈ Ioi (b+d)
    · rw [indicator_of_mem h₁]
      exact le_add_left le_rfl
    rw [indicator_of_notMem h₁, add_zero]
    have t := not_lt.mp (mt mem_Ioi.mpr h₁)
    apply ENNReal.ofReal_le_ofReal
    rw [cone,abs_of_nonneg (sub_nonneg.mpr (mem_Ioi.mp hx).le)]
    exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (by linarith)
        (le_max_of_le_right (by linarith)) 2) (by norm_num)

private def extra (b t : ℝ) :=
    survival (b+7) * (0.58 * (3.375 + (Excess.mean (b+7)-(b+7))-t) - 0.072)

private theorem trial_necessary {W : ℤ} {p : Trial} (f : Frame q (arg W))
        (hp : valid W p = true) {d : ℝ} (hd : 0 ≤ d) (price : d^2 ≤ 25*q.price) :
        let b := q.b
        let t := q.mean+arg p.U-b
        survival b * ((d-t)*(d+t-2*(Excess.mean b-b))/25-micro p.C-0.001048) +
            extra b t ≤ mass q*micro p.A + move (b+d) (b+d) := by
    intro b t
    let z := q.mean+arg p.U
    have hb : 0 ≤ b := by unfold b; linarith [f.range.out]
    have B : 0 < survival b := Anchor.source_Ioi _
    have F : 0 < survival (b+7) := Anchor.source_Ioi _
    have M : 0 < mass q := Anchor.source_Ioo f.eligible.ordered
    have a := hp
    simp only [valid,decide_eq_true_eq] at a
    have A : 0 ≤ micro p.A := by unfold micro; have := a.2.2.2.2.2.1; positivity
    have C : 0 ≤ micro p.C := by unfold micro; have := a.2.2.2.2.2.2.1; positivity
    have test := f.eligible.test z (z+7.25) 0 le_rfl
    simp only [ENNReal.ofReal_zero,zero_mul,add_zero] at test
    have u : coneCost b q.price ≤ oldTail b q.u q.h :=
        lintegral_mono fun x => le_max_right _ _
    have v := (u.trans (le_add_right le_rfl)).trans (test.trans
        (add_le_add le_rfl (cost_bound f hp)))
    change coneCost b q.price ≤ travel (Ioi b) (Insertion.mk b z (z+7.25)).send +
        ENNReal.ofReal (mass q*micro p.A + survival b*micro p.C +
            (survival b*0.001048 + survival (b+7)*0.072)) at v
    rw [(movement_eq hb z (z+7.25)).1] at v
    have e := (cone_bound hb hd price).trans (add_le_add v le_rfl)
    have Y := (movement_eq hb z (z+7.25)).2
    have w := move_nn (add_nonneg hb hd) (b+d)
    rw [← ENNReal.ofReal_add Y (by positivity), ← ENNReal.ofReal_add (by positivity) w,
        ENNReal.ofReal_le_ofReal_iff (by positivity)] at e
    have mean (x : ℝ) (hx : 0 ≤ x) : survival x * Excess.mean x = 25*sourcePDF x := by
        rw [Excess.mean,Excess.physical,tail_first hx]
    have eq : move b (b+d) - ProjectionOuter.movement b z (z+7.25) =
            survival b * ((d-t)*(d+t-2*(Excess.mean b-b))/25) +
            extra b t + survival (b+7)*0.072 := by
        unfold ProjectionOuter.movement move extra t z
        linear_combination (2*(d-(q.mean+arg p.U-b))/25)*mean b hb -
            0.58*mean (b+7) (by positivity)
    linarith only [eq,e]

private theorem survival_anti {x y : ℝ} (h : x ≤ y) : survival y ≤ survival x := by
    rw [survival_eq,survival_eq]
    apply Q_anti
    gcongr

private theorem mean_eq {x : ℝ} (h : 0 ≤ x) :
        survival x * Excess.mean x = 5*phi (x/5) := by
    rw [Excess.mean,Excess.physical,tail_first h,sourcePDF,pdf_eq]
    ring

private theorem excess_anti {x y : ℝ} (hx : 0 < x) (h : x ≤ y) :
        Excess.mean y-y ≤ Excess.mean x-x := by
    have e := mean_eq hx.le
    have f := mean_eq (hx.le.trans h)
    apply le_of_mul_le_mul_left _ (show 0 < survival y from Anchor.source_Ioi _)
    rw [survival_eq] at e f ⊢
    have u := mean_tail (k := 1) (M := Excess.mean x-x) (by norm_num)
        (show 0 < x/5 by positivity) (by linarith only [e])
        (show x/5 ≤ y/5 by gcongr)
    linarith only [u,f]

private theorem move_anti {x y : ℝ} (hx : 0 ≤ x) (h : x ≤ y) :
        move y y ≤ move x x := by
    rw [← move_eq (hx.trans h),← move_eq hx]
    have i (u : ℝ) : Integrable (fun z => (u-z)^2/25) source :=
        ((moderate_const u).sub moderate_id).sq.integrable 0 25 |>.div_const _
    refine le_trans ?_ (setIntegral_mono_set (i x).integrableOn
        (.of_forall fun z => by change 0 ≤ (x-z)^2/25; positivity)
        (.of_forall (show Ioi y ⊆ Ioi x from Ioi_subset_Ioi h)))
    apply setIntegral_mono_on (i y).integrableOn (i x).integrableOn measurableSet_Ioi
    intro z hz
    nlinarith only [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr (mem_Ioi.mp hz).le),
        sq_nonneg (y-x)]

private def benefit (p : Trial) (b t : ℝ) :=
    (4.062-t)*(4.062+t-2*(Excess.mean b-b))/25-micro p.C-0.001048

private def Beats (q : Slice) (p : Trial) (t : ℝ) :=
    mass q*micro p.A + move (q.b+4.062) (q.b+4.062) <
        survival q.b*benefit p q.b t + extra q.b t

private theorem beats_between {p : Trial} {l r t : ℝ} (hl : l ≤ t) (hr : t ≤ r)
        (a : Beats q p l) (b : Beats q p r) : Beats q p t := by
    have n : 0 ≤ survival q.b := (Anchor.source_Ioi _).le
    have k := mul_nonneg n (sub_nonneg.mpr (hl.trans hr))
    unfold Beats benefit extra at a b ⊢
    rcases le_total (14.5*survival (q.b+7))
        (survival q.b*(2*(Excess.mean q.b-q.b)-t-l)) with h|h
    · linarith only [a,mul_le_mul_of_nonneg_left h (sub_nonneg.mpr hl)]
    linarith only [b,mul_le_mul_of_nonneg_left (show
        survival q.b*(2*(Excess.mean q.b-q.b)-t-r) ≤ 14.5*survival (q.b+7)
        by linarith only [h,k]) (sub_nonneg.mpr hr)]

private theorem beats_at {p : Trial} {a l r t : ℝ} (ha : a ≤ q.a) (hl : l ≤ q.b)
        (hr : q.b ≤ r) (h : 0 < l) (ht : t ≤ 4.062) (hA : 0 ≤ micro p.A)
        (hab : q.a < q.b) (m : 0 ≤ benefit p l t) (n : 0 ≤ extra r t)
        (w : (survival a-survival r)*micro p.A + move (l+4.062) (l+4.062) <
            survival r*benefit p l t + extra r t) : Beats q p t := by
    have e : mass q ≤ survival a-survival r := by
        unfold mass
        rw [source_Ioo hab,← survival_eq,← survival_eq]
        exact sub_le_sub (survival_anti ha) (survival_anti hr)
    refine lt_of_le_of_lt (add_le_add (mul_le_mul_of_nonneg_right e hA)
        (move_anti (by positivity) (add_le_add_right hl 4.062))) (w.trans_le ?_)
    apply add_le_add
    · apply mul_le_mul (survival_anti hr) _ m (Anchor.source_Ioi _).le
      unfold benefit
      linarith only [mul_le_mul_of_nonneg_left (excess_anti h hl) (sub_nonneg.mpr ht)]
    unfold extra at n ⊢
    apply mul_le_mul (survival_anti (by linarith only [hr])) _
        (nonneg_of_mul_nonneg_right n (Anchor.source_Ioi _)) (Anchor.source_Ioi _).le
    linarith only [excess_anti (show 0 < q.b+7 by linarith) (add_le_add_right hr 7)]

/- The source cut is stored in units of 1/20000, so its standardized normal
argument is already in the units used by the observation tables. -/
private def scale (i : ℤ) : ℝ := i/20000

private theorem scaled (i : ℤ) : (Box.frac i 20000).Has (scale i) := by
    simpa only [Int.cast_ofNat,scale] using Box.rational i (d := 20000) (by decide)

private theorem scale_arg (i : ℤ) : scale i/5 = arg i := by unfold scale arg; ring

private theorem prob_ok {i : ℤ} (h : -600000 ≤ i) (u : i ≤ 600000) :
        (normal i).Has (survival (scale i)) := by
    rw [survival_eq,scale_arg]
    exact normal_ok h u

private def Box.recip (a : Box) : Box := ⟨divDn one a.hi, divUp one a.lo⟩

private theorem Box.Has.recip {a : Box} {x : ℝ} (h : a.Has x) (p : 0 < a.lo) :
        a.recip.Has (1/x) := by
    have l : 0 < val a.lo := val_zero ▸ val_lt p
    have k : 0 < val a.hi := l.trans_le (h.1.trans h.2)
    have r : 0 < a.hi := by by_contra! e; linarith only [k,val_le e,val_zero]
    have s := divDn_le one r
    have t := le_divUp one p
    rw [val_one] at s t
    exact ⟨s.trans (one_div_le_one_div_of_le (l.trans_le h.1) h.2),
        (one_div_le_one_div_of_le l h.1).trans t⟩

private def firstBox (i : ℤ) := (Box.whole 5).times (Box.frac i 100000).gauss

private theorem first_ok (i : ℤ) : (firstBox i).Has (5*phi (scale i/5)) := by
    rw [scale_arg]
    simpa only [Int.cast_ofNat] using (Box.integer 5).mul (arg_mem i).phi

private def excessBox (i : ℤ) :=
    ((firstBox i).times (normal i).recip).minus (Box.frac i 20000)

private theorem excess_ok {i : ℤ} (h : 0 ≤ i) (u : i ≤ 600000) (p : 0 < (normal i).lo) :
        (excessBox i).Has (Excess.mean (scale i) - scale i) := by
    have z := (first_ok i).mul ((prob_ok (by omega) u).recip p)
    rw [← mean_eq (show 0 ≤ scale i by unfold scale; positivity),
        mul_comm (survival _), mul_assoc, mul_one_div_cancel
            (show 0 < survival (scale i) from Anchor.source_Ioi _).ne',
        mul_one] at z
    exact z.sub (scaled i)

private def moveBox (i : ℤ) :=
    let b := Box.frac i 20000
    ((((b.times b).plus (Box.whole 25)).times (normal i)).minus
        (b.times (firstBox i))).byInt 25

private theorem move_ok {i : ℤ} (h : 0 ≤ i) (u : i ≤ 600000) :
        (moveBox i).Has (move (scale i) (scale i)) := by
    have a := scaled i
    have s := (((a.mul a).add (Box.integer 25)).mul (prob_ok (by omega) u)).sub
        (a.mul (first_ok i))
    have k := s.byInt (d := 25) (by decide)
    norm_num only [Int.cast_ofNat] at k
    unfold move
    rw [sourcePDF,pdf_eq]
    convert k using 1
    ring

private def primary (p : Trial) (l t : ℤ) :=
    let d := Box.frac 4062 1000
    let x := Box.frac t 100000
    let y := (Box.whole 2).times (excessBox l)
    ((((d.minus x).times ((d.plus x).minus y)).byInt 25).minus
        (Box.frac p.C 1000000)).minus (Box.frac 1048 1000000)

private def secondary (r t : ℤ) :=
    let x := ((Box.frac 3375 1000).plus (excessBox (r+140000))).minus (Box.frac t 100000)
    (normal (r+140000)).times (((Box.frac 58 100).times x).minus (Box.frac 72 1000))

private def endpoint (p : Trial) (a l r t : ℤ) : Bool :=
    let u := primary p l t
    let v := secondary r t
    let cost := (((normal a).minus (normal r)).times (Box.frac p.A 1000000)).plus
        (moveBox (l+81240))
    decide (t ≤ 406200 ∧ 0 ≤ u.lo ∧ 0 ≤ v.lo ∧ cost.hi < (((normal r).times u).plus v).lo)

private theorem endpoint_ok {p : Trial} {a l r t : ℤ}
        (ha : a ∈ Icc (-600000:ℤ) 600000) (hl : l ∈ Icc (1:ℤ) 300000)
        (hr : r ∈ Icc (1:ℤ) 300000) (pl : 0 < (normal l).lo) (pr : 0 < (normal (r+140000)).lo)
        (h : endpoint p a l r t = true) (hA : 0 ≤ micro p.A) (hab : q.a < q.b)
        (haq : scale a ≤ q.a) (hlq : scale l ≤ q.b) (hrq : q.b ≤ scale r) :
        Beats q p (arg t) := by
    simp only [mem_Icc] at ha hl hr
    have d : (Box.frac 4062 1000).Has 4.062 := by
        convert Box.rational 4062 (d := 1000) (by decide) using 1
        norm_num
    have e : (Box.frac 1048 1000000).Has 0.001048 := by
        convert Box.rational 1048 (d := 1000000) (by decide) using 1
        norm_num
    have g : (Box.whole 2).Has 2 := by simpa using Box.integer 2
    have x := arg_mem t
    have u : (primary p l t).Has (benefit p (scale l) (arg t)) := by
        have y := g.mul (excess_ok (by omega) (by omega) pl)
        have z := ((d.sub x).mul ((d.add x).sub y)).byInt (d := 25) (by decide)
        rw [Int.cast_ofNat] at z
        exact (z.sub (micro_mem p.C)).sub e
    have b : (Box.frac 3375 1000).Has 3.375 := by
        convert Box.rational 3375 (d := 1000) (by decide) using 1
        norm_num
    have c : (Box.frac 58 100).Has 0.58 := by
        convert Box.rational 58 (d := 100) (by decide) using 1
        norm_num
    have k : (Box.frac 72 1000).Has 0.072 := by
        convert Box.rational 72 (d := 1000) (by decide) using 1
        norm_num
    have v : (secondary r t).Has (extra (scale r) (arg t)) := by
        unfold extra
        rw [show scale r+7 = scale (r+140000) by unfold scale; push_cast; ring]
        exact (prob_ok (by omega) (by omega)).mul
            ((c.mul ((b.add (excess_ok (by omega) (by omega) pr)).sub x)).sub k)
    have n := prob_ok (i := r) (by omega) (by omega)
    have cost := (((prob_ok ha.1 ha.2).sub n).mul (micro_mem p.A)).add
        (move_ok (i := l+81240) (by omega) (by omega))
    rw [show scale (l+81240) = scale l + 4.062 by unfold scale; push_cast; ring] at cost
    simp only [endpoint,decide_eq_true_eq] at h
    have ht : arg t ≤ 4.062 := (arg_le h.1).trans (by norm_num [arg])
    have pl₀ : 0 < l := by omega
    refine beats_at haq hlq hrq (by unfold scale; positivity)
        ht hA hab ?_ ?_ ?_
    · exact le_trans (val_zero ▸ val_le h.2.1) u.1
    · exact le_trans (val_zero ▸ val_le h.2.2.1) v.1
    exact lt_of_le_of_lt cost.2 ((val_lt h.2.2.2).trans_le ((n.mul u).add v).1)

private def selectTrial (k : ℕ) := if k = 0 then trial0 else if k = 1 then trial1 else trial2

/- A row bounds b on [l,r] and b-c on [lo,hi]. The extreme values of a and
the incoming length follow from c-a < 3.85 and a ≤ 5. The comparison is
concave in the proposed action, so its two endpoint values suffice. -/
private def row (p : Trial) (lo hi l r : ℤ) : Bool :=
    let a := max (-50000) (l-hi-77000)
    decide (a ∈ Icc (-600000:ℤ) 600000 ∧ l ∈ Icc (1:ℤ) 300000 ∧
        r ∈ Icc (1:ℤ) 300000 ∧ 0 < (normal l).lo ∧ 0 < (normal (r+140000)).lo ∧
        0 ≤ p.A) &&
    endpoint p a l r (p.U-10000-5*hi) &&
    endpoint p a l r (p.U+6300-5*max lo (l-177000))

private def cover (lo hi last : ℤ) (l : ℤ) : List (ℤ × ℕ) → Bool
    | [] => decide (last ≤ l)
    | (r,k)::xs => row (selectTrial k) lo hi l r && cover lo hi last r xs

private theorem row_ok {lo hi l r : ℤ} {p : Trial}
        (h : FirstFine q) (e : q.b-q.c ∈ Icc (scale lo) (scale hi))
        (hb : q.b ∈ Icc (scale l) (scale r)) (w : row p lo hi l r = true) :
        Beats q p (q.mean+arg p.U-q.b) := by
    simp only [row,Bool.and_eq_true,decide_eq_true_eq] at w
    obtain ⟨⟨⟨ha,hl,hr,pl,pr,hA⟩,u⟩,v⟩ := w
    have m : 0 ≤ micro p.A := by unfold micro; positivity
    have t := h.range
    have a : scale (max (-50000) (l-hi-77000)) ≤ q.a := by
        unfold scale at *
        rw [Int.cast_max,← max_div_div_right (by norm_num : (0:ℝ) ≤ 20000)]
        push_cast
        exact max_le (by linarith only [t.start.1]) (by linarith only [t.left.2,hb.1,e.2])
    refine beats_between ?_ ?_
        (endpoint_ok ha hl hr pl pr u m h.eligible.ordered a hb.1 hb.2)
        (endpoint_ok ha hl hr pl pr v m h.eligible.ordered a hb.1 hb.2)
    · unfold arg
      push_cast
      have j := e.2
      unfold scale at j
      linarith only [h.mean.1,j]
    have j := e.1
    have i := hb.1
    unfold scale at j i
    unfold arg
    rcases le_total lo (l-177000) with g|g
    · rw [max_eq_right g]
      push_cast
      linarith only [h.mean.2,t.start.2,t.left.2,i]
    rw [max_eq_left g]
    push_cast
    linarith only [h.mean.2,j]

private theorem cover_ok {lo hi last l : ℤ} {xs : List (ℤ × ℕ)}
        (h : FirstFine q) (e : q.b-q.c ∈ Icc (scale lo) (scale hi))
        (hl : scale l < q.b) (hu : q.b ≤ scale last) (w : cover lo hi last l xs = true) :
        ∃ k, Beats q (selectTrial k) (q.mean+arg (selectTrial k).U-q.b) := by
    induction xs generalizing l with
    | nil =>
        simp only [cover,decide_eq_true_eq] at w
        exact False.elim (hl.not_ge (hu.trans (by unfold scale; gcongr)))
    | cons hd xs ih =>
        obtain ⟨r,k⟩ := hd
        simp only [cover,Bool.and_eq_true] at w
        rcases le_or_gt q.b (scale r) with g|g
        · exact ⟨k,row_ok h e ⟨hl.le,g⟩ w.1⟩
        exact ih g w.2

private def lowerRows : List (ℤ × ℕ) :=
    [(102000,0),(104000,0),(106500,0),(109500,0),(113000,0),(117000,0),
     (121500,0),(126500,0),(132000,0),(138000,0),(145000,1),(153500,1),
     (163000,1),(173500,1),(184000,1),(194000,1),(203500,2),(213000,2),
     (222000,2),(230000,2),(237000,2),(242500,2),(247000,2),(250500,2),(254500,2)]

private def upperRows : List (ℤ × ℕ) :=
    [(109500,0),(120500,1),(134500,1),(152000,1),(172000,1),(192000,2),
     (212000,2),(232000,2),(249000,2),(261000,2),(270000,2)]

private theorem lower_ok : cover 72110 77500 254500 100000 lowerRows = true := by
    decide +kernel

private theorem upper_ok : cover 77500 92500 270000 100000 upperRows = true := by
    decide +kernel

private theorem fine_frame (h : FirstFine q) : Frame q (arg 31100) := by
    refine ⟨h.toFirstBase,by norm_num [arg],?_,?_,?_⟩
    · norm_num [arg]
      linarith only [h.mean.1,h.right]
    · linarith only [h.mean.2,h.left]
    norm_num [arg]
    linarith only [h.sq,sq_nonneg (q.mean-q.c)]

private theorem select_ok (k : ℕ) : valid 31100 (selectTrial k) = true := by
    unfold selectTrial
    split
    · exact valid0
    split
    · exact valid1
    exact valid2

theorem price (q : Slice) (h : FirstFine q) (_ : 37/8 < q.u-q.c) : q.price < 0.66 := by
    by_contra! high
    have lo : 3.6055 ≤ q.b-q.c := by
        by_contra! j
        nlinarith only [high,h.eligible.price_upper,h.base,
            mul_pos (sub_pos.mpr j) (show 0 < 3.6055+(q.b-q.c) by linarith [h.range.right.1])]
    have out : scale 100000 < q.b := by norm_num [scale]; exact h.range.out
    have witness : ∃ k, Beats q (selectTrial k) (q.mean+arg (selectTrial k).U-q.b) := by
        rcases le_total (q.b-q.c) 3.875 with g|g
        · refine cover_ok h ?_ out ?_ lower_ok
          · norm_num [scale]
            exact ⟨by linarith only [lo],by linarith only [g]⟩
          norm_num [scale]
          linarith only [h.range.start.2,h.range.left.2,g]
        refine cover_ok h ?_ out ?_ upper_ok
        · norm_num [scale]
          exact ⟨by linarith only [g],by linarith only [h.range.right.2]⟩
        norm_num [scale]
        linarith only [h.range.start.2,h.range.left.2,h.range.right.2]
    obtain ⟨k,v⟩ := witness
    exact (trial_necessary (fine_frame h) (select_ok k) (d := 4.062)
        (by norm_num) (by linarith only [high])).not_gt v

end

end Witsenhausen.Anchor.Discharge.FirstProjection
