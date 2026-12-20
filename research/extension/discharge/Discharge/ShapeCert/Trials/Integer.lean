import Discharge.ShapeCert.Trials.FactorCodes

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

open Shape Frozen Set

set_option exponentiation.threshold 1024

noncomputable def predictor (p : ℤ → ℤ) (y : ℝ) := (p ⌊y * 40⌋ : ℝ) / 2 ^ 128

theorem predictor_decode (p : ℤ → ℤ) (j : ℤ) :
        predictor p (j / 40) = (p j : ℝ) / 2 ^ 128 := by
    simp only [predictor, div_mul_cancel₀ _ (by norm_num : (40 : ℝ) ≠ 0), Int.floor_intCast]

theorem on_grid {P : ℝ → Prop} (ok : ∀ j : ℤ, |j| ≤ 900 → P (j / 40)) : OnGrid 900 P := by
    refine ⟨by simpa using ok 0 (by norm_num), fun j => ?_⟩
    let i : ℤ := j.val + 1
    have hi : |i| ≤ 900 := by rw [abs_le]; unfold i; omega
    have hp : site (1 / 40) j = i / (40 : ℝ) := by
        unfold site i
        push_cast
        ring
    rw [hp, ← neg_div, ← Int.cast_neg]
    exact ⟨ok i hi, ok (-i) (by rw [abs_neg]; exact hi)⟩

namespace Profile

variable {ι : Type} [Fintype ι]

def moment (x : Profile ι) (g : ι → ℤ) (j : ℤ) :=
    ∑ i, x.weight i * densityCode (x.delta i) (j - x.center i) * g i

def Accept (n w p : ℤ) : Prop :=
    |p| ≤ 6 * 2 ^ 128 ∧
        |2 ^ 128 * n - w * 81920 * p| * 10 ^ 33 ≤ 81920 * 2 ^ 445

def Forward (x : Profile ι) (p : ℤ → ℤ) : Prop :=
    ∀ j : ℤ, |j| ≤ 900 → Accept (x.moment x.atom j) (x.moment 1 j) (p j)

variable {x : Profile ι} {m : Weights ι} {a c : ι → ℝ}

theorem Models.total (h : x.Models m a c) {f : ι → ℝ} (g : ι → ℤ) (d : ℝ)
        (eq : ∀ i, f i = (g i : ℝ) / d) (j : ℤ) :
        table.total m a c f (j / 40) = (x.moment g j : ℝ) / (2 ^ 317 * d) := by
    rw [Factors.total, moment, Int.cast_sum, Finset.sum_div]
    apply Finset.sum_congr rfl
    intro i _
    rw [h.weights, h.shift, h.offset, density_decode, eq]
    push_cast
    ring

theorem Models.forward (h : x.Models m a c) (hc : Close a c)
        {p : ℤ → ℤ} (ok : x.Forward p) :
        OnGrid 900 (fun y => table.AtSite m a c y (predictor p y)) := by
    apply on_grid
    intro j hj
    obtain ⟨cap, e⟩ := ok j hj
    rw [predictor_decode]
    refine ⟨fun i => h.close hc i j hj, ?_, ?_⟩
    · rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < 2 ^ 128),
          div_le_iff₀ (by positivity)]
      exact_mod_cast cap
    rw [h.total x.atom 81920 h.actions, h.total (f := 1) 1 1 (by simp)]
    have b : |(2 : ℝ) ^ 128 * x.moment x.atom j - (x.moment 1 j : ℝ) * 81920 * p j| *
            10 ^ 33 ≤ 81920 * 2 ^ 445 := by exact_mod_cast e
    rw [← le_div_iff₀ (by norm_num : (0 : ℝ) < 10 ^ 33)] at b
    rw [abs_le] at b ⊢
    constructor <;> linarith only [b]

def forwardSum (x : Profile ι) (g : ι → ℤ) (z j : ℤ) :=
    ∑ k : Degree, (∑ i, x.weight i * atomCode (x.delta i) k * g i) * siteCode (j - z) k

theorem moment_eq (x : Profile ι) (g : ι → ℤ) {z : ℤ} (h : ∀ i, x.center i = z) (j : ℤ) :
        x.moment g j = forwardSum x g z j := by
    simp only [moment, forwardSum, densityCode, Finset.sum_mul, Finset.mul_sum, h]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun k _ => by ring

theorem moment_join (x y : Profile ι) (f g : ι → ℤ) (j : ℤ) :
        (x.join y).moment (Sum.elim f g) j = x.moment f j + y.moment g j := by
    simp only [moment, join, delta, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr]

end Profile

def sumSites (t : ℤ → ℤ) :=
    t 0 + ∑ j : Fin 900, (t (j.val + 1) + t (-(j.val + 1)))

private theorem grid_integer {f : ℝ → ℝ} {t : ℤ → ℤ} {v : ℝ}
        (h : ∀ j : ℤ, f (j / 40) = v * (t j : ℝ)) :
        Frozen.grid 900 (1 / 40) f = v * (sumSites t : ℝ) / 40 := by
    have e : f 0 = v * (t 0 : ℝ) := by simpa using h 0
    have p (i : Fin 900) :
            f (site (1 / 40) i) + f (-site (1 / 40) i) =
                v * ((t (i.val + 1) : ℝ) + (t (-(i.val + 1)) : ℝ)) := by
        have u : site (1 / 40) i = ↑(i.val + 1 : ℤ) / (40 : ℝ) := by
            unfold site
            push_cast
            ring
        rw [u, h, ← neg_div, ← Int.cast_neg, h, mul_add]
    rw [Frozen.grid, e, sumSites, Int.cast_add, Int.cast_sum]
    simp only [p, Int.cast_add, ← Finset.mul_sum]
    ring

def chargeDen : ℤ := 40 * 2 ^ 528 * 81920 ^ 3

def polynomial (s : Bool) (a p j : ℤ) :=
    let u := 81920 * p - a * 2 ^ 128
    if s then (2048 * j - a) * u ^ 2 - 2 * 81920 ^ 2 * 2 ^ 128 * u else 81920 * u ^ 2

def reverseCode (s : Bool) (a z : ℤ) (p : ℤ → ℤ) :=
    sumSites fun j => densityCode (a - 2048 * z) (j - z) * polynomial s a (p j) j

theorem reverse_decode (s : Bool) (a z : ℤ) (p : ℤ → ℤ) :
        Frozen.grid 900 (1 / 40) (table.kernel s (z / 40) (a / 81920) (predictor p)) =
            phi 0 * (reverseCode s a z p : ℝ) / chargeDen := by
    let d : ℝ := 2 ^ 528 * 81920 ^ 3
    have eq : (chargeDen : ℝ) = d * 40 := by norm_num [chargeDen, d]
    have sc (t : ℤ) : phi 0 * (t : ℝ) / chargeDen = phi 0 / d * t / 40 := by
        rw [eq]
        ring
    rw [sc, reverseCode]
    apply grid_integer
    intro j
    have i : (a : ℝ) / 81920 - z / 40 = ↑(a - 2048 * z) / (81920 : ℝ) := by
        push_cast
        ring
    have l : (j : ℝ) / 40 - z / 40 = ↑(j - z) / (40 : ℝ) := by rw [Int.cast_sub]; ring
    simp only [Factors.kernel, i, l, density_decode, predictor_decode, polynomial, d]
    cases s <;> simp only [Bool.false_eq_true, if_false, if_true] <;> push_cast <;> ring

def Round (r z : ℤ) : Prop :=
    |r| ≤ 100000 * chargeDen ∧
    |39894228040143267794 * r * 2 ^ 56 - z * 10 ^ 20 * chargeDen| * 10 ^ 16 ≤
        chargeDen * 10 ^ 20 * 2 ^ 56

private theorem normalizer : |phi 0 - 0.39894228040143267794| ≤ 5e-21 := by
    have hx : phi 0 = (Real.sqrt (2 * Real.pi))⁻¹ := phi_zero_eq
    rw [hx, abs_le]
    constructor
    · rw [le_sub_iff_add_le, le_inv_comm₀ (by norm_num) (by positivity)]
      apply Real.sqrt_le_iff.mpr
      exact ⟨by norm_num, by linarith only [Real.pi_lt_d20]⟩
    rw [sub_le_iff_le_add, inv_le_comm₀ (by positivity) (by norm_num)]
    apply Real.le_sqrt_of_sq_le
    linarith only [Real.pi_gt_d20]

theorem Round.error {r z : ℤ} (h : Round r z) :
        |phi 0 * (r : ℝ) / chargeDen - (z : ℝ) / 2 ^ 56| ≤ 7e-16 := by
    have u : |(r : ℝ)| ≤ 100000 * chargeDen := by exact_mod_cast h.1
    have v : |(39894228040143267794 : ℝ) * r * 2 ^ 56 -
            (z : ℝ) * 10 ^ 20 * chargeDen| * 10 ^ 16 ≤
            (chargeDen : ℝ) * 10 ^ 20 * 2 ^ 56 := by exact_mod_cast h.2
    have d : 0 < (chargeDen : ℝ) := by norm_num [chargeDen]
    have w := mul_le_mul normalizer u (abs_nonneg _) (by norm_num)
    rw [← abs_mul, abs_le] at w
    rw [← le_div_iff₀ (by norm_num : (0 : ℝ) < 10 ^ 16), abs_le] at v
    rw [abs_le]
    constructor
    · rw [le_sub_iff_add_le, le_div_iff₀ d]
      linarith only [v, w, d]
    rw [sub_le_iff_le_add, div_le_iff₀ d]
    linarith only [v, w, d]

def coeff (s : Bool) (p j : ℤ) : Fin 4 → ℤ :=
    let A : ℤ := 81920
    let R : ℤ := 2 ^ 128
    if s then ![2048 * j * A ^ 2 * p ^ 2 - 2 * A ^ 3 * R * p,
        -4096 * j * A * p * R - A ^ 2 * p ^ 2 + 2 * A ^ 2 * R ^ 2,
        2048 * j * R ^ 2 + 2 * A * p * R, -(R ^ 2)]
    else ![A ^ 3 * p ^ 2, -2 * A ^ 2 * p * R, A * R ^ 2, 0]

def reverseMoment (s : Bool) (z : ℤ) (p : ℤ → ℤ) (k : Degree) (r : Fin 4) :=
    sumSites fun j => siteCode (j - z) k * coeff s (p j) j r

private theorem grid_sum {ι : Type} [Fintype ι] (g : ι → ℤ) (f : ι → ℤ → ℤ) :
        sumSites (fun j => ∑ i, g i * f i j) = ∑ i, g i * sumSites (f i) := by
    simp only [sumSites, ← Finset.sum_add_distrib, ← mul_add]
    rw [Finset.sum_comm (s := Finset.univ (α := Fin 900))]
    simp only [← Finset.mul_sum, ← Finset.sum_add_distrib, ← mul_add]

theorem reverse_eq (s : Bool) (a z : ℤ) (p : ℤ → ℤ) :
        reverseCode s a z p = ∑ k : Degree, ∑ r : Fin 4,
            atomCode (a - 2048 * z) k * a ^ r.val * reverseMoment s z p k r := by
    let X (k : Degree) (r : Fin 4) := atomCode (a - 2048 * z) k * a ^ r.val
    let Y (k : Degree) (r : Fin 4) (j : ℤ) := siteCode (j - z) k * coeff s (p j) j r
    have id (j : ℤ) : densityCode (a - 2048 * z) (j - z) * polynomial s a (p j) j =
            ∑ k, ∑ r, X k r * Y k r j := by
        rw [densityCode, Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro k _
        cases s <;> norm_num [polynomial, X, Y, coeff, Fin.sum_univ_succ] <;> ring
    simp only [reverseCode, id]
    have outer (f : Degree → ℤ → ℤ) :
            sumSites (fun j => ∑ i, f i j) = ∑ i, sumSites (f i) := by
        simpa only [one_mul] using grid_sum (fun _ => 1) f
    rw [outer (fun k j => ∑ r, X k r * Y k r j)]
    exact Finset.sum_congr rfl fun k _ => grid_sum (X k) (Y k)

structure Report (ι : Type) where
    prediction : ℤ → ℤ
    result : ι → Bool → ℤ

namespace Report

variable {ι : Type} [Fintype ι] (p : Report ι)

noncomputable def samples (i : ι) (s : Bool) := (p.result i s : ℝ) / 2 ^ 56

structure Valid (x : Profile ι) : Prop where
    forward : x.Forward p.prediction
    reverse : ∀ i s, Round (reverseCode s (x.atom i) (x.center i) p.prediction) (p.result i s)

theorem Valid.near [Nonempty ι] {x : Profile ι} {p : Report ι} {m : Weights ι} {a c : ι → ℝ}
        (h : p.Valid x) (model : x.Models m a c) (close : Close a c)
        (mass : m.total ≤ 1) (big : ∀ i, 1e-11 ≤ m.w i) :
        Near m a c p.samples := by
    apply Factors.near close mass big (model.forward close h.forward)
    intro i s
    rw [model.actions, model.centers, reverse_decode]
    exact (h.reverse i s).error

end Report

theorem trial_bound {d : Capture} {j : TrialIndex}
        {l r : Report Bin} {w : Report (Bin ⊕ Bin)} {p : Quote}
        (hl : l.Valid (left d j)) (hr : r.Valid (right d j))
        (hw : w.Valid ((left d j).join (right d j)))
        (fit : Fits (firstMass d.book j) (secondMass d.book j)
            (d.book.a j) (d.book.b j) l.samples r.samples w.samples p) :
        p.Below (recorded d.book j) := by
    obtain ⟨u, v, z⟩ := masses d j
    obtain ⟨a, b⟩ := close d j
    have e : (firstMass d.book j).total + (secondMass d.book j).total = 1 := by
        simp only [firstMass, secondMass, Weights.total_scale, Mesh.unit]
        ring
    have t : ((firstMass d.book j).join (secondMass d.book j)).total ≤ 1 := by
        simp only [Weights.join, Weights.total, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr]
        exact e.le
    exact trial_below (hl.near (left_models d j) a
        (by linarith only [e, (secondMass d.book j).positive]) u)
        (hr.near (right_models d j) b (by linarith only [e, (firstMass d.book j).positive]) v)
        (hw.near ((left_models d j).join (right_models d j)) (a.join b) t z) fit

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed