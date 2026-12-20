import Discharge.Inside

/-! Calibration on the fixed and moving eleven-band partitions. The same
coefficient bounds work on the entire phase interval [-1, 1]. Both signs
of the reflected polynomial and the physical coordinate are retained. -/

namespace Witsenhausen.Anchor.Discharge.Calibration

open Cal Reference Set
noncomputable section

/-- Majorize the differentiated Chebyshev recurrence on the closed unit interval. -/
def slopeBound : ℕ → ℤ
    | 0 => 0
    | 1 => 1
    | n+2 => 2 + 2*slopeBound (n+1) + slopeBound n

def slope (x : ℝ) (n : ℕ) := deriv (fun y => mode y n) x

theorem mode_deriv (x : ℝ) (n : ℕ) :
        HasDerivAt (fun y => mode y n) (slope x n) x :=
    ((mode_smooth n).differentiable le_rfl x).hasDerivAt

theorem mode_bound {x : ℝ} (hx : |x| ≤ 1) (n : ℕ) : |slope x n| ≤ slopeBound n := by
    induction n using Nat.twoStepInduction with
    | zero => simp [slope,mode,slopeBound]
    | one => simp [slope,mode,slopeBound]
    | more n h k =>
        have u := (((hasDerivAt_id' x).const_mul 2).fun_mul
            (mode_deriv x (n+1))).sub (mode_deriv x n)
        have d : slope x (n+2) =
                2*1*mode x (n+1) + 2*x*slope x (n+1) - slope x n := u.deriv
        rw [d,slopeBound,Int.cast_add,Int.cast_add,Int.cast_mul]
        refine (abs_sub _ _).trans (add_le_add ((abs_add_le _ _).trans ?_) h)
        rw [abs_mul,abs_mul,abs_mul]
        norm_num
        apply add_le_add
        · exact mul_le_of_le_one_right (by norm_num) (abs_mode_le hx _)
        · exact (mul_le_mul_of_nonneg_right
            (mul_le_of_le_one_right (by norm_num) hx) (abs_nonneg _)).trans
            (mul_le_mul_of_nonneg_left k (by norm_num))

variable (c : Fin 16 → ℝ)

def curve (y : ℝ) := ∑ j, c j * mode y j

def gradient (y : ℝ) := ∑ j, c j * slope y j

theorem curve_deriv (y : ℝ) : HasDerivAt (curve c) (gradient c y) y :=
    HasDerivAt.fun_sum (A := fun (j : Fin 16) z => c j * mode z j)
        (fun j _ => (mode_deriv y j).const_mul (c j))

structure Control : Prop where
    first : c 1 ∈ Icc (0.10:ℝ) 0.132
    tail : ∑ j : Fin 14, |c j.succ.succ| * slopeBound j.succ.succ.val ≤ (0.008:ℝ)

theorem Control.gradient_range (h : Control c) {y : ℝ} (hy : |y| ≤ 1) :
        gradient c y ∈ Icc (0:ℝ) 0.14 := by
    have a : |∑ j : Fin 14, c j.succ.succ * slope y j.succ.succ| ≤ (0.008:ℝ) := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum ?_).trans h.tail)
        intro j _
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (mode_bound hy _) (abs_nonneg _)
    have d0 : slope y 0 = 0 := by simp [slope,mode]
    have d1 : slope y 1 = 1 := by simp [slope,mode]
    unfold gradient
    rw [Fin.sum_univ_succ,Fin.sum_univ_succ]
    change c 0 * slope y 0 + (c 1 * slope y 1 + _) ∈ _
    rw [d0,d1,mul_zero,zero_add,mul_one]
    obtain ⟨l,r⟩ := abs_le.mp a
    constructor <;> linarith [h.first.1,h.first.2]

theorem controlled {p : Curve} (len : 5.6 ≤ p.b-p.a) (h : Control p.coeff) :
        p.Test := by
    have d : 0 < p.b-p.a := by linarith
    have o := sub_pos.mp d
    have r (x : ℝ) (hx : x ∈ Icc p.a p.b) :
            deriv p.physical x ∈ Icc (0:ℝ) (0.14*(2/(p.b-p.a))) := by
        have hu : |p.up x| ≤ 1 := by
            rw [Curve.up,abs_le]
            have u : 0 ≤ 2*(x-p.a)/(p.b-p.a) :=
                div_nonneg (by linarith [hx.1]) d.le
            have v : 2*(x-p.a)/(p.b-p.a) ≤ 2 :=
                (div_le_iff₀ d).mpr (by linarith [hx.2])
            constructor <;> linarith
        have du : HasDerivAt p.up (2/(p.b-p.a)) x := by
            simpa only [Curve.up,mul_one] using
                ((((hasDerivAt_id' x).sub_const p.a).const_mul 2).div_const
                    (p.b-p.a)).sub_const 1
        have k {v : ℝ} (hv : |v| ≤ 1) :
                gradient p.coeff v * (2/(p.b-p.a)) ∈ Icc (0:ℝ) (0.14*(2/(p.b-p.a))) :=
            ⟨mul_nonneg (h.gradient_range _ hv).1 (by positivity),
                mul_le_mul_of_nonneg_right (h.gradient_range _ hv).2 (by positivity)⟩
        unfold Curve.physical
        split
        · have t := ((curve_deriv p.coeff (-p.up x)).comp x du.neg).neg
          rw [mul_neg,neg_neg] at t
          exact t.deriv.symm ▸ k (show |-p.up x| ≤ 1 by rwa [abs_neg])
        · have t := (curve_deriv p.coeff (p.up x)).comp x du
          exact t.deriv.symm ▸ k hu
    refine ⟨o,fun x hx => ⟨(r x hx).1,(r x hx).2.trans ?_⟩,?_⟩
    · rw [← mul_div_assoc,div_le_iff₀ d]
      linarith
    have k (x : ℝ) (hx : x ∈ Icc p.a p.b) :
            ‖deriv p.physical x‖ ≤ 0.14*(2/(p.b-p.a)) := by
        rw [Real.norm_eq_abs,abs_of_nonneg (r x hx).1]
        exact (r x hx).2
    have z := (convex_Icc p.a p.b).norm_image_sub_le_of_norm_deriv_le
        (fun x _ => p.smooth_physical.differentiable le_rfl x) k
        (left_mem_Icc.mpr o.le) (right_mem_Icc.mpr o.le)
    rw [Real.norm_eq_abs,Real.norm_eq_abs,abs_of_pos d,mul_assoc,div_mul_cancel₀ _ d.ne'] at z
    exact (le_abs_self _).trans (z.trans (by norm_num))

/-- Integer radius around the constant Chebyshev coefficient. -/
def rad {n : ℕ} (c : Fin (n+1) → ℤ) : ℤ := ∑ i : Fin n, |c i.succ|

theorem series_radius {n : ℕ} (a : Fin (n+1) → ℤ) {z : ℝ} (hz : |z| ≤ 1) :
        |(∑ i, (a i : ℝ)*mode z i) - (a 0 : ℝ)| ≤ (rad a : ℝ) := by
    rw [Fin.sum_univ_succ,Fin.val_zero,show mode z 0 = 1 from rfl,mul_one,add_sub_cancel_left]
    rw [rad,Int.cast_sum]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    rw [Int.cast_abs,abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hz _)

theorem phase_sum (a : Fin 6 → ℤ) (z : ℝ) :
        phasePoly a z = (∑ i, (a i : ℝ)*mode z i) / 10^15 := by
    simp only [phasePoly,Fin.sum_univ_succ,Fin.sum_univ_zero,Fin.val_succ,Fin.val_zero]
    norm_num [mode,Fin.reduceFinMk]
    ring!

theorem phase_radius (a : Fin 6 → ℤ) {z : ℝ} (hz : |z| ≤ 1) :
        |phasePoly a z * 10^15 - (a 0 : ℝ)| ≤ (rad a : ℝ) := by
    rw [phase_sum,div_mul_cancel₀ _ (by norm_num)]
    exact series_radius a hz

def data (moving : Bool) : Fin 6 → Fin 16 → Fin 6 → ℤ :=
    if moving then Reference.curves else Eleven.curves

def frame (moving : Bool) (θ : ℝ) := if moving then finalFrame θ else Eleven.atPhase θ

theorem slopeBound_nonneg (n : ℕ) : 0 ≤ slopeBound n := by
    induction n using Nat.twoStepInduction with
    | zero => rfl
    | one => decide
    | more n h k => rw [slopeBound]; omega

theorem first_data : ∀ b i,
        100*10^12 ≤ data b i 1 0 - rad (data b i 1) ∧
        data b i 1 0 + rad (data b i 1) ≤ 132*10^12 := by
    decide +kernel

theorem tail_data : ∀ b i,
        (∑ j : Fin 14, (|data b i j.succ.succ 0| + rad (data b i j.succ.succ)) *
            slopeBound j.succ.succ.val) ≤ 8*10^12 := by
    decide +kernel

theorem coeff_control (b : Bool) (i : Fin 6) {θ : ℝ} (ht : |200*θ| ≤ 1) (l : Bool) :
        Control ((frame b θ).coeff l i) := by
    let z := 200*outward θ l
    have hz : |z| ≤ 1 := by
        rw [abs_mul] at ht
        unfold z
        rwa [abs_mul,Cal.abs_outward]
    have e : (frame b θ).coeff l i = fun j => phasePoly (data b i j) z := by
        cases b <;> rfl
    rw [e]
    constructor
    · have a : (100:ℝ)*10^12 ≤ data b i 1 0 - (rad (data b i 1) : ℝ) := by
          exact_mod_cast (first_data b i).1
      have u : (data b i 1 0 : ℝ) + rad (data b i 1) ≤ 132*10^12 := by
          exact_mod_cast (first_data b i).2
      obtain ⟨v,w⟩ := abs_le.mp (phase_radius (data b i 1) hz)
      constructor <;> linarith
    · let B (j : Fin 14) := (|data b i j.succ.succ 0| + rad (data b i j.succ.succ)) *
          slopeBound j.succ.succ.val
      have r : ((∑ j, B j : ℤ) : ℝ) ≤ 8*10^12 := by exact_mod_cast tail_data b i
      apply le_of_mul_le_mul_right _ (by norm_num : (0:ℝ) < 10^15)
      rw [Finset.sum_mul]
      refine le_trans (b := ((∑ j, B j : ℤ) : ℝ)) ?_ (by linarith only [r])
      rw [Int.cast_sum]
      apply Finset.sum_le_sum
      intro j _
      dsimp only [B]
      rw [Int.cast_mul,Int.cast_add,Int.cast_abs,mul_right_comm]
      apply mul_le_mul_of_nonneg_right _ (by exact_mod_cast slopeBound_nonneg _)
      rw [← abs_of_pos (show (0:ℝ) < 10^15 by norm_num),← abs_mul]
      have h := phase_radius (data b i j.succ.succ) hz
      linarith only [(abs_sub_abs_le_abs_sub _ _).trans h]

/-- Coarse outward locations in tenths, shared by the actual and nominal cuts. -/
def ref10 : Fin 5 → ℤ := ![33,100,169,242,320]

def Near (x : Bool → Fin 6 → ℝ) : Prop :=
    ∀ l, (∀ i : Fin 5, |x l i.castSucc - (ref10 i : ℝ)/10| ≤ 0.5) ∧ 39 ≤ x l 5

def previous (x : Bool → Fin 6 → ℝ) (l : Bool) (i : Fin 6) : ℝ :=
    if i = 0 then -x (!l) 0 else x l (i-1)

theorem length {x : Bool → Fin 6 → ℝ} (h : Near x) (l : Bool) (i : Fin 6) :
        5.6 ≤ x l i - previous x l i := by
    have h₀ (s) : 2.8 ≤ x s 0 := by
        have k : |x s 0 - (33:ℝ)/10| ≤ 0.5 := (h s).1 0
        linarith [(abs_le.mp k).1]
    have h₄ : x l 4 ≤ 32.5 := by
        have k : |x l 4 - (320:ℝ)/10| ≤ 0.5 := (h l).1 4
        linarith [(abs_le.mp k).2]
    have gaps : ∀ j : Fin 4, 66 ≤ ref10 j.succ - ref10 j.castSucc := by decide +kernel
    have step (j : Fin 4) : 5.6 ≤ x l j.succ.castSucc - x l j.castSucc.castSucc := by
        have g : (66:ℝ) ≤ ref10 j.succ - (ref10 j.castSucc : ℝ) := by
            exact_mod_cast gaps j
        linarith [(abs_le.mp ((h l).1 j.succ)).1,(abs_le.mp ((h l).1 j.castSucc)).2]
    fin_cases i
    · change 5.6 ≤ x l 0 - -x (!l) 0
      linarith [h₀ l,h₀ (!l)]
    · exact step 0
    · exact step 1
    · exact step 2
    · exact step 3
    · change 5.6 ≤ x l 5 - x l 4
      linarith [(h l).2]

def knots (b : Bool) : Fin 6 → Fin 6 → ℤ :=
    if b then Reference.edges else Eleven.edges

theorem knots_data : ∀ b (i : Fin 5), |knots b i.castSucc 0 - ref10 i * 10^14| +
        rad (knots b i.castSucc) ≤ 25*10^13 := by
    decide +kernel

theorem frame_edge (b : Bool) {θ : ℝ} (ht : |200*θ| ≤ 1) (l : Bool) (i : Fin 5) :
        |(frame b θ).edge l i.castSucc - (ref10 i : ℝ)/10| ≤ 0.25 := by
    have hz : |200*outward θ l| ≤ 1 := by
        rw [abs_mul,Cal.abs_outward,← abs_mul]
        exact ht
    let a := knots b i.castSucc
    have e : (frame b θ).edge l i.castSucc = phasePoly a (200*outward θ l) := by
        cases b <;> rfl
    have d : |(a 0 : ℝ) - ref10 i * (10:ℝ)^14| + (rad a : ℝ) ≤ 25*10^13 := by
        exact_mod_cast knots_data b i
    rw [e,abs_le]
    obtain ⟨u,v⟩ := abs_le.mp (phase_radius a hz)
    constructor <;> linarith [le_abs_self ((a 0 : ℝ) - ref10 i*(10:ℝ)^14),
        neg_le_abs ((a 0 : ℝ) - ref10 i*(10:ℝ)^14)]

theorem last_edge (θ : ℝ) (l : Bool) :
        (Eleven.atPhase θ).edge l 5 = 39.125 ∧ (finalFrame θ).edge l 5 = 40.375 := by
    have a : Eleven.edges 5 = fun j => if j = 0 then 39125000000000000 else 0 := by
        funext j; fin_cases j <;> rfl
    have b : Reference.edges 5 = fun j => if j = 0 then 40375000000000000 else 0 := by
        funext j; fin_cases j <;> rfl
    norm_num [Eleven.atPhase,finalFrame,cut,a,b,phasePoly]

theorem near_frame (b : Bool) {θ : ℝ} (ht : |200*θ| ≤ 1) : Near (frame b θ).edge := by
    intro l
    refine ⟨fun i => (frame_edge b ht l i).trans (by norm_num),?_⟩
    cases b
    · change 39 ≤ (Eleven.atPhase θ).edge l 5
      rw [(last_edge θ l).1]
      norm_num
    · change 39 ≤ (finalFrame θ).edge l 5
      rw [(last_edge θ l).2]
      norm_num

theorem nominal (b : Bool) {θ : ℝ} (ht : |200*θ| ≤ 1) (i : Fin 11) :
        ((frame b θ).long i).Test := by
    let F := frame b θ
    have len (l j) : 5.6 ≤ F.edge l j - F.prev l j := length (near_frame b ht) l j
    have left (j) : (F.left j).Test := by
        apply controlled _ (coeff_control b j ht true)
        change 5.6 ≤ -F.prev true j - -F.edge true j
        rw [neg_sub_neg]
        exact len true j
    have right (j) : (F.row false j).Test :=
        controlled (len false j) (coeff_control b j ht false)
    fin_cases i
    · exact left 5
    · exact left 4
    · exact left 3
    · exact left 2
    · exact left 1
    · exact right 0
    · exact right 1
    · exact right 2
    · exact right 3
    · exact right 4
    · exact right 5

theorem fixed_nominal (q : Six) (h : fixedZone q) (i : Fin 11) :
        ((fixedBoard q).tile i).P.Test := by
    have t : |200*midpoint q.toFirst| ≤ 1 := by
        rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 200)]
        linarith [h.1]
    exact nominal false t i

theorem moving_nominal (q : Six) (h : finalZone q) (i : Fin 11) :
        ((movingBoard q).tile i).P.Test := by
    have t : |200*midpoint q.toFirst| ≤ 1 := by
        rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 200)]
        linarith [h.1]
    exact nominal true t i

theorem early_edge {θ : ℝ} (ht : |θ| < 0.004047) (l : Bool) (i : Fin 4) :
        |(Nine.atPhase θ).edge l i.castSucc - (ref10 i.castSucc : ℝ)/10| ≤ 0.25 := by
    have bound : ∀ j : Fin 4, |Nine.edges j.castSucc 0 - ref10 j.castSucc * 10^13| +
            rad (Nine.edges j.castSucc) ≤ 25*10^12 := by
        decide +kernel
    let a := Nine.edges i.castSucc
    let z := 16*outward θ l/3
    have hz : |z| ≤ 1 := by
        unfold z
        rw [abs_div,abs_mul,Cal.abs_outward]
        norm_num
        linarith
    have d : |(a 0 : ℝ) - ref10 i.castSucc * (10:ℝ)^13| + (rad a : ℝ) ≤ 25*10^12 := by
        exact_mod_cast bound i
    change |(∑ j, (a j : ℝ)*mode z j) / 10^14 - (ref10 i.castSucc : ℝ)/10| ≤ 0.25
    obtain ⟨u,v⟩ := abs_le.mp (series_radius a hz)
    rw [abs_le]
    constructor <;> linarith [le_abs_self ((a 0 : ℝ) - ref10 i.castSucc*(10:ℝ)^13),
        neg_le_abs ((a 0 : ℝ) - ref10 i.castSucc*(10:ℝ)^13)]

def physical (q : Six) (x : Bool → ℝ) (l : Bool) (i : Fin 6) : ℝ :=
    if i = 5 then x l else q.atCut l i

theorem physical_cast (q : Six) (x : Bool → ℝ) (l : Bool) (i : Fin 5) :
        physical q x l i.castSucc = q.atCut l i.castSucc := by
    exact if_neg (show i.castSucc ≠ (5 : Fin 6) from Fin.castSucc_ne_last i)

theorem fixed_near (q : Six) (h : fixedZone q) : Near (physical q (fun _ => 39.125)) := by
    have limits : ∀ j : Fin 4, earlyWeights.limit j ≤ 0.25 := by
        intro j
        fin_cases j <;> norm_num [earlyWeights,Matrix.cons_val]
    intro l
    refine ⟨fun i => ?_,by change (39:ℝ) ≤ 39.125; norm_num⟩
    refine Fin.lastCases ?_ (fun j => ?_) i
    · change |q.y l - (320:ℝ)/10| ≤ 0.5
      obtain ⟨d,e⟩ := h.2.2 l
      rw [abs_le]
      constructor <;> linarith
    · have eq : physical q (fun _ => 39.125) l j.castSucc.castSucc =
                shortCuts q.toExtended l j := by fin_cases j <;> rfl
      rw [eq]
      have k := (h.2.1 l j).le.trans (limits j)
      exact (abs_sub_le _ _ _).trans
          ((add_le_add k (early_edge h.1 l j)).trans (by norm_num))

theorem moving_near (q : Six) (h : finalZone q) : Near (physical q q.h) := by
    have limits : ∀ j : Fin 5, fixedWeights.limit j ≤ 0.25 := by
        intro j
        fin_cases j <;> norm_num [fixedWeights,Matrix.cons_val]
    have t : |200*midpoint q.toFirst| ≤ 1 := by
        rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 200)]
        linarith [h.1]
    intro l
    refine ⟨fun i => ?_,?_⟩
    · rw [physical_cast]
      have k := (h.2.1 l i).le.trans (limits i)
      exact (abs_sub_le _ _ _).trans
          ((add_le_add k (frame_edge false t l i)).trans (by norm_num))
    · change 39 ≤ q.h l
      linarith [(h.2.2 l).1]

theorem actual (q : Six) (x : Bool → ℝ) (F : Frame 5) (b : Bool)
        (h : Near (physical q x)) (i : Fin 11) :
        ((eleven q x F.long b).tile i).c < ((eleven q x F.long b).tile i).e := by
    have k (l j) : previous (physical q x) l j < physical q x l j :=
        sub_pos.mp (lt_of_lt_of_le (by norm_num : (0:ℝ) < 5.6) (length h l j))
    fin_cases i
    · exact neg_lt_neg (k true 5)
    · exact neg_lt_neg (k true 4)
    · exact neg_lt_neg (k true 3)
    · exact neg_lt_neg (k true 2)
    · exact neg_lt_neg (k true 1)
    · exact k false 0
    · exact k false 1
    · exact k false 2
    · exact k false 3
    · exact k false 4
    · exact k false 5

theorem fixed_actual (q : Six) (h : fixedZone q) (i : Fin 11) :
        ((fixedBoard q).tile i).c < ((fixedBoard q).tile i).e :=
    actual q (fun _ => 39.125) (Eleven.atPhase (midpoint q.toFirst)) false (fixed_near q h) i

theorem moving_actual (q : Six) (h : finalZone q) (i : Fin 11) :
        ((movingBoard q).tile i).c < ((movingBoard q).tile i).e :=
    actual q q.h (finalFrame (midpoint q.toFirst)) true (moving_near q h) i

theorem adjacent (F : Frame 5) (j : Fin 10) :
        (F.long j.castSucc).b = (F.long j.succ).a := by
    fin_cases j <;> rfl

theorem fixed_adjacent (q : Six) (_ : fixedZone q) (j : Fin 10) :
        ((fixedBoard q).tile j.castSucc).P.b = ((fixedBoard q).tile j.succ).P.a :=
    adjacent (Eleven.atPhase (midpoint q.toFirst)) j

theorem moving_adjacent (q : Six) (_ : finalZone q) (j : Fin 10) :
        ((movingBoard q).tile j.castSucc).P.b = ((movingBoard q).tile j.succ).P.a :=
    adjacent (finalFrame (midpoint q.toFirst)) j

theorem fixed_match (q : Six) (_ : fixedZone q) (j : Fin 10) :
        ((fixedBoard q).tile j.castSucc).e = ((fixedBoard q).tile j.succ).c := rfl

theorem moving_match (q : Six) (_ : finalZone q) (j : Fin 10) :
        ((movingBoard q).tile j.castSucc).e = ((movingBoard q).tile j.succ).c := rfl

theorem left (q : Six) (_ : finalZone q) :
        ((movingBoard q).tile 0).P.a = -Endpoint.final.x :=
    congrArg Neg.neg (last_edge (midpoint q.toFirst) true).2

theorem right (q : Six) (_ : finalZone q) :
        ((movingBoard q).tile (Fin.last 10)).P.b = Endpoint.final.x :=
    (last_edge (midpoint q.toFirst) false).2

theorem actual_left (q : Six) (_ : finalZone q) :
        ((movingBoard q).tile 0).c = -q.h true := rfl

theorem actual_right (q : Six) (_ : finalZone q) :
        ((movingBoard q).tile (Fin.last 10)).e = q.h false := rfl

end
end Witsenhausen.Anchor.Discharge.Calibration
