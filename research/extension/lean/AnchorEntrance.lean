import AnchorFirstBand

/-! Connecting an entering action to the next fixed point. The cosine
test is centered at the proposed cutoff. It has the required sign
throughout the low-risk class, including any overshoot. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Real

variable {s g : ℝ → ℝ} {a c b h k D H P L : ℝ}

structure EntranceCells (H P L D : ℝ) : Prop where
    low : H ≤ 0.305
    positive : 0 < D
    slope : 0 < L
    radius : ∀ h z : ℝ, 0 ≤ h → h ≤ H → 0 < z → z^2/25+h ≤ P →
        ∃ k : ℝ, 1 < k ∧ k*D ≤ π/2 ∧ k*(11/8-D) ≤ π/2 ∧ H < crest k ∧
            0 < -0.08*z*cos (k*D) + (crest k-h)*k*sin (k*D)
    local_rate : ∃ k : ℝ, 1 < k ∧ k*D ≤ π/2 ∧ H < crest k ∧
        1 ≤ L*(1+25*(k^2*(crest k-H)/2))

theorem entrance_radius (z : EntranceCells H P L D) (m : Moderate g)
        (j : Best g a c) (ac : a < c) (e : risk g c ≤ H) (p : conditional g a c ≤ P)
        (v : Well g b) (r : risk g b ≤ risk g c) (d : b-c < 11/8) : b-c < D := by
    obtain ⟨w,q,i,u,y,t⟩ := z.radius _ _ (risk_nonneg g c) e (sub_pos.mpr ac) p
    by_contra! l
    let f (x : ℝ) := w*(c+D-x)
    let F (x : ℝ) := cos (f x)
    let V (x : ℝ) := w*sin (f x)
    have df (x : ℝ) : HasDerivAt f (-w) x :=
        (((hasDerivAt_id' x).const_sub (c+D)).const_mul w).congr_deriv (by ring)
    have hF (x : ℝ) : HasDerivAt F (V x) x :=
        (df x).cos.congr_deriv (by unfold V; ring)
    have hV (x : ℝ) : HasDerivAt V (-(w^2)*F x) x :=
        ((df x).sin.const_mul w).congr_deriv (by unfold F;ring)
    have wp : 0 < w := by linarith
    have cb : c ≤ b := by linarith [z.positive]
    have bounds (x : ℝ) (hx : x ∈ Icc c b) : f x ∈ Icc (-(π/2)) (π/2) := by
        unfold f
        constructor
        · nlinarith only [u,mul_le_mul_of_nonneg_left
              (show x-c ≤ 11/8 by linarith [hx.2]) wp.le]
        · nlinarith only [i,mul_le_mul_of_nonneg_left hx.1 wp.le]
    have pos (x : ℝ) (hx : x ∈ Icc c b) : 0 ≤ F x :=
        cos_nonneg_of_mem_Icc (bounds x hx)
    have end_sign : sin (f b) ≤ 0 := sin_nonpos_of_nonpos_of_neg_pi_le
        (mul_nonpos_of_nonneg_of_nonpos wp.le (by linarith))
        (by linarith [(bounds b (right_mem_Icc.mpr cb)).1,pi_pos])
    have o := Contact.oscillator_comparison _ _ _ _ _ _ _ _ _ cb (risk_deriv m)
        (velocity_deriv m) hF hV pos (fun x _ => oscillator m q x)
    have bad := mul_nonneg_of_nonpos_of_nonpos
        (show risk g b - crest w ≤ 0 by linarith)
        (show V b ≤ 0 from mul_nonpos_of_nonneg_of_nonpos wp.le end_sign)
    rw [v.flat,zero_mul, j.stationary m] at o
    simp only [F,V,show f c = w*D by unfold f;ring] at o bad
    linarith only [o,t,bad]

theorem between_risk (m : Moderate g) (j : 1 < k) (q : k*(b-a) ≤ π/2)
        (h : H < crest k) (l : risk g a ≤ H) (r : risk g b ≤ H) (e : c ∈ Icc a b) :
        risk g c ≤ H := by
    have pos : 0 ≤ k := by linarith
    have t {x : ℝ} (hx : 0 ≤ x) (u : x ≤ b-a) :
            0 ≤ k*x ∧ k*x ≤ π/2 :=
        ⟨mul_nonneg pos hx,(mul_le_mul_of_nonneg_left u pos).trans q⟩
    by_contra! w
    have bound {x : ℝ} (p : 0 ≤ x) (u : x ≤ π/2) :
            H < crest k + (risk g c-crest k)*cos x := by
        have v := cos_nonneg_of_mem_Icc (show x ∈ Icc (-(π/2)) (π/2) from
            ⟨by linarith [pi_pos],u⟩)
        rcases le_total (risk g c) (crest k) with y|y
        · linarith only [w,mul_le_mul_of_nonpos_left (cos_le_one x) (sub_nonpos.mpr y)]
        · linarith only [h,mul_nonneg (sub_nonneg.mpr y) v]
    rcases le_total 0 (velocity g c) with y|y
    · obtain ⟨p,u⟩ := t (sub_nonneg.mpr e.2) (sub_le_sub_left e.1 b)
      have up : k*(b-c) ≤ π := by linarith [pi_pos]
      linarith only [bound p u,r,right_oscillator m j e.2 up,
          div_nonneg (mul_nonneg y (sin_nonneg_of_nonneg_of_le_pi p up)) pos]
    · obtain ⟨p,u⟩ := t (sub_nonneg.mpr e.1) (sub_le_sub_right e.2 a)
      have up : k*(c-a) ≤ π := by linarith [pi_pos]
      linarith only [bound p u,l,left_oscillator m j e.1 up,
          div_nonpos_of_nonpos_of_nonneg
              (mul_nonpos_of_nonpos_of_nonneg y (sin_nonneg_of_nonneg_of_le_pi p up)) pos]

theorem entrance (z : EntranceCells H P L D) (f : FloorCells) (u : Response s g)
        (m : Moderate g) (l : a < rightLim s a) (e : risk g (rightLim s a) ≤ H)
        (p : envelope s g a ≤ P) :
        ∃ c, rightLim s a < c ∧ c-rightLim s a < D ∧
            rightLim s c = c ∧ Ruling s g a c L := by
    obtain ⟨x,v,d,r⟩ := low_well f m (e.trans z.low)
    have b := u.right m a
    have g₁ : rightLim s a < x := by
        rcases lt_trichotomy (rightLim s a) x with y|y|y
        · exact y
        · linarith [v.flat,show velocity g x = 0.08*(a-rightLim s a) by
              rw [← y]; exact b.stationary m]
        · linarith [v.flat,b.stationary m,low_order f m v.height (e.trans z.low) y
              (by linarith [(abs_lt.mp d).1])]
    rw [u.value_at b] at p
    have y := entrance_radius z m b l e p v r (abs_lt.mp d).2
    have t := v.unique f m (u.left m x)
    refine ⟨x,g₁,y,v.unique f m (u.right m x),u,m,l.trans g₁,z.slope,?_⟩
    intro w hw
    rw [t] at hw
    obtain ⟨k,j,kd,hk,rate⟩ := z.local_rate
    have q : k*(x-rightLim s a) ≤ π/2 :=
        (mul_le_mul_of_nonneg_left y.le (by linarith : 0 ≤ k)).trans kd
    have h := between_risk m j q hk e (r.trans e) hw
    apply rate.trans
    apply mul_le_mul_of_nonneg_left _ z.slope.le
    linarith only [oscillator m j w,mul_le_mul_of_nonneg_left h (sq_nonneg k)]

end

end Witsenhausen.Anchor
