import LinkA.Faces
import LinkA.Averaging
open MeasureTheory ProbabilityTheory
namespace Witsenhausen

/-- Actual binary floor and excess at two physical centers in increasing order. -/
noncomputable def pairFloor (d weight : ℝ) : ℝ :=
  let ρ := fun z ↦ weight*likelihood d z
  ∫ z, d*(d*ρ z/(1+ρ z)) ∂gaussianReal 0 1

noncomputable def pairExcess (g : ℝ → ℝ) (c d weight : ℝ) : ℝ :=
  faceEnergy (faceR g c) c+weight*faceEnergy (faceL g (c+d)) (c+d)-pairFloor d weight

noncomputable def pairSideSquares (g : ℝ → ℝ) (c d weight : ℝ) : ℝ :=
  let ρ := fun z ↦ weight*likelihood d z
  let q := fun z ↦ d*ρ z/(1+ρ z)
  ∫ z, (faceR g c (c+z)-q z)^2+
    ρ z*(faceL g (c+d) (c+z)-(d-q z))^2 ∂gaussianReal 0 1

/-- Upper width of the bin above the *sampled* node, not necessarily the
width of the bin containing the unrounded energy. -/
theorem guarded_face_pair (a b : FaceBin) (ha hb u weight lo hi : ℝ)
    (hu : u ∈ Set.Icc (0:ℝ) 1) (quarter : u ∈ Set.Icc lo hi) (lam : 0 ≤ weight)
    (ra : 0 ≤ ha) (rb : 0 ≤ hb)
    (ra' : a.frac < u → a.hi-a.lo ≤ ha) (rb' : b.frac < 1-u → b.hi-b.lo ≤ hb) :
    a.value+weight*b.value ≤ a.sample u+weight*b.sample (1-u)+
      max (lo*ha+(1-lo)*weight*hb) (hi*ha+(1-hi)*weight*hb) := by
  have one : 1-u ∈ Set.Icc (0:ℝ) 1 := ⟨by linarith [hu.2],by linarith [hu.1]⟩
  have x := face_guard_nonuniform a.lo a.hi ha a.frac u a.ordered a.inside hu ra ra'
  have y := mul_le_mul_of_nonneg_left
    (face_guard_nonuniform b.lo b.hi hb b.frac (1-u) b.ordered b.inside one rb rb') lam
  change a.lo+a.frac*(a.hi-a.lo)+weight*(b.lo+b.frac*(b.hi-b.lo)) ≤ _
  unfold FaceBin.sample
  by_cases slope : 0 ≤ ha-weight*hb
  · have M := le_max_right (lo*ha+(1-lo)*weight*hb) (hi*ha+(1-hi)*weight*hb)
    nlinarith [mul_nonneg (sub_nonneg.mpr quarter.2) slope]
  · have M := le_max_left (lo*ha+(1-lo)*weight*hb) (hi*ha+(1-hi)*weight*hb)
    nlinarith [mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr quarter.1) (le_of_not_ge slope)]

/-- A strict scalar contradiction rules out a candidate gap. The charge on
the two faces can be added. A full-residual curvature charge competes with
that sum, since both are paid out of the same excess. -/
theorem physical_gap_contradiction {g : ℝ → ℝ} (hg : Measurable g) {B c d weight : ℝ}
    (bg : ∀ y, |g y| ≤ B) (hd : 0 < d) (hl : 0 < weight)
    (left right : FaceBin) (er : right.value = faceEnergy (faceR g c) c)
    (el : left.value = faceEnergy (faceL g (c+d)) (c+d))
    {ha hb u lo hi baseline tag chargeR chargeL : ℝ}
    (hu : u ∈ Set.Icc (0:ℝ) 1) (quarter : u ∈ Set.Icc lo hi)
    (ra : 0 ≤ ha) (rb : 0 ≤ hb)
    (ra' : right.frac < u → right.hi-right.lo ≤ ha)
    (rb' : left.frac < 1-u → left.hi-left.lo ≤ hb)
    (basePrice : baseline ≤ pairFloor d weight)
    (fullPrice : tag ≤ pairExcess g c d weight)
    (sidePrices : chargeR+weight*chargeL ≤ pairSideSquares g c d weight)
    (bad : right.sample u+weight*left.sample (1-u)+max (lo*ha+(1-lo)*weight*hb)
      (hi*ha+(1-hi)*weight*hb) < baseline+max tag (chargeR+weight*chargeL)) : False := by
  have binary : pairFloor d weight+pairSideSquares g c d weight ≤
      faceEnergy (faceR g c) c+weight*faceEnergy (faceL g (c+d)) (c+d) := binary_pair_price hg bg c hd hl
  have guard := guarded_face_pair right left ha hb u weight lo hi hu quarter hl.le ra rb ra' rb'
  rw [er,el] at guard
  have sides : chargeR+weight*chargeL ≤ pairExcess g c d weight := by
    unfold pairExcess
    linarith only [binary,sidePrices]
  have combined := add_le_add basePrice (max_le fullPrice sides)
  unfold pairExcess at combined
  linarith only [combined,guard,bad]

end Witsenhausen
