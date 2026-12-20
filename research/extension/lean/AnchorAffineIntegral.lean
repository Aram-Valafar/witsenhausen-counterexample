import AnchorTailDistance

/-! Bounds on the six reference signal ranges from the retained integer
coefficients. A fixed central source interval controls the whole
posterior, including when tested on the other root. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Occupied

open Reference Panel

variable {p : Policy} {a : Chart} {x : ℝ}

def amplitudeCap : Index → ℝ := ![1,7,14,21,29,37]

theorem coefficient_caps (i : Index) :
        |Panel.center i|+amplitude i+0.004 ≤ amplitudeCap i := by
    have sizes (k : Index) : size k =
            ![117000121786101,117417838201157,118466535951936,
                121128071550181,125665296193802,131767362488989] k := by
        simp only [size,Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty,add_zero]
        fin_cases k <;> rfl
    have zeros (k : Index) : coefficient k 0 =
            ![0,6568198954059681,13312425405511134,
                20387387102099504,27919069043051018,36005799848095650] k := by fin_cases k <;> rfl
    rw [Panel.center,scaled,amp_scaled,sizes,zeros]
    fin_cases i <;> norm_num [amplitudeCap,Matrix.cons_val]

theorem trace_cap (h : Root p a) (l : Bool) (i : Index)
        (hx : x ∈ Icc (a.atPrev l i) (a.atCut l i)) :
        |trace p l (a.atPrev l i) (a.atCut l i) x| ≤ amplitudeCap i := by
    have v : Valid i (a.atPrev l i) (a.atCut l i) := (of_root h).basic.valid l i
    obtain ⟨r,z,m,w⟩ := v.cover hx
    have e : mapped a.toSix l i x ∈ Icc (prev i 0) (base i) := by
        unfold mapped
        rw [← w,v.nom r m]
        exact coord_mem i r m
    have b := range_signal i e
    have u : profileRadius i (mapped a.toSix l i x) ≤ 0.0034 := by
        unfold profileRadius
        split_ifs <;> norm_num
    have f : |phase a.toSix l| ≤ 1e-7 := by
        cases l <;> simpa only [phase,Bool.false_eq_true,if_true,if_false,abs_neg]
            using h.core.phase
    have k := ((h.core.sides l).profiles i x hx).trans u
    unfold centered at k
    have c := coefficient_caps i
    rw [abs_le]
    constructor <;> linarith only [(abs_le.mp k).1,(abs_le.mp k).2,
        (abs_le.mp b).1,(abs_le.mp b).2,(abs_le.mp f).1,(abs_le.mp f).2,c,
        le_abs_self (Panel.center i),neg_le_abs (Panel.center i)]

theorem middle (h : Root p a) (l : Bool) (e : x ∈ Ioo (-3:ℝ) 3) : |enc p l x| ≤ 1 := by
    have c : x ∈ Ioo (a.atPrev l 0) (a.atCut l 0) := by
        change -a.t (!l) < x ∧ x < a.t l
        constructor <;> linarith only [e.1,e.2,(h.core.sides l).first.1,
            (h.core.sides (!l)).first.1]
    rw [← trace_inside p l c]
    exact trace_cap h l 0 (Ioo_subset_Icc_self c)

theorem mass_center : 0.25 ≤ Shape.mass (-3) 3 := by
    have b : 1/15 ≤ sourcePDF 0 := by
        simp only [sourcePDF,gaussianPDFReal,NNReal.coe_ofNat,sub_zero,zero_pow (by decide : 2 ≠ 0),
            neg_zero,zero_div,Real.exp_zero,mul_one,← one_div]
        apply one_div_le_one_div_of_le (by positivity)
        exact Real.sqrt_le_iff.mpr ⟨by norm_num,by linarith only [Real.pi_le_four]⟩
    have y := Shape.mass_integral (-3) 3
    rw [y]
    have k : (∫ _ in Ioo (-3:ℝ) 3, (0.05:ℝ)) ≤ ∫ x in Ioo (-3:ℝ) 3, sourcePDF x := by
        apply setIntegral_mono_on (integrable_const _)
            (integrable_gaussianPDFReal _ _).integrableOn measurableSet_Ioo
        intro x e
        change (0.05:ℝ) ≤ sourcePDF x
        rw [sourcePDF_exp]
        have v : 0.82 ≤ Real.exp (-(x^2/50)) := by
            refine le_trans ?_ (Real.add_one_le_exp _)
            nlinarith only [mul_nonneg (sub_nonneg.mpr e.1.le) (sub_nonneg.mpr e.2.le)]
        exact le_trans (by norm_num) (mul_le_mul b v (by norm_num) (sourcePDF_pos _).le)
    rw [setIntegral_const,smul_eq_mul,Real.volume_real_Ioo] at k
    exact le_trans (by norm_num) k

end Occupied

namespace Occupied

variable {p : Policy} {a : Chart} {g : ℝ → ℝ}

/-! Absolute controls for either fixed Bayes receiver. Both estimates
are uniform on trial actions, with no stationarity or optimization
assumption at those actions. -/

structure Fixed (g : ℝ → ℝ) : Prop where
    mod : Moderate g
    drift : ∀ y, |g y-y| ≤ |y|+2

theorem fixed (h : Root p a) (l : Bool) : Fixed (dec p l) := by
    refine ⟨h.equations.side_mod l,fun y => ?_⟩
    have m := (h.equations.ordered_side l).measurable
    have k : 0.25*phi (|y|+1) ≤ density (enc p l) y := by
        refine (mul_le_mul_of_nonneg_right mass_center (phi_pos _).le).trans ?_
        rw [Shape.mass,← smul_eq_mul,← setIntegral_const]
        have i := kernel_integrable m y
        refine (setIntegral_mono_on (integrable_const _) i.integrableOn
            measurableSet_Ioo ?_).trans (setIntegral_le_integral i (.of_forall fun _ =>
                (phi_pos _).le))
        intro x hx
        exact phi_mono ((abs_sub _ _).trans
            ((add_le_add le_rfl (middle h l hx)).trans (le_abs_self _)))
    have u : Real.exp (-1.5) ≤ 0.25 := by
        rw [Real.exp_neg,inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
        have b := mul_le_mul Real.exp_one_gt_d9.le (Real.add_one_le_exp 0.5)
            (by norm_num) (Real.exp_pos _).le
        rw [← Real.exp_add,show (1:ℝ)+0.5 = 1.5 by norm_num] at b
        exact le_trans (by norm_num) b
    have v := (mul_le_mul_of_nonneg_right u (phi_pos (|y|+1)).le).trans
        (k.trans (density_upper m y))
    rw [phi_exp (|y|+1),phi_exp (y-posterior (enc p l) y),mul_left_comm,← Real.exp_add,
        mul_le_mul_iff_right₀ (phi_pos _),Real.exp_le_exp] at v
    rw [h.equations.side_bayes]
    apply le_of_sq_le_sq _ (by positivity)
    rw [sq_abs,sub_sq_comm]
    linarith only [v,abs_nonneg y]

theorem fourth_moment : (∫ z, z^4 ∂noise) = 3 := by
    have k (x : ℝ) : HasDerivAt (fun z : ℝ => z^3) (3*x^2) x := by
        apply ((hasDerivAt_id' x).pow 3).congr_deriv
        norm_num
    have e := stein (moderate_pow 3) ((moderate_const 3).mul moderate_id.sq) k
    rw [integral_const_mul,noise_second,mul_one] at e
    simp_rw [show ∀ z : ℝ, z*z^3 = z^4 from fun _ => by ring] at e
    exact e

namespace Fixed

variable (h : Fixed g)

theorem err_le (h : Fixed g) (v z : ℝ) :
        (err g v z)^2 ≤ 2*(|v|+2)^2+8*z^2 := by
    have w : |err g v z| ≤ (|v|+2)+2*|z| := by
        have t := abs_add_le (g (v+z)-(v+z)) z
        rw [show g (v+z)-(v+z)+z = g (v+z)-v by ring] at t
        unfold err
        linarith only [t,h.drift (v+z),abs_add_le v z]
    have t := pow_le_pow_left₀ (abs_nonneg _) w 2
    rw [sq_abs] at t
    nlinarith only [t,sq_abs z,sq_nonneg (|v|+2-2*|z|)]

def riskCap (v : ℝ) := 2*(|v|+2)^2+8
def speedCap (v : ℝ) := 4*(|v|+2)^2+25

include h

theorem price (v : ℝ) : risk g v ≤ riskCap v := by
    refine (integral_mono ((h.mod.err v).sq.integrable 0 1)
        (show Integrable (fun z => 2*(|v|+2)^2+8*z^2) noise by
            exact (integrable_const _).add ((moderate_id.sq.integrable 0 1).const_mul _))
        (h.err_le v)).trans_eq ?_
    rw [integral_add (integrable_const _) ((moderate_id.sq.integrable 0 1).const_mul _),
        Moments.constant,integral_const_mul,noise_second,mul_one]
    rfl

theorem speed (v : ℝ) : |velocity g v| ≤ speedCap v := by
    let A := |v|+2
    let f := err g v
    let B := fun z : ℝ => (3*A^2+1)+(A^2+12)*z^2+4*z^4
    have m : Moderate B := by unfold B; fun_prop
    have n : Moderate f := h.mod.err v
    rw [velocity_integral h.mod]
    refine abs_integral_le_integral_abs.trans ((integral_mono
        (((moderate_id.mul n.sq).sub ((moderate_const 2).mul n)).abs.integrable 0 1)
        (m.integrable 0 1) ?_).trans_eq ?_)
    · intro z
      have a : f z^2 ≤ 2*A^2+8*z^2 := h.err_le v z
      change |z*f z^2-2*f z| ≤ B z
      refine (abs_sub _ _).trans ?_
      rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg (f z)),
          abs_of_pos (by norm_num : (0:ℝ) < 2)]
      have t : |z| ≤ (1+z^2)/2 := by nlinarith only [sq_nonneg (|z|-1),sq_abs z]
      unfold B
      nlinarith only [mul_le_mul t a (sq_nonneg _) (by positivity),
          sq_nonneg (|f z|-1),sq_abs (f z),a]
    have a := (integrable_const (μ := noise) (3*A^2+1))
    have b := (moderate_id.sq.integrable 0 1).const_mul (A^2+12)
    have c : Integrable (fun z => 3*A^2+1+(A^2+12)*z^2) noise := a.add b
    unfold B
    rw [integral_add c
        (((moderate_pow 4).integrable 0 1).const_mul _),integral_add a b,
        integral_const_mul,integral_const_mul,Moments.constant,noise_second,fourth_moment]
    unfold speedCap A
    ring

end Fixed

end Occupied

namespace Occupied

open Panel

/-! Two functionals on a matched finite interval. The same affine
motion differentiates either the cost with a fixed receiver, or a
term of the occupied-cost primitive with a moving upper boundary. -/

inductive Kind where
    | money
    | head
    | rest
deriving DecidableEq

namespace Kind

def weight : Kind → ℝ → ℝ
    | money => sourcePDF
    | head => Shape.F
    | rest => fun x => -survival x

def derivWeight : Kind → ℝ → ℝ
    | money => fun x => -x/25*sourcePDF x
    | head | rest => sourcePDF

theorem weight_deriv (k : Kind) (x : ℝ) : HasDerivAt k.weight (k.derivWeight x) x := by
    cases k
    · exact sourcePDF_deriv x
    · exact Cal.F_deriv x
    have h := (Cal.F_deriv x).sub_const 1
    simp only [Cal.F_tail,sub_right_comm,sub_self,zero_sub] at h
    exact h

def amount (k : Kind) (x v r : ℝ) :=
    if k = money then (v-x)^2/25+r else v

def charge (k : Kind) (g : ℝ → ℝ) (x v : ℝ) := k.weight x * k.amount x v (risk g v)

theorem continuous (k : Kind) {g : ℝ → ℝ} (m : Moderate g) :
        Continuous (uncurry (k.charge g)) := by
    have u : Continuous k.weight := continuous_iff_continuousAt.mpr
        fun x => (k.weight_deriv x).continuousAt
    have v := (risk_differentiable m).continuous
    unfold uncurry charge amount
    split_ifs <;> fun_prop

def dot (k : Kind) (x v X V s : ℝ) :=
    if k = money then 0.08*(v-x)*(V-X)+s*V else V

def rate (k : Kind) (x v w X V W r s : ℝ) :=
    (W*k.weight x+w*(k.derivWeight x*X))*k.amount x v r +
        w*k.weight x*k.dot x v X V s

end Kind

structure Node where
    x : ℝ
    v : ℝ
    w : ℝ

namespace Node

def val (A : Node) (k : Kind) (g : ℝ → ℝ) := A.w * k.charge g A.x A.v

def along (A B : Node) (t : ℝ) : Node :=
    ⟨mix B.x A.x t,mix B.v A.v t,mix B.w A.w t⟩

def motion (A B : Node) (k : Kind) (t r s : ℝ) :=
    let C := A.along B t
    k.rate C.x C.v C.w (A.x-B.x) (A.v-B.v) (A.w-B.w) r s

theorem mix_deriv (x y t : ℝ) : HasDerivAt (mix x y) (y-x) t := by
    simpa only [mul_one] using (((hasDerivAt_id' t).const_mul (y-x)).const_add x)

theorem amount_deriv (k : Kind) (A B : Node) {g : ℝ → ℝ} (h : Moderate g) (t : ℝ) :
        let C := A.along B t
        HasDerivAt (fun z => let Y := A.along B z
            k.amount Y.x Y.v (risk g Y.v))
            (k.dot C.x C.v (A.x-B.x) (A.v-B.v) (velocity g C.v)) t := by
    have u := mix_deriv B.x A.x t
    have v := mix_deriv B.v A.v t
    simp only [along,Kind.amount,Kind.dot]
    split
    · apply ((((v.sub u).pow 2).div_const 25).add ((risk_deriv h _).comp t v)).congr_deriv
      norm_num
      ring
    exact v

theorem rate_deriv (k : Kind) (A B : Node) {g : ℝ → ℝ} (h : Moderate g) (t : ℝ) :
        let C := A.along B t
        HasDerivAt (fun z => (A.along B z).val k g)
            (A.motion B k t (risk g C.v) (velocity g C.v)) t := by
    have w := mix_deriv B.w A.w t
    have v := (k.weight_deriv _).comp t (mix_deriv B.x A.x t)
    simp only [val,Kind.charge,← mul_assoc]
    exact (w.mul v).mul (amount_deriv k A B h t)

def Test (A B : Node) (k : Kind) (u bound : ℝ) :=
    ∀ t ∈ Icc (0:ℝ) 1, ∀ r s : ℝ, 0 ≤ r →
        r ≤ Fixed.riskCap (A.along B t).v → |s| ≤ Fixed.speedCap (A.along B t).v →
        |A.motion B k t r s - u| ≤ bound

theorem bound {k : Kind} {A B : Node} {g : ℝ → ℝ} {u v : ℝ}
        (h : Fixed g) (w : A.Test B k u v) :
        |A.val k g-B.val k g-u| ≤ v := by
    obtain ⟨t,m,e⟩ := Cal.between (s := 1) (t := 0) (rate_deriv k A B h.mod) one_ne_zero
    rw [uIcc_of_le zero_le_one] at m
    have l := w t m _ _ (risk_nonneg _ _) (h.price _) (h.speed _)
    rw [e,slope_def_field,sub_zero,div_one] at l
    have a : A.along B 1 = A := by simp [along,mix]
    have b : A.along B 0 = B := by simp [along,mix]
    rwa [a,b] at l

end Node

end Occupied

namespace Occupied

open Reference Panel CentralNorm Distance

/-! The numerical tests on the two nominal pieces of each core interval
and on a single exterior interval. Length changes are signed. Only the
last part of the forward primitive carries a boundary subtraction. -/

def baseCap (k : Kind) (i : Index) (r : Bool) : ℝ :=
    match k with
    | .money => if (i = 1 ∨ i = 2) ∧ r = false then 0.001 else 0.0001
    | .head => if i = 5 then (if r then 0.65 else 0.055)
        else if i = 4 ∧ r = true then 0.071 else 0.002
    | .rest => 0.002

def innerBoundary (k : Kind) (i : Index) (r : Bool) (bill : ℝ) :=
    if k = .head ∧ i = 5 ∧ r = true then bill else 0

def node (t : Edges) (l : Bool) (i : Index) (r : Bool) (z v : ℝ) : Node :=
    let u := low t l i
    let b := t l i
    ⟨point t l i r z,v,stop i r u b-start i r u b⟩

def intervalCap (i : Index) (v : ℝ) :=
    |v| ≤ amplitudeCap i ∧ (i = 5 → v ∈ Icc (35.87:ℝ) 36.3)

structure EdgesAt (s t : Edges) (d : ℝ) : Prop where
    pos : 0 < d
    one : Basic s
    two : Basic t
    small : ∀ l (i : Fin 5),
        |s l i.castSucc-t l i.castSucc| ≤ 2.68*d*net (cutRow i)
    end_le : ∀ l, |s l 5-t l 5| ≤ d

def close (d : ℝ) (i : Index) (r : Bool) (z v w : ℝ) :=
    |v-w| ≤ 2.68*d*(net (shapeRow i (coord i r z))+1.2e-6)

structure ChangeCells : Prop where
    inner : ∀ (s t : Edges) (d : ℝ), EdgesAt s t d → ∀ l i r,
        ∀ z ∈ Icc (0:ℝ) 1, ∀ v w : ℝ, intervalCap i v → intervalCap i w →
        close d i r z v w → ∀ C ∈ Icc (35.87:ℝ) 36.3, ∀ k : Kind,
            (node s l i r z v).Test (node t l i r z w) k
                (innerBoundary k i r (C*(s l 5-t l 5))) (baseCap k i r*d)
    exterior : ∀ (x v w X V W r s : ℝ), H ≤ x → |v| ≤ 2*x+6 → w ∈ Icc 0 x →
        |X| ≤ 24 → |V| ≤ 2.41 → |W| ≤ 25 → 0 ≤ r → r ≤ Fixed.riskCap v →
        |s| ≤ Fixed.speedCap v → ∀ k : Kind, k ≠ .head →
            |k.rate x v w X V W r s| ≤
                0.0001 * Real.exp (-Lateral.exponent H x/2)

structure Paired (p : Policy) (a : Chart) (q : Policy) (b : Chart) (d : ℝ) : Prop
        extends Pair p a q b d where
    core : Comparison p a q b (2.68*d)

variable {p q : Policy} {a b : Chart} {d z : ℝ}

theorem Paired.edges (h : Paired p a q b d) : EdgesAt a.atCut b.atCut d := by
    refine ⟨h.pos,(of_root h.one).basic,(of_root h.two).basic,h.core.inner.1,?_⟩
    intro l
    have e := (h.bounds l 0).2
    rw [a.start,b.start,Distance.scale,pow_zero,one_mul] at e
    exact e

theorem cap_sample (h : Root p a) (l : Bool) (i : Index) (r : Bool)
        (t : z ∈ Icc 0 1) : intervalCap i (sample p a l i r z) := by
    have e := cast_mem ((of_root h).basic.valid l i) r t
    refine ⟨trace_cap h l i e,?_⟩
    rintro rfl
    exact (h.core.sides l).fifth_range _ e

theorem Paired.close (h : Paired p a q b d) (l : Bool) (i : Index) (r : Bool)
        (t : z ∈ Icc 0 1) :
        Occupied.close d i r z (sample p a l i r z) (sample q b l i r z) := by
    have e (c : Chart) (u : Basic c.atCut) :
            mapped c.toSix l i (point c.atCut l i r z) = coord i r z :=
        (u.valid l i).nom r t
    have one := e a h.edges.one
    have two := e b h.edges.two
    have k := h.core.inner.2 l i _ _ (cast_mem (h.edges.one.valid l i) r t)
        (cast_mem (h.edges.two.valid l i) r t) (one.trans two.symm)
    have u : |phase a.toSix l-phase b.toSix l| ≤ 2.68*d*1.2e-6 := by
        cases l <;> simpa only [phase,Bool.false_eq_true,if_true,if_false,neg_sub_neg,
            abs_sub_comm (midpoint b.toFirst)] using h.core.phase
    unfold point at one
    rw [one] at k
    unfold Occupied.close sample point
    unfold centered at k
    rw [abs_le]
    constructor <;> linarith only [(abs_le.mp k).1,(abs_le.mp k).2,(abs_le.mp u).1,
        (abs_le.mp u).2]

end Occupied

namespace Occupied

open Panel Reference

variable {p q : Policy} {a b : Chart} {g : ℝ → ℝ} {d x y u v w m : ℝ} {l : Bool}

/-! Change variables separately on each finite interval. Integrability
uses the closed trace. Replacing either endpoint by the actual encoder
does not affect a single integral. -/

def total (k : Kind) (g : ℝ → ℝ) (p : Policy) (l : Bool) (u v : ℝ) :=
    ∫ t in u..v, k.charge g t (enc p l t)

def nodeAt (p : Policy) (l : Bool) (x y u v t : ℝ) : Node :=
    ⟨mix u v t,trace p l x y (mix u v t),v-u⟩

theorem node_int (h : PhysicalLip p l x y m) (f : Fixed g) (k : Kind)
        (r : x ≤ u) (s : u < v) (t : v ≤ y) :
        Integrable (fun z => (nodeAt p l x y u v z).val k g) Shape.uniform := by
    have c : ContinuousOn (fun z => (mix u v z,trace p l x y (mix u v z))) (Icc (0:ℝ) 1) := by
        have n : Continuous (mix u v) := by unfold mix; fun_prop
        exact n.continuousOn.prodMk (h.cont.comp n.continuousOn
            fun _ z => Icc_subset_Icc r t (mix_mem s.le z))
    exact integ (continuousOn_const.mul ((k.continuous f.mod).comp_continuousOn c))

theorem total_eq (k : Kind) (g : ℝ → ℝ) (p : Policy) (l : Bool)
        (r : x ≤ u) (s : u < v) (t : v ≤ y) :
        total k g p l u v = ∫ z, (nodeAt p l x y u v z).val k g ∂Shape.uniform := by
    have c := (sub_pos.mpr s).ne'
    have a := intervalIntegral.integral_comp_add_mul (a := 0) (b := 1)
        (fun z => k.charge g z (trace p l x y z)) c u
    rw [mul_zero,add_zero,mul_one,add_sub_cancel,smul_eq_mul,
        intervalIntegral.integral_of_le zero_le_one,intervalIntegral.integral_of_le s.le,
        integral_Ioc_eq_integral_Ioo (x := u)] at a
    rw [total,intervalIntegral.integral_of_le s.le,integral_Ioc_eq_integral_Ioo]
    simp only [nodeAt,Node.val,mix,Shape.uniform,integral_const_mul,a,mul_inv_cancel_left₀ c]
    apply setIntegral_congr_fun measurableSet_Ioo
    intro z b
    dsimp only
    rw [trace_inside p l ⟨r.trans_lt b.1,b.2.trans_le t⟩]

theorem total_split (h : PhysicalLip p l u v m) (f : Fixed g) (k : Kind)
        (e : u < w) (j : w < v) :
        total k g p l u v = total k g p l u w + total k g p l w v := by
    have c : ContinuousOn (fun z => k.charge g z (trace p l u v z)) (Icc u v) :=
        (k.continuous f.mod).comp_continuousOn (continuousOn_id.prodMk h.cont)
    have i : IntegrableOn (fun z => k.charge g z (enc p l z)) (Ioo u v) := by
        apply (c.integrableOn_Icc.mono_set Ioo_subset_Icc_self).congr
        filter_upwards [ae_restrict_mem measurableSet_Ioo] with z hz
        rw [trace_inside p l hz]
    unfold total
    exact (intervalIntegral.integral_add_adjacent_intervals
        ((intervalIntegrable_iff_integrableOn_Ioo_of_le e.le).mpr
            (i.mono_set (Ioo_subset_Ioo_right j.le)))
        ((intervalIntegrable_iff_integrableOn_Ioo_of_le j.le).mpr
            (i.mono_set (Ioo_subset_Ioo_left e.le)))).symm

theorem matched {A B : ℝ → Node} {k : Kind} (h : Fixed g)
        (a : Integrable (fun z => (A z).val k g) Shape.uniform)
        (b : Integrable (fun z => (B z).val k g) Shape.uniform)
        (s : ∀ z ∈ Icc (0:ℝ) 1, (A z).Test (B z) k u v) :
        |(∫ z, (A z).val k g ∂Shape.uniform)-(∫ z, (B z).val k g ∂Shape.uniform)-u| ≤ v := by
    rw [← integral_sub a b,← Moments.constant (μ := Shape.uniform) u,
        ← integral_sub (a.sub' b) (integrable_const _)]
    refine abs_integral_le_integral_abs.trans ((integral_mono_ae
        (((a.sub' b).sub' (integrable_const u)).abs) (integrable_const v) ?_).trans_eq
            (Moments.constant _))
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with z hz
    exact Node.bound h (s z (Ioc_subset_Icc_self hz))

def block (k : Kind) (g : ℝ → ℝ) (p : Policy) (a : Chart) (l : Bool) (i : Index) :=
    total k g p l (a.atPrev l i) (a.atCut l i)

def panel (p : Policy) (a : Chart) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    node a.atCut l i r z (sample p a l i r z)

theorem panel_eq (h : Root p a) (f : Fixed g) (k : Kind) (l : Bool) (i : Index) :
        block k g p a l i = ∑ r : Bool, ∫ z, (panel p a l i r z).val k g ∂Shape.uniform := by
    have e : Valid i (a.atPrev l i) (a.atCut l i) := (of_root h).basic.valid l i
    have d := (h.core.sides l).lip i
    rw [block,total_split d f k e.1 e.2, Fintype.sum_bool,add_comm,
        total_eq k g p l (le_refl _) e.1 e.2.le,total_eq k g p l e.1.le e.2 (le_refl _)]
    rfl

end Occupied

end

end Witsenhausen.Anchor
