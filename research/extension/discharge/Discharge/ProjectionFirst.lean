import Discharge.Linear
import Discharge.Screen

/-! The fifth crossing occurs in both the location and calibration certificates.

At price at least 0.92, the incoming length is at least 4.213. Send the whole
tail to b + 4.2. Its separation from the local center is then at least 8.413.
In observation coordinates centered on the new signal, split the local
overlap at −3 and bound the remote overlap by a Gaussian of width two.
The integrated charge is at most 0.169 times the tail mass. The cone alone
saves strictly more than this over the constant move, contradicting NoGain
with zero credit weight. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set
open scoped ENNReal

theorem fifth_compare_length (q : Slice) (_ : q.b ∈ Ioo (31.75:ℝ) 32.25)
        (p : Projection Level.outgoing q none (61/16) 5.75 0.362 (3/64) 0.0036
            0.04081 (89/512)) :
        q.b-q.c ∈ Ioo (61/16:ℝ) (73/16) :=
    p.length

private theorem fifth_mass {a b : ℝ} (ha : 24.125 ≤ a) (hab : a < b) (hb : b ≤ 32.25) :
        0.000000000055 ≤ survival b ∧ source.real (Ioo a b) ≤ 13200 * survival b := by
    have low : 0.000000000055 ≤ Q 6.45 := by
        apply le_Q_of (N := [0, 1]) (D := [1, 0, 1]) (R := [1]) (c := -2)
            (E := 0.000000000924)
        all_goals first | exp_bound | (intro x; simp only [pe, pd, padd]; ring) | norm_num [pe]
    have high : Q 4.825 ≤ 0.00000072 := by
        apply Q_le_of (N := [2, 0, 1]) (D := [0, 3, 0, 1]) (R := [0, 1]) (c := 6)
            (E := 0.00000881)
        all_goals first | exp_bound | (intro x; simp only [pe, pd, padd]; ring) | norm_num [pe]
    rw [survival_eq, source_Ioo hab]
    have m := low.trans (Q_anti (by linarith : b/5 ≤ 6.45))
    exact ⟨m, by linarith [Q_anti (by linarith : 4.825 ≤ a/5)]⟩

private theorem fifth_tails : Q 3 ≤ 0.00136 ∧ Q 5.051 ≤ 0.000000221 := by
    constructor
    · apply Q_le_of (N := [2, 0, 1]) (D := [0, 3, 0, 1]) (R := [0, 1]) (c := 6)
          (E := 0.01111)
      all_goals first | exp_bound | (intro x; simp only [pe, pd, padd]; ring) | norm_num [pe]
    · apply Q_le_of (N := [2, 0, 1]) (D := [0, 3, 0, 1]) (R := [0, 1]) (c := 6)
          (E := 0.00000289)
      all_goals first | exp_bound | (intro x; simp only [pe, pd, padd]; ring) | norm_num [pe]

/-- A chord at the extreme offsets controls the likelihood on the right.
Shifting the reference Gaussian by the full width makes the ratio decrease. -/
private theorem fifth_chord {x d t : ℝ} (hx : -3 ≤ x) (hd : 8.413 ≤ d)
        (ht : t ∈ Icc (0:ℝ) 0.362) :
        phi (x+d-t) ≤ phi (x+8.051) * (0.151 + 2.56*t) := by
    have h := convexOn_exp.2 (mem_univ 0) (mem_univ (5.413*0.362))
        (show 0 ≤ 1 - t * (500/181) by linarith [ht.2])
        (show 0 ≤ t * (500/181) by linarith [ht.1]) (by ring)
    simp only [smul_eq_mul, mul_zero, zero_add, exp_zero, mul_one] at h
    rw [show t * (500/181) * (5.413 * 0.362) = 5.413*t by ring] at h
    have h1 : exp (5.413*0.362) ≤ 7.1 := by exp_bound
    have h2 : exp ((5.051^2-5.413^2)/2) ≤ 0.151 := by exp_bound
    refine (phi_anti (by linarith [ht.2] : 0 ≤ x+8.413-t) (by linarith)).trans ?_
    rw [phi_shift (x+8.413-t) (x+8.051)]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    calc
        _ ≤ exp ((5.051^2-5.413^2)/2 + 5.413*t) := by
            apply exp_le_exp.mpr
            nlinarith [sq_nonneg t, mul_nonneg (by linarith : 0 ≤ x+3) (sub_nonneg.mpr ht.2)]
        _ ≤ 0.151 * exp (5.413*t) := by
            rw [exp_add]
            exact mul_le_mul_of_nonneg_right h2 (exp_pos _).le
        _ ≤ _ := by linarith [mul_le_mul_of_nonneg_left h1 ht.1, ht.1]

private theorem fifth_local {x z c r m v M : ℝ} {p : Point}
        (h : Point.Local M c r m v (x+z) p) (hw : r-c ≤ 0.362)
        (hm : m-c ≤ 3/64) (hd : 8.413 ≤ z-c) (hx : -3 ≤ x) :
        p.p ≤ M * (phi (x+8.051) * 0.273) := by
    let f := phi (x+8.051)
    have f0 : 0 < f := phi_pos _
    have M0 : 0 ≤ M := nonneg_of_mul_nonneg_left (h.pos.le.trans h.density) (phi_pos _)
    have H := h.moments 1 0 (f*(0.151-2.56*c)) (f*2.56) 0 (by
        intro t ht
        have a := fifth_chord hx hd (t := t-c) ⟨by linarith [ht.1], by linarith [ht.2]⟩
        rw [show x + (z-c) - (t-c) = x+z-t by ring] at a
        change phi _ ≤ f * _ at a
        linarith)
    simp only [one_mul, zero_mul, add_zero] at H
    apply H.trans
    apply mul_le_mul_of_nonneg_left _ M0
    change _ ≤ f * _
    linarith [mul_le_mul_of_nonneg_left hm f0.le]

/-- Bound the overlap of the remote population with the new signal by
a wider Gaussian centered seven units behind the signal. -/
private theorem fifth_remote_kernel {d : ℝ} (hd : 14 ≤ d) (x : ℝ) :
        d^2 * (140000 * (phi 0 * exp (-((x+d)^2/4+x^2/4)))) ≤
            0.001 * phi ((x+7)/2) := by
    have t : d^2 ≤ 196 * exp ((d^2-196)/16) := by
        nlinarith [add_one_le_exp ((d^2-196)/16)]
    have e : (d^2-196)/16 + -((x+d)^2/4+x^2/4) ≤
            -24.5 + -(((x+7)/2)^2/2) := by
        nlinarith only [sq_nonneg (x+7+(d-14)*2/3), sq_nonneg (d-14), hd]
    have u : exp (-24.5) ≤ 0.00000000003 := by exp_bound
    have p := phi_pos 0
    calc
        _ ≤ 196 * exp ((d^2-196)/16) * (140000 * (phi 0 * exp (-((x+d)^2/4+x^2/4)))) :=
            mul_le_mul_of_nonneg_right t (by positivity)
        _ = 196 * 140000 * phi 0 * exp ((d^2-196)/16 + -((x+d)^2/4+x^2/4)) := by
            rw [exp_add]
            ring
        _ ≤ 196 * 140000 * phi 0 * exp (-24.5 + -(((x+7)/2)^2/2)) :=
            mul_le_mul_of_nonneg_left (exp_le_exp.mpr e) (by positivity)
        _ ≤ _ := by
            rw [exp_add, phi_exp ((x+7)/2)]
            linarith only [mul_le_mul_of_nonneg_right u
                (mul_pos p (exp_pos (-(((x+7)/2)^2/2)))).le,
                mul_pos p (exp_pos (-(((x+7)/2)^2/2)))]

private theorem fifth_remote {a b z x : ℝ} {p : Point} (h : pooled a b (x+z) p)
        (hd : 14 ≤ z-b) {B : ℝ} (hB : 0.000000000055 ≤ B) :
        inward p.p (B * phi x) (z-p.m) ≤ B * (0.001 * phi ((x+7)/2)) := by
    have hp := h.pos
    have hb : 0 < B := by linarith
    have hx := phi_pos x
    have hm : p.p ≤ 140000^2 * B * phi (x+(z-p.m)) := by
        rw [show x+(z-p.m) = x+z-p.m by ring]
        exact h.density.trans (mul_le_mul_of_nonneg_right
            (measureReal_le_one.trans (by linarith)) (phi_pos _).le)
    let K := 140000 * (phi 0 * exp (-((x+(z-p.m))^2/4+x^2/4)))
    have pk : p.p * (B*phi x) ≤ (B*K)^2 := by
        refine (mul_le_mul_of_nonneg_right hm (by positivity : 0 ≤ B*phi x)).trans_eq ?_
        unfold K
        rw [phi_exp (x+(z-p.m)), phi_exp x, mul_pow B, mul_pow (140000:ℝ),
            mul_pow (phi 0), sq (exp _), ← exp_add]
        rw [show -((x+(z-p.m))^2/4+x^2/4) + -((x+(z-p.m))^2/4+x^2/4) =
            -((x+(z-p.m))^2/2) + -(x^2/2) by ring, exp_add]
        ring
    have k0 : 0 ≤ B*K := by
        unfold K
        have := phi_pos 0
        positivity
    have t : p.p * (B*phi x) ≤ B*K * (p.p + B*phi x) := by
        rcases le_total p.p (B*K) with t|t
        · nlinarith only [mul_nonneg k0 hp.le, mul_le_mul_of_nonneg_right t (mul_pos hb hx).le]
        · nlinarith only [pk, mul_le_mul_of_nonneg_left t k0, mul_nonneg k0 (mul_pos hb hx).le]
    have u := fifth_remote_kernel (d := z-p.m) (by linarith [h.end_le]) x
    unfold inward
    calc
        _ ≤ (z-p.m)^2 * (B*K) := by
            rw [div_le_iff₀ (by positivity)]
            linarith only [mul_le_mul_of_nonneg_left t (sq_nonneg (z-p.m))]
        _ = B * ((z-p.m)^2 * K) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left u hb.le

private theorem pair_split {p q : Point} (hp : 0 < p.p) (hq : 0 < q.p)
        {w : ℝ} (hw : 0 < w) (z : ℝ) :
        inward (p.add q).p w (z-(p.add q).m) ≤
            inward p.p w (z-p.m) + inward q.p w (z-q.m) := by
    have e : (p.p+q.p)*(z-(p.add q).m) = p.p*(z-p.m)+q.p*(z-q.m) := by
        simp only [Point.add]
        field_simp
        ring
    have t : (p.p+q.p)*(z-(p.add q).m)^2 ≤
            p.p*(z-p.m)^2+q.p*(z-q.m)^2 := by
        apply le_of_mul_le_mul_left _ (add_pos hp hq)
        linear_combination (p.p*(z-p.m)+q.p*(z-q.m)+(p.p+q.p)*(z-(p.add q).m)) * e +
            (mul_nonneg (mul_pos hp hq).le (sq_nonneg (p.m-q.m)))
    simp only [inward, Point.add] at *
    calc
        _ ≤ (p.p*(z-p.m)^2 + q.p*(z-q.m)^2)*w / (p.p+q.p+w) := by
            apply div_le_div_of_nonneg_right _ (by positivity)
            rw [mul_comm (_ ^ 2)]
            exact mul_le_mul_of_nonneg_right t hw.le
        _ = (z-p.m)^2*p.p*w/(p.p+q.p+w) + (z-q.m)^2*q.p*w/(p.p+q.p+w) := by ring
        _ ≤ _ := by
            apply add_le_add <;> apply div_le_div_of_nonneg_left (by positivity)
                (by positivity) <;> linarith

private theorem equal_fee {p : Point} (hp : 0 < p.p) (b z x : ℝ) :
        (Insertion.mk b z z).fee (x+z) p =
            inward p.p (survival b * phi x) (z-p.m) := by
    have h : source.real (Ioo b (b+7)) + source.real (Ioi (b+7)) = survival b := by
        rw [source_Ioo (by linarith), source_Ioi, survival_eq]
        ring
    have a := Anchor.source_Ioo (show b < b+7 by linarith)
    have c := Anchor.source_Ioi (b+7)
    have f := phi_pos x
    have key (u v : ℝ) (hu : 0 < u) (hv : 0 < v) :
            let y := ((p.p+u)*((p.p*p.m+u*z)/(p.p+u))+v*z)/(p.p+u+v)
            p.p*(y-p.m)^2 + u*(y-z)^2 + v*(y-z)^2 =
                inward p.p (u+v) (z-p.m) := by
        dsimp only [inward]
        rw [mul_div_cancel₀ _ (by positivity : p.p+u ≠ 0), add_assoc p.p u v,
            add_assoc (p.p*p.m), ← add_mul]
        generalize hsum : u+v = s
        have hs : 0 < s := hsum ▸ add_pos hu hv
        rw [add_assoc, ← add_mul, hsum]
        field_simp
        ring
    simp only [Insertion.fee, Insertion.average, Insertion.near, Insertion.far,
        Point.square, Point.add, add_sub_cancel_right, ← h,
        add_mul (source.real (Ioo b (b+7))) (source.real (Ioi (b+7))) (phi x)]
    exact key _ _ (mul_pos a f) (mul_pos c f)

private noncomputable def observationCost (x : ℝ) :=
    0.001 * phi ((x+7)/2) +
    77 * ((Iic (-3:ℝ)).indicator phi x +
        (13200 * 0.273) * (Ioi (5.051:ℝ)).indicator phi (x+8.051))

private theorem observation_integral :
        Integrable observationCost ∧ (∫ x, observationCost x) ≤ 0.169 := by
    have i := ((phi_integrable.comp_div (by norm_num : (2:ℝ) ≠ 0)).comp_add_right
        7).const_mul (0.001:ℝ)
    have j := phi_integrable.indicator (measurableSet_Iic (a := (-3:ℝ)))
    have k := ((phi_integrable.indicator (measurableSet_Ioi (a := (5.051:ℝ)))).comp_add_right
        8.051).const_mul (13200 * 0.273 : ℝ)
    refine ⟨i.add ((j.add k).const_mul _), ?_⟩
    unfold observationCost
    rw [integral_add i (by exact (j.add k).const_mul _), integral_const_mul,
        integral_add_right_eq_self (fun y : ℝ => phi (y/2)), Measure.integral_comp_div,
        integral_const_mul, integral_add j k, integral_const_mul,
        integral_add_right_eq_self, integral_indicator measurableSet_Iic,
        integral_indicator measurableSet_Ioi, ← noise_real_eq, noise_Iic_neg, ← Q]
    have u : ∫ x, phi x = 1 := integral_gaussianPDFReal_eq_one 0 one_ne_zero
    rw [u, smul_eq_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
    linarith only [fifth_tails.1, fifth_tails.2]

private theorem fifth_overlap {q : Slice}
        (p : Projection Level.outgoing q none (61/16) 5.75 0.362 (3/64) 0.0036
            0.04081 (89/512))
        (hb : q.b ≤ 32.25) {z : ℝ} (hd : z-q.c ∈ Icc (8.413:ℝ) 8.7625)
        (x : ℝ) (s : Point) (hs : (q.history none).range (x+z) s) :
        (Insertion.mk q.b z z).fee (x+z) s ≤ survival q.b * observationCost x := by
    obtain ⟨hs, u, v, hu, hv, rfl⟩ := hs
    obtain ⟨low, high⟩ := fifth_mass (a := q.a) p.region.1 p.eligible.ordered hb
    have hB : 0 < survival q.b := Anchor.source_Ioi _
    have hx := phi_pos x
    rw [equal_fee hs.pos, observationCost, mul_add]
    refine (pair_split hu.1.pos hv.pos (mul_pos hB hx) z).trans (add_le_add
        (fifth_remote hu.1 ?_ low) ?_)
    · change 14 ≤ z-q.prev
      have gap : 5.888 < q.l-q.prev := p.gap
      linarith only [hd.1, p.start, gap]
    have hl : q.l ≤ v.m := hv.left
    have hr : v.m ≤ q.r := hv.end_le
    have h2 : (z-v.m)^2 ≤ 77 := by
        have hz : 0 ≤ z-v.m := by linarith only [hr, p.width, hd.1]
        have hzz : z-v.m ≤ 8.7625 := by linarith only [hl, p.start, hd.2]
        nlinarith only [pow_le_pow_left₀ hz hzz 2]
    have h0 : 0 < v.p := hv.pos
    unfold inward
    rcases le_or_gt x (-3) with t|t
    · rw [indicator_of_mem (mem_Iic.mpr t),
          indicator_of_notMem (show x+8.051 ∉ Ioi (5.051:ℝ) by
              simp only [mem_Ioi, not_lt]; linarith), mul_zero, add_zero]
      rw [div_le_iff₀ (by positivity)]
      linarith only [mul_le_mul_of_nonneg_right h2 (by positivity : 0 ≤ v.p*(survival q.b*phi x)),
          sq_nonneg (survival q.b*phi x)]
    · rw [indicator_of_notMem (show x ∉ Iic (-3:ℝ) from not_le.mpr t),
          indicator_of_mem (show x+8.051 ∈ Ioi (5.051:ℝ) from mem_Ioi.mpr (by linarith)),
          zero_add]
      have h : Point.Local (source.real (Ioo q.a q.b)) q.c q.r q.mean q.variance (x+z) v := by
          rw [p.start]
          exact hv
      have hf := phi_pos (x+8.051)
      have hh := (fifth_local h p.width p.moments.mean hd.1 t.le).trans
          (mul_le_mul_of_nonneg_right high (by positivity))
      calc
          _ ≤ (z-v.m)^2 * v.p := by
              rw [div_le_iff₀ (by positivity)]
              exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_left h0.le) (by positivity)
          _ ≤ 77 * (13200 * survival q.b * (phi (x+8.051) * 0.273)) :=
              mul_le_mul h2 hh h0.le (by norm_num)
          _ = _ := by ring

private theorem fifth_surcharge {q : Slice}
        (p : Projection Level.outgoing q none (61/16) 5.75 0.362 (3/64) 0.0036
            0.04081 (89/512))
        (hb : q.b ≤ 32.25) {z : ℝ} (hd : z-q.c ∈ Icc (8.413:ℝ) 8.7625) :
        (∫⁻ y, surcharge ⟨q.b,z,z⟩ (q.history none).range y) ≤
            ENNReal.ofReal (survival q.b * 0.169) := by
    have hB : 0 < survival q.b := Anchor.source_Ioi _
    have hj := (observation_integral.1.comp_sub_right z).const_mul (survival q.b)
    calc
        _ ≤ ∫⁻ y, ENNReal.ofReal (survival q.b * observationCost (y-z)) := by
            apply lintegral_mono
            intro y
            obtain ⟨x, rfl⟩ : ∃ x, y = x+z := ⟨y-z, by ring⟩
            simp only [add_sub_cancel_right]
            exact iSup_le fun s => ENNReal.ofReal_le_ofReal
                (fifth_overlap p hb hd x s.val s.property)
        _ ≤ _ := by
            rw [← ofReal_integral_eq_lintegral_ofReal hj, integral_const_mul,
                integral_sub_right_eq_self]
            · exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left
                  observation_integral.2 hB.le)
            · refine .of_forall fun y => mul_nonneg hB.le ?_
              unfold observationCost
              have i : 0 ≤ (Iic (-3:ℝ)).indicator phi (y-z) :=
                  indicator_nonneg (fun t _ => (phi_pos t).le) _
              have j : 0 ≤ (Ioi (5.051:ℝ)).indicator phi (y-z+8.051) :=
                  indicator_nonneg (fun t _ => (phi_pos t).le) _
              have f := phi_pos ((y-z+7)/2)
              positivity

private theorem excess_bound {b : ℝ} (hb : 31.75 ≤ b) :
        Excess.mean b-b ≤ 0.79 ∧ Excess.raw b ≤ 1.25 := by
    have bp : 0 < b := by linarith
    have m : Excess.mean b-b ≤ 0.79 := (Excess.mean_le bp).trans
        ((div_le_iff₀ bp).mpr (by linarith))
    exact ⟨m, le_of_mul_le_mul_left (by linarith [Excess.moment_bound b]) bp⟩

private theorem fifth_remainder {b : ℝ} (hb : 31.75 ≤ b) :
        (∫ x in Ioi b, (Ioi (b+4.795)).indicator
            (fun t => (t-(b+4.795))^2/25) x ∂source) ≤ survival b * 0.001 := by
    have h : Ioi b ∩ Ioi (b+4.795) = Ioi (b+4.795) :=
        inter_eq_right.mpr (Ioi_subset_Ioi (by linarith))
    rw [setIntegral_indicator measurableSet_Ioi, h, integral_div, ← Excess.physical]
    have e : survival (b+4.795) ≤ 0.01 * survival b := by
        have t : exp (-(b*4.795+4.795^2/2)/25) ≤ 0.01 :=
            (exp_le_exp.mpr (by linarith : -(b*4.795+4.795^2/2)/25 ≤ -5)).trans
                (by exp_bound)
        exact (Shape.tail_less (by norm_num : (0:ℝ) ≤ 4.795) b).trans
            (mul_le_mul_of_nonneg_right t (Anchor.source_Ioi _).le)
    have r := (excess_bound (by linarith : 31.75 ≤ b+4.795)).2
    have s : 0 < survival b := Anchor.source_Ioi _
    have t : 0 < survival (b+4.795) := Anchor.source_Ioi _
    change survival _ * Excess.raw _ / 25 ≤ _
    linarith only [mul_le_mul_of_nonneg_left r t.le, e, s]

/-- At price 0.92 the cone pays for the move by 4.2 units and leaves
more than the full observation charge. The two quadratic terms cancel. -/
private theorem fifth_travel {b u h : ℝ} (hb : 31.75 ≤ b)
        (hp : 0.92 ≤ (u-b)^2/25+h) :
        travel (Ioi b) (Insertion.mk b (b+4.2) (b+4.2)).send +
            ENNReal.ofReal (survival b * 0.169) < oldTail b u h := by
    let F (x : ℝ) := (b+4.2-x)^2/25
    let G (x : ℝ) := (Ioi (b+4.795)).indicator (fun t => (t-(b+4.795))^2/25) x
    let L (x : ℝ) := (4.795^2-4.2^2)/25 - (2*(4.795-4.2)/25)*(x-b)
    have fi : Integrable F (source.restrict (Ioi b)) :=
        (((moderate_const _).sub moderate_id).sq.div_const _).integrable 0 25 |>.restrict
    have gi : Integrable G (source.restrict (Ioi b)) :=
        (((moderate_id.sub (moderate_const _)).sq.div_const _).integrable 0 25
            |>.indicator measurableSet_Ioi).restrict
    have xi : Integrable (fun x => x-b) (source.restrict (Ioi b)) :=
        ((moderate_id.sub (moderate_const _)).integrable 0 25).restrict
    have li : Integrable L (source.restrict (Ioi b)) :=
        (integrable_const _).sub (xi.const_mul _)
    have f0 (x : ℝ) : 0 ≤ F x := by unfold F; positivity
    have eq (x : ℝ) : F x + L x - G x = (max 0 (4.795-(x-b)))^2 / 25 := by
        unfold F L G
        by_cases h : x ∈ Ioi (b+4.795)
        · rw [indicator_of_mem h, max_eq_left (by linarith [mem_Ioi.mp h])]
          ring
        · rw [indicator_of_notMem h, max_eq_right (by linarith [not_lt.mp (mt mem_Ioi.mpr h)])]
          ring
    have sb : 0 < survival b := Anchor.source_Ioi _
    have a : survival b * 0.17 < ∫ x in Ioi b, L x ∂source := by
        unfold L
        rw [integral_sub (integrable_const _) (xi.const_mul _), setIntegral_const,
            smul_eq_mul, integral_const_mul, ← Excess.physical, Excess.average]
        unfold survival at *
        linarith only [sb, mul_le_mul_of_nonneg_left (excess_bound hb).1 sb.le]
    have f : travel (Ioi b) (Insertion.mk b (b+4.2) (b+4.2)).send =
            ENNReal.ofReal (∫ x in Ioi b, F x ∂source) := by
        rw [ofReal_integral_eq_lintegral_ofReal fi (.of_forall f0)]
        simp [travel, Insertion.send, F]
    have fpos : 0 ≤ ∫ x in Ioi b, F x ∂source := integral_nonneg f0
    have gap : (∫ x in Ioi b, F x ∂source) + survival b * 0.169 <
            ∫ x in Ioi b, F x + L x - G x ∂source := by
        rw [integral_sub (by exact fi.add li) gi, integral_add fi li]
        have g : (∫ x in Ioi b, G x ∂source) ≤ survival b * 0.001 := fifth_remainder hb
        linarith only [a, g]
    rw [f, ← ENNReal.ofReal_add fpos (by positivity)]
    apply lt_of_lt_of_le ((ENNReal.ofReal_lt_ofReal_iff
        (lt_trans (by positivity) gap)).mpr gap)
    rw [ofReal_integral_eq_lintegral_ofReal (by exact (fi.add li).sub gi)
        (.of_forall (fun x => by rw [eq]; positivity))]
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    apply le_trans _ (le_max_right _ (ENNReal.ofReal (cone b ((u-b)^2/25+h) x)))
    apply ENNReal.ofReal_le_ofReal
    have r : 4.795 ≤ √(25*((u-b)^2/25+h)) := by
        apply le_of_sq_le_sq _ (sqrt_nonneg _)
        rw [sq_sqrt (by linarith)]
        linarith
    rw [eq, cone, abs_of_pos (sub_pos.mpr (mem_Ioi.mp hx))]
    exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (le_max_left _ _)
        (max_le_max le_rfl (sub_le_sub r le_rfl)) 2) (by norm_num)

theorem fifth_compare_price (q : Slice) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25)
        (p : Projection Level.outgoing q none (61/16) 5.75 0.362 (3/64) 0.0036
            0.04081 (89/512)) :
        q.price < 0.92 := by
    by_contra! hp
    have hl : 4.213 ≤ q.b-q.c := by
        have risk : q.base < 0.21 := p.risk
        by_contra! h
        have t := pow_le_pow_left₀ (by linarith only [p.length.1] : 0 ≤ q.b-q.c) h.le 2
        linarith only [hp, p.eligible.price_upper, risk, t]
    have hd : q.b+4.2-q.c ∈ Icc (8.413:ℝ) 8.7625 := by
        have hu : q.b-q.c < 73/16 := p.length.2
        constructor <;> linarith
    have test := p.eligible.test (q.b+4.2) (q.b+4.2) 0 le_rfl
    simp only [ENNReal.ofReal_zero, zero_mul, add_zero] at test
    have expense := fifth_surcharge p hb.2.le hd
    exact (fifth_travel hb.1.le hp).not_ge
        ((le_add_right le_rfl).trans (test.trans (add_le_add le_rfl expense)))

end Witsenhausen.Anchor.Discharge
