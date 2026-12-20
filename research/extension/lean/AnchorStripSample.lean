import AnchorRemoteTotal
import AnchorChargeRegion
import AnchorFarFee

/-! Affine cut coordinates and the three widths. The two lower
Gaussian exponents hold throughout the chord, even for unequal cuts. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {j k : View} {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

def frame (j k : View) (t z : ℝ) : View :=
    let w x y := cast t x y z
    ⟨⟨w j.S k.S,w j.T k.T,w j.V k.V,w j.B k.B,w j.a k.a,
        w j.b k.b,w j.next k.next⟩,w j.W k.W⟩

structure Span (j : View) : Prop where
    start : 31.97 ≤ j.S
    level : 40.312 ≤ j.T
    past : 7.24 ≤ j.T-j.S
    now : 7.24 ≤ j.V-j.T
    last : 7.24 ≤ j.W-j.V
    dist : 8.4 ≤ j.D
    unit : 8.4 ≤ j.E
    short : j.D ≤ 0.30*j.S
    high : j.E ≤ 0.30*j.T
    left : j.T ≤ 15*j.D
    right : j.V ≤ 15*j.E
    back : j.T-j.S ≤ 1.24*j.D
    next : j.V-j.T ≤ 1.24*j.E
    outer : j.W-j.V ≤ 1.24*1.97*j.E
    bound : j.W ≤ 1.372*j.V
    first : j.D ≤ 1.586*j.E
    second : j.E ≤ 1.97*j.D
    decay : 13.9 ≤ exponent j.T j.V
    later : 13.9 ≤ exponent j.V j.W

theorem endpoint (p : Exact j) : Span j := by
    have a := p.zone.here
    have b := p.zone.next
    exact ⟨p.zone.start,p.zone.level,p.past,p.zone.length,p.after,
        a.distance.1,b.distance.1,a.distance.2,b.distance.2,a.scale.2,b.scale.2,
        a.step.2,b.step.2,p.width,p.span,
        by linarith only [a.offset.1,b.earlier.2,b.distance.1],
        by linarith only [a.offset.2,b.earlier.1,a.distance.1],p.zone.fall,p.decay⟩

theorem exponent_along (p : 0 < t) (e : z ∈ Icc 0 t)
        (i : 0 ≤ a) (l : a ≤ b) (m : 0 ≤ c) (n : c ≤ d)
        (h : 13.9 ≤ exponent a b) (k : 13.9 ≤ exponent c d) :
        13.9 ≤ exponent (cast t a c z) (cast t b d z) := by
    obtain ⟨r,s⟩ := cast_coeff p e
    have g : (b-a)*(d+c)+(d-c)*(b+a) ≥ 1390 := by
        have f := mul_le_mul (show 695 ≤ (b-a)*(b+a) by unfold exponent at h; linarith only [h])
            (show 695 ≤ (d-c)*(d+c) by unfold exponent at k; linarith only [k])
            (by norm_num) (mul_nonneg (sub_nonneg.mpr l) (by linarith))
        have o : 0 ≤ (b-a)*(d+c)+(d-c)*(b+a) :=
            add_nonneg (mul_nonneg (sub_nonneg.mpr l) (by linarith))
                (mul_nonneg (sub_nonneg.mpr n) (by linarith))
        have w : 1390^2 ≤ ((b-a)*(d+c)+(d-c)*(b+a))^2 := by
            linarith only [f,sq_nonneg ((b-a)*(d+c)-(d-c)*(b+a))]
        exact le_of_sq_le_sq w o
    have K := mul_le_mul_of_nonneg_left g (mul_nonneg r s)
    have A := mul_le_mul_of_nonneg_left h (sq_nonneg (z/t))
    have B := mul_le_mul_of_nonneg_left k (sq_nonneg (1-z/t))
    simp only [exponent,Ribbon.cast_eq] at A B ⊢
    linarith only [A,B,K]

theorem frame_D (j k : View) (t z : ℝ) :
        (frame j k t z).D = cast t j.D k.D z := by
    simp only [frame,Triple.D,Ribbon.cast_eq]
    ring

theorem frame_E (j k : View) (t z : ℝ) :
        (frame j k t z).E = cast t j.E k.E z := by
    simp only [frame,Triple.E,Ribbon.cast_eq]
    ring

theorem span (q : Request j k u t z r) : Span (frame j k t z) := by
    have a := endpoint q.zones.lhs
    have b := endpoint q.zones.rhs
    obtain ⟨p,w⟩ := cast_coeff q.zones.pos q.inside
    have K {x y X Y : ℝ} (l : x ≤ y) (o : X ≤ Y) :
            z/t*x+(1-z/t)*X ≤ z/t*y+(1-z/t)*Y :=
        add_le_add (mul_le_mul_of_nonneg_left l p) (mul_le_mul_of_nonneg_left o w)
    have i := exponent_along q.zones.pos q.inside (by linarith only [a.level] : 0 ≤ j.T)
        (by linarith only [a.now] : j.T ≤ j.V) (by linarith only [b.level] : 0 ≤ k.T)
        (by linarith only [b.now] : k.T ≤ k.V) a.decay b.decay
    have o := exponent_along q.zones.pos q.inside (by linarith only [a.level,a.now] : 0 ≤ j.V)
        (by linarith only [a.last] : j.V ≤ j.W) (by linarith only [b.level,b.now] : 0 ≤ k.V)
        (by linarith only [b.last] : k.V ≤ k.W) a.later b.later
    refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,i,o⟩
    all_goals simp only [frame,Triple.D,Triple.E,Ribbon.cast_eq]
    · linarith only [K a.start b.start]
    · linarith only [K a.level b.level]
    · linarith only [K a.past b.past]
    · linarith only [K a.now b.now]
    · linarith only [K a.last b.last]
    · have g := K a.dist b.dist
      simp only [Triple.D] at g
      linarith only [g]
    · have g := K a.unit b.unit
      simp only [Triple.E] at g
      linarith only [g]
    · have g := K a.short b.short
      simp only [Triple.D] at g
      linarith only [g]
    · have g := K a.high b.high
      simp only [Triple.E] at g
      linarith only [g]
    · have g := K a.left b.left
      simp only [Triple.D] at g
      linarith only [g]
    · have g := K a.right b.right
      simp only [Triple.E] at g
      linarith only [g]
    · have g := K a.back b.back
      simp only [Triple.D] at g
      linarith only [g]
    · have g := K a.next b.next
      simp only [Triple.E] at g
      linarith only [g]
    · have g := K a.outer b.outer
      simp only [Triple.E] at g
      linarith only [g]
    · have g := K a.bound b.bound
      linarith only [g]
    · have g := K a.first b.first
      simp only [Triple.D,Triple.E] at g
      linarith only [g]
    · have g := K a.second b.second
      simp only [Triple.D,Triple.E] at g
      linarith only [g]

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {j k : View} {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

open Occupied Panel

variable {i : Part} {s : Strip} {A V : Node} {w L H J M : ℝ}

/-! The pointwise affine velocities include the relative Jacobian.
Linear supporting planes keep the fractional first moment and all
four observation moments on the same strip. -/

def incoming : Part → ℝ
    | .previous => 1/24
    | .current => 1
    | .next => 24

def outgoing (i : Part) := 24*incoming i

structure Sample (i : Part) (s : Strip) (w : ℝ) (A V : Node) : Prop where
    unit : w ∈ Icc 0 1
    source : A.x = mix s.L s.R w
    signal : A.v ∈ Icc s.offset (s.offset+s.length*w/23)
    width : A.w = s.length
    position : |V.x| ≤ mix (incoming i) (outgoing i) w
    rate : |V.v| ≤ i.cap w
    change : |V.w| ≤ incoming i+outgoing i

theorem frame_strip (j k : View) (t z : ℝ) (i : Part) :
        (frame j k t z).strip i = (j.strip i).along (k.strip i) t z := by
    cases i
    · simp only [View.strip,Strip.along,frame,Triple.D,Ribbon.cast_eq]
      congr 1
      ring
    · simp [View.strip,Strip.along,frame,Ribbon.cast_eq]
    simp only [View.strip,Strip.along,frame,Triple.E,Ribbon.cast_eq]
    congr 1
    ring

theorem sample (q : Request j k u t z r) (e : w ∈ Icc (0:ℝ) 1)
        (p : (j.strip i).probe 0 a w x) (h : (k.strip i).probe 0 b w v)
        (k₀ : |x-v| ≤ i.cap w*t) :
        let U := (j.strip i).node w x
        let W := (k.strip i).node w v
        Sample i ((frame j k t z).strip i) w (mixNode U W t z) (speed U W t) := by
    intro U W
    have t₀ := q.zones.pos
    have l : |(j.strip i).L-(k.strip i).L| ≤ incoming i*t := by
        cases i
        · simpa [View.strip,incoming,div_eq_mul_inv,mul_comm] using q.zones.S
        · simpa [View.strip,incoming] using q.zones.T
        exact q.zones.V
    have g : |(j.strip i).R-(k.strip i).R| ≤ outgoing i*t := by
        cases i
        · norm_num [View.strip,outgoing,incoming]
          exact q.zones.T
        · simpa [View.strip,outgoing,incoming] using q.zones.V
        norm_num [View.strip,outgoing,incoming]
        exact q.zones.W
    rw [frame_strip]
    refine ⟨e,?_,?_,?_,?_,?_,?_⟩
    · simp only [mixNode,U,W,Strip.node,Strip.along,Ribbon.cast_eq,mix]
      ring
    · obtain ⟨f₁,f₂⟩ := cast_coeff t₀ q.inside
      simp only [mixNode,U,W,Strip.node,Strip.along,Ribbon.cast_eq,Strip.length,mem_Icc]
      constructor
      · exact add_le_add (mul_le_mul_of_nonneg_left p.1.1 f₁)
            (mul_le_mul_of_nonneg_left h.1.1 f₂)
      linarith only [mul_le_mul_of_nonneg_left p.1.2 f₁,mul_le_mul_of_nonneg_left h.1.2 f₂]
    · simp only [mixNode,U,W,Strip.node,Strip.along,Ribbon.cast_eq,Strip.length]
      ring
    · simp only [speed,U,W,Strip.node,Delta,abs_div,abs_of_pos t₀,div_le_iff₀ t₀]
      rw [mix_alt,mix_alt (k.strip i).L,add_sub_add_comm,← mul_sub,← mul_sub]
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul,abs_mul,abs_of_nonneg (sub_nonneg.mpr e.2),abs_of_nonneg e.1]
      rw [mix_alt,add_mul,mul_assoc,mul_assoc]
      exact add_le_add (mul_le_mul_of_nonneg_left l (sub_nonneg.mpr e.2))
          (mul_le_mul_of_nonneg_left g e.1)
    · simpa only [speed,U,W,Strip.node,Delta,abs_div,abs_of_pos t₀,div_le_iff₀ t₀] using k₀
    simp only [speed,U,W,Strip.node,Delta,abs_div,abs_of_pos t₀,div_le_iff₀ t₀]
    rw [sub_sub_sub_comm,add_mul,add_comm]
    exact (abs_sub _ _).trans (add_le_add g l)

def Pack (i : Part) (s : Strip) (y : ℝ) (f : Flux) :=
    ∃ M : ℝ, (0 < s.decay y → s.decay y*M ≤ f.mass) ∧
        ∀ (k : Flux) (c : ℝ) (F : ℝ → ℝ), Integrable F Shape.uniform →
        (∀ w A V, Sample i s w A V →
            let P := particle A V y
            k.dot P+c*(w*P.mass) ≤ F w) → k.dot f+c*M ≤ ∫ w, F w ∂Shape.uniform

theorem pack (q : Request j k u t z r) (h : Near j k t z y i f) :
        Pack i ((frame j k t z).strip i) y f := by
    obtain ⟨M,l,h⟩ := h
    obtain ⟨a,b,m⟩ := h 0 (by norm_num)
    refine ⟨M,?_,?_⟩
    · rw [frame_strip]
      exact l q.zones.pos q.inside
    intro k₀ c F i₀ e
    refine (m k₀ c).bound i₀ ?_
    filter_upwards [Shape.uniform_ae] with w f₀
    rintro _ ⟨x,v,p,h₀,o,rfl⟩
    exact e w _ _ (sample q (Ioo_subset_Icc_self f₀) p h₀ o)

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {j k : View} {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

open Occupied Panel

variable {i : Part} {s : Strip} {A V : Node} {w L H J M : ℝ}

variable {C R B : ℝ}

/-! Recover the conditional velocity inequalities from linear tests.
A single additional coefficient prices correlation with the coordinate
on the moving strip, including in the centered first derivative. -/

structure Box (L H C J : ℝ) (f : Flux) : Prop where
    pos : 0 ≤ f.mass
    low : L*f.mass ≤ f.first
    high : f.first ≤ H*f.mass
    mass : |f.dm| ≤ J*f.mass
    center : ∀ h R : ℝ, h-R ≤ L → H ≤ h+R → 0 ≤ R →
        |f.dn-h*f.dm| ≤ (C+R*J)*f.mass

theorem Pack.test (p : Pack i s y f) (m : Flux) (a : 0 ≤ B) (b : B = 0 ∨ 0 < s.decay y)
        (h : ∀ w A V, Sample i s w A V →
            m.dot (particle A V y) ≤ B*(s.decay y*w-1)*(particle A V y).mass) :
        m.dot f ≤ 0 := by
    obtain ⟨M,u,d⟩ := p
    have q : B*(s.decay y*M-f.mass) ≤ 0 := by
        rcases b with b|b
        · simp [b]
        exact mul_nonpos_of_nonneg_of_nonpos a (sub_nonpos.mpr (u b))
    have k := d (m.mass+B,m.first,m.dm,m.dn) (-(B*s.decay y)) (fun _ => 0)
        (integrable_zero _ _ _) (by
            intro w A V e
            have j := h w A V e
            simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] at j ⊢
            linarith only [j])
    rw [integral_zero] at k
    simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] at k q ⊢
    linarith only [k,q]

theorem signed {x y : ℝ} (h : ∀ d : ℝ, |d| = 1 → d*x ≤ y) : |x| ≤ y := by
    have k := h (-1) (by norm_num)
    rw [neg_one_mul] at k
    exact abs_le.mpr ⟨neg_le.mp k,by simpa using h 1 abs_one⟩

theorem Pack.box (p : Pack i s y f) (a : 0 ≤ B) (b : B = 0 ∨ 0 < s.decay y)
        (h : ∀ w A V, Sample i s w A V → 0 < A.w ∧ A.v ∈ Icc L H ∧
            |V.v| ≤ C ∧ |score A V y| ≤ J+B*(s.decay y*w-1)) :
        Box L H C J f := by
    have k (m : Flux) (c : ∀ w A V, Sample i s w A V → m.dot (particle A V y) ≤ 0) :
            m.dot f ≤ 0 :=
        p.test m le_rfl (.inl rfl) (by simpa only [zero_mul] using c)
    refine ⟨?_,?_,?_,?_,?_⟩
    · have g := k (-1,0,0,0) (by
          intro w A V e
          simpa [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] using
              (particle_pos (V := V) (h w A V e).1 y).le)
      simpa [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] using g
    · have g := k (L,-1,0,0) (by
          intro w A V e
          obtain ⟨s₀,r₀,_⟩ := h w A V e
          have d : 0 ≤ intensity A y := (particle_pos (V := V) s₀ y).le
          simpa [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn,particle,← sub_eq_add_neg] using
              sub_nonpos.mpr (mul_le_mul_of_nonneg_right r₀.1 d))
      simpa [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn,← sub_eq_add_neg] using g
    · have g := k (-H,1,0,0) (by
          intro w A V e
          obtain ⟨s₀,r₀,_⟩ := h w A V e
          have d : 0 ≤ intensity A y := (particle_pos (V := V) s₀ y).le
          simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn,particle]
          linarith only [mul_le_mul_of_nonneg_right r₀.2 d])
      simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] at g ⊢
      linarith only [g]
    · refine signed fun l o => ?_
      have g := p.test (-J,0,l,0) a b (by
          intro w A V e
          obtain ⟨s₀,_,_,r₀⟩ := h w A V e
          have d : 0 ≤ intensity A y := (particle_pos (V := V) s₀ y).le
          have u := le_abs_self (l*score A V y)
          rw [abs_mul,o,one_mul] at u
          simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn,particle,relative s₀]
          linarith only [mul_le_mul_of_nonneg_right (u.trans r₀) d])
      simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] at g ⊢
      linarith only [g]
    intro x R X Y K
    refine signed fun l o => ?_
    have m : R*B = 0 ∨ 0 < s.decay y := b.imp_left fun v => mul_eq_zero_of_right _ v
    have g := p.test (-(C+R*J),0,-(l*x),l) (mul_nonneg K a) m (by
        intro w A V e
        obtain ⟨s₀,r₀,v₀,j₀⟩ := h w A V e
        have d : 0 ≤ intensity A y := (particle_pos (V := V) s₀ y).le
        have m₀ : |A.v-x| ≤ R := abs_le.mpr
            ⟨by linarith only [X,r₀.1],by linarith only [Y,r₀.2]⟩
        have u := le_abs_self (l*(V.v+(A.v-x)*score A V y))
        rw [abs_mul,o,one_mul] at u
        have v := u.trans ((abs_add_le _ _).trans (add_le_add v₀
            ((abs_mul _ _).trans_le (mul_le_mul m₀ j₀ (abs_nonneg _) K))))
        simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn,particle,relative s₀]
        linarith only [mul_le_mul_of_nonneg_right v d])
    simp only [Flux.dot,Flux.mass,Flux.first,Flux.dm,Flux.dn] at g ⊢
    linarith only [g]

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {j k : View} {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

open Occupied Panel

variable {i : Part} {s : Strip} {A V : Node} {w L H J M : ℝ}

/-! Absolute score estimates before taking a conditional mean.
The source term uses the actual fraction traversed by each particle. -/

theorem Sample.height (e : Sample i s w A V) (p : 7.24 ≤ s.length) :
        0 < A.w ∧ A.x ∈ Icc s.L s.R ∧ A.v ∈ Icc s.offset (s.offset+s.length/23) := by
    have a : 0 < s.length := by linarith
    refine ⟨e.width.symm ▸ a,?_,e.signal.1,?_⟩
    · rw [e.source]
      exact mix_mem (sub_nonneg.mp a.le) e.unit
    linarith only [e.signal.2,mul_le_of_le_one_right a.le e.unit.2]

theorem score_le {X Z U W : ℝ} (j : 0 < A.w) (d : |V.w| ≤ X*A.w) (h : A.x ∈ Icc 0 U)
        (m : |V.x| ≤ Z) (p : |y-A.v| ≤ W) (k : |V.v| ≤ L) :
        |score A V y| ≤ X+U/25*Z+W*L := by
    have a := (h.1.trans h.2 : 0 ≤ U)
    have f := (abs_nonneg _).trans p
    refine (abs_add_le _ _).trans (add_le_add ((abs_sub _ _).trans (add_le_add ?_ ?_)) ?_)
    · rwa [abs_div,abs_of_pos j,div_le_iff₀ j]
    · rw [abs_mul,abs_div,abs_of_nonneg h.1,abs_of_pos (by norm_num : (0:ℝ) < 25)]
      exact mul_le_mul (by linarith only [h.2]) m (abs_nonneg _) (by positivity)
    rw [abs_mul]
    exact mul_le_mul p k (abs_nonneg _) f

theorem Sample.previous (h : Span j) (e : Sample .previous (j.strip .previous) w A V) :
        0 < A.w ∧ A.v ∈ Icc (-j.D) 0 ∧ |V.v| ≤ 1.192 ∧
        ∀ Y, |y-A.v| ≤ Y → |score A V y| ≤ 0.144+0.60*j.E+Y*1.192 := by
    obtain ⟨p,m,g⟩ := e.height h.past
    have u := e.width
    have c := e.position
    have o := e.change
    simp only [Strip.length,View.strip,mem_Icc,outgoing,incoming,mix] at m g u c o
    refine ⟨p,⟨g.1,by linarith only [h.back,h.dist,g.2]⟩,e.rate,fun Y t => ?_⟩
    have l : |V.w| ≤ 0.144*A.w := by linarith only [h.past,u,o]
    have a : A.x ∈ Icc 0 (15*j.E) :=
        ⟨by linarith only [h.start,m.1],by linarith only [h.right,h.now,m.2]⟩
    have b : |V.x| ≤ 1 := by linarith only [c,e.unit.2]
    exact (score_le p l a b t (show |V.v| ≤ 1.192 from e.rate)).trans_eq (by ring)

theorem Sample.current (h : Span j) (e : Sample .current (j.strip .current) w A V) :
        0 < A.w ∧ A.v ∈ Icc 0 (0.054*j.E) ∧ |V.v| ≤ 1.42 ∧
        ∀ Y, |y-A.v| ≤ Y → |score A V y| ≤ 3.46+0.6*j.E+1.372*j.T*w+Y*1.42 := by
    obtain ⟨p,m,g⟩ := e.height h.now
    have u := e.width
    have c := e.position
    have o := e.change
    simp only [Strip.length,View.strip,mem_Icc,outgoing,incoming,mix] at m g u c o
    refine ⟨p,⟨g.1,by linarith only [h.next,h.unit,g.2]⟩,e.rate,fun Y t => ?_⟩
    have l : |V.w| ≤ 3.46*A.w := by linarith only [h.now,u,o]
    have a : A.x ∈ Icc 0 j.V := ⟨by linarith only [h.level,m.1],m.2⟩
    have i : j.V ≤ 1.372*j.T := by linarith only [h.high,h.next]
    have k := score_le p l a c t (show |V.v| ≤ 1.42 from e.rate)
    linarith only [k,h.right,mul_le_mul_of_nonneg_right i e.unit.1,
        mul_nonneg (show 0 ≤ j.T by linarith only [h.level]) e.unit.1]

theorem Sample.next (h : Span j) (e : Sample .next (j.strip .next) w A V) :
        0 < A.w ∧ A.v ∈ Icc j.E (1.107*j.E) ∧ |V.v| ≤ 59 ∧
        ∀ Y, |y-A.v| ≤ Y → |score A V y| ≤
            83+1.372*j.V/25*(24+552*w)+Y*(32.68+600*w/23) := by
    obtain ⟨p,m,g⟩ := e.height h.last
    have u := e.width
    have c := e.position
    have o := e.change
    have r := e.rate
    simp only [Strip.length,View.strip,mem_Icc,outgoing,incoming,mix,Part.cap] at m g u c o r
    refine ⟨p,⟨g.1,by linarith only [h.outer,h.unit,g.2]⟩,by linarith only [e.unit.2,r],
        fun Y t => ?_⟩
    have l : |V.w| ≤ 83*A.w := by linarith only [h.last,u,o]
    have a : A.x ∈ Icc 0 (1.372*j.V) :=
        ⟨by linarith only [h.level,h.now,m.1],m.2.trans h.bound⟩
    exact (score_le p l a c t r).trans_eq (by ring)

/-! Posterior score bounds between the two outgoing signals.
The next strip pays the two coordinate-dependent charges together. -/

theorem old_inner (h : Span j) (e : y ∈ Icc 0 j.E)
        (p : Pack .previous (j.strip .previous) y f) :
        Box (-j.D) 0 1.192 (3.7*j.E) f := by
    refine p.box (B := 0) le_rfl (.inl rfl) ?_
    intro w A V k
    obtain ⟨a,b,c,d⟩ := k.previous (y := y) h
    refine ⟨a,b,c,?_⟩
    have i : |y-A.v| ≤ 2.586*j.E := abs_le.mpr
        ⟨by linarith only [e.1,b.2,h.unit],by linarith only [e.2,b.1,h.first]⟩
    linarith only [d _ i,h.unit]

theorem now_inner (h : Span j) (e : y ∈ Icc 0 j.E)
        (p : Pack .current (j.strip .current) y f) :
        Box 0 (0.054*j.E) 1.42 (3.7*j.E) f := by
    have a : 0 < j.T := by linarith only [h.level]
    have b : 1.372*j.T ≤ 7.1*(j.strip .current).decay y := by
        simp only [View.strip,Strip.decay,Strip.length,sub_zero,max_eq_left e.1]
        have c : 0.0269*j.T ≤ j.T/25-y/23 := by linarith only [e.2,h.high,a]
        linarith only [a,mul_le_mul c h.now (by norm_num)
            ((show 0 ≤ 0.0269*j.T by positivity).trans c)]
    refine p.box (B := 7.1) (by norm_num) (.inr (by linarith only [b,a])) ?_
    intro w A V k
    obtain ⟨a₀,b₀,c₀,d⟩ := k.current (y := y) h
    refine ⟨a₀,b₀,c₀,?_⟩
    have i : |y-A.v| ≤ 1.054*j.E := abs_le.mpr
        ⟨by linarith only [e.1,b₀.2,h.unit],by linarith only [e.2,b₀.1,h.unit]⟩
    linarith only [d _ i,h.unit,mul_le_mul_of_nonneg_right b k.unit.1]

theorem next_left (h : Span j) (e : y ≤ j.E) (a : j.E ≤ L) (b : -y ≤ L-j.E)
        (p : Pack .next (j.strip .next) y f) :
        Box j.E (1.107*j.E) 59 (86*L) f := by
    have u := h.unit.trans a
    have c : 47.552 ≤ j.V := by linarith only [h.level,h.now]
    have k : 0.2896*j.V ≤ (j.strip .next).decay y := by
        simp only [View.strip,Strip.decay,Strip.length,max_eq_right (sub_nonpos.mpr e),zero_div,
            sub_zero]
        linarith only [mul_le_mul_of_nonneg_left h.last (show 0 ≤ j.V by linarith only [c])]
    have d : 1.372*j.V/25*552+1.107*L*600/23 ≤ 16*L*(j.strip .next).decay y := by
        have m : 0 ≤ L := by linarith only [u]
        have n : 0 ≤ j.V := by linarith only [c]
        linarith only [mul_le_mul_of_nonneg_left k m,mul_le_mul_of_nonneg_right u n,
            mul_le_mul_of_nonneg_left c m,m]
    refine p.box (B := 16*L) (by linarith only [u]) (.inr (by linarith only [k,c])) ?_
    intro w A V k₀
    obtain ⟨a₀,b₀,c₀,g⟩ := k₀.next (y := y) h
    refine ⟨a₀,b₀,c₀,?_⟩
    have i : |y-A.v| ≤ 1.107*L := abs_le.mpr
        ⟨by linarith only [b,b₀.2,a],by linarith only [e,b₀.1,u]⟩
    linarith only [g _ i,h.right,a,u,mul_le_mul_of_nonneg_right d k₀.unit.1]

/-! Uniform scores on both unbounded rays. Once the rightward shift
exceeds 0.575 V, pay for the full endpoint speed from that shift. -/

theorem old_all (h : Span j) (p : Pack .previous (j.strip .previous) y f) :
        Box (-j.D) 0 1.192 (123*(j.E+|y|)) f := by
    refine p.box (B := 0) le_rfl (.inl rfl) ?_
    intro w A V k
    obtain ⟨a,b,c,d⟩ := k.previous (y := y) h
    refine ⟨a,b,c,?_⟩
    have i : |y-A.v| ≤ |y|+j.D := (abs_sub _ _).trans
        (add_le_add le_rfl (abs_le.mpr ⟨b.1,by linarith only [b.2,h.dist]⟩))
    linarith only [d _ i,h.first,h.unit,abs_nonneg y]

theorem now_all (h : Span j) (p : Pack .current (j.strip .current) y f) :
        Box 0 (0.054*j.E) 1.42 (123*(j.E+|y|)) f := by
    refine p.box (B := 0) le_rfl (.inl rfl) ?_
    intro w A V k
    obtain ⟨a,b,c,d⟩ := k.current (y := y) h
    refine ⟨a,b,c,?_⟩
    have i : |y-A.v| ≤ |y|+0.054*j.E :=
        (abs_sub _ _).trans (add_le_add le_rfl ((abs_of_nonneg b.1).trans_le b.2))
    linarith only [d _ i,h.unit,h.right,h.now,abs_nonneg y,
        mul_le_of_le_one_right (show 0 ≤ j.T by linarith only [h.level]) k.unit.2]

theorem next_right (h : Span j) (e : j.E ≤ y)
        (p : Pack .next (j.strip .next) y f) :
        Box j.E (1.107*j.E) 59 (123*(j.E+|y|)) f := by
    have d : 0 < j.E := by linarith only [h.unit]
    have m : 0 ≤ j.V := by linarith only [h.level,h.now]
    rw [abs_of_pos (d.trans_le e)]
    rcases le_total (y-j.E) (0.575*j.V) with i|i
    · have k : 0.1086*j.V ≤ (j.strip .next).decay y := by
          simp only [View.strip,Strip.decay,Strip.length,max_eq_left (sub_nonneg.mpr e)]
          have c : 0.015*j.V ≤ j.V/25-(y-j.E)/23 := by linarith only [i]
          linarith only [mul_le_mul c h.last (by norm_num)
              ((show 0 ≤ 0.015*j.V by positivity).trans c)]
      have g : 1.372*j.V/25*552 ≤ 37*j.E*(j.strip .next).decay y := by
          linarith only [mul_le_mul_of_nonneg_left k d.le,
              mul_le_mul_of_nonneg_right h.unit m,m]
      refine p.box (B := 37*j.E) (by positivity)
          (.inr (by linarith only [k,h.level,h.now])) ?_
      intro w A V k₀
      obtain ⟨a,b,c,o⟩ := k₀.next (y := y) h
      refine ⟨a,b,c,?_⟩
      have f : |y-A.v| ≤ 1.107*(j.E+y) := abs_le.mpr
          ⟨by linarith only [b.2,e,d],by linarith only [b.1,e,d]⟩
      have r := mul_le_mul_of_nonneg_left k₀.unit.2 (show 0 ≤ j.E+y by linarith only [d,e])
      linarith only [o _ f,h.right,h.unit,e,r,mul_le_mul_of_nonneg_right g k₀.unit.1]
    refine p.box (B := 0) le_rfl (.inl rfl) ?_
    intro w A V k
    obtain ⟨a,b,c,o⟩ := k.next (y := y) h
    refine ⟨a,b,c,?_⟩
    have f : |y-A.v| ≤ y-j.E+0.107*j.E := abs_le.mpr
        ⟨by linarith only [b.2,e],by linarith only [b.1,d]⟩
    have r := mul_le_mul_of_nonneg_left k.unit.2 ((abs_nonneg _).trans f)
    linarith only [o _ f,h.unit,e,r,i,mul_le_mul_of_nonneg_left k.unit.2 m]

theorem next_all (h : Span j) (p : Pack .next (j.strip .next) y f) :
        Box j.E (1.107*j.E) 59 (123*(j.E+|y|)) f := by
    rcases le_total j.E y with a|a
    · exact next_right h a p
    have k := next_left h a (le_add_of_nonneg_right (abs_nonneg y) : j.E ≤ j.E+|y|)
        (by linarith only [neg_le_abs y]) p
    have e : 86*(j.E+|y|) ≤ 123*(j.E+|y|) := by linarith only [abs_nonneg y,h.unit]
    refine ⟨k.pos,k.low,k.high,k.mass.trans (mul_le_mul_of_nonneg_right e k.pos),?_⟩
    exact fun h R X Y U => (k.center h R X Y U).trans
        (mul_le_mul_of_nonneg_right (add_le_add le_rfl (mul_le_mul_of_nonneg_left e U)) k.pos)

end Charge

end Lateral.Distant

end

end Witsenhausen.Anchor
