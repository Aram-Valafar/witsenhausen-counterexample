import Discharge.ValueSecondMatrix.Floors
import Discharge.ValueSecondMatrix.Gram
import Discharge.ValueSecondMatrix.Normalization

/-! Recover the unscaled column from a common exponential factor and the
profile estimates. The exterior masses may depend on the selected phases. -/

open Set MeasureTheory
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Columns

open Frozen ValueSecondWitness SiteEval SiteSum ValueFirstMatrix.NatKernel

noncomputable def limit (m : ℕ) : ℝ := (m : ℝ) / (2 : ℝ)^48

noncomputable def unscale (bk : ℕ) := Real.exp (-((bk : ℝ) / 1000))

theorem shift16 (m : ℕ) : val64 m ≤ limit ((m + 65535) >>> 16) := by
  have h1 : m ≤ ((m + 65535) >>> 16) * 2 ^ 16 := by
    rw [Nat.shiftRight_eq_div_pow]
    have hd := Nat.div_add_mod (m + 65535) (2 ^ 16)
    have hm := Nat.mod_lt (m + 65535) (by norm_num : 0 < 2 ^ 16)
    rw [mul_comm] at hd
    omega
  have hR : (m : ℝ) ≤ (((m + 65535) >>> 16 : ℕ) : ℝ) * (2 : ℝ) ^ 16 := by exact_mod_cast h1
  unfold val64 limit SC64
  norm_num at hR ⊢
  linarith

theorem normalized_inner {m den sv : ℕ} {d : ℝ}
    (hn : 0 < den) (hden : val64 den ≤ d)
    (hm : m = (mul64Up sv (sqrt64Up (div64Up SC64 den)) + 65535) >>> 16) :
    Real.sqrt (val64 sv ^ 2 / d) ≤ limit m := by
  have hpos : 0 < val64 den := div_pos (Nat.cast_pos.mpr hn) (by norm_num [SC64])
  have hi : 1 / d ≤ val64 (div64Up SC64 den) := by
    refine (one_div_le_one_div_of_le hpos hden).trans ?_
    rw [← val64_one]
    exact div64Up_ge _ _ hn
  have hid : val64 sv ^ 2 / d = val64 sv ^ 2 * (1 / d) := by ring
  rw [hid, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (val64_nonneg _), hm]
  exact (mul_le_mul_of_nonneg_left ((Real.sqrt_le_sqrt hi).trans (sqrt64Up_ge _))
    (val64_nonneg _)).trans ((mul64Up_ge _ _).trans (shift16 _))

open ValueFirstMatrix.Data (OuterPart)
open Floors

private theorem far_bound {mass root v den : ℕ} (hm : Real.sqrt (val64 mass) ≤ val64 root)
    (hp : 0 < den) :
    Real.sqrt (val64 mass * val64 v ^ 2 / val64 den) ≤
      val64 (mul64Up (mul64Up root v) (sqrt64Up (div64Up SC64 den))) := by
  have hi : 1 / val64 den ≤ val64 (div64Up SC64 den) := by
    rw [← val64_one]
    exact div64Up_ge _ _ hp
  rw [show val64 mass * val64 v ^ 2 / val64 den =
        val64 mass * val64 v ^ 2 * (1 / val64 den) by ring,
      Real.sqrt_mul (mul_nonneg (val64_nonneg _) (sq_nonneg _)),
      Real.sqrt_mul (val64_nonneg _), Real.sqrt_sq (val64_nonneg _)]
  have h1 := (mul_le_mul_of_nonneg_right hm (val64_nonneg v)).trans (mul64Up_ge _ _)
  have h2 := (Real.sqrt_le_sqrt hi).trans (sqrt64Up_ge _)
  exact (mul_le_mul h1 h2 (Real.sqrt_nonneg _) (val64_nonneg _)).trans (mul64Up_ge _ _)

private theorem near_bound {mass v den : ℕ} (hp : 0 < den) :
    Real.sqrt (val64 mass * val64 v / val64 den) ≤
      val64 (sqrt64Up (div64Up (mul64Up mass v) den)) := by
  have h := div_le_div_of_nonneg_right (mul64Up_ge mass v) (val64_nonneg den)
  exact (Real.sqrt_le_sqrt (h.trans (div64Up_ge _ _ hp))).trans (sqrt64Up_ge _)

theorem normalized_outer {t d : ℝ}
    {shift offset most root keep yd yu gd gu bk base : ℕ} {farLo farHi : Bool}
    {farNum other tmDn tmUp e0 e1 e2 e3 e4 e5 e6 e7 e8 : ℕ} {op : OuterPart}
    (ht : 0 ≤ t) (htop : t ≤ val64 most) (hm : Real.sqrt (val64 most) ≤ val64 root)
    (hd : 0 < d) (hp : 0 < phaseMass yd yu bk base shift most keep farLo op)
    (hfloor : val64 base + t * phaseWeight yd yu bk shift keep op ≤ d) :
    let v := if farLo || farHi then val64 farNum ^ 2
      else val64 (outerBlocksLoop offset yd yu gd gu tmDn tmUp other
        e0 e1 e2 e3 e4 e5 e6 e7 e8 op.blocks 0)
    Real.sqrt (t * v / d) ≤ limit (evalOuterPart shift offset most root keep
      yd yu gd gu bk base farLo farHi farNum other tmDn tmUp e0 e1 e2 e3 e4 e5 e6 e7 e8 op) := by
  intro v
  have hv : 0 ≤ v := by unfold v; split <;> first | exact sq_nonneg _ | exact val64_nonneg _
  have he : 0 < unscale bk := Real.exp_pos _
  have hr := Normalization.phase_bound ht htop hv (mul_pos he hd) hp
    (mul_le_mul_of_nonneg_left hfloor he.le)
  have hcancel : t * Real.exp (-((bk : ℝ) / 1000)) * v / (unscale bk * d) = t * v / d := by
    change t * unscale bk * v / (unscale bk * d) = _
    field_simp
  rw [hcancel] at hr
  refine (Real.sqrt_le_sqrt hr).trans ?_
  unfold v evalOuterPart
  dsimp only
  split
  · exact (far_bound hm hp).trans (shift16 _)
  · exact (near_bound hp).trans (shift16 _)

variable {n m : ℕ}

structure Panel (P : Model n m) (fees : Fees n) (X : Layout n) (j : Fin m)
    (i : Fin (n + 1)) (bk : ℕ) (mass value den : ℝ) (entry : ℕ) : Prop where
  nonneg : 0 ≤ value
  panel : ENNReal.ofReal (unscale bk * mass) ≤
    floorMass (part X.cuts P.R i) (X.box P.R i) (P.siteAt j)
  integral : coefficient (part X.cuts P.R i) (X.box P.R i) (P.score fees i)
    (P.change j i) ≤ ENNReal.ofReal (unscale bk * value)
  bound : Real.sqrt (value / den) ≤ limit entry

def Sweep (P : Model n m) (fees : Fees n) (rate : ℝ)
    (X : Layout n) (j : Fin m) (i : Fin n)
    (den : ℝ) (entry : ℕ) : Prop :=
  ∃ sw : ℝ, 0 ≤ sw ∧
    (∀ x ∈ [[P.cuts i, X.cuts i]], |P.swap j i x| ≤ sw) ∧
    Real.sqrt (P.h / den) * (sw / Real.sqrt (fees.c i)) ≤
      (entry : ℝ) / (Real.sqrt rate * (2 : ℝ)^48)

/-- Recover a single physical column from bounds in common rescaled units.
The two grids differ in the number of panels and the reciprocal grid step. -/
theorem assemble {P : Model n m} {fees : Fees n} {rate : ℝ}
    (hrate : 0 < rate) (hh : P.h = 1 / rate)
    {X : Layout n} {j : Fin m} {bk : ℕ}
    (mass value : Fin (n + 1) → ℝ) (entry : Fin (n + 1 + n) → ℕ)
    (hd : 0 < ∑ i, mass i)
    (hp : ∀ i : Fin (n + 1), Panel P fees X j i bk (mass i) (value i) (∑ k, mass k)
      (entry (finSumFinEquiv (Sum.inl i : Fin (n + 1) ⊕ Fin n))))
    (hs : ∀ i : Fin n, Sweep P fees rate X j i (unscale bk * ∑ k, mass k)
      (entry (finSumFinEquiv (Sum.inr i : Fin (n + 1) ⊕ Fin n)))) :
    ∃ c : Column n, ColumnTests P X fees j c ∧
      ∀ a : Fin (n + 1 + n), c.Z fees P.h a ≤
        ((entry a : ℕ) : ℝ) / (Real.sqrt rate * (2 : ℝ)^48) := by
  unfold Sweep at hs
  choose sw hsw hch hbound using hs
  let c : Column n := {
    lower := fun i => unscale bk * mass i
    profile := fun i => Real.sqrt (unscale bk * value i)
    sweep := sw
  }
  have he : 0 < unscale bk := Real.exp_pos _
  have hden : c.den = unscale bk * ∑ k, mass k := by
    unfold Column.den
    exact (Finset.mul_sum _ _ _).symm
  refine ⟨c, ⟨hden.symm ▸ mul_pos he hd, fun i => (hp i).panel, fun i => Real.sqrt_nonneg _,
    ?_, hsw, hch⟩, ?_⟩
  · intro i
    change _ ≤ ENNReal.ofReal (Real.sqrt (unscale bk * value i) ^ 2)
    rw [Real.sq_sqrt (mul_nonneg he.le (hp i).nonneg)]
    exact (hp i).integral
  · intro a
    obtain ⟨i, rfl⟩ := (finSumFinEquiv : Fin (n + 1) ⊕ Fin n ≃ Fin (n + 1 + n)).surjective a
    unfold Column.Z vector
    rw [hden, Equiv.symm_apply_apply]
    cases i with
    | inr i => exact hbound i
    | inl i =>
      change Real.sqrt (P.h / (unscale bk * ∑ k, mass k)) *
          Real.sqrt (unscale bk * value i) ≤ _
      rw [hh, ← Real.sqrt_mul (by positivity)]
      have hfrac : 1 / rate / (unscale bk * ∑ k, mass k) * (unscale bk * value i) =
          value i / (∑ k, mass k) / rate := by field_simp
      rw [hfrac, Real.sqrt_div (div_nonneg (hp i).nonneg hd.le)]
      refine (div_le_div_of_nonneg_right (hp i).bound (Real.sqrt_nonneg _)).trans_eq ?_
      unfold limit
      rw [div_div, mul_comm _ (Real.sqrt rate)]

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Columns
