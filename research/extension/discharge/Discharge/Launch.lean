import Discharge.Normal
import Discharge.Screen

/-! `LaunchCells.mass`: past 39.125 the source tail is below the mass on
(Y, T). Both are values of Q, and 2·Q(7.825) ≤ Q(6.45). -/

namespace Witsenhausen.Anchor.Discharge

theorem launch_mass : ∀ Y T : ℝ, Y ∈ Set.Ioo 31.75 32.25 → T ∈ Set.Ioo 39.125 42.3125 →
        survival T ≤ Shape.mass Y T := by
    rintro Y T ⟨y0, y1⟩ ⟨t0, t1⟩
    rw [survival_eq, mass_eq (by linarith)]
    have u : Q (313/40) ≤ (25383398664877/10000000000000000000000000000) := Q_le_of (N := [2, 0, 1]) (D := [0, 3, 0, 1]) (R := [0, 1]) (c := 6) (E := (12643832460997/250000000000000000000000000)) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [pe]) (fun x => by simp only [pe]; ring) (fun x => by simp only [pe, pd, padd]; ring) (by norm_num) (by exp_bound) (by norm_num [pe])
    have l : (55868446950389/1000000000000000000000000) ≤ Q (129/20) := le_Q_of (N := [0, 1]) (D := [1, 0, 1]) (R := [1]) (c := -2) (E := (92497906602179/100000000000000000000000)) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [pe]) (fun x => by simp only [pe]; ring) (fun x => by simp only [pe, pd, padd]; ring) (by norm_num) (by norm_num [pe]) (by exp_bound) (by norm_num) (by norm_num [pe])
    have a := Q_anti (by linarith : (313/40:ℝ) ≤ T/5)
    have b := Q_anti (by linarith : Y/5 ≤ (129/20:ℝ))
    linarith

end Witsenhausen.Anchor.Discharge
