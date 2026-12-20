import AnchorCalBand

/-! The first moment uses signed secants. For the centered part, move the
interior endpoints first and the exterior endpoint last. The final mass,
not the mass at the intermediate cut, multiplies both displacements. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {a b c e r s w α β A B κ m M S : ℝ} {f g u : ℝ → ℝ}

def Transport (a b c e W : ℝ) : Prop :=
    ∃ r s A B R, r < s ∧ SpeedTest a b r s A B ∧
        ((r = c ∧ s = e ∧ 0 ≤ R) ∨
        ∃ i K, ExtraTest i r s c e K ∧
            Real.sqrt (mass c e*K*|portion i r s c e| * |distance i r s c e|) ≤ R) ∧
        mass c e/mass r s*(A*|dq a r| + B*|dq b s|)+R ≤ W

theorem transfer (h : a < b) (k : c < e) (j : Transport a b c e w) (i : Small u) :
        mass c e * |cross (center u) (Q c e-Q a b)| ≤ sd u*w := by
    obtain ⟨l,r,d,y,R,o,t,z,v⟩ := j
    let P : Path := ⟨a,b,l,r,h,o⟩
    let E : Path := ⟨l,r,c,e,o,k⟩
    have m : 0 < mass c e := source_Ioo k
    have n : 0 < mass l r := source_Ioo o
    have u0 := sd_nn u
    have q : mass c e * |cross (center u) P.move| ≤
            sd u * (mass c e/mass l r*(d*|dq a l|+y*|dq b r|)) := by
        have g := mul_le_mul_of_nonneg_left (P.segment_bound t i) (div_pos m n).le
        change mass c e / mass l r * (mass l r * _) ≤ _ at g
        rw [← mul_assoc,div_mul_cancel₀ _ n.ne'] at g
        exact g.trans_eq (mul_left_comm _ _ _)
    have j' : mass c e * |cross (center u) E.move| ≤ sd u * R := by
        have g : mass c e * sd E.move ≤ R := by
            rcases z with ⟨z1,z2,z3⟩|⟨w,K,q',r'⟩
            · have g : E.move = 0 := by simp [E,Path.move,z1,z2]
              have o' : variance (0 : ℝ → ℝ) = 0 := by simp [variance,avg]
              simpa only [g,sd,o',Real.sqrt_zero,mul_zero] using z3
            refine le_trans ?_ r'
            have r0 := mul_le_mul_of_nonneg_left (E.extra_bound q') m.le
            rw [← Real.sqrt_sq (mul_nonneg m.le (sd_nn E.move)),mul_pow,sd_sq E.small_move]
            apply Real.sqrt_le_sqrt
            unfold E at *
            dsimp only at r0
            linarith only [r0]
        refine le_trans (mul_le_mul_of_nonneg_left (centered_bound i E.small_move) m.le) ?_
        rw [mul_left_comm]
        exact mul_le_mul_of_nonneg_left g u0
    have m' : cross (center u) (Q c e-Q a b) =
            cross (center u) P.move + cross (center u) E.move := by
        rw [← cross_add i.centered P.small_move E.small_move]
        congr 1
        ext x
        simp only [Path.move,P,E,Pi.sub_apply]
        ring
    rw [m']
    apply (mul_le_mul_of_nonneg_left (abs_add_le _ _) m.le).trans
    rw [mul_add]
    exact (add_le_add q j').trans ((mul_add _ _ _).ge.trans (mul_le_mul_of_nonneg_left v u0))

def meanCharge (a b c e j k α β x y : ℝ) :=
    j*α+k*β - ((avg (Q a b)-x)*dq a c+(y-avg (Q a b))*dq b e)/25

theorem signed_center (h : a < b) (k : c < e) (l : Small f) (o : Small g)
        (p : Small u) (j : Transport a b c e w)
        (v : |α| * sd f + |β| * sd g + w/25 ≤ S) :
        ∃ x ∈ uIcc a c, ∃ y ∈ uIcc b e,
        avg u * meanCharge a b c e α β (avg f) (avg g) x y - sd u*S ≤
            α*cross u f+β*cross u g-mass c e/25*cross u (Q c e-Q a b) := by
    obtain ⟨x,hx,y,hy,d⟩ := first_change h k
    refine ⟨x,hx,y,hy,?_⟩
    have m : 0 < mass c e := source_Ioo k
    have a1 := mul_le_mul_of_nonneg_left (centered_bound p l) (abs_nonneg α)
    have b1 := mul_le_mul_of_nonneg_left (centered_bound p o) (abs_nonneg β)
    rw [← abs_mul] at a1 b1
    have a2 := (neg_le_abs _).trans a1
    have b2 := (neg_le_abs _).trans b1
    have c1 := (mul_le_mul_of_nonneg_left (le_abs_self _) m.le).trans (transfer h k j p)
    rw [centered_cross p l] at a2
    rw [centered_cross p o] at b2
    rw [centered_cross p (show Small (Q c e-Q a b) from
        (Q_arc k).small.sub (Q_arc h).small)] at c1
    unfold meanCharge
    rw [← d]
    linarith only [a2,b2,c1,mul_le_mul_of_nonneg_left v (sd_nn u)]

theorem pay_square {x A b : ℝ} (p : 0 < b) :
        -(A^2/b) ≤ b*x^2+2*x*A := by
    apply le_of_mul_le_mul_left _ p
    rw [mul_neg,mul_div_cancel₀ _ p.ne']
    linarith only [sq_nonneg (b*x+A)]

def absorb (m κ M S : ℝ) := M^2/(κ*m)+S^2/(0.5*m)

theorem pay_center (p : 0 < κ) (h : 0 < m) (k : Small u) (M S : ℝ) :
        -absorb m κ M S ≤
            κ*m*avg u^2 + 0.5*m*variance u + 2*(avg u*M-sd u*S) := by
    have a := pay_square (x := avg u) (A := M) (mul_pos p h)
    have b := pay_square (x := sd u) (A := -S) (show 0 < 0.5*m by positivity)
    rw [neg_sq,sd_sq k] at b
    unfold absorb
    linarith only [a,b]

def tangentDebit (a b c e E : ℝ) :=
    0.1*E*(b-a)*(|dq a c| + |dq b e|) + mass c e*(10000*E^2)

def startPrice (a b c e E : ℝ) (f l r : ℝ → ℝ) :=
    price a b f (riskTotal f l r) +
    toll b e (f 1) (riskTotal f l r 1) - toll a c (f 0) (riskTotal f l r 0) -
    tangentDebit a b c e E

variable {l t C D E : ℝ} {p d x left right : ℝ → ℝ}

theorem band_lower (h : a < b) (k : c < e) (j : Arc p l r) (i : Arc x C D)
        (u : Smooth p d) (o : ∀ t ∈ Ioo (0:ℝ) 1, d t ∈ Icc 0 (0.05*speed a b t))
        (l1 : Moderate left) (r1 : Moderate right)
        (z : ∀ t ∈ Ioo (0:ℝ) 1, |signalError a b p left right t| ≤ E)
        (l2 : Small f) (r2 : Small g)
        (m0 : 0 < κ) (w0 : Transport a b c e w)
        (v : |α| * sd f + |β| * sd g + w/25 ≤ S) :
        ∃ X ∈ uIcc a c, ∃ Y ∈ uIcc b e,
        startPrice a b c e E p left right + retained (mass c e) κ (x-p) -
        absorb (mass c e) κ (meanCharge a b c e α β (avg f) (avg g) X Y) S ≤
            mass c e*walk c e x + incident (mass c e) p x left α f +
                incident (mass c e) p x right β g := by
    have m : 0 < mass c e := source_Ioo k
    have y : Small (x-p) := i.small.sub j.small
    have err := small_error j l1 r1 h
    obtain ⟨X,hX,Y,hY,tr⟩ := signed_center h k l2 r2 y w0 v
    refine ⟨X,hX,Y,hY,?_⟩
    have T := total_smooth u j.solo_mod l1 r1
    have ch := price_change h k u (fun s hs => (o s hs).1) T
    have pos := (abs_nonneg _).trans (z 0.5 (by norm_num))
    have w' := derivative_price h u.slope o pos err z (dq a c) (dq b e)
    have base := move_split j l1 r1 h k y
    rw [add_sub_cancel] at base
    have budget := pay_center m0 m y (meanCharge a b c e α β (avg f) (avg g) X Y) S
    have nominal := mul_le_mul_of_nonneg_left (nominal_spend y err z) m.le
    unfold startPrice tangentDebit retained incident
    unfold signalError at base nominal w'
    linarith only [ch,w',base,budget,nominal,tr]

end Cal

end

end Witsenhausen.Anchor
