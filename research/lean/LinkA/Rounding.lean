import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Tactic

open MeasureTheory Set intervalIntegral
open scoped Interval

namespace Witsenhausen

/-- A half-open convention chooses the upper endpoint on the shared threshold.
Changing its value at equality does not change the uniform integral. -/
noncomputable def draw (lo hi θ u : ℝ) := if u ≤ θ then hi else lo

theorem integrate_draw (lo hi θ : ℝ) (hθ : θ ∈ Icc (0:ℝ) 1) (f : ℝ → ℝ) :
    (∫ u in (0:ℝ)..1, f (draw lo hi θ u)) = θ*f hi+(1-θ)*f lo := by
  let F := fun u ↦ f (draw lo hi θ u)
  have left : EqOn F (fun _ ↦ f hi) (Ι 0 θ) := by
    rw [uIoc_of_le hθ.1]
    intro u hu
    simp [F,draw,hu.2]
  have right : EqOn F (fun _ ↦ f lo) (Ι θ 1) := by
    rw [uIoc_of_le hθ.2]
    intro u hu
    simp [F,draw,not_le.mpr hu.1]
  change (∫ u in (0:ℝ)..1, F u) = _
  rw [← integral_add_adjacent_intervals ((intervalIntegrable_congr left).mpr intervalIntegrable_const)
    ((intervalIntegrable_congr right).mpr intervalIntegrable_const)]
  rw [integral_congr_ae (ae_of_all _ left), integral_congr_ae (ae_of_all _ right)]
  simp

theorem draw_unbiased (lo hi θ : ℝ) (hθ : θ ∈ Icc (0:ℝ) 1) :
    (∫ u in (0:ℝ)..1, draw lo hi θ u) = lo+θ*(hi-lo) := by
  have := integrate_draw lo hi θ hθ id
  dsimp at this
  linarith

theorem movement_rounding (lo hi θ x : ℝ) (hθ : θ ∈ Icc (0:ℝ) 1) :
    (∫ u in (0:ℝ)..1, (draw lo hi θ u-x)^2/25) ≤
      (lo+θ*(hi-lo)-x)^2/25 + (hi-lo)^2/100 := by
  rw [integrate_draw lo hi θ hθ (fun p ↦ (p-x)^2/25)]
  nlinarith [sq_nonneg ((hi-lo)*(θ-1/2))]

theorem reflect_integral (f : ℝ → ℝ) (a b : ℝ) :
    (∫ u in a..b, f (1-u)) = ∫ u in 1-b..1-a, f u :=
  integral_comp_sub_left f 1

theorem face_guard (lo hi θ u : ℝ) (hbin : lo ≤ hi)
    (hθ : θ ∈ Icc (0:ℝ) 1) (hu : u ∈ Icc (0:ℝ) 1) :
    lo+θ*(hi-lo) ≤ draw lo hi θ u+u*(hi-lo) := by
  by_cases h : u ≤ θ
  · rw [draw,if_pos h]
    nlinarith [mul_nonneg (sub_nonneg.mpr hbin) hu.1,
      mul_nonneg (sub_nonneg.mpr hbin) (sub_nonneg.mpr hθ.2)]
  · rw [draw,if_neg h]
    nlinarith [mul_nonneg (sub_nonneg.mpr hbin) (sub_nonneg.mpr (le_of_not_ge h))]

/-- This uses a single shared phase and its reflection. No independence between
the adjacent right and left face is used. -/
theorem antithetic_guard {lo hi lo' hi' θ θ' u lam a b : ℝ}
    (h : lo ≤ hi) (h' : lo' ≤ hi') (hθ : θ ∈ Icc (0:ℝ) 1)
    (hθ' : θ' ∈ Icc (0:ℝ) 1) (hu : u ∈ Icc (0:ℝ) 1)
    (hiu : u ∈ Icc a b) (hl : 0 ≤ lam) :
    let D := fun v ↦ v*(hi-lo)+(1-v)*lam*(hi'-lo')
    lo+θ*(hi-lo)+lam*(lo'+θ'*(hi'-lo')) ≤
      draw lo hi θ u + lam*draw lo' hi' θ' (1-u)+max (D a) (D b) := by
  dsimp only
  have right := face_guard lo hi θ u h hθ hu
  have h1 : 1-u ∈ Icc (0:ℝ) 1 := ⟨by linarith [hu.2],by linarith [hu.1]⟩
  have left := mul_le_mul_of_nonneg_left (face_guard lo' hi' θ' (1-u) h' hθ' h1) hl
  by_cases slope : 0 ≤ (hi-lo)-lam*(hi'-lo')
  · have bound := le_max_right (a*(hi-lo)+(1-a)*lam*(hi'-lo'))
      (b*(hi-lo)+(1-b)*lam*(hi'-lo'))
    nlinarith [mul_nonneg (sub_nonneg.mpr hiu.2) slope]
  · have bound := le_max_left (a*(hi-lo)+(1-a)*lam*(hi'-lo'))
      (b*(hi-lo)+(1-b)*lam*(hi'-lo'))
    nlinarith [mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hiu.1) (le_of_not_ge slope)]

theorem rounding_penalty : ((1:ℚ)/256)^2/100 = 1/6553600 := by norm_num

/-- Reflection of the actual floor rule away from its integer ties. -/
theorem reflect_floor (c v : ℝ) (off : c+v ≠ (⌊c+v⌋ : ℝ)) :
    ⌊-c+(1-v)⌋ = -⌊c+v⌋ := by
  apply Int.floor_eq_iff.mpr
  push_cast
  have h := Int.lt_floor_add_one (c+v)
  have strict := lt_of_le_of_ne (Int.floor_le (c+v)) off.symm
  constructor <;> linarith

/-- Any integral separation in lattice units survives the same position draw.
This includes the geometric minimum of 640 ticks for the 5/2 cover. -/
theorem shared_tick_separation {a b v : ℝ} {k : ℤ} (sep : a+k ≤ b) :
    ⌊a+v⌋+k ≤ ⌊b+v⌋ := by
  rw [← Int.floor_add_intCast]
  exact Int.floor_mono (by linarith)

/-- In a nonuniform mesh, a rounded-up bin may have a much smaller next
width. For that event only nonnegativity of the new upward width is needed. -/
theorem face_guard_nonuniform (lo hi upperWidth θ u : ℝ) (hbin : lo ≤ hi)
    (hθ : θ ∈ Icc (0:ℝ) 1) (hu : u ∈ Icc (0:ℝ) 1)
    (hw : 0 ≤ upperWidth) (next : θ < u → hi-lo ≤ upperWidth) :
    lo+θ*(hi-lo) ≤ draw lo hi θ u + u*upperWidth := by
  by_cases h : u ≤ θ
  · rw [draw,if_pos h]
    nlinarith [mul_nonneg hw hu.1,mul_nonneg (sub_nonneg.mpr hbin) (sub_nonneg.mpr hθ.2)]
  · have H := face_guard lo hi θ u hbin hθ hu
    exact H.trans (add_le_add_left (mul_le_mul_of_nonneg_left (next (lt_of_not_ge h)) hu.1) _)

theorem floor_draw (a v : ℝ) (hv : v ∈ Ico (0:ℝ) 1) :
    (⌊a+v⌋ : ℝ) = draw (⌊a⌋ : ℝ) ((⌊a⌋ : ℝ)+1) (Int.fract a) (1-v) := by
  have f := Int.fract_add_floor a
  have small := Int.fract_lt_one a
  have h := Int.floor_le a
  by_cases b : 1-v ≤ Int.fract a
  · rw [draw,if_pos b,show ⌊a+v⌋ = ⌊a⌋+1 by
      apply Int.floor_eq_iff.mpr
      push_cast
      constructor <;> linarith [hv.1,hv.2] ]
    norm_cast
  · rw [draw,if_neg b,show ⌊a+v⌋ = ⌊a⌋ by
      apply Int.floor_eq_iff.mpr
      constructor <;> linarith [hv.1,hv.2] ]

/-- At physical lattice spacing the movement penalty is uniform in the atom,
the true center, and its assigned displacement. -/
theorem position_movement {Δ : ℝ} (hΔ : 0 < Δ) (c d : ℝ) :
    (∫ v in (0:ℝ)..1, (Δ*(⌊c/Δ+v⌋:ℝ)-d)^2/25) ≤ (c-d)^2/25+Δ^2/100 := by
  let a := c/Δ
  let f := fun u ↦ (Δ*draw (⌊a⌋:ℝ) ((⌊a⌋:ℝ)+1) (Int.fract a) u-d)^2/25
  have eq : (∫ v in (0:ℝ)..1, (Δ*(⌊c/Δ+v⌋:ℝ)-d)^2/25) = ∫ u in (0:ℝ)..1, f u := by
    rw [← show (∫ u in (0:ℝ)..1, f (1-u)) = ∫ u in (0:ℝ)..1, f u by
      simp]
    apply intervalIntegral.integral_congr_ae
    have off : ∀ᵐ v : ℝ, v ≠ 1 := by
      rw [ae_iff]
      simp
    filter_upwards [off] with v hne
    intro hv
    rw [uIoc_of_le zero_le_one] at hv
    rw [floor_draw a v ⟨hv.1.le,lt_of_le_of_ne hv.2 hne⟩]
  rw [eq]
  have hd := Int.fract_add_floor a
  have ha : Δ*a = c := by dsimp [a]; field_simp
  have hd' : Δ*((⌊a⌋:ℝ)+Int.fract a) = c := by rwa [add_comm,hd]
  have hv := integrate_draw (⌊a⌋:ℝ) ((⌊a⌋:ℝ)+1) (Int.fract a)
    ⟨Int.fract_nonneg _,(Int.fract_lt_one _).le⟩ (fun p ↦ (Δ*p-d)^2/25)
  change (∫ u in (0:ℝ)..1, (Δ*draw _ _ _ u-d)^2/25) ≤ _
  rw [hv,← hd']
  nlinarith only [sq_nonneg (Δ*(Int.fract a-1/2))]

/-- Integrate the four quarter bounds after the reflected draw has been
paired. Endpoints may be handled by either neighboring cell. -/
theorem quarter_average {f : ℝ → ℝ} {A B : ℝ}
    (hi : IntervalIntegrable f volume 0 1)
    (q₁ : ∀ x ∈ Ioo 0 (1/4:ℝ), A ≤ f x)
    (q₂ : ∀ x ∈ Ioo (1/4:ℝ) (1/2), B ≤ f x)
    (q₃ : ∀ x ∈ Ioo (1/2:ℝ) (3/4), B ≤ f x)
    (q₄ : ∀ x ∈ Ioo (3/4:ℝ) 1, A ≤ f x) :
    (A+B)/2 ≤ ∫ x in (0:ℝ)..1, f x := by
  have sub {a b : ℝ} (ha : 0 ≤ a) (hb : a ≤ b) (hc : b ≤ 1) :
      IntervalIntegrable f volume a b := by
    apply hi.mono_set
    rw [uIcc_of_le hb,uIcc_of_le zero_le_one]
    exact Icc_subset_Icc ha hc
  have bound {a b k : ℝ} (ha : 0 ≤ a) (hb : a ≤ b) (hc : b ≤ 1)
      (h : ∀ x ∈ Ioo a b, k ≤ f x) : (b-a)*k ≤ ∫ x in a..b, f x := by
    simpa using integral_mono_on_of_le_Ioo hb (intervalIntegrable_const (c := k))
      (sub ha hb hc) h
  rw [← integral_add_adjacent_intervals (b := (1/4:ℝ)) (sub (by norm_num) (by norm_num) (by norm_num))
    (sub (by norm_num) (by norm_num) (by norm_num)),
    ← integral_add_adjacent_intervals (a := (1/4:ℝ)) (b := (1/2:ℝ)) (sub (by norm_num) (by norm_num) (by norm_num))
    (sub (by norm_num) (by norm_num) (by norm_num)),
    ← integral_add_adjacent_intervals (a := (1/2:ℝ)) (b := (3/4:ℝ)) (sub (by norm_num) (by norm_num) (by norm_num))
    (sub (by norm_num) (by norm_num) (by norm_num))]
  linarith [bound (by norm_num) (by norm_num) (by norm_num) q₁,
    bound (by norm_num) (by norm_num) (by norm_num) q₂,
    bound (by norm_num) (by norm_num) (by norm_num) q₃,
    bound (by norm_num) (by norm_num) (by norm_num) q₄]

end Witsenhausen
