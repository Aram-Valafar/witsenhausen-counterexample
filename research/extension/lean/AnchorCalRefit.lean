import AnchorCalEnvelope

/-! Joint continuity of the normalized trial receiver and of the
integrated derivative with separate fit and evaluation arguments. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

variable {a b f : ℝ → ℝ} {l r L R M t : ℝ}

theorem den_shift (a : ℝ → ℝ) (c y : ℝ) : den (shift a c) y = den a (y-c) := by
    unfold den shift
    apply avg_congr
    intro x
    rw [add_comm,← sub_sub]

theorem den_pos (h : Arc a l r) (y : ℝ) : 0 < den a y := by
    simpa only [h.den,one_mul] using (h.law zero_lt_one).den_pos y

theorem den_cont (h : Arc a l r) : Continuous (den a) := by
    have e : (h.law zero_lt_one).den = den a := by ext y; rw [h.den,one_mul]
    rw [← e]
    exact Cloud.den_continuous _

theorem solo_cont (h : Arc a l r) : Continuous (solo a) := by
    rw [← h.solo_eq zero_lt_one]
    exact Cloud.predict_continuous _

theorem num_shift (h : Arc a l r) (c y : ℝ) :
        num (shift a c) y = den a (y-c)*(solo a (y-c)+c) := by
    have j := den_pos (h.shifted c) y
    rw [← mul_div_cancel₀ (num (shift a c) y) j.ne',← solo,h.translate,den_shift]
    simp [err,sub_eq_add_neg,add_comm]

theorem refit_cont (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (c : ℝ)
        (q : 0 < 1+t) (y : ℝ) :
        ContinuousAt (uncurry (refit M c a b)) (t,y) := by
    have dc := den_cont h
    have ec := den_cont k
    have sc := solo_cont h
    have tc := solo_cont k
    unfold uncurry refit fit
    simp_rw [num_shift h,num_shift k,den_shift]
    apply ContinuousAt.div
    · fun_prop
    · fun_prop
    exact (add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))).ne'

theorem refit_bound (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (c : ℝ)
        (q : 0 < 1+t) (y : ℝ) :
        |refit M c a b t y| ≤ |l|+|r|+|L|+|R|+|c| * |t| := by
    rw [refit,← (h.shifted _).fit_eq (k.shifted _) p q]
    have e := (((h.shifted (c*t)).within p).merge
        ((k.shifted (-c*t)).within q)).predict y
    rw [abs_le,← abs_mul]
    have w := abs_nonneg l
    have x := abs_nonneg r
    have j := abs_nonneg L
    have i := abs_nonneg R
    refine ⟨le_trans (le_min ?_ ?_) e.1,e.2.trans (max_le ?_ ?_)⟩ <;>
        linarith [neg_le_abs (c*t),le_abs_self (c*t),neg_le_abs l,le_abs_self r,
            neg_le_abs L,le_abs_self R]

def expr (first : Bool) (M c d : ℝ) (a b f : ℝ → ℝ) (x : ℝ × ℝ) (s z : ℝ) :=
    test first z (err (refit M c a b x.1) (f s+d*x.2) z)

theorem expr_cont (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (c d : ℝ)
        (q : 0 < 1+t) (f : ℝ → ℝ) (first : Bool) (s z : ℝ) :
        ContinuousAt (fun x => expr first M c d a b f x s z) (t,t) := by
    have e : ContinuousAt (fun x : ℝ × ℝ => refit M c a b x.1 (f s+d*x.2+z)) (t,t) := by
        let F (x : ℝ × ℝ) := (x.1,f s+d*x.2+z)
        change ContinuousAt (uncurry (refit M c a b) ∘ F) (t,t)
        exact ContinuousAt.comp (f := F) (g := uncurry (refit M c a b)) (x := (t,t))
            (refit_cont h k p c q _) (by unfold F; fun_prop)
    unfold expr err test
    split <;> fun_prop

theorem abs_test (first : Bool) {z D d : ℝ} (h : |d| ≤ D) :
        ‖test first z d‖ ≤ (|z|+1)*D^2+2*D := by
    have pos := (abs_nonneg _).trans h
    have j : d^2 ≤ D^2 := by simpa using pow_le_pow_left₀ (abs_nonneg _) h 2
    simp only [Real.norm_eq_abs,test]
    split
    · apply (abs_sub _ _).trans
      rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg d),abs_of_pos (by norm_num : (0:ℝ)<2)]
      exact add_le_add (mul_le_mul (le_add_of_nonneg_right zero_le_one)
          j (sq_nonneg _) (by positivity)) (by linarith only [h])
    rw [abs_of_nonneg (sq_nonneg _)]
    linarith only [j,pos,mul_nonneg (abs_nonneg z) (sq_nonneg D)]

theorem moment_cont (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (c d : ℝ)
        (q : 0 < 1+t) (i : Small f) (first : Bool) :
        ContinuousAt (fun x : ℝ × ℝ => avg fun s =>
            moment first (refit M c a b x.1) (f s+d*x.2)) (t,t) := by
    obtain ⟨C,o⟩ := i.bound
    let D := |l|+|r|+|L|+|R|+|c| * (|t|+1) + (C+|d| * (|t|+1))
    let W (z : ℝ) := (|z|+1)*D^2+2*D
    let F (x : ℝ × ℝ) := uncurry (expr first M c d a b f x)
    let μ := Shape.uniform.prod noise
    have I : Integrable W noise :=
        (((moderate_id.integrable 0 1).abs.add (integrable_const (1:ℝ))).mul_const
            (D^2)).add (integrable_const _)
    have bnd := I.comp_snd Shape.uniform
    have g : ∀ᶠ x : ℝ × ℝ in 𝓝 (t,t),
            0 < 1+x.1 ∧ |x.1| < |t|+1 ∧ |x.2| < |t|+1 :=
        ((continuousAt_fst.const_add 1).eventually (lt_mem_nhds q)).and
            ((continuousAt_fst.abs.eventually (gt_mem_nhds (by linarith : |t| < |t|+1))).and
            (continuousAt_snd.abs.eventually (gt_mem_nhds (by linarith : |t| < |t|+1))))
    have j : ∀ᶠ x in 𝓝 (t,t), AEStronglyMeasurable (F x) μ ∧
            ∀ᵐ y ∂μ, ‖F x y‖ ≤ W y.2 := by
        filter_upwards [g] with x hx
        have z := (h.shifted (c*x.1)).fit_mod (k.shifted (-c*x.1)) p hx.1
        have m : Measurable (refit M c a b x.1) := z.measurable
        have w := i.meas
        constructor
        · unfold F uncurry expr test err
          split <;> fun_prop
        have n : ∀ᵐ y ∂μ, |f y.1| ≤ C := Measure.quasiMeasurePreserving_fst.ae o
        filter_upwards [n] with y hy
        apply abs_test
        apply (abs_sub _ _).trans
        exact add_le_add ((refit_bound h k p c hx.1 _).trans
            (add_le_add le_rfl (mul_le_mul_of_nonneg_left hx.2.1.le (abs_nonneg _))))
            ((abs_add_le _ _).trans (add_le_add hy (by
                rw [abs_mul]
                exact mul_le_mul_of_nonneg_left hx.2.2.le (abs_nonneg _))))
    have e : ∀ᶠ x in 𝓝 (t,t), (∫ y, F x y ∂μ) = avg (fun s =>
            moment first (refit M c a b x.1) (f s+d*x.2)) := by
        filter_upwards [j] with x hx
        exact integral_prod _ (bnd.mono' hx.1 hx.2)
    unfold ContinuousAt
    dsimp only
    rw [← e.self_of_nhds]
    apply Tendsto.congr' e
    apply tendsto_integral_filter_of_dominated_convergence _
        (j.mono fun _ z => z.1) (j.mono fun _ z => z.2) bnd
    exact .of_forall fun y => (expr_cont h k p c d q f first y.1 y.2).tendsto

theorem G_cont (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (c d : ℝ)
        (q : 0 < 1+t) (i : Small f) :
        ContinuousAt (fun x : ℝ × ℝ =>
            avg (G (shift f (d*x.2)) (refit M c a b x.1))) (t,t) := by
    have j := (moment_cont h k p c d q i true).div_const 2
    simp only [avg,G,shift,integral_div]
    exact j

theorem joint_deriv (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (c : ℝ)
        (q : 0 < 1+t) :
        HasDerivAt (fun u => joint M (1+u) (shift a (c*u)) (shift b (-c*u)))
            (rate M c a b (refit M c a b t) t) t := by
    have e (u : ℝ) (z : 0 < 1+u) : Moderate (refit M c a b u) :=
        (h.shifted _).fit_mod (k.shifted _) p z
    refine envelope (f := fun u => bill M c a b (refit M c a b u))
        (d := fun u => rate M c a b (refit M c a b u)) q
        (fun u z => bill_deriv h k (e u z) M c)
        (fun u _ z w => bill_min h k (e u z) p c w) ?_
    have j := moment_cont h k p c (-c) q k.small false
    have u := G_cont h k p c c q h.small
    have v := G_cont h k p c (-c) q k.small
    exact j.add (continuousAt_const.mul ((continuousAt_const.mul u).sub
        ((continuousAt_const.add continuousAt_snd).mul v)))

end Cal

end

end Witsenhausen.Anchor
