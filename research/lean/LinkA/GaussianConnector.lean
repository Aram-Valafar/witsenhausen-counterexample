import LinkA.Policy
import LinkA.Pairs

open MeasureTheory ProbabilityTheory Finset
open scoped BigOperators
namespace Witsenhausen

def atomNumber (i : SourceIndex) := (i.val+156).toNat
def atoms : Finset ℕ := univ.image atomNumber

theorem atomNumber_injective : Function.Injective atomNumber := by
  intro i j h
  have hi := (mem_Icc.mp i.property).1
  have hj := (mem_Icc.mp j.property).1
  change (i.val+156).toNat = (j.val+156).toNat at h
  exact Subtype.ext (by omega)

noncomputable def indexOf := Function.invFun atomNumber
@[simp] theorem indexOf_number (i : SourceIndex) : indexOf (atomNumber i) = i :=
  Function.leftInverse_invFun atomNumber_injective i

theorem atom_sum (f : ℕ → ℝ) :
    ∑ i ∈ atoms, f i = ∑ i : SourceIndex, f (atomNumber i) :=
  sum_image (fun _ _ _ _ h ↦ atomNumber_injective h)

noncomputable def blended (p s : SourceIndex → ℝ) (i : SourceIndex) : ℝ :=
  (1-1/2000)*risk (post p s) (s i) +
  1/2000*∫ z, deriv (post p s) (s i+z) ∂gaussianReal 0 1

theorem blended_cost {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i) :
    ∑ i, p i*((s i-gridPoint i)^2/25+blended p s i) = posteriorCost p gridPoint s := by
  let r := fun i ↦ risk (post p s) (s i)
  let b := fun i ↦ ∫ z, deriv (post p s) (s i+z) ∂gaussianReal 0 1
  have H : ∑ i, p i*r i = ∑ i, p i*b i := posterior_reweight hp
  have eq i : p i*((s i-gridPoint i)^2/25+blended p s i) =
      p i*((s i-gridPoint i)^2/25+r i)+(1/2000)*(p i*b i)-(1/2000)*(p i*r i) := by
    dsimp only [blended,r,b]
    ring
  simp_rw [eq,sum_sub_distrib,sum_add_distrib,←mul_sum,H,add_sub_cancel_right]
  rfl

/-- A physical allocation, fixed before any phase. The center for a low-risk
atom is the first greedy ball containing its action. -/
structure Allocation (p s : SourceIndex → ℝ) where
  center : SourceIndex → ℝ
  centers : List ℝ
  greedy : Greedy (risk (post p s)) (5/2) {x | risk (post p s) x ≤ 9/10} centers
  selected : ∀ i, risk (post p s) (s i) ≤ 9/10 →
    Assigned (5/2) (s i) centers (center i) ∧ risk (post p s) (center i) ≤ risk (post p s) (s i)

theorem allocation_exists {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i)
     : Nonempty (Allocation p s) := by
  classical
  obtain ⟨cs,G⟩ := greedy_exists (r := risk (post p s)) (compact_low_risk hp s)
    (continuous_posterior_risk hp) (by norm_num : (0:ℝ)<5/2)
  have assign (i) (h : risk (post p s) (s i) ≤ 9/10) := greedy_assigns G (s i) h
  let c := fun i ↦ if h : risk (post p s) (s i) ≤ 9/10 then (assign i h).choose else s i
  refine ⟨⟨c,cs,G,?_⟩⟩
  intro i hi
  simpa only [c,dif_pos hi] using (assign i hi).choose_spec

noncomputable def Allocation.active {p s} (C : Allocation p s) (i : SourceIndex) : Bool :=
  decide (risk (post p s) (s i) ≤ 9/10 ∧ |gridPoint i-C.center i| < 15/2)

noncomputable def Allocation.atom {p s} (C : Allocation p s) (l r : ℝ → FaceBin)
    (k : ℕ) : PhaseAtom :=
  let i := indexOf k
  ⟨gridPoint i,s i,C.center i,blended p s i,C.active i,l (C.center i),r (C.center i)⟩

theorem Allocation.ordered {p s} (C : Allocation p s) (hp : ∀ i, 0 < p i)
    (opt : IsFiniteOptimum p s) (l r : ℝ → FaceBin) :
    MonotoneOn (fun i ↦ ((C.atom l r) i).c) (↑(kept atoms (C.atom l r))) := by
  intro k hk m hm hkm
  obtain ⟨hk,ok⟩ := mem_filter.mp hk
  obtain ⟨hm,om⟩ := mem_filter.mp hm
  obtain ⟨i,_,rfl⟩ := mem_image.mp hk
  obtain ⟨j,_,rfl⟩ := mem_image.mp hm
  simp only [Allocation.atom,indexOf_number] at ok om ⊢
  have ai := (of_decide_eq_true ok : risk (post p s) (s i) ≤ 9/10 ∧ _)
  have aj := (of_decide_eq_true om : risk (post p s) (s j) ≤ 9/10 ∧ _)
  apply assignments_ordered _ (C.selected i ai.1).1 (C.selected j aj.1).1
  by_cases eq : i = j
  · simp [eq]
  apply optimum_ordered hp opt
  have hi := (mem_Icc.mp i.property).1
  have hj := (mem_Icc.mp j.property).1
  change (i.val+156).toNat ≤ (j.val+156).toNat at hkm
  have ne : i.val ≠ j.val := fun h ↦ eq (Subtype.ext h)
  have lt : i.val < j.val := by omega
  exact div_lt_div_of_pos_right (by exact_mod_cast lt) (by norm_num : (0:ℝ)<8)

/-- Open analytic interface to the *primitive* archived cell data. Its only
outputs are pointwise bin selections and single-atom / two-center inequalities.
It is never presented as a scalar certificate or a Lean axiom. -/
def PhysicalCellApplicability (p : SourceIndex → ℝ) (T : ℝ → QuarterTable) : Prop :=
  ∀ s, IsFiniteOptimum p s →
    ∃ (C : Allocation p s) (l r : ℝ → FaceBin),
      (∀ i, C.active i = true →
        (l (C.center i)).value = faceEnergy (faceL (post p s) (C.center i)) (C.center i) ∧
        (r (C.center i)).value = faceEnergy (faceR (post p s) (C.center i)) (C.center i)) ∧
      (∀ u ∈ Set.Ioo (0:ℝ) 1, u ≠ 1/4 → u ≠ 1/2 → u ≠ 3/4 →
        ∀ᵐ v ∂volume.restrict (Set.Icc (0:ℝ) 1), Nonempty (DrawMatch (T u) atoms (C.atom l r) u v))

/-- Gaussian conclusion from source bounds, integer table bounds, and the
separately named physical applicability obligation. The proof constructs
the path and performs the phase averaging. -/
theorem gaussian_from_local_prices {w : ℤ → ℝ} {D : ℝ} {W : ℕ → ℕ} (A B : ℕ)
    (T : ℝ → QuarterTable) (num : ∀ u, NumericRows (T u) W)
    (ceilings : ∀ u, (T u).ceiling = quarterGain A B u)
    (pos : ∀ i ∈ sourceIndices, 0 < w i) (hD : 0 ≤ D)
    (mass : ∀ j ∈ sourceIndices, w j ≤ D*(1/8)*gaussianPDFReal 0 (2499/100) (j/8))
    (cap : let q := Real.exp (-Real.pi*(2*Real.pi*(2499/250000)/(1/8)^2))
           D*(1+2*q/(1-q^3)) ≤ 1)
    (massSum : ∑ i : SourceIndex, w i.val ≤ 1)
    (wordMass : ∑ i ∈ atoms, W i = 999902276)
    (floorMass : ∀ i ∈ atoms, (W i:ℝ) ≤ 10^9*w (indexOf i).val)
    (cellSemantics : PhysicalCellApplicability (fun i ↦ w i.val) T) :
    GaussianConnectorConclusion A B := by
  let p := fun i : SourceIndex ↦ w i.val
  have hp i : 0 < p i := pos _ i.property
  apply reduce_to_finite_optimum A B pos hD mass cap
  intro s opt
  obtain ⟨C,l,r,_,matchCells⟩ := cellSemantics s opt
  let wn := fun k ↦ p (indexOf k)
  have P : ∀ i ∈ atoms, 0 ≤ wn i := fun i _ ↦ (hp (indexOf i)).le
  have total : ∑ i ∈ atoms, wn i ≤ 1 := by simpa [atom_sum,wn,p] using massSum
  have H := lower_from_local_cells (a := C.atom l r) T (C.ordered hp opt l r)
    num ceilings P total wordMass floorMass matchCells
  rw [atom_sum] at H
  apply le_trans _ (blended_cost (s := s) hp).le
  simpa only [Allocation.atom,indexOf_number,wn] using H

end Witsenhausen
