import AnchorStageH
import Discharge.Tail

/-! Three phase-polynomial edge bounds: `ShortCells.w`, `ShortCells.cut` and
`FinalCells.y`. Each edge is p(z) = p₀ + z·r(z) in the scaled phase z with
|z| ≤ 1, and |r(z)| is at most the sum of |coefficients| of r. The monomial
coefficients are the exact Chebyshev expansions of the integer data. -/

namespace Witsenhausen.Anchor.Discharge

open Cal Matrix

theorem pe_abs_le (l : List ℝ) {z : ℝ} (hz : |z| ≤ 1) : |pe l z| ≤ (l.map (|·|)).sum := by
    induction l with
    | nil => simp [pe]
    | cons a p ih =>
        simp only [pe, List.map_cons, List.sum_cons]
        calc |a + z * pe p z| ≤ |a| + |z| * |pe p z| := by rw [← abs_mul]; exact abs_add_le _ _
          _ ≤ |a| + 1 * (p.map (|·|)).sum := by
                gcongr
          _ = |a| + (p.map (|·|)).sum := by ring

theorem abs_outward (θ : ℝ) (l : Bool) : |outward θ l| = |θ| := by
    cases l <;> simp [outward]

set_option maxHeartbeats 1000000 in
/-- A nine-band coefficient vector in Chebyshev modes `T₀ … T₉`. -/
theorem nine_eval (c : Fin 10 → ℤ) (z : ℝ) : Nine.eval c z =
        ((c 0:ℝ) + c 1 * z + c 2 * (2*z^2-1) + c 3 * (4*z^3-3*z) + c 4 * (8*z^4-8*z^2+1) +
          c 5 * (16*z^5-20*z^3+5*z) + c 6 * (32*z^6-48*z^4+18*z^2-1) +
          c 7 * (64*z^7-112*z^5+56*z^3-7*z) + c 8 * (128*z^8-256*z^6+160*z^4-32*z^2+1) +
          c 9 * (256*z^9-576*z^7+432*z^5-120*z^3+9*z)) / 10^14 := by
    simp only [Nine.eval, Fin.sum_univ_succ, Fin.sum_univ_zero, Fin.val_zero, Fin.val_succ,
        Fin.succ_zero_eq_one, Fin.succ_one_eq_two, Fin.reduceSucc, Fin.isValue, Nat.reduceAdd,
        zero_add, add_zero]
    simp only [Reference.mode]
    ring

/-- The fourth nine-band edge at phase coordinate `z`. -/
theorem nine_edge_three (θ : ℝ) (l : Bool) :
        (Nine.atPhase θ).edge l 3 = (151055214688071/6250000000000:ℝ) +
            (16*outward θ l/3) * pe [(4278147781317/20000000000000:ℝ),
                (5120168839/25000000000000:ℝ), (-2212593/6250000000000:ℝ),
                (-42043/12500000000000:ℝ), (-3/156250000000:ℝ), (3/3125000000000:ℝ)]
                (16*outward θ l/3) := by
    rw [show (Nine.atPhase θ).edge l 3 = Nine.eval (Nine.edges 3) (16*outward θ l/3) from rfl,
        nine_eval]
    simp only [(by decide : Nine.edges 3 0 = 2416893675220715), (by decide : Nine.edges 3 1 = 21390712354269), (by decide : Nine.edges 3 2 = 10240169551), (by decide : Nine.edges 3 3 = -8850972), (by decide : Nine.edges 3 4 = -42025), (by decide : Nine.edges 3 5 = -120), (by decide : Nine.edges 3 6 = 3), (by decide : Nine.edges 3 7 = 0), (by decide : Nine.edges 3 8 = 0), (by decide : Nine.edges 3 9 = 0), pe]
    push_cast
    ring

theorem nine_r_bound (θ : ℝ) (l : Bool) (h : |16*outward θ l/3| ≤ 1) :
        |pe [(4278147781317/20000000000000:ℝ), (5120168839/25000000000000:ℝ),
            (-2212593/6250000000000:ℝ), (-42043/12500000000000:ℝ), (-3/156250000000:ℝ),
            (3/3125000000000:ℝ)] (16*outward θ l/3)| ≤ 21411255321789/100000000000000 := by
    have := pe_abs_le [(4278147781317/20000000000000:ℝ), (5120168839/25000000000000:ℝ),
            (-2212593/6250000000000:ℝ), (-42043/12500000000000:ℝ), (-3/156250000000:ℝ),
            (3/3125000000000:ℝ)] h
    norm_num at this ⊢
    linarith

theorem family_w : ∀ θ : ℝ, |θ| < 3/16 → ∀ l,
        (Nine.atPhase θ).edge l 3 ≤ 24.168835 + 1.15*|θ| := by
    intro θ hθ l
    have az : |16*outward θ l/3| = 16*|θ|/3 := by
        rw [abs_div, abs_mul, abs_outward]; norm_num
    have b := nine_r_bound θ l (by rw [az]; linarith)
    rw [nine_edge_three]
    have := le_abs_self ((16*outward θ l/3) * pe [(4278147781317/20000000000000:ℝ),
            (5120168839/25000000000000:ℝ), (-2212593/6250000000000:ℝ),
            (-42043/12500000000000:ℝ), (-3/156250000000:ℝ), (3/3125000000000:ℝ)]
            (16*outward θ l/3))
    rw [abs_mul, az] at this
    nlinarith [abs_nonneg θ, abs_nonneg (pe [(4278147781317/20000000000000:ℝ),
            (5120168839/25000000000000:ℝ), (-2212593/6250000000000:ℝ),
            (-42043/12500000000000:ℝ), (-3/156250000000:ℝ), (3/3125000000000:ℝ)]
            (16*outward θ l/3))]

theorem family_cut : ∀ θ : ℝ, |θ| < 0.004047 → ∀ l, (Nine.atPhase θ).edge l 3 ∈
        Set.Icc (24.14714 + 0.017071:ℝ) (24.19053 - 0.017071) := by
    intro θ hθ l
    have az : |16*outward θ l/3| = 16*|θ|/3 := by
        rw [abs_div, abs_mul, abs_outward]; norm_num
    have b := nine_r_bound θ l (by rw [az]; linarith)
    rw [nine_edge_three]
    have u := abs_le.mp (le_of_eq (abs_mul (16*outward θ l/3) (pe [(4278147781317/20000000000000:ℝ),
            (5120168839/25000000000000:ℝ), (-2212593/6250000000000:ℝ),
            (-42043/12500000000000:ℝ), (-3/156250000000:ℝ), (3/3125000000000:ℝ)]
            (16*outward θ l/3))))
    rw [az] at u
    have p := mul_le_mul (le_of_eq (rfl : 16*|θ|/3 = 16*|θ|/3)) b (abs_nonneg _)
        (by positivity)
    constructor <;> nlinarith [abs_nonneg θ]

/-- The fifth final-frame edge at phase coordinate `z = 200·outward θ l`. -/
theorem final_edge_four (θ : ℝ) (l : Bool) :
        (finalFrame θ).edge l 4 = (7993024298058907/250000000000000:ℝ) +
            (200*outward θ l) * pe [(1225049450373/200000000000000:ℝ),
                (85668323/500000000000000:ℝ), (-1069/125000000000000:ℝ),
                (-1/25000000000000:ℝ), (-3/62500000000000:ℝ)] (200*outward θ l) := by
    rw [show (finalFrame θ).edge l 4 = Reference.phasePoly (Reference.edges 4) (200*outward θ l)
        from rfl]
    simp only [Reference.phasePoly, Fin.reduceFinMk, Fin.isValue, (by decide : Reference.edges 4 0 = 31972097277903936), (by decide : Reference.edges 4 1 = 6125247245421), (by decide : Reference.edges 4 2 = 85668303), (by decide : Reference.edges 4 3 = -2153), (by decide : Reference.edges 4 4 = -5), (by decide : Reference.edges 4 5 = -3), pe]
    push_cast
    ring

theorem final_y : ∀ θ : ℝ, |θ| < 0.000168175 → ∀ l,
        (finalFrame θ).edge l 4 ≤ 31.972098 + 1.226*|θ| := by
    intro θ hθ l
    have az : |200*outward θ l| = 200*|θ| := by rw [abs_mul, abs_outward]; norm_num
    rw [final_edge_four]
    set r := [(1225049450373/200000000000000:ℝ), (85668323/500000000000000:ℝ),
        (-1069/125000000000000:ℝ), (-1/25000000000000:ℝ), (-3/62500000000000:ℝ)]
    have b0 := pe_abs_le r (z := 200*outward θ l) (by rw [az]; linarith)
    have b : |pe r (200*outward θ l)| ≤ 6125418597151/1000000000000000 := by
        simp only [r] at b0 ⊢; norm_num at b0 ⊢; linarith
    have u := le_abs_self ((200*outward θ l) * pe r (200*outward θ l))
    rw [abs_mul, az] at u
    have v := mul_le_mul_of_nonneg_left b (by positivity : (0:ℝ) ≤ 200*|θ|)
    nlinarith [abs_nonneg θ]

end Witsenhausen.Anchor.Discharge
