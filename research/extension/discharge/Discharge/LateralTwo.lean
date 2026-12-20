import Discharge.Linear
import Discharge.Crest
import Discharge.Screen

namespace Witsenhausen.Anchor.Discharge.LateralTwo

open MeasureTheory Real Set Filter Topology
open scoped ENNReal

noncomputable section
set_option maxHeartbeats 1600000

/- For a single destination z, the fee is bounded by squared travel times
the smaller of the two densities. Split the observation line at k to
integrate the two bounds against different Gaussian tails. -/

private def charge (z w : ℝ) (a : Point) := (z-a.m)^2 * min a.p w

private theorem single_fee (b z y : ℝ) (a : Point) (ha : 0 < a.p) :
        (Insertion.mk b z z).fee y a ≤ charge z (survival b * phi (y-z)) a := by
    let n := source.real (Ioo b (b+7)) * phi (y-z)
    let f := source.real (Ioi (b+7)) * phi (y-z)
    have hn : 0 < n := mul_pos (Anchor.source_Ioo (by linarith)) (phi_pos _)
    have hf : 0 < f := mul_pos (Anchor.source_Ioi _) (phi_pos _)
    have sum : survival b * phi (y-z) = n+f := by
        unfold n f
        rw [survival_eq, source_Ioo (by linarith), source_Ioi]
        ring
    have hn' := add_pos ha hn
    have ht := add_pos hn' hf
    have eq : (Insertion.mk b z z).average y a = (a.p*a.m+n*z+f*z)/(a.p+n+f) := by
        change ((a.p+n)*((a.p*a.m+n*z)/(a.p+n))+f*z)/(a.p+n+f) = _
        rw [mul_div_cancel₀ _ hn'.ne']
    simp only [Insertion.fee, eq, Point.square]
    rw [sum]
    change a.p * (_ - a.m)^2 + n * (_ - z)^2 + f * (_ - z)^2 ≤ _
    calc
        _ = (z-a.m)^2 * (a.p*(n+f)/(a.p+n+f)) := by field_simp; ring
        _ ≤ _ := by
            apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
            refine le_min ((div_le_iff₀ ht).mpr ?_) ((div_le_iff₀ ht).mpr ?_)
            · nlinarith only [sq_nonneg a.p]
            nlinarith only [sq_nonneg (n+f)]

private theorem split_charge (z w : ℝ) (hw : 0 ≤ w) (a b : Point)
        (ha : 0 < a.p) (hb : 0 < b.p) :
        charge z w (a.add b) ≤ charge z w a + charge z w b := by
    let t := min (a.p+b.p) w / (a.p+b.p)
    have p := add_pos ha hb
    have t0 : 0 ≤ t := div_nonneg (le_min p.le hw) p.le
    have t1 : t ≤ 1 := (div_le_iff₀ p).mpr (by rw [one_mul]; exact min_le_left _ _)
    have eq : t * (a.p+b.p) = min (a.p+b.p) w := div_mul_cancel₀ _ p.ne'
    have H : (z-(a.add b).m)^2 * (a.p+b.p) ≤ (z-a.m)^2*a.p + (z-b.m)^2*b.p := by
        simp only [Point.add]
        field_simp
        nlinarith only [mul_nonneg (mul_pos ha hb).le (sq_nonneg (a.m-b.m))]
    have one : a.p*t ≤ min a.p w :=
        le_min (mul_le_of_le_one_right ha.le t1) (by
            linarith only [eq, min_le_right (a.p+b.p) w, mul_nonneg hb.le t0])
    have two : b.p*t ≤ min b.p w :=
        le_min (mul_le_of_le_one_right hb.le t1) (by
            linarith only [eq, min_le_right (a.p+b.p) w, mul_nonneg ha.le t0])
    unfold charge
    change _ * min (a.p+b.p) w ≤ _
    rw [← eq, mul_comm t, ← mul_assoc]
    refine (mul_le_mul_of_nonneg_right H t0).trans ?_
    rw [add_mul, mul_assoc, mul_assoc ((z-b.m)^2)]
    exact add_le_add (mul_le_mul_of_nonneg_left one (sq_nonneg _))
        (mul_le_mul_of_nonneg_left two (sq_nonneg _))

private theorem decay {d D x : ℝ} (hd : D ≤ d) (hD : 2 ≤ D) (hx : 1 ≤ D-x) :
        d^2 * phi (d-x) ≤ D^2 * phi (D-x) := by
    have h : d^2 ≤ D^2 * exp (((d-x)^2-(D-x)^2)/2) := by
        have h₁ : (d-D) + (d-D)^2/2 ≤ ((d-x)^2-(D-x)^2)/2 := by
            nlinarith only [mul_nonneg (sub_nonneg.mpr hd) (sub_nonneg.mpr hx)]
        have h₂ : 2*D ≤ D^2 := by nlinarith
        have h₃ : 2 ≤ D^2 := by nlinarith
        nlinarith only [mul_le_mul_of_nonneg_right h₂ (sub_nonneg.mpr hd),
            mul_le_mul_of_nonneg_right h₃ (sq_nonneg (d-D)),
            mul_le_mul_of_nonneg_left (h₁.trans (le_sub_iff_add_le.mpr
                (Real.add_one_le_exp _))) (sq_nonneg D)]
    rw [phi_shift (D-x) (d-x), mul_left_comm _ (phi (d-x)), mul_comm (phi (d-x))]
    exact mul_le_mul_of_nonneg_right h (phi_pos _).le

private def bound (D k A M x : ℝ) :=
    A^2 * (Ioi k).indicator (fun t => t^2 * phi t) x +
    D^2 * M * (Ici (D-k)).indicator phi (D-x)

private def price (D k A M : ℝ) :=
    A^2 * (k * phi k + Q k) + D^2 * M * Q (D-k)

private structure Split (D k A M : ℝ) : Prop where
    gap : 2 ≤ D
    cut : 1 ≤ k
    right : 1 ≤ D-k
    scale : 2 ≤ A
    mass : 0 ≤ M
    odds : M ≤ exp (((A-1)^2-1)*k^2/2)

private theorem Split.majorize {D k A M : ℝ} (s : Split D k A M)
        {z y m r w : ℝ} {a : Point} (h : Point.Remote m r y a)
        (gap : D ≤ z-r) (mw : m ≤ M*w) (hw : 0 ≤ w) :
        charge z (w * phi (y-z)) a ≤ w * bound D k A M (z-y) := by
    let x := z-y
    let d := z-a.m
    have hd : D ≤ d := gap.trans (sub_le_sub_left h.end_le _)
    have ph : phi (y-z) = phi x := by rw [← phi_neg x]; congr 1; unfold x; ring
    have left : charge z (w*phi (y-z)) a ≤ d^2 * (w * phi x) := by
        rw [ph]
        exact mul_le_mul_of_nonneg_left (min_le_right _ _) (sq_nonneg _)
    have right : charge z (w*phi (y-z)) a ≤ d^2 * phi (d-x) * (M*w) := by
        have e : d-x = y-a.m := by unfold d x; ring
        rw [e, mul_assoc, mul_comm (phi _)]
        exact mul_le_mul_of_nonneg_left ((min_le_left _ _).trans
            (h.density.trans (mul_le_mul_of_nonneg_right mw (phi_pos _).le))) (sq_nonneg _)
    change _ ≤ w * bound D k A M x
    unfold bound
    rcases le_or_gt x k with hx | hx
    · rw [indicator_of_notMem (show x ∉ Ioi k from not_lt.mpr hx),
          indicator_of_mem (show D-x ∈ Ici (D-k) from sub_le_sub_left hx _), mul_zero, zero_add]
      have := s.mass
      exact right.trans ((mul_le_mul_of_nonneg_right
          (decay hd s.gap (s.right.trans (sub_le_sub_left hx _))) (by positivity)).trans_eq
          (by ring))
    rw [indicator_of_mem (show x ∈ Ioi k from hx),
        indicator_of_notMem (show D-x ∉ Ici (D-k) from not_le.mpr (sub_lt_sub_left hx _)),
        mul_zero, add_zero]
    have hx1 := s.cut.trans hx.le
    have hA := s.scale
    have hm := s.mass
    rcases le_or_gt d (A*x) with he | he
    · have hd0 : 0 ≤ d := by linarith [s.gap]
      have := phi_pos x
      exact left.trans ((mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hd0 he 2)
          (by positivity)).trans_eq (by ring))
    have hax : 2 ≤ A*x := by nlinarith
    have hax' : 1 ≤ A*x-x := by nlinarith
    have e : M * phi (A*x-x) ≤ phi x := by
        rw [phi_shift x (A*x-x), mul_comm M]
        apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
        apply s.odds.trans
        apply exp_le_exp.mpr
        nlinarith only [mul_nonneg (show 0 ≤ (A-1)^2-1 by nlinarith)
            (sub_nonneg.mpr (pow_le_pow_left₀ (by linarith [s.cut] : 0 ≤ k) hx.le 2))]
    refine right.trans ((mul_le_mul_of_nonneg_right (decay he.le hax hax')
        (by positivity)).trans ?_)
    linarith only [mul_le_mul_of_nonneg_left e (show 0 ≤ w*(A*x)^2 by positivity)]

private structure Budget (f : ℝ → ℝ) (p : ℝ) : Prop where
    integrable : Integrable f
    nonneg : ∀ x, 0 ≤ f x
    cost : (∫ x, f x) ≤ p

private theorem Budget.add {f g : ℝ → ℝ} {p q : ℝ} (a : Budget f p) (b : Budget g q) :
        Budget (fun x => f x + g x) (p+q) := by
    refine ⟨a.integrable.add b.integrable, fun x => add_nonneg (a.nonneg x) (b.nonneg x), ?_⟩
    rw [integral_add a.integrable b.integrable]
    exact add_le_add a.cost b.cost

private theorem Split.budget {D k A M : ℝ} (s : Split D k A M) :
        Budget (bound D k A M) (price D k A M) := by
    have i := (integrable_pow_phi 2).indicator (measurableSet_Ioi (a := k))
    have j := (phi_integrable.indicator (measurableSet_Ici (a := D-k))).comp_sub_left D
    refine ⟨(i.const_mul _).add (j.const_mul _), ?_, ?_⟩
    · intro x
      have := s.mass
      have := phi_pos x
      have := phi_pos (D-x)
      unfold bound
      simp only [indicator]
      split_ifs <;> positivity
    have der (x : ℝ) (_ : x ∈ Ici k) :
            HasDerivAt (fun t => -(t*phi t)) (x^2 * phi x - phi x) x := by
        apply ((hasDerivAt_id' x).mul (hasDerivAt_phi x)).neg.congr_deriv
        ring
    have h := integral_Ioi_of_hasDerivAt_of_tendsto' der
        ((integrable_pow_phi 2).integrableOn.sub phi_integrable.integrableOn)
        tendsto_mul_phi.neg
    rw [integral_sub (integrable_pow_phi 2).integrableOn phi_integrable.integrableOn] at h
    unfold bound price Q
    rw [integral_add (i.const_mul _) (j.const_mul _), integral_const_mul, integral_const_mul,
        integral_sub_left_eq_self, integral_indicator measurableSet_Ioi,
        integral_indicator measurableSet_Ici, integral_Ici_eq_integral_Ioi]
    linarith only [congrArg (fun a => A^2*a) h]

private theorem fee_integral {b z p : ℝ} {f : ℝ → ℝ} {S : ℝ → Point → Prop}
        (k : Budget f p)
        (h : ∀ y a, S y a → charge z (survival b * phi (y-z)) a ≤ survival b * f (z-y))
        (pos : ∀ y a, S y a → 0 < a.p) :
        (∫⁻ y, surcharge ⟨b,z,z⟩ S y) ≤ ENNReal.ofReal (survival b * p) := by
    have w : 0 < survival b := Anchor.source_Ioi b
    have i := (k.integrable.comp_sub_left z).const_mul (survival b)
    refine le_trans (b := ∫⁻ y, ENNReal.ofReal (survival b * f (z-y))) ?_ ?_
    · apply lintegral_mono
      intro y
      exact iSup_le fun a => ENNReal.ofReal_le_ofReal
          ((single_fee b z y a (pos y a a.property)).trans (h y a a.property))
    rw [← ofReal_integral_eq_lintegral_ofReal i
        (.of_forall fun x => mul_nonneg w.le (k.nonneg _)),
        integral_const_mul, integral_sub_left_eq_self]
    exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left k.cost w.le)

private def move (b s : ℝ) := ∫ x in Ioi b, ((b+5*s)-x)^2 / 25 ∂source

private theorem move_eq (b s : ℝ) :
        move b s = survival b * (s^2 - 2*s*((Excess.mean b-b)/5) + Excess.raw b/25) := by
    have i := Excess.moderate b (moderate_id.sub (moderate_const b))
    have j := Excess.moderate b (moderate_id.sub (moderate_const b)).sq
    unfold move
    rw [← Excess.physical]
    congr 1
    simp_rw [show ∀ x : ℝ, (b+5*s-x)^2/25 = s^2 - (2*s/5)*(x-b) + (x-b)^2/25 from
        fun x => by ring]
    have q : Integrable (fun x => s^2 - (2*s/5)*(x-b)) (Excess.law b) :=
        (integrable_const _).sub (i.const_mul _)
    rw [integral_add q (j.div_const _),
        integral_sub (integrable_const _) (i.const_mul _), integral_const_mul, integral_div,
        Moments.constant, Excess.average, Excess.raw]
    ring

private theorem move_real (b s : ℝ) :
        ENNReal.ofReal (move b s) =
        ∫⁻ x in Ioi b, ENNReal.ofReal ((b+5*s-x)^2/25) ∂source := by
    apply ofReal_integral_eq_lintegral_ofReal
    · exact (((moderate_const _).sub moderate_id).sq.integrable 0 25).integrableOn.div_const _
    exact .of_forall fun _ => by positivity

private theorem move_nonneg (b s : ℝ) : 0 ≤ move b s := integral_nonneg fun _ => by positivity

private theorem cone_bound {b r h : ℝ} (hr : 0 ≤ r) (hh : r^2 ≤ h) :
        ENNReal.ofReal (move b r) ≤ coneCost b h + ENNReal.ofReal (move (b+5*r) 0) := by
    have d : 5*r ≤ Real.sqrt (25*h) := by
        apply Real.le_sqrt_of_sq_le
        nlinarith
    rw [move_real, move_real]
    simp only [mul_zero, add_zero]
    let f (x : ℝ) := ENNReal.ofReal ((b+5*r-x)^2/25)
    have i : Measurable ((Ioi (b+5*r)).indicator f) := by
        unfold f
        exact Measurable.indicator (by fun_prop) measurableSet_Ioi
    have e : (∫⁻ x in Ioi b, (Ioi (b+5*r)).indicator f x ∂source) =
            ∫⁻ x in Ioi (b+5*r), f x ∂source := by
        rw [setLIntegral_indicator measurableSet_Ioi,
            inter_eq_left.mpr (Ioi_subset_Ioi (by linarith : b ≤ b+5*r))]
    unfold coneCost
    change _ ≤ _ + ∫⁻ x in Ioi (b+5*r), f x ∂source
    rw [← e, ← lintegral_add_right _ i]
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    by_cases h₁ : b+5*r < x
    · rw [indicator_of_mem (show x ∈ Ioi (b+5*r) from h₁)]
      exact le_add_left le_rfl
    refine le_add_right (ENNReal.ofReal_le_ofReal ?_)
    unfold cone
    rw [abs_of_nonneg (sub_nonneg.mpr (mem_Ioi.mp hx).le)]
    exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (by linarith)
        (le_max_of_le_right (by linarith)) 2) (by norm_num)

private theorem exit_of_bound {b r s h p : ℝ} {S : ℝ → Point → Prop}
        (hr : 0 ≤ r) (hh : r^2 ≤ h)
        (fee : (∫⁻ y, surcharge ⟨b,b+5*s,b+5*s⟩ S y) ≤ ENNReal.ofReal (survival b*p))
        (hp : 0 ≤ p)
        (gain : move b s + survival b*p + move (b+5*r) 0 < move b r) :
        ExitGain b h S := by
    have w : 0 < survival b := Anchor.source_Ioi b
    refine ⟨b+5*s, ?_⟩
    simp only [travel, Insertion.send, ite_self, ← move_real]
    apply (add_le_add le_rfl fee).trans_lt
    have nn := mul_nonneg w.le hp
    have p₀ := move_nonneg b s
    have p₁ := move_nonneg (b+5*r) 0
    apply lt_of_add_lt_add_right (a := ENNReal.ofReal (move (b+5*r) 0))
    rw [← ENNReal.ofReal_add p₀ nn, ← ENNReal.ofReal_add (add_nonneg p₀ nn) p₁]
    exact ((ENNReal.ofReal_lt_ofReal_iff (by linarith)).mpr gain).trans_le (cone_bound hr hh)

private theorem tail_mean {b : ℝ} (hb : 0 ≤ b) :
        survival b * Excess.mean b = 5 * phi (b/5) := by
    rw [Excess.mean, Excess.physical, tail_first hb]
    change 25 * ProbabilityTheory.gaussianPDFReal 0 25 b = _
    rw [pdf_eq]
    ring

private theorem tail_raw {b : ℝ} (hb : 0 ≤ b) :
        survival b * (Excess.raw b / 25) =
        (1+(b/5)^2)*Q (b/5) - b/5 * phi (b/5) := by
    have m := tail_mean hb
    rw [survival_eq] at m ⊢
    linarith only [congrArg (fun x => b*x) m, congrArg (fun x => Q (b/5)*x) (Excess.moment b)]

private theorem Q_pos (t : ℝ) : 0 < Q t := by
    simpa only [source_Ioi, mul_div_cancel_left₀ t (by norm_num : (5:ℝ) ≠ 0)] using
        (Anchor.source_Ioi (5*t))

-- Compare the tail saving at two thresholds by translating the integration variable.
private theorem ratio_shift {a t r : ℝ} (ha : 0 < a) (hat : a ≤ t) (hr : 0 ≤ r) :
        Q (t+r) * Q a ≤ Q (a+r) * Q t := by
    have d (x : ℝ) : HasDerivAt (fun t => Q (t+r)) (-phi (x+r)) x := by
        simpa only [Function.comp_def, mul_one] using
            (hasDerivAt_Q (x+r)).comp x ((hasDerivAt_id' x).add_const r)
    have h := le_of_deriv_Icc (F := fun x => -(Q (x+r) / Q x)) hat
        (fun x _ _ => ((d x).div
            (hasDerivAt_Q x) (Q_pos x).ne').neg)
        (fun x hx _ => by
            rw [neg_nonneg]
            apply div_nonpos_of_nonpos_of_nonneg _ (sq_nonneg _)
            linarith only [ratio_anti (ha.trans_le hx) (le_add_of_nonneg_right hr)])
    simp only [neg_le_neg_iff] at h
    rwa [div_le_div_iff₀ (Q_pos _) (Q_pos _)] at h

private structure Saving (a r s p : ℝ) : Prop where
    start : 1 ≤ a
    radius : 0 ≤ r
    shift : s ≤ r
    cost : 0 ≤ p
    margin : ∃ m n l : ℝ, 0 ≤ n ∧
        phi a ≤ (a+m) * Q a ∧
        (1+(a+r)^2-n) * Q (a+r) ≤ (a+r) * phi (a+r) ∧
        Q (a+r) ≤ l * Q a ∧
        p+n*l < (r-s)*(r+s-2*m)

private theorem Saving.gain {a r s p b : ℝ} (g : Saving a r s p) (hb : a ≤ b/5) :
        move b s + survival b*p + move (b+5*r) 0 < move b r := by
    obtain ⟨m,n,l,hn,hm,hs,hl,margin⟩ := g.margin
    have ha : 0 < a := by linarith [g.start]
    have h0 : 0 ≤ b := by linarith
    have w : 0 < survival b := Anchor.source_Ioi b
    have em : (Excess.mean b-b)/5 ≤ m := by
        have e := mean_tail (k := 1) (M := 5*m) (by norm_num) ha (by linarith only [hm]) hb
        have h := tail_mean h0
        apply le_of_mul_le_mul_left _ w
        rw [← survival_eq] at e
        linarith only [h,e]
    have en : move (b+5*r) 0 ≤ survival b * (n*l) := by
        have t := sq_tail (α := a+r) (n := n) (by linarith [g.start,g.radius])
            (by linarith only [hs]) (add_le_add_right hb r)
        have k : Q (b/5+r) ≤ l * Q (b/5) := by
            apply le_of_mul_le_mul_right _ (Q_pos a)
            exact (ratio_shift ha hb g.radius).trans
                ((mul_le_mul_of_nonneg_right hl (Q_pos _).le).trans_eq (by ring))
        rw [move_eq]
        simp only [zero_pow (by decide : 2 ≠ 0), mul_zero, zero_mul, sub_zero, zero_add]
        rw [tail_raw (by linarith [g.radius]), show (b+5*r)/5 = b/5+r by ring, survival_eq]
        linarith only [t, mul_le_mul_of_nonneg_left k hn]
    rw [move_eq, move_eq b r]
    linarith only [en, mul_lt_mul_of_pos_left margin w,
        mul_le_mul_of_nonneg_left em (mul_nonneg w.le (sub_nonneg.mpr g.shift))]

private def lo (x : ℝ) :=
    pe [0,2895,0,2640,0,588,0,44,0,1] x / pe [945,0,4725,0,3150,0,630,0,45,0,1] x

private def hi (x : ℝ) :=
    pe [384,0,975,0,345,0,35,0,1] x / pe [0,945,0,1260,0,378,0,36,0,1] x

private theorem lower {x : ℝ} (hx : 1 ≤ x) : phi x * lo x ≤ Q x := by
    let N : List ℝ := [0,2895,0,2640,0,588,0,44,0,1]
    let D : List ℝ := [945,0,4725,0,3150,0,630,0,45,0,1]
    have a : 0 < x := by linarith
    have d : ∀ u ∈ D, 0 ≤ u := by norm_num [D]
    have big (y : ℝ) (hy : x ≤ y) : 9000 ≤ pe D y :=
        le_trans (by norm_num [D,pe]) (pe_mono d (by norm_num : (0:ℝ) ≤ 1) (hx.trans hy))
    obtain ⟨h,k⟩ := cf_aux (N := N) (D := D) (R := [945,0,1830,0,510,0,42,0,1])
        a (by norm_num [N]) d (by norm_num) (by linarith [big x le_rfl])
        (fun y => by simp only [N,D,pe]; ring)
    unfold lo
    rw [← mul_div_assoc]
    exact ratio_le_Q (c := -3628800) a h k (fun y => by simp only [pe,pd,padd]; ring)
        (by norm_num) (fun y hy => by nlinarith [big y hy])

private theorem upper {x : ℝ} (hx : 1 ≤ x) : Q x ≤ phi x * hi x := by
    let N : List ℝ := [384,0,975,0,345,0,35,0,1]
    let D : List ℝ := [0,945,0,1260,0,378,0,36,0,1]
    have a : 0 < x := by linarith
    obtain ⟨h,k⟩ := cf_aux (N := N) (D := D) (R := [0,561,0,285,0,33,0,1])
        a (by norm_num [N]) (by norm_num [D]) (by norm_num)
        (by simp only [D,pe]; positivity) (fun y => by simp only [N,D,pe]; ring)
    unfold hi
    rw [← mul_div_assoc]
    exact Q_le_ratio (c := 362880) a h k (fun y => by simp only [pe,pd,padd]; ring)
        (by norm_num)

private theorem saving {a r s p m n l E : ℝ} (ha : 1 ≤ a) (hr : 0 ≤ r) (hs : s ≤ r)
        (hp : 0 ≤ p) (hn : 0 ≤ n) (hm : 0 ≤ a+m) (hl : 0 ≤ l)
        (hn' : 0 ≤ 1+(a+r)^2-n) (hu : 0 ≤ hi (a+r))
        (h₁ : 1 ≤ (a+m)*lo a) (h₂ : (1+(a+r)^2-n)*hi (a+r) ≤ a+r)
        (he : exp ((a^2-(a+r)^2)/2) ≤ E) (h₃ : E*hi (a+r) ≤ l*lo a)
        (margin : p+n*l < (r-s)*(r+s-2*m)) : Saving a r s p := by
    have up := upper (show 1 ≤ a+r by linarith)
    refine ⟨ha, hr, hs, hp, m, n, l, hn, ?_, ?_, ?_, margin⟩
    · linarith only [mul_le_mul_of_nonneg_left (lower ha) hm,
          mul_le_mul_of_nonneg_left h₁ (phi_pos a).le]
    · linarith only [mul_le_mul_of_nonneg_left up hn',
          mul_le_mul_of_nonneg_left h₂ (phi_pos (a+r)).le]
    refine up.trans (le_trans ?_ (mul_le_mul_of_nonneg_left (lower ha) hl))
    rw [phi_shift (a+r) a]
    linarith only [mul_le_mul_of_nonneg_left
        ((mul_le_mul_of_nonneg_right he hu).trans h₃) (phi_pos a).le]

private theorem mass {t M E : ℝ} (ht : 1 ≤ t) (hm : 0 ≤ M) (hl : 0 ≤ lo t)
        (he : E ≤ exp (-(t^2/2))) (he' : 0 ≤ E) (h : 1 ≤ M*(0.39894228*E*lo t)) :
        1 ≤ M * Q t :=
    h.trans (mul_le_mul_of_nonneg_left
        ((mul_le_mul_of_nonneg_right (lin_le_phi he he') hl).trans (lower ht)) hm)

private theorem cost {D k A M u v p : ℝ} (s : Split D k A M)
        (hu : exp (-(k^2/2)) ≤ u) (hv : exp (-((D-k)^2/2)) ≤ v)
        (h : A^2 * (k*(0.398942281*u) + 0.398942281*u/k) +
            D^2 * M * (0.398942281*v/(D-k)) ≤ p) : price D k A M ≤ p := by
    have k₀ : 0 < k := by linarith [s.cut]
    have r₀ : 0 < D-k := by linarith [s.right]
    have := s.mass
    refine le_trans ?_ h
    unfold price
    have l := lin_phi_le hu
    have r := lin_phi_le hv
    exact add_le_add (mul_le_mul_of_nonneg_left (add_le_add
        (mul_le_mul_of_nonneg_left l k₀.le)
        ((Q_le_phi_div k₀).trans (div_le_div_of_nonneg_right l k₀.le))) (sq_nonneg _))
        (mul_le_mul_of_nonneg_left
            ((Q_le_phi_div r₀).trans (div_le_div_of_nonneg_right r r₀.le)) (by positivity))

private theorem mass_ratio {u v L t d M : ℝ} (hl : 1 ≤ L) (h₁ : L ≤ u)
        (h₂ : u ≤ v) (h₃ : v ≤ t) (h₄ : v-u ≤ d) (h₅ : d ≤ t)
        (h : exp (d*(t-d/2)) ≤ M/(1+d/L)) :
        Q u ≤ M * Q v := by
    have e := xratio_mono (hl.trans h₁) h₂
    have a : 0 < L := by linarith
    have b : 0 < u := by linarith
    have f : 0 ≤ d := by linarith
    have g : v ≤ (1+d/L)*u := by
        have m := mul_le_mul_of_nonneg_left h₁ (div_nonneg f a.le)
        rw [div_mul_cancel₀ _ a.ne'] at m
        linarith
    have j : (v^2-u^2)/2 ≤ d*(t-d/2) := by
        nlinarith only [mul_nonneg (sub_nonneg.mpr h₄) (sub_nonneg.mpr h₅),
            sq_nonneg (d-(v-u)), mul_nonneg (sub_nonneg.mpr h₂) (sub_nonneg.mpr h₃)]
    have k := (le_div_iff₀ (by positivity : 0 < 1+d/L)).mp ((exp_le_exp.mpr j).trans h)
    have k' : v * exp ((v^2-u^2)/2) ≤ M * u := by
        linarith only [mul_le_mul_of_nonneg_right g (exp_pos ((v^2-u^2)/2)).le,
            mul_le_mul_of_nonneg_right k b.le]
    rw [phi_shift u v] at e
    apply le_of_mul_le_mul_left _ (mul_pos b (phi_pos v))
    linarith only [e, mul_le_mul_of_nonneg_right k' (mul_pos (Q_pos v) (phi_pos v)).le]

private theorem pooled_exit {a t b c r s p D k A M h : ℝ}
        (hb : a ≤ b/5) (ht : b/5 ≤ t) (hh : r^2 ≤ h)
        (g : Saving a r s p) (f : Split D k A M)
        (gap : D ≤ b+5*s-c) (m : 1 ≤ M * Q t) (hp : price D k A M ≤ p) :
        ExitGain b h (pooled b c) := by
    have w : 0 < survival b := Anchor.source_Ioi b
    have mw : source.real (Iio b) ≤ M * survival b := by
        rw [survival_eq]
        exact measureReal_le_one.trans (m.trans (mul_le_mul_of_nonneg_left (Q_anti ht) f.mass))
    refine exit_of_bound g.radius hh ?_ g.cost (g.gain hb)
    exact fee_integral { f.budget with cost := f.budget.cost.trans hp }
        (fun _ _ j => f.majorize j gap mw w.le) (fun _ _ j => j.pos)

private theorem divided_exit {a t b c l d u r s p D k A M h : ℝ}
        (hb : a ≤ b/5) (ht : b/5 ≤ t) (hh : r^2 ≤ h)
        (g : Saving a r s p) (f : Split D k A M)
        (gap : D ≤ b+5*s-c) (m : Q (u/5) ≤ M * Q (b/5))
        (hp : price D k A M ≤ p-0.002)
        (far : 13.9 ≤ b+5*s-d) (top : t ≤ 7.49) :
        ExitGain b h (divided u b d l c) := by
    have w : 0 < survival b := Anchor.source_Ioi b
    have mw : source.real (Ioo u b) ≤ M * survival b := by
        rw [survival_eq]
        rw [← source_Ioi u] at m
        exact (measureReal_mono Ioo_subset_Ioi_self).trans m
    have j : Split 13.9 4.5 4 30000000000000 := by
        constructor <;> first | exp_bound | norm_num
    have q : price 13.9 4.5 4 30000000000000 ≤ 0.002 := by
        exact cost (u := 0.000041) (v := 7e-20) j (by exp_bound) (by exp_bound) (by norm_num)
    have fw : source.real (Iio u) ≤ 30000000000000 * survival b := by
        rw [survival_eq]
        refine measureReal_le_one.trans (le_trans ?_
            (mul_le_mul_of_nonneg_left (Q_anti (ht.trans top)) (by norm_num)))
        apply mass (E := 6.5e-13) <;> first | exp_bound | norm_num [lo,pe]
    have v := j.budget.add f.budget
    refine exit_of_bound g.radius hh ?_ g.cost (g.gain hb)
    refine fee_integral { v with cost := v.cost.trans (by linarith only [q,hp]) } ?_
        (fun _ _ x => x.1.pos)
    rintro y _ ⟨_,x,z,hx,hz,_,rfl⟩
    rw [mul_add]
    exact (split_charge _ _ (mul_pos w (phi_pos _)).le x z hx.pos hz.pos).trans
        (add_le_add (j.majorize hx far fw w.le) (f.majorize hz gap mw w.le))

private theorem first₁ {b c : ℝ}
        (hb : 1.1 ≤ b/5) (ht : b/5 ≤ 1.4)
        (hg : 7.4625 ≤ b+5*0.68-c) {h : ℝ} (hh : (0.867:ℝ)^2 ≤ h) :
        ExitGain b h (pooled b c) := by
    have g : Saving 1.1 0.867 0.68 0.041 := by
        apply saving (m := 0.516) (n := 0.26) (l := 0.183) (E := 0.2646004)
        all_goals first | exp_bound | norm_num [lo,hi,pe]
    have f : Split 7.4625 3.39 2.21 13 := by
        constructor <;> first | exp_bound | norm_num
    refine pooled_exit hb ht hh g f hg ?_ ?_
    · apply mass (E := 0.3753073) <;> first | exp_bound | norm_num [lo,pe]
    exact cost (u := 0.00319541) (v := 0.0002503581) f
        (by exp_bound) (by exp_bound) (by norm_num)

private theorem first₂ {b c : ℝ}
        (hb : 1.4 ≤ b/5) (ht : b/5 ≤ 1.95)
        (hg : 7.5625 ≤ b+5*0.7-c) {h : ℝ} (hh : (0.867:ℝ)^2 ≤ h) :
        ExitGain b h (pooled b c) := by
    have g : Saving 1.4 0.867 0.7 0.058 := by
        apply saving (m := 0.457) (n := 0.22) (l := 0.146) (E := 0.2040002)
        all_goals first | exp_bound | norm_num [lo,hi,pe]
    have f : Split 7.5625 3.29 2.3 40 := by
        constructor <;> first | exp_bound | norm_num
    refine pooled_exit hb ht hh g f hg ?_ ?_
    · apply mass (E := 0.1493803) <;> first | exp_bound | norm_num [lo,pe]
    exact cost (u := 0.004462527) (v := 0.0001086783) f
        (by exp_bound) (by exp_bound) (by norm_num)

private theorem first₃ {b c : ℝ}
        (hb : 1.95 ≤ b/5) (ht : b/5 ≤ 2.4)
        (hg : 7.6625 ≤ b+5*0.72-c) {h : ℝ} (hh : (0.867:ℝ)^2 ≤ h) :
        ExitGain b h (pooled b c) := by
    have g : Saving 1.95 0.867 0.72 0.08 := by
        apply saving (m := 0.38) (n := 0.166) (l := 0.096) (E := 0.1266302)
        all_goals first | exp_bound | norm_num [lo,hi,pe]
    have f : Split 7.6625 3.2 2.4 125 := by
        constructor <;> first | exp_bound | norm_num
    refine pooled_exit hb ht hh g f hg ?_ ?_
    · apply mass (E := 0.0561342) <;> first | exp_bound | norm_num [lo,pe]
    exact cost (u := 0.005976083) (v := 0.0000473974) f
        (by exp_bound) (by exp_bound) (by norm_num)

private theorem first₄ {b c : ℝ}
        (hb : 2.4 ≤ b/5) (ht : b/5 ≤ 2.8)
        (hg : 7.8125 ≤ b+5*0.75-c) {h : ℝ} (hh : (0.867:ℝ)^2 ≤ h) :
        ExitGain b h (pooled b c) := by
    have g : Saving 2.4 0.867 0.75 0.1 := by
        apply saving (m := 0.333) (n := 0.134) (l := 0.067) (E := 0.08572297)
        all_goals first | exp_bound | norm_num [lo,hi,pe]
    have f : Split 7.8125 3.14 2.49 400 := by
        constructor <;> first | exp_bound | norm_num
    refine pooled_exit hb ht hh g f hg ?_ ?_
    · apply mass (E := 0.0198409) <;> first | exp_bound | norm_num [lo,pe]
    exact cost (u := 0.007228021) (v := 0.00001816311) f
        (by exp_bound) (by exp_bound) (by norm_num)

private theorem second₁ {b c u d l : ℝ}
        (hb : 2.52 ≤ b/5) (ht : b/5 ≤ 3.5)
        (hu : 1 ≤ u/5) (hub : u ≤ b) (hd : b/5-u/5 ≤ 1.85)
        (hf : 13.9 ≤ b+5*0.71-d)
        (hg : 7.925 ≤ b+5*0.71-c) {h : ℝ} (hh : (0.875:ℝ)^2 ≤ h) :
        ExitGain b h (divided u b d l c) := by
    have g : Saving 2.52 0.875 0.71 0.09 := by
        apply saving (m := 0.322) (n := 0.127) (l := 0.06) (E := 0.07518508)
        all_goals first | exp_bound | norm_num [lo,hi,pe]
    have f : Split 7.925 3.19 2.49 450 := by
        constructor <;> first | exp_bound | norm_num
    refine divided_exit hb ht hh g f hg ?_ ?_ hf (by norm_num)
    · exact mass_ratio (by norm_num) hu (by linarith only [hub]) ht hd
          (by norm_num) (by exp_bound)
    exact cost (u := 0.006170101) (v := 0.00001353675) f
        (by exp_bound) (by exp_bound) (by norm_num)

private theorem second₂ {b c u d l : ℝ}
        (hb : 3.5 ≤ b/5) (ht : b/5 ≤ 4.45)
        (hu : 1.65 ≤ u/5) (hub : u ≤ b) (hd : b/5-u/5 ≤ 1.85)
        (hf : 13.9 ≤ b+5*0.74-d)
        (hg : 8.075 ≤ b+5*0.74-c) {h : ℝ} (hh : (0.875:ℝ)^2 ≤ h) :
        ExitGain b h (divided u b d l c) := by
    have g : Saving 3.5 0.875 0.74 0.11 := by
        apply saving (m := 0.252) (n := 0.085) (l := 0.027) (E := 0.03189511)
        all_goals first | exp_bound | norm_num [lo,hi,pe]
    have f : Split 8.075 3.13 2.58 1500 := by
        constructor <;> first | exp_bound | norm_num
    refine divided_exit hb ht hh g f hg ?_ ?_ hf (by norm_num)
    · exact mass_ratio (by norm_num) hu (by linarith only [hub]) ht hd
          (by norm_num) (by exp_bound)
    exact cost (u := 0.007458209) (v := 0.000004898887) f
        (by exp_bound) (by exp_bound) (by norm_num)

private theorem middle {b c u d l : ℝ}
        (hb : 3.58 ≤ b/5) (ht : b/5 ≤ 6.625)
        (hu : 1.98 ≤ u/5) (hub : u ≤ b) (hd : b/5-u/5 ≤ 2.025)
        (hf : 13.9 ≤ b+5*0.84-d)
        (hg : 9.012 ≤ b+5*0.84-c) {h : ℝ} (hh : (0.9624:ℝ)^2 ≤ h) :
        ExitGain b h (divided u b d l c) := by
    have g : Saving 3.58 0.9624 0.84 0.121 := by
        apply saving (m := 0.248) (n := 0.08) (l := 0.017) (E := 0.02007081)
        all_goals first | exp_bound | norm_num [lo,hi,pe]
    have f : Split 9.012 3.15 2.87 200000 := by
        constructor <;> first | exp_bound | norm_num
    refine divided_exit hb ht hh g f hg ?_ ?_ hf (by norm_num)
    · exact mass_ratio (by norm_num) hu (by linarith only [hub]) ht hd
          (by norm_num) (by exp_bound)
    exact cost (u := 0.007004237) (v := 3.452742e-8) f
        (by exp_bound) (by exp_bound) (by norm_num)

private theorem last {b c u d l : ℝ}
        (hb : 6.13 ≤ b/5) (ht : b/5 ≤ 7.49)
        (hu : 4.46 ≤ u/5) (hub : u ≤ b) (hd : b/5-u/5 ≤ 1.9875)
        (hf : 13.9 ≤ b+5*0.85-d)
        (hg : 9.11 ≤ b+5*0.85-c) {h : ℝ} (hh : (0.972:ℝ)^2 ≤ h) :
        ExitGain b h (divided u b d l c) := by
    have g : Saving 6.13 0.972 0.85 0.148 := by
        apply saving (m := 0.156) (n := 0.037) (l := 0.0015) (E := 0.001611255)
        all_goals first | exp_bound | norm_num [lo,hi,pe]
    have f : Split 9.11 3.09 2.95 600000 := by
        constructor <;> first | exp_bound | norm_num
    refine divided_exit hb ht hh g f hg ?_ ?_ hf (by norm_num)
    · exact mass_ratio (by norm_num) hu (by linarith only [hub]) ht hd
          (by norm_num) (by exp_bound)
    exact cost (u := 0.008446189) (v := 1.350521e-8) f
        (by exp_bound) (by exp_bound) (by norm_num)

theorem first_exit : FirstExit := by
    intro c hc
    rcases hc with ⟨hl,hu⟩
    rcases le_total ((c+37/8)/5) 1.4 with e | e
    · exact first₁ (by linarith) e (by linarith) (by norm_num)
    rcases le_total ((c+37/8)/5) 1.95 with j | j
    · exact first₂ e j (by linarith) (by norm_num)
    rcases le_total ((c+37/8)/5) 2.4 with q | q
    · exact first₃ j q (by linarith) (by norm_num)
    exact first₄ q (by linarith) (by linarith) (by norm_num)

theorem second_exit : Level.second.Exit := by
    intro a c ha hc
    simp only [Level.second, mem_Icc, mem_Ioo] at ha hc ⊢
    obtain ⟨i,j⟩ := ha
    obtain ⟨k,l⟩ := hc
    rcases le_total ((c+5.25)/5) 3.5 with e | e
    · apply second₁ <;> linarith
    apply second₂ <;> linarith

theorem third_exit : Level.third.Exit := by
    intro a c ha hc
    simp only [Level.third, mem_Icc, mem_Ioo] at ha hc ⊢
    obtain ⟨i,j⟩ := ha
    obtain ⟨k,l⟩ := hc
    apply middle <;> linarith

theorem early_exit : Level.early.Exit := by
    intro a c ha hc
    simp only [Level.early, mem_Icc, mem_Ioo] at ha hc ⊢
    obtain ⟨i,j⟩ := ha
    obtain ⟨k,l⟩ := hc
    apply middle <;> linarith

theorem late_exit : Level.late.Exit := by
    intro a c ha hc
    simp only [Level.late, mem_Icc, mem_Ioo] at ha hc ⊢
    obtain ⟨i,j⟩ := ha
    obtain ⟨k,l⟩ := hc
    apply last <;> linarith

open Lateral.Ribbon Lateral.Ribbon.Nearby

/- An integrable majorant bounds every scalar projection of the hull.
This only needs existence of a majorant for each direction, so no measurable
choice of a profile is involved. -/

private theorem support_bound {S : ℝ → ℝ → Prop} {z : ℝ} {f : ℝ → ℝ}
        (h : Quad.Below noise S z) (i : Integrable f noise)
        (k : ∀ x y, S x y → y ≤ f x) : z ≤ ∫ x, f x ∂noise := by
    have e : ENNReal.ofReal z + (∫⁻ x, ENNReal.ofReal (-f x) ∂noise) ≤
            ENNReal.ofReal (-z) + (∫⁻ x, ENNReal.ofReal (f x) ∂noise) := by
        refine le_trans (add_le_add le_rfl (lintegral_mono ?_))
            (h.trans (add_le_add le_rfl (lintegral_mono ?_)))
        · intro x
          exact le_iInf fun y => ENNReal.ofReal_le_ofReal (neg_le_neg (k x _ y.property))
        intro x
        exact iSup_le fun y => ENNReal.ofReal_le_ofReal (k x _ y.property)
    have p := Quad.signed_finite i
    have n := Quad.signed_finite (f := fun x => -f x) i.neg
    have t := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨ENNReal.ofReal_ne_top,p⟩) e
    rw [ENNReal.toReal_add ENNReal.ofReal_ne_top n,
        ENNReal.toReal_add ENNReal.ofReal_ne_top p, ENNReal.toReal_ofReal',
        ENNReal.toReal_ofReal'] at t
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part i]
    rcases le_total 0 z with e | e
    · rw [max_eq_left e, max_eq_right (neg_nonpos.mpr e)] at t
      linarith
    rw [max_eq_right e, max_eq_left (neg_nonneg.mpr e)] at t
    linarith

private theorem positive_logistic {t H : ℝ} (ht : 0 ≤ t)
        (hh : Cloud.logistic (0.992*t) ≤ H) :
        0.975*t-0.81 ≤ (2.24+t)*(0.984*H^2-0.0086*H)-2.01*H := by
    let E := 1 + 0.99*t + 0.49*t^2 + 0.16*t^3
    have e : E ≤ exp (0.992*t) := by
        have h := Real.sum_le_exp_of_nonneg (show 0 ≤ 0.992*t by positivity) 4
        norm_num [Finset.sum_range_succ, Nat.factorial] at h
        unfold E
        linarith only [h, ht, sq_nonneg t, pow_nonneg ht 3]
    have E₀ : 1 ≤ E := by unfold E; linarith [sq_nonneg t, pow_nonneg ht 3]
    have e₀ : 0 < 1+E := by linarith
    let y := E/(1+E)
    have a : 0.5 ≤ y := (le_div_iff₀ e₀).mpr (by linarith)
    have b : y ≤ H := by
        refine le_trans ?_ hh
        unfold y Cloud.logistic
        rw [div_le_div_iff₀ e₀ (by positivity)]
        linarith
    have u : 0 ≤ (2.24+t)*(0.984*(H+y)-0.0086)-2.01 := by nlinarith
    have v : 0.975*t-0.81 ≤ (2.24+t)*(0.984*y^2-0.0086*y)-2.01*y := by
        unfold y
        field_simp
        unfold E
        linarith only [mul_nonneg (sq_nonneg (t-1.2)) (show 0 ≤ 0.93+0.54*t by positivity),
            mul_nonneg (sq_nonneg t) (sq_nonneg (t-0.9)), ht,
            sq_nonneg t, pow_nonneg ht 3, pow_nonneg ht 4, pow_nonneg ht 5,
            pow_nonneg ht 6, pow_nonneg ht 7]
    linarith only [v, mul_nonneg u (sub_nonneg.mpr b)]

private theorem logistic_increasing : Monotone Cloud.logistic := by
    intro a b h
    unfold Cloud.logistic
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    linarith only [exp_le_exp.mpr h]

private theorem negative_logistic {t : ℝ} (ht : 0 ≤ t) :
        Cloud.logistic (-(0.992*t)) ≤ 0.81 * exp (-(0.9*t)) := by
    have e : 1 ≤ 0.81 * (exp (0.092*t) + exp (-(0.9*t))) := by
        have k : 0.1 ≤ exp (-2.3) := by exp_bound
        have j : exp (-2.3) ≤ 0.102 := by exp_bound
        have v := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (2.3-0.9*t))
            (exp_pos (-2.3)).le
        rw [← exp_add, show -2.3+(2.3-0.9*t) = -(0.9*t) by ring] at v
        linarith only [v, k, mul_le_mul_of_nonneg_right j ht, ht, Real.add_one_le_exp (0.092*t)]
    unfold Cloud.logistic
    rw [div_le_iff₀ (by positivity)]
    have m := mul_le_mul_of_nonneg_left e (exp_pos (-(0.992*t))).le
    rw [mul_left_comm _ (0.81:ℝ), mul_add (exp _), ← exp_add,
        show -(0.992*t)+0.092*t = -(0.9*t) by ring] at m
    linarith only [m]

private theorem mean_caps {D x : ℝ} {p : Profile} (hd : 8.4 ≤ D)
        (h : Means D x p.m p.n) (hx : -38 ≤ D*x) :
        0.992 ≤ gain D p ∧ gain D p ≤ 1.005 ∧ 0 ≤ 2*p.m*D⁻¹ ∧
            2*p.m*D⁻¹ ≤ 0.00851 := by
    have d : 0 < D := by linarith
    obtain ⟨a,b⟩ := h.near hx
    rw [le_div_iff₀ d] at a b
    have m := h.now.1
    have n := h.past.1
    have d₂ : 70.56 ≤ D^2 := by nlinarith
    unfold gain
    rw [← div_eq_mul_inv, ← div_eq_mul_inv]
    refine ⟨?_, ?_, by positivity, ?_⟩
    · rw [← sub_le_iff_le_add', le_div_iff₀ d]
      apply le_of_mul_le_mul_right _ d
      linarith only [b, d₂, mul_nonneg m d.le]
    · rw [← le_sub_iff_add_le', div_le_iff₀ d]
      apply le_of_mul_le_mul_right _ d
      linarith only [a, d₂, mul_nonneg n d.le]
    rw [div_le_iff₀ d]
    apply le_of_mul_le_mul_right _ d
    linarith only [a,d₂]

private theorem positive_site {D x B : ℝ} {p q : Profile} (hd : 8.4 ≤ D)
        (h : Site D x p q) (hb : 2.24 ≤ B) (ht : 0 ≤ D*x) :
        0.975*(D*x)-0.81+0.21*(B-2.24) ≤ (B+D*x)*priceQ D 0 p - 2*ell D p := by
    have hx : -38 ≤ D*x := by linarith
    obtain ⟨a,b,_,e⟩ := mean_caps hd h.means hx
    have c : 0.992*(D*x) ≤ p.odds := by
        have i := h.odds
        rw [oddsCap, if_pos hx, uIcc_of_le (by linarith)] at i
        exact i.1
    let H := chance p
    have hh : Cloud.logistic (0.992*(D*x)) ≤ H := logistic_increasing c
    have h₀ : 0.5 ≤ H := by
        have v := logistic_increasing (show 0 ≤ 0.992*(D*x) by positivity)
        norm_num [Cloud.logistic] at v
        unfold Cloud.logistic at hh
        linarith
    have h₁ : 0 ≤ H := by linarith
    have h₂ : 0.992*H ≤ ell D p := mul_le_mul_of_nonneg_right a h₁
    have h₃ : ell D p ≤ 1.005*H := mul_le_mul_of_nonneg_right b h₁
    have h₄ : 0.984*H^2-0.0086*H ≤ priceQ D 0 p := by
        unfold priceQ slide
        linarith only [pow_le_pow_left₀ (by positivity) h₂ 2,
            mul_le_mul_of_nonneg_right e (show 0 ≤ ell D p by linarith),
            h₃, h₁, sq_nonneg H]
    have v : 0.21 ≤ priceQ D 0 p := by nlinarith only [h₀,h₄]
    linarith only [positive_logistic ht hh, mul_le_mul_of_nonneg_left h₄
        (show 0 ≤ 2.24+D*x by positivity), h₃,
        mul_le_mul_of_nonneg_left v (sub_nonneg.mpr hb)]

private theorem negative_site {D x B : ℝ} {p q : Profile} (hd : 8.4 ≤ D)
        (h : Site D (-x) p q) (hb : 2.24 ≤ B) (ht : 0 ≤ D*x) :
        -(1.71*exp (-(0.9*(D*x)))+0.01*B*exp (-(0.8*(D*x)))) ≤
            (B-D*x)*priceQ D 0 p - 2*ell D p := by
    have d : 0 < D := by linarith
    let t := D*x
    have a : 0 ≤ gain D p ∧ gain D p ≤ 1.107 := by
        unfold gain
        rw [← div_eq_mul_inv]
        constructor
        · rw [← sub_le_iff_le_add', le_div_iff₀ d]
          linarith [h.means.now.1,h.means.past.2]
        rw [← le_sub_iff_add_le', div_le_iff₀ d]
        linarith [h.means.now.2,h.means.past.1]
    have e₀ : 0 ≤ ell D p := mul_nonneg a.1 (logistic_mem _).1
    have l : ell D p ≤ 0.82*exp (-(0.9*t)) ∧
            2*p.m*D⁻¹*ell D p ≤ 0.01*exp (-(0.8*t)) := by
        have o := h.odds
        rw [oddsCap] at o
        split at o
        · rename_i i
          have m := mean_caps hd h.means i
          rw [uIcc_of_ge (by rw [mul_neg]; linarith)] at o
          have j : chance p ≤ 0.81*exp (-(0.9*t)) := by
              refine (logistic_increasing o.2).trans ?_
              rw [mul_neg, mul_neg]
              exact negative_logistic ht
          have k : ell D p ≤ 0.82*exp (-(0.9*t)) := by
              exact (mul_le_mul m.2.1 j (logistic_mem _).1 (by norm_num)).trans
                  (by linarith only [exp_pos (-(0.9*t))])
          refine ⟨k, ?_⟩
          have z := exp_le_exp.mpr (show -(0.9*t) ≤ -(0.8*t) by unfold t; linarith)
          linarith only [mul_le_mul m.2.2.2 k e₀ (by norm_num), z, exp_pos (-(0.9*t))]
        rename_i i
        rw [mul_neg] at o i
        have k : chance p ≤ exp p.odds := by
            unfold chance Cloud.logistic
            exact div_le_self (exp_pos _).le (le_add_of_nonneg_right (exp_pos _).le)
        have j : ell D p ≤ 1.107*exp p.odds := mul_le_mul a.2 k (logistic_mem _).1 (by norm_num)
        have v : 2*p.m*D⁻¹ ≤ 0.214 := by
            rw [← div_eq_mul_inv, div_le_iff₀ d]
            linarith [h.means.now.2]
        have k₁ : exp p.odds ≤ 0.5*exp (-(0.9*t)) := by
            refine le_trans (exp_le_exp.mpr (show p.odds ≤ -1 + -(0.9*t) by unfold t; linarith)) ?_
            rw [exp_add]
            exact mul_le_mul_of_nonneg_right (by exp_bound) (exp_pos _).le
        have k₂ : exp p.odds ≤ 0.03*exp (-(0.8*t)) := by
            refine le_trans (exp_le_exp.mpr (show p.odds ≤ -4 + -(0.8*t) by unfold t; linarith)) ?_
            rw [exp_add]
            exact mul_le_mul_of_nonneg_right (by exp_bound) (exp_pos _).le
        constructor
        · linarith only [j,k₁,exp_pos (-(0.9*t))]
        linarith only [mul_le_mul_of_nonneg_right v e₀, j, k₂, exp_pos (-(0.8*t))]
    have z : (t-B)*ell D p^2 ≤ 0.07*exp (-(0.9*t)) := by
        rcases le_or_gt t B with u|u
        · exact (mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr u) (sq_nonneg _)).trans
              (by positivity)
        have e : 10*(t-B) ≤ exp (0.9*t) := by
            have j := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (0.9*t-3)) (exp_pos 3).le
            rw [← exp_add, show 3+(0.9*t-3) = 0.9*t by ring] at j
            have k : 20 ≤ exp 3 := by exp_bound
            linarith only [j,mul_le_mul_of_nonneg_right k (show 0 ≤ 0.9*t-3+1 by linarith),
                hb,u]
        have g := mul_le_mul_of_nonneg_right e (sq_nonneg (exp (-(0.9*t))))
        rw [sq (exp _), ← mul_assoc (exp _), ← exp_add (0.9*t), add_neg_cancel,
            exp_zero, one_mul] at g
        linarith only [g, mul_le_mul_of_nonneg_left (pow_le_pow_left₀ e₀ l.1 2)
            (sub_nonneg.mpr u.le), exp_pos (-(0.9*t))]
    have v : 0 ≤ 2*p.m*D⁻¹*ell D p := by have := h.means.now.1; positivity
    unfold priceQ slide
    unfold t at *
    linarith only [z, l.1, mul_nonneg ht v,
        mul_le_mul_of_nonneg_left l.2 (show 0 ≤ B by linarith)]

private def poly (B t : ℝ) := 3.5 + 1.94*t - 0.092*t^2 + 0.03*(B-2.24)*(1-t)
private def slope (B t : ℝ) := 1.94 - 0.184*t - 0.03*(B-2.24)

private theorem poly_bound {D c B t : ℝ} (hd : 8.4 ≤ D)
        (hc : c ∈ Icc 2.54 (0.38*D)) (hb : (c-25/11)*D ≤ B) (ht : 0 ≤ t) :
        (c/D+t/D^2)*poly B t - slope B t ≤ 0.975*t-0.81+0.21*(B-2.24) := by
    have d : 0 < D := by linarith
    have b : 2.24 ≤ B := by nlinarith [hc.1]
    let r := c/D
    let v := 1/D^2
    have r₀ : 0 ≤ r := div_nonneg (by linarith [hc.1]) d.le
    have r₁ : r ≤ 0.38 := (div_le_iff₀ d).mpr hc.2
    have v₀ : 0 ≤ v := by unfold v; positivity
    have v₁ : v ≤ 0.0142 := (div_le_iff₀ (sq_pos_of_pos d)).mpr (by nlinarith)
    have vr : 1.94*v ≤ 0.092*r := by
        unfold v r
        field_simp
        nlinarith [hc.1]
    have h : 3.5*r-1.94 ≤ -0.81+0.16*(B-2.24) := by
        have a : 8.4*r ≤ c := (by
            have q : r*D = c := div_mul_cancel₀ _ d.ne'
            nlinarith only [q,mul_le_mul_of_nonneg_left hd r₀])
        nlinarith only [a,b,hb,mul_le_mul_of_nonneg_right hd
            (show 0 ≤ c-25/11 by linarith [hc.1])]
    have j : (r+t*v)*(1-t) ≤ 0.38 := by
        rcases le_or_gt t 1 with u|u
        · have z : v ≤ r := by linarith
          nlinarith only [mul_le_mul_of_nonneg_left z ht, r₁, mul_nonneg v₀ (sq_nonneg t)]
        exact (mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith)).trans (by norm_num)
    have y : 1.94*r+3.5*v+0.184 ≤ 0.975 := by linarith
    rw [show t/D^2 = t*v by unfold v; ring]
    change (r+t*v)*poly B t - slope B t ≤ _
    unfold poly slope
    linarith only [h, b, mul_le_mul_of_nonneg_right j (sub_nonneg.mpr b),
        mul_le_mul_of_nonneg_right y ht, mul_le_mul_of_nonneg_right vr (sq_nonneg t),
        mul_nonneg v₀ (pow_nonneg ht 3)]

private def front (D c B x : ℝ) :=
    exp (-(x^2/2) + -c*x) * ((c+x)*poly B (D*x)-D*slope B (D*x))

private def back (D B x : ℝ) :=
    -(D * (1.71*exp ((-0.52*D)*x) + 0.01*B*exp ((-0.42*D)*x)))

private def lowerFunction (D c B x : ℝ) :=
    if 0 < x then front D c B x else back D B (-x)

private theorem front_integral (D c B : ℝ) :
        Integrable (front D c B) ∧ (∫ x in Ioi (0:ℝ), front D c B x) = poly B 0 := by
    let g (x : ℝ) := (c+x)*poly B (D*x)-D*slope B (D*x)
    have e : Moderate (fun x => exp (-c*x)) := by
        simpa only [zero_add] using Lateral.Distant.Charge.exponential 0 (-c)
    have m (f : ℝ → ℝ) (hf : Moderate f) :
            Moderate (fun x => (phi 0)⁻¹ * exp (-c*x) * f x) :=
        ((moderate_const _).mul e).mul hf
    have eq (f : ℝ → ℝ) (x : ℝ) :
            phi x * ((phi 0)⁻¹ * exp (-c*x) * f x) = exp (-(x^2/2) + -c*x)*f x := by
        rw [phi_exp, exp_add]
        have := phi_pos 0
        field_simp
    have i : Integrable (front D c B) := by
        have mg := m g (by unfold g poly slope; fun_prop)
        have h := Lateral.Budget.normal_int (mg.integrable 0 1)
        simp_rw [eq] at h
        exact h
    have l := Lateral.Budget.decay (m (fun x => poly B (D*x)) (by unfold poly; fun_prop))
    simp_rw [eq (fun x => poly B (D*x))] at l
    have k (x : ℝ) (_ : x ∈ Ici 0) :
            HasDerivAt (fun y => -(exp (-(y^2/2) + -c*y)*poly B (D*y))) (front D c B x) x := by
        have w := hasDerivAt_id' x
        have p : HasDerivAt (fun y => poly B (D*y)) (D*slope B (D*x)) x := by
            have v := w.const_mul D
            apply ((((v.const_mul 1.94).const_add 3.5).sub ((v.pow 2).const_mul 0.092)).add
                ((v.const_sub 1).const_mul (0.03*(B-2.24)))).congr_deriv
            simp only [slope]
            ring
        apply (((((w.pow 2).div_const 2).neg.add (w.const_mul (-c))).exp).mul p).neg.congr_deriv
        simp only [front, Pi.add_apply, Pi.neg_apply, Pi.pow_apply]
        ring
    refine ⟨i, ?_⟩
    rw [integral_Ioi_of_hasDerivAt_of_tendsto' k i.integrableOn (by simpa using l.neg)]
    simp

private theorem lower_integral {D B : ℝ} (c : ℝ) (d : 0 < D) (b : 2.24 ≤ B) :
        Integrable (lowerFunction D c B) ∧ 0 < ∫ x, lowerFunction D c B x := by
    have u : -0.52*D < 0 := by linarith
    have v : -0.42*D < 0 := by linarith
    have a := (integrableOn_exp_mul_Ioi u 0).const_mul (1.71:ℝ)
    have j := (integrableOn_exp_mul_Ioi v 0).const_mul (0.01*B)
    have h : IntegrableOn (back D B) (Ioi 0) := ((a.add j).const_mul D).neg
    have r : IntegrableOn (lowerFunction D c B) (Ioi 0) :=
        (front_integral D c B).1.integrableOn.congr_fun
            (fun x hx => (if_pos (mem_Ioi.mp hx)).symm) measurableSet_Ioi
    have s : IntegrableOn (lowerFunction D c B) (Iic 0) := by
        rw [integrableOn_Iic_iff_integrableOn_Iio]
        have h' := h.comp_neg
        rw [neg_Ioi, neg_zero] at h'
        exact h'.congr_fun (fun x hx => (if_neg (not_lt.mpr (mem_Iio.mp hx).le)).symm)
            measurableSet_Iio
    constructor
    · apply integrableOn_univ.mp
      rw [← Iic_union_Ioi (a := (0:ℝ))]
      exact integrableOn_union.mpr ⟨s,r⟩
    have f : (∫ x in Ioi (0:ℝ), lowerFunction D c B x) = poly B 0 :=
        (setIntegral_congr_fun measurableSet_Ioi
            (show EqOn (lowerFunction D c B) (front D c B) (Ioi 0) from
                fun x hx => if_pos (mem_Ioi.mp hx))).trans (front_integral D c B).2
    have g : (∫ x in Iic (0:ℝ), lowerFunction D c B x) = ∫ x in Ioi (0:ℝ), back D B x := by
        have k := integral_comp_neg_Ioi 0 (lowerFunction D c B)
        rw [neg_zero] at k
        rw [← k]
        apply setIntegral_congr_fun measurableSet_Ioi
        intro x hx
        simp [lowerFunction, (mem_Ioi.mp hx).le]
    rw [← setIntegral_univ, ← Iic_union_Ioi (a := (0:ℝ)),
        setIntegral_union (disjoint_left.mpr fun x hx hy => (mem_Ioi.mp hy).not_ge (mem_Iic.mp hx))
            measurableSet_Ioi s r, f, g]
    unfold back
    rw [integral_neg, integral_const_mul, integral_add a j, integral_const_mul, integral_const_mul,
        integral_exp_mul_Ioi u, integral_exp_mul_Ioi v]
    norm_num [poly]
    field_simp
    linarith

private theorem raw_bound {D c B x : ℝ} {p q : Profile} (hd : 8.4 ≤ D)
        (hc : c ∈ Icc 2.54 (0.38*D)) (hb : (c-25/11)*D ≤ B) (h : Site D x p q) :
        lowerFunction D c B x ≤ D * exp (-(x^2/2) + -c*x) *
            ((B+D*x)*priceQ D 0 p - 2*ell D p) := by
    have d : 0 < D := by linarith
    have b : 2.24 ≤ B := by nlinarith [hc.1]
    unfold lowerFunction
    split
    · rename_i hx
      have u := mul_pos d hx
      have j := (poly_bound hd hc hb u.le).trans (positive_site hd h b u.le)
      refine le_trans ?_ (mul_le_mul_of_nonneg_left j (by positivity))
      unfold front
      apply le_of_eq
      field_simp
    rename_i hx
    let t := D*(-x)
    have a : 0 ≤ t := mul_nonneg d.le (neg_nonneg.mpr (not_lt.mp hx))
    have j := negative_site hd (x := -x) (p := p) (q := q)
        (by simpa only [neg_neg] using h) b a
    rw [show B-D*(-x) = B+D*x by ring] at j
    refine le_trans ?_ (mul_le_mul_of_nonneg_left j (by positivity))
    have e (r : ℝ) : exp (-(x^2/2) + -c*x) * exp (-(r*t)) ≤
            exp ((-(r-0.38)*D)*(-x)) := by
        rw [← exp_add]
        apply exp_le_exp.mpr
        unfold t
        linarith only [sq_nonneg x, mul_le_mul_of_nonneg_right hc.2
            (neg_nonneg.mpr (not_lt.mp hx))]
    have l := e 0.9
    have k := e 0.8
    unfold back
    unfold t at *
    norm_num at l k ⊢
    linarith only [mul_le_mul_of_nonneg_left l d.le, mul_le_mul_of_nonneg_left k
        (mul_nonneg (show 0 ≤ B by linarith) d.le)]

private theorem normalized {f : ℝ → ℝ} (i : Integrable f) :
        Integrable (fun x => f x / phi x) noise ∧
        (∫ x, f x / phi x ∂noise) = ∫ x, f x := by
    have eq (x : ℝ) : phi x * (f x / phi x) = f x := mul_div_cancel₀ _ (phi_pos x).ne'
    constructor
    · open ProbabilityTheory in
          rw [noise, gaussianReal_of_var_ne_zero 0 one_ne_zero,
              integrable_withDensity_iff_integrable_smul' (measurable_gaussianPDF _ _)
                  (.of_forall fun _ => gaussianPDF_lt_top)]
      simp only [ProbabilityTheory.toReal_gaussianPDF,smul_eq_mul]
      change Integrable (fun x => phi x * (f x / phi x)) volume
      simp_rw [eq]
      exact i
    rw [Lateral.Budget.normal]
    simp_rw [eq]

private theorem omega_linear {D c u a : ℝ} {i : Axis} {p q : Packet} (hd : 8.4 ≤ D)
        (hc : c ∈ Icc 2.54 (0.38*D)) (h : Support D c u i p q) (ha : a ≤ 25/11) :
        a*p.q < p.j := by
    let B := (c-a)*D
    have d : 0 < D := by linarith
    have b : (c-25/11)*D ≤ B := mul_le_mul_of_nonneg_right (by linarith) d.le
    obtain ⟨int,pos⟩ := lower_integral c d (show 2.24 ≤ B by nlinarith [hc.1])
    let f (x : ℝ) := -(lowerFunction D c B x) / phi x
    have e (x : ℝ) : phi x * f x = -(lowerFunction D c B x) := mul_div_cancel₀ _ (phi_pos x).ne'
    obtain ⟨j,w⟩ := normalized (f := fun x => -(lowerFunction D c B x)) int.neg
    have neg : (∫ x, f x ∂noise) < 0 := by
        unfold f
        rw [w,integral_neg]
        exact neg_neg_of_pos pos
    have s := h ⟨D^2*a,-D^2,0⟩ ⟨0,0,0⟩
    have l := support_bound s j (by
        rintro x _ ⟨m,n,k,rfl⟩
        apply le_of_mul_le_mul_left _ (phi_pos x)
        rw [e]
        simp only [Packet.dot, readings, packet, zero_mul, add_zero]
        refine le_trans (le_of_eq ?_) (neg_le_neg (raw_bound hd hc b k))
        unfold factor priceJ B
        rw [phi_exp, exp_add]
        have := phi_pos 0
        simp only [add_zero]
        field_simp
        ring)
    simp only [Packet.dot, zero_mul, add_zero] at l
    apply lt_of_mul_lt_mul_left _ (sq_nonneg D)
    linarith only [l,neg]

theorem tests_omega : ∀ D c u, 8.4 ≤ D → c ∈ Icc 2.54 (0.38*D) →
        u ∈ Icc 0 (0.107*D) → ∀ a p q, Support D c u a p q →
        p.omega ∈ Icc (-0.004:ℝ) 0.44 := by
    intro D c u hd hc _ a p q h
    have j := omega_linear (a := 0) hd hc h (by norm_num)
    rw [zero_mul] at j
    unfold Packet.omega
    constructor
    · rw [le_div_iff₀ j]
      linarith only [omega_linear (a := -250) hd hc h (by norm_num)]
    rw [div_le_iff₀ j]
    linarith only [omega_linear (a := 25/11) hd hc h le_rfl]

/- On either half-line set t = D |x|, r = (c+u)/D and v = 1/D².
The polynomial coefficients represent a primitive in the logistic variable L.
Its derivative, after removing the Gaussian and D, is given by kernel.
The free w in Curve absorbs the exponential remainder. Clearing denominators
then reduces each vertex check to nonnegative polynomial coefficients. -/

private structure Coeff where
    a : ℝ
    b : ℝ
    c : ℝ
    d : ℝ
    e : ℝ
    f : ℝ

private def Coeff.eval (p : Coeff) (x : ℝ) :=
    p.a + p.b*x + p.c*x^2 + p.d*x^3 + p.e*x^4 + p.f*x^5

private def Coeff.rate (p : Coeff) (x : ℝ) :=
    p.b + 2*p.c*x + 3*p.d*x^2 + 4*p.e*x^3 + 5*p.f*x^4

private def kernel (p : Coeff) (r v t L : ℝ) :=
    (r+v*t)*p.eval L + 0.992*L*(1-L)*p.rate L

private def rightFloor (r v t L : ℝ) :=
    (r+v*t)*(0.984*(1-L)^2-0.0086*(1-L)) - 2.01*v*(1-L) - 0.026*v*t*L

private def leftFloor (r v t L : ℝ) :=
    r*(0.984*L^2-0.0086*L) - 2.01*v*L - 1.011*v*t*L^2 - 0.026*r*t*L^2

private def Curve (bonus : ℝ) (p q : Coeff) (r v : ℝ) :=
    ∀ t w : ℝ, 0 ≤ t → 0 ≤ w →
        let L := 1/(1+(1+0.99*t+0.49*t^2+0.16*t^3+w))
        kernel p r v t L ≤ rightFloor r v t L + bonus*(r-0.38) ∧
         kernel q (-r) v t L ≤ leftFloor r v t L

private theorem Curve.mix {bonus : ℝ} {p q : Coeff} {r s v w a : ℝ} (h : Curve bonus p q r v)
        (k : Curve bonus p q s w) (ha : 0 ≤ a) (ha' : a ≤ 1) :
        Curve bonus p q ((1-a)*r+a*s) ((1-a)*v+a*w) := by
    intro t y ht hy L
    obtain ⟨j,m⟩ := h t y ht hy
    obtain ⟨l,n⟩ := k t y ht hy
    constructor
    · have e := add_le_add (mul_le_mul_of_nonneg_left j (sub_nonneg.mpr ha'))
          (mul_le_mul_of_nonneg_left l ha)
      unfold L kernel rightFloor at *
      linarith only [e]
    have e := add_le_add (mul_le_mul_of_nonneg_left m (sub_nonneg.mpr ha'))
        (mul_le_mul_of_nonneg_left n ha)
    unfold L kernel leftFloor at *
    linarith only [e]

private theorem Curve.between {bonus : ℝ} {p q : Coeff} {r s v w a b : ℝ}
        (h : Curve bonus p q r v) (k : Curve bonus p q s w) (f : ℝ → ℝ)
        (hr : f r = v) (hs : f s = w) (hb : f a = b)
        (aff : ∀ x y z, f ((1-z)*x+z*y) = (1-z)*f x+z*f y)
        (h₁ : r ≤ a) (h₂ : a ≤ s) : Curve bonus p q a b := by
    rcases h₁.eq_or_lt with e|e
    · subst a; rwa [← hb,hr]
    let z := (a-r)/(s-r)
    have d : 0 < s-r := by linarith
    have z₀ : 0 ≤ z := div_nonneg (by linarith) d.le
    have z₁ : z ≤ 1 := (div_le_one d).mpr (by linarith)
    have m : (1-z)*r+z*s = a := by unfold z; field_simp; ring
    have x := h.mix k z₀ z₁
    rwa [m, ← hr, ← hs, ← aff, m, hb] at x

private theorem rectangle {bonus : ℝ} {p q : Coeff} {r s a b : ℝ} (f : ℝ → ℝ)
        (aff : ∀ x y z, f ((1-z)*x+z*y) = (1-z)*f x+z*f y)
        (h : Curve bonus p q r 0) (j : Curve bonus p q s 0)
        (k : Curve bonus p q r (f r)) (m : Curve bonus p q s (f s))
        (h₁ : r ≤ a) (h₂ : a ≤ s) (h₃ : 0 ≤ b) (h₄ : b ≤ f a) :
        Curve bonus p q a b := by
    have u := h.between j (fun _ => 0) rfl rfl rfl (by intros; ring) h₁ h₂
    have v := k.between m f rfl rfl rfl aff h₁ h₂
    rcases h₃.eq_or_lt with e|e
    · rwa [← e]
    have g := e.trans_le h₄
    have x := u.mix v (div_nonneg h₃ g.le) ((div_le_one g).mpr h₄)
    rwa [mul_zero, zero_add, div_mul_cancel₀ _ g.ne', show (1-b/f a)*a+b/f a*a = a by ring] at x

private def right1 : Coeff :=
    ⟨0.8752149,-0.3827889,-0.0832222,0.0672381,-0.115867,0⟩

private def left1 : Coeff :=
    ⟨0,-0.0388728,0.1172021,-0.1324069,-0.0142143,0.0898336⟩

private theorem cell10 : Curve 0 right1 left1 0 0 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right1, left1]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell11 : Curve 0 right1 left1 0.25 0 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right1, left1]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell13 : Curve 0 right1 left1 0.25 0.01175 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right1, left1]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private def right2 : Coeff :=
    ⟨0.8757203,-0.4410728,-0.0894718,0.0807401,-0.1259517,0⟩

private def left2 : Coeff :=
    ⟨0,-0.0496448,0.1350061,0.0926272,-0.1052835,0.3839015⟩

private theorem cell20 : Curve 0 right2 left2 0.25 0 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right2, left2]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell21 : Curve 0 right2 left2 0.3 0 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right2, left2]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell22 : Curve 0 right2 left2 0.25 0.01175 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right2, left2]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell23 : Curve 0 right2 left2 0.3 0.0141 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right2, left2]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private def right3 : Coeff :=
    ⟨0.875176,-0.4526361,-0.1273074,0.1100263,-0.1335306,0⟩

private def left3 : Coeff :=
    ⟨0,-0.0527053,0.1332825,0.1539061,-0.1433072,0.4781289⟩

private theorem cell30 : Curve 0 right3 left3 0.3 0 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right3, left3]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell31 : Curve 0 right3 left3 0.33 0 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right3, left3]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell32 : Curve 0 right3 left3 0.3 0.0142 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right3, left3]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell33 : Curve 0 right3 left3 0.33 0.0142 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right3, left3]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private def right4 : Coeff :=
    ⟨0.8838168,-0.4850232,-0.1203799,0.1060464,-0.1350446,0⟩

private def left4 : Coeff :=
    ⟨0,-0.0552668,0.1477388,0.185989,-0.1837258,0.5610486⟩

private theorem cell40 : Curve 0 right4 left4 0.33 0 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right4, left4]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell41 : Curve 0 right4 left4 0.355 0 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right4, left4]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell42 : Curve 0 right4 left4 0.33 0.0142 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right4, left4]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell43 : Curve 0 right4 left4 0.355 0.0142 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right4, left4]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private def right5 : Coeff :=
    ⟨0.8899879,-0.5123698,-0.1197016,0.1077387,-0.1374358,0⟩

private def left5 : Coeff :=
    ⟨0,-0.0580262,0.1617621,0.2096381,-0.214412,0.6324851⟩

private theorem cell50 : Curve 0 right5 left5 0.355 0 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right5, left5]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell51 : Curve 0 right5 left5 0.38 0 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right5, left5]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell52 : Curve 0 right5 left5 0.355 0.0142 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right5, left5]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem cell53 : Curve 0 right5 left5 0.38 0.0142 := by
    intro t w ht hw
    simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right5, left5]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem get_curve {D c : ℝ} (hd : 8.4 ≤ D) (hc : c ∈ Icc 2.54 (0.38*D)) :
        ∃ p q : Coeff, Curve 0 p q (c/D) (1/D^2) ∧ 0.651 ≤ p.eval 0.5 + q.eval 0.5 := by
    have d : 0 < D := by linarith
    have r : 0 ≤ c/D := div_nonneg (by linarith [hc.1]) d.le
    have u : c/D ≤ 0.38 := (div_le_iff₀ d).mpr hc.2
    have v : 0 ≤ 1/D^2 := by positivity
    have l : 1/D^2 ≤ 0.047*(c/D) := by field_simp; nlinarith [hc.1]
    have w : 1/D^2 ≤ 0.0142 := (div_le_iff₀ (by positivity)).mpr (by nlinarith)
    rcases le_total (c/D) 0.25 with e1|e1
    · refine ⟨right1, left1, ?_, by norm_num [right1,left1,Coeff.eval]⟩
      refine rectangle (fun x => 0.047*x) (by intros; ring) cell10 cell11 ?_ ?_ r e1 v l
      · norm_num; exact cell10
      convert cell13 using 1; norm_num
    rcases le_total (c/D) 0.3 with e2|e2
    · refine ⟨right2, left2, ?_, by norm_num [right2,left2,Coeff.eval]⟩
      refine rectangle (fun x => 0.047*x) (by intros; ring) cell20 cell21 ?_ ?_ e1 e2 v l
      · convert cell22 using 1; norm_num
      convert cell23 using 1; norm_num
    rcases le_total (c/D) 0.33 with e3|e3
    · refine ⟨right3, left3, ?_, by norm_num [right3,left3,Coeff.eval]⟩
      refine rectangle (fun _ => 0.0142) (by intros; ring) cell30 cell31 ?_ ?_ e2 e3 v w
      · exact cell32
      exact cell33
    rcases le_total (c/D) 0.355 with e4|e4
    · refine ⟨right4, left4, ?_, by norm_num [right4,left4,Coeff.eval]⟩
      refine rectangle (fun _ => 0.0142) (by intros; ring) cell40 cell41 ?_ ?_ e3 e4 v w
      · exact cell42
      exact cell43
    refine ⟨right5, left5, ?_, by norm_num [right5,left5,Coeff.eval]⟩
    refine rectangle (fun _ => 0.0142) (by intros; ring) cell50 cell51 ?_ ?_ e4 u v w
    · exact cell52
    exact cell53

-- Beyond r = 0.38 the displacement contributes a positive term on the right.
private def right6 : Coeff :=
    ⟨0.895333,-0.5295998,-0.0823107,0.0618195,-0.1143384,0⟩

private def left6 : Coeff :=
    ⟨0,-0.0727595,0.2220552,0.1147458,-0.0914909,0.6262666⟩

set_option maxHeartbeats 12000000 in
private theorem high_curve {r v : ℝ} (h : r ∈ Icc (0.38:ℝ) 0.487)
        (k : v ∈ Icc (0:ℝ) 0.0142) : Curve 0.37 right6 left6 r v := by
    refine rectangle (fun _ => 0.0142) (by intros; ring) ?_ ?_ ?_ ?_ h.1 h.2 k.1 k.2
    all_goals
        intro t w ht hw
        simp only [kernel, rightFloor, leftFloor, Coeff.eval, Coeff.rate, right6, left6]
        constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private def cut (t : ℝ) := 1/(1+exp (0.992*t))

private theorem cut_bounds {t : ℝ} (ht : 0 ≤ t) : 0 ≤ cut t ∧ cut t ≤ 0.5 := by
    unfold cut
    refine ⟨by positivity, (div_le_iff₀ (by positivity)).mpr ?_⟩
    linarith only [ht, Real.add_one_le_exp (0.992*t)]

private theorem logistic_cut {t : ℝ} : Cloud.logistic (0.992*t) = 1-cut t := by
    unfold Cloud.logistic cut
    field_simp
    ring

private theorem logistic_cut_neg {t : ℝ} : Cloud.logistic (-(0.992*t)) = cut t := by
    unfold Cloud.logistic cut
    rw [exp_neg]
    field_simp
    ring

private theorem cut_shift {t : ℝ} (ht : 0 ≤ t) : cut t - 0.0123*t*cut t ≤
        Cloud.logistic (-(1.0043*t)) := by
    have q : exp (0.992*t) ≤ exp (1.0043*t) := exp_le_exp.mpr (by linarith)
    have e : 1-0.0123*t ≤ exp (0.992*t)/exp (1.0043*t) := by
        rw [← exp_sub]
        linarith only [ht, Real.add_one_le_exp (0.992*t-1.0043*t)]
    unfold cut Cloud.logistic
    rw [exp_neg, ← one_sub_mul, ← div_eq_mul_one_div, div_le_div_iff₀
        (by positivity) (by positivity)]
    have g := mul_le_mul_of_nonneg_right e
        (show 0 ≤ 1+(exp (1.0043*t))⁻¹ by positivity)
    apply g.trans
    field_simp
    rw [mul_comm t 1.0043]
    linarith only [q]

private theorem right_site {D x r v : ℝ} {p q : Profile} (hd : 8.4 ≤ D)
        (h : Site D x p q) (ht : 0 ≤ D*x) (hr : 0 ≤ r) (hv : 0 ≤ v) :
        rightFloor r v (D*x) (cut (D*x)) ≤
        (r+v*(D*x))*priceQ D 0 p - 2*v*ell D p := by
    let t := D*x
    have a : -38 ≤ D*x := by linarith
    obtain ⟨g,j,_,m⟩ := mean_caps hd h.means a
    have o := h.odds
    rw [oddsCap, if_pos a, uIcc_of_le (by linarith)] at o
    have l : 1-cut t ≤ chance p := logistic_cut.symm.trans_le (logistic_increasing o.1)
    have u : chance p ≤ 1-cut t + 0.0123*t*cut t := by
        have eq : Cloud.logistic (1.0043*t) + Cloud.logistic (-(1.0043*t)) = 1 := by
            unfold Cloud.logistic
            rw [exp_neg]
            field_simp
            ring
        have e : chance p ≤ Cloud.logistic (1.0043*t) := logistic_increasing o.2
        linarith only [eq,e,cut_shift ht]
    have c : 0 ≤ chance p := (logistic_mem _).1
    have y : ell D p ≤ 1.005 * chance p := mul_le_mul_of_nonneg_right j c
    have k : 0.984*(1-cut t)^2-0.0086*(1-cut t) ≤ priceQ D 0 p := by
        have a₀ : 0.5 ≤ 1-cut t := by linarith only [(cut_bounds ht).2]
        have h₁ : 0.992*chance p ≤ ell D p := mul_le_mul_of_nonneg_right g c
        have h₂ := mul_le_mul_of_nonneg_right m (show 0 ≤ ell D p by linarith)
        have h₃ := mul_nonneg (sub_nonneg.mpr l)
            (show 0 ≤ 0.984*(chance p + (1-cut t))-0.0086 by linarith)
        unfold priceQ slide
        linarith only [h₃, h₂, y, c, sq_nonneg (chance p), pow_le_pow_left₀ (by positivity) h₁ 2]
    have g₁ : ell D p ≤ 1.005*(1-cut t) + 0.013*t*cut t := by
        linarith only [u,y,mul_nonneg ht (cut_bounds ht).1]
    unfold rightFloor
    unfold t at *
    linarith only [mul_le_mul_of_nonneg_left k (show 0 ≤ r+v*(D*x) by positivity),
        mul_le_mul_of_nonneg_left g₁ hv]

private theorem left_site {D x r v : ℝ} {p q : Profile} (hd : 8.4 ≤ D)
        (h : Site D (-x) p q) (ht : 0 ≤ D*x) (hr : r ∈ Icc (0:ℝ) 0.487)
        (hv : v ∈ Icc (0:ℝ) 0.0142) :
        leftFloor r v (D*x) (cut (D*x)) - 0.0001*exp (-(0.7*(D*x))) ≤
        (r-v*(D*x))*priceQ D 0 p - 2*v*ell D p := by
    let t := D*x
    have d : 0 < D := by linarith
    have r₀ := hr.1
    have v₀ := hv.1
    have y := (cut_bounds ht).1
    have o := h.odds
    rw [oddsCap] at o
    split at o
    · rename_i i
      obtain ⟨g,j,m,u⟩ := mean_caps hd h.means i
      rw [uIcc_of_ge (by rw [mul_neg]; linarith), mul_neg, mul_neg, mul_neg] at o
      have k : chance p ≤ cut t := (logistic_increasing o.2).trans_eq logistic_cut_neg
      have l : cut t - 0.0123*t*cut t ≤ chance p := (cut_shift ht).trans
          (logistic_increasing o.1)
      have c : 0 ≤ chance p := (logistic_mem _).1
      have e : ell D p ≤ 1.005*cut t := mul_le_mul j k c (by norm_num)
      have a : 0.992*chance p ≤ ell D p := mul_le_mul_of_nonneg_right g c
      have b : 0 ≤ ell D p := by linarith
      have q₁ : 0.984*(cut t)^2-0.0086*cut t-0.026*t*(cut t)^2 ≤ priceQ D 0 p := by
          have w := mul_le_mul_of_nonneg_right l y
          have j' := sq_nonneg (chance p - cut t)
          unfold priceQ slide
          linarith only [pow_le_pow_left₀ (by positivity) a 2, w, j',
              mul_le_mul_of_nonneg_right u b, e, y, mul_nonneg ht (sq_nonneg (cut t)),
              sq_nonneg (chance p)]
      have q₂ : priceQ D 0 p ≤ 1.011*(cut t)^2 := by
          unfold priceQ slide
          linarith only [pow_le_pow_left₀ b e 2, sq_nonneg (cut t), mul_nonneg m b]
      unfold leftFloor
      unfold t at *
      linarith only [mul_le_mul_of_nonneg_left q₁ r₀,
          mul_le_mul_of_nonneg_left q₂ (mul_nonneg v₀ ht),
          mul_le_mul_of_nonneg_left e v₀, exp_pos (-(0.7*(D*x)))]
    rename_i i
    rw [mul_neg] at i o
    have f : 38 ≤ t := by unfold t; linarith
    have g : 0 ≤ gain D p ∧ gain D p ≤ 1.107 := by
        unfold gain
        rw [← div_eq_mul_inv]
        constructor
        · rw [← sub_le_iff_le_add', le_div_iff₀ d]
          linarith [h.means.now.1,h.means.past.2]
        rw [← le_sub_iff_add_le', div_le_iff₀ d]
        linarith [h.means.now.2,h.means.past.1]
    have b : 0 ≤ ell D p := mul_nonneg g.1 (logistic_mem _).1
    have u : 0 ≤ 2*p.m*D⁻¹ ∧ 2*p.m*D⁻¹ ≤ 0.214 := by
        rw [← div_eq_mul_inv, div_le_iff₀ d]
        exact ⟨div_nonneg (by linarith [h.means.now.1]) d.le, by linarith [h.means.now.2]⟩
    have j : ell D p ≤ 1.107 * exp (-(0.946*t)) := by
        apply mul_le_mul g.2 _ (logistic_mem _).1 (by norm_num)
        unfold Cloud.logistic
        refine (div_le_self (exp_pos _).le (le_add_of_nonneg_right (exp_pos _).le)).trans ?_
        apply exp_le_exp.mpr
        unfold t
        linarith
    have m : t * ell D p ≤ 2 := by
        rw [exp_neg, ← div_eq_mul_inv, le_div_iff₀ (exp_pos _)] at j
        nlinarith only [j,mul_le_mul_of_nonneg_right (Real.add_one_le_exp (0.946*t)) b,b]
    have e : ell D p ≤ 0.0003*exp (-(0.7*t)) := by
        have v' : exp (-(0.946*t)) ≤ 0.0002*exp (-(0.7*t)) := by
            refine le_trans (exp_le_exp.mpr (show -(0.946*t) ≤ -9 + -(0.7*t) by linarith)) ?_
            rw [exp_add]
            exact mul_le_mul_of_nonneg_right (by exp_bound) (exp_pos _).le
        linarith only [j, v',exp_pos (-(0.7*t))]
    have k : leftFloor r v t (cut t) ≤ 0 := by
        unfold leftFloor
        linarith only [mul_le_mul_of_nonneg_right f (mul_nonneg r₀ (sq_nonneg (cut t))),
            mul_nonneg r₀ (sq_nonneg (cut t)), mul_nonneg r₀ y, mul_nonneg v₀ y,
            mul_nonneg (mul_nonneg v₀ ht) (sq_nonneg (cut t))]
    have q₁ : -0.214*ell D p ≤ priceQ D 0 p := by
        unfold priceQ slide
        linarith only [mul_le_mul_of_nonneg_right u.2 b, sq_nonneg (ell D p)]
    have q₂ : t*priceQ D 0 p ≤ 2*ell D p := by
        unfold priceQ slide
        linarith only [mul_le_mul_of_nonneg_right m b, mul_nonneg ht (mul_nonneg u.1 b)]
    unfold t at *
    linarith only [k, b, e, exp_pos (-(0.7*(D*x))), mul_le_mul_of_nonneg_left q₁ r₀,
        mul_le_mul_of_nonneg_left q₂ v₀, mul_le_mul_of_nonneg_right hr.2 b,
        mul_le_mul_of_nonneg_right hv.2 b]

private def primitiveRate (D c : ℝ) (p : Coeff) (x : ℝ) :=
    exp (-(x^2/2)+ -c*x) * D * kernel p (c/D) (1/D^2) (D*x) (cut (D*x))

private theorem primitive_integral {D : ℝ} (d : 0 < D) (c : ℝ) (p : Coeff) :
        Integrable (primitiveRate D c p) ∧
        (∫ x in Ioi (0:ℝ), primitiveRate D c p x) = p.eval 0.5 := by
    let L (x : ℝ) := cut (D*x)
    have m : Moderate L := by
        apply (moderate_const 1).majorant (by unfold L cut; fun_prop)
        intro x
        unfold L cut
        rw [abs_of_pos (by positivity)]
        exact div_le_self zero_le_one (le_add_of_nonneg_right (exp_pos _).le)
    have e : Moderate (fun x => exp (-c*x)) := by
        simpa only [zero_add] using Lateral.Distant.Charge.exponential 0 (-c)
    have j (f : ℝ → ℝ) (hf : Moderate f) :
            Moderate (fun x => (phi 0)⁻¹ * exp (-c*x) * f x) :=
        ((moderate_const _).mul e).mul hf
    have eq (f : ℝ → ℝ) (x : ℝ) :
            phi x * ((phi 0)⁻¹ * exp (-c*x) * f x) = exp (-(x^2/2) + -c*x)*f x := by
        rw [phi_exp, exp_add]
        have := phi_pos 0
        field_simp
    let g x := D*kernel p (c/D) (1/D^2) (D*x) (L x)
    have mg : Moderate g := by unfold g kernel Coeff.eval Coeff.rate; fun_prop
    have i : Integrable (primitiveRate D c p) := by
        have h := Lateral.Budget.normal_int ((j g mg).integrable 0 1)
        simp_rw [eq] at h
        exact h.congr (.of_forall fun x => (mul_assoc _ _ _).symm)
    have l := Lateral.Budget.decay (j (fun x => p.eval (L x)) (by unfold Coeff.eval; fun_prop))
    simp_rw [eq (fun x => p.eval (L x))] at l
    have k (x : ℝ) (_ : x ∈ Ici 0) :
            HasDerivAt (fun y => -(exp (-(y^2/2) + -c*y)*p.eval (L y)))
                (primitiveRate D c p x) x := by
        have w := hasDerivAt_id' x
        have v : HasDerivAt L (-0.992*D*L x*(1-L x)) x := by
            have a := (((w.const_mul D).const_mul 0.992).neg)
            have u := (logistic_deriv (-(0.992*(D*x)))).comp x a
            simp only [Function.comp_def,Pi.neg_apply,logistic_cut_neg] at u
            apply u.congr_deriv
            unfold L
            ring
        have b : HasDerivAt (fun y => p.eval (L y))
                (p.rate (L x)*(-0.992*D*L x*(1-L x))) x := by
            apply ((((((v.const_mul p.b).const_add p.a).add ((v.pow 2).const_mul p.c)).add
                ((v.pow 3).const_mul p.d)).add ((v.pow 4).const_mul p.e)).add
                ((v.pow 5).const_mul p.f)).congr_deriv
            simp only [Coeff.rate]
            ring
        apply (((((w.pow 2).div_const 2).neg.add (w.const_mul (-c))).exp).mul b).neg.congr_deriv
        simp only [primitiveRate, kernel, L, Pi.add_apply, Pi.neg_apply, Pi.pow_apply]
        field_simp
        ring
    refine ⟨i, ?_⟩
    rw [integral_Ioi_of_hasDerivAt_of_tendsto' k i.integrableOn (by simpa using l.neg)]
    norm_num [L,cut]

private theorem combine_integrals {f g : ℝ → ℝ} (hf : IntegrableOn f (Ioi 0))
        (hg : IntegrableOn g (Ioi 0)) :
        let w x := if 0 < x then f x else g (-x)
        Integrable w ∧ (∫ x, w x) = (∫ x in Ioi (0:ℝ), f x) + ∫ x in Ioi (0:ℝ), g x := by
    intro w
    have a : EqOn w f (Ioi 0) := fun x hx => if_pos (mem_Ioi.mp hx)
    have r : IntegrableOn w (Ioi 0) := hf.congr_fun a.symm measurableSet_Ioi
    have s : IntegrableOn w (Iic 0) := by
        rw [integrableOn_Iic_iff_integrableOn_Iio]
        have h' := hg.comp_neg
        rw [neg_Ioi, neg_zero] at h'
        exact h'.congr_fun (fun x hx => (if_neg (not_lt.mpr (mem_Iio.mp hx).le)).symm)
            measurableSet_Iio
    constructor
    · apply integrableOn_univ.mp
      rw [← Iic_union_Ioi (a := (0:ℝ))]
      exact integrableOn_union.mpr ⟨s,r⟩
    have k := integral_comp_neg_Ioi 0 w
    rw [neg_zero] at k
    rw [← setIntegral_univ, ← Iic_union_Ioi (a := (0:ℝ)),
        setIntegral_union (disjoint_left.mpr fun x hx hy => (mem_Ioi.mp hy).not_ge (mem_Iic.mp hx))
            measurableSet_Ioi s r, setIntegral_congr_fun measurableSet_Ioi a, ← k, add_comm]
    congr 1
    apply setIntegral_congr_fun measurableSet_Ioi
    intro x hx
    simp [w,(mem_Ioi.mp hx).le]

private theorem at_cut {bonus : ℝ} {p q : Coeff} {r v t : ℝ}
        (s : Curve bonus p q r v) (ht : 0 ≤ t) :
        kernel p r v t (cut t) ≤ rightFloor r v t (cut t) + bonus*(r-0.38) ∧
        kernel q (-r) v t (cut t) ≤ leftFloor r v t (cut t) := by
    let a := 1+0.99*t+0.49*t^2+0.16*t^3
    have e : a ≤ exp (0.992*t) := by
        have h := Real.sum_le_exp_of_nonneg (show 0 ≤ 0.992*t by positivity) 4
        norm_num [Finset.sum_range_succ, Nat.factorial] at h
        unfold a
        linarith only [h, ht, sq_nonneg t, pow_nonneg ht 3]
    have h := s t (exp (0.992*t)-a) ht (sub_nonneg.mpr e)
    change kernel p r v t (1/(1+(a+(exp (0.992*t)-a)))) ≤ _ ∧ _ at h
    unfold cut
    simpa only [a, add_sub_cancel] using h

private theorem density_packet {D : ℝ} (d : 0 < D) (c u x : ℝ) (p : Profile) :
        phi x * (packet D c u x p).p =
        exp (-(x^2/2)+ -(c+u)*x)*D*(((c+u)/D+1/D^2*(D*x))*priceQ D u p - 2*(1/D^2)*ell D p) := by
    simp only [packet,factor,priceJ]
    rw [phi_exp,exp_add]
    have := phi_pos 0
    field_simp

private theorem extra_term {D c u x : ℝ} {p q : Profile} (hd : 8.4 ≤ D)
        (hc : 2.54 ≤ c) (hu : u ∈ Icc (0:ℝ) (0.107*D))
        (h : Site D (-x) p q) (hx : 0 ≤ x) :
        -(0.0001*exp (-(0.7*(D*x)))) ≤
            ((c+u)/D - 1/D^2*(D*x))*(2*(u/D)*ell D p) := by
    have d : 0 < D := by linarith
    have t := mul_nonneg d.le hx
    have u₀ : 0 ≤ u/D := div_nonneg hu.1 d.le
    have a : 0 ≤ gain D p ∧ gain D p ≤ 1.107 := by
        unfold gain
        rw [← div_eq_mul_inv]
        constructor
        · rw [← sub_le_iff_le_add', le_div_iff₀ d]
          linarith [h.means.now.1,h.means.past.2]
        rw [← le_sub_iff_add_le', div_le_iff₀ d]
        linarith [h.means.now.2,h.means.past.1]
    have b : 0 ≤ ell D p := mul_nonneg a.1 (logistic_mem _).1
    have v : 1/D^2 ≤ 0.0142 := (div_le_iff₀ (by positivity)).mpr (by nlinarith)
    have j : (21-D*x)*(1/D^2) ≤ (c+u)/D - 1/D^2*(D*x) := by
        field_simp
        nlinarith [hu.1]
    refine le_trans ?_ (mul_le_mul_of_nonneg_right j (by positivity))
    rcases le_or_gt (D*x) 21 with k | k
    · have := sub_nonneg.mpr k
      exact (neg_nonpos.mpr (by positivity)).trans (by positivity)
    have e : p.odds ≤ -(0.946*(D*x)) := by
        have o := h.odds
        rw [oddsCap, mul_neg] at o
        split at o
        · rw [uIcc_of_ge (by linarith)] at o
          linarith [o.2]
        linarith
    have m : ell D p ≤ 1.107 * exp (-(0.946*(D*x))) := by
        refine mul_le_mul a.2 ?_ (logistic_mem _).1 (by norm_num)
        unfold chance Cloud.logistic
        exact (div_le_self (exp_pos _).le
            (le_add_of_nonneg_right (exp_pos _).le)).trans (exp_le_exp.mpr e)
    have w : 90*(D*x-21) ≤ exp (0.246*(D*x)) := by
        have y := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (0.246*(D*x)-6))
            (exp_pos 6).le
        rw [← exp_add, show 6+(0.246*(D*x)-6) = 0.246*(D*x) by ring] at y
        linarith only [k,y,mul_le_mul_of_nonneg_right (show 400 ≤ exp 6 by exp_bound)
            (show 0 ≤ 0.246*(D*x)-6+1 by linarith)]
    have y := mul_le_mul_of_nonneg_right w (exp_pos (-(0.946*(D*x)))).le
    rw [← exp_add, show 0.246*(D*x) + -(0.946*(D*x)) = -(0.7*(D*x)) by ring] at y
    have l := mul_le_mul (mul_le_mul v ((div_le_iff₀ d).mpr hu.2) u₀ (by norm_num)) m b
        (by norm_num)
    linarith only [y, mul_le_mul_of_nonneg_left l (sub_nonneg.mpr k.le),
        exp_pos (-(0.7*(D*x)))]

private theorem bound_cut {D c u : ℝ} (hd : 8.4 ≤ D)
        (hc : c ∈ Icc 2.54 (0.38*D)) (hu : u ∈ Icc 0 (0.107*D)) :
        ∃ f : ℝ → ℝ, Integrable f ∧ 0.65 ≤ (∫ x, f x) ∧
            ∀ x m n, Site D x m n → f x ≤ phi x * (packet D c u x m).p := by
    have d : 0 < D := by linarith
    let C := c+u
    have hC : C ∈ Icc 2.54 (0.487*D) := by
        unfold C
        constructor <;> linarith [hc.1,hc.2,hu.1,hu.2]
    have r : C/D ∈ Icc (0:ℝ) 0.487 :=
        ⟨div_nonneg (by linarith [hC.1]) d.le, (div_le_iff₀ d).mpr hC.2⟩
    have v : 1/D^2 ∈ Icc (0:ℝ) 0.0142 :=
        ⟨by positivity, (div_le_iff₀ (by positivity)).mpr (by nlinarith)⟩
    have curves : ∃ (p q : Coeff) (bonus : ℝ), Curve bonus p q (C/D) (1/D^2) ∧
            0.651 ≤ p.eval 0.5 + q.eval 0.5 ∧ bonus*(C/D-0.38) ≤ C/D*(0.992*(u/D)) := by
        rcases le_total C (0.38*D) with l|l
        · obtain ⟨p,q,s,b⟩ := get_curve hd ⟨hC.1,l⟩
          refine ⟨p,q,0,s,b,?_⟩
          rw [zero_mul]
          exact mul_nonneg r.1 (mul_nonneg (by norm_num) (div_nonneg hu.1 d.le))
        have t := (le_div_iff₀ d).mpr l
        refine ⟨right6,left6,0.37,high_curve ⟨t,r.2⟩ v,
            by norm_num [right6,left6,Coeff.eval],?_⟩
        have y : C/D-0.38 ≤ u/D := by
            rw [sub_le_comm,← sub_div,div_le_iff₀ d]
            unfold C
            linarith [hc.2]
        linarith only [y, mul_le_mul_of_nonneg_right t (div_nonneg hu.1 d.le),
            div_nonneg hu.1 d.le]
    obtain ⟨p,q,bonus,s,value,extra⟩ := curves
    have a := primitive_integral d C p
    have b := primitive_integral d (-C) q
    have e : -0.2*D < 0 := by linarith
    have i := (integrableOn_exp_mul_Ioi e 0).const_mul (0.0002*D)
    let g x := primitiveRate D (-C) q x - 0.0002*D*exp ((-0.2*D)*x)
    have j : IntegrableOn g (Ioi 0) := b.1.integrableOn.sub i
    obtain ⟨i₀,h⟩ := combine_integrals a.1.integrableOn j
    refine ⟨_, i₀, ?_, ?_⟩
    · rw [h,a.2]
      unfold g
      rw [integral_sub b.1.integrableOn i, b.2, integral_const_mul, integral_exp_mul_Ioi e]
      rw [mul_zero, exp_zero]
      have eq : 0.0002*D*(-(1:ℝ)/(-0.2*D)) = 0.001 := by field_simp; ring
      rw [eq]
      linarith
    intro x m n k
    rw [density_packet d]
    have fix : priceQ D u m = priceQ D 0 m + 2*(u/D)*ell D m := by
        unfold priceQ slide
        rw [div_eq_mul_inv]
        ring
    rw [fix]
    split
    · rename_i hx
      have t := (mul_pos d hx).le
      have y : 0.496 ≤ ell D m := by
          have l : -38 ≤ D*x := by linarith
          have o := k.odds
          rw [oddsCap,if_pos l,uIcc_of_le (by linarith)] at o
          have z := logistic_increasing (show 0 ≤ m.odds by linarith [o.1])
          have m₀ : 0.5 ≤ chance m := by
              unfold chance Cloud.logistic
              norm_num [Cloud.logistic] at z
              linarith
          exact le_trans (by norm_num)
              (mul_le_mul (mean_caps hd k.means l).1 m₀ (by norm_num)
                  (by linarith [(mean_caps hd k.means l).1]))
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      apply (at_cut s t).1.trans
      have u₀ := div_nonneg hu.1 d.le
      have z := mul_nonneg (mul_nonneg v.1 t) (mul_nonneg u₀ (show 0 ≤ ell D m by linarith))
      unfold C at *
      linarith only [right_site hd k t r.1 v.1,extra,z,
          mul_le_mul_of_nonneg_left y (mul_nonneg r.1 u₀)]
    rename_i hx
    have z := neg_nonneg.mpr (not_lt.mp hx)
    have t := mul_nonneg d.le z
    have w := left_site (x := -x) (p := m) (q := n) hd (by simpa using k) t r v
    have l := extra_term (x := -x) (p := m) (q := n) hd hc.1 hu (by simpa using k) z
    have f : exp (-(x^2/2)+ -C*x)*exp (-(0.7*(D*(-x)))) ≤ exp ((-0.2*D)*(-x)) := by
        rw [← exp_add]
        exact exp_le_exp.mpr (by linarith only [sq_nonneg x, mul_le_mul_of_nonneg_right hC.2 z,t])
    unfold g primitiveRate
    change _ ≤ exp (-(x^2/2)+ -C*x)*D*((C/D+_)*_ - _)
    rw [neg_sq,neg_neg,neg_div, mul_neg C, neg_mul C]
    have m₁ := mul_le_mul_of_nonneg_left (add_le_add
        ((sub_le_sub_right (at_cut s t).2 (0.0001*exp (-(0.7*(D*(-x)))))).trans w) l)
        (show 0 ≤ exp (-(x^2/2)+ -C*x)*D by positivity)
    rw [neg_mul C] at m₁ f
    unfold C at *
    linarith only [m₁, mul_le_mul_of_nonneg_left f d.le]

private def attenuate (t : ℝ) := 1/(1+exp (1.0043*t))

private theorem attenuate_bounds {t : ℝ} (ht : 0 ≤ t) :
        0 ≤ attenuate t ∧ attenuate t ≤ 0.5 := by
    unfold attenuate
    refine ⟨by positivity, (div_le_iff₀ (by positivity)).mpr ?_⟩
    linarith only [ht,Real.add_one_le_exp (1.0043*t)]

private theorem front_upper {D c x : ℝ} {p q : Profile} (hd : 8.4 ≤ D)
        (hc : c ∈ Icc 2.54 (0.38*D)) (h : Site D x p q) (hx : 0 ≤ x) :
        priceJ D c 0 x p ≤ (c+x)*(1.009-1.23*attenuate (D*x)) := by
    have d : 0 < D := by linarith
    have ht := mul_nonneg d.le hx
    have a : -38 ≤ D*x := by linarith
    have o := h.odds
    rw [oddsCap, if_pos a, uIcc_of_le (by linarith)] at o
    have l : chance p ≤ 1-attenuate (D*x) := by
        refine (logistic_increasing o.2).trans_eq ?_
        unfold Cloud.logistic attenuate
        field_simp
        ring
    have j : gain D p ≤ 1.0043 := by
        have b := (le_div_iff₀ d).mp (show p.m ≤ 0.30/D from (h.means.near a).1)
        unfold gain
        rw [← div_eq_mul_inv,← le_sub_iff_add_le',div_le_iff₀ d]
        apply le_of_mul_le_mul_right _ d
        nlinarith [mul_nonneg h.means.past.1 d.le]
    have e : ell D p ≤ 1.0043*(1-attenuate (D*x)) :=
        mul_le_mul j l (logistic_mem _).1 (by norm_num)
    have g := mean_caps hd h.means a
    have b : 0 ≤ ell D p := mul_nonneg (by linarith [g.1]) (logistic_mem _).1
    have k := attenuate_bounds ht
    have u : priceQ D 0 p ≤ 1.009-1.23*attenuate (D*x) := by
        unfold priceQ slide
        linarith only [pow_le_pow_left₀ b e 2,mul_nonneg g.2.2.1 b, k.1,
            mul_le_mul_of_nonneg_right k.2 k.1]
    unfold priceJ
    rw [add_zero]
    exact (sub_le_self _ (by positivity)).trans
        (mul_le_mul_of_nonneg_left u (by linarith [hc.1]))

private theorem back_upper {D c x : ℝ} {p q : Profile} (hd : 8.4 ≤ D)
        (hc : c ∈ Icc 2.54 (0.38*D)) (h : Site D (-x) p q) (hx : 0 ≤ x) :
        exp (2*c*x)*priceJ D c 0 (-x) p ≤ (c+x)*(0.001+1.23*attenuate (D*x)) := by
    have d : 0 < D := by linarith
    have hc₀ : 0 < c := by linarith [hc.1]
    have ht := mul_nonneg d.le hx
    let t := D*x
    have o := h.odds
    have j : p.odds ≤ -(0.946*t) := by
        unfold t
        rw [oddsCap, mul_neg] at o
        split at o
        · rw [uIcc_of_ge (by linarith)] at o
          linarith [o.2]
        linarith
    have k : chance p ≤ 1/(1+exp (0.946*t)) := by
        refine (logistic_increasing j).trans_eq ?_
        unfold Cloud.logistic
        rw [exp_neg]
        field_simp
        ring
    have a : 0 ≤ gain D p ∧ gain D p ≤ 1.107 := by
        unfold gain
        rw [← div_eq_mul_inv]
        constructor
        · rw [← sub_le_iff_le_add', le_div_iff₀ d]
          linarith [h.means.now.1,h.means.past.2]
        rw [← le_sub_iff_add_le', div_le_iff₀ d]
        linarith [h.means.now.2,h.means.past.1]
    have b : 0 ≤ ell D p := mul_nonneg a.1 (logistic_mem _).1
    have e : ell D p ≤ 1.107/(1+exp (0.946*t)) := by
        rw [← mul_one_div]
        exact mul_le_mul a.2 k (logistic_mem _).1 (by norm_num)
    have cx : 2*c*x ≤ 0.76*t := by unfold t; linarith [mul_le_mul_of_nonneg_right hc.2 hx]
    have u : exp (2*c*x)*ell D p^2 ≤ 1.23*attenuate t := by
        refine (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ b e 2) (exp_pos _).le).trans ?_
        unfold attenuate
        field_simp
        have h₁ := exp_le_exp.mpr (show 2*c*x ≤ 0.946*t by unfold t at *; linarith)
        have h₂ := exp_le_exp.mpr (show 2*c*x+1.0043*t ≤ 0.946*t+0.946*t by
            unfold t at *; linarith)
        rw [exp_add, exp_add (0.946*t)] at h₂
        rw [mul_comm t 1.0043]
        linarith only [h₁,h₂, exp_pos (0.946*t),sq_nonneg (exp (0.946*t))]
    have y : 0 ≤ 2*p.m*D⁻¹ ∧ 2*p.m*D⁻¹ ≤ 0.214 := by
        rw [← div_eq_mul_inv, div_le_iff₀ d]
        exact ⟨div_nonneg (by linarith [h.means.now.1]) d.le,by linarith [h.means.now.2]⟩
    have z : exp (2*c*x)*(x-c)*(2*p.m*D⁻¹)*ell D p ≤ (c+x)*0.001 := by
        rcases le_or_gt x c with g|g
        · exact (mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg
              (mul_nonpos_of_nonneg_of_nonpos (exp_pos _).le (sub_nonpos.mpr g)) y.1) b).trans
              (by positivity)
        have et : t-21 ≤ 0.08 * exp (0.946*t-2*c*x) := by
            have h' : 21 ≤ t := by unfold t; nlinarith [hc.1]
            have v := mul_le_mul_of_nonneg_left
                (Real.add_one_le_exp (0.186*t-4.9)) (exp_pos 4.9).le
            rw [← exp_add, show 4.9+(0.186*t-4.9) = 0.186*t by ring] at v
            have r := exp_le_exp.mpr (show 0.186*t ≤ 0.946*t-2*c*x by linarith)
            have m : 100 ≤ exp 4.9 := by exp_bound
            linarith only [v,r,h', mul_le_mul_of_nonneg_right m
                (show 0 ≤ 0.186*t-4.9+1 by linarith)]
        rw [exp_sub, ← mul_div_assoc, le_div_iff₀ (exp_pos _)] at et
        have t₀ : 21 ≤ c*D := by nlinarith [hc.1]
        have t₁ : exp (2*c*x)*(x-c)*D ≤ 0.08*exp (0.946*t) := by
            unfold t at *
            linarith only [et, mul_le_mul_of_nonneg_left t₀ (exp_pos (2*c*x)).le]
        have v := (le_div_iff₀ (by positivity)).mp e
        have w := mul_le_mul_of_nonneg_right t₁ b
        have n : 0 ≤ exp (2*c*x)*(x-c)*D*ell D p := by
            have := sub_pos.mpr g
            positivity
        apply le_of_mul_le_mul_right _ d
        linarith only [w,v,b,mul_le_mul_of_nonneg_left y.2 n,t₀,ht]
    unfold priceJ priceQ slide
    unfold t at *
    linarith only [mul_le_mul_of_nonneg_left u (add_pos_of_pos_of_nonneg hc₀ hx).le,z,
        mul_nonneg (exp_pos (2*c*x)).le (mul_nonneg hx (sq_nonneg (ell D p))),
        mul_nonneg (exp_pos (2*c*x)).le (mul_nonneg (inv_nonneg.mpr d.le) b)]

private theorem pair_upper {D c : ℝ} (hd : 8.4 ≤ D) (hc : c ∈ Icc 2.54 (0.38*D)) :
        ∃ f : ℝ → ℝ, Integrable f ∧ (∫ x, f x) = 1.01 ∧
            ∀ x m n, Site D x m n → phi x * (packet D c 0 x m).j ≤ f x := by
    have d : 0 < D := by linarith
    let g x := exp (-(x^2/2)+ -c*x)*(c+x)
    have j := primitive_integral d c ⟨1,0,0,0,0,0⟩
    have e : primitiveRate D c ⟨1,0,0,0,0,0⟩ = g := by
        funext x
        simp [primitiveRate,kernel,Coeff.eval,Coeff.rate,g]
        field_simp
    rw [e] at j
    let a x := g x*(0.001+1.23*attenuate (D*x))
    have i : IntegrableOn a (Ioi 0) := by
        refine (j.1.integrableOn (s := Ioi 0)).mono'
            (by unfold a g attenuate; fun_prop) ?_
        filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
        have x₀ := mem_Ioi.mp hx
        have q := attenuate_bounds (mul_pos d x₀).le
        have g₀ : 0 ≤ g x := mul_nonneg (exp_pos _).le (by linarith [hc.1])
        rw [Real.norm_eq_abs,abs_of_nonneg (show 0 ≤ a x from mul_nonneg g₀ (by linarith [q.1]))]
        exact mul_le_of_le_one_right g₀ (by linarith [q.2])
    let b x := 1.01*g x - a x
    have k : IntegrableOn b (Ioi 0) := (j.1.integrableOn.const_mul _).sub i
    obtain ⟨r,h⟩ := combine_integrals k i
    refine ⟨_,r,?_,?_⟩
    · rw [h]
      unfold b
      rw [integral_sub (j.1.integrableOn.const_mul _) i, integral_const_mul, j.2]
      norm_num [Coeff.eval]
    intro x m n w
    have eq : phi x * (packet D c 0 x m).j =
            exp (-(x^2/2)+ -c*x)*priceJ D c 0 x m := by
        simp only [packet, factor, add_zero]
        rw [phi_exp,exp_add]
        have := phi_pos 0
        field_simp
    rw [eq]
    split
    · rename_i hx
      unfold b a g
      linarith only [mul_le_mul_of_nonneg_left (front_upper hd hc w hx.le)
          (exp_pos (-(x^2/2)+ -c*x)).le]
    rename_i hx
    have y := back_upper (x := -x) (p := m) (q := n) hd hc
        (by simpa using w) (neg_nonneg.mpr (not_lt.mp hx))
    unfold a g
    have z := mul_le_mul_of_nonneg_left y (exp_pos (-((-x)^2/2)+ -c*(-x))).le
    rw [← mul_assoc, ← exp_add, show -((-x)^2/2)+ -c*(-x)+2*c*(-x) = -(x^2/2)+ -c*x by ring,
        neg_neg, ← mul_assoc _ (c+-x)] at z
    exact z

theorem tests_weight : ∀ D c u, 8.4 ≤ D → c ∈ Icc 2.54 (0.38*D) →
        u ∈ Icc 0 (0.107*D) → ∀ a p q, Support D c u a p q →
        p.j ∈ Icc (0.65:ℝ) 1.01 := by
    intro D c u hd hc _ a p q h
    constructor
    · obtain ⟨f,i,lo,hf⟩ := bound_cut hd hc (u := 0)
          ⟨le_rfl,mul_nonneg (by norm_num) (by linarith)⟩
      obtain ⟨j,e⟩ := normalized (f := fun x => -f x) i.neg
      have y := support_bound (h ⟨0,-1,0⟩ ⟨0,0,0⟩) j (by
          rintro x _ ⟨m,n,k,rfl⟩
          rw [le_div_iff₀ (phi_pos _)]
          simp only [Packet.dot,readings,zero_mul,add_zero,zero_add,neg_one_mul]
          have z : f x ≤ phi x * (packet D c 0 x m).j := hf x m n k
          linarith only [z])
      rw [e, integral_neg] at y
      simp only [Packet.dot, zero_mul, add_zero, zero_add, neg_one_mul] at y
      linarith
    obtain ⟨f,i,up,hf⟩ := pair_upper hd hc
    obtain ⟨j,e⟩ := normalized i
    have y := support_bound (h ⟨0,1,0⟩ ⟨0,0,0⟩) j (by
        rintro x _ ⟨m,n,k,rfl⟩
        rw [le_div_iff₀ (phi_pos _)]
        simp only [Packet.dot,readings,zero_mul,add_zero,zero_add,one_mul]
        linarith only [hf x m n k])
    simpa only [e,up,Packet.dot,zero_mul,add_zero,zero_add,one_mul] using y

/- Bound the negative of the displaced weight from below. The faster
logistic decay on the positive half-line uses a rescaled primitive.
The cap changes slope at r = 0.112, giving two interpolation intervals. -/

private def highKernel (p : Coeff) (r v t L : ℝ) :=
    (r+v*t)*p.eval L + 1.0043*L*(1-L)*p.rate L

private def cap (r : ℝ) := min (2*r) 0.224

private def Major (p q : Coeff) (r v U : ℝ) :=
    ∀ t w : ℝ, 0 ≤ t → 0 ≤ w →
        let L := 1/(1+(1+0.99*t+0.49*t^2+0.16*t^3+w))
        highKernel p r v t L + (r+v*t)*((1-L)^2+U*(1-L)) ≤ 0 ∧
        kernel q (-r) v t L + r*(L^2+U*L)+0.0086*v*t*L ≤ 0

private def top₀ : Coeff := ⟨-1.05,0,0,0,0,0⟩
private def bottom₀ : Coeff := ⟨0,-0.01,0,0,0,0⟩
private def top₁ : Coeff := ⟨-1.22401,0.2231371,0.0528446,0.00354,0.094754,0⟩
private def bottom₁ : Coeff := ⟨0,-0.0285191,-0.0749364,-0.0519113,-0.082528,0⟩
private def top₂ : Coeff := ⟨-1.22401,0.726271,0.0971285,0.020086,0.1242599,0⟩
private def bottom₂ : Coeff := ⟨0,-0.2160258,-0.4684621,-0.3734179,-0.7423476,0⟩

private theorem up_zero (v : ℝ) (hv : 0 ≤ v) : Major top₀ bottom₀ 0 v 0 := by
    intro t w ht hw
    simp only [kernel,highKernel,Coeff.eval,Coeff.rate,top₀,bottom₀]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem up00 : Major top₁ bottom₁ 0.112 0 0.224 := by
    intro t w ht hw
    simp only [kernel,highKernel,Coeff.eval,Coeff.rate,top₁,bottom₁]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem up01 : Major top₁ bottom₁ 0.112 0.0142 0.224 := by
    intro t w ht hw
    simp only [kernel,highKernel,Coeff.eval,Coeff.rate,top₁,bottom₁]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem up10 : Major top₂ bottom₂ 0.487 0 0.224 := by
    intro t w ht hw
    simp only [kernel,highKernel,Coeff.eval,Coeff.rate,top₂,bottom₂]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem up11 : Major top₂ bottom₂ 0.487 0.0142 0.224 := by
    intro t w ht hw
    simp only [kernel,highKernel,Coeff.eval,Coeff.rate,top₂,bottom₂]
    constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private theorem Major.vertical {p q : Coeff} {r U v : ℝ}
        (k : Major p q r 0 U) (j : Major p q r 0.0142 U) (hv : v ∈ Icc (0:ℝ) 0.0142) :
        Major p q r v U := by
    intro t w ht hw L
    obtain ⟨a,b⟩ := k t w ht hw
    obtain ⟨e,f⟩ := j t w ht hw
    have l := sub_nonneg.mpr hv.2
    constructor
    · have h := add_le_add (mul_le_mul_of_nonneg_left a l) (mul_le_mul_of_nonneg_left e hv.1)
      unfold L highKernel at *
      linarith only [h]
    have h := add_le_add (mul_le_mul_of_nonneg_left b l) (mul_le_mul_of_nonneg_left f hv.1)
    unfold L kernel at *
    linarith only [h]

private def blend (x : ℝ) (p q : Coeff) : Coeff :=
    ⟨(1-x)*p.a+x*q.a,(1-x)*p.b+x*q.b,(1-x)*p.c+x*q.c,
     (1-x)*p.d+x*q.d,(1-x)*p.e+x*q.e,(1-x)*p.f+x*q.f⟩

private theorem blend_eval (x : ℝ) (p q : Coeff) (L : ℝ) :
        (blend x p q).eval L = (1-x)*p.eval L+x*q.eval L := by
    unfold Coeff.eval blend
    dsimp
    ring

private theorem blend_rate (x : ℝ) (p q : Coeff) (L : ℝ) :
        (blend x p q).rate L = (1-x)*p.rate L+x*q.rate L := by
    unfold Coeff.rate blend
    dsimp
    ring

private def Upper (r v U : ℝ) :=
    ∃ p q : Coeff, Major p q r v U ∧ -1.149 ≤ p.eval 0.5 + q.eval 0.5

private theorem interpolate {p q P Q : Coeff} {r s U V v x : ℝ} (h : Major p q r v U)
        (j : Major P Q s v V) (hr : r ≤ s) (hx : x ∈ Icc (0:ℝ) 1)
        (a : -1.149 ≤ p.eval 0.5 + q.eval 0.5) (b : -1.149 ≤ P.eval 0.5 + Q.eval 0.5)
        (k : ∀ L ∈ Icc (0:ℝ) 0.5, 0 ≤ P.eval L-p.eval L+(V-U)*(1-L) ∧
            0 ≤ q.eval L-Q.eval L+(V-U)*L) :
        Upper ((1-x)*r+x*s) v ((1-x)*U+x*V) := by
    have w := sub_nonneg.mpr hx.2
    refine ⟨blend x p P, blend x q Q, ?_, ?_⟩
    · intro t y ht hy L
      have l : L ∈ Icc (0:ℝ) 0.5 := by
          have m : 1 ≤ 1+0.99*t+0.49*t^2+0.16*t^3+y := by
              linarith [sq_nonneg t,pow_nonneg ht 3]
          unfold L
          exact ⟨by positivity,(div_le_iff₀ (by positivity)).mpr (by linarith)⟩
      obtain ⟨m,n⟩ := k L l
      have t₀ := mul_nonneg (mul_nonneg w hx.1) (sub_nonneg.mpr hr)
      obtain ⟨h₁,h₂⟩ := h t y ht hy
      obtain ⟨j₁,j₂⟩ := j t y ht hy
      constructor
      · have c := add_le_add (mul_le_mul_of_nonneg_left h₁ w) (mul_le_mul_of_nonneg_left j₁ hx.1)
        unfold highKernel at c ⊢
        rw [blend_eval, blend_rate]
        unfold L at *
        linarith only [c,mul_nonneg t₀ m]
      have c := add_le_add (mul_le_mul_of_nonneg_left h₂ w) (mul_le_mul_of_nonneg_left j₂ hx.1)
      unfold kernel at c ⊢
      rw [blend_eval, blend_rate]
      unfold L at *
      linarith only [c,mul_nonneg t₀ n]
    rw [blend_eval,blend_eval]
    linarith only [mul_le_mul_of_nonneg_left a w,mul_le_mul_of_nonneg_left b hx.1]

private theorem get_upper {r v : ℝ} (hr : r ∈ Icc (0:ℝ) 0.487)
        (hv : v ∈ Icc (0:ℝ) 0.0142) : Upper r v (cap r) := by
    have a := up00.vertical up01 hv
    have b := up10.vertical up11 hv
    unfold cap
    rcases le_total r 0.112 with h|h
    · rw [min_eq_left (by linarith)]
      let x := r/0.112
      have l : x ∈ Icc (0:ℝ) 1 := by
          exact ⟨div_nonneg hr.1 (by norm_num),(div_le_one (by norm_num)).mpr h⟩
      have j := interpolate (up_zero v hv.1) a (by norm_num) l
          (by norm_num [top₀,bottom₀,Coeff.eval]) (by norm_num [top₁,bottom₁,Coeff.eval])
          (by
              intro y hy
              have t := hy.1
              simp only [top₀,bottom₀,top₁,bottom₁,Coeff.eval]
              constructor <;> linarith only [t,hy.2,sq_nonneg y,pow_nonneg t 3,pow_nonneg t 4])
      rwa [show (1-x)*0+x*0.112 = r by unfold x; ring,
          show (1-x)*0+x*0.224 = 2*r by unfold x; ring] at j
    rw [min_eq_right (by linarith)]
    let x := (r-0.112)/0.375
    have l : x ∈ Icc (0:ℝ) 1 := by
        exact ⟨div_nonneg (sub_nonneg.mpr h) (by norm_num),
            (div_le_one (by norm_num)).mpr (by linarith [hr.2])⟩
    have j := interpolate a b (by norm_num) l
        (by norm_num [top₁,bottom₁,Coeff.eval]) (by norm_num [top₂,bottom₂,Coeff.eval])
        (by
            intro y hy
            have t := hy.1
            simp only [top₁,bottom₁,top₂,bottom₂,Coeff.eval]
            constructor <;> linarith only [t,sq_nonneg y,pow_nonneg t 3,pow_nonneg t 4])
    rwa [show (1-x)*0.112+x*0.487 = r by unfold x; ring,
        show (1-x)*0.224+x*0.224 = 0.224 by ring] at j

private theorem upper_price {D c u x : ℝ} {p : Profile} (hd : 8.4 ≤ D)
        (hc : 2.54 ≤ c) (hu : u ∈ Icc 0 (0.107*D)) (h : Means D x p.m p.n)
        (hx : -38 ≤ D*x) {H : ℝ} (hh : chance p ≤ H) :
        priceQ D u p ≤ H^2+cap ((c+u)/D)*H ∧
        -(0.0086*H) ≤ priceQ D u p ∧ 0 ≤ ell D p := by
    have d : 0 < D := by linarith
    obtain ⟨g,j,_,m⟩ := mean_caps hd h hx
    have y : 0 ≤ chance p := (logistic_mem _).1
    have z := (logistic_mem p.odds).2
    have e : 0 ≤ ell D p := mul_nonneg (by linarith) y
    have a : 0 ≤ u/D := div_nonneg hu.1 d.le
    have b : u/D ≤ 0.107 := (div_le_iff₀ d).mpr hu.2
    have l : gain D p ≤ 1+0.30*(1/D^2) := by
        unfold gain
        field_simp
        linarith only [(le_div_iff₀ d).mp (h.near hx).1, mul_nonneg h.past.1 d.le]
    have v : 1/D^2 ≤ 0.0142 := (div_le_iff₀ (by positivity)).mpr (by nlinarith)
    have s : 0 ≤ 1/D^2 := by positivity
    have k : gain D p * chance p ≤ H + 0.30*(1/D^2)*H := by
        rw [← one_add_mul]
        exact mul_le_mul l hh y (by positivity)
    have u₁ : 2*(u/D) + 0.67*(1/D^2) ≤ cap ((c+u)/D) := by
        apply le_min
        · field_simp
          nlinarith
        linarith
    have n : 0 ≤ H := y.trans hh
    have t : ell D p ≤ 1.005*H := mul_le_mul j hh y (by norm_num)
    have o : ell D p^2 ≤ H^2 + 0.602*(1/D^2)*H := by
        have p₁ : ell D p - chance p ≤ 0.30*(1/D^2)*H := by
            unfold ell
            linarith only [mul_le_mul_of_nonneg_right l y,
                mul_le_mul_of_nonneg_left hh s]
        have p₂ : ell D p + chance p ≤ 2.005 := by
            unfold chance at *
            unfold ell chance
            nlinarith only [mul_le_mul_of_nonneg_right j y,z]
        linarith only [mul_le_mul_of_nonneg_right p₁ (add_nonneg e y),
            mul_le_mul_of_nonneg_right p₂ (mul_nonneg s n),pow_le_pow_left₀ y hh 2,
            mul_nonneg s n]
    refine ⟨?_, ?_, e⟩
    · have m₀ : 0 ≤ p.m := h.now.1
      have k₁ : ell D p - H ≤ 0.30*(1/D^2)*H := by unfold ell; linarith
      unfold priceQ slide
      rw [sub_mul, ← div_eq_mul_inv]
      linarith only [o, mul_le_mul_of_nonneg_left k₁ a, mul_le_mul_of_nonneg_right b
          (mul_nonneg s n), mul_le_mul_of_nonneg_right u₁ n, mul_nonneg s n,
          mul_nonneg (mul_nonneg m₀ (inv_nonneg.mpr d.le)) e]
    unfold priceQ slide
    rw [sub_mul, ← div_eq_mul_inv]
    linarith only [sq_nonneg (ell D p), mul_nonneg a e, mul_le_mul_of_nonneg_right m e,t,n]

private theorem upper_left {D c u x : ℝ} {p q : Profile} (hd : 8.4 ≤ D)
        (hc : c ∈ Icc 2.54 (0.38*D)) (hu : u ∈ Icc 0 (0.107*D))
        (h : Site D (-x) p q) (hx : 0 ≤ x) :
        let r := (c+u)/D
        let v := 1/D^2
        let t := D*x
        let L := cut t
        (r-v*t)*priceQ D u p - 2*v*ell D p ≤
            r*(L^2+cap r*L)+0.0086*v*t*L+0.0001*exp (-(0.7*t)) := by
    intro r v t L
    have d : 0 < D := by linarith
    have ht := mul_nonneg d.le hx
    have r₀ : 0 ≤ r := div_nonneg (by linarith [hc.1,hu.1]) d.le
    have v₀ : 0 ≤ v := by unfold v; positivity
    have y : 0 ≤ L := (cut_bounds ht).1
    have o := h.odds
    rw [oddsCap] at o
    split at o
    · rename_i i
      rw [uIcc_of_ge (by rw [mul_neg]; linarith),mul_neg,mul_neg,mul_neg] at o
      have k : chance p ≤ L := (logistic_increasing o.2).trans_eq logistic_cut_neg
      have e := upper_price hd hc.1 hu h.means i k
      unfold r t L at *
      linarith only [mul_le_mul_of_nonneg_left e.1 r₀,
          mul_le_mul_of_nonneg_left e.2.1 (mul_nonneg v₀ ht), mul_nonneg v₀ e.2.2,
          exp_pos (-(0.7*(D*x)))]
    rename_i i
    rw [mul_neg] at i o
    have f : 38 ≤ t := by unfold t; linarith
    have a : 0 ≤ gain D p ∧ gain D p ≤ 1.107 := by
        unfold gain
        rw [← div_eq_mul_inv]
        constructor
        · rw [← sub_le_iff_le_add', le_div_iff₀ d]
          linarith [h.means.now.1,h.means.past.2]
        rw [← le_sub_iff_add_le', div_le_iff₀ d]
        linarith [h.means.now.2,h.means.past.1]
    have b : 0 ≤ ell D p := mul_nonneg a.1 (logistic_mem _).1
    have m : ell D p ≤ 1.107 * exp (-(0.946*t)) := by
        refine mul_le_mul a.2 ?_ (logistic_mem _).1 (by norm_num)
        unfold chance Cloud.logistic
        refine (div_le_self (exp_pos _).le
            (le_add_of_nonneg_right (exp_pos _).le)).trans (exp_le_exp.mpr ?_)
        unfold t
        linarith
    have e : ell D p ≤ 0.00012*exp (-(0.7*t)) := by
        have k : exp (-(0.946*t)) ≤ 0.0001*exp (-(0.7*t)) := by
            have j : -(0.946*t) ≤ -9.3+ -(0.7*t) := by linarith
            refine le_trans (exp_le_exp.mpr j) ?_
            rw [exp_add]
            exact mul_le_mul_of_nonneg_right (by exp_bound) (exp_pos _).le
        linarith only [k,m,exp_pos (-(0.7*t))]
    have g : t * ell D p ≤ 0.005 * exp (-(0.7*t)) := by
        have e₁ : 250*t ≤ exp (0.246*t) := by
            have j := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (0.246*t-9.3))
                (exp_pos 9.3).le
            rw [← exp_add, show 9.3+(0.246*t-9.3) = 0.246*t by ring] at j
            linarith only [j, f, mul_le_mul_of_nonneg_right (show 10000 ≤ exp 9.3 by exp_bound)
                (show 0 ≤ 0.246*t-9.3+1 by linarith)]
        have j := mul_le_mul_of_nonneg_right e₁ (exp_pos (-(0.946*t))).le
        rw [← exp_add, show 0.246*t + -(0.946*t) = -(0.7*t) by ring] at j
        linarith only [j, mul_le_mul_of_nonneg_left m (show 0 ≤ t by linarith),exp_pos (-(0.7*t))]
    have e₁ : ell D p ≤ 1 := by
        have l := exp_le_exp.mpr (show -(0.7*t) ≤ 0 by linarith)
        rw [exp_zero] at l
        linarith
    have j : -0.214 ≤ 2*slide D u p ∧ 2*slide D u p ≤ 0.214 := by
        unfold slide
        rw [← div_eq_mul_inv, ← mul_div_assoc, le_div_iff₀ d, div_le_iff₀ d]
        constructor <;> linarith [hu.1,hu.2,h.means.now.1,h.means.now.2]
    have z₁ : priceQ D u p ≤ 1.214*ell D p := by
        unfold priceQ
        linarith only [mul_le_mul_of_nonneg_right j.2 b, mul_le_mul_of_nonneg_right e₁ b]
    have z₂ : -0.214*ell D p ≤ priceQ D u p := by
        unfold priceQ
        linarith only [mul_le_mul_of_nonneg_right j.1 b,sq_nonneg (ell D p)]
    have r₁ : r ≤ 0.487 := (div_le_iff₀ d).mpr (by linarith [hc.2,hu.2])
    have v₁ : v ≤ 0.0142 := (div_le_iff₀ (by positivity)).mpr (by nlinarith)
    have t₀ : 0 ≤ t := ht
    have i₁ : 0 ≤ r*(L^2+cap r*L)+0.0086*v*t*L := by unfold cap; positivity
    linarith only [mul_le_mul_of_nonneg_left z₁ r₀,mul_le_mul_of_nonneg_right r₁ b,
        mul_le_mul_of_nonneg_left z₂ (mul_nonneg v₀ t₀),
        mul_le_mul_of_nonneg_right v₁ (mul_nonneg t₀ b), i₁, mul_nonneg v₀ b,
        e,g,exp_pos (-(0.7*t))]

private theorem at_major {p q : Coeff} {r v U t : ℝ} (s : Major p q r v U) (ht : 0 ≤ t) :
        highKernel p r v t (attenuate t) + (r+v*t)*((1-attenuate t)^2+U*(1-attenuate t)) ≤ 0 ∧
        kernel q (-r) v t (cut t) + r*((cut t)^2+U*cut t)+0.0086*v*t*cut t ≤ 0 := by
    let a := 1+0.99*t+0.49*t^2+0.16*t^3
    have e : a ≤ exp (0.992*t) := by
        have h := Real.sum_le_exp_of_nonneg (show 0 ≤ 0.992*t by positivity) 4
        norm_num [Finset.sum_range_succ, Nat.factorial] at h
        unfold a
        linarith only [h, ht, sq_nonneg t, pow_nonneg ht 3]
    have f := e.trans (exp_le_exp.mpr (show 0.992*t ≤ 1.0043*t by linarith))
    constructor
    · simpa only [attenuate,a,add_sub_cancel] using (s t _ ht (sub_nonneg.mpr f)).1
    simpa only [cut,a,add_sub_cancel] using (s t _ ht (sub_nonneg.mpr e)).2

private theorem high_rate {D : ℝ} (d : 0 < D) (C : ℝ) (p : Coeff) (x : ℝ) :
        primitiveRate (1.0043*D/0.992) C p x =
        exp (-(x^2/2)+ -C*x)*D * highKernel p (C/D) (1/D^2) (D*x) (attenuate (D*x)) := by
    unfold primitiveRate kernel highKernel
    rw [show cut (1.0043*D/0.992*x) = attenuate (D*x) by
        unfold cut attenuate
        rw [show 0.992*(1.0043*D/0.992*x) = 1.0043*(D*x) by ring]]
    field_simp

private theorem bound_major {D c u : ℝ} (hd : 8.4 ≤ D)
        (hc : c ∈ Icc 2.54 (0.38*D)) (hu : u ∈ Icc 0 (0.107*D)) :
        ∃ f : ℝ → ℝ, Integrable f ∧ -1.15 ≤ (∫ x, f x) ∧
            ∀ x m n, Site D x m n → f x ≤ -(phi x * (packet D c u x m).p) := by
    have d : 0 < D := by linarith
    let C := c+u
    have hC : C ∈ Icc 2.54 (0.487*D) := by
        unfold C
        constructor <;> linarith [hc.1,hc.2,hu.1,hu.2]
    have r : C/D ∈ Icc (0:ℝ) 0.487 :=
        ⟨div_nonneg (by linarith [hC.1]) d.le, (div_le_iff₀ d).mpr hC.2⟩
    have v : 1/D^2 ∈ Icc (0:ℝ) 0.0142 :=
        ⟨by positivity, (div_le_iff₀ (by positivity)).mpr (by nlinarith)⟩
    obtain ⟨p,q,s,value⟩ := get_upper r v
    have a := primitive_integral (show 0 < 1.0043*D/0.992 by positivity) C p
    have b := primitive_integral d (-C) q
    have e : -0.2*D < 0 := by linarith
    have i := (integrableOn_exp_mul_Ioi e 0).const_mul (0.0002*D)
    let g x := primitiveRate D (-C) q x - 0.0002*D*exp ((-0.2*D)*x)
    have j : IntegrableOn g (Ioi 0) := b.1.integrableOn.sub i
    obtain ⟨i₀,h⟩ := combine_integrals a.1.integrableOn j
    refine ⟨_, i₀, ?_, ?_⟩
    · rw [h,a.2]
      unfold g
      rw [integral_sub b.1.integrableOn i, b.2, integral_const_mul, integral_exp_mul_Ioi e]
      rw [mul_zero, exp_zero]
      have eq : 0.0002*D*(-(1:ℝ)/(-0.2*D)) = 0.001 := by field_simp; ring
      rw [eq]
      linarith
    intro x m n k
    rw [density_packet d]
    split
    · rename_i hx
      rw [high_rate d]
      have ht := (mul_pos d hx).le
      have a₀ : -38 ≤ D*x := by linarith
      have o := k.odds
      rw [oddsCap, if_pos a₀, uIcc_of_le (by linarith)] at o
      have l : chance m ≤ 1-attenuate (D*x) := by
          refine (logistic_increasing o.2).trans_eq ?_
          unfold Cloud.logistic attenuate
          field_simp
          ring
      have y := upper_price hd hc.1 hu k.means a₀ l
      rw [← mul_neg]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      unfold C at *
      linarith only [(at_major s ht).1,
          mul_le_mul_of_nonneg_left y.1 (add_nonneg r.1 (mul_nonneg v.1 ht)),
          mul_nonneg v.1 y.2.2]
    rename_i hx
    have z := neg_nonneg.mpr (not_lt.mp hx)
    have t := mul_nonneg d.le z
    have w := upper_left (x := -x) (p := m) (q := n) hd hc hu (by simpa using k) z
    have f : exp (-(x^2/2)+ -C*x)*exp (-(0.7*(D*(-x)))) ≤ exp ((-0.2*D)*(-x)) := by
        rw [← exp_add]
        exact exp_le_exp.mpr (by linarith only [sq_nonneg x, mul_le_mul_of_nonneg_right hC.2 z,t])
    unfold g primitiveRate
    rw [neg_sq,neg_neg,neg_div,mul_neg C,neg_mul C]
    have m₁ := mul_le_mul_of_nonneg_left (add_le_add (at_major s t).2 w)
        (show 0 ≤ exp (-(x^2/2)+ -C*x)*D by positivity)
    rw [neg_mul C] at m₁ f
    unfold C at *
    linarith only [m₁, mul_le_mul_of_nonneg_left f d.le,
        mul_nonneg d.le (exp_pos ((-0.2*D)*(-x))).le]

theorem two_floor : ∀ D c u, 8.4 ≤ D → c ∈ Icc 2.54 (0.38*D) →
        u ∈ Icc 0 (0.107*D) → ∀ J, WeightSupport D c u J → J ∈ Icc (0.64:ℝ) 1.15 := by
    intro D c u hd hc hu J h
    have d : 0 < D := by linarith
    have full (x : ℝ) (m : Profile) (a : Means D x m.m m.n) (b : oddsCap (D*x) m.odds) :
            Site D x m ⟨0,0,0⟩ := by
        have t : 0 ≤ tube D x := by unfold tube; split <;> positivity
        refine ⟨a,b,?_,?_⟩
        · simpa using t
        simpa using mul_nonneg t (abs_nonneg x)
    constructor
    · obtain ⟨f,i,lo,hf⟩ := bound_cut hd hc hu
      obtain ⟨j,e⟩ := normalized (f := fun x => -f x) i.neg
      have y := support_bound (h (-1)) j (by
          rintro x _ ⟨_,⟨m,a,b,rfl⟩,rfl⟩
          rw [le_div_iff₀ (phi_pos _)]
          linarith only [hf x m _ (full x m a b)])
      rw [e,integral_neg] at y
      linarith
    obtain ⟨f,i,lo,hf⟩ := bound_major hd hc hu
    obtain ⟨j,e⟩ := normalized (f := fun x => -f x) i.neg
    have y := support_bound (h 1) j (by
        rintro x _ ⟨_,⟨m,a,b,rfl⟩,rfl⟩
        rw [le_div_iff₀ (phi_pos _)]
        linarith only [hf x m _ (full x m a b)])
    rw [e,integral_neg] at y
    linarith

end

end Witsenhausen.Anchor.Discharge.LateralTwo
