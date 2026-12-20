import AnchorCalMeans

/-! Scalar likelihood tests for contracting one side of a separated
pair. The middle action and the posterior values are all expressed
relative to the point where the second derivative is tested. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Binary

structure Window where
    width : ℝ
    gap : ℝ
    span : ℝ
    lower : ℝ
    upper : ℝ

def terminal : Window := ⟨0.362,45/8,9.862,384,24576⟩
def earlier : Window := ⟨0.412,57/8,10.412,30000,7000000⟩
def reflected : Window := ⟨0.412,7.08,10.824,1/7000000,1/30000⟩

structure Fits (W : Window) (M l r u v : ℝ) : Prop where
    ratio : M ∈ Icc W.lower W.upper
    left : r-l ≤ W.width
    right : v-u ≤ W.width
    dist : W.gap ≤ u-r
    span : v-l ≤ W.span

structure Pivot (M l r u v t a : ℝ) : Prop where
    point : 0 ∈ Icc l r
    interval : t ∈ Icc r u
    prior : a ∈ Icc l r
    below : M*phi (t-l) ≤ phi (u-t)
    above : phi (v-t) ≤ M*phi (t-a)

/-- b and d are old and new population means after conditioning,
and R is the likelihood ratio of the second to the first. -/
def score (l r u v t a z value : ℝ) : Prop :=
    ∃ b ∈ Icc l r, ∃ d ∈ Icc u v, ∃ R : ℝ, 0 < R ∧
        value = psi z (b+R/(1+R)*(d-b)) - psi z b ∧
        (z ≤ t → b ≤ a ∧ a-b ≤ (r-l)^2/4*(t-z) ∧ Real.exp ((d-a)*(t-z))*R ≤ 1) ∧
        (t ≤ z → a ≤ b ∧ b-a ≤ (r-l)^2/4*(z-t) ∧ Real.exp ((u-r)*(z-t)) ≤ R)

structure Check (W : Window) : Prop where
    positive : 0 < W.gap
    left : phi W.gap ≤ W.lower * phi W.width
    right : W.upper * phi W.gap ≤ phi W.width
    test : ∀ M l r u v t a, 0 < M → l ≤ r → u ≤ v →
        Fits W M l r u v → Pivot M l r u v t a → PositiveTest (score l r u v t a)

open Cloud

variable {A B : Cloud} {W : Window} {l r u v x t : ℝ}

structure Pair (W : Window) (A B : Cloud) (l r u v : ℝ) : Prop where
    first : A.Within l r
    last : B.Within u v
    box : Fits W (A.mass/B.mass) l r u v

theorem near (h : A.Within l r) (x : ℝ) {w : ℝ}
        (j : ∀ a ∈ Icc l r, |x-a| ≤ |w|) : A.mass*phi w ≤ A.den x := by
    rw [← A.integral_const_mass]
    exact integral_mono_ae (integrable_const _) (A.den_int _)
        (h.bound.mono fun a ha => phi_mono (j a ha))

theorem far (h : A.Within l r) (x : ℝ) {w : ℝ}
        (j : ∀ a ∈ Icc l r, |w| ≤ |x-a|) : A.den x ≤ A.mass*phi w :=
    (A.den_upper _).trans (mul_le_mul_of_nonneg_left
        (phi_mono (j _ (h.predict x))) A.mass_pos.le)

namespace Pair

variable (h : Pair W A B l r u v)
include h

theorem dist (y : ℝ) : u-r ≤ B.predict y-A.predict y :=
    sub_le_sub (h.last.predict y).1 (h.first.predict y).2

theorem root (c : Check W) : ∃ b ∈ Icc r u, B.den b = A.den b := by
    have d := c.positive.trans_le h.box.dist
    have w : 0 ≤ W.width := (sub_nonneg.mpr h.first.lt).trans h.box.left
    have p : B.den r ≤ A.den r := by
        refine (far h.last r (w := W.gap) ?_).trans (le_trans ?_ (near h.first r
            (w := W.width) ?_))
        · intro a ha
          rw [abs_of_pos c.positive]
          linarith only [h.box.dist,ha.1,neg_le_abs (r-a)]
        · apply le_trans (mul_le_mul_of_nonneg_left c.left B.mass_pos.le)
          rw [← mul_assoc]
          exact mul_le_mul_of_nonneg_right
              ((mul_comm _ _).le.trans ((le_div_iff₀ B.mass_pos).mp h.box.ratio.1))
              (phi_pos _).le
        · intro a ha
          rw [abs_of_nonneg w,abs_le]
          constructor <;> linarith only [ha.1,ha.2,h.box.left,w]
    have q : A.den u ≤ B.den u := by
        refine (far h.first u (w := W.gap) ?_).trans (le_trans ?_ (near h.last u
            (w := W.width) ?_))
        · intro a ha
          rw [abs_of_pos c.positive]
          linarith only [h.box.dist,ha.2,le_abs_self (u-a)]
        · apply le_trans _ (mul_le_mul_of_nonneg_left c.right B.mass_pos.le)
          rw [← mul_assoc,mul_comm B.mass]
          exact mul_le_mul_of_nonneg_right
              ((div_le_iff₀ B.mass_pos).mp h.box.ratio.2) (phi_pos _).le
        · intro a ha
          rw [abs_of_nonneg w,abs_le]
          constructor <;> linarith only [ha.1,ha.2,h.box.right,w]
    have f := B.den_continuous.sub A.den_continuous
    obtain ⟨b,i,e⟩ := intermediate_value_Icc (sub_pos.mp d).le f.continuousOn
        (show (0:ℝ) ∈ Icc ((B.den-A.den) r) ((B.den-A.den) u) from
            ⟨sub_nonpos.mpr p,sub_nonneg.mpr q⟩)
    exact ⟨b,i,sub_eq_zero.mp e⟩

theorem pivot (p : x ∈ Icc l r) (i : t ∈ Icc r u) (e : B.den t = A.den t) :
        Pivot (A.mass/B.mass) (l-x) (r-x) (u-x) (v-x) (t-x) (A.predict t-x) := by
    have g := h.first.predict t
    refine ⟨⟨sub_nonpos.mpr p.1,sub_nonneg.mpr p.2⟩,
        ⟨sub_le_sub_right i.1 _,sub_le_sub_right i.2 _⟩,
        ⟨sub_le_sub_right g.1 _,sub_le_sub_right g.2 _⟩,?_,?_⟩
    · rw [sub_sub_sub_cancel_right,sub_sub_sub_cancel_right,div_mul_eq_mul_div,
          div_le_iff₀ B.mass_pos,mul_comm _ B.mass]
      refine (near h.first t ?_).trans (e.ge.trans (far h.last t ?_))
      · intro a ha
        rw [abs_of_nonneg (sub_nonneg.mpr (ha.2.trans i.1)),
            abs_of_nonneg (sub_nonneg.mpr (ha.1.trans (ha.2.trans i.1)))]
        exact sub_le_sub_left ha.1 _
      intro a ha
      rw [abs_of_nonneg (sub_nonneg.mpr i.2)]
      linarith only [ha.1,neg_le_abs (t-a)]
    rw [sub_sub_sub_cancel_right,sub_sub_sub_cancel_right,div_mul_eq_mul_div,
        le_div_iff₀ B.mass_pos,mul_comm _ B.mass]
    refine (near h.last t ?_).trans (e.le.trans (A.den_upper _))
    intro a ha
    rw [abs_of_nonneg (sub_nonneg.mpr (i.2.trans h.last.lt)),abs_le]
    constructor <;> linarith only [ha.1,ha.2,i.2]

theorem score_at (x z : ℝ) (e : B.den t = A.den t) :
        score (l-x) (r-x) (u-x) (v-x) (t-x) (A.predict t-x) z
            (psi z (err (A.merge B).predict x z) - psi z (err A.predict x z)) := by
    let y := x+z
    have a := h.first.predict y
    have b := h.last.predict y
    refine ⟨A.predict y-x,⟨sub_le_sub_right a.1 _,sub_le_sub_right a.2 _⟩,
        B.predict y-x,⟨sub_le_sub_right b.1 _,sub_le_sub_right b.2 _⟩,
        B.den y/A.den y,div_pos (B.den_pos _) (A.den_pos _),?_,?_,?_⟩
    · have q : B.den y/A.den y/(1+B.den y/A.den y) = A.share B y := by
          rw [← A.odds_exp,share_eq]
      rw [q]
      unfold err
      change psi z ((A.merge B).predict y-x) - _ = _
      rw [sub_sub_sub_cancel_right,← share_predict]
      unfold y
      ring_nf
    · intro j
      have w : y ≤ t := by unfold y; linarith
      have g := h.first.increment w
      have k := Cloud.Side.at_left (v := x) (t := t-x) (z := z)
          (A := A) (B := B) (by rwa [add_sub_cancel]) j
      rw [add_sub_cancel] at k
      rw [sub_sub_sub_cancel_right,sub_sub_sub_cancel_right,sub_sub_sub_cancel_right,
          ← mul_div_assoc,div_le_iff₀ (A.den_pos _),one_mul]
      exact ⟨sub_le_sub_right (A.predict_mono w) _,
          by rwa [show t-x-z = t-y by unfold y;ring],k⟩
    intro j
    have w : t ≤ y := by unfold y; linarith
    have g := h.first.increment w
    have q := odds_lower w (A := A) (B := B) (fun a _ => h.dist a)
    have o : A.odds B t = 0 := by rw [odds,e,sub_self]
    rw [o,sub_zero] at q
    rw [sub_sub_sub_cancel_right,sub_sub_sub_cancel_right,sub_sub_sub_cancel_right,
        show z-(t-x) = y-t by unfold y;ring,← odds_exp]
    exact ⟨sub_le_sub_right (A.predict_mono w) _,g,Real.exp_le_exp.mpr q⟩

end Pair
end Binary

end

end Witsenhausen.Anchor
