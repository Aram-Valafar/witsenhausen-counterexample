import Discharge.ValueSecondMatrix.OuterBlock
import Discharge.ValueSecondMatrix.Intervals

/-! Assemble the contribution of the exterior bins. The ratio estimate is
uniform in the cut point, and relies only on its two certified endpoints. -/

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Exterior

open Frozen ValueFirstMatrix.NatKernel ValueFirstMatrix.Analytic ValueFirstMatrix.EvalHelpers
open ValueFirstMatrix.Data (OuterBlock OuterPart PHI0_UP)

set_option maxHeartbeats 1200000
open ValueFirstMatrix.SiteEval (mrefOfMid MREF0 MREF1 MREF2 MREF3 MREF4 MREF5 MREF6 MREF7 MREF8
  decayHalfShiftUp)
open private safe_mono from Discharge.ValueSecondMatrix.CutBounds
open private Q_pos from Discharge.ValueFirstMatrix.Analytic
open private source_interval from Discharge.ValueSecondMatrix.Intervals


def active (offset yd yu gd gu bk shift floor : ℕ) : Frame where
  offset := offset
  yDn := yd
  yUp := yu
  gDn := gd
  gUp := gu
  tmDn := (yd + gd) >>> 1
  tmUp := (yu + gu + 1) >>> 1
  other := 15000 * mul64Up PHI0_UP (decayHalfShiftUp (yd + floor) shift bk)
  anchor m := mul64Up PHI0_UP
    (decayHalfShiftUp (max (yd - (m + offset)) ((m + offset) - yu)) shift bk)

private theorem half_lower {m : ℕ} {x : ℝ} (h : val64 m ≤ x) :
    val64 (m >>> 1) ≤ x / 2 := by
  have hm : 2 * (m >>> 1) ≤ m := by rw [Nat.shiftRight_eq_div_pow]; omega
  have ht := (val64_mono hm).trans h
  rw [val64_mul_nat, Nat.cast_ofNat] at ht
  linarith

private theorem half_upper {m : ℕ} {x : ℝ} (h : x ≤ val64 m) :
    x / 2 ≤ val64 ((m + 1) >>> 1) := by
  have hm : m ≤ 2 * ((m + 1) >>> 1) := by rw [Nat.shiftRight_eq_div_pow]; omega
  have ht := h.trans (val64_mono hm)
  rw [val64_mul_nat, Nat.cast_ofNat] at ht
  linarith

theorem active_valid {y g : ℝ} {yd yu gd gu bk shift floor ceil offset : ℕ}
    (hy1 : val64 yd ≤ y) (hy2 : y ≤ val64 yu) (hg1 : val64 gd ≤ g) (hg2 : g ≤ val64 gu)
    (hy : y ≤ 72) (hg : g ≤ 60)
    (h : CutBounds.Safe bk shift (max (yd - ceil) (floor - yu)))
    (href : floor ≤ MREF0 + offset ∧ MREF8 + offset ≤ ceil) :
    (active offset yd yu gd gu bk shift floor).Valid y g (val64 floor)
      (Real.exp ((bk : ℝ) / 2000 - (shift : ℝ) / 2000)) := by
  refine ⟨hy1, hy2, hg1, hg2, half_lower ?_, half_upper ?_, hy, hg, val64_nonneg _,
    (Real.exp_pos _).le, ?_, ?_⟩
  · rw [val64_add]; exact add_le_add hy1 hg1
  · rw [val64_add]; exact add_le_add hy2 hg2
  · have hz : val64 (yd + floor) ≤ |y + val64 floor| := by
      rw [val64_add]
      exact (add_le_add hy1 le_rfl).trans (le_abs_self _)
    have hp := CutBounds.upper_phi hz (safe_mono h (by omega))
    change _ ≤ val64 (15000 * _)
    rw [val64_mul_nat, Nat.cast_ofNat, mul_left_comm]
    exact mul_le_mul_of_nonneg_left hp (by norm_num)
  · intro m
    have hm : MREF0 ≤ mrefOfMid m ∧ mrefOfMid m ≤ MREF8 := by
      unfold mrefOfMid
      split_ifs <;> decide +kernel
    have hz := dist_box_min_le hy1 hy2 (le_refl (val64 (mrefOfMid m + offset)))
      (le_refl (val64 (mrefOfMid m + offset)))
    exact CutBounds.upper_phi hz (safe_mono h (by omega))

theorem rescale (bk shift : ℕ) (mass v : ℝ) :
    mass / Real.exp ((bk : ℝ) / 2000 - (shift : ℝ) / 2000) ^ 2 * v =
      Real.exp (-((bk : ℝ) / 1000)) * (mass * Real.exp ((shift : ℝ) / 1000) * v) := by
  rw [← Real.exp_nat_mul, div_eq_mul_inv, ← Real.exp_neg]
  rw [show -(((2 : ℕ) : ℝ) * ((bk : ℝ) / 2000 - (shift : ℝ) / 2000)) =
      -((bk : ℝ) / 1000) + (shift : ℝ) / 1000 by push_cast; ring, Real.exp_add]
  ring

private theorem cover (F : ℝ → ℝ≥0∞) (t R : ℝ) (x : ℕ → ℝ) (h0 : x 0 = 0) (n : ℕ) :
    (∫⁻ z in Ioo t R ∩ Ioo t (t + x n), F z ∂source) ≤
      ∑ i ∈ Finset.range n, ∫⁻ z in Ioo t R ∩ Ioo (t + x i) (t + x (i+1)), F z ∂source := by
  haveI : NoAtoms source := noAtoms_gaussianReal (μ := 0) (v := 25) (by norm_num)
  induction n with
  | zero => simp [h0]
  | succ n ih =>
    rw [Finset.sum_range_succ]
    refine le_trans ?_ (add_le_add ih le_rfl)
    have he : (Ioo t R ∩ Ioo t (t + x n) : Set ℝ) =ᵐ[source]
        (Ioo t R ∩ Ioc t (t + x n) : Set ℝ) := by
      filter_upwards [Ioo_ae_eq_Ioc (μ := source) (a := t) (b := t + x n)] with z hz
      exact congrArg (fun p => z ∈ Ioo t R ∧ p) hz
    rw [Measure.restrict_congr_set he]
    refine le_trans (lintegral_mono_set ?_) (lintegral_union_le _ _ _)
    intro z hz
    rcases le_or_gt z (t + x n) with hl | hr
    · exact Or.inl ⟨hz.1, hz.2.1, hl⟩
    · exact Or.inr ⟨hz.1, hr, hz.2.2⟩

private theorem ratio {T U t a b h : ℝ} {w : ℕ}
    (hT : 0 < T) (ht : t ∈ Icc T U) (ha : 0 ≤ a) (hab : a < b) (hh : 0 < h)
    (hw : ((Q ((T + a) / 5) - Q ((T + b) / 5)) / Q (T / 5)) *
      ((sourcePDF U / Q (U / 5)) / (sourcePDF T / Q (T / 5))) / h ≤ val64 w) :
    source.real (Ioo (t + a) (t + b)) / h ≤ source.real (Ioi t) * val64 w := by
  have hb := band6_source_ratio_le hT ht.1 ht.2 ha hab
  rw [source_interval (by linarith : T + a < T + b), source_Ioi U, source_Ioi T,
    mul_comm] at hb
  have hs : 0 < source.real (Ioi t) := by rw [source_Ioi]; exact Q_pos _
  have hd := (div_le_div_of_nonneg_right hb hh.le).trans hw
  rw [div_right_comm] at hd
  exact (div_le_iff₀' hs).mp hd

private theorem cost {u v E N K D h : ℝ} (hh : 0 < h) (hk : 0 < K)
    (hE : h * (u - v) ^ 2 ≤ E) (hN : K * |N| ≤ D * |u - v|) :
    N ^ 2 / E ≤ D ^ 2 / K ^ 2 / h := by
  by_cases hv : u = v
  · rw [hv, sub_self, abs_zero, mul_zero] at hN
    have hn : N = 0 := abs_eq_zero.mp (le_antisymm
      ((mul_le_mul_iff_right₀ hk).mp (hN.trans_eq (mul_zero K).symm)) (abs_nonneg _))
    rw [hn, zero_pow (by decide : 2 ≠ 0), zero_div]
    positivity
  have hpos : 0 < E := (mul_pos hh (sq_pos_of_ne_zero (sub_ne_zero.mpr hv))).trans_le hE
  have hs := pow_le_pow_left₀ (mul_nonneg hk.le (abs_nonneg _)) hN 2
  rw [mul_pow, mul_pow, sq_abs, sq_abs] at hs
  rw [div_div, div_le_div_iff₀ hpos (by positivity)]
  linarith only [mul_le_mul_of_nonneg_right hs hh.le, mul_le_mul_of_nonneg_left hE (sq_nonneg D)]

private theorem bin {f : Frame} {y g lo K u0 u1 : ℝ} {a b : ℕ} {blk : OuterBlock}
    (hf : f.Valid y g lo K) (hk : 0 < K)
    (ha : a ≤ f.yDn) (hb : f.yUp ≤ b) (hc : f.Check a b blk)
    {t R h : ℝ} {box : ℝ → ℝ → Prop} {E N : ℝ → ℝ → ℝ} {v : ℝ → ℝ}
    (hh : 0 < h)
    (hw : source.real (Ioo u0 u1) / h ≤ source.real (Ioi t) * val64 blk.wUp)
    (hbox : ∀ x ∈ Ioo t R, ∀ u, box x u →
      u ∈ Icc lo 55 ∧ v x ∈ Icc lo 55 ∧ N x u = Frozen.residual y g u - Frozen.residual y g (v x))
    (hs : ∀ x ∈ Ioo t R ∩ Ioo u0 u1, ∀ u, box x u →
      val64 blk.mLo ≤ (u + v x) / 2 ∧ (u + v x) / 2 ≤ val64 blk.mHi ∧
      |u - v x| / 2 ≤ val64 blk.rMax ∧ h * (u - v x) ^ 2 ≤ E x u) :
    coefficient (Ioo t R ∩ Ioo u0 u1) box E N ≤
      ENNReal.ofReal (source.real (Ioi t) / K ^ 2 * val64 (f.term blk)) := by
  let D := val64 (f.distance blk)
  let C := D ^ 2 / K ^ 2 / h
  have hd : 0 ≤ D := val64_nonneg _
  have hn : 0 ≤ C := by unfold C; positivity
  refine le_trans (b := ENNReal.ofReal C * source (Ioo t R ∩ Ioo u0 u1)) ?_ ?_
  · rw [← setLIntegral_const]
    unfold Frozen.coefficient
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem (measurableSet_Ioo.inter measurableSet_Ioo)] with x hx
    refine iSup_le fun ⟨u, hu⟩ => ENNReal.ofReal_le_ofReal ?_
    obtain ⟨hu', hv, he⟩ := hbox x hx.1 u hu
    obtain ⟨hm, hm', hr, he'⟩ := hs x hx u hu
    rw [he]
    exact cost hh hk he' (Frame.step hf ha hb hc hu' hv hm hm' hr)
  · refine (mul_le_mul_of_nonneg_left (measure_mono inter_subset_right) (zero_le _)).trans ?_
    rw [← ofReal_measureReal (μ := source) (s := Ioo u0 u1), ← ENNReal.ofReal_mul hn]
    apply ENNReal.ofReal_le_ofReal
    have hw' : val64 blk.wUp * D ^ 2 ≤ val64 (f.term blk) := by
      rw [sq]
      exact (mul_le_mul_of_nonneg_left (mul64Up_ge _ _) (val64_nonneg _)).trans (mul64Up_ge _ _)
    calc
      _ = source.real (Ioo u0 u1) / h * (D ^ 2 / K ^ 2) := by unfold C; ring
      _ ≤ source.real (Ioi t) * val64 blk.wUp * (D ^ 2 / K ^ 2) :=
        mul_le_mul_of_nonneg_right hw (by positivity)
      _ = source.real (Ioi t) / K ^ 2 * (val64 blk.wUp * D ^ 2) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hw' (div_nonneg measureReal_nonneg (sq_nonneg _))


def BinSpec (blk : OuterBlock) (T U t R : ℝ) (a b : ℝ)
    (box : ℝ → ℝ → Prop) (v : ℝ → ℝ) (E : ℝ → ℝ → ℝ) : Prop :=
  ∃ h : ℝ, 0 < h ∧
    (∀ x ∈ Ioo t R ∩ Ioo (t + a) (t + b), ∀ u, box x u →
      val64 blk.mLo ≤ (u + v x) / 2 ∧ (u + v x) / 2 ≤ val64 blk.mHi ∧
      |u - v x| / 2 ≤ val64 blk.rMax ∧ h * (u - v x) ^ 2 ≤ E x u) ∧
    ((Q ((T + a) / 5) - Q ((T + b) / 5)) / Q (T / 5)) *
      ((sourcePDF U / Q (U / 5)) / (sourcePDF T / Q (T / 5))) / h ≤ val64 blk.wUp

theorem Frame.integral {f : Frame} {y g lo K : ℝ} {a b : ℕ} {op : OuterPart}
    {t R T U : ℝ} {box : ℝ → ℝ → Prop} {E N : ℝ → ℝ → ℝ} {v : ℝ → ℝ}
    {n : ℕ} (x : ℕ → ℝ)
    (hf : f.Valid y g lo K) (hk : 0 < K)
    (ha : a ≤ f.yDn) (hb : f.yUp ≤ b) (hlen : op.blocks.length = n)
    (ht : t ∈ Icc T U) (hT : 0 < T) (h0 : x 0 = 0) (hR : R ≤ t + x n)
    (hinc : ∀ i, i < n → 0 ≤ x i ∧ x i < x (i+1))
    (hbox : ∀ z ∈ Ioo t R, ∀ u, box z u →
      u ∈ Icc lo 55 ∧ v z ∈ Icc lo 55 ∧ N z u = Frozen.residual y g u - Frozen.residual y g (v z))
    (hcheck : ∀ i : Fin n, f.Check a b (op.blocks.getD i.val ⟨0, 0, 0, 0⟩))
    (hs : ∀ i : Fin n, BinSpec (op.blocks.getD i.val ⟨0, 0, 0, 0⟩) T U t R
        (x i.val) (x (i.val + 1)) box v E) :
    coefficient (Ioo t R) box E N ≤
      ENNReal.ofReal (source.real (Ioi t) / K ^ 2 * val64 (f.total op.blocks)) := by
  let F (z : ℝ) := ⨆ u : {w // box z w}, ENNReal.ofReal ((N z u.val)^2 / E z u.val)
  let r := source.real (Ioi t) / K ^ 2
  have hr : 0 ≤ r := div_nonneg measureReal_nonneg (sq_nonneg _)
  have hc := cover F t R x h0 n
  rw [inter_eq_self_of_subset_left (Ioo_subset_Ioo le_rfl hR)] at hc
  refine hc.trans ?_
  rw [Frame.total, hlen]
  let terms (i : ℕ) := f.term (op.blocks.getD i ⟨0, 0, 0, 0⟩)
  have hval : val64 (∑ i ∈ Finset.range n, terms i) =
      ∑ i ∈ Finset.range n, val64 (terms i) := by
    unfold val64
    rw [Nat.cast_sum, Finset.sum_div]
  change _ ≤ ENNReal.ofReal (r * val64 (∑ i ∈ Finset.range n, terms i))
  rw [hval, Finset.mul_sum, ENNReal.ofReal_sum_of_nonneg
    (fun i _ => mul_nonneg hr (val64_nonneg (terms i)))]
  refine Finset.sum_le_sum fun i hi => ?_
  have hi' := Finset.mem_range.mp hi
  obtain ⟨hh, hpos, hbin, hw⟩ := hs ⟨i, hi'⟩
  have hxi := hinc i hi'
  exact bin hf hk ha hb (hcheck ⟨i, hi'⟩) hpos
    (ratio hT ht hxi.1 hxi.2 hpos hw) hbox hbin

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Exterior
