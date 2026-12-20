import AnchorSameWindow

/-! Pointwise signed majorants for the same-population kernel correction.
The scalar prefix test uses crossing location, mean difference and a
single observation endpoint. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

def logistic (x : ℝ) := Real.exp x / (1+Real.exp x)
def mainPart (y : ℝ) := (y^2*(1-0.362^2)-y^4)/2
def gainPart (y : ℝ) := max (y^2-0.032761) 0/2
def lossPart (y : ℝ) := min (y^2-0.032761) 0*50
def signalFloor (t d y : ℝ) := max 5.125 (d-0.362-0.032761*|y-t|)
def upperW (y : ℝ) := Real.exp (0.362*y+0.362^2/2)

def pane (t d y : ℝ) :=
    let a := 0.032761*(y-t)^2/2
    let x := logistic (d*(y-t)-a)
    let z := logistic (d*(y-t)+a)
    min (x*mainPart y) (z*mainPart y) +
        gainPart y * min (x*(1-x)) (z*(1-z)) * (signalFloor t d y ^ 2-0.362^2) +
        z * lossPart y

def shell (y : ℝ) :=
    let c := if y < 0 then Real.exp (-5.125*1.57+0.362^2/2) else upperW y
    c * ((y^4+0.362^2*y^2+100*0.032761)/2)

structure SameCells : Prop where
    cross : 8000*phi (6.125-0.362) ≤ phi (10-6.125)
    partials : ∀ t ∈ Icc (1.57:ℝ) 6.125, ∀ d ∈ Icc (5.125:ℝ) 10,
        ∀ x ∈ Icc (0:ℝ) 8, -0.155 ≤ ∫ y in Icc 0 x, upperW y * pane t d y ∂noise
    tails : (∫ y in (Icc (0:ℝ) 8)ᶜ, shell y ∂noise) ∈ Ioo (0:ℝ) 0.001

def difference (b y h U V : ℝ) :=
    (1-h)*moment b y ((1-h)*U+h*V) - moment b y U

theorem difference_lower {b y h U V : ℝ} (e : b^2 ≤ 0.032761)
        (a : h ∈ Icc (0:ℝ) 1) (j : U ∈ Icc (0:ℝ) (0.362^2))
        (k : V ∈ Icc (5.125^2:ℝ) 100) :
        h*mainPart y + gainPart y * (h*(1-h)) * (V-0.362^2) + h*lossPart y ≤
            difference b y h U V := by
    have hn := a.1
    have hp := sub_nonneg.mpr a.2
    have w : mainPart y ≤ -moment b y U := by
        unfold mainPart moment
        have t := mul_le_mul_of_nonneg_left e (sq_nonneg b)
        linarith only [t,sq_nonneg b,mul_nonneg (sq_nonneg b) (sq_nonneg y),
            mul_nonneg (sq_nonneg b) j.1,mul_le_mul_of_nonneg_left j.2 (sq_nonneg y)]
    have x : 0 ≤ V-U := by linarith [k.1,j.2]
    have v : 0 ≤ h*(1-h) := by positivity
    have d : gainPart y * (h*(1-h)) * (V-0.362^2) + h*lossPart y ≤
            h*(1-h)*(y^2-b^2)*(V-U)/2 := by
        unfold gainPart lossPart
        rcases le_total 0 (y^2-0.032761) with z|z
        · rw [max_eq_left z,min_eq_right z]
          have r := mul_le_mul_of_nonneg_left
              (mul_le_mul (sub_le_sub_left e (y^2)) (sub_le_sub_left j.2 V)
                (by linarith [k.1]) (by linarith)) v
          linarith only [r]
        rw [max_eq_right z,min_eq_left z]
        have t : h*(1-h)*(V-U) ≤ h*100 := by
            exact mul_le_mul (by nlinarith [sq_nonneg h]) (by linarith [j.1,k.2]) x hn
        have p := mul_le_mul_of_nonpos_left t z
        have q := mul_le_mul_of_nonneg_right (sub_le_sub_left e (y^2)) (mul_nonneg v x)
        linarith only [p,q]
    have m := mul_le_mul_of_nonneg_left w hn
    unfold difference moment
    unfold moment at m
    linarith only [m,d]

theorem difference_debit {b y h U V : ℝ} (e : b^2 ≤ 0.032761)
        (a : h ∈ Icc (0:ℝ) 1) (j : U ∈ Icc (0:ℝ) (0.362^2))
        (k : V ∈ Icc (5.125^2:ℝ) 100) :
        -(h*((y^4+0.362^2*y^2+100*0.032761)/2)) ≤ difference b y h U V := by
    apply le_trans _ (difference_lower e a j k)
    have t : 0 ≤ gainPart y * (h*(1-h)) * (V-0.362^2) := by
        have z : 0 ≤ gainPart y := div_nonneg (le_max_right _ _) (by norm_num)
        have := a.1
        have := sub_nonneg.mpr a.2
        have : 0 ≤ V-0.362^2 := by linarith [k.1]
        positivity
    have l : -0.032761 ≤ min (y^2-0.032761) 0 := le_min (by nlinarith) (by norm_num)
    unfold lossPart mainPart
    linarith only [t,mul_le_mul_of_nonneg_left l a.1,mul_nonneg a.1 (sq_nonneg y)]

theorem logistic_mono : Monotone logistic := by
    intro x y h
    unfold logistic
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    linarith only [Real.exp_le_exp.mpr h]

theorem pane_lower {t d y h U V b : ℝ}
        (e : b^2 ≤ 0.032761) (a : h ∈ Icc (0:ℝ) 1)
        (j : U ∈ Icc (0:ℝ) (0.362^2)) (k : V ∈ Icc (5.125^2:ℝ) 100)
        (lo : logistic (d*(y-t)-0.032761*(y-t)^2/2) ≤ h)
        (hi : h ≤ logistic (d*(y-t)+0.032761*(y-t)^2/2))
        (v : signalFloor t d y ^ 2 ≤ V) :
        pane t d y ≤ difference b y h U V := by
    apply le_trans _ (difference_lower e a j k)
    unfold pane
    dsimp only
    apply add_le_add
    · apply add_le_add
      · rcases le_total 0 (mainPart y) with o|o
        · exact min_le_of_left_le (mul_le_mul_of_nonneg_right lo o)
        · exact min_le_of_right_le (mul_le_mul_of_nonpos_right hi o)
      have r : 0 ≤ h*(1-h) := mul_nonneg a.1 (sub_nonneg.mpr a.2)
      have z : 0 ≤ gainPart y := div_nonneg (le_max_right _ _) (by norm_num)
      refine mul_le_mul (mul_le_mul_of_nonneg_left ?_ z) (sub_le_sub_right v _)
          (by nlinarith [show 5.125 ≤ signalFloor t d y from le_max_left _ _])
          (mul_nonneg z r)
      rcases le_total h (1/2) with w|w
      · exact min_le_of_left_le (by nlinarith [sq_nonneg (h -
            logistic (d*(y-t)-0.032761*(y-t)^2/2))])
      · exact min_le_of_right_le (by nlinarith [sq_nonneg (h -
            logistic (d*(y-t)+0.032761*(y-t)^2/2))])
    · exact mul_le_mul_of_nonpos_right hi (mul_nonpos_of_nonpos_of_nonneg
          (min_le_right _ _) (by norm_num))

end Cloud

end

end Witsenhausen.Anchor
