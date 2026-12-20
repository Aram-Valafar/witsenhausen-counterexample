import AnchorCalSupports

/-! Exact finite-difference accounting. At unchanged odds the support
is evaluated at the original trial, with zero debit. No lower bound on
the magnitude of a nonzero ratio change is used. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

def GA (M c : ℝ) (a b : ℝ → ℝ) (t : ℝ) :=
    G (shift a (c*t)) (refit M c a b t)

def GB (M c : ℝ) (a b : ℝ → ℝ) (t : ℝ) :=
    G (shift b (-c*t)) (refit M c a b t)

def D (M c : ℝ) (a b : ℝ → ℝ) (t : ℝ) :=
    joint M (1+t) (shift a (c*t)) (shift b (-c*t))

def debit (M c : ℝ) (a b : ℝ → ℝ) (t : ℝ) :=
    (D M c a b 0 - D M c a b t + t*Rbar b (fit M 1 a b) +
        2*c*t*(M*avg (GA M c a b t) - (1+t)*avg (GB M c a b t)))/t^2

def change (t w α : ℝ) (U V : ℝ → ℝ) (z : ℝ) :=
    if t = 0 then α else w*(U z-V z)/t

def HA (M c : ℝ) (a b : ℝ → ℝ) (α t : ℝ) :=
    change t M α (GA M c a b t) (GA M c a b 0)

def HB (M c : ℝ) (a b : ℝ → ℝ) (β t : ℝ) :=
    change t (1+t) β (GB M c a b t) (GB M c a b 0)

theorem no_shift (a : ℝ → ℝ) : shift a 0 = a := by ext; simp [shift]

theorem refit_zero (M c : ℝ) (a b : ℝ → ℝ) :
        refit M c a b 0 = fit M 1 a b := by simp [refit,no_shift]

theorem GA_zero (M c : ℝ) (a b : ℝ → ℝ) : GA M c a b 0 = G a (fit M 1 a b) := by
    simp [GA,refit_zero,no_shift]

theorem GB_zero (M c : ℝ) (a b : ℝ → ℝ) : GB M c a b 0 = G b (fit M 1 a b) := by
    simp [GB,refit_zero,no_shift]

theorem D_zero (M c : ℝ) (a b : ℝ → ℝ) : D M c a b 0 = joint M 1 a b := by
    simp [D,no_shift]

theorem debit_exact (M c t : ℝ) (a b : ℝ → ℝ) :
        D M c a b t - 2*c*t*(M*avg (GA M c a b t)-(1+t)*avg (GB M c a b t)) =
        M*Rbar a (fit M 1 a b) + (1+t)*Rbar b (fit M 1 a b) - debit M c a b t*t^2 := by
    by_cases h : t = 0
    · subst t
      simp [D_zero,joint]
    rw [debit,div_mul_cancel₀ _ (pow_ne_zero 2 h),D_zero,joint]
    ring

variable {U V z : ℝ → ℝ}

theorem small_change (h : Small U) (k : Small V) (t w α : ℝ) :
        Small (change t w α U V) := by
    by_cases e : t = 0
    · rw [show change t w α U V = fun _ => α by ext; simp [change,e]]
      exact small_const α
    simp only [show change t w α U V = fun x => w*(U x-V x)/t by
        ext; simp [change,e]]
    fun_prop

theorem change_exact (h : Small U) (k : Small V) (i : Small z)
        (t w α : ℝ) (e : t = 0 → U = V) :
        w * cross z U = w * cross z V + t * cross z (change t w α U V) := by
    have j : (fun x => t * change t w α U V x) = fun x => w*(U x-V x) := by
        ext x
        by_cases p : t = 0
        · simp [p,e p]
        simp only [change,if_neg p,mul_div_cancel₀ _ p]
    rw [← cross_scale t,j,cross_scale,cross_sub i h k]
    ring

variable {a b x y : ℝ → ℝ} {M l r u v l' r' u' v' t : ℝ}

theorem normalization (h : Arc a l r) (k : Arc b u v) (i : Arc x l' r') (j : Arc y u' v')
        (p : 0 < M) (q : 0 < 1+t) (c α β : ℝ) :
        M * pay (shift a (c*t)) (x-shift a (c*t)) (refit M c a b t) +
        (1+t) * pay (shift b (-c*t)) (y-shift b (-c*t)) (refit M c a b t) =
        M * pay a (x-a) (fit M 1 a b) + (1+t) * pay b (y-b) (fit M 1 a b) -
        debit M c a b t*t^2 + 2*t*(cross (x-a) (HA M c a b α t) +
            cross (y-b) (HB M c a b β t)) := by
    have d : Moderate (refit M c a b t) := (h.shifted _).fit_mod (k.shifted _) p q
    have z := h.fit_mod k p zero_lt_one
    have ga := change_exact (z := x-a) (small_G (h.shifted (c*t)).small d) (small_G h.small z)
        (i.small.sub h.small) t M α (by intro e; simp [e,no_shift,refit_zero])
    have gb := change_exact (z := y-b) (small_G (k.shifted (-c*t)).small d) (small_G k.small z)
        (j.small.sub k.small) t (1+t) β (by intro e; simp [e,no_shift,refit_zero])
    have w := debit_exact M c t a b
    rw [push h i d,push k j d,HA,HB,GA_zero,GB_zero]
    unfold D joint GA GB at w
    simp only [GA,GB,pay,exposure] at *
    unfold refit at *
    linarith only [w,ga,gb]

def delta (m n X Y : ℝ) := Y/n-X/m
def ratio (m n X Y : ℝ) := (Y/n)/(X/m) - 1
def loss (m n X Y K : ℝ) := n/(X/m) * K * delta m n X Y ^2

variable {m n X Y : ℝ}

theorem masses (p : 0 < m) (q : 0 < n) (e : 0 < X) (f : 0 < Y) :
        0 < 1+ratio m n X Y ∧ (X/m*n)*(m/n) = X ∧
        (X/m*n)*(1+ratio m n X Y) = Y ∧ X/m*ratio m n X Y = delta m n X Y := by
    unfold ratio delta
    rw [add_sub_cancel]
    refine ⟨by positivity,?_,?_,?_⟩ <;> field_simp

theorem scaled {s K : ℝ} (p : 0 < s) (n Δ t : ℝ) (j : s*t = Δ)
        {P Q u v : ℝ} (e : P = Q - K*t^2 + 2*t*(u+v)) :
        (s*n)*P = (s*n)*Q - n/s*K*Δ^2 + 2*(n*Δ)*(u+v) := by
    rw [e,← j]
    field_simp

theorem pair_debit (cells : Cells) {rev last : Bool}
        (h : Arc a l r) (k : Arc b u v) (i : Arc x l' r') (j : Arc y u' v')
        (p : 0 < m) (q : 0 < n) (e : 0 < X) (f : 0 < Y) (c α β : ℝ)
        (z : ratio m n X Y = t)
        (first : Oriented rev last X Y (l+c*t) (r+c*t) (u+ -c*t) (v+ -c*t))
        (second : Oriented rev last X Y l' r' u' v') :
        X*pay a (x-a) (fit m n a b) + Y*pay b (y-b) (fit m n a b) -
            loss m n X Y (debit (m/n) c a b t) +
            2*(n*delta m n X Y)*(cross (x-a) (HA (m/n) c a b α t) +
                cross (y-b) (HB (m/n) c a b β t)) ≤ (i.law e).C (j.law f) := by
    obtain ⟨d,w,o,g⟩ := masses p q e f
    rw [z] at d o g
    have pos := div_pos e p
    have adj : fit (m/n) 1 a b = fit m n a b := by
        rw [← fit_scale a b (m/n) 1 q,mul_div_cancel₀ _ q.ne',mul_one]
    have t0 : refit (m/n) c a b t = fit X Y (shift a (c*t)) (shift b (-c*t)) := by
        rw [refit,← fit_scale _ _ _ _ (mul_pos pos q),w,o]
    have bnd := pair_oriented cells (h.shifted (c*t)) (k.shifted (-c*t)) i j e f first second
    have E := scaled pos n _ _ g (normalization h k i j (div_pos p q) d c α β)
    rw [t0,adj,mul_add,mul_add,← mul_assoc,← mul_assoc (X/m*n) (1+t),w,o,
        ← mul_assoc,← mul_assoc (X/m*n) (1+t),w,o] at E
    unfold loss
    exact E.ge.trans bnd

end Cal

end

end Witsenhausen.Anchor
