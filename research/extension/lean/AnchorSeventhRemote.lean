import AnchorSeventhWindow

/-! Interval curves used in the convolution replay. The incoming
logarithmic mass ratio is bounded independently at the two endpoints. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace SeventhTest

open Shape Lateral

variable {s t v y z u d a b c r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

namespace Window

variable {W : Window}

variable {P : Pair}

def topRatio := logRatio 31.97209 40.37449
def bottomRatio := logRatio 31.97211 40.36884

def inLow (u z : ℝ) :=
    logistic (bottomRatio + 8.731*(z-u-8.731/2) + gapLog (0.027*max (u-z) 0))

def inHigh (u z : ℝ) :=
    logistic (topRatio + 8.697*(z-u-8.697/2) + bias 0.0341 0.027 (8.731+0.66))

def outLow (d c z : ℝ) := logistic (d*(z-c))
def outHigh (d c z : ℝ) := logistic (d*(z-c) + bias 0.027 0.023 d)

theorem logRatio_le {x y : ℝ} (a : x ≤ s) (b : t ≤ y) (c : s < t) :
        logRatio s t ≤ logRatio x y := by
    refine Real.log_le_log (logRatio_pos c) (sub_le_sub ?_ le_rfl)
    have m (u v : ℝ) (w : u ≤ v) : survival v ≤ survival u := by
        rcases w.eq_or_lt with rfl|j
        · exact le_rfl
        exact (survival_strict j).le
    exact div_le_div₀ (survival_pos _).le (m _ _ a) (survival_pos _) (m _ _ b)

theorem Incoming.distances (h : W.Incoming) : W.d ∈ Icc (8.697:ℝ) 8.731 := by
    unfold d
    constructor <;> linarith only [h.target.1,h.target.2,h.atom.1,h.atom.2]

theorem in_bounds (h : W.Incoming) (e : z ≤ 7) :
        bottomRatio+8.731*(z-W.u-8.731/2) ≤ W.basic z ∧
        W.basic z ≤ topRatio+8.697*(z-W.u-8.697/2) := by
    have k : z-W.u ≤ 7 := by linarith only [h.test.1,e]
    have p := h.distances
    constructor
    · refine add_le_add (logRatio_le h.start.2 h.second.1 (by norm_num)) ?_
      linarith only [mul_nonneg (sub_nonneg.mpr p.2)
          (show 0 ≤ W.d+8.731-2*(z-W.u) by linarith only [p.1,k])]
    refine add_le_add (logRatio_le h.start.1 h.second.2
        (by linarith only [h.start.2,h.second.1])) ?_
    linarith only [mul_nonneg (sub_nonneg.mpr p.1)
        (show 0 ≤ W.d+8.697-2*(z-W.u) by linarith only [p.1,k])]

theorem out_eq (g : W.Outgoing) (z : ℝ) : W.basic z = W.d*(z-W.cut) := by
    have n : 0 < W.d := by linarith only [g.gap.1]
    rw [basic,g.low,cut,crossing,logRatio]
    field_simp
    ring

theorem in_prob (h : W.Compared P z) (i : W.Incoming) (k : 0 ≤ z) :
        P.prob ∈ Icc (inLow W.u z) (inHigh W.u z) := by
    obtain ⟨l,r⟩ := in_bounds i h.range.2
    have v := h.lower_log
    have w := h.high k
    rw [right_slope,i.right] at v
    rw [i.left,i.right] at w
    rw [probability h]
    refine ⟨logistic_mono ((add_le_add l le_rfl).trans v),
        logistic_mono (w.trans (add_le_add r ?_))⟩
    exact bias_increases (by norm_num) (add_le_add i.distances.2 i.test.2) (by norm_num)

theorem out_prob (h : W.Compared P z) (i : W.Outgoing) (k : 0 ≤ z) :
        P.prob ∈ Icc (outLow W.d W.cut z) (outHigh W.d W.cut z) := by
    have v := h.lower_log
    have w := h.high k
    rw [right_slope,i.low,zero_sub,max_eq_right (neg_nonpos.mpr k),
        mul_zero,gapLog,sub_zero,Real.log_one,add_zero,out_eq i] at v
    rw [out_eq i,i.left,i.right,i.low,add_zero] at w
    rw [probability h]
    exact ⟨logistic_mono v,logistic_mono w⟩

structure NegativeCells : Prop where
    prior : Real.exp (topRatio - 8.697^2/2 + bias 0.0341 0.027 (8.731+0.66+7)) ≤ 1e-9
    next : Real.exp (-(8.4*2.6) + bias 0.027 0.023 (12.125+7)) ≤ 1e-9

theorem dark_prob (w : NegativeCells) (h : W.Compared P z) (k : z ≤ 0) :
        P.prob ≤ 1e-9 := by
    have v := h.dark k
    apply negligible h
    rcases h.box with i|i
    · rw [i.left,i.right] at v
      apply le_trans _ w.prior
      refine Real.exp_le_exp.mpr (v.trans (add_le_add ?_ ?_))
      · apply (in_bounds i h.range.2).2.trans
        linarith only [k,i.test.1]
      exact bias_increases (by norm_num)
          (add_le_add (add_le_add i.distances.2 i.test.2) le_rfl) (by norm_num)
    rw [out_eq i,i.left,i.right,i.low,add_zero] at v
    apply le_trans _ w.next
    refine Real.exp_le_exp.mpr (v.trans (add_le_add ?_ ?_))
    · linarith only [mul_le_mul i.gap.1
          (show 2.6 ≤ W.cut-z by linarith only [k,i.center.1]) (by norm_num)
          (show 0 ≤ W.d by linarith only [i.gap.1])]
    exact bias_increases (by norm_num) (add_le_add i.gap.2 le_rfl) (by norm_num)

/-! Bound the posterior displacement and residual on the two half-lines
before reintroducing the omitted populations. -/

theorem mean_le {x m Q : ℝ} (i : 0 ≤ r) (b : r ≤ m) (j : x ≤ k) (v : 0 ≤ k)
        (a : m*k < 1) (h : m/(1-m*k) ≤ Q) : r/(1-r*x) ≤ Q :=
    (div_le_div₀ (i.trans b) b (sub_pos.mpr a)
        (sub_le_sub_left (mul_le_mul_of_nonneg b j i v) _)).trans h

namespace Compared

variable (h : W.Compared P z)

include h

theorem coarse : P.loss ≤ 0.08 := by
    have u : W.r/(1-W.r*slope (W.obs z) W.A) ≤ 0.08 := by
        rw [left_slope]
        rcases h.box with i|i
        · apply mean_le h.box.positive.1.le i.left.le (k := 8.731+0.66+7) _
              (by norm_num) (by norm_num) (by norm_num)
          exact max_le (by linarith only [i.distances.2,i.test.2,h.range.1]) (by norm_num)
        apply mean_le h.box.positive.1.le i.left.le (k := 12.125+7) _
            (by norm_num) (by norm_num) (by norm_num)
        exact max_le (by linarith only [i.gap.2,i.low,h.range.1]) (by norm_num)
    have v : W.R/(1-W.R*slope (W.obs z) W.B) ≤ 0.08 := by
        rw [right_slope]
        apply mean_le h.box.positive.2.1.le h.box.common.next (k := 7.66) _
            (by norm_num) (by norm_num) (by norm_num)
        exact max_le (by linarith only [h.box.common.test.2,h.range.1]) (by norm_num)
    linarith only [h.excess u v]

theorem in_mean (i : W.Incoming) :
        P.loss ≤ 0.035+0.051*P.prob := by
    have v : W.R/(1-W.R*slope (W.obs z) W.B) ≤ 0.035 := by
        rw [right_slope]
        apply mean_le h.box.positive.2.1.le i.right.le (k := 7.66) _
            (by norm_num) (by norm_num) (by norm_num)
        exact max_le (by linarith only [i.test.2,h.range.1]) (by norm_num)
    by_cases k : 0 ≤ z
    · have u : W.r/(1-W.r*slope (W.obs z) W.A) ≤ 0.051 := by
          rw [left_slope]
          apply mean_le h.box.positive.1.le i.left.le (k := 8.731+0.66) _
              (by norm_num) (by norm_num) (by norm_num)
          exact max_le (by linarith only [i.distances.2,i.test.2,k]) (by norm_num)
      linarith only [h.excess u v,h.prob.1]
    have u : W.r/(1-W.r*slope (W.obs z) W.A) ≤ 0.08 := by
        rw [left_slope]
        apply mean_le h.box.positive.1.le i.left.le (k := 8.731+0.66+7) _
            (by norm_num) (by norm_num) (by norm_num)
        exact max_le (by linarith only [i.distances.2,i.test.2,h.range.1]) (by norm_num)
    linarith only [h.excess u v,h.prob.1]

theorem out_mean (i : W.Outgoing) (k : 0 ≤ z) :
        P.loss ≤ 0.023+(0.041-0.023)*P.prob := by
    have u : W.r/(1-W.r*slope (W.obs z) W.A) ≤ 0.041 := by
        rw [left_slope]
        apply mean_le h.box.positive.1.le i.left.le (k := 12.125) _
            (by norm_num) (by norm_num) (by norm_num)
        exact max_le (by linarith only [i.gap.2,i.low,k]) (by norm_num)
    have v : W.R/(1-W.R*slope (W.obs z) W.B) ≤ 0.023 := by
        rw [right_slope,i.low,i.right,zero_sub,max_eq_right (neg_nonpos.mpr k)]
        norm_num
    linarith only [h.excess u v]

theorem dark_mean (i : W.Outgoing) :
        P.loss ≤ 0.056*P.prob+0.028*(1-P.prob) := by
    apply h.excess
    · rw [left_slope]
      apply mean_le h.box.positive.1.le i.left.le (k := 12.125+7) _
          (by norm_num) (by norm_num) (by norm_num)
      exact max_le (by linarith only [i.gap.2,i.low,h.range.1]) (by norm_num)
    rw [right_slope]
    apply mean_le h.box.positive.2.1.le i.right.le (k := 7) _
        (by norm_num) (by norm_num) (by norm_num)
    exact max_le (by linarith only [i.low,h.range.1]) (by norm_num)

theorem local_range : |W.localError P| ≤ 13 := by
    have m := h.box.common
    have n : 0 ≤ W.d := by linarith only [m.gap.1]
    rw [localError,abs_le]
    constructor
    · linarith only [m.test.1,mul_nonneg n h.prob.1,h.coarse]
    linarith only [m.test.2,mul_le_mul m.gap.2 h.prob.2 h.prob.1 (by norm_num),h.credit]

theorem shadow (w : NegativeCells) (e : z ≤ 0) : |W.localError P| ≤ 1 := by
    have m := h.box.common
    have n : 0 ≤ W.d := by linarith only [m.gap.1]
    rw [localError,abs_le]
    constructor
    · linarith only [m.test.1,mul_nonneg n h.prob.1,h.coarse]
    linarith only [m.test.2,mul_le_mul m.gap.2 (dark_prob w h e) h.prob.1 (by norm_num),
        h.credit]

end Compared

end Window

end SeventhTest

namespace SeventhTest

open Shape Lateral

variable {s t v y z u d a b c r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

namespace Window

variable {W : Window}

variable {P : Pair}

/-! Pointwise domination of omitted likelihoods by the two adjacent
atoms, including the distant right-tail excess above 13.5. -/

/-- Gain at the corner of the early-population region relative to the
left atom. -/
def oldRatio (y a t : ℝ) :=
    (20+(y-t))*Real.exp ((y-a)^2/2-(y-t)^2/2)

theorem decay {x y r v w : ℝ} (p : 0 ≤ y) (q : x ≤ y*(1+w)) (j : w ≤ v-r) :
        x*Real.exp r ≤ y*Real.exp v := by
    have m : x ≤ y*Real.exp (v-r) := by
        apply q.trans
        apply mul_le_mul_of_nonneg_left _ p
        rw [add_comm]
        exact (add_le_add_right j _).trans (Real.add_one_le_exp _)
    apply (mul_le_mul_of_nonneg_right m (Real.exp_pos r).le).trans_eq
    rw [mul_assoc,← Real.exp_add,sub_add_cancel]

theorem old_point {x w y₀ a₀ t₀ : ℝ}
        (e : 1 ≤ a₀-t₀) (i : a₀ ≤ a) (j : y₀ ≤ y) (k : a ≤ y) (m : a₀ ≤ y₀)
        (z : x ≤ t₀) (c : |w-y| ≤ 20) :
        |Panel.term y w x| ≤ oldRatio y₀ a₀ t₀ * phi (y-a) := by
    have v : 1 ≤ y₀-t₀ := by linarith
    have p : 0 ≤ y-x-(y₀-t₀) := by linarith
    have n : 0 ≤ 20+(y₀-t₀) := by linarith
    have b : |x-w| ≤ 20+(y-x) := by
        rw [abs_le] at c ⊢
        constructor <;> linarith
    have u : phi (y-a₀) ≤ phi (y-a) := by
        apply phi_mono
        rw [abs_of_nonneg (sub_nonneg.mpr k),abs_of_nonneg (sub_nonneg.mpr (i.trans k))]
        linarith
    have f : 0 ≤ oldRatio y₀ a₀ t₀ := mul_nonneg n (Real.exp_pos _).le
    rw [Panel.term,abs_mul,abs_of_pos (phi_pos _)]
    refine (mul_le_mul_of_nonneg_right b (phi_pos _).le).trans
        (le_trans ?_ (mul_le_mul_of_nonneg_left u f))
    rw [phi_exp (y-x),phi_exp (y-a₀),oldRatio,mul_left_comm (20+_),
        mul_left_comm _ (phi 0),mul_assoc (20+_),
        ← Real.exp_add]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    apply decay (w := y-x-(y₀-t₀)) n
    · linarith only [mul_le_mul_of_nonneg_right (show 1 ≤ 20+(y₀-t₀) by linarith) p]
    linarith only [mul_nonneg (sub_nonneg.mpr z)
        (show 0 ≤ y-x+(y-t₀)-2 by linarith),mul_nonneg (sub_nonneg.mpr j)
            (show 0 ≤ a₀-t₀-1 by linarith)]

def later (u z : ℝ) := 30*Real.exp (-49.18+8.4*max (u-z) 0)
def bump (u z : ℝ) := (14+8.4)*Real.exp (-(8.4^2)/2+8.4*max (u-z) 0)

theorem later_point {x w : ℝ} (e : b+8.4 ≤ x) (i : |w-b| ≤ 14)
        (j : u-z ≤ 7.66) (v : y = b+u-z) :
        |Panel.term y w x| ≤ bump u z * phi (y-b) := by
    have h : |x-w| ≤ 14+(x-b) := by
        rw [abs_le] at i ⊢
        constructor <;> linarith
    rw [Panel.term,abs_mul,abs_of_pos (phi_pos _),translated y x b,mul_left_comm,bump,
        mul_comm _ (phi (y-b))]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    apply decay (w := (x-b-8.4)/2) (by norm_num)
    · linarith only [e,h]
    have m : max (u-z) 0 ≤ 7.66 := max_le j (by norm_num)
    have a := mul_le_mul_of_nonneg_right (le_max_left (u-z) 0) (show 0 ≤ x-b by linarith)
    rw [v,show b+u-z-b = u-z by ring]
    linarith only [a,mul_nonneg (show 0 ≤ x-b-8.4 by linarith)
        (show 0 ≤ (x-b+8.4)/2-max (u-z) 0-1/2 by linarith)]

def roof := Real.exp (13.5*7.66-13.5^2/2-1)/(13.5-7.66)

theorem roof_positive : 0 < roof := div_pos (Real.exp_pos _) (by norm_num)

theorem roof_point {x : ℝ} (h : y-b ≤ 7.66) :
        Panel.term y (b+13.5) x ≤ roof * phi (y-b) := by
    by_cases e : x ≤ b+13.5
    · exact (mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr e) (phi_pos _).le).trans
          (mul_nonneg roof_positive.le (phi_pos _).le)
    rw [Panel.term,translated y x b,mul_left_comm,mul_comm roof]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    rw [roof,le_div_iff₀ (by norm_num : (0:ℝ) < 13.5-7.66),mul_right_comm,← one_mul (Real.exp
        (13.5*7.66-13.5^2/2-1))]
    apply decay (w := (x-(b+13.5))*(13.5-7.66)-1) zero_le_one (by linarith)
    linarith only [mul_le_mul_of_nonneg_right h (show 0 ≤ x-b by linarith),
        sq_nonneg (x-b-13.5)]

/-! The two past integrals have separate budgets. The second one is
empty for the incoming test, and has small prior mass for the outgoing test. -/

def priorFloor := survival 31.97211-survival 40.36884
def nextFloor := survival 40.37449-survival 47.55

structure CornerCells : Prop where
    early : oldRatio (44.57489-7) 35.87759 28.4 ≤ 9e-7*priorFloor
    old : oldRatio (44.57489+8.4-7) 44.57489 28.4 ≤ 9e-7*nextFloor
    recent : survival 31.97 * oldRatio (44.57489+8.4-7) 44.57489 36.3 ≤
        1e-7*nextFloor
    excess : 1.22*roof*Real.exp (-13.9) ≤ 0.02

theorem survival_mono (h : s ≤ t) : survival t ≤ survival s := by
    rcases h.eq_or_lt with rfl|i
    · exact le_rfl
    exact (survival_strict i).le

theorem Compared.observation (h : W.Compared P z) :
        W.A ≤ W.obs z ∧ |W.localMean P-W.obs z| ≤ 20 := by
    have k : 8.4 ≤ W.B-W.A := h.box.common.gap.1
    unfold obs localMean
    have j := abs_le.mp h.local_range
    unfold action
    constructor
    · linarith only [k,h.range.2,h.box.common.test.1]
    rw [abs_le]
    constructor <;> linarith only [h.range.1,h.range.2,j.1,j.2]

theorem compared_ratio {x w a₀ y₀ t₀ F : ℝ} (h : W.Compared P z)
        (o : 1 ≤ a₀-t₀) (i : a₀ ≤ W.A) (j : y₀ ≤ W.obs z) (m : a₀ ≤ y₀)
        (b : x ≤ t₀) (q : 0 ≤ w) (r : 0 ≤ k)
        (e : w * oldRatio y₀ a₀ t₀ ≤ k*F)
        (f : F ≤ survival W.s-survival W.t) :
        w * |Panel.term (W.obs z) (W.localMean P) x| ≤ k*P.D := by
    obtain ⟨v,c⟩ := h.observation
    have u := old_point o i j v m b c
    have g := e.trans (mul_le_mul_of_nonneg_left f r)
    refine (mul_le_mul_of_nonneg_left u q).trans ?_
    rw [← mul_assoc]
    refine (mul_le_mul_of_nonneg_right g (phi_pos _).le).trans ?_
    rw [mul_assoc,mul_comm _ (phi _)]
    exact mul_le_mul_of_nonneg_left h.bare r

theorem Outgoing.y_min (e : W.Outgoing) (v : z ≤ 7) :
        44.57489+8.4-7 ≤ W.obs z := by
    have k := e.gap.1
    unfold d at k
    unfold obs action
    linarith only [v,k,e.atom.1,e.low]

theorem Outgoing.floor (e : W.Outgoing) : nextFloor ≤ survival W.s-survival W.t :=
    sub_le_sub (survival_mono e.start.2) (survival_mono e.second.1)

theorem ancient (w : CornerCells) (h : W.Compared P z) {x : ℝ} (b : x ≤ 28.4) :
        |Panel.term (W.obs z) (W.localMean P) x| ≤ 9e-7*P.D := by
    rw [← one_mul |Panel.term _ _ _|]
    rcases h.box with e|e
    · have g : 44.57489-7 ≤ W.obs z := by
          unfold obs
          linarith only [e.action.1,h.range.2]
      exact compared_ratio h (by norm_num) e.atom.1 g (by norm_num)
          b zero_le_one (by norm_num) (by simpa using w.early : 1*_ ≤ 9e-7*priorFloor)
          (sub_le_sub (survival_mono e.start.2) (survival_mono e.second.1))
    exact compared_ratio h (by norm_num) e.atom.1 (e.y_min h.range.2) (by norm_num)
        b zero_le_one (by norm_num) (by simpa using w.old : 1*_ ≤ 9e-7*nextFloor) e.floor

theorem recent (w : CornerCells) (h : W.Compared P z) (e : W.Outgoing)
        {x : ℝ} (b : x ≤ 36.3) :
        survival 31.97 * |Panel.term (W.obs z) (W.localMean P) x| ≤ 1e-7*P.D :=
    compared_ratio h (by norm_num) e.atom.1 (e.y_min h.range.2) (by norm_num)
        b (survival_pos _).le (by norm_num) w.recent e.floor

theorem bounded_average {S : Set ℝ} (m : source.real S ≤ r) (c : 0 < r)
        (q : 0 ≤ k) (j : ∀ x ∈ S, r*|f x| ≤ k) :
        |∫ x in S, f x ∂source| ≤ k := by
    rw [← Real.norm_eq_abs]
    apply le_trans (norm_setIntegral_le_of_norm_le_const (measure_lt_top _ _)
        (C := k/r) ?_)
    · exact (mul_le_mul_of_nonneg_left m (div_nonneg q c.le)).trans_eq
          (div_mul_cancel₀ k c.ne')
    intro x e
    rw [Real.norm_eq_abs,le_div_iff₀ c,mul_comm]
    exact j x e

def oldCharge (W : Window) (f : ℝ → ℝ) (P : Pair) (z : ℝ) :=
    ∫ x in Iio W.s, Panel.term (W.obs z) (W.localMean P) (f x) ∂source

theorem Data.before (h : W.Data p) (w : CornerCells)
        (g : W.Compared P z) : |W.oldCharge p.signal P z| ≤ 1e-6*P.D := by
    have j := (Panel.term_int p.measurable_signal (W.obs z) (W.localMean P))
    have k : source.real (Iio h.early) ≤ 1 :=
        (measureReal_mono (subset_univ _)).trans_eq (by simp)
    have t : source.real (Ioo h.early W.s) ≤ survival 31.97 :=
        (measureReal_mono Ioo_subset_Ioi_self).trans (survival_mono h.close)
    unfold oldCharge
    rw [← source_cut h.between,integral_add_measure j.integrableOn j.integrableOn]
    have u := g.left.positive
    apply le_trans (abs_add_le _ _)
    apply le_trans (b := 9e-7*P.D+1e-7*P.D) _ (by linarith)
    refine add_le_add (bounded_average k zero_lt_one (by positivity) fun x e => ?_)
        (bounded_average t (survival_pos _) (by positivity) fun x e => ?_)
    · rw [one_mul]
      exact ancient w g (h.first x e)
    exact recent w g (h.second x e).2 (h.second x e).1

/-! Charge the future likelihoods to the current strip density. On the
negative half their contribution to the centered moment is nonnegative. -/

theorem checked_exp : Real.exp (7*0.027+0.027^2) ≤ 1.22 * (1-1e-6) := by
    have i := pow_le_pow_left₀ (Real.exp_pos ((7*0.027+0.027^2)/32)).le
        (Real.exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)) 32
    rw [← Real.exp_nat_mul,show ((32:ℕ):ℝ)*((7*0.027+0.027^2)/32) =
        7*0.027+0.027^2 by norm_num] at i
    exact i.trans (by norm_num)

theorem Compared.last (h : W.Compared P z) : W.Last z ≤ 1.22*P.E := by
    have j := h.box.common
    have a := mul_le_mul (max_le (show z-W.u ≤ 7 by linarith only [h.range.2,j.test.1])
        (by norm_num : (0:ℝ) ≤ 7)) j.next h.box.positive.2.1.le (by norm_num)
    have v := pow_le_pow_left₀ h.box.positive.2.1.le j.next 2
    have k := (Real.exp_le_exp.mpr (show max (z-W.u) 0*W.R + W.R^2 ≤ 7*0.027+0.027^2
        by linarith only [a,v])).trans checked_exp
    have r := h.right_bottom
    rw [jensen_eq,Real.exp_neg,← div_eq_mul_inv] at r
    have p := div_nonneg (W.last_pos z).le
        (Real.exp_pos (max (z-W.u) 0*W.R + W.R^2)).le
    have t := mul_le_mul_of_nonneg_left k p
    rw [div_mul_cancel₀ _ (Real.exp_pos _).ne'] at t
    linarith only [t,r]

theorem Compared.future (h : W.Compared P z) {x : ℝ} (u : 0 ≤ k)
        (v : 1.22*k*Real.exp (-13.9) ≤ x) :
        k*phi (W.obs z-W.B) * survival W.v ≤ x*P.E := by
    have j := (div_le_iff₀ (survival_pos _)).mp h.box.common.tail
    have i := mul_le_mul_of_nonneg_left j (mul_nonneg u (phi_pos (W.obs z-W.B)).le)
    have g := mul_le_mul_of_nonneg_left h.last (mul_nonneg u (Real.exp_pos (-13.9)).le)
    unfold Last at g
    linarith only [g,i,mul_le_mul_of_nonneg_right v h.right.positive.le]

def newCharge (W : Window) (f : ℝ → ℝ) (P : Pair) (z : ℝ) :=
    ∫ x in Ioi W.v, Panel.term (W.obs z) (W.localMean P) (f x) ∂source

theorem Data.after (h : W.Data p) (g : W.Compared P z) :
        |W.newCharge p.signal P z| ≤ later W.u z * P.E := by
    have e : |W.localMean P-W.B| ≤ 14 := by
        unfold localMean action
        rw [abs_le]
        obtain ⟨i,j⟩ := abs_le.mp g.local_range
        constructor <;> linarith only [i,j,g.box.common.test.1,g.box.common.test.2]
    have b : 0 ≤ bump W.u z := by unfold bump; positivity
    have k : 1.22*bump W.u z*Real.exp (-13.9) ≤ later W.u z := by
        unfold bump later
        rw [mul_assoc (1.22:ℝ),mul_assoc,← Real.exp_add,
            show -(8.4^2)/2+8.4*max (W.u-z) 0+-13.9 =
                -49.18+8.4*max (W.u-z) 0 by ring]
        linarith only [Real.exp_pos (-49.18+8.4*max (W.u-z) 0)]
    unfold newCharge
    rw [← Real.norm_eq_abs]
    refine (norm_setIntegral_le_of_norm_le_const (measure_lt_top _ _) ?_).trans
        (g.future b k)
    intro x j
    rw [Real.norm_eq_abs]
    exact later_point (h.late _ j) e (by linarith only [g.box.common.test.2,g.range.1]) rfl

theorem Data.nonneg (h : W.Data p) (g : W.Compared P z) (w : NegativeCells)
        (k : z ≤ 0) : 0 ≤ W.newCharge p.signal P z := by
    refine setIntegral_nonneg measurableSet_Ioi fun x i => mul_nonneg
        (sub_nonneg.mpr ?_) (phi_pos _).le
    apply le_trans _ (h.late x i)
    unfold localMean action
    linarith only [(abs_le.mp (g.shadow w k)).1,g.box.common.test.2]

/-! The full denominator dominates both strip densities. Restore the
omitted terms by a linear balance identity at the local mean. -/

theorem whole (m : Stationary p) (y w : ℝ) :
        density p.signal y*(p.receiver y-w) =
            ∫ x, Panel.term y w (p.signal x) ∂source := by
    simp only [Panel.term,sub_mul]
    rw [integral_sub (numerator_integrable p.measurable_signal y)
        ((kernel_integrable p.measurable_signal y).const_mul _),integral_const_mul,
        m.bayes,mul_sub,density_mul_posterior p.measurable_signal y,mul_comm _ w]
    rfl

theorem partial_charge (m : Measurable f) (s t a y w : ℝ) :
        (∫ x in Ioo s t, Panel.term y w (f x) ∂source) =
            excessMass f s t a y+(a-w)*signalMass f s t y := by
    unfold signalMass excessMass
    rw [← integral_const_mul,← integral_add (Panel.term_int m _ _).integrableOn
        ((kernel_integrable m _).const_mul _).integrableOn]
    congr 1
    ext x
    unfold Panel.term
    ring

namespace Data

variable (h : W.Data p)

include h

theorem cover (i : Integrable f source) :
        (∫ x, f x ∂source) =
        (∫ x in Iio W.s, f x ∂source) + (∫ x in Ioo W.s W.t, f x ∂source) +
        (∫ x in Ioo W.t W.v, f x ∂source) + ∫ x in Ioi W.v, f x ∂source := by
    rw [← integral_add_measure i.integrableOn i.integrableOn,source_cut h.left.width.le,
        ← integral_add_measure i.integrableOn i.integrableOn,source_cut h.right.width.le,
        ← integral_add_measure i.integrableOn i.integrableOn,source_split]

theorem lower_density (a : P = W.adjacent p.signal z) :
        P.D + P.E ≤ density p.signal (W.obs z) := by
    subst P
    unfold density
    rw [h.cover (kernel_integrable p.measurable_signal (W.obs z))]
    exact (add_le_add (le_add_of_nonneg_left (integral_nonneg (fun _ => (phi_pos _).le)))
        le_rfl).trans (le_add_of_nonneg_right (integral_nonneg fun _ => (phi_pos _).le))

theorem difference (g : W.Compared P z) (a : P = W.adjacent p.signal z) :
        density p.signal (W.obs z)*(W.localError P-residue p.receiver W.action z) =
        W.oldCharge p.signal P z + W.newCharge p.signal P z := by
    rw [show W.localError P-residue p.receiver W.action z =
        p.receiver (W.obs z)-W.localMean P by unfold obs residue localMean; ring,
        whole h.stat,h.cover (Panel.term_int p.measurable_signal _ _),
        partial_charge p.measurable_signal W.s W.t W.A,
        partial_charge p.measurable_signal W.t W.v W.B,add_assoc _ _ (excessMass _ _ _ _ _+_)]
    subst P
    have v := g.local_eq
    simp only [adjacent] at v ⊢
    rw [v,add_zero]
    rfl

theorem roof (w : CornerCells) (g : W.Compared P z) (a : P = W.adjacent p.signal z) :
        p.receiver (W.obs z) ≤ W.B+13.5+0.02 := by
    let c := W.B+13.5
    let F x := Panel.term (W.obs z) c (p.signal x)
    have i : Integrable F source := Panel.term_int p.measurable_signal _ _
    have k : (∫ x in Iio W.v, F x ∂source) ≤ 0 := by
        apply setIntegral_nonpos measurableSet_Iio
        intro x e
        obtain ⟨l,j,n⟩ := exists_between (max_lt h.right.width (mem_Iio.mp e))
        obtain ⟨j₁,j₂⟩ := max_lt_iff.mp j
        have t := (h.right.values l ⟨j₁,n⟩).2
        have m := g.box.common.far
        unfold inc at m t
        refine mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr
            ((h.stat.ordered j₂.le).trans ?_)) (phi_pos _).le
        unfold c
        linarith only [t,m,n]
    have r : (∫ x in Ioi W.v, F x ∂source) ≤ 0.02*P.E := by
        have l := g.future roof_positive.le w.excess
        rw [mul_comm _ (survival _),survival,← smul_eq_mul,← setIntegral_const] at l
        refine le_trans (setIntegral_mono_on i.integrableOn (integrable_const _).integrableOn
            measurableSet_Ioi (fun x _ => roof_point ?_)) l
        unfold obs action
        linarith only [g.box.common.test.2,g.range.1]
    have b := whole h.stat (W.obs z) c
    change _ = ∫ x, F x ∂source at b
    rw [← source_split W.v,integral_add_measure i.integrableOn i.integrableOn] at b
    apply le_of_mul_le_mul_left _ (density_pos p.measurable_signal (W.obs z))
    change _ ≤ _ * (c+0.02)
    linarith only [k,r,b,h.lower_density a,g.left.positive]

end Data

end Window

end SeventhTest

end

end Witsenhausen.Anchor
