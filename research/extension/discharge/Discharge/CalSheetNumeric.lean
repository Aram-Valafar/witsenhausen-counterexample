import Discharge.CalLinksFinal
import Discharge.CalSheetResidual
import Discharge.EarlyBoard
import Discharge.Fix
import Discharge.LocationSheets
import AnchorHalfCost
import AnchorBinaryContract
import AnchorJumpBudget

/-! Coordinates for the three calibration sheets. Both central cuts are measured
in the same physical half-width. Every other coordinate is a signed change of
probability. The scales use the exact endpoint extrema of the Gaussian density. -/

open Set

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric

open Cal Reference Calibration

noncomputable section

variable {m : ℕ}

/-- Cut indices increase away from the central interval on either side. -/
def place (l : Bool) (i : Fin (m+1)) : Fin ((m+1)+(m+1)) :=
    if l then i.rev.castAdd (m+1) else i.natAdd (m+1)

def col (l : Bool) (i : Fin m) : Fin (m+m+1) :=
    (if l then i.castAdd m else i.natAdd m).succ

def gap (F : Frame (m+1)) (l : Bool) (i : Fin (m+1)) :=
    ∑ j, (F.coeff l i.succ j * (-1 : ℝ)^j.val - F.coeff l i.castSucc j)

structure Grid (m : ℕ) where
    b : Bool → Vec (m+1)
    e : Bool → Vec (m+1)
    j : Bool → Vec (m+1)

def grid (F : Frame (m+1)) (u : Bool → Vec (m+1)) : Grid m :=
    ⟨fun l i => F.edge l i.castSucc, u, gap F⟩

def secant (b e : ℝ) := sourcePDF (density_secant b e).choose

theorem secant_mem (b e : ℝ) :
        ∃ y ∈ uIcc b e, secant b e = sourcePDF y ∧ dq b e = secant b e * (e-b) :=
    ⟨_, (density_secant b e).choose_spec.1, rfl, (density_secant b e).choose_spec.2⟩

def central (b e j : ℝ) := j * sourcePDF (max b e) / 25

def remote (b e j : ℝ) := j / 25 / sourcePDF (min b e)

namespace Grid

variable (g : Grid m) (P : Board ((m+1)+(m+1)))

def Matches : Prop :=
    ∀ l i, let k := place l i
        (P.tile k.castSucc).P.b = outward (g.b l i) l ∧
        (P.tile k.castSucc).e = outward (g.e l i) l ∧
        P.jump k = g.j l i

def delta (l : Bool) (i : Fin (m+1)) := g.e l i - g.b l i

def width (l : Bool) (i : Fin (m+1)) := dq (g.b l i) (g.e l i)

def middle (l : Bool) := central (g.b l 0) (g.e l 0) (g.j l 0)

def rate (l : Bool) (i : Fin m) := remote (g.b l i.succ) (g.e l i.succ) (g.j l i.succ)

def axis (l : Bool) : Fin (m+1) → Axis (m+m+1) :=
    Fin.cases ⟨0, outward (secant (g.b l 0) (g.e l 0)) l, g.middle l, true,
        sourcePDF (max (g.b l 0) (g.e l 0))⟩ fun i =>
        ⟨col l i, 1, g.rate l i, false, sourcePDF (min (g.b l i.succ) (g.e l i.succ))⟩

def coordinates : P.Coordinates (m+m+1) :=
    ⟨Fin.append (fun i => g.axis true i.rev) (g.axis false),
        Fin.cases (g.delta false 0) (Fin.append (fun i => -g.width true i.succ)
            (fun i => g.width false i.succ))⟩

theorem axis_eq (l : Bool) (i : Fin (m+1)) :
        (g.coordinates P).axis (place l i) = g.axis l i := by
    cases l <;> simp only [coordinates,place,Bool.false_eq_true,if_false,
        if_true,Fin.append_left,Fin.append_right,Fin.rev_rev]

theorem x_eq (l : Bool) (i : Fin m) :
        (g.coordinates P).x (col l i) = outward (g.width l i.succ) l := by
    cases l <;> simp only [coordinates,col,outward,Bool.false_eq_true,if_false,
        if_true,Fin.cases_succ,Fin.append_left,Fin.append_right]

structure Bounds (w : CutWeights m) : Prop where
    pos : ∀ l i, 0 ≤ min (g.b l i) (g.e l i)
    jump : ∀ l i, 1 ≤ g.j l i
    common : g.delta true 0 = g.delta false 0
    center : w.rate 0 ≤ g.middle true + g.middle false
    outer : ∀ l i, w.rate i.succ * g.delta l i.succ ^ 2 ≤
        g.rate l i * g.width l i.succ ^ 2

variable {g P} {w : CutWeights m}

theorem all_places {p : Fin ((m+1)+(m+1)) → Prop}
        (h : ∀ l i, p (place l i)) (k) : p k := by
    refine Fin.addCases (fun i => ?_) (h false) k
    simpa only [place,if_true,Fin.rev_rev] using h true i.rev

theorem outward_mem {b e y : ℝ} {l : Bool}
        (h : y ∈ uIcc (outward b l) (outward e l)) :
        outward y l ∈ uIcc b e := by
    cases l
    · exact h
    simp only [outward,if_true,mem_uIcc] at *
    rcases h with h|h
    · exact .inr ⟨by linarith [h.2],by linarith [h.1]⟩
    exact .inl ⟨by linarith [h.2],by linarith [h.1]⟩

theorem valid (h : g.Matches P) (v : g.Bounds w) : (g.coordinates P).Valid := by
    apply all_places
    intro l i
    obtain ⟨b,e,j⟩ := h l i
    rw [axis_eq,b,e,j]
    have loc : dq (outward (g.b l i) l) (outward (g.e l i) l) =
            outward (g.width l i) l := by
        cases l
        · rfl
        exact dq_flip _ _
    have pdf (y : ℝ) : sourcePDF y = sourcePDF (outward y l) := by
        cases l
        · rfl
        exact (pdf_flip _).symm
    have pos := v.pos l i
    have jump := zero_le_one.trans (v.jump l i)
    revert loc pos jump
    refine Fin.cases ?_ (fun k => ?_) i
    · intro loc pos jump
      rw [axis,Fin.cases_zero]
      refine ⟨?_,jump,sourcePDF_pos _,fun _ => ⟨?_,?_,le_rfl⟩,by simp⟩
      · rw [loc]
        obtain ⟨_,_,_,d⟩ := secant_mem (g.b l 0) (g.e l 0)
        change outward (g.width l 0) l = outward _ l * g.delta false 0
        unfold width
        rw [d]
        cases l
        · rfl
        rw [← v.common]
        exact (neg_mul _ _).symm
      · change _ = g.delta false 0 ^ 2
        cases l
        · rfl
        rw [← v.common]
        simp only [outward,if_true,neg_sub_neg,delta]
        ring
      intro y hy
      rw [pdf y]
      have u := outward_mem hy
      exact sourcePDF_mono (pos.trans u.1) u.2
    intro loc pos jump
    rw [axis,Fin.cases_succ]
    refine ⟨?_,jump,sourcePDF_pos _,by simp,fun _ => ⟨rfl,?_,?_⟩⟩
    · rw [loc]
      change _ = 1 * (g.coordinates P).x (col l k)
      rw [one_mul,x_eq]
    · intro y hy
      rw [pdf y]
      exact sourcePDF_mono pos (outward_mem hy).1
    exact (div_mul_cancel₀ _ (sourcePDF_pos _).ne').le

theorem sum_places (f : Fin ((m+1)+(m+1)) → ℝ) :
        ∑ k, f k = (∑ i, f (place true i)) + ∑ i, f (place false i) := by
    rw [Fin.sum_univ_add]
    exact congrArg (· + _) (Equiv.sum_comp Fin.revPerm (fun i => f (i.castAdd (m+1)))).symm

theorem energy_eq (g : Grid m) (P : Board ((m+1)+(m+1))) :
        energy (g.coordinates P).Q (g.coordinates P).x =
            (g.middle true + g.middle false) * g.delta false 0 ^ 2 +
            (∑ i, g.rate true i * g.width true i.succ ^ 2) +
            (∑ i, g.rate false i * g.width false i.succ ^ 2) := by
    rw [Board.Coordinates.Q,← regroup_sq,sum_places]
    have side (l : Bool) : (∑ i, ((g.coordinates P).axis (place l i)).scale *
            ((g.coordinates P).x ((g.coordinates P).axis (place l i)).index)^2) =
            g.middle l * g.delta false 0 ^ 2 + ∑ i, g.rate l i * g.width l i.succ ^ 2 := by
        rw [Fin.sum_univ_succ]
        simp only [axis_eq,axis,Fin.cases_zero,Fin.cases_succ,x_eq]
        cases l <;> simp [outward,coordinates]
    rw [side,side]
    ring

theorem stiff (v : g.Bounds w) (P : Board ((m+1)+(m+1))) (hm : 0 < m) :
        w.Stiff g.delta (energy (g.coordinates P).Q (g.coordinates P).x) := by
    have side (l : Bool) : (∑ i : Fin m, w.rate i.succ * g.delta l i.succ ^ 2) ≤
            ∑ i, g.rate l i * g.width l i.succ ^ 2 :=
        Finset.sum_le_sum fun i _ => v.outer l i
    have last (l : Bool) : w.rate (Fin.last m) * g.delta l (Fin.last m) ^ 2 ≤
            ∑ i, g.rate l i * g.width l i.succ ^ 2 := by
        let k : Fin m := ⟨m-1, by omega⟩
        rw [show Fin.last m = k.succ by ext; simp [k]; omega]
        refine (v.outer l k).trans (Finset.single_le_sum
            (f := fun i => g.rate l i * g.width l i.succ ^ 2) (fun i _ => ?_) (Finset.mem_univ k))
        have p := zero_le_one.trans (v.jump l i.succ)
        exact mul_nonneg (div_nonneg (div_nonneg p (by norm_num)) (sourcePDF_pos _).le)
            (sq_nonneg _)
    constructor
    intro l
    rw [energy_eq,energy,Fin.sum_univ_succ]
    have hc := mul_le_mul_of_nonneg_right v.center (sq_nonneg (g.delta false 0))
    cases l
    · rw [Bool.not_false]
      linarith only [hc,side false,last true]
    rw [v.common,Bool.not_true]
    linarith only [hc,side true,last false]

end Grid

theorem exp_twice (x : ℝ) : Real.exp (2*x) = Real.exp x * Real.exp x := by
    rw [two_mul,Real.exp_add]

theorem pdf_lower : 0.079788456 ≤ sourcePDF 0 := by
    rw [sourcePDF,source_pdf,mul_zero]
    linarith only [phi_zero_gt]

/-- A single exponential comparison suffices for a noncentral column.
The exponent uses the width of the cut displacement, not the full range
of the phase. -/
theorem outer_bound {b e j J R D w : ℝ} (p : 0 ≤ min b e)
        (u : max b e ≤ R) (d : |e-b| ≤ D) (hj : J ≤ j) (hJ : 0 < J)
        (h : w * 25 / (J * 0.079788456) ≤ Real.exp (-((R^2 + 2*R*D)/50))) :
        w * (e-b)^2 ≤ remote b e j * dq b e ^ 2 := by
    obtain ⟨z,hz,eqn⟩ := density_secant b e
    have a : 0 ≤ z := p.trans hz.1
    have t := hz.2.trans u
    have diff : z - min b e ≤ D := by
        exact le_trans (sub_le_sub_right hz.2 _) ((max_sub_min_eq_abs _ _).le.trans d)
    have sq : 2*z^2 - (min b e)^2 ≤ R^2 + 2*R*D := by
        have r := mul_le_mul diff (show z+min b e ≤ 2*R by linarith [hz.1])
            (add_nonneg a p) ((sub_nonneg.mpr hz.1).trans diff)
        linarith only [r,pow_le_pow_left₀ a t 2]
    have exp := h.trans (Real.exp_le_exp.mpr
        (show -((R^2 + 2*R*D)/50) ≤ 2*(-(z^2/50)) - -((min b e)^2/50) by
            linarith only [sq]))
    rw [div_le_iff₀ (by positivity)] at exp
    rw [mul_comm (Real.exp _)] at exp
    have q := exp.trans (mul_le_mul_of_nonneg_right
        (mul_le_mul hj pdf_lower (by norm_num) (hJ.trans_le hj).le) (Real.exp_pos _).le)
    rw [Real.exp_sub,exp_twice,← mul_div_assoc,
        le_div_iff₀ (Real.exp_pos _)] at q
    rw [eqn,mul_pow,← mul_assoc]
    apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
    rw [remote,div_mul_eq_mul_div,le_div_iff₀ (sourcePDF_pos _),
        sourcePDF_exp (min b e),sourcePDF_exp z]
    linarith only [mul_le_mul_of_nonneg_left q (sourcePDF_pos 0).le]

/-- Retain the same phase in the two central density bounds. -/
theorem center_term {b e j r P t z J : ℝ}
        (hp : 0 ≤ min b e) (hu : max b e ≤ r+z)
        (hj : J + 0.01365*z ≤ j) (hz : |z| ≤ t)
        (hJ : 6 ≤ J) (hr : r ∈ Icc (3.29:ℝ) 4) (ht : t ≤ 0.19)
        (hP : 0 < P) (hd : P/0.079788456 ≤ Real.exp (-((r^2+t^2)/50))) :
        (J + 0.01365*z) * (P * ((1-r*z/50)^2 + (t^2-z^2)/100)) / 25 ≤ central b e j := by
    have p : 0 ≤ max b e := hp.trans min_le_max
    have u := abs_le.mp (hz.trans ht)
    have h1 : 0.5 ≤ 1-r*z/50 := by
        linarith only [mul_le_mul_of_nonneg_left u.2 (by linarith [hr.1] : 0 ≤ r),hr.2]
    have h2 : 0 ≤ J + 0.01365*z := by linarith only [u.1,hJ]
    have sqz := pow_le_pow_left₀ (abs_nonneg z) hz 2
    rw [sq_abs] at sqz
    have arg : -((r^2+t^2)/50) + 2*(-(r*z/50) + (t^2-z^2)/100) ≤ -((max b e)^2/50) := by
        linarith only [sqz,pow_le_pow_left₀ p hu 2]
    rw [div_le_iff₀ (by norm_num)] at hd
    have ht' := hd.trans (mul_le_mul_of_nonneg_left pdf_lower (Real.exp_pos _).le)
    have hn : 0 ≤ (1-r*z/50)^2 + (t^2-z^2)/100 :=
        add_nonneg (sq_nonneg _) (by linarith only [sqz])
    have hy : (1-r*z/50)^2 + (t^2-z^2)/100 ≤
            Real.exp (2*(-(r*z/50) + (t^2-z^2)/100)) := by
        rw [exp_twice,← pow_two]
        have h := Real.add_one_le_exp (-(r*z/50) + (t^2-z^2)/100)
        apply le_trans _ (pow_le_pow_left₀ (by linarith only [h1,sqz]) h 2)
        linarith only [mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr sqz),
            sq_nonneg (t^2-z^2)]
    have hpdf : P * ((1-r*z/50)^2 + (t^2-z^2)/100) ≤ sourcePDF (max b e) := by
        apply (mul_le_mul ht' hy hn (hP.le.trans ht')).trans
        rw [mul_comm _ (sourcePDF 0),mul_assoc,← Real.exp_add,sourcePDF_exp (max b e)]
        exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr arg) (sourcePDF_pos 0).le
    exact div_le_div_of_nonneg_right (mul_le_mul hj hpdf (by positivity) (h2.trans hj))
        (by norm_num)

theorem center_bound {b e j : Bool → ℝ} {r P t z J w : ℝ}
        (hp : ∀ l, 0 ≤ min (b l) (e l)) (hu : ∀ l, max (b l) (e l) ≤ r + outward z l)
        (hj : ∀ l, J + 0.01365 * outward z l ≤ j l) (hz : |z| ≤ t)
        (hJ : 6 ≤ J) (hr : r ∈ Icc (3.29:ℝ) 4) (ht : t ≤ 0.19)
        (hP : 0 < P) (hd : P/0.079788456 ≤ Real.exp (-((r^2+t^2)/50)))
        (hw : w ≤ (2*J + 0.046*t^2)*P/25) :
        w ≤ central (b true) (e true) (j true) + central (b false) (e false) (j false) := by
    have h (l : Bool) := center_term (hp l) (hu l) (hj l)
        ((abs_outward z l).le.trans hz) hJ hr ht hP hd
    have c : 0.046 ≤ J*r^2/1250 - 0.001092*r := by
        linarith only [mul_le_mul hJ (pow_le_pow_left₀ (by norm_num) hr.1 2)
            (by norm_num) (by linarith : 0 ≤ J),hr.2]
    have sqz := pow_le_pow_left₀ (abs_nonneg z) hz 2
    rw [sq_abs] at sqz
    refine hw.trans (le_trans ?_ (add_le_add (h true) (h false)))
    simp only [outward,if_true,Bool.false_eq_true,if_false]
    linarith only [mul_nonneg (mul_nonneg hP.le (sub_nonneg.mpr c)) (sq_nonneg z),
        mul_nonneg (mul_nonneg hP.le (sub_nonneg.mpr sqz)) (sub_nonneg.mpr hJ),
        mul_nonneg hP.le (sub_nonneg.mpr sqz)]

/-! Integer tests on the common phase. Subtract the affine part before
bounding the higher modes. This retains correlation between adjacent
curves and between the two successive frames used in a zone guard. -/

variable {k : ℕ}

def eval (c : Fin (k+2) → ℤ) (z : ℝ) :=
    (∑ i, (c i : ℝ) * mode z i) / 10^15

def diff (u v : Fin 16 → Fin (k+2) → ℤ) (i : Fin (k+2)) :=
    ∑ j, (v j i * (-1 : ℤ)^j.val - u j i)

theorem eval_diff (u v : Fin 16 → Fin (k+2) → ℤ) (z : ℝ) :
        eval (diff u v) z = ∑ j, (eval (v j) z * (-1 : ℝ)^j.val - eval (u j) z) := by
    simp only [eval,diff,Int.cast_sum,Int.cast_sub,Int.cast_mul,Int.cast_pow,
        Int.cast_neg,Int.cast_one,Finset.sum_mul,Finset.sum_div,← Finset.sum_sub_distrib]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    apply Finset.sum_congr rfl
    intro i _
    ring

structure Line where
    offset : ℤ
    slope : ℤ
    error : ℤ
    lower : ℤ
    tilt : ℤ

def Line.holds (a : Line) (x y t : ℝ) : Prop :=
    |x - (a.offset / (10:ℝ)^9 + a.slope / (10:ℝ)^6*t)| ≤ a.error / (10:ℝ)^9 ∧
    a.lower / (10:ℝ)^6 + a.tilt / (10:ℝ)^6*t ≤ y

abbrev Line.test (a : Line) (r : ℤ) (c d : Fin (k+2) → ℤ) : Prop :=
    |c 0 - a.offset * 10^6| + |c 1 - a.slope * r * 1000| + remSum c ≤ a.error * 10^6 ∧
    a.lower * 10^9 + |d 1 - a.tilt * r * 1000| + remSum d ≤ d 0

theorem affine (c : Fin (k+2) → ℤ) (s r : ℤ) {t z : ℝ}
        (ht : t = r / (10:ℝ)^6 * z) (hz : |z| ≤ 1) :
        |eval c z * 10^15 - ((c 0 : ℝ) + s / (10:ℝ)^6*t * 10^15)| ≤
            (|(c 1 : ℝ) - s * r * 1000| + remSum c) := by
    have h : |∑ i : Fin k, (c i.succ.succ : ℝ) * mode z i.succ.succ| ≤
            (remSum c : ℝ) := by
        rw [remSum,Int.cast_sum]
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
        rw [Int.cast_abs,abs_mul]
        exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hz _)
    rw [eval,div_mul_cancel₀ _ (by norm_num),Fin.sum_univ_succ,Fin.sum_univ_succ,
        Fin.val_zero,show mode z 0 = 1 from rfl,mul_one,
        show (0 : Fin (k+1)).succ = 1 from rfl,show (1 : Fin (k+2)).val = 1 from rfl,
        show mode z 1 = z from rfl,ht]
    have l := mul_le_of_le_one_right (abs_nonneg ((c 1:ℝ) - s*r*1000)) hz
    rw [← abs_mul] at l
    rw [abs_le]
    constructor <;> linarith only [(abs_le.mp h).1,(abs_le.mp h).2,
        (abs_le.mp l).1,(abs_le.mp l).2]

theorem Line.sound {a : Line} {r : ℤ} {c d : Fin (k+2) → ℤ} {t z : ℝ}
        (h : a.test r c d) (ht : t = r / (10:ℝ)^6 * z) (hz : |z| ≤ 1) :
        a.holds (eval c z) (eval d z) t := by
    have x : |(c 0:ℝ) - a.offset * (10:ℝ)^6| + |(c 1:ℝ) - a.slope * r * 1000| +
            remSum c ≤ a.error * (10:ℝ)^6 := by exact_mod_cast h.1
    have y : a.lower * (10:ℝ)^9 + |(d 1:ℝ) - a.tilt * r * 1000| + remSum d ≤
            (d 0:ℝ) := by exact_mod_cast h.2
    obtain ⟨p,q⟩ := abs_le.mp (affine c a.slope r ht hz)
    constructor
    · rw [abs_le]
      constructor <;> linarith only [x,p,q,le_abs_self ((c 0:ℝ) - a.offset * (10:ℝ)^6),
          neg_le_abs ((c 0:ℝ) - a.offset * (10:ℝ)^6)]
    linarith only [y,(abs_le.mp (affine d a.tilt r ht hz)).1]

def shortLine : Fin 4 → Line :=
    ![⟨3294640617,1000000,15995,6334650,13650⟩,
      ⟨9963610000,1024000,150000,6500000,0⟩,
      ⟨16872317000,1072000,250000,6820000,0⟩,
      ⟨24168841000,1140000,400000,7270000,0⟩]

def longLine : Fin 5 → Line :=
    ![⟨3294624635,1000000,12,6334655,13650⟩,
      ⟨9963610000,1024000,2000,6509000,0⟩,
      ⟨16872317000,1072000,3000,6837000,0⟩,
      ⟨24168841000,1140000,6000,7287000,0⟩,
      ⟨31972095000,1225000,4000,7832000,0⟩]

def shortData (i : Fin 5) (j : Fin 16) (k : Fin 10) := 10 * Nine.curves i j k

theorem short_test : ∀ i : Fin 4, (shortLine i).test 187500 (nineCoeffs i)
        (diff (shortData i.castSucc) (shortData i.succ)) := by
    decide +kernel

theorem long_test : ∀ b (i : Fin 5), (longLine i).test 5000 (knots b i.castSucc)
        (diff (data b i.castSucc) (data b i.succ)) := by
    decide +kernel

theorem short_line {t : ℝ} (h : |t| < 3/16) (l : Bool) (i : Fin 4) :
        (shortLine i).holds ((Nine.atPhase t).edge l i.castSucc)
            (gap (Nine.atPhase t) l i) (outward t l) := by
    let z := 16*outward t l/3
    have hz : |z| ≤ 1 := by
        rw [show z = 16*outward t l/3 from rfl,abs_div,abs_mul,Cal.abs_outward]
        norm_num
        linarith
    have a := Line.sound (short_test i)
        (show outward t l = (187500:ℤ)/(10:ℝ)^6*z by unfold z; push_cast; ring) hz
    have e (c : Fin 10 → ℤ) : eval (fun k => 10*c k) z = Nine.eval c z := by
        simp only [eval,Nine.eval,Int.cast_mul,Int.cast_ofNat,mul_assoc,← Finset.mul_sum]
        ring
    rw [eval_diff] at a
    have ee : eval (nineCoeffs i) z = Nine.eval (Nine.edges i.castSucc) z := e _
    have ec (s j) : eval (shortData s j) z = Nine.eval (Nine.curves s j) z := e _
    simp only [ee,ec] at a
    exact a

theorem long_line (b : Bool) {t : ℝ} (h : |t| ≤ 0.005) (l : Bool) (i : Fin 5) :
        (longLine i).holds ((frame b t).edge l i.castSucc)
            (gap (frame b t) l i) (outward t l) := by
    let z := 200*outward t l
    have hz : |z| ≤ 1 := by
        rw [show z = 200*outward t l from rfl,abs_mul,Cal.abs_outward]
        norm_num
        linarith
    have a := Line.sound (long_test b i)
        (show outward t l = (5000:ℤ)/(10:ℝ)^6*z by unfold z; push_cast; ring) hz
    have e (c : Fin 6 → ℤ) : eval c z = phasePoly c z := (phase_sum c z).symm
    rw [eval_diff] at a
    simp only [e] at a
    cases b <;> exact a

/-! Identification with the physical boards. The negative side of the
central row follows from the exact parity of its tensor. -/

def Symmetric (F : Frame (m+1)) : Prop :=
    ∀ j, -(F.coeff false 0 j * (-1 : ℝ)^j.val) = F.coeff true 0 j

theorem eval_sign {c : Fin (k+2) → ℤ} {j : Fin 16}
        (h : ∀ i, -(c i * (-1 : ℤ)^j.val) = c i * (-1 : ℤ)^i.val) (z : ℝ) :
        -(eval c z * (-1 : ℝ)^j.val) = eval c (-z) := by
    simp only [eval,mode_sign,div_mul_eq_mul_div,← neg_div,Finset.sum_mul,
        ← Finset.sum_neg_distrib]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    have e : -((c i : ℝ) * (-1 : ℝ)^j.val) = (c i : ℝ) * (-1 : ℝ)^i.val := by
        exact_mod_cast h i
    rw [mul_right_comm,← neg_mul,e,mul_assoc]

theorem nine_symm (t : ℝ) : Symmetric (Nine.atPhase t) := by
    have h : ∀ (j : Fin 16) (i : Fin 10),
            -(shortData 0 j i * (-1 : ℤ)^j.val) = shortData 0 j i * (-1 : ℤ)^i.val := by
        decide +kernel
    intro j
    have e (z) : eval (shortData 0 j) z = Nine.eval (Nine.curves 0 j) z := by
        simp only [eval,Nine.eval,shortData,Int.cast_mul,Int.cast_ofNat,mul_assoc,
            ← Finset.mul_sum]
        ring
    have a := eval_sign (h j) (16*t/3)
    rw [e,e,show -(16*t/3) = 16*(-t)/3 by ring] at a
    exact a

theorem eleven_symm (b : Bool) (t : ℝ) : Symmetric (frame b t) := by
    have h : ∀ (s : Bool) (j : Fin 16) (i : Fin 6),
            -(data s 0 j i * (-1 : ℤ)^j.val) = data s 0 j i * (-1 : ℤ)^i.val := by
        decide +kernel
    intro j
    have e (z) : eval (data b 0 j) z = phasePoly (data b 0 j) z := (phase_sum _ _).symm
    have a := eval_sign (h b j) (200*t)
    rw [e,e,← mul_neg (200:ℝ) t] at a
    cases b <;> exact a

theorem mode_at_one (n : ℕ) : mode 1 n = 1 := by
    induction n using Nat.twoStepInduction with
    | zero | one => rfl
    | more n h k => rw [mode,k,h]; norm_num

def trace (c : Curve) : ℝ :=
    if c.mirror then -(∑ j, c.coeff j) else ∑ j, c.coeff j * (-1 : ℝ)^j.val

def tip (c : Curve) : ℝ :=
    if c.mirror then -(∑ j, c.coeff j * (-1 : ℝ)^j.val) else ∑ j, c.coeff j

theorem curve_ends {c : Curve} (h : c.Test) : c.signal 0 = trace c ∧ c.signal 1 = tip c := by
    have a : c.up c.a = -1 := by simp [Curve.up]
    have d : c.up c.b = 1 := by
        rw [Curve.up,mul_div_assoc,div_self (sub_pos.mpr h.ordered).ne']
        norm_num
    rw [h.ends.1,h.ends.2]
    simp only [Curve.low,Curve.high,Curve.physical,a,d,neg_neg,mode_sign,mode_at_one,
        mul_one,trace,tip,and_self]

theorem grid_matches {P : Board ((m+1)+(m+1))} {F : Frame (m+1)}
        {u : Bool → Vec (m+1)} (s : Symmetric F) (n : ∀ i, (P.tile i).P.Test)
        (cuts : ∀ l i, let j := place l i
            (P.tile j.castSucc).P.b = outward (F.edge l i.castSucc) l ∧
            (P.tile j.castSucc).e = outward (u l i) l)
        (neg : ∀ i, (P.tile (place true i).castSucc).P = F.left i.succ ∧
            (P.tile (place true i).succ).P =
                if i = 0 then F.row false 0 else F.left i.castSucc)
        (pos : ∀ i, (P.tile (place false i).castSucc).P = F.row false i.castSucc ∧
            (P.tile (place false i).succ).P = F.row false i.succ) :
        (grid F u).Matches P := by
    intro l i
    refine ⟨(cuts l i).1,(cuts l i).2,?_⟩
    change P.jump (place l i) = gap F l i
    rw [Board.jump,(curve_ends (n _)).1,(curve_ends (n _)).2,gap,Finset.sum_sub_distrib]
    cases l
    · rw [(pos i).1,(pos i).2]
      rfl
    rw [(neg i).1,(neg i).2]
    have a : trace (if i = 0 then F.row false 0 else F.left i.castSucc) =
            -(∑ j, F.coeff true i.castSucc j) := by
        split
        · next e =>
            subst i
            change (∑ j, F.coeff false 0 j * (-1 : ℝ)^j.val) = -(∑ j, F.coeff true 0 j)
            unfold Symmetric at s
            simp_rw [← s,Finset.sum_neg_distrib,neg_neg]
        rfl
    rw [a]
    change -_ - -(∑ j, F.coeff true i.succ j * (-1 : ℝ)^j.val) = _
    ring

def earlyGrid (e : Extended) := grid (Nine.atPhase (midpoint e.toFirst)) (shortCuts e)

def wideGrid (b : Bool) (q : Six) :=
    grid (frame b (midpoint q.toFirst)) (fun l i => q.atCut l i.castSucc)

theorem early_matches (e : Extended) (h : ∀ l, RankBox e l) (v : Moving e) :
        (earlyGrid e).Matches (early e) := by
    apply grid_matches (nine_symm _) (EarlyBoard.early_nominal e h v)
    · intro l i
      cases l <;> fin_cases i <;> exact ⟨rfl,rfl⟩
    · intro i
      fin_cases i <;> exact ⟨rfl,rfl⟩
    intro i
    fin_cases i <;> exact ⟨rfl,rfl⟩

theorem wide_matches (b : Bool) (q : Six) (h : zone b q) :
        (wideGrid b q).Matches (plan b q) := by
    have n : ∀ i, ((plan b q).tile i).P.Test := by
        cases b
        · exact fixed_nominal q h
        exact moving_nominal q h
    apply grid_matches (eleven_symm b _) n
    · intro l i
      cases b <;> cases l <;> fin_cases i <;> exact ⟨rfl,rfl⟩
    · intro i
      cases b <;> fin_cases i <;> exact ⟨rfl,rfl⟩
    intro i
    cases b <;> fin_cases i <;> exact ⟨rfl,rfl⟩

/-! Nominal and actual endpoints are compared with the same affine
function of the outward phase. The central column also uses its sign. -/

structure Cap where
    top : ℝ
    width : ℝ
    jump : ℝ

def Cap.contains (c : Cap) (x y j : ℝ) : Prop :=
    0 ≤ min x y ∧ max x y ≤ c.top ∧ |y-x| ≤ c.width ∧ c.jump ≤ j

def shortCap (t : ℝ) : Fin 4 → Cap :=
    ![⟨3.29523+t,0.001,6.33465+0.01365*t⟩,⟨10.16,0.013,6.50⟩,
      ⟨17.08,0.036,6.82⟩,⟨24.46,0.27,7.27⟩]

def longCap (b : Bool) (t : ℝ) : Fin 5 → Cap :=
    if b then
        ![⟨3.294627+t,0.000001,6.334655+0.01365*t⟩,⟨9.964,0.00001,6.509⟩,
          ⟨16.873,0.00003,6.837⟩,⟨24.17,0.00034,7.287⟩,⟨32.011,0.037,7.832⟩]
    else
        ![⟨3.294672+t,0.0001,6.334655+0.01365*t⟩,⟨9.968,0.0003,6.509⟩,
          ⟨16.8775,0.00065,6.837⟩,⟨24.192,0.025,7.287⟩,⟨32.222,0.26,7.832⟩]

theorem mid_relation (e : Extended) (l : Bool) :
        e.t l = (e.t false + e.t true)/2 + outward (midpoint e.toFirst) l := by
    cases l <;> simp [outward,midpoint] <;> ring

set_option maxHeartbeats 1200000 in
theorem early_ranges {e : Extended} (h : ∀ l, RankBox e l) (v : Moving e)
        (l : Bool) (i : Fin 4) :
        let g := earlyGrid e
        (shortCap (outward (midpoint e.toFirst) l) i).contains (g.b l i) (g.e l i) (g.j l i) := by
    have t := mid_relation e l
    have z := abs_le.mp ((abs_outward _ l).le.trans v.shift.le)
    have c := (h l).center
    have f := (h l).first
    have s := (h l).second
    have r := (h l).third
    have w := (h l).w
    have u := (h l).u
    have a := (h l).v
    have n := short_line v.shift l i
    change (shortCap _ i).contains ((Nine.atPhase _).edge l i.castSucc)
        (shortCuts e l i) (gap (Nine.atPhase _) l i)
    fin_cases i <;>
        norm_num [Line.holds,shortLine,shortCap,Cap.contains,shortCuts,Matrix.cons_val,
            abs_le,le_min_iff,max_le_iff] at n ⊢ <;>
        refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,?_⟩ <;> linarith only [n,z,c.1,c.2,t,f.1,f.2,
            s.1,s.2,r.1,r.2,w.2,u.2,a.2]

set_option maxHeartbeats 1200000 in
theorem fixed_ranges {q : Six} (h : fixedZone q) (l : Bool) (i : Fin 5) :
        let g := wideGrid false q
        (longCap false (outward (midpoint q.toFirst) l) i).contains
            (g.b l i) (g.e l i) (g.j l i) := by
    have z := abs_le.mp ((abs_outward _ l).le.trans h.1.le)
    have n := long_line false (show |midpoint q.toFirst| ≤ 0.005 by linarith [h.1]) l i
    change (longCap false _ i).contains ((frame false _).edge l i.castSucc)
        (q.atCut l i.castSucc) (gap (frame false _) l i)
    revert n
    refine Fin.lastCases ?_ (fun k => ?_) i
    · intro n
      have a := h.2.2 l
      change (longCap false _ 4).contains _ (q.y l) _
      norm_num [Line.holds,longLine,longCap,Cap.contains,Matrix.cons_val,Matrix.cons_val_four,
          Fin.last,abs_le,le_min_iff,max_le_iff] at n ⊢
      exact ⟨⟨by linarith [a.1],by linarith [a.1]⟩,
          ⟨by linarith,by linarith [a.2]⟩,⟨by linarith [a.1],by linarith [a.2]⟩,by linarith⟩
    intro n
    have p := short_line (show |midpoint q.toFirst| < 3/16 by linarith [h.1]) l k
    have a := (h.2.1 l k).le
    rw [show q.atCut l k.castSucc.castSucc = shortCuts q.toExtended l k by
        fin_cases k <;> rfl]
    fin_cases k <;>
        norm_num [Line.holds,longLine,longCap,Cap.contains,shortLine,earlyDelta,earlyWeights,
            Matrix.cons_val,abs_le,le_min_iff,max_le_iff,Fin.castSucc,Fin.castAdd,Fin.castLE]
            at p n a ⊢ <;>
        refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,?_⟩ <;> linarith only [z,p,n,a]

set_option maxHeartbeats 1200000 in
theorem final_ranges {q : Six} (h : finalZone q) (l : Bool) (i : Fin 5) :
        let g := wideGrid true q
        (longCap true (outward (midpoint q.toFirst) l) i).contains
            (g.b l i) (g.e l i) (g.j l i) := by
    have z := abs_le.mp ((abs_outward _ l).le.trans h.1.le)
    have ht : |midpoint q.toFirst| ≤ 0.005 := by linarith [h.1]
    have n := long_line true ht l i
    have p := long_line false ht l i
    have a := (h.2.1 l i).le
    change |q.atCut l i.castSucc - (frame false (midpoint q.toFirst)).edge l i.castSucc| ≤
        fixedWeights.limit i at a
    change (longCap true _ i).contains ((frame true _).edge l i.castSucc)
        (q.atCut l i.castSucc) (gap (frame true _) l i)
    fin_cases i <;>
        norm_num [Line.holds,longLine,longCap,Cap.contains,fixedWeights,
            Matrix.cons_val,abs_le,le_min_iff,max_le_iff] at p n a ⊢ <;>
        refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,?_⟩ <;> linarith only [z,p,n,a]

theorem early_common (e : Extended) :
        (earlyGrid e).delta true 0 = (earlyGrid e).delta false 0 := by
    let t := midpoint e.toFirst
    have edge : Nine.edges 0 =
            ![329464061725980,18750000000000,1599368231,0,-1003,0,0,0,0,0] := rfl
    change e.t true - Nine.eval (Nine.edges 0) (16*(-t)/3) =
        e.t false - Nine.eval (Nine.edges 0) (16*t/3)
    rw [edge]
    simp only [Nine.eval,Fin.sum_univ_succ,Fin.sum_univ_zero,Matrix.cons_val_zero,
        Matrix.cons_val_succ,Int.cast_zero,zero_mul,add_zero,Fin.val_succ,Fin.val_zero]
    norm_num [mode]
    unfold t midpoint
    ring

theorem long_common (b : Bool) (q : Six) :
        (wideGrid b q).delta true 0 = (wideGrid b q).delta false 0 := by
    let t := midpoint q.toFirst
    have a : knots false 0 = ![3294624634891566,5000000000000,11373296,0,0,0] := rfl
    have c : knots true 0 = ![3294624634891580,5000000000000,11373297,0,0,0] := rfl
    have e (l : Bool) : (wideGrid b q).b l 0 = phasePoly (knots b 0) (200*outward t l) := by
        cases b <;> rfl
    rw [Grid.delta,Grid.delta,e,e]
    change q.t true - phasePoly (knots b 0) (200*(-t)) =
        q.t false - phasePoly (knots b 0) (200*t)
    cases b <;> norm_num [a,c,phasePoly,Matrix.cons_val,t,midpoint] <;> ring

def Cap.pays (c : Cap) (w : ℝ) : Prop :=
    1 ≤ c.jump ∧ w*25 / (c.jump*0.079788456) ≤
        Real.exp (-((c.top^2 + 2*c.top*c.width)/50))

set_option maxHeartbeats 1200000 in
theorem short_pays (t : ℝ) (i : Fin 3) :
        (shortCap t i.succ).pays (earlyWeights.rate i.succ) := by
    simp only [shortCap,earlyWeights,Matrix.cons_val_succ]
    fin_cases i <;> norm_num [Cap.pays,Matrix.cons_val] <;> exp_bound

def weights (b : Bool) := if b then finalWeights else fixedWeights

set_option maxHeartbeats 2400000 in
theorem long_pays (b : Bool) (t : ℝ) (i : Fin 4) :
        (longCap b t i.succ).pays ((weights b).rate i.succ) := by
    cases b <;>
        simp only [longCap,weights,fixedWeights,finalWeights,if_true,Bool.false_eq_true,
            if_false,Matrix.cons_val_succ] <;>
        fin_cases i <;> norm_num [Cap.pays,Matrix.cons_val] <;> exp_bound

theorem bounds {g : Grid m} {w : CutWeights m} {caps : Bool → Fin (m+1) → Cap}
        {z r t P J : ℝ}
        (a : ∀ l i, (caps l i).contains (g.b l i) (g.e l i) (g.j l i))
        (p : ∀ l (i : Fin m), (caps l i.succ).pays (w.rate i.succ))
        (h : ∀ l, (caps l 0).top = r + outward z l ∧
            (caps l 0).jump = J + 0.01365*outward z l)
        (e : g.delta true 0 = g.delta false 0)
        (hz : |z| ≤ t) (hJ : 6 ≤ J) (hr : r ∈ Icc (3.29:ℝ) 4) (ht : t ≤ 0.19)
        (hP : 0 < P) (hd : P/0.079788456 ≤ Real.exp (-((r^2+t^2)/50)))
        (hw : w.rate 0 ≤ (2*J + 0.046*t^2)*P/25) : g.Bounds w := by
    have j (l : Bool) : J + 0.01365*outward z l ≤ g.j l 0 :=
        (h l).2.ge.trans (a l 0).2.2.2
    refine ⟨fun l i => (a l i).1,?_,e,?_,?_⟩
    · intro l i
      refine Fin.cases ?_ (fun k => (p l k).1.trans (a l k.succ).2.2.2) i
      have v := abs_le.mp ((abs_outward z l).le.trans hz)
      linarith only [j l,v.1,hJ,ht]
    · exact center_bound (b := fun l => g.b l 0) (e := fun l => g.e l 0)
          (j := fun l => g.j l 0) (fun l => (a l 0).1)
          (fun l => (a l 0).2.1.trans_eq (h l).1) j hz hJ hr ht hP hd hw
    intro l i
    obtain ⟨s,u,d,k⟩ := a l i.succ
    exact outer_bound s u d k (zero_lt_one.trans_le (p l i).1) (p l i).2

theorem early_bounds {e : Extended} (h : ∀ l, RankBox e l) (v : Moving e) :
        (earlyGrid e).Bounds earlyWeights := by
    refine bounds (r := 3.29523) (J := 6.33465) (P := 0.064168)
        (caps := fun l => shortCap (outward (midpoint e.toFirst) l))
        (early_ranges h v) (fun _ => short_pays _) (fun _ => ⟨rfl,rfl⟩)
        (early_common e) v.shift.le ?_ ?_ ?_ ?_ ?_ ?_ <;>
        norm_num [earlyWeights]
    exp_bound

theorem fixed_bounds {q : Six} (h : fixedZone q) :
        (wideGrid false q).Bounds fixedWeights := by
    refine bounds (r := 3.294672) (J := 6.334655) (P := 0.06421782)
        (caps := fun l => longCap false (outward (midpoint q.toFirst) l))
        (fixed_ranges h) (fun _ => long_pays false _) (fun _ => ⟨rfl,rfl⟩)
        (long_common false q) h.1.le ?_ ?_ ?_ ?_ ?_ ?_ <;>
        norm_num [fixedWeights]
    exp_bound

theorem final_bounds {q : Six} (h : finalZone q) :
        (wideGrid true q).Bounds finalWeights := by
    refine bounds (r := 3.294627) (J := 6.334655) (P := 0.0642182)
        (caps := fun l => longCap true (outward (midpoint q.toFirst) l))
        (final_ranges h) (fun _ => long_pays true _) (fun _ => ⟨rfl,rfl⟩)
        (long_common true q) h.1.le ?_ ?_ ?_ ?_ ?_ ?_ <;>
        norm_num [finalWeights]
    exp_bound

/-! The shared tangent is charged once, after taking the signed sum.
The positive part minimizes the intercept at a given slope. -/

namespace Grid

variable (g : Grid m) (P : Board ((m+1)+(m+1)))

theorem grouped_zero (f : Vec ((m+1)+(m+1))) :
        byAxis (g.coordinates P).axis f 0 = f (place true 0) + f (place false 0) := by
    rw [byAxis,sum_places,Fin.sum_univ_succ,Fin.sum_univ_succ (fun i =>
        if ((g.coordinates P).axis (place false i)).index = 0 then f (place false i) else 0)]
    simp [axis_eq,axis,col]

theorem col_eq (l s : Bool) (i j : Fin m) :
        col l i = col s j ↔ l = s ∧ i = j := by
    cases l <;> cases s <;> simp [col,Fin.ext_iff] <;> omega

theorem grouped_col (f : Vec ((m+1)+(m+1))) (l : Bool) (k : Fin m) :
        byAxis (g.coordinates P).axis f (col l k) = f (place l k.succ) := by
    rw [byAxis,sum_places,Fin.sum_univ_succ,Fin.sum_univ_succ (fun i =>
        if ((g.coordinates P).axis (place false i)).index = col l k then
            f (place false i) else 0)]
    have h : (0 : Fin (m+m+1)) ≠ col l k := (Fin.succ_ne_zero _).symm
    simp only [axis_eq,axis,Fin.cases_zero,Fin.cases_succ,col_eq,h,if_false]
    cases l <;> simp

theorem all_cols {p : Fin (m+m+1) → Prop} (h : p 0)
        (v : ∀ l i, p (col l i)) (k) : p k :=
    Fin.cases h (fun j => Fin.addCases (v true) (v false) j) k

theorem density_upper {x : ℝ} (h : 0 ≤ x) : sourcePDF x ≤ 0.08 := by
    refine (sourcePDF_mono le_rfl h).trans ?_
    rw [sourcePDF,source_pdf,mul_zero]
    linarith only [phi_zero_lt]

variable {g P} {w : CutWeights m}

theorem reserve_bound (v : g.Bounds w) (p : 0.03 ≤ w.rate 0)
        (P : Board ((m+1)+(m+1))) (k) : 0.03 ≤ (g.coordinates P).Q k := by
    apply all_cols (p := fun k => 0.03 ≤ (g.coordinates P).Q k) _ _ k
    · rw [Board.Coordinates.Q,grouped_zero,axis_eq,axis_eq]
      exact p.trans v.center
    intro l i
    rw [Board.Coordinates.Q,grouped_col,axis_eq]
    change 0.03 ≤ g.rate l i
    rw [rate,remote,le_div_iff₀ (sourcePDF_pos _)]
    linarith only [v.jump l i.succ,density_upper (v.pos l i.succ)]

end Grid

variable {n d : ℕ}

def intercept {P : Board n} (C : P.Coordinates d) (E : ℝ) (i : Fin d) :=
    max 0 (|C.signed i| + C.fees E i - 1e-7*|C.x i|)

theorem tangent {P : Board n} {C : P.Coordinates d}
        (p : ∀ i, 0.03 ≤ C.Q i) (E : ℝ) :
        C.Tangent E (intercept C E) (fun _ => 1e-7) := by
    constructor
    · intro i
      linarith only [p i]
    intro i
    exact sub_le_iff_le_add.mp (le_max_right _ _)

open MeasureTheory

theorem drag_pair {P : Board n} {E : ℝ} (hE : 0 ≤ E) (p : ∀ i, (P.tile i).P.Test)
        (h : ∀ j : Fin n, (P.tile j.castSucc).P.b = (P.tile j.succ).P.a)
        (b : (P.tile (Fin.last n)).P.b - (P.tile 0).P.a ≤ 100) (j : Fin n) :
        P.drag E j.castSucc + P.drag E j.succ ≤ 10*E := by
    let w i := (P.tile i).P.b - (P.tile i).P.a
    have nonneg (i) : 0 ≤ w i := (sub_pos.mpr (p i).ordered).le
    have a : ∑ i, w i = (P.tile (Fin.last n)).P.b - (P.tile 0).P.a := by
        have k := adjacent_sum (n := n) (fun i => -(P.tile i).P.a) (fun i => (P.tile i).P.b)
        simp only [h,add_neg_cancel,Finset.sum_const_zero,add_zero,Finset.sum_neg_distrib] at k
        unfold w
        rw [Finset.sum_sub_distrib]
        linarith only [k]
    have d : (∑ i ∈ ({j.castSucc,j.succ} : Finset _), w i) ≤ ∑ i, w i :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun i _ _ => nonneg i
    rw [Finset.sum_pair (by simp [Fin.ext_iff])] at d
    change 0.1*E*w j.castSucc + 0.1*E*w j.succ ≤ 10*E
    linarith only [mul_le_mul_of_nonneg_left (d.trans (a.le.trans b)) hE]

theorem secant_shift {x y : ℝ} (lo : 0 ≤ min x y) (hi : max x y ≤ 4) :
        secant x y ≤ 0.08 ∧ |secant x y - sourcePDF x| ≤ 0.02*|y-x| := by
    obtain ⟨z,hz,e,_⟩ := secant_mem x y
    rw [e]
    refine ⟨Grid.density_upper (lo.trans hz.1),?_⟩
    by_cases he : z = x
    · rw [he,sub_self,abs_zero]
      positivity
    obtain ⟨u,hu,h⟩ := between sourcePDF_deriv he
    have v := uIcc_subset_uIcc_left hz hu
    have l := lo.trans v.1
    have r := v.2.trans hi
    rw [_root_.slope_def_field,eq_div_iff (sub_ne_zero.mpr he)] at h
    rw [← h,abs_mul,abs_mul,abs_div,abs_neg,abs_of_nonneg l,abs_of_pos (sourcePDF_pos _),
        abs_of_pos (by norm_num : (0:ℝ) < 25)]
    have w : |z-x| ≤ |y-x| := by
        rcases mem_uIcc.mp hz with h|h
        · rw [abs_of_nonneg (sub_nonneg.mpr h.1),abs_of_nonneg
              (sub_nonneg.mpr (h.1.trans h.2))]
          exact sub_le_sub_right h.2 x
        rw [abs_of_nonpos (sub_nonpos.mpr h.2),abs_of_nonpos
            (sub_nonpos.mpr (h.1.trans h.2))]
        linarith only [h.1]
    have p := mul_le_mul r (Grid.density_upper l) (sourcePDF_pos _).le (by norm_num)
    exact mul_le_mul (by linarith only [p]) w (abs_nonneg _) (by norm_num)

/-- The remaining estimates on nominal Gaussian integrals for the
price test. The central cancellation concerns the two signed, density-weighted
ties. The last bound is on each of those two ties separately. -/
structure Trial (P : Board ((m+1)+(m+1))) (E base : ℝ) : Prop where
    cost : base + 1e6*E^2 ≤ ∑ i, P.initial i
    outer : ∀ l (i : Fin m), |P.tie (place l i.succ)| ≤ E
    pair : |sourcePDF (P.tile (place false 0).castSucc).P.b * P.tie (place false 0) -
        sourcePDF (P.tile (place true 0).castSucc).P.b * P.tie (place true 0)| ≤ E
    central : ∀ l, |P.tie (place l 0)| ≤ 1e-6

theorem charge_bound {a q A Q E : ℝ} (h : 0 ≤ a) (k : a ≤ A*E) (t : Q ≤ q)
        (p : 1e-7 < 0.001*Q) (b : (A/2)^2 ≤ 70000*(0.001*Q-1e-7)) :
        (a/2)^2 / (0.001*q-1e-7) ≤ 70000*E^2 := by
    rw [div_le_iff₀ (by linarith)]
    linarith only [pow_le_pow_left₀ h k 2,mul_le_mul_of_nonneg_right b (sq_nonneg E),
        mul_le_mul_of_nonneg_right t (sq_nonneg E)]

namespace Grid

variable {P : Board ((m+1)+(m+1))} {w : CutWeights m} {g : Grid m} {E base : ℝ}

theorem price (h : g.Matches P) (v : g.Bounds w) (p : 0.03 ≤ w.rate 0)
        (u : ∀ l, max (g.b l 0) (g.e l 0) ≤ 4)
        (d : ∀ j : Fin ((m+1)+(m+1)), P.drag E j.castSucc + P.drag E j.succ ≤ 10*E)
        (hE : 0 ≤ E) (z : Trial P E base) (hm : m ≤ 4) :
        let C := g.coordinates P
        base ≤ (∑ i, P.principal E i) - C.priceOfLinear (intercept C E) (fun _ => 1e-7) := by
    let C := g.coordinates P
    have cost (i) : (intercept C E i/2)^2 / (0.001*C.Q i - 1e-7) ≤ 70000*E^2 := by
        refine all_cols (p := fun i => (intercept C E i/2)^2 / (0.001*C.Q i - 1e-7) ≤
            70000*E^2) ?_ ?_ i
        · refine charge_bound (A := 2.6) (le_max_left _ _) ?_ (reserve_bound v p P 0)
              (by norm_num) (by norm_num)
          apply max_le (by positivity)
          have s (l) := secant_shift (v.pos l 0) (u l)
          have err (l : Bool) : |(secant (g.b l 0) (g.e l 0) - sourcePDF (g.b l 0)) *
                  P.tie (place l 0)| ≤ 0.02*|g.delta l 0| * 1e-6 := by
              rw [abs_mul]
              exact mul_le_mul (s l).2 (z.central l) (abs_nonneg _) (by positivity)
          have f (l) : (P.drag E (place l 0).castSucc + P.drag E (place l 0).succ) *
                  |secant (g.b l 0) (g.e l 0)| ≤ 10*E*0.08 :=
              mul_le_mul (d _) ((abs_of_pos (show 0 < secant (g.b l 0) (g.e l 0) from
                  sourcePDF_pos _)).le.trans (s l).1) (abs_nonneg _) (by positivity)
          have pair := z.pair
          rw [(h false 0).1,(h true 0).1] at pair
          simp only [outward,if_true,Bool.false_eq_true,if_false,pdf_flip] at pair
          have a := err true
          rw [v.common] at a
          have b := err false
          have c : C.x 0 = g.delta false 0 := rfl
          rw [c,sub_le_iff_le_add,← le_sub_iff_add_le,abs_le]
          simp only [C,Board.Coordinates.signed,Board.Coordinates.fees,grouped_zero,
              axis_eq,axis,Fin.cases_zero,outward,if_true,Bool.false_eq_true,if_false,abs_neg]
          constructor <;> linarith only [hE,(abs_le.mp a).1,(abs_le.mp a).2,
              (abs_le.mp b).1,(abs_le.mp b).2,(abs_le.mp pair).1,(abs_le.mp pair).2,
              f true,f false,abs_nonneg (g.delta false 0)]
        intro l j
        have q : 0.5 ≤ C.Q (col l j) := by
            rw [show C = g.coordinates P from rfl,Board.Coordinates.Q,grouped_col,axis_eq]
            change 0.5 ≤ g.rate l j
            rw [rate,remote,le_div_iff₀ (sourcePDF_pos _)]
            linarith only [v.jump l j.succ,density_upper (v.pos l j.succ)]
        refine charge_bound (A := 11) (le_max_left _ _) ?_ q (by norm_num) (by norm_num)
        apply max_le (by positivity)
        simp only [C,Board.Coordinates.signed,Board.Coordinates.fees,grouped_col,axis_eq,
            axis,Fin.cases_succ,abs_one,mul_one,one_mul]
        linarith only [z.outer l j,d (place l j.succ),abs_nonneg (C.x (col l j))]
    have a := Finset.sum_le_sum (s := Finset.univ) fun i _ => cost i
    have b := Finset.sum_le_sum (s := Finset.univ) fun i _ =>
        mul_le_of_le_one_left (show 0 ≤ 10000*E^2 by positivity)
            (show (P.tile i).m ≤ 1 from measureReal_le_one)
    simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at a b
    have r : (m:ℝ) ≤ 4 := by exact_mod_cast hm
    push_cast at a b
    change base ≤ _ - C.priceOfLinear _ _
    simp only [Board.principal,Board.Coordinates.priceOfLinear,Finset.sum_sub_distrib]
    linarith only [z.cost,a,b,mul_le_mul_of_nonneg_right r (sq_nonneg E),sq_nonneg E]

end Grid

/-! Transport. Use the least uniform speed bounds along the straight
probability path. At a moving end, move the inner cut first, then charge
the exterior displacement in mixed physical and probability units. -/

open Shape

variable {a b c e x y t : ℝ}

theorem segment_mem (h : t ∈ Icc (0:ℝ) 1) (u : F x = line (F a) (F b) t) :
        x ∈ uIcc a b := by
    rw [mem_uIcc]
    unfold line at u
    have k := sub_nonneg.mpr h.2
    rcases le_total a b with r|r
    · have d := sub_nonneg.mpr (F_strict.monotone r)
      left
      constructor <;> apply F_strict.le_iff_le.mp <;>
          linarith only [u,mul_nonneg h.1 d,mul_nonneg k d]
    have d := sub_nonneg.mpr (F_strict.monotone r)
    right
    constructor <;> apply F_strict.le_iff_le.mp <;>
          linarith only [u,mul_nonneg h.1 d,mul_nonneg k d]

def speeds (i : Bool) (a b c e : ℝ) :=
    {s | ∃ t x y, Segment a b c e t x y ∧ x < y ∧
        s = mass c e * Real.sqrt (testVariance i x y) / mass x y}

theorem bounded_speeds (i : Bool) (a b c e : ℝ) : BddAbove (speeds i a b c e) := by
    obtain ⟨z,_,hmin⟩ := isCompact_uIcc.exists_isMinOn
        (show (uIcc (edge i a b) (edge i c e)).Nonempty from ⟨_,left_mem_uIcc⟩)
        sourcePDF_cont.continuousOn
    refine ⟨mass c e / sourcePDF z,?_⟩
    rintro _ ⟨t,x,y,⟨h,hx,hy⟩,lt,rfl⟩
    have q : sourcePDF z ≤ sourcePDF (edge i x y) := by
        apply hmin
        cases i
        · exact segment_mem h hy
        exact segment_mem h hx
    have u : 0 ≤ mass c e := measureReal_nonneg
    have p : 0 < mass x y := Witsenhausen.Anchor.source_Ioo lt
    let D := distTo i x y
    let M := mass x y / sourcePDF (edge i x y)
    have s : testVariance i x y ≤ D*(M-D) := by
        unfold testVariance
        dsimp only
        split
        · exact min_le_left _ _
        exact le_rfl
    have bnd : Real.sqrt (testVariance i x y) ≤ M := by
        apply (Real.sqrt_le_iff).mpr
        refine ⟨div_nonneg p.le (sourcePDF_pos _).le,s.trans ?_⟩
        linarith only [sq_nonneg (M-D),sq_nonneg D,sq_nonneg M]
    rw [div_le_div_iff₀ p (sourcePDF_pos _)]
    have r := (mul_le_mul bnd q (sourcePDF_pos _).le
        (div_nonneg p.le (sourcePDF_pos _).le)).trans_eq (div_mul_cancel₀ _ (sourcePDF_pos _).ne')
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left r u

def peak (i : Bool) (a b c e : ℝ) := sSup (speeds i a b c e)

theorem peak_bound {a b c e t x y : ℝ} (h : Segment a b c e t x y)
        (k : x < y) (i : Bool) :
        mass c e * Real.sqrt (testVariance i x y) ≤ peak i a b c e * mass x y :=
    (div_le_iff₀ (show 0 < mass x y from Witsenhausen.Anchor.source_Ioo k)).mp
        (le_csSup (bounded_speeds i a b c e) ⟨t,x,y,h,k,rfl⟩)

theorem peak_pos (p : a < b) (i : Bool) (c e : ℝ) : 0 ≤ peak i a b c e := by
    have h : Segment a b c e 0 a b := by simp [Segment,line]
    have k := peak_bound h p i
    exact nonneg_of_mul_nonneg_left (le_trans
        (mul_nonneg (show 0 ≤ mass c e from measureReal_nonneg) (Real.sqrt_nonneg _)) k)
        (show 0 < mass a b from Witsenhausen.Anchor.source_Ioo p)

def extraRate (i : Bool) (a b c e : ℝ) :=
    mass c e * 50 / (min (mass a b) (mass c e) * min (span i a b) (span i c e))

theorem extra_test {i : Bool} (p : a < b) (q : c < e)
        (h : if i then b = e else a = c)
        (s : 0 < span i a b) (u : 0 < span i c e) :
        ExtraTest i a b c e (extraRate i a b c e) := by
    have m : 0 < mass a b := Witsenhausen.Anchor.source_Ioo p
    have n : 0 < mass c e := Witsenhausen.Anchor.source_Ioo q
    have ms := lt_min m n
    have ss := lt_min s u
    have r : 0 ≤ extraRate i a b c e := by unfold extraRate; positivity
    refine ⟨h,r,?_⟩
    rintro t x y ⟨ht,hx,hy⟩ v
    have z : min (span i a b) (span i c e) ≤ span i x y := by
        have l := segment_mem ht hx
        have w := segment_mem ht hy
        cases i
        · change a = c at h
          subst c
          have d : x = a := by simpa using l
          change min (a+b) (a+e) ≤ x+y
          rcases mem_uIcc.mp w with w|w
          · exact min_le_of_left_le (by linarith only [d,w.1])
          exact min_le_of_right_le (by linarith only [d,w.1])
        change b = e at h
        subst e
        have d : y = b := by simpa using w
        change min (-(a+b)) (-(c+b)) ≤ -(x+y)
        rcases mem_uIcc.mp l with l|l
        · exact min_le_of_right_le (by linarith only [d,l.2])
        exact min_le_of_left_le (by linarith only [d,l.2])
    refine ⟨ss.trans_le z,?_⟩
    have cm : min (mass a b) (mass c e) ≤ mass x y := by
        have k : mass x y = (1-t)*mass a b + t*mass c e := by
            rw [Shape.mass_eq p.le,Shape.mass_eq q.le,Shape.mass_eq v.le,hx,hy,line,line]
            ring
        linarith only [k,mul_le_mul_of_nonneg_left (min_le_left (mass a b) (mass c e))
            (sub_nonneg.mpr ht.2),mul_le_mul_of_nonneg_left
            (min_le_right (mass a b) (mass c e)) ht.1]
    rw [mul_assoc]
    exact le_trans (div_mul_cancel₀ (mass c e * 50) (mul_pos ms ss).ne').symm.le
        (mul_le_mul_of_nonneg_left (mul_le_mul cm z ss.le (ms.le.trans cm)) r)

def allowanceAt (i : Bool) (a b c e : ℝ) :=
    Real.sqrt (mass c e * extraRate i a b c e * |Cal.portion i a b c e| *
        |distance i a b c e|)

def passage (I : Cal.Interval) (r s R : ℝ) (L U : Form d) :=
    let A := peak true I.P.a I.P.b r s
    let B := peak false I.P.a I.P.b r s
    let f := (L.mag.scale A).plus (U.mag.scale B)
    (f.scale (I.m / mass r s)).plus (Form.bias R)

theorem passage_bound {I : Cal.Interval} {r s R : ℝ} {L U : Form d} {v : Vec d}
        (p : I.P.a < I.P.b) (k : r < s)
        (l : L.atVec v = dq I.P.a r) (u : U.atVec v = dq I.P.b s)
        (h : (r = I.c ∧ s = I.e ∧ 0 ≤ R) ∨
            ∃ i, ExtraTest i r s I.c I.e (extraRate i r s I.c I.e) ∧
                R = allowanceAt i r s I.c I.e) :
        Transport I.P.a I.P.b I.c I.e ((passage I r s R L U).atVec (magnitude v)) := by
    refine ⟨r,s,_,_,R,k,fun _ _ _ a b => ⟨peak_bound a b true,peak_bound a b false⟩,?_,?_⟩
    · rcases h with h|⟨i,g,rfl⟩
      · exact .inl h
      exact .inr ⟨i,_,g,le_rfl⟩
    simp only [passage,Form.at_plus,Form.at_scale,Form.at_bias,← l,← u]
    apply add_le_add_right
    apply mul_le_mul_of_nonneg_left _ (div_nonneg
        (show 0 ≤ I.m from measureReal_nonneg) (Witsenhausen.Anchor.source_Ioo k).le)
    exact add_le_add (mul_le_mul_of_nonneg_left (L.at_mag v) (peak_pos p _ _ _))
        (mul_le_mul_of_nonneg_left (U.at_mag v) (peak_pos p _ _ _))

variable {P : Board n}

/-- At either exterior edge erase just that displacement from the inside
form. Its cost enters the constant term of the corresponding endpoint row. -/
def forms (C : P.Coordinates d) (moving : Bool) (i : Fin (n+1)) : Form d :=
    let I := P.tile i
    if moving ∧ i = 0 then
        passage I I.P.a I.e (allowanceAt true I.P.a I.e I.c I.e) (Form.bias 0) (C.right i)
    else if moving ∧ i = Fin.last n then
        passage I I.c I.P.b (allowanceAt false I.c I.P.b I.c I.e) (C.left i) (Form.bias 0)
    else
        passage I I.c I.e 0 (C.left i) (C.right i)

structure Geometry (P : Board n) (moving : Bool) : Prop where
    rates : ∀ j, 0 ≤ (P.rates j).K
    nominal : ∀ i, (P.tile i).P.Test
    actual : ∀ i, (P.tile i).c < (P.tile i).e
    adjacent : ∀ j : Fin n, (P.tile j.castSucc).P.b = (P.tile j.succ).P.a
    shared : ∀ j : Fin n, (P.tile j.castSucc).e = (P.tile j.succ).c
    span : (P.tile (Fin.last n)).P.b - (P.tile 0).P.a ≤ 100
    left : moving → (P.tile 0).P.a < (P.tile 0).e ∧ (P.tile 0).e ≤ 0
    right : moving → (P.tile (Fin.last n)).c < (P.tile (Fin.last n)).P.b ∧
        0 ≤ (P.tile (Fin.last n)).c
    fixedL : moving = false → (P.tile 0).P.a = (P.tile 0).c
    fixedR : moving = false → (P.tile (Fin.last n)).P.b = (P.tile (Fin.last n)).e

variable {C : P.Coordinates d} {moving : Bool}

theorem transport (h : Geometry P moving) (v : C.Valid) (i : Fin (n+1)) :
        let I := P.tile i
        Transport I.P.a I.P.b I.c I.e (C.W (forms C moving) i) := by
    have l (u : Fin (n+1)) : (C.left u).atVec C.x = dq (P.tile u).P.a (P.tile u).c := by
        refine Fin.cases (Form.at_bias _ _) (fun j => ?_) u
        rw [Board.Coordinates.left,Fin.cases_succ,Board.Coordinates.internal,Form.at_single,
            ← h.adjacent,← h.shared]
        exact (v j).location.symm
    have r (u : Fin (n+1)) : (C.right u).atVec C.x = dq (P.tile u).P.b (P.tile u).e :=
        v.right_eval u
    dsimp only [Board.Coordinates.W,forms]
    split
    · next a =>
        obtain ⟨b,rfl⟩ := a
        obtain ⟨k,z⟩ := h.left b
        refine passage_bound (h.nominal 0).ordered k ?_ (r _) (.inr ⟨true,?_,rfl⟩)
        · rw [Form.at_bias,dq,sub_self]
        exact extra_test k (h.actual 0) rfl (by
            simp only [Cal.span,if_true]
            linarith only [z,k]) (by
            simp only [Cal.span,if_true]
            linarith only [z,h.actual 0])
    split
    · next a =>
        obtain ⟨b,rfl⟩ := a
        obtain ⟨k,z⟩ := h.right b
        refine passage_bound (h.nominal _).ordered k (l _) ?_ (.inr ⟨false,?_,rfl⟩)
        · rw [Form.at_bias,dq,sub_self]
        exact extra_test k (h.actual _) rfl (by
            simp only [Cal.span,Bool.false_eq_true,if_false]
            linarith only [z,k]) (by
            simp only [Cal.span,Bool.false_eq_true,if_false]
            linarith only [z,h.actual (Fin.last n)])
    exact passage_bound (h.nominal _).ordered (h.actual i) (l _) (r _) (.inl ⟨rfl,rfl,le_rfl⟩)

/-! Uncharged rows have zero constant term. This also eliminates the
exterior inequality entirely for the fixed board. -/

open Board.Coordinates

theorem left_ext (h : Geometry P moving) (C : P.Coordinates d)
        (i : Fin (n+1)) (p : moving → i.val ≠ 0) : (C.left i).ext = 0 := by
    revert p
    refine Fin.cases ?_ (fun j _ => rfl) i
    intro v
    have a : moving = false := Bool.eq_false_iff.mpr fun m => v m rfl
    change P.changeL 0 = 0
    rw [Board.changeL,h.fixedL a,dq,sub_self]

theorem right_ext (h : Geometry P moving) (C : P.Coordinates d)
        (i : Fin (n+1)) (p : moving → i.val ≠ n) : (C.right i).ext = 0 := by
    revert p
    refine Fin.lastCases ?_ (fun j _ => ?_) i
    · intro v
      have a : moving = false := Bool.eq_false_iff.mpr fun m => v m rfl
      rw [Board.Coordinates.right,Fin.lastCases_last,Form.bias]
      change P.changeR (Fin.last n) = 0
      rw [Board.changeR,h.fixedR a,dq,sub_self]
    rw [Board.Coordinates.right,Fin.lastCases_castSucc]
    rfl

theorem ratio_ext (h : Geometry P moving) (C : P.Coordinates d) (j : Fin n)
        (p : moving → j.val ≠ 0 ∧ j.val+1 ≠ n) : (C.ratioRow j).ext = 0 := by
    have l := left_ext h C j.castSucc fun m => (p m).1
    have r := right_ext h C j.succ fun m => (p m).2
    have u := left_ext h C j.succ (by simp)
    have v := right_ext h C j.castSucc (by simp [j.isLt.ne])
    unfold ratioRow
    split <;> simp [Form.sub,fractional,Form.scale,l,r,u,v]

theorem fee_valid (h : Geometry P moving) (C : P.Coordinates d) (j : Fin n) :
        (C.debitRow moving j).Valid := by
    apply Form.valid
    · exact mul_nonneg (div_nonneg measureReal_nonneg
          (div_nonneg measureReal_nonneg measureReal_nonneg)) (h.rates j)
    intro e
    apply ratio_ext h
    intro m
    simp [feeFactor,m] at e
    exact e

theorem interior_ext (h : Geometry P moving) (C : P.Coordinates d)
        (i : Fin (n+1)) (q : Bool) (e : factor moving q i = none) :
        (C.left i).ext = 0 ∧ (C.right i).ext = 0 ∧
        (C.leftRow i).ext = 0 ∧ (C.rightRow i).ext = 0 ∧
        (forms C moving i).ext = 0 := by
    have k (m : moving) : i.val ≠ 0 ∧ i.val ≠ n ∧ i.val ≠ 1 ∧ i.val+1 ≠ n := by
        simp [factor,m,endBand,Fin.ext_iff,-Fin.val_eq_zero_iff] at e
        split_ifs at e
        tauto
    have l := left_ext h C i fun m => (k m).1
    have r := right_ext h C i fun m => (k m).2.1
    refine ⟨l,r,?_,?_,?_⟩
    · clear e l r
      revert k
      refine Fin.cases (fun _ => rfl) (fun j p => ?_) i
      have t := ratio_ext h C j fun m => by have := p m; simp at this; omega
      simp [leftRow,amountRow,Form.scale,t]
    · clear e l r
      revert k
      refine Fin.lastCases (fun _ => ?_) (fun j p => ?_) i
      · rw [rightRow,Fin.lastCases_last]
        rfl
      have t := ratio_ext h C j fun m => by have := p m; simp at this; omega
      simp [rightRow,amountRow,Form.scale,t]
    have a : ¬ (moving ∧ i = 0) := fun ⟨m,u⟩ => (k m).1 (congrArg Fin.val u)
    have b : ¬ (moving ∧ i = Fin.last n) := fun ⟨m,u⟩ => (k m).2.1 (congrArg Fin.val u)
    simp [forms,a,b,passage,Form.plus,Form.mag,Form.scale,Form.bias,l,r]

theorem center_ext (h : Geometry P moving) (C : P.Coordinates d) (X Y : Vec (n+1))
        (i : Fin (n+1)) (e : factor moving false i = none) : (C.meanRow X Y i).ext = 0 := by
    obtain ⟨l,r,a,b,_⟩ := interior_ext h C i false e
    simp [meanRow,Form.plus,Form.sub,Form.scale,l,r,a,b]

theorem shape_ext (h : Geometry P moving) (C : P.Coordinates d) (i : Fin (n+1))
        (e : factor moving true i = none) :
        (C.shapeRow (forms C moving i) i).ext = 0 := by
    obtain ⟨_,_,a,b,c⟩ := interior_ext h C i true e
    simp [shapeRow,Form.plus,Form.mag,Form.scale,a,b,c]

theorem fixed_extra (h : Geometry P false) (C : P.Coordinates d) (X Y : Vec (n+1)) :
        C.extra false (forms C false) X Y = 0 := by
    rw [extra,Fintype.sum_sum_type]
    have a (j : Fin n) := ratio_ext h C j (by simp)
    have b (i) := center_ext h C X Y i rfl
    have c (i) := shape_ext h C i rfl
    simp [allSigned,debitRow,centerRow,stdRow,Row.extra,Form.charge,feeFactor,factor,a,b,c]

structure Matrices (C : P.Coordinates d) (moving : Bool) (D : ℝ) : Prop where
    scaled : ∀ X Y, P.Secants X Y → ∃ v,
        Scaled (C.allSigned moving X Y) (C.stdRow moving (forms C moving)) C.Q v
    exterior : moving → ∀ X Y, P.Secants X Y → C.extra moving (forms C moving) X Y ≤ D

theorem comparison {D : ℝ} (h : Geometry P moving) (v : C.Valid)
        (f : moving = false → D = 0) (m : Matrices C moving D) :
        C.Comparison moving (forms C moving) D := by
    refine ⟨transport h v,?_⟩
    intro X Y p
    refine ⟨fee_valid h C,?_,?_,m.scaled X Y p,?_⟩
    · intro i
      exact Form.valid (div_nonneg zero_le_one
          (mul_nonneg (reserve_pos _ _).le measureReal_nonneg)) (center_ext h C X Y i)
    · intro i
      exact Form.valid (div_nonneg zero_le_one
          (mul_nonneg (by norm_num) measureReal_nonneg)) (shape_ext h C i)
    cases moving
    · rw [fixed_extra h,f rfl]
    exact m.exterior rfl X Y p

theorem common_rate (i : Fin 4) : 0 ≤ (RateBox.common i).K := by
    fin_cases i <;> norm_num [RateBox.common,Matrix.cons_val]

theorem long_rate (b : Bool) (i : Fin 5) : 0 ≤ (rates b i).K := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · cases b <;> simp only [rates,RateBox.moving,RateBox.fixed,Bool.false_eq_true,
          if_false,if_true,Fin.lastCases_last] <;> norm_num
    cases b <;> simpa [rates,RateBox.moving,RateBox.fixed] using common_rate j

theorem early_geometry {e : Extended} (h : ∀ l, RankBox e l) (v : Moving e) :
        Geometry (early e) true := by
    have a := EarlyBoard.early_ends_left e h v
    have b := EarlyBoard.early_ends_right e h v
    refine ⟨fun j => common_rate (![3,2,1,0,0,1,2,3] j),EarlyBoard.early_nominal e h v,
        EarlyBoard.early_actual e h v,EarlyBoard.early_adjacent e h v,
        EarlyBoard.early_match e h v,?_,?_,?_,by simp,by simp⟩
    · rw [a,b]
      norm_num [Endpoint.early]
    · intro _
      rw [a]
      change -(31.625:ℝ) < -e.w true ∧ -e.w true ≤ 0
      constructor <;> linarith [(h true).w.1,(h true).w.2]
    intro _
    rw [b]
    change e.w false < 31.625 ∧ 0 ≤ e.w false
    constructor <;> linarith [(h false).w.1,(h false).w.2]

theorem fixed_geometry {q : Six} (h : fixedZone q) : Geometry (fixedBoard q) false := by
    have a : ((fixedBoard q).tile 0).P.a = -39.125 :=
        congrArg Neg.neg (last_edge (midpoint q.toFirst) true).1
    have b : ((fixedBoard q).tile (Fin.last 10)).P.b = 39.125 :=
        (last_edge (midpoint q.toFirst) false).1
    refine ⟨fun j => long_rate false (![4,3,2,1,0,0,1,2,3,4] j),fixed_nominal q h,
        fixed_actual q h,fixed_adjacent q h,fixed_match q h,?_,by simp,by simp,fun _ => a,
        fun _ => b⟩
    rw [a,b]
    norm_num

theorem final_geometry {q : Six} (h : finalZone q) : Geometry (movingBoard q) true := by
    have a := Calibration.left q h
    have b := Calibration.right q h
    have k (l) : |q.y l - (320:ℝ)/10| ≤ 0.5 := (moving_near q h l).1 4
    refine ⟨fun j => long_rate true (![4,3,2,1,0,0,1,2,3,4] j),moving_nominal q h,
        moving_actual q h,moving_adjacent q h,moving_match q h,?_,?_,?_,by simp,by simp⟩
    · rw [a,b]
      norm_num [Endpoint.final]
    · intro _
      rw [a]
      change -(40.375:ℝ) < -q.y true ∧ -q.y true ≤ 0
      constructor <;> linarith [(abs_le.mp (k true)).1,(abs_le.mp (k true)).2]
    intro _
    rw [b]
    change q.y false < 40.375 ∧ 0 ≤ q.y false
    constructor <;> linarith [(abs_le.mp (k false)).1,(abs_le.mp (k false)).2]

/-! Assemble the unconditional parts and isolate the missing numerical
inequalities for these specific coordinates and forms. -/

variable {w : CutWeights m} {g : Grid m} {E base D : ℝ}
    {B : Board ((m+1)+(m+1))}

def Numeric (P : Board n) (w : CutWeights m) (x : Bool → Vec (m+1))
        (d : ℕ) (moving : Bool) (E base D : ℝ) : Prop :=
    ∃ (C : P.Coordinates d) (T : Fin (n+1) → Form d) (A B : Vec d),
        C.Valid ∧ C.Tangent E A B ∧ C.Comparison moving T D ∧
        base ≤ (∑ i, P.principal E i) - C.priceOfLinear A B ∧ w.Stiff x (energy C.Q C.x)

structure Prepared (P : Board ((m+1)+(m+1))) (w : CutWeights m) (g : Grid m)
        (moving : Bool) (E : ℝ) : Prop where
    geometry : Geometry P moving
    valid : (g.coordinates P).Valid
    tangent : let C := g.coordinates P
        C.Tangent E (intercept C E) (fun _ => 1e-7)
    stiff : let C := g.coordinates P
        w.Stiff g.delta (energy C.Q C.x)
    floor : ∀ base, Trial P E base → let C := g.coordinates P
        base ≤ (∑ i, P.principal E i) - C.priceOfLinear (intercept C E) (fun _ => 1e-7)

theorem prepare (h : g.Matches B) (v : g.Bounds w) (p : 0.03 ≤ w.rate 0)
        (u : ∀ l, max (g.b l 0) (g.e l 0) ≤ 4) (a : Geometry B moving)
        (hE : 0 ≤ E) (l : 0 < m) (r : m ≤ 4) : Prepared B w g moving E :=
    ⟨a,Grid.valid h v,tangent (Grid.reserve_bound v p B) _,Grid.stiff v B l,
        fun _ z => Grid.price h v p u (drag_pair hE a.nominal a.adjacent a.span) hE z r⟩

theorem Prepared.numeric (s : Prepared B w g moving E)
        (z : Trial B E base) (f : moving = false → D = 0)
        (q : Matrices (g.coordinates B) moving D) :
        Numeric B w g.delta (m+m+1) moving E base D :=
    ⟨_,_,_,_,s.valid,s.tangent,comparison s.geometry s.valid f q,s.floor _ z,s.stiff⟩

theorem early_prepared (e : Extended) (h : ∀ l, RankBox e l) (v : Moving e) :
        Prepared (early e) earlyWeights (earlyGrid e) true 2e-12 := by
    refine prepare (early_matches e h v) (early_bounds h v) (by norm_num [earlyWeights])
        (fun l => ?_) (early_geometry h v) (by norm_num) (by decide) (by decide)
    have a : max ((earlyGrid e).b l 0) ((earlyGrid e).e l 0) ≤
            3.29523 + outward (midpoint e.toFirst) l := (early_ranges h v l 0).2.1
    linarith only [a,(abs_le.mp ((abs_outward _ l).le.trans v.shift.le)).2]

theorem fixed_prepared (q : Six) (h : fixedZone q) :
        Prepared (fixedBoard q) fixedWeights (wideGrid false q) false 2e-12 := by
    refine prepare (wide_matches false q h) (fixed_bounds h) (by norm_num [fixedWeights])
        (fun l => ?_) (fixed_geometry h) (by norm_num) (by decide) (by decide)
    have a : max ((wideGrid false q).b l 0) ((wideGrid false q).e l 0) ≤
            3.294672 + outward (midpoint q.toFirst) l := (fixed_ranges h l 0).2.1
    linarith only [a,(abs_le.mp ((abs_outward _ l).le.trans h.1.le)).2]

theorem final_prepared (q : Six) (h : finalZone q) :
        Prepared (movingBoard q) finalWeights (wideGrid true q) true 3e-14 := by
    refine prepare (wide_matches true q h) (final_bounds h) (by norm_num [finalWeights])
        (fun l => ?_) (final_geometry h) (by norm_num) (by decide) (by decide)
    have a : max ((wideGrid true q).b l 0) ((wideGrid true q).e l 0) ≤
            3.294627 + outward (midpoint q.toFirst) l := (final_ranges h l 0).2.1
    linarith only [a,(abs_le.mp ((abs_outward _ l).le.trans h.1.le)).2]

theorem early_of_bounds
        (z : ∀ e, (∀ l, RankBox e l) → Moving e →
            Trial (m := 3) (early e) 2e-12 (earlyFloor + 1.058e-7*(midpoint e.toFirst)^2))
        (s : ∀ e, (∀ l, RankBox e l) → Moving e →
            Matrices ((earlyGrid e).coordinates (early e)) true
                (Board.endCost Endpoint.early e.moving)) :
        ∀ e, (∀ l, RankBox e l) → Moving e →
            Numeric (early e) earlyWeights (earlyDelta e) 7 true 2e-12
                (earlyFloor + 1.058e-7*(midpoint e.toFirst)^2)
                (Board.endCost Endpoint.early e.moving) :=
    fun e h v => (early_prepared e h v).numeric (z e h v) (by simp) (s e h v)

end

end Witsenhausen.Anchor.Discharge.CalSheetNumeric

/-! Signed interval arithmetic for the comparison. Reuse the 10⁻¹⁸ scale
of the certified cut probabilities. Products are rounded only after taking
all four corners, so cancellation in a Gram entry is preserved. -/

namespace Witsenhausen.Anchor.Discharge.Calibration.Window

variable {u v : Window} {x y : ℝ}

def unit : ℤ := 10^18

def point (k : ℤ) : Window := ⟨k,k⟩
def plus (u v : Window) : Window := ⟨u.lo+v.lo,u.hi+v.hi⟩
def neg (u : Window) : Window := ⟨-u.hi,-u.lo⟩
def mag (u : Window) : Window := ⟨0,max (-u.lo) u.hi⟩
def inv (u : Window) : Window := ⟨unit^2/u.hi,-(-(unit^2)/u.lo)⟩

def times (u v : Window) : Window :=
    let a := u.lo*v.lo
    let b := u.lo*v.hi
    let c := u.hi*v.lo
    let d := u.hi*v.hi
    ⟨min (min a b) (min c d) / unit,-(-max (max a b) (max c d) / unit)⟩

def total {k : ℕ} (f : Fin k → Window) : Window :=
    ⟨∑ i, (f i).lo,∑ i, (f i).hi⟩

theorem zero : (point 0).Contains 0 := by simp [Contains,point]
theorem one : (point unit).Contains 1 := by norm_num [Contains,point,unit]

theorem Contains.plus (h : u.Contains x) (p : v.Contains y) : (u.plus v).Contains (x+y) := by
    simp only [Contains,Window.plus,Int.cast_add,add_mul]
    exact ⟨add_le_add h.1 p.1,add_le_add h.2 p.2⟩

theorem Contains.neg (h : u.Contains x) : u.neg.Contains (-x) := by
    simp only [Contains,Window.neg,Int.cast_neg,neg_mul]
    exact ⟨neg_le_neg h.2,neg_le_neg h.1⟩

theorem Contains.mag (h : u.Contains x) : u.mag.Contains |x| := by
    simp only [Contains,Window.mag,Int.cast_zero,Int.cast_max,Int.cast_neg]
    refine ⟨by positivity,?_⟩
    rw [← abs_of_pos (by norm_num : 0 < (10:ℝ)^18),← abs_mul,abs_le']
    exact ⟨le_max_of_le_right h.2,le_max_of_le_left (neg_le_neg h.1)⟩

theorem Contains.inv (h : u.Contains x) (p : 0 < u.lo) : u.inv.Contains (1/x) := by
    have q : 0 < u.hi := by
        have := h.1.trans h.2
        exact p.trans_le (by exact_mod_cast this)
    have s := h.pos p
    refine ⟨(Fix.ediv_le _ q).trans ?_,le_trans ?_ (Fix.le_ediv_up _ p)⟩
    · rw [div_le_iff₀ (by exact_mod_cast q)]
      apply le_of_mul_le_mul_left _ s
      simp only [unit,Int.cast_pow,Int.cast_ofNat]
      field_simp
      linarith only [h.2]
    rw [le_div_iff₀ (by exact_mod_cast p)]
    apply le_of_mul_le_mul_left _ s
    simp only [unit,Int.cast_pow,Int.cast_ofNat]
    field_simp
    linarith only [h.1]

private theorem corners {l r a b : ℝ} (h : l ≤ x ∧ x ≤ r) (p : a ≤ y ∧ y ≤ b) :
        min (min (l*a) (l*b)) (min (r*a) (r*b)) ≤ x*y ∧
        x*y ≤ max (max (l*a) (l*b)) (max (r*a) (r*b)) := by
    have aux (c : ℝ) : min (c*a) (c*b) ≤ c*y ∧ c*y ≤ max (c*a) (c*b) := by
        rcases le_total 0 c with k|k
        · exact ⟨min_le_of_left_le (mul_le_mul_of_nonneg_left p.1 k),
              le_max_of_le_right (mul_le_mul_of_nonneg_left p.2 k)⟩
        exact ⟨min_le_of_right_le (mul_le_mul_of_nonpos_left p.2 k),
            le_max_of_le_left (mul_le_mul_of_nonpos_left p.1 k)⟩
    rcases le_total 0 y with k|k
    · exact ⟨min_le_of_left_le ((aux l).1.trans (mul_le_mul_of_nonneg_right h.1 k)),
          le_max_of_le_right ((mul_le_mul_of_nonneg_right h.2 k).trans (aux r).2)⟩
    exact ⟨min_le_of_right_le ((aux r).1.trans (mul_le_mul_of_nonpos_right h.2 k)),
        le_max_of_le_left ((mul_le_mul_of_nonpos_right h.1 k).trans (aux l).2)⟩

theorem Contains.mul (h : u.Contains x) (p : v.Contains y) : (u.times v).Contains (x*y) := by
    have k : 0 < unit := by norm_num [unit]
    have z := corners h p
    rw [show x*10^18*(y*10^18) = x*y*10^18*10^18 by ring] at z
    refine ⟨(Fix.ediv_le _ k).trans ?_,le_trans ?_ (Fix.le_ediv_up _ k)⟩
    · rw [div_le_iff₀ (by exact_mod_cast k)]
      simpa only [unit,Int.cast_min,Int.cast_mul,Int.cast_pow,Int.cast_ofNat] using z.1
    rw [le_div_iff₀ (by exact_mod_cast k)]
    simpa only [unit,Int.cast_max,Int.cast_mul,Int.cast_pow,Int.cast_ofNat] using z.2

theorem Contains.div (h : u.Contains x) (p : v.Contains y) (k : 0 < v.lo) :
        (u.times v.inv).Contains (x/y) := by
    simpa only [one_div,div_eq_mul_inv,one_mul] using h.mul (p.inv k)

theorem Contains.sum {n : ℕ} {f : Fin n → Window} {g : Fin n → ℝ}
        (h : ∀ i, (f i).Contains (g i)) : (total f).Contains (∑ i, g i) := by
    simp only [total,Contains,Int.cast_sum,Finset.sum_mul]
    exact ⟨Finset.sum_le_sum fun i _ => (h i).1,Finset.sum_le_sum fun i _ => (h i).2⟩

theorem Contains.weaken (h : u.Contains x) (p : v.lo ≤ u.lo ∧ u.hi ≤ v.hi) :
        v.Contains x :=
    ⟨le_trans (by exact_mod_cast p.1) h.1,h.2.trans (by exact_mod_cast p.2)⟩

theorem Contains.between (h : u.Contains x) (p : u.Contains y) {z : ℝ} (q : z ∈ Set.uIcc x y) :
        u.Contains z := by
    rcases Set.mem_uIcc.mp q with a|a
    · exact ⟨h.1.trans (by gcongr; exact a.1),(show _ ≤ y*10^18 by gcongr; exact a.2).trans p.2⟩
    exact ⟨p.1.trans (by gcongr; exact a.1),(show _ ≤ x*10^18 by gcongr; exact a.2).trans h.2⟩

end Witsenhausen.Anchor.Discharge.Calibration.Window

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Long

open Cal Calibration Shape Board.Coordinates
open Calibration (Window)

noncomputable section

def board (late : Bool) (q : Six) :=
    eleven q (boundary late q) (frame late (midpoint q.toFirst)).long late

variable {late : Bool} {q : Six} {i : Fin 11}

theorem geometry (h : zone late q) : Geometry (board late q) late := by
    cases late
    · exact fixed_geometry h
    exact final_geometry h

/-- A signed endpoint with its outward level and transport stage. -/
structure Mark where
    left : Bool
    level : Fin 6
    moved : Bool
    late : Bool

namespace Mark

/-- Both signs of the phase may be used at one cut. The negative
phase supplies the lower endpoint, and the positive phase the upper. -/
def box (p : Mark) : Span :=
    let a := Calibration.span (cuts p.late p.moved false p.level)
    let b := Calibration.span (cuts p.late p.moved true p.level)
    ⟨a.lo,b.hi,b.lower,a.upper⟩

def Fits (p : Mark) (x : ℝ) : Prop :=
    outward x p.left ∈ Icc (p.box.lo/(1000:ℝ)) (p.box.hi/(1000:ℝ))

def reflect (p : Mark) (w : Calibration.Window) := if p.left then w.neg else w

def location (p : Mark) : Calibration.Window :=
    p.reflect ⟨p.box.lo*10^15,p.box.hi*10^15⟩

def tail (p : Mark) :=
    let t : Calibration.Window := ⟨p.box.lower,p.box.upper⟩
    if p.left then t.flip else t

/-- The lower and upper endpoints of the nominal fixed cut need
separate density bounds for the two extremal conditional means. -/
def face (p : Mark) (high : Bool) : Calibration.Window :=
    if p.late then
        ![⟨64215000000000000,64224000000000000⟩,⟨10954500000000000,10958900000000000⟩,
          ⟨268586000000000,268768000000000⟩,⟨672573000000,673876000000⟩,
          if p.moved then ⟨100339000,110724000⟩ else ⟨105339000,105610000⟩,
          if p.moved then ⟨22,4036⟩ else ⟨552,553⟩] p.level
    else if p.moved then
        ![⟨64181200000000000,64257400000000000⟩,⟨10932700000000000,10976400000000000⟩,
          ⟨267681000000000,269676000000000⟩,⟨658412000000,688354000000⟩,
          ⟨76515900,135073500⟩,⟨4034,4037⟩] p.level
    else if high then
        ![⟨64181200000000000,64181300000000000⟩,⟨10932700000000000,10932800000000000⟩,
          ⟨267681000000000,267682000000000⟩,⟨669977000000,669978000000⟩,
          ⟨104668000,104669000⟩,⟨4034,4037⟩] p.level
    else
        ![⟨64257300000000000,64257400000000000⟩,⟨10976300000000000,10976400000000000⟩,
          ⟨269675000000000,269676000000000⟩,⟨676485000000,676486000000⟩,
          ⟨106286000,106287000⟩,⟨4034,4037⟩] p.level

def density (p : Mark) : Calibration.Window := ⟨(p.face true).lo,(p.face false).hi⟩

def edgeValue (p : Mark) (high : Bool) : ℝ :=
    (if high then p.box.hi else p.box.lo : ℤ) / (1000:ℝ)

def pin (p : Mark) (high : Bool) :=
    outward (p.edgeValue (high != p.left)) p.left

def pinned (p : Mark) (high : Bool) := p.face (high != p.left)

variable {p : Mark} {x y : ℝ}

theorem fit {s : Bool} (v : InSpan (cuts p.late p.moved s p.level) x) :
        p.Fits (outward x p.left) := by
    have bound : ∀ a b s i,
            (Calibration.span (cuts a b false i)).lo ≤ (Calibration.span (cuts a b s i)).lo ∧
            (Calibration.span (cuts a b s i)).hi ≤ (Calibration.span (cuts a b true i)).hi :=
        by decide +kernel
    obtain ⟨r,t⟩ := bound p.late p.moved s p.level
    unfold Fits box
    rw [show outward (outward x p.left) p.left = x by cases p.left <;> simp [outward]]
    exact ⟨le_trans (by gcongr) v.1,v.2.trans (by gcongr)⟩

theorem Fits.between (a : p.Fits x) (b : p.Fits y) {z : ℝ} (h : z ∈ uIcc x y) :
        p.Fits z := by
    have k : outward z p.left ∈ uIcc (outward x p.left) (outward y p.left) := by
        unfold outward
        split
        · rw [mem_uIcc]
          rcases mem_uIcc.mp h with v|v
          · exact .inr ⟨neg_le_neg v.2,neg_le_neg v.1⟩
          exact .inl ⟨neg_le_neg v.2,neg_le_neg v.1⟩
        exact h
    exact uIcc_subset_Icc a b k

theorem Fits.loc (h : p.Fits x) : p.location.Contains x := by
    unfold Fits outward at h
    simp only [location,reflect,Window.neg,Window.Contains]
    split_ifs at h ⊢ <;> norm_num [Window.Contains,Window.neg] <;>
        constructor <;> linarith only [h.1,h.2]

theorem Fits.probability (h : p.Fits x) : p.tail.Contains (Discharge.Q (x/5)) := by
    have a : p.box.Certified := ⟨(certified _).1,(certified _).2⟩
    have q : (Window.mk p.box.lower p.box.upper).Contains
            (Discharge.Q (outward x p.left/5)) :=
        ⟨(div_le_iff₀ (by norm_num : (0:ℝ) < 10^18)).mp
              (a.1.trans (Q_anti (by linarith only [h.2]))),
         (le_div_iff₀ (by norm_num : (0:ℝ) < 10^18)).mp
              ((Q_anti (by linarith only [h.1])).trans a.2)⟩
    unfold tail
    unfold outward at q
    split_ifs at q ⊢
    · simpa only [neg_div,neg_neg] using q.flip
    exact q

set_option maxHeartbeats 15000000 in
theorem density_bounds (p : Mark) (high : Bool) :
        0 ≤ p.edgeValue high ∧
        ((p.face high).lo:ℝ)/10^18 / 0.079788456 ≤ Real.exp (-(p.edgeValue high^2/50)) ∧
        Real.exp (-(p.edgeValue high^2/50)) ≤ ((p.face high).hi:ℝ)/10^18 / 0.079788457 := by
    obtain ⟨l,i,b,t⟩ := p
    cases t <;> cases b <;> cases high <;> fin_cases i <;>
        norm_num [edgeValue,box,cuts,Calibration.span,face,Matrix.cons_val] <;>
        constructor <;> exp_bound

theorem face_ok (p : Mark) (high : Bool) :
        (p.face high).Contains (sourcePDF (p.edgeValue high)) := by
    obtain ⟨_,a,b⟩ := density_bounds p high
    have v : sourcePDF 0 ≤ 0.079788457 := by
        rw [sourcePDF,source_pdf,mul_zero]
        linarith only [phi_zero_lt]
    rw [div_le_iff₀ (by norm_num),div_le_iff₀ (by norm_num)] at a
    rw [le_div_iff₀ (by norm_num),le_div_iff₀ (by norm_num)] at b
    have w := (Real.exp_pos (-(p.edgeValue high^2/50))).le
    rw [Window.Contains,sourcePDF_exp]
    constructor
    · linarith only [a,mul_le_mul_of_nonneg_right pdf_lower w]
    linarith only [b,mul_le_mul_of_nonneg_right v w]

theorem Fits.pdf (h : p.Fits x) : p.density.Contains (sourcePDF x) := by
    have t : sourcePDF x = sourcePDF (outward x p.left) := by
        unfold outward
        split
        · exact (pdf_flip _).symm
        rfl
    rw [t]
    have a := (density_bounds p false).1
    have u := sourcePDF_mono a h.1
    have l : sourcePDF (p.edgeValue true) ≤ sourcePDF (outward x p.left) :=
        sourcePDF_mono (a.trans h.1) h.2
    exact ⟨(p.face_ok true).1.trans (by gcongr),le_trans (by gcongr) (p.face_ok false).2⟩

theorem pinned_ok (p : Mark) (high : Bool) :
        (p.pinned high).Contains (sourcePDF (p.pin high)) := by
    simp only [pin,outward,pinned]
    split
    · rw [pdf_flip]
      exact p.face_ok _
    exact p.face_ok _

theorem Fits.pins (h : p.Fits x) :
        p.Fits (p.pin false) ∧ p.Fits (p.pin true) ∧ p.pin false ≤ x ∧ x ≤ p.pin true := by
    obtain ⟨l,i,b,t⟩ := p
    cases l <;> simp [pin,edgeValue,Fits,outward] at h ⊢ <;>
        constructor <;> first | exact h | grind

theorem pin_location (p : Mark) (high : Bool) :
        p.pin high * 10^18 = ((if high then p.location.hi else p.location.lo : ℤ):ℝ) := by
    obtain ⟨l,i,b,t⟩ := p
    cases l <;> cases high <;>
        norm_num [pin,edgeValue,outward,location,reflect,Window.neg] <;> ring

end Mark

def edgeAt (late moved : Bool) (j : Fin 12) : Mark :=
    ⟨decide (j.val < 6),![5,4,3,2,1,0,0,1,2,3,4,5] j,moved,late⟩

def inside (late : Bool) (j : Fin 12) :=
    edgeAt late (decide (¬late ∨ j.val ≠ 0 ∧ j.val ≠ 11)) j

theorem physical_span (h : zone late q) {s l : Bool}
        (a : Sign s (outward (midpoint q.toFirst) l)) (k : Fin 6) :
        InSpan (cuts late true s k) (physical q (boundary late q) l k) := by
    cases late
    · exact fixed_span h a k
    exact moving_span h a k

theorem endpoints (h : zone late q) (i : Fin 11) :
        let I := (board late q).tile i
        (edgeAt late false i.castSucc).Fits I.P.a ∧ (edgeAt late false i.succ).Fits I.P.b ∧
        (edgeAt late true i.castSucc).Fits I.c ∧ (edgeAt late true i.succ).Fits I.e := by
    obtain ⟨p,hp⟩ := sign_exists (midpoint q.toFirst)
    have b (l : Bool) (k : Fin 6) : (Mark.mk l k false late).Fits
            (outward ((frame late (midpoint q.toFirst)).edge l k) l) :=
        Mark.fit (nominal_span h (hp l) k)
    have c (l : Bool) (k : Fin 6) : (Mark.mk l k true late).Fits
            (outward (physical q (boundary late q) l k) l) :=
        Mark.fit (physical_span h (hp l) k)
    fin_cases i
    · exact ⟨b true 5,b true 4,c true 5,c true 4⟩
    · exact ⟨b true 4,b true 3,c true 4,c true 3⟩
    · exact ⟨b true 3,b true 2,c true 3,c true 2⟩
    · exact ⟨b true 2,b true 1,c true 2,c true 1⟩
    · exact ⟨b true 1,b true 0,c true 1,c true 0⟩
    · exact ⟨b true 0,b false 0,c true 0,c false 0⟩
    · exact ⟨b false 0,b false 1,c false 0,c false 1⟩
    · exact ⟨b false 1,b false 2,c false 1,c false 2⟩
    · exact ⟨b false 2,b false 3,c false 2,c false 3⟩
    · exact ⟨b false 3,b false 4,c false 3,c false 4⟩
    · exact ⟨b false 4,b false 5,c false 4,c false 5⟩

def slab (f : Fin 12 → Mark) (i : Fin 11) :=
    (f i.castSucc).tail.diff (f i.succ).tail

theorem slab_mass {f : Fin 12 → Mark} {x y : ℝ}
        (l : (f i.castSucc).Fits x) (r : (f i.succ).Fits y) (p : x < y) :
        (slab f i).Contains (mass x y) := by
    rw [Discharge.mass_eq p]
    exact l.probability.diff r.probability

def nominal (late : Bool) := slab (edgeAt late false)
def actual (late : Bool) := slab (edgeAt late true)

theorem nominal_ok (h : zone late q) (i : Fin 11) :
        (nominal late i).Contains ((board late q).tile i).P.m :=
    slab_mass (endpoints h i).1 (endpoints h i).2.1 ((geometry h).nominal i).ordered

theorem actual_ok (h : zone late q) (i : Fin 11) :
        (actual late i).Contains ((board late q).tile i).m :=
    slab_mass (endpoints h i).2.2.1 (endpoints h i).2.2.2 ((geometry h).actual i)

def constant (k : ℤ) := Window.point (k * 10^14)

theorem constant_ok (k : ℤ) : (constant k).Contains (k / (10000:ℝ)) := by
    simp only [constant,Window.point,Window.Contains,Int.cast_mul,Int.cast_pow,Int.cast_ofNat]
    constructor <;> linarith

/-- Increasing both endpoints increases every quantile. Taking the two
means at opposite corners avoids treating the density and mass at the
near endpoint as independent. -/
theorem mean_mono {a b c d : ℝ} (h : a < b) (k : c < d) (u : a ≤ c) (v : b ≤ d) :
        avg (Shape.Q a b) ≤ avg (Shape.Q c d) := by
    refine MeasureTheory.integral_mono (Q_arc h).small.int (Q_arc k).small.int fun t => ?_
    apply F_strict.le_iff_le.mp
    rw [Q_prob h,Q_prob k,Shape.mass_eq h.le,Shape.mass_eq k.le]
    have l := mul_le_mul_of_nonneg_left (F_strict.monotone u) (sub_nonneg.mpr (clipped t).2)
    have r := mul_le_mul_of_nonneg_left (F_strict.monotone v) (clipped t).1
    linarith only [l,r]

def corner (late : Bool) (i : Fin 11) (high : Bool) :=
    let e := edgeAt late false
    let d := ((e i.castSucc).pinned high).diff ((e i.succ).pinned high)
    ((constant 250000).times d).times (nominal late i).inv

def mean (late : Bool) (i : Fin 11) : Calibration.Window :=
    ⟨(corner late i false).lo,(corner late i true).hi⟩

theorem mean_ok (h : zone late q) (i : Fin 11) :
        let I := (board late q).tile i
        (mean late i).Contains (avg (Shape.Q I.P.a I.P.b)) := by
    let L := edgeAt late false i.castSucc
    let R := edgeAt late false i.succ
    have u : ∀ b (j : Fin 11),
            (edgeAt b false j.castSucc).location.hi < (edgeAt b false j.succ).location.lo :=
        by decide +kernel
    have w : L.pin true < R.pin false := by
        apply lt_of_mul_lt_mul_right _ (by positivity : (0:ℝ) ≤ 10^18)
        rw [Mark.pin_location,Mark.pin_location]
        exact_mod_cast u late i
    obtain ⟨a,b,_⟩ := endpoints h i
    obtain ⟨p,r,j,k⟩ := a.pins
    obtain ⟨s,t,m,n⟩ := b.pins
    have f (v : Bool) (l : L.Fits (L.pin v)) (r : R.Fits (R.pin v))
            (o : L.pin v < R.pin v) :
            (corner late i v).Contains (avg (Shape.Q (L.pin v) (R.pin v))) := by
        have e : (constant 250000).Contains 25 := by
            convert constant_ok 250000 using 1
            norm_num
        have z := (e.mul ((L.pinned_ok v).diff (R.pinned_ok v))).div
            (slab_mass (f := edgeAt late false) (i := i) l r o)
            ((show ∀ a k, 0 < (nominal a k).lo by decide +kernel) late i)
        convert z using 1
        have pos : 0 < mass (L.pin v) (R.pin v) := Witsenhausen.Anchor.source_Ioo o
        rw [eq_div_iff pos.ne',mul_comm,first_moment o,Cal.L,Cal.L]
        ring
    have g := ((geometry h).nominal i).ordered
    have left := lt_of_le_of_lt (j.trans k) w
    have right := lt_of_lt_of_le w (m.trans n)
    exact ⟨(f false p s left).1.trans (by gcongr; exact mean_mono left g j m),
        le_trans (by gcongr; exact mean_mono g right k n) (f true r t right).2⟩

/-- After multiplying by the actual mass, the first variance cap gives
M/(2ρ). At the far end of a band, the second cap gives the sharper
M√(50/(mρs)). Here m, ρ and s refer to the intermediate interval. -/
theorem velocity {x y M R : ℝ} {b : Bool} (p : x < y) (hM : 0 < M) (hR : 0 ≤ R)
        (cert : M ≤ 2*R*sourcePDF (edge b x y) ∨
            0 < Cal.span b x y ∧ M^2*50 ≤ R^2*mass x y*sourcePDF (edge b x y)*Cal.span b x y) :
        M * Real.sqrt (testVariance b x y) ≤ R * mass x y := by
    let d := distTo b x y
    let c := mass x y / sourcePDF (edge b x y)
    have m : 0 < mass x y := Witsenhausen.Anchor.source_Ioo p
    have g := sourcePDF_pos (edge b x y)
    rw [← le_div_iff₀' hM,Real.sqrt_le_iff]
    refine ⟨by positivity,?_⟩
    rcases cert with a|⟨s,k⟩
    · have f : testVariance b x y ≤ d*(c-d) := by
          unfold testVariance
          dsimp only
          split
          · exact min_le_left _ _
          exact le_rfl
      have t : c/2 ≤ R*mass x y/M := by
          unfold c
          field_simp
          linarith only [a]
      exact f.trans ((show d*(c-d) ≤ (c/2)^2 by linarith only [sq_nonneg (d-c/2)]).trans
          (pow_le_pow_left₀ (by unfold c; positivity) t 2))
    simp only [testVariance,if_pos s]
    apply min_le_of_right_le
    refine (sub_le_self _ (sq_nonneg _)).trans ?_
    field_simp
    linarith only [k]

/-- Certified speeds in hundredths, starting at the negative exterior.
The right endpoint column is obtained by reversing the row index. -/
def speed100 (late : Bool) (i : Fin 11) (l : Bool) : ℤ :=
    let a : Fin 11 → ℤ :=
        if late then ![35000,8200,2600,1270,895,382,181,105,70,51,47]
        else ![18018,9159,2631,1264,897,383,181,105,70,53,68]
    a (if l then i else i.rev)

def aperture (late : Bool) (i : Fin 11) (l : Bool) :=
    let s := (inside late i.castSucc).location.plus (inside late i.succ).location
    if l then s.neg else s

def pdf (late : Bool) (i : Fin 11) (l : Bool) :=
    (if l then inside late i.castSucc else inside late i.succ).density

def SpeedTest (u m d s r : ℤ) : Prop :=
    0 < m ∧ 0 < d ∧ 0 ≤ r ∧
    (u*100 ≤ 2*r*d ∨ 0 < s ∧ u^2*500000*10^18 ≤ r^2*m*d*s)

theorem speeds_ok : ∀ late i l, SpeedTest (actual late i).hi (slab (inside late) i).lo
        (pdf late i l).lo (aperture late i l).lo (speed100 late i l) := by
    unfold SpeedTest
    decide +kernel

theorem speed_bound {x y : ℝ} (h : zone late q) (l : Bool)
        (a : (inside late i.castSucc).Fits x) (b : (inside late i.succ).Fits y) (p : x < y) :
        ((board late q).tile i).m * Real.sqrt (testVariance l x y) ≤
            (speed100 late i l : ℝ)/100 * mass x y := by
    have u := (actual_ok h i).2
    have m := (slab_mass a b p).1
    have d : (pdf late i l).Contains (sourcePDF (edge l x y)) := by
        cases l
        · exact b.pdf
        exact a.pdf
    have s : (aperture late i l).Contains (Cal.span l x y) := by
        cases l
        · exact a.loc.plus b.loc
        exact (a.loc.plus b.loc).neg
    have pos : 0 < ((board late q).tile i).m :=
        Witsenhausen.Anchor.source_Ioo ((geometry h).actual i)
    obtain ⟨mp,dp,rp,k⟩ := speeds_ok late i l
    have r : 0 ≤ (speed100 late i l:ℝ) := by exact_mod_cast rp
    refine velocity p pos (by positivity) ?_
    rcases k with k|⟨sp,k⟩
    · left
      have e : (actual late i).hi * (100:ℝ) ≤ 2 * speed100 late i l * (pdf late i l).lo := by
          exact_mod_cast k
      linarith only [u,e,mul_le_mul_of_nonneg_left d.1 r]
    have t : ((actual late i).hi:ℝ)^2*500000*10^18 ≤
            (speed100 late i l:ℝ)^2*(slab (inside late) i).lo *
                (pdf late i l).lo*(aperture late i l).lo := by
        exact_mod_cast k
    have mh : (0:ℝ) < (slab (inside late) i).lo := by exact_mod_cast mp
    have dh : (0:ℝ) < (pdf late i l).lo := by exact_mod_cast dp
    have sh : (0:ℝ) < (aperture late i l).lo := by exact_mod_cast sp
    have mm : 0 < mass x y := Witsenhausen.Anchor.source_Ioo p
    have gp := sourcePDF_pos (edge l x y)
    have z := mul_le_mul_of_nonneg_left m (sq_nonneg (speed100 late i l:ℝ))
    have f := mul_le_mul z d.1 dh.le (by positivity)
    have w := mul_le_mul f s.1 sh.le (by positivity)
    exact .inr ⟨s.pos sp, by
        linarith only [t,w,pow_le_pow_left₀ (by positivity) u 2]⟩

def start (late : Bool) (q : Six) (i : Fin 11) :=
    let I := (board late q).tile i
    if late ∧ i = 0 then I.P.a else I.c

def stop (late : Bool) (q : Six) (i : Fin 11) :=
    let I := (board late q).tile i
    if late ∧ i = Fin.last 10 then I.P.b else I.e

theorem Mark.Fits.widen {l : Bool} {k : Fin 6} {x : ℝ}
        (h : (Mark.mk l k false late).Fits x) : (Mark.mk l k true late).Fits x := by
    have bounds : ∀ b i,
            (Mark.mk l i true b).box.lo ≤ (Mark.mk l i false b).box.lo ∧
            (Mark.mk l i false b).box.hi ≤ (Mark.mk l i true b).box.hi := by
        change ∀ b i, (Mark.mk false i true b).box.lo ≤ (Mark.mk false i false b).box.lo ∧
            (Mark.mk false i false b).box.hi ≤ (Mark.mk false i true b).box.hi
        decide +kernel
    obtain ⟨a,b⟩ := bounds late k
    exact ⟨le_trans (by gcongr) h.1,h.2.trans (by gcongr)⟩

theorem leg (h : zone late q) (i : Fin 11) :
        let I := (board late q).tile i
        start late q i < stop late q i ∧
        (inside late i.castSucc).Fits I.P.a ∧ (inside late i.succ).Fits I.P.b ∧
        (inside late i.castSucc).Fits (start late q i) ∧
        (inside late i.succ).Fits (stop late q i) := by
    obtain ⟨a,b,c,d⟩ := endpoints h i
    have v := geometry h
    cases late
    · simp only [start,stop,inside,Bool.false_eq_true,not_false_eq_true,true_or,
          decide_true,false_and,if_false]
      exact ⟨v.actual i,a.widen,b.widen,c,d⟩
    by_cases l : i = 0
    · subst i
      exact ⟨(v.left rfl).1,a,b.widen,a,d⟩
    by_cases r : i = Fin.last 10
    · subst i
      exact ⟨(v.right rfl).1,a.widen,b,c,b⟩
    have lo : inside true i.castSucc = edgeAt true true i.castSucc := by
        have a' : i.val ≠ 0 := fun u => l (Fin.ext u)
        have z : i.castSucc.val ≠ 0 ∧ i.castSucc.val ≠ 11 := by
            change i.val ≠ 0 ∧ i.val ≠ 11
            omega
        rw [inside,decide_eq_true (Or.inr z : ¬(true = true) ∨ _)]
    have hi : inside true i.succ = edgeAt true true i.succ := by
        have b' : i.val ≠ 10 := fun u => r (Fin.ext u)
        have z : i.succ.val ≠ 0 ∧ i.succ.val ≠ 11 := by
            simp only [Fin.val_succ]
            omega
        rw [inside,decide_eq_true (Or.inr z : ¬(true = true) ∨ _)]
    simp only [start,stop,l,r,lo,hi,and_false,if_false]
    exact ⟨v.actual i,a.widen,b.widen,c,d⟩

def coefficient (late : Bool) (q : Six) (i : Fin 11) (l : Bool) :=
    let I := (board late q).tile i
    I.m / mass (start late q i) (stop late q i) *
        peak l I.P.a I.P.b (start late q i) (stop late q i)

def speedBox (late : Bool) (i : Fin 11) (l : Bool) : Calibration.Window :=
    ⟨0,speed100 late i l * 10^16⟩

theorem coefficient_ok (h : zone late q) (i : Fin 11) (l : Bool) :
        (speedBox late i l).Contains (coefficient late q i l) := by
    let I := (board late q).tile i
    let a := start late q i
    let b := stop late q i
    obtain ⟨p,x,y,s,t⟩ := leg h i
    have o := ((geometry h).nominal i).ordered
    have m : 0 < mass a b := Witsenhausen.Anchor.source_Ioo p
    have n : 0 < I.m := Witsenhausen.Anchor.source_Ioo ((geometry h).actual i)
    have z : 0 < I.m / mass a b := div_pos n m
    have k : coefficient late q i l ≤ (speed100 late i l:ℝ)/100 := by
        rw [coefficient,← le_div_iff₀' z]
        apply csSup_le
        · exact ⟨_,0,I.P.a,I.P.b,by simp [Segment,line,I],o,rfl⟩
        rintro _ ⟨u,r,v,⟨e,g,w⟩,f,rfl⟩
        have j : 0 < mass r v := Witsenhausen.Anchor.source_Ioo f
        have a₁ := x.between s (segment_mem e g)
        have a₂ := y.between t (segment_mem e w)
        have cost := speed_bound h l a₁ a₂ f
        rw [le_div_iff₀' z,← mul_div_assoc,← mul_assoc,div_mul_cancel₀ _ m.ne',
            div_le_iff₀ j]
        exact cost
    have u : 0 ≤ coefficient late q i l := mul_nonneg z.le (peak_pos o l _ _)
    simp only [speedBox,Window.Contains,Int.cast_zero,Int.cast_mul,
        Int.cast_pow,Int.cast_ofNat]
    constructor <;> linarith only [u,k]

abbrev coords (late : Bool) (q : Six) := (wideGrid late q).coordinates (board late q)

def axisBox (late : Bool) (j : Fin 10) (k : Fin 9) : Calibration.Window :=
    let idx : Fin 9 := ![4,3,2,1,0,0,5,6,7,8] j
    let p := edgeAt late true j.succ.castSucc
    if idx = k then
        if idx = 0 then p.reflect p.density else Window.point Window.unit
    else Window.point 0

def leftBox (late : Bool) (i : Fin 11) : Fin 9 → Calibration.Window :=
    Fin.cases (fun _ => Window.point 0) (axisBox late) i

def rightBox (late : Bool) (i : Fin 11) : Fin 9 → Calibration.Window :=
    Fin.lastCases (fun _ => Window.point 0) (axisBox late) i

theorem secant_ok (h : zone late q) (l : Bool) :
        (Mark.mk l 0 true late).density.Contains
            (secant ((wideGrid late q).b l 0) ((wideGrid late q).e l 0)) := by
    obtain ⟨p,hp⟩ := sign_exists (midpoint q.toFirst)
    have a : (Mark.mk false 0 false late).Fits ((wideGrid late q).b l 0) :=
        Mark.fit (nominal_span h (hp l) 0)
    have b : (Mark.mk false 0 true late).Fits ((wideGrid late q).e l 0) :=
        Mark.fit (physical_span h (hp l) 0)
    obtain ⟨z,v,w,_⟩ := secant_mem ((wideGrid late q).b l 0) ((wideGrid late q).e l 0)
    rw [w]
    exact (a.widen.between b v).pdf

theorem axis_ok (h : zone late q) (j : Fin 10) (k : Fin 9) :
        (axisBox late j k).Contains (((coords late q).internal j).row k) := by
    have r (l : Bool) (i : Fin 5) :
            (axisBox late (place l i) k).Contains
                (((coords late q).internal (place l i)).row k) := by
        rw [internal,coords,Grid.axis_eq,Form.single]
        refine Fin.cases ?_ (fun u => ?_) i
        · by_cases p : k = 0
          · subst k
            cases l
            · exact secant_ok h false
            exact (secant_ok h true).neg
          have a : (0 : Fin 9) ≠ k := Ne.symm p
          cases l <;>
              change (if (0 : Fin 9) = k then _ else Window.point 0).Contains
                  (if (0 : Fin 9) = k then _ else 0) <;>
              rw [if_neg a,if_neg a] <;> exact Window.zero
        have a : (col l u : Fin 9) ≠ 0 := Fin.succ_ne_zero _
        have eq : (![4,3,2,1,0,0,5,6,7,8] (place l u.succ) : Fin 9) = col l u := by
            cases l <;> fin_cases u <;> rfl
        simp only [axisBox,eq,a,Grid.axis,Fin.cases_succ,if_false]
        split
        · exact Window.one
        exact Window.zero
    exact Grid.all_places (p := fun j => (axisBox late j k).Contains
        (((coords late q).internal j).row k)) r j

theorem left_ok (h : zone late q) (i : Fin 11) (k : Fin 9) :
        (leftBox late i k).Contains (((coords late q).left i).row k) := by
    refine Fin.cases Window.zero (fun j => ?_) i
    simpa only [leftBox,Board.Coordinates.left,Fin.cases_succ] using axis_ok h j k

theorem right_ok (h : zone late q) (i : Fin 11) (k : Fin 9) :
        (rightBox late i k).Contains (((coords late q).right i).row k) := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · rw [rightBox,Board.Coordinates.right,Fin.lastCases_last,Fin.lastCases_last]
      exact Window.zero
    simpa only [rightBox,Board.Coordinates.right,Fin.lastCases_castSucc] using axis_ok h j k

def transportBox (late : Bool) (i : Fin 11) (k : Fin 9) :=
    ((speedBox late i true).times (leftBox late i k).mag).plus
        ((speedBox late i false).times (rightBox late i k).mag)

theorem transport_ok (h : zone late q) (i : Fin 11) (k : Fin 9) :
        (transportBox late i k).Contains ((forms (coords late q) late i).row k) := by
    have a := ((coefficient_ok h i true).mul (left_ok h i k).mag).plus
        ((coefficient_ok h i false).mul (right_ok h i k).mag)
    convert a using 1
    cases late
    · simp only [forms,passage,coefficient,start,stop,Form.plus,Form.bias,Form.mag,
          Form.scale,Pi.add_apply,Pi.zero_apply,magnitude,Bool.false_eq_true,false_and,if_false]
      ring
    by_cases l : i = 0
    · subst i
      simp only [forms,passage,coefficient,start,stop,Form.plus,Form.bias,Form.mag,
          Form.scale,Pi.add_apply,Pi.zero_apply,magnitude,Board.Coordinates.left,
          Fin.cases_zero,if_true,and_self,
          show (0:Fin 11) ≠ Fin.last 10 by decide,and_false,if_false]
      ring
    by_cases r : i = Fin.last 10
    · subst i
      simp only [forms,passage,coefficient,start,stop,Form.plus,Form.bias,Form.mag,
          Form.scale,Pi.add_apply,Pi.zero_apply,magnitude,Board.Coordinates.right,
          Fin.lastCases_last,if_true,and_self,l,and_false,if_false]
      ring
    simp only [forms,passage,coefficient,start,stop,Form.plus,Form.bias,Form.mag,
        Form.scale,Pi.add_apply,Pi.zero_apply,magnitude,l,r,and_false,if_false]
    ring

def fractionalBox (late : Bool) (i : Fin 11) (k : Fin 9) :=
    (nominal late i).inv.times ((rightBox late i k).diff (leftBox late i k))

def reverse (j : Fin 10) := decide (j.val < 5)

def near (j : Fin 10) := if reverse j then j.succ else j.castSucc
def far (j : Fin 10) := if reverse j then j.castSucc else j.succ

def ratioBox (late : Bool) (j : Fin 10) (k : Fin 9) :=
    (fractionalBox late (far j) k).diff (fractionalBox late (near j) k)

def amountBox (late : Bool) (j : Fin 10) (k : Fin 9) :=
    (nominal late (far j)).times (ratioBox late j k)

theorem masses : ∀ late i, 0 < (nominal late i).lo ∧ 0 < (actual late i).lo := by decide +kernel

theorem fractional_ok (h : zone late q) (i : Fin 11) (k : Fin 9) :
        (fractionalBox late i k).Contains (((coords late q).fractional i).row k) :=
    ((nominal_ok h i).inv (masses late i).1).mul ((right_ok h i k).diff (left_ok h i k))

theorem ratio_ok (h : zone late q) (j : Fin 10) (k : Fin 9) :
        (ratioBox late j k).Contains (((coords late q).ratioRow j).row k) := by
    have s : (board late q).rev j = reverse j := rfl
    simp only [ratioBox,near,far,ratioRow,s]
    split <;> exact (fractional_ok h _ k).diff (fractional_ok h _ k)

theorem near_eq (q : Six) (j : Fin 10) :
        ((board late q).link j).A = (board late q).tile (near j) := by
    unfold Link.A near
    split <;> rename_i e
    · change reverse j = true at e
      rw [if_pos e]
      rfl
    change ¬reverse j = true at e
    rw [if_neg e]
    rfl

theorem far_eq (q : Six) (j : Fin 10) :
        ((board late q).link j).B = (board late q).tile (far j) := by
    unfold Link.B far
    split <;> rename_i e
    · change reverse j = true at e
      rw [if_pos e]
      rfl
    change ¬reverse j = true at e
    rw [if_neg e]
    rfl

theorem amount_ok (h : zone late q) (j : Fin 10) (k : Fin 9) :
        (amountBox late j k).Contains (((coords late q).amountRow j).row k) := by
    rw [amountRow,far_eq]
    exact (nominal_ok h (far j)).mul (ratio_ok h j k)

structure Charges where
    loss : Calibration.Window
    first : Calibration.Window
    second : Calibration.Window
    devA : Calibration.Window
    devB : Calibration.Window

def charges (late : Bool) (j : Fin 10) : Charges :=
    let box (k a b c d u v : ℤ) : Charges :=
        ⟨constant k,⟨a*10^14,b*10^14⟩,⟨c*10^14,d*10^14⟩,constant u,Window.point (v*10^13)⟩
    ![box 150 375 395 (-10) (-5) 60 30,
      box 246 650 680 (-50) (-35) 115 30,
      box 347 950 1010 (-136) (-90) 170 85,
      box 495 1150 1460 (-370) (-70) 225 190,
      if late then box 540 1500 1730 (-430) (-260) 235 190
      else box 630 1300 1920 (-630) (-40) 260 280]
        (![4,3,2,1,0,0,1,2,3,4] j : Fin 5)

/-- The only integral inputs to the row comparison. -/
def Means (P : Board 10) :=
    ∀ j, let J := P.link j
        J.sign * avg J.hA ∈ Icc J.rates.lowA J.rates.highA ∧
        J.sign * avg J.hB ∈ Icc J.rates.lowB J.rates.highB

theorem charge_data (late : Bool) (q : Six) (j : Fin 10) :
        let J := (board late q).link j
        let c := charges late j
        c.loss.Contains J.rates.K ∧ c.devA.Contains J.rates.devA ∧
        c.devB.Contains J.rates.devB ∧
        (∀ x ∈ Icc J.rates.lowA J.rates.highA, c.first.Contains x) ∧
        (∀ x ∈ Icc J.rates.lowB J.rates.highB, c.second.Contains x) := by
    let idx : Fin 10 → Fin 5 := ![4,3,2,1,0,0,1,2,3,4]
    have e : ((board late q).link j).rates = rates late (idx j) := rfl
    simp only [e,charges,idx]
    generalize (![4,3,2,1,0,0,1,2,3,4] j : Fin 5) = i
    cases late <;> revert i
    all_goals
        refine Fin.lastCases ?_ (fun i => ?_)
    all_goals
        simp only [rates,Bool.false_eq_true,if_false,if_true,RateBox.moving,RateBox.fixed,
            Fin.lastCases_last,Fin.lastCases_castSucc]
        try fin_cases i
    all_goals
        norm_num [RateBox.common,Matrix.cons_val,Fin.last,Fin.castSucc,Fin.castAdd,Fin.castLE,
            constant,Window.point,Window.Contains]
        constructor <;> intro x a b <;> constructor <;> linarith only [a,b]

def signedRate (late : Bool) (j : Fin 10) (l : Bool) :=
    let c := charges late j
    if reverse j then (if l then c.second.neg else c.first.neg)
    else (if l then c.first else c.second)

def deviation (late : Bool) (j : Fin 10) (l : Bool) :=
    let c := charges late j
    if reverse j then (if l then c.devB else c.devA)
    else (if l then c.devA else c.devB)

theorem fields (e : Means (board late q)) (j : Fin 10) :
        let J := (board late q).link j
        (signedRate late j true).Contains (avg J.leftH) ∧
        (signedRate late j false).Contains (avg J.rightH) ∧
        (deviation late j true).Contains J.leftDev ∧
        (deviation late j false).Contains J.rightDev := by
    obtain ⟨_,a,b,s,t⟩ := charge_data late q j
    have x := s _ (e j).1
    have y := t _ (e j).2
    have z : ((board late q).link j).rev = reverse j := rfl
    simp only [Link.sign,z,Link.leftH,Link.rightH,Link.leftDev,Link.rightDev,
        signedRate,deviation,if_true,Bool.false_eq_true,if_false] at x y ⊢
    split_ifs at x y ⊢
    · rw [neg_one_mul] at x y
      exact ⟨by simpa using y.neg,by simpa using x.neg,b,a⟩
    rw [one_mul] at x y
    exact ⟨x,y,a,b⟩

structure Pair where
    center : Calibration.Window
    spread : Calibration.Window

def part (late : Bool) (j : Fin 10) (l : Bool) (k : Fin 9) : Pair :=
    ⟨(signedRate late j l).times (amountBox late j k),
        (deviation late j l).times (amountBox late j k).mag⟩

def empty : Pair := ⟨Window.point 0,Window.point 0⟩

def before (late : Bool) (i : Fin 11) (k : Fin 9) : Pair :=
    Fin.cases empty (fun j => part late j false k) i
def after (late : Bool) (i : Fin 11) (k : Fin 9) : Pair :=
    Fin.lastCases empty (fun j => part late j true k) i

def Pair.Holds (p : Pair) (K : Cal.Slot) (r : ℝ) :=
    p.center.Contains (avg K.H * r) ∧ p.spread.Contains (K.dev * |r|)

theorem zero_pair (K : Cal.Slot) : empty.Holds K 0 := by
    simp only [Pair.Holds,empty,abs_zero,mul_zero]
    exact ⟨Window.zero,Window.zero⟩

variable {X Y : Vec 11}

theorem before_ok (h : zone late q) (e : Means (board late q)) (i : Fin 11) (k : Fin 9) :
        (before late i k).Holds ((board late q).left i) (((coords late q).leftRow i).row k) := by
    refine Fin.cases (zero_pair _) (fun j => ?_) i
    rw [before,leftRow,Fin.cases_succ,Fin.cases_succ,Board.left_succ]
    obtain ⟨_,a,_,b⟩ := fields e j
    exact ⟨a.mul (amount_ok h j k),b.mul (amount_ok h j k).mag⟩

theorem after_ok (h : zone late q) (e : Means (board late q)) (i : Fin 11) (k : Fin 9) :
        (after late i k).Holds ((board late q).right i) (((coords late q).rightRow i).row k) := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · rw [after,rightRow,Fin.lastCases_last,Fin.lastCases_last]
      exact zero_pair _
    rw [after,rightRow,Fin.lastCases_castSucc,Fin.lastCases_castSucc,Board.right_cast]
    obtain ⟨a,_,b,_⟩ := fields e j
    exact ⟨a.mul (amount_ok h j k),b.mul (amount_ok h j k).mag⟩

def centerBox (late : Bool) (i : Fin 11) (k : Fin 9) :=
    let a := ((mean late i).diff (edgeAt late true i.castSucc).location).times (leftBox late i k)
    let b := ((edgeAt late true i.succ).location.diff (mean late i)).times (rightBox late i k)
    ((before late i k).center.plus (after late i k).center).diff ((constant 400).times (a.plus b))

def spreadBox (late : Bool) (i : Fin 11) (k : Fin 9) :=
    ((before late i k).spread.plus (after late i k).spread).plus
        ((constant 400).times (transportBox late i k))

theorem move_price : (constant 400).Contains (1/25) := by
    norm_num [constant,Window.point,Window.Contains]

theorem center_ok (h : zone late q) (e : Means (board late q))
        (v : (board late q).Secants X Y) (i : Fin 11) (k : Fin 9) :
        (centerBox late i k).Contains (((coords late q).meanRow X Y i).row k) := by
    obtain ⟨a,b,c,d⟩ := endpoints h i
    have x := (a.widen.between c (v i).1).loc
    have y := (b.widen.between d (v i).2).loc
    have f := ((mean_ok h i).diff x).mul (left_ok h i k)
    have g := (y.diff (mean_ok h i)).mul (right_ok h i k)
    exact ((before_ok h e i k).1.plus (after_ok h e i k).1).diff (move_price.mul (f.plus g))

theorem spread_ok (h : zone late q) (e : Means (board late q)) (i : Fin 11) (k : Fin 9) :
        let C := coords late q
        (spreadBox late i k).Contains ((C.shapeRow (forms C late i) i).row k) :=
    ((before_ok h e i k).2.plus (after_ok h e i k).2).plus (move_price.mul (transport_ok h i k))

def massScale (late : Bool) (j : Fin 10) := (actual late (near j)).times (nominal late (near j)).inv
def lossWeight (late : Bool) (j : Fin 10) :=
    ((nominal late (far j)).times (massScale late j).inv).times (charges late j).loss

def lossInner (late : Bool) (j : Fin 10) :=
    if late ∧ (j.val = 0 ∨ j.val+1 = 10) then constant 10800 else Window.point Window.unit

def bandInner (late : Bool) (b : Bool) (i : Fin 11) :=
    if ¬late then Window.point Window.unit
    else if endBand i then (if b then constant 22500 else constant 13500)
    else if i.val = 1 ∨ i.val+1 = 10 then constant 10500 else Window.point Window.unit

def margin (late : Bool) (i : Fin 11) := if late ∧ endBand i then constant 280 else constant 380
def meanDen (late : Bool) (i : Fin 11) := (margin late i).times (actual late i)
def shapeDen (late : Bool) (i : Fin 11) := (constant 5000).times (actual late i)

theorem denominators : ∀ late, (∀ j, 0 < (massScale late j).lo) ∧
        ∀ i, 0 < (meanDen late i).lo ∧ 0 < (shapeDen late i).lo := by decide +kernel

theorem loss_ok (h : zone late q) (j : Fin 10) :
        (lossWeight late j).Contains ((board late q).link j).weight := by
    rw [Link.weight,near_eq,far_eq]
    have z := (actual_ok h (near j)).div (nominal_ok h (near j)) (masses late _).1
    exact ((nominal_ok h (far j)).div z ((denominators late).1 j)).mul (charge_data late q j).1

theorem mean_weight (h : zone late q) (i : Fin 11) :
        (meanDen late i).inv.Contains (1/(reserve late i*((board late q).tile i).m)) := by
    have a : (margin late i).Contains (reserve late i) := by
        simp only [margin,Cal.reserve]
        split <;> norm_num [constant,Window.point,Window.Contains]
    exact (a.mul (actual_ok h i)).inv ((denominators late).2 i).1

theorem shape_weight (h : zone late q) (i : Fin 11) :
        (shapeDen late i).inv.Contains (1/(0.5*((board late q).tile i).m)) := by
    have a : (constant 5000).Contains 0.5 := by norm_num [constant,Window.point,Window.Contains]
    exact (a.mul (actual_ok h i)).inv ((denominators late).2 i).2

def multiplier : Option Penalty → ℝ
    | none => 1
    | some p => p.inner

theorem loss_inner (late : Bool) (j : Fin 10) :
        (lossInner late j).Contains (multiplier (feeFactor late j)) := by
    simp only [lossInner,feeFactor]
    split
    · norm_num [multiplier,Penalty.last,constant,Window.point,Window.Contains]
    exact Window.one

theorem band_inner (late b : Bool) (i : Fin 11) :
        (bandInner late b i).Contains (multiplier (factor late b i)) := by
    cases late
    · exact Window.one
    simp only [bandInner,factor,if_true,not_true_eq_false,if_false]
    split_ifs <;> first | exact Window.one |
        norm_num [multiplier,Penalty.mean,Penalty.shape,Penalty.previous,
            constant,Window.point,Window.Contains]

structure RowBox where
    charge : Calibration.Window
    vector : Fin 9 → Calibration.Window

def RowBox.Holds (u : RowBox) (r : Row 9) :=
    u.charge.Contains (r.weight*r.inner) ∧ ∀ k, (u.vector k).Contains (r.vector k)

theorem charge {u v : Calibration.Window} {f : Fin 9 → Calibration.Window}
        {p : Form 9} {w : ℝ} {t : Option Penalty}
        (a : u.Contains w) (b : v.Contains (multiplier t))
        (e : ∀ k, (f k).Contains (p.row k)) :
        (RowBox.mk (u.times v) f).Holds (p.charge w t) := by
    cases t <;> exact ⟨a.mul b,e⟩

def debit (late : Bool) (j : Fin 10) : RowBox :=
    ⟨(lossWeight late j).times (lossInner late j),ratioBox late j⟩
def center (late : Bool) (i : Fin 11) : RowBox :=
    ⟨(meanDen late i).inv.times (bandInner late false i),centerBox late i⟩
def spread (late : Bool) (i : Fin 11) : RowBox :=
    ⟨(shapeDen late i).inv.times (bandInner late true i),spreadBox late i⟩

def tally {n : ℕ} (r : Fin n → RowBox) (j k : Fin 9) :=
    Window.total fun i => ((r i).charge.times ((r i).vector j)).times ((r i).vector k)

theorem tally_ok {n : ℕ} {r : Fin n → RowBox} {R : Fin n → Row 9}
        (v : ∀ i, (r i).Holds (R i)) (j k : Fin 9) :
        (tally r j k).Contains (gram R j k) :=
    Window.Contains.sum fun i => ((v i).1.mul ((v i).2 j)).mul ((v i).2 k)

def cell (late : Bool) (j k : Fin 9) :=
    (((tally (debit late) j k).plus (tally (center late) j k)).mag.plus
        (tally (spread late) j k).mag).hi

theorem entry_upper (h : zone late q) (e : Means (board late q))
        (v : (board late q).Secants X Y) (j k : Fin 9) :
        let C := coords late q
        entry (C.allSigned late X Y) (C.stdRow late (forms C late)) j k *
            10^18 ≤ cell late j k := by
    let C := coords late q
    have a (i) : (debit late i).Holds (C.debitRow late i) :=
        charge (loss_ok h i) (loss_inner late i) (ratio_ok h i)
    have b (i) : (center late i).Holds (C.centerRow late X Y i) :=
        charge (mean_weight h i) (band_inner late false i) (center_ok h e v i)
    have c (i) : (spread late i).Holds (C.stdRow late (forms C late) i) :=
        charge (shape_weight h i) (band_inner late true i) (spread_ok h e i)
    dsimp only
    rw [entry,gram,Fintype.sum_sum_type]
    exact (((tally_ok a j k).plus (tally_ok b j k)).mag.plus (tally_ok c j k).mag).2

/-- The coordinates are ordered by side, then by increasing distance
from the common center. The lower bounds on Q are in millionths. -/
def Qmin (late : Bool) : Fin 9 → ℤ :=
    if late then ![32543,23750000,1017000000,432500000000,2829000000000000,
        23750000,1017000000,432500000000,2829000000000000]
    else ![32543,23719981,1014105815,423444913518,2319329846342917,
        23719981,1014105815,423444913518,2319329846342917]

def witness (late : Bool) : Fin 9 → ℤ :=
    if late then ![620300000,27363000,1403000,11255,47,27363000,1403000,11255,47]
    else ![100000000000,4409397972,219380223,1369463,12120,
        4409397972,219380223,1369463,12120]

def rowTest (late : Bool) (j : Fin 9) := 0 < witness late j ∧
    100 * (∑ k, cell late j k * witness late k) < 83 * Qmin late j * 10^12 * witness late j

set_option maxHeartbeats 10000000 in
theorem check (late : Bool) : ∀ j, rowTest late j := by
    cases late <;> unfold rowTest <;> decide +kernel

theorem qmin_ok (h : zone late q) (j : Fin 9) :
        (Qmin late j : ℝ) ≤ (coords late q).Q j * 10^6 := by
    refine Grid.all_cols (m := 4)
        (p := fun j => (Qmin late j:ℝ) ≤ (coords late q).Q j * 10^6) ?_ ?_ j
    · dsimp only
      rw [coords,Board.Coordinates.Q,Grid.grouped_zero,Grid.axis_eq,Grid.axis_eq]
      cases late
      · change (32543:ℝ) ≤ ((wideGrid false q).middle true + (wideGrid false q).middle false)*10^6
        have z := (fixed_bounds h).center
        change (0.0325438048:ℝ) ≤ _ at z
        linarith only [z]
      change (32543:ℝ) ≤ ((wideGrid true q).middle true + (wideGrid true q).middle false)*10^6
      have z := (final_bounds h).center
      change (0.0325438702:ℝ) ≤ _ at z
      linarith only [z]
    intro l k
    dsimp only
    rw [coords,Board.Coordinates.Q,Grid.grouped_col,Grid.axis_eq]
    let g := wideGrid late q
    change (Qmin late (col l k):ℝ) ≤ g.rate l k * 10^6
    let m := Mark.mk false k.succ.castSucc true late
    obtain ⟨p,hp⟩ := sign_exists (midpoint q.toFirst)
    have a : (Mark.mk false k.succ.castSucc false late).Fits (g.b l k.succ) :=
        Mark.fit (nominal_span h (hp l) k.succ.castSucc)
    have b : m.Fits (g.e l k.succ) := by
        have z := physical_span h (hp l) k.succ.castSucc
        rw [physical_cast] at z
        exact Mark.fit z
    have d := (a.widen.between b (show min (g.b l k.succ) (g.e l k.succ) ∈
        uIcc (g.b l k.succ) (g.e l k.succ) from left_mem_Icc.mpr (min_le_max))).pdf.2
    have cost : (longCap late (outward (midpoint q.toFirst) l) k.succ).jump ≤ g.j l k.succ := by
        cases late
        · exact (fixed_ranges h l k.succ).2.2.2
        exact (final_ranges h l k.succ).2.2.2
    have t : 0 ≤ (Qmin late (col l k):ℝ) ∧
            (Qmin late (col l k):ℝ) * 25 * m.density.hi ≤
            (longCap late (outward (midpoint q.toFirst) l) k.succ).jump * 10^24 := by
        cases late <;> cases l <;> fin_cases k <;>
            norm_num [Qmin,m,col,longCap,Mark.density,Mark.face,Matrix.cons_val,
                Fin.castAdd,Fin.castLE,Fin.natAdd,Fin.castSucc,Fin.succ]
    rw [Grid.rate,remote,div_mul_eq_mul_div,le_div_iff₀ (sourcePDF_pos _)]
    linarith only [mul_le_mul_of_nonneg_left d t.1,t.2,cost]

theorem scaled (h : zone late q) (e : Means (board late q))
        (v : (board late q).Secants X Y) :
        let C := coords late q
        Scaled (C.allSigned late X Y) (C.stdRow late (forms C late)) C.Q
            (fun k => witness late k) := by
    intro C j
    have a (i) : (0:ℝ) < witness late i := by exact_mod_cast (check late i).1
    refine ⟨a j,?_⟩
    have t : (100:ℝ) * (∑ k, (cell late j k:ℝ)*witness late k) <
            83 * (Qmin late j:ℝ) * 10^12 * witness late j := by
        exact_mod_cast (check late j).2
    have s := Finset.sum_le_sum (s := Finset.univ) fun k _ =>
        mul_le_mul_of_nonneg_right (entry_upper h e v j k) (a k).le
    simp only [mul_right_comm _ ((10:ℝ)^18) (Int.cast _),← Finset.sum_mul] at s
    linarith only [t,s,mul_le_mul_of_nonneg_right (qmin_ok h j) (a j).le]

theorem fixed_matrices (h : fixedZone q) (e : Means (fixedBoard q)) :
        Matrices (coords false q) false 0 :=
    ⟨fun _ _ v => ⟨_,scaled (late := false) h e v⟩,by simp⟩

/-! On each side of the board, only one ratio and two bands see the
outside endpoint. Divide the signed displacement by the nominal mass
only in the ratio term. In both band terms this denominator cancels. -/

def linkAt (l : Bool) : Fin 10 := if l then 0 else 9
def rim (l : Bool) : Fin 11 := if l then 0 else 10
def prevBand (l : Bool) : Fin 11 := if l then 1 else 9
def endTile (q : Six) (l : Bool) := (board true q).tile (rim l)
def delta (q : Six) (l : Bool) := dq Endpoint.final.x (q.h l)
def extent (q : Six) (l : Bool) := |q.h l-Endpoint.final.x|

def tollAt (q : Six) (X Y : Vec 11) (l : Bool) :=
    let C := coords true q
    let f (i) := (C.centerRow true X Y i).extra + (C.stdRow true (forms C true) i).extra
    (C.debitRow true (linkAt l)).extra + f (rim l) + f (prevBand l)

theorem total_toll (h : finalZone q) (X Y : Vec 11) :
        let C := coords true q
        C.extra true (forms C true) X Y = tollAt q X Y false + tollAt q X Y true := by
    let C := coords true q
    let f (j) := (C.debitRow true j).extra
    let g (i) := (C.centerRow true X Y i).extra + (C.stdRow true (forms C true) i).extra
    have a (j : Fin 10) (m : j ∉ ({0,9} : Finset _)) : f j = 0 := by
        have p : j.val ≠ 0 ∧ j.val+1 ≠ 10 := by
            simp only [Finset.mem_insert,Finset.mem_singleton,Fin.ext_iff] at m
            change ¬ (j.val = 0 ∨ j.val = 9) at m
            omega
        have z := ratio_ext (geometry (late := true) h) C j fun _ => p
        have v : feeFactor true j = none := by
            rw [feeFactor,if_neg]
            exact fun u => Or.elim u.2 p.1 p.2
        simp [f,debitRow,v,Form.charge,Row.extra,z]
    have b (i : Fin 11) (m : i ∉ ({0,1,9,10} : Finset _)) : g i = 0 := by
        have p (u) : factor true u i = none := by
            simp only [Finset.mem_insert,Finset.mem_singleton,Fin.ext_iff] at m
            change ¬ (i.val = 0 ∨ i.val = 1 ∨ i.val = 9 ∨ i.val = 10) at m
            simp only [factor,endBand,if_true,Fin.ext_iff,Fin.val_last,Fin.val_zero]
            split_ifs <;> first | rfl | omega
        have z := center_ext (geometry (late := true) h) C X Y i (p false)
        have y := shape_ext (geometry (late := true) h) C i (p true)
        simp [g,centerRow,stdRow,p,Form.charge,Row.extra,z,y]
    dsimp only
    rw [extra,Fintype.sum_sum_type,add_assoc]
    change (∑ j, f j) + ((∑ i, (C.centerRow true X Y i).extra) +
        ∑ i, (C.stdRow true (forms C true) i).extra) = _
    rw [← Finset.sum_add_distrib]
    change (∑ j, f j) + (∑ i, g i) = (f 9 + g 10 + g 9) + (f 0 + g 0 + g 1)
    rw [← Finset.sum_subset (Finset.subset_univ _) (fun j _ => a j),
        ← Finset.sum_subset (Finset.subset_univ _) (fun i _ => b i),
        Finset.sum_pair (by decide),Finset.sum_insert (by decide),
        Finset.sum_insert (by decide),Finset.sum_pair (by decide)]
    ring

theorem end_ratio (h : finalZone q) (l : Bool) :
        let C := coords true q
        (C.ratioRow (linkAt l)).ext = delta q l / (endTile q l).P.m ∧
        (C.amountRow (linkAt l)).ext = delta q l := by
    let C := coords true q
    have a : (board true q).changeL 0 = -delta q true := by
        rw [show board true q = movingBoard q from rfl,Board.changeL,Calibration.left q h]
        exact dq_flip _ _
    have b : (board true q).changeR 10 = delta q false := by
        change dq (((movingBoard q).tile (Fin.last 10)).P.b) (q.h false) = _
        rw [Calibration.right q h]
        rfl
    have t : (C.ratioRow (linkAt l)).ext = delta q l / (endTile q l).P.m := by
        cases l
        · change 1/(endTile q false).P.m * ((board true q).changeR 10 - 0) -
              1/((board true q).tile 9).P.m * (0-0) = _
          rw [b]
          ring
        change 1/(endTile q true).P.m * (0-(board true q).changeL 0) -
            1/((board true q).tile 1).P.m * (0-0) = _
        rw [a]
        ring
    have f : ((board true q).link (linkAt l)).B = endTile q l := by cases l <;> rfl
    refine ⟨t,?_⟩
    change ((board true q).link (linkAt l)).B.P.m * (C.ratioRow (linkAt l)).ext = _
    rw [f,t]
    exact mul_div_cancel₀ _ ((geometry (late := true) h).nominal (rim l)).pos.ne'

def offset (q : Six) (X Y : Vec 11) (l : Bool) :=
    let I := endTile q l
    (avg (Shape.Q I.P.a I.P.b) - (if l then X (rim l) else Y (rim l)))/25

def outerAllowance (q : Six) (l : Bool) :=
    let I := endTile q l
    allowanceAt l (start true q (rim l)) (stop true q (rim l)) I.c I.e

theorem form_ext (h : finalZone q) (l : Bool) :
        (forms (coords true q) true (rim l)).ext = outerAllowance q l ∧
        (forms (coords true q) true (prevBand l)).ext = 0 := by
    have r (i : Fin 11) (p : i.val ≠ 0) (u : i.val ≠ 10) :
            (forms (coords true q) true i).ext = 0 := by
        have a : i ≠ 0 := fun v => p (congrArg Fin.val v)
        have b : i ≠ 10 := fun v => u (congrArg Fin.val v)
        have x := left_ext (geometry (late := true) h) (coords true q) i fun _ => p
        have y := right_ext (geometry (late := true) h) (coords true q) i fun _ => u
        simp [forms,a,b,passage,Form.plus,Form.scale,Form.bias,Form.mag,x,y]
    refine ⟨?_,r _ (by cases l <;> decide) (by cases l <;> decide)⟩
    have z := left_ext (geometry (late := true) h) (coords true q) 10 (by decide)
    have w := right_ext (geometry (late := true) h) (coords true q) 0 (by decide)
    cases l
    · change (forms (coords true q) true (Fin.last 10)).ext =
          allowanceAt false ((board true q).tile (Fin.last 10)).c
            ((board true q).tile (Fin.last 10)).P.b ((board true q).tile (Fin.last 10)).c
            ((board true q).tile (Fin.last 10)).e
      simp [forms,passage,Form.plus,Form.scale,Form.bias,Form.mag,z]
    change (forms (coords true q) true 0).ext =
        allowanceAt true ((board true q).tile 0).P.a ((board true q).tile 0).e
            ((board true q).tile 0).c ((board true q).tile 0).e
    simp [forms,passage,Form.plus,Form.scale,Form.bias,Form.mag,w]

def neighbor (l : Bool) : Fin 10 := if l then 1 else 8

theorem charges_ext (h : finalZone q) (l : Bool) (X Y : Vec 11) :
        let C := coords true q
        let J := (board true q).link (linkAt l)
        let d := delta q l
        (C.meanRow X Y (rim l)).ext = (avg J.hB + offset q X Y l)*d ∧
        (C.meanRow X Y (prevBand l)).ext = avg J.hA*d ∧
        (C.shapeRow (forms C true (rim l)) (rim l)).ext =
            0.0019*|d|+outerAllowance q l/25 ∧
        (C.shapeRow (forms C true (prevBand l)) (prevBand l)).ext = 0.0235*|d| := by
    let C := coords true q
    let P := board true q
    let J (l) := P.link (linkAt l)
    let m (l) := avg (Shape.Q (endTile q l).P.a (endTile q l).P.b)
    have z : (C.amountRow (neighbor l)).ext = 0 := by
        have v := ratio_ext (geometry (late := true) h) C (neighbor l) (by cases l <;> decide)
        simp [amountRow,Form.scale,v]
    have k : (C.amountRow (linkAt l)).ext = delta q l := (end_ratio h l).2
    obtain ⟨u,v⟩ := form_ext h l
    dsimp only
    refine ⟨?_,?_,?_,?_⟩
    · cases l
      · have b : P.changeR 10 = delta q false := by
            change dq (((movingBoard q).tile (Fin.last 10)).P.b) (q.h false) = _
            rw [Calibration.right q h]
            rfl
        change avg (J false).hB*(C.amountRow (linkAt false)).ext + avg (P.right 10).H * 0 -
            1/25*((m false-X 10)*0+(Y 10-m false)*P.changeR 10) =
            (avg (J false).hB + (m false-Y 10)/25)*delta q false
        rw [k,b]
        ring
      have a : P.changeL 0 = -delta q true := by
          change (board true q).changeL 0 = _
          rw [show board true q = movingBoard q from rfl,Board.changeL,Calibration.left q h]
          exact dq_flip _ _
      change avg (P.left 0).H*0 + avg (J true).hB*(C.amountRow (linkAt true)).ext -
          1/25*((m true-X 0)*P.changeL 0+(Y 0-m true)*0) =
          (avg (J true).hB + (m true-X 0)/25)*delta q true
      rw [k,a]
      ring
    · let i := prevBand l
      have x := left_ext (geometry (late := true) h) C i (by cases l <;> decide)
      have y := right_ext (geometry (late := true) h) C i (by cases l <;> decide)
      simp only [meanRow,Form.sub,Form.plus,Form.scale,show prevBand l = i from rfl,
          show coords true q = C from rfl,x,y,mul_zero,add_zero,sub_zero]
      cases l
      · change avg (P.left 9).H*(C.amountRow (neighbor false)).ext +
            avg (J false).hA*(C.amountRow (linkAt false)).ext = _
        rw [z,k,mul_zero,zero_add]
      change avg (J true).hA*(C.amountRow (linkAt true)).ext +
          avg (P.right 1).H*(C.amountRow (neighbor true)).ext = _
      rw [z,k,mul_zero,add_zero]
    · simp only [shapeRow,Form.plus,Form.mag,Form.scale,u]
      cases l
      · change 0.0019 * |(C.amountRow (linkAt false)).ext| + (P.right 10).dev*|0| +
            1/25*outerAllowance q false = _
        rw [k,abs_zero]
        ring
      change (P.left 0).dev*|0| + 0.0019*|(C.amountRow (linkAt true)).ext| +
          1/25*outerAllowance q true = _
      rw [k,abs_zero]
      ring
    simp only [shapeRow,Form.plus,Form.mag,Form.scale,v,mul_zero,add_zero]
    cases l
    · change (P.left 9).dev*|(C.amountRow (neighbor false)).ext| +
          0.0235*|(C.amountRow (linkAt false)).ext| = _
      rw [z,k,abs_zero,mul_zero,zero_add]
    change 0.0235*|(C.amountRow (linkAt true)).ext| +
        (P.right 1).dev*|(C.amountRow (neighbor true)).ext| = _
    rw [z,k,abs_zero,mul_zero,add_zero]

theorem high {w : Calibration.Window} {x : ℝ} (h : w.Contains x) (u : ℤ)
        (p : w.hi ≤ u) : x * 10^18 ≤ (u:ℝ) :=
    h.2.trans (by exact_mod_cast p)

theorem low {w : Calibration.Window} {x : ℝ} (h : w.Contains x) (u : ℤ)
        (p : u ≤ w.lo) : (u:ℝ) ≤ x * 10^18 :=
    le_trans (by exact_mod_cast p) h.1

theorem outer_mass (h : finalZone q) (l : Bool) :
        7.6e-11 ≤ (endTile q l).m := by
    have k := low (actual_ok (late := true) h (rim l)) 76000000 (by cases l <;> decide +kernel)
    unfold endTile
    norm_num at k
    linarith only [k]

theorem offset_bound (h : finalZone q) (v : (board true q).Secants X Y) (l : Bool) :
        |offset q X Y l| ≤ 10.4/25 := by
    obtain ⟨a,b,c,d⟩ := endpoints (late := true) h (rim l)
    let i := rim l
    let s := if l then (edgeAt true true i.castSucc).location
        else (edgeAt true true i.succ).location
    have z : s.Contains (if l then X i else Y i) := by
        unfold s
        split
        · exact (a.widen.between c (v i).1).loc
        exact (b.widen.between d (v i).2).loc
    have k := high ((mean_ok (late := true) h i).diff z).mag 10400000000000000000
        (by unfold s i; cases l <;> decide +kernel)
    norm_num at k
    unfold offset endTile
    rw [abs_div,abs_of_pos (by norm_num : (0:ℝ) < 25)]
    dsimp only [i] at k
    linarith only [k]

theorem exterior_tail (h : finalZone q) (l : Bool) : delta q l ≤ 1e-13 := by
    have a : InSpan .m5 Endpoint.final.x := by norm_num [InSpan,Calibration.span,Endpoint.final]
    have b : InSpan .moving5 (q.h l) := by
        have k := h.2.2 l
        norm_num [InSpan,Calibration.span]
        constructor <;> linarith [k.1,k.2]
    have u := high (prob_contains a) 338 (by decide)
    have z := low (prob_contains b) 13 (by decide)
    rw [delta,dq,F_tail,F_tail,survival_eq,survival_eq]
    norm_num at u z
    linarith only [u,z]

theorem allowance_bound (h : finalZone q) (l : Bool) :
        (outerAllowance q l)^2 ≤ (endTile q l).m * 0.72 * |delta q l| * extent q l := by
    let I := endTile q l
    let a := start true q (rim l)
    let b := stop true q (rim l)
    let m := min (mass a b) I.m
    let s := min (Cal.span l a b) (Cal.span l I.c I.e)
    have foot : edge l a b = outward Endpoint.final.x l := by
        cases l
        · exact Calibration.right q h
        exact Calibration.left q h
    have endp : edge l I.c I.e = outward (q.h l) l := by cases l <;> rfl
    have d : |Cal.portion l a b I.c I.e| = |delta q l| := by
        rw [Cal.portion,foot,endp,delta]
        cases l
        · rfl
        simp only [outward,if_true,dq_flip,abs_neg]
    have t : |distance l a b I.c I.e| = extent q l := by
        rw [distance,endp,foot,extent]
        cases l
        · rfl
        simp only [outward,if_true,neg_sub_neg,abs_sub_comm]
    have mpos : 7.6e-11 ≤ I.m := outer_mass h l
    have mass_diff : I.m - mass a b = delta q l := by
        have z := mass_change (leg (late := true) h (rim l)).1
            ((geometry (late := true) h).actual (rim l))
        change I.m - mass a b = dq b I.e - dq a I.c at z
        rw [z]
        cases l
        · change dq (edge false a b) (edge false I.c I.e) - dq I.c I.c = _
          rw [foot,endp,show dq I.c I.c = 0 by simp [dq],sub_zero]
          rfl
        change dq I.e I.e - dq (edge true a b) (edge true I.c I.e) = _
        rw [foot,endp,show dq I.e I.e = 0 by simp [dq]]
        simp only [outward,if_true,dq_flip,zero_sub,neg_neg,delta]
    have mb : I.m ≤ 1.005*m := by
        unfold m
        rw [mul_min_of_nonneg _ _ (by norm_num : (0:ℝ) ≤ 1.005)]
        exact le_min (by linarith only [mass_diff,mpos,exterior_tail h l])
            (by linarith only [mpos])
    have sb : 71 ≤ s := by
        have y : InSpan .moving4 (q.y l) := by
            obtain ⟨p,hp⟩ := sign_exists (midpoint q.toFirst)
            exact moving_span h (hp l) 4
        norm_num [InSpan,Calibration.span] at y
        have z := (h.2.2 l).1
        unfold s
        cases l
        · change 71 ≤ min (q.y false + edge false a b) (q.y false + q.h false)
          rw [foot]
          norm_num [outward,Endpoint.final]
          constructor <;> linarith only [y.1,z]
        change 71 ≤ min (-(edge true a b + -q.y true)) (-(-q.h true + -q.y true))
        rw [foot]
        norm_num [outward,Endpoint.final]
        constructor <;> linarith only [y.1,z]
    have mp : 0 < m := by linarith only [mpos,mb]
    have sp : 0 < s := by linarith only [sb]
    have n : 0 < I.m := by linarith only [mpos]
    have u : 0 ≤ extraRate l a b I.c I.e := div_nonneg (by positivity) (mul_pos mp sp).le
    have r : extraRate l a b I.c I.e ≤ 0.72 := by
        change I.m*50 / (m*s) ≤ 0.72
        rw [div_le_iff₀ (mul_pos mp sp)]
        linarith only [mb,mul_le_mul_of_nonneg_left sb mp.le,mp]
    change Real.sqrt (I.m*extraRate l a b I.c I.e*|Cal.portion l a b I.c I.e| *
        |distance l a b I.c I.e|)^2 ≤ I.m*0.72*|delta q l| * extent q l
    rw [d,t,Real.sq_sqrt (by unfold extent; positivity)]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left r n.le) (abs_nonneg _)) (abs_nonneg _)

theorem endpoint_budget {w p n m a b o d r z : ℝ}
        (hw : w ≤ 5e-12) (hp : 8e-11 ≤ p) (hn : 7.6e-11 ≤ n) (hm : 6e-7 ≤ m)
        (ha : |a| ≤ 0.173) (hb : |b| ≤ 0.043) (ho : |o| ≤ 10.4/25)
        (hr : r^2 ≤ n*0.72*|d| * z) (hz : 0 ≤ z) :
        w * 13.5 * (d/p)^2 +
        (1/(0.028*n)*3.86*((b+o)*d)^2 + 1/(0.5*n)*1.8*(0.0019*|d| + r/25)^2) +
        (1/(0.038*m)*21*(a*d)^2 + 1/(0.5*m)*21*(0.0235*|d|)^2) ≤
        5e11*d^2 + 0.0045*z*|d| := by
    have P : 0 < p := by linarith only [hp]
    have N : 0 < n := by linarith only [hn]
    have M : 0 < m := by linarith only [hm]
    have pay : w * 13.5 * (d/p)^2 ≤ 2e10*d^2 := by
        rw [div_pow,← mul_div_assoc,div_le_iff₀ (by positivity)]
        have k := pow_le_pow_left₀ (by norm_num) hp 2
        linarith only [mul_le_mul_of_nonneg_right hw (sq_nonneg d),
            mul_le_mul_of_nonneg_right k (sq_nonneg d),sq_nonneg d]
    have center : 1/(0.028*n)*3.86*((b+o)*d)^2 ≤ 4e11*d^2 := by
        have u := pow_le_pow_left₀ (abs_nonneg _) ((abs_add_le b o).trans (add_le_add hb ho)) 2
        rw [sq_abs] at u
        rw [div_mul_eq_mul_div,div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
        linarith only [mul_le_mul_of_nonneg_right u (sq_nonneg d),
            mul_le_mul_of_nonneg_right hn (sq_nonneg d),sq_nonneg d]
    have prev : 1/(0.038*m)*21*(a*d)^2 ≤ 1e8*d^2 := by
        have u := pow_le_pow_left₀ (abs_nonneg _) ha 2
        rw [sq_abs] at u
        rw [div_mul_eq_mul_div,div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
        linarith only [mul_le_mul_of_nonneg_right u (sq_nonneg d),
            mul_le_mul_of_nonneg_right hm (sq_nonneg d),sq_nonneg d]
    have std : 1/(0.5*m)*21*(0.0235*|d|)^2 ≤ 1e5*d^2 := by
        rw [mul_pow,sq_abs,div_mul_eq_mul_div,div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
        linarith only [mul_le_mul_of_nonneg_right hm (sq_nonneg d),sq_nonneg d]
    have last : 1/(0.5*n)*1.8*(0.0019*|d| + r/25)^2 ≤
            1e7*d^2 + 0.0045*z*|d| := by
        have k : (0.0019*|d| + r/25)^2 ≤ 21*0.0019^2*d^2 + 1.05*(r/25)^2 := by
            linarith only [sq_nonneg (20*0.0019*|d| - r/25),sq_abs d]
        rw [div_mul_eq_mul_div,div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
        linarith only [k,hr,mul_le_mul_of_nonneg_right hn (sq_nonneg d),
            mul_nonneg (mul_nonneg N.le (abs_nonneg d)) hz,sq_nonneg d]
    linarith only [pay,center,prev,std,last,sq_nonneg d]

theorem toll_bound (h : finalZone q) (e : Means (board true q))
        (v : (board true q).Secants X Y) (l : Bool) :
        tollAt q X Y l ≤ Endpoint.final.penalty (q.h l) := by
    let C := coords true q
    let J := (board true q).link (linkAt l)
    let I := endTile q l
    let m := ((board true q).tile (prevBand l)).m
    have a : |avg J.hA| ≤ 0.173 := by
        have u := (e (linkAt l)).1
        have k : J.sign * avg J.hA ∈ Icc (0.15:ℝ) 0.173 := by cases l <;> exact u
        have z : |J.sign| = 1 := by unfold Link.sign; split <;> norm_num
        rw [← one_mul |avg J.hA|,← z,← abs_mul,abs_of_nonneg (by linarith [k.1])]
        exact k.2
    have b : |avg J.hB| ≤ 0.043 := by
        have u := (e (linkAt l)).2
        have k : J.sign * avg J.hB ∈ Icc (-0.043:ℝ) (-0.026) := by cases l <;> exact u
        have z : |J.sign| = 1 := by unfold Link.sign; split <;> norm_num
        rw [← one_mul |avg J.hB|,← z,← abs_mul,abs_of_nonpos (by linarith [k.2])]
        linarith only [k.1]
    have w : J.weight ≤ 5e-12 := by
        have u := high (loss_ok (late := true) h (linkAt l)) 5000000 (by cases l <;> decide +kernel)
        norm_num at u
        unfold J
        linarith only [u]
    have p : 8e-11 ≤ I.P.m := by
        have u := low (nominal_ok (late := true) h (rim l)) 80000000 (by cases l <;> decide +kernel)
        norm_num at u
        unfold I endTile
        linarith only [u]
    have t : 6e-7 ≤ m := by
        have u := low (actual_ok (late := true) h (prevBand l)) 600000000000
            (by cases l <;> decide +kernel)
        norm_num at u
        unfold m
        linarith only [u]
    have y := endpoint_budget w p (outer_mass h l) t a b (offset_bound h v l)
        (allowance_bound h l) (abs_nonneg _)
    let L := rim l
    let R := prevBand l
    let T := forms C true
    have k : tollAt q X Y l =
            J.weight*13.5*(C.ratioRow (linkAt l)).ext^2 +
            (1/(0.028*I.m)*3.86*(C.meanRow X Y L).ext^2 +
             1/(0.5*I.m)*1.8*(C.shapeRow (T L) L).ext^2) +
            (1/(0.038*m)*21*(C.meanRow X Y R).ext^2 +
             1/(0.5*m)*21*(C.shapeRow (T R) R).ext^2) := by
        cases l <;> rfl
    obtain ⟨za,zb,zc,zd⟩ := charges_ext h l X Y
    dsimp only [L,R,T,C] at k
    rw [k,(end_ratio h l).1,za,zb,zc,zd]
    exact y

theorem matrices (h : finalZone q) (e : Means (board true q)) :
        Matrices (coords true q) true (Board.endCost Endpoint.final q.h) := by
    refine ⟨fun X Y v => ⟨_,scaled (late := true) h e v⟩,?_⟩
    intro _ X Y v
    rw [total_toll h X Y]
    exact add_le_add (toll_bound h e v false) (toll_bound h e v true)

end


end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Long

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric

open Cal

noncomputable section

theorem fixed_of_bounds
        (z : ∀ q, fixedZone q →
            Trial (m := 4) (fixedBoard q) 2e-12 (fixedFloor + 1.06e-7*(midpoint q.toFirst)^2))
        (s : ∀ q, fixedZone q → Long.Means (fixedBoard q)) :
        ∀ q, fixedZone q →
            Numeric (fixedBoard q) fixedWeights (fixedDelta q) 9 false 2e-12
                (fixedFloor + 1.06e-7*(midpoint q.toFirst)^2) 0 :=
    fun q h => (fixed_prepared q h).numeric (z q h) (fun _ => rfl)
        (Long.fixed_matrices h (s q h))

theorem final_of_bounds
        (z : ∀ q, finalZone q →
            Trial (m := 4) (movingBoard q) 3e-14 (finalBase + 1.06e-7*(midpoint q.toFirst)^2)) :
        ∀ q, finalZone q →
            Numeric (movingBoard q) finalWeights (finalDelta q) 9 true 3e-14
                (finalBase + 1.06e-7*(midpoint q.toFirst)^2) (Board.endCost Endpoint.final q.h) :=
    fun q h => (final_prepared q h).numeric (z q h) (by simp)
        (Long.matrices h fun j =>
            ⟨CalLinksFinal.final_avgA q h j,CalLinksFinal.final_avgB q h j⟩)

end

end Witsenhausen.Anchor.Discharge.CalSheetNumeric

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Observation

open Cal Frozen MeasureTheory ProbabilityTheory Set

noncomputable section

theorem error_budget {K : ℝ} (c : 0 < K) (C : K ≤ 25000) :
        aliasLoss (0.29/(1/40)) K + unpaid (1/40) (reach 800 (1/40) 5.1) K ≤ 1e-26 := by
    have a : aliasRatio (0.29/(1/40)) ≤ 1e-31 := by
        rw [aliasRatio,neg_mul,neg_mul]
        refine (decays 72 ?_).trans (by norm_num)
        norm_num
        linarith [Real.pi_gt_d2]
    have d : aliasLoss (0.29/(1/40)) K ≤ 6e-27 := by
        rw [aliasLoss,inv_mul_le_iff₀ (by linarith only [a])]
        linarith only [a,mul_le_mul_of_nonneg_right a c.le,C]
    have t : Frozen.ratio (1/40) 14.9 ≤ 0.8 := by
        rw [Frozen.ratio,Real.exp_neg,inv_le_iff_one_le_mul₀ (Real.exp_pos _)]
        linarith only [Real.add_one_le_exp (14.9*(1/40))]
    have s : unpaid (1/40) 14.9 K ≤ 1e-37 := by
        rw [unpaid,inv_mul_le_iff₀ (by linarith only [t])]
        linarith only [t,mul_le_mul C (gaussian_end (g := 14.9) (by norm_num))
            (phi_pos _).le (by norm_num)]
    rw [show reach 800 (1/40) 5.1 = 14.9 by norm_num [reach]]
    linarith only [s,d]

/-- Translating each adjacent pair to its own midpoint permits a mesh
of pitch 1/40. The tails start at least fourteen standard deviations
beyond the support. -/
theorem rule : GridTest 800 (1/40) 5.1 0.29 1e-26 := by
    have w : Width 5.1 0.29 := ⟨by norm_num,by linarith [Real.pi_gt_three]⟩
    have c := w.factor_pos (by norm_num)
    have C : factor 5.1 0.29 ≤ 1100 := by
        have u : 1+1/Real.cos (5.1*0.29) ≤ 21 := by
            rw [← le_sub_iff_add_le',div_le_iff₀ (w.beam (by norm_num))]
            linarith only [beam_bound (by norm_num) w (by norm_num)]
        have e : Real.exp (0.29^2/2) ≤ 2 := by exp_bound
        unfold Frozen.factor
        linarith only [mul_le_mul e u (by have := w.beam (by norm_num); positivity)
            (by norm_num)]
    exact ⟨by norm_num,w,by norm_num [reach],error_budget c (by linarith only [C])⟩

variable {A : Cloud} {p q : Curve} {l r : ℝ}

theorem integral (h : A.Within l r) : A.D = ∫ x, valueAt A x := by
    rw [Cloud.D,(h.charge_integral h.bounded_predict).2,Lateral.Budget.normal]
    refine integral_congr_ae (.of_forall fun y => ?_)
    dsimp only
    rw [← at_best,Cloud.charge_eq,← integral_const_mul,payment]
    refine integral_congr_ae (.of_forall fun x => ?_)
    rw [square,phi_tilt]
    ring

def sampleCost (A : Cloud) (c : ℝ) := Frozen.grid 800 (1/40) (valueAt (A.rebase c))

theorem recentered (h : A.Within l r) (m : A.mass ≤ 1) (s : r-l ≤ 10.2) :
        Bounded (A.rebase ((l+r)/2)) 5.1 := by
    refine ⟨by norm_num,by rwa [Cloud.mass_rebase],(h.rebase _).bound.mono fun t ht => ?_⟩
    rw [abs_le]
    constructor <;> linarith [ht.1,ht.2]

theorem error (h : A.Within l r) (m : A.mass ≤ 1) (s : r-l ≤ 10.2) :
        |sampleCost A ((l+r)/2) - A.D| ≤ 1e-26 := by
    let c := (l+r)/2
    have b := recentered h m s
    rw [abs_sub_comm,← h.D_rebase c,integral (h.rebase c)]
    exact rule.exact_bound b

def alone (p : Curve) := p.m * Rbar p.signal (solo p.signal)
def joined (p q : Curve) := joint p.m q.m p.signal q.signal
def soloCost (p : Curve) (h : p.Test) := sampleCost (h.arc.law h.pos) ((p.low+p.high)/2)
def pairCost (p q : Curve) (h : p.Test) (k : q.Test) :=
    sampleCost ((h.arc.law h.pos).merge (k.arc.law k.pos)) ((p.low+q.high)/2)

theorem solo_mass (h : p.Test) : (h.arc.law h.pos).mass ≤ 1 := by
    rw [h.arc.mass]
    exact (measureReal_mono (subset_univ _)).trans_eq (by simp)

theorem pair_mass (h : p.Test) (k : q.Test) (eq : p.b = q.a) :
        ((h.arc.law h.pos).merge (k.arc.law k.pos)).mass ≤ 1 := by
    rw [Cloud.mass,Cloud.merge]
    simp only [measureReal_def,Measure.add_apply,ENNReal.toReal_add
        (measure_ne_top _ _) (measure_ne_top _ _)]
    change (h.arc.law h.pos).mass + (k.arc.law k.pos).mass ≤ 1
    rw [h.arc.mass,k.arc.mass,Curve.m,Curve.m,Shape.mass,Shape.mass,eq,
        ← measureReal_union (Set.Ioo_disjoint_Ioo.mpr
            ((min_le_left _ _).trans (le_max_right _ _))) measurableSet_Ioo]
    exact (measureReal_mono (subset_univ _)).trans_eq (by simp)

theorem support (h : p.Test) (k : q.Test) (sep : p.high ≤ q.low) :
        ((h.arc.law h.pos).merge (k.arc.law k.pos)).Within p.low q.high := by
    have a := h.arc.within h.pos
    have b := k.arc.within k.pos
    exact (a.enlarge le_rfl (sep.trans b.lt)).join (b.enlarge (a.lt.trans sep) le_rfl)

theorem single (h : p.Test) : |soloCost p h - alone p| ≤ 1e-26 := by
    rw [alone,← h.arc.single_D h.pos]
    exact error (h.arc.within h.pos) (solo_mass h) (by linarith [h.width])

theorem paired (h : p.Test) (k : q.Test) (eq : p.b = q.a)
        (sep : p.high ≤ q.low) (size : q.high-p.low ≤ 10.2) :
        |pairCost p q h k - joined p q| ≤ 1e-26 := by
    rw [joined,← h.arc.joint_D k.arc h.pos k.pos]
    exact error (support h k sep) (pair_mass h k eq) size

def neighbor (p q : Curve) := p.high ≤ q.low ∧ q.high-p.low ≤ 10.2

theorem adjacent {J : Link} (b : Calibration.LinkBox J)
        (t : Calibration.LinkTilt J) (c : J.rates.cap ≤ 3/8) :
        neighbor J.L.P J.R.P := by
    have m : |J.c*J.t| ≤ 0.075 := by
        have a : |J.c| = 0.2 := by
            unfold Link.c Link.sign
            split <;> norm_num
        rw [abs_mul,a]
        linarith only [le_trans t c]
    have z {k : Bool} {M N x y u v : ℝ} (h : Cal.Range k M N x y u v) :
            5 ≤ u-y ∧ v-x ≤ 10 := by
        cases k
        · change Cloud.Rates M N x y u v at h
          exact ⟨by linarith only [h.gap],h.span⟩
        change Cloud.Outer.Box M N x y u v at h
        constructor <;> linarith only [h.gap,h.span]
    unfold Calibration.LinkBox Oriented at b
    unfold neighbor
    by_cases r : J.rev = true <;>
        simp only [Link.A,Link.B,r,Bool.false_eq_true,if_true,if_false,neg_mul] at b <;>
        constructor <;> linarith only [(z b).1,(z b).2,abs_le.mp m]

variable {n : ℕ} {P : Board n}

def movement (p : Curve) := p.m * walk p.a p.b p.signal

def total (P : Board n) (single : Fin (n+1) → ℝ) (joint : Fin n → ℝ) :=
    (∑ i, movement (P.tile i).P) + (single 0 + single (Fin.last n) + ∑ j, joint j) -
        ∑ i, single i

theorem exact_total (h : ∀ i, (P.tile i).P.Test) :
        (∑ i, P.initial i) = total P (fun i => alone (P.tile i).P)
            (fun j => joined (P.tile j.castSucc).P (P.tile j.succ).P) := by
    let bill (i : Fin (n+1)) (s : Cal.Slot) :=
        (P.tile i).P.m * Rbar (P.tile i).P.signal s.model
    have left (i) : Moderate (P.left i).model := by
        refine Fin.cases (h 0).arc.solo_mod (fun j => ?_) i
        rw [Board.left_succ]
        exact (P.link j).moderate (h _) (h _)
    have right (i) : Moderate (P.right i).model := by
        refine Fin.lastCases ?_ (fun j => ?_) i
        · rw [Board.right_last]
          exact (h _).arc.solo_mod
        rw [Board.right_cast]
        exact (P.link j).moderate (h _) (h _)
    have tile (i) : P.initial i = movement (P.tile i).P +
            (bill i (P.left i) + bill i (P.right i)) - alone (P.tile i).P := by
        have f := (h i).arc.small
        have a := small_risk f (left i)
        have b := small_risk f (right i)
        have d := small_risk f (h i).arc.solo_mod
        simp only [Board.initial,Cal.price,Board.risk,movement,bill,alone,Rbar,Curve.m]
        unfold riskTotal
        rw [avg_sub (a.add b) d,avg_add a b]
        ring
    have link (j : Fin n) : bill j.castSucc (P.right j.castSucc) + bill j.succ (P.left j.succ) =
            joined (P.tile j.castSucc).P (P.tile j.succ).P := by
        rw [Board.right_cast,Board.left_succ]
        simp only [bill,Cal.Slot.model,joined,joint,Link.model,Link.A,Link.B]
        split
        · rw [fit_comm]
          rfl
        rfl
    simp_rw [tile]
    rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.sum_add_distrib,adjacent_sum
        (fun i => bill i (P.left i)) (fun i => bill i (P.right i))]
    simp only [link,Board.left_zero,Board.right_last]
    rfl

def estimate (P : Board n) (h : ∀ i, (P.tile i).P.Test) :=
    total P (fun i => soloCost _ (h i))
        (fun j => pairCost _ _ (h j.castSucc) (h j.succ))

theorem sum_error {N : ℕ} {u v : Fin N → ℝ} {δ : ℝ} (e : ∀ i, |u i - v i| ≤ δ) :
        |(∑ i, u i) - ∑ i, v i| ≤ N * δ := by
    rw [← Finset.sum_sub_distrib]
    exact (Finset.abs_sum_le_sum_abs _ _).trans
        ((Finset.sum_le_sum fun i _ => e i).trans_eq (by simp))

theorem cost (h : ∀ i, (P.tile i).P.Test) (hn : n ≤ 10)
        (eq : ∀ j : Fin n, (P.tile j.castSucc).P.b = (P.tile j.succ).P.a)
        (sep : ∀ j : Fin n, neighbor (P.tile j.castSucc).P (P.tile j.succ).P) :
        |estimate P h - ∑ i, P.initial i| ≤ 2.3e-25 := by
    rw [exact_total h,estimate,total,total]
    have u (i) := single (h i)
    have v (j : Fin n) := paired (h _) (h _) (eq j) (sep j).1 (sep j).2
    have a := abs_le.mp (sum_error u)
    have b := abs_le.mp (sum_error v)
    have t : (n:ℝ) ≤ 10 := by exact_mod_cast hn
    push_cast at a
    rw [abs_le]
    constructor <;> linarith only [a,b,t,abs_le.mp (u 0),abs_le.mp (u (Fin.last n))]

theorem long_cap (b : Bool) (i : Fin 5) : (Calibration.rates b i).cap ≤ 3/8 := by
    rw [Calibration.rate_cap]
    cases b <;> fin_cases i <;> norm_num [Calibration.cap,Matrix.cons_val]

/-! Use the very same observation sites for the endpoint risks. For a
single action the Gaussian envelope is the density of a point mass,
so the truncation estimate does not involve a ratio of small densities. -/

def posterior (A : Cloud) (z : ℂ) := Frozen.moment A 1 z / Frozen.moment A 0 z

theorem posterior_real (x : ℝ) : posterior A x = ↑(A.predict x) := by
    have n : (phi x:ℂ) * Frozen.moment A 1 x = ↑(A.num x) := by
        simpa only [pow_one] using real_moment A 1 x
    have d : (phi x:ℂ) * Frozen.moment A 0 x = ↑(A.den x) := by
        simpa only [pow_zero,one_mul,Cloud.raw,Cloud.den] using real_moment A 0 x
    rw [posterior,Cloud.predict,Complex.ofReal_div,← n,← d,
        mul_div_mul_left _ _ (Complex.ofReal_ne_zero.mpr (phi_pos x).ne')]

variable {u : ℝ}

theorem posterior_bound (cap : Bounded A 5.1) (hu : |u| ≤ 5.1)
        {z : ℂ} (h : |z.im| ≤ 0.29) : ‖posterior A z - u‖ ≤ 110 := by
    have p : ‖posterior A z‖ ≤ 102 := by
        rw [posterior,norm_div,div_le_iff₀ (cap.positive rule.strip h)]
        have a := cap.upper 1 z
        rw [pow_one] at a
        have b := mul_le_mul_of_nonneg_right (beam_bound cap.width rule.strip (by norm_num))
            (laplace_pos A z.re).le
        linarith only [a,b,cap.lower rule.strip h]
    refine (norm_sub_le _ _).trans ?_
    rw [Complex.norm_real,Real.norm_eq_abs]
    linarith only [hu,p]

def lossAt (A : Cloud) (u x : ℝ) := phi (x-u) * (A.predict x - u)^2

def pitch : ℝ := 1/40

def extensionAt (A : Cloud) (u : ℝ) (z : ℂ) :=
    let v := (pitch:ℂ)*z
    (pitch:ℂ) * (((phi 0:ℂ)*Complex.exp (-((v-u)^2/2))) * (posterior A v-u)^2)

theorem on_axis (x : ℝ) :
        line (extensionAt A u) 0 x = ↑(pitch * lossAt A u (pitch*x)) := by
    simp only [Frozen.line,extensionAt,Complex.ofReal_zero,zero_mul,add_zero,
        ← Complex.ofReal_mul,posterior_real]
    rw [lossAt,phi_exp (pitch*x-u)]
    push_cast
    rfl

def atom (u : ℝ) := Binary.point zero_lt_one u

theorem point_cap (hu : |u| ≤ 5.1) : Bounded (atom u) 5.1 := by
    refine ⟨by norm_num,(Binary.point_mass zero_lt_one _).le,?_⟩
    exact (Binary.point_in zero_lt_one (show u ∈ Icc (-5.1:ℝ) 5.1 from abs_le.mp hu)).bound.mono
        fun _ hx => abs_le.mpr hx

theorem tube (cap : Bounded A 5.1) (hu : |u| ≤ 5.1) :
        Tube (extensionAt A u) (cover (atom u) pitch 25000) (0.29/pitch) 25000 := by
    have hp : 0 < pitch := rule.pitch
    have k (y : ℝ) (b : |y| ≤ 0.29/pitch) : |pitch*y| ≤ 0.29 := by
        rw [abs_mul,abs_of_pos hp,mul_comm]
        exact (le_div_iff₀ hp).mp b
    have f : Integrable (fun x => (atom u).den (pitch*x)) :=
        (integrable_comp_mul_left_iff _ hp.ne').mpr (marginal _)
    refine ⟨by positivity,by norm_num,?_,?_,f.const_mul _,?_,
        ((point_cap hu).fast hp).const_mul_left _⟩
    · intro z b
      have g : |((pitch:ℂ)*z).im| ≤ 0.29 := by simpa using k _ b
      have j : DifferentiableAt ℂ (fun w : ℂ => posterior A (pitch*w)) z :=
          ((cap.entire 1 _).div (cap.entire 0 _)
              (norm_pos_iff.mp (cap.positive rule.strip g))).comp z
                  (f := fun w => (pitch:ℂ)*w) (by fun_prop)
      have d : DifferentiableAt ℂ (fun w : ℂ => pitch*w-u) z := by fun_prop
      exact ((((d.pow 2).div_const 2).neg.cexp.const_mul (phi 0:ℂ)).mul
          ((j.sub_const (u:ℂ)).pow 2)).const_mul _
    · intro y b x
      let v := (pitch:ℂ)*(x+y*Complex.I)
      have g : |v.im| ≤ 0.29 := by simpa [v] using k _ b
      have e : Real.exp ((v-u).im^2/2) ≤ 2 := by
          have i : (v-u).im^2/2 ≤ 0.5 := by
              rw [Complex.sub_im,Complex.ofReal_im,sub_zero]
              nlinarith only [sq_le_sq.mpr (g.trans (le_abs_self _))]
          exact (Real.exp_le_exp.mpr i).trans (by exp_bound)
      have a := posterior_bound cap hu g
      have r : (v-u).re = pitch*x-u := by simp [v]
      rw [Frozen.line,extensionAt]
      rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hp,norm_mul,Frozen.size,
          r,norm_pow,cover,atom,Binary.point_den,one_mul,mul_assoc pitch]
      refine mul_le_mul_of_nonneg_left ?_ hp.le
      rw [mul_assoc,mul_comm (25000:ℝ)]
      exact mul_le_mul_of_nonneg_left
          ((mul_le_mul e (pow_le_pow_left₀ (norm_nonneg _) a 2) (sq_nonneg _)
              (by norm_num)).trans (by norm_num)) (phi_pos _).le
    simp only [cover,integral_const_mul,Measure.integral_comp_mul_left,
        abs_of_pos (inv_pos.mpr hp),smul_eq_mul,marginal_mass,atom,Binary.point_mass]
    exact le_of_eq (by field_simp)

theorem risk_grid (cap : Bounded A 5.1) (hu : |u| ≤ 5.1) :
        |Frozen.grid 800 pitch (lossAt A u) - risk A.predict u| ≤ 1e-26 := by
    have d := tube cap hu
    have hp : 0 < pitch := rule.pitch
    have e : (∫ x, Frozen.line (extensionAt A u) 0 x) = ↑(risk A.predict u) := by
        have r : risk A.predict u = ∫ x, lossAt A u x := by
            rw [risk,Lateral.Budget.normal]
            conv_lhs => rw [← integral_sub_right_eq_self _ u]
            simp only [add_sub_cancel,lossAt]
        rw [r,← scaled_integral hp,← integral_complex_ofReal]
        exact integral_congr_ae (.of_forall on_axis)
    have i := d.poisson
    rw [e,norm_sub_rev] at i
    let g := reach 800 pitch 5.1
    let f (j : ℤ) := Frozen.line (extensionAt A u) 0 j
    have later (n : ℕ) (j : ℤ) (eq : |(j:ℝ)| = (n:ℝ)+800+1) :
            ‖f j‖ ≤ pitch*25000*(Frozen.ratio pitch g^n*phi g) := by
        refine (d.small 0 d.zero _).trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
        refine ((point_cap hu).tail (add_nonneg rule.beyond.le
            (mul_nonneg hp.le (by positivity))) ?_).trans (geometric n)
        rw [abs_mul,abs_of_pos hp,eq,reach]
        unfold pitch
        norm_num
        linarith
    have v : ‖(∑' j, f j) - centeredSum 800 f‖ ≤ unpaid pitch g 25000 := by
        have r : Frozen.ratio pitch g < 1 :=
            Real.exp_lt_one_iff.mpr (neg_neg_of_pos (mul_pos rule.beyond hp))
        apply truncate d.samples 800 (Real.exp_pos _).le r
        intro n
        unfold pairAt
        refine (norm_add_le _ _).trans ((add_le_add (later n _ ?_)
            (later n _ ?_)).trans_eq ?_)
        · push_cast
          exact abs_of_nonneg (by positivity)
        · push_cast
          rw [abs_neg,abs_of_nonneg (by positivity)]
        unfold Frozen.ratio
        ring
    have r : centeredSum 800 f = ↑(Frozen.grid 800 pitch (lossAt A u)) := by
        simp only [f,centeredSum,pairAt,on_axis,Frozen.grid,site,Finset.mul_sum,mul_add,
            Int.cast_zero,Int.cast_add,Int.cast_one,Int.cast_natCast,Int.cast_neg,mul_neg,mul_zero,
            Complex.ofReal_add,Complex.ofReal_sum]
    rw [r] at v
    unfold f at v
    have a := (norm_add_le _ _).trans ((add_le_add i v).trans (error_budget (by norm_num) le_rfl))
    rw [sub_add_sub_cancel,← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs] at a
    rwa [abs_sub_comm]

def endpoint (A : Cloud) (c u : ℝ) := Frozen.grid 800 pitch (lossAt (A.rebase c) (u-c))

theorem endpoint_error (h : A.Within l r) (m : A.mass ≤ 1) (s : r-l ≤ 10.2)
        (hu : u ∈ Icc l r) :
        |endpoint A ((l+r)/2) u - risk A.predict u| ≤ 1e-26 := by
    let c := (l+r)/2
    have b := recentered h m s
    have k : |u-c| ≤ 5.1 := by
        rw [abs_le]
        unfold c
        constructor <;> linarith [hu.1,hu.2]
    have e := risk_grid b k
    simp only [Cloud.predict_rebase,risk_err,c,add_sub_cancel] at e
    exact e

def soloRisk (p : Curve) (h : p.Test) := endpoint (h.arc.law h.pos) ((p.low+p.high)/2)

def pairRisk (p q : Curve) (h : p.Test) (k : q.Test) :=
    endpoint ((h.arc.law h.pos).merge (k.arc.law k.pos)) ((p.low+q.high)/2)

def predicted (P : Board n) (h : ∀ i, (P.tile i).P.Test) (i : Fin (n+1)) (u : ℝ) :=
    let S (k) := soloRisk _ (h k)
    let J (j : Fin n) := pairRisk _ _ (h j.castSucc) (h j.succ)
    Fin.cases (S 0) J i u + Fin.lastCases (S (Fin.last n)) J i u - S i u

theorem predicted_error (h : ∀ i, (P.tile i).P.Test)
        (eq : ∀ j : Fin n, (P.tile j.castSucc).P.b = (P.tile j.succ).P.a)
        (sep : ∀ j : Fin n, neighbor (P.tile j.castSucc).P (P.tile j.succ).P)
        (i : Fin (n+1)) (t : ℝ) (ht : t = 0 ∨ t = 1) :
        |predicted P h i ((P.tile i).P.signal t) - P.risk i t| ≤ 3e-26 := by
    let z (k) := (P.tile k).P.signal t
    let S (k) := soloRisk _ (h k)
    let J (j : Fin n) := pairRisk _ _ (h j.castSucc) (h j.succ)
    have m (k) : z k ∈ Icc (P.tile k).P.low (P.tile k).P.high := by
        have l := ((h k).arc.within (h k).pos).lt
        unfold z
        rcases ht with rfl|rfl
        · rw [(h k).ends.1]
          exact left_mem_Icc.mpr l
        rw [(h k).ends.2]
        exact right_mem_Icc.mpr l
    have a (k) : |S k (z k) - risk (solo (P.tile k).P.signal) (z k)| ≤ 1e-26 := by
        rw [← (h k).arc.solo_eq (h k).pos]
        exact endpoint_error ((h k).arc.within (h k).pos) (solo_mass (h k))
            (by linarith [(h k).width]) (m k)
    have b (j : Fin n) (x : ℝ)
            (hx : x ∈ Icc (P.tile j.castSucc).P.low (P.tile j.succ).P.high) :
            |J j x - risk (P.link j).model x| ≤ 1e-26 := by
        have r := endpoint_error (support (h _) (h _) (sep j).1)
            (pair_mass (h _) (h _) (eq j)) (sep j).2 hx
        rw [(h j.castSucc).arc.fit_eq] at r
        unfold Link.model Link.A Link.B
        split
        · rw [fit_comm]
          exact r
        exact r
    have left (k : Fin (n+1)) : |Fin.cases (S 0) J k (z k) -
            risk (P.left k).model (z k)| ≤ 1e-26 := by
        refine Fin.cases (a 0) (fun j => ?_) k
        rw [Board.left_succ,Fin.cases_succ]
        exact b j _ ⟨(m j.castSucc).1.trans ((m j.castSucc).2.trans
            ((sep j).1.trans (m j.succ).1)),(m j.succ).2⟩
    have right (k : Fin (n+1)) : |Fin.lastCases (S (Fin.last n)) J k (z k) -
            risk (P.right k).model (z k)| ≤ 1e-26 := by
        refine Fin.lastCases ?_ (fun j => ?_) k
        · rw [Fin.lastCases_last,Board.right_last]
          exact a _
        rw [Fin.lastCases_castSucc,Board.right_cast]
        exact b j _ ⟨(m j.castSucc).1,(m j.castSucc).2.trans
            ((sep j).1.trans ((m j.succ).1.trans (m j.succ).2))⟩
    change |Fin.cases (S 0) J i (z i) + Fin.lastCases (S (Fin.last n)) J i (z i) -
        S i (z i) - (risk (P.left i).model (z i) +
        risk (P.right i).model (z i) - risk (solo (P.tile i).P.signal) (z i))| ≤ _
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp (left i),abs_le.mp (right i),abs_le.mp (a i)]

def tieAt (P : Board n) (h : ∀ i, (P.tile i).P.Test) (j : Fin n) :=
    let i := j.castSucc
    let k := j.succ
    let b := (P.tile i).P.b
    let v := (P.tile i).P.high
    let w := (P.tile k).P.low
    ((v-b)^2/25 + predicted P h i v) - ((w-b)^2/25 + predicted P h k w)

structure Approximation (P : Board n) (value : ℝ) (tie : Fin n → ℝ)
        (priceError tieError : ℝ) : Prop where
    price : |value - ∑ i, P.initial i| ≤ priceError
    cut : ∀ j, |tie j - P.tie j| ≤ tieError

abbrev Accurate (P : Board n) (h : ∀ i, (P.tile i).P.Test) :=
    Approximation P (estimate P h) (tieAt P h) 2.3e-25 6e-26

theorem accurate (h : ∀ i, (P.tile i).P.Test) (hn : n ≤ 10)
        (eq : ∀ j : Fin n, (P.tile j.castSucc).P.b = (P.tile j.succ).P.a)
        (sep : ∀ j : Fin n, neighbor (P.tile j.castSucc).P (P.tile j.succ).P) :
        Accurate P h := by
    refine ⟨cost h hn eq sep,fun j => ?_⟩
    have a := predicted_error h eq sep j.castSucc 1 (.inr rfl)
    have b := predicted_error h eq sep j.succ 0 (.inl rfl)
    simp only [tieAt,Board.tie,(h j.castSucc).ends.2,(h j.succ).ends.1] at a b ⊢
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp a,abs_le.mp b]

theorem final_estimates (q : Six) (h : finalZone q) :
        Accurate (movingBoard q) (Calibration.moving_nominal q h) := by
    apply accurate _ le_rfl (Calibration.moving_adjacent q h)
    intro j
    exact adjacent (Calibration.moving_box q h j) (Calibration.moving_ratio q h j)
        (long_cap true (![4,3,2,1,0,0,1,2,3,4] j))

theorem fixed_estimates (q : Six) (h : fixedZone q) :
        Accurate (fixedBoard q) (Calibration.fixed_nominal q h) := by
    apply accurate _ le_rfl (Calibration.fixed_adjacent q h)
    intro j
    exact adjacent (Calibration.fixed_box q h j) (Calibration.fixed_ratio q h j)
        (long_cap false (![4,3,2,1,0,0,1,2,3,4] j))

theorem early_estimates (e : Extended) (h : ∀ l, RankBox e l) (v : Moving e) :
        Accurate (early e) (EarlyBoard.early_nominal e h v) := by
    apply accurate _ (by decide) (EarlyBoard.early_adjacent e h v)
    intro j
    have c (i : Fin 4) : (RateBox.common i).cap ≤ 3/8 := by
        fin_cases i <;> norm_num [RateBox.common,Matrix.cons_val]
    exact adjacent (J := (early e).link j) (LocationSheets.early_box e h v j)
        (LocationSheets.early_ratio e h v j) (c (![3,2,1,0,0,1,2,3] j))

/-- Transfer the signed central difference before bounding its error.
This retains the cancellation between the two innermost cuts. -/
theorem Approximation.trial {m : ℕ} {B : Board ((m+1)+(m+1))} {E base : ℝ}
        {value Δ δ : ℝ} {tie : Fin ((m+1)+(m+1)) → ℝ} (a : Approximation B value tie Δ δ)
        (income : base + 1e6*E^2 + Δ ≤ value)
        (outer : ∀ l (i : Fin m), |tie (place l i.succ)| + δ ≤ E)
        (pair : |sourcePDF (B.tile (place false 0).castSucc).P.b * tie (place false 0) -
            sourcePDF (B.tile (place true 0).castSucc).P.b * tie (place true 0)| +
                0.16*δ ≤ E)
        (central : ∀ l, |tie (place l 0)| + δ ≤ 1e-6) : Trial B E base := by
    have bound (j) : |B.tie j| ≤ |tie j| + δ := by
        have k := abs_sub_abs_le_abs_sub (B.tie j) (tie j)
        rw [abs_sub_comm] at k
        linarith only [k,a.cut j]
    refine ⟨by linarith only [income,(abs_le.mp a.price).2],
        fun l i => (bound _).trans (outer l i),?_,fun l => (bound _).trans (central l)⟩
    have weighted (j : Fin ((m+1)+(m+1))) :
            |sourcePDF (B.tile j.castSucc).P.b * (tie j-B.tie j)| ≤ 0.08*δ := by
        let x := (B.tile j.castSucc).P.b
        have d : sourcePDF x ≤ 0.08 := by
            rcases le_total 0 x with k|k
            · exact Grid.density_upper k
            rw [← pdf_flip]
            exact Grid.density_upper (neg_nonneg.mpr k)
        rw [abs_mul,abs_of_pos (sourcePDF_pos _)]
        exact mul_le_mul d (a.cut j) (abs_nonneg _) (by norm_num)
    have p := abs_le.mp (le_sub_iff_add_le.mpr pair)
    rw [abs_le]
    constructor <;> linarith only [p,abs_le.mp (weighted (place false 0)),
        abs_le.mp (weighted (place true 0))]

end

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Observation

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Physical

open Cal Shape MeasureTheory ProbabilityTheory Set
open CalSheetResidual CalSheetResidual.Source
open CalSheetNumeric.Observation

noncomputable section

variable {p q : Curve} {u v x y g : ℝ}

theorem nodes_inside (j : Fin 72) : |abscissa j| ≤ 1 := by
    have h : ∀ i, |(nodes i).1| ≤ unit := by decide +kernel
    rw [abscissa,abs_div,abs_of_pos (by norm_num [unit] : (0:ℝ) < unit),
        div_le_one (by norm_num [unit] : (0:ℝ) < unit)]
    exact_mod_cast h j

theorem action_le (hp : CalSheetResidual.Band p) (j : Fin 72) :
        |action p (abscissa j)| ≤ 40 := by
    have a := hp.dev (nodes_inside j)
    have b := abs_le.mp hp.signal
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp a,b]

theorem weight_big : 0.04 ≤ weight 36 := by
    have h : 4 * unit ≤ 100 * (nodes 36).2 := by decide +kernel
    have t : 4 * (unit:ℝ) ≤ 100 * ((nodes 36).2:ℝ) := by exact_mod_cast h
    rw [weight,le_div_iff₀ (by norm_num [unit] : (0:ℝ) < unit)]
    linarith only [t]

theorem mass_pos (hp : CalSheetResidual.Band p) (y : ℝ) : 0 < massAt p y := by
    refine lt_of_lt_of_le ?_ (Finset.single_le_sum (f := weightAt p y)
        (fun j _ => Source.nonneg hp y j) (Finset.mem_univ 36))
    exact mul_pos (mul_pos (by linarith [hp.length.1]) (by linarith [weight_big]))
        (Real.exp_pos _)

theorem predict_bound (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q)
        (y : ℝ) : |predict p q y| ≤ 40 := by
    have m {r : Curve} (hr : CalSheetResidual.Band r) : |amount r y| ≤ massAt r y * 40 := by
        rw [amount,massAt,Finset.sum_mul]
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
        rw [abs_mul,abs_of_nonneg (Source.nonneg hr _ _)]
        exact mul_le_mul_of_nonneg_left (action_le hr j) (Source.nonneg hr _ _)
    have z := add_pos (mass_pos hp y) (mass_pos hq y)
    rw [predict,abs_div,abs_of_pos z,div_le_iff₀ z]
    linarith only [abs_add_le (amount p y) (amount q y),m hp,m hq]

/-- Pay the endpoint error with a single quadrature node in its band.
The observation Gaussian cancels before estimating the ratio, including
at the two extreme sites of the observation grid. -/
theorem weighted_density (hp : CalSheetResidual.Band p)
        (a : |u-CalSheetResidual.center p| ≤ 0.14) (t : |y-u| ≤ 26) :
        phi (y-u) ≤ 1e23 * massAt p y := by
    let i : Fin 72 := 36
    let x := point p (abscissa i)
    let v := action p (abscissa i)
    have b : |x| ≤ 41 := by
        have j := hp.point_mem (nodes_inside i)
        rw [abs_le]
        exact ⟨hp.bounds.1.trans j.1,j.2.trans hp.bounds.2⟩
    have w : |u-v| ≤ 0.28 := by
        have d := hp.dev (nodes_inside i)
        unfold v
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp a,abs_le.mp d]
    have e : x^2/50 + (y-v)^2/2 - (y-u)^2/2 ≤ 42 := by
        have f : |(y-u)*(u-v)| ≤ 26*0.28 := by
            rw [abs_mul]
            exact mul_le_mul t w (abs_nonneg _) (by norm_num)
        linarith only [sq_le_sq.mpr (b.trans (le_abs_self _)),(abs_le.mp f).2,
            sq_le_sq.mpr (w.trans (le_abs_self _))]
    have z : Real.exp 42 ≤ 3^42 := by
        rw [show (42:ℝ) = (42:ℕ)*1 by norm_num,Real.exp_nat_mul]
        exact pow_le_pow_left₀ (Real.exp_pos _).le
            (Real.exp_one_lt_d9.le.trans (by norm_num)) _
    have r : Real.exp (-((y-u)^2/2)) ≤ 3^42 * gaussian x (y-v) := by
        rw [gaussian,← div_le_iff₀ (Real.exp_pos _),← Real.exp_sub]
        exact (Real.exp_le_exp.mpr (by linarith only [e])).trans z
    have m : 0.08 * gaussian x (y-v) ≤ massAt p y := by
        refine le_trans ?_ (Finset.single_le_sum (f := weightAt p y)
            (fun j _ => Source.nonneg hp y j) (Finset.mem_univ i))
        have h := mul_le_mul hp.length.1 weight_big (by norm_num) (by linarith [hp.length.1])
        have k : 0.08 ≤ half p * weight i := by unfold i; linarith only [h]
        exact mul_le_mul_of_nonneg_right k (Real.exp_pos _).le
    rw [phi_exp]
    linarith only [r,m,mul_le_mul_of_nonneg_right phi_zero_lt.le
        (Real.exp_pos (-((y-u)^2/2))).le,show 0 < gaussian x (y-v) from Real.exp_pos _]

theorem imbalance_bound (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q)
        (y : ℝ) :
        |(predict p q y - pair p q y) * (massAt p y + massAt q y)| ≤ 1e-67 := by
    let g := pair p q y
    have b := pair_bound hp hq y
    have e : p.m * (num p.signal y - g * den p.signal y) +
            q.m * (num q.signal y - g * den q.signal y) = 0 := by
        have t := ((hp.arc.law hp.pos).merge (hq.arc.law hq.pos)).den_mul y
        rw [hp.arc.fit_eq hq.arc,Cloud.merge_den,Cloud.merge_num,hp.arc.den,hq.arc.den,
            hp.arc.num,hq.arc.num] at t
        change (_ + _) * g = _ at t
        linarith only [t]
    rw [profile_integral hp,profile_integral hq,← mul_add] at e
    have a := (mul_eq_zero.mp e).resolve_left
        (show Source.factor ≠ 0 from (mul_pos (inv_pos.mpr (Real.sqrt_pos.mpr (by positivity)))
            (phi_pos 0)).ne')
    rw [sub_mul,predict,div_mul_cancel₀ _ (add_pos (mass_pos hp y) (mass_pos hq y)).ne']
    unfold g at a
    rw [abs_le]
    constructor <;> linarith only [a,abs_le.mp (imbalance hp y b),abs_le.mp (imbalance hq y b)]

theorem pointwise_risk (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q)
        (a : |u-CalSheetResidual.center p| ≤ 0.14 ∨ |u-CalSheetResidual.center q| ≤ 0.14)
        (t : |y-u| ≤ 26) :
        |phi (y-u) * (predict p q y-u)^2 - phi (y-u) * (pair p q y-u)^2| ≤ 2e-42 := by
    have m : phi (y-u) ≤ 1e23 * (massAt p y + massAt q y) := by
        rcases a with h|h
        · linarith only [weighted_density hp h t,mass_pos hq y]
        linarith only [weighted_density hq h t,mass_pos hp y]
    have z : |predict p q y + pair p q y - 2*u| ≤ 160 := by
        have b : |u| ≤ 40 := by
            rw [abs_le]
            rcases a with h|h
            · constructor <;> linarith only [abs_le.mp h,abs_le.mp hp.signal]
            constructor <;> linarith only [abs_le.mp h,abs_le.mp hq.signal]
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp (predict_bound hp hq y),
            abs_le.mp (pair_bound hp hq y),abs_le.mp b]
    have e : |predict p q y-pair p q y| * phi (y-u) ≤ 1e-44 := by
        have k := imbalance_bound hp hq y
        rw [abs_mul,abs_of_pos (add_pos (mass_pos hp y) (mass_pos hq y))] at k
        linarith only [k,mul_le_mul_of_nonneg_left m (abs_nonneg (predict p q y-pair p q y))]
    rw [show phi (y-u) * (predict p q y-u)^2 - phi (y-u) * (pair p q y-u)^2 =
        ((predict p q y-pair p q y)*phi (y-u)) * (predict p q y+pair p q y-2*u) by ring,
        abs_mul,abs_mul,abs_of_pos (phi_pos _)]
    exact (mul_le_mul e z (abs_nonneg _) (by norm_num)).trans (by norm_num)

def density := (Real.sqrt (50 * Real.pi))⁻¹

def weightFn (p : Curve) (s : ℝ) := Real.exp (-((point p s)^2/50))

def sourceSum (p : Curve) (f : ℝ → ℝ) :=
    half p * density * Source.rule (fun s => f (point p s) * weightFn p s)

theorem source_integral (hp : CalSheetResidual.Band p) {f : ℝ → ℝ} (hf : Continuous f) :
        p.m * avg (fun t => f (Shape.Q p.a p.b t)) =
        half p * density * ∫ s in (-1:ℝ)..1, f (point p s) * weightFn p s := by
    rw [CalLinksBands.avg_Q_eq_scaled_ratio hp.ordered 0 hf,Curve.m,
        CalLinksBands.mass_eq_scaled_integral hp.ordered 0]
    have a : 0 < ∫ s in (-1:ℝ)..1, weightFn p s :=
        intervalIntegral.integral_pos (by norm_num)
            (show Continuous (weightFn p) by unfold weightFn point; fun_prop).continuousOn
            (fun _ _ => (Real.exp_pos _).le) ⟨0,by norm_num,Real.exp_pos _⟩
    have w (s : ℝ) : Real.exp (-(point p s * point p s) / 50) = weightFn p s := by
        rw [weightFn,← sq,neg_div]
    simp only [sub_zero,add_zero,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,
        zero_pow,neg_zero,zero_div,Real.exp_zero,mul_one]
    change (half p * density * ∫ s in (-1:ℝ)..1, Real.exp (-(point p s * point p s) / 50)) *
        ((∫ s in (-1:ℝ)..1, f (point p s) * Real.exp (-(point p s * point p s) / 50)) /
            ∫ s in (-1:ℝ)..1, Real.exp (-(point p s * point p s) / 50)) = _
    simp_rw [w]
    rw [mul_assoc,mul_div_cancel₀ _ a.ne']

theorem complex_weight {v : ℂ} (t : |v.im| ≤ 20) :
        ‖Complex.exp (-(v^2/50))‖ ≤ 3^8 := by
    have m : (-(v^2/50)).re ≤ 8 := by
        simp only [sq,Complex.neg_re,Complex.div_ofNat_re,Complex.mul_re]
        nlinarith only [sq_le_sq.mpr (t.trans (le_abs_self _)),sq_nonneg v.re]
    rw [Complex.norm_exp]
    refine (Real.exp_le_exp.mpr m).trans ?_
    rw [show (8:ℝ) = (8:ℕ)*1 by norm_num,Real.exp_nat_mul]
    exact pow_le_pow_left₀ (Real.exp_pos _).le (Real.exp_one_lt_d9.le.trans (by norm_num)) _

theorem source_error (hp : CalSheetResidual.Band p)
        {f : ℝ → ℝ} (hf : Continuous f) {F : ℂ → ℂ} (d : Differentiable ℂ F)
        (e : ∀ s : ℝ, F s = ↑(f (point p s))) (b : ∀ z, ‖z‖ ≤ 4 → ‖F z‖ ≤ 1e6) :
        |sourceSum p f - p.m * avg (fun t => f (Shape.Q p.a p.b t))| ≤ 5e-68 := by
    let G := fun z => F z * Complex.exp (-(lineX p z ^ 2/50))
    have reg : Differentiable ℂ G := by unfold G lineX; fun_prop
    have eq (s : ℝ) : (G s).re = f (point p s) * weightFn p s := by
        have v : G s = ↑(f (point p s) * weightFn p s) := by
            unfold G
            rw [e]
            unfold weightFn lineX point
            push_cast
            rfl
        rw [v,Complex.ofReal_re]
    have bound (z : ℂ) (hz : ‖z‖ ≤ 4) : ‖G z‖ ≤ 1e11 := by
        have t : |(lineX p z).im| ≤ 20 := by
            simp only [lineX,Complex.add_im,Complex.ofReal_im,zero_add,Complex.im_ofReal_mul,
                abs_mul,abs_of_pos (show 0 < half p by linarith [hp.length.1])]
            exact (mul_le_mul hp.length.2 ((Complex.abs_im_le_norm _).trans hz)
                (abs_nonneg _) (by norm_num)).trans (by norm_num)
        unfold G
        rw [norm_mul]
        exact (mul_le_mul (b z hz) (complex_weight t) (norm_nonneg _)
            (by norm_num)).trans (by norm_num)
    have k := CoreStartBase.Source.quadrature reg eq bound
    have a : density ≤ 1 := inv_le_one_of_one_le₀
        (Real.one_le_sqrt.mpr (by linarith [Real.pi_gt_three]))
    have c : 0 < density := by unfold density; positivity
    have j : 0 < half p := by linarith [hp.length.1]
    rw [source_integral hp hf,sourceSum,← mul_sub,abs_mul,abs_of_pos (mul_pos j c)]
    exact (mul_le_mul (mul_le_mul hp.length.2 a c.le (by norm_num)) k (abs_nonneg _)
        (by norm_num)).trans (by norm_num)

theorem curve_size (hp : CalSheetResidual.Band p) {z : ℂ} (hz : ‖z‖ ≤ 4) :
        ‖curve p z‖ ≤ 40 := by
    have c : ‖(CalSheetResidual.center p:ℂ)‖ ≤ 38 := by
        rw [Complex.norm_real,Real.norm_eq_abs]
        exact hp.signal
    linarith only [curve_radius hp hz,c,norm_sub_norm_le (curve p z)
        (CalSheetResidual.center p:ℂ)]

def motion (p : Curve) := sourceSum p fun x => (p.physical x - x)^2 / 25

theorem motion_error (hp : CalSheetResidual.Band p) :
        |motion p - CalSheetNumeric.Observation.movement p| ≤ 5e-68 := by
    let f := fun x => (p.physical x - x)^2 / 25
    have cont : Continuous f := by
        have := p.smooth_physical.continuous
        unfold f
        fun_prop
    have e : CalSheetNumeric.Observation.movement p =
            p.m * avg (fun t => f (Shape.Q p.a p.b t)) := by
        unfold CalSheetNumeric.Observation.movement walk f Curve.signal avg
        rw [integral_div]
    rw [e]
    apply source_error hp cont (F := fun z => (curve p z - lineX p z)^2/25)
    · have := curve_diff p
      unfold lineX
      fun_prop
    · intro s
      rw [curve_real hp]
      unfold f action point lineX
      push_cast
      rfl
    intro z hz
    have a : |(p.a+p.b)/2| ≤ 41 := by
        rw [abs_le]
        constructor <;> linarith only [hp.bounds.1,hp.bounds.2,hp.ordered]
    have b : ‖lineX p z‖ ≤ 61 := by
        refine (norm_add_le _ _).trans ?_
        rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,Complex.norm_real,Real.norm_eq_abs,
            abs_of_pos (show 0 < half p by linarith [hp.length.1])]
        linarith only [a,mul_le_mul hp.length.2 hz (norm_nonneg _) (by norm_num)]
    have w : ‖curve p z-lineX p z‖ ≤ 101 :=
        (norm_sub_le _ _).trans (by linarith only [curve_size hp hz,b])
    rw [norm_div,norm_pow,Complex.norm_ofNat]
    linarith only [pow_le_pow_left₀ (norm_nonneg _) w 2]

def loss (p : Curve) (y g : ℝ) :=
    sourceSum p fun x => Frozen.square y g (p.physical x)

theorem loss_error (hp : CalSheetResidual.Band p) (h : p.Test)
        (y : ℝ) (hg : |g| ≤ 40) :
        |loss p y g - Frozen.payment (h.arc.law h.pos) y g| ≤ 5e-68 := by
    let f := fun x => Frozen.square y g (p.physical x)
    have cont : Continuous f := by
        have := p.smooth_physical.continuous
        unfold f Frozen.square
        fun_prop
    rw [Frozen.payment,h.arc.eval h.pos (by unfold Frozen.square; fun_prop)]
    apply source_error hp cont (F := fun z =>
        (phi 0:ℂ) * Complex.exp (-(((y:ℂ) - curve p z)^2/2)) * (g-curve p z)^2)
    · have := curve_diff p
      fun_prop
    · intro s
      rw [curve_real hp]
      unfold f Frozen.square action
      rw [phi_exp (y-p.physical (point p s))]
      push_cast
      rfl
    intro z hz
    have a : |((y:ℂ)-curve p z).im| ≤ 2 := by
        have l := (Complex.abs_im_le_norm _).trans (curve_radius hp hz)
        simpa only [Complex.sub_im,Complex.ofReal_im,sub_zero,zero_sub,abs_neg] using l
    have b : ‖(g:ℂ) - curve p z‖ ≤ 80 := by
        refine (norm_sub_le _ _).trans ?_
        rw [Complex.norm_real,Real.norm_eq_abs]
        linarith only [hg,curve_size hp hz]
    have d : Real.exp (((y:ℂ)-curve p z).im^2/2) ≤ 10 := by
        have m : ((y:ℂ)-curve p z).im^2/2 ≤ 2 := by
            nlinarith only [sq_le_sq.mpr (a.trans (le_abs_self _))]
        exact (Real.exp_le_exp.mpr m).trans (by exp_bound)
    have w : phi ((y:ℂ)-curve p z).re ≤ 1 :=
        (phi_mono (by simp : |(0:ℝ)| ≤ _)).trans (phi_zero_lt.le.trans (by norm_num))
    rw [norm_mul,Frozen.size,norm_pow]
    exact (mul_le_mul (mul_le_mul w d (Real.exp_pos _).le (by norm_num))
        (pow_le_pow_left₀ (norm_nonneg _) b 2) (sq_nonneg _) (by norm_num)).trans (by norm_num)

def second (p : Curve) (y : ℝ) :=
    ∑ j, weightAt p y j * action p (abscissa j)^2

theorem loss_eq (p : Curve) (y g : ℝ) :
        loss p y g = Source.factor * (second p y - 2*g*amount p y + g^2*massAt p y) := by
    simp only [loss,sourceSum,Source.rule,second,amount,massAt,Finset.mul_sum,
        ← Finset.sum_sub_distrib,← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    unfold weightAt Source.factor density gaussian weightFn Frozen.square action
    rw [phi_exp (y - p.physical (point p (abscissa j))),neg_add,Real.exp_add]
    ring

def optimum (p q : Curve) (y : ℝ) :=
    Source.factor * (second p y + second q y -
        (amount p y + amount q y) * predict p q y)

theorem expansion (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q) (y g : ℝ) :
        loss p y g + loss q y g = optimum p q y +
            Source.factor * (massAt p y + massAt q y) * (g - predict p q y)^2 := by
    have e : predict p q y * (massAt p y + massAt q y) = amount p y + amount q y :=
        div_mul_cancel₀ _ (add_pos (mass_pos hp y) (mass_pos hq y)).ne'
    rw [loss_eq,loss_eq,optimum]
    linear_combination Source.factor * (2*g-predict p q y) * e

theorem least (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q) (y g : ℝ) :
        optimum p q y ≤ loss p y g + loss q y g := by
    rw [expansion hp hq]
    have a : 0 < Source.factor := by
        have := phi_pos 0
        unfold Source.factor
        positivity
    exact le_add_of_nonneg_right (mul_nonneg (mul_pos a
        (add_pos (mass_pos hp y) (mass_pos hq y))).le (sq_nonneg _))

theorem unshift (A : Cloud) (c x : ℝ) :
        Frozen.valueAt (A.rebase c) x = Frozen.valueAt A (c+x) := by
    rw [← Frozen.at_best,← Frozen.at_best A,Cloud.predict_rebase,Frozen.payment,
        Cloud.rebase_integral _ _ (by unfold Frozen.square; fun_prop),Frozen.payment]
    refine integral_congr_ae (.of_forall fun a => ?_)
    simp only [Frozen.square,err,sub_sub_sub_cancel_right,show x-(a-c) = c+x-a by ring]

theorem payment_pair (h : p.Test) (k : q.Test) (y g : ℝ) :
        Frozen.payment ((h.arc.law h.pos).merge (k.arc.law k.pos)) y g =
            Frozen.payment (h.arc.law h.pos) y g + Frozen.payment (k.arc.law k.pos) y g := by
    have d : Continuous (Frozen.square y g) := by unfold Frozen.square; fun_prop
    exact integral_add_measure ((h.arc.within h.pos).integrable d)
        ((k.arc.within k.pos).integrable d)

theorem optimum_error (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q)
        (h : p.Test) (k : q.Test) (y : ℝ) :
        |optimum p q y - Frozen.valueAt ((h.arc.law h.pos).merge (k.arc.law k.pos)) y| ≤ 1e-67 := by
    let A := (h.arc.law h.pos).merge (k.arc.law k.pos)
    have e (g : ℝ) (hg : |g| ≤ 40) :
            |loss p y g + loss q y g - Frozen.payment A y g| ≤ 1e-67 := by
        rw [payment_pair h k,abs_le]
        constructor <;> linarith only [abs_le.mp (loss_error hp h y hg),
            abs_le.mp (loss_error hq k y hg)]
    have f : |A.predict y| ≤ 40 := by
        unfold A
        rw [h.arc.fit_eq k.arc]
        exact pair_bound hp hq y
    have w := e _ f
    rw [Frozen.at_best] at w
    have u := e _ (predict_bound hp hq y)
    rw [expansion hp hq,sub_self,zero_pow (by decide : 2 ≠ 0),mul_zero,add_zero] at u
    change |optimum p q y - Frozen.valueAt A y| ≤ 1e-67
    rw [abs_le]
    constructor
    · linarith only [(abs_le.mp u).1,Frozen.best A y (predict p q y)]
    linarith only [(abs_le.mp w).2,least hp hq y (A.predict y)]

theorem grid_error {f g : ℝ → ℝ} {ε : ℝ} (e : ∀ x : ℝ, |x| ≤ 20 → |f x - g x| ≤ ε) :
        |Frozen.grid 800 pitch f - Frozen.grid 800 pitch g| ≤ 41 * ε := by
    have z := e 0 (by norm_num)
    have h : 0 ≤ ε := (abs_nonneg _).trans z
    have r (j : Fin 800) : |Frozen.site pitch j| ≤ 20 := by
        have a : (j.val:ℝ) ≤ 799 := by exact_mod_cast (show j.val ≤ 799 by omega)
        rw [Frozen.site,pitch,abs_of_nonneg (by positivity)]
        linarith only [a]
    have t (j : Fin 800) :
            |(f (Frozen.site pitch j) + f (-Frozen.site pitch j)) -
                (g (Frozen.site pitch j) + g (-Frozen.site pitch j))| ≤ 2*ε := by
        have b := e (-Frozen.site pitch j) (by rw [abs_neg]; exact r j)
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp (e _ (r j)),abs_le.mp b]
    rw [Frozen.grid,Frozen.grid,← mul_sub,add_sub_add_comm,← Finset.sum_sub_distrib,
        abs_mul,abs_of_pos (show 0 < pitch from rule.pitch)]
    have b := (Finset.abs_sum_le_sum_abs _ Finset.univ).trans (Finset.sum_le_sum fun i _ => t i)
    simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,Nat.cast_ofNat]
        at b
    refine (mul_le_mul_of_nonneg_left ((abs_add_le _ _).trans (add_le_add z b))
        (show 0 ≤ pitch from rule.pitch.le)).trans ?_
    rw [pitch]
    linarith only [h]

def origin (p q : Curve) := (p.low+q.high)/2

def combined (p q : Curve) :=
    Frozen.grid 800 pitch fun x => optimum p q (origin p q + x)

theorem combined_error (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q)
        (h : p.Test) (k : q.Test) :
        |combined p q - pairCost p q h k| ≤ 5e-66 := by
    refine (grid_error (ε := 1e-67) ?_).trans (by norm_num)
    intro x _
    rw [unshift]
    exact optimum_error hp hq h k _

theorem isolated_error (hp : CalSheetResidual.Band p) (h : p.Test) :
        |combined p p / 2 - soloCost p h| ≤ 5e-66 := by
    have e (x : ℝ) :
            Frozen.valueAt (((h.arc.law h.pos).merge (h.arc.law h.pos)).rebase (origin p p)) x =
            2 * Frozen.valueAt ((h.arc.law h.pos).rebase (origin p p)) x := by
        rw [unshift,unshift,← Frozen.at_best,← Frozen.at_best (h.arc.law h.pos),
            payment_pair h h,h.arc.fit_eq h.arc,h.arc.solo_eq,solo_pair hp,two_mul]
        rfl
    have d : pairCost p p h h = 2 * soloCost p h := by
        change Frozen.grid 800 pitch (Frozen.valueAt
            (((h.arc.law h.pos).merge (h.arc.law h.pos)).rebase (origin p p))) = _
        rw [show soloCost p h = Frozen.grid 800 pitch
            (Frozen.valueAt ((h.arc.law h.pos).rebase (origin p p))) from rfl]
        simp only [Frozen.grid,e,← mul_add,← Finset.mul_sum]
        ring
    have b := combined_error hp hp h h
    rw [d,abs_le] at b
    rw [abs_le]
    constructor <;> linarith only [b]

def riskAt (p q : Curve) (u : ℝ) :=
    Frozen.grid 800 pitch fun x =>
        phi (origin p q+x-u) * (predict p q (origin p q+x)-u)^2

theorem risk_error {A : Cloud} (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q)
        (e : A.predict = pair p q)
        (a : |u-CalSheetResidual.center p| ≤ 0.14 ∨ |u-CalSheetResidual.center q| ≤ 0.14)
        (b : |u-origin p q| ≤ 5.1) :
        |riskAt p q u - endpoint A (origin p q) u| ≤ 1e-40 := by
    refine (grid_error (ε := 2e-42) ?_).trans (by norm_num)
    intro x hx
    have t : |origin p q+x-u| ≤ 26 := by
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp b,abs_le.mp hx]
    rw [CalSheetNumeric.Observation.lossAt,Cloud.predict_rebase,e,err,sub_sub_sub_cancel_right,
        show x-(u-origin p q) = origin p q+x-u by ring]
    exact pointwise_risk hp hq a t

theorem endpoint_near (hp : CalSheetResidual.Band p)
        (a : u = p.low ∨ u = p.high) : |u-CalSheetResidual.center p| ≤ 0.14 := by
    rcases a with rfl|rfl
    · have b := hp.dev (s := -1) (by norm_num)
      rw [action,show point p (-1) = p.a by unfold point half; ring] at b
      exact b
    have b := hp.dev (s := 1) (by norm_num)
    rw [action,show point p 1 = p.b by unfold point half; ring] at b
    exact b

theorem solo_error (hp : CalSheetResidual.Band p) (h : p.Test)
        (a : u = p.low ∨ u = p.high) :
        |riskAt p p u - soloRisk p h u| ≤ 1e-40 := by
    have e := (h.arc.solo_eq h.pos).trans (solo_pair hp)
    refine risk_error hp hp e (.inl (endpoint_near hp a)) ?_
    have k := (h.arc.within h.pos).lt
    rw [origin,abs_le]
    rcases a with rfl|rfl <;> constructor <;> linarith only [k,h.width]

theorem joined_error (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q)
        (h : p.Test) (k : q.Test) (s : neighbor p q) (a : u = p.low ∨ u = p.high ∨
            u = q.low ∨ u = q.high) :
        |riskAt p q u - pairRisk p q h k u| ≤ 1e-40 := by
    refine risk_error hp hq (h.arc.fit_eq k.arc h.pos k.pos) ?_ ?_
    · rcases a with r|r|r
      · exact .inl (endpoint_near hp (.inl r))
      · exact .inl (endpoint_near hp (.inr r))
      exact .inr (endpoint_near hq r)
    have l := (h.arc.within h.pos).lt
    have r := (k.arc.within k.pos).lt
    rw [origin,abs_le]
    rcases a with rfl|rfl|rfl|rfl <;> constructor <;> linarith only [s.1,s.2,l,r]

variable {n : ℕ} {P : Board n}

def costAt (F : Fin (n+1) → Curve) :=
    let single (i) := combined (F i) (F i) / 2
    (∑ i, motion (F i)) + (single 0 + single (Fin.last n) +
        ∑ j : Fin n, combined (F j.castSucc) (F j.succ)) - ∑ i, single i

def paid (F : Fin (n+1) → Curve) (i : Fin (n+1)) (u : ℝ) :=
    let S (k) := riskAt (F k) (F k)
    let J (j : Fin n) := riskAt (F j.castSucc) (F j.succ)
    Fin.cases (S 0) J i u + Fin.lastCases (S (Fin.last n)) J i u - S i u

def jumpAt (F : Fin (n+1) → Curve) (j : Fin n) :=
    let i := j.castSucc
    let k := j.succ
    let b := (F i).b
    let v := (F i).high
    let w := (F k).low
    ((v-b)^2/25 + paid F i v) - ((w-b)^2/25 + paid F k w)

def curves (P : Board n) (i : Fin (n+1)) := (P.tile i).P

theorem cost_bound (h : ∀ i, (P.tile i).P.Test)
        (b : ∀ i, CalSheetResidual.Band (curves P i)) (hn : n ≤ 10) :
        |costAt (curves P) - estimate P h| ≤ 2e-64 := by
    have m := abs_le.mp (CalSheetNumeric.Observation.sum_error fun i => motion_error (b i))
    have s (i) := isolated_error (b i) (h i)
    have u := abs_le.mp (CalSheetNumeric.Observation.sum_error s)
    have v := abs_le.mp (CalSheetNumeric.Observation.sum_error fun j : Fin n =>
        combined_error (b j.castSucc) (b j.succ) (h _) (h _))
    have d : (n:ℝ) ≤ 10 := by exact_mod_cast hn
    push_cast at m u
    simp only [costAt,estimate,CalSheetNumeric.Observation.total,curves] at m u v ⊢
    have e := abs_le.mp (s 0)
    have f := abs_le.mp (s (Fin.last n))
    unfold curves at e f
    rw [abs_le]
    constructor <;> linarith only [d,m,u,v,e,f]

theorem paid_bound (h : ∀ i, (P.tile i).P.Test)
        (b : ∀ i, CalSheetResidual.Band (curves P i))
        (s : ∀ j : Fin n, neighbor (curves P j.castSucc) (curves P j.succ))
        (i : Fin (n+1)) (a : u = (curves P i).low ∨ u = (curves P i).high) :
        |paid (curves P) i u - CalSheetNumeric.Observation.predicted P h i u| ≤ 3e-40 := by
    let S (k) := riskAt (curves P k) (curves P k)
    let J (j : Fin n) := riskAt (curves P j.castSucc) (curves P j.succ)
    let A (k) := soloRisk _ (h k)
    let B (j : Fin n) := pairRisk _ _ (h j.castSucc) (h j.succ)
    have l (k : Fin (n+1)) (t : u = (curves P k).low ∨ u = (curves P k).high) :
            |Fin.cases (S 0) J k u - Fin.cases (A 0) B k u| ≤ (1e-40:ℝ) := by
        revert t
        refine Fin.cases (fun w => solo_error (b 0) (h 0) w) (fun j w => ?_) k
        rw [Fin.cases_succ,Fin.cases_succ]
        exact joined_error (b _) (b _) (h _) (h _) (s j) (.inr (.inr w))
    have r (k : Fin (n+1)) (t : u = (curves P k).low ∨ u = (curves P k).high) :
            |Fin.lastCases (S (Fin.last n)) J k u -
                Fin.lastCases (A (Fin.last n)) B k u| ≤ (1e-40:ℝ) := by
        revert t
        refine Fin.lastCases (fun w => ?_) (fun j w => ?_) k
        · rw [Fin.lastCases_last,Fin.lastCases_last]
          exact solo_error (b _) (h _) w
        rw [Fin.lastCases_castSucc,Fin.lastCases_castSucc]
        exact joined_error (b _) (b _) (h _) (h _) (s j) (w.imp_right Or.inl)
    have v : |S i u-A i u| ≤ (1e-40:ℝ) := solo_error (b _) (h _) a
    change |Fin.cases (S 0) J i u + Fin.lastCases (S (Fin.last n)) J i u - S i u -
        (Fin.cases (A 0) B i u + Fin.lastCases (A (Fin.last n)) B i u - A i u)| ≤ _
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp (l i a),abs_le.mp (r i a),abs_le.mp v]

theorem close (h : ∀ i, (P.tile i).P.Test)
        (b : ∀ i, CalSheetResidual.Band (curves P i)) (hn : n ≤ 10)
        (eq : ∀ j : Fin n, (P.tile j.castSucc).P.b = (P.tile j.succ).P.a)
        (s : ∀ j : Fin n, neighbor (curves P j.castSucc) (curves P j.succ)) :
        Approximation P (costAt (curves P)) (jumpAt (curves P)) 2.31e-25 6.1e-26 := by
    have a := accurate h hn eq s
    constructor
    · rw [abs_le]
      constructor <;> linarith only [abs_le.mp a.price,abs_le.mp (cost_bound h b hn)]
    intro j
    have t : |jumpAt (curves P) j - tieAt P h j| ≤ 6e-40 := by
        have l := paid_bound h b s j.castSucc (.inr rfl)
        have r := paid_bound h b s j.succ (.inl rfl)
        simp only [jumpAt,tieAt,curves] at l r ⊢
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp l,abs_le.mp r]
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp (a.cut j),abs_le.mp t]

open CalSheetResidual.Data

theorem covered {k : ℕ} {D : ℤ} {A : Fin (n+1) → Data.Row k} (hd : 0 < D)
        (ha : Data.Valid D A) {z : ℝ} (hz : |z| ≤ 1)
        (e : ∀ i, curves P i = (A i).get D z) (i : Fin (n+1)) :
        CalSheetResidual.Band (curves P i) := by
    rw [e]
    exact Data.band hd hz (ha i).1

theorem final_estimates (q : Six) (h : finalZone q) :
        let F := (finalFrame (midpoint q.toFirst)).long
        Approximation (movingBoard q) (costAt F) (jumpAt F) 2.31e-25 6.1e-26 := by
    apply close (Calibration.moving_nominal q h) _ le_rfl (Calibration.moving_adjacent q h)
    · intro j
      exact adjacent (Calibration.moving_box q h j) (Calibration.moving_ratio q h j)
          (long_cap true (![4,3,2,1,0,0,1,2,3,4] j))
    exact covered (by norm_num) (long_valid true)
        (by rw [abs_mul]; norm_num; linarith [h.1]) (long_eq true (midpoint q.toFirst))

theorem fixed_estimates (q : Six) (h : fixedZone q) :
        let F := (Eleven.atPhase (midpoint q.toFirst)).long
        Approximation (fixedBoard q) (costAt F) (jumpAt F) 2.31e-25 6.1e-26 := by
    apply close (Calibration.fixed_nominal q h) _ le_rfl (Calibration.fixed_adjacent q h)
    · intro j
      exact adjacent (Calibration.fixed_box q h j) (Calibration.fixed_ratio q h j)
          (long_cap false (![4,3,2,1,0,0,1,2,3,4] j))
    exact covered (by norm_num) (long_valid false)
        (by rw [abs_mul]; norm_num; linarith [h.1]) (long_eq false (midpoint q.toFirst))

theorem early_estimates (e : Extended) (h : ∀ l, RankBox e l) (v : Moving e) :
        let F := (Nine.atPhase (midpoint e.toFirst)).short
        Approximation (early e) (costAt F) (jumpAt F) 2.31e-25 6.1e-26 := by
    apply close (EarlyBoard.early_nominal e h v) _ (by decide) (EarlyBoard.early_adjacent e h v)
    · intro j
      have c (i : Fin 4) : (RateBox.common i).cap ≤ 3/8 := by
          fin_cases i <;> norm_num [RateBox.common,Matrix.cons_val]
      exact adjacent (J := (early e).link j) (LocationSheets.early_box e h v j)
          (LocationSheets.early_ratio e h v j) (c (![3,2,1,0,0,1,2,3] j))
    exact covered (by norm_num) short_valid
        (by rw [abs_div,abs_mul]; norm_num; linarith [v.shift]) (short_eq (midpoint e.toFirst))

/-- A price and ties test with no integrals or free cuts. All entries are
finite sums on the nominal phase. The additive margins cover the complete
source and observation quadratures. -/
structure Test {m : ℕ} (F : Fin ((m+1)+(m+1)+1) → Curve) (E base : ℝ) : Prop where
    lower : base + 1e6*E^2 + 2.31e-25 ≤ costAt F
    outer : ∀ l (i : Fin m), |jumpAt F (place l i.succ)| + 6.1e-26 ≤ E
    pair : |sourcePDF (F (place false 0).castSucc).b * jumpAt F (place false 0) -
        sourcePDF (F (place true 0).castSucc).b * jumpAt F (place true 0)| + 9.76e-27 ≤ E
    central : ∀ l, |jumpAt F (place l 0)| + 6.1e-26 ≤ 1e-6

theorem trial {m : ℕ} {B : Board ((m+1)+(m+1))} {E base : ℝ}
        (a : Approximation B (costAt (curves B)) (jumpAt (curves B)) 2.31e-25 6.1e-26)
        (v : Test (m := m) (curves B) E base) : Trial B E base := by
    refine a.trial v.lower v.outer ?_ v.central
    rw [show (0.16:ℝ)*6.1e-26 = 9.76e-27 by norm_num]
    exact v.pair

theorem final_trial (test : ∀ θ : ℝ, |θ| < 0.000168175 →
        Test (m := 4) (finalFrame θ).long 3e-14 (finalBase + 1.06e-7*θ^2))
        (q : Six) (h : finalZone q) :
        Trial (m := 4) (movingBoard q) 3e-14 (finalBase + 1.06e-7*(midpoint q.toFirst)^2) :=
    trial (final_estimates q h) (test _ h.1)

theorem fixed_trial (test : ∀ θ : ℝ, |θ| < 0.004047 →
        Test (m := 4) (Eleven.atPhase θ).long 2e-12 (fixedFloor + 1.06e-7*θ^2))
        (q : Six) (h : fixedZone q) :
        Trial (m := 4) (fixedBoard q) 2e-12 (fixedFloor + 1.06e-7*(midpoint q.toFirst)^2) :=
    trial (fixed_estimates q h) (test _ h.1)

theorem early_trial (test : ∀ θ : ℝ, |θ| < 3/16 →
        Test (m := 3) (Nine.atPhase θ).short 2e-12 (earlyFloor + 1.058e-7*θ^2))
        (e : Extended) (h : ∀ l, RankBox e l) (v : Moving e) :
        Trial (m := 3) (early e) 2e-12 (earlyFloor + 1.058e-7*(midpoint e.toFirst)^2) :=
    trial (early_estimates e h v) (test _ v.shift)

end

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Physical

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Phase

open Cal CalSheetResidual CalSheetResidual.Source CalSheetResidual.Data
open CalSheetResidual.ComplexProfile CalSheetResidual.Interpolate
open CalSheetNumeric.Physical Set

noncomputable section

variable {m n : ℕ} {B D : ℤ} {P Q : Data.Row m}
variable {z y : ℂ} {x v : ℝ}

/-- Joint price and endpoint risk use the midpoint of the outside
actions of the two bands. Both the center and the quadrature atoms
depend holomorphically on phase. -/
def axis (D : ℤ) (P Q : Data.Row m) (z : ℂ) :=
    (signal D P z (-1) + signal D Q z 1) / 2

theorem axis_real (p : CalSheetResidual.Band (P.get D x))
        (q : CalSheetResidual.Band (Q.get D x)) :
        axis D P Q x = ↑(origin (P.get D x) (Q.get D x)) := by
    have a (r : Curve) : point r (-1) = r.a := by unfold point half; ring
    have b (r : Curve) : point r 1 = r.b := by unfold point half; ring
    rw [axis,signal_real,signal_real,
        ← Complex.ofReal_one,← Complex.ofReal_neg,curve_real p,curve_real q,action,action,a,b]
    unfold origin Curve.low Curve.high
    push_cast
    rfl

theorem axis_diff (D : ℤ) (P Q : Data.Row m) (z : ℂ) :
        DifferentiableAt ℂ (axis D P Q) z := by
    exact ((sig_diff (differentiableAt_id (x := z)) (differentiableAt_const (-1)) D P).add
        (sig_diff (differentiableAt_id (x := z)) (differentiableAt_const 1) D Q)).div_const 2

structure ValidPair (B D : ℤ) (P Q : Data.Row m) : Prop where
    pos : 0 < D
    left : Safe B D P
    right : Safe B D Q
    gap : ComplexProfile.Near B D P Q

def Local (u y : ℂ) := ‖y-u‖ ≤ 25 ∧ |(y-u).im| ≤ 0.024

theorem axis_near (w : ValidPair B D P Q) (hz : 4*‖z‖ ≤ B)
        (hn : |v| ≤ 20) {s : ℝ} (hs : |s| ≤ 1) :
        Local (signal D P z s) (axis D P Q z + v) ∧
        Local (signal D Q z s) (axis D P Q z + v) := by
    have a := deviation w.pos hz w.left (v := -1) (by norm_num)
    have b := deviation w.pos hz w.right (v := 1) (by norm_num)
    simp only [Complex.ofReal_neg,Complex.ofReal_one] at a b
    have d := gap_bound w.pos hz w.gap
    have f {p q r t g : ℂ} (l : ‖p-r‖ ≤ 0.14 ∧ |(p-r).im| ≤ 0.007)
            (h : ‖q-t‖ ≤ 0.14 ∧ |(q-t).im| ≤ 0.007)
            (e : ‖r-t‖ ≤ 9 ∧ |(r-t).im| ≤ 0.02)
            (k : ‖g-r‖ ≤ 0.14 ∧ |(g-r).im| ≤ 0.007) : Local g ((p+q)/2 + v) := by
        constructor
        · rw [show (p+q)/2 + (v:ℂ) - g = (p-r+(q-t)-(r-t))/2 + v - (g-r) by ring]
          refine (norm_sub_le _ _).trans ((add_le_add (norm_add_le _ _) k.1).trans ?_)
          rw [norm_div,Complex.norm_ofNat,Complex.norm_real,Real.norm_eq_abs]
          have u := (norm_sub_le _ _).trans
              (add_le_add ((norm_add_le _ _).trans (add_le_add l.1 h.1)) e.1)
          linarith only [u,hn]
        simp only [Complex.sub_im,Complex.add_im,Complex.div_ofNat_im,Complex.ofReal_im,abs_le]
            at l h e k ⊢
        constructor <;> linarith only [l.2,h.2,e.2,k.2]
    unfold axis
    refine ⟨f a b d (deviation w.pos hz w.left hs),?_⟩
    rw [add_comm (signal D P z (-1))]
    have r : ‖base D Q z - base D P z‖ ≤ 9 ∧ |(base D Q z - base D P z).im| ≤ 0.02 := by
        rw [← neg_sub, norm_neg, Complex.neg_im,abs_neg]
        exact d
    exact f b a r (deviation w.pos hz w.right hs)

theorem radial {u y : ℂ} (h : Local u y) {x : ℂ}
        (hx : |x.re| ≤ 42 ∧ |x.im| ≤ 0.38) :
        |(exponent x (y-u)).im| ≤ 1.24 ∧ ‖Complex.exp (exponent x (y-u))‖ ≤ 2 := by
    let t := y-u
    have p : |t.re| ≤ 25 := (Complex.abs_re_le_norm t).trans h.1
    have q : |t.im| ≤ 0.024 := h.2
    constructor
    · have e : (exponent x t).im = -(x.re*x.im/25 + t.re*t.im) := by
          simp only [exponent,sq,Complex.neg_im,Complex.add_im,Complex.div_ofNat_im,
              Complex.mul_im]
          ring
      rw [e,abs_neg]
      refine (abs_add_le _ _).trans ?_
      rw [abs_div,abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 25)]
      linarith only [mul_le_mul hx.1 hx.2 (abs_nonneg _) (by norm_num),
          mul_le_mul p q (abs_nonneg _) (by norm_num)]
    have a : (exponent x t).re ≤ 0.01 := by
        simp only [exponent,sq,Complex.neg_re,Complex.add_re,Complex.div_ofNat_re,
            Complex.mul_re]
        nlinarith only [sq_nonneg x.re,sq_nonneg t.re,
            sq_le_sq.mpr (q.trans (le_abs_self _)),sq_le_sq.mpr (hx.2.trans (le_abs_self _))]
    rw [Complex.norm_exp]
    exact (Real.exp_le_exp.mpr a).trans (by exp_bound)

theorem positive_cone {w a : ℂ} (h : 2.5 ≤ w.re ∧ |w.im| ≤ 0.38 ∧ ‖w‖ ≤ 6)
        (ha : |a.im| ≤ 1.24) :
        0 < (w * Complex.exp a).re ∧ ‖w * Complex.exp a‖ ≤ 20 * (w * Complex.exp a).re := by
    have q : 0.8 ≤ Real.cos (a.im/2) := by
        refine le_trans ?_ Real.one_sub_sq_div_two_le_cos
        nlinarith only [sq_le_sq.mpr (ha.trans (le_abs_self _))]
    have c : 0.28 ≤ Real.cos a.im := by
        have e := Real.cos_two_mul (a.im/2)
        rw [mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0)] at e
        linarith only [e,pow_le_pow_left₀ (by norm_num) q 2]
    have k : w.im * Real.sin a.im ≤ 0.38 := (le_abs_self _).trans (by
        rw [abs_mul]
        exact (mul_le_of_le_one_right (abs_nonneg _) (Real.abs_sin_le_one _)).trans h.2.1)
    have b : 0.32 ≤ w.re * Real.cos a.im - w.im * Real.sin a.im := by
        linarith only [k,mul_le_mul h.1 c (by norm_num) (by linarith only [h.1])]
    have e : (w * Complex.exp a).re =
            (w.re * Real.cos a.im - w.im * Real.sin a.im) * Real.exp a.re := by
        rw [Complex.mul_re,Complex.exp_re,Complex.exp_im]
        ring
    rw [e,norm_mul,Complex.norm_exp,← mul_assoc]
    exact ⟨mul_pos (by linarith only [b]) (Real.exp_pos _),
        mul_le_mul_of_nonneg_right (by linarith only [b,h.2.2]) (Real.exp_pos _).le⟩

theorem weights (j : Fin 72) : 0 < weight j ∧ weight j ≤ 1 := by
    have h : ∀ i, 0 < (nodes i).2 ∧ (nodes i).2 ≤ unit := by decide +kernel
    have p : 0 < (unit:ℝ) := by norm_num [unit]
    rw [weight,div_le_one p]
    exact ⟨div_pos (by exact_mod_cast (h j).1) p,by exact_mod_cast (h j).2⟩

theorem signal_size (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (h : Safe B D P) (hv : |v| ≤ 1) :
        ‖signal D P z v‖ ≤ 40 := by
    linarith only [(deviation hd hz h hv).1,base_bound hd hz h,
        norm_sub_norm_le (signal D P z v) (base D P z)]

theorem entry (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (h : Safe B D P) (j : Fin 72)
        (b : Local (signal D P z (abscissa j)) y) :
        let t := atom D P z y j
        0 < t.re ∧ ‖t‖ ≤ 12 ∧ ‖t * signal D P z (abscissa j)‖ ≤ 800*t.re := by
    have a := nodes_inside j
    have l := segment hd hz h
    have w := width_bounds l
    have k := radial b (loc_bounds l a)
    have e := positive_cone w k.1
    have u := weights j
    simp only [atom,Complex.re_ofReal_mul,norm_mul,Complex.norm_real,Real.norm_eq_abs,
        abs_of_pos u.1]
    rw [norm_mul] at e
    refine ⟨mul_pos u.1 e.1,?_,?_⟩
    · exact (mul_le_mul u.2 (mul_le_mul w.2.2 k.2 (norm_nonneg _) (by norm_num))
          (by positivity) (by norm_num)).trans (by norm_num)
    have t := mul_le_mul_of_nonneg_left e.2 u.1.le
    refine (mul_le_mul_of_nonneg_left (signal_size hd hz h a)
        (mul_nonneg u.1.le (mul_nonneg (norm_nonneg _) (norm_nonneg _)))).trans ?_
    linarith only [t]

def secondMoment (D : ℤ) (P : Data.Row m) (z y : ℂ) :=
    ∑ j, atom D P z y j * signal D P z (abscissa j)^2

structure Channel (D : ℤ) (P : Data.Row m) (z y : ℂ) : Prop where
    pos : 0 < (mass D P z y).re
    ratio : ‖ComplexProfile.first D P z y‖ ≤ 800 * (mass D P z y).re
    mean : ‖ComplexProfile.first D P z y‖ ≤ 35000
    square : ‖secondMoment D P z y‖ ≤ 14e5

theorem channel (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (h : Safe B D P)
        (b : ∀ j, Local (signal D P z (abscissa j)) y) : Channel D P z y := by
    have e (j) := entry hd hz h j (b j)
    have t (j) := signal_size hd hz h (nodes_inside j)
    constructor
    · rw [mass,Complex.re_sum]
      exact Finset.sum_pos (fun j _ => (e j).1) Finset.univ_nonempty
    · rw [ComplexProfile.first,mass,Complex.re_sum,Finset.mul_sum]
      exact (norm_sum_le _ _).trans (Finset.sum_le_sum fun j _ => (e j).2.2)
    · rw [ComplexProfile.first]
      refine (norm_sum_le _ _).trans ((Finset.sum_le_card_nsmul _ _ (12*40) ?_).trans
          (by norm_num))
      intro j _
      rw [norm_mul]
      exact mul_le_mul (e j).2.1 (t j) (norm_nonneg _) (by norm_num)
    rw [secondMoment]
    refine (norm_sum_le _ _).trans ((Finset.sum_le_card_nsmul _ _ (12*40^2) ?_).trans
        (by norm_num))
    intro j _
    rw [norm_mul,norm_pow]
    exact mul_le_mul (e j).2.1 (pow_le_pow_left₀ (norm_nonneg _) (t j) 2)
        (sq_nonneg _) (by norm_num)

theorem channels (w : ValidPair B D P Q) (hz : 4*‖z‖ ≤ B) (hv : |v| ≤ 20) :
        let y := axis D P Q z + v
        Channel D P z y ∧ Channel D Q z y :=
    ⟨channel w.pos hz w.left fun j => (axis_near w hz hv (nodes_inside j)).1,
        channel w.pos hz w.right fun j => (axis_near w hz hv (nodes_inside j)).2⟩

theorem quotient (a : Channel D P z y) (b : Channel D Q z y) :
        mass D P z y + mass D Q z y ≠ 0 ∧ ‖forecast D P Q z y‖ ≤ 800 := by
    have t : (mass D P z y).re + (mass D Q z y).re ≤ ‖mass D P z y + mass D Q z y‖ := by
        rw [← Complex.add_re]
        exact (le_abs_self _).trans (Complex.abs_re_le_norm _)
    have r := lt_of_lt_of_le (add_pos a.pos b.pos) t
    refine ⟨norm_pos_iff.mp r,?_⟩
    rw [forecast,norm_div,div_le_iff₀ r]
    refine (norm_add_le _ _).trans ?_
    linarith only [t,a.ratio,b.ratio]

def minimum (D : ℤ) (P Q : Data.Row m) (z y : ℂ) :=
    (Source.factor:ℂ) * (secondMoment D P z y + secondMoment D Q z y -
        (ComplexProfile.first D P z y + ComplexProfile.first D Q z y) * forecast D P Q z y)

theorem minimum_bound (a : Channel D P z y) (b : Channel D Q z y) :
        ‖minimum D P Q z y‖ ≤ 24e5 := by
    have t : (Real.sqrt (50 * Real.pi))⁻¹ ≤ 0.1 := by
        rw [inv_le_iff_one_le_mul₀ (by positivity)]
        linarith only [Real.le_sqrt_of_sq_le (show (10:ℝ)^2 ≤ 50*Real.pi by
            linarith only [Real.pi_gt_three])]
    have m : ‖(Source.factor:ℂ)‖ ≤ 0.04 := by
        rw [Complex.norm_real,Real.norm_eq_abs,Source.factor,abs_of_pos
            (mul_pos (by positivity) (phi_pos _))]
        exact (mul_le_mul t (phi_zero_lt.le.trans (show (0.398942281:ℝ) ≤ 0.4 by norm_num))
            (phi_pos _).le (by norm_num)).trans (by norm_num)
    rw [minimum,norm_mul]
    refine (mul_le_mul m (norm_sub_le _ _) (norm_nonneg _) (by norm_num)).trans ?_
    rw [norm_mul]
    have u := mul_le_mul ((norm_add_le _ _).trans (add_le_add a.mean b.mean))
        (quotient a b).2 (norm_nonneg _) (by norm_num)
    linarith only [u,(norm_add_le _ _).trans (add_le_add a.square b.square)]

theorem minimum_real (p : CalSheetResidual.Band (P.get D x))
        (q : CalSheetResidual.Band (Q.get D x)) (v : ℝ) :
        minimum D P Q x v = ↑(optimum (P.get D x) (Q.get D x) v) := by
    simp only [minimum,secondMoment,forecast_real p q,ComplexProfile.first,
        atom_real p,atom_real q,signal_real,curve_real p,curve_real q,
        optimum,Physical.second,amount]
    push_cast
    rfl

variable {Y : ℂ → ℂ}

theorem atom_at (d : DifferentiableAt ℂ Y z) (D : ℤ) (R : Data.Row m) (j : Fin 72) :
        DifferentiableAt ℂ (fun w => atom D R w (Y w) j) z := by
    have e : DifferentiableAt ℂ id z := differentiableAt_id
    have a : DifferentiableAt ℂ (fun _ : ℂ => (abscissa j:ℂ)) z := differentiableAt_const _
    have b := loc_diff e a D R
    have c := d.sub (sig_diff e a D R)
    have v := (ComplexProfile.eval_diff e D R.b).sub (ComplexProfile.eval_diff e D R.a)
    exact ((v.div_const 2).mul
        ((((b.pow 2).div_const 50).add ((c.pow 2).div_const 2)).neg.cexp)).const_mul _

theorem first_at (d : DifferentiableAt ℂ Y z) (D : ℤ) (R : Data.Row m) :
        DifferentiableAt ℂ (fun w => ComplexProfile.first D R w (Y w)) z :=
    DifferentiableAt.fun_sum fun i _ => (atom_at d D R i).mul
        (sig_diff differentiableAt_id (differentiableAt_const _) D R)

theorem forecast_at (d : DifferentiableAt ℂ Y z) (a : Channel D P z (Y z))
        (b : Channel D Q z (Y z)) :
        DifferentiableAt ℂ (fun w => forecast D P Q w (Y w)) z := by
    have k (R : Data.Row m) : DifferentiableAt ℂ (fun w => mass D R w (Y w)) z :=
        DifferentiableAt.fun_sum fun j _ => atom_at d D R j
    exact ((first_at d D P).add (first_at d D Q)).div ((k P).add (k Q)) (quotient a b).1

theorem minimum_at (d : DifferentiableAt ℂ Y z) (a : Channel D P z (Y z))
        (b : Channel D Q z (Y z)) :
        DifferentiableAt ℂ (fun w => minimum D P Q w (Y w)) z := by
    have r (R : Data.Row m) : DifferentiableAt ℂ (fun w => secondMoment D R w (Y w)) z :=
        DifferentiableAt.fun_sum fun i _ => (atom_at d D R i).mul
            ((sig_diff differentiableAt_id (differentiableAt_const _) D R).pow 2)
    exact (((r P).add (r Q)).sub
        (((first_at d D P).add (first_at d D Q)).mul (forecast_at d a b))).const_mul _

/-- An extension is needed only on the calibrated phase disk. The bound
is kept until the final rescaling to a Chebyshev interpolation rule. -/
def Extends (B : ℤ) (f : ℝ → ℝ) (K : ℝ) :=
    ∃ F : ℂ → ℂ, (∀ x : ℝ, |x| ≤ 1 → F x = ↑(f x)) ∧
        (∀ z : ℂ, 4*‖z‖ ≤ B → DifferentiableAt ℂ F z) ∧
        (∀ z : ℂ, 4*‖z‖ ≤ B → ‖F z‖ ≤ K)

namespace Extends

variable {f g : ℝ → ℝ} {L K : ℝ}

theorem weaken (h : Extends B f K) (e : K ≤ L) : Extends B f L := by
    obtain ⟨F,r,d,b⟩ := h
    exact ⟨F,r,d,fun z hz => (b z hz).trans e⟩

theorem add (h : Extends B f K) (k : Extends B g L) :
        Extends B (fun x => f x + g x) (K+L) := by
    obtain ⟨F,r,d,b⟩ := h
    obtain ⟨G,s,e,c⟩ := k
    exact ⟨fun z => F z + G z,fun x a => by simp only [r x a,s x a,Complex.ofReal_add],
        fun z a => (d z a).add (e z a),
        fun z a => (norm_add_le _ _).trans (add_le_add (b z a) (c z a))⟩

theorem sub (h : Extends B f K) (k : Extends B g L) :
        Extends B (fun x => f x - g x) (K+L) := by
    obtain ⟨F,r,d,b⟩ := h
    obtain ⟨G,s,e,c⟩ := k
    exact ⟨fun z => F z - G z,fun x a => by simp only [r x a,s x a,Complex.ofReal_sub],
        fun z a => (d z a).sub (e z a),
        fun z a => (norm_sub_le _ _).trans (add_le_add (b z a) (c z a))⟩

theorem mul (h : Extends B f K) (k : Extends B g L) :
        Extends B (fun x => f x * g x) (K*L) := by
    obtain ⟨F,r,d,b⟩ := h
    obtain ⟨G,s,e,c⟩ := k
    refine ⟨fun z => F z * G z,fun x a => by simp only [r x a,s x a,Complex.ofReal_mul],
        fun z a => (d z a).mul (e z a),fun z a => ?_⟩
    rw [norm_mul]
    exact mul_le_mul (b z a) (c z a) (norm_nonneg _) ((norm_nonneg _).trans (b z a))

theorem scale (h : Extends B f K) (t : ℝ) :
        Extends B (fun x => t*f x) (|t| * K) := by
    have u : Extends B (fun _ => t) |t| := by
        refine ⟨fun _ => t,fun _ _ => rfl,fun _ _ => differentiableAt_const _,?_⟩
        intro _ _
        simp
    exact u.mul h

theorem sum {f : ℝ → Fin n → ℝ} (h : ∀ i, Extends B (fun x => f x i) K) :
        Extends B (fun x => ∑ i, f x i) (n*K) := by
    choose F r d b using h
    refine ⟨fun z => ∑ i, F i z,?_,fun z a => DifferentiableAt.fun_sum fun i _ => d i z a,?_⟩
    · intro x a
      simp only [fun i => r i x a,Complex.ofReal_sum]
    intro z a
    exact (norm_sum_le _ _).trans ((Finset.sum_le_sum fun i _ => b i z a).trans_eq (by simp))

theorem integrate {f : ℝ → ℝ → ℝ} (k : 0 ≤ K)
        (h : ∀ v, |v| ≤ 20 → Extends B (fun x => f x v) K) :
        Extends B (fun x => Frozen.grid 800 CalSheetNumeric.Observation.pitch (f x))
            (41*K) := by
    let t (j : Fin 800) := Frozen.site CalSheetNumeric.Observation.pitch j
    have b (j : Fin 800) : |t j| ≤ 20 := by
        have a : (j.val:ℝ) ≤ 799 := by exact_mod_cast (show j.val ≤ 799 by omega)
        unfold t
        rw [Frozen.site,CalSheetNumeric.Observation.pitch,abs_of_nonneg (by positivity)]
        linarith only [a]
    have s := sum (f := fun x j => f x (t j) + f x (-t j))
        fun j => (h _ (b j)).add (h _ (by rw [abs_neg]; exact b j))
    refine (((h 0 (by norm_num)).add s).scale (1/40)).weaken ?_
    norm_num
    linarith only [k]

end Extends

def Fits (D : ℤ) (P : Data.Row m) := ∀ x : ℝ, |x| ≤ 1 → CalSheetResidual.Band (P.get D x)

theorem pair_price (w : ValidPair B D P Q) (hp : Fits D P) (hq : Fits D Q) :
        Extends B (fun x => combined (P.get D x) (Q.get D x)) 1e8 := by
    unfold combined
    refine (Extends.integrate (K := 24e5) (by norm_num) ?_).weaken (by norm_num)
    intro v hv
    refine ⟨fun z => minimum D P Q z (axis D P Q z + v),?_,?_,?_⟩
    · intro x hx
      simp only [axis_real (hp x hx) (hq x hx),← Complex.ofReal_add,
          minimum_real (hp x hx) (hq x hx)]
    · intro z hz
      have t := channels w hz hv
      exact minimum_at ((axis_diff D P Q z).add_const _) t.1 t.2
    intro z hz
    have t := channels w hz hv
    exact minimum_bound t.1 t.2

theorem motion_lift (hd : 0 < D) (h : Safe B D P) (hp : Fits D P) :
        Extends B (fun x => motion (P.get D x)) 1e6 := by
    let term (z : ℂ) (j : Fin 72) :=
        let x := loc D P z (abscissa j)
        let u := signal D P z (abscissa j)
        (weight j:ℂ) * ((u-x)^2/25 * Complex.exp (-(x^2/50)))
    refine ⟨fun z => width D P z * (Physical.density:ℂ) * ∑ j, term z j,?_,?_,?_⟩
    · intro x hx
      have d : width D P x = (half (P.get D x):ℂ) := by
          simp only [width,half,Data.Row.get,evaluate_real]
          push_cast
          rfl
      simp only [motion,sourceSum,Source.rule,term,d,signal_real,
          curve_real (hp x hx),loc_real,weightFn,action]
      push_cast
      rfl
    · intro z _
      have e : DifferentiableAt ℂ id z := differentiableAt_id
      apply DifferentiableAt.mul
      · have v := (ComplexProfile.eval_diff e D P.b).sub (ComplexProfile.eval_diff e D P.a)
        exact (v.div_const 2).mul_const _
      apply DifferentiableAt.fun_sum
      intro j _
      have k : DifferentiableAt ℂ (fun _ : ℂ => (abscissa j:ℂ)) z := differentiableAt_const _
      have x := loc_diff e k D P
      have u := sig_diff e k D P
      exact ((((u.sub x).pow 2).div_const 25).mul
          (((x.pow 2).div_const 50).neg.cexp)).const_mul _
    intro z hz
    have l := segment hd hz h
    have w : ‖(Physical.density:ℂ)‖ ≤ 1 := by
        have d : 0 < Physical.density := by unfold Physical.density; positivity
        rw [Complex.norm_real,Real.norm_eq_abs,abs_of_pos d]
        exact inv_le_one_of_one_le₀ (Real.one_le_sqrt.mpr (by linarith [Real.pi_gt_three]))
    have b (j) : ‖term z j‖ ≤ 600 := by
        let x := loc D P z (abscissa j)
        let u := signal D P z (abscissa j)
        have a := loc_bounds l (nodes_inside j)
        have r : ‖u-x‖ ≤ 83 := by
            have k : ‖x‖ ≤ 43 := (Complex.norm_le_abs_re_add_abs_im _).trans
                (by linarith only [a.1,a.2])
            exact (norm_sub_le _ _).trans
                (by linarith only [signal_size hd hz h (nodes_inside j),k])
        have t : ‖Complex.exp (-(x^2/50))‖ ≤ 2 := by
            have m : (-(x^2/50)).re ≤ 0.01 := by
                simp only [sq,Complex.neg_re,Complex.div_ofNat_re,Complex.mul_re]
                nlinarith only [sq_nonneg x.re,sq_le_sq.mpr (a.2.trans (le_abs_self _))]
            rw [Complex.norm_exp]
            exact (Real.exp_le_exp.mpr m).trans (by exp_bound)
        change ‖(weight j:ℂ) * ((u-x)^2/25 * Complex.exp (-(x^2/50)))‖ ≤ _
        rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos (weights j).1,norm_mul,
            norm_div,norm_pow,Complex.norm_ofNat]
        have d : ‖u-x‖^2 / 25 ≤ 300 := by
            linarith only [pow_le_pow_left₀ (norm_nonneg _) r 2]
        exact (mul_le_mul (weights j).2 (mul_le_mul d t (norm_nonneg _) (by norm_num))
            (by positivity) (by norm_num)).trans (by norm_num)
    rw [norm_mul,norm_mul]
    have s := (norm_sum_le _ _).trans (Finset.sum_le_card_nsmul Finset.univ _ 600
        (fun i _ => b i))
    refine (mul_le_mul (mul_le_mul (width_bounds l).2.2 w (norm_nonneg _) (by norm_num))
        s (norm_nonneg _) (by norm_num)).trans ?_
    norm_num

/-- The signal at either endpoint of a band is the corresponding
Chebyshev value at -1 or 1. -/
def endValue (r : Curve) (k : Bool) := if k then r.high else r.low

def side (k : Bool) : ℝ := if k then 1 else -1

theorem side_bound (k : Bool) : |side k| ≤ 1 := by cases k <;> norm_num [side]

theorem end_real (p : CalSheetResidual.Band (P.get D x)) (k : Bool) :
        signal D P x (side k) = ↑(endValue (P.get D x) k) := by
    rw [signal_real,curve_real p,action]
    have a (r : Curve) : point r (-1) = r.a := by unfold point half; ring
    have b (r : Curve) : point r 1 = r.b := by unfold point half; ring
    cases k <;> simp [endValue,side,a,b,Curve.low,Curve.high]

theorem end_lift (hd : 0 < D) (h : Safe B D P) (hp : Fits D P) (k : Bool) :
        Extends B (fun x => endValue (P.get D x) k) 40 :=
    ⟨fun z => signal D P z (side k),fun _ a => end_real (hp _ a) k,
        fun _ _ => sig_diff differentiableAt_id (differentiableAt_const _) D P,
        fun _ hz => signal_size hd hz h (side_bound k)⟩

theorem risk_lift {R : Data.Row m} (w : ValidPair B D P Q)
        (hp : Fits D P) (hq : Fits D Q) (r : R = P ∨ R = Q) (k : Bool) :
        Extends B (fun x => riskAt (P.get D x) (Q.get D x) (endValue (R.get D x) k)) 3e7 := by
    have sr : Safe B D R ∧ Fits D R := by
        rcases r with rfl|rfl
        · exact ⟨w.left,hp⟩
        exact ⟨w.right,hq⟩
    unfold riskAt
    refine (Extends.integrate (K := 6e5) (by norm_num) ?_).weaken (by norm_num)
    intro v hv
    let Y (z : ℂ) := axis D P Q z + v
    let U (z : ℂ) := signal D R z (side k)
    let G (z : ℂ) := forecast D P Q z (Y z)
    refine ⟨fun z => (phi 0:ℂ) * Complex.exp (-((Y z-U z)^2/2)) * (G z-U z)^2,?_,?_,?_⟩
    · intro x hx
      simp only [Y,U,G,end_real (sr.2 _ hx) k,axis_real (hp _ hx) (hq _ hx),
          ← Complex.ofReal_add,forecast_real (hp _ hx) (hq _ hx)]
      rw [phi_exp (origin (P.get D x) (Q.get D x) + v - endValue (R.get D x) k)]
      push_cast
      rfl
    · intro z hz
      have a : DifferentiableAt ℂ Y z := (axis_diff D P Q z).add_const _
      have u : DifferentiableAt ℂ U z := sig_diff differentiableAt_id
          (differentiableAt_const _) D R
      have b := channels w hz hv
      have g := forecast_at a b.1 b.2
      exact ((((a.sub u).pow 2).div_const 2).neg.cexp.const_mul (phi 0:ℂ)).mul
          ((g.sub u).pow 2)
    intro z hz
    have b : Local (U z) (Y z) := by
        have s := axis_near w hz hv (side_bound k)
        unfold U
        rcases r with r|r <;> rw [r]
        · exact s.1
        exact s.2
    have a := channels w hz hv
    have d : ‖G z - U z‖ ≤ 840 := (norm_sub_le _ _).trans
        (by linarith only [(quotient a.1 a.2).2,signal_size w.pos hz sr.1 (side_bound k)])
    have s : Real.exp ((Y z-U z).im^2/2) ≤ 2 := by
        have h : (Y z-U z).im^2/2 ≤ 0.5 := by
            nlinarith only [sq_le_sq.mpr (b.2.trans (le_abs_self _))]
        exact (Real.exp_le_exp.mpr h).trans (by exp_bound)
    have t : phi (Y z-U z).re ≤ 0.4 :=
        (phi_mono (by simp : |(0:ℝ)| ≤ _)).trans (phi_zero_lt.le.trans (by norm_num))
    rw [norm_mul,Frozen.size,norm_pow]
    exact (mul_le_mul (mul_le_mul t s (Real.exp_pos _).le (by norm_num))
        (pow_le_pow_left₀ (norm_nonneg _) d 2) (sq_nonneg _) (by norm_num)).trans (by norm_num)

def panels (D : ℤ) (A : Fin (n+1) → Data.Row m) (x : ℝ) (i : Fin (n+1)) :=
    (A i).get D x

structure Chart (B D : ℤ) (A : Fin (n+1) → Data.Row m) : Prop where
    pos : 0 < D
    valid : Valid D A
    good : Good B D A
    size : n ≤ 10

namespace Chart

variable {A : Fin (n+1) → Data.Row m} (h : Chart B D A)
include h

theorem fits (i : Fin (n+1)) : Fits D (A i) :=
    fun _ hx => band h.pos hx (h.valid i).1

theorem single (i : Fin (n+1)) : ValidPair B D (A i) (A i) :=
    ⟨h.pos,(h.good i).1,(h.good i).1,near_self _ _ h.pos _⟩

theorem link (j : Fin n) : ValidPair B D (A j.castSucc) (A j.succ) := by
    refine ⟨h.pos,(h.good _).1,(h.good _).1,?_⟩
    simpa only [CalSheetResidual.next,Fin.lastCases_castSucc] using (h.good j.castSucc).2.2

theorem cost : Extends B (fun x => costAt (panels D A x)) 2e9 := by
    have s (i : Fin (n+1)) :
            Extends B (fun x => combined (panels D A x i) (panels D A x i) / 2) 5e7 := by
        simp only [div_eq_inv_mul]
        exact ((pair_price (h.single i) (h.fits i) (h.fits i)).scale 2⁻¹).weaken (by norm_num)
    have t (j : Fin n) := pair_price (h.link j) (h.fits _) (h.fits _)
    have a (i : Fin (n+1)) := motion_lift h.pos (h.good i).1 (h.fits i)
    refine (((Extends.sum a).add (((s 0).add (s (Fin.last n))).add
        (Extends.sum t))).sub (Extends.sum s)).weaken ?_
    have u : (n:ℝ) ≤ 10 := by exact_mod_cast h.size
    push_cast
    linarith only [u]

theorem payment (i : Fin (n+1)) (k : Bool) :
        Extends B (fun x => Physical.paid (panels D A x) i (endValue (panels D A x i) k)) 9e7 := by
    let S (x) (u) := riskAt (panels D A x u) (panels D A x u)
    let J (x) (j : Fin n) := riskAt (panels D A x j.castSucc) (panels D A x j.succ)
    let v (x) (u) := endValue (panels D A x u) k
    have s (u : Fin (n+1)) : Extends B (fun x => S x u (v x u)) 3e7 :=
        risk_lift (h.single u) (h.fits u) (h.fits u) (Or.inl rfl) k
    have a (u : Fin (n+1)) :
            Extends B (fun x => Fin.cases (S x 0) (J x) u (v x u)) 3e7 := by
        cases u using Fin.cases
        · exact s 0
        case succ j =>
            simp only [Fin.cases_succ]
            exact risk_lift (h.link j) (h.fits _) (h.fits _) (Or.inr rfl) k
    have b (u : Fin (n+1)) :
            Extends B (fun x => Fin.lastCases (S x (Fin.last n)) (J x) u (v x u)) 3e7 := by
        cases u using Fin.lastCases
        · simp only [Fin.lastCases_last]
          exact s _
        case cast j =>
            simp only [Fin.lastCases_castSucc]
            exact risk_lift (h.link j) (h.fits _) (h.fits _) (Or.inl rfl) k
    exact (((a i).add (b i)).sub (s i)).weaken (by norm_num)

theorem cut (i : Fin (n+1)) : Extends B (fun x => (panels D A x i).b) 42 := by
    refine ⟨evaluate D (A i).b,fun x _ => evaluate_real _ _ x,?_,?_⟩
    · exact fun _ _ => ComplexProfile.eval_diff differentiableAt_id _ _
    exact fun _ hz => (segment h.pos hz (h.good i).1).right

theorem jump (j : Fin n) : Extends B (fun x => jumpAt (panels D A x) j) 2e8 := by
    have a (i : Fin (n+1)) (k : Bool) :
            Extends B (fun x =>
                let u := endValue (panels D A x i) k
                (u - (panels D A x j.castSucc).b)^2/25 + Physical.paid (panels D A x) i u) 1e8 := by
        have d := (end_lift h.pos (h.good i).1 (h.fits i) k).sub (h.cut j.castSucc)
        simp only [sq,div_eq_inv_mul]
        exact (((d.mul d).scale 25⁻¹).add (h.payment i k)).weaken (by norm_num)
    exact ((a j.castSucc true).sub (a j.succ false)).weaken (by norm_num)

theorem density (i : Fin (n+1)) :
        Extends B (fun x => sourcePDF (panels D A x i).b) 1 := by
    let V := evaluate D (A i).b
    refine ⟨fun z => (sourcePDF 0:ℂ) * Complex.exp (-((V z)^2/50)),?_,?_,?_⟩
    · intro x _
      dsimp only
      rw [sourcePDF_exp (panels D A x i).b]
      unfold V
      rw [evaluate_real]
      push_cast
      rfl
    · intro z _
      have b : DifferentiableAt ℂ V z := ComplexProfile.eval_diff differentiableAt_id _ _
      exact (((b.pow 2).div_const 50).neg.cexp.const_mul _)
    intro z hz
    have t : |(V z).im| ≤ 0.38 := (segment h.pos hz (h.good i).1).imR
    have a : (-((V z)^2/50)).re ≤ 0.5 := by
        rw [div_eq_mul_inv,sq]
        norm_num [Complex.mul_re]
        nlinarith only [sq_nonneg (V z).re,sq_le_sq.mpr (t.trans (le_abs_self _))]
    rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos (sourcePDF_pos _),
        Complex.norm_exp]
    have k := CalSheetNumeric.Grid.density_upper (le_refl (0:ℝ))
    exact (mul_le_mul k ((Real.exp_le_exp.mpr a).trans (show Real.exp 0.5 ≤ 2 by exp_bound))
        (Real.exp_pos _).le (by norm_num)).trans (by norm_num)

end Chart

def imbalance (F : Fin (n+1) → Curve) (j k : Fin n) :=
    sourcePDF (F j.castSucc).b * jumpAt F j - sourcePDF (F k.castSucc).b * jumpAt F k

theorem Chart.imbalance_lift {A : Fin (n+1) → Data.Row m} (h : Chart B D A) (j k : Fin n) :
        Extends B (fun x => imbalance (panels D A x) j k) 4e8 :=
    (((h.density _).mul (h.jump j)).sub ((h.density _).mul (h.jump k))).weaken (by norm_num)

def excess (F : Fin (n+1) → Curve) (c r x : ℝ) := costAt F - (c+r*x^2)

theorem Chart.excess_lift {A : Fin (n+1) → Data.Row m} (h : Chart B D A) (hb : B ≤ 192)
        {c r : ℝ} (hc : |c| ≤ 1) (hr : |r| ≤ 1) :
        Extends B (fun x => excess (panels D A x) c r x) 1e10 := by
    have a : Extends B (fun x => x) 48 := by
        refine ⟨id,fun _ _ => rfl,fun _ _ => differentiableAt_id,fun z hz => ?_⟩
        have b : (B:ℝ) ≤ 192 := by exact_mod_cast hb
        change ‖z‖ ≤ 48
        linarith only [b,hz]
    have b : Extends B (fun _ => c) 1 :=
        ⟨fun _ => c,fun _ _ => rfl,fun _ _ => differentiableAt_const _,
            fun _ _ => by simpa using hc⟩
    unfold excess
    simp only [sq]
    refine (h.cost.sub (b.add ((a.mul a).scale r))).weaken ?_
    linarith only [hr]

variable {d : ℕ} {R a K : ℝ} {f : ℝ → ℝ}

def coeff (G : Interpolate.Grid d) (v : Fin d → ℝ) (j : Fin d) :=
    ∑ i, G.weight j i * v i

/-- Sum of the absolute Chebyshev coefficients, including the constant term. -/
def total (G : Interpolate.Grid d) (v : Fin d → ℝ) :=
    ∑ j, |coeff G v j|

/-- Retain the signed constant term for a one-sided price estimate. -/
def lower (G : Interpolate.Grid d) (v : Fin d → ℝ) :=
    ∑ j, if j.val = 0 then coeff G v j else -|coeff G v j|

theorem interpolate (G : Rule d R 5e-24) (h : Extends B f K) (hk : K ≤ 1e10)
        (ha : |a| ≤ 1) (hr : 4 * |a| * R ≤ B) (hx : |x| ≤ 1) :
        |G.apply x (fun i => f (a * G.node i)) - f (a*x)| ≤ 5e-24 := by
    obtain ⟨F,e,diff,b⟩ := h
    have t (z : ℂ) (hz : ‖z‖ ≤ R) : 4*‖(a:ℂ)*z‖ ≤ B := by
        rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,← mul_assoc]
        exact (mul_le_mul_of_nonneg_left hz (by positivity)).trans hr
    refine G.approximation (f := fun x => f (a*x)) (F := fun z => F (a*z))
        ⟨?_,?_,fun z hz => (b _ (t z hz)).trans hk⟩ G.large G.tail
        G.pos G.speed G.tol hx
    · intro x u
      have p : |a*x| ≤ 1 := by rw [abs_mul]; exact mul_le_one₀ ha (abs_nonneg _) u
      rw [← Complex.ofReal_mul,e _ p,Complex.ofReal_re]
    intro z hz
    exact (diff _ (t z hz)).comp z (differentiableAt_id.const_mul _)

theorem abs_bound (G : Rule d R 5e-24) (h : Extends B f K) (hk : K ≤ 1e10)
        (ha : |a| ≤ 1) (hr : 4 * |a| * R ≤ B) (hx : |x| ≤ 1) :
        |f (a*x)| ≤ total G.toGrid (fun i => f (a * G.node i)) + 5e-24 := by
    let v (i) := f (a * G.node i)
    have u : |G.apply x v| ≤ total G.toGrid v := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
        rw [abs_mul]
        exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hx _)
    linarith only [u,abs_sub_abs_le_abs_sub (f (a*x)) (G.apply x v),
        abs_sub_comm (f (a*x)) (G.apply x v),interpolate G h hk ha hr hx]

theorem lower_bound (G : Rule d R 5e-24) (h : Extends B f K) (hk : K ≤ 1e10)
        (ha : |a| ≤ 1) (hr : 4 * |a| * R ≤ B) (hx : |x| ≤ 1) :
        lower G.toGrid (fun i => f (a * G.node i)) ≤ f (a*x) + 5e-24 := by
    let v (i) := f (a * G.node i)
    have u : lower G.toGrid v ≤ G.apply x v := by
        apply Finset.sum_le_sum
        intro j _
        change _ ≤ coeff G.toGrid v j * Reference.mode x j
        split
        · next h => rw [h,Reference.mode,mul_one]
        apply neg_le.mp
        refine (neg_le_abs _).trans ?_
        rw [abs_mul]
        exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hx _)
    exact u.trans (sub_le_iff_le_add'.mp (le_trans (le_abs_self _) (interpolate G h hk ha hr hx)))

/-- The only real evaluations needed for a phase interval are at these
finitely many nodes. The margins allow both interpolation and quadrature. -/
structure Samples {p : ℕ} (G : Interpolate.Grid d)
        (V : Fin d → Fin ((p+1)+(p+1)+1) → Curve) (E : ℝ) (floor : Fin d → ℝ) : Prop where
    price : 1e6*E^2 + 5.3e-24 ≤ lower G (fun i => costAt (V i) - floor i)
    outer : ∀ l (j : Fin p), total G (fun i => jumpAt (V i) (place l j.succ)) + 5.1e-24 ≤ E
    pair : total G (fun i => imbalance (V i) (place false 0) (place true 0)) + 5.1e-24 ≤ E
    central : ∀ l, total G (fun i => jumpAt (V i) (place l 0)) + 5.1e-24 ≤ 1e-6

theorem cover {p : ℕ} {A : Fin ((p+1)+(p+1)+1) → Data.Row m} (h : Chart B D A)
        (hb : B ≤ 192) {c r E : ℝ} (hc : |c| ≤ 1) (hs : |r| ≤ 1)
        (G : Rule d R 5e-24) (ha : |a| ≤ 1) (hr : 4 * |a| * R ≤ B)
        (s : Samples (p := p) G.toGrid (fun i => panels D A (a*G.node i)) E
            (fun i => c + r*(a*G.node i)^2))
        (hx : |x| ≤ 1) : Physical.Test (m := p) (panels D A (a*x)) E (c+r*(a*x)^2) := by
    have b (j : Fin ((p+1)+(p+1))) := abs_bound G (h.jump j) (by norm_num) ha hr hx
    constructor
    · have z := lower_bound G (h.excess_lift hb hc hs) le_rfl ha hr hx
      unfold excess at z
      linarith only [z,s.price]
    · intro l j
      linarith only [b (place l j.succ),s.outer l j]
    · change |imbalance (panels D A (a*x)) (place false 0) (place true 0)| + _ ≤ _
      have z := abs_bound G (h.imbalance_lift (place false 0) (place true 0))
          (by norm_num) ha hr hx
      linarith only [z,s.pair]
    intro l
    linarith only [b (place l 0),s.central l]

open Interpolate.Cosine

/-- The half-angle formula doubles a checked cosine grid. The square root
is taken in the integers, and its rounding is checked by `lift_check`. -/
def halfAngle (z : ℤ) : ℤ :=
    let a := (S^2 + z*S).toNat / 2
    (Nat.iterate (fun r : ℕ => (r + a / r) / 2) 16 S.toNat : ℕ)

def nodes24 := paired (halfAngle ∘ nodes12)
def nodes78 := paired (halfAngle ∘ nodes39)

set_option maxRecDepth 16000 in
set_option maxHeartbeats 8000000 in
theorem good24 : Check nodes24 :=
    lift_check (by decide) good12 (v := halfAngle ∘ nodes12) (by decide +kernel)

set_option maxRecDepth 16000 in
set_option maxHeartbeats 16000000 in
theorem good78 : Check nodes78 :=
    lift_check (by decide) good39 (v := halfAngle ∘ nodes39) (by decide +kernel)

def grid12 : Rule 12 1200 5e-24 :=
    ⟨Interpolate.Cosine.grid (by decide) good12,by norm_num,by norm_num,2300,
        by norm_num,by norm_num,by norm_num⟩

def grid24 : Rule 24 48 5e-24 :=
    ⟨Interpolate.Cosine.grid (by decide) good24,by norm_num,by norm_num,80,
        by norm_num,by norm_num,by norm_num⟩

def grid78 : Rule 78 1.75 5e-24 :=
    ⟨Interpolate.Cosine.grid (by decide) good78,by norm_num,by norm_num,3.18,
        by norm_num,by norm_num,by norm_num⟩

def longChecks (b : Bool) (G : Interpolate.Grid d) (a E c : ℝ) :=
    Samples (p := 4) G (fun i => panels (10^15) (long b) (a*G.node i)) E
        (fun i => c + (1.06e-7/200^2)*(a*G.node i)^2)

def finalChecks := longChecks true grid12.toGrid (1/25) 3e-14 finalBase
def fixedChecks := longChecks false grid24.toGrid 1 2e-12 fixedFloor
def earlyChecks :=
    Samples (p := 3) grid78.toGrid (fun i => panels (10^14) short (1*grid78.node i)) 2e-12
        (fun i => earlyFloor + (1.058e-7*(3/16)^2)*(1*grid78.node i)^2)

theorem long_test (b : Bool) (G : Rule d R 5e-24) (ha : |a| ≤ 1) (hr : 4 * |a| * R ≤ 192)
        {E c : ℝ} (hc : |c| ≤ 1) (s : longChecks b G.toGrid a E c)
        {θ : ℝ} (e : a*x = 200*θ) (hx : |x| ≤ 1) :
        Physical.Test (m := 4) (Calibration.frame b θ).long E (c + 1.06e-7*θ^2) := by
    have h : Chart 192 (10^15) (long b) :=
        ⟨by norm_num,long_valid b,long_good b,le_rfl⟩
    have u := cover h le_rfl hc (r := 1.06e-7/200^2) (by norm_num) G ha
        (by push_cast; exact hr) s hx
    rw [show (Calibration.frame b θ).long = panels (10^15) (long b) (a*x) by
            rw [e]; exact funext (long_eq b θ),
        show c+1.06e-7*θ^2 = c+(1.06e-7/200^2)*(a*x)^2 by rw [e]; ring]
    exact u

theorem final_trial (s : finalChecks) (q : Six) (h : finalZone q) :
        Trial (m := 4) (movingBoard q) 3e-14 (finalBase + 1.06e-7*(midpoint q.toFirst)^2) := by
    apply Physical.final_trial _ q h
    intro θ hθ
    exact long_test true grid12 (a := 1/25) (x := 5000*θ) (θ := θ)
        (by norm_num) (by norm_num) (by norm_num [finalBase]) s (by ring)
        (by rw [abs_mul]; norm_num; linarith)

theorem fixed_trial (s : fixedChecks) (q : Six) (h : fixedZone q) :
        Trial (m := 4) (fixedBoard q) 2e-12 (fixedFloor + 1.06e-7*(midpoint q.toFirst)^2) := by
    apply Physical.fixed_trial _ q h
    intro θ hθ
    exact long_test false grid24 (a := 1) (x := 200*θ) (θ := θ)
        (by norm_num) (by norm_num) (by norm_num [fixedFloor]) s (by ring)
        (by rw [abs_mul]; norm_num; linarith)

theorem early_trial (s : earlyChecks) (e : Extended) (h : ∀ l, RankBox e l) (v : Moving e) :
        Trial (m := 3) (early e) 2e-12 (earlyFloor + 1.058e-7*(midpoint e.toFirst)^2) := by
    apply Physical.early_trial _ e h v
    intro θ hθ
    have w : Chart 7 (10^14) short := ⟨by norm_num,short_valid,short_good,by decide⟩
    have hx : |16*θ/3| ≤ 1 := by rw [abs_div,abs_mul]; norm_num; linarith
    have u := cover w (by norm_num) (c := earlyFloor) (r := 1.058e-7*(3/16)^2)
        (by norm_num [earlyFloor]) (by norm_num) grid78 (a := 1)
        (by norm_num) (by norm_num) s hx
    rw [show (Nine.atPhase θ).short = panels (10^14) short (1*(16*θ/3)) by
            rw [one_mul]; exact funext (short_eq θ),
        show earlyFloor + 1.058e-7*θ^2 =
            earlyFloor + 1.058e-7*(3/16)^2*(1*(16*θ/3))^2 by ring]
    exact u

end

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Phase

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Tabulate

open Cal CalSheetResidual CalSheetResidual.Source CalSheetResidual.Data
open CalSheetResidual.Numeric CalSheetNumeric.Physical
open CoreStartBase.Source.Fixed (decay sreal decay_spec)
open CoreStartBase.Source.Fixed renaming value → quantized
open Real (exp)
set_option maxRecDepth 4096
set_option maxHeartbeats 1200000

noncomputable section

variable {P Q : Panel} {c : Fraction} {j : ℕ} {s : Bool}

/-- All three moments are needed on one and the same observation lattice.
A common exponential tilt makes each contribution a decreasing geometric
sequence. Splitting the lattice allows use of the 513-digit packing rule. -/
def offset (s : Bool) (i : ℕ) := sign s * i / 40

def tiltAt (i : ℕ) := exp (((i:ℝ)/40)^2/2 - 11*i/40) / 8

def encode (a : Atom) (k : ℕ) : Atom :=
    let r := a.rate.times ⟨6,5,by decide⟩
    {a with height := a.height.add (r.times ⟨k,1,by decide⟩), rate := r}

theorem encode_valid {a : Atom} (h : a.Valid) (k : ℕ) : (encode a k).Valid := by
    refine ⟨h.1,?_,?_,h.2.2.2⟩
    · simp only [encode,Fraction.real_add,Fraction.real_times]
      exact add_nonneg h.2.1 (mul_nonneg (mul_nonneg h.2.2.1 (by norm_num [Fraction.real]))
          (by simp [Fraction.real]))
    simp only [encode,Fraction.real_times]
    exact mul_nonneg h.2.2.1 (by norm_num [Fraction.real])

theorem encoded (a : Atom) (k j : ℕ) :
        (encode a k).exact j =
        a.mass.real * exp (-a.height.real) * exp (-(a.rate.real * (6/5)))^(k+j) := by
    simp only [Atom.exact,encode,Fraction.real_add,Fraction.real_times,
        show (Fraction.mk 6 5 (by decide)).real = 6/5 by norm_num [Fraction.real],
        show (Fraction.mk k 1 (by decide)).real = k by simp [Fraction.real]]
    rw [neg_add,Real.exp_add,pow_add,← Real.exp_nat_mul _ k]
    rw [show -(a.rate.real * (6/5)*k) = (k:ℝ)*-(a.rate.real * (6/5)) by ring]
    ring

def block (P : Panel) (c : Fraction) (s : Bool) (k : ℕ) (i : Fin 72) :=
    encode (atom P c s i) k

def proximity (P : Panel) (c : Fraction) := |CalSheetResidual.center P.curve - c.real| ≤ 10

variable {k : ℕ}

theorem valid (h : CalSheetResidual.Band P.curve) (e : proximity P c) (i : Fin 72) :
        (block P c s k i).Valid :=
    encode_valid (atom_valid h e _ _) _

theorem tilt_eq (x d r : ℝ) (s : Bool) (j : ℕ) :
        r/8 * exp (-(x*x/50 + d*d/2)) * exp (-((11-sign s*d)/48*(6/5)))^j =
            tiltAt j * (r * exp (-(x^2/50 + (offset s j-d)^2/2))) := by
    rw [← Real.exp_nat_mul,mul_assoc,← Real.exp_add,tiltAt,
        show ∀ a b y : ℝ, a/8 * (b * y) = b/8 * (a*y) by intros; ring,← Real.exp_add]
    congr 2
    cases s <;> simp [offset,sign] <;> ring

theorem sign_eq (s : Bool) (d : Fraction) :
        (if s then d.neg else d).real = sign s * d.real := by
    cases s <;> simp [sign,Fraction.real_neg]

theorem block_exact (h : CalSheetResidual.Band P.curve) (i : Fin 72) :
        (block P c s k i).exact j =
            tiltAt (k+j) * weightAt P.curve (c.real + offset s (k+j)) i := by
    rw [block,encoded]
    simp only [atom,Fraction.real_portion,Fraction.real_add,Fraction.real_times,
        Fraction.real_sub,sign_eq,P.loc_eq,P.signal_eq h,P.width_eq,
        show (argument i).real = abscissa i from rfl,show (share i).real = weight i from rfl,
        show (Fraction.mk 11 1 (by decide)).real = 11 by norm_num [Fraction.real],
        weightAt,Source.gaussian,Nat.cast_ofNat]
    rw [tilt_eq,show offset s (k+j) - (action P.curve (abscissa i) - c.real) =
        c.real + offset s (k+j) - action P.curve (abscissa i) by ring]

def divisor (n : ℕ) := decay (880*n-n*n) 3200

theorem divisor_spec (h : j ≤ 800) :
        1e-28 ≤ quantized (divisor j) ∧ |quantized (divisor j) - 8*tiltAt j| ≤ 1e-134 := by
    have t := (decay_spec (880*j-j*j) (by norm_num : 0 < 3200)).2
    rw [Nat.cast_sub (Nat.mul_le_mul_right j (by omega)),Nat.cast_mul,
        Nat.cast_mul,Nat.cast_ofNat,Nat.cast_ofNat,
        show -((880*(j:ℝ)-j*j)/3200) = ((j:ℝ)/40)^2/2 - 11*j/40 by ring] at t
    have b : exp 61 ≤ 2.719^61 := by
        rw [show (61:ℝ) = (61:ℕ)*1 by norm_num,Real.exp_nat_mul]
        exact pow_le_pow_left₀ (Real.exp_pos _).le
            (Real.exp_one_lt_d9.le.trans (by norm_num)) _
    have f : 2e-28 ≤ exp (((j:ℝ)/40)^2/2 - 11*j/40) := by
        refine le_trans (b := exp (-61)) ?_ (Real.exp_le_exp.mpr ?_)
        · rw [Real.exp_neg,← one_div,le_div_iff₀ (Real.exp_pos _)]
          linarith only [b]
        linarith only [sq_nonneg ((j:ℝ)/40-11)]
    unfold divisor tiltAt
    rw [mul_div_cancel₀ _ (by norm_num : (8:ℝ) ≠ 0)]
    exact ⟨by linarith only [f,abs_le.mp t],t⟩

def unpack (d b : ℕ) := 8*(b:ℝ)/(d*U)

theorem unscale {z : ℝ} {b : ℕ} (h : j ≤ 800) (hz : |z| ≤ 1e6)
        (e : |quantized b/U - tiltAt j*z| ≤ 1e-112) :
        |unpack (divisor j) b - z| ≤ 1e-82 := by
    obtain ⟨t,r⟩ := divisor_spec h
    have p : 0 < quantized (divisor j) := by linarith only [t]
    have q : unpack (divisor j) b * quantized (divisor j) = 8*(quantized b/U) := by
        have a : (0:ℝ) < divisor j := (div_pos_iff_of_pos_right sreal).mp p
        have u : (0:ℝ) < U := by norm_num [U]
        unfold unpack quantized
        field_simp
    apply le_of_mul_le_mul_right _ p
    rw [← abs_of_pos p,← abs_mul,abs_of_pos p,sub_mul,q]
    have w : |(quantized (divisor j)-8*tiltAt j)*z| ≤ 1e-134*1e6 := by
        rw [abs_mul]
        exact mul_le_mul r hz (abs_nonneg _) (by norm_num)
    rw [abs_le]
    constructor <;> linarith only [t,abs_le.mp w,abs_le.mp e]

inductive Moment
    | mass
    | first
    | second

def unitWeight (l : ℕ) : Moment → ℕ
    | .mass => U
    | .first => l
    | .second => l^2 / (110*U)

def test (a : ℝ) : Moment → ℝ
    | .mass => 1
    | .first => 60+a
    | .second => (60+a)^2 / 110

theorem cap {l : ℕ} (hl : l ≤ 110*U) (m : Moment) : unitWeight l m ≤ 110*U := by
    cases m
    · exact Nat.le_mul_of_pos_left _ (by decide)
    · exact hl
    apply (Nat.div_le_div_right (Nat.pow_le_pow_left hl 2)).trans
    rw [sq,Nat.mul_div_cancel _ (by norm_num [U])]

theorem test_cap {a : ℝ} (h : |a| ≤ 40) (m : Moment) : |test a m| ≤ 110 := by
    have v : |60+a| ≤ 100 := by rw [abs_le]; constructor <;> linarith only [abs_le.mp h]
    cases m
    · norm_num [test]
    · exact v.trans (by norm_num)
    rw [test,abs_div,abs_of_pos (by norm_num : (0:ℝ) < 110),abs_pow]
    nlinarith only [pow_le_pow_left₀ (abs_nonneg _) v 2]

theorem weight_error (h : CalSheetResidual.Band P.curve) (i : Fin 72) (m : Moment) :
        |(unitWeight (block P c s k i).level m:ℝ)/U -
            test (action P.curve (abscissa i)) m| ≤ 5e-122 := by
    let l := (atom P c s i).level
    let a := 60 + action P.curve (abscissa i)
    have e : |(l:ℝ)/U - a| ≤ 1e-122 := level_error h c s i
    have u : (0:ℝ) < U := by norm_num [U]
    cases m
    · rw [unitWeight,test,div_self u.ne']
      norm_num
    · exact e.trans (by norm_num)
    have w : |(l:ℝ)/U + a| ≤ 210 := by
        have q : |a| ≤ 100 := by
            unfold a
            rw [abs_le]
            constructor <;> linarith only [abs_le.mp (action_bound h i)]
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp q,abs_le.mp e]
    have b : |((l:ℝ)/U-a)*((l:ℝ)/U+a)| ≤ 1e-122*210 := by
        rw [abs_mul]
        exact mul_le_mul e w (abs_nonneg _) (by norm_num)
    have z := div_le_div_of_nonneg_right
        (CoreStartBase.Source.Fixed.rounded (l^2) (by norm_num [U] : 0 < 110*U)) u.le
    rw [← abs_of_pos u,← abs_div,abs_of_pos u,sub_div,Nat.cast_pow,Nat.cast_mul,
        Nat.cast_ofNat,show (l:ℝ)^2/(110*U)/U = ((l:ℝ)/U)^2/110 by ring] at z
    change |((l^2 / (110*U):ℕ):ℝ)/U - a^2/110| ≤ _
    have v : 1/(U:ℝ) ≤ 1e-122 := by norm_num [U]
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp z,v,abs_le.mp b]

def panelGrid (P : Panel) (c : Fraction) (s : Bool) (k : ℕ) (m : Moment) :=
    let f := block P c s k
    ∑ i, (f i).grid * unitWeight (f i).level m

def integral (p : Curve) (y : ℝ) (m : Moment) :=
    ∑ i, weightAt p y i * test (action p (abscissa i)) m

private theorem source_node_bound : ∀ i, |(Source.nodes i).1| ≤ Source.unit ∧
        0 ≤ (Source.nodes i).2 ∧ (Source.nodes i).2 ≤ Source.unit := by
    decide +kernel

private theorem source_node_mem (i : Fin 72) :
        |Source.abscissa i| ≤ 1 ∧ 0 ≤ Source.weight i ∧ Source.weight i ≤ 1 := by
    have u : (0:ℝ) < Source.unit := by norm_num [Source.unit]
    rw [Source.abscissa, Source.weight, abs_div, abs_of_pos u, div_le_one u, div_le_one u]
    exact ⟨by exact_mod_cast (source_node_bound i).1,
        div_nonneg (by exact_mod_cast (source_node_bound i).2.1) u.le,
        by exact_mod_cast (source_node_bound i).2.2⟩

theorem weight_cap {r : Curve} (h : CalSheetResidual.Band r) (i : Fin 72) (y : ℝ) :
        |weightAt r y i| ≤ 5 := by
    rw [abs_of_nonneg (Source.nonneg h _ _)]
    refine (mul_le_of_le_one_right (mul_nonneg (by linarith [h.length.1])
        (source_node_mem i).2.1) ?_).trans ?_
    · rw [gaussian,Real.exp_le_one_iff]
      exact neg_nonpos.mpr (by positivity)
    exact (mul_le_of_le_one_right (by linarith [h.length.1]) (source_node_mem i).2.2).trans
        h.length.2

theorem panel_error (h : CalSheetResidual.Band P.curve) (e : proximity P c)
        (hj : j < 513) (t : k+j ≤ 800) (m : Moment) :
        |unpack (divisor (k+j)) (digit (panelGrid P c s k m) j) -
            integral P.curve (c.real + offset s (k+j)) m| ≤ 1e-82 := by
    let f := block P c s k
    let y := c.real + offset s (k+j)
    have v (i : Fin 72) : (f i).Valid := valid h e i
    refine unscale t ?_ ?_
    · refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
      refine le_trans (b := ∑ _ : Fin 72, (5:ℝ)*110) (Finset.sum_le_sum fun i _ => ?_)
          (by norm_num)
      rw [abs_mul]
      exact mul_le_mul (weight_cap h i _) (test_cap (action_bound h i) m) (abs_nonneg _)
          (by norm_num)
    have g : digit (panelGrid P c s k m) j =
            ∑ i, (f i).atSite j * unitWeight (f i).level m :=
        recover f v j hj _ (fun i => cap (v i).2.2.2 m)
    rw [g,quantized,Nat.cast_sum,Finset.sum_div,Finset.sum_div,integral,Finset.mul_sum,
        ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    refine le_trans (b := ∑ _ : Fin 72, (6e-122:ℝ)) (Finset.sum_le_sum fun i _ => ?_)
        (by norm_num)
    let a := (f i).atSite j
    let b := unitWeight (f i).level m
    let x := test (action P.curve (abscissa i)) m
    have l : |quantized a| ≤ 1 := CoreStartBase.Source.Fixed.val_le (entry_bound (v i) _)
    have z : |quantized a * ((b:ℝ)/U-x)| ≤ 1*5e-122 := by
        rw [abs_mul]
        exact mul_le_mul l (weight_error h i m) (abs_nonneg _) (by norm_num)
    have w := entry_error (v i) hj
    unfold f at w
    rw [block_exact h] at w
    have r : |(quantized a-tiltAt (k+j)*weightAt P.curve y i)*x| ≤ 3e-131*110 := by
        rw [abs_mul]
        exact mul_le_mul w (test_cap (action_bound h i) m) (abs_nonneg _) (by norm_num)
    change |((a*b:ℕ):ℝ)/CoreStartBase.Source.Fixed.scale/U -
        tiltAt (k+j)*(weightAt P.curve y i*x)| ≤ _
    rw [Nat.cast_mul,mul_div_right_comm,mul_div_assoc]
    change |quantized a*((b:ℝ)/U) - tiltAt (k+j)*(weightAt P.curve y i*x)| ≤ _
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp z,abs_le.mp r]

theorem first_bound (h : CalSheetResidual.Band P.curve) (e : proximity P c) (hj : j < 513) :
        digit (panelGrid P c s k .first) j ≤ 110*digit (panelGrid P c s k .mass) j := by
    let f := block P c s k
    have v (i : Fin 72) : (f i).Valid := valid h e i
    have g (m : Moment) : digit (panelGrid P c s k m) j =
            ∑ i, (f i).atSite j * unitWeight (f i).level m :=
        recover f v j hj _ (fun i => cap (v i).2.2.2 m)
    rw [g,g,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    rw [mul_left_comm]
    exact Nat.mul_le_mul_left _ (v i).2.2.2

def data (P Q : Panel) (c : Fraction) (s : Bool) (k j : ℕ) (m : Moment) :=
    digit (panelGrid P c s k m) j + digit (panelGrid Q c s k m) j

/-- The predictor is evaluated as a fraction. When all the integer masses
vanish, both moments vanish. The identity used below then still holds. -/
structure Site where
    div : ℕ
    m : ℕ
    f : ℕ
    t : ℕ

def site (P Q : Panel) (c : Fraction) (s : Bool) (k j : ℕ) : Site :=
    let a := data P Q c s k j
    ⟨divisor (k+j),a .mass,a .first,a .second⟩

namespace Site

def mean (a : Site) : Fraction :=
    ⟨a.f, max 1 (a.m:ℤ), lt_max_of_lt_left (by decide)⟩

def mass (a : Site) := unpack a.div a.m
def first (a : Site) := unpack a.div a.f
def second (a : Site) := unpack a.div a.t

theorem link {a : Site} (h : a.f ≤ 110*a.m) :
        |a.mean.real| ≤ 110 ∧ a.mass * a.mean.real = a.first := by
    by_cases q : a.m = 0
    · have v : a.f = 0 := by omega
      simp [mean,Fraction.real,mass,first,unpack,q,v]
    have v : 1 ≤ (a.m:ℤ) := by omega
    have p : 0 < (a.m:ℝ) := by exact_mod_cast (Nat.pos_of_ne_zero q)
    simp only [mass,first,unpack,mean,Fraction.real,max_eq_right v,Int.cast_natCast]
    constructor
    · rw [abs_of_nonneg (by positivity),div_le_iff₀ p]
      exact_mod_cast h
    rw [div_mul_eq_mul_div,mul_assoc,mul_div_cancel₀ _ p.ne']

end Site

def weightSum (p q : Curve) (y : ℝ) := massAt p y + massAt q y
def signalSum (p q : Curve) (y : ℝ) := amount p y + amount q y
def squareSum (p q : Curve) (y : ℝ) := Physical.second p y + Physical.second q y

structure Matches (a : Site) (p q : Curve) (y : ℝ) : Prop where
    level : a.f ≤ 110*a.m
    mass : |a.mass - weightSum p q y| ≤ 2e-82
    first : |a.first - (signalSum p q y + 60*weightSum p q y)| ≤ 2e-82
    second : |110*a.second - (squareSum p q y + 120*signalSum p q y +
        3600*weightSum p q y)| ≤ 3e-80

theorem matches_site (p : CalSheetResidual.Band P.curve) (q : CalSheetResidual.Band Q.curve)
        (u : proximity P c) (v : proximity Q c) (hj : j < 513) (t : k+j ≤ 800) :
        Matches (site P Q c s k j) P.curve Q.curve (c.real + offset s (k+j)) := by
    let y := c.real + offset s (k+j)
    let A (m) := unpack (divisor (k+j)) (data P Q c s k j m)
    have g (m) : |A m - (integral P.curve y m + integral Q.curve y m)| ≤ 2e-82 := by
        have e := panel_error (s := s) p u hj t m
        have f := panel_error (s := s) q v hj t m
        unfold A data
        rw [show ∀ d b w : ℕ, unpack d (b+w) = unpack d b + unpack d w by
            intros; rw [unpack,Nat.cast_add,mul_add,add_div]; rfl]
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp e,abs_le.mp f]
    have a (r : Curve) : integral r y .mass = massAt r y := by simp [integral,test,massAt]
    have b (r : Curve) : integral r y .first = amount r y + 60*massAt r y := by
        rw [integral,amount,massAt,Finset.mul_sum,← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl fun _ _ => by rw [test]; ring
    have d (r : Curve) : 110*integral r y .second =
            Physical.second r y + 120*amount r y + 3600*massAt r y := by
        simp only [integral,Physical.second,amount,massAt,Finset.mul_sum,
            ← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl fun _ _ => by rw [test]; ring
    constructor
    · change data _ _ _ _ _ _ _ ≤ 110*data _ _ _ _ _ _ _
      unfold data
      rw [mul_add]
      exact Nat.add_le_add (first_bound p u hj) (first_bound q v hj)
    · have l := g .mass
      rw [a,a] at l
      exact l
    · change |A .first - (signalSum _ _ y + 60*weightSum _ _ y)| ≤ _
      have l := g .first
      rw [b,b] at l
      unfold signalSum weightSum
      rw [abs_le]
      constructor <;> linarith only [abs_le.mp l]
    change |110*A .second - (squareSum _ _ y + 120*signalSum _ _ y +
        3600*weightSum _ _ y)| ≤ _
    unfold squareSum signalSum weightSum
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp (g .second),d P.curve,d Q.curve]

variable {a : Site} {p q : Curve} {y : ℝ}

theorem scaled_predict (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q)
        (y : ℝ) : weightSum p q y * predict p q y = signalSum p q y :=
    mul_div_cancel₀ _ (add_pos (mass_pos hp y) (mass_pos hq y)).ne'

theorem controlled (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q)
        (h : Matches a p q y) :
        |weightSum p q y*(a.mean.real-(60+predict p q y))| ≤ 3e-80 := by
    have g := Site.link h.level
    have t : |(a.mass - weightSum p q y)*a.mean.real| ≤ 2e-82*110 := by
        rw [abs_mul]
        exact mul_le_mul h.mass g.1 (abs_nonneg _) (by norm_num)
    rw [abs_le]
    constructor <;> linarith only [g.2,abs_le.mp t,abs_le.mp h.first,scaled_predict hp hq y]

theorem price_error (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q)
        (h : Matches a p q y) :
        |(110*a.second - a.first*a.mean.real) -
            (squareSum p q y - signalSum p q y * predict p q y)| ≤ 4e-78 := by
    have g := Site.link h.level
    have t : |(a.first - (signalSum p q y + 60*weightSum p q y))*a.mean.real| ≤ 2e-82*110 := by
        rw [abs_mul]
        exact mul_le_mul h.first g.1 (abs_nonneg _) (by norm_num)
    have z : |60+predict p q y| ≤ 100 := by
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp (predict_bound hp hq y)]
    have b : |(weightSum p q y*(a.mean.real-(60+predict p q y)))*(60+predict p q y)| ≤
            3e-80*100 := by
        rw [abs_mul]
        exact mul_le_mul (controlled hp hq h) z (abs_nonneg _) (by norm_num)
    rw [mul_right_comm,mul_add,mul_comm (weightSum p q y) 60,scaled_predict hp hq] at b
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp h.second,abs_le.mp t,abs_le.mp b,
        scaled_predict hp hq y]

def unitAtom (c v : Fraction) (s : Bool) : Atom :=
    let d := v.sub c
    let y := if s then d.neg else d
    ⟨⟨1,8,by decide⟩,(d.times d).portion 2 (by decide),
        ((Fraction.mk 11 1 (by decide)).sub y).portion 48 (by decide),0⟩

variable {v : Fraction}

theorem unit_valid (h : |v.real-c.real| ≤ 6) (s : Bool) : (unitAtom c v s).Valid := by
    refine ⟨by norm_num [unitAtom,Fraction.real],?_,?_,Nat.zero_le _⟩
    · simp only [unitAtom,Fraction.real_portion,Fraction.real_times]
      exact div_nonneg (mul_self_nonneg _) (by positivity)
    simp only [unitAtom,Fraction.real_portion,Fraction.real_sub,sign_eq,
        show (Fraction.mk 11 1 (by decide)).real = 11 by norm_num [Fraction.real]]
    apply div_nonneg _ (by positivity)
    cases s <;> simp only [sign,if_true,Bool.false_eq_true,if_false] <;>
        linarith only [abs_le.mp h]

def pointGrid (c v : Fraction) (s : Bool) (k : ℕ) :=
    (encode (unitAtom c v s) k).grid * U

theorem unit_error (h : |v.real-c.real| ≤ 6) (hj : j < 513) (t : k+j ≤ 800) :
        |unpack (divisor (k+j)) (digit (pointGrid c v s k) j) -
            exp (-((c.real+offset s (k+j)-v.real)^2/2))| ≤ 1e-82 := by
    let a := encode (unitAtom c v s) k
    have ok : a.Valid := encode_valid (unit_valid h _) _
    have u : digit (pointGrid c v s k) j = a.atSite j * U := by
        have z := recover (fun _ => a) (fun _ => ok) j hj (fun i => if i = 0 then U else 0)
            (by intro i; dsimp only; split <;> omega)
        simpa only [mul_ite,mul_zero,Finset.sum_ite_eq',Finset.mem_univ,if_true] using z
    have r : a.exact j = tiltAt (k+j)*exp (-((c.real+offset s (k+j)-v.real)^2/2)) := by
        unfold a
        rw [encoded]
        simp only [unitAtom,Fraction.real_portion,Fraction.real_sub,Fraction.real_times,
            sign_eq,show (Fraction.mk 11 1 (by decide)).real = 11 by norm_num [Fraction.real],
            show (Fraction.mk 1 8 (by decide)).real = 1/8 by norm_num [Fraction.real],
            Nat.cast_ofNat]
        have f := tilt_eq 0 (v.real-c.real) 1 s (k+j)
        rw [show offset s (k+j)-(v.real-c.real) = c.real+offset s (k+j)-v.real by ring] at f
        simpa only [zero_mul,zero_div,zero_add,zero_pow (by decide : 2 ≠ 0),one_mul] using f
    apply unscale t
    · rw [Real.abs_exp]
      exact (Real.exp_le_one_iff.mpr (neg_nonpos.mpr (by positivity))).trans (by norm_num)
    have w := entry_error ok hj
    rw [r] at w
    rw [u,quantized,Nat.cast_mul,mul_div_right_comm,mul_div_cancel_right₀ _
        (by norm_num [U] : (U:ℝ) ≠ 0)]
    exact w.trans (by norm_num)

def endpoint (P : Panel) (b : Bool) := P.signal ⟨if b then 1 else -1,1,by decide⟩

theorem endpoint_eq (h : CalSheetResidual.Band P.curve) (b : Bool) :
        (endpoint P b).real = Phase.endValue P.curve b := by
    rw [endpoint,P.signal_eq h]
    have l : point P.curve (-1) = P.curve.a := by unfold point half; ring
    have r : point P.curve 1 = P.curve.b := by unfold point half; ring
    cases b <;> norm_num [Phase.endValue,Fraction.real,action,l,r,Curve.low,Curve.high]

def pivot (P Q : Panel) := ((endpoint P false).add (endpoint Q true)).portion 2 (by decide)

theorem pivot_eq (p : CalSheetResidual.Band P.curve) (q : CalSheetResidual.Band Q.curve) :
        (pivot P Q).real = origin P.curve Q.curve := by
    rw [pivot,Fraction.real_portion,Fraction.real_add,endpoint_eq p,endpoint_eq q]
    norm_num [origin,Phase.endValue]

def nearby (p q : Curve) (u : ℝ) :=
    |u-CalSheetResidual.center p| ≤ 0.14 ∨ |u-CalSheetResidual.center q| ≤ 0.14

theorem endpoint_error (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q)
        (h : Matches a p q y) {w u : ℝ} (hu : nearby p q u) (hy : |y-u| ≤ 26)
        (hw : |w-exp (-((y-u)^2/2))| ≤ 1e-82) :
        |w*(a.mean.real-(60+u))^2 - exp (-((y-u)^2/2))*(predict p q y-u)^2| ≤ 1e-53 := by
    have d : phi (y-u) ≤ 1e23*weightSum p q y := by
        unfold weightSum
        rcases hu with b|b
        · linarith only [weighted_density hp b hy,mass_pos hq y]
        linarith only [weighted_density hq b hy,mass_pos hp y]
    rw [phi_exp (y-u)] at d
    have t : exp (-((y-u)^2/2)) ≤ 1e24*weightSum p q y := by
        linarith only [d,mul_le_mul_of_nonneg_right
            (show 0.1 ≤ phi 0 by linarith only [phi_zero_gt]) (Real.exp_pos (-((y-u)^2/2))).le]
    have r : |u| ≤ 40 := by
        rcases hu with b|b <;> rw [abs_le] <;>
            constructor <;> linarith only [abs_le.mp b,abs_le.mp hp.signal,abs_le.mp hq.signal]
    have z : |a.mean.real-(60+u)| ≤ 210 := by
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp (Site.link h.level).1,abs_le.mp r]
    have e : |(w-exp (-((y-u)^2/2)))*(a.mean.real-(60+u))^2| ≤ 1e-82*210^2 := by
        rw [abs_mul,abs_pow]
        exact mul_le_mul hw (pow_le_pow_left₀ (abs_nonneg _) z _) (by positivity) (by norm_num)
    have b : |a.mean.real-(60+u)+(predict p q y-u)| ≤ 300 := by
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp z,abs_le.mp r,abs_le.mp (predict_bound hp hq y)]
    let G := exp (-((y-u)^2/2))
    have l : |G*(a.mean.real-(60+predict p q y))| ≤ 1e24*3e-80 := by
        have f := controlled hp hq h
        have p : 0 ≤ weightSum p q y := (add_pos (mass_pos hp y) (mass_pos hq y)).le
        rw [abs_mul,abs_of_nonneg p] at f
        rw [abs_mul,abs_of_pos (Real.exp_pos _)]
        exact (mul_le_mul_of_nonneg_right t (abs_nonneg _)).trans
            (by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left f (by norm_num))
    have j := mul_le_mul l b (abs_nonneg _) (by norm_num)
    rw [← abs_mul] at j
    unfold G at j
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp j,abs_le.mp e]

open CoreStartBase.Source.Fixed.Pi (constant)
open CalSheetNumeric.Observation (pitch)

def precision : ℤ := 10^42

def real (n : ℤ) := (n:ℝ)/precision

theorem round (z : Fraction) : |real (z.round precision)-z.real| ≤ 1e-42 := by
    exact (z.round_error (by norm_num [precision])).trans (by norm_num [precision])

def normal : Fraction := ⟨constant,10^90,by decide⟩
def base := normal.portion 5 (by decide)
def factor := base.times normal

theorem normal_error : |normal.real-phi 0| ≤ 1e-90 := by
    simpa only [normal,Fraction.real,Int.cast_natCast,Int.cast_pow,Int.cast_ofNat]
        using CoreStartBase.Source.Fixed.Pi.density

theorem density_eq : Physical.density = phi 0/5 := by
    rw [Physical.density,phi_zero_eq,show 50*Real.pi = 5^2*(2*Real.pi) by ring,
        Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 5^2),Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 5)]
    ring

theorem base_error : |base.real-Physical.density| ≤ 1e-90 := by
    rw [base,Fraction.real_portion,density_eq,Nat.cast_ofNat,← sub_div,abs_div]
    norm_num
    linarith only [normal_error]

theorem mul_error {a b x y r t u v : ℝ} (ha : |a| ≤ r) (hy : |y| ≤ t)
        (ex : |a-x| ≤ u) (ey : |b-y| ≤ v) :
        |a*b-x*y| ≤ r*v + u*t := by
    have s := mul_le_mul ha ey (abs_nonneg _) ((abs_nonneg _).trans ha)
    have e := mul_le_mul ex hy (abs_nonneg _) ((abs_nonneg _).trans ex)
    rw [← abs_mul] at s e
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp s,abs_le.mp e]

theorem normal_bound : |normal.real| ≤ 1 := by norm_num [normal,Fraction.real,constant]

theorem factor_error : |factor.real-Source.factor| ≤ 2e-90 := by
    have b : |base.real| ≤ 1 := by
        rw [base,Fraction.real_portion,abs_div,Nat.cast_ofNat]
        norm_num
        linarith only [normal_bound]
    have a : |phi 0| ≤ 1 := by rw [abs_of_pos (phi_pos _)]; linarith only [phi_zero_lt]
    rw [factor,Fraction.real_times]
    exact (mul_error b a base_error normal_error).trans (by norm_num)

def quantity (a : Site) : Fraction :=
    let m := max 1 a.m
    let z := ((110*a.t*m:ℕ):ℤ)-(a.f*a.f:ℕ)
    ⟨8*(constant^2:ℕ)*z,(max 1 a.div*U*m*(5*10^180):ℕ), by
        have p : 0 < m := lt_max_of_lt_left (by decide)
        have t : 0 < max 1 a.div := lt_max_of_lt_left (by decide)
        have u : 0 < U := by norm_num [U]
        positivity⟩

def charge (a : Site) := (quantity a).round precision

theorem quantity_eq (a : Site) (h : 0 < quantized a.div) :
        (quantity a).real = factor.real * (110*a.second-a.first*a.mean.real) := by
    have t : 0 < (a.div:ℝ) := (div_pos_iff_of_pos_right sreal).mp h
    have u : 1 ≤ a.div := Nat.cast_pos.mp t
    have p : (0:ℝ) < U := by norm_num [U]
    have m : (0:ℝ) < max 1 (a.m:ℝ) := lt_max_of_lt_left (by norm_num)
    simp only [quantity,Fraction.real,max_eq_right u,Site.second,Site.first,Site.mean,
        unpack,factor,base,Fraction.times,Fraction.portion,normal]
    push_cast
    field_simp

def riskNum (a : Site) (b : ℕ) (v : Fraction) :=
    let m := max 1 a.m
    let l := v.den.toNat
    let r := 60*v.den+v.num
    let e := (((a.f*l:ℕ):ℤ) - m*r).natAbs
    8*b*constant*e^2

def riskDen (a : Site) (v : Fraction) :=
    max 1 a.div*U*10^90*(max 1 a.m*v.den.toNat)^2

def risk (a : Site) (b : ℕ) (v : Fraction) : ℤ :=
    ((riskNum a b v * 10^42 / riskDen a v:ℕ):ℤ)

theorem risk_round (a : Site) (b : ℕ) (v : Fraction) (h : 0 < quantized a.div) :
        |real (risk a b v) - normal.real *
            (unpack a.div b*(a.mean.real-(60+v.real))^2)| ≤ 1e-42 := by
    have t : 0 < (a.div:ℝ) := (div_pos_iff_of_pos_right sreal).mp h
    have u : 1 ≤ a.div := Nat.cast_pos.mp t
    have p : (0:ℝ) < U := by norm_num [U]
    have m : (0:ℝ) < max 1 (a.m:ℝ) := lt_max_of_lt_left (by norm_num)
    have k : 0 < riskDen a v := by
        have x : 0 < v.den.toNat := by have := v.pos; omega
        have y : 0 < max 1 a.m := lt_max_of_lt_left (by decide)
        have w : 0 < U := by norm_num [U]
        unfold riskDen
        rw [max_eq_right u]
        positivity
    let f := Fraction.mk (riskNum a b v) (riskDen a v) (by exact_mod_cast k)
    have x : risk a b v = f.round precision := by
        rw [risk,Int.natCast_ediv]
        simp [f,Fraction.round,precision]
    have y : f.real = normal.real*(unpack a.div b*(a.mean.real-(60+v.real))^2) := by
        have l := v.positive
        have d : (v.den.toNat:ℝ) = (v.den:ℝ) := by
            rw [← Int.cast_natCast,Int.toNat_of_nonneg v.pos.le]
        simp only [f,Fraction.real,riskNum,riskDen,max_eq_right u,unpack,Site.mean,normal,
            Int.cast_natCast,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]
        push_cast
        rw [d,sq_abs]
        field_simp
    rw [x,← y]
    exact round f

theorem site_charge (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q)
        (h : Matches a p q y) (hd : 0 < quantized a.div) :
        |real (charge a) - optimum p q y| ≤ 2e-42 := by
    have l (r : Curve) (t : CalSheetResidual.Band r) :
            |Physical.second r y - amount r y * predict p q y| ≤ 2e6 := by
        rw [Physical.second,amount,Finset.sum_mul,← Finset.sum_sub_distrib]
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        refine le_trans (b := ∑ _ : Fin 72, (5:ℝ)*(40^2+40*40))
            (Finset.sum_le_sum fun i _ => ?_) (by norm_num)
        have u := weight_cap t i y
        rw [mul_assoc,← mul_sub,abs_mul]
        apply mul_le_mul u _ (abs_nonneg _) (by norm_num)
        refine (abs_sub _ _).trans ?_
        rw [abs_pow,abs_mul]
        exact add_le_add (pow_le_pow_left₀ (abs_nonneg _) (action_le t i) _)
            (mul_le_mul (action_le t i) (predict_bound hp hq y) (abs_nonneg _) (by norm_num))
    have b : |squareSum p q y - signalSum p q y * predict p q y| ≤ 4e6 := by
        unfold squareSum signalSum
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp (l p hp),abs_le.mp (l q hq)]
    have g : |factor.real| ≤ 1 := by norm_num [factor,base,normal,Fraction.real,
        Fraction.times,Fraction.portion,constant]
    have z := mul_error g b factor_error (price_error hp hq h)
    have e := round (quantity a)
    rw [quantity_eq _ hd] at e
    change |real (charge a) - factor.real * (110*a.second-a.first*a.mean.real)| ≤ _ at e
    rw [abs_le]
    unfold optimum
    unfold squareSum signalSum at z
    constructor <;> linarith only [abs_le.mp e,abs_le.mp z]

theorem site_risk {b : ℕ} {v : Fraction}
        (hp : CalSheetResidual.Band p) (hq : CalSheetResidual.Band q) (h : Matches a p q y)
        (hd : 0 < quantized a.div) (hu : nearby p q v.real) (hy : |y-v.real| ≤ 26)
        (ht : |unpack a.div b-exp (-((y-v.real)^2/2))| ≤ 1e-82) :
        |real (risk a b v) - phi (y-v.real)*(predict p q y-v.real)^2| ≤ 2e-42 := by
    have r : |v.real| ≤ 40 := by
        rcases hu with u|u <;> rw [abs_le] <;>
            constructor <;> linarith only [abs_le.mp u,abs_le.mp hp.signal,abs_le.mp hq.signal]
    have u : |exp (-((y-v.real)^2/2))*(predict p q y-v.real)^2| ≤ 1e4 := by
        rw [abs_mul,Real.abs_exp,abs_pow]
        refine (mul_le_of_le_one_left (by positivity)
            (Real.exp_le_one_iff.mpr (neg_nonpos.mpr (by positivity)))).trans ?_
        have k : |predict p q y-v.real| ≤ 80 :=
            (abs_sub _ _).trans (by linarith only [r,predict_bound hp hq y])
        exact (pow_le_pow_left₀ (abs_nonneg _) k _).trans (by norm_num)
    have z := mul_error normal_bound u normal_error (endpoint_error hp hq h hu hy ht)
    have w := risk_round a b v hd
    rw [phi_exp (y-v.real),abs_le,mul_assoc]
    constructor <;> linarith only [abs_le.mp w,abs_le.mp z]

def row (f : Bool → ℕ → ℕ → ℤ) (s : Bool) (j : ℕ) :=
    if j < 513 then f s 0 j else f s 513 (j-513)

def ledger (f : Bool → ℕ → ℕ → ℤ) :=
    row f false 0 + ∑ j ∈ Finset.range 800, (row f false (j+1) + row f true (j+1))

def average (f : Bool → ℕ → ℕ → ℤ) := ledger f / 40

theorem real_add (a b : ℤ) : real (a+b) = real a + real b := by
    rw [real,real,real,Int.cast_add,add_div]

theorem real_sub (a b : ℤ) : real (a-b) = real a - real b := by
    rw [real,real,real,Int.cast_sub,sub_div]

theorem ledger_error {f : Bool → ℕ → ℕ → ℤ} {g : ℝ → ℝ}
        (h : ∀ s k j, j < 513 → k+j ≤ 800 →
            |real (f s k j)-g (offset s (k+j))| ≤ 2e-42) :
        |real (average f) - Frozen.grid 800 pitch g| ≤ 1e-40 := by
    have r (s : Bool) (j : ℕ) (hj : j ≤ 800) :
            |real (row f s j)-g (offset s j)| ≤ 2e-42 := by
        rw [row]
        split
        · next a => simpa only [zero_add] using h s 0 j a (by omega)
        next a =>
            have z := h s 513 (j-513) (by omega) (by omega)
            rwa [Nat.add_sub_of_le (le_of_not_gt a)] at z
    have w : |real (row f false 0)-g 0| ≤ 2e-42 := by
        simpa [offset] using r false 0 (by decide)
    have e (i : Fin 800) :
            |real (row f false (i.val+1)+row f true (i.val+1)) -
                (g (Frozen.site pitch i) + g (-Frozen.site pitch i))| ≤ 4e-42 := by
        have l := r false (i.val+1) i.isLt
        have u := r true (i.val+1) i.isLt
        rw [show offset false (i.val+1) = Frozen.site pitch i by
            simp [offset,sign,Frozen.site,pitch]; ring] at l
        rw [show offset true (i.val+1) = -Frozen.site pitch i by
            simp [offset,sign,Frozen.site,pitch]; ring] at u
        rw [real_add,abs_le]
        constructor <;> linarith only [abs_le.mp l,abs_le.mp u]
    have z := CalSheetNumeric.Observation.sum_error e
    have t : |real (average f) - real (ledger f)/40| ≤ 1e-42 := by
        have p : (0:ℝ) < precision := by norm_num [precision]
        have a := div_le_div_of_nonneg_right
            (Interpolate.Cosine.rounded (ledger f) (by decide : (0:ℤ) < 40)) p.le
        rw [← abs_of_pos p,← abs_div,abs_of_pos p,sub_div,Int.cast_ofNat,
            div_right_comm (ledger f:ℝ) 40] at a
        exact a.trans (by norm_num [precision])
    have b : real (ledger f) = real (row f false 0) +
            ∑ i : Fin 800, real (row f false (i.val+1)+row f true (i.val+1)) := by
        rw [ledger,real_add,← Fin.sum_univ_eq_sum_range]
        simp only [real,Int.cast_sum,Finset.sum_div]
    rw [b] at t
    rw [Frozen.grid,abs_le]
    unfold pitch at *
    norm_num only [Nat.cast_ofNat] at z
    constructor <;> linarith only [abs_le.mp t,abs_le.mp z,abs_le.mp w]

def price (P Q : Panel) :=
    average fun s k j => charge (site P Q (pivot P Q) s k j)

def payment (P Q : Panel) (v : Fraction) :=
    let c := pivot P Q
    average fun s k j => risk (site P Q c s k j) (digit (pointGrid c v s k) j) v

structure Joint (P Q : Panel) : Prop where
    left : CalSheetResidual.Band P.curve
    right : CalSheetResidual.Band Q.curve
    gap : |CalSheetResidual.center P.curve-CalSheetResidual.center Q.curve| ≤ 10

namespace Joint

variable (w : Joint P Q)
include w

theorem pivot_bounds :
        |CalSheetResidual.center P.curve-(pivot P Q).real| ≤ 5.2 ∧
        |CalSheetResidual.center Q.curve-(pivot P Q).real| ≤ 5.2 := by
    have l := abs_le.mp (endpoint_near w.left (Or.inl rfl))
    have r := abs_le.mp (endpoint_near w.right (Or.inr rfl))
    rw [pivot_eq w.left w.right,origin,abs_le,abs_le]
    constructor <;> constructor <;> linarith only [abs_le.mp w.gap,l,r]

theorem fits {k : ℕ} (hj : j < 513) (h : k+j ≤ 800) (s : Bool) :
        Matches (site P Q (pivot P Q) s k j) P.curve Q.curve
            ((pivot P Q).real + offset s (k+j)) := by
    apply matches_site w.left w.right _ _ hj h <;> unfold proximity <;>
        linarith only [w.pivot_bounds.1,w.pivot_bounds.2]

theorem price_bound : |real (price P Q)-combined P.curve Q.curve| ≤ 1e-40 := by
    unfold price combined
    apply ledger_error
    intro s k j hj h
    have a := site_charge w.left w.right (w.fits hj h s)
        (lt_of_lt_of_le (by norm_num) (divisor_spec h).1)
    rw [pivot_eq w.left w.right] at a
    exact a

theorem payment_bound {v : Fraction} (b : nearby P.curve Q.curve v.real) :
        |real (payment P Q v)-riskAt P.curve Q.curve v.real| ≤ 1e-40 := by
    have u : |v.real-(pivot P Q).real| ≤ 6 := by
        rcases b with a|a <;> rw [abs_le] <;> constructor <;>
            linarith only [abs_le.mp w.pivot_bounds.1,abs_le.mp w.pivot_bounds.2,abs_le.mp a]
    unfold payment riskAt
    apply ledger_error
    intro s k j hj h
    have y : |(pivot P Q).real+offset s (k+j)-v.real| ≤ 26 := by
        have z : ((k+j:ℕ):ℝ) ≤ 800 := by exact_mod_cast h
        have t : 0 ≤ ((k+j:ℕ):ℝ) := by positivity
        cases s <;> simp only [offset,sign,if_true,Bool.false_eq_true,if_false] <;>
            rw [abs_le] <;> constructor <;> linarith only [z,t,abs_le.mp u]
    have a := site_risk w.left w.right (w.fits hj h s)
        (lt_of_lt_of_le (by norm_num) (divisor_spec h).1) b y (unit_error u hj h)
    rw [pivot_eq w.left w.right] at a
    exact a

end Joint

def asFraction (a : ℤ) : Fraction := ⟨a,precision,by norm_num [precision]⟩

def bell (v : Fraction) :=
    let t := (v.times v).portion 50 (by decide)
    Fraction.mk t.down CoreStartBase.Source.Fixed.scale
        (by exact_mod_cast CoreStartBase.Source.Fixed.spos)

theorem bell_error (v : Fraction) :
        |(bell v).real - exp (-(v.real^2/50))| ≤ 1.1e-134 := by
    let t := (v.times v).portion 50 (by decide)
    have e : t.real = v.real^2/50 := by
        dsimp only [t]
        rw [Fraction.real_portion,Fraction.real_times,Nat.cast_ofNat,sq]
    have h := (t.down_eq (by rw [e]; positivity)).2
    rw [e] at h
    simp only [bell,Fraction.real,Int.cast_natCast]
    exact h

def prior (v : Fraction) := base.times (bell v)

theorem prior_error (v : Fraction) :
        |(prior v).real - sourcePDF v.real| ≤ 2e-90 := by
    have l : |base.real| ≤ 1 := by norm_num [base,normal,Fraction.real,
        Fraction.portion,CoreStartBase.Source.Fixed.Pi.constant]
    have z : |exp (-(v.real^2/50))| ≤ 1 := by
        rw [Real.abs_exp,Real.exp_le_one_iff]
        exact neg_nonpos.mpr (by positivity)
    rw [prior,Fraction.real_times,sourcePDF_exp v.real,
        show sourcePDF 0 = Physical.density by rw [sourcePDF,source_pdf,mul_zero,density_eq]]
    exact (mul_error l z base_error (bell_error v)).trans (by norm_num)

def penalty (u v : Fraction) := ((u.sub v).times (u.sub v)).portion 25 (by decide)

theorem penalty_eq (u v : Fraction) :
        (penalty u v).real = (u.real-v.real)^2/25 := by
    rw [penalty,Fraction.real_portion,Fraction.real_times,Fraction.real_sub,sq,Nat.cast_ofNat]

def contribution (P : Panel) (i : Fin 72) :=
    let u := P.signal (argument i)
    let v := P.loc (argument i)
    (((P.width.times (share i)).times (penalty u v)).times (prior v)).round precision

def transport (P : Panel) := ∑ i, contribution P i

theorem transport_error (h : CalSheetResidual.Band P.curve) :
        |real (transport P) - motion P.curve| ≤ 1e-39 := by
    let p := P.curve
    let term (i : Fin 72) := half p * Physical.density *
        (weight i * ((action p (abscissa i) - point p (abscissa i))^2 / 25 *
            weightFn p (abscissa i)))
    have e (i : Fin 72) : |real (contribution P i) - term i| ≤ 2e-42 := by
        let u := P.signal (argument i)
        let v := P.loc (argument i)
        let m := (P.width.times (share i)).times (penalty u v)
        have a : v.real = point p (abscissa i) := P.loc_eq _
        have b : m.real = half p*weight i*((action p (abscissa i) - v.real)^2/25) := by
            dsimp only [m,u]
            rw [Fraction.real_times,Fraction.real_times,penalty_eq,P.signal_eq h,P.width_eq]
            rfl
        have c : term i = m.real*sourcePDF v.real := by
            rw [b,sourcePDF_exp v.real,
                show sourcePDF 0 = Physical.density by
                    rw [sourcePDF,source_pdf,mul_zero,density_eq],a]
            unfold term weightFn
            ring
        have d : |m.real| ≤ 2000 := by
            have r : |v.real| ≤ 41 := by
                rw [a,abs_le]
                have e := h.point_mem (nodes_inside i)
                exact ⟨h.bounds.1.trans e.1,e.2.trans h.bounds.2⟩
            have k : |action p (abscissa i)-v.real| ≤ 81 :=
                (abs_sub _ _).trans (by linarith only [action_le h i,r])
            rw [b,abs_mul,abs_mul,abs_of_nonneg (show 0 ≤ half p by linarith [h.length.1]),
                abs_of_nonneg (source_node_mem i).2.1,abs_div,abs_pow,
                abs_of_pos (by norm_num : (0:ℝ) < 25)]
            exact (mul_le_mul (mul_le_mul h.length.2 (source_node_mem i).2.2
                (source_node_mem i).2.1 (by norm_num))
                (div_le_div_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) k _) (by norm_num))
                (by positivity) (by norm_num)).trans (by norm_num)
        have w := mul_le_mul d (prior_error v) (abs_nonneg _) (by norm_num)
        rw [← abs_mul] at w
        have l := round (m.times (prior v))
        rw [Fraction.real_times] at l
        change |real (contribution P i)-m.real*(prior v).real| ≤ _ at l
        rw [c,abs_le]
        constructor <;> linarith only [abs_le.mp l,abs_le.mp w]
    have s := CalSheetNumeric.Observation.sum_error e
    rw [transport,real,Int.cast_sum,Finset.sum_div,motion,sourceSum,Source.rule,Finset.mul_sum]
    exact s.trans (by norm_num)

section Board

variable {n : ℕ} {F : Fin (n+1) → Panel}

def curves (F : Fin (n+1) → Panel) (i) := (F i).curve

structure Valid (F : Fin (n+1) → Panel) : Prop where
    band : ∀ i, CalSheetResidual.Band (F i).curve
    join : ∀ j : Fin n, Joint (F j.castSucc) (F j.succ)
    small : n ≤ 10

theorem solo (h : CalSheetResidual.Band P.curve) : Joint P P := ⟨h,h,by simp⟩

def expense (F : Fin (n+1) → Panel) :=
    let single (i) := price (F i) (F i) / 2
    (∑ i, transport (F i)) + (single 0 + single (Fin.last n) +
        ∑ j : Fin n, price (F j.castSucc) (F j.succ)) - ∑ i, single i

def net (F : Fin (n+1) → Panel) (i : Fin (n+1)) (v : Fraction) :=
    let S (k) := payment (F k) (F k)
    let J (j : Fin n) := payment (F j.castSucc) (F j.succ)
    Fin.cases (S 0) J i v + Fin.lastCases (S (Fin.last n)) J i v - S i v

def cut (P : Panel) : Fraction := ⟨P.b,P.den,P.positive⟩

def jump (F : Fin (n+1) → Panel) (j : Fin n) :=
    let b := cut (F j.castSucc)
    let pay (i) (t) :=
        let v := endpoint (F i) t
        (penalty v b).round precision + net F i v
    pay j.castSucc true - pay j.succ false

namespace Valid

variable (h : Valid F)
include h

theorem expense_bound : |real (expense F) - costAt (curves F)| ≤ 2e-38 := by
    have s (i : Fin (n+1)) :
            |real (price (F i) (F i) / 2) - combined (F i).curve (F i).curve/2| ≤ 1e-40 := by
        let z := price (F i) (F i)
        have t : |real (z / 2)-real z / 2| ≤ 1e-42 := by
            have p : (0:ℝ) < precision := by norm_num [precision]
            have e := div_le_div_of_nonneg_right
                (Interpolate.Cosine.rounded z (by decide : (0:ℤ) < 2)) p.le
            rw [← abs_of_pos p,← abs_div,abs_of_pos p,sub_div,Int.cast_ofNat,
                div_right_comm (z:ℝ) 2] at e
            exact e.trans (by norm_num [precision])
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp t,abs_le.mp (solo (h.band i)).price_bound]
    have m := CalSheetNumeric.Observation.sum_error fun i => transport_error (h.band i)
    have r := CalSheetNumeric.Observation.sum_error fun j => (h.join j).price_bound
    have u := CalSheetNumeric.Observation.sum_error s
    have d : (n:ℝ) ≤ 10 := by exact_mod_cast h.small
    have z {l : ℕ} (g : Fin l → ℤ) : real (∑ i, g i) = ∑ i, real (g i) := by
        rw [real,Int.cast_sum,Finset.sum_div]
        rfl
    simp only [expense,real_sub,real_add,z,costAt,curves,abs_le]
    push_cast at m u
    constructor <;> linarith only [abs_le.mp m,abs_le.mp r,abs_le.mp u,
        abs_le.mp (s 0),abs_le.mp (s (Fin.last n)),d]

theorem net_bound (i : Fin (n+1)) (t : Bool) :
        |real (net F i (endpoint (F i) t)) -
            Physical.paid (curves F) i (Phase.endValue (F i).curve t)| ≤ 3e-40 := by
    let S (k) := payment (F k) (F k)
    let J (j : Fin n) := payment (F j.castSucc) (F j.succ)
    let U (k) := riskAt (F k).curve (F k).curve
    let V (j : Fin n) := riskAt (F j.castSucc).curve (F j.succ).curve
    let x (k) := endpoint (F k) t
    have a (k) : |(x k).real - CalSheetResidual.center (F k).curve| ≤ 0.14 := by
        unfold x
        rw [endpoint_eq (h.band k)]
        exact endpoint_near (h.band k) (by cases t <;> simp [Phase.endValue])
    have own (k) : |real (S k (x k)) - U k (x k).real| ≤ 1e-40 :=
        (solo (h.band k)).payment_bound (Or.inl (a k))
    have left (k : Fin (n+1)) : |real (Fin.cases (S 0) J k (x k)) -
            Fin.cases (U 0) V k (x k).real| ≤ 1e-40 := by
        cases k using Fin.cases
        · exact own 0
        case succ j =>
            simp only [Fin.cases_succ]
            exact (h.join j).payment_bound (Or.inr (a _))
    have right (k : Fin (n+1)) :
            |real (Fin.lastCases (S (Fin.last n)) J k (x k)) -
                Fin.lastCases (U (Fin.last n)) V k (x k).real| ≤ 1e-40 := by
        cases k using Fin.lastCases
        · simp only [Fin.lastCases_last]
          exact own _
        case cast j =>
            simp only [Fin.lastCases_castSucc]
            exact (h.join j).payment_bound (Or.inl (a _))
    rw [← endpoint_eq (h.band i),net,real_sub,real_add,Physical.paid,abs_le]
    unfold curves
    constructor <;> linarith only [abs_le.mp (left i),abs_le.mp (right i),abs_le.mp (own i)]

theorem jump_bound (j : Fin n) : |real (jump F j)-jumpAt (curves F) j| ≤ 1e-39 := by
    have p (i : Fin (n+1)) (b : Bool) := round (penalty (endpoint (F i) b)
        (cut (F j.castSucc)))
    simp only [penalty_eq,fun i => endpoint_eq (h.band i),
        show (cut (F j.castSucc)).real = (F j.castSucc).curve.b from rfl] at p
    simp only [jump,real_sub,real_add,jumpAt,curves,abs_le]
    have a := h.net_bound j.castSucc true
    have b := h.net_bound j.succ false
    have c := p j.castSucc true
    have d := p j.succ false
    simp only [Phase.endValue,if_true,Bool.false_eq_true,if_false] at a b c d
    constructor <;> linarith only [abs_le.mp a,abs_le.mp b,abs_le.mp c,abs_le.mp d]

end Valid

end Board

section Cosine

open CalSheetResidual.Interpolate.Cosine (S transform Check)

variable {m n d : ℕ} {nodes : Fin d → ℤ} {hd : 0 < d ∧ d ≤ 200}

/-- A one-sided cosine test. For a two-sided bound use a negative threshold
and charge the absolute value of the constant mode as well. -/
def score (oneSided : Bool) (u a : Fin d → ℤ) :=
    ∑ j : Fin d, if oneSided ∧ j.val = 0 then transform u a j else -|transform u a j|

def Pass (oneSided : Bool) (u a : Fin d → ℤ) (l : ℤ) :=
    (∀ i, |a i| ≤ 10^55) ∧ l * (S*d*precision) ≤ score oneSided u a * 10^24

instance (b : Bool) (u a : Fin d → ℤ) (l : ℤ) : Decidable (Pass b u a l) := by
    unfold Pass
    infer_instance

theorem sound {g : Fin d → ℝ} {b : Bool} {a : Fin d → ℤ} {l : ℤ}
        (c : Check nodes) (p : Pass b nodes a l) (h : ∀ i, |real (a i)-g i| ≤ 1e-35) :
        (l:ℝ)/1e24 ≤ (if b then Phase.lower (Interpolate.Cosine.grid hd c) g
            else -Phase.total (Interpolate.Cosine.grid hd c) g) + 1e-28 := by
    have P : (0:ℝ) < precision := by norm_num [precision]
    have u (i) : |g i| ≤ 1e14 := by
        have w : |real (a i)| ≤ 1e13 := by
            rw [real,abs_div,abs_of_pos P,div_le_iff₀ P]
            have x : |(a i:ℝ)| ≤ (10:ℝ)^55 := by exact_mod_cast p.1 i
            unfold precision
            norm_num at x ⊢
            exact x
        linarith only [w,abs_sub_abs_le_abs_sub (g i) (real (a i)),
            abs_sub_comm (g i) (real (a i)),h i]
    let D := (S:ℝ)*d*precision
    let x (j) := (transform nodes a j:ℝ)/D
    let y (j) := Phase.coeff (Interpolate.Cosine.grid hd c) g j
    have v (j : Fin d) : |x j-y j| ≤ 1e-31 :=
        (Interpolate.Cosine.sum_error (hd := hd) (a := a) (q := precision) c u h j).trans
            (by norm_num)
    have t : (l:ℝ)/1e24 ≤ (score b nodes a:ℝ)/D := by
        have s : (0:ℝ) < d := Nat.cast_pos.mpr hd.1
        have w : 0 < D := by unfold D S; positivity
        rw [div_le_div_iff₀ (by norm_num) w]
        unfold D
        norm_num
        exact_mod_cast p.2
    have e (j : Fin d) :
            (if b ∧ j.val = 0 then x j else -|x j|) ≤
            (if b ∧ j.val = 0 then y j else -|y j|) + 1e-31 := by
        split
        · linarith only [abs_le.mp (v j)]
        linarith only [abs_sub_abs_le_abs_sub (y j) (x j),abs_sub_comm (y j) (x j),v j]
    have w : 0 < D := by
        have z : (0:ℝ) < d := Nat.cast_pos.mpr hd.1
        unfold D S
        positivity
    have z : (score b nodes a:ℝ)/D =
            ∑ j : Fin d, if b ∧ j.val = 0 then x j else -|x j| := by
        rw [score,Int.cast_sum,Finset.sum_div]
        apply Finset.sum_congr rfl
        intro j _
        split <;> simp [x,abs_div,abs_of_pos w,neg_div]
    have r := Finset.sum_le_sum (s := Finset.univ) fun j _ => e j
    rw [Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,Fintype.card_fin,
        nsmul_eq_mul] at r
    rw [z] at t
    refine (t.trans r).trans ?_
    have a : (d:ℝ) ≤ 200 := by exact_mod_cast hd.2
    apply add_le_add _ (by linarith only [a])
    cases b <;> simp [Phase.lower,Phase.total,y,Finset.sum_neg_distrib]

structure Snapshot (n : ℕ) where
    cost : ℤ
    ties : Fin n → ℤ

def Recorded (F : Fin (n+1) → Panel) (T : Snapshot n) : Prop :=
    expense F = T.cost ∧ ∀ j, jump F j = T.ties j

structure Consistent (F : Fin (n+1) → Panel) (T : Snapshot n) : Prop where
    cost : |real T.cost - costAt (curves F)| ≤ 2e-38
    ties : ∀ j, |real (T.ties j) - jumpAt (curves F) j| ≤ 1e-39

theorem checked {F : Fin (n+1) → Panel} {T : Snapshot n}
        (h : Valid F) (e : Recorded F T) : Consistent F T := by
    constructor
    · rw [← e.1]
      exact h.expense_bound
    intro j
    rw [← e.2 j]
    exact h.jump_bound j

def gap (T : Snapshot n) (F : Fin (n+1) → Panel) (l r : Fin n) :=
    let z (j : Fin n) := (prior (cut (F j.castSucc))).times (asFraction (T.ties j))
    ((z l).sub (z r)).round precision

theorem gap_error {F : Fin (n+1) → Panel} {T : Snapshot n}
        (e : Consistent F T) (b : ∀ j, |jumpAt (curves F) j| ≤ 2e8)
        (l r : Fin n) :
        |real (gap T F l r) - Phase.imbalance (curves F) l r| ≤ 1e-35 := by
    let z (j : Fin n) := (prior (cut (F j.castSucc))).times (asFraction (T.ties j))
    have w (j : Fin n) :
            |(z j).real - sourcePDF (curves F j.castSucc).b * jumpAt (curves F) j| ≤ 2e-39 := by
        have t : |(prior (cut (F j.castSucc))).real| ≤ 1 := by
            let x := (cut (F j.castSucc)).real
            have a : sourcePDF x ≤ 0.08 := by
                rcases le_total 0 x with v|v
                · exact CalSheetNumeric.Grid.density_upper v
                rw [← pdf_flip]
                exact CalSheetNumeric.Grid.density_upper (neg_nonneg.mpr v)
            rw [abs_le]
            constructor <;> linarith only [sourcePDF_pos x,a,
                abs_le.mp (prior_error (cut (F j.castSucc)))]
        unfold z
        rw [Fraction.real_times]
        exact (mul_error t (b j) (prior_error _) (e.ties j)).trans (by norm_num)
    have g := round ((z l).sub (z r))
    rw [Fraction.real_sub] at g
    change |real (gap T F l r) - ((z l).real-(z r).real)| ≤ _ at g
    rw [Phase.imbalance,abs_le]
    constructor <;> linarith only [abs_le.mp g,abs_le.mp (w l),abs_le.mp (w r)]

variable {p : ℕ}

structure Scheme (m p d : ℕ) where
    rows : Fin ((p+1)+(p+1)+1) → Data.Row m
    scale : ℤ
    pos : 0 < scale
    points : Fin d → ℤ
    width : Fraction
    floor : Fraction
    slope : Fraction
    reserve : ℤ
    tolerance : ℤ

namespace Scheme

variable (L : Scheme m p d) (T : Fin d → Snapshot ((p+1)+(p+1)))

def atNode (i : Fin d) := L.width.times ⟨L.points i,S,by norm_num [S]⟩

def frame (i : Fin d) (j : Fin ((p+1)+(p+1)+1)) :=
    panel (L.rows j) L.scale L.pos (L.atNode i)

def target (i : Fin d) :=
    L.floor.add (L.slope.times ((L.atNode i).times (L.atNode i)))

def accepts : Prop :=
    Pass true L.points (fun i => (T i).cost - (L.target i).round precision) L.reserve ∧
    (∀ l (j : Fin p), Pass false L.points (fun i => (T i).ties (place l j.succ)) L.tolerance) ∧
    Pass false L.points
        (fun i => gap (T i) (L.frame i) (place false 0) (place true 0)) L.tolerance ∧
    ∀ l, Pass false L.points (fun i => (T i).ties (place l 0)) (-999999999999999994)

instance : Decidable (L.accepts T) := by unfold accepts; infer_instance

theorem atNode_eq (i : Fin d) :
        (L.atNode i).real = L.width.real * Interpolate.Cosine.val (L.points i) :=
    Fraction.real_times _ _

theorem frame_eq (i : Fin d) :
        curves (L.frame i) = Phase.panels L.scale L.rows (L.atNode i).real :=
    funext fun j => Panel.curve_eq (L.rows j) _ _ _

theorem valid {B : ℤ} (z : Phase.Chart B L.scale L.rows)
        (i : Fin d) (h : |(L.atNode i).real| ≤ 1) : Valid (L.frame i) := by
    have b (j) : CalSheetResidual.Band (L.frame i j).curve := by
        rw [frame,Panel.curve_eq]
        exact z.fits j _ h
    refine ⟨b,fun j => ⟨b _,b _,?_⟩,z.size⟩
    rw [frame,frame,Panel.curve_eq,Panel.curve_eq]
    apply Data.gap L.pos h
    simpa only [CalSheetResidual.next,Fin.lastCases_castSucc] using (z.valid j.castSucc).2.2

theorem transfer {B : ℤ} (z : Phase.Chart B L.scale L.rows)
        (hb : 4 ≤ B) (hd : 0 < d ∧ d ≤ 200) (c : Check L.points)
        (w : |L.width.real| ≤ 1) {E : ℝ}
        (r : 1e6*E^2 + 6e-24 ≤ (L.reserve:ℝ)/1e24)
        (u : 6e-24 - E ≤ (L.tolerance:ℝ)/1e24)
        (e : ∀ i, Valid (L.frame i) → Consistent (L.frame i) (T i)) (a : L.accepts T) :
        Phase.Samples (p := p) (Interpolate.Cosine.grid hd c) (fun i => curves (L.frame i)) E
            (fun i => L.floor.real + L.slope.real * (L.atNode i).real^2) := by
    have v (i) : |(L.atNode i).real| ≤ 1 := by
        rw [atNode_eq,abs_mul]
        exact mul_le_one₀ w (abs_nonneg _) (c.1 i)
    have h (i) := e i (L.valid z i (v i))
    have b (i j) : |jumpAt (curves (L.frame i)) j| ≤ 2e8 := by
        obtain ⟨f,t,_,k⟩ := z.jump j
        rw [frame_eq,← Real.norm_eq_abs,← Complex.norm_real,← t _ (v i)]
        exact k _ (by rw [Complex.norm_real,Real.norm_eq_abs]
                      have l : (4:ℝ) ≤ B := by exact_mod_cast hb
                      linarith only [v i,l])
    have cut_error (j) (i) :
            |real ((T i).ties j)-jumpAt (curves (L.frame i)) j| ≤ 1e-35 := by
        exact ((h i).ties j).trans (by norm_num)
    constructor
    · have f (i) :
            |real ((T i).cost - (L.target i).round precision) -
            (costAt (curves (L.frame i)) -
                (L.floor.real + L.slope.real * (L.atNode i).real^2))| ≤ 1e-35 := by
          have g := round (L.target i)
          have x : (L.target i).real =
                  L.floor.real + L.slope.real * (L.atNode i).real^2 := by
              rw [target,Fraction.real_add,Fraction.real_times,Fraction.real_times,sq]
          rw [x] at g
          rw [real_sub,abs_le]
          constructor <;> linarith only [abs_le.mp g,abs_le.mp (h i).cost]
      have t := sound (hd := hd) c a.1 f
      simp only [if_true] at t
      linarith only [r,t]
    · intro l j
      have t := sound (hd := hd) c (a.2.1 l j) (cut_error _)
      simp only [Bool.false_eq_true,if_false] at t
      linarith only [u,t]
    · have t := sound (hd := hd) c a.2.2.1 (fun i => gap_error (h i) (b i) _ _)
      simp only [Bool.false_eq_true,if_false] at t
      linarith only [u,t]
    intro l
    have t := sound (hd := hd) c (a.2.2.2 l) (cut_error _)
    norm_num only [Bool.false_eq_true,if_false,Int.cast_neg,Int.cast_ofNat] at t
    linarith only [t]

end Scheme

open Interpolate.Cosine (nodes12 good12)
open Phase (nodes24 nodes78 good24 good78)

def finalScheme : Scheme 5 4 12 :=
    ⟨long true,10^15,by decide,nodes12,⟨1,25,by decide⟩,
        ⟨1669223100955401731342575,10^25,by decide⟩,⟨106,40000000000000,by decide⟩,
        906,-29999999994⟩

def fixedScheme : Scheme 5 4 24 :=
    ⟨long false,10^15,by decide,nodes24,⟨1,1,by decide⟩,
        ⟨16692231009553765,10^17,by decide⟩,⟨106,40000000000000,by decide⟩,
        4000006,-1999999999994⟩

def earlyScheme : Scheme 9 3 78 :=
    ⟨short,10^14,by decide,nodes78,⟨1,1,by decide⟩,
        ⟨16692230994390825,10^17,by decide⟩,⟨9522,2560000000000,by decide⟩,
        4000006,-1999999999994⟩

theorem final_checks {T : Fin 12 → Snapshot 10}
        (h : ∀ i, Consistent (finalScheme.frame i) (T i))
        (e : finalScheme.accepts T) : Phase.finalChecks := by
    have c : Phase.Chart 192 (10^15) (long true) :=
        ⟨by norm_num,long_valid true,ComplexProfile.long_good true,le_rfl⟩
    have u := finalScheme.transfer T c (by norm_num) (by decide) good12
        (E := 3e-14) (by norm_num [finalScheme,Fraction.real])
        (by norm_num [finalScheme]) (by norm_num [finalScheme]) (fun i _ => h i) e
    simp only [Scheme.frame_eq,Scheme.atNode_eq] at u
    have a : finalScheme.width.real = 1/25 := by norm_num [finalScheme,Fraction.real]
    have b : finalScheme.floor.real = finalBase := by norm_num [finalScheme,Fraction.real,finalBase]
    have d : finalScheme.slope.real = 1.06e-7/200^2 := by norm_num [finalScheme,Fraction.real]
    rw [a,b,d] at u
    exact u

theorem fixed_checks {T : Fin 24 → Snapshot 10}
        (h : ∀ i, Consistent (fixedScheme.frame i) (T i))
        (e : fixedScheme.accepts T) : Phase.fixedChecks := by
    have c : Phase.Chart 192 (10^15) (long false) :=
        ⟨by norm_num,long_valid false,ComplexProfile.long_good false,le_rfl⟩
    have u := fixedScheme.transfer T c (by norm_num) (by decide) good24
        (E := 2e-12) (by norm_num [fixedScheme,Fraction.real])
        (by norm_num [fixedScheme]) (by norm_num [fixedScheme]) (fun i _ => h i) e
    simp only [Scheme.frame_eq,Scheme.atNode_eq] at u
    have a : fixedScheme.width.real = 1 := by norm_num [fixedScheme,Fraction.real]
    have b : fixedScheme.floor.real = fixedFloor :=
        by norm_num [fixedScheme,Fraction.real,fixedFloor]
    have d : fixedScheme.slope.real = 1.06e-7/200^2 := by norm_num [fixedScheme,Fraction.real]
    rw [a,b,d] at u
    exact u

theorem early_checks {T : Fin 78 → Snapshot 8}
        (h : ∀ i, Consistent (earlyScheme.frame i) (T i))
        (e : earlyScheme.accepts T) : Phase.earlyChecks := by
    have c : Phase.Chart 7 (10^14) short :=
        ⟨by norm_num,short_valid,ComplexProfile.short_good,by decide⟩
    have u := earlyScheme.transfer T c (by norm_num) (by decide) good78
        (E := 2e-12) (by norm_num [earlyScheme,Fraction.real])
        (by norm_num [earlyScheme]) (by norm_num [earlyScheme]) (fun i _ => h i) e
    simp only [Scheme.frame_eq,Scheme.atNode_eq] at u
    have a : earlyScheme.width.real = 1 := by norm_num [earlyScheme,Fraction.real]
    have b : earlyScheme.floor.real = earlyFloor :=
        by norm_num [earlyScheme,Fraction.real,earlyFloor]
    have d : earlyScheme.slope.real = 1.058e-7*(3/16)^2 :=
        by norm_num [earlyScheme,Fraction.real]
    rw [a,b,d] at u
    exact u

end Cosine

end

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Tabulate

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Reflection

open Cal CalSheetResidual CalSheetResidual.Source
open CalSheetNumeric.Physical CalSheetNumeric.Tabulate
open CalSheetResidual.Numeric (Panel)

noncomputable section

variable {r t p q : Curve} {u x y : ℝ}

/-- Reversal of the source grid is exact, including the integer quadrature
weights. This permits checking just one member of each pair of phases. -/
theorem reversed (i : Fin 72) :
        abscissa i.rev = -abscissa i ∧ weight i.rev = weight i := by
    exact ⟨CalSheetResidual.Reflection.flip i,
        by rw [weight,weight,(CalSheetResidual.Reflection.gauss i).2]⟩

abbrev Opposite := CalSheetResidual.Reflection.Opp

namespace Opposite

variable (h : Opposite p q)
include h

theorem bounds : p.low = -q.high ∧ p.high = -q.low := by
    have l (r : Curve) : point r (-1) = r.a := by unfold point half; ring
    have r (v : Curve) : point v 1 = v.b := by unfold point half; ring
    constructor
    · simpa only [action,neg_neg,l,r,Curve.low,Curve.high] using h.act (-1)
    simpa only [action,l,r,Curve.low,Curve.high] using h.act 1

theorem weight_eq (y : ℝ) (j : Fin 72) : weightAt p y j.rev = weightAt q (-y) j := by
    simpa using h.site j.rev y

theorem density (y : ℝ) : massAt p y = massAt q (-y) := (h.total y).1

theorem first (y : ℝ) : amount p y = -amount q (-y) := (h.total y).2

theorem second (y : ℝ) : Physical.second p y = Physical.second q (-y) := by
    unfold Physical.second
    rw [← Equiv.sum_comp Fin.revPerm]
    apply Finset.sum_congr rfl
    intro j _
    simp only [Fin.revPerm_apply,h.weight_eq,h.act,(reversed j).1,neg_neg,neg_sq]

theorem transport : motion p = motion q := by
    unfold motion sourceSum Source.rule
    rw [h.width,← Equiv.sum_comp Fin.revPerm]
    congr 1
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [Fin.revPerm_apply,(reversed j).2,(reversed j).1,weightFn,h.point,neg_neg,
        neg_sq]
    have e := h.act (-abscissa j)
    rw [neg_neg] at e
    rw [action,h.point,neg_neg,action] at e
    rw [e,neg_sub_neg,sub_sq_comm]

end Opposite

theorem reflect_sum {f g : ℝ → ℝ} (e : ∀ x, f x = g (-x)) :
        Frozen.grid 800 Observation.pitch f = Frozen.grid 800 Observation.pitch g := by
    simp only [Frozen.grid,e,neg_zero,neg_neg,add_comm]

namespace Opposite

variable (h : Opposite p q) (w : Opposite r t)
include h w

theorem axis : origin p r = -origin t q := by
    rw [origin,origin,h.bounds.1,w.bounds.2]
    ring

theorem forecast (y : ℝ) : predict p r y = -predict t q (-y) := by
    rw [predict,predict,h.first,w.first,h.density,w.density,add_comm (massAt q (-y)),
        ← neg_add,add_comm (amount q (-y)),neg_div]

theorem price : combined p r = combined t q := by
    apply reflect_sum
    intro y
    rw [optimum,optimum,h.second,w.second,h.first,w.first,h.forecast w,h.axis w,
        show -(-origin t q+y) = origin t q + -y by ring]
    ring

theorem payment (u : ℝ) : riskAt p r u = riskAt t q (-u) := by
    apply reflect_sum
    intro y
    rw [h.forecast w,h.axis w,show -(-origin t q+y) = origin t q + -y by ring,
        show -origin t q + y - u = -(origin t q + -y - -u) by ring,
        show -predict t q (origin t q + -y) - u = -(predict t q (origin t q + -y) - -u) by ring,
        neg_sq]
    rw [phi_exp (-(origin t q + -y - -u)),neg_sq,← phi_exp]

end Opposite

variable {n : ℕ} {F G : Fin (n+1) → Curve}

def Mirror (F G : Fin (n+1) → Curve) := ∀ i, Opposite (F i) (G i.rev)

namespace Mirror

variable (h : Mirror F G)
include h

theorem solo (i : Fin (n+1)) : combined (F i) (F i) / 2 =
        combined (G i.rev) (G i.rev) / 2 := by rw [(h i).price (h i)]

theorem adjacent (j : Fin n) : combined (F j.castSucc) (F j.succ) =
        combined (G j.rev.castSucc) (G j.rev.succ) := by
    rw [(h j.castSucc).price (h j.succ),Fin.rev_succ,Fin.rev_castSucc]

theorem expense : costAt F = costAt G := by
    have a : (∑ i, motion (F i)) = ∑ i, motion (G i) := by
        rw [← Equiv.sum_comp Fin.revPerm (fun i => motion (G i))]
        exact Finset.sum_congr rfl fun i _ => (h i).transport
    have b : (∑ j : Fin n, combined (F j.castSucc) (F j.succ)) =
            ∑ j : Fin n, combined (G j.castSucc) (G j.succ) := by
        rw [← Equiv.sum_comp Fin.revPerm (fun j => combined (G j.castSucc) (G j.succ))]
        exact Finset.sum_congr rfl fun j _ => h.adjacent j
    have c : (∑ i, combined (F i) (F i) / 2) = ∑ i, combined (G i) (G i) / 2 := by
        rw [← Equiv.sum_comp Fin.revPerm (fun i => combined (G i) (G i) / 2)]
        exact Finset.sum_congr rfl fun i _ => h.solo i
    dsimp only [costAt]
    rw [a,b,c,h.solo 0,h.solo (Fin.last n),Fin.rev_last,Fin.rev_zero]
    ring

theorem net (i : Fin (n+1)) (u : ℝ) :
        Physical.paid F i u = Physical.paid G i.rev (-u) := by
    let S (A : Fin (n+1) → Curve) (k) := riskAt (A k) (A k)
    let J (A : Fin (n+1) → Curve) (j : Fin n) := riskAt (A j.castSucc) (A j.succ)
    have s (k) : S F k u = S G k.rev (-u) := (h k).payment (h k) u
    have a (j : Fin n) : J F j u = J G j.rev (-u) := by
        simpa only [Fin.rev_succ,Fin.rev_castSucc,J] using
            (h j.castSucc).payment (h j.succ) u
    have left (k : Fin (n+1)) : Fin.cases (motive := fun _ => ℝ → ℝ) (S F 0) (J F) k u =
            Fin.lastCases (motive := fun _ => ℝ → ℝ) (S G (Fin.last n)) (J G) k.rev (-u) := by
        cases k using Fin.cases
        · simpa only [Fin.cases_zero,Fin.rev_zero,Fin.lastCases_last] using s 0
        case succ j =>
            simpa only [Fin.cases_succ,Fin.rev_succ,Fin.lastCases_castSucc] using a j
    have right (k : Fin (n+1)) :
            Fin.lastCases (motive := fun _ => ℝ → ℝ) (S F (Fin.last n)) (J F) k u =
            Fin.cases (motive := fun _ => ℝ → ℝ) (S G 0) (J G) k.rev (-u) := by
        cases k using Fin.lastCases
        · simpa only [Fin.lastCases_last,Fin.rev_last,Fin.cases_zero] using s (Fin.last n)
        case cast j =>
            simpa only [Fin.lastCases_castSucc,Fin.rev_castSucc,Fin.cases_succ] using a j
    exact congrArg₂ (· - ·) ((congrArg₂ (· + ·) (left i) (right i)).trans
        (add_comm _ _)) (s i)

theorem jump (adj : ∀ j : Fin n, (G j.castSucc).b = (G j.succ).a) (j : Fin n) :
        jumpAt F j = -jumpAt G j.rev := by
    dsimp only [jumpAt]
    rw [h.net,h.net,(h j.castSucc).bounds.2,(h j.succ).bounds.1,(h j.castSucc).b,
        Fin.rev_succ,Fin.rev_castSucc,neg_neg,neg_neg,adj]
    ring

end Mirror

variable {m p d : ℕ}

def extend (r : Fin d → Fin d) (T : Fin d → Snapshot n) :=
    Fin.append T fun i => ⟨(T (r i)).cost,fun j => -(T (r i)).ties j.rev⟩

def Half (d : ℕ) (L : Scheme m p (d+d)) (r : Fin d → Fin d)
        (T : Fin d → Snapshot ((p+1)+(p+1))) :=
    (∀ i, Recorded (L.frame (i.castAdd d)) (T i)) ∧ L.accepts (extend r T)

theorem through (L : Scheme m p (d+d))
        (r : Fin d → Fin d)
        (ok : Interpolate.Cosine.Check L.points)
        (width : |L.width.real| ≤ 1)
        {B : ℤ} (z : Phase.Chart B L.scale L.rows)
        (sym : CalSheetResidual.Reflection.sym L.rows)
        (join : ∀ j : Fin ((p+1)+(p+1)), ∀ k,
            (L.rows j.castSucc).b k = (L.rows j.succ).a k)
        (neg : ∀ i, L.points (i.natAdd d) = -L.points ((r i).castAdd d))
        {T : Fin d → Snapshot ((p+1)+(p+1))}
        (h : ∀ i, Recorded (L.frame (i.castAdd d)) (T i)) :
        ∀ i, Consistent (L.frame i) (extend r T i) := by
    have u (i) : |(L.atNode i).real| ≤ 1 := by
        rw [Scheme.atNode_eq,abs_mul]
        exact mul_le_one₀ width (abs_nonneg _) (ok.1 i)
    have a (i : Fin d) := checked (L.valid z _ (u _)) (h i)
    intro i
    refine Fin.addCases (fun j => ?_) (fun j => ?_) i
    · rw [extend,Fin.append_left]
      exact a j
    rw [extend,Fin.append_right]
    let k := (r j).castAdd d
    have w := a (r j)
    have pair : Mirror (Tabulate.curves (L.frame (j.natAdd d)))
            (Tabulate.curves (L.frame k)) := by
        rw [Scheme.frame_eq,Scheme.frame_eq]
        have step : (L.atNode k).real = -(L.atNode (j.natAdd d)).real := by
            simp only [k,Scheme.atNode_eq,neg,Interpolate.Cosine.val,Int.cast_neg,neg_div,
                mul_neg,neg_neg]
        rw [step]
        exact CalSheetResidual.Reflection.opposite L.pos z.valid sym (u _)
    have meet (l : Fin ((p+1)+(p+1))) :
            (Tabulate.curves (L.frame k) l.castSucc).b =
                (Tabulate.curves (L.frame k) l.succ).a := by
        rw [Scheme.frame_eq]
        simp only [Phase.panels,Data.Row.get,show (L.rows l.castSucc).b = (L.rows l.succ).a
            from funext (join l)]
    constructor
    · rw [pair.expense]
      exact w.cost
    intro l
    rw [pair.jump meet,real,Int.cast_neg,neg_div,neg_sub_neg,abs_sub_comm]
    exact w.ties _

def finalAt (i : Fin 12) := finalScheme.frame i

theorem final_samples {T : Fin 6 → Snapshot 10} (h : Half 6 finalScheme Fin.rev T) :
        Phase.finalChecks := by
    have c : Phase.Chart 192 (10^15) (Data.long true) :=
        ⟨by norm_num,Data.long_valid true,ComplexProfile.long_good true,le_rfl⟩
    exact final_checks (through (d := 6) finalScheme Fin.rev Interpolate.Cosine.good12
        (by norm_num [finalScheme,Numeric.Fraction.real]) c
        (CalSheetResidual.Reflection.long_sym true) (by decide +kernel) (by decide +kernel)
        h.1) h.2

theorem fixed_samples {T : Fin 12 → Snapshot 10} (h : Half 12 fixedScheme id T) :
        Phase.fixedChecks := by
    have c : Phase.Chart 192 (10^15) (Data.long false) :=
        ⟨by norm_num,Data.long_valid false,ComplexProfile.long_good false,le_rfl⟩
    exact fixed_checks (through (d := 12) fixedScheme id Phase.good24
        (by norm_num [fixedScheme,Numeric.Fraction.real]) c
        (CalSheetResidual.Reflection.long_sym false) (by decide +kernel) (by decide +kernel)
        h.1) h.2

theorem early_samples {T : Fin 39 → Snapshot 8} (h : Half 39 earlyScheme id T) :
        Phase.earlyChecks := by
    have c : Phase.Chart 7 (10^14) Data.short :=
        ⟨by norm_num,Data.short_valid,ComplexProfile.short_good,by decide⟩
    exact early_checks (through (d := 39) earlyScheme id Phase.good78
        (by norm_num [earlyScheme,Numeric.Fraction.real]) c
        CalSheetResidual.Reflection.short_sym (by decide +kernel) (by decide +kernel)
        h.1) h.2

end

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Reflection

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric

open Cal Tabulate

theorem final_of_records {T : Fin 6 → Snapshot 10}
        (h : Reflection.Half 6 finalScheme Fin.rev T) :
        ∀ q, finalZone q →
            Numeric (movingBoard q) finalWeights (finalDelta q) 9 true 3e-14
                (finalBase + 1.06e-7*(midpoint q.toFirst)^2) (Board.endCost Endpoint.final q.h) :=
    final_of_bounds (Phase.final_trial (Reflection.final_samples h))

theorem fixed_of_records {T : Fin 12 → Snapshot 10}
        (r : Reflection.Half 12 fixedScheme id T)
        (s : ∀ q, fixedZone q → Long.Means (fixedBoard q)) :
        ∀ q, fixedZone q →
            Numeric (fixedBoard q) fixedWeights (fixedDelta q) 9 false 2e-12
                (fixedFloor + 1.06e-7*(midpoint q.toFirst)^2) 0 :=
    fixed_of_bounds (Phase.fixed_trial (Reflection.fixed_samples r)) s

theorem early_of_records {T : Fin 39 → Snapshot 8}
        (r : Reflection.Half 39 earlyScheme id T)
        (s : ∀ e, (∀ l, RankBox e l) → Moving e →
            Matrices ((earlyGrid e).coordinates (early e)) true
                (Board.endCost Endpoint.early e.moving)) :
        ∀ e, (∀ l, RankBox e l) → Moving e →
            Numeric (early e) earlyWeights (earlyDelta e) 7 true 2e-12
                (earlyFloor + 1.058e-7*(midpoint e.toFirst)^2)
                (Board.endCost Endpoint.early e.moving) :=
    early_of_bounds (Phase.early_trial (Reflection.early_samples r)) s

end Witsenhausen.Anchor.Discharge.CalSheetNumeric

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Receipt

open Cal Tabulate
open CalSheetResidual.Numeric (Panel)
open Reflection (finalAt)

set_option maxRecDepth 48000

noncomputable section

variable {n : ℕ}

/-- A single panel pays for movement and a single receiver. An interior
link additionally needs all four payments, since either end of a panel
can occur in the adjacent cut's tie. -/
structure Single where
    move : ℤ
    value : ℤ
    low : ℤ
    high : ℤ
deriving DecidableEq

structure Pair where
    value : ℤ
    lowLeft : ℤ
    highLeft : ℤ
    lowRight : ℤ
    highRight : ℤ
deriving DecidableEq

open CalSheetResidual.Numeric (digit Fraction)

structure Values where
    m : ℕ
    f : ℕ
    t : ℕ

def combine (P : Panel) (c : Fraction) (s : Bool) (k : ℕ) : Values :=
    ⟨panelGrid P c s k .mass,panelGrid P c s k .first,panelGrid P c s k .second⟩

def siteFn (k j : ℕ) (p q : Values) : Site :=
    ⟨divisor (k+j),digit p.m j + digit q.m j,digit p.f j + digit q.f j,
        digit p.t j + digit q.t j⟩

/-- Four packed columns cover the positive and negative lattice rays.
Both costs and endpoint payments use the same three moment columns. -/
structure Columns (α : Type) where
    pos : α
    posTail : α
    neg : α
    negTail : α

def pack {α : Type} (f : Bool → ℕ → α) : Columns α :=
    ⟨f false 0,f false 513,f true 0,f true 513⟩

def Columns.get {α : Type} (u : Columns α) (s : Bool) (k : ℕ) : α :=
    if s then (if k = 0 then u.neg else u.negTail)
    else (if k = 0 then u.pos else u.posTail)

def evaluate (p q : Columns Values) (s : Bool) (k j : ℕ) :=
    siteFn k j (p.get s k) (q.get s k)

def priceAt (p q : Columns Values) :=
    average fun s k j => charge (evaluate p q s k j)

def paid (p q : Columns Values) (c v : Fraction) :=
    let u := pack (pointGrid c v)
    average fun s k j => Tabulate.risk (evaluate p q s k j) (digit (u.get s k) j) v

def single (P : Panel) : Single :=
    let c := pivot P P
    let v := pack (combine P c)
    ⟨Tabulate.transport P,priceAt v v / 2,
        paid v v c (endpoint P false),paid v v c (endpoint P true)⟩

def pair (P Q : Panel) : Pair :=
    let c := pivot P Q
    let p := pack (combine P c)
    let q := pack (combine Q c)
    ⟨priceAt p q,paid p q c (endpoint P false),paid p q c (endpoint P true),
        paid p q c (endpoint Q false),paid p q c (endpoint Q true)⟩

theorem agree {f g : Bool → ℕ → ℕ → ℤ}
        (h : ∀ s j, row f s j = row g s j) : average f = average g := by
    simp only [average,ledger,h]

theorem packed_price (P Q : Panel) :
        let c := pivot P Q
        priceAt (pack (combine P c)) (pack (combine Q c)) = Tabulate.price P Q := by
    apply agree
    intro s j
    cases s <;> simp only [row,evaluate,Columns.get,pack,combine,siteFn,site,data,
        Bool.false_eq_true,if_false,if_true,show (513:ℕ) ≠ 0 by decide]

theorem packed_payment (P Q : Panel) (v : Fraction) :
        let c := pivot P Q
        paid (pack (combine P c)) (pack (combine Q c)) c v = payment P Q v := by
    apply agree
    intro s j
    cases s <;> simp only [row,evaluate,Columns.get,pack,combine,siteFn,site,data,
        Bool.false_eq_true,if_false,if_true,show (513:ℕ) ≠ 0 by decide]

def cost (S : Fin (n+1) → Single) (P : Fin n → Pair) :=
    (∑ i, (S i).move) + ((S 0).value + (S (Fin.last n)).value +
        ∑ j, (P j).value) - ∑ i, (S i).value

def tie (F : Fin (n+1) → Panel) (S : Fin (n+1) → Single) (P : Fin n → Pair)
        (j : Fin n) :=
    let b := cut (F j.castSucc)
    let p := (penalty (endpoint (F j.castSucc) true) b).round precision
    let q := (penalty (endpoint (F j.succ) false) b).round precision
    let l := Fin.cases (motive := fun _ => ℤ) (S 0).high (fun i => (P i).highRight) j.castSucc
    let r := Fin.lastCases (motive := fun _ => ℤ) (S (Fin.last n)).low
        (fun i => (P i).lowLeft) j.succ
    p + (l + (P j).highLeft - (S j.castSucc).high) -
        (q + ((P j).lowRight + r - (S j.succ).low))

def Balance (F : Fin (n+1) → Panel) (T : Snapshot n) (S : Fin (n+1) → Single)
        (P : Fin n → Pair) : Prop :=
    cost S P = T.cost ∧ ∀ j, tie F S P j = T.ties j

instance (F : Fin (n+1) → Panel) (T : Snapshot n)
        (S : Fin (n+1) → Single) (P : Fin n → Pair) : Decidable (Balance F T S P) := by
    unfold Balance
    infer_instance

theorem certify {F : Fin (n+1) → Panel} {T : Snapshot n}
        (S : Fin (n+1) → Single) (P : Fin n → Pair)
        (a : ∀ i, single (F i) = S i) (b : ∀ j, pair (F j.castSucc) (F j.succ) = P j)
        (v : Balance F T S P) : Recorded F T := by
    have u : S = fun i => single (F i) := (funext a).symm
    have w : P = fun j => pair (F j.castSucc) (F j.succ) := (funext b).symm
    subst S P
    simp only [Balance,cost,tie,single,pair,packed_payment,packed_price] at v
    refine ⟨v.1,fun j => Eq.trans ?_ (v.2 j)⟩
    let s (k) := payment (F k) (F k)
    let t (i : Fin n) := payment (F i.castSucc) (F i.succ)
    have left (k : Fin (n+1)) :
            Fin.cases (motive := fun _ => Fraction → ℤ)
                (s 0) t k (endpoint (F k) true) =
            Fin.cases (motive := fun _ => ℤ) (s 0 (endpoint (F 0) true))
                (fun i => t i (endpoint (F i.succ) true)) k := by
        cases k using Fin.cases
        · rfl
        simp only [Fin.cases_succ]
    have right (k : Fin (n+1)) :
            Fin.lastCases (motive := fun _ => Fraction → ℤ)
                (s (Fin.last n)) t k (endpoint (F k) false) =
            Fin.lastCases (motive := fun _ => ℤ)
                (s (Fin.last n) (endpoint (F (Fin.last n)) false))
                (fun i => t i (endpoint (F i.castSucc) false)) k := by
        cases k using Fin.lastCases
        · simp only [Fin.lastCases_last]
        simp only [Fin.lastCases_castSucc]
    dsimp only [jump,net]
    rw [Fin.lastCases_castSucc,Fin.cases_succ,← left,← right]

/- Compute a candidate table for the first half of the phase grid. The
kernel checks each equality independently against the original frame.
The emitted definitions are receipts and a proof recorded for every node. -/
open Lean Elab Command in
def emit {d n : ℕ} [NeZero (d+d)] [NeZero n]
        (frame : Fin (d+d) → Fin (n+1) → Panel) (source : Name) : CommandElabM Unit := do
    let atId := mkIdent source
    let mut values : Array Term := #[]
    let mut phases : Array (TSyntax `tactic) := #[]
    for i in [:d] do
        let S := mkIdent (.mkSimple s!"solo{i}")
        let L := mkIdent (.mkSimple s!"link{i}")
        let number := fun x : Int => do
            if x < 0 then `(-$(quote x.natAbs)) else `($(quote x.natAbs))
        let mut solo : Array Term := #[]
        let mut linked : Array Term := #[]
        -- Tabulate the coefficients once for all 72 source nodes. The
        -- equality proofs below still use the original frame directly.
        let panels := Vector.ofFn fun j =>
            let P := frame (Fin.ofNat (d+d) i) j
            let coeff := Vector.ofFn P.c
            { P with c := coeff.get }
        let tile := panels.get
        let cells := Vector.ofFn (fun j => single (tile j))
        let edges := Vector.ofFn (fun j : Fin n => pair (tile j.castSucc) (tile j.succ))
        for a in cells do
            solo := solo.push (← `(⟨$(← number a.move),$(← number a.value),
                $(← number a.low),$(← number a.high)⟩))
        for a in edges do
            linked := linked.push (← `(⟨$(← number a.value),$(← number a.lowLeft),
                $(← number a.highLeft),$(← number a.lowRight),$(← number a.highRight)⟩))
        elabCommand (← `(def $S : Fin $(quote (n+1)) → Single := ![$solo,*]))
        elabCommand (← `(def $L : Fin $(quote n) → Pair := ![$linked,*]))
        let mut singles : Array (TSyntax `tactic) := #[]
        let mut links : Array (TSyntax `tactic) := #[]
        for j in [:n+1] do
            let name := mkIdent (.mkSimple s!"single_{i}_{j}")
            elabCommand (← `(theorem $name :
                    single ($atId $(quote i) $(quote j)) = $S $(quote j) := by
                decide +kernel))
            singles := singles.push (← `(tactic| exact $name))
        for j in [:n] do
            let name := mkIdent (.mkSimple s!"pair_{i}_{j}")
            elabCommand (← `(theorem $name :
                    pair ($atId $(quote i) $(quote j)) ($atId $(quote i) $(quote (j+1))) =
                        $L $(quote j) := by
                decide +kernel))
            links := links.push (← `(tactic| exact $name))
        let row := mkIdent (.mkSimple s!"phase_{i}")
        let mut jumps : Array Term := #[]
        for j in [:n] do
            let b := tie tile cells.get edges.get (Fin.ofNat n j)
            jumps := jumps.push (← number b)
        let v ← `(⟨$(← number (cost cells.get edges.get)),![$jumps,*]⟩)
        values := values.push v
        elabCommand (← `(theorem $row : Recorded ($atId $(quote i)) $v := by
            refine certify $S $L ?_ ?_ (by decide +kernel)
            · intro j
              fin_cases j
              $singles:tactic*
            intro j
            fin_cases j
            $links:tactic*))
        phases := phases.push (← `(tactic| exact $row))
    let tab := mkIdent `receipts
    elabCommand (← `(def $tab (i : Fin $(quote d)) : Snapshot $(quote n) :=
        let xs : List (Snapshot $(quote n)) := [$values,*]
        xs.get ⟨i.val,i.isLt⟩))
    let checked := mkIdent `recorded
    elabCommand (← `(theorem $checked (i : Fin $(quote d)) :
            Recorded ($atId (i.castAdd $(quote d))) ($tab i) := by
        fin_cases i
        $phases:tactic*))

section Verification

set_option maxHeartbeats 600000000
set_option Elab.async false

run_cmd emit (d := 6) (n := 10) finalAt ``finalAt

theorem verified : Reflection.Half 6 finalScheme Fin.rev receipts :=
    ⟨recorded,by decide +kernel⟩

end Verification

end

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Receipt

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric

open Cal

theorem final_numeric :
        ∀ q, finalZone q →
            Numeric (movingBoard q) finalWeights (finalDelta q) 9 true 3e-14
                (finalBase + 1.06e-7*(midpoint q.toFirst)^2) (Board.endCost Endpoint.final q.h) :=
    final_of_records Receipt.verified

end Witsenhausen.Anchor.Discharge.CalSheetNumeric
