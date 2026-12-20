import Discharge.CoreStepsCert.Nominal7

/-! Both corrected observations obey a sharper growth bound on the
exterior strip. If one receiver crosses a proposed endpoint, its signed
balance has a strictly negative upper bound. The other balance is given
zero weight, including for the two-observation secant. -/

open MeasureTheory Set
namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric

open Parameters Reference CentralNorm Panel CoreShrinkWitness
open CoreStart (receiver)

noncomputable section
set_option maxHeartbeats 1800000

namespace Strip

variable {o y Y g G α β : ℝ} {b : Request} {t u : Edges} {a : Bool}

structure Violation (a : Bool) (y g α : ℝ) : Prop where
    sign : α = 1 ∨ α = -1
    obs : orient a y ∈ Icc (41.24:ℝ) 44.51
    gap : 4.24 ≤ α*(g-y)
    interior : 48.75 ≤ α*g ∨ 12 ≤ α*(g-y)
    strip : ∀ v ∈ Icc (44.44:ℝ) 44.81, α*(orient a v-g) ≤ -3.9

theorem violation (o g m : ℝ) (ho : |o| ∈ Icc (41.25:ℝ) 44.5)
        (hm : |m| ≤ 0.000002326) (h : 13.5 < |g-receiver o-m|) :
        ∃ a α, Violation a (o+m) g α := by
    obtain ⟨a,ha⟩ : ∃ a, orient a o = |o| := by
        rcases le_total 0 o with u | u
        · exact ⟨false,(abs_of_nonneg u).symm⟩
        exact ⟨true,(abs_of_nonpos u).symm⟩
    have a1 : orient a (receiver o) = receiver |o| := by
        rw [← ha,← Bayes.reflect a o]
        cases a <;> simp [orient]
    have a2 : 35.86 ≤ receiver |o| :=
        Nominal.Nominal7.anchor.action.trans (Nominal.increasing ho.1)
    have a3 := (abs_le.mp (Nominal.range |o|)).2
    have hy : orient a (o+m) ∈ Icc (41.24:ℝ) 44.51 := by
        cases a <;> simp only [orient,if_true,Bool.false_eq_true,if_false] at ha ⊢ <;>
            constructor <;> linarith only [ha,ho.1,ho.2,abs_le.mp hm]
    have hg : orient a g ≤ 23 ∨ 48.75 ≤ orient a g := by
        by_contra! hn
        apply h.not_ge
        cases a <;> simp only [orient,if_true,Bool.false_eq_true,if_false] at a1 hn <;>
            rw [abs_le] <;> constructor <;> linarith only [hn.1,hn.2,a1,a2,a3,abs_le.mp hm]
    refine ⟨a,?_⟩
    rcases hg with hl | hr
    · refine ⟨-orient a 1,?_,hy,?_,Or.inr ?_,?_⟩
      · cases a <;> norm_num [orient]
      · cases a <;> simp only [orient,if_true,Bool.false_eq_true,if_false] at hy hl ⊢ <;>
            linarith only [hy.1,hl]
      · cases a <;> simp only [orient,if_true,Bool.false_eq_true,if_false] at hy hl ⊢ <;>
            linarith only [hy.1,hl]
      intro v hv
      cases a <;> simp only [orient,if_true,Bool.false_eq_true,if_false] at hl ⊢ <;>
          linarith only [hv.1,hl]
    refine ⟨orient a 1,?_,hy,?_,Or.inl ?_,?_⟩
    · cases a <;> norm_num [orient]
    · cases a <;> simp only [orient,if_true,Bool.false_eq_true,if_false] at hy hr ⊢ <;>
          linarith only [hy.2,hr]
    · cases a <;> simpa [orient] using hr
    intro v hv
    cases a <;> simp only [orient,if_true,Bool.false_eq_true,if_false] at hr ⊢ <;>
        linarith only [hv.2,hr]

open private shift_bounds from Discharge.CoreStepsCert in
theorem far {d : ℝ} (hd : 0 ≤ d) (hs : α = 1 ∨ α = -1)
        (h : d ≤ α*(g-y)) (l : Bool) (x : ℝ) : α * row y g l x ≤ phi d := by
    let v := orient l x
    have eq : α * row y g l x = α*(v-g)*phi (α*(g-y)+α*(v-g)) := by
        change α * ((v-g)*phi (y-v)) = _
        rw [← mul_add,show g-y+(v-g) = -(y-v) by ring]
        rcases hs with rfl | rfl
        · rw [one_mul,one_mul,one_mul,phi_even]
        rw [neg_one_mul,neg_one_mul,neg_one_mul,neg_neg,neg_mul]
    rw [eq]
    rcases le_total 0 (α*(v-g)) with h' | h'
    · exact (shift_bounds _ _ (hd.trans h) h').2.1.trans
          (phi_mono (by rw [abs_of_nonneg hd,abs_of_nonneg (hd.trans h)]; exact h))
    exact (mul_nonpos_of_nonpos_of_nonneg h' (phi_pos _).le).trans (phi_pos _).le

def gain (a l : Bool) := if l = a then 3.9 * phi 3.57 else 0

def exterior (a l : Bool) := 3.740548e-16 * phi 4.24 - 2.641706e-16 * gain a l

theorem Violation.single (v : Violation a y g α) (ht : Panel.Starting t) (l : Bool) :
        Single l (t l 5) y g α (exterior a l) := by
    have hh : t l 5 ∈ Icc (40.312:ℝ) 40.432 := by
        constructor <;> linarith only [(ht.2.2 l).1,(ht.2.2 l).2]
    have hg : 0 ≤ gain a l := by
        unfold gain
        split
        · exact mul_nonneg (by norm_num) (phi_pos _).le
        exact le_rfl
    intro b hb
    apply strip_upper hh (phi_pos _).le hg
    rintro x _ ⟨_,⟨w,hw,rfl⟩,rfl⟩
    have hx := far (by norm_num) v.sign v.gap l w
    refine ⟨hx,fun h => ?_⟩
    unfold gain
    split
    · rename_i he
      subst l
      have hd : phi 3.57 ≤ phi (y-orient a w) := by
          refine le_trans ?_ (strip_density hh.1 hb h hw a y)
          apply phi_mono
          rw [abs_of_nonneg (le_max_of_le_left (abs_nonneg _)),
              abs_of_pos (by norm_num : (0:ℝ) < 3.57)]
          apply max_le <;> rw [abs_le] <;> constructor <;> linarith only [v.obs.1,v.obs.2]
      have hw' := v.strip w (strip_action hh.1 hb h hw)
      unfold row term
      linarith only [hd,phi_pos 4.24,mul_le_mul_of_nonneg_right hw'
          (phi_pos (y-orient a w)).le]
    rwa [sub_zero]

def facePrice := 100*phi 12

def Budget (t : Edges) (y g α : ℝ) (q : Bool → ℝ) : Prop :=
    (∀ l i r z x, |x-phaseAt t l| ≤ 38 →
        α * share i * (wt t l i r z * row y g l x) ≤ facePrice) ∧
    ∀ l, Single l (t l 5) y g α (q l)

theorem Budget.zero (t : Edges) (y g : ℝ) : Budget t y g 0 0 := by
    constructor
    · intro l i r z x _
      simp only [zero_mul,facePrice]
      exact mul_nonneg (by norm_num) (phi_pos _).le
    exact (idle t y g).2

theorem Violation.budget (v : Violation a y g α) (ht : Panel.Starting t) :
        Budget t y g α (exterior a) := by
    refine ⟨?_,v.single ht⟩
    intro l i r z x hx
    have p : α * row y g l x ≤ phi 12 := by
        rcases v.interior with h | h
        · have hq : |phaseAt t l| ≤ 0.000002326 := by
              rw [phaseAt,orient_abs]
              exact ht.2.1
          have u : |orient l x| ≤ 39 := by
              rw [orient_abs]
              linarith only [hx,hq,abs_sub_abs_le_abs_sub x (phaseAt t l)]
          have w : α*(orient l x - g) ≤ 0 := by
              rcases v.sign with f | f <;> rw [f] at h ⊢ <;> linarith only [h,abs_le.mp u]
          unfold row term
          rw [← mul_assoc]
          exact (mul_nonpos_of_nonpos_of_nonneg w (phi_pos _).le).trans (phi_pos _).le
        exact far (by norm_num) v.sign h l x
    have w := weight_bound ht.1 l i r z
    unfold facePrice
    linarith only [mul_le_mul_of_nonneg_left p w.1,
        mul_le_mul_of_nonneg_right w.2 (phi_pos 12).le]

theorem negative (a : Bool) :
        24*(facePrice+facePrice) + ∑ l, exterior a l < 0 := by
    have p : phi 12 ≤ 1e-29 := by
        rw [phi_exp]
        have h : Real.exp (-(12^2/2)) ≤ 1e-30 := by exp_bound
        linarith only [mul_le_mul phi_zero_lt.le h (Real.exp_pos _).le (by norm_num)]
    have q : phi 4.24 ≤ 1e-4 := by
        rw [phi_exp]
        have h : Real.exp (-(4.24^2/2)) ≤ 2e-4 := by exp_bound
        linarith only [mul_le_mul phi_zero_lt.le h (Real.exp_pos _).le (by norm_num)]
    have r : 6e-4 ≤ phi 3.57 := by
        rw [phi_exp]
        have h : 1.6e-3 ≤ Real.exp (-(3.57^2/2)) := by exp_bound
        linarith only [mul_le_mul phi_zero_gt.le h (by norm_num) (phi_pos _).le]
    cases a <;> simp [exterior,gain,facePrice] <;> linarith only [p,q,r]

theorem Budget.compatible {q Q : Bool → ℝ}
        (h : Receivers s.model b t u y Y g G) (hB : ∀ j, b.here.raw j ≤ 1)
        (e : Budget t y g α q) (f : Budget u Y G β Q) :
        0 ≤ 24*(facePrice+facePrice) + ∑ l, (q l + Q l) := by
    have hp : Panels s.model b t u y Y g G α β 0 (fun _ _ _ => facePrice+facePrice) := by
        intro l i r
        rw [show facePrice+facePrice = (1-0)*(facePrice+facePrice) by ring]
        apply Upper.cell (a := 0) (b := 1) (by norm_num)
        rintro z hz _ ⟨v,w,k,rfl⟩
        have hw : |w-phaseAt u l| ≤ 38 := by
            have a : |w-phaseAt u l-signal i 0 (coord i r z)| ≤ 1 :=
                k.2.1.1.trans (hB _)
            linarith only [a,abs_sub_abs_le_abs_sub (w-phaseAt u l) (signal i 0 (coord i r z)),
                signal_bound i (coord_mem i r hz)]
        simpa [weighted,dot] using add_le_add
            (e.1 l i r z v (action_bound k hz hB)) (f.1 l i r z w hw)
    have he : Exterior b t u y Y g G α β (fun l => q l + Q l) :=
        fun l => Or.inl ⟨q l,e.2 l,by rw [add_sub_cancel_left]; exact f.2 l⟩
    have hh := h α β _ _ hp he
    norm_num [total,Index,Fintype.card_bool] at hh ⊢
    linarith only [hh]

end Strip

/-- Keep the bound in corrected coordinates, uniformly for both
receivers. In particular, no division by the secant length is used. -/
theorem strip_cap {b : Request} {t u : Edges} {o g G : ℝ}
        (he : Endpoints s.model b t u)
        (h : Receivers s.model b t u (o+mid t) (o+mid u) g G)
        (hB : ∀ j, b.here.raw j ≤ 1) (ho : |o| ≤ 56) :
        let d : ℝ := if 41.25 ≤ |o| ∧ |o| ≤ 44.5 then 13.5 else 200
        |g-receiver o-mid t| ≤ d ∧ |G-receiver o-mid u| ≤ d := by
    dsimp only
    split
    · rename_i hs
      constructor
      · by_contra! hb
        obtain ⟨a,α,v⟩ := Strip.violation o g (mid t) hs he.left.2.1 hb
        have p := Strip.Budget.compatible h hB (v.budget he.left)
            (Strip.Budget.zero u (o+mid u) G)
        simp only [Pi.zero_apply,add_zero] at p
        exact (Strip.negative a).not_ge p
      by_contra! hb
      obtain ⟨a,α,v⟩ := Strip.violation o G (mid u) hs he.right.2.1 hb
      have p := Strip.Budget.compatible h hB (Strip.Budget.zero t (o+mid t) g)
          (v.budget he.right)
      simp only [Pi.zero_apply,zero_add] at p
      exact (Strip.negative a).not_ge p
    have aux {x m : ℝ} (hm : |m| ≤ 0.000002326) (hx : |x| < 2*|o+m|+46) :
            |x-receiver o-m| ≤ 200 := by
        linarith only [ho,hm,hx,abs_add_le o m,Nominal.range o,abs_sub x (receiver o),
            abs_sub (x-receiver o) m]
    have v := h.growth he.left he.right
    exact ⟨aux he.left.2.1 v.1,aux he.right.2.1 v.2⟩

end
end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric
