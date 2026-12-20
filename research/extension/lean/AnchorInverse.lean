import AnchorDebits

/-! Integrating the inverse slope across three distance ranges. The
piecewise lower bound is evaluated at the true width. A rational chord
check closes the same .422 cutoff without any floating-point iteration. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {x y k a b : ℝ}

theorem inverse_bound (h : Moderate g) (e : x ≤ y)
        (u : ∀ v ∈ Icc x y, k ≤ 1+25*(curvature g v/2)) :
        k*(y-x) ≤ inverseInput g y - inverseInput g x := by
    have d := inverse_deriv h
    apply (convex_Icc x y).mul_sub_le_image_sub_of_le_deriv
        (continuous_iff_continuousAt.mpr (fun z => (d z).continuousAt)).continuousOn
        (fun z _ => (d z).differentiableAt.differentiableWithinAt) _ x
        (left_mem_Icc.mpr e) y (right_mem_Icc.mpr e) e
    intro v hv
    rw [(d v).deriv]
    exact u _ (interior_subset hv)

def inputRate (w δ : ℝ) := 1 + 25*(1-coarse w-δ)

def integrated (w : ℝ) :=
    inputRate w 0.045 * min w 0.5 +
    inputRate w 0.107 * (min w 0.7 - min w 0.5) +
    inputRate w 0.245 * (w-min w 0.7)

theorem integrated_cutoff (e : x ≤ 0.875) (t : integrated x ≤ 9.25) : x < 0.422 := by
    by_contra! q
    have l : 0.422+(x-0.422)*((0.5-0.422)/(0.875-0.422)) ≤ min x 0.5 :=
        le_min (by linarith) (by linarith)
    have r : 0.422+(x-0.422)*((0.7-0.422)/(0.875-0.422)) ≤ min x 0.7 :=
        le_min (by linarith) (by linarith)
    have h := mul_nonneg (sub_nonneg.mpr q) (sub_nonneg.mpr e)
    have z : 0 ≤ x := by linarith
    have a := mul_nonneg h (by positivity : 0 ≤ x+0.422+0.875)
    have b := mul_nonneg h (by positivity :
        0 ≤ x^2+x*(0.422+0.875)+0.422^2+0.422*0.875+0.875^2)
    unfold integrated inputRate coarse at t
    linarith only [e,l,r,a,b,t]

theorem integrated_price (m : Moderate g) (e : x ≤ y)
        (p : ∀ v ∈ Icc x y, v-x ≤ 0.5 → inputRate (y-x) 0.045 ≤ 1+25*(curvature g v/2))
        (q : ∀ v ∈ Icc x y, v-x ≤ 0.7 → inputRate (y-x) 0.107 ≤ 1+25*(curvature g v/2))
        (r : ∀ v ∈ Icc x y, inputRate (y-x) 0.245 ≤ 1+25*(curvature g v/2)) :
        integrated (y-x) ≤ inverseInput g y - inverseInput g x := by
    let c := min (y-x) 0.5
    let d := min (y-x) 0.7
    have l : x ≤ x+c := le_add_of_nonneg_right (le_min (sub_nonneg.mpr e) (by norm_num))
    have u : x+c ≤ x+d := add_le_add_left (min_le_min_left _ (by norm_num : (0.5:ℝ) ≤ 0.7)) x
    have h : x+d ≤ y := by unfold d;linarith [min_le_left (y-x) (0.7:ℝ)]
    have a₁ := inverse_bound m l (k := inputRate (y-x) 0.045)
        (fun v hv => p _ ⟨hv.1,hv.2.trans (u.trans h)⟩
            (by linarith [hv.2,show c ≤ 0.5 from min_le_right _ _]))
    have a₂ := inverse_bound m u (k := inputRate (y-x) 0.107)
        (fun v hv => q _ ⟨l.trans hv.1,hv.2.trans h⟩
            (by linarith [hv.2,show d ≤ 0.7 from min_le_right _ _]))
    have a₃ := inverse_bound m h (k := inputRate (y-x) 0.245)
        (fun v hv => r _ ⟨(l.trans u).trans hv.1,hv.2⟩)
    change inputRate (y-x) _ * c + inputRate (y-x) _ * (d-c) +
        inputRate (y-x) _ * (y-x-d) ≤ _
    linarith only [a₁,a₂,a₃]

variable {j : Level} {p : Option (ℝ × ℝ)} {depth : Depth} {L W d X δ K D : ℝ}

theorem Reaches.rate (w : Reaches j s g a b) (u : AdjacentData s a depth p)
        (y : Jump s b) (z : Screen j L W d X δ depth) (m : GaussianCells)
        (l : L ≤ b-a) (k : leftLim s b-rightLim s a ≤ W)
        (sp : d ≤ rightLim s b-rightLim s a) (v : ℝ) (hv : v ∈ inside s a b)
        (x : v-rightLim s a ≤ X) :
        inputRate (leftLim s b-rightLim s a) δ ≤ 1+25*(curvature g v/2) := by
    have h := w.at_point u y z l k sp hv x
    have t := (pop_support w.facing.response.monotone w.lt).loss_width hv m.absolute
    unfold inputRate coarse
    linarith only [t,h]

theorem Pressure.begin (w : Pressure s g a b 1 δ) (m : GaussianCells)
        (j : leftLim s b - rightLim s a ≤ W)
        (p : 0 < k) (q : 1 ≤ k*inputRate W δ) : Ruling s g a b k :=
    (show Pressure s g a b W δ from
        ⟨w.response,w.moderate,w.ordered,j,w.bound⟩).initial m p q

theorem Pressure.complete (w : Pressure s g a b 1 δ) (m : GaussianCells)
        (j : b-a ≤ L) (r : Ruling s g a b k) (z : Rounds 1 L δ k K) (e : K*L < D) :
        Smooth s g a b K D := by
    obtain ⟨t,u,h⟩ := w.iterate m j r z
    have y := h.weaken u.le
    exact ⟨⟨t,u,h⟩,(y.width.trans (mul_le_mul_of_nonneg_left j y.pos.le)).trans_lt e⟩

structure SecondSlope : Prop where
    near : Screen .second 4.535 0.875 (79/16) 0.5 0.045 .single
    mid : Screen .second 4.535 0.875 (79/16) 0.7 0.107 .single
    far : Screen .second 4.535 0.875 (79/16) 0.875 0.245 .single
    final : Screen .second 4.535 0.386 5.5 0.386 0.02 .single
    rough : Rounds 1 9.25 0.045 0.045 0.0417
    sharp : Rounds 1 8.25 0.02 0.0417 0.0402

theorem second_narrow (z : SecondSlope) (m : GaussianCells) (w : Reaches .second s g a b)
        (h : Jump s b) (t : 4.535 ≤ b-a) (sp : 79/16 ≤ rightLim s b-rightLim s a) :
        Smooth s g a b 0.0417 0.386 := by
    have l : b-a ≤ 9.25 := by
        have u : b < rightLim s a + 5.25 := w.stop
        have e : rightLim s a-a < 4 := w.offset.2
        linarith
    have k : leftLim s b-rightLim s a ≤ 0.875 := by
        have h : leftLim s b ≤ rightLim s a + 7/8 := w.left
        linarith
    have e := w.facing.response.monotone.rightLim_le_leftLim w.lt
    have q := single_data s a
    have i := integrated_price w.facing.moderate e (w.rate q h z.near m t k sp)
        (w.rate q h z.mid m t k sp) (fun v hv =>
            w.rate q h z.far m t k sp v hv ((sub_le_sub_right hv.2 _).trans k))
    rw [(w.facing.response.left w.facing.moderate b).inverse w.facing.moderate,
        (w.facing.response.right w.facing.moderate a).inverse w.facing.moderate] at i
    have y := integrated_cutoff k (i.trans l)
    have p₀ := w.pressure q h z.near t k sp (by linarith) (by norm_num)
    have r := p₀.begin m y.le (by norm_num : (0:ℝ) < 0.045)
        (by norm_num [inputRate,coarse])
    exact p₀.complete m l r z.rough (by norm_num)

end

end Witsenhausen.Anchor
