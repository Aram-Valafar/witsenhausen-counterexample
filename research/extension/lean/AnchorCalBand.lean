import AnchorCalMatrix

/-! Per-band accounting for the two incident supports. The half-deduction
for a revealed band cancels once, even at an extreme where one incident
model is the single-band model itself. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

def riskTotal (f g h : ℝ → ℝ) (t : ℝ) :=
    risk g (f t) + risk h (f t) - risk (solo f) (f t)

def gradTotal (f g h : ℝ → ℝ) (t : ℝ) :=
    G f g t + G f h t - G f (solo f) t

def signalError (a b : ℝ) (f g h : ℝ → ℝ) :=
    residual a b f (gradTotal f g h)

def retained (m κ : ℝ) (u : ℝ → ℝ) :=
    m*((0.0399-κ)*avg u^2 + 0.0399*variance u)

def incident (m : ℝ) (f x g : ℝ → ℝ) (a : ℝ) (A : ℝ → ℝ) :=
    m*pay f (x-f) g + 2*a*cross (x-f) A

variable {f d g h x u : ℝ → ℝ} {l r a b c e E : ℝ}

theorem small_risk (p : Small f) (j : Moderate g) : Small (fun t => risk g (f t)) :=
    p.comp (risk_differentiable j).continuous

theorem G_deriv (p : Smooth f d) (j : Moderate g) :
        Smooth (fun t => risk g (f t)) (fun t => 2*G f g t*d t) := by
    have k := p.comp (continuous_iff_continuousAt.mpr fun a =>
        (velocity_deriv j a).continuousAt) (risk_deriv j)
    convert k using 1
    ext t
    rw [G,first_eq j]
    ring

theorem total_smooth (p : Smooth f d) (s : Moderate (solo f))
        (i : Moderate g) (j : Moderate h) :
        Smooth (riskTotal f g h) (fun t => 2*gradTotal f g h t*d t) := by
    have G1 := G_deriv p i
    have G2 := G_deriv p j
    have G3 := G_deriv p s
    have t : (fun t => 2*gradTotal f g h t*d t) =
            fun t => 2*G f g t*d t + 2*G f h t*d t - 2*G f (solo f) t*d t := by
        ext t
        unfold gradTotal
        ring
    rw [t]
    exact ⟨(G1.cont.add G2.cont).sub G3.cont,(G1.slope.add G2.slope).sub G3.slope,
        fun _ q => ((G1.rate _ q).add (G2.rate _ q)).sub (G3.rate _ q)⟩

theorem small_error (p : Arc f l r) (i : Moderate g) (j : Moderate h) (k : a < b) :
        Small (signalError a b f g h) := by
    have u := p.small
    exact ((u.sub (Q_arc k).small).div _).add (((small_G u i).add (small_G u j)).sub
        (small_G u p.solo_mod))

theorem pair_sum (p : Arc f l r) (i : Moderate g) (j : Moderate h) (k : Small u) :
        pay f u g + pay f u h =
        avg (riskTotal f g h) + 2*cross u (gradTotal f g h) + 0.5*variance u := by
    have w := p.small
    have a := small_G w i
    have b := small_G w j
    have s := small_G w p.solo_mod
    have v := small_risk w i
    have y := small_risk w j
    have z := small_risk w p.solo_mod
    unfold riskTotal gradTotal
    rw [avg_sub (v.add y) z,avg_add v y,cross_sub k (a.add b) s,cross_add k a b]
    unfold pay exposure Rbar
    ring

theorem move_split (p : Arc f l r) (i : Moderate g) (j : Moderate h)
        (q : a < b) (w : c < e) (k : Small u) :
        mass c e*(walk c e (f+u) + pay f u g + pay f u h) =
            price c e f (riskTotal f g h) + mass c e*(
                2*cross u (signalError a b f g h) - 2/25*cross u (Q c e-Q a b) +
                0.04*avg u^2+0.54*variance u) := by
    have v := p.small
    have s : Small (gradTotal f g h) :=
        ((small_G v i).add (small_G v j)).sub (small_G v p.solo_mod)
    have y := (Q_arc q).small
    have z := (Q_arc w).small
    have d : (fun t => (f t-Q c e t)/25) =
            fun t => (f t-Q a b t)/25 - (1/25)*((Q c e-Q a b) t) := by
        ext t
        rw [Pi.sub_apply]
        ring
    have o : Small (Q c e-Q a b) := z.sub y
    unfold signalError residual
    rw [add_assoc (walk _ _ _),pair_sum p i j k,walk_shift w v k,d,
        cross_sub k ((v.sub y).div _) ((small_const _).mul o),cross_scale,
        price,cross_add k ((v.sub y).div _) s]
    ring

theorem nominal_spend (p : Small u) (s : Small f)
        (k : ∀ t ∈ Ioo (0:ℝ) 1, |f t| ≤ E) :
        -(10000*E^2) ≤ 2*cross u f + 0.0001*(avg u^2+variance u) := by
    have l : 0 ≤ avg (fun t => 2*(u t*f t)+0.0001*u t^2 + 10000*E^2) := by
        apply integral_nonneg_of_ae
        filter_upwards [uniform_ae] with t ht
        rw [Pi.zero_apply]
        have w := pow_le_pow_left₀ (abs_nonneg _) (k t ht) 2
        rw [sq_abs] at w
        linarith only [w,sq_nonneg (0.01*u t+100*f t)]
    rw [avg_add (by fun_prop) (small_const _),avg_add (by fun_prop) (by fun_prop),
        avg_const,avg_scale,avg_scale] at l
    unfold cross variance
    linarith only [l]

end Cal

end

end Witsenhausen.Anchor
