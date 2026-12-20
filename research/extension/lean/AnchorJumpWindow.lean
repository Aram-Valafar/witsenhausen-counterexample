import AnchorJumpBudget

/-! A one-sided exponential integral and its application to the
negative part of the Euler weight at a short jump. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

def wedge (c k z : ℝ) := max (c-z) 0 * Real.exp (k*(z-c))

theorem wedge_eq (i : 0 < k) (t : ℝ) :
        (∫ z, wedge t k z) = (1/k)^2 := by
    have v := Real.integral_rpow_mul_exp_neg_mul_Ioi (by norm_num : (0:ℝ) < 2) i
    have y : Real.Gamma 2 = 1 := by
        norm_num
    rw [y,mul_one,Real.rpow_two,show (2:ℝ)-1 = 1 by norm_num] at v
    simp only [Real.rpow_one] at v
    rw [← integral_sub_left_eq_self _ volume t]
    have h (z : ℝ) : wedge t k (t-z) =
            (Ioi (0:ℝ)).indicator (fun x => x * Real.exp (-(k*x))) z := by
        rw [wedge,sub_sub_cancel,sub_right_comm,sub_self,zero_sub,mul_neg]
        rcases lt_or_ge 0 z with w|w
        · rw [indicator_of_mem (mem_Ioi.mpr w),max_eq_left w.le]
        rw [indicator_of_notMem (show z ∉ Ioi 0 from not_lt.mpr w),max_eq_right w,zero_mul]
    simp only [h,integral_indicator measurableSet_Ioi,v]

theorem wedge_int (i : 0 < k) (t : ℝ) : Integrable (wedge t k) volume := by
    by_contra h
    exact (show (1/k)^2 ≠ 0 by positivity) ((wedge_eq i t).symm.trans (integral_undef h))

theorem wedge_pos (t k z : ℝ) : 0 ≤ wedge t k z :=
    mul_nonneg (le_max_right _ _) (Real.exp_pos _).le

def smallCharge (z : ℝ) := 0.4*36*0.000008*wedge 0.8 12 z

theorem short_int : Integrable smallCharge volume :=
    (wedge_int (by norm_num) _).const_mul _

theorem short_loss : (∫ z, smallCharge z) ≤ 0.000002 := by
    unfold smallCharge
    rw [integral_const_mul,wedge_eq (by norm_num)]
    norm_num

theorem short_cover (i : z ≤ 0.8) :
        phi z*((0.8-z)*(shortCap z)^2) ≤ smallCharge z := by
    have a : phi z ≤ 0.4 := by
        rw [phi_exp]
        exact (mul_le_of_le_one_right (phi_pos _).le
            (Real.exp_le_one_iff.mpr (by linarith only [sq_nonneg z]))).trans phi_price
    have b : Real.exp (6*(z-1.8)+0.067)^2 ≤ 0.000008*Real.exp (12*(z-0.8)) := by
        rw [sq,← Real.exp_add,show 6*(z-1.8)+0.067+(6*(z-1.8)+0.067) =
            -11.866+12*(z-0.8) by ring,Real.exp_add]
        apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
        apply discount 11 0.866 <;> norm_num
    rw [shortCap,mul_pow,smallCharge,wedge,max_eq_left (sub_nonneg.mpr i)]
    refine le_trans (mul_le_mul_of_nonneg_right a
        (mul_nonneg (sub_nonneg.mpr i) (by positivity))) ?_
    linarith only [mul_le_mul_of_nonneg_left b (sub_nonneg.mpr i)]

/-! Lower rectangles for the logistic moment. The last window is
unbounded in D. Its first sampled z is already above the crossing. -/

structure Window where
    lo : ℝ
    hi : ℝ
    level : ℝ
    rate : ℝ
    first : ℕ
    last : ℕ

namespace Window

variable {s : Window} {D c H : ℝ} {i : ℕ}

def edge (i : ℕ) := (i:ℝ)/512

theorem monotone_edge : Monotone edge := fun _ _ h =>
    div_le_div_of_nonneg_right (Nat.cast_le.mpr h) (by norm_num)

def odds (s : Window) (i : ℕ) :=
    min (s.lo*(edge i-s.level)) (s.hi*(edge i-s.level))

def floor (s : Window) (i : ℕ) :=
    max ((1-0.14/s.lo)/(1+Real.exp (-s.odds i))-0.055/s.lo) 0

def bar (s : Window) (i : ℕ) :=
    phi (edge (i+1)) * (edge i-factor s.lo) * (s.floor i)^2

def target (s : Window) :=
    0.08*s.rate/s.lo + (0.021002 + factor s.lo *
        (0.0053*Real.sqrt (0.1*(s.lo*s.rate)+0.04)))/s.lo^2

def Test (s : Window) := s.target < (∑ i ∈ Finset.Ico s.first s.last, s.bar i)/512

structure Covers (s : Window) (D c H : ℝ) : Prop where
    lower : 6 ≤ s.lo
    contains : s.lo ≤ D
    upper : D ≤ s.hi ∨ s.level ≤ edge s.first
    top : c ≤ s.level
    size : H ≤ s.rate*D
    origin : 0.8 ≤ edge s.first
    order : s.first ≤ s.last
    finish : edge s.last ≤ 0.8*s.lo

variable (h : s.Covers D c H)

theorem decreasing (p : a ≤ b) : factor b ≤ factor a := by
    unfold factor
    have e := le_max_left (6:ℝ) (0.8*a)
    gcongr
    linarith

include h

theorem Covers.compare (a : s.first ≤ i) (b : edge i ≤ z) :
        s.odds i ≤ (z-c)*D := by
    have d := h.lower.trans h.contains
    have g := mul_le_mul_of_nonneg_right (sub_le_sub b h.top) (by linarith : 0 ≤ D)
    refine le_trans ?_ g
    rcases le_total s.level (edge i) with p|p
    · exact (min_le_left _ _).trans ((mul_le_mul_of_nonneg_right h.contains
          (sub_nonneg.mpr p)).trans_eq (mul_comm _ _))
    rcases h.upper with m|m
    · exact (min_le_right _ _).trans ((mul_le_mul_of_nonpos_right m
          (sub_nonpos.mpr p)).trans_eq (mul_comm _ _))
    rw [odds,le_antisymm p (m.trans (monotone_edge a)),sub_self]
    simp

theorem Covers.entry (a : s.first ≤ i) (b : edge i ≤ z) :
        D*s.floor i ≤ max (entryFloor D c z) 0 := by
    have p : 0 < s.lo := by linarith only [h.lower]
    have d := p.trans_le h.contains
    have k : 0 ≤ 1-0.14/D :=
        sub_nonneg.mpr ((div_le_iff₀ d).mpr (by linarith only [h.lower,h.contains]))
    have e : (1-0.14/s.lo)/(1+Real.exp (-s.odds i))-0.055/s.lo ≤
            (1-0.14/D)/(1+Real.exp (-((z-c)*D)))-0.055/D := by
        have j := h.compare a b
        have r := h.contains
        gcongr
    rw [floor,mul_max_of_nonneg _ _ d.le,mul_zero]
    refine max_le_max ((mul_le_mul_of_nonneg_left e d.le).trans_eq ?_) le_rfl
    rw [entryFloor,Real.exp_neg]
    field_simp
    ring

end Window

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

namespace Window

variable {s : Window} {D c H : ℝ} {i : ℕ}

/-! Scale the error budget with the lower endpoint of the D cell and
integrate each included cell. No infinite tail is truncated in the upper bound. -/

theorem target_le (h : s.Covers D c H) (u : 0 ≤ H) :
        0.08*H+0.021002+factor D*(0.0053*Real.sqrt (0.1*H+0.04)) ≤
            D^2*s.target := by
    have p : 0 < s.lo := by linarith only [h.lower]
    have d := p.trans_le h.contains
    have q : 0 ≤ s.rate := nonneg_of_mul_nonneg_left (u.trans h.size) d
    let v := D/s.lo
    have ev : v*s.lo = D := div_mul_cancel₀ _ p.ne'
    have a : 1 ≤ v := (one_le_div p).mpr h.contains
    have b : v ≤ v^2 := by nlinarith only [a]
    have w : H ≤ v^2*(s.lo*s.rate) := by
        refine h.size.trans (le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_right b
            (mul_nonneg p.le q)))
        rw [← mul_assoc,ev,mul_comm]
    have t : Real.sqrt (0.1*H+0.04) ≤ v^2*Real.sqrt (0.1*(s.lo*s.rate)+0.04) := by
        refine le_trans ?_ (mul_le_mul_of_nonneg_right b (Real.sqrt_nonneg _))
        apply Real.sqrt_le_iff.mpr
        have g : 0 ≤ v := by linarith only [a]
        refine ⟨by positivity,?_⟩
        rw [mul_pow,Real.sq_sqrt (by positivity)]
        linarith only [w,a,b]
    have k := mul_le_mul (decreasing h.contains)
        (mul_le_mul_of_nonneg_left t (by norm_num : (0:ℝ) ≤ 0.0053))
        (by positivity) (factor_bounds _).1.le
    have e : D^2*s.target = v^2*(0.08*(s.lo*s.rate)+0.021002+
            factor s.lo*(0.0053*Real.sqrt (0.1*(s.lo*s.rate)+0.04))) := by
        unfold target v
        field_simp
        ring
    rw [e]
    linarith only [w,a,b,k]

theorem integrate {f : ℝ → ℝ} (h : s.Covers D c H) (i : Integrable f volume)
        (g : ∀ z, 0 ≤ f z)
        (e : ∀ r ∈ Finset.Ico s.first s.last, ∀ z ∈ Icc (edge r) (edge (r+1)),
            D^2*s.bar r ≤ f z) :
        D^2*((∑ r ∈ Finset.Ico s.first s.last, s.bar r)/512) ≤ ∫ z, f z := by
    refine le_trans ?_ (setIntegral_le_integral (s := Ioc (edge s.first) (edge s.last)) i
        (.of_forall g))
    rw [← intervalIntegral.integral_of_le (monotone_edge h.order),
        ← intervalIntegral.sum_integral_adjacent_intervals_Ico h.order
            (fun _ _ => i.intervalIntegrable),← mul_div_assoc,Finset.mul_sum,Finset.sum_div]
    refine Finset.sum_le_sum fun r k => ?_
    apply le_trans _ (intervalIntegral.integral_mono_on (monotone_edge (Nat.le_succ r))
        (intervalIntegrable_const) i.intervalIntegrable (e r k))
    rw [intervalIntegral.integral_const,smul_eq_mul]
    unfold edge
    push_cast
    exact le_of_eq (by ring)

end Window

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

namespace Window

variable {s : Window} {D c H : ℝ} {i : ℕ}

variable (f : Physical p l j true 13) (h : ChainStep p l j.T j.V)
    (v : j.Coarse (price p l j)) (o : j.Outer)

/-! The logistic lower sum contradicts stationarity on each window.
Here D measures consecutive outgoing signals. The earlier positive-part
estimate used the separately bounded height at the later cut. -/

def objective (w : ℝ → ℝ) (D z : ℝ) := phi z * bill w (factor D) z + smallCharge z

include f h

theorem objective_nonneg (z : ℝ) : 0 ≤ objective (residue (dec p l) j.b) j.D z := by
    rw [objective,bill]
    rcases le_total 0.8 z with a|a
    · exact add_nonneg (mul_nonneg (phi_pos _).le (mul_nonneg
          (sub_nonneg.mpr ((factor_bounds _).2.trans a)) (sq_nonneg _)))
          (mul_nonneg (by norm_num) (wedge_pos _ _ _))
    have k := pow_le_pow_left₀ (le_max_right _ _) (short_bound f h a) 2
    have b := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left k
        (sub_nonneg.mpr a)) (phi_pos z).le
    have e := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right (factor_bounds j.D).2
        (sq_nonneg (max (residue (dec p l) j.b z) 0))) (phi_pos z).le
    linarith only [e,b,short_cover a]

include v o

theorem rectangle (t : s.Covers j.D j.c j.h) (m : i ∈ Finset.Ico s.first s.last)
        (e : z ∈ Icc (edge i) (edge (i+1))) :
        j.D^2*s.bar i ≤ objective (residue (dec p l) j.b) j.D z := by
    obtain ⟨a,b⟩ := Finset.mem_Ico.mp m
    have d : 0 ≤ j.D := by linarith only [v.gap]
    have k := t.origin.trans (monotone_edge a)
    have y : 0 ≤ z := by linarith only [k,e.1]
    have g := e.2.trans ((monotone_edge b).trans
        (t.finish.trans (mul_le_mul_of_nonneg_left t.contains (by norm_num))))
    have u := (t.entry a e.1).trans (floor_le f v o h y g)
    have c := phi_mono (show |z| ≤ |edge (i+1)| by
        rw [abs_of_nonneg y,abs_of_nonneg (y.trans e.2)]; exact e.2)
    have w := mul_le_mul c (sub_le_sub e.1 (decreasing t.contains))
        (sub_nonneg.mpr ((factor_bounds s.lo).2.trans k)) (phi_pos _).le
    have n : 0 ≤ z-factor j.D :=
        sub_nonneg.mpr ((factor_bounds _).2.trans (k.trans e.1))
    have q := mul_le_mul w (pow_le_pow_left₀ (mul_nonneg d
        (show 0 ≤ s.floor i from le_max_right _ _)) u 2)
        (sq_nonneg _) (mul_nonneg (phi_pos _).le n)
    rw [bar,objective,bill]
    refine le_trans ?_ (le_add_of_nonneg_right (show 0 ≤ smallCharge z from
        mul_nonneg (by norm_num) (wedge_pos _ _ _)))
    linarith only [q]

theorem exclude (t : s.Covers j.D j.c j.h) (g : s.Test) : False := by
    let w := residue (dec p l) j.b
    have m : Moderate w := residue_mod (f.stat.side_mod l) _
    have a := normal_int (bill_int m (factor j.D))
    have k : 45.2 ≤ j.T := by
        have d := v.width
        unfold Triple.width at d
        linarith only [d,o.start]
    have b := available f h v le_rfl v.length (short_bill k)
    have e := integrate t (a.add short_int) (objective_nonneg f h)
        (fun _ u _ v' => rectangle f h v o t u v')
    rw [integral_add' a short_int,← normal] at e
    have d : 0 < j.D := by linarith only [v.gap]
    have r := (target_le t (by linarith only [v.rise])).trans_lt
        (mul_lt_mul_of_pos_left g (pow_pos d 2))
    unfold w at e
    linarith only [e,r,b,short_loss]

end Window

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

namespace Window

variable {s : Window} {D c H : ℝ} {i : ℕ}

/-! The 32 windows of width 1/16, the [8,9] window and the infinite
one. Empty short windows are discarded only by their width bounds. -/

def left (i : Fin 32) := ((96:ℝ)+i.val)/16
def right (i : Fin 32) := left i + 1/16
def least (a : ℝ) := a/2 + 3.1 - 4.375/a
def most (b : ℝ) := ((b/2-1.8)*b+0.001)*25/40
def levelMax (a b : ℝ) := b/2 - (least a*(80+least a)/50-0.001)/b
def rateMax (a b : ℝ) := (b^2-2.5*a+2.5*most b+1)/(2*a-2.5)/a

def short (i : Fin 32) : Window :=
    ⟨left i,right i,levelMax (left i) (right i),rateMax (left i) (right i),
        410,128*(96+i.val)/5-1⟩

def middle : Window := ⟨8,9,2.6,0.70,410,3275⟩
def infinite : Window := ⟨9,9,2.6,0.70,1332,3685⟩

theorem mesh (a : 6 ≤ D) (b : D ≤ 8) :
        ∃ i : Fin 32, left i ≤ D ∧ D ≤ right i := by
    let m := ⌊16*D-96⌋₊
    have h : (m:ℝ) ≤ 16*D-96 := Nat.floor_le (by linarith)
    have k : 16*D-96 < (m:ℝ)+1 := Nat.lt_floor_add_one _
    by_cases e : m < 32
    · refine ⟨⟨m,e⟩,?_⟩
      simp only [right,left]
      constructor <;> linarith
    have i : (32:ℝ) ≤ m := by exact_mod_cast (le_of_not_gt e)
    refine ⟨31,?_⟩
    norm_num [right,left]
    constructor <;> linarith

theorem edge_bounds (i : Fin 32) :
        6 ≤ left i ∧ (short i).first ≤ (short i).last ∧
        edge (short i).last ≤ 0.8*left i := by
    have h : (0:ℝ) ≤ (i.val:ℝ) := by positivity
    refine ⟨by unfold left; linarith,by simp only [short]; omega,?_⟩
    have n := Nat.cast_div_le (α := ℝ) (m := 128*(96+i.val)) (n := 5)
    have m := Nat.cast_le (α := ℝ) |>.mpr (Nat.sub_le (128*(96+i.val)/5) 1)
    unfold edge short left
    push_cast at n
    dsimp only
    linarith only [m,n]

theorem size_bounds (o : j.Outer) (v : j.Coarse x)
        (d : 6 ≤ a) (e : a ≤ j.D) (g : j.D ≤ b) :
        least a ≤ j.width ∧ j.width ≤ most b := by
    have p : 0 < a := by linarith
    have q := p.trans_le e
    constructor
    · refine le_trans ?_ (width_trial v o)
      unfold least
      gcongr
    have i := o.lower_log
    rw [area] at i
    have k := mul_nonneg (show 0 ≤ j.width by linarith only [v.width])
        (show 0 ≤ 2*j.S+j.width-80 by linarith only [v.width,o.start])
    have m := (mul_le_mul_of_nonneg_left (sub_le_sub (div_le_div_of_nonneg_right g
        (by norm_num : (0:ℝ) ≤ 2)) v.cross) q.le).trans (mul_le_mul_of_nonneg_right g
            (by linarith only [d,e,g]))
    unfold most
    linarith only [i,k,m]

theorem level_bound (o : j.Outer) (v : j.Coarse x)
        (d : 6 ≤ a) (e : a ≤ j.D) (g : j.D ≤ b) : j.c ≤ levelMax a b := by
    have q : 0 < j.D := by linarith
    have r := q.trans_le g
    have f : 4.375/a ≤ 4.375/6 := by gcongr
    have m : 0 ≤ least a := by unfold least; linarith only [d,f]
    have n := (size_bounds o v d e g).1
    have k := mul_le_mul n (show 80+least a ≤ 2*j.S+j.width by
        linarith only [n,o.start]) (by linarith only [m])
        (by linarith only [v.width])
    have i := o.lower_log
    rw [area] at i
    have y : 0 ≤ j.D/2-j.c := by
        apply nonneg_of_mul_nonneg_right _ q
        linarith only [i,v.width,mul_nonneg (show 0 ≤ j.width by linarith only [v.width])
            (show 0 ≤ 2*j.S+j.width-80 by linarith only [v.width,o.start])]
    unfold levelMax
    rw [le_sub_comm,div_le_iff₀ r]
    have u := mul_le_mul g (sub_le_sub_right (div_le_div_of_nonneg_right g
        (by norm_num : (0:ℝ) ≤ 2)) j.c) y r.le
    linarith only [k,i,u]

theorem rate_bound (o : j.Outer) (v : j.Coarse x)
        (d : 6 ≤ a) (e : a ≤ j.D) (g : j.D ≤ b) : j.h ≤ rateMax a b*j.D := by
    have p : 0 < a := by linarith
    have q := p.trans_le e
    have n := (size_bounds o v d e g).2
    have k := mul_le_mul_of_nonneg_left e (show 0 ≤ j.h by linarith only [v.rise])
    have w : j.h ≤ rateMax a b*a := by
        unfold rateMax
        rw [div_mul_cancel₀ _ p.ne',le_div_iff₀ (by linarith)]
        linarith only [n,k,pow_le_pow_left₀ q.le g 2,e,o.upper,step_id j]
    have t : 0 ≤ rateMax a b := nonneg_of_mul_nonneg_left
        ((show 0 ≤ j.h by linarith only [v.rise]).trans w) p
    exact w.trans (mul_le_mul_of_nonneg_left e t)

theorem covers_small (o : j.Outer) (v : j.Coarse x) (d : j.D ≤ 8) :
        ∃ i : Fin 32, least (left i) ≤ most (right i) ∧ (short i).Covers j.D j.c j.h := by
    obtain ⟨i,e,g⟩ := mesh v.gap d
    obtain ⟨k,m,u⟩ := edge_bounds i
    obtain ⟨y,z⟩ := size_bounds o v k e g
    exact ⟨i,y.trans z,k,e,Or.inl g,level_bound o v k e g,rate_bound o v k e g,
        by norm_num [short,edge],m,u⟩

end Window

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

open Budget.Window

/-! Only finite sums remain as input to the spacing induction. The
previous cut is used for the upper crossing and movement bounds. -/

structure JumpCells : Prop where
    gap : ∀ i : Fin 32, least (left i) ≤ most (right i) → (short i).Test
    middle : Budget.Window.middle.Test
    infinite : Budget.Window.infinite.Test

theorem JumpCells.wide (cells : JumpCells) (f : Physical p l j true 13)
        (step : ChainStep p l j.T j.V)
        (v : j.Coarse (price p l j)) (o : j.Outer) : j.Broad := by
    have d : 8 < j.D := by
        by_contra! u
        obtain ⟨i,z,w⟩ := covers_small o v u
        exact exclude f step v o w (cells.gap i z)
    apply Triple.broad v o d.le
    by_contra! u
    have k := shift_range v o d.le
    rcases le_total j.D 9 with a|a
    · refine exclude f step v o ?_ cells.middle
      exact ⟨by norm_num [Budget.Window.middle],d.le,Or.inl a,u.le,k,
          by norm_num [Budget.Window.middle,edge],
          by decide,by norm_num [Budget.Window.middle,edge]⟩
    refine exclude f step v o ?_ cells.infinite
    exact ⟨by norm_num [Budget.Window.infinite],a,
          Or.inr (by norm_num [Budget.Window.infinite,edge]),u.le,k,
        by norm_num [Budget.Window.infinite,edge],by decide,
          by norm_num [Budget.Window.infinite,edge]⟩

end Lateral

end

end Witsenhausen.Anchor
