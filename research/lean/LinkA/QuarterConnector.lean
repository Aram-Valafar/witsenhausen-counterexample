import LinkA.StateLabels
import LinkA.Reflection
open MeasureTheory ProbabilityTheory Finset
namespace Witsenhausen

noncomputable def EnergyMesh.bin (E : EnergyMesh) (x : ℝ) : FaceBin :=
  if h : 0 ≤ x ∧ x ≤ 9/10 then (E.bracket x h.1 h.2).choose else ⟨0,0,0,le_rfl,⟨le_rfl,zero_le_one⟩⟩

noncomputable def EnergyMesh.left (E : EnergyMesh) (g : ℝ → ℝ) (c : ℝ) :=
  E.bin (faceEnergy (faceL g c) c)

noncomputable def EnergyMesh.right (E : EnergyMesh) (g : ℝ → ℝ) (c : ℝ) :=
  E.bin (faceEnergy (faceR g c) c)

theorem EnergyMesh.bin_contains (E : EnergyMesh) {x : ℝ} (hx : 0 ≤ x) (top : x ≤ 9/10) :
    (E.bin x).value = x ∧ (E.bin x).lo ∈ E.nodes ∧ (E.bin x).hi ∈ E.nodes ∧
      (∀ z ∈ E.nodes, ¬ ((E.bin x).lo < z ∧ z < (E.bin x).hi)) := by
  have S := (E.bracket x hx top).choose_spec
  simp only [EnergyMesh.bin,dif_pos (And.intro hx top)]
  exact ⟨S.1,S.2.1,S.2.2.1,S.2.2.2.1⟩

theorem physical_canonical_bins (E : EnergyMesh) {p s : SourceIndex → ℝ}
    (hp : ∀ i, 0 < p i) (C : Allocation p s) {i : SourceIndex} (ai : C.active i = true) :
    let c := C.center i
    let g := post p s
    (E.left g c).value = faceEnergy (faceL g c) c ∧
      (E.right g c).value = faceEnergy (faceR g c) c := by
  let g := post p s
  let c := C.center i
  have G : Measurable g := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  let B := ∑ j, |s j|
  have bounds j : |s j| ≤ B := single_le_sum (fun k _ ↦ abs_nonneg (s k)) (mem_univ j)
  have total := (physical_face_moments G c (B+|c|)
    (fun z ↦ (abs_sub _ _).trans (add_le_add_right (post_hull hp B bounds _) _))).1
  have low := (of_decide_eq_true ai : risk g (s i) ≤ 9/10 ∧ _).1
  have cap : risk g c ≤ 9/10 := (C.selected i low).2.trans low
  have L : 0 ≤ faceEnergy (faceL g c) c := integral_nonneg (fun _ ↦ sq_nonneg _)
  have R : 0 ≤ faceEnergy (faceR g c) c := integral_nonneg (fun _ ↦ sq_nonneg _)
  exact ⟨(E.bin_contains L (by linarith only [total,cap,R])).1,
    (E.bin_contains R (by linarith only [total,cap,L])).1⟩

theorem face_mirror {g : ℝ → ℝ} (hg : Measurable g) (c : ℝ) :
    faceEnergy (faceL (reflectedReceiver g) c) c = faceEnergy (faceR g (-c)) (-c) ∧
    faceEnergy (faceR (reflectedReceiver g) c) c = faceEnergy (faceL g (-c)) (-c) := by
  constructor
  · have r := normal_reflection (f := fun z ↦ (faceR g (-c) (-c+z))^2) (by dsimp [faceR]; fun_prop)
    convert r using 1
    unfold faceEnergy
    congr 1
    funext z
    dsimp [reflectedReceiver,faceR,faceL]
    simp only [neg_add_rev,sub_neg_eq_add]
    ring_nf
  · have r := normal_reflection (f := fun z ↦ (faceL g (-c) (-c+z))^2) (by dsimp [faceL]; fun_prop)
    convert r using 1
    unfold faceEnergy
    congr 1
    funext z
    dsimp [reflectedReceiver,faceR,faceL]
    rw [show -(c+z)= -c+-z by ring,show -g (-c+-z)-c= -c-g (-c+-z) by ring]

theorem bin_mirror (E : EnergyMesh) {g : ℝ → ℝ} (hg : Measurable g) (c : ℝ) :
    E.left (reflectedReceiver g) c = E.right g (-c) ∧
    E.right (reflectedReceiver g) c = E.left g (-c) := by
  exact ⟨congrArg E.bin (face_mirror hg c).1,congrArg E.bin (face_mirror hg c).2⟩

noncomputable def LowerQuarter (T₀ T₁ : QuarterTable) (u : ℝ) := if u < 1/4 then T₀ else T₁

/-- Physical applicability remains explicit. Only the two quarters actually
replayed are requested. Bins are canonically computed from each physical
face energy, with a common choice for original and reflected policies. -/
def LowerQuarterEligibility (p : SourceIndex → ℝ) (E : EnergyMesh)
    (T₀ T₁ : QuarterTable) : Prop :=
  ∀ s, IsFiniteOptimum p s → posteriorCost p gridPoint s < 17/100*(∑ j, p j) →
    ∀ C : Allocation p s, ∀ u ∈ Set.Ioo (0:ℝ) (1/2), u ≠ 1/4 →
    ∀ᵐ v ∂volume.restrict (Set.Icc (0:ℝ) 1),
      Nonempty (LabelPrices C (E.left (post p s)) (E.right (post p s)) (LowerQuarter T₀ T₁ u) u v)

/-- The two-quarter connector. The scalar arithmetic and the remaining
physical row-price obligation are explicitly separate hypotheses. -/
theorem two_quarter_connector {w : ℤ → ℝ} {D : ℝ} {W : ℕ → ℕ}
    (E : EnergyMesh) (T₀ T₁ : QuarterTable)
    (num₀ : NumericRows T₀ W) (num₁ : NumericRows T₁ W)
    (win₀ : CoversOffsets T₀) (win₁ : CoversOffsets T₁)
    (sym : ∀ i : SourceIndex, w (flipIndex i).val = w i.val)
    (pos : ∀ i ∈ sourceIndices, 0 < w i) (hD : 0 ≤ D)
    (mass : ∀ j ∈ sourceIndices, w j ≤ D*(1/8)*gaussianPDFReal 0 (2499/100) (j/8))
    (cap : let q := Real.exp (-Real.pi*(2*Real.pi*(2499/250000)/(1/8)^2))
           D*(1+2*q/(1-q^3)) ≤ 1)
    (massSum : ∑ i : SourceIndex, w i.val ≤ 1)
    (highCost : (((transferred T₀.ceiling+transferred T₁.ceiling)/2:ℚ):ℝ)
      ≤ 17/100*(∑ i : SourceIndex, w i.val))
    (wordMass : ∑ i ∈ atoms, W i = 999902276)
    (floorMass : ∀ i ∈ atoms, (W i:ℝ) ≤ 10^9*w (indexOf i).val)
    (eligibility : LowerQuarterEligibility (fun i ↦ w i.val) E T₀ T₁) :
    GaussianConnectorConclusion T₀.ceiling T₁.ceiling := by
  let p := fun i : SourceIndex ↦ w i.val
  have hp (i : SourceIndex) : 0 < p i := pos _ i.property
  let atomAt := fun {s : SourceIndex → ℝ} (C : Allocation p s) ↦
    C.atom (E.left (post p s)) (E.right (post p s))
  have half {s} (opt : IsFiniteOptimum p s)
      (cost : posteriorCost p gridPoint s < 17/100*(∑ i, p i)) (C : Allocation p s) {u : ℝ}
      (hu : u ∈ Set.Ioo (0:ℝ) (1/2)) (hq : u ≠ 1/4) :
      ∀ᵐ v ∂volume.restrict (Set.Icc (0:ℝ) 1),
        (if u < 1/4 then beforePenalty T₀.ceiling else beforePenalty T₁.ceiling) ≤
          drawSum p (fun i ↦ atomAt C (atomNumber i)) u v := by
    filter_upwards [eligibility s opt cost C u hu hq,ae_restrict_mem measurableSet_Icc] with v h hv
    let T := LowerQuarter T₀ T₁ u
    have win : CoversOffsets T := by dsimp [T,LowerQuarter]; split <;> assumption
    have num : NumericRows T W := by dsimp [T,LowerQuarter]; split <;> assumption
    have price := lower_from_draw (actual_draw C hp win hv h.some) (C.ordered hp opt _ _)
      num wordMass (fun k _ ↦ (hp (indexOf k)).le) floorMass
    rw [atom_sum] at price
    simp only [indexOf_number] at price
    change beforePenalty T.ceiling ≤ drawSum p (fun i ↦ atomAt C (atomNumber i)) u v at price
    split_ifs with lt
    · simpa only [T,LowerQuarter,if_pos lt] using price
    · simpa only [T,LowerQuarter,if_neg lt] using price
  apply reduce_to_finite_optimum _ _ pos hD mass cap
  intro s opt
  by_cases cheap : posteriorCost p gridPoint s < 17/100*(∑ i, p i)
  swap
  · exact highCost.trans (le_of_not_gt cheap)
  obtain ⟨C⟩ := allocation_exists (s := s) hp
  let a := fun i ↦ atomAt C (atomNumber i)
  have hg : Measurable (post p s) := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  have gp : post p (reflectedSignals s) = reflectedReceiver (post p s) := funext (posterior_reflection sym s)
  have lr := bin_mirror E hg
  have eq (i) : atomAt (C.mirrored hp sym) (atomNumber i) = (a (flipIndex i)).mirror := by
    dsimp only [atomAt,a]
    rw [gp,show E.left (reflectedReceiver (post p s)) = (fun c ↦ E.right (post p s) (-c))
      from funext (fun c ↦ (lr c).1),
      show E.right (reflectedReceiver (post p s)) = (fun c ↦ E.left (post p s) (-c))
      from funext (fun c ↦ (lr c).2)]
    exact mirrored_atom hp sym C _ _ _
  have M := two_quarter_average (w := p) (a := a) sym (fun i ↦ (hp i).le) massSum
    (beforePenalty T₀.ceiling) (beforePenalty T₁.ceiling) (fun _ hu hq ↦ half opt cheap C hu hq)
    (fun u hu hq ↦ by
      have cheap' : posteriorCost p gridPoint (reflectedSignals s) < 17/100*(∑ i, p i) := by
        rw [posteriorCost_reflection hp sym]; exact cheap
      simpa only [eq] using half (reflected_optimum hp sym opt) cheap' (C.mirrored hp sym) hu hq)
  have endp := (blended_cost (s := s) hp)
  simp only [a,atomAt,Allocation.atom,indexOf_number] at M
  rw [←endp]
  apply le_trans _ M
  simp [transferred,beforePenalty]
  ring_nf
  exact le_rfl

theorem released_high_cost :
    ((transferred 700127173+transferred 700124347)/2:ℚ) <
      17/100*(999902431529/10^12) := by norm_num [transferred]

end Witsenhausen
