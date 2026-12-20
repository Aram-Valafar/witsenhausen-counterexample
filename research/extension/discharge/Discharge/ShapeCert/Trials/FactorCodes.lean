import Discharge.ShapeCert.Trials.Exponents

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

open Shape Frozen

noncomputable section

def sign (i : ℤ) (k : Degree) : ℝ := if i < 0 then (-1) ^ k.val else 1

private theorem sign_abs (i : ℤ) (k : Degree) : |sign i k| = 1 := by
    simp [sign, apply_ite abs, abs_pow]

private theorem signed {i : ℤ} {x f g : Degree → ℝ}
        (p : Approximation f g) (h : ∀ k, x k = sign i k * f k) :
        Approximation x (fun k => sign i k * g k) := by
    constructor
    · intro k
      rw [abs_mul, sign_abs, one_mul]
      exact p.small k
    intro k
    rw [h, ← mul_sub, abs_mul, sign_abs, one_mul]
    exact p.diff k

def atoms (i : ℤ) (k : Degree) :=
    sign i k * decoded (atomColumn i.natAbs k.val)

def sites (j : ℤ) (k : Degree) :=
    sign j k * decoded (siteColumn j.natAbs k.val)

def table : Factors where
    atoms x := atoms ⌊x * 81920⌋
    sites y := sites ⌊y * 40⌋

theorem atom_exact (i : ℤ) : table.atoms (i / 81920 : ℝ) = atoms i := by
    simp only [table, div_mul_cancel₀ _ (by norm_num : (81920 : ℝ) ≠ 0), Int.floor_intCast]

theorem site_exact (j : ℤ) : table.sites (j / 40 : ℝ) = sites j := by
    simp only [table, div_mul_cancel₀ _ (by norm_num : (40 : ℝ) ≠ 0), Int.floor_intCast]

private theorem signed_cast (i : ℤ) : (i : ℝ) =
        (if i < 0 then -1 else 1 : ℝ) * i.natAbs := by
    rw [← Int.cast_natCast (R := ℝ) i.natAbs]
    split
    · rw [neg_one_mul]
      exact_mod_cast (show i = -(i.natAbs : ℤ) by omega)
    rw [one_mul]
    exact_mod_cast (show i = (i.natAbs : ℤ) by omega)

theorem table_close {i j : ℤ} (hi : i.natAbs ≤ 15000) (hj : j.natAbs ≤ 1100) :
        table.Close (i / 81920 : ℝ) (j / 40 : ℝ) := by
    unfold Factors.Close
    rw [atom_exact, site_exact]
    constructor
    · apply signed (i := i) (atom_ok hi)
      intro k
      unfold atomFactor sign
      rw [signed_cast i]
      split
      · rw [neg_one_mul, neg_div, neg_sq, mul_neg, neg_pow]
        ring
      simp
    apply signed (i := j) (site_ok hj)
    intro k
    unfold siteFactor sign
    rw [signed_cast j]
    split
    · rw [neg_one_mul, neg_div, neg_sq, neg_div, neg_pow]
      ring
    simp

end

def signCode (n : ℤ) (k : Degree) : ℤ := if n < 0 then (-1 : ℤ) ^ k.val else 1

def atomCode (n : ℤ) (k : Degree) : ℤ :=
    signCode n k * shorten (atomColumn n.natAbs k.val)

def siteCode (n : ℤ) (k : Degree) : ℤ :=
    signCode n k * shorten (siteColumn n.natAbs k.val)

def densityCode (n j : ℤ) := ∑ k : Degree, atomCode n k * siteCode j k

theorem atom_decode (n : ℤ) (k : Degree) :
        atoms n k = (atomCode n k : ℝ) / 2 ^ 136 := by
    simp only [atoms, sign, atomCode, signCode, decoded]
    split <;> push_cast <;> ring

theorem site_decode (n : ℤ) (k : Degree) :
        sites n k = (siteCode n k : ℝ) / 2 ^ 136 := by
    simp only [sites, sign, siteCode, signCode, decoded]
    split <;> push_cast <;> ring

theorem density_decode (n j : ℤ) :
        table.value (n / 81920 : ℝ) (j / 40 : ℝ) = (densityCode n j : ℝ) / 2 ^ 272 := by
    simp only [Factors.value, atom_exact, site_exact, atom_decode, site_decode, densityCode,
        Int.cast_sum, Int.cast_mul, Finset.sum_div]
    apply Finset.sum_congr rfl
    intro k _
    rw [div_mul_div_comm, ← pow_add]

structure Profile (ι : Type) where
    weight : ι → ℤ
    atom : ι → ℤ
    center : ι → ℤ

namespace Profile

variable {ι : Type} (x : Profile ι)

def delta (i : ι) := x.atom i - 2048 * x.center i

def join (y : Profile ι) : Profile (ι ⊕ ι) :=
    ⟨Sum.elim x.weight y.weight, Sum.elim x.atom y.atom, Sum.elim x.center y.center⟩

structure Models (m : Weights ι) (a c : ι → ℝ) : Prop where
    weights : ∀ i, m.w i = x.weight i / (2 ^ 45 : ℝ)
    actions : ∀ i, a i = x.atom i / (81920 : ℝ)
    centers : ∀ i, c i = x.center i / (40 : ℝ)

variable {x} {m n : Weights ι} {a b c d : ι → ℝ}

theorem Models.join {y : Profile ι} (h : x.Models m a c) (g : y.Models n b d) :
        (x.join y).Models (m.join n) (Sum.elim a b) (Sum.elim c d) :=
    ⟨Sum.rec h.weights g.weights, Sum.rec h.actions g.actions, Sum.rec h.centers g.centers⟩

theorem Models.shift (h : x.Models m a c) (i : ι) :
        a i - c i = x.delta i / (81920 : ℝ) := by
    rw [h.actions, h.centers, delta]
    push_cast
    ring

theorem Models.offset (h : x.Models m a c) (i : ι) (j : ℤ) :
        j / (40 : ℝ) - c i = ↑(j - x.center i) / (40 : ℝ) := by
    rw [h.centers, Int.cast_sub]
    ring

theorem Models.close (h : x.Models m a c) (hc : Close a c) (i : ι) (j : ℤ) (hj : |j| ≤ 900) :
        table.Close (a i - c i) (j / (40 : ℝ) - c i) := by
    rw [h.shift, h.offset]
    apply table_close
    · have b := hc.near i
      rw [h.shift, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 81920)] at b
      have le : |(x.delta i : ℝ)| ≤ 15000 := by linarith
      have u : |x.delta i| ≤ 15000 := by exact_mod_cast le
      rw [abs_le] at u
      omega
    have b := hc.grid i
    rw [h.centers, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 40)] at b
    have le : |(x.center i : ℝ)| ≤ 200 := by linarith
    have u : |x.center i| ≤ 200 := by exact_mod_cast le
    rw [abs_le] at u hj
    omega

end Profile

def binSize (i : Bin) : ℤ := ↑(rankTick (i.val + 1)) - ↑(rankTick i.val)

private theorem size_eq (i : Bin) : rankMesh.m.w i = binSize i / (2 ^ 21 : ℝ) := by
    change Shape.rank (i.val + 1) - Shape.rank i.val = _
    rw [Shape.rank, Shape.rank, binSize]
    push_cast
    ring

def left (d : Capture) (j : TrialIndex) : Profile Bin :=
    ⟨fun i => d.share j.1 * binSize i, fun i => -d.atom j true i, fun _ => origin d j true⟩

def right (d : Capture) (j : TrialIndex) : Profile Bin :=
    ⟨fun i => (2 ^ 24 - d.share j.1) * binSize i, d.atom j false, fun _ => origin d j false⟩

theorem left_models (d : Capture) (j : TrialIndex) :
        (left d j).Models (firstMass d.book j) (d.book.a j) (fun _ => center d j true) := by
    refine ⟨?_, fun _ => rfl, fun _ => rfl⟩
    intro i
    change (d.share j.1 : ℝ) / 2 ^ 24 * rankMesh.m.w i = _
    rw [size_eq, left]
    dsimp only
    push_cast
    ring

theorem right_models (d : Capture) (j : TrialIndex) :
        (right d j).Models (secondMass d.book j) (d.book.b j) (fun _ => center d j false) := by
    refine ⟨?_, fun _ => rfl, fun _ => rfl⟩
    intro i
    change (1 - (d.share j.1 : ℝ) / 2 ^ 24) * rankMesh.m.w i = _
    rw [size_eq, right]
    dsimp only
    push_cast
    ring

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed