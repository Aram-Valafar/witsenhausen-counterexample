import AnchorFifth

/-! Likelihood of the whole preceding band. A sign test against the
actual posterior at each observation proves the three scalar updates. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {a b c d z v : ℝ}

def influence (s : ℝ → ℝ) (y u x : ℝ) := (s x-u)*phi (y-s x)

theorem influence_int (m : Measurable s) (y u : ℝ) :
        Integrable (influence s y u) source := by
    unfold influence
    simpa only [sub_mul,Pi.sub_def] using
        (numerator_integrable m y).sub ((kernel_integrable m y).const_mul u)

theorem Facing.influence_eq (w : Facing s g) (y u : ℝ) :
        (∫ x, influence s y u x ∂source) = density s y * (g y-u) := by
    simp only [influence,sub_mul]
    rw [integral_sub (numerator_integrable w.measurable y)
        ((kernel_integrable w.measurable y).const_mul u),integral_const_mul]
    change numerator s y-u*density s y = _
    rw [← density_mul_posterior w.measurable, ← w.bayes]
    ring

theorem Facing.estimate (w : Facing s g) (h : a < b) {y u P Q : ℝ}
        (old : ∀ x < a, influence s y u x ≤ 0)
        (mid : ∀ x ∈ Ioo a b, influence s y u x ≤ P)
        (new : ∀ x > b, influence s y u x ≤ Q)
        (total : source.real (Ioo a b)*P + survival b*Q ≤ 0) : g y ≤ u := by
    have i := influence_int w.measurable y u
    have k : (∫ x in Iio a, influence s y u x ∂source) ≤ 0 :=
        integral_nonpos_of_ae ((ae_restrict_mem measurableSet_Iio).mono old)
    have j := integral_mono_ae (i.restrict (s := Ioo a b)) (integrable_const P)
        ((ae_restrict_mem measurableSet_Ioo).mono mid)
    have l := integral_mono_ae (i.restrict (s := Ioi b)) (integrable_const Q)
        ((ae_restrict_mem measurableSet_Ioi).mono new)
    rw [setIntegral_const,smul_eq_mul] at j l
    have t := add_le_add k ((add_le_add j l).trans total)
    rw [← add_assoc,← integral_add_measure i.integrableOn i.integrableOn,source_cut h.le,
        ← integral_add_measure i.integrableOn i.integrableOn,source_split,w.influence_eq,
        zero_add] at t
    exact sub_nonpos.mp (nonpos_of_mul_nonpos_right t (density_pos w.measurable y))

namespace Location

def odds (a b d z : ℝ) := source.real (Ioo a b) * phi (d+z)

def loss (a b d z : ℝ) :=
    (d-0.42)*odds a b d z / (odds a b d z+survival b*phi z)

def shortfall (a b d z : ℝ) :=
    let v := loss a b d z
    if z ∈ Icc (-6:ℝ) (-1) ∧ 1 ≤ -z*v then v^2 else 0

def debit (a b d : ℝ) := ∫⁻ z, ENNReal.ofReal (shortfall a b d z) ∂noise

theorem balance (h : a < b) (q : 6.5 < d) (z : ℝ) :
        let v := loss a b d z
        0 < v ∧ v ≤ d-0.42 ∧
        source.real (Ioo a b)*((v-(d-0.42))*phi (d+z)) + survival b*(v*phi z) ≤ 0 := by
    have m : 0 < odds a b d z := mul_pos (source_Ioo h) (phi_pos _)
    have n : 0 < survival b*phi z := mul_pos (source_Ioi _) (phi_pos _)
    have r := add_pos m n
    have u : 0 < d-0.42 := by linarith
    refine ⟨div_pos (mul_pos u m) r,(div_le_iff₀ r).mpr ?_,?_⟩
    · exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_right n.le) u.le
    · have t : loss a b d z * (odds a b d z + survival b * phi z) =
            (d-0.42)*odds a b d z := div_mul_cancel₀ _ r.ne'
      unfold odds at t
      linarith only [t]

theorem later (p : 0 < v) (hz : 1 ≤ -z*v) (h : 0 ≤ d) :
        (v+d)*phi (z-d) ≤ v*phi z := by
    have k : v+d ≤ v*Real.exp ((z-d)^2/2-z^2/2) := by
        refine le_trans ?_ (mul_le_mul_of_nonneg_left (Real.add_one_le_exp _) p.le)
        nlinarith only [mul_le_mul_of_nonneg_right hz h,mul_nonneg p.le (sq_nonneg d)]
    refine (mul_le_mul_of_nonneg_right k (phi_pos _).le).trans_eq ?_
    rw [phi_exp (z-d),phi_exp z]
    calc
        _ = v * (phi 0 * (Real.exp ((z-d)^2/2-z^2/2)*Real.exp (-((z-d)^2/2)))) := by ring
        _ = _ := by rw [← Real.exp_add]; congr 3; ring
theorem receiver (w : Facing s g) (h : a < b) (d₀ : d = rightLim s b - rightLim s a)
        (q : 6.5 < d) (u : leftLim s b-rightLim s a ≤ 0.42)
        (k : z ∈ Icc (-6:ℝ) (-1)) (hv : 1 ≤ -z*loss a b d z) :
        g (rightLim s b+z) ≤ rightLim s b-loss a b d z := by
    have m := w.response.monotone
    obtain ⟨p,r,t⟩ := balance h q z
    apply w.estimate h _ _ _ t
    · intro x hx
      unfold influence
      exact mul_nonpos_of_nonpos_of_nonneg
          (by linarith only [m.le_rightLim hx.le,d₀,r]) (phi_pos _).le
    · intro x hx
      have e : s x ≤ rightLim s a+0.42 := by linarith only [m.le_leftLim hx.2,u]
      have n : 0 ≤ rightLim s b+z-s x := by linarith only [d₀,q,e,k.1]
      have l : rightLim s b+z-s x ≤ d+z := by linarith only [m.rightLim_le hx.1,d₀]
      have c := phi_mono (by rw [abs_of_nonneg n,abs_of_nonneg (n.trans l)]; exact l :
          |rightLim s b+z-s x| ≤ |d+z|)
      unfold influence
      exact (mul_le_mul_of_nonneg_right (by linarith only [d₀,e] :
          s x-(rightLim s b-loss a b d z) ≤ loss a b d z-(d-0.42)) (phi_pos _).le).trans
          (mul_le_mul_of_nonpos_left c (sub_nonpos.mpr r))
    · intro x hx
      have v := later p hv (sub_nonneg.mpr (m.rightLim_le hx))
      rw [show z-(s x-rightLim s b) = rightLim s b+z-s x by ring,
          show loss a b d z+(s x-rightLim s b) = s x-(rightLim s b-loss a b d z) by ring] at v
      exact v

theorem risk_debit (w : Facing s g) (h : a < b) (d₀ : d = rightLim s b - rightLim s a)
        (q : 6.5 < d) (u : leftLim s b-rightLim s a ≤ 0.42) :
        debit a b d ≤ ENNReal.ofReal (risk g (rightLim s b)) := by
    rw [risk,ofReal_integral_eq_lintegral_ofReal (risk_integrable w.moderate _)
        (.of_forall fun _ => sq_nonneg _)]
    apply lintegral_mono
    intro z
    apply ENNReal.ofReal_le_ofReal
    simp only [shortfall]
    split
    · rename_i t
      rw [sub_sq_comm]
      have r := receiver w h d₀ q u t.1 t.2
      exact pow_le_pow_left₀ (balance h q z).1.le (by linarith only [r]) 2
    · exact sq_nonneg _

def Column (lo hi : ℝ) : Prop :=
    ∀ a b d : ℝ, a ∈ Icc (31.75:ℝ) 32.25 → b-a ∈ Ioo (53/16+lo) 10.0625 →
        d ∈ Ioo (6.5:ℝ) 9 → ∃ k : ℝ, 0 ≤ k ∧ ENNReal.ofReal k ≤ debit a b d ∧
            0.22+d*(2*hi-d)/25 < k

structure Columns : Prop where
    first : Column 3 3.7229468461
    second : Column 3.7229468461 3.8552766724
    last : Column 3.8552766724 3.87895

theorem improve {lo hi : ℝ} (t : Column lo hi) (r : Reaches .fifth s g a b)
        (p : risk g (rightLim s a) < 0.22)
        (q : 6.5 < rightLim s b - rightLim s a)
        (u : leftLim s b-rightLim s a ≤ 0.42) (l : lo < b-rightLim s a)
        (h : rightLim s b-rightLim s a < 9) : hi < b-rightLim s a := by
    have w : rightLim s a-a ∈ Ioo (53/16:ℝ) (73/16) := r.offset
    have e : b < rightLim s a+5.5 := r.stop
    obtain ⟨k,n,y,z⟩ := t a b _ r.region
        ⟨by linarith only [l,w.1],by linarith only [w.2,e]⟩ ⟨q,h⟩
    have x := (ENNReal.ofReal_le_ofReal_iff (risk_nonneg _ _)).mp
        (y.trans (risk_debit r.facing r.lt rfl q u))
    have j := r.facing.response.right r.facing.moderate b (rightLim s a)
    unfold conditional at j
    by_contra! v
    have g₁ := mul_le_mul_of_nonneg_left v (lt_trans (by norm_num) q).le
    linarith only [g₁,z,p,x,j]

theorem distance (t : Columns) (r : Reaches .fifth s g a b)
        (p : risk g (rightLim s a) < 0.22)
        (q : 6.5 < rightLim s b - rightLim s a)
        (u : leftLim s b-rightLim s a ≤ 0.42) (l : 3 < b-rightLim s a) :
        3.87895 < b-rightLim s a := by
    rcases lt_or_ge (rightLim s b-rightLim s a) 9 with h|h
    · have x := improve t.first r p q u l h
      have y := improve t.second r p q u x h
      exact improve t.last r p q u y h
    have j := r.facing.response.right r.facing.moderate b (rightLim s a)
    unfold conditional at j
    by_contra! v
    have y : 1 ≤ rightLim s b-rightLim s a-2*(b-rightLim s a) := by linarith
    linarith only [p,j,risk_nonneg g (rightLim s b),
        mul_le_mul h y (by norm_num) (by linarith only [h])]

end Location

structure SixthCells : Prop where
    projection : FifthProjection
    band : FifthBand
    location : Location.Columns

theorem sixth {D : CGrid.Table} (z : CenterCells D) (u : ExteriorCells) (k : SixthCells)
        (p : Policy) (e : Extended) (l : Bool) (r : Regular p) (j : Ranked p e)
        (w : FifthInput p e l) : ∃ h, SixthStep p e l h := by
    have f := w.start z u r j k.projection
    obtain ⟨h,v,q,d,b⟩ := f.next z.floor z.gaussian k.band
    have y := Location.distance k.location v f.exactRisk q (b.width.le.trans (by norm_num)) d
    have x : h < rightLim (enc p l) (e.y l) + 5.5 := v.stop
    refine ⟨h,f.offset,f.spacing,⟨y,?_⟩,q,?_,f.gap⟩
    · unfold after
      linarith only [x]
    · exact ⟨b.band.ordered,fun a ha => by
          obtain ⟨t,ht,dt⟩ := b.band.smooth a ha
          exact ⟨t,⟨ht.1,ht.2.trans (by norm_num)⟩,dt⟩,b.width⟩

end

end Witsenhausen.Anchor
