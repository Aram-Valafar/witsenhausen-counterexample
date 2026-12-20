import LinkA.PhysicalCover
import LinkA.Pairs

open MeasureTheory ProbabilityTheory Finset Set Metric
namespace Witsenhausen

noncomputable def binaryBase (d : ℝ) := ∫ z, d*(d*likelihood d z/(1+likelihood d z)) ∂gaussianReal 0 1

theorem two_center_risk {g : ℝ → ℝ} (hm : Measurable g) {B : ℝ} (hb : ∀ y, |g y| ≤ B)
    {a b R : ℝ} (hR : 0 < R) (hd : dist a b = R) :
    binaryBase R ≤ risk g a+risk g b := by
  let N := gaussianReal 0 1
  have integrableSq (c : ℝ) : Integrable (fun z ↦ (g (c+z)-c)^2) N := by
    have me : Measurable (fun z ↦ (g (c+z)-c)^2) := ((hm.comp (measurable_const.add measurable_id)).sub_const c).pow_const 2
    apply (integrable_const ((B+|c|)^2)).mono' me.aestronglyMeasurable
    apply Filter.Eventually.of_forall
    intro z
    rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
    have ab := (abs_sub (g (c+z)) c).trans (add_le_add_right (hb _) _)
    exact sq_le_sq' (abs_le.mp ab).1 (abs_le.mp ab).2
  have sides (c : ℝ) (L : Bool) :
      faceEnergy (if L then faceL g c else faceR g c) c ≤ risk g c := by
    let f := if L then faceL g c else faceR g c
    have me : Measurable f := by
      cases L
      · exact (hm.sub_const c).max measurable_const
      · exact (measurable_const.sub hm).max measurable_const
    have pt (z : ℝ) : (f (c+z))^2 ≤ (g (c+z)-c)^2 := by
      cases L <;> dsimp [f,faceL,faceR] <;> rw [max_def] <;> split_ifs <;> nlinarith [sq_nonneg (g (c+z)-c)]
    have I : Integrable (fun z ↦ (f (c+z))^2) N :=
      (integrableSq c).mono' (((me.comp (measurable_const.add measurable_id)).pow_const 2).aestronglyMeasurable)
        (Filter.Eventually.of_forall fun z ↦ by rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg (f (c+z)))]; exact pt z)
    exact integral_mono I (integrableSq c) pt
  have ordered (c : ℝ) : binaryBase R ≤ risk g c+risk g (c+R) := by
    have P := binary_pair_price hm hb c hR (show 0 < (1:ℝ) by norm_num)
    simp only [one_mul] at P
    apply le_trans _ (add_le_add (sides c false) (sides (c+R) true))
    apply le_trans _ P
    apply le_add_of_nonneg_right
    exact integral_nonneg (fun z ↦ add_nonneg (sq_nonneg _) (mul_nonneg (Real.exp_pos _).le (sq_nonneg _)))
  rw [Real.dist_eq] at hd
  rcases le_total a b with le | le
  · rw [abs_of_nonpos (sub_nonpos.mpr le)] at hd
    simpa [show a+R = b by linarith] using ordered a
  · rw [abs_of_nonneg (sub_nonneg.mpr le)] at hd
    simpa [show b+R = a by linarith,add_comm] using ordered b

/-- The earlier touching center is itself a greedy minimum. Its risk cannot
exceed the current risk. This closes the threshold used by the inventory. -/
theorem greedy_low_stationary {r : ℝ → ℝ} {R κ base : ℝ} (cont : Continuous r)
    (pair : ∀ a b, dist a b = R → base ≤ r a+r b) {cs : List ℝ}
    (G : Greedy r R {x | r x ≤ κ} cs) :
    ∀ c ∈ cs, r c < κ → r c < base/2 → deriv r c = 0 := by
  classical
  have aux {S cs} (g : Greedy r R S cs) (old : Finset ℝ)
      (domain : S = {x | r x ≤ κ ∧ ∀ a ∈ old, R ≤ dist x a})
      (earlier : ∀ a ∈ old, ∀ x ∈ S, r a ≤ r x) :
      ∀ c ∈ cs, r c < κ → r c < base/2 → deriv r c = 0 := by
    induction g generalizing old with
    | nil => simp
    | @take S c cs hc hm rest ih =>
      intro x hx hxκ low
      rcases List.mem_cons.mp hx with eq | tail
      · subst x
        have hc' := hc
        rw [domain] at hc'
        obtain st | ⟨a,ha,touch⟩ := greedy_stationary_or_touch old cont hxκ hc'.2 (domain ▸ hm)
        · exact st
        · linarith [pair c a touch,earlier a ha c hc]
      · apply ih (insert c old) _ _ x tail hxκ low
        · ext y
          rw [domain]
          simp [dist_comm y c,Metric.mem_ball,not_lt]
          tauto
        · intro a ha y hy
          rcases mem_insert.mp ha with ha | ha
          · exact ha ▸ hm hy.1
          · exact earlier a ha y hy.1
  exact aux G ∅ (by simp) (by simp)

end Witsenhausen
