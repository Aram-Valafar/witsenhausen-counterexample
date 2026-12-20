import Discharge.Sides

/-! `FirstSide.paid` from one `SideOK` core. `side_bill_x` is `side_bill` with the
range of x bounded below directly (`FirstSide` gives −L ≤ a, which is tighter
than l ≥ −1); it lives here so the `SideCert` parts need no rebuild. -/

namespace Witsenhausen.Anchor.Discharge

open Real Set Cloud

/-- `side_bill` with `xlo ≤ x` in place of `xlo ≤ l`. -/
theorem side_bill_x {l r d t x loss Dmin G V cut xlo xhi : ℝ} {debit : ℝ → Prop}
        (ok : SideOK Dmin G V cut loss xlo xhi) (ht : 1.9 ≤ t) (hx : x ∈ Icc l r)
        (hl : xlo ≤ x) (hr : r ≤ xhi) (hl1 : -1 ≤ l) (hr1 : r ≤ 1) (hr0 : 0 ≤ r)
        (hrG : r ≤ G) (hG : 0 < G) (hDmin : Dmin ≤ d) (hGd : G ≤ d - r)
        (hV : (r - l)^2/4 ≤ V)
        (hcut0 : 0 ≤ cut) (hcut : cut < 0.9) (hcutG : 1 + exp (-(cut*G)) ≤ cut*G)
        (hmean : 3.8 ≤ 2.61 * ((xlo + Dmin)/2 - 0.0001))
        (hdebit : debit (max Dmin (G + max x 0))) :
        SideBill l r d t x loss debit := by
    have hD1 : Dmin ≤ max Dmin (G + max x 0) := le_max_left _ _
    have hD2 : G + max x 0 ≤ max Dmin (G + max x 0) := le_max_right _ _
    have hx0 : x ≤ max x 0 := le_max_left _ _
    have h0 : 0 ≤ max x 0 := le_max_right _ _
    have hmx : max x 0 ≤ r := max_le hx.2 hr0
    refine ⟨⟨hl1, hr1, by linarith⟩, max Dmin (G + max x 0), G, V, cut, by linarith,
        max_le hDmin (by linarith), by linarith, hGd, hV, hcut0, by linarith, ?_, hdebit, ?_,
        ok t x ht ⟨hl, hx.2.trans hr⟩⟩
    · have hm : cut*G ≤ cut*(max Dmin (G + max x 0) - x) :=
          mul_le_mul_of_nonneg_left (by linarith) hcut0
      have := exp_le_exp.2 (neg_le_neg hm)
      linarith
    · intro z hz
      have m := lowerMean_half (x := x) (D := max Dmin (G + max x 0)) (G := G) (s := z - t)
          (by linarith) hG.le (by linarith)
      have g0 : (xlo + Dmin)/2 - 0.0001 ≤ lowerMean x (max Dmin (G + max x 0)) G (z - t) := by
          linarith
      have z1 : 0 ≤ z^2 - 1 := by nlinarith
      refine ⟨by linarith, ?_⟩
      nlinarith [mul_le_mul_of_nonneg_left g0 z1, mul_nonneg (by linarith : 0 ≤ z - 1.9)
          (by linarith : 0 ≤ 3.8*z + 2)]

/-- `FirstSide.paid` from `SideOK` with V = W²/4, x ∈ [−L, xhi], and scalar facts. -/
theorem first_paid {G D E R L W δ cut xhi Dmax : ℝ}
        (ok : SideOK D G (W^2/4) cut δ (-L) xhi)
        (hxhi : min 1 W ≤ xhi) (hG1 : 1 ≤ G) (hcut0 : 0 ≤ cut) (hcut : cut < 0.9)
        (hcutG : 1 + exp (-(cut*G)) ≤ cut*G)
        (hmean : 3.8 ≤ 2.61 * ((-L + D)/2 - 0.0001))
        (hE : 1 ≤ E) (hR : 0 ≤ R) (hDmax : D ≤ Dmax) (hGmax : G + 1 ≤ Dmax)
        (hopp : R * (Dmax + E) * phi (1.9 + E) ≤ 0.0001 * phi (1.9 + 1)) :
        ∀ l r d e m t a : ℝ, -1 ≤ l → l ≤ 0 → 0 ≤ r → r ≤ 1 → r-l ≤ W →
            D ≤ d → G ≤ d-r → E ≤ e → m ∈ Icc 0 R → 1.9 ≤ t →
            a ∈ Icc l r → -L ≤ a → SidePayment l r d e m t a δ := by
    intro l r d e m t a hl1 hl0 hr0 hr1 hW hDd hGd hEe hm ht ha haL
    have hV : (r - l)^2/4 ≤ W^2/4 := by
        have := pow_le_pow_left₀ (by linarith : (0:ℝ) ≤ r - l) hW 2
        linarith
    refine side_bill_x ok ht ha haL ((le_min hr1 (by linarith)).trans hxhi) hl1 hr1 hr0
        (by linarith) (by linarith) hDd hGd hV hcut0 hcut hcutG hmean ?_
    intro z hz u hu
    have hmx : max a 0 ≤ 1 := max_le (by linarith [ha.2]) zero_le_one
    have hD' : max D (G + max a 0) ≤ Dmax := max_le hDmax (by linarith)
    have hD0 : 0 ≤ max D (G + max a 0) + u := by
        linarith [le_max_right D (G + max a 0), le_max_right a 0]
    have tl := tail_debit (K := R) (G := Dmax) (g := E) (X := 1) (z₀ := 1.9) (c := 0.0001)
        (z := z) (u := u) (y := -l) hR (by linarith) hE (by norm_num) hE (by norm_num) hopp
        (by linarith) (by linarith) (by linarith) (by linarith)
    rw [show z - l = z + -l by ring]
    calc m * (max D (G + max a 0) + u) * phi (z + u)
            ≤ R * (Dmax + u) * phi (z + u) :=
            mul_le_mul_of_nonneg_right (mul_le_mul hm.2 (by linarith) hD0 hR) (phi_pos _).le
        _ ≤ 0.0001 * phi (z + -l) := tl

end Witsenhausen.Anchor.Discharge
