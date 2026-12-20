import Discharge.ShapeCert.Domain

/-! Exact integer envelopes for the edge and cut tests. Comparison lemmas allow
a certificate to use any weaker lower bounds without evaluating real extrema. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Set Shape MeasureTheory

noncomputable section

structure Inputs where
    book : Book Bin
    balanced : book.share (3770, 0) = 1 / 2
    prices : Pass → ℤ → Prices

namespace Inputs

variable (D : Inputs) (g : Pass) (x y : Node)

def net : ℝ :=
    let l := if x.1.atLeft then terminal Bin else (D.prices g x.2.1).bid.incoming
    let r := if x.1.atRight then terminal Bin else (D.prices g x.2.2).bid.outgoing
    unary rankMesh l r (coord x.2.1) (coord x.2.2) - x.1.due g x.2.1 x.2.2

def income (a b : ℝ) := D.net g x + leftBonus g x.1 a + rightBonus g x.1 b

def raw : ℤ := sInf {z : ℤ | ∃ a b, Corner g x a b ∧
    z = ⌊D.income g x a b * (2 * scale)⌋}

theorem raw_spec {a b : ℝ} (h : Corner g x a b) : units (D.raw g x) ≤ D.income g x a b := by
    rw [units, div_le_iff₀ (by norm_num [scale]), ← Int.le_floor]
    refine csInf_le ?_ ⟨a, b, h, rfl⟩
    refine ⟨⌊D.net g x * (2 * scale)⌋, ?_⟩
    rintro _ ⟨a', b', _, rfl⟩
    have hl : 0 ≤ leftBonus g x.1 a' := by
        unfold leftBonus
        split
        · exact integral_nonneg fun _ => div_nonneg (sq_nonneg _) (by norm_num)
        exact le_rfl
    have hr : 0 ≤ rightBonus g x.1 b' := by
        unfold rightBonus
        split
        · exact integral_nonneg fun _ => div_nonneg (sq_nonneg _) (by norm_num)
        exact le_rfl
    exact Int.floor_mono (mul_le_mul_of_nonneg_right
        (show D.net g x ≤ D.income g x a' b' by unfold income; linarith) (by norm_num [scale]))

theorem le_raw {z : ℤ} {a b : ℝ} (h : Corner g x a b)
        (hz : ∀ s t, Corner g x s t → units z ≤ D.income g x s t) : z ≤ D.raw g x := by
    refine le_csInf ⟨_, a, b, h, rfl⟩ ?_
    rintro _ ⟨s, t, ht, rfl⟩
    exact Int.le_floor.mpr ((div_le_iff₀ (by norm_num [scale] : (0 : ℝ) < 2 * scale)).mp
        (hz s t ht))

def Supported (z : ℤ) : Prop :=
    ∀ h, Contact g x y h →
        Lines D.book rankMesh.m (D.prices g x.2.2).bid h (Draw.weight x.2.1 x.2.2)
            (Draw.weight y.2.1 y.2.2) (units (2 * z))

def joint : ℤ := sSup {z | D.Supported g x y z}

private theorem supported_nonempty : {z | D.Supported g x y z}.Nonempty := by
    let a := Draw.weight x.2.1 x.2.2
    let b := Draw.weight y.2.1 y.2.2
    let e := (D.prices g x.2.2).bid
    let c := min (e.impulse * 5) (e.impulse * 10) - 0.25 * (a + b)
    refine ⟨⌊c * scale⌋, ?_⟩
    intro h _ d hd
    have ht : Grade.Both (D.book.share (3770, 0)) (1 - D.book.share (3770, 0)) h.allowance := by
        rw [D.balanced]
        cases h <;> norm_num [Grade.Both, Grade.allowance]
    refine ⟨(3770, 0), (3770, 0), 0, 0, ht, ht, le_rfl, le_rfl, ?_, ?_, ?_⟩
    · simp only [zero_mul, add_zero]
      exact measureReal_nonneg
    · simp only [zero_mul, add_zero]
      exact measureReal_nonneg
    have hc : min (e.impulse * 5) (e.impulse * 10) ≤ e.impulse * d := by
        rcases le_total 0 e.impulse with hp | hn
        · exact (min_le_left _ _).trans (mul_le_mul_of_nonneg_left hd.1 hp)
        exact (min_le_right _ _).trans (mul_le_mul_of_nonpos_left hd.2 hn)
    simp only [zero_mul, zero_add, sub_zero]
    have hu : units (2 * ⌊c * scale⌋) ≤ c := by
        rw [units, div_le_iff₀ (by norm_num [scale]), Int.cast_mul, Int.cast_ofNat]
        linarith only [Int.floor_le (c * scale)]
    exact hu.trans (sub_le_sub hc le_rfl)

private theorem supported_bdd {h : Grade} (hc : Contact g x y h) :
        BddAbove {z | D.Supported g x y z} := by
    let a := Draw.weight x.2.1 x.2.2
    let b := Draw.weight y.2.1 y.2.2
    let e := (D.prices g x.2.2).bid
    let f := fun i => D.book.value rankMesh.m i e.left e.right 5
    obtain ⟨m, hm⟩ := (finite_range f).bddAbove
    let r := max m 0
    have hr : 0 ≤ r := le_max_right _ _
    have hf (i : TrialIndex) : f i ≤ r := (hm (mem_range_self i)).trans (le_max_left _ _)
    refine ⟨⌊((a + b) * r + e.impulse * 5) * scale⌋, ?_⟩
    intro z hz
    obtain ⟨i, j, p, q, _, _, hp, hq, ha, hb, hu⟩ :=
        hz h hc 5 (show (5 : ℝ) ∈ Icc 5 10 by norm_num)
    have hpq : p + q ≤ a + b := by unfold a b; linarith only [ha, hb]
    have hcost : p * f i + q * f j ≤ (a + b) * r := by
        have hv := mul_le_mul_of_nonneg_right hpq hr
        linarith only [hv, mul_le_mul_of_nonneg_left (hf i) hp,
            mul_le_mul_of_nonneg_left (hf j) hq]
    change units (2 * z) ≤ p * f i + q * f j + e.impulse * 5 - 0.25 * (a + b - p - q) at hu
    have htop : units (2 * z) ≤ (a + b) * r + e.impulse * 5 := by
        linarith only [hu, hcost, hpq]
    rw [units, div_le_iff₀ (by norm_num [scale]), Int.cast_mul, Int.cast_ofNat] at htop
    exact Int.le_floor.mpr (by linarith only [htop])

theorem joint_spec : D.Supported g x y (D.joint g x y) := by
    intro h hc
    exact Int.csSup_mem (D.supported_nonempty g x y) (D.supported_bdd g x y hc) h hc

theorem le_joint {z : ℤ} {h : Grade} (hc : Contact g x y h) (hz : D.Supported g x y z) :
        z ≤ D.joint g x y :=
    le_csSup (D.supported_bdd g x y hc) hz

end Inputs
end
end Witsenhausen.Anchor.Discharge.ShapeCert
