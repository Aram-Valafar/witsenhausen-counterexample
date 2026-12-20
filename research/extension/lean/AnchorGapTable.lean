import AnchorGapProjection

/-! Closed rational boxes for the reciprocal projection. Accept an
empty interval or check all thirteen inequalities on it. Only the
kernel evaluates the certificate. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Triple.Grid

structure Box where
    a : ℚ
    b : ℚ
    r : ℚ
    s : ℚ

namespace Box

variable (w : Box)

def h := (12-w.b-8.45*w.s)/25
def g := 0.5+0.65*w.b*w.s
def l := 0.5+(1-0.65*w.s)*w.a
def u := 1+w.b-w.h

def lower :=
    max (max (40*w.r) (1/0.338)) (max ((w.a-3.5*w.s)/0.056)
        ((12.5-25*(3.75*w.s+0.0125))/w.u-w.u/2-25*w.s/40))

def upper :=
    min ((w.b-1.9*w.r)/0.03) ((12.5-65*w.r+0.025*w.s^2)/w.l-w.l/2)

def den := 0.5+w.l*(2*w.lower+w.l)/50-0.001*w.s^2

abbrev Valid :=
    w.upper < w.lower ∨
    0.28 ≤ w.a ∧ w.b ≤ 0.65 ∧
    0.03*(w.upper+w.u)+1.9*w.s ≤ w.h ∧ w.g ≤ 0.056*(w.lower+w.l)+3.5*w.r ∧
    0.41 ≤ w.h ∧ w.g ≤ 0.55 ∧ 0.76 ≤ w.l ∧ w.u ≤ 1.24 ∧ 1 ≤ 0.30*w.lower ∧
    4 ≤ w.lower+w.l ∧ w.upper+w.u ≤ 15 ∧ 0.62 ≤ w.den ∧ w.upper+w.u ≤ 15*w.den

def left (i : Bool) : Box :=
    if i then { w with b := (w.a+w.b)/2 } else { w with s := (w.r+w.s)/2 }

def right (i : Bool) : Box :=
    if i then { w with a := (w.a+w.b)/2 } else { w with r := (w.r+w.s)/2 }

end Box

def verify : ℕ → Box → Bool → Bool
    | 0,w,_ => decide w.Valid
    | n+1,w,i => decide w.Valid || (verify n (w.left i) (!i) && verify n (w.right i) (!i))

def domain : Box := ⟨0,1.2,0,1/8⟩

set_option maxRecDepth 8000 in
set_option maxHeartbeats 4000000 in
theorem cover : verify 14 domain true = true := by decide +kernel

end Lateral.Triple.Grid

namespace Lateral.Triple.Grid

variable {q p σ H U C : ℝ} {w : Box}

/-! A single affine upper bound on the scaled crossing, including
the zero reciprocal face. The logarithm is bounded by its tangent
at 1/20 after separating the constant. -/

theorem left_log (h : 0 < q) :
        -Real.log (0.003*q/phi 0) ≤ 7+0.05/q := by
    have a : Real.log (0.4/0.00015) ≤ 8 := by
        have d := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2.7)
            (show (2.7:ℝ) ≤ Real.exp 1 by linarith only [Real.exp_one_gt_d9]) 8
        rw [← Real.exp_nat_mul] at d
        exact (Real.log_le_iff_le_exp (by norm_num)).mpr (by norm_num at d ⊢; linarith only [d])
    rw [← Real.log_inv,inv_div]
    have u := phi_pos 0
    have e : phi 0/(0.003*q) ≤ (0.4/0.00015)*(0.05/q) := by
        apply (div_le_div_of_nonneg_right phi_price (by positivity : 0 ≤ 0.003*q)).trans_eq
        field_simp
        norm_num
    apply (Real.log_le_log (by positivity) e).trans
    rw [Real.log_mul (by norm_num) (by positivity)]
    linarith only [a,Real.log_le_sub_one_of_pos (by positivity : 0 < 0.05/q)]

theorem top (k : Rectangle q p σ H U C) : C ≤ 3.75*q+0.0125 := by
    have h := k.unit.1
    apply le_of_sq_le_sq _ (by positivity)
    apply k.cross.2.trans
    rcases h.eq_or_lt with e|e
    · rw [← e]; norm_num
    have t := mul_le_mul_of_nonneg_left (left_log e) (sq_nonneg q)
    have a : q^2*(0.05/q) = q*0.05 := by field_simp
    linarith only [t,a,sq_nonneg (q-0.05)]

structure InBox (w : Box) (q p : ℝ) : Prop where
    p0 : 0 ≤ (w.a:ℝ)
    p1 : (w.a:ℝ) ≤ p
    p2 : p ≤ (w.b:ℝ)
    q0 : 0 ≤ (w.r:ℝ)
    q1 : (w.r:ℝ) ≤ q
    q2 : q ≤ (w.s:ℝ)
    q3 : (w.s:ℝ) ≤ 1/8

theorem initial (k : Rectangle q p σ H U C) : InBox domain q p := by
    constructor <;> norm_num [domain] <;>
        linarith only [k.unit.1,k.unit.2,k.prior.1,k.prior.2]

theorem InBox.branch (e : InBox w q p) (i : Bool) :
        InBox (w.left i) q p ∨ InBox (w.right i) q p := by
    obtain ⟨a,b,c,d,f,g,h⟩ := e
    cases i
    · rcases le_total q (((w.r:ℝ)+w.s)/2) with j|j
      · left
        constructor <;> simp only [Box.left,Bool.false_eq_true,if_false] <;>
            push_cast <;> linarith
      right
      constructor <;> simp only [Box.right,Bool.false_eq_true,if_false] <;>
          push_cast <;> linarith
    rcases le_total p (((w.a:ℝ)+w.b)/2) with j|j
    · left
      constructor <;> simp only [Box.left,if_true] <;> push_cast <;> linarith
    right
    constructor <;> simp only [Box.right,if_true] <;> push_cast <;> linarith

/-! Push the reciprocal rectangle into intervals for the offset,
spacing, and the scaled source. Both denominators used here are
positive at the closed face q = 0. -/

structure Projected (w : Box) (H U : ℝ) : Prop where
    h : (w.h:ℝ) ≤ H
    g : H ≤ (w.g:ℝ)
    l : (w.l:ℝ) ≤ U
    u : U ≤ (w.u:ℝ)
    positive : 0 < (w.l:ℝ)

theorem project (k : Rectangle q p σ H U C) (e : InBox w q p) : Projected w H U := by
    obtain ⟨a,b,c,d,f,g,h⟩ := e
    have x : (w.h:ℝ) ≤ H := by
        unfold Box.h
        push_cast
        linarith only [c,g,k.outgoing.1]
    have y : H ≤ (w.g:ℝ) := by
        unfold Box.g
        push_cast
        linarith only [mul_le_mul c g k.unit.1 (a.trans (b.trans c)),k.outgoing.2]
    have z : 0 ≤ 1-0.65*(w.s:ℝ) := by linarith only [h]
    refine ⟨x,y,?_,?_,?_⟩
    · have j := mul_le_mul b (show 1-0.65*(w.s:ℝ) ≤ 1-0.65*q by linarith only [g])
          z k.prior.1
      unfold Box.l
      push_cast
      linarith only [j,k.outgoing.2,k.span]
    · unfold Box.u
      push_cast
      linarith only [c,x,k.span]
    unfold Box.l
    push_cast
    linarith only [mul_nonneg a z]

theorem lower (k : Rectangle q p σ H U C) (e : InBox w q p)
        (s : Projected w H U) : (w.lower:ℝ) ≤ σ := by
    have p := s.positive.trans_le s.l
    have u := p.trans_le s.u
    have v := k.unit.1
    have a : 0 ≤ σ := by linarith only [k.source.1,v]
    unfold Box.lower
    push_cast
    simp only [max_le_iff]
    refine ⟨⟨?_,?_⟩,?_,?_⟩
    · linarith only [e.q1,k.source.1]
    · linarith only [k.source.2]
    · rw [div_le_iff₀ (by norm_num)]
      linarith only [e.p1,e.q2,k.induct.2]
    have i : U*(2*σ+U) ≤ (w.u:ℝ)*(2*σ+w.u) := by
        have := s.u
        gcongr
    rw [sub_le_iff_le_add,sub_le_iff_le_add,div_le_iff₀ u]
    linarith only [i,mul_le_mul e.q2 s.u p.le (v.trans e.q2),e.q2,top k,k.log.2]

theorem upper (k : Rectangle q p σ H U C) (e : InBox w q p)
        (s : Projected w H U) : σ ≤ (w.upper:ℝ) := by
    have p := s.positive
    have v := k.unit.1
    have a : 0 ≤ σ := by linarith only [k.source.1,v]
    unfold Box.upper
    push_cast
    rw [le_min_iff]
    refine ⟨?_,?_⟩
    · rw [le_div_iff₀ (by norm_num)]
      linarith only [e.p2,e.q1,k.induct.1]
    have i : (w.l:ℝ)*(2*σ+w.l) ≤ U*(2*σ+U) := by
        have := s.l
        have := p.trans_le s.l
        gcongr
    rw [le_sub_iff_add_le,le_div_iff₀ p]
    linarith only [i,pow_le_pow_left₀ v e.q2 2,e.q1,k.cross.1,k.log.1]

theorem denominator (k : Rectangle q p σ H U C) (e : InBox w q p)
        (s : Projected w H U) : (w.den:ℝ) ≤ 1-C := by
    have p := s.positive
    have m := lower k e s
    have a : 0 ≤ σ := by linarith only [k.source.1,k.unit.1]
    have u := p.trans_le s.l
    have i : (w.l:ℝ)*(2*(w.lower:ℝ)+w.l) ≤ U*(2*σ+U) := by
        apply mul_le_mul_of_nonneg s.l _ p.le (by positivity)
        linarith only [m,s.l]
    unfold Box.den
    push_cast
    linarith only [i,pow_le_pow_left₀ k.unit.1 e.q2 2,k.log.1]

/-! A successful subdivision is a proof on the entire closed domain.
No choice of a cutoff in the tail is needed. -/

def Targets (q p σ H U C : ℝ) :=
    0.28 ≤ p ∧ p ≤ 0.65 ∧
    0.03*(σ+U)+1.9*q ≤ H ∧ H ≤ 0.056*(σ+U)+3.5*q ∧
    0.41 ≤ H ∧ H ≤ 0.55 ∧ 0.76 ≤ U ∧ U ≤ 1.24 ∧ 1 ≤ 0.30*σ ∧
    4 ≤ σ+U ∧ σ+U ≤ 15 ∧ C ≤ 0.38 ∧ σ+U ≤ 15*(1-C)

theorem targets (k : Rectangle q p σ H U C) (e : InBox w q p) (y : w.Valid) :
        Targets q p σ H U C := by
    have a := project k e
    have b := lower k e a
    have c := upper k e a
    have d := denominator k e a
    simp only [Box.Valid,← Rat.cast_le (K := ℝ),← Rat.cast_lt (K := ℝ)] at y
    push_cast at y
    rcases y with j|⟨p₀,p₁,i,j,g,h,l,u,z,t,r,f,B⟩
    · exact False.elim ((b.trans c).not_gt j)
    refine ⟨p₀.trans e.p1,e.p2.trans p₁,?_,?_,g.trans a.h,a.g.trans h,l.trans a.l,
        a.u.trans u,?_,?_,?_,?_,?_⟩
    · linarith only [i,a.h,a.u,c,e.q2]
    · linarith only [j,a.g,a.l,b,e.q1]
    · linarith only [z,b]
    · linarith only [t,b,a.l]
    · linarith only [r,c,a.u]
    · linarith only [f,d]
    linarith only [B,c,a.u,d]

theorem sound (k : Rectangle q p σ H U C) (n : ℕ) (i : Bool) (e : InBox w q p)
        (g : verify n w i = true) : Targets q p σ H U C := by
    induction n generalizing w i with
    | zero =>
        rw [verify,decide_eq_true_eq] at g
        exact targets k e g
    | succ n h =>
        rw [verify,Bool.or_eq_true,decide_eq_true_eq,Bool.and_eq_true] at g
        rcases g with a|⟨u,v⟩
        · exact targets k e a
        rcases e.branch i with e|e
        · exact h _ e u
        exact h _ e v

theorem projection : Projection := ⟨fun _ _ _ _ _ _ k => sound k 14 true (initial k) cover⟩

end Lateral.Triple.Grid

end

end Witsenhausen.Anchor
