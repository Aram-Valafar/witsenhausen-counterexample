import AnchorSeventhScale

/-! The first induction must finish at every index before the improved risk
test can use the longer interval to the right. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral

open Triple

namespace Launch

variable {p : Policy} {a : Chart} (h : Launch p a) (c : JumpCells) (l : Bool) (n : ℕ)

include h c

theorem broad : (band p a l n).Broad := by
    induction n with
    | zero => exact (h.base l).broad (h.base l).price.1
    | succ i ih =>
        exact c.wide (h.physical l (i+1)) (h.chain.step l (i+1))
            (h.coarse l (i+1)) (h.outer l i ih.offset)

theorem long : 6.55 ≤ (band p a l n).length := (h.broad c l (n+1)).width

theorem cost : let j := band p a l n
        price p l j ≤ 0.052*j.h :=
    Budget.cost (h.physical l n) (h.coarse l n) (h.broad c l n)
        (h.chain.step l n) (h.long c l n)

theorem cheap : let j := band p a l (n+1)
        2*j.h*j.D ≤ j.D^2+1.3*j.prior := by
    let j := band p a l (n+1)
    have k : 2*j.h*j.D ≤ j.D^2+25*risk (dec p l) j.B := h.trial l (n+1)
    have w : risk (dec p l) j.B ≤ 0.052*j.prior := h.cost c l n
    change 2*j.h*j.D ≤ j.D^2+1.3*j.prior
    linarith only [k,w]

end Launch

end Lateral

namespace Lateral.Triple

variable {j : Triple} {r : ℝ}

/-! Using the improved price twice gives both sides of the outgoing
offset estimate. This controls the domain for the far crossing test. -/

structure Tight (j : Triple) : Prop where
    lo : 12*j.D-j.prior-8.45 ≤ 25*j.h
    hi : 2*j.h*j.D ≤ j.D^2+1.3*j.prior

theorem tight (l : j.Coarse r) (f : r ≤ 0.052*j.h)
        (e : 2*j.h*j.D ≤ j.D^2+1.3*j.prior) : j.Tight := by
    have x : j.T-j.a ≤ j.h+0.65 := by
        by_contra! q
        nlinarith only [f,l.incoming,mul_nonneg (sub_nonneg.mpr q.le)
            (show 0 ≤ (j.T-j.a)+(j.h+0.65) by linarith only [q,l.rise])]
    have y : j.D-j.h ≤ j.width/13+j.h+0.65 := by
        unfold D h
        unfold h at x
        linarith only [x,l.spread]
    rw [step_id] at y
    exact ⟨by linarith only [y],e⟩

theorem input_bounds (l : j.Coarse r) (o : j.Outer) (b : j.Broad) (w : j.Tight) :
        0.38*j.D ≤ j.h ∧ j.T ≤ 26*j.D ∧ j.c ≤ j.D/2 := by
    have d := b.gap
    have y := prior_range l o d
    have a : 0.38*j.D ≤ j.h := by linarith only [d,y,w.lo]
    have u : j.width ≤ 1.82*j.D := by rw [step_id]; linarith only [a,y]
    have k : 0.5*j.D ≤ j.width := by
        rw [step_id]
        apply le_of_mul_le_mul_left _ (show 0 < 2*j.D by linarith)
        linarith only [w.hi,mul_nonneg (show 0 ≤ j.prior by linarith only [o.prior_low])
            (show 0 ≤ 2*j.D-1.3 by linarith only [d])]
    have g := o.lower_log
    refine ⟨a,?_,?_⟩
    · rw [exponent,show j.T+j.S = 2*j.T-j.width by unfold width; ring] at g
      by_contra! t
      have h := mul_le_mul k (show 50.18*j.D ≤ 2*j.T-j.width by linarith only [u,t])
          (by linarith) (by linarith)
      change j.width*(2*j.T-j.width)/50-0.001 ≤ _ at g
      nlinarith only [d,h,g,mul_le_mul_of_nonneg_left b.cross
          (show 0 ≤ j.D by linarith),sq_nonneg j.D]
    rw [area] at g
    have f := mul_le_mul b.width
        (show 80 ≤ 2*j.S+j.width by linarith only [o.start,b.width]) (by norm_num)
        (by linarith only [b.width])
    apply le_of_mul_le_mul_left _ (show 0 < j.D by linarith)
    linarith only [g,f]

theorem sharper_width (b : j.Broad) (w : j.Tight) {D₀ P : ℝ}
        (u : 0 < D₀) (d : D₀ ≤ j.D) (v : P ≤ j.prior) (y : 0 ≤ P) :
        D₀/2+(1-0.65/D₀)*P ≤ j.width := by
    rw [step_id]
    have k : (0.65/D₀)*P*j.D ≥ 0.65*P := by
        have t := mul_le_mul_of_nonneg_left d (show 0 ≤ (0.65/D₀)*P by positivity)
        exact le_trans (by field_simp; exact le_rfl) t
    apply le_of_mul_le_mul_left _ (show 0 < 2*j.D by linarith)
    have i := mul_nonneg (sub_nonneg.mpr v)
        (show 0 ≤ 2*j.D-1.3 by linarith only [b.gap])
    nlinarith only [k,w.hi,i,mul_le_mul_of_nonneg_left d (u.le.trans d)]

end Lateral.Triple

namespace Lateral.Triple

variable {j : Triple} {r q : ℝ}

/-! Reciprocal projection for the spacing test. The numerical box includes
q = 0. The face condition on c q is written without division by q. -/

structure Rectangle (q p σ H U C : ℝ) : Prop where
    unit : q ∈ Icc (0:ℝ) (1/8)
    prior : p ∈ Icc (0:ℝ) 1.2
    source : 40*q ≤ σ ∧ 1 ≤ 0.338*σ
    induct : 0.03*σ+1.9*q ≤ p ∧ p ≤ 0.056*σ+3.5*q
    outgoing : 12-p-8.45*q ≤ 25*H ∧ H ≤ 0.5+0.65*p*q
    span : U = 1-H+p
    cross : 2.6*q ≤ C ∧ C^2 ≤ q^2*(-2*Real.log (0.003*q/phi 0))
    log : -0.001*q^2 ≤ 0.5-U*(2*σ+U)/50-C ∧
        0.5-U*(2*σ+U)/50-C ≤ q*U/40

structure Projection : Prop where
    rows : ∀ q p σ H U C : ℝ, Rectangle q p σ H U C →
        0.28 ≤ p ∧ p ≤ 0.65 ∧
        0.03*(σ+U)+1.9*q ≤ H ∧ H ≤ 0.056*(σ+U)+3.5*q ∧
        0.41 ≤ H ∧ H ≤ 0.55 ∧ 0.76 ≤ U ∧ U ≤ 1.24 ∧ 1 ≤ 0.30*σ ∧
        4 ≤ σ+U ∧ σ+U ≤ 15 ∧ C ≤ 0.38 ∧ σ+U ≤ 15*(1-C)

theorem far_radius (e : q*j.D = 1) (u : 0 < q) (r : 0.003 < j.D*phi j.c) :
        (q*j.c)^2 ≤ q^2*(-2*Real.log (0.003*q/phi 0)) := by
    have h := mul_le_mul_of_nonneg_left r.le u.le
    rw [← mul_assoc,e,one_mul,phi_exp j.c] at h
    have k := phi_pos 0
    have v := Real.log_le_log (show 0 < 0.003*q/phi 0 by positivity)
        ((div_le_iff₀ k).mpr (by linarith only [h] :
            0.003*q ≤ Real.exp (-(j.c^2/2))*phi 0))
    rw [Real.log_exp] at v
    rw [mul_pow]
    exact mul_le_mul_of_nonneg_left (by linarith only [v]) (sq_nonneg _)

theorem rectangle (l : j.Coarse r) (o : j.Outer) (b : j.Broad) (w : j.Tight)
        (y : 0.03*j.S+1.9 ≤ j.prior ∧ j.prior ≤ 0.056*j.S+3.5)
        (z : 0.003 < j.D*phi j.c) (e : q*j.D = 1) (u : 0 < q) :
        Rectangle q (q*j.prior) (q*j.S) (q*j.h) (q*j.width) (q*j.c) := by
    have m := u.le
    have a := sq_nonneg q
    have f := prior_range l o b.gap
    have d := congrArg (fun t : ℝ => t^2) e
    have h := congrArg (fun t : ℝ => t*(q*j.h)) e
    have t := congrArg (fun t : ℝ => t*(q*j.c)) e
    dsimp only at d h t
    refine ⟨⟨m,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,?_,
        ⟨?_,far_radius e u z⟩,⟨?_,?_⟩⟩
    · linarith only [e,mul_le_mul_of_nonneg_left b.gap m]
    · exact mul_nonneg m (by linarith only [o.prior_low])
    · linarith only [e,mul_le_mul_of_nonneg_left f m]
    · linarith only [m,mul_le_mul_of_nonneg_left o.start m]
    · linarith only [e,mul_le_mul_of_nonneg_left l.maxD m]
    · linarith only [mul_le_mul_of_nonneg_left y.1 m]
    · linarith only [mul_le_mul_of_nonneg_left y.2 m]
    · linarith only [e,mul_le_mul_of_nonneg_left w.lo m]
    · linarith only [d,h,mul_le_mul_of_nonneg_left w.hi a]
    · rw [step_id]; linarith only [e]
    · linarith only [mul_le_mul_of_nonneg_left b.cross m]
    · have i := o.lower_log
      rw [area] at i
      linarith only [d,t,mul_le_mul_of_nonneg_left i a]
    have s : 40 ≤ j.S := by linarith only [o.start]
    have g := o.upper_log
    rw [area] at g
    have i := g.trans (add_le_add le_rfl (div_le_div_of_nonneg_left
        (show 0 ≤ j.width by linarith only [l.width]) (by norm_num) s))
    linarith only [d,t,mul_le_mul_of_nonneg_left i a]

end Lateral.Triple

namespace Lateral.Triple

variable {j : Triple} {r q s P : ℝ}

/-! Transfer the reciprocal projection back to physical gaps. Strict
lower bounds use the two source ranges separately, at 8 and 8.4. -/

theorem exponent_lower (u : 0 ≤ s) (a : s ≤ j.S) (p : 0 ≤ P) (b : P ≤ j.width) :
        P*(2*s+P)/50 ≤ exponent j.S j.T := by
    rw [area]
    have := mul_le_mul b (add_le_add (mul_le_mul_of_nonneg_left a
        (by norm_num : (0:ℝ) ≤ 2)) b) (by positivity) (p.trans b)
    linarith only [this]

theorem improve_gap (o : j.Outer) (b : j.Broad) (w : j.Tight)
        (u : 0 ≤ s) (a : s ≤ j.S) (p : 0 ≤ P) (e : P ≤ j.prior)
        (low : let v := 8/2+(1-0.65/8)*P
               8.4*(8.4/2-2.6) < v*(2*s+v)/50-0.001)
        (high : let v := 8.4/2+(1-0.65/8.4)*P
                7.24 ≤ v ∧ 13.9 ≤ v*(2*s+v)/50) :
        8.4 ≤ j.D ∧ 7.24 ≤ j.width ∧ 13.9 ≤ exponent j.S j.T := by
    have d : 8.4 ≤ j.D := by
        have f := sharper_width b w (by norm_num) b.gap e p
        have k := exponent_lower u a (by norm_num; positivity) f
        by_contra! h
        have i := mul_le_mul_of_nonneg_left b.cross
            (show 0 ≤ j.D by linarith only [b.gap])
        dsimp only at low
        nlinarith only [i,k,low,o.lower_log,
            mul_nonneg (sub_nonneg.mpr h.le) (show 0 ≤ 8.4+j.D-5.2 by linarith only [b.gap])]
    have f := sharper_width b w (by norm_num) d e p
    exact ⟨d,high.1.trans f,high.2.trans (exponent_lower u a (by norm_num; positivity) f)⟩

theorem spacing (o : j.Outer) (b : j.Broad) (w : j.Tight)
        (y : 0.03*j.S+1.9 ≤ j.prior)
        (z : (40.312 ≤ j.S ∧ 4 ≤ j.prior) ∨ 46.55 ≤ j.S) :
        8.4 ≤ j.D ∧ 7.24 ≤ j.width ∧ 13.9 ≤ exponent j.S j.T := by
    rcases z with ⟨a,e⟩|a
    · exact improve_gap o b w (by norm_num) a (by norm_num) e (by norm_num) (by norm_num)
    have d : 0.03*46.55+1.9 ≤ j.prior := by linarith only [y,a]
    exact improve_gap o b w (by norm_num) a (by norm_num) d (by norm_num) (by norm_num)

theorem bounds (m : Projection) (l : j.Coarse r) (o : j.Outer) (b : j.Broad)
        (w : j.Tight) (d : 8.4 ≤ j.D)
        (y : 0.03*j.S+1.9 ≤ j.prior ∧ j.prior ≤ 0.056*j.S+3.5)
        (z : 0.003 < j.D*phi j.c) : j.Bounds := by
    let q := 1/j.D
    have p : 0 < j.D := by linarith only [d]
    have e : q*j.D = 1 := one_div_mul_cancel p.ne'
    have u : 0 < q := by unfold q; positivity
    obtain ⟨pl,pu,sl,su,hl,hu,wl,wu,di,tl,tu,cu,k⟩ :=
        m.rows _ _ _ _ _ _ (rectangle l o b w y z e u)
    have t : q*j.S+q*j.width = q*j.T := by unfold width; ring
    rw [t] at sl su tl tu k
    have v : j.c ≤ 0.38*j.D := by
        apply le_of_mul_le_mul_left _ u
        linarith only [e,cu]
    refine ⟨⟨d,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,b.cross,v,?_⟩
    all_goals
        try rw [div_le_iff₀ (show 0 < 25*(j.D-j.c) by linarith only [d,v])]
        apply le_of_mul_le_mul_left _ u
    all_goals
        unfold width at wl wu
        linarith only [pl,pu,sl,su,hl,hu,wl,wu,di,tl,tu,k,e]

end Lateral.Triple

namespace Lateral

open Triple

variable {p : Policy} {a : Chart} {l : Bool} {n : ℕ} {j : Triple}

/-! The second induction controls the physical scale at every index.
Applying it at the following cut supplies the two-sided curvature box. -/

structure Zone (j : Triple) : Prop where
    start : 31.97 ≤ j.S
    level : 40.312 ≤ j.T
    here : j.Bounds
    next : Limits j.T j.V j.E j.h (j.next-j.V) (crossing j.T j.V j.E)
    length : 7.24 ≤ j.length
    fall : 13.9 ≤ exponent j.T j.V

theorem Zone.probability (z : Zone j) :
        survival j.V / survival j.T ≤ Real.exp (-13.9) :=
    (survival_fall (show j.T ≤ j.V by
        have i := z.length
        unfold Triple.length at i
        linarith)).trans (Real.exp_le_exp.mpr (neg_le_neg z.fall))

namespace Launch

variable (h : Launch p a) (c : JumpCells) (m : Triple.Projection) (l : Bool) (n : ℕ)
include h c

theorem tight : (band p a l (n+1)).Tight :=
    Triple.tight (h.coarse l (n+1)) (h.cost c l (n+1)) (h.cheap c l n)

theorem far : let j := band p a l (n+1)
        0.003 < j.D*phi j.c := by
    have b := h.broad c l (n+1)
    have u := h.coarse l (n+1)
    have o := h.outer l n (h.broad c l n).offset
    obtain ⟨x,y,z⟩ := input_bounds u o b (h.tight c l n)
    exact Budget.remote (h.physical l (n+1)) u b (h.chain.step l (n+1))
        (h.long c l (n+1)) x y z

theorem improve (d : 0.03*(a.cut l n)+1.9 ≤ (band p a l n).h) :
        let j := band p a l (n+1)
        8.4 ≤ j.D ∧ 7.24 ≤ j.width ∧ 13.9 ≤ exponent j.S j.T :=
    Triple.spacing (h.outer l n (h.broad c l n).offset)
        (h.broad c l (n+1)) (h.tight c l n) d (h.broad c l n).start

include m

theorem limits : (band p a l n).Bounds := by
    induction n with
    | zero => exact (h.base l).bounds (h.base l).price
    | succ i k =>
        exact bounds m (h.coarse l (i+1)) (h.outer l i (h.broad c l i).offset)
            (h.broad c l (i+1)) (h.tight c l i) (h.improve c l i k.shift.1).1 k.shift
            (h.far c l i)

theorem zone : Zone (band p a l n) :=
    have d := h.limits c m l n
    have k := (h.improve c l n d.shift.1).2
    ⟨h.start_min l n,h.start_le l n,d,h.limits c m l (n+1),k.1,k.2⟩

end Launch

theorem root_zone (h : Root p a) (l : Bool) (n : ℕ) : Zone (band p a l n) := by
    have d (n : ℕ) : (band p a l n).Bounds :=
        let w := h.geometry l n
        ⟨w.distance,w.scale,w.step,w.earlier,w.offset,w.shift,w.cross⟩
    have k (n : ℕ) : 40.312 ≤ a.cut l n := by
        induction n with
        | zero => rw [a.start]; linarith only [(h.core.sides l).sixth.1]
        | succ i w => linarith only [w,(h.geometry l i).length]
    refine ⟨?_,k n,d n,d (n+1),(h.geometry l n).length,(h.geometry l n).spacing⟩
    cases n with
    | zero => exact (h.core.sides l).fifth.1
    | succ i => exact le_trans (by norm_num : (31.97:ℝ) ≤ 40.312) (k i)

end Lateral

end

end Witsenhausen.Anchor
