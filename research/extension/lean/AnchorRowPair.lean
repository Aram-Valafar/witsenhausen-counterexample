import AnchorDistant
import AnchorRemoteProof

/-! One point of comparison per solution pair. All local, adjacent and
remote differences are taken in the same order and at the same argument. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.RowProof

open Ribbon Distant Distance Occupied

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ} {i : Bool}
variable {d t x y z u v w c e : ℝ}
variable {A B : Pairing} {j k : Triple} {g f : ℝ → ℝ}

structure Tests : Prop where
    one : OneCells
    two : AdjacentCells

structure Meeting (i : Bool) (A B : Pairing) (f g : ℝ → ℝ) (t x v w : ℝ) : Prop where
    ray : Ray i A B t
    reach : Reach A B (min v w)
    width : min v w ≤ x/23
    first : Contact A f x (min v w) v
    second : Contact B g x (min v w) w
    one : OneSecants A B t (min v w)
    fees : ∀ o, Payable (min v w) t o
        (residual f A (min v w) o) (residual g B (min v w) o)
    left : Receipt A f x (min v w)
    right : Receipt B g x (min v w)

theorem meet (s : Tests) (h : Ray i A B t) (r : Reach A B (min v w))
        (a : v ≤ x/23) (b : w ≤ x/23)
        (p : Contact A f x (min v w) v) (q : Contact B g x (min v w) w)
        (m : ∀ o, Payable (min v w) t o
            (residual f A (min v w) o) (residual g B (min v w) o)) :
        Meeting i A B f g t x v w := by
    have e := right_mem_Icc.mpr h.pos.le
    have i := left_mem_Icc.mpr h.pos.le
    have p₀ := h.one profileCells s.one r e
    have q₀ := h.one profileCells s.one r i
    have p₁ := h.price_bounds s.two (r.allowed h) e
    have q₁ := h.price_bounds s.two (r.allowed h) i
    rw [Pairing.end A B h.pos] at p₀ p₁
    rw [Pairing.begin] at q₀ q₁
    exact ⟨h,r,(min_le_left v w).trans a,p,q,h.within_band profileCells s.one r,m,
        issue h.finish profileCells p ⟨r.pos,min_le_left _ _⟩ a p₀ p₁
            (m .start).first (m .change).first,
        issue h.begin profileCells q ⟨r.pos,min_le_right _ _⟩ b q₀ q₁
            (m .start).second (m .change).second⟩

theorem at_point (h : Paired p a q b d) (s : Tests)
        (m : Spot p a l n c) (k : Spot q b l n e)
        (i : x ∈ Icc 0 (a.len l n)) (j : x ∈ Icc 0 (b.len l n)) :
        Meeting (decide (n = 0)) (sectionAt p a l n c) (sectionAt q b l n e)
            (actual p a l n) (actual q b l n) (Distance.scale d n) x
            (displacement p a l n x) (displacement q b l n x) := by
    let v := displacement p a l n x
    let w := displacement q b l n x
    have a₀ := disp h.one l n i
    have b₀ := disp h.two l n j
    have r : Reach (sectionAt p a l n c) (sectionAt q b l n e) (min v w) :=
        ⟨le_min a₀.1 b₀.1,(min_le_left v w).trans
            (a₀.2.trans (div_le_div_of_nonneg_right i.2 (by norm_num))),
            (min_le_right v w).trans
            (b₀.2.trans (div_le_div_of_nonneg_right j.2 (by norm_num)))⟩
    exact meet s (light_ray h m.member k.member) r a₀.2 b₀.2
        (contact h.one l n c i ⟨r.pos,min_le_left _ _⟩)
        (contact h.two l n e j ⟨r.pos,min_le_right _ _⟩)
        (refund_bound h remoteCells m k r)

def extra (A B : Pairing) (f g : ℝ → ℝ) (t u : ℝ) :=
    -Delta t (one A u).j (one B u).j-
        Delta t (residual f A u .start) (residual g B u .start)

theorem Meeting.extra (h : Meeting i A B f g t x v w) :
        |RowProof.extra A B f g t (min v w)| ≤ 0.073 := by
    have k := (h.fees .start).secant
    simp only [refund,Bill.limit] at k
    unfold RowProof.extra
    exact (abs_sub _ _).trans (by rw [abs_neg]; linarith only [h.one.start,k])

theorem Meeting.delta (h : Meeting i A B f g t x v w) :
        Delta t (power A) (power B) =
        Delta t (valueF f 0) (valueF g 0) + RowProof.extra A B f g t (min v w) := by
    rw [h.left.start,h.right.start]
    change _ = _ + (-Delta t (valueF (single A) 0) (valueF (single B) 0)-_)
    unfold Delta
    ring

end Lateral.RowProof

namespace Lateral.RowProof

open Ribbon Distant Distance Occupied

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ} {i : Bool}
variable {d t x y z u v w c e : ℝ}
variable {A B : Pairing} {j k : Triple} {g f : ℝ → ℝ}

variable (h : Meeting i A B f g t x v w)

open Tail

/-! The product difference assigns the smaller multiplier to the
variation in the ratio. Its other coefficient is the larger ratio defect. -/

def withinChange (A B : Pairing) (t u : ℝ) :=
    |Delta t ((one A u).p-(one A u).j) ((one B u).p-(one B u).j)|

def outsideChange (A B : Pairing) (f g : ℝ → ℝ) (t u : ℝ) :=
    |Delta t (residual f A u .change) (residual g B u .change)|

def defectMax (A B : Pairing) (u : ℝ) :=
    max (1-fraction A u) (1-fraction B u)

def rateBound (A B : Pairing) (t u : ℝ) :=
    strength (nearGap A B*(A.step B t).atPoint.c)*min u 0.21

theorem debit {P R U V : ℝ} (p : 0 ≤ P) (q : 0 ≤ R) (i : U ≤ 1) (j : V ≤ 1) (t : ℝ) :
        |Delta t (P*(1-U)) (R*(1-V))| ≤
        |Delta t P R| * max (1-U) (1-V) + min P R * |Delta t U V| := by
    rcases le_total P R with k|k
    · rw [min_eq_left k,show Delta t (P*(1-U)) (R*(1-V)) =
          Delta t P R*(1-V)-P*Delta t U V by unfold Delta; ring]
      exact (abs_sub _ _).trans (by
          rw [abs_mul,abs_mul,abs_of_nonneg p,abs_of_nonneg (sub_nonneg.mpr j)]
          exact add_le_add (mul_le_mul_of_nonneg_left (le_max_right _ _) (abs_nonneg _)) le_rfl)
    rw [min_eq_right k,show Delta t (P*(1-U)) (R*(1-V)) =
        Delta t P R*(1-U)-R*Delta t U V by unfold Delta; ring]
    exact (abs_sub _ _).trans (by
        rw [abs_mul,abs_mul,abs_of_nonneg q,abs_of_nonneg (sub_nonneg.mpr i)]
        exact add_le_add (mul_le_mul_of_nonneg_left (le_max_left _ _) (abs_nonneg _)) le_rfl)

theorem strength_pos (x : ℝ) : 0 ≤ strength x := by unfold strength profiles; positivity

theorem Receipt.pos {A : Pairing} (k : Receipt A f x u) (a : Fit i A) : 0 < power A :=
    (mul_pos low_pos a.domain.pos.1).trans_le k.price.1

theorem Receipt.high {A : Pairing} (k : Receipt A f x u) (a : Fit i A) :
        power A ≤ 0.04417*A.atPoint.D :=
    k.price.2.trans (mul_le_mul_of_nonneg_right (by norm_num [highPrice]) a.domain.pos.1.le)

namespace Meeting

include h

theorem product (r : AdjacentCells) :
        let u := min v w
        |Delta t (power A*(1-fraction A u)) (power B*(1-fraction B u))| ≤
            |Delta t (power A) (power B)| * defectMax A B u + rateBound A B t u := by
    intro u
    have a₀ := h.left.pos h.ray.finish
    have b₀ := h.right.pos h.ray.begin
    have m : min (power A) (power B) ≤ 0.04417*nearGap A B := by
        rw [nearGap,mul_min_of_nonneg _ _ (show (0:ℝ) ≤ 0.04417 by norm_num)]
        exact min_le_min (h.left.high h.ray.finish) (h.right.high h.ray.begin)
    refine (debit a₀.le b₀.le (sub_nonneg.mp h.left.ratio.1)
        (sub_nonneg.mp h.right.ratio.1) t).trans (add_le_add le_rfl ?_)
    exact h.ray.ratio_secant r (h.reach.allowed h.ray) (le_min a₀.le b₀.le) m

theorem lower :
        1.85*(|v-w|/t) ≤ |Delta t (gradient f x (min v w)) (gradient g x (min v w))| := by
    rw [Delta,abs_div,abs_of_pos h.ray.pos,← mul_div_assoc]
    apply div_le_div_of_nonneg_right _ h.ray.pos.le
    rcases le_total v w with e|e
    · have k := h.second.bound
      rw [min_eq_left e] at k
      rw [h.first.eq (min_eq_left e),min_eq_left e,abs_of_nonpos (sub_nonpos.mpr e)]
      linarith only [k,le_abs_self (0-gradient g x v)]
    have k := h.first.bound
    rw [min_eq_right e] at k
    rw [h.second.eq (min_eq_right e),min_eq_right e,abs_of_nonneg (sub_nonneg.mpr e)]
    linarith only [k,neg_le_abs (gradient f x w-0)]

theorem shape (r : AdjacentCells) :
        let u := min v w
        1.85*(|v-w|/t) ≤ withinChange A B t u + outsideChange A B f g t u +
            |Delta t (power A) (power B)| * defectMax A B u + rateBound A B t u := by
    intro u
    refine h.lower.trans ?_
    let i₀ := Delta t ((Ribbon.one A u).p-(Ribbon.one A u).j)
        ((Ribbon.one B u).p-(Ribbon.one B u).j)
    let j₀ := Delta t (residual f A u .change) (residual g B u .change)
    let p₀ := Delta t (power A*(1-fraction A u)) (power B*(1-fraction B u))
    have e : Delta t (gradient f x (min v w)) (gradient g x (min v w)) =
            p₀-(i₀+j₀) := by
        rw [h.left.grad,h.right.grad]
        unfold i₀ j₀ p₀ u Delta
        ring
    rw [e]
    exact (abs_sub _ _).trans ((add_le_add (h.product r) (abs_add_le i₀ j₀)).trans_eq
        (by unfold withinChange outsideChange i₀ j₀ u; ring))

end Meeting

end Lateral.RowProof

namespace Lateral.RowProof

open Ribbon Distant Distance Occupied

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ} {i : Bool}
variable {d t x y z u v w c e : ℝ}
variable {A B : Pairing} {j k : Triple} {g f : ℝ → ℝ}

variable (h : Meeting i A B f g t x v w)

open Tail

/-! Near the origin the change is linear in the offset. Beyond eight
we charge the two endpoint forces and the two initial values separately. -/

theorem change_bound {a b c d t : ℝ} :
        |Delta t (a-b) (c-d)| ≤ |Delta t a c| + |Delta t b d| := by
    rw [show Delta t (a-b) (c-d) = Delta t a c-Delta t b d by unfold Delta; ring]
    exact abs_sub _ _

theorem difference (g : ℝ → ℝ) (A : Pairing) (u : ℝ) :
        residual g A u .change = residual g A u .force - residual g A u .start := by
    simp only [Distant.residual,quote,Item.read]
    ring

namespace Meeting

include h

theorem short (e : x ≤ 8) :
        let u := min v w
        withinChange A B t u ≤ 0.151*u ∧ outsideChange A B f g t u ≤ 0.30*u ∧
        defectMax A B u ≤ 0.24*x ∧
        rateBound A B t u ≤ strength (nearGap A B*(A.step B t).atPoint.c)*u := by
    have i := (h.fees .change).secant
    rw [refund,Bill.limit,if_pos (show min v w ≤ 8/23 by linarith only [h.width,e])] at i
    exact ⟨h.one.change,i,max_le (h.left.short e) (h.right.short e),
        mul_le_mul_of_nonneg_left (min_le_left _ _) (strength_pos _)⟩

theorem long :
        let u := min v w
        withinChange A B t u + outsideChange A B f g t u ≤ 0.10+0.20+0.073 ∧
        defectMax A B u ≤ 1 ∧
        rateBound A B t u ≤ 0.21*strength (nearGap A B*(A.step B t).atPoint.c) := by
    intro u
    refine ⟨?_,max_le h.left.ratio.2 h.right.ratio.2,?_⟩
    · have f := (h.fees .force).secant
      have r := (h.fees .start).secant
      simp only [refund,Bill.limit] at f r
      unfold withinChange outsideChange
      rw [difference,difference]
      refine (add_le_add change_bound change_bound).trans ?_
      unfold u
      linarith only [f,r,h.one.force,h.one.start]
    unfold rateBound
    rw [mul_comm (0.21:ℝ)]
    exact mul_le_mul_of_nonneg_left (min_le_right _ _) (strength_pos _)

end Meeting

end Lateral.RowProof

namespace Lateral.RowProof

open Ribbon Distant Distance Occupied

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ} {i : Bool}
variable {d t x y z u v w c e : ℝ}
variable {A B : Pairing} {j k : Triple} {g f : ℝ → ℝ}

variable (h : Meeting i A B f g t x v w)

/-! Taking logarithms and differencing a product give two different
means of exactly the same physical prices. -/

def avg (x y : ℝ) := (x+y)/2

theorem log_power (p : 0 < A.atPoint.D) (a : 0 < Ribbon.amount A) :
        Real.log (power A) = 2*Real.log A.atPoint.D + Real.log (phi 0)
            - A.atPoint.c^2/2 + Real.log (Ribbon.amount A) := by
    rw [power,gainSize,Real.log_mul (mul_pos (pow_pos p 2) (phi_pos _)).ne' a.ne',
        Real.log_mul (pow_pos p 2).ne' (phi_pos _).ne',Real.log_pow,phi_exp A.atPoint.c,
        Real.log_mul (phi_pos _).ne' (Real.exp_pos _).ne',Real.log_exp]
    push_cast
    ring

namespace Meeting

include h

theorem likelihood :
        lowPrice*logMean A.atPoint.D B.atPoint.D ≤ logMean (power A) (power B) ∧
        logMean (power A) (power B) ≤ highPrice*logMean A.atPoint.D B.atPoint.D := by
    have a := h.ray.finish.domain.pos.1
    have b := h.ray.begin.domain.pos.1
    rw [← logMean_scale low_pos a b,← logMean_scale high_pos a b]
    exact ⟨logMean_order (mul_pos low_pos a) (mul_pos low_pos b)
        h.left.price.1 h.right.price.1, logMean_order
        (h.left.pos h.ray.finish) (h.right.pos h.ray.begin) h.left.price.2 h.right.price.2⟩

theorem price_avg :
        |avg (power A) (power B)| ≤ highPrice*avg A.atPoint.D B.atPoint.D := by
    rw [abs_of_pos (show 0 < avg (power A) (power B) from
        half_pos (add_pos (h.left.pos h.ray.finish) (h.right.pos h.ray.begin)))]
    unfold avg
    linarith only [h.left.price.2,h.right.price.2]

theorem log_eq :
        let r := (A.step B t).atPoint
        let L := logMean A.atPoint.D B.atPoint.D
        Delta t (power A) (power B)/logMean (power A) (power B) =
            2*r.D/L - avg A.atPoint.c B.atPoint.c*r.c +
            Delta t (Real.log (Ribbon.amount A)) (Real.log (Ribbon.amount B)) := by
    intro r L
    have a := h.ray.finish.domain.pos.1
    have b := h.ray.begin.domain.pos.1
    rw [← log_delta (h.left.pos h.ray.finish) (h.right.pos h.ray.begin),
        log_power a h.left.positive,log_power b h.right.positive,
        mul_div_assoc,show r.D/L = _ from (log_delta a b t).symm]
    change _ = _ - _ * Delta t A.atPoint.c B.atPoint.c + _
    unfold Delta avg
    ring

theorem risk_eq :
        let u := min v w
        Delta t (valueR f) (valueR g) =
            Delta t (Ribbon.one A u).q (Ribbon.one B u).q +
            Delta t (residual f A u .risk) (residual g B u .risk) +
            avg (power A) (power B) * Delta t (Ribbon.omega A) (Ribbon.omega B) +
            avg (Ribbon.omega A) (Ribbon.omega B)*Delta t (power A) (power B) := by
    rw [h.left.risk,h.right.risk]
    unfold avg Delta
    ring

end Meeting

end Lateral.RowProof

namespace Lateral.RowProof

open Ribbon Distant Distance Occupied

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ} {i : Bool}
variable {d t x y z u v w c e : ℝ}
variable {A B : Pairing} {j k : Triple} {g f : ℝ → ℝ}

/-! Use the actual equal-likelihood crossing, with the two pressure
bounds inherited from the upper bracket. -/

structure Crossing (A : Pairing) : Prop where
    balance : Ribbon.contact A
    press : A.atPoint.T/25 ≤ 0.60*(A.atPoint.D-A.atPoint.c)
    linear : A.atPoint.T/25 ≤ 0.684*A.atPoint.D-1.315*A.atPoint.c

theorem spot_eq (h : Root p a) (r : Brackets) (m : Spot p a l n c) :
        Crossing (sectionAt p a l n c) := by
    let j := band p a l n
    have z : Zone j := root_zone h l n
    have a : c ≤ j.c := m.member.2
    refine ⟨at_crossing z (rel_here h l n) (rel_past h l n) ?_,?_,?_⟩
    · have y := m.light
      unfold Lit pastMass nowMass at y
      simp only [Pairing.earlier,Pairing.current,Coord.past,Coord.now,sectionAt,point,
          sub_zero] at y
      exact y
    · have k : 0 < 25*(j.D-j.c) := by linarith only [z.here.distance.1,z.here.cross.2.1]
      change j.T/25 ≤ 0.60*(j.D-c)
      linarith only [(div_le_iff₀ k).mp z.here.cross.2.2,a]
    change j.T/25 ≤ 0.684*j.D-1.315*c
    linarith only [r.linear j z,a]

theorem midpoint_gap (x y : ℝ) : min x y ≤ avg x y := by
    unfold avg
    linarith only [min_le_left x y,min_le_right x y]

theorem earlier {P : ℝ} (a : |P| ≤ (if i then 0.0068 else 1/24)) : |P| ≤ 1/24 :=
    a.trans (by split <;> norm_num)

theorem Crossing.pair (m : Fit i A) (k : Fit i B) :
        2.54 ≤ (A.atPoint.c+B.atPoint.c)/2 ∧ 0 ≤ A.atPoint.T/25+B.atPoint.T/25 := by
    constructor
    · linarith only [m.domain.angle.1,k.domain.angle.1]
    linarith only [m.domain.front,k.domain.front]

theorem omega_avg {x y : ℝ} (a : x ∈ Icc (-0.004:ℝ) 0.44)
        (b : y ∈ Icc (-0.004:ℝ) 0.44) : -0.004 ≤ avg x y ∧ avg x y ≤ 0.44 := by
    unfold avg
    constructor <;> linarith only [a.1,a.2,b.1,b.2]

end Lateral.RowProof

namespace Lateral.RowProof

open Ribbon Distant Distance Occupied

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ} {i : Bool}
variable {d t x y z u v w c e : ℝ}
variable {A B : Pairing} {j k : Triple} {g f : ℝ → ℝ}

variable (h : Meeting i A B f g t x v w)

/-! Assemble all coordinates in an oriented secant before identifying
the orientation selected by the supremum norm. -/

include h

theorem assemble (s : Tests) (a : Crossing A) (b : Crossing B)
        (U V p e : ℝ) (prev : |V| ≤ if i then 0.0068 else 1/24)
        (eq : (A.step B t).atPoint.D = U-V)
        (initial : Delta t (valueF f 0) (valueF g 0) = 0.08*(U-(A.step B t).atPoint.T))
        (shift : 0.41 ≤ p ∧ p ≤ 0.55) (width : e ∈ Icc (0:ℝ) 0.054)
        (tie : |avg A.atPoint.D B.atPoint.D*((1-e)*(A.step B t).atPoint.T-p*U) -
            Delta t (valueR f) (valueR g)/0.08| ≤ 0.147*avg A.atPoint.D B.atPoint.D) :
        Nonempty (Secants U (A.step B t).atPoint.T x (|v-w|/t)) := by
    let u := min v w
    obtain ⟨r⟩ := h.ray.errors s.two
    obtain ⟨c,m⟩ := Crossing.pair h.ray.finish h.ray.begin
    have force := h.delta
    rw [initial] at force
    change Delta t (power A) (power B) = 0.08*(U-(A.step B t).atPoint.T) +
        extra A B f g t u at force
    have R := (h.fees .risk).secant
    simp only [refund,Bill.limit] at R
    refine ⟨{
        prev := V
        C := (A.step B t).atPoint.c
        d := nearGap A B
        D := logMean A.atPoint.D B.atPoint.D
        P := logMean (power A) (power B)
        Δ := avg A.atPoint.D B.atPoint.D
        Pavg := avg (power A) (power B)
        c₁ := A.atPoint.c
        c₂ := B.atPoint.c
        t₁ := A.atPoint.T/25
        t₂ := B.atPoint.T/25
        d₁ := A.atPoint.D
        d₂ := B.atPoint.D
        ec := r.ec
        eD := r.eD
        em := r.em
        F := extra A B f g t u
        ω := avg (Ribbon.omega A) (Ribbon.omega B)
        dω := Delta t (Ribbon.omega A) (Ribbon.omega B)
        r := Delta t (valueR f) (valueR g)
        A := Delta t (one A u).q (one B u).q
        E := Delta t (residual f A u .risk) (residual g B u .risk)
        p := p
        e := e
        z := u
        a := withinChange A B t u
        b := outsideChange A B f g t u
        Q := defectMax A B u
        K := rateBound A B t u
        previous := earlier prev
        gap := h.ray.min_gap
        logMean := logMean_min h.ray.finish.domain.pos.1 h.ray.begin.domain.pos.1
        arithmetic := midpoint_gap _ _
        crossing := c
        mean := by unfold avg; ring
        sum_nonneg := m
        first := a.press
        second := b.press
        first_linear := a.linear
        second_linear := b.linear
        motion := h.ray.angle crossCell prev a.balance b.balance eq
        likelihood := h.likelihood
        average := h.price_avg
        cross_error := r.c.2
        gap_error := r.d
        force := h.extra
        log := ?_
        mass := r.m
        ratio := omega_avg h.left.omega h.right.omega
        change := h.ray.omega_secant s.two
        local_error := h.one.risk
        remote_error := R
        risk := ?_
        shift := shift
        width := width
        tie := tie
        span := h.width
        weight := le_max_of_le_left h.left.ratio.1
        short := h.short
        long := fun _ => h.long
        shape := ?_ }⟩
    · rw [← force,h.log_eq,← eq]
      unfold avg
      linarith only [r.eq]
    · rw [← force]
      exact h.risk_eq
    rw [← force]
    exact h.shape s.two

end Lateral.RowProof

end

end Witsenhausen.Anchor
