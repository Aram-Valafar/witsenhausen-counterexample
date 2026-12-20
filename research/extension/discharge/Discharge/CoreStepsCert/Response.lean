import Discharge.CoreStepsCert.Amounts

open MeasureTheory Set
namespace Witsenhausen.Anchor.Discharge.CoreStepsCert
open Parameters Reference CentralNorm Panel CoreShrinkWitness

noncomputable section
set_option maxHeartbeats 1200000

set_option exponentiation.threshold 512
set_option maxRecDepth 2200

namespace Envelope
namespace Numeric


open CoreStart

namespace Fits

variable {x y m n t : ℝ} {a b : Bound}

theorem of_pos (hx : 0 ≤ x) (h : x ≤ a.val) : Fits x a :=
    of_abs (by rw [abs_of_nonneg hx]; exact h)

theorem pos (h : Fits x a t) : x ≤ a.val*t := (le_abs_self _).trans h

theorem neg (h : Fits x a t) : Fits (-x) a t := by simpa [Fits] using h

theorem rev (h : Fits (x-y) a t) : Fits (y-x) a t := by rwa [Fits,abs_sub_comm]

theorem one : Fits 1 1 := by simp [Fits]

theorem of_le (h : Fits x a t) (hy : |y| ≤ |x|) : Fits y a t := hy.trans h

theorem chained {z : ℝ} (h : Fits (x-y) a t) (k : Fits (y-z) b t) :
        Fits (x-z) (a+b) t := by
    simpa only [sub_add_sub_cancel] using h.add k

theorem lip {f f' : ℝ → ℝ} (hd : ∀ z ∈ Icc m n, HasDerivAt f (f' z) z)
        (hf : ∀ z ∈ Icc m n, Fits (f' z) a) (hx : x ∈ Icc m n) (hy : y ∈ Icc m n)
        (h : Fits (x-y) b t) (ht : 0 ≤ t) :
        Fits (f x-f y) (a*b) t := by
    have e := (convex_Icc m n).norm_image_sub_le_of_norm_hasDerivWithin_le
        (fun z hz => (hd z hz).hasDerivWithinAt)
        (fun z hz => show ‖f' z‖ ≤ a.val by rw [Real.norm_eq_abs]; exact (hf z hz).plain)
        hy hx
    rw [Real.norm_eq_abs,Real.norm_eq_abs] at e
    refine e.trans ((mul_le_mul_of_nonneg_left h a.nonneg).trans ?_)
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (a.mul_val b) ht

end Fits

/-- Bounds for the linear log perturbation, its nonnegative quadratic
correction and the relative change in width of the panel. -/
structure Stroke where
    a : Bound
    b : Bound
    h : Bound

namespace Stroke

def exp (u : Stroke) := 1 + Bound.times 2 u.a
def upper (u : Stroke) := (1+u.h)*u.exp
def slope (u : Stroke) := (u.a+u.b)*u.exp+u.h*u.exp
def err (u : Stroke) := u.b+(u.a*u.a*u.exp).per 2+u.h*((u.a+u.b)*u.exp)
def du (u v : Stroke) := u.upper*v.a+u.upper*v.b+u.exp*v.h
def dq (u v : Stroke) := u.slope*v.a+u.upper*v.b+((u.a+u.b)*u.exp)*v.h

def ratio (a b h : ℝ) := (1+h)*Real.exp (a-b)
def rest (a b h : ℝ) := ratio a b h-1-a-h

structure Covers (u : Stroke) (a b h : ℝ) : Prop where
    small : u.a ≤ 1
    lin : Fits a u.a
    quad : b ∈ Icc 0 u.b.val
    jac : Fits h u.h

structure Change (v : Stroke) (t a b h : ℝ) : Prop where
    lin : Fits a v.a t
    quad : Fits b v.b t
    jac : Fits h v.h t

variable {u v : Stroke} {a b h x y j t : ℝ}

theorem Covers.unit (p : u.Covers a b h) : |a| ≤ 1 :=
    p.lin.plain.trans ((Bound.mono p.small).trans (le_of_eq Bound.val_one))

theorem Covers.exponential (p : u.Covers a b h) : Fits (Real.exp (a-b)) u.exp := by
    refine Fits.of_pos (Real.exp_pos _).le ((Real.exp_le_exp.mpr (sub_le_self a p.quad.1)).trans ?_)
    have e := (le_abs_self _).trans (Real.abs_exp_sub_one_le p.unit)
    simp [exp]
    linarith only [e,p.lin.plain]

theorem Covers.upper (p : u.Covers a b h) : Fits (ratio a b h) u.upper :=
    (Fits.one.add p.jac).prod p.exponential

theorem Covers.base (p : u.Covers a b h) :
        Fits (Real.exp (a-b)-1) ((u.a+u.b)*u.exp) := by
    have hb := Fits.of_pos p.quad.1 p.quad.2
    have f := (p.lin.sub hb).prod p.exponential
    have e := mul_le_mul_of_nonneg_right (Real.add_one_le_exp (-(a-b))) (Real.exp_pos (a-b)).le
    rw [← Real.exp_add, neg_add_cancel,Real.exp_zero] at e
    have le : 1 ≤ u.exp.val := by simp [exp, u.a.nonneg]
    have c := mul_le_mul_of_nonneg_left le (u.a+u.b).nonneg
    have d := c.trans ((u.a+u.b).mul_val u.exp)
    apply Fits.of_abs
    rw [abs_le]
    constructor
    · have h1 := (abs_le.mp (p.lin.sub hb).plain).1
      linarith only [Real.add_one_le_exp (a-b),h1,d]
    linarith only [e,(abs_le.mp f.plain).2]

theorem Covers.slope (p : u.Covers a b h) : Fits (ratio a b h-1) u.slope := by
    rw [show ratio a b h-1 = Real.exp (a-b)-1+h*Real.exp (a-b) by unfold ratio; ring]
    exact p.base.add (p.jac.prod p.exponential)

theorem Covers.error (p : u.Covers a b h) : Fits (rest a b h) u.err := by
    have k := (abs_le.mp (Real.exp_bound p.unit (by decide : 0 < 3))).2
    norm_num [Finset.sum_range_succ,Nat.factorial] at k
    have r : |Real.exp (a-b)-1-a| ≤ u.b.val + (u.a*u.a*u.exp).val/2 := by
        apply abs_le.mpr
        constructor
        · linarith only [Real.add_one_le_exp (a-b),p.quad.2,(u.a*u.a*u.exp).nonneg]
        have m := (p.lin.prod p.lin).prod (Fits.of_pos u.exp.nonneg le_rfl)
        have n : |a|^3 ≤ a*a*u.a.val := by
            rw [pow_succ, sq_abs,sq]
            exact mul_le_mul_of_nonneg_left p.lin.plain (mul_self_nonneg _)
        have v := (abs_le.mp m.plain).2
        rw [show u.exp.val = 1+2*u.a.val by simp [exp]] at v
        linarith only [n,v,k,p.quad.1,u.b.nonneg,
            Real.exp_le_exp.mpr (sub_le_self a p.quad.1),pow_nonneg (abs_nonneg a) 3]
    have s : Fits (Real.exp (a-b)-1-a) (u.b+(u.a*u.a*u.exp).per 2) := by
        apply Fits.of_abs
        rw [Bound.val_add]
        refine r.trans (add_le_add le_rfl ?_)
        simpa using (u.a*u.a*u.exp).per_val (by decide : 0 < 2)
    rw [show rest a b h = (Real.exp (a-b)-1-a)+h*(Real.exp (a-b)-1) by unfold rest ratio; ring]
    exact s.add (p.jac.prod p.base)

theorem Covers.box (p : u.Covers a b h) :
        a ∈ Icc (-u.a.val) u.a.val := abs_le.mp p.lin.plain

theorem Covers.along (p : u.Covers a b h) (hx : x ∈ Icc (-u.a.val) u.a.val)
        (hy : y ∈ Icc 0 u.b.val) : u.Covers x y h :=
    ⟨p.small,Fits.of_abs (abs_le.mpr hx),hy,p.jac⟩

theorem step (p : u.Covers a b h) (q : u.Covers x y j) (ht : 0 ≤ t)
        (d : v.Change t (a-x) (b-y) (h-j)) :
        Fits (ratio a b h-ratio x y j) (u.du v) t ∧
        Fits (rest a b h-rest x y j) (u.dq v) t := by
    have bder (z : ℝ) : HasDerivAt (fun r => ratio x r h) (-ratio x z h) z := by
        simpa [ratio] using (((hasDerivAt_id' z).const_sub x).exp.const_mul (1+h))
    have ader (z : ℝ) : HasDerivAt (fun r => ratio r b h) (ratio z b h) z := by
        simpa [ratio] using (((hasDerivAt_id' z).sub_const b).exp.const_mul (1+h))
    have db := Fits.lip (fun z _ => bder z)
        (fun _ hz => (p.along q.box hz).upper.neg) p.quad q.quad d.quad ht
    have da := Fits.lip (fun z _ => ader z)
        (fun _ hz => (p.along hz p.quad).upper) p.box q.box d.lin ht
    have ra := Fits.lip
        (fun z _ => (((ader z).sub_const 1).sub (hasDerivAt_id' z)).sub_const h)
        (fun _ hz => (p.along hz p.quad).slope) p.box q.box d.lin ht
    constructor
    · rw [show ratio a b h-ratio x y j =
            (ratio a b h-ratio x y h) + Real.exp (x-y)*(h-j) by unfold ratio; ring]
      exact (da.chained db).add (q.exponential.mul d.jac ht)
    rw [show rest a b h-rest x y j =
            ((rest a b h-rest x b h) + (ratio x b h-ratio x y h)) +
            (Real.exp (x-y)-1)*(h-j) by unfold rest ratio; ring]
    exact (ra.add db).add (q.base.mul d.jac ht)

def loss (k a b h c : ℝ) := k*rest a b h+c*(ratio a b h-1)

theorem second_eq {W : ℝ} (hW : W ≠ 0) (k j a b c : ℝ) :
        Bayes.second W k j a b c = W * loss k a b (j/W) c := by
    unfold Bayes.second loss rest ratio
    dsimp only
    field_simp
    ring

def pay (u : Stroke) (k c : Bound) := k*u.err+c*u.slope

def payStep (u v : Stroke) (k c f : Bound) := k*u.dq v+c*u.du v+u.slope*f

theorem charge {K C : Bound} {k c : ℝ} (p : u.Covers a b h)
        (hk : Fits k K) (hc : Fits c C) : Fits (loss k a b h c) (u.pay K C) :=
    (hk.prod p.error).add (hc.prod p.slope)

theorem chargeStep {K C F : Bound} {k c e : ℝ}
        (p : u.Covers a b h) (q : u.Covers x y j) (ht : 0 ≤ t)
        (d : v.Change t (a-x) (b-y) (h-j))
        (hk : Fits k K) (hc : Fits c C) (hf : Fits (c-e) F t) :
        Fits (loss k a b h c-loss k x y j e) (u.payStep v K C F) t := by
    obtain ⟨du,dq⟩ := step p q ht d
    rw [show loss k a b h c-loss k x y j e =
        k*(rest a b h-rest x y j)+c*(ratio a b h-ratio x y j)+(ratio x y j-1)*(c-e) by
            unfold loss; ring]
    exact ((hk.mul dq ht).add (hc.mul du ht)).add (q.slope.mul hf ht)

end Stroke

/-- Bounds in scale-free units. The same formulas apply to an absolute
pass at scale one and to differences at any positive secant length. -/
structure Radii where
    phase : Bound
    cut : Index → Bound
    action : Inner → Bound
    width : Index → Bound

def cap (i : Index) (j : Inner) : ℝ :=
    if i = 1 then 0.008 else if i = 2 then 0.049 else s.model.tangent j

def gapCap : Fin 4 → ℝ := ![0.03,0.055,0.08,0.1]

structure Direction : Prop where
    profile : ∀ i r z, z ∈ Icc (0:ℝ) 1 →
        |s.model.axis (.face i r z)| ≤ cap i (Site.face i r z).row
    gap : ∀ j : Fin 4,
        |s.model.tiltCuts j.succ-s.model.tiltCuts j.castSucc| ≤ gapCap j
    first : s.model.tiltCuts 0 = 1

theorem direction : Direction where
    profile i r z hz := by
        by_cases hi : i = 1 ∨ i = 2
        · have d := Affine.axis_cap i hi r hz
          rcases hi with h|h <;> subst i <;> norm_num [cap] at d ⊢ <;> exact d
        push Not at hi
        rw [cap,if_neg hi.1,if_neg hi.2]
        exact axes.bounded _ hz
    gap j := by
        refine (Affine.tilt_step j).trans ?_
        fin_cases j <;> norm_num [gapCap,Affine.changeCap]
    first := axes.scale

namespace Radii

def shift (p : Radii) (i : Index) (r : Bool) : Bound :=
    if i = 0 then p.cut 0 else
        if r then max (p.cut (i-1)) (p.cut i) else p.cut (i-1)

def change (p : Radii) (i : Index) (r : Bool) : Bound :=
    if i = 0 ∨ r = true then p.width i else 0

def speed (p : Radii) (i : Index) (r : Bool) : Bound :=
    p.action (Panel.segment i r)+(p.phase+(p.shift i r).per 25)

structure Handles (p : Radii) (B : Panel.Box) (h : ℝ) : Prop where
    nonneg : 0 ≤ h
    phase : B.angle ≤ p.phase.val*h
    edge : B.edge ≤ (p.cut 5).val*h
    cut : ∀ j, B.raw (cutRow j) ≤ (p.cut j.castSucc).val*h
    face : ∀ i r, let j := region i r
        min (B.raw j) (B.off j+B.angle*cap i j) ≤ (p.action j).val*h
    center : min (B.raw (cutRow 0)) (B.off (cutRow 0)) ≤ (p.width 0).val*h*base 0
    inner : ∀ j : Fin 4, let a := cutRow j.castSucc; let b := cutRow j.succ
        min (B.raw a+B.raw b) (B.off a+B.off b+B.angle*gapCap j) ≤
            (p.width j.succ.castSucc).val*h
    last : B.raw (cutRow 4)+B.edge ≤ (p.width 5).val*h

structure Edged (B : Panel.Box) (D : Edges) : Prop where
    outer : B.onEdges D
    cut : ∀ l j, B.at s.model D l (.seam j) (D l j.castSucc)

variable {p : Radii} {B : Panel.Box} {D : Edges} {h : ℝ}
    {b : Request} {t u : Edges} {l : Bool} {i : Index} {r : Bool} {z x : ℝ}

theorem left (he : Endpoints s.model b t u) : Edged b.here (relative t) :=
    ⟨he.bounds.1, fun L j => (he.cuts L j).1⟩

theorem right (he : Endpoints s.model b t u) : Edged b.here (relative u) :=
    ⟨he.bounds.2, fun L j => (he.cuts L j).2.1⟩

theorem delta (he : Endpoints s.model b t u) : Edged b.delta (shifts b.two t u) :=
    ⟨he.step, fun L j => (he.cuts L j).2.2⟩

theorem Handles.angle (hp : p.Handles B h) (he : Edged B D) :
        Fits (mid D) p.phase h := he.outer.1.trans hp.phase

theorem Handles.bound (hp : p.Handles B h) (he : Edged B D) (l : Bool) (i : Index) :
        Fits (D l i) (p.cut i) h := by
    induction i using Fin.lastCases with
    | last => exact (he.outer.2 l).trans hp.edge
    | cast j => exact (he.cut l j).1.trans (hp.cut j)

theorem Handles.move (hp : p.Handles B h) (he : Edged B D) (l : Bool)
        (i : Index) (r : Bool) {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) :
        Fits (Panel.move D l i r z) (p.shift i r) h := by
    refine (move_bound D l i r hz).trans ?_
    by_cases hi : i = 0
    · subst i
      simp only [travel,shift,low,if_true,true_or,abs_neg]
      exact max_le (hp.bound he _ _) (hp.bound he _ _)
    cases r
    · simpa [travel,shift,low,hi] using
          (show |D l (i-1)| ≤ (p.cut (i-1)).val*h from hp.bound he _ _)
    simp only [travel,shift,low,hi,if_true,if_false,or_true,Bound.val_max]
    rw [max_mul_of_nonneg _ _ hp.nonneg]
    exact max_le_max (hp.bound he _ _) (hp.bound he _ _)

theorem region_choice (i : Index) (r : Bool) (z : ℝ) :
        ∃ R, (Site.face i r z).row = region i R := by
    by_cases hi : i = 0
    · exact ⟨r, by simp [Site.row,region,shapeRow,hi]⟩
    have hw := nominal_width i
    by_cases hx : coord i r z ≤ base i - 1
    · have ha : prev i 0 ≤ base i - 1 := by linarith only [hw]
      exact ⟨false, by simp [Site.row,region,shapeRow,hx,ha]⟩
    exact ⟨true, by norm_num [Site.row,region,shapeRow,hx]⟩

theorem Handles.signal (hp : p.Handles B h) (ha : Direction) (he : Edged B D)
        (hz : z ∈ Icc (0:ℝ) 1) (hx : B.at s.model D l (.face i r z) x) :
        Fits x (p.action (Site.face i r z).row) h := by
    obtain ⟨R,hr⟩ := region_choice i r z
    let A := s.model.axis (.face i r z)
    have ht : |phaseAt D l| ≤ B.angle := by rw [phaseAt,orient_abs]; exact he.outer.1
    have m := mul_le_mul ht (ha.profile i r z hz) (abs_nonneg _) ((abs_nonneg _).trans ht)
    rw [← abs_mul] at m
    have e := (abs_sub_le x (phaseAt D l*A) 0)
    rw [sub_zero,sub_zero] at e
    have y := le_min hx.1 (e.trans (add_le_add hx.2 m))
    rw [hr] at y ⊢
    exact y.trans (hp.face i R)

theorem width_pos (i : Index) (r : Bool) : 0 < Bayes.width i r := by
    have hw := nominal_width i
    by_cases hi : i = 0 <;> cases r <;>
        simp [Bayes.width,Panel.start,Panel.stop,splitAt,hi] <;> linarith only [hw,nominal_width 0]

theorem inc_zero (D : Edges) (l r : Bool) :
        Bayes.increment D l 0 r = (D l 0+D (!l) 0)/2 := by
    cases r <;> simp [Bayes.increment,Panel.move,low,mix] <;> ring

theorem Handles.center_inc (hp : p.Handles B h) (ha : Direction) (he : Edged B D)
        (l r : Bool) :
        Fits (Bayes.increment D l 0 r/Bayes.width 0 r) (p.width 0) h := by
    have hw : Bayes.width 0 r = base 0 := by
        cases r <;> simp [Bayes.width,Panel.start,Panel.stop,splitAt,prev,cut_zero]
    have hm (L : Bool) : |D L 0 - phaseAt D L| ≤ B.off (cutRow 0) := by
        simpa only [Model.axis,ha.first,mul_one] using (he.cut L 0).2
    have e : phaseAt D (!l) = -phaseAt D l := by cases l <;> simp [phaseAt,orient]
    have h₁ : |D l 0| ≤ B.raw (cutRow 0) := (he.cut l 0).1
    have h₂ : |D (!l) 0| ≤ B.raw (cutRow 0) := (he.cut (!l) 0).1
    rw [Fits,abs_div,abs_of_pos (width_pos _ _),div_le_iff₀ (width_pos _ _),hw,inc_zero]
    refine le_trans (le_min ?_ ?_) hp.center
    · rw [abs_div,abs_of_pos (by norm_num : (0:ℝ)<2)]
      linarith only [h₁,h₂,abs_add_le (D l 0) (D (!l) 0)]
    have q := abs_add_le (D l 0-phaseAt D l) (D (!l) 0-phaseAt D (!l))
    rw [show D l 0-phaseAt D l+(D (!l) 0-phaseAt D (!l)) = D l 0+D (!l) 0 by rw [e]; ring] at q
    rw [abs_div,abs_of_pos (by norm_num : (0:ℝ)<2)]
    linarith only [hm l,hm (!l),q]

theorem Handles.inner_inc (hp : p.Handles B h) (ha : Direction) (he : Edged B D)
        (l : Bool) (j : Fin 4) :
        Fits (D l j.succ.castSucc-D l j.castSucc.castSucc) (p.width j.succ.castSucc) h := by
    have a := he.cut l j.castSucc
    have b := he.cut l j.succ
    have g : |phaseAt D l| ≤ B.angle := by rw [phaseAt,orient_abs]; exact he.outer.1
    have m := mul_le_mul g (ha.gap j) (abs_nonneg _) ((abs_nonneg _).trans g)
    rw [← abs_mul] at m
    refine le_trans (le_min ?_ ?_) (hp.inner j)
    · rw [abs_sub_comm]
      exact (abs_sub _ _).trans (add_le_add a.1 b.1)
    rw [show D l j.succ.castSucc-D l j.castSucc.castSucc =
        ((D l j.castSucc.castSucc-phaseAt D l*s.model.tiltCuts j.castSucc) * (-1) +
        (D l j.succ.castSucc-phaseAt D l*s.model.tiltCuts j.succ))+
        phaseAt D l*(s.model.tiltCuts j.succ-s.model.tiltCuts j.castSucc) by ring]
    refine (abs_add_le _ _).trans (add_le_add ?_ m)
    rw [mul_neg_one,neg_add_eq_sub,abs_sub_comm]
    exact (abs_sub _ _).trans (add_le_add a.2 b.2)

theorem Handles.inc (hp : p.Handles B h) (ha : Direction) (he : Edged B D)
        (l : Bool) (i : Index) (r : Bool) :
        Fits (Bayes.increment D l i r/Bayes.width i r) (p.change i r) h := by
    induction i using Fin.cases with
    | zero => exact hp.center_inc ha he l r
    | succ j =>
        cases r
        · simp [Bayes.increment,Panel.move,change,mix,Fits]
        have hw : Bayes.width j.succ true = 1 := by
            simp [Bayes.width,Panel.start,Panel.stop,splitAt]
            ring
        have hq : j.succ - 1 = j.castSucc := by fin_cases j <;> decide
        have hi : Bayes.increment D l j.succ true = D l j.succ-D l j.castSucc := by
            simp [Bayes.increment,Panel.move,mix,low,hq]
        rw [hw,div_one,hi,change,if_pos (Or.inr rfl)]
        induction j using Fin.lastCases with
        | last =>
            refine (abs_sub _ _).trans ?_
            rw [add_comm]
            exact (add_le_add (he.cut l 4).1 (he.outer.2 l)).trans hp.last
        | cast k => exact hp.inner_inc ha he l k

end Radii

structure Flow where
    e : ℝ
    d : ℝ
    j : ℝ

structure Track where
    e : Bound
    d : Bound
    j : Bound

def track (p : Radii) (i : Index) (r : Bool) : Track :=
    ⟨p.action (Panel.segment i r),p.shift i r,p.change i r⟩

def flow (t : Edges) (l : Bool) (i : Index) (r : Bool) (z v : ℝ) : Flow :=
    ⟨orient l (error t l i r z v),move (relative t) l i r z,
        Bayes.increment (relative t) l i r / Bayes.width i r⟩

def Flow.diff (u v : Flow) (two : Bool) : Flow :=
    ⟨Panel.diff two u.e v.e,Panel.diff two u.d v.d,Panel.diff two u.j v.j⟩

def Track.Follows (p : Track) (u : Flow) (h : ℝ := 1) : Prop :=
    Fits u.e p.e h ∧ Fits u.d p.d h ∧ Fits u.j p.j h

namespace Radii

variable {p : Radii} {h : ℝ} {b : Request} {t u : Edges}
    {l : Bool} {i : Index} {r : Bool} {z : ℝ}

theorem speed_bound (hp : p.Handles b.delta h) (ha : Direction) (he : Endpoints s.model b t u)
        (hz : z ∈ Ioo (0:ℝ) 1) {v w : Pair}
        (hv : allowed s.model b t u l (.face i r z) v w) :
        Fits (speeds b.two t u l (.face i r z) v w) (p.speed i r) h := by
    have hx := Ioo_subset_Icc_self hz
    have d := delta he
    have a := hp.signal ha d hx hv.2.2
    rw [segment_row i r hz] at a
    rw [speeds,velocity_eq]
    apply a.add
    have θ := hp.angle d
    have y : Fits (phaseAt (shifts b.two t u) l) p.phase h := by
        rwa [Fits,phaseAt,orient_abs]
    apply y.sub
    have e := slope_bound i (coord_mem i r hx)
    have m := hp.move d l i r hx
    rw [Fits,abs_mul]
    refine (mul_le_mul e m (abs_nonneg _) (by norm_num)).trans ?_
    have f := Bound.per_val (p.shift i r) (by decide : 0 < 25)
    norm_num at f
    convert mul_le_mul_of_nonneg_right f hp.nonneg using 1
    ring

theorem follows (hp : p.Handles b.here 1) (ha : Direction)
        (he : Edged b.here (relative t)) (hz : z ∈ Ioo (0:ℝ) 1) {v : ℝ}
        (hv : b.here.at s.model (relative t) l (.face i r z) (error t l i r z v)) :
        (track p i r).Follows (flow t l i r z v) := by
    have hx := Ioo_subset_Icc_self hz
    have a := hp.signal ha he hx hv
    rw [segment_row i r hz] at a
    refine ⟨?_,hp.move he l i r hx,hp.inc ha he l i r⟩
    simpa only [Fits,flow,track,orient_abs] using a

theorem relative_move (t : Edges) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        move (relative t) l i r z = point t l i r z-coord i r z :=
    Panel.movement false t t l i r z

theorem moves (b : Bool) (t u : Edges) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        diff b (move (relative t) l i r z) (move (relative u) l i r z) =
            move (shifts b t u) l i r z := by
    rw [relative_move,relative_move,Panel.movement]

theorem changes (hp : p.Handles b.delta h) (ha : Direction)
        (he : Endpoints s.model b t u) (hz : z ∈ Ioo (0:ℝ) 1) {v w : ℝ}
        (hv : allowed s.model b t u l (.face i r z) (v,0) (w,0)) :
        (track p i r).Follows ((flow t l i r z v).diff (flow u l i r z w) b.two) h := by
    have hx := Ioo_subset_Icc_self hz
    have d := delta he
    have a := hp.signal ha d hx hv.2.2
    rw [segment_row i r hz] at a
    simp only [track,Track.Follows,Flow.diff,flow,moves]
    refine ⟨?_,hp.move d l i r hx,?_⟩
    · change Fits (diff b.two (error t l i r z v) (error u l i r z w)) _ _ at a
      rw [Fits,show diff b.two (orient l (error t l i r z v)) (orient l (error u l i r z w)) =
          orient l (diff b.two (error t l i r z v) (error u l i r z w)) by
              cases b.two <;> simp [diff,orient_sub],orient_abs]
      exact a
    have k := hp.inc ha d l i r
    rw [Bayes.increment,← moves,← moves] at k
    unfold Bayes.increment
    suffices ∀ f : Bool, diff f
            ((Panel.move (relative t) l i r 1 - Panel.move (relative t) l i r 0)/Bayes.width i r)
            ((Panel.move (relative u) l i r 1 - Panel.move (relative u) l i r 0)/Bayes.width i r) =
            (diff f (Panel.move (relative t) l i r 1) (Panel.move (relative u) l i r 1) -
            diff f (Panel.move (relative t) l i r 0) (Panel.move (relative u) l i r 0)) /
            Bayes.width i r by rw [this]; exact k
    intro f
    cases f <;> simp [diff]
    ring

end Radii

structure Scale where
    x : Bound
    eta : Bound
    k : Bound
    density : Bound

structure Scale.Inside (q : Scale) (o x U : ℝ) : Prop where
    source : Fits x q.x
    distance : Fits (o-U) q.eta
    offset : Fits (U-receiver o) q.k
    likelihood : Fits (phi (o-U)) q.density

namespace Flow

def linear (a : Flow) (η x : ℝ) := η*a.e-x*a.d/25
def square (a : Flow) := a.e^2/2+a.d^2/50
def ratio (a : Flow) (η x : ℝ) := Stroke.ratio (a.linear η x) a.square a.j
def loss (a : Flow) (η x k δ : ℝ) := Stroke.loss k (a.linear η x) a.square a.j (a.e-δ)

theorem offset (t : Edges) (l : Bool) (i : Index) (r : Bool) (z v : ℝ) :
        (flow t l i r z v).e = orient l v-orient l (signal i 0 (coord i r z))-mid t := by
    cases l <;> simp [flow,error,phaseAt,orient] <;> ring

end Flow

namespace Track

def linear (a : Track) (q : Scale) := q.eta*a.e+(q.x*a.d).per 25
def square (a : Track) := (a.e*a.e).per 2+(a.d*a.d).per 50
def cross (a b : Track) := a.e*b.e+(a.d*b.d).per 25
def stroke (a : Track) (q : Scale) : Stroke := ⟨a.linear q,a.square,a.j⟩
def step (a b : Track) (q : Scale) : Stroke := ⟨b.linear q,a.cross b,b.j⟩

def safe (a : Track) (q : Scale) := decide (a.linear q ≤ 1 ∧ a.j ≤ 1)

variable {a b : Track} {u v : Flow} {h o x U : ℝ} {q : Scale}

theorem Follows.linear (p : a.Follows u h) (s : q.Inside o x U) (hh : 0 ≤ h) :
        Fits (u.linear (o-U) x) (a.linear q) h := by
    have m := (s.source.mul p.2.1 hh).per (by decide : 0 < 25) hh
    norm_num only [Nat.cast_ofNat] at m
    exact (s.distance.mul p.1 hh).sub m

theorem Follows.covers (p : a.Follows u) (s : q.Inside o x U) (ha : a.safe q = true) :
        (a.stroke q).Covers (u.linear (o-U) x) u.square u.j := by
    refine ⟨(of_decide_eq_true ha).1,p.linear s zero_le_one,⟨?_,?_⟩,p.2.2⟩
    · unfold Flow.square
      positivity
    have e := (p.1.prod p.1).per (by decide : 0 < 2) zero_le_one
    have m := (p.2.1.prod p.2.1).per (by decide : 0 < 50) zero_le_one
    simpa only [Flow.square,sq,Nat.cast_ofNat] using
        (le_abs_self _).trans (e.add m).plain

theorem Follows.positive (p : a.Follows u) (ha : a.safe q = true) (η x : ℝ) :
        0 ≤ u.ratio η x := by
    apply mul_nonneg _ (Real.exp_pos _).le
    have hj : a.j.val ≤ 1 := (Bound.mono (of_decide_eq_true ha).2).trans Bound.val_one.le
    linarith only [(abs_le.mp p.2.2.plain).1,hj]

theorem Follows.change (p : a.Follows u) (p' : a.Follows v) (s : q.Inside o x U)
        (hh : 0 ≤ h) (d : b.Follows (u.diff v true) h) :
        (a.step b q).Change h (u.linear (o-U) x-v.linear (o-U) x)
            (u.square-v.square) (u.j-v.j) := by
    refine ⟨?_,?_,d.2.2⟩
    · rw [show u.linear (o-U) x-v.linear (o-U) x = (u.diff v true).linear (o-U) x by
            simp [Flow.diff,Panel.diff,Flow.linear]; ring]
      exact d.linear s hh
    have mean {x y : ℝ} {r : Bound} (hx : Fits x r) (hy : Fits y r) :
            Fits ((x+y)/2) r := by
        apply Fits.of_abs
        rw [abs_div,abs_of_pos (by norm_num : (0:ℝ)<2)]
        linarith only [hx.plain,hy.plain,abs_add_le x y]
    have de : Fits (u.e-v.e) b.e h := d.1
    have dd : Fits (u.d-v.d) b.d h := d.2.1
    have m := ((mean p.2.1 p'.2.1).mul dd hh).per (by decide : 0 < 25) hh
    norm_num only [Nat.cast_ofNat] at m
    rw [show u.square-v.square = (u.e+v.e)/2*(u.e-v.e)+(u.d+v.d)/2*(u.d-v.d)/25 by
        unfold Flow.square; ring]
    exact ((mean p.1 p'.1).mul de hh).add m

def num (a : Track) (q : Scale) :=
    let p := a.stroke q
    q.k*p.slope+a.e*p.upper

theorem Follows.numerator (p : a.Follows u) (s : q.Inside o x U) (ha : a.safe q = true) :
        Fits ((U-receiver o+u.e)*u.ratio (o-U) x-(U-receiver o)) (a.num q) := by
    have c := p.covers s ha
    rw [show (U-receiver o+u.e)*u.ratio (o-U) x-(U-receiver o) =
        (U-receiver o)*(u.ratio (o-U) x-1)+u.e*u.ratio (o-U) x by ring]
    exact (s.offset.prod c.slope).add (p.1.prod c.upper)

end Track

def offset (t : Edges) (o g : ℝ) := g-receiver o-mid t
def action (l : Bool) (i : Index) (r : Bool) (z : ℝ) := orient l (signal i 0 (coord i r z))
def massAt (o : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    refWeight i r z * phi (o-action l i r z)

theorem ref_nonneg (i : Index) (r : Bool) (z : ℝ) : 0 ≤ refWeight i r z :=
    mul_nonneg (by split <;> norm_num)
        (mul_nonneg (Radii.width_pos i r).le (sourcePDF_pos _).le)

theorem mass_nonneg (o : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        0 ≤ massAt o l i r z :=
    mul_nonneg (ref_nonneg i r z) (phi_pos _).le

theorem ref_eq (i : Index) (r : Bool) (z : ℝ) :
        refWeight i r z = share i * sourcePDF (coord i r z) * Bayes.width i r := by
    change share i * (Bayes.width i r * sourcePDF (coord i r z)) = _
    ring

theorem residual (t : Edges) (o g : ℝ) (l : Bool) (i : Index) (r : Bool) (z v : ℝ) :
        let x := coord i r z
        let U := action l i r z
        Bayes.residual t o g l i r z v = massAt o l i r z *
            (flow t l i r z v).loss (o-U) x (U-receiver o) (offset t o g) := by
    intro x U
    rw [Bayes.residual_formula, Stroke.second_eq (Radii.width_pos i r).ne',
        massAt,ref_eq,Flow.loss,Flow.square,Flow.linear,Flow.offset]
    rw [show orient l v-orient l (signal i 0 (coord i r z))-(g-receiver o) =
        orient l v-orient l (signal i 0 (coord i r z))-mid t-offset t o g by
        unfold offset; ring]
    simp only [x,U,action,flow]
    ring

private theorem density_shift (x d η e : ℝ) :
        sourcePDF (x+d) * phi (η-e) =
            (sourcePDF x * phi η) * Real.exp (η*e-x*d/25-(e^2/2+d^2/50)) := by
    rw [sourcePDF_exp,phi_exp,sourcePDF_exp x,phi_exp η,
        mul_mul_mul_comm (sourcePDF 0),← Real.exp_add,
        mul_mul_mul_comm (sourcePDF 0) _ (phi 0),mul_assoc (sourcePDF 0 * phi 0),
        ← Real.exp_add,← Real.exp_add]
    congr 2
    ring

def readingAt (t : Edges) (o g : ℝ) (l : Bool) (i : Index) (r : Bool) (z v : ℝ) :=
    share i * (wt t l i r z * row (o+mid t) g l v)

theorem reading_eq (t : Edges) (o g : ℝ) (l : Bool) (i : Index) (r : Bool) (z v : ℝ) :
        let U := action l i r z
        let m := flow t l i r z v
        readingAt t o g l i r z v =
            massAt o l i r z * ((U-receiver o+m.e-offset t o g)*m.ratio (o-U) (coord i r z)) := by
    intro U m
    let x := coord i r z
    let W := Bayes.width i r
    have width : wt t l i r z =
            (W+Bayes.increment (relative t) l i r) * sourcePDF (x+m.d) := by
        have e : x+m.d = point t l i r z := by
            dsimp only [x,m,flow]
            rw [Radii.relative_move]
            ring
        rw [e]
        simp only [Bayes.increment,Radii.relative_move,W,wt,jac,Bayes.width,point,coord,
            Panel.pos,mix,mul_one,mul_zero]
        ring
    have h₁ : orient l v-g = U-receiver o+m.e-offset t o g := by
        dsimp only [m,U,action,offset]
        rw [Flow.offset]
        ring
    have h₂ : o+mid t-orient l v = o-U-m.e := by
        dsimp only [m,U,action]
        rw [Flow.offset]
        ring
    have h₃ : W+Bayes.increment (relative t) l i r = W*(1+m.j) := by
        change W+_ = W*(1+Bayes.increment (relative t) l i r/W)
        rw [mul_add,mul_div_cancel₀ _ (Radii.width_pos i r).ne',mul_one]
    rw [readingAt,width,h₃,row,term,h₁,h₂,massAt,ref_eq]
    have hs := density_shift x m.d (o-U) m.e
    unfold Flow.ratio Stroke.ratio Flow.linear Flow.square
    change share i*(W*(1+m.j)*sourcePDF (x+m.d)*
        ((U-receiver o+m.e-offset t o g)*phi (o-U-m.e))) =
        share i * sourcePDF x * W * phi (o-U) * _
    linear_combination share i*W*(1+m.j)*(U-receiver o+m.e-offset t o g)*hs

theorem nominal_eq (o g : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        Bayes.nominal o g l i r z = massAt o l i r z * (action l i r z-g) := by
    unfold Bayes.nominal massAt action row term
    ring

/-- The seven quantities summed over the source before forming either
receiver quotient. The last two couple the input and output Taylor errors. -/
structure Report where
    drift : Bound
    drop : Bound
    direct : Bound
    variation : Bound
    nonlinear : Bound
    signal : Bound
    trunc : Bound

namespace Report

def nil : Report := ⟨0,0,0,0,0,0,0⟩

def add (a b : Report) : Report :=
    ⟨a.drift+b.drift,a.drop+b.drop,a.direct+b.direct,a.variation+b.variation,
        a.nonlinear+b.nonlinear,a.signal+b.signal,a.trunc+b.trunc⟩

def mul (x : Bound) (a : Report) : Report :=
    ⟨x*a.drift,x*a.drop,x*a.direct,x*a.variation,x*a.nonlinear,x*a.signal,x*a.trunc⟩

end Report

/-- A nonnegative linear expression evaluated with one-sided rounding. -/
structure Price where
    eval : Report → ℝ
    positive : ∀ r, 0 ≤ eval r
    join : ∀ a b, eval a+eval b ≤ eval (a.add b)
    mass : ∀ x a, x.val*eval a ≤ eval (Report.mul x a)

namespace Price

def entry (f : Report → Bound) (p : ∀ a b, f (a.add b) = f a+f b)
        (m : ∀ x a, f (Report.mul x a) = x*f a) : Price where
    eval := fun a => (f a).val
    positive _ := Bound.nonneg _
    join a b := by rw [p,Bound.val_add]
    mass x a := by rw [m]; exact Bound.mul_val _ _

def plus (u v : Price) : Price where
    eval := fun a => u.eval a+v.eval a
    positive a := add_nonneg (u.positive a) (v.positive a)
    join a b := by
        rw [add_add_add_comm]
        exact add_le_add (u.join a b) (v.join a b)
    mass x a := by rw [mul_add]; exact add_le_add (u.mass x a) (v.mass x a)

def times (u : Price) (y : ℝ) (hy : 0 ≤ y) : Price where
    eval := fun a => y*u.eval a
    positive a := mul_nonneg hy (u.positive a)
    join a b := by rw [← mul_add]; exact mul_le_mul_of_nonneg_left (u.join a b) hy
    mass x a := by rw [mul_left_comm]; exact mul_le_mul_of_nonneg_left (u.mass x a) hy

def drift := entry Report.drift (fun _ _ => rfl) (fun _ _ => rfl)
def drop := entry Report.drop (fun _ _ => rfl) (fun _ _ => rfl)
def direct := entry Report.direct (fun _ _ => rfl) (fun _ _ => rfl)
def variation := entry Report.variation (fun _ _ => rfl) (fun _ _ => rfl)
def nonlinear := entry Report.nonlinear (fun _ _ => rfl) (fun _ _ => rfl)
def signal := entry Report.signal (fun _ _ => rfl) (fun _ _ => rfl)
def trunc := entry Report.trunc (fun _ _ => rfl) (fun _ _ => rfl)

end Price

structure Band where
    size : Scale
    exact : Bound
    tail : Bound

def Band.charge (q : Band) (two : Bool) (a b : Track) (speed : Bound) : Report :=
    let p := a.stroke q.size
    let v := a.step b q.size
    let du := p.du v
    let fee := if two then p.payStep v q.size.k a.e b.e else p.pay q.size.k a.e
    let d := q.size.density
    ⟨d*a.num q.size,d*p.slope,d*((q.size.k+a.e)*du+p.upper*b.e),
        d*du,d*fee,q.exact*speed,q.tail*speed⟩

def Band.bill (q : Band) (two : Bool) (p v : Radii) (i : Index) (r : Bool) :=
    q.charge two (track p i r) (track v i r) (v.speed i r)

structure Band.Valid (q : Band) (p : Radii) (o : ℝ) (l : Bool) (i : Index) (r : Bool)
        (z : ℝ) : Prop where
    inside : q.size.Inside o (coord i r z) (action l i r z)
    safe : (track p i r).safe q.size = true
    exact : Fits (Gram.exactValue o l (.face i r z)) q.exact
    error : Fits (Gram.exactValue o l (.face i r z)-Gram.approx o l (.face i r z)) q.tail

def sum (B : Charges) := ∑ l, ∑ i, ∑ r, B l i r

def Test := Bool → Index → Bool → ℝ → ℝ → Prop

def Collected (two : Bool) (p v : Radii) (o : ℝ) (R : Report) : Prop :=
    ∀ (w : Price) (S : Test),
        (∀ l i r z, z ∈ Ioo (0:ℝ) 1 → ∀ q : Band, q.Valid p o l i r z →
            ∀ x, S l i r z x → x ≤ refWeight i r z*w.eval (q.bill two p v i r)) →
        ∃ B : Charges, (∀ l i r, Upper Shape.uniform (S l i r) (B l i r)) ∧ sum B ≤ w.eval R

structure Configuration (b : Request) (t u : Edges) (p v : Radii) (h : ℝ) : Prop where
    ends : Endpoints s.model b t u
    axis : Direction
    positive : 0 < h
    fixed : ¬b.two = true → h = 1
    outer : b.two = true → b.ext = h
    raw : ∀ i, b.here.raw i ≤ 1
    here : p.Handles b.here 1
    step : v.Handles b.delta h
    same : ¬b.two = true → v = p

namespace Configuration

variable {b : Request} {t u : Edges} {p v : Radii} {h : ℝ}
    {l : Bool} {i : Index} {r : Bool} {z V W : ℝ}

theorem follows (c : Configuration b t u p v h) (hz : z ∈ Ioo (0:ℝ) 1)
        (ha : allowed s.model b t u l (.face i r z) (V,0) (W,0)) :
        (track p i r).Follows (flow t l i r z V) ∧
        (track p i r).Follows (flow u l i r z W) ∧
        (track v i r).Follows ((flow t l i r z V).diff (flow u l i r z W) b.two) h :=
    ⟨Radii.follows c.here c.axis (Radii.left c.ends) hz ha.1,
        Radii.follows c.here c.axis (Radii.right c.ends) hz ha.2.1,
        Radii.changes c.step c.axis c.ends hz ha⟩

end Configuration

namespace Band

variable {q : Band} {o x U h : ℝ} {a b : Track} {u v : Flow} {speed : Bound} {two : Bool}

theorem drift (p : a.Follows u) (s : q.size.Inside o x U) (ha : a.safe q.size = true) :
        Fits (phi (o-U)*((U-receiver o+u.e)*u.ratio (o-U) x-(U-receiver o)))
            (q.charge two a b speed).drift :=
    s.likelihood.prod (p.numerator s ha)

theorem drop (p : a.Follows u) (s : q.size.Inside o x U) (ha : a.safe q.size = true) :
        Fits (phi (o-U)*(u.ratio (o-U) x-1)) (q.charge two a b speed).drop :=
    s.likelihood.prod (p.covers s ha).slope

theorem direct (p : a.Follows u) (p' : a.Follows v) (s : q.size.Inside o x U)
        (ha : a.safe q.size = true) (hh : 0 ≤ h) (d : b.Follows (u.diff v true) h) :
        Fits (phi (o-U)*((U-receiver o+u.e)*u.ratio (o-U) x-
            (U-receiver o+v.e)*v.ratio (o-U) x)) (q.charge two a b speed).direct h := by
    have c := p.covers s ha
    have dx := (Stroke.step c (p'.covers s ha) hh (p.change p' s hh d)).1
    rw [show (U-receiver o+u.e)*u.ratio (o-U) x-(U-receiver o+v.e)*v.ratio (o-U) x =
        (U-receiver o+v.e)*(u.ratio (o-U) x-v.ratio (o-U) x) +
            u.ratio (o-U) x*(u.e-v.e) by ring]
    exact s.likelihood.mul (((s.offset.add p'.1).mul dx hh).add (c.upper.mul d.1 hh)) hh

theorem variation (p : a.Follows u) (p' : a.Follows v) (s : q.size.Inside o x U)
        (ha : a.safe q.size = true) (hh : 0 ≤ h) (d : b.Follows (u.diff v true) h) :
        Fits (phi (o-U)*(u.ratio (o-U) x-v.ratio (o-U) x))
            (q.charge two a b speed).variation h :=
    s.likelihood.mul (Stroke.step (p.covers s ha) (p'.covers s ha) hh (p.change p' s hh d)).1 hh

theorem error_one (p : a.Follows u) (s : q.size.Inside o x U) (ha : a.safe q.size = true) :
        Fits (phi (o-U)*u.loss (o-U) x (U-receiver o) 0)
            (q.charge false a b speed).nonlinear := by
    unfold Flow.loss
    rw [sub_zero]
    exact s.likelihood.prod (Stroke.charge (p.covers s ha) s.offset p.1)

theorem error_two (p : a.Follows u) (p' : a.Follows v) (s : q.size.Inside o x U)
        (ha : a.safe q.size = true) (hh : 0 ≤ h) (d : b.Follows (u.diff v true) h) :
        Fits (phi (o-U)*(u.loss (o-U) x (U-receiver o) 0-v.loss (o-U) x (U-receiver o) 0))
            (q.charge true a b speed).nonlinear h := by
    unfold Flow.loss
    rw [sub_zero,sub_zero]
    exact s.likelihood.mul (Stroke.chargeStep (p.covers s ha) (p'.covers s ha) hh
        (p.change p' s hh d) s.offset p.1 d.1) hh

end Band

namespace Price

def absolute (d : ℝ) (hd : 0 ≤ d) := drift.plus (drop.times d hd)

def paired (d : ℝ) (hd : 0 ≤ d) (h : ℝ) (hh : 0 ≤ h) (g : Bound) :=
    ((direct.plus (variation.times g.val g.nonneg)).times h hh).plus (drop.times d hd)

def loss (two : Bool) (g f : Bound) :=
    let adjust := if two then variation.times g.val g.nonneg else drop.times g.val g.nonneg
    let main := nonlinear.plus adjust
    if two then main.plus (drop.times f.val f.nonneg) else main

end Price

def budget (k : Bool) (x : ℝ) := if k then |x| else 0

theorem budget_pos (k : Bool) (x : ℝ) : 0 ≤ budget k x := by
    cases k <;> simp [budget]

private theorem signed_le {x a r : ℝ} (ha : |a| = 1) (hx : |x| ≤ r) : a*x ≤ r :=
    (le_abs_self _).trans (by rw [abs_mul,ha,one_mul]; exact hx)

private theorem debit {m a x j r : ℝ} (k : Bool) (he : a*x = |x|)
        (hm : 0 ≤ m) (hj : 0 ≤ j) (hr : |m*(j-1)| ≤ r) :
        a*(m*(-x*j))+budget k x*m ≤ budget k x*r := by
    rw [show a*(m*(-x*j)) = -((a*x)*(m*j)) by ring,he]
    cases k
    · simp only [budget,if_false,Bool.false_eq_true,zero_mul,add_zero]
      exact neg_nonpos.mpr (mul_nonneg (abs_nonneg _) (mul_nonneg hm hj))
    simp only [budget,if_true]
    have z := mul_le_mul_of_nonneg_left (abs_le.mp hr).1 (abs_nonneg x)
    linarith only [z]

def receiverTerm (k : Bool) (o a δ : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    a*Bayes.nominal o (receiver o) l i r z-budget k δ*massAt o l i r z

theorem face_one {p : Radii} {t : Edges} {o g a V z : ℝ}
        {l : Bool} {i : Index} {r : Bool} {q : Band}
        (ha : |a| = 1) (he : a*offset t o g = |offset t o g|)
        (k : Bool) (hq : q.Valid p o l i r z)
        (hp : (track p i r).Follows (flow t l i r z V)) (two : Bool) (v : Radii) :
        a*readingAt t o g l i r z V-receiverTerm k o a (offset t o g) l i r z ≤
            refWeight i r z*(Price.absolute _ (budget_pos k (offset t o g))).eval
                (q.bill two p v i r) := by
    let X := coord i r z
    let U := action l i r z
    let u := flow t l i r z V
    let δ := offset t o g
    let R := q.bill two p v i r
    let j := u.ratio (o-U) X
    have f : Fits (phi (o-U)*((U-receiver o+u.e)*j-(U-receiver o))) R.drift :=
        Band.drift hp hq.inside hq.safe
    have d : Fits (phi (o-U)*(j-1)) R.drop := Band.drop hp hq.inside hq.safe
    have c := debit k he (phi_pos _).le (hp.positive hq.safe (o-U) X) d.plain
    have w := mul_le_mul_of_nonneg_left (add_le_add (signed_le ha f.plain) c) (ref_nonneg i r z)
    rw [reading_eq,receiverTerm,nominal_eq]
    change _ ≤ refWeight i r z*(R.drift.val+budget k δ*R.drop.val)
    refine le_trans (le_of_eq ?_) w
    simp only [j,u,U,X,massAt]
    ring

theorem face_two {p v : Radii} {t u : Edges} {o g G a V W z h : ℝ}
        {l : Bool} {i : Index} {r : Bool} {q : Band} {H : Bound}
        (ha : |a| = 1) (he : a*(offset t o g-offset u o G) = |offset t o g-offset u o G|)
        (k : Bool) (hq : q.Valid p o l i r z)
        (hp : (track p i r).Follows (flow t l i r z V))
        (hp' : (track p i r).Follows (flow u l i r z W))
        (hh : 0 ≤ h) (hd : (track v i r).Follows
            ((flow t l i r z V).diff (flow u l i r z W) true) h)
        (hg : Fits (offset u o G) H) :
        a*readingAt t o g l i r z V-a*readingAt u o G l i r z W+
            budget k (offset t o g-offset u o G)*massAt o l i r z ≤
            refWeight i r z*(Price.paired _ (budget_pos k (offset t o g-offset u o G)) h hh H).eval
                (q.bill true p v i r) := by
    let X := coord i r z
    let U := action l i r z
    let R := q.bill true p v i r
    let f := flow t l i r z V
    let F := flow u l i r z W
    let j := f.ratio (o-U) X
    let J := F.ratio (o-U) X
    let δ := offset t o g-offset u o G
    have hs : Fits (phi (o-U)*((U-receiver o+f.e)*j-(U-receiver o+F.e)*J)) R.direct h :=
        Band.direct hp hp' hq.inside hq.safe hh hd
    have hv : Fits (phi (o-U)*(j-J)) R.variation h :=
        Band.variation hp hp' hq.inside hq.safe hh hd
    have d : Fits (phi (o-U)*(j-1)) R.drop := Band.drop hp hq.inside hq.safe
    have c := debit k he (phi_pos _).le (hp.positive hq.safe (o-U) X) d.plain
    unfold Fits at hs
    have h₁ := signed_le ha hs
    have h₂ := signed_le ha (show |-(offset u o G)*(phi (o-U)*(j-J))| ≤ H.val*(R.variation.val*h)
        by rw [abs_mul,abs_neg]; exact mul_le_mul hg.plain hv (abs_nonneg _) H.nonneg)
    have m := mul_le_mul_of_nonneg_left (add_le_add (add_le_add h₁ h₂) c) (ref_nonneg i r z)
    rw [reading_eq,reading_eq]
    change _ ≤ refWeight i r z*(h*(R.direct.val+H.val*R.variation.val)+budget k δ*R.drop.val)
    refine le_trans (le_of_eq ?_) (le_trans m (le_of_eq ?_))
    · simp only [j,J,f,F,U,X,massAt]
      ring
    dsimp only [δ]
    ring

def correction (o a d : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    a*Bayes.nominal o (receiver o) l i r z-d*massAt o l i r z

theorem mass_eq (o : ℝ) (l : Bool) (i : Index) (r : Bool) :
        massAt o l i r = Bayes.nominal o 0 l i r-Bayes.nominal o 1 l i r := by
    funext z
    rw [Pi.sub_apply,nominal_eq,nominal_eq]
    ring

theorem finite_correction (o a d : ℝ) (l : Bool) (i : Index) (r : Bool) :
        Integrable (correction o a d l i r) Shape.uniform := by
    have e : Integrable (massAt o l i r) Shape.uniform := by
        rw [mass_eq]
        exact (Bayes.finite ..).sub (Bayes.finite ..)
    exact ((Bayes.finite ..).const_mul a).sub (e.const_mul d)

theorem integrate_correction (o a d : ℝ) :
        sum (fun l i r => ∫ z, correction o a d l i r z ∂Shape.uniform) =
            -(d*fixedTotal false o) := by
    have aux (l : Bool) (i : Index) (r : Bool) :
            (∫ z, correction o a d l i r z ∂Shape.uniform) =
                a*(∫ z, Bayes.nominal o (receiver o) l i r z ∂Shape.uniform) -
                d*((∫ z, Bayes.nominal o 0 l i r z ∂Shape.uniform) -
                    ∫ z, Bayes.nominal o 1 l i r z ∂Shape.uniform) := by
        have h := (Bayes.finite o 0 l i r).sub (Bayes.finite o 1 l i r)
        simp only [correction,mass_eq]
        rw [integral_sub ((Bayes.finite ..).const_mul a) (h.const_mul d),
            integral_const_mul,integral_const_mul,
            integral_sub' (Bayes.finite ..) (Bayes.finite ..)]
    simp only [sum,aux,Finset.sum_sub_distrib,← Finset.mul_sum,Bayes.balance]
    ring

namespace Collected

variable {b : Request} {t u : Edges} {p v : Radii} {h o g G : ℝ} {R : Report}

theorem recover (hr : Collected b.two p v o R)
        (hg : Receivers s.model b t u (o+mid t) (o+mid u) g G)
        {α β : ℝ} {q : Bool → ℝ} (he : Exterior b t u (o+mid t) (o+mid u) g G α β q)
        (a d : ℝ) (w : Price)
        (test : ∀ l i r z, z ∈ Ioo (0:ℝ) 1 → ∀ Q : Band, Q.Valid p o l i r z →
            ∀ V W, allowed s.model b t u l (.face i r z) (V,0) (W,0) →
                α*readingAt t o g l i r z V+β*readingAt u o G l i r z W-
                    correction o a d l i r z ≤ refWeight i r z*w.eval (Q.bill b.two p v i r)) :
        d*fixedTotal false o ≤ w.eval R+∑ l, q l := by
    let S : Test := fun l i r z y => ∃ V W,
        allowed s.model b t u l (.face i r z) (V,0) (W,0) ∧
        y = α*readingAt t o g l i r z V+β*readingAt u o G l i r z W-
            correction o a d l i r z
    obtain ⟨B,hB,hcost⟩ := hr w S (by
        rintro l i r z hz Q hQ _ ⟨V,W,ok,rfl⟩
        exact test l i r z hz Q hQ V W ok)
    let A : Charges := fun l i r => ∫ z, correction o a d l i r z ∂Shape.uniform
    have hp : Panels s.model b t u (o+mid t) (o+mid u) g G α β 0 (B+A) := by
        intro l i r
        obtain ⟨f,hf,hp,hu⟩ := hB l i r
        have hc := finite_correction o a d l i r
        refine ⟨_,hf.add hc,?_,?_⟩
        · filter_upwards [hp] with z hz
          rintro _ ⟨V,W,ok,rfl⟩
          have e := hz _ ⟨V,W,ok,rfl⟩
          simp only [Pi.add_apply,weighted,dot,Pi.zero_apply,zero_mul,Finset.sum_const_zero,
              add_zero,mul_assoc]
          unfold readingAt at e
          exact sub_le_iff_le_add.mp e
        rw [integral_add' hf hc]
        exact add_le_add hu le_rfl
    have e := hg α β _ _ hp he
    have k : total (B+A) q = sum B+sum A+∑ l, q l := by
        simp only [total,sum,Pi.add_apply,Finset.sum_add_distrib]
    have n : sum A = -(d*fixedTotal false o) := integrate_correction o a d
    linarith only [e,k,n,hcost]

theorem left (hr : Collected b.two p v o R) (c : Configuration b t u p v h)
        (hg : Receivers s.model b t u (o+mid t) (o+mid u) g G)
        {a : ℝ} (ha : |a| = 1) (e : a*offset t o g = |offset t o g|) (k : Bool)
        {q : Bool → ℝ} (he : Exterior b t u (o+mid t) (o+mid u) g G a 0 q) :
        budget k (offset t o g)*fixedTotal false o ≤
            R.drift.val+budget k (offset t o g)*R.drop.val+∑ l, q l := by
    apply hr.recover hg he a _ (Price.absolute _ (budget_pos k (offset t o g)))
    intro l i r z hz Q hQ V W ok
    rw [zero_mul,add_zero]
    exact face_one ha e k hQ (c.follows hz ok).1 _ _

theorem right (hr : Collected b.two p v o R) (c : Configuration b t u p v h)
        (hg : Receivers s.model b t u (o+mid t) (o+mid u) g G)
        {a : ℝ} (ha : |a| = 1) (e : a*offset u o G = |offset u o G|) (k : Bool)
        {q : Bool → ℝ} (he : Exterior b t u (o+mid t) (o+mid u) g G 0 a q) :
        budget k (offset u o G)*fixedTotal false o ≤
            R.drift.val+budget k (offset u o G)*R.drop.val+∑ l, q l := by
    apply hr.recover hg he a _ (Price.absolute _ (budget_pos k (offset u o G)))
    intro l i r z hz Q hQ V W ok
    rw [zero_mul,zero_add]
    exact face_one ha e k hQ (c.follows hz ok).2.1 _ _

theorem paired (hr : Collected b.two p v o R) (c : Configuration b t u p v h)
        (hg : Receivers s.model b t u (o+mid t) (o+mid u) g G)
        {a : ℝ} (ha : |a| = 1) (k : Bool) (h2 : b.two = true)
        (e : a*(offset t o g-offset u o G) = |offset t o g-offset u o G|)
        {H : Bound} (hG : Fits (offset u o G) H)
        {q : Bool → ℝ} (he : Exterior b t u (o+mid t) (o+mid u) g G a (-a) q) :
        let d := budget k (offset t o g-offset u o G)
        d*fixedTotal false o ≤
            h*(R.direct.val+H.val*R.variation.val)+d*R.drop.val+∑ l, q l := by
    intro d
    apply hr.recover hg he 0 d (Price.paired _ (budget_pos k _) h c.positive.le H)
    intro l i r z hz Q hQ V W ok
    obtain ⟨f,g,step⟩ := c.follows hz ok
    rw [h2] at step
    rw [correction,zero_mul,zero_sub,sub_neg_eq_add,neg_mul,← sub_eq_add_neg,h2]
    exact face_two ha e k hQ f g c.positive.le step hG

end Collected

/-- Gaussian bounds on the two input rays, after shifting observations
by all admissible midpoints. Height includes the same shift of the
nominal receiver. -/
structure RayBox where
    peak : Bound
    floor : Bound
    reach : Bound
    height : Bound

namespace RayBox

def domain (p : Radii) (o : ℝ) (l : Bool) :=
    Icc (orient l o-p.phase.val) (orient l o+p.phase.val)

structure Valid (q : RayBox) (p : Radii) (o : ℝ) (l : Bool) : Prop where
    peak : ∀ y ∈ domain p o l, phi (gap y) ≤ q.peak.val
    floor : ∀ y ∈ domain p o l, q.floor.val ≤ lowerDensity y
    reach : ∀ y ∈ domain p o l, gap y ≤ q.reach.val
    height : ∀ y ∈ domain p o l, CoreStepsCert.height y (orient l (receiver o))+p.phase.val ≤
        q.height.val

def high := Bound.ofRatio 3740548 (10^22)
def low := Bound.lowRatio 2641706 (10^22)

def label (q : RayBox) := high*q.peak
def strip (q : RayBox) := low.down q.floor
def base (q : RayBox) := q.label*(q.height+1)
def slope (q : RayBox) (g : Bound) := (q.reach+1)*(q.height+g+1)
def rate (q : RayBox) (v : Radii) (g : Bound) :=
    q.label*(v.phase+q.slope g*v.phase+(1+q.slope g))

theorem high_le : (3.740548e-16:ℝ) ≤ high.val := by
    unfold high
    exact le_trans (by norm_num) (Bound.ratio_high 3740548 (by decide : 0 < 10^22))

theorem low_le : low.val ≤ (2.641706e-16:ℝ) := by
    unfold low
    exact le_trans (Bound.ratio_low 2641706 (by decide : 0 < 10^22)) (by norm_num)

variable {q : RayBox} {p v : Radii} {o g G y x a b d : ℝ} {l : Bool} {t u : Edges}

theorem peak_le (q : RayBox) : 3.740548e-16*q.peak.val ≤ q.label.val :=
    (mul_le_mul_of_nonneg_right high_le q.peak.nonneg).trans (Bound.mul_val ..)

theorem strip_le (q : RayBox) : q.strip.val ≤ 2.641706e-16*q.floor.val :=
    (Bound.val_down ..).trans (mul_le_mul_of_nonneg_right low_le q.floor.nonneg)

theorem base_le (q : RayBox) : 3.740548e-16*(q.peak.val*(q.height.val+1)) ≤ q.base.val := by
    rw [← mul_assoc]
    have h := Bound.mul_val q.label (q.height+1)
    rw [Bound.val_add,Bound.val_one] at h
    exact (mul_le_mul_of_nonneg_right q.peak_le (by linarith only [q.height.nonneg])).trans h

theorem mem (o : ℝ) (l : Bool) (ht : Fits (mid t) p.phase) :
        orient l (o+mid t) ∈ domain p o l := by
    have h := abs_le.mp ht.plain
    cases l <;> simp [domain,orient] <;> constructor <;> linarith only [h.1,h.2]

theorem Valid.peak_floor (valid : q.Valid p o l) : q.floor.val ≤ q.peak.val := by
    have h : orient l o ∈ domain p o l :=
        ⟨sub_le_self _ p.phase.nonneg,le_add_of_nonneg_right p.phase.nonneg⟩
    refine (valid.floor _ h).trans (le_trans ?_ (valid.peak _ h))
    apply phi_mono
    rw [abs_of_nonneg (gap_nonneg _),abs_of_nonneg (le_max_of_le_left (abs_nonneg _))]
    apply le_max_of_le_left
    rw [gap,edge,← max_sub_sub_right,sub_self,abs_sub_comm]
    exact max_le (le_abs_self _) (abs_nonneg _)

theorem Valid.height_le (valid : q.Valid p o l) (hy : y ∈ domain p o l)
        (ht : Fits (mid t) p.phase) :
        CoreStepsCert.height y (orient l (receiver o+mid t)) ≤ q.height.val := by
    have e : |orient l (receiver o)-orient l (receiver o+mid t)| ≤ p.phase.val := by
        rw [orient_sub,orient_abs,show receiver o-(receiver o+mid t) = -mid t by ring,abs_neg]
        exact ht.plain
    exact (abs_sub_le _ _ _).trans ((add_le_add le_rfl e).trans (valid.height _ hy))

theorem Valid.height_shift (valid : q.Valid p o l) (hy : y ∈ domain p o l)
        (ht : Fits (mid t) p.phase) {H : Bound} (hg : Fits (offset t o g) H) :
        CoreStepsCert.height y (orient l g) ≤ q.height.val+H.val := by
    have e : |orient l (receiver o+mid t)-orient l g| ≤ H.val := by
        rw [abs_sub_comm,orient_sub,orient_abs,← sub_sub]
        exact hg.plain
    exact (abs_sub_le _ _ _).trans (add_le_add (valid.height_le hy ht) e)

theorem cap (ht : Panel.Starting t) (l : Bool) : t l 5 ∈ Icc (40.312:ℝ) 40.432 :=
    ⟨(by norm_num : (40.312:ℝ) ≤ 40.3123).trans (ht.2.2 l).1,
        (ht.2.2 l).2.trans (by norm_num)⟩

open private exterior_bounds orient_row from Discharge.CoreStepsCert

theorem Valid.single (valid : q.Valid p o l) (ht : Panel.Starting t)
        (hp : Fits (mid t) p.phase) (ha : |a| = 1)
        (he : a*offset t o g = |offset t o g|) :
        Single l (t l 5) (o+mid t) g a (q.base.val-|offset t o g| * q.strip.val) := by
    let δ := |offset t o g|
    let B := q.peak.val*(q.height.val+1)
    have hn : 0 ≤ q.height.val+1 := by linarith only [q.height.nonneg]
    have hδ : 0 ≤ δ := abs_nonneg _
    have hq := mul_le_mul_of_nonneg_left q.strip_le hδ
    have bu : 3.740548e-16*B-2.641706e-16*(δ*q.floor.val) ≤ q.base.val-δ*q.strip.val := by
        unfold B
        linarith only [hq,q.base_le]
    intro z hz
    suffices e : Upper (source.restrict (Ioi (t l 5)))
            (fun x w => ∃ v, (∃ u, admissible (t l 5) z x u ∧ v = row (o+mid t) g l u) ∧ w = a*v)
            (3.740548e-16*B-2.641706e-16*(δ*q.floor.val)) by
        obtain ⟨f,hf,hx,hc⟩ := e
        exact ⟨f,hf,hx,hc.trans bu⟩
    apply strip_upper (cap ht l) (mul_nonneg q.peak.nonneg hn) (mul_nonneg hδ q.floor.nonneg)
    rintro x _ ⟨_,⟨w,hw,rfl⟩,rfl⟩
    have m := mem o l hp
    have b : a*row (o+mid t) (receiver o+mid t) l w ≤ B := by
        rw [orient_row]
        refine (le_abs_self _).trans ?_
        rw [abs_mul,ha,one_mul,orient_abs]
        refine (exterior_bounds _ _ (hz.1.trans hw.1)).2.1.trans ?_
        exact mul_le_mul (valid.peak _ m) (add_le_add (valid.height_le m hp) le_rfl)
            (add_nonneg (abs_nonneg _) zero_le_one) q.peak.nonneg
    rw [show a*row (o+mid t) g l w =
        a*row (o+mid t) (receiver o+mid t) l w - δ*phi (o+mid t-orient l w) by
            unfold row term δ
            rw [← he]
            unfold offset
            ring]
    refine ⟨(sub_le_self _ (mul_nonneg hδ (phi_pos _).le)).trans b,fun hx => ?_⟩
    exact sub_le_sub b (mul_le_mul_of_nonneg_left
        ((valid.floor _ m).trans (strip_density (cap ht l).1 hz hx hw l _)) hδ)

theorem Valid.rate_bound (valid : q.Valid p o l)
        (hu : Fits (mid u) p.phase) {H : Bound} (hG : Fits (offset u o G) H) :
        let Y := orient l (o+mid u)
        let a := orient l o-p.phase.val
        let b := orient l o+p.phase.val
        obsSlope a b (orient l G) ≤ q.peak.val*(q.slope H).val ∧
        sensitivity Y (orient l G) ≤ q.peak.val*(1+(q.slope H).val) := by
    intro Y a b
    have h : a ≤ b := by
        dsimp [a,b]
        linarith only [p.phase.nonneg]
    have ha : a ∈ domain p o l := ⟨le_rfl,h⟩
    have hb : b ∈ domain p o l := ⟨h,le_rfl⟩
    have hy : Y ∈ domain p o l := mem o l hu
    have upper {z X : ℝ} (hz : z ∈ domain p o l)
            (hX : X ≤ q.height.val+H.val) (hx : 0 ≤ X) :
            (gap z+1)*(X+1) ≤ (q.slope H).val := by
        have e := Bound.mul_val (q.reach+1) (q.height+H+1)
        simp only [Bound.val_add,Bound.val_one] at e
        exact (mul_le_mul (add_le_add (valid.reach z hz) le_rfl) (add_le_add hX le_rfl)
            (add_nonneg hx zero_le_one) (add_nonneg q.reach.nonneg zero_le_one)).trans e
    constructor
    · refine mul_le_mul (valid.peak b hb) (upper ha
          (max_le (valid.height_shift ha hu hG) (valid.height_shift hb hu hG))
          (le_max_of_le_left (abs_nonneg _))) ?_ q.peak.nonneg
      exact mul_nonneg (add_nonneg (gap_nonneg _) zero_le_one)
          (add_nonneg (le_max_of_le_left (abs_nonneg _)) zero_le_one)
    refine mul_le_mul (valid.peak Y hy) (add_le_add le_rfl
        (upper hy (valid.height_shift hy hu hG) (abs_nonneg _))) ?_ q.peak.nonneg
    exact add_nonneg zero_le_one (mul_nonneg (add_nonneg (gap_nonneg _) zero_le_one)
        (add_nonneg (abs_nonneg _) zero_le_one))

theorem Valid.upper (valid : q.Valid p o l) (ht : Panel.Starting t)
        (hp : Fits (mid t) p.phase) {H : Bound} (hg : Fits (offset t o g) H)
        (a : ℝ) :
        Single l (t l 5) (o+mid t) g a (|a| * (q.base.val+q.label.val*H.val)) := by
    have m := mem o l hp
    have bound : 3.740548e-16*(|a| * size (orient l (o+mid t)) (orient l g)) ≤
            |a| * (q.base.val+q.label.val*H.val) := by
        have s : size (orient l (o+mid t)) (orient l g) ≤ q.peak.val*(q.height.val+H.val+1) :=
            mul_le_mul (valid.peak _ m) (add_le_add (valid.height_shift m hp hg) le_rfl)
                (add_nonneg (abs_nonneg _) zero_le_one) q.peak.nonneg
        rw [mul_left_comm]
        apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
        have d := mul_le_mul_of_nonneg_right q.peak_le H.nonneg
        linarith only [s,d,q.base_le]
    intro z hz
    obtain ⟨f,hf,hx,hb⟩ := single_size l _ _ _ a
        ((by norm_num : (40.312:ℝ) < 40.3123).trans_le (ht.2.2 l).1) z hz
    exact ⟨f,hf,hx,hb.trans bound⟩

theorem rate_le (q : RayBox) (v : Radii) (H : Bound) :
        q.label.val*(v.phase.val+(q.slope H).val*v.phase.val+(1+(q.slope H).val)) ≤
            (q.rate v H).val := by
    refine le_trans ?_ (Bound.mul_val ..)
    apply mul_le_mul_of_nonneg_left _ q.label.nonneg
    simp only [Bound.val_add,Bound.val_one]
    exact add_le_add (add_le_add le_rfl (Bound.mul_val ..)) le_rfl

theorem Valid.label_strip (valid : q.Valid p o l) : q.strip.val ≤ q.label.val := by
    apply q.strip_le.trans
    refine le_trans ?_ q.peak_le
    exact mul_le_mul (by norm_num) valid.peak_floor q.floor.nonneg (by norm_num)

/-- The change of the receiver sign recovers the strip mass even when
the common phase moves in the opposite direction. -/
private theorem signed_charge {m P Q s u X d : ℝ} (hm : m ≤ X-d)
        (hs : 0 ≤ s) (hu : P ≤ u) (hl : s ≤ Q)
        (hsu : s ≤ u) (hx : 0 ≤ X) (hd : 0 ≤ d) :
        max m 0*P-max (-m) 0*Q ≤ X*u-d*s := by
    have e := mul_le_mul_of_nonneg_right hm hs
    rcases le_total m 0 with h|h
    · rw [max_eq_right h,max_eq_left (neg_nonneg.mpr h),zero_mul]
      linarith only [e,mul_le_mul_of_nonneg_left hl (neg_nonneg.mpr h),
          mul_le_mul_of_nonneg_left hsu hx]
    rw [max_eq_left h,max_eq_right (neg_nonpos.mpr h),zero_mul]
    have hm' : m ≤ X := by linarith only [hm, hd]
    linarith only [e,mul_le_mul_of_nonneg_left hu h,
        mul_le_mul_of_nonneg_right hm' (sub_nonneg.mpr hsu)]

theorem Valid.couple (valid : q.Valid p o l) (ht : Panel.Starting t)
        (hp : Fits (mid t) p.phase) (hu : Fits (mid u) p.phase)
        {H : Bound} (hG : Fits (offset u o G) H) {h α m X : ℝ}
        (hh : 0 ≤ h) (hv : Fits (mid t-mid u) v.phase h)
        (hm : α*(G-g) ≤ X-m) (hx : 0 ≤ X) (hn : 0 ≤ m) :
        ∃ w, Coupled l (t l 5) (o+mid t) g (o+mid u) G h α (-α) w ∧
            w ≤ X*q.label.val-m*q.strip.val +
                |α| * h*q.label.val*((q.slope H).val*v.phase.val+(1+(q.slope H).val)) := by
    let P := phi (gap (orient l (o+mid t)))
    let Q := lowerDensity (orient l (o+mid t))
    let S := obsSlope (orient l o-p.phase.val) (orient l o+p.phase.val) (orient l G)
    let K := sensitivity (orient l (o+mid u)) (orient l G)
    have hy := mem o l hp
    have hY := mem o l hu
    refine ⟨_,coupled_change (g := g) (G := G) (d := h) (α := α) (cap ht l) hy hY,?_⟩
    have hP : 3.740548e-16*P ≤ q.label.val :=
        (mul_le_mul_of_nonneg_left (valid.peak _ hy) (by norm_num)).trans q.peak_le
    have hQ : q.strip.val ≤ 2.641706e-16*Q :=
        q.strip_le.trans (mul_le_mul_of_nonneg_left (valid.floor _ hy) (by norm_num))
    have e := signed_charge hm q.strip.nonneg hP hQ valid.label_strip hx hn
    have h₁ : 3.740548e-16*S*|o+mid t-(o+mid u)| ≤
            q.label.val*(q.slope H).val*(v.phase.val*h) := by
        rw [add_sub_add_left_eq_sub]
        have f := mul_le_mul_of_nonneg_left (valid.rate_bound hu hG).1
            (by norm_num : (0:ℝ) ≤ 3.740548e-16)
        rw [← mul_assoc] at f
        exact mul_le_mul (f.trans (mul_le_mul_of_nonneg_right q.peak_le (q.slope H).nonneg))
            hv (abs_nonneg _) (mul_nonneg q.label.nonneg (q.slope H).nonneg)
    have h₂ : K*(h*survival 40.312) ≤ q.label.val*(1+(q.slope H).val)*h := by
        have hn : 0 ≤ survival 40.312 := (survival_pos _).le
        rw [mul_comm h,← mul_assoc,mul_comm K]
        apply mul_le_mul_of_nonneg_right _ hh
        refine (mul_le_mul_of_nonneg_left (valid.rate_bound hu hG).2 hn).trans ?_
        rw [← mul_assoc]
        exact mul_le_mul_of_nonneg_right
            ((mul_le_mul_of_nonneg_right exterior_mass q.peak.nonneg).trans q.peak_le)
            (add_nonneg zero_le_one (q.slope H).nonneg)
    rw [abs_neg]
    change 3.740548e-16*(max (α*(G-g)) 0*P+|α| * (S*|o+mid t-(o+mid u)|)) -
        2.641706e-16*(max (-(α*(G-g))) 0*Q)+|α| * (K*(h*survival 40.312)) ≤ _
    linarith only [e, mul_le_mul_of_nonneg_left h₁ (abs_nonneg α),
        mul_le_mul_of_nonneg_left h₂ (abs_nonneg α)]

end RayBox

/-- Both rays contributing to one observation interval. -/
abbrev Rays := Bool → RayBox

def both (f : Bool → Bound) := f true+f false

theorem both_eq (f : Bool → Bound) : (both f).val = ∑ l, (f l).val := by
    rw [both,Bound.val_add,Fintype.sum_bool]

namespace Rays

def base (a : Rays) := both (fun l => (a l).base)
def strip (a : Rays) := both (fun l => (a l).strip)
def label (a : Rays) := both (fun l => (a l).label)
def rate (a : Rays) (v : Radii) (g : Bound) := both (fun l => (a l).rate v g)
def Valid (a : Rays) (p : Radii) (o : ℝ) := ∀ l, (a l).Valid p o l

def denominator (a : Rays) (R : Report) (P : Bound) := P-R.drop+a.strip
def distance (a : Rays) (R : Report) (P cap : Bound) :=
    min ((R.drift+a.base).div (a.denominator R P)) cap
def speed (a : Rays) (v : Radii) (R : Report) (P g : Bound) :=
    (R.direct+g*R.variation+a.rate v g).div (a.denominator R P)

variable {b : Request} {t u : Edges} {p v : Radii} {h o g G : ℝ}
    {R : Report} {a : Rays} {P C H F : Bound}

theorem signs (x : ℝ) : ∃ σ : ℝ, |σ| = 1 ∧ σ*x = |x| := by
    rcases le_total 0 x with h|h
    · exact ⟨1,by simp,by rw [one_mul,abs_of_nonneg h]⟩
    exact ⟨-1,by simp,by rw [neg_one_mul,abs_of_nonpos h]⟩

theorem denom {M : ℝ} (hP : P.val ≤ fixedTotal false o)
        (h : ∀ k, budget k M*fixedTotal false o ≤
            g+budget k M*R.drop.val-|M| * a.strip.val) :
        |M| * (a.denominator R P).val ≤ g := by
    have h₀ := h false
    have h₁ := h true
    simp only [budget,if_true,Bool.false_eq_true,if_false] at h₀ h₁
    rw [denominator,Bound.val_add,Bound.val_sub,mul_add]
    rcases le_total P.val R.drop.val with e|e
    · rw [max_eq_right (sub_nonpos.mpr e)]
      linarith only [h₀]
    rw [max_eq_left (sub_nonneg.mpr e)]
    linarith only [h₁,mul_le_mul_of_nonneg_left hP (abs_nonneg M)]

theorem distance_le {M : ℝ} (hP : P.val ≤ fixedTotal false o)
        (hd : 0 < (a.denominator R P).n) (hc : |M| ≤ C.val)
        (h : ∀ k, budget k M*fixedTotal false o ≤
            R.drift.val+budget k M*R.drop.val+∑ l, ((a l).base.val-|M| * (a l).strip.val)) :
        Fits M (a.distance R P C) := by
    apply Fits.of_abs
    rw [distance,Bound.val_min]
    refine le_min (le_trans ?_ (Bound.div_val _ _ hd)) hc
    rw [le_div_iff₀ (Bound.pos hd),Bound.val_add]
    apply denom hP
    intro k
    have r := h k
    rw [Finset.sum_sub_distrib,← Finset.mul_sum] at r
    rw [base,strip,both_eq,both_eq]
    linarith only [r]

theorem distances (ha : a.Valid p o) (c : Configuration b t u p v h)
        (hr : Collected b.two p v o R) (hP : P.val ≤ fixedTotal false o)
        (hd : 0 < (a.denominator R P).n)
        (hg : Receivers s.model b t u (o+mid t) (o+mid u) g G)
        (hc : |offset t o g| ≤ C.val ∧ |offset u o G| ≤ C.val) :
        Fits (offset t o g) (a.distance R P C) ∧ Fits (offset u o G) (a.distance R P C) := by
    have ht := c.here.angle (Radii.left c.ends)
    have hu := c.here.angle (Radii.right c.ends)
    rw [relative_mid] at ht hu
    constructor
    · apply distance_le hP hd hc.1
      obtain ⟨σ,hσ,e⟩ := signs (offset t o g)
      intro k
      apply hr.left c hg hσ e k
      intro l
      let q := (a l).base.val-|offset t o g| * (a l).strip.val
      refine Or.inl ⟨q,(ha l).single c.ends.left ht hσ e,?_⟩
      change Single l _ _ _ _ (q-q)
      rw [sub_self]
      exact (idle u _ _).2 l
    apply distance_le hP hd hc.2
    obtain ⟨σ,hσ,e⟩ := signs (offset u o G)
    intro k
    apply hr.right c hg hσ e k
    intro l
    refine Or.inl ⟨0,(idle t _ _).2 l,?_⟩
    rw [sub_zero]
    exact (ha l).single c.ends.right hu hσ e

theorem Valid.coupled (ha : a.Valid p o) (c : Configuration b t u p v h)
        (hb : b.two = true) (hG : Fits (offset u o G) H)
        {α m X : ℝ} (hm : α*(G-g) ≤ X-m) (hx : 0 ≤ X) (hn : 0 ≤ m) :
        ∃ q, Exterior b t u (o+mid t) (o+mid u) g G α (-α) q ∧
            ∑ l, q l ≤ X*a.label.val-m*a.strip.val+
              |α| * h*((a.rate v H).val-v.phase.val*a.label.val) := by
    have ht := c.here.angle (Radii.left c.ends)
    have hu := c.here.angle (Radii.right c.ends)
    rw [relative_mid] at ht hu
    have hv := c.step.angle (Radii.delta c.ends)
    rw [mid_shifts,hb,diff,if_pos rfl] at hv
    choose q e hq using fun l =>
        (ha l).couple c.ends.left ht hu hG c.positive.le hv hm hx hn
    refine ⟨q,fun l => Or.inr ⟨hb,by rw [c.outer hb]; exact e l⟩,?_⟩
    rw [label,strip,rate,both_eq,both_eq,both_eq,Finset.mul_sum,Finset.mul_sum,Finset.mul_sum,
        ← Finset.sum_sub_distrib,← Finset.sum_sub_distrib,Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro l _
    have k := mul_le_mul_of_nonneg_left ((a l).rate_le v H)
        (mul_nonneg (abs_nonneg α) c.positive.le)
    linarith only [hq l,k]

theorem speed_bound (ha : a.Valid p o) (c : Configuration b t u p v h)
        (hr : Collected b.two p v o R) (hP : P.val ≤ fixedTotal false o)
        (hd : 0 < (a.denominator R P).n)
        (hg : Receivers s.model b t u (o+mid t) (o+mid u) g G)
        (hb : b.two = true) (hG : Fits (offset u o G) H) :
        Fits (offset t o g-offset u o G) (a.speed v R P H) h := by
    let M := offset t o g-offset u o G
    obtain ⟨α,hα,eq⟩ := signs M
    have hm : α*(G-g) ≤ v.phase.val*h-|M| := by
        have hv := c.step.angle (Radii.delta c.ends)
        rw [mid_shifts,hb,diff,if_pos rfl] at hv
        have z := (le_abs_self (-(α*(mid t-mid u)))).trans
            (show |-(α*(mid t-mid u))| ≤ v.phase.val*h by
                rw [abs_neg,abs_mul,hα,one_mul]; exact hv)
        rw [← eq]
        unfold M offset
        linarith only [z]
    obtain ⟨q,he,hq⟩ := ha.coupled c hb hG hm
        (mul_nonneg v.phase.nonneg c.positive.le) (abs_nonneg M)
    rw [hα] at hq
    have upper : |M| * (a.denominator R P).val ≤
            h*(R.direct.val+H.val*R.variation.val+(a.rate v H).val) := by
        apply denom hP
        intro k
        have le := hr.paired c hg hα k hb eq hG he
        dsimp only at le
        linarith only [hq,le]
    unfold Fits speed
    refine le_trans ?_ (mul_le_mul_of_nonneg_right (Bound.div_val _ _ hd) c.positive.le)
    rw [div_mul_eq_mul_div,le_div_iff₀ (Bound.pos hd),Bound.val_add,Bound.val_add,mul_comm _ h]
    exact upper.trans (mul_le_mul_of_nonneg_left
        (add_le_add (add_le_add le_rfl (Bound.mul_val ..)) le_rfl) c.positive.le)

end Rays

end Numeric
end Envelope
end
end Witsenhausen.Anchor.Discharge.CoreStepsCert
