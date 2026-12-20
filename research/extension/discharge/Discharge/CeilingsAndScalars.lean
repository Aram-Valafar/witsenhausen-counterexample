import Discharge.Normal

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace Witsenhausen.Anchor.Discharge

open Trial

/-! To bound the movement integral, subtract the target under the probability
measure. On each band we use a polynomial P in the local coordinate z such
that (sourcePDF · P)' dominates the centered cost times sourcePDF.
The endpoint bounds telescope, so the only Gaussian estimate needed is a
continued fraction at the two ends of the table. -/

namespace Movement

private abbrev Poly := List ℤ

private def add : Poly → Poly → Poly
    | [], q => q
    | p, [] => p
    | a :: p, b :: q => (a + b) :: add p q

private def scale (a : ℤ) (p : Poly) := p.map (a * ·)

private def prod (q : Poly) : Poly → Poly
    | [] => []
    | a :: p => add (scale a q) (0 :: prod q p)

private def diff : Poly → Poly
    | [] => []
    | _ :: p => add p (0 :: diff p)

private def modes : Poly → Poly → Poly → Poly
    | [], _, _ => []
    | c :: cs, a, b =>
        add (scale c a) (modes cs b (add (0 :: scale 2 b) (scale (-1) a)))

private def atInt (z : ℤ) : Poly → ℤ
    | [] => 0
    | a :: p => a + z * atInt z p

private def size : Poly → ℤ
    | [] => 0
    | a :: p => |a| + size p

private def margin : Poly → ℤ
    | [] => 0
    | a :: p => a - size p

private def unitTick : ℤ := 2 * 10^15
private def weight : ℤ := 25 * unitTick^2 * 10^9
private def target : ℤ := 134835410349775135695915354 * 10^14
private def mid (i : Fin 13) := edges i.castSucc + edges i.succ
private def width (i : Fin 13) := edges i.succ - edges i.castSucc
private def signal (i : Fin 13) := modes (List.ofFn (curves i)) [1] [0, 1]

private def forcing (i : Fin 13) :=
    let B := add (scale 2 (signal i)) (scale (-1) [mid i, width i])
    add (scale (10^9) (prod B B)) [-target]

/-- With d = unitTick, h = width and X = mid + hz, x = X/d.
For the primitive p/weight, multiply the differential inequality by
25 h d weight to get this integer polynomial. -/
private def residual (i : Fin 13) (p : Poly) :=
    let X := [mid i, width i]
    add (add (scale (25 * unitTick^2) (diff p)) (scale (-width i) (prod p X)))
        (scale (-25 * width i * unitTick) (forcing i))

/-- Endpoint bounds in units of 1/weight. The first covers the tail.
Interior entries round each outgoing value up by 10^9 ticks. -/
private def boundary : Fin 14 → ℤ :=
    ![37359593863348309806113622745228203059651, 24839906004153173679089233702310992782174,
        22146616301497997560707597071716245954349, 18743158862701316438512010870323845580897,
        14339283778003799170036042971685597951433, 8925949047679431522367865991179699978508,
        2988569410791326892360313778354552375850, -2988569410791326892360314600720512172724,
        -8925949047679431522367870811308862094656, -14339283778003799170036239504615126711767,
        -18743158862701316438590442768504387114382, -22146616301497998061462760120897354317131,
        -24839906004248159797706950189279677957630, -37359593863348309806113622745228203059651]

/-- Constant coefficient and degree for each band. Before rounding, the
recurrence is affine in its seed. Solve at z = -1 for the incoming boundary
plus 10^10 ticks, then round the seed and check both endpoints. -/
private def seeds : Fin 13 → ℤ × ℕ :=
    ![(-6296375411809117899190641640516771345164, 62),
        (-6294974444869288982765723739228703120682, 60),
        (-6570382421246925477119326855456111557512, 54),
        (-6167439230613779695728090179131240451504, 50),
        (-4780219040194844110615243212589337110212, 46),
        (-2540607252382371003471823561148865427093, 42),
        (-330939754982874, 40),
        (2540607252382371003471821967171758187797, 42),
        (4780219040194844110615218968732586695936, 46),
        (6167439230613779695725081634742902877771, 50),
        (6570382421246925472497258209413402218922, 54),
        (6294974444869135718990081070566487099150, 60),
        (6296375265602226826807042906000709746411, 62)]

/-- Solve the coefficient recurrence for the residual equation with a small
positive constant added to the cost. Truncation and integer division are
accounted for by checking the resulting polynomial, including the last term. -/
private def series (i : Fin 13) (k : ℤ) (prev now : ℤ) (f : Poly) : ℕ → Poly
    | 0 => [now]
    | n+1 =>
        let next := width i * (25 * unitTick * f.headD 0 + mid i * now + width i * prev)
            / (25 * unitTick^2 * k)
        now :: series i (k+1) now next f.tail n

private def primitive (i : Fin 13) :=
    series i 1 0 (seeds i).1 (add [10^12] (forcing i)) (seeds i).2

set_option maxHeartbeats 4000000 in
private theorem checked : ∀ i : Fin 13,
        boundary i.castSucc ≤ atInt (-1) (primitive i) ∧
        atInt 1 (primitive i) ≤ boundary i.succ ∧
        0 ≤ margin (residual i (primitive i)) := by
    decide +kernel

private noncomputable def ev : Poly → ℝ → ℝ
    | [], _ => 0
    | a :: p, z => a + z * ev p z

private theorem ev_add (p q : Poly) (z : ℝ) :
        ev (add p q) z = ev p z + ev q z := by
    induction p generalizing q with
    | nil => simp [add, ev]
    | cons a p ih =>
        cases q with
        | nil => simp [add, ev]
        | cons b q => simp only [add, ev, ih, Int.cast_add]; ring

private theorem ev_scale (a : ℤ) (p : Poly) (z : ℝ) :
        ev (scale a p) z = a * ev p z := by
    induction p with
    | nil => simp [scale, ev]
    | cons b p ih =>
        change ev ((a*b) :: scale a p) z = _
        rw [ev, ev, ih, Int.cast_mul]
        ring

private theorem ev_prod (p q : Poly) (z : ℝ) :
        ev (prod p q) z = ev p z * ev q z := by
    induction q with
    | nil => simp [prod, ev]
    | cons a q ih =>
        simp only [prod, ev_add, ev_scale, ev, Int.cast_zero, ih]
        ring

private theorem ev_deriv (p : Poly) (z : ℝ) : HasDerivAt (ev p) (ev (diff p) z) z := by
    induction p with
    | nil => simpa [diff, ev] using hasDerivAt_const z (0 : ℝ)
    | cons a p ih =>
        rw [show ev (a :: p) = fun t => (a : ℝ) + t * ev p t from rfl]
        apply (((hasDerivAt_id' z).mul ih).const_add (a : ℝ)).congr_deriv
        simp [diff, ev, ev_add]

private theorem ev_atInt (p : Poly) (z : ℤ) : ev p z = atInt z p := by
    induction p <;> simp_all [ev, atInt]

private theorem ev_bound (p : Poly) {z : ℝ} (h : |z| ≤ 1) : |ev p z| ≤ size p := by
    induction p with
    | nil => simp [ev, size]
    | cons a p ih =>
        rw [ev, size, Int.cast_add, Int.cast_abs]
        refine (abs_add_le _ _).trans (add_le_add le_rfl ?_)
        rw [abs_mul]
        exact (mul_le_of_le_one_left (abs_nonneg _) h).trans ih

private theorem ev_pos {p : Poly} (hp : 0 ≤ margin p) {z : ℝ} (h : |z| ≤ 1) :
        0 ≤ ev p z := by
    cases p with
    | nil => simp [ev]
    | cons a p =>
        have ha : (size p : ℝ) ≤ a := by exact_mod_cast sub_nonneg.mp hp
        rw [ev]
        have hx := (neg_le_abs (z * ev p z)).trans (by
            rw [abs_mul]
            exact (mul_le_of_le_one_left (abs_nonneg _) h).trans ((ev_bound p h).trans ha) :
                |z * ev p z| ≤ (a : ℝ))
        linarith only [hx]

private theorem ev_modes {n : ℕ} (c : Fin n → ℤ) (z : ℝ) (a b : Poly) (k : ℕ)
        (ha : ev a z = Reference.mode z k) (hb : ev b z = Reference.mode z (k+1)) :
        ev (modes (List.ofFn c) a b) z =
            ∑ j, (c j : ℝ) * Reference.mode z (k + j.val) := by
    induction n generalizing k a b with
    | zero => simp [modes, ev]
    | succ n ih =>
        have h : ev (add (0 :: scale 2 b) (scale (-1) a)) z = Reference.mode z (k+2) := by
            rw [ev_add, ev, ev_scale, ev_scale, ha, hb, Reference.mode]
            push_cast
            ring
        rw [List.ofFn_succ, modes, ev_add, ev_scale, ha, ih _ _ _ (k+1) hb h,
            Fin.sum_univ_succ]
        simp only [Fin.val_zero, Nat.add_zero, Fin.val_succ, Nat.add_right_comm k 1,
            Nat.add_assoc]

private theorem ev_signal (i : Fin 13) (x : ℝ) :
        2 * ev (signal i) (2 * (x - edge i.castSucc) / (edge i.succ - edge i.castSucc) - 1)
            = unitTick * band i x := by
    unfold signal band unitTick
    rw [ev_modes _ _ _ _ 0 (by simp [ev, Reference.mode]) (by simp [ev, Reference.mode])]
    push_cast
    rw [Finset.mul_sum, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [Nat.zero_add]
    ring

private theorem ordered : StrictMono edge := by
    have h : ∀ i : Fin 13, edges i.castSucc < edges i.succ := by decide
    apply Fin.strictMono_iff_lt_succ.mpr
    intro i
    exact div_lt_div_of_pos_right (by exact_mod_cast h i) (by norm_num : (0 : ℝ) < 10^15)

private noncomputable def coord (i : Fin 13) (x : ℝ) :=
    2 * (x - edge i.castSucc) / (edge i.succ - edge i.castSucc) - 1

private noncomputable def cap : ℝ := 0.134835410349775135695915354

private noncomputable def cost (u x : ℝ) := (u - x)^2 / 25 - cap

private theorem tick_eq (i : Fin 13) :
        (width i : ℝ) = (edge i.succ - edge i.castSucc) * unitTick / 2 := by
    unfold width edge unitTick
    push_cast
    ring

private theorem width_pos (i : Fin 13) : 0 < (width i : ℝ) := by
    rw [tick_eq]
    have h := sub_pos.mpr (ordered (Fin.castSucc_lt_succ i))
    unfold unitTick
    positivity

private theorem coord_deriv (i : Fin 13) (x : ℝ) :
        HasDerivAt (coord i) ((unitTick : ℝ) / width i) x := by
    have h := sub_pos.mpr (ordered (Fin.castSucc_lt_succ i))
    apply (((((hasDerivAt_id' x).sub_const (edge i.castSucc)).const_mul 2).div_const
        (edge i.succ - edge i.castSucc)).sub_const 1).congr_deriv
    rw [tick_eq]
    have d : (unitTick : ℝ) ≠ 0 := by norm_num [unitTick]
    field_simp

private theorem coord_pos (i : Fin 13) {x : ℝ} (hx : x ∈ Icc (edge i.castSucc) (edge i.succ)) :
        |coord i x| ≤ 1 := by
    have h := sub_pos.mpr (ordered (Fin.castSucc_lt_succ i))
    rw [coord, abs_le, le_sub_iff_add_le, sub_le_iff_le_add, le_div_iff₀ h, div_le_iff₀ h]
    constructor <;> linarith [hx.1, hx.2]

private theorem ev_x (i : Fin 13) (x : ℝ) :
        ev [mid i, width i] (coord i x) = (unitTick : ℝ) * x := by
    have h := sub_pos.mpr (ordered (Fin.castSucc_lt_succ i))
    have m : (mid i : ℝ) = (edge i.succ + edge i.castSucc) * unitTick / 2 := by
        unfold mid edge unitTick
        push_cast
        ring
    simp only [ev, mul_zero, add_zero, m, tick_eq, coord]
    field_simp
    ring

private noncomputable def rate (i : Fin 13) (p : Poly) (x : ℝ) :=
    (ev (diff p) (coord i x) * ((unitTick : ℝ) / width i) -
        x / 25 * ev p (coord i x)) / weight

private theorem majorant (i : Fin 13) (p : Poly) (hp : 0 ≤ margin (residual i p))
        (x : ℝ) (hx : x ∈ Icc (edge i.castSucc) (edge i.succ)) :
        cost (band i x) x ≤ rate i p x := by
    have h := ev_pos hp (coord_pos i hx)
    have hs : 2 * ev (signal i) (coord i x) = unitTick * band i x := ev_signal i x
    simp only [residual, forcing, ev_add, ev_scale, ev_prod, ev_x, Int.cast_neg, Int.cast_pow,
        Int.cast_mul, Int.cast_ofNat, hs] at h
    rw [show ev [-target] (coord i x) = -(target : ℝ) by simp [ev]] at h
    have w := width_pos i
    have e : (0 : ℝ) < unitTick := by norm_num [unitTick]
    have s : (0 : ℝ) < weight := by norm_num [weight, unitTick]
    apply le_of_mul_le_mul_left _ (show 0 < 25 * (width i : ℝ) * unitTick * weight by positivity)
    refine le_of_sub_nonneg (h.trans_eq ?_)
    unfold rate cost cap weight target unitTick
    push_cast
    field_simp
    ring

private theorem cont_ev (p : Poly) : Continuous (ev p) :=
    continuous_iff_continuousAt.mpr fun z => (ev_deriv p z).continuousAt

private theorem cont_band (i : Fin 13) : Continuous (band i) := by
    unfold band
    apply continuous_finset_sum
    intro j _
    exact continuous_const.mul ((Trial.continuous_mode _).comp (by fun_prop))

private noncomputable def charge (j : Fin 14) :=
    sourcePDF (edge j) * (boundary j / (weight : ℝ))

private theorem piece (i : Fin 13) :
        (∫ x in Ioo (edge i.castSucc) (edge i.succ), cost (band i x) x ∂source)
            ≤ charge i.succ - charge i.castSucc := by
    let p := primitive i
    let F := fun x => sourcePDF x * (ev p (coord i x) / weight)
    let f := fun x => sourcePDF x * rate i p x
    have d (x : ℝ) : HasDerivAt F (f x) x := by
        apply ((sourcePDF_deriv x).mul (((ev_deriv p (coord i x)).comp x
            (coord_deriv i x)).div_const (weight : ℝ))).congr_deriv
        simp only [f, rate, Function.comp_apply]
        ring
    have cc : Continuous (coord i) :=
        continuous_iff_continuousAt.mpr fun x => (coord_deriv i x).continuousAt
    have cf : Continuous f := by
        have hd := cont_ev (diff p)
        have hp := cont_ev p
        unfold f rate
        fun_prop
    have cg : Continuous fun x => sourcePDF x * cost (band i x) x := by
        have := cont_band i
        unfold cost
        fun_prop
    have ab := ordered (Fin.castSucc_lt_succ i)
    rw [source_integral measurableSet_Ioo, Measure.restrict_congr_set Ioo_ae_eq_Ioc,
        ← intervalIntegral.integral_of_le ab.le]
    refine (intervalIntegral.integral_mono_on ab.le (cg.intervalIntegrable _ _)
        (cf.intervalIntegrable _ _) (fun x hx => mul_le_mul_of_nonneg_left
            (majorant i p (checked i).2.2 x hx) (sourcePDF_pos x).le)).trans ?_
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => d x)
        (cf.intervalIntegrable _ _)]
    have hl : coord i (edge i.castSucc) = ((-1 : ℤ) : ℝ) := by simp [coord]
    have hr : coord i (edge i.succ) = ((1 : ℤ) : ℝ) := by
        rw [coord, mul_div_cancel_right₀ _ (sub_ne_zero.mpr ab.ne')]
        norm_num
    have hw : 0 ≤ (weight : ℝ) := by norm_num [weight, unitTick]
    unfold F charge
    rw [hl, hr, ev_atInt, ev_atInt]
    exact sub_le_sub
        (mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right
            (Int.cast_le.mpr (checked i).2.1) hw) (sourcePDF_pos _).le)
        (mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right
            (Int.cast_le.mpr (checked i).1) hw) (sourcePDF_pos _).le)

private theorem edge_first : edge 0 = -49 := by norm_num [edge, edges]
private theorem edge_last : edge (Fin.last 13) = 49 := by
    have e : edges (Fin.last 13) = 49000000000000000 := by decide
    norm_num [edge, e]

private theorem fixed_on (i : Fin 13) {x : ℝ} (hx : x ∈ Ioo (edge i.castSucc) (edge i.succ)) :
        fixed x = band i x := by
    have hl := (ordered.monotone (Fin.zero_le i.castSucc)).trans hx.1.le
    have hr := hx.2.trans_le (ordered.monotone (Fin.le_last i.succ))
    rw [edge_first] at hl
    rw [edge_last] at hr
    rw [fixed, if_neg hl.not_gt, if_neg hr.not_ge, Finset.sum_eq_single i,
        indicator_of_mem (show x ∈ Ico (edge i.castSucc) (edge i.succ) from ⟨hx.1.le, hx.2⟩)]
    · intro j _ hj
      apply indicator_of_notMem
      intro h
      rcases lt_or_gt_of_ne hj with hji | hij
      · exact hx.1.not_ge (h.2.le.trans (ordered.monotone (Fin.succ_le_castSucc_iff.mpr hji)))
      exact hx.2.not_ge ((ordered.monotone (Fin.succ_le_castSucc_iff.mpr hij)).trans h.1)
    simp

private noncomputable def outer : ℝ := 44.850513204929239

private theorem outer_left : band 0 (-49) = -outer := by
    have h := ev_signal 0 (-49)
    have e : edge (Fin.castSucc (0 : Fin 13)) = -49 := edge_first
    have v : atInt (-1) (signal 0) = -44850513204929239 := by decide +kernel
    rw [e, sub_self, mul_zero, zero_div, zero_sub, ← Int.cast_one (R := ℝ),
        ← Int.cast_neg, ev_atInt, v] at h
    norm_num [unitTick] at h
    unfold outer
    linarith

private theorem outer_right : band 12 49 = outer := by
    have h := ev_signal 12 49
    have e : edge (Fin.succ (12 : Fin 13)) = 49 := edge_last
    have b := ordered (Fin.castSucc_lt_succ (12 : Fin 13))
    rw [e] at b
    have v : atInt 1 (signal 12) = 44850513204929239 := by decide +kernel
    rw [e, mul_div_cancel_right₀ _ (sub_ne_zero.mpr b.ne'),
        show (2 : ℝ) - 1 = ((1 : ℤ) : ℝ) by norm_num, ev_atInt, v] at h
    norm_num [unitTick] at h
    unfold outer
    linarith

private theorem cost_int (a : ℝ) : Integrable (cost a) source := by
    have h : MemLp id 2 source := memLp_id_gaussianReal' _ (by norm_num)
    exact (((memLp_const a).sub h).integrable_sq.div_const 25).sub (integrable_const _)

/-- The ninth convergent of the Mills ratio at 49/5 suffices. -/
private theorem tail_bound :
        (∫ x in Ioi 49, cost outer x ∂source) ≤ sourcePDF 49 * (boundary 0 / (weight : ℝ)) := by
    obtain ⟨d,n⟩ := cf_aux (N := [384,0,975,0,345,0,35,0,1])
        (D := [0,945,0,1260,0,378,0,36,0,1]) (R := [0,561,0,285,0,33,0,1])
        (show (0 : ℝ) < 49/5 by norm_num) (by norm_num) (by norm_num) (by norm_num)
        (by norm_num [pe]) (by intro x; simp only [pe]; ring)
    have b := Q_le_ratio (c := 362880) (by norm_num) d n
        (by intro x; simp only [pd, padd, pe]; ring) (by norm_num)
    have e := Frozen.continuation (u := outer) (v := -cap) _ (cost_int outer)
        (fun x => by simp [cost, sub_eq_add_neg]) 49
    rw [e, Cal.tailPrice, survival_eq, sourcePDF, source_pdf, ← div_eq_inv_mul]
    norm_num [pe] at b
    norm_num [outer, cap, boundary, weight, unitTick]
    linarith only [b, phi_pos (49 / 5)]

private noncomputable def excessCost (x : ℝ) := cost (fixed x) x

private theorem through_edge (j : Fin 14) :
        IntegrableOn excessCost (Iic (edge j)) source ∧
        (∫ x in Iic (edge j), excessCost x ∂source) ≤ charge j := by
    haveI : NoAtoms source := noAtoms_gaussianReal (by norm_num)
    induction j using Fin.induction with
    | zero =>
        have eq : EqOn (cost (-outer)) excessCost (Iio (-49)) := by
            intro x hx
            rw [excessCost, fixed, if_pos (mem_Iio.mp hx), outer_left]
        unfold charge
        rw [edge_first]
        constructor
        · unfold IntegrableOn
          rw [Measure.restrict_congr_set Iio_ae_eq_Iic.symm]
          exact (cost_int (-outer)).integrableOn.congr_fun eq measurableSet_Iio
        rw [setIntegral_congr_set Iio_ae_eq_Iic.symm,
            setIntegral_congr_fun measurableSet_Iio eq.symm,
            setIntegral_congr_set Iio_ae_eq_Iic, source_integral measurableSet_Iic,
            ← integral_comp_neg_Ioi, Cal.pdf_flip]
        refine le_trans (le_of_eq ?_) tail_bound
        rw [source_integral measurableSet_Ioi]
        apply integral_congr_ae
        filter_upwards with x
        rw [Cal.pdf_flip]
        unfold cost
        ring
    | succ i ih =>
        have eq : EqOn (fun x => cost (band i x) x) excessCost
                (Ioo (edge i.castSucc) (edge i.succ)) := by
            intro x hx
            rw [excessCost, fixed_on i hx]
        have c : Continuous fun x => cost (band i x) x := by
            have := cont_band i
            unfold cost
            fun_prop
        have k : IntegrableOn excessCost (Ioc (edge i.castSucc) (edge i.succ)) source := by
            unfold IntegrableOn
            rw [Measure.restrict_congr_set Ioo_ae_eq_Ioc.symm]
            exact (c.integrableOn_Icc.mono_set Ioo_subset_Icc_self).congr_fun eq measurableSet_Ioo
        rw [← Iic_union_Ioc_eq_Iic (ordered (Fin.castSucc_lt_succ i)).le]
        refine ⟨ih.1.union k, ?_⟩
        rw [setIntegral_union ((Iic_disjoint_Ioi le_rfl).mono_right Ioc_subset_Ioi_self)
            measurableSet_Ioc ih.1 k, setIntegral_congr_set Ioo_ae_eq_Ioc.symm,
            setIntegral_congr_fun measurableSet_Ioo eq.symm]
        exact (add_le_add ih.2 (piece i)).trans_eq (by abel)

private theorem total : Integrable excessCost source ∧ (∫ x, excessCost x ∂source) ≤ 0 := by
    obtain ⟨k,h⟩ := through_edge (Fin.last 13)
    have e : boundary (Fin.last 13) = -boundary 0 := by decide +kernel
    unfold charge at h
    rw [edge_last, e, Int.cast_neg, neg_div, mul_neg] at h
    rw [edge_last] at k
    have eq : EqOn (cost outer) excessCost (Ioi 49) := by
        intro x hx
        have u := mem_Ioi.mp hx
        rw [excessCost, fixed, if_neg (by linarith : ¬ x < -49), if_pos u.le, outer_right]
    have a := (cost_int outer).integrableOn.congr_fun eq measurableSet_Ioi
    have b := k.union a
    rw [Iic_union_Ioi, integrableOn_univ] at b
    refine ⟨b, ?_⟩
    rw [← integral_add_compl measurableSet_Iic b (s := Iic 49), compl_Iic,
        setIntegral_congr_fun measurableSet_Ioi eq.symm]
    exact (add_le_add h tail_bound).trans_eq (neg_add_cancel _)

end Movement

open Movement in
/-- The 13-band movement bound for CenterCells.trial.quadratic. -/
theorem trial_quadratic :
        (∫⁻ x, ENNReal.ofReal ((fixed x - x)^2) ∂source) ≤
            ENNReal.ofReal (25 * 0.134835410349775135695915354) := by
    obtain ⟨k,h⟩ := total
    have eq : (fun x => (fixed x - x)^2) = fun x => 25 * (excessCost x + cap) := by
        funext x
        unfold excessCost Movement.cost
        ring
    have i := k.add (integrable_const cap)
    have b : Integrable (fun x => (fixed x - x)^2) source := by
        rw [eq]
        exact i.const_mul 25
    rw [← ofReal_integral_eq_lintegral_ofReal b (.of_forall fun x => sq_nonneg _)]
    apply ENNReal.ofReal_le_ofReal
    rw [eq, integral_const_mul, integral_add k (integrable_const cap)]
    simpa [cap] using mul_le_mul_of_nonneg_left
        (add_le_add_left h cap) (by norm_num : (0 : ℝ) ≤ 25)

end Witsenhausen.Anchor.Discharge
