import AnchorProbe

/-! The nine disjoint noise events and the finite displacement alternatives
on a reciprocal rectangle. The direct large-displacement case is analytic. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

def point (i : Fin 9) : ℝ := ![-7/4,-1,-1/4,1/2,1,3/2,2,5/2,3] i

def zone (i : Fin 9) : Set ℝ :=
    Iio (-point i) ∩ ⋂ (k : Fin 9) (_ : i < k), Ici (-point k)

def stake (d : Fin 9 → ℝ) := ∑ i, noise.real (zone i) * (d i)^2

theorem zone_measurable (i : Fin 9) : MeasurableSet (zone i) :=
    measurableSet_Iio.inter (MeasurableSet.iInter fun _ => MeasurableSet.iInter
        fun _ => measurableSet_Ici)

theorem zone_unique {i k : Fin 9} {z : ℝ} (a : z ∈ zone i) (b : z ∈ zone k) : i = k := by
    rcases lt_trichotomy i k with h|h|h
    · exact False.elim ((mem_Iio.mp b.1).not_ge (mem_iInter.mp (mem_iInter.mp a.2 k) h))
    · exact h
    exact False.elim ((mem_Iio.mp a.1).not_ge (mem_iInter.mp (mem_iInter.mp b.2 i) h))

variable {s g : ℝ → ℝ} {T R q t a b u D : ℝ} {B : Tile}

def passes (B : Tile) (D r : ℝ) := 6*B.Q < D-B.v ∧
    5*B.v < D-B.v ∧ r < 0.042*(D-B.v)^2

def stop (B : Tile) := B.v+max (6*B.Q) (max (B.bound/Real.sqrt 1.05) (5*B.v))

def Displacements (B : Tile) : Prop :=
    B.left ≤ B.right → ∀ q ∈ Icc B.q₀ B.Q,
    ∀ D ∈ Icc (0.012+0.875*B.q₀) (stop B), ∀ r : ℝ,
    0 ≤ r → r ≤ B.riskCap+D*(2*B.right-D)/25 →
    passes B D r ∨ ∃ d : Fin 9 → ℝ, (∀ i, Sample B q D (point i) (d i)) ∧ r < stake d

namespace Inside

variable (h : Inside T R q t B) (j : Walk s g T a b R)
include h j

theorem lower_risk (k : ProbeCells) (g₁ : u = rightLim s R) (e : q*(u-b) = D)
        {d : Fin 9 → ℝ} (f : ∀ i, Sample B q D (point i) (d i)) :
        stake d ≤ q^2*risk g u := by
    let F (i : Fin 9) := (zone i).indicator (fun _ => (d i)^2)
    have i (l : Fin 9) (_ : l ∈ Finset.univ) : Integrable (F l) noise :=
        (integrable_const _).indicator (zone_measurable _)
    have t := integral_mono (integrable_finset_sum _ i)
        ((risk_integrable j.facing.moderate u).const_mul (q^2)) (by
            intro z
            simp only
            by_cases a : ∃ l, z ∈ zone l
            · obtain ⟨l,w⟩ := a
              rw [Finset.sum_eq_single l]
              · unfold F
                rw [indicator_of_mem w]
                rcases f l with t|⟨r,E,y⟩
                · rw [t,zero_pow (by decide : 2 ≠ 0)]
                  positivity
                have v := y.read h j k g₁ e
                have a := j.facing.increasing (show u+z ≤ u-point l by
                    linarith only [mem_Iio.mp w.1])
                rw [sub_sq_comm,← mul_pow]
                exact pow_le_pow_left₀ y.pos.le
                    (v.trans (mul_le_mul_of_nonneg_left (sub_le_sub_left a _) h.qpos.le)) 2
              · exact fun r _ w' => indicator_of_notMem (fun b => w' (zone_unique b w)) _
              · simp
            · push Not at a
              rw [Finset.sum_eq_zero fun i _ => indicator_of_notMem (a i) _]
              positivity)
    rw [integral_finset_sum _ i,integral_const_mul] at t
    simp only [F,integral_indicator (zone_measurable _),setIntegral_const,smul_eq_mul] at t
    exact t

theorem large (f : AlertCells) (m : MissCells) (g₁ : u = rightLim s R)
        (d : stop B < D) : passes B D (q^2*risk g u) := by
    unfold stop at d
    have l := max_lt_iff.mp (show max (6*B.Q) (max (B.bound/Real.sqrt 1.05) (5*B.v)) <
        D-B.v by linarith)
    obtain ⟨t,r⟩ := max_lt_iff.mp l.2
    refine ⟨l.1,r,?_⟩
    have v := h.radius_bound j f m
    have p : 0 < Real.sqrt 1.05 := by positivity
    have w := v.trans_lt ((div_lt_iff₀ p).mp t)
    have y := pow_lt_pow_left₀ w
        (mul_nonneg h.qpos.le (radius_nn s g R)) (by decide : 2 ≠ 0)
    rw [mul_pow,mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 1.05),
        radius_formula j.facing (show Best g R u from g₁ ▸
            j.facing.response.right j.facing.moderate R)] at y
    linarith only [y,mul_nonneg (sq_nonneg q) (sq_nonneg (u-R))]

theorem pass_jump (f : AlertCells) (m : MissCells) (k : ProbeCells) (a : Displacements B)
        (w : b+span T ≤ rightLim s R) :
        passes B (q*(rightLim s R-b)) (q^2*risk g (rightLim s R)) := by
    let u := rightLim s R
    let D := q*(u-b)
    have g₁ : u = rightLim s R := rfl
    have d : 0.012+0.875*B.q₀ ≤ D := by
        have c := mul_le_mul_of_nonneg_left w h.qpos.le
        unfold span at c
        unfold D u
        linarith only [c,h.unit,h.box.1.1]
    rcases le_or_gt D (stop B) with t|t
    · have s := h.position j f m
      have p : 0 ≤ D := by linarith only [d,h.pass.face]
      have e : q^2*risk g u ≤ B.riskCap+D*(2*B.right-D)/25 := by
          have l : Best g R u := j.facing.response.right j.facing.moderate R
          have y := l b
          unfold conditional at y
          have v := mul_le_mul_of_nonneg_left s.2 p
          unfold D at v ⊢
          linarith only [v,h.risk_limit j,mul_le_mul_of_nonneg_left y (sq_nonneg q)]
      rcases a (s.1.trans s.2) q h.box.1 D ⟨d,t⟩ _
              (mul_nonneg (sq_nonneg q) (risk_nonneg _ _)) e with r|⟨d,b,c⟩
      · exact r
      exact False.elim (c.not_ge (h.lower_risk j k g₁ rfl b))
    exact h.large j f m rfl t

theorem next_edge (f : AlertCells) (m : MissCells) (k : ProbeCells) (a : Displacements B)
        (w : b+span T ≤ rightLim s R) :
        let L := leftLim s R
        let U := rightLim s R
        6 < U-L ∧ L-b < (U-L)/5 ∧ risk g U < 0.042*(U-L)^2 := by
    let L := leftLim s R
    let U := rightLim s R
    let D := q*(U-b)
    obtain ⟨l,r,v⟩ := h.pass_jump j f m k a w
    have width : q*(L-b) ≤ B.v := h.width j
    have gap : D-B.v ≤ q*(U-L) := by unfold D; linarith only [width]
    have prior : 6*q < D-B.v := by
        change 6*B.Q < D-B.v at l
        linarith only [l,h.box.1.2]
    change 5*B.v < D-B.v at r
    change 6 < U-L ∧ L-b < (U-L)/5 ∧ risk g U < 0.042*(U-L)^2
    refine ⟨lt_of_mul_lt_mul_left (by linarith only [prior,gap]) h.qpos.le,
        lt_of_mul_lt_mul_left (by linarith only [r,width,gap]) h.qpos.le,?_⟩
    have d : 0 ≤ D-B.v := by linarith only [prior,h.qpos]
    have y := pow_le_pow_left₀ d gap 2
    change q^2*risk g U < 0.042*(D-B.v)^2 at v
    apply lt_of_mul_lt_mul_left _ (sq_nonneg q)
    linarith only [v,y]

end Inside
end Excess

end

end Witsenhausen.Anchor
