import Discharge.SideSound
import AnchorBinaryZone
import Discharge.Middle
import Discharge.RankMixed
import Discharge.EarlyBoard
import Discharge.Normal
import AnchorLedger
import AnchorCalParts

/-! Shape ledger motion and early calibration mass and support bounds.
The rounding draw is centered in source probability. The density bounds at
both endpoints control the first moment primitive at every split rank. -/

open MeasureTheory Set

namespace Witsenhausen.Anchor.Discharge.LocationSheets

open Shape Shape.Draw Cal

noncomputable section

variable {a b c e q l r f g : ℝ}

/-- The Gaussian density is concave as a function of source probability. -/
private theorem density_mix (h : f ≤ sourcePDF a) (k : g ≤ sourcePDF b)
        (hq : q ∈ Icc (0 : ℝ) 1) (x : ℝ) (hx : F x = (1-q)*F a + q*F b) :
        (1-q)*f + q*g ≤ sourcePDF x := by
    have ha := bend_nn x a
    have hb := bend_nn x b
    unfold bend L at ha hb
    linarith only [mul_nonneg (sub_nonneg.mpr hq.2) ha, mul_nonneg hq.1 hb,
        mul_le_mul_of_nonneg_left h (sub_nonneg.mpr hq.2),
        mul_le_mul_of_nonneg_left k hq.1, congrArg (x * ·) hx]

private theorem density_interval (h : f ≤ sourcePDF a) (k : f ≤ sourcePDF b) :
        ∀ x ∈ uIcc a b, f ≤ sourcePDF x := by
    intro x hx
    have ha := bend_nn x a
    have hb := bend_nn x b
    unfold bend L at ha hb
    rcases le_total 0 x with p|p
    · rcases le_max_iff.mp hx.2 with i|i
      · linarith only [h,ha,mul_nonneg p (sub_nonneg.mpr (F_strict.monotone i))]
      · linarith only [k,hb,mul_nonneg p (sub_nonneg.mpr (F_strict.monotone i))]
    rcases min_le_iff.mp hx.1 with i|i
    · linarith only [h,ha,mul_nonneg_of_nonpos_of_nonpos p
          (sub_nonpos.mpr (F_strict.monotone i))]
    · linarith only [k,hb,mul_nonneg_of_nonpos_of_nonpos p
          (sub_nonpos.mpr (F_strict.monotone i))]

private theorem young (hf : 0 < f) (s t : ℝ) :
        2*s*t - f*s^2 ≤ t^2/f := by
    rw [le_div_iff₀ hf]
    linarith only [sq_nonneg (f*s-t)]

private theorem bend_bound (hf : 0 < f) (h : f ≤ sourcePDF a) (k : f ≤ sourcePDF c) :
        2*bend a c ≤ dq a c ^ 2 / f := by
    have z := bend_physical (density_interval k h)
    have y := young hf (c-a) (dq a c)
    unfold bend dq at *
    linarith only [z,y]

private theorem rank_prob (h : a < b) (hq : q ∈ Icc (0 : ℝ) 1) :
        F (Shape.Q a b q) = (1-q)*F a + q*F b := by
    rw [Q_prob h, clip_id hq, Shape.mass_eq h.le]
    ring

private theorem split_bound (h : a < b) (k : c < e) (hq : q ∈ Icc (0 : ℝ) 1)
        (hf : 0 < f) (hg : 0 < g) (ha : f ≤ sourcePDF a) (hc : f ≤ sourcePDF c)
        (hb : g ≤ sourcePDF b) (he : g ≤ sourcePDF e) :
        2*bend (Shape.Q a b q) (Shape.Q c e q) ≤ (1-q)*(dq a c ^ 2 / f) + q*(dq b e ^ 2 / g) := by
    have x := rank_prob h hq
    have y := rank_prob k hq
    have z := bend_physical (density_interval (density_mix hc he hq _ y)
        (density_mix ha hb hq _ x))
    let s := Shape.Q c e q - Shape.Q a b q
    have p := mul_le_mul_of_nonneg_left (young hf s (dq a c)) (sub_nonneg.mpr hq.2)
    have t := mul_le_mul_of_nonneg_left (young hg s (dq b e)) hq.1
    unfold s at p t
    unfold dq bend at *
    linarith only [p,t,z,congrArg ((Shape.Q c e q - Shape.Q a b q) * ·) x,
        congrArg ((Shape.Q c e q - Shape.Q a b q) * ·) y]

private theorem second_bound (a c u : ℝ) (sign : ℝ)
        (h : ∀ z ∈ uIcc a c, 0 ≤ sign*(2*u-z-a)) :
        sign*(J c-J a-a^2*dq a c) ≤ sign*(2*u*bend a c) := by
    let H (z : ℝ) := sign*(2*u*bend a z - (J z-J a-a^2*dq a z))
    have d (z : ℝ) : HasDerivAt H
            (sign*(2*u-z-a)*(z-a)*sourcePDF z) z := by
        apply (((((bend_deriv a z).const_mul (2*u)).sub
            (((J_deriv z).sub_const (J a)).sub
            (((F_deriv z).sub_const (F a)).const_mul (a^2)))).const_mul sign)).congr_deriv
        ring
    have t : H a ≤ H c := compare_both d fun z hz => by
        linarith only [mul_nonneg (mul_nonneg (h z hz) (same_order hz)) (sourcePDF_pos z).le]
    have e : H a = 0 := by simp [H,bend,dq]
    rw [e] at t
    unfold H at t
    linarith only [t]

private def limit (t : Bool) : ℝ := if t then 10 else 5

private theorem limit_pos (t : Bool) : 0 < limit t := by
    cases t <;> norm_num [limit]

private def fee (t : Bool) (a f : ℝ) (i : ℤ) :=
    0.04 * limit t * (dq a (coord i) ^ 2 / f)

private theorem charge_nn (i j : ℤ) : 0 ≤ charge i j := by
    change 0 ≤ 0.10 * _ ^ 2 / min (sourcePDF _) (sourcePDF _)
    exact div_nonneg (by positivity) (le_min (sourcePDF_pos _).le (sourcePDF_pos _).le)

private theorem sag_pair (t : Bool) (n i j : ℤ) (h : i = j ∨ j = i+n) :
        0.01 * limit t * ((F (coord j)-F (coord i))^2 /
            min (sourcePDF (coord i)) (sourcePDF (coord j))) ≤ sag t n i ∧
        0.01 * limit t * ((F (coord j)-F (coord i))^2 /
            min (sourcePDF (coord i)) (sourcePDF (coord j))) ≤ sag t n j := by
    have a : charge i j ≤ max (charge i (i-n)) (charge i (i+n)) ∧
            charge j i ≤ max (charge j (j-n)) (charge j (j+n)) := by
        rcases h with rfl|rfl
        · simp only [charge,sub_self,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,
              zero_pow,mul_zero,zero_div]
          exact ⟨(charge_nn i (i-n)).trans (le_max_left _ _),
              (charge_nn i (i-n)).trans (le_max_left _ _)⟩
        exact ⟨le_max_right _ _,le_max_of_le_left (by rw [add_sub_cancel_right])⟩
    have eq : charge j i = charge i j := by
        simp only [charge,min_comm (ProbabilityTheory.gaussianPDFReal 0 25 (coord j)),
            sub_sq_comm (F (coord j))]
    rw [eq] at a
    rw [sub_sq_comm]
    unfold sag
    change 0.10 * _ ^ 2 / min (sourcePDF _) (sourcePDF _) ≤ _ ∧
        0.10 * _ ^ 2 / min (sourcePDF _) (sourcePDF _) ≤ _ at a
    simp only [mul_div_assoc] at a
    cases t <;> simp only [limit,Bool.false_eq_true,if_false,if_true] <;>
        constructor <;> linarith only [a.1,a.2]

/-- The second centered moment of the two-point draw is at most one
quarter of the squared probability span. Either grid tick pays for it. -/
private theorem grid_bound (t : Bool) {n : ℤ} (hn : 0 < n) (a : ℝ) :
        ∃ f : ℝ, 0 < f ∧ f ≤ sourcePDF a ∧
            (∀ i, f ≤ sourcePDF ((grid n a).pos i)) ∧
            (grid n a).avg (fee t a f) ≤ (grid n a).avg (sag t n) := by
    let i := low n a
    let j := high n a
    let f := min (sourcePDF (coord i)) (sourcePDF (coord j))
    have hf : 0 < f := lt_min (sourcePDF_pos _) (sourcePDF_pos _)
    have hi : coord i ≤ a := (div_le_iff₀ (by norm_num : (0:ℝ) < 8192)).mpr
        (low_bound hn a).1
    have hj : a ≤ coord j := (le_div_iff₀ (by norm_num : (0:ℝ) < 8192)).mpr
        (high_bound hn a).1
    refine ⟨f,hf,density_interval (min_le_left _ _) (min_le_right _ _) a
        (by rw [uIcc_of_le (hi.trans hj)]; exact ⟨hi,hj⟩),?_,?_⟩
    · intro k
      cases k
      · exact min_le_left _ _
      exact min_le_right _ _
    have adjacent : i = j ∨ j = i+n := by
        let x := a*8192/n
        have u : ⌊x⌋ ≤ ⌈x⌉ := Int.floor_le_ceil x
        have v : ⌈x⌉ ≤ ⌊x⌋+1 := Int.ceil_le.mpr (by
            push_cast
            exact (Int.lt_floor_add_one x).le)
        change ⌊x⌋*n = ⌈x⌉*n ∨ ⌈x⌉*n = ⌊x⌋*n+n
        rcases u.eq_or_lt with e|e
        · exact .inl (by rw [e])
        exact .inr (by rw [show ⌈x⌉ = ⌊x⌋+1 by omega,add_mul,one_mul])
    let D := 0.01 * limit t * ((F (coord j)-F (coord i))^2 / f)
    have paid : D ≤ (grid n a).avg (sag t n) := by
        obtain ⟨x,y⟩ := sag_pair t n i j adjacent
        rw [← (grid n a).const D]
        apply Draw.mono
        intro k
        cases k
        · exact x
        exact y
    let w := clip ((F a - F (coord i))/(F (coord j)-F (coord i)))
    have mean : w*F (coord j) + (1-w)*F (coord i) = F a :=
        mean_mix (F_strict.monotone hi) (F_strict.monotone hj)
    apply le_trans _ paid
    simp only [Draw.avg,Center.Mix.avg,Fintype.sum_bool,Draw.grid,mixOf,if_true,
        Bool.false_eq_true,if_false]
    change w * fee t a f j + (1-w) * fee t a f i ≤ D
    unfold fee D dq
    rw [← mean]
    field_simp
    linarith only [mul_nonneg (limit_pos t).le
        (sq_nonneg ((2*w-1)*(F (coord j)-F (coord i))))]

private theorem upper_moment (h : a < b) (hq : q ∈ Icc (0 : ℝ) 1) :
        (∫ t in Ici q, Shape.moment a b t ∂uniform) = L b - L (Shape.Q a b q) := by
    have s := moment_smooth h
    have cut : Ioi q ∩ Ioc (0:ℝ) 1 = Ioc q 1 :=
        Set.ext fun _ => ⟨fun p => ⟨p.1,p.2.2⟩,fun p => ⟨p.1,hq.1.trans_lt p.1,p.2⟩⟩
    rw [← setIntegral_congr_set Ioi_ae_eq_Ici, uniform, Measure.restrict_restrict
        measurableSet_Ioi, cut, ← intervalIntegral.integral_of_le hq.2]
    simpa only [Shape.moment,Q_one h] using
        intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hq.2 s.cont.continuousOn
            (fun t ht => s.rate t ⟨hq.1.trans_lt ht.1,ht.2⟩) (s.slope.intervalIntegrable _ _)

private theorem upper_change (x y : Draw) (h : a < b) (o : x.Ordered y)
        (hq : q ∈ Icc (0 : ℝ) 1) :
        (∫ t in Ici q, x.change₁ y a b t ∂uniform) =
            x.two y (fun i j => L (coord j) - L (Shape.Q (coord i) (coord j) q)) -
            (L b - L (Shape.Q a b q)) := by
    let U (i j : ℤ) (t : ℝ) := (Ici q).indicator (Shape.moment (coord i) (coord j)) t
    have m := x.exchange₂ y U fun i j =>
        (moment_int (o i j)).indicator measurableSet_Ici
    have eq (t : ℝ) : (Ici q).indicator (x.change₁ y a b) t =
            x.two y (fun i j => U i j t) - (Ici q).indicator (Shape.moment a b) t := by
        by_cases ht : t ∈ Ici q
        · simp only [U,indicator_of_mem ht,change₁]
        simp only [U,indicator_of_notMem ht,two,Draw.const,sub_zero]
    rw [← integral_indicator measurableSet_Ici]
    simp_rw [eq]
    rw [integral_sub m.1 ((moment_int h).indicator measurableSet_Ici),m.2,
        integral_indicator measurableSet_Ici,upper_moment h hq]
    have E (i j : Bool) : (∫ t, U (x.tick i) (y.tick j) t ∂uniform) =
            L (coord (y.tick j)) - L (Shape.Q (coord (x.tick i)) (coord (y.tick j)) q) := by
        unfold U
        rw [integral_indicator measurableSet_Ici]
        exact upper_moment (o i j) hq
    exact congrArg (· - _) (le_antisymm (x.mono₂ y fun i j => (E i j).le)
        (x.mono₂ y fun i j => (E i j).ge))

private def slopeA (a l r q z : ℝ) := 0.04*(-a^2+2*l*a+2*(r-l)*z*(1-q))
private def slopeB (b l r q z : ℝ) := 0.04*(b^2-2*r*b+2*(r-l)*z*q)

private theorem corner_bound {t : Tag} (h : a < b) (k : c < e) (hq : q ∈ Icc (0 : ℝ) 1)
        (s : Supports t a b l r) (p : a-1/64 ≤ c) (u : e ≤ b+1/64)
        (hf : 0 < f) (hg : 0 < g) (ha : f ≤ sourcePDF a) (hc : f ≤ sourcePDF c)
        (hb : g ≤ sourcePDF b) (he : g ≤ sourcePDF e) :
        (moment₂ c e - moment₂ a b)*0.04 -
        (((L e-L (Shape.Q c e q)) - (L b-L (Shape.Q a b q)))*(r-l) +
        ((L e-L c) - (L b-L a))*l)*0.08 ≤
        dq a c * slopeA a l r q (Shape.Q a b q) +
        dq b e * slopeB b l r q (Shape.Q a b q) +
        0.04 * limit t.atLeft * (dq a c ^ 2 / f) +
        0.04 * limit t.atRight * (dq b e ^ 2 / g) := by
    have x := second_bound a c (a-1/64) (-1) fun z hz => by
        have hz' : a-1/64 ≤ z := (le_min (by linarith) p).trans hz.1
        linarith only [hz']
    have y := second_bound b e (b+1/64) 1 fun z hz => by
        have hz' : z ≤ b+1/64 := hz.2.trans (max_le (by linarith) u)
        linarith only [hz']
    have i := bend_bound hf ha hc
    have j := bend_bound hg hb he
    have m := split_bound h k hq hf hg ha hc hb he
    have left : l-a+1/64 ≤ limit t.atLeft - (r-l) := by
        have z := s.left
        unfold limit
        split_ifs at z ⊢ <;> linarith only [z]
    have right : b+1/64-r ≤ limit t.atRight - (r-l) := by
        have z := s.right
        unfold limit
        split_ifs at z ⊢ <;> linarith only [z]
    have pos (v : Bool) : 0 ≤ limit v - (r-l) := by
        cases v <;> norm_num [limit] <;> linarith only [s.width]
    have w := sub_nonneg.mpr s.order
    have ab := mul_le_mul_of_nonneg_right left (bend_nn a c)
    have be := mul_le_mul_of_nonneg_right right (bend_nn b e)
    have ac := mul_le_mul_of_nonneg_left i (pos t.atLeft)
    have bd := mul_le_mul_of_nonneg_left j (pos t.atRight)
    have da := mul_nonneg (mul_nonneg w hq.1) (div_nonneg (sq_nonneg (dq a c)) hf.le)
    have db := mul_nonneg (mul_nonneg w (sub_nonneg.mpr hq.2))
        (div_nonneg (sq_nonneg (dq b e)) hg.le)
    have mid := mul_le_mul_of_nonneg_left m w
    have eq := congrArg (fun v => (r-l)*Shape.Q a b q*v)
        (congrArg₂ (· - ·) (rank_prob k hq) (rank_prob h hq))
    have first : moment₂ a b = J b-J a := second_moment h
    have last : moment₂ c e = J e-J c := second_moment k
    rw [first,last]
    unfold slopeA slopeB
    unfold bend dq at *
    linarith only [x,y,ab,be,ac,bd,da,db,mid,eq]

private theorem whole_change (x y : Draw) (h : a < b) (o : x.Ordered y) :
        (∫ t, x.change₁ y a b t ∂uniform) =
            x.two y (fun i j => L (coord j) - L (coord i)) - (L b-L a) := by
    have eq : (∫ t, x.change₁ y a b t ∂uniform) =
            ∫ t in Ici 0, x.change₁ y a b t ∂uniform := by
        rw [← integral_indicator measurableSet_Ici]
        apply integral_congr_ae
        filter_upwards [uniform_ae] with t ht
        exact (indicator_of_mem (mem_Ici.mpr ht.1.le) _).symm
    rw [eq,upper_change x y h o (left_mem_Icc.mpr zero_le_one), Cal.Q_zero h]
    have m (i j : Bool) :
            L (y.pos j) - L (Shape.Q (x.pos i) (y.pos j) 0) = L (y.pos j) - L (x.pos i) := by
        rw [Cal.Q_zero (o i j)]
    exact congrArg (· - _) (le_antisymm (x.mono₂ y fun i j => (m i j).le)
        (x.mono₂ y fun i j => (m i j).ge))

theorem ledger_motion (pass : Pass) (t : Tag) (a b l r : ℝ)
        (adm : t.admits pass a b) (s : Supports t a b l r) :
        StepTest (t.X pass a) (t.Y pass b) a b l r
            ((t.X pass a).two (t.Y pass b) (t.due pass)) := by
    intro q hq
    let x := t.X pass a
    let y := t.Y pass b
    have o : x.Ordered y := Tag.sorted adm
    have ab : a < b := by linarith only [t.length adm]
    obtain ⟨px,kx,py,ky⟩ := t.regular pass
    obtain ⟨f,hf,ha,hc,left⟩ := grid_bound t.atLeft px a
    obtain ⟨g,hg,hb,he,right⟩ := grid_bound t.atRight py b
    have cx : x.avg (fun i => dq a (coord i)) = 0 := by
        simp only [dq,Draw.sub,Draw.const]
        exact sub_self (F a) ▸ congrArg (· - F a) (Draw.centered px a)
    have cy : y.avg (fun j => dq b (coord j)) = 0 := by
        simp only [dq,Draw.sub,Draw.const]
        exact sub_self (F b) ▸ congrArg (· - F b) (Draw.centered py b)
    let A := slopeA a l r q (Shape.Q a b q)
    let B := slopeB b l r q (Shape.Q a b q)
    have bound : x.two y (fun i j =>
            (moment₂ (coord i) (coord j) - moment₂ a b)*0.04 -
            (((L (coord j)-L (Shape.Q (coord i) (coord j) q)) -
            (L b-L (Shape.Q a b q)))*(r-l) +
            ((L (coord j)-L (coord i)) - (L b-L a))*l)*0.08) ≤
            x.two y (fun i j => dq a (coord i)*A + dq b (coord j)*B +
                fee t.atLeft a f i + fee t.atRight b g j) := by
        apply Draw.mono₂
        intro i j
        have lo : a - 1/64 ≤ x.pos i := by
            have v : (t.dx pass : ℝ) ≤ 128 := by exact_mod_cast kx
            unfold pos coord x Tag.X
            linarith only [v,(abs_le.mp (near px a i)).2]
        have hi : y.pos j ≤ b + 1/64 := by
            have v : (t.dy pass : ℝ) ≤ 128 := by exact_mod_cast ky
            unfold pos coord y Tag.Y
            linarith only [v,(abs_le.mp (near py b j)).1]
        exact corner_bound ab (o i j) hq s lo hi hf hg ha (hc i) hb (he j)
    simp only [sub₂,add₂,mul₂] at bound
    have const₂ (d : ℝ) : x.two y (fun _ _ => d) = d := by simp only [two,Draw.const]
    have fst (v : ℤ → ℝ) : x.two y (fun i _ => v i) = x.avg v := by
        simp only [two,Draw.const]
    have snd (v : ℤ → ℝ) : x.two y (fun _ j => v j) = y.avg v := x.const _
    simp only [const₂,fst,snd,cx,cy,zero_mul,zero_add] at bound
    rw [upper_change x y ab o hq,whole_change x y ab o,change₂]
    unfold Tag.due
    rw [add₂,fst,snd]
    simp only [sub₂,fst,snd]
    apply le_trans _ (add_le_add left right)
    convert bound using 1
    ring

/- The phase and the measured center width determine both central cuts.
Keep the linear mode of each trial edge before bounding its higher modes. -/

private theorem affine_edge (d : Fin 10 → ℤ) {z : ℝ} (hz : |z| ≤ 1)
        (A B D : ℤ) (ha : d 0 = A) (hb : d 1 = B)
        (hd : ∑ i : Fin 8, |d i.succ.succ| ≤ D) :
        |Nine.eval d z - (A+B*z)/10^14| ≤ (D : ℝ)/10^14 := by
    unfold Nine.eval
    rw [Fin.sum_univ_succ, Fin.sum_univ_succ,ha,
        show d (0 : Fin 9).succ = B from hb,
        show Reference.mode z (0 : Fin 10).val = 1 from rfl,
        show Reference.mode z (0 : Fin 9).succ.val = z from rfl, mul_one, ← add_assoc,
        add_div, add_sub_cancel_left, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 10^14)]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    have t := Int.cast_le (R := ℝ) |>.mpr hd
    push_cast at t
    refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum fun i _ => ?_).trans t)
    rw [abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hz _)

private def edge (e : Extended) (l : Bool) := (Nine.atPhase (midpoint e.toFirst)).edge l

set_option maxHeartbeats 1000000 in
private theorem positions (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e) (l : Bool) :
        edge e l 0 ∈ Icc (3.1:ℝ) 3.49 ∧ |e.t l-edge e l 0| ≤ 0.00061 ∧
        edge e l 1 ∈ Icc (9.77:ℝ) 10.16 ∧ |e.v l-edge e l 1| ≤ 0.0104 ∧
        edge e l 2 ∈ Icc (16.66:ℝ) 17.09 ∧ |e.u l-edge e l 2| ≤ 0.0336 ∧
        edge e l 3 ∈ Icc (23.9:ℝ) 24.46 ∧
        e.w l-edge e l 3 ∈ Icc (-0.205:ℝ) 0.225 ∧ edge e l 4 = 31.625 := by
    let z := 16*outward (midpoint e.toFirst) l / 3
    have hz : |z| ≤ 1 := by
        unfold z
        rw [abs_div,abs_mul,abs_outward]
        norm_num
        linarith only [m.shift]
    have ht : e.t l - 3*z/16 ∈ Icc (6.588134765625/2:ℝ) (6.5904541015625/2) := by
        have p := (h l).center
        cases l <;> norm_num [z,midpoint,outward] <;> constructor <;> linarith only [p.1,p.2]
    have b (i : Fin 5) (A B D : ℤ) (ha : Nine.edges i 0 = A) (hb : Nine.edges i 1 = B)
            (hd : ∑ k : Fin 8, |Nine.edges i k.succ.succ| ≤ D) :
            |edge e l i - (A+B*z)/10^14| ≤ (D:ℝ)/10^14 :=
        affine_edge _ hz _ _ _ ha hb hd
    have a := b 0 329464061725980 18750000000000 1600000000 rfl rfl (by decide +kernel)
    have v := b 1 996365880773884 19204416293137 4900000000 rfl rfl (by decide +kernel)
    have u := b 2 1687239584439033 20106142920306 7900000000 rfl rfl (by decide +kernel)
    have w := b 3 2416893675220715 21390712354269 10300000000 rfl rfl (by decide +kernel)
    have y := b 4 3162500000000000 0 0 rfl rfl (by decide +kernel)
    norm_num [abs_le] at a v u w y hz
    obtain ⟨p₁,p₂⟩ := (h l).first
    obtain ⟨q₁,q₂⟩ := (h l).second
    obtain ⟨r₁,r₂⟩ := (h l).third
    obtain ⟨h₁,h₂⟩ := ht
    simp only [abs_le,mem_Icc]
    refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,?_⟩ <;>
        linarith only [a,v,u,w,y,hz,h₁,h₂,p₁,p₂,q₁,q₂,r₁,r₂]

private theorem pdf_le (x U : ℝ) (h : Real.exp (-(x^2/50)) ≤ U/0.08) : sourcePDF x ≤ U := by
    have z : sourcePDF 0 ≤ 0.08 := by
        rw [sourcePDF,source_pdf,mul_zero]
        linarith only [phi_zero_lt]
    rw [le_div_iff₀ (by norm_num)] at h
    rw [sourcePDF_exp]
    linarith only [mul_le_mul_of_nonneg_right z (Real.exp_pos (-(x^2/50))).le,h]

private theorem le_pdf (x L : ℝ) (h : L/0.07978 ≤ Real.exp (-(x^2/50))) : L ≤ sourcePDF x := by
    have z : 0.07978 ≤ sourcePDF 0 := by
        rw [sourcePDF,source_pdf,mul_zero]
        linarith only [phi_zero_gt]
    rw [div_le_iff₀ (by norm_num)] at h
    rw [sourcePDF_exp]
    linarith only [mul_le_mul_of_nonneg_right z (Real.exp_pos (-(x^2/50))).le,h]

private theorem cut_error {x y p u d : ℝ} (hx : p ≤ x) (hy : p ≤ y)
        (hp : 0 ≤ p) (hu : sourcePDF p ≤ u) (h : |x-y| ≤ d) :
        |survival x - survival y| ≤ u*d := by
    obtain ⟨z,hz,v⟩ := density_secant y x
    have k := (sourcePDF_mono hp ((le_min hy hx).trans hz.1)).trans hu
    rw [dq,F_tail,F_tail] at v
    rw [show survival x - survival y = -(sourcePDF z*(x-y)) by linarith only [v],
        abs_neg,abs_mul,abs_of_pos (sourcePDF_pos z)]
    exact mul_le_mul k h (abs_nonneg _) ((sourcePDF_pos z).le.trans k)

private theorem tail_growth {x y d k : ℝ} (hx : x ∈ Icc (23.9:ℝ) 24.46)
        (hy : y ∈ Icc (23.9:ℝ) 24.46) (h : y-x ≤ d) (kd : 0 ≤ d)
        (hk : Real.exp (1.03*d) ≤ k) :
        survival x ≤ k * survival y := by
    have pos (t : ℝ) : 0 < survival t := Witsenhausen.Anchor.source_Ioi t
    rcases le_total x y with v|v
    · let H (z : ℝ) := Real.exp (1.03*(z-x))*(1-F z)
      have der (z : ℝ) : HasDerivAt H
              (Real.exp (1.03*(z-x))*(1.03*survival z-sourcePDF z)) z := by
          apply (((((hasDerivAt_id' z).sub_const x).const_mul 1.03).exp).mul
              ((F_deriv z).const_sub 1)).congr_deriv
          rw [F_tail]
          ring
      have a : H x ≤ H y := compare_both der fun z hz => by
          have t := uIcc_subset_Icc hx hy hz
          have c : 0 < z := by linarith only [t.1]
          have b : 25/z ≤ 1.05 := (div_le_iff₀ c).mpr (by linarith only [t.1])
          have w : 0 ≤ 1.03*survival z-sourcePDF z := by
              linarith only [Excess.mills c,mul_le_mul_of_nonneg_left
                  (show z+25/z ≤ 25*1.03 by linarith only [t.2,b]) (pos z).le]
          exact mul_nonneg (mul_nonneg (Real.exp_pos _).le w) (sub_nonneg.mpr v)
      simp only [H,F_tail,sub_sub_cancel,sub_self,mul_zero,Real.exp_zero,one_mul] at a
      exact a.trans (mul_le_mul_of_nonneg_right ((Real.exp_le_exp.mpr
          (show 1.03*(y-x) ≤ 1.03*d by linarith only [h])).trans hk) (pos y).le)
    exact (survival_mono v).trans (le_mul_of_one_le_left (pos y).le
        ((Real.one_le_exp_iff.mpr (by positivity)).trans hk))

private theorem tails :
        (∀ x ∈ Icc (3.1:ℝ) 3.49, survival x ∈ Icc (0.14:ℝ) 0.34) ∧
        (∀ x ∈ Icc (9.77:ℝ) 10.16, survival x ∈ Icc (0.019:ℝ) 0.031) ∧
        (∀ x ∈ Icc (16.66:ℝ) 17.09, survival x ∈ Icc (0.0003:ℝ) 0.00047) ∧
        (∀ x ∈ Icc (23.9:ℝ) 24.46, survival x ∈ Icc (4.8e-7:ℝ) 9.3e-7) ∧
        (∀ x : ℝ, 29.78 ≤ x → survival x ∈ Icc (0:ℝ) 1.4e-9) := by
    have at0 : survival 0 = 1/2 := by rw [survival_eq,zero_div,Q_zero]
    have t : survival 3.1 ≤ 0.34 := by
        obtain ⟨x,hx,h⟩ := density_secant 0 3.1
        rw [dq,F_tail,F_tail] at h
        rw [uIcc_of_le (by norm_num : (0:ℝ) ≤ 3.1)] at hx
        linarith only [at0,h,sourcePDF_mono hx.1 hx.2,le_pdf 3.1 0.065 (by exp_bound)]
    refine ⟨fun x hx => ⟨le_trans ?_ (survival_mono hx.2),(survival_mono hx.1).trans t⟩,
        fun x hx => ⟨le_trans ?_ (survival_mono hx.2),(survival_mono hx.1).trans ?_⟩,
        fun x hx => ⟨le_trans ?_ (survival_mono hx.2),(survival_mono hx.1).trans ?_⟩,
        fun x hx => ⟨le_trans ?_ (survival_mono hx.2),(survival_mono hx.1).trans ?_⟩,
        fun x hx => ⟨measureReal_nonneg,(survival_mono hx).trans ?_⟩⟩
    · linarith only [Excess.mills (T := 3.49) (by norm_num),le_pdf 3.49 0.062 (by exp_bound)]
    · linarith only [Excess.mills (T := 10.16) (by norm_num),le_pdf 10.16 0.01 (by exp_bound)]
    · linarith only [mills_upper (T := 9.77) (by norm_num),pdf_le 9.77 0.012 (by exp_bound)]
    · linarith only [Excess.mills (T := 17.09) (by norm_num),le_pdf 17.09 0.00023 (by exp_bound)]
    · linarith only [mills_upper (T := 16.66) (by norm_num),pdf_le 16.66 0.000312 (by exp_bound)]
    · linarith only [Excess.mills (T := 24.46) (by norm_num),le_pdf 24.46 5e-7 (by exp_bound)]
    · linarith only [mills_upper (T := 23.9) (by norm_num),pdf_le 23.9 8.8e-7 (by exp_bound)]
    · linarith only [mills_upper (T := 29.78) (by norm_num),pdf_le 29.78 1.6e-9 (by exp_bound)]

private structure MassBound (X M lo hi err : ℝ) : Prop where
    range : X ∈ Icc lo hi
    scale : X / M ∈ Icc (1-err) (1+err)

private theorem mass_bound {X M lo hi err : ℝ} (h : X ∈ Icc lo hi) (p : 0 < M)
        (l : (1-err)*M ≤ X) (r : X ≤ (1+err)*M) : MassBound X M lo hi err :=
    ⟨h,(le_div_iff₀ p).mpr l,(div_le_iff₀ p).mpr r⟩

private theorem center_mass (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e) :
        MassBound (mass (-e.t true) (e.t false)) (mass (-edge e true 0) (edge e false 0))
            0.32 0.72 0.0004 := by
    have fact (l : Bool) :
            survival (e.t l) ∈ Icc (0.14:ℝ) 0.34 ∧
            survival (edge e l 0) ∈ Icc (0.14:ℝ) 0.34 ∧
            |survival (e.t l) - survival (edge e l 0)| ≤ 0.067*0.00061 := by
        obtain ⟨x,y,_⟩ := positions e h m l
        have z : e.t l ∈ Icc (3.1:ℝ) 3.49 := by
            constructor <;> linarith only [(h l).t.1,(h l).t.2]
        exact ⟨tails.1 _ z,tails.1 _ x,cut_error z.1 x.1 (by norm_num)
            (pdf_le 3.1 0.067 (by exp_bound)) y⟩
    have u := fact true
    have v := fact false
    rw [Shape.mass_eq (by linarith only [(h true).t.1,(h false).t.1] :
        -e.t true ≤ e.t false),Shape.mass_eq (by linarith only
        [(positions e h m true).1.1,(positions e h m false).1.1] :
        -edge e true 0 ≤ edge e false 0),F_flip,F_flip,F_tail,F_tail]
    simp only [abs_le,mem_Icc] at u v
    apply mass_bound <;> try constructor
    all_goals linarith only [u,v]

set_option maxHeartbeats 800000 in
private theorem side_mass (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e) (l : Bool) :
        MassBound (mass (e.t l) (e.v l)) (mass (edge e l 0) (edge e l 1)) 0.1 0.34 0.002 ∧
        MassBound (mass (e.v l) (e.u l)) (mass (edge e l 1) (edge e l 2)) 0.018 0.031 0.008 ∧
        MassBound (mass (e.u l) (e.w l)) (mass (edge e l 2) (edge e l 3))
            0.00029 0.00047 0.037 ∧
        MassBound (mass (e.w l) (e.moving l)) (mass (edge e l 3) (edge e l 4))
            4.7e-7 9.3e-7 0.25 := by
    obtain ⟨a,da,b,db,c,dc,d,dd,y⟩ := positions e h m l
    have A : e.t l ∈ Icc (3.1:ℝ) 3.49 := by
        constructor <;> linarith only [(h l).t.1,(h l).t.2]
    have B : e.v l ∈ Icc (9.77:ℝ) 10.16 := by
        constructor <;> linarith only [(h l).v.1,(h l).v.2]
    have C : e.u l ∈ Icc (16.66:ℝ) 17.09 := by
        constructor <;> linarith only [(h l).u.1,(h l).u.2]
    have D : e.w l ∈ Icc (23.9:ℝ) 24.46 := by
        constructor <;> linarith only [(h l).w.1,(h l).w.2]
    have E : 29.78 ≤ e.moving l := by linarith only [(m.position l).1]
    have ea := abs_le.mp (cut_error A.1 a.1 (by norm_num) (pdf_le 3.1 0.067 (by exp_bound)) da)
    have eb := abs_le.mp (cut_error B.1 b.1 (by norm_num) (pdf_le 9.77 0.012 (by exp_bound)) db)
    have ec := abs_le.mp (cut_error C.1 c.1 (by norm_num) (pdf_le 16.66 0.000312
        (by exp_bound)) dc)
    have ed := abs_le.mp (cut_error D.1 d.1 (by norm_num) (pdf_le 23.9 8.8e-7 (by exp_bound))
        (abs_le.mpr ⟨by linarith only [dd.1],dd.2⟩))
    have low : survival (edge e l 3) ≤ 1.27 * survival (e.w l) :=
        tail_growth d D dd.2 (by norm_num) (by exp_bound)
    have high : survival (e.w l) ≤ 1.24 * survival (edge e l 3) :=
        tail_growth D d (d := 0.205) (by linarith only [dd.1]) (by norm_num) (by exp_bound)
    obtain ⟨t,v,u,w,z⟩ := tails
    simp only [mem_Icc] at t v u w z
    refine ⟨?_,?_,?_,?_⟩
    · rw [Cal.mass_tail (by linarith only [A.2,B.1]),Cal.mass_tail (by linarith only [a.2,b.1])]
      apply mass_bound <;> try constructor
      all_goals linarith only [t _ A,t _ a,v _ B,v _ b,ea,eb]
    · rw [Cal.mass_tail (by linarith only [B.2,C.1]),Cal.mass_tail (by linarith only [b.2,c.1])]
      apply mass_bound <;> try constructor
      all_goals linarith only [v _ B,v _ b,u _ C,u _ c,eb,ec]
    · rw [Cal.mass_tail (by linarith only [C.2,D.1]),Cal.mass_tail (by linarith only [c.2,d.1])]
      apply mass_bound <;> try constructor
      all_goals linarith only [u _ C,u _ c,w _ D,w _ d,ec,ed]
    · rw [y,Cal.mass_tail (by linarith only [D.2,E]),Cal.mass_tail (by linarith only [d.2])]
      apply mass_bound <;> try constructor
      all_goals linarith only [w _ D,w _ d,z _ E,z 31.625 (by norm_num),low,high]

private structure BandData where
    lo : ℝ
    hi : ℝ
    err : ℝ
    center : ℝ

private def row : Fin 5 → BandData :=
    ![⟨0.32,0.72,0.0004,0⟩,⟨0.1,0.34,0.002,6.568⟩,⟨0.018,0.031,0.008,13.312⟩,
      ⟨0.00029,0.00047,0.037,20.387⟩,⟨4.7e-7,9.3e-7,0.25,27.914⟩]

private def index : Fin 9 → Fin 5 := ![4,3,2,1,0,1,2,3,4]

private theorem tile_mass (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e) (i : Fin 9) :
        let I := (early e).tile i
        let R := row (index i)
        MassBound I.m I.P.m R.lo R.hi R.err := by
    have flip {x y u v l r d : ℝ} (p : MassBound (mass x y) (mass u v) l r d) :
            MassBound (mass (-y) (-x)) (mass (-v) (-u)) l r d := by
        rwa [mass_flip,mass_flip]
    obtain ⟨a,b,c,d⟩ := side_mass e h m true
    obtain ⟨A,B,C,D⟩ := side_mass e h m false
    fin_cases i
    · exact flip d
    · exact flip c
    · exact flip b
    · exact flip a
    · exact center_mass e h m
    · exact A
    · exact B
    · exact C
    · exact D

private def inner : Fin 8 → Fin 9 := ![1,2,3,4,4,5,6,7]
private def outer : Fin 8 → Fin 9 := ![0,1,2,3,5,6,7,8]

private theorem links (e : Extended) (j : Fin 8) :
        ((early e).link j).A = (early e).tile (inner j) ∧
        ((early e).link j).B = (early e).tile (outer j) := by
    fin_cases j <;> exact ⟨rfl,rfl⟩

private def Safe (x y k : ℝ) : Prop :=
    0 < 1-x ∧ 0 ≤ 1-k ∧ 0 ≤ k ∧ k ≤ 5/16 ∧
        (1-k)*(1+x) ≤ 1-y ∧ 1+y ≤ (1+k)*(1-x)

private theorem scales (e : Extended) (j : Fin 8) :
        Safe (row (index (inner j))).err (row (index (outer j))).err
            ((early e).link j).rates.cap := by
    have a : Safe 0.0004 0.002 (1/256) := by norm_num [Safe]
    have b : Safe 0.002 0.008 (1/64) := by norm_num [Safe]
    have c : Safe 0.008 0.037 (1/16) := by norm_num [Safe]
    have d : Safe 0.037 0.25 (5/16) := by norm_num [Safe]
    fin_cases j
    · exact d
    · exact c
    · exact b
    · exact a
    · exact a
    · exact b
    · exact c
    · exact d

theorem early_ratio (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e) (j : Fin 8) :
        |((early e).link j).t| ≤ ((early e).link j).rates.cap := by
    obtain ⟨p,lo,hi,_,a,b⟩ := scales e j
    obtain ⟨x,y⟩ := (tile_mass e h m (inner j)).scale
    obtain ⟨v,w⟩ := (tile_mass e h m (outer j)).scale
    unfold Link.t Cal.ratio
    rw [(links e j).1,(links e j).2,abs_le,le_sub_iff_add_le,sub_le_iff_le_add,
        le_div_iff₀ (p.trans_le x),div_le_iff₀ (p.trans_le x)]
    constructor
    · rw [neg_add_eq_sub]
      exact (mul_le_mul_of_nonneg_left y lo).trans (a.trans v)
    rw [add_comm _ (1:ℝ)]
    exact w.trans (b.trans (mul_le_mul_of_nonneg_left x (by linarith only [hi])))

private def centerInt : Fin 5 → ℤ := ![0,6568,13312,20387,27914]

private theorem coefficients (i : Fin 5) :
        |Nine.curves i 0 0 - centerInt i * 10^11| +
            ∑ k : Fin 9, |Nine.curves i 0 k.succ| ≤ 22000000000000 ∧
        ∑ j : Fin 15, ∑ k : Fin 10, |Nine.curves i j.succ k| ≤ 12500000000000 := by
    fin_cases i <;> decide +kernel

private theorem coeff_bounds (i : Fin 5) {z : ℝ} (hz : |z| ≤ 1) :
        |Nine.eval (Nine.curves i 0) z - (row i).center| ≤ 0.22 ∧
        ∑ j : Fin 15, |Nine.eval (Nine.curves i j.succ) z| ≤ 0.125 := by
    have c : (row i).center = (centerInt i : ℝ) * 10^11 / 10^14 := by
        fin_cases i <;> norm_num [row,centerInt,Matrix.cons_val_zero',Matrix.cons_val_succ']
    obtain ⟨x,y⟩ := coefficients i
    replace x := Int.cast_le (R := ℝ) |>.mpr x
    replace y := Int.cast_le (R := ℝ) |>.mpr y
    push_cast at x y
    have bound (d : Fin 10 → ℤ) (j : Fin 10) :
            |(d j : ℝ) * Reference.mode z j| ≤ |(d j : ℝ)| := by
        rw [abs_mul]
        exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hz _)
    constructor
    · unfold Nine.eval
      rw [c,← sub_div,abs_div,abs_of_pos (by norm_num : (0:ℝ) < 10^14),
          div_le_iff₀ (by norm_num), Fin.sum_univ_succ,
          show Reference.mode z (0 : Fin 10).val = 1 from rfl,mul_one,
          add_sub_right_comm]
      refine (abs_add_le _ _).trans ((add_le_add le_rfl
          ((Finset.abs_sum_le_sum_abs _ _).trans
          (Finset.sum_le_sum fun k _ => bound (Nine.curves i 0) k.succ))).trans ?_)
      linarith only [x]
    unfold Nine.eval
    simp_rw [abs_div,abs_of_pos (by norm_num : (0:ℝ) < 10^14)]
    rw [← Finset.sum_div,div_le_iff₀ (by norm_num)]
    refine (Finset.sum_le_sum fun j _ => (Finset.abs_sum_le_sum_abs _ _).trans
        (Finset.sum_le_sum fun k _ => bound (Nine.curves i j.succ) k)).trans ?_
    linarith only [y]

private def location (i : Fin 9) :=
    if i.val < 4 then -(row (index i)).center else (row (index i)).center

private theorem tile_bounds (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e)
        (i : Fin 9) :
        let P := ((early e).tile i).P
        P.high-P.low ≤ 0.25 ∧ location i - 0.35 ≤ P.low ∧ P.high ≤ location i + 0.35 := by
    let P := ((early e).tile i).P
    let l := decide (i.val < 4)
    let z := 16*outward (midpoint e.toFirst) l / 3
    have hz : |z| ≤ 1 := by
        unfold z
        rw [abs_div,abs_mul,abs_outward]
        norm_num
        linarith only [m.shift]
    have eq : P.coeff = fun j => Nine.eval (Nine.curves (index i) j) z := by
        unfold P z l
        fin_cases i <;> rfl
    have mirrored : P.mirror = l := by
        unfold P l
        fin_cases i <;> rfl
    have ord : P.a < P.b := (EarlyBoard.early_nominal e h m i).ordered
    have lo := curve_dev P ord (left_mem_Icc.mpr ord.le)
    have hi := curve_dev P ord (right_mem_Icc.mpr ord.le)
    obtain ⟨a,b⟩ := coeff_bounds (index i) hz
    rw [eq,mirrored] at lo hi
    have lc : location i = if l then -(row (index i)).center else (row (index i)).center := by
        simp only [location,l,decide_eq_true_eq]
    change P.physical P.b-P.physical P.a ≤ 0.25 ∧ location i - 0.35 ≤ P.physical P.a ∧
        P.physical P.b ≤ location i + 0.35
    rw [lc]
    rw [abs_le] at a lo hi
    split_ifs at lo hi ⊢ <;> refine ⟨?_,?_,?_⟩ <;> linarith only [a,b,lo,hi]

private def Room (x y : BandData) (d : ℝ) (s : Grade) :=
    0 < x.lo ∧ 0 < y.lo ∧ 0 ≤ s.allowance ∧
    x.hi ≤ s.allowance*y.lo ∧ y.hi ≤ s.allowance*x.lo ∧
    s.gap + 0.825 ≤ d ∧ d + 0.825 ≤ 10

private theorem room (j : Fin 8) :
        ∃ s, Room (row (index j.castSucc)) (row (index j.succ))
            (location j.succ - location j.castSucc) s := by
    have first : Room (row 0) (row 1) (6.568-0) .medium := by
        norm_num [Room,row,Grade.allowance,Grade.gap,Matrix.cons_val_zero,Matrix.cons_val_one]
    have second : Room (row 1) (row 2) (13.312-6.568) .medium := by
        norm_num [Room,row,Grade.allowance,Grade.gap,Matrix.cons_val_one,Matrix.cons_val_two,
            Matrix.vecHead,Matrix.vecTail]
    have third : Room (row 2) (row 3) (20.387-13.312) .medium := by
        norm_num [Room,row,Grade.allowance,Grade.gap,Matrix.cons_val_two,Matrix.cons_val_three,
            Matrix.vecHead,Matrix.vecTail]
    have fourth : Room (row 3) (row 4) (27.914-20.387) .outer := by
        norm_num [Room,row,Grade.allowance,Grade.gap,Matrix.cons_val_three,Matrix.cons_val_four,
            Matrix.cons_val_two,Matrix.vecHead,Matrix.vecTail]
    have rev {x y : BandData} {s : Grade} {a b : ℝ} (h : Room x y (b-a) s) :
            Room y x (-a - -b) s := by
        rw [neg_sub_neg]
        obtain ⟨u,v,p,k,w,d,e⟩ := h
        exact ⟨v,u,p,w,k,d,e⟩
    fin_cases j
    · exact ⟨_,rev fourth⟩
    · exact ⟨_,rev third⟩
    · exact ⟨_,rev second⟩
    · have p := rev first
      rw [neg_zero] at p
      exact ⟨_,p⟩
    · exact ⟨_,first⟩
    · exact ⟨_,second⟩
    · exact ⟨_,third⟩
    · exact ⟨_,fourth⟩

private theorem oriented (J : Link)
        (p : Cal.Range J.last J.L.m J.R.m
            (J.L.P.low+0.2*J.t) (J.L.P.high+0.2*J.t)
            (J.R.P.low+ -0.2*J.t) (J.R.P.high+ -0.2*J.t)) :
        Oriented J.rev J.last J.A.m J.B.m
            (J.A.P.low+J.c*J.t) (J.A.P.high+J.c*J.t)
            (J.B.P.low+ -J.c*J.t) (J.B.P.high+ -J.c*J.t) := by
    cases h : J.rev <;>
        simpa only [Oriented,Link.A,Link.B,Link.c,Link.sign,h,Bool.false_eq_true,
            if_false,if_true,neg_mul,one_mul,neg_neg] using p

theorem early_box (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e) (j : Fin 8) :
        let J := (early e).link j
        Oriented J.rev J.last J.A.m J.B.m
            (J.A.P.low+J.c*J.t) (J.A.P.high+J.c*J.t)
            (J.B.P.low+ -J.c*J.t) (J.B.P.high+ -J.c*J.t) := by
    let P := early e
    let z := (P.link j).t
    have u : |z| ≤ 5/16 := (early_ratio e h m j).trans (scales e j).2.2.2.1
    obtain ⟨s,x,y,pos,f,g,d,w⟩ := room j
    obtain ⟨a,b⟩ := (tile_mass e h m j.castSucc).range
    obtain ⟨c,k⟩ := (tile_mass e h m j.succ).range
    obtain ⟨v,l,r⟩ := tile_bounds e h m j.castSucc
    obtain ⟨V,L,R⟩ := tile_bounds e h m j.succ
    have ratio := And.intro (b.trans (f.trans (mul_le_mul_of_nonneg_left c pos)))
        (k.trans (g.trans (mul_le_mul_of_nonneg_left a pos)))
    apply oriented
    change Cloud.Rates ((early e).tile j.castSucc).m ((early e).tile j.succ).m
        (((early e).tile j.castSucc).P.low+0.2*z) (((early e).tile j.castSucc).P.high+0.2*z)
        (((early e).tile j.succ).P.low+ -0.2*z) (((early e).tile j.succ).P.high+ -0.2*z)
    apply Grade.rates (t := s) ratio (x.trans_le a) (y.trans_le c)
    · linarith only [v]
    · linarith only [V]
    · linarith only [d,L,r,(abs_le.mp u).2]
    · linarith only [w,R,l,(abs_le.mp u).1]

end

/- Two posterior caps for the fifth crossing. On the initial slope interval
the excess above a cap costs a translated tail mean. Beyond it we use a
uniform Gaussian bound and charge the whole remaining source tail. -/

open RankMixed
open scoped ENNReal

private def fifthCap (i : ℤ) : Option ℕ :=
    if i ≤ 384 then some 640 else if i ≤ 512 then some 960 else none

open Parameters
noncomputable section

variable {a b d y h x δ K B : ℝ}

private theorem upper_of_majorant {M : ℝ → ℝ}
        (i : IntegrableOn M (Ioi a) source)
        (p : (∫ x in Ioi a, M x ∂source) ≤ 0)
        (le : ∀ x, a < x → ∀ d, Level.fifth.accepts a b x d → signedWeight y h d ≤ M x) :
        Level.fifth.upper a b y h := by
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part i,sub_nonpos] at p
    have v := (ENNReal.toReal_le_toReal i.lintegral_lt_top.ne i.neg.lintegral_lt_top.ne).mp p
    refine le_trans ?_ (v.trans ?_)
    · apply lintegral_mono_ae
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with z hz
      exact iSup_le fun u => ENNReal.ofReal_le_ofReal (le z hz _ u.property)
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with z hz
    exact le_iInf fun u => ENNReal.ofReal_le_ofReal (neg_le_neg (le z hz _ u.property))

private def excessPart (t x : ℝ) := (Ioi t).indicator (fun u => u-t) x

private theorem excess_nn (t x : ℝ) : 0 ≤ excessPart t x := by
    unfold excessPart
    by_cases p : x ∈ Ioi t
    · rw [indicator_of_mem p]
      exact sub_nonneg.mpr (mem_Ioi.mp p).le
    rw [indicator_of_notMem p]

private theorem excess_int (t : ℝ) : Integrable (excessPart t) source :=
    ((moderate_id.integrable 0 25).sub (integrable_const t)).indicator measurableSet_Ioi

private theorem excess_bound (ha : 31.75 ≤ a) (ht : a ≤ x) :
        (∫ z in Ioi a, excessPart x z ∂source) ≤ 0.8 * survival x := by
    unfold excessPart
    rw [setIntegral_indicator measurableSet_Ioi,inter_eq_right.mpr (Ioi_subset_Ioi ht),
        ← Excess.physical,Excess.average,mul_comm]
    have u : 0 < x := by linarith only [ha,ht]
    exact mul_le_mul_of_nonneg_right ((Excess.mean_le u).trans
        ((div_le_iff₀ u).mpr (by linarith only [ha,ht]))) (Witsenhausen.Anchor.source_Ioi _).le

private def budget (a h δ K B x : ℝ) :=
    0.19*excessPart a x - h + K*0.19*excessPart (a+δ) x +
        (Ioi (a+53/16)).indicator (fun _ => B) x

private theorem budget_bound {U : ℝ} (ha : 31.75 ≤ a)
        (hδ : 0 ≤ δ) (hk : 0 ≤ K) (hb : 0 ≤ B)
        (fall : Real.exp (-(31.75*δ+δ^2/2)/25) ≤ U)
        (room : 0.19*0.8-h + K*0.19*0.8*U + 0.0121*B ≤ 0) :
        (∫ x in Ioi a, budget a h δ K B x ∂source) ≤ 0 := by
    have shift (t : ℝ) (p : 0 ≤ t) {V : ℝ} (e : Real.exp (-(31.75*t+t^2/2)/25) ≤ V) :
            survival (a+t) ≤ V*survival a :=
        (Shape.tail_less p a).trans (mul_le_mul_of_nonneg_right
            ((Shape.factor_mono p ha).trans e) (Shape.tail_pos a).le)
    have u := (excess_bound ha (le_add_of_nonneg_right hδ)).trans
        (mul_le_mul_of_nonneg_left (shift δ hδ fall) (by norm_num))
    have v := shift (53/16) (by norm_num) (V := 0.0121) (by exp_bound)
    have i : IntegrableOn (fun x => 0.19*excessPart a x-h) (Ioi a) source :=
        (((excess_int a).const_mul 0.19).sub (integrable_const h)).integrableOn
    have j := ((excess_int (a+δ)).const_mul (K*0.19)).integrableOn (s := Ioi a)
    have k := ((integrable_const (μ := source) B).indicator
        (measurableSet_Ioi (a := a+53/16))).integrableOn (s := Ioi a)
    have ij : IntegrableOn (fun x => 0.19*excessPart a x-h + K*0.19*excessPart (a+δ) x)
            (Ioi a) source := i.add j
    unfold budget
    rw [integral_add ij k,integral_add i j,
        integral_sub ((excess_int a).const_mul _).restrict (integrable_const _),
        integral_const_mul,integral_const_mul,setIntegral_const,smul_eq_mul,
        setIntegral_indicator measurableSet_Ioi,inter_eq_right.mpr
            (Ioi_subset_Ioi (le_add_of_nonneg_right (by norm_num : (0:ℝ) ≤ 53/16))),
        setIntegral_const,smul_eq_mul]
    change 0.19 * _ - survival a * h + K*0.19*_ + survival (a+53/16)*B ≤ 0
    linarith only [excess_bound ha le_rfl,mul_le_mul_of_nonneg_left u hk,
        mul_le_mul_of_nonneg_right v hb,
        mul_nonpos_of_nonpos_of_nonneg room (show 0 ≤ survival a from (Shape.tail_pos a).le)]

private theorem far_weight (hy : h ≤ y)
        (hb : (y-h+1)*Real.exp (y^2/2) ≤ B) (d : ℝ) :
        signedWeight y h d ≤ phi y * B := by
    have one : Real.exp (-((y-d)^2/2)) ≤ 1 :=
        Real.exp_le_one_iff.mpr (by linarith only [sq_nonneg (y-d)])
    have lin : (d-y)*Real.exp (-((y-d)^2/2)) ≤ 1 := by
        rw [Real.exp_neg,← div_eq_mul_inv,div_le_one (Real.exp_pos _)]
        linarith only [Real.add_one_le_exp ((y-d)^2/2),sq_nonneg (y-d+1)]
    have t : (d-h)*Real.exp (-((y-d)^2/2)) ≤ y-h+1 := by
        linarith only [lin,mul_le_mul_of_nonneg_left one (sub_nonneg.mpr hy)]
    apply le_trans _ (mul_le_mul_of_nonneg_left hb (phi_pos y).le)
    rw [signedWeight,phi_exp (y-d),phi_exp y,Real.exp_neg (y^2/2)]
    have z := mul_le_mul_of_nonneg_left t (phi_pos 0).le
    have e := (Real.exp_pos (y^2/2)).ne'
    rw [mul_assoc (phi 0),mul_left_comm _ (y-h+1),inv_mul_cancel₀ e,mul_one]
    linarith only [z]

private theorem weight_bound (hy : 1 ≤ y) (hh : h ≤ y) (ht : h ≤ 0.6)
        (hp : 0.19*δ ≤ h)
        (hk : 0 ≤ K) (hb : (y-h+1)*Real.exp (y^2/2) ≤ B)
        (hm : Real.exp (y*0.63) ≤ 1+K) (hx : a < x)
        (hd : Level.fifth.accepts a b x d) :
        signedWeight y h d ≤ phi y * budget a h δ K B x := by
    have p : excessPart a x = x-a := indicator_of_mem (mem_Ioi.mpr hx) _
    have u : 0 ≤ K*0.19*excessPart (a+δ) x :=
        mul_nonneg (by positivity) (excess_nn _ _)
    rcases le_or_gt x (a+53/16) with v|v
    · have s : d ≤ 0.19*(x-a) := hd.2.1 v
      have z : 0 ≤ d := hd.1
      have top : d ≤ 0.63 := by linarith only [s,v]
      have e : phi (y-d) = phi y * Real.exp (y*d-d^2/2) := by
          rw [phi_exp (y-d),phi_exp y,mul_assoc,← Real.exp_add]
          congr 2
          ring
      rw [signedWeight,e,mul_left_comm]
      apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
      rw [budget,p,indicator_of_notMem (notMem_Ioi.mpr v),add_zero]
      rcases le_total d h with m|m
      · have j : 1 ≤ Real.exp (y*d-d^2/2) :=
            Real.one_le_exp_iff.mpr (by
                linarith only [mul_nonneg (show 0 ≤ y-d/2 by linarith only [hy,top]) z])
        linarith only [mul_le_mul_of_nonpos_left j (sub_nonpos.mpr m),s,u]
      have j := (Real.exp_le_exp.mpr (show y*d-d^2/2 ≤ y*0.63 by
          linarith only [sq_nonneg d,mul_le_mul_of_nonneg_left top
              (show 0 ≤ y by linarith only [hy])])).trans hm
      have t : x-(a+δ) ≤ excessPart (a+δ) x := by
          rcases lt_or_ge (a+δ) x with t|t
          · exact (indicator_of_mem (mem_Ioi.mpr t) (fun w => w-(a+δ))).ge
          exact (sub_nonpos.mpr t).trans (excess_nn _ _)
      have w : d-h ≤ 0.19*excessPart (a+δ) x := by linarith only [s,t,hp]
      linarith only [mul_le_mul_of_nonneg_left j (sub_nonneg.mpr m),
          mul_le_mul_of_nonneg_left w hk,s]
    apply (far_weight hh hb d).trans
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    rw [budget,p,indicator_of_mem (mem_Ioi.mpr v)]
    linarith only [v,ht,u]

private theorem cap_upper {U : ℝ} (ha : 31.75 ≤ a) (b : ℝ)
        (hδ : 0 ≤ δ) (hk : 0 ≤ K) (hb : 0 ≤ B)
        (hy : 1 ≤ y) (hh : h ≤ y) (ht : h ≤ 0.6) (hp : 0.19*δ ≤ h)
        (e : Real.exp (y^2/2) ≤ B/(y-h+1))
        (hm : Real.exp (y*0.63) ≤ 1+K)
        (fall : Real.exp (-(31.75*δ+δ^2/2)/25) ≤ U)
        (room : 0.19*0.8-h + K*0.19*0.8*U + 0.0121*B ≤ 0) :
        Level.fifth.upper a b y h := by
    have bound : (y-h+1)*Real.exp (y^2/2) ≤ B := by
        rw [mul_comm]
        exact (le_div_iff₀ (by linarith only [hh])).mp e
    have i : Integrable (budget a h δ K B) source :=
        ((((excess_int a).const_mul 0.19).sub (integrable_const h)).add
            ((excess_int (a+δ)).const_mul (K*0.19))).add
            ((integrable_const B).indicator measurableSet_Ioi)
    refine upper_of_majorant (i.const_mul (phi y)).integrableOn ?_
        (fun _ hx _ hd => weight_bound hy hh ht hp hk bound hm hx hd)
    rw [integral_const_mul]
    exact mul_nonpos_of_nonneg_of_nonpos (phi_pos _).le (budget_bound ha hδ hk hb fall room)

private theorem fifth_caps (ha : 31.75 ≤ a) (b : ℝ) :
        Caps Level.fifth a b fifthCap := by
    intro i
    unfold fifthCap
    split
    · next w =>
        change Level.fifth.ceiling a b (point i) (640/2048)
        refine ⟨by norm_num,1.5,(point_le w).trans (by norm_num [point]),?_⟩
        apply cap_upper (δ := 1.6) (K := 1.6) (B := 7) (U := 0.13) ha b <;>
            first | exp_bound | norm_num
    split
    · next w =>
        change Level.fifth.ceiling a b (point i) (960/2048)
        refine ⟨by norm_num,2,(point_le w).trans (by norm_num [point]),?_⟩
        apply cap_upper (δ := 2.25) (K := 2.6) (B := 19) (U := 0.06) ha b <;>
            first | exp_bound | norm_num
    trivial

end

private theorem span1 :
        Span.test ⟨174,192,256,224⟩ fifthCap 23 1408 = true := by decide +kernel

private theorem span2 :
        Span.test ⟨192,224,256,224⟩ fifthCap 23 1408 = true := by decide +kernel

private theorem span3 :
        Span.test ⟨224,256,256,224⟩ fifthCap 23 1408 = true := by decide +kernel

private theorem span4 :
        Span.test ⟨256,288,256,224⟩ fifthCap 23 1408 = true := by decide +kernel

private theorem span5 :
        Span.test ⟨288,320,256,224⟩ fifthCap 23 1408 = true := by decide +kernel

private theorem span6 :
        Span.test ⟨320,352,256,224⟩ fifthCap 23 1408 = true := by decide +kernel

theorem fifth_first (a b c d : ℝ)
        (ha : a ∈ Icc Level.fifth.minimum Level.fifth.maximum)
        (_ : c-a ∈ Ioo Level.fifth.offset Level.fifth.top)
        (hr : b-c ∈ Ioo 0 Level.fifth.length)
        (hd : d ∈ Icc Level.fifth.height (11/8)) : Level.fifth.banned a b c d := by
    have risk : Level.fifth.risk ≤ ((23:ℤ):ℝ)/100 := by norm_num [Level.fifth]
    have len : b-c ≤ point 1408 := hr.2.le.trans (by norm_num [point,Level.fifth])
    have lo : 0.68 ≤ d := hd.1
    have hi := hd.2
    have caps := fifth_caps ha.1 b
    left
    rcases le_total d (3/4) with p|p
    · apply excludes span1 caps risk len
      norm_num [point]
      exact ⟨by linarith only [lo],p⟩
    rcases le_total d (7/8) with q|q
    · apply excludes span2 caps risk len
      norm_num [point]
      exact ⟨p,q⟩
    rcases le_total d 1 with r|r
    · apply excludes span3 caps risk len
      norm_num [point]
      exact ⟨q,r⟩
    rcases le_total d (9/8) with s|s
    · apply excludes span4 caps risk len
      norm_num [point]
      exact ⟨r,s⟩
    rcases le_total d (5/4) with v|v
    · apply excludes span5 caps risk len
      norm_num [point]
      exact ⟨s,v⟩
    apply excludes span6 caps risk len
    norm_num [point]
    exact ⟨v,hi⟩

/- For larger displacements, use risk alone. Each cut certifies an upper
posterior value h/256 up to the observation (u-n)/256. The exponential
support has slope c/256, and p counts millionths of noise mass below
-n/256. The row test accumulates the improvement in the quadratic bound
and compares it to the maximum price over the full displacement interval. -/

open Fix

private structure Cut where
    h : ℤ
    c : ℤ
    n : ℤ
    p : ℤ

private def Cut.massTest (v : Cut) : Bool :=
    let n := v.n
    let E := expDnN (-n^2*2^23)
    decide (0 ≤ v.p ∧ ((n = 0 ∧ 2*v.p ≤ 1000000) ∨
        (224 ≤ n ∧ 0 ≤ E ∧ v.p*one*(n^4+6*n^2*256^2+3*256^4) ≤
            398900*E*(n^3*256+5*n*256^3))))

private def Cut.capTest (v : Cut) (s u : ℤ) : Bool :=
    let t := s+848
    let y := u-v.n
    let A := (y^2 + 2*v.c*(y-v.h) + v.c^2 - 2*256^2)*128 - t*(325*256+5*t)
    decide (464 ≤ s ∧ 768 ≤ y ∧ 232 ≤ v.h ∧ 0 < v.c ∧
        100*256^2*expUpN (A*2^16) ≤ 99*v.h*v.c*one)

noncomputable section

private theorem mass_test (v : Cut) (test : v.massTest = true) :
        (v.p : ℝ)/1000000 ≤ noise.real (Iic (-point v.n)) := by
    rw [noise_Iic_neg]
    unfold Cut.massTest at test
    obtain ⟨_,(⟨e,h⟩|⟨n,p,l⟩)⟩ := of_decide_eq_true test
    · rw [e,show point 0 = 0 by norm_num [point],Q_zero]
      replace h := Int.cast_le (R := ℝ) |>.mpr h
      push_cast at h
      linarith only [h]
    have hn : 0.875 ≤ point v.n := by
        apply le_trans _ (point_le n)
        norm_num [point]
    have he := expDnN_le (-v.n^2*2^23)
    rw [show val (-v.n^2*2^23) = -(point v.n^2/2) by
        unfold val point
        push_cast
        ring] at he
    refine le_Q_of (N := [0,5,0,1]) (D := [3,0,6,0,1]) (R := [3,0,1])
        (c := -24) (by linarith only [hn]) (by norm_num) (by norm_num) (by norm_num)
        (by
            have : 0 < point v.n := by linarith only [hn]
            simp only [pe]
            positivity)
        (fun x => by simp only [pe]; ring) (fun x => by simp only [pe,pd,padd]; ring)
        (by norm_num) ?_ he (val_nonneg p) ?_
    · norm_num [pe]
      have b := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 0.875) hn 2
      have q : 5 ≤ 3+point v.n*(point v.n*(6+point v.n*point v.n)) := by
          linarith only [b,sq_nonneg (point v.n^2)]
      exact le_trans (by norm_num : (24:ℝ) ≤ 5^2)
          (pow_le_pow_left₀ (by norm_num) q 2)
    simp only [pe]
    have k : 0 < point v.n := by linarith only [hn]
    apply (le_div_iff₀ (by positivity)).mpr
    replace l := Int.cast_le (R := ℝ) |>.mpr l
    push_cast at l
    rw [one_eq] at l
    have diff := mul_nonneg (show (0:ℝ) ≤ 0.39894228-0.3989 by norm_num)
        (mul_nonneg (val_nonneg p) (show 0 ≤ point v.n^3+5*point v.n by positivity))
    unfold val point at *
    linarith only [l,diff]

variable {a b y h c t d : ℝ}

private theorem near_cap (hy : 3 ≤ y) (hh : 0.9 ≤ h) (p : 0 ≤ d) (v : d ≤ 0.68) :
        signedWeight y h d ≤ phi y * (-h) := by
    have e : phi (y-d) = phi y * Real.exp (y*d-d^2/2) := by
        rw [phi_exp (y-d),phi_exp y,mul_assoc,← Real.exp_add]
        congr 2
        ring
    rw [signedWeight,e,mul_left_comm]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    have k := (Real.quadratic_le_exp_of_nonneg (show 0 ≤ 2.65*d by positivity)).trans
        (Real.exp_le_exp.mpr (show 2.65*d ≤ y*d-d^2/2 by
            linarith only [mul_nonneg p (show 0 ≤ y-d/2-2.65 by linarith only [hy,v])]))
    have q : 1 ≤ (h-d)*(2.65+2.65^2*d/2) := by
        linarith only [mul_nonneg (sub_nonneg.mpr hh)
            (show 0 ≤ 2.65+2.65^2*d/2 by positivity),
            mul_nonneg p (sub_nonneg.mpr v),v]
    linarith only [mul_le_mul_of_nonneg_left k (show 0 ≤ h-d by linarith only [hh,v]),
        mul_le_mul_of_nonneg_left q p]

private def peak (y h c : ℝ) := y^2/2+c*(y-h)+c^2/2-1

private theorem remote_cap (hc : 0 < c) (y h d : ℝ) :
        signedWeight y h d ≤ phi y * (Real.exp (peak y h c)/c) := by
    rw [signedWeight,phi_exp (y-d),phi_exp y]
    have e := mul_le_mul_of_nonneg_right (Real.add_one_le_exp (c*(d-h)-1))
        (Real.exp_pos (-((y-d)^2/2))).le
    rw [← Real.exp_add] at e
    have g : Real.exp (c*(d-h)-1 + -((y-d)^2/2)) ≤
            Real.exp (-(y^2/2)) * Real.exp (peak y h c) := by
        rw [← Real.exp_add,Real.exp_le_exp,peak]
        linarith only [sq_nonneg (y-d+c)]
    rw [← mul_div_assoc,le_div_iff₀ hc]
    linarith only [mul_le_mul_of_nonneg_left (e.trans g) (phi_pos 0).le]

private def dropRate (t : ℝ) := t*(325/256+t*5/256)

private theorem cap_from_peak (ha : 31.75 ≤ a) (ht : 5 ≤ t) (hb : a+t < b)
        (hy : 3 ≤ y) (hh : 0.9 ≤ h) (hc : 0 < c)
        (ok : Real.exp (peak y h c - dropRate t) ≤ 0.99*h*c) :
        Level.fifth.ceiling a b y h := by
    let S := Real.exp (peak y h c)/c
    let W := (Ioi (a+t)).indicator (fun _ => S+h)
    have hp : 0 < h := by linarith only [hh]
    have tp : 0 ≤ t := by linarith only [ht]
    have sp : 0 < S := div_pos (Real.exp_pos _) hc
    have i : Integrable (fun x => W x - h) source :=
        ((integrable_const _).indicator measurableSet_Ioi).sub (integrable_const _)
    refine ⟨hp.le,y,le_rfl,upper_of_majorant (M := fun x => phi y*(W x-h))
        (i.const_mul _).integrableOn ?_ ?_⟩
    · have fall : survival (a+t) ≤ Real.exp (-dropRate t)*survival a := by
          refine (Shape.tail_less tp a).trans
              (mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr ?_) (Shape.tail_pos _).le)
          unfold dropRate
          linarith only [mul_le_mul_of_nonneg_left ha tp,sq_nonneg t,tp]
      have dec : Real.exp (-dropRate t) ≤ 0.01 := by
          refine (Real.exp_le_exp.mpr ?_).trans (show Real.exp (-6) ≤ 0.01 by exp_bound)
          unfold dropRate
          linarith only [ht,sq_nonneg t]
      have p : Real.exp (-dropRate t)*S ≤ 0.99*h := by
          unfold S
          rw [← mul_div_assoc,div_le_iff₀ hc,mul_comm (Real.exp _),← Real.exp_add,← sub_eq_add_neg]
          exact ok
      have q : Real.exp (-dropRate t)*(S+h) ≤ h := by
          linarith only [p,mul_le_mul_of_nonneg_right dec hp.le]
      unfold W
      rw [integral_const_mul,integral_sub ((integrable_const _).indicator
          measurableSet_Ioi).restrict (integrable_const _),
          setIntegral_indicator measurableSet_Ioi,inter_eq_right.mpr
              (Ioi_subset_Ioi (le_add_of_nonneg_right tp)),setIntegral_const,setIntegral_const,
          smul_eq_mul,smul_eq_mul]
      apply mul_nonpos_of_nonneg_of_nonpos (phi_pos _).le
      change survival (a+t)*(S+h)-survival a*h ≤ 0
      linarith only [mul_le_mul_of_nonneg_right fall (add_pos sp hp).le,
          mul_le_mul_of_nonneg_left q (show 0 ≤ survival a from (Shape.tail_pos _).le)]
    intro x _ d hd
    by_cases p : x ∈ Ioi (a+t)
    · simp only [W,indicator_of_mem p,add_sub_cancel_right]
      exact remote_cap hc y h d
    have k : d ≤ 0.68 := hd.2.2 ((notMem_Ioi.mp p).trans_lt hb)
    simp only [W,indicator_of_notMem p,zero_sub]
    exact near_cap hy hh hd.1 k

private theorem cap_test {s u : ℤ} (v : Cut) (test : v.capTest s u = true)
        (ha : 31.75 ≤ a) (hb : a + point (s+848) < b) :
        Level.fifth.ceiling a b (point u - point v.n) (point v.h) := by
    let y := u-v.n
    let t := s+848
    let A := (y^2+2*v.c*(y-v.h)+v.c^2-2*256^2)*128 - t*(325*256+5*t)
    unfold Cut.capTest at test
    obtain ⟨lo,j,h,c,k⟩ := of_decide_eq_true test
    have hp : 0 < point v.c := by
        apply lt_of_eq_of_lt _ (point_lt c)
        norm_num [point]
    apply cap_from_peak (c := point v.c) ha _ hb _ _ hp
    · have eq : peak (point u-point v.n) (point v.h) (point v.c) - dropRate (point t) =
              val (A*2^16) := by
          unfold peak dropRate A t y val point
          push_cast
          ring
      rw [eq]
      apply (le_expUpN _).trans
      change 100*256^2*expUpN (A*2^16) ≤ 99*v.h*v.c*one at k
      replace k := Int.cast_le (R := ℝ) |>.mpr k
      push_cast at k
      rw [one_eq] at k
      unfold point val
      linarith only [k]
    · have p := point_le lo
      unfold point at *
      push_cast
      linarith only [p]
    · have p := point_le j
      unfold point at *
      push_cast at p
      linarith only [p]
    exact (show 0.9 ≤ point 232 by norm_num [point]).trans (point_le h)

/-- M majorizes the action quadratic and leaves room for later cuts.
The credit v bounds the pointwise reduction, and p is its guaranteed mean. -/
private def Floor (a b d v p : ℝ) : Prop :=
    ∃ M : ℝ → ℝ, Integrable M noise ∧ (∀ z, d^2-v ≤ M z) ∧
        (∀ z x, Level.fifth.allowedValue a b (d+z) x → quad d 0 0 z x ≤ M z) ∧
        (∫ z, M z ∂noise) ≤ d^2 - p

private theorem floor_zero (a b d : ℝ) : Floor a b d 0 0 := by
    refine ⟨fun _ => d^2,integrable_const _,fun _ => by simp,?_,by simp⟩
    intro z x _
    unfold quad
    linarith only [sq_nonneg (d-x)]

private theorem floor_step {v w p z m : ℝ} (prev : Floor a b d v p)
        (hv : v ≤ w) (hw : w ≤ (d-h)^2) (hd : h ≤ d)
        (cap : Level.fifth.ceiling a b y h) (cut : d+z ≤ y)
        (prob : m ≤ noise.real (Iic z)) :
        Floor a b d w (p + (w-v)*m) := by
    obtain ⟨M,i,lo,hi,k⟩ := prev
    let G := (Iic z).indicator (fun _ => w-v)
    have j : Integrable G noise := (integrable_const _).indicator measurableSet_Iic
    refine ⟨fun t => M t-G t,i.sub j,?_,?_,?_⟩
    · intro t
      dsimp only
      by_cases e : t ∈ Iic z
      · rw [show G t = w-v from indicator_of_mem e _]
        linarith only [lo t]
      rw [show G t = 0 from indicator_of_notMem e _]
      linarith only [lo t,hv]
    · intro t x hx
      dsimp only
      by_cases e : t ∈ Iic z
      · rw [show G t = w-v from indicator_of_mem e _]
        obtain ⟨p,u,r,q⟩ := cap
        have xh := hx h ⟨p,u,by linarith only [r,cut,mem_Iic.mp e],q⟩
        unfold quad
        linarith only [pow_le_pow_left₀ (sub_nonneg.mpr hd) (sub_le_sub_left xh d) 2,lo t,hw]
      rw [show G t = 0 from indicator_of_notMem e _,sub_zero]
      exact hi t x hx
    rw [integral_sub i j]
    unfold G
    rw [integral_indicator measurableSet_Iic,setIntegral_const,smul_eq_mul]
    linarith only [k,mul_le_mul_of_nonneg_left prob (sub_nonneg.mpr hv)]

private theorem floor_excludes {v p r : ℝ} (f : Floor a b d v p) (h : v ≤ d^2)
        (k : 0.23 + d*(2*r-d)/25 < p) : Level.fifth.Excludes a b d r := by
    obtain ⟨M,i,lo,hi,e⟩ := f
    have pos : 0 ≤ᵐ[noise] M := .of_forall fun z => (sub_nonneg.mpr h).trans (lo z)
    refine ⟨0,0,∫ z, M z ∂noise,⟨le_rfl,zero_le_one⟩,le_rfl,integral_nonneg_of_ae pos,?_,?_⟩
    · rw [ofReal_integral_eq_lintegral_ofReal i pos]
      exact lintegral_mono fun z => iSup_le fun x =>
          ENNReal.ofReal_le_ofReal (hi z _ x.property)
    change 0*(0.08*(r-d))+(1-0)*(0.23+d*(2*r-d)/25)+0*0.23 <
        2*0*d+(1-0)*d^2 - ∫ z, M z ∂noise
    linarith only [k,e]

end

private def Cut.loss (v : Cut) (l : ℤ) := (l-v.h)^2

private def sweep (s l u : ℤ) : List Cut → ℤ → ℤ → Bool × ℤ
    | [], _, p => (true,p)
    | v :: vs, w, p =>
        let m := v.loss l
        let next := sweep s l u vs m (p+(m-w)*v.p)
        (v.capTest s u && v.massTest && decide (w ≤ m ∧ v.h ≤ l) && next.1,next.2)

private theorem sweep_bound {s l u : ℤ} (ha : 31.75 ≤ a) (hb : a + point (s+848) < b)
        (hd : d ∈ Icc (point l) (point u)) (vs : List Cut) (w p : ℤ)
        (ok : (sweep s l u vs w p).1 = true) (win : (w:ℝ)/256^2 ≤ d^2)
        (prev : Floor a b d (w/256^2) (p/(256^2*1000000))) :
        ∃ m : ℝ, m ≤ d^2 ∧ Floor a b d m ((sweep s l u vs w p).2/(256^2*1000000)) := by
    induction vs generalizing w p with
    | nil => exact ⟨_,win,prev⟩
    | cons v vs ih =>
        simp only [sweep,Bool.and_eq_true,decide_eq_true_eq] at ok
        obtain ⟨⟨⟨cap,prob⟩,h,k⟩,next⟩ := ok
        have diff : (v.loss l:ℝ)/256^2 = (point l-point v.h)^2 := by
            unfold Cut.loss point
            push_cast
            ring
        have hv := point_le k
        have hc := cap_test v cap ha hb
        have hp := hc.1
        have pos := sub_nonneg.mpr hv
        refine ih _ _ next ?_ ?_
        · rw [diff]
          exact pow_le_pow_left₀ pos (by linarith only [hp,hd.1]) _
        have up := div_le_div_of_nonneg_right (Int.cast_le (R := ℝ) |>.mpr h)
            (by norm_num : (0:ℝ) ≤ 256^2)
        have sq := pow_le_pow_left₀ pos (sub_le_sub_right hd.1 (point v.h)) 2
        have e := floor_step prev up (diff.le.trans sq) (hv.trans hd.1) hc
            (by linarith only [hd.2] : d + -point v.n ≤ point u - point v.n) (mass_test v prob)
        convert e using 1
        push_cast
        ring

private def peakAt (l u r : ℤ) := min u (max l r)

private def paid (s r l u : ℤ) (vs : List Cut) : Bool :=
    let v := sweep s l u vs 0 0
    let x := peakAt l u r
    decide (v.1 = true ∧ 230000*256^2 + 40000*x*(2*r-x) < v.2)

private theorem row_bound {s r l u : ℤ} {vs : List Cut} {w : ℝ}
        (ok : paid s r l u vs = true) (ha : 31.75 ≤ a)
        (hb : a + point (s+848) < b) (hw : w ≤ point r)
        (hd : d ∈ Icc (point l) (point u)) (pos : 0 ≤ d) :
        Level.fifth.Excludes a b d w := by
    unfold paid at ok
    obtain ⟨p,k⟩ := of_decide_eq_true ok
    obtain ⟨v,le,h⟩ := sweep_bound ha hb hd vs 0 0 p (by simpa using sq_nonneg d)
        (by simpa using floor_zero a b d)
    apply floor_excludes h le
    have upper : d*(2*point r-d) ≤ point (peakAt l u r)*(2*point r-point (peakAt l u r)) := by
        have j : l ≤ u := by
            by_contra! x
            exact (point_lt x).not_ge (hd.1.trans hd.2)
        unfold peakAt
        rcases le_total r l with e|e
        · rw [max_eq_left e,min_eq_right j]
          linarith only [mul_nonneg (sub_nonneg.mpr hd.1)
              (show 0 ≤ d+point l-2*point r by linarith only [point_le e,hd.1])]
        rw [max_eq_right e]
        rcases le_total r u with t|t
        · rw [min_eq_right t]
          linarith only [sq_nonneg (point r-d)]
        rw [min_eq_left t]
        linarith only [mul_nonneg (sub_nonneg.mpr hd.2)
            (show 0 ≤ 2*point r-point u-d by linarith only [point_le t,hd.2])]
    replace k := Int.cast_lt (R := ℝ) |>.mpr k
    push_cast at k
    have j := mul_le_mul_of_nonneg_left hw pos
    unfold point at upper j
    linarith only [k,upper,j]
private theorem test1 : paid 464 752 1616 1664
        [⟨1360,381,512,22598⟩,⟨1144,282,568,13197⟩,⟨784,166,648,5670⟩,
         ⟨448,109,720,2454⟩] = true := by decide +kernel

private theorem test2 : paid 752 864 1616 1664
        [⟨1216,269,472,32297⟩,⟨1024,200,512,22598⟩,⟨808,146,552,15459⟩,
         ⟨592,111,592,10340⟩,⟨304,84,656,5185⟩,⟨232,79,680,3944⟩] = true := by decide +kernel

private theorem test3 : paid 864 928 1616 1664
        [⟨1240,265,440,42275⟩,⟨1024,189,480,30125⟩,⟨760,130,528,19466⟩,
         ⟨520,98,568,13197⟩,⟨400,87,592,10340⟩,⟨232,76,640,6195⟩] = true := by decide +kernel

private theorem test4 : paid 928 976 1616 1664
        [⟨1336,295,400,57958⟩,⟨1144,220,440,42275⟩,⟨928,159,480,30125⟩,
         ⟨736,122,512,22598⟩,⟨496,93,552,15459⟩,⟨232,74,616,8036⟩] = true := by decide +kernel

private theorem test5 : paid 976 1024 1616 1664
        [⟨1240,249,408,54517⟩,⟨928,154,464,34593⟩,⟨736,119,496,26139⟩,
         ⟨496,91,536,18043⟩,⟨376,82,560,14290⟩,⟨232,73,600,9515⟩] = true := by decide +kernel

private theorem test6 : paid 1024 1072 1616 1664
        [⟨1216,234,400,57958⟩,⟨952,157,448,39578⟩,⟨760,121,480,30125⟩,
         ⟨544,94,512,22598⟩,⟨376,80,544,16708⟩,⟨232,72,584,11226⟩] = true := by decide +kernel

private theorem test7 : paid 1072 1120 1616 1664
        [⟨1192,220,392,61557⟩,⟨1024,170,424,48098⟩,⟨856,133,448,39578⟩,
         ⟨616,100,488,28074⟩,⟨376,79,528,19466⟩,⟨232,71,568,13197⟩] = true := by decide +kernel

private theorem test8 : paid 1120 1168 1616 1664
        [⟨1264,241,368,73313⟩,⟨1072,178,400,57958⟩,⟨760,115,448,39578⟩,
         ⟨568,93,480,30125⟩,⟨376,77,512,22598⟩,⟨232,70,552,15459⟩] = true := by decide +kernel

private theorem test9 : paid 1168 1232 1616 1664
        [⟨1312,253,344,86517⟩,⟨1144,194,376,69233⟩,⟨880,132,416,51232⟩,
         ⟨664,101,448,39578⟩,⟨424,79,488,28074⟩,⟨232,68,536,18043⟩] = true := by decide +kernel

private theorem test10 : paid 1232 1328 1616 1664
        [⟨1264,226,336,91233⟩,⟨1072,168,368,73313⟩,⟨808,117,408,54517⟩,
         ⟨592,91,440,42275⟩,⟨400,76,472,32297⟩,⟨232,67,512,22598⟩] = true := by decide +kernel

private theorem test11 : paid 1328 1408 1616 1664
        [⟨832,115,376,69233⟩,⟨448,77,432,45114⟩,⟨232,65,480,30125⟩] = true := by decide +kernel

private theorem test12 : paid 464 736 1536 1616
        [⟨1264,333,488,28074⟩,⟨1072,253,536,18043⟩,⟨856,183,584,11226⟩,
         ⟨664,141,624,7375⟩,⟨328,97,704,2975⟩] = true := by decide +kernel

private theorem test13 : paid 736 864 1536 1616
        [⟨1168,253,440,42275⟩,⟨880,163,496,26139⟩,⟨664,122,536,18043⟩,
         ⟨496,101,568,13197⟩,⟨232,80,640,6195⟩] = true := by decide +kernel

private theorem test14 : paid 864 976 1536 1616
        [⟨1192,245,400,57958⟩,⟨904,159,456,37019⟩,⟨712,122,488,28074⟩,
         ⟨520,98,520,20983⟩,⟨400,87,544,16708⟩,⟨232,76,592,10340⟩] = true := by decide +kernel

private theorem test15 : paid 976 1088 1536 1616
        [⟨1072,192,392,61557⟩,⟨832,135,432,45114⟩,⟨592,101,472,32297⟩,
         ⟨376,82,512,22598⟩,⟨232,73,552,15459⟩] = true := by decide +kernel

private theorem test16 : paid 1088 1232 1536 1616
        [⟨1120,194,352,81957⟩,⟨832,128,400,57958⟩,⟨568,94,440,42275⟩,
         ⟨352,77,480,30125⟩,⟨232,70,512,22598⟩] = true := by decide +kernel

private theorem test17 : paid 1232 1408 1536 1616
        [⟨1072,168,320,101113⟩,⟨808,117,360,77555⟩,⟨400,76,424,48098⟩,
         ⟨232,67,464,34593⟩] = true := by decide +kernel

private theorem test18 : paid 464 672 1344 1536
        [⟨976,220,480,30125⟩,⟨784,166,520,20983⟩,⟨448,109,592,10340⟩,
         ⟨232,89,656,5185⟩] = true := by decide +kernel

private theorem test19 : paid 672 816 1344 1536
        [⟨1096,234,392,61557⟩,⟨904,175,432,45114⟩,⟨688,130,472,32297⟩,
         ⟨520,107,504,24315⟩,⟨376,92,536,18043⟩,⟨232,82,584,11226⟩] = true := by decide +kernel

private theorem test20 : paid 816 960 1344 1536
        [⟨1096,216,352,81957⟩,⟨928,168,384,65314⟩,⟨712,125,424,48098⟩,
         ⟨520,100,456,37019⟩,⟨376,87,488,28074⟩,⟨232,77,528,19466⟩] = true := by decide +kernel

private theorem test21 : paid 960 1152 1344 1536
        [⟨1096,200,312,106264⟩,⟨928,157,344,86517⟩,⟨664,110,384,65314⟩,
         ⟨496,92,416,51232⟩,⟨328,79,448,39578⟩,⟨232,74,480,30125⟩] = true := by decide +kernel

private theorem test22 : paid 1152 1408 1344 1536
        [⟨856,128,296,116943⟩,⟨640,99,328,96100⟩,⟨328,74,384,65314⟩,
         ⟨232,68,408,54517⟩] = true := by decide +kernel

private theorem test23 : paid 464 864 1088 1344
        [⟨784,166,328,96100⟩,⟨664,141,352,81957⟩,⟨592,128,368,73313⟩,
         ⟨448,109,400,57958⟩,⟨328,97,432,45114⟩,⟨232,89,464,34593⟩] = true := by decide +kernel

private theorem test24 : paid 864 1408 1088 1344
        [⟨520,98,248,150907⟩,⟨376,85,280,128042⟩,⟨232,76,320,101113⟩] = true := by decide +kernel

private theorem test25 : paid 464 944 784 1088
        [⟨232,91,224,167770⟩] = true := by decide +kernel

private theorem test26 : paid 944 1408 784 1088
        [⟨352,81,0,499999⟩] = true := by decide +kernel

private theorem test27 : paid 464 1408 640 784
        [⟨232,101,0,499999⟩] = true := by decide +kernel

private theorem test28 : paid 464 736 1680 1792
        [⟨1264,333,664,4737⟩,⟨856,183,760,1493⟩] = true := by decide +kernel

private theorem test29 : paid 736 768 1680 1792
        [⟨1168,253,616,8036⟩,⟨928,175,664,4737⟩,⟨664,122,712,2703⟩,
         ⟨352,88,776,1216⟩] = true := by decide +kernel

private theorem test30 : paid 464 768 1664 1680
        [⟨1264,333,552,15459⟩,⟨856,183,648,5670⟩,⟨448,109,736,2017⟩] = true := by decide +kernel

private noncomputable def lowerCDF (z : ℝ) :=
    if 0 ≤ z then 1/2 + 0.39894228*(z-z^3/6+z^5/40-z^7/336)
    else 1/2 - 0.398942281*(-z-(-z)^3/6+(-z)^5/40)

private theorem cdf_bound {z : ℝ} (h : z ∈ Icc (-1:ℝ) 1) :
        lowerCDF z ≤ noise.real (Iic z) := by
    have e : noise.real (Iic z) = Discharge.Q (-z) := by
        simpa only [neg_neg] using noise_Iic_neg (-z)
    rw [e,lowerCDF]
    split
    · next p =>
        have t : 0 ≤ z-z^3/6+z^5/40-z^7/336 := by
            linarith only [p,pow_le_of_le_one p h.2 (by decide : 3 ≠ 0),
                pow_le_of_le_one p h.2 (by decide : 7 ≠ 0),pow_nonneg p 5]
        linarith only [Q_add_Q_neg z,Q_up7 p,mul_le_mul_of_nonneg_right phi_zero_gt.le t]
    next p =>
        have a : 0 ≤ -z := by linarith
        have t : 0 ≤ -z-(-z)^3/6+(-z)^5/40 := by
            linarith only [a,pow_le_of_le_one a (by linarith only [h.1]) (by decide : 3 ≠ 0),
                pow_nonneg a 5]
        linarith only [Q_lo5 a,mul_le_mul_of_nonneg_right phi_zero_lt.le t]

private theorem short_row {l u r : ℝ} (ha : 31.75 ≤ a) (b : ℝ)
        (hr : r ≤ 5.5) (hd : d ∈ Icc l u)
        (hl : 11/8 ≤ l) (hu : u ≤ 2.5)
        (ok : 0.23 + u*(11-u)/25 <
            (l-0.46875)^2 * lowerCDF (2-u) +
            ((l-0.3125)^2-(l-0.46875)^2) * lowerCDF (1.5-u)) :
        Level.fifth.Excludes a b d r := by
    have cap₁ : Level.fifth.ceiling a b 1.5 0.3125 := by
        have h : Level.fifth.ceiling a b (point 384) (640/2048) := fifth_caps ha b 384
        convert h using 1 <;> norm_num [point]
    have cap₂ : Level.fifth.ceiling a b 2 0.46875 := by
        have h : Level.fifth.ceiling a b (point 512) (960/2048) := fifth_caps ha b 512
        convert h using 1 <;> norm_num [point]
    obtain ⟨lo,hi⟩ := hd
    have first := floor_step (floor_zero a b d) (sq_nonneg (l-0.46875))
        (pow_le_pow_left₀ (by linarith) (sub_le_sub_right lo _) 2)
        (by linarith) cap₂ (z := 2-u) (by linarith)
        (cdf_bound (by constructor <;> linarith))
    have second := floor_step first
        (pow_le_pow_left₀ (by linarith) (by linarith : l-0.46875 ≤ l-0.3125) 2)
        (pow_le_pow_left₀ (by linarith) (sub_le_sub_right lo _) 2)
        (by linarith) cap₁ (z := 1.5-u) (by linarith)
        (cdf_bound (by constructor <;> linarith))
    apply floor_excludes second (pow_le_pow_left₀ (by linarith) (by linarith) 2)
    linarith only [ok,mul_le_mul_of_nonneg_left hr (show 0 ≤ d by linarith),
        mul_nonneg (sub_nonneg.mpr hi) (show 0 ≤ 11-u-d by linarith)]

variable {a b c d : ℝ}

private theorem small_displacement {r : ℝ} (ha : 31.75 ≤ a) (b : ℝ)
        (hr : r ≤ 5.5) (hd : d ∈ Icc (11/8:ℝ) 2.5) :
        Level.fifth.Excludes a b d r := by
    obtain ⟨p0,p8⟩ := hd
    rcases le_total d 1.390625 with t|p1
    · exact short_row ha b hr ⟨p0,t⟩ (by norm_num) (by norm_num)
          (by norm_num [lowerCDF])
    rcases le_total d 1.421875 with t|p2
    · exact short_row ha b hr ⟨p1,t⟩ (by norm_num) (by norm_num)
          (by norm_num [lowerCDF])
    rcases le_total d 1.484375 with t|p3
    · exact short_row ha b hr ⟨p2,t⟩ (by norm_num) (by norm_num)
          (by norm_num [lowerCDF])
    rcases le_total d 1.59765625 with t|p4
    · exact short_row ha b hr ⟨p3,t⟩ (by norm_num) (by norm_num)
          (by norm_num [lowerCDF])
    rcases le_total d 1.78515625 with t|p5
    · exact short_row ha b hr ⟨p4,t⟩ (by norm_num) (by norm_num)
          (by norm_num [lowerCDF])
    rcases le_total d 2.04296875 with t|p6
    · exact short_row ha b hr ⟨p5,t⟩ (by norm_num) (by norm_num)
          (by norm_num [lowerCDF])
    rcases le_total d 2.31640625 with t|p7
    · exact short_row ha b hr ⟨p6,t⟩ (by norm_num) (by norm_num)
          (by norm_num [lowerCDF])
    exact short_row ha b hr ⟨p7,p8⟩ (by norm_num) (by norm_num)
        (by norm_num [lowerCDF])

private theorem start_bound {s : ℤ} (off : 53/16 < c-a) (hw : point s ≤ b-c) :
        a + point (s+848) < b := by
    unfold point at *
    push_cast
    linarith only [off,hw]

private theorem band784 (ha : 31.75 ≤ a) (off : 53/16 < c-a)
        (left : point 464 ≤ b-c) (right : b-c ≤ point 1408)
        (hd : d ∈ Icc (point 640) (point 784)) (pos : 0 ≤ d) :
        Level.fifth.Excludes a b d (b-c) := by
    exact row_bound test27 ha (start_bound off left) right hd pos

private theorem band1088 (ha : 31.75 ≤ a) (off : 53/16 < c-a)
        (left : point 464 ≤ b-c) (right : b-c ≤ point 1408)
        (hd : d ∈ Icc (point 784) (point 1088)) (pos : 0 ≤ d) :
        Level.fifth.Excludes a b d (b-c) := by
    rcases le_total (b-c) (point 944) with h|p1
    · exact row_bound test25 ha (start_bound off left) h hd pos
    exact row_bound test26 ha (start_bound off p1) right hd pos

private theorem band1344 (ha : 31.75 ≤ a) (off : 53/16 < c-a)
        (left : point 464 ≤ b-c) (right : b-c ≤ point 1408)
        (hd : d ∈ Icc (point 1088) (point 1344)) (pos : 0 ≤ d) :
        Level.fifth.Excludes a b d (b-c) := by
    rcases le_total (b-c) (point 864) with h|p1
    · exact row_bound test23 ha (start_bound off left) h hd pos
    exact row_bound test24 ha (start_bound off p1) right hd pos

private theorem band1536 (ha : 31.75 ≤ a) (off : 53/16 < c-a)
        (left : point 464 ≤ b-c) (right : b-c ≤ point 1408)
        (hd : d ∈ Icc (point 1344) (point 1536)) (pos : 0 ≤ d) :
        Level.fifth.Excludes a b d (b-c) := by
    rcases le_total (b-c) (point 672) with h|p1
    · exact row_bound test18 ha (start_bound off left) h hd pos
    rcases le_total (b-c) (point 816) with h|p2
    · exact row_bound test19 ha (start_bound off p1) h hd pos
    rcases le_total (b-c) (point 960) with h|p3
    · exact row_bound test20 ha (start_bound off p2) h hd pos
    rcases le_total (b-c) (point 1152) with h|p4
    · exact row_bound test21 ha (start_bound off p3) h hd pos
    exact row_bound test22 ha (start_bound off p4) right hd pos

private theorem band1616 (ha : 31.75 ≤ a) (off : 53/16 < c-a)
        (left : point 464 ≤ b-c) (right : b-c ≤ point 1408)
        (hd : d ∈ Icc (point 1536) (point 1616)) (pos : 0 ≤ d) :
        Level.fifth.Excludes a b d (b-c) := by
    rcases le_total (b-c) (point 736) with h|p1
    · exact row_bound test12 ha (start_bound off left) h hd pos
    rcases le_total (b-c) (point 864) with h|p2
    · exact row_bound test13 ha (start_bound off p1) h hd pos
    rcases le_total (b-c) (point 976) with h|p3
    · exact row_bound test14 ha (start_bound off p2) h hd pos
    rcases le_total (b-c) (point 1088) with h|p4
    · exact row_bound test15 ha (start_bound off p3) h hd pos
    rcases le_total (b-c) (point 1232) with h|p5
    · exact row_bound test16 ha (start_bound off p4) h hd pos
    exact row_bound test17 ha (start_bound off p5) right hd pos

private theorem band1664 (ha : 31.75 ≤ a) (off : 53/16 < c-a)
        (left : point 464 ≤ b-c) (right : b-c ≤ point 1408)
        (hd : d ∈ Icc (point 1616) (point 1664)) (pos : 0 ≤ d) :
        Level.fifth.Excludes a b d (b-c) := by
    rcases le_total (b-c) (point 752) with h|p1
    · exact row_bound test1 ha (start_bound off left) h hd pos
    rcases le_total (b-c) (point 864) with h|p2
    · exact row_bound test2 ha (start_bound off p1) h hd pos
    rcases le_total (b-c) (point 928) with h|p3
    · exact row_bound test3 ha (start_bound off p2) h hd pos
    rcases le_total (b-c) (point 976) with h|p4
    · exact row_bound test4 ha (start_bound off p3) h hd pos
    rcases le_total (b-c) (point 1024) with h|p5
    · exact row_bound test5 ha (start_bound off p4) h hd pos
    rcases le_total (b-c) (point 1072) with h|p6
    · exact row_bound test6 ha (start_bound off p5) h hd pos
    rcases le_total (b-c) (point 1120) with h|p7
    · exact row_bound test7 ha (start_bound off p6) h hd pos
    rcases le_total (b-c) (point 1168) with h|p8
    · exact row_bound test8 ha (start_bound off p7) h hd pos
    rcases le_total (b-c) (point 1232) with h|p9
    · exact row_bound test9 ha (start_bound off p8) h hd pos
    rcases le_total (b-c) (point 1328) with h|p10
    · exact row_bound test10 ha (start_bound off p9) h hd pos
    exact row_bound test11 ha (start_bound off p10) right hd pos

private theorem band1680 (ha : 31.75 ≤ a) (off : 53/16 < c-a)
        (left : point 464 ≤ b-c) (right : b-c ≤ point 768)
        (hd : d ∈ Icc (point 1664) (point 1680)) (pos : 0 ≤ d) :
        Level.fifth.Excludes a b d (b-c) := by
    exact row_bound test30 ha (start_bound off left) right hd pos

private theorem band1792 (ha : 31.75 ≤ a) (off : 53/16 < c-a)
        (left : point 464 ≤ b-c) (right : b-c ≤ point 768)
        (hd : d ∈ Icc (point 1680) (point 1792)) (pos : 0 ≤ d) :
        Level.fifth.Excludes a b d (b-c) := by
    rcases le_total (b-c) (point 736) with h|p1
    · exact row_bound test28 ha (start_bound off left) h hd pos
    exact row_bound test29 ha (start_bound off p1) right hd pos

theorem fifth_last (a b c d : ℝ)
        (ha : a ∈ Icc Level.fifth.minimum Level.fifth.maximum)
        (hc : c-a ∈ Ioo Level.fifth.offset Level.fifth.top)
        (hr : b-c ∈ Ioo (29/16) Level.fifth.length)
        (hd : 11/8 < d) (upper : d ≤ 6.5 ∨ b-c ≤ 3) : Level.fifth.banned a b c d := by
    have pos : 0 ≤ d := by linarith only [hd]
    have low : point 464 ≤ b-c := le_trans (by norm_num [point]) hr.1.le
    have high : b-c ≤ point 1408 := hr.2.le.trans (by norm_num [point,Level.fifth])
    rcases le_total d 2.5 with t|t
    · exact .inl (small_displacement ha.1 b hr.2.le ⟨hd.le,t⟩)
    have p640 : point 640 ≤ d := le_trans (by norm_num [point]) t
    rcases le_total d (point 784) with h|p784
    · exact .inl (band784 ha.1 hc.1 low high ⟨p640,h⟩ pos)
    rcases le_total d (point 1088) with h|p1088
    · exact .inl (band1088 ha.1 hc.1 low high ⟨p784,h⟩ pos)
    rcases le_total d (point 1344) with h|p1344
    · exact .inl (band1344 ha.1 hc.1 low high ⟨p1088,h⟩ pos)
    rcases le_total d (point 1536) with h|p1536
    · exact .inl (band1536 ha.1 hc.1 low high ⟨p1344,h⟩ pos)
    rcases le_total d (point 1616) with h|p1616
    · exact .inl (band1616 ha.1 hc.1 low high ⟨p1536,h⟩ pos)
    rcases le_or_gt d (point 1664) with h|p1664
    · exact .inl (band1664 ha.1 hc.1 low high ⟨p1616,h⟩ pos)
    have short : b-c ≤ point 768 := (upper.resolve_left
        (not_le.mpr (show 6.5 < d from lt_of_le_of_lt (by norm_num [point]) p1664))).trans
            (by norm_num [point])
    replace p1664 := p1664.le
    rcases le_total d (point 1680) with h|p1680
    · exact .inl (band1680 ha.1 hc.1 low short ⟨p1664,h⟩ pos)
    rcases le_total d (point 1792) with h|p1792
    · exact .inl (band1792 ha.1 hc.1 low short ⟨p1680,h⟩ pos)
    have y : 7 ≤ d := le_trans (by norm_num [point]) p1792
    have z : b-c ≤ 3 := short.trans (by norm_num [point])
    refine .inr (.inr ?_)
    change 0.23 + d*(2*(b-c)-d)/25 < 0
    linarith only [y,mul_le_mul_of_nonneg_left z pos,mul_le_mul_of_nonneg_left y pos]

end Witsenhausen.Anchor.Discharge.LocationSheets

namespace Witsenhausen.Anchor.Discharge.LocationSheets

open Fix
open scoped ENNReal

/-! For the terminal binary test the mass bounds constrain the pivot, and
the pivot in turn bounds the separation. On every box the gain and debit
chains retain a strict surplus in units of the crossing density. -/

open SideCheck Cloud Real

private def minDistance (t₀ x₁ : ℤ) : ℤ :=
    max 6184752906240 (2*t₀ - 4363686772736 - x₁)

private def terminalSide (t₀ x₁ : ℤ) : Side :=
    let d := minDistance t₀ x₁
    ⟨6184752906240, 6184752906240, d, d, 36507222016, 36507222016,
        274877906944, 274877906944, 0, 2*one, 6*one⟩

private def surplus : ℤ → ℤ → ℤ → ℤ → Cert → Bool
    | t₀, t₁, x₀, x₁, .box gs ds =>
        let S := terminalSide t₀ x₁
        let B := Box.mk' S t₀ t₁ x₀ x₁
        match gainChain S B 0 gs, debitChain S B 0 ds, gainVal S B S.SG with
        | some g, some d, some v => decide (0 ≤ t₀ ∧ 0 ≤ v ∧ 1099511628 ≤ g+d)
        | _, _, _ => false
    | t₀, t₁, x₀, x₁, .splitT m l r =>
        surplus t₀ m x₀ x₁ l && surplus m t₁ x₀ x₁ r
    | t₀, t₁, x₀, x₁, .splitX m l r =>
        surplus t₀ t₁ x₀ m l && surplus t₀ t₁ m x₁ r

/-- Endpoints in units of 1/1024, converted to the checker's 2⁻⁴⁰ units. -/
private def mesh (gs ds : List ℤ) : Cert :=
    .box (gs.map (· * 1073741824)) (ds.map (· * 1073741824))

private def gridLL : Cert :=
    (.splitT 4226247819264
        (mesh
            [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 448, 512, 576, 640, 768,
            1024, 2048]
            [64, 128, 192, 224, 240, 248, 256, 288, 320, 352, 384, 416, 448, 480, 512, 544,
            576, 608, 640, 672, 704, 736, 768, 832, 896, 960, 1024, 1088, 1152, 1216, 1280,
            1408, 1536, 1664, 1792, 2048, 2560, 3072, 4096, 5120, 6144])
        (.splitX 0
            (.splitT 4415226380288
                (mesh
                    [32, 64, 96, 128, 160, 192, 256, 320, 384, 448, 512, 640, 768, 1024, 2048]
                    [128, 192, 224, 240, 256, 288, 320, 352, 384, 416, 448, 480, 512, 576,
                    640, 704, 768, 832, 896, 960, 1024, 1088, 1152, 1280, 1408, 1536, 1792,
                    2048, 2560, 3072, 4096, 5120, 6144])
                (mesh
                    [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 192, 224, 256, 288, 320, 352,
                    384, 416, 448, 512, 576, 640, 768, 1024, 2048]
                    [64, 128, 192, 224, 240, 248, 256, 288, 304, 320, 336, 352, 368, 384, 400,
                    416, 432, 448, 464, 480, 512, 544, 576, 608, 640, 672, 704, 736, 768, 800,
                    832, 864, 896, 928, 960, 992, 1024, 1088, 1152, 1216, 1280, 1344, 1408,
                    1472, 1536, 1664, 1792, 1920, 2048, 2304, 2560, 3072, 4096, 5120, 6144]))
            (mesh
                [64, 128, 256, 384, 512, 1024, 2048]
                [128, 256, 384, 512, 640, 768, 896, 1024, 1152, 1280, 1536, 1792, 2048, 3072,
                4096, 5120, 6144])))

private theorem gridLL_ok :
        surplus 3848290697216 4604204941312 (-412316860416) 412316860416 gridLL = true := by
    decide +kernel

private def gridLRL : Cert :=
    (.splitX 0
        (.splitT 4793183502336
            (.splitX (-206158430208)
                (mesh
                    [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240, 256,
                    288, 320, 352, 384, 416, 448, 512, 576, 640, 768, 1024, 2048]
                    [64, 128, 192, 224, 240, 248, 252, 256, 288, 304, 320, 336, 352, 368, 384,
                    400, 416, 432, 448, 464, 480, 496, 512, 528, 544, 560, 576, 592, 608, 624,
                    640, 656, 672, 688, 704, 736, 768, 800, 832, 864, 896, 928, 960, 992, 1024,
                    1056, 1088, 1120, 1152, 1184, 1216, 1280, 1344, 1408, 1472, 1536, 1600,
                    1664, 1792, 1920, 2048, 2304, 2560, 3072, 4096, 5120, 6144])
                (mesh
                    [32, 64, 96, 128, 192, 256, 320, 384, 512, 768, 1024, 2048]
                    [128, 192, 256, 320, 384, 416, 448, 512, 576, 640, 704, 768, 832, 896,
                    960, 1024, 1088, 1152, 1280, 1408, 1536, 1664, 1792, 2048, 2560, 3072,
                    4096, 5120, 6144]))
            (.splitX (-206158430208)
                (.splitT 4887672782848
                    (mesh
                        [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240,
                        256, 288, 320, 352, 384, 416, 448, 512, 576, 640, 768, 1024, 2048]
                        [64, 128, 192, 224, 240, 248, 256, 288, 304, 320, 336, 352, 368, 384,
                        400, 416, 432, 448, 464, 480, 496, 512, 528, 544, 560, 576, 592, 608,
                        624, 640, 656, 672, 688, 704, 736, 768, 800, 832, 864, 896, 928, 960,
                        992, 1024, 1056, 1088, 1120, 1152, 1184, 1216, 1248, 1280, 1344, 1408,
                        1472, 1536, 1600, 1664, 1728, 1792, 1920, 2048, 2176, 2304, 2560, 3072,
                        4096, 5120, 6144])
                    (.splitX (-309237645312)
                        (mesh
                            [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224,
                            240, 256, 272, 288, 304, 320, 352, 384, 416, 448, 480, 512, 576,
                            640, 704, 768, 896, 1024, 2048]
                            [64, 128, 192, 224, 240, 248, 256, 288, 304, 320, 336, 352, 368,
                            384, 400, 416, 432, 448, 464, 480, 496, 512, 528, 544, 560, 576,
                            592, 608, 624, 640, 656, 672, 688, 704, 720, 736, 752, 768, 784,
                            800, 816, 832, 848, 864, 896, 928, 960, 992, 1024, 1056, 1088,
                            1120, 1152, 1184, 1216, 1248, 1280, 1312, 1344, 1408, 1472, 1536,
                            1600, 1664, 1728, 1792, 1920, 2048, 2176, 2304, 2560, 3072, 4096,
                            5120, 6144])
                        (mesh
                            [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 384, 448, 512,
                            640, 768, 1024, 2048]
                            [128, 192, 224, 256, 320, 352, 384, 416, 448, 480, 512, 544, 576,
                            608, 640, 672, 704, 736, 768, 800, 832, 896, 960, 1024, 1088, 1152,
                            1216, 1280, 1344, 1408, 1536, 1664, 1792, 1920, 2048, 2304, 2560,
                            3072, 4096, 5120, 6144])))
                (mesh
                    [32, 64, 96, 128, 160, 192, 224, 256, 320, 384, 448, 512, 640, 768, 1024,
                    2048]
                    [128, 192, 224, 240, 256, 320, 352, 384, 416, 448, 480, 512, 544, 576,
                    608, 640, 672, 704, 736, 768, 800, 832, 896, 960, 1024, 1088, 1152, 1216,
                    1280, 1344, 1408, 1536, 1664, 1792, 1920, 2048, 2304, 2560, 3072, 4096,
                    5120, 6144])))
        (mesh
            [64, 128, 192, 256, 320, 384, 512, 1024, 2048]
            [128, 192, 256, 384, 448, 512, 576, 640, 704, 768, 832, 896, 960, 1024, 1152, 1280,
            1408, 1536, 1792, 2048, 2560, 3072, 4096, 5120, 6144]))

private theorem gridLRL_ok :
        surplus 4604204941312 4982162063360 (-412316860416) 412316860416 gridLRL = true := by
    decide +kernel

private def gridLRRLLLL : Cert :=
    (.splitX (-309237645312)
        (.splitT 5029406703616
            (mesh
                [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240, 256,
                272, 288, 304, 320, 352, 384, 416, 448, 480, 512, 576, 640, 704, 768, 896,
                1024, 2048]
                [64, 128, 192, 224, 240, 248, 256, 288, 304, 320, 328, 336, 352, 368, 384,
                400, 416, 432, 448, 464, 480, 496, 512, 528, 544, 560, 576, 592, 608, 624,
                640, 656, 672, 688, 704, 720, 736, 752, 768, 784, 800, 816, 832, 848, 864,
                896, 928, 960, 992, 1024, 1056, 1088, 1120, 1152, 1184, 1216, 1248, 1280, 1312,
                1344, 1376, 1408, 1472, 1536, 1600, 1664, 1728, 1792, 1856, 1920, 2048, 2176,
                2304, 2560, 3072, 4096, 5120, 6144])
            (mesh
                [8, 16, 24, 32, 40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120, 128, 136, 144,
                160, 176, 192, 208, 224, 240, 256, 272, 288, 304, 320, 336, 352, 368, 384,
                416, 448, 480, 512, 544, 576, 640, 704, 768, 896, 1024, 1536, 2048]
                [64, 128, 160, 192, 224, 240, 248, 252, 256, 272, 288, 304, 312, 320, 328,
                336, 344, 352, 360, 368, 376, 384, 392, 400, 408, 416, 424, 432, 440, 448,
                456, 464, 472, 480, 488, 496, 504, 512, 520, 528, 544, 560, 576, 592, 608,
                624, 640, 656, 672, 688, 704, 720, 736, 752, 768, 784, 800, 816, 832, 848,
                864, 880, 896, 912, 928, 944, 960, 976, 992, 1008, 1024, 1040, 1056, 1072,
                1088, 1120, 1152, 1184, 1216, 1248, 1280, 1312, 1344, 1376, 1408, 1440, 1472,
                1504, 1536, 1568, 1600, 1664, 1728, 1792, 1856, 1920, 1984, 2048, 2176, 2304,
                2432, 2560, 2816, 3072, 4096, 5120, 6144]))
        (mesh
            [16, 32, 48, 64, 80, 96, 112, 128, 160, 192, 224, 256, 288, 320, 352, 384, 448,
            512, 576, 640, 768, 1024, 2048]
            [128, 192, 224, 240, 256, 288, 320, 336, 352, 368, 384, 400, 416, 432, 448, 464,
            480, 496, 512, 528, 544, 576, 608, 640, 672, 704, 736, 768, 800, 832, 864, 896,
            928, 960, 992, 1024, 1056, 1088, 1120, 1152, 1216, 1280, 1344, 1408, 1472, 1536,
            1600, 1664, 1792, 1920, 2048, 2304, 2560, 3072, 4096, 5120, 6144]))

private theorem gridLRRLLLL_ok :
        surplus 4982162063360 5076651343872 (-412316860416) (-206158430208) gridLRRLLLL = true := by
    decide +kernel

private def gridLRRLLLR : Cert :=
    (.splitX (-309237645312)
        (.splitT 5123895984128
            (.splitX (-360777252864)
                (mesh
                    [8, 16, 24, 32, 40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120, 128, 136,
                    144, 152, 160, 168, 176, 192, 208, 224, 240, 256, 272, 288, 304, 320, 336,
                    352, 368, 384, 400, 416, 448, 480, 512, 544, 576, 640, 704, 768, 896, 1024,
                    1536, 2048]
                    [64, 96, 128, 160, 192, 224, 240, 248, 252, 256, 272, 288, 304, 312, 320,
                    328, 336, 344, 352, 360, 368, 376, 384, 392, 400, 408, 416, 424, 432, 440,
                    448, 456, 464, 472, 480, 488, 496, 504, 512, 520, 528, 536, 544, 552, 560,
                    568, 576, 584, 592, 608, 624, 640, 656, 672, 688, 704, 720, 736, 752, 768,
                    784, 800, 816, 832, 848, 864, 880, 896, 912, 928, 944, 960, 976, 992, 1008,
                    1024, 1040, 1056, 1072, 1088, 1104, 1120, 1136, 1152, 1184, 1216, 1248,
                    1280, 1312, 1344, 1376, 1408, 1440, 1472, 1504, 1536, 1568, 1600, 1632,
                    1664, 1728, 1792, 1856, 1920, 1984, 2048, 2176, 2304, 2432, 2560, 2816,
                    3072, 4096, 5120, 6144])
                (mesh
                    [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240, 256,
                    288, 320, 352, 384, 416, 448, 512, 576, 640, 768, 1024, 2048]
                    [64, 128, 192, 224, 240, 256, 288, 320, 336, 352, 368, 384, 400, 416, 432,
                    448, 464, 480, 496, 512, 528, 544, 560, 576, 592, 608, 624, 640, 656, 672,
                    688, 704, 720, 736, 768, 800, 832, 864, 896, 928, 960, 992, 1024, 1056,
                    1088, 1120, 1152, 1184, 1216, 1248, 1280, 1312, 1344, 1408, 1472, 1536,
                    1600, 1664, 1728, 1792, 1920, 2048, 2176, 2304, 2560, 3072, 4096, 5120,
                    6144]))
            (.splitX (-360777252864)
                (mesh
                    [8, 16, 24, 32, 40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 128, 144, 160,
                    176, 192, 208, 224, 240, 256, 272, 288, 304, 320, 336, 352, 368, 384, 416,
                    448, 480, 512, 544, 576, 640, 704, 768, 896, 1024, 2048]
                    [64, 128, 160, 192, 224, 240, 248, 256, 272, 288, 304, 312, 320, 328, 336,
                    344, 352, 360, 368, 376, 384, 392, 400, 408, 416, 424, 432, 440, 448, 456,
                    464, 472, 480, 488, 496, 512, 528, 544, 560, 576, 592, 608, 624, 640, 656,
                    672, 688, 704, 720, 736, 752, 768, 784, 800, 816, 832, 848, 864, 880, 896,
                    912, 928, 944, 960, 976, 992, 1008, 1024, 1040, 1056, 1088, 1120, 1152,
                    1184, 1216, 1248, 1280, 1312, 1344, 1376, 1408, 1440, 1472, 1504, 1536,
                    1600, 1664, 1728, 1792, 1856, 1920, 1984, 2048, 2176, 2304, 2432, 2560,
                    2816, 3072, 4096, 5120, 6144])
                (mesh
                    [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240, 256,
                    272, 288, 304, 320, 352, 384, 416, 448, 480, 512, 576, 640, 704, 768, 896,
                    1024, 2048]
                    [64, 128, 192, 224, 240, 248, 256, 288, 304, 320, 328, 336, 344, 352, 360,
                    368, 376, 384, 392, 400, 416, 432, 448, 464, 480, 496, 512, 528, 544, 560,
                    576, 592, 608, 624, 640, 656, 672, 688, 704, 720, 736, 752, 768, 784, 800,
                    816, 832, 848, 864, 880, 896, 912, 928, 944, 960, 992, 1024, 1056, 1088,
                    1120, 1152, 1184, 1216, 1248, 1280, 1312, 1344, 1376, 1408, 1440, 1472,
                    1504, 1536, 1600, 1664, 1728, 1792, 1856, 1920, 2048, 2176, 2304, 2432,
                    2560, 2816, 3072, 4096, 5120, 6144])))
        (mesh
            [8, 16, 24, 32, 40, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240,
            256, 272, 288, 304, 320, 336, 352, 384, 416, 448, 480, 512, 576, 640, 704, 768,
            896, 1024, 2048]
            [64, 128, 192, 224, 240, 248, 252, 256, 288, 320, 336, 352, 360, 368, 376, 384,
            392, 400, 408, 416, 424, 432, 448, 464, 480, 496, 512, 528, 544, 560, 576, 592,
            608, 624, 640, 656, 672, 688, 704, 720, 736, 752, 768, 784, 800, 816, 832, 848,
            864, 880, 896, 912, 928, 944, 960, 976, 992, 1008, 1024, 1056, 1088, 1120, 1152,
            1184, 1216, 1248, 1280, 1312, 1344, 1376, 1408, 1440, 1472, 1504, 1536, 1568, 1600,
            1664, 1728, 1792, 1856, 1920, 1984, 2048, 2176, 2304, 2432, 2560, 2816, 3072, 4096,
            5120, 6144]))

private theorem gridLRRLLLR_ok :
        surplus 5076651343872 5171140624384 (-412316860416) (-206158430208) gridLRRLLLR = true := by
    decide +kernel

private def gridLRRLLL : Cert :=
    .splitT 5076651343872 gridLRRLLLL gridLRRLLLR

private theorem gridLRRLLL_ok :
        surplus 4982162063360 5171140624384 (-412316860416) (-206158430208) gridLRRLLL = true := by
    rw [gridLRRLLL, surplus, gridLRRLLLL_ok, gridLRRLLLR_ok, Bool.and_self]

private def gridLRRLLR : Cert :=
    (.splitT 5076651343872
        (mesh
            [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 384, 448, 512, 640, 768, 1024,
            2048]
            [128, 192, 224, 256, 320, 352, 384, 416, 448, 480, 512, 544, 576, 608, 640, 672,
            704, 736, 768, 800, 832, 864, 896, 960, 1024, 1088, 1152, 1216, 1280, 1344, 1408,
            1472, 1536, 1664, 1792, 1920, 2048, 2304, 2560, 3072, 4096, 5120, 6144])
        (mesh
            [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 224, 256, 288, 320, 352,
            384, 448, 512, 576, 640, 768, 1024, 2048]
            [128, 192, 224, 240, 256, 288, 320, 352, 368, 384, 400, 416, 432, 448, 464, 480,
            496, 512, 528, 544, 560, 576, 608, 640, 672, 704, 736, 768, 800, 832, 864, 896,
            928, 960, 992, 1024, 1056, 1088, 1120, 1152, 1184, 1216, 1280, 1344, 1408, 1472,
            1536, 1600, 1664, 1728, 1792, 1920, 2048, 2176, 2304, 2560, 2816, 3072, 4096, 5120,
            6144]))

private theorem gridLRRLLR_ok :
        surplus 4982162063360 5171140624384 (-206158430208) 0 gridLRRLLR = true := by
    decide +kernel

private def gridLRRLL : Cert :=
    .splitX (-206158430208) gridLRRLLL gridLRRLLR

private theorem gridLRRLL_ok :
        surplus 4982162063360 5171140624384 (-412316860416) 0 gridLRRLL = true := by
    rw [gridLRRLL, surplus, gridLRRLLL_ok, gridLRRLLR_ok, Bool.and_self]

private def gridLRRLRL : Cert :=
    (.splitT 5265629904896
        (.splitX (-309237645312)
            (.splitT 5218385264640
                (.splitX (-360777252864)
                    (mesh
                        [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240,
                        256, 272, 288, 320, 352, 384, 416, 448, 480, 512, 576, 640, 768, 1024,
                        2048]
                        [64, 128, 192, 224, 240, 256, 288, 304, 320, 336, 352, 368, 384, 400,
                        416, 432, 448, 464, 480, 496, 512, 528, 544, 560, 576, 592, 608, 624,
                        640, 656, 672, 688, 704, 720, 736, 752, 768, 784, 800, 816, 832, 864,
                        896, 928, 960, 992, 1024, 1056, 1088, 1120, 1152, 1184, 1216, 1248,
                        1280, 1312, 1344, 1408, 1472, 1536, 1600, 1664, 1728, 1792, 1920, 2048,
                        2176, 2304, 2560, 3072, 4096, 5120, 6144])
                    (mesh
                        [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 256,
                        288, 320, 352, 384, 416, 448, 512, 576, 640, 768, 1024, 2048]
                        [64, 128, 192, 224, 240, 256, 288, 320, 336, 352, 368, 384, 400, 416,
                        432, 448, 464, 480, 496, 512, 528, 544, 560, 576, 592, 608, 624, 640,
                        672, 704, 736, 768, 800, 832, 864, 896, 928, 960, 992, 1024, 1056,
                        1088, 1120, 1152, 1184, 1216, 1280, 1344, 1408, 1472, 1536, 1600, 1664,
                        1728, 1792, 1920, 2048, 2176, 2304, 2560, 3072, 4096, 5120, 6144]))
                (mesh
                    [8, 16, 24, 32, 40, 48, 56, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208,
                    224, 240, 256, 272, 288, 304, 320, 336, 352, 384, 416, 448, 480, 512, 576,
                    640, 704, 768, 896, 1024, 2048]
                    [64, 128, 192, 224, 240, 248, 252, 256, 272, 288, 304, 320, 328, 336, 344,
                    352, 360, 368, 376, 384, 392, 400, 408, 416, 424, 432, 440, 448, 464, 480,
                    496, 512, 528, 544, 560, 576, 592, 608, 624, 640, 656, 672, 688, 704, 720,
                    736, 752, 768, 784, 800, 816, 832, 848, 864, 880, 896, 912, 928, 944, 960,
                    976, 992, 1024, 1056, 1088, 1120, 1152, 1184, 1216, 1248, 1280, 1312, 1344,
                    1376, 1408, 1440, 1472, 1504, 1536, 1600, 1664, 1728, 1792, 1856, 1920,
                    1984, 2048, 2176, 2304, 2560, 2816, 3072, 4096, 5120, 6144]))
            (.splitT 5218385264640
                (mesh
                    [8, 16, 24, 32, 40, 48, 56, 64, 72, 80, 88, 96, 112, 128, 144, 160, 176,
                    192, 208, 224, 240, 256, 272, 288, 304, 320, 336, 352, 384, 416, 448, 480,
                    512, 544, 576, 640, 704, 768, 896, 1024, 2048]
                    [64, 128, 192, 224, 240, 248, 256, 288, 304, 320, 336, 352, 360, 368, 376,
                    384, 392, 400, 408, 416, 424, 432, 440, 448, 456, 464, 480, 496, 512, 528,
                    544, 560, 576, 592, 608, 624, 640, 656, 672, 688, 704, 720, 736, 752, 768,
                    784, 800, 816, 832, 848, 864, 880, 896, 912, 928, 944, 960, 976, 992, 1008,
                    1024, 1040, 1056, 1088, 1120, 1152, 1184, 1216, 1248, 1280, 1312, 1344,
                    1376, 1408, 1440, 1472, 1504, 1536, 1568, 1600, 1664, 1728, 1792, 1856,
                    1920, 1984, 2048, 2176, 2304, 2432, 2560, 2816, 3072, 4096, 5120, 6144])
                (mesh
                    [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 256, 288,
                    320, 352, 384, 416, 448, 512, 576, 640, 768, 1024, 2048]
                    [64, 128, 192, 224, 240, 256, 288, 320, 336, 352, 368, 384, 400, 416, 432,
                    448, 464, 480, 496, 512, 528, 544, 560, 576, 592, 608, 624, 640, 656, 672,
                    688, 704, 720, 736, 768, 800, 832, 864, 896, 928, 960, 992, 1024, 1056,
                    1088, 1120, 1152, 1184, 1216, 1248, 1280, 1312, 1344, 1408, 1472, 1536,
                    1600, 1664, 1728, 1792, 1856, 1920, 2048, 2176, 2304, 2560, 2816, 3072,
                    4096, 5120, 6144])))
        (.splitX (-309237645312)
            (.splitT 5312874545152
                (mesh
                    [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240, 256,
                    288, 320, 352, 384, 416, 448, 512, 576, 640, 768, 1024, 2048]
                    [64, 128, 192, 224, 240, 248, 256, 288, 304, 320, 336, 352, 368, 384, 400,
                    416, 432, 448, 464, 480, 496, 512, 528, 544, 560, 576, 592, 608, 624, 640,
                    656, 672, 688, 704, 720, 736, 768, 800, 832, 864, 896, 928, 960, 992, 1024,
                    1056, 1088, 1120, 1152, 1184, 1216, 1248, 1280, 1344, 1408, 1472, 1536,
                    1600, 1664, 1728, 1792, 1920, 2048, 2176, 2304, 2560, 3072, 4096, 5120,
                    6144])
                (mesh
                    [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 192, 224, 256, 288, 320, 352,
                    384, 448, 512, 640, 768, 1024, 2048]
                    [128, 192, 224, 240, 256, 288, 320, 336, 352, 368, 384, 400, 416, 432,
                    448, 464, 480, 496, 512, 528, 544, 576, 608, 640, 672, 704, 736, 768, 800,
                    832, 864, 896, 928, 960, 992, 1024, 1056, 1088, 1152, 1216, 1280, 1344,
                    1408, 1472, 1536, 1600, 1664, 1792, 1920, 2048, 2304, 2560, 3072, 4096,
                    5120, 6144]))
            (mesh
                [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240, 256,
                272, 288, 304, 320, 352, 384, 416, 448, 480, 512, 576, 640, 768, 1024, 2048]
                [64, 128, 192, 224, 240, 248, 256, 288, 320, 336, 352, 360, 368, 376, 384,
                392, 400, 416, 432, 448, 464, 480, 496, 512, 528, 544, 560, 576, 592, 608,
                624, 640, 656, 672, 688, 704, 720, 736, 752, 768, 784, 800, 816, 832, 848,
                864, 880, 896, 912, 928, 944, 960, 976, 992, 1024, 1056, 1088, 1120, 1152,
                1184, 1216, 1248, 1280, 1312, 1344, 1376, 1408, 1440, 1472, 1504, 1536, 1600,
                1664, 1728, 1792, 1856, 1920, 1984, 2048, 2176, 2304, 2432, 2560, 2816, 3072,
                4096, 5120, 6144])))

private theorem gridLRRLRL_ok :
        surplus 5171140624384 5360119185408 (-412316860416) (-206158430208) gridLRRLRL = true := by
    decide +kernel

private def gridLRRLRR : Cert :=
    (.splitT 5265629904896
        (.splitX (-103079215104)
            (mesh
                [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 192, 224, 256, 288, 320, 352,
                384, 448, 512, 576, 640, 768, 1024, 2048]
                [128, 192, 224, 240, 256, 288, 320, 352, 368, 384, 400, 416, 432, 448, 464,
                480, 496, 512, 528, 544, 560, 576, 592, 608, 640, 672, 704, 736, 768, 800,
                832, 864, 896, 928, 960, 992, 1024, 1056, 1088, 1120, 1152, 1184, 1216, 1248,
                1280, 1344, 1408, 1472, 1536, 1600, 1664, 1728, 1792, 1920, 2048, 2176, 2304,
                2560, 2816, 3072, 4096, 5120, 6144])
            (mesh
                [32, 64, 96, 128, 160, 192, 256, 320, 384, 512, 768, 1024, 2048]
                [128, 192, 256, 320, 384, 416, 448, 480, 512, 544, 576, 608, 640, 672, 704,
                768, 832, 896, 960, 1024, 1088, 1152, 1216, 1280, 1344, 1408, 1536, 1664, 1792,
                1920, 2048, 2304, 2560, 3072, 4096, 5120, 6144]))
        (.splitX (-103079215104)
            (mesh
                [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 224, 256, 288, 320,
                352, 384, 448, 512, 576, 640, 768, 1024, 2048]
                [128, 192, 224, 240, 256, 288, 320, 352, 368, 384, 400, 416, 432, 448, 464,
                480, 496, 512, 528, 544, 560, 576, 592, 608, 640, 672, 704, 736, 768, 800,
                832, 864, 896, 928, 960, 992, 1024, 1056, 1088, 1120, 1152, 1184, 1216, 1248,
                1280, 1344, 1408, 1472, 1536, 1600, 1664, 1728, 1792, 1920, 2048, 2176, 2304,
                2560, 2816, 3072, 4096, 5120, 6144])
            (mesh
                [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 384, 448, 512, 640, 768, 1024,
                2048]
                [128, 192, 224, 256, 320, 384, 416, 448, 480, 512, 544, 576, 608, 640, 672,
                704, 736, 768, 800, 832, 864, 896, 928, 960, 992, 1024, 1056, 1088, 1152, 1216,
                1280, 1344, 1408, 1472, 1536, 1600, 1664, 1792, 1920, 2048, 2176, 2304, 2560,
                2816, 3072, 4096, 5120, 6144])))

private theorem gridLRRLRR_ok :
        surplus 5171140624384 5360119185408 (-206158430208) 0 gridLRRLRR = true := by
    decide +kernel

private def gridLRRLR : Cert :=
    .splitX (-206158430208) gridLRRLRL gridLRRLRR

private theorem gridLRRLR_ok :
        surplus 5171140624384 5360119185408 (-412316860416) 0 gridLRRLR = true := by
    rw [gridLRRLR, surplus, gridLRRLRL_ok, gridLRRLRR_ok, Bool.and_self]

private def gridLRRL : Cert :=
    .splitT 5171140624384 gridLRRLL gridLRRLR

private theorem gridLRRL_ok :
        surplus 4982162063360 5360119185408 (-412316860416) 0 gridLRRL = true := by
    rw [gridLRRL, surplus, gridLRRLL_ok, gridLRRLR_ok, Bool.and_self]

private def gridLRRR : Cert :=
    (mesh
        [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 192, 224, 256, 288, 320, 352, 384, 448,
        512, 640, 768, 1024, 2048]
        [128, 192, 224, 240, 248, 256, 320, 384, 416, 448, 480, 512, 544, 576, 608, 640, 672,
        704, 736, 768, 800, 832, 864, 896, 928, 960, 992, 1024, 1056, 1088, 1120, 1152, 1184,
        1216, 1280, 1344, 1408, 1472, 1536, 1600, 1664, 1728, 1792, 1856, 1920, 2048, 2176,
        2304, 2560, 2816, 3072, 4096, 5120, 6144])

private theorem gridLRRR_ok :
        surplus 4982162063360 5360119185408 0 412316860416 gridLRRR = true := by
    decide +kernel

private def gridLRR : Cert :=
    .splitX 0 gridLRRL gridLRRR

private theorem gridLRR_ok :
        surplus 4982162063360 5360119185408 (-412316860416) 412316860416 gridLRR = true := by
    rw [gridLRR, surplus, gridLRRL_ok, gridLRRR_ok, Bool.and_self]

private def gridLR : Cert :=
    .splitT 4982162063360 gridLRL gridLRR

private theorem gridLR_ok :
        surplus 4604204941312 5360119185408 (-412316860416) 412316860416 gridLR = true := by
    rw [gridLR, surplus, gridLRL_ok, gridLRR_ok, Bool.and_self]

private def gridL : Cert :=
    .splitT 4604204941312 gridLL gridLR

private theorem gridL_ok :
        surplus 3848290697216 5360119185408 (-412316860416) 412316860416 gridL = true := by
    rw [gridL, surplus, gridLL_ok, gridLR_ok, Bool.and_self]

private def gridRLL : Cert :=
    (.splitX 0
        (.splitT 5549097746432
            (.splitX (-206158430208)
                (.splitT 5454608465920
                    (.splitX (-309237645312)
                        (mesh
                            [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 224, 256,
                            288, 320, 352, 384, 416, 448, 512, 576, 640, 768, 1024, 2048]
                            [64, 128, 192, 224, 240, 248, 256, 288, 304, 320, 336, 352, 368,
                            384, 400, 416, 432, 448, 464, 480, 496, 512, 528, 544, 560, 576,
                            592, 608, 624, 640, 672, 704, 736, 768, 800, 832, 864, 896, 928,
                            960, 992, 1024, 1056, 1088, 1120, 1152, 1184, 1216, 1280, 1344,
                            1408, 1472, 1536, 1600, 1664, 1792, 1920, 2048, 2176, 2304, 2560,
                            3072, 4096, 5120, 6144])
                        (mesh
                            [16, 32, 48, 64, 80, 96, 128, 160, 192, 224, 256, 288, 320, 352,
                            384, 448, 512, 640, 768, 1024, 2048]
                            [128, 192, 224, 240, 256, 320, 336, 352, 368, 384, 400, 416, 432,
                            448, 464, 480, 512, 544, 576, 608, 640, 672, 704, 736, 768, 800,
                            832, 864, 896, 928, 960, 992, 1024, 1056, 1088, 1152, 1216, 1280,
                            1344, 1408, 1472, 1536, 1600, 1664, 1792, 1920, 2048, 2304, 2560,
                            3072, 4096, 5120, 6144]))
                    (.splitX (-309237645312)
                        (mesh
                            [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 384, 448, 512,
                            640, 768, 1024, 2048]
                            [128, 192, 224, 240, 256, 320, 336, 352, 368, 384, 400, 416, 448,
                            480, 512, 544, 576, 608, 640, 672, 704, 736, 768, 800, 832, 864,
                            896, 928, 960, 1024, 1088, 1152, 1216, 1280, 1344, 1408, 1472,
                            1536, 1664, 1792, 1920, 2048, 2304, 2560, 3072, 4096, 5120, 6144])
                        (mesh
                            [32, 64, 96, 128, 160, 192, 224, 256, 320, 384, 448, 512, 768,
                            1024, 2048]
                            [128, 192, 224, 256, 320, 352, 384, 416, 448, 480, 512, 544, 576,
                            608, 640, 672, 704, 736, 768, 832, 896, 960, 1024, 1088, 1152,
                            1216, 1280, 1344, 1408, 1536, 1664, 1792, 1920, 2048, 2304, 2560,
                            3072, 4096, 5120, 6144])))
                (.splitT 5454608465920
                    (.splitX (-103079215104)
                        (mesh
                            [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 384, 448, 512,
                            640, 768, 1024, 2048]
                            [128, 192, 224, 256, 320, 384, 416, 448, 480, 512, 544, 576, 608,
                            640, 672, 704, 736, 768, 800, 832, 864, 896, 928, 960, 1024, 1088,
                            1152, 1216, 1280, 1344, 1408, 1472, 1536, 1664, 1792, 1920, 2048,
                            2304, 2560, 3072, 4096, 5120, 6144])
                        (mesh
                            [32, 64, 96, 128, 160, 192, 224, 256, 320, 384, 512, 768, 1024,
                            2048]
                            [128, 192, 256, 320, 384, 416, 448, 480, 512, 544, 576, 608, 640,
                            672, 704, 768, 832, 896, 960, 1024, 1088, 1152, 1216, 1280, 1344,
                            1408, 1536, 1664, 1792, 1920, 2048, 2304, 2560, 3072, 4096, 5120,
                            6144]))
                    (mesh
                        [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 224, 256, 288,
                        320, 352, 384, 448, 512, 640, 768, 1024, 2048]
                        [128, 192, 224, 240, 256, 320, 352, 368, 384, 400, 416, 432, 448, 464,
                        480, 496, 512, 528, 544, 560, 576, 608, 640, 672, 704, 736, 768, 800,
                        832, 864, 896, 928, 960, 992, 1024, 1056, 1088, 1120, 1152, 1184, 1216,
                        1248, 1280, 1344, 1408, 1472, 1536, 1600, 1664, 1728, 1792, 1920, 2048,
                        2176, 2304, 2560, 2816, 3072, 4096, 5120, 6144])))
            (.splitX (-206158430208)
                (.splitT 5643587026944
                    (mesh
                        [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 224, 256, 288,
                        320, 352, 384, 448, 512, 640, 768, 1024, 2048]
                        [64, 128, 192, 224, 240, 248, 256, 288, 320, 336, 352, 368, 384, 400,
                        416, 432, 448, 464, 480, 496, 512, 528, 544, 560, 576, 592, 608, 640,
                        672, 704, 736, 768, 800, 832, 864, 896, 928, 960, 992, 1024, 1056,
                        1088, 1120, 1152, 1216, 1280, 1344, 1408, 1472, 1536, 1600, 1664, 1792,
                        1920, 2048, 2176, 2304, 2560, 3072, 4096, 5120, 6144])
                    (mesh
                        [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 384, 448, 512, 640,
                        768, 1024, 2048]
                        [128, 192, 224, 240, 256, 320, 352, 368, 384, 416, 448, 480, 512, 544,
                        576, 608, 640, 672, 704, 736, 768, 800, 832, 864, 896, 928, 960, 1024,
                        1088, 1152, 1216, 1280, 1344, 1408, 1472, 1536, 1664, 1792, 1920, 2048,
                        2304, 2560, 3072, 4096, 5120, 6144]))
                (mesh
                    [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240, 256,
                    272, 288, 320, 352, 384, 416, 448, 512, 576, 640, 768, 1024, 2048]
                    [64, 128, 192, 224, 240, 248, 256, 288, 320, 352, 368, 384, 400, 416, 432,
                    448, 464, 480, 496, 512, 528, 544, 560, 576, 592, 608, 624, 640, 656, 672,
                    688, 704, 720, 736, 752, 768, 784, 800, 816, 832, 848, 864, 896, 928, 960,
                    992, 1024, 1056, 1088, 1120, 1152, 1184, 1216, 1248, 1280, 1312, 1344,
                    1376, 1408, 1440, 1472, 1504, 1536, 1600, 1664, 1728, 1792, 1856, 1920,
                    1984, 2048, 2176, 2304, 2432, 2560, 2816, 3072, 3584, 4096, 5120, 6144])))
        (.splitT 5549097746432
            (mesh
                [16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 224, 240, 256,
                288, 320, 352, 384, 416, 448, 512, 576, 640, 768, 1024, 2048]
                [128, 192, 224, 240, 248, 256, 320, 384, 416, 432, 448, 464, 480, 496, 512,
                528, 544, 560, 576, 592, 608, 624, 640, 656, 672, 688, 704, 720, 736, 752,
                768, 800, 832, 864, 896, 928, 960, 992, 1024, 1056, 1088, 1120, 1152, 1184,
                1216, 1248, 1280, 1312, 1344, 1376, 1408, 1440, 1472, 1504, 1536, 1600, 1664,
                1728, 1792, 1856, 1920, 1984, 2048, 2112, 2176, 2304, 2432, 2560, 2816, 3072,
                3584, 4096, 5120, 6144])
            (.splitX 206158430208
                (mesh
                    [32, 64, 96, 128, 160, 192, 224, 256, 320, 384, 448, 512, 640, 768, 1024,
                    2048]
                    [128, 192, 224, 256, 320, 384, 448, 480, 512, 544, 576, 608, 640, 672,
                    704, 736, 768, 800, 832, 864, 896, 928, 960, 1024, 1088, 1152, 1216, 1280,
                    1344, 1408, 1472, 1536, 1600, 1664, 1728, 1792, 1920, 2048, 2176, 2304,
                    2560, 2816, 3072, 3584, 4096, 5120, 6144])
                (mesh
                    [64, 128, 192, 256, 384, 512, 1024, 2048]
                    [256, 512, 576, 640, 704, 768, 896, 1024, 1152, 1280, 1408, 1536, 1664,
                    1792, 2048, 2304, 2560, 3072, 4096, 5120, 6144]))))

private theorem gridRLL_ok :
        surplus 5360119185408 5738076307456 (-412316860416) 412316860416 gridRLL = true := by
    decide +kernel

private def gridRLR : Cert :=
    (.splitX 0
        (.splitT 5927054868480
            (.splitX (-206158430208)
                (mesh
                    [16, 32, 48, 64, 80, 96, 112, 128, 160, 192, 224, 256, 288, 320, 384, 448,
                    512, 640, 768, 1024, 2048]
                    [128, 192, 224, 240, 248, 256, 288, 304, 320, 336, 352, 368, 384, 400,
                    416, 432, 448, 464, 480, 496, 512, 544, 576, 608, 640, 672, 704, 736, 768,
                    800, 832, 864, 896, 928, 960, 992, 1024, 1056, 1088, 1152, 1216, 1280,
                    1344, 1408, 1472, 1536, 1600, 1664, 1792, 1920, 2048, 2304, 2560, 3072,
                    4096, 5120, 6144])
                (mesh
                    [32, 64, 96, 128, 160, 192, 224, 256, 320, 384, 512, 768, 1024, 2048]
                    [128, 192, 224, 256, 320, 384, 416, 448, 480, 512, 544, 576, 608, 640,
                    672, 704, 736, 768, 800, 832, 896, 960, 1024, 1088, 1152, 1216, 1280, 1344,
                    1408, 1536, 1664, 1792, 1920, 2048, 2304, 2560, 3072, 4096, 5120, 6144]))
            (.splitX (-206158430208)
                (mesh
                    [32, 64, 96, 128, 160, 192, 256, 320, 384, 512, 1024, 2048]
                    [128, 192, 224, 256, 320, 352, 384, 416, 448, 480, 512, 544, 576, 608,
                    640, 704, 768, 832, 896, 960, 1024, 1088, 1152, 1216, 1280, 1408, 1536,
                    1664, 1792, 2048, 2304, 2560, 3072, 4096, 5120, 6144])
                (mesh
                    [32, 64, 128, 192, 256, 384, 512, 1024, 2048]
                    [128, 192, 256, 384, 416, 448, 512, 576, 640, 704, 768, 832, 896, 960,
                    1024, 1088, 1152, 1280, 1408, 1536, 1664, 1792, 2048, 2304, 2560, 3072,
                    4096, 5120, 6144])))
        (.splitT 5927054868480
            (.splitX 206158430208
                (mesh
                    [32, 64, 128, 192, 256, 320, 384, 512, 1024, 2048]
                    [128, 256, 384, 448, 512, 576, 640, 704, 768, 832, 896, 960, 1024, 1088,
                    1152, 1280, 1408, 1536, 1664, 1792, 1920, 2048, 2304, 2560, 3072, 4096,
                    5120, 6144])
                (mesh
                    [64, 128, 192, 256, 384, 512, 1024, 2048]
                    [256, 512, 576, 640, 768, 896, 1024, 1152, 1280, 1408, 1536, 1664, 1792,
                    2048, 2304, 2560, 3072, 4096, 5120, 6144]))
            (mesh
                [32, 64, 96, 128, 160, 192, 224, 256, 320, 384, 512, 768, 1024, 2048]
                [128, 192, 224, 256, 384, 448, 480, 512, 544, 576, 608, 640, 672, 704, 736,
                768, 800, 832, 864, 896, 928, 960, 1024, 1088, 1152, 1216, 1280, 1344, 1408,
                1472, 1536, 1600, 1664, 1728, 1792, 1920, 2048, 2176, 2304, 2560, 2816, 3072,
                3584, 4096, 5120, 6144])))

private theorem gridRLR_ok :
        surplus 5738076307456 6116033429504 (-412316860416) 412316860416 gridRLR = true := by
    decide +kernel

private def gridRL : Cert :=
    .splitT 5738076307456 gridRLL gridRLR

private theorem gridRL_ok :
        surplus 5360119185408 6116033429504 (-412316860416) 412316860416 gridRL = true := by
    rw [gridRL, surplus, gridRLL_ok, gridRLR_ok, Bool.and_self]

private def gridRR : Cert :=
    (.splitT 6493990551552
        (.splitX 0
            (.splitT 6305011990528
                (mesh
                    [16, 32, 48, 64, 80, 96, 112, 128, 160, 192, 224, 256, 288, 320, 384, 448,
                    512, 640, 768, 1024, 2048]
                    [128, 192, 224, 240, 248, 256, 320, 336, 352, 368, 384, 400, 416, 432,
                    448, 464, 480, 496, 512, 544, 576, 608, 640, 672, 704, 736, 768, 800, 832,
                    864, 896, 928, 960, 992, 1024, 1056, 1088, 1152, 1216, 1280, 1344, 1408,
                    1472, 1536, 1600, 1664, 1792, 1920, 2048, 2304, 2560, 3072, 4096, 5120,
                    6144])
                (mesh
                    [32, 64, 96, 128, 160, 192, 256, 320, 384, 512, 1024, 2048]
                    [128, 192, 224, 256, 320, 352, 384, 416, 448, 480, 512, 544, 576, 608,
                    640, 704, 768, 832, 896, 960, 1024, 1088, 1152, 1216, 1280, 1408, 1536,
                    1664, 1792, 2048, 2304, 2560, 3072, 4096, 5120, 6144]))
            (mesh
                [16, 32, 48, 64, 80, 96, 112, 128, 160, 192, 224, 256, 288, 320, 384, 448,
                512, 640, 768, 1024, 2048]
                [128, 192, 224, 240, 256, 320, 384, 448, 480, 512, 544, 576, 608, 640, 672,
                704, 736, 768, 800, 832, 864, 896, 928, 960, 992, 1024, 1056, 1088, 1120, 1152,
                1184, 1216, 1248, 1280, 1344, 1408, 1472, 1536, 1600, 1664, 1728, 1792, 1856,
                1920, 2048, 2176, 2304, 2432, 2560, 2816, 3072, 3584, 4096, 5120, 6144]))
        (.splitX 0
            (mesh
                [16, 32, 48, 64, 96, 128, 160, 192, 224, 256, 288, 320, 384, 448, 512, 1024,
                2048]
                [128, 192, 224, 240, 248, 256, 288, 320, 352, 384, 400, 416, 448, 480, 512,
                544, 576, 608, 640, 672, 704, 736, 768, 800, 832, 864, 896, 928, 960, 1024,
                1088, 1152, 1216, 1280, 1344, 1408, 1472, 1536, 1664, 1792, 1920, 2048, 2304,
                2560, 3072, 4096, 5120, 6144])
            (mesh
                [64, 128, 192, 256, 384, 512, 1024, 2048]
                [256, 384, 448, 512, 576, 640, 704, 768, 832, 896, 1024, 1152, 1280, 1408,
                1536, 1664, 1792, 2048, 2304, 2560, 3072, 4096, 5120, 6144])))

private theorem gridRR_ok :
        surplus 6116033429504 6871947673600 (-412316860416) 412316860416 gridRR = true := by
    decide +kernel

private def gridR : Cert :=
    .splitT 6116033429504 gridRL gridRR

private theorem gridR_ok :
        surplus 5360119185408 6871947673600 (-412316860416) 412316860416 gridR = true := by
    rw [gridR, surplus, gridRL_ok, gridRR_ok, Bool.and_self]

private def grid : Cert :=
    .splitT 5360119185408 gridL gridR

private theorem grid_ok :
        surplus 3848290697216 6871947673600 (-412316860416) 412316860416 grid = true := by
    rw [grid, surplus, gridL_ok, gridR_ok, Bool.and_self]

private theorem cut_ok : 1 + exp (-(0.25*5.625)) ≤ 0.25*5.625 := by
    linarith only [show exp (-(0.25*5.625)) ≤ 0.25 by exp_bound]

private theorem tail_cost {t : ℝ} (ht : t ∈ Icc (3.5 : ℝ) 6.25) :
        exp (-(6*5.625)) ≤ 0.000005 * phi t := by
    rw [phi_exp, ← mul_assoc]
    have c : exp (-14) ≤ 0.000005 * phi 0 := by
        linarith only [show exp (-14) ≤ 0.000001 by exp_bound, phi_zero_gt]
    refine le_trans ?_ (mul_le_mul_of_nonneg_right c (exp_pos _).le)
    rw [← exp_add]
    exact exp_le_exp.mpr (by nlinarith [ht.1,ht.2])

set_option maxHeartbeats 1500000 in
private theorem terminal_net {t x u : ℝ}
        (htop : t ∈ Icc (3.5 : ℝ) 6.25) (hx1 : x ≤ 1)
        (hgap : 5.625 + max x 0 ≤ u) (hmid : 2*t - 3.96875 - x ≤ u)
        (hspan : u-x ≤ 12) :
        ∀ (tree : Cert) (t₀ t₁ x₀ x₁ : ℤ), surplus t₀ t₁ x₀ x₁ tree = true →
            t ∈ Icc (val t₀) (val t₁) → x ∈ Icc (val x₀) (val x₁) →
            ∃ D, D ≤ u ∧ 5.625 + max x 0 ≤ D ∧
                Net (sideScore t x D 5.625 (17/512) 0.25) univ (0.0005 * phi t) := by
    intro tree
    induction tree with
    | splitT m l r il ir =>
        intro t₀ t₁ x₀ x₁ h ht hx
        rw [surplus, Bool.and_eq_true] at h
        rcases le_total t (val m) with k | k
        · exact il _ _ _ _ h.1 ⟨ht.1, k⟩ hx
        · exact ir _ _ _ _ h.2 ⟨k, ht.2⟩ hx
    | splitX m l r il ir =>
        intro t₀ t₁ x₀ x₁ h ht hx
        rw [surplus, Bool.and_eq_true] at h
        rcases le_total x (val m) with k | k
        · exact il _ _ _ _ h.1 ht ⟨hx.1, k⟩
        · exact ir _ _ _ _ h.2 ht ⟨k, hx.2⟩
    | box gs ds =>
        intro t₀ t₁ x₀ x₁ h ht hx
        rw [surplus] at h
        let S := terminalSide t₀ x₁
        let B := Box.mk' S t₀ t₁ x₀ x₁
        cases eg : gainChain S B 0 gs <;> cases ed : debitChain S B 0 ds <;>
            cases ev : gainVal S B S.SG <;>
            unfold B S at eg ed ev <;>
            simp only [eg, ed, ev, Bool.false_eq_true, decide_eq_true_eq] at h
        rename_i gain debit top
        obtain ⟨ht₀, htop', hnet⟩ := h
        let D₀ := val (minDistance t₀ x₁)
        let D := max D₀ (5.625 + max x 0)
        have hD : D ≤ u := by
            refine max_le ?_ hgap
            simp only [D₀, minDistance, val_max, val_sub, val_zmul]
            refine max_le ?_ ?_
            · norm_num [val]
              linarith only [hgap,le_max_right x 0]
            · norm_num [val] at ht hx ⊢
              linarith only [hmid,ht.1,hx.2]
        have hxD : 5.625 + max x 0 ≤ D := le_max_right _ _
        refine ⟨D, hD, hxD, ?_⟩
        have hG : (5.625 : ℝ) ∈ Icc (val S.Glo) (val S.Ghi) := by
            norm_num [S, terminalSide, val, mem_Icc]
        have hV : (17/512 : ℝ) ∈ Icc (val S.Vlo) (val S.Vhi) := by
            norm_num [S, terminalSide, val, mem_Icc]
        have hc : (0.25 : ℝ) ∈ Icc (val S.cutlo) (val S.cuthi) := by
            norm_num [S, terminalSide, val, mem_Icc]
        have gc : 1 + exp (-(0.25 * val S.Glo)) ≤ 0.25 * val S.Glo := by
            rw [show val S.Glo = 5.625 by norm_num [S, terminalSide, val]]
            exact cut_ok
        have g₀ : 0 ≤ val S.Glo := val_nonneg (by norm_num [S, terminalSide])
        have v₀ : 0 ≤ val S.Vlo := val_nonneg (by norm_num [S, terminalSide])
        have c₀ : 0 ≤ val S.cutlo := val_nonneg (by norm_num [S, terminalSide])
        have tx : t ∈ Icc (val B.t0) (val B.t1) := ht
        have xx : x ∈ Icc (val B.x0) (val B.x1) := hx
        have hD₀ : D₀ ∈ Icc (val S.Dlo) (val S.Dhi) := ⟨le_rfl, le_rfl⟩
        obtain ⟨h0, hm, hl⟩ := Box.mk'_sound (t0 := t₀) (t1 := t₁) hG hD₀ hx
        have ng := (gainChain_sound (V := 17/512) (cut := 0.25) hG.1 g₀ xx h0 tx
            (val_nonneg ht₀) gs 0 gain eg (by simp)).2
        have nd := (debitChain_sound (G := 5.625) tx xx hm hl g₀ hV v₀ hc c₀ gc
            ds 0 debit ed (by simp)).2
        rw [val_zero, add_zero] at ng
        rw [val_zero, sub_zero, show val S.SD = 6 by norm_num [S, terminalSide, val, one]] at nd
        let f := sideScore t x D 5.625 (17/512) 0.25
        have nt : Net f (Ici (t + val S.SG)) (val top * 0) :=
            Net.pos measurableSet_Ici (val_nonneg htop') (fun z hz => by
                have j := gainVal_sound (V := 17/512) (cut := 0.25) (s := z - t) ev hG.1 g₀
                    xx h0 tx.1 (by linarith only [mem_Ici.mp hz])
                rwa [show t + (z-t) = z by ring] at j) measureReal_nonneg
        let E := exp (-(6*5.625))
        have nf := Net.quartic (f := f) (A := Iio (t-6)) (a := E*(3*14 + 2*(17/512)))
            (b := E*(2*14 + 3*(17/512))) (c := E*(17/512)) measurableSet_Iio
            (by positivity) (by positivity) (by positivity) (fun z hz =>
                far_debit (mhi := 12) (t1 := 7) (by linarith only [mem_Iio.mp hz])
                    (by norm_num) (by norm_num) hx1 (by norm_num) (by norm_num)
                    (by linarith only [hxD, le_max_left x 0]) (by linarith only [hspan,hD])
                    (by norm_num) le_rfl (by linarith [htop.2]) (by norm_num) (by norm_num))
        have n₁ := nf.union nd ((Iio_disjoint_Ici le_rfl).mono_right Ico_subset_Ici_self)
            measurableSet_Ico
        rw [Iio_union_Ico_eq_Iio (by linarith)] at n₁
        have n₂ := n₁.union ng ((Iio_disjoint_Ici le_rfl).mono_right Ico_subset_Ici_self)
            measurableSet_Ico
        rw [Iio_union_Ico_eq_Iio (by linarith only [show val S.SG = 2 from val_two])] at n₂
        have n₃ := n₂.union nt (Iio_disjoint_Ici le_rfl) measurableSet_Ici
        rw [Iio_union_Ici] at n₃
        have pay : 0.001 ≤ val gain + val debit := by
            have k := val_le hnet
            rw [val_add] at k
            norm_num [val] at k ⊢
            linarith only [k]
        have cost : E ≤ 0.000005 * phi t := tail_cost htop
        apply n₃.mono
        linarith only [cost, phi_pos t, mul_le_mul_of_nonneg_left pay (phi_pos t).le]

set_option maxHeartbeats 1800000 in
theorem terminal_test (M l r u v t a : ℝ) (_ : 0 < M) (lr : l ≤ r) (uv : u ≤ v)
        (box : Binary.Fits Binary.terminal M l r u v)
        (pivot : Binary.Pivot M l r u v t a) : PositiveTest (Binary.score l r u v t a) := by
    obtain ⟨⟨m₀,m₁⟩,w,width,gap,span⟩ := box
    simp only [Binary.terminal] at m₀ m₁ w width gap span
    obtain ⟨⟨l₀,r₀⟩,⟨rt,tu⟩,⟨al,ar⟩,below,above⟩ := pivot
    have tmin : 3.5 ≤ t := by
        by_contra! k
        have p : phi (3.5+0.362) ≤ phi (t-l) := phi_anti (by linarith) (by linarith)
        have q : phi (u-t) ≤ phi (5.625-3.5) := phi_anti (by norm_num) (by linarith)
        have f : phi (5.625-3.5) ≤ 300 * phi (3.5+0.362) := phi_le_mul_phi (by exp_bound)
        linarith only [f, q, below, mul_le_mul m₀ p (phi_pos _).le (by linarith only [m₀]),
            phi_pos (3.5+0.362)]
    have bound : (v-a)*(2*t-v-a) < 2*10.12 := by
        by_contra! k
        have e : 10.12 ≤ ((t-a)^2 - (v-t)^2)/2 := by linarith only [k]
        have lt : M < exp 10.12 := m₁.trans_lt (by exp_bound)
        exact (phi_mul_lt (lt.trans_le (exp_le_exp.mpr e))).not_ge above
    have va : 5.625 ≤ v-a := by linarith
    have tmax : t ≤ 6.25 := by
        by_contra! k
        rcases le_total (v-a) 9.5 with j|j
        · have m : 11.776-(v-a) ≤ 2*t-v-a := by linarith
          nlinarith only [bound, va, mul_le_mul_of_nonneg_left m (by linarith : 0 ≤ v-a),
              mul_nonneg (sub_nonneg.mpr va) (sub_nonneg.mpr j)]
        · have m : 2.276 ≤ 2*t-v-a := by linarith
          nlinarith only [bound, mul_le_mul j m (by norm_num) (by linarith)]
    have mid : 2*t-3.96875-a ≤ u := by
        by_contra! k
        have m : 3.60675 ≤ 2*t-v-a := by linarith
        nlinarith only [bound, mul_le_mul va m (by norm_num) (by linarith)]
    have dx : 5.625 + max a 0 ≤ u := by linarith only [gap, max_le ar r₀]
    obtain ⟨D,hD,hd,net⟩ := terminal_net ⟨tmin,tmax⟩ (by linarith) dx mid (by linarith)
        _ _ _ _ _ grid_ok (by norm_num [mem_Icc, val]; constructor <;> linarith)
        (by norm_num [mem_Icc, val]; constructor <;> linarith)
    let f := sideScore t a D 5.625 (17/512) 0.25
    have lower : ∀ z x, Binary.score l r u v t a z x → f z ≤ x := by
        rintro z x ⟨b,hb,d,hd',R,hR,rfl,before,after⟩
        let H := b + R/(1+R)*(d-b)
        have db : 0 ≤ d-b := by linarith only [hb.2, hd'.1, gap]
        have dA : 5.625 ≤ D-a := by linarith only [hd, le_max_left a 0]
        have bh : b ≤ H := le_add_of_nonneg_right (by positivity)
        have br : b ≤ 1 := by linarith [hb.2]
        rw [← show plusChange z H b = psi z H - psi z b by rw [plusChange, if_pos bh]]
        unfold f sideScore
        split
        next hz =>
            obtain ⟨ba,_,k⟩ := after hz
            have hs := sub_nonneg.mpr hz
            have half := lowerMean_half (show a < D by linarith)
                (by norm_num : (0 : ℝ) ≤ 5.625) hs
            have p : 2 ≤ lowerMean a D 5.625 (z-t) := by linarith
            have nz : 0 ≤ z^2-1 := by nlinarith only [hz,tmin]
            apply far_gain (by linarith) ba br (by linarith only [p])
                (by nlinarith only [hz,tmin,mul_le_mul_of_nonneg_left p nz])
            have e := (exp_le_exp.mpr (mul_le_mul_of_nonneg_right
                (show 5.625 ≤ u-r by linarith) hs)).trans k
            have eq : R * exp (-(5.625*(z-t))) ≥ 1 := by
                rw [exp_neg, ← div_eq_mul_inv, ge_iff_le, one_le_div (exp_pos _)]
                exact e
            have le : (d-b)/(1+exp (-(5.625*(z-t)))) ≤ R/(1+R)*(d-b) := by
                rw [div_eq_inv_mul]
                apply mul_le_mul_of_nonneg_right _ db
                rw [← one_div, div_le_div_iff₀ (by positivity) (by positivity)]
                linarith only [eq]
            have inc : (D-a)/(1+exp (-(5.625*(z-t)))) ≤
                    (d-b)/(1+exp (-(5.625*(z-t)))) + (b-a) := by
                rw [div_le_iff₀ (by positivity), add_mul, div_mul_cancel₀ _ (by positivity)]
                linarith only [hD, hd'.1, mul_nonneg (sub_nonneg.mpr ba)
                    (exp_pos (-(5.625*(z-t)))).le]
            unfold H lowerMean
            linarith only [le, inc]
        next hz =>
            have zt := le_of_not_ge hz
            obtain ⟨_,inc,k⟩ := before zt
            have hs := sub_nonneg.mpr zt
            have hV : (r-l)^2/4 ≤ 17/512 := by nlinarith only [lr,w]
            have va' : a-b ≤ (t-z)*(17/512) := by
                linarith only [inc, mul_le_mul_of_nonneg_right hV hs]
            apply near_loss (max_le (by linarith [hb.1]) (by linarith only [va'])) br
            · intro free
              have := of_decide_eq_true free
              nlinarith only [this,tmin]
            · exact div_nonneg (by linarith only [dA,hs]) (by positivity)
            · intro free
              have lim := le_of_not_gt (of_decide_eq_false free)
              have p : 0.25*5.625 ≤ (t-z)*(D-a) :=
                  mul_le_mul lim dA (by norm_num) hs
              have cp := (add_le_add_left (exp_le_exp.mpr (neg_le_neg p)) 1).trans
                  (cut_ok.trans p)
              refine le_trans ?_ (logistic_cap hs (by positivity : 0 ≤ (t-z)*(17/512))
                  (sub_le_sub_right (hD.trans hd'.1) a) cp)
              unfold H
              rw [add_sub_cancel_left, le_div_iff₀ (by positivity), div_mul_eq_mul_div,
                  div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
              linarith only [mul_le_mul_of_nonneg_right k db, va',
                  mul_le_mul_of_nonneg_right va' hR.le]
    obtain ⟨P,N,_,hn,profit,hp,hN⟩ := net
    rw [Measure.restrict_univ] at hp hN
    refine lt_of_le_of_lt (lintegral_mono fun z => iSup_le fun x =>
        ENNReal.ofReal_le_ofReal (neg_le_neg (lower z _ x.property))) ?_
    refine hN.trans_lt (lt_of_lt_of_le ?_ (hp.trans (lintegral_mono fun z => ?_)))
    · exact (ENNReal.ofReal_lt_ofReal_iff_of_nonneg hn).mpr (by linarith only [profit, phi_pos t])
    · exact le_iInf fun x => ENNReal.ofReal_le_ofReal (lower z _ x.property)

end Witsenhausen.Anchor.Discharge.LocationSheets
