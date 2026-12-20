import AnchorCalSensitivity

/-! Turn scalar bounds along a straight probability segment into
covariance estimates for arbitrary bounded rank displacements. The argument
applies the mean value theorem to a scalar pairing with the displacement. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

def center (u : ℝ → ℝ) (s : ℝ) := u s-avg u

variable {u v : ℝ → ℝ}

theorem Small.centered (h : Small u) : Small (center u) := h.sub (small_const _)

theorem centered_cross (h : Small u) (k : Small v) :
        cross (center u) v = cross u v - avg u * avg v := cross_shift h k _

theorem centered_bound (h : Small u) (k : Small v) :
        |cross (center u) v| ≤ sd u * sd v := by
    rw [centered_cross h k]
    exact cross_error h k

theorem centered_sq (h : Small u) : cross (center u) u = variance u := by
    rw [centered_cross h h,cross,variance,pow_two]
    simp_rw [pow_two]

theorem sd_nn (u : ℝ → ℝ) : 0 ≤ sd u := Real.sqrt_nonneg _

theorem cross_ae (u : ℝ → ℝ)
        {w : ℝ → ℝ} (e : ∀ t ∈ Ioo (0:ℝ) 1, v t = w t) : cross u v = cross u w :=
    integral_congr_ae (uniform_ae.mono fun t ht => congrArg (u t * ·) (e t ht))

def Segment (a b c e t x y : ℝ) :=
    t ∈ Icc (0:ℝ) 1 ∧ F x = line (F a) (F c) t ∧ F y = line (F b) (F e) t

def SpeedTest (a b c e A B : ℝ) : Prop :=
    ∀ t x y, Segment a b c e t x y → x < y →
        mass c e * Real.sqrt (testVariance true x y) ≤ A*mass x y ∧
        mass c e * Real.sqrt (testVariance false x y) ≤ B*mass x y

namespace Path

variable (P : Path)

def move := Q P.c P.e-Q P.a P.b

theorem small_move : Small P.move := (Q_arc P.after).small.sub (Q_arc P.before).small

theorem pairing (h : Small u) :
        cross u (P.X 1) - cross u (P.X 0) = cross u P.move := by
    rw [cross_ae u (fun _ => P.finish),cross_ae u (fun _ => P.start)]
    exact (cross_sub h (Q_arc P.after).small (Q_arc P.before).small).symm

theorem pairing_rate {t : ℝ} (p : t ∈ Icc (0:ℝ) 1) (h : Small u) :
        let x := P.X t 0
        let y := P.X t 1
        cross u (P.rate t) =
        dq P.a P.c/mass x y * cross u (sensitivity true x y) +
        dq P.b P.e/mass x y * cross u (sensitivity false x y) := by
    intro x y
    have j : x < y := P.increasing p
    rw [← cross_scale,← cross_scale,← cross_add h
        ((small_const _).mul (small_cont (sens_cont j true)))
        ((small_const _).mul (small_cont (sens_cont j false)))]
    apply cross_ae
    intro s q
    have e : 0 < mass x y := source_Ioo j
    have o : P.X t s = Q x y s := P.equal_rank p (Ioo_subset_Icc_self q)
    rw [rate,o,sensitivity,sensitivity,speed,slope,line,if_pos rfl,if_neg (by decide)]
    have := sourcePDF_pos (Q x y s)
    field_simp

theorem mean_value (h : Small u) : ∃ t ∈ Ioo (0:ℝ) 1, cross u P.move = cross u (P.rate t) := by
    obtain ⟨t,ht,e⟩ := exists_hasDerivAt_eq_slope _ (fun t => cross u (P.rate t))
        zero_lt_one (P.cross_cont h).continuousOn (fun _ => P.cross_rate h)
    rw [P.pairing h,sub_zero,div_one] at e
    exact ⟨t,ht,e.symm⟩

theorem component (h : Small u) {x y B m : ℝ} (j : x < y) (p : 0 < m) (i : Bool) (d : ℝ)
        (w : m*Real.sqrt (testVariance i x y) ≤ B*mass x y) :
        m * |d/mass x y * cross (center u) (sensitivity i x y)| ≤ sd u * (B*|d|) := by
    have z : 0 < mass x y := source_Ioo j
    have l := centered_bound h (small_cont (sens_cont j i))
    have a : m * sd (sensitivity i x y) ≤ B*mass x y :=
        (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt (variance_bound j i)) p.le).trans w
    rw [abs_mul,abs_div,abs_of_pos z,← mul_assoc,← mul_div_assoc,div_mul_eq_mul_div,
        div_le_iff₀ z]
    linarith only [mul_le_mul_of_nonneg_left l (mul_nonneg p.le (abs_nonneg d)),
        mul_le_mul_of_nonneg_left a (mul_nonneg (sd_nn u) (abs_nonneg d))]

theorem segment_bound {A B : ℝ} (k : SpeedTest P.a P.b P.c P.e A B)
        (h : Small u) :
        mass P.c P.e * |cross (center u) P.move| ≤
            sd u * (A*|dq P.a P.c| + B*|dq P.b P.e|) := by
    obtain ⟨t,p,e⟩ := P.mean_value h.centered
    have r := Ioo_subset_Icc_self p
    have j := P.increasing r
    obtain ⟨z,w⟩ := k _ _ _ ⟨r,P.endpoints r⟩ j
    have m : 0 < mass P.c P.e := source_Ioo P.after
    rw [e,P.pairing_rate r h.centered]
    refine (mul_le_mul_of_nonneg_left (abs_add_le _ _) m.le).trans ?_
    rw [mul_add,mul_add]
    exact add_le_add (component h j m _ _ z) (component h j m _ _ w)

end Path

end Cal

end

end Witsenhausen.Anchor
