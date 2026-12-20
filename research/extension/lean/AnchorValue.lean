import AnchorRows
import Contact

/-! Endpoints of the certified value interval. The first energy test gives
the inputs of the seventh-cut exclusion. The second uses the resulting
fifteen bands. The upper comparison only requires a feasible policy. -/

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

def lowerH : ℝ := 0.166922310095540647682618268095167548
def upperH : ℝ := 0.166922310095540647682618268095955927
def reference13 : ℝ := 0.16692231009554064768162348740
def reference15 : ℝ := 0.166922310095540647682618268095167548812540224030075

theorem enclosure_arithmetic :
        (0.16692231009554064768162347 : ℝ) < reference13 - 1e-26 - 6.12e-27 ∧
        lowerH < reference15 - 2e-52 - 1e-37 - 1.80e-52 ∧
        reference15 + 2e-52 + (7.88377440218226e-31 + 3.29e-46) + 1e-37 < upperH ∧
        upperH - lowerH = 7.88379e-31 ∧ upperH < trialCap := by
    norm_num [lowerH, upperH, reference13, reference15, trialCap]

/-- The rows are indexed by positive observation sites. The analytic input
is the cost difference before the weighted Gram comparison. -/
structure Energy (n m : ℕ) (J base err margin saving : ℝ) where
    Z : Fin m → Fin n → ℝ
    w : Fin n → ℝ
    t : Fin n → ℝ
    c : Fin n → ℝ
    r : Fin n → ℝ
    D : Fin m → ℝ
    bound : ∀ j i, 0 ≤ Z j i
    weights : ∀ i, 0 < w i
    fractions : ∀ i, margin < 1 - c i
    observation : ∀ j, |D j| ≤ ∑ i, Z j i * (w i * t i)
    rows : ∀ i, ∑ k, (∑ j, Z j i * Z j k) * w k ≤ c i * w i
    allowance : 2 * ∑ i, r i ^ 2 / (1 - c i) < saving
    difference : (∑ i, ((w i * t i)^2 - 2 * r i * (w i * t i))) -
        ∑ j, D j ^ 2 ≤ (J - base + err) / 2

theorem Energy.price {n m : ℕ} {J base err margin saving : ℝ}
        (h : Energy n m J base err margin saving) (hm : 0 < margin) :
        base - err - saving < J := by
    have c (i : Fin n) : h.c i < 1 := by linarith [h.fractions i]
    have k := Contact.receiver_energy h.Z h.w h.t h.c h.r h.D J base err
        h.bound h.weights c h.observation h.rows h.difference
    have u := (Finset.sum_nonneg (fun i _ =>
        mul_nonneg (sub_nonneg.mpr (c i).le) (sq_nonneg _))).trans k
    linarith only [u, h.allowance]

def OddCanonical (p : Policy) : Prop :=
    p.signal =ᵐ[source] reflect p.signal ∧ ∀ y, p.receiver (-y) = -p.receiver y

variable {p : Policy} {a : Chart} {book : Scores}

theorem ThroughG.odd (h : ThroughG book) (hp : Regular p) : OddCanonical p := by
    have m := h.unique p (mirror p) hp.minimum hp.minimum.mirror
    have ce : Continuous (reflect p.receiver) := (hp.continuous.comp continuous_neg).neg
    have er : p.receiver = reflect p.receiver :=
        (hp.continuous.ae_eq_iff_eq volume ce).mp m.2
    refine ⟨m.1, fun y => ?_⟩
    simpa only [reflect, neg_neg] using congrFun er (-y)

def seventhCut (a : Chart) := a.cut false 1
def seventhAction (p : Policy) (a : Chart) := after p false (seventhCut a)

structure Thirteen (p : Policy) (a : Chart) : Prop where
    energy : Nonempty (Energy 13 (60*384) (cost p).toReal reference13 1e-26 0.01 6.12e-27)
    fifth : |a.y false - 31.972096890738512| < 4.39e-6
    sixth : |a.h false - 40.371663097874120| < 0.002823
    action : after p false (a.h false) ∈ Ioo (44.57489 : ℝ) 44.60836

structure SeventhInput (p : Policy) (a : Chart) : Prop where
    fifth : a.y false ∈ Ioo (31.97209 : ℝ) 31.97211
    prior : after p false (a.y false) ∈ Ioo (35.87759 : ℝ) 35.87786
    sixth : a.h false ∈ Ioo (40.36884 : ℝ) 40.37449
    action : after p false (a.h false) ∈ Ioo (44.57489 : ℝ) 44.60836
    seventh : seventhCut a ∈ Ioo (47.55 : ℝ) 55.4
    step : jumpDistance p false (a.h false) (seventhCut a) ∈ Icc (8.4 : ℝ) 12.125
    incoming : before p false (seventhCut a) ∈
        Icc (after p false (a.h false)) (after p false (a.h false) + 0.66)

theorem Root.first_stop (u : Root p a) (l : Bool) :
        a.h l < 47.55 ∧ 47.55 < a.cut l 1 := by
    have k := (u.geometry l 0).length
    rw [a.start] at k
    obtain ⟨x,y⟩ := (u.core.sides l).sixth
    constructor <;> linarith

theorem Thirteen.input (k : Thirteen p a) (u : Root p a)
        (prior : after p false (a.y false) ∈ Ioo (35.87759 : ℝ) 35.87786) :
        SeventhInput p a := by
    obtain ⟨yl,yr⟩ := abs_lt.mp k.fifth
    obtain ⟨hl,hr⟩ := abs_lt.mp k.sixth
    have w := u.geometry false 1
    have eq : a.prev false 1 = a.h false := a.start false
    rw [eq] at w
    have v : a.cut false 1 < 55.4 := by linarith [w.step.2, w.distance.2]
    refine ⟨⟨by linarith, by linarith⟩, prior, ⟨by linarith, by linarith⟩, k.action,
        ⟨(u.first_stop false).2, v⟩,
        ⟨w.distance.1, by unfold seventhCut; linarith [w.distance.2]⟩, ?_⟩
    have f := (u.geometry false 0).lip
    rw [a.start] at f
    have le : a.h false < a.cut false 1 := (u.first_stop false).1.trans (u.first_stop false).2
    have lip := f (a.cut false 1) ⟨le.le, le_rfl⟩ (a.h false) ⟨le_rfl, le.le⟩
    simp only [trace, if_neg le.ne', if_true, abs_of_pos (sub_pos.mpr le)] at lip
    exact ⟨(u.equations.ordered_side false).rightLim_le_leftLim le,
        by unfold seventhCut; linarith [(abs_le.mp lip).2]⟩

structure Seventh (p : Policy) (a : Chart) : Prop where
    cut : seventhCut a ∈ Ioo (49.353 : ℝ) 49.534
    action : seventhAction p a ∈ Ioo (53.867 : ℝ) 54.144
    gap : seventhAction p a - after p false (a.h false) ∈ Ioo (9.292 : ℝ) 9.536

theorem eighth_strip {t v b c r : ℝ} (hs : 4.333 < b - t) (hg : 8.4 ≤ c - b)
        (hr : r ≤ 0.052 * (b - t)) (hm : (c-v)^2 / 25 ≤ (b-v)^2 / 25 + r) :
        57.55 - 49.353 < v - t := by
    by_contra! h
    have pos : 0 < c - b + 2*(b-v) := by linarith
    nlinarith only [hm, hr, hs, h, hg, mul_nonneg (sub_nonneg.mpr hg) pos.le]

theorem Seventh.eighth (z : Seventh p a) (u : Root p a) (hp : Regular p) :
        57.55 < a.cut false 2 := by
    have k := u.geometry false 1
    have g := (u.geometry false 2).distance.1
    have hs : 4.333 < seventhAction p a - seventhCut a := by
        linarith [z.action.1, z.cut.2]
    have e := hp.best (a.cut false 2) (after p false (a.cut false 2)) (.inr rfl)
        (seventhAction p a)
    have pos : 0 ≤ risk p.receiver (after p false (a.cut false 2)) :=
        integral_nonneg fun _ => sq_nonneg _
    unfold conditional at e
    have h : 57.55 - 49.353 < a.cut false 2 - seventhCut a :=
        eighth_strip hs g k.risk_le ((le_add_of_nonneg_right pos).trans e)
    linarith [z.cut.1]

open Reference

set_option maxHeartbeats 1600000 in
theorem fifth_reference : signal 5 0 (base 4) = 35.877725291343689 := by
    have h : prev 5 0 = base 4 := cut_zero 4
    unfold signal
    simp only [h, sub_self, mul_zero, zero_div, zero_sub]
    change (∑ j : Fin 16, phasePoly (curves ⟨5,by decide⟩ j) 0 * mode (-1) j.val) = _
    norm_num [Fin.sum_univ_succ, phasePoly, curves, Matrix.cons_val, mode]

theorem Root.prior (u : Root p a) :
        after p false (a.y false) ∈ Ioo (35.87759 : ℝ) 35.87786 := by
    have m := u.core.sides false
    have hy : a.y false < a.h false := by linarith [m.fifth.2, m.sixth.1]
    have h := m.profiles 5 (a.y false) ⟨le_rfl, hy.le⟩
    have k : mapped a.toSix false 5 (a.y false) = base 4 := by
        change nominal 5 (a.y false) (a.h false) (a.y false) = _
        have ep : prev 5 0 = base 4 := cut_zero 4
        have lt : (1 : ℝ) < base 5 - base 4 := by
            change (1 : ℝ) < 40.375 - 31.972097192235628
            norm_num
        unfold nominal
        dsimp only
        rw [if_neg (by decide), ep, if_pos (by linarith), sub_self, add_zero]
    have r : profileRadius 5 (base 4) = 0.00012 := by
        have h₀ : base 4 ≤ base 5 - 1 := by
            change (31.972097192235628 : ℝ) ≤ 40.375 - 1
            norm_num
        unfold profileRadius
        rw [if_neg (by decide), if_neg (by decide), if_pos h₀]
    have e : centered p a.toSix false 5 (a.y false) =
            after p false (a.y false) - midpoint a.toFirst := by
        change trace p false (a.y false) (a.h false) (a.y false) - midpoint a.toFirst = _
        rw [trace, if_pos rfl]
    rw [k, e, fifth_reference, r] at h
    obtain ⟨i,j⟩ := abs_le.mp h
    obtain ⟨x,y⟩ := abs_le.mp u.core.phase
    constructor <;> linarith

structure StageH : Prop where
    thirteen : ∀ p a, Regular p → Root p a → OddCanonical p →
        (∀ l, a.h l < 47.55 ∧ 47.55 < a.cut l 1) →
        (cost p).toReal < trialCap → Thirteen p a
    seventh : ∀ p a, Regular p → Root p a → SeventhInput p a → Seventh p a
    fifteen : ∀ p a, Regular p → Root p a → OddCanonical p →
        SeventhInput p a → Seventh p a → 57.55 < a.cut false 2 →
        Nonempty (Energy 15 (72*608) (cost p).toReal (reference15 - 2e-52) 1e-37
            0.00874 1.80e-52)
    feasible : ∃ r : Policy, cost r ≤ ENNReal.ofReal
        (reference15 + 2e-52 + (7.88377440218226e-31 + 3.29e-46) + 1e-37)

theorem StageH.lower (h : StageH) (g : ThroughG book) (hp : Regular p) (u : Root p a) :
        lowerH < (cost p).toReal ∧ 0.16692231009554064768162347 < (cost p).toReal := by
    have odd := g.odd hp
    have first := h.thirteen p a hp u odd u.first_stop (g.A.trial.real_bound hp.minimum)
    have r := first.input u u.prior
    have z := h.seventh p a hp u r
    obtain ⟨e₁⟩ := first.energy
    obtain ⟨e₂⟩ := h.fifteen p a hp u odd r z (z.eighth u hp)
    exact ⟨enclosure_arithmetic.2.1.trans (e₂.price (by norm_num)),
        enclosure_arithmetic.1.trans (e₁.price (by norm_num))⟩

theorem StageH.upper (h : StageH) : value < ENNReal.ofReal upperH := by
    obtain ⟨r, hr⟩ := h.feasible
    exact ((value_le r).trans hr).trans_lt
        ((ENNReal.ofReal_lt_ofReal_iff (by norm_num [upperH])).mpr enclosure_arithmetic.2.2.1)

def Enclosure : Prop :=
    ENNReal.ofReal lowerH < value ∧ value < ENNReal.ofReal upperH ∧
    (∀ s g : ℝ → ℝ, Measurable s → Measurable g → ENNReal.ofReal lowerH < gaussianCost s g) ∧
    (∀ s g : ℝ → ℝ, Optimal s g → gaussianCost s g < ENNReal.ofReal upperH)

theorem value_enclosure (g : ThroughG book) (h : StageH) : Enclosure := by
    obtain ⟨q,hq⟩ := g.A.attained
    obtain ⟨p,hp,_,a,u⟩ := g.locate hq
    have l : ENNReal.ofReal lowerH < cost p :=
        (ENNReal.ofReal_lt_iff_lt_toReal (by norm_num [lowerH])
            (ne_top_of_lt (g.A.trial.bound hp.minimum))).mpr (h.lower g hp u).1
    rw [hp.minimum.eq_value] at l
    refine ⟨l, h.upper, fun s t hs ht => l.trans_le (value_le ⟨s,t,hs,ht⟩), ?_⟩
    intro s t hst
    let r : Policy := ⟨s,t,hst.1,hst.2.1⟩
    have hr := (minimizes_iff r).mpr hst
    change cost r < _
    rw [hr.eq_value]
    exact h.upper

/-- The conditional A through H implication at movement weight 1/25,
source variance 25 and noise variance 1, with the original Borel cost. -/
theorem master (a : StageA) (b : StageB) (c : StageC book) (t : SixChecks book)
        (d : StageD) (e : StageE) (f : StageF) (g : StageG) (h : StageH) :
        GlobalSolution ∧ Enclosure := by
    have stages : ThroughG book := ⟨a,b,c,t,d,e,f,g⟩
    exact ⟨global_solution stages, value_enclosure stages h⟩

end

end Witsenhausen.Anchor
