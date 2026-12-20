import Discharge.SecondProjection
import Discharge.ProjectionOuter

/-! Third exterior projection. Use the same coincident trial for both outgoing
populations. The part of the incoming history before the earlier cut pays a
separate Gaussian tail charge at the larger distance δ + 10. -/

namespace Witsenhausen.Anchor.Discharge.ThirdProjection

open MeasureTheory Set Real ProjectionOuter SecondProjection
open scoped ENNReal

noncomputable section

set_option maxHeartbeats 1200000
set_option maxRecDepth 4096

abbrev Fine (q : Slice) (t d : ℝ) :=
    Projection Level.third q (some (t,d)) 1.915 5.25 0.395 (5/64) 0.0107 0.0407 (92/512)

abbrev Sharp (q : Slice) (t d : ℝ) :=
    Projection Level.third q (some (t,d)) 2.5 5.5 0.362 (4/64) 0.007 0.0405 (91/512)

def extraCost (δ H : ℝ) := 2.51*Q 4 + (δ+10)^2*H*Q (δ+5)

theorem split_cost {q : Slice} {t d w V δ D H : ℝ}
        (hm : 0 < localMass q) (hv : 0 ≤ V) (hd : 0 ≤ δ)
        (hl : q.mean-q.l ∈ Icc (0:ℝ) 1) (hH : H ≤ 10^12)
        (hs : 1 ≤ H * survival q.b)
        {n : ℕ} (hn : 0 < n) {T : ℕ → ℝ} (hT : ∀ i < n, 0 ≤ T i) (F : ℝ) :
        let z := q.mean + δ
        let cost := bill (localMass q) (survival q.b) w V δ n T +
            survival q.b * (overhead δ D w H + extraCost δ H)
        0 ≤ cost ∧
        (∫⁻ y, ENNReal.ofReal (trialCost q (some (t,d)) w V z z D (δ+10) F y)) ≤
            ENNReal.ofReal cost := by
    intro z cost
    let B := survival q.b
    let M := H*B
    let g (y : ℝ) := distant B M (δ+10) (y-z)
    have bp := surv_pos q.b
    have mp : 0 ≤ M := zero_le_one.trans hs
    have f := distant_int (D := δ+10) bp.le mp
    have ig : Integrable g := f.1.comp_sub_right _
    have ng (y : ℝ) : 0 ≤ g y := f.2.2 _
    have e : ∫ y, g y = B * extraCost δ H := by
        unfold g
        rw [integral_sub_right_eq_self,f.2.1,show δ+10-5 = δ+5 by ring]
        unfold extraCost M
        ring
    have nn : 0 ≤ B * extraCost δ H := e ▸ integral_nonneg ng
    obtain ⟨i,j⟩ := trial_bound (w := w) (D := D) hm hv hd hl hH hs hn hT (δ+10) F
    unfold cost
    rw [mul_add,← add_assoc]
    refine ⟨add_nonneg i nn,?_⟩
    rw [ENNReal.ofReal_add i nn,← e,ofReal_integral_eq_lintegral_ofReal ig (.of_forall ng)]
    refine le_trans ?_ (add_le_add j le_rfl)
    rw [← lintegral_add_right' _ (ig.aestronglyMeasurable.aemeasurable.ennreal_ofReal)]
    apply lintegral_mono
    intro y
    refine le_trans (ENNReal.ofReal_le_ofReal ?_) ENNReal.ofReal_add_le
    have b : firstMass q.b z z = B := by
        simp only [firstMass, if_true, nearMass, farMass, B,
            source_Ioo (show q.b < q.b+7 by linarith),
            source_Ioi, survival_eq, sub_add_cancel]
    have a : source.real (Ioo t q.a) ≤ source.real (Iio q.a) :=
        measureReal_mono Ioo_subset_Iio_self
    have r := remote_bound (D := δ+10) le_rfl bp.le
        (measureReal_le_one.trans hs : source.real (Iio t) ≤ H*survival q.b)
        (mul_le_mul_of_nonneg_right hH bp.le) (y-z)
    have m : remote (source.real (Ioo t q.a)) B D (y-z) ≤
            remote (source.real (Iio q.a)) B D (y-z) := by
        unfold remote
        split
        · exact mul_le_mul_of_nonneg_left (max_le_max le_rfl
              (mul_le_mul_of_nonneg_right a (phi_pos _).le)) (by positivity)
        exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right a (phi_pos _).le)
            (sq_nonneg _)
    simp only [trialCost, backCost, b, g, M, B, z] at m ⊢
    unfold z at r
    linarith only [m,r]

/-- A reusable real inequality for a coincident trial. The credit G and grid
correction J are in units of the source mass above the cut. -/
theorem score {q : Slice} {t d : ℝ} {r u W M N lam v lo hi δ H G β J : ℝ}
        {n g : ℕ} {T A : ℕ → ℝ}
        (earlier : Earlier q.a q.c t d)
        (p : Projection Level.third q (some (t,d)) r u W M N lam v) (hb : 0 ≤ q.b)
        (bin : q.mean-q.c ∈ Icc lo hi) (hlo : 0 ≤ lo) (hhi : hi ≤ 1) (hw : lo < W)
        (hd : W-lo ≤ δ) (hg : 10 ≤ δ+5.168)
        (hH : H ≤ 10^12) (hs : 1 ≤ H * survival q.b)
        (hn : 0 < n) (hT : ∀ i < n, 0 ≤ T i)
        (hβ : 0 ≤ β)
        (credit : ENNReal.ofReal (survival q.b*G + β*q.h) ≤
            ∫⁻ y, ENNReal.ofReal (gain q (W-lo) hi (varianceCap W N lo hi) β y))
        (check : gridCheck (q.u-q.b) q.h g A)
        (lower : move q.b (q.b+knot g) - move (q.b+knot g) (q.b+knot g) +
            survival q.b*J ≤ ∑ i ∈ Finset.range g, A i * weight q.b i) :
        let V := varianceCap W N lo hi
        let y := q.mean + δ - q.b
        let z := knot g
        let m := Excess.mean q.b - q.b
        survival q.b * ((z-y)*(z+y-2*m)/25 + G + J -
            overhead δ (δ+5.168) (W-lo) H - extraCost δ H - 256/104857600) ≤
            move (q.b+z) (q.b+z) + bill (localMass q) (survival q.b) (W-lo) V δ n T := by
    intro V y z m
    have h := p.eligible
    have bp : 0 < survival q.b := Anchor.source_Ioi _
    have hm : 0 < localMass q := Anchor.source_Ioo h.ordered
    have hv : 0 ≤ V := by
        refine le_min ?_ (mul_nonneg (sub_nonneg.mpr hw.le) (hlo.trans
            (bin.1.trans bin.2)))
        linarith only [h.var_nn, p.moments.sq, pow_le_pow_left₀ hlo bin.1 2]
    have hl : q.mean-q.l ∈ Icc (0:ℝ) 1 := by
        rw [← p.start]
        exact ⟨hlo.trans bin.1, bin.2.trans hhi⟩
    have b := comparison p hb (by simp [earlier.2.2]) bin hlo hw hd hg (e := 0) (by simp) hβ check
    simp only [ProjectionOuter.movement, add_zero, sub_self] at b
    have f := split_cost (t := t) (d := d) (D := δ+5.168) (w := W-lo) hm hv
        (show 0 ≤ δ by linarith) hl hH hs hn hT (δ-(W-lo))
    obtain ⟨hnn,hcost⟩ := f
    change _ ≤ _ + ∫⁻ y, ENNReal.ofReal (trialCost q (some (t,d)) (W-lo) V
        (q.mean+δ) (q.mean+δ) (δ+5.168) (δ+10) (δ-(W-lo)) y) at b
    have e := (add_le_add (le_refl _) credit).trans (b.trans (add_le_add (le_refl _) hcost))
    rw [← ENNReal.ofReal_mul hβ, ← ENNReal.ofReal_add (move_nonnegative hb _)
        (mul_nonneg hβ h.risk_nn), ← ENNReal.ofReal_add
        (add_nonneg (move_nonnegative hb _) (mul_nonneg hβ h.risk_nn)) hnn] at e
    have l := (ENNReal.ofReal_le_ofReal_iff (add_nonneg (add_nonneg (move_nonnegative hb _)
        (mul_nonneg hβ h.risk_nn)) hnn)).mp (ENNReal.ofReal_add_le.trans e)
    unfold sourceFloor at l
    change _ - survival q.b * _ + _ ≤ _ at l
    unfold m y z
    unfold move at l lower ⊢
    linarith only [l, lower,
        congrArg (fun x => 2*(knot g-(q.mean+δ-q.b))*x) (first_moment hb)]


/-- A quantized trial with an affine bound on the coefficient of the variance.
The two endpoints correspond to mean shifts M and zero respectively. -/
structure Trial (W M δ A B C F : ℝ) where
    n : ℕ
    levels : ℕ → ℕ
    count : 0 < n
    bound : ∀ m b θ V, 0 ≤ m → 0 ≤ b → θ ∈ Icc (0:ℝ) M → 0 ≤ V →
        bill m b (W-θ) V δ n (pos ∘ levels) ≤ m*(A+V*(B+C*(M-θ))) + b*F

def trialOf {u v n d a b c f : ℕ} {W M δ A B C F : ℝ}
        (T : ℕ → ℕ) (hn : 0 < n) (hu : 0 < u) (hv : u ≤ v)
        (ok : within T n d v = true) (h : valid T n d a f = true)
        (l : validSlope T n d u b = true) (r : validSlope T n d v c = true)
        (he : pos d = δ) (hw : pos v = W) (hl : pos u ≤ W-M) (hs : pos u < W)
        (ha : a/(10^9:ℝ) ≤ A) (hf : f/(10^9:ℝ) ≤ F)
        (hb : b/(10^9:ℝ)-C*(M-W+pos u) ≤ B)
        (hc : c/(10^9:ℝ) ≤ B+C*M) :
        Trial W M δ A B C F := by
    refine ⟨n,T,hn,?_⟩
    intro m x θ V hm hx ht hV
    let y := θ/(W-pos u)
    have e : 0 < W-pos u := sub_pos.mpr hs
    have h₁ : 0 ≤ y := div_nonneg ht.1 e.le
    have h₂ : 0 ≤ 1-y := sub_nonneg.mpr ((div_le_one e).mpr (by linarith [ht.2]))
    have hy : y*(W-pos u) = θ := div_mul_cancel₀ _ e.ne'
    have p : 0 < pos u := by unfold pos; positivity
    have w := bill_bound hu hv (within_spec ok) h₁ h₂ (by ring)
        (show 0 < W-θ by linarith [ht.2]) (by rw [hw]; linarith only [hy]) hm hx hV
    rw [he] at w
    obtain ⟨t,k⟩ := valid_spec hn h
    have j := slope_spec hn hu l
    have i := slope_spec hn (hu.trans_le hv) r
    apply w.trans
    refine add_le_add (mul_le_mul_of_nonneg_left
        (add_le_add (t.trans ha) (mul_le_mul_of_nonneg_left ?_ hV)) hm)
        (mul_le_mul_of_nonneg_left (k.trans hf) hx)
    linarith only [mul_le_mul_of_nonneg_left j h₁,mul_le_mul_of_nonneg_left i h₂,
        mul_le_mul_of_nonneg_left hb h₁,mul_le_mul_of_nonneg_left hc h₂,
        congrArg (fun z => C*z) hy]

def RemoteBound (b δ W E : ℝ) : Prop :=
    ∃ H, H ≤ 10^12 ∧ 1 ≤ H*survival b ∧
        ∀ w ≤ W, overhead δ (δ+5.168) w H + extraCost δ H + 256/104857600 ≤ E

theorem remote_estimate {b δ H E : ℝ} {i j a : ℕ}
        (hb : b ≤ cut i) (hi : 20000 ≤ i) {m : ℕ} (h : 1 ≤ H*unit m) (hm : m ≤ qLo i)
        (hp : 0 ≤ H) (hh : H ≤ 10^12) (hd : δ ∈ Icc (6.55:ℝ) 9)
        (hj : 20000 ≤ j) (hz : pos j ≤ δ+0.168) (hk : qHi j ≤ a)
        (he : 2*2.51*0.000032 + 15^2*H*unit a + 10^2*0.000000001 +
            19^2*H*unit 2 + 256/104857600 ≤ E) :
        RemoteBound b δ 0.4 E := by
    refine ⟨H,hh,h.trans (mul_le_mul_of_nonneg_left ?_ hp),?_⟩
    · apply le_trans _ (surv_anti hb)
      rw [survival_eq,cut_eq]
      exact le_trans (by unfold unit; gcongr) (tail_lo hi)
    intro w hw
    have r := tiny_tail (t := 4) (j := 80000) (a := 32000000000000)
        (by norm_num [pos]) (by decide) (by decide +kernel)
    have s := tiny_tail (t := δ+5.168-5) (by linarith only [hz]) hj hk
    have t := tiny_tail (t := δ-w) (j := 120000) (a := 1000000000)
        (by norm_num [pos]; linarith [hd.1]) (by decide) (by decide +kernel)
    have v := tiny_tail (t := δ+5) (j := 200000) (a := 2)
        (by norm_num [pos]; linarith [hd.1]) (by decide) (by decide +kernel)
    have sq (x y : ℝ) (l : 0 ≤ x) (m : x ≤ y) := pow_le_pow_left₀ l m 2
    have a₁ := sq (δ+5.168) 15 (by linarith [hd.1]) (by linarith [hd.2])
    have a₂ := sq (δ+1) 10 (by linarith [hd.1]) (by linarith [hd.2])
    have a₃ := sq (δ+10) 19 (by linarith [hd.1]) (by linarith [hd.2])
    unfold overhead extraCost
    unfold unit at r t v s he
    linarith only [r,he,mul_le_mul_of_nonneg_left s
        (show 0 ≤ (δ+5.168)^2*H by positivity),mul_le_mul_of_nonneg_left t (sq_nonneg (δ+1)),
        mul_le_mul_of_nonneg_left v (show 0 ≤ (δ+10)^2*H by positivity),
        mul_le_mul_of_nonneg_right a₁ (show 0 ≤ H*(a:ℝ) by positivity),
        a₂,mul_le_mul_of_nonneg_right a₃ hp]

theorem early_remote {b δ : ℝ} (hb : b ≤ 23) (hd : δ ∈ Icc (7.25:ℝ) 9) :
        RemoteBound b δ 0.4 0.00019 := by
    apply remote_estimate (i := 92000) (j := 148000) (H := 500000) (a := 70000)
        (m := 2000000000000)
    · norm_num [cut]
      exact hb
    · decide
    · norm_num [unit]
    · decide +kernel
    · norm_num
    · norm_num
    · exact ⟨by linarith [hd.1],hd.2⟩
    · decide
    · norm_num [pos]
      linarith [hd.1]
    · decide +kernel
    · norm_num [unit]

theorem outer_remote {b δ : ℝ} (hb : b ≤ 31) (hd : δ ∈ Icc (7.75:ℝ) 9) :
        RemoteBound b δ 0.4 0.0015 := by
    apply remote_estimate (i := 124000) (j := 158000) (H := 4000000000) (a := 1400)
        (m := 250000000)
    · norm_num [cut]
      exact hb
    · decide
    · norm_num [unit]
    · decide +kernel
    · norm_num
    · norm_num
    · exact ⟨by linarith [hd.1],hd.2⟩
    · decide
    · norm_num [pos]
      linarith [hd.1]
    · decide +kernel
    · norm_num [unit]


/-- Shift the *left* endpoint of the source window. This keeps the exponent
in the growth estimate at most one even when the right cut approaches 31. -/
theorem growth {x y : ℝ} (hx : 5 ≤ x) (hy : y ≤ 23) (h : x ≤ y)
        (hd : y-x ≤ 1.125) : survival x ≤ survival y * (1+2*(y-x)) := by
    have p := le_of_deriv_Icc (F := fun t => survival t * exp (t-x)) h
        (fun t _ _ => (SeventhTest.survival_deriv t).mul
            ((hasDerivAt_id' t).sub_const x).exp) (fun t ht ty => by
                have hp : 0 < t := by linarith
                have e := Excess.mean_le hp
                rw [le_div_iff₀ hp] at e
                have m : Excess.mean t ≤ 25 := by
                    apply le_of_mul_le_mul_right _ hp
                    linarith only [e,mul_nonneg (sub_nonneg.mpr (hx.trans ht))
                        (sub_nonneg.mpr (ty.trans hy)),ty,hy]
                have d := mul_le_mul_of_nonneg_left m (surv_pos t).le
                rw [first_moment hp.le] at d
                linarith only [mul_le_mul_of_nonneg_right d (exp_pos (t-x)).le])
    simp only [sub_self, exp_zero, mul_one] at p
    exact p.trans (mul_le_mul_of_nonneg_left
        (Price.exp_slope (sub_nonneg.mpr h) (by norm_num) hd (by exp_bound)) (surv_pos y).le)

theorem ratio_upper {q : Slice} {R x j g : ℝ}
        (hpos : 0 < q.a) (ha : q.a < q.b) (hb : q.b ≤ j) (hg : q.b-q.a ≤ g+x)
        (hp : x ∈ Icc (0:ℝ) 1.125) (h₀ : 6.125 ≤ j-g) (h₁ : j-g ≤ 23)
        (hr : survival (j-g) ≤ (R+1)*survival j) :
        ratio q ≤ R+2*(R+1)*x := by
    have u := growth (x := j-g-x) (y := j-g) (by linarith [hp.2]) h₁
        (by linarith [hp.1]) (by linarith [hp.2])
    have v := ratio_shift (x := q.a) (y := j-(q.b-q.a))
        (s := q.b-q.a) hpos (by linarith) (sub_nonneg.mpr ha.le)
    rw [sub_add_cancel, add_sub_cancel] at v
    have w := surv_anti (show j-g-x ≤ j-(q.b-q.a) by linarith)
    have e : survival (j-(q.b-q.a)) ≤ (R+1)*survival j*(1+2*x) := by
        rw [show j-g-(j-g-x) = x by ring] at u
        exact w.trans (u.trans (mul_le_mul_of_nonneg_right hr (by linarith [hp.1])))
    rw [ratio,div_le_iff₀ (surv_pos _),localMass,source_Ioo ha]
    rw [← survival_eq,← survival_eq]
    apply le_of_mul_le_mul_left _ (surv_pos j)
    linarith only [v,mul_le_mul_of_nonneg_right e (surv_pos q.b).le]

/-- A partial grid step at the tip of the cone is paid for with a linear
term. Summing its weights only requires the first moment of the tail. -/
theorem tilted_cone {q : Slice} {z : ℝ} {n : ℕ} (hb : 0 < q.b)
        (hz : knot n ≤ z) (hp : z^2 ≤ 25*q.price) :
        let A := fun i => parabola n i + 2*(z-knot n)/25*(knot n-knot i)
        gridCheck (q.u-q.b) q.h n A ∧
        move q.b (q.b+knot n) - move (q.b+knot n) (q.b+knot n) +
            survival q.b * (2*(z-knot n)/25*(knot n-(Excess.mean q.b-q.b))) ≤
            ∑ i ∈ Finset.range n, A i * weight q.b i := by
    intro A
    constructor
    · intro i hi
      left
      have a : knot i ≤ knot n := by unfold knot; gcongr
      change A i ≤ cone 0 q.price (knot i)
      rw [cone,sub_zero,abs_of_nonneg (by unfold knot; positivity : 0 ≤ knot i)]
      have b := pow_le_pow_left₀ (sub_nonneg.mpr (a.trans hz))
          (le_max_of_le_right (sub_le_sub (Real.le_sqrt_of_sq_le hp) (le_refl (knot i)))
              : z-knot i ≤ max 0 (√(25*q.price)-knot i)) 2
      unfold A parabola
      linarith only [b,sq_nonneg (z-knot n)]
    have j : 0 ≤ excessCall (q.b+knot n) := by
        have h : 0 < q.b+knot n := by unfold knot; positivity
        rw [excessCall,sourcePDF,pdf_eq,survival_eq]
        linarith only [mul_Q_le (show 0 < (q.b+knot n)/5 by positivity)]
    simp_rw [A,add_mul, mul_assoc (2*(z-knot n)/25),Finset.sum_add_distrib,
        ← Finset.mul_sum,linear_sum]
    apply add_le_add (quadratic_sum _ _)
    unfold excessCall at j ⊢
    linarith only [mul_nonneg (sub_nonneg.mpr hz) j,
        congrArg (fun v => (z-knot n)*v) (first_moment hb.le)]


/-- At the shortest length and largest mean the saving must be strict. The
other two inequalities compare the slopes in the two adverse directions. -/
def Margin (Z z Y M N K A B C F E m e R : ℝ) : Prop :=
    Y ≤ Z ∧
    e+E+F+R*(A+(N-M^2)*B) <
        (Z-Y)*(Z+Y-2*m)/25 + 2*(z-Z)/25*(Z-m) ∧
    R*(2*M*B+N*C) ≤ (2*(Y-m)-M)/25 ∧
    2*(R+1)*(A+N*(B+C*M)) ≤ (2*(Y-m)-2*M-K)/25

theorem strict {Z z Y M N K A B C F E m e R θ x V l r : ℝ}
        (h : Margin Z z Y M N K A B C F E m e R)
        (ht : θ ∈ Icc (0:ℝ) M) (hx : x ∈ Icc (0:ℝ) K)
        (hv : V ∈ Icc (0:ℝ) (N-θ^2)) (hl : l ≤ m)
        (hr : r ≤ R+2*(R+1)*x) (hz : Z ≤ z)
        (ha : 0 ≤ A) (hb : 0 ≤ B) (hc : 0 ≤ C) (hp : 0 ≤ R) :
        let y := Y-(M-θ)-x
        e+E+F+r*(A+V*(B+C*(M-θ))) <
            (Z-y)*(Z+y-2*l)/25+2*(z-Z)/25*(Z-l) := by
    intro y
    obtain ⟨hy,a,b,c⟩ := h
    have u := sub_nonneg.mpr ht.2
    have v := hx.1
    have w := ht.1
    have k := hv.1
    have j : V ≤ N := by linarith [hv.2,sq_nonneg θ]
    have t : A+V*(B+C*(M-θ)) ≤ A+(N-M^2)*B+(2*M*B+N*C)*(M-θ) := by
        linarith only [mul_le_mul_of_nonneg_right hv.2 hb,
            mul_le_mul_of_nonneg_right j (mul_nonneg hc u),mul_nonneg hb (sq_nonneg (M-θ))]
    have d : A+V*(B+C*(M-θ)) ≤ A+N*(B+C*M) := by
        linarith only [mul_le_mul_of_nonneg_right j (add_nonneg hb (mul_nonneg hc u)),
            mul_nonneg (k.trans j) (mul_nonneg hc w)]
    have f := mul_le_mul_of_nonneg_right hr
        (show 0 ≤ A+V*(B+C*(M-θ)) by positivity)
    have g : 0 ≤ z-y := by unfold y; linarith
    have i := mul_nonneg g (sub_nonneg.mpr hl)
    unfold y at i ⊢
    linarith only [a,mul_le_mul_of_nonneg_right b u,mul_le_mul_of_nonneg_right c v,
        f,i,mul_le_mul_of_nonneg_left t hp,
        mul_le_mul_of_nonneg_left d (show 0 ≤ 2*(R+1)*x by positivity),
        mul_nonneg w u,mul_nonneg w v,mul_nonneg (sub_nonneg.mpr hx.2) v]


theorem exclude {q : Slice} {t d r u W M N lam v δ A B C F E z L K : ℝ}
        {n i j m e a shift gap : ℕ}
        (earlier : Earlier q.a q.c t d)
        (p : Projection Level.third q (some (t,d)) r u W M N lam v)
        (len : q.b-q.c-L ∈ Icc (0:ℝ) K)
        (price : z^2 ≤ 25*q.price)
        (trial : Trial W M δ A B C F)
        (remote : RemoteBound q.b δ 0.4 E)
        (cell : q.b ∈ Icc (cut i) (cut j))
        (hi : 20000 ≤ i) (hj : 20000+gap ≤ j)
        (data : Row i j m e a shift gap)
        (geo : M < W ∧ W ≤ 0.4 ∧ 7 ≤ δ ∧ 0 ≤ A ∧ 0 ≤ B ∧ 0 ≤ C ∧ K ≤ 1.125 ∧
            knot n ≤ z ∧ cut shift ≤ knot n ∧ 4.1875+L ≤ cut gap ∧
            6.125 ≤ cut j-cut gap ∧ cut j-cut gap ≤ 23)
        (pass : Margin (knot n) z (δ+M-L) M N K A B C F E
            (m / 10^6) (e / 10^6) (a / 10)) : False := by
    let θ := q.mean-q.c
    let x := q.b-q.c-L
    let V := varianceCap W N θ θ
    obtain ⟨hw,hW,hd,ha,hb,hc,hK,hz,hshift,hgap,j₀,j₁⟩ := geo
    obtain ⟨H,hH,s,rem⟩ := remote
    have b₀ := Spacing.at_least hi
    have b : 0 < q.b := by linarith [cell.1]
    have bp := surv_pos q.b
    have mp : 0 < localMass q := Anchor.source_Ioo p.eligible.ordered
    have hθ : θ ∈ Icc (0:ℝ) M := by
        refine ⟨?_,p.moments.mean⟩
        unfold θ
        rw [p.start]
        exact sub_nonneg.mpr p.eligible.average.1
    have hV : V ∈ Icc (0:ℝ) (N-θ^2) := by
        refine ⟨le_min ?_ (mul_nonneg (by linarith [hθ.2]) hθ.1),min_le_left _ _⟩
        unfold θ
        linarith only [p.moments.sq,p.eligible.var_nn]
    have row := row_spec hi hj data
    have mean := moment_upper (by linarith : 0 < cut i) cell.1 row.1
    have tail := tail_move b₀ cell.1 (by unfold cut; positivity) hshift row.2.1
    have R := ratio_upper (q := q) (x := x)
        (by linarith [show 9.9375 ≤ q.a from p.region.1]) p.eligible.ordered cell.2
        (by unfold x; linarith [show q.c-q.a < 4.1875 from p.offset.2])
        ⟨len.1,len.2.trans hK⟩ j₀ j₁ row.2.2
    obtain ⟨grid,lower⟩ := tilted_cone b hz price
    have h := score (β := 0) (G := 0) (δ := δ) (lo := θ) (hi := θ)
        (T := pos ∘ trial.levels) earlier p b.le ⟨le_rfl,le_rfl⟩ hθ.1
        (by linarith [hθ.2]) (hθ.2.trans_lt hw) (by linarith [hθ.1]) (by linarith)
        hH s trial.count (by intro i _; unfold Function.comp pos; positivity)
        le_rfl (by simp) grid lower
    have f := trial.bound _ _ _ _ mp.le bp.le hθ hV.1
    have w := rem (W-θ) (by linarith [hθ.1])
    have y := strict pass hθ len hV mean R hz ha hb hc (by positivity)
    have g := mul_lt_mul_of_pos_left y bp
    have eq : survival q.b*ratio q = localMass q := mul_div_cancel₀ _ bp.ne'
    dsimp only at h g
    rw [show δ+M-L-(M-θ)-(q.b-q.c-L) = q.mean+δ-q.b by unfold θ; ring] at g
    unfold V at f g
    linarith only [g,f,h,tail,mul_le_mul_of_nonneg_left w bp.le,
        congrArg (fun z => z*(A+varianceCap W N θ θ*(B+C*(M-θ)))) eq]


private def earlyLongLevels := thresholds [
    86364, 89331, 90792, 91811, 92620, 93310, 93925, 94492,
    95030, 95552, 96068, 96590, 97128, 97696, 98311, 99001,
    99811, 100831, 102294, 105266]

private theorem earlyLong_base :
        valid earlyLongLevels 20 156000 40027 62172111 = true := by decide +kernel

private theorem earlyLong_low :
        validSlope earlyLongLevels 20 156000 6337 896532 = true := by decide +kernel

private theorem earlyLong_high :
        validSlope earlyLongLevels 20 156000 7900 1064971 = true := by decide +kernel

private def earlyLongTrial :
        Trial 0.395 (5/64) 7.8 0.000040027 0.000896586 0.002155330 0.062172111 :=
    trialOf earlyLongLevels (by decide) (by decide) (by decide) (by decide +kernel)
        earlyLong_base earlyLong_low earlyLong_high
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

theorem earlyLong (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : Fine q t d) (i : q.b ≤ 23) : q.b-q.c < 4.375 := by
    by_contra! h
    have len : q.b-q.c-4.375 ∈ Icc (0:ℝ) 1.125 :=
        ⟨sub_nonneg.mpr h,by linarith only [show q.b-q.c < 5.5 from p.length.2]⟩
    have pr : (4.109051:ℝ)^2 ≤ 25*q.price := by
        linarith only [p.floor,pow_le_pow_left₀ (show (0:ℝ) ≤ 4.375-92/512 by norm_num)
            (sub_le_sub h (le_refl _)) 2]
    have lo : 16.75 ≤ q.b := by
        linarith only [len.1,show 9.9375 ≤ q.a from p.region.1,
            show 2.5 < q.c-q.a from p.offset.1]
    have rem := early_remote i
        (δ := 7.8) (by norm_num)
    apply exclude (n := 262) (i := 67000) (j := 92000) (m := 1301018)
        (shift := 16375) (gap := 34250) (e := 3461) (a := 9182)
        e p len pr earlyLongTrial rem
    · norm_num [cut]
      constructor <;> linarith only [lo,i]
    · decide
    · decide
    · decide +kernel
    · norm_num [knot,cut]
    · norm_num [Margin,knot]

private def lateLongLevels := thresholds [
    99044, 101794, 103147, 104091, 104841, 105480, 106050, 106576,
    107074, 107558, 108036, 108519, 109018, 109544, 110114, 110754,
    111504, 112450, 113804, 116559]

private theorem lateLong_base :
        valid lateLongLevels 20 168500 1996 67082086 = true := by decide +kernel

private theorem lateLong_low :
        validSlope lateLongLevels 20 168500 6337 60244 = true := by decide +kernel

private theorem lateLong_high :
        validSlope lateLongLevels 20 168500 7900 73395 = true := by decide +kernel

private def lateLongTrial :
        Trial 0.395 (5/64) 8.425 0.000001996 0.000060249 0.000168279 0.067082086 :=
    trialOf lateLongLevels (by decide) (by decide) (by decide) (by decide +kernel)
        lateLong_base lateLong_low lateLong_high
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

theorem lateLong (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : Fine q t d) (i : 23 ≤ q.b) : q.b-q.c < 4.75 := by
    by_contra! h
    have hi : q.b ≤ 31 := by
        linarith only [show q.a ≤ 21.245 from p.region.2,
            show q.c-q.a < 4.1875 from p.offset.2,show q.b-q.c < 5.5 from p.length.2]
    have len : q.b-q.c-4.75 ∈ Icc (0:ℝ) 0.75 :=
        ⟨sub_nonneg.mpr h,by linarith only [show q.b-q.c < 5.5 from p.length.2]⟩
    have pr : (4.47634:ℝ)^2 ≤ 25*q.price := by
        linarith only [p.floor,pow_le_pow_left₀ (show (0:ℝ) ≤ 4.75-92/512 by norm_num)
            (sub_le_sub h (le_refl _)) 2]
    have rem := outer_remote hi
        (δ := 8.425) (by norm_num)
    apply exclude (n := 286) (i := 92000) (j := 124000) (m := 1002532)
        (shift := 17875) (gap := 35750) (e := 535) (a := 180965)
        e p len pr lateLongTrial rem
    · norm_num [cut]
      constructor <;> linarith only [i,hi]
    · decide
    · decide
    · decide +kernel
    · norm_num [knot,cut]
    · norm_num [Margin,knot]

private def sharpLongLevels := thresholds [
    90852, 93681, 95042, 95971, 96689, 97283, 97798, 98256,
    98673, 99061, 99425, 99772, 100105, 100430, 100748, 101062,
    101375, 101689, 102007, 102332, 102665, 103012, 103377, 103764,
    104182, 104640, 105155, 105750, 106468, 107397, 108760, 111593]

private theorem sharpLong_base :
        valid sharpLongLevels 32 160500 10657 76491444 = true := by decide +kernel

private theorem sharpLong_low :
        validSlope sharpLongLevels 32 160500 5990 263075 = true := by decide +kernel

private theorem sharpLong_high :
        validSlope sharpLongLevels 32 160500 7240 303766 = true := by decide +kernel

private def sharpLongTrial :
        Trial 0.362 (4/64) 8.025 0.000010657 0.000263076 0.000651057 0.076491444 :=
    trialOf sharpLongLevels (by decide) (by decide) (by decide) (by decide +kernel)
        sharpLong_base sharpLong_low sharpLong_high
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

theorem sharpLong (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (i : q.b ∈ Icc (22.3125:ℝ) 27.5)
        (_j : q.a ∈ Icc (14.875:ℝ) 19.1875) (_s : q.a-t ≤ 7.5) (l : q.b-q.c < 4.75)
        (p : Sharp q t d) : q.b-q.c < 4.4375 := by
    by_contra! h
    have len : q.b-q.c-4.4375 ∈ Icc (0:ℝ) 0.3125 :=
        ⟨sub_nonneg.mpr h,by linarith only [l]⟩
    have pr : (4.172613:ℝ)^2 ≤ 25*q.price := by
        linarith only [p.floor,pow_le_pow_left₀ (show (0:ℝ) ≤ 4.4375-91/512 by norm_num)
            (sub_le_sub h (le_refl _)) 2]
    have rem := outer_remote (show q.b ≤ 31 by linarith [i.2])
        (δ := 8.025) (by norm_num)
    rcases le_total q.b 26.6875 with u0|v0
    · apply exclude (n := 267) (i := 89250) (j := 106750) (m := 1028926)
          (shift := 16687) (gap := 34500) (e := 889) (a := 32171)
          e p len pr sharpLongTrial rem
      · norm_num [cut]
        constructor <;> linarith only [i.1,u0]
      · decide
      · decide
      · decide +kernel
      · norm_num [knot,cut]
      · norm_num [Margin,knot]
    apply exclude (n := 267) (i := 106750) (j := 110000) (m := 880273)
        (shift := 16687) (gap := 34500) (e := 335) (a := 42121)
        e p len pr sharpLongTrial rem
    · norm_num [cut]
      constructor <;> linarith only [v0,i.2]
    · decide
    · decide
    · decide +kernel
    · norm_num [knot,cut]
    · norm_num [Margin,knot]

private def earlyPriceLevels := thresholds [
    79566, 82543, 83950, 84893, 85609, 86190, 86682, 87112,
    87494, 87840, 88157, 88450, 88724, 88983, 89227, 89460,
    89683, 89897, 90103, 90303, 90498, 90687, 90873, 91054,
    91232, 91408, 91581, 91752, 91922, 92091, 92258, 92426,
    92593, 92760, 92928, 93096, 93266, 93437, 93611, 93786,
    93964, 94146, 94331, 94521, 94715, 94916, 95122, 95337,
    95559, 95792, 96037, 96295, 96570, 96864, 97181, 97527,
    97910, 98339, 98833, 99415, 100132, 101076, 102487, 105470]

private theorem earlyPrice_base :
        valid earlyPriceLevels 64 150500 83415 82304647 = true := by decide +kernel

private theorem earlyPrice_low :
        validSlope earlyPriceLevels 64 150500 6337 1712982 = true := by decide +kernel

private theorem earlyPrice_high :
        validSlope earlyPriceLevels 64 150500 7900 2021083 = true := by decide +kernel

private def earlyPriceTrial :
        Trial 0.395 (5/64) 7.525 0.000083415 0.001713081 0.003942432 0.082304647 :=
    trialOf earlyPriceLevels (by decide) (by decide) (by decide) (by decide +kernel)
        earlyPrice_base earlyPrice_low earlyPrice_high
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

theorem earlyPrice (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : Fine q t d) (i : q.b ≤ 23) : q.price < 0.78 := by
    by_contra! h
    have h₁ : 3.74165 ≤ q.b-q.c := by
        by_contra! h₀
        linarith only [pow_le_pow_left₀ (show 0 ≤ q.b-q.c by linarith [p.length.1]) h₀.le 2,
            p.eligible.price_upper,show q.base < 0.22 from p.risk,h]
    have len : q.b-q.c-3.74165 ∈ Icc (0:ℝ) 0.634 :=
        ⟨sub_nonneg.mpr h₁,by linarith only [earlyLong q t d e p i]⟩
    have pr : (4.41588:ℝ)^2 ≤ 25*q.price := by
        linarith only [h]
    have lo : 16 ≤ q.b := by
        linarith only [len.1,show 9.9375 ≤ q.a from p.region.1,
            show 2.5 < q.c-q.a from p.offset.1]
    have rem := early_remote i
        (δ := 7.525) (by norm_num)
    rcases le_total q.b 21.25 with u0|v0
    · apply exclude (n := 282) (i := 64000) (j := 85000) (m := 1347962)
          (shift := 17625) (gap := 31717) (e := 3080) (a := 3601)
          e p len pr earlyPriceTrial rem
      · norm_num [cut]
        constructor <;> linarith only [lo,u0]
      · decide
      · decide
      · decide +kernel
      · norm_num [knot,cut]
      · norm_num [Margin,knot]
    rcases le_total q.b 22.8125 with u1|v1
    · apply exclude (n := 282) (i := 85000) (j := 91250) (m := 1072366)
          (shift := 17625) (gap := 31717) (e := 870) (a := 5756)
          e p len pr earlyPriceTrial rem
      · norm_num [cut]
        constructor <;> linarith only [v0,u1]
      · decide
      · decide
      · decide +kernel
      · norm_num [knot,cut]
      · norm_num [Margin,knot]
    apply exclude (n := 282) (i := 91250) (j := 92000) (m := 1009604)
        (shift := 17625) (gap := 31717) (e := 602) (a := 6090)
        e p len pr earlyPriceTrial rem
    · norm_num [cut]
      constructor <;> linarith only [v1,i]
    · decide
    · decide
    · decide +kernel
    · norm_num [knot,cut]
    · norm_num [Margin,knot]

private def latePriceLevels := thresholds [
    95747, 98571, 99961, 100931, 101702, 102358, 102944, 103484,
    103996, 104492, 104984, 105481, 105993, 106533, 107119, 107776,
    108547, 109518, 110910, 113739]

private theorem latePrice_base :
        valid latePriceLevels 20 164000 4375 80414786 = true := by decide +kernel

private theorem latePrice_low :
        validSlope latePriceLevels 20 164000 6337 122499 = true := by decide +kernel

private theorem latePrice_high :
        validSlope latePriceLevels 20 164000 7900 148252 = true := by decide +kernel

private def latePriceTrial :
        Trial 0.395 (5/64) 8.2 0.000004375 0.000122508 0.000329533 0.080414786 :=
    trialOf latePriceLevels (by decide) (by decide) (by decide) (by decide +kernel)
        latePrice_base latePrice_low latePrice_high
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

theorem latePrice (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : Fine q t d) (i : 23 ≤ q.b) : q.price < 0.90 := by
    by_contra! h
    have hi : q.b ≤ 31 := by
        linarith only [show q.a ≤ 21.245 from p.region.2,
            show q.c-q.a < 4.1875 from p.offset.2,show q.b-q.c < 5.5 from p.length.2]
    have h₁ : 4.123 ≤ q.b-q.c := by
        by_contra! h₀
        linarith only [pow_le_pow_left₀ (show 0 ≤ q.b-q.c by linarith [p.length.1]) h₀.le 2,
            p.eligible.price_upper,show q.base < 0.22 from p.risk,h]
    have len : q.b-q.c-4.123 ∈ Icc (0:ℝ) 0.627 :=
        ⟨sub_nonneg.mpr h₁,by linarith only [lateLong q t d e p i]⟩
    have pr : (4.743416:ℝ)^2 ≤ 25*q.price := by
        linarith only [h]
    have rem := outer_remote hi
        (δ := 8.2) (by norm_num)
    apply exclude (n := 303) (i := 92000) (j := 124000) (m := 1002532)
        (shift := 18937) (gap := 33242) (e := 389) (a := 100618)
        e p len pr latePriceTrial rem
    · norm_num [cut]
      constructor <;> linarith only [i,hi]
    · decide
    · decide
    · decide +kernel
    · norm_num [knot,cut]
    · norm_num [Margin,knot]

private def sharpPriceLevels := thresholds [
    89562, 92464, 93878, 94854, 95620, 96264, 96830, 97343,
    97820, 98272, 98708, 99135, 99559, 99986, 100422, 100875,
    101352, 101866, 102432, 103076, 103842, 104819, 106234, 109139]

private theorem sharpPrice_base :
        valid sharpPriceLevels 24 158000 16801 82067756 = true := by decide +kernel

private theorem sharpPrice_low :
        validSlope sharpPriceLevels 24 158000 5990 395951 = true := by decide +kernel

private theorem sharpPrice_high :
        validSlope sharpPriceLevels 24 158000 7240 455799 = true := by decide +kernel

private def sharpPriceTrial :
        Trial 0.362 (4/64) 7.9 0.000016801 0.000395952 0.000957569 0.082067756 :=
    trialOf sharpPriceLevels (by decide) (by decide) (by decide) (by decide +kernel)
        sharpPrice_base sharpPrice_low sharpPrice_high
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

theorem sharpPrice (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (i : q.b ∈ Icc (22.3125:ℝ) 27.5)
        (j : q.a ∈ Icc (14.875:ℝ) 19.1875) (s : q.a-t ≤ 7.5) (l : q.b-q.c < 4.75)
        (p : Sharp q t d) : q.price < 0.85 := by
    by_contra! h
    have h₁ : 3.9685 ≤ q.b-q.c := by
        by_contra! h₀
        linarith only [pow_le_pow_left₀ (show 0 ≤ q.b-q.c by linarith [p.length.1]) h₀.le 2,
            p.eligible.price_upper,show q.base < 0.22 from p.risk,h]
    have len : q.b-q.c-3.9685 ∈ Icc (0:ℝ) 0.469 :=
        ⟨sub_nonneg.mpr h₁,by linarith only [sharpLong q t d e i j s l p]⟩
    have pr : (4.609772:ℝ)^2 ≤ 25*q.price := by
        linarith only [h]
    have rem := outer_remote (show q.b ≤ 31 by linarith [i.2])
        (δ := 7.9) (by norm_num)
    apply exclude (n := 295) (i := 89250) (j := 110000) (m := 1028926)
        (shift := 18437) (gap := 32624) (e := 534) (a := 28789)
        e p len pr sharpPriceTrial rem
    · norm_num [cut]
      constructor <;> linarith only [i.1,i.2]
    · decide
    · decide
    · decide +kernel
    · norm_num [knot,cut]
    · norm_num [Margin,knot]

namespace Short

open SecondProjection.Spacing

theorem drift_bound (x : ℝ) (hx : 0 < x) :
        drift x 0.395 (5/64) 0.0107 ≤ 0.0551*exp (x*0.386)-0.053 := by
    rcases le_total 6 x with h|h
    · apply (min_le_left _ _).trans
      have u : 10 ≤ exp (x*0.386) :=
          le_trans (show (10:ℝ) ≤ exp 2.316 by exp_bound)
              (exp_le_exp.mpr (by linarith))
      linarith
    apply (min_le_right _ _).trans
    rw [div_le_iff₀ (exp_pos _)]
    have p : 0.99 ≤ exp (-(0.0107/2)) := by exp_bound
    have j := one_le_exp (mul_nonneg hx.le (show (0:ℝ) ≤ 0.386 by norm_num))
    have r := mul_le_mul_of_nonneg_left p
        (show 0 ≤ 0.0551*exp (x*0.386)-0.053 by linarith)
    have k {c : ℝ} (a : exp (x*0.009) ≤ c) :
            exp (x*0.395) ≤ exp (x*0.386)*c := by
        rw [show x*0.395 = x*0.386+x*0.009 by ring, exp_add]
        exact mul_le_mul_of_nonneg_left a (exp_pos _).le
    rw [show ∀ v : ℝ, v/0.395 = v*200/79 from fun v => by ring]
    rcases le_total x 2 with y|y
    · have a : exp (x*0.009) ≤ 1.019 :=
          (exp_le_exp.mpr (show x*0.009 ≤ 0.018 by linarith)).trans (by exp_bound)
      linarith only [r,k a,j]
    have a : exp (x*0.009) ≤ 1.056 :=
        (exp_le_exp.mpr (show x*0.009 ≤ 0.054 by linarith)).trans (by exp_bound)
    have b : 2 ≤ exp (x*0.386) :=
        le_trans (show (2:ℝ) ≤ exp 0.772 by exp_bound) (exp_le_exp.mpr (by linarith))
    linarith only [r,k a,b]

theorem earned {q : Slice} {g : Spacing.Offer} {a b : ℝ} (f : Fine q a b)
         (e : Earns g (q.u-q.mean))
        (h : 0 ≤ Spacing.credit g (5.5-(q.u-q.mean)) q.h) :
        ∃ β, 0 ≤ β ∧ ENNReal.ofReal
            (survival q.b * (ratio q * Spacing.credit g (5.5-(q.u-q.mean)) q.h) + β*q.h) ≤
            ∫⁻ y, ENNReal.ofReal (gain q 0.395 (5/64) 0.0107 β y) := by
    let E := exp (-(0.0107/2))
    let D := q.u-q.mean
    let d := dual 2.25
    obtain ⟨s,k,t,hk,ht,he,u⟩ := e
    have ep : 0.989 ≤ E := by unfold E; exp_bound
    have mp : 0 < localMass q := Anchor.source_Ioo f.eligible.ordered
    have r : survival q.b * ratio q = localMass q := mul_div_cancel₀ _ (surv_pos _).ne'
    have c : Spacing.credit g (5.5-D) q.h ≤
            0.989*(d s D k (D+0.053) 0.0551 0.386 (2.25*t) - k*q.h) := by
        unfold Spacing.credit D d
        rw [he]
        linarith only [u]
    have z := c.trans (mul_le_mul_of_nonneg_right ep
        (nonneg_of_mul_nonneg_right (h.trans c) (by norm_num : (0:ℝ) < 0.989)))
    refine ⟨localMass q*E*k, by have : 0 < E := exp_pos _; positivity, ?_⟩
    have x := gain_bound (W := 0.386) (w := 0.395) (L := 5/64) (V := 0.0107) (a := 2.25)
        (c := D+0.053) (e := 0.0551) (t := 2.25*t) mp (by norm_num) hk (by norm_num)
        (fun x hx => by unfold D; linarith only [drift_bound x hx]) s (by positivity)
    refine le_trans (ENNReal.ofReal_le_ofReal ?_) x
    rw [← mul_assoc (survival q.b),r]
    unfold d E D at z
    unfold D E
    linarith only [mul_le_mul_of_nonneg_left z mp.le]


def ceiling : ℝ := 2.6875^2/25+0.22

def Covers (D : ℝ) := ∃ g : Spacing.Offer, Earns g D ∧ 0.15 ≤ μ g.risk ∧
    0.014 + μ g.risk*(ceiling-(D-2.6875)^2/25) ≤ μ g.base + μ g.slope*(5.5-D)

theorem witnesses {D : ℝ} (hd : D ∈ Icc (5.171875:ℝ) 6.26) : Covers D := by
    obtain ⟨a,b⟩ := hd
    rcases le_total D 5.6 with r0|l1
    · refine ⟨⟨42964,32381,150000⟩,?_,by norm_num [μ],?_⟩
      · apply earn (s := 3.035) (k := 0.15/0.989) (t := 0.008641)
            (A := 166.041) (B := 12.608) (C := 38.532)
            (l := 5.171875) (r := 5.6) ⟨a,r0⟩
        all_goals first | exp_bound | norm_num [μ,estimate]
      · norm_num [μ,ceiling]
        linarith only [sq_nonneg (D-(2.6875+12.5*32381/150000))]
    rcases le_total D 5.75 with r1|l2
    · refine ⟨⟨43069,35850,150000⟩,?_,by norm_num [μ],?_⟩
      · apply earn (s := 3.13) (k := 0.15/0.989) (t := 0.006552)
            (A := 229.817) (B := 29.548) (C := 45.139)
            (l := 5.6) (r := 5.75) ⟨l1,r1⟩
        all_goals first | exp_bound | norm_num [μ,estimate]
      · norm_num [μ,ceiling]
        linarith only [sq_nonneg (D-(2.6875+12.5*35850/150000))]
    rcases le_total D 5.85 with r2|l3
    · refine ⟨⟨43425,37350,150000⟩,?_,by norm_num [μ],?_⟩
      · apply earn (s := 3.173) (k := 0.15/0.989) (t := 0.005746)
            (A := 267.121) (B := 39.874) (C := 53.374)
            (l := 5.75) (r := 5.85) ⟨l2,r2⟩
        all_goals first | exp_bound | norm_num [μ,estimate]
      · norm_num [μ,ceiling]
        linarith only [sq_nonneg (D-(2.6875+12.5*37350/150000))]
    rcases le_total D 5.95 with r3|l4
    · refine ⟨⟨47477,43243,168260⟩,?_,by norm_num [μ],?_⟩
      · apply earn (s := 3.187) (k := 0.16826/0.989) (t := 0.005567)
            (A := 280.653) (B := 51.205) (C := 69.198)
            (l := 5.85) (r := 5.95) ⟨l3,r3⟩
        all_goals first | exp_bound | norm_num [μ,estimate]
      · norm_num [μ,ceiling]
        linarith only [sq_nonneg (D-(2.6875+12.5*43243/168260))]
    rcases le_total D 6.1 with r4|l5
    · refine ⟨⟨57351,56858,212950⟩,?_,by norm_num [μ],?_⟩
      · apply earn (s := 3.19) (k := 0.21295/0.989) (t := 0.005664)
            (A := 283.649) (B := 68.565) (C := 109.925)
            (l := 5.95) (r := 6.1) ⟨l4,r4⟩
        all_goals first | exp_bound | norm_num [μ,estimate]
      · norm_num [μ,ceiling]
        linarith only [sq_nonneg (D-(2.6875+12.5*56858/212950))]
    refine ⟨⟨119811,140100,501430⟩,?_,by norm_num [μ],?_⟩
    · apply earn (s := 3.14) (k := 0.50143/0.989) (t := 0.007187)
          (A := 237.955) (B := 129.372) (C := 221.982)
          (l := 6.1) (r := 6.26) ⟨l5,b⟩
      all_goals first | exp_bound | norm_num [μ,estimate]
    · norm_num [μ,ceiling]
      linarith only [sq_nonneg (D-(2.6875+12.5*140100/501430))]

def offset (q : Slice) := 2.6875-(q.b-q.c)

theorem credit_bound {q : Slice} {a b : ℝ} (p : Fine q a b) (h : q.b-q.c ≤ 2.6875) :
        q.price ≤ ceiling ∧
        ∃ g : Spacing.Offer, Earns g (q.u-q.mean) ∧
            0.014 + 0.1*(ceiling-q.price) + 0.039*offset q ≤
                Spacing.credit g (5.5-(q.u-q.mean)) q.h := by
    let D := q.u-q.mean
    have t : 0 ≤ q.mean-q.c := by rw [p.start]; exact sub_nonneg.mpr p.eligible.average.1
    have l : 5.171875 ≤ D := by unfold D; linarith only [p.moments.mean,p.displacement]
    have e : q.price ≤ ceiling := by
        unfold ceiling
        linarith only [p.eligible.price_upper,show q.base < 0.22 from p.risk,
            pow_le_pow_left₀ (show 0 ≤ q.b-q.c by linarith [p.length.1]) h 2]
    have r : D ≤ 6.26 := by
        have u := p.eligible.risk_nn
        unfold Slice.price ceiling at e
        unfold D
        by_contra! v
        linarith only [e,u,pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 6.26-2.6875)
            (show 6.26-2.6875 ≤ q.u-q.b by linarith) 2]
    obtain ⟨g,j,k,m⟩ := witnesses ⟨l,r⟩
    refine ⟨e,g,j,?_⟩
    have x : 0 ≤ offset q := sub_nonneg.mpr h
    have v : (D-2.6875)^2+2*(5.171875-2.6875)*offset q ≤ (q.u-q.b)^2 := by
        have y : D-2.6875+offset q ≤ q.u-q.b := by unfold D offset; linarith
        linarith only [mul_nonneg (sub_nonneg.mpr l) x,sq_nonneg (offset q),
            pow_le_pow_left₀ (show 0 ≤ D-2.6875+offset q by linarith) y 2]
    have u : ceiling-q.price + 0.19875*offset q ≤
            ceiling-(D-2.6875)^2/25-q.h := by
        unfold Slice.price
        linarith only [v,x]
    have z : 0.1841*offset q ≤ ceiling-q.price := by
        have i := mul_nonneg x (sub_nonneg.mpr p.length.1.le)
        unfold offset at i ⊢
        unfold ceiling
        linarith only [p.eligible.price_upper,show q.base < 0.22 from p.risk,i]
    change _ ≤ Spacing.credit g (5.5-D) q.h
    unfold Spacing.credit
    linarith only [m,mul_le_mul_of_nonneg_left u (μ_nn g.risk),
        mul_le_mul_of_nonneg_right k (sub_nonneg.mpr e),
        mul_le_mul_of_nonneg_right k x,x,z]


theorem bounds {q : Slice} {t d : ℝ} (p : Fine q t d) {i j k r m : ℕ}
        (hi : 20000 ≤ i) (hj : i ≤ j) (hk : 20000 ≤ k) (row : lowerRow i j k r m)
        (left : cut i ≤ q.c-2.5 ∨ cut j ≤ q.b) (right : q.b ≤ cut k)
        (step : cut j-cut i ≤ 2.5+(q.b-q.c)) :
        (r:ℝ)/100 ≤ ratio q ∧ (m:ℝ)/100 ≤ Excess.mean q.b-q.b := by
    obtain ⟨g,h⟩ := row
    have u : ((r:ℝ)+100)*qHi j ≤ 100*(qLo i:ℝ) := by exact_mod_cast g
    have v : ((k:ℝ)+40*m)*qHi k ≤ 20000*(φLo k:ℝ) := by exact_mod_cast h
    have z : (cut k+(m:ℝ)/100)*survival (cut k) ≤ 5*phi (cut k/5) := by
        rw [survival_eq,cut_eq]
        have e := mul_le_mul_of_nonneg_left (tail_hi hk)
            (show 0 ≤ cut k+(m:ℝ)/100 by unfold cut; positivity)
        have l := phi_lo k
        simp only [unit,cut] at l e ⊢
        linarith only [e,l,v]
    have f := mean_lower (by
        linarith [show 9.9375 ≤ q.a from p.region.1,p.eligible.ordered] : 0 < q.b) right z
    have z : ((r:ℝ)/100+1)*survival (cut i+(cut j-cut i)) ≤ survival (cut i) := by
        rw [show cut i+(cut j-cut i) = cut j by ring, survival_eq,survival_eq,cut_eq,cut_eq]
        have e := mul_le_mul_of_nonneg_left (tail_hi (hi.trans hj))
            (show 0 ≤ (r:ℝ)/100+1 by positivity)
        have l := tail_lo hi
        unfold unit at l e
        linarith only [e,l,u]
    have ci : 0 < cut i := by
        have hi' : 0 < i := by omega
        unfold cut
        positivity
    have h : (r:ℝ)/100 ≤ ratio q := by
        have y := short_ratio (a := q.b-(cut j-cut i)) (b := q.b) ci
            (by rcases left with a|a <;> linarith)
            (show 0 ≤ cut j-cut i by apply sub_nonneg.mpr; unfold cut; gcongr)
            (by linarith) z
        rw [ratio, le_div_iff₀ (surv_pos _)]
        have k := surv_anti (show q.a ≤ q.b-(cut j-cut i) by
            linarith [show 2.5 < q.c-q.a from p.offset.1])
        rw [show localMass q = survival q.a-survival q.b by
            rw [localMass, source_Ioo p.eligible.ordered, survival_eq,survival_eq]]
        linarith only [y,k]
    exact ⟨h,f⟩

def localLevels := thresholds [
    62814, 66336, 68052, 69238, 70168, 70951, 71638, 72262,
    72842, 73392, 73922, 74441, 74957, 75476, 76007, 76557,
    77137, 77762, 78451, 79235, 80168, 81357, 83081, 86622]

def localTrial : Trial 0.395 (5/64) 6.55 0.003141464 0.044818082 0 0.080786 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 131000)
        (a := 3141464) (b := 44818082) (c := 44818082) (f := 80785728)
        localLevels (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)


theorem local_remote {b δ : ℝ} (hb : b ≤ 23) (hd : δ ∈ Icc (6.55:ℝ) 9) :
        RemoteBound b δ 0.4 0.0015 := by
    apply remote_estimate (i := 92000) (j := 134000) (H := 500000)
        (a := 10500000) (m := 2000000000000)
    · norm_num [cut]
      exact hb
    · decide
    · norm_num [unit]
    · decide +kernel
    · norm_num
    · norm_num
    · exact hd
    · decide
    · norm_num [pos]
      linarith [hd.1]
    · decide +kernel
    · norm_num [unit]


/-- A shifted parabola can be used up to any upper radius X. The credit
may depend on both the actual displacement and the outgoing risk. -/
theorem shifted {q : Slice} {a b G : ℝ}
        {δ A B C F E fee tail : ℝ} {n : ℕ}
        (e : Earlier q.a q.c a b) (p : Fine q a b)
        (win : ∃ β, 0 ≤ β ∧ ENNReal.ofReal (survival q.b*(ratio q*G)+β*q.h) ≤
            ∫⁻ y, ENNReal.ofReal (gain q 0.395 (5/64) 0.0107 β y))
        (trial : Trial 0.395 (5/64) δ A B C F)
        (rem : RemoteBound q.b δ 0.4 E) (hd : 6.55 ≤ δ)
        (cost : A+0.0107*(B+C*0.078125) ≤ fee)
        (hn : 1 ≤ n) (z : q.price ≤ knot n^2/25)
        (htail : move (q.b+knot n) (q.b+knot n) ≤ survival q.b*tail) :
        let X := knot n
        let y := q.mean+δ-q.b
        let L := Excess.mean q.b-q.b
        (X-y)*(X+y-2*L)/25 + ratio q*(G-fee) + (q.price-X^2/25) ≤ tail+F+E := by
    intro X y L
    have ht : q.mean-q.c ∈ Icc (0:ℝ) (5/64) := by
        refine ⟨?_,p.moments.mean⟩
        rw [p.start]
        exact sub_nonneg.mpr p.eligible.average.1
    have bp := surv_pos q.b
    have mp : 0 < localMass q := Anchor.source_Ioo p.eligible.ordered
    obtain ⟨β,hβ,win⟩ := win
    obtain ⟨H,hH,s,r⟩ := rem
    have v : varianceCap 0.395 0.0107 0 (5/64) = 0.0107 := by norm_num [varianceCap]
    have j := sub_nonpos.mpr z
    have a := score (g := n) (δ := δ) (G := ratio q*G) (lo := 0) (hi := 5/64)
        (T := pos ∘ trial.levels) e p
        (by linarith [p.eligible.ordered,show 9.9375 ≤ q.a from p.region.1]) ht le_rfl
        (by norm_num) (by norm_num) (by linarith) (by linarith) hH s trial.count
        (by intro i _; unfold Function.comp pos; positivity) hβ
        (by rw [v,sub_zero];exact win) (shifted_grid j (by linarith))
        (shifted_sum hn q.b j)
    dsimp only at a
    rw [sub_zero,v] at a
    have f := trial.bound _ _ 0 0.0107 mp.le bp.le (by norm_num) (by norm_num)
    simp only [sub_zero] at f
    apply le_of_mul_le_mul_left _ bp
    have eq : survival q.b*ratio q = localMass q := mul_div_cancel₀ _ bp.ne'
    have rm := mul_le_mul_of_nonneg_left (r 0.395 (by norm_num)) bp.le
    unfold X y L
    linarith only [a,htail,f,rm,mul_le_mul_of_nonneg_left cost mp.le,
        congrArg (fun v => v*fee) eq]

def Test (δ m F U V : ℝ) :=
    let Y := δ+0.078125-2.6875
    let X := knot 229
    X ≤ δ-2.6875 ∧
    (Y-X)*(Y+X-2*m)/25 + X^2/25 - ceiling + 0.0015+F+0.0095 ≤ U ∧
    (2*Y-2*m+0.7725)/25 ≤ V

theorem impossible {q : Slice} {t d δ A B C F m U V fee : ℝ}
        (e : Earlier q.a q.c t d) (p : Fine q t d) (h : q.b-q.c ≤ 2.6875)
        (trial : Trial 0.395 (5/64) δ A B C F)
        (rem : RemoteBound q.b δ 0.4 0.0015) (hd : 6.55 ≤ δ)
        (cost : A+0.0107*(B+C*0.078125) ≤ fee)
        (hm : m ≤ Excess.mean q.b-q.b) (lo : 10 ≤ ratio q) (test : Test δ m F U V)
        (strict : U+V*offset q < ratio q*(0.014-fee+0.039*offset q)) : False := by
    let X := knot 229
    let x := offset q
    let y := q.mean+δ-q.b
    let Y := δ+0.078125-2.6875
    let L := Excess.mean q.b-q.b
    have ht : q.mean-q.c ∈ Icc (0:ℝ) (5/64) := by
        refine ⟨?_,p.moments.mean⟩
        rw [p.start]
        exact sub_nonneg.mpr p.eligible.average.1
    have b : 14.35 ≤ q.b := by
        linarith only [show 9.9375 ≤ q.a from p.region.1,show 2.5 < q.c-q.a from p.offset.1,
            p.length.1]
    have tail : move (q.b+X) (q.b+X) ≤ survival q.b*0.0095 := by
        have row := row_spec (i := 57400) (j := 57400) (gap := 0) (shift := 14312)
            (m := 1463000) (e := 9500) (r := 1) (by decide) (by decide) (by decide +kernel)
        have v := tail_move (x := cut 57400) (d := cut 14312) (z := X)
            (E := (9500:ℕ)/10^6) (by norm_num [cut])
            (show cut 57400 ≤ q.b by norm_num [cut]; linarith)
            (by norm_num [cut]) (by norm_num [cut,X,knot]) row.2.1
        norm_num at v ⊢
        exact v
    obtain ⟨u,g,j,c⟩ := credit_bound p h
    have hx : x ∈ Icc (0:ℝ) 0.7725 :=
        ⟨sub_nonneg.mpr h,by unfold x offset; linarith [p.length.1]⟩
    let G := Spacing.credit g (5.5-(q.u-q.mean)) q.h
    have nn : 0 ≤ G := by unfold G; linarith only [u,c,hx.1]
    have z : q.price ≤ knot 229^2/25 := by unfold knot; unfold ceiling at u; linarith
    have res := shifted e p (earned p j nn) trial rem hd cost (by decide) z tail
    change (X-y)*(X+y-2*L)/25 + ratio q*(G-fee) + (q.price-X^2/25) ≤
        0.0095+F+0.0015 at res
    obtain ⟨z₀,z₁,z₂⟩ := test
    have xy : X ≤ y := by unfold X y; linarith only [ht.1,h,z₀]
    have yy : y ≤ Y+x := by unfold y Y x offset; linarith only [ht.2]
    have mx : m ≤ X := by
        have t := Excess.mean_le (show 0 < q.b by linarith)
        have w := t.trans (show 25/q.b ≤ 2 by rw [div_le_iff₀ (by linarith)]; linarith)
        unfold X knot
        linarith
    have move_bound : (y-X)*(y+X-2*L)/25 + X^2/25 - ceiling + 0.0015+F+0.0095 ≤
            U+V*x := by
        have l : 0 ≤ Y+x+y-2*m := by linarith
        change m ≤ L at hm
        change (Y-X)*(Y+X-2*m)/25 + X^2/25 - ceiling + 0.0015+F+0.0095 ≤ U at z₁
        change (2*Y-2*m+0.7725)/25 ≤ V at z₂
        linarith only [mul_nonneg (sub_nonneg.mpr xy) (sub_nonneg.mpr hm),
            mul_nonneg (sub_nonneg.mpr yy) l,z₁,mul_le_mul_of_nonneg_right z₂ hx.1,
            mul_nonneg hx.1 (sub_nonneg.mpr hx.2)]
    unfold G at res
    unfold x at move_bound
    linarith only [res,move_bound,strict,
        mul_le_mul_of_nonneg_left c (show 0 ≤ ratio q by linarith),
        mul_le_mul_of_nonneg_right lo (sub_nonneg.mpr u)]


theorem early_deficit {q : Slice} {t d : ℝ} (p : Fine q t d) (i : q.b ≤ 23)
        (h : q.b-q.c ≤ 2.6875) :
        10 ≤ ratio q ∧ 1 ≤ Excess.mean q.b-q.b ∧
        0.176+0.267*offset q < ratio q*(0.014-0.00363+0.039*offset q) := by
    have row {j r : ℕ} (a : 39750 ≤ j)
            (b : lowerRow 39750 j 92000 r 100)
            (step : cut j-cut 39750 ≤ 2.5+(q.b-q.c)) :
            (r:ℝ)/100 ≤ ratio q ∧ 1 ≤ Excess.mean q.b-q.b := by
        have w := bounds p (by decide) a (by decide) b
            (by left; norm_num [cut]; linarith only [show 9.9375 ≤ q.a from p.region.1,
                show 2.5 < q.c-q.a from p.offset.1])
            (by norm_num [cut]; exact i) step
        norm_num at w
        exact w
    have x : offset q ∈ Icc (0:ℝ) 0.7725 :=
        ⟨sub_nonneg.mpr h,by unfold offset; linarith [p.length.1]⟩
    have a : 0 ≤ 0.014-0.00363+0.039*offset q := by linarith [x.1]
    rcases le_total (offset q) 0.055 with h0|l0
    · obtain ⟨g,f⟩ := row (j := 60280) (r := 1710) (by decide) (by decide +kernel)
          (by norm_num [cut]; unfold offset at h0; linarith only [h0])
      exact ⟨by linarith only [g],f,by
          linarith only [mul_le_mul_of_nonneg_right g a,x.1]⟩
    rcases le_total (offset q) 0.2 with h1|l1
    · obtain ⟨g,f⟩ := row (j := 59700) (r := 1550) (by decide) (by decide +kernel)
          (by norm_num [cut]; unfold offset at h1; linarith only [h1])
      exact ⟨by linarith only [g],f,by
          linarith only [mul_le_mul_of_nonneg_right g a,l0]⟩
    rcases le_total (offset q) 0.48 with h2|l2
    · obtain ⟨g,f⟩ := row (j := 58580) (r := 1270) (by decide) (by decide +kernel)
          (by norm_num [cut]; unfold offset at h2; linarith only [h2])
      exact ⟨by linarith only [g],f,by
          linarith only [mul_le_mul_of_nonneg_right g a,l1]⟩
    rcases le_total (offset q) 0.55 with h3|l3
    · obtain ⟨g,f⟩ := row (j := 58300) (r := 1210) (by decide) (by decide +kernel)
          (by norm_num [cut]; unfold offset at h3; linarith only [h3])
      exact ⟨by linarith only [g],f,by
          linarith only [mul_le_mul_of_nonneg_right g a,l2]⟩
    obtain ⟨g,f⟩ := row (j := 57410) (r := 1040) (by decide) (by decide +kernel)
        (by norm_num [cut]; unfold offset at x; linarith only [x.2])
    exact ⟨by linarith only [g],f,by
        linarith only [mul_le_mul_of_nonneg_right g a,l3]⟩

theorem lower (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d) (p : Fine q t d) :
        2.6875 < q.b-q.c := by
    by_contra! h
    rcases le_total q.b 23 with i|i
    · obtain ⟨a,b,c⟩ := early_deficit p i h
      exact impossible (fee := 0.00363) (U := 0.176) (V := 0.267) e p h localTrial
          (local_remote i (by norm_num)) le_rfl
          (by norm_num) b a (by norm_num [Test,knot,ceiling]) c
    have z : q.b ≤ 31 := by
        linarith only [h,show q.a ≤ 21.245 from p.region.2,
            show q.c-q.a < 4.1875 from p.offset.2]
    obtain ⟨a,b⟩ := bounds (i := 71250) (j := 88910) (k := 124000) (r := 4000)
        (m := 76) p (by decide) (by decide) (by decide) (by decide +kernel)
        (by left; norm_num [cut];linarith) (by norm_num [cut];exact z)
        (by norm_num [cut];linarith [p.length.1])
    have x : 0 ≤ offset q := sub_nonneg.mpr h
    apply impossible (fee := 0.000052) (U := 0.546) (V := 0.386)
        e p h earlyLongTrial (outer_remote z (by norm_num)) (by norm_num)
        (by norm_num) b (by linarith only [a]) (by norm_num [Test,knot,ceiling])
    linarith only [mul_le_mul_of_nonneg_right a
        (show 0 ≤ 0.014-0.000052+0.039*offset q by linarith),x]

end Short

theorem earlyLength (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : Fine q t d) (i : q.b ≤ 23) : q.b-q.c ∈ Ioo (2.6875:ℝ) 4.375 :=
    ⟨Short.lower q t d e p,earlyLong q t d e p i⟩

theorem lateLength (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : Fine q t d) (i : 23 ≤ q.b) : q.b-q.c ∈ Ioo (2.5:ℝ) 4.75 :=
    ⟨by linarith only [Short.lower q t d e p],lateLong q t d e p i⟩

theorem sharpLength (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (i : q.b ∈ Icc (22.3125:ℝ) 27.5) (j : q.a ∈ Icc (14.875:ℝ) 19.1875)
        (s : q.a-t ≤ 7.5) (l : q.b-q.c < 4.75) (p : Sharp q t d) :
        q.b-q.c ∈ Ioo (2.5:ℝ) 4.4375 :=
    ⟨p.length.1,sharpLong q t d e i j s l p⟩

private def lateOffer : Spacing.Offer := ⟨10050,6000,10879⟩

theorem lateSpacing (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : Fine q t d) (i : 23 ≤ q.b) : 5.5 < q.u-q.c := by
    by_contra! h
    let D := q.u-q.mean
    let z := q.u-q.b
    let y := q.mean+7.8-q.b
    let m := Excess.mean q.b-q.b
    have len := Short.lower q t d e p
    have u := latePrice q t d e p i
    have b : q.b ≤ 31 := by
        linarith only [show q.a ≤ 21.245 from p.region.2,show q.c-q.a < 4.1875 from p.offset.2,
            show q.b-q.c < 5.5 from p.length.2]
    have v : 0 ≤ q.mean-q.c := by rw [p.start]; exact sub_nonneg.mpr p.eligible.average.1
    have j : D ∈ Icc (5.171875:ℝ) 5.5 := by
        unfold D
        constructor <;> linarith only [h,v,p.moments.mean,p.displacement]
    have o : Spacing.Earns lateOffer D := by
        apply Spacing.earn (s := 3.39) (k := 0.011) (t := 0.001914)
            (A := 588.82) (B := 5.826) (C := 11.834) j
        all_goals first | exp_bound | norm_num [Spacing.μ,Spacing.estimate,lateOffer]
    have c : 0.000052 ≤ Spacing.credit lateOffer (5.5-D) q.h := by
        unfold Slice.price at u
        norm_num [Spacing.credit,Spacing.μ,lateOffer]
        linarith only [u,sq_nonneg (q.u-q.b),j.2]
    have r : 85 ≤ ratio q := by
        have a : 17.8125 ≤ q.b-5.1875 := by linarith
        have k : (85+1)*survival (17.8125+5.1875) ≤ survival 17.8125 := by
            have l := Spacing.le_tail (i := 92000) (j := 71250)
                (a := 86) (b := 1) (by decide) (by decide) (by decide +kernel)
            norm_num [cut] at l ⊢
            linarith only [l]
        have g := short_ratio (a := q.b-5.1875) (b := q.b) (by norm_num)
            a (by norm_num) (by linarith) k
        rw [ratio,le_div_iff₀ (surv_pos _),localMass,source_Ioo p.eligible.ordered,
            ← survival_eq,← survival_eq]
        linarith only [g,surv_anti (show q.a ≤ q.b-5.1875 by
            linarith only [len,show 2.5 < q.c-q.a from p.offset.1])]
    have row := row_spec (i := 92000) (j := 92000) (gap := 0) (shift := 19000)
        (m := 1003000) (e := 400) (r := 1) (by decide) (by decide) (by decide +kernel)
    have ub : cut 92000 ≤ q.b := by norm_num [cut]; exact i
    have tail := tail_move (d := cut 19000) (z := knot 304) (by norm_num [cut]) ub
        (by norm_num [cut]) (by norm_num [cut,knot]) row.2.1
    have w := Short.shifted (fee := 0.000052) e p
        (Short.earned p o (le_trans (by norm_num) c))
        earlyLongTrial (outer_remote b (by norm_num)) (by norm_num)
        (by norm_num) (n := 304) (by decide) (by norm_num [knot];linarith) tail
    have low : 0.76 ≤ m := by
        obtain ⟨_,l⟩ := Short.bounds (i := 39750) (j := 57410) (k := 124000)
            (r := 1000) (m := 76) p (by decide) (by decide) (by decide) (by decide +kernel)
            (by left; norm_num [cut]; linarith only [show 9.9375 ≤ q.a from p.region.1,
                show 2.5 < q.c-q.a from p.offset.1]) (by norm_num [cut];exact b)
            (by norm_num [cut];linarith)
        unfold m
        linarith only [l]
    have high : m ≤ 1.003 := by
        unfold m
        linarith only [moment_upper (by norm_num [cut]) ub row.1]
    have y₁ : y = z+2.3+(5.5-D) := by unfold y z D; ring
    have y₂ : z ≤ 2.8125 := by unfold z;linarith
    have y₃ : 0 ≤ 5.5-D := sub_nonneg.mpr j.2
    have y₄ : 0 ≤ 2.3+(5.5-D)-0.76 := by linarith
    have u₁ := mul_le_mul_of_nonneg_left y₂ y₄
    have u₂ := mul_nonneg y₃ (sub_nonneg.mpr j.1)
    have u₃ : (4.75-y)*m ≤ (4.75-y)*0.76+1.7*(1.003-0.76) := by
        have k : 4.75-y ≤ 1.7 := by
            unfold y
            linarith [lateLong q t d e p i]
        linarith only [mul_nonneg (sub_nonneg.mpr k) (sub_nonneg.mpr low),high]
    have k := mul_le_mul_of_nonneg_right r (sub_nonneg.mpr c)
    dsimp only at w
    change (knot 304-y)*(knot 304+y-2*m)/25 +
        ratio q*(Spacing.credit lateOffer (5.5-D) q.h-0.000052) +
        (z^2/25+q.h-knot 304^2/25) ≤ _ at w
    rw [y₁] at w u₃
    norm_num [Spacing.credit,Spacing.μ,lateOffer,knot] at w k
    linarith only [w,k,u₁,u₂,u₃,y₃,p.eligible.risk_nn]


namespace Displacement

/-- Common parameters for the two comparisons. Means are in hundredths
and millionths as in the lower and upper Gaussian row certificates. -/
structure Window where
    target : ℝ
    slack : ℝ
    cap : ℝ
    left : ℕ
    right : ℕ
    low : ℕ
    high : ℕ
    step : ℝ
    fee : ℝ

def early : Window := ⟨5.75,0.578125,0.78,60500,92000,100,1407000,6.55,0.0015⟩
def sharp : Window := ⟨6.25,0.8125,0.85,89250,110000,85,1030000,7.05,0.0045⟩

def Window.lo (w : Window) : ℝ := w.low/100
def Window.hi (w : Window) : ℝ := w.high/10^6

variable {w : Window}

theorem drift_estimate (x : ℝ) (hx : 0 < x) :
        drift x 0.395 (5/64) 0.0107 ≤ 0.0275*exp (x*0.395)-0.0265 := by
    apply (min_le_right _ _).trans
    rw [div_le_iff₀ (exp_pos _)]
    have p : 0.99 ≤ exp (-(0.0107/2)) := by exp_bound
    have j := one_le_exp (mul_nonneg hx.le (show (0:ℝ) ≤ 0.395 by norm_num))
    rw [show ∀ v : ℝ, v/0.395 = v*200/79 from fun v => by ring]
    linarith only [j,mul_le_mul_of_nonneg_left p
        (show 0 ≤ 0.0275*exp (x*0.395)-0.0265 by linarith)]

def Earns (w : Window) (P S K D : ℝ) :=
    ∃ s k t : ℝ, 0 < k ∧ 0 ≤ t ∧ K = 0.989*k ∧
        P+S*(w.target-D) ≤ 0.989*dual 2.25 s D k (D+0.0265) 0.0275 0.395 (2.25*t)

def estimate (loss D t k A B : ℝ) :=
    0.989*(2*t*(0.9999*D-loss) - t^2*1.676*(A+B/k))

theorem tilt {s D loss : ℝ} (hs : 2.4 ≤ s) (hd : 0 ≤ D)
        (ht : exp (s*0.395+(0.395/2.25)^2/2) ≤ (loss+0.0264)/0.0275) :
        0.9999*D-loss ≤
            (D+0.0265)*(1-Q (2.25*s))-0.0275*tiltMass 2.25 s 0.395 := by
    have p := tiny_tail (t := 2.25*s) (j := 100000) (a := 100000000000000)
        (by norm_num [pos]; linarith [hs]) (by decide) (by decide +kernel)
    unfold unit at p
    unfold tiltMass
    linarith only [(le_div_iff₀ (by norm_num : (0:ℝ) < 0.0275)).mp ht,
        mul_le_mul_of_nonneg_left p (show 0 ≤ D+0.0265 by positivity)]

theorem earn {P S K D l r s t k A B C loss : ℝ}
        (hd : D ∈ Icc l r) (hlt : l < r) (hl : 0 ≤ l)
        (hs : 2.4 ≤ s) (hk : 0 < k) (ht : 0 ≤ t)
        (he : K = 0.989*k)
        (htilt : exp (s*0.395+(0.395/2.25)^2/2) ≤ (loss+0.0264)/0.0275)
        (a : exp (0.555*s^2) ≤ A)
        (b : exp (0.555*(l-s)^2) ≤ B) (c : exp (0.555*(r-s)^2) ≤ C)
        (u : P + S*(w.target-l) ≤ estimate loss l t k A B)
        (v : P + S*(w.target-r) ≤ estimate loss r t k A C) : Earns w P S K D := by
    let x := (r-D)/(r-l)
    let y := (D-l)/(r-l)
    have p : 0 < r-l := by linarith
    have hx : 0 ≤ x := div_nonneg (sub_nonneg.mpr hd.2) p.le
    have hy : 0 ≤ y := div_nonneg (sub_nonneg.mpr hd.1) p.le
    have xy : x+y = 1 := by unfold x y; field_simp; ring
    have e : D = x*l+y*r := by unfold x y; field_simp; ring
    have f : (D-s)^2 ≤ x*(l-s)^2 + y*(r-s)^2 := by
        linarith only [mul_nonneg (mul_nonneg hx hy) (sq_nonneg (l-r)),
            congrArg (fun z => (z-s)^2) e,
            congrArg (fun z => (x*l^2+y*r^2-s^2)*z) xy]
    have z : exp (0.555*(D-s)^2) ≤ x*B+y*C := by
        have h := convexOn_exp.2 (mem_univ (0.555*(l-s)^2)) (mem_univ (0.555*(r-s)^2))
            hx hy xy
        simp only [smul_eq_mul] at h
        exact (exp_le_exp.mpr (by linarith only [f])).trans
            (h.trans (add_le_add (mul_le_mul_of_nonneg_left b hx)
                (mul_le_mul_of_nonneg_left c hy)))
    have h := add_le_add (mul_le_mul_of_nonneg_left u hx) (mul_le_mul_of_nonneg_left v hy)
    unfold estimate at h
    have q := div_le_div_of_nonneg_right z hk.le
    rw [add_div,mul_div_assoc,mul_div_assoc] at q
    have i := energy_upper s 0
    rw [zero_sub,neg_sq] at i
    have j := div_le_div_of_nonneg_right (energy_upper s D) hk.le
    rw [mul_div_assoc,mul_div_assoc] at j
    refine ⟨s,k,t,hk,ht,he,?_⟩
    unfold dual
    rw [show ∀ x : ℝ, 2*(2.25*t)*x/2.25 = 2*t*x from fun x => by ring]
    linarith only [h,mul_le_mul_of_nonneg_left (tilt hs (hl.trans hd.1) htilt) ht,
        mul_le_mul_of_nonneg_left (j.trans (mul_le_mul_of_nonneg_left q (by norm_num)))
            (sq_nonneg t),
        mul_le_mul_of_nonneg_left (i.trans (mul_le_mul_of_nonneg_left a (by norm_num)))
            (sq_nonneg t),
        congrArg (fun z => t*z) e,congrArg (fun z => S*z) e,
        congrArg (fun z => (P+w.target*S+
            0.989*(2*t*loss+t^2*1.676*A))*z) xy]

theorem earned {q : Slice} {P S K : ℝ} {a b : ℝ} (f : Fine q a b)
         (e : Earns w P S K (q.u-q.mean))
        (h : 0 ≤ P+S*(w.target-(q.u-q.mean))-K*q.h) :
        ∃ β, 0 ≤ β ∧ ENNReal.ofReal
            (survival q.b * (ratio q * (P+S*(w.target-(q.u-q.mean))-K*q.h)) + β*q.h) ≤
            ∫⁻ y, ENNReal.ofReal (gain q 0.395 (5/64) 0.0107 β y) := by
    let E := exp (-(0.0107/2))
    let D := q.u-q.mean
    let d := dual 2.25
    obtain ⟨s,k,t,hk,ht,he,u⟩ := e
    have ep : 0.989 ≤ E := by unfold E; exp_bound
    have mp : 0 < localMass q := Anchor.source_Ioo f.eligible.ordered
    have r : survival q.b * ratio q = localMass q := mul_div_cancel₀ _ (surv_pos _).ne'
    have c : P+S*(w.target-D)-K*q.h ≤
            0.989*(d s D k (D+0.0265) 0.0275 0.395 (2.25*t) - k*q.h) := by
        unfold D d
        rw [he]
        linarith only [u]
    have z := c.trans (mul_le_mul_of_nonneg_right ep
        (nonneg_of_mul_nonneg_right (h.trans c) (by norm_num : (0:ℝ) < 0.989)))
    refine ⟨localMass q*E*k, by have : 0 < E := exp_pos _; positivity, ?_⟩
    have x := gain_bound (W := 0.395) (w := 0.395) (L := 5/64) (V := 0.0107) (a := 2.25)
        (c := D+0.0265) (e := 0.0275) (t := 2.25*t) mp (by norm_num) hk (by norm_num)
        (fun x hx => by unfold D; linarith only [drift_estimate x hx]) s (by positivity)
    refine le_trans (ENNReal.ofReal_le_ofReal ?_) x
    rw [← mul_assoc (survival q.b),r]
    unfold d E D at z
    unfold D E
    linarith only [mul_le_mul_of_nonneg_left z mp.le]


def Bid (w : Window) (P S K : ℝ) :=
    ∀ D ∈ Icc (w.target-w.slack) w.target, Earns w P S K D


/-- Cost at the largest allowed displacement. It is affine separately in
the outgoing offset z and in the conditional mean m. -/
def debit (X step z m : ℝ) :=
    (step*(2*z+step)+2*m*(X-z-step))/25

def Slope (w : Window) (step u : ℝ) := (2*u+2*max 0 (step-w.lo)+w.slack)/25

def Check (w : Window) (X step l u B : ℝ) : Prop :=
    debit X step l w.lo ≤ B ∧ debit X step u w.lo ≤ B ∧
    debit X step l w.hi ≤ B ∧ debit X step u w.hi ≤ B

theorem movement_bound {X step l u B z m s : ℝ} (test : Check w X step l u B)
        (hz : z ∈ Icc (l-s) u) (lu : l ≤ u) (hm : m ∈ Icc w.lo w.hi)
        (hs : s ∈ Icc (0:ℝ) w.slack) :
        debit X (step+s) z m ≤ B+Slope w step u*s := by
    obtain ⟨a,b,c,d⟩ := test
    let v := max z l
    have hv : v ∈ Icc l u := ⟨le_max_right _ _,max_le hz.2 lu⟩
    have limit : debit X step v m ≤ B := by
        have j (r : ℝ) (p : debit X step l r ≤ B) (q : debit X step u r ≤ B) :
                debit X step v r ≤ B := by
            unfold debit at p q ⊢
            rcases le_total step r with i|i
            · linarith only [p,mul_nonneg (sub_nonneg.mpr i) (sub_nonneg.mpr hv.1)]
            linarith only [q,mul_nonneg (sub_nonneg.mpr i) (sub_nonneg.mpr hv.2)]
        have h := j w.lo a b
        have k := j w.hi c d
        unfold debit at h k ⊢
        rcases le_total (X-v-step) 0 with i|i
        · linarith only [h,mul_nonpos_of_nonpos_of_nonneg i (sub_nonneg.mpr hm.1)]
        linarith only [k,mul_nonneg i (sub_nonneg.mpr hm.2)]
    let C := max 0 (step-w.lo)
    have e : 0 ≤ C := le_max_left _ _
    have f : step-m ≤ C := by unfold C; linarith only [hm.1,le_max_right 0 (step-w.lo)]
    have r : 0 ≤ z+s-v := by
        apply sub_nonneg.mpr
        exact max_le (by linarith [hs.1]) (by linarith [hz.1])
    have k : z ≤ v := le_max_left _ _
    change _ ≤ B+((2*u+2*C+w.slack)/25)*s
    unfold debit at limit ⊢
    linarith only [limit,
        mul_le_mul_of_nonneg_right f r,mul_nonneg e (sub_nonneg.mpr k),
        mul_le_mul_of_nonneg_right hz.2 hs.1,mul_le_mul_of_nonneg_right hs.2 hs.1]


def Fits (w : Window) (L U H T P S K δ A B C F J : ℝ) (n i j r shift tail : ℕ) : Prop :=
    let fee := A+0.0107*(B+C*0.078125)
    let R := (r:ℝ)/100
    let charge := tail/(10^6:ℝ)+F+w.fee+J+
        w.slack*max 0 (Slope w (δ-w.target) (w.target-L)-R*S)
    0 ≤ fee ∧ 0 ≤ K ∧ 0 ≤ S ∧ K*T+fee ≤ P ∧ w.step ≤ δ ∧ δ ≤ 9 ∧
    (i ≤ 39750 ∨ j ≤ w.left) ∧ cut j-cut i ≤ 2.5+L ∧ cut shift ≤ knot n ∧
    (U^2/25+0.22 ≤ knot n^2/25 ∨ (w.target-L)^2/25+T ≤ knot n^2/25 ∨
        w.cap ≤ knot n^2/25) ∧
    Check w (knot n) (δ-w.target) (w.target-U) (w.target-L) J ∧
    charge < H+R*(P-K*H-fee) ∧ charge < T+R*(P-K*T-fee)

structure Candidate (w : Window) (q : Slice) (t d : ℝ) : Prop where
    earlier : Earlier q.a q.c t d
    fine : Fine q t d
    lower : cut w.left ≤ q.b
    upper : q.b ≤ cut w.right
    previous : w.target-w.slack+0.0625 ≤ q.u-q.c
    gap : w.target-w.slack ≤ q.u-q.mean
    first : 20000 ≤ w.left
    last : 20000 ≤ w.right
    step : 6.55 ≤ w.step
    remote : ∀ δ, w.step ≤ δ → δ ≤ 9 → RemoteBound q.b δ 0.4 w.fee
    close : q.u-q.c ≤ w.target
    length : q.b-q.c ∈ Ioo (2.6875:ℝ) 4.4375
    price : q.price < w.cap

def Safe (w : Window) (L U H T : ℝ) :=
    ∀ (q : Slice) (t d : ℝ), Candidate w q t d →
        q.b-q.c ∈ Icc L U → q.h ∈ Icc H T → False

theorem safe {L U H T P S K δ A B C F J : ℝ} {n i j r shift tail : ℕ}
        (bid : Bid w P S K) (trial : Trial 0.395 (5/64) δ A B C F)
        (hn : 1 ≤ n) (hi : 20000 ≤ i) (hj : i ≤ j)
        (row : lowerRow i j w.right r w.low)
        (cost : Row w.left w.left w.high tail 1 shift 0)
        (ok : Fits w L U H T P S K δ A B C F J n i j r shift tail) : Safe w L U H T := by
    intro q t d c len risk
    let R := (r:ℝ)/100
    let fee := A+0.0107*(B+C*0.078125)
    let s := w.target-(q.u-q.mean)
    let z := q.u-q.b
    let m := Excess.mean q.b-q.b
    let X := knot n
    let G := P+S*s-K*q.h
    let charge := tail/(10^6:ℝ)+F+w.fee+J+
        w.slack*max 0 (Slope w (δ-w.target) (w.target-L)-R*S)
    obtain ⟨hfee,hk,hs,hp,hd,hu,where_,step,sh,radius,test,a,b⟩ := ok
    obtain ⟨e,p,cut₀,cut₁,_,d₀,hi₀,hi₁,initial,remote,h,l,u⟩ := c
    have v : 0 ≤ q.mean-q.c := by rw [p.start]; exact sub_nonneg.mpr p.eligible.average.1
    have j' : q.u-q.mean ∈ Icc (w.target-w.slack) w.target := by
        exact ⟨d₀,by linarith only [v,h]⟩
    have gap : s ∈ Icc (0:ℝ) w.slack := by
        unfold s
        constructor <;> linarith only [j'.1,j'.2]
    have cell : z ∈ Icc (w.target-U-s) (w.target-L) := by
        unfold z s
        constructor <;> linarith only [len.1,len.2,h,v]
    have bound : q.price ≤ knot n^2/25 := by
        rcases radius with x|x|x
        · linarith only [pow_le_pow_left₀ (show 0 ≤ q.b-q.c by linarith [l.1]) len.2 2,
              p.eligible.price_upper,show q.base < 0.22 from p.risk,x]
        · unfold Slice.price
          linarith only [x,risk.2,pow_le_pow_left₀
              (show 0 ≤ q.u-q.b by linarith only [p.displacement,l.2]) cell.2 2]
        exact u.le.trans x
    have lo : cut i ≤ q.c-2.5 ∨ cut j ≤ q.b := by
        rcases where_ with h|h
        · left
          apply le_trans (show cut i ≤ cut 39750 by unfold cut; gcongr)
          norm_num [cut]
          linarith only [show 9.9375 ≤ q.a from p.region.1,show 2.5 < q.c-q.a from p.offset.1]
        exact Or.inr (le_trans (by unfold cut; gcongr) cut₀)
    obtain ⟨f,g⟩ := Short.bounds p hi hj hi₁ row lo cut₁ (by linarith only [step,len.1])
    obtain ⟨y,move₀,_⟩ := row_spec hi₀ hi₀ cost
    have m₀ : m ∈ Icc w.lo w.hi :=
        ⟨g,moment_upper (by linarith [Spacing.at_least hi₀]) cut₀ y⟩
    have tail' := tail_move (x := cut w.left) (d := cut shift) (Spacing.at_least hi₀)
        cut₀ (by unfold cut; positivity) sh move₀
    have paid : 0 ≤ G-fee := by
        unfold G fee s
        linarith only [hp,mul_le_mul_of_nonneg_left risk.2 hk,
            mul_nonneg hs (sub_nonneg.mpr j'.2)]
    have nn : 0 ≤ G := by linarith only [paid,show 0 ≤ fee from hfee]
    have rem := remote δ hd hu
    have t₀ := Short.shifted (fee := fee) e p (earned p (bid _ j') nn)
        trial rem (initial.trans hd) le_rfl hn bound tail'
    have win : charge < q.h+R*(P-K*q.h-fee) := by
        change charge < H+R*(P-K*H-fee) at a
        change charge < T+R*(P-K*T-fee) at b
        rcases le_total (R*K) 1 with j|j
        · linarith only [a,mul_nonneg (sub_nonneg.mpr j) (sub_nonneg.mpr risk.1)]
        linarith only [b,mul_nonneg (sub_nonneg.mpr j) (sub_nonneg.mpr risk.2)]
    have u₀ := movement_bound test cell (by linarith only [len.1,len.2]) m₀ gap
    have k := mul_le_mul_of_nonneg_right f paid
    dsimp only at t₀
    change (X-(q.mean+δ-q.b))*(X+(q.mean+δ-q.b)-2*m)/25 +
        ratio q*(G-fee)+(z^2/25+q.h-X^2/25) ≤ _ at t₀
    rw [show q.mean+δ-q.b = z+(δ-w.target+s) by unfold z s; ring] at t₀
    unfold G X at t₀
    unfold G at k
    have adj : (Slope w (δ-w.target) (w.target-L)-R*S)*s ≤
            w.slack*max 0 (Slope w (δ-w.target) (w.target-L)-R*S) := by
        rw [mul_comm w.slack]
        exact mul_le_mul (le_max_right _ _) gap.2 gap.1 (le_max_left _ _)
    unfold charge R at win
    unfold R at adj
    unfold debit at u₀
    linarith only [k,win,t₀,u₀,adj]

theorem nextLength {L M U H T : ℝ} (a : Safe w L M H T) (b : Safe w M U H T) : Safe w L U H T := by
    intro q t d p l h
    rcases le_total (q.b-q.c) M with k|k
    · exact a q t d p ⟨l.1,k⟩ h
    exact b q t d p ⟨k,l.2⟩ h

theorem nextRisk {L U H M T : ℝ} (a : Safe w L U H M) (b : Safe w L U M T) : Safe w L U H T := by
    intro q t d p l h
    rcases le_total q.h M with k|k
    · exact a q t d p l ⟨h.1,k⟩
    exact b q t d p l ⟨k,h.2⟩


theorem extendLower {L M U H T : ℝ} (v : M ≤ 2.25+25*H/11)
        (a : Safe sharp M U H T) : Safe sharp L U H T := by
    intro q t d c l h
    apply a q t d c ⟨?_,l.2⟩ h
    have s : 5.5 ≤ q.u-q.c := by
        linarith only [show 6.25-0.8125+0.0625 ≤ q.u-q.c from c.previous]
    have m := c.fine.eligible.price_upper
    unfold Slice.price at m
    linarith only [pow_le_pow_left₀ (show 0 ≤ 5.5-(q.b-q.c) by linarith [c.length.2])
        (show 5.5-(q.b-q.c) ≤ q.u-q.b by linarith) 2,m,v,h.1,
        show q.base < 0.22 from c.fine.risk]


namespace FirstPass

private theorem bid5 : Bid early 0.004775 0.004154 0.005 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.53) (k := 0.005/0.989) (t := 0.0011562)
          (A := 1008.0768) (B := 4.4646) (C := 10.7848) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.62) (k := 0.005/0.989) (t := 0.0008656)
        (A := 1440.7832) (B := 8.8096) (C := 12.4037) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private theorem bid9 : Bid early 0.006912 0.006013 0.009 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.445) (k := 0.009/0.989) (t := 0.0016759)
          (A := 725.4224) (B := 5.2336) (C := 13.1635) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.538) (k := 0.009/0.989) (t := 0.0012480)
        (A := 1040.2138) (B := 10.5887) (C := 15.1136) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private theorem bid15 : Bid early 0.009456 0.008227 0.015 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.371) (k := 0.015/0.989) (t := 0.0022970)
          (A := 548.2991) (B := 6.0495) (C := 15.7603) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.466) (k := 0.015/0.989) (t := 0.0017034)
        (A := 786.2712) (B := 12.5216) (C := 18.0881) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private theorem bid20 : Bid early 0.011247 0.009785 0.02 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.329) (k := 0.02/0.989) (t := 0.0027351)
          (A := 469.0194) (B := 6.5857) (C := 17.5033) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.425) (k := 0.02/0.989) (t := 0.0020239)
        (A := 672.1605) (B := 13.8116) (C := 20.0881) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private theorem bid25 : Bid early 0.012847 0.011177 0.025 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.297) (k := 0.025/0.989) (t := 0.0031269)
          (A := 416.95) (B := 7.0352) (C := 18.9845) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.394) (k := 0.025/0.989) (t := 0.0023102)
        (A := 597.7522) (B := 14.8929) (C := 21.7729) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private theorem bid30 : Bid early 0.014308 0.012448 0.03 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.27) (k := 0.03/0.989) (t := 0.0034849)
          (A := 377.8737) (B := 7.4449) (C := 20.3493) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.368) (k := 0.03/0.989) (t := 0.0025716)
        (A := 542.1814) (B := 15.8778) (C := 23.3135) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private theorem bid35 : Bid early 0.015661 0.013625 0.035 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.248) (k := 0.035/0.989) (t := 0.0038169)
          (A := 348.9662) (B := 7.8009) (C := 21.5465) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.347) (k := 0.035/0.989) (t := 0.0028139)
        (A := 501.3665) (B := 16.7298) (C := 24.6506) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private theorem bid40 : Bid early 0.016928 0.014727 0.04 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.229) (k := 0.04/0.989) (t := 0.0041278)
          (A := 325.9276) (B := 8.1255) (C := 22.6468) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.328) (k := 0.04/0.989) (t := 0.0030406)
        (A := 467.2897) (B := 17.5475) (C := 25.9373) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private theorem bid45 : Bid early 0.018123 0.015767 0.045 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.211) (k := 0.045/0.989) (t := 0.0044212)
          (A := 305.6191) (B := 8.4487) (C := 23.7497) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.311) (k := 0.045/0.989) (t := 0.0032546)
        (A := 438.9171) (B := 18.3191) (C := 27.1546) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private theorem bid50 : Bid early 0.019258 0.016754 0.05 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.196) (k := 0.05/0.989) (t := 0.0046999)
          (A := 289.745) (B := 8.7302) (C := 24.7165) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.296) (k := 0.05/0.989) (t := 0.0034577)
        (A := 415.4271) (B := 19.0331) (C := 28.2835) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private theorem bid55 : Bid early 0.020341 0.017697 0.055 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.182) (k := 0.055/0.989) (t := 0.0049659)
          (A := 275.7361) (B := 9.0033) (C := 25.6601) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.283) (k := 0.055/0.989) (t := 0.0036514)
        (A := 396.1686) (B := 19.6783) (C := 29.3058) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private theorem bid60 : Bid early 0.021378 0.018599 0.06 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.17) (k := 0.06/0.989) (t := 0.0052207)
          (A := 264.3146) (B := 9.2459) (C := 26.5021) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.271) (k := 0.06/0.989) (t := 0.0038371)
        (A := 379.2479) (B := 20.2968) (C := 30.2872) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private theorem bid100 : Bid early 0.028515 0.024808 0.1 := by
    intro D h
    norm_num [early] at h
    rcases le_total D 5.6 with a0|b0
    · apply earn (s := 3.095) (k := 0.1/0.989) (t := 0.0069755)
          (A := 203.6412) (B := 10.9568) (C := 32.5456) (loss := 0.1)
          (l := 5.171875) (r := 5.6) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,early]
    apply earn (s := 3.199) (k := 0.1/0.989) (t := 0.0051145)
        (A := 292.8466) (B := 24.5195) (C := 37.0298) (loss := 0.1)
        (l := 5.6) (r := 5.75) ⟨b0,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,early]

private def levels0 := thresholds [
    63289, 66812, 68528, 69714, 70644, 71427, 72115, 72739,
    73318, 73868, 74399, 74918, 75433, 75953, 76483, 77034,
    77614, 78239, 78928, 79712, 80645, 81835, 83559, 87100]

private def trial0 :
        Trial 0.395 (5/64) 6.55 0.002858911 0.041379840 0 0.086993583 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 131000)
        (a := 2858911) (b := 41379840) (c := 41379840) (f := 86993583)
        levels0 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels4 := thresholds [
    64332, 67802, 69493, 70661, 71578, 72348, 73026, 73640,
    74212, 74753, 75276, 75787, 76295, 76806, 77329, 77871,
    78443, 79058, 79737, 80509, 81428, 82600, 84298, 87786]

private def trial4 :
        Trial 0.395 (5/64) 6.65 0.002476773 0.036859675 0 0.075177644 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 133000)
        (a := 2476773) (b := 36859675) (c := 36859675) (f := 75177644)
        levels4 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels8 := thresholds [
    65375, 68793, 70459, 71610, 72513, 73272, 73940, 74545,
    75108, 75642, 76156, 76660, 77161, 77664, 78179, 78713,
    79277, 79883, 80552, 81313, 82218, 83373, 85045, 88482]

private def trial8 :
        Trial 0.395 (5/64) 6.75 0.002139134 0.032730412 0 0.064786497 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 135000)
        (a := 2139134) (b := 32730412) (c := 32730412) (f := 64786497)
        levels8 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels9 := thresholds [
    67149, 70569, 72236, 73387, 74291, 75051, 75718, 76324,
    76887, 77421, 77936, 78440, 78941, 79445, 79960, 80494,
    81058, 81665, 82334, 83095, 84001, 85156, 86829, 90268]

private def trial9 :
        Trial 0.395 (5/64) 6.75 0.001486354 0.023980035 0 0.085830212 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 135000)
        (a := 1486354) (b := 23980035) (c := 23980035) (f := 85830212)
        levels9 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels12 := thresholds [
    66416, 69785, 71426, 72560, 73450, 74199, 74856, 75453,
    76008, 76534, 77041, 77537, 78030, 78527, 79034, 79561,
    80116, 80714, 81372, 82122, 83014, 84152, 85800, 89187]

private def trial12 :
        Trial 0.395 (5/64) 6.85 0.001841883 0.028973089 0 0.055677825 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 137000)
        (a := 1841883) (b := 28973089) (c := 28973089) (f := 55677825)
        levels12 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels13 := thresholds [
    68165, 71535, 73178, 74312, 75202, 75951, 76609, 77206,
    77761, 78287, 78795, 79291, 79785, 80281, 80789, 81316,
    81871, 82469, 83128, 83878, 84771, 85909, 87558, 90946]

private def trial13 :
        Trial 0.395 (5/64) 6.85 0.001281887 0.021240230 0 0.073799436 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 137000)
        (a := 1281887) (b := 21240230) (c := 21240230) (f := 73799436)
        levels13 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels16 := thresholds [
    67456, 70777, 72395, 73513, 74390, 75127, 75776, 76364,
    76911, 77429, 77929, 78418, 78904, 79394, 79894, 80413,
    80960, 81549, 82198, 82937, 83817, 84938, 86562, 89900]

private def trial16 :
        Trial 0.395 (5/64) 6.95 0.001581083 0.025566999 0 0.047719562 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 139000)
        (a := 1581083) (b := 25566999) (c := 25566999) (f := 47719562)
        levels16 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels17 := thresholds [
    69180, 72502, 74121, 75239, 76117, 76855, 77503, 78092,
    78639, 79157, 79657, 80147, 80633, 81123, 81623, 82142,
    82690, 83279, 83929, 84668, 85548, 86670, 88295, 91634]

private def trial17 :
        Trial 0.395 (5/64) 6.95 0.001102120 0.018754382 0 0.063279854 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 139000)
        (a := 1102120) (b := 18754382) (c := 18754382) (f := 63279854)
        levels17 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels18 := thresholds [
    71688, 75012, 76632, 77751, 78629, 79367, 80016, 80605,
    81153, 81672, 82172, 82662, 83148, 83639, 84139, 84659,
    85207, 85796, 86446, 87186, 88067, 89189, 90816, 94158]

private def trial18 :
        Trial 0.395 (5/64) 6.95 0.000644025 0.011791889 0 0.094276300 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 139000)
        (a := 644025) (b := 11791889) (c := 11791889) (f := 94276300)
        levels18 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels20 := thresholds [
    68495, 71769, 73365, 74467, 75331, 76059, 76698, 77278,
    77817, 78328, 78820, 79303, 79782, 80265, 80758, 81269,
    81809, 82389, 83029, 83758, 84625, 85730, 87332, 90622]

private def trial20 :
        Trial 0.395 (5/64) 7.05 0.001353115 0.022491640 0 0.040787162 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 141000)
        (a := 1353115) (b := 22491640) (c := 22491640) (f := 40787162)
        levels20 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels21 := thresholds [
    70195, 73470, 75066, 76169, 77034, 77761, 78401, 78981,
    79520, 80031, 80524, 81007, 81487, 81969, 82463, 82974,
    83514, 84095, 84736, 85464, 86332, 87438, 89040, 92332]

private def trial21 :
        Trial 0.395 (5/64) 7.05 0.000944628 0.016507496 0 0.054111472 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 141000)
        (a := 944628) (b := 16507496) (c := 16507496) (f := 54111472)
        levels21 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels24 := thresholds [
    69533, 72762, 74335, 75422, 76275, 76992, 77622, 78194,
    78725, 79229, 79715, 80191, 80663, 81139, 81625, 82130,
    82662, 83234, 83866, 84584, 85439, 86529, 88108, 91352]

private def trial24 :
        Trial 0.395 (5/64) 7.15 0.001154608 0.019726327 0 0.034765465 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 143000)
        (a := 1154608) (b := 19726327) (c := 19726327) (f := 34765465)
        levels24 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels25 := thresholds [
    71210, 74439, 76013, 77101, 77954, 78671, 79301, 79874,
    80405, 80909, 81396, 81871, 82344, 82820, 83307, 83811,
    84343, 84916, 85548, 86267, 87122, 88212, 89792, 93038]

private def trial25 :
        Trial 0.395 (5/64) 7.15 0.000807170 0.014484872 0 0.046144604 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 143000)
        (a := 807170) (b := 14484872) (c := 14484872) (f := 46144604)
        levels25 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels26 := thresholds [
    73648, 76879, 78454, 79542, 80396, 81114, 81744, 82317,
    82849, 83353, 83840, 84316, 84789, 85266, 85752, 86257,
    86790, 87363, 87995, 88714, 89570, 90661, 92242, 95490]

private def trial26 :
        Trial 0.395 (5/64) 7.15 0.000473996 0.009128106 0 0.068877302 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 143000)
        (a := 473996) (b := 9128106) (c := 9128106) (f := 68877302)
        levels26 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private theorem band0 : Safe early 2.6875 4.375 0 0.15 := by
    refine nextLength (M := 3.96875) ?_ ?_
    · apply safe (n := 232) (i := 39750) (j := 60500) (r := 1784)
          (shift := 14500) (tail := 7684) (J := 0.3010607)
          bid100 trial16 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    apply safe (n := 169) (i := 39750) (j := 65625) (r := 4434)
        (shift := 10562) (tail := 17979) (J := 0.2176001)
        bid100 trial21 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]

private theorem band1 : Safe early 2.6875 4.375 0.15 0.2 := by
    refine nextLength (M := 2.859375) ?_ ?_
    · apply safe (n := 237) (i := 39750) (j := 60500) (r := 1784)
          (shift := 14812) (tail := 7173) (J := 0.2120071)
          bid60 trial0 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    refine nextLength (M := 3.4921875) ?_ ?_
    · apply safe (n := 234) (i := 39750) (j := 61187) (r := 2012)
          (shift := 14625) (tail := 7475) (J := 0.2806798)
          bid60 trial12 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    apply safe (n := 204) (i := 39750) (j := 63718) (r := 3147)
        (shift := 12750) (tail := 11258) (J := 0.2727876)
        bid60 trial21 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]

private theorem band2 : Safe early 2.6875 4.375 0.2 0.24 := by
    refine nextLength (M := 2.859375) ?_ ?_
    · apply safe (n := 237) (i := 39750) (j := 60500) (r := 1784)
          (shift := 14812) (tail := 7173) (J := 0.2120071)
          bid55 trial0 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    refine nextLength (M := 2.9609375) ?_ ?_
    · apply safe (n := 242) (i := 39750) (j := 61187) (r := 2012)
          (shift := 15125) (tail := 6693) (J := 0.2435893)
          bid50 trial4 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    refine nextLength (M := 3.4296875) ?_ ?_
    · apply safe (n := 238) (i := 39750) (j := 61593) (r := 2161)
          (shift := 14875) (tail := 7074) (J := 0.2861798)
          bid45 trial12 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    apply safe (n := 216) (i := 39750) (j := 63468) (r := 3010)
        (shift := 13500) (tail := 9566) (J := 0.2893921)
        bid40 trial21 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]

private theorem band3 : Safe early 2.6875 4.375 0.24 0.28 := by
    refine nextLength (M := 2.8828125) ?_ ?_
    · apply safe (n := 238) (i := 39750) (j := 60500) (r := 1784)
          (shift := 14875) (tail := 7074) (J := 0.214904)
          bid45 trial0 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    refine nextLength (M := 2.984375) ?_ ?_
    · apply safe (n := 243) (i := 39750) (j := 61281) (r := 2046)
          (shift := 15187) (tail := 6602) (J := 0.2462987)
          bid40 trial4 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    refine nextLength (M := 3.140625) ?_ ?_
    · apply safe (n := 245) (i := 39750) (j := 61687) (r := 2197)
          (shift := 15312) (tail := 6421) (J := 0.2733726)
          bid40 trial8 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    apply safe (n := 238) (i := 39750) (j := 62312) (r := 2452)
        (shift := 14875) (tail := 7074) (J := 0.3280846)
        bid40 trial20 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]

private theorem band4 : Safe early 2.6875 4.375 0.28 0.32 := by
    refine nextLength (M := 2.9609375) ?_ ?_
    · apply safe (n := 242) (i := 39750) (j := 60500) (r := 1784)
          (shift := 15125) (tail := 6693) (J := 0.2435893)
          bid40 trial4 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    refine nextLength (M := 3.1171875) ?_ ?_
    · apply safe (n := 250) (i := 39750) (j := 61593) (r := 2161)
          (shift := 15625) (tail := 5990) (J := 0.2814033)
          bid30 trial8 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    refine nextLength (M := 3.5703125) ?_ ?_
    · apply safe (n := 248) (i := 39750) (j := 62218) (r := 2412)
          (shift := 15500) (tail := 6159) (J := 0.307221)
          bid30 trial12 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    apply safe (n := 229) (i := 39750) (j := 64031) (r := 3328)
        (shift := 14312) (tail := 8008) (J := 0.3227999)
        bid30 trial25 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]

private theorem band5 : Safe early 2.6875 4.375 0.32 0.37 := by
    refine nextLength (M := 3) ?_ ?_
    · apply safe (n := 244) (i := 39750) (j := 60500) (r := 1784)
          (shift := 15250) (tail := 6510) (J := 0.2670351)
          bid35 trial8 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    refine nextLength (M := 3.2734375) ?_ ?_
    · apply safe (n := 258) (i := 39750) (j := 61750) (r := 2221)
          (shift := 16125) (tail := 5357) (J := 0.3005608)
          bid25 trial8 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    apply safe (n := 252) (i := 39750) (j := 62843) (r := 2694)
        (shift := 15750) (tail := 5825) (J := 0.3632512)
        bid20 trial24 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]

private theorem band6 : Safe early 2.6875 4.375 0.37 0.44 := by
    refine nextLength (M := 3.015625) ?_ ?_
    · apply safe (n := 245) (i := 39750) (j := 60500) (r := 1784)
          (shift := 15312) (tail := 6421) (J := 0.2693026)
          bid25 trial9 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    refine nextLength (M := 3.4296875) ?_ ?_
    · apply safe (n := 266) (i := 39750) (j := 61812) (r := 2246)
          (shift := 16625) (tail := 4789) (J := 0.3354248)
          bid25 trial13 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    apply safe (n := 260) (i := 39750) (j := 63468) (r := 3010)
        (shift := 16250) (tail := 5209) (J := 0.3773211)
        bid15 trial25 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]

private theorem band7 : Safe early 2.6875 4.375 0.44 0.54 := by
    refine nextLength (M := 3.0625) ?_ ?_
    · apply safe (n := 247) (i := 39750) (j := 60500) (r := 1784)
          (shift := 15437) (tail := 6245) (J := 0.2743464)
          bid9 trial9 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    refine nextLength (M := 3.59375) ?_ ?_
    · apply safe (n := 275) (i := 39750) (j := 62000) (r := 2321)
          (shift := 17187) (tail := 4219) (J := 0.3704769)
          bid15 trial17 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    apply safe (n := 273) (i := 39750) (j := 64125) (r := 3385)
        (shift := 17062) (tail := 4340) (J := 0.4001849)
        bid9 trial25 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]

private theorem band8 : Safe early 2.6875 4.375 0.54 0.78 := by
    refine nextLength (M := 3.3125) ?_ ?_
    · apply safe (n := 260) (i := 39750) (j := 60500) (r := 1784)
          (shift := 16250) (tail := 5209) (J := 0.3394382)
          bid5 trial18 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]
    apply safe (n := 283) (i := 39750) (j := 63000) (r := 2770)
        (shift := 17687) (tail := 3767) (J := 0.4177724)
        bid5 trial26 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,early]

theorem allSafe : Safe early 2.6875 4.375 0 0.78 := by
    refine nextRisk band0 ?_
    refine nextRisk band1 ?_
    refine nextRisk band2 ?_
    refine nextRisk band3 ?_
    refine nextRisk band4 ?_
    refine nextRisk band5 ?_
    refine nextRisk band6 ?_
    refine nextRisk band7 ?_
    exact band8

end FirstPass


namespace Refined

private theorem bid5 : Bid sharp 0.000583 0.000612 0.0005 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.966) (k := 0.0005/0.989) (t := 0.0001744)
          (A := 6183.7589) (B := 3.3261) (C := 7.9718) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 4.07) (k := 0.0005/0.989) (t := 0.0001205)
          (A := 9833.1982) (B := 6.4152) (C := 10.4207) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 4.119) (k := 0.0005/0.989) (t := 0.0001003)
        (A := 12286.0453) (B := 9.3311) (C := 12.433) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid15 : Bid sharp 0.001203 0.001263 0.0015 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.814) (k := 0.0015/0.989) (t := 0.0003636)
          (A := 3207.8648) (B := 4.3184) (C := 11.1902) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.924) (k := 0.0015/0.989) (t := 0.0002474)
          (A := 5144.9231) (B := 8.7325) (C := 14.7118) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.975) (k := 0.0015/0.989) (t := 0.0002047)
        (A := 6433.9691) (B := 13.0071) (C := 17.6808) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid25 : Bid sharp 0.001665 0.001748 0.0025 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.743) (k := 0.0025/0.989) (t := 0.0005067)
          (A := 2381.7178) (B := 4.9215) (C := 13.2266) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.855) (k := 0.0025/0.989) (t := 0.0003425)
          (A := 3819.4775) (B := 10.1862) (C := 17.4592) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.908) (k := 0.0025/0.989) (t := 0.0002826)
        (A := 4799.2626) (B := 15.3005) (C := 20.9924) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid30 : Bid sharp 0.001868 0.001961 0.003 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.718) (k := 0.003/0.989) (t := 0.0005696)
          (A := 2147.4919) (B := 5.1603) (C := 14.0474) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.831) (k := 0.003/0.989) (t := 0.0003842)
          (A := 3447.7992) (B := 10.76) (C := 18.5535) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.884) (k := 0.003/0.989) (t := 0.0003167)
        (A := 4326.1277) (B := 16.2365) (C := 22.351) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid35 : Bid sharp 0.002056 0.002159 0.0035 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.713) (k := 0.0035/0.989) (t := 0.0005943)
          (A := 2103.6619) (B := 5.2098) (C := 14.2187) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.81) (k := 0.0035/0.989) (t := 0.0004231)
          (A := 3154.0277) (B := 11.2944) (C := 19.5774) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.864) (k := 0.0035/0.989) (t := 0.0003485)
        (A := 3969.6187) (B := 17.0685) (C := 23.5616) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid50 : Bid sharp 0.002564 0.002692 0.005 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.663) (k := 0.005/0.989) (t := 0.0007439)
          (A := 1714.2842) (B := 5.741) (C := 16.0759) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.763) (k := 0.005/0.989) (t := 0.0005278)
          (A := 2588.6554) (B := 12.611) (C := 22.1177) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.817) (k := 0.005/0.989) (t := 0.0004341)
        (A := 3248.8827) (B := 19.229) (C := 26.7176) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid70 : Bid sharp 0.003149 0.003306 0.007 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.617) (k := 0.007/0.989) (t := 0.0009169)
          (A := 1423.5265) (B := 6.2929) (C := 18.0423) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.718) (k := 0.007/0.989) (t := 0.0006487)
          (A := 2147.4919) (B := 14.0474) (C := 24.9153) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.778) (k := 0.007/0.989) (t := 0.0005238)
        (A := 2756.3777) (B := 21.2674) (C := 29.7102) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid80 : Bid sharp 0.003414 0.003585 0.008 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.598) (k := 0.008/0.989) (t := 0.0009955)
          (A := 1319.239) (B := 6.5405) (C := 18.936) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.7) (k := 0.008/0.989) (t := 0.0007035)
          (A := 1994.1039) (B := 14.676) (C := 26.1475) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.76) (k := 0.008/0.989) (t := 0.0005677)
        (A := 2556.4326) (B := 22.2924) (C := 31.22) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid90 : Bid sharp 0.003665 0.003848 0.009 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.582) (k := 0.009/0.989) (t := 0.0010700)
          (A := 1237.7518) (B := 6.7586) (C := 19.729) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.684) (k := 0.009/0.989) (t := 0.0007554)
          (A := 1867.5453) (B := 15.2629) (C := 27.3021) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.744) (k := 0.009/0.989) (t := 0.0006093)
        (A := 2391.6351) (B := 23.252) (C := 32.6363) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid100 : Bid sharp 0.003905 0.0041 0.01 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.567) (k := 0.01/0.989) (t := 0.0011411)
          (A := 1166.2357) (B := 6.9716) (C := 20.5079) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.67) (k := 0.01/0.989) (t := 0.0008049)
          (A := 1763.8242) (B := 15.7994) (C := 28.3607) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.731) (k := 0.01/0.989) (t := 0.0006489)
        (A := 2266.0657) (B := 24.067) (C := 33.8412) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid120 : Bid sharp 0.004353 0.004571 0.012 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.542) (k := 0.012/0.989) (t := 0.0012745)
          (A := 1056.6926) (B := 7.3455) (C := 21.8871) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.645) (k := 0.012/0.989) (t := 0.0008978)
          (A := 1593.589) (B := 16.8138) (C := 30.3707) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.707) (k := 0.012/0.989) (t := 0.0007232)
        (A := 2052.3203) (B := 25.6601) (C := 36.2017) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid130 : Bid sharp 0.004565 0.004793 0.013 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.531) (k := 0.013/0.989) (t := 0.0013377)
          (A := 1012.0351) (B := 7.518) (C := 22.5279) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.635) (k := 0.013/0.989) (t := 0.0009417)
          (A := 1530.485) (B := 17.2409) (C := 31.22) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.696) (k := 0.013/0.989) (t := 0.0007584)
        (A := 1961.6298) (B := 26.4308) (C := 37.3459) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid140 : Bid sharp 0.00477 0.005008 0.014 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.521) (k := 0.014/0.989) (t := 0.0013987)
          (A := 973.1906) (B := 7.6792) (C := 23.1295) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.625) (k := 0.014/0.989) (t := 0.0009841)
          (A := 1470.0431) (B := 17.6808) (C := 32.0967) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.686) (k := 0.014/0.989) (t := 0.0007923)
        (A := 1882.8858) (B := 27.1546) (C := 38.4219) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private theorem bid250 : Bid sharp 0.006697 0.007032 0.025 := by
    intro D h
    norm_num [sharp] at h
    rcases le_total D 5.9 with a0|b0
    · apply earn (s := 3.44) (k := 0.025/0.989) (t := 0.0019739)
          (A := 711.6941) (B := 9.1566) (C := 28.7502) (loss := 0.145)
          (l := 5.4375) (r := 5.9) ⟨by linarith [h.1],a0⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    rcases le_total D 6.125 with a1|b1
    · apply earn (s := 3.547) (k := 0.025/0.989) (t := 0.0013834)
          (A := 1077.6857) (B := 21.6028) (C := 39.988) (loss := 0.145)
          (l := 5.9) (r := 6.125) ⟨b0,a1⟩
      all_goals first | exp_bound | norm_num [estimate,sharp]
    apply earn (s := 3.61) (k := 0.025/0.989) (t := 0.0011114)
        (A := 1384.1141) (B := 33.4651) (C := 47.8529) (loss := 0.145)
        (l := 6.125) (r := 6.25) ⟨b1,by linarith [h.2]⟩
    all_goals first | exp_bound | norm_num [estimate,sharp]

private def levels0 := thresholds [
    72969, 76247, 77844, 78948, 79813, 80541, 81181, 81762,
    82301, 82813, 83306, 83790, 84269, 84752, 85246, 85758,
    86298, 86880, 87521, 88250, 89118, 90225, 91828, 95123]

private def trial0 :
        Trial 0.395 (5/64) 7.05 0.000517876 0.009809651 0 0.084652570 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 141000)
        (a := 517876) (b := 9809651) (c := 9809651) (f := 84652570)
        levels0 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels5 := thresholds [
    73701, 76945, 78525, 79617, 80474, 81194, 81827, 82402,
    82936, 83442, 83930, 84408, 84883, 85361, 85849, 86356,
    86891, 87466, 88100, 88822, 89681, 90776, 92362, 95622]

private def trial5 :
        Trial 0.395 (5/64) 7.125 0.000461325 0.008904457 0 0.075202591 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 142500)
        (a := 461325) (b := 8904457) (c := 8904457) (f := 75202591)
        levels5 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels6 := thresholds [
    75669, 78914, 80496, 81588, 82445, 83166, 83799, 84374,
    84908, 85415, 85903, 86382, 86857, 87335, 87824, 88331,
    88865, 89441, 90076, 90798, 91657, 92753, 94340, 97602]

private def trial6 :
        Trial 0.395 (5/64) 7.125 0.000297073 0.006065613 0 0.102627233 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 142500)
        (a := 297073) (b := 6065613) (c := 6065613) (f := 102627233)
        levels6 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels10 := thresholds [
    74434, 77644, 79208, 80288, 81136, 81849, 82476, 83044,
    83573, 84074, 84557, 85030, 85499, 85973, 86456, 86957,
    87486, 88056, 88683, 89398, 90247, 91331, 92901, 96127]

private def trial10 :
        Trial 0.395 (5/64) 7.2 0.000410227 0.008068550 0 0.066702816 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 144000)
        (a := 410227) (b := 8068550) (c := 8068550) (f := 66702816)
        levels10 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels15 := thresholds [
    75167, 78344, 79892, 80961, 81800, 82506, 83126, 83689,
    84212, 84708, 85186, 85654, 86119, 86587, 87065, 87562,
    88085, 88649, 89270, 89977, 90818, 91890, 93444, 96637]

private def trial15 :
        Trial 0.395 (5/64) 7.275 0.000364162 0.007298479 0 0.059069923 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 145500)
        (a := 364162) (b := 7298479) (c := 7298479) (f := 59069923)
        levels15 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels16 := thresholds [
    77095, 80273, 81822, 82892, 83731, 84437, 85058, 85621,
    86144, 86640, 87118, 87587, 88052, 88520, 88999, 89496,
    90019, 90583, 91205, 91912, 92754, 93827, 95381, 98576]

private def trial16 :
        Trial 0.395 (5/64) 7.275 0.000235262 0.004980340 0 0.080731452 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 145500)
        (a := 235262) (b := 4980340) (c := 4980340) (f := 80731452)
        levels16 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels21 := thresholds [
    77809, 80955, 82488, 83547, 84378, 85077, 85691, 86248,
    86766, 87257, 87731, 88194, 88655, 89118, 89592, 90083,
    90602, 91160, 91775, 92475, 93308, 94370, 95909, 99071]

private def trial21 :
        Trial 0.395 (5/64) 7.35 0.000208795 0.004500740 0 0.071434824 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 147000)
        (a := 208795) (b := 4500740) (c := 4500740) (f := 71434824)
        levels21 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels22 := thresholds [
    80042, 83190, 84724, 85784, 86615, 87314, 87929, 88486,
    89005, 89496, 89970, 90434, 90894, 91358, 91833, 92324,
    92843, 93401, 94017, 94718, 95551, 96614, 98154, 101317]

private def trial22 :
        Trial 0.395 (5/64) 7.35 0.000124086 0.002847289 0 0.101989504 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 147000)
        (a := 124086) (b := 2847289) (c := 2847289) (f := 101989504)
        levels22 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels27 := thresholds [
    80735, 83851, 85369, 86418, 87241, 87934, 88542, 89094,
    89607, 90093, 90562, 91021, 91478, 91937, 92406, 92893,
    93406, 93959, 94568, 95262, 96087, 97139, 98663, 101795]

private def trial27 :
        Trial 0.395 (5/64) 7.425 0.000110149 0.002571580 0 0.090192209 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 148500)
        (a := 110149) (b := 2571580) (c := 2571580) (f := 90192209)
        levels27 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels37 := thresholds [
    82123, 85178, 86667, 87695, 88502, 89180, 89776, 90317,
    90820, 91297, 91757, 92207, 92654, 93104, 93564, 94041,
    94545, 95087, 95684, 96364, 97172, 98204, 99698, 102767]

private def trial37 :
        Trial 0.395 (5/64) 7.575 0.000086319 0.002086298 0 0.070200034 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 151500)
        (a := 86319) (b := 2086298) (c := 2086298) (f := 70200034)
        levels37 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private def levels48 := thresholds [
    85335, 88331, 89792, 90801, 91593, 92258, 92843, 93374,
    93867, 94335, 94786, 95228, 95666, 96108, 96559, 97028,
    97521, 98053, 98639, 99306, 100099, 101111, 102577, 105588]

private def trial48 :
        Trial 0.395 (5/64) 7.725 0.000043017 0.001131249 0 0.073322262 :=
    trialOf (n := 24) (u := 6337) (v := 7900) (d := 154500)
        (a := 43017) (b := 1131249) (c := 1131249) (f := 73322262)
        levels48 (by decide) (by decide) (by decide) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos]) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num [pos]) (by norm_num)

private theorem band0 : Safe sharp 2.6875 4.4375 0 0.15 := by
    refine nextLength (M := 3.2265625) ?_ ?_
    · apply safe (n := 256) (i := 68500) (j := 89250) (r := 7489)
          (shift := 16000) (tail := 1085) (J := 0.2336489)
          bid250 trial0 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]
    apply safe (n := 230) (i := 66344) (j := 89250) (r := 11124)
        (shift := 14375) (tail := 1728) (J := 0.2423452)
        bid250 trial10 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]

private theorem band1 : Safe sharp 2.6875 4.4375 0.15 0.2 := by
    refine nextLength (M := 2.859375) ?_ ?_
    · apply safe (n := 237) (i := 68500) (j := 89250) (r := 7489)
          (shift := 14812) (tail := 1525) (J := 0.2094501)
          bid140 trial0 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]
    refine nextLength (M := 3.1015625) ?_ ?_
    · apply safe (n := 249) (i := 67813) (j := 89250) (r := 8507)
          (shift := 15562) (tail := 1230) (J := 0.2231689)
          bid140 trial0 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]
    apply safe (n := 248) (i := 66844) (j := 89250) (r := 10160)
        (shift := 15500) (tail := 1253) (J := 0.2655202)
        bid140 trial10 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]

private theorem band2 : Safe sharp 2.6875 4.4375 0.2 0.24 := by
    refine extendLower (M := 2.703125) (by norm_num) ?_
    refine nextLength (M := 2.8828125) ?_ ?_
    · apply safe (n := 238) (i := 68438) (j := 89250) (r := 7576)
          (shift := 14875) (tail := 1498) (J := 0.2106064)
          bid130 trial0 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]
    refine nextLength (M := 3.09375) ?_ ?_
    · apply safe (n := 249) (i := 67719) (j := 89250) (r := 8656)
          (shift := 15562) (tail := 1230) (J := 0.2231376)
          bid120 trial0 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]
    refine nextLength (M := 3.5703125) ?_ ?_
    · apply safe (n := 256) (i := 66875) (j := 89250) (r := 10103)
          (shift := 16000) (tail := 1085) (J := 0.254897)
          bid100 trial5 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]
    apply safe (n := 233) (i := 64969) (j := 89250) (r := 14223)
        (shift := 14562) (tail := 1638) (J := 0.2574033)
        bid90 trial16 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]

private theorem band3 : Safe sharp 2.6875 4.4375 0.24 0.28 := by
    refine extendLower (M := 2.7890625) (by norm_num) ?_
    refine nextLength (M := 3.0390625) ?_ ?_
    · apply safe (n := 246) (i := 68094) (j := 89250) (r := 8076)
          (shift := 15375) (tail := 1298) (J := 0.2197314)
          bid90 trial0 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]
    refine nextLength (M := 3.25) ?_ ?_
    · apply safe (n := 257) (i := 67094) (j := 89250) (r := 9707)
          (shift := 16062) (tail := 1065) (J := 0.2353676)
          bid90 trial0 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]
    apply safe (n := 256) (i := 66250) (j := 89250) (r := 11314)
        (shift := 16000) (tail := 1085) (J := 0.2864402)
        bid90 trial15 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]

private theorem band4 : Safe sharp 2.6875 4.4375 0.28 0.32 := by
    refine extendLower (M := 2.8828125) (by norm_num) ?_
    refine nextLength (M := 3.2734375) ?_ ?_
    · apply safe (n := 258) (i := 67719) (j := 89250) (r := 8656)
          (shift := 16125) (tail := 1046) (J := 0.2370864)
          bid80 trial0 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]
    apply safe (n := 263) (i := 66157) (j := 89250) (r := 11505)
        (shift := 16437) (tail := 956) (J := 0.2954527)
        bid70 trial15 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]

private theorem band5 : Safe sharp 2.6875 4.4375 0.32 0.37 := by
    refine extendLower (M := 2.9765625) (by norm_num) ?_
    refine nextLength (M := 3.5) ?_ ?_
    · apply safe (n := 270) (i := 67344) (j := 89250) (r := 9273)
          (shift := 16875) (tail := 842) (J := 0.2720501)
          bid70 trial5 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]
    apply safe (n := 263) (i := 65250) (j := 89250) (r := 13532)
        (shift := 16437) (tail := 956) (J := 0.2954527)
        bid50 trial15 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]

private theorem band6 : Safe sharp 2.6875 4.4375 0.37 0.44 := by
    refine extendLower (M := 3.0859375) (by norm_num) ?_
    refine nextLength (M := 3.6328125) ?_ ?_
    · apply safe (n := 277) (i := 66907) (j := 89250) (r := 10044)
          (shift := 17312) (tail := 742) (J := 0.2827095)
          bid50 trial6 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]
    apply safe (n := 271) (i := 64719) (j := 89250) (r := 14866)
        (shift := 16937) (tail := 827) (J := 0.3213289)
        bid30 trial21 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]

private theorem band7 : Safe sharp 2.6875 4.4375 0.44 0.54 := by
    refine extendLower (M := 3.25) (by norm_num) ?_
    refine nextLength (M := 3.671875) ?_ ?_
    · apply safe (n := 279) (i := 66250) (j := 89250) (r := 11314)
          (shift := 17437) (tail := 715) (J := 0.3337726)
          bid35 trial22 (by decide) (by decide) (by decide)
          (by decide +kernel) (by decide +kernel)
      norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]
    apply safe (n := 288) (i := 64563) (j := 89250) (r := 15280)
        (shift := 18000) (tail := 607) (J := 0.3926889)
        bid25 trial37 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]

private theorem band8 : Safe sharp 2.6875 4.4375 0.54 0.65 := by
    refine extendLower (M := 3.4765625) (by norm_num) ?_
    apply safe (n := 296) (i := 65344) (j := 89250) (r := 13308)
        (shift := 18500) (tail := 524) (J := 0.371677)
        bid15 trial27 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]

private theorem band9 : Safe sharp 2.6875 4.4375 0.65 0.85 := by
    refine extendLower (M := 3.7265625) (by norm_num) ?_
    apply safe (n := 296) (i := 64344) (j := 89250) (r := 15879)
        (shift := 18500) (tail := 524) (J := 0.4364195)
        bid5 trial48 (by decide) (by decide) (by decide)
        (by decide +kernel) (by decide +kernel)
    norm_num [Fits,Check,Slope,debit,cut,knot,Window.lo,Window.hi,sharp]

theorem allSafe : Safe sharp 2.6875 4.4375 0 0.85 := by
    refine nextRisk band0 ?_
    refine nextRisk band1 ?_
    refine nextRisk band2 ?_
    refine nextRisk band3 ?_
    refine nextRisk band4 ?_
    refine nextRisk band5 ?_
    refine nextRisk band6 ?_
    refine nextRisk band7 ?_
    refine nextRisk band8 ?_
    exact band9

end Refined


theorem weaken {q : Slice} {t d : ℝ} (p : Sharp q t d) : Fine q t d := by
    refine ⟨p.region,p.offset,p.start,p.gap,p.risk,⟨by linarith [p.length.1],p.length.2⟩,
        by linarith [p.displacement],by linarith [p.width],
        ⟨by linarith [p.moments.mean],by linarith [p.moments.sq]⟩,?_,p.eligible⟩
    linarith only [p.floor, pow_le_pow_left₀
        (show 0 ≤ q.b-q.c-92/512 by linarith [p.length.1])
        (show q.b-q.c-92/512 ≤ q.b-q.c-91/512 by linarith) 2,
        sq_nonneg (q.b-q.c-91/512)]

theorem refined_remote {b δ : ℝ} (hb : b ≤ 27.5) (hd : δ ∈ Icc (7.05:ℝ) 9) :
        RemoteBound b δ 0.4 0.0045 := by
    apply remote_estimate (i := 110000) (j := 144000) (H := 60000000)
        (a := 302000) (m := 17000000000)
    · norm_num [cut]
      linarith only [hb]
    · decide
    · norm_num [unit]
    · decide +kernel
    · norm_num
    · norm_num
    · exact ⟨by linarith [hd.1],hd.2⟩
    · decide
    · norm_num [pos]
      linarith [hd.1]
    · decide +kernel
    · norm_num [unit]

end Displacement

open Displacement

theorem earlySpacing (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (p : Fine q t d) (i : q.b ≤ 23) : 5.75 < q.u-q.c := by
    by_contra! h
    have a := earlyPrice q t d e p i
    have b := earlyLength q t d e p i
    have c : Candidate early q t d := by
        refine ⟨e,p,?_,?_,?_,?_,by decide,by decide,le_rfl,
            fun _ x y => Short.local_remote i ⟨x,y⟩,h,⟨b.1,by linarith only [b.2]⟩,a⟩
        · norm_num [cut,early]
          linarith only [show 9.9375 ≤ q.a from p.region.1,
              show 2.5 < q.c-q.a from p.offset.1,b.1]
        · norm_num [cut,early]
          exact i
        · norm_num [early]
          linarith only [p.displacement]
        norm_num [early]
        linarith only [p.displacement,p.moments.mean]
    refine FirstPass.allSafe q t d c ⟨b.1.le,b.2.le⟩ ⟨p.eligible.risk_nn,?_⟩
    unfold Slice.price at a
    linarith only [a,sq_nonneg (q.u-q.b)]

theorem sharpSpacing (q : Slice) (t d : ℝ) (e : Earlier q.a q.c t d)
        (i : q.b ∈ Icc (22.3125:ℝ) 27.5) (j : q.a ∈ Icc (14.875:ℝ) 19.1875)
        (s : q.a-t ≤ 7.5) (l : q.b-q.c < 4.75) (p : Sharp q t d) :
        6.25 < q.u-q.c := by
    by_contra! h
    have a := sharpPrice q t d e i j s l p
    have b := sharpLength q t d e i j s l p
    have u := Short.lower q t d e (weaken p)
    have c : Candidate sharp q t d := by
        refine ⟨e,weaken p,?_,?_,?_,?_,by decide,by decide,by norm_num [sharp],
            fun _ x y => refined_remote i.2 ⟨x,y⟩,h,⟨u,b.2⟩,a⟩
        · norm_num [cut,sharp]
          linarith only [i.1]
        · norm_num [cut,sharp]
          linarith only [i.2]
        · norm_num [sharp]
          linarith only [p.displacement]
        norm_num [sharp]
        linarith only [p.displacement,p.moments.mean]
    refine Refined.allSafe q t d c ⟨u.le,b.2.le⟩ ⟨p.eligible.risk_nn,?_⟩
    unfold Slice.price at a
    linarith only [a,sq_nonneg (q.u-q.b)]

end

end Witsenhausen.Anchor.Discharge.ThirdProjection
