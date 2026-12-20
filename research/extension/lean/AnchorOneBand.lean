import AnchorSingleBand

/-! The seven one-band prices on 576 positive half-cells. Pair the
two signs of the normal before bounding the signed force at zero. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Ribbon

namespace Single

open Decay

variable {w v : Coord} {i : Bool} {m n x y u z t q a b r M G D X : ℝ}
    {h : Moments} {f g : ℝ → ℝ}

inductive Test
    | hi | lo | risk | initial | force | move | curve

namespace Test

def ceiling : Test → ℝ
    | .hi => 0.057
    | .lo => 0.0004
    | .risk => 0.0017
    | .initial => 0.061
    | .force => 0.10
    | .move => 0.151
    | .curve => 0.14

def reach : Test → ℝ
    | .hi | .lo | .risk | .initial => 0
    | _ => 0.0162

theorem short (c : Test) : 0 ≤ c.reach ∧ c.reach ≤ 0.0162 := by
    cases c <;> norm_num [reach]

def read (c : Test) (u z m r : ℝ) :=
    match c with
    | .hi => 2*m-z*m^2
    | .lo => -(2*m-z*m^2)
    | .risk => |2*m*r|
    | .initial | .force => |2*(1+z*(u-m))*r|
    | .move => |2*((1-z^2)*(m-u)+2*z)*r|
    | .curve => |(1-z^2)*(m^2-2*u*m)+4*z*m|

def charge (c : Test) (X W M G : ℝ) :=
    match c with
    | .hi => 2*M/40+X*(M/40)^2/2
    | .lo => X*(M/40)^2/2
    | .risk => 2*M*G/40^2
    | .initial | .force => 2*G*(1/40+X*(c.reach+M/40^2))
    | .move => 2*G*(W*(c.reach+M/40^2)+2*X/40)
    | .curve => W*((M/40)^2+2*c.reach*M)+4*X*M/40

theorem charge_pos (c : Test) (e : 0 ≤ X) (d : 0 ≤ y) (i : 0 ≤ M) (k : 0 ≤ G) :
        0 ≤ c.charge X y M G := by
    cases c <;> simp only [charge,reach] <;> positivity

def edge (n : ℕ) := (n:ℝ)/64
def delta (n : ℕ) := max |1-edge n^2| |1-edge (n+1)^2|

def cost (c : Test) (n : ℕ) :=
    let X := edge (n+1)
    phi (edge n)*c.charge X (delta n) (maximum c.reach X) (derivative c.reach X)/32

def Cells (c : Test) := (∑ n ∈ Finset.range 576, c.cost n) + 0.00000001 ≤ c.ceiling

theorem square {n : ℕ} (a : x ∈ Icc (edge n) (edge (n+1))) : |1-x^2| ≤ delta n := by
    have p : 0 ≤ edge n := by unfold edge; positivity
    unfold delta
    rw [abs_le]
    refine ⟨?_,?_⟩
    · linarith only [pow_le_pow_left₀ (p.trans a.1) a.2 2,
          (neg_le_abs (1-edge (n+1)^2)).trans (le_max_right |1-edge n^2| _)]
    linarith only [pow_le_pow_left₀ p a.1 2,
        (le_abs_self (1-edge n^2)).trans (le_max_left _ |1-edge (n+1)^2|)]

theorem remainder : (∫ x in Ioi (9:ℝ), phi x*(2*(100*x^8))) ≤ 0.00000001 := by
    let g (x : ℝ) := phi x*(x^8-7*x^6)
    have d (x : ℝ) (_ : x ∈ Ici (9:ℝ)) :
            HasDerivAt (fun t => -(phi t*t^7)) (g x) x := by
        apply ((phi_deriv x).mul ((hasDerivAt_id' _).pow 7)).neg.congr_deriv
        norm_num [g]
        ring
    have l : Tendsto (fun x => -(phi x*x^7)) atTop (𝓝 0) :=
        by simpa only [neg_zero] using (Budget.decay (moderate_pow 7)).neg
    have o : Integrable g volume := Budget.normal_int
        (((moderate_pow 8).sub ((moderate_const _).mul (moderate_pow 6))).integrable 0 1)
    have c := integral_Ioi_of_hasDerivAt_of_tendsto' d o.integrableOn l
    have k := Budget.normal_int
        (((moderate_const 2).mul ((moderate_const 100).mul (moderate_pow 8))).integrable 0 1)
    refine le_trans (integral_mono_ae k.integrableOn (o.const_mul 400).integrableOn ?_) ?_
    · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
      have h : 9 ≤ x := (mem_Ioi.mp hx).le
      unfold g
      linarith only [mul_nonneg (phi_pos x).le (mul_nonneg (show 0 ≤ x^2-14 by
          linarith only [pow_le_pow_left₀ (by norm_num) h 2]) (by positivity : 0 ≤ x^6))]
    rw [integral_const_mul,c,phi_exp]
    have i : Real.exp (-(9^2/2)) ≤ 0.000000000000000003 := by
        apply Budget.discount 40 0.5 <;> norm_num
    linarith only [mul_le_mul Budget.phi_sharp i (Real.exp_pos _).le (by norm_num)]

end Test

end Single

end Lateral.Ribbon

namespace Lateral.Ribbon

namespace Single

open Decay

variable {w v : Coord} {i : Bool} {m n x y u z t q a b r M G D X : ℝ}
    {h : Moments} {f g : ℝ → ℝ}

variable {T s W : ℝ}

/-! A paired majorant for the seven integrands. Retain the products
u times the mean and u times its velocity to avoid dependence on the
unbounded absolute test action. -/

theorem Cap.simple (h : Cap T m r M G) (j : 40 ≤ T) :
        m ≤ M/40 ∧ |r| ≤ G/40 := by
    constructor <;> rw [le_div_iff₀ (by norm_num)]
    · linarith only [h.level,mul_le_mul_of_nonneg_right j h.nonneg]
    linarith only [h.change,mul_le_mul_of_nonneg_right j (abs_nonneg r)]

theorem Cap.products (h : Cap T m r M G) (j : 40 ≤ T) (e : 0 ≤ q)
        (l : u ≤ q*T) :
        m^2+2*u*m ≤ (M/40)^2+2*q*M ∧
        (u+m)*|r| ≤ G*(q+M/40^2) := by
    obtain ⟨a,b⟩ := h.simple j
    have c := mul_le_mul_of_nonneg_right l h.nonneg
    have w := mul_le_mul_of_nonneg_right l (abs_nonneg r)
    constructor
    · linarith only [c,mul_le_mul_of_nonneg_left h.level e,
          pow_le_pow_left₀ h.nonneg a 2]
    linarith only [w,mul_le_mul_of_nonneg_left h.change e,
        mul_le_mul a b (abs_nonneg _) (h.nonneg.trans a)]

theorem triangle (j : 40 ≤ T) (d : 0 ≤ u) (e : 0 ≤ q) (l : u ≤ q*T)
        (h : Cap T m r M G) (a : |x| ≤ X) (b : |1-x^2| ≤ W) :
        |2*m*r| ≤ 2*M*G/40^2 ∧
        |2*(1+x*(u-m))*r| ≤ 2*G*(1/40+X*(q+M/40^2)) ∧
        |2*((1-x^2)*(m-u)+2*x)*r| ≤ 2*G*(W*(q+M/40^2)+2*X/40) ∧
        |(1-x^2)*(m^2-2*u*m)+4*x*m| ≤ W*((M/40)^2+2*q*M)+4*X*M/40 := by
    have w := h.nonneg
    obtain ⟨c,f⟩ := h.simple j
    obtain ⟨t,v⟩ := h.products j e l
    have p : |u-m| ≤ u+m := by
        simpa only [abs_of_nonneg w,abs_of_nonneg d] using abs_sub u m
    have k := mul_le_mul_of_nonneg_right p (abs_nonneg r)
    have s := mul_le_mul a (k.trans v) (by positivity) ((abs_nonneg _).trans a)
    have z := mul_le_mul b (k.trans v) (by positivity) ((abs_nonneg _).trans b)
    have i := mul_le_mul a f (abs_nonneg _) ((abs_nonneg _).trans a)
    have x₀ : |m^2-2*u*m| ≤ (M/40)^2+2*q*M := by
        refine (abs_sub _ _).trans ?_
        rw [abs_of_nonneg (sq_nonneg _),abs_of_nonneg (by positivity)]
        exact t
    refine ⟨?_,?_,?_,?_⟩
    · rw [abs_mul,abs_mul,abs_of_nonneg w,abs_of_pos (by norm_num : (0:ℝ)<2)]
      linarith only [mul_le_mul c f (abs_nonneg _) (w.trans c)]
    · have k₁ := mul_le_mul_of_nonneg_right (abs_add_le 1 (x*(u-m))) (abs_nonneg r)
      rw [abs_one,abs_mul] at k₁
      rw [abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
      linarith only [k₁,f,s]
    · have k₁ := mul_le_mul_of_nonneg_right
          (abs_add_le ((1-x^2)*(m-u)) (2*x)) (abs_nonneg r)
      rw [abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2),abs_sub_comm m u] at k₁
      rw [abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
      linarith only [k₁,z,i]
    refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [abs_mul]
      exact mul_le_mul b x₀ (abs_nonneg _) ((abs_nonneg _).trans b)
    rw [abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<4),abs_of_nonneg w]
    linarith only [mul_le_mul a c w ((abs_nonneg _).trans a)]

theorem paired (c : Test) (j : 40 ≤ T) (d : 0 ≤ u) (l : u ≤ c.reach*T)
        (h : Cap T m r M G) (k : Cap T n s M G) (y : 0 ≤ x)
        (a : x ≤ X) (b : |1-x^2| ≤ W) :
        c.read u x m r + c.read u (-x) n s ≤ 2*c.charge X W M G := by
    have i := h.simple j
    have e := k.simple j
    have w := (triangle j d c.short.1 l h (by rwa [abs_of_nonneg y] : |x| ≤ X) b)
    have g := triangle (W := W) j d c.short.1 l k
        (show |-x| ≤ X by rwa [abs_neg,abs_of_nonneg y]) (by rwa [neg_sq])
    have r₀ := mul_le_mul a (pow_le_pow_left₀ h.nonneg i.1 2) (sq_nonneg _) (y.trans a)
    have s₀ := mul_le_mul a (pow_le_pow_left₀ k.nonneg e.1 2) (sq_nonneg _) (y.trans a)
    cases c <;> simp only [Test.read,Test.charge] at *
    · linarith only [i.1,e.1,s₀,mul_nonneg y (sq_nonneg m)]
    · linarith only [h.nonneg,k.nonneg,r₀,mul_nonneg y (sq_nonneg n)]
    · linarith only [w.1,g.1]
    · linarith only [w.2.1,g.2.1]
    · linarith only [w.2.1,g.2.1]
    · linarith only [w.2.2.1,g.2.2.1]
    linarith only [w.2.2.2,g.2.2.2]

end Single

end Lateral.Ribbon

namespace Lateral.Ribbon

namespace Single

open Decay

variable {w v : Coord} {i : Bool} {m n x y u z t q a b r M G D X : ℝ}
    {h : Moments} {f g : ℝ → ℝ}

/-! Convert the seven finite Gaussian sums into integral bounds.
Apply each bound to both signs with one outer charge. -/

theorem tail_polynomial (e : 9 ≤ x) (c : Test) :
        c.charge x (x^2) (x^2) (2*x^3) ≤ 100*x^8 := by
    have j : 1 ≤ x := by linarith only [e]
    have b (n : ℕ) (i : n ≤ 8) := pow_le_pow_right₀ j i
    cases c <;> simp only [Test.charge,Test.reach] <;>
        linarith only [b 1 (by decide),b 2 (by decide),b 3 (by decide),
            b 4 (by decide),b 5 (by decide),b 6 (by decide),b 7 (by decide),
                (by positivity : 0 ≤ x^8)]

theorem cells (c : Test) (p : c.Cells) (i : Integrable f noise)
        (b : ∀ n < 576, ∀ x ∈ Icc (Test.edge n) (Test.edge (n+1)),
            phi x*(f x+f (-x)) ≤ 64*c.cost n)
        (t : ∀ x, 9 ≤ x → f x+f (-x) ≤ 2*(100*x^8)) :
        (∫ z, f z ∂noise) ≤ c.ceiling := by
    let g x := phi x*f x
    let h x := phi x*(f x+f (-x))
    have j : Integrable g volume := Budget.normal_int i
    have e (x : ℝ) : h x = g x+g (-x) := by simp only [g,h,phi_even,mul_add]
    have k : Integrable h volume := by
        simp only [show h = fun x => g x+g (-x) from funext e]
        exact j.add j.comp_neg
    have v : (∫ x in Ioi (0:ℝ), h x) = (∫ z, f z ∂noise) := by
        rw [Budget.normal,show h = fun x => g x+g (-x) from funext e,
            integral_add j.integrableOn j.comp_neg.integrableOn,
            integral_comp_neg_Ioi,neg_zero,add_comm,← setIntegral_union
                (disjoint_left.mpr fun x a b => (mem_Ioi.mp b).not_ge (mem_Iic.mp a))
                measurableSet_Ioi j.integrableOn j.integrableOn,Iic_union_Ioi,setIntegral_univ]
    rw [← v,← Ioc_union_Ioi_eq_Ioi (show (0:ℝ) ≤ 9 by norm_num),
        setIntegral_union (disjoint_left.mpr fun x u v => (mem_Ioi.mp v).not_ge u.2)
            measurableSet_Ioi k.integrableOn k.integrableOn]
    refine le_trans (add_le_add ?_ (le_trans ?_ Test.remainder)) p
    · have w := intervalIntegral.sum_integral_adjacent_intervals
          (a := Test.edge) (n := 576) (fun _ _ => k.intervalIntegrable)
      rw [show Test.edge 0 = 0 by norm_num [Test.edge],
          show Test.edge 576 = 9 by norm_num [Test.edge],
          intervalIntegral.integral_of_le (by norm_num : (0:ℝ) ≤ 9)] at w
      rw [← w]
      refine Finset.sum_le_sum fun n j => ?_
      have m : Test.edge n ≤ Test.edge (n+1) := by unfold Test.edge; gcongr; omega
      refine (intervalIntegral.integral_mono_on m k.intervalIntegrable
          intervalIntegrable_const (b _ (Finset.mem_range.mp j))).trans_eq ?_
      rw [intervalIntegral.integral_const,smul_eq_mul,Test.edge,Test.edge]
      push_cast
      ring
    refine integral_mono_ae k.integrableOn
        (Budget.normal_int (((moderate_const 2).mul
        ((moderate_const 100).mul (moderate_pow 8))).integrable 0 1)).integrableOn ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    exact mul_le_mul_of_nonneg_left (t _ (mem_Ioi.mp hx).le) (phi_pos _).le

end Single

end Lateral.Ribbon

namespace Lateral.Ribbon

namespace Single

open Decay

variable {w v : Coord} {i : Bool} {m n x y u z t q r M G D X : ℝ}
    {h : Moments} {f g : ℝ → ℝ}

variable {A V : Pairing}

/-! Price all seven columns at an arbitrary point of the finite band
interpolation. The observation moves with the test action only. -/

def load (A V : Pairing) (c : Test) (u z : ℝ) :=
    c.read u z (single A (u+z)) (singleRate A V (u+z))

variable (a : Fit i A) (b : Motion i V) (c : Test)
    (e : 0 ≤ u) (d : u ≤ c.reach*A.atPoint.T)

include a b e d

theorem cell (j : 0 ≤ X) (l : X ≤ 9) (k : |z| ≤ X) :
        Cap A.atPoint.T (single A (u+z)) (singleRate A V (u+z))
            (maximum c.reach X) (derivative c.reach X) := by
    obtain ⟨m,g,p⟩ := single_range a b (u+z)
    rw [singleRate,p]
    apply on_cell a.domain b.rates c.short.2 l _ g
    refine (abs_add_le u z).trans ?_
    rw [abs_of_nonneg e,level]
    linarith only [d,k,mul_le_mul_of_nonneg_left a.domain.front j]

theorem tail (j : 9 ≤ X) (k : |z| ≤ X) :
        Cap A.atPoint.T (single A (u+z)) (singleRate A V (u+z)) (X^2) (2*X^3) := by
    obtain ⟨m,g,p⟩ := single_range a b (u+z)
    rw [singleRate,p]
    have f := (abs_add_le u z).trans (add_le_add le_rfl k)
    rw [abs_of_nonneg e] at f
    have y := d.trans (mul_le_mul_of_nonneg_right c.short.2
        (show 0 ≤ A.atPoint.T by linarith only [a.domain.front]))
    rcases lt_or_ge (0.225*A.atPoint.T) X with t|t
    · exact outside a.domain b.rates j t (by linarith only [t,f,y,j]) g
    have v := plateau a.domain b.rates (by linarith only [t,f,y] :
        |u+z| ≤ 0.2412*A.atPoint.T) g
    exact ⟨v.nonneg,v.level.trans (by linarith only [pow_le_pow_left₀ (by norm_num) j 2]),
        v.change.trans (by linarith only [pow_le_pow_left₀ (by norm_num) j 3])⟩

theorem payment (p : c.Cells) (h : Integrable (load A V c u) noise) :
        (∫ z, load A V c u z ∂noise) ≤ c.ceiling := by
    refine cells c p h ?_ ?_
    · intro n k x hx
      have w : 0 ≤ Test.edge n := by unfold Test.edge; positivity
      have l : Test.edge (n+1) ≤ 9 := by
          rw [Test.edge,div_le_iff₀ (by norm_num)]
          norm_num
          exact_mod_cast (show n+1 ≤ 9*64 from k)
      have i := w.trans hx.1
      have v := i.trans hx.2
      have a₁ := cell a b c e d v l (show |x| ≤ Test.edge (n+1) by
          rw [abs_of_nonneg i]; exact hx.2)
      have a₂ := cell a b c e d v l (show |-x| ≤ Test.edge (n+1) by
          rw [abs_neg,abs_of_nonneg i]; exact hx.2)
      have r := paired c a.domain.front e d a₁ a₂ i hx.2 (Test.square hx)
      have j := phi_mono (show |Test.edge n| ≤ |x| by
          rw [abs_of_nonneg w,abs_of_nonneg i]; exact hx.1)
      refine (mul_le_mul_of_nonneg_left r (phi_pos x).le).trans ?_
      have q := c.charge_pos v ((abs_nonneg _).trans (Test.square hx))
          ((mul_nonneg (by linarith only [a.domain.front]) a₁.nonneg).trans a₁.level)
          ((mul_nonneg (by linarith only [a.domain.front]) (abs_nonneg _)).trans a₁.change)
      simp only [Test.cost]
      linarith only [mul_le_mul_of_nonneg_right j q]
    intro x hx
    have i : 0 ≤ x := by linarith only [hx]
    have w : |1-x^2| ≤ x^2 := by
        rw [_root_.abs_le]
        constructor <;> linarith only [pow_le_pow_left₀ (by norm_num) hx 2]
    refine (paired c a.domain.front e d (tail a b c e d hx (abs_of_nonneg i).le)
        (tail a b c e d hx (show |-x| ≤ x by rw [abs_neg,abs_of_nonneg i])) i le_rfl w).trans ?_
    exact mul_le_mul_of_nonneg_left (tail_polynomial hx c) (by norm_num)

end Single

end Lateral.Ribbon

namespace Lateral.Ribbon

variable {f g : ℝ → ℝ}

/-! Differentiate in the test action at a fixed relative observation.
Polarization reduces the derivative of the profile variation to two
ordinary curvatures. No derivative of a band trace is taken. -/

theorem at_force_mod (a : Moderate f) (u : ℝ) :
        Moderate (fun x => atForce u x (f x)) :=
    have c := moderate_const u
    have v := c.sub a
    (((c.sub moderate_id).mul v.sq).sub ((moderate_const _).mul v)).mul (moderate_tilt u)

def valueR (f : ℝ → ℝ) := ∫ x, f x^2 ∂noise
def valueF (f : ℝ → ℝ) (u : ℝ) := ∫ x, atForce u x (f x) ∂noise

theorem force_eq (h : Moderate g) (u : ℝ) : valueF g u = -velocity g u := by
    let Q y := force (u-y) (u-g y)
    have j : Measurable Q := by have := h.measurable; unfold Q force; fun_prop
    change smooth Q u = _
    rw [smooth_eq j,velocity_integral h,← integral_neg]
    apply integral_congr_ae
    filter_upwards with z
    unfold Q force err
    ring

namespace Single

def variation (f g : ℝ → ℝ) (u : ℝ) := ∫ x, atRate u x (f x) (g x) ∂noise

theorem shifted (h : Moderate f) (k : Moderate g) (u : ℝ) :
        variation f g u = ∫ z, 2*(1+z*(u-f (u+z)))*g (u+z) ∂noise := by
    let q (x : ℝ) := (u-x)*(2*(u-f x)*(-g x))-2*(-g x)
    have m : Measurable q := by
        have := h.measurable
        have := k.measurable
        unfold q
        fun_prop
    change smooth q u = _
    rw [smooth_eq m]
    apply integral_congr_ae
    filter_upwards with x
    unfold q
    ring

theorem polarization (h : Moderate f) (k : Moderate g) :
        variation f g = fun u =>
            (velocity (fun y => f y-g y) u-velocity (fun y => f y+g y) u)/2 := by
    funext u
    let j := h.sub k
    let a := h.add k
    rw [variation]
    rw [show velocity (fun y => f y-g y) u - velocity (fun y => f y+g y) u =
            valueF (fun y => f y+g y) u - valueF (fun y => f y-g y) u by
        rw [force_eq a,force_eq j]; ring,valueF,valueF,
        ← integral_sub ((at_force_mod a u).integrable 0 1) ((at_force_mod j u).integrable 0 1),
        ← integral_div]
    apply integral_congr_ae
    filter_upwards with x
    unfold atRate atForce force
    ring

theorem field (k : Moderate g) (u : ℝ) :
        Integrable (fun z => z*(z*(err g u z)^2)-(err g u z)^2-4*(z*err g u z)+2) noise :=
    have m := k.err u
    ((((moderate_id.mul (moderate_id.mul m.sq)).sub m.sq).sub
        ((moderate_const _).mul (moderate_id.mul m))).add (moderate_const _)).integrable _ _

theorem change (h : Moderate f) (k : Moderate g) (u : ℝ) :
        HasDerivAt (variation f g) (∫ z, 2*((1-z^2)*(f (u+z)-u)+2*z)*g (u+z) ∂noise) u := by
    rw [polarization h k]
    apply (((velocity_deriv (h.sub k) u).sub (velocity_deriv (h.add k) u)).div_const
        2).congr_deriv
    rw [curvature_integral (h.sub k),curvature_integral (h.add k),
        ← integral_sub (field (h.sub k) _) (field (h.add k) _),← integral_div]
    apply integral_congr_ae
    filter_upwards with x
    unfold err
    ring

theorem force_deriv (h : Moderate f) (u : ℝ) :
        HasDerivAt (valueF f)
            ((∫ z, (1-z^2)*(f (u+z)^2-2*u*f (u+z))+4*z*f (u+z) ∂noise)-2) u := by
    rw [show valueF f = fun y => -velocity f y from funext (force_eq h)]
    apply (velocity_deriv h _).neg.congr_deriv
    obtain ⟨i,b⟩ := Lateral.baseline u
    rw [eq_sub_iff_add_eq,add_comm,← sub_eq_add_neg]
    nth_rw 1 [← b]
    rw [curvature_integral h,← integral_sub i (field h _)]
    apply integral_congr_ae
    filter_upwards with x
    unfold err
    ring

end Single

end Lateral.Ribbon

namespace Lateral.Ribbon

/-! The single-band force, action derivative, and variations follow
from seven finite sums. The action and path derivatives are distinct. -/

def OneCells : Prop := ∀ c : Single.Test, c.Cells

structure OneLimits (u : ℝ) (p q : Packet) : Prop where
    force : p.j ∈ Icc (-0.0004:ℝ) 0.057
    decreasing : p.p-p.j ≤ -1.86*u
    localRisk : |q.q| ≤ 0.0017
    localStart : |q.j| ≤ 0.061
    general : |q.p| ≤ 0.10
    difference : |q.p-q.j| ≤ 0.151*u

namespace Single

variable {A V : Pairing} {i : Bool} {u : ℝ}

theorem moderate (h : Moderate (single A)) (k : Moderate (singleRate A V))
        (c : Test) (u : ℝ) : Moderate (load A V c u) := by
    have m := h.translate u
    have r := k.translate u
    have a := moderate_const u
    have b := moderate_id
    have e := (moderate_const (1:ℝ)).sub b.sq
    have j := ((moderate_const (2:ℝ)).mul m).sub (b.mul m.sq)
    have g := (((moderate_const (2:ℝ)).mul
        ((moderate_const 1).add (b.mul (a.sub m)))).mul r).abs
    cases c
    · exact j
    · exact j.neg
    · exact (((moderate_const _).mul m).mul r).abs
    · exact g
    · exact g
    · exact (((moderate_const _).mul
          ((e.mul (m.sub a)).add ((moderate_const _).mul b))).mul r).abs
    exact ((e.mul (m.sq.sub (((moderate_const _).mul a).mul m))).add
        (((moderate_const _).mul b).mul m)).abs

variable (s : OneCells) (a : Fit i A) (b : Motion i V)
    (h : Moderate (single A)) (k : Moderate (singleRate A V))

include s a b h k

theorem charge (c : Test) (e : u ∈ Icc 0 (c.reach*A.atPoint.T)) :
        (∫ z, load A V c u z ∂noise) ≤ c.ceiling :=
    payment a b c e.1 e.2 (s c) ((moderate h k c u).integrable _ _)

theorem start : valueF (single A) 0 ∈ Icc (-0.0004:ℝ) 0.057 := by
    have r := charge s a b h k .hi (u := 0) (by norm_num [Test.reach])
    have v := charge s a b h k .lo (u := 0) (by norm_num [Test.reach])
    simp only [load,Test.read,zero_add,Test.ceiling,integral_neg] at r v
    rw [force_eq h,velocity_zero h,← integral_neg]
    simp only [neg_sub]
    exact ⟨by linarith only [v],r⟩

theorem decreasing (e : u ∈ Icc 0 (0.0162*A.atPoint.T)) :
        valueF (single A) u-valueF (single A) 0 ≤ -1.86*u := by
    obtain ⟨x,i,w⟩ := increment (force_deriv h) 0 u
    rw [uIcc_of_le e.1] at i
    have j := charge s a b h k .curve (u := x) ⟨i.1,i.2.trans e.2⟩
    simp only [Test.ceiling,Test.read,load] at j
    have y := (le_abs_self _).trans (abs_integral_le_integral_abs.trans j)
    rw [w,sub_zero]
    linarith only [mul_le_mul_of_nonneg_right y e.1]

theorem movement (e : u ∈ Icc 0 (0.0162*A.atPoint.T)) :
        |variation (single A) (singleRate A V) u-variation (single A) (singleRate A V) 0| ≤
            0.151*u := by
    obtain ⟨x,i,w⟩ := increment (change h k) 0 u
    rw [uIcc_of_le e.1] at i
    have j := charge s a b h k .move (u := x) ⟨i.1,i.2.trans e.2⟩
    simp only [Test.ceiling,Test.read,load] at j
    rw [w,sub_zero,abs_mul,abs_of_nonneg e.1]
    exact mul_le_mul_of_nonneg_right (abs_integral_le_integral_abs.trans j) e.1

theorem limits (e : u ∈ Icc 0 (0.0162*A.atPoint.T)) :
        OneLimits u (one A u) (oneDrift A V u) := by
    refine ⟨start s a b h k,decreasing s a b h k e,?_,?_,?_,movement s a b h k e⟩
    · have j := charge s a b h k .risk (u := 0) (by norm_num [Test.reach])
      simp only [load,Test.read,zero_add,Test.ceiling] at j
      exact abs_integral_le_integral_abs.trans j
    · change |variation (single A) (singleRate A V) 0| ≤ _
      rw [shifted h k]
      exact abs_integral_le_integral_abs.trans
          (charge s a b h k .initial (u := 0) (by norm_num [Test.reach]))
    change |variation (single A) (singleRate A V) u| ≤ _
    rw [shifted h k]
    exact abs_integral_le_integral_abs.trans (charge s a b h k .force e)

end Single

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

/-! Secants of the within-band price and force. The increment
estimate subtracts the two forces at the same parameter before integration. -/

def reach (w : Coord) := (w.V-w.T)/23

structure Reach (A B : Pairing) (u : ℝ) : Prop where
    pos : 0 ≤ u
    first : u ≤ reach A.atPoint
    second : u ≤ reach B.atPoint

theorem Reach.along (q : Reach A B u) (p : 0 < t) (e : z ∈ Icc 0 t) :
        u ≤ reach (A.slide B t z).atPoint := by
    obtain ⟨x,y⟩ := cast_coeff p e
    have i := mul_le_mul_of_nonneg_left q.first x
    have j := mul_le_mul_of_nonneg_left q.second y
    simp only [Pairing.slide,Coord.along,cast_eq,reach] at i j ⊢
    linarith only [i,j]

theorem Reach.allowed (h : Ray i A B t) (q : Reach A B u) : allowed A B u := by
    refine ⟨q.pos,?_⟩
    have p (a : Coord) (k : Domain i a) (e : u ≤ reach a) : u ≤ 0.107*a.D := by
        unfold reach at e
        linarith only [k.extent,e,k.lower]
    unfold nearGap
    rcases le_total A.atPoint.D B.atPoint.D with w|w
    · rw [min_eq_left w]
      exact p _ h.finish.domain q.first
    rw [min_eq_right w]
    exact p _ h.begin.domain q.second

theorem Ray.one (h : Ray i A B t) (r : ProfileCells) (s : OneCells)
        (k : Reach A B u) (e : z ∈ Icc 0 t) :
        OneLimits u (Ribbon.one (A.slide B t z) u) (oneDrift (A.slide B t z) (A.step B t) u) := by
    have D := (h.fit e).domain
    have f := h.single r
    refine Single.limits s (h.fit e) h.speed (f.val.moderate e) (f.rate.moderate e)
        ⟨k.pos,?_⟩
    have x := k.along h.pos e
    unfold reach at x
    linarith only [x,D.frame,D.front]

structure OneSecants (A B : Pairing) (t u : ℝ) : Prop where
    risk : |Delta t (one A u).q (one B u).q| ≤ 0.0017
    start : |Delta t (one A u).j (one B u).j| ≤ 0.061
    force : |Delta t (one A u).p (one B u).p| ≤ 0.10
    change : |Delta t ((one A u).p-(one A u).j) ((one B u).p-(one B u).j)| ≤ 0.151*u

theorem Ray.within_band (h : Ray i A B t) (r : ProfileCells) (s : OneCells)
        (k : Reach A B u) : OneSecants A B t u := by
    have f := h.single r
    let M := A.slide B t
    let N := A.step B t
    have q : Varies t (fun z => (Ribbon.one (M z) u).q) (fun z => (oneDrift (M z) N u).q) :=
        f.sq.integral
    have j : Varies t (fun z => (Ribbon.one (M z) u).j) (fun z => (oneDrift (M z) N u).j) :=
        (f.force 0).integral
    have p : Varies t (fun z => (Ribbon.one (M z) u).p) (fun z => (oneDrift (M z) N u).p) :=
        (f.force u).integral
    have i₀ : M 0 = B := Pairing.begin _ _ _
    have i₁ : M t = A := Pairing.end A B h.pos
    obtain ⟨z,e,x⟩ := q.mvt h.pos
    obtain ⟨y,w,b⟩ := j.mvt h.pos
    obtain ⟨m,l,c⟩ := p.mvt h.pos
    obtain ⟨n,o,d⟩ := (p.sub j).mvt h.pos
    rw [i₀,i₁] at x b c
    simp only [i₀,i₁] at d
    constructor
    · rw [x]
      exact (h.one r s k (Ioo_subset_Icc_self e)).localRisk
    · rw [b]
      exact (h.one r s k (Ioo_subset_Icc_self w)).localStart
    · rw [c]
      exact (h.one r s k (Ioo_subset_Icc_self l)).general
    rw [d]
    exact (h.one r s k (Ioo_subset_Icc_self o)).difference

end Lateral.Ribbon

end

end Witsenhausen.Anchor
