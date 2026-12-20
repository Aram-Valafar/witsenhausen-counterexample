import LinkA.QuarterConnector
import LinkA.TiltPrices

open Finset MeasureTheory
namespace Witsenhausen

/-- The two independent cost bounds in the magnitude kernel merge by taking
the smaller saving. The cap is applied before subtraction in natural numbers. -/
def savingWord (ordinary nominal cappedCost : ℕ) : ℕ :=
  min (ordinary-nominal) (56221-cappedCost/160)

theorem wordCost (ordinary nominal cappedCost : ℕ) (ho : ordinary ≤ 56221)
    (hc : cappedCost ≤ 8995500) :
    56221-savingWord ordinary nominal cappedCost =
      max (min 56221 (56221-ordinary+nominal)) (cappedCost/160) := by
  unfold savingWord
  omega

/-- The ordinary table only prices the rise above a center's true energy;
the antithetic correction replaces that energy with its sampled value.
When an ordinary word has already saturated at the cap the fall-back
value suffices. -/
theorem saving_word_price {ordinary nominal cappedCost : ℕ}
    (ho : ordinary ≤ 56221) (hc : cappedCost ≤ 8995500)
    (rise energy slope : ℝ)
    (ordinaryBound : (160:ℝ)/10^7*(56221-(ordinary:ℝ)) ≤ rise)
    (roundedEnergy : (160:ℝ)/10^7*nominal ≤ energy)
    (slopeBound : (cappedCost:ℝ)/10^7 ≤ slope)
    {total : ℝ} (p : rise+energy ≤ total) (q : slope ≤ total) :
    (160:ℝ)/10^7*(56221-(savingWord ordinary nominal cappedCost:ℝ)) ≤ total := by
  have hle : savingWord ordinary nominal cappedCost ≤ 56221 := by unfold savingWord; omega
  have w := wordCost ordinary nominal cappedCost ho hc
  rw [←Nat.cast_ofNat (R := ℝ) (n := 56221),←Nat.cast_sub hle,w,Nat.cast_max]
  rw [mul_max_of_nonneg _ _ (by norm_num : (0:ℝ) ≤ 160/10^7)]
  apply max_le
  · have h1 := min_le_right 56221 (56221-ordinary+nominal)
    have h2 : ((min 56221 (56221-ordinary+nominal):ℕ):ℝ) ≤ 56221-(ordinary:ℝ)+nominal := by
      have h' : ((min 56221 (56221-ordinary+nominal):ℕ):ℝ) ≤ ((56221-ordinary+nominal:ℕ):ℝ) := by exact_mod_cast h1
      simp only [Nat.cast_add,Nat.cast_sub ho,Nat.cast_ofNat] at h'
      exact h'
    linarith
  · have h : cappedCost/160*160 ≤ cappedCost := Nat.div_mul_le_self _ _
    have h' : ((cappedCost/160:ℕ):ℝ)*160 ≤ (cappedCost:ℝ) := by exact_mod_cast h
    linarith

/-- The reverse-tilt branch of ordinary.py. A nonnegative Young multiplier
converts the square-root remainder to the numerical fee u*(exp u-1-u)/k.
All coefficients are in real units after outward integer rounding. -/
theorem ordinary_reverse_rise {a r b u k eta dual base share beta poly fee : ℝ}
    (hr : 0 ≤ r) (hb : 0 ≤ b) (hu : 0 ≤ u) (hk : 0 < k)
    (dual_nonneg : 0 ≤ dual) (beta_nonneg : 0 ≤ beta)
    (risk_budget : beta+dual*(1+k) ≤ 1-eta) (score_budget : 2*u*dual ≤ eta)
    (rise : base ≤ r-a) (power : poly ≤ (1-a/2)*u)
    (remainder : u*(Real.exp u-1-u)/k ≤ fee)
    (tested : a+(1-a/2)*u ≤ r+2*u*b+2*Real.sqrt u*Real.sqrt (r*(Real.exp u-1-u)))
    (share_eq : share = (1-eta)*r+eta*b) :
    beta*base+dual*(poly-fee)-(1-eta-beta-dual)*a ≤ share-(1-eta)*a := by
  let d := Real.exp u-1-u
  have hd : 0 ≤ d := by dsimp [d]; linarith [Real.add_one_le_exp u]
  have Young : 2*Real.sqrt u*Real.sqrt (r*d) ≤ k*r+u*d/k := by
    have eq : Real.sqrt u*Real.sqrt (r*d)=Real.sqrt r*Real.sqrt (u*d) := by
      rw [←Real.sqrt_mul hu,←Real.sqrt_mul hr]
      congr 1; ring
    rw [mul_assoc,eq,←mul_assoc]
    have h := sq_nonneg (k*Real.sqrt r-Real.sqrt (u*d))
    have sqr := Real.sq_sqrt hr
    have sqd := Real.sq_sqrt (mul_nonneg hu hd)
    have H : k*(2*Real.sqrt r*Real.sqrt (u*d)) ≤ k*(k*r+u*d/k) := by
      rw [mul_add,show k*(u*d/k)=u*d by field_simp]
      nlinarith only [h,sqr,sqd,show k^2*(Real.sqrt r)^2 = k^2*r by rw [sqr]]
    exact (mul_le_mul_iff_right₀ hk).mp H
  have tilt : a+poly-fee ≤ (1+k)*r+2*u*b := by
    change a+(1-a/2)*u ≤ r+2*u*b+2*Real.sqrt u*Real.sqrt (r*d) at tested
    change u*d/k ≤ fee at remainder
    linarith only [tested,Young,power,remainder]
  nlinarith only [share_eq,mul_le_mul_of_nonneg_left rise beta_nonneg,
    mul_le_mul_of_nonneg_left tilt dual_nonneg,mul_le_mul_of_nonneg_right risk_budget hr,
    mul_le_mul_of_nonneg_right score_budget hb]

/-- The signed movement offset t of an assigned action points toward its
source whenever it is nonzero. The shared floor can only reverse the side at
a zero integer offset, for which the directional slope contributes zero. -/
theorem assigned_sign {x c t a r : ℝ} (rise : a ≤ r)
    (chord : t^2+25*(r-a) ≤ 2*(x-c)*t) (ne : t ≠ 0) : 0 < (x-c)*t := by
  linarith [sq_pos_of_ne_zero ne]

theorem rounded_offset_sign {c : ℝ} (j : ℤ) {v : ℝ} (hv : v ∈ Set.Icc (0:ℝ) 1) :
    (⌊256*c+v⌋ < j → 256*c < j) ∧
    (j < ⌊256*c+v⌋ → (j:ℝ) ≤ 256*c) := by
  have lo := Int.floor_le (256*c+v)
  have hi := Int.lt_floor_add_one (256*c+v)
  constructor
  · intro h
    have h' : ⌊256*c+v⌋+1 ≤ j := by omega
    have real_h : (⌊256*c+v⌋:ℝ)+1 ≤ (j:ℝ) := by exact_mod_cast h'
    linarith [hv.1]
  · intro h
    have h' : j+1 ≤ ⌊256*c+v⌋ := by omega
    have real_h : (j:ℝ)+1 ≤ (⌊256*c+v⌋:ℝ) := by exact_mod_cast h'
    linarith [hv.2]

/-- A clean binary lower price for either sign of an ordinary displacement.
The facing energy belongs to c. The other face is bounded by the full risk
at the assigned signal, with coefficient one for both signs. -/
theorem ordinary_binary_floor {g : ℝ → ℝ} (hg : Measurable g) {B c t lam : ℝ}
    (bg : ∀ y, |g y| ≤ B) (hl : 0 < lam) :
    pairFloor |t| lam ≤ risk g (c+t)+lam*
      (if 0 ≤ t then faceEnergy (faceR g c) c else faceEnergy (faceL g c) c) := by
  have leftle (x : ℝ) : faceEnergy (faceL g x) x ≤ risk g x := by
    have M := (physical_face_moments hg x _ (fun z ↦ (abs_sub _ _).trans (add_le_add_right (bg _) _))).1
    linarith [show 0 ≤ faceEnergy (faceR g x) x from integral_nonneg (fun _ ↦ sq_nonneg _)]
  have rightle (x : ℝ) : faceEnergy (faceR g x) x ≤ risk g x := by
    have M := (physical_face_moments hg x _ (fun z ↦ (abs_sub _ _).trans (add_le_add_right (bg _) _))).1
    linarith [show 0 ≤ faceEnergy (faceL g x) x from integral_nonneg (fun _ ↦ sq_nonneg _)]
  have base {f : ℝ → ℝ} (hm : Measurable f) (bound : ∀ y, |f y| ≤ B)
      (x d : ℝ) (hd : 0 < d) : pairFloor d lam ≤
      faceEnergy (faceR f x) x+lam*faceEnergy (faceL f (x+d)) (x+d) := by
    apply le_trans _ (binary_pair_price hm bound x hd hl)
    exact le_add_of_nonneg_right (integral_nonneg fun z ↦ add_nonneg (sq_nonneg _)
      (mul_nonneg (mul_nonneg hl.le (Real.exp_pos _).le) (sq_nonneg _)))
  rcases lt_trichotomy t 0 with neg | eq | pos
  · rw [if_neg neg.not_ge,abs_of_neg neg]
    have h := base hg bg (c+t) (-t) (neg_pos.mpr neg)
    rw [show c+t+ -t=c by ring] at h
    exact h.trans (add_le_add_right (rightle _) _)
  · subst t
    simp [pairFloor]
    exact add_nonneg (integral_nonneg fun _ ↦ sq_nonneg _)
      (mul_nonneg hl.le (integral_nonneg fun _ ↦ sq_nonneg _))
  · rw [if_pos pos.le,abs_of_pos pos]
    have H := base (f := reflectedReceiver g) (hg.comp measurable_neg).neg
      (fun y ↦ by simpa [reflectedReceiver] using bg (-y)) (-(c+t)) t pos
    rw [show -(c+t)+t= -c by ring,(face_mirror hg _).1,(face_mirror hg _).2,neg_neg,neg_neg] at H
    exact H.trans (add_le_add_right (leftle _) _)

end Witsenhausen
