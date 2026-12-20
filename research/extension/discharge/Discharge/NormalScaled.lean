import Discharge.BinaryQCore
import Mathlib.Analysis.Real.Pi.Bounds

/-! High-precision (12+ digit) pure-`Nat` certified bounds for `phi 0`, `sourcePDF`, and
rescaled `survival` (`exp sh * survival x`) via depth-12/13 Laplace continued-fraction
convergents of Mills' ratio, plus a 15-term alternating Maclaurin lower bound for `Q t`
on `t ∈ [0, 2.5]`. Shared by `LocationCells.prices` and `CalibrationCells.strip.cells`. -/

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.NormalScaled

open Witsenhausen.Anchor Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.TriplesCert

/-! ### Part 1: 12-digit certified bounds for `phi 0 = 1 / √(2π)` -/

def phi0Dn : ℕ := 7018266817804
def phi0Up : ℕ := 7018266817807

theorem phi0Dn_le : (phi0Dn : ℝ) / S ≤ phi 0 := by
  have hpi : Real.pi < 3.141592653589794 := by linarith [Real.pi_lt_d20]
  have hsq : ((phi0Dn : ℝ) / S) ^ 2 ≤ (1 / Real.sqrt (2 * Real.pi)) ^ 2 := by
    rw [div_pow, div_pow, one_pow, Real.sq_sqrt (by positivity)]
    rw [div_le_div_iff₀ (by unfold S; positivity) (by positivity)]
    have hnum : (phi0Dn : ℝ) ^ 2 * (2 * 3.141592653589794) ≤ (S : ℝ) ^ 2 := by
      unfold phi0Dn S; norm_num
    nlinarith [sq_nonneg (phi0Dn : ℝ)]
  have hphi : phi 0 = 1 / Real.sqrt (2 * Real.pi) := by
    rw [phi, gaussianPDFReal]; norm_num [one_div]
  rw [hphi]
  exact le_of_sq_le_sq hsq (by positivity)

theorem le_phi0Up : phi 0 ≤ (phi0Up : ℝ) / S := by
  have hpi : 3.141592653589793 < Real.pi := by linarith [Real.pi_gt_d20]
  have hsq : (1 / Real.sqrt (2 * Real.pi)) ^ 2 ≤ ((phi0Up : ℝ) / S) ^ 2 := by
    rw [div_pow, div_pow, one_pow, Real.sq_sqrt (by positivity)]
    rw [div_le_div_iff₀ (by positivity) (by unfold S; positivity)]
    have hnum : (S : ℝ) ^ 2 ≤ (phi0Up : ℝ) ^ 2 * (2 * 3.141592653589793) := by
      unfold phi0Up S; norm_num
    nlinarith [sq_nonneg (phi0Up : ℝ)]
  have hphi : phi 0 = 1 / Real.sqrt (2 * Real.pi) := by
    rw [phi, gaussianPDFReal]; norm_num [one_div]
  rw [hphi]
  exact le_of_sq_le_sq hsq (by unfold phi0Up S; positivity)

/-! ### Part 2: Depth-12/13 Laplace CF bounds for Mills' ratio `Q t / phi t` -/

private def N12 : List ℝ := [46080, 0, 187425, 0, 114765, 0, 23814, 0, 2070, 0, 77, 0, 1]
private def D12 : List ℝ := [0, 135135, 0, 270270, 0, 135135, 0, 25740, 0, 2145, 0, 78, 0, 1]
private def R12 : List ℝ := [0, 89055, 0, 82845, 0, 20370, 0, 1926, 0, 75, 0, 1]

private def N13 : List ℝ := [0, 509985, 0, 729330, 0, 278019, 0, 42300, 0, 2915, 0, 90, 0, 1]
private def D13 : List ℝ := [135135, 0, 945945, 0, 945945, 0, 315315, 0, 45045, 0, 3003, 0, 91, 0, 1]
private def R13 : List ℝ := [135135, 0, 435960, 0, 216615, 0, 37296, 0, 2745, 0, 88, 0, 1]

theorem Q_le_mills12 {t : ℝ} (ht : 0 < t) :
    Q t ≤ phi t * ((1 + 77 / t ^ 2 + 2070 / t ^ 4 + 23814 / t ^ 6 + 114765 / t ^ 8 +
      187425 / t ^ 10 + 46080 / t ^ 12) /
      (t * (1 + 78 / t ^ 2 + 2145 / t ^ 4 + 25740 / t ^ 6 + 135135 / t ^ 8 +
      270270 / t ^ 10 + 135135 / t ^ 12))) := by
  have hN : ∀ a ∈ N12, 0 ≤ a := by intro a ha; simp only [N12, List.mem_cons, List.not_mem_nil, or_false] at ha; rcases ha with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num
  have hD : ∀ a ∈ D12, 0 ≤ a := by intro a ha; simp only [D12, List.mem_cons, List.not_mem_nil, or_false] at ha; rcases ha with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num
  have hR : ∀ a ∈ R12, 0 ≤ a := by intro a ha; simp only [R12, List.mem_cons, List.not_mem_nil, or_false] at ha; rcases ha with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num
  have hDt : 0 < pe D12 t := by simp only [D12, pe]; positivity
  have hDR : ∀ x, pe D12 x - x * pe N12 x = pe R12 x := fun x => by simp only [D12, N12, R12, pe]; ring
  have hid : ∀ x, x * pe N12 x * pe D12 x - (pe (pd N12) x * pe D12 x - pe N12 x * pe (pd D12) x) -
      pe D12 x ^ 2 = 6227020800 := fun x => by simp only [N12, D12, pd, padd, pe]; ring
  obtain ⟨hd, hn⟩ := cf_aux ht hN hD hR hDt hDR
  have hq := Q_le_ratio ht hd hn hid (by norm_num)
  refine hq.trans_eq ?_
  have hne : pe D12 t ≠ 0 := hDt.ne'
  have hne2 : t * (1 + 78 / t ^ 2 + 2145 / t ^ 4 + 25740 / t ^ 6 + 135135 / t ^ 8 +
      270270 / t ^ 10 + 135135 / t ^ 12) ≠ 0 := by positivity
  rw [mul_div_assoc]
  congr 1
  rw [div_eq_div_iff hne hne2]
  simp only [N12, D12, pe]
  field_simp [ht.ne']; ring

theorem mills13_le_Q {t : ℝ} (ht : 1 ≤ t) :
    phi t * ((1 + 90 / t ^ 2 + 2915 / t ^ 4 + 42300 / t ^ 6 + 278019 / t ^ 8 +
      729330 / t ^ 10 + 509985 / t ^ 12) /
      (t * (1 + 91 / t ^ 2 + 3003 / t ^ 4 + 45045 / t ^ 6 + 315315 / t ^ 8 +
      945945 / t ^ 10 + 945945 / t ^ 12 + 135135 / t ^ 14))) ≤ Q t := by
  have ht0 : 0 < t := by linarith
  have hN : ∀ a ∈ N13, 0 ≤ a := by intro a ha; simp only [N13, List.mem_cons, List.not_mem_nil, or_false] at ha; rcases ha with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num
  have hD : ∀ a ∈ D13, 0 ≤ a := by intro a ha; simp only [D13, List.mem_cons, List.not_mem_nil, or_false] at ha; rcases ha with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num
  have hR : ∀ a ∈ R13, 0 ≤ a := by intro a ha; simp only [R13, List.mem_cons, List.not_mem_nil, or_false] at ha; rcases ha with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num
  have hDt : 0 < pe D13 t := by simp only [D13, pe]; positivity
  have hDR : ∀ x, pe D13 x - x * pe N13 x = pe R13 x := fun x => by simp only [D13, N13, R13, pe]; ring
  have hid : ∀ x, x * pe N13 x * pe D13 x - (pe (pd N13) x * pe D13 x - pe N13 x * pe (pd D13) x) -
      pe D13 x ^ 2 = -87178291200 := fun x => by simp only [N13, D13, pd, padd, pe]; ring
  obtain ⟨hd, hn⟩ := cf_aux ht0 hN hD hR hDt hDR
  have hbig : ∀ x, t ≤ x → -(-87178291200 : ℝ) ≤ pe D13 x ^ 2 := by
    intro x hx
    have hx1 : 1 ≤ x := ht.trans hx
    have hd_ge : (2390480 : ℝ) ≤ pe D13 x := by
      have h1 : pe D13 1 = 2390480 := by simp only [D13, pe]; norm_num
      rw [← h1]
      exact pe_mono hD zero_le_one hx1
    nlinarith
  have hq := ratio_le_Q ht0 hd hn hid (by norm_num) hbig
  refine le_trans (le_of_eq ?_) hq
  have hne : pe D13 t ≠ 0 := hDt.ne'
  have hne2 : t * (1 + 91 / t ^ 2 + 3003 / t ^ 4 + 45045 / t ^ 6 + 315315 / t ^ 8 +
      945945 / t ^ 10 + 945945 / t ^ 12 + 135135 / t ^ 14) ≠ 0 := by positivity
  rw [mul_div_assoc]
  congr 1
  rw [div_eq_div_iff hne2 hne]
  simp only [N13, D13, pe]
  field_simp [ht0.ne']; ring

/-! ### Part 3: Pure-`Nat` evaluators for `Mills(t)`, `exp sh * sourcePDF(x)`, `exp sh * survival(x)` -/

/-- Horner evaluation of a nonnegative integer-coefficient polynomial at `u` (scaled by `S`). -/
def hornerDn : List ℕ → ℕ → ℕ
  | [], _ => 0
  | [c], _ => Nat.mul c S
  | c :: cs, u => Nat.add (Nat.mul c S) (nmulDn u (hornerDn cs u))

def hornerUp : List ℕ → ℕ → ℕ
  | [], _ => 0
  | [c], _ => Nat.mul c S
  | c :: cs, u => Nat.add (Nat.mul c S) (nmulUp u (hornerUp cs u))

private theorem hornerDn_le (cs : List ℕ) {u : ℕ} {uR : ℝ} (hu : (u : ℝ) / S ≤ uR) :
    (hornerDn cs u : ℝ) / S ≤ pe (cs.map Nat.cast) uR := by
  induction cs with
  | nil => simp [hornerDn, pe]
  | cons c cs ih =>
    cases cs with
    | nil =>
      simp only [hornerDn, List.map, pe, mul_zero, add_zero, Nat.mul_eq, Nat.cast_mul]
      rw [mul_div_cancel_right₀ _ S_pos.ne']
    | cons c2 cs2 =>
      change ((Nat.add (Nat.mul c S) (nmulDn u (hornerDn (c2 :: cs2) u)) : ℕ) : ℝ) / S ≤
        (c : ℝ) + uR * pe ((c2 :: cs2).map Nat.cast) uR
      rw [Nat.add_eq, Nat.mul_eq, Nat.cast_add, Nat.cast_mul, add_div, mul_div_cancel_right₀ _ S_pos.ne']
      have h1 := nmulDn_le u (hornerDn (c2 :: cs2) u)
      have h2 : (u : ℝ) / S * ((hornerDn (c2 :: cs2) u : ℝ) / S) ≤ uR * pe ((c2 :: cs2).map Nat.cast) uR :=
        mul_le_mul hu ih (div_nonneg (Nat.cast_nonneg _) S_pos.le) ((div_nonneg (Nat.cast_nonneg _) S_pos.le).trans hu)
      linarith

private theorem le_hornerUp (cs : List ℕ) {u : ℕ} {uR : ℝ} (hu0 : 0 ≤ uR) (hu : uR ≤ (u : ℝ) / S) :
    pe (cs.map Nat.cast) uR ≤ (hornerUp cs u : ℝ) / S := by
  induction cs with
  | nil => simp [hornerUp, pe]
  | cons c cs ih =>
    cases cs with
    | nil =>
      simp only [hornerUp, List.map, pe, mul_zero, add_zero, Nat.mul_eq, Nat.cast_mul]
      rw [mul_div_cancel_right₀ _ S_pos.ne']
    | cons c2 cs2 =>
      change (c : ℝ) + uR * pe ((c2 :: cs2).map Nat.cast) uR ≤
        ((Nat.add (Nat.mul c S) (nmulUp u (hornerUp (c2 :: cs2) u)) : ℕ) : ℝ) / S
      rw [Nat.add_eq, Nat.mul_eq, Nat.cast_add, Nat.cast_mul, add_div, mul_div_cancel_right₀ _ S_pos.ne']
      have hpe_nn : 0 ≤ pe ((c2 :: cs2).map Nat.cast) uR :=
        pe_nonneg (by intro a ha; simp only [List.mem_map] at ha; rcases ha with ⟨n, _, rfl⟩; exact Nat.cast_nonneg n) hu0
      have h1 := le_nmulUp u (hornerUp (c2 :: cs2) u)
      have h2 : uR * pe ((c2 :: cs2).map Nat.cast) uR ≤ (u : ℝ) / S * ((hornerUp (c2 :: cs2) u : ℝ) / S) :=
        mul_le_mul hu ih hpe_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)
      linarith

def p12Coeffs : List ℕ := [1, 77, 2070, 23814, 114765, 187425, 46080]
def q12Coeffs : List ℕ := [1, 78, 2145, 25740, 135135, 270270, 135135]
def p13Coeffs : List ℕ := [1, 90, 2915, 42300, 278019, 729330, 509985]
def q13Coeffs : List ℕ := [1, 91, 3003, 45045, 315315, 945945, 945945, 135135]

def millsUp12 (t : ℕ) : ℕ :=
  let t2Dn := nmulDn t t
  let t2Up := nmulUp t t
  let uDn := nsdivDn S t2Up
  let uUp := nsdivUp S t2Dn
  let num := hornerUp p12Coeffs uUp
  let den := nmulDn t (hornerDn q12Coeffs uDn)
  nsdivUp num den

def millsDn13 (t : ℕ) : ℕ :=
  let t2Dn := nmulDn t t
  let t2Up := nmulUp t t
  let uDn := nsdivDn S t2Up
  let uUp := nsdivUp S t2Dn
  let num := hornerDn p13Coeffs uDn
  let den := nmulUp t (hornerUp q13Coeffs uUp)
  nsdivDn num den

theorem millsUp12_sound {t : ℕ} (ht : 0 < t)
    (ht2 : 0 < nmulDn t t) (hden : 0 < nmulDn t (hornerDn q12Coeffs (nsdivDn S (nmulUp t t)))) :
    Q ((t : ℝ) / S) ≤ phi ((t : ℝ) / S) * ((millsUp12 t : ℝ) / S) := by
  set tR : ℝ := (t : ℝ) / S
  have htR : 0 < tR := div_pos (Nat.cast_pos.mpr ht) S_pos
  have huR : 0 < 1 / tR ^ 2 := by positivity
  have ht2Up_pos : 0 < nmulUp t t := by
    have h1 : (0 : ℝ) < tR ^ 2 := sq_pos_of_pos htR
    have h2 : tR ^ 2 ≤ (nmulUp t t : ℝ) / S := by simpa [sq] using le_nmulUp t t
    have h3 : (0 : ℝ) < (nmulUp t t : ℝ) := (div_pos_iff_of_pos_right S_pos).mp (h1.trans_le h2)
    exact_mod_cast h3
  have huDn : (nsdivDn S (nmulUp t t) : ℝ) / S ≤ 1 / tR ^ 2 := by
    have h1 := nsdivDn_le S ht2Up_pos
    rw [div_self S_pos.ne'] at h1
    have h2 : tR ^ 2 ≤ (nmulUp t t : ℝ) / S := by simpa [sq] using le_nmulUp t t
    exact h1.trans (one_div_le_one_div_of_le (sq_pos_of_pos htR) h2)
  have huUp : 1 / tR ^ 2 ≤ (nsdivUp S (nmulDn t t) : ℝ) / S := by
    have h1 := le_nsdivUp S ht2
    rw [div_self S_pos.ne'] at h1
    have h2 : (nmulDn t t : ℝ) / S ≤ tR ^ 2 := by simpa [sq] using nmulDn_le t t
    have h2p : (0 : ℝ) < (nmulDn t t : ℝ) / S := div_pos (Nat.cast_pos.mpr ht2) S_pos
    exact (one_div_le_one_div_of_le h2p h2).trans h1
  have hnum := le_hornerUp p12Coeffs huR.le huUp
  have hden1 := hornerDn_le q12Coeffs huDn
  have hden2 : (nmulDn t (hornerDn q12Coeffs (nsdivDn S (nmulUp t t))) : ℝ) / S ≤
      tR * pe (q12Coeffs.map Nat.cast) (1 / tR ^ 2) :=
    (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_left hden1 htR.le)
  have hpeP : pe (p12Coeffs.map Nat.cast) (1 / tR ^ 2) =
      1 + 77 / tR ^ 2 + 2070 / tR ^ 4 + 23814 / tR ^ 6 + 114765 / tR ^ 8 +
        187425 / tR ^ 10 + 46080 / tR ^ 12 := by
    simp only [p12Coeffs, List.map, pe]; field_simp [htR.ne']; ring
  have hpeQ : pe (q12Coeffs.map Nat.cast) (1 / tR ^ 2) =
      1 + 78 / tR ^ 2 + 2145 / tR ^ 4 + 25740 / tR ^ 6 + 135135 / tR ^ 8 +
        270270 / tR ^ 10 + 135135 / tR ^ 12 := by
    simp only [q12Coeffs, List.map, pe]; field_simp [htR.ne']; ring
  have hratio : pe (p12Coeffs.map Nat.cast) (1 / tR ^ 2) / (tR * pe (q12Coeffs.map Nat.cast) (1 / tR ^ 2)) ≤
      (millsUp12 t : ℝ) / S := by
    have hdiv := le_nsdivUp (hornerUp p12Coeffs (nsdivUp S (nmulDn t t))) hden
    have hnum_nn : 0 ≤ pe (p12Coeffs.map Nat.cast) (1 / tR ^ 2) := by rw [hpeP]; positivity
    have hden_pos : (0 : ℝ) < (nmulDn t (hornerDn q12Coeffs (nsdivDn S (nmulUp t t))) : ℝ) / S :=
      div_pos (Nat.cast_pos.mpr hden) S_pos
    exact (div_le_div₀ ((hnum_nn).trans hnum) hnum hden_pos hden2).trans hdiv
  refine (Q_le_mills12 htR).trans ?_
  rw [← hpeP, ← hpeQ]
  exact mul_le_mul_of_nonneg_left hratio (phi_pos _).le

theorem millsDn13_sound {t : ℕ} (ht : S ≤ t) (ht2 : 0 < nmulDn t t) :
    phi ((t : ℝ) / S) * ((millsDn13 t : ℝ) / S) ≤ Q ((t : ℝ) / S) := by
  set tR : ℝ := (t : ℝ) / S
  have ht1 : 1 ≤ tR := by
    rw [one_le_div S_pos]; exact_mod_cast ht
  have htR : 0 < tR := by linarith
  have huR : 0 < 1 / tR ^ 2 := by positivity
  have ht2Up_pos : 0 < nmulUp t t := by
    have h1 : (0 : ℝ) < tR ^ 2 := sq_pos_of_pos htR
    have h2 : tR ^ 2 ≤ (nmulUp t t : ℝ) / S := by simpa [sq] using le_nmulUp t t
    have h3 : (0 : ℝ) < (nmulUp t t : ℝ) := (div_pos_iff_of_pos_right S_pos).mp (h1.trans_le h2)
    exact_mod_cast h3
  have huDn : (nsdivDn S (nmulUp t t) : ℝ) / S ≤ 1 / tR ^ 2 := by
    have h1 := nsdivDn_le S ht2Up_pos
    rw [div_self S_pos.ne'] at h1
    have h2 : tR ^ 2 ≤ (nmulUp t t : ℝ) / S := by simpa [sq] using le_nmulUp t t
    exact h1.trans (one_div_le_one_div_of_le (sq_pos_of_pos htR) h2)
  have huUp : 1 / tR ^ 2 ≤ (nsdivUp S (nmulDn t t) : ℝ) / S := by
    have h1 := le_nsdivUp S ht2
    rw [div_self S_pos.ne'] at h1
    have h2 : (nmulDn t t : ℝ) / S ≤ tR ^ 2 := by simpa [sq] using nmulDn_le t t
    have h2p : (0 : ℝ) < (nmulDn t t : ℝ) / S := div_pos (Nat.cast_pos.mpr ht2) S_pos
    exact (one_div_le_one_div_of_le h2p h2).trans h1
  have hnum := hornerDn_le p13Coeffs huDn
  have hden1 := le_hornerUp q13Coeffs huR.le huUp
  have hden2 : tR * pe (q13Coeffs.map Nat.cast) (1 / tR ^ 2) ≤
      (nmulUp t (hornerUp q13Coeffs (nsdivUp S (nmulDn t t))) : ℝ) / S :=
    (mul_le_mul_of_nonneg_left hden1 htR.le).trans (le_nmulUp _ _)
  have hpeP : pe (p13Coeffs.map Nat.cast) (1 / tR ^ 2) =
      1 + 90 / tR ^ 2 + 2915 / tR ^ 4 + 42300 / tR ^ 6 + 278019 / tR ^ 8 +
        729330 / tR ^ 10 + 509985 / tR ^ 12 := by
    simp only [p13Coeffs, List.map, pe]; field_simp [htR.ne']; ring
  have hpeQ : pe (q13Coeffs.map Nat.cast) (1 / tR ^ 2) =
      1 + 91 / tR ^ 2 + 3003 / tR ^ 4 + 45045 / tR ^ 6 + 315315 / tR ^ 8 +
        945945 / tR ^ 10 + 945945 / tR ^ 12 + 135135 / tR ^ 14 := by
    simp only [q13Coeffs, List.map, pe]; field_simp [htR.ne']; ring
  have hdenQ_pos : 0 < tR * pe (q13Coeffs.map Nat.cast) (1 / tR ^ 2) := by rw [hpeQ]; positivity
  have hdenNat_pos : 0 < nmulUp t (hornerUp q13Coeffs (nsdivUp S (nmulDn t t))) := by
    have h1 : (0 : ℝ) < (nmulUp t (hornerUp q13Coeffs (nsdivUp S (nmulDn t t))) : ℝ) / S :=
      hdenQ_pos.trans_le hden2
    exact_mod_cast (div_pos_iff_of_pos_right S_pos).mp h1
  have hratio : (millsDn13 t : ℝ) / S ≤
      pe (p13Coeffs.map Nat.cast) (1 / tR ^ 2) / (tR * pe (q13Coeffs.map Nat.cast) (1 / tR ^ 2)) := by
    have hdiv := nsdivDn_le (hornerDn p13Coeffs (nsdivDn S (nmulUp t t))) hdenNat_pos
    have hnum_nn : 0 ≤ pe (p13Coeffs.map Nat.cast) (1 / tR ^ 2) := by rw [hpeP]; positivity
    exact hdiv.trans (div_le_div₀ hnum_nn hnum hdenQ_pos hden2)
  refine le_trans ?_ (mills13_le_Q ht1)
  rw [← hpeP, ← hpeQ]
  exact mul_le_mul_of_nonneg_left hratio (phi_pos _).le

/-- Rescaled Gaussian `exp(sh - x^2/50)` bounds in pure `Nat` (`x` scaled by `S`, `sh : ℕ`). -/
def gaussScaledDn (sh x : ℕ) : ℕ :=
  let eUp := ndivUp (nmulUp x x) 50
  expSNDn (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos eUp))

def gaussScaledUp (sh x : ℕ) : ℕ :=
  let eDn := Nat.div (nmulDn x x) 50
  expSNUp (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos eDn))

theorem gaussScaledDn_le (sh x : ℕ) :
    (gaussScaledDn sh x : ℝ) / S ≤ Real.exp ((sh : ℝ) - ((x : ℝ) / S) ^ 2 / 50) := by
  have he : ((x : ℝ) / S) ^ 2 / 50 ≤ ((ndivUp (nmulUp x x) 50 : ℕ) : ℝ) / S := by
    have h1 : ((x : ℝ) / S) ^ 2 ≤ (nmulUp x x : ℝ) / S := by simpa [sq] using le_nmulUp x x
    exact (div_le_div_of_nonneg_right h1 (by norm_num)).trans (le_ndivUp _ (by decide : 0 < 50))
  have hsh : (SN.pos (Nat.mul sh S)).toReal = (sh : ℝ) := by
    rw [SN.toReal_pos, Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne']
  have hsub : (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos (ndivUp (nmulUp x x) 50))).toReal ≤
      (sh : ℝ) - ((x : ℝ) / S) ^ 2 / 50 := by
    rw [SN.toReal_sub, hsh, SN.toReal_pos]; linarith
  exact (expSNDn_le _).trans (Real.exp_le_exp.mpr hsub)

theorem le_gaussScaledUp (sh x : ℕ)
    (hok : (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos (Nat.div (nmulDn x x) 50))).neg = false →
      0 < expNegDn (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos (Nat.div (nmulDn x x) 50))).mag) :
    Real.exp ((sh : ℝ) - ((x : ℝ) / S) ^ 2 / 50) ≤ (gaussScaledUp sh x : ℝ) / S := by
  have he : ((Nat.div (nmulDn x x) 50 : ℕ) : ℝ) / S ≤ ((x : ℝ) / S) ^ 2 / 50 := by
    have h1 : (nmulDn x x : ℝ) / S ≤ ((x : ℝ) / S) ^ 2 := by simpa [sq] using nmulDn_le x x
    have h2 : ((Nat.div (nmulDn x x) 50 : ℕ) : ℝ) ≤ (nmulDn x x : ℝ) / 50 := by
      have : (Nat.div (nmulDn x x) 50) * 50 ≤ nmulDn x x := Nat.div_mul_le_self _ _
      have : ((Nat.div (nmulDn x x) 50 : ℕ) : ℝ) * 50 ≤ (nmulDn x x : ℝ) := by exact_mod_cast this
      linarith
    calc ((Nat.div (nmulDn x x) 50 : ℕ) : ℝ) / S ≤ ((nmulDn x x : ℝ) / 50) / S :=
          div_le_div_of_nonneg_right h2 S_pos.le
      _ = ((nmulDn x x : ℝ) / S) / 50 := by ring
      _ ≤ ((x : ℝ) / S) ^ 2 / 50 := div_le_div_of_nonneg_right h1 (by norm_num)
  have hsh : (SN.pos (Nat.mul sh S)).toReal = (sh : ℝ) := by
    rw [SN.toReal_pos, Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne']
  have hsub : (sh : ℝ) - ((x : ℝ) / S) ^ 2 / 50 ≤
      (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos (Nat.div (nmulDn x x) 50))).toReal := by
    rw [SN.toReal_sub, hsh, SN.toReal_pos]; linarith
  exact (Real.exp_le_exp.mpr hsub).trans (le_expSNUp _ hok)

/-- Scaled `exp sh * sourcePDF (x / S)` bounds. -/
def pdfScaledDn (sh x : ℕ) : ℕ := Nat.div (nmulDn phi0Dn (gaussScaledDn sh x)) 5
def pdfScaledUp (sh x : ℕ) : ℕ := ndivUp (nmulUp phi0Up (gaussScaledUp sh x)) 5

theorem pdfScaledDn_le (sh x : ℕ) :
    (pdfScaledDn sh x : ℝ) / S ≤ Real.exp sh * sourcePDF ((x : ℝ) / S) := by
  have hpdf : Real.exp sh * sourcePDF ((x : ℝ) / S) =
      (phi 0 * Real.exp ((sh : ℝ) - ((x : ℝ) / S) ^ 2 / 50)) / 5 := by
    rw [sourcePDF, source_pdf, phi_exp]
    rw [show (5⁻¹ * ((x : ℝ) / S)) ^ 2 / 2 = ((x : ℝ) / S) ^ 2 / 50 by ring]
    rw [sub_eq_add_neg, Real.exp_add]; ring
  rw [hpdf]
  have h1 : (nmulDn phi0Dn (gaussScaledDn sh x) : ℝ) / S ≤
      phi 0 * Real.exp ((sh : ℝ) - ((x : ℝ) / S) ^ 2 / 50) :=
    (nmulDn_le _ _).trans (mul_le_mul phi0Dn_le (gaussScaledDn_le sh x)
      (div_nonneg (Nat.cast_nonneg _) S_pos.le) (phi_pos 0).le)
  have h2 : ((Nat.div (nmulDn phi0Dn (gaussScaledDn sh x)) 5 : ℕ) : ℝ) ≤
      (nmulDn phi0Dn (gaussScaledDn sh x) : ℝ) / 5 := by
    have : Nat.div (nmulDn phi0Dn (gaussScaledDn sh x)) 5 * 5 ≤ nmulDn phi0Dn (gaussScaledDn sh x) :=
      Nat.div_mul_le_self _ _
    have : ((Nat.div (nmulDn phi0Dn (gaussScaledDn sh x)) 5 : ℕ) : ℝ) * 5 ≤
        (nmulDn phi0Dn (gaussScaledDn sh x) : ℝ) := by exact_mod_cast this
    linarith
  unfold pdfScaledDn
  calc ((Nat.div (nmulDn phi0Dn (gaussScaledDn sh x)) 5 : ℕ) : ℝ) / S
      ≤ ((nmulDn phi0Dn (gaussScaledDn sh x) : ℝ) / 5) / S := div_le_div_of_nonneg_right h2 S_pos.le
    _ = ((nmulDn phi0Dn (gaussScaledDn sh x) : ℝ) / S) / 5 := by ring
    _ ≤ _ := div_le_div_of_nonneg_right h1 (by norm_num)

theorem le_pdfScaledUp (sh x : ℕ)
    (hok : (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos (Nat.div (nmulDn x x) 50))).neg = false →
      0 < expNegDn (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos (Nat.div (nmulDn x x) 50))).mag) :
    Real.exp sh * sourcePDF ((x : ℝ) / S) ≤ (pdfScaledUp sh x : ℝ) / S := by
  have hpdf : Real.exp sh * sourcePDF ((x : ℝ) / S) =
      (phi 0 * Real.exp ((sh : ℝ) - ((x : ℝ) / S) ^ 2 / 50)) / 5 := by
    rw [sourcePDF, source_pdf, phi_exp]
    rw [show (5⁻¹ * ((x : ℝ) / S)) ^ 2 / 2 = ((x : ℝ) / S) ^ 2 / 50 by ring]
    rw [sub_eq_add_neg, Real.exp_add]; ring
  rw [hpdf]
  have h1 : phi 0 * Real.exp ((sh : ℝ) - ((x : ℝ) / S) ^ 2 / 50) ≤
      (nmulUp phi0Up (gaussScaledUp sh x) : ℝ) / S :=
    (mul_le_mul le_phi0Up (le_gaussScaledUp sh x hok) (Real.exp_pos _).le
      (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  exact (div_le_div_of_nonneg_right h1 (by norm_num)).trans (le_ndivUp _ (by decide : 0 < 5))

/-- Scaled `exp sh * survival (x / S)` bounds (works for ANY `x ≥ 5 * S`). -/
def survScaledDn (sh x : ℕ) : ℕ :=
  let tUp := ndivUp x 5
  let eUp := ndivUp (nmulUp tUp tUp) 2
  let gDn := expSNDn (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos eUp))
  nmulDn (nmulDn phi0Dn gDn) (millsDn13 tUp)

def survScaledUp (sh x : ℕ) : ℕ :=
  let tDn := Nat.div x 5
  let eDn := Nat.div (nmulDn tDn tDn) 2
  let gUp := expSNUp (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos eDn))
  nmulUp (nmulUp phi0Up gUp) (millsUp12 tDn)

theorem survScaledDn_le (sh x : ℕ) (hx : 5 * S ≤ x) (ht2 : 0 < nmulDn (ndivUp x 5) (ndivUp x 5)) :
    (survScaledDn sh x : ℝ) / S ≤ Real.exp sh * survival ((x : ℝ) / S) := by
  set tUp := ndivUp x 5
  have htx : ((x : ℝ) / S) / 5 ≤ (tUp : ℝ) / S := le_ndivUp x (by decide : 0 < 5)
  have htS : S ≤ tUp := by
    have h1 : (5 : ℝ) ≤ (x : ℝ) / S := by rw [le_div_iff₀ S_pos]; exact_mod_cast hx
    exact_mod_cast (one_le_div S_pos).mp (show (1 : ℝ) ≤ (tUp : ℝ) / S by linarith)
  have hQ_mono : Q ((tUp : ℝ) / S) ≤ survival ((x : ℝ) / S) := by
    rw [survival_eq, ← noise_Ioi, ← noise_Ioi]; exact measureReal_mono (Ioi_subset_Ioi htx)
  have hm := millsDn13_sound htS ht2
  have he : ((tUp : ℝ) / S) ^ 2 / 2 ≤ ((ndivUp (nmulUp tUp tUp) 2 : ℕ) : ℝ) / S := by
    have h1 : ((tUp : ℝ) / S) ^ 2 ≤ (nmulUp tUp tUp : ℝ) / S := by simpa [sq] using le_nmulUp tUp tUp
    exact (div_le_div_of_nonneg_right h1 (by norm_num)).trans (le_ndivUp _ (by decide : 0 < 2))
  have hsh : (SN.pos (Nat.mul sh S)).toReal = (sh : ℝ) := by
    rw [SN.toReal_pos, Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne']
  set gDn := expSNDn (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos (ndivUp (nmulUp tUp tUp) 2)))
  have hg : (gDn : ℝ) / S ≤ Real.exp ((sh : ℝ) - ((tUp : ℝ) / S) ^ 2 / 2) := by
    refine (expSNDn_le _).trans (Real.exp_le_exp.mpr ?_)
    rw [SN.toReal_sub, hsh, SN.toReal_pos]; linarith
  have hphi : (nmulDn phi0Dn gDn : ℝ) / S ≤ Real.exp sh * phi ((tUp : ℝ) / S) := by
    rw [phi_exp, mul_left_comm, ← Real.exp_add, ← sub_eq_add_neg]
    exact (nmulDn_le _ _).trans (mul_le_mul phi0Dn_le hg (div_nonneg (Nat.cast_nonneg _) S_pos.le) (phi_pos 0).le)
  have hprod : (survScaledDn sh x : ℝ) / S ≤ Real.exp sh * (phi ((tUp : ℝ) / S) * ((millsDn13 tUp : ℝ) / S)) := by
    unfold survScaledDn
    rw [← mul_assoc]
    exact (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_right hphi (div_nonneg (Nat.cast_nonneg _) S_pos.le))
  exact hprod.trans (mul_le_mul_of_nonneg_left (hm.trans hQ_mono) (Real.exp_pos _).le)

theorem le_survScaledUp (sh x : ℕ)
    (ht : 0 < Nat.div x 5)
    (ht2 : 0 < nmulDn (Nat.div x 5) (Nat.div x 5))
    (hden : 0 < nmulDn (Nat.div x 5) (hornerDn q12Coeffs (nsdivDn S (nmulUp (Nat.div x 5) (Nat.div x 5)))))
    (hok : (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos (Nat.div (nmulDn (Nat.div x 5) (Nat.div x 5)) 2))).neg = false →
      0 < expNegDn (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos (Nat.div (nmulDn (Nat.div x 5) (Nat.div x 5)) 2))).mag) :
    Real.exp sh * survival ((x : ℝ) / S) ≤ (survScaledUp sh x : ℝ) / S := by
  set tDn := Nat.div x 5
  have htx : (tDn : ℝ) / S ≤ ((x : ℝ) / S) / 5 := by
    have h1 : tDn * 5 ≤ x := Nat.div_mul_le_self x 5
    have h2 : (tDn : ℝ) * 5 ≤ (x : ℝ) := by exact_mod_cast h1
    have h3 : (tDn : ℝ) / S ≤ ((x : ℝ) / 5) / S := div_le_div_of_nonneg_right (by linarith) S_pos.le
    linarith [show ((x : ℝ) / 5) / S = ((x : ℝ) / S) / 5 by ring]
  have hQ_mono : survival ((x : ℝ) / S) ≤ Q ((tDn : ℝ) / S) := by
    rw [survival_eq, ← noise_Ioi, ← noise_Ioi]; exact measureReal_mono (Ioi_subset_Ioi htx)
  have hm := millsUp12_sound ht ht2 hden
  have he : ((Nat.div (nmulDn tDn tDn) 2 : ℕ) : ℝ) / S ≤ ((tDn : ℝ) / S) ^ 2 / 2 := by
    have h1 : (nmulDn tDn tDn : ℝ) / S ≤ ((tDn : ℝ) / S) ^ 2 := by simpa [sq] using nmulDn_le tDn tDn
    have h2 : ((Nat.div (nmulDn tDn tDn) 2 : ℕ) : ℝ) ≤ (nmulDn tDn tDn : ℝ) / 2 := by
      have : Nat.div (nmulDn tDn tDn) 2 * 2 ≤ nmulDn tDn tDn := Nat.div_mul_le_self _ _
      have : ((Nat.div (nmulDn tDn tDn) 2 : ℕ) : ℝ) * 2 ≤ (nmulDn tDn tDn : ℝ) := by exact_mod_cast this
      linarith
    calc ((Nat.div (nmulDn tDn tDn) 2 : ℕ) : ℝ) / S ≤ ((nmulDn tDn tDn : ℝ) / 2) / S :=
          div_le_div_of_nonneg_right h2 S_pos.le
      _ = ((nmulDn tDn tDn : ℝ) / S) / 2 := by ring
      _ ≤ ((tDn : ℝ) / S) ^ 2 / 2 := div_le_div_of_nonneg_right h1 (by norm_num)
  have hsh : (SN.pos (Nat.mul sh S)).toReal = (sh : ℝ) := by
    rw [SN.toReal_pos, Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne']
  set gUp := expSNUp (SN.sub (SN.pos (Nat.mul sh S)) (SN.pos (Nat.div (nmulDn tDn tDn) 2)))
  have hg : Real.exp ((sh : ℝ) - ((tDn : ℝ) / S) ^ 2 / 2) ≤ (gUp : ℝ) / S := by
    refine (Real.exp_le_exp.mpr ?_).trans (le_expSNUp _ hok)
    rw [SN.toReal_sub, hsh, SN.toReal_pos]; linarith
  have hphi : Real.exp sh * phi ((tDn : ℝ) / S) ≤ (nmulUp phi0Up gUp : ℝ) / S := by
    rw [phi_exp, mul_left_comm, ← Real.exp_add, ← sub_eq_add_neg]
    exact (mul_le_mul le_phi0Up hg (Real.exp_pos _).le (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  refine (mul_le_mul_of_nonneg_left (hQ_mono.trans hm) (Real.exp_pos _).le).trans ?_
  rw [← mul_assoc]
  exact (mul_le_mul_of_nonneg_right hphi (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)

/-! ### Part 4: Alternating Maclaurin lower bound for `Q t` on `t ≥ 0` (for `short` / `shortBin`) -/

private theorem exp_neg_alternating :
    ∀ (m : ℕ) (u : ℝ), 0 ≤ u →
      Real.exp (-u) ≤ ∑ k ∈ Finset.range (2 * m + 1), (-u) ^ k / (k.factorial : ℝ) := by
  intro m
  induction m with
  | zero =>
    intro u hu
    simp only [Nat.mul_zero, Nat.zero_add, Finset.sum_range_one, pow_zero, Nat.factorial_zero,
      Nat.cast_one, div_one]
    exact Real.exp_le_one_iff.mpr (by linarith)
  | succ m ih =>
    intro u hu
    -- First show odd partial sum ≤ exp(-u)
    set g : ℝ → ℝ := fun x => Real.exp (-x) - ∑ k ∈ Finset.range (2 * m + 2), (-x) ^ k / (k.factorial : ℝ)
    have hg0 : g 0 = 0 := by
      unfold g
      rw [neg_zero, Real.exp_zero, Finset.sum_range_succ']
      simp [Finset.sum_eq_zero]
    have hgd : ∀ x, HasDerivAt g
        ((∑ k ∈ Finset.range (2 * m + 1), (-x) ^ k / (k.factorial : ℝ)) - Real.exp (-x)) x := by
      intro x
      have h1 : HasDerivAt (fun x => Real.exp (-x)) (-Real.exp (-x)) x := by
        simpa using (hasDerivAt_neg x).exp
      have h2 : HasDerivAt (fun x => ∑ k ∈ Finset.range (2 * m + 2), (-x) ^ k / (k.factorial : ℝ))
          (-(∑ k ∈ Finset.range (2 * m + 1), (-x) ^ k / (k.factorial : ℝ))) x := by
        have hs := HasDerivAt.fun_sum (u := Finset.range (2 * m + 2))
          (A := fun k x => (-x) ^ k / (k.factorial : ℝ))
          (A' := fun k => if k = 0 then 0 else -((-x) ^ (k - 1) / ((k - 1).factorial : ℝ)))
          (x := x) fun k _ => by
            cases k with
            | zero => simpa using hasDerivAt_const x (1 : ℝ)
            | succ j =>
              simp only [Nat.succ_ne_zero, ↓reduceIte, Nat.add_sub_cancel]
              have hd := ((hasDerivAt_neg x).fun_pow (j + 1)).div_const ((j + 1).factorial : ℝ)
              refine hd.congr_deriv ?_
              rw [Nat.add_sub_cancel, Nat.factorial_succ, Nat.cast_mul]; field_simp
        refine hs.congr_deriv ?_
        rw [Finset.sum_range_succ', if_pos rfl, add_zero, ← Finset.sum_neg_distrib]
        apply Finset.sum_congr rfl; intro j _; simp
      refine (h1.sub h2).congr_deriv ?_; ring
    have hg_nn : ∀ x, 0 ≤ x → 0 ≤ g x := by
      intro x hx
      have hmono : MonotoneOn g (Ici 0) :=
        monotoneOn_of_deriv_nonneg (convex_Ici 0)
          (fun y _ => (hgd y).continuousAt.continuousWithinAt)
          (fun y _ => (hgd y).differentiableAt.differentiableWithinAt)
          (fun y hy => by rw [(hgd y).deriv]; exact sub_nonneg.mpr (ih y (interior_subset hy)))
      rw [← hg0]; exact hmono (left_mem_Ici) hx hx
    set f : ℝ → ℝ := fun x => (∑ k ∈ Finset.range (2 * (m + 1) + 1), (-x) ^ k / (k.factorial : ℝ)) - Real.exp (-x)
    have hf0 : f 0 = 0 := by
      unfold f
      rw [neg_zero, Real.exp_zero, Finset.sum_range_succ']
      simp [Finset.sum_eq_zero]
    have hfd : ∀ x, HasDerivAt f (g x) x := by
      intro x
      have h1 : HasDerivAt (fun x => Real.exp (-x)) (-Real.exp (-x)) x := by
        simpa using (hasDerivAt_neg x).exp
      have h2 : HasDerivAt (fun x => ∑ k ∈ Finset.range (2 * (m + 1) + 1), (-x) ^ k / (k.factorial : ℝ))
          (-(∑ k ∈ Finset.range (2 * m + 2), (-x) ^ k / (k.factorial : ℝ))) x := by
        have hs := HasDerivAt.fun_sum (u := Finset.range (2 * (m + 1) + 1))
          (A := fun k x => (-x) ^ k / (k.factorial : ℝ))
          (A' := fun k => if k = 0 then 0 else -((-x) ^ (k - 1) / ((k - 1).factorial : ℝ)))
          (x := x) fun k _ => by
            cases k with
            | zero => simpa using hasDerivAt_const x (1 : ℝ)
            | succ j =>
              simp only [Nat.succ_ne_zero, ↓reduceIte, Nat.add_sub_cancel]
              have hd := ((hasDerivAt_neg x).fun_pow (j + 1)).div_const ((j + 1).factorial : ℝ)
              refine hd.congr_deriv ?_
              rw [Nat.add_sub_cancel, Nat.factorial_succ, Nat.cast_mul]; field_simp
        refine hs.congr_deriv ?_
        rw [show 2 * (m + 1) + 1 = (2 * m + 2) + 1 by omega, Finset.sum_range_succ',
          if_pos rfl, add_zero, ← Finset.sum_neg_distrib]
        apply Finset.sum_congr rfl; intro j _; simp
      refine (h2.sub h1).congr_deriv ?_; unfold g; ring
    have hf_nn : 0 ≤ f u := by
      have hmono : MonotoneOn f (Ici 0) :=
        monotoneOn_of_deriv_nonneg (convex_Ici 0)
          (fun y _ => (hfd y).continuousAt.continuousWithinAt)
          (fun y _ => (hfd y).differentiableAt.differentiableWithinAt)
          (fun y hy => by rw [(hfd y).deriv]; exact hg_nn y (interior_subset hy))
      rw [← hf0]; exact hmono (left_mem_Ici) hu hu
    exact sub_nonneg.mp hf_nn

/-- For ANY `t ≥ 0` and ANY `m : ℕ`:
`1/2 - phi 0 * ∑_{k=0}^{2m} (-1)^k * t^(2k+1) / (2^k * k! * (2k+1)) ≤ Q t`. -/
theorem Q_ge_maclaurin (m : ℕ) {t : ℝ} (ht : 0 ≤ t) :
    1 / 2 - phi 0 * ∑ k ∈ Finset.range (2 * m + 1),
      ((-1 : ℝ) ^ k * t ^ (2 * k + 1) / ((2 : ℝ) ^ k * (k.factorial : ℝ) * (2 * k + 1 : ℝ))) ≤ Q t := by
  have hsplit : Q 0 = (∫ x in (0 : ℝ)..t, phi x) + Q t := by
    rw [Q, Q, intervalIntegral.integral_of_le ht]
    have hdisj : Disjoint (Ioc (0 : ℝ) t) (Ioi t) :=
      Set.disjoint_left.mpr fun x hx1 hx2 => not_lt.mpr hx1.2 hx2
    have hunion : Ioc (0 : ℝ) t ∪ Ioi t = Ioi (0 : ℝ) := Ioc_union_Ioi_eq_Ioi ht
    rw [← setIntegral_union hdisj measurableSet_Ioi
      (phi_integrable.integrableOn) (phi_integrable.integrableOn), hunion]
  rw [Q_zero] at hsplit
  suffices hle : (∫ x in (0 : ℝ)..t, phi x) ≤
      phi 0 * ∑ k ∈ Finset.range (2 * m + 1),
        ((-1 : ℝ) ^ k * t ^ (2 * k + 1) / ((2 : ℝ) ^ k * (k.factorial : ℝ) * (2 * k + 1 : ℝ))) by
    linarith
  have hpt : ∀ x ∈ Icc (0 : ℝ) t, phi x ≤
      phi 0 * ∑ k ∈ Finset.range (2 * m + 1), (-(x ^ 2 / 2)) ^ k / (k.factorial : ℝ) := by
    intro x _
    rw [phi_exp]
    exact mul_le_mul_of_nonneg_left (exp_neg_alternating m (x ^ 2 / 2) (by positivity)) (phi_pos 0).le
  have hint_le : (∫ x in (0 : ℝ)..t, phi x) ≤
      ∫ x in (0 : ℝ)..t, phi 0 * ∑ k ∈ Finset.range (2 * m + 1), (-(x ^ 2 / 2)) ^ k / (k.factorial : ℝ) :=
    intervalIntegral.integral_mono_on ht (phi_integrable.intervalIntegrable)
      ((by fun_prop : Continuous fun x : ℝ =>
        phi 0 * ∑ k ∈ Finset.range (2 * m + 1), (-(x ^ 2 / 2)) ^ k / (k.factorial : ℝ)).intervalIntegrable 0 t)
      hpt
  refine hint_le.trans_eq ?_
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_finset_sum]
  · congr 1
    apply Finset.sum_congr rfl
    intro k _
    have hrew : (fun x : ℝ => (-(x ^ 2 / 2)) ^ k / (k.factorial : ℝ)) =
        fun x => ((-1 : ℝ) ^ k / ((2 : ℝ) ^ k * (k.factorial : ℝ))) * x ^ (2 * k) := by
      ext x
      rw [show -(x ^ 2 / 2) = (-1 : ℝ) * (x ^ 2 / 2) by ring, mul_pow, div_pow, ← pow_mul]
      ring
    rw [hrew, intervalIntegral.integral_const_mul, integral_pow, zero_pow (by omega), sub_zero]
    push_cast; field_simp
  · intro k _; exact (by fun_prop : Continuous fun x : ℝ => (-(x ^ 2 / 2)) ^ k / (k.factorial : ℝ)).intervalIntegrable 0 t

/-- Denominators `2^k * k! * (2k + 1)` for `k = 0..14`. -/
def macDen : ℕ → ℕ
  | 0 => 1 | 1 => 6 | 2 => 40 | 3 => 336 | 4 => 3456 | 5 => 42240
  | 6 => 599040 | 7 => 9676800 | 8 => 175472640 | 9 => 3530096640
  | 10 => 78033715200 | 11 => 1880240947200 | 12 => 49049763840000
  | 13 => 1377317368627200 | _ => 41421544567603200

private theorem macDen_eq (k : ℕ) (hk : k < 15) :
    macDen k = 2 ^ k * k.factorial * (2 * k + 1) := by
  interval_cases k <;> decide

private def macSumAux (t2Dn t2Up : ℕ) : ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ × ℕ
  | 0, _, _, _, posAcc, negAcc => (posAcc, negAcc)
  | rem + 1, k, pDn, pUp, posAcc, negAcc =>
    let d := macDen k
    let (posAcc', negAcc') :=
      if k % 2 == 0 then (Nat.add posAcc (ndivUp pUp d), negAcc)
      else (posAcc, Nat.add negAcc (Nat.div pDn d))
    macSumAux t2Dn t2Up rem (k + 1) (nmulDn pDn t2Dn) (nmulUp pUp t2Up) posAcc' negAcc'

/-- Pure-`Nat` lower bound on `Q (t / S)` for `t ∈ [0, 2.5 * S]` (15-term Maclaurin, error `< 5e-6`). -/
def qLowerSmall14 (t : ℕ) : ℕ :=
  let (posSum, negSum) := macSumAux (nmulDn t t) (nmulUp t t) 15 0 t t 0 0
  Nat.sub (Nat.div S 2) (nmulUp phi0Up (Nat.sub posSum negSum))

private theorem macSumAux_sound {t : ℕ} (t2Dn t2Up : ℕ)
    (h2Dn : (t2Dn : ℝ) / S ≤ ((t : ℝ) / S) ^ 2)
    (h2Up : ((t : ℝ) / S) ^ 2 ≤ (t2Up : ℝ) / S) :
    ∀ (rem k pDn pUp posAcc negAcc : ℕ),
      k + rem ≤ 15 →
      (pDn : ℝ) / S ≤ ((t : ℝ) / S) ^ (2 * k + 1) →
      ((t : ℝ) / S) ^ (2 * k + 1) ≤ (pUp : ℝ) / S →
      (∑ j ∈ Finset.Ico k (k + rem),
        ((-1 : ℝ) ^ j * ((t : ℝ) / S) ^ (2 * j + 1) / ((2 : ℝ) ^ j * (j.factorial : ℝ) * (2 * j + 1 : ℝ)))) ≤
      (((macSumAux t2Dn t2Up rem k pDn pUp posAcc negAcc).1 : ℝ) - (posAcc : ℝ)) / S -
      (((macSumAux t2Dn t2Up rem k pDn pUp posAcc negAcc).2 : ℝ) - (negAcc : ℝ)) / S := by
  intro rem
  induction rem with
  | zero => intro k pDn pUp posAcc negAcc _ _ _; simp [macSumAux]
  | succ rem ih =>
    intro k pDn pUp posAcc negAcc hk hpDn hpUp
    have hk15 : k < 15 := by omega
    have hd_eq : macDen k = 2 ^ k * k.factorial * (2 * k + 1) := macDen_eq k hk15
    have hd_pos : 0 < macDen k := by rw [hd_eq]; positivity
    have hd_R : (macDen k : ℝ) = (2 : ℝ) ^ k * (k.factorial : ℝ) * (2 * k + 1 : ℝ) := by
      rw [hd_eq]; push_cast; ring
    have hsplit : Finset.Ico k (k + (rem + 1)) = insert k (Finset.Ico (k + 1) ((k + 1) + rem)) := by
      ext j; simp only [Finset.mem_Ico, Finset.mem_insert]; omega
    rw [hsplit, Finset.sum_insert (by simp)]
    have hpDn' : (nmulDn pDn t2Dn : ℝ) / S ≤ ((t : ℝ) / S) ^ (2 * (k + 1) + 1) := by
      rw [show 2 * (k + 1) + 1 = (2 * k + 1) + 2 by omega, pow_add]
      exact (nmulDn_le pDn t2Dn).trans (mul_le_mul hpDn h2Dn (div_nonneg (Nat.cast_nonneg _) S_pos.le) (by positivity))
    have hpUp' : ((t : ℝ) / S) ^ (2 * (k + 1) + 1) ≤ (nmulUp pUp t2Up : ℝ) / S := by
      rw [show 2 * (k + 1) + 1 = (2 * k + 1) + 2 by omega, pow_add]
      exact (mul_le_mul hpUp h2Up (by positivity) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp pUp t2Up)
    dsimp only [macSumAux]
    by_cases hev : k % 2 == 0
    · simp only [hev, ↓reduceIte]
      have hke : Even k := Nat.even_iff.mpr (by simpa using hev)
      have hm1 : (-1 : ℝ) ^ k = 1 := hke.neg_one_pow
      have hterm : (-1 : ℝ) ^ k * ((t : ℝ) / S) ^ (2 * k + 1) / ((2 : ℝ) ^ k * (k.factorial : ℝ) * (2 * k + 1 : ℝ)) ≤
          ((ndivUp pUp (macDen k) : ℕ) : ℝ) / S := by
        rw [hm1, one_mul, ← hd_R]
        exact (div_le_div_of_nonneg_right hpUp (Nat.cast_nonneg _)).trans (le_ndivUp pUp hd_pos)
      have hih := ih (k + 1) (nmulDn pDn t2Dn) (nmulUp pUp t2Up) (Nat.add posAcc (ndivUp pUp (macDen k))) negAcc
        (by omega) hpDn' hpUp'
      have hcast : ((Nat.add posAcc (ndivUp pUp (macDen k)) : ℕ) : ℝ) = (posAcc : ℝ) + (ndivUp pUp (macDen k) : ℝ) := by
        rw [Nat.add_eq, Nat.cast_add]
      rw [hcast] at hih
      have halg : (((macSumAux t2Dn t2Up rem (k + 1) (nmulDn pDn t2Dn) (nmulUp pUp t2Up)
            (Nat.add posAcc (ndivUp pUp (macDen k))) negAcc).1 : ℝ) - ((posAcc : ℝ) + (ndivUp pUp (macDen k) : ℝ))) / S +
          ((ndivUp pUp (macDen k) : ℕ) : ℝ) / S =
          (((macSumAux t2Dn t2Up rem (k + 1) (nmulDn pDn t2Dn) (nmulUp pUp t2Up)
            (Nat.add posAcc (ndivUp pUp (macDen k))) negAcc).1 : ℝ) - (posAcc : ℝ)) / S := by ring
      linarith
    · simp only [hev, Bool.false_eq_true, ↓reduceIte]
      have hko : Odd k := Nat.odd_iff.mpr (by
        have hne : k % 2 ≠ 0 := by simpa using hev
        omega)
      have hm1 : (-1 : ℝ) ^ k = -1 := hko.neg_one_pow
      have hdiv_le : ((Nat.div pDn (macDen k) : ℕ) : ℝ) / S ≤ ((t : ℝ) / S) ^ (2 * k + 1) / (macDen k : ℝ) := by
        have h1 : Nat.div pDn (macDen k) * macDen k ≤ pDn := Nat.div_mul_le_self _ _
        have h2 : ((Nat.div pDn (macDen k) : ℕ) : ℝ) * (macDen k : ℝ) ≤ (pDn : ℝ) := by exact_mod_cast h1
        have h3 : ((Nat.div pDn (macDen k) : ℕ) : ℝ) / S ≤ ((pDn : ℝ) / S) / (macDen k : ℝ) := by
          rw [le_div_iff₀ (Nat.cast_pos.mpr hd_pos), div_mul_eq_mul_div]
          exact div_le_div_of_nonneg_right h2 S_pos.le
        exact h3.trans (div_le_div_of_nonneg_right hpDn (Nat.cast_nonneg _))
      have hterm : (-1 : ℝ) ^ k * ((t : ℝ) / S) ^ (2 * k + 1) / ((2 : ℝ) ^ k * (k.factorial : ℝ) * (2 * k + 1 : ℝ)) ≤
          -(((Nat.div pDn (macDen k) : ℕ) : ℝ) / S) := by
        rw [hm1, ← hd_R, neg_one_mul, neg_div]; linarith
      have hih := ih (k + 1) (nmulDn pDn t2Dn) (nmulUp pUp t2Up) posAcc (Nat.add negAcc (Nat.div pDn (macDen k)))
        (by omega) hpDn' hpUp'
      have hcast : ((Nat.add negAcc (Nat.div pDn (macDen k)) : ℕ) : ℝ) = (negAcc : ℝ) + (Nat.div pDn (macDen k) : ℝ) := by
        rw [Nat.add_eq, Nat.cast_add]
      rw [hcast] at hih
      have halg : -((((macSumAux t2Dn t2Up rem (k + 1) (nmulDn pDn t2Dn) (nmulUp pUp t2Up)
            posAcc (Nat.add negAcc (Nat.div pDn (macDen k)))).2 : ℝ) - ((negAcc : ℝ) + (Nat.div pDn (macDen k) : ℝ))) / S) -
          ((Nat.div pDn (macDen k) : ℕ) : ℝ) / S =
          -((((macSumAux t2Dn t2Up rem (k + 1) (nmulDn pDn t2Dn) (nmulUp pUp t2Up)
            posAcc (Nat.add negAcc (Nat.div pDn (macDen k)))).2 : ℝ) - (negAcc : ℝ)) / S) := by ring
      linarith

theorem qLowerSmall14_le (t : ℕ) :
    (qLowerSmall14 t : ℝ) / S ≤ Q ((t : ℝ) / S) := by
  have ht0 : 0 ≤ (t : ℝ) / S := div_nonneg (Nat.cast_nonneg _) S_pos.le
  have hQ := Q_ge_maclaurin 7 ht0
  have h2Dn : (nmulDn t t : ℝ) / S ≤ ((t : ℝ) / S) ^ 2 := by simpa [sq] using nmulDn_le t t
  have h2Up : ((t : ℝ) / S) ^ 2 ≤ (nmulUp t t : ℝ) / S := by simpa [sq] using le_nmulUp t t
  have hsum := macSumAux_sound (nmulDn t t) (nmulUp t t) h2Dn h2Up 15 0 t t 0 0 le_rfl (by simp) (by simp)
  set pair : ℕ × ℕ := macSumAux (nmulDn t t) (nmulUp t t) 15 0 t t 0 0
  have hrange : Finset.Ico 0 (0 + 15) = Finset.range (2 * 7 + 1) := by ext j; simp
  rw [hrange] at hsum
  simp only [Nat.cast_zero, sub_zero] at hsum
  have hdiff_le : (pair.1 : ℝ) / S - (pair.2 : ℝ) / S ≤ ((Nat.sub pair.1 pair.2 : ℕ) : ℝ) / S := by
    by_cases hle : pair.2 ≤ pair.1
    · have : Nat.sub pair.1 pair.2 = pair.1 - pair.2 := rfl
      rw [this, Nat.cast_sub hle, sub_div]
    · have : Nat.sub pair.1 pair.2 = 0 := Nat.sub_eq_zero_of_le (le_of_not_ge hle)
      rw [this, Nat.cast_zero, zero_div]
      have hlt : (pair.1 : ℝ) < (pair.2 : ℝ) := by exact_mod_cast lt_of_not_ge hle
      have : (pair.1 : ℝ) / S < (pair.2 : ℝ) / S := div_lt_div_of_pos_right hlt S_pos
      linarith
  have herf : (∑ k ∈ Finset.range (2 * 7 + 1),
      ((-1 : ℝ) ^ k * ((t : ℝ) / S) ^ (2 * k + 1) / ((2 : ℝ) ^ k * (k.factorial : ℝ) * (2 * k + 1 : ℝ)))) ≤
      ((Nat.sub pair.1 pair.2 : ℕ) : ℝ) / S := hsum.trans hdiff_le
  have hmul : phi 0 * (∑ k ∈ Finset.range (2 * 7 + 1),
      ((-1 : ℝ) ^ k * ((t : ℝ) / S) ^ (2 * k + 1) / ((2 : ℝ) ^ k * (k.factorial : ℝ) * (2 * k + 1 : ℝ)))) ≤
      (nmulUp phi0Up (Nat.sub pair.1 pair.2) : ℝ) / S := by
    by_cases hs : 0 ≤ ∑ k ∈ Finset.range (2 * 7 + 1),
        ((-1 : ℝ) ^ k * ((t : ℝ) / S) ^ (2 * k + 1) / ((2 : ℝ) ^ k * (k.factorial : ℝ) * (2 * k + 1 : ℝ)))
    · exact (mul_le_mul le_phi0Up herf hs (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    · exact (mul_nonpos_of_nonneg_of_nonpos (phi_pos 0).le (le_of_not_ge hs)).trans
        (div_nonneg (Nat.cast_nonneg _) S_pos.le)
  have hhalf : ((Nat.div S 2 : ℕ) : ℝ) / S = 1 / 2 := by
    have : Nat.div S 2 = 8796093022208 := by decide
    rw [this]; unfold S; norm_num
  have hQ_nn : 0 ≤ Q ((t : ℝ) / S) := by rw [← noise_Ioi]; exact measureReal_nonneg
  by_cases hle : nmulUp phi0Up (Nat.sub pair.1 pair.2) ≤ Nat.div S 2
  · unfold qLowerSmall14
    have : Nat.sub (Nat.div S 2) (nmulUp phi0Up (Nat.sub pair.1 pair.2)) =
        Nat.div S 2 - nmulUp phi0Up (Nat.sub pair.1 pair.2) := rfl
    change ((Nat.sub (Nat.div S 2) (nmulUp phi0Up (Nat.sub pair.1 pair.2)) : ℕ) : ℝ) / S ≤ _
    rw [this, Nat.cast_sub hle, sub_div, hhalf]; linarith
  · unfold qLowerSmall14
    change ((Nat.sub (Nat.div S 2) (nmulUp phi0Up (Nat.sub pair.1 pair.2)) : ℕ) : ℝ) / S ≤ _
    have h0 : Nat.sub (Nat.div S 2) (nmulUp phi0Up (Nat.sub pair.1 pair.2)) = 0 :=
      Nat.sub_eq_zero_of_le (le_of_not_ge hle)
    rw [h0, Nat.cast_zero, zero_div]
    exact hQ_nn

end Witsenhausen.Anchor.Discharge.NormalScaled