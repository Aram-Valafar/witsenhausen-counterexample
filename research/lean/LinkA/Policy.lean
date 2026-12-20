import LinkA.Averaging
import LinkA.PhysicalCover
import LinkA.Stein

open MeasureTheory ProbabilityTheory Finset
open scoped BigOperators
namespace Witsenhausen

/-- A table for one phase. The state at each position is free when invoking
the Bellman certificate; its two neighboring states determine the gap. -/
structure QuarterTable where
  lo : ℕ → ℕ → ℕ
  hi : ℕ → ℕ → ℕ
  saving : ℕ → ℕ → ℕ → ℕ
  word : ℕ → ℕ → ℕ → ℕ
  separation : ℕ → ℕ → ℕ
  ceiling : ℕ

/-- Only arithmetic on the table entries is requested here. The outer
quantifier restricts a multistate certificate to one label at each tick. -/
structure NumericRows (T : QuarterTable) (W : ℕ → ℕ) where
  nonnegativeCost : ∀ c k i, T.saving c k i ≤ 56221
  gainCeil : ∀ c k i, W i*T.saving c k i ≤ 65536*T.word c k i
  replay : ∀ ξ : ℕ → ℕ, ReplayBound (fun c ↦ Icc (T.lo c (ξ c)) (T.hi c (ξ c)))
    (fun c d ↦ T.separation (ξ c) (ξ d)) (fun c ↦ T.word c (ξ c)) T.ceiling

def kept (S : Finset ℕ) (a : ℕ → PhaseAtom) := S.filter (fun i ↦ (a i).keep = true)

/-- Position encoding used by the released 14,336-tick search. -/
noncomputable def tick (a : PhaseAtom) (v : ℝ) : ℕ :=
  (⌊256*a.c+v⌋+7168).toNat

/-- Local semantic interface, stated separately from numeric table facts.
Each margin in physical units concerns two actual source-bearing centers.
No prefix, path, total gain or policy cost bound occurs here. -/
structure DrawMatch (T : QuarterTable) (S : Finset ℕ) (a : ℕ → PhaseAtom) (u v : ℝ) where
  state : ℕ → ℕ
  inMesh : ∀ i ∈ kept S a, 0 ≤ ⌊256*(a i).c+v⌋+7168
  window : ∀ i ∈ kept S a, let c := tick (a i) v
    i ∈ Icc (T.lo c (state c)) (T.hi c (state c))
  gap : ∀ i ∈ kept S a, ∀ j ∈ kept S a, tick (a i) v < tick (a j) v →
    let k := T.separation (state (tick (a i) v)) (state (tick (a j) v))
    256*(a i).c+(k:ℝ) ≤ 256*(a j).c
  localPrice : ∀ i ∈ S,
    let c := tick (a i) v
    let m := if i ∈ kept S a then T.saving c (state c) i else 0
    (160:ℝ)/10^7*(56221-(m:ℝ)) ≤ (a i).move v+((a i).r+(a i).adjust u)

noncomputable def beforePenalty (G : ℕ) : ℝ :=
  160/(10:ℝ)^16*(56221*999902276-65536*(G:ℝ))

theorem lower_from_draw {T S a u v W} {w : ℕ → ℝ} (h : DrawMatch T S a u v)
    (ordered : MonotoneOn (fun i ↦ (a i).c) (↑(kept S a)))
    (num : NumericRows T W) (total : ∑ i ∈ S, W i = 999902276)
    (pos : ∀ i ∈ S, 0 ≤ w i) (floors : ∀ i ∈ S, (W i:ℝ) ≤ 10^9*w i) :
    beforePenalty T.ceiling ≤ ∑ i ∈ S, w i*((a i).move v+((a i).r+(a i).adjust u)) := by
  classical
  let g := fun i ↦ tick (a i) v
  let ξ := h.state
  let R := kept S a
  have mono : MonotoneOn g (↑R) := by
    intro i hi j hj ij
    exact Int.toNat_le_toNat (add_le_add_right (Int.floor_mono
      (add_le_add_right (mul_le_mul_of_nonneg_left (ordered hi hj ij) (by norm_num : 0 ≤ (256:ℝ))) _)) _)
  have sep : ∀ c ∈ R.image g, ∀ d ∈ R.image g, c < d →
      (∀ b ∈ R.image g, ¬(c < b ∧ b < d)) → c+T.separation (ξ c) (ξ d) ≤ d := by
    intro c hc d hd cd _
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hc
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hd
    let k := T.separation (ξ (g i)) (ξ (g j))
    have sep' : 256*(a i).c+(k:ℝ) ≤ 256*(a j).c := h.gap i hi j hj cd
    have hs := shared_tick_separation (v := v) (k := (k:ℤ)) (by exact_mod_cast sep')
    change tick (a i) v+k ≤ tick (a j) v
    zify
    simp only [tick,Int.toNat_of_nonneg (h.inMesh i hi),Int.toNat_of_nonneg (h.inMesh j hj)]
    omega
  have prices (i) (hi : i ∈ S) : (160:ℝ)/10^16*(56221*(W i:ℝ)-
      65536*(if i ∈ R then (T.word (g i) (ξ (g i)) i:ℝ) else 0)) ≤
      w i*((a i).move v+((a i).r+(a i).adjust u)) := by
    have cell := h.localPrice i hi
    by_cases mem : i ∈ R
    · simp only [if_pos mem]
      simp only [show i ∈ kept S a from mem,if_true] at cell
      exact weighted_cell (floors i hi) (pos i hi) (num.nonnegativeCost _ _ _) cell (num.gainCeil _ _ _)
    · simp only [if_neg mem]
      simp only [show ¬i ∈ kept S a from mem,if_false,Nat.cast_zero] at cell
      simpa using (weighted_cell (m := 0) (n := 0) (floors i hi) (pos i hi)
        (by decide) (by simpa using cell) (by simp))
  have B := fixed_draw_lower (fun _ hi ↦ (mem_filter.mp hi).1 : R ⊆ S) mono
    h.window sep (num.replay ξ) prices
  simpa only [beforePenalty,←Nat.cast_sum,total,Nat.cast_ofNat] using B

noncomputable def quarterGain (A B : ℕ) (u : ℝ) := if u < 1/4 ∨ 3/4 < u then A else B

theorem lower_from_local_cells {A B : ℕ} {S a W} {w : ℕ → ℝ} (T : ℝ → QuarterTable)
    (ordered : MonotoneOn (fun i ↦ (a i).c) (↑(kept S a)))
    (num : ∀ u, NumericRows (T u) W) (ceilings : ∀ u, (T u).ceiling = quarterGain A B u)
    (pos : ∀ i ∈ S, 0 ≤ w i) (mass : ∑ i ∈ S, w i ≤ 1)
    (wordMass : ∑ i ∈ S, W i = 999902276) (floors : ∀ i ∈ S, (W i:ℝ) ≤ 10^9*w i)
    (applies : ∀ u ∈ Set.Ioo (0:ℝ) 1, u ≠ 1/4 → u ≠ 1/2 → u ≠ 3/4 →
      ∀ᵐ v ∂volume.restrict (Set.Icc (0:ℝ) 1), Nonempty (DrawMatch (T u) S a u v)) :
    (((transferred A+transferred B)/2:ℚ):ℝ) ≤
      ∑ i ∈ S, w i*(((a i).s-(a i).x)^2/25+(a i).r) := by
  have phase := average_atoms S a w pos mass (beforePenalty A) (beforePenalty B) (by
    intro u hu h₁ h₂ h₃
    filter_upwards [applies u hu h₁ h₂ h₃] with v hv
    obtain ⟨m⟩ := hv
    have H := lower_from_draw m ordered (num u) wordMass pos floors
    rw [ceilings,quarterGain] at H
    split_ifs at H ⊢ <;> exact H)
  convert phase using 1
  simp [transferred,beforePenalty]
  ring

end Witsenhausen
