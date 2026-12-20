import Discharge.CenterStepsCert.Read

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

open CGrid CenterTable Finset

set_option maxHeartbeats 2000000

private theorem nadd (a b : ℕ) : Nat.add a b = a + b := rfl
private theorem nsub (a b : ℕ) : Nat.sub a b = a - b := rfl
private theorem nmul (a b : ℕ) : Nat.mul a b = a * b := rfl

def raw (rev : Bool) (i r x n : ℕ) : ℤ :=
    ∑ t ∈ range n, (mass rev i t : ℤ) * ((curve rev r x t : ℤ) - 4997120000)

private theorem mass_reflect {n k : ℕ} (h : n + k = 3325) :
        siteMassShift n = siteMassShift k := by
    unfold siteMassShift massAtNat
    simp only [Nat.ble_eq, Nat.blt_eq, nsub]
    split_ifs <;> first | omega | (apply congrArg massHalf; omega)

private theorem near_eq {a r h t m C : ℕ}
        (hd : absDist2 m C = if a = 0 then 3+2*t else if t = 0 then 1 else 2*t-1) :
        nearValNat (rowH r h) (rowQU r) C m = curveZPos a r h t := by
    unfold nearValNat quadValNat curveZPos xSqNat
    simp only [Nat.ble_eq, Nat.beq_eq, nadd, nmul, nsub, hd, min_def]
    split_ifs <;> omega

private theorem short_sum {i j : Cell} (hf : i.follows j) (hs : D.short i j = true)
        (x y : Corner) (d : ℕ) (hd : i.i.val + d = j.i.val) :
        D.link i j x y =
            ((∑ t ∈ range (2*d), (mass false i.i.val t : ℤ) *
                ((min (curve false i.j.val x.val t)
                    (curve true j.j.val y.val (2*d-1-t)) : ℤ) - 4997120000) : ℤ) : ℝ) /
                (1000000 * 2 ^ 43) := by
    let f (n : ℕ) : ℤ := (min (curve false i.j.val x.val (n-2*i.i.val))
        (curve true j.j.val y.val (2*j.i.val-1-n)) : ℤ) - 4997120000
    have h := siteMassShift_sum_Ico (2*i.i.val) 0 (2*d) f
    rw [Nat.Ico_zero_eq_range] at h
    have he : clampM (2*i.i.val) (2*d) = clampM (2*j.i.val) 0 := by
        unfold clampM
        simp only [nadd, show 2*i.i.val + 2*d = 2*j.i.val by omega, add_zero]
    rw [he] at h
    rw [D_link_short_eq_Ico hf hs]
    congr 2
    refine Eq.trans ?_ (h.symm.trans ?_)
    · apply sum_congr rfl
      intro m hm
      obtain ⟨h0, h1⟩ := mem_Ico.mp hm
      simp only [clampM, Nat.blt_eq, nadd, nmul, nsub, add_zero] at h0 h1
      have bound : m < 2688 := by split_ifs at h1 <;> omega
      have hl : 2*i.i.val ≤ m+319 := by split_ifs at h0 <;> omega
      have hu : m+319 < 2*j.i.val := by split_ifs at h1 <;> omega
      have ha : cornerPos x ≤ 1 := by fin_cases x <;> decide
      have hb : cornerPos y ≤ 1 := by fin_cases y <;> decide
      have l := near_eq (a := cornerPos x) (r := i.j.val) (h := cornerH x) (m := m)
          (C := 4*i.i.val + 4*cornerPos x + 1) (t := m+319-2*i.i.val) (by
              unfold absDist2
              simp only [nadd, nmul, nsub, Nat.ble_eq]
              split_ifs <;> omega)
      have z := near_eq (r := j.j.val) (h := cornerH y) (m := m)
          (C := 4*j.i.val + 4*cornerPos y + 1) (t := 2*j.i.val-1-(m+319))
          (a := 1 - cornerPos y) (by
              unfold absDist2
              simp only [nadd, nmul, nsub, Nat.ble_eq]
              split_ifs <;> omega)
      rw [l, z]
      rfl
    · apply sum_congr rfl
      intro t _
      dsimp only [f]
      rw [show 2*i.i.val + t - 2*i.i.val = t by omega,
          show 2*j.i.val-1-(2*i.i.val + t) = 2*d-1-t by omega]
      rfl

theorem split_link {i j : Cell} (hf : i.follows j) (hs : D.short i j = true)
        (x y : Corner) {d : ℕ} (hd : i.i.val + d = j.i.val)
        (ok : goodCut d i.j.val j.j.val x.val y.val = true) :
        let c := crossing d i.j.val j.j.val x.val y.val
        D.link i j x y =
            ((raw false i.i.val i.j.val x.val c + raw true j.i.val j.j.val y.val (2*d-c) : ℤ) :
                ℝ) / (1000000 * 2 ^ 43) := by
    dsimp only
    rw [short_sum hf hs x y d hd]
    set c := crossing d i.j.val j.j.val x.val y.val
    simp only [goodCut, Bool.and_eq_true, Bool.or_eq_true, Nat.ble_eq,
        Nat.beq_eq, nsub, nmul, show crossing d i.j.val j.j.val x.val y.val = c from rfl] at ok
    obtain ⟨⟨hc, hL⟩, hR⟩ := ok
    let f (t : ℕ) : ℤ := (mass false i.i.val t : ℤ) *
        ((min (curve false i.j.val x.val t)
            (curve true j.j.val y.val (2*d-1-t)) : ℤ) - 4997120000)
    have splitSum := sum_range_add f c (2*d-c)
    rw [Nat.add_sub_of_le hc, ← sum_range_reflect (fun t => f (c+t))] at splitSum
    congr 2
    refine splitSum.trans (congrArg₂ (· + ·) ?_ ?_)
    · apply sum_congr rfl
      intro t ht
      have hl := mem_range.mp ht
      have h : curve false i.j.val x.val t ≤ curve true j.j.val y.val (2*d-1-t) :=
          (curveZPos_mono _ _ _ _ (c-1) (by omega)).trans
              ((hL.resolve_left (by omega)).trans (curveZPos_mono _ _ _ _ _ (by omega)))
      dsimp only [f]
      rw [min_eq_left (Int.ofNat_le.mpr h)]
    · apply sum_congr rfl
      intro t ht
      have hl := mem_range.mp ht
      have h : curve true j.j.val y.val t ≤ curve false i.j.val x.val (2*d-1-t) :=
          (curveZPos_mono _ _ _ _ (2*d-1-c) (by omega)).trans
              ((hR.resolve_left (by omega)).trans (curveZPos_mono _ _ _ _ _ (by omega)))
      have hm : mass false i.i.val (2*d-1-t) = mass true j.i.val t := by
          apply mass_reflect
          change 2*i.i.val + (2*d-1-t) + (2*(1663-j.i.val) + t) = 3325
          omega
      dsimp only [f]
      rw [show c + (2*d-c-1-t) = 2*d-1-t by omega, show 2*d-1-(2*d-1-t) = t by omega,
          hm, min_eq_right (Int.ofNat_le.mpr h)]

end Witsenhausen.Anchor.Discharge.CenterStepsCert
