import AnchorPopulation

/-! Central population curvature. The scalar side inputs use only relative
positions, a mass ratio and the two coordinates of a density crossing. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Cloud

structure MiddleCells : Prop where
    mass : ∀ a b : ℝ, -5 ≤ a → b ≤ 5 → 5.4 < b-a →
        let m := source.real (Ioo a b)
        source.real (Iio a) ≤ 2*m ∧ source.real (Ioi b) ≤ 2*m ∧
        m/9 ≤ source.real (Ioo (a-2.125) a) ∧ m/9 ≤ source.real (Ioo b (b+2.125))
    start : 2*phi (5.125-1.9) < phi (1.9+1)
    stop : 9*phi 5.125 < phi 0.5
    payment : ∀ l r d e R t a : ℝ, l ≤ 0 → 0 ≤ r → r-l ≤ 1 →
        5.125 ≤ d-r → d ≤ 8.625 → 5.125 ≤ e → R ∈ Icc (0:ℝ) 2 →
        1.9 ≤ t → t ≤ d → a ∈ Icc l r → phi (t-d-0.5) ≤ 9*phi (t-a) →
        SidePayment l r d e R t a 0

variable {A B C : Cloud} {g : ℝ → ℝ} {l r d e v a b : ℝ} {p : Policy} {q : First}

theorem middle_positive (c : MiddleCells) (w : Strip A B C g l r d e)
        (m : Moderate g) (u : v ∈ Icc l r) (width : r-l ≤ 1)
        (dr : d-r ∈ Icc (5.125:ℝ) 7.625) (dl : 5.125 ≤ l-e)
        (right : B.mass ≤ 2*A.mass) (left : C.mass ≤ 2*A.mass)
        (near : Rich A B d) : 0 ≤ ∫ z, A.change g v z ∂noise := by
    have y := w.side v
    obtain ⟨vl,vr⟩ := u
    obtain ⟨di,ds⟩ := dr
    have start : B.den (v+1.9) ≤ A.den (v+1.9) := by
        have k := B.den_far y.ahead (show 1.9 ≤ d-v by linarith)
        have j := y.within.den_near (show r-v ≤ 1.9 by linarith)
        apply k.trans
        apply le_trans _ j
        have g₁ : phi (d-v-1.9) ≤ phi (5.125-1.9) := by
            apply phi_mono
            rw [abs_of_nonneg (by norm_num : (0:ℝ) ≤ 5.125-1.9)]
            linarith [le_abs_self (d-v-1.9)]
        have g₂ : phi (1.9+1) ≤ phi (1.9-(l-v)) := by
            apply phi_mono
            rw [abs_of_nonneg (by linarith : 0 ≤ 1.9-(l-v))]
            linarith [le_abs_self (1.9+1:ℝ)]
        exact (mul_le_mul right g₁ (phi_pos _).le
            (mul_nonneg (by norm_num) A.mass_pos.le)).trans (by
              linarith [mul_le_mul_of_nonneg_left (c.start.le.trans g₂) A.mass_pos.le])
    obtain ⟨t,ht,root⟩ := y.root start
    have stop : A.den d < B.den d := by
        have h := near.lower (le_refl d)
        rw [sub_self,zero_sub,phi_even] at h
        have o : phi (d-A.predict d) ≤ phi 5.125 := by
            apply phi_mono
            rw [abs_of_pos (by norm_num : (0:ℝ) < 5.125)]
            linarith [(w.within.predict d).2,le_abs_self (d-A.predict d)]
        linarith [A.den_upper d,mul_le_mul_of_nonneg_left o A.mass_pos.le,
            mul_lt_mul_of_pos_left c.stop A.mass_pos]
    have endpt := y.exists_below root (d-v) (by rw [add_sub_cancel];exact stop)
    have α : err A.predict v t ∈ Icc (l-v) (r-v) := by
        obtain ⟨x₁,x₂⟩ := w.within.predict (v+t)
        exact ⟨sub_le_sub_right x₁ _,sub_le_sub_right x₂ _⟩
    have α₁ : phi (t-(d-v)-0.5) ≤ 9*phi (t-err A.predict v t) := by
        have h := near.lower (by linarith : v+t ≤ d)
        rw [root] at h
        rw [show t-(d-v)-0.5 = v+t-d-0.5 by ring,show t-err A.predict v t =
            v+t-A.predict (v+t) by unfold err; ring]
        apply le_of_mul_le_mul_left _ A.mass_pos
        linarith [A.den_upper (v+t)]
    have ratio : C.mass/A.mass ∈ Icc (0:ℝ) 2 :=
        ⟨div_nonneg C.mass_pos.le A.mass_pos.le,(div_le_iff₀ A.mass_pos).mpr left⟩
    have z := c.payment (l-v) (r-v) (d-v) (v-e) _ _ _
        (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
        (by linarith) ratio ht endpt.le α α₁
    simpa only [neg_zero] using y.paid_loss m root z

theorem middle_loss (c : MiddleCells) (w : Strip A B C g l r d e)
        (m : Moderate g) (u : v ∈ Icc l r) (width : r-l ≤ 1)
        (dr : d-r ∈ Icc (5.125:ℝ) 7.625) (dl : l-e ∈ Icc (5.125:ℝ) 7.625)
        (right : B.mass ≤ 2*A.mass) (left : C.mass ≤ 2*A.mass)
        (near : Rich A B d) (far : Rich A.mirror C.mirror (-e)) :
        1 + A.loss v ≤ curvature g v / 2 := by
    have hr := middle_positive c w m u width dr dl.1 right left near
    have hl := middle_positive c w.mirror m.reflect
        (show -v ∈ Icc (-r) (-l) from ⟨neg_le_neg u.2,neg_le_neg u.1⟩)
        (by linarith) (by rw [show -e - -l = l-e by ring];exact dl) (by linarith [dr.1])
        (by simpa only [mass_mirror]) (by simpa only [mass_mirror]) far
    simpa using two_sides w.within m (L := 0) (R := 0) (by rwa [neg_zero]) (by rwa [neg_zero])

theorem Double.ends (u : Double p q) :
        -5 ≤ -q.t true ∧ q.t false ≤ 5 ∧ 5.4 < q.t false - -q.t true ∧
        q.t false - -q.t true < 7.5 := by
    have e := (u.sides true).2
    exact ⟨by linarith,(u.sides false).2,by linarith [u.span.1],by linarith [u.span.2]⟩

theorem Double.lt (u : Double p q) : -q.t true < q.t false :=
    by linarith [(u.sides true).1,(u.sides false).1]

theorem Double.bounds (u : Double p q) (w : Regular p)
        (e : a = -q.t true) (f : b = q.t false) :
        leftLim p.signal b - rightLim p.signal a < 1 ∧
        (rightLim p.signal b - leftLim p.signal b) ∈ Ioo (5.125:ℝ) 7.625 ∧
        (rightLim p.signal a - leftLim p.signal a) ∈ Ioo (5.125:ℝ) 7.625 ∧
        a + q.c true > 2.7 ∧ b+2.7 < q.c false ∧
        rightLim p.signal b ≥ q.c false - 0.5 ∧
        leftLim p.signal a ≤ -q.c true + 0.5 := by
    subst a b
    have L := u.incident true
    have R := u.incident false
    have l := L.contact
    have g := L.jump_gap
    have h := w.response
    have m := w.moderate
    have a₁ : after p true (q.t true) = -leftLim p.signal (-q.t true) := by
        simpa only [neg_neg] using reflected_right h m (-q.t true)
    have a₂ : before p true (q.t true) = -rightLim p.signal (-q.t true) := by
        simpa only [neg_neg] using reflected_left h m (-q.t true)
    rw [gap,a₁,a₂,show -leftLim p.signal (-q.t true) - -rightLim p.signal (-q.t true) =
        rightLim p.signal (-q.t true) - leftLim p.signal (-q.t true) by ring] at g
    rw [a₁] at l
    have j : |rightLim p.signal (q.t false) - q.c false| ≤
            0.12*(q.c false-q.t false) := R.contact
    exact ⟨u.width,R.jump_gap,g,by linarith [L.position.1],by linarith [R.position.1],
        by linarith [(abs_le.mp j).1,R.position.2],by linarith [(abs_le.mp l).1,L.position.2]⟩

theorem Double.comparison (u : Double p q) (w : Regular p) (z : MiddleCells)
        (h : a = -q.t true) (k : b = q.t false)
        (m : v ∈ Icc (rightLim p.signal a) (leftLim p.signal b)) (hab : a < b) :
        1 + (middlePop p.measurable_signal hab).loss v ≤ curvature p.receiver v / 2 := by
    obtain ⟨width,dr,dl,la,lb,ra,rb⟩ := u.bounds w h k
    have j : -5 ≤ a ∧ b ≤ 5 ∧ 5.4 < b-a ∧ b-a < 7.5 := by rw [h,k]; exact u.ends
    obtain ⟨s,t,y,f⟩ := z.mass _ _ j.1 j.2.1 j.2.2.1
    have r : Jump p.signal b := by unfold Jump; linarith [dr.1]
    have l : Jump p.signal a := by unfold Jump; linarith [dl.1]
    have strip := pop_strip w.ordered hab l r
    rw [← w.bayes] at strip
    have fr : p.signal (q.c false) = q.c false := (u.incident false).fixed
    have fl : p.signal (-q.c true) = -q.c true := by
        have j' : -p.signal (-q.c true) = q.c true := (u.incident true).fixed
        linarith
    apply middle_loss z strip w.moderate m width.le
        ⟨dr.1.le,dr.2.le⟩ ⟨dl.1.le,dl.2.le⟩
    · simpa only [rightPop,middlePop,population_mass] using t
    · simpa only [leftPop,middlePop,population_mass] using s
    · unfold Rich middlePop
      rw [population_mass]
      apply f.trans
      apply population_mass_le _ _ measurableSet_Icc (fun x hx => hx.1)
      intro x hx
      have le : p.signal x ≤ p.signal (q.c false) := w.ordered (by linarith [hx.2])
      exact ⟨w.ordered.rightLim_le hx.1, by linarith⟩
    · unfold Rich middlePop
      rw [mass_mirror,mass_mirror_interval,population_mass,neg_neg]
      apply y.trans
      apply population_mass_le _ _ measurableSet_Icc (fun x hx => hx.2)
      intro x hx
      have le : p.signal (-q.c true) ≤ p.signal x := w.ordered (by linarith [hx.1])
      exact ⟨by linarith,w.ordered.le_leftLim hx.2⟩

end

end Witsenhausen.Anchor
