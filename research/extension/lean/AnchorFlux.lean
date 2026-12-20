import AnchorAdjacentLaw

/-! Unnormalized mass, centered first moment, and their two
velocities at a fixed observation. Their bounds add before normalization. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Distant

open Ribbon

variable {t x y u z d w s a : ℝ}

abbrev Flux := ℝ × ℝ × ℝ × ℝ

namespace Flux

def mass (f : Flux) := f.1
def first (f : Flux) := f.2.1
def dm (f : Flux) := f.2.2.1
def dn (f : Flux) := f.2.2.2

def mean (f : Flux) := f.first/f.mass
def rate (f : Flux) := (f.dn*f.mass-f.first*f.dm)/f.mass^2

def dot (c f : Flux) := c.mass*f.mass+c.first*f.first+c.dm*f.dm+c.dn*f.dn

@[simp] theorem mass_add (f g : Flux) : (f+g).mass = f.mass+g.mass := rfl
@[simp] theorem first_add (f g : Flux) : (f+g).first = f.first+g.first := rfl
@[simp] theorem dm_add (f g : Flux) : (f+g).dm = f.dm+g.dm := rfl
@[simp] theorem dn_add (f g : Flux) : (f+g).dn = f.dn+g.dn := rfl

theorem dot_add (c f g : Flux) : c.dot (f+g) = c.dot f+c.dot g := by
    simp only [dot,mass_add,first_add,dm_add,dn_add]
    ring

end Flux

structure Cone (w s a : ℝ) (f : Flux) : Prop where
    pos : 0 ≤ f.mass
    value : |f.first| ≤ w*f.mass
    mass : |f.dm| ≤ a*f.mass
    term : |f.dn| ≤ (s+w*a)*f.mass

variable {f g : Flux}

theorem Cone.add (p : Cone w s a f) (q : Cone w s a g) : Cone w s a (f+g) := by
    refine ⟨add_nonneg p.pos q.pos,?_,?_,?_⟩
    all_goals simp only [Flux.mass_add,Flux.first_add,Flux.dm_add,Flux.dn_add,mul_add]
    · exact (abs_add_le _ _).trans (add_le_add p.value q.value)
    · exact (abs_add_le _ _).trans (add_le_add p.mass q.mass)
    exact (abs_add_le _ _).trans (add_le_add p.term q.term)

theorem Cone.zero (w s a : ℝ) : Cone w s a 0 := by
    constructor <;> simp [Flux.mass,Flux.first,Flux.dm,Flux.dn]

theorem Cone.mono (p : Cone w s a f) {W S A : ℝ} (i : 0 ≤ w) (j : 0 ≤ a)
        (k : w ≤ W) (l : s ≤ S) (m : a ≤ A) : Cone W S A f :=
    ⟨p.pos,p.value.trans (mul_le_mul_of_nonneg_right k p.pos),
        p.mass.trans (mul_le_mul_of_nonneg_right m p.pos),
        p.term.trans (mul_le_mul_of_nonneg_right
            (add_le_add l (mul_le_mul k m j (i.trans k))) p.pos)⟩

theorem Cone.mean (p : Cone w s a f) (h : 0 < f.mass) : |f.mean| ≤ w := by
    rw [Flux.mean,abs_div,abs_of_pos h]
    exact (div_le_iff₀ h).mpr p.value

theorem Cone.velocity (p : Cone w s a f) (h : 0 < f.mass) :
        |f.rate| ≤ s+2*w*a := by
    rw [Flux.rate,abs_div,abs_of_pos (sq_pos_of_pos h),div_le_iff₀ (sq_pos_of_pos h)]
    refine (abs_sub _ _).trans ?_
    rw [abs_mul,abs_mul,abs_of_pos h]
    refine (add_le_add (mul_le_mul_of_nonneg_right p.term h.le)
        (mul_le_mul p.value p.mass (abs_nonneg _) ((abs_nonneg _).trans p.value))).trans_eq ?_
    ring

theorem cone_sum {ι : Type} (F : ι → Flux) (I : Finset ι)
        (h : ∀ j ∈ I, Cone w s a (F j)) : Cone w s a (∑ j ∈ I, F j) := by
    classical
    induction I using Finset.induction_on with
    | empty => rw [Finset.sum_empty]; exact Cone.zero w s a
    | @insert i T n ih =>
        rw [Finset.sum_insert n]
        exact (h _ (Finset.mem_insert_self i T)).add
            (ih (fun j e => h j (Finset.mem_insert_of_mem e)))

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

variable {t x y u z d w s a : ℝ}

/-! A finite population has a uniform polynomial bound for its
normalized mean and speed. No uniformity in the truncation is required. -/

abbrev Family := ℝ → ℝ → Flux

structure SmoothMass (t : ℝ) (F : Family) : Prop where
    den : ∀ z ∈ Icc 0 t, ∀ y, HasDerivAt (fun x => (F x y).mass) (F z y).dm z
    num : ∀ z ∈ Icc 0 t, ∀ y, HasDerivAt (fun x => (F x y).first) (F z y).dn z
    cont : ∀ z ∈ Icc 0 t, Continuous (F z)
    bounded : ∃ B : ℝ, 0 ≤ B ∧ ∀ z ∈ Icc 0 t, ∀ y, Cone B B (B*(1+|y|)) (F z y)

structure Live (t : ℝ) (F : Family) : Prop extends SmoothMass t F where
    strict : ∀ z ∈ Icc 0 t, ∀ y, 0 < (F z y).mass

variable {F G : Family}

theorem SmoothMass.pos (r : SmoothMass t F) (e : z ∈ Icc 0 t) (y : ℝ) :
        0 ≤ (F z y).mass := by
    obtain ⟨_,_,k⟩ := r.bounded
    exact (k z e y).pos

theorem SmoothMass.zero (t : ℝ) : SmoothMass t 0 :=
    ⟨fun _ _ _ => hasDerivAt_const _ _,fun _ _ _ => hasDerivAt_const _ _,
        fun _ _ => continuous_const,0,le_rfl,fun _ _ _ => Cone.zero _ _ _⟩

theorem SmoothMass.add (p : SmoothMass t F) (q : SmoothMass t G) : SmoothMass t (F+G) := by
    refine ⟨fun z e y => (p.den z e y).add (q.den z e y),
        fun z e y => (p.num z e y).add (q.num z e y),fun z e => (p.cont z e).add (q.cont z e),?_⟩
    obtain ⟨B,b,h⟩ := p.bounded
    obtain ⟨C,c,k⟩ := q.bounded
    refine ⟨B+C,by positivity,fun z e y => ?_⟩
    have u := le_add_of_nonneg_right (a := B) c
    have v := le_add_of_nonneg_left (a := C) b
    exact ((h z e y).mono b (by positivity) u u (mul_le_mul_of_nonneg_right u
        (by positivity))).add ((k z e y).mono c (by positivity) v v
        (mul_le_mul_of_nonneg_right v (by positivity)))

theorem SmoothMass.sum {ι : Type} (L : ι → Family) (I : Finset ι)
        (h : ∀ j ∈ I, SmoothMass t (L j)) : SmoothMass t (∑ j ∈ I, L j) := by
    classical
    induction I using Finset.induction_on with
    | empty => rw [Finset.sum_empty]; exact zero t
    | @insert i T n ih =>
        rw [Finset.sum_insert n]
        exact (h _ (Finset.mem_insert_self i T)).add
            (ih (fun j e => h j (Finset.mem_insert_of_mem e)))

theorem Live.add (p : Live t F) (q : SmoothMass t G) : Live t (F+G) :=
    ⟨p.toSmoothMass.add q,fun _ e y => add_pos_of_pos_of_nonneg (p.strict _ e y) (q.pos e y)⟩

def decode (F : Family) (z y : ℝ) := (F z y).mean
def derivative (F : Family) (z y : ℝ) := (F z y).rate

theorem Live.column (p : Live t F) : Column t (decode F) (derivative F) := by
    obtain ⟨B,b,h⟩ := p.bounded
    refine ⟨⟨?_,_,moderate_const B,fun z e y => (h z e y).mean (p.strict _ e y)⟩,
        ⟨?_,fun y => B+2*B*(B*(1+|y|)),by fun_prop,fun z e y =>
        (h z e y).velocity (p.strict _ e y)⟩,?_⟩
    · intro z e
      have := (p.cont z e).measurable
      unfold decode Flux.mean Flux.first Flux.mass
      fun_prop
    · intro z e
      have := (p.cont z e).measurable
      unfold derivative Flux.rate Flux.mass Flux.first Flux.dn Flux.dm
      fun_prop
    exact fun z e y => (p.num z e y).div (p.den z e y) (p.strict z e y).ne'

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

variable {t x y u z d w s a : ℝ}

variable {F G : Family}

/-! Four observables for the remote correction. Their signs are
retained through integration and through the subtraction at zero. -/

inductive Item
    | risk | start | force | change

def Item.read (k : Item) (p : Packet) :=
    match k with
    | .risk => p.q
    | .start => p.j
    | .force => p.p
    | .change => p.p-p.j

def quote (k : Item) (u : ℝ) (g : ℝ → ℝ) := k.read (collect (evaluate u g))

def rowValue (F : Family) (u : ℝ) (b : Bool) (k : Item) (z : ℝ) :=
    if b then k.read (collect (estimate u (decode F z) (derivative F z)))
    else quote k u (decode F z)

def readAt (u : ℝ) (b : Bool) (k : Item) (x : ℝ) (f : Flux) :=
    if b then k.read (oneRate u x f.mean f.rate) else k.read (onePacket u x f.mean)

theorem Live.varies (h : Live t F) (k : Item) (u : ℝ) :
        Varies t (rowValue F u false k) (rowValue F u true k) := by
    cases k
    · exact h.column.sq.integral
    · exact (h.column.force 0).integral
    · exact (h.column.force u).integral
    exact (h.column.force u).integral.sub (h.column.force 0).integral

theorem Live.read (h : Live t F) (u : ℝ) (b : Bool) (k : Item) (e : z ∈ Icc 0 t) :
        Integrable (fun x => readAt u b k x (F z x)) noise ∧
        (∫ x, readAt u b k x (F z x) ∂noise) = rowValue F u b k z := by
    obtain ⟨⟨a,c,d⟩,⟨i,j,l⟩⟩ := h.column.packet u e
    cases b <;> cases k
    · exact ⟨a,rfl⟩
    · exact ⟨c,rfl⟩
    · exact ⟨d,rfl⟩
    · exact ⟨d.sub c,integral_sub d c⟩
    · exact ⟨i,rfl⟩
    · exact ⟨j,rfl⟩
    · exact ⟨l,rfl⟩
    exact ⟨l.sub j,integral_sub l j⟩

def Toll (S : ℝ → Flux → Flux → Prop) (u : ℝ) (b : Bool) (k : Item) (c : ℝ) :=
    ∀ y, Quad.Hull noise (fun x z => ∃ f g, S x f g ∧
        z = readAt u b k x (f+g)-readAt u b k x f) y → |y| ≤ c

theorem pay (f : Live t F) (g : SmoothMass t G) (e : z ∈ Icc 0 t)
        {S : ℝ → Flux → Flux → Prop} {b : Bool} {k : Item} {c : ℝ}
        (h : Toll S u b k c) (p : ∀ x, S x (F z x) (G z x)) :
        |rowValue (F+G) u b k z-rowValue F u b k z| ≤ c := by
    obtain ⟨j,m⟩ := (f.add g).read u b k e
    obtain ⟨l,n⟩ := f.read u b k e
    refine h _ (Quad.hull (j.sub l) (.of_forall fun x => ⟨_,_,p x,rfl⟩) ?_)
    rw [integral_sub' j l,m,n]

structure Bill where
    risk : ℝ
    start : ℝ
    force : ℝ
    change : ℝ

def Bill.limit (p : Bill) (u : ℝ) (k : Item) :=
    match k with
    | .risk => p.risk
    | .start => p.start
    | .force => p.force
    | .change => if u ≤ 8/23 then p.change*u else p.force+p.start

def Bill.price (p : Bill) (u : ℝ) (b : Bool) (k : Item) :=
    if b then p.limit u k else p.limit u k/200

def nextBill : Bill := ⟨0.002,0.009,0.15,0.28⟩
def pastBill : Bill := ⟨0.0001,0.0001,0.0001,0.0001⟩
def farBill : Bill := ⟨0.0001,0.0005,0.003,0.003⟩
def refund : Bill := ⟨0.004,0.012,0.20,0.30⟩

theorem Bill.total (h : 0 ≤ u) (b : Bool) (k : Item) :
        nextBill.price u b k+pastBill.price u b k+4*farBill.price u b k ≤
            refund.price u b k := by
    cases b <;> cases k <;> norm_num [price,limit,nextBill,pastBill,farBill,refund]
    all_goals split <;> linarith

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

variable {t x y u z d w s a : ℝ}

variable {F G : Family}

open Occupied

variable {P Q : ℝ → Node}

/-! Motion of an elementary observation weight at fixed fractional input.
The derivative formula retains the Jacobian term even on varying intervals. -/

def mixNode (A B : Node) (t z : ℝ) : Node :=
    ⟨cast t A.x B.x z,cast t A.v B.v z,cast t A.w B.w z⟩

def speed (A B : Node) (t : ℝ) : Node :=
    ⟨Delta t A.x B.x,Delta t A.v B.v,Delta t A.w B.w⟩

def intensity (A : Node) (y : ℝ) :=
    A.w*sourcePDF A.x*phi (y-A.v)

def momentum (A V : Node) (y : ℝ) :=
    (V.w+A.w*(-A.x/25*V.x+(y-A.v)*V.v))*sourcePDF A.x*phi (y-A.v)

def particle (A V : Node) (y : ℝ) : Flux :=
    (intensity A y,A.v*intensity A y,momentum A V y,
        V.v*intensity A y+A.v*momentum A V y)

def flow (A B : Node) (t z y : ℝ) :=
    particle (mixNode A B t z) (speed A B t) y

theorem move_mass (A B : Node) (t z y : ℝ) :
        HasDerivAt (fun r => (flow A B t r y).mass) (flow A B t z y).dm z := by
    apply (((cast_deriv t A.w B.w z).mul
        ((sourcePDF_deriv _).comp z (cast_deriv t A.x B.x z))).mul
        ((phi_deriv _).comp z ((cast_deriv t A.v B.v z).const_sub y))).congr_deriv
    simp only [flow,particle,momentum,mixNode,speed,Flux.dm,comp_apply,Pi.mul_apply]
    ring

theorem move_first (A B : Node) (t z y : ℝ) :
        HasDerivAt (fun r => (flow A B t r y).first) (flow A B t z y).dn z :=
    (cast_deriv t A.v B.v z).mul (move_mass A B t z y)

theorem blend_pos (h : 0 < t) (e : z ∈ Icc 0 t) (p : 0 < x) (q : 0 < y) :
        0 < cast t x y z := by
    rw [Ribbon.cast_eq]
    obtain ⟨u,v⟩ := cast_coeff h e
    rcases eq_or_lt_of_le u with k|k
    · simpa [← k] using q
    exact add_pos_of_pos_of_nonneg (mul_pos k p) (mul_nonneg v q.le)

theorem particle_pos {A V : Node} (v : 0 < A.w) (y : ℝ) :
        0 < (particle A V y).mass :=
    mul_pos (mul_pos v (sourcePDF_pos _)) (phi_pos _)

def score (A V : Node) (y : ℝ) :=
    V.w/A.w-A.x/25*V.x+(y-A.v)*V.v

theorem relative {A V : Node} (p : 0 < A.w) (y : ℝ) :
        momentum A V y = score A V y*intensity A y := by
    unfold momentum score intensity
    field_simp
    ring

theorem point_cone {A V : Node} (p : 0 < A.w) (r : |A.v| ≤ w)
        (v : |V.v| ≤ s) (e : |score A V y| ≤ a) :
        Cone w s a (particle A V y) := by
    have i : 0 ≤ intensity A y := (particle_pos (V := V) p y).le
    refine ⟨i,?_,?_,?_⟩
    · change |A.v*intensity A y| ≤ w*intensity A y
      rw [abs_mul,abs_of_nonneg i]
      exact mul_le_mul_of_nonneg_right r i
    · change |momentum A V y| ≤ a*intensity A y
      rw [relative p,abs_mul,abs_of_nonneg i]
      exact mul_le_mul_of_nonneg_right e i
    change |V.v*intensity A y+A.v*momentum A V y| ≤ (s+w*a)*intensity A y
    rw [relative p,← mul_assoc,← add_mul,abs_mul,abs_of_nonneg i]
    apply mul_le_mul_of_nonneg_right _ i
    refine (abs_add_le _ _).trans (add_le_add v ?_)
    rw [abs_mul]
    exact mul_le_mul r e (abs_nonneg _) ((abs_nonneg _).trans r)

/-! Represent a band by a real curve of triples, parametrized by its
fractional input length. Integrate the four components before normalization. -/

def pool (f : ℝ → Flux) : Flux :=
    (∫ x, (f x).mass ∂Shape.uniform,∫ x, (f x).first ∂Shape.uniform,
        ∫ x, (f x).dm ∂Shape.uniform,∫ x, (f x).dn ∂Shape.uniform)

def feed (P Q : ℝ → Node) (t : ℝ) : Family :=
    fun z y => pool (fun x => flow (P x) (Q x) t z y)

theorem pool_dot {f : ℝ → Flux} (h : Continuous f) (c : Flux) :
        Integrable (fun x => c.dot (f x)) Shape.uniform ∧
        c.dot (pool f) = ∫ x, c.dot (f x) ∂Shape.uniform := by
    have m := Panel.integ (f := fun x => c.mass*(f x).mass)
        (by unfold Flux.mass; fun_prop)
    have n := Panel.integ (f := fun x => c.first*(f x).first)
        (by unfold Flux.first; fun_prop)
    have r := Panel.integ (f := fun x => c.dm*(f x).dm)
        (by unfold Flux.dm; fun_prop)
    have s := Panel.integ (f := fun x => c.dn*(f x).dn)
        (by unfold Flux.dn; fun_prop)
    refine ⟨((m.add n).add r).add s,?_⟩
    unfold Flux.dot
    have u := integral_add ((m.add n).add r) s
    rw [integral_add' (m.add n) r,integral_add' m n] at u
    simp only [Pi.add_apply,integral_const_mul] at u
    exact u.symm

theorem pool_cone {f : ℝ → Flux} (h : Continuous f)
        (e : ∀ x ∈ Icc (0:ℝ) 1, Cone w s a (f x)) :
        Cone w s a (pool f) := by
    have u : ∀ᵐ x ∂Shape.uniform, x ∈ Icc (0:ℝ) 1 :=
        (ae_restrict_mem measurableSet_Ioc).mono fun _ m => Ioc_subset_Icc_self m
    have b : Integrable (fun x => (f x).mass) Shape.uniform :=
        Panel.integ (by unfold Flux.mass; fun_prop)
    have d (g : ℝ → ℝ) (c : ℝ) (k : Continuous g)
            (i : ∀ x ∈ Icc (0:ℝ) 1, |g x| ≤ c*(f x).mass) :
            |∫ x, g x ∂Shape.uniform| ≤ c*(pool f).mass :=
        abs_integral_le_integral_abs.trans
            ((integral_mono_ae (Panel.integ k.abs.continuousOn) (b.const_mul c)
                (u.mono fun x m => i x m)).trans_eq (integral_const_mul _ _))
    exact ⟨integral_nonneg_of_ae (u.mono fun x m => (e x m).pos),
        d (fun x => (f x).first) w (by unfold Flux.first; fun_prop) (fun x m => (e x m).value),
        d (fun x => (f x).dm) a (by unfold Flux.dm; fun_prop) (fun x m => (e x m).mass),
        d (fun x => (f x).dn) _ (by unfold Flux.dn; fun_prop) (fun x m => (e x m).term)⟩

structure Arc (P : ℝ → Node) : Prop where
    x : Continuous (fun r => (P r).x)
    v : Continuous (fun r => (P r).v)
    w : Continuous (fun r => (P r).w)
    pos : ∀ x ∈ Icc (0:ℝ) 1, 0 < (P x).w

theorem curves (p : Arc P) (q : Arc Q) (t : ℝ) :
        Continuous (fun r : (ℝ × ℝ) × ℝ => flow (P r.2) (Q r.2) t r.1.1 r.1.2) := by
    have i : Continuous (fun x : (ℝ × ℝ) × ℝ => x.2) := continuous_snd
    have j : Continuous (fun x : (ℝ × ℝ) × ℝ => x.1.1) := continuous_fst.fst
    have k : Continuous (fun x : (ℝ × ℝ) × ℝ => x.1.2) := continuous_fst.snd
    have X := ((p.x.comp i).sub (q.x.comp i)).div_const t
    have V := ((p.v.comp i).sub (q.v.comp i)).div_const t
    have W := ((p.w.comp i).sub (q.w.comp i)).div_const t
    have m := (q.x.comp i).add (j.mul X)
    have n := (q.v.comp i).add (j.mul V)
    have o := (q.w.comp i).add (j.mul W)
    have r := sourcePDF_cont.comp m
    have s := continuous_phi.comp (k.sub n)
    have a := (o.mul r).mul s
    have b := ((W.add (o.mul (((m.neg.div_const 25).mul X).add
        ((k.sub n).mul V)))).mul r).mul s
    exact a.prodMk ((n.mul a).prodMk (b.prodMk ((V.mul a).add (n.mul b))))

theorem flowing (p : Arc P) (q : Arc Q) (t z y : ℝ) :
        Continuous (fun x => flow (P x) (Q x) t z y) :=
    (curves p q t).comp ((continuous_const (y := (z,y))).prodMk continuous_id)

theorem pool_cont {f : ℝ → ℝ → Flux} (p : Continuous (uncurry f)) :
        Continuous (fun y => pool (f y)) := by
    have i (g : Flux → ℝ) (h : Continuous g) :
            Continuous (fun y => ∫ x, g (f y x) ∂Shape.uniform) := by
        simpa only [intervalIntegral.integral_of_le zero_le_one,Shape.uniform] using
            intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
                (f := fun y x => g (f y x)) (h.comp p) 0 1 (μ := volume)
    exact (i Flux.mass (by unfold Flux.mass; fun_prop)).prodMk
        ((i Flux.first (by unfold Flux.first; fun_prop)).prodMk
        ((i Flux.dm (by unfold Flux.dm; fun_prop)).prodMk
            (i Flux.dn (by unfold Flux.dn; fun_prop))))

/-! Continuity, strict positivity and a polynomial bound on a compact
parameter interval justify differentiating a finite posterior. -/

def spanBound (A V : Node) := |A.v|+|V.v|+|score A V 0|

theorem spanBound.use {A V : Node} (h : 0 < A.w) (e : spanBound A V ≤ w) (y : ℝ) :
        Cone w w (w*(1+|y|)) (particle A V y) := by
    unfold spanBound at e
    have a := abs_nonneg A.v
    have b := abs_nonneg V.v
    have c := abs_nonneg (score A V 0)
    refine point_cone h (by linarith) (by linarith) ?_
    rw [show score A V y = score A V 0+y*V.v by unfold score; ring]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,mul_add,mul_one,mul_comm w]
    exact add_le_add (by linarith) (mul_le_mul_of_nonneg_left (by linarith) (abs_nonneg _))

theorem common_span (p : Arc P) (q : Arc Q) (u : 0 < t) :
        ∃ B : ℝ, 0 ≤ B ∧ ∀ z ∈ Icc 0 t, ∀ y, Cone B B (B*(1+|y|)) (feed P Q t z y) := by
    let I := Icc 0 t ×ˢ Icc (0:ℝ) 1
    let H (r : ℝ × ℝ) := spanBound (mixNode (P r.2) (Q r.2) t r.1)
        (speed (P r.2) (Q r.2) t)
    have c : ContinuousOn H I := by
        have i : Continuous (fun x : ℝ × ℝ => x.2) := continuous_snd
        have X := ((p.x.comp i).sub (q.x.comp i)).div_const t
        have V := ((p.v.comp i).sub (q.v.comp i)).div_const t
        have W := ((p.w.comp i).sub (q.w.comp i)).div_const t
        have m := (q.x.comp i).add (continuous_fst.mul X)
        have n := (q.v.comp i).add (continuous_fst.mul V)
        have o := (q.w.comp i).add (continuous_fst.mul W)
        have a := W.continuousOn.div (s := I) o.continuousOn
            (fun _ e => (blend_pos u e.1 (p.pos _ e.2) (q.pos _ e.2)).ne')
        exact (n.abs.add V.abs).continuousOn.add
            ((a.sub ((m.div_const 25).mul X).continuousOn).add
            (((continuous_const.sub n).mul V).continuousOn)).abs
    obtain ⟨B,b⟩ := (isCompact_Icc.prod isCompact_Icc).exists_bound_of_continuousOn c
    refine ⟨|B|,abs_nonneg _,fun z e y => pool_cone (flowing p q _ _ _) fun x k => ?_⟩
    exact spanBound.use (A := mixNode (P x) (Q x) t z) (V := speed (P x) (Q x) t)
        (blend_pos u e (p.pos _ k) (q.pos _ k))
        ((le_abs_self (H (z,x))).trans ((b (z,x) ⟨e,k⟩).trans (le_abs_self _))) y

theorem feed_deriv (p : Arc P) (q : Arc Q) (t z y : ℝ)
        (L R : Flux → ℝ) (l : Continuous L) (r : Continuous R)
        (h : ∀ A B : Node, ∀ z,
            HasDerivAt (fun s => L (flow A B t s y)) (R (flow A B t z y)) z) :
        HasDerivAt (fun s => ∫ x, L (flow (P x) (Q x) t s y) ∂Shape.uniform)
            (∫ x, R (flow (P x) (Q x) t z y) ∂Shape.uniform) z := by
    have a : Continuous (fun i : ℝ × ℝ => flow (P i.2) (Q i.2) t i.1 y) :=
        (curves p q t).comp ((continuous_fst.prodMk (continuous_const (y := y))).prodMk
            continuous_snd)
    simpa only [intervalIntegral.integral_of_le zero_le_one,Shape.uniform] using
        fixed_limit (f := fun s x => L (flow (P x) (Q x) t s y))
            (f' := fun s x => R (flow (P x) (Q x) t s y))
            (l.comp a) (r.comp a) (fun s x => h _ _ s) zero_le_one z

theorem feed_live (p : Arc P) (q : Arc Q) (u : 0 < t) : Live t (feed P Q t) := by
    refine ⟨⟨fun z _ y => feed_deriv p q t z y Flux.mass Flux.dm
        (by unfold Flux.mass; fun_prop) (by unfold Flux.dm; fun_prop)
        (fun A B s => move_mass A B t s y),fun z _ y =>
        feed_deriv p q t z y Flux.first Flux.dn (by unfold Flux.first; fun_prop)
        (by unfold Flux.dn; fun_prop) (fun A B s => move_first A B t s y),?_,
        common_span p q u⟩,?_⟩
    · intro z _
      exact pool_cont (f := fun y x => flow (P x) (Q x) t z y) ((curves p q t).comp
        (((continuous_const (y := z)).prodMk continuous_fst).prodMk continuous_snd))
    intro z e y
    let g := fun x => (flow (P x) (Q x) t z y).mass
    have b (x : ℝ) (k : x ∈ Icc (0:ℝ) 1) : 0 < g x :=
        particle_pos (A := mixNode (P x) (Q x) t z) (V := speed (P x) (Q x) t)
            (blend_pos u e (p.pos x k) (q.pos x k)) _
    have c : Continuous g := (flowing p q t z y).fst
    change 0 < ∫ x, g x ∂Shape.uniform
    rw [Shape.uniform,← intervalIntegral.integral_of_le zero_le_one]
    exact intervalIntegral.integral_pos zero_lt_one c.continuousOn
        (fun x m => (b x (Ioc_subset_Icc_self m)).le)
        ⟨0,left_mem_Icc.mpr zero_le_one,b _ (left_mem_Icc.mpr zero_le_one)⟩

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

variable {t x y u z d w s a : ℝ}

variable {F G : Family}

open Occupied

variable {P Q : ℝ → Node}

open Panel Distance

variable {p q : Policy} {l r : Bool} {n : ℕ} {c v X Y : ℝ}

/-! Both orientations of an open source interval. The input, signal
and Gaussian are reflected together before subtracting the reference action. -/

def lane (l r : Bool) := if r then !l else l

def sideNode (p : Policy) (l r : Bool) (x y c u : ℝ) : Node :=
    ⟨orient r (mix x y u),
        orient r (trace p (lane l r) x y (hold x y ((y-x)*u)))-c,y-x⟩

theorem locate (i : x < y) (e : u ∈ Icc (0:ℝ) 1) :
        hold x y ((y-x)*u) = mix x y u :=
    hold_full _ ⟨mul_nonneg (sub_nonneg.mpr i.le) e.1,
        mul_le_of_le_one_right (sub_nonneg.mpr i.le) e.2⟩

theorem side_arc (h : PhysicalLip p (lane l r) x y w) (k : x < y) (c : ℝ) :
        Arc (sideNode p l r x y c) := by
    have m : Continuous (fun u => trace p (lane l r) x y (hold x y ((y-x)*u))) :=
        h.cont.comp_continuous (by unfold hold; fun_prop) fun _ => held k.le _
    refine ⟨?_,?_,continuous_const,fun _ _ => sub_pos.mpr k⟩
    · simp only [sideNode,orient,mix]
      split <;> fun_prop
    simp only [sideNode,orient]
    split
    · exact m.neg.sub continuous_const
    exact m.sub continuous_const

theorem signed (p : Policy) (l r : Bool) (x : ℝ) :
        orient r (enc p (lane l r) x) = enc p l (orient r x) := by
    cases l <;> cases r <;> simp [enc,turn,reflect,lane,orient]

def lo (r : Bool) (x y : ℝ) := if r then -y else x
def hi (r : Bool) (x y : ℝ) := if r then -x else y

theorem open_node (p : Policy) (l r : Bool) (c : ℝ) (k : x < y) (e : u ∈ Ioo (0:ℝ) 1) :
        let A := sideNode p l r x y c u
        A.x ∈ Ioo (lo r x y) (hi r x y) ∧ A.v+c = enc p l A.x := by
    have i : mix x y u ∈ Ioo x y := by
        simp only [mix,mem_Ioo]
        constructor <;> nlinarith only [k,e.1,e.2]
    simp only [sideNode,locate k (Ioo_subset_Icc_self e),trace_inside p _ i,signed,
        sub_add_cancel,and_true]
    cases r
    · exact i
    exact ⟨neg_lt_neg i.2,neg_lt_neg i.1⟩

theorem side_substitution {f : ℝ → ℝ} (m : Measurable f) (k : x < y) (r : Bool) :
        (∫ v in Ioo (lo r x y) (hi r x y), f v ∂source) =
        ∫ u, (y-x)*sourcePDF (orient r (mix x y u))*f (orient r (mix x y u)) ∂Shape.uniform := by
    cases r
    · exact affine f k
    change (∫ v in Ioo (-y) (-x), f v ∂source) = _
    rw [Cal.neg_source,integral_map (φ := (-·)) measurable_neg.aemeasurable
        m.aestronglyMeasurable]
    have i : ((-·) ⁻¹' Ioo (-y) (-x)) = Ioo x y := by ext; simp
    rw [i,affine _ k]
    simp only [orient,if_true,Cal.pdf_flip]

def test (j : Bool) (y v : ℝ) := if j then v*phi (y-v) else phi (y-v)
def proj (j : Bool) (f : Flux) := if j then f.first else f.mass

theorem proj_add (j : Bool) (f g : Flux) : proj j (f+g) = proj j f + proj j g := by
    cases j <;> rfl

theorem test_cont (j : Bool) (y : ℝ) : Continuous (test j y) := by
    have k := continuous_phi.comp ((continuous_const (y := y)).sub (continuous_id' (X := ℝ)))
    cases j
    · exact k
    exact continuous_id.mul k

theorem test_int (h : Stationary p) (l : Bool) (c y : ℝ) (j : Bool) :
        Integrable (fun x => test j y (enc p l x-c)) source := by
    have m := (h.ordered_side l).measurable.sub_const c
    cases j
    · exact kernel_integrable m y
    exact numerator_integrable m y

structure Fills (p : Policy) (l : Bool) (c x y : ℝ) (F : ℝ → Flux) : Prop where
    order : x < y
    eq : ∀ j v, proj j (F v) =
        ∫ z in Ioo x y, test j v (enc p l z-c) ∂source

theorem Fills.add {U V : ℝ → Flux} (h : Fills p l c x y U) (i : Fills p l c y z V)
        (k : Stationary p) : Fills p l c x z (U+V) := by
    refine ⟨h.order.trans i.order,fun j v => ?_⟩
    rw [Pi.add_apply,proj_add,h.eq,i.eq,interval_add _ h.order i.order
        (test_int k l c v j).integrableOn]

/-! An interval comparison keeps both actual endpoint measures as well
as the smooth interpolating field. Adjacent intervals concatenate exactly. -/

theorem project_pool (j : Bool) (f : ℝ → Flux) :
        proj j (pool f) = ∫ u, proj j (f u) ∂Shape.uniform := by cases j <;> rfl

theorem open_ae : ∀ᵐ x ∂Shape.uniform, x ∈ Ioo (0:ℝ) 1 := by
    rw [Shape.uniform,Measure.restrict_congr_set Ioo_ae_eq_Ioc.symm]
    exact ae_restrict_mem measurableSet_Ioo

theorem within (h : Stationary p) (i : x < y) (l r : Bool) (c : ℝ)
        (m : ∀ u, mixNode (P u) (Q u) t z = sideNode p l r x y c u) :
        Fills p l c (lo r x y) (hi r x y) (feed P Q t z) := by
    refine ⟨by cases r; exact i; exact neg_lt_neg i,fun j v => ?_⟩
    have k : Measurable (fun x => test j v (enc p l x-c)) :=
        (test_cont j v).measurable.comp ((h.ordered_side l).measurable.sub_const c)
    unfold feed
    rw [project_pool,side_substitution k i]
    apply integral_congr_ae
    filter_upwards [open_ae] with u hu
    have b := (open_node p l r c i hu).2
    have e : (sideNode p l r x y c u).v = enc p l (orient r (mix x y u))-c :=
        eq_sub_of_add_eq b
    rw [flow,m]
    cases j
    · simp only [particle,proj,Bool.false_eq_true,if_false,Flux.mass,intensity,e,test]
      rfl
    change (sideNode p l r x y c u).v*intensity (sideNode p l r x y c u) v = _
    rw [intensity,e]
    change (enc p l (orient r (mix x y u))-c)*
        ((y-x)*sourcePDF (orient r (mix x y u))*phi (v-(enc p l (orient r (mix x y u))-c))) =
        (y-x)*sourcePDF (orient r (mix x y u))*
        ((enc p l (orient r (mix x y u))-c)*phi (v-(enc p l (orient r (mix x y u))-c)))
    ring

structure Joined (p q : Policy) (l : Bool) (c v t x y X Y : ℝ) (F : Family) : Prop where
    live : Live t F
    one : Fills p l c x y (F t)
    two : Fills q l v X Y (F 0)

theorem Joined.add {b B : ℝ} (f : Joined p q l c v t x y X Y F)
        (g : Joined p q l c v t y b Y B G) (i : Stationary p) (j : Stationary q) :
        Joined p q l c v t x b X B (F+G) :=
    ⟨f.live.add g.live.toSmoothMass,f.one.add g.one i,f.two.add g.two j⟩

def panelFeed (p q : Policy) (l r : Bool) (c v t x y X Y : ℝ) :=
    feed (sideNode p l r x y c) (sideNode q l r X Y v) t

theorem node_end (A B : Node) (h : 0 < t) : mixNode A B t t = A := by
    simp [mixNode,Ribbon.cast_eq,h.ne']

theorem node_start (A B : Node) (t : ℝ) : mixNode A B t 0 = B := by
    simp [mixNode,Ribbon.cast]

theorem panel_join (m : Stationary p) (n : Stationary q) (u : 0 < t)
        (h : PhysicalLip p (lane l r) x y w) (k : PhysicalLip q (lane l r) X Y s)
        (i : x < y) (j : X < Y) (c v : ℝ) :
        Joined p q l c v t (lo r x y) (hi r x y) (lo r X Y) (hi r X Y)
            (panelFeed p q l r c v t x y X Y) :=
    ⟨feed_live (side_arc h i c) (side_arc k j v) u,
        within m i l r c (fun _ => node_end _ _ u),
        within n j l r v (fun _ => node_start _ _ _)⟩

end Lateral.Distant

end

end Witsenhausen.Anchor
