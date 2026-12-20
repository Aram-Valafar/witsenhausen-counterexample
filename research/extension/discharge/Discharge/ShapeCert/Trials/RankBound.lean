import Discharge.ShapeCert.Moments

/-! Lower bounds for the rank terms of a band. The first-moment primitive
is convex in probability. Its supporting lines upper-bound the density,
and its chords supply the lower bounds needed for positive price increments.
For the residual it suffices to test the density at the midpoint of each bin. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Shape Cal Set MeasureTheory

noncomputable section

variable {a b : ℝ}

/-- A lower bound on the speed at the center of a probability cell gives
an affine lower bound on the speed throughout that cell. -/
private theorem speed_affine (h : a < b) {s t d : ℝ}
        (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1)
        (hd' : 0 ≤ d) (hd : d * sourcePDF (Shape.Q a b s) ≤ mass a b) :
        d + (Shape.Q a b s * d ^ 2 / 25) * (t - s) ≤ speed a b t := by
    let f := sourcePDF (Shape.Q a b s)
    let g := sourcePDF (Shape.Q a b t)
    let m := mass a b
    let z := Shape.Q a b s
    have hm : 0 < m := source_Ioo h
    have hg : 0 < g := sourcePDF_pos _
    have p := bend_nn (Shape.Q a b s) (Shape.Q a b t)
    rw [bend, L, L, Q_prob h, Q_prob h, clip_id hs, clip_id ht] at p
    have q : z * m * (t - s) ≤ 25 * (f - g) := by
        unfold z m f g
        linarith only [p]
    have w : 2 * d * m - d ^ 2 * g ≤ m * (m / g) := by
        rw [← mul_div_assoc, le_div_iff₀ hg]
        linarith only [sq_nonneg (m - d * g)]
    change d * f ≤ m at hd
    apply le_of_mul_le_mul_left _ hm
    change m * (d + z * d ^ 2 / 25 * (t - s)) ≤ m * (m / g)
    linarith only [w, mul_le_mul_of_nonneg_right q (sq_nonneg d),
        mul_le_mul_of_nonneg_left hd hd']

private theorem variance_integral {l r : ℝ} (hl : 0 ≤ l) (hr : r ≤ 1) (hlr : l < r)
        (h : a < b) (c d : ℝ) (hd : 0 ≤ d)
        (hmid : d * sourcePDF (Shape.Q a b ((l + r) / 2)) ≤ mass a b) :
        (r - l) ^ 3 * d ^ 2 / 12 ≤ ∫ t in l..r, (Shape.Q a b t - c) ^ 2 := by
    let s := (l + r) / 2
    let f := Shape.Q a b
    let v := f s * d ^ 2 / 25
    let g := fun t => f t - d * (t - s) - v * (t - s) ^ 2 / 2
    have hs : s ∈ Icc (0 : ℝ) 1 := by unfold s; constructor <;> linarith
    have u (t : ℝ) (ht : t ∈ interior (Icc (0 : ℝ) 1)) :
            HasDerivAt g (speed a b t - (d + v * (t - s))) t := by
        rw [interior_Icc] at ht
        have x := (hasDerivAt_id' t).sub_const s
        apply (((Q_deriv h ht).sub (x.const_mul d)).sub
            (((x.pow 2).const_mul v).div_const 2)).congr_deriv
        norm_num
        ring
    have mono : MonotoneOn g (Icc 0 1) := by
        have cf : Continuous f := Q_cont h
        apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
            (show Continuous g by unfold g; fun_prop).continuousOn
            (fun t ht => (u t ht).differentiableAt.differentiableWithinAt)
        intro t ht
        rw [(u t ht).deriv]
        exact sub_nonneg.mpr (speed_affine h hs (interior_subset ht) hd hmid)
    let P := fun t => d ^ 2 * (t - s) ^ 3 / 3 + d * v * (t - s) ^ 4 / 4 +
        d * (f s - c) * (t - s) ^ 2
    let p := fun t => d ^ 2 * (t - s) ^ 2 + d * v * (t - s) ^ 3 +
        2 * d * (f s - c) * (t - s)
    have dp (t : ℝ) : HasDerivAt P (p t) t := by
        have x := (hasDerivAt_id' t).sub_const s
        apply (((((x.pow 3).const_mul (d ^ 2)).div_const 3).add
            (((x.pow 4).const_mul (d * v)).div_const 4)).add
            ((x.pow 2).const_mul (d * (f s - c)))).congr_deriv
        unfold p
        ring
    have cp : Continuous p := by unfold p; fun_prop
    have integral : (∫ t in l..r, p t) = (r - l) ^ 3 * d ^ 2 / 12 := by
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := P)
            (fun t _ => dp t) (cp.intervalIntegrable _ _)]
        unfold P s
        ring
    rw [← integral]
    apply intervalIntegral.integral_mono_on hlr.le (cp.intervalIntegrable _ _)
        (((Q_cont h).sub continuous_const).pow 2 |>.intervalIntegrable _ _)
    intro t ht
    have hm : 0 ≤ (g t - g s) * (t - s) := by
        have hi := Icc_subset_Icc hl hr ht
        rcases le_total s t with he | he
        · exact mul_nonneg (sub_nonneg.mpr (mono hs hi he)) (sub_nonneg.mpr he)
        exact mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr (mono hi hs he))
            (sub_nonpos.mpr he)
    unfold g at hm
    change p t ≤ (f t - c) ^ 2
    unfold p
    linarith only [mul_nonneg hd hm, sq_nonneg (f t - c - d * (t - s))]

theorem residual_lower (h : a < b) (d : Bin → ℝ) (hd : ∀ i, 0 ≤ d i)
        (hmid : ∀ i, d i * sourcePDF
            (Shape.Q a b ((rankMesh.l i + rankMesh.r i) / 2)) ≤ mass a b) :
        (∑ i, rankMesh.m.w i ^ 3 * d i ^ 2 / 12) ≤ rankMesh.residual (Shape.Q a b) := by
    rw [Mesh.residual_eq _ (Q_profile h)]
    apply Finset.sum_le_sum
    intro i _
    obtain ⟨hl, hlt, hr⟩ := rankMesh.inside i
    rw [Mesh.bin, uniform, Measure.restrict_restrict_of_subset (Ioc_subset_Ioc hl hr),
        ← intervalIntegral.integral_of_le hlt.le]
    exact variance_integral hl hr hlt h _ _ (hd i) (hmid i)

/-- Chords of the height curve are lower bounds in probability coordinates. -/
theorem height_chord {x y z t : ℝ} (p : t ∈ Icc (0 : ℝ) 1)
        (m : F z = (1 - t) * F x + t * F y) :
        (1 - t) * (-L x) + t * (-L y) ≤ -L z := by
    have u := mul_nonneg (sub_nonneg.mpr p.2) (bend_nn z x)
    have v := mul_nonneg p.1 (bend_nn z y)
    unfold bend at u v
    linarith only [u, v, congrArg (fun q => z * q) m]

/-- The tangent at any proposed point suffices for the midpoint test.
No numerical inverse of the distribution function is used in this test. -/
theorem midpoint_test (h : a < b) {t z d : ℝ} (ht : t ∈ Icc (0 : ℝ) 1)
        (hd : 0 ≤ d)
        (p : d * (sourcePDF z - z * (F a + t * mass a b - F z) / 25) ≤ mass a b) :
        d * sourcePDF (Shape.Q a b t) ≤ mass a b := by
    have e := bend_nn z (Shape.Q a b t)
    rw [bend, L, L, Q_prob h, clip_id ht] at e
    exact (mul_le_mul_of_nonneg_left (by linarith only [e]) hd).trans p

abbrev Interior := Fin 1023

def priceSum (e : Bin → ℝ) (x y : ℝ) (u : Interior → ℝ) :=
    e 0 * x - e (Fin.last 1023) * y +
        ∑ i : Interior, (e i.succ - e i.castSucc) * u i

private theorem parts (e : Bin → ℝ) (f : ℝ → ℝ) :
        (∑ i, e i * (f (rankMesh.l i) - f (rankMesh.r i))) =
        priceSum e (f 0) (f 1) (fun i => f (rankMesh.r i.castSucc)) := by
    have a : rankMesh.l 0 = 0 := rank_zero
    have b : rankMesh.r (Fin.last 1023) = 1 := rank_1024
    have c (i : Interior) : rankMesh.l i.succ = rankMesh.r i.castSucc := rfl
    simp only [mul_sub, Finset.sum_sub_distrib]
    rw [Fin.sum_univ_succ (fun i => e i * f (rankMesh.l i)),
        Fin.sum_univ_castSucc (fun i => e i * f (rankMesh.r i)), a, b]
    simp only [c, priceSum, sub_mul, Finset.sum_sub_distrib]
    ring

theorem mixed_lower (h : a < b) (e : Bin → ℝ) (u : Interior → ℝ)
        (inc : ∀ i : Interior, e i.castSucc ≤ e i.succ)
        (lo : ∀ i : Interior, u i ≤ -L (Shape.Q a b (rankMesh.r i.castSucc))) :
        priceSum e (-L a) (-L b) u ≤ mass a b *
            ∑ i, rankMesh.m.w i * (e i * rankMesh.avg (Shape.Q a b) i) := by
    have m : 0 < mass a b := source_Ioo h
    rw [bin_mean_eq h, Finset.mul_sum]
    have step (i : Bin) : mass a b * (rankMesh.m.w i * (e i * binMean a b i)) =
            e i * (-L (Shape.Q a b (rankMesh.l i)) + L (Shape.Q a b (rankMesh.r i))) := by
        rw [binMean, ← mul_assoc, mul_left_comm, mul_div_cancel₀ _
            (mul_pos m (rankMesh.m.pos i)).ne']
        ring
    have p := parts e (fun t => -L (Shape.Q a b t))
    simp only [Q_zero h, Q_one h, sub_neg_eq_add] at p
    simp only [step, p]
    exact add_le_add le_rfl (Finset.sum_le_sum fun i _ =>
        mul_le_mul_of_nonneg_left (lo i) (sub_nonneg.mpr (inc i)))

def priceMean (e : Bin → ℝ) := ∑ i, rankMesh.m.w i * e i

def priceSquare (e : Bin → ℝ) := ∑ i, rankMesh.m.w i * e i ^ 2

private theorem centered_eq (l r : Side Bin) (X : Bin → ℝ) :
        let m := rankMesh.m
        let k := 0.04 + l.k + r.k
        let e i := l.e i + r.e i
        centeredCost m l r X =
            0.04 * m.scatter X - (0.0064 * m.scatter X + priceSquare e -
                0.16 * ((∑ i, m.w i * (e i * X i)) - m.mean X * priceMean e)) / (4 * k) := by
    intro m k e
    simp only [centeredCost, Weights.scatter, priceSquare, priceMean, Finset.sum_div,
        Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    simp only [Weights.center, k, m, e]
    ring

/-- Scalar comparison at a band. The height test estimates only the
cross term. The midpoint test bounds the remaining rank variance. -/
def bandValue (p k m first second mean square mixed residual : ℝ) :=
    let μ := first / m
    let v := second - m * μ ^ 2
    p * μ - 25 * p ^ 2 / (4 * m) + 0.04 * v -
        (0.0064 * v + m * square - 0.16 * (mixed - first * mean)) / (4 * k) +
        0.0016 * (1 / k - 1 / 1.01) * m * residual

theorem band_mono {p k m first second mean square x y u v : ℝ}
        (hk : k ∈ Ioc (0 : ℝ) 1.01) (hm : 0 ≤ m) (h : x ≤ y) (e : u ≤ v) :
        bandValue p k m first second mean square x u ≤
            bandValue p k m first second mean square y v := by
    have k1 : 0 ≤ 1 / k - 1 / 1.01 :=
        sub_nonneg.mpr (one_div_le_one_div_of_le hk.1 hk.2)
    have k2 := hk.1
    unfold bandValue
    dsimp only
    apply add_le_add _ (mul_le_mul_of_nonneg_left e (by positivity))
    apply sub_le_sub le_rfl
    apply div_le_div_of_nonneg_right _ (by positivity)
    linarith only [h]

private theorem band_eq (h : a < b) (l r : Side Bin) :
        let X := rankMesh.avg (Shape.Q a b)
        let e i := l.e i + r.e i
        bandValue (l.mean + r.mean) (0.04 + l.k + r.k) (mass a b)
            (L b - L a) (J b - J a) (priceMean e) (priceSquare e)
            (mass a b * ∑ i, rankMesh.m.w i * (e i * X i))
            (rankMesh.residual (Shape.Q a b)) = rankCost l r a b := by
    intro X e
    have m : 0 < mass a b := source_Ioo h
    have u : L b - L a = mass a b * rankMesh.m.mean X := by
        unfold X
        rw [Mesh.mean _ (Q_profile h).int]
        exact (first_moment h).symm
    have v : J b - J a = mass a b * (rankMesh.m.scatter X +
            rankMesh.residual (Shape.Q a b) + rankMesh.m.mean X ^ 2) := by
        unfold X
        rw [Mesh.scatter_loss _ (Q_profile h), Mesh.mean _ (Q_profile h).int, sub_add_cancel]
        exact (second_moment h).symm
    rw [rankCost_eq _ _ h, unary, centered_eq, bandValue, u, v, mul_div_cancel_left₀ _ m.ne']
    simp only [X, e, residualRate, div_mul_eq_div_div]
    ring

theorem band_lower (h : a < b) (l r : Side Bin)
        (hk : 0.04 + l.k + r.k ∈ Ioc (0 : ℝ) 1.01)
        (d : Bin → ℝ) (u : Interior → ℝ)
        (inc : ∀ i : Interior, l.e i.castSucc + r.e i.castSucc ≤ l.e i.succ + r.e i.succ)
        (lo : ∀ i : Interior, u i ≤ -L (Shape.Q a b (rankMesh.r i.castSucc)))
        (hd : ∀ i, 0 ≤ d i)
        (hmid : ∀ i, d i * sourcePDF
            (Shape.Q a b ((rankMesh.l i + rankMesh.r i) / 2)) ≤ mass a b) :
        let e i := l.e i + r.e i
        bandValue (l.mean + r.mean) (0.04 + l.k + r.k) (mass a b)
            (L b - L a) (J b - J a) (priceMean e) (priceSquare e)
            (priceSum e (-L a) (-L b) u) (∑ i, rankMesh.m.w i ^ 3 * d i ^ 2 / 12)
            ≤ rankCost l r a b := by
    intro e
    exact (band_mono hk (source_Ioo h).le (mixed_lower h e u inc lo)
        (residual_lower h d hd hmid)).trans_eq (band_eq h l r)

end
end Witsenhausen.Anchor.Discharge.ShapeCert