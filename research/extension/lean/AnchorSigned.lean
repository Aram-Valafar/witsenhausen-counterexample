import AnchorOscillator

/-! One-sided errors, priced by the opposite one-sided error at a second action.
Zero prices are allowed. All scalar binary tests refer to the explicit integral. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {g : ℝ → ℝ} {a b p q : ℝ}

def inward (p q d : ℝ) := d^2*p*q/(p+q)

def cross (d p q : ℝ) := ∫ z, inward p (q*tilt d z) d ∂noise

def overRisk (g : ℝ → ℝ) (a : ℝ) := ∫ z, max (err g a z) 0 ^ 2 ∂noise

def underRisk (g : ℝ → ℝ) (a : ℝ) := ∫ z, max (-err g a z) 0 ^ 2 ∂noise

theorem overRisk_nonneg (g : ℝ → ℝ) (a : ℝ) : 0 ≤ overRisk g a :=
    integral_nonneg fun _ => sq_nonneg _

theorem underRisk_nonneg (g : ℝ → ℝ) (a : ℝ) : 0 ≤ underRisk g a :=
    integral_nonneg fun _ => sq_nonneg _

theorem Moderate.positivePart {f : ℝ → ℝ} (h : Moderate f) :
        Moderate (fun z => max (f z) 0) := by
    obtain ⟨c,d,hc,k⟩ := h.bound
    refine ⟨h.measurable.max measurable_const,c,d,hc,fun z => ?_⟩
    rw [abs_of_nonneg (le_max_right _ _)]
    exact max_le ((le_abs_self _).trans (k z)) ((abs_nonneg _).trans (k z))

theorem Moderate.neg {f : ℝ → ℝ} (h : Moderate f) : Moderate (fun z => -f z) := by
    simpa only [zero_sub] using (moderate_const 0).sub h

theorem split_risk (h : Moderate g) (a : ℝ) : overRisk g a + underRisk g a = risk g a := by
    have t := h.err a
    rw [overRisk, underRisk, ← integral_add (t.positivePart.sq.integrable _ _)
        (t.neg.positivePart.sq.integrable _ _)]
    apply integral_congr_ae
    filter_upwards with z
    change _ = err g a z ^ 2
    rcases le_total (err g a z) 0 with u|u
    · rw [max_eq_right u, max_eq_left (neg_nonneg.mpr u)]; ring
    · rw [max_eq_right (neg_nonpos.mpr u), max_eq_left u]; ring

theorem overRisk_le (h : Moderate g) (a : ℝ) : overRisk g a ≤ risk g a :=
    (le_add_of_nonneg_right (underRisk_nonneg _ _)).trans (split_risk h a).le

theorem underRisk_le (h : Moderate g) (a : ℝ) : underRisk g a ≤ risk g a :=
    (le_add_of_nonneg_left (overRisk_nonneg _ _)).trans (split_risk h a).le

theorem inward_le (hp : 0 ≤ p) (hq : 0 ≤ q) {d : ℝ} (hd : 0 ≤ d) (u v : ℝ)
        (h : d ≤ u + v) : inward p q d ≤ p*u^2 + q*v^2 := by
    unfold inward
    rcases (add_nonneg hp hq).eq_or_lt with e|e
    · rw [← e, div_zero]; positivity
    rw [div_le_iff₀ e]
    have u1 : d^2 ≤ (u+v)^2 := pow_le_pow_left₀ hd h 2
    nlinarith only [mul_le_mul_of_nonneg_right u1 (mul_nonneg hp hq), sq_nonneg (p*u-q*v)]

theorem tilt_pos (d z : ℝ) : 0 < tilt d z := Real.exp_pos _

theorem inward_integrable (d : ℝ) (hp : 0 ≤ p) (hq : 0 ≤ q) :
        Integrable (fun z => inward p (q*tilt d z) d) noise := by
    refine (integrable_const (p*d^2)).mono'
        (Measurable.aestronglyMeasurable (by unfold inward; fun_prop)) ?_
    filter_upwards with z
    have ht := tilt_pos d z
    rw [Real.norm_eq_abs, abs_of_nonneg (by unfold inward; positivity), inward]
    rcases hq.eq_or_lt with h|h
    · rw [← h, zero_mul, mul_zero, zero_div]; positivity
    rw [div_le_iff₀ (by positivity)]
    nlinarith only [sq_nonneg (p*d)]

theorem signed_price (h : Moderate g) (hab : a ≤ b) (hp : 0 ≤ p) (hq : 0 ≤ q) :
        cross (b-a) p q ≤ p*overRisk g a + q*underRisk g b := by
    let f (z : ℝ) := max (-(g (a+z)-b)) 0 ^ 2
    have hf : Moderate f := ((h.translate a).sub (moderate_const b)).neg.positivePart.sq
    have eq : underRisk g b = smooth f (b-a) := by
        rw [smooth_eq hf.measurable]
        unfold f underRisk err
        simp_rw [← add_assoc, add_sub_cancel]
    have i := (h.err a).positivePart.sq.integrable 0 1
    have j := (hf.mul (moderate_tilt (b-a))).integrable 0 1
    rw [eq, overRisk, smooth, ← integral_const_mul, ← integral_const_mul,
        ← integral_add (i.const_mul p) (j.const_mul q)]
    apply integral_mono (inward_integrable _ hp hq) ((i.const_mul p).add (j.const_mul q))
    intro z
    unfold f err
    simp only [Pi.add_apply]
    rw [mul_comm (max _ _ ^ 2) (tilt _ _), ← mul_assoc q]
    exact inward_le hp (mul_nonneg hq (tilt_pos _ _).le) (sub_nonneg.mpr hab)
        _ _ (by linarith [le_max_left (g (a+z)-a) 0, le_max_left (-(g (a+z)-b)) 0])

theorem full_price (h : Moderate g) (hab : a ≤ b) (hp : 0 ≤ p) (hq : 0 ≤ q) :
        cross (b-a) p q ≤ p*risk g a + q*risk g b :=
    (signed_price h hab hp hq).trans (add_le_add
        (mul_le_mul_of_nonneg_left (overRisk_le h _) hp)
        (mul_le_mul_of_nonneg_left (underRisk_le h _) hq))

structure FloorCells : Prop where
    short : ∃ k : ℝ, 1 < k ∧ k*1.98 ≤ Real.pi ∧ 0.36672788 < crest k + 0.08/k^2
    long : ∀ d : ℝ, 1.98 ≤ d → 0.36672788 < d^2/100 + cross d 1 1/2
    near : ∃ k : ℝ, 1 < k ∧ k*(11/8) ≤ Real.pi ∧ 0.305 < crest k
    apart : ∀ d : ℝ, 11/8 ≤ d → d ≤ 61/16 → 2*0.305 < cross d 1 1

theorem tie_floor (c : FloorCells) (h : Moderate g) {x : ℝ}
        (hab : a < b) (ha : Best g x a) (hb : Best g x b) :
        0.36672788 < conditional g x a := by
    rcases le_total (b-a) 1.98 with l|l
    · obtain ⟨k,hk,t,y⟩ := c.short
      exact y.trans_le (short_tie h hk hab
          ((mul_le_mul_of_nonneg_left l (by linarith)).trans t) ha hb)
    have u := full_price h hab.le zero_le_one zero_le_one
    have e := hb a
    unfold conditional at e ⊢
    exact (c.long _ l).trans_le (by nlinarith [sq_nonneg (a+b-2*x)])

theorem apart_ordered (c : FloorCells) (h : Moderate g)
        (ha : risk g a ≤ 0.305) (hb : risk g b ≤ 0.305) (l : 11/8 ≤ b-a) : 61/16 < b-a := by
    by_contra! e
    linarith [c.apart _ l e, full_price h (by linarith : a ≤ b) zero_le_one zero_le_one]

theorem low_apart (c : FloorCells) (h : Moderate g)
        (ha : risk g a ≤ 0.305) (hb : risk g b ≤ 0.305) (r : |b-a| ≤ 61/16) :
        |b-a| < 11/8 := by
    by_contra! l
    rcases le_total a b with e|e
    · rw [abs_of_nonneg (sub_nonneg.mpr e)] at l r
      exact (apart_ordered c h ha hb l).not_ge r
    · rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr e)] at l r
      exact (apart_ordered c h hb ha l).not_ge r

theorem low_order (c : FloorCells) (h : Moderate g)
        (ha : risk g a ≤ 0.305) (hb : risk g b ≤ 0.305)
        (hab : a < b) (l : b-a ≤ 11/8) : velocity g a < velocity g b := by
    obtain ⟨k,hk,t,y⟩ := c.near
    exact risk_velocity_order h hk hab ((mul_le_mul_of_nonneg_left l (by linarith)).trans t)
        (ha.trans_lt y) (hb.trans_lt y)

structure Well (g : ℝ → ℝ) (a : ℝ) : Prop where
    height : risk g a ≤ 0.305
    flat : velocity g a = 0

theorem Well.separated (c : FloorCells) (h : Moderate g)
        (ha : Well g a) (hb : Well g b) (hab : a < b) : 61/16 < b-a := by
    apply apart_ordered c h ha.height hb.height
    by_contra! y
    have u := low_order c h ha.height hb.height hab y.le
    linarith [ha.flat, hb.flat]

theorem Well.close_eq (c : FloorCells) (h : Moderate g) (ha : Well g a) (hb : Well g b)
        (l : |b-a| ≤ 61/16) : a = b := by
    rcases lt_trichotomy a b with e|e|e
    · linarith [(abs_le.mp l).2,ha.separated c h hb e]
    · exact e
    · linarith [(abs_le.mp l).1,hb.separated c h ha e]

theorem low_well (c : FloorCells) (h : Moderate g) (ha : risk g a ≤ 0.305) :
        ∃ b, Well g b ∧ |b-a| < 11/8 ∧ risk g b ≤ risk g a := by
    have mem : a ∈ Icc (a-2) (a+2) := ⟨by linarith, by linarith⟩
    obtain ⟨b, hb, u⟩ := isCompact_Icc.exists_isMinOn ⟨a,mem⟩
        (risk_differentiable h).continuous.continuousOn
    have l : risk g b ≤ risk g a := u mem
    have y := low_apart c h ha (l.trans ha) (abs_le.mpr
        ⟨by linarith [hb.1], by linarith [hb.2]⟩)
    have e : Icc (a-2) (a+2) ∈ 𝓝 b :=
        Icc_mem_nhds (by linarith [(abs_lt.mp y).1]) (by linarith [(abs_lt.mp y).2])
    exact ⟨b,⟨l.trans ha, (u.isLocalMin e).hasDerivAt_eq_zero (risk_deriv h b)⟩,y,l⟩

theorem Well.unique (c : FloorCells) (h : Moderate g) (ha : Well g a) (hb : Best g a b) :
        b = a := by
    have u := hb a
    unfold conditional at u
    have l : risk g b ≤ 0.305 := by nlinarith [ha.height, sq_nonneg (b-a)]
    have w : |b-a| ≤ 61/16 := by
        apply abs_le.mpr
        constructor <;> nlinarith [ha.height, risk_nonneg g b]
    obtain ⟨lo,hi⟩ := abs_lt.mp (low_apart c h ha.height l w)
    rcases lt_trichotomy a b with e|e|e
    · linarith [low_order c h ha.height l e hi.le,ha.flat,hb.stationary h]
    · exact e.symm
    · linarith [low_order c h l ha.height e (by linarith),ha.flat,hb.stationary h]

theorem Well.fixed (c : FloorCells) (h : Moderate g) {s : ℝ → ℝ}
        (ha : Well g a) (r : Response s g) : s a = a := ha.unique c h (r a)

theorem Well.best (c : FloorCells) (h : Moderate g) (ha : Well g a) : Best g a a := by
    obtain ⟨u,hu⟩ := best_exists h a
    exact ha.unique c h hu ▸ hu

end

end Witsenhausen.Anchor
