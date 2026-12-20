import AnchorNearby

/-! Earlier panels move slowly on the current time scale. The test
allows two different endpoint density prices and one signed linear form. -/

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

structure Slow (t c v : ℝ) (A B : Node) : Prop where
    positive : 0 < A.w ∧ 0 < B.w
    shift : |A.x-B.x| ≤ 2*t
    speed : |(A.v+c)-(B.v+v)| ≤ 0.32*t
    stretch : |A.w-B.w| ≤ min A.w B.w*t

def Sits (p : Policy) (l : Bool) (c x y : ℝ) (A : Node) :=
    A.x ∈ Ioo x y ∧ A.v+c = enc p l A.x

def Ticket (p q : Policy) (l : Bool) (t c v x y X Y : ℝ)
        (z u H L U V : ℝ) (m : Flux) :=
    ∀ A B : Node, Sits p l c x y A → Sits q l v X Y B → Slow t c v A B →
        m.dot (flow A B t z u) ≤ U*intensity A H+V*intensity B L

structure Procession (p q : Policy) (l : Bool) (c v t x y X Y : ℝ) (F : Family) : Prop
        extends Joined p q l c v t x y X Y F where
    supports : ∀ z u H L U V m, Ticket p q l t c v x y X Y z u H L U V m →
        m.dot (F z u) ≤ U*(F t H).mass+V*(F 0 L).mass

theorem Procession.add {w W : ℝ} (a : Procession p q l c v t x y X Y F)
        (b : Procession p q l c v t y w Y W G) (r : Stationary p) (s : Stationary q) :
        Procession p q l c v t x w X W (F+G) := by
    refine ⟨a.toJoined.add b.toJoined r s,fun z u H L U V m k => ?_⟩
    have e := a.supports z u H L U V m (fun A B i j => k A B
        ⟨Ioo_subset_Ioo_right b.one.order.le i.1,i.2⟩
        ⟨Ioo_subset_Ioo_right b.two.order.le j.1,j.2⟩)
    have f := b.supports z u H L U V m (fun A B i j => k A B
        ⟨Ioo_subset_Ioo_left a.one.order.le i.1,i.2⟩
        ⟨Ioo_subset_Ioo_left a.two.order.le j.1,j.2⟩)
    simp only [Pi.add_apply,Flux.dot_add,Flux.mass_add]
    exact (add_le_add e f).trans_eq (by ring)

theorem Arc.intensity_int {P : ℝ → Node} (h : Arc P) (y : ℝ) :
        Integrable (fun x => intensity (P x) y) Shape.uniform :=
    Panel.integ ((h.w.mul (sourcePDF_cont.comp h.x)).mul
        (continuous_phi.comp ((continuous_const (y := y)).sub h.v))).continuousOn

theorem ticket_le {P Q : ℝ → Node} (a : Arc P) (b : Arc Q) (e : 0 < t)
        (z u H L U V : ℝ) (m : Flux)
        (k : ∀ r ∈ Ioo (0:ℝ) 1, m.dot (flow (P r) (Q r) t z u) ≤
            U*intensity (P r) H+V*intensity (Q r) L) :
        m.dot (feed P Q t z u) ≤ U*(feed P Q t t H).mass+V*(feed P Q t 0 L).mass := by
    obtain ⟨g,j⟩ := pool_dot (flowing a b t z u) m
    have i := (a.intensity_int H).const_mul U
    have l := (b.intensity_int L).const_mul V
    refine j.trans_le ((integral_mono_ae g (i.add l) (open_ae.mono k)).trans_eq ?_)
    rw [integral_add' i l,integral_const_mul,integral_const_mul]
    simp only [feed,pool,flow,node_end _ _ e,node_start,particle,Flux.mass]

theorem slow_join (m : Stationary p) (n : Stationary q) (u : 0 < t)
        {s : ℝ} (h : PhysicalLip p (lane l r) x y w) (k : PhysicalLip q (lane l r) X Y s)
        (i : x < y) (j : X < Y)
        (f : ∀ z ∈ Icc (0:ℝ) 1,
            Slow t c v (sideNode p l r x y c z) (sideNode q l r X Y v z)) :
        Procession p q l c v t (lo r x y) (hi r x y) (lo r X Y) (hi r X Y)
            (panelFeed p q l r c v t x y X Y) := by
    refine ⟨panel_join m n u h k i j c v,fun z a H L U V b e =>
        ticket_le (side_arc h i c) (side_arc k j v) u z a H L U V b (fun w hw => ?_)⟩
    exact e _ _ (open_node p l r c i hw) (open_node q l r v j hw)
        (f w (Ioo_subset_Icc_self hw))

end Lateral.Distant

namespace Lateral.Distant

open Ribbon Occupied Panel Distance Reference

variable {p q : Policy} {a b : Chart} {l r : Bool} {n m : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}

/-! Build the portion between the opposite sixth cut and the forward
fifth cut. The center enters exactly once and is reversed on neither side. -/

theorem early_core (h : Paired p a q b d) (l r : Bool) (i : Index) (m : d ≤ t)
        (c v : ℝ) (e : z ∈ Icc (0:ℝ) 1) :
        Slow t c v (coreNode p a l r i c z) (coreNode q b l r i v z) := by
    let k := lane l r
    have u : Valid i (a.atPrev k i) (a.atCut k i) := h.edges.one.valid k i
    have w : Valid i (b.atPrev k i) (b.atCut k i) := h.edges.two.valid k i
    obtain ⟨y,j⟩ := place_close h k i
    have s := core_speed h k i e
    have o := mix_close y j e
    have m₀ := h.pos.trans_le m
    refine ⟨⟨sub_pos.mpr (u.1.trans u.2),sub_pos.mpr (w.1.trans w.2)⟩,?_,?_,?_⟩
    all_goals dsimp only [coreNode,sideNode]
    · rw [orient_sub,orient_abs]
      exact o.trans (by linarith only [m,m₀])
    · rw [sub_add_cancel,sub_add_cancel,orient_sub,orient_abs,
          locate (u.1.trans u.2) e,locate (w.1.trans w.2) e]
      exact s.trans (by split <;> linarith only [m,m₀])
    have y₀ := le_min ((h.one.core.sides k).length i) ((h.two.core.sides k).length i)
    rw [sub_sub_sub_comm]
    exact (abs_sub _ _).trans (by linarith only [y,j,m,m₀,
        mul_le_mul_of_nonneg_right y₀ m₀.le])

def Covers (p q : Policy) (l : Bool) (c v t x y X Y : ℝ) :=
    ∃ F, Procession p q l c v t x y X Y F

theorem Covers.add {w W : ℝ} (m : Covers p q l c v t x y X Y)
        (k : Covers p q l c v t y w Y W) (h : Stationary p) (g : Stationary q) :
        Covers p q l c v t x w X W :=
    let ⟨_,u⟩ := m
    let ⟨_,v⟩ := k
    ⟨_,u.add v h g⟩

theorem core_link (h : Paired p a q b d) (l r : Bool) (i : Index) (m : d ≤ t)
        (c v : ℝ) :
        let k := lane l r
        Covers p q l c v t (lo r (a.atPrev k i) (a.atCut k i))
            (hi r (a.atPrev k i) (a.atCut k i)) (lo r (b.atPrev k i) (b.atCut k i))
            (hi r (b.atPrev k i) (b.atCut k i)) := by
    intro k
    have u : Valid i (a.atPrev k i) (a.atCut k i) := h.edges.one.valid k i
    have w : Valid i (b.atPrev k i) (b.atCut k i) := h.edges.two.valid k i
    exact ⟨_,slow_join (l := l) (r := r) h.one.equations h.two.equations (h.pos.trans_le m)
        ((h.one.core.sides k).lip i) ((h.two.core.sides k).lip i)
        (u.1.trans u.2) (w.1.trans w.2) (fun _ e => early_core h l r i m c v e)⟩

theorem core_links (h : Paired p a q b d) (l : Bool) (m : d ≤ t) (c v : ℝ) :
        Covers p q l c v t (-a.h (!l)) (a.y l) (-b.h (!l)) (b.y l) := by
    have P := h.one.equations
    have Q := h.two.equations
    have r := fun i => core_link h l false i m c v
    have s := fun i => core_link h l true i m c v
    have x := ((s 5).add (s 4) P Q).add ((s 3).add (s 2) P Q) P Q
    have y := ((r 1).add (r 2) P Q).add ((r 3).add (r 4) P Q) P Q
    exact (x.add ((s 1).add (r 0) P Q) P Q).add y P Q

/-! Append the earlier exterior intervals. When a layer first enters
the preceding block its time scale is already smaller by a factor of 576. -/

theorem scale_mono (h : 0 < d) : Monotone (Distance.scale d) :=
    monotone_nat_of_le_succ fun n => by
        rw [scale_succ]
        linarith only [scale_pos h n]

theorem early_tail (h : Paired p a q b d) (l : Bool) (n : ℕ)
        (m : Distance.scale d (n+2) ≤ t) (c v : ℝ) (e : z ∈ Icc (0:ℝ) 1) :
        Slow t c v (sideNode p l false (a.cut l n) (a.cut l (n+1)) c z)
            (sideNode q l false (b.cut l n) (b.cut l (n+1)) v z) := by
    have i := advancing h.one l (Nat.lt_succ_self n)
    have j := advancing h.two l (Nat.lt_succ_self n)
    have t₀ := (scale_pos h.pos _).trans_le m
    have k := scale_pos h.pos n
    rw [scale_succ,scale_succ] at m
    obtain ⟨f,g,b₀⟩ := layer_speed h l n e
    have v₀ := mul_le_mul_of_nonneg_right (le_min (h.one.geometry l n).length
        (h.two.geometry l n).length) t₀.le
    refine ⟨⟨sub_pos.mpr i,sub_pos.mpr j⟩,?_,?_,?_⟩
    · exact f.trans (by linarith only [m,k])
    · simp only [sideNode,orient,lane,Bool.false_eq_true,if_false]
      rw [sub_add_cancel,sub_add_cancel,locate i e,locate j e]
      exact g.trans (by linarith only [m,k])
    exact b₀.trans ((show 25*Distance.scale d n ≤ 7.24*t by linarith only [m,k]).trans v₀)

theorem prior_links (h : Paired p a q b d) (l : Bool) (n : ℕ)
        (m : Distance.scale d n ≤ t) (c v : ℝ) :
        Covers p q l c v t (-a.h (!l)) (a.prev l n) (-b.h (!l)) (b.prev l n) := by
    have j : d ≤ t := by
        simpa [Distance.scale] using (scale_mono h.pos (Nat.zero_le n)).trans m
    induction n with
    | zero => exact core_links h l j c v
    | succ n ih =>
        have k := ih ((scale_mono h.pos (Nat.le_succ n)).trans m)
        refine k.add ?_ h.one.equations h.two.equations
        cases n with
        | zero =>
            simp only [Chart.prev,a.start,b.start]
            exact core_link h l false 5 j c v
        | succ i =>
            have u := physical_root h.one l i
            have y := physical_root h.two l i
            exact ⟨_,slow_join (l := l) (r := false) h.one.equations h.two.equations
                (h.pos.trans_le j) u.here y.here u.hi y.hi
                (fun _ e => early_tail h l i m c v e)⟩

end Lateral.Distant

namespace Lateral.Distant

open Ribbon Occupied Panel Distance Reference

variable {p q : Policy} {a b : Chart} {l r : Bool} {n m : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}

variable {j k : View} {i : Part} {f g : Flux}

/-! The preceding density test is applied to a true endpoint law. A
separate linear support calculation transports it to the finite block. -/

def View.pastRay (j : View) := -j.D-1.8

structure HistoryNode (j : View) (A : Node) : Prop where
    input : A.x ∈ Icc (-40.432:ℝ) j.S
    left : -37 ≤ A.v+j.b
    gap : 7 ≤ j.B-(A.v+j.b)
    size : j.S ≤ 16*(j.B-(A.v+j.b))

def Earlier (j k : View) (t z y : ℝ) (f : Flux) :=
    ∀ (U V : ℝ) (m : Flux), 0 ≤ U → 0 ≤ V →
        (∀ A B : Node, HistoryNode j A → HistoryNode k B → Slow t j.b k.b A B →
            m.dot (flow A B t z y) ≤ U*intensity A j.pastRay+V*intensity B k.pastRay) →
        m.dot f ≤ U*(survival j.S*phi 1.8)+V*(survival k.S*phi 1.8)

theorem old_gap (h : Root p a) (l : Bool) (n : ℕ) :
        7 ≤ Anchor.gap p l (a.prev l n) ∧ a.prev l n ≤ 16*Anchor.gap p l (a.prev l n) := by
    cases n with
    | zero =>
        have k := (h.core.sides l).fifth_gap
        exact ⟨k,by rw [Chart.prev]; linarith only [k,(h.core.sides l).fifth.2]⟩
    | succ n =>
        let j := band p a l n
        have w : j.a-j.B ≤ j.width/23 := past_span h l n
        have v := root_zone h l n
        have r : 8.4 ≤ j.b-j.B := v.here.distance.1
        have a₀ : j.T ≤ 15*(j.b-j.B) := v.here.scale.2
        have b₀ : j.width ≤ 1.24*(j.b-j.B) := v.here.step.2
        change 7 ≤ j.b-j.a ∧ j.T ≤ 16*(j.b-j.a)
        constructor <;> linarith only [w,r,a₀,b₀]

theorem history_left (h : Root p a) (l : Bool) (e : -a.h (!l) < x) :
        -37 ≤ enc p l x := by
    have z := h.core.sides (!l)
    obtain ⟨y,u,w⟩ := exists_between (max_lt (show -x < a.h (!l) by linarith)
        (show a.y (!l) < a.h (!l) by linarith only [z.fifth.2,z.sixth.1]))
    have i := h.equations.ordered_side (!l) ((le_max_left _ _).trans u.le)
    have j : y ∈ Ioo (a.y (!l)) (a.h (!l)) := ⟨(le_max_right _ _).trans_lt u,w⟩
    have k := (z.fifth_range _ (Ioo_subset_Icc_self j)).2
    rw [trace_inside p _ j] at k
    have m : -enc p (!l) (-x) = enc p l x := by
        simpa only [orient,lane,if_true,neg_neg] using signed p l true (-x)
    linarith only [i,k,m]

theorem history_node (h : Root p a) (l : Bool) (n : ℕ) {A : Node}
        (s : Sits p l (view p a l n).b (-a.h (!l)) (a.prev l n) A) :
        HistoryNode (view p a l n) A := by
    have m : enc p l A.x ≤ before p l (a.prev l n) :=
        (h.equations.ordered_side l).le_leftLim s.1.2
    obtain ⟨i,j⟩ := old_gap h l n
    unfold Anchor.gap at i j
    constructor
    · exact ⟨by linarith only [s.1.1,(h.core.sides (!l)).sixth.2],s.1.2.le⟩
    · rw [s.2]
      exact history_left h l s.1.1
    · rw [s.2]
      change 7 ≤ after p l (a.prev l n)-_
      linarith only [m,i]
    rw [s.2]
    change a.prev l n ≤ 16*(after p l (a.prev l n)-_)
    linarith only [m,j]

theorem history_price (h : Root p a) (l : Bool) (n : ℕ) {g : ℝ → Flux}
        (s : Fills p l (view p a l n).b x (a.prev l n) g) :
        let j := view p a l n
        (g j.pastRay).mass ≤ survival j.S*phi 1.8 := by
    intro j
    have v := s.eq false j.pastRay
    have w := (physical_root h l n).density.1
    have m : Measurable (enc p l) := (h.equations.ordered_side l).measurable
    have i := kernel_integrable m (after p l (a.prev l n)-1.8)
    refine v.trans_le (le_trans ?_ w)
    refine le_trans ?_ (setIntegral_mono_set (s := Ioo x (a.prev l n)) i.integrableOn
        (.of_forall fun _ => (phi_pos _).le) (.of_forall fun _ e => e.2))
    apply le_of_eq
    apply setIntegral_congr_fun measurableSet_Ioo
    intro y _
    change phi (-(j.b-j.B)-1.8-(enc p l y-j.b)) = phi (j.B-1.8-enc p l y)
    congr 1
    ring

/-! Apply the signed support bounds to a single observation, and
integrate over the Gaussian noise. Large secants need only the two endpoints. -/

abbrev Archive (p : Policy) (a : Chart) (q : Policy) (b : Chart) (l : Bool) (n : ℕ) (t : ℝ)
        (F : Family) :=
    let j := view p a l n
    let k := view q b l n
    Procession p q l j.b k.b t (-a.h (!l)) j.S (-b.h (!l)) k.S F

theorem past_support (h : Paired p a q b d) (g : Archive p a q b l n t F)
        (z y : ℝ) : Earlier (view p a l n) (view q b l n) t z y (F z y) := by
    intro U V m i j k
    exact (g.supports z y _ _ U V m (fun _ _ e f =>
        k _ _ (history_node h.one l n e) (history_node h.two l n f))).trans
        (add_le_add (mul_le_mul_of_nonneg_left (history_price h.one l n g.one) i)
            (mul_le_mul_of_nonneg_left (history_price h.two l n g.two) j))

def nextSupport (j k : View) (t z y : ℝ) (f g : Flux) :=
    (∃ a b, Near j k t z y .previous a ∧ Near j k t z y .current b ∧ f = a+b) ∧
        Near j k t z y .next g

def pastSupport (j k : View) (t z y : ℝ) (f g : Flux) :=
    Three j k t z y f ∧ Earlier j k t z y g

structure Request (j k : View) (u t z : ℝ) (b : Bool) : Prop where
    zones : Travel j k t
    small : j.Permit u
    other : k.Permit u
    inside : z ∈ Icc 0 t
    test : if b then t ≤ 0.01 else z = 0 ∨ z = t

def NearCells : Prop :=
    ∀ j k u t z b, Request j k u t z b → ∀ i : Item,
        Toll (nextSupport j k t z) u b i (nextBill.price u b i) ∧
        Toll (pastSupport j k t z) u b i (pastBill.price u b i)

def pairMass (p : Policy) (a : Chart) (q : Policy) (b : Chart)
        (l : Bool) (n : ℕ) (t : ℝ) :=
    nearby p a q b l n t .previous+nearby p a q b l n t .current

theorem pair_join (h : Paired p a q b d) (l : Bool) (n : ℕ) (e : 0 < t) :
        let j := view p a l n
        let k := view q b l n
        Joined p q l j.b k.b t j.S j.V k.S k.V (pairMass p a q b l n t) :=
    (nearby_join h l n .previous e).add (nearby_join h l n .current e)
        h.one.equations h.two.equations

theorem initial_toll (h : Paired p a q b d) (c : NearCells)
        (m : Archive p a q b l n (Distance.scale d n) F)
        (e : Request (view p a l n) (view q b l n) u (Distance.scale d n) z r)
        (o : Item) :
        let t := Distance.scale d n
        |rowValue (F+three p a q b l n t) u r o z-
            rowValue (pairMass p a q b l n t) u r o z| ≤
        nextBill.price u r o+pastBill.price u r o := by
    intro t
    obtain ⟨i,j⟩ := c _ _ _ _ _ _ e o
    have w := scale_pos h.pos n
    have a₀ := pay (pair_join h l n w).live
        (nearby_join h l n .next w).live.toSmoothMass e.inside i
        (fun y => ⟨⟨_,_,in_support h l n z y _,in_support h l n z y _,rfl⟩,
            in_support h l n z y _⟩)
    have b₀ := pay (three_join h l n w).live m.live.toSmoothMass e.inside j
        (fun y => ⟨in_three h l n z y,past_support h m z y⟩)
    rw [add_comm F,add_comm (nextBill.price _ _ _)]
    exact (abs_sub_le _ _ _).trans (add_le_add b₀ a₀)

end Lateral.Distant

end

end Witsenhausen.Anchor
