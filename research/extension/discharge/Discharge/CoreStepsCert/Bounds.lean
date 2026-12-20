import Discharge.CoreStepsCert.CellBounds
import Discharge.CoreStepsCert.Static
import Discharge.CoreStepsCert.Integrate

/-! The observation sums in each column use integer tick widths. Convert
one certified column back to real units, divide by 128, and combine with
the corresponding static cost. -/

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric

open MeasureTheory Set Parameters Reference CentralNorm Panel CoreShrinkWitness CoreStart

noncomputable section

namespace Mesh

def Sufficient (a : Fin 7) (z : ℕ) : Prop :=
    ∀ k : Fin 149, staticFee (a == 6) (Cases.p a) (Cases.v a) (row k.val) +
        (⟨digit z k.val⟩ : Bound).per 128 ≤ Cases.price a (row k.val)

instance (a : Fin 7) (z : ℕ) : Decidable (Sufficient a z) := by
    unfold Sufficient
    infer_instance

private def rate (a : Fin 7) (k i : ℕ) (l : Bool) : Bound :=
    let q := Sample.atCell i
    let C := q.costs (central i) (strip i) (a == 6) (Cases.p a) (Cases.v a)
    fee (q.reflect l) C (a == 6) (Cases.p a) (Cases.v a) k

private theorem mass_eq {a : Fin 7} {z k : ℕ} (s : Scan a 0 2456 z) (hk : k < 149) :
        (∑ i ∈ Finset.range 2456, ((tick (i+1)-tick i : ℕ) : ℝ)*
            ((rate a k i true).val+(rate a k i false).val)) = (⟨digit z k⟩ : Bound).val := by
    change _ = (digit z k : ℝ)/Bound.scale
    rw [s.total hk,Nat.cast_sum,Finset.sum_div]
    refine Finset.sum_congr rfl fun i _ => ?_
    change _ = (Bound.times (width i) (both (rate a k i))).val
    rw [Bound.val_times,both,Bound.val_add]
    rfl

theorem pay (a : Fin 7) {z : ℕ} (hscan : Scan a 0 2456 z) (paid : Sufficient a z)
        (k : ℕ) (hk : k < 149) {T : ℝ → ℝ → Prop} {h : ℝ} (hh : 0 ≤ h)
        (ht : ∀ i : ℕ, i < 2456 → guard i a = true →
            ∀ y ∈ Icc (knot i) (knot (i+1)), ∀ l : Bool,
            T (orient l y) ((fee ((Sample.atCell i).reflect l)
                ((Sample.atCell i).costs (central i) (strip i) (a == 6) (Cases.p a) (Cases.v a))
                (a == 6) (Cases.p a) (Cases.v a) k).val*h)) :
        ∃ f : ℝ → ℝ, IntegrableOn f Gram.Window ∧
            (∀ y ∈ Icc (-56:ℝ) 56, T y (f y)) ∧
            (∫ y in Gram.Window, f y) +
                (staticFee (a == 6) (Cases.p a) (Cases.v a) (row k)).val*h ≤
                (Cases.price a (row k)).val*h := by
    have g (i : ℕ) (hi : i < 2456) : guard i a = true := by
        have e := hscan.checked i hi
        rw [zero_add,approved,Bool.and_eq_true] at e
        exact e.1
    obtain ⟨f,hi,hf,hm⟩ := integrate_mesh (T := T) hh (rate a k) fun i h => ht i h (g i h)
    rw [mass_eq hscan hk] at hm
    have bound := Bound.mono (paid ⟨k,hk⟩)
    rw [Bound.val_add] at bound
    have unit := (⟨digit z k⟩ : Bound).per_val (by decide : 0 < 128)
    norm_num only [Nat.cast_ofNat] at unit
    refine ⟨f,hi,hf,?_⟩
    rw [add_comm]
    refine le_trans ?_ (mul_le_mul_of_nonneg_right bound hh)
    rw [add_mul]
    exact add_le_add le_rfl (hm.trans (mul_le_mul_of_nonneg_right unit hh))

end Mesh

private theorem loss_shift (f : Flow) (y x k d : ℝ) :
        f.loss y x k d = f.loss y x k 0 - d*(f.ratio y x-1) := by
    unfold Flow.loss Flow.ratio Stroke.loss
    ring

/-- Separate the receiver offset from the flow error. For a secant, the
change in the offset multiplies the first ratio defect, and the second
offset multiplies the change of ratio. -/
theorem residual_cost {b : Request} {t u : Edges} {p v : Radii} {h o g G z V W : ℝ}
        {L r : Bool} {i : Index} {q : Band} {H F : Bound}
        (c : Configuration b t u p v h) (hz : z ∈ Ioo (0:ℝ) 1)
        (hq : q.Valid p o L i r z)
        (ok : allowed s.model b t u L (.face i r z) (V,0) (W,0))
        (hg : Fits (offset t o g) H) (hG : Fits (offset u o G) H)
        (hf : Fits (diff b.two (offset t o g) (offset u o G)) F h) :
        |diff b.two (Bayes.residual t o g L i r z V) (Bayes.residual u o G L i r z W)| ≤
            refWeight i r z*((Price.loss b.two H F).eval (q.bill b.two p v i r)*h) := by
    let x := coord i r z
    let U := action L i r z
    let f := flow t L i r z V
    let w := flow u L i r z W
    let j := f.ratio (o-U) x
    let J := w.ratio (o-U) x
    let d := offset t o g
    let D := offset u o G
    obtain ⟨hp,hp',hd⟩ := c.follows hz ok
    have hj : Fits (phi (o-U)*(j-1)) (q.bill b.two p v i r).drop :=
        Band.drop hp hq.inside hq.safe
    rw [residual,residual,massAt]
    cases ht : b.two with
    | false =>
        rw [ht] at hj
        let R := q.bill false p v i r
        have he : Fits (phi (o-U)*f.loss (o-U) x (U-receiver o) 0) R.nonlinear :=
            Band.error_one hp hq.inside hq.safe
        have hm : |d*(phi (o-U)*(j-1))| ≤ H.val*R.drop.val := by
            rw [abs_mul]
            exact mul_le_mul hg.plain hj.plain (abs_nonneg _) H.nonneg
        rw [c.fixed (by simp [ht]),mul_one]
        change |refWeight i r z*phi (o-U)*f.loss (o-U) x (U-receiver o) d| ≤
            refWeight i r z*(R.nonlinear.val+H.val*R.drop.val)
        rw [loss_shift,mul_assoc,abs_mul,abs_of_nonneg (ref_nonneg i r z)]
        apply mul_le_mul_of_nonneg_left _ (ref_nonneg i r z)
        rw [mul_sub,mul_left_comm _ d]
        exact (abs_sub _ _).trans (add_le_add he.plain hm)
    | true =>
        rw [ht] at hd hf hj
        let R := q.bill true p v i r
        have he : Fits (phi (o-U)*(f.loss (o-U) x (U-receiver o) 0 -
                w.loss (o-U) x (U-receiver o) 0)) R.nonlinear h :=
            Band.error_two hp hp' hq.inside hq.safe c.positive.le hd
        have hv : Fits (phi (o-U)*(j-J)) R.variation h :=
            Band.variation hp hp' hq.inside hq.safe c.positive.le hd
        have hm : |D*(phi (o-U)*(j-J))| ≤ H.val*R.variation.val*h := by
            rw [abs_mul,mul_assoc H.val]
            exact mul_le_mul hG.plain hv (abs_nonneg _) H.nonneg
        have hn : |(d-D)*(phi (o-U)*(j-1))| ≤ F.val*R.drop.val*h := by
            rw [abs_mul,mul_right_comm F.val]
            exact mul_le_mul hf hj.plain (abs_nonneg _) (mul_nonneg F.nonneg c.positive.le)
        change |refWeight i r z*phi (o-U)*f.loss (o-U) x (U-receiver o) d -
                refWeight i r z*phi (o-U)*w.loss (o-U) x (U-receiver o) D| ≤
            refWeight i r z*((R.nonlinear.val+H.val*R.variation.val+F.val*R.drop.val)*h)
        rw [← mul_sub,mul_assoc,abs_mul,abs_of_nonneg (ref_nonneg i r z)]
        apply mul_le_mul_of_nonneg_left _ (ref_nonneg i r z)
        rw [add_mul,add_mul]
        refine le_trans (le_of_eq ?_)
            ((abs_sub _ _).trans (add_le_add ((abs_sub _ _).trans (add_le_add he hm)) hn))
        rw [loss_shift f _ _ _ d,loss_shift w _ _ _ D]
        unfold j J
        congr 1
        ring

/-- On the exterior, cancel both action terms before using absolute
values. The translation contributes only the phase times one minus the
nominal receiver derivative. -/
theorem exterior_cost {b : Request} {t u : Edges} {p v : Radii} {h : ℝ}
        (c : Configuration b t u p v h) (l : Bool) (a : Site) (V W : Pair)
        (y σ g G : ℝ) (hσ : |σ| = 1) {F A : Bound}
        (hf : Fits (diff b.two (offset t (orient l y) g) (offset u (orient l y) G)) F h)
        (ha : Fits (Bayes.output l y a) A) :
        Baseline.credit b.two a σ y + Bayes.advance b.two t u l a V W σ y -
            σ * diff b.two (score t l a V y g) (score u l a W y G) * phi y +
            σ * diff b.two (Bayes.errorTerm t l a V y g) (Bayes.errorTerm u l a W y G) ≤
            A.val * (F.val + 1401*v.phase.val) * h := by
    let d := diff b.two (offset t (orient l y) g) (offset u (orient l y) G)
    let m := mid (shifts b.two t u)
    have hm : |m| ≤ v.phase.val*h := c.step.angle (Radii.delta c.ends)
    have hk : |1-deriv receiver y| ≤ 1401 := by
        refine (abs_sub _ _).trans ?_
        rw [abs_one]
        linarith only [derivative_cap y]
    have bound : |d+(1-deriv receiver y)*m| ≤ (F.val+1401*v.phase.val)*h := by
        rw [add_mul,mul_assoc (1401:ℝ)]
        refine (abs_add_le _ _).trans (add_le_add hf ?_)
        rw [abs_mul]
        exact mul_le_mul hk hm (abs_nonneg _) (by norm_num)
    calc
        _ = σ * Bayes.output l y a * (d+(1-deriv receiver y)*m) := by
            have e := Bayes.change_eq t l a V y g
            have f := Bayes.change_eq u l a W y G
            unfold Bayes.change at e f
            rw [Baseline.credit,Bayes.advance]
            unfold d m
            rw [phase_shifts,mid_shifts]
            cases b.two <;> simp only [diff,Baseline.single,offset,
                if_true,Bool.false_eq_true,if_false]
            · linear_combination -σ*e
            linear_combination -σ*e + σ*f
        _ ≤ _ := by
            apply (le_abs_self _).trans
            rw [abs_mul,abs_mul,hσ,one_mul,mul_assoc A.val]
            exact mul_le_mul ha.plain bound (abs_nonneg _) A.nonneg

end
end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric
