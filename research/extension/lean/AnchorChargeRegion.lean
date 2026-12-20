import AnchorChargeKernel
import AnchorChargeMoments

/-! Apply the four bounds to the old and added means. The dotted
squared-error term uses the incremental mean inside the product. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

variable {S : ℝ → Flux → Flux → Prop} {o : Order}
variable {W : Order → ℝ → ℝ → ℝ}

namespace Front

def y₀ : ℝ := 59/8.4^2+0.107*86+0.23
def z₀ : ℝ := 1.108*90
def flux (p : ℝ) := y₀*p+z₀*(p*(1-p))

structure Inside (E v : ℝ) (f g : Flux) : Prop extends Mix f g where
    unit : 8.4 ≤ E
    mean : |f.mean-v| ≤ 0.055*E
    gap : |g.mean-f.mean| ≤ 1.108*E
    start : |f.rate| ≤ 0.23*E^2
    next : |g.rate| ≤ 59+0.107*86*E^2
    score : |logSpeed g-logSpeed f| ≤ 90*E

namespace Inside

variable (h : Inside E v f g)
include h

theorem period :
        |step true f g| ≤ E^2*flux (share f g) := by
    have k := (abs_sub g.rate f.rate).trans (add_le_add h.next h.start)
    have e : |g.rate-f.rate| ≤ y₀*E^2 := by
        unfold y₀
        linarith only [k,pow_le_pow_left₀ (by norm_num) h.unit 2]
    exact (h.drift e h.gap h.score).trans_eq (by unfold flux z₀; ring)

theorem valued {s : ℝ} (p : Powers (share f g) s) (e : 0 ≤ s) :
        scale false * |step false f g| ≤ s*(44.87*E^2) ∧
        scale false * |square false f g v| ≤ s*(39.73*E^3) := by
    have k := h.unit
    have i : 0 ≤ E := by linarith only [k]
    have q := h.movement h.gap
    have j := undotted q (joint h.mean q) h.mean
    simp only [scale]
    constructor
    · linarith only [q,mul_le_mul_of_nonneg_right p.one i,
          mul_le_mul_of_nonneg_right k (mul_nonneg e i),mul_nonneg e i]
    linarith only [j,mul_le_mul_of_nonneg_right p.one (sq_nonneg E),
        mul_le_mul_of_nonneg_right p.two (sq_nonneg E),
        mul_le_mul_of_nonneg_right k (mul_nonneg e (sq_nonneg E)),mul_nonneg e (sq_nonneg E)]

theorem pathwise {s : ℝ} (p : Powers (share f g) s) (e : 0 ≤ s) :
        scale true * |step true f g| ≤ s*(44.87*E^2) ∧
        scale true * |square true f g v| ≤ s*(39.73*E^3) := by
    have j := h.movement h.gap
    have i : 0 ≤ E := by linarith only [h.unit]
    have u : flux (share f g) ≤ 44.87*s := by
        unfold flux y₀ z₀
        linarith only [p.one,p.mixed,e]
    have b : share f g*flux (share f g) ≤ (0.284*y₀+0.127*z₀)*s := by
        unfold flux y₀ z₀
        linarith only [p.two,p.cubic]
    simp only [scale,one_mul]
    refine ⟨h.period.trans ((mul_le_mul_of_nonneg_left u (sq_nonneg E)).trans_eq (by ring)),?_⟩
    have a := dotted j h.start (joint h.mean j) h.period
    have t := pow_nonneg i 3
    unfold y₀ z₀ at b
    linarith only [a,mul_le_mul_of_nonneg_right p.one t,mul_le_mul_of_nonneg_right u t,
        mul_le_mul_of_nonneg_right b t,mul_nonneg e t]

theorem both {s : ℝ} (p : Powers (share f g) s) (e : 0 ≤ s) (r : Bool) :
        scale r * |step r f g| ≤ s*(44.87*E^2) ∧
        scale r * |square r f g v| ≤ s*(39.73*E^3) := by
    cases r
    · exact h.valued p e
    exact h.pathwise p e

end Inside

end Front

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

variable {S : ℝ → Flux → Flux → Prop} {o : Order}
variable {W : Order → ℝ → ℝ → ℝ}

/-! From mean and squared-error increments to all three kernels.
Outside the central observation segment the common power is five. -/

theorem force (s : scale r * |step r f g| ≤ b) (p : scale r * |square r f g v| ≤ a) :
        scale r * |kernel r f g v x .force| ≤ |x-v| * a+2*b := by
    unfold kernel
    refine (mul_le_mul_of_nonneg_left (abs_add_le _ _) (scale_pos r).le).trans ?_
    rw [abs_mul,abs_mul,abs_neg,abs_of_pos (by norm_num : (0:ℝ) < 2)]
    linarith only [s,mul_le_mul_of_nonneg_left p (abs_nonneg (x-v))]

theorem slope (s : scale r * |step r f g| ≤ b) (p : scale r * |square r f g v| ≤ a) :
        scale r * |kernel r f g v x .slope| ≤ (1+(x-v)^2)*a+4*|x-v| * b := by
    unfold kernel
    refine (mul_le_mul_of_nonneg_left (abs_add_le _ _) (scale_pos r).le).trans ?_
    rw [abs_mul,abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 4)]
    have k := abs_sub 1 ((x-v)^2)
    rw [abs_one,abs_of_nonneg (sq_nonneg (x-v))] at k
    linarith only [mul_le_mul_of_nonneg_left p (abs_nonneg (1-(x-v)^2)),
        mul_le_mul_of_nonneg_left s (abs_nonneg (x-v)),
        mul_le_mul_of_nonneg_right k
            ((mul_nonneg (scale_pos r).le (abs_nonneg _)).trans p)]

theorem polynomial (k : scale r * |step r f g| ≤ d*b)
        (h : scale r * |square r f g v| ≤ d*a) (o : Order) :
        scale r * |kernel r f g v x o| ≤ d*Front.poly a b (x-v) o := by
    cases o
    · exact h
    · exact (force k h).trans_eq (by rw [Front.poly]; ring)
    exact (slope k h).trans_eq (by rw [Front.poly]; ring)

theorem Front.Inside.charge (h : Inside E v f g) (m : g.mass ≤ odds E x*f.mass)
        (r : Bool) (o : Order) : scale r * |kernel r f g v x o| ≤ price E x v o := by
    have k := powers h.portion
        (h.odds.trans_le ((div_le_iff₀ h.base).mpr m) : share f g/(1-share f g) ≤
            Real.exp (-13.89-E^2/2+E*x))
    obtain ⟨a,b⟩ := h.both k (Real.exp_pos _).le r
    exact polynomial a b o

def degree : Order → ℕ
    | .risk => 3
    | .force => 4
    | .slope => 5

theorem aligned {q : ℝ} (w : |x-v| ≤ q)
        (s : scale r * |step r f g| ≤ b*q^2)
        (p : scale r * |square r f g v| ≤ a*q^3)
        (h : a*q^2+a+4*b ≤ d*q^2) (k : a ≤ d) (m : 0 ≤ b) (o : Order) :
        scale r * |kernel r f g v x o| ≤ d*q^degree o := by
    have y := (abs_nonneg _).trans w
    have j := ((mul_nonneg (scale_pos r).le (abs_nonneg _)).trans p)
    by_cases z : q = 0
    · cases o
      · exact p.trans_eq (by simp [degree,z])
      · exact (force s p).trans_eq (by simp [degree,z])
      exact (slope s p).trans_eq (by simp [degree,z])
    have i : 0 ≤ a := nonneg_of_mul_nonneg_left j (pow_pos (lt_of_le_of_ne y (Ne.symm z)) 3)
    cases o
    · exact p.trans (mul_le_mul_of_nonneg_right k (pow_nonneg y _))
    · apply (force s p).trans
      simp only [degree]
      linarith only [mul_le_mul_of_nonneg_right w j, mul_le_mul_of_nonneg_right h (sq_nonneg q),
          mul_nonneg i (sq_nonneg q),mul_nonneg m (sq_nonneg q)]
    apply (slope s p).trans
    simp only [degree]
    have g : (x-v)^2 ≤ q^2 := by simpa using pow_le_pow_left₀ (abs_nonneg _) w 2
    linarith only [mul_le_mul_of_nonneg_right w (mul_nonneg m (sq_nonneg q)),
        mul_le_mul_of_nonneg_right g j,mul_le_mul_of_nonneg_right h (pow_nonneg y 3)]

/-! One coefficient calculation for the exterior of the next strip,
the finite history and all further additions. -/

structure Size where
    gap : ℝ
    radius : ℝ
    score : ℝ
    motion : ℝ
    speed : ℝ
    work : ℝ
    cap : ℝ

def outer : Size := ⟨2.70,1.64,246,334,1334,6200,7000⟩
def history : Size := ⟨40,20.107,3600,72001,288002,17400000,20000000⟩
def distant : Size := ⟨40,20.107,200,4001,16002,964000,1100000⟩

structure Size.Checked (s : Size) : Prop where
    gap : 0 ≤ s.gap
    radius : 0 ≤ s.radius
    motion : 0 ≤ s.motion
    speed : 0 ≤ s.speed
    work : 0 ≤ s.work
    first : 200*s.gap ≤ s.speed*8.4
    second : 200*(s.gap*(s.radius+s.radius)) ≤ s.work*8.4
    velocity : 2*s.motion+s.gap*s.score ≤ s.speed
    fee : 2*(s.gap*s.motion+s.radius*s.speed) ≤ s.work
    coarse : s.work ≤ s.cap
    full : s.work*8.4^2+s.work+4*s.speed ≤ s.cap*8.4^2

theorem cases_checked : outer.Checked ∧ history.Checked ∧ distant.Checked := by
    exact ⟨by constructor <;> norm_num [outer],by constructor <;> norm_num [history],
        by constructor <;> norm_num [distant]⟩

structure Region (s : Size) (q K v : ℝ) (f g : Flux) : Prop extends Mix f g where
    size : s.Checked
    length : 8.4 ≤ q
    weight : 1 ≤ K
    gap : |g.mean-f.mean| ≤ s.gap*q
    left : |f.mean-v| ≤ s.radius*q
    full : |(f+g).mean-v| ≤ s.radius*q
    motion : |f.rate| ≤ s.motion*K*q^2
    other : |g.rate| ≤ s.motion*K*q^2
    score : |logSpeed g-logSpeed f| ≤ s.score*K*q

namespace Region

variable {s : Size} {q K : ℝ} (h : Region s q K v f g)
include h

theorem pos : 0 < q := lt_of_lt_of_le (by norm_num) h.length

theorem basic :
        scale false * |step false f g| ≤ s.speed*share f g*K*q^2 ∧
        scale false * |square false f g v| ≤ s.work*share f g*K*q^3 := by
    have d := h.pos
    have i := h.portion.1
    have k : 8.4 ≤ K*q := h.length.trans (le_mul_of_one_le_left d.le h.weight)
    have a := h.size.first.trans (mul_le_mul_of_nonneg_left k h.size.speed)
    have b := h.size.second.trans (mul_le_mul_of_nonneg_left k h.size.work)
    have j := h.movement h.gap
    simp only [scale]
    constructor
    · linarith only [j,mul_le_mul_of_nonneg_right a (mul_pos i d).le]
    linarith only [undotted j h.full h.left,
        mul_le_mul_of_nonneg_right b (mul_nonneg i.le (sq_nonneg q))]

theorem velocity : |step true f g| ≤ s.speed*share f g*K*q^2 := by
    have a := (abs_sub g.rate f.rate).trans (add_le_add h.other h.motion)
    have k := h.drift a h.gap h.score
    have d := h.pos
    have i := h.portion.1
    have j : 0 < K := zero_lt_one.trans_le h.weight
    have m : 0 ≤ s.score*K*q := (abs_nonneg _).trans h.score
    have v := h.size.gap
    have w := mul_nonneg (show 0 ≤ share f g^2*(s.gap*q) by positivity) m
    linarith only [k,w,mul_le_mul_of_nonneg_right h.size.velocity
        (show 0 ≤ share f g*K*q^2 by positivity)]

theorem bounds (r : Bool) :
        scale r * |step r f g| ≤ s.speed*share f g*K*q^2 ∧
        scale r * |square r f g v| ≤ s.work*share f g*K*q^3 := by
    cases r
    · exact h.basic
    have d := h.pos
    have i := h.portion.1
    have j : 0 < K := zero_lt_one.trans_le h.weight
    simp only [scale,one_mul]
    refine ⟨h.velocity,?_⟩
    have a := dotted (h.movement h.gap) h.motion h.full h.velocity
    linarith only [a,mul_le_mul_of_nonneg_right h.size.fee
        (show 0 ≤ share f g*K*q^3 by positivity)]

theorem suited (w : |x-v| ≤ q) (r : Bool) (o : Order) :
        scale r * |kernel r f g v x o| ≤ s.cap*share f g*K*q^degree o := by
    have j : 0 < K := zero_lt_one.trans_le h.weight
    have p := mul_pos h.portion.1 j
    have e := h.size.coarse
    have m := h.size.speed
    have a := (h.bounds r).1
    have b := (h.bounds r).2
    refine aligned w a b ?_ ?_ (mul_nonneg (mul_nonneg m h.portion.1.le) j.le) o
    · have l : s.work*q^2+s.work+4*s.speed ≤ s.cap*q^2 := by
          linarith only [h.size.full,mul_nonneg (sub_nonneg.mpr e)
              (sub_nonneg.mpr (pow_le_pow_left₀ (by norm_num) h.length 2))]
      linarith only [mul_le_mul_of_nonneg_right l p.le]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right e h.portion.1.le) j.le

end Region

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

variable {S : ℝ → Flux → Flux → Prop} {o : Order}
variable {W : Order → ℝ → ℝ → ℝ}

/-! Quantities in the older and farther populations are homogeneous
until normalization. In particular an empty addition costs zero. -/

theorem vanish {w s p : ℝ} (h : Cone w s p g) (e : g.mass ≤ 0) : g = 0 := by
    have k := le_antisymm e h.pos
    obtain ⟨a,b,c,d⟩ := h
    rw [k,mul_zero,abs_nonpos_iff] at b c d
    exact Prod.ext k (Prod.ext b (Prod.ext c d))

theorem zero (r : Bool) (f : Flux) (x v : ℝ) (o : Order) : kernel r f 0 v x o = 0 := by
    cases r <;> cases o <;> simp [kernel,step,square]

theorem log_bound {w s p : ℝ} (h : Cone w s p f) (e : 0 < f.mass) :
        |logSpeed f| ≤ p := by
    rw [logSpeed,abs_div,abs_of_pos e,div_le_iff₀ e]
    exact h.mass

theorem region {s : Size} {L A K : ℝ} (c : s.Checked) (d : 8.4 ≤ D) (w : 1 ≤ K)
        (q : v ∈ Icc 0 (0.107*D))
        (i : Mix f g) (p : Cone (20*D) (L*K) (A*K*(D+|x|)) f)
        (j : Cone (20*D) (L*K) (A*K*(D+|x|)) g)
        (m : s.gap = 40) (n : s.radius = 20.107) (e : s.score = 2*A)
        (y : 0 ≤ A) (t : 0 ≤ L) (k : L ≤ (s.motion-40*A)*8.4^2) :
        Region s (D+|x|) K v f g := by
    have h : 0 ≤ D := by linarith only [d]
    have a : 0 ≤ K := zero_le_one.trans w
    have b := abs_nonneg x
    have u := d.trans (le_add_of_nonneg_right b)
    have r := p.mean i.base
    have l (z : ℝ) (b₀ : |z| ≤ 20*D) : |z-v| ≤ s.radius*(D+|x|) := by
        rw [n]
        linarith only [b₀,q.2,b,abs_sub z v,abs_of_nonneg q.1]
    have y₀ : L*K+2*(20*D)*(A*K*(D+|x|)) ≤ s.motion*K*(D+|x|)^2 := by
        have o := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) u 2)
            (mul_nonneg t a)
        have z := mul_le_mul_of_nonneg_right k (show 0 ≤ K*(D+|x|)^2 by positivity)
        linarith only [o,z,show 0 ≤ A*K*|x| * (D+|x|) by positivity]
    refine ⟨i,c,u,w,?_,l _ r,l _ ((p.add j).mean i.total),
        (p.velocity i.base).trans y₀,(j.velocity i.extra).trans y₀,?_⟩
    · rw [m]
      linarith only [abs_sub g.mean f.mean,r,j.mean i.extra,b]
    rw [e]
    linarith only [abs_sub (logSpeed g) (logSpeed f),log_bound p i.base,log_bound j i.extra]

theorem noise_span (k : v ∈ Icc 0 D) (x : ℝ) : |x-v| ≤ D+|x| := by
    have w := abs_sub x v
    rw [abs_of_nonneg k.1] at w
    exact w.trans (by linarith only [k.2])

theorem advance {q : ℝ} (e : 1 ≤ q) (o : Order) : q^degree o ≤ q^5 :=
    pow_le_pow_right₀ e (by cases o <;> decide)

theorem portion_bound (h : Mix f g) (m : g.mass ≤ d*f.mass) : share f g ≤ d := by
    have a := h.portion.1
    have s := sub_pos.mpr h.portion.2
    have k := h.odds.trans_le ((div_le_iff₀ h.base).mpr m)
    exact (le_div_self a.le s (sub_le_self _ a.le)).trans k

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

variable {S : ℝ → Flux → Flux → Prop} {o : Order}
variable {W : Order → ℝ → ℝ → ℝ}

namespace Front

/-! Apply the outer observation estimate on each unbounded ray,
then combine it with the discounted central contribution. -/

structure Estimate (E x : ℝ) (f g : Flux) : Prop extends Mix f g where
    unit : 8.4 ≤ E
    extent : ∀ v ∈ Icc 0 (0.054*E), Region outer (E+|x|) 1 v f g
    left : x < 0 → g.mass ≤ odds E 0*f.mass
    inside : x ∈ Icc 0 E → g.mass ≤ odds E x*f.mass ∧
        ∀ v ∈ Icc 0 (0.054*E), Inside E v f g

theorem Estimate.average_bound (h : Estimate E x f g) (w : v ∈ Icc 0 (0.054*E))
        (r : Bool) (o : Order) :
        scale r * |kernel r f g v x o| ≤ fee E o v (x-v) := by
    have d : 0 ≤ E := by linarith only [h.unit]
    have t := h.extent v w
    have k := t.suited (noise_span ⟨w.1,by linarith only [d,w.2]⟩ x) r o
    have b : 1 ≤ E+|x| := by linarith only [t.length]
    have a := mul_pos (by norm_num : (0:ℝ) < 7000) h.portion.1
    change _ ≤ 7000*share f g*1*(E+|x|)^degree o at k
    rw [mul_one] at k
    have j := k.trans (mul_le_mul_of_nonneg_left (advance b o) a.le)
    rcases lt_or_ge x 0 with p|p
    · refine j.trans (le_trans ?_ (below h.unit p w.1 o))
      exact mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left (portion_bound h.toMix (h.left p)) (by norm_num))
          (by positivity)
    rcases lt_or_ge E x with p'|p'
    · refine j.trans (le_trans ?_ (above h.unit p' w.2 o))
      exact mul_le_mul_of_nonneg_right (mul_le_of_le_one_right (by norm_num) h.portion.2.le)
          (by positivity)
    obtain ⟨m,n⟩ := h.inside ⟨p,p'⟩
    exact ((n v w).charge m r o).trans (centered h.unit o v x)

theorem full (h : 8.4 ≤ E) (w : u ∈ Icc 0 (0.054*E))
        (k : ∀ x f g, S x f g → Estimate E x f g) (r : Bool) (o : Item) :
        Toll S u r o (nextBill.price u r o) :=
    toll h w (fun i _ e x f g a => (k x f g a).average_bound ⟨e.1,e.2.trans w.2⟩ r i) o

end Front

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

variable {S : ℝ → Flux → Flux → Prop} {o : Order}
variable {W : Order → ℝ → ℝ → ℝ}

namespace History

/-! Absolute Gaussian charges for the finite earlier population.
Split the observation at zero before completing each square. -/

def term (D q v x : ℝ) := 20200000*wide D (-6*(D+1.5)+q*v) q v x

def fee (D : ℝ) (_ : Order) (v x : ℝ) := term D (-6.036) v x+term D (-5.964) v x

theorem measurable (D : ℝ) (o : Order) : Measurable (uncurry (fee D o)) := by
    unfold uncurry fee term wide
    fun_prop

def payment (D y : ℝ) :=
    20200000*Real.exp (-6*(D+y+1.5)+0.036*|y|)*(D+|y|)^5

theorem pays (h : 0 ≤ D) (o : Order) (v y : ℝ) :
        payment D y ≤ fee D o v (y-v) := by
    have a (q : ℝ) : 0 ≤ term D q v (y-v) := by unfold term wide; positivity
    have e (q : ℝ) (k : -6*(D+y+1.5)+0.036*|y| = -6*(D+1.5)+q*v+q*(y-v)) :
            payment D y = term D q v (y-v) := by
        unfold payment term wide
        rw [k,add_sub_cancel,mul_assoc]
    unfold fee
    rcases le_total 0 y with k|k
    · rw [e (-5.964) (by rw [abs_of_nonneg k]; ring)]
      exact le_add_of_nonneg_left (a _)
    rw [e (-6.036) (by rw [abs_of_nonpos k]; ring)]
    exact le_add_of_nonneg_right (a _)

theorem branch {q : ℝ} (h : 8.4 ≤ D) (w : 0 ≤ v)
        (a : q ∈ Icc (-6.036:ℝ) (-5.964)) : Fee (term D q v) 0.0000325 := by
    have k : |q| ≤ 6.036 := abs_le.mpr ⟨a.1,a.2.trans (by norm_num)⟩
    have m : q^2 ≤ 6.036^2 := by simpa using pow_le_pow_left₀ (abs_nonneg q) k 2
    have r : 0 ≤ D := by linarith only [h]
    refine ((wide_fee r (-6*(D+1.5)+q*v) q v).mul
        (show (0:ℝ) ≤ 20200000 by norm_num)).mono ?_
    have b : |v+q| ≤ v+6.036 := by
        apply (abs_add_le _ _).trans
        rw [abs_of_nonneg w]
        exact add_le_add le_rfl k
    refine (mul_le_mul_of_nonneg_left (decay (a := 8.4+6.036+2)
        (q := -6*(8.4+1.5)+6.036^2/2) 5 (by norm_num) (by positivity) ?_)
        (by norm_num : (0:ℝ) ≤ 20200000)).trans ?_
    · linarith only [m,h,w,b,mul_le_mul_of_nonneg_right a.2 w]
    rw [mul_left_comm]
    exact tariff 41 0.18 (by norm_num) (by norm_num) (by norm_num) (by norm_num [denom])

theorem budget (h : 8.4 ≤ D) (w : 0 ≤ v) (o : Order) :
        Fee (fee D o v) 0.000065 :=
    ((branch (q := -6.036) h w (by norm_num)).add
        (branch (q := -5.964) h w (by norm_num))).mono (by norm_num)

/-! Upper charge from the likelihood and the homogeneous scores
of the earlier finite history. -/

def odds (D x : ℝ) := 1.01*Real.exp (-6*(D+x+1.5)+0.036*|x|)

def range (D x : ℝ) := Cone (20*D) 59 (1800*(D+|x|))

structure Estimate (D x : ℝ) (f g : Flux) : Prop where
    base : 0 < f.mass
    first : range D x f
    extra : range D x g
    ratio : g.mass ≤ odds D x*f.mass ∨ 1 ≤ odds D x

theorem Estimate.pay (d : 8.4 ≤ D) (h : Estimate D x f g) (w : v ∈ Icc 0 (0.107*D))
        (r : Bool) (o : Order) : scale r * |kernel r f g v x o| ≤ fee D o v (x-v) := by
    have b : 0 ≤ D := by linarith only [d]
    refine le_trans ?_ (pays b o v x)
    rcases le_or_gt g.mass 0 with e|e
    · rw [vanish h.extra e,zero,abs_zero,mul_zero]
      unfold payment
      positivity
    have i : Mix f g := ⟨h.base,e⟩
    have q := region (L := 59) (A := 1800) cases_checked.2.1 d le_rfl w i
        (by simpa only [mul_one] using h.first)
        (by simpa only [mul_one] using h.extra)
        rfl rfl (by norm_num [history]) (by norm_num) (by norm_num) (by norm_num [history])
    have k := q.suited (noise_span ⟨w.1,by linarith only [w.2,b]⟩ x) r o
    change _ ≤ 20000000*share f g*1*(D+|x|)^degree o at k
    rw [mul_one] at k
    have y : share f g ≤ odds D x := h.ratio.elim (portion_bound i) (i.portion.2.le.trans ·)
    have j : 20000000*share f g ≤ 20200000*Real.exp (-6*(D+x+1.5)+0.036*|x|) := by
        unfold odds at y
        linarith only [y]
    exact k.trans (mul_le_mul j (advance (by linarith only [d,abs_nonneg x] : 1 ≤ D+|x|) o)
        (by positivity) (by positivity))

theorem full (d : 8.4 ≤ D) (w : u ∈ Icc 0 (0.107*D))
        (k : ∀ x f g, S x f g → Estimate D x f g) (r : Bool) (o : Item) :
        Toll S u r o (pastBill.price u r o) := by
    rw [← mul_one (pastBill.price _ _ _)]
    refine tolls w.1 (measurable D)
        (fun i _ e x f g a => (k x f g a).pay d ⟨e.1,e.2.trans w.2⟩ r i) ?_ ?_ ?_ ?_ o
    · exact (budget d le_rfl .risk).mono (by norm_num [pastBill])
    · exact (budget d le_rfl .force).mono (by norm_num [pastBill])
    · exact (budget d w.1 .force).mono (by norm_num [pastBill])
    exact fun _ v e => (budget d e.1 .slope).mono (by norm_num [pastBill])

end History

end Charge

end Lateral.Distant

end

end Witsenhausen.Anchor
