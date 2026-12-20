import AnchorBandWeight

/-! Scalar data passed to the profile and crossing tests. Every
moment is estimated against an explicit truncated exponential law. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Ribbon

open Weight

variable {f g : ℝ → ℝ} {R L y x z : ℝ}

variable {w v : Frame} {r : ℝ → Frame} {F : ℝ → ℝ → ℝ} {t : ℝ}

structure Moments where
    endValue : ℝ
    endDensity : ℝ
    meanX : ℝ
    cross : ℝ
    variance : ℝ
    work : ℝ
    speed : ℝ

def moments (w : Frame) (f g : ℝ → ℝ) : Moments :=
    ⟨f w.span,boundary w f,avg w f id,cov w f id,cov w f f,avg w f (drive w f g),
        avg w f (flow w f g)⟩

def Moments.rates (z : Moments) (w v : Frame) (m : ℝ) : Change :=
    ⟨-(w.start+z.meanX)*v.start/25+z.work+v.obs*m+v.span*z.endDensity,
        z.speed-v.start/25*z.cross+v.obs*z.variance+
            v.span*z.endDensity*(z.endValue-m)⟩

structure Check (w : Frame) (i : Lane) (m : ℝ) (z : Moments) : Prop where
    lower : 0 ≤ m
    last : m ≤ z.endValue
    high : z.endValue ≤ w.span/23
    center : m ≤ upper w.start w.span w.obs (fun x => x/23)
    density : z.endDensity ∈ Icc 0
        (Ribbon.density w.start w.obs w.span / size (Ribbon.density w.start w.obs) w.span)
    meanX : z.meanX ∈ Icc 0 (upper w.start w.span w.obs id)
    cross : z.cross ∈ Icc 0 (upper w.start w.span w.obs (fun x => x/23*x))
    variance : z.variance ∈ Icc 0 (upper w.start w.span w.obs (fun x => x/23*(x/23)))
    work : |z.work| ≤ upper w.start w.span w.obs (driftCap w.obs i)
    speed : |z.speed| ≤ upper w.start w.span w.obs (speedCap w.obs m i)

def Range (w v : Frame) (i : Lane) (m : ℝ) (z : Change) :=
    ∃ h, Check w i m h ∧ z = h.rates w v m

theorem check (p : 0 < w.span) (a : Flat f) (b : Continuous g) {i : Lane}
        (u : ∀ x ∈ Icc 0 w.span, |g x| ≤ i.cap x) :
        Check w i (read w f).m (moments w f g) := by
    obtain ⟨m,j,k⟩ := shift_range w.start w.obs p a
    have e := law_pos p a.cont
    have h : 0 ≤ avg w f id := nonneg e (fun _ hx => hx.1)
    have x : MonotoneOn (fun x => x/23*x) (Icc (0:ℝ) w.span) :=
        fun _ hr _ hs o => mul_le_mul (div_le_div_of_nonneg_right o (by norm_num)) o hr.1
            (div_nonneg hs.1 (by norm_num))
    have y : MonotoneOn (fun x => x/23*(x/23)) (Icc (0:ℝ) w.span) := by
        intro _ hr _ hs o
        have z := div_le_div_of_nonneg_right o (by norm_num : (0:ℝ) ≤ 23)
        exact mul_le_mul z z (div_nonneg hr.1 (by norm_num)) (div_nonneg hs.1 (by norm_num))
    refine ⟨m,j,(a.cap p.le).2,k,
        ⟨div_nonneg (e.pos _).le e.mass.le,endpoint_mean _ _ p a⟩,
        ⟨h,dom_mean _ _ p a monotoneOn_id⟩,
        ⟨cov_nonneg a p continuous_id monotoneOn_id,?_⟩,
        ⟨cov_nonneg a p a.cont (a.ordered.monotoneOn _),?_⟩,drive_le p a b u,flow_le p a b u⟩
    · refine (sub_le_self _ (mul_nonneg m h)).trans ((mono e (a.cont.mul continuous_id)
          ((continuous_id'.div_const 23).mul continuous_id') ?_).trans (dom_mean _ _ p a x))
      intro _ r
      exact mul_le_mul_of_nonneg_right (a.cap r.1).2 r.1
    refine (sub_le_self _ (mul_nonneg m m)).trans ((mono e (a.cont.mul a.cont)
        ((continuous_id'.div_const 23).mul (continuous_id'.div_const 23)) ?_).trans
        (dom_mean _ _ p a y))
    intro _ r
    obtain ⟨s,t⟩ := a.cap r.1
    exact mul_le_mul t t s (s.trans t)

theorem range (v : Frame) (p : 0 < w.span) (a : Flat f) (b : Continuous g) {i : Lane}
        (u : ∀ x ∈ Icc 0 w.span, |g x| ≤ i.cap x) :
        Range w v i (read w f).m (change w v f g) := by
    refine ⟨moments w f g,check p a b u,?_⟩
    exact congr (congrArg Change.mk (logarithm w v a.cont b p))
        (velocity_id w v a.cont b p)

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

/-! Bracketing the actual equal-likelihood point by two scalar
integrals. The survival-based crossing is only the right endpoint. -/

def back (j : Triple) (c : ℝ) : Frame := ⟨j.S,j.width,j.D-c⟩

def here (j : Triple) (c : ℝ) : Frame := ⟨j.T,j.length,-c⟩

def top (w : Frame) :=
    ∫ x in (0:ℝ)..w.span, sourcePDF (w.start+x)*Real.exp (max w.obs 0*(x/23))

def bottom (w : Frame) :=
    ∫ x in (0:ℝ)..w.span, sourcePDF (w.start+x)*
        Real.exp (min 0 (w.obs*(x/23)-(x/23)^2/2))

theorem light {w : Frame} (p : 0 < w.span) (h : Flat f) :
        bottom w ≤ (read w f).total ∧ (read w f).total ≤ top w := by
    have k := (law_pos p h.cont).cont.intervalIntegrable (μ := volume) 0 w.span
    constructor
    · apply intervalIntegral.integral_mono_on p.le (_root_.Continuous.intervalIntegrable
          (by fun_prop) _ _) k
      intro x i
      unfold law weight
      apply mul_le_mul_of_nonneg_left _ (sourcePDF_pos _).le
      rw [Real.exp_le_exp]
      obtain ⟨a,b⟩ := h.cap i.1
      have e := mul_nonneg a (sub_nonneg.mpr b)
      rcases le_total w.obs (x/23/2) with y|y
      · refine (min_le_right _ _).trans ?_
        linarith only [e,mul_le_mul_of_nonneg_right y (sub_nonneg.mpr b)]
      refine (min_le_left _ _).trans ?_
      linarith only [e,mul_le_mul_of_nonneg_right y a]
    apply intervalIntegral.integral_mono_on p.le k
        (_root_.Continuous.intervalIntegrable (by fun_prop) _ _)
    intro x i
    unfold law weight
    apply mul_le_mul_of_nonneg_left _ (sourcePDF_pos _).le
    rw [Real.exp_le_exp]
    obtain ⟨a,b⟩ := h.cap i.1
    exact (sub_le_self _ (by positivity)).trans (mul_le_mul (le_max_left _ _) b a
        (le_max_right _ _))

structure Brackets : Prop where
    start : ∀ j : Triple, Zone j →
        phi (j.D-2.54)*top (back j 2.54) ≤ phi (-2.54)*bottom (here j 2.54)
    stop : ∀ j : Triple, Zone j →
        phi (-j.c)*top (here j j.c) ≤ phi (j.D-j.c)*bottom (back j j.c)
    linear : ∀ j : Triple, Zone j → j.T/25 ≤ 0.684*j.D-1.315*j.c

theorem total_cont (R L : ℝ) (h : 0 < L) (a : Continuous f) :
        Continuous (fun y => mass R L y f) := by
    let v : Frame := ⟨0,0,1⟩
    let r := fun y => Frame.mk R L y
    have t : Transport r v (fun _ => f) (fun _ => 0) :=
        ⟨fun y => ⟨hasDerivAt_const _ _,hasDerivAt_const _ _,hasDerivAt_id' _⟩,
        a.comp continuous_snd,continuous_const,fun _ _ => hasDerivAt_const _ _⟩
    exact continuous_iff_continuousAt.mpr fun y => (t.total (t := y) h).continuousAt

theorem zone_past (h : Zone j) : 0 < j.width := by
    unfold width
    linarith only [h.here.step.1,h.here.distance.1]

theorem zone_here (h : Zone j) : 0 < j.length := by linarith only [h.length]

def EqualLight (j : Triple) (f g : ℝ → ℝ) (c : ℝ) :=
    phi (j.D-c)*(read (back j c) g).total = phi (-c)*(read (here j c) f).total

theorem crosses (r : Brackets) (h : Zone j) (a : Flat f) (b : Flat g) :
        ∃ c ∈ Icc (2.54:ℝ) j.c, EqualLight j f g c := by
    let u c := phi (j.D-c)*(read (back j c) g).total
    let v c := phi (-c)*(read (here j c) f).total
    have w : Continuous u := (continuous_phi.comp (continuous_const.sub continuous_id)).mul
        ((total_cont j.S j.width (zone_past h) b.cont).comp (continuous_const.sub continuous_id))
    have y : Continuous v := (continuous_phi.comp continuous_id'.neg).mul
        ((total_cont j.T j.length (zone_here h) a.cont).comp continuous_id'.neg)
    have i : (2.54:ℝ) ≤ j.c := le_trans (by norm_num) h.here.cross.1
    have s : u 2.54 ≤ v 2.54 :=
        (mul_le_mul_of_nonneg_left (light (w := back j 2.54) (zone_past h) b).2
            (phi_pos _).le).trans ((r.start j h).trans (mul_le_mul_of_nonneg_left
            (light (w := here j 2.54) (zone_here h) a).1 (phi_pos _).le))
    have e : v j.c ≤ u j.c :=
        (mul_le_mul_of_nonneg_left (light (w := here j j.c) (zone_here h) a).2
            (phi_pos _).le).trans ((r.stop j h).trans (mul_le_mul_of_nonneg_left
            (light (w := back j j.c) (zone_past h) b).1 (phi_pos _).le))
    obtain ⟨c,z,k⟩ := intermediate_value_Icc i (w.sub y).continuousOn
        (show (0:ℝ) ∈ Icc ((u-v) 2.54) ((u-v) j.c) from
            ⟨sub_nonpos.mpr s,sub_nonneg.mpr e⟩)
    exact ⟨c,z,sub_eq_zero.mp k⟩

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

open Distance Occupied

/-! A common intersection of linear constraints for both endpoints
and their interpolation. The crossing coordinate is independent of mass. -/

structure Coord where
    S : ℝ
    T : ℝ
    V : ℝ
    D : ℝ
    c : ℝ

def point (j : Triple) (c : ℝ) : Coord := ⟨j.S,j.T,j.V,j.D,c⟩

def Coord.past (w : Coord) (x : ℝ) : Frame := ⟨w.S,w.T-w.S,w.D-w.c-x⟩
def Coord.now (w : Coord) (x : ℝ) : Frame := ⟨w.T,w.V-w.T,-w.c-x⟩
def Coord.alone (w : Coord) (y : ℝ) : Frame := ⟨w.T,w.V-w.T,y⟩

structure Domain (k : Bool) (w : Coord) : Prop where
    lower : 8.4 ≤ w.D
    front : 40 ≤ w.T
    past : 7.24 ≤ w.T-w.S
    next : 7.24 ≤ w.V-w.T
    low : 0.76*w.D ≤ w.T-w.S
    high : w.T-w.S ≤ 1.24*w.D
    extent : w.V-w.T ≤ 2.45*w.D
    frame : w.V-w.T ≤ 0.372*w.T
    near : w.D ≤ 0.30*w.S
    level : 4*w.D ≤ w.T
    scale : w.T ≤ 15*w.D
    first : k = true → 31.97 ≤ w.S ∧ w.D ≤ 8.84
    others : k = false → 40 ≤ w.S
    angle : 2.54 ≤ w.c ∧ w.c ≤ 0.38*w.D

structure Rates (k : Bool) (r : Coord) : Prop where
    main : |r.T| ≤ 1
    speed : |r.D| ≤ 25/24
    early : |r.S| ≤ if k then 0.0022 else 1/24
    step : |r.T-r.S| ≤ 25/24
    length : |r.V-r.T| ≤ 25

def baseLane (k : Bool) := if k then Lane.fifth else Lane.previous

theorem region (h : Root p a) (l : Bool) (n : ℕ)
        (e : c ∈ Icc 2.54 (band p a l n).c) :
        Domain (decide (n = 0)) (point (band p a l n) c) := by
    let j := band p a l n
    have z : Zone j := root_zone h l n
    have ext : j.length ≤ 2.45*j.D := by
        have k : j.length ≤ 1.24*j.E := z.next.step.2
        linarith only [k,z.next.earlier.1,z.here.offset.2,z.here.distance.1]
    refine ⟨z.here.distance.1,(by change 40 ≤ j.T; linarith only [z.level]),?_,z.length,
        z.here.step.1,z.here.step.2,ext,?_,z.here.distance.2,z.here.scale.1,z.here.scale.2,?_,?_,
        e.1,e.2.trans z.here.cross.2.1⟩
    · cases n with
      | zero =>
          change 7.24 ≤ a.cut l 0-a.y l
          rw [a.start]
          linarith only [(h.core.sides l).sixth.1,(h.core.sides l).fifth.2]
      | succ n => exact (h.geometry l n).length
    · change j.V-j.T ≤ 0.372*j.T
      linarith only [z.next.step.2,z.next.distance.2]
    · intro w
      refine ⟨z.start,?_⟩
      obtain rfl := of_decide_eq_true w
      change after p l (a.cut l 0)-after p l (a.y l) ≤ 8.84
      rw [a.start]
      exact (h.core.sides l).sixth_distance
    intro w
    cases n with
    | zero => contradiction
    | succ n =>
        change 40 ≤ (band p a l n).T
        linarith only [(root_zone h l n).level]

theorem Domain.pos {i : Bool} {w : Coord} (h : Domain i w) :
        0 < w.D ∧ 0 < w.T-w.S ∧ 0 < w.V-w.T :=
    ⟨lt_of_lt_of_le (by norm_num) h.lower,lt_of_lt_of_le (by norm_num) h.past,
        lt_of_lt_of_le (by norm_num) h.next⟩

def Delta (t a b : ℝ) := (a-b)/t

def Coord.delta (s r : Coord) (t : ℝ) : Coord :=
    ⟨Delta t s.S r.S,Delta t s.T r.T,Delta t s.V r.V,Delta t s.D r.D,Delta t s.c r.c⟩

def cast (t x y z : ℝ) := y+z*Delta t x y

def Coord.along (s r : Coord) (t z : ℝ) : Coord :=
    ⟨cast t s.S r.S z,cast t s.T r.T z,cast t s.V r.V z,
        cast t s.D r.D z,cast t s.c r.c z⟩

theorem beginning (s r : Coord) (t : ℝ) : s.along r t 0 = r := by
    simp [Coord.along,cast]

theorem finish (s r : Coord) (h : 0 < t) : s.along r t t = s := by
    simp only [Coord.along,cast,Delta,mul_div_cancel₀ _ h.ne',add_sub_cancel]

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

/-! All linear constraints persist along a physical chord. The
parameter interval has length equal to the normalization in this row. -/

theorem cast_eq (t x y z : ℝ) : cast t x y z = z/t*x+(1-z/t)*y := by
    unfold cast Delta
    ring

theorem cast_coeff (h : 0 < t) (e : z ∈ Icc 0 t) : 0 ≤ z/t ∧ 0 ≤ 1-z/t :=
    ⟨div_nonneg e.1 h.le,sub_nonneg.mpr ((div_le_iff₀ h).mpr (by simpa using e.2))⟩

theorem Domain.along (a : Domain i s) (b : Domain i r) (h : 0 < t) (e : z ∈ Icc 0 t) :
        Domain i (s.along r t z) := by
    obtain ⟨p,q⟩ := cast_coeff h e
    have u {x y X Y : ℝ} (l : x ≤ y) (k : X ≤ Y) :
            z/t*x+(1-z/t)*X ≤ z/t*y+(1-z/t)*Y :=
        add_le_add (mul_le_mul_of_nonneg_left l p) (mul_le_mul_of_nonneg_left k q)
    simp only [Coord.along,cast_eq]
    exact ⟨by linarith only [u a.lower b.lower],
        by linarith only [u a.front b.front],by linarith only [u a.past b.past],
        by linarith only [u a.next b.next],by linarith only [u a.low b.low],
        by linarith only [u a.high b.high],by linarith only [u a.extent b.extent],
        by linarith only [u a.frame b.frame],by linarith only [u a.near b.near],
        by linarith only [u a.level b.level],
        by linarith only [u a.scale b.scale],
        fun l => ⟨by linarith only [u (a.first l).1 (b.first l).1],
            by linarith only [u (a.first l).2 (b.first l).2]⟩,
        fun l => by linarith only [u (a.others l) (b.others l)],
        by linarith only [u a.angle.1 b.angle.1],by linarith only [u a.angle.2 b.angle.2]⟩

def move (f g : ℝ → ℝ) (t z x : ℝ) := cast t (f x) (g x) z

def speed (f g : ℝ → ℝ) (t x : ℝ) := Delta t (f x) (g x)

theorem move_flat (a : Flat f) (b : Flat g) (h : 0 < t) (e : z ∈ Icc 0 t) :
        Flat (move f g t z) := by
    obtain ⟨p,q⟩ := cast_coeff h e
    refine ⟨by simp [move,cast_eq,a.zero,b.zero],?_,?_⟩
    · intro x y w
      simp only [move,cast_eq]
      exact add_le_add (mul_le_mul_of_nonneg_left (a.ordered w) p)
          (mul_le_mul_of_nonneg_left (b.ordered w) q)
    intro x y
    simp only [move,cast_eq]
    rw [add_sub_add_comm,← mul_sub,← mul_sub]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_mul,abs_of_nonneg p,abs_of_nonneg q]
    exact (add_le_add (mul_le_mul_of_nonneg_left (a.slope x y) p)
        (mul_le_mul_of_nonneg_left (b.slope x y) q)).trans_eq (by ring)

theorem cast_deriv (t x y z : ℝ) : HasDerivAt (cast t x y) (Delta t x y) z := by
    simpa only [cast,one_mul] using
        (((hasDerivAt_id' z).mul_const (Delta t x y)).const_add y)

theorem transports (a : Continuous f) (b : Continuous g) (t : ℝ)
        {F : ℝ → Frame} {v : Frame} (c : ∀ z, Drift F v z) :
        Transport F v (move f g t) (speed f g t) :=
    ⟨c,by unfold move cast Delta uncurry; fun_prop,by unfold speed Delta; fun_prop,
        fun z x => cast_deriv _ _ _ _⟩

theorem past_move (s r : Coord) (t x z : ℝ) :
        Drift (fun y => (s.along r t y).past x) ((s.delta r t).past 0) z :=
    ⟨cast_deriv _ _ _ _,(cast_deriv _ _ _ _).sub (cast_deriv _ _ _ _),
        by simpa only [Coord.delta,Coord.past,sub_zero] using
            ((cast_deriv t s.D r.D z).sub (cast_deriv t s.c r.c z)).sub_const x⟩

theorem now_move (s r : Coord) (t x z : ℝ) :
        Drift (fun y => (s.along r t y).now x) ((s.delta r t).now 0) z :=
    ⟨cast_deriv _ _ _ _,(cast_deriv _ _ _ _).sub (cast_deriv _ _ _ _),
        by simpa only [Coord.delta,Coord.now,sub_zero] using
            (cast_deriv t s.c r.c z).neg.sub_const x⟩

theorem alone_move (s r : Coord) (t x z : ℝ) :
        Drift (fun y => (s.along r t y).alone x) ((s.delta r t).alone 0) z :=
    ⟨cast_deriv _ _ _ _,(cast_deriv _ _ _ _).sub (cast_deriv _ _ _ _),hasDerivAt_const _ _⟩

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

open Distance Occupied

/-! The two traces and the variable crossing travel together. A
snapshot consists of only the finite adjacent intervals. -/

structure Pairing where
    atPoint : Coord
    now : ℝ → ℝ
    past : ℝ → ℝ

def sectionAt (p : Policy) (a : Chart) (l : Bool) (n : ℕ) (c : ℝ) : Pairing :=
    ⟨point (band p a l n) c,rel p l (a.cut l n) (a.cut l (n+1)),
        rel p l (a.prev l n) (a.cut l n)⟩

structure Fit (i : Bool) (A : Pairing) : Prop where
    domain : Domain i A.atPoint
    now : Flat A.now
    past : Flat A.past

variable {A B : Pairing}

def Pairing.slide (A B : Pairing) (t z : ℝ) : Pairing :=
    ⟨A.atPoint.along B.atPoint t z,move A.now B.now t z,move A.past B.past t z⟩

def Pairing.step (A B : Pairing) (t : ℝ) : Pairing :=
    ⟨A.atPoint.delta B.atPoint t,speed A.now B.now t,speed A.past B.past t⟩

structure Motion (i : Bool) (V : Pairing) : Prop where
    rates : Rates i V.atPoint
    now : ∀ x, 0 ≤ x → |V.now x| ≤ Lane.here.cap x
    past : ∀ x, 0 ≤ x → |V.past x| ≤ (baseLane i).cap x
    cn : Continuous V.now
    cp : Continuous V.past

structure Ray (i : Bool) (A B : Pairing) (t : ℝ) : Prop where
    begin : Fit i B
    finish : Fit i A
    pos : 0 < t
    speed : Motion i (A.step B t)

theorem Pairing.begin (A B : Pairing) (t : ℝ) : A.slide B t 0 = B := by
    unfold slide
    rw [beginning]
    change Pairing.mk _ _ _ = Pairing.mk B.atPoint B.now B.past
    congr 1 <;> funext x <;> simp [move,cast]

theorem Pairing.end (A B : Pairing) (u : 0 < t) : A.slide B t t = A := by
    unfold slide
    rw [finish _ _ u]
    change Pairing.mk _ _ _ = Pairing.mk A.atPoint A.now A.past
    congr 1 <;> funext x <;> simp only [move,cast,Delta,mul_div_cancel₀ _ u.ne',add_sub_cancel]

theorem Ray.fit (p : Ray i A B t) (e : z ∈ Icc 0 t) : Fit i (A.slide B t z) :=
    ⟨p.finish.domain.along p.begin.domain p.pos e,
        move_flat p.finish.now p.begin.now p.pos e,
        move_flat p.finish.past p.begin.past p.pos e⟩

theorem past_rates (h : Paired p a q b d) (l : Bool) (n : ℕ) :
        let s := band p a l n
        let r := band q b l n
        let t := Distance.scale d n
        |s.B-r.B| ≤ (if n = 0 then 0.0068 else 1/24)*t ∧
            |s.S-r.S| ≤ (if n = 0 then 0.0022 else 1/24)*t := by
    cases n with
    | zero =>
        change |after p l (a.y l)-after q l (b.y l)| ≤
            (if (0:ℕ) = 0 then 0.0068 else 1/24)*Distance.scale d 0 ∧
            |a.y l-b.y l| ≤ (if (0:ℕ) = 0 then 0.0022 else 1/24)*Distance.scale d 0
        simp only [Distance.scale,pow_zero,one_mul,if_true]
        exact ⟨by linarith only [fifth_zero h l,h.pos],fifth_move h l⟩
    | succ n =>
        obtain ⟨v,w⟩ := h.bounds l n
        simp only [Nat.succ_ne_zero,if_false,scale_succ,band,atCuts,Chart.prev]
        constructor <;> linarith only [v,w]

theorem rates (h : Paired p a q b d) (l : Bool) (n : ℕ) (c e : ℝ) :
        Rates (decide (n = 0)) ((point (band p a l n) c).delta (point (band q b l n) e)
            (Distance.scale d n)) := by
    obtain ⟨v,w⟩ := past_rates h l n
    obtain ⟨u,y⟩ := h.bounds l n
    have m := scale_pos h.pos n
    have v₁ : |(band p a l n).B-(band q b l n).B| ≤ Distance.scale d n/24 := by
        split at v <;> linarith only [v,m]
    have r : |(band p a l n).S-(band q b l n).S| ≤ Distance.scale d n/24 := by
        split at w <;> linarith only [w,m]
    simp only [Coord.delta,point,Delta]
    constructor
    · rw [abs_div,abs_of_pos m,div_le_iff₀ m,one_mul]
      exact y
    · rw [abs_div,abs_of_pos m,div_le_iff₀ m,D,D,sub_sub_sub_comm]
      exact (abs_sub _ _).trans (by
          change |after p l (a.cut l n)-after q l (b.cut l n)|+_ ≤ _
          linarith only [u,v₁])
    · rw [abs_div,abs_of_pos m,div_le_iff₀ m]
      simpa only [decide_eq_true_eq] using w
    · rw [← sub_div,abs_div,abs_of_pos m,div_le_iff₀ m]
      refine (abs_sub _ _).trans ?_
      change |a.cut l n-b.cut l n|+_ ≤ _
      linarith only [y,r]
    rw [← sub_div,abs_div,abs_of_pos m,div_le_iff₀ m,sub_sub_sub_comm]
    exact h.length l n

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

open Occupied Distance

variable {l : Bool} {n : ℕ} {A B : Pairing}

/-! Realization of a comparison chord from two stationary roots,
with the preceding profile normalized one index earlier. -/

theorem fitted (h : Root p a) (m : c ∈ Icc 2.54 (band p a l n).c) :
        Fit (decide (n = 0)) (sectionAt p a l n c) :=
    ⟨region h l n m,rel_here h l n,rel_past h l n⟩

theorem light_ray (h : Paired p a q b d) {e : ℝ}
        (m : c ∈ Icc 2.54 (band p a l n).c) (r : e ∈ Icc 2.54 (band q b l n).c) :
        Ray (decide (n = 0)) (sectionAt p a l n c) (sectionAt q b l n e)
            (Distance.scale d n) := by
    have w := scale_pos h.pos n
    refine ⟨fitted h.two r,fitted h.one m,w,rates h l n c e,?_,?_,?_,?_⟩
    · intro x hx
      simp only [Pairing.step,speed,Delta,abs_div,abs_of_pos w,div_le_iff₀ w]
      exact rel_speed h.toPair l n hx
    · intro x hx
      simp only [Pairing.step,speed,Delta,abs_div,abs_of_pos w,div_le_iff₀ w]
      cases n with
      | zero =>
          simp only [sectionAt,Chart.prev,a.start,b.start,Distance.scale,pow_zero,one_mul]
          exact fifth_speed h l hx
      | succ n =>
          change |rel p l (a.cut l n) (a.cut l (n+1)) x-
              rel q l (b.cut l n) (b.cut l (n+1)) x| ≤ hereCap x/24*Distance.scale d (n+1)
          rw [scale_succ]
          exact (rel_speed h.toPair l n hx).trans_eq (by ring)
    · exact (((rel_here h.one l n).cont.sub (rel_here h.two l n).cont).div_const _)
    exact (((rel_past h.one l n).cont.sub (rel_past h.two l n).cont).div_const _)

def Pairing.current (A : Pairing) (x : ℝ) := read (A.atPoint.now x) A.now

def Pairing.earlier (A : Pairing) (x : ℝ) := read (A.atPoint.past x) A.past

def Pairing.currentRate (A V : Pairing) (x : ℝ) :=
    change (A.atPoint.now x) (V.atPoint.now 0) A.now V.now

def Pairing.earlierRate (A V : Pairing) (x : ℝ) :=
    change (A.atPoint.past x) (V.atPoint.past 0) A.past V.past

theorem current_range {V : Pairing} (h : Fit i A) (k : Motion i V) (x : ℝ) :
        Range (A.atPoint.now x) (V.atPoint.now 0) .here
            (A.current x).m (A.currentRate V x) :=
    range _ h.domain.pos.2.2 h.now k.cn (fun _ e => k.now _ e.1)

theorem earlier_range {V : Pairing} (h : Fit i A) (k : Motion i V) (x : ℝ) :
        Range (A.atPoint.past x) (V.atPoint.past 0) (baseLane i)
            (A.earlier x).m (A.earlierRate V x) :=
    range _ h.domain.pos.2.1 h.past k.cp (fun _ e => k.past _ e.1)

theorem Ray.now (h : Ray i A B t) (x : ℝ) :
        Transport (fun z => (A.slide B t z).atPoint.now x) ((A.step B t).atPoint.now 0)
            (fun z => (A.slide B t z).now) (A.step B t).now :=
    transports h.finish.now.cont h.begin.now.cont t (now_move _ _ t x)

theorem Ray.past (h : Ray i A B t) (x : ℝ) :
        Transport (fun z => (A.slide B t z).atPoint.past x) ((A.step B t).atPoint.past 0)
            (fun z => (A.slide B t z).past) (A.step B t).past :=
    transports h.finish.past.cont h.begin.past.cont t (past_move _ _ t x)

end Lateral.Ribbon

end

end Witsenhausen.Anchor
