import AnchorSeventhExclusion
import Discharge.Floor

/-! Kernel-checked 2D branch-and-bound certificate for `ValueCells.excluded.excluded`
(`SeventhTest.Cells.excluded`).

All four 1D Gaussian integrals (`smallForce`, `bigForce`, `smallPrice`, `bigPrice`) are
bounded using:
* Exact Mill's ratio asymptotic series for `Q(x) / φ(x)` on `(0, ∞)` (for both `logRatio`
  and the right tail `[b_hi, 7]`), eliminating any large lookup table;
* Exact convexity of `φ` on `[1, 7]` (`φ''(z) = (z^2 - 1) φ(z) ≥ 0`) for the active
  window `[a_lo, b_hi] ⊆ [1, 7]`, together with `∫_a^b z φ(z) dz = φ(a) - φ(b)`;
* Exact alternating Taylor bounds for `exp(-t)`, `log(1 + u)`, and `-log(1 - u)`;
* Pure fixed-point `2^30` integer arithmetic verified by `decide +kernel`. -/

open MeasureTheory ProbabilityTheory Real Set Filter Topology intervalIntegral

namespace Witsenhausen.Anchor.Discharge.SeventhExclusion

open SeventhTest SeventhTest.Window

/-! ### Part 1: Fixed-point `2^30` arithmetic and comparison helpers -/

private def S : ℕ := 1073741824
private def Si : ℤ := 1073741824

private def leNat (a b : ℕ) : Bool := Nat.ble a b
private def ltNat (a b : ℕ) : Bool := Nat.ble (a + 1) b
private def leInt (a b : ℤ) : Bool := match b - a with | .negSucc _ => false | _ => true
private def ltInt (a b : ℤ) : Bool := match a - b with | .negSucc _ => true | _ => false

private def bindN {α : Type} (x : ℕ) (f : ℕ → α) : α :=
  match x with
  | 0 => f 0
  | n + 1 => f (n + 1)

private def bindZ {α : Type} (x : ℤ) (f : ℤ → α) : α :=
  match x with
  | .ofNat n => bindN n fun m => f (.ofNat m)
  | .negSucc n => bindN n fun m => f (.negSucc m)

private theorem bindN_eq {α : Type} (x : ℕ) (f : ℕ → α) : bindN x f = f x := by
  cases x <;> rfl

private theorem bindZ_eq {α : Type} (x : ℤ) (f : ℤ → α) : bindZ x f = f x := by
  cases x <;> simp [bindZ, bindN_eq]

private theorem leNat_spec {a b : ℕ} (h : leNat a b = true) : a ≤ b := Nat.le_of_ble_eq_true h
private theorem ltNat_spec {a b : ℕ} (h : ltNat a b = true) : a < b := Nat.le_of_ble_eq_true h
private theorem leInt_spec {a b : ℤ} (h : leInt a b = true) : a ≤ b := by
  unfold leInt at h
  cases hsub : b - a with
  | ofNat n =>
      have : (0 : ℤ) ≤ b - a := by rw [hsub]; exact Int.natCast_nonneg n
      omega
  | negSucc n => simp [hsub] at h
private theorem ltInt_spec {a b : ℤ} (h : ltInt a b = true) : a < b := by
  unfold ltInt at h
  cases hsub : a - b with
  | ofNat n => simp [hsub] at h
  | negSucc n =>
      have : a - b < 0 := by rw [hsub]; exact Int.negSucc_lt_zero n
      omega
private theorem not_leInt_spec {a b : ℤ} (h : leInt a b = false) : b < a := by
  unfold leInt at h
  cases hsub : b - a with
  | ofNat n => simp [hsub] at h
  | negSucc n =>
      have : b - a < 0 := by rw [hsub]; exact Int.negSucc_lt_zero n
      omega

private noncomputable def nval (a : ℕ) : ℝ := (a : ℝ) / (2^30 : ℝ)
private noncomputable def sval (a : ℤ) : ℝ := (a : ℝ) / (2^30 : ℝ)

private theorem S_real : (S : ℝ) = (2^30 : ℝ) := by norm_num [S]
private theorem Si_real : (Si : ℝ) = (2^30 : ℝ) := by norm_num [Si]
private theorem two30_pos : (0 : ℝ) < (2^30 : ℝ) := by positivity

private theorem nval_eq_sval (a : ℕ) : nval a = sval (a : ℤ) := by
  simp [nval, sval]

private theorem nval_nonneg (a : ℕ) : 0 ≤ nval a :=
  div_nonneg (Nat.cast_nonneg a) two30_pos.le

private theorem nval_le {a b : ℕ} (h : a ≤ b) : nval a ≤ nval b :=
  div_le_div_of_nonneg_right (Nat.cast_le.mpr h) two30_pos.le

private theorem sval_le {a b : ℤ} (h : a ≤ b) : sval a ≤ sval b :=
  div_le_div_of_nonneg_right (Int.cast_le.mpr h) two30_pos.le

private theorem sval_lt {a b : ℤ} (h : a < b) : sval a < sval b :=
  div_lt_div_of_pos_right (Int.cast_lt.mpr h) two30_pos

private theorem sval_add (a b : ℤ) : sval (a + b) = sval a + sval b := by
  simp [sval, add_div]

private theorem sval_sub (a b : ℤ) : sval (a - b) = sval a - sval b := by
  simp [sval, sub_div]

private theorem sval_mul_int (c a : ℤ) : sval (c * a) = (c : ℝ) * sval a := by
  unfold sval; rw [Int.cast_mul, mul_div_assoc]

private theorem sval_max (a b : ℤ) : sval (max a b) = max (sval a) (sval b) := by
  rcases le_total a b with h | h
  · rw [max_eq_right h, max_eq_right (sval_le h)]
  · rw [max_eq_left h, max_eq_left (sval_le h)]

private theorem sval_min (a b : ℤ) : sval (min a b) = min (sval a) (sval b) := by
  rcases le_total a b with h | h
  · rw [min_eq_left h, min_eq_left (sval_le h)]
  · rw [min_eq_right h, min_eq_right (sval_le h)]

private theorem nval_add (a b : ℕ) : nval (a + b) = nval a + nval b := by
  simp [nval, add_div]

private theorem nval_S : nval S = 1 := by
  unfold nval; rw [S_real, div_self two30_pos.ne']

private theorem sval_Si : sval Si = 1 := by
  unfold sval; rw [Si_real, div_self two30_pos.ne']

private def nmulDn (a b : ℕ) : ℕ := (a * b) / S
private def nmulUp (a b : ℕ) : ℕ := (a * b + S - 1) / S
private def ndivDn (a b : ℕ) : ℕ := (a * S) / b
private def ndivUp (a b : ℕ) : ℕ := (a * S + b - 1) / b
private def imulDn (a b : ℤ) : ℤ := (a * b) / Si
private def imulUp (a b : ℤ) : ℤ := -((-(a * b)) / Si)

private theorem nat_div_le_real (x d : ℕ) (hd : 0 < d) : ((x / d : ℕ) : ℝ) ≤ (x : ℝ) / d := by
  rw [le_div_iff₀ (Nat.cast_pos.mpr hd)]
  exact_mod_cast Nat.div_mul_le_self x d

private theorem real_le_nat_div_up (x d : ℕ) (hd : 0 < d) :
    (x : ℝ) / d ≤ (((x + d - 1) / d : ℕ) : ℝ) := by
  rw [div_le_iff₀ (Nat.cast_pos.mpr hd)]
  have h1 : x ≤ d * ((x + d - 1) / d) := by
    have hdm := Nat.div_add_mod (x + d - 1) d
    have hmod := Nat.mod_lt (x + d - 1) hd
    omega
  rw [mul_comm] at h1
  exact_mod_cast h1

private theorem nmulDn_le (a b : ℕ) : nval (nmulDn a b) ≤ nval a * nval b := by
  have hS : 0 < S := by norm_num [S]
  have h := nat_div_le_real (a * b) S hS
  rw [S_real] at h
  unfold nval nmulDn
  calc ((a * b / S : ℕ) : ℝ) / 2^30 ≤ ((a * b : ℕ) : ℝ) / 2^30 / 2^30 :=
        div_le_div_of_nonneg_right h two30_pos.le
    _ = (a : ℝ) / 2^30 * ((b : ℝ) / 2^30) := by push_cast; ring

private theorem le_nmulUp (a b : ℕ) : nval a * nval b ≤ nval (nmulUp a b) := by
  have hS : 0 < S := by norm_num [S]
  have h := real_le_nat_div_up (a * b) S hS
  rw [S_real] at h
  unfold nval nmulUp
  calc (a : ℝ) / 2^30 * ((b : ℝ) / 2^30) = ((a * b : ℕ) : ℝ) / 2^30 / 2^30 := by push_cast; ring
    _ ≤ (((a * b + S - 1) / S : ℕ) : ℝ) / 2^30 :=
        div_le_div_of_nonneg_right h two30_pos.le

private theorem ndivDn_le (a : ℕ) {b : ℕ} (hb : 0 < b) :
    nval (ndivDn a b) ≤ nval a / nval b := by
  have h := nat_div_le_real (a * S) b hb
  unfold nval ndivDn
  have hbR : (0 : ℝ) < (b : ℝ) := Nat.cast_pos.mpr hb
  calc ((a * S / b : ℕ) : ℝ) / 2^30 ≤ ((a * S : ℕ) : ℝ) / b / 2^30 :=
        div_le_div_of_nonneg_right h two30_pos.le
    _ = (a : ℝ) / 2^30 / ((b : ℝ) / 2^30) := by
        rw [Nat.cast_mul, S_real]; field_simp

private theorem le_ndivUp (a : ℕ) {b : ℕ} (hb : 0 < b) :
    nval a / nval b ≤ nval (ndivUp a b) := by
  have h := real_le_nat_div_up (a * S) b hb
  unfold nval ndivUp
  have hbR : (0 : ℝ) < (b : ℝ) := Nat.cast_pos.mpr hb
  calc (a : ℝ) / 2^30 / ((b : ℝ) / 2^30) = ((a * S : ℕ) : ℝ) / b / 2^30 := by
        rw [Nat.cast_mul, S_real]; field_simp
    _ ≤ (((a * S + b - 1) / b : ℕ) : ℝ) / 2^30 :=
        div_le_div_of_nonneg_right h two30_pos.le

private theorem int_ediv_le_real (x : ℤ) {d : ℤ} (hd : 0 < d) :
    ((x / d : ℤ) : ℝ) ≤ (x : ℝ) / d := by
  rw [le_div_iff₀ (Int.cast_pos.mpr hd)]
  have h : x / d * d ≤ x := by
    have h1 := Int.mul_ediv_add_emod x d
    have hm := Int.emod_nonneg x (ne_of_gt hd)
    linarith
  exact_mod_cast h

private theorem real_le_int_ediv_up (x : ℤ) {d : ℤ} (hd : 0 < d) :
    (x : ℝ) / d ≤ ((-((-x) / d) : ℤ) : ℝ) := by
  have h := int_ediv_le_real (-x) hd
  rw [Int.cast_neg, neg_div] at h
  rw [Int.cast_neg]
  linarith

private theorem imulDn_le (a b : ℤ) : sval (imulDn a b) ≤ sval a * sval b := by
  have hSi : (0 : ℤ) < Si := by norm_num [Si]
  have h := int_ediv_le_real (a * b) hSi
  rw [Si_real] at h
  unfold sval imulDn
  calc ((a * b / Si : ℤ) : ℝ) / 2^30 ≤ ((a * b : ℤ) : ℝ) / 2^30 / 2^30 :=
        div_le_div_of_nonneg_right h two30_pos.le
    _ = (a : ℝ) / 2^30 * ((b : ℝ) / 2^30) := by push_cast; ring

private theorem le_imulUp (a b : ℤ) : sval a * sval b ≤ sval (imulUp a b) := by
  have hSi : (0 : ℤ) < Si := by norm_num [Si]
  have h := real_le_int_ediv_up (a * b) hSi
  rw [Si_real] at h
  unfold sval imulUp
  calc (a : ℝ) / 2^30 * ((b : ℝ) / 2^30) = ((a * b : ℤ) : ℝ) / 2^30 / 2^30 := by push_cast; ring
    _ ≤ ((-(-(a * b) / Si) : ℤ) : ℝ) / 2^30 :=
        div_le_div_of_nonneg_right h two30_pos.le

private theorem nval_nat_div_le (a k : ℕ) (hk : 0 < k) :
    nval (a / k) ≤ nval a / k := by
  have h := nat_div_le_real a k hk
  unfold nval
  calc ((a / k : ℕ) : ℝ) / 2^30 ≤ (a : ℝ) / k / 2^30 := div_le_div_of_nonneg_right h two30_pos.le
    _ = (a : ℝ) / 2^30 / k := by ring

private theorem nval_le_nat_div_up (a k k1 : ℕ) (hk : 0 < k) (hk1 : k1 + 1 = k) :
    nval a / k ≤ nval ((a + k1) / k) := by
  have h := real_le_nat_div_up a k hk
  have heq : a + k - 1 = a + k1 := by omega
  rw [heq] at h
  unfold nval
  calc (a : ℝ) / 2^30 / k = (a : ℝ) / k / 2^30 := by ring
    _ ≤ (((a + k1) / k : ℕ) : ℝ) / 2^30 := div_le_div_of_nonneg_right h two30_pos.le

/-! ### Part 2: Elementary calculus inequalities -/

private theorem nonneg_of_deriv_Icc {f f' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hf : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x)
    (h0 : 0 ≤ f a) (hd : ∀ x ∈ Icc a b, 0 ≤ f' x) : 0 ≤ f b := by
  have hmono : MonotoneOn f (Icc a b) := monotoneOn_of_deriv_nonneg (convex_Icc a b)
    (fun x hx => (hf x hx).continuousAt.continuousWithinAt)
    (fun x hx => (hf x (interior_subset hx)).differentiableAt.differentiableWithinAt)
    (fun x hx => by rw [(hf x (interior_subset hx)).deriv]; exact hd x (interior_subset hx))
  exact h0.trans (hmono ⟨le_rfl, hab⟩ ⟨hab, le_rfl⟩ hab)

private theorem exp_neg_taylor_bounds {t : ℝ} (ht : 0 ≤ t) :
    1 - t + t^2/2 - t^3/6 + t^4/24 - t^5/120 + t^6/720 - t^7/5040 ≤ exp (-t) ∧
    exp (-t) ≤ 1 - t + t^2/2 - t^3/6 + t^4/24 - t^5/120 + t^6/720 := by
  have hde : ∀ y : ℝ, HasDerivAt (fun x => exp (-x)) (-exp (-y)) y := fun y => by
    simpa using (hasDerivAt_id' y).neg.exp
  have h0 : ∀ x ∈ Icc (0:ℝ) t, 0 ≤ exp (-x) := fun x _ => (exp_pos _).le
  have h1 : ∀ x ∈ Icc (0:ℝ) t, 0 ≤ 1 - exp (-x) := fun x hx =>
    nonneg_of_deriv_Icc (f := fun y => 1 - exp (-y)) (f' := fun y => exp (-y)) hx.1
      (fun y _ => ((hasDerivAt_const y (1:ℝ)).sub (hde y)).congr_deriv (by ring))
      (by simp) (fun y hy => h0 y ⟨hy.1, hy.2.trans hx.2⟩)
  have h2 : ∀ x ∈ Icc (0:ℝ) t, 0 ≤ exp (-x) - (1 - x) := fun x hx =>
    nonneg_of_deriv_Icc (f := fun y => exp (-y) - (1 - y)) (f' := fun y => 1 - exp (-y)) hx.1
      (fun y _ => ((hde y).sub ((hasDerivAt_const y (1:ℝ)).sub (hasDerivAt_id' y))).congr_deriv (by ring))
      (by simp) (fun y hy => h1 y ⟨hy.1, hy.2.trans hx.2⟩)
  have h3 : ∀ x ∈ Icc (0:ℝ) t, 0 ≤ (1 - x + x^2/2) - exp (-x) := fun x hx =>
    nonneg_of_deriv_Icc (f := fun y => (1 - y + y^2/2) - exp (-y))
      (f' := fun y => exp (-y) - (1 - y)) hx.1
      (fun y _ => ((((hasDerivAt_const y (1:ℝ)).sub (hasDerivAt_id' y)).add
        ((hasDerivAt_pow 2 y).div_const 2)).sub (hde y)).congr_deriv (by ring))
      (by simp) (fun y hy => h2 y ⟨hy.1, hy.2.trans hx.2⟩)
  have h4 : ∀ x ∈ Icc (0:ℝ) t, 0 ≤ exp (-x) - (1 - x + x^2/2 - x^3/6) := fun x hx =>
    nonneg_of_deriv_Icc (f := fun y => exp (-y) - (1 - y + y^2/2 - y^3/6))
      (f' := fun y => (1 - y + y^2/2) - exp (-y)) hx.1
      (fun y _ => ((hde y).sub
        ((((hasDerivAt_const y (1:ℝ)).sub (hasDerivAt_id' y)).add ((hasDerivAt_pow 2 y).div_const 2)).sub
        ((hasDerivAt_pow 3 y).div_const 6))).congr_deriv (by ring))
      (by simp) (fun y hy => h3 y ⟨hy.1, hy.2.trans hx.2⟩)
  have h5 : ∀ x ∈ Icc (0:ℝ) t, 0 ≤ (1 - x + x^2/2 - x^3/6 + x^4/24) - exp (-x) := fun x hx =>
    nonneg_of_deriv_Icc (f := fun y => (1 - y + y^2/2 - y^3/6 + y^4/24) - exp (-y))
      (f' := fun y => exp (-y) - (1 - y + y^2/2 - y^3/6)) hx.1
      (fun y _ => ((((((hasDerivAt_const y (1:ℝ)).sub (hasDerivAt_id' y)).add
        ((hasDerivAt_pow 2 y).div_const 2)).sub ((hasDerivAt_pow 3 y).div_const 6)).add
        ((hasDerivAt_pow 4 y).div_const 24)).sub (hde y)).congr_deriv (by ring))
      (by simp) (fun y hy => h4 y ⟨hy.1, hy.2.trans hx.2⟩)
  have h6 : ∀ x ∈ Icc (0:ℝ) t, 0 ≤ exp (-x) - (1 - x + x^2/2 - x^3/6 + x^4/24 - x^5/120) := fun x hx =>
    nonneg_of_deriv_Icc (f := fun y => exp (-y) - (1 - y + y^2/2 - y^3/6 + y^4/24 - y^5/120))
      (f' := fun y => (1 - y + y^2/2 - y^3/6 + y^4/24) - exp (-y)) hx.1
      (fun y _ => ((hde y).sub
        ((((((hasDerivAt_const y (1:ℝ)).sub (hasDerivAt_id' y)).add ((hasDerivAt_pow 2 y).div_const 2)).sub
        ((hasDerivAt_pow 3 y).div_const 6)).add ((hasDerivAt_pow 4 y).div_const 24)).sub
        ((hasDerivAt_pow 5 y).div_const 120))).congr_deriv (by ring))
      (by simp) (fun y hy => h5 y ⟨hy.1, hy.2.trans hx.2⟩)
  have h7 : ∀ x ∈ Icc (0:ℝ) t, 0 ≤ (1 - x + x^2/2 - x^3/6 + x^4/24 - x^5/120 + x^6/720) - exp (-x) := fun x hx =>
    nonneg_of_deriv_Icc (f := fun y => (1 - y + y^2/2 - y^3/6 + y^4/24 - y^5/120 + y^6/720) - exp (-y))
      (f' := fun y => exp (-y) - (1 - y + y^2/2 - y^3/6 + y^4/24 - y^5/120)) hx.1
      (fun y _ => ((((((((hasDerivAt_const y (1:ℝ)).sub (hasDerivAt_id' y)).add
        ((hasDerivAt_pow 2 y).div_const 2)).sub ((hasDerivAt_pow 3 y).div_const 6)).add
        ((hasDerivAt_pow 4 y).div_const 24)).sub ((hasDerivAt_pow 5 y).div_const 120)).add
        ((hasDerivAt_pow 6 y).div_const 720)).sub (hde y)).congr_deriv (by ring))
      (by simp) (fun y hy => h6 y ⟨hy.1, hy.2.trans hx.2⟩)
  have h8 : 0 ≤ exp (-t) - (1 - t + t^2/2 - t^3/6 + t^4/24 - t^5/120 + t^6/720 - t^7/5040) :=
    nonneg_of_deriv_Icc
      (f := fun y => exp (-y) - (1 - y + y^2/2 - y^3/6 + y^4/24 - y^5/120 + y^6/720 - y^7/5040))
      (f' := fun y => (1 - y + y^2/2 - y^3/6 + y^4/24 - y^5/120 + y^6/720) - exp (-y)) ht
      (fun y _ => ((hde y).sub
        ((((((((hasDerivAt_const y (1:ℝ)).sub (hasDerivAt_id' y)).add ((hasDerivAt_pow 2 y).div_const 2)).sub
        ((hasDerivAt_pow 3 y).div_const 6)).add ((hasDerivAt_pow 4 y).div_const 24)).sub
        ((hasDerivAt_pow 5 y).div_const 120)).add ((hasDerivAt_pow 6 y).div_const 720)).sub
        ((hasDerivAt_pow 7 y).div_const 5040))).congr_deriv (by ring))
      (by simp) h7
  exact ⟨by linarith, by linarith [h7 t ⟨ht, le_rfl⟩]⟩

private theorem log1p_bounds {u : ℝ} (hu : 0 ≤ u) :
    u - u^2/2 + u^3/3 - u^4/4 + u^5/5 - u^6/6 + u^7/7 - u^8/8 ≤ Real.log (1 + u) ∧
    Real.log (1 + u) ≤ u - u^2/2 + u^3/3 - u^4/4 + u^5/5 - u^6/6 + u^7/7 := by
  constructor
  · have h := nonneg_of_deriv_Icc hu (f := fun x => Real.log (1 + x) -
        (x - x^2/2 + x^3/3 - x^4/4 + x^5/5 - x^6/6 + x^7/7 - x^8/8))
      (f' := fun x => x^8 / (1 + x))
      (fun x hx => by
        have hpos : (1 + x : ℝ) ≠ 0 := by linarith [hx.1]
        have hd1 : HasDerivAt (fun y => Real.log (1 + y)) (1 / (1 + x)) x := by
          simpa using ((hasDerivAt_const x (1:ℝ)).add (hasDerivAt_id' x)).log hpos
        have hd2 := (((((((hasDerivAt_id' x).sub ((hasDerivAt_pow 2 x).div_const 2)).add
          ((hasDerivAt_pow 3 x).div_const 3)).sub ((hasDerivAt_pow 4 x).div_const 4)).add
          ((hasDerivAt_pow 5 x).div_const 5)).sub ((hasDerivAt_pow 6 x).div_const 6)).add
          ((hasDerivAt_pow 7 x).div_const 7)).sub ((hasDerivAt_pow 8 x).div_const 8)
        exact (hd1.sub hd2).congr_deriv (by field_simp; ring))
      (by simp) (fun x hx => div_nonneg (pow_nonneg hx.1 8) (by linarith [hx.1]))
    linarith
  · have h := nonneg_of_deriv_Icc hu (f := fun x =>
        (x - x^2/2 + x^3/3 - x^4/4 + x^5/5 - x^6/6 + x^7/7) - Real.log (1 + x))
      (f' := fun x => x^7 / (1 + x))
      (fun x hx => by
        have hpos : (1 + x : ℝ) ≠ 0 := by linarith [hx.1]
        have hd1 : HasDerivAt (fun y => Real.log (1 + y)) (1 / (1 + x)) x := by
          simpa using ((hasDerivAt_const x (1:ℝ)).add (hasDerivAt_id' x)).log hpos
        have hd2 := ((((((hasDerivAt_id' x).sub ((hasDerivAt_pow 2 x).div_const 2)).add
          ((hasDerivAt_pow 3 x).div_const 3)).sub ((hasDerivAt_pow 4 x).div_const 4)).add
          ((hasDerivAt_pow 5 x).div_const 5)).sub ((hasDerivAt_pow 6 x).div_const 6)).add
          ((hasDerivAt_pow 7 x).div_const 7)
        exact (hd2.sub hd1).congr_deriv (by field_simp; ring))
      (by simp) (fun x hx => div_nonneg (pow_nonneg hx.1 7) (by linarith [hx.1]))
    linarith

private theorem neg_log1m_le {u : ℝ} (hu0 : 0 ≤ u) (hu1 : u < 1) :
    -Real.log (1 - u) ≤ u + u^2/2 + u^3/3 + u^4/4 + u^5/5 + u^6/6 + u^7/(7*(1 - u)) := by
  have h := nonneg_of_deriv_Icc hu0
    (f := fun x => (x + x^2/2 + x^3/3 + x^4/4 + x^5/5 + x^6/6 + x^7/(7*(1 - x))) + Real.log (1 - x))
    (f' := fun x => x^7 / (7 * (1 - x)^2))
    (fun x hx => by
      have hpos : (1 - x : ℝ) ≠ 0 := by linarith [hx.2, hu1]
      have hdlog : HasDerivAt (fun y => Real.log (1 - y)) (-1 / (1 - x)) x := by
        have h1 : HasDerivAt (fun y : ℝ => 1 - y) (-1) x := by
          simpa using (hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id' x)
        exact h1.log hpos
      have hdrem : HasDerivAt (fun y => y^7 / (7 * (1 - y)))
          ((7 * x^6 * (7 * (1 - x)) - x^7 * (-7)) / (7 * (1 - x))^2) x := by
        have hd7 := hasDerivAt_pow 7 x
        have hdd : HasDerivAt (fun y => 7 * (1 - y)) (-7) x := by
          have := ((hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id' x)).const_mul 7
          exact this.congr_deriv (by ring)
        have hne : (7 * (1 - x) : ℝ) ≠ 0 := mul_ne_zero (by norm_num) hpos
        exact (hd7.div hdd hne).congr_deriv (by simp only [Nat.cast_ofNat])
      have hdp := (((((hasDerivAt_id' x).add ((hasDerivAt_pow 2 x).div_const 2)).add
        ((hasDerivAt_pow 3 x).div_const 3)).add ((hasDerivAt_pow 4 x).div_const 4)).add
        ((hasDerivAt_pow 5 x).div_const 5)).add ((hasDerivAt_pow 6 x).div_const 6)
      exact ((hdp.add hdrem).add hdlog).congr_deriv (by field_simp; ring))
    (by simp) (fun x hx => div_nonneg (pow_nonneg hx.1 7) (by positivity))
  linarith

/-! Mill's ratio asymptotic bounds: `phi x * M_lo x ≤ Q x ≤ phi x * M_hi x` for all `x > 0`. -/

private noncomputable def M_lo (x : ℝ) : ℝ := 1/x - 1/x^3 + 3/x^5 - 15/x^7
private noncomputable def M_hi (x : ℝ) : ℝ := 1/x - 1/x^3 + 3/x^5

private theorem Q_nonneg_local (t : ℝ) : 0 ≤ Q t := by
  rw [← noise_Ioi]; exact ENNReal.toReal_nonneg

private theorem Q_tendsto_zero : Tendsto Q atTop (𝓝 0) := by
  have h : ∀ᶠ x : ℝ in atTop, 0 ≤ Q x ∧ Q x ≤ phi x / x := by
    filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
    exact ⟨Q_nonneg_local x, Q_le_phi_div hx⟩
  refine squeeze_zero' (h.mono fun _ p => p.1) (h.mono fun _ p => p.2) ?_
  simpa using tendsto_phi.div_atTop tendsto_id

private theorem tendsto_phi_mul_inv_pow (k : ℕ) :
    Tendsto (fun x : ℝ => phi x / x^k) atTop (𝓝 0) := by
  cases k with
  | zero => simpa using tendsto_phi
  | succ n =>
      simpa using tendsto_phi.div_atTop (tendsto_pow_atTop (Nat.succ_ne_zero n))

private theorem hasDerivAt_Q (x : ℝ) : HasDerivAt Q (-phi x) x := by
  have h : Q = fun y => 1 - Shape.F (5 * y) := funext fun y => by
    have h1 := Cal.F_tail (5 * y)
    have h2 : survival (5 * y) = Q y := by
      rw [survival_eq]; congr 1; ring
    linarith
  rw [h]
  have hf : HasDerivAt (fun y => Shape.F (5 * y)) (sourcePDF (5 * x) * 5) x := by
    have := (Cal.F_deriv (5 * x)).comp x ((hasDerivAt_id' x).const_mul 5)
    simpa using this
  have hpdf : sourcePDF (5 * x) * 5 = phi x := by
    change gaussianPDFReal 0 25 (5 * x) * 5 = phi x
    rw [source_pdf]
    have h5 : (5 : ℝ)⁻¹ * (5 * x) = x := by ring
    rw [h5]; ring
  exact (hf.const_sub 1).congr_deriv (by rw [hpdf])

private theorem hasDerivAt_inv_pow {x : ℝ} (hx : x ≠ 0) (k : ℕ) :
    HasDerivAt (fun y : ℝ => (1 : ℝ) / y^k) (-(k : ℝ) / x^(k + 1)) x := by
  have hne : x^k ≠ 0 := pow_ne_zero k hx
  have hd := (hasDerivAt_const x (1:ℝ)).div (hasDerivAt_pow k x) hne
  refine hd.congr_deriv ?_
  cases k with
  | zero => simp
  | succ n =>
      simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, pow_succ]
      have hne' : x ^ n ≠ 0 := pow_ne_zero n hx
      field_simp
      ring

private theorem mills_bounds {x : ℝ} (hx : 0 < x) :
    phi x * M_lo x ≤ Q x ∧ Q x ≤ phi x * M_hi x := by
  have hanti : ∀ (f f' : ℝ → ℝ),
      (∀ y ∈ Ici x, HasDerivAt f (f' y) y) →
      (∀ y ∈ Ici x, f' y ≤ 0) →
      Tendsto f atTop (𝓝 0) → 0 ≤ f x := by
    intro f f' hdf hle ht
    have ha : AntitoneOn f (Ici x) := antitoneOn_of_deriv_nonpos (convex_Ici x)
      (fun y hy => (hdf y hy).continuousAt.continuousWithinAt)
      (fun y hy => (hdf y (interior_subset hy)).differentiableAt.differentiableWithinAt)
      (fun y hy => by rw [(hdf y (interior_subset hy)).deriv]; exact hle y (interior_subset hy))
    exact le_of_tendsto ht (eventually_ge_atTop x |>.mono fun y hy => ha (mem_Ici.mpr le_rfl) hy hy)
  constructor
  · have ht : Tendsto (fun y => Q y - phi y * M_lo y) atTop (𝓝 0) := by
      have h1 : (fun y => phi y * M_lo y) =
          fun y => phi y / y^1 - phi y / y^3 + 3 * (phi y / y^5) - 15 * (phi y / y^7) := by
        funext y; unfold M_lo; ring
      have h0 : Tendsto (fun y => phi y / y^1 - phi y / y^3 + 3 * (phi y / y^5) -
          15 * (phi y / y^7)) atTop (𝓝 (0 - 0 + 3 * 0 - 15 * 0)) :=
        (((tendsto_phi_mul_inv_pow 1).sub (tendsto_phi_mul_inv_pow 3)).add
          ((tendsto_phi_mul_inv_pow 5).const_mul 3)).sub ((tendsto_phi_mul_inv_pow 7).const_mul 15)
      have h2 : Tendsto (fun y => phi y * M_lo y) atTop (𝓝 0) := by
        rw [h1]; simpa using h0
      simpa using Q_tendsto_zero.sub h2
    have h := hanti (fun y => Q y - phi y * M_lo y) (fun y => -105 * phi y / y^8)
      (fun y hy => by
        have hy0 : 0 < y := hx.trans_le hy
        have hne : y ≠ 0 := hy0.ne'
        have hdM : HasDerivAt M_lo (-1/y^2 + 3/y^4 - 15/y^6 + 105/y^8) y := by
          have h1 := hasDerivAt_inv_pow hne 1
          have h3 := hasDerivAt_inv_pow hne 3
          have h5 := (hasDerivAt_inv_pow hne 5).const_mul 3
          have h7 := (hasDerivAt_inv_pow hne 7).const_mul 15
          have hd' : HasDerivAt (fun z => 1/z^1 - 1/z^3 + 3*(1/z^5) - 15*(1/z^7))
              (-1/y^2 + 3/y^4 - 15/y^6 + 105/y^8) y :=
            (((h1.sub h3).add h5).sub h7).congr_deriv (by
              simp only [Nat.cast_one, Nat.cast_ofNat]; field_simp; ring)
          have heq : M_lo = fun z => 1/z^1 - 1/z^3 + 3*(1/z^5) - 15*(1/z^7) := by
            funext z; unfold M_lo; ring
          rwa [heq]
        exact ((hasDerivAt_Q y).sub ((hasDerivAt_phi y).mul hdM)).congr_deriv (by
          unfold M_lo; field_simp; ring))
      (fun y hy => by
        have hy0 : 0 < y := hx.trans_le hy
        have hphi := (phi_pos y).le
        exact div_nonpos_of_nonpos_of_nonneg (by nlinarith) (pow_nonneg hy0.le 8))
      ht
    linarith
  · have ht : Tendsto (fun y => phi y * M_hi y - Q y) atTop (𝓝 0) := by
      have h1 : (fun y => phi y * M_hi y) =
          fun y => phi y / y^1 - phi y / y^3 + 3 * (phi y / y^5) := by
        funext y; unfold M_hi; ring
      have h0 : Tendsto (fun y => phi y / y^1 - phi y / y^3 + 3 * (phi y / y^5)) atTop
          (𝓝 (0 - 0 + 3 * 0)) :=
        ((tendsto_phi_mul_inv_pow 1).sub (tendsto_phi_mul_inv_pow 3)).add
          ((tendsto_phi_mul_inv_pow 5).const_mul 3)
      have h2 : Tendsto (fun y => phi y * M_hi y) atTop (𝓝 0) := by
        rw [h1]; simpa using h0
      simpa using h2.sub Q_tendsto_zero
    have h := hanti (fun y => phi y * M_hi y - Q y) (fun y => -15 * phi y / y^6)
      (fun y hy => by
        have hy0 : 0 < y := hx.trans_le hy
        have hne : y ≠ 0 := hy0.ne'
        have hdM : HasDerivAt M_hi (-1/y^2 + 3/y^4 - 15/y^6) y := by
          have h1 := hasDerivAt_inv_pow hne 1
          have h3 := hasDerivAt_inv_pow hne 3
          have h5 := (hasDerivAt_inv_pow hne 5).const_mul 3
          have hd' : HasDerivAt (fun z => 1/z^1 - 1/z^3 + 3*(1/z^5))
              (-1/y^2 + 3/y^4 - 15/y^6) y :=
            ((h1.sub h3).add h5).congr_deriv (by
              simp only [Nat.cast_one, Nat.cast_ofNat]; field_simp; ring)
          have heq : M_hi = fun z => 1/z^1 - 1/z^3 + 3*(1/z^5) := by
            funext z; unfold M_hi; ring
          rwa [heq]
        exact (((hasDerivAt_phi y).mul hdM).sub (hasDerivAt_Q y)).congr_deriv (by
          unfold M_hi; field_simp; ring))
      (fun y hy => by
        have hy0 : 0 < y := hx.trans_le hy
        have hphi := (phi_pos y).le
        exact div_nonpos_of_nonpos_of_nonneg (by nlinarith) (pow_nonneg hy0.le 6))
      ht
    linarith

private theorem M_lo_anti {x y : ℝ} (hx : 5 ≤ x) (hxy : x ≤ y) : M_lo y ≤ M_lo x := by
  have hderiv : ∀ z ∈ Icc x y,
      HasDerivAt M_lo ((-z^6 + 3*z^4 - 15*z^2 + 105) / z^8) z := fun z hz => by
    have hz0 : z ≠ 0 := by linarith [hx, hz.1]
    have h1 := hasDerivAt_inv_pow hz0 1
    have h3 := hasDerivAt_inv_pow hz0 3
    have h5 := (hasDerivAt_inv_pow hz0 5).const_mul 3
    have h7 := (hasDerivAt_inv_pow hz0 7).const_mul 15
    have hd' : HasDerivAt (fun w => 1/w^1 - 1/w^3 + 3*(1/w^5) - 15*(1/w^7))
        ((-z^6 + 3*z^4 - 15*z^2 + 105) / z^8) z :=
      (((h1.sub h3).add h5).sub h7).congr_deriv (by
        simp only [Nat.cast_one, Nat.cast_ofNat]; field_simp; ring)
    have heq : M_lo = fun w => 1/w^1 - 1/w^3 + 3*(1/w^5) - 15*(1/w^7) := by
      funext w; unfold M_lo; ring
    rwa [heq]
  have ha : AntitoneOn M_lo (Icc x y) := antitoneOn_of_deriv_nonpos (convex_Icc x y)
    (fun z hz => (hderiv z hz).continuousAt.continuousWithinAt)
    (fun z hz => (hderiv z (interior_subset hz)).differentiableAt.differentiableWithinAt)
    (fun z hz => by
      have hzm : 5 ≤ z := hx.trans (interior_subset hz).1
      rw [(hderiv z (interior_subset hz)).deriv]
      have hz2 : 25 ≤ z^2 := by nlinarith
      have h4 : 0 ≤ z^4 := by positivity
      have hnum : -z^6 + 3*z^4 - 15*z^2 + 105 ≤ 0 := by
        nlinarith [mul_nonneg h4 (show 0 ≤ z^2 - 3 by linarith)]
      exact div_nonpos_of_nonpos_of_nonneg hnum (by positivity))
  exact ha ⟨le_rfl, hxy⟩ ⟨hxy, le_rfl⟩ hxy

private theorem M_hi_anti {x y : ℝ} (hx : 5 ≤ x) (hxy : x ≤ y) : M_hi y ≤ M_hi x := by
  have hderiv : ∀ z ∈ Icc x y,
      HasDerivAt M_hi ((-z^4 + 3*z^2 - 15) / z^6) z := fun z hz => by
    have hz0 : z ≠ 0 := by linarith [hx, hz.1]
    have h1 := hasDerivAt_inv_pow hz0 1
    have h3 := hasDerivAt_inv_pow hz0 3
    have h5 := (hasDerivAt_inv_pow hz0 5).const_mul 3
    have hd' : HasDerivAt (fun w => 1/w^1 - 1/w^3 + 3*(1/w^5))
        ((-z^4 + 3*z^2 - 15) / z^6) z :=
      ((h1.sub h3).add h5).congr_deriv (by
        simp only [Nat.cast_one, Nat.cast_ofNat]; field_simp; ring)
    have heq : M_hi = fun w => 1/w^1 - 1/w^3 + 3*(1/w^5) := by
      funext w; unfold M_hi; ring
    rwa [heq]
  have ha : AntitoneOn M_hi (Icc x y) := antitoneOn_of_deriv_nonpos (convex_Icc x y)
    (fun z hz => (hderiv z hz).continuousAt.continuousWithinAt)
    (fun z hz => (hderiv z (interior_subset hz)).differentiableAt.differentiableWithinAt)
    (fun z hz => by
      have hzm : 5 ≤ z := hx.trans (interior_subset hz).1
      rw [(hderiv z (interior_subset hz)).deriv]
      have hz2 : 25 ≤ z^2 := by nlinarith
      have hnum : -z^4 + 3*z^2 - 15 ≤ 0 := by nlinarith
      exact div_nonpos_of_nonpos_of_nonneg hnum (by positivity))
  exact ha ⟨le_rfl, hxy⟩ ⟨hxy, le_rfl⟩ hxy

private theorem M_lo_pos {x : ℝ} (hx : 5 ≤ x) : 0 < M_lo x := by
  unfold M_lo
  have hx0 : 0 < x := by linarith
  have h1 : 1/x - 1/x^3 = (x^2 - 1) / x^3 := by field_simp
  have h2 : 3/x^5 - 15/x^7 = (3*x^2 - 15) / x^7 := by field_simp
  have ha : 0 < (x^2 - 1) / x^3 := div_pos (by nlinarith) (by positivity)
  have hb : 0 < (3*x^2 - 15) / x^7 := div_pos (by nlinarith) (by positivity)
  linarith

/-! Convexity of `φ` on `[1, ∞)` and exact bin integral bounds. -/

private theorem neg_mul_phi_mono {a b : ℝ} (ha : 1 ≤ a) (hab : a ≤ b) :
    -(a * phi a) ≤ -(b * phi b) := by
  have hd : ∀ w, HasDerivAt (fun z => -(z * phi z)) ((w^2 - 1) * phi w) w := fun w =>
    (((hasDerivAt_id' w).mul (hasDerivAt_phi w)).neg).congr_deriv (by ring)
  have hmono : MonotoneOn (fun w => -(w * phi w)) (Icc a b) :=
    monotoneOn_of_deriv_nonneg (convex_Icc a b)
      (fun w _ => (hd w).continuousAt.continuousWithinAt)
      (fun w _ => (hd w).differentiableAt.differentiableWithinAt)
      (fun w hw => by
        have hw1 : 1 ≤ w := ha.trans (interior_subset hw).1
        rw [(hd w).deriv]
        exact mul_nonneg (by nlinarith) (phi_pos w).le)
  exact hmono ⟨le_rfl, hab⟩ ⟨hab, le_rfl⟩ hab

private theorem phi_convex_Ici_one : ConvexOn ℝ (Ici (1:ℝ)) phi := by
  refine convexOn_of_hasDerivWithinAt2_nonneg (f' := fun z => -(z * phi z))
    (f'' := fun z => (z^2 - 1) * phi z) (convex_Ici (1:ℝ)) phi_continuous.continuousOn
    (fun x _ => (hasDerivAt_phi x).hasDerivWithinAt)
    (fun x _ => ((((hasDerivAt_id' x).mul (hasDerivAt_phi x)).neg).congr_deriv (by ring)).hasDerivWithinAt) ?_
  intro x hx
  have hx1 : 1 ≤ x := (interior_subset hx : (1:ℝ) ≤ x)
  exact mul_nonneg (by nlinarith) (phi_pos x).le

private theorem integral_phi_Ici_one {a b : ℝ} (ha : 1 ≤ a) (hab : a ≤ b) :
    phi ((a + b) / 2) * (b - a) ≤ ∫ z in a..b, phi z ∧
    ∫ z in a..b, phi z ≤ (phi a + phi b) / 2 * (b - a) := by
  let m := (a + b) / 2
  have hm : 1 ≤ m := by dsimp only [m]; linarith
  constructor
  · have htan : ∀ z ∈ Icc a b, phi m + (-(m * phi m)) * (z - m) ≤ phi z := by
      intro z hz
      rcases le_total m z with hmz | hzm
      · have h := nonneg_of_deriv_Icc hmz
          (f := fun y => phi y - (phi m + (-(m * phi m)) * (y - m)))
          (f' := fun y => -(y * phi y) - (-(m * phi m)))
          (fun y _ => ((hasDerivAt_phi y).sub ((hasDerivAt_const y _).add
            (((hasDerivAt_id' y).sub_const m).const_mul _))).congr_deriv (by ring))
          (by simp)
          (fun y hy => by linarith [neg_mul_phi_mono hm hy.1])
        linarith
      · have h := nonneg_of_deriv_Icc hzm
          (f := fun y => (phi z - (phi m + (-(m * phi m)) * (z - m))) -
            (phi y - (phi m + (-(m * phi m)) * (y - m))))
          (f' := fun y => (-(m * phi m)) - (-(y * phi y)))
          (fun y _ => ((hasDerivAt_const y _).sub ((hasDerivAt_phi y).sub
            ((hasDerivAt_const y _).add (((hasDerivAt_id' y).sub_const m).const_mul _)))).congr_deriv (by ring))
          (by simp)
          (fun y hy => by
            have hy1 : 1 ≤ y := (ha.trans hz.1).trans hy.1
            linarith [neg_mul_phi_mono hy1 hy.2])
        linarith
    have hcont : Continuous (fun z : ℝ => phi m + (-(m * phi m)) * (z - m)) := by fun_prop
    have hint : ∫ z in a..b, (phi m + (-(m * phi m)) * (z - m)) = phi m * (b - a) := by
      have hd : ∀ z, HasDerivAt (fun y => phi m * y - m * phi m * ((y - m)^2 / 2))
          (phi m + (-(m * phi m)) * (z - m)) z := fun z => by
        exact (((hasDerivAt_id' z).const_mul (phi m)).sub
          (((((hasDerivAt_id' z).sub_const m).pow 2).div_const 2).const_mul (m * phi m))).congr_deriv
          (by ring)
      rw [integral_eq_sub_of_hasDerivAt (fun z _ => hd z) (hcont.intervalIntegrable a b)]
      unfold m; ring
    rw [← hint]
    exact intervalIntegral.integral_mono_on hab (hcont.intervalIntegrable a b)
      (phi_continuous.intervalIntegrable a b) htan
  · rcases eq_or_lt_of_le hab with rfl | hlt
    · simp
    have hsec : ∀ z ∈ Icc a b, phi z ≤ phi a + (phi b - phi a) / (b - a) * (z - a) := by
      intro z hz
      have hba : 0 < b - a := sub_pos.mpr hlt
      let t := (z - a) / (b - a)
      have ht0 : 0 ≤ t := div_nonneg (sub_nonneg.mpr hz.1) hba.le
      have ht1 : t ≤ 1 := (div_le_one hba).mpr (sub_le_sub_right hz.2 a)
      have hcomb : (1 - t) * a + t * b = z := by unfold t; field_simp; ring
      have hc := phi_convex_Ici_one.2 (ha : a ∈ Ici (1:ℝ)) ((ha.trans hab) : b ∈ Ici (1:ℝ))
        (sub_nonneg.mpr ht1) ht0 (by ring)
      simp only [smul_eq_mul] at hc
      rw [hcomb] at hc
      have hrhs : (1 - t) * phi a + t * phi b = phi a + (phi b - phi a) / (b - a) * (z - a) := by
        unfold t; field_simp; ring
      linarith
    have hcont : Continuous (fun z : ℝ => phi a + (phi b - phi a) / (b - a) * (z - a)) := by fun_prop
    have hint : ∫ z in a..b, (phi a + (phi b - phi a) / (b - a) * (z - a)) =
        (phi a + phi b) / 2 * (b - a) := by
      have hba : (b - a : ℝ) ≠ 0 := (sub_pos.mpr hlt).ne'
      have hd : ∀ z, HasDerivAt (fun y => phi a * y + (phi b - phi a) / (b - a) * ((y - a)^2 / 2))
          (phi a + (phi b - phi a) / (b - a) * (z - a)) z := fun z => by
        exact (((hasDerivAt_id' z).const_mul (phi a)).add
          (((((hasDerivAt_id' z).sub_const a).pow 2).div_const 2).const_mul _)).congr_deriv (by ring)
      rw [integral_eq_sub_of_hasDerivAt (fun z _ => hd z) (hcont.intervalIntegrable a b)]
      field_simp; ring
    rw [← hint]
    exact intervalIntegral.integral_mono_on hab (phi_continuous.intervalIntegrable a b)
      (hcont.intervalIntegrable a b) hsec

private theorem integral_z_phi (a b : ℝ) :
    ∫ z in a..b, z * phi z = phi a - phi b := by
  have hd : ∀ z, HasDerivAt (fun y => -phi y) (z * phi z) z := fun z =>
    (hasDerivAt_phi z).neg.congr_deriv (by ring)
  rw [integral_eq_sub_of_hasDerivAt (fun z _ => hd z)
    ((continuous_id.mul phi_continuous).intervalIntegrable a b)]
  ring

/-! ### Part 3: Certified fixed-point transcendental functions -/

private def expNegSmallDn (t : ℕ) : ℕ :=
  bindN (nmulDn t t) fun t2 =>
  bindN (nmulUp t t) fun t2u =>
  bindN (nmulUp t2u t) fun t3u =>
  bindN (nmulDn t2 t) fun t3d =>
  bindN (nmulDn t3d t) fun t4d =>
  bindN (nmulUp t3u t) fun t4u =>
  bindN (nmulUp t4u t) fun t5u =>
  bindN (nmulDn t4d t) fun t5d =>
  bindN (nmulDn t5d t) fun t6d =>
  bindN (nmulUp t5u t) fun t6u =>
  bindN (nmulUp t6u t) fun t7u =>
  let pos := S + t2 / 2 + t4d / 24 + t6d / 720
  let neg := t + (t3u + 5) / 6 + (t5u + 119) / 120 + (t7u + 5039) / 5040
  pos - neg

private def expNegSmallUp (t : ℕ) : ℕ :=
  bindN (nmulUp t t) fun t2u =>
  bindN (nmulDn t t) fun t2d =>
  bindN (nmulDn t2d t) fun t3d =>
  bindN (nmulUp t2u t) fun t3u =>
  bindN (nmulUp t3u t) fun t4u =>
  bindN (nmulDn t3d t) fun t4d =>
  bindN (nmulDn t4d t) fun t5d =>
  bindN (nmulUp t4u t) fun t5u =>
  bindN (nmulUp t5u t) fun t6u =>
  let pos := S + (t2u + 1) / 2 + (t4u + 23) / 24 + (t6u + 719) / 720
  let neg := t + t3d / 6 + t5d / 120
  pos - neg

private theorem expNegSmallDn_le (t : ℕ) : nval (expNegSmallDn t) ≤ exp (-nval t) := by
  dsimp only [expNegSmallDn]; simp only [bindN_eq]
  set t2 := nmulDn t t
  set t2u := nmulUp t t
  set t3u := nmulUp t2u t
  set t3d := nmulDn t2 t
  set t4d := nmulDn t3d t
  set t4u := nmulUp t3u t
  set t5u := nmulUp t4u t
  set t5d := nmulDn t4d t
  set t6d := nmulDn t5d t
  set t6u := nmulUp t5u t
  set t7u := nmulUp t6u t
  set pos := S + t2 / 2 + t4d / 24 + t6d / 720
  set neg := t + (t3u + 5) / 6 + (t5u + 119) / 120 + (t7u + 5039) / 5040
  rcases le_or_gt pos neg with hpn | hpn
  · rw [Nat.sub_eq_zero_of_le hpn]
    simp only [nval, Nat.cast_zero, zero_div]; exact (exp_pos _).le
  · have hsub : nval (pos - neg) = nval pos - nval neg := by
      unfold nval; rw [Nat.cast_sub hpn.le, sub_div]
    rw [hsub]
    have ht0 : 0 ≤ nval t := nval_nonneg t
    have ht2d : nval t2 ≤ (nval t)^2 := by rw [sq]; exact nmulDn_le t t
    have ht2u : (nval t)^2 ≤ nval t2u := by rw [sq]; exact le_nmulUp t t
    have ht3u : (nval t)^3 ≤ nval t3u := by
      rw [pow_succ]; exact (mul_le_mul_of_nonneg_right ht2u ht0).trans (le_nmulUp t2u t)
    have ht3d : nval t3d ≤ (nval t)^3 := by
      rw [pow_succ]; exact (nmulDn_le t2 t).trans (mul_le_mul_of_nonneg_right ht2d ht0)
    have ht4d : nval t4d ≤ (nval t)^4 := by
      rw [pow_succ]; exact (nmulDn_le t3d t).trans (mul_le_mul_of_nonneg_right ht3d ht0)
    have ht4u : (nval t)^4 ≤ nval t4u := by
      rw [pow_succ]; exact (mul_le_mul_of_nonneg_right ht3u ht0).trans (le_nmulUp t3u t)
    have ht5u : (nval t)^5 ≤ nval t5u := by
      rw [pow_succ]; exact (mul_le_mul_of_nonneg_right ht4u ht0).trans (le_nmulUp t4u t)
    have ht5d : nval t5d ≤ (nval t)^5 := by
      rw [pow_succ]; exact (nmulDn_le t4d t).trans (mul_le_mul_of_nonneg_right ht4d ht0)
    have ht6d : nval t6d ≤ (nval t)^6 := by
      rw [pow_succ]; exact (nmulDn_le t5d t).trans (mul_le_mul_of_nonneg_right ht5d ht0)
    have ht6u : (nval t)^6 ≤ nval t6u := by
      rw [pow_succ]; exact (mul_le_mul_of_nonneg_right ht5u ht0).trans (le_nmulUp t5u t)
    have ht7u : (nval t)^7 ≤ nval t7u := by
      rw [pow_succ]; exact (mul_le_mul_of_nonneg_right ht6u ht0).trans (le_nmulUp t6u t)
    have hp : nval pos ≤ 1 + (nval t)^2/2 + (nval t)^4/24 + (nval t)^6/720 := by
      simp only [pos, nval_add, nval_S]
      have a2 := nval_nat_div_le t2 2 (by norm_num)
      have a4 := nval_nat_div_le t4d 24 (by norm_num)
      have a6 := nval_nat_div_le t6d 720 (by norm_num)
      push_cast at a2 a4 a6
      linarith
    have hn : nval t + (nval t)^3/6 + (nval t)^5/120 + (nval t)^7/5040 ≤ nval neg := by
      simp only [neg, nval_add]
      have b3 := nval_le_nat_div_up t3u 6 5 (by norm_num) rfl
      have b5 := nval_le_nat_div_up t5u 120 119 (by norm_num) rfl
      have b7 := nval_le_nat_div_up t7u 5040 5039 (by norm_num) rfl
      push_cast at b3 b5 b7
      linarith
    have htb := (exp_neg_taylor_bounds ht0).1
    linarith

private theorem le_expNegSmallUp (t : ℕ) : exp (-nval t) ≤ nval (expNegSmallUp t) := by
  dsimp only [expNegSmallUp]; simp only [bindN_eq]
  set t2u := nmulUp t t
  set t2d := nmulDn t t
  set t3d := nmulDn t2d t
  set t3u := nmulUp t2u t
  set t4u := nmulUp t3u t
  set t4d := nmulDn t3d t
  set t5d := nmulDn t4d t
  set t5u := nmulUp t4u t
  set t6u := nmulUp t5u t
  set pos := S + (t2u + 1) / 2 + (t4u + 23) / 24 + (t6u + 719) / 720
  set neg := t + t3d / 6 + t5d / 120
  have ht0 : 0 ≤ nval t := nval_nonneg t
  have ht2d : nval t2d ≤ (nval t)^2 := by rw [sq]; exact nmulDn_le t t
  have ht2u : (nval t)^2 ≤ nval t2u := by rw [sq]; exact le_nmulUp t t
  have ht3u : (nval t)^3 ≤ nval t3u := by
    rw [pow_succ]; exact (mul_le_mul_of_nonneg_right ht2u ht0).trans (le_nmulUp t2u t)
  have ht3d : nval t3d ≤ (nval t)^3 := by
    rw [pow_succ]; exact (nmulDn_le t2d t).trans (mul_le_mul_of_nonneg_right ht2d ht0)
  have ht4d : nval t4d ≤ (nval t)^4 := by
    rw [pow_succ]; exact (nmulDn_le t3d t).trans (mul_le_mul_of_nonneg_right ht3d ht0)
  have ht4u : (nval t)^4 ≤ nval t4u := by
    rw [pow_succ]; exact (mul_le_mul_of_nonneg_right ht3u ht0).trans (le_nmulUp t3u t)
  have ht5u : (nval t)^5 ≤ nval t5u := by
    rw [pow_succ]; exact (mul_le_mul_of_nonneg_right ht4u ht0).trans (le_nmulUp t4u t)
  have ht5d : nval t5d ≤ (nval t)^5 := by
    rw [pow_succ]; exact (nmulDn_le t4d t).trans (mul_le_mul_of_nonneg_right ht4d ht0)
  have ht6u : (nval t)^6 ≤ nval t6u := by
    rw [pow_succ]; exact (mul_le_mul_of_nonneg_right ht5u ht0).trans (le_nmulUp t5u t)
  have hp : 1 + (nval t)^2/2 + (nval t)^4/24 + (nval t)^6/720 ≤ nval pos := by
    simp only [pos, nval_add, nval_S]
    have a2 := nval_le_nat_div_up t2u 2 1 (by norm_num) rfl
    have a4 := nval_le_nat_div_up t4u 24 23 (by norm_num) rfl
    have a6 := nval_le_nat_div_up t6u 720 719 (by norm_num) rfl
    push_cast at a2 a4 a6
    linarith
  have hn : nval neg ≤ nval t + (nval t)^3/6 + (nval t)^5/120 := by
    simp only [neg, nval_add]
    have b3 := nval_nat_div_le t3d 6 (by norm_num)
    have b5 := nval_nat_div_le t5d 120 (by norm_num)
    push_cast at b3 b5
    linarith
  have htb := (exp_neg_taylor_bounds ht0).2
  have hdiff : exp (-nval t) ≤ nval pos - nval neg := by linarith
  have hge : neg ≤ pos := by
    have hlt : nval neg < nval pos := by linarith [exp_pos (-nval t)]
    have : (neg : ℝ) < (pos : ℝ) := (div_lt_div_iff_of_pos_right two30_pos).mp hlt
    exact_mod_cast this.le
  rw [show nval (pos - neg) = nval pos - nval neg by unfold nval; rw [Nat.cast_sub hge, sub_div]]
  exact hdiff

private def expNegDnAux : ℕ → ℕ → ℕ
  | 0, y => expNegSmallDn y
  | fuel + 1, y =>
      if leNat y 134217728 then expNegSmallDn y
      else bindN (expNegDnAux fuel ((y + 1) / 2)) fun r => nmulDn r r

private def expNegUpAux : ℕ → ℕ → ℕ
  | 0, y => expNegSmallUp y
  | fuel + 1, y =>
      if leNat y 134217728 then expNegSmallUp y
      else bindN (expNegUpAux fuel (y / 2)) fun r => nmulUp r r

private theorem expNegDnAux_le : ∀ (fuel y : ℕ), nval (expNegDnAux fuel y) ≤ exp (-nval y)
  | 0, y => expNegSmallDn_le y
  | fuel + 1, y => by
      unfold expNegDnAux
      by_cases h : leNat y 134217728 = true
      · rw [if_pos h]; exact expNegSmallDn_le y
      · rw [if_neg h, bindN_eq]
        set r := expNegDnAux fuel ((y + 1) / 2)
        have hr : nval r ≤ exp (-nval ((y + 1) / 2)) := expNegDnAux_le fuel ((y + 1) / 2)
        have hhalf : nval y / 2 ≤ nval ((y + 1) / 2) := by
          have := nval_le_nat_div_up y 2 1 (by norm_num) rfl
          push_cast at this; exact this
        have hsq : exp (-nval ((y + 1) / 2)) * exp (-nval ((y + 1) / 2)) ≤ exp (-nval y) := by
          rw [← exp_add]; exact exp_le_exp.mpr (by linarith)
        exact (nmulDn_le r r).trans ((mul_le_mul hr hr (nval_nonneg r) (exp_pos _).le).trans hsq)

private theorem le_expNegUpAux : ∀ (fuel y : ℕ), exp (-nval y) ≤ nval (expNegUpAux fuel y)
  | 0, y => le_expNegSmallUp y
  | fuel + 1, y => by
      unfold expNegUpAux
      by_cases h : leNat y 134217728 = true
      · rw [if_pos h]; exact le_expNegSmallUp y
      · rw [if_neg h, bindN_eq]
        set r := expNegUpAux fuel (y / 2)
        have hr : exp (-nval (y / 2)) ≤ nval r := le_expNegUpAux fuel (y / 2)
        have hhalf : nval (y / 2) ≤ nval y / 2 := by
          have := nval_nat_div_le y 2 (by norm_num)
          push_cast at this; exact this
        have hsq : exp (-nval y) ≤ exp (-nval (y / 2)) * exp (-nval (y / 2)) := by
          rw [← exp_add]; exact exp_le_exp.mpr (by linarith)
        exact hsq.trans ((mul_le_mul hr hr (exp_pos _).le (nval_nonneg r)).trans (le_nmulUp r r))

private def expNegDn (y : ℕ) : ℕ :=
  bindN y fun y => if leNat (30 * S) y then 0 else expNegDnAux 10 y

private def expNegUp (y : ℕ) : ℕ :=
  bindN y fun y => if leNat (30 * S) y then 1 else expNegUpAux 10 y

private theorem expNegDn_le (y : ℕ) : nval (expNegDn y) ≤ exp (-nval y) := by
  unfold expNegDn; rw [bindN_eq]
  by_cases h : leNat (30 * S) y = true
  · rw [if_pos h]; simp only [nval, Nat.cast_zero, zero_div]; exact (exp_pos _).le
  · rw [if_neg h]; exact expNegDnAux_le 10 y

private theorem le_expNegUp (y : ℕ) : exp (-nval y) ≤ nval (expNegUp y) := by
  unfold expNegUp; rw [bindN_eq]
  by_cases h : leNat (30 * S) y = true
  · rw [if_pos h]
    have hy : (30 : ℝ) ≤ nval y := by
      have h1 := leNat_spec h
      have h2 : (30 * (2^30 : ℝ)) ≤ (y : ℝ) := by
        have : (30 * S : ℝ) ≤ (y : ℝ) := by exact_mod_cast h1
        rwa [S_real] at this
      unfold nval; rw [le_div_iff₀ two30_pos]; linarith
    have he30 : exp (-30 : ℝ) ≤ nval 1 := by
      unfold nval
      rw [exp_neg, inv_le_comm₀ (exp_pos _) (by positivity)]
      have : (2^30 : ℝ) ≤ exp (30 : ℝ) := by exp_bound
      simpa using this
    exact (exp_le_exp.mpr (by linarith)).trans he30
  · rw [if_neg h]; exact le_expNegUpAux 10 y

private def logisticDn (x : ℤ) : ℕ :=
  if leInt 0 x then
    bindN (expNegUp x.toNat) fun e => ndivDn S (S + e)
  else
    bindN (expNegDn (-x).toNat) fun e => ndivDn e (S + e)

private def logisticUp (x : ℤ) : ℕ :=
  if leInt 0 x then
    bindN (expNegDn x.toNat) fun e => ndivUp S (S + e)
  else
    bindN (expNegUp (-x).toNat) fun e => ndivUp e (S + e)

private theorem logisticDn_le (x : ℤ) : nval (logisticDn x) ≤ logistic (sval x) := by
  have hSpos : 0 < S := by norm_num [S]
  unfold logisticDn
  by_cases h : leInt 0 x = true
  · rw [if_pos h, bindN_eq]
    have hx : 0 ≤ x := leInt_spec h
    have hxn : nval x.toNat = sval x := by
      unfold nval sval
      congr 1; exact_mod_cast Int.toNat_of_nonneg hx
    set e := expNegUp x.toNat
    have he : exp (-sval x) ≤ nval e := by rw [← hxn]; exact le_expNegUp x.toNat
    have hd : nval (ndivDn S (S + e)) ≤ nval S / nval (S + e) :=
      ndivDn_le S (Nat.add_pos_left hSpos e)
    rw [nval_S, nval_add, nval_S] at hd
    refine hd.trans ?_
    unfold logistic
    exact div_le_div_of_nonneg_left zero_le_one (by positivity) (by linarith)
  · rw [if_neg h, bindN_eq]
    have hx : x < 0 := not_leInt_spec (Bool.eq_false_iff.mpr h)
    have hxn : nval (-x).toNat = -sval x := by
      unfold nval sval
      have hpos : 0 ≤ -x := by omega
      rw [← neg_div, ← Int.cast_neg]
      congr 1; exact_mod_cast Int.toNat_of_nonneg hpos
    set e := expNegDn (-x).toNat
    have he : nval e ≤ exp (sval x) := by
      have := expNegDn_le (-x).toNat; rwa [hxn, neg_neg] at this
    have hd : nval (ndivDn e (S + e)) ≤ nval e / nval (S + e) :=
      ndivDn_le e (Nat.add_pos_left hSpos e)
    rw [nval_add, nval_S] at hd
    refine hd.trans ?_
    rw [logistic_eq (sval x)]
    have he0 : 0 ≤ nval e := nval_nonneg e
    have hep : 0 < exp (sval x) := exp_pos _
    rw [div_le_div_iff₀ (by linarith) (by linarith)]
    nlinarith

private theorem le_logisticUp (x : ℤ) : logistic (sval x) ≤ nval (logisticUp x) := by
  have hSpos : 0 < S := by norm_num [S]
  unfold logisticUp
  by_cases h : leInt 0 x = true
  · rw [if_pos h, bindN_eq]
    have hx : 0 ≤ x := leInt_spec h
    have hxn : nval x.toNat = sval x := by
      unfold nval sval
      congr 1; exact_mod_cast Int.toNat_of_nonneg hx
    set e := expNegDn x.toNat
    have he : nval e ≤ exp (-sval x) := by rw [← hxn]; exact expNegDn_le x.toNat
    have hd : nval S / nval (S + e) ≤ nval (ndivUp S (S + e)) :=
      le_ndivUp S (Nat.add_pos_left hSpos e)
    rw [nval_S, nval_add, nval_S] at hd
    refine le_trans ?_ hd
    unfold logistic
    exact div_le_div_of_nonneg_left zero_le_one (by linarith [nval_nonneg e]) (by linarith)
  · rw [if_neg h, bindN_eq]
    have hx : x < 0 := not_leInt_spec (Bool.eq_false_iff.mpr h)
    have hxn : nval (-x).toNat = -sval x := by
      unfold nval sval
      have hpos : 0 ≤ -x := by omega
      rw [← neg_div, ← Int.cast_neg]
      congr 1; exact_mod_cast Int.toNat_of_nonneg hpos
    set e := expNegUp (-x).toNat
    have he : exp (sval x) ≤ nval e := by
      have := le_expNegUp (-x).toNat; rwa [hxn, neg_neg] at this
    have hd : nval e / nval (S + e) ≤ nval (ndivUp e (S + e)) :=
      le_ndivUp e (Nat.add_pos_left hSpos e)
    rw [nval_add, nval_S] at hd
    refine le_trans ?_ hd
    rw [logistic_eq (sval x)]
    have hep : 0 < exp (sval x) := exp_pos _
    rw [div_le_div_iff₀ (by linarith) (by linarith [nval_nonneg e])]
    nlinarith

private def PHI0_DN : ℕ := 428361011
private def PHI0_UP : ℕ := 428361013

private theorem phi0_bounds : nval PHI0_DN ≤ phi 0 ∧ phi 0 ≤ nval PHI0_UP := by
  have h1 := phi_zero_gt
  have h2 := phi_zero_lt
  constructor
  · have : nval PHI0_DN < 0.39894228 := by
      unfold nval PHI0_DN; norm_num
    linarith
  · have : (0.398942281 : ℝ) < nval PHI0_UP := by
      unfold nval PHI0_UP; norm_num
    linarith

private def phiDn (z : ℕ) : ℕ :=
  let z2u := nmulUp z z
  nmulDn PHI0_DN (expNegDn ((z2u + 1) / 2))

private def phiUp (z : ℕ) : ℕ :=
  let z2d := nmulDn z z
  nmulUp PHI0_UP (expNegUp (z2d / 2))

private theorem phiDn_le (z : ℕ) : nval (phiDn z) ≤ phi (nval z) := by
  unfold phiDn
  rw [phi_exp (nval z)]
  have hz2 : (nval z)^2 ≤ nval (nmulUp z z) := by rw [sq]; exact le_nmulUp z z
  have hhalf : (nval z)^2 / 2 ≤ nval ((nmulUp z z + 1) / 2) := by
    have := nval_le_nat_div_up (nmulUp z z) 2 1 (by norm_num) rfl
    push_cast at this; linarith
  have he : nval (expNegDn ((nmulUp z z + 1) / 2)) ≤ exp (-((nval z)^2 / 2)) :=
    (expNegDn_le _).trans (exp_le_exp.mpr (by linarith))
  exact (nmulDn_le _ _).trans (mul_le_mul phi0_bounds.1 he (nval_nonneg _) (phi_pos 0).le)

private theorem le_phiUp (z : ℕ) : phi (nval z) ≤ nval (phiUp z) := by
  unfold phiUp
  rw [phi_exp (nval z)]
  have hz2 : nval (nmulDn z z) ≤ (nval z)^2 := by rw [sq]; exact nmulDn_le z z
  have hhalf : nval (nmulDn z z / 2) ≤ (nval z)^2 / 2 := by
    have := nval_nat_div_le (nmulDn z z) 2 (by norm_num)
    push_cast at this; linarith
  have he : exp (-((nval z)^2 / 2)) ≤ nval (expNegUp (nmulDn z z / 2)) :=
    (exp_le_exp.mpr (by linarith)).trans (le_expNegUp _)
  exact (mul_le_mul phi0_bounds.2 he (exp_pos _).le (nval_nonneg _)).trans (le_nmulUp _ _)

/-! Mill's ratio, `log1p`, and `bias` in fixed-point arithmetic. -/

private def mLoDn (x : ℕ) : ℕ :=
  bindN (ndivDn S x) fun invD =>
  bindN (ndivUp S x) fun invU =>
  bindN (nmulDn invD invD) fun inv2D =>
  bindN (nmulUp invU invU) fun inv2U =>
  bindN (nmulUp inv2U invU) fun inv3U =>
  bindN (nmulDn inv2D inv2D) fun inv4D =>
  bindN (nmulUp inv2U inv2U) fun inv4U =>
  bindN (nmulDn inv4D invD) fun inv5D =>
  bindN (nmulUp (nmulUp inv4U inv2U) invU) fun inv7U =>
  (invD + 3 * inv5D) - (inv3U + 15 * inv7U)

private def mHiUp (x : ℕ) : ℕ :=
  bindN (ndivDn S x) fun invD =>
  bindN (ndivUp S x) fun invU =>
  bindN (nmulDn invD invD) fun inv2D =>
  bindN (nmulUp invU invU) fun inv2U =>
  bindN (nmulDn inv2D invD) fun inv3D =>
  bindN (nmulUp (nmulUp inv2U inv2U) invU) fun inv5U =>
  (invU + 3 * inv5U) - inv3D

private theorem mLoDn_le_max {x : ℕ} (hx : 0 < x) :
    nval (mLoDn x) ≤ max 0 (M_lo (nval x)) := by
  dsimp only [mLoDn]; simp only [bindN_eq]; unfold M_lo
  set invD := ndivDn S x
  set invU := ndivUp S x
  set inv2D := nmulDn invD invD
  set inv2U := nmulUp invU invU
  set inv3U := nmulUp inv2U invU
  set inv4D := nmulDn inv2D inv2D
  set inv4U := nmulUp inv2U inv2U
  set inv5D := nmulDn inv4D invD
  set inv7U := nmulUp (nmulUp inv4U inv2U) invU
  set pos := invD + 3 * inv5D
  set neg := inv3U + 15 * inv7U
  have hxR : 0 < nval x := div_pos (Nat.cast_pos.mpr hx) two30_pos
  have hiD : nval invD ≤ 1 / nval x := by
    have := ndivDn_le S hx; rwa [nval_S] at this
  have hiU : 1 / nval x ≤ nval invU := by
    have := le_ndivUp S hx; rwa [nval_S] at this
  have hi0 : 0 ≤ 1 / nval x := div_nonneg zero_le_one hxR.le
  have hi2D : nval inv2D ≤ 1 / (nval x)^2 := by
    calc nval inv2D ≤ nval invD * nval invD := nmulDn_le _ _
      _ ≤ (1 / nval x) * (1 / nval x) := mul_le_mul hiD hiD (nval_nonneg _) hi0
      _ = 1 / (nval x)^2 := by ring
  have hi2U : 1 / (nval x)^2 ≤ nval inv2U := by
    calc 1 / (nval x)^2 = (1 / nval x) * (1 / nval x) := by ring
      _ ≤ nval invU * nval invU := mul_le_mul hiU hiU hi0 (nval_nonneg _)
      _ ≤ nval inv2U := le_nmulUp _ _
  have hi3U : 1 / (nval x)^3 ≤ nval inv3U := by
    calc 1 / (nval x)^3 = (1 / (nval x)^2) * (1 / nval x) := by ring
      _ ≤ nval inv2U * nval invU := mul_le_mul hi2U hiU hi0 (nval_nonneg _)
      _ ≤ nval inv3U := le_nmulUp _ _
  have hi4D : nval inv4D ≤ 1 / (nval x)^4 := by
    calc nval inv4D ≤ nval inv2D * nval inv2D := nmulDn_le _ _
      _ ≤ (1 / (nval x)^2) * (1 / (nval x)^2) := mul_le_mul hi2D hi2D (nval_nonneg _) (by positivity)
      _ = 1 / (nval x)^4 := by ring
  have hi4U : 1 / (nval x)^4 ≤ nval inv4U := by
    calc 1 / (nval x)^4 = (1 / (nval x)^2) * (1 / (nval x)^2) := by ring
      _ ≤ nval inv2U * nval inv2U := mul_le_mul hi2U hi2U (by positivity) (nval_nonneg _)
      _ ≤ nval inv4U := le_nmulUp _ _
  have hi5D : nval inv5D ≤ 1 / (nval x)^5 := by
    calc nval inv5D ≤ nval inv4D * nval invD := nmulDn_le _ _
      _ ≤ (1 / (nval x)^4) * (1 / nval x) := mul_le_mul hi4D hiD (nval_nonneg _) (by positivity)
      _ = 1 / (nval x)^5 := by ring
  have hi6U : 1 / (nval x)^6 ≤ nval (nmulUp inv4U inv2U) := by
    calc 1 / (nval x)^6 = (1 / (nval x)^4) * (1 / (nval x)^2) := by ring
      _ ≤ nval inv4U * nval inv2U := mul_le_mul hi4U hi2U (by positivity) (nval_nonneg _)
      _ ≤ nval (nmulUp inv4U inv2U) := le_nmulUp _ _
  have hi7U : 1 / (nval x)^7 ≤ nval inv7U := by
    calc 1 / (nval x)^7 = (1 / (nval x)^6) * (1 / nval x) := by ring
      _ ≤ nval (nmulUp inv4U inv2U) * nval invU := mul_le_mul hi6U hiU hi0 (nval_nonneg _)
      _ ≤ nval inv7U := le_nmulUp _ _
  have hpos : nval pos ≤ 1 / nval x + 3 / (nval x)^5 := by
    have h3 : nval (3 * inv5D) = 3 * nval inv5D := by unfold nval; push_cast; ring
    have heq : nval pos = nval invD + nval (3 * inv5D) := nval_add _ _
    have hm : 3 * (1 / (nval x)^5) = 3 / (nval x)^5 := by ring
    linarith
  have hneg : 1 / (nval x)^3 + 15 / (nval x)^7 ≤ nval neg := by
    have h15 : nval (15 * inv7U) = 15 * nval inv7U := by unfold nval; push_cast; ring
    have heq : nval neg = nval inv3U + nval (15 * inv7U) := nval_add _ _
    have hm : 15 * (1 / (nval x)^7) = 15 / (nval x)^7 := by ring
    linarith
  rcases le_or_gt pos neg with hpn | hpn
  · rw [Nat.sub_eq_zero_of_le hpn]
    simp only [nval, Nat.cast_zero, zero_div]; exact le_max_left _ _
  · have hsub : nval (pos - neg) = nval pos - nval neg := by
      unfold nval; rw [Nat.cast_sub hpn.le, sub_div]
    rw [hsub]; exact (by linarith : nval pos - nval neg ≤ _).trans (le_max_right _ _)

private theorem mLoDn_le_of_pos {x : ℕ} (hx : 0 < x) (hm : 0 < mLoDn x) :
    nval (mLoDn x) ≤ M_lo (nval x) := by
  have h1 := mLoDn_le_max hx
  have hpos : 0 < nval (mLoDn x) := div_pos (Nat.cast_pos.mpr hm) two30_pos
  rcases le_total 0 (M_lo (nval x)) with h0 | h0
  · rwa [max_eq_right h0] at h1
  · rw [max_eq_left h0] at h1; linarith

private theorem le_mHiUp {x : ℕ} (hx : 0 < x) :
    M_hi (nval x) ≤ nval (mHiUp x) := by
  dsimp only [mHiUp]; simp only [bindN_eq]; unfold M_hi
  set invD := ndivDn S x
  set invU := ndivUp S x
  set inv2D := nmulDn invD invD
  set inv2U := nmulUp invU invU
  set inv3D := nmulDn inv2D invD
  set inv5U := nmulUp (nmulUp inv2U inv2U) invU
  set pos := invU + 3 * inv5U
  set neg := inv3D
  have hxR : 0 < nval x := div_pos (Nat.cast_pos.mpr hx) two30_pos
  have hiD : nval invD ≤ 1 / nval x := by
    have := ndivDn_le S hx; rwa [nval_S] at this
  have hiU : 1 / nval x ≤ nval invU := by
    have := le_ndivUp S hx; rwa [nval_S] at this
  have hi0 : 0 ≤ 1 / nval x := div_nonneg zero_le_one hxR.le
  have hi2D : nval inv2D ≤ 1 / (nval x)^2 := by
    calc nval inv2D ≤ nval invD * nval invD := nmulDn_le _ _
      _ ≤ (1 / nval x) * (1 / nval x) := mul_le_mul hiD hiD (nval_nonneg _) hi0
      _ = 1 / (nval x)^2 := by ring
  have hi2U : 1 / (nval x)^2 ≤ nval inv2U := by
    calc 1 / (nval x)^2 = (1 / nval x) * (1 / nval x) := by ring
      _ ≤ nval invU * nval invU := mul_le_mul hiU hiU hi0 (nval_nonneg _)
      _ ≤ nval inv2U := le_nmulUp _ _
  have hi3D : nval inv3D ≤ 1 / (nval x)^3 := by
    calc nval inv3D ≤ nval inv2D * nval invD := nmulDn_le _ _
      _ ≤ (1 / (nval x)^2) * (1 / nval x) := mul_le_mul hi2D hiD (nval_nonneg _) (by positivity)
      _ = 1 / (nval x)^3 := by ring
  have hi4U : 1 / (nval x)^4 ≤ nval (nmulUp inv2U inv2U) := by
    calc 1 / (nval x)^4 = (1 / (nval x)^2) * (1 / (nval x)^2) := by ring
      _ ≤ nval inv2U * nval inv2U := mul_le_mul hi2U hi2U (by positivity) (nval_nonneg _)
      _ ≤ nval (nmulUp inv2U inv2U) := le_nmulUp _ _
  have hi5U : 1 / (nval x)^5 ≤ nval inv5U := by
    calc 1 / (nval x)^5 = (1 / (nval x)^4) * (1 / nval x) := by ring
      _ ≤ nval (nmulUp inv2U inv2U) * nval invU := mul_le_mul hi4U hiU hi0 (nval_nonneg _)
      _ ≤ nval inv5U := le_nmulUp _ _
  have hpos : 1 / nval x + 3 / (nval x)^5 ≤ nval pos := by
    have h3 : nval (3 * inv5U) = 3 * nval inv5U := by unfold nval; push_cast; ring
    have heq : nval pos = nval invU + nval (3 * inv5U) := nval_add _ _
    have hm : 3 * (1 / (nval x)^5) = 3 / (nval x)^5 := by ring
    linarith
  have hMpos : 0 < 1 / nval x - 1 / (nval x)^3 + 3 / (nval x)^5 := by
    have : 1 / nval x - 1 / (nval x)^3 + 3 / (nval x)^5 =
        ((nval x)^4 - (nval x)^2 + 3) / (nval x)^5 := by field_simp
    rw [this]
    apply div_pos _ (pow_pos hxR 5)
    nlinarith [sq_nonneg ((nval x)^2 - 1/2)]
  have hge : neg ≤ pos := by
    have hlt : nval neg < nval pos := by linarith
    have : (neg : ℝ) < (pos : ℝ) := (div_lt_div_iff_of_pos_right two30_pos).mp hlt
    exact_mod_cast this.le
  rw [show nval (pos - neg) = nval pos - nval neg by unfold nval; rw [Nat.cast_sub hge, sub_div]]
  linarith

private def log1pDn (u : ℕ) : ℤ :=
  bindN (nmulDn u u) fun u2d => bindN (nmulUp u u) fun u2u =>
  bindN (nmulDn u2d u) fun u3d => bindN (nmulUp u2u u) fun u3u =>
  bindN (nmulDn u3d u) fun u4d => bindN (nmulUp u3u u) fun u4u =>
  bindN (nmulDn u4d u) fun u5d => bindN (nmulUp u4u u) fun u5u =>
  bindN (nmulDn u5d u) fun u6d => bindN (nmulUp u5u u) fun u6u =>
  bindN (nmulDn u6d u) fun u7d => bindN (nmulUp u6u u) fun u7u =>
  bindN (nmulUp u7u u) fun u8u =>
  ((u + u3d/3 + u5d/5 + u7d/7 : ℕ) : ℤ) -
    (((u2u+1)/2 + (u4u+3)/4 + (u6u+5)/6 + (u8u+7)/8 : ℕ) : ℤ)

private def log1pUp (u : ℕ) : ℤ :=
  bindN (nmulDn u u) fun u2d => bindN (nmulUp u u) fun u2u =>
  bindN (nmulDn u2d u) fun u3d => bindN (nmulUp u2u u) fun u3u =>
  bindN (nmulDn u3d u) fun u4d => bindN (nmulUp u3u u) fun u4u =>
  bindN (nmulDn u4d u) fun u5d => bindN (nmulUp u4u u) fun u5u =>
  bindN (nmulDn u5d u) fun u6d => bindN (nmulUp u5u u) fun u6u =>
  bindN (nmulUp u6u u) fun u7u =>
  ((u + (u3u+2)/3 + (u5u+4)/5 + (u7u+6)/7 : ℕ) : ℤ) -
    ((u2d/2 + u4d/4 + u6d/6 : ℕ) : ℤ)

private theorem log1pDn_le (u : ℕ) : sval (log1pDn u) ≤ Real.log (1 + nval u) := by
  dsimp only [log1pDn]; simp only [bindN_eq]
  set u2d := nmulDn u u; set u2u := nmulUp u u
  set u3d := nmulDn u2d u; set u3u := nmulUp u2u u
  set u4d := nmulDn u3d u; set u4u := nmulUp u3u u
  set u5d := nmulDn u4d u; set u5u := nmulUp u4u u
  set u6d := nmulDn u5d u; set u6u := nmulUp u5u u
  set u7d := nmulDn u6d u; set u7u := nmulUp u6u u
  set u8u := nmulUp u7u u
  have hu0 : 0 ≤ nval u := nval_nonneg u
  have h2d : nval u2d ≤ (nval u)^2 := by rw [sq]; exact nmulDn_le u u
  have h2u : (nval u)^2 ≤ nval u2u := by rw [sq]; exact le_nmulUp u u
  have h3d : nval u3d ≤ (nval u)^3 := by rw [pow_succ]; exact (nmulDn_le u2d u).trans (mul_le_mul_of_nonneg_right h2d hu0)
  have h3u : (nval u)^3 ≤ nval u3u := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h2u hu0).trans (le_nmulUp u2u u)
  have h4d : nval u4d ≤ (nval u)^4 := by rw [pow_succ]; exact (nmulDn_le u3d u).trans (mul_le_mul_of_nonneg_right h3d hu0)
  have h4u : (nval u)^4 ≤ nval u4u := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h3u hu0).trans (le_nmulUp u3u u)
  have h5d : nval u5d ≤ (nval u)^5 := by rw [pow_succ]; exact (nmulDn_le u4d u).trans (mul_le_mul_of_nonneg_right h4d hu0)
  have h5u : (nval u)^5 ≤ nval u5u := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h4u hu0).trans (le_nmulUp u4u u)
  have h6d : nval u6d ≤ (nval u)^6 := by rw [pow_succ]; exact (nmulDn_le u5d u).trans (mul_le_mul_of_nonneg_right h5d hu0)
  have h6u : (nval u)^6 ≤ nval u6u := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h5u hu0).trans (le_nmulUp u5u u)
  have h7d : nval u7d ≤ (nval u)^7 := by rw [pow_succ]; exact (nmulDn_le u6d u).trans (mul_le_mul_of_nonneg_right h6d hu0)
  have h7u : (nval u)^7 ≤ nval u7u := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h6u hu0).trans (le_nmulUp u6u u)
  have h8u : (nval u)^8 ≤ nval u8u := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h7u hu0).trans (le_nmulUp u7u u)
  rw [sval_sub, ← nval_eq_sval, ← nval_eq_sval]
  simp only [nval_add]
  have a3 := nval_nat_div_le u3d 3 (by norm_num)
  have a5 := nval_nat_div_le u5d 5 (by norm_num)
  have a7 := nval_nat_div_le u7d 7 (by norm_num)
  have b2 := nval_le_nat_div_up u2u 2 1 (by norm_num) rfl
  have b4 := nval_le_nat_div_up u4u 4 3 (by norm_num) rfl
  have b6 := nval_le_nat_div_up u6u 6 5 (by norm_num) rfl
  have b8 := nval_le_nat_div_up u8u 8 7 (by norm_num) rfl
  push_cast at a3 a5 a7 b2 b4 b6 b8
  linarith [(log1p_bounds hu0).1]

private theorem le_log1pUp (u : ℕ) : Real.log (1 + nval u) ≤ sval (log1pUp u) := by
  dsimp only [log1pUp]; simp only [bindN_eq]
  set u2d := nmulDn u u; set u2u := nmulUp u u
  set u3d := nmulDn u2d u; set u3u := nmulUp u2u u
  set u4d := nmulDn u3d u; set u4u := nmulUp u3u u
  set u5d := nmulDn u4d u; set u5u := nmulUp u4u u
  set u6d := nmulDn u5d u; set u6u := nmulUp u5u u
  set u7u := nmulUp u6u u
  have hu0 : 0 ≤ nval u := nval_nonneg u
  have h2d : nval u2d ≤ (nval u)^2 := by rw [sq]; exact nmulDn_le u u
  have h2u : (nval u)^2 ≤ nval u2u := by rw [sq]; exact le_nmulUp u u
  have h3d : nval u3d ≤ (nval u)^3 := by rw [pow_succ]; exact (nmulDn_le u2d u).trans (mul_le_mul_of_nonneg_right h2d hu0)
  have h3u : (nval u)^3 ≤ nval u3u := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h2u hu0).trans (le_nmulUp u2u u)
  have h4d : nval u4d ≤ (nval u)^4 := by rw [pow_succ]; exact (nmulDn_le u3d u).trans (mul_le_mul_of_nonneg_right h3d hu0)
  have h4u : (nval u)^4 ≤ nval u4u := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h3u hu0).trans (le_nmulUp u3u u)
  have h5d : nval u5d ≤ (nval u)^5 := by rw [pow_succ]; exact (nmulDn_le u4d u).trans (mul_le_mul_of_nonneg_right h4d hu0)
  have h5u : (nval u)^5 ≤ nval u5u := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h4u hu0).trans (le_nmulUp u4u u)
  have h6d : nval u6d ≤ (nval u)^6 := by rw [pow_succ]; exact (nmulDn_le u5d u).trans (mul_le_mul_of_nonneg_right h5d hu0)
  have h6u : (nval u)^6 ≤ nval u6u := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h5u hu0).trans (le_nmulUp u5u u)
  have h7u : (nval u)^7 ≤ nval u7u := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h6u hu0).trans (le_nmulUp u6u u)
  rw [sval_sub, ← nval_eq_sval, ← nval_eq_sval]
  simp only [nval_add]
  have a3 := nval_le_nat_div_up u3u 3 2 (by norm_num) rfl
  have a5 := nval_le_nat_div_up u5u 5 4 (by norm_num) rfl
  have a7 := nval_le_nat_div_up u7u 7 6 (by norm_num) rfl
  have b2 := nval_nat_div_le u2d 2 (by norm_num)
  have b4 := nval_nat_div_le u4d 4 (by norm_num)
  have b6 := nval_nat_div_le u6d 6 (by norm_num)
  push_cast at a3 a5 a7 b2 b4 b6
  linarith [(log1p_bounds hu0).2]

private def BIAS_EXTRA : ℕ := 570157

private def biasUp (d1 : ℕ) : ℕ :=
  bindN ((27 * d1 + 999) / 1000) fun u =>
  bindN (nmulUp u u) fun u2 =>
  bindN (nmulUp u2 u) fun u3 =>
  bindN (nmulUp u3 u) fun u4 =>
  bindN (nmulUp u4 u) fun u5 =>
  bindN (nmulUp u5 u) fun u6 =>
  bindN (nmulUp u6 u) fun u7 =>
  let rem := ndivUp u7 (7 * (S - u))
  let neglog := u + (u2+1)/2 + (u3+2)/3 + (u4+3)/4 + (u5+4)/5 + (u6+5)/6 + rem
  neglog + BIAS_EXTRA

private theorem le_biasUp {d1 : ℕ} {d : ℝ} (hd : d ≤ nval d1)
    (hu_lt : (27 * d1 + 999) / 1000 < S) :
    SeventhTest.Window.bias 0.027 0.023 d ≤ nval (biasUp d1) := by
  dsimp only [biasUp]; simp only [bindN_eq]; unfold SeventhTest.Window.bias gapLog
  set u := (27 * d1 + 999) / 1000
  have huR : 0.027 * d ≤ nval u := by
    have h1 := real_le_nat_div_up (27 * d1) 1000 (by norm_num)
    have h2 : 0.027 * nval d1 ≤ nval u := by
      unfold nval u
      have : (0.027 : ℝ) * ((d1 : ℝ) / 2^30) = ((27 * d1 : ℕ) : ℝ) / 1000 / 2^30 := by push_cast; ring
      rw [this]
      exact div_le_div_of_nonneg_right h1 two30_pos.le
    linarith
  have hu1 : nval u < 1 := by
    unfold nval; rw [div_lt_one two30_pos]
    have : (u : ℝ) < (S : ℝ) := by exact_mod_cast hu_lt
    rwa [S_real] at this
  have hlog_mono : -Real.log (1 - 0.027 * d) ≤ -Real.log (1 - nval u) := by
    apply neg_le_neg
    exact Real.log_le_log (by linarith) (by linarith)
  have hu0 : 0 ≤ nval u := nval_nonneg u
  set u2 := nmulUp u u; set u3 := nmulUp u2 u; set u4 := nmulUp u3 u
  set u5 := nmulUp u4 u; set u6 := nmulUp u5 u; set u7 := nmulUp u6 u
  have h2 : (nval u)^2 ≤ nval u2 := by rw [sq]; exact le_nmulUp u u
  have h3 : (nval u)^3 ≤ nval u3 := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h2 hu0).trans (le_nmulUp u2 u)
  have h4 : (nval u)^4 ≤ nval u4 := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h3 hu0).trans (le_nmulUp u3 u)
  have h5 : (nval u)^5 ≤ nval u5 := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h4 hu0).trans (le_nmulUp u4 u)
  have h6 : (nval u)^6 ≤ nval u6 := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h5 hu0).trans (le_nmulUp u5 u)
  have h7 : (nval u)^7 ≤ nval u7 := by rw [pow_succ]; exact (mul_le_mul_of_nonneg_right h6 hu0).trans (le_nmulUp u6 u)
  have hden_pos : 0 < 7 * (S - u) := by omega
  have hden_eq : nval (7 * (S - u)) = 7 * (1 - nval u) := by
    unfold nval; rw [Nat.cast_mul, Nat.cast_sub hu_lt.le, S_real]; field_simp [two30_pos.ne']; ring
  have hrem : (nval u)^7 / (7 * (1 - nval u)) ≤ nval (ndivUp u7 (7 * (S - u))) := by
    have hd1 := le_ndivUp u7 hden_pos
    rw [hden_eq] at hd1
    exact (div_le_div_of_nonneg_right h7 (by linarith)).trans hd1
  have hextra : (0.023 : ℝ)^2 + 0.000002 ≤ nval BIAS_EXTRA := by
    unfold nval BIAS_EXTRA; norm_num
  have a2 := nval_le_nat_div_up u2 2 1 (by norm_num) rfl
  have a3 := nval_le_nat_div_up u3 3 2 (by norm_num) rfl
  have a4 := nval_le_nat_div_up u4 4 3 (by norm_num) rfl
  have a5 := nval_le_nat_div_up u5 5 4 (by norm_num) rfl
  have a6 := nval_le_nat_div_up u6 6 5 (by norm_num) rfl
  push_cast at a2 a3 a4 a5 a6
  have hnl := neg_log1m_le hu0 hu1
  simp only [nval_add]
  linarith

/-! ### Part 4: Exact constants, `logRatio`, `shift`, and `Window.avg` integral splitting -/

private def NMAX : ℕ := 256
private def MMAX : ℕ := 1792
private def STEP_Z : ℕ := 4194304      -- 2^22 = S / 256
private def HALF_Z : ℕ := 2097152      -- 2^21 = S / 512

private def S_LO_5 : ℕ := 8669142378
private def S_HI_5 : ℕ := 8670355708
private def MS_LO : ℕ := 131020095
private def MS_HI : ℕ := 131045120
private def S_LO_SQ50_DN : ℤ := 34996322162
private def S_HI_SQ50_UP : ℤ := 35006118980

private def B_LO : ℤ := 47861923693
private def B_HI : ℤ := 47897861833
private def C_MIN : ℤ := 2791728742
private def E_UP : ℕ := 44023415
private def E2_UP : ℕ := 1804961
private def F2_PHI0_UP : ℕ := 335836
private def G_UP : ℕ := 24696062
private def F_UP : ℕ := 30064772
private def EG2_UP : ℕ := 38654706
private def EPS_UP : ℤ := 1073742
private def TINY_UP : ℕ := 22
private def INC_HI_BASE : ℤ := 1047994423
private def INC_LO_BASE : ℤ := 998657106
private def Q7_UP : ℕ := 1
private def PHI7_UP : ℕ := 1

private theorem gridZ_eq (k : ℕ) : nval (k * STEP_Z) = (k : ℝ) / 256 := by
  unfold nval STEP_Z; push_cast; ring

private theorem gridMid_eq (k k2 : ℕ) :
    nval ((k + k2) * HALF_Z) = ((k : ℝ) / 256 + (k2 : ℝ) / 256) / 2 := by
  unfold nval HALF_Z; push_cast; ring

private theorem gridHalf_eq (id : ℕ) : nval (id * HALF_Z) = (id : ℝ) / 512 := by
  unfold nval HALF_Z; push_cast; ring

private theorem Q7_le_Q7_UP : Q 7 ≤ nval Q7_UP := by
  have h := Q_seven
  have : (1e-11 : ℝ) ≤ nval Q7_UP := by unfold nval Q7_UP; norm_num
  linarith

private theorem phi7_le_PHI7_UP : phi 7 ≤ nval PHI7_UP := by
  rw [phi_exp 7]
  have h0 := phi_zero_lt
  have he : exp (-(7^2 / 2 : ℝ)) ≤ 1e-10 := by
    rw [show -(7^2 / 2 : ℝ) = -(24.5 : ℝ) by norm_num, exp_neg]
    rw [inv_le_comm₀ (exp_pos _) (by norm_num)]
    have : (1e10 : ℝ) ≤ exp (24.5 : ℝ) := by exp_bound
    linarith
  have h1 : (0.398942281 : ℝ) * 1e-10 ≤ nval PHI7_UP := by unfold nval PHI7_UP; norm_num
  nlinarith [exp_pos (-(7^2 / 2 : ℝ))]

private def DEN_SQ50 : ℕ := 13107200  -- 50 * 512 * 512
private def DEN_SHIFT : ℤ := 65536000000  -- 25 * 512 * 512 * 10000

private theorem const_bounds :
    nval MS_LO ≤ M_lo (40.37449 / 5) ∧
    M_hi (40.36884 / 5) ≤ nval MS_HI ∧
    sval S_LO_SQ50_DN ≤ (40.36884 : ℝ)^2 / 50 ∧
    (40.37449 : ℝ)^2 / 50 ≤ sval S_HI_SQ50_UP ∧
    sval B_LO ≤ (44.57489 : ℝ) ∧
    (44.60836 : ℝ) ≤ sval B_HI ∧
    sval C_MIN ≤ (2.6 : ℝ) ∧
    (0.041 : ℝ) ≤ nval E_UP ∧
    (0.041 : ℝ)^2 ≤ nval E2_UP ∧
    (0.028 : ℝ)^2 * phi 0 ≤ nval F2_PHI0_UP ∧
    (0.023 : ℝ) ≤ nval G_UP ∧
    (0.028 : ℝ) ≤ nval F_UP ∧
    (2 * (0.041 - 0.023) : ℝ) ≤ nval EG2_UP ∧
    (0.001 : ℝ) ≤ sval EPS_UP ∧
    (2e-8 : ℝ) ≤ nval TINY_UP ∧
    (0.9760208633 : ℝ) ≤ sval INC_HI_BASE ∧
    sval INC_LO_BASE ≤ (0.9300719080 : ℝ) := by
  have hp0 := phi_zero_lt
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold nval M_lo MS_LO; norm_num
  · unfold nval M_hi MS_HI; norm_num
  · unfold sval S_LO_SQ50_DN; norm_num
  · unfold sval S_HI_SQ50_UP; norm_num
  · unfold sval B_LO; norm_num
  · unfold sval B_HI; norm_num
  · unfold sval C_MIN; norm_num
  · unfold nval E_UP; norm_num
  · unfold nval E2_UP; norm_num
  · have h1 : (0.028 : ℝ)^2 * 0.398942281 ≤ nval F2_PHI0_UP := by unfold nval F2_PHI0_UP; norm_num
    nlinarith
  · unfold nval G_UP; norm_num
  · unfold nval F_UP; norm_num
  · unfold nval EG2_UP; norm_num
  · unfold sval EPS_UP; norm_num
  · unfold nval TINY_UP; norm_num
  · unfold sval INC_HI_BASE; norm_num
  · unfold sval INC_LO_BASE; norm_num

private theorem avg_split {f_neg f_pos : ℝ → ℝ}
    (hneg : Continuous f_neg) (hpos : Continuous f_pos) :
    avg (fun z => if z < 0 then f_neg z else f_pos z) =
      (∫ z in (-7:ℝ)..0, phi z * f_neg z) + (∫ z in (0:ℝ)..7, phi z * f_pos z) := by
  let f := fun z : ℝ => if z < 0 then f_neg z else f_pos z
  have hf_eq : trunc f = (Icc (-7:ℝ) 7).indicator f := by
    ext z; simp [trunc, indicator, f]
  have h1 : avg f = ∫ z in Icc (-7:ℝ) 7, phi z * f z := by
    unfold avg
    rw [hf_eq, integral_gaussianReal_eq_integral_smul one_ne_zero]
    rw [show (fun z => gaussianPDFReal 0 1 z • (Icc (-7:ℝ) 7).indicator f z) =
        (Icc (-7:ℝ) 7).indicator (fun z => phi z * f z) by
      ext z; simp only [indicator, smul_eq_mul]; split_ifs <;> simp [phi]]
    exact MeasureTheory.integral_indicator measurableSet_Icc
  have h2 : ∫ z in Icc (-7:ℝ) 7, phi z * f z = ∫ z in (-7:ℝ)..7, phi z * f z := by
    rw [intervalIntegral.integral_of_le (by norm_num), integral_Icc_eq_integral_Ioc]
  have hcongr1 : ∫ z in (-7:ℝ)..0, phi z * f z = ∫ z in (-7:ℝ)..0, phi z * f_neg z := by
    rw [intervalIntegral.integral_of_le (by norm_num), intervalIntegral.integral_of_le (by norm_num),
        MeasureTheory.integral_Ioc_eq_integral_Ioo, MeasureTheory.integral_Ioc_eq_integral_Ioo]
    exact setIntegral_congr_fun measurableSet_Ioo fun z hz => by simp [f, hz.2]
  have hcongr2 : ∫ z in (0:ℝ)..7, phi z * f z = ∫ z in (0:ℝ)..7, phi z * f_pos z := by
    rw [intervalIntegral.integral_of_le (by norm_num), intervalIntegral.integral_of_le (by norm_num)]
    exact setIntegral_congr_fun measurableSet_Ioc fun z hz => by
      simp [f, not_lt.mpr hz.1.le]
  have hif1 : IntervalIntegrable (fun z => phi z * f z) volume (-7) 0 := by
    rw [intervalIntegrable_iff_integrableOn_Ioo_of_le (by norm_num)]
    exact ((phi_continuous.mul hneg).integrableOn_Icc.mono_set Ioo_subset_Icc_self).congr_fun
      (fun z hz => by simp [f, hz.2]) measurableSet_Ioo
  have hif2 : IntervalIntegrable (fun z => phi z * f z) volume 0 7 := by
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le (by norm_num)]
    exact ((phi_continuous.mul hpos).integrableOn_Ioc).congr_fun
      (fun z hz => by simp [f, not_lt.mpr hz.1.le]) measurableSet_Ioc
  rw [h1, h2, ← intervalIntegral.integral_add_adjacent_intervals hif1 hif2, hcongr1, hcongr2]

private theorem integral_phi_neg7_0 : ∫ z in (-7:ℝ)..0, phi z = 1/2 - Q 7 := by
  have heq : ∫ z in (-7:ℝ)..0, phi z = ∫ z in (0:ℝ)..7, phi z := by
    have h := intervalIntegral.integral_comp_neg (f := phi) (a := (-7:ℝ)) (b := 0)
    simp only [neg_zero, neg_neg] at h
    rw [← h]
    exact intervalIntegral.integral_congr fun z _ => (phi_neg z).symm
  rw [heq, integral_phi (by norm_num), Q_zero]

private theorem integral_phi_0_7 : ∫ z in (0:ℝ)..7, phi z = 1/2 - Q 7 := by
  rw [integral_phi (by norm_num), Q_zero]

private theorem integral_phi_neg7_7 : ∫ z in (-7:ℝ)..7, phi z ≤ 1 := by
  rw [← intervalIntegral.integral_add_adjacent_intervals (phi_continuous.intervalIntegrable (-7) 0)
      (phi_continuous.intervalIntegrable 0 7), integral_phi_neg7_0, integral_phi_0_7]
  linarith [Q_nonneg_local 7]

private theorem integral_z_phi_neg7_0 : ∫ z in (-7:ℝ)..0, z * phi z = phi 7 - phi 0 := by
  rw [integral_z_phi, phi_neg 7]

/-! ### Part 5: `logRatio`, `shift`, and bin-sum checkers with exact soundness proofs -/

private def shiftDn (it : ℕ) : ℤ :=
  let num : ℤ := (100 * (it : ℤ) - 2531840) * (100 * (it : ℤ) - 2061824)
  (num * Si) / DEN_SHIFT

private def shiftUp (it : ℕ) : ℤ :=
  let num : ℤ := (100 * (it : ℤ) - 2531840) * (100 * (it : ℤ) - 2061824)
  Int.neg ((-(num * Si)) / DEN_SHIFT)

private theorem shift_eq_num (it : ℕ) :
    shift ((it : ℝ) / 512) =
      (((100 * (it : ℤ) - 2531840) * (100 * (it : ℤ) - 2061824) : ℤ) : ℝ) / (DEN_SHIFT : ℝ) := by
  unfold shift DEN_SHIFT; push_cast; ring

private theorem shiftDn_le (it : ℕ) : sval (shiftDn it) ≤ shift ((it : ℝ) / 512) := by
  rw [shift_eq_num]
  unfold sval shiftDn
  set num : ℤ := (100 * (it : ℤ) - 2531840) * (100 * (it : ℤ) - 2061824)
  have hd : (0 : ℤ) < DEN_SHIFT := by norm_num [DEN_SHIFT]
  have hdR : (DEN_SHIFT : ℝ) ≠ 0 := by norm_num [DEN_SHIFT]
  have h := int_ediv_le_real (num * Si) hd
  rw [Int.cast_mul, Si_real] at h
  calc ((num * Si / DEN_SHIFT : ℤ) : ℝ) / 2^30
      ≤ ((num : ℝ) * 2^30) / (DEN_SHIFT : ℝ) / 2^30 :=
        div_le_div_of_nonneg_right h two30_pos.le
    _ = (num : ℝ) / (DEN_SHIFT : ℝ) := by field_simp [hdR]

private theorem le_shiftUp (it : ℕ) : shift ((it : ℝ) / 512) ≤ sval (shiftUp it) := by
  rw [shift_eq_num]
  unfold sval shiftUp
  set num : ℤ := (100 * (it : ℤ) - 2531840) * (100 * (it : ℤ) - 2061824)
  have hd : (0 : ℤ) < DEN_SHIFT := by norm_num [DEN_SHIFT]
  have hdR : (DEN_SHIFT : ℝ) ≠ 0 := by norm_num [DEN_SHIFT]
  have h := real_le_int_ediv_up (num * Si) hd
  rw [Int.cast_mul, Si_real] at h
  calc (num : ℝ) / (DEN_SHIFT : ℝ)
      = ((num : ℝ) * 2^30) / (DEN_SHIFT : ℝ) / 2^30 := by field_simp [hdR]
    _ ≤ ((-(-(num * Si) / DEN_SHIFT) : ℤ) : ℝ) / 2^30 :=
        div_le_div_of_nonneg_right h two30_pos.le

private theorem shift_mono {t1 t2 : ℝ} (h1 : 47.54 ≤ t1) (h12 : t1 ≤ t2) :
    shift t1 ≤ shift t2 := by
  unfold shift
  nlinarith

private theorem logRatio_box_bounds {s t : ℝ} {it0 it1 : ℕ}
    (hs : s ∈ Icc (40.36884 : ℝ) 40.37449)
    (ht0 : (it0 : ℝ) / 512 ≤ t) (ht1 : t ≤ (it1 : ℝ) / 512)
    (hit0 : 24345 ≤ it0)
    (hmh : 0 < mHiUp ((it0 * S) / 2560))
    (hml : 0 < mLoDn ((it1 * S + 2559) / 2560))
    (ha_lo : 0 ≤ (((it0 * it0 * S) / DEN_SQ50 : ℕ) : ℤ) - S_HI_SQ50_UP)
    (hr_lo : S ≤ ndivDn MS_LO (mHiUp ((it0 * S) / 2560)) -
      expNegUp ((((it0 * it0 * S) / DEN_SQ50 : ℕ) : ℤ) - S_HI_SQ50_UP).toNat)
    (hr_hi : S ≤ ndivUp MS_HI (mLoDn ((it1 * S + 2559) / 2560))) :
    let aLo : ℤ := (((it0 * it0 * S) / DEN_SQ50 : ℕ) : ℤ) - S_HI_SQ50_UP
    let aHi : ℤ := (((it1 * it1 * S + DEN_SQ50 - 1) / DEN_SQ50 : ℕ) : ℤ) - S_LO_SQ50_DN
    let rLo : ℕ := ndivDn MS_LO (mHiUp ((it0 * S) / 2560)) - expNegUp aLo.toNat
    let rHi : ℕ := ndivUp MS_HI (mLoDn ((it1 * S + 2559) / 2560))
    sval (aLo + log1pDn (rLo - S)) ≤ logRatio s t ∧
    logRatio s t ≤ sval (aHi + log1pUp (rHi - S)) := by
  intro aLo aHi rLo rHi
  have ht0_ge : (47.54 : ℝ) ≤ (it0 : ℝ) / 512 := by
    have : (24345 : ℝ) ≤ (it0 : ℝ) := by exact_mod_cast hit0
    linarith
  have ht_ge : (47.54 : ℝ) ≤ t := ht0_ge.trans ht0
  have hx : 5 ≤ s / 5 := by linarith [hs.1]
  have hy : 5 ≤ t / 5 := by linarith
  have hx0 : 0 < s / 5 := by linarith
  have hy0 : 0 < t / 5 := by linarith
  have hst : s < t := by linarith [hs.2, ht_ge]
  have hQ_s := mills_bounds hx0
  have hQ_t := mills_bounds hy0
  have hQt_pos : 0 < Q (t / 5) := by
    have := M_lo_pos hy; have := phi_pos (t / 5); nlinarith [hQ_t.1]
  have hphi_ratio : phi (s / 5) / phi (t / 5) = exp ((t^2 - s^2) / 50) := by
    rw [phi_exp (s / 5), phi_exp (t / 5)]
    have hp0 := (phi_pos 0).ne'
    rw [mul_div_mul_left _ _ hp0, ← exp_sub]
    congr 1; ring
  have hM_s_lo : nval MS_LO ≤ M_lo (s / 5) :=
    const_bounds.1.trans (M_lo_anti hx (by linarith [hs.2]))
  have hM_s_hi : M_hi (s / 5) ≤ nval MS_HI :=
    (M_hi_anti (by norm_num) (by linarith [hs.1])).trans const_bounds.2.1
  set y0 := (it0 * S) / 2560
  set y1 := (it1 * S + 2559) / 2560
  have hit01 : it0 ≤ it1 := by
    have : (it0 : ℝ) ≤ (it1 : ℝ) := by linarith
    exact_mod_cast this
  have hS_pos : 0 < S := by norm_num [S]
  have h5S_le : 5 * 2560 ≤ it0 := by omega
  have hy0_ge5_nat : 5 * S ≤ y0 := by
    unfold y0
    rw [Nat.le_div_iff_mul_le (by norm_num : 0 < 2560)]
    calc 5 * S * 2560 = (5 * 2560) * S := by ring
      _ ≤ it0 * S := Nat.mul_le_mul_right S h5S_le
  have hy0_pos : 0 < y0 := lt_of_lt_of_le (by positivity) hy0_ge5_nat
  have hy1_pos : 0 < y1 := by
    unfold y1
    have h1 : 5 * S * 2560 ≤ it1 * S + 2559 := by
      have : it0 * S ≤ it1 * S := Nat.mul_le_mul_right S hit01
      have : 5 * S * 2560 ≤ it0 * S := by
        calc 5 * S * 2560 = (5 * 2560) * S := by ring
          _ ≤ it0 * S := Nat.mul_le_mul_right S h5S_le
      omega
    have : 5 * S ≤ (it1 * S + 2559) / 2560 := (Nat.le_div_iff_mul_le (by norm_num)).mpr h1
    exact lt_of_lt_of_le (by positivity) this
  have hy0_le : nval y0 ≤ t / 5 := by
    have h1 := nat_div_le_real (it0 * S) 2560 (by norm_num)
    have h2 : nval y0 ≤ (it0 : ℝ) / 2560 := by
      unfold nval y0
      calc (((it0 * S) / 2560 : ℕ) : ℝ) / 2^30
          ≤ ((it0 * S : ℕ) : ℝ) / 2560 / 2^30 := div_le_div_of_nonneg_right h1 two30_pos.le
        _ = (it0 : ℝ) / 2560 := by rw [Nat.cast_mul, S_real]; field_simp
    linarith
  have hy0_ge5 : 5 ≤ nval y0 := by
    have h2 : (5 * S : ℝ) ≤ (y0 : ℝ) := by exact_mod_cast hy0_ge5_nat
    unfold nval; rw [le_div_iff₀ two30_pos]; rw [S_real] at h2; linarith
  have hy1_ge : t / 5 ≤ nval y1 := by
    have h1 := real_le_nat_div_up (it1 * S) 2560 (by norm_num)
    have h2 : (it1 : ℝ) / 2560 ≤ nval y1 := by
      unfold nval y1
      have heq : it1 * S + 2560 - 1 = it1 * S + 2559 := by omega
      rw [heq] at h1
      calc (it1 : ℝ) / 2560 = ((it1 * S : ℕ) : ℝ) / 2560 / 2^30 := by
              rw [Nat.cast_mul, S_real]; field_simp
        _ ≤ (((it1 * S + 2559) / 2560 : ℕ) : ℝ) / 2^30 :=
              div_le_div_of_nonneg_right h1 two30_pos.le
    linarith
  have hM_t_hi : M_hi (t / 5) ≤ nval (mHiUp y0) :=
    (M_hi_anti hy0_ge5 hy0_le).trans (le_mHiUp hy0_pos)
  have hM_t_lo : nval (mLoDn y1) ≤ M_lo (t / 5) :=
    (mLoDn_le_of_pos hy1_pos hml).trans (M_lo_anti hy hy1_ge)
  have hden_pos : 0 < DEN_SQ50 := by norm_num [DEN_SQ50]
  have hden_real : (DEN_SQ50 : ℝ) = 50 * 512^2 := by norm_num [DEN_SQ50]
  have hA_lo : sval aLo ≤ (t^2 - s^2) / 50 := by
    have h1 := nat_div_le_real (it0 * it0 * S) DEN_SQ50 hden_pos
    have h2 : nval ((it0 * it0 * S) / DEN_SQ50) ≤ ((it0 : ℝ) / 512)^2 / 50 := by
      unfold nval
      calc (((it0 * it0 * S) / DEN_SQ50 : ℕ) : ℝ) / 2^30
          ≤ ((it0 * it0 * S : ℕ) : ℝ) / (DEN_SQ50 : ℝ) / 2^30 :=
            div_le_div_of_nonneg_right h1 two30_pos.le
        _ = ((it0 : ℝ) / 512)^2 / 50 := by
            rw [Nat.cast_mul, Nat.cast_mul, S_real, hden_real]; field_simp
    have htsq : ((it0 : ℝ) / 512)^2 ≤ t^2 := by nlinarith only [ht0_ge, ht0]
    have hssq : s^2 ≤ (40.37449 : ℝ)^2 := by nlinarith only [hs.1, hs.2]
    have hs4 := const_bounds.2.2.2.1
    rw [show sval aLo = nval ((it0 * it0 * S) / DEN_SQ50) - sval S_HI_SQ50_UP by
      rw [sval_sub, nval_eq_sval]]
    linarith only [h2, htsq, hssq, hs4]
  have hA_hi : (t^2 - s^2) / 50 ≤ sval aHi := by
    have h1 := real_le_nat_div_up (it1 * it1 * S) DEN_SQ50 hden_pos
    have h2 : ((it1 : ℝ) / 512)^2 / 50 ≤
        nval ((it1 * it1 * S + DEN_SQ50 - 1) / DEN_SQ50) := by
      unfold nval
      calc ((it1 : ℝ) / 512)^2 / 50
          = ((it1 * it1 * S : ℕ) : ℝ) / (DEN_SQ50 : ℝ) / 2^30 := by
            rw [Nat.cast_mul, Nat.cast_mul, S_real, hden_real]; field_simp
        _ ≤ (((it1 * it1 * S + DEN_SQ50 - 1) / DEN_SQ50 : ℕ) : ℝ) / 2^30 :=
            div_le_div_of_nonneg_right h1 two30_pos.le
    have htsq : t^2 ≤ ((it1 : ℝ) / 512)^2 := by nlinarith only [ht0_ge, ht0, ht1]
    have hssq : (40.36884 : ℝ)^2 ≤ s^2 := by nlinarith only [hs.1, hs.2]
    have hs3 := const_bounds.2.2.1
    rw [show sval aHi = nval ((it1 * it1 * S + DEN_SQ50 - 1) / DEN_SQ50) - sval S_LO_SQ50_DN by
      rw [sval_sub, nval_eq_sval]]
    linarith only [h2, htsq, hssq, hs3]
  have hratio_lo : exp ((t^2 - s^2) / 50) * (M_lo (s / 5) / M_hi (t / 5)) ≤
      survival s / survival t := by
    rw [survival_eq, survival_eq]
    have hMhi_pos : 0 < M_hi (t / 5) := by
      have hqt := hQ_t.2; have hp := phi_pos (t / 5); nlinarith only [hqt, hp, hQt_pos]
    rw [← hphi_ratio, ← mul_div_mul_comm]
    exact div_le_div₀ (Q_nonneg_local (s / 5)) hQ_s.1 hQt_pos hQ_t.2
  have hratio_hi : survival s / survival t ≤
      exp ((t^2 - s^2) / 50) * (M_hi (s / 5) / M_lo (t / 5)) := by
    rw [survival_eq, survival_eq]
    have hMlo_pos : 0 < M_lo (t / 5) := M_lo_pos hy
    have hMhi_s_nn : 0 ≤ M_hi (s / 5) := by
      have hqs1 := hQ_s.1; have hqs2 := hQ_s.2; have hp := phi_pos (s / 5); have hm := M_lo_pos hx
      nlinarith only [hqs1, hqs2, hp, hm]
    rw [← hphi_ratio, ← mul_div_mul_comm]
    exact div_le_div₀ (mul_nonneg (phi_pos _).le hMhi_s_nn)
      hQ_s.2 (mul_pos (phi_pos _) hMlo_pos) hQ_t.1
  constructor
  · have hr_div : nval (ndivDn MS_LO (mHiUp y0)) ≤ M_lo (s / 5) / M_hi (t / 5) := by
      have hd := ndivDn_le MS_LO hmh
      have hMhi_pos : 0 < M_hi (t / 5) := by
        have hqt := hQ_t.2; have hp := phi_pos (t / 5); nlinarith only [hqt, hp, hQt_pos]
      exact hd.trans (div_le_div₀ (M_lo_pos hx).le hM_s_lo hMhi_pos hM_t_hi)
    have hexp_aLo : exp (-((t^2 - s^2) / 50)) ≤ nval (expNegUp aLo.toNat) := by
      have haEq : nval aLo.toNat = sval aLo := by
        unfold nval sval; congr 1; exact_mod_cast Int.toNat_of_nonneg ha_lo
      exact (exp_le_exp.mpr (show -((t^2 - s^2) / 50) ≤ -nval aLo.toNat by
        linarith only [hA_lo, haEq])).trans (le_expNegUp aLo.toNat)
    have hrLo_le : nval rLo ≤ M_lo (s / 5) / M_hi (t / 5) - exp (-((t^2 - s^2) / 50)) := by
      have hge : expNegUp aLo.toNat ≤ ndivDn MS_LO (mHiUp y0) :=
        Nat.le_of_lt (Nat.sub_pos_iff_lt.mp (lt_of_lt_of_le hS_pos hr_lo))
      have hsub : nval rLo = nval (ndivDn MS_LO (mHiUp y0)) - nval (expNegUp aLo.toNat) := by
        unfold nval rLo; rw [Nat.cast_sub hge, sub_div]
      rw [hsub]; linarith only [hr_div, hexp_aLo]
    have h1u : 1 + nval (rLo - S) = nval rLo := by
      rw [← nval_S, ← nval_add, Nat.add_sub_cancel' hr_lo]
    have hprod : exp (sval aLo) * (1 + nval (rLo - S)) ≤ survival s / survival t - 1 := by
      rw [h1u]
      have hpos : 0 ≤ nval rLo := nval_nonneg rLo
      have h1 : exp (sval aLo) * nval rLo ≤
          exp ((t^2 - s^2) / 50) * (M_lo (s / 5) / M_hi (t / 5) - exp (-((t^2 - s^2) / 50))) :=
        mul_le_mul (exp_le_exp.mpr hA_lo) hrLo_le hpos (exp_pos _).le
      have h2 : exp ((t^2 - s^2) / 50) * (M_lo (s / 5) / M_hi (t / 5) - exp (-((t^2 - s^2) / 50))) =
          exp ((t^2 - s^2) / 50) * (M_lo (s / 5) / M_hi (t / 5)) - 1 := by
        rw [mul_sub, ← exp_add, add_neg_cancel, exp_zero]
      linarith only [hratio_lo, h1, h2]
    have h1u_pos : 0 < 1 + nval (rLo - S) := by linarith only [nval_nonneg (rLo - S)]
    have hlog := Real.log_le_log (mul_pos (exp_pos _) h1u_pos) hprod
    rw [Real.log_mul (exp_pos _).ne' h1u_pos.ne', Real.log_exp] at hlog
    rw [sval_add]
    unfold logRatio
    linarith only [hlog, log1pDn_le (rLo - S)]
  · have hr_div : M_hi (s / 5) / M_lo (t / 5) ≤ nval (ndivUp MS_HI (mLoDn y1)) := by
      have hd := le_ndivUp MS_HI hml
      have hmlR : 0 < nval (mLoDn y1) := div_pos (Nat.cast_pos.mpr hml) two30_pos
      have hMhi_nn : 0 ≤ M_hi (s / 5) := by
        have hqs := hQ_s.2; have hp := phi_pos (s / 5); have hq0 := Q_nonneg_local (s / 5)
        nlinarith only [hqs, hp, hq0]
      exact (div_le_div₀ (nval_nonneg MS_HI) hM_s_hi hmlR hM_t_lo).trans hd
    have h1u : 1 + nval (rHi - S) = nval rHi := by
      rw [← nval_S, ← nval_add, Nat.add_sub_cancel' hr_hi]
    have hprod : survival s / survival t - 1 ≤ exp (sval aHi) * (1 + nval (rHi - S)) := by
      rw [h1u]
      have hMhi_nn : 0 ≤ M_hi (s / 5) := by
        have hqs := hQ_s.2; have hp := phi_pos (s / 5); have hq0 := Q_nonneg_local (s / 5)
        nlinarith only [hqs, hp, hq0]
      have h1 : exp ((t^2 - s^2) / 50) * (M_hi (s / 5) / M_lo (t / 5)) ≤
          exp (sval aHi) * nval rHi :=
        mul_le_mul (exp_le_exp.mpr hA_hi) hr_div
          (div_nonneg hMhi_nn (M_lo_pos hy).le) (exp_pos _).le
      linarith only [hratio_hi, h1]
    have h1u_pos : 0 < 1 + nval (rHi - S) := by linarith only [nval_nonneg (rHi - S)]
    have hlog := Real.log_le_log (logRatio_pos hst) hprod
    rw [Real.log_mul (exp_pos _).ne' h1u_pos.ne', Real.log_exp] at hlog
    rw [sval_add]
    unfold logRatio
    linarith only [hlog, le_log1pUp (rHi - S)]

/-! Pointwise logistic envelope bounds on a box `(d0, d1, c0, c1)`. -/

private def argLFn (d0 d1 : ℕ) (c1 : ℤ) (k : ℕ) : ℤ :=
  bindZ (((STEP_Z * k : ℕ) : ℤ) - c1) fun diff =>
  min (imulDn (d0 : ℤ) diff) (imulDn (d1 : ℤ) diff)

private def argUFn (d0 d1 betaHi : ℕ) (c0 : ℤ) (k : ℕ) : ℤ :=
  bindZ (((STEP_Z * k : ℕ) : ℤ) - c0) fun diff =>
  max (imulUp (d0 : ℤ) diff) (imulUp (d1 : ℤ) diff) + (betaHi : ℤ)

private theorem gridZ_eq' (k : ℕ) : nval (STEP_Z * k) = (k : ℝ) / 256 := by
  rw [Nat.mul_comm]; exact gridZ_eq k

private theorem gridMid_eq' (k1 k2 : ℕ) :
    nval (HALF_Z * (k1 + k2)) = ((k1 : ℝ) / 256 + (k2 : ℝ) / 256) / 2 := by
  rw [Nat.mul_comm]; exact gridMid_eq k1 k2

private theorem outLow_box_ge {d c : ℝ} {d0 d1 : ℕ} {c1 : ℤ} (k : ℕ)
    (hd : d ∈ Icc (nval d0) (nval d1)) (hc1 : c ≤ sval c1) :
    nval (logisticDn (argLFn d0 d1 c1 k)) ≤ outLow d c ((k : ℝ) / 256) := by
  unfold argLFn outLow; rw [bindZ_eq]
  set a : ℤ := ((STEP_Z * k : ℕ) : ℤ)
  set argL : ℤ := min (imulDn (d0 : ℤ) (a - c1)) (imulDn (d1 : ℤ) (a - c1))
  refine (logisticDn_le argL).trans (logistic_mono ?_)
  have ha : sval a = (k : ℝ) / 256 := by rw [← nval_eq_sval, gridZ_eq']
  have hd0 : 0 ≤ d := (nval_nonneg d0).trans hd.1
  have h1 : d * ((k : ℝ) / 256 - sval c1) ≤ d * ((k : ℝ) / 256 - c) :=
    mul_le_mul_of_nonneg_left (by linarith) hd0
  rcases le_total 0 ((k : ℝ) / 256 - sval c1) with hpos | hneg
  · have h2 : sval (imulDn (d0 : ℤ) (a - c1)) ≤ nval d0 * ((k : ℝ) / 256 - sval c1) := by
      have := imulDn_le (d0 : ℤ) (a - c1)
      rwa [← nval_eq_sval, sval_sub, ha] at this
    have h3 : sval argL ≤ sval (imulDn (d0 : ℤ) (a - c1)) := sval_le (min_le_left _ _)
    have h4 : nval d0 * ((k : ℝ) / 256 - sval c1) ≤ d * ((k : ℝ) / 256 - sval c1) :=
      mul_le_mul_of_nonneg_right hd.1 hpos
    linarith
  · have h2 : sval (imulDn (d1 : ℤ) (a - c1)) ≤ nval d1 * ((k : ℝ) / 256 - sval c1) := by
      have := imulDn_le (d1 : ℤ) (a - c1)
      rwa [← nval_eq_sval, sval_sub, ha] at this
    have h3 : sval argL ≤ sval (imulDn (d1 : ℤ) (a - c1)) := sval_le (min_le_right _ _)
    have h4 : nval d1 * ((k : ℝ) / 256 - sval c1) ≤ d * ((k : ℝ) / 256 - sval c1) :=
      mul_le_mul_of_nonpos_right hd.2 hneg
    linarith

private theorem outHigh_box_le {d c : ℝ} {d0 d1 betaHi : ℕ} {c0 : ℤ} (k : ℕ)
    (hd : d ∈ Icc (nval d0) (nval d1)) (hc0 : sval c0 ≤ c)
    (hb : SeventhTest.Window.bias 0.027 0.023 d ≤ nval betaHi) :
    outHigh d c ((k : ℝ) / 256) ≤ nval (logisticUp (argUFn d0 d1 betaHi c0 k)) := by
  unfold argUFn outHigh; rw [bindZ_eq]
  set b : ℤ := ((STEP_Z * k : ℕ) : ℤ)
  set argU : ℤ := max (imulUp (d0 : ℤ) (b - c0)) (imulUp (d1 : ℤ) (b - c0)) + (betaHi : ℤ)
  refine (logistic_mono ?_).trans (le_logisticUp argU)
  have hbe : sval b = (k : ℝ) / 256 := by rw [← nval_eq_sval, gridZ_eq']
  have hd0 : 0 ≤ d := (nval_nonneg d0).trans hd.1
  have h1 : d * ((k : ℝ) / 256 - c) ≤ d * ((k : ℝ) / 256 - sval c0) :=
    mul_le_mul_of_nonneg_left (by linarith) hd0
  rw [sval_add, ← nval_eq_sval]
  rcases le_total 0 ((k : ℝ) / 256 - sval c0) with hpos | hneg
  · have h2 : nval d1 * ((k : ℝ) / 256 - sval c0) ≤ sval (imulUp (d1 : ℤ) (b - c0)) := by
      have := le_imulUp (d1 : ℤ) (b - c0)
      rwa [← nval_eq_sval, sval_sub, hbe] at this
    have h3 : sval (imulUp (d1 : ℤ) (b - c0)) ≤
        sval (max (imulUp (d0 : ℤ) (b - c0)) (imulUp (d1 : ℤ) (b - c0))) :=
      sval_le (le_max_right _ _)
    have h4 : d * ((k : ℝ) / 256 - sval c0) ≤ nval d1 * ((k : ℝ) / 256 - sval c0) :=
      mul_le_mul_of_nonneg_right hd.2 hpos
    linarith
  · have h2 : nval d0 * ((k : ℝ) / 256 - sval c0) ≤ sval (imulUp (d0 : ℤ) (b - c0)) := by
      have := le_imulUp (d0 : ℤ) (b - c0)
      rwa [← nval_eq_sval, sval_sub, hbe] at this
    have h3 : sval (imulUp (d0 : ℤ) (b - c0)) ≤
        sval (max (imulUp (d0 : ℤ) (b - c0)) (imulUp (d1 : ℤ) (b - c0))) :=
      sval_le (le_max_left _ _)
    have h4 : d * ((k : ℝ) / 256 - sval c0) ≤ nval d0 * ((k : ℝ) / 256 - sval c0) :=
      mul_le_mul_of_nonpos_right hd.1 hneg
    linarith

private theorem outLow_mono {d c : ℝ} (hd : 0 ≤ d) : Monotone (outLow d c) := fun _ _ hxy =>
  logistic_mono (mul_le_mul_of_nonneg_left (by linarith) hd)

private theorem outHigh_mono {d c : ℝ} (hd : 0 ≤ d) : Monotone (outHigh d c) := fun _ _ hxy =>
  logistic_mono (by linarith [mul_le_mul_of_nonneg_left (show _ ≤ _ from sub_le_sub_right hxy c) hd])

private theorem outLow_cont (d c : ℝ) : Continuous (outLow d c) :=
  logistic_cont.comp (by fun_prop)

private theorem outHigh_cont (d c : ℝ) : Continuous (outHigh d c) :=
  logistic_cont.comp (by fun_prop)

private theorem outLow_pos (d c z : ℝ) : 0 < outLow d c z := logistic_pos _
private theorem outHigh_pos (d c z : ℝ) : 0 < outHigh d c z := logistic_pos _
private theorem outHigh_le_one (d c z : ℝ) : outHigh d c z ≤ 1 := by
  unfold outHigh logistic
  rw [div_le_one (by positivity)]
  linarith [exp_pos (-(d * (z - c) + SeventhTest.Window.bias 0.027 0.023 d))]

/-! ### Part 6: Four tag-specialized bin-sum loops and their soundness -/

private def step1 (d0 d1 betaHi : ℕ) (c0 c1 : ℤ) (step : ℕ)
    (st : ℕ × ℕ × ℕ × ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ × ℕ × ℕ × ℕ :=
  let (k, pDn, pUp, iLz2, iU1, iUz1) := st
  bindN (min MMAX (k + step)) fun k2 =>
  bindN (phiDn (STEP_Z * k2)) fun pDn2 =>
  bindN (phiUp (STEP_Z * k2)) fun pUp2 =>
  bindN (nmulUp ((pUp + pUp2 + 1) / 2) (STEP_Z * (k2 - k))) fun w0u =>
  bindN (pDn - pUp2) fun w1d =>
  bindN (pUp - pDn2) fun w1u =>
  bindN (logisticDn (argLFn d0 d1 c1 k)) fun L =>
  bindN (nmulDn L L) fun L2 =>
  bindN (logisticUp (argUFn d0 d1 betaHi c0 k2)) fun U =>
  bindN (iLz2 + nmulDn w1d L2) fun iLz2' =>
  bindN (iU1 + nmulUp w0u U) fun iU1' =>
  bindN (iUz1 + nmulUp w1u U) fun iUz1' =>
  (k2, pDn2, pUp2, iLz2', iU1', iUz1')

private def loop1 (d0 d1 betaHi : ℕ) (c0 c1 : ℤ) (step n k pDn pUp iLz2 iU1 iUz1 : ℕ) :
    ℕ × ℕ × ℕ × ℕ × ℕ × ℕ :=
  Nat.iterate (step1 d0 d1 betaHi c0 c1 step) n (k, pDn, pUp, iLz2, iU1, iUz1)

private def step2 (d0 d1 betaHi : ℕ) (c0 c1 : ℤ) (step : ℕ)
    (st : ℕ × ℕ × ℕ × ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ × ℕ × ℕ × ℕ :=
  let (k, _pDn, pUp, iL1, iU1, iUz2) := st
  bindN (min MMAX (k + step)) fun k2 =>
  bindN (phiDn (STEP_Z * k2)) fun pDn2 =>
  bindN (phiUp (STEP_Z * k2)) fun pUp2 =>
  bindN (nmulDn (phiDn (HALF_Z * (k + k2))) (STEP_Z * (k2 - k))) fun w0d =>
  bindN (nmulUp ((pUp + pUp2 + 1) / 2) (STEP_Z * (k2 - k))) fun w0u =>
  bindN (pUp - pDn2) fun w1u =>
  bindN (logisticDn (argLFn d0 d1 c1 k)) fun L =>
  bindN (logisticUp (argUFn d0 d1 betaHi c0 k2)) fun U =>
  bindN (nmulUp U U) fun U2 =>
  bindN (iL1 + nmulDn w0d L) fun iL1' =>
  bindN (iU1 + nmulUp w0u U) fun iU1' =>
  bindN (iUz2 + nmulUp w1u U2) fun iUz2' =>
  (k2, pDn2, pUp2, iL1', iU1', iUz2')

private def loop2 (d0 d1 betaHi : ℕ) (c0 c1 : ℤ) (step n k pDn pUp iL1 iU1 iUz2 : ℕ) :
    ℕ × ℕ × ℕ × ℕ × ℕ × ℕ :=
  Nat.iterate (step2 d0 d1 betaHi c0 c1 step) n (k, pDn, pUp, iL1, iU1, iUz2)

private def step3 (d0 d1 betaHi : ℕ) (c0 c1 : ℤ) (step : ℕ)
    (st : ℕ × ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ × ℕ :=
  let (k, pUp, iL2, iU1) := st
  bindN (min MMAX (k + step)) fun k2 =>
  bindN (phiUp (STEP_Z * k2)) fun pUp2 =>
  bindN (nmulDn (phiDn (HALF_Z * (k + k2))) (STEP_Z * (k2 - k))) fun w0d =>
  bindN (nmulUp ((pUp + pUp2 + 1) / 2) (STEP_Z * (k2 - k))) fun w0u =>
  bindN (logisticDn (argLFn d0 d1 c1 k)) fun L =>
  bindN (nmulDn L L) fun L2 =>
  bindN (logisticUp (argUFn d0 d1 betaHi c0 k2)) fun U =>
  bindN (iL2 + nmulDn w0d L2) fun iL2' =>
  bindN (iU1 + nmulUp w0u U) fun iU1' =>
  (k2, pUp2, iL2', iU1')

private def loop3 (d0 d1 betaHi : ℕ) (c0 c1 : ℤ) (step n k pUp iL2 iU1 : ℕ) :
    ℕ × ℕ × ℕ × ℕ :=
  Nat.iterate (step3 d0 d1 betaHi c0 c1 step) n (k, pUp, iL2, iU1)

private def step4 (d0 d1 betaHi : ℕ) (c0 : ℤ) (step : ℕ)
    (st : ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ :=
  let (k, pUp, iU2) := st
  bindN (min MMAX (k + step)) fun k2 =>
  bindN (phiUp (STEP_Z * k2)) fun pUp2 =>
  bindN (nmulUp ((pUp + pUp2 + 1) / 2) (STEP_Z * (k2 - k))) fun w0u =>
  bindN (logisticUp (argUFn d0 d1 betaHi c0 k2)) fun U =>
  bindN (nmulUp U U) fun U2 =>
  bindN (iU2 + nmulUp w0u U2) fun iU2' =>
  (k2, pUp2, iU2')

private def loop4 (d0 d1 betaHi : ℕ) (c0 : ℤ) (step n k pUp iU2 : ℕ) :
    ℕ × ℕ × ℕ :=
  Nat.iterate (step4 d0 d1 betaHi c0 step) n (k, pUp, iU2)

/-! Single-bin inequalities on `[k/256, k2/256] ⊆ [1, 7]`. -/

private theorem bin_w0_bounds {k k2 pUp pUp2 : ℕ} (hk1 : NMAX ≤ k) (hkk2 : k ≤ k2)
    (hpU1 : phi ((k : ℝ) / 256) ≤ nval pUp) (hpU2 : phi ((k2 : ℝ) / 256) ≤ nval pUp2) :
    nval (nmulDn (phiDn (HALF_Z * (k + k2))) (STEP_Z * (k2 - k))) ≤
      ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), phi z ∧
    ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), phi z ≤
      nval (nmulUp ((pUp + pUp2 + 1) / 2) (STEP_Z * (k2 - k))) := by
  have ha : (1 : ℝ) ≤ (k : ℝ) / 256 := by
    have : (256 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk1
    linarith
  have hab : (k : ℝ) / 256 ≤ (k2 : ℝ) / 256 := by
    have : (k : ℝ) ≤ (k2 : ℝ) := by exact_mod_cast hkk2
    linarith
  have hlen : nval (STEP_Z * (k2 - k)) = (k2 : ℝ) / 256 - (k : ℝ) / 256 := by
    rw [gridZ_eq', Nat.cast_sub hkk2, sub_div]
  have hmid : nval (phiDn (HALF_Z * (k + k2))) ≤ phi (((k : ℝ) / 256 + (k2 : ℝ) / 256) / 2) := by
    rw [← gridMid_eq']; exact phiDn_le _
  have hconv := integral_phi_Ici_one ha hab
  constructor
  · refine (nmulDn_le _ _).trans ?_
    rw [hlen]
    exact (mul_le_mul_of_nonneg_right hmid (by linarith)).trans hconv.1
  · refine hconv.2.trans ?_
    have havg : (phi ((k : ℝ) / 256) + phi ((k2 : ℝ) / 256)) / 2 ≤
        nval ((pUp + pUp2 + 1) / 2) := by
      have h1 := nval_le_nat_div_up (pUp + pUp2) 2 1 (by norm_num) rfl
      rw [nval_add] at h1; push_cast at h1; linarith
    calc (phi ((k : ℝ) / 256) + phi ((k2 : ℝ) / 256)) / 2 * ((k2 : ℝ) / 256 - (k : ℝ) / 256)
        ≤ nval ((pUp + pUp2 + 1) / 2) * nval (STEP_Z * (k2 - k)) := by
          rw [hlen]; exact mul_le_mul_of_nonneg_right havg (by linarith)
      _ ≤ nval (nmulUp ((pUp + pUp2 + 1) / 2) (STEP_Z * (k2 - k))) := le_nmulUp _ _

private theorem bin_w1_bounds {k k2 pDn pUp pDn2 pUp2 : ℕ} (hkk2 : k ≤ k2)
    (hpD1 : nval pDn ≤ phi ((k : ℝ) / 256)) (hpU1 : phi ((k : ℝ) / 256) ≤ nval pUp)
    (hpD2 : nval pDn2 ≤ phi ((k2 : ℝ) / 256)) (hpU2 : phi ((k2 : ℝ) / 256) ≤ nval pUp2) :
    nval (pDn - pUp2) ≤ ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), z * phi z ∧
    ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), z * phi z ≤ nval (pUp - pDn2) := by
  rw [integral_z_phi]
  have hab : (k : ℝ) / 256 ≤ (k2 : ℝ) / 256 := by
    have : (k : ℝ) ≤ (k2 : ℝ) := by exact_mod_cast hkk2
    linarith
  have hphi_anti : phi ((k2 : ℝ) / 256) ≤ phi ((k : ℝ) / 256) := by
    apply phi_antitoneOn (by positivity : (0:ℝ) ≤ (k : ℝ) / 256)
    · exact ⟨le_rfl, hab⟩
    · exact ⟨hab, le_rfl⟩
    · exact hab
  constructor
  · rcases le_or_gt pDn pUp2 with hle | hlt
    · rw [Nat.sub_eq_zero_of_le hle]; simp only [nval, Nat.cast_zero, zero_div]; linarith
    · rw [show nval (pDn - pUp2) = nval pDn - nval pUp2 by
        unfold nval; rw [Nat.cast_sub hlt.le, sub_div]]
      linarith
  · have hge : pDn2 ≤ pUp := by
      have : nval pDn2 ≤ nval pUp := by linarith
      unfold nval at this
      have : (pDn2 : ℝ) ≤ (pUp : ℝ) := (div_le_div_iff_of_pos_right two30_pos).mp this
      exact_mod_cast this
    rw [show nval (pUp - pDn2) = nval pUp - nval pDn2 by
      unfold nval; rw [Nat.cast_sub hge, sub_div]]
    linarith

private theorem bin_int_ge {f g : ℝ → ℝ} {w a b m : ℝ}
    (hf : Continuous f) (hg : Continuous g) (hab : a ≤ b) (hm0 : 0 ≤ m)
    (hf_ge : ∀ z ∈ Icc a b, m ≤ f z)
    (hg0 : ∀ z ∈ Icc a b, 0 ≤ g z) (hI : w ≤ ∫ z in a..b, g z) :
    m * w ≤ ∫ z in a..b, g z * f z := by
  have h1 : m * (∫ z in a..b, g z) ≤ ∫ z in a..b, g z * f z := by
    rw [← intervalIntegral.integral_const_mul]
    exact intervalIntegral.integral_mono_on hab ((continuous_const.mul hg).intervalIntegrable a b)
      ((hg.mul hf).intervalIntegrable a b) fun z hz => by
        rw [mul_comm]; exact mul_le_mul_of_nonneg_left (hf_ge z hz) (hg0 z hz)
  exact (mul_le_mul_of_nonneg_left hI hm0).trans h1

private theorem bin_int_le {f g : ℝ → ℝ} {w a b M : ℝ}
    (hf : Continuous f) (hg : Continuous g) (hab : a ≤ b) (hM0 : 0 ≤ M)
    (hf_le : ∀ z ∈ Icc a b, f z ≤ M) (hg0 : ∀ z ∈ Icc a b, 0 ≤ g z)
    (hI : ∫ z in a..b, g z ≤ w) :
    ∫ z in a..b, g z * f z ≤ M * w := by
  have h1 : ∫ z in a..b, g z * f z ≤ M * (∫ z in a..b, g z) := by
    rw [← intervalIntegral.integral_const_mul]
    exact intervalIntegral.integral_mono_on hab ((hg.mul hf).intervalIntegrable a b)
      ((continuous_const.mul hg).intervalIntegrable a b) fun z hz => by
        rw [mul_comm M]; exact mul_le_mul_of_nonneg_left (hf_le z hz) (hg0 z hz)
  exact h1.trans (mul_le_mul_of_nonneg_left hI hM0)

private theorem loop1_sound {d c : ℝ} {d0 d1 betaHi : ℕ} {c0 c1 : ℤ} (step : ℕ)
    (hd : d ∈ Icc (nval d0) (nval d1)) (hc0 : sval c0 ≤ c) (hc1 : c ≤ sval c1)
    (hb : SeventhTest.Window.bias 0.027 0.023 d ≤ nval betaHi)
    (n : ℕ) :
    ∀ (k pDn pUp iLz2 iU1 iUz1 : ℕ), NMAX ≤ k → k ≤ MMAX →
      nval pDn ≤ phi ((k : ℝ) / 256) → phi ((k : ℝ) / 256) ≤ nval pUp →
      let res := loop1 d0 d1 betaHi c0 c1 step n k pDn pUp iLz2 iU1 iUz1
      NMAX ≤ res.1 ∧ res.1 ≤ MMAX ∧ k ≤ res.1 ∧
      nval res.2.1 ≤ phi ((res.1 : ℝ) / 256) ∧ phi ((res.1 : ℝ) / 256) ≤ nval res.2.2.1 ∧
      nval res.2.2.2.1 ≤ nval iLz2 +
        ∫ z in ((k : ℝ) / 256)..((res.1 : ℝ) / 256), z * phi z * (outLow d c z)^2 ∧
      nval iU1 + ∫ z in ((k : ℝ) / 256)..((res.1 : ℝ) / 256), phi z * outHigh d c z ≤
        nval res.2.2.2.2.1 ∧
      nval iUz1 + ∫ z in ((k : ℝ) / 256)..((res.1 : ℝ) / 256), z * phi z * outHigh d c z ≤
        nval res.2.2.2.2.2 := by
  induction n with
  | zero =>
      intro k pDn pUp iLz2 iU1 iUz1 hk1 hk2 hpD hpU
      dsimp only [loop1, Nat.iterate]
      simp only [intervalIntegral.integral_same, add_zero]
      exact ⟨hk1, hk2, le_rfl, hpD, hpU, le_rfl, le_rfl, le_rfl⟩
  | succ n ih0 =>
      intro k pDn pUp iLz2 iU1 iUz1 hk1 hk2 hpD hpU
      set k2 := min MMAX (k + step)
      set pDn2 := phiDn (STEP_Z * k2)
      set pUp2 := phiUp (STEP_Z * k2)
      set w0u := nmulUp ((pUp + pUp2 + 1) / 2) (STEP_Z * (k2 - k))
      set w1d := pDn - pUp2
      set w1u := pUp - pDn2
      set L := logisticDn (argLFn d0 d1 c1 k)
      set L2 := nmulDn L L
      set U := logisticUp (argUFn d0 d1 betaHi c0 k2)
      have hloop_eq : loop1 d0 d1 betaHi c0 c1 step (n + 1) k pDn pUp iLz2 iU1 iUz1 =
          loop1 d0 d1 betaHi c0 c1 step n k2 pDn2 pUp2
            (iLz2 + nmulDn w1d L2) (iU1 + nmulUp w0u U) (iUz1 + nmulUp w1u U) := by
        unfold loop1; rw [Nat.iterate]; dsimp only [step1]; simp only [bindN_eq]; rfl
      rw [hloop_eq]
      have hkk2 : k ≤ k2 := le_min hk2 (Nat.le_add_right k step)
      have hk2_1 : NMAX ≤ k2 := hk1.trans hkk2
      have hk2_2 : k2 ≤ MMAX := min_le_left _ _
      have hpD2 : nval pDn2 ≤ phi ((k2 : ℝ) / 256) := by
        rw [← gridZ_eq']; exact phiDn_le _
      have hpU2 : phi ((k2 : ℝ) / 256) ≤ nval pUp2 := by
        rw [← gridZ_eq']; exact le_phiUp _
      have ih := ih0 k2 pDn2 pUp2
        (iLz2 + nmulDn w1d L2) (iU1 + nmulUp w0u U) (iUz1 + nmulUp w1u U) hk2_1 hk2_2 hpD2 hpU2
      set res := loop1 d0 d1 betaHi c0 c1 step n k2 pDn2 pUp2
        (iLz2 + nmulDn w1d L2) (iU1 + nmulUp w0u U) (iUz1 + nmulUp w1u U)
      have hd0 : 0 ≤ d := (nval_nonneg d0).trans hd.1
      have ha_le : (k : ℝ) / 256 ≤ (k2 : ℝ) / 256 :=
        div_le_div_of_nonneg_right (Nat.cast_le.mpr hkk2) (by norm_num)
      have hL_ge : nval L ≤ outLow d c ((k : ℝ) / 256) := outLow_box_ge k hd hc1
      have hL2_ge : nval L2 ≤ (outLow d c ((k : ℝ) / 256))^2 := by
        refine (nmulDn_le L L).trans ?_
        rw [sq]; exact mul_le_mul hL_ge hL_ge (nval_nonneg L) (outLow_pos d c _).le
      have hU_le : outHigh d c ((k2 : ℝ) / 256) ≤ nval U := outHigh_box_le k2 hd hc0 hb
      have hw0 := (bin_w0_bounds hk1 hkk2 hpU hpU2).2
      have hw1 := bin_w1_bounds hkk2 hpD hpU hpD2 hpU2
      have hb1 : nval (nmulDn w1d L2) ≤
          ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), z * phi z * (outLow d c z)^2 := by
        have h1 : nval L2 * nval w1d ≤
            ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), z * phi z * (outLow d c z)^2 :=
          bin_int_ge ((outLow_cont d c).pow 2) (continuous_id.mul phi_continuous) ha_le (nval_nonneg L2)
            (fun z hz => hL2_ge.trans (pow_le_pow_left₀ (outLow_pos d c _).le
              (outLow_mono hd0 hz.1) 2))
            (fun z hz => mul_nonneg (le_trans (by positivity : (0 : ℝ) ≤ (k : ℝ) / 256) hz.1) (phi_pos z).le)
            hw1.1
        calc nval (nmulDn w1d L2) ≤ nval w1d * nval L2 := nmulDn_le _ _
          _ = nval L2 * nval w1d := mul_comm _ _
          _ ≤ _ := h1
      have hb2 : ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), phi z * outHigh d c z ≤
          nval (nmulUp w0u U) := by
        have h1 := bin_int_le (outHigh_cont d c) phi_continuous ha_le (nval_nonneg U)
          (fun z hz => (outHigh_mono hd0 hz.2).trans hU_le)
          (fun z _ => (phi_pos z).le) hw0
        calc _ ≤ nval U * nval w0u := h1
          _ = nval w0u * nval U := mul_comm _ _
          _ ≤ nval (nmulUp w0u U) := le_nmulUp _ _
      have hb3 : ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), z * phi z * outHigh d c z ≤
          nval (nmulUp w1u U) := by
        have h1 := bin_int_le (outHigh_cont d c) (continuous_id.mul phi_continuous) ha_le (nval_nonneg U)
          (fun z hz => (outHigh_mono hd0 hz.2).trans hU_le)
          (fun z hz => mul_nonneg (le_trans (by positivity : (0 : ℝ) ≤ (k : ℝ) / 256) hz.1) (phi_pos z).le)
          hw1.2
        calc _ ≤ nval U * nval w1u := h1
          _ = nval w1u * nval U := mul_comm _ _
          _ ≤ nval (nmulUp w1u U) := le_nmulUp _ _
      have hsplit1 := intervalIntegral.integral_add_adjacent_intervals
        (((continuous_id.mul phi_continuous).mul ((outLow_cont d c).pow 2)).intervalIntegrable
          (μ := volume) ((k : ℝ) / 256) ((k2 : ℝ) / 256))
        (((continuous_id.mul phi_continuous).mul ((outLow_cont d c).pow 2)).intervalIntegrable
          (μ := volume) ((k2 : ℝ) / 256) ((res.1 : ℝ) / 256))
      have hsplit2 := intervalIntegral.integral_add_adjacent_intervals
        ((phi_continuous.mul (outHigh_cont d c)).intervalIntegrable (μ := volume) ((k : ℝ) / 256) ((k2 : ℝ) / 256))
        ((phi_continuous.mul (outHigh_cont d c)).intervalIntegrable (μ := volume) ((k2 : ℝ) / 256) ((res.1 : ℝ) / 256))
      have hsplit3 := intervalIntegral.integral_add_adjacent_intervals
        (((continuous_id.mul phi_continuous).mul (outHigh_cont d c)).intervalIntegrable
          (μ := volume) ((k : ℝ) / 256) ((k2 : ℝ) / 256))
        (((continuous_id.mul phi_continuous).mul (outHigh_cont d c)).intervalIntegrable
          (μ := volume) ((k2 : ℝ) / 256) ((res.1 : ℝ) / 256))
      dsimp only [id_eq] at hsplit1 hsplit3
      refine ⟨ih.1, ih.2.1, hkk2.trans ih.2.2.1, ih.2.2.2.1, ih.2.2.2.2.1, ?_, ?_, ?_⟩
      · have h := ih.2.2.2.2.2.1; rw [nval_add] at h; linarith only [h, hb1, hsplit1]
      · have h := ih.2.2.2.2.2.2.1; rw [nval_add] at h; linarith only [h, hb2, hsplit2]
      · have h := ih.2.2.2.2.2.2.2; rw [nval_add] at h; linarith only [h, hb3, hsplit3]

private theorem loop2_sound {d c : ℝ} {d0 d1 betaHi : ℕ} {c0 c1 : ℤ} (step : ℕ)
    (hd : d ∈ Icc (nval d0) (nval d1)) (hc0 : sval c0 ≤ c) (hc1 : c ≤ sval c1)
    (hb : SeventhTest.Window.bias 0.027 0.023 d ≤ nval betaHi)
    (n : ℕ) :
    ∀ (k pDn pUp iL1 iU1 iUz2 : ℕ), NMAX ≤ k → k ≤ MMAX →
      nval pDn ≤ phi ((k : ℝ) / 256) → phi ((k : ℝ) / 256) ≤ nval pUp →
      let res := loop2 d0 d1 betaHi c0 c1 step n k pDn pUp iL1 iU1 iUz2
      NMAX ≤ res.1 ∧ res.1 ≤ MMAX ∧ k ≤ res.1 ∧
      nval res.2.1 ≤ phi ((res.1 : ℝ) / 256) ∧ phi ((res.1 : ℝ) / 256) ≤ nval res.2.2.1 ∧
      nval res.2.2.2.1 ≤ nval iL1 +
        ∫ z in ((k : ℝ) / 256)..((res.1 : ℝ) / 256), phi z * outLow d c z ∧
      nval iU1 + ∫ z in ((k : ℝ) / 256)..((res.1 : ℝ) / 256), phi z * outHigh d c z ≤
        nval res.2.2.2.2.1 ∧
      nval iUz2 + ∫ z in ((k : ℝ) / 256)..((res.1 : ℝ) / 256), z * phi z * (outHigh d c z)^2 ≤
        nval res.2.2.2.2.2 := by
  induction n with
  | zero =>
      intro k pDn pUp iL1 iU1 iUz2 hk1 hk2 hpD hpU
      dsimp only [loop2, Nat.iterate]
      simp only [intervalIntegral.integral_same, add_zero]
      exact ⟨hk1, hk2, le_rfl, hpD, hpU, le_rfl, le_rfl, le_rfl⟩
  | succ n ih0 =>
      intro k pDn pUp iL1 iU1 iUz2 hk1 hk2 hpD hpU
      set k2 := min MMAX (k + step)
      set pDn2 := phiDn (STEP_Z * k2)
      set pUp2 := phiUp (STEP_Z * k2)
      set w0d := nmulDn (phiDn (HALF_Z * (k + k2))) (STEP_Z * (k2 - k))
      set w0u := nmulUp ((pUp + pUp2 + 1) / 2) (STEP_Z * (k2 - k))
      set w1u := pUp - pDn2
      set L := logisticDn (argLFn d0 d1 c1 k)
      set U := logisticUp (argUFn d0 d1 betaHi c0 k2)
      set U2 := nmulUp U U
      have hloop_eq : loop2 d0 d1 betaHi c0 c1 step (n + 1) k pDn pUp iL1 iU1 iUz2 =
          loop2 d0 d1 betaHi c0 c1 step n k2 pDn2 pUp2
            (iL1 + nmulDn w0d L) (iU1 + nmulUp w0u U) (iUz2 + nmulUp w1u U2) := by
        unfold loop2; rw [Nat.iterate]; dsimp only [step2]; simp only [bindN_eq]; rfl
      rw [hloop_eq]
      have hkk2 : k ≤ k2 := le_min hk2 (Nat.le_add_right k step)
      have hk2_1 : NMAX ≤ k2 := hk1.trans hkk2
      have hk2_2 : k2 ≤ MMAX := min_le_left _ _
      have hpD2 : nval pDn2 ≤ phi ((k2 : ℝ) / 256) := by rw [← gridZ_eq']; exact phiDn_le _
      have hpU2 : phi ((k2 : ℝ) / 256) ≤ nval pUp2 := by rw [← gridZ_eq']; exact le_phiUp _
      have ih := ih0 k2 pDn2 pUp2
        (iL1 + nmulDn w0d L) (iU1 + nmulUp w0u U) (iUz2 + nmulUp w1u U2) hk2_1 hk2_2 hpD2 hpU2
      set res := loop2 d0 d1 betaHi c0 c1 step n k2 pDn2 pUp2
        (iL1 + nmulDn w0d L) (iU1 + nmulUp w0u U) (iUz2 + nmulUp w1u U2)
      have hd0 : 0 ≤ d := (nval_nonneg d0).trans hd.1
      have ha_le : (k : ℝ) / 256 ≤ (k2 : ℝ) / 256 :=
        div_le_div_of_nonneg_right (Nat.cast_le.mpr hkk2) (by norm_num)
      have hL_ge : nval L ≤ outLow d c ((k : ℝ) / 256) := outLow_box_ge k hd hc1
      have hU_le : outHigh d c ((k2 : ℝ) / 256) ≤ nval U := outHigh_box_le k2 hd hc0 hb
      have hU2_le : (outHigh d c ((k2 : ℝ) / 256))^2 ≤ nval U2 := by
        rw [sq]; exact (mul_le_mul hU_le hU_le (outHigh_pos d c _).le (nval_nonneg U)).trans (le_nmulUp U U)
      have hw0 := bin_w0_bounds hk1 hkk2 hpU hpU2
      have hw1 := (bin_w1_bounds hkk2 hpD hpU hpD2 hpU2).2
      have hb1 : nval (nmulDn w0d L) ≤
          ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), phi z * outLow d c z := by
        have h1 := bin_int_ge (outLow_cont d c) phi_continuous ha_le (nval_nonneg L)
          (fun z hz => hL_ge.trans (outLow_mono hd0 hz.1)) (fun z _ => (phi_pos z).le) hw0.1
        calc nval (nmulDn w0d L) ≤ nval w0d * nval L := nmulDn_le _ _
          _ = nval L * nval w0d := mul_comm _ _
          _ ≤ _ := h1
      have hb2 : ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), phi z * outHigh d c z ≤
          nval (nmulUp w0u U) := by
        have h1 := bin_int_le (outHigh_cont d c) phi_continuous ha_le (nval_nonneg U)
          (fun z hz => (outHigh_mono hd0 hz.2).trans hU_le) (fun z _ => (phi_pos z).le) hw0.2
        calc _ ≤ nval U * nval w0u := h1
          _ = nval w0u * nval U := mul_comm _ _
          _ ≤ nval (nmulUp w0u U) := le_nmulUp _ _
      have hb3 : ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), z * phi z * (outHigh d c z)^2 ≤
          nval (nmulUp w1u U2) := by
        have h1 := bin_int_le ((outHigh_cont d c).pow 2) (continuous_id.mul phi_continuous)
          ha_le (nval_nonneg U2)
          (fun z hz => (pow_le_pow_left₀ (outHigh_pos d c _).le (outHigh_mono hd0 hz.2) 2).trans hU2_le)
          (fun z hz => mul_nonneg (le_trans (by positivity : (0 : ℝ) ≤ (k : ℝ) / 256) hz.1) (phi_pos z).le)
          hw1
        calc _ ≤ nval U2 * nval w1u := h1
          _ = nval w1u * nval U2 := mul_comm _ _
          _ ≤ nval (nmulUp w1u U2) := le_nmulUp _ _
      have hsplit1 := intervalIntegral.integral_add_adjacent_intervals
        ((phi_continuous.mul (outLow_cont d c)).intervalIntegrable (μ := volume) ((k : ℝ) / 256) ((k2 : ℝ) / 256))
        ((phi_continuous.mul (outLow_cont d c)).intervalIntegrable (μ := volume) ((k2 : ℝ) / 256) ((res.1 : ℝ) / 256))
      have hsplit2 := intervalIntegral.integral_add_adjacent_intervals
        ((phi_continuous.mul (outHigh_cont d c)).intervalIntegrable (μ := volume) ((k : ℝ) / 256) ((k2 : ℝ) / 256))
        ((phi_continuous.mul (outHigh_cont d c)).intervalIntegrable (μ := volume) ((k2 : ℝ) / 256) ((res.1 : ℝ) / 256))
      have hsplit3 := intervalIntegral.integral_add_adjacent_intervals
        (((continuous_id.mul phi_continuous).mul ((outHigh_cont d c).pow 2)).intervalIntegrable
          (μ := volume) ((k : ℝ) / 256) ((k2 : ℝ) / 256))
        (((continuous_id.mul phi_continuous).mul ((outHigh_cont d c).pow 2)).intervalIntegrable
          (μ := volume) ((k2 : ℝ) / 256) ((res.1 : ℝ) / 256))
      dsimp only [id_eq] at hsplit3
      refine ⟨ih.1, ih.2.1, hkk2.trans ih.2.2.1, ih.2.2.2.1, ih.2.2.2.2.1, ?_, ?_, ?_⟩
      · have h := ih.2.2.2.2.2.1; rw [nval_add] at h; linarith only [h, hb1, hsplit1]
      · have h := ih.2.2.2.2.2.2.1; rw [nval_add] at h; linarith only [h, hb2, hsplit2]
      · have h := ih.2.2.2.2.2.2.2; rw [nval_add] at h; linarith only [h, hb3, hsplit3]

private theorem loop3_sound {d c : ℝ} {d0 d1 betaHi : ℕ} {c0 c1 : ℤ} (step : ℕ)
    (hd : d ∈ Icc (nval d0) (nval d1)) (hc0 : sval c0 ≤ c) (hc1 : c ≤ sval c1)
    (hb : SeventhTest.Window.bias 0.027 0.023 d ≤ nval betaHi)
    (n : ℕ) :
    ∀ (k pUp iL2 iU1 : ℕ), NMAX ≤ k → k ≤ MMAX →
      phi ((k : ℝ) / 256) ≤ nval pUp →
      let res := loop3 d0 d1 betaHi c0 c1 step n k pUp iL2 iU1
      NMAX ≤ res.1 ∧ res.1 ≤ MMAX ∧ k ≤ res.1 ∧
      phi ((res.1 : ℝ) / 256) ≤ nval res.2.1 ∧
      nval res.2.2.1 ≤ nval iL2 +
        ∫ z in ((k : ℝ) / 256)..((res.1 : ℝ) / 256), phi z * (outLow d c z)^2 ∧
      nval iU1 + ∫ z in ((k : ℝ) / 256)..((res.1 : ℝ) / 256), phi z * outHigh d c z ≤
        nval res.2.2.2 := by
  induction n with
  | zero =>
      intro k pUp iL2 iU1 hk1 hk2 hpU
      dsimp only [loop3, Nat.iterate]
      simp only [intervalIntegral.integral_same, add_zero]
      exact ⟨hk1, hk2, le_rfl, hpU, le_rfl, le_rfl⟩
  | succ n ih0 =>
      intro k pUp iL2 iU1 hk1 hk2 hpU
      set k2 := min MMAX (k + step)
      set pUp2 := phiUp (STEP_Z * k2)
      set w0d := nmulDn (phiDn (HALF_Z * (k + k2))) (STEP_Z * (k2 - k))
      set w0u := nmulUp ((pUp + pUp2 + 1) / 2) (STEP_Z * (k2 - k))
      set L := logisticDn (argLFn d0 d1 c1 k)
      set L2 := nmulDn L L
      set U := logisticUp (argUFn d0 d1 betaHi c0 k2)
      have hloop_eq : loop3 d0 d1 betaHi c0 c1 step (n + 1) k pUp iL2 iU1 =
          loop3 d0 d1 betaHi c0 c1 step n k2 pUp2
            (iL2 + nmulDn w0d L2) (iU1 + nmulUp w0u U) := by
        unfold loop3; rw [Nat.iterate]; dsimp only [step3]; simp only [bindN_eq]; rfl
      rw [hloop_eq]
      have hkk2 : k ≤ k2 := le_min hk2 (Nat.le_add_right k step)
      have hk2_1 : NMAX ≤ k2 := hk1.trans hkk2
      have hk2_2 : k2 ≤ MMAX := min_le_left _ _
      have hpU2 : phi ((k2 : ℝ) / 256) ≤ nval pUp2 := by rw [← gridZ_eq']; exact le_phiUp _
      have ih := ih0 k2 pUp2
        (iL2 + nmulDn w0d L2) (iU1 + nmulUp w0u U) hk2_1 hk2_2 hpU2
      set res := loop3 d0 d1 betaHi c0 c1 step n k2 pUp2
        (iL2 + nmulDn w0d L2) (iU1 + nmulUp w0u U)
      have hd0 : 0 ≤ d := (nval_nonneg d0).trans hd.1
      have ha_le : (k : ℝ) / 256 ≤ (k2 : ℝ) / 256 :=
        div_le_div_of_nonneg_right (Nat.cast_le.mpr hkk2) (by norm_num)
      have hL_ge : nval L ≤ outLow d c ((k : ℝ) / 256) := outLow_box_ge k hd hc1
      have hL2_ge : nval L2 ≤ (outLow d c ((k : ℝ) / 256))^2 := by
        refine (nmulDn_le L L).trans ?_
        rw [sq]; exact mul_le_mul hL_ge hL_ge (nval_nonneg L) (outLow_pos d c _).le
      have hU_le : outHigh d c ((k2 : ℝ) / 256) ≤ nval U := outHigh_box_le k2 hd hc0 hb
      have hw0 := bin_w0_bounds hk1 hkk2 hpU hpU2
      have hb1 : nval (nmulDn w0d L2) ≤
          ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), phi z * (outLow d c z)^2 := by
        have h1 := bin_int_ge ((outLow_cont d c).pow 2) phi_continuous ha_le (nval_nonneg L2)
          (fun z hz => hL2_ge.trans (pow_le_pow_left₀ (outLow_pos d c _).le (outLow_mono hd0 hz.1) 2))
          (fun z _ => (phi_pos z).le) hw0.1
        calc nval (nmulDn w0d L2) ≤ nval w0d * nval L2 := nmulDn_le _ _
          _ = nval L2 * nval w0d := mul_comm _ _
          _ ≤ _ := h1
      have hb2 : ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), phi z * outHigh d c z ≤
          nval (nmulUp w0u U) := by
        have h1 := bin_int_le (outHigh_cont d c) phi_continuous ha_le (nval_nonneg U)
          (fun z hz => (outHigh_mono hd0 hz.2).trans hU_le) (fun z _ => (phi_pos z).le) hw0.2
        calc _ ≤ nval U * nval w0u := h1
          _ = nval w0u * nval U := mul_comm _ _
          _ ≤ nval (nmulUp w0u U) := le_nmulUp _ _
      have hsplit1 := intervalIntegral.integral_add_adjacent_intervals
        ((phi_continuous.mul ((outLow_cont d c).pow 2)).intervalIntegrable (μ := volume) ((k : ℝ) / 256) ((k2 : ℝ) / 256))
        ((phi_continuous.mul ((outLow_cont d c).pow 2)).intervalIntegrable (μ := volume) ((k2 : ℝ) / 256) ((res.1 : ℝ) / 256))
      have hsplit2 := intervalIntegral.integral_add_adjacent_intervals
        ((phi_continuous.mul (outHigh_cont d c)).intervalIntegrable (μ := volume) ((k : ℝ) / 256) ((k2 : ℝ) / 256))
        ((phi_continuous.mul (outHigh_cont d c)).intervalIntegrable (μ := volume) ((k2 : ℝ) / 256) ((res.1 : ℝ) / 256))
      refine ⟨ih.1, ih.2.1, hkk2.trans ih.2.2.1, ih.2.2.2.1, ?_, ?_⟩
      · have h := ih.2.2.2.2.1; rw [nval_add] at h; linarith only [h, hb1, hsplit1]
      · have h := ih.2.2.2.2.2; rw [nval_add] at h; linarith only [h, hb2, hsplit2]

private theorem loop4_sound {d c : ℝ} {d0 d1 betaHi : ℕ} {c0 : ℤ} (step : ℕ)
    (hd : d ∈ Icc (nval d0) (nval d1)) (hc0 : sval c0 ≤ c)
    (hb : SeventhTest.Window.bias 0.027 0.023 d ≤ nval betaHi)
    (n : ℕ) :
    ∀ (k pUp iU2 : ℕ), NMAX ≤ k → k ≤ MMAX →
      phi ((k : ℝ) / 256) ≤ nval pUp →
      let res := loop4 d0 d1 betaHi c0 step n k pUp iU2
      NMAX ≤ res.1 ∧ res.1 ≤ MMAX ∧ k ≤ res.1 ∧
      phi ((res.1 : ℝ) / 256) ≤ nval res.2.1 ∧
      nval iU2 + ∫ z in ((k : ℝ) / 256)..((res.1 : ℝ) / 256), phi z * (outHigh d c z)^2 ≤
        nval res.2.2 := by
  induction n with
  | zero =>
      intro k pUp iU2 hk1 hk2 hpU
      dsimp only [loop4, Nat.iterate]
      simp only [intervalIntegral.integral_same, add_zero]
      exact ⟨hk1, hk2, le_rfl, hpU, le_rfl⟩
  | succ n ih0 =>
      intro k pUp iU2 hk1 hk2 hpU
      set k2 := min MMAX (k + step)
      set pUp2 := phiUp (STEP_Z * k2)
      set w0u := nmulUp ((pUp + pUp2 + 1) / 2) (STEP_Z * (k2 - k))
      set U := logisticUp (argUFn d0 d1 betaHi c0 k2)
      set U2 := nmulUp U U
      have hloop_eq : loop4 d0 d1 betaHi c0 step (n + 1) k pUp iU2 =
          loop4 d0 d1 betaHi c0 step n k2 pUp2 (iU2 + nmulUp w0u U2) := by
        unfold loop4; rw [Nat.iterate]; dsimp only [step4]; simp only [bindN_eq]; rfl
      rw [hloop_eq]
      have hkk2 : k ≤ k2 := le_min hk2 (Nat.le_add_right k step)
      have hk2_1 : NMAX ≤ k2 := hk1.trans hkk2
      have hk2_2 : k2 ≤ MMAX := min_le_left _ _
      have hpU2 : phi ((k2 : ℝ) / 256) ≤ nval pUp2 := by rw [← gridZ_eq']; exact le_phiUp _
      have ih := ih0 k2 pUp2 (iU2 + nmulUp w0u U2) hk2_1 hk2_2 hpU2
      set res := loop4 d0 d1 betaHi c0 step n k2 pUp2 (iU2 + nmulUp w0u U2)
      have hd0 : 0 ≤ d := (nval_nonneg d0).trans hd.1
      have ha_le : (k : ℝ) / 256 ≤ (k2 : ℝ) / 256 :=
        div_le_div_of_nonneg_right (Nat.cast_le.mpr hkk2) (by norm_num)
      have hU_le : outHigh d c ((k2 : ℝ) / 256) ≤ nval U := outHigh_box_le k2 hd hc0 hb
      have hU2_le : (outHigh d c ((k2 : ℝ) / 256))^2 ≤ nval U2 := by
        rw [sq]; exact (mul_le_mul hU_le hU_le (outHigh_pos d c _).le (nval_nonneg U)).trans (le_nmulUp U U)
      have hw0 := (bin_w0_bounds hk1 hkk2 hpU hpU2).2
      have hb1 : ∫ z in ((k : ℝ) / 256)..((k2 : ℝ) / 256), phi z * (outHigh d c z)^2 ≤
          nval (nmulUp w0u U2) := by
        have h1 := bin_int_le ((outHigh_cont d c).pow 2) phi_continuous ha_le (nval_nonneg U2)
          (fun z hz => (pow_le_pow_left₀ (outHigh_pos d c _).le (outHigh_mono hd0 hz.2) 2).trans hU2_le)
          (fun z _ => (phi_pos z).le) hw0
        calc _ ≤ nval U2 * nval w0u := h1
          _ = nval w0u * nval U2 := mul_comm _ _
          _ ≤ nval (nmulUp w0u U2) := le_nmulUp _ _
      have hsplit := intervalIntegral.integral_add_adjacent_intervals
        ((phi_continuous.mul ((outHigh_cont d c).pow 2)).intervalIntegrable (μ := volume) ((k : ℝ) / 256) ((k2 : ℝ) / 256))
        ((phi_continuous.mul ((outHigh_cont d c).pow 2)).intervalIntegrable (μ := volume) ((k2 : ℝ) / 256) ((res.1 : ℝ) / 256))
      refine ⟨ih.1, ih.2.1, hkk2.trans ih.2.2.1, ih.2.2.2.1, ?_⟩
      have h := ih.2.2.2.2; rw [nval_add] at h; linarith only [h, hb1, hsplit]


/-! ### Part 7: Left/right tails, `Window.avg` bounds, leaf/tree checkers, and `seventh_excluded` -/

private def DEN_DT : ℕ := 51200000

private theorem int_le_ediv_up (x : ℤ) {d : ℤ} (hd : 0 < d) :
    (x : ℝ) / (d : ℝ) ≤ (((x + d - 1) / d : ℤ) : ℝ) := by
  have hmod : (x + d - 1) % d < d := Int.emod_lt_of_pos (x + d - 1) hd
  have heq : d * ((x + d - 1) / d) + (x + d - 1) % d = x + d - 1 :=
    Int.mul_ediv_add_emod (x + d - 1) d
  have hle : x ≤ d * ((x + d - 1) / d) := by omega
  have hleR : (x : ℝ) ≤ (d : ℝ) * (((x + d - 1) / d : ℤ) : ℝ) := by exact_mod_cast hle
  have hdR : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
  rw [div_le_iff₀ hdR]; linarith

private theorem nval_half_even (n : ℕ) :
    nval ((HALF_Z * n) / 2) = nval (HALF_Z * n) / 2 := by
  have heven : HALF_Z * n = 2 * (1048576 * n) := by unfold HALF_Z; ring
  have hdiv : (HALF_Z * n) / 2 = 1048576 * n := by
    rw [heven, Nat.mul_div_right _ (by norm_num)]
  rw [hdiv, heven]
  unfold nval
  push_cast
  ring

private theorem gridHalf_eq' (id : ℕ) : nval (HALF_Z * id) = (id : ℝ) / 512 := by
  rw [Nat.mul_comm]; exact gridHalf_eq id

private theorem left_tail_bounds {d c : ℝ} {d0 d1 betaHi : ℕ} {c0 : ℤ} {kLo : ℕ}
    (hd : d ∈ Icc (nval d0) (nval d1)) (hc0 : sval c0 ≤ c)
    (hb : SeventhTest.Window.bias 0.027 0.023 d ≤ nval betaHi) :
    let Upre := logisticUp (argUFn d0 d1 betaHi c0 kLo)
    let Upre2 := nmulUp Upre Upre
    0 ≤ ∫ z in (0:ℝ)..((kLo : ℝ) / 256), phi z * outLow d c z ∧
    0 ≤ ∫ z in (0:ℝ)..((kLo : ℝ) / 256), phi z * (outLow d c z)^2 ∧
    0 ≤ ∫ z in (0:ℝ)..((kLo : ℝ) / 256), z * phi z * (outLow d c z)^2 ∧
    ∫ z in (0:ℝ)..((kLo : ℝ) / 256), phi z * outHigh d c z ≤ nval ((Upre + 1) / 2) ∧
    ∫ z in (0:ℝ)..((kLo : ℝ) / 256), phi z * (outHigh d c z)^2 ≤ nval ((Upre2 + 1) / 2) ∧
    ∫ z in (0:ℝ)..((kLo : ℝ) / 256), z * phi z * outHigh d c z ≤ nval (nmulUp PHI0_UP Upre) ∧
    ∫ z in (0:ℝ)..((kLo : ℝ) / 256), z * phi z * (outHigh d c z)^2 ≤ nval (nmulUp PHI0_UP Upre2) := by
  intro Upre Upre2
  have hd0 : 0 ≤ d := (nval_nonneg d0).trans hd.1
  have ha0 : (0 : ℝ) ≤ (kLo : ℝ) / 256 := by positivity
  have hU : outHigh d c ((kLo : ℝ) / 256) ≤ nval Upre := outHigh_box_le kLo hd hc0 hb
  have hU2 : (outHigh d c ((kLo : ℝ) / 256))^2 ≤ nval Upre2 := by
    rw [sq]; exact (mul_le_mul hU hU (outHigh_pos d c _).le (nval_nonneg Upre)).trans (le_nmulUp Upre Upre)
  have hphi_int : ∫ z in (0:ℝ)..((kLo : ℝ) / 256), phi z ≤ 1 / 2 := by
    rw [integral_phi ha0, Q_zero]; linarith [Q_nonneg_local ((kLo : ℝ) / 256)]
  have hzphi_int : ∫ z in (0:ℝ)..((kLo : ℝ) / 256), z * phi z ≤ nval PHI0_UP := by
    rw [integral_z_phi]
    have hp0 : phi 0 ≤ nval PHI0_UP := by
      have h1 := phi_zero_lt
      have h2 : (0.398942281 : ℝ) ≤ nval PHI0_UP := by unfold nval PHI0_UP; norm_num
      linarith
    linarith [phi_pos ((kLo : ℝ) / 256)]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact intervalIntegral.integral_nonneg ha0 fun z _ => mul_nonneg (phi_pos z).le (outLow_pos d c z).le
  · exact intervalIntegral.integral_nonneg ha0 fun z _ => mul_nonneg (phi_pos z).le (sq_nonneg _)
  · exact intervalIntegral.integral_nonneg ha0 fun z hz =>
      mul_nonneg (mul_nonneg hz.1 (phi_pos z).le) (sq_nonneg _)
  · have h1 := bin_int_le (outHigh_cont d c) phi_continuous ha0 (nval_nonneg Upre)
      (fun z hz => (outHigh_mono hd0 hz.2).trans hU) (fun z _ => (phi_pos z).le) hphi_int
    have h2 := nval_le_nat_div_up Upre 2 1 (by norm_num) rfl
    push_cast at h2; linarith
  · have h1 := bin_int_le ((outHigh_cont d c).pow 2) phi_continuous ha0 (nval_nonneg Upre2)
      (fun z hz => (pow_le_pow_left₀ (outHigh_pos d c _).le (outHigh_mono hd0 hz.2) 2).trans hU2)
      (fun z _ => (phi_pos z).le) hphi_int
    have h2 := nval_le_nat_div_up Upre2 2 1 (by norm_num) rfl
    push_cast at h2; linarith
  · have h1 := bin_int_le (outHigh_cont d c) (continuous_id.mul phi_continuous) ha0 (nval_nonneg Upre)
      (fun z hz => (outHigh_mono hd0 hz.2).trans hU)
      (fun z hz => mul_nonneg hz.1 (phi_pos z).le) hzphi_int
    calc _ ≤ nval Upre * nval PHI0_UP := h1
      _ = nval PHI0_UP * nval Upre := mul_comm _ _
      _ ≤ nval (nmulUp PHI0_UP Upre) := le_nmulUp _ _
  · have h1 := bin_int_le ((outHigh_cont d c).pow 2) (continuous_id.mul phi_continuous) ha0 (nval_nonneg Upre2)
      (fun z hz => (pow_le_pow_left₀ (outHigh_pos d c _).le (outHigh_mono hd0 hz.2) 2).trans hU2)
      (fun z hz => mul_nonneg hz.1 (phi_pos z).le) hzphi_int
    calc _ ≤ nval Upre2 * nval PHI0_UP := h1
      _ = nval PHI0_UP * nval Upre2 := mul_comm _ _
      _ ≤ nval (nmulUp PHI0_UP Upre2) := le_nmulUp _ _

private theorem right_tail_bounds {d c : ℝ} {d0 d1 : ℕ} {c1 : ℤ} {kHi pDnE pUpE : ℕ}
    (hd : d ∈ Icc (nval d0) (nval d1)) (hc1 : c ≤ sval c1)
    (hk1 : NMAX ≤ kHi) (hk2 : kHi ≤ MMAX)
    (hpD : nval pDnE ≤ phi ((kHi : ℝ) / 256)) (hpU : phi ((kHi : ℝ) / 256) ≤ nval pUpE) :
    let w0d := nmulDn pDnE (mLoDn (STEP_Z * kHi)) - Q7_UP
    let w0u := nmulUp pUpE (mHiUp (STEP_Z * kHi))
    let w1d := pDnE - PHI7_UP
    let L := logisticDn (argLFn d0 d1 c1 kHi)
    let L2 := nmulDn L L
    nval (nmulDn w0d L) ≤ ∫ z in ((kHi : ℝ) / 256)..(7:ℝ), phi z * outLow d c z ∧
    nval (nmulDn w0d L2) ≤ ∫ z in ((kHi : ℝ) / 256)..(7:ℝ), phi z * (outLow d c z)^2 ∧
    nval (nmulDn w1d L2) ≤ ∫ z in ((kHi : ℝ) / 256)..(7:ℝ), z * phi z * (outLow d c z)^2 ∧
    ∫ z in ((kHi : ℝ) / 256)..(7:ℝ), phi z * outHigh d c z ≤ nval w0u ∧
    ∫ z in ((kHi : ℝ) / 256)..(7:ℝ), phi z * (outHigh d c z)^2 ≤ nval w0u ∧
    ∫ z in ((kHi : ℝ) / 256)..(7:ℝ), z * phi z * outHigh d c z ≤ nval pUpE ∧
    ∫ z in ((kHi : ℝ) / 256)..(7:ℝ), z * phi z * (outHigh d c z)^2 ≤ nval pUpE := by
  intro w0d w0u w1d L L2
  have hd0 : 0 ≤ d := (nval_nonneg d0).trans hd.1
  have hb1 : (1 : ℝ) ≤ (kHi : ℝ) / 256 := by
    have : (256 : ℝ) ≤ (kHi : ℝ) := by exact_mod_cast hk1
    linarith
  have hb7 : (kHi : ℝ) / 256 ≤ 7 := by
    have : (kHi : ℝ) ≤ (1792 : ℝ) := by exact_mod_cast hk2
    linarith
  have hb0 : (0 : ℝ) < (kHi : ℝ) / 256 := by linarith
  have hSx : S ≤ STEP_Z * kHi := by
    calc S = STEP_Z * NMAX := by norm_num [S, STEP_Z, NMAX]
      _ ≤ STEP_Z * kHi := Nat.mul_le_mul_left STEP_Z hk1
  have hxpos : 0 < STEP_Z * kHi := lt_of_lt_of_le (by norm_num [S]) hSx
  have hQ_b := mills_bounds hb0
  have hMhi : M_hi ((kHi : ℝ) / 256) ≤ nval (mHiUp (STEP_Z * kHi)) := by
    rw [← gridZ_eq']; exact le_mHiUp hxpos
  have hw0_ge : nval w0d ≤ ∫ z in ((kHi : ℝ) / 256)..(7:ℝ), phi z := by
    rw [integral_phi hb7]
    have hnn : 0 ≤ Q ((kHi : ℝ) / 256) - Q 7 := by
      rw [← integral_phi hb7]
      exact intervalIntegral.integral_nonneg hb7 fun z _ => (phi_pos z).le
    rcases Nat.eq_zero_or_pos (mLoDn (STEP_Z * kHi)) with hm0 | hmpos
    · have hw0 : w0d = 0 := by unfold w0d nmulDn; rw [hm0]; simp
      rw [hw0]; simp only [nval, Nat.cast_zero, zero_div]; exact hnn
    · have hMlo : nval (mLoDn (STEP_Z * kHi)) ≤ M_lo ((kHi : ℝ) / 256) := by
        rw [← gridZ_eq']; exact mLoDn_le_of_pos hxpos hmpos
      rcases le_or_gt (nmulDn pDnE (mLoDn (STEP_Z * kHi))) Q7_UP with hle | hlt
      · unfold w0d; rw [Nat.sub_eq_zero_of_le hle]; simp only [nval, Nat.cast_zero, zero_div]; exact hnn
      · have hsub : nval w0d = nval (nmulDn pDnE (mLoDn (STEP_Z * kHi))) - nval Q7_UP := by
          unfold nval w0d; rw [Nat.cast_sub hlt.le, sub_div]
        have hprod : nval (nmulDn pDnE (mLoDn (STEP_Z * kHi))) ≤ Q ((kHi : ℝ) / 256) := by
          refine (nmulDn_le _ _).trans ?_
          exact (mul_le_mul hpD hMlo (nval_nonneg _) (phi_pos _).le).trans hQ_b.1
        rw [hsub]; linarith [Q7_le_Q7_UP]
  have hw0_le : ∫ z in ((kHi : ℝ) / 256)..(7:ℝ), phi z ≤ nval w0u := by
    rw [integral_phi hb7]
    have hprod : Q ((kHi : ℝ) / 256) ≤ nval w0u := by
      have hMhi_nn : 0 ≤ M_hi ((kHi : ℝ) / 256) := by
        have h1 := hQ_b.2; have hp := phi_pos ((kHi : ℝ) / 256); have hq := Q_nonneg_local ((kHi : ℝ) / 256)
        nlinarith only [h1, hp, hq]
      refine hQ_b.2.trans ?_
      exact (mul_le_mul hpU hMhi hMhi_nn (nval_nonneg _)).trans (le_nmulUp _ _)
    linarith [Q_nonneg_local 7]
  have hw1_ge : nval w1d ≤ ∫ z in ((kHi : ℝ) / 256)..(7:ℝ), z * phi z := by
    rw [integral_z_phi]
    have hnn : 0 ≤ phi ((kHi : ℝ) / 256) - phi 7 := by
      rw [← integral_z_phi]
      exact intervalIntegral.integral_nonneg hb7 fun z hz => mul_nonneg (by linarith [hz.1]) (phi_pos z).le
    rcases le_or_gt pDnE PHI7_UP with hle | hlt
    · unfold w1d; rw [Nat.sub_eq_zero_of_le hle]; simp only [nval, Nat.cast_zero, zero_div]; exact hnn
    · have hsub : nval w1d = nval pDnE - nval PHI7_UP := by
        unfold nval w1d; rw [Nat.cast_sub hlt.le, sub_div]
      rw [hsub]; linarith [phi7_le_PHI7_UP]
  have hw1_le : ∫ z in ((kHi : ℝ) / 256)..(7:ℝ), z * phi z ≤ nval pUpE := by
    rw [integral_z_phi]; linarith [phi_pos 7]
  have hL : nval L ≤ outLow d c ((kHi : ℝ) / 256) := outLow_box_ge kHi hd hc1
  have hL2 : nval L2 ≤ (outLow d c ((kHi : ℝ) / 256))^2 := by
    refine (nmulDn_le L L).trans ?_
    rw [sq]; exact mul_le_mul hL hL (nval_nonneg L) (outLow_pos d c _).le
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · have h1 := bin_int_ge (outLow_cont d c) phi_continuous hb7 (nval_nonneg L)
      (fun z hz => hL.trans (outLow_mono hd0 hz.1)) (fun z _ => (phi_pos z).le) hw0_ge
    calc nval (nmulDn w0d L) ≤ nval w0d * nval L := nmulDn_le _ _
      _ = nval L * nval w0d := mul_comm _ _
      _ ≤ _ := h1
  · have h1 := bin_int_ge ((outLow_cont d c).pow 2) phi_continuous hb7 (nval_nonneg L2)
      (fun z hz => hL2.trans (pow_le_pow_left₀ (outLow_pos d c _).le (outLow_mono hd0 hz.1) 2))
      (fun z _ => (phi_pos z).le) hw0_ge
    calc nval (nmulDn w0d L2) ≤ nval w0d * nval L2 := nmulDn_le _ _
      _ = nval L2 * nval w0d := mul_comm _ _
      _ ≤ _ := h1
  · have h1 := bin_int_ge ((outLow_cont d c).pow 2) (continuous_id.mul phi_continuous) hb7 (nval_nonneg L2)
      (fun z hz => hL2.trans (pow_le_pow_left₀ (outLow_pos d c _).le (outLow_mono hd0 hz.1) 2))
      (fun z hz => mul_nonneg (by change (0:ℝ) ≤ z; linarith [hz.1]) (phi_pos z).le) hw1_ge
    calc nval (nmulDn w1d L2) ≤ nval w1d * nval L2 := nmulDn_le _ _
      _ = nval L2 * nval w1d := mul_comm _ _
      _ ≤ _ := h1
  · have h1 := bin_int_le (outHigh_cont d c) phi_continuous hb7 zero_le_one
      (fun z _ => outHigh_le_one d c z) (fun z _ => (phi_pos z).le) hw0_le
    linarith
  · have h1 := bin_int_le ((outHigh_cont d c).pow 2) phi_continuous hb7 zero_le_one
      (fun z _ => by nlinarith [outHigh_pos d c z, outHigh_le_one d c z])
      (fun z _ => (phi_pos z).le) hw0_le
    linarith
  · have h1 := bin_int_le (outHigh_cont d c) (continuous_id.mul phi_continuous) hb7 zero_le_one
      (fun z _ => outHigh_le_one d c z)
      (fun z hz => mul_nonneg (by change (0:ℝ) ≤ z; linarith [hz.1]) (phi_pos z).le) hw1_le
    dsimp only [id_eq] at h1; linarith
  · have h1 := bin_int_le ((outHigh_cont d c).pow 2) (continuous_id.mul phi_continuous) hb7 zero_le_one
      (fun z _ => by nlinarith [outHigh_pos d c z, outHigh_le_one d c z])
      (fun z hz => mul_nonneg (by change (0:ℝ) ≤ z; linarith [hz.1]) (phi_pos z).le) hw1_le
    dsimp only [id_eq] at h1; linarith

/-! Exact `Window.avg` decompositions for the four test curves. -/

private theorem avg_smallForce_ge (d c : ℝ) :
    d^2 * (∫ z in (0:ℝ)..7, z * phi z * (outLow d c z)^2)
    - 2 * d * (0.041 * (∫ z in (0:ℝ)..7, z * phi z * outHigh d c z)
      + (∫ z in (0:ℝ)..7, phi z * outHigh d c z))
    - 0.028^2 * phi 0 - 2e-8 ≤ avg (smallForce d c) := by
  have hneg_c : Continuous (fun z : ℝ => z * 0.028^2 - 4e-8) := by fun_prop
  have hpos_c : Continuous (fun z : ℝ => z * lightPrice d c z - 2 * d * outHigh d c z) := by
    have := outLow_cont d c; have := outHigh_cont d c; unfold lightPrice; fun_prop
  have hsp : avg (smallForce d c) =
      (∫ z in (-7:ℝ)..0, phi z * (z * 0.028^2 - 4e-8)) +
      (∫ z in (0:ℝ)..7, phi z * (z * lightPrice d c z - 2 * d * outHigh d c z)) :=
    avg_split hneg_c hpos_c
  rw [hsp]
  have hL : -(0.028^2 * phi 0) - 2e-8 ≤ ∫ z in (-7:ℝ)..0, phi z * (z * 0.028^2 - 4e-8) := by
    have heq : (fun z : ℝ => phi z * (z * 0.028^2 - 4e-8)) =
        (fun z : ℝ => 0.028^2 * (z * phi z) - 4e-8 * phi z) := by ext z; ring
    have hcz : Continuous (fun z : ℝ => z * phi z) := continuous_id.mul phi_continuous
    rw [heq, intervalIntegral.integral_sub
      ((continuous_const.mul hcz).intervalIntegrable (μ := volume) (-7) 0)
      ((continuous_const.mul phi_continuous).intervalIntegrable (μ := volume) (-7) 0),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      integral_z_phi_neg7_0, integral_phi_neg7_0]
    nlinarith [phi_pos 7, Q_nonneg_local 7]
  have hR : ∫ z in (0:ℝ)..7, phi z * (z * lightPrice d c z - 2 * d * outHigh d c z) =
      d^2 * (∫ z in (0:ℝ)..7, z * phi z * (outLow d c z)^2)
      - 2 * d * (0.041 * (∫ z in (0:ℝ)..7, z * phi z * outHigh d c z)
        + (∫ z in (0:ℝ)..7, phi z * outHigh d c z)) := by
    have heq : (fun z : ℝ => phi z * (z * lightPrice d c z - 2 * d * outHigh d c z)) =
        (fun z : ℝ => (d^2 * (z * phi z * (outLow d c z)^2) -
          (2 * d * 0.041) * (z * phi z * outHigh d c z)) - (2 * d) * (phi z * outHigh d c z)) := by
      ext z; unfold lightPrice; ring
    have hc1 : Continuous (fun z : ℝ => z * phi z * (outLow d c z)^2) :=
      (continuous_id.mul phi_continuous).mul ((outLow_cont d c).pow 2)
    have hc2 : Continuous (fun z : ℝ => z * phi z * outHigh d c z) :=
      (continuous_id.mul phi_continuous).mul (outHigh_cont d c)
    have hc3 : Continuous (fun z : ℝ => phi z * outHigh d c z) :=
      phi_continuous.mul (outHigh_cont d c)
    rw [heq, intervalIntegral.integral_sub
      (((continuous_const.mul hc1).sub (continuous_const.mul hc2)).intervalIntegrable (μ := volume) 0 7)
      ((continuous_const.mul hc3).intervalIntegrable (μ := volume) 0 7),
      intervalIntegral.integral_sub
      ((continuous_const.mul hc1).intervalIntegrable (μ := volume) 0 7)
      ((continuous_const.mul hc2).intervalIntegrable (μ := volume) 0 7),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul]
    ring
  linarith

private theorem avg_bigForce_le (d c : ℝ) :
    avg (bigForce d c) ≤
    d^2 * (∫ z in (0:ℝ)..7, z * phi z * (outHigh d c z)^2)
    + 0.041^2 * phi 0
    - 2 * d * (∫ z in (0:ℝ)..7, phi z * outLow d c z)
    + 0.023
    + 2 * (0.041 - 0.023) * (∫ z in (0:ℝ)..7, phi z * outHigh d c z)
    + 0.028 := by
  have hneg_c : Continuous (fun _ : ℝ => (2 : ℝ) * 0.028) := continuous_const
  have hpos_c : Continuous (fun z : ℝ =>
      z * heavyPrice d c z - 2 * d * outLow d c z + 2 * 0.023 + 2 * (0.041 - 0.023) * outHigh d c z) := by
    have := outLow_cont d c; have := outHigh_cont d c; unfold heavyPrice; fun_prop
  have hsp : avg (bigForce d c) =
      (∫ z in (-7:ℝ)..0, phi z * (2 * 0.028)) +
      (∫ z in (0:ℝ)..7, phi z * (z * heavyPrice d c z - 2 * d * outLow d c z +
        2 * 0.023 + 2 * (0.041 - 0.023) * outHigh d c z)) :=
    avg_split hneg_c hpos_c
  rw [hsp]
  have hL : ∫ z in (-7:ℝ)..0, phi z * (2 * 0.028) ≤ 0.028 := by
    have heq : (fun z : ℝ => phi z * (2 * 0.028)) = (fun z : ℝ => (2 * 0.028) * phi z) := by
      ext z; ring
    rw [heq, intervalIntegral.integral_const_mul, integral_phi_neg7_0]
    nlinarith [Q_nonneg_local 7]
  have hR : ∫ z in (0:ℝ)..7, phi z * (z * heavyPrice d c z - 2 * d * outLow d c z +
        2 * 0.023 + 2 * (0.041 - 0.023) * outHigh d c z) ≤
      d^2 * (∫ z in (0:ℝ)..7, z * phi z * (outHigh d c z)^2)
      + 0.041^2 * phi 0 - 2 * d * (∫ z in (0:ℝ)..7, phi z * outLow d c z)
      + 0.023 + 2 * (0.041 - 0.023) * (∫ z in (0:ℝ)..7, phi z * outHigh d c z) := by
    have heq : (fun z : ℝ => phi z * (z * heavyPrice d c z - 2 * d * outLow d c z +
        2 * 0.023 + 2 * (0.041 - 0.023) * outHigh d c z)) =
        (fun z : ℝ => (((d^2 * (z * phi z * (outHigh d c z)^2) + 0.041^2 * (z * phi z))
          - (2 * d) * (phi z * outLow d c z)) + (2 * 0.023) * phi z)
          + (2 * (0.041 - 0.023)) * (phi z * outHigh d c z)) := by
      ext z; unfold heavyPrice; ring
    have hc1 : Continuous (fun z : ℝ => z * phi z * (outHigh d c z)^2) :=
      (continuous_id.mul phi_continuous).mul ((outHigh_cont d c).pow 2)
    have hc2 : Continuous (fun z : ℝ => z * phi z) := continuous_id.mul phi_continuous
    have hc3 : Continuous (fun z : ℝ => phi z * outLow d c z) := phi_continuous.mul (outLow_cont d c)
    have hc4 : Continuous (fun z : ℝ => phi z * outHigh d c z) := phi_continuous.mul (outHigh_cont d c)
    rw [heq,
      intervalIntegral.integral_add
        (((((continuous_const.mul hc1).add (continuous_const.mul hc2)).sub (continuous_const.mul hc3)).add
          (continuous_const.mul phi_continuous)).intervalIntegrable (μ := volume) 0 7)
        ((continuous_const.mul hc4).intervalIntegrable (μ := volume) 0 7),
      intervalIntegral.integral_add
        ((((continuous_const.mul hc1).add (continuous_const.mul hc2)).sub (continuous_const.mul hc3)).intervalIntegrable (μ := volume) 0 7)
        ((continuous_const.mul phi_continuous).intervalIntegrable (μ := volume) 0 7),
      intervalIntegral.integral_sub
        (((continuous_const.mul hc1).add (continuous_const.mul hc2)).intervalIntegrable (μ := volume) 0 7)
        ((continuous_const.mul hc3).intervalIntegrable (μ := volume) 0 7),
      intervalIntegral.integral_add
        ((continuous_const.mul hc1).intervalIntegrable (μ := volume) 0 7)
        ((continuous_const.mul hc2).intervalIntegrable (μ := volume) 0 7),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, integral_z_phi, integral_phi_0_7]
    nlinarith [phi_pos 7, Q_nonneg_local 7]
  linarith

private theorem avg_smallPrice_eq (d c : ℝ) :
    avg (smallPrice d c) =
    d^2 * (∫ z in (0:ℝ)..7, phi z * (outLow d c z)^2)
    - 2 * d * (0.041 * (∫ z in (0:ℝ)..7, phi z * outHigh d c z)) := by
  have hpos_c : Continuous (lightPrice d c) := by
    have := outLow_cont d c; have := outHigh_cont d c; unfold lightPrice; fun_prop
  have hsp : avg (smallPrice d c) =
      (∫ z in (-7:ℝ)..0, phi z * 0) + (∫ z in (0:ℝ)..7, phi z * lightPrice d c z) :=
    avg_split continuous_const hpos_c
  rw [hsp]
  have h0 : ∫ z in (-7:ℝ)..0, phi z * (0:ℝ) = 0 := by simp
  rw [h0, zero_add]
  have heq : (fun z : ℝ => phi z * lightPrice d c z) =
      (fun z : ℝ => d^2 * (phi z * (outLow d c z)^2) - (2 * d * 0.041) * (phi z * outHigh d c z)) := by
    ext z; unfold lightPrice; ring
  have hc1 : Continuous (fun z : ℝ => phi z * (outLow d c z)^2) :=
    phi_continuous.mul ((outLow_cont d c).pow 2)
  have hc2 : Continuous (fun z : ℝ => phi z * outHigh d c z) :=
    phi_continuous.mul (outHigh_cont d c)
  rw [heq, intervalIntegral.integral_sub
    ((continuous_const.mul hc1).intervalIntegrable (μ := volume) 0 7)
    ((continuous_const.mul hc2).intervalIntegrable (μ := volume) 0 7),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
  ring

private theorem avg_bigPrice_le (d c : ℝ) :
    avg (bigPrice d c) ≤
    d^2 * (∫ z in (0:ℝ)..7, phi z * (outHigh d c z)^2) + 0.041^2 := by
  have hpos_c : Continuous (heavyPrice d c) := by
    have := outHigh_cont d c; unfold heavyPrice; fun_prop
  have hsp : avg (bigPrice d c) =
      (∫ z in (-7:ℝ)..0, phi z * 0.041^2) + (∫ z in (0:ℝ)..7, phi z * heavyPrice d c z) :=
    avg_split continuous_const hpos_c
  rw [hsp]
  have h1 : ∫ z in (-7:ℝ)..0, phi z * 0.041^2 = 0.041^2 * (∫ z in (-7:ℝ)..0, phi z) := by
    rw [show (fun z => phi z * (0.041:ℝ)^2) = (fun z => 0.041^2 * phi z) by ext z; ring,
      intervalIntegral.integral_const_mul]
  have h2 : ∫ z in (0:ℝ)..7, phi z * heavyPrice d c z =
      d^2 * (∫ z in (0:ℝ)..7, phi z * (outHigh d c z)^2) + 0.041^2 * (∫ z in (0:ℝ)..7, phi z) := by
    have heq : (fun z : ℝ => phi z * heavyPrice d c z) =
        (fun z : ℝ => d^2 * (phi z * (outHigh d c z)^2) + 0.041^2 * phi z) := by
      ext z; unfold heavyPrice; ring
    have hc1 : Continuous (fun z : ℝ => phi z * (outHigh d c z)^2) :=
      phi_continuous.mul ((outHigh_cont d c).pow 2)
    rw [heq, intervalIntegral.integral_add
      ((continuous_const.mul hc1).intervalIntegrable (μ := volume) 0 7)
      ((continuous_const.mul phi_continuous).intervalIntegrable (μ := volume) 0 7),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
  rw [h1, h2]
  have htot := intervalIntegral.integral_add_adjacent_intervals
    (phi_continuous.intervalIntegrable (μ := volume) (-7) 0)
    (phi_continuous.intervalIntegrable (μ := volume) 0 7)
  nlinarith [integral_phi_neg7_7]

private theorem integral_split3 {f : ℝ → ℝ} (hf : Continuous f) (a b : ℝ) :
    ∫ z in (0:ℝ)..7, f z =
      (∫ z in (0:ℝ)..a, f z) + (∫ z in a..b, f z) + (∫ z in b..(7:ℝ), f z) := by
  have h1 := intervalIntegral.integral_add_adjacent_intervals
    (hf.intervalIntegrable (μ := volume) 0 a) (hf.intervalIntegrable (μ := volume) a b)
  have h2 := intervalIntegral.integral_add_adjacent_intervals
    (hf.intervalIntegrable (μ := volume) 0 b) (hf.intervalIntegrable (μ := volume) b 7)
  linarith

/-! Four tag-specialized certificate checkers and their soundness proofs. -/

private def checkTag1 (d0 d1 betaHi : ℕ) (c0 c1 h1 : ℤ) (kLo nbins step : ℕ) : Bool :=
  bindN (logisticUp (argUFn d0 d1 betaHi c0 kLo)) fun Upre =>
  bindN ((Upre + 1) / 2) fun iU1_0 =>
  bindN (nmulUp PHI0_UP Upre) fun iUz1_0 =>
  bindN (phiDn (STEP_Z * kLo)) fun pDn0 =>
  bindN (phiUp (STEP_Z * kLo)) fun pUp0 =>
  let res := loop1 d0 d1 betaHi c0 c1 step nbins kLo pDn0 pUp0 0 iU1_0 iUz1_0
  let kHi := res.1
  let pDnE := res.2.1
  let pUpE := res.2.2.1
  let iLz2_m := res.2.2.2.1
  let iU1_m := res.2.2.2.2.1
  let iUz1_m := res.2.2.2.2.2
  let (iLz2, iU1, iUz1) :=
    if kHi < MMAX then
      let w0u := nmulUp pUpE (mHiUp (STEP_Z * kHi))
      let w1d := pDnE - PHI7_UP
      let L := logisticDn (argLFn d0 d1 c1 kHi)
      let L2 := nmulDn L L
      (iLz2_m + nmulDn w1d L2, iU1_m + w0u, iUz1_m + pUpE)
    else (iLz2_m, iU1_m, iUz1_m)
  let d0_sq := nmulDn d0 d0
  let sf_lo : ℤ := (nmulDn d0_sq iLz2 : ℤ) -
    2 * (nmulUp d1 (nmulUp E_UP iUz1 + iU1) : ℤ) - (F2_PHI0_UP : ℤ) - (TINY_UP : ℤ)
  ltInt ((8 * h1 + 99) / 100) (sf_lo - EPS_UP)

private def checkTag2 (d0 d1 betaHi : ℕ) (c0 c1 h0 : ℤ) (kLo nbins step : ℕ) : Bool :=
  bindN (logisticUp (argUFn d0 d1 betaHi c0 kLo)) fun Upre =>
  bindN (nmulUp Upre Upre) fun Upre2 =>
  bindN ((Upre + 1) / 2) fun iU1_0 =>
  bindN (nmulUp PHI0_UP Upre2) fun iUz2_0 =>
  bindN (phiDn (STEP_Z * kLo)) fun pDn0 =>
  bindN (phiUp (STEP_Z * kLo)) fun pUp0 =>
  let res := loop2 d0 d1 betaHi c0 c1 step nbins kLo pDn0 pUp0 0 iU1_0 iUz2_0
  let kHi := res.1
  let pDnE := res.2.1
  let pUpE := res.2.2.1
  let iL1_m := res.2.2.2.1
  let iU1_m := res.2.2.2.2.1
  let iUz2_m := res.2.2.2.2.2
  let (iL1, iU1, iUz2) :=
    if kHi < MMAX then
      let w0d := nmulDn pDnE (mLoDn (STEP_Z * kHi)) - Q7_UP
      let w0u := nmulUp pUpE (mHiUp (STEP_Z * kHi))
      let L := logisticDn (argLFn d0 d1 c1 kHi)
      (iL1_m + nmulDn w0d L, iU1_m + w0u, iUz2_m + pUpE)
    else (iL1_m, iU1_m, iUz2_m)
  let d1_sq := nmulUp d1 d1
  let bf_hi : ℤ := (nmulUp d1_sq iUz2 : ℤ) + (nmulUp E2_UP PHI0_UP : ℤ) -
    2 * (nmulDn d0 iL1 : ℤ) + (G_UP : ℤ) + (nmulUp EG2_UP iU1 : ℤ) + (F_UP : ℤ)
  ltInt (bf_hi + EPS_UP) ((8 * h0) / 100)

private def checkTag3 (d0 d1 betaHi : ℕ) (c0 c1 h0 : ℤ) (it0 it1 kLo nbins step : ℕ) : Bool :=
  bindN (logisticUp (argUFn d0 d1 betaHi c0 kLo)) fun Upre =>
  bindN ((Upre + 1) / 2) fun iU1_0 =>
  bindN (phiUp (STEP_Z * kLo)) fun pUp0 =>
  let res := loop3 d0 d1 betaHi c0 c1 step nbins kLo pUp0 0 iU1_0
  let kHi := res.1
  let pUpE := res.2.1
  let iL2_m := res.2.2.1
  let iU1_m := res.2.2.2
  let (iL2, iU1) :=
    if kHi < MMAX then
      let pDnE := phiDn (STEP_Z * kHi)
      let w0d := nmulDn pDnE (mLoDn (STEP_Z * kHi)) - Q7_UP
      let w0u := nmulUp pUpE (mHiUp (STEP_Z * kHi))
      let L := logisticDn (argLFn d0 d1 c1 kHi)
      let L2 := nmulDn L L
      (iL2_m + nmulDn w0d L2, iU1_m + w0u)
    else (iL2_m, iU1_m)
  let d0_sq := nmulDn d0 d0
  let sh_hi := shiftUp it1
  let dt_max := max (Int.natAbs (100 * (it0 : ℤ) - 2531840)) (Int.natAbs (100 * (it1 : ℤ) - 2531840))
  let inc_hi : ℤ := INC_HI_BASE + (((S * (2 * dt_max) + DEN_DT - 1) / DEN_DT : ℕ) : ℤ)
  let sp_lo : ℤ := (nmulDn d0_sq iL2 : ℤ) - 2 * (nmulUp d1 (nmulUp E_UP iU1) : ℤ)
  let h0p := h0.toNat
  let h0p_sq25 : ℤ := ((nmulDn h0p h0p / 25 : ℕ) : ℤ)
  ltInt inc_hi (h0p_sq25 - sh_hi + sp_lo - EPS_UP)

private def checkTag4 (d0 d1 betaHi : ℕ) (c0 h1 : ℤ) (it0 it1 kLo nbins step : ℕ) : Bool :=
  bindN (logisticUp (argUFn d0 d1 betaHi c0 kLo)) fun Upre =>
  bindN (nmulUp Upre Upre) fun Upre2 =>
  bindN ((Upre2 + 1) / 2) fun iU2_0 =>
  bindN (phiUp (STEP_Z * kLo)) fun pUp0 =>
  let res := loop4 d0 d1 betaHi c0 step nbins kLo pUp0 iU2_0
  let kHi := res.1
  let pUpE := res.2.1
  let iU2_m := res.2.2
  let iU2 :=
    if kHi < MMAX then
      let w0u := nmulUp pUpE (mHiUp (STEP_Z * kHi))
      iU2_m + w0u
    else iU2_m
  let d1_sq := nmulUp d1 d1
  let sh_lo := shiftDn it0
  let dt_max := max (Int.natAbs (100 * (it0 : ℤ) - 2531840)) (Int.natAbs (100 * (it1 : ℤ) - 2531840))
  let inc_lo : ℤ := INC_LO_BASE - (((S * (35 * dt_max) + DEN_DT - 1) / DEN_DT : ℕ) : ℤ)
  let bp_hi : ℤ := (nmulUp d1_sq iU2 : ℤ) + (E2_UP : ℤ)
  let h1p := h1.toNat
  let h1_sq25 : ℤ := (((nmulUp h1p h1p + 24) / 25 : ℕ) : ℤ)
  ltInt (h1_sq25 - sh_lo + bp_hi + EPS_UP) inc_lo

private theorem dt_max_bound {t : ℝ} {it0 it1 : ℕ}
    (ht0 : (it0 : ℝ) / 512 ≤ t) (ht1 : t ≤ (it1 : ℝ) / 512) :
    |t - 49.45| ≤
      ((max (Int.natAbs (100 * (it0 : ℤ) - 2531840)) (Int.natAbs (100 * (it1 : ℤ) - 2531840)) : ℕ) : ℝ) / 51200 := by
  set d0 := Int.natAbs (100 * (it0 : ℤ) - 2531840)
  set d1 := Int.natAbs (100 * (it1 : ℤ) - 2531840)
  have h0 : |((it0 : ℝ) / 512) - 49.45| = (d0 : ℝ) / 51200 := by
    have heq : ((it0 : ℝ) / 512) - 49.45 = ((100 * (it0 : ℤ) - 2531840 : ℤ) : ℝ) / 51200 := by
      push_cast; ring
    rw [heq, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 51200), ← Int.cast_abs, Int.abs_eq_natAbs]
    simp [d0]
  have h1 : |((it1 : ℝ) / 512) - 49.45| = (d1 : ℝ) / 51200 := by
    have heq : ((it1 : ℝ) / 512) - 49.45 = ((100 * (it1 : ℤ) - 2531840 : ℤ) : ℝ) / 51200 := by
      push_cast; ring
    rw [heq, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 51200), ← Int.cast_abs, Int.abs_eq_natAbs]
    simp [d1]
  have hmax : max |((it0 : ℝ) / 512) - 49.45| |((it1 : ℝ) / 512) - 49.45| =
      ((max d0 d1 : ℕ) : ℝ) / 51200 := by
    rw [h0, h1, Nat.cast_max]
    rcases le_total (d0 : ℝ) (d1 : ℝ) with h | h
    · rw [max_eq_right h, max_eq_right (div_le_div_of_nonneg_right h (by norm_num))]
    · rw [max_eq_left h, max_eq_left (div_le_div_of_nonneg_right h (by norm_num))]
  rw [← hmax, abs_le]
  constructor
  · linarith [(abs_le.mp (le_max_left |((it0 : ℝ) / 512) - 49.45| |((it1 : ℝ) / 512) - 49.45|)).1]
  · linarith [(abs_le.mp (le_max_right |((it0 : ℝ) / 512) - 49.45| |((it1 : ℝ) / 512) - 49.45|)).2]

private theorem checkTag1_sound {t d c h : ℝ} {d0 d1 betaHi : ℕ} {c0 c1 h1 : ℤ} {kLo nbins step : ℕ}
    (hd : d ∈ Icc (nval d0) (nval d1)) (hc0 : sval c0 ≤ c) (hc1 : c ≤ sval c1)
    (hh1 : h ≤ sval h1) (hb : SeventhTest.Window.bias 0.027 0.023 d ≤ nval betaHi)
    (hk1 : NMAX ≤ kLo) (hk2 : kLo ≤ MMAX)
    (hok : checkTag1 d0 d1 betaHi c0 c1 h1 kLo nbins step = true) :
    violation t d c h := by
  left
  unfold checkTag1 at hok
  simp only [bindN_eq] at hok
  set Upre := logisticUp (argUFn d0 d1 betaHi c0 kLo)
  set iU1_0 := (Upre + 1) / 2
  set iUz1_0 := nmulUp PHI0_UP Upre
  set pDn0 := phiDn (STEP_Z * kLo)
  set pUp0 := phiUp (STEP_Z * kLo)
  set res := loop1 d0 d1 betaHi c0 c1 step nbins kLo pDn0 pUp0 0 iU1_0 iUz1_0
  have hpD0 : nval pDn0 ≤ phi ((kLo : ℝ) / 256) := by rw [← gridZ_eq']; exact phiDn_le _
  have hpU0 : phi ((kLo : ℝ) / 256) ≤ nval pUp0 := by rw [← gridZ_eq']; exact le_phiUp _
  have hloop := loop1_sound step hd hc0 hc1 hb nbins kLo pDn0 pUp0 0 iU1_0 iUz1_0 hk1 hk2 hpD0 hpU0
  have hleft := left_tail_bounds (kLo := kLo) hd hc0 hb
  have hright := right_tail_bounds hd hc1 hloop.1 hloop.2.1 hloop.2.2.2.1 hloop.2.2.2.2.1
  have hsp1 := integral_split3 ((continuous_id.mul phi_continuous).mul ((outLow_cont d c).pow 2))
    ((kLo : ℝ) / 256) ((res.1 : ℝ) / 256)
  have hsp2 := integral_split3 (phi_continuous.mul (outHigh_cont d c))
    ((kLo : ℝ) / 256) ((res.1 : ℝ) / 256)
  have hsp3 := integral_split3 ((continuous_id.mul phi_continuous).mul (outHigh_cont d c))
    ((kLo : ℝ) / 256) ((res.1 : ℝ) / 256)
  dsimp only [id_eq] at hsp1 hsp3
  set tup :=
    if res.1 < MMAX then
      let w0u := nmulUp res.2.2.1 (mHiUp (STEP_Z * res.1))
      let w1d := res.2.1 - PHI7_UP
      let L := logisticDn (argLFn d0 d1 c1 res.1)
      let L2 := nmulDn L L
      (res.2.2.2.1 + nmulDn w1d L2, res.2.2.2.2.1 + w0u, res.2.2.2.2.2 + res.2.2.1)
    else (res.2.2.2.1, res.2.2.2.2.1, res.2.2.2.2.2)
  have hint :
      nval tup.1 ≤ ∫ z in (0:ℝ)..7, z * phi z * (outLow d c z)^2 ∧
      ∫ z in (0:ℝ)..7, phi z * outHigh d c z ≤ nval tup.2.1 ∧
      ∫ z in (0:ℝ)..7, z * phi z * outHigh d c z ≤ nval tup.2.2 := by
    by_cases hlt : res.1 < MMAX
    · simp only [tup, if_pos hlt, nval_add]
      have h0 : nval 0 = 0 := by unfold nval; norm_num
      refine ⟨by linarith only [hleft.2.2.1, hloop.2.2.2.2.2.1, hright.2.2.1, hsp1, h0],
        by linarith only [hleft.2.2.2.1, hloop.2.2.2.2.2.2.1, hright.2.2.2.1, hsp2],
        by linarith only [hleft.2.2.2.2.2.1, hloop.2.2.2.2.2.2.2, hright.2.2.2.2.2.1, hsp3]⟩
    · have heq : res.1 = MMAX := le_antisymm hloop.2.1 (le_of_not_gt hlt)
      have h7 : ((res.1 : ℝ) / 256) = 7 := by rw [heq]; unfold MMAX; norm_num
      simp only [tup, if_neg hlt]
      rw [h7, intervalIntegral.integral_same, add_zero] at hsp1 hsp2 hsp3
      have hl1 := hloop.2.2.2.2.2.1; have hl2 := hloop.2.2.2.2.2.2.1; have hl3 := hloop.2.2.2.2.2.2.2
      rw [h7] at hl1 hl2 hl3
      have h0 : nval 0 = 0 := by unfold nval; norm_num
      refine ⟨by linarith only [hleft.2.2.1, hl1, hsp1, h0],
        by linarith only [hleft.2.2.2.1, hl2, hsp2],
        by linarith only [hleft.2.2.2.2.2.1, hl3, hsp3]⟩
  have hd0 : 0 ≤ d := (nval_nonneg d0).trans hd.1
  have hI2_nn : 0 ≤ ∫ z in (0:ℝ)..7, phi z * outHigh d c z :=
    intervalIntegral.integral_nonneg (by norm_num) fun z _ => mul_nonneg (phi_pos z).le (outHigh_pos d c z).le
  have hI3_nn : 0 ≤ ∫ z in (0:ℝ)..7, z * phi z * outHigh d c z :=
    intervalIntegral.integral_nonneg (by norm_num) fun z hz => mul_nonneg (mul_nonneg hz.1 (phi_pos z).le) (outHigh_pos d c z).le
  have hterm1 : nval (nmulDn (nmulDn d0 d0) tup.1) ≤ d^2 * (∫ z in (0:ℝ)..7, z * phi z * (outLow d c z)^2) := by
    have hd0sq : nval (nmulDn d0 d0) ≤ d^2 := by
      rw [sq]; exact (nmulDn_le d0 d0).trans (mul_le_mul hd.1 hd.1 (nval_nonneg d0) hd0)
    exact (nmulDn_le _ _).trans (mul_le_mul hd0sq hint.1 (nval_nonneg _) (sq_nonneg d))
  have hterm2 : d * (0.041 * (∫ z in (0:ℝ)..7, z * phi z * outHigh d c z) +
      (∫ z in (0:ℝ)..7, phi z * outHigh d c z)) ≤
      nval (nmulUp d1 (nmulUp E_UP tup.2.2 + tup.2.1)) := by
    have hE : 0.041 * (∫ z in (0:ℝ)..7, z * phi z * outHigh d c z) ≤ nval (nmulUp E_UP tup.2.2) :=
      (mul_le_mul const_bounds.2.2.2.2.2.2.2.1 hint.2.2 hI3_nn (nval_nonneg E_UP)).trans (le_nmulUp _ _)
    have hsum : 0.041 * (∫ z in (0:ℝ)..7, z * phi z * outHigh d c z) +
        (∫ z in (0:ℝ)..7, phi z * outHigh d c z) ≤ nval (nmulUp E_UP tup.2.2 + tup.2.1) := by
      rw [nval_add]; linarith only [hE, hint.2.1]
    exact (mul_le_mul hd.2 hsum (by positivity) (nval_nonneg d1)).trans (le_nmulUp _ _)
  have havg := avg_smallForce_ge d c
  have hsf : sval ((nmulDn (nmulDn d0 d0) tup.1 : ℤ) -
      2 * (nmulUp d1 (nmulUp E_UP tup.2.2 + tup.2.1) : ℤ) - (F2_PHI0_UP : ℤ) - (TINY_UP : ℤ)) ≤
      avg (smallForce d c) := by
    simp only [sval_sub, sval_mul_int, ← nval_eq_sval]; push_cast
    have hcF2 := const_bounds.2.2.2.2.2.2.2.2.2.1
    have hcT := const_bounds.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    linarith only [havg, hterm1, hterm2, hcF2, hcT]
  have hdec : (8 * h1 + 99) / 100 <
      (nmulDn (nmulDn d0 d0) tup.1 : ℤ) - 2 * (nmulUp d1 (nmulUp E_UP tup.2.2 + tup.2.1) : ℤ) -
      (F2_PHI0_UP : ℤ) - (TINY_UP : ℤ) - EPS_UP := ltInt_spec hok
  have hltR := sval_lt hdec
  rw [sval_sub] at hltR
  have h8 : 0.08 * h ≤ sval ((8 * h1 + 99) / 100) := by
    have h1' := int_le_ediv_up (8 * h1) (by norm_num : (0:ℤ) < 100)
    rw [show (8 * h1 + 100 - 1 : ℤ) = 8 * h1 + 99 by omega] at h1'
    have h2 : 0.08 * sval h1 ≤ sval ((8 * h1 + 99) / 100) := by
      unfold sval
      have := div_le_div_of_nonneg_right h1' two30_pos.le
      rw [Int.cast_mul] at this; push_cast at this; linarith
    linarith
  have hcE := const_bounds.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  linarith only [h8, hltR, hsf, hcE]

private theorem checkTag2_sound {t d c h : ℝ} {d0 d1 betaHi : ℕ} {c0 c1 h0 : ℤ} {kLo nbins step : ℕ}
    (hd : d ∈ Icc (nval d0) (nval d1)) (hc0 : sval c0 ≤ c) (hc1 : c ≤ sval c1)
    (hh0 : sval h0 ≤ h) (hb : SeventhTest.Window.bias 0.027 0.023 d ≤ nval betaHi)
    (hk1 : NMAX ≤ kLo) (hk2 : kLo ≤ MMAX)
    (hok : checkTag2 d0 d1 betaHi c0 c1 h0 kLo nbins step = true) :
    violation t d c h := by
  right; left
  unfold checkTag2 at hok
  simp only [bindN_eq] at hok
  set Upre := logisticUp (argUFn d0 d1 betaHi c0 kLo)
  set Upre2 := nmulUp Upre Upre
  set iU1_0 := (Upre + 1) / 2
  set iUz2_0 := nmulUp PHI0_UP Upre2
  set pDn0 := phiDn (STEP_Z * kLo)
  set pUp0 := phiUp (STEP_Z * kLo)
  set res := loop2 d0 d1 betaHi c0 c1 step nbins kLo pDn0 pUp0 0 iU1_0 iUz2_0
  have hpD0 : nval pDn0 ≤ phi ((kLo : ℝ) / 256) := by rw [← gridZ_eq']; exact phiDn_le _
  have hpU0 : phi ((kLo : ℝ) / 256) ≤ nval pUp0 := by rw [← gridZ_eq']; exact le_phiUp _
  have hloop := loop2_sound step hd hc0 hc1 hb nbins kLo pDn0 pUp0 0 iU1_0 iUz2_0 hk1 hk2 hpD0 hpU0
  have hleft := left_tail_bounds (kLo := kLo) hd hc0 hb
  have hright := right_tail_bounds hd hc1 hloop.1 hloop.2.1 hloop.2.2.2.1 hloop.2.2.2.2.1
  have hsp1 := integral_split3 (phi_continuous.mul (outLow_cont d c))
    ((kLo : ℝ) / 256) ((res.1 : ℝ) / 256)
  have hsp2 := integral_split3 (phi_continuous.mul (outHigh_cont d c))
    ((kLo : ℝ) / 256) ((res.1 : ℝ) / 256)
  have hsp3 := integral_split3 ((continuous_id.mul phi_continuous).mul ((outHigh_cont d c).pow 2))
    ((kLo : ℝ) / 256) ((res.1 : ℝ) / 256)
  dsimp only [id_eq] at hsp3
  set tup :=
    if res.1 < MMAX then
      let w0d := nmulDn res.2.1 (mLoDn (STEP_Z * res.1)) - Q7_UP
      let w0u := nmulUp res.2.2.1 (mHiUp (STEP_Z * res.1))
      let L := logisticDn (argLFn d0 d1 c1 res.1)
      (res.2.2.2.1 + nmulDn w0d L, res.2.2.2.2.1 + w0u, res.2.2.2.2.2 + res.2.2.1)
    else (res.2.2.2.1, res.2.2.2.2.1, res.2.2.2.2.2)
  have hint :
      nval tup.1 ≤ ∫ z in (0:ℝ)..7, phi z * outLow d c z ∧
      ∫ z in (0:ℝ)..7, phi z * outHigh d c z ≤ nval tup.2.1 ∧
      ∫ z in (0:ℝ)..7, z * phi z * (outHigh d c z)^2 ≤ nval tup.2.2 := by
    by_cases hlt : res.1 < MMAX
    · simp only [tup, if_pos hlt, nval_add]
      have h0 : nval 0 = 0 := by unfold nval; norm_num
      refine ⟨by linarith only [hleft.1, hloop.2.2.2.2.2.1, hright.1, hsp1, h0],
        by linarith only [hleft.2.2.2.1, hloop.2.2.2.2.2.2.1, hright.2.2.2.1, hsp2],
        by linarith only [hleft.2.2.2.2.2.2, hloop.2.2.2.2.2.2.2, hright.2.2.2.2.2.2, hsp3]⟩
    · have heq : res.1 = MMAX := le_antisymm hloop.2.1 (le_of_not_gt hlt)
      have h7 : ((res.1 : ℝ) / 256) = 7 := by rw [heq]; unfold MMAX; norm_num
      simp only [tup, if_neg hlt]
      rw [h7, intervalIntegral.integral_same, add_zero] at hsp1 hsp2 hsp3
      have hl1 := hloop.2.2.2.2.2.1; have hl2 := hloop.2.2.2.2.2.2.1; have hl3 := hloop.2.2.2.2.2.2.2
      rw [h7] at hl1 hl2 hl3
      have h0 : nval 0 = 0 := by unfold nval; norm_num
      refine ⟨by linarith only [hleft.1, hl1, hsp1, h0],
        by linarith only [hleft.2.2.2.1, hl2, hsp2],
        by linarith only [hleft.2.2.2.2.2.2, hl3, hsp3]⟩
  have hd0 : 0 ≤ d := (nval_nonneg d0).trans hd.1
  have hI2_nn : 0 ≤ ∫ z in (0:ℝ)..7, phi z * outHigh d c z :=
    intervalIntegral.integral_nonneg (by norm_num) fun z _ => mul_nonneg (phi_pos z).le (outHigh_pos d c z).le
  have hI3_nn : 0 ≤ ∫ z in (0:ℝ)..7, z * phi z * (outHigh d c z)^2 :=
    intervalIntegral.integral_nonneg (by norm_num) fun z hz => mul_nonneg (mul_nonneg hz.1 (phi_pos z).le) (sq_nonneg _)
  have hterm1 : d^2 * (∫ z in (0:ℝ)..7, z * phi z * (outHigh d c z)^2) ≤
      nval (nmulUp (nmulUp d1 d1) tup.2.2) := by
    have hd1sq : d^2 ≤ nval (nmulUp d1 d1) := by
      rw [sq]; exact (mul_le_mul hd.2 hd.2 hd0 (nval_nonneg d1)).trans (le_nmulUp d1 d1)
    exact (mul_le_mul hd1sq hint.2.2 hI3_nn (nval_nonneg _)).trans (le_nmulUp _ _)
  have hterm2 : 0.041^2 * phi 0 ≤ nval (nmulUp E2_UP PHI0_UP) := by
    have hp0 : phi 0 ≤ nval PHI0_UP := by
      have h1 := phi_zero_lt
      have h2 : (0.398942281 : ℝ) ≤ nval PHI0_UP := by unfold nval PHI0_UP; norm_num
      linarith
    exact (mul_le_mul const_bounds.2.2.2.2.2.2.2.2.1 hp0 (phi_pos 0).le (nval_nonneg E2_UP)).trans (le_nmulUp _ _)
  have hterm3 : nval (nmulDn d0 tup.1) ≤ d * (∫ z in (0:ℝ)..7, phi z * outLow d c z) :=
    (nmulDn_le d0 tup.1).trans (mul_le_mul hd.1 hint.1 (nval_nonneg tup.1) hd0)
  have hterm4 : 2 * (0.041 - 0.023) * (∫ z in (0:ℝ)..7, phi z * outHigh d c z) ≤
      nval (nmulUp EG2_UP tup.2.1) :=
    (mul_le_mul const_bounds.2.2.2.2.2.2.2.2.2.2.2.2.1 hint.2.1 hI2_nn (nval_nonneg EG2_UP)).trans (le_nmulUp _ _)
  have havg := avg_bigForce_le d c
  have hbf : avg (bigForce d c) ≤
      sval ((nmulUp (nmulUp d1 d1) tup.2.2 : ℤ) + (nmulUp E2_UP PHI0_UP : ℤ) -
        2 * (nmulDn d0 tup.1 : ℤ) + (G_UP : ℤ) + (nmulUp EG2_UP tup.2.1 : ℤ) + (F_UP : ℤ)) := by
    simp only [sval_add, sval_sub, sval_mul_int, ← nval_eq_sval]; push_cast
    have hcG := const_bounds.2.2.2.2.2.2.2.2.2.2.1
    have hcF := const_bounds.2.2.2.2.2.2.2.2.2.2.2.1
    linarith only [havg, hterm1, hterm2, hterm3, hterm4, hcG, hcF]
  have hdec : (nmulUp (nmulUp d1 d1) tup.2.2 : ℤ) + (nmulUp E2_UP PHI0_UP : ℤ) -
      2 * (nmulDn d0 tup.1 : ℤ) + (G_UP : ℤ) + (nmulUp EG2_UP tup.2.1 : ℤ) + (F_UP : ℤ) + EPS_UP <
      (8 * h0) / 100 := ltInt_spec hok
  have hltR := sval_lt hdec
  rw [sval_add] at hltR
  have h8 : sval ((8 * h0) / 100) ≤ 0.08 * h := by
    have h1' := int_ediv_le_real (8 * h0) (by norm_num : (0:ℤ) < 100)
    have h2 : sval ((8 * h0) / 100) ≤ 0.08 * sval h0 := by
      unfold sval
      have := div_le_div_of_nonneg_right h1' two30_pos.le
      rw [Int.cast_mul] at this; push_cast at this; linarith
    linarith
  have hcE := const_bounds.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  linarith only [hbf, hltR, h8, hcE]

private theorem checkTag3_sound {t d c h : ℝ} {d0 d1 betaHi : ℕ} {c0 c1 h0 : ℤ}
    {it0 it1 kLo nbins step : ℕ}
    (hd : d ∈ Icc (nval d0) (nval d1)) (hc0 : sval c0 ≤ c) (hc1 : c ≤ sval c1)
    (hh0 : sval h0 ≤ h) (hh_nn : 0 ≤ h)
    (ht0 : (it0 : ℝ) / 512 ≤ t) (ht1 : t ≤ (it1 : ℝ) / 512) (hit0 : 24345 ≤ it0)
    (hb : SeventhTest.Window.bias 0.027 0.023 d ≤ nval betaHi)
    (hk1 : NMAX ≤ kLo) (hk2 : kLo ≤ MMAX)
    (hok : checkTag3 d0 d1 betaHi c0 c1 h0 it0 it1 kLo nbins step = true) :
    violation t d c h := by
  right; right; left
  unfold checkTag3 at hok
  simp only [bindN_eq] at hok
  set Upre := logisticUp (argUFn d0 d1 betaHi c0 kLo)
  set iU1_0 := (Upre + 1) / 2
  set pUp0 := phiUp (STEP_Z * kLo)
  set res := loop3 d0 d1 betaHi c0 c1 step nbins kLo pUp0 0 iU1_0
  have hpU0 : phi ((kLo : ℝ) / 256) ≤ nval pUp0 := by rw [← gridZ_eq']; exact le_phiUp _
  have hloop := loop3_sound step hd hc0 hc1 hb nbins kLo pUp0 0 iU1_0 hk1 hk2 hpU0
  have hleft := left_tail_bounds (kLo := kLo) hd hc0 hb
  have hpDE : nval (phiDn (STEP_Z * res.1)) ≤ phi ((res.1 : ℝ) / 256) := by
    rw [← gridZ_eq']; exact phiDn_le _
  have hright := right_tail_bounds hd hc1 hloop.1 hloop.2.1 hpDE hloop.2.2.2.1
  have hsp1 := integral_split3 (phi_continuous.mul ((outLow_cont d c).pow 2))
    ((kLo : ℝ) / 256) ((res.1 : ℝ) / 256)
  have hsp2 := integral_split3 (phi_continuous.mul (outHigh_cont d c))
    ((kLo : ℝ) / 256) ((res.1 : ℝ) / 256)
  set tup :=
    if res.1 < MMAX then
      let pDnE := phiDn (STEP_Z * res.1)
      let w0d := nmulDn pDnE (mLoDn (STEP_Z * res.1)) - Q7_UP
      let w0u := nmulUp res.2.1 (mHiUp (STEP_Z * res.1))
      let L := logisticDn (argLFn d0 d1 c1 res.1)
      let L2 := nmulDn L L
      (res.2.2.1 + nmulDn w0d L2, res.2.2.2 + w0u)
    else (res.2.2.1, res.2.2.2)
  have hint :
      nval tup.1 ≤ ∫ z in (0:ℝ)..7, phi z * (outLow d c z)^2 ∧
      ∫ z in (0:ℝ)..7, phi z * outHigh d c z ≤ nval tup.2 := by
    by_cases hlt : res.1 < MMAX
    · simp only [tup, if_pos hlt, nval_add]
      have h0 : nval 0 = 0 := by unfold nval; norm_num
      refine ⟨by linarith only [hleft.2.1, hloop.2.2.2.2.1, hright.2.1, hsp1, h0],
        by linarith only [hleft.2.2.2.1, hloop.2.2.2.2.2, hright.2.2.2.1, hsp2]⟩
    · have heq : res.1 = MMAX := le_antisymm hloop.2.1 (le_of_not_gt hlt)
      have h7 : ((res.1 : ℝ) / 256) = 7 := by rw [heq]; unfold MMAX; norm_num
      simp only [tup, if_neg hlt]
      rw [h7, intervalIntegral.integral_same, add_zero] at hsp1 hsp2
      have hl1 := hloop.2.2.2.2.1; have hl2 := hloop.2.2.2.2.2
      rw [h7] at hl1 hl2
      have h0 : nval 0 = 0 := by unfold nval; norm_num
      refine ⟨by linarith only [hleft.2.1, hl1, hsp1, h0],
        by linarith only [hleft.2.2.2.1, hl2, hsp2]⟩
  have hd0 : 0 ≤ d := (nval_nonneg d0).trans hd.1
  have hI2_nn : 0 ≤ ∫ z in (0:ℝ)..7, phi z * outHigh d c z :=
    intervalIntegral.integral_nonneg (by norm_num) fun z _ => mul_nonneg (phi_pos z).le (outHigh_pos d c z).le
  have hterm1 : nval (nmulDn (nmulDn d0 d0) tup.1) ≤ d^2 * (∫ z in (0:ℝ)..7, phi z * (outLow d c z)^2) := by
    have hd0sq : nval (nmulDn d0 d0) ≤ d^2 := by
      rw [sq]; exact (nmulDn_le d0 d0).trans (mul_le_mul hd.1 hd.1 (nval_nonneg d0) hd0)
    exact (nmulDn_le _ _).trans (mul_le_mul hd0sq hint.1 (nval_nonneg _) (sq_nonneg d))
  have hterm2 : d * (0.041 * (∫ z in (0:ℝ)..7, phi z * outHigh d c z)) ≤
      nval (nmulUp d1 (nmulUp E_UP tup.2)) := by
    have hE : 0.041 * (∫ z in (0:ℝ)..7, phi z * outHigh d c z) ≤ nval (nmulUp E_UP tup.2) :=
      (mul_le_mul const_bounds.2.2.2.2.2.2.2.1 hint.2 hI2_nn (nval_nonneg E_UP)).trans (le_nmulUp _ _)
    exact (mul_le_mul hd.2 hE (by positivity) (nval_nonneg d1)).trans (le_nmulUp _ _)
  have hsp_lo : sval ((nmulDn (nmulDn d0 d0) tup.1 : ℤ) - 2 * (nmulUp d1 (nmulUp E_UP tup.2) : ℤ)) ≤
      avg (smallPrice d c) := by
    rw [avg_smallPrice_eq]; simp only [sval_sub, sval_mul_int, ← nval_eq_sval]; push_cast
    linarith only [hterm1, hterm2]
  have hh0p : nval h0.toNat ≤ h := by
    rcases le_or_gt 0 h0 with hp | hn
    · have : nval h0.toNat = sval h0 := by unfold nval sval; congr 1; exact_mod_cast Int.toNat_of_nonneg hp
      linarith
    · rw [Int.toNat_of_nonpos hn.le]; simp only [nval, Nat.cast_zero, zero_div]; exact hh_nn
  have hhsq : nval (nmulDn h0.toNat h0.toNat / 25) ≤ h^2 / 25 := by
    have h1 : nval (nmulDn h0.toNat h0.toNat) ≤ h^2 := by
      rw [sq]; exact (nmulDn_le _ _).trans (mul_le_mul hh0p hh0p (nval_nonneg _) hh_nn)
    have h2 := nat_div_le_real (nmulDn h0.toNat h0.toNat) 25 (by norm_num)
    have h3 : nval (nmulDn h0.toNat h0.toNat / 25) ≤ nval (nmulDn h0.toNat h0.toNat) / 25 := by
      unfold nval; have := div_le_div_of_nonneg_right h2 two30_pos.le; push_cast at this; linarith
    linarith
  have hsh : shift t ≤ sval (shiftUp it1) := by
    have ht_ge : (47.54 : ℝ) ≤ t := by
      have : (24345 : ℝ) ≤ (it0 : ℝ) := by exact_mod_cast hit0
      linarith
    exact (shift_mono ht_ge ht1).trans (le_shiftUp it1)
  set dt_max := max (Int.natAbs (100 * (it0 : ℤ) - 2531840)) (Int.natAbs (100 * (it1 : ℤ) - 2531840))
  have hinc : incomingHi t ≤ sval (INC_HI_BASE + (((S * (2 * dt_max) + DEN_DT - 1) / DEN_DT : ℕ) : ℤ)) := by
    unfold incomingHi
    rw [sval_add, ← nval_eq_sval]
    have hdt := dt_max_bound ht0 ht1
    have hden_pos : 0 < DEN_DT := by norm_num [DEN_DT]
    have hden_real : (DEN_DT : ℝ) = 51200000 := by norm_num [DEN_DT]
    have h1 := real_le_nat_div_up (S * (2 * dt_max)) DEN_DT hden_pos
    have h2 : 0.002 * ((dt_max : ℝ) / 51200) ≤ nval ((S * (2 * dt_max) + DEN_DT - 1) / DEN_DT) := by
      unfold nval
      calc 0.002 * ((dt_max : ℝ) / 51200)
          = ((S * (2 * dt_max) : ℕ) : ℝ) / (DEN_DT : ℝ) / 2^30 := by
            rw [Nat.cast_mul, Nat.cast_mul, S_real, hden_real]; push_cast; field_simp; ring
        _ ≤ (((S * (2 * dt_max) + DEN_DT - 1) / DEN_DT : ℕ) : ℝ) / 2^30 :=
            div_le_div_of_nonneg_right h1 two30_pos.le
    have hcI := const_bounds.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    linarith only [hdt, h2, hcI]
  have hdec : INC_HI_BASE + (((S * (2 * dt_max) + DEN_DT - 1) / DEN_DT : ℕ) : ℤ) <
      ((nmulDn h0.toNat h0.toNat / 25 : ℕ) : ℤ) - shiftUp it1 +
      ((nmulDn (nmulDn d0 d0) tup.1 : ℤ) - 2 * (nmulUp d1 (nmulUp E_UP tup.2) : ℤ)) - EPS_UP :=
    ltInt_spec hok
  have hltR := sval_lt hdec
  conv_rhs at hltR => rw [sval_sub, sval_add, sval_sub, ← nval_eq_sval]
  have hcE := const_bounds.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  linarith only [hinc, hltR, hhsq, hsh, hsp_lo, hcE]

private theorem checkTag4_sound {t d c h : ℝ} {d0 d1 betaHi : ℕ} {c0 c1 h1 : ℤ}
    {it0 it1 kLo nbins step : ℕ}
    (hd : d ∈ Icc (nval d0) (nval d1)) (hc0 : sval c0 ≤ c) (hc1 : c ≤ sval c1)
    (hh1 : h ≤ sval h1) (hh_nn : 0 ≤ h)
    (ht0 : (it0 : ℝ) / 512 ≤ t) (ht1 : t ≤ (it1 : ℝ) / 512) (hit0 : 24345 ≤ it0)
    (hb : SeventhTest.Window.bias 0.027 0.023 d ≤ nval betaHi)
    (hk1 : NMAX ≤ kLo) (hk2 : kLo ≤ MMAX)
    (hok : checkTag4 d0 d1 betaHi c0 h1 it0 it1 kLo nbins step = true) :
    violation t d c h := by
  right; right; right
  unfold checkTag4 at hok
  simp only [bindN_eq] at hok
  set Upre := logisticUp (argUFn d0 d1 betaHi c0 kLo)
  set Upre2 := nmulUp Upre Upre
  set iU2_0 := (Upre2 + 1) / 2
  set pUp0 := phiUp (STEP_Z * kLo)
  set res := loop4 d0 d1 betaHi c0 step nbins kLo pUp0 iU2_0
  have hpU0 : phi ((kLo : ℝ) / 256) ≤ nval pUp0 := by rw [← gridZ_eq']; exact le_phiUp _
  have hloop := loop4_sound step hd hc0 hb nbins kLo pUp0 iU2_0 hk1 hk2 hpU0
  have hleft := left_tail_bounds (kLo := kLo) hd hc0 hb
  have hpDE : nval (phiDn (STEP_Z * res.1)) ≤ phi ((res.1 : ℝ) / 256) := by
    rw [← gridZ_eq']; exact phiDn_le _
  have hright := right_tail_bounds hd hc1 hloop.1 hloop.2.1 hpDE hloop.2.2.2.1
  have hsp := integral_split3 (phi_continuous.mul ((outHigh_cont d c).pow 2))
    ((kLo : ℝ) / 256) ((res.1 : ℝ) / 256)
  set iU2 :=
    if res.1 < MMAX then res.2.2 + nmulUp res.2.1 (mHiUp (STEP_Z * res.1))
    else res.2.2
  have hint : ∫ z in (0:ℝ)..7, phi z * (outHigh d c z)^2 ≤ nval iU2 := by
    by_cases hlt : res.1 < MMAX
    · simp only [iU2, if_pos hlt, nval_add]
      linarith only [hleft.2.2.2.2.1, hloop.2.2.2.2, hright.2.2.2.2.1, hsp]
    · have heq : res.1 = MMAX := le_antisymm hloop.2.1 (le_of_not_gt hlt)
      have h7 : ((res.1 : ℝ) / 256) = 7 := by rw [heq]; unfold MMAX; norm_num
      simp only [iU2, if_neg hlt]
      rw [h7, intervalIntegral.integral_same, add_zero] at hsp
      have hl := hloop.2.2.2.2; rw [h7] at hl
      linarith only [hleft.2.2.2.2.1, hl, hsp]
  have hd0 : 0 ≤ d := (nval_nonneg d0).trans hd.1
  have hI_nn : 0 ≤ ∫ z in (0:ℝ)..7, phi z * (outHigh d c z)^2 :=
    intervalIntegral.integral_nonneg (by norm_num) fun z _ => mul_nonneg (phi_pos z).le (sq_nonneg _)
  have hterm1 : d^2 * (∫ z in (0:ℝ)..7, phi z * (outHigh d c z)^2) ≤ nval (nmulUp (nmulUp d1 d1) iU2) := by
    have hd1sq : d^2 ≤ nval (nmulUp d1 d1) := by
      rw [sq]; exact (mul_le_mul hd.2 hd.2 hd0 (nval_nonneg d1)).trans (le_nmulUp d1 d1)
    exact (mul_le_mul hd1sq hint hI_nn (nval_nonneg _)).trans (le_nmulUp _ _)
  have hbp : avg (bigPrice d c) ≤ sval ((nmulUp (nmulUp d1 d1) iU2 : ℤ) + (E2_UP : ℤ)) := by
    have havg := avg_bigPrice_le d c
    rw [sval_add, ← nval_eq_sval, ← nval_eq_sval]
    have hcE2 := const_bounds.2.2.2.2.2.2.2.2.1
    linarith only [havg, hterm1, hcE2]
  have hh1_nn : 0 ≤ h1 := by
    have : (0 : ℝ) ≤ sval h1 := hh_nn.trans hh1
    unfold sval at this
    have hmul : (0 : ℝ) ≤ (h1 : ℝ) := by
      have h1' := mul_nonneg this two30_pos.le
      rwa [div_mul_cancel₀ _ two30_pos.ne'] at h1'
    exact_mod_cast hmul
  have hh1p : h ≤ nval h1.toNat := by
    have : nval h1.toNat = sval h1 := by unfold nval sval; congr 1; exact_mod_cast Int.toNat_of_nonneg hh1_nn
    linarith
  have hhsq : h^2 / 25 ≤ nval ((nmulUp h1.toNat h1.toNat + 24) / 25) := by
    have h1' : h^2 ≤ nval (nmulUp h1.toNat h1.toNat) := by
      rw [sq]; exact (mul_le_mul hh1p hh1p hh_nn (nval_nonneg _)).trans (le_nmulUp _ _)
    have h2 := nval_le_nat_div_up (nmulUp h1.toNat h1.toNat) 25 24 (by norm_num) rfl
    push_cast at h2; linarith
  have hsh : sval (shiftDn it0) ≤ shift t := by
    have ht0_ge : (47.54 : ℝ) ≤ (it0 : ℝ) / 512 := by
      have : (24345 : ℝ) ≤ (it0 : ℝ) := by exact_mod_cast hit0
      linarith
    exact (shiftDn_le it0).trans (shift_mono ht0_ge ht0)
  set dt_max := max (Int.natAbs (100 * (it0 : ℤ) - 2531840)) (Int.natAbs (100 * (it1 : ℤ) - 2531840))
  have hinc : sval (INC_LO_BASE - (((S * (35 * dt_max) + DEN_DT - 1) / DEN_DT : ℕ) : ℤ)) ≤ incomingLo t := by
    unfold incomingLo
    rw [sval_sub, ← nval_eq_sval]
    have hdt := dt_max_bound ht0 ht1
    have hden_pos : 0 < DEN_DT := by norm_num [DEN_DT]
    have hden_real : (DEN_DT : ℝ) = 51200000 := by norm_num [DEN_DT]
    have h1' := real_le_nat_div_up (S * (35 * dt_max)) DEN_DT hden_pos
    have h2 : 0.035 * ((dt_max : ℝ) / 51200) ≤ nval ((S * (35 * dt_max) + DEN_DT - 1) / DEN_DT) := by
      unfold nval
      calc 0.035 * ((dt_max : ℝ) / 51200)
          = ((S * (35 * dt_max) : ℕ) : ℝ) / (DEN_DT : ℝ) / 2^30 := by
            rw [Nat.cast_mul, Nat.cast_mul, S_real, hden_real]; push_cast; field_simp; ring
        _ ≤ (((S * (35 * dt_max) + DEN_DT - 1) / DEN_DT : ℕ) : ℝ) / 2^30 :=
            div_le_div_of_nonneg_right h1' two30_pos.le
    have hcI := const_bounds.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    linarith only [hdt, h2, hcI]
  have hdec : (((nmulUp h1.toNat h1.toNat + 24) / 25 : ℕ) : ℤ) - shiftDn it0 +
      ((nmulUp (nmulUp d1 d1) iU2 : ℤ) + (E2_UP : ℤ)) + EPS_UP <
      INC_LO_BASE - (((S * (35 * dt_max) + DEN_DT - 1) / DEN_DT : ℕ) : ℤ) :=
    ltInt_spec hok
  have hltR := sval_lt hdec
  rw [sval_add, sval_add, sval_sub, ← nval_eq_sval] at hltR
  have hcE := const_bounds.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  linarith only [hbp, hhsq, hsh, hinc, hltR, hcE]

/-! Master leaf checker and binary partition tree. -/

private def checkLeaf (id0 id1 it0 it1 tag step : ℕ) : Bool :=
  if tag == 7 then
    decide (4758 ≤ id0 ∧ id1 ≤ 4882 ∧ 25269 ≤ it0 ∧ it1 ≤ 25361)
  else
    bindN (HALF_Z * id0) fun d0 =>
    bindN (HALF_Z * id1) fun d1 =>
    bindN (HALF_Z * it0) fun t0 =>
    bindN (HALF_Z * it1) fun t1 =>
    bindZ (B_LO + (d0 : ℤ) - (t1 : ℤ)) fun h0 =>
    bindZ (B_HI + (d1 : ℤ) - (t0 : ℤ)) fun h1 =>
    if tag == 5 then
      decide (55 * (d1 : ℤ) < 100 * h0 ∨ 100 * h1 < 41 * (d0 : ℤ))
    else
      bindN ((it0 * S) / 2560) fun y0_dn =>
      bindN ((it1 * S + 2559) / 2560) fun y1_up =>
      bindZ ((((it0 * it0 * S) / DEN_SQ50 : ℕ) : ℤ) - S_HI_SQ50_UP) fun a_lo =>
      bindZ ((((it1 * it1 * S + DEN_SQ50 - 1) / DEN_SQ50 : ℕ) : ℤ) - S_LO_SQ50_DN) fun a_hi =>
      bindN (mHiUp y0_dn) fun mh =>
      bindN (mLoDn y1_up) fun ml =>
      if decide (0 < d0 ∧ 0 < mh ∧ 0 < ml ∧ 0 ≤ a_lo ∧ 24345 ≤ it0) then
        bindN (ndivDn MS_LO mh - expNegUp a_lo.toNat) fun r_lo =>
        bindN (ndivUp MS_HI ml) fun r_hi =>
        if decide (S ≤ r_lo ∧ S ≤ r_hi) then
          bindZ (a_lo + log1pDn (r_lo - S)) fun lr0 =>
          bindZ (a_hi + log1pUp (r_hi - S)) fun lr1 =>
          if decide (0 ≤ lr0 ∧ 0 ≤ lr1) then
            bindZ (((d0 / 2 : ℕ) : ℤ) - (ndivUp lr1.toNat d0 : ℤ)) fun c0 =>
            bindZ (((d1 / 2 : ℕ) : ℤ) - (ndivDn lr0.toNat d1 : ℤ)) fun c1 =>
            if tag == 6 then
              decide (c1 < C_MIN ∨ 38 * (d1 : ℤ) < 100 * c0)
            else
              bindZ (max c0 C_MIN) fun c0_eff =>
              bindZ (min c1 ((38 * (d1 : ℤ) + 99) / 100)) fun c1_eff =>
              if decide (c1_eff < c0_eff) then true
              else
                bindN ((27 * d1 + 999) / 1000) fun u_bias =>
                if decide (u_bias < S ∧ 0 < step) then
                  bindN (biasUp d1) fun beta_hi =>
                  let hw := if 16 ≤ step then 224 else 256
                  bindN ((c0_eff.toNat * NMAX) / S) fun c0_k =>
                  bindN ((c1_eff.toNat * NMAX) / S) fun c1_k =>
                  bindN (if hw < c0_k then max NMAX (((c0_k - hw) / step) * step) else NMAX) fun k_lo =>
                  bindN (min MMAX (((c1_k + hw + step) / step) * step)) fun k_hi_raw =>
                  bindN (if k_lo < k_hi_raw then (k_hi_raw - k_lo + step - 1) / step else 1) fun nbins =>
                  if decide (NMAX ≤ k_lo ∧ k_lo ≤ MMAX) then
                    if tag == 1 then checkTag1 d0 d1 beta_hi c0_eff c1_eff h1 k_lo nbins step
                    else if tag == 2 then checkTag2 d0 d1 beta_hi c0_eff c1_eff h0 k_lo nbins step
                    else if tag == 3 then checkTag3 d0 d1 beta_hi c0_eff c1_eff h0 it0 it1 k_lo nbins step
                    else if tag == 4 then checkTag4 d0 d1 beta_hi c0_eff h1 it0 it1 k_lo nbins step
                    else false
                  else false
                else false
          else false
        else false
      else false

private theorem checkLeaf_sound {s t B d : ℝ} {id0 id1 it0 it1 tag step : ℕ}
    (hs : s ∈ Icc (40.36884:ℝ) 40.37449)
    (hB : B ∈ Icc (44.57489:ℝ) 44.60836)
    (hd_box : d ∈ Icc ((id0 : ℝ) / 512) ((id1 : ℝ) / 512))
    (ht_box : t ∈ Icc ((it0 : ℝ) / 512) ((it1 : ℝ) / 512))
    (hh : B + d - t ∈ Icc (0.41 * d) (0.55 * d))
    (hc : crossing s t d ∈ Icc (2.6:ℝ) (0.38 * d))
    (hmiss : missed d t)
    (hok : checkLeaf id0 id1 it0 it1 tag step = true) :
    violation t d (crossing s t d) (B + d - t) := by
  unfold checkLeaf at hok
  simp only [bindN_eq, bindZ_eq] at hok
  by_cases htag7 : tag = 7
  · subst htag7; simp only [beq_self_eq_true, ↓reduceIte, decide_eq_true_eq] at hok
    exfalso
    rcases hmiss with hmd | hmt
    · apply hmd; constructor
      · have : (4758 : ℝ) ≤ (id0 : ℝ) := by exact_mod_cast hok.1
        linarith [hd_box.1]
      · have : (id1 : ℝ) ≤ (4882 : ℝ) := by exact_mod_cast hok.2.1
        linarith [hd_box.2]
    · apply hmt; constructor
      · have : (25269 : ℝ) ≤ (it0 : ℝ) := by exact_mod_cast hok.2.2.1
        linarith [ht_box.1]
      · have : (it1 : ℝ) ≤ (25361 : ℝ) := by exact_mod_cast hok.2.2.2
        linarith [ht_box.2]
  · simp only [beq_iff_eq, htag7, ↓reduceIte] at hok
    set d0 := HALF_Z * id0; set d1 := HALF_Z * id1
    set t0 := HALF_Z * it0; set t1 := HALF_Z * it1
    set h0 : ℤ := B_LO + (d0 : ℤ) - (t1 : ℤ)
    set h1 : ℤ := B_HI + (d1 : ℤ) - (t0 : ℤ)
    have hd : d ∈ Icc (nval d0) (nval d1) := by
      rw [gridHalf_eq', gridHalf_eq']; exact hd_box
    have ht_n : t ∈ Icc (nval t0) (nval t1) := by
      rw [gridHalf_eq', gridHalf_eq']; exact ht_box
    have hh0 : sval h0 ≤ B + d - t := by
      unfold h0; rw [sval_sub, sval_add, ← nval_eq_sval, ← nval_eq_sval]
      linarith [const_bounds.2.2.2.2.1, hB.1, hd.1, ht_n.2]
    have hh1 : B + d - t ≤ sval h1 := by
      unfold h1; rw [sval_sub, sval_add, ← nval_eq_sval, ← nval_eq_sval]
      linarith [const_bounds.2.2.2.2.2.1, hB.2, hd.2, ht_n.1]
    by_cases htag5 : tag = 5
    · subst htag5; simp only [↓reduceIte, decide_eq_true_eq] at hok
      exfalso
      rcases hok with hgt | hlt
      · have hR := sval_lt hgt
        rw [sval_mul_int, sval_mul_int, ← nval_eq_sval] at hR
        push_cast at hR; linarith [hh0, hh.2, hd.2]
      · have hR := sval_lt hlt
        rw [sval_mul_int, sval_mul_int, ← nval_eq_sval] at hR
        push_cast at hR; linarith [hh1, hh.1, hd.1]
    · simp only [htag5, ↓reduceIte] at hok
      set y0_dn := (it0 * S) / 2560
      set y1_up := (it1 * S + 2559) / 2560
      set a_lo : ℤ := (((it0 * it0 * S) / DEN_SQ50 : ℕ) : ℤ) - S_HI_SQ50_UP
      set a_hi : ℤ := (((it1 * it1 * S + DEN_SQ50 - 1) / DEN_SQ50 : ℕ) : ℤ) - S_LO_SQ50_DN
      set mh := mHiUp y0_dn
      set ml := mLoDn y1_up
      by_cases hcond1 : 0 < d0 ∧ 0 < mh ∧ 0 < ml ∧ 0 ≤ a_lo ∧ 24345 ≤ it0
      swap; · simp only [decide_eq_false hcond1, Bool.false_eq_true, ↓reduceIte] at hok
      simp only [decide_eq_true hcond1, ↓reduceIte] at hok
      have hit0 : 24345 ≤ it0 := hcond1.2.2.2.2
      set r_lo := ndivDn MS_LO mh - expNegUp a_lo.toNat
      set r_hi := ndivUp MS_HI ml
      by_cases hcond2 : S ≤ r_lo ∧ S ≤ r_hi
      swap; · simp only [decide_eq_false hcond2, Bool.false_eq_true, ↓reduceIte] at hok
      simp only [decide_eq_true hcond2, ↓reduceIte] at hok
      set lr0 : ℤ := a_lo + log1pDn (r_lo - S)
      set lr1 : ℤ := a_hi + log1pUp (r_hi - S)
      by_cases hcond3 : 0 ≤ lr0 ∧ 0 ≤ lr1
      swap; · simp only [decide_eq_false hcond3, Bool.false_eq_true, ↓reduceIte] at hok
      simp only [decide_eq_true hcond3, ↓reduceIte] at hok
      have hlr := logRatio_box_bounds hs ht_box.1 ht_box.2 hit0 hcond1.2.1 hcond1.2.2.1
        hcond1.2.2.2.1 hcond2.1 hcond2.2
      set c0 : ℤ := ((d0 / 2 : ℕ) : ℤ) - (ndivUp lr1.toNat d0 : ℤ)
      set c1 : ℤ := ((d1 / 2 : ℕ) : ℤ) - (ndivDn lr0.toNat d1 : ℤ)
      have hd0_pos : 0 < nval d0 := div_pos (Nat.cast_pos.mpr hcond1.1) two30_pos
      have hd_pos : 0 < d := hd0_pos.trans_le hd.1
      have hd1_nat : 0 < d1 := by
        have : nval d0 ≤ nval d1 := hd.1.trans hd.2
        unfold nval at this
        have : (d0 : ℝ) ≤ (d1 : ℝ) := (div_le_div_iff_of_pos_right two30_pos).mp this
        have : d0 ≤ d1 := by exact_mod_cast this
        omega
      have hlr0_eq : nval lr0.toNat = sval lr0 := by
        unfold nval sval; congr 1; exact_mod_cast Int.toNat_of_nonneg hcond3.1
      have hlr1_eq : nval lr1.toNat = sval lr1 := by
        unfold nval sval; congr 1; exact_mod_cast Int.toNat_of_nonneg hcond3.2
      have hlr0_nn : 0 ≤ sval lr0 := by rw [← hlr0_eq]; exact nval_nonneg _
      have hlr1_nn : 0 ≤ sval lr1 := by rw [← hlr1_eq]; exact nval_nonneg _
      have hc0 : sval c0 ≤ crossing s t d := by
        unfold crossing c0
        rw [show Real.log (survival s / survival t - 1) = logRatio s t from rfl]
        rw [sval_sub, ← nval_eq_sval, ← nval_eq_sval, nval_half_even]
        have hdiv : logRatio s t / d ≤ nval (ndivUp lr1.toNat d0) := by
          have h1 := div_le_div₀ hlr1_nn hlr.2 hd0_pos hd.1
          rw [← hlr1_eq] at h1
          exact h1.trans (le_ndivUp lr1.toNat hcond1.1)
        linarith only [hd.1, hdiv]
      have hc1 : crossing s t d ≤ sval c1 := by
        unfold crossing c1
        rw [show Real.log (survival s / survival t - 1) = logRatio s t from rfl]
        rw [sval_sub, ← nval_eq_sval, ← nval_eq_sval, nval_half_even]
        have hdiv : nval (ndivDn lr0.toNat d1) ≤ logRatio s t / d := by
          have h1 : nval (ndivDn lr0.toNat d1) ≤ sval lr0 / nval d1 := by
            have := ndivDn_le lr0.toNat hd1_nat; rwa [hlr0_eq] at this
          exact h1.trans (div_le_div₀ (hlr0_nn.trans hlr.1) hlr.1 hd_pos hd.2)
        linarith only [hd.2, hdiv]
      by_cases htag6 : tag = 6
      · subst htag6; simp only [↓reduceIte, decide_eq_true_eq] at hok
        exfalso
        rcases hok with hlt | hgt
        · have hR := sval_lt hlt
          linarith [hc1, hc.1, const_bounds.2.2.2.2.2.2.1]
        · have hR := sval_lt hgt
          rw [sval_mul_int, sval_mul_int, ← nval_eq_sval] at hR
          push_cast at hR; linarith [hc0, hc.2, hd.2]
      · simp only [htag6, ↓reduceIte] at hok
        set c0_eff : ℤ := max c0 C_MIN
        set c1_eff : ℤ := min c1 ((38 * (d1 : ℤ) + 99) / 100)
        have hc0_eff : sval c0_eff ≤ crossing s t d := by
          unfold c0_eff; rw [sval_max]
          exact max_le hc0 (const_bounds.2.2.2.2.2.2.1.trans hc.1)
        have hc1_eff : crossing s t d ≤ sval c1_eff := by
          unfold c1_eff; rw [sval_min]
          refine le_min hc1 ?_
          have h1' := int_le_ediv_up (38 * (d1 : ℤ)) (by norm_num : (0:ℤ) < 100)
          rw [show (38 * (d1 : ℤ) + 100 - 1 : ℤ) = 38 * (d1 : ℤ) + 99 by omega] at h1'
          have h2 : 0.38 * nval d1 ≤ sval ((38 * (d1 : ℤ) + 99) / 100) := by
            unfold sval nval
            have := div_le_div_of_nonneg_right h1' two30_pos.le
            rw [Int.cast_mul] at this; push_cast at this; linarith
          linarith [hc.2, hd.2]
        by_cases hempty : c1_eff < c0_eff
        · exfalso; linarith [sval_lt hempty, hc0_eff, hc1_eff]
        simp only [decide_eq_false hempty, Bool.false_eq_true, ↓reduceIte] at hok
        set u_bias := (27 * d1 + 999) / 1000
        by_cases hcond4 : u_bias < S ∧ 0 < step
        swap; · simp only [decide_eq_false hcond4, Bool.false_eq_true, ↓reduceIte] at hok
        simp only [decide_eq_true hcond4, ↓reduceIte] at hok
        have hbias : SeventhTest.Window.bias 0.027 0.023 d ≤ nval (biasUp d1) :=
          le_biasUp hd.2 hcond4.1
        set hw := if 16 ≤ step then 224 else 256
        set c0_k := (c0_eff.toNat * NMAX) / S
        set c1_k := (c1_eff.toNat * NMAX) / S
        set k_lo := if hw < c0_k then max NMAX (((c0_k - hw) / step) * step) else NMAX
        set k_hi_raw := min MMAX (((c1_k + hw + step) / step) * step)
        set nbins := if k_lo < k_hi_raw then (k_hi_raw - k_lo + step - 1) / step else 1
        by_cases hcond5 : NMAX ≤ k_lo ∧ k_lo ≤ MMAX
        swap; · simp only [decide_eq_false hcond5, Bool.false_eq_true, ↓reduceIte] at hok
        simp only [decide_eq_true hcond5, ↓reduceIte] at hok
        have hh_nn : 0 ≤ B + d - t := by linarith [hh.1, hd_pos]
        by_cases htag1 : tag = 1
        · subst htag1; simp only [↓reduceIte] at hok
          exact checkTag1_sound hd hc0_eff hc1_eff hh1 hbias hcond5.1 hcond5.2 hok
        · simp only [htag1, ↓reduceIte] at hok
          by_cases htag2 : tag = 2
          · subst htag2; simp only [↓reduceIte] at hok
            exact checkTag2_sound hd hc0_eff hc1_eff hh0 hbias hcond5.1 hcond5.2 hok
          · simp only [htag2, ↓reduceIte] at hok
            by_cases htag3 : tag = 3
            · subst htag3; simp only [↓reduceIte] at hok
              exact checkTag3_sound hd hc0_eff hc1_eff hh0 hh_nn ht_box.1 ht_box.2 hit0 hbias hcond5.1 hcond5.2 hok
            · simp only [htag3, ↓reduceIte] at hok
              by_cases htag4 : tag = 4
              · subst htag4; simp only [↓reduceIte] at hok
                exact checkTag4_sound hd hc0_eff hc1_eff hh1 hh_nn ht_box.1 ht_box.2 hit0 hbias hcond5.1 hcond5.2 hok
              · simp only [htag4, ↓reduceIte, Bool.false_eq_true] at hok

private inductive Tree
  | leaf (tag step : ℕ)
  | splitD (m : ℕ) (l r : Tree)
  | splitT (m : ℕ) (l r : Tree)

private def checkTree (id0 id1 it0 it1 : ℕ) : Tree → Bool
  | .leaf tag step => checkLeaf id0 id1 it0 it1 tag step
  | .splitD m l r => checkTree id0 m it0 it1 l && checkTree m id1 it0 it1 r
  | .splitT m l r => checkTree id0 id1 it0 m l && checkTree id0 id1 m it1 r

private theorem checkTree_sound {s t B d : ℝ}
    (hs : s ∈ Icc (40.36884:ℝ) 40.37449)
    (hB : B ∈ Icc (44.57489:ℝ) 44.60836)
    (hh : B + d - t ∈ Icc (0.41 * d) (0.55 * d))
    (hc : crossing s t d ∈ Icc (2.6:ℝ) (0.38 * d))
    (hmiss : missed d t) :
    ∀ (tr : Tree) (id0 id1 it0 it1 : ℕ),
      d ∈ Icc ((id0 : ℝ) / 512) ((id1 : ℝ) / 512) →
      t ∈ Icc ((it0 : ℝ) / 512) ((it1 : ℝ) / 512) →
      checkTree id0 id1 it0 it1 tr = true →
      violation t d (crossing s t d) (B + d - t)
  | .leaf tag step, id0, id1, it0, it1, hd_box, ht_box, hok =>
      checkLeaf_sound hs hB hd_box ht_box hh hc hmiss hok
  | .splitD m l r, id0, id1, it0, it1, hd_box, ht_box, hok => by
      simp only [checkTree, Bool.and_eq_true] at hok
      rcases le_total d ((m : ℝ) / 512) with hle | hge
      · exact checkTree_sound hs hB hh hc hmiss l id0 m it0 it1 ⟨hd_box.1, hle⟩ ht_box hok.1
      · exact checkTree_sound hs hB hh hc hmiss r m id1 it0 it1 ⟨hge, hd_box.2⟩ ht_box hok.2
  | .splitT m l r, id0, id1, it0, it1, hd_box, ht_box, hok => by
      simp only [checkTree, Bool.and_eq_true] at hok
      rcases le_total t ((m : ℝ) / 512) with hle | hge
      · exact checkTree_sound hs hB hh hc hmiss l id0 id1 it0 m hd_box ⟨ht_box.1, hle⟩ hok.1
      · exact checkTree_sound hs hB hh hc hmiss r id0 id1 m it1 hd_box ⟨hge, ht_box.2⟩ hok.2

private theorem checkTree_splitD {id0 m id1 it0 it1 : ℕ} {l r : Tree}
    (hl : checkTree id0 m it0 it1 l = true) (hr : checkTree m id1 it0 it1 r = true) :
    checkTree id0 id1 it0 it1 (.splitD m l r) = true := by
  simp only [checkTree, hl, hr, Bool.and_self]

private theorem checkTree_splitT {id0 id1 it0 m it1 : ℕ} {l r : Tree}
    (hl : checkTree id0 id1 it0 m l = true) (hr : checkTree id0 id1 m it1 r = true) :
    checkTree id0 id1 it0 it1 (.splitT m l r) = true := by
  simp only [checkTree, hl, hr, Bool.and_self]

private def tree_0 : Tree := (.splitT 24576 (.splitD 4529 (.leaf 5 64) (.leaf 5 64)) (.splitD 4529 (.leaf 3 64) (.leaf 3 64)))
private theorem chunk_0 : checkTree 4300 4758 24345 24807 tree_0 = true := by decide +kernel

private def tree_1 : Tree := (.splitD 4529 (.leaf 3 16) (.leaf 3 64))
private theorem chunk_1 : checkTree 4300 4758 24807 25038 tree_1 = true := by decide +kernel

private def tree_2 : Tree := (.leaf 1 32)
private theorem chunk_2 : checkTree 4300 4529 25038 25269 tree_2 = true := by decide +kernel

private def tree_3 : Tree := (.splitD 4643 (.splitT 25095 (.leaf 3 64) (.leaf 3 16)) (.leaf 3 64))
private theorem chunk_3 : checkTree 4529 4758 25038 25153 tree_3 = true := by decide +kernel

private def tree_4 : Tree := (.splitT 25211 (.splitD 4586 (.leaf 1 32) (.leaf 1 16)) (.leaf 1 16))
private theorem chunk_4 : checkTree 4529 4643 25153 25269 tree_4 = true := by decide +kernel

private def tree_5 : Tree := (.splitD 4700 (.splitT 25182 (.leaf 3 64) (.splitD 4671 (.leaf 3 32) (.leaf 3 32))) (.leaf 3 16))
private theorem chunk_5 : checkTree 4643 4758 25153 25211 tree_5 = true := by decide +kernel

private def tree_6 : Tree := (.splitT 25240 (.splitD 4671 (.leaf 1 16) (.leaf 1 8)) (.splitD 4671 (.leaf 1 16) (.leaf 1 16)))
private theorem chunk_6 : checkTree 4643 4700 25211 25269 tree_6 = true := by decide +kernel

private def tree_7 : Tree := (.splitT 25240 (.splitD 4714 (.leaf 3 8) (.leaf 3 16)) (.splitD 4714 (.leaf 1 8) (.splitT 25254 (.splitD 4721 (.leaf 1 8) (.leaf 1 8)) (.leaf 1 8))))
private theorem chunk_7 : checkTree 4700 4729 25211 25269 tree_7 = true := by decide +kernel

private def tree_8 : Tree := (.leaf 3 8)
private theorem chunk_8 : checkTree 4729 4758 25211 25240 tree_8 = true := by decide +kernel

private def tree_9 : Tree := (.splitT 25254 (.splitD 4736 (.leaf 3 8) (.leaf 3 8)) (.splitT 25261 (.splitD 4736 (.leaf 1 8) (.leaf 1 4)) (.splitD 4736 (.leaf 1 8) (.leaf 1 4))))
private theorem chunk_9 : checkTree 4729 4743 25240 25269 tree_9 = true := by decide +kernel

private def tree_10 : Tree := (.leaf 3 8)
private theorem chunk_10 : checkTree 4743 4758 25240 25254 tree_10 = true := by decide +kernel

private def tree_11 : Tree := (.splitT 25261 (.leaf 3 4) (.leaf 1 2))
private theorem chunk_11 : checkTree 4743 4750 25254 25269 tree_11 = true := by decide +kernel

private def tree_12 : Tree := (.leaf 3 4)
private theorem chunk_12 : checkTree 4750 4758 25254 25261 tree_12 = true := by decide +kernel

private def tree_13 : Tree := (.splitT 25265 (.leaf 3 2) (.leaf 1 2))
private theorem chunk_13 : checkTree 4750 4754 25261 25269 tree_13 = true := by decide +kernel

private def tree_14 : Tree := (.leaf 3 4)
private theorem chunk_14 : checkTree 4754 4758 25261 25265 tree_14 = true := by decide +kernel

private def tree_15 : Tree := (.leaf 1 1)
private theorem chunk_15 : checkTree 4754 4756 25265 25269 tree_15 = true := by decide +kernel

private def tree_16 : Tree := (.splitT 25267 (.leaf 3 4) (.splitD 4757 (.leaf 3 1) (.leaf 3 1)))
private theorem chunk_16 : checkTree 4756 4758 25265 25269 tree_16 = true := by decide +kernel

private def tree_17 : Tree := (.leaf 5 64)
private theorem chunk_17 : checkTree 4758 4882 24345 24807 tree_17 = true := by decide +kernel

private def tree_18 : Tree := (.leaf 3 64)
private theorem chunk_18 : checkTree 4758 4882 24807 25038 tree_18 = true := by decide +kernel

private def tree_19 : Tree := (.leaf 3 64)
private theorem chunk_19 : checkTree 4758 4882 25038 25153 tree_19 = true := by decide +kernel

private def tree_20 : Tree := (.leaf 3 64)
private theorem chunk_20 : checkTree 4758 4820 25153 25211 tree_20 = true := by decide +kernel

private def tree_21 : Tree := (.leaf 3 16)
private theorem chunk_21 : checkTree 4758 4789 25211 25240 tree_21 = true := by decide +kernel

private def tree_22 : Tree := (.leaf 3 8)
private theorem chunk_22 : checkTree 4758 4773 25240 25254 tree_22 = true := by decide +kernel

private def tree_23 : Tree := (.leaf 3 8)
private theorem chunk_23 : checkTree 4758 4765 25254 25261 tree_23 = true := by decide +kernel

private def tree_24 : Tree := (.leaf 3 2)
private theorem chunk_24 : checkTree 4758 4765 25261 25265 tree_24 = true := by decide +kernel

private def tree_25 : Tree := (.splitT 25267 (.leaf 3 2) (.splitD 4759 (.leaf 3 2) (.leaf 3 1)))
private theorem chunk_25 : checkTree 4758 4761 25265 25269 tree_25 = true := by decide +kernel

private def tree_26 : Tree := (.splitD 4763 (.leaf 3 1) (.leaf 3 2))
private theorem chunk_26 : checkTree 4761 4765 25265 25269 tree_26 = true := by decide +kernel

private def tree_27 : Tree := (.splitT 25261 (.leaf 3 8) (.splitD 4769 (.splitT 25265 (.leaf 3 8) (.splitD 4767 (.leaf 3 2) (.leaf 3 2))) (.splitT 25265 (.leaf 3 8) (.leaf 3 2))))
private theorem chunk_27 : checkTree 4765 4773 25254 25269 tree_27 = true := by decide +kernel

private def tree_28 : Tree := (.splitT 25254 (.leaf 3 16) (.splitD 4781 (.splitT 25261 (.leaf 3 8) (.splitD 4777 (.leaf 3 2) (.leaf 3 4))) (.splitT 25261 (.leaf 3 16) (.leaf 3 2))))
private theorem chunk_28 : checkTree 4773 4789 25240 25269 tree_28 = true := by decide +kernel

private def tree_29 : Tree := (.splitT 25240 (.leaf 3 32) (.splitD 4804 (.splitT 25254 (.leaf 3 16) (.splitD 4796 (.leaf 3 4) (.leaf 3 8))) (.splitT 25254 (.leaf 3 32) (.splitD 4812 (.leaf 3 8) (.leaf 3 16)))))
private theorem chunk_29 : checkTree 4789 4820 25211 25269 tree_29 = true := by decide +kernel

private def tree_30 : Tree := (.splitT 25211 (.leaf 3 64) (.splitD 4851 (.splitT 25240 (.leaf 3 64) (.splitD 4835 (.leaf 3 8) (.leaf 3 16))) (.leaf 3 16)))
private theorem chunk_30 : checkTree 4820 4882 25153 25269 tree_30 = true := by decide +kernel

private def tree_31 : Tree := (.splitD 5545 (.splitT 24807 (.splitD 5213 (.leaf 5 64) (.leaf 5 64)) (.splitD 5213 (.splitT 25038 (.splitD 5047 (.leaf 2 64) (.leaf 2 64)) (.splitD 5047 (.splitT 25153 (.leaf 3 64) (.splitD 4964 (.leaf 3 16) (.leaf 3 64))) (.leaf 2 64))) (.splitT 25038 (.splitD 5379 (.leaf 5 64) (.leaf 5 64)) (.splitD 5379 (.leaf 2 64) (.leaf 2 64))))) (.splitT 24807 (.leaf 5 64) (.splitD 5876 (.splitT 25038 (.leaf 5 64) (.splitD 5710 (.leaf 2 64) (.leaf 5 64))) (.leaf 5 64))))
private theorem chunk_31 : checkTree 4882 6208 24345 25269 tree_31 = true := by decide +kernel

private def tree_32 : Tree := (.leaf 6 64)
private theorem chunk_32 : checkTree 4300 4529 25269 25361 tree_32 = true := by decide +kernel

private def tree_33 : Tree := (.leaf 1 32)
private theorem chunk_33 : checkTree 4529 4643 25269 25361 tree_33 = true := by decide +kernel

private def tree_34 : Tree := (.splitT 25315 (.leaf 1 16) (.leaf 1 16))
private theorem chunk_34 : checkTree 4643 4700 25269 25361 tree_34 = true := by decide +kernel

private def tree_35 : Tree := (.leaf 1 8)
private theorem chunk_35 : checkTree 4700 4729 25269 25315 tree_35 = true := by decide +kernel

private def tree_36 : Tree := (.splitT 25280 (.splitD 4736 (.leaf 1 8) (.leaf 1 4)) (.leaf 1 8))
private theorem chunk_36 : checkTree 4729 4743 25269 25292 tree_36 = true := by decide +kernel

private def tree_37 : Tree := (.leaf 1 4)
private theorem chunk_37 : checkTree 4743 4750 25269 25280 tree_37 = true := by decide +kernel

private def tree_38 : Tree := (.leaf 1 2)
private theorem chunk_38 : checkTree 4750 4754 25269 25274 tree_38 = true := by decide +kernel

private def tree_39 : Tree := (.splitD 4756 (.leaf 1 2) (.leaf 1 1))
private theorem chunk_39 : checkTree 4754 4758 25269 25271 tree_39 = true := by decide +kernel

private def tree_40 : Tree := (.splitD 4756 (.leaf 1 2) (.leaf 1 1))
private theorem chunk_40 : checkTree 4754 4758 25271 25274 tree_40 = true := by decide +kernel

private def tree_41 : Tree := (.splitD 4754 (.leaf 1 2) (.splitT 25277 (.splitD 4756 (.leaf 1 2) (.leaf 1 2)) (.leaf 1 2)))
private theorem chunk_41 : checkTree 4750 4758 25274 25280 tree_41 = true := by decide +kernel

private def tree_42 : Tree := (.splitD 4750 (.leaf 1 4) (.leaf 1 2))
private theorem chunk_42 : checkTree 4743 4758 25280 25292 tree_42 = true := by decide +kernel

private def tree_43 : Tree := (.splitD 4743 (.leaf 1 8) (.splitT 25303 (.splitD 4750 (.leaf 1 8) (.leaf 1 4)) (.splitD 4750 (.leaf 1 8) (.leaf 1 4))))
private theorem chunk_43 : checkTree 4729 4758 25292 25315 tree_43 = true := by decide +kernel

private def tree_44 : Tree := (.splitD 4729 (.leaf 1 16) (.splitT 25338 (.splitD 4743 (.leaf 1 8) (.leaf 1 8)) (.leaf 1 8)))
private theorem chunk_44 : checkTree 4700 4758 25315 25361 tree_44 = true := by decide +kernel

private def tree_45 : Tree := (.leaf 7 64)
private theorem chunk_45 : checkTree 4758 4882 25269 25361 tree_45 = true := by decide +kernel

private def tree_46 : Tree := (.splitD 4923 (.splitT 25292 (.splitD 4902 (.leaf 2 16) (.leaf 2 16)) (.splitD 4902 (.leaf 2 8) (.leaf 2 16))) (.leaf 2 32))
private theorem chunk_46 : checkTree 4882 4964 25269 25315 tree_46 = true := by decide +kernel

private def tree_47 : Tree := (.splitD 4902 (.splitT 25326 (.leaf 2 8) (.splitD 4892 (.splitT 25332 (.leaf 2 8) (.splitD 4887 (.leaf 2 4) (.leaf 2 8))) (.leaf 2 8))) (.leaf 2 16))
private theorem chunk_47 : checkTree 4882 4923 25315 25338 tree_47 = true := by decide +kernel

private def tree_48 : Tree := (.splitD 4892 (.splitT 25343 (.splitD 4887 (.leaf 2 4) (.leaf 2 8)) (.splitD 4887 (.leaf 2 4) (.leaf 2 4))) (.leaf 2 8))
private theorem chunk_48 : checkTree 4882 4902 25338 25349 tree_48 = true := by decide +kernel

private def tree_49 : Tree := (.splitD 4892 (.splitT 25355 (.splitD 4887 (.leaf 2 2) (.leaf 2 4)) (.splitD 4887 (.leaf 2 2) (.leaf 2 4))) (.splitT 25355 (.leaf 2 8) (.splitD 4897 (.leaf 2 4) (.leaf 2 8))))
private theorem chunk_49 : checkTree 4882 4902 25349 25361 tree_49 = true := by decide +kernel

private def tree_50 : Tree := (.leaf 2 8)
private theorem chunk_50 : checkTree 4902 4923 25338 25361 tree_50 = true := by decide +kernel

private def tree_51 : Tree := (.leaf 2 16)
private theorem chunk_51 : checkTree 4923 4964 25315 25361 tree_51 = true := by decide +kernel

private def tree_52 : Tree := (.leaf 2 32)
private theorem chunk_52 : checkTree 4964 5047 25269 25361 tree_52 = true := by decide +kernel

private def tree_53 : Tree := (.leaf 2 64)
private theorem chunk_53 : checkTree 5047 5213 25269 25361 tree_53 = true := by decide +kernel

private def tree_54 : Tree := (.splitD 5379 (.leaf 2 64) (.leaf 2 64))
private theorem chunk_54 : checkTree 5213 5545 25269 25361 tree_54 = true := by decide +kernel

private def tree_55 : Tree := (.splitD 5876 (.splitD 5710 (.leaf 2 64) (.leaf 2 64)) (.splitD 6042 (.leaf 5 64) (.leaf 5 64)))
private theorem chunk_55 : checkTree 5545 6208 25269 25361 tree_55 = true := by decide +kernel

private def tree_56 : Tree := (.splitT 26112 (.splitT 25736 (.splitD 4529 (.leaf 6 64) (.splitT 25548 (.splitD 4643 (.leaf 1 32) (.splitT 25454 (.splitD 4700 (.leaf 1 32) (.splitT 25407 (.splitD 4729 (.leaf 1 16) (.leaf 1 8)) (.leaf 1 16))) (.splitD 4700 (.leaf 1 32) (.leaf 4 16)))) (.leaf 4 16))) (.splitD 4529 (.leaf 5 64) (.leaf 4 64))) (.leaf 5 64))
private theorem chunk_56 : checkTree 4300 4758 25361 26863 tree_56 = true := by decide +kernel

private def tree_57 : Tree := (.splitT 25407 (.splitD 4789 (.splitT 25384 (.splitD 4773 (.leaf 4 8) (.splitT 25372 (.leaf 4 8) (.leaf 4 16))) (.leaf 4 16)) (.splitT 25384 (.splitD 4804 (.splitT 25372 (.leaf 4 8) (.leaf 4 16)) (.splitT 25372 (.splitD 4812 (.leaf 4 8) (.leaf 4 8)) (.leaf 4 16))) (.leaf 4 16))) (.splitD 4789 (.leaf 4 16) (.leaf 4 32)))
private theorem chunk_57 : checkTree 4758 4820 25361 25454 tree_57 = true := by decide +kernel

private def tree_58 : Tree := (.splitT 25384 (.splitD 4835 (.splitT 25372 (.splitD 4827 (.leaf 4 8) (.leaf 4 8)) (.leaf 4 16)) (.splitT 25372 (.splitD 4843 (.leaf 4 8) (.leaf 4 4)) (.leaf 4 16))) (.leaf 4 16))
private theorem chunk_58 : checkTree 4820 4851 25361 25407 tree_58 = true := by decide +kernel

private def tree_59 : Tree := (.splitT 25372 (.splitD 4858 (.leaf 4 4) (.leaf 4 2)) (.leaf 4 8))
private theorem chunk_59 : checkTree 4851 4866 25361 25384 tree_59 = true := by decide +kernel

private def tree_60 : Tree := (.splitT 25366 (.splitD 4870 (.leaf 4 4) (.leaf 4 2)) (.leaf 4 8))
private theorem chunk_60 : checkTree 4866 4874 25361 25372 tree_60 = true := by decide +kernel

private def tree_61 : Tree := (.splitT 25366 (.splitD 4878 (.leaf 4 2) (.splitT 25363 (.splitD 4880 (.leaf 4 2) (.leaf 4 2)) (.leaf 4 4))) (.leaf 4 4))
private theorem chunk_61 : checkTree 4874 4882 25361 25372 tree_61 = true := by decide +kernel

private def tree_62 : Tree := (.leaf 4 8)
private theorem chunk_62 : checkTree 4866 4882 25372 25384 tree_62 = true := by decide +kernel

private def tree_63 : Tree := (.leaf 4 8)
private theorem chunk_63 : checkTree 4851 4882 25384 25407 tree_63 = true := by decide +kernel

private def tree_64 : Tree := (.splitD 4851 (.leaf 4 32) (.leaf 4 32))
private theorem chunk_64 : checkTree 4820 4882 25407 25454 tree_64 = true := by decide +kernel

private def tree_65 : Tree := (.splitD 4820 (.leaf 4 32) (.leaf 4 32))
private theorem chunk_65 : checkTree 4758 4882 25454 25548 tree_65 = true := by decide +kernel

private def tree_66 : Tree := (.leaf 4 32)
private theorem chunk_66 : checkTree 4758 4882 25548 25736 tree_66 = true := by decide +kernel

private def tree_67 : Tree := (.leaf 4 64)
private theorem chunk_67 : checkTree 4758 4882 25736 26112 tree_67 = true := by decide +kernel

private def tree_68 : Tree := (.splitT 25366 (.splitD 4887 (.splitD 4884 (.splitT 25363 (.leaf 2 2) (.leaf 4 4)) (.leaf 2 2)) (.leaf 2 2)) (.splitD 4887 (.leaf 4 4) (.leaf 4 4)))
private theorem chunk_68 : checkTree 4882 4892 25361 25372 tree_68 = true := by decide +kernel

private def tree_69 : Tree := (.splitT 25366 (.splitD 4897 (.leaf 2 4) (.leaf 2 8)) (.splitD 4897 (.leaf 2 4) (.leaf 2 8)))
private theorem chunk_69 : checkTree 4892 4902 25361 25372 tree_69 = true := by decide +kernel

private def tree_70 : Tree := (.splitD 4892 (.leaf 4 8) (.splitT 25378 (.splitD 4897 (.leaf 4 8) (.leaf 4 8)) (.leaf 4 16)))
private theorem chunk_70 : checkTree 4882 4902 25372 25384 tree_70 = true := by decide +kernel

private def tree_71 : Tree := (.splitT 25372 (.leaf 2 8) (.splitD 4912 (.splitT 25378 (.leaf 2 8) (.leaf 4 8)) (.leaf 2 8)))
private theorem chunk_71 : checkTree 4902 4923 25361 25384 tree_71 = true := by decide +kernel

private def tree_72 : Tree := (.splitD 4902 (.leaf 4 8) (.splitT 25395 (.leaf 4 8) (.leaf 4 16)))
private theorem chunk_72 : checkTree 4882 4923 25384 25407 tree_72 = true := by decide +kernel

private def tree_73 : Tree := (.splitT 25384 (.splitD 4943 (.leaf 2 16) (.leaf 2 16)) (.splitD 4943 (.leaf 2 8) (.leaf 2 16)))
private theorem chunk_73 : checkTree 4923 4964 25361 25407 tree_73 = true := by decide +kernel

private def tree_74 : Tree := (.splitD 4923 (.leaf 4 16) (.splitT 25430 (.leaf 4 16) (.leaf 4 32)))
private theorem chunk_74 : checkTree 4882 4964 25407 25454 tree_74 = true := by decide +kernel

private def tree_75 : Tree := (.leaf 2 16)
private theorem chunk_75 : checkTree 4964 5047 25361 25454 tree_75 = true := by decide +kernel

private def tree_76 : Tree := (.splitD 4964 (.leaf 4 32) (.splitT 25501 (.leaf 4 16) (.leaf 4 64)))
private theorem chunk_76 : checkTree 4882 5047 25454 25548 tree_76 = true := by decide +kernel

private def tree_77 : Tree := (.leaf 2 32)
private theorem chunk_77 : checkTree 5047 5213 25361 25548 tree_77 = true := by decide +kernel

private def tree_78 : Tree := (.splitD 5047 (.leaf 4 32) (.leaf 4 16))
private theorem chunk_78 : checkTree 4882 5213 25548 25736 tree_78 = true := by decide +kernel

private def tree_79 : Tree := (.splitT 25548 (.splitD 5379 (.leaf 2 64) (.leaf 2 64)) (.splitD 5379 (.leaf 2 64) (.leaf 2 64)))
private theorem chunk_79 : checkTree 5213 5545 25361 25736 tree_79 = true := by decide +kernel

private def tree_80 : Tree := (.splitD 5213 (.splitT 25924 (.splitD 5047 (.leaf 4 64) (.leaf 4 64)) (.splitD 5047 (.leaf 5 64) (.leaf 4 64))) (.splitT 25924 (.splitD 5379 (.leaf 4 64) (.leaf 4 64)) (.splitD 5379 (.leaf 4 64) (.leaf 4 64))))
private theorem chunk_80 : checkTree 4882 5545 25736 26112 tree_80 = true := by decide +kernel

private def tree_81 : Tree := (.splitT 25736 (.splitD 5876 (.splitT 25548 (.splitD 5710 (.leaf 2 64) (.leaf 2 64)) (.splitD 5710 (.leaf 2 64) (.leaf 2 64))) (.splitT 25548 (.splitD 6042 (.leaf 2 64) (.leaf 2 64)) (.splitD 6042 (.leaf 2 64) (.leaf 2 64)))) (.splitD 5876 (.splitT 25924 (.splitD 5710 (.leaf 2 64) (.leaf 2 64)) (.splitD 5710 (.leaf 4 64) (.leaf 4 64))) (.splitT 25924 (.splitD 6042 (.leaf 2 64) (.leaf 2 64)) (.splitD 6042 (.leaf 4 64) (.leaf 2 64)))))
private theorem chunk_81 : checkTree 5545 6208 25361 26112 tree_81 = true := by decide +kernel

private def tree_82 : Tree := (.splitD 4882 (.leaf 5 64) (.splitD 5545 (.splitT 26487 (.splitD 5213 (.leaf 5 64) (.splitT 26299 (.splitD 5379 (.leaf 5 64) (.leaf 4 64)) (.leaf 5 64))) (.leaf 5 64)) (.splitT 26487 (.splitD 5876 (.splitT 26299 (.splitD 5710 (.leaf 4 64) (.leaf 4 64)) (.splitD 5710 (.leaf 5 64) (.leaf 4 64))) (.splitT 26299 (.splitD 6042 (.leaf 4 64) (.leaf 4 64)) (.splitD 6042 (.leaf 4 64) (.leaf 4 64)))) (.splitD 5876 (.leaf 5 64) (.splitT 26675 (.splitD 6042 (.leaf 5 64) (.leaf 4 64)) (.leaf 5 64))))))
private theorem chunk_82 : checkTree 4758 6208 26112 26863 tree_82 = true := by decide +kernel

private def tree_83 : Tree := (.splitD 4758 (.leaf 5 64) (.splitT 27614 (.splitD 4882 (.leaf 5 64) (.splitD 5545 (.leaf 5 64) (.leaf 5 64))) (.leaf 5 64)))
private theorem chunk_83 : checkTree 4300 6208 26863 28365 tree_83 = true := by decide +kernel

private def seventhTree : Tree := (.splitT 25269 (.splitD 4758 (.splitT 24807 tree_0 (.splitT 25038 tree_1 (.splitD 4529 tree_2 (.splitT 25153 tree_3 (.splitD 4643 tree_4 (.splitT 25211 tree_5 (.splitD 4700 tree_6 (.splitD 4729 tree_7 (.splitT 25240 tree_8 (.splitD 4743 tree_9 (.splitT 25254 tree_10 (.splitD 4750 tree_11 (.splitT 25261 tree_12 (.splitD 4754 tree_13 (.splitT 25265 tree_14 (.splitD 4756 tree_15 tree_16)))))))))))))))) (.splitD 4882 (.splitT 24807 tree_17 (.splitT 25038 tree_18 (.splitT 25153 tree_19 (.splitD 4820 (.splitT 25211 tree_20 (.splitD 4789 (.splitT 25240 tree_21 (.splitD 4773 (.splitT 25254 tree_22 (.splitD 4765 (.splitT 25261 tree_23 (.splitT 25265 tree_24 (.splitD 4761 tree_25 tree_26))) tree_27)) tree_28)) tree_29)) tree_30)))) tree_31)) (.splitT 25361 (.splitD 4758 (.splitD 4529 tree_32 (.splitD 4643 tree_33 (.splitD 4700 tree_34 (.splitT 25315 (.splitD 4729 tree_35 (.splitT 25292 (.splitD 4743 tree_36 (.splitT 25280 (.splitD 4750 tree_37 (.splitT 25274 (.splitD 4754 tree_38 (.splitT 25271 tree_39 tree_40)) tree_41)) tree_42)) tree_43)) tree_44)))) (.splitD 4882 tree_45 (.splitD 5545 (.splitD 5213 (.splitD 5047 (.splitD 4964 (.splitT 25315 tree_46 (.splitD 4923 (.splitT 25338 tree_47 (.splitD 4902 (.splitT 25349 tree_48 tree_49) tree_50)) tree_51)) tree_52) tree_53) tree_54) tree_55))) (.splitT 26863 (.splitD 4758 tree_56 (.splitT 26112 (.splitD 4882 (.splitT 25736 (.splitT 25548 (.splitT 25454 (.splitD 4820 tree_57 (.splitT 25407 (.splitD 4851 tree_58 (.splitT 25384 (.splitD 4866 tree_59 (.splitT 25372 (.splitD 4874 tree_60 tree_61) tree_62)) tree_63)) tree_64)) tree_65) tree_66) tree_67) (.splitD 5545 (.splitT 25736 (.splitD 5213 (.splitT 25548 (.splitD 5047 (.splitT 25454 (.splitD 4964 (.splitT 25407 (.splitD 4923 (.splitT 25384 (.splitD 4902 (.splitT 25372 (.splitD 4892 tree_68 tree_69) tree_70) tree_71) tree_72) tree_73) tree_74) tree_75) tree_76) tree_77) tree_78) tree_79) tree_80) tree_81)) tree_82)) tree_83)))

private theorem seventhTree_ok : checkTree 4300 6208 24345 28365 seventhTree = true :=
  (checkTree_splitT (checkTree_splitD (checkTree_splitT chunk_0 (checkTree_splitT chunk_1 (checkTree_splitD chunk_2 (checkTree_splitT chunk_3 (checkTree_splitD chunk_4 (checkTree_splitT chunk_5 (checkTree_splitD chunk_6 (checkTree_splitD chunk_7 (checkTree_splitT chunk_8 (checkTree_splitD chunk_9 (checkTree_splitT chunk_10 (checkTree_splitD chunk_11 (checkTree_splitT chunk_12 (checkTree_splitD chunk_13 (checkTree_splitT chunk_14 (checkTree_splitD chunk_15 chunk_16)))))))))))))))) (checkTree_splitD (checkTree_splitT chunk_17 (checkTree_splitT chunk_18 (checkTree_splitT chunk_19 (checkTree_splitD (checkTree_splitT chunk_20 (checkTree_splitD (checkTree_splitT chunk_21 (checkTree_splitD (checkTree_splitT chunk_22 (checkTree_splitD (checkTree_splitT chunk_23 (checkTree_splitT chunk_24 (checkTree_splitD chunk_25 chunk_26))) chunk_27)) chunk_28)) chunk_29)) chunk_30)))) chunk_31)) (checkTree_splitT (checkTree_splitD (checkTree_splitD chunk_32 (checkTree_splitD chunk_33 (checkTree_splitD chunk_34 (checkTree_splitT (checkTree_splitD chunk_35 (checkTree_splitT (checkTree_splitD chunk_36 (checkTree_splitT (checkTree_splitD chunk_37 (checkTree_splitT (checkTree_splitD chunk_38 (checkTree_splitT chunk_39 chunk_40)) chunk_41)) chunk_42)) chunk_43)) chunk_44)))) (checkTree_splitD chunk_45 (checkTree_splitD (checkTree_splitD (checkTree_splitD (checkTree_splitD (checkTree_splitT chunk_46 (checkTree_splitD (checkTree_splitT chunk_47 (checkTree_splitD (checkTree_splitT chunk_48 chunk_49) chunk_50)) chunk_51)) chunk_52) chunk_53) chunk_54) chunk_55))) (checkTree_splitT (checkTree_splitD chunk_56 (checkTree_splitT (checkTree_splitD (checkTree_splitT (checkTree_splitT (checkTree_splitT (checkTree_splitD chunk_57 (checkTree_splitT (checkTree_splitD chunk_58 (checkTree_splitT (checkTree_splitD chunk_59 (checkTree_splitT (checkTree_splitD chunk_60 chunk_61) chunk_62)) chunk_63)) chunk_64)) chunk_65) chunk_66) chunk_67) (checkTree_splitD (checkTree_splitT (checkTree_splitD (checkTree_splitT (checkTree_splitD (checkTree_splitT (checkTree_splitD (checkTree_splitT (checkTree_splitD (checkTree_splitT (checkTree_splitD (checkTree_splitT (checkTree_splitD chunk_68 chunk_69) chunk_70) chunk_71) chunk_72) chunk_73) chunk_74) chunk_75) chunk_76) chunk_77) chunk_78) chunk_79) chunk_80) chunk_81)) chunk_82)) chunk_83)))
theorem seventh_excluded :
    ∀ s ∈ Icc (40.36884:ℝ) 40.37449, ∀ t ∈ Icc (47.55:ℝ) 55.4,
      ∀ B ∈ Icc (44.57489:ℝ) 44.60836, ∀ d ∈ Icc (8.4:ℝ) 12.125,
      B + d - t ∈ Icc (0.41 * d) (0.55 * d) →
      crossing s t d ∈ Icc (2.6:ℝ) (0.38 * d) →
      missed d t → violation t d (crossing s t d) (B + d - t) := by
  intro s hs t ht B hB d hd hh hc hmiss
  exact checkTree_sound hs hB hh hc hmiss seventhTree 4300 6208 24345 28365
    ⟨by linarith [hd.1], by linarith [hd.2]⟩
    ⟨by linarith [ht.1], by linarith [ht.2]⟩
    seventhTree_ok

end Witsenhausen.Anchor.Discharge.SeventhExclusion
