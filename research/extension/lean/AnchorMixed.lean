import AnchorCap

/-! The mixed risk and velocity square completion. Weight zero gives
the risk test. Weight one gives the derivative test. The scalar maximum
includes the unrestricted observations beyond the last certified cap. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {j : Level} {a b d r u m : ℝ}

def quad (d u m z x : ℝ) :=
    let c := u*z+1-u
    2*(u+c*d)*x - (c+m*tilt (-d) z)*x^2

def Level.allowedValue (j : Level) (a b y x : ℝ) :=
    ∀ h : ℝ, j.ceiling a b y h → x ≤ h

def Level.quadratic (j : Level) (a b d u m : ℝ) :=
    ∫⁻ z, ⨆ x : {x // j.allowedValue a b (d+z) x},
        ENNReal.ofReal (quad d u m z x) ∂noise

def Level.Excludes (j : Level) (a b d r : ℝ) : Prop :=
    ∃ u m M : ℝ, u ∈ Icc (0:ℝ) 1 ∧ 0 ≤ m ∧ 0 ≤ M ∧
        j.quadratic a b d u m ≤ ENNReal.ofReal M ∧
        u*(0.08*(r-d)) + (1-u)*(j.risk + d*(2*r-d)/25) + m*j.risk <
            2*u*d + (1-u)*d^2 - M

theorem positive_integral {f : ℝ → ℝ} {μ : Measure ℝ} [IsFiniteMeasure μ]
        (i : Integrable f μ) :
        ENNReal.ofReal (∫ z, f z ∂μ) ≤ ∫⁻ z, ENNReal.ofReal (f z) ∂μ := by
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part i]
    exact (ENNReal.ofReal_le_ofReal (sub_le_self _ ENNReal.toReal_nonneg)).trans
        ENNReal.ofReal_toReal_le

theorem mixed_integral (w : Moderate g) (d u m : ℝ) :
        let f (z : ℝ) := quad d u m z (g (d+z))
        Integrable f noise ∧
        (∫ z, f z ∂noise) =
            2*u*d + (1-u)*d^2 - (u*velocity g d + (1-u)*risk g d + m*risk g 0) := by
    intro f
    have e : f = fun z => ((z*(u*d^2) + (2*u*d+(1-u)*d^2)) -
            ((u*forceTerm g d z + (1-u)*err g d z^2) +
                m*(err g 0 (d+z)^2 * tilt (-d) z))) := by
        funext z
        simp only [f,quad,forceTerm,err,zero_add,sub_zero]
        ring
    have l := (moderate_id.integrable 0 1).mul_const (u*d^2)
    have t := ((w.forceTerm d).integrable 0 1).const_mul u
    have h := ((w.err d).sq.integrable 0 1).const_mul (1-u)
    have v := ((((w.err 0).sq.translate d).mul (moderate_tilt (-d))).integrable 0 1).const_mul m
    have c := integrable_const (μ := noise) (2*u*d+(1-u)*d^2)
    have k : Integrable (fun z => z*(u*d^2) + (2*u*d+(1-u)*d^2)) noise := l.add c
    have r : Integrable (fun z => u*forceTerm g d z + (1-u)*err g d z^2) noise := t.add h
    have p : Integrable (fun z => u*forceTerm g d z + (1-u)*err g d z^2 +
            m*(err g 0 (d+z)^2 * tilt (-d) z)) noise := r.add v
    rw [e]
    refine ⟨k.sub p,?_⟩
    rw [integral_sub k p,integral_add l c]
    rw [integral_add r v, integral_add t h,integral_mul_const,
        integral_id_gaussianReal, integral_const,measureReal_univ_eq_one,one_smul,
        integral_const_mul,integral_const_mul,integral_const_mul,
        ← change_noise (w.err 0).sq.measurable d,velocity_integral w]
    simp only [zero_mul,zero_add]
    rfl

theorem Reaches.mixed (w : Reaches j s g a b) (d u m : ℝ) :
        let c := rightLim s a
        ENNReal.ofReal (2*u*d + (1-u)*d^2 -
            (u*velocity g (c+d) + (1-u)*risk g (c+d) + m*risk g c)) ≤
        j.quadratic a b d u m := by
    intro c
    obtain ⟨i,e⟩ := mixed_integral (w.facing.moderate.err c) d u m
    simp only [velocity_err w.facing.moderate, risk_err, add_zero] at e
    apply le_trans _ (show (∫⁻ z, ENNReal.ofReal (quad d u m z (err g c (d+z))) ∂noise) ≤
            j.quadratic a b d u m by
        apply lintegral_mono
        intro z
        exact le_iSup (fun x : {x // j.allowedValue a b (d+z) x} =>
            ENNReal.ofReal (quad d u m z x)) ⟨_,fun _ h => w.cap_at h⟩)
    rw [← e]
    exact positive_integral i

theorem Reaches.cannot (w : Reaches j s g a b) (j₀ : Best g b (rightLim s a+d))
        (y : j.Excludes a b d (b-rightLim s a)) : False := by
    obtain ⟨u,m,M,⟨lo,hi⟩,q,p,r,h⟩ := y
    have t := (ENNReal.ofReal_le_ofReal_iff p).mp ((w.mixed d u m).trans r)
    rw [j₀.stationary w.facing.moderate] at t
    have k := j₀ (rightLim s a)
    unfold conditional at k
    have z : risk g (rightLim s a+d) ≤ j.risk + d*(2*(b-rightLim s a)-d)/25 :=
        by linarith only [k,w.risk_lt]
    linarith only [t,h,mul_le_mul_of_nonneg_left z (sub_nonneg.mpr hi),
        mul_le_mul_of_nonneg_left w.risk_lt.le q]

/-- An integer rank test can be stopped at a binary comparison. -/
def Level.banned (j : Level) (a b c d : ℝ) :=
    j.Excludes a b d (b-c) ∨
    (∃ w : ℝ, 0 ≤ w ∧ w*j.risk + (j.risk+d*(2*(b-c)-d)/25) < cross d w 1) ∨
    j.risk+d*(2*(b-c)-d)/25 < 0

structure Level.Tests (j : Level) (m n p q : ℝ) : Prop where
    width : j.height ≤ m
    positive : 0 ≤ n
    price : j.risk+n^2/25 ≤ 0.36672788
    next : m ≤ p
    first : ∀ a b c d : ℝ, a ∈ Icc j.minimum j.maximum → c-a ∈ Ioo j.offset j.top →
        b-c ∈ Ioo 0 j.length → d ∈ Icc j.height m → j.banned a b c d
    last : ∀ a b c d : ℝ, a ∈ Icc j.minimum j.maximum → c-a ∈ Ioo j.offset j.top →
        b-c ∈ Ioo n j.length → m < d → d ≤ p ∨ b-c ≤ q → j.banned a b c d

structure RankCells : Prop where
    second : Level.second.Tests (15/8) 2.16 (21/8) 2.16
    third : Level.third.Tests (11/8) 1.915 (71/16) 1.915
    early : Level.early.Tests (11/8) (30/16) (163/32) (43/16)
    late : Level.late.Tests (11/8) (31/16) 5.75 3

theorem Reaches.passes (w : Reaches j s g a b) (x : 0 ≤ d)
        (u : Best g b (rightLim s a+d)) : ¬ j.banned a b (rightLim s a) d := by
    have q := u (rightLim s a)
    unfold conditional at q
    rintro (e|⟨k,hk,v⟩|e)
    · exact w.cannot u e
    · have y := full_price w.facing.moderate (le_add_of_nonneg_right x :
          rightLim s a ≤ rightLim s a + d) hk zero_le_one
      rw [add_sub_cancel_left] at y
      linarith only [q,y,v,w.risk_lt,mul_le_mul_of_nonneg_left w.risk_lt.le hk]
    · linarith only [q,e,w.risk_lt,risk_nonneg g (rightLim s a+d)]

theorem Reaches.tests {p q n : ℝ} (w : Reaches j s g a b)
        (f : FloorCells) (z : j.Tests m n p q) :
        Jump s b ∧ p < rightLim s b-rightLim s a ∧ q < b-rightLim s a := by
    let d := rightLim s b-rightLim s a
    have ht : j.height ≤ d := by unfold d; linarith [w.right]
    have hp : 0 ≤ d :=
        sub_nonneg.mpr (w.facing.response.monotone.rightLim w.lt.le)
    have u := w.passes hp (by unfold d; rw [add_sub_cancel]; exact
        w.facing.response.right w.facing.moderate b)
    have br := w.beyond
    have up : b-rightLim s a < j.length := by linarith [w.stop]
    have t : m < d := lt_of_not_ge fun e => u
        (z.first _ _ _ _ w.region w.offset ⟨sub_pos.mpr br,up⟩ ⟨ht,e⟩)
    have y : Jump s b := by unfold Jump; unfold d at t; linarith [w.left,z.width]
    have r : n < b-rightLim s a := by
        have k := (w.facing.response.floor w.facing.moderate f y).trans_le
            (w.facing.response b (rightLim s a))
        unfold conditional at k
        by_contra! e
        nlinarith only [k,z.price,w.risk_lt,
            pow_le_pow_left₀ (sub_nonneg.mpr br.le) e 2]
    have v := z.last _ _ _ _ w.region w.offset ⟨r,up⟩ t
    exact ⟨y,lt_of_not_ge fun l => u (v (.inl l)),lt_of_not_ge fun l => u (v (.inr l))⟩

end

end Witsenhausen.Anchor
