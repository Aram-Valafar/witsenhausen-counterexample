import Discharge.Screen

/-! The `sides` half of every `Screen.check`, reduced to one numeric fact per
side, `SideOK`: the side score has mean at least `-loss` for every crossing
`t ≥ 1.9` and every offset `x` in a fixed interval, with the witnesses
`D = max Dmin (G + max x 0)` and fixed `G V cut`. Everything else in `SideBill`
(limits, witnesses, cut, mean condition, the history debit and the opposite
debit) follows here from scalar facts at the worst corner. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set Cloud

/-- The numeric core of one side. -/
def SideOK (Dmin G V cut loss xlo xhi : ℝ) : Prop :=
    ∀ t x : ℝ, 1.9 ≤ t → x ∈ Icc xlo xhi →
        paid loss (sideScore t x (max Dmin (G + max x 0)) G V cut)

/-- `K (G+u) φ(z+u) ≤ c φ(z+y)` for all `z ≥ z₀`, `u ≥ g`, `y ≤ X`, from the corner. -/
theorem tail_debit {K G g X z₀ c z u y : ℝ} (hK : 0 ≤ K) (hG : 0 ≤ G) (hg : 1 ≤ g)
        (hz₀ : 0 ≤ z₀) (hgX : X ≤ g) (hc : 0 ≤ c)
        (h : K * (G + g) * phi (z₀ + g) ≤ c * phi (z₀ + X))
        (hz : z₀ ≤ z) (hu : g ≤ u) (hy : y ≤ X) (hy0 : 0 ≤ z + y) :
        K * (G + u) * phi (z + u) ≤ c * phi (z + y) := by
    have Gd : 1 ≤ (G + g) * (z + g) := by nlinarith
    have hGd : G + g ≠ 0 := by linarith
    -- (G+u) φ(z+u) ≤ (G+g) φ(z+g): 1 + x ≤ eˣ against the Gaussian decay.
    have step : (G + u) * phi (z + u) ≤ (G + g) * phi (z + g) := by
        have e1 := add_one_le_exp ((u - g)/(G + g))
        have e2 : (u - g)/(G + g) + ((z + g)^2 - (z + u)^2)/2 ≤ 0 := by
            have : (u - g)/(G + g) ≤ (u - g)*(z + g) := by
                rw [div_le_iff₀ (by linarith)]
                nlinarith [mul_le_mul_of_nonneg_left Gd (sub_nonneg.2 hu)]
            nlinarith
        have gu : G + u ≤ (G + g) * exp ((u - g)/(G + g)) := by
            have : G + u = (G + g) * ((u - g)/(G + g) + 1) := by
                field_simp; ring
            rw [this]
            exact mul_le_mul_of_nonneg_left e1 (by linarith)
        rw [phi_shift (z + u) (z + g)]
        calc (G + u) * (phi (z + g) * exp (((z + g)^2 - (z + u)^2)/2))
                ≤ (G + g) * exp ((u - g)/(G + g))
                    * (phi (z + g) * exp (((z + g)^2 - (z + u)^2)/2)) :=
                mul_le_mul_of_nonneg_right gu (mul_nonneg (phi_pos _).le (exp_pos _).le)
            _ = (G + g) * phi (z + g)
                    * exp ((u - g)/(G + g) + ((z + g)^2 - (z + u)^2)/2) := by
                rw [exp_add]; ring
            _ ≤ (G + g) * phi (z + g) :=
                mul_le_of_le_one_right (mul_nonneg (by linarith) (phi_pos _).le)
                    (exp_le_one_iff.2 e2)
    -- In z the ratio φ(z+g)/φ(z+X) is largest at z = z₀.
    have e3 : exp (((z₀ + g)^2 - (z + g)^2)/2) ≤ exp (((z₀ + X)^2 - (z + X)^2)/2) :=
        exp_le_exp.2 (by nlinarith [mul_nonneg (sub_nonneg.2 hz) (sub_nonneg.2 hgX)])
    have hP := phi_shift (z + g) (z₀ + g)
    have hP' := phi_shift (z + X) (z₀ + X)
    calc K * (G + u) * phi (z + u) ≤ K * ((G + g) * phi (z + g)) := by
            rw [mul_assoc]; exact mul_le_mul_of_nonneg_left step hK
        _ = K * (G + g) * phi (z₀ + g) * exp (((z₀ + g)^2 - (z + g)^2)/2) := by
            rw [hP]; ring
        _ ≤ c * phi (z₀ + X) * exp (((z₀ + X)^2 - (z + X)^2)/2) :=
            mul_le_mul h e3 (exp_pos _).le (mul_nonneg hc (phi_pos _).le)
        _ = c * phi (z + X) := by rw [hP']; ring
        _ ≤ c * phi (z + y) := mul_le_mul_of_nonneg_left (phi_anti hy0 (by linarith)) hc

/-- `Q(a/5) ≤ (1+R) S(a,b)` from the tail ratio bound. -/
theorem mass_le {a b R : ℝ} (hab : a < b) (hR : Q (b/5) / (Q (a/5) - Q (b/5)) ≤ R) :
        Q (a/5) ≤ (1 + R) * source.real (Ioo a b) := by
    have s0 := Witsenhausen.Anchor.source_Ioo hab
    rw [source_Ioo hab] at s0 ⊢
    rw [div_le_iff₀ s0] at hR
    linarith

/-- One remote population with mass `M ≤ K (1+R) s` and mean `≤ r` pays at most
`c s φ(z+y)` once the corner holds at the distance `g ≤ v - r`. -/
theorem part_debit {M r v z D G g X K R s c y : ℝ} {x : Point}
        (hx : Point.Remote M r (v + z) x) (hM : M ≤ K * (1 + R) * s)
        (hK : 0 ≤ K) (hR : 0 ≤ R) (hs : 0 ≤ s) (hg : g ≤ v - r) (hg1 : 1 ≤ g) (hgX : X ≤ g)
        (hD0 : 0 ≤ D) (hD : D ≤ G) (hz : 1.9 ≤ z) (hy : y ≤ X) (hy0 : 0 ≤ y) (hc : 0 ≤ c)
        (corner : K * (1 + R) * (G + g) * phi (1.9 + g) ≤ c * phi (1.9 + X)) :
        x.p * (v + D - x.m) ≤ c * s * phi (z + y) := by
    have hu : g ≤ v - x.m := by linarith [hx.end_le]
    have t := tail_debit (K := K * (1 + R) * s) (c := c * s) (z₀ := 1.9) (by positivity)
        (hD0.trans hD) hg1 (by norm_num) hgX (by positivity)
        (by nlinarith [mul_le_mul_of_nonneg_left corner hs]) hz hu hy (by linarith)
    calc x.p * (v + D - x.m) ≤ x.p * (G + (v - x.m)) :=
            mul_le_mul_of_nonneg_left (by linarith) hx.pos.le
        _ ≤ M * phi (v + z - x.m) * (G + (v - x.m)) :=
            mul_le_mul_of_nonneg_right hx.density (by linarith)
        _ ≤ K * (1 + R) * s * phi (v + z - x.m) * (G + (v - x.m)) :=
            mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hM (phi_pos _).le)
                (by linarith)
        _ = K * (1 + R) * s * (G + (v - x.m)) * phi (z + (v - x.m)) := by
            rw [show v + z - x.m = z + (v - x.m) by ring]; ring
        _ ≤ c * s * phi (z + y) := t

theorem add_moment (u w : Point) (hu : 0 < u.p) (hw : 0 < w.p) (k : ℝ) :
        (u.add w).p * (k - (u.add w).m) = u.p * (k - u.m) + w.p * (k - w.m) := by
    unfold Point.add
    dsimp
    field_simp
    ring

/-- The history debit with no earlier cut (`Depth.single`). -/
theorem debit_single {j : Level} {L X d R K Ql : ℝ}
        (hR : ∀ a b : ℝ, a ∈ Icc j.minimum j.maximum → L ≤ b - a →
            Q (b/5) / (Q (a/5) - Q (b/5)) ≤ R) (hR0 : 0 ≤ R)
        (hQ : Ql ≤ Q (j.maximum/5)) (hK : 1 ≤ K * Ql) (hK0 : 0 ≤ K)
        (hX : X ≤ j.gap) (hg : 1 ≤ j.gap)
        (corner : K * (1 + R) * (d + j.gap) * phi (1.9 + j.gap) ≤ 0.0001 * phi (1.9 + X)) :
        ∀ (q : Slice) (p : Option (ℝ × ℝ)), Depth.single.fits q.a q.l p →
            q.a ∈ Icc j.minimum j.maximum → L ≤ q.b - q.a → 0 < q.b - q.a →
            j.gap ≤ q.l - q.prev → ∀ v ∈ Icc q.l q.r, v - q.l ≤ X →
            ∀ t D : ℝ, 1.9 ≤ t → 0 ≤ D → D ≤ d → q.debit p v t D := by
    intro q p hp ha hL hab hgap v hv hvX t D ht hD0 hD z hz x hx
    have hQa : 1 ≤ K * Q (q.a/5) :=
        hK.trans (mul_le_mul_of_nonneg_left (hQ.trans (Q_anti (by linarith [ha.2]))) hK0)
    have hm := mass_le (by linarith) (hR _ _ ha hL)
    have s0 := (Witsenhausen.Anchor.source_Ioo (by linarith : q.a < q.b)).le
    have h1 : Point.Remote (source.real (Iio q.a)) q.prev (v + z) x := hx.1
    have := part_debit h1 (measureReal_le_one.trans
            (hQa.trans (by nlinarith [mul_le_mul_of_nonneg_left hm hK0])))
        hK0 hR0 s0 (by linarith [hv.1]) hg hX hD0 hD (ht.trans hz) hvX
        (by linarith [hv.1]) (by norm_num) corner
    rw [show z - (q.l - v) = z + (v - q.l) by ring]
    linarith

/-- On `a ∈ [a₀, a₁]` with an earlier cut `t' ≥ max first (a - length)`,
`Q(t'/5) ≤ K Q(a/5)`, from `s ≤ t'/5` at the piece's left end. -/
theorem shift_piece {a t' a₀ a₁ first length s U τ Dl K : ℝ} (ha : a ∈ Icc a₀ a₁)
        (h1 : first ≤ t') (h2 : a - t' ≤ length) (hs : 5*s ≤ first ∨ 5*s ≤ a₀ - length)
        (hU : Q s ≤ U) (ht : a₁/5 ≤ τ) (hD : Dl ≤ Q τ) (hK : U ≤ K * Dl) (hK0 : 0 ≤ K) :
        Q (t'/5) ≤ K * Q (a/5) := by
    have m : s ≤ t'/5 := by rcases hs with h | h <;> linarith [ha.1]
    calc Q (t'/5) ≤ Q s := Q_anti m
        _ ≤ K * Dl := hU.trans hK
        _ ≤ K * Q (a/5) :=
            mul_le_mul_of_nonneg_left (hD.trans (Q_anti (by linarith [ha.2]))) hK0

/-- The history debit after an earlier cut (`Depth.split`): the population
behind the cut sits at least 10 away, the one between the cuts at least `gap`. -/
theorem debit_split {j : Level} {first length L X d R K₁ K₂ Ql c₁ c₂ : ℝ}
        (hR : ∀ a b : ℝ, a ∈ Icc j.minimum j.maximum → L ≤ b - a →
            Q (b/5) / (Q (a/5) - Q (b/5)) ≤ R) (hR0 : 0 ≤ R)
        (hQ : Ql ≤ Q (j.maximum/5)) (hK₁ : 1 ≤ K₁ * Ql) (hK₁0 : 0 ≤ K₁)
        (hK₂ : ∀ a t' : ℝ, a ∈ Icc j.minimum j.maximum → first ≤ t' → a - t' ≤ length →
            Q (t'/5) ≤ K₂ * Q (a/5)) (hK₂0 : 0 ≤ K₂)
        (hX : X ≤ j.gap) (hX10 : X ≤ 10) (hg : 1 ≤ j.gap) (hc₁ : 0 ≤ c₁) (hc₂ : 0 ≤ c₂) (hc : c₁ + c₂ ≤ 0.0001)
        (corner₁ : K₁ * (1 + R) * (d + 10) * phi (1.9 + 10) ≤ c₁ * phi (1.9 + X))
        (corner₂ : K₂ * (1 + R) * (d + j.gap) * phi (1.9 + j.gap) ≤ c₂ * phi (1.9 + X)) :
        ∀ (q : Slice) (p : Option (ℝ × ℝ)), (Depth.split first length).fits q.a q.l p →
            q.a ∈ Icc j.minimum j.maximum → L ≤ q.b - q.a → 0 < q.b - q.a →
            j.gap ≤ q.l - q.prev → ∀ v ∈ Icc q.l q.r, v - q.l ≤ X →
            ∀ t D : ℝ, 1.9 ≤ t → 0 ≤ D → D ≤ d → q.debit p v t D := by
    intro q p hp ha hL hab hgap v hv hvX t D ht hD0 hD z hz x hx
    obtain ⟨t', d', rfl, h1, h2, h3, h4⟩ := hp
    obtain ⟨u, w, hu, hw, rfl⟩ := hx.2 t' d' rfl
    have hw' : Point.Remote (source.real (Ioo t' q.a)) q.prev (v + z) w := hw
    have hQa : 1 ≤ K₁ * Q (q.a/5) :=
        hK₁.trans (mul_le_mul_of_nonneg_left (hQ.trans (Q_anti (by linarith [ha.2]))) hK₁0)
    have hm := mass_le (by linarith) (hR _ _ ha hL)
    have s0 := (Witsenhausen.Anchor.source_Ioo (by linarith : q.a < q.b)).le
    have pu := part_debit hu (measureReal_le_one.trans
            (hQa.trans (by nlinarith [mul_le_mul_of_nonneg_left hm hK₁0])))
        hK₁0 hR0 s0 (by linarith [hv.1]) (by norm_num) (by linarith) hD0 hD (ht.trans hz) hvX
        (by linarith [hv.1]) hc₁ corner₁
    have mw : source.real (Ioo t' q.a) ≤ K₂ * (1 + R) * source.real (Ioo q.a q.b) := by
        rw [source_Ioo h2]
        nlinarith [hK₂ _ _ ha h1 h3, Q_nonneg (q.a/5), mul_le_mul_of_nonneg_left hm hK₂0]
    have pw := part_debit hw' mw hK₂0 hR0 s0 (by linarith [hv.1]) hg hX hD0 hD (ht.trans hz) hvX
        (by linarith [hv.1]) hc₂ corner₂
    rw [add_moment u w hu.pos hw.pos, show z - (q.l - v) = z + (v - q.l) by ring]
    have := mul_nonneg s0 (phi_pos (z + (v - q.l))).le
    nlinarith

theorem cut_of {c m E : ℝ} (hE : exp (-(c*m)) ≤ E) (h : 1 + E ≤ c*m) :
        1 + exp (-(c*m)) ≤ c*m := by linarith

theorem lowerMean_half {x D G s : ℝ} (hxD : x < D) (hG : 0 ≤ G) (hs : 0 ≤ s) :
        (x + D)/2 - 0.0001 ≤ lowerMean x D G s := by
    unfold lowerMean
    have e : exp (-(G*s)) ≤ 1 := exp_le_one_iff.2 (by nlinarith)
    have : (D - x)/2 ≤ (D - x)/(1 + exp (-(G*s))) :=
        div_le_div_of_nonneg_left (by linarith) (by positivity) (by linarith)
    linarith

/-- One `SideBill` from its numeric core and scalar facts. -/
theorem side_bill {l r d t x loss Dmin G V cut xlo xhi : ℝ} {debit : ℝ → Prop}
        (ok : SideOK Dmin G V cut loss xlo xhi) (ht : 1.9 ≤ t) (hx : x ∈ Icc l r)
        (hl : xlo ≤ l) (hr : r ≤ xhi) (hl1 : -1 ≤ l) (hr1 : r ≤ 1) (hr0 : 0 ≤ r)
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
        ok t x ht ⟨hl.trans hx.1, hx.2.trans hr⟩⟩
    · have hm : cut*G ≤ cut*(max Dmin (G + max x 0) - x) :=
          mul_le_mul_of_nonneg_left (by linarith) hcut0
      have := exp_le_exp.2 (neg_le_neg hm)
      linarith
    · intro z hz
      have m := lowerMean_half (x := x) (D := max Dmin (G + max x 0)) (G := G) (s := z - t)
          (by linarith) hG.le (by linarith)
      have g0 : (xlo + Dmin)/2 - 0.0001 ≤ lowerMean x (max Dmin (G + max x 0)) G (z - t) := by
          linarith [hx.1]
      have z1 : 0 ≤ z^2 - 1 := by nlinarith
      refine ⟨by linarith, ?_⟩
      nlinarith [mul_le_mul_of_nonneg_left g0 z1, mul_nonneg (by linarith : 0 ≤ z - 1.9)
          (by linarith : 0 ≤ 3.8*z + 2)]

set_option maxHeartbeats 1000000 in
/-- The payments half of `Screen.check`, from `SideOK` on both sides, the history
debit, and scalar facts at the worst corner. -/
theorem screen_sides {j : Level} {depth : Depth} {L W d X δ α β R cutD cutM : ℝ}
        (hX1 : X ≤ 1) (hW1 : W ≤ 1) (hWd : W ≤ d - W) (hg : 0 < j.gap)
        (hR : ∀ a b : ℝ, a ∈ Icc j.minimum j.maximum → L ≤ b - a →
            Q (b/5) / (Q (a/5) - Q (b/5)) ≤ R) (hR0 : 0 ≤ R)
        (hcD0 : 0 ≤ cutD) (hcD : cutD < 0.9) (hcDG : 1 + exp (-(cutD*(d - W))) ≤ cutD*(d - W))
        (hcM0 : 0 ≤ cutM) (hcM : cutM < 0.9) (hcMG : 1 + exp (-(cutM*j.gap)) ≤ cutM*j.gap)
        (hmD : 3.8 ≤ 2.61 * ((-X + (d - X))/2 - 0.0001))
        (hmM : 3.8 ≤ 2.61 * ((-W + j.gap)/2 - 0.0001))
        (hopp : R * (j.gap + d) * phi (1.9 + (d - X)) ≤ 0.0001 * phi (1.9 + W))
        (hdebit : ∀ (q : Slice) (p : Option (ℝ × ℝ)), depth.fits q.a q.l p →
            q.a ∈ Icc j.minimum j.maximum → L ≤ q.b - q.a → 0 < q.b - q.a →
            j.gap ≤ q.l - q.prev → ∀ v ∈ Icc q.l q.r, v - q.l ≤ X →
            ∀ t D : ℝ, 1.9 ≤ t → 0 ≤ D → D ≤ d → q.debit p v t D)
        (direct : SideOK (d - X) (d - W) (W^2/4) cutD β (-X) W)
        (mirror : SideOK j.gap j.gap (W^2/4) cutM α (-W) X)
        (hαβ : α + β ≤ δ) :
        ∀ (q : Slice) (p : Option (ℝ × ℝ)), depth.fits q.a q.l p →
            q.a ∈ Icc j.minimum j.maximum → L ≤ q.b - q.a → 0 < q.b - q.a →
            j.gap ≤ q.l - q.prev → q.r - q.l ∈ Icc 0 W → d ≤ q.u - q.l →
            ∀ v ∈ Icc q.l q.r, v - q.l ≤ X → q.Payments p v δ := by
    intro q p f ha hL hab hgap hw hd v hv hvX
    obtain ⟨w0, wW⟩ := hw
    have hd0 : 2.9 ≤ d - 2*X := by linarith
    have hV : ∀ k : ℝ, (q.r - k - (q.l - k))^2/4 ≤ W^2/4 := fun k => by
        rw [show q.r - k - (q.l - k) = q.r - q.l by ring]
        linarith [pow_le_pow_left₀ w0 wW 2]
    refine ⟨⟨α, β, hαβ, fun t x ht hx => ?_, fun t x ht hx => ?_⟩⟩
    · refine side_bill direct ht hx (by linarith) (by linarith [hv.1]) (by linarith)
          (by linarith [hv.1]) (by linarith [hv.2]) (by linarith [hv.1]) (by linarith [hv.1])
          (by linarith) (by linarith) (hV v) hcD0 hcD hcDG hmD ?_
      have hmx : max x 0 ≤ W := max_le (by linarith [hx.2, hv.1]) (by linarith)
      exact hdebit q p f ha hL hab hgap v hv hvX t _ ht
          ((by linarith : 0 ≤ d - X).trans (le_max_left _ _))
          (max_le (by linarith [hv.1]) (by linarith))
    · have ratio : q.ratio ≤ R := by
          unfold Slice.ratio
          rw [source_Ioi, source_Ioo (by linarith)]
          exact hR _ _ ha hL
      have ratio0 : 0 ≤ q.ratio := div_nonneg measureReal_nonneg measureReal_nonneg
      have hV' : (-q.l - -v - (-q.r - -v))^2/4 ≤ W^2/4 := by
          rw [show -q.l - -v - (-q.r - -v) = q.r - q.l by ring]
          linarith [pow_le_pow_left₀ w0 wW 2]
      refine side_bill mirror ht hx (by linarith [hv.1]) (by linarith) (by linarith [hv.1])
          (by linarith) (by linarith [hv.1]) (by linarith) hg (by linarith [hv.1])
          (by linarith) hV' hcM0 hcM hcMG hmM ?_
      intro z hz u hu
      have hmx : max x 0 ≤ X := max_le (by linarith [hx.2]) (by linarith [hv.1])
      have hDX : max j.gap (j.gap + max x 0) ≤ j.gap + X :=
          max_le (by linarith [hv.1]) (by linarith)
      have hD0 : 0 ≤ max j.gap (j.gap + max x 0) + u :=
          by linarith [le_max_left j.gap (j.gap + max x 0)]
      have hX0 : 0 ≤ X := by linarith [hv.1]
      have hz' : 1.9 ≤ z := ht.trans hz
      have e : -v - -q.u = q.u - v := by ring
      have hu' : d - X ≤ u := by
          have hu2 : -v - -q.u ≤ u := hu
          linarith only [hu2, hvX, hd]
      have tl := tail_debit (K := R) (G := j.gap + X) (g := d - X) (X := W) (z₀ := 1.9)
          (c := 0.0001) (z := z) (u := u) (y := q.r - v) hR0 (add_nonneg hg.le hX0)
          (by linarith only [hmD, hX0]) (by norm_num) (by linarith only [hmD, hX0, hW1])
          (by norm_num) (by rw [show j.gap + X + (d - X) = j.gap + d by ring]; exact hopp)
          hz' hu' (by linarith only [hv.1, wW]) (by linarith only [hv.2, hz'])
      rw [show z - (-q.r - -v) = z + (q.r - v) by ring]
      calc q.ratio * (max j.gap (j.gap + max x 0) + u) * phi (z + u)
              ≤ R * (j.gap + X + u) * phi (z + u) :=
              mul_le_mul_of_nonneg_right (mul_le_mul ratio (by linarith only [hDX]) hD0 hR0) (phi_pos _).le
          _ ≤ 0.0001 * phi (z + (q.r - v)) := tl

end Witsenhausen.Anchor.Discharge
