import Discharge.Inside
import Discharge.Exp
import AnchorStageH

/-! Eight clean premise leaves across Stages A, D, F and H:
- `LocationCells.prices.table.rows/∀.range` and `rows/∀.close/∀.l`
- `CenterCells.middle.payment/∀.limits` (3 leaves)
- `ValueCells.first.price/∀.width` and `ValueCells.second.price/∀.width`
- `CoreCells.start.tube` (first discharged leaf of `CoreCells`) -/

open Set

namespace Witsenhausen.Anchor.Discharge.QuickLeaves

open Reference

noncomputable section

/-! ### Stage D: TerminalGrid knot range and threshold nonnegativity -/

theorem terminal_knot_range (i : Fin 289) :
        TerminalGrid.knot i ∈ Icc (384 : ℝ) 24576 := by
    unfold TerminalGrid.knot
    have hi : i.val ≤ 288 := Nat.le_of_lt_succ i.isLt
    constructor
    · have h1 : (1 : ℝ) ≤ (2 : ℝ) ^ (i.val / 48) :=
          one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2)
      have h2 : (1 : ℝ) ≤ 1 + ((i.val % 48 : ℕ) : ℝ) / 48 :=
          le_add_of_nonneg_right (by positivity)
      nlinarith
    · rcases eq_or_lt_of_le hi with h | h
      · rw [h]; norm_num
      · have hq : i.val / 48 ≤ 5 := by omega
        have hr : i.val % 48 ≤ 47 := Nat.le_of_lt_succ (Nat.mod_lt _ (by norm_num))
        have hp : (2 : ℝ) ^ (i.val / 48) ≤ (2 : ℝ) ^ 5 :=
            pow_le_pow_right₀ (by norm_num) hq
        have hf : (1 : ℝ) + ((i.val % 48 : ℕ) : ℝ) / 48 ≤ 1 + (47 : ℝ) / 48 := by
            gcongr
            exact_mod_cast hr
        calc 384 * (2 : ℝ) ^ (i.val / 48) * (1 + ((i.val % 48 : ℕ) : ℝ) / 48)
              ≤ 384 * (2 : ℝ) ^ 5 * (1 + 47 / 48) := by
                    apply mul_le_mul (mul_le_mul_of_nonneg_left hp (by norm_num)) hf
                        (by positivity) (by norm_num)
            _ ≤ 24576 := by norm_num

theorem terminal_close_threshold (i : Fin 289) (d : ℝ) (hd : d ∈ Icc (43 / 8 : ℝ) 6) :
        0 ≤ Binary.threshold 0.362 (TerminalGrid.knot i) d := by
    unfold Binary.threshold
    have hM := terminal_knot_range i
    have hM_pos : 0 < TerminalGrid.knot i := lt_of_lt_of_le (by norm_num) hM.1
    have hlog : Real.log (TerminalGrid.knot i) ≤ 10.2 := by
        rw [Real.log_le_iff_le_exp hM_pos]
        have hexp : (24576 : ℝ) ≤ Real.exp 10.2 := by exp_bound
        exact hM.2.trans hexp
    have hd_pos : 0 < d := lt_of_lt_of_le (by norm_num) hd.1
    rw [sub_nonneg, div_le_iff₀ hd_pos]
    nlinarith [hd.1, hlog]

/-! ### Stage A: MiddleCells.payment limits (3 leaves) -/

theorem middle_payment_limits (l r d e R t a : ℝ)
        (hl : l ≤ 0) (hr : 0 ≤ r) (hw : r - l ≤ 1)
        (_ : 5.125 ≤ d - r) (_ : d ≤ 8.625) (_ : 5.125 ≤ e)
        (_ : R ∈ Icc (0 : ℝ) 2) (ht : 1.9 ≤ t) (_ : t ≤ d)
        (_ : a ∈ Icc l r) (_ : phi (t - d - 0.5) ≤ 9 * phi (t - a)) :
        -1 ≤ l ∧ r ≤ 1 ∧ 1 < t :=
    ⟨by linarith, by linarith, by linarith⟩

/-! ### Stage H: Frozen price width bounds (`|u| ≤ 46` and `|u| ≤ 55`) -/

private theorem ref_curve_zero_abs :
        ∀ k : Index,
            (∑ j : Fin 16, |Reference.curves k j 0 - Reference.curves k j 2 + Reference.curves k j 4|)
                ≤ 36200000000000000 := by
    decide +kernel

private theorem phasePoly_zero (c : Fin 6 → ℤ) :
        Reference.phasePoly c 0 = ((c 0 - c 2 + c 4 : ℤ) : ℝ) / 10^15 := by
    unfold Reference.phasePoly
    push_cast
    ring

private theorem ref_signal_zero_abs (k : Index) {z : ℝ} (hz : z ∈ Icc (prev k 0) (base k)) :
        |Reference.signal k 0 z| ≤ 36.2 := by
    have hlt : prev k 0 < base k := by
        fin_cases k <;> simp [prev, cut_zero, base] <;> norm_num
    have hw : |2 * (z - prev k 0) / (cut k 0 - prev k 0) - 1| ≤ 1 := by
        rw [cut_zero]
        have hd : 0 < base k - prev k 0 := sub_pos.mpr hlt
        have q0 : 0 ≤ (z - prev k 0) / (base k - prev k 0) :=
            div_nonneg (sub_nonneg.mpr hz.1) hd.le
        have q1 : (z - prev k 0) / (base k - prev k 0) ≤ 1 :=
            (div_le_one hd).mpr (sub_le_sub_right hz.2 _)
        rw [mul_div_assoc, abs_le]
        constructor <;> linarith
    unfold Reference.signal
    dsimp only
    calc |∑ j : Fin 16, phasePoly (Reference.curves k j) 0 * mode _ j|
          ≤ ∑ j : Fin 16, |phasePoly (Reference.curves k j) 0 * mode _ j| :=
                Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ j : Fin 16, |phasePoly (Reference.curves k j) 0| := by
                apply Finset.sum_le_sum
                intro j _
                rw [abs_mul]
                exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hw j.val)
        _ = ((∑ j : Fin 16, |Reference.curves k j 0 - Reference.curves k j 2 +
                Reference.curves k j 4| : ℤ) : ℝ) / 10^15 := by
                simp only [phasePoly_zero, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^15),
                    ← Finset.sum_div]
                push_cast
                rfl
        _ ≤ (36200000000000000 : ℝ) / 10^15 := by
                apply div_le_div_of_nonneg_right _ (by norm_num)
                exact_mod_cast ref_curve_zero_abs k
        _ = 36.2 := by norm_num

private theorem nominal_mem (k : Index) {u v x : ℝ} (huv : u < v)
        (hlo : prev k 0 < base k)
        (hspan : base k - prev k 0 - 1 < v - u) (hx : x ∈ Icc u v) :
        nominal k u v x ∈ Icc (prev k 0) (base k) := by
    unfold nominal
    dsimp only
    by_cases hk : k = 0
    · rw [if_pos hk]
      have hd : 0 < v - u := sub_pos.mpr huv
      have q0 : 0 ≤ (x - u) / (v - u) := div_nonneg (sub_nonneg.mpr hx.1) hd.le
      have q1 : (x - u) / (v - u) ≤ 1 := (div_le_one hd).mpr (sub_le_sub_right hx.2 _)
      have hba : 0 < base k - prev k 0 := sub_pos.mpr hlo
      rw [mul_div_right_comm]
      constructor
      · linarith [mul_nonneg q0 hba.le]
      · nlinarith
    · rw [if_neg hk]
      set w := u + (base k - prev k 0 - 1)
      have hwv : 0 < v - w := by unfold w; linarith
      split
      · next hxw =>
          constructor
          · linarith [hx.1]
          · linarith [hxw]
      · next hxw =>
          have h1' : (v - x) / (v - w) ≤ 1 := (div_le_one hwv).mpr (by linarith)
          have h0' : 0 ≤ (v - x) / (v - w) := div_nonneg (sub_nonneg.mpr hx.2) hwv.le
          have hba1 : (1 : ℝ) ≤ base k - prev k 0 := by
              fin_cases k <;> simp [prev, cut_zero, base] at * <;> norm_num
          constructor <;> linarith

private theorem profileRadius_le (k : Index) (z : ℝ) : profileRadius k z ≤ 0.0034 := by
    unfold profileRadius
    split_ifs <;> norm_num

private theorem prev_lt_base (m : Index) : prev m 0 < base m := by
    fin_cases m <;> simp [prev, cut_zero, base] <;> norm_num

private theorem stop_eq {n : ℕ} (T : Frozen.Cuts n) (R : ℝ) (i : Frozen.Slot n)
        (m : ℕ) (hm : m < n) (him : i.val = m) : Frozen.stop T R i = T ⟨m, hm⟩ := by
    have h1 : i = Fin.castSucc ⟨m, hm⟩ := Fin.ext him
    rw [h1]
    unfold Frozen.stop
    exact Fin.snoc_castSucc (α := fun _ => ℝ) R T ⟨m, hm⟩

private theorem stop_last {n : ℕ} (T : Frozen.Cuts n) (R : ℝ) :
        Frozen.stop T R (Fin.last n) = R := by
    unfold Frozen.stop
    exact Fin.snoc_last (α := fun _ => ℝ) R T

private theorem start_eq {n : ℕ} (T : Frozen.Cuts n) (i : Frozen.Slot n)
        (m : ℕ) (hm : m < n) (him : i.val = m + 1) : Frozen.start T i = T ⟨m, hm⟩ := by
    have h1 : i = Fin.succ ⟨m, hm⟩ := Fin.ext him
    rw [h1]
    unfold Frozen.start
    exact Fin.cons_succ (α := fun _ => ℝ) 0 T ⟨m, hm⟩

private theorem box_inner_abs {n : ℕ} (hn : 6 ≤ n) (X : Frozen.Layout n) (R : ℝ)
        (i : Frozen.Slot n) (hi : i.val < 6)
        {x u : ℝ} (hx : x ∈ Frozen.part X.cuts R i) (hu : X.box R i x u)
        (hcuts : ∀ j : Fin 5, X.cuts ⟨j.val, by omega⟩ ∈
            Icc (Frozen.innerWindows j).1 (Frozen.innerWindows j).2)
        (hc5 : X.cuts ⟨5, by omega⟩ ∈ Icc (40.312 : ℝ) 40.432) :
        |u| ≤ 37 := by
    set k : Index := ⟨i.val, hi⟩
    set v := Frozen.stop X.cuts R i
    set a := if i.val = 0 then -v else Frozen.start X.cuts i
    have hbox : |u - Reference.signal k 0 (nominal k a v x)| ≤ profileRadius k (nominal k a v x) := by
        simpa [Frozen.Layout.box, hi, k, a, v] using hu
    have hxa : x ∈ Icc a v := by
        have hp : x ∈ Ioo (Frozen.start X.cuts i) (Frozen.stop X.cuts R i) := hx
        by_cases h0 : i.val = 0
        · have hs : Frozen.start X.cuts i = 0 := by
              have : i = 0 := Fin.ext h0
              simp [this, Frozen.start]
          have hv : 0 < v := by linarith [hp.1, hp.2, hs]
          simp only [a, h0, if_true]
          exact ⟨by linarith [hp.1, hs], hp.2.le⟩
        · simp only [a, h0, if_false]
          exact ⟨hp.1.le, hp.2.le⟩
    have hlo : prev k 0 < base k := prev_lt_base k
    have hge : 6 < v - a ∧ base k - prev k 0 - 1 < v - a := by
        have h0 : X.cuts ⟨0, by omega⟩ ∈ Icc (3.294624623518283 - 1e-7 : ℝ) (3.294624623518283 + 1e-7) := hcuts 0
        have h1 : X.cuts ⟨1, by omega⟩ ∈ Icc (9.963610305449927 - 1e-7 : ℝ) (9.963610305449927 + 1e-7) := hcuts 1
        have h2 : X.cuts ⟨2, by omega⟩ ∈ Icc (16.872317120805644 - 1e-7 : ℝ) (16.872317120805644 + 1e-7) := hcuts 2
        have h3 : X.cuts ⟨3, by omega⟩ ∈ Icc (24.168841239096252 - 1e-7 : ℝ) (24.168841239096252 + 1e-7) := hcuts 3
        have h4 : X.cuts ⟨4, by omega⟩ ∈ Icc (31.972097192235628 - 0.00004 : ℝ) (31.972097192235628 + 0.00004) := hcuts 4
        have hv_eq (m : ℕ) (hm : m < 6) (hj : i.val = m) :
                v = X.cuts ⟨m, by omega⟩ := stop_eq X.cuts R i m (by omega) hj
        have ha_eq (m : ℕ) (hm : m < 5) (hj : i.val = m + 1) :
                a = X.cuts ⟨m, by omega⟩ := by
            have hnz : i.val ≠ 0 := by omega
            simp only [a, hnz, if_false]
            exact start_eq X.cuts i m (by omega) hj
        have hcases : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 ∨ i.val = 4 ∨ i.val = 5 := by
            omega
        rcases hcases with e | e | e | e | e | e
        · have hv0 := hv_eq 0 (by omega) e
          have ha0 : a = -v := by simp [a, e]
          have hk0 : k = 0 := Fin.ext e
          rw [hk0, ha0, hv0]
          have hb0 : base 0 = 3.294624623518283 := rfl
          have hp0 : prev 0 0 = -3.294624623518283 := by simp [prev, cut_zero, hb0]
          rw [hb0, hp0]
          constructor <;> linarith [h0.1, h0.2]
        · have hv1 := hv_eq 1 (by omega) e; have ha1 := ha_eq 0 (by omega) e
          have hk1 : k = 1 := Fin.ext e
          rw [hk1, ha1, hv1]
          have hb1 : base 1 = 9.963610305449927 := rfl
          have hp1 : prev 1 0 = 3.294624623518283 := by change cut 0 0 = _; rw [cut_zero]; rfl
          rw [hb1, hp1]
          constructor <;> linarith [h0.1, h0.2, h1.1, h1.2]
        · have hv2 := hv_eq 2 (by omega) e; have ha2 := ha_eq 1 (by omega) e
          have hk2 : k = 2 := Fin.ext e
          rw [hk2, ha2, hv2]
          have hb2 : base 2 = 16.872317120805644 := rfl
          have hp2 : prev 2 0 = 9.963610305449927 := by change cut 1 0 = _; rw [cut_zero]; rfl
          rw [hb2, hp2]
          constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
        · have hv3 := hv_eq 3 (by omega) e; have ha3 := ha_eq 2 (by omega) e
          have hk3 : k = 3 := Fin.ext e
          rw [hk3, ha3, hv3]
          have hb3 : base 3 = 24.168841239096252 := rfl
          have hp3 : prev 3 0 = 16.872317120805644 := by change cut 2 0 = _; rw [cut_zero]; rfl
          rw [hb3, hp3]
          constructor <;> linarith [h2.1, h2.2, h3.1, h3.2]
        · have hv4 := hv_eq 4 (by omega) e; have ha4 := ha_eq 3 (by omega) e
          have hk4 : k = 4 := Fin.ext e
          rw [hk4, ha4, hv4]
          have hb4 : base 4 = 31.972097192235628 := rfl
          have hp4 : prev 4 0 = 24.168841239096252 := by change cut 3 0 = _; rw [cut_zero]; rfl
          rw [hb4, hp4]
          constructor <;> linarith [h3.1, h3.2, h4.1, h4.2]
        · have hv5 := hv_eq 5 (by omega) e; have ha5 := ha_eq 4 (by omega) e
          have hk5 : k = 5 := Fin.ext e
          rw [hk5, ha5, hv5]
          have hb5 : base 5 = 40.375 := rfl
          have hp5 : prev 5 0 = 31.972097192235628 := by change cut 4 0 = _; rw [cut_zero]; rfl
          rw [hb5, hp5]
          constructor <;> linarith [h4.1, h4.2, hc5.1, hc5.2]
    have hnom := nominal_mem k (by linarith [hge.1]) hlo hge.2 hxa
    have hsig := ref_signal_zero_abs k hnom
    have hrad := profileRadius_le k (nominal k a v x)
    have htri : |u| ≤ |u - Reference.signal k 0 (nominal k a v x)| +
            |Reference.signal k 0 (nominal k a v x)| := by
        simpa using abs_add_le (u - Reference.signal k 0 (nominal k a v x))
            (Reference.signal k 0 (nominal k a v x))
    linarith [hbox, hsig, hrad, htri]

theorem first_price_width (X : Frozen.Layout 6) (ha : Frozen.narrow.accepts X)
        (_ : Frozen.valid X.cuts Frozen.small.R)
        (i : Frozen.Slot 6) (x : ℝ) (hx : x ∈ Frozen.part X.cuts Frozen.small.R i)
        (u : ℝ) (hu : X.box Frozen.small.R i x u) : |u| ≤ 46 := by
    by_cases hi : i.val < 6
    · have h1 := box_inner_abs (by decide) X Frozen.small.R i hi hx hu
          (fun j => by simpa [Frozen.narrow, Fin.snoc_castSucc] using ha.1 j.castSucc)
          (by simpa [Frozen.narrow, Fin.snoc_last] using ha.1 (Fin.last 5))
      linarith
    · have hi6 : i = Fin.last 6 := Fin.ext (by have := i.isLt; simp; omega)
      subst hi6
      have hbox : u ∈ Icc (X.outgoing (Fin.last 6))
              (X.outgoing (Fin.last 6) + (x - Frozen.start X.cuts (Fin.last 6)) / 23) := by
          simpa [Frozen.Layout.box] using hu
      have hout : X.outgoing (Fin.last 6) ∈ Icc (44.441 : ℝ) 44.709 := by
          simpa [Frozen.narrow, Fin.snoc_last] using ha.2 (Fin.last 6)
      have hc5 : X.cuts (Fin.last 5) ∈ Icc (40.312 : ℝ) 40.432 := by
          simpa [Frozen.narrow, Fin.snoc_last] using ha.1 (Fin.last 5)
      have hs : Frozen.start X.cuts (Fin.last 6) = X.cuts (Fin.last 5) :=
          start_eq X.cuts (Fin.last 6) 5 (by decide) rfl
      have hx1 : X.cuts (Fin.last 5) < x := by
          have := hx.1; rwa [hs] at this
      have hx2 : x < 47.55 := by
          have := hx.2
          rwa [stop_last] at this
      rw [hs] at hbox
      rw [abs_le]
      constructor <;> linarith [hbox.1, hbox.2, hout.1, hout.2, hc5.1, hx1, hx2]

theorem second_price_width (X : Frozen.Layout 7) (ha : Frozen.wider.accepts X)
        (_ : Frozen.valid X.cuts Frozen.large.R)
        (i : Frozen.Slot 7) (x : ℝ) (hx : x ∈ Frozen.part X.cuts Frozen.large.R i)
        (u : ℝ) (hu : X.box Frozen.large.R i x u) : |u| ≤ 55 := by
    by_cases hi : i.val < 6
    · have h1 := box_inner_abs (by decide) X Frozen.large.R i hi hx hu
          (fun j => by
              have h := ha.1 j.castSucc.castSucc
              simpa [Frozen.wider, Fin.snoc_castSucc] using h)
          (by
              have h := ha.1 ⟨5, by decide⟩
              have h' : X.cuts ⟨5, by decide⟩ ∈ Icc (40.36884 : ℝ) 40.37449 := by
                  simpa [Frozen.wider, Fin.snoc_castSucc, Fin.snoc_last] using h
              exact ⟨by linarith [h'.1], by linarith [h'.2]⟩)
      linarith
    · have h67 : i = ⟨6, by decide⟩ ∨ i = Fin.last 7 := by
          have hlt : i.val < 8 := i.isLt
          have hge6 : 6 ≤ i.val := Nat.le_of_not_lt hi
          rcases Nat.eq_or_lt_of_le hge6 with e | e
          · exact Or.inl (Fin.ext e.symm)
          · exact Or.inr (Fin.ext (by simp; omega))
      rcases h67 with rfl | rfl
      · have hbox : u ∈ Icc (X.outgoing ⟨6, by decide⟩)
                (X.outgoing ⟨6, by decide⟩ + (x - Frozen.start X.cuts ⟨6, by decide⟩) / 23) := by
            simpa [Frozen.Layout.box] using hu
        have hout : X.outgoing ⟨6, by decide⟩ ∈ Icc (44.57489 : ℝ) 44.60836 := by
            have h := ha.2 ⟨6, by decide⟩
            simpa [Frozen.wider, Fin.snoc_castSucc, Fin.snoc_last] using h
        have hc5 : X.cuts ⟨5, by decide⟩ ∈ Icc (40.36884 : ℝ) 40.37449 := by
            have h := ha.1 ⟨5, by decide⟩
            simpa [Frozen.wider, Fin.snoc_castSucc, Fin.snoc_last] using h
        have hc6 : X.cuts ⟨6, by decide⟩ ∈ Icc (49.353 : ℝ) 49.534 := by
            have h := ha.1 ⟨6, by decide⟩
            simpa [Frozen.wider, Fin.snoc_last] using h
        have hs : Frozen.start X.cuts ⟨6, by decide⟩ = X.cuts ⟨5, by decide⟩ :=
            start_eq X.cuts ⟨6, by decide⟩ 5 (by decide) rfl
        have he : Frozen.stop X.cuts Frozen.large.R ⟨6, by decide⟩ = X.cuts ⟨6, by decide⟩ :=
            stop_eq X.cuts Frozen.large.R ⟨6, by decide⟩ 6 (by decide) rfl
        have hx1 : X.cuts ⟨5, by decide⟩ < x := by
            have := hx.1; rwa [hs] at this
        have hx2 : x < X.cuts ⟨6, by decide⟩ := by
            have := hx.2; rwa [he] at this
        rw [hs] at hbox
        rw [abs_le]
        constructor <;> linarith [hbox.1, hbox.2, hout.1, hout.2, hc5.1, hc6.2, hx1, hx2]
      · have hbox : u ∈ Icc (X.outgoing (Fin.last 7))
                (X.outgoing (Fin.last 7) + (x - Frozen.start X.cuts (Fin.last 7)) / 23) := by
            simpa [Frozen.Layout.box] using hu
        have hout : X.outgoing (Fin.last 7) ∈ Icc (53.867 : ℝ) 54.144 := by
            simpa [Frozen.wider, Fin.snoc_last] using ha.2 (Fin.last 7)
        have hc6 : X.cuts (Fin.last 6) ∈ Icc (49.353 : ℝ) 49.534 := by
            simpa [Frozen.wider, Fin.snoc_last] using ha.1 (Fin.last 6)
        have hs : Frozen.start X.cuts (Fin.last 7) = X.cuts (Fin.last 6) :=
            start_eq X.cuts (Fin.last 7) 6 (by decide) rfl
        have hx1 : X.cuts (Fin.last 6) < x := by
            have := hx.1; rwa [hs] at this
        have hx2 : x < 57.55 := by
            have := hx.2
            rwa [stop_last] at this
        rw [hs] at hbox
        rw [abs_le]
        constructor <;> linarith [hbox.1, hbox.2, hout.1, hout.2, hc6.1, hx1, hx2]

/-! ### Stage F: `CoreCells.start.tube` (first discharged leaf of `CoreCells`) -/

private theorem ref_tube_ints :
        ∀ i : Index,
            (∑ k : Fin 5, |Reference.curves i 0 k.succ|) ≤ 7000000000000 ∧
            (∑ j : Fin 15, ∑ k : Fin 6, |Reference.curves i j.succ k|) ≤ 133000000000000 := by
    decide +kernel

private theorem phasePoly_abs_le (c : Fin 6 → ℤ) {z : ℝ} (hz : |z| ≤ 1) :
        |Reference.phasePoly c z| ≤ ((∑ k : Fin 6, |c k| : ℤ) : ℝ) / 10^15 := by
    have eq : Reference.phasePoly c z =
            ((c 0 : ℝ) * Reference.mode z 0 + (c 1 : ℝ) * Reference.mode z 1 +
             (c 2 : ℝ) * Reference.mode z 2 + (c 3 : ℝ) * Reference.mode z 3 +
             (c 4 : ℝ) * Reference.mode z 4 + (c 5 : ℝ) * Reference.mode z 5) / 10^15 := by
        unfold Reference.phasePoly
        simp only [Reference.mode]
        change ((c 0 : ℝ) + _ + (c 2 : ℝ) * _ + (c 3 : ℝ) * _ + (c 4 : ℝ) * _ + (c 5 : ℝ) * _) / _ = _
        ring
    have hsum : ((∑ k : Fin 6, |c k| : ℤ) : ℝ) =
            |(c 0 : ℝ)| + |(c 1 : ℝ)| + |(c 2 : ℝ)| + |(c 3 : ℝ)| + |(c 4 : ℝ)| + |(c 5 : ℝ)| := by
        simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, Fin.succ_zero_eq_one, Fin.succ_one_eq_two,
            Fin.reduceSucc, Fin.isValue, add_zero]
        push_cast
        ring
    rw [eq, hsum, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^15)]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    have tm (k : Fin 6) (m : ℕ) : |(c k : ℝ) * Reference.mode z m| ≤ |(c k : ℝ)| := by
        rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hz m)
    have a0 := tm 0 0; have a1 := tm 1 1; have a2 := tm 2 2
    have a3 := tm 3 3; have a4 := tm 4 4; have a5 := tm 5 5
    have t1 := abs_add_le ((c 0 : ℝ) * mode z 0 + (c 1 : ℝ) * mode z 1 + (c 2 : ℝ) * mode z 2 +
        (c 3 : ℝ) * mode z 3 + (c 4 : ℝ) * mode z 4) ((c 5 : ℝ) * mode z 5)
    have t2 := abs_add_le ((c 0 : ℝ) * mode z 0 + (c 1 : ℝ) * mode z 1 + (c 2 : ℝ) * mode z 2 +
        (c 3 : ℝ) * mode z 3) ((c 4 : ℝ) * mode z 4)
    have t3 := abs_add_le ((c 0 : ℝ) * mode z 0 + (c 1 : ℝ) * mode z 1 + (c 2 : ℝ) * mode z 2)
        ((c 3 : ℝ) * mode z 3)
    have t4 := abs_add_le ((c 0 : ℝ) * mode z 0 + (c 1 : ℝ) * mode z 1) ((c 2 : ℝ) * mode z 2)
    have t5 := abs_add_le ((c 0 : ℝ) * mode z 0) ((c 1 : ℝ) * mode z 1)
    linarith

private theorem phasePoly_sub_zero (c : Fin 6 → ℤ) {z : ℝ} (hz : |z| ≤ 0.0005) :
        |Reference.phasePoly c z - Reference.phasePoly c 0| ≤
            (0.01 : ℝ) * ((∑ k : Fin 5, |c k.succ| : ℤ) : ℝ) / 10^15 := by
    have eq : Reference.phasePoly c z - Reference.phasePoly c 0 =
            ((c 1 : ℝ) * z + (c 2 : ℝ) * (2 * z^2) + (c 3 : ℝ) * (4 * z^3 - 3 * z) +
             (c 4 : ℝ) * (8 * z^4 - 8 * z^2) + (c 5 : ℝ) * (16 * z^5 - 20 * z^3 + 5 * z)) / 10^15 := by
        unfold Reference.phasePoly
        change ((c 0 : ℝ) + (c 1 : ℝ) * z + (c 2 : ℝ) * (2 * z ^ 2 - 1) + (c 3 : ℝ) * (4 * z ^ 3 - 3 * z) +
            (c 4 : ℝ) * (8 * z ^ 4 - 8 * z ^ 2 + 1) + (c 5 : ℝ) * (16 * z ^ 5 - 20 * z ^ 3 + 5 * z)) / 10 ^ 15 -
            ((c 0 : ℝ) + (c 1 : ℝ) * 0 + (c 2 : ℝ) * (2 * 0 ^ 2 - 1) + (c 3 : ℝ) * (4 * 0 ^ 3 - 3 * 0) +
            (c 4 : ℝ) * (8 * 0 ^ 4 - 8 * 0 ^ 2 + 1) + (c 5 : ℝ) * (16 * 0 ^ 5 - 20 * 0 ^ 3 + 5 * 0)) / 10 ^ 15 = _
        ring
    have hz1 : |z| ≤ 1 := hz.trans (by norm_num)
    have hz2 : |z^2| ≤ 0.0005^2 := by
        rw [abs_pow, sq, sq]; exact mul_le_mul hz hz (abs_nonneg z) (by norm_num)
    have hz3 : |z^3| ≤ 0.0005^2 := by
        rw [abs_pow, pow_succ]
        exact (mul_le_of_le_one_right (by positivity) hz1).trans (by rw [← abs_pow]; exact hz2)
    have hz4 : |z^4| ≤ 0.0005^2 := by
        rw [abs_pow, pow_succ]
        exact (mul_le_of_le_one_right (by positivity) hz1).trans (by rw [← abs_pow]; exact hz3)
    have hz5 : |z^5| ≤ 0.0005^2 := by
        rw [abs_pow, pow_succ]
        exact (mul_le_of_le_one_right (by positivity) hz1).trans (by rw [← abs_pow]; exact hz4)
    have b1 : |z| ≤ 0.01 := hz.trans (by norm_num)
    have b2 : |2 * z^2| ≤ 0.01 := by
        rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]; linarith
    have b3 : |4 * z^3 - 3 * z| ≤ 0.01 := by
        calc |4 * z^3 - 3 * z| ≤ |4 * z^3| + |3 * z| := abs_sub _ _
          _ = 4 * |z^3| + 3 * |z| := by
                rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 4),
                    abs_of_pos (by norm_num : (0 : ℝ) < 3)]
          _ ≤ 0.01 := by linarith
    have b4 : |8 * z^4 - 8 * z^2| ≤ 0.01 := by
        calc |8 * z^4 - 8 * z^2| ≤ |8 * z^4| + |8 * z^2| := abs_sub _ _
          _ = 8 * |z^4| + 8 * |z^2| := by
                rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 8)]
          _ ≤ 0.01 := by linarith
    have b5 : |16 * z^5 - 20 * z^3 + 5 * z| ≤ 0.01 := by
        calc |16 * z^5 - 20 * z^3 + 5 * z| ≤ |16 * z^5 - 20 * z^3| + |5 * z| := abs_add_le _ _
          _ ≤ |16 * z^5| + |20 * z^3| + |5 * z| := add_le_add_right (abs_sub _ _) _
          _ = 16 * |z^5| + 20 * |z^3| + 5 * |z| := by
                rw [abs_mul, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 16),
                    abs_of_pos (by norm_num : (0 : ℝ) < 20), abs_of_pos (by norm_num : (0 : ℝ) < 5)]
          _ ≤ 0.01 := by linarith
    rw [eq, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^15)]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    have hsum : ((∑ k : Fin 5, |c k.succ| : ℤ) : ℝ) =
            |(c 1 : ℝ)| + |(c 2 : ℝ)| + |(c 3 : ℝ)| + |(c 4 : ℝ)| + |(c 5 : ℝ)| := by
        simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, Fin.succ_zero_eq_one, Fin.succ_one_eq_two,
            Fin.reduceSucc, Fin.isValue, add_zero]
        push_cast
        ring
    rw [hsum]
    have t1 : |(c 1 : ℝ) * z| ≤ 0.01 * |(c 1 : ℝ)| := by
        rw [abs_mul, mul_comm]; exact mul_le_mul_of_nonneg_right b1 (abs_nonneg _)
    have t2 : |(c 2 : ℝ) * (2 * z^2)| ≤ 0.01 * |(c 2 : ℝ)| := by
        rw [abs_mul, mul_comm]; exact mul_le_mul_of_nonneg_right b2 (abs_nonneg _)
    have t3 : |(c 3 : ℝ) * (4 * z^3 - 3 * z)| ≤ 0.01 * |(c 3 : ℝ)| := by
        rw [abs_mul, mul_comm]; exact mul_le_mul_of_nonneg_right b3 (abs_nonneg _)
    have t4 : |(c 4 : ℝ) * (8 * z^4 - 8 * z^2)| ≤ 0.01 * |(c 4 : ℝ)| := by
        rw [abs_mul, mul_comm]; exact mul_le_mul_of_nonneg_right b4 (abs_nonneg _)
    have t5 : |(c 5 : ℝ) * (16 * z^5 - 20 * z^3 + 5 * z)| ≤ 0.01 * |(c 5 : ℝ)| := by
        rw [abs_mul, mul_comm]; exact mul_le_mul_of_nonneg_right b5 (abs_nonneg _)
    have tri := abs_add_le ((c 1 : ℝ) * z + (c 2 : ℝ) * (2 * z^2) +
        (c 3 : ℝ) * (4 * z^3 - 3 * z) + (c 4 : ℝ) * (8 * z^4 - 8 * z^2))
        ((c 5 : ℝ) * (16 * z^5 - 20 * z^3 + 5 * z))
    have tri2 := abs_add_le ((c 1 : ℝ) * z + (c 2 : ℝ) * (2 * z^2) +
        (c 3 : ℝ) * (4 * z^3 - 3 * z)) ((c 4 : ℝ) * (8 * z^4 - 8 * z^2))
    have tri3 := abs_add_le ((c 1 : ℝ) * z + (c 2 : ℝ) * (2 * z^2))
        ((c 3 : ℝ) * (4 * z^3 - 3 * z))
    have tri4 := abs_add_le ((c 1 : ℝ) * z) ((c 2 : ℝ) * (2 * z^2))
    linarith

private theorem ref_cut_lt (i : Index) {z : ℝ} (hz : |z| ≤ 0.0004652) :
        prev i z < cut i z := by
    have hcm (j : Index) (hz' : |z| ≤ 0.0004652) :
            |cut j z - base j| ≤ initial j := by
        have h := cut_motion j hz'
        have ha : 0 ≤ allowance j := by fin_cases j <;> norm_num [allowance]
        linarith
    have h0 := abs_le.mp (hcm 0 hz)
    have h1 := abs_le.mp (hcm 1 hz)
    have h2 := abs_le.mp (hcm 2 hz)
    have h3 := abs_le.mp (hcm 3 hz)
    have h4 := abs_le.mp (hcm 4 hz)
    have h5 := abs_le.mp (hcm 5 hz)
    have hn : |cut 0 (-z) - base 0| ≤ initial 0 := by
        have h := cut_motion 0 (by rwa [abs_neg])
        have ha : 0 ≤ allowance 0 := by norm_num [allowance]
        linarith
    have hn' := abs_le.mp hn
    have b0 : base 0 = 3.294624623518283 := rfl
    have b1 : base 1 = 9.963610305449927 := rfl
    have b2 : base 2 = 16.872317120805644 := rfl
    have b3 : base 3 = 24.168841239096252 := rfl
    have b4 : base 4 = 31.972097192235628 := rfl
    have b5 : base 5 = 40.375 := rfl
    have i0 : initial 0 = 2.34e-6 := rfl
    have i1 : initial 1 = 2.42e-6 := rfl
    have i2 : initial 2 = 2.71e-6 := rfl
    have i3 : initial 3 = 6.70e-6 := rfl
    have i4 : initial 4 = 0.00044 := rfl
    have i5 : initial 5 = 0.0627 := rfl
    fin_cases i
    · change -cut 0 (-z) < cut 0 z; linarith
    · change cut 0 z < cut 1 z; linarith
    · change cut 1 z < cut 2 z; linarith
    · change cut 2 z < cut 3 z; linarith
    · change cut 3 z < cut 4 z; linarith
    · change cut 4 z < cut 5 z; linarith

theorem core_start_tube (t : Panel.Edges) (hs : Panel.Starting t) (l : Bool) (i : Index) (x u : ℝ)
        (_ : x ∈ Icc (Panel.low t l i) (t l i)) (ho : Panel.Offset t l i x u) :
        Panel.rangeAt t l i u := by
    obtain ⟨y, hy, _, hu⟩ := ho
    set z := 200 * Panel.phaseAt t l
    have hph : |Panel.phaseAt t l| ≤ 0.000002326 := by
        cases l <;> simpa [Panel.phaseAt, Panel.orient] using hs.2.1
    have hz : |z| ≤ 0.0004652 := by
        unfold z; rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 200)]; linarith
    have hz5 : |z| ≤ 0.0005 := hz.trans (by norm_num)
    have hz1 : |z| ≤ 1 := hz.trans (by norm_num)
    have hlt := ref_cut_lt i hz
    have hw : |2 * (y - prev i z) / (cut i z - prev i z) - 1| ≤ 1 := by
        have hd : 0 < cut i z - prev i z := sub_pos.mpr hlt
        have q0 : 0 ≤ (y - prev i z) / (cut i z - prev i z) :=
            div_nonneg (sub_nonneg.mpr hy.1) hd.le
        have q1 : (y - prev i z) / (cut i z - prev i z) ≤ 1 :=
            (div_le_one hd).mpr (sub_le_sub_right hy.2 _)
        rw [mul_div_assoc, abs_le]
        constructor <;> linarith
    have ⟨i1, i2⟩ := ref_tube_ints i
    have hsig : |Reference.signal i z y - Panel.center i| ≤ 0.134 := by
        set w := 2 * (y - prev i z) / (cut i z - prev i z) - 1
        unfold Reference.signal Panel.center
        dsimp only
        rw [Fin.sum_univ_succ, Fin.val_zero, show Reference.mode w 0 = 1 from rfl, mul_one,
            add_sub_right_comm]
        have h0 := (phasePoly_sub_zero (Reference.curves i 0) hz5).trans (by
            calc (0.01 : ℝ) * ((∑ k : Fin 5, |Reference.curves i 0 k.succ| : ℤ) : ℝ) / 10^15
                  ≤ 0.01 * (7000000000000 : ℝ) / 10^15 := by
                        apply div_le_div_of_nonneg_right _ (by norm_num)
                        apply mul_le_mul_of_nonneg_left _ (by norm_num)
                        exact_mod_cast i1
                _ ≤ 0.001 := by norm_num)
        have htail : |∑ j : Fin 15, phasePoly (Reference.curves i j.succ) z * mode w j.succ| ≤
                0.133 := by
            calc _ ≤ ∑ j : Fin 15, |phasePoly (Reference.curves i j.succ) z * mode w j.succ| :=
                    Finset.abs_sum_le_sum_abs _ _
              _ ≤ ∑ j : Fin 15, |phasePoly (Reference.curves i j.succ) z| := by
                    apply Finset.sum_le_sum
                    intro j _
                    rw [abs_mul]
                    exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hw j.succ.val)
              _ ≤ ∑ j : Fin 15, ((∑ k : Fin 6, |Reference.curves i j.succ k| : ℤ) : ℝ) / 10^15 :=
                    Finset.sum_le_sum fun j _ => phasePoly_abs_le _ hz1
              _ = ((∑ j : Fin 15, ∑ k : Fin 6, |Reference.curves i j.succ k| : ℤ) : ℝ) / 10^15 := by
                    rw [← Finset.sum_div]; push_cast; rfl
              _ ≤ (133000000000000 : ℝ) / 10^15 := by
                    apply div_le_div_of_nonneg_right _ (by norm_num)
                    exact_mod_cast i2
              _ = 0.133 := by norm_num
        linarith [abs_add_le (phasePoly (Reference.curves i 0) z - phasePoly (Reference.curves i 0) 0)
            (∑ j : Fin 15, phasePoly (Reference.curves i j.succ) z * mode w j.succ), h0, htail]
    have hunif : Reference.uniform i ≤ 0.161 := by
        fin_cases i <;> norm_num [Reference.uniform]
    unfold Panel.rangeAt
    have htri : |u - Panel.phaseAt t l - Panel.center i| ≤
            |u - Reference.signal i z y| + |Reference.signal i z y - Panel.center i| +
            |Panel.phaseAt t l| := by
        calc |u - Panel.phaseAt t l - Panel.center i|
              = |(u - Reference.signal i z y) + (Reference.signal i z y - Panel.center i) -
                  Panel.phaseAt t l| := by congr 1; ring
            _ ≤ |(u - Reference.signal i z y) + (Reference.signal i z y - Panel.center i)| +
                  |Panel.phaseAt t l| := abs_sub _ _
            _ ≤ _ := add_le_add_right (abs_add_le _ _) _
    linarith [hu, hsig, hunif, hph, htri]

end

end Witsenhausen.Anchor.Discharge.QuickLeaves
