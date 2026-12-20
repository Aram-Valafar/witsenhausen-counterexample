import Discharge.Launch
import Discharge.Crest
import Discharge.Linear
import Discharge.Fix

/-! Scalar Gaussian tests for launch and tail induction. -/

namespace Witsenhausen.Anchor.Discharge.TailInductionRest

open MeasureTheory ProbabilityTheory Real Set Filter
open scoped ENNReal Topology

open Fix

set_option maxHeartbeats 1200000

/-- Integrate a minorant in coordinates t = b * (z - a). Multiplying the
score by its density first keeps the numerical problem well scaled. -/
private theorem positive {S : ℝ → ℝ → Prop} {a b r : ℝ} (hb : 0 < b) (hr : 0 < r)
        {f : ℝ → ℝ} (p : 0 < ∫ t, f t)
        (lower : ∀ z x, S z x → r * f (b*(z-a)) ≤ phi z * x) : PositiveTest S := by
    let g := fun z => r * f (b*(z-a)) / phi z
    have hg : 0 < ∫ z, g z ∂noise := by
        rw [integral_gaussianReal_eq_integral_smul one_ne_zero]
        have e : (fun z => gaussianPDFReal 0 1 z • g z) = fun z => r * f (b*(z-a)) := by
            funext z
            change phi z * (_ / phi z) = _
            exact mul_div_cancel₀ _ (phi_pos _).ne'
        rw [e, integral_const_mul, integral_sub_right_eq_self (fun z => f (b*z)),
            Measure.integral_comp_mul_left f, smul_eq_mul]
        positivity
    have ig : Integrable g noise := by
        by_contra e
        exact hg.ne' (integral_undef e)
    have h (z x : ℝ) (hx : S z x) : g z ≤ x :=
        (div_le_iff₀' (phi_pos _)).mpr (lower _ _ hx)
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part ig, sub_pos] at hg
    have pos := (ENNReal.toReal_lt_toReal ig.neg.lintegral_lt_top.ne
        ig.lintegral_lt_top.ne).mp hg
    exact lt_of_le_of_lt (lintegral_mono fun z => iSup_le fun x =>
        ENNReal.ofReal_le_ofReal (neg_le_neg (h z _ x.property)))
        (pos.trans_le (lintegral_mono fun z => le_iInf fun x =>
            ENNReal.ofReal_le_ofReal (h z _ x.property)))

private theorem scaled (a b : ℤ) : val (a*b) = a*val b := by
    unfold val
    push_cast
    ring

private def total (v : ℤ → ℤ) (i : ℤ) : ℕ → ℤ
    | 0 => 0
    | n+1 => total v i n + v (i+n)

/-- The cells are open on the left and closed on the right. -/
private theorem panels (v : ℤ → ℤ) (i : ℤ) (n : ℕ) {δ : ℝ} (hd : 0 < δ) :
        ∃ f : ℝ → ℝ, Accounts volume f (δ * val (total v i n)) ∧
        (∀ t, t ∉ Ioc (i*δ) ((i+n)*δ) → f t = 0) ∧
        ∀ t ∈ Ioc (i*δ) ((i+n)*δ), ∃ j : ℤ, t ∈ Ioc (j*δ) ((j+1)*δ) ∧
            i ≤ j ∧ j < i + n ∧ f t = val (v j) := by
    induction n with
    | zero =>
        refine ⟨0, ⟨integrable_zero _ _ _, by simp [total,val]⟩, by simp, ?_⟩
        simp
    | succ n ih =>
        obtain ⟨f, h, out, inside⟩ := ih
        let j := i + n
        let g := (Ioc ((j:ℝ)*δ) ((j+1)*δ)).indicator (fun _ => val (v j))
        have hj : (j:ℝ) = i+(n:ℝ) := by unfold j; push_cast; rfl
        have w : Accounts volume g (δ * val (v j)) := by
            constructor
            · exact (integrable_indicator_iff measurableSet_Ioc).mpr
                  (integrableOn_const measure_Ioc_lt_top.ne)
            · unfold g
              rw [integral_indicator measurableSet_Ioc,
                  setIntegral_const, smul_eq_mul, Real.volume_real_Ioc,
                  show ((j:ℝ)+1)*δ-j*δ = δ by ring, max_eq_left hd.le]
        refine ⟨fun t => f t + g t, ?_, ?_, ?_⟩
        · rw [total, val_add, mul_add]
          exact h.add w
        · intro t ht
          simp only [mem_Ioc, Nat.cast_succ] at ht
          have neg : t ∉ Ioc (i*δ) (((i:ℝ)+n)*δ) :=
              fun a => ht ⟨a.1, by linarith [a.2]⟩
          have neg' : t ∉ Ioc ((j:ℝ)*δ) ((j+1)*δ) := by
              rw [hj]
              intro a
              exact ht ⟨by nlinarith [a.1, Nat.cast_nonneg (α := ℝ) n], by linarith [a.2]⟩
          dsimp only [g]
          rw [out t neg, indicator_of_notMem neg', zero_add]
        · rintro t ⟨ht,hu⟩
          push_cast at hu
          by_cases h₁ : t ≤ j*δ
          · obtain ⟨k,hk,l,u,m⟩ := inside t ⟨ht, by rwa [← hj]⟩
            refine ⟨k,hk,l,by omega,?_⟩
            dsimp only [g]
            rw [indicator_of_notMem (s := Ioc ((j:ℝ)*δ) ((j+1)*δ)) (a := t)
                (fun a => h₁.not_gt a.1), add_zero, m]
          have tmem : t ∈ Ioc ((j:ℝ)*δ) ((j+1)*δ) :=
              ⟨lt_of_not_ge h₁, by rw [hj, add_assoc]; exact hu⟩
          refine ⟨j,tmem,by omega,by omega,?_⟩
          dsimp only [g]
          rw [out t (fun a => h₁ (by rw [hj]; exact a.2)), zero_add, indicator_of_mem tmem]

private theorem window_left {L c z h : ℝ} (w : Past.Window L c z h)
        (hz : z ≤ c) : h ≤ 1 / (1 + exp (-(L*(z-c)))) := by
    have u := (div_le_iff₀ (by linarith [w.2.1] : 0 < 1-h)).mp (w.2.2.1 hz)
    rw [le_div_iff₀ (by positivity), exp_neg]
    field_simp
    linarith

private theorem window_right {L c z h : ℝ} (w : Past.Window L c z h)
        (hz : c ≤ z) : 1 / (1 + exp (-(L*(z-c)))) ≤ h := by
    have u := (le_div_iff₀ (by linarith [w.2.1] : 0 < 1-h)).mp (w.2.2.2 hz)
    rw [div_le_iff₀ (by positivity), exp_neg]
    field_simp
    linarith


private theorem vzero : val 0 = 0 := by simp [val]

private theorem weight {l u v : ℤ} {x y : ℝ} (lx : val l ≤ x) (xu : x ≤ val u)
        (low : val v ≤ y) :
        val (mulDn v (if v < 0 then expUpN u else expDnN l)) ≤ y * exp x := by
    refine (mulDn_le _ _).trans (le_trans ?_ (mul_le_mul_of_nonneg_right low (exp_pos x).le))
    split
    next hv =>
        exact mul_le_mul_of_nonpos_left ((exp_le_exp.mpr xu).trans (le_expUpN _))
            ((val_le hv.le).trans_eq vzero)
    next hv =>
        exact mul_le_mul_of_nonneg_left ((expDnN_le _).trans (exp_le_exp.mpr lx))
            (val_nonneg (not_lt.mp hv))

namespace Decay

/-- For p = 1/c the three parameters bound 4p/3, Lp/16 and p²/512.
The left side of the crossing uses the vertex if it lies before H. -/
private structure Box where
    alpha : ℤ
    rate : ℤ
    lo : ℤ
    hi : ℤ

private def before (k a H : ℤ) : ℤ :=
    if 2*mulUp k H ≤ a ∨ k ≤ 0 then mulDn H (mulDn k H - a)
    else -(divUp (mulUp a a) (4*k))

private def cell (B : Box) (i : ℤ) : ℤ :=
    let j := i+1
    let v := if i < 0 then
            let H := divUp one (one + expDnN (-j*B.rate))
            before (one + (32*i)*B.hi) B.alpha H
        else
            let h := max 549755813888 (divDn one (one + expUpN (-i*B.rate)))
            mulDn h (mulDn (one + (32*i)*B.lo) h - B.alpha)
    let l := -j*68719476736 - (max (i*i) (j*j))*B.hi
    let u := -i*68719476736 - (min (i*i) (j*j))*B.lo
    mulDn v (if v < 0 then expUpN u else expDnN l)

private theorem before_le {k a H : ℤ} {h : ℝ} (ha : 0 ≤ val a)
        (hp : 0 ≤ h) (hu : h ≤ val H) :
        val (before k a H) ≤ h * (val k * h - val a) := by
    unfold before
    split
    next h₀ =>
        have e : val k * (h+val H) ≤ val a := by
            rcases le_total (val k) 0 with hk | hk
            · exact (mul_nonpos_of_nonpos_of_nonneg hk (by linarith)).trans ha
            rcases h₀ with h₀ | h₀
            · have s := val_le h₀
              rw [scaled] at s
              push_cast at s
              linarith only [s, le_mulUp k H, mul_le_mul_of_nonneg_left hu hk]
            have h1 := (val_le h₀).trans_eq vzero
            rw [le_antisymm h1 hk, zero_mul]
            exact ha
        refine (mulDn_le _ _).trans ?_
        rw [val_sub]
        linarith only [mul_le_mul_of_nonneg_left (mulDn_le k H) (hp.trans hu),
            mul_nonneg (sub_nonneg.mpr hu) (sub_nonneg.mpr e)]
    next h₀ =>
        have hk : 0 < k := lt_of_not_ge (fun u => h₀ (.inr u))
        have d := le_divUp (mulUp a a) (show 0 < 4*k by positivity)
        rw [scaled] at d
        push_cast at d
        rw [val_neg, neg_le]
        apply le_trans _ d
        rw [le_div_iff₀ (by have := val_pos hk; positivity)]
        nlinarith only [sq_nonneg (2*val k*h-val a), le_mulUp a a]

private theorem step : val 68719476736 = 1/16 := by norm_num [val]

private theorem expDn_nn (i : ℤ) : 0 ≤ expDnN i := by
    cases i <;> unfold expDnN <;> exact Int.natCast_nonneg _

private theorem logistic_hi (i : ℤ) :
        1 / (1 + exp (val i)) ≤ val (divUp one (one + expDnN i)) := by
    have e := expDn_nn i
    have j := one_pos
    refine le_trans ?_ (le_divUp one (show 0 < one + expDnN i by omega))
    rw [val_add, val_one]
    exact one_div_le_one_div_of_le (by have := val_nonneg e; positivity)
        (add_le_add_left (expDnN_le i) _)

private theorem logistic_lo (i : ℤ) :
        val (divDn one (one + expUpN i)) ≤ 1 / (1 + exp (val i)) := by
    have e := (exp_pos _).trans_le (le_expUpN i)
    have p := pos_of_val e
    have j := one_pos
    refine (divDn_le one (show 0 < one + expUpN i by omega)).trans ?_
    rw [val_add, val_one]
    exact one_div_le_one_div_of_le (by positivity) (add_le_add_left (le_expUpN i) _)

private structure Valid (B : Box) (p R : ℝ) : Prop where
    a : 4*p/3 ≤ val B.alpha
    r : 0 ≤ val B.rate
    r' : 16 * val B.rate ≤ R
    l : 0 ≤ val B.lo
    l' : val B.lo ≤ p^2/512
    u : p^2/512 ≤ val B.hi

private theorem cell_le {B : Box} {i : ℤ} {p R t h : ℝ} (V : Valid B p R)
        (hp : 0 ≤ p) (ha : 4*p/3 ≤ 1) (hr : 0 ≤ R)
        (ht : t ∈ Ioc ((i:ℝ)*(1/16)) (((i:ℝ)+1)*(1/16)))
        (hh : 0 ≤ h)
        (left : t ≤ 0 → h ≤ 1 / (1 + exp (-(R*t))))
        (right : 0 ≤ t → 1 / (1 + exp (-(R*t))) ≤ h) :
        val (cell B i) ≤ h*((1+t*p^2)*h-4*p/3) * exp (-t-t^2*p^2/2) := by
    obtain ⟨lo,hi⟩ := ht
    have e₁ : (↑(min (i*i) ((i+1)*(i+1))) : ℝ) ≤ (16*t)^2 := by
        push_cast
        rcases le_or_gt 0 i with h₀|h₀
        · exact (min_le_left _ _).trans (by nlinarith [show (0:ℝ) ≤ i by exact_mod_cast h₀])
        exact (min_le_right _ _).trans (by
            nlinarith [show (i:ℝ)+1 ≤ 0 by exact_mod_cast (show i+1 ≤ 0 by omega)])
    have e₂ : (16*t)^2 ≤ (↑(max (i*i) ((i+1)*(i+1))) : ℝ) := by
        push_cast
        rcases le_total t 0 with ht|ht
        · exact le_max_of_le_left (by nlinarith)
        exact le_max_of_le_right (by nlinarith)
    unfold cell
    apply weight
    · rw [val_sub, scaled, scaled, step]
      have u := mul_le_mul e₂ V.u (by positivity) ((sq_nonneg _).trans e₂)
      push_cast at u ⊢
      linarith only [u, hi]
    · rw [val_sub, scaled, scaled, step]
      have u := mul_le_mul e₁ V.l' V.l (sq_nonneg _)
      push_cast at u ⊢
      linarith only [u, lo]
    split
    next h₀ =>
        have neg : (i:ℝ)+1 ≤ 0 := by exact_mod_cast (show i+1 ≤ 0 by omega)
        have tneg : t ≤ 0 := by linarith
        have r : val (-(i+1)*B.rate) ≤ -(R*t) := by
            rw [scaled]
            push_cast
            linarith only [mul_le_mul_of_nonpos_right V.r' tneg,
                mul_le_mul_of_nonneg_right hi V.r]
        have u := (left tneg).trans ((one_div_le_one_div_of_le (by positivity)
            (add_le_add_left (exp_le_exp.mpr r) 1)).trans (logistic_hi _))
        refine (before_le (by linarith [V.a]) hh u).trans ?_
        rw [val_add, val_one, scaled]
        push_cast
        apply mul_le_mul_of_nonneg_left _ hh
        apply sub_le_sub _ V.a
        apply mul_le_mul_of_nonneg_right _ hh
        linarith only [mul_le_mul_of_nonpos_left V.u (show (i:ℝ) ≤ 0 by linarith),
            mul_le_mul_of_nonneg_right lo.le (sq_nonneg p)]
    next h₀ =>
        have nn : (0:ℝ) ≤ i := by exact_mod_cast (not_lt.mp h₀)
        have tpos : 0 ≤ t := by linarith
        have r : -(R*t) ≤ val (-i*B.rate) := by
            rw [scaled]
            push_cast
            linarith only [mul_le_mul_of_nonneg_right V.r' tpos,
                mul_le_mul_of_nonneg_right lo.le V.r]
        let d := max 549755813888 (divDn one (one + expUpN (-i*B.rate)))
        have half : 0.5 ≤ h := by
            apply le_trans _ (right tpos)
            rw [le_div_iff₀ (by positivity)]
            linarith [exp_le_one_iff.mpr (neg_nonpos.mpr (mul_nonneg hr tpos))]
        have small : 0.5 ≤ val d :=
            le_trans (by norm_num [val] : (0.5:ℝ) ≤ val 549755813888) (val_le (le_max_left _ _))
        have dp : 0 ≤ val d := by linarith
        have du : val d ≤ h := by
            unfold d
            rcases le_total 549755813888 (divDn one (one + expUpN (-i*B.rate))) with a|a
            · rw [max_eq_right a]
              exact (logistic_lo _).trans ((one_div_le_one_div_of_le (by positivity)
                  (add_le_add_left (exp_le_exp.mpr r) 1)).trans (right tpos))
            rw [max_eq_left a]
            norm_num [val]
            linarith
        refine (mulDn_le _ _).trans ?_
        rw [val_sub]
        have b : val (one + 32*i*B.lo) ≤ 1 + t*p^2 := by
            rw [val_add, val_one, scaled]
            push_cast
            linarith only [mul_le_mul_of_nonneg_left V.l' nn,
                mul_le_mul_of_nonneg_right lo.le (sq_nonneg p)]
        have m := mul_le_mul_of_nonneg_left
            (sub_le_sub ((mulDn_le _ d).trans (mul_le_mul_of_nonneg_right b dp)) V.a) dp
        refine m.trans ?_
        have q : 0 ≤ (1+t*p^2)*(h+val d)-4*p/3 := by
            nlinarith only [mul_nonneg (show 0 ≤ t*p^2 by positivity) (add_nonneg hh dp),
                half, small, ha]
        linarith only [mul_nonneg q (sub_nonneg.mpr du)]


private def verified (B : Box) := decide (35184372089 ≤ total (cell B) (-192) 272)

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

/-- Reciprocal crossing intervals and their outward rounded coefficients.
All integrals are checked with directed rounding in the kernel. -/
private def box556 : Box := ⟨815104620058, 220589520322, 614663507, 663864506⟩
private theorem cert556 : verified box556 = true := by decide +kernel
private def box535 : Box := ⟨784318294481, 209456965091, 554188220, 614663508⟩
private theorem cert535 : verified box535 = true := by decide +kernel
private def box508 : Box := ⟨744735875881, 195850508697, 484525998, 554188221⟩
private theorem cert508 : verified box508 = true := by decide +kernel
private def box475 : Box := ⟨696357364259, 179770151141, 408228051, 484525999⟩
private theorem cert475 : verified box475 = true := by decide +kernel
private def box436 : Box := ⟨639182759614, 162452843003, 333366771, 408228052⟩
private theorem cert436 : verified box436 = true := by decide +kernel
private def box394 : Box := ⟨577610108459, 145960168587, 269114060, 333366772⟩
private theorem cert394 : verified box394 = true := by decide +kernel
private def box354 : Box := ⟨518969488311, 131529078472, 218530083, 269114061⟩
private theorem cert354 : verified box354 = true := by decide +kernel
private def box319 : Box := ⟨467658945681, 120808840101, 184359323, 218530084⟩
private theorem cert319 : verified box319 = true := by decide +kernel
private def box293 : Box := ⟨429542542585, 114532461226, 147411867, 184359324⟩
private theorem cert293 : verified box293 = true := by decide +kernel
private def box262 : Box := ⟨384096061970, 114532461226, 27421218, 147411868⟩
private theorem cert262 : verified box262 = true := by decide +kernel
private def box113 : Box := ⟨165659751919, 114532461226, 0, 27421219⟩
private theorem cert113 : verified box113 = true := by decide +kernel

private theorem cover {p R : ℝ} (hp : 0 ≤ p) (hu : p ≤ 0.556)
        (hr : 6*p ≤ R) (hm : 5/3 ≤ R) :
        ∃ B, Valid B p R ∧ verified B = true := by
    by_cases h535 : 535/1000 ≤ p
    · refine ⟨box556, ?_, cert556⟩
      constructor <;> norm_num [box556, val] <;> nlinarith
    by_cases h508 : 508/1000 ≤ p
    · refine ⟨box535, ?_, cert535⟩
      constructor <;> norm_num [box535, val] <;> nlinarith
    by_cases h475 : 475/1000 ≤ p
    · refine ⟨box508, ?_, cert508⟩
      constructor <;> norm_num [box508, val] <;> nlinarith
    by_cases h436 : 436/1000 ≤ p
    · refine ⟨box475, ?_, cert475⟩
      constructor <;> norm_num [box475, val] <;> nlinarith
    by_cases h394 : 394/1000 ≤ p
    · refine ⟨box436, ?_, cert436⟩
      constructor <;> norm_num [box436, val] <;> nlinarith
    by_cases h354 : 354/1000 ≤ p
    · refine ⟨box394, ?_, cert394⟩
      constructor <;> norm_num [box394, val] <;> nlinarith
    by_cases h319 : 319/1000 ≤ p
    · refine ⟨box354, ?_, cert354⟩
      constructor <;> norm_num [box354, val] <;> nlinarith
    by_cases h293 : 293/1000 ≤ p
    · refine ⟨box319, ?_, cert319⟩
      constructor <;> norm_num [box319, val] <;> nlinarith
    by_cases h262 : 262/1000 ≤ p
    · refine ⟨box293, ?_, cert293⟩
      constructor <;> norm_num [box293, val] <;> nlinarith
    by_cases h113 : 113/1000 ≤ p
    · refine ⟨box262, ?_, cert262⟩
      constructor <;> norm_num [box262, val] <;> nlinarith
    refine ⟨box113, ?_, cert113⟩
    constructor <;> norm_num [box113, val] <;> nlinarith

private theorem left_tail {p R t h : ℝ} (hp : 0 ≤ p) (hu : p ≤ 0.556)
        (hr : 5/3 ≤ R) (ht : t ≤ -12) (hh : 0 ≤ h)
        (left : h ≤ 1 / (1 + exp (-(R*t)))) :
        -2 * exp (2/3*t) ≤ h*((1+t*p^2)*h-4*p/3) * exp (-t-t^2*p^2/2) := by
    have hi : h ≤ exp (5/3*t) := by
        rw [← neg_neg (5/3*t), exp_neg, ← one_div]
        refine left.trans (one_div_le_one_div_of_le (by positivity) ?_)
        exact le_add_of_nonneg_of_le zero_le_one
            (exp_le_exp.mpr (neg_le_neg (mul_le_mul_of_nonpos_right hr (by linarith))))
    have m : -t * h ≤ 1 := by
        have e : -t ≤ exp (-(5/3*t)) := by linarith [add_one_le_exp (-(5/3*t))]
        refine (mul_le_mul e hi hh (exp_pos _).le).trans_eq ?_
        rw [← exp_add, neg_add_cancel, exp_zero]
    have a : -2 ≤ (1+t*p^2)*h-4*p/3 := by
        nlinarith only [hh,hu,mul_le_mul_of_nonneg_left m (sq_nonneg p),
            mul_nonneg hp (sub_nonneg.mpr hu)]
    have b := mul_le_mul hi (exp_le_exp.mpr
        (show -t-t^2*p^2/2 ≤ -t by nlinarith [sq_nonneg (t*p)]))
        (exp_pos _).le (exp_pos _).le
    rw [← exp_add, show 5/3*t + -t = 2/3*t by ring] at b
    linarith only [b,mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left a hh)
        (exp_pos (-t-t^2*p^2/2)).le]

end Decay

open Decay in
theorem atom_decay : ∀ L c : ℝ, 6 ≤ L → c ∈ Icc 1.8 (0.6*L) →
        PositiveTest (Past.Decay L c) := by
    rintro L c hL ⟨hc,hu⟩
    have cp : 0 < c := by linarith
    let p := 1/c
    let R := L/c
    have hp : 0 ≤ p := by unfold p; positivity
    have pu : p ≤ 0.556 := by unfold p; rw [div_le_iff₀ cp]; linarith
    have hr : 5/3 ≤ R := by unfold R; rw [le_div_iff₀ cp]; linarith
    have m : 6*p ≤ R := by unfold p R; field_simp; linarith
    obtain ⟨B,V,w⟩ := cover hp pu m hr
    have bound := val_le (of_decide_eq_true w :
        35184372089 ≤ total (cell B) (-192) 272)
    obtain ⟨f,fi,out,inside⟩ := panels (cell B) (-192) 272 (δ := 1/16) (by norm_num)
    norm_num at out inside
    let g := (Iic (-12:ℝ)).indicator (fun t => exp (2/3*t))
    have gi : Accounts volume g (exp (-8)/(2/3)) := by
        constructor
        · exact (integrable_indicator_iff measurableSet_Iic).mpr
              (integrableOn_exp_mul_Iic (by norm_num) _)
        · unfold g
          rw [integral_indicator measurableSet_Iic, integral_exp_mul_Iic (by norm_num)]
          norm_num
    have data := fi.add (gi.scale (-2))
    have good : 0 < ∫ t, f t + -2*g t := by
        rw [data.total]
        have e : exp (-8) ≤ 0.0004 := by exp_bound
        norm_num [val] at bound ⊢
        linarith
    refine positive (a := c) cp (mul_pos (phi_pos c) cp) good ?_
    rintro z _ ⟨h,w,rfl⟩
    let t := c*(z-c)
    have eq : R*t = L*(z-c) := by unfold R t; field_simp
    have left (a : t ≤ 0) : h ≤ 1/(1+exp (-(R*t))) := by
        rw [eq]
        exact window_left w (by unfold t at a; nlinarith)
    have right (a : 0 ≤ t) : 1/(1+exp (-(R*t))) ≤ h := by
        rw [eq]
        exact window_right w (by unfold t at a; nlinarith)
    have id : phi z * (h * (z*h-4/3)) =
            phi c * c * (h*((1+t*p^2)*h-4*p/3) * exp (-t-t^2*p^2/2)) := by
        rw [phi_shift z c, show (c^2-z^2)/2 = -t-t^2*p^2/2 by
            unfold t p; field_simp; ring]
        unfold t p
        field_simp
        ring
    rw [id]
    apply mul_le_mul_of_nonneg_left _ (mul_pos (phi_pos _) cp).le
    change f t + -2*g t ≤ _
    by_cases hl : t ≤ -12
    · rw [out t (fun a => False.elim (hl.not_gt a)), zero_add]
      unfold g
      rw [indicator_of_mem (mem_Iic.mpr hl)]
      exact left_tail hp pu hr hl w.1.le (left (by linarith))
    unfold g
    rw [indicator_of_notMem (mt mem_Iic.mp hl), mul_zero, add_zero]
    by_cases h₅ : t ≤ 5
    · obtain ⟨j,hj,_,_,e⟩ := inside t (lt_of_not_ge hl) h₅
      rw [e]
      exact cell_le V hp (by linarith) (by linarith) hj w.1.le left right
    rw [out t (fun _ => lt_of_not_ge h₅)]
    have half : 0.8 ≤ h := by
        apply le_trans _ (right (by linarith))
        rw [le_div_iff₀ (by positivity)]
        have e : exp (-(R*t)) ≤ 0.25 := (exp_le_exp.mpr (by
            nlinarith : -(R*t) ≤ -2)).trans (by exp_bound)
        linarith
    exact mul_nonneg (mul_nonneg w.1.le (by
        nlinarith only [pu,half,mul_nonneg (show 0 ≤ t*p^2 by
            have : 0 ≤ t := by linarith
            positivity) w.1.le])) (exp_pos _).le


namespace Curvature

/-- Replace the linear factor h by h² in the positive part of the charge. -/
private noncomputable def P (z d : ℝ) :=
    (z^2-1-z/2)*d^2 - (z^3+2*z-1)*d + 2

private theorem base {z h d : ℝ} (hd : 6 ≤ d) (hh : h ∈ Icc 0 1) :
        h^2 * P z d ≤ Past.score z h d := by
    unfold P Past.score
    linarith only [mul_nonneg (mul_nonneg hh.1 (sub_nonneg.mpr hh.2))
        (show 0 ≤ 2+d by linarith)]

private theorem six {z d : ℝ} (hd : 6 ≤ d) (hz : 0.75 ≤ z) :
        P z 6 / 36 * d^2 ≤ P z d := by
    have b : 2/3 ≤ z^3+2*z-1 := by
        nlinarith [mul_le_mul_of_nonneg_left hz (sq_nonneg z)]
    unfold P
    linarith only [mul_nonneg (sub_nonneg.mpr hd)
        (show 0 ≤ (z^3+2*z-1)*6*d-2*(d+6) by nlinarith)]

private theorem low {z d : ℝ} (hd : 6 ≤ d) (hz : z ≤ 1.82) :
        -1.2*(1.82-z)*d^2 ≤ P z d := by
    rcases le_total 0.75 z with h|h
    · refine le_trans (mul_le_mul_of_nonneg_right ?_ (sq_nonneg _)) (six hd h)
      unfold P
      linarith only [mul_nonneg (sub_nonneg.mpr hz)
          (show 0 ≤ 0.2 + 6*(z-2)^2 + 1.08*(z-2)+0.2 by nlinarith [sq_nonneg (z-1.91)]),
          hz, sq_nonneg (z-2)]
    have u : z^3 + 2*z-1 ≤ 1 := by
        nlinarith [mul_le_mul_of_nonneg_right h (sq_nonneg z),
            mul_nonneg (sub_nonneg.mpr h) (sq_nonneg (z+0.75))]
    unfold P
    linarith only [mul_le_mul_of_nonneg_right u (show 0 ≤ d by linarith),
        mul_nonneg (show 0 ≤ z^2-1-z/2+1.2*(1.82-z)-0.2 by
            nlinarith [sq_nonneg (z-0.85)]) (sq_nonneg d), show 0 ≤ 0.2*d^2-d by nlinarith]

private theorem ramp {z d : ℝ} (hd : 6 ≤ d) (hz : 1.82 ≤ z) (hu : z ≤ 4.68) :
        0 ≤ P z d := by
    refine (mul_nonneg (div_nonneg ?_ (by norm_num : (0:ℝ) ≤ 36))
        (sq_nonneg _)).trans (six hd (by linarith))
    unfold P
    rcases le_total z 2.25 with h|h
    · linarith only [mul_nonneg (sub_nonneg.mpr hz)
          (show 0 ≤ -6*z^2+25.08*z-4.3544 by nlinarith), hz]
    linarith only [mul_nonneg (sub_nonneg.mpr hu)
        (show 0 ≤ 6*z^2-7.92*z-7.0656 by nlinarith), hu]

private theorem middle {z d : ℝ} (hd : 6 ≤ d) (hz : 1.82 ≤ z) (hu : z ≤ 0.78*d) :
        0 ≤ P z d := by
    rcases le_total z 4.68 with h|h
    · exact ramp hd hz h
    have u : z^3+2*z-1 ≤ (z^2+2)*z := by linarith
    have w : z^3+2*z-1 ≤ (z^2-1-z/2)*d := by
        rcases le_total z 5 with h₁|h₁
        · refine le_trans (show z^3+2*z-1 ≤ (z^2+1.8)*z by linarith) ?_
          refine (mul_le_mul_of_nonneg_left hu (by positivity : 0 ≤ z^2+1.8)).trans ?_
          linarith only [mul_le_mul_of_nonneg_right
              (show (z^2+1.8)*0.78 ≤ z^2-1-z/2 by nlinarith) (show 0 ≤ d by linarith)]
        refine u.trans ((mul_le_mul_of_nonneg_left hu (by positivity : 0 ≤ z^2+2)).trans ?_)
        linarith only [mul_le_mul_of_nonneg_right
            (show (z^2+2)*0.78 ≤ z^2-1-z/2 by nlinarith) (show 0 ≤ d by linarith)]
    unfold P
    linarith only [mul_le_mul_of_nonneg_right w (show 0 ≤ d by linarith)]

private theorem core {z d : ℝ} (hd : 6 ≤ d) (hz : 2.25 ≤ z) (hu : z ≤ 0.65*d) :
        0.5*d^2 ≤ P z d := by
    rcases le_total z 3.9 with h|h
    · refine le_trans (mul_le_mul_of_nonneg_right ?_ (sq_nonneg _)) (six hd (by linarith))
      unfold P
      linarith only [mul_nonneg (sub_nonneg.mpr hz)
          (show 0 ≤ -6*z^2+22.5*z+20.625 by nlinarith), hz]
    have w := mul_le_mul_of_nonneg_left hu (by positivity : 0 ≤ z^2+2)
    unfold P
    linarith only [mul_le_mul_of_nonneg_right w (show 0 ≤ d by linarith),
        mul_le_mul_of_nonneg_right (show (z^2+2)*0.65 ≤ z^2-1.5-z/2 by nlinarith)
            (sq_nonneg d), hd]

private theorem far {z d : ℝ} (hd : 6 ≤ d) (hz : 4.68 ≤ z) :
        -(0.5*z^4) ≤ P z d := by
    have h : z^3+2*z-1 ≤ 1.1*z^3 := by
        nlinarith only [mul_le_mul_of_nonneg_left (show 20 ≤ z^2 by nlinarith)
            (show 0 ≤ z by linarith)]
    unfold P
    linarith only [mul_le_mul_of_nonneg_right h (show 0 ≤ d by linarith),
        mul_le_mul_of_nonneg_right (show 0.8*z^2 ≤ z^2-1-z/2 by nlinarith)
            (sq_nonneg d), sq_nonneg (z^2-1.1*z*d), sq_nonneg (z*d)]


/-- The first moment of the exponential is bounded by a difference of two
exponentials, using t ≤ sinh t. -/
private noncomputable def wave (m t : ℝ) :=
    (Ioi (0:ℝ)).indicator (fun u => exp (-m*u)) t

private theorem wave_total {m : ℝ} (hm : 0 < m) : Accounts volume (wave m) (1/m) := by
    constructor
    · exact (integrable_indicator_iff measurableSet_Ioi).mpr
          (integrableOn_exp_mul_Ioi (neg_lt_zero.mpr hm) 0)
    · unfold wave
      rw [integral_indicator measurableSet_Ioi, integral_exp_mul_Ioi (neg_lt_zero.mpr hm)]
      simp

private noncomputable def moment (m t : ℝ) := (wave (m-1) t - wave (m+1) t)/2

private theorem moment_total {m : ℝ} (hm : 1 < m) :
        Accounts volume (moment m) (1/(m^2-1)) := by
    have w := wave_total (show 0 < m-1 by linarith)
    have u := wave_total (show 0 < m+1 by linarith)
    refine ⟨(w.int.sub u.int).div_const 2, ?_⟩
    unfold moment
    rw [integral_div, integral_sub w.int u.int, w.total, u.total,
        show m^2-1 = (m-1)*(m+1) by ring]
    have n : m-1 ≠ 0 := by linarith
    have u : m+1 ≠ 0 := by linarith
    rw [div_sub_div _ _ n u]
    ring

private theorem moment_ge {t : ℝ} (m : ℝ) (ht : 0 < t) :
        t*exp (-m*t) ≤ moment m t := by
    have b := mul_le_mul_of_nonneg_right (self_le_sinh_iff.mpr ht.le) (exp_pos (-m*t)).le
    rw [sinh_eq, div_mul_eq_mul_div, sub_mul, ← exp_add, ← exp_add] at b
    unfold moment wave
    rw [indicator_of_mem (mem_Ioi.mpr ht), indicator_of_mem (mem_Ioi.mpr ht)]
    convert b using 2
    ring_nf

private theorem decay_shift {x a : ℝ} (ha : 1 ≤ a) (hx : a ≤ x) :
        x * exp (-x) ≤ a * exp (-a) := by
    have b : x ≤ a * exp (x-a) := by
        nlinarith [mul_le_mul_of_nonneg_left (add_one_le_exp (x-a)) (by linarith : 0 ≤ a)]
    apply le_trans (mul_le_mul_of_nonneg_right b (exp_pos _).le)
    rw [mul_assoc, ← exp_add, show x-a + -x = -a by ring]

private theorem near_pay {a c z L h : ℝ} (hL : 6 ≤ L) (hc : 1.8 ≤ c)
        (hu : c ≤ 0.6*L) (ha : a = max c 2.25)
        (hz : z < 1.82) (w : Past.Window L c z h) :
        1.2 * h^2 * phi z ≤
            phi a * ((if a ≤ 2.25 then 8.4 else 0.2) / a) *
                exp (-(if a ≤ 2.25 then 10 else 8)*(1.82-z)) := by
    have bound {u : ℝ} (hzu : z ≤ u) (huc : u ≤ c) :
            h ≤ exp (L*(z-u)) := by
        have r := (div_le_iff₀ (by linarith [w.2.1] : 0 < 1-h)).mp
            (w.2.2.1 (hzu.trans huc))
        exact (r.trans (mul_le_of_le_one_right (exp_pos _).le
            (by linarith [w.1]))).trans (exp_le_exp.mpr (by nlinarith))
    rw [phi_shift z a]
    have p := phi_pos a
    by_cases e : a ≤ 2.25
    · rw [if_pos e, if_pos e]
      have b : a = 2.25 := le_antisymm e (by rw [ha]; exact le_max_right _ _)
      have u : h ≤ exp (6*(z-1.8)) := by
          rcases le_total z 1.8 with r|r
          · exact (bound r hc).trans (exp_le_exp.mpr (by nlinarith))
          exact w.2.1.le.trans (one_le_exp (by linarith))
      have t := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ w.1.le u 2)
          (exp_pos ((a^2-z^2)/2)).le
      rw [← exp_nat_mul, ← exp_add] at t
      have r : h^2*exp ((a^2-z^2)/2) ≤ exp 1.12 * exp (-10*(1.82-z)) := by
          rw [← exp_add]
          exact t.trans (exp_le_exp.mpr (by rw [b]; push_cast; nlinarith [sq_nonneg (z-1.82)]))
      have k := mul_le_mul_of_nonneg_left (r.trans (mul_le_mul_of_nonneg_right
          (by exp_bound : exp (1.12:ℝ) ≤ 3.1) (exp_pos _).le)) p.le
      rw [b] at k ⊢
      linarith only [k, mul_pos (phi_pos 2.25) (exp_pos (-10*(1.82-z)))]
    rw [if_neg e, if_neg e]
    have b : a = c := by
        rw [ha, max_eq_left]
        by_contra! bad
        rw [max_eq_right bad.le] at ha
        exact e ha.le
    have r := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ w.1.le
        (bound (u := c) (by linarith) le_rfl) 2) (exp_pos ((a^2-z^2)/2)).le
    rw [← exp_nat_mul, ← exp_add] at r
    have q : 2*(L*(z-c))+(a^2-z^2)/2 ≤ -(0.6*L) + -8*(1.82-z) := by
        rw [b]
        nlinarith only [mul_nonneg (show 0 ≤ 2*L-c-8 by linarith)
            (show 0 ≤ 1.82-z by linarith), mul_nonneg
            (show 0 ≤ 2*L-c by linarith) (show 0 ≤ c-2.25 by linarith),
            sq_nonneg (c-z), hu, hL]
    push_cast at r
    have y := r.trans (exp_le_exp.mpr q)
    rw [exp_add] at y
    have v : a*exp (-(0.6*L)) ≤ 0.12 := by
        have k := decay_shift (a := 3.6) (x := 0.6*L) (by norm_num) (by linarith)
        linarith only [k, mul_le_mul_of_nonneg_right (b.trans_le hu) (exp_pos (-(0.6*L))).le,
            show exp (-3.6) ≤ (0.03:ℝ) by exp_bound]
    have ap : 0 < a := by linarith
    apply le_of_mul_le_mul_left _ ap
    rw [show a * (phi a * (0.2 / a) * exp (-8*(1.82-z))) =
        0.2 * phi a * exp (-8*(1.82-z)) by field_simp]
    linarith only [mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left y ap.le) p.le,
        mul_le_mul_of_nonneg_left v (mul_pos p (exp_pos (-8*(1.82-z)))).le,
        mul_pos p (exp_pos (-8*(1.82-z)))]


private theorem far_pay {a z k L : ℝ} (hL : 6 ≤ L) (ha : 2.25 ≤ a) (hu : a ≤ 0.6*L)
        (hk : k = 0.78*L) (hz : k < z) :
        0.5*z^4 * phi z ≤ phi a * L^2 *
            ((if a ≤ 2.25 then 0.004 else 0.08) / a * (0.75*k)) *
                exp (-(0.75*k)*(z-k)) := by
    have kp : 4.68 ≤ k := by linarith
    have ap : 0 < a := by linarith
    have k0 : 0 < k := by linarith
    have p := phi_pos a
    have m : z^4*exp ((k^2-z^2)/2) ≤ k^4*exp (-(0.75*k)*(z-k)) := by
        have b : z ≤ k*exp ((z-k)/4) := by
            nlinarith [mul_le_mul_of_nonneg_left (add_one_le_exp ((z-k)/4)) k0.le]
        refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by linarith) b 4)
            (exp_pos _).le).trans ?_
        rw [mul_pow, mul_assoc, ← exp_nat_mul, ← exp_add]
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        rw [exp_le_exp]
        push_cast
        nlinarith
    have r : L^2 * exp (-0.1242*L^2) ≤ 0.413 := by
        have e := decay_shift (x := 0.1242*L^2) (a := 0.1242*36)
            (by norm_num) (by nlinarith)
        rw [neg_mul]
        linarith only [e, show exp (-(0.1242*36)) ≤ (0.01147:ℝ) by exp_bound]
    have rate : 0.19*(L^2 * exp ((a^2-k^2)/2)) ≤
            (if a ≤ 2.25 then 0.004 else 0.08) := by
        split
        next h =>
            have e : exp ((a^2-k^2)/2) ≤ exp (-0.1242*L^2)*0.02 := by
                refine le_trans ?_ (mul_le_mul_of_nonneg_left
                    (show exp (-3.94) ≤ 0.02 by exp_bound) (exp_pos _).le)
                rw [← exp_add, exp_le_exp, hk]
                nlinarith
            linarith only [mul_le_mul_of_nonneg_left e (sq_nonneg L), r]
        have e : exp ((a^2-k^2)/2) ≤ exp (-0.1242*L^2) := by
            rw [exp_le_exp, hk]
            nlinarith
        linarith only [mul_le_mul_of_nonneg_left e (sq_nonneg L), r]
    have charge : 0.5 * k^4 * exp ((a^2-k^2)/2) ≤ L^2 *
            ((if a ≤ 2.25 then 0.004 else 0.08) / a * (0.75*k)) := by
        apply le_of_mul_le_mul_left _ ap
        rw [show a * (L^2 * ((if a ≤ 2.25 then 0.004 else 0.08) / a * (0.75*k))) =
            (if a ≤ 2.25 then 0.004 else 0.08) * (L^2*(0.75*k)) by field_simp]
        have b := mul_le_mul_of_nonneg_right rate (show 0 ≤ L^2*(0.75*k) by positivity)
        have c := mul_le_mul_of_nonneg_right hu
            (show 0 ≤ 0.5*k^4*exp ((a^2-k^2)/2) by positivity)
        rw [hk] at b c ⊢
        linarith only [b,c,show 0 ≤ L^5 * exp ((a^2-(0.78*L)^2)/2) by
            have : 0 < L := by linarith
            positivity]
    rw [phi_shift z k, phi_shift k a]
    linarith only [mul_le_mul_of_nonneg_left m (mul_pos p (exp_pos ((a^2-k^2)/2))).le,
        mul_le_mul_of_nonneg_left charge (mul_pos p (exp_pos (-(0.75*k)*(z-k)))).le]


/-- Uniform payment on the whole interval of length 1/a. After completing
the square the reciprocal amplitude is a sum of two convex functions. -/
private theorem core_pay {L a c z h : ℝ} (ha : 2.25 ≤ a) (hc : c ≤ a) (hu : a ≤ 0.6*L)
        (hz : z ∈ Ioc a (a+1/a)) (w : Past.Window L c z h) :
        phi a * 0.1 ≤ phi z * (h^2 * 0.5) := by
    have ap : 0 < a := by linarith
    let t := a*(z-a)
    have tn : 0 ≤ t := mul_nonneg ap.le (sub_nonneg.mpr hz.1.le)
    have tu : t ≤ 1 := (le_div_iff₀' ap).mp (by linarith [hz.2] : z-a ≤ 1/a)
    have chord (v : ℝ) : exp (v*t) ≤ 1-t+t*exp v := by
        have b := convexOn_exp.2 (mem_univ 0) (mem_univ v)
            (sub_nonneg.mpr tu) tn (show 1-t+t = 1 by ring)
        simpa [smul_eq_mul, mul_comm v t] using b
    let A := (z^2-a^2)/4
    have r : A ≤ 0.55*t := by
        have m : z-a ≤ 0.2*a := by
            apply le_trans (show z-a ≤ 1/a by linarith [hz.2])
            rw [div_le_iff₀ ap]
            nlinarith
        unfold A t
        nlinarith [mul_le_mul_of_nonneg_right m (sub_nonneg.mpr hz.1.le)]
    have u : A + -(L*(z-c)) ≤ -1.1*t := by
        have l : 1.65*a ≤ L := by linarith
        unfold t at r ⊢
        nlinarith [mul_le_mul_of_nonneg_right l (sub_nonneg.mpr hz.1.le),
            mul_nonneg (show 0 ≤ L by linarith) (sub_nonneg.mpr hc)]
    have b : exp A * (1 + exp (-(L*(z-c)))) ≤ 2.2 := by
        rw [mul_add, mul_one, ← exp_add]
        linarith only [(exp_le_exp.mpr r).trans (chord _),
            (exp_le_exp.mpr u).trans (chord _), tu,
            mul_le_mul_of_nonneg_left (show exp 0.55 ≤ 1.74 by exp_bound) tn,
            mul_le_mul_of_nonneg_left (show exp (-1.1) ≤ 0.34 by exp_bound) tn]
    have m := (div_le_iff₀ (by positivity : 0 < 1+exp (-(L*(z-c))))).mp
        (window_right w (hc.trans hz.1.le))
    have s : exp A ≤ 2.2*h := by
        apply le_of_mul_le_mul_right _ (by positivity : 0 < 1+exp (-(L*(z-c))))
        linarith only [b,m]
    have p := phi_pos z
    rw [phi_shift a z, show (z^2-a^2)/2 = 2*A by unfold A; ring, two_mul, exp_add]
    linarith only [mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (exp_pos A).le s 2) p.le,
        mul_nonneg p.le (sq_nonneg h)]

private theorem band {a z L : ℝ} (hL : 6 ≤ L) (ha : 2.25 ≤ a) (hu : a ≤ 0.6*L)
        (hz : z ≤ a+1/a) : z ≤ 0.65*L := by
    have p : 0 < a := by linarith
    apply hz.trans
    rw [← le_sub_iff_add_le', div_le_iff₀ p]
    rcases le_total a 3.55 with h|h
    · nlinarith
    nlinarith [mul_nonneg (show 0 ≤ 0.65*L-a-0.3 by linarith) p.le]

end Curvature


open Curvature in
theorem atom_curvature : ∀ L c d₂ : ℝ, 6 ≤ L → c ∈ Icc 1.8 (0.6*L) → L ≤ d₂ →
        PositiveTest (Past.Charge L c d₂) := by
    rintro L c D hL ⟨hc,hu⟩ hD
    let a := max c 2.25
    let k := 0.78*L
    let M : ℝ := if a ≤ 2.25 then 10 else 8
    let N : ℝ := if a ≤ 2.25 then 8.4 else 0.2
    let F : ℝ := if a ≤ 2.25 then 0.004 else 0.08
    have ma : 2.25 ≤ a := le_max_right _ _
    have ac : c ≤ a := le_max_left _ _
    have au : a ≤ 0.6*L := max_le hu (by linarith)
    have ap : 0 < a := by linarith
    have kb : 4.68 ≤ k := by unfold k; linarith
    have kp : 0 < 0.75*k := by linarith
    have mn : 1 < M := by unfold M; split <;> norm_num
    have np : 0 ≤ N := by unfold N; split <;> norm_num
    have fp : 0 ≤ F := by unfold F; split <;> norm_num
    let g := (Ioc a (a+1/a)).indicator (fun _ => (0.1:ℝ))
    let y := fun z => Curvature.moment M (1.82-z)
    let w := fun z => wave (0.75*k) (z-k)
    have gi : Accounts volume g (1/a*0.1) := by
        constructor
        · exact (integrable_indicator_iff measurableSet_Ioc).mpr
              (integrableOn_const measure_Ioc_lt_top.ne)
        · unfold g
          rw [integral_indicator measurableSet_Ioc, setIntegral_const, smul_eq_mul,
              Real.volume_real_Ioc, add_sub_cancel_left, max_eq_left (by positivity)]
    have yi : Accounts (volume : Measure ℝ) y (1/(M^2-1)) := by
        constructor
        · exact (Curvature.moment_total mn).int.comp_sub_left 1.82
        · unfold y
          rw [integral_sub_left_eq_self, (Curvature.moment_total mn).total]
    have wi : Accounts (volume : Measure ℝ) w (1/(0.75*k)) := by
        constructor
        · exact (wave_total kp).int.comp_sub_right k
        · unfold w
          rw [integral_sub_right_eq_self, (wave_total kp).total]
    let f := fun z => g z + -(N/a)*y z + -(F/a*(0.75*k))*w z
    have pos : 0 < ∫ z, f z := by
        rw [((gi.add (yi.scale (-(N/a)))).add (wi.scale (-(F/a*(0.75*k))))).total]
        rw [show -(F/a*(0.75*k))*(1/(0.75*k)) = -(F/a) by field_simp]
        unfold N M F
        split <;> field_simp <;> norm_num
    have P := phi_pos a
    have dp : 0 < D := by linarith
    refine positive (a := 0) (b := 1) zero_lt_one (mul_pos P (pow_pos dp 2)) pos ?_
    rintro z _ ⟨h,d,hw,hd,dl,dr,rfl⟩
    rw [sub_zero,one_mul]
    have p := phi_pos z
    have d6 : 6 ≤ d := hL.trans hd
    have b := base (z := z) d6 ⟨hw.1.le,hw.2.1.le⟩
    apply le_trans _ (mul_le_mul_of_nonneg_left b p.le)
    have empty (hz : z ∉ Ioc a (a+1/a)) : g z = 0 := indicator_of_notMem hz _
    have y0 (hz : 1.82 ≤ z) : y z = 0 := by
        have u : 1.82-z ∉ Ioi (0:ℝ) := fun t => by linarith [mem_Ioi.mp t]
        simp only [y,Curvature.moment,wave,indicator_of_notMem u,sub_self,zero_div]
    have w0 (hz : z ≤ k) : w z = 0 :=
        indicator_of_notMem (fun t => by linarith [mem_Ioi.mp t]) _
    unfold f
    by_cases l : z < 1.82
    · rw [empty (fun u => by linarith [u.1]),w0 (by linarith)]
      have n := near_pay hL hc hu (show a = max c 2.25 from rfl) l hw
      change 1.2*h^2*phi z ≤ phi a*(N/a)*exp (-M*(1.82-z)) at n
      have t : 0 < 1.82-z := by linarith
      have s := mul_le_mul_of_nonneg_left (moment_ge M t)
          (show 0 ≤ phi a*(N/a)*D^2 by positivity)
      have m := mul_le_mul_of_nonneg_right n (show 0 ≤ (1.82-z)*D^2 by positivity)
      have u := pow_le_pow_left₀ (show 0 ≤ d by linarith) (dl (by linarith)) 2
      unfold y
      linarith only [s,m,mul_le_mul_of_nonneg_left u
          (show 0 ≤ phi z*h^2*1.2*(1.82-z) by positivity),
          mul_le_mul_of_nonneg_left (low d6 l.le) (mul_nonneg p.le (sq_nonneg h))]
    rw [y0 (not_lt.mp l)]
    by_cases r : k < z
    · rw [empty (fun u => by linarith [band hL ma au u.2, show k = 0.78*L from rfl])]
      unfold w wave
      rw [indicator_of_mem (mem_Ioi.mpr (sub_pos.mpr r))]
      have m := far_pay hL ma au (show k = 0.78*L from rfl) r
      change 0.5*z^4*phi z ≤ phi a*L^2*(F/a*(0.75*k))*exp (-(0.75*k)*(z-k)) at m
      have s := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (show 0 ≤ L by linarith) hD 2)
          (show 0 ≤ phi a*(F/a*(0.75*k))*exp (-(0.75*k)*(z-k)) by positivity)
      have u := pow_le_pow_left₀ hw.1.le hw.2.1.le 2
      linarith only [m,s,mul_le_mul_of_nonneg_left u
          (show 0 ≤ phi z*z^4 by positivity),mul_le_mul_of_nonneg_left
          (far d6 (kb.trans r.le)) (mul_nonneg p.le (sq_nonneg h))]
    rw [w0 (not_lt.mp r),mul_zero,mul_zero,add_zero,add_zero]
    by_cases u : z ∈ Ioc a (a+1/a)
    · unfold g
      rw [indicator_of_mem u]
      have pay := core_pay ma ac au u hw
      have d₂ := pow_le_pow_left₀ dp.le (dr (by linarith [u.1])) 2
      have g' := core d6 (ma.trans u.1.le)
          ((band hL ma au u.2).trans (by linarith))
      linarith only [mul_le_mul_of_nonneg_right pay (sq_nonneg D),
          mul_le_mul_of_nonneg_left (d₂.trans (show d^2 ≤ 2*Curvature.P z d by linarith))
            (mul_nonneg p.le (sq_nonneg h))]
    rw [empty u,mul_zero]
    have g' := middle d6 (not_lt.mp l) (show z ≤ 0.78*d by unfold k at r; linarith)
    exact mul_nonneg p.le (mul_nonneg (sq_nonneg _) g')


namespace Launch

open Excess

/-- Shifted log odds of the preceding band. The lower and upper Mills
ratio comparisons keep the dependence of the two cuts on their gap. -/
private theorem odds {Y T C : ℝ} (hY : Y ∈ Ioo 31.75 32.25)
        (hT : T ∈ Ioo 39.125 42.3125) (hc : C-Y ∈ Ioo (53/16) (73/16))
        (hg : T-C ∈ Ioo 3.87895 5.5) :
        survival T * exp (((T-C+3.3125)*(63.5+(T-C+3.3125)))/50-0.001) ≤
            Shape.mass Y T ∧
        Shape.mass Y T ≤ survival T *
            exp (((T-C+4.5625)*(64.5+(T-C+4.5625)))/50+0.3) := by
    obtain ⟨y₀,y₁⟩ := hY
    obtain ⟨t₀,t₁⟩ := hT
    obtain ⟨c₀,c₁⟩ := hc
    obtain ⟨g₀,g₁⟩ := hg
    rw [mass_eq (by linarith),survival_eq]
    let E := ((T/5)^2-(Y/5)^2)/2
    have ep := exp_pos E
    have p := phi_pos (T/5)
    have q := Q_nn (T/5)
    have r := ratio_anti (s := Y/5) (t := T/5) (by linarith) (by linarith)
    have s := xratio_mono (s := Y/5) (t := T/5) (by linarith) (by linarith)
    rw [phi_shift (Y/5) (T/5)] at r s
    constructor
    · have h : Q (T/5)*exp E ≤ Q (Y/5) := by
          apply le_of_mul_le_mul_left _ p
          unfold E
          linarith only [r]
      have m : (T-C+3.3125)*(63.5+(T-C+3.3125))/50 ≤ E := by
          unfold E
          nlinarith only [mul_le_mul (show T-C+3.3125 ≤ T-Y by linarith)
              (show 63.5+(T-C+3.3125) ≤ T+Y by linarith) (by linarith) (by linarith)]
      have e : 10 ≤ E := by nlinarith
      have f : 1 ≤ exp E * 0.0009 := by
          linarith only [(show 2000 ≤ exp 10 by exp_bound).trans (exp_le_exp.mpr e)]
      have u := (exp_le_exp.mpr (sub_le_sub m (le_refl 0.001)))
      rw [sub_eq_add_neg E, exp_add] at u
      have j := u.trans (mul_le_mul_of_nonneg_left (show exp (-0.001) ≤ 0.9991 by
          exp_bound) ep.le)
      linarith only [h, mul_le_mul_of_nonneg_left j q, mul_le_mul_of_nonneg_left f q]
    have h : Q (Y/5) ≤ Q (T/5)*exp E * 1.34 := by
        apply le_of_mul_le_mul_left _ (mul_pos (show 0 < Y/5 by linarith) p)
        have b : T/5 ≤ Y/5 * 1.34 := by linarith
        unfold E at ep ⊢
        linarith only [s,mul_le_mul_of_nonneg_right b (mul_nonneg q (mul_pos p ep).le)]
    have m : E ≤ (T-C+4.5625)*(64.5+(T-C+4.5625))/50 := by
        unfold E
        nlinarith only [mul_le_mul (show T-Y ≤ T-C+4.5625 by linarith)
            (show T+Y ≤ 64.5+(T-C+4.5625) by linarith) (by linarith) (by linarith)]
    refine (sub_le_self _ q).trans (h.trans ?_)
    rw [mul_assoc,exp_add]
    exact mul_le_mul_of_nonneg_left
        (mul_le_mul (exp_le_exp.mpr m) (by exp_bound) (by norm_num) (exp_pos _).le) q

private theorem survival_lower {T : ℝ} (hT : T ∈ Ioo 39.125 42.3125) :
        0.000000000000000005 ≤ survival T := by
    rw [survival_eq]
    refine le_trans ?_ (Q_anti (show T/5 ≤ 8.5 by linarith [hT.2]))
    refine le_trans ?_ (Q_ge_mills (by norm_num))
    rw [phi_exp,le_div_iff₀ (by positivity)]
    have e : (0.0000000000000002:ℝ) ≤ exp (-(8.5^2/2)) := by exp_bound
    linarith only [mul_le_mul phi_zero_gt.le e (by positivity) (phi_pos _).le]

private theorem old {r z : ℝ} (hr : 14 ≤ r) (hz : z ≤ 3) :
        r * phi (r-z) ≤ 0.00000000000000000000001 * exp z * phi z := by
    have u : (z^2-(r-z)^2)/2 ≤ z-59-(r-14) := by
        nlinarith [mul_nonneg (show 0 ≤ r-1 by linarith) (sub_nonneg.mpr hz)]
    rw [phi_shift (r-z) z, mul_left_comm, mul_comm _ (phi z)]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    have r0 : 0 ≤ r := by linarith
    apply le_trans (mul_le_mul_of_nonneg_left (exp_le_exp.mpr u) r0)
    rw [sub_eq_add_neg _ (r-14),exp_add,sub_eq_add_neg z,exp_add,exp_neg (r-14),
        ← mul_assoc,← div_eq_mul_inv,div_le_iff₀ (exp_pos _)]
    have l : r ≤ 14*exp (r-14) := by linarith [add_one_le_exp (r-14)]
    have e : exp (-59) ≤ (0.0000000000000000000000001:ℝ) := by exp_bound
    linarith only [mul_le_mul_of_nonneg_left e (mul_nonneg r0 (exp_pos z).le),
        mul_le_mul_of_nonneg_left l (exp_pos z).le,
        mul_pos (exp_pos z) (exp_pos (r-14))]


private structure Box where
    d : ℤ
    u : ℤ
    A : ℤ
    B : ℤ

private structure Valid (b : Box) (T C : ℝ) : Prop where
    l : 6 ≤ 32*val b.d
    u : 32*val b.u ≤ 9
    dmin : 32*val b.d ≤ T-C+2.738
    dmax : T-C+3.15 ≤ 32*val b.u
    floor : val b.A + (32*val b.u)^2/2 ≤
        (T-C+3.3125)*(63.5+(T-C+3.3125))/50 - 0.001
    ceil : (T-C+4.5625)*(64.5+(T-C+4.5625))/50 + 0.3 ≤
        val b.B + (32*val b.d)^2/2
    small : val b.B ≤ -8.4
    endpt : 0 ≤ val b.A + 32*val b.u*5

variable {Y T C z d : ℝ} {b : Box}

private theorem launch_low (V : Valid b T C) (w : LaunchPoint Y T C z d)
        (hm : survival T * exp ((T-C+3.3125)*(63.5+(T-C+3.3125))/50-0.001)
            ≤ Shape.mass Y T) :
        (32*val b.d)/(1+exp (-(val b.A + 32*val b.u*min z 5))) ≤ d := by
    let l := 32*val b.d
    let u := 32*val b.u
    let m := (T-C+3.3125)*(63.5+(T-C+3.3125))/50-0.001
    let x := val b.A + u*min z 5
    have l6 : 6 ≤ l := V.l
    have dl : l ≤ T-C+2.738 := V.dmin
    have du : T-C+3.15 ≤ u := V.dmax
    have p := phi_pos z
    by_cases ld : l ≤ d
    · exact (div_le_self (by linarith : 0 ≤ l) (le_add_of_nonneg_right
          (exp_pos (-(val b.A+u*min z 5))).le)).trans ld
    have k : 0 < survival T := Witsenhausen.Anchor.source_Ioi _
    have h := w.2 (-1) 0 (-((l-d)*(phi z * exp (x-m)))) (by
        intro v hv
        unfold shiftTerm
        have pos : 0 ≤ T+3.15-v-d := by linarith
        exact mul_nonpos_of_nonpos_of_nonneg (by norm_num) (mul_nonneg pos (phi_pos _).le))
        (by
            rintro v ⟨a,e⟩
            let r := T+3.15-v
            have r0 : l ≤ r := by unfold r; linarith
            have r1 : r ≤ u := by unfold r; linarith
            have y : x-m ≤ (z^2-(T+3.15-z-v)^2)/2 := by
                have f : val b.A + u^2/2 ≤ m := V.floor
                have g' := mul_nonneg (sub_nonneg.mpr r1)
                    (show 0 ≤ (u+r)/2-min z 5 by linarith [min_le_right z 5])
                have j := mul_nonneg (show 0 ≤ r by linarith) (sub_nonneg.mpr (min_le_left z 5))
                unfold x
                unfold r at g' j
                linarith only [f,g',j]
            unfold shiftTerm
            rw [neg_one_mul,neg_le_neg_iff,phi_shift (T+3.15-z-v) z]
            exact mul_le_mul (by linarith : l-d ≤ T+3.15-v-d)
                (mul_le_mul_of_nonneg_left (exp_le_exp.mpr y) p.le)
                (by positivity) (by linarith))
    have t := mul_le_mul_of_nonneg_right hm
        (show 0 ≤ (l-d)*(phi z * exp (x-m)) by
            exact mul_nonneg (by linarith) (by positivity))
    have eq : survival T*exp m * ((l-d)*(phi z*exp (x-m))) =
            survival T*phi z*((l-d)*exp x) := by
        conv_rhs => rw [show x = m+(x-m) by ring,exp_add]
        ring
    change survival T*exp m * _ ≤ _ at t
    rw [eq] at t
    have r : (l-d)*exp x ≤ d := by
        apply le_of_mul_le_mul_left _ (mul_pos k p)
        linarith only [h,t]
    change l/(1+exp (-x)) ≤ d
    rw [div_le_iff₀ (by positivity),exp_neg]
    field_simp
    linarith


private theorem launch_high (V : Valid b T C) (w : LaunchPoint Y T C z d)
        (hm : Shape.mass Y T ≤ survival T *
            exp ((T-C+4.5625)*(64.5+(T-C+4.5625))/50+0.3))
        (hT : T ∈ Ioo 39.125 42.3125) (hg : T-C ∈ Ioo 3.87895 5.5) (hz : z ≤ 3) :
        d ≤ 0.000002*exp z + 9*exp (val b.B + 32*val b.d*z) := by
    let l := 32*val b.d
    let m := (T-C+4.5625)*(64.5+(T-C+4.5625))/50+0.3
    let x := val b.B + l*z
    have l6 : 6 ≤ l := V.l
    have dl : l ≤ T-C+2.738 := V.dmin
    have p := phi_pos z
    have k : 0 < survival T := Witsenhausen.Anchor.source_Ioi _
    have h := w.2 1 (1e-23*exp z*phi z) (9*(phi z * exp (x-m))) (by
        intro v hv
        unfold shiftTerm
        rw [one_mul,show T+3.15-z-v = T+3.15-v-z by ring]
        refine le_trans (mul_le_mul_of_nonneg_right (sub_le_self _ w.1) (phi_pos _).le) ?_
        exact old (by linarith [hg.1]) hz) (by
            rintro v ⟨a,e⟩
            have y : (z^2-(T+3.15-z-v)^2)/2 ≤ x-m := by
                have f : m ≤ val b.B + l^2/2 := V.ceil
                have g := mul_nonneg (show 0 ≤ T+3.15-v-l by linarith)
                    (show 0 ≤ (T+3.15-v+l)/2-z by linarith)
                unfold x
                linarith only [f,g]
            unfold shiftTerm
            rw [one_mul,phi_shift (T+3.15-z-v) z]
            exact mul_le_mul (by linarith [hg.2,w.1])
                (mul_le_mul_of_nonneg_left (exp_le_exp.mpr y) p.le)
                (by positivity) (by norm_num))
    have s : source.real (Iio Y) ≤ 1 := by
        simpa using measureReal_mono (μ := source) (subset_univ (Iio Y))
    have a := mul_le_mul_of_nonneg_right s
        (show 0 ≤ 1e-23*exp z*phi z by positivity)
    have t := mul_le_mul_of_nonneg_right hm (show 0 ≤ 9*(phi z*exp (x-m)) by positivity)
    have eq : survival T*exp m * (9*(phi z*exp (x-m))) =
            survival T*phi z*(9*exp x) := by
        conv_rhs => rw [show x = m+(x-m) by ring,exp_add]
        ring
    change _ ≤ survival T*exp m * _ at t
    rw [eq] at t
    apply le_of_mul_le_mul_left _ (mul_pos k p)
    change _ ≤ survival T * phi z * (0.000002*exp z + 9*exp x)
    linarith only [a,h,t,mul_le_mul_of_nonneg_right (survival_lower hT)
        (mul_pos (exp_pos z) p).le]

/-- The table uses 1/32 cells in the noise coordinate. When the lower
endpoint clears the vertex, use it. Otherwise use the better of the
global quadratic minimum and the bound from the upper endpoint. -/
private def value (b : Box) (i : ℤ) : ℤ :=
    let r := max 0 (divDn (32*b.d) (one + expUpN (-(b.A + i*b.u))))
    let q := i*r/32 - 2*one
    if 0 ≤ q then mulDn r q
    else
        let a := -2*(109951163 + 9*expUpN (b.B + (i+1)*b.d))
        let v := -divUp (32*one) (i*one)
        if 96 ≤ i then v else if 0 < i then max v a else a

private def cell (b : Box) (i : ℤ) :=
    let v := value b i
    let l := -(i+1)*(i+1)*536870912
    let u := -i*i*536870912
    mulDn v (if v < 0 then expUpN u else expDnN l)


private theorem value_le {i : ℤ} (hi : 0 ≤ i)
        (V : Valid b T C) (hd : 0 ≤ d)
        (hz : z ∈ Ioc ((i:ℝ)*(1/32)) (((i:ℝ)+1)*(1/32)))
        (low : (32*val b.d)/(1+exp (-(val b.A + 32*val b.u*min z 5))) ≤ d)
        (high : z ≤ 3 → d ≤ 0.000002*exp z + 9*exp (val b.B + 32*val b.d*z))
        (zu : z ≤ 5) :
        val (value b i) ≤ z*d^2-2*d := by
    have ip : (0:ℝ) ≤ i := by exact_mod_cast hi
    have zp : 0 < z := by linarith [hz.1]
    have ld : 0 < val b.d := by linarith [V.l]
    have ud : 0 < val b.u := by linarith [V.l,V.dmin,V.dmax]
    let r := max 0 (divDn (32*b.d) (one + expUpN (-(b.A + i*b.u))))
    have rp : 0 ≤ val r := val_nonneg (le_max_left _ _)
    have rd : val r ≤ d := by
        let x := -(b.A + i*b.u)
        have p := pos_of_val ((exp_pos _).trans_le (le_expUpN x))
        rcases le_total 0 (divDn (32*b.d) (one + expUpN x)) with h|h
        · unfold r
          rw [max_eq_right h]
          refine (divDn_le _ (add_pos Fix.one_pos p)).trans (le_trans ?_ low)
          rw [val_add,val_one,scaled,min_eq_left zu]
          push_cast
          apply div_le_div_of_nonneg_left (by positivity) (by positivity)
          apply add_le_add le_rfl
          refine (exp_le_exp.mpr ?_).trans (le_expUpN _)
          unfold x
          rw [val_neg,val_add,scaled]
          nlinarith [hz.1]
        unfold r
        rw [max_eq_left h,vzero]
        exact hd
    dsimp only [value]
    split
    next hx =>
        let q := i*r/32-2*one
        have qp : 0 ≤ val q := val_nonneg hx
        have v : val q ≤ z*d-2 := by
            have m := val_ediv_le (i*r) (d := 32) (by norm_num)
            rw [scaled] at m
            push_cast at m
            unfold q
            rw [val_sub, scaled 2, val_one]
            push_cast
            linarith only [m,mul_le_mul hz.1.le rd rp zp.le]
        refine (mulDn_le _ _).trans ?_
        change val r * val q ≤ _
        linarith only [mul_le_mul rd v qp hd]
    have vertex (p : 0 < i) : val (-divUp (32*one) (i*one)) ≤ z*d^2-2*d := by
        have p' : (0:ℝ) < i := by exact_mod_cast p
        have m := le_divUp (32*one) (mul_pos p Fix.one_pos)
        rw [scaled,scaled,val_one,mul_one] at m
        push_cast at m
        rw [val_neg]
        apply le_trans (neg_le_neg m)
        rw [mul_one, ← neg_div,div_le_iff₀ p']
        linarith only [sq_nonneg (i*d-32),
            mul_le_mul_of_nonneg_right hz.1.le (mul_nonneg p'.le (sq_nonneg d))]
    split
    next h => exact vertex (by omega)
    next h =>
        have zz : z ≤ 3 := by
            have a : (i:ℝ) ≤ 95 := by exact_mod_cast (show i ≤ 95 by omega)
            linarith [hz.2]
        have m := high zz
        have e : exp z ≤ 50 := (exp_le_exp.mpr zz).trans (by exp_bound)
        have w : exp (val b.B + 32*val b.d*z) ≤ val (expUpN (b.B+(i+1)*b.d)) := by
            refine (exp_le_exp.mpr ?_).trans (le_expUpN _)
            rw [val_add,scaled]
            push_cast
            nlinarith [hz.2]
        have a : val (-2*(109951163 + 9*expUpN (b.B+(i+1)*b.d))) ≤ z*d^2-2*d := by
            rw [scaled,val_add,scaled 9]
            push_cast
            linarith only [m,e,w,mul_nonneg zp.le (sq_nonneg d),
                show (0.0001:ℝ) ≤ val 109951163 by norm_num [val]]
        split
        next h' =>
            rcases le_total (-divUp (32*one) (i*one))
                (-2*(109951163 + 9*expUpN (b.B+(i+1)*b.d))) with e|e
            · rw [max_eq_right e]
              exact a
            rw [max_eq_left e]
            exact vertex h'
        exact a

private theorem cell_le {i : ℤ} (hi : 0 ≤ i)
        (hz : z ∈ Ioc ((i:ℝ)*(1/32)) (((i:ℝ)+1)*(1/32)))
        (h : val (value b i) ≤ z*d^2-2*d) :
        phi 0 * val (cell b i) ≤ phi z * (z*d^2-2*d) := by
    rw [phi_exp z,mul_assoc,mul_comm (exp _)]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    have ip : (0:ℝ) ≤ i := by exact_mod_cast hi
    unfold cell
    apply weight _ _ h
    all_goals
        rw [scaled, show val 536870912 = 1/2048 by norm_num [val]]
        push_cast
        nlinarith [hz.1,hz.2]


private def verified (b : Box) := decide (21*one ≤ total (cell b) 0 160)

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

/-- Each row contains the two scaled band endpoints and the two log-odds
intercepts. The interval test below checks all four roundings. -/
private def box704 : Box := ⟨281713347395, 297211736884, -27191494591079, -20127203494016⟩
private theorem cert704 : verified box704 = true := by decide +kernel
private def box699 : Box := ⟨279028992835, 295869559604, -26959922034073, -19498934335782⟩
private theorem cert699 : verified box699 = true := by decide +kernel
private def box689 : Box := ⟨273928719171, 293185205044, -26487160219851, -18330775977281⟩
private theorem cert689 : verified box689 = true := by decide +kernel
private def box670 : Box := ⟨264533478211, 288084931380, -25589606007392, -16249985118329⟩
private theorem cert670 : verified box670 = true := by decide +kernel
private def box635 : Box := ⟨249232657219, 278689690420, -23889467362455, -13093409104690⟩
private theorem cert635 : verified box635 = true := by decide +kernel
private def box578 : Box := ⟨228563127107, 263388869428, -21066318249919, -9308398845011⟩
private theorem cert578 : verified box578 = true := by decide +kernel
private def box501 : Box := ⟨227220949827, 242719339316, -16261954410825, -10108994170759⟩
private theorem cert501 : verified box501 = true := by decide +kernel

private theorem cover (hg : T-C ∈ Ioo 3.87895 5.5) :
        ∃ b, Valid b T C ∧ verified b = true := by
    obtain ⟨g₀,g₁⟩ := hg
    by_cases h699 : 699/128 ≤ T-C
    · refine ⟨box704, ?_, cert704⟩
      constructor <;> norm_num [box704,val] <;> nlinarith [sq_nonneg (T-C)]
    by_cases h689 : 689/128 ≤ T-C
    · refine ⟨box699, ?_, cert699⟩
      constructor <;> norm_num [box699,val] <;> nlinarith [sq_nonneg (T-C)]
    by_cases h670 : 670/128 ≤ T-C
    · refine ⟨box689, ?_, cert689⟩
      constructor <;> norm_num [box689,val] <;> nlinarith [sq_nonneg (T-C)]
    by_cases h635 : 635/128 ≤ T-C
    · refine ⟨box670, ?_, cert670⟩
      constructor <;> norm_num [box670,val] <;> nlinarith [sq_nonneg (T-C)]
    by_cases h578 : 578/128 ≤ T-C
    · refine ⟨box635, ?_, cert635⟩
      constructor <;> norm_num [box635,val] <;> nlinarith [sq_nonneg (T-C)]
    by_cases h501 : 501/128 ≤ T-C
    · refine ⟨box578, ?_, cert578⟩
      constructor <;> norm_num [box578,val] <;> nlinarith [sq_nonneg (T-C)]
    refine ⟨box501, ?_, cert501⟩
    constructor <;> norm_num [box501,val] <;> nlinarith [sq_nonneg (T-C)]

private theorem initial {z d : ℝ} (hz : z ≤ 0) (p : 0 ≤ d)
        (V : Valid b T C)
        (h : d ≤ 0.000002*exp z + 9*exp (val b.B + 32*val b.d*z)) :
        -0.008 ≤ z*d^2-2*d := by
    have e : exp (val b.B + 32*val b.d*z) ≤ 0.00023*exp z := by
        refine le_trans ?_ (mul_le_mul_of_nonneg_right (by exp_bound :
            exp (-8.4) ≤ 0.00023) (exp_pos z).le)
        rw [← exp_add,exp_le_exp]
        nlinarith only [V.small,mul_le_mul_of_nonpos_right (show 1 ≤ 32*val b.d by
            linarith [V.l]) hz]
    have u : d ≤ 0.003*exp z := by linarith [exp_pos z]
    have a : d ≤ 0.003 := by linarith [exp_le_one_iff.mpr hz]
    have m : -z*d ≤ 0.003 := by
        refine (mul_le_mul (show -z ≤ exp (-z) by linarith [add_one_le_exp (-z)])
            u p (exp_pos _).le).trans_eq ?_
        rw [mul_left_comm,← exp_add,neg_add_cancel,exp_zero,mul_one]
    linarith only [mul_le_mul_of_nonneg_right m p,a]

end Launch

open Excess Launch in
theorem launch_derivative : ∀ Y T C : ℝ, Y ∈ Ioo 31.75 32.25 → T ∈ Ioo 39.125 42.3125 →
        C-Y ∈ Ioo (53/16) (73/16) → T-C ∈ Ioo 3.87895 5.5 →
        PositiveTest (fun z e => ∃ d, LaunchPoint Y T C z d ∧ e = z*d^2-2*d-0.252) := by
    intro Y T C hY hT hC hg
    obtain ⟨m,M⟩ := Launch.odds hY hT hC hg
    obtain ⟨b,V,h⟩ := Launch.cover hg
    have bnd := val_le (of_decide_eq_true h : 21*one ≤ total (Launch.cell b) 0 160)
    rw [scaled,val_one] at bnd
    push_cast at bnd
    obtain ⟨f,fi,out,inside⟩ := panels (Launch.cell b) 0 160 (δ := 1/32) (by norm_num)
    norm_num at out inside
    have p : 0 < ∫ z, phi 0 * f z - 0.26 * phi z := by
        have mass : ∫ z, phi z = 1 := integral_gaussianPDFReal_eq_one 0 one_ne_zero
        rw [integral_sub (fi.int.const_mul _) (phi_integrable.const_mul _),integral_const_mul,
            integral_const_mul,fi.total,mass]
        linarith only [mul_le_mul_of_nonneg_left bnd (phi_pos 0).le,phi_zero_gt]
    refine positive (a := 0) (b := 1) zero_lt_one zero_lt_one p ?_
    rintro z _ ⟨d,w,rfl⟩
    rw [sub_zero,one_mul,one_mul]
    have l := launch_low V w m
    have u := launch_high V w M hT hg
    have q := phi_pos z
    rcases le_or_gt z 0 with hz|hz
    · rw [out z (fun a => False.elim (hz.not_gt a))]
      linarith only [mul_le_mul_of_nonneg_left (initial hz w.1 V (u (by linarith))) q.le]
    rcases le_or_gt z 5 with zu|zu
    · obtain ⟨j,hj,h₀,_,e⟩ := inside z hz zu
      rw [e]
      have k := Launch.value_le h₀ V w.1 hj l u zu
      linarith only [Launch.cell_le h₀ hj k,q]
    rw [out z (fun _ => zu)]
    rw [min_eq_right zu.le] at l
    have s : 1 ≤ d := by
        refine le_trans ?_ l
        rw [le_div_iff₀ (by positivity)]
        linarith only [V.l,exp_le_one_iff.mpr
            (show -(val b.A + 32*val b.u*5) ≤ 0 by linarith [V.endpt])]
    have nn : 0 ≤ z*d^2-2*d := by
        nlinarith [mul_nonneg (show 0 ≤ z*d-2 by nlinarith) w.1]
    linarith only [mul_nonneg q.le nn,q]


