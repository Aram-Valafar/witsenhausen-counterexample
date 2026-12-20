import AnchorPriceCurve

/-! Displacement of the test signal at a fixed observation. The mixed
derivative uses both the test displacement and the path velocity. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Ribbon

open Triple Weight

namespace Nearby

variable {D c R C u v x z t : ℝ} {m n : ℝ → Profile}
variable {i : Bool} {A B V : Pairing}

def slopeQ (D : ℝ) (m : Profile) := 2*D⁻¹*ell D m

def mixedQ (D R : ℝ) (m n : Profile) :=
    2*dinv D R*ell D m+2*D⁻¹*ellRate D R m n

def slopeJ (D c u x : ℝ) (m : Profile) :=
    priceQ D u m+(c+u+x)*slopeQ D m

def mixedJ (D c R C u x : ℝ) (m n : Profile) :=
    rateQ D R u m n+(C*slopeQ D m+(c+u+x)*mixedQ D R m n)

def slope (D c u x : ℝ) (m : Profile) :=
    factor c u x*(slopeJ D c u x m-x*priceJ D c u x m)

def mixed (D c R C u x : ℝ) (m n : Profile) :=
    factorRate c C u x*(slopeJ D c u x m-x*priceJ D c u x m) +
        factor c u x*(mixedJ D c R C u x m n-x*rateJ D c R C u x m n)

theorem prices (D c R C u x : ℝ) (m n : Profile) :
        HasDerivAt (fun v => (packet D c v x m).p) (slope D c u x m) u ∧
        HasDerivAt (fun v => (packetRate D c R C v x m n).p) (mixed D c R C u x m n) u := by
    have a := hasDerivAt_id' u
    have b := (a.const_add c).add_const x
    have k := ((((a.const_add c).neg).mul_const x).exp).const_mul (phi 0)⁻¹
    have q : HasDerivAt (fun v => priceQ D v m) (slopeQ D m) u := by
        have r := ((((a.sub_const m.m).mul_const D⁻¹).const_mul 2).mul_const (ell D m))
        simpa only [priceQ,slopeQ,slide,one_mul] using r.const_add ((ell D m)^2)
    have r : HasDerivAt (fun v => rateQ D R v m n) (mixedQ D R m n) u := by
        have w := (((a.sub_const m.m).mul_const (dinv D R)).const_add (-n.m*D⁻¹))
        have y := ((w.const_mul 2).mul_const (ell D m)).add
            ((((a.sub_const m.m).mul_const D⁻¹).const_mul 2).mul_const (ellRate D R m n))
        simpa only [rateQ,mixedQ,slideRate,slide,one_mul] using
            y.const_add (2*ell D m*ellRate D R m n)
    have j : HasDerivAt (fun v => priceJ D c v x m) (slopeJ D c u x m) u := by
        simpa only [priceJ,slopeJ,one_mul] using ((b.mul q).sub_const (2*D⁻¹*ell D m))
    have h : HasDerivAt (fun v => rateJ D c R C v x m n) (mixedJ D c R C u x m n) u := by
        simpa only [rateJ,mixedJ,one_mul,add_left_comm,add_assoc] using
            (((q.const_mul C).add (b.mul r)).sub_const (mixedQ D R m n))
    constructor
    · convert k.mul j using 1
      simp only [slope,factor,Pi.neg_apply]
      ring
    convert ((k.mul_const (-C*x)).mul j).add (k.mul h) using 1
    · funext v
      simp only [packetRate,factorRate,factor,Pi.neg_apply,Pi.add_apply,Pi.mul_apply]
      ring
    simp only [mixed,factorRate,factor,Pi.neg_apply]
    ring

/-! Uniform Gaussian domination along the entire signal segment, including
the derivative of the price velocity with respect to displacement. -/

structure Base (m : ℝ → Profile) : Prop where
    first : Moderate (fun x => (m x).m)
    second : Moderate (fun x => (m x).n)
    chance : Moderate (fun x => Ribbon.chance (m x))

structure Speed (n : ℝ → Profile) : Prop where
    first : Moderate (fun x => (n x).m)
    second : Moderate (fun x => (n x).n)
    odds : Moderate (fun x => (n x).odds)

theorem from_ray (h : Ray i A B t) (e : z ∈ Icc 0 t) :
        Base (sample (A.slide B t z)) ∧ Speed (sampleRate (A.slide B t z) (A.step B t)) := by
    obtain ⟨a,b⟩ := h.means profileCells
    exact ⟨⟨a.val.moderate e,b.val.moderate e,(h.chance profileCells).val.moderate e⟩,
        ⟨a.rate.moderate e,b.rate.moderate e,(h.rate_guard profileCells).moderate e⟩⟩

theorem motion (a : Base m) (b : Speed n) (D c R C u : ℝ) :
        Column u (fun v x => (packet D c v x (m x)).p)
            (fun v x => slope D c v x (m x)) ∧
        Column u (fun v x => (packetRate D c R C v x (m x) (n x)).p)
            (fun v x => mixed D c R C v x (m x) (n x)) := by
    have X := Guard.function u moderate_id
    have d := Guard.const u D⁻¹
    have r := Guard.const u (dinv D R)
    have H := Guard.function u a.chance
    have k := Guard.function u a.first
    have j := Guard.function u a.second
    have dk := Guard.function u b.first
    have dj := Guard.function u b.second
    have v := Guard.factor (t := u) (show ContinuousOn (fun v => v) (Icc 0 u) from
        continuousOn_id)
    have w := Guard.factor (t := u) (show ContinuousOn (fun v => c+v) (Icc 0 u) by fun_prop)
    have y := w.add X
    have e := (Guard.const u (phi 0)⁻¹).mul (Guard.tilt
        (show ContinuousOn (fun v => -(c+v)) (Icc 0 u) by fun_prop))
    have de : Guard u (fun v x => factorRate c C v x) :=
        (Guard.const u _).mul ((Guard.tilt (show ContinuousOn (fun v => -(c+v))
            (Icc 0 u) by fun_prop)).mul ((Guard.const u _).mul X))
    have one := Guard.const u 1
    have two := Guard.const u 2
    have g := one.add ((k.sub j).mul d)
    have dg := ((dk.sub dj).mul d).add ((k.sub j).mul r)
    have l : Guard u (fun _ x => ell D (m x)) := g.mul H
    have dl : Guard u (fun _ x => ellRate D R (m x) (n x)) :=
        (dg.mul H).add (g.mul ((H.mul (one.sub H)).mul (Guard.function _ b.odds)))
    have s := (v.sub k).mul d
    have ds := (dk.neg.mul d).add ((v.sub k).mul r)
    have q : Guard u (fun v x => priceQ D v (m x)) := l.sq.add ((two.mul s).mul l)
    have dq : Guard u (fun v x => rateQ D R v (m x) (n x)) :=
        ((two.mul l).mul dl).add (((two.mul ds).mul l).add ((two.mul s).mul dl))
    have qv := (two.mul d).mul l
    have qd := ((two.mul r).mul l).add ((two.mul d).mul dl)
    have J := (y.mul q).sub qv
    have dJ := (((Guard.const u C).mul q).add (y.mul dq)).sub qd
    have U := (q.add (y.mul qv)).sub (X.mul J)
    have dU := (dq.add (((Guard.const u C).mul qv).add (y.mul qd))).sub (X.mul dJ)
    exact ⟨⟨e.mul J,e.mul U,fun v _ x => (prices D c R C v x (m x) (n x)).1⟩,
        ⟨(de.mul J).add (e.mul dJ),(de.mul U).add (e.mul dU),
            fun v _ x => (prices D c R C v x (m x) (n x)).2⟩⟩

/-! Normalize the profile velocity, then separate the crossing, logarithmic
spacing and profile directions at a fixed noisy observation. -/

inductive Axis where
    | crossing
    | spacing
    | shape

def Axis.gap (D : ℝ) : Axis → ℝ
    | .spacing => D
    | _ => 0

def Axis.shift : Axis → ℝ
    | .crossing => 1
    | _ => 0

def Axis.step (D x : ℝ) (q : Profile) : Axis → Profile
    | .crossing => ⟨0,0,0⟩
    | .spacing => ⟨0,0,D*x⟩
    | .shape => q

def tangent (D R C x : ℝ) (q : Profile) : Profile :=
    ⟨q.m/budget D C,q.n/budget D C,(q.odds-R*x)/budget D C⟩

def tube (D x : ℝ) := if -38 ≤ D*x then 1+3*|x|/D else (1+|D*x|)^2

structure Site (D x : ℝ) (p q : Profile) : Prop where
    means : Means D x p.m p.n
    odds : oddsCap (D*x) p.odds
    step : |q.m|+|q.n| ≤ tube D x
    change : |q.odds| ≤ tube D x*|x|

theorem budget_pos (d : 0 < D) (C : ℝ) : 0 < budget D C := by
    unfold budget
    positivity

theorem site {p q : Profile} (d : 0 < D) (a : ProfilePoint D C R x p q) :
        Site D x p (tangent D R C x q) := by
    have w := budget_pos d C
    refine ⟨a.means,a.angle,?_,?_⟩
    · simp only [tangent,abs_div,abs_of_pos w,← add_div,div_le_iff₀ w]
      exact a.velocity.trans_eq (mul_comm _ _)
    simp only [tangent,abs_div,abs_of_pos w,div_le_iff₀ w]
    exact a.log.trans_eq (show budget D C*tube D x*|x| = _ by ring)

theorem Speed.direction (k : Speed n) (D R C : ℝ) (a : Axis) :
        Speed (fun x => a.step D x (tangent D R C x (n x))) := by
    cases a
    · exact ⟨moderate_const _,moderate_const _,moderate_const _⟩
    · exact ⟨moderate_const _,moderate_const _,(moderate_const _).mul moderate_id⟩
    exact ⟨k.first.div_const _,k.second.div_const _,
        (k.odds.sub ((moderate_const _).mul moderate_id)).div_const _⟩

def readings (D c u x : ℝ) (p : Profile) : Packet :=
    ⟨(packet D c 0 x p).q,(packet D c 0 x p).j,slope D c u x p⟩

def velocity (D c R C u x : ℝ) (p q : Profile) : Packet :=
    ⟨(packetRate D c R C 0 x p q).q,(packetRate D c R C 0 x p q).j,
        mixed D c R C u x p q⟩

def partials (D c u x : ℝ) (p q : Profile) (a : Axis) :=
    velocity D c (a.gap D) a.shift u x p (a.step D x q)

def sumAt (D R C : ℝ) (s : Axis → ℝ) :=
    C*s .crossing+R/D*s .spacing+budget D C*s .shape

def combine (D R C : ℝ) (s : Axis → Packet) : Packet :=
    ⟨sumAt D R C (fun a => (s a).q),sumAt D R C (fun a => (s a).j),
        sumAt D R C (fun a => (s a).p)⟩

/-! The signed first variation is linear in the three directions, including
the derivative of the reciprocal distance and the displacement slope. -/

def Assembles (D R C : ℝ) (f : Axis → ℝ) (v : ℝ) := v = sumAt D R C f

namespace Assembles

variable {f g : Axis → ℝ}

theorem add (a : Assembles D R C f u) (b : Assembles D R C g v) :
        Assembles D R C (fun i => f i+g i) (u+v) := by
    unfold Assembles sumAt at *
    rw [a,b]
    ring

theorem scale (a : Assembles D R C f u) (x : ℝ) :
        Assembles D R C (fun i => x*f i) (x*u) := by
    unfold Assembles sumAt at *
    rw [a]
    ring

theorem mul (a : Assembles D R C f u) (x : ℝ) :
        Assembles D R C (fun i => f i*x) (u*x) := by
    simpa only [mul_comm x] using a.scale x

theorem div (a : Assembles D R C f u) (x : ℝ) :
        Assembles D R C (fun i => f i/x) (u/x) := by
    simpa only [div_eq_mul_inv] using a.mul x⁻¹

theorem neg (a : Assembles D R C f u) : Assembles D R C (fun i => -f i) (-u) := by
    simpa only [neg_one_mul] using a.scale (-1)

theorem sub (a : Assembles D R C f u) (b : Assembles D R C g v) :
        Assembles D R C (fun i => f i-g i) (u-v) := by
    simpa only [sub_eq_add_neg] using a.add b.neg

end Assembles

theorem split (d : 0 < D) (c R C u x : ℝ) (p q : Profile) :
        velocity D c R C u x p q =
            combine D R C (partials D c u x p (tangent D R C x q)) := by
    let n := tangent D R C x q
    have k := (budget_pos d C).ne'
    have r : Assembles D R C (fun a => a.gap D) R := by
        simp [Assembles,sumAt,Axis.gap,div_mul_cancel₀ _ d.ne']
    have b : Assembles D R C Axis.shift C := by simp [Assembles,sumAt,Axis.shift]
    have f : Assembles D R C (fun a => (a.step D x n).m) q.m := by
        simp [Assembles,sumAt,Axis.step,n,tangent,mul_div_cancel₀ _ k]
    have g : Assembles D R C (fun a => (a.step D x n).n) q.n := by
        simp [Assembles,sumAt,Axis.step,n,tangent,mul_div_cancel₀ _ k]
    have w : Assembles D R C (fun a => (a.step D x n).odds) q.odds := by
        simp [Assembles,sumAt,Axis.step,n,tangent,mul_div_cancel₀ _ k,← mul_assoc,
            div_mul_cancel₀ _ d.ne']
    have y := r.neg.div (D^2)
    have l := ((((f.sub g).mul D⁻¹).add (y.scale (p.m-p.n))).mul (chance p)).add
        ((w.scale (chance p*(1-chance p))).scale (gain D p))
    have qv := ((y.scale 2).mul (ell D p)).add (l.scale (2*D⁻¹))
    have qd (v : ℝ) := (l.scale (2*ell D p)).add
        (((((f.neg.mul D⁻¹).add (y.scale (v-p.m))).scale 2).mul (ell D p)).add
            (l.scale (2*slide D v p)))
    have jd (v : ℝ) := ((b.mul (priceQ D v p)).add ((qd v).scale (c+v+x))).sub qv
    have dv := (qd u).add ((b.mul (slopeQ D p)).add (qv.scale (c+u+x)))
    have e (v : ℝ) := ((b.neg.mul x).scale (Real.exp (-(c+v)*x))).scale (phi 0)⁻¹
    have hq := ((e 0).mul (priceQ D 0 p)).add ((qd 0).scale (factor c 0 x))
    have hj := ((e 0).mul (priceJ D c 0 x p)).add ((jd 0).scale (factor c 0 x))
    have hv := ((e u).mul (slopeJ D c u x p-x*priceJ D c u x p)).add
        ((dv.sub ((jd u).scale x)).scale (factor c u x))
    have eq {a b c u v w : ℝ} (r : a = u) (s : b = v) (t : c = w) :
            Packet.mk a b c = Packet.mk u v w := by rw [r,s,t]
    exact eq hq hj hv

end Nearby

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

namespace Nearby

variable {D c R C u v x z t : ℝ} {m n : ℝ → Profile}
variable {i : Bool} {A B V : Pairing}

/-! All three directional integrals exist separately. Their weighted sum
recovers the physical velocity without changing the quadrature. -/

theorem finite_columns (a : Base m) (b : Speed n) (D c R C : ℝ) (hu : 0 ≤ u) :
        finite (fun x => readings D c u x (m x)) ∧
        finite (fun x => velocity D c R C u x (m x) (n x)) := by
    have w : u ∈ Icc 0 u := ⟨hu,le_rfl⟩
    have k : (0:ℝ) ∈ Icc (0:ℝ) 0 := ⟨le_rfl,le_rfl⟩
    obtain ⟨f,g⟩ := motion a b D c R C 0
    obtain ⟨s,r⟩ := motion a b D c R C u
    have l := ((moderate_const 1).add ((a.first.sub a.second).mul
        (moderate_const D⁻¹))).mul a.chance
    have dl := ((((b.first.sub b.second).mul (moderate_const D⁻¹)).add
        ((a.first.sub a.second).mul (moderate_const (dinv D R)))).mul a.chance).add
            (((moderate_const 1).add ((a.first.sub a.second).mul (moderate_const D⁻¹))).mul
            ((a.chance.mul ((moderate_const 1).sub a.chance)).mul b.odds))
    have j := ((moderate_const 0).sub a.first).mul (moderate_const D⁻¹)
    have dj := (b.first.neg.mul (moderate_const D⁻¹)).add
        (((moderate_const 0).sub a.first).mul (moderate_const (dinv D R)))
    have q := l.sq.add (((moderate_const 2).mul j).mul l)
    have dq := (((moderate_const 2).mul l).mul dl).add
        ((((moderate_const 2).mul dj).mul l).add (((moderate_const 2).mul j).mul dl))
    have y := (Guard.tilt (show ContinuousOn (fun _ => -(c+0)) (Icc 0 0)
        from continuousOn_const)).moderate k
    have z := moderate_const (phi 0)⁻¹
    have h := z.mul y
    have dh := z.mul (y.mul ((moderate_const (-C)).mul moderate_id))
    exact ⟨⟨(h.mul q).integrable 0 1,(f.val.moderate k).integrable 0 1,
        (s.rate.moderate w).integrable 0 1⟩,⟨((dh.mul q).add (h.mul dq)).integrable 0 1,
        (g.val.moderate k).integrable 0 1,(r.rate.moderate w).integrable 0 1⟩⟩

theorem sum_integral {F : Axis → ℝ → ℝ} (h : ∀ a, Integrable (F a) noise) :
        (∫ x, sumAt D R C (fun a => F a x) ∂noise) =
            sumAt D R C (fun a => ∫ x, F a x ∂noise) := by
    have a := (h .crossing).const_mul C
    have b := (h .spacing).const_mul (R/D)
    have c := (h .shape).const_mul (budget D C)
    have k := integral_add' (a.add b) c
    rw [integral_add' a b] at k
    simpa only [Pi.add_apply,integral_const_mul,sumAt] using k

theorem sum_columns {F : Axis → ℝ → Packet} (h : ∀ a, finite (F a)) :
        collect (fun x => combine D R C (fun a => F a x)) =
            combine D R C (fun a => collect (F a)) := by
    unfold collect combine
    rw [sum_integral (F := fun a x => (F a x).q) (fun a => (h a).1),
        sum_integral (F := fun a x => (F a x).j) (fun a => (h a).2.1),
        sum_integral (F := fun a x => (F a x).p) (fun a => (h a).2.2)]

end Nearby

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

/-! Linear tests on price packets and the bounds needed along a ray. -/

def Packet.dot (a p : Packet) := a.q*p.q+a.j*p.j+a.p*p.p

theorem dot_sum {F : ℝ → Packet} (a : Packet) (h : finite F) :
        Integrable (fun x => a.dot (F x)) noise ∧
        (∫ x, a.dot (F x) ∂noise) = a.dot (collect F) := by
    have m := h.1.const_mul a.q
    have n := h.2.1.const_mul a.j
    have k := h.2.2.const_mul a.p
    refine ⟨(m.add n).add k,?_⟩
    unfold Packet.dot collect
    have r : Integrable (fun x => a.q*(F x).q+a.j*(F x).j) noise := m.add n
    rw [integral_add r k,integral_add m n,integral_const_mul,integral_const_mul,
        integral_const_mul]

def atten (c u : ℝ) := Real.exp (-c*u-u^2/2)

def Packet.omega (p : Packet) := p.q/p.j
def Packet.domega (p q : Packet) := (q.q*p.j-p.q*q.j)/p.j^2
def Packet.ratio (p : Packet) (c u : ℝ) := atten c u*(p.p/p.j)
def Packet.dratio (p q : Packet) (c C u : ℝ) :=
    (atten c u*(-C*u))*(p.p/p.j)+atten c u*((q.p*p.j-p.p*q.j)/p.j^2)

def logLow (C R D : ℝ) := min (-0.07*C) (0.03*C)+min (-0.01*(R/D)) (0.47*(R/D))
def logHigh (C R D : ℝ) := max (-0.07*C) (0.03*C)+max (-0.01*(R/D)) (0.47*(R/D))

def logCap (D C : ℝ) := 6.1*(0.75+0.07*|C|)/D^2
def omegaCap (D R C : ℝ) := 0.17*|C|+0.19*|R|/D+4.4*(0.75+0.07*|C|)/D^2
def ratioCap (D R C : ℝ) := 1.27*|C|+1.91*|R|/D+10.32*(0.75+0.07*|C|)/D^2

structure PriceBounds (D c R C u : ℝ) (p q : Packet) : Prop where
    weight : p.j ∈ Icc (0.65:ℝ) 1.01
    omega : p.omega ∈ Icc (-0.004:ℝ) 0.44
    value : p.ratio c u ∈ Icc (0:ℝ) 1
    limit : 1-p.ratio c u ≤ u*(c+0.016+u/2)
    log : q.j/p.j ∈ Icc (logLow C R D-logCap D C) (logHigh C R D+logCap D C)
    move : |p.domega q| ≤ omegaCap D R C
    drift : |p.dratio q c C u| ≤ ratioCap D R C*min u 0.21

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

namespace Nearby

/-! Scalar support inequalities for the adjacent-band quadrature.
The third entry of each packet here is J′(u). -/

def Support (D c u : ℝ) (a : Axis) (p q : Packet) : Prop :=
    ∀ α β : Packet, Quad.Below noise (fun x z => ∃ m n : Profile, Site D x m n ∧
        z = α.dot (readings D c u x m)+β.dot (partials D c u x m n a))
        (α.dot p+β.dot q)

def WeightSupport (D c u J : ℝ) : Prop :=
    Quad.Hull noise (fun x z => ∃ p : Profile, Means D x p.m p.n ∧
        oddsCap (D*x) p.odds ∧ z = (packet D c u x p).p) J

structure Initial (p : Packet) : Prop where
    weight : p.j ∈ Icc (0.65:ℝ) 1.01
    omega : p.omega ∈ Icc (-0.004:ℝ) 0.44
    slope : p.p ∈ Icc (-0.01:ℝ) 0.46

def Limits (D : ℝ) (p q : Packet) : Axis → Prop
    | .crossing => q.j/p.j ∈ Icc (-0.07:ℝ) 0.03 ∧
        p.domega q ∈ Icc (-0.17:ℝ) 0.003 ∧ q.p ∈ Icc (-0.01:ℝ) 0.14
    | .spacing => q.j/p.j ∈ Icc (-0.01:ℝ) 0.47 ∧
        p.domega q ∈ Icc (-0.19:ℝ) 0.015 ∧ q.p ∈ Icc (-1.02:ℝ) 0.01
    | .shape => |q.j/p.j| ≤ 6.1/D ∧ |p.domega q| ≤ 4.4/D ∧ |q.p| ≤ 3.9/D

end Nearby

open Nearby

structure AdjacentCells : Prop where
    floor : ∀ D c u, 8.4 ≤ D → c ∈ Icc 2.54 (0.38*D) → u ∈ Icc 0 (0.107*D) →
        ∀ J, WeightSupport D c u J → J ∈ Icc (0.64:ℝ) 1.15
    tests : ∀ D c u, 8.4 ≤ D → c ∈ Icc 2.54 (0.38*D) → u ∈ Icc 0 (0.107*D) →
        ∀ a p q, Support D c u a p q → Nearby.Initial p ∧ Limits D p q a

namespace Nearby

variable {D c R C u : ℝ} {m n : ℝ → Profile}

def points (D c u : ℝ) (m : ℝ → Profile) :=
    collect (fun x => readings D c u x (m x))

def jets (D c R C u : ℝ) (m n : ℝ → Profile) :=
    collect (fun x => velocity D c R C u x (m x) (n x))

def pieces (D c R C u : ℝ) (m n : ℝ → Profile) (a : Axis) :=
    collect (fun x => partials D c u x (m x) (tangent D R C x (n x)) a)

theorem direction (d : 0 < D) (a : Base m) (b : Speed n) (hu : 0 ≤ u)
        (k : ∀ x, ProfilePoint D C R x (m x) (n x)) (r : Axis) :
        Support D c u r (points D c u m) (pieces D c R C u m n r) := by
    intro α β
    obtain ⟨s,t⟩ := finite_columns a (b.direction D R C r) D c (r.gap D) r.shift hu
    obtain ⟨M,U⟩ := dot_sum α s
    obtain ⟨N,V⟩ := dot_sum β t
    refine Quad.below (M.add N) (.of_forall fun x =>
        ⟨m x,tangent D R C x (n x),site d (k x),rfl⟩) ?_
    rw [integral_add' M N,U,V]
    exact le_rfl

theorem together (d : 0 < D) (a : Base m) (b : Speed n) (hu : 0 ≤ u) :
        jets D c R C u m n = combine D R C (pieces D c R C u m n) := by
    unfold jets
    simp only [split d]
    exact sum_columns (F := fun r x => partials D c u x (m x) (tangent D R C x (n x)) r)
        (fun r => (finite_columns a (b.direction D R C r) D c (r.gap D) r.shift hu).2)

theorem support (a : Base m) (b : Speed n) (hu : 0 ≤ u)
        (k : ∀ x, ProfilePoint D C R x (m x) (n x)) (c : ℝ) :
        WeightSupport D c u (∫ x, (packet D c u x (m x)).p ∂noise) := by
    have g := (motion a b D c R C u).1.val.moderate (show u ∈ Icc 0 u from ⟨hu,le_rfl⟩)
    exact Quad.hull (g.integrable 0 1)
        (.of_forall fun x => ⟨m x,(k x).means,(k x).angle,rfl⟩) rfl

end Nearby

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

namespace Nearby

variable {D c R C u v x z t : ℝ} {m n : ℝ → Profile}
variable {i : Bool} {A B V : Pairing}

/-! Combine the signed log bounds and the unsigned bounds for the other
two derivatives. The spacing coefficient is applied to R/D. -/

def allowance (D R C A B H : ℝ) :=
    A*|C|+B*|R|/D+H*(0.75+0.07*|C|)/D^2

def logAllowance (D R C : ℝ) := allowance D R C 0.07 0.47 6.1
def mixedAllowance (D R C : ℝ) := allowance D R C 0.14 1.02 3.9

theorem abs_sum {A B H : ℝ} (d : 0 < D) {s : Axis → ℝ}
        (x : |s .crossing| ≤ A) (y : |s .spacing| ≤ B) (z : |s .shape| ≤ H/D) :
        |sumAt D R C s| ≤ allowance D R C A B H := by
    unfold sumAt
    refine (abs_add_le _ _).trans ((add_le_add (abs_add_le _ _) le_rfl).trans ?_)
    rw [abs_mul,abs_mul,abs_mul,abs_div,abs_of_pos d,abs_of_pos (budget_pos d C)]
    refine (add_le_add (add_le_add (mul_le_mul_of_nonneg_left x (abs_nonneg C))
        (mul_le_mul_of_nonneg_left y (div_nonneg (abs_nonneg R) d.le)))
        (mul_le_mul_of_nonneg_left z (budget_pos d C).le)).trans_eq ?_
    unfold budget allowance
    ring

theorem signed {x a b : ℝ} (h : x ∈ Icc a b) (r : ℝ) :
        r*x ∈ Icc (min (a*r) (b*r)) (max (a*r) (b*r)) := by
    rw [mul_comm r]
    rcases le_total 0 r with k|k
    · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_right h.1 k),
        (mul_le_mul_of_nonneg_right h.2 k).trans (le_max_right _ _)⟩
    exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_right h.2 k),
        (mul_le_mul_of_nonpos_right h.1 k).trans (le_max_left _ _)⟩

structure Combined (D R C : ℝ) (p q : Packet) : Prop extends Initial p where
    log : q.j/p.j ∈ Icc (logLow C R D-logCap D C) (logHigh C R D+logCap D C)
    sign : |q.j/p.j| ≤ logAllowance D R C
    move : |p.domega q| ≤ omegaCap D R C
    change : |q.p| ≤ mixedAllowance D R C

theorem caps {p : Packet} {s : Axis → Packet} (d : 0 < D) (h : Initial p)
        (k : ∀ a, Limits D p (s a) a) : Combined D R C p (combine D R C s) := by
    obtain ⟨a,b,l⟩ := k .crossing
    obtain ⟨e,f,r⟩ := k .spacing
    obtain ⟨m,n,v⟩ := k .shape
    have w : (combine D R C s).j/p.j = sumAt D R C (fun a => (s a).j/p.j) := by
        simp only [combine,sumAt]
        ring
    have y : p.domega (combine D R C s) = sumAt D R C (fun a => p.domega (s a)) := by
        simp only [Packet.domega,combine,sumAt]
        ring
    refine ⟨h,?_,?_,?_,?_⟩
    · obtain ⟨j,g⟩ := signed a C
      obtain ⟨u,x⟩ := signed e (R/D)
      have t := mul_le_mul_of_nonneg_left m (budget_pos d C).le
      rw [← abs_of_pos (budget_pos d C),← abs_mul] at t
      have z : |budget D C*((s .shape).j/p.j)| ≤ logCap D C := by
          refine t.trans_eq ?_
          rw [abs_of_pos (budget_pos d C)]
          unfold budget logCap
          ring
      rw [w]
      exact ⟨by rw [sub_eq_add_neg]; exact add_le_add (add_le_add j u) (abs_le.mp z).1,
          add_le_add (add_le_add g x) (abs_le.mp z).2⟩
    · rw [w]
      exact abs_sum d (abs_le.mpr ⟨a.1,a.2.trans (by norm_num)⟩)
          (abs_le.mpr ⟨le_trans (by norm_num) e.1,e.2⟩) m
    · rw [y]
      exact abs_sum d (abs_le.mpr ⟨b.1,b.2.trans (by norm_num)⟩)
          (abs_le.mpr ⟨f.1,f.2.trans (by norm_num)⟩) n
    exact abs_sum d (s := fun a => (s a).p)
        (abs_le.mpr ⟨le_trans (by norm_num) l.1,l.2⟩)
        (abs_le.mpr ⟨r.1,r.2.trans (by norm_num)⟩) v

theorem prices_at (r : AdjacentCells) (d : 8.4 ≤ D) (h : c ∈ Icc 2.54 (0.38*D))
        (w : u ∈ Icc 0 (0.107*D)) (a : Base m) (b : Speed n)
        (k : ∀ x, ProfilePoint D C R x (m x) (n x)) :
        Combined D R C (points D c u m) (jets D c R C u m n) := by
    have e : 0 < D := by linarith only [d]
    have t (j : Axis) := r.tests D c u d h w j _ _ (direction e a b w.1 k j)
    rw [together e a b w.1]
    exact caps e (t .crossing).1 (fun j => (t j).2)

end Nearby

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

namespace Nearby

variable {D c R C u v x z t : ℝ} {m n : ℝ → Profile}
variable {i : Bool} {A B V : Pairing}

variable {f g : ℝ → ℝ}

/-! Control the attenuated ratio from pointwise bounds on J and J′.
The argument permits zero displacement. -/

theorem range {a b : ℝ} (h : Varies u f g) (e : 0 ≤ u)
        (k : ∀ x ∈ Icc 0 u, g x ∈ Icc a b) : f u-f 0 ∈ Icc (a*u) (b*u) := by
    rcases eq_or_lt_of_le e with r|r
    · simp [← r]
    obtain ⟨v,i,d⟩ := h.mvt r
    obtain ⟨s,t⟩ := k v (Ioo_subset_Icc_self i)
    rw [← d] at s t
    exact ⟨(le_div_iff₀ r).mp s,(div_le_iff₀ r).mp t⟩

def decay (u : ℝ) := Real.exp (-(1.82*u))

theorem decay_le (w : 0 ≤ u) : decay u ≤ 1 :=
    Real.exp_le_one_iff.mpr (by linarith)

theorem debit (w : 0 ≤ u) : decay u*u ≤ min u 0.21 := by
    refine le_min (mul_le_of_le_one_left w (decay_le w)) ?_
    rw [decay,Real.exp_neg,inv_mul_le_iff₀ (Real.exp_pos _)]
    have k := Real.add_one_le_exp (1.82*u-1)
    rw [Real.exp_sub,le_div_iff₀ (Real.exp_pos _)] at k
    linarith only [k,mul_le_mul_of_nonneg_left Real.exp_one_gt_d9.le w,w]

theorem ratio (e : 0 ≤ u) (k : 2.54 ≤ c) (h : Varies u f g)
        (j : ∀ v ∈ Icc 0 u, 0.64 ≤ f v)
        (s : ∀ v ∈ Icc 0 u, g v ∈ Icc (-0.01:ℝ) 0.46) :
        atten c u*(f u/f 0) ∈ Icc (0:ℝ) (decay u) ∧
            1-atten c u*(f u/f 0) ≤ u*(c+0.016+u/2) := by
    have p (v : ℝ) (w : v ∈ Icc 0 u) : 0 < f v :=
        lt_of_lt_of_le (by norm_num) (j v w)
    have l (v : ℝ) (w : v ∈ Icc 0 u) : g v/f v ∈ Icc (-0.016:ℝ) 0.72 := by
        rw [mem_Icc,le_div_iff₀ (p v w),div_le_iff₀ (p v w)]
        constructor <;> linarith only [j v w,(s v w).1,(s v w).2]
    obtain ⟨a,b⟩ := range (h.log p) e l
    have eq : atten c u*(f u/f 0) =
            Real.exp (-c*u-u^2/2+(Real.log (f u)-Real.log (f 0))) := by
        rw [Real.exp_add,Real.exp_sub (Real.log _) (Real.log _),Real.exp_log (p u ⟨e,le_rfl⟩),
            Real.exp_log (p 0 ⟨le_rfl,e⟩)]
        rfl
    rw [eq]
    refine ⟨⟨(Real.exp_pos _).le,Real.exp_le_exp.mpr ?_⟩,?_⟩
    · linarith only [b,mul_le_mul_of_nonneg_right k e,sq_nonneg u]
    linarith only [a,Real.add_one_le_exp (-c*u-u^2/2+(Real.log (f u)-Real.log (f 0)))]

theorem residual {F G : ℝ → ℝ} (e : 0 ≤ u) (h : Varies u f g) (v : Varies u F G)
        (p : 0 < f 0) (j : |F 0/f 0| ≤ R)
        (s : ∀ x ∈ Icc 0 u, |g x| ≤ 0.46) (r : ∀ x ∈ Icc 0 u, |G x| ≤ C) :
        |F u-(F 0/f 0)*f u| ≤ (C+0.46*R)*u := by
    have k (x : ℝ) (w : x ∈ Icc 0 u) :
            G x-(F 0/f 0)*g x ∈ Icc (-(C+0.46*R)) (C+0.46*R) := by
        apply abs_le.mp
        refine (abs_sub _ _).trans (add_le_add (r x w) ?_)
        rw [abs_mul,mul_comm]
        exact mul_le_mul (s x w) j (abs_nonneg _) (by norm_num)
    have y := range (v.sub (h.scale (F 0/f 0))) e k
    apply abs_le.mpr
    simpa only [div_mul_cancel₀ _ p.ne',sub_self,sub_zero,neg_mul,mem_Icc] using y

end Nearby

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

namespace Nearby

variable {D c R C u v x z t : ℝ} {m n : ℝ → Profile}
variable {i : Bool} {A B V : Pairing}

/-! A common debit for all three directions. The normalization term
subtracts the change in J(0) before bounding the mixed derivative. -/

theorem capacity (d : 0 < D) (R C : ℝ) :
        |C|+(mixedAllowance D R C+0.46*logAllowance D R C)/0.65 ≤ ratioCap D R C := by
    have y := div_nonneg (abs_nonneg R) d.le
    have z : 0 ≤ (0.75+0.07*|C|)/D^2 := by positivity
    unfold ratioCap mixedAllowance logAllowance allowance
    rw [← le_sub_iff_add_le',div_le_iff₀ (by norm_num : (0:ℝ) < 0.65)]
    simp only [mul_div_assoc]
    linarith only [abs_nonneg C,y,z]

theorem drift {p q : Packet} (k : 0 < D) (a : 2.54 ≤ c) (e : 0 ≤ u)
        (j : 0.65 ≤ p.j) (h : p.ratio c u ∈ Icc 0 (decay u))
        (s : |q.p-q.j/p.j*p.p| ≤ (mixedAllowance D R C+0.46*logAllowance D R C)*u) :
        |p.dratio q c C u| ≤ ratioCap D R C*min u 0.21 := by
    let W := mixedAllowance D R C+0.46*logAllowance D R C
    have w : 0 ≤ W := by
        unfold W mixedAllowance logAllowance allowance
        positivity
    have r : 0 ≤ ratioCap D R C := by unfold ratioCap; positivity
    have d : 0 < p.j := lt_of_lt_of_le (by norm_num) j
    have y : p.dratio q c C u =
            -C*p.ratio c u*u + atten c u*((q.p-q.j/p.j*p.p)/p.j) := by
        unfold Packet.dratio Packet.ratio
        field_simp
    have l : |(q.p-q.j/p.j*p.p)/p.j| ≤ W/0.65*u := by
        rw [abs_div,abs_of_pos d,div_mul_eq_mul_div W _ u]
        exact div_le_div₀ (mul_nonneg w e) s (by norm_num) j
    have f : atten c u ≤ decay u := Real.exp_le_exp.mpr (by
        linarith only [mul_le_mul_of_nonneg_right a e,sq_nonneg u,e])
    have b : 0 < decay u := Real.exp_pos _
    rw [y]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_mul,abs_neg,abs_of_nonneg h.1,abs_of_nonneg e,abs_mul,
        abs_of_pos (show 0 < atten c u from Real.exp_pos _)]
    calc
        _ ≤ |C| * decay u*u + decay u*(W/0.65*u) := by
            exact add_le_add (mul_le_mul_of_nonneg_right
                (mul_le_mul_of_nonneg_left h.2 (abs_nonneg C)) e)
                (mul_le_mul f l (abs_nonneg _) b.le)
        _ = (|C|+W/0.65)*(decay u*u) := by ring
        _ ≤ ratioCap D R C*(decay u*u) :=
            mul_le_mul_of_nonneg_right (capacity k R C) (mul_nonneg b.le e)
        _ ≤ _ := mul_le_mul_of_nonneg_left (debit e) r

theorem bounded {J L U M : ℝ → ℝ} {a b : ℝ} (e : 0 < D) (w : 0 ≤ u) (t : 2.54 ≤ c)
        (f : Varies u J U) (g : Varies u L M) (h : ∀ v ∈ Icc 0 u, 0.64 ≤ J v)
        (y : ∀ v ∈ Icc 0 u, Combined D R C ⟨a,J 0,U v⟩ ⟨b,L 0,M v⟩) :
        PriceBounds D c R C u ⟨a,J 0,J u⟩ ⟨b,L 0,L u⟩ := by
    have s := y 0 ⟨le_rfl,w⟩
    obtain ⟨P,N⟩ := ratio w t f h (fun v k => (y v k).slope)
    refine ⟨s.weight,s.omega,⟨P.1,P.2.trans (decay_le w)⟩,N,s.log,s.move,
        drift e t w s.weight.1 P ?_⟩
    exact residual w f g (lt_of_lt_of_le (by norm_num) s.weight.1)
        s.sign (fun v k => abs_le.mpr ⟨le_trans (by norm_num) (y v k).slope.1,
            (y v k).slope.2⟩) (fun v k => (y v k).change)

theorem priced (r : AdjacentCells) (d : 8.4 ≤ D) (h : c ∈ Icc 2.54 (0.38*D))
        (w : u ∈ Icc 0 (0.107*D)) (a : Base m) (b : Speed n)
        (k : ∀ x, ProfilePoint D C R x (m x) (n x)) :
        PriceBounds D c R C u (collect (fun x => packet D c u x (m x)))
            (collect (fun x => packetRate D c R C u x (m x) (n x))) := by
    have e : 0 < D := by linarith only [d]
    have y (v : ℝ) (z : v ∈ Icc 0 u) := prices_at (u := v) r d h
        ⟨z.1,z.2.trans w.2⟩ a b k
    obtain ⟨f,g⟩ := motion a b D c R C u
    exact bounded (a := (points D c u m).q) (b := (jets D c R C u m n).q)
        e w.1 h.1 f.integral g.integral
        (fun v t => (r.floor D c v d h ⟨t.1,t.2.trans w.2⟩ _ (support a b t.1 k c)).1) y

end Nearby

end Lateral.Ribbon

end

end Witsenhausen.Anchor
