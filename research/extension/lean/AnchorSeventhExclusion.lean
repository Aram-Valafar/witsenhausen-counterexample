import AnchorSeventhRemote

/-! From pointwise likelihood bounds to residual errors. Negative offsets
farther than five will use the absolute estimate instead. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace SeventhTest

open Shape Lateral

variable {s t v y z u d a b c r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

namespace Window

variable {W : Window}

variable {P : Pair}

def delta (z : ℝ) := 1e-6 + 30*Real.exp (-49.18+8.4*(0.66+max (-z) 0))

theorem later_bound (h : W.Common) (z : ℝ) : 1e-6+later W.u z ≤ delta z := by
    have k := le_max_left (-z) (0:ℝ)
    have n := le_max_right (-z) (0:ℝ)
    have m : max (W.u-z) 0 ≤ 0.66+max (-z) 0 :=
        max_le (by linarith only [h.test.2,k]) (by linarith only [n])
    unfold delta later
    gcongr

theorem Data.small (h : W.Data p) (w : CornerCells)
        (g : W.Compared P z) (a : P = W.adjacent p.signal z) :
        |residue p.receiver W.action z-W.localError P| ≤ delta z := by
    rw [abs_sub_comm]
    apply le_trans _ (later_bound g.box.common z)
    apply le_of_mul_le_mul_left _ (density_pos p.measurable_signal (W.obs z))
    have m := h.lower_density a
    have x := g.left.positive
    have y := g.right.positive
    have c : 0 ≤ later W.u z := by unfold later; positivity
    have l := h.after g
    have u := h.before w g
    conv_lhs =>
        lhs
        rw [← abs_of_pos (density_pos p.measurable_signal _)]
    rw [← abs_mul,h.difference g a]
    apply (abs_add_le _ _).trans
    linarith only [u,l,m,x,y,mul_le_mul_of_nonneg_left m c,mul_nonneg x.le c]

theorem Data.distant (h : W.Data p) (w : CornerCells) (v : NegativeCells) (k : z ≤ 0)
        (g : W.Compared P z) (a : P = W.adjacent p.signal z) :
        |residue p.receiver W.action z| ≤ 14 := by
    have e : W.localError P-residue p.receiver W.action z ≥ -1e-6 := by
        apply le_of_mul_le_mul_left _ (density_pos p.measurable_signal (W.obs z))
        rw [h.difference g a]
        linarith only [h.nonneg g v k,(abs_le.mp (h.before w g)).1,
            h.lower_density a,g.right.positive]
    rw [abs_le]
    constructor
    · change (-14:ℝ) ≤ W.action-p.receiver (W.obs z)
      have b := h.roof w g a
      unfold action
      linarith only [b,g.box.common.test.1]
    linarith only [e,(abs_le.mp (g.shadow v k)).2]

theorem drift (j : Occupied.Fixed g) (n : |a| ≤ 57) (z : ℝ) :
        |residue g a z| ≤ 182+2*|z| := by
    have v : |g (a-z)-a| ≤ |g (a-z)-(a-z)|+|a-z-a| := abs_sub_le _ _ _
    rw [residue,abs_sub_comm]
    rw [show a-z-a = -z by ring,abs_neg] at v
    linarith only [v,j.drift (a-z),abs_sub a z,n]

/-! Common Gaussian allowances for price and force. The outer moments
and the negative shadow have distinct estimates. -/

def charge (first : Bool) (z money distance : ℝ) :=
    if first then |z| * money+2*distance else money

def tailLoss (first : Bool) (z : ℝ) :=
    charge first z ((182+2*|z|)^2) (182+2*|z|)

def middleLoss (first : Bool) (z : ℝ) :=
    if z < -5 then charge first z (14^2+1) 15
    else charge first z (delta z*(2*(if z < 0 then 1 else 13)+delta z)) (delta z)

def chargeAt (first : Bool) (z : ℝ) :=
    if z ∈ Icc (-7:ℝ) 7 then middleLoss first z else tailLoss first z

structure LossCells : Prop where
    negative : NegativeCells
    corners : CornerCells
    price : (∫ z, chargeAt false z ∂noise) ≤ 0.001
    rate : (∫ z, chargeAt true z ∂noise) ≤ 0.001

def test (first : Bool) (z r : ℝ) := if first then force z r else r^2

theorem estimate {f : Bool} (i : |s^2-t^2| ≤ a) (j : |s-t| ≤ b) (z : ℝ) :
        |test f z s-test f z t| ≤ charge f z a b := by
    cases f
    · exact i
    change |force z s-force z t| ≤ |z| * a+2*b
    rw [show force z s-force z t = z*(s^2-t^2)-2*(s-t) by unfold force; ring]
    refine (abs_sub _ _).trans ?_
    rw [abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
    gcongr

theorem compare_inside (c : LossCells) (j : W.Data p)
        (h : W.Compared P z) (a : P = W.adjacent p.signal z) (f : Bool) :
        |test f z (residue p.receiver W.action z)-test f z (W.localError P)| ≤
            chargeAt f z := by
    rw [chargeAt,if_pos h.range,middleLoss]
    split
    · next e =>
        have i := j.distant c.corners c.negative (by linarith) h a
        have k := h.shadow c.negative (by linarith)
        apply estimate
        · rw [abs_le]
          have m := sq_le_sq.mpr (i.trans (le_abs_self _))
          have n := sq_le_sq.mpr (k.trans (le_abs_self _))
          constructor <;> linarith only [m,n,sq_nonneg (residue p.receiver W.action z),
              sq_nonneg (W.localError P)]
        exact (abs_sub _ _).trans (by linarith only [i,k])
    have u := j.small c.corners h a
    have b : |W.localError P| ≤ if z < 0 then (1:ℝ) else 13 := by
        split
        · exact h.shadow c.negative (by linarith)
        exact h.local_range
    apply estimate _ u
    rw [sq_sub_sq,abs_mul,mul_comm]
    apply mul_le_mul u _ (abs_nonneg _) ((abs_nonneg _).trans u)
    refine (abs_add_le _ _).trans ?_
    linarith only [b,u,abs_sub_abs_le_abs_sub (residue p.receiver W.action z) (W.localError P)]

theorem compare_outside (e : z ∉ Icc (-7:ℝ) 7)
        (t : |r| ≤ 182+2*|z|) (f : Bool) : |test f z r-0| ≤ chargeAt f z := by
    rw [chargeAt,if_neg e,tailLoss]
    have u := sq_le_sq.mpr (t.trans (le_abs_self _))
    have w := estimate (f := f) (s := r) (t := 0)
        (show |r^2-0^2| ≤ (182+2*|z|)^2 by simpa [abs_of_nonneg (sq_nonneg r)] using u)
        (by rwa [sub_zero] : |r-0| ≤ 182+2*|z|) z
    simpa [test,force] using w

theorem charge_int (f : Bool) : Integrable (chargeAt f) noise := by
    have t : Moderate (fun z : ℝ => 182+2*|z|) :=
        (moderate_const _).add ((moderate_const _).mul moderate_id.abs)
    have b : Integrable (tailLoss f) noise := by
        cases f
        · exact t.sq.integrable 0 1
        exact ((moderate_id.abs.mul t.sq).add ((moderate_const 2).mul t)).integrable 0 1
    apply Integrable.piecewise (s := Icc (-7:ℝ) 7) measurableSet_Icc _
        (b.integrableOn (s := (Icc (-7:ℝ) 7)ᶜ))
    unfold IntegrableOn middleLoss
    refine Integrable.piecewise (s := Iio (-5:ℝ)) measurableSet_Iio ?_ ?_
    · apply Integrable.integrableOn
      exact Continuous.integrableOn_Icc (by cases f <;> simp [charge] <;> fun_prop)
    apply Integrable.integrableOn
    let F a z := charge f z (delta z*(2*a+delta z)) (delta z)
    have v (a : ℝ) : Integrable (F a) (noise.restrict (Icc (-7:ℝ) 7)) :=
        Continuous.integrableOn_Icc (by cases f <;> simp [F,charge,delta] <;> fun_prop)
    apply (Integrable.piecewise (s := Iio (0:ℝ)) measurableSet_Iio
        (v 1).integrableOn (v 13).integrableOn).congr
    filter_upwards with x
    by_cases h : x < 0 <;> simp [piecewise,h,F]

/-! Evaluate the two-band incoming price from below at the actual left
trace and from above at the fixed trial offset 35/128. -/

def trunc (f : ℝ → ℝ) (z : ℝ) := if z ∈ Icc (-7:ℝ) 7 then f z else 0

def floorSquare (a x : ℝ) := max a 0 ^ 2 + 2*a*x+x^2

def inFloor (u z : ℝ) :=
    if z < 0 then max (u-0.035) 0 ^ 2 else
        floorSquare (u-0.035) ((8.697-0.051)*inLow u z)

def inCeiling (u z : ℝ) :=
    if z < 0 then (u+1e-7)^2 else (u+8.731*inHigh u z)^2

theorem hinge_square (j : 0 ≤ b) (k : a+b ≤ v) : floorSquare a b ≤ v^2 := by
    unfold floorSquare
    rcases le_total 0 a with i|i
    · rw [max_eq_left i]
      linarith only [pow_le_pow_left₀ (add_nonneg i j) k 2]
    rw [max_eq_right i]
    rcases le_total 0 (a+b) with u|u
    · linarith only [pow_le_pow_left₀ u k 2,sq_nonneg a]
    linarith only [mul_le_mul_of_nonneg_right u j,mul_nonpos_of_nonpos_of_nonneg i j,
        sq_nonneg v]

theorem min_displacement (h : W.Compared P z) (i : W.Incoming) :
        W.u-0.035+(8.697-0.051)*P.prob ≤ W.localError P := by
    unfold localError
    linarith only [h.in_mean i,mul_le_mul_of_nonneg_right i.distances.1 h.prob.1]

theorem floor_error (h : W.Compared P z) (i : W.Incoming) :
        inFloor W.u z ≤ test false z (W.localError P) := by
    have j := min_displacement h i
    unfold inFloor
    split
    · change max _ _ ^ 2 ≤ W.localError P ^ 2
      rw [sq_le_sq,abs_of_nonneg (le_max_right _ _)]
      exact max_le ((show W.u-0.035 ≤ W.localError P by
          linarith only [j,h.prob.1]).trans (le_abs_self _)) (abs_nonneg _)
    next e =>
        have w := (in_prob h i (le_of_not_gt e)).1
        exact hinge_square (mul_nonneg (by norm_num) (logistic_pos _).le)
            (by linarith only [w,j])

theorem ceiling_error (w : NegativeCells) (h : W.Compared P z) (i : W.Incoming)
        (k : W.u = 35/128) :
        test false z (W.localError P) ≤ inCeiling W.u z := by
    have n : 0 ≤ W.localError P := by
        linarith only [min_displacement h i,h.prob.1,k]
    change W.localError P^2 ≤ _
    unfold inCeiling
    split
    · next e =>
        have u := mul_le_mul i.distances.2 (dark_prob w h e.le) h.prob.1 (by norm_num)
        apply pow_le_pow_left₀ n _ 2
        unfold localError
        linarith only [u,h.credit]
    next e =>
        have u := mul_le_mul i.distances.2 (in_prob h i (le_of_not_gt e)).2
            h.prob.1 (by norm_num)
        apply pow_le_pow_left₀ n _ 2
        unfold localError
        linarith only [u,h.credit]

/-! The local residual gives separate pointwise brackets for the price
and its negative derivative. The factor z changes sign on the negative half. -/

def lightPrice (d c z : ℝ) :=
    d^2*outLow d c z^2 - 2*d*0.041*outHigh d c z

def heavyPrice (d c z : ℝ) :=
    d^2*outHigh d c z^2 + 0.041^2

def smallPrice (d c z : ℝ) := if z < 0 then 0 else lightPrice d c z
def bigPrice (d c z : ℝ) := if z < 0 then 0.041^2 else heavyPrice d c z

def smallForce (d c z : ℝ) :=
    if z < 0 then z*0.028^2-4e-8 else z*lightPrice d c z-2*d*outHigh d c z

def bigForce (d c z : ℝ) :=
    if z < 0 then 2*0.028 else
        z*heavyPrice d c z - 2*d*outLow d c z + 2*0.023 +
            2*(0.041-0.023)*outHigh d c z

theorem lit (h : W.Compared P z) (i : W.Outgoing) (k : 0 ≤ z) :
        let l := outLow W.d W.cut z
        let r := outHigh W.d W.cut z
        let x := W.localError P
        W.d*l-(0.023+(0.041-0.023)*r) ≤ x ∧ x ≤ W.d*r ∧
        lightPrice W.d W.cut z ≤ x^2 ∧ x^2 ≤ heavyPrice W.d W.cut z := by
    intro l r x
    have u : 0 ≤ W.d := by linarith only [i.gap.1]
    have b := h.out_mean i k
    have a : P.loss ≤ 0.041 := by linarith only [b,h.prob.2]
    have m : 0 ≤ W.d*l := mul_nonneg u (logistic_pos _).le
    have n : 0 ≤ W.d*P.prob := mul_nonneg u h.prob.1
    have e : P.prob ∈ Icc l r := out_prob h i k
    have o := mul_le_mul_of_nonneg_left e.1 u
    have p := mul_le_mul_of_nonneg_left e.2 u
    have r₀ : x = W.d*P.prob-P.loss := by
        unfold x localError
        rw [i.low,zero_add]
    rw [r₀]
    refine ⟨by linarith only [b,o,e.2],by linarith only [h.credit,p],?_,?_⟩
    · change W.d^2*l^2-2*W.d*0.041*r ≤ _
      linarith only [pow_le_pow_left₀ m o 2,mul_le_mul_of_nonneg_left a n,p,sq_nonneg P.loss]
    change _ ≤ W.d^2*r^2+0.041^2
    linarith only [pow_le_pow_left₀ n p 2,mul_nonneg n h.credit,pow_le_pow_left₀ h.credit a 2]

theorem unlit (c : NegativeCells) (h : W.Compared P z) (i : W.Outgoing) (k : z ≤ 0) :
        W.localError P ∈ Icc (-0.028:ℝ) 2e-8 ∧ W.localError P^2 ≤ 0.028^2 := by
    have a := dark_prob c h k
    have n := mul_le_mul i.gap.2 a h.prob.1 (by norm_num)
    have m := mul_le_mul_of_nonneg_right i.gap.1 h.prob.1
    have j : W.localError P ∈ Icc (-0.028:ℝ) 2e-8 := by
        rw [localError,i.low]
        constructor <;> linarith only [m,n,h.dark_mean i,h.credit,h.prob.1]
    exact ⟨j,sq_le_sq.mpr ((abs_le.mpr ⟨j.1,by linarith only [j.2]⟩).trans (le_abs_self _))⟩

theorem pricing (c : NegativeCells) (h : W.Compared P z) (i : W.Outgoing) :
        test false z (W.localError P) ∈ Icc (smallPrice W.d W.cut z) (bigPrice W.d W.cut z) ∧
        test true z (W.localError P) ∈ Icc (smallForce W.d W.cut z) (bigForce W.d W.cut z) := by
    change W.localError P^2 ∈ _ ∧ force z (W.localError P) ∈ _
    unfold smallPrice bigPrice smallForce bigForce force
    split
    · next e =>
        obtain ⟨v,t⟩ := unlit c h i e.le
        refine ⟨⟨sq_nonneg _,by linarith only [t]⟩,?_,?_⟩
        · linarith only [v.2,mul_le_mul_of_nonpos_left t e.le]
        linarith only [v.1,mul_nonpos_of_nonpos_of_nonneg e.le (sq_nonneg (W.localError P))]
    next e =>
        have k := le_of_not_gt e
        obtain ⟨a,b,j,d⟩ := lit h i k
        refine ⟨⟨j,d⟩,?_,?_⟩
        · linarith only [b,mul_le_mul_of_nonneg_left j k]
        linarith only [a,mul_le_mul_of_nonneg_left d k]

/-! Integrability of all scalar test curves and comparison against the
full risk and force, with the remote charge applied exactly once. -/

theorem logistic_cont : Continuous logistic := by
    unfold logistic
    exact continuous_const.div (by fun_prop) (fun _ => by positivity)

theorem low_cont (i : u ≤ 0.66) :
        ContinuousOn (inLow u) (Icc (-7:ℝ) 7) := by
    have v : ContinuousOn (fun z => gapLog (0.027*max (u-z) 0)) (Icc (-7:ℝ) 7) := by
        apply ContinuousOn.log (by fun_prop)
        intro x e
        have k : max (u-x) 0 ≤ 7.66 :=
            max_le (by linarith only [e.1,i]) (by norm_num)
        linarith only [k]
    exact logistic_cont.comp_continuousOn (ContinuousOn.add (by fun_prop) v)

theorem trunc_int (j : ContinuousOn f (Icc (-7:ℝ) 7))
        (i : ContinuousOn g (Icc (-7:ℝ) 7)) :
        Integrable (trunc fun z => if z < 0 then f z else g z) noise := by
    have e : ∀ f : ℝ → ℝ, trunc f = (Icc (-7:ℝ) 7).indicator f := by
        intro k
        ext z
        simp [indicator,trunc]
    rw [e,integrable_indicator_iff measurableSet_Icc]
    exact Integrable.piecewise (s := Iio (0:ℝ)) measurableSet_Iio
        (j.integrableOn_Icc.integrableOn) (i.integrableOn_Icc.integrableOn)

theorem floor_int (h : u ≤ 0.66) : Integrable (trunc (inFloor u)) noise := by
    apply trunc_int continuousOn_const
    unfold floorSquare
    have k := low_cont h
    fun_prop

theorem ceil_int (u : ℝ) : Integrable (trunc (inCeiling u)) noise := by
    have k : Continuous (inHigh u) := logistic_cont.comp (by fun_prop)
    apply trunc_int continuousOn_const
    fun_prop

theorem outward_int (d c : ℝ) :
        Integrable (trunc (smallPrice d c)) noise ∧
        Integrable (trunc (bigPrice d c)) noise ∧
        Integrable (trunc (smallForce d c)) noise ∧
        Integrable (trunc (bigForce d c)) noise := by
    have l : Continuous (outLow d c) := logistic_cont.comp (by fun_prop)
    have b : Continuous (outHigh d c) := logistic_cont.comp (by fun_prop)
    have q : Continuous (lightPrice d c) := by unfold lightPrice; fun_prop
    have v : Continuous (heavyPrice d c) := by unfold heavyPrice; fun_prop
    exact ⟨trunc_int continuousOn_const q.continuousOn,
        trunc_int continuousOn_const v.continuousOn,trunc_int (by fun_prop) (by fun_prop),
        trunc_int continuousOn_const (by fun_prop)⟩

theorem test_int (h : Occupied.Fixed g) (u : ℝ) (b : Bool) :
        Integrable (fun z => test b z (residue g u z)) noise := by
    have i := residue_mod h.mod u
    cases b
    · exact i.sq.integrable 0 1
    exact ((moderate_id.mul i.sq).sub ((moderate_const 2).mul i)).integrable 0 1

def avg (f : ℝ → ℝ) := ∫ z, trunc f z ∂noise

theorem integrated (c : LossCells) (j : W.Data p) (h : Occupied.Fixed p.receiver)
        (b : Bool) (k : Integrable (trunc f) noise)
        (l : ∀ P z, W.Compared P z → f z ≤ test b z (W.localError P)) :
        avg f - 0.001 ≤ ∫ z, test b z (residue p.receiver W.action z) ∂noise := by
    have t : (∫ z, chargeAt b z ∂noise) ≤ 0.001 := by cases b; exact c.price; exact c.rate
    have u : |W.action| ≤ 57 := by
        rw [abs_le]
        exact ⟨by linarith only [j.box.common.action.1],j.box.common.action.2⟩
    refine le_trans (sub_le_sub (le_refl (avg f)) t) ?_
    unfold avg
    rw [← integral_sub k (charge_int b)]
    refine integral_mono (k.sub' (charge_int b)) (test_int h _ _) fun z => ?_
    rw [trunc]
    split
    · next e =>
        have a := j.test e
        linarith only [(abs_le.mp (compare_inside c j a rfl b)).1,l _ _ a]
    next e => linarith only [(abs_le.mp (compare_outside e (drift h u z) b)).1]

theorem integrated_upper (c : LossCells) (j : W.Data p) (h : Occupied.Fixed p.receiver)
        (b : Bool) (k : Integrable (trunc f) noise)
        (l : ∀ P z, W.Compared P z → test b z (W.localError P) ≤ f z) :
        (∫ z, test b z (residue p.receiver W.action z) ∂noise) ≤ avg f + 0.001 := by
    have t : (∫ z, chargeAt b z ∂noise) ≤ 0.001 := by cases b; exact c.price; exact c.rate
    have u : |W.action| ≤ 57 := by
        rw [abs_le]
        exact ⟨by linarith only [j.box.common.action.1],j.box.common.action.2⟩
    apply le_trans _ (add_le_add (le_refl (avg f)) t)
    unfold avg
    rw [← integral_add k (charge_int b)]
    refine integral_mono (test_int h _ _) (k.add (charge_int b)) fun z => ?_
    rw [trunc]
    split
    · next e =>
        have a := j.test e
        linarith only [(abs_le.mp (compare_inside c j a rfl b)).2,l _ _ a]
    next e => linarith only [(abs_le.mp (compare_outside e (drift h u z) b)).2]

end Window

end SeventhTest

namespace SeventhTest

open Shape Lateral

variable {s t v y z u d a b r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

open Window

/-! The incoming test is transported to the actual cut by the exact
movement difference. The upper comparison uses one feasible alternative. -/

def shift (t : ℝ) := (t-49.45)*(t+49.45-2*44.86)/25

def incomingLo (t : ℝ) := 0.9300719080-0.035*|t-49.45|
def incomingHi (t : ℝ) := 0.9760208633+0.002*|t-49.45|

structure IncomingCells : Prop where
    floor : ∀ u ∈ Icc (0:ℝ) 0.66,
        0.9300719080 ≤ (44.60836+u-49.45)^2/25 + Window.avg (inFloor u) - 0.001
    ceiling : (44.57489+35/128-49.45)^2/25 +
        Window.avg (inCeiling (35/128)) + 0.001 ≤ 0.9760208633

theorem pivot (t a : ℝ) : (a-t)^2/25 - shift t = (a-49.45)^2/25 +
        0.08*(44.86-a)*(t-49.45) := by
    unfold shift
    ring

theorem pivot_cost (h : |0.08*(44.86-a)| ≤ k) (t : ℝ) :
        |(a-t)^2/25 - shift t - (a-49.45)^2/25| ≤ k*|t-49.45| := by
    rw [pivot,add_sub_cancel_left,abs_mul]
    exact mul_le_mul_of_nonneg_right h (abs_nonneg _)

variable (c : LossCells) (h : Root p q) (i : SeventhInput p q)

include c h i

theorem actual (e : IncomingCells) (m : u ∈ Icc (0:ℝ) 0.66) (t : ℝ) :
        incomingLo t ≤ conditional p.receiver t (after p false (q.h false)+u)-shift t := by
    let W := incoming p q u
    have j := Window.integrated c (first_data h i m) (Occupied.fixed h false) false
        (floor_int m.2) (fun _ _ g => floor_error g (starts h i m))
    change Window.avg (inFloor u)-0.001 ≤
        ∫ z, residue p.receiver W.action z^2 ∂noise at j
    rw [risk_residue h.equations.moderate] at j
    have l : (44.60836+u-49.45)^2 ≤ (W.action-49.45)^2 := by
        rw [sq_le_sq,abs_of_nonpos (by linarith only [m.2] : 44.60836+u-49.45 ≤ 0)]
        refine le_trans ?_ (neg_le_abs _)
        change _ ≤ -(after p false (q.h false)+u-49.45)
        linarith only [i.action.2]
    have n : |0.08*(44.86-W.action)| ≤ 0.035 := by
        change |0.08*(44.86-(after p false (q.h false)+u))| ≤ 0.035
        rw [abs_le]
        constructor <;> linarith only [m.1,m.2,i.action.1,i.action.2]
    change incomingLo t ≤ conditional p.receiver t W.action-shift t
    unfold incomingLo conditional
    linarith only [j,l,(abs_le.mp (pivot_cost n t)).1,e.floor _ m]

theorem alternative (e : IncomingCells) (t : ℝ) :
        conditional p.receiver t (after p false (q.h false)+35/128)-shift t ≤ incomingHi t := by
    let W := incoming p q (35/128)
    have m : (35/128:ℝ) ∈ Icc (0:ℝ) 0.66 := by constructor <;> norm_num
    have j := integrated_upper c (first_data h i m) (Occupied.fixed h false) false
        (ceil_int _) (fun _ _ g => ceiling_error c.negative g (starts h i m) rfl)
    change (∫ z, residue p.receiver W.action z^2 ∂noise) ≤
        Window.avg (inCeiling (35/128))+0.001 at j
    rw [risk_residue h.equations.moderate] at j
    have l : (W.action-49.45)^2 ≤ (44.57489+35/128-49.45)^2 := by
        rw [sq_le_sq]
        change |after p false (q.h false)+35/128-49.45| ≤ _
        rw [abs_of_nonpos (by linarith only [i.action.2] :
            after p false (q.h false)+35/128-49.45 ≤ 0)]
        refine le_trans ?_ (neg_le_abs _)
        linarith only [i.action.1]
    have n : |0.08*(44.86-W.action)| ≤ 0.002 := by
        change |0.08*(44.86-(after p false (q.h false)+35/128))| ≤ 0.002
        rw [abs_le]
        constructor <;> linarith only [i.action.1,i.action.2]
    change conditional p.receiver t W.action-shift t ≤ incomingHi t
    unfold incomingHi conditional
    linarith only [j,l,(abs_le.mp (pivot_cost n t)).2,e.ceiling]

theorem incoming_price (e : IncomingCells) (b : Regular p) :
        let t := seventhCut q
        conditional p.receiver t (seventhAction p q)-shift t ∈
            Icc (incomingLo t) (incomingHi t) := by
    intro t
    let a := before p false t
    let B := after p false (q.h false)
    have m : a-B ∈ Icc (0:ℝ) 0.66 := ⟨sub_nonneg.mpr i.incoming.1,
        sub_le_iff_le_add'.mpr i.incoming.2⟩
    have u := actual c h i e m t
    have y : after p false (q.h false)+(a-B) = a := add_sub_cancel _ _
    rw [y] at u
    have w : conditional p.receiver t a = conditional p.receiver t (seventhAction p q) :=
        h.equations.side_tie false t
    rw [w] at u
    exact ⟨u,(sub_le_sub (b.best t _ (Or.inr rfl) _) le_rfl).trans (alternative c h i e t)⟩

end SeventhTest

namespace SeventhTest

open Shape Lateral

variable {s t v y z u d a b c r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

open Window

/-! Seventh-cut localization by strict price and force separation.
The surviving integer endpoints are converted to the specified open ranges. -/

def missed (d t : ℝ) : Prop :=
    512*d ∉ Icc (4758:ℝ) 4882 ∨ 512*t ∉ Icc (25269:ℝ) 25361

/-- Each discarded rectangle must violate at least one of these four
one-dimensional quadrature inequalities. -/
def violation (t d c h : ℝ) : Prop :=
    0.08*h < Window.avg (smallForce d c)-0.001 ∨
    Window.avg (bigForce d c)+0.001 < 0.08*h ∨
    incomingHi t < h^2/25-shift t+Window.avg (smallPrice d c)-0.001 ∨
    h^2/25-shift t+Window.avg (bigPrice d c)+0.001 < incomingLo t

structure Cells : Prop where
    loss : LossCells
    prices : IncomingCells
    excluded : ∀ s ∈ Icc (40.36884:ℝ) 40.37449, ∀ t ∈ Icc (47.55:ℝ) 55.4,
        ∀ B ∈ Icc (44.57489:ℝ) 44.60836, ∀ d ∈ Icc (8.4:ℝ) 12.125,
        B+d-t ∈ Icc (0.41*d) (0.55*d) → crossing s t d ∈ Icc (2.6:ℝ) (0.38*d) →
        missed d t → violation t d (crossing s t d) (B+d-t)

theorem outgoing_bounds (c : LossCells) (h : Root p q) (i : SeventhInput p q) :
        let W := outgoing p q
        let r := risk p.receiver W.B
        let k := 0.08*(W.B-W.t)
        r ∈ Icc (Window.avg (smallPrice W.d W.cut)-0.001)
            (Window.avg (bigPrice W.d W.cut)+0.001) ∧
        k ∈ Icc (Window.avg (smallForce W.d W.cut)-0.001)
            (Window.avg (bigForce W.d W.cut)+0.001) := by
    intro W r k
    have a := next_data h i
    have b := Occupied.fixed h false
    have v := stops h i
    have y : W.action = W.B := add_zero _
    have e : (∫ z, test false z (residue p.receiver W.action z) ∂noise) = r := by
        rw [y]
        exact risk_residue h.equations.moderate _
    have d : (∫ z, test true z (residue p.receiver W.action z) ∂noise) = k := by
        rw [y]
        have t : velocity p.receiver W.B = 0.08*(W.t-W.B) :=
            h.equations.side_euler (p := p) (x := W.t) (l := false) (Or.inr (rfl : W.B = _))
        refine (force_residue h.equations.moderate W.B).trans ?_
        unfold k
        rw [t]
        ring
    obtain ⟨j,l,f,g⟩ := outward_int W.d W.cut
    rw [← e,← d]
    exact ⟨⟨Window.integrated c a b false j (fun _ _ u => (pricing c.negative u v).1.1),
        integrated_upper c a b false l (fun _ _ u => (pricing c.negative u v).1.2)⟩,
        Window.integrated c a b true f (fun _ _ u => (pricing c.negative u v).2.1),
        integrated_upper c a b true g (fun _ _ u => (pricing c.negative u v).2.2)⟩

theorem seventh (e : Cells) (j : Regular p) (h : Root p q) (i : SeventhInput p q) :
        Seventh p q := by
    let W := outgoing p q
    have u : W.Outgoing := stops h i
    have g := first_geometry h
    have k : W.B-W.t ∈ Icc (0.41*W.d) (0.55*W.d) := g.offset
    have z : W.A+W.d = W.B := add_sub_cancel _ _
    have m : ¬missed W.d W.t := by
        intro a
        have w : W.A+W.d-W.t ∈ Icc (0.41*W.d) (0.55*W.d) := by rwa [z]
        have r := e.excluded W.s u.start W.t u.second W.A u.atom W.d u.gap w u.center a
        rw [z] at r
        have b : conditional p.receiver W.t W.B - shift W.t ∈
                Icc (incomingLo W.t) (incomingHi W.t) :=
            incoming_price e.loss h i e.prices j
        unfold conditional at b
        obtain ⟨x,y⟩ := outgoing_bounds e.loss h i
        change risk p.receiver W.B ∈ Icc (Window.avg (smallPrice W.d W.cut)-0.001)
            (Window.avg (bigPrice W.d W.cut)+0.001) at x
        change 0.08*(W.B-W.t) ∈ Icc (Window.avg (smallForce W.d W.cut)-0.001)
            (Window.avg (bigForce W.d W.cut)+0.001) at y
        change violation W.t W.d W.cut (W.B-W.t) at r
        rcases r with l|l|l|l
        · exact l.not_ge y.1
        · exact l.not_ge y.2
        · linarith only [x.1,l,b.2]
        linarith only [x.2,l,b.1]
    obtain ⟨a,b⟩ := not_or.mp m
    have d := not_not.mp a
    have t := not_not.mp b
    refine ⟨?_,?_,?_⟩
    · change W.t ∈ _
      constructor <;> linarith only [t.1,t.2]
    · change W.B ∈ _
      constructor <;> linarith only [d.1,d.2,z,u.atom.1,u.atom.2]
    change W.d ∈ _
    constructor <;> linarith only [d.1,d.2]

end SeventhTest

end

end Witsenhausen.Anchor
