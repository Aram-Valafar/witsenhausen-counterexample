import AnchorHistory

/-! A residual interval has a direction, a distance and a real-valued
upper rate. Order distances at one fixed interpolation parameter only. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Distant

open Ribbon Occupied Panel Distance Reference

variable {p q : Policy} {a b : Chart} {l r : Bool} {n m : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}

variable {j k : View} {i : Part} {f g : Flux}

structure Remote where
    opp : Bool
    age : ℝ
    left : Triple
    right : Triple

def separation (r : Bool) (j : View) (b : Triple) :=
    if r then b.b+j.b else b.b-j.b

structure Away (r : Bool) (i : ℝ) (j : View) (b : Triple) : Prop where
    zone : Zone b
    advance : r = false → j.W ≤ b.T
    distant : (if r then 88 else 16.8)+8.4*i ≤ separation r j b
    gap : j.D ≤ separation r j b
    future : 1.63*j.E ≤ separation r j b

structure Eligible (j k : View) (R : Remote) : Prop where
    level : 0 ≤ R.age
    first : Away R.opp R.age j R.left
    second : Away R.opp R.age k R.right

def Remote.distance (R : Remote) (j k : View) (t z : ℝ) :=
    Ribbon.cast t (separation R.opp j R.left) (separation R.opp k R.right) z

def Remote.scale (R : Remote) := (24:ℝ)^(R.age+2)
def Remote.weight (R : Remote) := (0.5:ℝ)^R.age

def successor (n : ℕ) (w : Bool × ℕ) := if w.1 then w.2 else n+2+w.2

def slot (p : Policy) (a : Chart) (q : Policy) (b : Chart) (l : Bool) (n : ℕ)
        (w : Bool × ℕ) : Remote :=
    ⟨w.1,w.2,band p a (lane l w.1) (successor n w),band q b (lane l w.1) (successor n w)⟩

theorem rise (h : Root p a) (l : Bool) (n m : ℕ) :
        after p l (a.cut l n)+8.4*m ≤ after p l (a.cut l (n+m)) := by
    induction m with
    | zero => simp
    | succ m ih =>
        have k : 8.4 ≤ after p l (a.cut l (n+m+1))-after p l (a.cut l (n+m)) :=
            (h.geometry l (n+m+1)).distance.1
        rw [Nat.cast_succ,← Nat.add_assoc]
        linarith only [ih,k]

theorem high (h : Root p a) (l : Bool) (n : ℕ) :
        44.441+8.4*n ≤ after p l (a.cut l n) := by
    have k := rise h l 0 n
    rw [zero_add,a.start] at k
    linarith only [k,(h.core.sides l).action.1]

theorem away (h : Root p a) (l : Bool) (n : ℕ) (w : Bool × ℕ) :
        Away w.1 w.2 (view p a l n) (band p a (lane l w.1) (successor n w)) := by
    let j := view p a l n
    have i : Zone j.toTriple := root_zone h l n
    have low : j.T ≤ j.b := by
        have v : 0.41*j.D ≤ j.b-j.T := i.here.offset.1
        linarith only [v,i.here.distance.1]
    have c : 44.441+8.4*n ≤ j.b := high h l n
    obtain ⟨r,m⟩ := w
    cases r
    · let u := band p a l (n+1)
      let v := band p a l (n+2+m)
      have k : Zone u := root_zone h l (n+1)
      have g : j.b+8.4*(2+(m:ℝ)) ≤ v.b := by
          have f := rise h l n (2+m)
          rw [← Nat.add_assoc,Nat.cast_add,Nat.cast_ofNat] at f
          exact f
      have s : j.E+u.E ≤ v.b-j.b := by
          have f := rise h l (n+2) m
          have b₀ : u.next+8.4*m ≤ v.b := f
          change (j.next-j.b)+(u.next-j.next) ≤ v.b-j.b
          linarith only [b₀,Nat.cast_nonneg (α := ℝ) m]
      have d₀ : 0.41*j.E ≤ u.h := i.next.offset.1
      have d₁ : u.h ≤ 0.65*u.E := k.next.earlier.2
      have d₂ : 0.41*j.D ≤ j.h := i.here.offset.1
      have d₃ : j.h ≤ 0.65*j.E := i.next.earlier.2
      refine ⟨root_zone h l (n+2+m),fun _ => (advancing h l).monotone
          (Nat.le_add_right _ m),?_,?_,?_⟩
      · change 16.8+8.4*m ≤ v.b-j.b
        linarith only [g]
      · change j.D ≤ v.b-j.b
        linarith only [d₀,d₁,d₂,d₃,s,i.next.distance.1]
      change 1.63*j.E ≤ v.b-j.b
      linarith only [d₀,d₁,s,i.next.distance.1]
    let v := band p a (!l) m
    have k : 44.441+8.4*m ≤ v.b := high h (!l) m
    refine ⟨root_zone h (!l) m,by simp,?_,?_,?_⟩
    · change 88+8.4*m ≤ v.b+j.b
      linarith only [c,k,Nat.cast_nonneg (α := ℝ) n]
    · change j.D ≤ v.b+j.b
      linarith only [low,i.here.scale.1,i.here.distance.1,k,Nat.cast_nonneg (α := ℝ) m]
    change 1.63*j.E ≤ v.b+j.b
    linarith only [low,i.next.distance.2,i.next.distance.1,k,Nat.cast_nonneg (α := ℝ) m]

theorem eligible (h : Paired p a q b d) (l : Bool) (n : ℕ) (w : Bool × ℕ) :
        Eligible (view p a l n) (view q b l n) (slot p a q b l n w) :=
    ⟨Nat.cast_nonneg _,away h.one l n w,away h.two l n w⟩

/-! A single far band, including the reflected case. Its time scale
is bounded using the distance in indices from the fixed test cut. -/

def remoteNode (r : Bool) (b : Triple) (x v : ℝ) : Node :=
    ⟨orient r (mix b.T b.V x),v,b.length⟩

def inRemote (r : Bool) (j : View) (b : Triple) (x v : ℝ) :=
    orient r (v+j.b)-b.b ∈ Icc 0 (b.length*x/23)

def Scored (j k : View) (t z y : ℝ) (R : Remote) (f : Flux) :=
    ∀ m : Flux, Quad.Below Shape.uniform (fun x h => ∃ v u : ℝ,
        inRemote R.opp j R.left x v ∧ inRemote R.opp k R.right x u ∧
        let A := remoteNode R.opp R.left x v
        let B := remoteNode R.opp R.right x u
        |A.x-B.x| ≤ 24*(R.scale*t) ∧ |A.v-B.v| ≤ 2.41*(R.scale*t)+t ∧
        |A.w-B.w| ≤ 25*(R.scale*t) ∧ h = m.dot (flow A B t z y)) (m.dot f)

def farTrack (p : Policy) (a : Chart) (l : Bool) (n : ℕ) (w : Bool × ℕ) :=
    let k := band p a (lane l w.1) (successor n w)
    sideNode p l w.1 k.T k.V (view p a l n).b

def outer (p : Policy) (a : Chart) (q : Policy) (b : Chart) (l : Bool) (n : ℕ)
        (t : ℝ) (w : Bool × ℕ) :=
    feed (farTrack p a l n w) (farTrack q b l n w) t

theorem slot_scale (h : 0 < d) (p : Policy) (a : Chart) (q : Policy) (b : Chart)
        (l : Bool) (n : ℕ) (w : Bool × ℕ) :
        Distance.scale d (successor n w) ≤ (slot p a q b l n w).scale*Distance.scale d n := by
    have e : successor n w ≤ n+(w.2+2) := by
        unfold successor
        split <;> omega
    refine (scale_mono h e).trans_eq ?_
    rw [Remote.scale,slot,Distance.scale,Distance.scale,pow_add]
    simp only [show (w.2:ℝ)+2 = ((w.2+2:ℕ):ℝ) by simp,Real.rpow_natCast]
    ring

theorem outer_arc (h : Root p a) (l : Bool) (n : ℕ) (w : Bool × ℕ) :
        Arc (farTrack p a l n w) := by
    have m := physical_root h (lane l w.1) (successor n w)
    exact side_arc (l := l) (r := w.1) m.here m.hi _

theorem outer_join (h : Paired p a q b d) (l : Bool) (n : ℕ) (w : Bool × ℕ) (u : 0 < t) :
        let j := view p a l n
        let k := view q b l n
        let R := slot p a q b l n w
        Joined p q l j.b k.b t (lo R.opp R.left.T R.left.V) (hi R.opp R.left.T R.left.V)
            (lo R.opp R.right.T R.right.V) (hi R.opp R.right.T R.right.V)
            (outer p a q b l n t w) :=
    have s := physical_root h.one (lane l w.1) (successor n w)
    have r := physical_root h.two (lane l w.1) (successor n w)
    panel_join (l := l) (r := w.1) h.one.equations h.two.equations u s.here r.here s.hi r.hi _ _

theorem in_remote (h : Root p a) (l : Bool) (n : ℕ) (w : Bool × ℕ) (e : x ∈ Icc (0:ℝ) 1) :
        inRemote w.1 (view p a l n) (band p a (lane l w.1) (successor n w))
            x (farTrack p a l n w x).v := by
    let m := successor n w
    let k := lane l w.1
    have b₀ := relpos h k m e
    have y (s : ℝ) : orient w.1 (orient w.1 s) = s := by
        cases w.1 <;> simp [orient]
    simp only [inRemote,farTrack,sideNode,sub_add_cancel,y]
    exact (rel_here h k m).cap b₀.1

theorem far_position (h : Root p a) (l : Bool) (n : ℕ) (w : Bool × ℕ)
        (e : x ∈ Icc (0:ℝ) 1) :
        let A := layer p a (lane l w.1) (successor n w) x
        farTrack p a l n w x = ⟨orient w.1 A.x,orient w.1 A.v-(view p a l n).b,A.w⟩ := by
    have i := (physical_root h (lane l w.1) (successor n w)).hi
    simp only [farTrack,sideNode,locate i e]
    rfl

theorem remote_support (h : Paired p a q b d) (l : Bool) (n : ℕ) (w : Bool × ℕ) (z y : ℝ) :
        let t := Distance.scale d n
        Scored (view p a l n) (view q b l n) t z y (slot p a q b l n w)
            (outer p a q b l n t w z y) := by
    intro t m
    obtain ⟨i,k⟩ := pool_dot (flowing (outer_arc h.one l n w) (outer_arc h.two l n w)
        t z y) m
    refine Quad.below i ?_ k.le
    filter_upwards [open_ae] with x e
    have j := Ioo_subset_Icc_self e
    refine ⟨_,_,in_remote h.one l n w j,in_remote h.two l n w j,?_⟩
    let R := slot p a q b l n w
    change |(farTrack p a l n w x).x-(farTrack q b l n w x).x| ≤ 24*(R.scale*t) ∧
        |(farTrack p a l n w x).v-(farTrack q b l n w x).v| ≤ 2.41*(R.scale*t)+t ∧
        |(farTrack p a l n w x).w-(farTrack q b l n w x).w| ≤ 25*(R.scale*t) ∧
        m.dot (flow _ _ _ _ _) = m.dot (flow _ _ _ _ _)
    refine ⟨?_,?_,?_,rfl⟩
    all_goals
        rw [far_position h.one l n w j,far_position h.two l n w j]
        obtain ⟨a₀,b₀,c₀⟩ := layer_speed h (lane l w.1) (successor n w) j
        have u : Distance.scale d (successor n w) ≤ R.scale*t := slot_scale h.pos p a q b l n w
        dsimp only
    · rw [orient_sub,orient_abs]
      linarith only [a₀,u]
    · rw [sub_sub_sub_comm,orient_sub]
      apply (abs_sub _ _).trans
      rw [orient_abs]
      exact add_le_add (b₀.trans (by linarith only [u])) (h.bounds l n).1
    linarith only [c₀,u]

/-! Sum corrections at fixed parameter by removing a maximal distance.
The chosen order may depend on that parameter. It is never differentiated. -/

/-- Support of the retained population when a band at distance D is added.
The homogeneous condition on shorter distances is stable under finite sums. -/
def Background (j k : View) (t z y D : ℝ) (f : Flux) :=
    ∀ (m : Flux) (B : ℝ),
        (∀ h v, Earlier j k t z y h → Three j k t z y v → m.dot (h+v) ≤ B) →
        (∀ R, Eligible j k R → R.distance j k t z ≤ D → ∀ g,
            Scored j k t z y R g → m.dot g ≤ 0) → m.dot f ≤ B

def farSupport (j k : View) (t z : ℝ) (R : Remote) (y : ℝ) (f g : Flux) :=
    Background j k t z y (R.distance j k t z) f ∧ Scored j k t z y R g

def FarCells : Prop :=
    ∀ j k u t z b, Request j k u t z b → ∀ R, Eligible j k R → ∀ i : Item,
        Toll (farSupport j k t z R) u b i (farBill.price u b i*R.weight)

theorem Background.add {D : ℝ} {R : Remote} (a : Background j k t z y D f)
        (b : Eligible j k R) (e : R.distance j k t z ≤ D) (c : Scored j k t z y R g) :
        Background j k t z y D (f+g) := by
    intro m B i v
    rw [Flux.dot_add]
    exact add_le_of_le_of_nonpos (a m B i v) (v R b e g c)

variable {L : Bool × ℕ → Family} {R : Bool × ℕ → Remote}

structure Batch (j k : View) (t z : ℝ) (G : Family) (L : Bool × ℕ → Family)
        (R : Bool × ℕ → Remote) : Prop where
    base : Live t G
    smooth : ∀ w, SmoothMass t (L w)
    begin : ∀ y D, Background j k t z y D (G z y)
    steps : ∀ w, Eligible j k (R w)
    support : ∀ w y, Scored j k t z y (R w) (L w z y)

def retained (G : Family) (L : Bool × ℕ → Family) (I : Finset (Bool × ℕ)) :=
    G+∑ w ∈ I, L w

theorem Batch.live (h : Batch j k t z G L R) (I : Finset (Bool × ℕ)) :
        Live t (retained G L I) :=
    h.base.add (SmoothMass.sum L I (fun w _ => h.smooth w))

theorem retain_insert (G : Family) (L : Bool × ℕ → Family) (I : Finset (Bool × ℕ))
        {w : Bool × ℕ} (e : w ∉ I) :
        retained G L (insert w I) = retained G L I+L w := by
    rw [retained,retained,Finset.sum_insert e,add_comm (L w),add_assoc]

theorem Batch.major (h : Batch j k t z G L R) (I : Finset (Bool × ℕ)) (y D : ℝ)
        (e : ∀ w ∈ I, (R w).distance j k t z ≤ D) :
        Background j k t z y D (retained G L I z y) := by
    induction I using Finset.induction_on with
    | empty => simpa [retained] using h.begin y D
    | @insert w I m ih =>
        rw [retain_insert G L I m]
        exact (ih fun v p => e v (Finset.mem_insert_of_mem p)).add (h.steps w)
            (e w (Finset.mem_insert_self _ _)) (h.support w y)

theorem Batch.total (h : Batch j k t z G L R) (a : FarCells) (e : Request j k u t z r)
        (o : Item) (I : Finset (Bool × ℕ)) :
        |rowValue (retained G L I) u r o z-rowValue G u r o z| ≤
            ∑ w ∈ I, farBill.price u r o*(R w).weight := by
    induction I using Finset.strongInductionOn with
    | _ I ih =>
        rcases I.eq_empty_or_nonempty with h₀|t₀
        · simp [h₀,retained]
        obtain ⟨w,m,maximal⟩ := I.exists_max_image (fun w => (R w).distance j k t z) t₀
        have i := ih _ (Finset.erase_ssubset m)
        have b₀ := a _ _ _ _ _ _ e _ (h.steps w) o
        have b₁ := pay (h.live (I.erase w)) (h.smooth w) e.inside b₀
            (fun y => ⟨h.major _ _ _ (fun v p => maximal v (Finset.mem_of_mem_erase p)),
                h.support w y⟩)
        rw [← Finset.sum_erase_add _ _ m,add_comm (∑ _ ∈ _, _)]
        rw [show retained G L I = retained G L (I.erase w)+L w by
            rw [retained,retained,add_assoc,Finset.sum_erase_add _ _ m]]
        exact (abs_sub_le _ _ _).trans (add_le_add b₁ i)

end Lateral.Distant

namespace Lateral.Distant

open Ribbon Occupied Panel Distance Reference

variable {p q : Policy} {a b : Chart} {l r : Bool} {n m : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}

variable {j k : View} {i : Part} {f g : Flux}

/-! Uniform payment for two finite truncations. Each side has geometric
weight less than two. The two sides need not be matched in distance. -/

def box (N : ℕ) := (Finset.univ : Finset Bool) ×ˢ Finset.range N

def trunc (p : Policy) (a : Chart) (q : Policy) (b : Chart) (l : Bool) (n : ℕ) (t : ℝ)
        (F : Family) (N : ℕ) :=
    retained (F+three p a q b l n t) (outer p a q b l n t) (box N)

theorem finite_price (h : 0 ≤ u) (r : Bool) (o : Item) (p : Policy) (a : Chart)
        (q : Policy) (b : Chart) (l : Bool) (n N : ℕ) :
        (∑ w ∈ box N, farBill.price u r o*(slot p a q b l n w).weight) ≤
        4*farBill.price u r o := by
    have e : 0 ≤ farBill.price u r o := by
        cases r <;> cases o <;> norm_num [Bill.price,Bill.limit,farBill]
        all_goals split <;> linarith
    rw [← Finset.mul_sum,mul_comm]
    apply mul_le_mul_of_nonneg_right _ e
    rw [box,Finset.sum_product,Fintype.sum_bool]
    simp only [slot,Remote.weight,Real.rpow_natCast]
    linarith only [geom_sum_mul (0.5:ℝ) N,show 0 ≤ (0.5:ℝ)^N by positivity]

theorem stored (h : Paired p a q b d) (g : Archive p a q b l n (Distance.scale d n) F)
        (z : ℝ) :
        let t := Distance.scale d n
        Batch (view p a l n) (view q b l n) t z (F+three p a q b l n t)
            (outer p a q b l n t) (slot p a q b l n) := by
    have e := scale_pos h.pos n
    exact ⟨g.live.add (three_join h l n e).live.toSmoothMass,
        fun w => (outer_join h l n w e).live.toSmoothMass,
        fun y _ m _ i _ => i _ _ (past_support h g z y) (in_three h l n z y),
        fun w => eligible h l n w,fun w => remote_support h l n w z⟩

structure RemoteCells : Prop where
    near : NearCells
    far : FarCells

theorem total_toll (h : Paired p a q b d) (s : RemoteCells)
        (g : Archive p a q b l n (Distance.scale d n) F)
        (e : Request (view p a l n) (view q b l n) u (Distance.scale d n) z r)
        (o : Item) (N : ℕ) :
        let t := Distance.scale d n
        |rowValue (trunc p a q b l n t F N) u r o z-rowValue (pairMass p a q b l n t) u r o z|
            ≤ refund.price u r o := by
    have i := ((stored h g z).total s.far e o (box N)).trans
        (finite_price e.small.1 r o p a q b l n N)
    have k := initial_toll h s.near g e o
    exact (abs_sub_le _ _ _).trans ((add_le_add i k).trans
        ((add_comm _ _).trans_le (Bill.total e.small.1 r o)))

theorem trunc_step (L : Bool × ℕ → Family) (G : Family) (N : ℕ) :
        retained G L (box (N+1)) = L (true,N)+retained G L (box N)+L (false,N) := by
    simp only [retained,box,Finset.sum_product,Fintype.sum_bool,Finset.sum_range_succ]
    abel

theorem trunc_join (h : Paired p a q b d)
        (m : Archive p a q b l n t F) (e : 0 < t) (N : ℕ) :
        Joined p q l (view p a l n).b (view q b l n).b t
            (-a.cut (!l) N) (a.cut l (n+2+N)) (-b.cut (!l) N) (b.cut l (n+2+N))
            (trunc p a q b l n t F N) := by
    induction N with
    | zero =>
        simp only [trunc,retained,box,Finset.range_zero,Finset.product_empty,Finset.sum_empty,
            add_zero,a.start,b.start]
        exact m.toJoined.add (three_join h l n e) h.one.equations h.two.equations
    | succ i ih =>
        rw [trunc,trunc_step]
        exact ((outer_join h l n (true,i) e).add ih h.one.equations h.two.equations).add
            (outer_join h l n (false,i) e) h.one.equations h.two.equations

end Lateral.Distant

namespace Lateral.Distant

open Ribbon Occupied Panel Distance Reference

variable {p q : Policy} {a b : Chart} {l r : Bool} {n m : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}

variable {j k : View} {i : Part} {f g : Flux}

variable {U : ℝ → Flux}

/-! All finite truncations contain the same central interval. The
posterior bound is uniform in the number of retained tail bands. -/

theorem Fills.upper (f : Fills p l c x y U) (h : Stationary p) (v : ℝ) :
        (U v).mass ≤ phi (v-(U v).mean) := by
    have m := (h.ordered_side l).measurable.sub_const c
    let A := middlePop m f.order
    have d : A.den v = (U v).mass := (population_den m _ v).trans (f.eq false v).symm
    have n : A.num v = (U v).first := (population_num m _ v).trans (f.eq true v).symm
    have e : A.mass ≤ 1 := by
        rw [show A.mass = source.real (Ioo x y) from population_mass m _]
        exact (measureReal_mono (subset_univ _)).trans_eq measureReal_univ_eq_one
    have g := (A.den_upper v).trans (mul_le_of_le_one_left (phi_pos _).le e)
    rwa [Cloud.predict,d,n] at g

theorem Fills.lower (f : Fills p l c x y U) (h : Root p a)
        (i : x ≤ -3) (j : 3 ≤ y) (v : ℝ) :
        0.25*phi (|v|+|c|+1) ≤ (U v).mass := by
    have m := kernel_integrable ((h.equations.ordered_side l).measurable.sub_const c) v
    refine (mul_le_mul_of_nonneg_right mass_center (phi_pos _).le).trans ?_
    rw [Shape.mass,← smul_eq_mul,← setIntegral_const]
    refine (setIntegral_mono_on (integrable_const _) m.integrableOn
        measurableSet_Ioo ?_).trans ((setIntegral_mono_set m.integrableOn
        (.of_forall fun _ => (phi_pos _).le) (.of_forall fun _ e => Ioo_subset_Ioo i j e)).trans_eq
        (f.eq false v).symm)
    intro z e
    apply phi_mono
    refine (abs_sub _ _).trans ?_
    linarith only [abs_sub (enc p l z) c,middle h l e,le_abs_self (|v|+|c|+1)]

def guard (c v : ℝ) := 2*|v|+|c|+3

theorem Fills.bound (f : Fills p l c x y U) (h : Root p a)
        (i : x ≤ -3) (j : 3 ≤ y) (v : ℝ) : |(U v).mean| ≤ guard c v := by
    have u : Real.exp (-2) ≤ 0.25 := by
        rw [Real.exp_neg,inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
        rw [show (2:ℝ) = 1+1 by norm_num,Real.exp_add]
        nlinarith only [Real.exp_one_gt_d9]
    have k := (mul_le_mul_of_nonneg_right u (phi_pos (|v|+|c|+1)).le).trans
        ((f.lower h i j v).trans (f.upper h.equations v))
    rw [phi_exp (|v|+|c|+1),phi_exp (v-(U v).mean),mul_left_comm,← Real.exp_add,
        mul_le_mul_iff_right₀ (phi_pos _),Real.exp_le_exp] at k
    have w : |v-(U v).mean| ≤ |v|+|c|+3 := by
        apply le_of_sq_le_sq _ (by positivity)
        rw [sq_abs]
        nlinarith only [k,abs_nonneg v,abs_nonneg c]
    rw [abs_sub_comm] at w
    unfold guard
    linarith only [w,abs_sub_le (U v).mean v 0,abs_nonneg v,
        show |(U v).mean| ≤ |(U v).mean-v|+|v| by simpa using abs_sub_le (U v).mean v 0]

def extent (a : Chart) (l : Bool) (n N : ℕ) :=
    Ioo (-a.cut (!l) N) (a.cut l (n+2+N))

theorem increasing (h : Root p a) (l : Bool) (n : ℕ) : Monotone (extent a l n) :=
    fun _ _ e => Ioo_subset_Ioo (neg_le_neg ((advancing h (!l)).monotone e))
        ((advancing h l).monotone (Nat.add_le_add_left e _))

theorem cover (h : Root p a) (l : Bool) (n : ℕ) : (⋃ N, extent a l n N) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨N,e⟩ := exists_nat_gt |x|
    have v := (h.cut_growth l (n+2+N)).1
    push_cast at v
    exact mem_iUnion.mpr ⟨N,by
        constructor <;> linarith only [e,(h.cut_growth (!l) N).1,v,
            Nat.cast_nonneg (α := ℝ) n,le_abs_self x,neg_le_abs x]⟩

end Lateral.Distant

end

end Witsenhausen.Anchor
