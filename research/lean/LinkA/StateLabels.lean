import LinkA.Inventory
import LinkA.Envelopes
import LinkA.Panels

open Finset MeasureTheory ProbabilityTheory
namespace Witsenhausen

theorem Assigned.center_mem {R x cs c} (a : Assigned R x cs c) : c ∈ cs := by
  induction a with
  | here => exact List.mem_cons_self
  | skip _ _ ih => exact List.mem_cons_of_mem _ ih

/-- No two physical centers compete for the label at one retained position. -/
theorem identical_center_at_tick {p s} (C : Allocation p s) {i j : SourceIndex}
    (hi : C.active i = true) (hj : C.active j = true) (l r : ℝ → FaceBin)
    (v : ℝ) (hv : v ∈ Set.Icc (0:ℝ) 1)
    (eq : tick (C.atom l r (atomNumber i)) v = tick (C.atom l r (atomNumber j)) v) :
    C.center i = C.center j := by
  by_contra different
  have mem {k : SourceIndex} (h : C.active k = true) : C.center k ∈ C.centers :=
    (C.selected k (of_decide_eq_true h : risk (post p s) (s k) ≤ 9/10 ∧ _).1).1.center_mem
  have sep : 5/2 ≤ dist (C.center i) (C.center j) := List.Pairwise.forall (R := fun a b : ℝ ↦ (5/2:ℝ) ≤ dist a b)
    (fun {a b} h ↦ by simpa only [dist_comm b a] using h) (greedy_separated C.greedy) (mem hi) (mem hj) different
  have fi := (retained_offset C i hi v hv).1
  have fj := (retained_offset C j hj v hv).1
  simp only [tick,Allocation.atom,indexOf_number] at eq
  have zz : ⌊256*C.center i+v⌋ = ⌊256*C.center j+v⌋ := by omega
  have il := Int.floor_le (256*C.center i+v)
  have ih := Int.lt_floor_add_one (256*C.center i+v)
  have jl := Int.floor_le (256*C.center j+v)
  have jh := Int.lt_floor_add_one (256*C.center j+v)
  rw [←zz] at jl jh
  rw [Real.dist_eq] at sep
  rcases le_total (C.center i) (C.center j) with le | le
  · rw [abs_of_nonpos (sub_nonpos.mpr le)] at sep
    linarith
  · rw [abs_of_nonneg (sub_nonneg.mpr le)] at sep
    linarith

/-- The two curvature flags correspond to existence of a failed test over
the indicated signed interval, including negative displacements. -/
def PassesSide (e : ℝ → ℝ) : Prop :=
  (∀ t : ℝ, |t| ≤ 1/2 → -(1/32:ℝ) ≤ faceCurvature e t) ∧
  (∀ t : ℝ, |t| ≤ 5/4 → -(1/8:ℝ) ≤ faceCurvature e t)

theorem failed_side_witness {e : ℝ → ℝ} (bad : ¬ PassesSide e) :
    (∃ t : ℝ, |t| ≤ 1/2 ∧ faceCurvature e t < -(1/32:ℝ)) ∨
    (∃ t : ℝ, |t| ≤ 5/4 ∧ faceCurvature e t < -(1/8:ℝ)) := by
  by_contra! good
  exact bad good

/-- Mode zero is ordinary. The other four are the common-moment bands in
the archive. A tie can take the band starting at the threshold. -/
noncomputable def momentMode (z : ℝ) : ℕ :=
  if z < 1/80 then 1 else if z < 3/100 then 2 else if z < 3/50 then 3 else 4

def InMomentBand (z : ℝ) (m : ℕ) : Prop :=
  (m=1 ∧ z ≤ 1/80) ∨ (m=2 ∧ 1/80 ≤ z ∧ z ≤ 3/100) ∨
  (m=3 ∧ 3/100 ≤ z ∧ z ≤ 3/50) ∨ (m=4 ∧ 3/50 ≤ z)

theorem momentMode_covers (z : ℝ) : InMomentBand z (momentMode z) := by
  unfold momentMode InMomentBand
  split_ifs <;> simp <;> grind

/-- This finite inventory check has no policy arguments. On a stationary
row either the ordinary row or the matching moment row suffices. -/
def ModeCoverage (present : ℕ → Prop) (stationary : Bool) (cap : ℝ) : Prop :=
  (stationary = false → present 0) ∧
  (stationary = true → ∀ m : ℕ, (m=1 ∨ (m=2 ∧ 1/80 ≤ cap) ∨
    (m=3 ∧ 3/100 ≤ cap) ∨ (m=4 ∧ 3/50 ≤ cap)) → present 0 ∨ present m)

theorem physical_mode {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i) (C : Allocation p s)
    {i : SourceIndex} (active : C.active i = true) (present : ℕ → Prop)
    (stationary : Bool) (cap : ℝ) (inventory : ModeCoverage present stationary cap)
    (test : stationary = true → risk (post p s) (C.center i) < 9/10 ∧
      risk (post p s) (C.center i) < binaryBase (5/2)/2)
    (capPrice : stationary = true → psi (rightError (post p s) (C.center i)) ≤ cap) :
    ∃ m, present m ∧ (m=0 ∨
      (deriv (risk (post p s)) (C.center i)=0 ∧
       psi (rightError (post p s) (C.center i))=psi (leftError (post p s) (C.center i)) ∧
       InMomentBand (psi (rightError (post p s) (C.center i))) m)) := by
  cases h : stationary with
  | false => exact ⟨0,inventory.1 h,Or.inl rfl⟩
  | true =>
    let c := C.center i
    let g := post p s
    have G : Measurable g := ((post_cont hp).comp
      (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
    let B := ∑ k, |s k|
    have bs k : |s k| ≤ B := single_le_sum (fun j _ ↦ abs_nonneg (s j)) (mem_univ k)
    have bg := post_hull hp B bs
    have pair := fun a b (ht : dist a b = 5/2) ↦ two_center_risk G bg (by norm_num) ht
    have m := (C.selected i (of_decide_eq_true active :
      risk g (s i) ≤ 9/10 ∧ _).1).1.center_mem
    have st := greedy_low_stationary (continuous_posterior_risk hp) pair C.greedy c m
      (test h).1 (test h).2
    have F := (physical_face_moments G c (B+|c|)
      (fun z ↦ (abs_sub _ _).trans (add_le_add_right (bg _) _))).2
    let z := psi (rightError g c)
    have band := momentMode_covers z
    have bound : z ≤ cap := capPrice h
    have cover := inventory.2 h (momentMode z) (by
      rcases band with ⟨m,_⟩|⟨m,lo,_⟩|⟨m,lo,_⟩|⟨m,lo⟩
      · exact Or.inl m
      · exact Or.inr (Or.inl ⟨m,lo.trans bound⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨m,lo.trans bound⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨m,lo.trans bound⟩)))
    rcases cover with ordinary | tagged
    · exact ⟨0,ordinary,Or.inl rfl⟩
    · exact ⟨_,tagged,Or.inr ⟨st,by linarith only [F,st],band⟩⟩

/-- The moment cap used by the inventory is a scalar Gaussian tail. The
pointwise multiplier k times the energy is charged exactly once. -/
theorem moment_cap_from_tail {e q : ℝ → ℝ} (me : Measurable e) (pos : ∀ z, 0 ≤ e z)
    (bounded : ∀ z, e z ≤ 1030) (k energy upper : ℝ) (hk : 0 ≤ k)
    (henergy : (∫ z, (e z)^2 ∂gaussianReal 0 1) ≤ energy)
    (iq : Integrable q (gaussianReal 0 1))
    (tail : ∀ z, max (z-k) 0 * (e z)^2 ≤ q z)
    (num : (∫ z, q z ∂gaussianReal 0 1) ≤ upper) : psi e ≤ k*energy+upper := by
  let N := gaussianReal 0 1
  have be z : |e z| ≤ 1030 := by simpa [abs_of_nonneg (pos z)] using bounded z
  have b2 z : |(e z)^2| ≤ 1030^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp (be z)).1 (abs_le.mp (be z)).2
  have ei : Integrable e N := by simpa using moment_int me be 0 0
  have e2 : Integrable (fun z ↦ (e z)^2) N := by
    simpa using moment_int (me.pow_const 2) b2 0 0
  have ze : Integrable (fun z ↦ z*(e z)^2) N := by
    simpa [mul_comm] using moment_int (me.pow_const 2) b2 1 0
  have h (z : ℝ) : z*(e z)^2-2*e z ≤ k*(e z)^2+q z := by
    have h := (mul_le_mul_of_nonneg_right (le_max_left (z-k) 0) (sq_nonneg (e z))).trans (tail z)
    linarith [pos z]
  have H := integral_mono (ze.sub (ei.const_mul 2)) ((e2.const_mul k).add iq) h
  change psi e ≤ ∫ z, k*(e z)^2+q z ∂N at H
  rw [integral_add (e2.const_mul k) iq, integral_const_mul] at H
  exact H.trans (add_le_add (mul_le_mul_of_nonneg_left henergy hk) num)

/-- On z>k the entropy envelope has no absolute value. Expanding
(z-k)(2z+6)^2 gives precisely the cubic coefficients used by tail_poly. -/
theorem inventory_tail_polynomial {k z e : ℝ} (hk : 0 ≤ k) (he : 0 ≤ e)
    (bound : e ≤ 2*|z|+6) :
    max (z-k) 0*e^2 ≤ if k ≤ z then
      -36*k+(36-24*k)*z+(24-4*k)*z^2+4*z^3 else 0 := by
  split_ifs with hz
  · rw [max_eq_left (sub_nonneg.mpr hz),abs_of_nonneg (hk.trans hz)] at *
    have h := mul_le_mul_of_nonneg_left
      (sq_le_sq' (by linarith [hk.trans hz] : -(2*z+6) ≤ e) bound) (sub_nonneg.mpr hz)
    linarith only [h]
  · simp [max_eq_right (sub_nonpos.mpr (le_of_not_ge hz))]

/-- Choose one available row per physical center. The pair test has to be
valid for the selected rows on both sides; the construction never assumes a
globally consistent labeling or a path. Empty ticks have no obligations. -/
theorem labels_from_center_rows {p s} (C : Allocation p s) (l r : ℝ → FaceBin)
    (T : QuarterTable) (u v : ℝ) (hv : v ∈ Set.Icc (0:ℝ) 1) (row : ℝ → ℕ → Prop)
    (available : ∀ i, C.active i = true → ∃ k, row (C.center i) k)
    (atom_price : ∀ i, C.active i = true → ∀ k, row (C.center i) k →
      let a := C.atom l r (atomNumber i)
      (160:ℝ)/10^7*(56221-(T.saving (tick a v) k (atomNumber i):ℝ)) ≤ a.move v+(a.r+a.adjust u))
    (gap_price : ∀ i j, C.active i = true → C.active j = true →
      tick (C.atom l r (atomNumber i)) v < tick (C.atom l r (atomNumber j)) v →
      ∀ k m, row (C.center i) k → row (C.center j) m → ∀ q : ℤ, q < T.separation k m →
        ¬ ((q:ℝ) ≤ 256*(C.center j-C.center i) ∧ 256*(C.center j-C.center i) < q+1)) :
    Nonempty (LabelPrices C l r T u v) := by
  classical
  let assigned := fun n (i : SourceIndex) ↦
    C.active i = true ∧ tick (C.atom l r (atomNumber i)) v = n
  let pick := fun n ↦ if h : ∃ i, assigned n i then (available h.choose h.choose_spec.1).choose else 0
  have ok i (hi : C.active i = true) : row (C.center i) (pick (tick (C.atom l r (atomNumber i)) v)) := by
    let n := tick (C.atom l r (atomNumber i)) v
    have h : ∃ j, assigned n j := ⟨i,hi,rfl⟩
    have same := identical_center_at_tick C h.choose_spec.1 hi l r v hv h.choose_spec.2
    change row (C.center i) (pick n)
    rw [←same]
    simpa only [pick,dif_pos h] using (available h.choose h.choose_spec.1).choose_spec
  exact ⟨⟨pick,fun i hi ↦ atom_price i hi _ (ok i hi),
    fun i j hi hj lt ↦ gap_price i j hi hj lt _ _ (ok i hi) (ok j hj)⟩⟩

end Witsenhausen
