import AnchorLogTransport
import AnchorProfileCell

/-! Current-band means at a fixed offset from the outgoing action.
Holding this offset fixed removes the motion of the observation. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

def single (A : Pairing) (x : ℝ) :=
    (read (A.atPoint.alone x) A.now).m

def singleRate (A V : Pairing) (x : ℝ) :=
    (change (A.atPoint.alone x) (V.atPoint.alone 0) A.now V.now).dm

theorem now_at (w : Coord) (x : ℝ) : w.now (-w.c-x) = w.alone x := by
    simp [Coord.now,Coord.alone]

theorem now_flip (w : Coord) (x : ℝ) : (w.alone 0).left (-x) = w.alone x := by
    simp [Coord.alone,Frame.left]

theorem single_cont (a : Fit i A) : Continuous (single A) := by
    have y := (shift_cont a.now.cont (A.atPoint.alone 0) a.domain.pos.2.2).comp
        (continuous_id' (X := ℝ)).neg
    simp only [comp_def,now_flip] at y
    exact y

theorem single_rate_cont (a : Fit i A) (k : Motion i V) : Continuous (singleRate A V) := by
    have y := (dm_cont a.now.cont k.cn (A.atPoint.alone 0) (V.atPoint.alone 0)
        a.domain.pos.2.2).comp (continuous_id' (X := ℝ)).neg
    simp only [comp_def,now_flip] at y
    exact y

theorem single_range (a : Fit i A) (k : Motion i V) (x : ℝ) :
        Range (A.atPoint.alone x) (V.atPoint.alone 0) .here (single A x)
            (change (A.atPoint.alone x) (V.atPoint.alone 0) A.now V.now) :=
    range _ a.domain.pos.2.2 a.now k.cn (fun _ e => k.now _ e.1)

theorem Fit.single_cap (a : Fit i A) (r : ProfileCells) (x : ℝ) :
        single A x ∈ Icc 0 (0.107*A.atPoint.D) := by
    have y := (a.means r (-A.atPoint.c-x)).now
    rw [Pairing.current,now_at] at y
    exact y

theorem single_tangent (a : Fit i A) (k : Motion i V) (x : ℝ) :
        singleRate A V x = (A.currentRate V (-A.atPoint.c-x)).dm +
            V.atPoint.c*cov (A.atPoint.alone x) A.now A.now := by
    rw [singleRate,Pairing.currentRate,now_at,
        velocity_id _ _ a.now.cont k.cn a.domain.pos.2.2,
        velocity_id _ (V.atPoint.now 0) a.now.cont k.cn a.domain.pos.2.2]
    simp only [Coord.now,Coord.alone]
    ring

theorem variance_cap (a : Fit i A) (x : ℝ) :
        |cov (A.atPoint.alone x) A.now A.now| ≤ A.atPoint.D^2 := by
    let w := A.atPoint.alone x
    have u : 0 < w.span := a.domain.pos.2.2
    have y := cov_nonneg (w := w) a.now u a.now.cont (a.now.ordered.monotoneOn _)
    have p := law_pos (w := w) u a.now.cont
    have q : avg w A.now A.now = (read w A.now).m := rfl
    rw [abs_of_nonneg y,cov,q]
    refine (sub_le_self _ (mul_self_nonneg _)).trans ?_
    rw [← Weight.const p (A.atPoint.D^2)]
    apply Weight.mono p (a.now.cont.mul a.now.cont) continuous_const
    intro z hz
    have d := a.now.cap hz.1
    have k : z ≤ A.atPoint.V-A.atPoint.T := hz.2
    have i : A.now z ≤ A.atPoint.D := by
        linarith only [k,d.2,a.domain.extent,a.domain.lower]
    exact (mul_self_le_mul_self d.1 i).trans_eq (sq _).symm

/-! Dominated derivative for the tilted current-band mean at fixed
observation. No test of the optimizer is needed for domination. -/

theorem Ray.single (h : Ray i A B t) (r : ProfileCells) :
        Column t (fun z => Ribbon.single (A.slide B t z))
            (fun z => singleRate (A.slide B t z) (A.step B t)) := by
    let V := A.step B t
    let M := ceiling A B
    let H := fun x : ℝ => M+|x|
    have m : 0 < M := lt_of_lt_of_le h.finish.domain.pos.1 (le_max_left _ _)
    refine ⟨⟨fun z e => (single_cont (h.fit e)).measurable,_,
        moderate_const (0.107*M),?_⟩,⟨fun z e => (single_rate_cont (h.fit e) h.speed).measurable,
        fun x => (0.75+0.07*|V.atPoint.c|)*(1+3*H x+(1+M*H x)^2)+|V.atPoint.c| * M^2,
        by unfold H; fun_prop,?_⟩,?_⟩
    · intro z e x
      have w := (h.fit e).single_cap r x
      rw [abs_of_nonneg w.1]
      exact w.2.trans (mul_le_mul_of_nonneg_left (h.top e) (by norm_num))
    · intro z e x
      have a := h.fit e
      let L := A.slide B t z
      let y := -L.atPoint.c-x
      have d : L.atPoint.D ≤ M := h.top e
      have q : |y| ≤ H x := by
          refine (abs_sub _ _).trans ?_
          rw [abs_neg,abs_of_nonneg (show 0 ≤ L.atPoint.c from
              le_trans (by norm_num) a.domain.angle.1)]
          exact add_le_add (by linarith only [a.domain.angle.2,d,m]) le_rfl
      rw [single_tangent a h.speed]
      refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
      · have w := (le_add_of_nonneg_right (abs_nonneg _)).trans (h.high r e y)
        refine w.trans ?_
        change (0.75+0.07*|V.atPoint.c|)*(1+3*|y|+(1+M*|y|)^2) ≤ _
        gcongr
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left ((variance_cap a x).trans
          (pow_le_pow_left₀ a.domain.pos.1.le d 2)) (abs_nonneg _)
    intro z e x
    exact (transports h.finish.now.cont h.begin.now.cont t
        (alone_move A.atPoint B.atPoint t x)).mean (t := z) (h.fit e).domain.pos.2.2

/-! One-band price, force and test force. The last integrand is
at a fixed observation and includes the Gaussian change of density. -/

def atForce (u x m : ℝ) := force (u-x) (u-m)*Anchor.tilt u x

def onePacket (u x m : ℝ) : Packet := ⟨m^2,atForce 0 x m,atForce u x m⟩

def atRate (u x m v : ℝ) := ((u-x)*(2*(u-m)*(-v))-2*(-v))*Anchor.tilt u x

def oneRate (u x m v : ℝ) : Packet := ⟨2*m*v,atRate 0 x m v,atRate u x m v⟩

def evaluate (u : ℝ) (f : ℝ → ℝ) (x : ℝ) := onePacket u x (f x)

def estimate (u : ℝ) (f g : ℝ → ℝ) (x : ℝ) := oneRate u x (f x) (g x)

variable {F G : ℝ → ℝ → ℝ}

theorem Column.fixed_left (a : Column t F G) (m : Moderate f) :
        Column t (fun z x => f x*F z x) (fun z x => f x*G z x) :=
    ⟨(Guard.function _ m).mul a.val,(Guard.function _ m).mul a.rate,
        fun z e x => (a.point z e x).const_mul _⟩

theorem Column.fixed_right (a : Column t F G) (m : Moderate f) :
        Column t (fun z x => F z x*f x) (fun z x => G z x*f x) :=
    ⟨a.val.mul (Guard.function _ m),a.rate.mul (Guard.function _ m),
        fun z e x => (a.point z e x).mul_const _⟩

theorem Column.force (a : Column t F G) (u : ℝ) :
        Column t (fun z x => atForce u x (F z x)) (fun z x => atRate u x (F z x) (G z x)) :=
    let y := a.minus u
    ((y.sq.fixed_left ((moderate_const u).sub moderate_id)).sub (y.scale 2)).fixed_right
        (moderate_tilt u)

theorem Column.packet (a : Column t F G) (u : ℝ) (e : z ∈ Icc 0 t) :
        finite (evaluate u (F z)) ∧ finite (estimate u (F z) (G z)) :=
    let y := a.force 0
    let w := a.force u
    ⟨⟨(a.sq.val.moderate e).integrable 0 1,(y.val.moderate e).integrable 0 1,
        (w.val.moderate e).integrable 0 1⟩,
        ⟨(a.sq.rate.moderate e).integrable 0 1,(y.rate.moderate e).integrable 0 1,
        (w.rate.moderate e).integrable 0 1⟩⟩

def one (A : Pairing) (u : ℝ) := collect (evaluate u (single A))
def oneDrift (A V : Pairing) (u : ℝ) := collect (estimate u (single A) (singleRate A V))

end Lateral.Ribbon

namespace Lateral.Ribbon

namespace Single

open Decay

variable {w v : Coord} {i : Bool} {m n x y u z t q a b r M G D X : ℝ}
    {h : Moments} {f g : ℝ → ℝ}

/-! Scaled displacement and velocity on a single band. Inside a
noise cell keep its exact exponential rate. Outside 9 split at
0.225 times the physical threshold. -/

def level (q x : ℝ) := q+x/40
def speed (q x : ℝ) := 1/25-level q x/23
def maximum (q x : ℝ) := (1/speed q x)/23

def derivative (q x : ℝ) := motion .here (40*speed q x) (1/speed q x)
    (Decay.weight (40*speed q x) 7.24) (level q x) 1 0 25

structure Cap (T m r M G : ℝ) : Prop where
    nonneg : 0 ≤ m
    level : T*m ≤ M
    change : T*|r| ≤ G

theorem rate (d : q ≤ 0.0162) (e : X ≤ 9) : 1 < 40*speed q X := by
    unfold speed level
    linarith only [d,e]

theorem speed_control (a : Domain i w) (d : q ≤ 0.0162) (e : X ≤ 9)
        (g : |y| ≤ level q X*w.T) :
        Control .here w.T (β (w.alone y).start (w.alone y).obs)
            (w.alone y).span (40*speed q X) (1/speed q X)
            (Decay.weight (40*speed q X) 7.24) := by
    have j := rate d e
    have k : 0 < speed q X := by linarith only [j]
    have l : max y 0 ≤ level q X*w.T :=
        max_le ((le_abs_self _).trans g) ((abs_nonneg _).trans g)
    have h : w.T*speed q X ≤ β (w.alone y).start (w.alone y).obs := by
        simp only [speed,β,Coord.alone]
        linarith only [l]
    refine ⟨by linarith only [a.front],a.next,by linarith only [j],
        (mul_le_mul_of_nonneg_right a.front k.le).trans h,?_,by norm_num [base],le_rfl,?_⟩
    · rw [one_div,inv_mul_eq_div,le_div_iff₀ k]
      exact h
    rw [Decay.weight,Real.exp_lt_one_iff]
    linarith only [j]

theorem on_cell (a : Domain i w) (b : Rates i v) (d : q ≤ 0.0162) (e : X ≤ 9)
        (g : |y| ≤ level q X*w.T) (k : Check (w.alone y) .here m h) :
        Cap w.T m (h.rates (w.alone y) (v.alone 0) m).dm
            (maximum q X) (derivative q X) := by
    have c := speed_control a d e g
    exact ⟨k.lower,c.amount k rfl rfl,
        c.change k rfl rfl g b.main (show |(v.alone 0).obs| ≤ 0 from abs_zero.le) b.length⟩

theorem plateau (a : Domain i w) (b : Rates i v) (e : |y| ≤ 0.2412*w.T)
        (k : Check (w.alone y) .here m h) :
        Cap w.T m (h.rates (w.alone y) (v.alone 0) m).dm 2 5 := by
    have z := speed_control a (le_refl 0.0162) (le_refl 9)
        (show |y| ≤ level 0.0162 9*w.T by unfold level; linarith only [e])
    have q : Control .here w.T (β (w.alone y).start (w.alone y).obs)
            (w.alone y).span (40*speed 0.0162 9) (1/speed 0.0162 9) 0.0002 := by
        refine ⟨z.positive,z.wide,z.slow,z.rate,z.scale,z.flat,?_,by norm_num⟩
        rw [Decay.weight,neg_mul]
        apply Budget.discount 8 0.54 <;> norm_num [speed,level]
    refine ⟨k.lower,(q.amount k rfl rfl).trans ?_,
        (q.change k rfl rfl e b.main
            (show |(v.alone 0).obs| ≤ 0 from abs_zero.le) b.length).trans ?_⟩ <;>
        norm_num [motion,Decay.profile,Decay.base,Decay.slope,edge,cost₀,cost₁,cost₂,speed,level]

theorem outside (a : Domain i w) (b : Rates i v) (e : 9 ≤ X) (d : 0.225*w.T < X)
        (l : |y| ≤ 1.073*X) (k : Check (w.alone y) .here m h) :
        Cap w.T m (h.rates (w.alone y) (v.alone 0) m).dm (X^2) (2*X^3) := by
    have u : (w.alone y).span ≤ 1.66*X := by
        simp only [Coord.alone]
        linarith only [a.frame,d,e]
    have r : (w.alone y).span/23 ≤ 0.073*X := by linarith only [u,e]
    have f := wide_movement (M := v.alone 0) k a.pos.2.2
        (by simp only [Coord.alone]; linarith only [a.front])
        u r (current_cap _) b.main b.length l (show |(v.alone 0).obs| ≤ 0 from abs_zero.le)
    have t := pow_le_pow_left₀ (by norm_num) e 2
    have j : |(h.rates (w.alone y) (v.alone 0) m).dm| ≤ 0.45*X^2 := by
        unfold wide at f
        linarith only [t,f]
    have g : w.T ≤ X/0.225 := by rw [le_div_iff₀ (by norm_num)]; linarith only [d]
    have c : 0 ≤ w.T := by linarith only [a.front]
    have p : 0 ≤ X := by linarith only [e]
    refine ⟨k.lower,?_,?_⟩
    · refine (mul_le_mul g (k.last.trans (k.high.trans r)) k.lower (by positivity)).trans ?_
      norm_num
      linarith only [sq_nonneg X]
    exact (mul_le_mul g j (abs_nonneg _) (by positivity)).trans_eq (by ring)

end Single

end Lateral.Ribbon

end

end Witsenhausen.Anchor
