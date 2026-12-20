import Discharge.ShapeCert.Trials.Signed

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

open Shape

def base : ℤ := 2 ^ 640

private theorem radix : 1 < base :=
    one_lt_pow₀ (by norm_num : (1 : ℤ) < 2) (by decide : (640 : ℕ) ≠ 0)

private theorem capacity : 2 * 56 * 56 * 2 ^ 618 < base := by
    unfold base
    rw [show (640 : ℕ) = 22 + 618 by decide, pow_add]
    exact mul_lt_mul_of_pos_right (by norm_num) (by positivity)

def project (x y : ℤ) := Signed.take base (x * y)

structure Columns where
    atoms : ℤ → ℤ
    sites : ℤ → ℤ
    atoms_eq : ∀ n : ℤ, n.natAbs ≤ 15000 → atoms n = Signed.encode base (atomCode n)
    sites_eq : ∀ n : ℤ, n.natAbs ≤ 1100 → sites n = Signed.reverse base (siteCode n)

theorem atom_limit (n : ℤ) (hn : n.natAbs ≤ 15000) (k : Degree) :
        |atomCode n k| ≤ 2 ^ 137 := by
    have h := (table_close hn (by decide : (0 : ℤ).natAbs ≤ 1100)).1.small k
    rw [atom_exact, atom_decode, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 2 ^ 136),
        div_le_iff₀ (by positivity)] at h
    rw [show 2 ^ 137 = (2 : ℤ) * 2 ^ 136 by norm_num]
    exact_mod_cast h

theorem site_limit (n : ℤ) (hn : n.natAbs ≤ 1100) (k : Degree) :
        |siteCode n k| ≤ 2 ^ 137 := by
    have h := (table_close (by decide : (0 : ℤ).natAbs ≤ 15000) hn).2.small k
    rw [site_exact, site_decode, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 2 ^ 136),
        div_le_iff₀ (by positivity)] at h
    rw [show 2 ^ 137 = (2 : ℤ) * 2 ^ 136 by norm_num]
    exact_mod_cast h

structure Limits (x : Profile Bin) (z : ℤ) : Prop where
    origin : ∀ i, x.center i = z
    center : |z| ≤ 200
    atom : ∀ i, |x.atom i| ≤ 2 ^ 19
    weight : ∀ i, |x.weight i| ≤ 2 ^ 45
    shift : ∀ i, (x.delta i).natAbs ≤ 15000

theorem Profile.Models.limits {m : Weights Bin} {a c : Bin → ℝ} {x : Profile Bin} {z : ℤ}
        (h : x.Models m a c) (hc : Close a c) (ht : m.total ≤ 1)
        (hz : ∀ i, x.center i = z) : Limits x z := by
    refine ⟨hz, ?_, ?_, ?_, ?_⟩
    · have r := hc.grid 0
      rw [h.centers, hz, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 40)] at r
      exact_mod_cast (show |(z : ℝ)| ≤ 200 by linarith only [r])
    · intro i
      have r := hc.atom i
      rw [h.actions, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 81920)] at r
      exact_mod_cast (show |(x.atom i : ℝ)| ≤ 2 ^ 19 by linarith only [r])
    · intro i
      have s : m.w i ≤ m.total := Finset.single_le_sum (f := m.w)
          (fun j _ => (m.pos j).le) (Finset.mem_univ i)
      have r : |m.w i| ≤ 1 := by rw [abs_of_pos (m.pos i)]; exact s.trans ht
      rw [h.weights, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 2 ^ 45),
          div_le_iff₀ (by positivity), one_mul] at r
      exact_mod_cast r
    · intro i
      have r := hc.near i
      rw [h.shift, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 81920)] at r
      have u : |x.delta i| ≤ 15000 := by
          exact_mod_cast (show |(x.delta i : ℝ)| ≤ 15000 by linarith only [r])
      rw [abs_le] at u
      omega

theorem site_range {z j : ℤ} (hz : |z| ≤ 200) (hj : |j| ≤ 900) :
        (j - z).natAbs ≤ 1100 := by
    rw [abs_le] at hz hj
    omega

namespace Columns

variable (T : Columns) {x : Profile Bin} {z : ℤ}

def prepare (x : Profile Bin) (g : Bin → ℤ) :=
    ∑ i, x.weight i * T.atoms (x.delta i) * g i

theorem prepare_eq (h : Limits x z) (g : Bin → ℤ) :
        T.prepare x g = Signed.encode base
            (fun k => ∑ i, x.weight i * atomCode (x.delta i) k * g i) := by
    simp only [prepare, fun i => T.atoms_eq _ (h.shift i), Signed.encode,
        Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

theorem forward (h : Limits x z) (g : Bin → ℤ) (hg : ∀ i, |g i| ≤ 2 ^ 19)
        (j : ℤ) (hj : |j| ≤ 900) :
        project (T.prepare x g) (T.sites (j - z)) = x.moment g j := by
    have work := site_range h.center hj
    rw [project, T.prepare_eq h, T.sites_eq _ work, Profile.moment_eq x g h.origin]
    apply Signed.dot radix capacity
    intro k r
    rw [abs_mul]
    have large : |∑ i, x.weight i * atomCode (x.delta i) k * g i| ≤ 2 ^ 481 := by
        apply (Finset.abs_sum_le_sum_abs _ _).trans
        have u (i : Bin) : |x.weight i * atomCode (x.delta i) k * g i| ≤
                2 ^ 45 * 2 ^ 137 * 2 ^ 19 := by
            rw [abs_mul, abs_mul]
            exact mul_le_mul (mul_le_mul (h.weight i) (atom_limit _ (h.shift i) k)
                (abs_nonneg _) (by positivity)) (hg i) (abs_nonneg _) (by positivity)
        apply (Finset.sum_le_sum (s := Finset.univ) fun i _ => u i).trans
        rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← pow_add, ← pow_add]
        rw [show (481 : ℕ) = 280 + (45 + 137 + 19) by decide, pow_add _ 280]
        apply mul_le_mul_of_nonneg_right _ (by positivity)
        rw [show Fintype.card Bin = 1024 by simp [Bin]]
        rw [show (280 : ℕ) = 10 + 270 by decide, pow_add]
        norm_num only [Nat.cast_ofNat]
        exact le_mul_of_one_le_right (by positivity) (one_le_pow₀ (by decide : (1 : ℤ) ≤ 2))
    exact (mul_le_mul large (site_limit _ work r) (abs_nonneg _) (by positivity)).trans_eq
        (by rw [← pow_add])

set_option exponentiation.threshold 340 in
private theorem coeff_bound {p j : ℤ} (hp : |p| ≤ 6 * 2 ^ 128) (hj : |j| ≤ 900)
        (s : Bool) (r : Fin 4) : |coeff s p j r| ≤ 2 ^ 333 := by
    have p2 := pow_le_pow_left₀ (abs_nonneg _) hp 2
    have v := mul_le_mul hj hp (abs_nonneg _) (by decide)
    rw [sq_abs] at p2
    have w := mul_le_mul hj p2 (sq_nonneg p) (by decide)
    cases s <;> fin_cases r <;> norm_num [coeff, abs_mul, abs_pow]
    all_goals
        try apply (abs_add_le _ _).trans
        try apply (abs_sub _ _).trans
    all_goals
        try apply (add_le_add_left (abs_sub _ _) _).trans
        try apply (add_le_add_right (abs_sub _ _) _).trans
    all_goals
        norm_num [abs_mul, abs_pow]
        linarith only [hp, hj, p2, v, w]

private theorem sum_limit {t : ℤ → ℤ}
        (h : ∀ j, |j| ≤ 900 → |t j| ≤ 2 ^ 470) : |sumSites t| ≤ 2 ^ 481 := by
    have pair (j : Fin 900) : |t (j.val + 1) + t (-(j.val + 1))| ≤ 2 ^ 470 + 2 ^ 470 := by
        have a : |(j.val : ℤ) + 1| ≤ 900 := by rw [abs_le]; omega
        exact (abs_add_le _ _).trans (add_le_add (h _ a) (h _ (by rw [abs_neg]; exact a)))
    apply (abs_add_le _ _).trans
    apply (add_le_add (h _ (by norm_num)) ((Finset.abs_sum_le_sum_abs _ _).trans
        (Finset.sum_le_sum (s := Finset.univ) fun i _ => pair i))).trans
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, ← two_mul,
        show (481 : ℕ) = 11 + 470 by decide, pow_add _ 11, ← mul_assoc]
    conv => lhs; lhs; rw [← one_mul ((2 : ℤ) ^ 470)]
    rw [← add_mul]
    exact mul_le_mul_of_nonneg_right (by norm_num) (by positivity)

def collect (s : Bool) (z : ℤ) (p : ℤ → ℤ) (r : Fin 4) :=
    sumSites fun j => T.sites (j - z) * coeff s (p j) j r

private theorem collect_eq (s : Bool) (hz : |z| ≤ 200) (p : ℤ → ℤ) (r : Fin 4) :
        T.collect s z p r = Signed.reverse base (fun k => reverseMoment s z p k r) := by
    let f (k : Degree) (j : ℤ) := siteCode (j - z) k * coeff s (p j) j r
    let b (k : Degree) := base ^ (55 - k.val)
    have eq (j : ℤ) (hj : |j| ≤ 900) :
            T.sites (j - z) * coeff s (p j) j r = ∑ k, f k j * b k := by
        rw [T.sites_eq _ (site_range hz hj), Signed.reverse, Finset.sum_mul]
        exact Finset.sum_congr rfl fun _ _ => mul_right_comm _ _ _
    have h (i : Fin 900) : |(i.val : ℤ) + 1| ≤ 900 := by rw [abs_le]; omega
    simp only [collect, sumSites, eq 0 (by norm_num), fun i => eq _ (h i),
        fun i : Fin 900 => eq (-(↑i.val + 1)) (by rw [abs_neg]; exact h i),
        ← Finset.sum_add_distrib]
    rw [Finset.sum_comm (s := Finset.univ (α := Fin 900))]
    simp only [← add_mul, ← Finset.sum_mul, ← Finset.sum_add_distrib]
    rfl

def evaluate (s : Bool) (a z : ℤ) (p : ℤ → ℤ) :=
    ∑ r : Fin 4, a ^ r.val * project (T.atoms (a - 2048 * z)) (T.collect s z p r)

theorem backward (s : Bool) {a : ℤ} (hz : |z| ≤ 200) (ha : (a - 2048 * z).natAbs ≤ 15000)
        {p : ℤ → ℤ} (hp : ∀ j, |j| ≤ 900 → |p j| ≤ 6 * 2 ^ 128) :
        T.evaluate s a z p = reverseCode s a z p := by
    rw [evaluate, reverse_eq, Finset.sum_comm (s := Finset.univ (α := Degree))]
    apply Finset.sum_congr rfl
    intro r _
    have u : project (T.atoms (a - 2048 * z)) (T.collect s z p r) =
            ∑ k : Degree, atomCode (a - 2048 * z) k * reverseMoment s z p k r := by
        rw [project, T.atoms_eq _ ha, T.collect_eq s hz]
        apply Signed.dot radix capacity
        intro k i
        have hm : |reverseMoment s z p i r| ≤ 2 ^ 481 := by
            apply sum_limit
            intro j hj
            rw [abs_mul]
            exact (mul_le_mul (site_limit _ (site_range hz hj) i)
                (coeff_bound (hp _ hj) hj s r) (abs_nonneg _) (by positivity)).trans_eq
                (by rw [← pow_add])
        rw [abs_mul]
        exact (mul_le_mul (atom_limit _ ha k) hm (abs_nonneg _) (by positivity)).trans_eq
                (by rw [← pow_add])
    rw [u, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring

end Columns

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed