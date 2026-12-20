import AnchorAtomCost

/-! Crossing interval and scalar Gaussian tests for a single insertion.
The pointwise extrema range over numbers independently at each z. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

/-- A lower integral of the positive part exceeds an upper integral of
the negative part. No regularity of either extremizer is needed. -/
def PositiveTest (S : ℝ → ℝ → Prop) : Prop :=
    (∫⁻ z, ⨆ x : {x // S z x}, ENNReal.ofReal (-x.val) ∂noise) <
    (∫⁻ z, ⨅ x : {x // S z x}, ENNReal.ofReal x.val ∂noise)

theorem PositiveTest.sound {S : ℝ → ℝ → Prop} (w : PositiveTest S) {f : ℝ → ℝ}
        (i : Integrable f noise) (p : ∀ z, S z (f z)) : 0 < ∫ z, f z ∂noise := by
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part i, sub_pos]
    apply (ENNReal.toReal_lt_toReal i.neg.lintegral_lt_top.ne i.lintegral_lt_top.ne).mpr
    exact lt_of_le_of_lt (lintegral_mono fun z =>
        le_iSup (fun x : {x // S z x} => ENNReal.ofReal (-x.val)) ⟨_,p z⟩)
        (w.trans_le (lintegral_mono fun z =>
            iInf_le (fun x : {x // S z x} => ENNReal.ofReal x.val) ⟨_,p z⟩))

namespace Past

variable {P : Past} {a b c u x z : ℝ}

structure Ready (P : Past) (a b : ℝ) : Prop where
    behind : P.Behind a
    gap : 6 ≤ b-a
    near : P.mass ≤ P.old.μ.real (Icc (a-(b-a)/5) a)
    clear : P.Clear b

structure Crossing (P : Past) (a u c : ℝ) : Prop where
    behind : P.Behind a
    gap : 6 ≤ u-a
    location : c ∈ Icc (1.8:ℝ) (0.6*(u-a))
    equal : P.h u c = 1/2

theorem Behind.extend (e : P.Behind a) (h : 6 ≤ b-a) (k : P.Clear b) (j : b ≤ u) :
        P.Clear u := by
    refine le_trans (integral_mono_ae (P.old.den_int (u-1.8)) (P.old.den_int (b-1.8)) ?_) k
    filter_upwards [e] with x hx
    apply phi_mono
    rw [abs_of_nonneg (show 0 ≤ b-1.8-x by linarith), abs_of_nonneg
        (show 0 ≤ u-1.8-x by linarith)]
    linarith

theorem Ready.root (w : P.Ready a b) (k : b ≤ u) : ∃ c, P.Crossing a u c := by
    let t := 0.6*(u-a)
    have g : 6 ≤ u-a := by linarith only [w.gap,k]
    have h : 1.8 ≤ t := by unfold t; linarith
    have j : P.h u 1.8 ≤ 1/2 := (P.h_le_half _ _).mpr (w.behind.extend w.gap w.clear k)
    have p : 1/2 ≤ P.h u t := by
        rw [h_half]
        refine (mul_le_mul_of_nonneg_right w.near (phi_pos _).le).trans ?_
        rw [← smul_eq_mul,← setIntegral_const]
        refine (setIntegral_mono_on (integrable_const _).integrableOn
            (P.old.den_int _).integrableOn measurableSet_Icc ?_).trans
            (setIntegral_le_integral (P.old.den_int _) (.of_forall fun _ => (phi_pos _).le))
        intro x hx
        apply phi_mono
        rw [abs_of_nonneg (show 0 ≤ t by linarith),abs_le]
        unfold t
        constructor <;> linarith only [hx.1,hx.2,g,k]
    obtain ⟨c,hc,eq⟩ := intermediate_value_Icc h (P.h_cont u).continuousOn
        (show (1/2:ℝ) ∈ Icc (P.h u 1.8) (P.h u t) from ⟨j,p⟩)
    exact ⟨c,w.behind,g,hc,eq⟩

def Window (L c z h : ℝ) : Prop :=
    0 < h ∧ h < 1 ∧
    (z ≤ c → h/(1-h) ≤ Real.exp (L*(z-c))) ∧
    (c ≤ z → Real.exp (L*(z-c)) ≤ h/(1-h))

theorem Crossing.window (w : P.Crossing a u c) (z : ℝ) : Window (u-a) c z (P.h u z) := by
    have t : P.L u c = 0 := by
        apply Real.exp_injective
        rw [exp_L,w.equal]
        norm_num
    refine ⟨(P.bounds _ _).1,(P.bounds _ _).2,fun k => ?_,fun k => ?_⟩
    · rw [← exp_L,Real.exp_le_exp]
      linarith only [w.behind.increase u k,t]
    · rw [← exp_L,Real.exp_le_exp]
      linarith only [w.behind.increase u k,t]

/-- d₂ is the single distance used to normalize both portions of the
curvature estimate. Values before 2 cannot exceed it. -/
def Charge (L c d₂ z x : ℝ) : Prop :=
    ∃ h d : ℝ, Window L c z h ∧ L ≤ d ∧ (z ≤ 2 → d ≤ d₂) ∧
        (2 ≤ z → d₂ ≤ d) ∧ x = score z h d

def Decay (L c z x : ℝ) : Prop :=
    ∃ h : ℝ, Window L c z h ∧ x = h*(z*h-4/3)

structure AtomCells : Prop where
    curvature : ∀ L c d₂ : ℝ, 6 ≤ L → c ∈ Icc 1.8 (0.6*L) → L ≤ d₂ →
        PositiveTest (Charge L c d₂)
    decay : ∀ L c : ℝ, 6 ≤ L → c ∈ Icc 1.8 (0.6*L) → PositiveTest (Decay L c)

theorem Ready.curvature (w : P.Ready a b) (m : AtomCells) (k : b ≤ u) :
        0 < P.A₂ u + P.A₁ u/2 := by
    obtain ⟨c,r⟩ := w.root k
    have test := m.curvature _ _ _ r.gap r.location (w.behind.lower u 2)
    have i : Moderate (fun z => score z (P.h u z) (P.d u z)) := by unfold score; fun_prop
    refine (test.sound (i.integrable 0 1) ?_).trans_le (P.score_le u)
    exact fun z => ⟨_,_,r.window z,w.behind.lower u z,
        fun q => P.d_mono u q,fun q => P.d_mono u q,rfl⟩

theorem Crossing.sign (w : P.Crossing a u c) :
        ∃ t : ℝ, 0 ≤ t ∧ t*P.h u t = 4/3 := by
    have p : a ≤ u := by linarith only [w.gap]
    let v := max c 3
    have h : 0 ≤ v := le_trans (by norm_num) (le_max_right _ _)
    have j : 4/3 ≤ v*P.h u v := by
        have y := mul_le_mul_of_nonneg_left (w.behind.mono p (le_max_left c 3)) h
        change v*P.h u c ≤ v*P.h u v at y
        rw [w.equal] at y
        linarith only [y,show 3 ≤ v from le_max_right _ _]
    obtain ⟨t,ht,e⟩ := intermediate_value_Icc h
        (show Continuous (fun z => z*P.h u z) by fun_prop).continuousOn
        (show (4/3:ℝ) ∈ Icc (0*P.h u 0) (v*P.h u v) from ⟨by norm_num,j⟩)
    exact ⟨t,ht.1,e⟩

theorem Ready.decrease (w : P.Ready a b) (m : AtomCells) (k : b ≤ u) :
        P.A u < -P.A₁ u := by
    obtain ⟨c,r⟩ := w.root k
    obtain ⟨t,p,e⟩ := r.sign
    let f (z : ℝ) := P.h u z*(z*P.h u z-4/3)
    have i : Moderate f := by unfold f; fun_prop
    have h := (m.decay _ _ r.gap r.location).sound (i.integrable 0 1)
        (fun z => ⟨_,r.window z,rfl⟩)
    have j (z : ℝ) : 6 ≤ P.d u z := r.gap.trans (w.behind.lower _ _)
    have d (z : ℝ) : 0 < P.d u z := lt_of_lt_of_le (by norm_num) (j _)
    have lead (z : ℝ) : f z * P.d u t^2 ≤ f z * P.d u z^2 := by
        have mono := r.behind.mono (show a ≤ u by linarith only [r.gap])
        rcases le_total z t with y|y
        · have u₀ := mul_le_mul y (mono y) (P.bounds _ _).1.le p
          exact mul_le_mul_of_nonpos_left (pow_le_pow_left₀ (d _).le (P.d_mono u y) 2)
              (mul_nonpos_of_nonneg_of_nonpos (P.bounds _ _).1.le
                  (sub_nonpos.mpr (u₀.trans_eq e)))
        · have u₀ := mul_le_mul y (mono y) (P.bounds _ _).1.le (p.trans y)
          exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (d _).le (P.d_mono u y) 2)
              (mul_nonneg (P.bounds _ _).1.le (sub_nonneg.mpr (e.ge.trans u₀)))
    let F (z : ℝ) := 2*P.h u z*P.d u z-z*P.h u z^2*P.d u z^2
    let W (z : ℝ) := P.h u z * P.d u z^2
    have low (z : ℝ) : f z * P.d u t^2 ≤ -F z-W z := by
        apply (lead z).trans
        unfold f F W
        have v := mul_le_mul_of_nonneg_left (j z) (mul_nonneg (P.bounds u z).1.le (d z).le)
        linarith only [v]
    have iF : Moderate F := by unfold F; fun_prop
    have iW : Moderate W := by unfold W; fun_prop
    have y := integral_mono ((i.integrable 0 1).mul_const _)
        ((iF.neg.integrable 0 1).sub (iW.integrable 0 1)) low
    simp only [Pi.sub_apply] at y
    rw [integral_mul_const,integral_sub (iF.neg.integrable 0 1) (iW.integrable 0 1),
        integral_neg] at y
    rw [formula,first_formula]
    exact sub_pos.mp ((mul_pos h (sq_pos_of_pos (d t))).trans_le y)

theorem nonneg (P : Past) (u : ℝ) : 0 ≤ P.A u := by
    rw [formula]
    exact integral_nonneg fun z => mul_nonneg (P.bounds u z).1.le (sq_nonneg _)

theorem Ready.signs (w : P.Ready a b) (m : AtomCells) (k : b ≤ u) :
        P.A₁ u < 0 ∧ -P.A₁ u/2 < P.A₂ u := by
    have h := (P.nonneg u).trans_lt (w.decrease m k)
    exact ⟨by linarith only [h],by linarith only [w.curvature m k]⟩

end Past

end

end Witsenhausen.Anchor
