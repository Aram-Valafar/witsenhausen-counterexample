import AnchorRadius

/-! Physical and reciprocal rank coordinates. The numerical domain is
closed on the face q = 0. Only an actual finite source cut uses q > 0. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T R a b q t : ℝ}

def Domain (q t : ℝ) := q ∈ Icc (0:ℝ) (1/39) ∧
    max 0.005 (3.96*q) ≤ t ∧ t ≤ 0.12+7.95*q ∧ t ≤ 1/3

structure Scale (T R q t : ℝ) : Prop where
    start : 39 < T
    lower : max (0.005*T) 3.96 < R-T
    upper : R-T ≤ 0.12*T+7.95
    unit : q*T = 1
    rise : q*(R-T) = t

theorem Walk.scale (j : Walk s g T a b R) : Scale T R (1/T) ((R-T)/T) :=
    ⟨j.start,j.lower,j.length,one_div_mul_cancel j.positive.ne',by ring⟩

structure Tile where
    q₀ : ℝ
    Q : ℝ
    L : ℝ
    H : ℝ

namespace Tile

variable (B : Tile)

def Contains (q t : ℝ) : Prop := q ∈ Icc B.q₀ B.Q ∧ t ∈ Icc B.L B.H
def h := 0.06+3.75*B.Q
def riskCap := B.Q*(B.h/10+0.04*B.Q)
def v := B.H/13
def e := 25*B.Q^2/(1+B.L)
def m₀ := B.L*(2+B.L)/50-0.003*B.Q^2
def m₁ := B.H*(2+B.H)/50+B.Q^2*Real.log ((1+B.H)*(1+25*B.Q^2/(1+B.L)^2))
def cut := Real.sqrt ((3.3*B.Q)^2+2*B.m₁)
def trial := B.cut+3.3*B.Q
def debit := B.e^2+25*(0.00089*B.trial^2+0.00049*(B.trial+Real.sqrt (2*B.riskCap))^2)
def limit := (B.trial+B.v)/2+B.debit/(2*(B.trial-B.v-2*B.e))
def left := B.L-B.h
def right := min B.limit (B.H-2.9*B.q₀)
def split := max 0 ((B.trial^2-25*B.riskCap)/(2*B.trial))
def early := Real.sqrt ((max 0 (max (-B.left) (min B.split B.right)))^2+25*B.riskCap)
def late := B.e+Real.sqrt ((B.trial-B.split-B.e)^2+B.debit)
def bound := if B.right < B.split then B.early else max B.early B.late

structure Check : Prop where
    face : 0 ≤ B.q₀
    low : 0.005 ≤ B.L
    mass : 0 < B.m₀
    cut : B.cut < 0.2
    width : B.v+2*B.e < B.trial
    length : B.limit < 0.06+4.2*B.q₀
    cost : B.left ≤ B.right →
        B.right+B.e < B.trial ∧ B.bound < 0.06*(1+B.L)+3.75*B.q₀

end Tile

namespace Scale

variable (h : Scale T R q t)
include h

theorem pos : 0 < T := by linarith only [h.start]
theorem ord : T < R := by linarith only [(max_lt_iff.mp h.lower).2]
theorem qpos : 0 < q := pos_of_mul_pos_left (h.unit.symm ▸ zero_lt_one) h.pos.le
theorem rank : q*R = 1+t := by linarith only [h.unit,h.rise]
theorem inv : q = 1/T := (eq_div_iff h.pos.ne').mpr h.unit

theorem compact : Domain q t := by
    have p := h.qpos
    have v : q ≤ 1/39 := h.inv.trans_le (by gcongr; exact h.start.le)
    have u := mul_le_mul_of_nonneg_left h.upper p.le
    obtain ⟨x,y⟩ := max_lt_iff.mp h.lower
    have a : t ≤ 0.12+7.95*q := by linarith only [u,h.rise,h.unit]
    refine ⟨⟨p.le,v⟩,max_le ?_ ?_,a,by linarith⟩
    · linarith only [mul_le_mul_of_nonneg_left x.le p.le,h.rise,h.unit]
    · linarith only [mul_le_mul_of_nonneg_left y.le p.le,h.rise]

theorem cov : 0 < R := h.pos.trans h.ord

theorem exponent : q^2*((R^2-T^2)/50) = t*(2+t)/50 := by
    rw [show q^2*((R^2-T^2)/50) = ((q*R)^2-(q*T)^2)/50 by ring,h.rank,h.unit]
    ring

theorem mills : survival T ≤
        Real.exp ((R^2-T^2)/50)*((1+t)*(1+25*q^2/(1+t)^2))*survival R := by
    have p := h.pos
    have r := h.cov
    have d : sourcePDF T = Real.exp ((R^2-T^2)/50)*sourcePDF R := by
        rw [sourcePDF_exp T,sourcePDF_exp R,mul_left_comm,← Real.exp_add,
            show (R^2-T^2)/50+ -(R^2/50) = -(T^2/50) by ring]
    have e : (1+t)*(1+25*q^2/(1+t)^2)*T = R+25/R := by
        rw [← h.rank]
        have u := h.qpos
        field_simp
        linear_combination h.unit
    have w := mills_upper p.le
    rw [d] at w
    apply le_of_mul_le_mul_right _ p
    have z := mul_le_mul_of_nonneg_left (Excess.mills r) (Real.exp_pos ((R^2-T^2)/50)).le
    linarith only [w,z,congrArg ((Real.exp ((R^2-T^2)/50)*survival R) * ·) e]

theorem hazard : Real.exp ((R^2-T^2)/50)*survival R ≤ survival T := by
    have y := Shape.tail_less (sub_nonneg.mpr h.ord.le) T
    rw [add_sub_cancel,Shape.shiftFactor,show -(T*(R-T)+(R-T)^2/2)/25 =
        -((R^2-T^2)/50) by ring] at y
    refine (mul_le_mul_of_nonneg_left y (Real.exp_pos _).le).trans_eq ?_
    rw [← mul_assoc,← Real.exp_add,add_neg_cancel,Real.exp_zero,one_mul]
    rfl

theorem mass_lower (k : Real.exp (-0.003)+Real.exp (-3.96*39/25) ≤ 1) :
        Real.exp ((R^2-T^2)/50-0.003)*survival R ≤ Shape.mass T R := by
    let E := (R^2-T^2)/50
    have a : 3.96*39/25 ≤ E := by
        unfold E
        have e := (max_lt_iff.mp h.lower).2
        linarith only [sq_nonneg (R-T),mul_le_mul e.le h.start.le (by norm_num) (sub_nonneg.mpr h.ord.le)]
    have b : Real.exp (-0.003)+Real.exp (-E) ≤ 1 :=
        le_trans (add_le_add le_rfl (Real.exp_le_exp.mpr (by linarith))) k
    have c := mul_le_mul_of_nonneg_left b (Real.exp_pos E).le
    rw [mul_add,← Real.exp_add,← Real.exp_add,add_neg_cancel,Real.exp_zero,mul_one] at c
    have p : 0 < survival R := source_Ioi _
    have y := mul_le_mul_of_nonneg_right c p.le
    rw [Shape.mass_tail h.ord.le]
    change _ ≤ survival T-survival R
    unfold E at y
    rw [sub_eq_add_neg _ 0.003]
    linarith only [y,h.hazard]

theorem double (k : Real.exp (-0.003)+Real.exp (-3.96*39/25) ≤ 1) :
        survival R ≤ Shape.mass T R := by
    have p : 0 < survival R := source_Ioi _
    refine le_trans ?_ (h.mass_lower k)
    apply le_mul_of_one_le_left p.le
    apply Real.one_le_exp_iff.mpr
    have a := (max_lt_iff.mp h.lower).2
    linarith only [sq_nonneg (R-T),mul_le_mul a.le h.start.le (by norm_num) (sub_nonneg.mpr h.ord.le)]

end Scale
end Excess

end

end Witsenhausen.Anchor
