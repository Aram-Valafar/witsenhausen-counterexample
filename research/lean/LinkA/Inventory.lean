import LinkA.LocalPrices
open MeasureTheory ProbabilityTheory Finset
namespace Witsenhausen

/-- Distinct energy nodes. At the last node the released mesh uses a terminal
bin with equal endpoints. Interior ties select the node as the lower endpoint. -/
structure EnergyMesh where
  nodes : Finset ℝ
  zero : 0 ∈ nodes
  last : (9/10:ℝ) ∈ nodes

theorem EnergyMesh.bracket (E : EnergyMesh) (x : ℝ) (hx : 0 ≤ x) (hx' : x ≤ 9/10) :
    ∃ b : FaceBin, b.value = x ∧ b.lo ∈ E.nodes ∧ b.hi ∈ E.nodes ∧
      (∀ z ∈ E.nodes, ¬(b.lo < z ∧ z < b.hi)) ∧
      (x < 9/10 → b.lo ≤ x ∧ x < b.hi) := by
  classical
  by_cases top : x = 9/10
  · exact ⟨⟨x,x,0,le_rfl,⟨le_rfl,zero_le_one⟩⟩,by simp [FaceBin.value],
      top ▸ E.last,top ▸ E.last,fun z _ h ↦ lt_asymm h.1 h.2,by simp [top]⟩
  have ht := lt_of_le_of_ne hx' top
  let A := E.nodes.filter (· ≤ x)
  let B := E.nodes.filter (x < ·)
  have ha : A.Nonempty := ⟨0,mem_filter.mpr ⟨E.zero,hx⟩⟩
  have hb : B.Nonempty := ⟨9/10,mem_filter.mpr ⟨E.last,ht⟩⟩
  let a := A.max' ha
  let b := B.min' hb
  obtain ⟨an,ax⟩ := mem_filter.mp (show a ∈ A from max'_mem _ _)
  obtain ⟨bn,xb⟩ := mem_filter.mp (show b ∈ B from min'_mem _ _)
  have d := sub_pos.mpr (lt_of_le_of_lt ax xb)
  let θ := (x-a)/(b-a)
  have bounds : θ ∈ Set.Icc (0:ℝ) 1 :=
    ⟨div_nonneg (sub_nonneg.mpr ax) d.le,(div_le_one d).mpr (by linarith)⟩
  refine ⟨⟨a,b,θ,by linarith,bounds⟩,?_,an,bn,?_,fun _ ↦ ⟨ax,xb⟩⟩
  · dsimp [FaceBin.value,θ]
    rw [div_mul_cancel₀ _ d.ne']
    ring
  · intro z hz gap
    by_cases h : z ≤ x
    · exact gap.1.not_ge (le_max' _ _ (show z ∈ A from mem_filter.mpr ⟨hz,h⟩))
    · exact gap.2.not_ge (min'_le _ _ (show z ∈ B from mem_filter.mpr ⟨hz,lt_of_not_ge h⟩))

/-- Exact physical energies are nonnegative and compatible with the mesh.
This holds at every retained center before rounding, independently of the
eventual choice of curvature tags and signed moment labels. -/
theorem physical_bins {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i) (C : Allocation p s)
    (E : EnergyMesh) :
    ∃ l r : ℝ → FaceBin, ∀ i, C.active i = true →
      let c := C.center i
      (l c).value = faceEnergy (faceL (post p s) c) c ∧
      (r c).value = faceEnergy (faceR (post p s) c) c ∧
      (l c).lo ∈ E.nodes ∧ (l c).hi ∈ E.nodes ∧ (r c).lo ∈ E.nodes ∧ (r c).hi ∈ E.nodes := by
  classical
  let g := post p s
  let L := fun c ↦ faceEnergy (faceL g c) c
  let R := fun c ↦ faceEnergy (faceR g c) c
  let bin := fun x ↦ if h : 0 ≤ x ∧ x ≤ 9/10 then (E.bracket x h.1 h.2).choose
    else (⟨0,0,0,le_rfl,⟨le_rfl,zero_le_one⟩⟩ : FaceBin)
  have pick {x} (h : 0 ≤ x ∧ x ≤ 9/10) :
      (bin x).value = x ∧ (bin x).lo ∈ E.nodes ∧ (bin x).hi ∈ E.nodes := by
    have S := (E.bracket x h.1 h.2).choose_spec
    simp only [bin,dif_pos h]
    exact ⟨S.1,S.2.1,S.2.2.1⟩
  refine ⟨fun c ↦ bin (L c),fun c ↦ bin (R c),?_⟩
  intro i active
  let c := C.center i
  have hg : Measurable g := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  let B := ∑ j, |s j|
  have bound j : |s j| ≤ B := single_le_sum (fun k _ ↦ abs_nonneg (s k)) (mem_univ j)
  have be z : |g (c+z)-c| ≤ B+|c| := (abs_sub _ _).trans (add_le_add_right (post_hull hp _ bound _) _)
  have energy := (physical_face_moments hg c _ be).1
  have low := (of_decide_eq_true active : risk g (s i) ≤ 9/10 ∧ _).1
  have total : R c+L c ≤ 9/10 := energy.trans_le ((C.selected i low).2.trans low)
  have left : 0 ≤ L c := integral_nonneg (fun _ ↦ sq_nonneg _)
  have right : 0 ≤ R c := integral_nonneg (fun _ ↦ sq_nonneg _)
  have l := pick (x := L c) ⟨left,by linarith⟩
  have r := pick (x := R c) ⟨right,by linarith⟩
  exact ⟨l.1,r.1,l.2.1,l.2.2,r.2.1,r.2.2⟩

end Witsenhausen
