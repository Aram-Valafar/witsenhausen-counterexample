import AnchorStripPay

/-! Homogeneous bounds survive an arbitrary finite sum and its
supporting inequalities. One calculation covers source particles
on either side and in the finite history. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {j k : View} {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

open Occupied Panel

variable {i : Part} {s : Strip} {A V : Node} {w L H J M : ℝ}

theorem cone_of_support {W S J : ℝ} (q : ∀ m : Flux,
        (∀ g, Cone W S J g → m.dot g ≤ 0) → m.dot f ≤ 0) : Cone W S J f := by
    refine ⟨?_,?_,?_,?_⟩
    · have k := q (-1,0,0,0) (by
          intro g h
          simpa [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] using h.pos)
      simpa [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] using k
    · refine signed fun c l => ?_
      have k := q (-W,c,0,0) (by
          intro g h
          have u := le_abs_self (c*g.first)
          rw [abs_mul,l,one_mul] at u
          have v := u.trans h.value
          simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] at v ⊢
          linarith only [v])
      simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] at k ⊢
      linarith only [k]
    · refine signed fun c l => ?_
      have k := q (-J,0,c,0) (by
          intro g h
          have u := le_abs_self (c*g.dm)
          rw [abs_mul,l,one_mul] at u
          have v := u.trans h.mass
          simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] at v ⊢
          linarith only [v])
      simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] at k ⊢
      linarith only [k]
    · refine signed fun c l => ?_
      have k := q (-(S+W*J),0,0,c) (by
          intro g h
          have u := le_abs_self (c*g.dn)
          rw [abs_mul,l,one_mul] at u
          have v := u.trans h.term
          simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] at v ⊢
          linarith only [v])
      simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] at k ⊢
      linarith only [k]

theorem common_score {K : ℝ} (h : 8.4 ≤ D) (u : 0 ≤ K) (i : 0 < A.w)
        (a : |A.x| ≤ 24*D) (b : |A.v| ≤ 20*D) (c : |V.x| ≤ 24*K)
        (d : |V.v| ≤ 3.42*K) (e : |V.w| ≤ 3.46*K*A.w) :
        Cone (20*D) (3.42*K) (100*K*(D+|y|)) (particle A V y) := by
    have p : 0 ≤ D := by linarith only [h]
    have g : |V.w/A.w| ≤ 3.46*K := by rwa [abs_div,abs_of_pos i,div_le_iff₀ i]
    have s : |A.x/25*V.x| ≤ 24*D/25*(24*K) := by
        rw [abs_mul,abs_div,abs_of_pos (by norm_num : (0:ℝ) < 25)]
        exact mul_le_mul (by linarith only [a]) c (abs_nonneg _) (by positivity)
    have t : |(y-A.v)*V.v| ≤ (|y|+20*D)*(3.42*K) := by
        rw [abs_mul]
        exact mul_le_mul ((abs_sub _ _).trans (add_le_add le_rfl b)) d
            (abs_nonneg _) (by positivity)
    refine point_cone i b d ?_
    refine (abs_add_le _ _).trans ((add_le_add ((abs_sub _ _).trans
        (add_le_add g s)) t).trans ?_)
    linarith only [mul_le_mul_of_nonneg_left h u,mul_nonneg u (abs_nonneg y),u]

theorem rate_le (p : 0 < t) (e : |x-y| ≤ a*t) : |Delta t x y| ≤ a := by
    rwa [Delta,abs_div,abs_of_pos p,div_le_iff₀ p]

theorem chord_mono (p : 0 < t) (e : z ∈ Icc 0 t) (h : x ≤ y) (m : a ≤ b) :
        cast t x a z ≤ cast t y b z := by
    rw [Ribbon.cast_eq,Ribbon.cast_eq t y]
    obtain ⟨l,r⟩ := cast_coeff p e
    exact add_le_add (mul_le_mul_of_nonneg_left h l) (mul_le_mul_of_nonneg_left m r)

theorem chord_const (t x z : ℝ) : cast t x x z = x := by rw [Ribbon.cast_eq]; ring

theorem chord_abs (p : 0 < t) (e : z ∈ Icc 0 t) (h : |x| ≤ a) (m : |y| ≤ b) :
        |cast t x y z| ≤ cast t a b z := by
    obtain ⟨l,r⟩ := cast_coeff p e
    simp only [Ribbon.cast_eq]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_mul,abs_of_nonneg l,abs_of_nonneg r]
    exact add_le_add (mul_le_mul_of_nonneg_left h l) (mul_le_mul_of_nonneg_left m r)

theorem contraction (p : 0 < t) (e : z ∈ Icc 0 t) :
        |cast t x y z-x| ≤ |x-y| ∧ |cast t x y z-y| ≤ |x-y| := by
    obtain ⟨l,r⟩ := cast_coeff p e
    rw [Ribbon.cast_eq,show z/t*x+(1-z/t)*y-x = (1-z/t)*(y-x) by ring,
        show z/t*x+(1-z/t)*y-y = z/t*(x-y) by ring,
        abs_mul,abs_mul,abs_of_nonneg l,abs_of_nonneg r,abs_sub_comm y x]
    exact ⟨mul_le_of_le_one_left (abs_nonneg _) (by linarith only [l]),
        mul_le_of_le_one_left (abs_nonneg _) (by linarith only [r])⟩

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {j k : View} {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

open Occupied Panel

variable {i : Part} {s : Strip} {A V : Node} {w L H J M : ℝ}

variable {B : Node}

/-! Bound the score of every particle in the preceding finite block.
The relative signal includes the velocity of the test action. -/

theorem past_size (h : Exact j) (a : HistoryNode j A) :
        |A.x| ≤ 24*j.D ∧ |A.v| ≤ 20*j.D := by
    have u := h.zone.here
    have b := u.offset
    unfold Triple.h at b
    have g : 7 ≤ -A.v-j.D := by
        unfold Triple.D
        linarith only [a.gap]
    simp only [abs_le]
    exact ⟨⟨by linarith only [a.input.1,u.distance.1],
        by linarith only [a.input.2,u.scale.2,h.past,u.distance.1]⟩,
        by linarith only [a.left,u.scale.2,b.2,u.distance.1],
        by linarith only [g,u.distance.1]⟩

theorem past_point (q : Request j k u t z r)
        (a : HistoryNode j A) (b : HistoryNode k B) (c : Slow t j.b k.b A B) :
        History.range (frame j k t z).D y (flow A B t z y) := by
    let m := mixNode A B t z
    let v := speed A B t
    let w := frame j k t z
    have l := q.zones.pos
    have f := q.inside
    have h : 0 < m.w := blend_pos l f c.positive.1 c.positive.2
    have i := past_size q.zones.lhs a
    have d := past_size q.zones.rhs b
    have s : |m.x| ≤ 24*w.D := by
        refine (chord_abs l f i.1 d.1).trans_eq ?_
        unfold w
        rw [frame_D,Ribbon.cast_eq,Ribbon.cast_eq t j.D]
        ring
    have e : |m.v| ≤ 20*w.D := by
        refine (chord_abs l f i.2 d.2).trans_eq ?_
        unfold w
        rw [frame_D,Ribbon.cast_eq,Ribbon.cast_eq t j.D]
        ring
    have X : |v.x| ≤ 24*1 := by
        exact (rate_le l c.shift).trans (by norm_num)
    have V : |v.v| ≤ 3.42*1 := by
        apply rate_le l
        rw [abs_le]
        constructor <;> linarith only [(abs_le.mp c.speed).1,(abs_le.mp c.speed).2,
            (abs_le.mp q.zones.current).1,(abs_le.mp q.zones.current).2,l]
    have U : |v.w| ≤ 3.46*1*m.w := by
        have g := chord_mono l f (min_le_left A.w B.w) (min_le_right A.w B.w)
        rw [chord_const] at g
        have k : min A.w B.w ≤ m.w := g
        exact (rate_le l c.stretch).trans (by linarith only [k,h])
    have t : 8.4 ≤ w.D := (span q).dist
    have y₀ : 0 ≤ w.D+|y| := by linarith only [t,abs_nonneg y]
    exact (common_score (y := y) t zero_le_one h s e X V U).mono
        (by linarith only [t]) (by positivity) le_rfl (by norm_num)
        (by change _ ≤ 1800*(w.D+|y|); linarith only [y₀])

theorem past_range (q : Request j k u t z r) (a : Earlier j k t z y f) :
        History.range (frame j k t z).D y f := by
    refine cone_of_support fun m h => ?_
    simpa only [zero_mul,add_zero] using a 0 0 m le_rfl le_rfl (by
        intro A B i j l
        rw [zero_mul,zero_mul,add_zero]
        exact h _ (past_point q i j l))

/-! For short interpolation choose the endpoint with the smaller
survival. A long secant already sits at one of its endpoints.
Thus the endpoint density test pays no normalization penalty. -/

def sep (j : View) (A : Node) := -A.v-j.D

structure Shift (j k : View) (A V : Node) : Prop where
    step : |V.x-A.x| ≤ 0.02
    gap : |sep k V-sep j A| ≤ 0.004
    width : V.w ≤ 1.01*A.w

theorem same_shift (i : 0 < A.w) : Shift j j A A :=
    ⟨by norm_num,by norm_num,by linarith⟩

theorem short_shifts (q : Request j k u t z r) (h : t ≤ 0.01)
        (m : Slow t j.b k.b A B) :
        Shift j (frame j k t z) A (mixNode A B t z) ∧
        Shift k (frame j k t z) B (mixNode A B t z) := by
    have p := q.zones.pos
    have i := q.inside
    have d : |sep j A-sep k B| ≤ 0.004 := by
        unfold sep Triple.D
        rw [abs_le]
        constructor <;> linarith only [(abs_le.mp m.speed).1,(abs_le.mp m.speed).2,
            (abs_le.mp q.zones.prior).1,(abs_le.mp q.zones.prior).2,h]
    have g : sep (frame j k t z) (mixNode A B t z) = cast t (sep j A) (sep k B) z := by
        unfold sep
        rw [frame_D]
        simp only [mixNode,Ribbon.cast_eq]
        ring
    have a : |A.x-B.x| ≤ 0.02 := by linarith only [m.shift,h]
    have b := contraction (x := A.x) (y := B.x) p i
    have c := contraction (x := sep j A) (y := sep k B) p i
    have f := contraction (x := A.w) (y := B.w) p i
    have v := m.stretch.trans (mul_le_mul_of_nonneg_left h
        (le_min m.positive.1.le m.positive.2.le))
    exact ⟨⟨b.1.trans a,by rw [g]; exact c.1.trans d,by
        change cast t A.w B.w z ≤ _
        linarith only [(abs_le.mp (f.1.trans v)).2,min_le_left A.w B.w]⟩,
        ⟨b.2.trans a,by rw [g]; exact c.2.trans d,by
        change cast t A.w B.w z ≤ _
        linarith only [(abs_le.mp (f.2.trans v)).2,min_le_right A.w B.w]⟩⟩

def Selects (j k : View) (t z : ℝ) (l : Bool) :=
    let w := frame j k t z
    (w.S ≤ (if l then j.S else k.S)) ∧
        ∀ A B, Slow t j.b k.b A B →
        Shift (if l then j else k) w (if l then A else B) (mixNode A B t z)

theorem selection (q : Request j k u t z r) : ∃ l, Selects j k t z l := by
    have e : t ≤ 0.01 ∨ z = 0 ∨ z = t := by
        have h := q.test
        split at h
        · exact .inl h
        exact .inr h
    rcases e with h|h|h
    · rcases le_total k.S j.S with l|l
      · exact ⟨true,(chord_mono q.zones.pos q.inside le_rfl l).trans_eq (chord_const _ _ _),
            fun _ _ m => (short_shifts q h m).1⟩
      exact ⟨false,(chord_mono q.zones.pos q.inside l le_rfl).trans_eq (chord_const _ _ _),
          fun _ _ m => (short_shifts q h m).2⟩
    · refine ⟨false,?_⟩
      simp [Selects,frame,mixNode,Ribbon.cast_eq,h]
      exact fun _ _ m => same_shift m.positive.2
    refine ⟨true,?_⟩
    simp [Selects,frame,mixNode,Ribbon.cast_eq,h,q.zones.pos.ne']
    exact fun _ _ m => same_shift m.positive.1

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {j k : View} {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

open Occupied Panel

variable {i : Part} {s : Strip} {A V : Node} {w L H J M : ℝ}

namespace History

/-! Transfer the endpoint density test at offset 1.8 to offset 1.5
and propagate it by the six-unit support gap. -/

def transport (j : View) (y : ℝ) :=
    phi (y+j.D)/phi 1.8 * Real.exp (-6*(j.D+y+1.5))

def power (A : Node) (x : ℝ) := -(A.x^2/50)-((x-A.v)^2/2)

theorem intensity_exp (A : Node) (x : ℝ) :
        intensity A x = A.w*sourcePDF 0*phi 0*Real.exp (power A x) := by
    rw [intensity,sourcePDF_exp A.x,phi_exp (x-A.v),power,
        sub_eq_add_neg (-(A.x^2/50)),Real.exp_add]
    ring

theorem expense (a : HistoryNode j A) (b : Shift j k A V) (h : 0 ≤ k.D+y+1.5) :
        0.01+power V y ≤ power A j.pastRay-((y+k.D)^2/2)+1.8^2/2-6*(k.D+y+1.5) := by
    have d : 7 ≤ sep j A := by unfold sep Triple.D; linarith only [a.gap]
    have v : |A.x| ≤ 16*sep j A := by
        have u : j.S ≤ 16*sep j A := by unfold sep Triple.D; linarith only [a.size]
        exact abs_le.mpr ⟨by linarith only [a.input.1,d],a.input.2.trans u⟩
    have m : A.x^2-V.x^2 ≤ 2*(16*sep j A)*0.02 := by
        have t := mul_le_mul v b.step (abs_nonneg _) ((abs_nonneg _).trans v)
        rw [← abs_mul] at t
        linarith only [neg_le_abs (A.x*(V.x-A.x)),t,sq_nonneg (A.x-V.x)]
    obtain ⟨l,u⟩ := abs_le.mp b.gap
    have t : 6 ≤ sep k V := by linarith only [d,l]
    have n := mul_le_mul_of_nonneg_right t h
    have o := mul_le_mul_of_nonneg_left l (show 0 ≤ sep j A by linarith only [d])
    have r := sq_nonneg (sep k V-sep j A)
    unfold power View.pastRay
    unfold sep at m n r d o u
    linarith only [m,n,r,d,o,u]

theorem convert_price (j : View) (y : ℝ) :
        transport j y = Real.exp (-((y+j.D)^2/2)+1.8^2/2-6*(j.D+y+1.5)) := by
    rw [transport,phi_exp (y+j.D),phi_exp 1.8,mul_div_mul_left _ _ (phi_pos 0).ne',
        ← Real.exp_sub,← Real.exp_add]
    congr 1
    ring

theorem convert (a : HistoryNode j A) (g : 0 < A.w) (b : Shift j k A V)
        (h : 0 ≤ k.D+y+1.5) :
        intensity V y ≤ transport k y*intensity A j.pastRay := by
    rw [intensity_exp,intensity_exp,convert_price]
    have c := mul_pos (sourcePDF_pos 0) (phi_pos 0)
    have e : V.w ≤ Real.exp 0.01*A.w := b.width.trans
        (mul_le_mul_of_nonneg_right (by linarith only [Real.add_one_le_exp 0.01]) g.le)
    have o := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (expense a b h))
        (mul_pos g c).le
    rw [Real.exp_add,show power A j.pastRay-((y+k.D)^2/2)+1.8^2/2-6*(k.D+y+1.5) =
        (-((y+k.D)^2/2)+1.8^2/2-6*(k.D+y+1.5))+power A j.pastRay by ring,Real.exp_add] at o
    linarith only [o,mul_le_mul_of_nonneg_right e (mul_pos c (Real.exp_pos (power V y))).le]

theorem numerator (q : Request j k u t z r) (s : Earlier j k t z y g)
        (h : 0 ≤ (frame j k t z).D+y+1.5) :
        let w := frame j k t z
        g.mass ≤ transport w y*(survival w.S*phi 1.8) := by
    intro w
    have a : 0 ≤ transport w y := by rw [convert_price]; positivity
    obtain ⟨l,f,m⟩ := selection q
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
        (survival_mono f) (phi_pos _).le) a)
    cases l
    · have b := s 0 (transport w y) (1,0,0,0) le_rfl a (by
          intro A B _ p t
          simpa [Flux.dot,flow,Flux.mass,Flux.first,Flux.dm,Flux.dn,particle] using
              convert p t.positive.2 (m A B t) h)
      simpa [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] using b
    have b := s (transport w y) 0 (1,0,0,0) a le_rfl (by
        intro A B p _ t
        simpa [Flux.dot,flow,Flux.mass,Flux.first,Flux.dm,Flux.dn,particle] using
            convert p t.positive.1 (m A B t) h)
    simpa [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] using b

end History

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {j k : View} {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

open Occupied Panel

variable {i : Part} {s : Strip} {A V : Node} {w L H J M : ℝ}

/-! The two initial additions require no external tables.
The observation inequality is allowed to saturate at unit share. -/

theorem past_estimate (q : Request j k u t z r) (e : pastSupport j k t z y f g) :
        History.Estimate (frame j k t z).D y f g := by
    let w := frame j k t z
    have a : Base w y f := base q e.1
    refine ⟨a.pos,a.score,past_range q e.2,?_⟩
    rcases le_total 0 (w.D+y+1.5) with u|u
    · left
      refine (History.numerator q e.2 u).trans ?_
      have k := mul_le_mul_of_nonneg_left a.old (Real.exp_pos (-6*(w.D+y+1.5))).le
      change History.transport w y*(survival w.S*phi 1.8) ≤ History.odds w.D y*f.mass
      rw [History.transport,History.odds,Real.exp_add]
      rw [show phi (y+w.D)/phi 1.8*Real.exp (-6*(w.D+y+1.5))*(survival w.S*phi 1.8) =
          Real.exp (-6*(w.D+y+1.5))*(survival w.S*phi (y+w.D)) by
              have p := phi_pos 1.8
              field_simp]
      linarith only [k]
    right
    change 1 ≤ 1.01*Real.exp (-6*(w.D+y+1.5)+0.036*|y|)
    linarith only [u,abs_nonneg y,Real.add_one_le_exp (-6*(w.D+y+1.5)+0.036*|y|)]

theorem near : NearCells := by
    intro j k u t z r q o
    have h := span q
    refine ⟨front q o,History.full h.dist ⟨q.small.1,?_⟩
        (fun _ _ _ e => past_estimate q e) r o⟩
    linarith only [(passed q).2,h.second,h.dist]

end Charge

end Lateral.Distant

end

end Witsenhausen.Anchor
