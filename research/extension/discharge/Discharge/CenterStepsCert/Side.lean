import Discharge.CenterStepsCert.Link

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

open CGrid CenterTable Finset
noncomputable section

set_option maxHeartbeats 2000000

def cap (b : Bool) (r x : ℕ) := nearSCap r (point b x) (Nat.mod x 2)

def parabola (b : Bool) (r x t : ℕ) :=
    16384000 * height r x + rowQUFlat r * xSqNat (point b x) t

private theorem tariffs (b : Bool) (r : Fin 29) (x : Corner) :
        let c := cap b r.val x.val
        height r.val x.val ≤ 305 ∧ rowQUFlat r.val ≤ 65536 ∧
        parabola b r.val x.val (c-1) ≤ 7864320000 ∧
        7864320000 ≤ parabola b r.val x.val c := by
    revert b r x
    decide +kernel

private theorem parabola_mono (b : Bool) (r x : ℕ) {m n : ℕ} (h : m ≤ n) :
        parabola b r x m ≤ parabola b r x n := by
    unfold parabola
    apply Nat.add_le_add_left
    apply Nat.mul_le_mul_left
    unfold xSqNat
    simp only [Nat.beq_eq, show ∀ i j, Nat.mul i j = i * j from fun _ _ => rfl,
        show ∀ i j, Nat.add i j = i + j from fun _ _ => rfl,
        show ∀ i j, Nat.sub i j = i - j from fun _ _ => rfl]
    split_ifs <;> apply Nat.mul_le_mul <;> omega

private theorem curve_eq (b : Bool) (r : Fin 29) (x : Corner) (t : ℕ) :
        curve b r.val x.val t =
            if t < cap b r.val x.val then parabola b r.val x.val t else 7864320000 := by
    have he : curve b r.val x.val t = min 7864320000 (parabola b r.val x.val t) := by
        have eq : height r.val x.val = rowH r.val (Nat.mod x.val 2) := by
            obtain ⟨lo, hi, _⟩ := (rowSpecFlat_spec r.val r.isLt).1
            rw [height, lo, hi]
            rfl
        unfold curve curveZPos parabola
        rw [eq, (rowSpecFlat_spec r.val r.isLt).1.2.2.1, mul_comm 16384000]
        rfl
    rw [he]
    obtain ⟨_, _, hl, hu⟩ := tariffs b r x
    split
    · exact min_eq_right ((parabola_mono _ _ _ (by omega)).trans hl)
    exact min_eq_left (hu.trans (parabola_mono _ _ _ (by omega)))

private theorem raw_eq (b : Bool) (r : Fin 29) (x : Corner) (i n : ℕ) :
        let t := min n (cap b r.val x.val)
        raw b i r.val x.val n =
            ((16384000 * height r.val x.val * cum b 0 t i +
                rowQUFlat r.val * cum b (point b x.val + 1) t i +
                2867200000 * cum b 0 n i : ℕ) : ℤ) - (7864320000 * cum b 0 t i : ℕ) := by
    induction n with
    | zero => simp [raw, cum]
    | succ n ih =>
        have hrec : raw b i r.val x.val (n+1) = raw b i r.val x.val n +
                (mass b i n : ℤ) * ((curve b r.val x.val n : ℤ) - 4997120000) := by
            rw [raw, raw, sum_range_succ]
        dsimp only at ih ⊢
        rw [hrec, ih, curve_eq]
        by_cases h : n < cap b r.val x.val
        · rw [if_pos h, min_eq_left h.le, min_eq_left h]
          simp only [cum, sum_range_succ, moment, Nat.succ_ne_zero, ↓reduceIte,
              Nat.add_sub_cancel, parabola]
          push_cast
          ring
        rw [if_neg h, min_eq_right (by omega : cap b r.val x.val ≤ n),
            min_eq_right (by omega : cap b r.val x.val ≤ n + 1)]
        simp only [cum, sum_range_succ, moment, if_true]
        push_cast
        ring

def budget : ℕ := 2361183241434822606848

def Represents (i : ℕ) (w : ℕ × ℕ) (z : ℤ) : Prop :=
    ∃ a b : ℕ, Lane i w.1 a budget ∧ Lane i w.2 b budget ∧ (a : ℤ) - b = z

theorem side_short (H : Inputs) (b : Bool) (r : Fin 29) (x : Corner) {i n : ℕ}
        (hi : i < 912) (hn : n ≤ 736) :
        Represents i (side b true r.val x.val n) (raw b i r.val x.val n) := by
    let c := cap b r.val x.val
    let t := min n c
    have ht : t ≤ 736 := (min_le_left _ _).trans hn
    have ha : point b x.val + 1 < 3 := by cases b <;> fin_cases x <;> decide
    have hm := H.cumulative b (k := 0) (by decide) ht hi
    have hs := H.cumulative b ha ht hi
    have hn' := H.cumulative b (k := 0) (by decide) hn hi
    have hp := ((hm.scale (16384000 * height r.val x.val)).add
        (hs.scale (rowQUFlat r.val))).add (hn'.scale 2867200000)
    obtain ⟨hh, hq, _⟩ := tariffs b r x
    have he : (if Nat.ble n (nearSCap r.val (point b x.val) (Nat.mod x.val 2))
            then n else nearSCap r.val (point b x.val) (Nat.mod x.val 2)) = t := by
        simp only [Nat.ble_eq, t, c, cap, min_def]
    unfold side
    dsimp only
    rw [he]
    refine ⟨_, _, hp.widen ?_, (hm.scale 7864320000).widen ?_, (raw_eq b r x i n).symm⟩
    · simp only [budget, momentBound, Nat.succ_ne_zero, ↓reduceIte]
      omega
    decide

theorem side_long (H : Inputs) (b : Bool) (r : Fin 29) (x : Corner) {i : ℕ}
        (hi : i < 912) (n : ℕ) :
        Represents i (side b false r.val x.val n)
            (1000000 * ((rayValue b r.val x.val i : ℤ) - 4000000000000)) := by
    refine ⟨_, _, ((H.ray b r x hi).scale 1000000).widen (by decide),
        ((H.unit hi).scale 4000000000000000000).widen (by decide), ?_⟩
    push_cast
    ring

theorem Represents.join {i d : ℕ} {v w : ℕ × ℕ} {a b : ℤ}
        (l : Represents i v a) (r : Represents (i+d) w b) :
        ∃ p n : ℕ, Lane i (Nat.add v.1 (shift w.1 d)) p (budget+budget) ∧
            Lane i (Nat.add v.2 (shift w.2 d)) n (budget+budget) ∧ (p : ℤ) - n = a+b := by
    obtain ⟨lp, ln, hp, hn, rfl⟩ := l
    obtain ⟨rp, rn, gp, gn, rfl⟩ := r
    exact ⟨_, _, hp.add gp.move, hn.add gn.move, by push_cast; ring⟩

end
end Witsenhausen.Anchor.Discharge.CenterStepsCert
