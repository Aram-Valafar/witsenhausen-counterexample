import Discharge.Sides

/-! Pointwise bounds on `sideScore` over one cell of a `SideOK` certificate.

A cell fixes a box `t ∈ [t0, t1]`, `x ∈ [x0, x1]` and a range of the distance
`s = |z - t|`. On the gain side (`z = t + s`) the score is at least
`(gl - w) * H` for each corner `w ∈ {x0, x1, 1}`, where `gl` bounds the lower
mean from below and `H` bounds the quadratic `(z²-1)(gl+w)/2 - 2z` from below.
On the debit side (`z = t - s`) the score is `-maxDrop`, and `maxDrop` is
bounded from interval bounds on `c = z² - 1`, the penalty `B` and the cap. -/

namespace Witsenhausen.Anchor.Discharge

open Real Set Cloud

/-! ### Gain side -/

theorem psi_sub (z g w : ℝ) : psi z g - psi z w = (g - w) * ((z^2-1)*(g+w)/2 - 2*z) := by
    unfold psi; ring

/-- `lowerMean` is at least its value at the lower corner of the box. -/
theorem lowerMean_corner {x D G s x0 D0 σ0 : ℝ} (hx : x0 ≤ x)
        (hD : D0 ≤ D) (hxD : x0 ≤ D0) (hσ0 : 0 ≤ σ0) (hσ : σ0 ≤ 1/(1 + exp (-(G*s)))) :
        x0 + (D0 - x0)*σ0 - 0.0001 ≤ lowerMean x D G s := by
    unfold lowerMean
    set σ := 1/(1 + exp (-(G*s))) with hσdef
    have e : (D - x)/(1 + exp (-(G*s))) = (D - x)*σ := by rw [hσdef]; ring
    have σ1 : σ ≤ 1 := by
        rw [hσdef, div_le_one (by positivity)]; linarith [exp_pos (-(G*s))]
    rw [e]
    nlinarith [mul_nonneg (sub_nonneg.2 hxD) (sub_nonneg.2 hσ), mul_nonneg (sub_nonneg.2 hx)
        (sub_nonneg.2 σ1), mul_nonneg (sub_nonneg.2 hD) (hσ0.trans hσ)]

/-- `psi z` increases past its vertex `2z/(z²-1)`. -/
theorem psi_mono {z g₁ g₂ : ℝ} (hz : 1 ≤ z) (hv : 2*z ≤ (z^2-1)*g₁) (h : g₁ ≤ g₂) :
        psi z g₁ ≤ psi z g₂ := by
    have := psi_sub z g₂ g₁
    have c : 0 ≤ z^2 - 1 := by nlinarith
    have : 0 ≤ (z^2-1)*(g₂+g₁)/2 - 2*z := by nlinarith [mul_le_mul_of_nonneg_left h c]
    nlinarith [mul_nonneg (sub_nonneg.2 h) this]

/-- `psi z` is convex, so on `[x0, x1]` it is below its larger endpoint value. -/
theorem psi_le_max {z x x0 x1 : ℝ} (hz : 1 ≤ z) (hx : x ∈ Icc x0 x1) :
        psi z x ≤ max (psi z x0) (psi z x1) := by
    obtain ⟨h0, h1⟩ := hx
    have c : 0 ≤ z^2 - 1 := by nlinarith
    have key : (x1 - x0) * psi z x ≤ (x1 - x) * psi z x0 + (x - x0) * psi z x1 := by
        have : (x1 - x0) * psi z x - ((x1 - x) * psi z x0 + (x - x0) * psi z x1) =
            (z^2-1)/2 * (x1 - x0) * ((x - x0) * (x - x1)) := by unfold psi; ring
        nlinarith [mul_nonneg (mul_nonneg c (sub_nonneg.2 (h0.trans h1))) (mul_nonneg
            (sub_nonneg.2 h0) (sub_nonneg.2 h1))]
    rcases eq_or_lt_of_le (h0.trans h1) with e | lt
    · have : x = x0 := le_antisymm (e ▸ h1) h0
      rw [this]; exact le_max_left _ _
    · refine le_of_mul_le_mul_left ?_ (sub_pos.2 lt)
      have a := mul_le_mul_of_nonneg_left (le_max_left (psi z x0) (psi z x1)) (sub_nonneg.2 h1)
      have b := mul_le_mul_of_nonneg_left (le_max_right (psi z x0) (psi z x1)) (sub_nonneg.2 h0)
      nlinarith

/-- The lower bound `H` on `(z²-1)k/2 - 2z` for `z ≥ z0`: its value at `z0` past
the vertex `2/k`, else the global minimum. -/
noncomputable def quadLow (k z0 : ℝ) : ℝ := if 2 ≤ k*z0 then (z0^2-1)*k/2 - 2*z0 else -2/k - k/2

theorem quadLow_le {k z0 z : ℝ} (hk : 0 < k) (hz : z0 ≤ z) :
        quadLow k z0 ≤ (z^2-1)*k/2 - 2*z := by
    unfold quadLow
    split_ifs with h
    · nlinarith [mul_le_mul_of_nonneg_left (sub_nonneg.2 hz) hk.le]
    · have : (z^2-1)*k/2 - 2*z - (-2/k - k/2) = k/2 * (z - 2/k)^2 := by field_simp; ring
      nlinarith [mul_nonneg (by linarith : 0 ≤ k/2) (sq_nonneg (z - 2/k))]

/-- One corner of the gain bound. -/
theorem gain_corner {z gl w H : ℝ} (hw : w ≤ gl) (hk : 0 < gl + w)
        (hH : H ≤ quadLow (gl + w) z0) (hz : z0 ≤ z) :
        (gl - w) * H ≤ psi z gl - psi z w := by
    rw [psi_sub]
    exact mul_le_mul_of_nonneg_left (hH.trans (by
        have := quadLow_le hk hz; linarith)) (by linarith)

/-- The gain side of a cell: `sideScore` at `z = t + s` is at least each corner bound. -/
theorem gain_cell {t x s D G V cut x0 x1 D0 σ0 gl z0 H₀ H₁ H₂ : ℝ}
        (hs : 0 ≤ s) (hx : x ∈ Icc x0 x1) (hD : D0 ≤ D) (hxD : x0 ≤ D0)
        (hσ0 : 0 ≤ σ0) (hσ : σ0 ≤ 1/(1 + exp (-(G*s))))
        (hgl : gl ≤ x0 + (D0 - x0)*σ0 - 0.0001)
        (hz0 : z0 ≤ t + s) (hz1 : 1 ≤ z0) (hv : 2*z0 ≤ (z0^2-1)*gl)
        (h₀ : x0 ≤ gl ∧ 0 < gl + x0 ∧ H₀ ≤ quadLow (gl + x0) z0)
        (h₁ : x1 ≤ gl ∧ 0 < gl + x1 ∧ H₁ ≤ quadLow (gl + x1) z0)
        (h₂ : 1 ≤ gl ∧ 0 < gl + 1 ∧ H₂ ≤ quadLow (gl + 1) z0) :
        min ((gl - x0)*H₀) (min ((gl - x1)*H₁) ((gl - 1)*H₂)) ≤
            sideScore t x D G V cut (t + s) := by
    have hz : 1 ≤ t + s := hz1.trans hz0
    have hvz : 2*(t+s) ≤ ((t+s)^2-1)*gl := by
        have : 0 ≤ (t+s) - z0 := by linarith
        nlinarith [mul_nonneg this (by linarith : 0 ≤ t + s + z0), mul_nonneg this
            (show 0 ≤ gl by nlinarith)]
    have m := lowerMean_corner hx.1 hD hxD hσ0 hσ
    have p := psi_mono hz hvz (hgl.trans m)
    have q := psi_le_max hz hx
    unfold sideScore
    rw [if_pos (by linarith), show t + s - t = s by ring]
    dsimp only
    have c₀ := gain_corner h₀.1 h₀.2.1 h₀.2.2 hz0
    have c₁ := gain_corner h₁.1 h₁.2.1 h₁.2.2 hz0
    have c₂ := gain_corner h₂.1 h₂.2.1 h₂.2.2 hz0
    rcases le_total (psi (t+s) x) (psi (t+s) 1) with r | r
    · rw [max_eq_right r]
      exact (min_le_right _ _).trans ((min_le_right _ _).trans (by linarith))
    · rw [max_eq_left r]
      rcases le_total (psi (t+s) x0) (psi (t+s) x1) with u | u
      · rw [max_eq_right u] at q
        exact (min_le_right _ _).trans ((min_le_left _ _).trans (by linarith))
      · rw [max_eq_left u] at q
        exact (min_le_left _ _).trans (by linarith)

/-! ### Debit side -/

theorem mul_ge_corners {c a p q r s : ℝ} (hc : c ∈ Icc p q) (ha : a ∈ Icc r s) :
        min (min (p*r) (p*s)) (min (q*r) (q*s)) ≤ c*a ∧
            c*a ≤ max (max (p*r) (p*s)) (max (q*r) (q*s)) := by
    obtain ⟨c0, c1⟩ := hc
    obtain ⟨a0, a1⟩ := ha
    constructor
    · rcases le_total 0 a with h | h
      · have : p*a ≤ c*a := mul_le_mul_of_nonneg_right c0 h
        rcases le_total 0 p with g | g
        · have : p*r ≤ p*a := mul_le_mul_of_nonneg_left a0 g
          exact (min_le_left _ _).trans ((min_le_left _ _).trans (by linarith))
        · have : p*s ≤ p*a := mul_le_mul_of_nonpos_left a1 g
          exact (min_le_left _ _).trans ((min_le_right _ _).trans (by linarith))
      · have : q*a ≤ c*a := mul_le_mul_of_nonpos_right c1 h
        rcases le_total 0 q with g | g
        · have : q*r ≤ q*a := mul_le_mul_of_nonneg_left a0 g
          exact (min_le_right _ _).trans ((min_le_left _ _).trans (by linarith))
        · have : q*s ≤ q*a := mul_le_mul_of_nonpos_left a1 g
          exact (min_le_right _ _).trans ((min_le_right _ _).trans (by linarith))
    · rcases le_total 0 a with h | h
      · have : c*a ≤ q*a := mul_le_mul_of_nonneg_right c1 h
        rcases le_total 0 q with g | g
        · have : q*a ≤ q*s := mul_le_mul_of_nonneg_left a1 g
          exact le_trans (by linarith) ((le_max_right _ _).trans' (le_max_right _ _))
        · have : q*a ≤ q*r := mul_le_mul_of_nonpos_left a0 g
          exact le_trans (by linarith) ((le_max_right _ _).trans' (le_max_left _ _))
      · have : c*a ≤ p*a := mul_le_mul_of_nonpos_right c0 h
        rcases le_total 0 p with g | g
        · have : p*a ≤ p*s := mul_le_mul_of_nonneg_left a1 g
          exact le_trans (by linarith) ((le_max_left _ _).trans' (le_max_right _ _))
        · have : p*a ≤ p*r := mul_le_mul_of_nonpos_left a0 g
          exact le_trans (by linarith) ((le_max_left _ _).trans' (le_max_left _ _))

/-- Interval bounds on the penalty `B = max 0 (2z - min (c a) c)`. -/
theorem penalty_bounds {z a zl zh lo hi : ℝ} (hz : z ∈ Icc zl zh)
        (hlo : lo ≤ min ((z^2-1)*a) (z^2-1)) (hhi : (z^2-1)*a ≤ hi) :
        max 0 (2*zl - hi) ≤ penalty z a ∧ penalty z a ≤ max 0 (2*zh - lo) := by
    unfold penalty
    constructor
    · exact max_le_max le_rfl (by linarith [hz.1, min_le_left ((z^2-1)*a) (z^2-1)])
    · exact max_le_max le_rfl (by linarith [hz.2])

theorem maxDrop_free {c B cap clo Bhi : ℝ} (hc : 0 < clo) (hcl : clo ≤ c) (hB : 0 ≤ B)
        (hBh : B ≤ Bhi) : maxDrop c B cap true ≤ Bhi^2/(2*clo) := by
    unfold maxDrop
    simp only [if_true]
    have c0 : 0 < c := hc.trans_le hcl
    have e : B / c * (B - c * (B / c) / 2) = B^2/(2*c) := by field_simp; ring
    rw [e]
    calc B^2/(2*c) ≤ Bhi^2/(2*c) := by gcongr
        _ ≤ Bhi^2/(2*clo) := by gcongr

/-- Capped branch with `c > 0`: `u = min cap (B/c)` lies in `[L, U]`. -/
theorem maxDrop_capped_pos {c B cap clo chi Blo Bhi caplo caphi : ℝ} (hc : 0 < clo)
        (hcl : clo ≤ c) (hch : c ≤ chi) (hBl : 0 ≤ Blo) (hB0 : Blo ≤ B) (hBh : B ≤ Bhi)
        (hcap0 : 0 ≤ caplo) (hcapl : caplo ≤ cap) (hcaph : cap ≤ caphi) :
        maxDrop c B cap false ≤
            min caphi (Bhi/clo) * Bhi - clo * (min caplo (Blo/chi))^2/2 := by
    have c0 : 0 < c := hc.trans_le hcl
    unfold maxDrop
    simp only [Bool.false_eq_true, if_false, if_pos c0]
    set u := min cap (B/c)
    have B0 : 0 ≤ B := hBl.trans hB0
    have u0 : 0 ≤ u := le_min (hcap0.trans hcapl) (div_nonneg B0 c0.le)
    have uU : u ≤ min caphi (Bhi/clo) := min_le_min hcaph
        ((div_le_div_of_nonneg_right hBh c0.le).trans (div_le_div_of_nonneg_left
            (B0.trans hBh) hc hcl))
    have Lu : min caplo (Blo/chi) ≤ u := min_le_min hcapl
        ((div_le_div_of_nonneg_left hBl c0 hch).trans (div_le_div_of_nonneg_right hB0 c0.le))
    have L0 : 0 ≤ min caplo (Blo/chi) := le_min hcap0 (div_nonneg hBl (c0.le.trans hch))
    have t1 : u * B ≤ min caphi (Bhi/clo) * Bhi := mul_le_mul uU hBh B0 (u0.trans uU)
    have t2 : clo * (min caplo (Blo/chi))^2 ≤ c * u^2 :=
        mul_le_mul hcl (pow_le_pow_left₀ L0 Lu 2) (sq_nonneg _) c0.le
    nlinarith

/-- Capped branch, any sign of `c ≥ clo`. -/
theorem maxDrop_capped {c B cap clo Bhi caphi : ℝ} (hcl : clo ≤ c) (hB : 0 ≤ B)
        (hBh : B ≤ Bhi) (hcap0 : 0 ≤ cap) (hcaph : cap ≤ caphi) :
        maxDrop c B cap false ≤ caphi * Bhi + max 0 (-clo) * caphi^2/2 := by
    unfold maxDrop
    simp only [Bool.false_eq_true, if_false]
    have k : 0 ≤ max 0 (-clo) * caphi^2/2 := by
        have := le_max_left 0 (-clo); positivity
    split_ifs with c0
    · set u := min cap (B/c)
      have u0 : 0 ≤ u := le_min hcap0 (div_nonneg hB c0.le)
      have : u * B ≤ caphi * Bhi :=
          mul_le_mul ((min_le_left _ _).trans hcaph) hBh hB (hcap0.trans hcaph)
      nlinarith [mul_nonneg c0.le (sq_nonneg u)]
    · push_neg at c0
      have h1 : cap * B ≤ caphi * Bhi := mul_le_mul hcaph hBh hB (hcap0.trans hcaph)
      have h2 : -c * cap^2 ≤ max 0 (-clo) * caphi^2 :=
          mul_le_mul ((by linarith : -c ≤ -clo).trans (le_max_right _ _))
              (pow_le_pow_left₀ hcap0 hcaph 2) (sq_nonneg _) (le_max_left _ _)
      nlinarith

/-- `cap = (m + sV)/(1 + exp(s m))` between its values at the ends of the cell,
when `s ≥ cut` makes it decrease in `m`. -/
theorem cap_bounds {m s V mlo mhi sa sb Vlo Vhi Elo Ehi : ℝ} (hm : m ∈ Icc mlo mhi)
        (hs : s ∈ Icc sa sb) (hsa : 0 ≤ sa) (hml : 0 ≤ mlo) (hV : V ∈ Icc Vlo Vhi) (hVl : 0 ≤ Vlo)
        (hcut : 1 + exp (-(s*mlo)) ≤ s*mlo)
        (hElo : Elo ≤ exp (sa*mlo)) (hEhi : exp (sb*mhi) ≤ Ehi) (hEl0 : 0 ≤ Elo) :
        (mhi + sa*Vlo)/(1 + Ehi) ≤ (m + s*V)/(1 + exp (s*m)) ∧
            (m + s*V)/(1 + exp (s*m)) ≤ (mlo + sb*Vhi)/(1 + Elo) := by
    obtain ⟨m0, m1⟩ := hm
    obtain ⟨s0, s1⟩ := hs
    have s0' : 0 ≤ s := hsa.trans s0
    have V0 : 0 ≤ V := hVl.trans hV.1
    have cutm : 1 + exp (-(s*m)) ≤ s*m := by
        have : s*mlo ≤ s*m := mul_le_mul_of_nonneg_left m0 s0'
        have := exp_le_exp.2 (neg_le_neg this)
        linarith
    have up := logistic_cap (K := s*V) s0' (mul_nonneg s0' V0) m0 hcut
    have dn := logistic_cap (K := s*V) s0' (mul_nonneg s0' V0) m1 cutm
    rw [mul_comm m s] at up
    rw [mul_comm mhi s] at dn
    constructor
    · refine le_trans ?_ dn
      have e1 : exp (s*mhi) ≤ Ehi := (exp_le_exp.2 (mul_le_mul_of_nonneg_right s1
          (hml.trans (m0.trans m1)))).trans hEhi
      have n1 : mhi + sa*Vlo ≤ mhi + s*V :=
          by nlinarith [mul_le_mul s0 hV.1 hVl s0']
      calc (mhi + sa*Vlo)/(1 + Ehi) ≤ (mhi + s*V)/(1 + Ehi) := by
              gcongr; linarith [exp_pos (s*mhi)]
          _ ≤ (mhi + s*V)/(1 + exp (s*mhi)) := by
              gcongr
              · nlinarith [mul_nonneg s0' V0, hml.trans (m0.trans m1)]
    · refine up.trans ?_
      have e1 : Elo ≤ exp (s*mlo) := hElo.trans (exp_le_exp.2 (mul_le_mul_of_nonneg_right s0 hml))
      calc (mlo + s*V)/(1 + exp (s*mlo)) ≤ (mlo + sb*Vhi)/(1 + exp (s*mlo)) :=
              div_le_div_of_nonneg_right (by nlinarith [mul_le_mul s1 hV.2 V0 (hsa.trans
                  (s0.trans s1))]) (by positivity)
          _ ≤ (mlo + sb*Vhi)/(1 + Elo) := by
              gcongr
              · nlinarith [mul_nonneg (hsa.trans (s0.trans s1)) (V0.trans hV.2)]

theorem sq_bounds {z zl zh : ℝ} (hz : z ∈ Icc zl zh) :
        (max zl (max (-zh) 0))^2 ≤ z^2 ∧ z^2 ≤ max (zl^2) (zh^2) := by
    obtain ⟨h0, h1⟩ := hz
    constructor
    · rcases le_total 0 z with h | h
      · have : max zl (max (-zh) 0) ≤ z := max_le h0 (max_le (by linarith) h)
        rcases le_total 0 (max zl (max (-zh) 0)) with g | g
        · exact pow_le_pow_left₀ g this 2
        · nlinarith [le_max_right zl (max (-zh) 0), le_max_right (-zh) 0]
      · have : max zl (max (-zh) 0) ≤ -z := max_le (by linarith) (max_le (by linarith) (by linarith))
        have g : 0 ≤ max zl (max (-zh) 0) := (le_max_right _ _).trans' (le_max_right _ _)
        nlinarith [pow_le_pow_left₀ g this 2]
    · rcases le_total 0 z with h | h
      · exact (pow_le_pow_left₀ h h1 2).trans (by
          rcases le_total 0 zh with g | g
          · exact le_max_right _ _
          · nlinarith [le_max_right (zl^2) (zh^2)])
      · have : z^2 ≤ zl^2 := by nlinarith
        exact this.trans (le_max_left _ _)

/-- The debit side of a cell: `sideScore` at `z = t - s`, `s ∈ (r0, r1]`, is at
least `-d`, where `d` bounds `maxDrop` in whichever branch `s < cut` selects. -/
theorem debit_cell {t x s D G V cut zl zh r0 r1 x0 x1 Vlo Vhi mlo mhi clo chi alo ahi lo hi
        Gc d : ℝ}
        (hs : s ∈ Ioc r0 r1) (hr0 : 0 ≤ r0) (hz : t - s ∈ Icc zl zh)
        (hx : x ∈ Icc x0 x1) (hV : V ∈ Icc Vlo Vhi) (hVl : 0 ≤ Vlo)
        (hm : D - x ∈ Icc mlo mhi) (hml : Gc ≤ mlo) (hGc : 0 ≤ Gc) (hcut0 : 0 ≤ cut)
        (hcutG : 1 + exp (-(cut*Gc)) ≤ cut*Gc)
        (hclo : clo ≤ (t-s)^2 - 1) (hchi : (t-s)^2 - 1 ≤ chi)
        (halo : alo ≤ max (-1) (x0 - r1*Vhi)) (hahi : max (-1) (x1 - r0*Vlo) ≤ ahi)
        (hlo : lo ≤ min (min (min (clo*alo) (clo*ahi)) (min (chi*alo) (chi*ahi))) clo)
        (hhi : max (max (clo*alo) (clo*ahi)) (max (chi*alo) (chi*ahi)) ≤ hi)
        (hfree : s < cut → 0 < clo ∧ (max 0 (2*zh - lo))^2/(2*clo) ≤ d)
        (hcap : cut ≤ s → ∃ Elo Ehi : ℝ, Elo ≤ exp (max r0 cut * mlo) ∧ exp (r1*mhi) ≤ Ehi ∧
            0 ≤ Elo ∧ (if 0 < clo then
                min ((mlo + r1*Vhi)/(1 + Elo)) (max 0 (2*zh - lo)/clo) * max 0 (2*zh - lo) -
                    clo * (min ((mhi + max r0 cut*Vlo)/(1 + Ehi)) (max 0 (2*zl - hi)/chi))^2/2
            else (mlo + r1*Vhi)/(1 + Elo) * max 0 (2*zh - lo) +
                max 0 (-clo) * ((mlo + r1*Vhi)/(1 + Elo))^2/2) ≤ d) :
        -d ≤ sideScore t x D G V cut (t - s) := by
    obtain ⟨s0, s1⟩ := hs
    have hspos : 0 < s := lt_of_le_of_lt hr0 s0
    unfold sideScore
    rw [if_neg (by linarith), show t - (t - s) = s by ring]
    dsimp only
    set c := (t-s)^2 - 1
    set a' := max (-1) (x - s*V)
    have V0 : 0 ≤ V := hVl.trans hV.1
    have ha' : a' ∈ Icc alo ahi := by
        constructor
        · refine halo.trans (max_le_max le_rfl ?_)
          nlinarith [mul_le_mul s1 hV.2 V0 (hr0.trans (s0.le.trans s1)), hx.1]
        · refine le_trans (max_le_max le_rfl ?_) hahi
          nlinarith [mul_le_mul s0.le hV.1 hVl hspos.le, hx.2]
    have pc := mul_ge_corners ⟨hclo, hchi⟩ ha'
    have pb := penalty_bounds (a := a') hz (lo := lo) (hi := hi)
        (le_min (hlo.trans ((min_le_left _ _).trans pc.1)) (hlo.trans (min_le_right _ _) |>.trans hclo))
        (pc.2.trans hhi)
    set B := penalty (t-s) a'
    have B0 : 0 ≤ B := le_max_left _ _
    suffices maxDrop c B ((D - x + s*V)/(1 + exp (s*(D - x)))) (decide (s < cut)) ≤ d by linarith
    by_cases hf : s < cut
    · obtain ⟨cp, hd⟩ := hfree hf
      rw [decide_eq_true hf]
      exact (maxDrop_free cp hclo B0 pb.2).trans hd
    · push_neg at hf
      rw [decide_eq_false (not_lt.2 hf)]
      obtain ⟨Elo, Ehi, hElo, hEhi, hEl0, hd⟩ := hcap hf
      have hml0 : 0 ≤ mlo := hGc.trans hml
      have hcm : 1 + exp (-(s*mlo)) ≤ s*mlo := by
          have : cut*Gc ≤ s*mlo := mul_le_mul hf hml hGc (hcut0.trans hf)
          have := exp_le_exp.2 (neg_le_neg this)
          linarith
      have cb := cap_bounds (m := D - x) (s := s) (V := V) (sa := max r0 cut) (sb := r1) hm
          ⟨max_le s0.le hf, s1⟩ (le_max_of_le_left hr0) hml0 hV hVl hcm hElo hEhi hEl0
      have cap0 : 0 ≤ (D - x + s*V)/(1 + exp (s*(D - x))) :=
          div_nonneg (by nlinarith [hml0.trans hm.1, mul_nonneg hspos.le V0]) (by positivity)
      split_ifs at hd with cp
      · have k1 := hml0.trans (hm.1.trans hm.2)
        have k2 := mul_nonneg (hr0.trans (le_max_left r0 cut)) hVl
        have k3 := (exp_pos (r1*mhi)).trans_le hEhi
        have l0 : 0 ≤ (mhi + max r0 cut * Vlo)/(1 + Ehi) :=
            div_nonneg (by linarith) (by linarith)
        exact (maxDrop_capped_pos cp hclo hchi (le_max_left _ _) pb.1 pb.2 l0 cb.1 cb.2).trans hd
      · exact (maxDrop_capped hclo B0 pb.2 cap0 cb.2).trans hd

/-! ### Helpers for the checker -/

theorem quadLow_of_first {k z0 H : ℝ} (h2 : 2 ≤ k*z0) (hH : H ≤ (z0^2-1)*k/2 - 2*z0) :
        H ≤ quadLow k z0 := by
    unfold quadLow; rw [if_pos h2]; exact hH

theorem quadLow_of_min {k z0 H : ℝ} (hk : 0 < k) (hH : H ≤ -2/k - k/2) : H ≤ quadLow k z0 := by
    unfold quadLow
    split_ifs with h
    · have : -2/k - k/2 ≤ (z0^2-1)*k/2 - 2*z0 := by
          have : (z0^2-1)*k/2 - 2*z0 - (-2/k - k/2) = k/2 * (z0 - 2/k)^2 := by field_simp; ring
          nlinarith [mul_nonneg (by linarith : 0 ≤ k/2) (sq_nonneg (z0 - 2/k))]
      linarith
    · exact hH

/-- The logistic weight at `s ≥ a` and `G ≥ Glo ≥ 0` is at least its value at `(Glo, a)`. -/
theorem sigma_mono {G Glo s a σ0 : ℝ} (hG : Glo ≤ G) (hG0 : 0 ≤ Glo) (hs : a ≤ s) (ha : 0 ≤ a)
        (h : σ0 ≤ 1/(1 + exp (-(Glo*a)))) : σ0 ≤ 1/(1 + exp (-(G*s))) := by
    refine h.trans (one_div_le_one_div_of_le (by positivity) ?_)
    have : Glo*a ≤ G*s := mul_le_mul hG hs ha (hG0.trans hG)
    linarith [exp_le_exp.2 (neg_le_neg this)]

theorem abs_quartic (y : ℝ) : y * (2*y^2 + 5/2) ≤ (y^2)^2 + 3*y^2 + 2 := by
    nlinarith [sq_nonneg (y^2 - y), sq_nonneg (y - 5/8)]

/-- Far debit: for `s = t - z ≥ SD ≥ max 1 cut`, the drop is below an even quartic in `z`. -/
theorem far_debit {t x D G V cut z SD E A mhi t1 : ℝ} (hs : SD ≤ t - z) (hSD : 1 ≤ SD)
        (hcut : cut ≤ SD) (hx : x ≤ 1) (hV : 0 ≤ V) (hG : 0 ≤ G) (hm : G ≤ D - x)
        (hmh : D - x ≤ mhi) (h2V : 2*V ≤ SD*G^2) (hE : exp (-(SD*G)) ≤ E) (ht : t ≤ t1)
        (ht1 : 0 ≤ t1) (hA : mhi + t1*V ≤ A) :
        -sideScore t x D G V cut z ≤ E*(3*A + 2*V) + E*(2*A + 3*V)*z^2 + E*V*z^4 := by
    unfold sideScore
    rw [if_neg (by linarith)]
    dsimp only
    rw [neg_neg, decide_eq_false (by linarith)]
    set s := t - z
    set m := D - x
    have s1 : 1 ≤ s := hSD.trans hs
    have m0 : 0 ≤ m := hG.trans hm
    have sV : 0 ≤ s*V := mul_nonneg (by linarith) hV
    set cap := (m + s*V)/(1 + exp (s*m))
    have es := exp_pos (s*m)
    have cap0 : 0 ≤ cap := div_nonneg (by linarith) (by linarith)
    have q := quadratic_le_exp_of_nonneg (mul_nonneg (by linarith : 0 ≤ s) m0)
    have sG : SD*G ≤ s*m := mul_le_mul hs hm hG (by linarith)
    have hV2 : s*V ≤ (s*m)^2/2 := by
        have h1 : 2*V ≤ s*m^2 :=
            h2V.trans (mul_le_mul hs (pow_le_pow_left₀ hG hm 2) (sq_nonneg _) (by linarith))
        have h2 := mul_le_mul_of_nonneg_left h1 (by linarith : 0 ≤ s)
        have : s*(s*m^2) = (s*m)^2 := by ring
        linarith
    have cap1 : cap ≤ 1 := by
        rw [div_le_one (by linarith)]
        have := mul_le_mul_of_nonneg_right s1 m0
        linarith
    have az : s*V ≤ t1*V + |z| * V := by
        rw [← add_mul]
        exact mul_le_mul_of_nonneg_right (by linarith [neg_le_abs z]) hV
    have e1 : exp (-(s*m)) ≤ E := (exp_le_exp.2 (neg_le_neg sG)).trans hE
    have E0 : 0 ≤ E := (exp_pos _).le.trans hE
    have capE : cap ≤ E*(A + |z| * V) := by
        have c1 : cap ≤ (m + s*V) * exp (-(s*m)) := by
            rw [exp_neg, ← div_eq_mul_inv]
            exact div_le_div_of_nonneg_left (by linarith) es (by linarith)
        have c2 : m + s*V ≤ A + |z| * V := by linarith
        calc cap ≤ (m + s*V) * exp (-(s*m)) := c1
            _ ≤ (m + s*V) * E := mul_le_mul_of_nonneg_left e1 (by linarith)
            _ ≤ (A + |z| * V) * E := mul_le_mul_of_nonneg_right c2 E0
            _ = E*(A + |z| * V) := by ring
    set a' := max (-1) (x - s*V)
    have a1 : a' ≤ 1 := max_le (by norm_num) (by linarith)
    have a0 : -1 ≤ a' := le_max_left _ _
    have hB := penalty_bounds (z := z) (a := a') (zl := z) (zh := z) (lo := -(z^2+1)) (hi := z^2+1)
        ⟨le_rfl, le_rfl⟩
        (le_min (by nlinarith [mul_nonneg (sq_nonneg z) (by linarith : 0 ≤ a' + 1)]) (by nlinarith))
        (by nlinarith [mul_nonneg (sq_nonneg z) (by linarith : 0 ≤ 1 - a')])
    have Bh : max 0 (2*z - -(z^2+1)) ≤ 2*z^2 + 2 :=
        max_le (by positivity) (by nlinarith [sq_nonneg (z - 1)])
    clear_value cap a' s m
    have md := maxDrop_capped (c := z^2-1) (B := penalty z a') (cap := cap) (clo := -1)
        (Bhi := 2*z^2 + 2) (caphi := cap) (by nlinarith [sq_nonneg z]) (le_max_left _ _)
        (hB.2.trans Bh) cap0 le_rfl
    rw [show max 0 (-(-1:ℝ)) = 1 by norm_num, one_mul] at md
    have cc : cap^2 ≤ cap := by
        calc cap^2 = cap*cap := sq cap
            _ ≤ cap*1 := mul_le_mul_of_nonneg_left cap1 cap0
            _ = cap := mul_one cap
    have key : |z| * (2*z^2 + 5/2) ≤ z^4 + 3*z^2 + 2 := by
        have := abs_quartic |z|
        rwa [sq_abs, show (z^2)^2 = z^4 by ring] at this
    have A0 : 0 ≤ A := by linarith [mul_nonneg ht1 hV]
    have p0 : (0:ℝ) ≤ 2*z^2 + 5/2 := by positivity
    calc maxDrop (z^2-1) (penalty z a') cap false ≤ cap*(2*z^2 + 2) + cap^2/2 := md
        _ ≤ cap*(2*z^2 + 5/2) := by
            have : cap*(2*z^2 + 5/2) = cap*(2*z^2 + 2) + cap/2 := by ring
            linarith
        _ ≤ E*(A + |z| * V)*(2*z^2 + 5/2) := mul_le_mul_of_nonneg_right capE p0
        _ = E*(A*(2*z^2 + 5/2) + V*(|z| * (2*z^2 + 5/2))) := by ring
        _ ≤ E*(A*(2*z^2 + 3) + V*(z^4 + 3*z^2 + 2)) := by
            refine mul_le_mul_of_nonneg_left (add_le_add ?_ (mul_le_mul_of_nonneg_left key hV)) E0
            exact mul_le_mul_of_nonneg_left (by linarith) A0
        _ = _ := by ring

end Witsenhausen.Anchor.Discharge
