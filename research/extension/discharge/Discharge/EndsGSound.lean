import Discharge.EndsGCalc
import Discharge.EndsSeries
import AnchorCalFrame

/-! Soundness of the general band computation of `EndsGCalc`, and of the Nine
frame models. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor Real MeasureTheory

/-- A list of models in the phase alone, valid on every domain with `t0 = T`. -/
def LHasT (T : ℕ) (L : List TM) (f : ℕ → ℝ → ℝ) : Prop :=
    ∀ d : Dom, d.t0 = T → ∀ n, (L.getD n zeroT).Has d (fun _ z => f n z)

theorem lhasT_add {T : ℕ} : ∀ {L M : List TM} {f g : ℕ → ℝ → ℝ}, LHasT T L f → LHasT T M g →
        LHasT T (addLists L M) (fun n z => f n z + g n z)
    | [], M, f, g, hL, hM => by
        intro d hd n
        refine has_congr (hM d hd n) fun v z hv => ?_
        have := zero_of_has (h := fun _ z => f n z) (by simpa using hL d hd n) hv
        simp [this]
    | a :: r, [], f, g, hL, hM => by
        intro d hd n
        refine has_congr (hL d hd n) fun v z hv => ?_
        have := zero_of_has (h := fun _ z => g n z) (by simpa using hM d hd n) hv
        simp [this]
    | a :: r, b :: l, f, g, hL, hM => by
        intro d hd n
        cases n with
        | zero => simpa [addLists] using has_add (hL d hd 0) (hM d hd 0)
        | succ n =>
            have ih := lhasT_add (L := r) (M := l) (f := fun n z => f (n + 1) z)
                (g := fun n z => g (n + 1) z) (fun d hd n => by simpa using hL d hd (n + 1))
                (fun d hd n => by simpa using hM d hd (n + 1))
            simpa [addLists] using ih d hd n

theorem lhasT_fold {T : ℕ} {C : ℕ → List TM} {c : ℕ → ℕ → ℝ → ℝ} (hC : ∀ k, LHasT T (C k) (c k)) :
        ∀ K, LHasT T ((List.range K).foldl (fun acc k => addLists acc (C k)) [])
            (fun n z => ∑ k ∈ Finset.range K, c k n z)
    | 0 => by
        intro d _ n
        simpa using has_zero d
    | K + 1 => by
        rw [List.range_succ, List.foldl_append]
        simp only [List.foldl_cons, List.foldl_nil, Finset.sum_range_succ]
        exact lhasT_add (lhasT_fold hC K) (hC K)

theorem has_momsT {T : ℕ} {al : TM} {A : ℝ → ℝ → ℝ} (hal : al.Has (uDT T) A)
        (hAc : ∀ z, Continuous fun v => A v z) :
        ∀ N (e : TM) (E : ℝ → ℝ → ℝ), e.Has (uDT T) E → (∀ z, Continuous fun v => E v z) →
        LHasT T (moms (uDT T) 4 al N e) (fun n z => if n < N then
            ∫ v in -(1 / 2 ^ 4 : ℝ)..(1 / 2 ^ 4), E v z * A v z ^ n else 0)
    | 0, e, E, _, _ => by
        intro d _ n
        simpa [moms] using has_zero d
    | N + 1, e, E, he, hEc => by
        intro d hd n
        have hh : G (uDT T).h = 1 / 2 ^ 4 := by
            simp only [uDT, G]; norm_num [Bn]
        cases n with
        | zero =>
            have := has_intT hh he (fun z _ => hEc z) d (by rw [hd]; rfl)
            simpa [moms] using this
        | succ n =>
            have ih := has_momsT hal hAc N (mul (uDT T) e al) (fun v z => E v z * A v z)
                (has_mul he hal) (fun z => (hEc z).mul (hAc z)) d hd n
            simp only [moms, List.getD_cons_succ]
            refine has_congr ih fun v z _ => ?_
            simp only [Nat.add_lt_add_iff_right]
            split_ifs
            · congr 1; funext x; ring
            · rfl

/-! ### Curves -/

/-- One curve as functions of the phase offset: its left end, right end and coefficients. -/
structure CurveR where
    a : ℝ → ℝ
    b : ℝ → ℝ
    co : ℕ → ℝ → ℝ

/-- The models `M` enclose the curve `R` on every domain. -/
def CurveM.Sound (M : CurveM) (R : CurveR) : Prop :=
    ∀ d : Dom, (M.a d).Has d (fun _ t => R.a t) ∧ (M.b d).Has d (fun _ t => R.b t) ∧
        ∀ j, (M.co j d).Has d (fun _ t => R.co j t)

/-- The signal at the left end of a curve. -/
noncomputable def x0RG (R : CurveR) (t : ℝ) : ℝ := -∑ m ∈ Finset.range 16, R.co m t

/-- `α = physical − x0 − c` on the curve `R`, at `u` and phase offset `t`. -/
noncomputable def alRG (R : CurveR) (x0 : ℝ → ℝ) (cX : ℤ) (t u : ℝ) : ℝ :=
    -(∑ m ∈ Finset.range 16, R.co m t * Reference.mode (-u) m) - x0 t - F cX

noncomputable def midRG (R : CurveR) (t : ℝ) : ℝ := (R.a t + R.b t) * (1 / 2)
noncomputable def halfRG (R : CurveR) (t : ℝ) : ℝ := (R.b t - R.a t) * (1 / 2)

/-- The weight of the band at `u`: Gaussian in `α`, source density, Jacobian. -/
noncomputable def eRG (R : CurveR) (x0 : ℝ → ℝ) (cX : ℤ) (rr t u : ℝ) : ℝ :=
    exp (alRG R x0 cX t u * alRG R x0 cX t u * (-(1 / 2))) *
        (exp (((midRG R t + halfRG R t * u) * (midRG R t + halfRG R t * u) + rr) * (-(1 / 50))) *
            halfRG R t)

theorem has_x0SG {d : Dom} {co : ℕ → TM} {cf : ℕ → ℝ → ℝ} (hco : ∀ j, (co j).Has d (fun _ t => cf j t)) :
        ∀ n j acc (A : ℝ → ℝ → ℝ), acc.Has d A →
        (x0SG co n j acc).Has d (fun v z => A v z - ∑ m ∈ Finset.range n, cf (j + m) z)
    | 0, j, acc, A, h => by simpa [x0SG] using h
    | n + 1, j, acc, A, h => by
        have ih := has_x0SG hco n (j + 1) _ _ (has_sub h (hco j))
        refine has_congr ih fun v z _ => ?_
        rw [Finset.sum_range_succ' _ n]
        simp only [add_zero]
        have : ∑ m ∈ Finset.range n, cf (j + 1 + m) z = ∑ m ∈ Finset.range n, cf (j + (m + 1)) z :=
            Finset.sum_congr rfl fun m _ => by rw [show j + 1 + m = j + (m + 1) by ring]
        rw [this]; ring

theorem has_x0G {T : ℕ} {M : CurveM} {R : CurveR} (hM : M.Sound R) :
        (x0G T M).Has (uDT T) (fun _ t => x0RG R t) := by
    have := has_x0SG (fun j => (hM (uDT T)).2.2 j) 16 0 zeroT _ (has_zero _)
    refine has_congr this fun v z _ => ?_
    simp [x0RG]

theorem has_alCellG {T : ℕ} {M : CurveM} {R : CurveR} (hM : M.Sound R) {x0 : TM} {x0f : ℝ → ℝ}
        (hx0 : x0.Has (uDT T) (fun _ t => x0f t)) (cX : ℤ) (k : ℕ) :
        (alCellG T M x0 cX k).Has (uDT T) (fun v t => alRG R x0f cX t (F (ucOf k) + v)) := by
    have hX := has_negvar (uDT T) (ucOf k)
    have h1 := has_chebSum (cf := R.co) hX (fun j => (hM (uDT T)).2.2 j) 16 0 one
        (neg (var (ucOf k))) zeroT (fun _ _ => 0)
        (has_congr (has_one _) fun v z _ => by simp [Reference.mode])
        (has_congr hX fun v z _ => by simp [Reference.mode]) (has_zero _)
    have := has_addc (has_sub (has_neg h1) hx0) (-cX)
    refine has_congr this fun v z _ => ?_
    simp only [alRG, F_neg, zero_add]
    ring

theorem alRG_cont (R : CurveR) (x0 : ℝ → ℝ) (cX : ℤ) (t : ℝ) : Continuous (alRG R x0 cX t) := by
    unfold alRG
    exact ((continuous_finset_sum _ fun m _ =>
        continuous_const.mul ((mode_cont m).comp continuous_neg)).neg.sub continuous_const).sub
        continuous_const

theorem eRG_cont (R : CurveR) (x0 : ℝ → ℝ) (cX : ℤ) (rr t : ℝ) : Continuous (eRG R x0 cX rr t) := by
    have := alRG_cont R x0 cX t
    unfold eRG
    fun_prop

theorem has_eTG {T : ℕ} {M : CurveM} {R : CurveR} (hM : M.Sound R) {x0 : TM} {x0f : ℝ → ℝ}
        (hx0 : x0.Has (uDT T) (fun _ t => x0f t)) (cX rX : ℤ) (k : ℕ) :
        (eTG T M x0 cX rX k).Has (uDT T)
            (fun v t => eRG R x0f cX (F (-(rX * rX / Bn))) t (F (ucOf k) + v)) := by
    have hal := has_alCellG hM hx0 cX k
    have ha := (hM (uDT T)).1
    have hb := (hM (uDT T)).2.1
    have hh : (cst (↑Bn / 2) 0).Has (uDT T) (fun _ _ => (1 / 2 : ℝ)) := has_cst _ (by rw [F_hz]; simp [G])
    have hmid := has_mul (has_add ha hb) hh
    have hhalf := has_mul (has_sub hb ha) hh
    have hx := has_add hmid (has_mul hhalf (has_var (uDT T) (ucOf k)))
    have h50 : (ivc (-(Bn / 50 : ℕ) - 1) (-(Bn / 50 : ℕ))).Has (uDT T) (fun _ _ => (-(1 / 50) : ℝ)) := by
        apply has_ivc <;> unfold F <;> rw [Bn_eq] <;> norm_num [Bn]
    have harg := has_mul (has_addc (has_mul hx hx) (-(rX * rX / Bn))) h50
    have hw := has_mul (has_expT (K := 16) harg) hhalf
    have h2 : (cst (-(Bn / 2 : ℕ)) 0).Has (uDT T) (fun _ _ => (-(1 / 2) : ℝ)) :=
        has_cst _ (by rw [F_neghalf]; simp [G])
    have he := has_mul (has_expT (K := 16) (has_mul (has_mul hal hal) h2)) hw
    refine has_congr he fun v z _ => ?_
    simp only [eRG, midRG, halfRG]

/-- The band moments `∫_{-1}^{1} E α^n du` of the curve `R`. -/
theorem band_hasG {T : ℕ} {M : CurveM} {R : CurveR} (hM : M.Sound R) {x0 : TM} {x0f : ℝ → ℝ}
        (hx0 : x0.Has (uDT T) (fun _ t => x0f t)) (cX rX : ℤ) :
        LHasT T (bandG T M x0 cX rX) (fun n t => if n < 25 then ∫ u in (-1 : ℝ)..1,
            eRG R x0f cX (F (-(rX * rX / Bn))) t u * alRG R x0f cX t u ^ n else 0) := by
    set rr := F (-(rX * rX / Bn))
    have hC : ∀ k, LHasT T (bandCellG T M x0 cX rX k) (fun n z => if n < 25 then
            ∫ v in -(1 / 2 ^ 4 : ℝ)..(1 / 2 ^ 4),
                (fun u => eRG R x0f cX rr z u * alRG R x0f cX z u ^ n) (F (ucOf k) + v) else 0) :=
        fun k => has_momsT (has_alCellG hM hx0 cX k)
            (fun z => (alRG_cont R x0f cX z).comp (continuous_add_left _))
            (NS + 1) _ _ (has_eTG hM hx0 cX rX k)
            (fun z => (eRG_cont R x0f cX rr z).comp (continuous_add_left _))
    have := lhasT_fold hC 16
    intro d hd n
    refine has_congr (this d hd n) fun v z _ => ?_
    beta_reduce
    split_ifs with hn
    · exact cells16 ((eRG_cont R x0f cX rr z).mul ((alRG_cont R x0f cX z).pow n))
    · simp

theorem alRG_le_amax {T : ℕ} {M : CurveM} {R : CurveR} (hM : M.Sound R) {x0 : TM} {x0f : ℝ → ℝ}
        (hx0 : x0.Has (uDT T) (fun _ t => x0f t)) (cX : ℤ)
        (hok : ∀ k < 16, (alCellG T M x0 cX k).ok = true)
        {z u : ℝ} (hz : |z| ≤ G T) (hu : |u| ≤ 1) : |alRG R x0f cX z u| ≤ G (amaxG T M x0 cX) := by
    rw [abs_le] at hu
    set t := (u + 1) * 8 with ht
    have t0 : 0 ≤ t := by rw [ht]; nlinarith
    have t1 : t ≤ 16 := by rw [ht]; nlinarith
    set k := min ⌊t⌋₊ 15 with hk
    have k16 : k < 16 := by omega
    have a1 : (k : ℝ) ≤ t := le_trans (by exact_mod_cast min_le_left _ _) (Nat.floor_le t0)
    have a2 : t ≤ k + 1 := by
        rcases le_total ⌊t⌋₊ 15 with h | h
        · rw [hk, min_eq_left h]; exact (Nat.lt_floor_add_one t).le
        · rw [hk, min_eq_right h]; norm_num; linarith
    have hv : In (uDT T) (u - F (ucOf k)) z := by
        refine ⟨?_, hz⟩
        rw [F_ucOf, show G (uDT T).h = 1 / 16 by simp only [uDT, G]; norm_num [Bn], abs_le]
        constructor <;> linarith
    have h := rng_le (has_alCellG hM hx0 cX k) (hok k k16) hv
    simp only [add_sub_cancel] at h
    exact h.trans (G_mono (le_foldl_max (fun k => rng (uDT T) (alCellG T M x0 cX k)) 16 k k16))

/-! ### The Nine frame -/

theorem has_zT (d : Dom) (zc : ℤ) : (zT zc).Has d (fun _ t => F zc + t) := by
    intro _ v t _
    simp only [zT, eval_single, aff, F_Bn, one_mul, sub_self, abs_zero, G, Nat.cast_zero, zero_div,
        zero_mul, add_zero, le_refl]

theorem has_nineT (d : Dom) (zc : ℤ) (c : Fin 10 → ℤ) :
        (nineT d zc c).Has d (fun _ t => Cal.Nine.eval c (F zc + t)) := by
    have hX := has_zT d zc
    have hco : ∀ j, ((fun j => if h : j < 10 then cst (c ⟨j, h⟩ * Bn / 10 ^ 14) 1 else zeroT) j).Has d
            (fun _ _ => if h : j < 10 then (c ⟨j, h⟩ : ℝ) / (10 ^ 14 : ℕ) else 0) := by
        intro j
        by_cases h : j < 10
        · simp only [h, dif_pos]
          apply has_cst d
          have := F_floor_div (c ⟨j, h⟩) (D := 10 ^ 14) (by positivity)
          rwa [show ((10 ^ 14 : ℕ) : ℤ) = 10 ^ 14 by norm_num] at this
        · simp only [h, dif_neg, not_false_eq_true]
          exact has_zero d
    have h1 := has_chebSum hX hco 10 0 one (zT zc) zeroT (fun _ _ => 0)
        (has_congr (has_one _) fun v z _ => by simp [Reference.mode])
        (has_congr hX fun v z _ => by simp [Reference.mode]) (has_zero _)
    refine has_congr h1 fun v t _ => ?_
    simp only [zero_add, Cal.Nine.eval]
    rw [Finset.sum_div, ← Fin.sum_univ_eq_sum_range
        (fun m => (if h : m < 10 then (c ⟨m, h⟩ : ℝ) / (10 ^ 14 : ℕ) else 0) *
            Reference.mode (F zc + t) m) 10]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Fin.is_lt, dif_pos, Fin.eta]
    push_cast
    ring

/-- The left curve `i` of the Nine frame at the phase `F zc + t`. -/
noncomputable def nineR (zc : ℤ) (i : Fin 5) : CurveR where
    a t := -Cal.Nine.eval (Cal.Nine.edges i) (F zc + t)
    b t := -Cal.Nine.eval (Cal.Nine.edges (i - 1)) (F zc + t)
    co j t := if h : j < 16 then Cal.Nine.eval (Cal.Nine.curves i ⟨j, h⟩) (F zc + t) else 0

theorem nine_sound (zc : ℤ) (i : Fin 5) : (nineM zc i).Sound (nineR zc i) := by
    intro d
    refine ⟨has_neg (has_nineT d zc _), has_neg (has_nineT d zc _), fun j => ?_⟩
    by_cases h : j < 16
    · simp only [nineM, nineR, h, dif_pos]; exact has_nineT d zc _
    · simp only [nineM, nineR, h, dif_neg, not_false_eq_true]; exact has_zero d

end Witsenhausen.Anchor.Discharge.EndsTM
