import AnchorInsertion

/-! Jump variation forces a density crossing after 1.8. Use the posterior
weight itself as the variable of integration, without a differentiable
inverse or any upper bound on the ratio of the two population masses. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {T x y a b z t : ℝ} {s g : ℝ → ℝ}

theorem sourcePDF_exp (t : ℝ) : sourcePDF t = sourcePDF 0 * Real.exp (-(t^2/50)) := by
    norm_num [sourcePDF,gaussianPDFReal,neg_div]

theorem sourcePDF_deriv (t : ℝ) : HasDerivAt sourcePDF (-t/25*sourcePDF t) t := by
    rw [show sourcePDF = fun x => sourcePDF 0 * Real.exp (-(x^2/50)) from funext sourcePDF_exp]
    apply ((((((hasDerivAt_id' t).pow 2).div_const 50).neg).exp).const_mul _).congr_deriv
    norm_num
    ring

theorem sourcePDF_limit : Tendsto sourcePDF atTop (𝓝 0) := by
    have k := ((tendsto_pow_atTop (by decide : 2 ≠ 0) :
        Tendsto (fun x : ℝ => x^2) atTop atTop).atTop_div_const (by norm_num : (0:ℝ) < 50))
    have y := (Real.tendsto_exp_atBot.comp (tendsto_neg_atTop_atBot.comp k)).const_mul
        (sourcePDF 0)
    rw [mul_zero] at y
    exact y.congr' (.of_forall fun x => (sourcePDF_exp x).symm)

theorem tail_first (h : 0 ≤ T) : (∫ x in Ioi T, x ∂source) = 25*sourcePDF T := by
    have k (x : ℝ) (_ : x ∈ Ici T) :
            HasDerivAt (fun y => -25*sourcePDF y) (sourcePDF x*x) x := by
        apply ((sourcePDF_deriv x).const_mul (-25)).congr_deriv
        ring
    have j : Tendsto (fun y => -25*sourcePDF y) atTop (𝓝 0) := by
        simpa using sourcePDF_limit.const_mul (-25)
    rw [source_integral measurableSet_Ioi,integral_Ioi_of_hasDerivAt_of_nonneg' k
        (fun x hx => mul_nonneg (sourcePDF_pos x).le (h.trans (mem_Ioi.mp hx).le)) j]
    ring

theorem mills_upper (h : 0 ≤ T) : survival T*T ≤ 25*sourcePDF T := by
    rw [← tail_first h,survival,← smul_eq_mul,← setIntegral_const]
    exact setIntegral_mono_on (integrable_const _).integrableOn
        (moderate_id.integrable 0 25).integrableOn measurableSet_Ioi (fun _ u => (mem_Ioi.mp u).le)

theorem left_risk (w : Facing s g) (p : 0 ≤ x) (h : x ≤ b-g (b-z)) :
        noise.real (Iio (-z))*x^2 ≤ risk g b := by
    have i := risk_integrable w.moderate b
    have t : (∫ _ in Iio (-z), x^2 ∂noise) ≤
            ∫ y in Iio (-z), (g (b+y)-b)^2 ∂noise := by
        apply setIntegral_mono_on (integrable_const _).integrableOn i.integrableOn
            measurableSet_Iio
        intro y hy
        rw [sub_sq_comm]
        exact pow_le_pow_left₀ p (h.trans
            (sub_le_sub_left (w.increasing (by linarith only [mem_Iio.mp hy] : b+y ≤ b-z)) _)) 2
    rw [setIntegral_const, smul_eq_mul] at t
    exact t.trans (setIntegral_le_integral i (.of_forall fun _ => sq_nonneg _))

namespace Edge

variable (j : Edge s g T a b)
include j

theorem ratio (hz : z ≤ t) :
        Real.exp (6*(t-z)) * (j.past.h b z / (1-j.past.h b z)) ≤
        j.past.h b t / (1-j.past.h b t) := by
    have k := j.behind.increase b hz
    rw [← Past.exp_L,← Past.exp_L,← Real.exp_add]
    have e := mul_le_mul_of_nonneg_right j.gap (sub_nonneg.mpr hz)
    exact Real.exp_le_exp.mpr (by linarith only [k,e])

theorem reaches {r v : ℝ} (hz : z ≤ t) (hr : r < 1) (hv : v < 1)
        (hp : v/(1-v) ≤ Real.exp (6*(t-z))*(r/(1-r)))
        (h : r ≤ j.past.h b z) : v ≤ j.past.h b t := by
    have p := sub_pos.mpr (j.past.bounds b z).2
    have g := sub_pos.mpr (j.past.bounds b t).2
    have q : r/(1-r) ≤ j.past.h b z/(1-j.past.h b z) := by
        rw [div_le_div_iff₀ (sub_pos.mpr hr) p]
        linarith only [h]
    have u := hp.trans ((mul_le_mul_of_nonneg_left q (Real.exp_pos _).le).trans (j.ratio hz))
    linarith only [(div_le_div_iff₀ (sub_pos.mpr hv) g).mp u]

end Edge

namespace JumpTest

def w (h : ℝ) := 1.8 + max 0 (Real.log (h/(1-h)))/6

def ratio (h : ℝ) := Real.exp (6*(w h-3))

def bill (h : ℝ) := h*phi (w h)*(1-ratio h)^2

structure Cells : Prop where
    early : 0.8/(1-0.8) ≤ Real.exp (6*(1.5-1)) * ((1/6)/(1-1/6))
    cost : 0.042 < noise.real (Iio (-1.5))*0.8^2
    fifth : 0.85/(1-0.85) ≤ Real.exp (6*(2.1-1.8)) * ((1/2)/(1-1/2))
    floor : 0.61 < noise.real (Iio (-2.1))*(7.138*0.85)^2
    end_lt : Real.log (0.99/(1-0.99)) < 6*(3-1.8)
    sum : 1/39 < ∫ h in (1/6:ℝ)..0.99, bill h

theorem continuous : ContinuousOn bill (Ioo 0 1) := by
    have i : ContinuousOn (fun h : ℝ => Real.log (h/(1-h))) (Ioo 0 1) :=
        (continuousOn_id.div (continuousOn_const.sub continuousOn_id)
            (fun _ h => (sub_pos.mpr h.2).ne')).log
            (fun _ h => (div_pos h.1 (sub_pos.mpr h.2)).ne')
    have c : ContinuousOn w (Ioo 0 1) :=
        continuousOn_const.add ((continuousOn_const.sup i).div_const _)
    exact (continuousOn_id.mul (continuous_phi.comp_continuousOn c)).mul
        ((continuousOn_const.sub ((continuousOn_const.mul (c.sub continuousOn_const)).rexp)).pow _)

theorem top (k : Cells) (h : x ∈ Ioo (0:ℝ) 1) (u : x ≤ 0.99) :
        w x < 3 := by
    have e : x/(1-x) ≤ 0.99/(1-0.99) := by
        rw [div_le_div_iff₀ (sub_pos.mpr h.2) (by norm_num)]
        linarith only [u]
    have t := (Real.log_le_log (div_pos h.1 (sub_pos.mpr h.2)) e).trans_lt k.end_lt
    unfold w
    have p := max_lt (by norm_num : (0:ℝ) < 6*(3-1.8)) t
    linarith

end JumpTest

namespace Edge

open JumpTest
variable (j : Edge s g T a b)
include j

theorem early (k : Cells) (r : risk g b ≤ 0.042*(b-a)^2) :
        j.past.h b 1 < 1/6 := by
    by_contra! h
    have e := j.reaches (by norm_num : (1:ℝ) ≤ 1.5) (by norm_num) (by norm_num) k.early h
    have l := j.shortfall (by norm_num : (1:ℝ) ≤ 1.5) (le_trans (by norm_num) e)
    have p : 0 < b-a := lt_of_lt_of_le (by norm_num) j.gap
    have t := left_risk j.facing (mul_nonneg p.le (by norm_num : (0:ℝ) ≤ 0.8))
        ((mul_le_mul (j.behind.lower _ _) e (by norm_num)
            (p.le.trans (j.behind.lower _ _))).trans l)
    linarith only [t,r,mul_lt_mul_of_pos_right k.cost (sq_pos_of_pos p)]

theorem clear_fifth (k : Cells) (r : risk g b ≤ 0.61) (u : 7.138 ≤ b-a) :
        j.past.Clear b := by
    rw [Past.Clear,← Past.h_le_half]
    by_contra! h
    have e := j.reaches (by norm_num : (1.8:ℝ) ≤ 2.1) (by norm_num) (by norm_num) k.fifth h.le
    have l := j.shortfall (by norm_num : (1:ℝ) ≤ 2.1) (le_trans (by norm_num) e)
    have t := left_risk j.facing (by norm_num : (0:ℝ) ≤ 7.138*0.85)
        ((mul_le_mul (u.trans (j.behind.lower _ _)) e (by norm_num)
            ((by norm_num : (0:ℝ) ≤ 6).trans (j.lower _))).trans l)
    exact k.floor.not_ge (t.trans r)

theorem position (k : Cells) (h : 1/2 ≤ j.past.h b 1.8)
        (u : j.past.h b z ≤ 0.99) : z ≤ w (j.past.h b z) ∧ w (j.past.h b z) < 3 := by
    refine ⟨?_,top k (j.past.bounds _ _) u⟩
    unfold w
    rw [← Past.exp_L,Real.log_exp]
    rcases le_total z 1.8 with e|e
    · linarith only [e,le_max_left (0:ℝ) (j.past.L b z)]
    have q := j.behind.increase b e
    have t := mul_le_mul_of_nonneg_right j.gap (sub_nonneg.mpr e)
    have m : 0 ≤ j.past.L b 1.8 := sub_nonneg.mpr (Real.log_le_log
        (mul_pos j.past.pos (phi_pos _)) ((j.past.h_half _ _).mp h))
    linarith only [q,t,m,le_max_right (0:ℝ) (j.past.L b z)]

theorem likelihood (k : Cells) (h : 1/2 ≤ j.past.h b 1.8)
        (u : j.past.h b z ≤ 0.99) :
        phi (b-z-a) ≤ phi z*JumpTest.ratio (j.past.h b z) := by
    obtain ⟨p,q⟩ := j.position k h u
    rw [phi_exp (b-z-a),phi_exp z,JumpTest.ratio,mul_assoc,← Real.exp_add]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    apply Real.exp_le_exp.mpr
    have l : z-3 ≤ 0 := by linarith
    have r : b-a ≥ 0 := by linarith [j.gap]
    linarith only [mul_le_mul_of_nonpos_right j.gap l,
        mul_le_mul_of_nonneg_right j.gap r,p]

omit j in
theorem weighted {D H G M U V Z J B : ℝ}
        (p : 0 < M) (q : 0 < U) (v : 0 < V) (n : 0 < B)
        (c : H ∈ Ioo (0:ℝ) 1) (b₀ : B ≤ D)
        (r : J ≤ 1) (l : V ≤ U*J) (w : D*H ≤ G) (z₀ : 0 < Z)
        (e : Z*(1-H) ≤ M*U) :
        B*(H*U*(1-J)^2)*(D*H*(1-H)) ≤ M*((G-B)*V-G*U)^2/Z := by
    have d := n.trans_le b₀
    have m := mul_nonneg d.le c.1.le
    have le : V ≤ U := l.trans (mul_le_of_le_one_right q.le r)
    have t : D*H*U*(1-J) ≤ G*U-(G-B)*V := by
        linarith only [mul_le_mul_of_nonneg_left l m,mul_pos n v,
            mul_le_mul_of_nonneg_right w (sub_nonneg.mpr le)]
    have t₂ := pow_le_pow_left₀
        (mul_nonneg (mul_nonneg m q.le) (sub_nonneg.mpr r)) t 2
    rw [le_div_iff₀ z₀,sub_sq_comm ((G-B)*V)]
    have a₀ := mul_le_mul_of_nonneg_left e
        (show 0 ≤ B*D*H^2*U*(1-J)^2 by positivity)
    have a₁ := mul_le_mul_of_nonneg_right b₀
        (show 0 ≤ M*D*H^2*U^2*(1-J)^2 by positivity)
    linarith only [a₀,a₁,mul_le_mul_of_nonneg_left t₂ p.le]

theorem pay (k : Cells) (h : 1/2 ≤ j.past.h b 1.8) (p : 1 ≤ z)
        (u : j.past.h b z ∈ Icc (1/6:ℝ) 0.99) :
        (b-a)*(bill (j.past.h b z) * (j.past.d b z*j.past.h b z*(1-j.past.h b z))) ≤
            Variation.energy s g T a b (b-z) := by
    have r : JumpTest.ratio (j.past.h b z) ≤ 1 :=
        Real.exp_le_one_iff.mpr (by linarith only [(j.position k h u.2).2])
    have e : density s (b-z) * (1-j.past.h b z) ≤ j.past.mass*phi z := by
        refine (mul_le_mul_of_nonneg_right (j.density_le (b-z) (by linarith only [p]))
            (sub_nonneg.mpr (j.past.bounds b z).2.le)).trans_eq ?_
        rw [Past.shift]
        linarith only [j.past.h_balance b z]
    rw [Variation.energy, show b-z-b = -z by ring,phi_even,
        show a-g (b-z) = (b-g (b-z))-(b-a) by ring, ← mul_assoc (b-a)]
    have m : 0 < b-a := by linarith only [j.gap]
    have n := (j.past.bounds b z).1
    have l := ((by norm_num : (0:ℝ) ≤ 6).trans (j.lower z))
    have c := sub_pos.mpr (j.past.bounds b z).2
    have i := (j.position k h u.2).1
    have ph : phi (w (j.past.h b z)) ≤ phi z := phi_mono (by
        rw [abs_of_nonneg (by linarith : 0 ≤ z),
            abs_of_nonneg (show 0 ≤ w (j.past.h b z) by linarith only [i,p])]
        exact i)
    refine le_trans ?_ (weighted j.past.pos (phi_pos z) (phi_pos (b-z-a)) m
        (j.past.bounds b z) (j.behind.lower b z) r (j.likelihood k h u.2)
        (j.shortfall p u.1) (density_pos j.facing.measurable (b-z)) e)
    unfold bill
    gcongr

theorem window (k : Cells) (h : 1/2 ≤ j.past.h b 1.8) (r : risk g b ≤ 0.042*(b-a)^2) :
        ∃ x y, x ∈ Icc (1:ℝ) 1.8 ∧ y ∈ Icc x 3 ∧ j.past.h b x = 1/6 ∧
            j.past.h b y = 0.99 := by
    have c := j.past.h_cont b
    obtain ⟨l,hl,e⟩ := intermediate_value_Icc (by norm_num : (1:ℝ) ≤ 1.8) c.continuousOn
        (show (1/6:ℝ) ∈ Icc (j.past.h b 1) (j.past.h b 1.8) from
            ⟨(j.early k r).le,by linarith⟩)
    have m : 0.99 ≤ j.past.h b 3 := by
        by_contra! t
        obtain ⟨a₁,a₂⟩ := j.position k h t.le
        exact (a₁.trans_lt a₂).false
    obtain ⟨u,hu,v⟩ := intermediate_value_Icc (show l ≤ 3 by linarith [hl.2]) c.continuousOn
        (show (0.99:ℝ) ∈ Icc (j.past.h b l) (j.past.h b 3) from ⟨by linarith,m⟩)
    exact ⟨l,u,hl,hu,e,v⟩

theorem pay_integral (k : Cells) (h : 1/2 ≤ j.past.h b 1.8)
        (r : risk g b ≤ 0.042*(b-a)^2) :
        ENNReal.ofReal ((b-a)*(∫ i in (1/6:ℝ)..0.99, bill i)) ≤
            ∫⁻ y, ENNReal.ofReal (Variation.energy s g T a b y) := by
    obtain ⟨l,u,hl,hu,e,v⟩ := j.window k h r
    have m := j.behind.mono (show a ≤ b by linarith only [j.gap])
    let d (z : ℝ) := j.past.d b z*j.past.h b z*(1-j.past.h b z)
    have cd : Continuous d := by unfold d; fun_prop
    have c : ContinuousOn bill (j.past.h b '' uIcc l u) := JumpTest.continuous.mono
        (image_subset_iff.mpr fun _ _ => j.past.bounds _ _)
    have eq := intervalIntegral.integral_comp_mul_deriv'
        (f := j.past.h b) (f' := d) (fun z _ => j.past.h_deriv b z) cd.continuousOn c
    rw [e,v] at eq
    have cv := c.comp (j.past.h_cont b).continuousOn (mapsTo_image _ _)
    have ci := (cv.mul cd.continuousOn).intervalIntegrable (μ := volume)
    rw [← eq,intervalIntegral.integral_of_le hu.1,← integral_const_mul,
        ← lintegral_sub_left_eq_self _ b]
    refine (positive_integral (ci.1.const_mul _)).trans
        (le_trans ?_ (setLIntegral_le_lintegral (Ioc l u) _))
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with z hz
    exact ENNReal.ofReal_le_ofReal (j.pay k h (hl.1.trans hz.1.le)
        ⟨e.ge.trans (m hz.1.le),(m hz.2).trans v.le⟩)

theorem clear (k : Cells) (ht : 39 < T) (r : risk g b ≤ 0.042*(b-a)^2) :
        j.past.Clear b := by
    rw [Past.Clear,← Past.h_le_half]
    by_contra! h
    have p : 0 ≤ T := by linarith
    have j₀ := Variation.jump j.facing p
    rw [← j.left,← j.right] at j₀
    have m := j.pay_integral k h.le r
    have g₀ : 0 < b-a := by linarith only [j.gap]
    have u : 0 < survival T := source_Ioi _
    have v := sourcePDF_pos T
    have q : survival T/sourcePDF T*((b-a)/25) < (b-a)*(1/39) := by
        have z : survival T/sourcePDF T < 25/39 := by
            rw [div_lt_div_iff₀ v (by norm_num)]
            exact (mul_lt_mul_of_pos_left ht u).trans_le (mills_upper p)
        linarith only [mul_lt_mul_of_pos_right z g₀]
    have y := (ENNReal.ofReal_le_ofReal_iff (by positivity)).mp (m.trans j₀)
    exact (q.trans (mul_lt_mul_of_pos_left k.sum g₀)).not_ge y

end Edge

end

end Witsenhausen.Anchor
