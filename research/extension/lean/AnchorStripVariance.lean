import AnchorStripIndividual

/-! The source law on the sixth strip and the variance of its signal.
The excess moment is bounded before truncation. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Cloud Cal Shape

variable {s g : ℝ → ℝ} {H : ℝ}

theorem ordered (H : ℝ) : H < H+5.2 := by linarith

abbrev strip (m : Measurable s) (H : ℝ) := middlePop m (ordered H)

def fraction (H : ℝ) := mass H (H+5.2) / survival H
def mean (H : ℝ) := meanOn id H (H+5.2)
def variance (H : ℝ) := meanOn (fun x => (x-mean H)^2) H (H+5.2)

theorem fraction_bounds (H : ℝ) : fraction H ∈ Ioo (0:ℝ) 1 := by
    have p : 0 < survival H := source_Ioi H
    refine ⟨div_pos (source_Ioo (ordered H)) p, (div_lt_one p).mpr ?_⟩
    rw [Cal.mass_tail (ordered H).le]
    exact sub_lt_self _ (source_Ioi _)

theorem strip_mass (m : Measurable s) (H : ℝ) :
        (strip m H).mass = survival H*fraction H := by
    rw [strip,middlePop,population_mass,fraction,mul_div_cancel₀ _ (show 0 < survival H from source_Ioi H).ne']
    rfl

theorem moment (h : 39 < H) : Excess.raw H ≤ 2*(25/39)^2 := by
    have p : 0 < H := by linarith
    have m := (Excess.mean_le p).trans
        (div_le_div_of_nonneg_left (by norm_num) (by norm_num) h.le)
    have n : 0 ≤ Excess.raw H := integral_nonneg (fun _ => sq_nonneg _)
    linarith only [Excess.moment_bound H,m,mul_le_mul_of_nonneg_right h.le n]

theorem small (v : Ramp s H (H+5.2) (1/13)) (h : 39 < H) :
        (strip v.mono.measurable H).variance ≤ 0.005 := by
    have i : Integrable (fun x => (x-H)^2) source :=
        (moderate_id.sub (moderate_const H)).sq.integrable 0 25
    have k := mean_cut (ordered H) i (by
        intro x hx y hy e
        exact pow_le_pow_left₀ (sub_nonneg.mpr (mem_Ioi.mp hx).le) (sub_le_sub_right e _) 2)
    have w := pop_support v.mono (ordered H)
    have y : IntegrableOn (fun x => (s x-rightLim s H)^2) (Ioo H (H+5.2)) source :=
        (w.integrable (f := fun u => (u-rightLim s H)^2) (by fun_prop)).comp_measurable
            v.mono.measurable
    have c := integral_mono_ae y (i.restrict.const_mul ((1/13:ℝ)^2))
        ((ae_restrict_mem measurableSet_Ioo).mono fun x hx => by
            dsimp only
            rw [← mul_pow]
            exact pow_le_pow_left₀ (sub_nonneg.mpr (v.mono.rightLim_le hx.1)) (v.through hx) 2)
    have z := w.shifted (rightLim s H)
    rw [middlePop,population_integral _ _ (f := fun u => (u-rightLim s H)^2) (by fun_prop)] at z
    rw [integral_const_mul,z] at c
    have d : 0 < mass H (H+5.2) := source_Ioo (ordered H)
    have t := (div_le_iff₀ d).mp (k.trans (moment h))
    apply le_of_mul_le_mul_left _ (strip v.mono.measurable H).mass_pos
    have f : (strip v.mono.measurable H).mass = mass H (H+5.2) := population_mass _ _
    change (strip v.mono.measurable H).mass * ((strip v.mono.measurable H).variance +
        ((strip v.mono.measurable H).center-rightLim s H)^2) ≤ _ at c
    rw [f] at c ⊢
    linarith only [t,c,d,mul_nonneg d.le (sq_nonneg
        ((strip v.mono.measurable H).center-rightLim s H))]

end StripPrice

end

end Witsenhausen.Anchor
