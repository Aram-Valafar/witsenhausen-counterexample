import LinkA.Rounding
import LinkA.Connector

open Finset MeasureTheory intervalIntegral
open scoped Interval BigOperators
namespace Witsenhausen

structure FaceBin where
  lo : ℝ
  hi : ℝ
  frac : ℝ
  ordered : lo ≤ hi
  inside : frac ∈ Set.Icc (0:ℝ) 1

noncomputable def FaceBin.value (b : FaceBin) := b.lo+b.frac*(b.hi-b.lo)
noncomputable def FaceBin.sample (b : FaceBin) := draw b.lo b.hi b.frac

private theorem finite_step {a b : ℝ} {p : Set ℝ} [DecidablePred (· ∈ p)] (hp : MeasurableSet p) :
    IntervalIntegrable (p.piecewise (fun _ ↦ a) (fun _ ↦ b)) volume 0 1 := by
  rw [intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one]
  exact Integrable.piecewise hp (integrableOn_const (by finiteness)) (integrableOn_const (by finiteness))

theorem FaceBin.integrable (b : FaceBin) : IntervalIntegrable b.sample volume 0 1 :=
  finite_step (a := b.hi) (b := b.lo) (p := Set.Iic b.frac) measurableSet_Iic

theorem FaceBin.reflected (b : FaceBin) :
    IntervalIntegrable (fun u ↦ b.sample (1-u)) volume 0 1 := by
  have h := finite_step (a := b.hi) (b := b.lo) (p := Set.Ici (1-b.frac)) measurableSet_Ici
  convert h using 1
  funext u
  simp only [FaceBin.sample, draw, Set.piecewise, Set.mem_Ici]
  split_ifs <;> first | rfl | linarith

theorem FaceBin.mean (b : FaceBin) : (∫ u in (0:ℝ)..1, b.sample u) = b.value :=
  draw_unbiased _ _ _ b.inside

/-- Source selection and its two bracketing face bins precede both draws. -/
structure PhaseAtom where
  x : ℝ
  s : ℝ
  c : ℝ
  r : ℝ
  keep : Bool
  left : FaceBin
  right : FaceBin

noncomputable def PhaseAtom.move (a : PhaseAtom) (v : ℝ) : ℝ :=
  if a.keep then (((1:ℝ)/256)*(⌊a.c/(1/256)+v⌋:ℝ)-(a.x-a.s+a.c))^2/25
  else (a.s-a.x)^2/25

noncomputable def PhaseAtom.adjust (a : PhaseAtom) (u : ℝ) : ℝ :=
  if a.keep then (1-1/2000:ℝ)*
    (a.right.sample u+a.left.sample (1-u)-(a.right.value+a.left.value)) else 0

theorem PhaseAtom.adjust_int (a : PhaseAtom) : IntervalIntegrable a.adjust volume 0 1 := by
  unfold adjust
  by_cases H : a.keep = true
  · simp only [H,if_true]
    exact (((a.right.integrable.add a.left.reflected).sub
      (intervalIntegral.intervalIntegrable_const (c := a.right.value+a.left.value))).const_mul _)
  · simp [H]

theorem PhaseAtom.adjust_mean (a : PhaseAtom) : (∫ u in (0:ℝ)..1, a.adjust u) = 0 := by
  unfold adjust
  by_cases H : a.keep = true <;> simp only [H,if_true]
  · rw [intervalIntegral.integral_const_mul,
        intervalIntegral.integral_sub (a.right.integrable.add a.left.reflected) intervalIntegral.intervalIntegrable_const,
        intervalIntegral.integral_add a.right.integrable a.left.reflected, reflect_integral]
    simp [a.right.mean,a.left.mean]
  · simp

theorem PhaseAtom.move_int (a : PhaseAtom) : IntervalIntegrable a.move volume 0 1 := by
  unfold move
  by_cases H : a.keep = true <;> simp only [H,if_true]
  · let k := a.c/(1/256)
    let f := fun (i : ℤ) ↦ ((1:ℝ)/256*(i:ℝ)-(a.x-a.s+a.c))^2/25
    let p := Set.Ici (1-Int.fract k)
    have h := finite_step (a := f (⌊k⌋+1)) (b := f ⌊k⌋) (p := p) measurableSet_Ici
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one] at h ⊢
    apply h.congr_fun_ae
    have off : ∀ᵐ v : ℝ ∂volume.restrict (Set.Ioc 0 1), v ≠ 1 := by
      apply ae_restrict_of_ae
      simp [ae_iff]
    filter_upwards [ae_restrict_mem measurableSet_Ioc,off] with v hv hn
    have hh := floor_draw k v ⟨hv.1.le,lt_of_le_of_ne hv.2 hn⟩
    change p.piecewise (fun _ ↦ f (⌊k⌋+1)) (fun _ ↦ f ⌊k⌋) v = (1/256*(⌊k+v⌋:ℝ)-(a.x-a.s+a.c))^2/25
    rw [hh]
    simp only [p,Set.piecewise,Set.mem_Ici,f,draw,Int.cast_add,Int.cast_one]
    split_ifs <;> first | rfl | linarith
  · exact intervalIntegral.intervalIntegrable_const

theorem PhaseAtom.move_mean (a : PhaseAtom) :
    (∫ v in (0:ℝ)..1, a.move v) ≤ (a.s-a.x)^2/25+1/6553600 := by
  unfold move
  by_cases H : a.keep = true <;> simp only [H,if_true]
  · have h := position_movement (by norm_num : 0 < (1/256:ℝ)) a.c (a.x-a.s+a.c)
    linarith
  · simp

/-- Integrate the shared position and antithetic face draws in order. -/
theorem average_atoms (S : Finset ℕ) (a : ℕ → PhaseAtom) (w : ℕ → ℝ)
    (pos : ∀ i ∈ S, 0 ≤ w i) (mass : ∑ i ∈ S, w i ≤ 1)
    (A B : ℝ)
    (phase : ∀ u ∈ Set.Ioo (0:ℝ) 1, u ≠ 1/4 → u ≠ 1/2 → u ≠ 3/4 →
      ∀ᵐ v ∂volume.restrict (Set.Icc (0:ℝ) 1), (if u < 1/4 ∨ 3/4 < u then A else B) ≤
        ∑ i ∈ S, w i*((a i).move v+((a i).r+(a i).adjust u))) :
    (A+B)/2-1/6553600 ≤ ∑ i ∈ S, w i*(((a i).s-(a i).x)^2/25+(a i).r) := by
  let f := fun i u ↦ w i*((∫ v in (0:ℝ)..1, (a i).move v)+((a i).r+(a i).adjust u))
  have inner (u : ℝ) (hu : u ∈ Set.Ioo (0:ℝ) 1) (h₁ : u ≠ 1/4) (h₂ : u ≠ 1/2) (h₃ : u ≠ 3/4) :
      (if u < 1/4 ∨ 3/4 < u then A else B) ≤ ∑ i ∈ S, f i u := by
    let m := fun i v ↦ w i*((a i).move v+((a i).r+(a i).adjust u))
    have hm i : IntervalIntegrable (m i) volume 0 1 :=
      ((a i).move_int.add intervalIntegral.intervalIntegrable_const).const_mul _
    have sm : IntervalIntegrable (fun v ↦ ∑ i ∈ S, m i v) volume 0 1 := by
      rw [show (fun v ↦ ∑ i ∈ S, m i v) = ∑ i ∈ S, m i by funext v; simp [sum_apply] ]
      exact IntervalIntegrable.sum S (fun i _ ↦ hm i)
    have H := integral_mono_ae_restrict zero_le_one
      (intervalIntegral.intervalIntegrable_const (c := if u < 1/4 ∨ 3/4 < u then A else B))
      sm (phase u hu h₁ h₂ h₃)
    rw [intervalIntegral.integral_finset_sum (fun i _ ↦ hm i)] at H
    have val i : (∫ v in (0:ℝ)..1, m i v) = f i u := by
      dsimp only [m,f]
      rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_add (a i).move_int
        (intervalIntegral.intervalIntegrable_const (c := (a i).r+(a i).adjust u))]
      simp
    simpa only [val,intervalIntegral.integral_const,sub_zero,one_smul] using H
  have hf i : IntervalIntegrable (f i) volume 0 1 :=
    ((intervalIntegral.intervalIntegrable_const (c := ∫ v in (0:ℝ)..1, (a i).move v)).add ((intervalIntegral.intervalIntegrable_const (c := (a i).r)).add (a i).adjust_int)).const_mul _
  have Q := quarter_average (f := fun u ↦ ∑ i ∈ S, f i u) (A := A) (B := B)
    (by rw [show (fun u ↦ ∑ i ∈ S, f i u) = ∑ i ∈ S, f i by funext u; simp [sum_apply] ]
        exact IntervalIntegrable.sum S (fun i _ ↦ hf i))
  have useQ : (A+B)/2 ≤ ∫ u in (0:ℝ)..1, ∑ i ∈ S, f i u := by
    apply Q <;> intro u hu <;> rcases hu with ⟨h,k⟩ <;>
      have H := inner u ⟨by linarith,by linarith⟩ (by intro e; linarith)
        (by intro e; linarith) (by intro e; linarith) <;>
      split_ifs at H <;> first | exact H | grind
  rw [intervalIntegral.integral_finset_sum (fun i _ ↦ hf i)] at useQ
  have evalF i : (∫ u in (0:ℝ)..1, f i u) =
      w i*((∫ v in (0:ℝ)..1, (a i).move v)+(a i).r) := by
    dsimp only [f]
    rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_add (intervalIntegral.intervalIntegrable_const (c := ∫ v in (0:ℝ)..1, (a i).move v)) ((intervalIntegral.intervalIntegrable_const (c := (a i).r)).add (a i).adjust_int), intervalIntegral.integral_add (intervalIntegral.intervalIntegrable_const (c := (a i).r)) (a i).adjust_int,(a i).adjust_mean]
    simp
  simp_rw [evalF] at useQ
  have bounds := sum_le_sum (s := S) (fun i hi ↦
    mul_le_mul_of_nonneg_left (add_le_add_right (a i).move_mean ((a i).r)) (pos i hi))
  have eq i : w i*(((a i).s-(a i).x)^2/25+1/6553600+(a i).r) =
      w i*(((a i).s-(a i).x)^2/25+(a i).r)+w i*(1/6553600) := by ring
  simp_rw [eq] at bounds
  rw [sum_add_distrib,←sum_mul] at bounds
  linarith

end Witsenhausen
