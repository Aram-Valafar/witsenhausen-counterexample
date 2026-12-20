import AnchorFifth
import AnchorCalChecks
import Discharge.Linear
import AnchorBinaryZone
import Discharge.SideSound

/-! Early-board mean, middle payment, strip binary tests and fifth exit.

For the outer row of the early board, the primitive is a polynomial in the
normalized spatial coordinate, affine in the scaled phase. Multiplying by
the Gaussian density gives a derivative with zero integral on the band. -/

open MeasureTheory Set

namespace Witsenhausen.Anchor.Discharge

open Cal Shape

namespace FamilyMean

private abbrev Poly := List ℤ
private abbrev Surface := List Poly

private def add : Poly → Poly → Poly
    | [], q => q
    | p, [] => p
    | a :: p, b :: q => (a + b) :: add p q

private def scale (a : ℤ) (p : Poly) := p.map (a * ·)

private def prod (p : Poly) : Poly → Poly
    | [] => []
    | b :: q => add (scale b p) (0 :: prod p q)

private def size : Poly → ℤ
    | [] => 0
    | a :: p => |a| + size p

private def plus : Surface → Surface → Surface
    | [], q => q
    | p, [] => p
    | a :: p, b :: q => add a b :: plus p q

private def times (a : Poly) (p : Surface) := p.map (prod a)

private def diff : Surface → Surface
    | [] => []
    | _ :: p => plus p ([] :: diff p)

private def atInt (u : ℤ) : Surface → Poly
    | [] => []
    | a :: p => add a (scale u (atInt u p))

private def bounds : Surface → ℤ × ℤ
    | [] => (0, 0)
    | a :: p => (|a.headD 0| + (bounds p).1, size a.tail + (bounds p).2)

private def nextMode (a b : Poly) := add (0 :: scale 2 b) (scale (-1) a)

private def modes : Poly → Poly → Poly → Poly
    | [], _, _ => []
    | c :: cs, a, b => add (scale c a) (modes cs b (nextMode a b))

private def expand : Surface → Poly → Poly → Surface
    | [], _, _ => []
    | c :: cs, a, b => plus (a.map (scale · c)) (expand cs b (nextMode a b))

private def phase (c : Fin 10 → ℤ) := modes (List.ofFn c) [1] [0, 1]

private def signal := expand (List.ofFn fun j => phase (Nine.curves 4 j)) [1] [0, 1]

private def unit := (10 : ℤ)^14
private def last := (3162500000000000 : ℤ)
private def width := add [last] (scale (-1) (phase (Nine.edges 3)))

/-- Coefficients in increasing spatial degree, in units of 10⁻¹⁴.
Fit the constant and linear phase terms of the differential equation,
imposing the two endpoint zeros exactly. -/
private def primitive : Surface :=
    [[-2592544695910, 19819290032], [-2144351622840, 24904603615],
     [744647615010, 26089159715], [722053381139, 33377997782],
     [853362688363, 13861519441], [790111856721, -6989210333],
     [626892992319, -21714785110], [435312714845, -26320661421],
     [269931699395, -23321954876], [151660790114, -17050017750],
     [78098805077, -10818685070], [37201117112, -6127110066],
     [16514851390, -3153422603], [6875755862, -1493684434],
     [2698930922, -657279523], [1003354286, -270413977],
     [354655590, -103842006], [119600278, -31503416], [38595304], [11950034],
     [3558497], [1021295], [283046], [75881], [19710], [4967], [1216],
     [290], [67], [15], [4], [1]]

/-- For width w, x = b + w(u-1)/2. The weighted derivative in the u
coordinate is P' - wxP/50. Clear denominators with 100 * unit³. -/
private def residual :=
    let sq := prod width width
    let centered := plus signal [[-2782573513000000]]
    plus (times [100 * unit^2] (plus centered (times [-1] (diff primitive))))
        (plus (times (add (scale (2 * last) width) (scale (-1) sq)) primitive)
            ([] :: times sq primitive))

set_option maxHeartbeats 4000000 in
private theorem checked :
        size (atInt (-1) primitive) = 0 ∧ size (atInt 1 primitive) = 0 ∧
        size (phase (Nine.edges 3)) ≤ 25 * unit ∧
        phase (Nine.edges 4) = [last, 0, 0, 0, 0, 0, 0, 0, 0, 0] ∧
        (bounds residual).1 ≤ 10^36 ∧ (bounds residual).2 ≤ 223125 * 10^38 := by
    decide +kernel

noncomputable section

private def ev : Poly → ℝ → ℝ
    | [], _ => 0
    | a :: p, z => a + z * ev p z

private def val (p : Surface) (z u : ℝ) : ℝ :=
    match p with
    | [] => 0
    | a :: q => ev a z + u * val q z u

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

private theorem ev_bound (p : Poly) {z : ℝ} (h : |z| ≤ 1) : |ev p z| ≤ size p := by
    induction p with
    | nil => simp [ev, size]
    | cons a p ih =>
        rw [ev, size, Int.cast_add, Int.cast_abs]
        refine (abs_add_le _ _).trans (add_le_add le_rfl ?_)
        rw [abs_mul]
        exact (mul_le_of_le_one_left (abs_nonneg _) h).trans ih

private theorem val_plus (p q : Surface) (z u : ℝ) :
        val (plus p q) z u = val p z u + val q z u := by
    induction p generalizing q with
    | nil => simp [plus, val]
    | cons a p ih =>
        cases q with
        | nil => simp [plus, val]
        | cons b q => simp only [plus, val, ih, ev_add]; ring

private theorem val_times (a : Poly) (p : Surface) (z u : ℝ) :
        val (times a p) z u = ev a z * val p z u := by
    induction p with
    | nil => simp [times, val]
    | cons b p ih =>
        change val (prod a b :: times a p) z u = _
        rw [val, val, ih, ev_prod]
        ring

private theorem val_deriv (p : Surface) (z u : ℝ) :
        HasDerivAt (val p z) (val (diff p) z u) u := by
    induction p with
    | nil => simpa [diff, val] using hasDerivAt_const u (0 : ℝ)
    | cons a p ih =>
        rw [show val (a :: p) z = fun t => ev a z + t * val p z t from rfl]
        apply (((hasDerivAt_id' u).mul ih).const_add (ev a z)).congr_deriv
        simp [diff, val, val_plus, ev]

private theorem val_atInt (p : Surface) (z : ℝ) (u : ℤ) :
        val p z u = ev (atInt u p) z := by
    induction p <;> simp_all [val, atInt, ev_add, ev_scale, ev]

private theorem val_bound (p : Surface) {z u : ℝ} (hz : |z| ≤ 1) (hu : |u| ≤ 1) :
        |val p z u| ≤ (bounds p).1 + |z| * (bounds p).2 := by
    induction p with
    | nil => simp [val, bounds]
    | cons a p ih =>
        have ha : |ev a z| ≤ (↑|a.headD 0| : ℝ) + |z| * size a.tail := by
            cases a with
            | nil => simp [ev, size]
            | cons b q =>
                rw [ev, Int.cast_abs]
                refine (abs_add_le _ _).trans (add_le_add le_rfl ?_)
                rw [abs_mul]
                exact mul_le_mul_of_nonneg_left (ev_bound q hz) (abs_nonneg _)
        rw [val, bounds, Int.cast_add, Int.cast_add]
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul]
        refine (add_le_add ha ((mul_le_of_le_one_left (abs_nonneg _) hu).trans ih)).trans ?_
        exact le_of_eq (by ring)

private theorem advance {a b : Poly} {u : ℝ} {k : ℕ}
        (ha : ev a u = Reference.mode u k) (hb : ev b u = Reference.mode u (k+1)) :
        ev (nextMode a b) u = Reference.mode u (k+2) := by
    rw [nextMode, ev_add, ev, ev_scale, ev_scale, ha, hb, Reference.mode]
    push_cast
    ring

private theorem ev_modes {n : ℕ} (c : Fin n → ℤ) (z : ℝ) (a b : Poly) (k : ℕ)
        (ha : ev a z = Reference.mode z k) (hb : ev b z = Reference.mode z (k+1)) :
        ev (modes (List.ofFn c) a b) z =
            ∑ j, (c j : ℝ) * Reference.mode z (k + j.val) := by
    induction n generalizing k a b with
    | zero => simp [modes, ev]
    | succ n ih =>
        rw [List.ofFn_succ, modes, ev_add, ev_scale, ha, ih _ _ _ (k+1) hb (advance ha hb),
            Fin.sum_univ_succ]
        simp only [Fin.val_zero, Nat.add_zero, Fin.val_succ, Nat.add_right_comm k 1,
            Nat.add_assoc]

private theorem ev_phase (c : Fin 10 → ℤ) (z : ℝ) :
        ev (phase c) z = (unit : ℝ) * Nine.eval c z := by
    unfold phase Nine.eval unit
    rw [ev_modes _ _ _ _ 0 (by simp [ev, Reference.mode]) (by simp [ev, Reference.mode])]
    simp only [Nat.zero_add, Int.cast_pow, Int.cast_ofNat]
    ring

private theorem val_row (a c : Poly) (z u : ℝ) :
        val (a.map (scale · c)) z u = ev c z * ev a u := by
    induction a with
    | nil => simp [val, ev]
    | cons b a ih =>
        rw [List.map_cons, val, ev_scale, ih, ev]
        ring

private theorem val_expand {n : ℕ} (c : Fin n → Poly) (z u : ℝ) (a b : Poly) (k : ℕ)
        (ha : ev a u = Reference.mode u k) (hb : ev b u = Reference.mode u (k+1)) :
        val (expand (List.ofFn c) a b) z u =
            ∑ j, ev (c j) z * Reference.mode u (k + j.val) := by
    induction n generalizing k a b with
    | zero => simp [expand, val]
    | succ n ih =>
        rw [List.ofFn_succ, expand, val_plus, val_row, ha, ih _ _ _ (k+1) hb (advance ha hb),
            Fin.sum_univ_succ]
        simp only [Fin.val_zero, Nat.add_zero, Fin.val_succ, Nat.add_right_comm k 1,
            Nat.add_assoc]

private def profile (z u : ℝ) :=
    ∑ j, Nine.eval (Nine.curves 4 j) z * Reference.mode u j

private def half (z : ℝ) := (31.625 - Nine.eval (Nine.edges 3) z) / 2

private def rate (z u : ℝ) :=
    (val (diff primitive) z u -
        half z * (31.625 + half z * (u-1)) / 25 * val primitive z u) / (unit : ℝ)

private theorem val_signal (z u : ℝ) : val signal z u = (unit : ℝ) * profile z u := by
    unfold signal profile
    rw [val_expand _ _ _ _ _ 0 (by simp [ev, Reference.mode]) (by simp [ev, Reference.mode])]
    simp only [ev_phase, Nat.zero_add, Finset.mul_sum, mul_assoc]

private theorem val_residual (z u : ℝ) :
        val residual z u = 10^44 * (profile z u - 27.82573513 - rate z u) := by
    have w : ev width z = (unit : ℝ) * (2 * half z) := by
        rw [width, ev_add, ev_scale, ev_phase, ev, ev]
        norm_num [half, last, unit]
        ring
    simp only [residual, val_plus, val_times, val_signal, ev_add, ev_scale, ev_prod,
        w, val, ev, rate, unit, last]
    push_cast
    ring

private theorem error_bound {z u : ℝ} (hz : |z| ≤ 1) (hu : |u| ≤ 1) :
        |profile z u - 27.82573513 - rate z u| ≤ 1e-8 + 0.223125 * |z| := by
    have hc : ((bounds residual).1 : ℝ) ≤ 10^36 := by exact_mod_cast checked.2.2.2.2.1
    have ht : ((bounds residual).2 : ℝ) ≤ 223125 * 10^38 := by
        exact_mod_cast checked.2.2.2.2.2
    have h := (val_bound residual hz hu).trans
        (add_le_add hc (mul_le_mul_of_nonneg_left ht (abs_nonneg _)))
    rw [val_residual, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 10^44)] at h
    linarith only [h]

private theorem band {z : ℝ} (hz : |z| ≤ 1) :
        0 < half z ∧ Nine.eval (Nine.edges 4) z = 31.625 := by
    have h := (ev_bound (phase (Nine.edges 3)) hz).trans (Int.cast_le.mpr checked.2.2.1)
    have k := ev_phase (Nine.edges 4) z
    rw [ev_phase] at h
    have i := (le_abs_self _).trans h
    norm_num [unit] at i
    constructor
    · unfold half
      linarith only [i]
    · rw [checked.2.2.2.1] at k
      norm_num [ev, last, unit] at k
      linarith

private theorem val_cont (p : Surface) (z : ℝ) : Continuous (val p z) :=
    continuous_iff_continuousAt.mpr fun u => (val_deriv p z u).continuousAt

private theorem rate_cont (z : ℝ) : Continuous (rate z) := by
    have h := val_cont primitive z
    have k := val_cont (diff primitive) z
    unfold rate
    fun_prop

private theorem vanishes {z u : ℝ} (hz : |z| ≤ 1) (hu : u = -1 ∨ u = 1) :
        val primitive z u = 0 := by
    have h (i : ℤ) (hi : size (atInt i primitive) = 0) :
            val primitive z i = 0 := by
        rw [val_atInt]
        have t := ev_bound (atInt i primitive) hz
        rw [hi, Int.cast_zero] at t
        exact abs_nonpos_iff.mp t
    rcases hu with rfl | rfl
    · simpa using h (-1) checked.1
    · simpa using h 1 checked.2.1

private def coord (z s x : ℝ) := (s*x - 31.625) / half z + 1

private theorem coord_cont (z s : ℝ) : Continuous (coord z s) := by
    unfold coord
    fun_prop

/-- Apply the primitive in probability coordinates, with s giving orientation. -/
private theorem zero_avg {a b z s : ℝ} (hz : |z| ≤ 1) (hs : s = 1 ∨ s = -1)
        (hab : a < b) (ha : coord z s a = -1 ∨ coord z s a = 1)
        (hb : coord z s b = -1 ∨ coord z s b = 1) :
        avg (fun t => rate z (coord z s (Shape.Q a b t))) = 0 := by
    let F := fun x => s * half z / (unit : ℝ) * sourcePDF x * val primitive z (coord z s x)
    let f := fun x => sourcePDF x * rate z (coord z s x)
    have hp := (band hz).1
    have d (x : ℝ) : HasDerivAt F (f x) x := by
        have du : HasDerivAt (coord z s) (s / half z) x := by
            have dx := ((hasDerivAt_id' x).const_mul s).sub_const 31.625
            simpa only [mul_one] using (dx.div_const (half z)).add_const 1
        apply (((sourcePDF_deriv x).const_mul (s * half z / (unit : ℝ))).mul
            ((val_deriv primitive z _).comp x du)).congr_deriv
        dsimp only [Function.comp_apply, f, rate]
        have eq : 31.625 + half z * (coord z s x - 1) = s*x := by
            rw [coord, add_sub_cancel_right, mul_div_cancel₀ _ hp.ne']
            ring
        rw [eq]
        rcases hs with rfl | rfl <;> field_simp <;> ring
    have cf : Continuous f := sourcePDF_cont.mul ((rate_cont z).comp (coord_cont z s))
    have h := ((Q_smooth hab).comp cf d).primitive
    have scale_eq (t : ℝ) : f (Shape.Q a b t) * speed a b t =
            mass a b * rate z (coord z s (Shape.Q a b t)) := by
        have := (sourcePDF_pos (Shape.Q a b t)).ne'
        unfold f speed
        field_simp
    simp only [scale_eq, avg_scale, Q_one hab, Cal.Q_zero hab, F, vanishes hz ha,
        vanishes hz hb, mul_zero, sub_zero] at h
    exact (mul_eq_zero.mp h).resolve_left (Anchor.source_Ioo hab).ne'

private theorem profile_avg {a b z s : ℝ} (hz : |z| ≤ 1)
        (ends : (s = 1 ∧ a = Nine.eval (Nine.edges 3) z ∧ b = 31.625) ∨
            (s = -1 ∧ a = -31.625 ∧ b = -Nine.eval (Nine.edges 3) z)) :
        |avg (fun t => profile z (coord z s (Shape.Q a b t))) - 27.82573513| ≤
            1e-8 + 0.223125 * |z| := by
    have hp := (band hz).1
    have he : Nine.eval (Nine.edges 3) z = 31.625 - 2 * half z := by unfold half; ring
    have hab : a < b := by
        rcases ends with ⟨_, rfl, rfl⟩ | ⟨_, rfl, rfl⟩ <;> linarith only [he, hp]
    have hl : coord z 1 (Nine.eval (Nine.edges 3) z) = -1 := by
        rw [coord, one_mul, he]
        field_simp
        ring
    have hr : coord z 1 31.625 = 1 := by simp [coord]
    have flip (x : ℝ) : coord z (-1) (-x) = coord z 1 x := by simp [coord]
    have h : avg (fun t => rate z (coord z s (Shape.Q a b t))) = 0 := by
        rcases ends with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
        · exact zero_avg hz (.inl rfl) hab (.inl hl) (.inr hr)
        · exact zero_avg hz (.inr rfl) hab (.inr ((flip _).trans hr)) (.inl ((flip _).trans hl))
    let g := fun t => coord z s (Shape.Q a b t)
    have hg : Continuous g := (coord_cont z s).comp (Q_cont hab)
    have hrange (t : ℝ) : |g t| ≤ 1 := by
        obtain ⟨l, r⟩ := Q_in hab t
        have hq : s * Shape.Q a b t ∈ Icc (31.625 - 2 * half z) 31.625 := by
            rcases ends with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
                constructor <;> linarith only [l, r, he]
        rw [abs_le]
        unfold g coord
        constructor
        · rw [← sub_le_iff_le_add, le_div_iff₀ hp]
          linarith only [hq.1]
        · rw [← le_sub_iff_add_le, div_le_iff₀ hp]
          linarith only [hq.2]
    have p : Continuous (profile z) := by
        unfold profile
        exact continuous_finset_sum _ fun j _ =>
            continuous_const.mul (mode_smooth j).continuous
    have sp : Cal.Small (fun t => profile z (g t)) := small_cont (p.comp hg)
    have sr : Cal.Small (fun t => rate z (g t)) := small_cont ((rate_cont z).comp hg)
    have sc := small_const 27.82573513
    have hbound := norm_integral_le_of_norm_le_const
        (μ := uniform) (f := fun t => profile z (g t) - 27.82573513 - rate z (g t))
        (C := 1e-8 + 0.223125 * |z|) (Filter.Eventually.of_forall fun t => by
            rw [Real.norm_eq_abs]
            exact error_bound hz (hrange t))
    simp only [Real.norm_eq_abs, measureReal_univ_eq_one, mul_one] at hbound
    change |avg (fun t => profile z (g t) - 27.82573513 - rate z (g t))| ≤ _ at hbound
    rw [avg_sub (sp.sub sc) sr, avg_sub sp sc, avg_const, h, sub_zero] at hbound
    exact hbound

private theorem from_right {z : ℝ} (hz : |z| ≤ 1) (x : ℝ) :
        2 * (x - Nine.eval (Nine.edges 3) z) /
            (31.625 - Nine.eval (Nine.edges 3) z) - 1 = coord z 1 x := by
    have hp := (band hz).1
    unfold half at hp
    have hw : 0 < 31.625 - Nine.eval (Nine.edges 3) z := by linarith
    unfold coord half
    field_simp
    ring

private theorem from_left {z : ℝ} (hz : |z| ≤ 1) (x : ℝ) :
        -(2 * (x - -31.625) / (-Nine.eval (Nine.edges 3) z - -31.625) - 1) =
            coord z (-1) x := by
    have hp := (band hz).1
    unfold half at hp
    have hw : 0 < 31.625 - Nine.eval (Nine.edges 3) z := by linarith
    rw [neg_sub_neg]
    unfold coord half
    field_simp
    ring

private theorem right_signal (θ : ℝ) (hz : |16 * outward θ false / 3| ≤ 1) :
        let z := 16 * outward θ false / 3
        ((Nine.atPhase θ).row false 4).signal =
            fun t => profile z (coord z 1 (Shape.Q (Nine.eval (Nine.edges 3) z) 31.625 t)) := by
    intro z
    ext t
    change profile z (2 * (Shape.Q (Nine.eval (Nine.edges 3) z) (Nine.eval (Nine.edges 4) z) t -
        Nine.eval (Nine.edges 3) z) / (Nine.eval (Nine.edges 4) z -
        Nine.eval (Nine.edges 3) z) - 1) = _
    rw [(band hz).2, from_right hz]

private theorem left_signal (θ : ℝ) (hz : |16 * outward θ true / 3| ≤ 1) :
        let z := 16 * outward θ true / 3
        ((Nine.atPhase θ).left 4).signal = fun t =>
            -profile z (coord z (-1) (Shape.Q (-31.625) (-Nine.eval (Nine.edges 3) z) t)) := by
    intro z
    ext t
    change -profile z (-(2 * (Shape.Q (-Nine.eval (Nine.edges 4) z)
        (-Nine.eval (Nine.edges 3) z) t - -Nine.eval (Nine.edges 4) z) /
        (-Nine.eval (Nine.edges 3) z -
        -Nine.eval (Nine.edges 4) z) - 1)) = _
    rw [(band hz).2, from_left hz]

end

end FamilyMean

open FamilyMean in
theorem family_mean (e : Extended) (h : |midpoint e.toFirst| < 3/16) (l : Bool) :
        |(early e).target l - 27.82573513| ≤ 1e-8 + 1.19 * |midpoint e.toFirst| := by
    let θ := midpoint e.toFirst
    have he : |16 * outward θ l / 3| = 16 * |θ| / 3 := by
        rw [abs_div, abs_mul, abs_outward]
        norm_num
    have hz : |16 * outward θ l / 3| ≤ 1 := by rw [he]; unfold θ; linarith
    have hr : 1e-8 + 0.223125 * |16 * outward θ l / 3| = 1e-8 + 1.19 * |θ| := by
        rw [he]
        ring
    rw [← hr]
    cases l
    · change |avg ((Nine.atPhase θ).row false 4).signal - 27.82573513| ≤ _
      rw [right_signal θ hz]
      exact profile_avg hz (.inl ⟨rfl, rfl, rfl⟩)
    · change |-avg ((Nine.atPhase θ).left 4).signal - 27.82573513| ≤ _
      rw [left_signal θ hz, avg, integral_neg, neg_neg]
      exact profile_avg hz (.inr ⟨rfl, rfl, rfl⟩)

namespace StrictSide

open Real Cloud SideCheck Fix

/-! The side checker for a zero loss must keep the positive credit. On a
box we choose the minimum distance using the likelihood inequality, then
check a net credit of at least 0.001 times the crossing density before
the far tail. The tail consumes at most half of this credit. -/

private structure Params where
    gap : ℤ
    variance : ℤ
    offset : ℤ
    cut : ℤ
    start : ℤ

private def cornerD (p : Params) (t₀ x₁ : ℤ) :=
    max p.gap (2*t₀ - p.offset - x₁)

private def side (p : Params) (t₀ x₁ : ℤ) : Side :=
    let d := cornerD p t₀ x₁
    ⟨p.gap, p.gap, d, d, p.variance, p.variance, p.cut, p.cut, 0, 2*one, 6*one⟩

private def verify (p : Params) : ℤ → ℤ → ℤ → ℤ → Cert → Bool
    | t₀, t₁, x₀, x₁, .box gs ds =>
        let S := side p t₀ x₁
        let B := Box.mk' S t₀ t₁ x₀ x₁
        match gainChain S B p.start gs, debitChain S B 0 ds, gainVal S B S.SG with
        | some g, some d, some v => decide (0 ≤ t₀ ∧ 0 ≤ v ∧ 1099511628 + 12*p.start ≤ g+d)
        | _, _, _ => false
    | t₀, t₁, x₀, x₁, .splitT m l r =>
        verify p t₀ m x₀ x₁ l && verify p m t₁ x₀ x₁ r
    | t₀, t₁, x₀, x₁, .splitX m l r =>
        verify p t₀ t₁ x₀ m l && verify p t₀ t₁ m x₁ r

private theorem tail_small {t G : ℝ} (h : t^2/2 + 15 ≤ 6*G) :
        exp (-(6*G)) ≤ 0.000005 * phi t := by
    rw [phi_exp]
    have e : exp (-15) ≤ 0.000001 := by exp_bound
    have c : exp (-15) ≤ 0.000005 * phi 0 := by linarith only [e, phi_zero_gt]
    rw [← mul_assoc]
    refine le_trans ?_ (mul_le_mul_of_nonneg_right c (exp_pos _).le)
    rw [← exp_add]
    exact exp_le_exp.mpr (by linarith)

private noncomputable def floorScore (t skip : ℝ) (f : ℝ → ℝ) (z : ℝ) :=
    if z ∈ Ico t (t+skip) then -12 else f z

private theorem no_skip (t : ℝ) (f : ℝ → ℝ) : floorScore t 0 f = f := by
    ext z
    simp [floorScore]

private theorem unchanged {f : ℝ → ℝ} {A : Set ℝ} {r t s : ℝ} (net : Net f A r)
        (meas : MeasurableSet A)
        (away : ∀ z ∈ A, z ∉ Ico t (t+s)) : Net (floorScore t s f) A r := by
    obtain ⟨P,N,hp,hn,h,hP,hN⟩ := net
    have eq : floorScore t s f =ᵐ[noise.restrict A] f := by
        filter_upwards [ae_restrict_mem meas] with z hz
        exact if_neg (away z hz)
    refine ⟨P,N,hp,hn,h,?_,?_⟩
    · exact hP.trans_eq (lintegral_congr_ae (eq.symm.mono fun _ e => by simp only [e]))
    · exact (lintegral_congr_ae (eq.mono fun _ e => by simp only [e])).trans_le hN

private theorem initial {t s : ℝ} (f : ℝ → ℝ) (ht : 0 ≤ t) (hs : 0 ≤ s) :
        Net (floorScore t s f) (Ico t (t+s)) (-12 * (s * phi t)) := by
    refine Net.neg measurableSet_Ico (by norm_num) (fun z hz => by simp [floorScore, hz]) ?_
    have h : t ≤ t+s := by linarith
    rw [noise_Ico h]
    have m := intervalIntegral.integral_mono_on (μ := volume) (g := fun _ => phi t) h
        (continuous_phi.intervalIntegrable t (t+s)) (continuous_const.intervalIntegrable _ _)
        fun _ hz => phi_anti ht hz.1
    simpa only [intervalIntegral.integral_const, smul_eq_mul, add_sub_cancel_left] using m

private def Supports (t x d G V cut s : ℝ) : Prop :=
    ∃ D, D ≤ d ∧ G + max x 0 ≤ D ∧
        Net (floorScore t s (sideScore t x D G V cut)) univ (0.0005 * phi t)

set_option maxHeartbeats 1200000 in
private theorem sound {p : Params} {t x d G V cut s : ℝ}
        (g : val p.gap = G) (v : val p.variance = V)
        (c : val p.cut = cut) (j : val p.start = s) (cs : cut ∈ Icc 0 0.25)
        (hs : s ∈ Icc 0 2) (hcG : 1 + exp (-(cut*G)) ≤ cut*G)
        (hg : 5.125 ≤ G) (hv : V ∈ Icc 0 0.25)
        (hd : G + max x 0 ≤ d) (hd' : 2*t - val p.offset - x ≤ d)
        (hm : d - x ≤ 12) (htop : t ≤ 7) (hx1 : x ≤ 1) (htail : t^2/2 + 15 ≤ 6*G) :
        ∀ (c : Cert) (t₀ t₁ x₀ x₁ : ℤ), verify p t₀ t₁ x₀ x₁ c = true →
            t ∈ Icc (val t₀) (val t₁) → x ∈ Icc (val x₀) (val x₁) →
            Supports t x d G V cut s := by
    intro tree
    induction tree with
    | splitT m l r il ir =>
        intro t₀ t₁ x₀ x₁ h ht hx
        rw [verify, Bool.and_eq_true] at h
        rcases le_total t (val m) with k | k
        · exact il _ _ _ _ h.1 ⟨ht.1, k⟩ hx
        · exact ir _ _ _ _ h.2 ⟨k, ht.2⟩ hx
    | splitX m l r il ir =>
        intro t₀ t₁ x₀ x₁ h ht hx
        rw [verify, Bool.and_eq_true] at h
        rcases le_total x (val m) with k | k
        · exact il _ _ _ _ h.1 ht ⟨hx.1, k⟩
        · exact ir _ _ _ _ h.2 ht ⟨k, hx.2⟩
    | box gs ds =>
        intro t₀ t₁ x₀ x₁ h ht hx
        rw [verify] at h
        let S := side p t₀ x₁
        let B := Box.mk' S t₀ t₁ x₀ x₁
        cases eg : gainChain S B p.start gs <;> cases ed : debitChain S B 0 ds <;>
            cases ev : gainVal S B S.SG <;>
            unfold B S at eg ed ev <;>
            simp only [eg, ed, ev, Bool.false_eq_true, decide_eq_true_eq] at h
        rename_i gain debit top
        obtain ⟨ht₀, htop', hnet⟩ := h
        let D₀ := val (cornerD p t₀ x₁)
        let D := max D₀ (G + max x 0)
        have hD : D ≤ d := by
            refine max_le ?_ hd
            simp only [D₀, cornerD, val_max, val_sub, val_zmul, g]
            push_cast
            exact max_le (by linarith only [hd, le_max_right x 0])
                (by linarith only [hd', ht.1, hx.2])
        have hxD : G + max x 0 ≤ D := le_max_right _ _
        refine ⟨D, hD, hxD, ?_⟩
        have hG : G ∈ Icc (val S.Glo) (val S.Ghi) := ⟨g.le, g.ge⟩
        have hV : V ∈ Icc (val S.Vlo) (val S.Vhi) := ⟨v.le, v.ge⟩
        have hc : cut ∈ Icc (val S.cutlo) (val S.cuthi) := ⟨c.le, c.ge⟩
        have gc : 1 + exp (-(cut * val S.Glo)) ≤ cut * val S.Glo := by
            change 1 + exp (-(cut * val p.gap)) ≤ cut * val p.gap
            rwa [g]
        have g₀ : 0 ≤ val S.Glo := le_trans (by linarith : 0 ≤ G) g.ge
        have v₀ : 0 ≤ val S.Vlo := hv.1.trans v.ge
        have c₀ : 0 ≤ val S.cutlo := cs.1.trans c.ge
        have t₀' : 0 ≤ val B.t0 := val_nonneg ht₀
        have tx : t ∈ Icc (val B.t0) (val B.t1) := ht
        have xx : x ∈ Icc (val B.x0) (val B.x1) := hx
        have hD₀ : D₀ ∈ Icc (val S.Dlo) (val S.Dhi) := ⟨le_rfl, le_rfl⟩
        obtain ⟨h0, hm', hl⟩ := Box.mk'_sound (t0 := t₀) (t1 := t₁) hG hD₀ hx
        have ng := (gainChain_sound (V := V) (cut := cut) hG.1 g₀ xx h0 tx t₀'
            gs p.start gain eg (hs.1.trans j.ge)).2
        have nd := (debitChain_sound (G := G) tx xx hm' hl g₀ hV v₀ hc c₀ gc
            ds 0 debit ed (by simp)).2
        have endD : val S.SD = 6 := by norm_num [S, side, val, one]
        rw [j] at ng
        rw [val_zero, sub_zero, endD] at nd
        let f := sideScore t x D G V cut
        have nt : Net f (Ici (t + val S.SG)) (val top * 0) :=
            Net.pos measurableSet_Ici (val_nonneg htop') (fun z hz => by
                have j := gainVal_sound (V := V) (cut := cut) (s := z - t) ev hG.1 g₀
                    xx h0 tx.1 (by linarith only [mem_Ici.mp hz])
                rwa [show t + (z-t) = z by ring] at j) measureReal_nonneg
        let E := exp (-(6*G))
        have hE : 0 ≤ E := (exp_pos _).le
        have hV₀ := hv.1
        have nf := Net.quartic (f := f) (A := Iio (t-6)) (a := E*(3*14 + 2*V))
            (b := E*(2*14 + 3*V)) (c := E*V) measurableSet_Iio
            (by positivity) (by positivity) (by positivity) (fun z hz =>
                far_debit (mhi := 12) (t1 := 7) (by linarith only [mem_Iio.mp hz])
                    (by norm_num) (cs.2.trans (by norm_num)) hx1 hv.1 (by linarith)
                    (by linarith only [hxD, le_max_left x 0]) (by linarith only [hm,hD])
                    (by nlinarith only [hg, hv.2]) le_rfl htop (by norm_num)
                    (by linarith only [hv.2]))
        have n₁ := nf.union nd ((Iio_disjoint_Ici le_rfl).mono_right Ico_subset_Ici_self)
            measurableSet_Ico
        rw [Iio_union_Ico_eq_Iio (by linarith)] at n₁
        have endG : val S.SG = 2 := by norm_num [S, side, val, one]
        have nx := unchanged (t := t) (s := s) n₁ measurableSet_Iio
            (fun _ hz h' => (mem_Iio.mp hz).not_ge h'.1)
        have ny := nx.union (initial f (t₀'.trans ht.1) hs.1)
            ((Iio_disjoint_Ici le_rfl).mono_right Ico_subset_Ici_self) measurableSet_Ico
        rw [Iio_union_Ico_eq_Iio (by linarith only [hs.1])] at ny
        have ng' := unchanged (t := t) (s := s) ng measurableSet_Ico
            (fun _ hz h' => h'.2.not_ge hz.1)
        have n₂ := ny.union ng' ((Iio_disjoint_Ici le_rfl).mono_right Ico_subset_Ici_self)
            measurableSet_Ico
        rw [Iio_union_Ico_eq_Iio (by linarith only [hs.2, endG])] at n₂
        have nt' := unchanged (t := t) (s := s) nt measurableSet_Ici
            (fun z hz h' => by linarith only [h'.2, mem_Ici.mp hz, hs.2, endG])
        have n₃ := n₂.union nt' (Iio_disjoint_Ici le_rfl) measurableSet_Ici
        rw [Iio_union_Ici] at n₃
        have pay : 0.001 + 12*s ≤ val gain + val debit := by
            have k := val_le hnet
            rw [val_add, val_zmul, j, val_add] at k
            norm_num [val] at k ⊢
            linarith only [k]
        have cost : E ≤ 0.000005 * phi t := tail_small htail
        apply n₃.mono
        linarith only [cost, hE, mul_le_mul_of_nonneg_left hv.2 hE,
            mul_le_mul_of_nonneg_left pay (phi_pos t).le]

/-
In units of 2⁻⁴⁰ the parameters are gap, variance, offset, cutoff and
length of the initial gain interval bounded by the quadratic minimum.
Each leaf lists the increasing gain and debit endpoints in the same units.
Split a box in crossing or mean when the current bounds do not suffice,
then bisect intervals with the largest improvement in the lower sum.
The checker verifies the trees independently of the choice of splits.
-/
private def central : Params :=
    ⟨5634997092352, 274877906944, 1429365116109, 274877906944, 0⟩

private def earlier : Params :=
    ⟨7834020347904, 68719476736, 5360119185408, 274877906944, 0⟩

private def reflected : Params :=
    ⟨7765300871168, 68719476736, 549755813888, 206158430208, 137438953472⟩

private def centralTreeLLL : Cert :=
    (.splitX 0
        (.splitT 2336462209023
            (.splitX (-549755813888)
                (.splitT 2212767150898
                    (.splitX (-824633720832)
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            171798691840, 206158430208,
                            223338299392, 240518168576,
                            257698037760, 274877906944,
                            292057776128, 309237645312,
                            343597383680, 377957122048,
                            412316860416, 446676598784,
                            481036337152, 515396075520,
                            549755813888, 584115552256,
                            618475290624, 652835028992,
                            687194767360, 721554505728,
                            755914244096, 790273982464,
                            824633720832, 858993459200,
                            893353197568, 962072674304,
                            1030792151040, 1099511627776,
                            1168231104512, 1236950581248,
                            1305670057984, 1374389534720,
                            1511828488192, 1649267441664,
                            1786706395136, 1924145348608,
                            2199023255552]
                            [34359738368, 68719476736, 85899345920, 103079215104,
                            120259084288, 137438953472,
                            154618822656, 171798691840,
                            188978561024, 206158430208,
                            223338299392, 240518168576,
                            257698037760, 274877906944,
                            292057776128, 309237645312,
                            326417514496, 343597383680,
                            360777252864, 377957122048,
                            395136991232, 412316860416,
                            429496729600, 446676598784,
                            481036337152, 515396075520,
                            549755813888, 584115552256,
                            618475290624, 652835028992,
                            687194767360, 721554505728,
                            755914244096, 824633720832,
                            893353197568, 962072674304,
                            1030792151040, 1099511627776,
                            1236950581248, 1374389534720,
                            1649267441664, 2199023255552,
                            3298534883328, 4398046511104,
                            5497558138880, 6597069766656])
                        (.box
                            [137438953472, 206158430208, 274877906944, 343597383680,
                            412316860416, 481036337152,
                            549755813888, 687194767360,
                            824633720832, 962072674304,
                            1099511627776, 1374389534720,
                            1649267441664, 2199023255552]
                            [68719476736, 137438953472, 206158430208, 274877906944,
                            343597383680, 412316860416,
                            481036337152, 549755813888,
                            687194767360, 824633720832,
                            962072674304, 1099511627776,
                            1374389534720, 1649267441664,
                            2199023255552, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656]))
                    (.box
                        [34359738368, 68719476736, 103079215104, 120259084288, 137438953472,
                        154618822656, 171798691840, 188978561024,
                        206158430208, 223338299392, 240518168576,
                        257698037760, 274877906944, 292057776128,
                        309237645312, 326417514496, 343597383680,
                        360777252864, 377957122048, 395136991232,
                        412316860416, 446676598784, 481036337152,
                        515396075520, 549755813888, 584115552256,
                        618475290624, 652835028992, 687194767360,
                        721554505728, 755914244096, 790273982464,
                        824633720832, 858993459200, 893353197568,
                        962072674304, 1030792151040, 1099511627776,
                        1168231104512, 1236950581248, 1305670057984,
                        1374389534720, 1511828488192, 1649267441664,
                        1786706395136, 1924145348608, 2199023255552]
                        [34359738368, 68719476736, 85899345920, 103079215104, 120259084288,
                        137438953472, 154618822656, 171798691840,
                        188978561024, 206158430208, 223338299392,
                        240518168576, 257698037760, 274877906944,
                        292057776128, 309237645312, 326417514496,
                        343597383680, 360777252864, 377957122048,
                        395136991232, 412316860416, 429496729600,
                        446676598784, 463856467968, 481036337152,
                        498216206336, 515396075520, 549755813888,
                        584115552256, 618475290624, 652835028992,
                        687194767360, 721554505728, 755914244096,
                        790273982464, 824633720832, 893353197568,
                        962072674304, 1030792151040, 1099511627776,
                        1236950581248, 1374389534720, 1649267441664,
                        2199023255552, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656]))
                (.box
                    [68719476736, 137438953472, 206158430208, 274877906944, 343597383680,
                    412316860416, 481036337152, 549755813888,
                    687194767360, 824633720832, 962072674304,
                    1099511627776, 1374389534720, 1649267441664,
                    2199023255552]
                    [68719476736, 137438953472, 206158430208, 274877906944, 343597383680,
                    412316860416, 481036337152, 549755813888,
                    618475290624, 687194767360, 824633720832,
                    962072674304, 1099511627776, 1374389534720,
                    1649267441664, 2199023255552, 3298534883328,
                    4398046511104, 5497558138880, 6597069766656]))
            (.splitX (-549755813888)
                (.splitT 2460157267148
                    (.box
                        [34359738368, 68719476736, 85899345920, 103079215104, 120259084288,
                        137438953472, 154618822656, 171798691840,
                        188978561024, 206158430208, 223338299392,
                        240518168576, 257698037760, 274877906944,
                        292057776128, 309237645312, 326417514496,
                        343597383680, 360777252864, 377957122048,
                        395136991232, 412316860416, 429496729600,
                        446676598784, 481036337152, 515396075520,
                        549755813888, 584115552256, 618475290624,
                        652835028992, 687194767360, 721554505728,
                        755914244096, 790273982464, 824633720832,
                        858993459200, 893353197568, 962072674304,
                        1030792151040, 1099511627776, 1168231104512,
                        1236950581248, 1305670057984, 1374389534720,
                        1511828488192, 1649267441664, 1924145348608,
                        2199023255552]
                        [34359738368, 68719476736, 103079215104, 120259084288, 137438953472,
                        154618822656, 171798691840, 188978561024,
                        206158430208, 223338299392, 240518168576,
                        257698037760, 274877906944, 292057776128,
                        309237645312, 326417514496, 343597383680,
                        360777252864, 377957122048, 395136991232,
                        412316860416, 429496729600, 446676598784,
                        463856467968, 481036337152, 498216206336,
                        515396075520, 532575944704, 549755813888,
                        584115552256, 618475290624, 652835028992,
                        687194767360, 721554505728, 755914244096,
                        790273982464, 824633720832, 858993459200,
                        893353197568, 962072674304, 1030792151040,
                        1099511627776, 1168231104512, 1236950581248,
                        1374389534720, 1511828488192, 1649267441664,
                        2199023255552, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656])
                    (.splitX (-824633720832)
                        (.box
                            [34359738368, 68719476736, 85899345920, 103079215104,
                            120259084288, 137438953472,
                            154618822656, 171798691840,
                            188978561024, 206158430208,
                            223338299392, 240518168576,
                            257698037760, 274877906944,
                            292057776128, 309237645312,
                            326417514496, 343597383680,
                            360777252864, 377957122048,
                            412316860416, 446676598784,
                            481036337152, 515396075520,
                            549755813888, 584115552256,
                            618475290624, 652835028992,
                            687194767360, 721554505728,
                            755914244096, 790273982464,
                            824633720832, 893353197568,
                            962072674304, 1030792151040,
                            1099511627776, 1168231104512,
                            1236950581248, 1374389534720,
                            1511828488192, 1649267441664,
                            1924145348608, 2199023255552]
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            171798691840, 188978561024,
                            206158430208, 223338299392,
                            240518168576, 257698037760,
                            274877906944, 292057776128,
                            309237645312, 326417514496,
                            343597383680, 360777252864,
                            377957122048, 395136991232,
                            412316860416, 429496729600,
                            446676598784, 463856467968,
                            481036337152, 498216206336,
                            515396075520, 549755813888,
                            584115552256, 618475290624,
                            652835028992, 687194767360,
                            721554505728, 755914244096,
                            790273982464, 824633720832,
                            893353197568, 962072674304,
                            1030792151040, 1099511627776,
                            1236950581248, 1374389534720,
                            1649267441664, 2199023255552,
                            3298534883328, 4398046511104,
                            5497558138880, 6597069766656])
                        (.box
                            [68719476736, 137438953472, 206158430208, 274877906944,
                            343597383680, 412316860416,
                            481036337152, 549755813888,
                            687194767360, 824633720832,
                            1099511627776, 1649267441664,
                            2199023255552]
                            [68719476736, 137438953472, 206158430208, 274877906944,
                            309237645312, 343597383680,
                            412316860416, 481036337152,
                            549755813888, 618475290624,
                            687194767360, 824633720832,
                            962072674304, 1099511627776,
                            1374389534720, 1649267441664,
                            2199023255552, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656])))
                (.box
                    [68719476736, 137438953472, 206158430208, 274877906944, 343597383680,
                    412316860416, 481036337152, 549755813888,
                    687194767360, 824633720832, 1099511627776,
                    1649267441664, 2199023255552]
                    [68719476736, 137438953472, 206158430208, 274877906944, 343597383680,
                    412316860416, 481036337152, 549755813888,
                    618475290624, 687194767360, 824633720832,
                    962072674304, 1099511627776, 1374389534720,
                    1649267441664, 2199023255552, 3298534883328,
                    4398046511104, 5497558138880, 6597069766656])))
        (.box
            [137438953472, 206158430208, 274877906944, 412316860416, 549755813888,
            687194767360, 824633720832, 1099511627776, 1649267441664,
            2199023255552]
            [137438953472, 274877906944, 343597383680, 412316860416, 481036337152,
            549755813888, 687194767360, 824633720832, 962072674304, 1099511627776,
            1374389534720, 1649267441664, 2199023255552, 3298534883328,
            4398046511104, 5497558138880, 6597069766656]))

private theorem centralTreeLLL_ok :
        verify central 2089072092774 2583852325273 (-1099511627776) 1099511627776
            centralTreeLLL = true := by
    decide +kernel

private def centralTreeLLRLL : Cert :=
    (.splitX (-549755813888)
        (.splitT 2707547383397
            (.splitX (-824633720832)
                (.splitT 2645699854335
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 481036337152, 549755813888,
                        618475290624, 687194767360, 755914244096,
                        824633720832, 962072674304, 1099511627776,
                        1374389534720, 1649267441664, 2199023255552]
                        [68719476736, 137438953472, 171798691840, 206158430208, 240518168576,
                        274877906944, 309237645312, 343597383680,
                        377957122048, 412316860416, 446676598784,
                        481036337152, 515396075520, 549755813888,
                        584115552256, 618475290624, 687194767360,
                        755914244096, 824633720832, 893353197568,
                        962072674304, 1099511627776, 1236950581248,
                        1374389534720, 1649267441664, 2199023255552,
                        3298534883328, 4398046511104, 5497558138880,
                        6597069766656])
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 446676598784, 481036337152,
                        549755813888, 618475290624, 687194767360,
                        755914244096, 824633720832, 962072674304,
                        1099511627776, 1236950581248, 1374389534720,
                        1649267441664, 2199023255552]
                        [68719476736, 103079215104, 137438953472, 171798691840, 206158430208,
                        240518168576, 274877906944, 292057776128,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 446676598784, 481036337152,
                        515396075520, 549755813888, 584115552256,
                        618475290624, 687194767360, 755914244096,
                        824633720832, 893353197568, 962072674304,
                        1099511627776, 1236950581248, 1374389534720,
                        1649267441664, 2199023255552, 3298534883328,
                        4398046511104, 5497558138880, 6597069766656]))
                (.box
                    [68719476736, 137438953472, 206158430208, 274877906944, 343597383680,
                    412316860416, 481036337152, 549755813888,
                    687194767360, 824633720832, 962072674304,
                    1099511627776, 1649267441664, 2199023255552]
                    [68719476736, 137438953472, 206158430208, 274877906944, 309237645312,
                    343597383680, 412316860416, 481036337152,
                    549755813888, 618475290624, 687194767360,
                    755914244096, 824633720832, 962072674304,
                    1099511627776, 1374389534720, 1649267441664,
                    2199023255552, 3298534883328, 4398046511104,
                    5497558138880, 6597069766656]))
            (.splitX (-824633720832)
                (.splitT 2769394912459
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 446676598784, 481036337152,
                        515396075520, 549755813888, 618475290624,
                        687194767360, 755914244096, 824633720832,
                        893353197568, 962072674304, 1099511627776,
                        1236950581248, 1374389534720, 1649267441664,
                        2199023255552]
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        292057776128, 309237645312, 326417514496,
                        343597383680, 377957122048, 412316860416,
                        446676598784, 481036337152, 515396075520,
                        549755813888, 584115552256, 618475290624,
                        652835028992, 687194767360, 755914244096,
                        824633720832, 893353197568, 962072674304,
                        1030792151040, 1099511627776, 1236950581248,
                        1374389534720, 1649267441664, 2199023255552,
                        3298534883328, 4398046511104, 5497558138880,
                        6597069766656])
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 446676598784, 481036337152,
                        515396075520, 549755813888, 584115552256,
                        618475290624, 652835028992, 687194767360,
                        755914244096, 824633720832, 893353197568,
                        962072674304, 1099511627776, 1236950581248,
                        1374389534720, 1649267441664, 2199023255552]
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        292057776128, 309237645312, 326417514496,
                        343597383680, 360777252864, 377957122048,
                        395136991232, 412316860416, 429496729600,
                        446676598784, 463856467968, 481036337152,
                        515396075520, 549755813888, 584115552256,
                        618475290624, 652835028992, 687194767360,
                        721554505728, 755914244096, 790273982464,
                        824633720832, 893353197568, 962072674304,
                        1030792151040, 1099511627776, 1236950581248,
                        1374389534720, 1649267441664, 2199023255552,
                        3298534883328, 4398046511104, 5497558138880,
                        6597069766656]))
                (.box
                    [68719476736, 137438953472, 206158430208, 274877906944, 343597383680,
                    412316860416, 481036337152, 549755813888,
                    618475290624, 687194767360, 824633720832,
                    962072674304, 1099511627776, 1649267441664,
                    2199023255552]
                    [68719476736, 137438953472, 206158430208, 274877906944, 309237645312,
                    343597383680, 377957122048, 412316860416,
                    446676598784, 481036337152, 549755813888,
                    618475290624, 687194767360, 755914244096,
                    824633720832, 962072674304, 1099511627776,
                    1236950581248, 1374389534720, 1649267441664,
                    2199023255552, 3298534883328, 4398046511104,
                    5497558138880, 6597069766656])))
        (.box
            [68719476736, 137438953472, 206158430208, 274877906944, 343597383680,
            412316860416, 481036337152, 549755813888, 687194767360, 824633720832,
            1099511627776, 1649267441664, 2199023255552]
            [68719476736, 137438953472, 206158430208, 274877906944, 309237645312,
            343597383680, 377957122048, 412316860416, 481036337152, 549755813888,
            618475290624, 687194767360, 755914244096, 824633720832, 962072674304,
            1099511627776, 1236950581248, 1374389534720, 1649267441664,
            2199023255552, 3298534883328, 4398046511104, 5497558138880,
            6597069766656]))

private theorem centralTreeLLRLL_ok :
        verify central 2583852325273 2831242441522 (-1099511627776) 0
            centralTreeLLRLL = true := by
    decide +kernel

private def centralTreeLLRLR : Cert :=
    (.splitX (-549755813888)
        (.splitT 2954937499647
            (.splitX (-824633720832)
                (.splitT 2893089970584
                    (.box
                        [34359738368, 68719476736, 85899345920, 103079215104, 120259084288,
                        137438953472, 154618822656, 171798691840,
                        188978561024, 206158430208, 223338299392,
                        240518168576, 257698037760, 274877906944,
                        292057776128, 309237645312, 343597383680,
                        377957122048, 412316860416, 446676598784,
                        481036337152, 515396075520, 549755813888,
                        584115552256, 618475290624, 652835028992,
                        687194767360, 755914244096, 824633720832,
                        893353197568, 962072674304, 1030792151040,
                        1099511627776, 1236950581248, 1374389534720,
                        1649267441664, 2199023255552]
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        292057776128, 309237645312, 326417514496,
                        343597383680, 360777252864, 377957122048,
                        395136991232, 412316860416, 429496729600,
                        446676598784, 463856467968, 481036337152,
                        498216206336, 515396075520, 549755813888,
                        584115552256, 618475290624, 652835028992,
                        687194767360, 721554505728, 755914244096,
                        790273982464, 824633720832, 858993459200,
                        893353197568, 962072674304, 1030792151040,
                        1099511627776, 1168231104512, 1236950581248,
                        1374389534720, 1511828488192, 1649267441664,
                        2199023255552, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656])
                    (.box
                        [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                        103079215104, 120259084288, 137438953472,
                        154618822656, 171798691840, 188978561024,
                        206158430208, 223338299392, 240518168576,
                        257698037760, 274877906944, 292057776128,
                        309237645312, 326417514496, 343597383680,
                        360777252864, 377957122048, 395136991232,
                        412316860416, 429496729600, 446676598784,
                        481036337152, 515396075520, 549755813888,
                        584115552256, 618475290624, 652835028992,
                        687194767360, 721554505728, 755914244096,
                        824633720832, 893353197568, 962072674304,
                        1030792151040, 1099511627776, 1236950581248,
                        1374389534720, 1511828488192, 1649267441664,
                        2199023255552]
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 257698037760,
                        274877906944, 292057776128, 309237645312,
                        326417514496, 343597383680, 360777252864,
                        377957122048, 395136991232, 412316860416,
                        429496729600, 446676598784, 463856467968,
                        481036337152, 498216206336, 515396075520,
                        532575944704, 549755813888, 566935683072,
                        584115552256, 601295421440, 618475290624,
                        635655159808, 652835028992, 687194767360,
                        721554505728, 755914244096, 790273982464,
                        824633720832, 858993459200, 893353197568,
                        927712935936, 962072674304, 1030792151040,
                        1099511627776, 1168231104512, 1236950581248,
                        1305670057984, 1374389534720, 1511828488192,
                        1649267441664, 1924145348608, 2199023255552,
                        3298534883328, 4398046511104, 5497558138880,
                        6597069766656]))
                (.box
                    [68719476736, 103079215104, 137438953472, 171798691840, 206158430208,
                    240518168576, 274877906944, 309237645312,
                    343597383680, 412316860416, 481036337152,
                    549755813888, 618475290624, 687194767360,
                    824633720832, 962072674304, 1099511627776,
                    1374389534720, 1649267441664, 2199023255552]
                    [68719476736, 137438953472, 206158430208, 274877906944, 309237645312,
                    343597383680, 377957122048, 412316860416,
                    446676598784, 481036337152, 515396075520,
                    549755813888, 618475290624, 687194767360,
                    755914244096, 824633720832, 893353197568,
                    962072674304, 1099511627776, 1236950581248,
                    1374389534720, 1649267441664, 2199023255552,
                    3298534883328, 4398046511104, 5497558138880,
                    6597069766656]))
            (.splitX (-824633720832)
                (.splitT 3016785028709
                    (.splitX (-962072674304)
                        (.splitT 2985861264178
                            (.box
                                [34359738368, 68719476736, 103079215104, 137438953472,
                                171798691840, 206158430208,
                                240518168576, 274877906944,
                                309237645312, 343597383680,
                                377957122048, 412316860416,
                                446676598784, 481036337152,
                                515396075520, 549755813888,
                                584115552256, 618475290624,
                                687194767360, 755914244096,
                                824633720832, 893353197568,
                                962072674304, 1099511627776,
                                1236950581248, 1374389534720,
                                1649267441664, 2199023255552]
                                [34359738368, 68719476736, 103079215104, 137438953472,
                                171798691840, 206158430208,
                                240518168576, 274877906944,
                                292057776128, 309237645312,
                                326417514496, 343597383680,
                                360777252864, 377957122048,
                                395136991232, 412316860416,
                                429496729600, 446676598784,
                                481036337152, 515396075520,
                                549755813888, 584115552256,
                                618475290624, 652835028992,
                                687194767360, 721554505728,
                                755914244096, 790273982464,
                                824633720832, 893353197568,
                                962072674304, 1030792151040,
                                1099511627776, 1236950581248,
                                1374389534720, 1649267441664,
                                2199023255552, 3298534883328,
                                4398046511104, 5497558138880,
                                6597069766656])
                            (.box
                                [34359738368, 68719476736, 103079215104, 120259084288,
                                137438953472, 154618822656,
                                171798691840, 188978561024,
                                206158430208, 240518168576,
                                274877906944, 309237645312,
                                343597383680, 377957122048,
                                412316860416, 446676598784,
                                481036337152, 515396075520,
                                549755813888, 584115552256,
                                618475290624, 687194767360,
                                755914244096, 824633720832,
                                893353197568, 962072674304,
                                1099511627776, 1236950581248,
                                1374389534720, 1649267441664,
                                2199023255552]
                                [34359738368, 68719476736, 103079215104, 137438953472,
                                171798691840, 206158430208,
                                240518168576, 274877906944,
                                292057776128, 309237645312,
                                326417514496, 343597383680,
                                360777252864, 377957122048,
                                395136991232, 412316860416,
                                429496729600, 446676598784,
                                463856467968, 481036337152,
                                498216206336, 515396075520,
                                549755813888, 584115552256,
                                618475290624, 652835028992,
                                687194767360, 721554505728,
                                755914244096, 790273982464,
                                824633720832, 893353197568,
                                962072674304, 1030792151040,
                                1099511627776, 1168231104512,
                                1236950581248, 1374389534720,
                                1511828488192, 1649267441664,
                                2199023255552, 3298534883328,
                                4398046511104, 5497558138880,
                                6597069766656]))
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            171798691840, 206158430208,
                            240518168576, 274877906944,
                            309237645312, 343597383680,
                            377957122048, 412316860416,
                            446676598784, 481036337152,
                            549755813888, 618475290624,
                            687194767360, 755914244096,
                            824633720832, 962072674304,
                            1099511627776, 1374389534720,
                            1649267441664, 2199023255552]
                            [68719476736, 137438953472, 171798691840, 206158430208,
                            240518168576, 274877906944,
                            292057776128, 309237645312,
                            343597383680, 377957122048,
                            412316860416, 446676598784,
                            481036337152, 515396075520,
                            549755813888, 584115552256,
                            618475290624, 652835028992,
                            687194767360, 755914244096,
                            824633720832, 893353197568,
                            962072674304, 1030792151040,
                            1099511627776, 1236950581248,
                            1374389534720, 1649267441664,
                            2199023255552, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656]))
                    (.splitX (-962072674304)
                        (.splitT 3047708793240
                            (.box
                                [34359738368, 51539607552, 68719476736, 85899345920,
                                103079215104, 120259084288,
                                137438953472, 154618822656,
                                171798691840, 188978561024,
                                206158430208, 223338299392,
                                240518168576, 257698037760,
                                274877906944, 309237645312,
                                343597383680, 377957122048,
                                412316860416, 446676598784,
                                481036337152, 515396075520,
                                549755813888, 584115552256,
                                618475290624, 652835028992,
                                687194767360, 755914244096,
                                824633720832, 893353197568,
                                962072674304, 1099511627776,
                                1236950581248, 1374389534720,
                                1649267441664, 2199023255552]
                                [34359738368, 68719476736, 103079215104, 137438953472,
                                171798691840, 206158430208,
                                240518168576, 274877906944,
                                292057776128, 309237645312,
                                326417514496, 343597383680,
                                360777252864, 377957122048,
                                395136991232, 412316860416,
                                429496729600, 446676598784,
                                463856467968, 481036337152,
                                498216206336, 515396075520,
                                532575944704, 549755813888,
                                584115552256, 618475290624,
                                652835028992, 687194767360,
                                721554505728, 755914244096,
                                790273982464, 824633720832,
                                858993459200, 893353197568,
                                962072674304, 1030792151040,
                                1099511627776, 1168231104512,
                                1236950581248, 1374389534720,
                                1511828488192, 1649267441664,
                                2199023255552, 3298534883328,
                                4398046511104, 5497558138880,
                                6597069766656])
                            (.box
                                [17179869184, 34359738368, 51539607552, 68719476736,
                                85899345920, 103079215104,
                                120259084288, 137438953472,
                                154618822656, 171798691840,
                                188978561024, 206158430208,
                                223338299392, 240518168576,
                                257698037760, 274877906944,
                                292057776128, 309237645312,
                                326417514496, 343597383680,
                                360777252864, 377957122048,
                                412316860416, 446676598784,
                                481036337152, 515396075520,
                                549755813888, 584115552256,
                                618475290624, 652835028992,
                                687194767360, 755914244096,
                                824633720832, 893353197568,
                                962072674304, 1030792151040,
                                1099511627776, 1236950581248,
                                1374389534720, 1649267441664,
                                2199023255552]
                                [34359738368, 68719476736, 103079215104, 137438953472,
                                171798691840, 206158430208,
                                240518168576, 274877906944,
                                292057776128, 309237645312,
                                326417514496, 343597383680,
                                360777252864, 377957122048,
                                395136991232, 412316860416,
                                429496729600, 446676598784,
                                463856467968, 481036337152,
                                498216206336, 515396075520,
                                532575944704, 549755813888,
                                566935683072, 584115552256,
                                618475290624, 652835028992,
                                687194767360, 721554505728,
                                755914244096, 790273982464,
                                824633720832, 858993459200,
                                893353197568, 927712935936,
                                962072674304, 1030792151040,
                                1099511627776, 1168231104512,
                                1236950581248, 1374389534720,
                                1511828488192, 1649267441664,
                                1924145348608, 2199023255552,
                                3298534883328, 4398046511104,
                                5497558138880, 6597069766656]))
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            171798691840, 206158430208,
                            240518168576, 274877906944,
                            309237645312, 343597383680,
                            377957122048, 412316860416,
                            446676598784, 481036337152,
                            515396075520, 549755813888,
                            618475290624, 687194767360,
                            755914244096, 824633720832,
                            962072674304, 1099511627776,
                            1374389534720, 1649267441664,
                            2199023255552]
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            171798691840, 206158430208,
                            240518168576, 274877906944,
                            292057776128, 309237645312,
                            326417514496, 343597383680,
                            360777252864, 377957122048,
                            395136991232, 412316860416,
                            446676598784, 481036337152,
                            515396075520, 549755813888,
                            584115552256, 618475290624,
                            652835028992, 687194767360,
                            721554505728, 755914244096,
                            790273982464, 824633720832,
                            893353197568, 962072674304,
                            1030792151040, 1099511627776,
                            1236950581248, 1374389534720,
                            1649267441664, 2199023255552,
                            3298534883328, 4398046511104,
                            5497558138880, 6597069766656])))
                (.box
                    [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                    206158430208, 240518168576, 274877906944,
                    309237645312, 343597383680, 377957122048,
                    412316860416, 446676598784, 481036337152,
                    549755813888, 618475290624, 687194767360,
                    755914244096, 824633720832, 962072674304,
                    1099511627776, 1374389534720, 1649267441664,
                    2199023255552]
                    [68719476736, 137438953472, 206158430208, 240518168576, 274877906944,
                    292057776128, 309237645312, 343597383680,
                    377957122048, 412316860416, 446676598784,
                    481036337152, 515396075520, 549755813888,
                    584115552256, 618475290624, 652835028992,
                    687194767360, 721554505728, 755914244096,
                    824633720832, 893353197568, 962072674304,
                    1030792151040, 1099511627776, 1236950581248,
                    1374389534720, 1649267441664, 2199023255552,
                    3298534883328, 4398046511104, 5497558138880,
                    6597069766656])))
        (.box
            [68719476736, 103079215104, 137438953472, 171798691840, 206158430208,
            240518168576, 274877906944, 343597383680, 412316860416, 481036337152,
            549755813888, 618475290624, 687194767360, 824633720832, 962072674304,
            1099511627776, 1374389534720, 1649267441664, 2199023255552]
            [68719476736, 137438953472, 206158430208, 274877906944, 309237645312,
            343597383680, 377957122048, 412316860416, 446676598784, 481036337152,
            515396075520, 549755813888, 584115552256, 618475290624, 687194767360,
            755914244096, 824633720832, 893353197568, 962072674304, 1030792151040,
            1099511627776, 1236950581248, 1374389534720, 1649267441664,
            2199023255552, 3298534883328, 4398046511104, 5497558138880,
            6597069766656]))

private theorem centralTreeLLRLR_ok :
        verify central 2831242441522 3078632557772 (-1099511627776) 0
            centralTreeLLRLR = true := by
    decide +kernel

private def centralTreeLLRL : Cert := .splitT 2831242441522 centralTreeLLRLL centralTreeLLRLR

private theorem centralTreeLLRL_ok :
        verify central 2583852325273 3078632557772 (-1099511627776) 0
            centralTreeLLRL = true := by
    rw [centralTreeLLRL, verify, centralTreeLLRLL_ok, centralTreeLLRLR_ok, Bool.and_self]

private def centralTreeLLRR : Cert :=
    (.box
        [137438953472, 206158430208, 274877906944, 412316860416, 549755813888, 824633720832,
        1099511627776, 2199023255552]
        [137438953472, 206158430208, 274877906944, 343597383680, 412316860416, 481036337152,
        549755813888, 687194767360, 824633720832, 962072674304, 1099511627776,
        1374389534720, 1649267441664, 2199023255552, 3298534883328, 4398046511104,
        5497558138880, 6597069766656])

private theorem centralTreeLLRR_ok :
        verify central 2583852325273 3078632557772 0 1099511627776
            centralTreeLLRR = true := by
    decide +kernel

private def centralTreeLLR : Cert := .splitX 0 centralTreeLLRL centralTreeLLRR

private theorem centralTreeLLR_ok :
        verify central 2583852325273 3078632557772 (-1099511627776) 1099511627776
            centralTreeLLR = true := by
    rw [centralTreeLLR, verify, centralTreeLLRL_ok, centralTreeLLRR_ok, Bool.and_self]

private def centralTreeLL : Cert := .splitT 2583852325273 centralTreeLLL centralTreeLLR

private theorem centralTreeLL_ok :
        verify central 2089072092774 3078632557772 (-1099511627776) 1099511627776
            centralTreeLL = true := by
    rw [centralTreeLL, verify, centralTreeLLL_ok, centralTreeLLR_ok, Bool.and_self]

private def centralTreeLRLLLL : Cert :=
    (.splitT 3202327615896
        (.splitX (-824633720832)
            (.splitT 3140480086834
                (.splitX (-962072674304)
                    (.splitT 3109556322303
                        (.box
                            [34359738368, 68719476736, 103079215104, 120259084288,
                            137438953472, 154618822656,
                            171798691840, 188978561024,
                            206158430208, 240518168576,
                            274877906944, 309237645312,
                            343597383680, 377957122048,
                            412316860416, 446676598784,
                            481036337152, 515396075520,
                            549755813888, 584115552256,
                            618475290624, 687194767360,
                            755914244096, 824633720832,
                            893353197568, 962072674304,
                            1099511627776, 1236950581248,
                            1374389534720, 1649267441664,
                            2199023255552]
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            171798691840, 206158430208,
                            240518168576, 274877906944,
                            292057776128, 309237645312,
                            326417514496, 343597383680,
                            360777252864, 377957122048,
                            395136991232, 412316860416,
                            429496729600, 446676598784,
                            463856467968, 481036337152,
                            498216206336, 515396075520,
                            549755813888, 584115552256,
                            618475290624, 652835028992,
                            687194767360, 721554505728,
                            755914244096, 790273982464,
                            824633720832, 893353197568,
                            962072674304, 1030792151040,
                            1099511627776, 1168231104512,
                            1236950581248, 1374389534720,
                            1511828488192, 1649267441664,
                            2199023255552, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656])
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            171798691840, 206158430208,
                            240518168576, 274877906944,
                            309237645312, 343597383680,
                            377957122048, 412316860416,
                            446676598784, 481036337152,
                            515396075520, 549755813888,
                            618475290624, 687194767360,
                            755914244096, 824633720832,
                            962072674304, 1099511627776,
                            1374389534720, 1649267441664,
                            2199023255552]
                            [68719476736, 103079215104, 137438953472, 171798691840,
                            206158430208, 240518168576,
                            274877906944, 292057776128,
                            309237645312, 326417514496,
                            343597383680, 360777252864,
                            377957122048, 395136991232,
                            412316860416, 446676598784,
                            481036337152, 515396075520,
                            549755813888, 584115552256,
                            618475290624, 652835028992,
                            687194767360, 721554505728,
                            755914244096, 824633720832,
                            893353197568, 962072674304,
                            1030792151040, 1099511627776,
                            1236950581248, 1374389534720,
                            1649267441664, 2199023255552,
                            3298534883328, 4398046511104,
                            5497558138880, 6597069766656]))
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 154618822656,
                        171798691840, 206158430208, 240518168576,
                        274877906944, 309237645312, 343597383680,
                        377957122048, 412316860416, 446676598784,
                        481036337152, 515396075520, 549755813888,
                        584115552256, 618475290624, 687194767360,
                        755914244096, 824633720832, 893353197568,
                        962072674304, 1099511627776, 1236950581248,
                        1374389534720, 1649267441664, 2199023255552]
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        292057776128, 309237645312, 326417514496,
                        343597383680, 360777252864, 377957122048,
                        395136991232, 412316860416, 429496729600,
                        446676598784, 463856467968, 481036337152,
                        498216206336, 515396075520, 549755813888,
                        584115552256, 618475290624, 652835028992,
                        687194767360, 721554505728, 755914244096,
                        790273982464, 824633720832, 858993459200,
                        893353197568, 962072674304, 1030792151040,
                        1099511627776, 1168231104512, 1236950581248,
                        1374389534720, 1511828488192, 1649267441664,
                        1924145348608, 2199023255552, 3298534883328,
                        4398046511104, 5497558138880, 6597069766656]))
                (.splitX (-962072674304)
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 446676598784, 481036337152,
                        515396075520, 549755813888, 584115552256,
                        618475290624, 687194767360, 755914244096,
                        824633720832, 893353197568, 962072674304,
                        1099511627776, 1236950581248, 1374389534720,
                        1649267441664, 2199023255552]
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        292057776128, 309237645312, 326417514496,
                        343597383680, 360777252864, 377957122048,
                        395136991232, 412316860416, 429496729600,
                        446676598784, 463856467968, 481036337152,
                        515396075520, 549755813888, 584115552256,
                        618475290624, 652835028992, 687194767360,
                        721554505728, 755914244096, 790273982464,
                        824633720832, 893353197568, 962072674304,
                        1030792151040, 1099511627776, 1168231104512,
                        1236950581248, 1374389534720, 1511828488192,
                        1649267441664, 2199023255552, 3298534883328,
                        4398046511104, 5497558138880, 6597069766656])
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 154618822656,
                        171798691840, 206158430208, 240518168576,
                        274877906944, 309237645312, 343597383680,
                        377957122048, 412316860416, 446676598784,
                        481036337152, 515396075520, 549755813888,
                        584115552256, 618475290624, 687194767360,
                        755914244096, 824633720832, 893353197568,
                        962072674304, 1099511627776, 1236950581248,
                        1374389534720, 1649267441664, 2199023255552]
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        292057776128, 309237645312, 326417514496,
                        343597383680, 360777252864, 377957122048,
                        395136991232, 412316860416, 429496729600,
                        446676598784, 463856467968, 481036337152,
                        498216206336, 515396075520, 549755813888,
                        584115552256, 618475290624, 652835028992,
                        687194767360, 721554505728, 755914244096,
                        790273982464, 824633720832, 858993459200,
                        893353197568, 962072674304, 1030792151040,
                        1099511627776, 1168231104512, 1236950581248,
                        1374389534720, 1511828488192, 1649267441664,
                        1924145348608, 2199023255552, 3298534883328,
                        4398046511104, 5497558138880, 6597069766656])))
            (.box
                [34359738368, 68719476736, 103079215104, 120259084288, 137438953472,
                171798691840, 206158430208, 240518168576, 274877906944,
                309237645312, 343597383680, 377957122048, 412316860416,
                446676598784, 481036337152, 515396075520, 549755813888,
                584115552256, 618475290624, 687194767360, 755914244096,
                824633720832, 893353197568, 962072674304, 1099511627776,
                1236950581248, 1374389534720, 1649267441664, 2199023255552]
                [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                206158430208, 240518168576, 274877906944, 292057776128,
                309237645312, 326417514496, 343597383680, 360777252864,
                377957122048, 395136991232, 412316860416, 429496729600,
                446676598784, 463856467968, 481036337152, 498216206336,
                515396075520, 549755813888, 584115552256, 618475290624,
                652835028992, 687194767360, 721554505728, 755914244096,
                790273982464, 824633720832, 858993459200, 893353197568,
                927712935936, 962072674304, 1030792151040, 1099511627776,
                1168231104512, 1236950581248, 1374389534720, 1511828488192,
                1649267441664, 1924145348608, 2199023255552, 3298534883328,
                4398046511104, 5497558138880, 6597069766656]))
        (.splitX (-824633720832)
            (.splitT 3264175144958
                (.splitX (-962072674304)
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 481036337152, 549755813888,
                        618475290624, 687194767360, 824633720832,
                        962072674304, 1099511627776, 1374389534720,
                        1649267441664, 2199023255552]
                        [68719476736, 137438953472, 206158430208, 274877906944, 292057776128,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 446676598784, 481036337152,
                        515396075520, 549755813888, 584115552256,
                        618475290624, 652835028992, 687194767360,
                        755914244096, 824633720832, 893353197568,
                        962072674304, 1030792151040, 1099511627776,
                        1236950581248, 1374389534720, 1649267441664,
                        2199023255552, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656])
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 481036337152, 549755813888,
                        618475290624, 687194767360, 755914244096,
                        824633720832, 962072674304, 1099511627776,
                        1374389534720, 1649267441664, 2199023255552]
                        [68719476736, 137438953472, 206158430208, 240518168576, 274877906944,
                        292057776128, 309237645312, 326417514496,
                        343597383680, 377957122048, 412316860416,
                        446676598784, 481036337152, 515396075520,
                        549755813888, 584115552256, 618475290624,
                        652835028992, 687194767360, 755914244096,
                        824633720832, 893353197568, 962072674304,
                        1030792151040, 1099511627776, 1236950581248,
                        1374389534720, 1649267441664, 2199023255552,
                        3298534883328, 4398046511104, 5497558138880,
                        6597069766656]))
                (.box
                    [34359738368, 68719476736, 103079215104, 120259084288, 137438953472,
                    154618822656, 171798691840, 206158430208,
                    240518168576, 274877906944, 309237645312,
                    343597383680, 377957122048, 412316860416,
                    446676598784, 481036337152, 515396075520,
                    549755813888, 584115552256, 618475290624,
                    687194767360, 755914244096, 824633720832,
                    962072674304, 1099511627776, 1374389534720,
                    1649267441664, 2199023255552]
                    [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                    206158430208, 240518168576, 274877906944,
                    292057776128, 309237645312, 326417514496,
                    343597383680, 360777252864, 377957122048,
                    395136991232, 412316860416, 429496729600,
                    446676598784, 463856467968, 481036337152,
                    515396075520, 549755813888, 584115552256,
                    618475290624, 652835028992, 687194767360,
                    721554505728, 755914244096, 790273982464,
                    824633720832, 858993459200, 893353197568,
                    962072674304, 1030792151040, 1099511627776,
                    1168231104512, 1236950581248, 1374389534720,
                    1511828488192, 1649267441664, 1924145348608,
                    2199023255552, 3298534883328, 4398046511104,
                    5497558138880, 6597069766656]))
            (.splitT 3264175144958
                (.box
                    [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                    206158430208, 240518168576, 274877906944,
                    309237645312, 343597383680, 377957122048,
                    412316860416, 446676598784, 481036337152,
                    549755813888, 618475290624, 687194767360,
                    755914244096, 824633720832, 962072674304,
                    1099511627776, 1374389534720, 1649267441664,
                    2199023255552]
                    [68719476736, 137438953472, 206158430208, 240518168576, 274877906944,
                    292057776128, 309237645312, 326417514496,
                    343597383680, 377957122048, 412316860416,
                    446676598784, 481036337152, 515396075520,
                    549755813888, 584115552256, 618475290624,
                    652835028992, 687194767360, 721554505728,
                    755914244096, 824633720832, 893353197568,
                    962072674304, 1030792151040, 1099511627776,
                    1168231104512, 1236950581248, 1374389534720,
                    1511828488192, 1649267441664, 1924145348608,
                    2199023255552, 3298534883328, 4398046511104,
                    5497558138880, 6597069766656])
                (.box
                    [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                    206158430208, 240518168576, 274877906944,
                    309237645312, 343597383680, 377957122048,
                    412316860416, 446676598784, 481036337152,
                    515396075520, 549755813888, 618475290624,
                    687194767360, 755914244096, 824633720832,
                    962072674304, 1099511627776, 1374389534720,
                    1649267441664, 2199023255552]
                    [68719476736, 103079215104, 137438953472, 171798691840, 206158430208,
                    240518168576, 274877906944, 292057776128,
                    309237645312, 326417514496, 343597383680,
                    360777252864, 377957122048, 395136991232,
                    412316860416, 429496729600, 446676598784,
                    481036337152, 515396075520, 549755813888,
                    584115552256, 618475290624, 652835028992,
                    687194767360, 721554505728, 755914244096,
                    790273982464, 824633720832, 858993459200,
                    893353197568, 962072674304, 1030792151040,
                    1099511627776, 1168231104512, 1236950581248,
                    1374389534720, 1511828488192, 1649267441664,
                    1924145348608, 2199023255552, 3298534883328,
                    4398046511104, 5497558138880, 6597069766656]))))

private theorem centralTreeLRLLLL_ok :
        verify central 3078632557772 3326022674021 (-1099511627776) (-549755813888)
            centralTreeLRLLLL = true := by
    decide +kernel

private def centralTreeLRLLLR : Cert :=
    (.box
        [34359738368, 68719476736, 103079215104, 120259084288, 137438953472, 171798691840,
        206158430208, 240518168576, 274877906944, 309237645312, 343597383680,
        377957122048, 412316860416, 446676598784, 481036337152, 515396075520,
        549755813888, 584115552256, 618475290624, 687194767360, 755914244096,
        824633720832, 893353197568, 962072674304, 1099511627776, 1236950581248,
        1374389534720, 1649267441664, 2199023255552]
        [68719476736, 103079215104, 137438953472, 171798691840, 206158430208, 240518168576,
        257698037760, 274877906944, 292057776128, 309237645312, 326417514496,
        343597383680, 360777252864, 377957122048, 395136991232, 412316860416,
        429496729600, 446676598784, 463856467968, 481036337152, 498216206336,
        515396075520, 549755813888, 584115552256, 618475290624, 652835028992,
        687194767360, 721554505728, 755914244096, 790273982464, 824633720832,
        858993459200, 893353197568, 927712935936, 962072674304, 996432412672,
        1030792151040, 1099511627776, 1168231104512, 1236950581248, 1305670057984,
        1374389534720, 1443109011456, 1511828488192, 1649267441664, 1786706395136,
        1924145348608, 2199023255552, 2748779069440, 3298534883328, 4398046511104,
        5497558138880, 6597069766656])

private theorem centralTreeLRLLLR_ok :
        verify central 3078632557772 3326022674021 (-549755813888) 0
            centralTreeLRLLLR = true := by
    decide +kernel

private def centralTreeLRLLL : Cert := .splitX (-549755813888) centralTreeLRLLLL centralTreeLRLLLR

private theorem centralTreeLRLLL_ok :
        verify central 3078632557772 3326022674021 (-1099511627776) 0
            centralTreeLRLLL = true := by
    rw [centralTreeLRLLL, verify, centralTreeLRLLLL_ok, centralTreeLRLLLR_ok, Bool.and_self]

private def centralTreeLRLLR : Cert :=
    (.splitX (-549755813888)
        (.splitT 3449717732146
            (.splitX (-824633720832)
                (.splitT 3387870203083
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 446676598784, 481036337152,
                        549755813888, 618475290624, 687194767360,
                        824633720832, 962072674304, 1099511627776,
                        1374389534720, 1649267441664, 2199023255552]
                        [68719476736, 137438953472, 206158430208, 274877906944, 292057776128,
                        309237645312, 326417514496, 343597383680,
                        377957122048, 412316860416, 446676598784,
                        481036337152, 515396075520, 549755813888,
                        584115552256, 618475290624, 652835028992,
                        687194767360, 755914244096, 824633720832,
                        893353197568, 962072674304, 1030792151040,
                        1099511627776, 1236950581248, 1374389534720,
                        1649267441664, 2199023255552, 3298534883328,
                        4398046511104, 5497558138880, 6597069766656])
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 412316860416,
                        481036337152, 549755813888, 618475290624,
                        687194767360, 824633720832, 1099511627776,
                        2199023255552]
                        [68719476736, 137438953472, 206158430208, 274877906944, 309237645312,
                        343597383680, 377957122048, 412316860416,
                        446676598784, 481036337152, 515396075520,
                        549755813888, 618475290624, 687194767360,
                        755914244096, 824633720832, 893353197568,
                        962072674304, 1099511627776, 1236950581248,
                        1374389534720, 1649267441664, 2199023255552,
                        3298534883328, 4398046511104, 5497558138880,
                        6597069766656]))
                (.box
                    [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                    103079215104, 120259084288, 137438953472,
                    154618822656, 171798691840, 188978561024,
                    206158430208, 223338299392, 240518168576,
                    257698037760, 274877906944, 292057776128,
                    309237645312, 343597383680, 377957122048,
                    412316860416, 446676598784, 481036337152,
                    515396075520, 549755813888, 584115552256,
                    618475290624, 687194767360, 755914244096,
                    824633720832, 893353197568, 962072674304,
                    1099511627776, 1236950581248, 1374389534720,
                    1649267441664, 2199023255552]
                    [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                    206158430208, 240518168576, 274877906944,
                    292057776128, 309237645312, 326417514496,
                    343597383680, 360777252864, 377957122048,
                    395136991232, 412316860416, 429496729600,
                    446676598784, 463856467968, 481036337152,
                    498216206336, 515396075520, 532575944704,
                    549755813888, 566935683072, 584115552256,
                    601295421440, 618475290624, 652835028992,
                    687194767360, 721554505728, 755914244096,
                    790273982464, 824633720832, 858993459200,
                    893353197568, 927712935936, 962072674304,
                    996432412672, 1030792151040, 1099511627776,
                    1168231104512, 1236950581248, 1305670057984,
                    1374389534720, 1511828488192, 1649267441664,
                    1924145348608, 2199023255552, 3298534883328,
                    4398046511104, 5497558138880, 6597069766656]))
            (.splitX (-824633720832)
                (.box
                    [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                    206158430208, 240518168576, 274877906944,
                    309237645312, 343597383680, 377957122048,
                    412316860416, 481036337152, 549755813888,
                    618475290624, 687194767360, 824633720832,
                    962072674304, 1099511627776, 1649267441664,
                    2199023255552]
                    [68719476736, 137438953472, 206158430208, 274877906944, 292057776128,
                    309237645312, 326417514496, 343597383680,
                    377957122048, 412316860416, 446676598784,
                    481036337152, 515396075520, 549755813888,
                    584115552256, 618475290624, 652835028992,
                    687194767360, 721554505728, 755914244096,
                    824633720832, 893353197568, 962072674304,
                    1030792151040, 1099511627776, 1236950581248,
                    1374389534720, 1649267441664, 2199023255552,
                    3298534883328, 4398046511104, 5497558138880,
                    6597069766656])
                (.box
                    [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                    206158430208, 240518168576, 274877906944,
                    309237645312, 343597383680, 412316860416,
                    481036337152, 549755813888, 618475290624,
                    687194767360, 824633720832, 962072674304,
                    1099511627776, 1649267441664, 2199023255552]
                    [68719476736, 137438953472, 206158430208, 274877906944, 309237645312,
                    343597383680, 377957122048, 412316860416,
                    446676598784, 481036337152, 515396075520,
                    549755813888, 584115552256, 618475290624,
                    652835028992, 687194767360, 755914244096,
                    824633720832, 893353197568, 962072674304,
                    1030792151040, 1099511627776, 1236950581248,
                    1374389534720, 1511828488192, 1649267441664,
                    1924145348608, 2199023255552, 3298534883328,
                    4398046511104, 5497558138880, 6597069766656])))
        (.splitT 3449717732146
            (.box
                [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                206158430208, 240518168576, 274877906944, 309237645312,
                343597383680, 377957122048, 412316860416, 481036337152,
                549755813888, 618475290624, 687194767360, 824633720832,
                962072674304, 1099511627776, 1649267441664, 2199023255552]
                [68719476736, 137438953472, 206158430208, 240518168576, 257698037760,
                274877906944, 309237645312, 343597383680, 377957122048,
                412316860416, 446676598784, 481036337152, 515396075520,
                549755813888, 584115552256, 618475290624, 652835028992,
                687194767360, 721554505728, 755914244096, 790273982464,
                824633720832, 893353197568, 962072674304, 1030792151040,
                1099511627776, 1168231104512, 1236950581248, 1305670057984,
                1374389534720, 1511828488192, 1649267441664, 1924145348608,
                2199023255552, 3298534883328, 4398046511104, 5497558138880,
                6597069766656])
            (.box
                [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                103079215104, 120259084288, 137438953472, 154618822656,
                171798691840, 188978561024, 206158430208, 223338299392,
                240518168576, 274877906944, 309237645312, 343597383680,
                377957122048, 412316860416, 446676598784, 481036337152,
                515396075520, 549755813888, 618475290624, 687194767360,
                755914244096, 824633720832, 962072674304, 1099511627776,
                1374389534720, 1649267441664, 2199023255552]
                [68719476736, 137438953472, 171798691840, 206158430208, 240518168576,
                257698037760, 266287972352, 274877906944, 292057776128,
                309237645312, 326417514496, 343597383680, 360777252864,
                377957122048, 395136991232, 412316860416, 429496729600,
                446676598784, 463856467968, 481036337152, 498216206336,
                515396075520, 532575944704, 549755813888, 566935683072,
                584115552256, 601295421440, 618475290624, 652835028992,
                687194767360, 721554505728, 755914244096, 790273982464,
                824633720832, 858993459200, 893353197568, 927712935936,
                962072674304, 996432412672, 1030792151040, 1065151889408,
                1099511627776, 1168231104512, 1236950581248, 1305670057984,
                1374389534720, 1443109011456, 1511828488192, 1649267441664,
                1786706395136, 1924145348608, 2199023255552, 2748779069440,
                3298534883328, 4398046511104, 5497558138880, 6597069766656])))

private theorem centralTreeLRLLR_ok :
        verify central 3326022674021 3573412790271 (-1099511627776) 0
            centralTreeLRLLR = true := by
    decide +kernel

private def centralTreeLRLL : Cert := .splitT 3326022674021 centralTreeLRLLL centralTreeLRLLR

private theorem centralTreeLRLL_ok :
        verify central 3078632557772 3573412790271 (-1099511627776) 0
            centralTreeLRLL = true := by
    rw [centralTreeLRLL, verify, centralTreeLRLLL_ok, centralTreeLRLLR_ok, Bool.and_self]

private def centralTreeLRLR : Cert :=
    (.box
        [68719476736, 137438953472, 206158430208, 274877906944, 343597383680, 412316860416,
        549755813888, 687194767360, 824633720832, 1099511627776, 2199023255552]
        [137438953472, 206158430208, 240518168576, 274877906944, 343597383680, 412316860416,
        481036337152, 549755813888, 618475290624, 687194767360, 755914244096,
        824633720832, 893353197568, 962072674304, 1099511627776, 1236950581248,
        1374389534720, 1649267441664, 1924145348608, 2199023255552, 3298534883328,
        4398046511104, 5497558138880, 6597069766656])

private theorem centralTreeLRLR_ok :
        verify central 3078632557772 3573412790271 0 1099511627776
            centralTreeLRLR = true := by
    decide +kernel

private def centralTreeLRL : Cert := .splitX 0 centralTreeLRLL centralTreeLRLR

private theorem centralTreeLRL_ok :
        verify central 3078632557772 3573412790271 (-1099511627776) 1099511627776
            centralTreeLRL = true := by
    rw [centralTreeLRL, verify, centralTreeLRLL_ok, centralTreeLRLR_ok, Bool.and_self]

private def centralTreeLRR : Cert :=
    (.splitX 0
        (.splitT 3820802906521
            (.splitX (-549755813888)
                (.splitT 3697107848396
                    (.splitX (-824633720832)
                        (.box
                            [68719476736, 103079215104, 137438953472, 171798691840,
                            206158430208, 274877906944,
                            343597383680, 412316860416,
                            481036337152, 549755813888,
                            687194767360, 824633720832,
                            1099511627776, 2199023255552]
                            [68719476736, 137438953472, 206158430208, 274877906944,
                            309237645312, 343597383680,
                            377957122048, 412316860416,
                            446676598784, 481036337152,
                            549755813888, 618475290624,
                            687194767360, 755914244096,
                            824633720832, 962072674304,
                            1099511627776, 1236950581248,
                            1374389534720, 1649267441664,
                            2199023255552, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656])
                        (.box
                            [68719476736, 103079215104, 137438953472, 206158430208,
                            274877906944, 343597383680,
                            412316860416, 481036337152,
                            549755813888, 687194767360,
                            824633720832, 1099511627776,
                            2199023255552]
                            [137438953472, 206158430208, 274877906944, 309237645312,
                            343597383680, 377957122048,
                            412316860416, 446676598784,
                            481036337152, 549755813888,
                            618475290624, 687194767360,
                            755914244096, 824633720832,
                            893353197568, 962072674304,
                            1099511627776, 1236950581248,
                            1374389534720, 1649267441664,
                            2199023255552, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656]))
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 446676598784, 481036337152,
                        549755813888, 618475290624, 687194767360,
                        755914244096, 824633720832, 962072674304,
                        1099511627776, 1649267441664, 2199023255552]
                        [68719476736, 137438953472, 171798691840, 206158430208, 240518168576,
                        274877906944, 292057776128, 309237645312,
                        326417514496, 343597383680, 360777252864,
                        377957122048, 395136991232, 412316860416,
                        429496729600, 446676598784, 463856467968,
                        481036337152, 515396075520, 549755813888,
                        584115552256, 618475290624, 652835028992,
                        687194767360, 721554505728, 755914244096,
                        790273982464, 824633720832, 893353197568,
                        962072674304, 1030792151040, 1099511627776,
                        1168231104512, 1236950581248, 1374389534720,
                        1511828488192, 1649267441664, 1924145348608,
                        2199023255552, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656]))
                (.splitT 3697107848396
                    (.box
                        [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                        103079215104, 120259084288, 137438953472,
                        154618822656, 171798691840, 188978561024,
                        206158430208, 223338299392, 240518168576,
                        257698037760, 274877906944, 292057776128,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 446676598784, 481036337152,
                        515396075520, 549755813888, 584115552256,
                        618475290624, 687194767360, 755914244096,
                        824633720832, 962072674304, 1099511627776,
                        1374389534720, 1649267441664, 2199023255552]
                        [68719476736, 103079215104, 137438953472, 171798691840, 206158430208,
                        240518168576, 257698037760, 266287972352,
                        270582939648, 274877906944, 292057776128,
                        309237645312, 326417514496, 343597383680,
                        360777252864, 377957122048, 395136991232,
                        412316860416, 429496729600, 446676598784,
                        463856467968, 481036337152, 498216206336,
                        515396075520, 532575944704, 549755813888,
                        566935683072, 584115552256, 601295421440,
                        618475290624, 635655159808, 652835028992,
                        670014898176, 687194767360, 721554505728,
                        755914244096, 790273982464, 824633720832,
                        858993459200, 893353197568, 927712935936,
                        962072674304, 996432412672, 1030792151040,
                        1065151889408, 1099511627776, 1133871366144,
                        1168231104512, 1236950581248, 1305670057984,
                        1374389534720, 1443109011456, 1511828488192,
                        1580547964928, 1649267441664, 1786706395136,
                        1924145348608, 2061584302080, 2199023255552,
                        2473901162496, 2748779069440, 3298534883328,
                        4398046511104, 5497558138880, 6597069766656])
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 412316860416,
                        481036337152, 549755813888, 618475290624,
                        687194767360, 824633720832, 1099511627776,
                        2199023255552]
                        [68719476736, 137438953472, 206158430208, 240518168576, 257698037760,
                        274877906944, 309237645312, 343597383680,
                        377957122048, 412316860416, 446676598784,
                        481036337152, 515396075520, 549755813888,
                        584115552256, 618475290624, 652835028992,
                        687194767360, 721554505728, 755914244096,
                        790273982464, 824633720832, 893353197568,
                        962072674304, 1030792151040, 1099511627776,
                        1168231104512, 1236950581248, 1305670057984,
                        1374389534720, 1511828488192, 1649267441664,
                        1786706395136, 1924145348608, 2199023255552,
                        2748779069440, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656])))
            (.splitX (-549755813888)
                (.splitT 3944497964646
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 412316860416,
                        481036337152, 549755813888, 687194767360,
                        824633720832, 1099511627776, 2199023255552]
                        [68719476736, 137438953472, 206158430208, 274877906944, 309237645312,
                        343597383680, 377957122048, 412316860416,
                        446676598784, 481036337152, 515396075520,
                        549755813888, 584115552256, 618475290624,
                        687194767360, 755914244096, 824633720832,
                        893353197568, 962072674304, 1099511627776,
                        1236950581248, 1374389534720, 1649267441664,
                        2199023255552, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656])
                    (.box
                        [68719476736, 137438953472, 206158430208, 274877906944, 343597383680,
                        412316860416, 481036337152, 549755813888,
                        687194767360, 824633720832, 1099511627776,
                        2199023255552]
                        [137438953472, 206158430208, 274877906944, 309237645312, 343597383680,
                        377957122048, 412316860416, 446676598784,
                        481036337152, 549755813888, 618475290624,
                        687194767360, 755914244096, 824633720832,
                        962072674304, 1099511627776, 1236950581248,
                        1374389534720, 1649267441664, 2199023255552,
                        3298534883328, 4398046511104, 5497558138880,
                        6597069766656]))
                (.box
                    [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                    103079215104, 120259084288, 137438953472,
                    154618822656, 171798691840, 188978561024,
                    206158430208, 240518168576, 274877906944,
                    309237645312, 343597383680, 377957122048,
                    412316860416, 446676598784, 481036337152,
                    515396075520, 549755813888, 618475290624,
                    687194767360, 755914244096, 824633720832,
                    962072674304, 1099511627776, 1649267441664,
                    2199023255552]
                    [68719476736, 137438953472, 171798691840, 206158430208, 240518168576,
                    257698037760, 266287972352, 270582939648,
                    274877906944, 292057776128, 309237645312,
                    326417514496, 343597383680, 360777252864,
                    377957122048, 395136991232, 412316860416,
                    429496729600, 446676598784, 463856467968,
                    481036337152, 498216206336, 515396075520,
                    532575944704, 549755813888, 566935683072,
                    584115552256, 601295421440, 618475290624,
                    652835028992, 687194767360, 721554505728,
                    755914244096, 790273982464, 824633720832,
                    858993459200, 893353197568, 927712935936,
                    962072674304, 996432412672, 1030792151040,
                    1065151889408, 1099511627776, 1133871366144,
                    1168231104512, 1236950581248, 1305670057984,
                    1374389534720, 1443109011456, 1511828488192,
                    1580547964928, 1649267441664, 1786706395136,
                    1924145348608, 2199023255552, 2473901162496,
                    2748779069440, 3298534883328, 4398046511104,
                    5497558138880, 6597069766656])))
        (.box
            [17179869184, 34359738368, 51539607552, 68719476736, 85899345920, 103079215104,
            120259084288, 137438953472, 171798691840, 206158430208, 240518168576,
            274877906944, 309237645312, 343597383680, 377957122048, 412316860416,
            446676598784, 481036337152, 549755813888, 618475290624, 687194767360,
            755914244096, 824633720832, 962072674304, 1099511627776,
            1649267441664, 2199023255552]
            [68719476736, 137438953472, 206158430208, 240518168576, 257698037760,
            266287972352, 270582939648, 274877906944, 309237645312, 326417514496,
            343597383680, 377957122048, 412316860416, 446676598784, 481036337152,
            515396075520, 549755813888, 584115552256, 618475290624, 652835028992,
            687194767360, 721554505728, 755914244096, 790273982464, 824633720832,
            858993459200, 893353197568, 927712935936, 962072674304, 996432412672,
            1030792151040, 1065151889408, 1099511627776, 1133871366144,
            1168231104512, 1202590842880, 1236950581248, 1305670057984,
            1374389534720, 1443109011456, 1511828488192, 1580547964928,
            1649267441664, 1717986918400, 1786706395136, 1924145348608,
            2061584302080, 2199023255552, 2473901162496, 2748779069440,
            3298534883328, 4398046511104, 5497558138880, 6597069766656]))

private theorem centralTreeLRR_ok :
        verify central 3573412790271 4068193022771 (-1099511627776) 1099511627776
            centralTreeLRR = true := by
    decide +kernel

private def centralTreeLR : Cert := .splitT 3573412790271 centralTreeLRL centralTreeLRR

private theorem centralTreeLR_ok :
        verify central 3078632557772 4068193022771 (-1099511627776) 1099511627776
            centralTreeLR = true := by
    rw [centralTreeLR, verify, centralTreeLRL_ok, centralTreeLRR_ok, Bool.and_self]

private def centralTreeL : Cert := .splitT 3078632557772 centralTreeLL centralTreeLR

private theorem centralTreeL_ok :
        verify central 2089072092774 4068193022771 (-1099511627776) 1099511627776
            centralTreeL = true := by
    rw [centralTreeL, verify, centralTreeLL_ok, centralTreeLR_ok, Bool.and_self]

private def centralTreeR : Cert :=
    (.splitT 5057753487769
        (.splitT 4562973255270
            (.splitX 0
                (.splitT 4315583139020
                    (.splitX (-549755813888)
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            171798691840, 206158430208,
                            240518168576, 274877906944,
                            309237645312, 343597383680,
                            412316860416, 481036337152,
                            549755813888, 687194767360,
                            824633720832, 1099511627776,
                            2199023255552]
                            [68719476736, 137438953472, 206158430208, 274877906944,
                            309237645312, 343597383680,
                            377957122048, 412316860416,
                            446676598784, 481036337152,
                            515396075520, 549755813888,
                            584115552256, 618475290624,
                            687194767360, 755914244096,
                            824633720832, 893353197568,
                            962072674304, 1030792151040,
                            1099511627776, 1236950581248,
                            1374389534720, 1649267441664,
                            2199023255552, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656])
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            206158430208, 274877906944,
                            343597383680, 412316860416,
                            549755813888, 687194767360,
                            824633720832, 1099511627776,
                            2199023255552]
                            [137438953472, 206158430208, 240518168576, 274877906944,
                            309237645312, 343597383680,
                            377957122048, 412316860416,
                            446676598784, 481036337152,
                            515396075520, 549755813888,
                            618475290624, 687194767360,
                            755914244096, 824633720832,
                            893353197568, 962072674304,
                            1030792151040, 1099511627776,
                            1236950581248, 1374389534720,
                            1511828488192, 1649267441664,
                            1924145348608, 2199023255552,
                            3298534883328, 4398046511104,
                            5497558138880, 6597069766656]))
                    (.splitX (-549755813888)
                        (.box
                            [68719476736, 137438953472, 206158430208, 274877906944,
                            343597383680, 412316860416,
                            549755813888, 824633720832,
                            1099511627776, 2199023255552]
                            [137438953472, 274877906944, 309237645312, 343597383680,
                            377957122048, 412316860416,
                            481036337152, 549755813888,
                            618475290624, 687194767360,
                            755914244096, 824633720832,
                            962072674304, 1099511627776,
                            1236950581248, 1374389534720,
                            1649267441664, 2199023255552,
                            3298534883328, 4398046511104,
                            5497558138880, 6597069766656])
                        (.box
                            [68719476736, 137438953472, 206158430208, 274877906944,
                            343597383680, 412316860416,
                            549755813888, 824633720832,
                            1099511627776, 2199023255552]
                            [137438953472, 206158430208, 274877906944, 343597383680,
                            412316860416, 481036337152,
                            549755813888, 618475290624,
                            687194767360, 755914244096,
                            824633720832, 962072674304,
                            1099511627776, 1236950581248,
                            1374389534720, 1649267441664,
                            2199023255552, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656])))
                (.splitT 4315583139020
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 481036337152, 549755813888,
                        618475290624, 687194767360, 824633720832,
                        1099511627776, 2199023255552]
                        [137438953472, 206158430208, 240518168576, 257698037760, 266287972352,
                        274877906944, 343597383680, 377957122048,
                        412316860416, 446676598784, 481036337152,
                        515396075520, 549755813888, 584115552256,
                        618475290624, 652835028992, 687194767360,
                        721554505728, 755914244096, 790273982464,
                        824633720832, 858993459200, 893353197568,
                        927712935936, 962072674304, 996432412672,
                        1030792151040, 1065151889408, 1099511627776,
                        1168231104512, 1236950581248, 1305670057984,
                        1374389534720, 1443109011456, 1511828488192,
                        1580547964928, 1649267441664, 1717986918400,
                        1786706395136, 1924145348608, 2061584302080,
                        2199023255552, 2473901162496, 2748779069440,
                        3298534883328, 4398046511104, 5497558138880,
                        6597069766656])
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 412316860416,
                        481036337152, 549755813888, 618475290624,
                        687194767360, 824633720832, 1099511627776,
                        2199023255552]
                        [137438953472, 206158430208, 240518168576, 257698037760, 274877906944,
                        343597383680, 412316860416, 446676598784,
                        481036337152, 515396075520, 549755813888,
                        584115552256, 618475290624, 652835028992,
                        687194767360, 721554505728, 755914244096,
                        790273982464, 824633720832, 858993459200,
                        893353197568, 927712935936, 962072674304,
                        996432412672, 1030792151040, 1065151889408,
                        1099511627776, 1168231104512, 1236950581248,
                        1305670057984, 1374389534720, 1443109011456,
                        1511828488192, 1580547964928, 1649267441664,
                        1717986918400, 1786706395136, 1924145348608,
                        2061584302080, 2199023255552, 2473901162496,
                        2748779069440, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656])))
            (.splitX 0
                (.splitT 4810363371519
                    (.splitX (-549755813888)
                        (.box
                            [68719476736, 137438953472, 206158430208, 274877906944,
                            412316860416, 549755813888,
                            1099511627776, 2199023255552]
                            [137438953472, 274877906944, 343597383680, 412316860416,
                            481036337152, 549755813888,
                            687194767360, 824633720832,
                            962072674304, 1099511627776,
                            1374389534720, 1649267441664,
                            2199023255552, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656])
                        (.box
                            [68719476736, 137438953472, 274877906944, 412316860416,
                            549755813888, 1099511627776,
                            2199023255552]
                            [137438953472, 274877906944, 343597383680, 412316860416,
                            481036337152, 549755813888,
                            618475290624, 687194767360,
                            824633720832, 962072674304,
                            1099511627776, 1374389534720,
                            1649267441664, 2199023255552,
                            3298534883328, 4398046511104,
                            5497558138880, 6597069766656]))
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 412316860416,
                        481036337152, 549755813888, 687194767360,
                        824633720832, 1099511627776, 2199023255552]
                        [68719476736, 137438953472, 206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 446676598784, 481036337152,
                        515396075520, 549755813888, 584115552256,
                        618475290624, 652835028992, 687194767360,
                        721554505728, 755914244096, 824633720832,
                        893353197568, 962072674304, 1030792151040,
                        1099511627776, 1168231104512, 1236950581248,
                        1374389534720, 1511828488192, 1649267441664,
                        1924145348608, 2199023255552, 2748779069440,
                        3298534883328, 4398046511104, 5497558138880,
                        6597069766656]))
                (.splitT 4810363371519
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 481036337152, 549755813888,
                        618475290624, 687194767360, 824633720832,
                        1099511627776, 2199023255552]
                        [137438953472, 206158430208, 240518168576, 257698037760, 274877906944,
                        343597383680, 412316860416, 446676598784,
                        481036337152, 515396075520, 549755813888,
                        584115552256, 618475290624, 652835028992,
                        687194767360, 721554505728, 755914244096,
                        790273982464, 824633720832, 858993459200,
                        893353197568, 927712935936, 962072674304,
                        996432412672, 1030792151040, 1065151889408,
                        1099511627776, 1133871366144, 1168231104512,
                        1236950581248, 1305670057984, 1374389534720,
                        1443109011456, 1511828488192, 1580547964928,
                        1649267441664, 1717986918400, 1786706395136,
                        1855425871872, 1924145348608, 2061584302080,
                        2199023255552, 2336462209024, 2473901162496,
                        2748779069440, 3023656976384, 3298534883328,
                        4398046511104, 5497558138880, 6597069766656])
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 206158430208,
                        274877906944, 343597383680, 412316860416,
                        549755813888, 824633720832, 1099511627776,
                        2199023255552]
                        [137438953472, 206158430208, 274877906944, 412316860416, 481036337152,
                        549755813888, 618475290624, 687194767360,
                        755914244096, 824633720832, 893353197568,
                        962072674304, 1030792151040, 1099511627776,
                        1168231104512, 1236950581248, 1305670057984,
                        1374389534720, 1443109011456, 1511828488192,
                        1649267441664, 1786706395136, 1924145348608,
                        2061584302080, 2199023255552, 2473901162496,
                        2748779069440, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656]))))
        (.splitT 5552533720268
            (.splitX 0
                (.splitT 5305143604018
                    (.box
                        [34359738368, 68719476736, 103079215104, 137438953472, 206158430208,
                        274877906944, 343597383680, 412316860416,
                        549755813888, 1099511627776, 2199023255552]
                        [137438953472, 206158430208, 274877906944, 309237645312, 343597383680,
                        377957122048, 412316860416, 446676598784,
                        481036337152, 549755813888, 618475290624,
                        687194767360, 755914244096, 824633720832,
                        893353197568, 962072674304, 1099511627776,
                        1236950581248, 1374389534720, 1649267441664,
                        2199023255552, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656])
                    (.box
                        [68719476736, 137438953472, 206158430208, 274877906944, 412316860416,
                        549755813888, 1099511627776, 2199023255552]
                        [137438953472, 274877906944, 309237645312, 343597383680, 412316860416,
                        481036337152, 549755813888, 618475290624,
                        687194767360, 755914244096, 824633720832,
                        962072674304, 1099511627776, 1236950581248,
                        1374389534720, 1649267441664, 2199023255552,
                        3298534883328, 4398046511104, 5497558138880,
                        6597069766656]))
                (.box
                    [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                    206158430208, 240518168576, 274877906944,
                    343597383680, 412316860416, 481036337152,
                    549755813888, 687194767360, 824633720832,
                    1099511627776, 2199023255552]
                    [137438953472, 206158430208, 240518168576, 257698037760, 274877906944,
                    343597383680, 412316860416, 446676598784,
                    481036337152, 515396075520, 549755813888,
                    584115552256, 618475290624, 652835028992,
                    687194767360, 721554505728, 755914244096,
                    790273982464, 824633720832, 858993459200,
                    893353197568, 927712935936, 962072674304,
                    996432412672, 1030792151040, 1099511627776,
                    1168231104512, 1236950581248, 1305670057984,
                    1374389534720, 1443109011456, 1511828488192,
                    1580547964928, 1649267441664, 1717986918400,
                    1786706395136, 1924145348608, 2061584302080,
                    2199023255552, 2336462209024, 2473901162496,
                    2748779069440, 3023656976384, 3298534883328,
                    4398046511104, 5497558138880, 6597069766656]))
            (.splitX 0
                (.box
                    [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                    206158430208, 274877906944, 343597383680,
                    412316860416, 549755813888, 1099511627776,
                    2199023255552]
                    [137438953472, 206158430208, 274877906944, 309237645312, 343597383680,
                    377957122048, 412316860416, 446676598784,
                    481036337152, 515396075520, 549755813888,
                    618475290624, 687194767360, 755914244096,
                    824633720832, 893353197568, 962072674304,
                    1099511627776, 1236950581248, 1374389534720,
                    1649267441664, 1924145348608, 2199023255552,
                    3298534883328, 4398046511104, 5497558138880,
                    6597069766656])
                (.box
                    [68719476736, 137438953472, 274877906944, 412316860416, 549755813888,
                    1099511627776, 2199023255552]
                    [274877906944, 412316860416, 481036337152, 549755813888, 618475290624,
                    687194767360, 755914244096, 824633720832,
                    962072674304, 1099511627776, 1236950581248,
                    1374389534720, 1511828488192, 1649267441664,
                    1924145348608, 2199023255552, 2748779069440,
                    3298534883328, 4398046511104, 5497558138880,
                    6597069766656]))))

private theorem centralTreeR_ok :
        verify central 4068193022771 6047313952768 (-1099511627776) 1099511627776
            centralTreeR = true := by
    decide +kernel

private def centralTree : Cert := .splitT 4068193022771 centralTreeL centralTreeR

private theorem centralTree_ok :
        verify central 2089072092774 6047313952768 (-1099511627776) 1099511627776
            centralTree = true := by
    rw [centralTree, verify, centralTreeL_ok, centralTreeR_ok, Bool.and_self]

private def earlierTreeL : Cert :=
    (.splitT 4810363371520
        (.box
            [68719476736, 137438953472, 206158430208, 274877906944, 412316860416,
            549755813888, 1099511627776, 2199023255552]
            [137438953472, 274877906944, 343597383680, 412316860416, 481036337152,
            549755813888, 687194767360, 824633720832, 962072674304, 1099511627776,
            1374389534720, 1649267441664, 2199023255552, 3298534883328,
            4398046511104, 5497558138880, 6597069766656])
        (.splitT 5291399708672
            (.box
                [68719476736, 137438953472, 206158430208, 274877906944, 412316860416,
                549755813888, 1099511627776, 2199023255552]
                [137438953472, 206158430208, 274877906944, 343597383680, 412316860416,
                481036337152, 549755813888, 687194767360, 824633720832,
                962072674304, 1099511627776, 1374389534720, 1649267441664,
                2199023255552, 3298534883328, 4398046511104, 5497558138880,
                6597069766656])
            (.box
                [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                206158430208, 274877906944, 343597383680, 412316860416,
                549755813888, 1099511627776, 2199023255552]
                [137438953472, 206158430208, 240518168576, 257698037760, 274877906944,
                309237645312, 343597383680, 377957122048, 412316860416,
                446676598784, 481036337152, 549755813888, 618475290624,
                687194767360, 755914244096, 824633720832, 893353197568,
                962072674304, 1030792151040, 1099511627776, 1236950581248,
                1374389534720, 1511828488192, 1649267441664, 1924145348608,
                2199023255552, 2748779069440, 3298534883328, 4398046511104,
                5497558138880, 6597069766656])))

private theorem earlierTreeL_ok :
        verify earlier 3848290697216 5772436045824 (-452998790644) 452998790644
            earlierTreeL = true := by
    decide +kernel

private def earlierTreeRL : Cert :=
    (.splitT 6253472382976
        (.splitT 6012954214400
            (.box
                [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                206158430208, 274877906944, 343597383680, 412316860416,
                549755813888, 1099511627776, 2199023255552]
                [137438953472, 206158430208, 240518168576, 257698037760, 274877906944,
                343597383680, 377957122048, 412316860416, 446676598784,
                481036337152, 515396075520, 549755813888, 584115552256,
                618475290624, 652835028992, 687194767360, 755914244096,
                824633720832, 893353197568, 962072674304, 1030792151040,
                1099511627776, 1168231104512, 1236950581248, 1374389534720,
                1511828488192, 1649267441664, 1786706395136, 1924145348608,
                2199023255552, 2473901162496, 2748779069440, 3298534883328,
                4398046511104, 5497558138880, 6597069766656])
            (.box
                [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                103079215104, 120259084288, 137438953472, 154618822656,
                171798691840, 188978561024, 206158430208, 223338299392,
                240518168576, 274877906944, 309237645312, 343597383680,
                377957122048, 412316860416, 481036337152, 549755813888,
                687194767360, 824633720832, 1099511627776, 2199023255552]
                [68719476736, 137438953472, 206158430208, 240518168576, 257698037760,
                266287972352, 270582939648, 274877906944, 309237645312,
                326417514496, 343597383680, 360777252864, 377957122048,
                395136991232, 412316860416, 429496729600, 446676598784,
                463856467968, 481036337152, 498216206336, 515396075520,
                532575944704, 549755813888, 566935683072, 584115552256,
                601295421440, 618475290624, 635655159808, 652835028992,
                670014898176, 687194767360, 704374636544, 721554505728,
                755914244096, 790273982464, 824633720832, 858993459200,
                893353197568, 927712935936, 962072674304, 996432412672,
                1030792151040, 1065151889408, 1099511627776, 1133871366144,
                1168231104512, 1202590842880, 1236950581248, 1271310319616,
                1305670057984, 1340029796352, 1374389534720, 1443109011456,
                1511828488192, 1580547964928, 1649267441664, 1717986918400,
                1786706395136, 1855425871872, 1924145348608, 2061584302080,
                2199023255552, 2336462209024, 2473901162496, 2748779069440,
                3298534883328, 4398046511104, 5497558138880, 6597069766656]))
        (.splitT 6493990551552
            (.splitX 0
                (.splitT 6373731467264
                    (.box
                        [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                        103079215104, 120259084288, 137438953472,
                        154618822656, 171798691840, 188978561024,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 412316860416,
                        481036337152, 549755813888, 687194767360,
                        824633720832, 1099511627776, 2199023255552]
                        [137438953472, 206158430208, 240518168576, 257698037760, 266287972352,
                        274877906944, 309237645312, 326417514496,
                        343597383680, 360777252864, 377957122048,
                        395136991232, 412316860416, 429496729600,
                        446676598784, 463856467968, 481036337152,
                        498216206336, 515396075520, 532575944704,
                        549755813888, 566935683072, 584115552256,
                        601295421440, 618475290624, 652835028992,
                        687194767360, 721554505728, 755914244096,
                        790273982464, 824633720832, 858993459200,
                        893353197568, 927712935936, 962072674304,
                        996432412672, 1030792151040, 1065151889408,
                        1099511627776, 1133871366144, 1168231104512,
                        1202590842880, 1236950581248, 1271310319616,
                        1305670057984, 1374389534720, 1443109011456,
                        1511828488192, 1580547964928, 1649267441664,
                        1717986918400, 1786706395136, 1855425871872,
                        1924145348608, 2061584302080, 2199023255552,
                        2336462209024, 2473901162496, 2748779069440,
                        3298534883328, 4398046511104, 5497558138880,
                        6597069766656])
                    (.splitX (-226499395322)
                        (.box
                            [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                            103079215104, 120259084288,
                            137438953472, 171798691840,
                            206158430208, 240518168576,
                            274877906944, 309237645312,
                            343597383680, 412316860416,
                            481036337152, 549755813888,
                            1099511627776, 2199023255552]
                            [137438953472, 206158430208, 240518168576, 257698037760,
                            274877906944, 309237645312,
                            326417514496, 343597383680,
                            360777252864, 377957122048,
                            395136991232, 412316860416,
                            429496729600, 446676598784,
                            463856467968, 481036337152,
                            515396075520, 549755813888,
                            584115552256, 618475290624,
                            652835028992, 687194767360,
                            721554505728, 755914244096,
                            790273982464, 824633720832,
                            858993459200, 893353197568,
                            927712935936, 962072674304,
                            996432412672, 1030792151040,
                            1065151889408, 1099511627776,
                            1168231104512, 1236950581248,
                            1305670057984, 1374389534720,
                            1443109011456, 1511828488192,
                            1580547964928, 1649267441664,
                            1717986918400, 1786706395136,
                            1924145348608, 2061584302080,
                            2199023255552, 2473901162496,
                            2748779069440, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656])
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            206158430208, 274877906944,
                            412316860416, 549755813888,
                            1099511627776, 2199023255552]
                            [137438953472, 206158430208, 274877906944, 412316860416,
                            481036337152, 549755813888,
                            618475290624, 687194767360,
                            755914244096, 824633720832,
                            893353197568, 962072674304,
                            1030792151040, 1099511627776,
                            1236950581248, 1374389534720,
                            1511828488192, 1649267441664,
                            1786706395136, 1924145348608,
                            2199023255552, 2473901162496,
                            2748779069440, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656])))
                (.box
                    [68719476736, 137438953472, 274877906944, 549755813888, 1099511627776,
                    2199023255552]
                    [274877906944, 412316860416, 549755813888, 687194767360, 824633720832,
                    962072674304, 1099511627776, 1236950581248,
                    1374389534720, 1649267441664, 1924145348608,
                    2199023255552, 2748779069440, 3298534883328,
                    4398046511104, 5497558138880, 6597069766656]))
            (.splitX 0
                (.splitT 6614249635840
                    (.splitX (-226499395322)
                        (.box
                            [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                            103079215104, 120259084288,
                            137438953472, 154618822656,
                            171798691840, 188978561024,
                            206158430208, 223338299392,
                            240518168576, 257698037760,
                            274877906944, 309237645312,
                            343597383680, 377957122048,
                            412316860416, 481036337152,
                            549755813888, 687194767360,
                            824633720832, 1099511627776,
                            2199023255552]
                            [68719476736, 137438953472, 206158430208, 240518168576,
                            257698037760, 266287972352,
                            270582939648, 274877906944,
                            309237645312, 326417514496,
                            343597383680, 360777252864,
                            377957122048, 395136991232,
                            412316860416, 429496729600,
                            446676598784, 463856467968,
                            481036337152, 498216206336,
                            515396075520, 532575944704,
                            549755813888, 566935683072,
                            584115552256, 601295421440,
                            618475290624, 635655159808,
                            652835028992, 670014898176,
                            687194767360, 704374636544,
                            721554505728, 738734374912,
                            755914244096, 773094113280,
                            790273982464, 807453851648,
                            824633720832, 841813590016,
                            858993459200, 876173328384,
                            893353197568, 927712935936,
                            962072674304, 996432412672,
                            1030792151040, 1065151889408,
                            1099511627776, 1133871366144,
                            1168231104512, 1202590842880,
                            1236950581248, 1271310319616,
                            1305670057984, 1340029796352,
                            1374389534720, 1408749273088,
                            1443109011456, 1477468749824,
                            1511828488192, 1580547964928,
                            1649267441664, 1717986918400,
                            1786706395136, 1855425871872,
                            1924145348608, 1992864825344,
                            2061584302080, 2199023255552,
                            2336462209024, 2473901162496,
                            2748779069440, 3023656976384,
                            3298534883328, 3848290697216,
                            4398046511104, 5497558138880,
                            6597069766656])
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            171798691840, 206158430208,
                            274877906944, 343597383680,
                            412316860416, 549755813888,
                            1099511627776, 2199023255552]
                            [137438953472, 206158430208, 274877906944, 343597383680,
                            412316860416, 446676598784,
                            481036337152, 515396075520,
                            549755813888, 618475290624,
                            687194767360, 755914244096,
                            824633720832, 893353197568,
                            962072674304, 1030792151040,
                            1099511627776, 1168231104512,
                            1236950581248, 1305670057984,
                            1374389534720, 1511828488192,
                            1649267441664, 1786706395136,
                            1924145348608, 2199023255552,
                            2473901162496, 2748779069440,
                            3298534883328, 4398046511104,
                            5497558138880, 6597069766656]))
                    (.splitX (-226499395322)
                        (.box
                            [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                            103079215104, 120259084288,
                            137438953472, 171798691840,
                            206158430208, 240518168576,
                            274877906944, 309237645312,
                            343597383680, 412316860416,
                            549755813888, 1099511627776,
                            2199023255552]
                            [137438953472, 206158430208, 240518168576, 257698037760,
                            274877906944, 309237645312,
                            343597383680, 360777252864,
                            377957122048, 395136991232,
                            412316860416, 429496729600,
                            446676598784, 463856467968,
                            481036337152, 515396075520,
                            549755813888, 584115552256,
                            618475290624, 652835028992,
                            687194767360, 721554505728,
                            755914244096, 790273982464,
                            824633720832, 858993459200,
                            893353197568, 927712935936,
                            962072674304, 996432412672,
                            1030792151040, 1065151889408,
                            1099511627776, 1168231104512,
                            1236950581248, 1305670057984,
                            1374389534720, 1443109011456,
                            1511828488192, 1580547964928,
                            1649267441664, 1717986918400,
                            1786706395136, 1924145348608,
                            2061584302080, 2199023255552,
                            2473901162496, 2748779069440,
                            3298534883328, 4398046511104,
                            5497558138880, 6597069766656])
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            171798691840, 206158430208,
                            274877906944, 343597383680,
                            412316860416, 549755813888,
                            1099511627776, 2199023255552]
                            [137438953472, 206158430208, 240518168576, 274877906944,
                            343597383680, 377957122048,
                            412316860416, 446676598784,
                            481036337152, 515396075520,
                            549755813888, 584115552256,
                            618475290624, 652835028992,
                            687194767360, 721554505728,
                            755914244096, 790273982464,
                            824633720832, 893353197568,
                            962072674304, 1030792151040,
                            1099511627776, 1168231104512,
                            1236950581248, 1305670057984,
                            1374389534720, 1443109011456,
                            1511828488192, 1580547964928,
                            1649267441664, 1786706395136,
                            1924145348608, 2061584302080,
                            2199023255552, 2473901162496,
                            2748779069440, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656])))
                (.box
                    [68719476736, 137438953472, 206158430208, 274877906944, 549755813888,
                    1099511627776, 2199023255552]
                    [274877906944, 412316860416, 481036337152, 549755813888, 618475290624,
                    687194767360, 824633720832, 962072674304,
                    1099511627776, 1236950581248, 1374389534720,
                    1511828488192, 1649267441664, 1924145348608,
                    2199023255552, 2473901162496, 2748779069440,
                    3298534883328, 4398046511104, 5497558138880,
                    6597069766656]))))

private theorem earlierTreeRL_ok :
        verify earlier 5772436045824 6734508720128 (-452998790644) 452998790644
            earlierTreeRL = true := by
    decide +kernel

private def earlierTreeRR : Cert :=
    (.splitT 7215545057280
        (.splitT 6975026888704
            (.splitX 0
                (.splitT 6854767804416
                    (.splitX (-226499395322)
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            171798691840, 206158430208,
                            240518168576, 274877906944,
                            343597383680, 412316860416,
                            549755813888, 1099511627776,
                            2199023255552]
                            [137438953472, 206158430208, 240518168576, 274877906944,
                            343597383680, 377957122048,
                            412316860416, 446676598784,
                            481036337152, 515396075520,
                            549755813888, 584115552256,
                            618475290624, 652835028992,
                            687194767360, 721554505728,
                            755914244096, 790273982464,
                            824633720832, 893353197568,
                            962072674304, 1030792151040,
                            1099511627776, 1168231104512,
                            1236950581248, 1305670057984,
                            1374389534720, 1443109011456,
                            1511828488192, 1649267441664,
                            1786706395136, 1924145348608,
                            2061584302080, 2199023255552,
                            2473901162496, 2748779069440,
                            3298534883328, 4398046511104,
                            5497558138880, 6597069766656])
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            206158430208, 274877906944,
                            412316860416, 549755813888,
                            1099511627776, 2199023255552]
                            [137438953472, 206158430208, 274877906944, 343597383680,
                            412316860416, 446676598784,
                            481036337152, 515396075520,
                            549755813888, 618475290624,
                            687194767360, 755914244096,
                            824633720832, 893353197568,
                            962072674304, 1030792151040,
                            1099511627776, 1168231104512,
                            1236950581248, 1305670057984,
                            1374389534720, 1511828488192,
                            1649267441664, 1786706395136,
                            1924145348608, 2061584302080,
                            2199023255552, 2473901162496,
                            2748779069440, 3298534883328,
                            4398046511104, 5497558138880,
                            6597069766656]))
                    (.splitX (-226499395322)
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            206158430208, 274877906944,
                            412316860416, 549755813888,
                            1099511627776, 2199023255552]
                            [137438953472, 206158430208, 240518168576, 274877906944,
                            343597383680, 377957122048,
                            412316860416, 446676598784,
                            481036337152, 515396075520,
                            549755813888, 584115552256,
                            618475290624, 687194767360,
                            755914244096, 824633720832,
                            893353197568, 962072674304,
                            1030792151040, 1099511627776,
                            1168231104512, 1236950581248,
                            1374389534720, 1511828488192,
                            1649267441664, 1786706395136,
                            1924145348608, 2199023255552,
                            2473901162496, 2748779069440,
                            3298534883328, 4398046511104,
                            5497558138880, 6597069766656])
                        (.box
                            [34359738368, 68719476736, 103079215104, 137438953472,
                            206158430208, 274877906944,
                            412316860416, 549755813888,
                            1099511627776, 2199023255552]
                            [137438953472, 274877906944, 412316860416, 481036337152,
                            549755813888, 618475290624,
                            687194767360, 755914244096,
                            824633720832, 893353197568,
                            962072674304, 1030792151040,
                            1099511627776, 1236950581248,
                            1374389534720, 1511828488192,
                            1649267441664, 1786706395136,
                            1924145348608, 2199023255552,
                            2473901162496, 2748779069440,
                            3298534883328, 4398046511104,
                            5497558138880, 6597069766656])))
                (.box
                    [34359738368, 68719476736, 137438953472, 206158430208, 274877906944,
                    412316860416, 549755813888, 1099511627776,
                    2199023255552]
                    [137438953472, 274877906944, 412316860416, 481036337152, 549755813888,
                    618475290624, 687194767360, 755914244096,
                    824633720832, 893353197568, 962072674304,
                    1030792151040, 1099511627776, 1168231104512,
                    1236950581248, 1374389534720, 1511828488192,
                    1649267441664, 1786706395136, 1924145348608,
                    2061584302080, 2199023255552, 2473901162496,
                    2748779069440, 3298534883328, 4398046511104,
                    5497558138880, 6597069766656]))
            (.splitX 0
                (.splitT 7095285972992
                    (.box
                        [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                        103079215104, 120259084288, 137438953472,
                        154618822656, 171798691840, 188978561024,
                        206158430208, 240518168576, 274877906944,
                        309237645312, 343597383680, 412316860416,
                        481036337152, 549755813888, 1099511627776,
                        2199023255552]
                        [137438953472, 206158430208, 240518168576, 257698037760, 266287972352,
                        274877906944, 309237645312, 326417514496,
                        343597383680, 360777252864, 377957122048,
                        395136991232, 412316860416, 429496729600,
                        446676598784, 463856467968, 481036337152,
                        498216206336, 515396075520, 532575944704,
                        549755813888, 566935683072, 584115552256,
                        601295421440, 618475290624, 652835028992,
                        687194767360, 721554505728, 755914244096,
                        790273982464, 824633720832, 858993459200,
                        893353197568, 927712935936, 962072674304,
                        996432412672, 1030792151040, 1065151889408,
                        1099511627776, 1133871366144, 1168231104512,
                        1202590842880, 1236950581248, 1271310319616,
                        1305670057984, 1374389534720, 1443109011456,
                        1511828488192, 1580547964928, 1649267441664,
                        1717986918400, 1786706395136, 1855425871872,
                        1924145348608, 2061584302080, 2199023255552,
                        2336462209024, 2473901162496, 2748779069440,
                        3023656976384, 3298534883328, 3848290697216,
                        4398046511104, 5497558138880, 6597069766656])
                    (.box
                        [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                        103079215104, 137438953472, 171798691840,
                        206158430208, 240518168576, 274877906944,
                        343597383680, 412316860416, 549755813888,
                        1099511627776, 2199023255552]
                        [137438953472, 206158430208, 240518168576, 257698037760, 274877906944,
                        309237645312, 343597383680, 377957122048,
                        412316860416, 446676598784, 481036337152,
                        515396075520, 549755813888, 584115552256,
                        618475290624, 652835028992, 687194767360,
                        721554505728, 755914244096, 790273982464,
                        824633720832, 858993459200, 893353197568,
                        927712935936, 962072674304, 996432412672,
                        1030792151040, 1099511627776, 1168231104512,
                        1236950581248, 1305670057984, 1374389534720,
                        1443109011456, 1511828488192, 1580547964928,
                        1649267441664, 1786706395136, 1924145348608,
                        2061584302080, 2199023255552, 2473901162496,
                        2748779069440, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656]))
                (.box
                    [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                    206158430208, 274877906944, 343597383680,
                    412316860416, 549755813888, 1099511627776,
                    2199023255552]
                    [137438953472, 274877906944, 412316860416, 481036337152, 515396075520,
                    549755813888, 618475290624, 687194767360,
                    755914244096, 824633720832, 893353197568,
                    962072674304, 1030792151040, 1099511627776,
                    1168231104512, 1236950581248, 1305670057984,
                    1374389534720, 1443109011456, 1511828488192,
                    1580547964928, 1649267441664, 1786706395136,
                    1924145348608, 2061584302080, 2199023255552,
                    2336462209024, 2473901162496, 2748779069440,
                    3023656976384, 3298534883328, 3848290697216,
                    4398046511104, 5497558138880, 6597069766656])))
        (.splitT 7456063225856
            (.splitX 0
                (.box
                    [17179869184, 34359738368, 51539607552, 68719476736, 85899345920,
                    103079215104, 120259084288, 137438953472,
                    154618822656, 171798691840, 206158430208,
                    240518168576, 274877906944, 309237645312,
                    343597383680, 412316860416, 549755813888,
                    1099511627776, 2199023255552]
                    [137438953472, 206158430208, 240518168576, 257698037760, 266287972352,
                    274877906944, 309237645312, 326417514496,
                    343597383680, 360777252864, 377957122048,
                    395136991232, 412316860416, 429496729600,
                    446676598784, 463856467968, 481036337152,
                    498216206336, 515396075520, 549755813888,
                    584115552256, 618475290624, 652835028992,
                    687194767360, 721554505728, 755914244096,
                    790273982464, 824633720832, 858993459200,
                    893353197568, 927712935936, 962072674304,
                    996432412672, 1030792151040, 1065151889408,
                    1099511627776, 1133871366144, 1168231104512,
                    1236950581248, 1305670057984, 1374389534720,
                    1443109011456, 1511828488192, 1580547964928,
                    1649267441664, 1717986918400, 1786706395136,
                    1924145348608, 2061584302080, 2199023255552,
                    2336462209024, 2473901162496, 2748779069440,
                    3298534883328, 4398046511104, 5497558138880,
                    6597069766656])
                (.box
                    [34359738368, 68719476736, 103079215104, 137438953472, 206158430208,
                    274877906944, 412316860416, 549755813888,
                    1099511627776, 2199023255552]
                    [274877906944, 412316860416, 481036337152, 549755813888, 618475290624,
                    687194767360, 755914244096, 824633720832,
                    893353197568, 962072674304, 1030792151040,
                    1099511627776, 1168231104512, 1236950581248,
                    1374389534720, 1511828488192, 1649267441664,
                    1786706395136, 1924145348608, 2061584302080,
                    2199023255552, 2473901162496, 2748779069440,
                    3298534883328, 3848290697216, 4398046511104,
                    5497558138880, 6597069766656]))
            (.splitX 0
                (.box
                    [34359738368, 68719476736, 103079215104, 137438953472, 171798691840,
                    206158430208, 274877906944, 412316860416,
                    549755813888, 1099511627776, 2199023255552]
                    [137438953472, 206158430208, 240518168576, 274877906944, 309237645312,
                    343597383680, 377957122048, 412316860416,
                    446676598784, 481036337152, 515396075520,
                    549755813888, 584115552256, 618475290624,
                    652835028992, 687194767360, 755914244096,
                    824633720832, 893353197568, 962072674304,
                    1030792151040, 1099511627776, 1168231104512,
                    1236950581248, 1305670057984, 1374389534720,
                    1511828488192, 1649267441664, 1786706395136,
                    1924145348608, 2199023255552, 2473901162496,
                    2748779069440, 3298534883328, 4398046511104,
                    5497558138880, 6597069766656])
                (.box
                    [68719476736, 137438953472, 274877906944, 549755813888, 1099511627776,
                    2199023255552]
                    [274877906944, 412316860416, 481036337152, 549755813888, 618475290624,
                    687194767360, 755914244096, 824633720832,
                    962072674304, 1099511627776, 1236950581248,
                    1374389534720, 1511828488192, 1649267441664,
                    1786706395136, 1924145348608, 2199023255552,
                    2473901162496, 2748779069440, 3298534883328,
                    4398046511104, 5497558138880, 6597069766656]))))

private theorem earlierTreeRR_ok :
        verify earlier 6734508720128 7696581394432 (-452998790644) 452998790644
            earlierTreeRR = true := by
    decide +kernel

private def earlierTreeR : Cert := .splitT 6734508720128 earlierTreeRL earlierTreeRR

private theorem earlierTreeR_ok :
        verify earlier 5772436045824 7696581394432 (-452998790644) 452998790644
            earlierTreeR = true := by
    rw [earlierTreeR, verify, earlierTreeRL_ok, earlierTreeRR_ok, Bool.and_self]

private def earlierTree : Cert := .splitT 5772436045824 earlierTreeL earlierTreeR

private theorem earlierTree_ok :
        verify earlier 3848290697216 7696581394432 (-452998790644) 452998790644
            earlierTree = true := by
    rw [earlierTree, verify, earlierTreeL_ok, earlierTreeR_ok, Bool.and_self]

private def reflectedTree : Cert :=
    (.splitT 3831798022799
        (.splitT 2586601104342
            (.splitT 1964002645114
                (.splitT 1652703415500
                    (.box
                        [197568495616, 257698037760, 317827579904, 377957122048, 438086664192,
                        498216206336, 558345748480, 618475290624,
                        738734374912, 858993459200, 979252543488,
                        1099511627776, 1236950581248, 1374389534720,
                        1649267441664, 1924145348608, 2199023255552]
                        [51539607552, 77309411328, 103079215104, 128849018880, 154618822656,
                        167503724544, 180388626432, 193273528320,
                        199715979264, 206158430208, 261993005056,
                        317827579904, 429496729600, 541165879296,
                        652835028992, 876173328384, 1099511627776,
                        2199023255552, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656])
                    (.box
                        [377957122048, 618475290624, 1099511627776, 2199023255552]
                        [206158430208, 429496729600, 652835028992, 1099511627776,
                        2199023255552, 3298534883328, 4398046511104,
                        5497558138880, 6597069766656]))
                (.box
                    [377957122048, 618475290624, 1099511627776, 2199023255552]
                    [206158430208, 317827579904, 429496729600, 652835028992, 1099511627776,
                    2199023255552, 3298534883328, 4398046511104,
                    5497558138880, 6597069766656]))
            (.box
                [167503724544, 197568495616, 227633266688, 257698037760, 287762808832,
                317827579904, 347892350976, 377957122048, 408021893120,
                438086664192, 498216206336, 558345748480, 618475290624,
                678604832768, 738734374912, 858993459200, 979252543488,
                1099511627776, 1374389534720, 1649267441664, 2199023255552]
                [51539607552, 103079215104, 154618822656, 180388626432, 206158430208,
                220117073920, 234075717632, 261993005056, 289910292480,
                317827579904, 345744867328, 373662154752, 401579442176,
                429496729600, 457414017024, 485331304448, 513248591872,
                541165879296, 569083166720, 597000454144, 624917741568,
                652835028992, 680752316416, 708669603840, 764504178688,
                820338753536, 876173328384, 932007903232, 987842478080,
                1099511627776, 1236950581248, 1374389534720, 1649267441664,
                2199023255552, 3298534883328, 4398046511104, 5497558138880,
                6597069766656]))
        (.splitT 5076994941255
            (.splitT 4454396482027
                (.box
                    [257698037760, 377957122048, 618475290624, 1099511627776, 2199023255552]
                    [103079215104, 154618822656, 206158430208, 261993005056, 317827579904,
                    429496729600, 541165879296, 652835028992,
                    764504178688, 876173328384, 1099511627776,
                    1374389534720, 1649267441664, 2199023255552,
                    3298534883328, 4398046511104, 5497558138880,
                    6597069766656])
                (.box
                    [167503724544, 197568495616, 257698037760, 317827579904, 377957122048,
                    498216206336, 618475290624, 1099511627776,
                    2199023255552]
                    [103079215104, 154618822656, 180388626432, 193273528320, 206158430208,
                    261993005056, 289910292480, 317827579904,
                    345744867328, 373662154752, 429496729600,
                    485331304448, 541165879296, 597000454144,
                    652835028992, 708669603840, 764504178688,
                    820338753536, 876173328384, 987842478080,
                    1099511627776, 1236950581248, 1374389534720,
                    1511828488192, 1649267441664, 1924145348608,
                    2199023255552, 2748779069440, 3298534883328,
                    4398046511104, 5497558138880, 6597069766656]))
            (.splitT 5699593400483
                (.box
                    [197568495616, 257698037760, 377957122048, 618475290624, 1099511627776,
                    2199023255552]
                    [103079215104, 154618822656, 206158430208, 317827579904, 373662154752,
                    429496729600, 485331304448, 541165879296,
                    652835028992, 764504178688, 876173328384,
                    987842478080, 1099511627776, 1374389534720,
                    1649267441664, 2199023255552, 3298534883328,
                    4398046511104, 5497558138880, 6597069766656])
                (.box
                    [257698037760, 377957122048, 618475290624, 1099511627776, 2199023255552]
                    [206158430208, 317827579904, 429496729600, 541165879296, 652835028992,
                    764504178688, 876173328384, 1099511627776,
                    1374389534720, 1649267441664, 2199023255552,
                    3298534883328, 4398046511104, 5497558138880,
                    6597069766656]))))

private theorem reflectedTree_ok :
        verify reflected 1341404185886 6322191859712 (-452998790644) 452998790644
            reflectedTree = true := by
    decide +kernel


private theorem crossing_bound {M t v a B : ℝ} (h : phi (v-t) ≤ M * phi (t-a))
        (hM : M < exp B) : (v-a)*(2*t-v-a) < 2*B := by
    by_contra! k
    have e : B ≤ ((t-a)^2 - (v-t)^2)/2 := by linarith only [k]
    exact (phi_mul_lt (hM.trans_le (exp_le_exp.mpr e))).not_ge h

private theorem small_cut {m : ℝ} (hm : 5.125 ≤ m) :
        1 + exp (-(0.25*m)) ≤ 0.25*m := by
    have e : exp (-(0.25*m)) ≤ exp (-(0.25*5.125)) := exp_le_exp.mpr (by linarith)
    linarith only [e, hm, show exp (-(0.25*5.125)) ≤ 0.28 by exp_bound]

private theorem beyond {a D G s z : ℝ} (h : 1.9 ≤ z) (ha : -1 ≤ a)
        (hD : 5.125 ≤ D) (haD : a < D) (hg : 0 ≤ G) (hs : 0 ≤ s) :
        1 ≤ lowerMean a D G s ∧ 2*z ≤ (z^2-1)*lowerMean a D G s := by
    have e := lowerMean_half haD hg hs
    have p : 2 ≤ lowerMean a D G s := by linarith
    have nz : 0 ≤ z^2-1 := by nlinarith
    exact ⟨by linarith, by nlinarith [mul_nonneg nz (sub_nonneg.mpr p)]⟩

set_option maxHeartbeats 800000 in
theorem middle_payment_data (l r d e R t a : ℝ)
        (hl : l ≤ 0) (hr : 0 ≤ r) (hw : r - l ≤ 1)
        (hg : 5.125 ≤ d-r) (hd : d ≤ 8.625) (he : 5.125 ≤ e)
        (hR : R ∈ Icc (0 : ℝ) 2) (ht : 1.9 ≤ t) (_ : t ≤ d)
        (ha : a ∈ Icc l r) (h : phi (t-d-0.5) ≤ 9 * phi (t-a)) :
        ∃ D G V cut : ℝ,
            r ≤ D ∧ D ≤ d ∧ 0 < D-a ∧ G ≤ d-r ∧ (r-l)^2/4 ≤ V ∧
            0 ≤ cut ∧ 1 < t-cut ∧
            1 + exp (-(cut*(D-a))) ≤ cut*(D-a) ∧
            Opposite e l R D t ∧
            (∀ z, t ≤ z → 1 ≤ lowerMean a D G (z-t) ∧
                2*z ≤ (z^2-1)*lowerMean a D G (z-t)) ∧
            paid 0 (sideScore t a D G V cut) := by
    obtain ⟨al, ar⟩ := ha
    rw [show t-d-0.5 = -(d+0.5-t) by ring, phi_even] at h
    have c := crossing_bound h (B := 2.25) (by exp_bound)
    have bound : 2*t-1.3-a ≤ d := by
        by_contra! k
        nlinarith only [c, mul_nonneg (by linarith : 0 ≤ d+0.5-a-5.625)
            (by linarith : 0 ≤ 2*t-(d+0.5)-a-0.8), k]
    have tmax : t ≤ 5.5 := by linarith
    have ax : a ≤ 1 := by linarith
    have dx : 5.125 + max a 0 ≤ d := by linarith only [hg, max_le ar hr]
    obtain ⟨D,hDd,hD,net⟩ := sound (p := central) (G := 5.125) (V := 0.25)
        (by norm_num [central, val]) (by norm_num [central, val])
        (cut := 0.25) (s := 0) (by norm_num [central, val]) (by norm_num [central, val])
        (by norm_num [mem_Icc]) (by norm_num [mem_Icc]) (small_cut le_rfl)
        le_rfl (by norm_num [mem_Icc]) dx
        (t := t) (by norm_num [central, val]; linarith only [bound])
        (by linarith) (by linarith) ax (by nlinarith)
        _ _ _ _ _ centralTree_ok (by norm_num [mem_Icc, val]; constructor <;> linarith)
        (by norm_num [mem_Icc, val]; constructor <;> linarith)
    have aD : 5.125 ≤ D-a := by linarith only [hD, le_max_left a 0]
    have d0 : 5.125 ≤ D := by linarith only [hD, le_max_right a 0]
    refine ⟨D, 5.125, 0.25, 0.25, by linarith, hDd, by linarith, hg, ?_,
        by norm_num, by linarith, small_cut aD, ?_, ?_, ?_⟩
    · nlinarith [sq_nonneg (r-l), mul_nonneg (show 0 ≤ r-l by linarith)
          (sub_nonneg.mpr hw)]
    · intro z hz u hu
      have corner : 2 * (8.625 + 5.125) * phi (1.9 + 5.125) ≤
              0.0001 * phi (1.9 + 1) := by
          have k : phi (1.9 + 5.125) ≤ 0.000001 * phi (1.9 + 1) :=
              phi_le_mul_phi (by exp_bound)
          linarith only [k, phi_pos (1.9 + 1)]
      rw [sub_eq_add_neg]
      refine le_trans ?_ (tail_debit (by norm_num) (by norm_num) (by norm_num)
          (by norm_num) (by norm_num) (by norm_num) corner (ht.trans hz) (he.trans hu)
          (by linarith) (by linarith))
      exact mul_le_mul_of_nonneg_right
          (mul_le_mul hR.2 (by linarith) (by linarith) (by norm_num)) (phi_pos _).le
    · intro z hz
      exact beyond (ht.trans hz) (by linarith) d0 (by linarith) (by norm_num) (sub_nonneg.mpr hz)
    · rw [no_skip] at net
      exact Net.paid (net.mono (by linarith only [phi_pos t])) le_rfl

open scoped ENNReal

private theorem positive_of_net {f : ℝ → ℝ} {S : ℝ → ℝ → Prop} {m : ℝ} (hm : 0 < m)
        (h : Net f univ m) (lower : ∀ z x, S z x → f z ≤ x) : PositiveTest S := by
    obtain ⟨P,N,_,hn,w,hp,hN⟩ := h
    rw [Measure.restrict_univ] at hp hN
    refine lt_of_le_of_lt (lintegral_mono fun z => iSup_le fun x =>
        ENNReal.ofReal_le_ofReal (neg_le_neg (lower z _ x.property))) ?_
    refine hN.trans_lt (lt_of_lt_of_le ?_ (hp.trans (lintegral_mono fun z => ?_)))
    · exact (ENNReal.ofReal_lt_ofReal_iff_of_nonneg hn).mpr (by linarith)
    · exact le_iInf fun x => ENNReal.ofReal_le_ofReal (lower z _ x.property)

private theorem binary_score {l r u v t a G V D z x cut : ℝ}
        (hl : -1 ≤ l) (hr : r ≤ 1) (ht : 1 < t-cut)
        (hc : 0 ≤ cut) (hcG : 1 + exp (-(cut*G)) ≤ cut*G)
        (far : t ≤ z → 1 ≤ lowerMean a D G (z-t) ∧ 2*z ≤ (z^2-1)*lowerMean a D G (z-t))
        (hG : 5.125 ≤ G) (hg : G ≤ u-r) (hV : (r-l)^2/4 ≤ V)
        (hD : D ≤ u) (hd : G + max a 0 ≤ D) (h : Binary.score l r u v t a z x) :
        sideScore t a D G V cut z ≤ x := by
    obtain ⟨b,hb,d,hd',R,hR,rfl,before,after⟩ := h
    let H := b + R/(1+R)*(d-b)
    have db : 0 ≤ d-b := by linarith only [hb.2, hd'.1, hg, hG]
    have dA : 5.125 ≤ D-a := by linarith only [hd, hG, le_max_left a 0]
    have bh : b ≤ H := le_add_of_nonneg_right (by positivity)
    rw [← show plusChange z H b = psi z H - psi z b by rw [plusChange, if_pos bh]]
    rw [sideScore]
    split
    next hz =>
        obtain ⟨ba,_,k⟩ := after hz
        have hs := sub_nonneg.mpr hz
        apply far_gain (by linarith) ba (hb.2.trans hr) (far hz).1 (far hz).2
        have e := (exp_le_exp.mpr (mul_le_mul_of_nonneg_right hg hs)).trans k
        have eq : R * exp (-(G*(z-t))) ≥ 1 := by
            rw [exp_neg, ← div_eq_mul_inv, ge_iff_le, one_le_div (exp_pos _)]
            exact e
        have le : (d-b)/(1+exp (-(G*(z-t)))) ≤ R/(1+R)*(d-b) := by
            rw [div_eq_inv_mul]
            apply mul_le_mul_of_nonneg_right _ db
            rw [← one_div, div_le_div_iff₀ (by positivity) (by positivity)]
            linarith only [eq]
        have inc : (D-a)/(1+exp (-(G*(z-t)))) ≤
                (d-b)/(1+exp (-(G*(z-t)))) + (b-a) := by
            rw [div_le_iff₀ (by positivity), add_mul, div_mul_cancel₀ _ (by positivity)]
            linarith only [hD, hd'.1, mul_nonneg (sub_nonneg.mpr ba)
                (exp_pos (-(G*(z-t)))).le]
        unfold H lowerMean
        linarith only [le, inc]
    next hz =>
        have zt := le_of_not_ge hz
        obtain ⟨_,inc,k⟩ := before zt
        have hs := sub_nonneg.mpr zt
        have vp : 0 ≤ V := le_trans (by positivity) hV
        have va : a-b ≤ (t-z)*V := by
            linarith only [inc, mul_le_mul_of_nonneg_right hV hs]
        apply near_loss (max_le (hl.trans hb.1) (by linarith)) (hb.2.trans hr)
        · intro free
          have := of_decide_eq_true free
          nlinarith
        · exact div_nonneg (add_nonneg (by linarith) (mul_nonneg hs vp)) (by positivity)
        · intro free
          have bound := le_of_not_gt (of_decide_eq_false free)
          have p : cut*G ≤ (t-z)*(D-a) :=
              mul_le_mul bound (by linarith only [hd, le_max_left a 0])
                  (by linarith) (by linarith)
          have cp := (add_le_add_left (exp_le_exp.mpr (neg_le_neg p)) 1).trans (hcG.trans p)
          refine le_trans ?_ (logistic_cap hs (mul_nonneg hs vp)
              (sub_le_sub_right (hD.trans hd'.1) a) cp)
          unfold H
          rw [add_sub_cancel_left]
          rw [le_div_iff₀ (by positivity), div_mul_eq_mul_div, div_mul_eq_mul_div,
              div_le_iff₀ (by positivity)]
          have prod := mul_le_mul_of_nonneg_right k db
          linarith only [prod, va, mul_le_mul_of_nonneg_right va hR.le]

set_option maxHeartbeats 1000000 in
theorem binary_left_test (M l r u v t a : ℝ) (_ : 0 < M) (lr : l ≤ r) (_ : u ≤ v)
        (box : Binary.Fits Binary.earlier M l r u v)
        (pivot : Binary.Pivot M l r u v t a) : PositiveTest (Binary.score l r u v t a) := by
    obtain ⟨⟨m₀,m₁⟩,w,width,gap,span⟩ := box
    simp only [Binary.earlier] at m₀ m₁ w width gap span
    obtain ⟨⟨l₀,r₀⟩,⟨rt,tu⟩,ha,below,above⟩ := pivot
    obtain ⟨al, ar⟩ := ha
    have tmin : 3.5 ≤ t := by
        by_contra! k
        have x : phi (3.5+0.412) ≤ phi (t-l) := phi_anti (by linarith) (by linarith)
        have y : phi (u-t) ≤ phi (7.125-3.5) := phi_anti (by norm_num) (by linarith)
        have f : phi (7.125-3.5) ≤ 100 * phi (3.5+0.412) := phi_le_mul_phi (by exp_bound)
        linarith only [f, y, below, mul_le_mul m₀ x (phi_pos _).le (by linarith only [m₀]),
            phi_pos (3.5+0.412)]
    have bound := crossing_bound above (B := 15.8)
        (m₁.trans_lt (by exp_bound))
    have va : 7.125 ≤ v-a := by linarith
    have tmax : t ≤ 7 := by
        by_contra! k
        rcases le_total (v-a) 10 with j|j
        · have m : 13.176-(v-a) ≤ 2*t-v-a := by linarith
          nlinarith only [bound, va, mul_le_mul_of_nonneg_left m (by linarith : 0 ≤ v-a),
              mul_nonneg (sub_nonneg.mpr va) (sub_nonneg.mpr j)]
        · have m : 3.176 ≤ 2*t-v-a := by linarith
          nlinarith only [bound, mul_le_mul j m (by norm_num) (by linarith)]
    have mid : 2*t-4.875-a ≤ u := by
        by_contra! k
        have m : 4.463 ≤ 2*t-v-a := by linarith
        nlinarith only [bound, mul_le_mul va m (by norm_num) (by linarith)]
    have dx : 7.125 + max a 0 ≤ u := by linarith only [gap, max_le ar r₀]
    obtain ⟨D,hD,hd,net⟩ := sound (p := earlier) (G := 7.125) (V := 0.0625)
        (by norm_num [earlier, val]) (by norm_num [earlier, val])
        (cut := 0.25) (s := 0) (by norm_num [earlier, val]) (by norm_num [earlier, val])
        (by norm_num [mem_Icc]) (by norm_num [mem_Icc]) (small_cut (by norm_num))
        (by norm_num) (by norm_num [mem_Icc]) dx
        (t := t) (by norm_num [earlier, val]; linarith only [mid])
        (by linarith) tmax (by linarith) (by nlinarith)
        _ _ _ _ _ earlierTree_ok (by norm_num [mem_Icc, val]; constructor <;> linarith)
        (by norm_num [mem_Icc, val]; constructor <;> linarith)
    rw [no_skip] at net
    refine positive_of_net (mul_pos (by norm_num) (phi_pos t)) net ?_
    intro z x h
    refine binary_score (by linarith) (by linarith) (by linarith) (by norm_num)
        (small_cut (by norm_num)) ?_ (by norm_num) (by linarith only [gap]) (by nlinarith) hD hd h
    intro hz
    exact beyond (by linarith) (by linarith) (by linarith [le_max_right a 0])
        (by linarith [le_max_left a 0]) (by norm_num) (sub_nonneg.mpr hz)

/-- Close to a low crossing the guaranteed mean can still lie to the
left of the vertex of psi. Use its global minimum for the first eighth. -/
private theorem vertex {z b : ℝ} (hz : 1.22 ≤ z) (hu : z ≤ 5.875)
        (hb : b ∈ Icc (-0.412 : ℝ) 0.412) (H : ℝ) :
        -12 ≤ psi z H - psi z b := by
    obtain ⟨bl,br⟩ := hb
    have c : 0 < z^2-1 := by nlinarith
    have eq : (z^2-1)*psi z H = ((z^2-1)*H - 2*z)^2/2 - 2*z^2 := by
        unfold psi
        ring
    have lo : -2*z^2 ≤ (z^2-1)*psi z H := by
        linarith only [eq, sq_nonneg ((z^2-1)*H - 2*z)]
    have bb : b^2 ≤ 0.17 := by nlinarith
    have zz := mul_le_mul_of_nonneg_left bb c.le
    have zb := mul_le_mul_of_nonneg_left bl (by linarith : 0 ≤ z)
    rcases le_total z 2 with k|k
    · have ml : -7 ≤ psi z H := by
          apply le_of_mul_le_mul_left _ c
          nlinarith only [hz, lo]
      have mh : psi z b ≤ 5 := by
          unfold psi
          nlinarith only [k, zz, zb, hz]
      linarith
    · have ml : -3 ≤ psi z H := by
          apply le_of_mul_le_mul_left _ c
          nlinarith only [k, lo]
      have mh : psi z b ≤ 9 := by
          unfold psi
          nlinarith only [hu, zz, zb, hz]
      linarith

set_option maxHeartbeats 1000000 in
theorem binary_right_test (M l r u v t a : ℝ) (_ : 0 < M) (lr : l ≤ r) (_ : u ≤ v)
        (box : Binary.Fits Binary.reflected M l r u v)
        (pivot : Binary.Pivot M l r u v t a) : PositiveTest (Binary.score l r u v t a) := by
    obtain ⟨⟨m₀,m₁⟩,w,width,gap,span⟩ := box
    simp only [Binary.reflected] at m₀ m₁ w width gap span
    obtain ⟨⟨l₀,r₀⟩,⟨rt,tu⟩,ha,below,above⟩ := pivot
    obtain ⟨al, ar⟩ := ha
    have tmin : 1.22 ≤ t := by
        by_contra! k
        have x : phi (1.22+0.412) ≤ phi (t-l) := phi_anti (by linarith) (by linarith)
        have y : phi (u-t) ≤ phi (7.08-1.22) := phi_anti (by norm_num) (by linarith)
        have f : 7000000 * phi (7.08-1.22) < phi (1.22+0.412) := phi_mul_lt (by exp_bound)
        linarith only [f, y, below, mul_le_mul m₀ x (phi_pos _).le (by linarith only [m₀])]
    have bound := crossing_bound above (B := 0) (m₁.trans_lt (by norm_num))
    have low : 2*t-v-a ≤ 0 := by
        by_contra! k
        linarith only [bound, mul_nonneg (by linarith : 0 ≤ v-a) k.le]
    have tmax : t ≤ 5.75 := by linarith
    have mid : 2*t-0.5-a ≤ u := by linarith
    have dx : 7.0625 + max a 0 ≤ u := by linarith only [gap, max_le ar r₀]
    have cut : 1 + exp (-(0.1875*7.0625)) ≤ 0.1875*7.0625 := by
        linarith only [show exp (-(0.1875*7.0625)) ≤ 0.3 by exp_bound]
    obtain ⟨D,hD,hd,net⟩ := sound (p := reflected) (G := 7.0625) (V := 0.0625)
        (by norm_num [reflected, val]) (by norm_num [reflected, val])
        (cut := 0.1875) (s := 0.125) (by norm_num [reflected, val])
        (by norm_num [reflected, val]) (by norm_num [mem_Icc]) (by norm_num [mem_Icc]) cut
        (by norm_num) (by norm_num [mem_Icc]) dx
        (t := t) (by norm_num [reflected, val]; linarith only [mid])
        (by linarith) (by linarith) (by linarith) (by nlinarith)
        _ _ _ _ _ reflectedTree_ok (by norm_num [mem_Icc, val]; constructor <;> linarith)
        (by norm_num [mem_Icc, val]; constructor <;> linarith)
    refine positive_of_net (mul_pos (by norm_num) (phi_pos t)) net ?_
    intro z x h
    rw [floorScore]
    split
    next hz =>
        obtain ⟨b,hb,d,_,R,_,rfl,_⟩ := h
        exact vertex (tmin.trans hz.1) (by linarith only [hz.2,tmax])
            ⟨by linarith [hb.1], by linarith [hb.2]⟩ _
    next hz =>
        refine binary_score (by linarith) (by linarith) (by linarith) (by norm_num)
            cut ?_ (by norm_num) (by linarith only [gap]) (by nlinarith) hD hd h
        intro tz
        have z₀ : 1.345 ≤ z := by
            have := le_of_not_gt (fun k => hz ⟨tz,k⟩)
            linarith
        have m := lowerMean_half (show a < D by linarith [le_max_left a 0])
            (by norm_num : (0:ℝ) ≤ 7.0625) (sub_nonneg.mpr tz)
        have p : 3.32515 ≤ lowerMean a D 7.0625 (z-t) := by
            linarith [le_max_right a 0]
        have nz : 0 ≤ z^2-1 := by nlinarith
        exact ⟨by linarith, by nlinarith only [z₀, mul_le_mul_of_nonneg_left p nz]⟩

end StrictSide

end Witsenhausen.Anchor.Discharge

namespace Witsenhausen.Anchor.Discharge.FifthGain

open Real Filter Topology
open scoped ENNReal

noncomputable section

set_option maxHeartbeats 800000

/-! Place a single new label 4.1875 beyond the cut. In coordinates
x = label - observation, the previous populations contribute on different
scales. Bound their charges separately and integrate against volume. -/

private theorem ratios {a b : ℝ} (ha : a ∈ Icc (31.75 : ℝ) 32.25)
        (hb : b-a ∈ Ioo (8.8125 : ℝ) 10.0625) :
        survival a ≤ 4500000 * survival b ∧ 1 ≤ 1e17 * survival b := by
    obtain ⟨al,au⟩ := ha
    obtain ⟨bl,bu⟩ := hb
    have bp : 0 < b := by linarith
    have w : 0 < survival b := Anchor.source_Ioi _
    have m := Excess.mills bp
    have v : 25*sourcePDF b ≤ survival b * 43 := by
        apply m.trans
        apply mul_le_mul_of_nonneg_left _ w.le
        have : 25/b ≤ 0.625 := (div_le_iff₀ bp).mpr (by linarith)
        linarith
    constructor
    · have e : sourcePDF a ≤ 3300000 * sourcePDF b := by
          rw [sourcePDF_exp a, sourcePDF_exp b]
          have k : exp ((b^2-a^2)/50) ≤ 3300000 := by
              have d := mul_le_mul bu.le (by linarith : b+a ≤ 74.5625)
                  (by linarith) (by norm_num)
              exact (exp_le_exp.mpr (by linarith only [d] :
                  (b^2-a^2)/50 ≤ 10.0625*74.5625/50)).trans (by exp_bound)
          have i := mul_le_mul_of_nonneg_right k (exp_pos (-(b^2/50))).le
          rw [← exp_add, show (b^2-a^2)/50 + -(b^2/50) = -(a^2/50) by ring] at i
          linarith only [mul_le_mul_of_nonneg_left i (sourcePDF_pos 0).le]
      have pos : 0 < survival a := Anchor.source_Ioi _
      linarith only [mills_upper (show 0 ≤ a by linarith), e, v, w,
          mul_le_mul_of_nonneg_left al pos.le]
    · have k : phi (42.3125/5) ≤ phi (b/5) := phi_anti (by linarith) (by linarith)
      have bound : 0.39894228 * 2.6e-16 ≤ phi (42.3125/5) :=
          lin_le_phi (by exp_bound) (by norm_num)
      rw [sourcePDF, pdf_eq] at v
      linarith only [v, k, bound]

/-- A tangent to the log density at 6.5 separates the observation and
the allowed displacement. On the sloped interval, source decay absorbs
the exponential moment of that displacement. -/
private theorem strip {a b c y : ℝ} (ha : a ∈ Icc (31.75 : ℝ) 32.25) :
        firstStrip a b c y ≤ ENNReal.ofReal
            (6 * survival a * (1.55e-10 * exp (6.5 * (c+6.5875-y)))) := by
    let u := a+3.3125
    let K := 1.55e-10 * exp (6.5 * (c+6.5875-y))
    let f := fun x => exp (1.235*(x-a))
    have k : 0 ≤ K := by unfold K; positivity
    have au : a < u := by unfold u; linarith
    have w : 0 < survival a := Anchor.source_Ioi _
    have q : sourcePDF a ≤ 1.33 * survival a := by
        have ap : 0 < a := by linarith [ha.1]
        have j : 25/a ≤ 1 := (div_le_iff₀ ap).mpr (by linarith [ha.1])
        linarith only [Excess.mills ap, mul_le_mul_of_nonneg_left
            (by linarith [ha.2] : a+25/a ≤ 33.25) w.le]
    have fc : Continuous f := by unfold f; fun_prop
    have i : IntegrableOn f (Ioc a u) source :=
        (fc.integrableOn_Icc (μ := source)).mono_set Ioc_subset_Icc_self
    have m : (∫ x in Ioc a u, f x ∂source) ≤ 5 * survival a := by
        rw [source_integral measurableSet_Ioc]
        have j : (∫ x in Ioc a u, sourcePDF x * f x) ≤
                ∫ _ in Ioc a u, 1.33 * survival a := by
            refine setIntegral_mono_on (((sourcePDF_cont.mul fc).integrableOn_Icc).mono_set
                Ioc_subset_Icc_self) (integrableOn_const (by simp)) measurableSet_Ioc ?_
            intro x hx
            refine le_trans ?_ q
            rw [sourcePDF_exp x, sourcePDF_exp a, mul_assoc]
            unfold f
            rw [← exp_add]
            apply mul_le_mul_of_nonneg_left _ (sourcePDF_pos _).le
            apply exp_le_exp.mpr
            nlinarith only [mul_nonneg (sub_nonneg.mpr hx.1.le)
                (show 0 ≤ x+a-61.75 by linarith [hx.1, ha.1])]
        rw [setIntegral_const, smul_eq_mul, Real.volume_real_Ioc,
            max_eq_left (sub_nonneg.mpr au.le)] at j
        unfold u at j ⊢
        linarith only [j, w]
    have tail : survival u * exp 4.42 ≤ survival a := by
        have i : survival u ≤ exp (-(a*3.3125 + 3.3125^2/2)/25) * survival a :=
            Shape.tail_less (show (0:ℝ) ≤ 3.3125 by norm_num) a
        refine (mul_le_mul_of_nonneg_right i (exp_pos _).le).trans ?_
        rw [mul_right_comm, ← exp_add]
        exact mul_le_of_le_one_left w.le (exp_le_one_iff.mpr (by linarith [ha.1]))
    let F := (Ioc a u).indicator f
    let T := (Ioi u).indicator (fun _ => exp 4.42)
    have Fi : Integrable F source := (integrable_indicator_iff measurableSet_Ioc).mpr i
    have Ti : Integrable T source := (integrable_const _).indicator measurableSet_Ioi
    have major : firstStrip a b c y ≤ ∫⁻ x, ENNReal.ofReal ((F x + T x)*K) ∂source := by
        unfold firstStrip
        refine le_trans ?_ (lintegral_mono_set (subset_univ (Ioo a b)) |>.trans_eq
            (by rw [Measure.restrict_univ]))
        apply lintegral_mono_ae
        filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
        refine iSup_le fun d => ENNReal.ofReal_le_ofReal ?_
        have envelope : exp (6.5*d.val) ≤ F x + T x := by
            unfold F T
            by_cases h : x ≤ u
            · rw [indicator_of_mem (show x ∈ Ioc a u from ⟨hx.1,h⟩),
                  indicator_of_notMem (show x ∉ Ioi u from not_lt.mpr h), add_zero]
              have e : d.val ≤ 0.19*(x-a) := d.property.2.1 (by
                  change x ≤ a + 53/16
                  unfold u at h
                  linarith)
              exact exp_le_exp.mpr (by linarith)
            · rw [indicator_of_mem (show x ∈ Ioi u from lt_of_not_ge h),
                  indicator_of_notMem (show x ∉ Ioc a u from fun j => h j.2), zero_add]
              have e : d.val ≤ 0.68 := d.property.2.2 hx.2
              exact exp_le_exp.mpr (by linarith)
        refine le_trans ?_ (mul_le_mul_of_nonneg_right envelope k)
        have j : phi (y-(c+d.val)) ≤
                phi 0 * exp (-21.69375 + (6.5*d.val + 6.5*(c+6.5875-y))) := by
            rw [phi_exp (y-(c+d.val))]
            apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
            exact exp_le_exp.mpr (by linarith only [sq_nonneg (y-(c+d.val)-6.5)])
        have k₀ : phi 0 * exp (-21.69375) ≤ 1.55e-10 := by
            have e : exp (-21.69375) ≤ 3.85e-10 := by exp_bound
            linarith only [mul_le_mul phi_zero_lt.le e (exp_pos _).le (by norm_num)]
        rw [exp_add, ← mul_assoc, exp_add] at j
        unfold K
        exact j.trans ((mul_le_mul_of_nonneg_right k₀ (by positivity :
            0 ≤ exp (6.5*d.val)*exp (6.5*(c+6.5875-y)))).trans_eq (by ring))
    refine major.trans ?_
    have nn : ∀ x, 0 ≤ (F x + T x)*K := by
        intro x
        apply mul_nonneg _ k
        exact add_nonneg (indicator_nonneg (fun _ _ => (exp_pos _).le) _)
            (indicator_nonneg (fun _ _ => (exp_pos _).le) _)
    have it : Integrable (fun x => (F x + T x)*K) source := (Fi.add Ti).mul_const K
    rw [← ofReal_integral_eq_lintegral_ofReal it (.of_forall nn),
        integral_mul_const, integral_add Fi Ti]
    refine ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right ?_ k)
    unfold F T
    rw [integral_indicator measurableSet_Ioc, integral_indicator measurableSet_Ioi,
        setIntegral_const, smul_eq_mul]
    unfold survival at m tail ⊢
    linarith only [m, tail]

/-- Each of the two old components can be charged separately. The
new atom has weight w and the old component has weight p. -/
private def charge (z w : ℝ) (a : Point) := (z-a.m)^2 * min a.p w

private theorem fee_bound {b z y : ℝ} {a u v : Point}
        (hu : 0 < u.p) (hv : 0 < v.p) (sum : u.add v = a) :
        let w := survival b * phi (y-z)
        (Insertion.mk b z z).fee y a ≤ charge z w u + charge z w v := by
    subst a
    intro w
    let n := source.real (Ioo b (b+7)) * phi (y-z)
    let f := source.real (Ioi (b+7)) * phi (y-z)
    have hn : 0 < n := mul_pos (Anchor.source_Ioo (by linarith)) (phi_pos _)
    have hf : 0 < f := mul_pos (Anchor.source_Ioi _) (phi_pos _)
    have sw : w = n+f := by
        unfold w n f
        rw [survival_eq, source_Ioo (by linarith), source_Ioi]
        ring
    have p := add_pos hu hv
    have hw : 0 < w := sw.symm ▸ add_pos hn hf
    let a := u.add v
    have pa : 0 < a.p := p
    have h₁ := add_pos pa hn
    have h₂ := add_pos h₁ hf
    have price : (Insertion.mk b z z).fee y a =
            (z-a.m)^2 * (a.p*w/(a.p+w)) := by
        have e : (Insertion.mk b z z).average y a = (a.p*a.m+n*z+f*z)/(a.p+n+f) := by
            change ((a.p+n)*((a.p*a.m+n*z)/(a.p+n))+f*z)/(a.p+n+f) = _
            rw [mul_div_cancel₀ _ h₁.ne']
        simp only [Insertion.fee, e, Point.square]
        rw [sw, ← add_assoc a.p n f]
        change a.p * (_ - a.m)^2 + n * (_ - z)^2 + f * (_ - z)^2 = _
        field_simp
        ring
    let t := w/(a.p+w)
    have ht : 0 ≤ t := by unfold t; positivity
    have tl : t ≤ 1 := (div_le_one (by positivity)).mpr (by linarith)
    have tp : (u.p+v.p)*t ≤ w := by
        change a.p*(w/(a.p+w)) ≤ w
        rw [← mul_div_assoc, div_le_iff₀ (by positivity)]
        nlinarith
    have left : u.p*t ≤ min u.p w :=
        le_min (mul_le_of_le_one_right hu.le tl) (by linarith only [tp,mul_nonneg hv.le ht])
    have right : v.p*t ≤ min v.p w :=
        le_min (mul_le_of_le_one_right hv.le tl) (by linarith only [tp,mul_nonneg hu.le ht])
    have sq : (z-a.m)^2*a.p ≤ (z-u.m)^2*u.p + (z-v.m)^2*v.p := by
        simp only [a, Point.add]
        field_simp
        nlinarith only [mul_nonneg (mul_pos hu hv).le (sq_nonneg (u.m-v.m))]
    rw [price, mul_div_assoc, ← mul_assoc]
    refine (mul_le_mul_of_nonneg_right sq ht).trans ?_
    rw [add_mul, mul_assoc, mul_assoc ((z-v.m)^2)]
    exact add_le_add (mul_le_mul_of_nonneg_left left (sq_nonneg _))
        (mul_le_mul_of_nonneg_left right (sq_nonneg _))

private def ramp (k r x : ℝ) :=
    (Iic k).indicator (fun t => exp (r*(t-k))) x

private def old (x : ℝ) :=
    9 * (Ioi 5.5).indicator (fun t => t^2 * phi t) x + 0.001 * ramp 5.5 11 x

private def recent (x : ℝ) :=
    94 * (Ioi 3.1).indicator phi x + 0.4 * ramp 3.1 6.5 x

private theorem decay {d D x : ℝ} (hd : D ≤ d) (hD : 2 ≤ D) (hx : 1 ≤ D-x) :
        d^2 * phi (d-x) ≤ D^2 * phi (D-x) := by
    have q : d^2 ≤ D^2 * exp (((d-x)^2-(D-x)^2)/2) := by
        have e := Real.add_one_le_exp (((d-x)^2-(D-x)^2)/2)
        have m : (d-D)+(d-D)^2/2 ≤ ((d-x)^2-(D-x)^2)/2 := by
            linarith only [mul_nonneg (sub_nonneg.mpr hd) (sub_nonneg.mpr hx)]
        have g : 2*D ≤ D^2 := by nlinarith
        have k : 2 ≤ D^2 := by nlinarith
        linarith only [mul_le_mul_of_nonneg_right g (sub_nonneg.mpr hd),
            mul_le_mul_of_nonneg_right k (sq_nonneg (d-D)),
            mul_le_mul_of_nonneg_left (m.trans (le_sub_iff_add_le.mpr e)) (sq_nonneg D)]
    rw [phi_shift (D-x) (d-x), mul_left_comm _ (phi (d-x)), mul_comm (phi (d-x))]
    exact mul_le_mul_of_nonneg_right q (phi_pos _).le

private theorem prior_bound {a b c y z : ℝ} {u : Point} (sw : 1 ≤ 1e17 * survival b)
        (h : pooled a (c-7.138) y u) (hz : z = c+9.6875) :
        charge z (survival b * phi (y-z)) u ≤ survival b * old (z-y) := by
    let x := z-y
    let d := z-u.m
    have hd : 16.8 ≤ d := by unfold d; linarith only [h.end_le, hz]
    have w : 0 < survival b := Anchor.source_Ioi b
    have e : y-u.m = d-x := by unfold d x; ring
    have hp : u.p ≤ 1e17 * survival b * phi (d-x) := by
        rw [← e]
        exact h.density.trans (mul_le_mul_of_nonneg_right (measureReal_le_one.trans sw)
            (phi_pos _).le)
    have cost : charge z (survival b * phi (y-z)) u ≤
            d^2 * phi (d-x) * (1e17 * survival b) := by
        rw [mul_assoc, mul_comm (phi _)]
        exact mul_le_mul_of_nonneg_left ((min_le_left _ _).trans hp) (sq_nonneg _)
    change _ ≤ survival b * old x
    unfold old ramp
    rcases le_or_gt x 5.5 with hx|hx
    · rw [indicator_of_notMem (show x ∉ Ioi 5.5 from not_lt.mpr hx),
          indicator_of_mem (show x ∈ Iic 5.5 from hx), mul_zero, zero_add]
      have j := decay hd (by norm_num) (by linarith : 1 ≤ 16.8-x)
      have k : phi (16.8-x) ≤ 1e-23 * exp (11*(x-5.5)) := by
          rw [phi_exp]
          have p : phi 0 * exp (-60) ≤ 1e-23 := by
              rw [show (-60:ℝ) = -30 + -30 by norm_num, exp_add]
              have i : exp (-30) ≤ 1e-13 := by exp_bound
              exact (mul_le_mul phi_zero_lt.le
                  (mul_le_mul i i (exp_pos _).le (by norm_num)) (by positivity)
                  (by norm_num)).trans (by norm_num)
          refine le_trans ?_ (mul_le_mul_of_nonneg_right p (exp_pos _).le)
          rw [mul_assoc, ← exp_add]
          apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
          exact exp_le_exp.mpr (by nlinarith only [sq_nonneg (x-5.8)])
      apply cost.trans
      linarith only [mul_le_mul_of_nonneg_right j w.le,
          mul_le_mul_of_nonneg_right k w.le, mul_pos w (exp_pos (11*(x-5.5)))]
    rw [indicator_of_mem (show x ∈ Ioi 5.5 from hx),
        indicator_of_notMem (show x ∉ Iic 5.5 from not_le.mpr hx), mul_zero, add_zero]
    rcases le_or_gt d (3*x) with k|k
    · have ph : phi (y-z) = phi x := by unfold x; rw [← phi_even, neg_sub]
      unfold charge
      rw [ph]
      exact (mul_le_mul (pow_le_pow_left₀ (by linarith : 0 ≤ d) k 2)
          (min_le_right u.p (survival b*phi x)) (le_min h.pos.le (mul_pos w (phi_pos _)).le)
          (sq_nonneg _)).trans_eq (by ring)
    have j := decay k.le (by linarith) (by linarith : 1 ≤ 3*x-x)
    have kφ : 1e17 * phi (3*x-x) ≤ phi x := by
        apply phi_le_phi
        refine le_trans (b := exp 40) (by exp_bound) ?_
        exact exp_le_exp.mpr (by nlinarith)
    apply cost.trans
    linarith only [mul_le_mul_of_nonneg_right j w.le,
        mul_le_mul_of_nonneg_left kφ (show 0 ≤ x^2*survival b by positivity)]

private theorem recent_bound {a b c y z : ℝ} {v : Point}
        (ha : a ∈ Icc (31.75 : ℝ) 32.25) (sw : survival a ≤ 4500000 * survival b)
        (h : Point.Remote (source.real (Ioo a b)) (c+0.68) y v) (lo : c ≤ v.m)
        (p : ENNReal.ofReal v.p ≤ firstStrip a b c y) (hz : z = c+9.6875) :
        charge z (survival b * phi (y-z)) v ≤ survival b * recent (z-y) := by
    have w : 0 < survival b := Anchor.source_Ioi b
    have sq : (z-v.m)^2 ≤ 94 := by nlinarith [lo, h.end_le]
    unfold charge recent ramp
    rcases le_or_gt (z-y) 3.1 with hx|hx
    · rw [indicator_of_notMem (show z-y ∉ Ioi 3.1 from not_lt.mpr hx),
          indicator_of_mem (show z-y ∈ Iic 3.1 from hx), mul_zero, zero_add]
      have i : 0 < survival a := Anchor.source_Ioi _
      have bnd := (ENNReal.ofReal_le_ofReal_iff (by positivity)).mp (p.trans (strip ha))
      rw [show c+6.5875-y = z-y-3.1 by linarith] at bnd
      have m := mul_le_mul_of_nonneg_right sw (exp_pos (6.5*(z-y-3.1))).le
      refine (mul_le_mul_of_nonneg_left (min_le_left _ _) (sq_nonneg _)).trans ?_
      linarith only [mul_le_mul_of_nonneg_right sq h.pos.le, bnd, m,
          mul_pos w (exp_pos (6.5*(z-y-3.1)))]
    rw [indicator_of_mem (show z-y ∈ Ioi 3.1 from hx),
        indicator_of_notMem (show z-y ∉ Iic 3.1 from not_le.mpr hx), mul_zero, add_zero]
    have ph : phi (y-z) = phi (z-y) := by rw [← phi_even, neg_sub]
    rw [ph]
    refine (mul_le_mul_of_nonneg_left (min_le_right _ _) (sq_nonneg _)).trans ?_
    linarith only [mul_le_mul_of_nonneg_right sq (mul_pos w (phi_pos (z-y))).le]

private theorem ramp_int (k : ℝ) {r : ℝ} (hr : 0 < r) :
        Integrable (ramp k r) ∧ (∫ x, ramp k r x) = 1/r := by
    have eq : (fun t => exp (r*(t-k))) = fun t => exp (-(r*k)) * exp (r*t) := by
        ext t
        rw [← exp_add]
        ring_nf
    unfold ramp
    rw [eq]
    refine ⟨(integrable_indicator_iff measurableSet_Iic).mpr
        ((integrableOn_exp_mul_Iic hr k).const_mul _), ?_⟩
    rw [integral_indicator measurableSet_Iic, integral_const_mul, integral_exp_mul_Iic hr,
        ← mul_div_assoc, ← exp_add, neg_add_cancel, exp_zero]

private theorem account :
        Integrable (fun x => old x + recent x) ∧
        (∫ x, old x + recent x) ≤ 0.17 := by
    have i := (integrable_pow_phi 2).indicator (measurableSet_Ioi (a := 5.5))
    have j := phi_integrable.indicator (measurableSet_Ioi (a := 3.1))
    obtain ⟨p,ep⟩ := ramp_int 5.5 (by norm_num : (0:ℝ) < 11)
    obtain ⟨q,eq⟩ := ramp_int 3.1 (by norm_num : (0:ℝ) < 6.5)
    have io : Integrable old := (i.const_mul 9).add (p.const_mul 0.001)
    have ir : Integrable recent := (j.const_mul 94).add (q.const_mul 0.4)
    refine ⟨io.add ir, ?_⟩
    have der (x : ℝ) (_ : x ∈ Ici 5.5) :
            HasDerivAt (fun t => -(t*phi t)) (x^2 * phi x - phi x) x := by
        apply ((hasDerivAt_id' x).mul (hasDerivAt_phi x)).neg.congr_deriv
        ring
    have h := integral_Ioi_of_hasDerivAt_of_tendsto' der
        ((integrable_pow_phi 2).integrableOn.sub phi_integrable.integrableOn)
        tendsto_mul_phi.neg
    rw [integral_sub (integrable_pow_phi 2).integrableOn phi_integrable.integrableOn] at h
    rw [integral_add io ir]
    unfold old recent
    rw [integral_add (i.const_mul _) (p.const_mul _), integral_add (j.const_mul _) (q.const_mul _),
        integral_const_mul, integral_const_mul, integral_const_mul, integral_const_mul,
        integral_indicator measurableSet_Ioi, integral_indicator measurableSet_Ioi, ep, eq]
    have l := Q_le_phi_div (by norm_num : (0:ℝ) < 5.5)
    have r := Q_le_phi_div (by norm_num : (0:ℝ) < 3.1)
    have pl : phi 5.5 ≤ 0.000001 :=
        (lin_phi_le (E := 0.000001) (by exp_bound)).trans (by norm_num)
    have pr : phi 3.1 ≤ 0.0033 :=
        (lin_phi_le (E := 0.00825) (by exp_bound)).trans (by norm_num)
    unfold Q at l r
    rw [sub_eq_iff_eq_add.mp h]
    rw [le_div_iff₀ (by norm_num)] at l r
    norm_num at l r ⊢
    norm_num at pl pr
    linarith only [l,r,pl,pr]

private theorem charge_bound {a b c : ℝ} (ha : a ∈ Icc (31.75 : ℝ) 32.25)
        (hb : b-a ∈ Ioo (8.8125 : ℝ) 10.0625) :
        let z := c+9.6875
        (∫⁻ y, surcharge ⟨b,z,z⟩ (shortHistory a b c) y) ≤ ENNReal.ofReal (survival b*0.17) := by
    intro z
    obtain ⟨low, high⟩ := ratios ha hb
    have w : 0 < survival b := Anchor.source_Ioi _
    let f := fun x => old x + recent x
    have nn (x : ℝ) : 0 ≤ f x := by
        have := phi_pos x
        unfold f old recent ramp
        simp only [indicator]
        split_ifs <;> positivity
    have i : Integrable (fun y => survival b*f (z-y)) :=
        (account.1.comp_sub_left z).const_mul _
    refine le_trans (b := ∫⁻ y, ENNReal.ofReal (survival b * f (z-y))) ?_ ?_
    · apply lintegral_mono
      intro y
      apply iSup_le
      rintro ⟨p,_,u,v,hu,hv,lo,stripBound,sum⟩
      apply ENNReal.ofReal_le_ofReal
      unfold f
      rw [mul_add]
      exact (fee_bound hu.pos hv.pos sum).trans
          (add_le_add (prior_bound high hu rfl) (recent_bound ha low hv lo stripBound rfl))
    rw [← ofReal_integral_eq_lintegral_ofReal i
        (.of_forall fun _ => mul_nonneg w.le (nn _)), integral_const_mul, integral_sub_left_eq_self]
    exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left account.2 w.le)

/-- The tangent at excess 0.6 is valid on the entire clipped cone.
After subtracting the replacement's travel only two excess moments remain. -/
private theorem saving {b : ℝ} (hb : 40 ≤ b) :
        (∫⁻ x in Ioi b, ENNReal.ofReal ((b+4.1875-x)^2/25) ∂source) +
            ENNReal.ofReal (survival b*0.17) < coneCost b ((5.5-0.68)^2/25) := by
    let g := fun x => (b+4.1875-x)^2/25
    let f := fun x => (4.82^2-0.6^2-2*(4.82-0.6)*(x-b))/25
    have gi : Integrable g source :=
        (((moderate_const _).sub moderate_id).sq.integrable 0 25).div_const _
    have li := (moderate_id.sub (moderate_const b)).integrable 0 25
    have fi : Integrable f source :=
        ((integrable_const _).sub (li.const_mul _)).div_const _
    have cone_lower' : ENNReal.ofReal (∫ x in Ioi b, f x ∂source) ≤
            coneCost b ((5.5-0.68)^2/25) := by
        refine (positive_integral (fi.restrict (s := Ioi b))).trans ?_
        apply lintegral_mono_ae
        filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
        apply ENNReal.ofReal_le_ofReal
        unfold cone f
        rw [abs_of_nonneg (sub_nonneg.mpr (mem_Ioi.mp hx).le),
            mul_div_cancel₀ _ (by norm_num : (25:ℝ) ≠ 0), Real.sqrt_sq (by norm_num)]
        apply div_le_div_of_nonneg_right _ (by norm_num)
        let u := max 0 (5.5-0.68-(x-b))
        have e : 5.5-0.68-(x-b) ≤ u := le_max_right _ _
        have s := sq_nonneg (u-4.22)
        unfold u at e s
        linarith only [e,s]
    have w : 0 < survival b := Anchor.source_Ioi _
    have gn : ∀ x, 0 ≤ g x := by intro x; unfold g; positivity
    have m : Excess.mean b - b ≤ 0.625 := by
        have pos : 0 < b := by linarith
        exact (Excess.mean_le pos).trans ((div_le_iff₀ pos).mpr (by linarith))
    have r : Excess.raw b ≤ 0.78125 := by
        have n : 0 ≤ Excess.raw b := integral_nonneg fun _ => sq_nonneg _
        linarith only [Excess.moment_bound b, m, mul_le_mul_of_nonneg_right hb n]
    have gap : 0.17 < ∫ x, (f x - g x) ∂Excess.law b := by
        have id (x : ℝ) : f x - g x =
                (4.82^2-0.6^2-4.1875^2-0.065*(x-b)-(x-b)^2)/25 := by
            unfold f g
            ring
        have l := Excess.moderate b (moderate_id.sub (moderate_const b))
        have q := Excess.moderate b (moderate_id.sub (moderate_const b)).sq
        simp_rw [id]
        have diff : Integrable (fun x => 4.82^2-0.6^2-4.1875^2-0.065*(x-b)) (Excess.law b) :=
            (integrable_const _).sub (l.const_mul _)
        rw [integral_div, integral_sub diff q,
            integral_sub (integrable_const _) (l.const_mul _), integral_const_mul,
            Moments.constant, Excess.average]
        unfold Excess.raw at r
        linarith only [m,r]
    rw [integral_sub (Excess.integrable b fi) (Excess.integrable b gi)] at gap
    have price := mul_lt_mul_of_pos_left gap w
    rw [mul_sub, Excess.physical, Excess.physical] at price
    have g₀ : 0 ≤ ∫ x in Ioi b, g x ∂source := integral_nonneg gn
    have p₀ := mul_nonneg w.le (show (0:ℝ) ≤ 0.17 by norm_num)
    change (∫⁻ x in Ioi b, ENNReal.ofReal (g x) ∂source) + _ < _
    rw [← ofReal_integral_eq_lintegral_ofReal gi.restrict (.of_forall gn),
        ← ENNReal.ofReal_add g₀ p₀]
    exact ((ENNReal.ofReal_lt_ofReal_iff_of_nonneg (add_nonneg g₀ p₀)).mpr
        (by linarith only [price])).trans_le cone_lower'

theorem exit_force (a c : ℝ) (ha : a ∈ Icc (31.75 : ℝ) 32.25)
        (hc : c-a ∈ Ioo (53/16 : ℝ) (73/16)) :
        ExitGain (c+5.5) ((5.5-0.68)^2/25) (shortHistory a (c+5.5) c) := by
    have e := charge_bound (b := c+5.5) (c := c) ha
        ⟨by linarith [hc.1], by linarith [hc.2]⟩
    refine ⟨c+9.6875, ?_⟩
    refine (add_le_add le_rfl e).trans_lt ?_
    have h := saving (b := c+5.5) (by linarith [ha.1, hc.1])
    simpa only [travel, Insertion.send, ite_self,
        show c+5.5+4.1875 = c+9.6875 by ring] using h

end

end Witsenhausen.Anchor.Discharge.FifthGain
