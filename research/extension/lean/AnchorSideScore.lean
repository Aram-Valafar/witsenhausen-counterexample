import AnchorOdds

/-! Scalar lower envelope for the positive change in conditional mean. The
side integral is specified by explicit formulas in the crossing and endpoint data. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

def paid (d : ℝ) (f : ℝ → ℝ) : Prop :=
    0 ≤ d ∧ (∫⁻ z, ENNReal.ofReal (-f z) ∂noise) ≤
        ENNReal.ofReal d + ∫⁻ z, ENNReal.ofReal (f z) ∂noise

theorem paid.sound {d : ℝ} {f g : ℝ → ℝ} (t : paid d f) (i : Integrable g noise)
        (h : ∀ z, f z ≤ g z) : -d ≤ ∫ z, g z ∂noise := by
    have y : (∫⁻ z, ENNReal.ofReal (-g z) ∂noise) ≤
            ENNReal.ofReal d + ∫⁻ z, ENNReal.ofReal (g z) ∂noise :=
        (lintegral_mono fun z => ENNReal.ofReal_le_ofReal (neg_le_neg (h z))).trans
            (t.2.trans (add_le_add le_rfl (lintegral_mono fun z => ENNReal.ofReal_le_ofReal (h z))))
    have a : Integrable (fun z => max (g z) 0) noise := i.sup (integrable_const 0)
    have b : Integrable (fun z => max (-g z) 0) noise := i.neg.sup (integrable_const 0)
    have v := ofReal_integral_eq_lintegral_ofReal a (.of_forall fun z => le_max_right _ _)
    have w := ofReal_integral_eq_lintegral_ofReal b (.of_forall fun z => le_max_right _ _)
    simp only [ENNReal.ofReal_max, ENNReal.ofReal_zero,
        show ∀ x : ℝ≥0∞, max x 0 = x from fun x => max_eq_left bot_le] at v w
    have j : 0 ≤ ∫ z, max (g z) 0 ∂noise := integral_nonneg fun _ => le_max_right _ _
    rw [← v,← w,← ENNReal.ofReal_add t.1 j, ENNReal.ofReal_le_ofReal_iff (add_nonneg t.1 j)] at y
    have r := integral_sub a b
    simp_rw [max_zero_sub_max_neg_zero_eq_self] at r
    linarith

namespace Cloud

def plusChange (z H L : ℝ) := if L ≤ H then psi z H - psi z L else 0

def penalty (z a : ℝ) := max 0 (2*z-min ((z^2-1)*a) (z^2-1))

def maxDrop (c B cap : ℝ) (free : Bool) :=
    let u := if free then B/c else if 0 < c then min cap (B/c) else cap
    u*(B-c*u/2)

def sideScore (t a d G V cut z : ℝ) :=
    if t ≤ z then
        let g := lowerMean a d G (z-t)
        psi z g - max (psi z a) (psi z 1)
    else
        let s := t-z
        let B := penalty z (max (-1) (a-s*V))
        let cap := (d-a+s*V)/(1+Real.exp (s*(d-a)))
        (-(maxDrop (z^2-1) B cap (decide (s < cut))))

structure SideBill (l r d t a loss : ℝ) (debit : ℝ → Prop) : Prop where
    limits : -1 ≤ l ∧ r ≤ 1 ∧ 1 < t
    data : ∃ D G V cut : ℝ,
        r ≤ D ∧ D ≤ d ∧ 0 < D-a ∧ G ≤ d-r ∧ (r-l)^2/4 ≤ V ∧
        0 ≤ cut ∧ 1 < t-cut ∧
        1 + Real.exp (-(cut*(D-a))) ≤ cut*(D-a) ∧
        debit D ∧
        (∀ z, t ≤ z → 1 ≤ lowerMean a D G (z-t) ∧
            2*z ≤ (z^2-1)*lowerMean a D G (z-t)) ∧
        paid loss (sideScore t a D G V cut)

abbrev SidePayment (l r d e R t a loss : ℝ) :=
    SideBill l r d t a loss (fun D => Opposite e l R D t)

theorem logistic_cap {m x s K : ℝ} (p : 0 ≤ s) (k : 0 ≤ K) (y : m ≤ x)
        (h : 1+Real.exp (-(s*m)) ≤ s*m) :
        (x+K)/(1+Real.exp (x*s)) ≤ (m+K)/(1+Real.exp (s*m)) := by
    have mp : 0 < m := by
        by_contra! t
        linarith [Real.exp_pos (-(s*m)),mul_nonpos_of_nonneg_of_nonpos p t]
    have ep := Real.exp_pos (s*m)
    have e := tangent_exp (s*m) (x*s) (s*(x-m)) (by linarith)
    have i := mul_le_mul_of_nonneg_left h ep.le
    rw [mul_add,← Real.exp_add,add_neg_cancel,Real.exp_zero,mul_one] at i
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right i (sub_nonneg.mpr y),
        mul_le_mul_of_nonneg_left e (add_nonneg mp.le k),
        mul_nonneg (mul_nonneg k ep.le) (mul_nonneg p (sub_nonneg.mpr y))]

theorem max_drop {c b B cap u : ℝ} {free : Bool}
        (h : b ≤ B) (v : 0 ≤ B) (p : 0 ≤ u) (q : free = true → 0 < c)
        (m : free = false → u ≤ cap) :
        u*(b-c*u/2) ≤ maxDrop c B cap free := by
    refine (mul_le_mul_of_nonneg_left (sub_le_sub_right h _) p).trans ?_
    have top (hc : 0 < c) : u*(B-c*u/2) ≤ B/c*(B-c*(B/c)/2) := by
        have y := mul_nonneg hc.le (sq_nonneg (u-B/c))
        have w : c*(B/c) = B := mul_div_cancel₀ B hc.ne'
        rw [w]
        linarith only [y,congrArg (fun t => t*u) w,congrArg (fun t => t*(B/c)) w]
    have endpt (e : 0 ≤ 2*B-c*(u+cap)) (l : u ≤ cap) :
            u*(B-c*u/2) ≤ cap*(B-c*cap/2) := by
        linarith only [mul_nonneg (sub_nonneg.mpr l) e]
    unfold maxDrop
    split
    · exact top (q ‹_›)
    next z =>
        have l := m (by simpa using z)
        split
        next hc =>
            rcases le_total (B/c) cap with h1|h1
            · rw [min_eq_right h1]; exact top hc
            · rw [min_eq_left h1]
              apply endpt _ l
              linarith [(le_div_iff₀ hc).mp h1,mul_le_mul_of_nonneg_left l hc.le]
        next hc =>
            exact endpt (by nlinarith) l

theorem near_loss {a z H L cap : ℝ} {free : Bool}
        (ha : a ≤ L) (hl : L ≤ 1)
        (q : free = true → 0 < z^2-1) (p : 0 ≤ cap)
        (m : free = false → H-L ≤ cap) :
        -maxDrop (z^2-1) (penalty z a) cap free ≤ plusChange z H L := by
    have h : 2*z-(z^2-1)*L ≤ penalty z a := by
        apply le_trans _ (le_max_right _ _)
        apply sub_le_sub_left
        rcases le_total 0 (z^2-1) with y|y
        · exact (min_le_left _ _).trans (mul_le_mul_of_nonneg_left ha y)
        · apply (min_le_right _ _).trans
          linarith [mul_le_mul_of_nonpos_left hl y]
    have r : 0 ≤ penalty z a := le_max_left _ _
    unfold plusChange
    split
    next e =>
        have k := max_drop h r (sub_nonneg.mpr e) q m
        unfold psi
        linarith
    next =>
        have k := max_drop h r (le_refl 0) q (fun _ => p)
        linarith

theorem far_gain {z H L G a : ℝ} (pz : 1 < z)
        (lo : a ≤ L) (hi : L ≤ 1) (p : 1 ≤ G) (k : 2*z ≤ (z^2-1)*G)
        (y : G ≤ H) :
        psi z G - max (psi z a) (psi z 1) ≤ plusChange z H L := by
    rw [plusChange,if_pos (hi.trans (p.trans y))]
    have c : 0 ≤ z^2-1 := by nlinarith
    have q : psi z G ≤ psi z H := by
        unfold psi
        linarith only [mul_nonneg (sub_nonneg.mpr y) (sub_nonneg.mpr k),
            mul_nonneg c (sq_nonneg (H-G))]
    apply sub_le_sub q
    rcases le_total 0 ((z^2-1)*(L+a)/2-2*z) with x|x
    · apply le_trans _ (le_max_right _ _)
      have t : 0 ≤ (z^2-1)*(1+L)/2-2*z := by
          linarith [mul_nonneg c (sub_nonneg.mpr (lo.trans hi))]
      unfold psi
      linarith only [mul_nonneg (sub_nonneg.mpr hi) t]
    · apply le_trans _ (le_max_left _ _)
      unfold psi
      linarith only [mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr lo) x]

variable {A B C : Cloud} {g : ℝ → ℝ} {v l r d e t z V D cut : ℝ}

theorem Side.before_cap (w : Side A B C g v l r d e)
        (h : B.den (v+t) = A.den (v+t)) (hz : z ≤ t)
        (hd : D ≤ d) (a : 0 < D-err A.predict v t) (vi : (r-l)^2/4 ≤ V)
        (b : 1 + Real.exp (-(cut*(D-err A.predict v t))) ≤ cut*(D-err A.predict v t))
        (k : cut ≤ t-z) :
        g (v+z)-A.predict (v+z) ≤
            (D-err A.predict v t+(t-z)*V)/(1+Real.exp ((t-z)*(D-err A.predict v t))) := by
    let X := B.predict (v+z)-A.predict (v+t)
    let m := D-err A.predict v t
    let s := t-z
    have k₁ : m ≤ X := by unfold m err X; linarith [B.le_predict w.ahead (v+z)]
    have y := mul_le_mul_of_nonneg_right k a.le
    have k₂ : 1 + Real.exp (-(s*m)) ≤ s*m :=
        (add_le_add_left (Real.exp_le_exp.mpr (neg_le_neg y)) _).trans (b.trans y)
    have sv : 0 ≤ s := sub_nonneg.mpr hz
    have vl : 0 ≤ V := (by positivity : 0 ≤ (r-l)^2/4).trans vi
    apply le_trans _ (logistic_cap sv (mul_nonneg sv vl) k₁ k₂)
    rw [le_div_iff₀ (by positivity)]
    have bound := w.within.increment (add_le_add_left hz v)
    rw [show v+r-(v+l) = r-l by ring,show v+t-(v+z) = t-z by ring] at bound
    unfold X s
    linarith [w.positive_bound h hz,mul_le_mul_of_nonneg_left vi (sub_nonneg.mpr hz)]

theorem Side.score (w : Side A B C g v l r d e) (h : B.den (v+t) = A.den (v+t))
        (limits : -1 ≤ l ∧ r ≤ 1 ∧ 1 < t)
        (lo : r ≤ D) (hi : D ≤ d) (a : 0 < D-err A.predict v t)
        {G : ℝ} (gap : G ≤ d-r) (vi : (r-l)^2/4 ≤ V)
        (small : 1 < t-cut)
        (b : 1 + Real.exp (-(cut*(D-err A.predict v t))) ≤ cut*(D-err A.predict v t))
        (p : ∀ z, t ≤ z → C.den (v+z)*(v+D-C.predict (v+z)) ≤ 0.0001*A.den (v+z))
        (far : ∀ z, t ≤ z → 1 ≤ lowerMean (err A.predict v t) D G (z-t) ∧
            2*z ≤ (z^2-1)*lowerMean (err A.predict v t) D G (z-t)) (z : ℝ) :
        sideScore t (err A.predict v t) D G V cut z ≤
            plusChange z (err g v z) (err A.predict v z) := by
    obtain ⟨l₁,l₂,l₃⟩ := limits
    have top : err A.predict v z ≤ 1 := by unfold err; linarith [(w.within.predict (v+z)).2]
    rw [sideScore]
    split
    next hz =>
        apply far_gain (l₃.trans_le hz) _ top (far z hz).1 (far z hz).2
            (w.negative_bound h hz lo hi gap (p z hz))
        exact sub_le_sub_right (A.predict_mono (add_le_add_left hz _)) _
    next e₁ =>
        have hz := le_of_not_ge e₁
        apply near_loss _ top
        · intro y
          have u := of_decide_eq_true y
          nlinarith
        · have q : 0 ≤ V := (by positivity : 0 ≤ (r-l)^2/4).trans vi
          exact div_nonneg (add_nonneg a.le (mul_nonneg (sub_nonneg.mpr hz) q)) (by positivity)
        · intro y
          have u := le_of_not_gt (of_decide_eq_false y)
          unfold err
          rw [sub_sub_sub_cancel_right]
          exact w.before_cap h hz hi a vi b u
        · have bound := w.within.increment (add_le_add_left hz v)
          rw [show v+r-(v+l) = r-l by ring,show v+t-(v+z) = t-z by ring] at bound
          unfold err
          exact max_le (by linarith [(w.within.predict (v+z)).1])
              (by linarith [mul_le_mul_of_nonneg_left vi (sub_nonneg.mpr hz)])

end Cloud

namespace Cloud

variable {A B C : Cloud} {g : ℝ → ℝ} {v l r d e t z k : ℝ}

def change (A : Cloud) (g : ℝ → ℝ) (v z : ℝ) :=
    plusChange z (err g v z) (err A.predict v z)

theorem Within.change_int {a b : ℝ} (u : Within A a b) (h : Moderate g) (v : ℝ) :
        Integrable (A.change g v) noise := by
    let S := {z | err A.predict v z ≤ err g v z}
    have l := (u.bounded_predict.err v).measurable
    have q := (h.err v).measurable
    have m : MeasurableSet S := measurableSet_le l q
    have k := (h.err v).psi.sub (u.bounded_predict.err v).psi
    exact (k.integrable _ _).indicator m

theorem Side.bill (w : Side A B C g v l r d e)
        (m : Moderate g) (h : B.den (v+t) = A.den (v+t))
        {debit : ℝ → Prop}
        (p : SideBill l r d t (err A.predict v t) k debit)
        (j : ∀ D, r ≤ D → debit D → ∀ z, t ≤ z →
            C.den (v+z)*(v+D-C.predict (v+z)) ≤ 0.0001*A.den (v+z)) :
        -k ≤ ∫ z, A.change g v z ∂noise := by
    obtain ⟨D,G,V,cut,lo,hi,a,gap,vi,_,sm,b,y,f,c⟩ := p.data
    exact c.sound (w.within.change_int m v)
        (w.score h p.limits lo hi a gap vi sm b (j D lo y) f)

theorem Side.paid_loss (w : Side A B C g v l r d e)
        (m : Moderate g) (h : B.den (v+t) = A.den (v+t))
        (p : SidePayment l r d e (C.mass/A.mass) t (err A.predict v t) k) :
        -k ≤ ∫ z, A.change g v z ∂noise :=
    w.bill m h p (fun _ lo y _ hz =>
        w.negative_debit y hz (p.limits.2.1.trans p.limits.2.2.le) lo le_rfl)

def mirror (A : Cloud) : Cloud where
    μ := A.μ.map (fun t => -t)
    finite := by infer_instance
    live := by
        rw [Measure.real_def,Measure.map_apply measurable_neg MeasurableSet.univ,
            preimage_univ]
        exact A.live

theorem mass_mirror (A : Cloud) : A.mirror.mass = A.mass := by
    simp only [mass,mirror,Measure.real_def,Measure.map_apply measurable_neg
        MeasurableSet.univ,preimage_univ]

theorem den_mirror (A : Cloud) (y : ℝ) : A.mirror.den y = A.den (-y) := by
    unfold den mirror
    rw [integral_map measurable_neg.aemeasurable (by fun_prop)]
    simp_rw [show ∀ t, -y-t = -(y - -t) by intro t; ring,phi_even]

theorem predict_mirror (A : Cloud) : A.mirror.predict = reflect A.predict := by
    funext y
    unfold reflect predict
    rw [den_mirror]
    unfold num
    unfold mirror
    rw [integral_map measurable_neg.aemeasurable (by fun_prop)]
    simp_rw [show ∀ t, -y-t = -(y - -t) by intro t; ring,phi_even,neg_mul]
    rw [integral_neg,neg_div]

theorem Within.mirror {a b : ℝ} (u : Within A a b) : A.mirror.Within (-b) (-a) := by
    refine ⟨neg_le_neg u.lt,?_⟩
    apply ae_map_iff measurable_neg.aemeasurable (by exact measurableSet_Icc) |>.mpr
    filter_upwards [u.bound] with t ht
    exact ⟨neg_le_neg ht.2,neg_le_neg ht.1⟩

theorem Balances.mirror (h : Balances A B C g) :
        Balances A.mirror C.mirror B.mirror (reflect g) := by
    intro y
    simp only [den_mirror,predict_mirror,reflect]
    linarith [h (-y)]

theorem two_sides {a b : ℝ} (u : Within A a b) (m : Moderate g)
        {L R : ℝ} (hl : -L ≤ ∫ z, A.mirror.change (reflect g) (-v) z ∂noise)
        (hr : -R ≤ ∫ z, A.change g v z ∂noise) :
        1 + A.loss v - (L+R) ≤ curvature g v / 2 := by
    have i := u.change_int m v
    have j := (m.err v).psi.integrable 0 1
    have k := (u.bounded_predict.err v).psi.integrable 0 1
    have e (z : ℝ) : A.mirror.change (reflect g) (-v) (-z) =
            psi z (err g v z)-psi z (err A.predict v z)-A.change g v z := by
        have t (f : ℝ → ℝ) : err (reflect f) (-v) (-z) = -err f v z := by
            unfold err reflect
            rw [← neg_add,neg_neg]
            ring
        simp only [change,predict_mirror,t,plusChange,neg_le_neg_iff]
        split_ifs with a b
        · have eq := le_antisymm b a
          rw [eq]
          unfold psi
          ring
        · unfold psi
          ring
        · ring
        · linarith
    have hm : Measurable (A.mirror.change (reflect g) (-v)) := by
        exact Measurable.ite (measurableSet_le (u.mirror.bounded_predict.err (-v)).measurable
            (m.reflect.err (-v)).measurable)
            ((m.reflect.err (-v)).psi.measurable.sub
                (u.mirror.bounded_predict.err (-v)).psi.measurable) measurable_const
    rw [← symmetric_integral hm] at hl
    simp_rw [e] at hl
    rw [integral_sub (j.sub' k) i,integral_sub j k] at hl
    rw [curvature_psi m]
    unfold loss
    linarith

end Cloud

end

end Witsenhausen.Anchor
