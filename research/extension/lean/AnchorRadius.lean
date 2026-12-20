import AnchorReplace

/-! The square-root cost at the crossing. The positive-part cone is
integrated using its supporting lines, with the actual conditional mean. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T a b R C D x u J : ℝ}

def radius (s g : ℝ → ℝ) (R : ℝ) := Real.sqrt (25*envelope s g R)

theorem radius_nn (s g : ℝ → ℝ) (R : ℝ) : 0 ≤ radius s g R := Real.sqrt_nonneg _

theorem radius_sq (s g : ℝ → ℝ) (R : ℝ) : radius s g R^2 = 25*envelope s g R :=
    Real.sq_sqrt (mul_nonneg (by norm_num) (envelope_nn _ _ _))

theorem radius_formula (w : Facing s g) (h : Best g R u) :
        radius s g R^2 = (u-R)^2+25*risk g u := by
    rw [radius_sq,envelope,le_antisymm (w.response R u) (h (s R)),conditional]
    ring

theorem radius_cost (w : Facing s g) (R u : ℝ) :
        radius s g R^2 ≤ (u-R)^2+25*risk g u := by
    rw [radius_sq,envelope]
    exact (mul_le_mul_of_nonneg_left (w.response R u) (by norm_num : (0:ℝ) ≤ 25)).trans_eq
        (by unfold conditional;ring)

theorem radius_move (w : Facing s g) (h : Best g R u) :
        |u-R| ≤ radius s g R := by
    apply le_of_sq_le_sq _ (radius_nn _ _ _)
    rw [sq_abs,radius_formula w h]
    linarith only [risk_nonneg g u]

theorem support_line (w : Facing s g) (R : ℝ) (n : 0 ≤ J) :
        2*J*(radius s g R-(mean R-R))-J^2 ≤ 25*(∫ x, envelope s g x ∂law R) := by
    let A := 2*J*(radius s g R+R)-J^2
    have i : Accounts (law R) (fun _ => A) A := ⟨integrable_const _,Moments.constant A⟩
    have l : Accounts (law R) id (mean R) := ⟨(id_lp R).integrable (by norm_num),rfl⟩
    have z := (i.add (l.scale (-2*J))).compare ((Accounts.known (w.envelope_int R)).scale 25) (by
        filter_upwards [above R] with x hx
        have c := cone_lower (w.response R (s x)) x
        unfold cone at c
        rw [abs_of_pos (sub_pos.mpr hx)] at c
        let v := radius s g R-(x-R)
        have h : 2*J*v-J^2 ≤ (max 0 v)^2 := by
            linarith only [sq_nonneg (max 0 v-J),mul_le_mul_of_nonneg_left (le_max_right 0 v) n]
        change (max 0 v)^2/25 ≤ envelope s g x at c
        dsimp only [id,A]
        unfold v at h c
        linarith only [h,c])
    unfold A at z
    linarith only [z]

theorem Walk.radius_in (j : Walk s g T a b R) :
        R-b-(R-T)/13 ≤ radius s g R := by
    have h := radius_move j.facing (j.facing.response.left j.facing.moderate R)
    linarith only [j.travel,h,neg_le_abs (leftLim s R-R)]

theorem Walk.radius_out (j : Walk s g T a b R) (f : AlertCells) (m : MissCells)
        (k : Test T R C D) :
        let t := mean R-R
        t ≤ radius s g R →
        (radius s g R-t)^2 ≤ (b+D-R-t)^2 + variance id (law R) +
            25*(0.00089*D^2+0.00049*(D+Real.sqrt (2*risk g b))^2) := by
    intro t h
    have q := support_line j.facing R (sub_nonneg.mpr h)
    have z := j.replace f m k
    have l : (∫ x, (b+D-x)^2/25 ∂law R) =
            (variance id (law R)+(mean R-(b+D))^2)/25 := by
        rw [integral_div]
        simp_rw [show ∀ x : ℝ, (b+D-x)^2 = (x-(b+D))^2 by intro x; ring]
        exact congrArg (· / 25) (Moments.square (id_lp R) (b+D))
    rw [l] at z
    unfold t at *
    linarith only [q,z]

theorem radius_transfer {ω t e y p : ℝ} (l : t ≤ e) (q : 0 ≤ p)
        (h : t ≤ ω → (ω-t)^2 ≤ (y-t)^2+p) :
        ω ≤ e+Real.sqrt ((y-e)^2+p) := by
    have u := Real.sqrt_nonneg ((y-e)^2+p)
    rcases le_total ω e with v|v
    · linarith only [v,u]
    rw [← sub_le_iff_le_add',Real.le_sqrt (by linarith only [v]) (by positivity)]
    rcases le_total ω y with m|m
    · exact le_add_of_le_of_nonneg (pow_le_pow_left₀ (sub_nonneg.mpr v)
          (sub_le_sub_right m e) 2) q
    have z := h (l.trans v)
    linarith only [z,mul_nonneg (sub_nonneg.mpr l) (sub_nonneg.mpr m)]

end Excess

end

end Witsenhausen.Anchor
