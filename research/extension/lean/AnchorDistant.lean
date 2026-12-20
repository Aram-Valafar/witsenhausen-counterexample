import AnchorRemoteTotal

/-! Convergence at an actual endpoint follows from exhaustion in input
space. The nonzero limiting denominator is the full observation density. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Distant

open Ribbon Occupied Panel Distance Reference

variable {p q : Policy} {a b : Chart} {l r : Bool} {n m : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}

theorem decode_limit (h : Root p a) (l : Bool) (n : ℕ) (c : ℝ) (V : ℕ → ℝ → Flux)
        (m : ∀ N, Fills p l c (-a.cut (!l) N) (a.cut l (n+2+N)) (V N)) (y : ℝ) :
        Tendsto (fun N => (V N y).mean) atTop (𝓝 (err (dec p l) c y)) := by
    have k := (h.equations.ordered_side l).measurable
    have b₀ := k.sub_const c
    have b (i : Bool) : Tendsto (fun N => proj i (V N y)) atTop
            (𝓝 (∫ x, test i y (enc p l x-c) ∂source)) := by
        have j := tendsto_setIntegral_of_monotone (s := extent a l n)
            (fun _ => measurableSet_Ioo)
            (increasing h l n) (test_int h.equations l c y i).integrableOn
        rw [cover h,Measure.restrict_univ] at j
        simp_rw [(m _).eq]
        exact j
    have f : Tendsto (fun N => (V N y).mean) atTop
            (𝓝 (posterior (fun x => enc p l x-c) y)) :=
        (b true).div (b false) (density_pos b₀ y).ne'
    have d : density (fun x => enc p l x-c) y = density (enc p l) (c+y) := by
        unfold density
        simp_rw [show ∀ u : ℝ, y-(u-c) = c+y-u from fun _ => by ring]
    have g : numerator (fun x => enc p l x-c) y =
            numerator (enc p l) (c+y)-c*density (enc p l) (c+y) := by
        unfold numerator density
        simp_rw [show ∀ u : ℝ, y-(u-c) = c+y-u from fun _ => by ring,sub_mul]
        rw [integral_sub (numerator_integrable k (c+y))
            ((kernel_integrable k (c+y)).const_mul _),integral_const_mul]
    have j : posterior (fun x => enc p l x-c) y = err (dec p l) c y := by
        change numerator (fun x => enc p l x-c) y / density (fun x => enc p l x-c) y = _
        rw [g,d,sub_div,mul_div_cancel_right₀ _ (density_pos k _).ne',err,
            h.equations.side_bayes]
        rfl
    rwa [j] at f

theorem force_limit {f : ℕ → ℝ → ℝ} {g : ℝ → ℝ} (c u : ℝ)
        (h : ∀ N, Moderate (f N)) (v : ∀ N x, |f N x| ≤ guard c x)
        (k : ∀ x, Tendsto (fun N => f N x) atTop (𝓝 (g x))) :
        Tendsto (fun N => valueF (f N) u) atTop (𝓝 (valueF g u)) := by
    let r x := |u|+guard c x
    let M x := (|u-x| *(r x)^2+2*r x)*|Anchor.tilt u x|
    have d : Moderate M := by
        have w : Moderate r := by unfold r guard; fun_prop
        exact ((((moderate_const u).sub moderate_id).abs.mul w.sq).add
            ((moderate_const 2).mul w)).mul (moderate_tilt u).abs
    refine tendsto_integral_of_dominated_convergence M
        (fun N => ((at_force_mod (h N) u).integrable 0 1).aestronglyMeasurable)
        (d.integrable 0 1) (fun N => .of_forall fun x => ?_) (.of_forall fun x => ?_)
    · have a₀ := (abs_sub u (f N x)).trans (add_le_add le_rfl (v N x))
      rw [Real.norm_eq_abs,atForce,abs_mul]
      apply mul_le_mul_of_nonneg_right _ (abs_nonneg _)
      unfold force
      refine (abs_sub _ _).trans ?_
      rw [abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2),abs_pow]
      exact add_le_add (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) a₀ 2)
          (abs_nonneg _)) (mul_le_mul_of_nonneg_left a₀ (by norm_num))
    have i : Continuous (fun m => atForce u x m) := by unfold atForce force; fun_prop
    exact (i.tendsto _).comp (k x)

theorem quote_limit {f : ℕ → ℝ → ℝ} {g : ℝ → ℝ} (c u : ℝ) (o : Item)
        (h : ∀ N, Moderate (f N)) (v : ∀ N x, |f N x| ≤ guard c x)
        (k : ∀ x, Tendsto (fun N => f N x) atTop (𝓝 (g x))) :
        Tendsto (fun N => quote o u (f N)) atTop (𝓝 (quote o u g)) := by
    cases o
    · have m : Moderate (guard c) := by unfold guard; fun_prop
      change Tendsto (fun N => valueR (f N)) _ (𝓝 (valueR g))
      refine tendsto_integral_of_dominated_convergence (fun x => guard c x ^ 2)
          (fun N => ((h N).sq.integrable 0 1).aestronglyMeasurable)
          (m.sq.integrable 0 1) (fun N => .of_forall fun x => ?_)
          (.of_forall fun x => (k x).pow 2)
      rw [Real.norm_eq_abs,abs_pow]
      exact pow_le_pow_left₀ (abs_nonneg _) (v N x) _
    · exact force_limit c 0 h v k
    · exact force_limit c u h v k
    exact (force_limit c u h v k).sub (force_limit c 0 h v k)

end Lateral.Distant

namespace Lateral.Distant

open Ribbon Weight Distance

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}
variable {U V : ℝ → Flux} {A : Pairing} {i : Bool}

/-! Restoring the raw Gaussian factors at the previous and current
bands. Both normalized means are expressed relative to their own outgoing action. -/

theorem frame_test (p : Policy) (l : Bool) (e : x < y) (c z : ℝ) (b : Bool) :
        let f := rel p l x y
        let u := after p l x-c
        (∫ r in Ioo x y, test b z (enc p l r-c) ∂source) =
            phi (z-u)*∫ r in (0:ℝ)..(y-x),
                (if b then u+f r else 1)*Ribbon.weight x (z-u) f r := by
    intro f u
    have m := sub_nonneg.mpr e.le
    have k := translated (fun r => test b z (enc p l r-c)) x m
    rw [add_sub_cancel] at k
    rw [k,intervalIntegral.integral_of_le m,integral_Ioc_eq_integral_Ioo,← integral_const_mul]
    apply setIntegral_congr_fun measurableSet_Ioo
    intro r h
    have t : x+r ∈ Ioo x y := ⟨by linarith only [h.1],by linarith only [h.2]⟩
    have i : enc p l (x+r)-c = u+f r := by
        unfold f u rel
        rw [hold_full _ (Ioo_subset_Icc_self h),Panel.trace_inside p _ t]
        ring
    dsimp only
    rw [i,test,← sub_sub,phi_tilt]
    simp only [Ribbon.weight,Anchor.tilt]
    cases b <;> simp [mul_left_comm,mul_comm]

theorem frame_raw (p : Policy) (l : Bool) (e : x < y) (c z : ℝ)
        (h : Continuous (rel p l x y)) :
        let f := rel p l x y
        let u := after p l x-c
        let r := Ribbon.read ⟨x,y-x,z-u⟩ f
        let m := phi (z-u)*r.total
        (∫ r in Ioo x y, test false z (enc p l r-c) ∂source) = m ∧
        (∫ r in Ioo x y, test true z (enc p l r-c) ∂source) = (u+r.m)*m := by
    intro f u r m
    rw [frame_test p l e c z false,frame_test p l e c z true]
    have b := wt_pos x (z-u) (sub_pos.mpr e) h
    constructor
    · simp only [Bool.false_eq_true,if_false,one_mul]
      rfl
    simp only [if_true,add_mul]
    rw [intervalIntegral.integral_add ((b.cont.intervalIntegrable _ _).const_mul u)
        ((h.mul b.cont).intervalIntegrable _ _),intervalIntegral.integral_const_mul]
    change phi (z-u)*(u*size (Ribbon.weight x (z-u) f) (y-x)+
        sum (Ribbon.weight x (z-u) f) (y-x) f) =
        u*(phi (z-u)*size (Ribbon.weight x (z-u) f) (y-x))+
        (sum (Ribbon.weight x (z-u) f) (y-x) f/size (Ribbon.weight x (z-u) f) (y-x))*
            (phi (z-u)*size (Ribbon.weight x (z-u) f) (y-x))
    have v : 0 < size (Ribbon.weight x (z-u) f) (y-x) := b.mass
    field_simp

def pastMass (A : Pairing) (x : ℝ) :=
    phi (A.atPoint.D-A.atPoint.c-x)*(A.earlier x).total

def nowMass (A : Pairing) (x : ℝ) :=
    phi (-A.atPoint.c-x)*(A.current x).total

theorem positive_masses (m : Fit i A) (x : ℝ) :
        0 < pastMass A x ∧ 0 < nowMass A x :=
    ⟨mul_pos (phi_pos _) (total_pos (w := A.atPoint.past x) m.domain.pos.2.1 m.past.cont),
        mul_pos (phi_pos _) (total_pos (w := A.atPoint.now x) m.domain.pos.2.2 m.now.cont)⟩

/-! Equal likelihood at zero determines the constant in the log odds.
Restoring it identifies the physical posterior without endpoint approximation. -/

def Lit (A : Pairing) := pastMass A 0 = nowMass A 0

theorem lit {j : Triple} (m : EqualLight j A.now A.past c)
        (e : A.atPoint = point j c) : Lit A := by
    unfold Lit pastMass nowMass
    simp only [Pairing.earlier,Pairing.current,Coord.past,Coord.now,e,point,sub_zero]
    exact m

theorem chance_eq (m : Fit i A) (h : Lit A) (x : ℝ) :
        chance (sample A x) = pastMass A x/(pastMass A x+nowMass A x) := by
    have k (x : ℝ) :
            Real.log (pastMass A x)-Real.log (nowMass A x) =
            A.atPoint.D*x + balance A x -
                ((A.atPoint.D-A.atPoint.c)^2-A.atPoint.c^2)/2 := by
        have p : 0 < (A.earlier x).total :=
            total_pos (w := A.atPoint.past x) m.domain.pos.2.1 m.past.cont
        have q : 0 < (A.current x).total :=
            total_pos (w := A.atPoint.now x) m.domain.pos.2.2 m.now.cont
        have w (u : ℝ) : Real.log (phi u) = Real.log (phi 0) - u^2/2 := by
            rw [phi_exp,Real.log_mul (phi_pos _).ne' (Real.exp_pos _).ne',Real.log_exp]
            ring
        unfold pastMass nowMass balance
        rw [Real.log_mul (phi_pos _).ne' p.ne',
            Real.log_mul (phi_pos _).ne' q.ne',w,w (-A.atPoint.c-x)]
        ring

    have a := k 0
    unfold Lit at h
    rw [h] at a
    obtain ⟨p,q⟩ := positive_masses m x
    have v : logit A x = Real.log (pastMass A x)-Real.log (nowMass A x) := by
        rw [logit,k]
        linarith only [a]
    change Cloud.logistic (logit A x) = _
    rw [Cloud.logistic,v,Real.exp_sub,Real.exp_log p,Real.exp_log q]
    field_simp
    ring

theorem frame_split (h : Root p a) (l : Bool) (n : ℕ) (c x : ℝ)
        (s : Fills p l (band p a l n).b (a.prev l n) (a.cut l (n+1)) U) :
        let A := sectionAt p a l n c
        let y := -c-x
        (U y).mass = pastMass A x+nowMass A x ∧
        (U y).first = (-A.atPoint.D+(A.earlier x).m)*pastMass A x+
            (A.current x).m*nowMass A x := by
    intro A y
    let j := band p a l n
    have one := root_ord h l n
    have two := advancing h l (Nat.lt_succ_self n)
    have m (i : Bool) := (s.eq i y).trans (Panel.interval_add _ one two
        (test_int h.equations l j.b y i).integrableOn)
    have k := frame_raw p l one j.b y (rel_past h l n).cont
    have w := frame_raw p l two j.b y (rel_here h l n).cont
    have b₀ : after p l (a.prev l n)-j.b = -A.atPoint.D := (neg_sub _ _).symm
    have d₀ : after p l (a.cut l n)-j.b = 0 := sub_self _
    have g : y - -A.atPoint.D = A.atPoint.D-c-x := by unfold y; ring
    simp only [b₀,g] at k
    simp only [d₀,sub_zero,zero_add] at w
    exact ⟨(m false).trans (congrArg₂ (· + ·) k.1 w.1),
        (m true).trans (congrArg₂ (· + ·) k.2 w.2)⟩

theorem decode_pair (h : Root p a) (l : Bool) (n : ℕ) (c : ℝ)
        (r : Fit i (sectionAt p a l n c)) (e : Lit (sectionAt p a l n c))
        (s : Fills p l (band p a l n).b (a.prev l n) (a.cut l (n+1)) U) :
        (fun y => (U y).mean) = dual (sectionAt p a l n c) := by
    let A := sectionAt p a l n c
    funext y
    obtain ⟨x,rfl⟩ : ∃ x, y = -A.atPoint.c-x := ⟨-A.atPoint.c-y,by ring⟩
    obtain ⟨m,w⟩ := frame_split h l n c x s
    obtain ⟨j,k⟩ := positive_masses r x
    have d := r.domain.pos.1
    rw [Flux.mean,dual_shift,ell,gain,chance_eq r e]
    change (U (-c-x)).first/(U (-c-x)).mass = (A.current x).m-
        A.atPoint.D*((1+((A.current x).m-(A.earlier x).m)*A.atPoint.D⁻¹)*
            (pastMass A x/(pastMass A x+nowMass A x)))
    rw [m,w]
    have a₀ : 0 < pastMass A x+nowMass A x := add_pos j k
    have b₀ : 0 < A.atPoint.D := d
    field_simp
    ring

end Lateral.Distant

namespace Lateral.Distant

open Ribbon Weight Distance

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}
variable {U V : ℝ → Flux} {A : Pairing} {i : Bool}

open Occupied

variable {A B : Pairing} {j k : View} {r : Bool} {o : Item}

/-! Apply the mean value theorem before the infinite limit. On long
chords the individual endpoint prices suffice without any derivative. -/

theorem observe_limit (h : Root p a) (l : Bool) (n : ℕ) (c z : ℝ)
        (V : ℕ → Family) (s : ∀ N, Live t (V N)) (e : z ∈ Icc 0 t)
        (k : ∀ N, Fills p l c (-a.cut (!l) N) (a.cut l (n+2+N)) (V N z))
        (u : ℝ) (o : Item) :
        Tendsto (fun N => rowValue (V N) u false o z) atTop (𝓝 (quote o u (err (dec p l) c))) :=
    quote_limit (f := fun N => decode (V N) z) c u o
        (fun i => (s i).column.val.moderate e)
        (fun i y => (k i).bound h
            (by linarith only [(h.cut_growth (!l) i).1,Nat.cast_nonneg (α := ℝ) i])
            (by linarith only [(h.cut_growth l (n+2+i)).1,Nat.cast_nonneg (α := ℝ) (n+2+i)]) y)
        (decode_limit h l n c (fun N => V N z) k)

structure Payable (u t : ℝ) (o : Item) (x y : ℝ) : Prop where
    first : |x| ≤ refund.limit u o/200
    second : |y| ≤ refund.limit u o/200
    secant : |Delta t x y| ≤ refund.limit u o

theorem payable {X Y : ℝ → ℝ} (h : Varies t X Y) (p : 0 < t)
        (a : |X t| ≤ refund.limit u o/200)
        (b : |X 0| ≤ refund.limit u o/200)
        (m : t ≤ 0.01 → ∀ z ∈ Ioo 0 t, |Y z| ≤ refund.limit u o) :
        Payable u t o (X t) (X 0) := by
    refine ⟨a,b,?_⟩
    by_cases e : t ≤ 0.01
    · obtain ⟨z,q,k⟩ := h.mvt p
      rw [k]
      exact m e z q
    have f : 0 ≤ refund.limit u o := by linarith only [a,abs_nonneg (X t)]
    rw [Delta,abs_div,abs_of_pos p,div_le_iff₀ p]
    have k := mul_le_mul_of_nonneg_left (le_of_not_ge e) f
    exact (abs_sub _ _).trans (by linarith only [a,b,k])

theorem pay_limit {X Y : ℕ → ℝ} (a : Tendsto X atTop (𝓝 x)) (b : Tendsto Y atTop (𝓝 y))
        (v : ∀ N, Payable u t o (X N) (Y N)) : Payable u t o x y :=
    ⟨le_of_tendsto a.abs (.of_forall fun i => (v i).first),
        le_of_tendsto b.abs (.of_forall fun i => (v i).second),
        le_of_tendsto ((a.sub b).div_const t).abs (.of_forall fun i => (v i).secant)⟩

def difference (F G : Family) (u : ℝ) (r : Bool) (o : Item) (z : ℝ) :=
    rowValue F u r o z-rowValue G u r o z

theorem pay_finite (h : Paired p a q b d) (s : RemoteCells)
        (g : Archive p a q b l n (Distance.scale d n) F)
        (m : (view p a l n).Permit u) (k : (view q b l n).Permit u)
        (o : Item) (N : ℕ) :
        let t := Distance.scale d n
        let C := difference (trunc p a q b l n t F N) (pairMass p a q b l n t) u false o
        Payable u t o (C t) (C 0) := by
    have e := scale_pos h.pos n
    have i := (trunc_join h g e N).live.varies o u
    have j := (pair_join h l n e).live.varies o u
    have a₀ := steps h l n
    exact payable (i.sub j) e
        (total_toll (r := false) h s g ⟨a₀,m,k,right_mem_Icc.mpr e.le,Or.inr rfl⟩ o N)
        (total_toll (r := false) h s g ⟨a₀,m,k,left_mem_Icc.mpr e.le,Or.inl rfl⟩ o N)
        (fun w z r => total_toll (r := true) h s g ⟨a₀,m,k,Ioo_subset_Icc_self r,w⟩ o N)

end Lateral.Distant

namespace Lateral.Distant

open Ribbon Weight Distance

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}
variable {U V : ℝ → Flux} {A : Pairing} {i : Bool}

open Occupied

variable {B : Pairing} {j k : View} {r : Bool} {o : Item}

/-! Infinite-horizon secants follow from finite receivers. Only
the endpoint limits of four scalar observables are taken. -/

structure Spot (p : Policy) (a : Chart) (l : Bool) (n : ℕ) (c : ℝ) : Prop where
    member : c ∈ Icc 2.54 (band p a l n).c
    light : Lit (sectionAt p a l n c)

theorem spotlight (h : Root p a) (s : Brackets) (l : Bool) (n : ℕ) :
        ∃ c, Spot p a l n c := by
    obtain ⟨c,m,e⟩ := crosses s (root_zone h l n) (rel_here h l n) (rel_past h l n)
    exact ⟨c,m,lit e rfl⟩

def residual (g : ℝ → ℝ) (A : Pairing) (u : ℝ) (o : Item) :=
    quote o u g-quote o u (dual A)

def actual (p : Policy) (a : Chart) (l : Bool) (n : ℕ) :=
    err (dec p l) (band p a l n).b

theorem pair_limit (h : Root p a) (s : Spot p a l n c)
        (V : ℕ → Family) (L : ∀ N, Live t (V N)) (e : z ∈ Icc 0 t)
        (k : ∀ N, Fills p l (band p a l n).b (-a.cut (!l) N) (a.cut l (n+2+N)) (V N z))
        (g : Fills p l (band p a l n).b (a.prev l n) (a.cut l (n+1)) (G z))
        (u : ℝ) (o : Item) :
        Tendsto (fun N => difference (V N) G u false o z) atTop
            (𝓝 (residual (actual p a l n) (sectionAt p a l n c) u o)) := by
    have j : decode G z = dual (sectionAt p a l n c) :=
        decode_pair h l n c (fitted h s.member) s.light g
    rw [residual,← j]
    exact (observe_limit h l n _ z V L e k u o).sub_const _

theorem refund_bound (h : Paired p a q b d) (s : RemoteCells)
        (m : Spot p a l n c) (k : Spot q b l n v)
        (r : Reach (sectionAt p a l n c) (sectionAt q b l n v) u) (o : Item) :
        Payable u (Distance.scale d n) o
            (residual (actual p a l n) (sectionAt p a l n c) u o)
            (residual (actual q b l n) (sectionAt q b l n v) u o) := by
    let t := Distance.scale d n
    have e := scale_pos h.pos n
    obtain ⟨F,f⟩ := prior_links h l n (le_refl t) (view p a l n).b (view q b l n).b
    let V := trunc p a q b l n t F
    have w := trunc_join h (n := n) f e
    have L : ∀ N, Live t (V N) := fun N => (w N).live
    have y := pair_join h l n e
    have one := pair_limit h.one m V L (right_mem_Icc.mpr e.le)
        (fun N => (w N).one) y.one u o
    have two := pair_limit h.two k V L (left_mem_Icc.mpr e.le)
        (fun N => (w N).two) y.two u o
    exact pay_limit one two (pay_finite h s f ⟨r.pos,r.first⟩ ⟨r.pos,r.second⟩ o)

end Lateral.Distant

namespace Lateral.RowProof

open Ribbon Distant Distance Occupied

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ} {i : Bool}
variable {d t x y z u v w c e : ℝ}
variable {A B : Pairing} {j k : Triple} {g f : ℝ → ℝ}

/-! A common test action for both stationary equations. Integrate
curvature only between that action and the actual displacement. -/

theorem actual_risk (p : Policy) (a : Chart) (l : Bool) (n : ℕ) :
        valueR (actual p a l n) = cutRisk p l (band p a l n) := rfl

theorem actual_force (h : Root p a) (l : Bool) (n : ℕ) (u : ℝ) :
        valueF (actual p a l n) u =
        -velocity (dec p l) ((band p a l n).b+u) := by
    have k := h.equations.side_mod l
    unfold actual
    rw [force_eq (k.err _),velocity_err k]

theorem at_zero (h : Root p a) (l : Bool) (n : ℕ) :
        valueF (actual p a l n) 0 = 0.08*(band p a l n).h := by
    rw [actual_force h,add_zero,h.equations.side_euler
        (x := a.cut l n) (y := (band p a l n).b) (l := l) (Or.inr rfl)]
    simp only [Triple.h,band,atCuts]
    ring

def gradient (g : ℝ → ℝ) (x u : ℝ) :=
    0.08*(u-x)-(valueF g u-valueF g 0)

theorem grad_eq (h : Root p a) (l : Bool) (n : ℕ) (x u : ℝ) :
        let j := band p a l n
        gradient (actual p a l n) x u =
            0.08*(j.b+u-(j.T+x))+velocity (dec p l) (j.b+u) := by
    rw [gradient,at_zero h,actual_force h]
    unfold Triple.h
    ring

theorem at_answer (h : Root p a) (l : Bool) (n : ℕ) (x : ℝ) :
        gradient (actual p a l n) x (displacement p a l n x) = 0 := by
    rw [grad_eq h]
    simp only [band,atCuts,displacement,add_sub_cancel]
    rw [h.equations.trace_euler]
    ring

theorem disp (h : Root p a) (l : Bool) (n : ℕ) (r : x ∈ Icc 0 (a.len l n)) :
        displacement p a l n x ∈ Icc 0 (x/23) := by
    have k := (rel_here h l n).cap r.1
    rwa [rel_move p a l n r.1,min_eq_left r.2] at k

structure Contact (A : Pairing) (g : ℝ → ℝ) (x u v : ℝ) : Prop where
    base : valueF g 0 ∈ Icc (0.08*0.41*A.atPoint.D) (0.08*0.55*A.atPoint.D)
    eq : u = v → gradient g x u = 0
    bound : gradient g x u ≤ 1.85*(u-v)

theorem contact (h : Root p a) (l : Bool) (n : ℕ) (c : ℝ)
        (k : x ∈ Icc 0 (a.len l n)) (r : u ∈ Icc 0 (displacement p a l n x)) :
        Contact (sectionAt p a l n c) (actual p a l n) x u (displacement p a l n x) := by
    let j := band p a l n
    let v := displacement p a l n x
    let R := gradient (actual p a l n) x
    let M t := 0.08+curvature (dec p l) (j.b+t)
    have m := h.equations.side_mod l
    have b : R v = 0 := at_answer h l n x
    refine ⟨?_,fun e => e.symm ▸ b,?_⟩
    · rw [at_zero h]
      have z := (root_zone h l n).here.offset
      change 0.08*0.41*j.D ≤ 0.08*j.h ∧ 0.08*j.h ≤ 0.08*0.55*j.D
      constructor <;> linarith only [z.1,z.2]
    have d (y : ℝ) : HasDerivAt R (M y) y := by
        have i : R = fun z => 0.08*(j.b+z-(j.T+x))+velocity (dec p l) (j.b+z) :=
            funext (grad_eq h l n x)
        rw [i]
        have t := (((hasDerivAt_id' y).const_add j.b).sub_const (j.T+x)).const_mul 0.08
        exact (by simpa only [mul_one] using t.add ((velocity_deriv m _).comp_const_add j.b y))
    rcases r.2.eq_or_lt with a₀|a₀
    · rw [a₀,at_answer h]
      simp
    obtain ⟨w,e,z⟩ := exists_hasDerivAt_eq_slope R M a₀
        (continuous_iff_continuousAt.mpr (fun y => (d y).continuousAt)).continuousOn
        (fun y _ => d y)
    have f : 1.85 < M w := by
        apply root_bend h l n
        have i : v ≤ x/23 := (disp h l n k).2
        have v₀ : w < v := e.2
        have w₀ : x ≤ j.length := k.2
        constructor <;> linarith only [i,v₀,w₀,k.1,r.1,e.1]
    rw [z,lt_div_iff₀ (sub_pos.mpr a₀)] at f
    change 1.85*(v-u) < R v-R u at f
    change R u ≤ 1.85*(u-v)
    linarith only [b,f]

/-! Individual prices from the Euler equation. The upper bound for the
ratio defect uses curvature when the outgoing spacing reaches thirteen. -/

def lowPrice : ℝ := 0.08*0.41-0.058/8.4
def highPrice : ℝ := 0.08*0.55+0.0014/8.4

theorem low_pos : 0 < lowPrice := by norm_num [lowPrice]
theorem high_pos : 0 < highPrice := by norm_num [highPrice]

structure Receipt (A : Pairing) (g : ℝ → ℝ) (x u : ℝ) : Prop where
    price : power A ∈ Icc (lowPrice*A.atPoint.D) (highPrice*A.atPoint.D)
    start : power A = valueF g 0 - valueF (single A) 0 - residual g A u .start
    grad : gradient g x u = 0.08*(u-x) -
        ((one A u).p-(one A u).j) - residual g A u .change + power A*(1-fraction A u)
    risk : valueR g = (one A u).q + residual g A u .risk + power A*Ribbon.omega A
    positive : 0 < Ribbon.amount A
    omega : Ribbon.omega A ∈ Icc (-0.004:ℝ) 0.44
    ratio : 1-fraction A u ∈ Icc (0:ℝ) 1
    short : x ≤ 8 → 1-fraction A u ≤ 0.24*x

theorem single_change (a : 0 ≤ u)
        (k : |residual g A u .change| ≤ refund.limit u .change/200) :
        residual g A u .change ≤ u := by
    refine (le_abs_self _).trans (k.trans ?_)
    simp only [refund,Bill.limit]
    split <;> linarith

theorem prices {P : ℝ} (a : 8.4 ≤ A.atPoint.D) (h : Contact A g x u v)
        (k : valueF (single A) 0 ∈ Icc (-0.0004:ℝ) 0.057)
        (m : |residual g A u .start| ≤ refund.limit u .start/200)
        (p : P = valueF g 0 - valueF (single A) 0 - residual g A u .start) :
        P ∈ Icc (lowPrice*A.atPoint.D) (highPrice*A.atPoint.D) := by
    have y : |residual g A u .start| ≤ 0.001 := m.trans (by norm_num [refund,Bill.limit])
    unfold lowPrice highPrice
    constructor <;> linarith only [a,p,h.base.1,h.base.2,k.1,k.2,
        (abs_le.mp y).1,(abs_le.mp y).2]

theorem defect (h : Contact A g x u v) (b : u ∈ Icc 0 v) (a : v ≤ x/23)
        (c : A.atPoint.c ≤ 0.38*A.atPoint.D)
        (p : lowPrice*A.atPoint.D ≤ power A)
        (f : (one A u).p-(one A u).j ≤ -1.86*u)
        (r : residual g A u .change ≤ u)
        (m : 1-fraction A u ≤ u*(A.atPoint.c+0.016+u/2))
        (k : gradient g x u = 0.08*(u-x) -
            ((one A u).p-(one A u).j) - residual g A u .change + power A*(1-fraction A u))
        (s : x ≤ 8) : 1-fraction A u ≤ 0.24*x := by
    have e : 0 ≤ x := by linarith only [b.1,b.2,a]
    rcases le_total A.atPoint.D 13 with i|i
    · apply m.trans
      have q : A.atPoint.c+0.016+u/2 ≤ 5.52 := by linarith only [i,c,a,b.2,s]
      exact (mul_le_mul_of_nonneg_left q b.1).trans (by linarith only [a,b.2])
    have w : 0.08 ≤ 0.24*power A := by
        unfold lowPrice at p
        linarith only [i,p]
    have w₀ : 0 < power A := by linarith only [w]
    apply (mul_le_mul_iff_right₀ w₀).mp
    linarith only [k,f,r,h.bound,b.1,b.2,mul_le_mul_of_nonneg_right w e]

theorem issue {r R : Packet} (q : Fit i A) (s : ProfileCells)
        (h : Contact A g x u v) (b : u ∈ Icc 0 v) (a : v ≤ x/23)
        (l : OneLimits u (one A u) r)
        (y : PriceBounds A.atPoint.D A.atPoint.c w c u (packetOf A u) R)
        (i : |residual g A u .start| ≤ refund.limit u .start/200)
        (k : |residual g A u .change| ≤ refund.limit u .change/200) :
        Receipt A g x u := by
    have j : 0 < Ribbon.amount A := lt_of_lt_of_le (by norm_num) y.weight.1
    have t := fraction_zero q s
    have m : power A = valueF g 0 - valueF (single A) 0 - residual g A u .start := by
        change _ = _ - (valueF g 0-valueF (dual A) 0)
        linarith only [t]
    have z := prices q.domain.lower h l.force i m
    have e : gradient g x u = 0.08*(u-x) -
            ((one A u).p-(one A u).j) - residual g A u .change + power A*(1-fraction A u) := by
        change _ = 0.08*(u-x)-(valueF (single A) u-valueF (single A) 0)-
            ((valueF g u-valueF g 0)-(valueF (dual A) u-valueF (dual A) 0))+_
        unfold gradient
        linarith only [t,power_force q s j u]
    refine ⟨z,m,e,?_,j,y.omega,⟨sub_nonneg.mpr y.value.2,sub_le_self _ y.value.1⟩,
        defect h b a q.domain.angle.2 z.1 l.decreasing (single_change b.1 k) y.limit e⟩
    change valueR g = valueR (single A)+(valueR g-valueR (dual A))+_
    linarith only [power_risk q s j]

end Lateral.RowProof

end

end Witsenhausen.Anchor
