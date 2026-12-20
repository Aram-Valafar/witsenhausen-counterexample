import AnchorLogistic

/-! Transfer of the preceding mass and of the scalar insertion threshold.
The two trigger comparisons are polynomial after multiplying by q². -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T R q t a b u v r z : ℝ} {B : Tile}

theorem old_piece (m : Measurable s) (T R y : ℝ) :
        (∫ x in Ioo T R, phi (y-s x) ∂source) ≤ (leftPop m R).den y := by
    rw [population_den]
    exact setIntegral_mono_set (kernel_integrable m y).integrableOn
        (.of_forall fun _ => (phi_pos _).le)
        (.of_forall fun _ h => h.2)

theorem old_mass (m : Monotone s) (w : rightLim s T ≥
        leftLim s R-(rightLim s R-leftLim s R)/5) :
        Shape.mass T R ≤ (leftPop m.measurable R).μ.real
            (Icc (leftLim s R-(rightLim s R-leftLim s R)/5) (leftLim s R)) := by
    unfold Shape.mass leftPop population
    simp only [Measure.real,Measure.map_apply m.measurable measurableSet_Icc,
        Measure.restrict_apply (m.measurable measurableSet_Icc)]
    apply ENNReal.toReal_mono (measure_ne_top _ _)
    apply measure_mono
    intro x hx
    exact ⟨⟨w.trans (m.rightLim_le hx.1),m.le_leftLim hx.2⟩,hx.2⟩

def firing (B : Tile) (k D : ℝ) :=
    D < k*B.q₀+Real.sqrt (k^2*B.q₀^2+2*B.m₀)

structure Triggers (B : Tile) : Prop where
    small : B.left ≤ B.right →
        firing B 2.44 (min (B.right+3.15*B.Q) (B.v+7.5*B.Q))
    large : B.left ≤ B.right → firing B 2.6 (B.right+3.15*B.Q)

structure TriggerCells : Prop where
    small : 0.252 < 6^2*(noise.real (Ioi 2.44)-noise.real (Ioi 5))
    large : 0.252 < 7.5^2*(noise.real (Ioi 2.6)-noise.real (Ioi 5))

namespace Inside

variable (h : Inside T R q t B)
include h

theorem fires {k x D : ℝ} (p : 0 ≤ k) (n : 0 ≤ D) (l : D ≤ x) (f : firing B k x) :
        D*(D/2-q*k) ≤ B.m₀ := by
    have t := h.pass.mass
    have w := mul_le_mul_of_nonneg_right h.box.1.1 p
    apply le_trans (show D*(D/2-q*k) ≤ D*(D/2-B.q₀*k) by
        linarith only [mul_le_mul_of_nonneg_left w n])
    unfold firing at f
    rcases le_total D (k*B.q₀) with e|e
    · linarith only [mul_le_mul_of_nonneg_left e n,sq_nonneg D,t]
    · have m := pow_le_pow_left₀ (sub_nonneg.mpr e)
          (show D-k*B.q₀ ≤ Real.sqrt (k^2*B.q₀^2+2*B.m₀) by linarith) 2
      rw [Real.sq_sqrt (by positivity)] at m
      linarith only [m]

variable (j : Walk s g T a b R)
include j

theorem push_price (k : ProbeCells) {c : ℝ}
        (p : 0 ≤ c) (n : 0 ≤ r) (l : r ≤ u-leftLim s R) (d : 6 ≤ u-leftLim s R)
        (t : (q*(u-b))*(q*(u-b)/2-q*c) ≤ B.m₀) :
        r^2*(noise.real (Ioi c)-noise.real (Ioi 5)) ≤ (j.facing.past R).A u := by
    have g : (j.facing.past R).Behind (leftLim s R) :=
        pop_behind j.facing.response.monotone R
    apply wave_price (L := u-b) p n (fun z => l.trans (g.lower _ _))
    intro z hz
    have y : ((u-b)*(z-c))*q^2 ≤ B.m₀-(q*(u-b))*(q*(u-b)/2-q*z) := by
        linarith only [t]
    have o := odds_scaled y h k (show q*(u-b) = q*(u-b) by rfl)
    rw [mul_comm (Real.exp _),← mul_assoc] at o
    refine o.trans ((j.prior_floor ?_).trans (old_piece j.facing.measurable _ _ _))
    linarith only [d,hz,j.old_le]

theorem propagate (f : AlertCells) (m : MissCells) (k : ProbeCells) (w : Triggers B)
        (y : TriggerCells) (d : 6 ≤ rightLim s R-leftLim s R)
        (p : rightLim s R ≤ R+3.15) : 0.252 < (j.facing.past R).A (R+3.15) := by
    have e := h.position j f m
    have a := e.1.trans e.2
    have g : 6 ≤ R+3.15-leftLim s R := by linarith
    have l : q*(R+3.15-b) ≤ B.right+3.15*B.Q := by linarith only [e.2,h.box.1.2]
    have n := mul_nonneg h.qpos.le (show 0 ≤ R+3.15-b by linarith only [j.old_le,g])
    rcases le_total (R+3.15-leftLim s R) 7.5 with i|i
    · apply y.small.trans_le (h.push_price j k (by norm_num) (by norm_num) g g ?_)
      have v := mul_le_mul_of_nonneg_left i h.qpos.le
      exact h.fires (by norm_num) n (le_min l
          (by linarith only [v,h.box.1.2,h.width j])) (w.small a)
    · exact y.large.trans_le (h.push_price j k (by norm_num) (by norm_num) i g
          (h.fires (by norm_num) n l (w.large a)))

end Inside
end Excess

end

end Witsenhausen.Anchor
