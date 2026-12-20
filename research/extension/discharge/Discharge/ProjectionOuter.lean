import AnchorProjection
import AnchorExcess

/-! Scalar bounds for the old and new observation costs in an exterior projection.
The retained local band is centered at its mean. The two exponential remainders
below are increasing in the signal displacement, including across zero. -/

open MeasureTheory Set Real
open scoped ENNReal

namespace Witsenhausen.Anchor.Discharge.ProjectionOuter

noncomputable section

variable {x y w l r m c v u β : ℝ}

private theorem exp_bounds (hy : 0 ≤ y) (hx : x ≤ w) (hw : 0 < w) :
        x * (exp (y*x) - 1) ≤ x^2 * ((exp (y*w) - 1) / w) ∧
        exp (y*x) - 1 - y*x ≤ x^2 * ((exp (y*w) - 1 - y*w) / w^2) := by
    have first (a : ℝ) : exp (y*a) - 1 = a * ∫ t in (0:ℝ)..y, exp (t*a) := by
        rw [← intervalIntegral.integral_const_mul,
            intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun t => exp (t*a))]
        · simp
        · intro t _
          convert ((hasDerivAt_id' t).mul_const a).exp using 1
          ring
        · exact Continuous.intervalIntegrable (by fun_prop) _ _
    have second (a : ℝ) :
            exp (y*a) - 1 - y*a = a^2 * ∫ t in (0:ℝ)..y, (y-t)*exp (t*a) := by
        rw [← intervalIntegral.integral_const_mul,
            intervalIntegral.integral_eq_sub_of_hasDerivAt
                (f := fun t => ((y-t)*a+1)*exp (t*a))]
        · simp
          ring
        · intro t _
          convert ((((hasDerivAt_id' t).const_sub y).mul_const a).add_const 1).mul
              ((hasDerivAt_id' t).mul_const a).exp using 1
          ring
        · exact Continuous.intervalIntegrable (by fun_prop) _ _
    constructor
    · rw [first x, first w, mul_div_cancel_left₀ _ hw.ne', ← mul_assoc, ← sq]
      apply mul_le_mul_of_nonneg_left _ (sq_nonneg x)
      apply intervalIntegral.integral_mono_on hy
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      exact fun t ht => exp_le_exp.mpr (mul_le_mul_of_nonneg_left hx ht.1)
    · rw [second x, second w, mul_div_cancel_left₀ _ (pow_ne_zero 2 hw.ne')]
      apply mul_le_mul_of_nonneg_left _ (sq_nonneg x)
      apply intervalIntegral.integral_mono_on hy
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      exact fun t ht => mul_le_mul_of_nonneg_left
          (exp_le_exp.mpr (mul_le_mul_of_nonneg_left hx ht.1)) (sub_nonneg.mpr ht.2)

private theorem translate (y t c : ℝ) :
        phi (y-t) = phi (y-c) * exp ((y-c)*(t-c) - (t-c)^2/2) := by
    rw [phi_exp (y-t), phi_exp (y-c), mul_assoc, ← exp_add]
    ring_nf

def density (y w v : ℝ) :=
    phi y * (1 + ((exp (y*w) - 1 - y*w) / w^2) * v)

def drift (y w l v : ℝ) :=
    min w (((exp (y*w) - 1) / w + l/2) * v / exp (-(v/2)))

variable {a : Point}

private theorem density_upper (ha : Point.Local m l r c v y a) (hy : c ≤ y)
        (hw : 0 < w) (hr : r-c ≤ w) (hm : 0 ≤ m) {V : ℝ} (hv : v ≤ V) :
        a.p ≤ m * density (y-c) w V := by
    let p := phi (y-c)
    let k := (exp ((y-c)*w) - 1 - (y-c)*w) / w^2
    have pk : 0 ≤ p*k := mul_nonneg (phi_pos _).le
        (div_nonneg (by linarith [add_one_le_exp ((y-c)*w)]) (sq_nonneg _))
    have h := ha.moments 1 0 (p-p*(y-c)*c) (p*(y-c)) (p*k) (by
        intro t ht
        simp only [one_mul, zero_mul, add_zero]
        rw [translate y t c]
        have e := (exp_bounds (sub_nonneg.mpr hy)
            (show t-c ≤ w by linarith [ht.2]) hw).2
        have f : exp ((y-c)*(t-c)-(t-c)^2/2) ≤ 1+(y-c)*(t-c)+k*(t-c)^2 := by
            apply le_trans (exp_le_exp.mpr (sub_le_self _ (by positivity)))
            unfold k
            linarith
        exact (mul_le_mul_of_nonneg_left f (phi_pos _).le).trans_eq (by unfold p; ring))
    simp only [one_mul, zero_mul, add_zero, sub_add_cancel] at h
    unfold density
    change a.p ≤ m * (p * (1+k*V))
    apply h.trans
    apply mul_le_mul_of_nonneg_left _ hm
    linarith only [mul_le_mul_of_nonneg_left hv pk]

private theorem drift_upper (ha : Point.Local m l r c v y a) (hy : c ≤ y)
        (hw : 0 < w) (hr : r-c ≤ w) (hm : 0 < m) {L V : ℝ}
        (hl : c-l ≤ L) (hL : 0 ≤ L) (hv : v ≤ V) (hV : 0 ≤ V) :
        a.m ≤ c + drift (y-c) w L V := by
    let p := phi (y-c)
    let k := (exp ((y-c)*w) - 1) / w + L/2
    have sec : y-c ≤ (exp ((y-c)*w) - 1) / w := by
        rw [le_div_iff₀ hw]
        linarith only [add_one_le_exp ((y-c)*w)]
    have hk : y-c ≤ k := by
        unfold k
        linarith
    have k0 : 0 ≤ k := (sub_nonneg.mpr hy).trans hk
    have h := ha.moments (-c) 1 (-(p*c)) p (p*k) (by
        intro t ht
        have e : (t-c)*exp ((y-c)*(t-c) - (t-c)^2/2) ≤ t-c + k*(t-c)^2 := by
            rcases le_total c t with h | h
            · apply le_trans (mul_le_mul_of_nonneg_left
                  (exp_le_exp.mpr (sub_le_self _ (by positivity))) (sub_nonneg.mpr h))
              have s := (exp_bounds (sub_nonneg.mpr hy)
                  (show t-c ≤ w by linarith [ht.2]) hw).1
              unfold k
              linarith only [s,mul_nonneg hL (sq_nonneg (t-c))]
            · apply le_trans (mul_le_mul_of_nonpos_left (add_one_le_exp _)
                  (sub_nonpos.mpr h))
              have b : y-c - (t-c)/2 ≤ k := by
                  unfold k
                  linarith only [ht.1, hl, sec]
              linarith only [mul_le_mul_of_nonneg_right b (sq_nonneg (t-c))]
        rw [translate y t c]
        unfold p
        linarith only [mul_le_mul_of_nonneg_left e (phi_pos (y-c)).le])
    have low : m*(p*exp (-(V/2))) ≤ a.p := by
        refine le_trans (mul_le_mul_of_nonneg_left
            (mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) (phi_pos _).le) hm.le) ha.lower
        linarith
    rw [← sub_le_iff_le_add']
    refine le_min (by linarith [ha.end_le]) ?_
    change a.m-c ≤ k*V/exp (-(V/2))
    rw [le_div_iff₀ (exp_pos _)]
    apply le_of_mul_le_mul_left _ ha.pos
    have t := mul_le_mul_of_nonneg_left hv
        (mul_nonneg hm.le (mul_nonneg (show 0 ≤ p from (phi_pos _).le) k0))
    linarith only [mul_le_mul_of_nonneg_right h (exp_pos (-(V/2))).le,
        mul_le_mul_of_nonneg_right t (exp_pos (-(V/2))).le,
        mul_le_mul_of_nonneg_right low (mul_nonneg k0 hV)]

private theorem mean_lower (ha : Point.Local m l r c v y a) (hy : r ≤ y)
        (hc : c ≤ r) : c ≤ a.m := by
    have h := ha.moments c (-1) (phi (y-c)*c) (-(phi (y-c))) 0 (by
        intro t ht
        have hty : 0 ≤ y-t := by linarith [ht.2]
        have hcy : 0 ≤ y-c := by linarith
        rcases le_total t c with h | h
        · have z : phi (y-t) ≤ phi (y-c) := phi_mono (by
              rw [abs_of_nonneg hty, abs_of_nonneg hcy]
              linarith)
          linarith only [mul_le_mul_of_nonneg_left z (sub_nonneg.mpr h)]
        · have z : phi (y-c) ≤ phi (y-t) := phi_mono (by
              rw [abs_of_nonneg hty, abs_of_nonneg hcy]
              linarith)
          linarith only [mul_le_mul_of_nonneg_left z (sub_nonneg.mpr h)])
    apply le_of_mul_le_mul_left _ ha.pos
    linarith only [h]

private theorem inward_mono {p q P Q d D : ℝ} (hp : 0 < p) (hq : 0 ≤ q)
        (pP : p ≤ P) (qQ : q ≤ Q) (dd : 0 ≤ d) (dD : d ≤ D) :
        inward p q d ≤ inward P Q D := by
    have hP := hp.trans_le pP
    have hQ := hq.trans qQ
    unfold inward
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have e : p*q*(P+Q) ≤ P*Q*(p+q) := by
        linarith only [mul_le_mul_of_nonneg_left qQ (mul_pos hp hP).le,
            mul_le_mul_of_nonneg_left pP (mul_nonneg hq hQ)]
    simp only [mul_assoc]
    apply mul_le_mul (pow_le_pow_left₀ dd dD 2) _ (by positivity) (by positivity)
    linarith only [e]

variable {q : Slice} {prior : Option (ℝ × ℝ)} {V L : ℝ}

def gain (q : Slice) (w L V β y : ℝ) :=
    if q.mean ≤ y then
        inward (source.real (Ioo q.a q.b) * (phi (y-q.mean)*exp (-(V/2))))
            (β*phi (y-q.u)) (max 0 (q.u-q.mean-drift (y-q.mean) w L V))
    else 0

private theorem gain_le (h : q.Checks prior) (hw : 0 < w) (hr : q.r-q.mean ≤ w)
        (hl : q.mean-q.l ≤ L) (hv : q.variance ≤ V) (hb : 0 ≤ β) (y : ℝ) :
        ENNReal.ofReal (gain q w L V β y) ≤ credit q.u β (q.history prior).range y := by
    unfold gain
    split
    case isFalse => simp
    rename_i hy
    refine le_iInf fun ⟨a,ha⟩ => ENNReal.ofReal_le_ofReal ?_
    obtain ⟨_,b,z,hb',hz,rfl⟩ := ha
    change Point.Local (source.real (Ioo q.a q.b)) q.l q.r q.mean q.variance y z at hz
    have hm := source_Ioo h.ordered
    have hu := drift_upper hz hy hw hr hm hl
        ((sub_nonneg.mpr h.average.1).trans hl) hv (h.var_nn.trans hv)
    have bp := hb'.1.pos
    have bz : b.m ≤ z.m := (hb'.1.end_le.trans h.gap.le).trans hz.left
    have az : (b.add z).m ≤ z.m := by
        rw [Point.add, div_le_iff₀ (add_pos bp hz.pos)]
        linarith only [mul_le_mul_of_nonneg_left bz bp.le]
    have hh := phi_pos (y-q.mean)
    apply inward_mono (by positivity) (mul_nonneg hb (phi_pos _).le) _ le_rfl
        (le_max_left _ _)
    · exact max_le (sub_nonneg.mpr (az.trans (hz.end_le.trans h.jump.le)))
          (by linarith only [hu,az])
    · apply le_trans _ (le_add_of_nonneg_left bp.le)
      refine le_trans (mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) hh.le) hm.le) hz.lower
      linarith

private theorem pair_sum {a b z : Point} (ha : 0 < a.p) (hb : 0 < b.p) (hz : 0 < z.p) :
        (a.add b).pair z ≤ a.pair z + b.pair z := by
    have hab := add_pos ha hb
    have j : (z.m-(a.add b).m)^2 * (a.p+b.p) ≤
            (z.m-a.m)^2*a.p+(z.m-b.m)^2*b.p := by
        apply le_of_mul_le_mul_right _ hab
        rw [mul_assoc, ← sq, ← mul_pow]
        unfold Point.add
        dsimp
        rw [sub_mul, div_mul_cancel₀ _ hab.ne']
        linarith only [mul_nonneg (mul_pos ha hb).le (sq_nonneg (a.m-b.m))]
    unfold Point.pair inward
    change _ / (a.p+b.p+z.p) ≤ _ + _
    rw [div_le_iff₀ (by positivity)]
    have first : (z.m-a.m)^2*a.p*z.p ≤
            (z.m-a.m)^2*a.p*z.p/(a.p+z.p)*(a.p+b.p+z.p) := by
        nth_rw 1 [← div_mul_cancel₀ ((z.m-a.m)^2*a.p*z.p) (add_pos ha hz).ne']
        exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    have last : (z.m-b.m)^2*b.p*z.p ≤
            (z.m-b.m)^2*b.p*z.p/(b.p+z.p)*(a.p+b.p+z.p) := by
        nth_rw 1 [← div_mul_cancel₀ ((z.m-b.m)^2*b.p*z.p) (add_pos hb hz).ne']
        exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    change (z.m-(a.add b).m)^2*(a.p+b.p)*z.p ≤ _
    linarith only [mul_le_mul_of_nonneg_right j hz.le, first, last]

private theorem fee_pair {a b : Point} (ha : 0 < a.p) (hb : 0 < b.p) (x : ℝ) :
        a.square x + b.square x = a.pair b + (a.add b).square x := by
    unfold Point.square Point.pair Point.add inward
    dsimp
    field_simp
    ring

private theorem fee_le (i : Insertion) (y : ℝ) (ha : 0 < a.p) :
        i.fee y a ≤ a.pair (i.near y) + a.pair (i.far y) + (i.near y).pair (i.far y) := by
    have hn : 0 < (i.near y).p := mul_pos (source_Ioo (by linarith)) (phi_pos _)
    have hf : 0 < (i.far y).p := mul_pos (source_Ioi _) (phi_pos _)
    unfold Insertion.fee Insertion.average
    dsimp only
    rw [fee_pair ha hn, add_assoc, fee_pair (add_pos ha hn) hf]
    simp only [Point.square, sub_self, zero_pow (by decide : 2 ≠ 0), mul_zero, add_zero,
        add_assoc]
    exact add_le_add le_rfl (pair_sum ha hn hf)

/-- Cost against a band of mass at most m whose signals lie at least D below
the trial action. The observation t is measured from the trial action. -/
def remote (m n D t : ℝ) :=
    if t < -5 then 9*t^2 * max (n*phi t) (m*phi (-2*t))
    else D^2 * (m*phi (t+D))

private theorem decay {t d D : ℝ} (h : 3 ≤ D) (ht : 1 ≤ t+D) (hd : D ≤ d) :
        d^2 * phi (t+d) ≤ D^2 * phi (t+D) := by
    let z := ((t+d)^2 - (t+D)^2)/2
    have e : phi (t+D) = exp z * phi (t+d) := by
        rw [phi_exp (t+D), phi_exp (t+d), mul_left_comm, ← exp_add]
        unfold z
        ring_nf
    have hz : d-D+(d-D)^2/2 ≤ z := by
        unfold z
        linarith only [mul_le_mul_of_nonneg_right ht (sub_nonneg.mpr hd)]
    have g : d^2 ≤ D^2*(z+1) := by
        have a : 2*D ≤ D^2 := by nlinarith
        have b : 2 ≤ D^2 := by nlinarith
        linarith only [mul_le_mul_of_nonneg_left hz (sq_nonneg D),
            mul_le_mul_of_nonneg_right a (sub_nonneg.mpr hd),
            mul_le_mul_of_nonneg_right b (sq_nonneg (d-D))]
    rw [e, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right
        (g.trans (mul_le_mul_of_nonneg_left (add_one_le_exp z) (sq_nonneg D))) (phi_pos _).le

private theorem remote_le {n D : ℝ} (ha : Point.Remote m r y a) (hn : 0 < n)
        (hD : 10 ≤ D) (hr : D ≤ u-r) :
        a.pair ⟨n*phi (y-u),u⟩ ≤ remote m n D (y-u) := by
    have hm : 0 < m := pos_of_mul_pos_left (ha.pos.trans_le ha.density) (phi_pos _).le
    have hn' := mul_pos hn (phi_pos (y-u))
    have major {d : ℝ} (h : 3 ≤ d) (ht : 1 ≤ y-u+d) (hd : d ≤ u-a.m) :
            a.pair ⟨n*phi (y-u),u⟩ ≤ d^2*(m*phi (y-u+d)) := by
        have p := a.pair_le ⟨n*phi (y-u),u⟩ ha.pos hn'.le u
        simp only [Point.square, sub_self, zero_pow (by decide : 2 ≠ 0), mul_zero,
            add_zero] at p
        have e := decay h ht hd
        rw [show y-u+(u-a.m) = y-a.m by ring] at e
        exact p.trans (by linarith only [
            mul_le_mul_of_nonneg_right ha.density (sq_nonneg (u-a.m)),
            mul_le_mul_of_nonneg_left e hm.le])
    unfold remote
    split
    next h =>
        rcases le_total (u-a.m) (-3*(y-u)) with b | b
        · have p := a.pair_le ⟨n*phi (y-u),u⟩ ha.pos hn'.le a.m
          simp only [Point.square, sub_self, zero_pow (by decide : 2 ≠ 0), mul_zero,
              zero_add, sub_sq_comm a.m u] at p
          rw [mul_comm (n*phi (y-u))] at p
          apply p.trans
          apply mul_le_mul _ (le_max_left _ _) hn'.le (by positivity)
          nlinarith only [pow_le_pow_left₀ (by linarith [ha.end_le] : 0 ≤ u-a.m) b 2]
        · have p := major (by linarith) (by linarith) b
          rw [show y-u + -3*(y-u) = -2*(y-u) by ring,
              show (-3*(y-u))^2 = 9*(y-u)^2 by ring] at p
          exact p.trans (mul_le_mul_of_nonneg_left (le_max_right _ _) (by positivity))
    next h =>
        exact major (by linarith) (by linarith) (by linarith [ha.end_le])

def nearCost (q : Slice) (w V n u y : ℝ) :=
    if q.mean+w ≤ y then
        inward (source.real (Ioo q.a q.b) * density (y-q.mean) w V)
            (n*phi (y-u)) (u-q.mean)
    else (u-q.l)^2 * (n*phi (y-u))

private theorem near_le {n : ℝ} (h : q.Checks prior) (hw : 0 < w)
        (hr : q.r-q.mean ≤ w) (hv : q.variance ≤ V) (hn : 0 < n) (hu : q.r ≤ u)
        (ha : Point.Local (source.real (Ioo q.a q.b)) q.l q.r q.mean q.variance y a) :
        a.pair ⟨n*phi (y-u),u⟩ ≤ nearCost q w V n u y := by
    have hn' := mul_pos hn (phi_pos (y-u))
    have hd := sub_nonneg.mpr (ha.end_le.trans hu)
    unfold nearCost
    split
    next hy =>
        have z := density_upper ha (by linarith) hw hr (source_Ioo h.ordered).le hv
        exact inward_mono ha.pos hn'.le z le_rfl hd
            (sub_le_sub_left (mean_lower ha (by linarith) h.average.2) u)
    next =>
        have p := a.pair_le ⟨n*phi (y-u),u⟩ ha.pos hn'.le a.m
        simp only [Point.square, sub_self, zero_pow (by decide : 2 ≠ 0), mul_zero,
            zero_add, sub_sq_comm a.m u] at p
        rw [mul_comm (n*phi (y-u))] at p
        exact p.trans (mul_le_mul_of_nonneg_right
            (pow_le_pow_left₀ hd (sub_le_sub_left ha.left u) 2) hn'.le)

def nearMass (b : ℝ) := source.real (Ioo b (b+7))
def farMass (b : ℝ) := source.real (Ioi (b+7))

/-- Combine coincident actions before bounding the fee. -/
def firstMass (b u v : ℝ) :=
    if u = v then nearMass b + farMass b else nearMass b

private theorem firstMass_pos (b u v : ℝ) : 0 < firstMass b u v := by
    have hn : 0 < nearMass b := source_Ioo (by linarith)
    have hf : 0 < farMass b := source_Ioi _
    unfold firstMass
    split <;> positivity

private theorem same_fee {b : ℝ} (ha : 0 < a.p) :
        (Insertion.mk b u u).fee y a =
            a.pair ⟨(nearMass b + farMass b)*phi (y-u),u⟩ := by
    let i := Insertion.mk b u u
    let z : Point := ⟨(nearMass b + farMass b)*phi (y-u),u⟩
    have hn : 0 < nearMass b := source_Ioo (by linarith)
    have hf : 0 < farMass b := source_Ioi _
    have hp := phi_pos (y-u)
    have hz : 0 < z.p := mul_pos (add_pos hn hf) hp
    have e : i.average y a = (a.add z).m := by
        change ((a.add ⟨nearMass b*phi (y-u),u⟩).add ⟨farMass b*phi (y-u),u⟩).m = _
        unfold Point.add z
        dsimp
        rw [mul_div_cancel₀ _ (add_pos ha (mul_pos hn hp)).ne']
        ring_nf
    have j (x : ℝ) : (i.near y).square x + (i.far y).square x = z.square x := by
        change nearMass b*phi (y-u)*(x-u)^2 + farMass b*phi (y-u)*(x-u)^2 =
            (nearMass b + farMass b)*phi (y-u)*(x-u)^2
        ring
    change i.fee y a = a.pair z
    unfold Insertion.fee
    dsimp only
    rw [add_assoc, j, fee_pair ha hz, e]
    simp [Point.square]

def backCost (q : Slice) (prior : Option (ℝ × ℝ)) (n D E t : ℝ) :=
    match prior with
    | none => remote (source.real (Iio q.a)) n D t
    | some (a,_) => remote (source.real (Iio a)) n E t +
        remote (source.real (Ioo a q.a)) n D t

variable {D E F : ℝ}

private theorem back_le {n : ℝ} (ha : (q.history prior).back y a)
        (hn : 0 < n) (hD : 10 ≤ D) (hd : D ≤ u-q.prev)
        (he : ∀ t d, prior = some (t,d) → 10 ≤ E ∧ E ≤ u-d) :
        a.pair ⟨n*phi (y-u),u⟩ ≤ backCost q prior n D E (y-u) := by
    match prior with
    | none => exact remote_le ha.1 hn hD hd
    | some (t,d) =>
        obtain ⟨x,z,hx,hz,rfl⟩ := ha.2 t d rfl
        obtain ⟨hE,le⟩ := he t d rfl
        exact (pair_sum hx.pos hz.pos (mul_pos hn (phi_pos _))).trans
            (add_le_add (remote_le hx hn hE le) (remote_le hz hn hD hd))

def lastCost (q : Slice) (u v F y : ℝ) :=
    if u = v then 0 else
        remote (source.real (Iio q.b)) (farMass q.b) F (y-v) +
            inward (nearMass q.b*phi (y-u)) (farMass q.b*phi (y-v)) (v-u)

def trialCost (q : Slice) (prior : Option (ℝ × ℝ)) (w V u v D E F y : ℝ) :=
    let n := firstMass q.b u v
    backCost q prior n D E (y-u) + nearCost q w V n u y + lastCost q u v F y

private theorem surcharge_le (h : q.Checks prior) (hw : 0 < w) (hr : q.r-q.mean ≤ w)
        (hv : q.variance ≤ V) (hu : q.r ≤ u) (hD : 10 ≤ D) (hd : D ≤ u-q.prev)
        (he : ∀ t d, prior = some (t,d) → 10 ≤ E ∧ E ≤ u-d)
        (hf : u ≠ v → 10 ≤ F ∧ F ≤ v-q.r) (y : ℝ) :
        surcharge ⟨q.b,u,v⟩ (q.history prior).range y ≤
            ENNReal.ofReal (trialCost q prior w V u v D E F y) := by
    refine iSup_le fun ⟨a,ha⟩ => ENNReal.ofReal_le_ofReal ?_
    obtain ⟨hpool,b,z,hb,hz,rfl⟩ := ha
    have hn := firstMass_pos q.b u v
    have first := (pair_sum hb.1.pos hz.pos (mul_pos hn (phi_pos (y-u)))).trans
        (add_le_add (back_le hb hn hD hd he) (near_le h hw hr hv hn hu hz))
    unfold trialCost lastCost
    dsimp only
    split
    next e =>
        subst v
        rw [same_fee hpool.pos, add_zero]
        simpa only [firstMass, if_true] using first
    next e =>
        have last := remote_le hpool (show 0 < farMass q.b from source_Ioi _)
            (hf e).1 (hf e).2
        apply (fee_le _ _ hpool.pos).trans
        rw [add_assoc]
        simp only [firstMass, if_neg e] at first ⊢
        exact add_le_add first (add_le_add last le_rfl)

/-- An action envelope at a single source excess. Its tabulation only needs
the outgoing offset z and risk h. -/
def node (z h x p : ℝ) : Prop :=
    ∀ d r, Target 0 z h d r → p ≤ (z+d-x)^2/25 + r

private theorem cone_node {z h x : ℝ} :
        node z h x (cone 0 (z^2/25+h) x) := by
    intro d r hr
    have j := hr.risk_nn
    let t := sqrt ((z+d-x)^2+25*r)
    have nn : 0 ≤ t := sqrt_nonneg _
    have eq : t^2 = (z+d-x)^2+25*r := sq_sqrt (by positivity)
    have h₁ : |z+d-x| ≤ t := by
        apply le_of_sq_le_sq _ nn
        rw [sq_abs]
        linarith
    have h₂ : sqrt (25*(z^2/25+h)) ≤ t + |x-0| := by
        refine sqrt_le_iff.mpr ⟨by positivity,?_⟩
        have s := pow_le_pow_left₀ (abs_nonneg _) (abs_sub_le (z+d) x 0) 2
        rw [sq_abs] at s
        have a := hr.tested
        simp only [sub_zero] at a s ⊢
        linarith only [eq, s, a, sq_abs (z+d-x),
            mul_le_mul_of_nonneg_right h₁ (abs_nonneg x)]
    have e : max 0 (sqrt (25*(z^2/25+h)) - |x-0|) ≤ t := max_le nn (by linarith)
    unfold cone
    linarith only [eq, pow_le_pow_left₀ (le_max_left 0 _) e 2]

/-- The grid correction is the maximum interpolation error of a parabola
on a step of length 1/64. Cone values are valid at the same nodes. -/
private theorem interpolate {z h x p s t : ℝ} (hs : node z h x s)
        (ht : node z h (x+1/64) t) (hp : p ∈ Icc (0:ℝ) 1) :
        node z h (x+p/64) ((1-p)*s + p*t - 256/104857600) := by
    intro d r hr
    linarith only [mul_le_mul_of_nonneg_left (hs d r hr) (sub_nonneg.mpr hp.2),
        mul_le_mul_of_nonneg_left (ht d r hr) hp.1, sq_nonneg (p-1/2)]

private theorem old_le {f : ℝ → ℝ}
        (hf : ∀ x, 0 < x → node (q.u-q.b) q.h x (f x)) :
        (∫⁻ x in Ioi q.b, ENNReal.ofReal (f (x-q.b)) ∂source) ≤ oldTail q.b q.u q.h := by
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    apply le_trans _ (le_max_left _ _)
    refine le_iInf fun d => le_iInf fun r => le_iInf fun hr => ENNReal.ofReal_le_ofReal ?_
    have t : Target 0 (q.u-q.b) q.h d r := by
        refine ⟨hr.nonneg, hr.risk_nn, ?_, hr.binary, ?_⟩
        · simp only [sub_zero]
          rw [show q.u-q.b+d = q.u+d-q.b by ring]
          exact hr.tested
        · intro k hk hd
          rw [show 0-(q.u-q.b) = q.b-q.u by ring]
          exact hr.oscillator k hk hd
    have h := hf (x-q.b) (sub_pos.mpr hx) d r t
    rwa [show q.u-q.b+d-(x-q.b) = q.u+d-x by ring] at h

def hat (i : ℕ) (x : ℝ) := max (1-|64*x-i|) 0

def ramp (t : ℝ) := (Ioi t).indicator (fun x => x-t)

def call (b t : ℝ) := 25*sourcePDF (max b t) - t*survival (max b t)

def weight (b : ℝ) (i : ℕ) :=
    let t := b+i/64
    64 * (call b (t-1/64) - 2*call b t + call b (t+1/64))

private theorem weight_eq {b : ℝ} (hb : 0 ≤ b) (i : ℕ) :
        (∫ x in Ioi b, hat i (x-b) ∂source) = weight b i := by
    let t := b+i/64
    have repr (x : ℝ) : hat i (x-b) =
            64*(ramp (t-1/64) x - 2*ramp t x + ramp (t+1/64) x) := by
        unfold hat ramp
        have h : 64*(x-b)-i = 64*(x-t) := by unfold t; ring
        rw [h]
        simp only [Set.indicator, mem_Ioi]
        rcases lt_or_ge t x with h | h
        · rw [if_pos (by linarith : t-1/64 < x), if_pos h,
              abs_of_nonneg (by linarith : 0 ≤ 64*(x-t))]
          split
          · rw [max_eq_right (by linarith)]
            ring
          · rw [max_eq_left (by linarith)]
            ring
        · rw [if_neg h.not_gt, if_neg (by linarith : ¬t+1/64 < x),
              abs_of_nonpos (by linarith : 64*(x-t) ≤ 0)]
          split
          · rw [max_eq_left (by linarith)]
            ring
          · rw [max_eq_right (by linarith)]
            ring
    have ri (a : ℝ) : Integrable (ramp a) (source.restrict (Ioi b)) :=
        (((moderate_id.sub (moderate_const a)).integrable 0 25).indicator
            measurableSet_Ioi).integrableOn
    have eval (a : ℝ) : (∫ x in Ioi b, ramp a x ∂source) = call b a := by
        unfold ramp call survival
        rw [setIntegral_indicator measurableSet_Ioi, Ioi_inter_Ioi,
            integral_sub (moderate_id.integrable 0 25).integrableOn (integrable_const a),
            tail_first (hb.trans (le_max_left _ _)), setIntegral_const, smul_eq_mul, mul_comm a]
    have part : Integrable (fun x => ramp (t-1/64) x - 2*ramp t x)
            (source.restrict (Ioi b)) := (ri _).sub ((ri _).const_mul 2)
    simp_rw [repr]
    rw [integral_const_mul, integral_add part (ri _),
        integral_sub (ri _) ((ri _).const_mul 2), integral_const_mul, eval, eval, eval]
    rfl

/-- A table entry may be justified by the cone alone or by testing actions. -/
def gridCheck (z h : ℝ) (n : ℕ) (A : ℕ → ℝ) :=
    ∀ i < n, A i ≤ cone 0 (z^2/25+h) (i/64) ∨ node z h (i/64) (A i)

private theorem hat_bound {z h : ℝ} {n : ℕ} {A : ℕ → ℝ}
        (check : gridCheck z h n A) (hx : 0 < x) :
        node z h x ((∑ i ∈ Finset.range n, A i * hat i x) - 256/104857600) := by
    let k := ⌊64*x⌋₊
    let B (i : ℕ) := if i < n then A i else 0
    let S := Finset.range (max n (k+2))
    have lo : (k : ℝ) ≤ 64*x := Nat.floor_le (by positivity)
    have hi : 64*x < (k : ℝ)+1 := Nat.lt_floor_add_one _
    have bound (i : ℕ) : node z h (i/64) (B i) := by
        unfold B
        split
        next hi =>
            rcases check i hi with b | b
            · exact fun d r hr => b.trans (cone_node d r hr)
            · exact b
        next =>
            intro d r hr
            exact add_nonneg (by positivity) hr.risk_nn
    have expand : (∑ i ∈ Finset.range n, A i * hat i x) =
            ∑ i ∈ S, B i * hat i x := by
        apply Finset.sum_subset_zero_on_sdiff (Finset.range_mono (le_max_left _ _))
        · intro i hi
          simp [B, Finset.mem_range.not.mp (Finset.mem_sdiff.mp hi).2]
        · intro i hi
          simp [B, Finset.mem_range.mp hi]
    have restrict : (∑ i ∈ ({k,k+1} : Finset ℕ), B i * hat i x) =
            ∑ i ∈ S, B i * hat i x := by
        apply Finset.sum_subset
        · intro i hi
          simp only [Finset.mem_insert, Finset.mem_singleton] at hi
          exact Finset.mem_range.mpr (by omega)
        · intro i _ hi'
          simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hi'
          have far : 1 ≤ |64*x-i| := by
              rcases lt_or_ge i k with h | h
              · have b : (i:ℝ)+1 ≤ k := by exact_mod_cast h
                exact le_trans (by linarith : 1 ≤ 64*x-i) (le_abs_self _)
              · have b : (k:ℝ)+2 ≤ i := by exact_mod_cast (show k+2 ≤ i by omega)
                exact le_trans (by linarith : 1 ≤ -(64*x-i)) (neg_le_abs _)
          rw [hat, max_eq_right (by linarith), mul_zero]
    let p := 64*x-k
    have hp : p ∈ Icc (0:ℝ) 1 := ⟨sub_nonneg.mpr lo, by unfold p; linarith⟩
    have a : hat k x = 1-p := by
        rw [hat, abs_of_nonneg hp.1, max_eq_left (sub_nonneg.mpr hp.2)]
    have b : hat (k+1) x = p := by
        rw [hat, Nat.cast_add, Nat.cast_one, abs_of_nonpos (by linarith),
            show 1 - -(64*x-(k+1)) = p by unfold p; ring, max_eq_left hp.1]
    rw [expand, ← restrict, Finset.sum_pair (by omega : k ≠ k+1), a, b]
    have j := bound (k+1)
    rw [Nat.cast_add, Nat.cast_one, add_div] at j
    have t := interpolate (bound k) j hp
    rw [show (k:ℝ)/64+p/64 = x by unfold p; ring] at t
    rw [mul_comm (B k), mul_comm (B (k+1))]
    exact t

def sourceFloor (b : ℝ) (n : ℕ) (A : ℕ → ℝ) :=
    (∑ i ∈ Finset.range n, A i * weight b i) - source.real (Ioi b)*(256/104857600)

private theorem source_bound {n : ℕ} {A : ℕ → ℝ} (hb : 0 ≤ q.b)
        (check : gridCheck (q.u-q.b) q.h n A) :
        ENNReal.ofReal (sourceFloor q.b n A) ≤ oldTail q.b q.u q.h := by
    let f (x : ℝ) := (∑ i ∈ Finset.range n, A i * hat i x) - 256/104857600
    have item (i : ℕ) (_ : i ∈ Finset.range n) :
            Integrable (fun x => A i * hat i (x-q.b)) (source.restrict (Ioi q.b)) := by
        apply Integrable.const_mul
        refine (integrable_const (1:ℝ)).mono' (by unfold hat; fun_prop) ?_
        refine .of_forall fun x => ?_
        rw [Real.norm_eq_abs, hat, abs_of_nonneg (le_max_right _ _)]
        exact max_le (sub_le_self _ (abs_nonneg _)) zero_le_one
    have total := integrable_finset_sum _ item
    have eq : (∫ x in Ioi q.b, f (x-q.b) ∂source) = sourceFloor q.b n A := by
        unfold f sourceFloor
        rw [integral_sub total (integrable_const _), integral_finset_sum _ item,
            setIntegral_const, smul_eq_mul]
        simp only [integral_const_mul, weight_eq hb]
    have fi : Integrable (fun x => f (x-q.b)) (source.restrict (Ioi q.b)) :=
        total.sub (integrable_const _)
    have mi := fi.sup (integrable_const 0)
    rw [← eq]
    apply le_trans (ENNReal.ofReal_le_ofReal (integral_mono fi mi le_sup_left))
    rw [ofReal_integral_eq_lintegral_ofReal mi (.of_forall fun _ => le_max_right _ _)]
    have clear (z : ℝ≥0∞) : max z 0 = z := max_eq_left bot_le
    simp only [Pi.sup_apply, ENNReal.ofReal_max, ENNReal.ofReal_zero, clear]
    exact old_le (f := f) (fun _ hx => hat_bound check hx)

/-- Movement of the entire upper tail to one action. -/
def move (b u : ℝ) := ((u^2+25)*survival b + (b-2*u)*25*sourcePDF b)/25

private theorem move_eq {b : ℝ} (hb : 0 ≤ b) (u : ℝ) :
        (∫ x in Ioi b, (u-x)^2/25 ∂source) = move b u := by
    have i := Excess.moderate b (moderate_id.sub (moderate_const b))
    have j := (moderate_const (2*(u-b))).mul (moderate_id.sub (moderate_const b))
    have linear : survival b * Excess.mean b = 25*sourcePDF b := by
        rw [Excess.mean, Excess.physical, tail_first hb]
    rw [← Excess.physical, integral_div]
    have ident (x : ℝ) : (u-x)^2 = (x-b)^2 - 2*(u-b)*(x-b) + (u-b)^2 := by ring
    rw [funext ident]
    have part : Integrable (fun x => (x-b)^2 - 2*(u-b)*(x-b)) (Excess.law b) :=
        (Excess.moderate b (moderate_id.sub (moderate_const b)).sq).sub (Excess.moderate b j)
    rw [integral_add part (integrable_const _),
        integral_sub (Excess.moderate b (moderate_id.sub (moderate_const b)).sq)
            (i.const_mul _), integral_const_mul, Excess.average, Moments.constant]
    unfold move
    have h := Excess.moment b
    unfold Excess.raw at h
    linarith only [congrArg (fun a => survival b * a) h,
        congrArg (fun a => (b-2*u) * a) linear]

def movement (b u v : ℝ) := move b u + (move (b+7) v - move (b+7) u)

private theorem movement_eq {b : ℝ} (hb : 0 ≤ b) (u v : ℝ) :
        travel (Ioi b) (Insertion.mk b u v).send = ENNReal.ofReal (movement b u v) := by
    haveI := no_atoms
    let f (a x : ℝ) := (a-x)^2/25
    have fi (a : ℝ) : Integrable (f a) source :=
        ((moderate_const a).sub moderate_id).sq.integrable 0 25 |>.div_const _
    let diff (x : ℝ) := f v x - f u x
    have di : Integrable diff source := (fi v).sub (fi u)
    let g := (Ici (b+7)).indicator diff
    have gi : Integrable g source := di.indicator measurableSet_Ici
    have eq (x : ℝ) : ((Insertion.mk b u v).send x - x)^2/25 = f u x + g x := by
        simp only [Insertion.send, g, Set.indicator, mem_Ici, diff, f]
        split_ifs <;> linarith
    have eval : (∫ x in Ioi b, g x ∂source) = move (b+7) v - move (b+7) u := by
        have h : 0 ≤ b+7 := by linarith
        have s : Ici (b+7) ⊆ Ioi b :=
            fun _ e => lt_of_lt_of_le (by linarith : b < b+7) e
        unfold g
        rw [setIntegral_indicator measurableSet_Ici, inter_eq_right.mpr s,
            ← Measure.restrict_congr_set Ioi_ae_eq_Ici]
        unfold diff
        rw [integral_sub (fi v).integrableOn (fi u).integrableOn, ← move_eq h, ← move_eq h]
    unfold travel movement
    simp_rw [eq]
    have it : Integrable (fun x => f u x + g x) (source.restrict (Ioi b)) :=
        (fi u).integrableOn.add gi.integrableOn
    rw [← ofReal_integral_eq_lintegral_ofReal it,
        integral_add (fi u).integrableOn gi.integrableOn, eval, ← move_eq hb]
    refine .of_forall fun x => ?_
    change 0 ≤ f u x + g x
    rw [← eq]
    positivity

/-- For a mean bin [lo,hi], both variance bounds apply simultaneously. -/
def varianceCap (W N lo hi : ℝ) := min (N-lo^2) ((W-lo)*hi)

/-- Necessary test for every projection in either exterior level. A source
envelope, a mean bin and the two proposed actions suffice. There are no
remaining optimizations over retained populations or posterior points. -/
theorem comparison {j : Level} {R U W M N k s lo hi δ e : ℝ} {n : ℕ} {A : ℕ → ℝ}
        (p : Projection j q prior R U W M N k s) (hcut : 0 ≤ q.b)
        (earlier : ∀ t d, prior = some (t,d) → d ≤ q.c-10)
        (bin : q.mean-q.c ∈ Icc lo hi) (hlo : 0 ≤ lo) (hw : lo < W)
        (hd : W-lo ≤ δ) (hg : 10 ≤ δ+j.gap) (he : e ≠ 0 → 10 ≤ δ+e-(W-lo))
        (hb : 0 ≤ β) (check : gridCheck (q.u-q.b) q.h n A) :
        let i : Insertion := ⟨q.b,q.mean+δ,q.mean+δ+e⟩
        let V := varianceCap W N lo hi
        ENNReal.ofReal (sourceFloor q.b n A) +
            (∫⁻ y, ENNReal.ofReal (gain q (W-lo) hi V β y)) ≤
        ENNReal.ofReal (movement q.b i.first i.last) + ENNReal.ofReal β * ENNReal.ofReal q.h +
            ∫⁻ y, ENNReal.ofReal (trialCost q prior (W-lo) V i.first i.last
                (δ+j.gap) (δ+10) (δ+e-(W-lo)) y) := by
    intro i V
    have h := p.eligible
    have width : q.r-q.mean ≤ W-lo := by linarith only [p.width,bin.1]
    have start : q.mean-q.l ≤ hi := by rw [← p.start]; exact bin.2
    have cap : q.variance ≤ V := by
        refine le_min ?_ (h.variance_cap.trans
            (mul_le_mul width start (sub_nonneg.mpr h.average.1) (sub_nonneg.mpr hw.le)))
        linarith only [p.moments.sq, pow_le_pow_left₀ hlo bin.1 2]
    have hprev : δ+j.gap ≤ i.first-q.prev := by
        change δ+j.gap ≤ q.mean+δ-q.prev
        linarith only [p.gap, h.average.1]
    have past : ∀ t d, prior = some (t,d) → 10 ≤ δ+10 ∧ δ+10 ≤ i.first-d := by
        intro t d ht
        change 10 ≤ δ+10 ∧ δ+10 ≤ q.mean+δ-d
        constructor <;> linarith only [earlier t d ht, hw, hd, bin.1, hlo]
    have last : i.first ≠ i.last → 10 ≤ δ+e-(W-lo) ∧ δ+e-(W-lo) ≤ i.last-q.r := by
        intro ne
        exact ⟨he (fun eq => ne (by simp [i,eq])), by unfold i; dsimp; linarith⟩
    have first : q.r ≤ i.first := by change q.r ≤ q.mean+δ; linarith
    rw [← movement_eq hcut]
    have test := h.test i.first i.last β hb
    exact (add_le_add (source_bound hcut check)
        (lintegral_mono (gain_le h (sub_pos.mpr hw) width start cap hb))).trans
        (test.trans (add_le_add le_rfl
            (lintegral_mono (surcharge_le h (sub_pos.mpr hw) width cap first hg hprev past last))))

end

end Witsenhausen.Anchor.Discharge.ProjectionOuter
