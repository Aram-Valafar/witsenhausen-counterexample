import Discharge.EndsSound

/-! Soundness of the band moments: `band i cX rX` encloses the moments
`∫_{-1}^{1} E α^n du` of the left curve `i`. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor Real MeasureTheory

theorem mode_cont (n : ℕ) : Continuous fun x => Reference.mode x n := by
    induction n using Nat.twoStepInduction with
    | zero => simp only [Reference.mode]; fun_prop
    | one => simp only [Reference.mode]; fun_prop
    | more n h k =>
        simp only [Reference.mode]
        exact ((continuous_const.mul continuous_id).mul k).sub h

/-- A list of models in `z` alone, valid on every domain with `t0 = Z0`. -/
def LHas (L : List TM) (f : ℕ → ℝ → ℝ) : Prop :=
    ∀ d : Dom, d.t0 = Z0 → ∀ n, (L.getD n zeroT).Has d (fun _ z => f n z)

theorem zero_of_has {d : Dom} {h : ℝ → ℝ → ℝ} (H : zeroT.Has d h) {v z : ℝ} (hd : In d v z) :
        h v z = 0 := by
    have := H rfl v z hd
    simpa [zeroT, eval, G] using this

theorem lhas_add : ∀ {L M : List TM} {f g : ℕ → ℝ → ℝ}, LHas L f → LHas M g →
        LHas (addLists L M) (fun n z => f n z + g n z)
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
            have ih := lhas_add (L := r) (M := l) (f := fun n z => f (n + 1) z)
                (g := fun n z => g (n + 1) z) (fun d hd n => by simpa using hL d hd (n + 1))
                (fun d hd n => by simpa using hM d hd (n + 1))
            simpa [addLists] using ih d hd n

theorem lhas_fold {C : ℕ → List TM} {c : ℕ → ℕ → ℝ → ℝ} (hC : ∀ k, LHas (C k) (c k)) :
        ∀ K, LHas ((List.range K).foldl (fun acc k => addLists acc (C k)) [])
            (fun n z => ∑ k ∈ Finset.range K, c k n z)
    | 0 => by
        intro d _ n
        simpa using has_zero d
    | K + 1 => by
        rw [List.range_succ, List.foldl_append]
        simp only [List.foldl_cons, List.foldl_nil, Finset.sum_range_succ]
        exact lhas_add (lhas_fold hC K) (hC K)

theorem has_moms {al : TM} {A : ℝ → ℝ → ℝ} (hal : al.Has uD A) (hAc : ∀ z, Continuous fun v => A v z) :
        ∀ N (e : TM) (E : ℝ → ℝ → ℝ), e.Has uD E → (∀ z, Continuous fun v => E v z) →
        LHas (moms uD 4 al N e) (fun n z => if n < N then
            ∫ v in -(1 / 2 ^ 4 : ℝ)..(1 / 2 ^ 4), E v z * A v z ^ n else 0)
    | 0, e, E, _, _ => by
        intro d _ n
        simpa [moms] using has_zero d
    | N + 1, e, E, he, hEc => by
        intro d hd n
        have hh : G uD.h = 1 / 2 ^ 4 := by
            simp only [uD, G]; norm_num [Bn]
        cases n with
        | zero =>
            have := has_intT hh he (fun z _ => hEc z) d (by rw [hd]; rfl)
            simpa [moms] using this
        | succ n =>
            have ih := has_moms hal hAc N (mul uD e al) (fun v z => E v z * A v z)
                (has_mul he hal) (fun z => (hEc z).mul (hAc z)) d hd n
            simp only [moms, List.getD_cons_succ]
            refine has_congr ih fun v z _ => ?_
            simp only [Nat.add_lt_add_iff_right]
            split_ifs
            · congr 1; funext x; ring
            · rfl

/-! ### The real quantities of one band -/

noncomputable def aR (i : Fin 6) (z : ℝ) : ℝ := -Reference.phasePoly (Reference.edges i) z
noncomputable def midR (i : Fin 6) (z : ℝ) : ℝ := (aR i z + aR (i - 1) z) * (1 / 2)
noncomputable def halfR (i : Fin 6) (z : ℝ) : ℝ := (aR (i - 1) z - aR i z) * (1 / 2)

/-- The weight of the band at `u`: Gaussian in `α`, source density, Jacobian. -/
noncomputable def eR (i : Fin 6) (cX : ℤ) (rr z u : ℝ) : ℝ :=
    exp (alR i cX z u * alR i cX z u * (-(1 / 2))) *
        (exp (((midR i z + halfR i z * u) * (midR i z + halfR i z * u) + rr) * (-(1 / 50))) *
            halfR i z)

noncomputable def nuR (i : Fin 6) (cX : ℤ) (rr : ℝ) (n : ℕ) (z : ℝ) : ℝ :=
    ∫ u in (-1 : ℝ)..1, eR i cX rr z u * alR i cX z u ^ n

theorem alR_cont (i : Fin 6) (cX : ℤ) (z : ℝ) : Continuous (alR i cX z) := by
    unfold alR
    exact ((continuous_finset_sum _ fun m _ =>
        continuous_const.mul ((mode_cont m).comp continuous_neg)).neg.sub continuous_const).sub
        continuous_const

theorem eR_cont (i : Fin 6) (cX : ℤ) (rr z : ℝ) : Continuous (eR i cX rr z) := by
    have := alR_cont i cX z
    unfold eR
    fun_prop

theorem F_hz : F (↑Bn / 2) = 1 / 2 := by unfold F; norm_num [Bn]

theorem F_ucOf (k : ℕ) : F (ucOf k) = -1 + (2 * k + 1) / 16 := by
    unfold F ucOf
    rw [show (Bn / 16 : ℕ) = 1152921504606846976 by norm_num [Bn]]
    push_cast; rw [Bn_eq]; ring

/-- The model `e` of one cell. -/
def eT (i : Fin 6) (cX rX : ℤ) (k : ℕ) : TM :=
    let d := uD
    let uc := ucOf k
    let al := alCell i cX x0T k
    let a := neg (zpoly (Reference.edges i))
    let b := neg (zpoly (Reference.edges (i - 1)))
    let mid := mul d (add a b) (cst (Bn / 2) 0)
    let half := mul d (sub b a) (cst (Bn / 2) 0)
    let x := add mid (mul d half (var uc))
    let arg := mul d (addc (mul d x x) (-(rX * rX / Bn))) (ivc (-(Bn / 50 : ℕ) - 1) (-(Bn / 50 : ℕ)))
    let w := mul d (expT d 16 arg) half
    mul d (expT d 16 (mul d (mul d al al) (cst (-(Bn / 2 : ℕ)) 0))) w

theorem bandCell_eq (i : Fin 6) (cX rX : ℤ) (k : ℕ) :
        bandCell i cX rX x0T k = moms uD 4 (alCell i cX x0T k) (NS + 1) (eT i cX rX k) := rfl

theorem has_eT (i : Fin 6) (cX rX : ℤ) (k : ℕ) :
        (eT i cX rX k).Has uD (fun v z => eR i cX (F (-(rX * rX / Bn))) z (F (ucOf k) + v)) := by
    have hd0 : uD.t0 = Z0 := rfl
    have hal := has_alCell i cX k
    have ha := has_neg (has_zpoly uD hd0 (Reference.edges i))
    have hb := has_neg (has_zpoly uD hd0 (Reference.edges (i - 1)))
    have hh : (cst (↑Bn / 2) 0).Has uD (fun _ _ => (1 / 2 : ℝ)) := has_cst uD (by rw [F_hz]; simp [G])
    have hmid := has_mul (has_add ha hb) hh
    have hhalf := has_mul (has_sub hb ha) hh
    have hx := has_add hmid (has_mul hhalf (has_var uD (ucOf k)))
    have h50 : (ivc (-(Bn / 50 : ℕ) - 1) (-(Bn / 50 : ℕ))).Has uD (fun _ _ => (-(1 / 50) : ℝ)) := by
        apply has_ivc <;> unfold F <;> rw [Bn_eq] <;> norm_num [Bn]
    have harg := has_mul (has_addc (has_mul hx hx) (-(rX * rX / Bn))) h50
    have hw := has_mul (has_expT (K := 16) harg) hhalf
    have h2 : (cst (-(Bn / 2 : ℕ)) 0).Has uD (fun _ _ => (-(1 / 2) : ℝ)) :=
        has_cst uD (by rw [F_neghalf]; simp [G])
    have he := has_mul (has_expT (K := 16) (has_mul (has_mul hal hal) h2)) hw
    refine has_congr he fun v z _ => ?_
    simp only [eR, midR, halfR, aR]

theorem cells16 {f : ℝ → ℝ} (hf : Continuous f) :
        ∑ k ∈ Finset.range 16, ∫ v in -(1 / 2 ^ 4 : ℝ)..(1 / 2 ^ 4), f (F (ucOf k) + v) =
            ∫ u in (-1 : ℝ)..1, f u := by
    have e (k : ℕ) : ∫ v in -(1 / 2 ^ 4 : ℝ)..(1 / 2 ^ 4), f (F (ucOf k) + v) =
            ∫ u in (-1 + k / 8 : ℝ)..(-1 + (k + 1 : ℕ) / 8), f u := by
        rw [intervalIntegral.integral_comp_add_left f (F (ucOf k)), F_ucOf]
        push_cast
        congr 1 <;> ring
    simp_rw [e]
    rw [intervalIntegral.sum_integral_adjacent_intervals (a := fun k : ℕ => (-1 + k / 8 : ℝ))
        (fun k _ => hf.intervalIntegrable _ _)]
    norm_num

theorem band_has (i : Fin 6) (cX rX : ℤ) :
        LHas (band i cX rX) (fun n z => if n < 25 then nuR i cX (F (-(rX * rX / Bn))) n z else 0) := by
    set rr := F (-(rX * rX / Bn))
    have hC : ∀ k, LHas (bandCell i cX rX x0T k) (fun n z => if n < 25 then
            ∫ v in -(1 / 2 ^ 4 : ℝ)..(1 / 2 ^ 4),
                (fun u => eR i cX rr z u * alR i cX z u ^ n) (F (ucOf k) + v) else 0) := by
        intro k
        rw [bandCell_eq]
        exact has_moms (has_alCell i cX k) (fun z => (alR_cont i cX z).comp (continuous_add_left _))
            (NS + 1) _ _ (has_eT i cX rX k) (fun z => (eR_cont i cX rr z).comp (continuous_add_left _))
    have := lhas_fold hC 16
    intro d hd n
    refine has_congr (this d hd n) fun v z _ => ?_
    beta_reduce
    split_ifs with hn
    · exact cells16 ((eR_cont i cX rr z).mul ((alR_cont i cX z).pow n))
    · simp

end Witsenhausen.Anchor.Discharge.EndsTM
