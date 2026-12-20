import AnchorBinaryContract
import AnchorLaunch

/-! Interpolation of the binary cost in the earlier mass. The cloud stays
fixed throughout both interpolations. Its probability profile is normalized
by the same mass at every knot. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Binary

open Cloud

variable {A : Cloud} {l r M N m : ℝ}

def odds (A : Cloud) (u z : ℝ) := A.mass*phi z / A.den (u-z)

theorem odds_pos (A : Cloud) (u z : ℝ) : 0 < odds A u z :=
    div_pos (mul_pos A.mass_pos (phi_pos _)) (A.den_pos _)

def integrand (A : Cloud) (M u z : ℝ) :=
    M/(M+odds A u z)*(u-A.predict (u-z))^2

def B (A : Cloud) (M u : ℝ) := ∫ z, integrand A M u z ∂noise

theorem integrand_eq (A : Cloud) (p : 0 < m) (u z : ℝ) :
        integrand A (A.mass/m) u z =
            (Past.mk A m p).h u z * (Past.mk A m p).d u z^2 := by
    have a := A.mass_pos
    have b := A.den_pos (u-z)
    have c := phi_pos z
    simp only [integrand,odds,Past.h_eq,Past.d]
    field_simp

theorem integrand_int (A : Cloud) (p : 0 ≤ M) (u : ℝ) :
        Integrable (integrand A M u) noise := by
    rcases p.eq_or_lt with h|h
    · simp [← h,show integrand A 0 u = fun _ => 0 by ext; simp [integrand]]
    have g := div_pos A.mass_pos h
    let P := Past.mk A _ g
    conv => lhs; rw [← div_div_cancel₀ A.mass_pos.ne' (b := M)]
    simp_rw [show integrand A (A.mass/(A.mass/M)) u =
        fun z => P.h u z * P.d u z^2 from funext (integrand_eq A g u)]
    exact ((P.mod_h u).mul (P.mod_d u).sq).integrable 0 1

theorem binary (A : Cloud) (p : 0 < m) (u : ℝ) :
        B A (A.mass/m) u = (Past.mk A m p).A u := by
    simp_rw [B,integrand_eq A p,Past.formula]

theorem B_nn (A : Cloud) (p : 0 ≤ M) (u : ℝ) : 0 ≤ B A M u := by
    refine integral_nonneg fun z => ?_
    have q := odds_pos A u z
    unfold integrand
    positivity

theorem mono (A : Cloud) (p : 0 ≤ M) (q : M ≤ N) (u : ℝ) : B A M u ≤ B A N u := by
    apply integral_mono (integrand_int A p u) (integrand_int A (p.trans q) u)
    intro z
    have g := odds_pos A u z
    apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
    rw [div_le_div_iff₀ (by positivity) (add_pos_of_nonneg_of_pos (p.trans q) g)]
    nlinarith

theorem harmonic_tangent {c x y : ℝ} (h : 0 < c) (p : 0 ≤ x) (q : 0 ≤ y) :
        x/(x+c) ≤ y/(y+c)+c/(y+c)^2*(x-y) := by
    field_simp
    nlinarith only [mul_nonneg h.le (sq_nonneg (x-y))]

theorem chord (A : Cloud) (p : 0 ≤ M) (q : 0 ≤ N) (u : ℝ)
        {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (e : a+b = 1) :
        a * B A M u + b * B A N u ≤ B A (a*M+b*N) u := by
    have t : 0 ≤ a*M+b*N := by positivity
    unfold B
    rw [← integral_const_mul,← integral_const_mul,
        ← integral_add ((integrand_int A p u).const_mul a) ((integrand_int A q u).const_mul b)]
    refine integral_mono (((integrand_int A p u).const_mul a).add
        ((integrand_int A q u).const_mul b)) (integrand_int A t u) ?_
    intro z
    simp only [integrand,← mul_assoc,← add_mul]
    apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
    have h := odds_pos A u z
    apply le_trans (add_le_add (mul_le_mul_of_nonneg_left (harmonic_tangent h p t) ha)
        (mul_le_mul_of_nonneg_left (harmonic_tangent h q t) hb))
    rw [show b = 1-a by linarith]
    exact le_of_eq (by ring)

theorem discount (A : Cloud) (p : 0 ≤ M) {a : ℝ} (ha : 0 ≤ a) (hb : a ≤ 1)
        (q : a*M ≤ N) (u : ℝ) : a * B A M u ≤ B A N u := by
    have h := chord A p le_rfl u ha (sub_nonneg.mpr hb) (by ring)
        (N := 0)
    rw [mul_zero,add_zero] at h
    exact le_trans (le_add_of_nonneg_right (mul_nonneg (sub_nonneg.mpr hb) (B_nn A le_rfl u)))
        (h.trans (mono A (mul_nonneg ha p) q u))

theorem gain (w : A.Within l r) (p : 0 < m) (u : ℝ) :
        m * B A (A.mass/m) u = (A.merge (point p u)).D - A.D := by
    have k := point_in p (show u ∈ Icc u u from ⟨le_rfl,le_rfl⟩)
    have e := (w.confusion k).2
    rw [point_D,sub_zero] at e
    rw [binary A p,Past.loss_total,← integral_const_mul,e]
    refine integral_congr_ae (.of_forall fun y => ?_)
    simp only [confuse,point_den,point_predict,Past.loss,Past.unit,Past.share,Past.combined]
    ring

def Q (M d : ℝ) := ∫ z, M*phi (d-z)/(M*phi (d-z)+phi z)*d^2 ∂noise

theorem atomic (p : 0 < m) (x M u : ℝ) :
        B (point p x) M u = Q M (u-x) := by
    refine integral_congr_ae (.of_forall fun z => ?_)
    have h := phi_pos (u-x-z)
    simp only [integrand,odds,point_mass,point_den,point_predict,sub_right_comm u z x]
    congr 1
    rw [mul_div_mul_left _ _ p.ne',add_div_eq_mul_add_div _ _ h.ne',div_div_eq_mul_div]

theorem contract (w : A.Within l r) {W : Window} (c : Check W) (p : 0 < M)
        {u : ℝ} (h : Fits W M l r u u) :
        Q M (u-A.center) ≤ B A M u := by
    have g := div_pos A.mass_pos p
    have e : A.mass/(A.mass/M) = M := div_div_cancel₀ A.mass_pos.ne'
    have f : Pair W A (point g u) l r u u :=
        ⟨w,point_in g ⟨le_rfl,le_rfl⟩,by rw [point_mass,e]; exact h⟩
    have t := gain (point_in A.mass_pos w.center) g u
    rw [point_D,sub_zero,atomic,point_mass,e] at t
    have s := gain w g u
    rw [e] at s
    apply le_of_mul_le_mul_left _ g
    rw [t,s]
    exact f.shrink c

def threshold (w M d : ℝ) := d/2 - (Real.log M - w^2/8)/d
def short (w M d : ℝ) := (d-w)^2 * noise.real (Ioi (threshold w M d))

theorem short_bound {u w : ℝ} (h : A.Within l r) (p : 0 < M)
        (b : r-l ≤ w) (j : w ≤ u-A.center)
        (o : 0 < u-A.center) (e : 0 ≤ threshold w M (u-A.center)) :
        short w M (u-A.center) ≤ B A M u := by
    let d := u-A.center
    let t := threshold w M d
    let P := Past.mk A _ (div_pos A.mass_pos p)
    have eq (z : ℝ) :
            phi z * Real.exp (d*(z-t)) = M*(phi (d-z)*Real.exp (-(w^2/8))) := by
        rw [phi_exp z,phi_exp (d-z),mul_assoc,← Real.exp_add,
            mul_assoc (phi 0),← Real.exp_add,mul_left_comm M]
        congr 1
        conv => rhs; lhs; rw [← Real.exp_log p]
        rw [← Real.exp_add]
        congr 1
        have c : d ≠ 0 := o.ne'
        unfold t threshold
        field_simp
        ring
    have k (z : ℝ) : Excess.wave d t z ≤ P.h u z := by
        have a := calc
            P.mass * phi z * Real.exp (d*(z-t))
                = A.mass * (phi (u-z-A.center)*Real.exp (-(w^2/8))) := by
                    rw [mul_assoc,eq,sub_right_comm u z]
                    change A.mass/M * (M * _) = _
                    rw [← mul_assoc,div_mul_cancel₀ _ p.ne']
            _ ≤ A.den (u-z) := by
                apply le_trans _ (h.den_lower _)
                apply mul_le_mul_of_nonneg_left _ A.mass_pos.le
                apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
                apply Real.exp_monotone
                nlinarith [h.variance_le,h.lt]
        unfold Excess.wave Excess.switch
        rw [div_le_iff₀ (by positivity)]
        apply le_of_mul_le_mul_left _ (mul_pos P.pos (phi_pos z))
        have q : P.old = A := rfl
        rw [← q] at a
        linarith only [mul_le_mul_of_nonneg_right a (sub_nonneg.mpr (P.bounds u z).2.le),
            P.h_balance u z]
    have i := (Excess.moderate_wave d t).integrable 0 1
    have f := integral_mono (i.const_mul ((d-w)^2))
        (((P.mod_h u).mul (P.mod_d u).sq).integrable 0 1) (by
            intro z
            have v : d-w ≤ P.d u z := by
                change u-A.center-w ≤ u-A.predict (u-z)
                linarith [h.center.1,(h.predict (u-z)).2]
            dsimp only
            rw [mul_comm]
            exact mul_le_mul (k z) (pow_le_pow_left₀ (sub_nonneg.mpr j) v 2) (sq_nonneg _)
                (P.bounds u z).1.le)
    rw [integral_const_mul,← P.formula] at f
    have q := (mul_le_mul_of_nonneg_left (Excess.switch_bound d e) (sq_nonneg (d-w))).trans f
    rw [← binary A (div_pos A.mass_pos p),div_div_cancel₀ A.mass_pos.ne'] at q
    exact q

end Binary

end

end Witsenhausen.Anchor
