import LinkA.Eligibility

open MeasureTheory ProbabilityTheory Finset
namespace Witsenhausen

/-- Numeric window check on two integer coordinates, independent of any policy. -/
def CoversOffsets (T : QuarterTable) : Prop :=
  ∀ (y : ℤ) (i : SourceIndex) (k : ℕ), -7168 ≤ y → y < 7168 →
    -1920 ≤ y-32*i.val → y-32*i.val ≤ 1920 →
    atomNumber i ∈ Icc (T.lo (y+7168).toNat k) (T.hi (y+7168).toNat k)

/-- These are the two analytical debts for an actual choice of row labels:
a retained atom's local price and exclusions below the directed separation.
A single label is chosen for every atom using the same center. -/
structure LabelPrices {p s : SourceIndex → ℝ} (C : Allocation p s)
    (l r : ℝ → FaceBin) (T : QuarterTable) (u v : ℝ) where
  label : ℕ → ℕ
  single : ∀ i : SourceIndex, C.active i = true →
    let a := C.atom l r (atomNumber i)
    let k := tick a v
    (160:ℝ)/10^7*(56221-(T.saving k (label k) (atomNumber i):ℝ)) ≤ a.move v+(a.r+a.adjust u)
  excluded : ∀ i j : SourceIndex, C.active i = true → C.active j = true →
    let a := tick (C.atom l r (atomNumber i)) v
    let b := tick (C.atom l r (atomNumber j)) v
    a < b → ∀ q : ℤ, q < T.separation (label a) (label b) →
      ¬ ((q:ℝ) ≤ 256*(C.center j-C.center i) ∧ 256*(C.center j-C.center i) < q+1)

noncomputable def actual_draw {p s : SourceIndex → ℝ} (C : Allocation p s) (hp : ∀ i, 0 < p i)
    {l r T u v} (W : CoversOffsets T) (hv : v ∈ Set.Icc (0:ℝ) 1)
    (H : LabelPrices C l r T u v) : DrawMatch T atoms (C.atom l r) u v := by
  classical
  have unpack {k} (hk : k ∈ kept atoms (C.atom l r)) :
      ∃ i : SourceIndex, atomNumber i = k ∧ C.active i = true := by
    obtain ⟨inS,active⟩ := mem_filter.mp hk
    obtain ⟨i,_,rfl⟩ := mem_image.mp inS
    exact ⟨i,rfl,by simpa only [Allocation.atom,indexOf_number] using active⟩
  refine ⟨H.label,?_,?_,?_,?_⟩
  · intro k hk
    obtain ⟨i,rfl,active⟩ := unpack hk
    have h := (retained_offset C i active v hv).1
    simp only [Allocation.atom,indexOf_number]
    omega
  · intro k hk
    obtain ⟨i,rfl,active⟩ := unpack hk
    obtain ⟨a,b,c,d⟩ := retained_offset C i active v hv
    simpa only [tick,Allocation.atom,indexOf_number] using W _ i _ a b c d
  · intro k hk k' hk' lt
    obtain ⟨i,rfl,active⟩ := unpack hk
    obtain ⟨j,rfl,active'⟩ := unpack hk'
    let gap := 256*(C.center j-C.center i)
    let n := T.separation (H.label (tick (C.atom l r (atomNumber i)) v))
      (H.label (tick (C.atom l r (atomNumber j)) v))
    have ok : (n:ℤ) ≤ ⌊gap⌋ := by
      by_contra! bad
      exact H.excluded i j active active' lt ⌊gap⌋ bad ⟨Int.floor_le _,Int.lt_floor_add_one _⟩
    have h : (n:ℝ) ≤ gap := (by exact_mod_cast ok : (n:ℝ) ≤ (⌊gap⌋:ℝ)).trans (Int.floor_le _)
    change 256*((C.atom l r (atomNumber i)).c)+(n:ℝ) ≤ 256*((C.atom l r (atomNumber j)).c)
    simp only [Allocation.atom,indexOf_number]
    dsimp only [gap] at h
    linarith
  · intro k hk
    obtain ⟨i,_,rfl⟩ := mem_image.mp hk
    have active : atomNumber i ∈ kept atoms (C.atom l r) ↔ C.active i = true := by
      simp [kept,atoms,Allocation.atom]
    by_cases K : C.active i = true
    · simp only [if_pos (active.mpr K)]
      exact H.single i K
    · simp only [if_neg (fun h ↦ K (active.mp h)),Nat.cast_zero,sub_zero]
      exact discarded_price C hp l r i (by simpa using K) u v

/-- Conditional master theorem. Numeric inputs are separate from the one
remaining proof that the released lower-price rows apply to the physical
faces. It is enough to produce local witnesses for the greedy allocation
that Lean constructs; no hypothesis about paths or total policy costs. -/
theorem gaussian_connector {w : ℤ → ℝ} {D : ℝ} {W : ℕ → ℕ} (A B : ℕ)
    (T : ℝ → QuarterTable) (num : ∀ u, NumericRows (T u) W)
    (window : ∀ u, CoversOffsets (T u))
    (ceilings : ∀ u, (T u).ceiling = quarterGain A B u)
    (pos : ∀ i ∈ sourceIndices, 0 < w i) (hD : 0 ≤ D)
    (mass : ∀ j ∈ sourceIndices, w j ≤ D*(1/8)*gaussianPDFReal 0 (2499/100) (j/8))
    (cap : let q := Real.exp (-Real.pi*(2*Real.pi*(2499/250000)/(1/8)^2))
           D*(1+2*q/(1-q^3)) ≤ 1)
    (massSum : ∑ i : SourceIndex, w i.val ≤ 1)
    (wordMass : ∑ i ∈ atoms, W i = 999902276)
    (floorMass : ∀ i ∈ atoms, (W i:ℝ) ≤ 10^9*w (indexOf i).val)
    (eligibility : let p := fun i : SourceIndex ↦ w i.val;
      ∀ s, IsFiniteOptimum p s → ∀ C : Allocation p s,
        ∃ l r : ℝ → FaceBin,
          (∀ i, C.active i = true →
            (l (C.center i)).value = faceEnergy (faceL (post p s) (C.center i)) (C.center i) ∧
            (r (C.center i)).value = faceEnergy (faceR (post p s) (C.center i)) (C.center i)) ∧
          (∀ u ∈ Set.Ioo (0:ℝ) 1, u ≠ 1/4 → u ≠ 1/2 → u ≠ 3/4 →
            ∀ᵐ v ∂volume.restrict (Set.Icc (0:ℝ) 1), Nonempty (LabelPrices C l r (T u) u v))) :
    GaussianConnectorConclusion A B := by
  apply gaussian_from_local_prices A B T num ceilings pos hD mass cap massSum wordMass floorMass
  intro s opt
  have hp (i : SourceIndex) : 0 < w i.val := pos _ i.property
  obtain ⟨C⟩ := allocation_exists (s := s) hp
  obtain ⟨l,r,faces,prices⟩ := eligibility s opt C
  refine ⟨C,l,r,faces,?_⟩
  intro u hu h₁ h₂ h₃
  filter_upwards [prices u hu h₁ h₂ h₃,ae_restrict_mem measurableSet_Icc] with v hv hv'
  exact ⟨actual_draw C hp (window u) hv' hv.some⟩

end Witsenhausen
