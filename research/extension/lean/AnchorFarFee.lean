import AnchorChargeMoments
import AnchorChargeRegion

/-! A geometric allowance for each further band. The real age variable
also covers both faces where the order of two additions switches. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

variable {S : ℝ → Flux → Flux → Prop} {o : Order}
variable {W : Order → ℝ → ℝ → ℝ}

namespace Far

def start (r : Bool) : ℝ := if r then 88 else 16.8
def rebate (r : Bool) : ℝ := if r then 0 else -13.9
def rate (r : Bool) : ℝ := if r then 0.098 else 0.108
def factor (r : Bool) : ℝ := if r then 4 else 1
def power (r : Bool) (D : ℝ) :=
    rebate r+0.0001+(0.379+0.014*0.534)*D-rate r*D^2
def length (D : ℝ) := 1.534*D+2.014

theorem initial (r : Bool) :
        Real.exp (power r (start r))*(1111000*factor r*(length (start r))^5) ≤ 0.0007 := by
    cases r
    · exact tariff 37 0.889 (by norm_num)
          (by norm_num [power,rebate,start,rate]) (by norm_num [start,factor,length])
          (by norm_num [start,factor,length,denom])
    exact tariff 60 0 (by norm_num)
        (by norm_num [power,rebate,start,rate]) (by norm_num [start,factor,length])
        (by norm_num [start,factor,length,denom])

theorem half (s : 0 ≤ a) : Real.exp (-a) ≤ (0.5:ℝ)^a := by
    have k : Real.exp (-1) ≤ 0.5 := by
        rw [Real.exp_neg,inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
        linarith only [Real.exp_one_gt_d9]
    have e := Real.rpow_le_rpow (Real.exp_pos _).le k s
    rw [Real.rpow_def_of_pos (Real.exp_pos _),Real.log_exp,neg_one_mul] at e
    exact e

theorem tangent (s : 0 ≤ a) (g : start r+8.4*a ≤ D) :
        power r D*length (start r)+5*(length D-length (start r)) ≤
            (power r (start r)+ -a)*length (start r) := by
    cases r <;> norm_num [power,rebate,rate,length,start] at g ⊢
    · linarith only [s,g,sq_nonneg (D-16.8)]
    linarith only [s,g,sq_nonneg (D-88)]

theorem decline (s : 0 ≤ a) (g : start r+8.4*a ≤ D) :
        1111000*factor r*(Real.exp (power r D)*length D^5) ≤ 0.0007*(0.5:ℝ)^a := by
    have n : 0 < start r := by cases r <;> norm_num [start]
    have j : 0 ≤ D := by linarith only [s,g,n]
    have t := decay 5 (by unfold length; positivity) (by unfold length; positivity)
        (by simpa only [Nat.cast_ofNat] using tangent s g :
            power r D*length (start r)+((5:ℕ):ℝ)*(length D-length (start r)) ≤
                (power r (start r)+ -a)*length (start r))
    refine (mul_le_mul_of_nonneg_left t
        (show 0 ≤ 1111000*factor r by cases r <;> norm_num [factor])).trans ?_
    rw [Real.exp_add]
    convert mul_le_mul (initial r) (half s) (Real.exp_pos _).le
        (by norm_num : (0:ℝ) ≤ 0.0007) using 1
    ring

/-! Complete the Gaussian square for both signs of the observation
and both sides of the source. Divide off the unused noise powers. -/

def gain (r : Bool) (D : ℝ) := 0.379*D+rebate r-(rate r+0.142)*D^2
def slope (r : Bool) (D : ℝ) := if r then -D/2 else D/2
def divisor : Order → ℝ
    | .risk => 16.8^2
    | .force => 16.8
    | .slope => 1

def term (r : Bool) (D q v x : ℝ) :=
    1111000*factor r*wide D (gain r D+q*v) q v x

def fee (r : Bool) (D : ℝ) (o : Order) (v x : ℝ) :=
    (divisor o)⁻¹*(term r D (slope r D+0.014) v x+term r D (slope r D-0.014) v x)

def odds (r : Bool) (D y : ℝ) :=
    1.01*factor r*Real.exp (rebate r-(rate r+0.142)*D^2+slope r D*y+0.014*|y|)

def payment (r : Bool) (D y : ℝ) (o : Order) :=
    (divisor o)⁻¹*(1100000*odds r D y*Real.exp (0.379*D)*(D+|y|)^5)

theorem divisor_pos (o : Order) : 0 < divisor o := by cases o <;> norm_num [divisor]

theorem factor_pos (r : Bool) : 0 < factor r := by cases r <;> norm_num [factor]

theorem measurable (r : Bool) (D : ℝ) (o : Order) :
        Measurable (uncurry (fee r D o)) := by
    unfold uncurry fee term wide
    fun_prop

theorem pays (h : 0 ≤ D) (r : Bool) (o : Order) (v y : ℝ) :
        payment r D y o ≤ fee r D o v (y-v) := by
    have j := factor_pos r
    have e (q : ℝ) (k : slope r D*y+0.014*|y| = q*y) :
            payment r D y o = (divisor o)⁻¹*term r D q v (y-v) := by
        unfold payment odds term wide
        rw [add_sub_cancel,add_assoc _ (slope r D*y),k]
        simp only [mul_assoc,← Real.exp_add,gain]
        ring_nf
    unfold fee
    have l (q : ℝ) : 0 ≤ term r D q v (y-v) := by unfold term wide; positivity
    rcases le_total 0 y with k|k
    · rw [e (slope r D+0.014) (by rw [abs_of_nonneg k]; ring)]
      exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (l _))
          (inv_nonneg.mpr (divisor_pos _).le)
    rw [e (slope r D-0.014) (by rw [abs_of_nonpos k]; ring)]
    exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (l _))
        (inv_nonneg.mpr (divisor_pos _).le)

theorem branch {q : ℝ} (s : 0 ≤ a) (g : start r+8.4*a ≤ D)
        (e : v ∈ Icc 0 (0.034*D)) (k : |q| ≤ D/2+0.014) :
        Fee (term r D q v) (0.0007*(0.5:ℝ)^a) := by
    have n : 0 < start r := by cases r <;> norm_num [start]
    have j : 0 ≤ D := by linarith only [s,g,n]
    have d := e.1
    have h : 0 ≤ 1111000*factor r := by have := factor_pos r; positivity
    refine ((wide_fee j (gain r D+q*v) q v).mul h).mono (le_trans ?_ (decline s g))
    refine mul_le_mul_of_nonneg_left (mul_le_mul (Real.exp_le_exp.mpr ?_)
        (pow_le_pow_left₀ (by positivity) ?_ 5) (by positivity) (Real.exp_pos _).le) h
    · have w := mul_le_mul ((le_abs_self _).trans k) e.2 d (by positivity)
      have f : q^2 ≤ (D/2+0.014)^2 := by simpa using pow_le_pow_left₀ (abs_nonneg q) k 2
      unfold gain power
      linarith only [w,f]
    unfold length
    linarith only [(abs_add_le v q).trans (add_le_add (abs_of_nonneg d).le k),e.2]

theorem budget (s : 0 ≤ a) (g : start r+8.4*a ≤ D)
        (e : v ∈ Icc 0 (0.034*D)) (o : Order) :
        Fee (fee r D o v) (0.0014/divisor o*(0.5:ℝ)^a) := by
    have h : 0 ≤ D := by cases r <;> norm_num [start] at g <;> linarith only [s,g]
    have w : |slope r D| = D/2 := by
        cases r <;> simp [slope,abs_div,abs_of_nonneg h]
    have a₀ := branch (q := slope r D+0.014) s g e
        ((abs_add_le _ _).trans (by rw [w,abs_of_pos (by norm_num : (0:ℝ) < 0.014)]))
    have b₀ := branch (q := slope r D-0.014) s g e
        ((abs_sub _ _).trans (by rw [w,abs_of_pos (by norm_num : (0:ℝ) < 0.014)]))
    refine ((a₀.add b₀).mul (inv_nonneg.mpr (divisor_pos o).le)).mono ?_
    exact le_of_eq (by ring)

/-! Payment for a single remote strip at a fixed order of insertion.
The bounds depend on the distance and its lower age bound alone. -/

def weight (D : ℝ) := Real.exp (0.379*D)

def range (D x : ℝ) := Cone (20*D) (3.42*weight D) (100*weight D*(D+|x|))

structure Estimate (r : Bool) (D x : ℝ) (f g : Flux) : Prop where
    base : 0 < f.mass
    first : range D x f
    extra : range D x g
    ratio : share f g ≤ odds r D x

theorem degree_bound (h : 16.8 ≤ d) (o : Order) : d^degree o ≤ (divisor o)⁻¹*d^5 := by
    rw [le_inv_mul_iff₀ (divisor_pos o)]
    have k : 0 ≤ d := by linarith only [h]
    cases o <;> norm_num [degree,divisor]
    · linarith only [mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) h 2)
          (pow_nonneg k 3)]
    linarith only [mul_le_mul_of_nonneg_right h (pow_nonneg k 4)]

theorem Estimate.pay (d : 16.8 ≤ D) (h : Estimate r D x f g)
        (w : v ∈ Icc 0 (0.034*D)) (b : Bool) (o : Order) :
        scale b * |kernel b f g v x o| ≤ fee r D o v (x-v) := by
    have i : 0 ≤ D := by linarith only [d]
    have j : 1 ≤ weight D := Real.one_le_exp (by positivity)
    have a : 0 < weight D := Real.exp_pos _
    have c : 0 ≤ odds r D x := by have := factor_pos r; unfold odds; positivity
    refine le_trans ?_ (pays i r o v x)
    rcases le_or_gt g.mass 0 with e|e
    · rw [vanish h.extra e,zero,abs_zero,mul_zero]
      have z := divisor_pos o
      unfold payment
      positivity
    have j := region cases_checked.2.2 (by linarith only [d] : 8.4 ≤ D) j
        ⟨w.1,by linarith only [d,w.2]⟩ ⟨h.base,e⟩ h.first h.extra rfl rfl
        (by norm_num [distant]) (by norm_num) (by norm_num) (by norm_num [distant])
    have k := j.suited (noise_span ⟨w.1,by linarith only [w.2,d]⟩ x) b o
    have m : 1100000*share f g*weight D ≤ 1100000*odds r D x*weight D :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left h.ratio (by norm_num)) a.le
    refine k.trans ((mul_le_mul m (degree_bound (d.trans (le_add_of_nonneg_right
        (abs_nonneg x))) o) (by positivity) (by positivity)).trans_eq ?_)
    unfold weight payment
    ring

theorem full (s : 0 ≤ a) (g : start r+8.4*a ≤ D)
        (w : u ∈ Icc 0 (0.034*D)) (k : ∀ x f g, S x f g → Estimate r D x f g)
        (b : Bool) (o : Item) : Toll S u b o (farBill.price u b o*(0.5:ℝ)^a) := by
    have d : 16.8 ≤ D := by cases r <;> simp [start] at g <;> linarith only [s,g]
    have l : 0 ≤ (0.5:ℝ)^a := by positivity
    have h (v : ℝ) (e : v ∈ Icc 0 u) : v ∈ Icc 0 (0.034*D) := ⟨e.1,e.2.trans w.2⟩
    refine tolls w.1 (measurable r D)
        (fun i v e x f g a => (k x f g a).pay d (h v e) b i) ?_ ?_ ?_ ?_ o
    · exact (budget s g (h 0 ⟨le_rfl,w.1⟩) .risk).mono
          (mul_le_mul_of_nonneg_right (by norm_num [farBill,divisor]) l)
    · exact (budget s g (h 0 ⟨le_rfl,w.1⟩) .force).mono
          (mul_le_mul_of_nonneg_right (by norm_num [farBill,divisor]) l)
    · exact (budget s g w .force).mono
          (mul_le_mul_of_nonneg_right (by norm_num [farBill,divisor]) l)
    exact fun _ v e => (budget s g (h v e) .slope).mono
        (mul_le_mul_of_nonneg_right (by norm_num [farBill,divisor]) l)

end Far

end Charge

end Lateral.Distant

end

end Witsenhausen.Anchor
