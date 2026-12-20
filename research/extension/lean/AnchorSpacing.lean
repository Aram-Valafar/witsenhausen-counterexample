import AnchorTile

/-! Solving the scaled distance inequality, then bounding cost from the
two intersecting estimates. The empty interval case cannot contain a walk. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T R q t a b V : ℝ} {B : Tile}

theorem limit_root {d v e h c : ℝ} (p : v+2*e < d) (n : 0 ≤ c)
        (w : h-v ≤ e+Real.sqrt ((d-h-e)^2+c)) :
        h ≤ (d+v)/2+c/(2*(d-v-2*e)) := by
    have y : 0 < 2*(d-v-2*e) := by linarith
    rcases le_total (h-v) e with r|r
    · exact le_add_of_le_of_nonneg (by linarith) (div_nonneg n y.le)
    have m := pow_le_pow_left₀ (sub_nonneg.mpr r) (show h-v-e ≤ Real.sqrt ((d-h-e)^2+c)
        by linarith) 2
    rw [Real.sq_sqrt (by positivity)] at m
    rw [← sub_le_iff_le_add',le_div_iff₀ y]
    linarith only [m]

namespace Inside

variable (h : Inside T R q t B) (j : Walk s g T a b R)
include h j

theorem limit (f : AlertCells) (m : MissCells) :
        q*(R-b) ≤ B.limit := by
    have p := mul_le_mul_of_nonneg_left j.radius_in h.qpos.le
    apply limit_root h.pass.width (by unfold Tile.debit; positivity)
    apply le_trans _ (h.cost_out j f m)
    unfold Tile.v
    linarith only [p,h.rise,h.box.2.2]

theorem shorter (f : AlertCells) (m : MissCells) : R < b+0.06*T+4.2 := by
    apply lt_of_mul_lt_mul_left _ h.qpos.le
    linarith only [h.limit j f m,h.pass.length,h.unit,h.box.1.1]

theorem position (f : AlertCells) (m : MissCells) : q*(R-b) ∈ Icc B.left B.right := by
    have p := mul_le_mul_of_nonneg_left j.shift.le h.qpos.le
    refine ⟨?_,le_min (h.limit j f m) ?_⟩
    · unfold Tile.left
      linarith only [h.height j,h.rise,h.box.2.1]
    · linarith only [h.box.2.2,p,h.box.1.1,h.rise,h.qpos]

theorem radius_bound (f : AlertCells) (m : MissCells) :
        q*radius s g R ≤ B.bound := by
    obtain ⟨l,u⟩ := h.position j f m
    have p := (h.pass.cost (l.trans u)).1
    rcases le_total (q*(R-b)) B.split with e|e
    · have a : |q*(R-b)| ≤ max 0 (max (-B.left) (min B.split B.right)) :=
          abs_le.mpr ⟨(neg_le.mp ((le_max_left _ _).trans (le_max_right _ _) :
              -B.left ≤ max 0 (max (-B.left) (min B.split B.right)))).trans l,
              ((le_min e u).trans (le_max_right _ _)).trans (le_max_right _ _)⟩
      have y := pow_le_pow_left₀ (abs_nonneg _) a 2
      rw [sq_abs] at y
      have z : q*radius s g R ≤ B.early :=
          Real.le_sqrt_of_sq_le (h.raw j |>.trans (add_le_add y le_rfl))
      unfold Tile.bound
      split
      · exact z
      · exact le_max_of_le_left z
    · unfold Tile.bound
      rw [if_neg (not_lt.mpr (e.trans u))]
      apply le_max_of_le_right
      apply (h.cost_out j f m).trans
      unfold Tile.late
      have a : 0 ≤ B.trial-q*(R-b)-B.e := by linarith only [u,p]
      gcongr

theorem new_height (f : AlertCells) (m : MissCells) :
        rightLim s R-R ≤ 0.06*R+3.75 := by
    have z := h.position j f m
    have y := (h.pass.cost (z.1.trans z.2)).2
    have a := radius_move j.facing (j.facing.response.right j.facing.moderate R)
    have v := mul_le_mul_of_nonneg_left ((le_abs_self _).trans a) h.qpos.le
    apply le_of_mul_le_mul_left _ h.qpos
    linarith only [v,h.radius_bound j f m,h.rank,h.box.2.1,h.box.1.1,y]

end Inside

theorem testAt_eq (h : Inside T (testAt T b V) q t B)
        (j : Walk s g T a b (testAt T b V)) (f : AlertCells) (m : MissCells) :
        testAt T b V = V := by
    have z := h.shorter j f m
    unfold testAt at *
    exact min_eq_left (lt_of_not_ge (fun y => z.ne (min_eq_right y))).le

end Excess

end

end Witsenhausen.Anchor
