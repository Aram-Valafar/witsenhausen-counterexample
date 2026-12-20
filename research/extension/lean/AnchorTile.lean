import AnchorReciprocal

/-! Uniform bounds on one reciprocal rectangle. A lower endpoint of zero
is allowed, and nowhere does the proof divide by that endpoint. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

structure Inside (T R q t : ℝ) (B : Tile) : Prop extends Scale T R q t where
    box : B.Contains q t
    pass : B.Check

namespace Inside

variable {T R q t : ℝ} {B : Tile} (h : Inside T R q t B)
include h

theorem high : 0 < B.Q := h.qpos.trans_le h.box.1.2
theorem low : 0 < B.L := lt_of_lt_of_le (by norm_num) h.pass.low
theorem tpos : 0 < t := h.low.trans_le h.box.2.1
theorem top : 0 < B.H := h.tpos.trans_le h.box.2.2
theorem vpos : 0 < B.v := div_pos h.top (by norm_num)
theorem epos : 0 < B.e :=
    div_pos (mul_pos (by norm_num) (sq_pos_of_pos h.high)) (by linarith only [h.low])
theorem risk_pos : 0 < B.riskCap := by
    have e := h.high
    unfold Tile.riskCap Tile.h
    positivity

theorem scalar : q^2*((R^2-T^2)/50-0.003) ≥ B.m₀ := by
    rw [mul_sub,h.exponent]
    unfold Tile.m₀
    have a := h.low
    have b := h.tpos
    have d := h.qpos
    obtain ⟨⟨_,r⟩,l,_⟩ := h.box
    rw [mul_comm (q^2)]
    gcongr

theorem min_mass (k : Real.exp (-0.003)+Real.exp (-3.96*39/25) ≤ 1) :
        Real.exp (B.m₀/q^2)*survival R ≤ Shape.mass T R := by
    apply le_trans _ (h.mass_lower k)
    exact mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr
        ((div_le_iff₀' (sq_pos_of_pos h.qpos)).mpr h.scalar))
        (show 0 ≤ survival R from (source_Ioi _).le)

theorem logarithm :
        q^2*((R^2-T^2)/50+Real.log ((1+t)*(1+25*q^2/(1+t)^2))) ≤ B.m₁ := by
    rw [mul_add,h.exponent]
    unfold Tile.m₁
    have a := h.low
    have b := h.tpos
    have d := h.qpos
    have e := h.top
    have p : 0 ≤ Real.log ((1+t)*(1+25*q^2/(1+t)^2)) := by
        apply Real.log_nonneg
        exact one_le_mul_of_one_le_of_one_le (by linarith) (le_add_of_nonneg_right (by positivity))
    obtain ⟨⟨_,r⟩,l,u⟩ := h.box
    gcongr

theorem upper_mass : survival T ≤ Real.exp (B.m₁/q^2)*survival R := by
    apply h.toScale.mills.trans
    have a := h.tpos
    have b : 0 < (1+t)*(1+25*q^2/(1+t)^2) := by positivity
    have l := Real.exp_le_exp.mpr ((le_div_iff₀' (sq_pos_of_pos h.qpos)).mpr h.logarithm)
    rw [Real.exp_add,Real.exp_log b] at l
    exact mul_le_mul_of_nonneg_right l (show 0 ≤ survival R from (source_Ioi _).le)

theorem log_pos : 0 < B.m₁ := by
    have a := h.low
    have b := h.top
    have w : 0 ≤ Real.log ((1+B.H)*(1+25*B.Q^2/(1+B.L)^2)) := by
        apply Real.log_nonneg
        exact one_le_mul_of_one_le_of_one_le (by linarith) (le_add_of_nonneg_right (by positivity))
    unfold Tile.m₁
    positivity

theorem cut_sq : B.cut^2 = (3.3*B.Q)^2+2*B.m₁ := by
    have p := h.log_pos
    exact Real.sq_sqrt (by positivity)

theorem cut_low : 3.3*q ≤ B.cut := by
    apply le_of_sq_le_sq _ (show 0 ≤ B.cut from Real.sqrt_nonneg _)
    rw [h.cut_sq]
    apply le_add_of_le_of_nonneg _ (by linarith only [h.log_pos])
    have l := h.qpos
    gcongr
    exact h.box.1.2

theorem density : phi (B.cut/q)*survival T ≤ phi 3.3*survival R := by
    have l : -(B.cut/q)^2/2+B.m₁/q^2 ≤ -3.3^2/2 := by
        have i := h.qpos
        have y : (3.3*q)^2 ≤ (3.3*B.Q)^2 := by gcongr; exact h.box.1.2
        field_simp
        linarith only [h.cut_sq,y]
    have t := mul_le_mul_of_nonneg_left h.upper_mass (phi_pos (B.cut/q)).le
    apply t.trans
    rw [← mul_assoc,phi_exp (B.cut/q),phi_exp 3.3,mul_assoc (phi 0),← Real.exp_add]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
        (Real.exp_le_exp.mpr (by linarith only [l])) (phi_pos 0).le)
        (show 0 ≤ survival R from (source_Ioi _).le)

theorem test : Test T R (B.cut/q) (B.trial/q) := by
    have l := h.qpos
    have y := h.box.1.2
    refine ⟨(le_div_iff₀ l).mpr h.cut_low, (div_lt_iff₀ l).mpr ?_,?_,?_,h.density⟩
    · linarith only [h.unit,h.pass.cut]
    · unfold Tile.trial
      field_simp
      linarith
    · rw [lt_div_iff₀ l]
      have f := h.pass.width
      unfold Tile.v at f
      linarith only [f,h.epos,h.rise,h.box.2.2]

theorem excess_le : q*(25/R) ≤ B.e := by
    have e : q*(25/R) = 25*q^2/(1+t) := by
        rw [← h.rank]
        have p := h.qpos
        have r := h.cov
        field_simp
    rw [e]
    have l := h.qpos
    have d := h.low
    unfold Tile.e
    gcongr
    · exact h.box.1.2
    · exact h.box.2.1

theorem scaled_mean : q*(mean R-R) ≤ B.e :=
    (mul_le_mul_of_nonneg_left (mean_le h.cov) h.qpos.le).trans h.excess_le

theorem scaled_variance : q^2*variance id (law R) ≤ B.e^2 := by
    have p := h.qpos
    have r := h.cov
    refine (mul_le_mul_of_nonneg_left (var_le h.cov) (sq_nonneg q)).trans ?_
    rw [← mul_pow]
    exact pow_le_pow_left₀ (by positivity) h.excess_le 2

variable {s g : ℝ → ℝ} {a b : ℝ} (j : Walk s g T a b R)
include j

theorem height : q*(b-T) ≤ B.h := by
    have e := mul_le_mul_of_nonneg_left j.upper h.qpos.le
    unfold Tile.h
    linarith only [e,h.unit,h.box.1.2]

theorem risk_limit : q^2*risk g b ≤ B.riskCap := by
    have e : 0 ≤ B.h/10+0.04*B.Q := by
        have p := h.high
        unfold Tile.h
        positivity
    have l := mul_le_mul_of_nonneg_left j.entry.le h.qpos.le
    rw [sq,mul_assoc]
    exact (mul_le_mul_of_nonneg_left (show q*risk g b ≤ B.h/10+0.04*B.Q by
        linarith only [l,h.height j,h.box.1.2]) h.qpos.le).trans
        (mul_le_mul_of_nonneg_right h.box.1.2 e)

theorem risk_sqrt : q*Real.sqrt (2*risk g b) ≤ Real.sqrt (2*B.riskCap) := by
    apply le_of_sq_le_sq _ (Real.sqrt_nonneg _)
    have y := risk_nonneg g b
    have w := h.risk_pos
    rw [mul_pow,Real.sq_sqrt (by positivity),Real.sq_sqrt (by positivity)]
    linarith only [h.risk_limit j]

theorem width : q*(leftLim s R-b) ≤ B.v := by
    unfold Tile.v
    linarith only [h.rise,h.box.2.2,mul_le_mul_of_nonneg_left j.travel h.qpos.le]

theorem raw : (q*radius s g R)^2 ≤ (q*(R-b))^2+25*B.riskCap := by
    linarith only [mul_le_mul_of_nonneg_left (radius_cost j.facing R b) (sq_nonneg q),
        h.risk_limit j]

theorem cost_out (f : AlertCells) (m : MissCells) :
        q*radius s g R ≤ B.e+Real.sqrt ((B.trial-q*(R-b)-B.e)^2+B.debit) := by
    have p := h.qpos
    have n := h.scaled_mean
    have d : 0 ≤ B.debit := by unfold Tile.debit; positivity
    apply radius_transfer n d
    intro u
    have k := j.radius_out f m h.test (le_of_mul_le_mul_left u p)
    have l : q*(B.trial/q) = B.trial := mul_div_cancel₀ _ p.ne'
    have z : q*(B.trial/q+Real.sqrt (2*risk g b)) ≤ B.trial+Real.sqrt (2*B.riskCap) := by
        rw [mul_add,l]
        exact add_le_add le_rfl (h.risk_sqrt j)
    have e : 0 ≤ B.trial/q := by linarith only [h.test.new,h.test.cut]
    have w := pow_le_pow_left₀ (by positivity) z 2
    have a : q*(b+B.trial/q-R-(mean R-R)) =
            B.trial-q*(R-b)-q*(mean R-R) := by linarith only [l]
    have y := mul_le_mul_of_nonneg_left k (sq_nonneg q)
    unfold Tile.debit
    linarith only [y,w,h.scaled_variance,congrArg (· ^ 2) a,congrArg (· ^ 2) l]

end Inside
end Excess

end

end Witsenhausen.Anchor
