import AnchorFeasible
import AnchorSeventhScale
import AnchorTripleData

/-! Bounds for the likelihood relative to the start atom. The lower
bound uses a tangent to the exponential at the moment floor. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace SeventhTest

open Shape Lateral

variable {s t v y z u d a b c r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

structure Strip (f : ℝ → ℝ) (s t a r : ℝ) : Prop extends Scale s t r where
    meas : Measurable f
    values : ∀ x ∈ Ioo s t, f x-a ∈ Icc (0:ℝ) (inc s x)
    growth : ∀ x ∈ Ioo s t, ∀ y ∈ Ioo s t, x ≤ y → f y-f x ∈ Icc (0:ℝ) (inc x y)

def signalMass (f : ℝ → ℝ) (s t y : ℝ) := ∫ x in Ioo s t, phi (y-f x) ∂source
def excessMass (f : ℝ → ℝ) (s t a y : ℝ) :=
    ∫ x in Ioo s t, Panel.term y a (f x) ∂source

def slope (y a : ℝ) := max (y-a) 0
def jensen (y a r : ℝ) := -(slope a y*r+r^2)

theorem int_on (h : Continuous f) : IntegrableOn f (Ioo s t) source :=
    h.integrableOn_Icc.mono_set Ioo_subset_Icc_self

theorem translated (v u a : ℝ) :
        phi (v-u) = phi (v-a)*Real.exp ((v-a)*(u-a)-(u-a)^2/2) := by
    rw [phi_exp,phi_exp (v-a),mul_assoc,← Real.exp_add]
    congr 2
    ring

theorem tangent (u z : ℝ) : Real.exp z*(u-z+1) ≤ Real.exp u := by
    refine (mul_le_mul_of_nonneg_left (Real.add_one_le_exp _) (Real.exp_pos _).le).trans ?_
    rw [← Real.exp_add,add_sub_cancel]

namespace Strip

variable (h : Strip f s t a r)

include h

theorem generating_le (e : r*slope y a < 1) :
        signalMass f s t y ≤ phi (y-a)*(mass s t/(1-r*slope y a)) := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_left
        (h.toScale.generating (le_max_right _ _) e) (phi_pos (y-a)).le)
    rw [← integral_const_mul]
    apply setIntegral_mono_on (kernel_integrable h.meas y).integrableOn
        (int_on (by unfold inc; fun_prop)) measurableSet_Ioo
    intro x hx
    rw [translated _ _ a]
    refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (phi_pos _).le
    obtain ⟨i,j⟩ := h.values x hx
    exact (sub_le_self _ (by positivity)).trans
        (mul_le_mul (le_max_left _ _) j i (le_max_right _ _))

theorem first_ge (e : inc s t ≤ 2*(y-a)) :
        phi (y-a)*mass s t ≤ signalMass f s t y := by
    rw [mul_comm,mass,← smul_eq_mul,← setIntegral_const]
    refine setIntegral_mono_on (integrable_const _).integrableOn
        (kernel_integrable h.meas y).integrableOn measurableSet_Ioo fun x hx => ?_
    obtain ⟨i,j⟩ := h.values x hx
    have k : f x-a ≤ 2*(y-a) :=
        j.trans ((show inc s x ≤ inc s t by unfold inc; linarith only [hx.2]).trans e)
    apply phi_mono
    rw [← sq_le_sq]
    nlinarith only [mul_le_mul_of_nonneg_left k i]

theorem second_ge (y : ℝ) :
        phi (y-a)*Real.exp (jensen y a r)*mass s t ≤ signalMass f s t y := by
    let c := jensen y a r
    let d := slope a y
    let w := phi (y-a)*Real.exp c
    let F (x : ℝ) := 1-c-d*inc s x-(1/2)*inc s x^2
    have j := (le_max_right (a-y) (0:ℝ))
    have low (x : ℝ) (e : x ∈ Ioo s t) : w*F x ≤ phi (y-f x) := by
        rw [translated _ _ a]
        unfold w
        rw [mul_assoc]
        apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
        refine le_trans ?_ (tangent _ c)
        apply mul_le_mul_of_nonneg_left _ (Real.exp_pos _).le
        obtain ⟨u,v⟩ := h.values x e
        have k := mul_le_mul (le_max_left (a-y) (0:ℝ)) v u j
        unfold F d slope
        linarith only [k,pow_le_pow_left₀ u v 2]
    have i : IntegrableOn (fun x => d*inc s x) (Ioo s t) source :=
        int_on (by unfold inc; fun_prop)
    have k : IntegrableOn (fun x => (1/2)*inc s x^2) (Ioo s t) source :=
        int_on (by unfold inc; fun_prop)
    have n := setIntegral_mono_on (int_on (by unfold F inc; fun_prop))
        (kernel_integrable h.meas y).integrableOn measurableSet_Ioo low
    rw [integral_const_mul] at n
    refine le_trans ?_ n
    apply mul_le_mul_of_nonneg_left _ (mul_nonneg (phi_pos _).le (Real.exp_pos _).le)
    unfold F
    rw [integral_sub ((integrable_const _).sub' i) k,integral_sub (integrable_const _) i,
        setIntegral_const,smul_eq_mul,integral_const_mul,integral_const_mul]
    have m := mul_le_mul_of_nonneg_left h.toScale.mean (show 0 ≤ d from j)
    unfold c jensen
    change mass s t ≤ mass s t * _ - _ - _
    unfold d at m ⊢
    linarith only [m,h.toScale.second]

end Strip

end SeventhTest

namespace SeventhTest

open Shape Lateral

variable {s t v y z u d a b c r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

/-! Gaussian hazard and the tilted two-point bound imply the posterior
mean estimate with rate (1/r - tilt)/23. -/

def rate (y a r : ℝ) := (1-r*slope y a)/(23*r)

/-- Displacements are relative to the starting action. The moments here
are unnormalized, so the formulas do not divide by a small density. -/
structure Likelihood (s t a r y D N : ℝ) : Prop where
    positive : 0 < D
    lower : phi (y-a)*Real.exp (jensen y a r)*(survival s-survival t) ≤ D
    base : inc s t ≤ 2*(y-a) → phi (y-a)*(survival s-survival t) ≤ D
    upper : D ≤ phi (y-a)*((survival s-survival t)/(1-r*slope y a))
    first : 0 ≤ N
    excess : N ≤ r/(1-r*slope y a)*D

namespace Strip

variable (h : Strip f s t a r)

include h

theorem rate_bound (e : r*slope y a < 1) :
        excessMass f s t a y ≤ r/(1-r*slope y a)*signalMass f s t y := by
    let k := rate y a r
    let c := r/(1-r*slope y a)
    have j := h.toScale.good
    have z := sub_pos.mpr e
    have d : 0 < k := div_pos z (by positivity)
    have m : k ≤ s/25-slope y a/23 := by
        unfold k rate
        rw [div_le_iff₀ (by positivity)]
        linarith only [h.size]
    have cg : 1/k = 23*c := by
        unfold k rate c
        field_simp
    have v := GaussianOrder.strip_mean h.width d (by norm_num : (0:ℝ) < 23)
        cg.le m h.meas h.values h.growth
    have f : influence f y (a+c) = fun x =>
            Panel.term y a (f x)-c*phi (y-f x) := by
        funext x
        unfold influence Panel.term
        ring
    rw [f,integral_sub (Panel.term_int h.meas _ _).integrableOn
        ((kernel_integrable h.meas _).const_mul _).integrableOn,integral_const_mul] at v
    exact sub_nonpos.mp v

theorem factors (e : r*slope y a < 1) :
        Likelihood s t a r y (signalMass f s t y) (excessMass f s t a y) := by
    refine ⟨(mul_pos (mul_pos (phi_pos _) (Real.exp_pos _))
        (source_Ioo h.width)).trans_le (h.second_ge y),?_,?_,?_,
        setIntegral_nonneg measurableSet_Ioo (fun x i =>
            mul_nonneg (h.values x i).1 (phi_pos _).le),h.rate_bound e⟩
    · rw [← strip_mass h.width]
      exact h.second_ge _
    · rw [← strip_mass h.width]
      exact h.first_ge
    rw [← strip_mass h.width]
    exact h.generating_le e

end Strip

end SeventhTest

namespace SeventhTest

open Shape Lateral

variable {s t v y z u a b c r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

/-! The incoming and outgoing experiments have different adjacent
populations. The eighth and later actions are allowed to move. -/

/-- The test action is B + u. A and B are consecutive outgoing actions.
The left and right strips are (s,t) and (t,v). -/
structure Window where
    s : ℝ
    t : ℝ
    v : ℝ
    A : ℝ
    B : ℝ
    r : ℝ
    R : ℝ
    u : ℝ

namespace Window

variable (W : Window)

def d := W.B-W.A
def action := W.B+W.u
def cut := crossing W.s W.t W.d

structure Common : Prop where
    gap : W.d ∈ Icc (8.4:ℝ) 12.125
    action : W.action ∈ Icc (44.57489:ℝ) 57
    test : W.u ∈ Icc (0:ℝ) 0.66
    narrow : inc W.s W.t ≤ 0.66
    far : inc W.t W.v ≤ 1
    tail : survival W.v / survival W.t ≤ Real.exp (-13.9)
    prior : W.r ≤ 0.0341
    next : W.R ≤ 0.027

structure Incoming : Prop extends W.Common where
    start : W.s ∈ Icc (31.97209:ℝ) 31.97211
    second : W.t ∈ Icc (40.36884:ℝ) 40.37449
    atom : W.A ∈ Icc (35.87759:ℝ) 35.87786
    target : W.B ∈ Icc (44.57489:ℝ) 44.60836
    left : W.r = 0.0341
    right : W.R = 0.027

structure Outgoing : Prop extends W.Common where
    start : W.s ∈ Icc (40.36884:ℝ) 40.37449
    second : W.t ∈ Icc (47.55:ℝ) 55.4
    atom : W.A ∈ Icc (44.57489:ℝ) 44.60836
    center : W.cut ∈ Icc (2.6:ℝ) (0.38*W.d)
    low : W.u = 0
    left : W.r = 0.027
    right : W.R = 0.023

def inside := W.Incoming ∨ W.Outgoing

/-- Only used in the derivation. No chart or signal occurs in the numerical data. -/
structure Data (p : Policy) where
    stat : Stationary p
    box : W.inside
    early : ℝ
    between : early ≤ W.s
    close : 31.97 ≤ early
    first : ∀ x < early, p.signal x ≤ 28.4
    second : ∀ x ∈ Ioo early W.s, p.signal x ≤ 36.3 ∧ W.Outgoing
    left : Strip p.signal W.s W.t W.A W.r
    right : Strip p.signal W.t W.v W.B W.R
    late : ∀ x > W.v, W.B+8.4 ≤ p.signal x

end Window

def incoming (p : Policy) (q : Chart) (u : ℝ) : Window :=
    ⟨q.y false,q.h false,seventhCut q,after p false (q.y false),after p false (q.h false),
        0.0341,0.027,u⟩

def outgoing (p : Policy) (q : Chart) : Window :=
    ⟨q.h false,seventhCut q,q.cut false 2,after p false (q.h false),seventhAction p q,
        0.027,0.023,0⟩

theorem physical_strip (m : Stationary p) (w : Scale s t r)
        (e : PhysicalLip p false s t (1/23)) :
        Strip p.signal s t (after p false s) r := by
    refine ⟨w,p.measurable_signal,fun x i => ?_,fun x i y j k => ?_⟩
    · have h := e x ⟨i.1.le,i.2.le⟩ s ⟨le_rfl,w.width.le⟩
      rw [trace,if_neg i.1.ne',if_neg i.2.ne,trace,if_pos rfl,abs_of_pos (sub_pos.mpr i.1)] at h
      exact ⟨sub_nonneg.mpr (m.ordered.rightLim_le i.1),
          (abs_le.mp h).2.trans_eq (by unfold inc; ring)⟩
    have h := e y ⟨j.1.le,j.2.le⟩ x ⟨i.1.le,i.2.le⟩
    rw [trace,if_neg j.1.ne',if_neg j.2.ne,trace,if_neg i.1.ne',if_neg i.2.ne,
        abs_of_nonneg (sub_nonneg.mpr k)] at h
    exact ⟨sub_nonneg.mpr (m.ordered k),(abs_le.mp h).2.trans_eq (by unfold inc; ring)⟩

theorem old_limit (h : Root p q) {x : ℝ} (e : x < q.y false) : p.signal x ≤ 28.4 := by
    have g := h.core.sides false
    have d : q.w false < q.y false := by linarith only [g.fourth.2,g.fifth.1]
    have z := (g.fourth_range _ ⟨d.le,le_rfl⟩).2
    rw [trace,if_neg d.ne',if_pos rfl] at z
    exact (h.equations.ordered.le_leftLim e).trans z

end SeventhTest

namespace SeventhTest

open Shape Lateral

variable {s t v y z u d a b c r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

variable (h : Root p q) (i : SeventhInput p q)

/-! Pass the exact localization intervals into the two strip experiments.
The far mass is estimated starting after the next cut. -/

include h in
theorem first_geometry :
        Geometry p false (q.h false) (seventhCut q) (q.cut false 2) := by
    have j := h.geometry false 1
    rwa [show q.prev false 1 = q.h false from q.start false] at j

include h in
theorem prior_geometry :
        Geometry p false (q.y false) (q.h false) (seventhCut q) := by
    have j := h.geometry false 0
    rwa [Chart.prev,q.start] at j

include h i

theorem middle_strip : Strip p.signal (q.h false) (seventhCut q)
        (after p false (q.h false)) 0.027 := by
    apply physical_strip h.equations _ ((prior_geometry h).lip.relax (by norm_num))
    exact ⟨by linarith only [i.sixth.1],by linarith only [i.sixth.2,i.seventh.1],
        by linarith only [i.sixth.1]⟩

theorem starts (j : u ∈ Icc (0:ℝ) 0.66) : (incoming p q u).Incoming := by
    refine ⟨⟨?_,?_,j,?_,?_,(prior_geometry h).probability,le_rfl,le_rfl⟩,
        Ioo_subset_Icc_self i.fifth,Ioo_subset_Icc_self i.sixth,Ioo_subset_Icc_self i.prior,
        Ioo_subset_Icc_self i.action,rfl,rfl⟩
    · change after p false (q.h false) - after p false (q.y false) ∈ _
      constructor <;> linarith only [i.action.1,i.action.2,i.prior.1,i.prior.2]
    · change after p false (q.h false)+u ∈ _
      constructor <;> linarith only [i.action.1,i.action.2,j.1,j.2]
    · change (q.h false-q.y false)/23 ≤ 0.66
      linarith only [i.sixth.2,i.fifth.1]
    change (seventhCut q-q.h false)/23 ≤ 1
    linarith only [i.seventh.2,i.sixth.1]

def first_data (j : u ∈ Icc (0:ℝ) 0.66) : (incoming p q u).Data p := by
    refine ⟨h.equations,Or.inl (starts h i j),q.y false,le_rfl,(h.core.sides false).fifth.1,
        fun _ e => old_limit h e,?_,?_,middle_strip h i,?_⟩
    · exact fun _ e => False.elim (lt_asymm e.1 e.2)
    · apply physical_strip h.equations _
          (((h.core.sides false).lip 5).relax (by change (0.041:ℝ) ≤ 1/23; norm_num))
      change Scale (q.y false) (q.h false) 0.0341
      exact ⟨by linarith only [i.fifth.1],by linarith only [i.fifth.2,i.sixth.1],
          by linarith only [i.fifth.1]⟩
    intro x e
    exact (show after p false (q.h false)+8.4 ≤ after p false (seventhCut q) from
        by linarith only [show 8.4 ≤ after p false (seventhCut q)-after p false (q.h false)
            from i.step.1]).trans (h.equations.ordered.rightLim_le e)

theorem stops : (outgoing p q).Outgoing := by
    have g := first_geometry h
    refine ⟨⟨i.step,?_,⟨le_rfl,by norm_num [outgoing]⟩,?_,?_,g.probability,
        by norm_num [outgoing],by norm_num [outgoing]⟩,
        Ioo_subset_Icc_self i.sixth,Ioo_subset_Icc_self i.seventh,Ioo_subset_Icc_self i.action,
        ⟨g.cross.1,g.cross.2.1⟩,rfl,rfl,rfl⟩
    · change after p false (seventhCut q)+0 ∈ _
      have k := i.step
      unfold jumpDistance at k
      constructor <;> linarith only [k.1,k.2,i.action.1,i.action.2]
    · change (seventhCut q-q.h false)/23 ≤ 0.66
      linarith only [i.seventh.2,i.sixth.1]
    change (q.cut false 2-seventhCut q)/23 ≤ 1
    have j := h.geometry false 2
    change Geometry p false (seventhCut q) (q.cut false 2) _ at j
    linarith only [j.distance.2,j.step.2,i.seventh.2]

def next_data : (outgoing p q).Data p := by
    have g := first_geometry h
    have y : q.y false < q.h false := by linarith only [i.fifth.2,i.sixth.1]
    refine ⟨h.equations,Or.inr (stops h i),q.y false,y.le,(h.core.sides false).fifth.1,
        fun _ e => old_limit h e,?_,middle_strip h i,?_,?_⟩
    · intro x e
      change x ∈ Ioo (q.y false) (q.h false) at e
      have k := ((h.core.sides false).fifth_range x ⟨e.1.le,e.2.le⟩).2
      rw [trace,if_neg e.1.ne',if_neg e.2.ne] at k
      exact ⟨k,stops h i⟩
    · apply physical_strip h.equations _ (g.lip.relax (by norm_num))
      change Scale (seventhCut q) (q.cut false 2) 0.023
      exact ⟨by linarith only [i.seventh.1],by linarith only [g.length],
          by linarith only [i.seventh.1]⟩
    intro x e
    have k : 8.4 ≤ after p false (q.cut false 2)-seventhAction p q :=
        (h.geometry false 2).distance.1
    exact (show seventhAction p q+8.4 ≤ after p false (q.cut false 2)
        from by linarith only [k]).trans (h.equations.ordered.rightLim_le e)

end SeventhTest

namespace SeventhTest

open Shape Lateral

variable {s t v y z u d a b c r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

namespace Window

variable {W : Window}

/-! A two-band conditional mean and its signed residual. The local
normalization cancels before the other populations are added. -/

def obs (W : Window) (z : ℝ) := W.action-z

def First (W : Window) (z : ℝ) := phi (W.obs z-W.A)*(survival W.s-survival W.t)
def Last (W : Window) (z : ℝ) := phi (W.obs z-W.B)*survival W.t

theorem inside.common (h : W.inside) : W.Common :=
    Or.elim h Incoming.toCommon Outgoing.toCommon

theorem inside.positive (h : W.inside) :
        0 < W.r ∧ 0 < W.R ∧ W.s < W.t := by
    rcases h with j|j
    · rw [j.left,j.right]
      exact ⟨by norm_num,by norm_num,by linarith only [j.start.2,j.second.1]⟩
    rw [j.left,j.right]
    exact ⟨by norm_num,by norm_num,by linarith only [j.start.2,j.second.1]⟩

theorem inside.first_pos (h : W.inside) (z : ℝ) : 0 < W.First z :=
    mul_pos (phi_pos _) (sub_pos.mpr (survival_strict h.positive.2.2))

theorem last_pos (W : Window) (z : ℝ) : 0 < W.Last z :=
    mul_pos (phi_pos _) (survival_pos _)

theorem left_slope (W : Window) (z : ℝ) :
        slope (W.obs z) W.A = max (W.d+W.u-z) 0 := by
    unfold slope d obs action
    congr 1
    ring

theorem right_slope (W : Window) (z : ℝ) :
        slope (W.obs z) W.B = max (W.u-z) 0 := by
    unfold slope obs action
    congr 1
    ring

theorem inside.gains (h : W.inside) (e : z ∈ Icc (-7:ℝ) 7) :
        W.r*slope (W.obs z) W.A < 1 ∧ W.R*slope (W.obs z) W.B < 1 := by
    rw [left_slope,right_slope]
    have m := h.common
    constructor
    · have k : max (W.d+W.u-z) 0 ≤ 19.785 :=
          max_le (by linarith only [m.gap.2,m.test.2,e.1]) (by norm_num)
      exact (mul_le_mul m.prior k (le_max_right _ _) (by norm_num)).trans_lt (by norm_num)
    have k : max (W.u-z) 0 ≤ 7.66 :=
        max_le (by linarith only [m.test.2,e.1]) (by norm_num)
    exact (mul_le_mul m.next k (le_max_right _ _) (by norm_num)).trans_lt (by norm_num)

structure Pair where
    D : ℝ
    E : ℝ
    N : ℝ
    M : ℝ

def Pair.prob (P : Pair) := P.D/(P.D+P.E)
def Pair.loss (P : Pair) := (P.N+P.M)/(P.D+P.E)
def localError (W : Window) (P : Pair) := W.u+W.d*P.prob-P.loss
def localMean (W : Window) (P : Pair) := W.action-W.localError P

structure Compared (W : Window) (P : Pair) (z : ℝ) : Prop where
    box : W.inside
    range : z ∈ Icc (-7:ℝ) 7
    left : Likelihood W.s W.t W.A W.r (W.obs z) P.D P.N
    right : Likelihood W.t W.v W.B W.R (W.obs z) P.E P.M

variable {P : Pair}

def adjacent (W : Window) (f : ℝ → ℝ) (z : ℝ) : Pair :=
    ⟨signalMass f W.s W.t (W.obs z),signalMass f W.t W.v (W.obs z),
        excessMass f W.s W.t W.A (W.obs z),excessMass f W.t W.v W.B (W.obs z)⟩

theorem Data.test (h : W.Data p) (e : z ∈ Icc (-7:ℝ) 7) :
        W.Compared (W.adjacent p.signal z) z :=
    ⟨h.box,e,h.left.factors (h.box.gains e).1,h.right.factors (h.box.gains e).2⟩

namespace Compared

variable (h : W.Compared P z)

include h

theorem sum : 0 < P.D+P.E := add_pos h.left.positive h.right.positive

theorem prob : P.prob ∈ Icc (0:ℝ) 1 :=
    ⟨(div_pos h.left.positive h.sum).le,
        (div_le_one h.sum).mpr (le_add_of_nonneg_right h.right.positive.le)⟩

theorem bare : W.First z ≤ P.D := by
    apply h.left.base
    have g := h.box.common
    unfold obs action
    have d : 8.4 ≤ W.B-W.A := g.gap.1
    linarith only [g.narrow,d,g.test.1,h.range.2]

theorem credit : 0 ≤ P.loss :=
    div_nonneg (add_nonneg h.left.first h.right.first) h.sum.le

theorem local_eq : P.N+(W.A-W.localMean P)*P.D +
        (P.M+(W.B-W.localMean P)*P.E) = 0 := by
    have k := h.sum.ne'
    unfold localMean localError action d Pair.prob Pair.loss
    field_simp
    ring

theorem excess {a b : ℝ}
        (u : W.r/(1-W.r*slope (W.obs z) W.A) ≤ a)
        (v : W.R/(1-W.R*slope (W.obs z) W.B) ≤ b) :
        P.loss ≤ a*P.prob+b*(1-P.prob) := by
    have i := h.left.excess.trans (mul_le_mul_of_nonneg_right u h.left.positive.le)
    have j := h.right.excess.trans (mul_le_mul_of_nonneg_right v h.right.positive.le)
    unfold Pair.prob Pair.loss
    apply (div_le_iff₀ h.sum).mpr
    apply (add_le_add i j).trans_eq
    have k := h.sum.ne'
    field_simp
    ring

end Compared

end Window

end SeventhTest

namespace SeventhTest

open Shape Lateral

variable {s t v y z u d a b c r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

namespace Window

variable {W : Window}

variable {P : Pair}

/-! Log-odds brackets with normalized reference masses. The correction for
the finite right strip is paid only on the upper side. -/

def logRatio (s t : ℝ) := Real.log (survival s/survival t-1)
def basic (W : Window) (z : ℝ) := logRatio W.s W.t + W.d*(z-W.u-W.d/2)
def gapLog (m : ℝ) := Real.log (1-m)
def odds (P : Pair) := Real.log P.D-Real.log P.E

theorem logRatio_pos (e : s < t) : 0 < survival s/survival t-1 :=
    sub_pos.mpr ((one_lt_div (survival_pos t)).mpr (survival_strict e))

theorem bare_log (h : W.inside) (z : ℝ) :
        Real.log (W.First z)-Real.log (W.Last z) = W.basic z := by
    have m := sub_pos.mpr (survival_strict h.positive.2.2)
    have p := survival_pos W.t
    unfold basic logRatio First Last
    rw [Real.log_mul (phi_pos _).ne' m.ne',Real.log_mul (phi_pos _).ne' p.ne',
        show survival W.s/survival W.t-1 = (survival W.s-survival W.t)/survival W.t
            by field_simp,
        Real.log_div m.ne' p.ne',phi_exp (W.obs z-W.A),phi_exp (W.obs z-W.B),
        Real.log_mul (phi_pos _).ne' (Real.exp_pos _).ne',
        Real.log_mul (phi_pos _).ne' (Real.exp_pos _).ne',Real.log_exp,Real.log_exp]
    unfold d obs action
    ring

theorem small_tail : Real.exp (-13.9) ≤ 1e-6 := by
    have e := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2.7182818283)
        Real.exp_one_gt_d9.le 13
    rw [← Real.exp_nat_mul,show ((13:ℕ):ℝ)*1 = 13 by norm_num] at e
    have j := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 0.9/16+1)
        (Real.add_one_le_exp _) 16
    rw [← Real.exp_nat_mul,show ((16:ℕ):ℝ)*(0.9/16) = 0.9 by norm_num] at j
    rw [Real.exp_neg,inv_le_comm₀ (Real.exp_pos _) (by norm_num),
        show (13.9:ℝ) = 13+0.9 by norm_num,Real.exp_add]
    exact le_trans (by norm_num) (mul_le_mul e j (by norm_num) (Real.exp_pos _).le)

theorem gapLog_anti {x y : ℝ} (d : x ≤ y) (e : y < 1) : gapLog y ≤ gapLog x :=
    Real.log_le_log (sub_pos.mpr e) (sub_le_sub_left d 1)

theorem loss_log : -0.000002 ≤ gapLog 1e-6 := by
    rw [gapLog,← neg_le_neg_iff,← Real.log_inv,neg_neg]
    exact (Real.log_le_sub_one_of_pos (by norm_num)).trans (by norm_num)

namespace Compared

variable (h : W.Compared P z)

include h

theorem left_top : P.D ≤ W.First z/(1-W.r*slope (W.obs z) W.A) := by
    rw [First,mul_div_assoc]
    exact h.left.upper

theorem right_top : P.E ≤ W.Last z/(1-W.R*slope (W.obs z) W.B) := by
    have a := sub_pos.mpr (h.box.gains h.range).2
    rw [Last,mul_div_assoc]
    exact h.right.upper.trans (mul_le_mul_of_nonneg_left
        (div_le_div_of_nonneg_right (sub_le_self _ (survival_pos W.v).le) a.le) (phi_pos _).le)

theorem right_bottom :
        W.Last z * Real.exp (jensen (W.obs z) W.B W.R) * (1-1e-6) ≤ P.E := by
    have v := (div_le_iff₀ (survival_pos W.t)).mp (h.box.common.tail.trans small_tail)
    unfold Last
    rw [mul_right_comm _ (survival W.t),mul_assoc]
    apply le_trans _ h.right.lower
    apply mul_le_mul_of_nonneg_left _ (mul_nonneg (phi_pos _).le (Real.exp_pos _).le)
    linarith only [v]

theorem lower_log :
        W.basic z + gapLog (W.R*slope (W.obs z) W.B) ≤ odds P := by
    have j := Real.log_le_log (h.box.first_pos _) h.bare
    have k := Real.log_le_log h.right.positive h.right_top
    rw [Real.log_div (W.last_pos _).ne' (sub_pos.mpr (h.box.gains h.range).2).ne'] at k
    rw [← bare_log h.box]
    unfold gapLog odds
    linarith only [j,k]

theorem upper_log :
        odds P ≤ W.basic z - gapLog (W.r*slope (W.obs z) W.A) -
            jensen (W.obs z) W.B W.R + 0.000002 := by
    have b := W.last_pos z
    have p := h.box.first_pos z
    have j := Real.log_le_log h.left.positive h.left_top
    have k := Real.log_le_log (by positivity) h.right_bottom
    rw [Real.log_div p.ne' (sub_pos.mpr (h.box.gains h.range).1).ne'] at j
    rw [Real.log_mul (by positivity) (by norm_num),
        Real.log_mul b.ne' (Real.exp_pos _).ne',Real.log_exp] at k
    rw [← bare_log h.box]
    have w := loss_log
    unfold gapLog odds at *
    linarith only [j,k,w]

end Compared

end Window

end SeventhTest

namespace SeventhTest

open Shape Lateral

variable {s t v y z u d a b c r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

namespace Window

variable {W : Window}

variable {P : Pair}

/-! The upper log correction decreases with the observation offset.
The finite right strip is accounted for before comparing logistic curves. -/

def bias (r R d : ℝ) := -gapLog (r*d) + R^2 + 0.000002

theorem inside.rates (h : W.inside) : W.R ≤ W.r := by
    rcases h with j|j <;> rw [j.left,j.right] <;> norm_num

theorem jensen_eq (W : Window) (z : ℝ) :
        jensen (W.obs z) W.B W.R = -(max (z-W.u) 0*W.R + W.R^2) := by
    unfold jensen slope obs action
    rw [show W.B-(W.B+W.u-z) = z-W.u by ring]

theorem gapLog_change {x y : ℝ} (m : 0 ≤ x) (d : x ≤ y) (e : y < 1) :
        gapLog y + (y-x) ≤ gapLog x := by
    have a := sub_pos.mpr e
    have b := sub_pos.mpr (d.trans_lt e)
    have z := Real.log_le_sub_one_of_pos (div_pos a b)
    rw [Real.log_div a.ne' b.ne'] at z
    have v : (1-y)/(1-x) ≤ 1-(y-x) := by
        rw [div_le_iff₀ b]
        linarith only [mul_nonneg m (sub_nonneg.mpr d)]
    unfold gapLog
    linarith only [z,v]

theorem inside.bracket (h : W.inside) (e : z ∈ Icc (0:ℝ) 7) :
        gapLog (W.r*(W.d+W.u)) + max (z-W.u) 0 * W.R ≤
            gapLog (W.r*slope (W.obs z) W.A) := by
    have m := h.common
    have v := h.positive.1
    have w := h.positive.2.1
    rw [left_slope,max_eq_left (show 0 ≤ W.d+W.u-z by
        linarith only [e.2,m.gap.1,m.test.1])]
    have a : 0 ≤ W.d+W.u-z := by linarith only [e.2,m.gap.1,m.test.1]
    have b := mul_le_mul_of_nonneg_left (sub_le_self (W.d+W.u) e.1) v.le
    have c : W.r*(W.d+W.u) < 1 := by
        have u : W.d+W.u ≤ 12.785 := by linarith only [m.gap.2,m.test.2]
        exact (mul_le_mul m.prior u (by linarith only [a,e.1]) (by norm_num)).trans_lt
            (by norm_num)
    apply le_trans _ (gapLog_change (mul_nonneg v.le a) b c)
    refine add_le_add le_rfl ?_
    have j := mul_le_mul (max_le (sub_le_self z m.test.1) e.1) h.rates w.le e.1
    linarith only [j]

theorem Compared.high (h : W.Compared P z) (k : 0 ≤ z) :
        odds P ≤ W.basic z + bias W.r W.R (W.d+W.u) := by
    have m := h.box.bracket ⟨k,h.range.2⟩
    have j := h.upper_log
    rw [jensen_eq] at j
    unfold bias
    linarith only [j,m]

theorem Compared.dark (h : W.Compared P z) (k : z ≤ 0) :
        odds P ≤ W.basic z + bias W.r W.R (W.d+W.u+7) := by
    have m := h.box.common
    have j := h.upper_log
    rw [jensen_eq,max_eq_right (sub_nonpos.mpr (k.trans m.test.1)),zero_mul,left_slope] at j
    have a : W.d+W.u+7 ≤ 19.785 := by linarith only [m.gap.2,m.test.2]
    have b : 0 ≤ W.d+W.u+7 := by linarith only [m.gap.1,m.test.1]
    have c : W.r*(W.d+W.u+7) < 1 :=
        (mul_le_mul m.prior a b (by norm_num)).trans_lt (by norm_num)
    have u := gapLog_anti (mul_le_mul_of_nonneg_left
        (max_le (by linarith only [h.range.1] : W.d+W.u-z ≤ W.d+W.u+7) b)
        h.box.positive.1.le) c
    unfold bias
    linarith only [j,u]

theorem bias_increases {x y : ℝ} (i : 0 ≤ r) (e : x ≤ y) (b : r*y < 1) :
        bias r a x ≤ bias r a y := by
    unfold bias
    linarith only [gapLog_anti (mul_le_mul_of_nonneg_left e i) b]

def logistic (x : ℝ) := 1/(1+Real.exp (-x))

theorem logistic_pos (x : ℝ) : 0 < logistic x := by unfold logistic; positivity

theorem logistic_mono : Monotone logistic := by
    intro x y h
    exact one_div_le_one_div_of_le (by positivity)
        (add_le_add le_rfl (Real.exp_le_exp.mpr (neg_le_neg h)))

theorem probability (h : W.Compared P z) : P.prob = logistic (odds P) := by
    have b := h.left.positive
    rw [Pair.prob,logistic,odds,neg_sub,Real.exp_sub,Real.exp_log b,
        Real.exp_log h.right.positive]
    field_simp

theorem negligible (h : W.Compared P z) (e : Real.exp (odds P) ≤ 1e-9) :
        P.prob ≤ 1e-9 := by
    rw [probability h,logistic,Real.exp_neg]
    exact (one_div_le_one_div_of_le (by positivity : 0 < (Real.exp (odds P))⁻¹)
        (le_add_of_nonneg_left zero_le_one)).trans (by simpa using e)

end Window

end SeventhTest

end

end Witsenhausen.Anchor
