import AnchorSkew

/-! Quantitative comparison at the first exterior jump. The mean
enclosure enters both the crossing test and the observation integral. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

variable {A B C : Cloud} {g : ℝ → ℝ} {v y l r d e : ℝ}

theorem center_mirror (A : Cloud) : A.mirror.center = - A.center := by
    rw [center,mass_mirror,center]
    unfold mirror
    rw [integral_map measurable_neg.aemeasurable (by fun_prop),integral_neg,neg_div]

theorem variance_mirror (A : Cloud) : A.mirror.variance = A.variance := by
    rw [variance,mass_mirror,center_mirror,variance]
    unfold mirror
    rw [integral_map measurable_neg.aemeasurable (by fun_prop)]
    simp_rw [show ∀ t, (-t- -A.center)^2 = (t-A.center)^2 by intro t; ring]

theorem Within.mean_right (w : Within A l r) (h : r ≤ y) : A.center ≤ A.predict y := by
    have i := A.den_int y
    have j := A.num_int y
    have a := i.const_mul A.center
    have b := w.int.const_mul (phi (y-A.center))
    have c := integrable_const (μ := A.μ) (phi (y-A.center)*A.center)
    have p := integral_mono_ae (a.add b) (j.add c) (by
        filter_upwards [w.bound] with x hx
        simp only [Pi.add_apply]
        have u := hx.2.trans h
        have v := w.center.2.trans h
        rcases le_total x A.center with l₁|l₁
        · have k : phi (y-x) ≤ phi (y-A.center) := by
              apply phi_mono
              rw [abs_of_nonneg (sub_nonneg.mpr v),abs_of_nonneg (sub_nonneg.mpr u)]
              linarith
          nlinarith only [mul_nonneg (sub_nonneg.mpr k) (sub_nonneg.mpr l₁)]
        · have k : phi (y-A.center) ≤ phi (y-x) := by
              apply phi_mono
              rw [abs_of_nonneg (sub_nonneg.mpr v),abs_of_nonneg (sub_nonneg.mpr u)]
              linarith
          nlinarith only [mul_nonneg (sub_nonneg.mpr k) (sub_nonneg.mpr l₁)])
    simp only [Pi.add_apply] at p
    rw [integral_add a b,integral_add j c,integral_const_mul,
        integral_const_mul, ← A.mass_mul_center,integral_const_mass] at p
    change A.center*A.den y + _ ≤ A.num y + _ at p
    apply le_of_mul_le_mul_left _ (A.den_pos y)
    rw [A.den_mul]
    linarith

structure FirstSide (G D E P R L W δ : ℝ) : Prop where
    starts : P*phi (D-1.9) ≤ phi (1.9+L)*Real.exp (-(0.105/2))
    paid : ∀ l r d e m t a : ℝ, -1 ≤ l → l ≤ 0 → 0 ≤ r → r ≤ 1 → r-l ≤ W →
        D ≤ d → G ≤ d-r → E ≤ e → m ∈ Icc 0 R → 1.9 ≤ t →
        a ∈ Icc l r → -L ≤ a → SidePayment l r d e m t a δ

theorem Strip.from_mean {G D E P R L W δ : ℝ} (w : Strip A B C g l r d e)
        (m : Moderate g) (z : FirstSide G D E P R L W δ)
        (u : v ∈ Icc l r) (lo : v-l ≤ 1) (hi : r-v ≤ 1) (width : r-l ≤ W)
        (gap : G ≤ d-r) (di : D ≤ d-v) (ei : E ≤ v-e) (dt : 1.9 ≤ D)
        (p : B.mass ≤ P*A.mass) (q : C.mass ≤ R*A.mass)
        (j : v-A.center ≤ L) (k : A.variance ≤ 0.105) :
        -δ ≤ ∫ z, A.change g v z ∂noise := by
    have s := w.side v
    have start : B.den (v+1.9) ≤ A.den (v+1.9) := by
        have h := B.den_far s.ahead (dt.trans di)
        have f : phi (d-v-1.9) ≤ phi (D-1.9) := by
            apply phi_mono
            rw [abs_of_nonneg (sub_nonneg.mpr dt)]
            linarith [le_abs_self (d-v-1.9)]
        have c : phi (1.9+L) ≤ phi (v+1.9-A.center) := by
            apply phi_mono
            rw [abs_of_nonneg (by linarith [w.within.center.2] : 0 ≤ v+1.9-A.center)]
            linarith [le_abs_self (1.9+L)]
        have t := mul_le_mul c (Real.exp_le_exp.mpr
            (by linarith : -(0.105/2) ≤ -(A.variance/2)))
            (Real.exp_pos _).le (phi_pos _).le
        apply h.trans
        apply le_trans _ (w.within.den_lower _)
        have q₁ := (B.mass_pos.le.trans p)
        linarith only [mul_le_mul p f (phi_pos _).le q₁,
            mul_le_mul_of_nonneg_left (z.starts.trans t) A.mass_pos.le]
    obtain ⟨t,ht,h⟩ := s.root start
    apply s.paid_loss m h
    obtain ⟨u₁,u₂⟩ := u
    apply z.paid _ _ _ _ _ _ _ (by linarith) (by linarith) (by linarith)
        (by linarith) (by linarith) di (by linarith) ei
        ⟨div_nonneg C.mass_pos.le A.mass_pos.le,(div_le_iff₀ A.mass_pos).mpr q⟩ ht
    · exact ⟨sub_le_sub_right (w.within.predict _).1 _,sub_le_sub_right (w.within.predict _).2 _⟩
    · unfold err
      linarith [w.within.mean_right (show r ≤ v+t by linarith)]

end Cloud

open Cloud

structure FirstSlope : Prop extends FirstProjection where
    masses : ∀ a b c, FirstRange a b c →
        source.real (Ioi b) ≤ 0.51*source.real (Ioo a b) ∧
        source.real (Iio a) ≤ 6.4*source.real (Ioo a b)
    right : FirstSide 4.0625 4.225 5.125 0.51 6.4 0.67 1.0625 0.105
    left : FirstSide 5.125 5.125 4.225 6.4 0.51 0.57 1.0625 0.015
    reveal : FirstRevealCheck
    rounds : Rounds 1 8.925 0.12 0.083 0.0455
    sharp : FirstSide 5.1 5.1 5.1 6.4 6.4 0.406 0.406 0.01
    finish : Rounds 1 8.01 0.02 0.0455 0.0401

variable {s g : ℝ → ℝ} {a b c v : ℝ}

def inside (s : ℝ → ℝ) (a b : ℝ) := Icc (rightLim s a) (leftLim s b)

theorem Facing.strip (h : Facing s g) (lt : a < b) (j : Jump s a) (k : Jump s b) :
        Strip (middlePop h.measurable lt) (rightPop h.measurable b) (leftPop h.measurable a)
            g (rightLim s a) (leftLim s b) (rightLim s b) (leftLim s a) := by
    have y := pop_strip h.response.monotone lt j k
    rw [← h.bayes] at y
    exact y

namespace FirstCross

variable (h : FirstCross s g a c b)
include h

theorem masses (z : FirstSlope) :
        (rightPop h.facing.measurable b).mass ≤
            0.51*(middlePop h.facing.measurable h.lt).mass ∧
        (leftPop h.facing.measurable a).mass ≤
            6.4*(middlePop h.facing.measurable h.lt).mass := by
    simp only [rightPop,leftPop,middlePop,population_mass]
    exact z.masses _ _ _ h.range

theorem distance (f : IncidentCells) (z : FirstSlope) : 37/8 < rightLim s b - c :=
    z.toFirstProjection.initial _ (h.initial f z.toFirstProjection) h.leaving

theorem half (f : IncidentCells) (z : FirstSlope) (k : v ∈ inside s a b)
        (x : |v-c| ≤ 0.4) :
        let A := middlePop h.facing.measurable h.lt
        1 + A.loss v - 0.12 ≤ curvature g v / 2 ∧ 0.445 ≤ curvature g v / 2 := by
    intro A
    have w := h.facing.strip h.lt h.tall h.jump
    have m := h.facing.moderate
    have t := h.initial f z.toFirstProjection
    have u : A.center-c ∈ Icc (-0.27:ℝ) 0.17 := t.mean
    have j : A.variance + (A.center-c)^2 ≤ 0.105 := t.sq
    have l := h.distance f z
    obtain ⟨v₁,v₂⟩ := k
    obtain ⟨x₁,x₂⟩ := abs_le.mp x
    obtain ⟨o,p⟩ := h.masses z
    obtain ⟨e₁,e₂,e₃,e₄⟩ := h.bounds
    have nn : A.variance ≤ 0.105 := by nlinarith
    have y := h.gap
    have q := w.from_mean m z.right (v := v) ⟨v₁,v₂⟩ (by linarith) (by linarith)
        (by linarith) (by linarith) (by linarith) (by linarith) (by norm_num)
        o p (show v-A.center ≤ 0.67 by linarith [u.1]) nn
    have q' := w.mirror.from_mean m.reflect z.left (v := -v) ⟨by linarith,by linarith⟩
        (by linarith) (by linarith) (by linarith) (by linarith)
        (by linarith) (by linarith) (by norm_num)
        (by simpa only [mass_mirror]) (by simpa only [mass_mirror])
        (by rw [center_mirror];change -v - -A.center ≤ _;linarith [u.2])
        (by rw [variance_mirror]; exact nn)
    have t₁ := two_sides w.within m q' q
    rw [show (0.015:ℝ)+0.105 = 0.12 by norm_num] at t₁
    have t₂ := revealed_first z.reveal (w.within.enlarge e₁ e₄) x u j
    exact ⟨t₁,by linarith only [t₁,t₂]⟩

end FirstCross

end

end Witsenhausen.Anchor
