import Discharge.CoreStart
import AnchorTripleShift
import AnchorChargeKernel

/-! Startup price. Compare the two receivers at a common observation by
testing the balance at a displaced reference receiver. The two columns
of each rank test pay for a quadratic majorant of the displacement.
All grid checks below use directed integer rounding. -/

namespace Witsenhausen.Anchor.Discharge.CoreStartPrice

open MeasureTheory Set Real Reference Panel Fix CoreStart CoreStart.Box
open SideCheck (val_zero val_max halfUp le_halfUp)

noncomputable section

set_option maxHeartbeats 2000000
set_option maxRecDepth 4000

private def lip : ℕ → ℤ
    | 0 => 0
    | 1 => 1
    | n+2 => 3^(n+2)

private theorem mode_lip {x y : ℝ} (a : |x| ≤ 1) (b : |y| ≤ 1) (n : ℕ) :
        |mode x n - mode y n| ≤ (lip n : ℝ) * |x-y| := by
    induction n using Nat.twoStepInduction with
    | zero => simp [mode,lip]
    | one => simp [mode,lip]
    | more n i j =>
        have e : 2 + 2 * lip (n+1) + lip n ≤ lip (n+2) := by
            have h (m : ℕ) : lip m ≤ 3^m := by
                match m with
                | 0 | 1 => norm_num [lip]
                | _+2 => exact le_rfl
            have hm := h (n+1)
            rw [pow_succ] at hm
            rw [lip,pow_succ,pow_succ]
            linarith only [hm,h n,one_le_pow₀ (show (1:ℤ) ≤ 3 by decide) (n := n)]
        rw [mode,mode,show 2*x*mode x (n+1) - mode x n -
            (2*y*mode y (n+1) - mode y n) =
            (2*(x-y)*mode x (n+1) + 2*y*(mode x (n+1)-mode y (n+1))) -
                (mode x n-mode y n) by ring]
        refine (abs_sub _ _).trans ((add_le_add (abs_add_le _ _) i).trans ?_)
        simp only [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2)]
        have k : (2:ℝ) + 2 * lip (n+1) + lip n ≤ lip (n+2) := by exact_mod_cast e
        have v := mul_le_mul_of_nonneg_left (mode_bound (abs_le.mp a) (n+1))
            (show 0 ≤ 2*|x-y| by positivity)
        have w := mul_le_mul b j (abs_nonneg _) zero_le_one
        linarith only [v,w,mul_le_mul_of_nonneg_right k (abs_nonneg (x-y))]

private def speed (c : Fin 6 → ℤ) (a : ℤ) : ℤ :=
    |c 1-a| + 9*|c 2| + 27*|c 3| + 81*|c 4| + 243*|c 5|

private theorem div_abs_eq_abs_div {x y : ℝ} (h : 0 < y) : |x/y| = |x|/y := by
    rw [abs_div,abs_of_pos h]

private theorem phase_bound (c : Fin 6 → ℤ) (a : ℤ) {z : ℝ} (h : |z| ≤ 0.0004652) :
        |phasePoly c z - (a:ℝ)*z/10^15 - phasePoly c 0| ≤
            (speed c a : ℝ) * 0.0004652 / 10^15 := by
    have aux (d : ℤ) (n : ℕ) :
            |(d:ℝ)*(mode z n - mode 0 n)| ≤ |(d:ℝ)| * (lip n * (0.0004652:ℝ)) := by
        rw [abs_mul]
        apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
        have e := mode_lip (h.trans (by norm_num)) (by norm_num : |(0:ℝ)| ≤ 1) n
        rw [sub_zero] at e
        have l : (0:ℝ) ≤ lip n := by
            match n with
            | 0 | 1 | _+2 => simp [lip]
        exact e.trans (mul_le_mul_of_nonneg_left h l)
    have v (a b : ℝ) (A B : ℝ) (i : |a| ≤ A) (j : |b| ≤ B) :
            |a+b| ≤ A+B := (abs_add_le _ _).trans (add_le_add i j)
    have p := v _ _ _ _ (v _ _ _ _ (v _ _ _ _ (v _ _ _ _
        (aux (c 1-a) 1) (aux (c 2) 2)) (aux (c 3) 3)) (aux (c 4) 4)) (aux (c 5) 5)
    unfold phasePoly speed
    simp only [mode,lip] at p
    push_cast at p ⊢
    convert div_le_div_of_nonneg_right p (by norm_num : (0:ℝ) ≤ 10^15) using 1
    · rw [← div_abs_eq_abs_div (by norm_num : (0:ℝ) < 10^15)]
      congr 1
      ring
    · ring

private def lin (j : Fin 16) : ℤ := if j = 0 then 5000000000000 else 0
private def speeds (i : Index) := ∑ j, speed (curves i j) (lin j)
private def slopes (i : Index) := ∑ j, |coefficient i j| * lip j.val

private def travel (i : Index) : ℝ := if i = 0 then 2.34e-6 else 3e-6
private def turnRate (i : Index) : ℝ := if i = 0 then 1.44e-6 else 1.85e-6

private def shift : Index → ℤ :=
    ![212000,272000,370000,540000,760000,1000000]

private theorem rates (i : Index) :
        ((speeds i : ℝ) * 0.0004652 + (slopes i : ℝ)*turnRate i) / 10^15 ≤
            val (shift i) := by
    have h : ∀ k : Index,
            (speeds k * 46520 + slopes k * (if k = 0 then 144 else 185)) * one ≤
            shift k * 10^23 := by decide +kernel
    have e := h i
    have q : ((speeds i : ℝ) * 46520 + (slopes i : ℝ) *
            (if i = 0 then 144 else 185)) * 2^40 ≤ (shift i:ℝ) * 10^23 := by
        rw [← one_eq]
        split <;> rename_i g <;> simp only [g,if_true,if_false] at e ⊢ <;> exact_mod_cast e
    unfold val turnRate
    split <;> rename_i g <;> simp only [g,if_true,if_false] at q ⊢ <;> linarith only [q]

private def arg (a b x : ℝ) := 2*(x-a)/(b-a)-1

private theorem arg_in {a b x : ℝ} (o : a < b) (h : x ∈ Icc a b) : |arg a b x| ≤ 1 := by
    have p := sub_pos.mpr o
    have q := div_nonneg (sub_nonneg.mpr h.1) p.le
    have r := (div_le_one p).mpr (sub_le_sub_right h.2 a)
    rw [arg,mul_div_assoc,abs_le]
    constructor <;> linarith

private theorem edges_move (i : Index) {z : ℝ} (h : |z| ≤ 0.0004652) :
        |prev i z - lower i| ≤ travel i ∧ |cut i z - upper i| ≤ travel i ∧
        prev i z < cut i z := by
    have p (j : Index) {w : ℝ} (k : |w| ≤ 0.0004652) :
            |cut j w - base j| ≤ travel j := by
        have v := cut_motion j k
        have d : initial j - allowance j ≤ travel j := by
            fin_cases j <;> norm_num [initial,allowance,travel,Matrix.cons_val]
        linarith
    have a : |prev i z - lower i| ≤ travel i := by
        simp only [lower,prev,neg_zero,cut_zero]
        split
        · next e =>
            subst i
            rw [neg_sub_neg,abs_sub_comm]
            exact p _ (by rwa [abs_neg])
        exact (p _ h).trans (by unfold travel; split_ifs <;> norm_num)
    have b : |cut i z - upper i| ≤ travel i := p _ h
    refine ⟨a,b,?_⟩
    have d : 6.5 < upper i - lower i := nominal_width i
    have k : travel i ≤ 3e-6 := by unfold travel; split <;> norm_num
    linarith only [d,k,(abs_le.mp a).2,(abs_le.mp b).1]

private theorem curve_move (i : Index) (θ x v : ℝ) (h : |200*θ| ≤ 0.0004652)
        (a : x ∈ Icc (lower i) (upper i))
        (b : v ∈ Icc (prev i (200*θ)) (cut i (200*θ)))
        (d : |v-x| ≤ travel i) :
        |signal i (200*θ) v - θ - signal i 0 x| ≤ val (shift i) := by
    let z := 200*θ
    let u := arg (prev i z) (cut i z) v
    let w := arg (lower i) (upper i) x
    obtain ⟨l,r,o⟩ := edges_move i h
    have hu : |u| ≤ 1 := arg_in o b
    have hw : |w| ≤ 1 := arg_in (order i) a
    have diff : |u-w| ≤ turnRate i := by
        have e : (u-w)*(upper i-lower i) = 2*(v-x) -
                ((1-u)*(prev i z-lower i)+(1+u)*(cut i z-upper i)) := by
            have q : u * (cut i z-prev i z) = 2*(v-prev i z)-(cut i z-prev i z) := by
                unfold u arg
                rw [sub_mul,
                    div_mul_cancel₀ _ (sub_pos.mpr o).ne',one_mul]
            have s : w * (upper i-lower i) = 2*(x-lower i)-(upper i-lower i) := by
                unfold w arg
                rw [sub_mul,div_mul_cancel₀ _ (sub_pos.mpr (order i)).ne',one_mul]
            linear_combination q - s
        have f : 4*travel i ≤ turnRate i*(upper i-lower i) := by
            have m : 6.5 < upper i-lower i := nominal_width i
            unfold travel turnRate
            split <;> linarith
        apply le_of_mul_le_mul_right _ (sub_pos.mpr (order i))
        have q := congrArg abs e
        rw [abs_mul,abs_of_pos (sub_pos.mpr (order i))] at q
        rw [q]
        refine (abs_sub _ _).trans ((add_le_add le_rfl (abs_add_le _ _)).trans ?_)
        rw [abs_mul,abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2),
            abs_of_nonneg (sub_nonneg.mpr (abs_le.mp hu).2),
            abs_of_nonneg (show 0 ≤ 1+u by linarith [(abs_le.mp hu).1])]
        have k := mul_le_mul_of_nonneg_left l (sub_nonneg.mpr (abs_le.mp hu).2)
        have j := mul_le_mul_of_nonneg_left r (show 0 ≤ 1+u by linarith [(abs_le.mp hu).1])
        linarith only [f,d,k,j]
    let c := fun j => phasePoly (curves i j) z
    let C := fun j => phasePoly (curves i j) 0
    have t : ∑ j : Fin 16, ((lin j:ℝ)*z/10^15)*mode u j = θ := by
        rw [Finset.sum_eq_single 0]
        · norm_num [lin,mode,z]
          ring
        · intro j _ hj
          simp [lin,hj]
        simp
    change |(∑ j : Fin 16, c j * mode u j) - θ -
        (∑ j : Fin 16, C j * mode (arg (lower i) (cut i 0) x) j)| ≤ _
    rw [cut_zero,← t,← Finset.sum_sub_distrib,← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (le_trans ?_ (rates i))
    simp only [speeds,slopes,Int.cast_sum,Int.cast_mul,Int.cast_abs,
        Finset.sum_mul,← Finset.sum_add_distrib,Finset.sum_div]
    refine Finset.sum_le_sum fun j _ => ?_
    change |c j * mode u j - (lin j:ℝ)*z/10^15 * mode u j - C j * mode w j| ≤ _
    rw [show c j * mode u j - (lin j:ℝ)*z/10^15 * mode u j - C j * mode w j =
        (c j-(lin j:ℝ)*z/10^15-C j)*mode u j + C j*(mode u j-mode w j) by ring]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_mul]
    have p := mul_le_of_le_one_right (abs_nonneg (c j-(lin j:ℝ)*z/10^15-C j))
        (mode_bound (abs_le.mp hu) j)
    have q := p.trans (phase_bound (curves i j) (lin j) h)
    have m := mode_lip hu hw j
    have hn : (0:ℝ) ≤ lip j.val := by
        generalize j.val = n
        match n with
        | 0 | 1 | _+2 => simp [lip]
    have f := mul_le_mul_of_nonneg_left
        (m.trans (mul_le_mul_of_nonneg_left diff hn)) (abs_nonneg (C j))
    have e : |C j| = |(coefficient i j:ℝ)|/10^15 := by
        rw [show C j = _ from scaled i j, abs_div,abs_of_pos (by norm_num : (0:ℝ) < 10^15)]
    rw [e] at f ⊢
    exact (add_le_add q f).trans_eq (by ring)

private def refX (i : Index) (s : ℝ) :=
    signal i 0 (Shape.Q (lower i) (upper i) s)
private def rev (l : Bool) (s : ℝ) := if l then 1-s else s

private theorem phase_small {t : Edges} (h : Panel.Starting t) (l : Bool) :
        |200 * phaseAt t l| ≤ 0.0004652 := by
    rw [abs_mul,phaseAt,orient_abs,abs_of_pos (by norm_num : (0:ℝ) < 200)]
    linarith only [h.2.1]

private theorem action_bound {t : Edges} {l : Bool} {i : Index} {x u : ℝ}
        (h : Panel.Starting t) (o : Offset t l i x u) :
        |u-phaseAt t l-center i| ≤ amplitude i + val (shift i) + Reference.uniform i := by
    obtain ⟨y,hy,_,e⟩ := o
    obtain ⟨a,b,c⟩ := edges_move i (phase_small h l)
    obtain ⟨s,_,k,p,q⟩ := Triple.project (H := travel i) c (order i) hy
        (by rw [abs_sub_comm]; exact a) (by rw [abs_sub_comm]; exact b)
    have g := curve_move _ _ _ _ (phase_small h l) p hy (by rwa [abs_sub_comm])
    have r := range_signal i p
    rw [abs_le]
    constructor <;> linarith only [(abs_lt.mp e).1,(abs_lt.mp e).2,
        (abs_le.mp g).1,(abs_le.mp g).2,(abs_le.mp r).1,(abs_le.mp r).2]

private theorem ref_match {t : Edges} (h : Panel.Starting t) (l : Bool) (i : Index)
        {s : ℝ} (hs : s ∈ Ioo (0:ℝ) 1) :
        |(slotData t l i).P.signal s - mid t - orient l (refX i (rev l s))| ≤
            val (shift i) := by
    let F := Cal.finalFrame (mid t)
    let z := 200 * phaseAt t l
    let a := prev i z
    let b := cut i z
    have p : F.prev l i = a := by
        have e : 200*Cal.outward (mid t) (!l) = -z := by
            cases l <;> simp [Cal.outward,z,phaseAt,orient]
        simp only [F,Cal.Frame.prev,Cal.finalFrame,e]
        rfl
    have eq : (F.row l i).physical = signal i z := by
        unfold Cal.Curve.physical Cal.Curve.up
        simp only [Cal.Frame.row,p,Bool.false_eq_true,if_false]
        rfl
    obtain ⟨cl,cr,o⟩ := edges_move i (phase_small h l)
    have sm : rev l s ∈ Ioo (0:ℝ) 1 := by
        cases l
        · exact hs
        exact ⟨by change 0 < 1-s; linarith [hs.2],by change 1-s < 1; linarith [hs.1]⟩
    have k := curve_move i _ _ _ (phase_small h l) (Shape.Q_in (order i) (rev l s))
        (Shape.Q_in o _) (Triple.quantile (order i) o sm cl cr)
    rw [← eq] at k
    cases l
    · have e : (slotData t false i).P = F.row false i := by fin_cases i <;> rfl
      rw [e,Cal.Curve.signal]
      change |(F.row false i).physical (Shape.Q (F.prev false i) b s) - _ - _| ≤ _
      rw [p]
      exact k
    have e : (slotData t true i).P.signal s =
            (F.left i).physical (Shape.Q (-b) (-a) s) := by
        have j : (slotData t true i).P.physical = (F.left i).physical := by
            fin_cases i <;> try rfl
            exact funext fun _ => (Cal.central_physical _ _).symm
        have m : (slotData t true i).P.a = -b ∧ (slotData t true i).P.b = -a := by
            rw [← p]
            fin_cases i <;> try exact ⟨rfl,rfl⟩
            exact ⟨rfl,(neg_neg _).symm⟩
        rw [Cal.Curve.signal,j,m.1,m.2]
    have neg : Shape.Q (-b) (-a) s = -Shape.Q a b (1-s) := by
        have ab : a < b := o
        apply Shape.F_strict.injective
        rw [Shape.Q_prob (neg_lt_neg ab),Shape.clip_id (Ioo_subset_Icc_self hs),
            Shape.mass_eq (neg_le_neg ab.le),Cal.F_flip,Cal.F_flip,Cal.F_flip]
        have j := Shape.Q_prob ab (1-s)
        rw [Shape.clip_id (Ioo_subset_Icc_self (show 1-s ∈ Ioo (0:ℝ) 1 from sm)),
            Shape.mass_eq ab.le] at j
        rw [Cal.F_tail,Cal.F_tail,Cal.F_tail] at j
        linarith only [j]
    have d : F.prev true i < F.edge true i := p.symm ▸ (show a < F.edge true i from o)
    rw [e,neg,F.reflect_value _ d]
    change |-_ - mid t - -refX i (1-s)| ≤ _
    change |(F.row true i).physical (Shape.Q a b (1-s)) - -mid t - refX i (1-s)| ≤ _ at k
    rw [← abs_neg] at k
    convert k using 2
    ring

private theorem rev_avg (l : Bool) (f : ℝ → ℝ) :
        Cal.avg (fun s => f (rev l s)) = Cal.avg f := by
    cases l
    · rfl
    simp only [Cal.avg,Shape.uniform,rev,if_true,← intervalIntegral.integral_of_le zero_le_one,
        intervalIntegral.integral_comp_sub_left,sub_self,sub_zero]

private def mass0 (i : Index) := Shape.mass (lower i) (upper i)
private def scale (i : Index) := phi 0 / 5 * exp (val (band i).A)

private theorem scale_pos (i : Index) : 0 < scale i :=
    mul_pos (div_pos (phi_pos 0) (by norm_num)) (exp_pos _)

private theorem moment_id (i : Index) (f : ℝ → ℝ) (c : Continuous f) :
        mass0 i * Cal.avg (fun s => f (refX i s - val (band i).μ)) =
            scale i * CoreStart.avg i f := by
    unfold mass0 Cal.avg refX
    change Shape.mass (lower i) (upper i) * (∫ s, f (dev i (Shape.Q (lower i) (upper i) s))
        ∂Shape.uniform) = _
    rw [← Shape.Q_push (order i) (f := fun x => f (dev i x))
        (c.comp (dev_cont i)).measurable,setIntegral_source _ measurableSet_Ioo,
        CoreStart.avg,intervalIntegral.integral_of_le (order i).le,
        integral_Ioc_eq_integral_Ioo,← integral_const_mul]
    apply setIntegral_congr_fun measurableSet_Ioo
    intro x _
    simp only [source_pdf_exp,scale,massFn]
    rw [← mul_assoc, mul_assoc (phi 0/5) (exp (val (band i).A)),← exp_add]
    ring_nf

/-- All entries are multiples of 2⁻⁴⁰. The mass error is relative to
`scale`, the deviation is about the reference pivot, not the center. -/
private structure Limits where
    center : ℤ
    width : ℤ
    change : ℤ
    rms : ℤ
    dev : ℤ
    move : ℤ
    price : ℤ

private def lim : Index → Limits :=
    ![⟨0,128646702805,674985,26465,72692945591,2572858,840190⟩,
      ⟨7221811123535,129108846217,839302,38499,67990534550,2660819,956097⟩,
      ⟨14637166527260,130277360865,1316432,122929,56278593869,2979677,1629355⟩,
      ⟨22416169178729,133341767075,2184703,966602,43307101818,7366728,4366963⟩,
      ⟨30697341049516,141136597236,7489476,22721622,32593181105,483785117,53557871⟩,
      ⟨39588795600356,321524986804,634690801,2075445347,24994405074,68939379062,4107346631⟩]

private def domain (i : Index) := (pt (lim i).center).plus (symm (lim i).width)

private theorem price_le (i : Index) : val (lim i).price ≤ direct i := by
    fin_cases i <;> norm_num [val,lim,direct,Matrix.cons_val]

private theorem in_domain (i : Index) {x : ℝ}
        (h : |x-center i| ≤ amplitude i + val (shift i) + Reference.uniform i) :
        (domain i).Has x := by
    have k : ∀ j : Index,
            |coefficient j 0 * one - (lim j).center * 10^15| + size j * one ≤
            ((lim j).width - shift j) * 10^15 -
                (![3180,5726,19697,145068,2697000,160657000] : Index → ℤ) j *
                (10^6 * one) := by decide +kernel
    let w : Index → ℤ := ![3180,5726,19697,145068,2697000,160657000]
    have f : Reference.uniform i = (w i:ℝ)/10^9 := by
        fin_cases i <;> norm_num [Reference.uniform,w,Matrix.cons_val]
    have d : |(coefficient i 0:ℝ)*2^40-(lim i).center*10^15| + (size i:ℝ)*2^40 ≤
            ((lim i).width-(shift i:ℝ))*10^15 - (w i:ℝ)*(10^6*2^40) := by
        rw [← one_eq]
        exact_mod_cast k i
    rw [Panel.center,scaled,amp_scaled,f,val] at h
    simp only [domain,Has,plus,pt,CoreStart.symm,val,Int.cast_add,Int.cast_neg]
    constructor <;> linarith only [(abs_le.mp h).1,(abs_le.mp h).2,
        d,le_abs_self ((coefficient i 0:ℝ)*2^40-(lim i).center*10^15),
        neg_le_abs ((coefficient i 0:ℝ)*2^40-(lim i).center*10^15)]

private theorem mul_hi {x y : ℝ} {a b : ℤ} (p : 0 ≤ x) (q : 0 ≤ y)
        (h : x ≤ val a) (k : y ≤ val b) : x*y ≤ val (mulUp a b) :=
    (mul_le_mul h k q (p.trans h)).trans (le_mulUp _ _)

private def edgeError (a : CoreStart.Box) (u A : ℤ) :=
    let x := a.plus (symm u)
    let e := ((pt 0).minus ((x.times x).times (frac 1 50))).minus (pt A)
    mulUp e.expon.hi u

private theorem edge_error {a : CoreStart.Box} {x y : ℝ} {u : ℤ} (h : a.Has x)
        (k : |y-x| ≤ val u) (i : Index) :
        |Shape.F y - Shape.F x| ≤ scale i * val (edgeError a u (band i).A) := by
    obtain ⟨z,hz,e⟩ := Cal.density_secant x y
    have j : |z-x| ≤ val u := by
        rcases mem_uIcc.mp hz with g|g <;> rw [abs_le] <;>
            constructor <;> linarith only [g.1,g.2,(abs_le.mp k).1,(abs_le.mp k).2]
    have p : (a.plus (symm u)).Has z := by
        convert h.add (symmetric j) using 1
        ring
    have f : (frac 1 50).Has (1/50) := by simpa using rational 1 (d := 50) (by decide)
    have v := (((Box.zero.sub ((p.mul p).mul f)).sub (exactVal (band i).A)).exp).2
    have m := mul_hi (exp_pos _).le (abs_nonneg _) v k
    rw [← show Cal.dq x y = Shape.F y - Shape.F x from rfl,e,abs_mul,
        abs_of_pos (sourcePDF_pos _)]
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left m (scale_pos i).le)
    change ProbabilityTheory.gaussianPDFReal 0 25 z * _ = _
    rw [source_pdf_exp,scale,← mul_assoc, mul_assoc (phi 0/5) (exp (val (band i).A)),← exp_add]
    ring_nf

private def prevMove (i : Index) := if i = 0 then (lim 0).move else (lim (i-1)).move

private theorem mass_change {t : Edges} (h : Panel.Starting t) (l : Bool) (i : Index) :
        |(slotData t l i).m - mass0 i| ≤ scale i * val (lim i).change := by
    have m : ∀ j : Index, edgeError (dec15 (CoreStart.start j)) (prevMove j) (band j).A +
            edgeError (dec15 (edge j)) (lim j).move (band j).A ≤ (lim j).change := by
        decide +kernel
    have r (s : Bool) (j : Index) : |t s j - base j| ≤ val (lim j).move := by
        refine (h.1 s j).trans ?_
        fin_cases j <;> norm_num [initial,val,lim,Matrix.cons_val]
    have a : |low t l i - lower i| ≤ val (prevMove i) := by
        simp only [low,lower,prev,neg_zero,cut_zero,prevMove]
        split
        · rw [neg_sub_neg,abs_sub_comm]
          exact r _ _
        exact r _ _
    have b : |t l i - upper i| ≤ val (lim i).move := r l i
    have o : low t l i ≤ t l i := by linarith only [(h.1.length l i).1]
    have e : (slotData t l i).m = Shape.mass (low t l i) (t l i) := by
        cases l
        · rfl
        change Shape.mass (-(t true i)) (-low t true i) = _
        rw [Shape.mass_eq (neg_le_neg o),Shape.mass_eq o,Cal.F_flip,Cal.F_flip,
            Cal.F_tail,Cal.F_tail]
        ring
    have p := edge_error ((scaledEnds i).1.symm ▸ dec15_spec (CoreStart.start i) :
        (dec15 (CoreStart.start i)).Has (lower i)) a i
    have q := edge_error ((scaledEnds i).2.symm ▸ dec15_spec (edge i) :
        (dec15 (edge i)).Has (upper i)) b i
    have k := mul_le_mul_of_nonneg_left (val_le (m i)) (scale_pos i).le
    rw [val_add] at k
    rw [e,mass0,Shape.mass_eq o,Shape.mass_eq (order i).le,abs_le]
    constructor <;> linarith only [k,(abs_le.mp p).1,(abs_le.mp p).2,
        (abs_le.mp q).1,(abs_le.mp q).2]

private def minMass (i : Index) := one - (band i).T - (lim i).change
private def maxMass (i : Index) := one + (band i).T + (lim i).change

private theorem accuracy (i : Index) :
        0 < val (lim i).rms ∧ 0 < val (lim i).dev ∧ 0 ≤ val (shift i) ∧
        val (band i).V ≤ (1-val (band i).T)*val (lim i).dev^2 ∧
        7e-11 ≤ scale i * val (minMass i) ∧
        5.38e-19 ≤ 0.0019 * (scale i * val (minMass i)) * val (lim i).rms^2 := by
    have h : ∀ j : Index,
            0 < (lim j).rms ∧ 0 < (lim j).dev ∧ 0 ≤ shift j ∧
            (band j).V * one^2 ≤ (one-(band j).T)*(lim j).dev^2 ∧
            0 < minMass j ∧
            7 * expUpN (-(band j).A) * 50000 ≤ 10^11 * 3989 * minMass j ∧
            538 * expUpN (-(band j).A) * 50000 * 10000 * one^2 ≤
                10^21 * 19 * 3989 * minMass j * (lim j).rms^2 := by decide +kernel
    obtain ⟨a,b,c,d,p,q,r⟩ := h i
    refine ⟨val_pos a,val_pos b,val_nonneg c,?_,?_⟩
    · have e : (band i).V * ((2:ℝ)^40)^2 ≤
              (2^40-(band i).T)*(lim i).dev^2 := by
          rw [← one_eq]
          exact_mod_cast d
      unfold val
      linarith only [e]
    have g : 0.3989 ≤ phi 0 := by linarith only [phi_zero_gt]
    have k := mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right g
        (by norm_num : (0:ℝ) ≤ 5)) (val_pos p).le
    have t := le_expUpN (-(band i).A)
    rw [val_neg] at t
    have e : scale i * val (minMass i) * exp (-val (band i).A) =
            phi 0 / 5 * val (minMass i) := by
        unfold scale
        rw [mul_right_comm, mul_assoc (phi 0/5),← exp_add,add_neg_cancel,exp_zero,mul_one]
    have u : 7 * (expUpN (-(band i).A):ℝ) * 50000 ≤
            10^11 * 3989 * (minMass i:ℝ) := by exact_mod_cast q
    have v : 538 * (expUpN (-(band i).A):ℝ) * 50000 * 10000 * (2^40)^2 ≤
            10^21 * 19 * 3989 * (minMass i:ℝ) * (lim i).rms^2 := by
        rw [← one_eq]
        exact_mod_cast r
    constructor
    · apply le_of_mul_le_mul_right _ (exp_pos (-val (band i).A))
      rw [e]
      unfold val at k t ⊢
      linarith only [t,k,u]
    apply le_of_mul_le_mul_right _ (exp_pos (-val (band i).A))
    rw [mul_right_comm (0.0019 * _),mul_assoc 0.0019,e]
    have j := mul_le_mul_of_nonneg_right k (sq_nonneg (val (lim i).rms))
    unfold val at t j ⊢
    linarith only [j,t,v]

private theorem mass_limits {t : Edges} (h : Panel.Starting t) (l : Bool) (i : Index) :
        scale i * val (minMass i) ≤ (slotData t l i).m ∧
        (slotData t l i).m ≤ scale i * val (maxMass i) ∧
        scale i * (1-val (band i).T) ≤ mass0 i := by
    have e := moment_id i (fun _ => 1) continuous_const
    rw [Cal.avg_const,mul_one] at e
    have p := (moments i (source_checked i)).1
    simp only [Has,CoreStart.symm,val_neg] at p
    have a := mul_le_mul_of_nonneg_left p.1 (scale_pos i).le
    have b := mul_le_mul_of_nonneg_left p.2 (scale_pos i).le
    obtain ⟨c,d⟩ := abs_le.mp (mass_change h l i)
    simp only [minMass,maxMass,val_add,val_sub,val_one]
    constructor
    · linarith only [c,a,e]
    constructor <;> linarith only [a,b,d,e]

private theorem young {x y a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
        |x| *|y| ≤ a*b + b/(2*a)*(x^2-a^2) + a/(2*b)*(y^2-b^2) := by
    field_simp
    nlinarith only [sq_nonneg (b*|x|-a*|y|),sq_abs x,sq_abs y,
        congrArg (fun u => b^2*u) (sq_abs x),congrArg (fun u => a^2*u) (sq_abs y)]

private theorem linear_abs {a : ℝ} (ha : 0 < a) (x : ℝ) :
        |x| ≤ a + 1/(2*a)*(x^2-a^2) := by
    simpa only [abs_one,mul_one,one_pow,sub_self,mul_zero,add_zero] using
        young (x := x) (y := 1) ha zero_lt_one

/-- Young's inequalities with the two energy budgets as tangent points. -/
private theorem dual_cost {r s p A B C : ℝ} (hr : 0 < r) (hs : 0 < s) (hp : 0 ≤ p)
        (ha : 0 ≤ A) (hb : 0 ≤ B) (hc : 0 ≤ C) :
        let R := r+p
        ∃ β γ : ℝ, 0 ≤ β ∧ 0 ≤ γ ∧ ∀ x δ d : ℝ, |d| ≤ |δ| + p →
            A*|d| + B*(2*|x| *|d| + d^2) + C*|x| ≤
            A*R + B*(2*s*R+R^2) + C*s + γ*(x^2-s^2) + β*(δ^2-r^2) := by
    let R := r+p
    have j : 0 < R := by unfold R; positivity
    let k := 1+2*p*(1/(2*r))
    refine ⟨A*(1/(2*r))+B*(2*(s/(2*R))*k+k),
        B*(2*(R/(2*s)))+C*(1/(2*s)),by unfold k; positivity,by positivity,?_⟩
    intro x δ d h
    have q : d^2-R^2 ≤ k*(δ^2-r^2) := by
        have m := pow_le_pow_left₀ (abs_nonneg d) h 2
        rw [sq_abs] at m
        unfold R k
        linarith only [m,sq_abs δ,mul_le_mul_of_nonneg_left (linear_abs hr δ) hp]
    have u : |d| ≤ R+1/(2*r)*(δ^2-r^2) := by
        unfold R
        linarith only [h,linear_abs hr δ]
    have v := young (x := x) (y := d) hs j
    have w := mul_le_mul_of_nonneg_left q (show 0 ≤ s/(2*R) by positivity)
    have e : 2*|x| *|d|+d^2 ≤ 2*s*R+R^2 + 2*(R/(2*s))*(x^2-s^2) +
            (2*(s/(2*R))*k+k)*(δ^2-r^2) := by linarith only [q,v,w]
    exact (add_le_add (add_le_add (mul_le_mul_of_nonneg_left u ha)
        (mul_le_mul_of_nonneg_left e hb))
        (mul_le_mul_of_nonneg_left (linear_abs hs x) hc)).trans_eq (by unfold R; ring)

private theorem peak {x H : ℝ} (h : H = 1 ∨ 1 ≤ H ∧ H ≤ |x|) :
        |x| *phi x ≤ H*phi H := by
    have p : 0 < H := by rcases h with e|e <;> linarith
    have d : |x| ≤ H * ((x^2-H^2)/2+1) := by
        have v : 0 ≤ (H^2-1)*(|x|-H) := by
            rcases h with e|e
            · rw [e]; norm_num
            exact mul_nonneg (by nlinarith [e.1]) (sub_nonneg.mpr e.2)
        nlinarith only [v,mul_nonneg p.le (sq_nonneg (|x|-H)),
            congrArg (H*·) (sq_abs x)]
    have b := d.trans (mul_le_mul_of_nonneg_left (add_one_le_exp _) p.le)
    apply (mul_le_mul_of_nonneg_right b (phi_pos x).le).trans_eq
    rw [phi_exp x,phi_exp H,mul_assoc,mul_left_comm (exp _) (phi 0),← exp_add]
    ring_nf

private theorem phi_step {a b H y : ℝ} (h : ∀ x ∈ uIcc a b,
        H = 1 ∨ 1 ≤ H ∧ H ≤ |y-x|) :
        |phi (y-b)-phi (y-a)| ≤ H*phi H*|b-a| := by
    by_cases e : b = a
    · simp [e]
    have d (x : ℝ) : HasDerivAt (fun z => phi (y-z)) ((y-x)*phi (y-x)) x := by
        exact ((phi_deriv _).comp x ((hasDerivAt_id' x).const_sub y)).congr_deriv (by ring)
    obtain ⟨x,hx,g⟩ := Cal.between d e
    rw [slope_def_field,eq_div_iff (sub_ne_zero.mpr e)] at g
    rw [← g,abs_mul,abs_mul,abs_of_pos (phi_pos _)]
    exact mul_le_mul_of_nonneg_right (peak (h x hx)) (abs_nonneg _)

private theorem term_step {y g μ u v A B C M : ℝ}
        (j : |μ-g| ≤ M) (a : phi (y-μ) ≤ A) (b : 0 ≤ B) (c : phi (y-u) ≤ C)
        (f : |phi (y-v)-phi (y-u)| ≤ B*|v-u|)
        (q : |phi (y-v)-phi (y-μ)| ≤ B*|v-μ|) :
        |term y g v-term y g u| ≤
            (A+B*M)*|v-u| + B*(2*|u-μ| *|v-u|+(v-u)^2) ∧
        |term y g u| ≤ C*(M+|u-μ|) := by
    have e : |u-g| ≤ M+|u-μ| := by linarith only [j,abs_sub_le u μ g]
    have w := (phi_pos _).le.trans c
    have m : phi (y-v) ≤ A+B*(|v-u|+|u-μ|) := by
        linarith only [a,q,le_abs_self (phi (y-v)-phi (y-μ)),
            mul_le_mul_of_nonneg_left (abs_sub_le v u μ) b]
    constructor
    · rw [show term y g v-term y g u = phi (y-v)*(v-u) +
            (phi (y-v)-phi (y-u))*(u-g) by unfold term; ring]
      apply (abs_add_le _ _).trans
      rw [abs_mul,abs_mul,abs_of_pos (phi_pos _)]
      have k := add_le_add (mul_le_mul_of_nonneg_right m (abs_nonneg (v-u)))
          (mul_le_mul f e (abs_nonneg _) (mul_nonneg b (abs_nonneg _)))
      exact k.trans_eq (by rw [← sq_abs (v-u)]; ring)
    rw [term,abs_mul,abs_of_pos (phi_pos _),mul_comm]
    exact mul_le_mul c e (abs_nonneg _) w

private def side (l n : Bool) := if n then !l else l

private def sampleX (l n : Bool) (i : Index) (s : ℝ) :=
    sign n * refX i (rev (side l n) s)

private def sampleV (t : Edges) (l n : Bool) (i : Index) (s δ : ℝ) :=
    orient l (δ + (slotData t (side l n) i).P.signal s - mid t)

private theorem orient_sign (l : Bool) (x : ℝ) : orient l x = sign l * x := by
    cases l <;> simp [orient,sign]

private theorem sample_mem (l n : Bool) (i : Index) (s : ℝ) :
        |sampleX l n i s - sign n * center i| ≤ amplitude i := by
    rw [sampleX,← mul_sub,sign_abs]
    exact range_signal i (Shape.Q_in (order i) _)

private theorem sample_step {t : Edges} (ht : Panel.Starting t) (l n : Bool)
        (i : Index) {s : ℝ} (hs : s ∈ Ioo (0:ℝ) 1) (δ : ℝ) :
        |sampleV t l n i s δ - sampleX l n i s| ≤ |δ| + val (shift i) := by
    have e (x : ℝ) : sign n*x = orient l (orient (side l n) x) := by
        cases l <;> cases n <;> simp [side,orient,sign]
    rw [sampleV,sampleX,e,orient_sub,orient_abs,add_sub_assoc,add_sub_assoc]
    exact (abs_add_le _ _).trans (add_le_add le_rfl (ref_match ht _ _ hs))

private def region (n : Bool) (i : Index) :=
    if n then (pt 0).minus (domain i) else domain i

private theorem region_mem (n : Bool) (i : Index) {x : ℝ}
        (h : |x-sign n*center i| ≤ amplitude i + val (shift i) + Reference.uniform i) :
        (region n i).Has x := by
    cases n
    · simp only [sign,Bool.false_eq_true,if_false,one_mul] at h
      exact in_domain i h
    have e : |-x-center i| = |x-sign true*center i| := by
        rw [← abs_neg (x-sign true*center i)]
        congr 1
        simp [sign,sub_eq_add_neg,add_comm]
    have k := Box.zero.sub (in_domain i (e.trans_le h))
    rw [zero_sub,neg_neg] at k
    exact k

private theorem samples {t : Edges} (ht : Panel.Starting t) (l n : Bool)
        (i : Index) {s : ℝ} (hs : s ∈ Ioo (0:ℝ) 1)
        {δ : ℝ} (hd : |δ| < Reference.uniform i) :
        (region n i).Has (sampleX l n i s) ∧
        (region n i).Has (sampleV t l n i s δ) ∧
        (region n i).Has (sign n * val (band i).μ) := by
    have a := (accuracy i).2.2.1
    have b := (abs_nonneg _).trans hd.le
    refine ⟨region_mem _ _ ((sample_mem _ _ _ _).trans (by linarith)),region_mem _ _ ?_,?_⟩
    · exact (abs_sub_le _ (sampleX l n i s) _).trans (by
          linarith only [sample_step ht l n i hs δ,sample_mem l n i s,hd])
    have m : (domain i).Has (val (band i).μ) := by
        have v : ∀ j : Index, (domain j).lo ≤ (band j).μ ∧ (band j).μ ≤ (domain j).hi :=
            by decide +kernel
        exact ⟨val_le (v i).1,val_le (v i).2⟩
    cases n
    · simpa only [region,sign,Bool.false_eq_true,if_false,one_mul] using m
    simpa only [region,sign,if_true,neg_one_mul,zero_sub] using Box.zero.sub m

private theorem sample_small (l n : Bool) (i : Index) : Cal.Small (sampleX l n i) := by
    have c : Continuous (sampleX l n i) := by
        have q := Cal.Q_cont (order i)
        unfold sampleX refX rev
        split <;> fun_prop
    refine ⟨c.measurable,amplitude i+|sign n*center i|,.of_forall fun s => ?_⟩
    linarith only [sample_mem l n i s,abs_sub_abs_le_abs_sub
        (sampleX l n i s) (sign n*center i)]

private theorem sample_sq {t : Edges} (ht : Panel.Starting t) (l n : Bool) (i : Index) :
        Cal.avg (fun s => (sampleX l n i s-sign n*val (band i).μ)^2) ≤
            val (lim i).dev^2 := by
    have e : (fun s => (sampleX l n i s-sign n*val (band i).μ)^2) =
            fun s => (refX i (rev (side l n) s)-val (band i).μ)^2 := by
        funext s
        rw [sampleX,← mul_sub,mul_pow,show sign n ^ 2 = 1 by cases n <;> norm_num [sign],
            one_mul]
    rw [e,rev_avg _ (fun z => (refX i z-val (band i).μ)^2)]
    apply le_of_mul_le_mul_left _ (show 0 < mass0 i from Witsenhausen.Anchor.source_Ioo (order i))
    have v := moment_id i (fun x => x*x) (by fun_prop)
    simp only [sq] at *
    rw [v]
    have k := (moments i (source_checked i)).2.2.2.trans (accuracy i).2.2.2.1
    apply (mul_le_mul_of_nonneg_left k (scale_pos i).le).trans
    rw [← mul_assoc,sq]
    exact mul_le_mul_of_nonneg_right (mass_limits ht l i).2.2 (mul_self_nonneg _)

private theorem sample_avg (l n : Bool) (i : Index) (y g : ℝ) :
        mass0 i * Cal.avg (fun s => term y g (sampleX l n i s)) = signedTerm i n y g := by
    have c := signal_cont i
    unfold sampleX
    rw [rev_avg _ (fun s => term y g (sign n * refX i s))]
    change Shape.mass (lower i) (upper i) * (∫ s,
        term y g (sign n * signal i 0 (Shape.Q (lower i) (upper i) s)) ∂Shape.uniform) = _
    rw [← Shape.Q_push (order i) (f := fun x => term y g (sign n * signal i 0 x))
        ((Panel.term_cont _ _).comp (continuous_const.mul c)).measurable]
    simp only [signedTerm,fixedTerm,if_true,Bool.false_eq_true,if_false,one_mul]
    rw [← integral_const_mul,← integral_const_mul,← integral_sub
        (((numerator_integrable c.measurable _).restrict).const_mul _)
        (((kernel_integrable c.measurable _).restrict).const_mul _)]
    apply setIntegral_congr_fun measurableSet_Ioo
    intro x _
    have q : phi (sign n*y-signal i 0 x) = phi (y-sign n*signal i 0 x) := by
        cases n
        · simp [sign]
        simpa [sign,sub_eq_add_neg,add_comm] using phi_even (y+signal i 0 x)
    dsimp only
    rw [q,term]
    ring

private def measured (v : Reading) (l n : Bool) (i : Index) :=
    sign l * v.band (side l n) i

private def observed (t : Edges) (l : Bool) (v : Reading) := orient l (v.g - mid t)

private theorem rank_bound {t : Edges} {l n : Bool} {i : Index} {v : Reading}
        {y a β c : ℝ} {f : ℝ → ℝ} (ht : Panel.Starting t)
        (h : Panel.Start t (obs t l y) v) (hb : 0 ≤ β) (hf : Cal.Small f)
        (k : ∀ s ∈ Ioo (0:ℝ) 1, ∀ δ : ℝ, |δ| < Reference.uniform i →
            a*(slotData t (side l n) i).m*term y (observed t l v) (sampleV t l n i s δ)
                ≤ f s + c + β*(δ^2-val (lim i).rms^2)) :
        a*measured v l n i ≤ Cal.avg f + c := by
    let I := slotData t (side l n) i
    obtain ⟨e,he,u⟩ := h.pieces (side l n) i
    obtain ⟨_,_,_,_,p,q⟩ := accuracy i
    have m : scale i * val (minMass i) ≤ I.m := (mass_limits ht (side l n) i).1
    have j : e ≤ val (lim i).rms^2 := by
        apply le_of_mul_le_mul_left _ (show 0 < 0.0019*I.m by linarith only [m,p])
        exact he.le.trans (q.trans (mul_le_mul_of_nonneg_right
            (mul_le_mul_of_nonneg_left m (by norm_num)) (sq_nonneg _)))
    let d := c - β*val (lim i).rms^2
    have w := (u (a*sign l) (-β)).bound (hf.add (Cal.small_const d)).int
    change _ → _ ≤ Cal.avg (fun s => f s+d) at w
    rw [Cal.avg_add hf (Cal.small_const d),Cal.avg_const] at w
    unfold measured
    suffices a*sign l*v.band (side l n) i + -β*e ≤ Cal.avg f+d by
        unfold d at this
        linarith only [this,mul_le_mul_of_nonneg_left j hb]
    apply w
    filter_upwards [Shape.uniform_ae] with s hs
    rintro _ ⟨δ,hd,rfl⟩
    have b (x : ℝ) : term y (observed t l v) (orient l (x-mid t)) =
            sign l * term (obs t l y) v.g x := by
        unfold term observed obs
        cases l
        · simp only [orient,sign,Bool.false_eq_true,if_false,one_mul]
          ring_nf
        simp only [orient,sign,if_true,neg_one_mul]
        rw [show -y+mid t-x = -(y- -(x-mid t)) by ring,phi_even]
        ring
    have r := k s hs δ hd
    rw [sampleV,b] at r
    unfold d
    linarith only [r]

private theorem toward {a G g : ℝ} (d : a*g ≤ a*G)
        (x y : ℝ) : a*term y G x ≤ a*term y g x := by
    rw [term,term,← mul_assoc,← mul_assoc]
    apply mul_le_mul_of_nonneg_right _ (phi_pos _).le
    linarith only [d]

private theorem paid_point {m m₀ u v g G y a μ M A B C U V : ℝ}
        (ha : |a| = 1) (d : a*g ≤ a*G) (hm : 0 ≤ m) (hu : m ≤ U)
        (hv : |m-m₀| ≤ V)
        (k : |term y g v-term y g u| ≤
            (A+B*M)*|v-u| + B*(2*|u-μ| *|v-u|+(v-u)^2) ∧
            |term y g u| ≤ C*(M+|u-μ|)) :
        a*m*term y G v ≤ a*m₀*term y g u + V*C*M +
            ((U*(A+B*M))*|v-u| + (U*B)*(2*|u-μ| *|v-u|+(v-u)^2) + (V*C)*|u-μ|) := by
    have w := mul_le_mul_of_nonneg_left (toward d v y) hm
    have p := mul_le_mul hu k.1 (abs_nonneg _) (hm.trans hu)
    have q := mul_le_mul hv k.2 (abs_nonneg _) ((abs_nonneg _).trans hv)
    have e (x : ℝ) : a*x ≤ |x| := (le_abs_self _).trans_eq (by rw [abs_mul,ha,one_mul])
    have j := e (m*(term y g v-term y g u))
    have f := e ((m-m₀)*term y g u)
    rw [abs_mul,abs_of_nonneg hm] at j
    rw [abs_mul] at f
    linarith only [w,p,q,j,f]

private def expense (i : Index) (M A B C : ℝ) :=
    let R := val (lim i).rms + val (shift i)
    let s := val (lim i).dev
    val (maxMass i)*R*(A+B*(M+2*s+R)) + val (lim i).change*C*(M+s)

private theorem band_paid {t : Edges} {l n : Bool} {i : Index} {v : Reading}
        {y a g M H z : ℝ} (ht : Panel.Starting t) (h : Panel.Start t (obs t l y) v)
        (ha : |a| = 1) (d : a*g ≤ a*observed t l v)
        (j : |sign n * val (band i).μ-g| ≤ M)
        (p : 0 ≤ z) (e : ∀ x, (region n i).Has x → z ≤ |y-x|)
        (hh : H = max 1 z) :
        a*measured v l n i ≤ a*signedTerm i n y g +
            scale i * expense i M (phi (y-sign n*val (band i).μ)) (H*phi H) (phi z) := by
    let μ := sign n * val (band i).μ
    let X := sampleX l n i
    let m := (slotData t (side l n) i).m
    let U := scale i * val (maxMass i)
    let V := scale i * val (lim i).change
    let A := phi (y-μ)
    let B := H*phi H
    let C := phi z
    let r := val (lim i).rms
    let s := val (lim i).dev
    let R := r+val (shift i)
    have f := mass_limits ht (side l n) i
    have w := mass_change ht (side l n) i
    obtain ⟨hr,hs,hp,_,b,_⟩ := accuracy i
    have hm : 0 ≤ m := le_trans (by norm_num : (0:ℝ) ≤ 7e-11) (b.trans f.1)
    have hu : 0 ≤ U := hm.trans f.2.1
    have hv : 0 ≤ V := (abs_nonneg _).trans w
    have hH : 0 ≤ H := hh.symm ▸ le_max_of_le_right p
    have hb : 0 ≤ B := mul_nonneg hH (phi_pos H).le
    have hm' := (abs_nonneg _).trans j
    have hA : 0 ≤ U*(A+B*M) := mul_nonneg hu
        (add_nonneg (phi_pos _).le (mul_nonneg hb hm'))
    obtain ⟨β,γ,hβ,hγ,k⟩ := dual_cost hr hs hp hA (mul_nonneg hu hb)
        (mul_nonneg hv (phi_pos z).le)
    let J := fun u => a*mass0 i*term y g (X u)
    let L := fun u => (X u-μ)^2
    let F := fun u => J u + γ*(L u-s^2)
    let cost := U*(A+B*M)*R + U*B*(2*s*R+R^2) + V*C*s
    have x := sample_small l n i
    have hJ : Cal.Small J := (Cal.small_const _).mul (x.comp (Panel.term_cont _ _))
    have hL : Cal.Small L := (x.sub (Cal.small_const _)).pow 2
    have hF : Cal.Small F :=
        hJ.add ((Cal.small_const _).mul (hL.sub (Cal.small_const _)))
    have bnd : a*measured v l n i ≤ Cal.avg F + (V*C*M+cost) := by
        apply rank_bound ht h hβ hF
        intro u hu' δ hδ
        let Y := sampleV t l n i u δ
        obtain ⟨hx,hy,hμ⟩ := samples ht l n i hu' hδ
        have step {x : ℝ} (hx' : (region n i).Has x) :
                |phi (y-Y)-phi (y-x)| ≤ H*phi H*|Y-x| := by
            apply phi_step
            intro t' ht'
            have ht'' : (region n i).Has t' := uIcc_subset_Icc hx' hy ht'
            rw [hh]
            rcases le_total z 1 with o|o
            · exact Or.inl (max_eq_left o)
            rw [max_eq_right o]
            exact Or.inr ⟨o,e _ ht''⟩
        have pp : phi (y-X u) ≤ C := phi_mono (by rw [abs_of_nonneg p]; exact e _ hx)
        have pay := paid_point ha d hm f.2.1 w
            (term_step j (le_refl A) hb pp (step hx) (step hμ))
        have t₁ := k (X u-μ) δ (Y-X u) (sample_step ht l n i hu' δ)
        change a*m*term y (observed t l v) Y ≤ J u+γ*((X u-μ)^2-s^2) +
            (V*C*M+cost)+β*(δ^2-r^2)
        unfold J cost R s r A B C U V X Y μ at *
        linarith only [pay,t₁]
    have eJ : Cal.avg J = a*signedTerm i n y g := by
        unfold J X
        rw [Cal.avg_scale,mul_assoc,sample_avg]
    have eF : Cal.avg F ≤ a*signedTerm i n y g := by
        unfold F
        rw [Cal.avg_add hJ ((Cal.small_const _).mul (hL.sub (Cal.small_const _))),
            Cal.avg_scale γ,Cal.avg_sub hL (Cal.small_const _),Cal.avg_const,eJ]
        exact add_le_of_nonpos_right (mul_nonpos_of_nonneg_of_nonpos hγ
            (sub_nonpos.mpr (sample_sq ht l n i)))
    refine bnd.trans ((add_le_add eF le_rfl).trans_eq ?_)
    unfold expense cost R r s U V C B A μ
    ring

private abbrev Iv := CoreStart.Box

private def gap (a : Iv) := max 0 (max a.lo (-a.hi))

private theorem gap_le {x : ℝ} {a : Iv} (h : a.Has x) : val (gap a) ≤ |x| := by
    rw [gap,val_max,val_max,val_zero,val_neg]
    exact max_le (abs_nonneg _) (max_le (h.1.trans (le_abs_self _))
        ((neg_le_neg h.2).trans (neg_le_abs _)))

private def logD (i : Index) (t : Iv) :=
    (pt (band i).A).minus (t.times t).half

private def ratio (A : ℤ) (N x : Iv) :=
    (((pt A).minus N).minus (x.times x).half).expon

private def mu (j : Index) (n : Bool) := if n then -(band j).μ else (band j).μ

private theorem mu_eq (j : Index) (n : Bool) :
        val (mu j n) = sign n * val (band j).μ := by
    cases n <;> simp [mu,sign,val_neg]

private def fee (j : Index) (n : Bool) (N Y G : Iv) :=
    let L := lim j
    let W := pt (mu j n)
    let M := pt (W.minus G).cap
    let z := gap (Y.minus (region n j))
    let H := pt (max one z)
    let A := ratio (band j).A N (Y.minus W)
    let B := H.times (ratio (band j).A N H)
    let C := ratio (band j).A N (pt z)
    let R := pt (L.rms+shift j)
    let s := pt L.dev
    let T := (M.plus (s.plus s)).plus R
    let fixed := ((pt L.change).times C).times (M.plus s)
    let drift := ((pt (maxMass j)).times R).times (A.plus (B.times T))
    (drift.plus fixed).hi

private theorem density_ratio (i j : Index) (t x : ℝ) :
        scale j * phi x = CoreStart.density i t *
            exp (val (band j).A - (val (band i).A-t*t/2) - x*x/2) := by
    rw [scale,phi_exp x,CoreStart.density]
    simp only [mul_assoc,← exp_add,mul_left_comm (exp _) (phi 0)]
    ring_nf

private theorem fee_bound {t : Edges} {l : Bool} {v : Reading}
        {y a g u : ℝ} (ht : Panel.Starting t) (h : Panel.Start t (obs t l y) v)
        (ha : |a| = 1) (d : a*g ≤ a*observed t l v)
        (i j : Index) (n : Bool) {T Y G : Iv} (hu : T.Has u) (hy : Y.Has y) (hg : G.Has g) :
        a*measured v l n j ≤ a*signedTerm j n y g +
            CoreStart.density i u * val (fee j n (logD i T) Y G) := by
    let z := gap (Y.minus (region n j))
    let H := max one z
    let W := pt (mu j n)
    let M := (W.minus G).cap
    have hw : W.Has (sign n*val (band j).μ) := (mu_eq j n) ▸ exactVal _
    have m : |sign n*val (band j).μ-g| ≤ val M := (hw.sub hg).abs
    have p : 0 ≤ val z := val_nonneg (le_max_left _ _)
    have e : ∀ x, (region n j).Has x → val z ≤ |y-x| :=
        fun _ hx => gap_le (hy.sub hx)
    have vH : val H = max 1 (val z) := by
        unfold H
        rw [val_max,val_one]
    apply (band_paid ht h ha d m p e vH).trans
    apply add_le_add le_rfl
    let R := val (lim j).rms + val (shift j)
    let s := val (lim j).dev
    let X := fun x => exp (val (band j).A - (val (band i).A-u*u/2) - x*x/2)
    have r {x : ℝ} {b : Iv} (q : b.Has x) :
            (ratio (band j).A (logD i T) b).Has (X x) :=
        (((exactVal _).sub ((exactVal _).sub (hu.mul hu).half)).sub (q.mul q).half).exp
    have bR : (pt ((lim j).rms+shift j)).Has R := by
        unfold R
        rw [← val_add]
        exact exactVal _
    have bs := exactVal (lim j).dev
    have bm := exactVal M
    have bz := r (exactVal z)
    have bh := (exactVal H).mul (r (exactVal H))
    have byx := r (hy.sub hw)
    have bill := (((exactVal (maxMass j)).mul bR).mul
        (byx.add (bh.mul ((bm.add (bs.add bs)).add bR)))).add
        (((exactVal (lim j).change).mul bz).mul (bm.add bs))
    apply le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left bill.2 (CoreStart.density_pos i u).le)
    have eq (x : ℝ) : scale j * phi x = CoreStart.density i u * X x := density_ratio i j u x
    unfold expense R
    dsimp only
    linear_combination
        val (maxMass j)*(val (lim j).rms+val (shift j)) * eq (y-sign n*val (band j).μ) +
        val (maxMass j)*(val (lim j).rms+val (shift j))*val H*
            (val M+2*val (lim j).dev+(val (lim j).rms+val (shift j))) * eq (val H) +
        val (lim j).change*(val M+val (lim j).dev) * eq (val z)

private def rayScale : ℤ := -329*one/10
private def rayGap (Y : Iv) := 44*one + one*44/100 - Y.cap
private def rayFee (N Y G : Iv) :=
    let z := pt (rayGap Y)
    ((ratio rayScale N z).times (z.plus (pt (Y.minus G).cap))).hi

private theorem ray_mass {x : ℝ} (h : 40.3123 ≤ x) :
        survival x ≤ phi 0 / 5 * exp (val rayScale) := by
    have p : 0 ≤ x := by linarith
    have b := mills_upper p
    change survival x*x ≤ 25*ProbabilityTheory.gaussianPDFReal 0 25 x at b
    rw [source_pdf_exp] at b
    have q : -(x^2/50)-val rayScale ≤ 0.41 := by
        norm_num [rayScale,val,one]
        nlinarith
    have j : exp (0.41:ℝ) ≤ 1.6 := by
        have k := le_expUpN 450799767389
        have g : expUpN 450799767389 ≤ 1700000000000 := by decide +kernel
        have w := k.trans (val_le g)
        apply (exp_le_exp.mpr (show (0.41:ℝ) ≤ val 450799767389 by norm_num [val])).trans
        norm_num [val] at w ⊢
        linarith
    have k := (exp_le_exp.mpr q).trans j
    rw [exp_sub,div_le_iff₀ (exp_pos _)] at k
    have y := mul_le_mul_of_nonneg_left k (phi_pos 0).le
    have s : 0 ≤ survival x := (Witsenhausen.Anchor.source_Ioi _).le
    linarith only [s,b,y,mul_le_mul_of_nonneg_left h s]

private def exterior (v : Reading) (l n : Bool) := sign l * v.ray n

private theorem ray_bound {t : Edges} {l : Bool} {v : Reading} {y a b : ℝ}
        (h : Panel.Start t (obs t l y) v) (n : Bool)
        (k : ∀ x : ℝ, 44.44 ≤ |x| → a*term y (observed t l v) x ≤ b)
        (ht : Panel.Starting t) :
        a*exterior v l n ≤ survival (t n 5)*b := by
    obtain ⟨r,hr,e⟩ := h.ext n
    have p := (e (a*sign l)).bound (integrable_const b)
    rw [integral_const,smul_eq_mul,measureReal_restrict_apply_univ] at p
    unfold exterior
    rw [← mul_assoc]
    apply p
    filter_upwards with s
    rintro _ ⟨_,⟨u,hu,rfl⟩,rfl⟩
    have j : 44.44 ≤ |orient l (orient n u - mid t)| := by
        rw [orient_abs]
        have v := abs_sub_abs_le_abs_sub (orient n u) (mid t)
        rw [orient_abs] at v
        linarith only [v,ht.2.1,hu.1,hr.1,le_abs_self u]
    have w (x : ℝ) : sign l*term (obs t l y) v.g x =
            term y (observed t l v) (orient l (x-mid t)) := by
        unfold term observed obs
        cases l
        · simp only [orient,sign,Bool.false_eq_true,if_false,one_mul]
          ring_nf
        simp only [orient,sign,if_true,neg_one_mul]
        rw [show -y+mid t-x = -(y- -(x-mid t)) by ring,phi_even]
        ring
    rw [row,mul_assoc,w]
    exact k _ j

private theorem ray_paid {t : Edges} {l : Bool} {v : Reading} {y a g u : ℝ}
        (ht : Panel.Starting t) (h : Panel.Start t (obs t l y) v)
        (ha : |a| = 1) (d : a*g ≤ a*observed t l v)
        (i : Index) (n : Bool) {T Y G : Iv} (hu : T.Has u) (hy : Y.Has y) (hg : G.Has g)
        (k : one ≤ rayGap Y) :
        a*exterior v l n ≤ CoreStart.density i u * val (rayFee (logD i T) Y G) := by
    let z := val (rayGap Y)
    let M := val (Y.minus G).cap
    have hz : 1 ≤ z := val_one.symm.trans_le (val_le k)
    have hp : 0 ≤ z := zero_le_one.trans hz
    have m : |y-g| ≤ M := (hy.sub hg).abs
    have e (x : ℝ) (hx : 44.44 ≤ |x|) :
            a*term y (observed t l v) x ≤ phi z*(z+M) := by
        apply (toward d x y).trans
        have j : z ≤ |y-x| := by
            have v : val (44*one+one*44/100) ≤ 44.44 := by norm_num [val,one]
            unfold z rayGap
            rw [val_sub]
            linarith only [v,hx,hy.abs,abs_sub_abs_le_abs_sub x y,abs_sub_comm y x]
        have v := peak (x := y-x) (H := z) (Or.inr ⟨hz,j⟩)
        have w := mul_le_mul (show |x-g| ≤ |y-x|+M by
            linarith only [m,abs_sub_le x y g,abs_sub_comm y x])
            (le_refl (phi (y-x))) (phi_pos _).le
            (add_nonneg (abs_nonneg _) ((abs_nonneg _).trans m))
        have r := mul_le_mul_of_nonneg_left (phi_mono
            (show |z| ≤ |y-x| by rwa [abs_of_nonneg hp])) ((abs_nonneg _).trans m)
        apply (le_abs_self _).trans
        rw [abs_mul,ha,one_mul,term,abs_mul,abs_of_pos (phi_pos _)]
        linarith only [w,v,r]
    have hm := (abs_nonneg _).trans m
    apply (ray_bound h n e ht).trans
    apply (mul_le_mul_of_nonneg_right (ray_mass (ht.2.2 n).1)
        (mul_nonneg (phi_pos z).le (add_nonneg hp hm))).trans
    have ez := exactVal (rayGap Y)
    have b := ((((exactVal rayScale).sub ((exactVal (band i).A).sub
        (hu.mul hu).half)).sub (ez.mul ez).half).exp).mul
        (ez.add (exactVal (Y.minus G).cap))
    apply le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left b.2 (CoreStart.density_pos i u).le)
    rw [← mul_assoc,← mul_assoc (CoreStart.density i u),phi_exp z,CoreStart.density]
    unfold z M
    simp only [mul_assoc,← exp_add,mul_left_comm (exp _) (phi 0)]
    ring_nf

private def combine {α : Type} [AddCommMonoid α] (f : Bool → Index → α) :=
    f false 0 + ∑ j : Fin 5, (f false j.succ + f true j.succ)

private theorem measured_zero {t : Edges} {l : Bool} {v : Reading} {y : ℝ}
        (h : Panel.Start t (obs t l y) v) :
        combine (measured v l) + (exterior v l false + exterior v l true) = 0 := by
    have e := congrArg (sign l * ·) (h.sum l)
    simp only [Reading.half,mul_zero,mul_add,Finset.mul_sum] at e
    unfold combine
    rw [Finset.sum_add_distrib]
    cases l <;> simp only [measured,side,exterior,if_true,Bool.false_eq_true,if_false,
        Bool.not_false,Bool.not_true] at * <;> linarith only [e]

private theorem fixed_eq (y g : ℝ) :
        combine (fun n i => signedTerm i n y g) = (receiver y-g)*fixedTotal false y := by
    rw [receiver,sub_mul,div_mul_cancel₀ _ (total_pos y).ne']
    simp only [combine,signedTerm,fixedTotal,sign,if_true,Bool.false_eq_true,if_false,
        one_mul,neg_one_mul,mul_add,Finset.mul_sum]
    rw [add_sub_add_comm,← Finset.sum_sub_distrib]
    congr 1
    exact Finset.sum_congr rfl fun _ _ => by ring

private theorem combine_bound {f g p : Bool → Index → ℝ} {a D : ℝ}
        (h : ∀ n j, a*f n j ≤ a*g n j + D*p n j) :
        a*combine f ≤ a*combine g + D*combine p := by
    simp only [combine,mul_add,Finset.mul_sum]
    rw [add_add_add_comm (a*g false 0),← Finset.sum_add_distrib]
    refine add_le_add (h _ _) (Finset.sum_le_sum fun j _ => ?_)
    rw [add_add_add_comm (a*g false j.succ)]
    exact add_le_add (h _ _) (h _ _)

private theorem combine_val (f : Bool → Index → ℤ) :
        combine (fun n i => val (f n i)) = val (combine f) := by
    simp only [combine,val,Int.cast_add,Int.cast_sum,Finset.sum_div,add_div]

private def coordinate (i : Index) (q : Iv) := (pt (band i).μ).plus q

private def spent (i : Index) (c : CoreStart.Cell) (d : ℤ) :=
    let N := logD i c.t
    let Y := coordinate i c.t
    let G := coordinate i c.g
    let F := fun n j => fee j n N Y (G.plus (symm d))
    let r := rayFee N Y G
    combine F + (r+r)

private def denom (i : Index) (T : Iv) :=
    (balance i T (-64*one)).lo - (balance i T (64*one)).hi

private def accepted (i : Index) (c : CoreStart.Cell) (d : ℤ) : Bool :=
    c.ok i && decide (0 ≤ d ∧ one ≤ rayGap (coordinate i c.t) ∧
        128*spent i c d < mulDn d (denom i c.t))

private theorem floor_spec (i : Index) {u : ℝ} {T : Iv} (hu : T.Has u) :
        CoreStart.density i u * val (denom i T) ≤
            128 * fixedTotal false (val (band i).μ+u) := by
    have k (g : ℤ) : (balance i T g).Has (total i u (val g)) :=
        (test_spec i 0 false hu g (source_checked _)).add (sum_spec fun j : Fin 5 =>
            (test_spec i j.succ false hu g (source_checked _)).add
                (test_spec i j.succ true hu g (source_checked _)))
    have e := (k (-64*one)).sub (k (64*one))
    apply (mul_le_mul_of_nonneg_left e.1 (CoreStart.density_pos i u).le).trans
    rw [mul_sub,← total_eq,← total_eq,SideCheck.val_zmul,SideCheck.val_zmul,val_one]
    push_cast
    exact le_of_eq (by ring)

private theorem pricing {t : Edges} {l : Bool} {v : Reading} {y : ℝ}
        (ht : Panel.Starting t) (h : Panel.Start t (obs t l y) v)
        {i : Index} {c : CoreStart.Cell} {d : ℤ} (ok : accepted i c d = true)
        (hy : (coordinate i c.t).Has y) :
        |observed t l v-receiver y| ≤ val d ∧ (coordinate i c.g).Has (receiver y) := by
    simp only [accepted,Bool.and_eq_true,decide_eq_true_eq] at ok
    obtain ⟨cell,hd,k,o⟩ := ok
    let u := y-val (band i).μ
    have hu : c.t.Has u := by
        simp only [coordinate,Has,plus,pt,val_add] at hy
        unfold Has u
        constructor <;> linarith only [hy.1,hy.2]
    have eq : val (band i).μ + u = y := by unfold u; ring
    have hg : (coordinate i c.g).Has (receiver y) := by
        have r := cell_spec source_checked i c cell hu
        rw [eq] at r
        convert (exactVal _).add r using 1
        ring
    refine ⟨?_,hg⟩
    by_contra! ch
    obtain ⟨a,ha,e⟩ : ∃ a : ℝ, |a| = 1 ∧ a*receiver y+val d ≤ a*observed t l v := by
        rcases le_total 0 (observed t l v-receiver y) with j|j
        · rw [abs_of_nonneg j] at ch
          exact ⟨1,abs_one,by linarith⟩
        rw [abs_of_nonpos j] at ch
        exact ⟨-1,by norm_num,by linarith⟩
    let g := receiver y+a*val d
    have aa : a*a = 1 := by rw [← sq,← sq_abs,ha,one_pow]
    have j : a*g ≤ a*observed t l v := by
        unfold g
        rw [mul_add,← mul_assoc,aa,one_mul]
        exact e
    have hh := hg.add (symmetric (show |a*val d| ≤ val d by rw [abs_mul,ha,
        abs_of_nonneg (val_nonneg hd),one_mul]))
    let N := logD i c.t
    let Y := coordinate i c.t
    let G := coordinate i c.g
    let F := fun n m => fee m n N Y (G.plus (symm d))
    let D := CoreStart.density i u
    have b := combine_bound (f := measured v l) (g := fun n m => signedTerm m n y g)
        (p := fun n m => val (F n m)) (D := D) (a := a)
        (fun n m => fee_bound ht h ha j i m n hu hy hh)
    rw [fixed_eq,combine_val] at b
    have q : a*observed t l v ≥ a*receiver y := by linarith only [e,val_nonneg hd]
    have r := add_le_add (ray_paid ht h ha q i false hu hy hg k)
        (ray_paid ht h ha q i true hu hy hg k)
    rw [← mul_add,← mul_add] at r
    have m := add_le_add b r
    rw [← mul_add,measured_zero h,mul_zero] at m
    have z : a*((receiver y-g)*fixedTotal false y) = -val d*fixedTotal false y := by
        unfold g
        rw [sub_add_cancel_left,← mul_assoc,mul_neg,← mul_assoc,aa,one_mul]
    rw [z] at m
    have w : 128*val (spent i c d) < val d * val (denom i c.t) := by
        have t' := (val_lt o).trans_le (mulDn_le _ _)
        rw [SideCheck.val_zmul] at t'
        exact_mod_cast t'
    have den := floor_spec i hu
    rw [eq] at den
    have strict := mul_lt_mul_of_pos_left w (CoreStart.density_pos i u)
    unfold spent at strict
    rw [val_add,val_add] at strict
    unfold F D N Y G at m
    linarith only [m,strict,mul_le_mul_of_nonneg_left den (val_nonneg hd)]

/- The last positive band supplies a uniform lower likelihood for distant
observations. Farther than the two barriers every adverse contribution,
including those on unbounded rays, is smaller by an exponential factor. -/

private theorem far_phi {y x : ℝ} (p : 41.5 ≤ y) (h : y-30 ≤ |y-x|) :
        |y-x| * phi (y-x) ≤ 1e-14 * phi (y-35) := by
    refine (peak (Or.inr ⟨by linarith,h⟩)).trans ?_
    rw [phi_exp (y-30),phi_exp (y-35)]
    have e : (1e17:ℝ) ≤ exp 40 := by
        have j : 1e17 ≤ val (expDnN (40*one)) :=
            le_trans (by norm_num [val,one] : (1e17:ℝ) ≤ val (10^17 * one))
                (val_le (by decide +kernel))
        have k := j.trans (expDnN_le _)
        rw [SideCheck.val_zmul,val_one] at k
        norm_num at k ⊢
        exact k
    let r := (y-30)^2/2-(y-35)^2/2
    have k : 1 ≤ r-40+1 := by unfold r; linarith
    have w := mul_le_mul e (add_one_le_exp (r-40)) (by linarith only [k]) (exp_pos _).le
    rw [← exp_add,add_sub_cancel] at w
    have j : y-30 ≤ 1e-14*exp r := by unfold r at *; linarith only [w,p]
    refine (mul_le_mul_of_nonneg_right j
        (mul_nonneg (phi_pos 0).le (exp_pos _).le)).trans_eq ?_
    rw [mul_assoc,mul_left_comm (exp _) (phi 0),← exp_add]
    unfold r
    ring_nf

private def toll (n : Bool) (i : Index) : ℝ := if n = false ∧ i = 5 then -7e-11 else 1e-14

private theorem far_term {a y g : ℝ} (p : 41.5 ≤ y) (ha : |a| = 1)
        (hg : y-30 ≤ a*(g-y)) (x : ℝ) : a*term y g x ≤ 1e-14 * phi (y-35) := by
    have b : a*(x-g) ≤ |y-x|-(y-30) := by
        have e : a*(x-y) ≤ |y-x| := (le_abs_self _).trans_eq
            (by rw [abs_mul,ha,one_mul,abs_sub_comm])
        linarith only [hg,e]
    rw [term,← mul_assoc]
    by_cases h : y-30 ≤ |y-x|
    · exact (mul_le_mul_of_nonneg_right (by linarith : a*(x-g) ≤ |y-x|)
          (phi_pos _).le).trans (far_phi p h)
    exact (mul_nonpos_of_nonpos_of_nonneg (by linarith) (phi_pos _).le).trans
        (mul_nonneg (by norm_num) (phi_pos _).le)

private theorem far_charge {a y g m : ℝ} (p : 41.5 ≤ y) (ha : |a| = 1)
        (hg : y-30 ≤ a*(g-y)) (hm : 7e-11 ≤ m) (q : m ≤ 1)
        {n : Bool} {i : Index} {x : ℝ} (hx : (region n i).Has x) :
        a*m*term y g x ≤ toll n i * phi (y-35) := by
    rw [mul_comm a,mul_assoc,toll]
    have mp : 0 ≤ m := by linarith
    split
    · next e =>
        obtain ⟨rfl,rfl⟩ := e
        have v : x ∈ Icc (35:ℝ) 37 := by
            have l : 35 ≤ val (region false 5).lo ∧ val (region false 5).hi ≤ 37 := by
                change 35 ≤ val (39588795600356 - 321524986804) ∧
                    val (39588795600356 + 321524986804) ≤ 37
                norm_num [val]
            exact ⟨l.1.trans hx.1,hx.2.trans l.2⟩
        have j : |x-y| ≤ y-35 := by rw [abs_le]; constructor <;> linarith [v.1,v.2]
        have u := (le_abs_self (a*(x-y))).trans
            (by rw [abs_mul,ha,one_mul]; exact j : |a*(x-y)| ≤ y-35)
        have k : a*(x-g) ≤ -1 := by linarith only [hg,u]
        have b := phi_mono (show |y-x| ≤ |y-35| by
            rw [abs_sub_comm]; exact j.trans (le_abs_self _))
        have w := mul_le_mul_of_nonneg_left b mp
        have z := mul_le_mul_of_nonneg_right hm (phi_pos (y-35)).le
        rw [term,← mul_assoc a]
        linarith only [w,z,mul_le_mul_of_nonneg_left
            (mul_le_mul_of_nonneg_right k (phi_pos (y-x)).le) mp]
    exact (mul_le_mul_of_nonneg_left (far_term p ha hg x) mp).trans
        (mul_le_of_le_one_left (mul_nonneg (by norm_num) (phi_pos _).le) q)

private theorem far_sum {a y : ℝ} {f : Bool → Index → ℝ}
        (k : ∀ n i, a*f n i ≤ toll n i * phi (y-35)) :
        a*combine f + 2*(1e-14*phi (y-35)) < 0 := by
    have e : a*combine f ≤ combine (fun n i => toll n i * phi (y-35)) := by
        simp only [combine,mul_add,Finset.mul_sum]
        exact add_le_add (k _ _) (Finset.sum_le_sum fun j _ => add_le_add (k _ _) (k _ _))
    have q : combine (fun n i => toll n i * phi (y-35)) + 2*(1e-14*phi (y-35)) < 0 := by
        simp +decide only [combine,toll,Fin.sum_univ_succ,Fin.sum_univ_zero,if_true,if_false]
        linarith only [phi_pos (y-35)]
    exact lt_of_le_of_lt (add_le_add e le_rfl) q

private theorem extreme {y g : ℝ} (h : ¬ |g-y| ≤ y-30) :
        ∃ a : ℝ, |a| = 1 ∧ y-30 ≤ a*(g-y) := by
    rcases le_total 0 (g-y) with e|e
    · rw [abs_of_nonneg e] at h
      exact ⟨1,abs_one,by linarith⟩
    rw [abs_of_nonpos e] at h
    exact ⟨-1,by norm_num,by linarith⟩

private theorem barriers {t : Edges} {l : Bool} {v : Reading} {y : ℝ}
        (ht : Panel.Starting t) (h : Panel.Start t (obs t l y) v) (p : 41.5 ≤ y) :
        |observed t l v-y| ≤ y-30 ∧ |receiver y-y| ≤ y-30 := by
    have b (n : Bool) (i : Index) : 7e-11 ≤ (slotData t (side l n) i).m :=
        (accuracy i).2.2.2.2.1.trans (mass_limits ht (side l n) i).1
    have e := (phi_pos (y-35)).le
    constructor
    · by_contra bad
      obtain ⟨a,ha,d⟩ := extreme bad
      have k (n : Bool) (i : Index) : a*measured v l n i ≤ toll n i * phi (y-35) := by
          have c := rank_bound (i := i) (n := n) (a := a) (β := 0)
              (c := toll n i * phi (y-35)) ht h le_rfl (Cal.small_const 0)
          rw [Cal.avg_const,zero_add] at c
          apply c
          intro s hs δ hδ
          rw [zero_mul,add_zero]
          exact far_charge p ha d (b n i) (measureReal_le_one) (samples ht l n i hs hδ).2.1
      have r (n : Bool) : a*exterior v l n ≤ 1e-14 * phi (y-35) :=
          (ray_bound h n (fun x _ => far_term p ha d x) ht).trans
              (mul_le_of_le_one_left (mul_nonneg (by norm_num) e) measureReal_le_one)
      have z := congrArg (a*·) (measured_zero h)
      dsimp only at z
      linarith only [far_sum k,r false,r true,z]
    by_contra bad
    obtain ⟨a,ha,d⟩ := extreme bad
    have k (n : Bool) (i : Index) :
            a*signedTerm i n y (receiver y) ≤ toll n i * phi (y-35) := by
        have m : 7e-11 ≤ mass0 i := by
            have j := (mass_limits ht l i).2.2
            have q := (accuracy i).2.2.2.2.1
            have w := (abs_nonneg _).trans (mass_change ht l i)
            rw [minMass,val_sub,val_sub,val_one] at q
            linarith only [q,w,j]
        rw [← sample_avg l,← mul_assoc,← Cal.avg_scale]
        have c := (Cal.small_const (a*mass0 i)).mul
            ((sample_small l n i).comp (Panel.term_cont y (receiver y)))
        apply le_trans (b := Cal.avg (fun _ => toll n i*phi (y-35))) _ (Cal.avg_const _).le
        apply integral_mono_ae c.int (integrable_const _)
        filter_upwards [Shape.uniform_ae] with s hs
        have w : |(0:ℝ)| < Reference.uniform i := by
            fin_cases i <;> norm_num [Reference.uniform,Matrix.cons_val]
        exact far_charge p ha d m measureReal_le_one (samples ht l n i hs w).1
    have q := far_sum (a := a) (f := fun n i => signedTerm i n y (receiver y)) k
    rw [fixed_eq] at q
    linarith only [q,e]

private theorem receiver_neg (y : ℝ) : receiver (-y) = -receiver y := by
    have s (x : ℝ) : signal 0 0 (-x) = -signal 0 0 x := by
        have p : prev 0 0 = -cut 0 0 := by simp [prev]
        have d : prev 0 0 < cut 0 0 := by rw [cut_zero]; exact order 0
        have e : 2*(-x-prev 0 0)/(cut 0 0-prev 0 0)-1 =
                -(2*(x-prev 0 0)/(cut 0 0-prev 0 0)-1) := by
            field_simp [(sub_pos.mpr d).ne']
            rw [p]
            ring
        simp only [signal,e,← Finset.sum_neg_distrib]
        apply Finset.sum_congr rfl
        intro j _
        have k := Cal.central_sign 0 j
        simp only [Cal.finalFrame,Cal.outward,if_true,Bool.false_eq_true,if_false,
            neg_zero,mul_zero] at k
        rw [Cal.mode_sign,← mul_assoc,neg_eq_iff_eq_neg.mp k,neg_mul]
    have central (f : Bool) : fixedTerm f 0 (-y) =
            (if f then -1 else 1)*fixedTerm f 0 y := by
        have w : ((-·) : ℝ → ℝ) ⁻¹' Ioo (prev 0 0) (base 0) =
                Ioo (prev 0 0) (base 0) := by
            ext x
            simp [prev,cut_zero,neg_lt,and_comm]
        have c : Continuous (fun x => (if f then signal 0 0 x else 1) *
                phi (-y-signal 0 0 x)) := by split <;> fun_prop
        rw [fixedTerm,Cal.neg_source,w,
            integral_map measurable_neg.aemeasurable c.measurable.aestronglyMeasurable,
            fixedTerm,← integral_const_mul]
        apply setIntegral_congr_fun measurableSet_Ioo
        intro x _
        dsimp only
        rw [s,show -y- -signal 0 0 x = -(y-signal 0 0 x) by ring,phi_even]
        cases f <;> simp
    have e (f : Bool) : fixedTotal f (-y) = (if f then -1 else 1)*fixedTotal f y := by
        rw [fixedTotal,fixedTotal,central,neg_neg,mul_add,Finset.mul_sum]
        congr 1
        apply Finset.sum_congr rfl
        intro j _
        cases f <;> simp ; ring
    rw [receiver,receiver,e,e]
    simp [neg_div]

private def force (x y g : ℝ) := phi (y-x)*((y-x)*(g-x)^2-2*(g-x))/2

private theorem force_neg (x y g : ℝ) : force x (-y) g = -force (-x) y (-g) := by
    unfold force
    rw [show -y-x = -(y- -x) by ring,phi_even]
    ring

private def pointCost (U Y G : Iv) (d : ℤ) :=
    let z := Y.minus U
    let p := ((pt 0).minus (z.times z).half).expon
    let m := ((pt one).plus (z.times (U.minus G))).cap
    let f := mulUp d (m + mulUp z.cap (halfUp d))
    mulUp phiZero.hi (mulUp p.hi f)

private theorem force_cost {x y g v : ℝ} {U Y G : Iv} {d : ℤ}
        (hx : U.Has x) (hy : Y.Has y) (hg : G.Has g) (hv : |v-g| ≤ val d) :
        |force x y v-force x y g| ≤ val (pointCost U Y G d) := by
    let z := y-x
    have hp : phi 0 ≤ val phiZero.hi := phi_zero_lt.le.trans (by norm_num [phiZero,val])
    have p := hy.sub hx
    have r := (Box.zero.sub (p.mul p).half).exp.2
    have m := (Box.unit.add (p.mul (hx.sub hg))).abs
    have w := mul_hi (abs_nonneg z) (show 0 ≤ |v-g|/2 by positivity) p.abs
        (le_trans (by linarith only [hv] : |v-g|/2 ≤ val d/2) (le_halfUp d))
    have e : |1+z*(x-g)-z*((v-g)/2)| ≤
            val (((pt one).plus ((Y.minus U).times (U.minus G))).cap +
                mulUp (Y.minus U).cap (halfUp d)) := by
        rw [val_add]
        refine (abs_sub _ _).trans (add_le_add m ?_)
        rwa [abs_mul,abs_div,abs_of_pos (by norm_num : (0:ℝ) < 2)]
    have q := mul_hi (abs_nonneg _) (abs_nonneg _) hv e
    have k := mul_hi (exp_pos _).le (by positivity) r q
    have j := mul_hi (phi_pos _).le (by positivity) hp k
    rw [show force x y v-force x y g = -(phi (y-x)*((v-g)*(1+z*(x-g)-z*((v-g)/2)))) by
        unfold force z; ring,abs_neg,abs_mul,abs_of_pos (phi_pos _),abs_mul,phi_exp,
        mul_assoc]
    rw [zero_sub,← sq] at j
    exact j

private structure Tile where
    pivot : Index
    cell : CoreStart.Cell
    delta : ℤ

private def Tile.obsBox (q : Tile) := coordinate q.pivot q.cell.t
private def Tile.central (q : Tile) := coordinate q.pivot q.cell.g

private def validGrid (b : ℤ) : ℤ → List Tile → Bool
    | a, [] => decide (a = b)
    | a, q :: qs => decide (a = q.obsBox.lo ∧ a ≤ q.obsBox.hi) &&
        accepted q.pivot q.cell q.delta && validGrid b q.obsBox.hi qs

private def charge (U : Iv) (q : Tile) :=
    mulUp (q.obsBox.hi-q.obsBox.lo) (pointCost U q.obsBox q.central q.delta)

private def totalCost (U : Iv) : List Tile → ℤ
    | [] => 0
    | q :: qs => charge U q + totalCost U qs

private theorem valid_append {a b c : ℤ} {p q : List Tile}
        (x : validGrid b a p = true) (y : validGrid c b q = true) :
        validGrid c a (p ++ q) = true := by
    induction p generalizing a with
    | nil =>
        simp only [validGrid,decide_eq_true_eq] at x
        exact x.symm ▸ y
    | cons r rs ih =>
        simp only [List.cons_append,validGrid,Bool.and_eq_true] at x ⊢
        exact ⟨x.1,ih x.2⟩

private def Covers (x : ℝ) (s : Set ℝ) (f : ℝ → ℝ) :=
    ∀ y ∈ s, ∀ t, Panel.Starting t → ∀ l v, Panel.Start t (obs t l y) v →
        |force x y (observed t l v) - force x y (receiver y)| ≤ f y

private def Paid (x : ℝ) (s : Set ℝ) (b : ℝ) :=
    ∃ f : ℝ → ℝ, Integrable f ∧ (∀ y, 0 ≤ f y) ∧ (∫ y, f y) ≤ b ∧ Covers x s f

private theorem Paid.join {x b d : ℝ} {s t : Set ℝ} (h : Paid x s b) (k : Paid x t d) :
        Paid x (s ∪ t) (b+d) := by
    obtain ⟨f,hf,p,i,e⟩ := h
    obtain ⟨g,hg,q,j,r⟩ := k
    refine ⟨fun y => f y + g y,hf.add hg,fun y => add_nonneg (p y) (q y),?_,?_⟩
    · rw [integral_add hf hg]
      exact add_le_add i j
    rintro y (l|l) u hu n v hv
    · exact (e y l u hu n v hv).trans (le_add_of_nonneg_right (q y))
    exact (r y l u hu n v hv).trans (le_add_of_nonneg_left (p y))

private theorem grid_paid {a b : ℤ} {qs : List Tile} (h : validGrid b a qs = true)
        {x : ℝ} {U : Iv} (hx : U.Has x) :
        a ≤ b ∧ Paid x (Ioc (val a) (val b)) (val (totalCost U qs)) := by
    induction qs generalizing a with
    | nil =>
        simp only [validGrid,decide_eq_true_eq] at h
        subst b
        refine ⟨le_rfl,fun _ => 0,integrable_zero _ _ _,fun _ => le_rfl,?_,?_⟩
        · simp [totalCost]
        simp [Covers]
    | cons q qs ih =>
        simp only [validGrid,Bool.and_eq_true,decide_eq_true_eq] at h
        obtain ⟨⟨⟨rfl,o⟩,k⟩,v⟩ := h
        obtain ⟨j,p⟩ := ih v
        refine ⟨o.trans j,?_⟩
        let Y := q.obsBox
        let m := pointCost U Y q.central q.delta
        let S := Ioc (val Y.lo) (val Y.hi)
        have hp : 0 ≤ val m := by
            have ok := k
            simp only [accepted,Bool.and_eq_true] at ok
            have g := (cell_spec source_checked q.pivot q.cell (t := val q.cell.t.lo)
                ok.1)
            have ht := (of_decide_eq_true ok.1 :
                q.cell.t.lo ≤ q.cell.t.hi ∧ _).1
            have hg := (exactVal (band q.pivot).μ).add
                (g (show q.cell.t.Has (val q.cell.t.lo) from ⟨le_rfl,val_le ht⟩))
            have hy : Y.Has (val Y.lo) := ⟨le_rfl,val_le o⟩
            have hd := val_nonneg (of_decide_eq_true ok.2 :
                0 ≤ q.delta ∧ _).1
            exact (abs_nonneg _).trans (force_cost hx hy hg (v :=
                receiver (val (band q.pivot).μ+val q.cell.t.lo) -
                val (band q.pivot).μ + val (band q.pivot).μ)
                (by rw [add_comm (receiver _ - _),sub_self,abs_zero]; exact hd))
        have piece : Paid x S (val (charge U q)) := by
            refine ⟨S.indicator (fun _ => val m),?_,indicator_nonneg (fun _ _ => hp),?_,?_⟩
            · apply (integrable_indicator_iff measurableSet_Ioc).mpr
              exact continuous_const.integrableOn_Icc.mono_set Ioc_subset_Icc_self
            · rw [integral_indicator measurableSet_Ioc,setIntegral_const,smul_eq_mul,
                  Real.volume_real_Ioc]
              have r : val Y.lo ≤ val Y.hi := val_le o
              rw [max_eq_left (sub_nonneg.mpr r),← val_sub]
              exact le_mulUp _ _
            intro y hy t ht l v hv
            rw [indicator_of_mem hy]
            have ry : Y.Has y := ⟨hy.1.le,hy.2⟩
            have r := pricing ht hv k ry
            exact force_cost hx ry r.2 r.1
        have w := piece.join p
        rw [Ioc_union_Ioc_eq_Ioc (val_le o) (val_le j)] at w
        rw [totalCost,val_add]
        exact w

private def endCap (i : Index) : ℤ := if i = 5 then 145000000 else 100
private def threshold (i : Index) : ℝ := if i = 5 then 5.2 else 12

private theorem cutoff (i : Index) {x : ℝ} (hx : (domain i).Has x) :
        5.2 ≤ threshold i ∧ threshold i ≤ 41.5-|x| := by
    have p : ∀ j : Index, (domain j).cap ≤ if j = 5 then 363*one/10 else 29*one :=
        by decide +kernel
    have k := hx.abs.trans (val_le (p i))
    unfold threshold
    split <;> rename_i j <;> simp only [j,if_false,if_true] at k <;>
        norm_num [val,one] at k <;> constructor <;> linarith

private def remainder (x : ℝ) := 8*phi x*(x^2+2)

private theorem remain_bound (i : Index) {x : ℝ} (h : threshold i ≤ x) :
        remainder x ≤ val (endCap i) := by
    have hp : 0 ≤ threshold i := by unfold threshold; split <;> norm_num
    have q : remainder x ≤ remainder (threshold i) := by
        apply Cal.compare_both (d := fun z => -8*phi z*z^3)
        · intro z
          unfold remainder
          apply (((phi_deriv z).const_mul 8).mul
              (((hasDerivAt_id' z).pow 2).add_const 2)).congr_deriv
          norm_num
          ring
        intro z hz
        rw [uIcc_of_ge h] at hz
        have j := hp.trans hz.1
        exact mul_nonneg_of_nonpos_of_nonpos
            (mul_nonpos_of_nonpos_of_nonneg
                (mul_nonpos_of_nonpos_of_nonneg (by norm_num) (phi_pos _).le)
                (pow_nonneg j _)) (sub_nonpos.mpr h)
    apply q.trans
    unfold remainder threshold endCap
    split
    · have b := le_expUpN (-14865397207531)
      have m := b.trans (val_le (by decide +kernel : expUpN (-14865397207531) ≤ 1480000))
      have e : exp (-((5.2:ℝ)^2/2)) ≤ val 1480000 :=
          (exp_le_exp.mpr (by norm_num [val] :
              -((5.2:ℝ)^2/2) ≤ val (-14865397207531))).trans m
      have r := mul_le_mul phi_zero_lt.le e (exp_pos _).le (by norm_num)
      rw [phi_exp]
      norm_num [val] at r ⊢
      linarith only [r]
    have j := exp_le_exp.mpr (by norm_num : (36:ℝ) ≤ 72)
    have q' : exp (36:ℝ) ≥ 10^15 := by
        have s := (val_le (by decide +kernel :
            10^15*one ≤ expDnN (36*one))).trans (expDnN_le _)
        norm_num [val,one] at s ⊢
        exact s
    have u : phi 12 ≤ 1e-15 := by
        rw [phi_exp,exp_neg,← div_eq_mul_inv,div_le_iff₀ (exp_pos _)]
        norm_num
        linarith only [phi_zero_lt,j,q']
    norm_num [val]
    linarith only [u]

private theorem force_tail {x y g G : ℝ} (q : 5.2 ≤ y-x) (p : x ≤ 36.3)
        (j : |G-y| ≤ y-30) (k : |g-y| ≤ y-30) :
        |force x y G-force x y g| ≤ 8*phi (y-x)*(y-x)^3 := by
    let z := y-x
    have hz : 5.2 ≤ z := q
    have d : 0 ≤ z := by linarith
    have w (a : ℝ) (h : |a-y| ≤ y-30) : |a-x| ≤ 3.3*z := by
        have b := abs_sub_le a y x
        rw [abs_of_nonneg (show 0 ≤ y-x from d)] at b
        unfold z
        linarith only [q,p,b,h]
    have n (a : ℝ) (h : |a-y| ≤ y-30) : (a-x)^2 ≤ (3.3*z)^2 :=
        sq_le_sq.mpr ((w a h).trans (le_abs_self _))
    have u := mul_le_mul_of_nonneg_left (n G j) d
    have v := mul_le_mul_of_nonneg_left (n g k) d
    have t := mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 5.2) hz 2) d
    have a := mul_nonneg d (sq_nonneg (G-x))
    have b := mul_nonneg d (sq_nonneg (g-x))
    have bound : |(z*(G-x)^2-2*(G-x))-(z*(g-x)^2-2*(g-x))| ≤ 16*z^3 := by
        rw [abs_le]
        constructor <;> linarith only [t,a,b,u,v,d,(abs_le.mp (w G j)).1,
            (abs_le.mp (w G j)).2,(abs_le.mp (w g k)).1,(abs_le.mp (w g k)).2]
    unfold force
    rw [← sub_div,← mul_sub,abs_div,abs_mul,abs_of_pos (phi_pos _),
        abs_of_pos (by norm_num : (0:ℝ) < 2)]
    exact (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left bound
        (phi_pos (y-x)).le) (by norm_num : (0:ℝ) ≤ 2)).trans_eq (by unfold z; ring)

open Filter in
private theorem tail_paid (i : Index) {x : ℝ} (hx : threshold i ≤ 41.5-x) :
        Paid x (Ioi 41.5) (val (endCap i)) := by
    have q : 5.2 ≤ 41.5-x := by
        apply le_trans _ hx
        unfold threshold
        split <;> norm_num
    let f := fun y => 8*phi (y-x)*(y-x)^3
    have d (y : ℝ) (_ : y ∈ Ici (41.5:ℝ)) :
            HasDerivAt (fun u => -remainder (u-x)) (f y) y := by
        have k := (hasDerivAt_id' y).sub_const x
        apply ((((phi_deriv _).comp y k).const_mul 8).mul
            ((k.pow 2).add_const 2)).neg.congr_deriv
        unfold f
        norm_num
        ring
    have j (y : ℝ) (hy : y ∈ Ioi (41.5:ℝ)) : 0 ≤ f y := by
        have v : 0 ≤ y-x := by linarith [mem_Ioi.mp hy]
        exact mul_nonneg (mul_nonneg (by norm_num) (phi_pos _).le) (pow_nonneg v _)
    have e : Tendsto (fun y => -remainder (y-x)) atTop (nhds 0) := by
        have w := (Lateral.Budget.decay ((moderate_pow 2).add (moderate_const 2))).comp
            (show Tendsto (fun y : ℝ => y-x) atTop atTop from tendsto_atTop.2 fun b =>
                (eventually_ge_atTop (b+x)).mono fun y hy => by linarith)
        simpa only [Function.comp_def,id_eq,mul_zero,neg_zero,remainder,mul_assoc]
            using (w.const_mul 8).neg
    refine ⟨(Ioi (41.5:ℝ)).indicator f,(integrable_indicator_iff measurableSet_Ioi).mpr
        (integrableOn_Ioi_deriv_of_nonneg' d j e),indicator_nonneg j,?_,?_⟩
    · rw [integral_indicator measurableSet_Ioi,integral_Ioi_of_hasDerivAt_of_nonneg' d j e,
          zero_sub,neg_neg]
      exact remain_bound i hx
    intro y hy t ht l v hv
    rw [indicator_of_mem hy]
    have w := (mem_Ioi.mp hy).le
    obtain ⟨a,b⟩ := barriers ht hv w
    exact force_tail (by linarith) (by linarith) a b

private theorem force_eq (θ u y g : ℝ) :
        phi y*Panel.half true θ u y g = force (u-θ) y (g-θ) := by
    rw [Panel.half,Cal.test,if_pos rfl,force,phi_tilt]
    ring

private theorem axis {t : Edges} {l : Bool} {u w b c : ℝ}
        (ht : Panel.Starting t) (h : firstIntegral t l u w)
        (p : Paid (u-phaseAt t l) (Ioi 0) b)
        (q : Paid (-(u-phaseAt t l)) (Ioi 0) c) :
        |w-fixedGrad (u-phaseAt t l)| ≤ b+c := by
    let x := u-phaseAt t l
    obtain ⟨f,hf,pf,kf,mf⟩ := p
    obtain ⟨r,hr,pr,kr,mr⟩ := q
    let J := fun y => (f y+r (-y))/phi y
    let F := fun y => Panel.half true 0 x y (receiver y)
    have j : (fun y => phi y * J y) = fun y => f y + r (-y) := by
        funext y
        exact mul_div_cancel₀ _ (phi_pos _).ne'
    have ij : Integrable J noise := by
        have k : Integrable (fun y => phi y * J y) volume := by
            rw [j]
            exact hf.add hr.comp_neg
        rw [noise,ProbabilityTheory.gaussianReal_of_var_ne_zero _ one_ne_zero,
            integrable_withDensity_iff_integrable_smul'
              (ProbabilityTheory.measurable_gaussianPDF _ _)
              (.of_forall fun _ => ProbabilityTheory.gaussianPDF_lt_top)]
        simpa only [ProbabilityTheory.toReal_gaussianPDF,smul_eq_mul] using k
    have cost : (∫ y, J y ∂noise) ≤ b+c := by
        rw [Lateral.Budget.normal,j,integral_add hf hr.comp_neg,integral_neg_eq_self]
        exact add_le_add kf kr
    have iF : Integrable F noise := by
        simpa only [zero_add] using half_integrable receiver_moderate true 0 x
    have point (y : ℝ) (hy : y ≠ 0) (v : Reading) (hv : Panel.Start t (obs t l y) v) :
            |Panel.half true (phaseAt t l) u y (orient l v.g) - F y| ≤ J y := by
        apply le_of_mul_le_mul_left _ (phi_pos y)
        rw [← abs_of_pos (phi_pos y),← abs_mul,abs_of_pos (phi_pos y),mul_sub]
        change |phi y * Panel.half true (phaseAt t l) u y (orient l v.g) -
            phi y * Panel.half true 0 x y (receiver y)| ≤ phi y * J y
        rw [force_eq,force_eq,sub_zero,sub_zero,phaseAt,orient_sub]
        change |force x y (observed t l v) - force x y (receiver y)| ≤ _
        rw [show phi y * J y = f y + r (-y) from congrFun j y]
        rcases lt_or_gt_of_ne hy with hy|hy
        · have hh : Panel.Start t (obs t (!l) (-y)) v := by
              rw [show obs t (!l) (-y) = obs t l y by cases l <;> simp [obs,orient]]
              exact hv
          have e := mr (-y) (neg_pos.mpr hy) t ht (!l) v hh
          rw [receiver_neg,show observed t (!l) v = -observed t l v by
              cases l <;> simp [observed,orient]] at e
          rw [force_neg _ y (-observed t l v),force_neg _ y (-receiver y),
              neg_neg,neg_neg,neg_neg,neg_sub_neg,abs_sub_comm] at e
          exact e.trans (le_add_of_nonneg_left (pf _))
        exact (mf y hy t ht l v hv).trans (le_add_of_nonneg_right (pr _))
    have bound (a : ℝ) (ha : |a| = 1) : a*w ≤ a*fixedGrad x+(b+c) := by
        have en : ∀ᵐ y ∂noise, y ≠ 0 := by
            haveI : NoAtoms noise := ProbabilityTheory.noAtoms_gaussianReal one_ne_zero
            rw [ae_iff]
            simp
        have z := (h a).bound ((iF.const_mul a).add ij)
        simp only [Pi.add_apply] at z
        rw [integral_add (iF.const_mul a) ij,integral_const_mul] at z
        refine le_trans (z ?_) (add_le_add le_rfl cost)
        filter_upwards [en] with y hy
        rintro _ ⟨_,⟨v,hv,rfl⟩,rfl⟩
        rw [← sub_le_iff_le_add',← mul_sub]
        exact (le_abs_self _).trans (by rw [abs_mul,ha,one_mul]; exact point y hy v hv)
    change |w - fixedGrad x| ≤ b+c
    rw [abs_le]
    constructor <;> linarith only [bound 1 abs_one,bound (-1) (by norm_num)]

private def stopY : ℤ := 45629732552704

private def worksOn (i : Index) (qs : List Tile) (U : Iv) :=
    totalCost U qs + totalCost ((pt 0).minus U) qs + 2*endCap i ≤ (lim i).price

private theorem on_interval {t : Edges} {l : Bool} {u w : ℝ} {i : Index}
        (ht : Panel.Starting t) (h : firstIntegral t l u w)
        (x : (domain i).Has (u-phaseAt t l)) {qs : List Tile}
        (v : validGrid stopY 0 qs = true) {U : Iv} (e : U.Has (u-phaseAt t l))
        (k : worksOn i qs U) :
        |w-fixedGrad (u-phaseAt t l)| ≤ direct i := by
    have key {y : ℝ} {W : Iv} (hy : W.Has y) (p : |y| = |u-phaseAt t l|) :
            Paid y (Ioi 0) (val (totalCost W qs)+val (endCap i)) := by
        have a := (grid_paid v hy).2
        rw [val_zero,show val stopY = 41.5 by norm_num [stopY,val]] at a
        have d : threshold i ≤ 41.5-y :=
            (cutoff i x).2.trans (sub_le_sub_left ((le_abs_self y).trans_eq p) _)
        have j := a.join (tail_paid i d)
        rw [Ioc_union_Ioi_eq_Ioi (by norm_num : (0:ℝ) ≤ 41.5)] at j
        exact j
    have q := Box.zero.sub e
    rw [zero_sub] at q
    apply (axis ht h (key e rfl) (key q (abs_neg _))).trans
    have j := (val_le k).trans (price_le i)
    rw [val_add,val_add,SideCheck.val_zmul] at j
    push_cast at j
    linarith only [j]

/- Observation cells. Each row contains the normalizing band, the local
observation and receiver enclosures, and the price of the receiver error.
The mesh is 1/16 up to 31 and 1/36 thereafter, with endpoints rounded
down at the common scale. The checks include both ends of every join. -/

set_option maxHeartbeats 0

private def block0 : List Tile := [
    ⟨0,⟨⟨0,68719476736⟩,⟨-930170930,930176690⟩⟩,304807⟩,
    ⟨0,⟨⟨68719476736,137438953472⟩,⟨-1239477170,1239482930⟩⟩,306371⟩,
    ⟨0,⟨⟨137438953472,206158430208⟩,⟨-1553351090,1553356850⟩⟩,308204⟩,
    ⟨0,⟨⟨206158430208,274877906944⟩,⟨-1871844530,1871856050⟩⟩,310205⟩,
    ⟨0,⟨⟨274877906944,343597383680⟩,⟨-2195003570,2195026610⟩⟩,312307⟩,
    ⟨0,⟨⟨343597383680,412316860416⟩,⟨-2522891570,2522926130⟩⟩,314518⟩,
    ⟨0,⟨⟨412316860416,481036337152⟩,⟨-2855548850,2855606450⟩⟩,316844⟩,
    ⟨0,⟨⟨481036337152,549755813888⟩,⟨-3193033010,3193119410⟩⟩,319290⟩,
    ⟨0,⟨⟨549755813888,618475290624⟩,⟨-3535390130,3535522610⟩⟩,321868⟩,
    ⟨0,⟨⟨618475290624,687194767360⟩,⟨-3882677810,3882873650⟩⟩,324589⟩,
    ⟨0,⟨⟨687194767360,755914244096⟩,⟨-4234947890,4235241650⟩⟩,327463⟩,
    ⟨0,⟨⟨755914244096,824633720832⟩,⟨-4592246450,4592684210⟩⟩,330509⟩,
    ⟨0,⟨⟨824633720832,893353197568⟩,⟨-4954619570,4955281970⟩⟩,333741⟩,
    ⟨0,⟨⟨893353197568,962072674304⟩,⟨-5322107570,5323098290⟩⟩,337181⟩,
    ⟨0,⟨⟨962072674304,1030792151040⟩,⟨-5694756530,5696242610⟩⟩,340854⟩,
    ⟨0,⟨⟨1030792151040,1099511627776⟩,⟨-6072583730,6074818610⟩⟩,344785⟩,
    ⟨0,⟨⟨1099511627776,1168231104512⟩,⟨-6455606450,6458958770⟩⟩,349008⟩,
    ⟨0,⟨⟨1168231104512,1236950581248⟩,⟨-6843807410,6848841650⟩⟩,353561⟩,
    ⟨0,⟨⟨1236950581248,1305670057984⟩,⟨-7237152050,7244709170⟩⟩,358486⟩,
    ⟨0,⟨⟨1305670057984,1374389534720⟩,⟨-7635536690,7646878130⟩⟩,363638⟩,
    ⟨0,⟨⟨1374389534720,1443109011456⟩,⟨-8038794290,8055815090⟩⟩,368889⟩,
    ⟨0,⟨⟨1443109011456,1511828488192⟩,⟨-8446619570,8472182450⟩⟩,374258⟩,
    ⟨0,⟨⟨1511828488192,1580547964928⟩,⟨-8858545970,8896930610⟩⟩,379747⟩]

private def block1 : List Tile := [
    ⟨0,⟨⟨1580547964928,1649267441664⟩,⟨-9273836210,9331470770⟩⟩,385364⟩,
    ⟨0,⟨⟨1649267441664,1717986918400⟩,⟨-9691338290,9777888050⟩⟩,391122⟩,
    ⟨0,⟨⟨1717986918400,1786706395136⟩,⟨-10109301170,10239275570⟩⟩,397036⟩,
    ⟨0,⟨⟨1786706395136,1855425871872⟩,⟨-10525057970,10720241330⟩⟩,403122⟩,
    ⟨0,⟨⟨1855425871872,1924145348608⟩,⟨-10934536370,11227680050⟩⟩,409420⟩,
    ⟨0,⟨⟨1924145348608,1992864825344⟩,⟨-11331613490,11771896370⟩⟩,415963⟩,
    ⟨0,⟨⟨1992864825344,2061584302080⟩,⟨-11707015730,12368304050⟩⟩,422835⟩,
    ⟨0,⟨⟨2061584302080,2130303778816⟩,⟨-12046763570,13040035250⟩⟩,430123⟩,
    ⟨0,⟨⟨2130303778816,2199023255552⟩,⟨-12329775410,13821742130⟩⟩,437986⟩,
    ⟨0,⟨⟨2199023255552,2267742732288⟩,⟨-12524302130,14765391410⟩⟩,446646⟩,
    ⟨0,⟨⟨2267742732288,2336462209024⟩,⟨-12582529970,15948933170⟩⟩,456430⟩,
    ⟨0,⟨⟨2336462209024,2405181685760⟩,⟨-12432493490,17489243570⟩⟩,467844⟩,
    ⟨0,⟨⟨2405181685760,2473901162496⟩,⟨-11965881650,19561576370⟩⟩,481630⟩,
    ⟨0,⟨⟨2473901162496,2542620639232⟩,⟨-11019807410,22428604850⟩⟩,498926⟩,
    ⟨0,⟨⟨2542620639232,2611340115968⟩,⟨-9349401650,26483771570⟩⟩,521421⟩,
    ⟨0,⟨⟨2611340115968,2680059592704⟩,⟨-6586842290,32315725490⟩⟩,551625⟩,
    ⟨0,⟨⟨2680059592704,2748779069440⟩,⟨-2180200370,40803776690⟩⟩,593323⟩,
    ⟨0,⟨⟨2748779069440,2817498546176⟩,⟨4569586510,53258089010⟩⟩,652143⟩,
    ⟨0,⟨⟨2817498546176,2886218022912⟩,⟨14849158990,71623290290⟩⟩,736416⟩,
    ⟨0,⟨⟨2886218022912,2954937499648⟩,⟨30488687950,98769012530⟩⟩,858388⟩,
    ⟨0,⟨⟨2954937499648,3023656976384⟩,⟨54111185230,138892752050⟩⟩,1035840⟩,
    ⟨0,⟨⟨3023656976384,3092376453120⟩,⟨89565425230,198052790450⟩⟩,1294059⟩,
    ⟨0,⟨⟨3092376453120,3161095929856⟩,⟨142430077390,284816960690⟩⟩,1667926⟩]

private def block2 : List Tile := [
    ⟨0,⟨⟨3161095929856,3229815406592⟩,⟨220642490830,410929361330⟩⟩,2203098⟩,
    ⟨0,⟨⟨3229815406592,3298534883328⟩,⟨335179704910,591722519090⟩⟩,2954395⟩,
    ⟨0,⟨⟨3298534883328,3367254360064⟩,⟨500568704590,845705842610⟩⟩,3977184⟩,
    ⟨0,⟨⟨3367254360064,3435973836800⟩,⟨734733135310,1192406077490⟩⟩,5306507⟩,
    ⟨0,⟨⟨3435973836800,3504693313536⟩,⟨1057325604430,1647449055410⟩⟩,6919578⟩,
    ⟨0,⟨⟨3504693313536,3573412790272⟩,⟨1485497928910,2214770405810⟩⟩,8688092⟩,
    ⟨0,⟨⟨3573412790272,3642132267008⟩,⟨2026664127310,2878350583730⟩⟩,10349556⟩,
    ⟨0,⟨⟨3642132267008,3710851743744⟩,⟨2669957602510,3598914142130⟩⟩,11546732⟩,
    ⟨1,⟨⟨-3476663264644,-3407943787908⟩,⟨-3798201075890,-2858701126990⟩⟩,11673897⟩,
    ⟨1,⟨⟨-3407943787908,-3339224311172⟩,⟨-3071072885810,-2192992646350⟩⟩,10704582⟩,
    ⟨1,⟨⟨-3339224311172,-3270504834436⟩,⟨-2386804999730,-1622419954510⟩⟩,9168336⟩,
    ⟨1,⟨⟨-3270504834436,-3201785357700⟩,⟨-1790304491570,-1163982493390⟩⟩,7424878⟩,
    ⟨1,⟨⟨-3201785357700,-3133065880964⟩,⟨-1303985957810,-814422988750⟩⟩,5770226⟩,
    ⟨1,⟨⟨-3133065880964,-3064346404228⟩,⟨-928647999410,-558405653710⟩⟩,4370048⟩,
    ⟨1,⟨⟨-3064346404228,-2995626927492⟩,⟨-651004346930,-376409796430⟩⟩,3273285⟩,
    ⟨1,⟨⟨-2995626927492,-2926907450756⟩,⟨-451977419570,-249791293390⟩⟩,2457904⟩,
    ⟨1,⟨⟨-2926907450756,-2858187974020⟩,⟨-312464684210,-163045445710⟩⟩,1872459⟩,
    ⟨1,⟨⟨-2858187974020,-2789468497284⟩,⟨-216166078130,-104271315790⟩⟩,1461434⟩,
    ⟨1,⟨⟨-2789468497284,-2720749020548⟩,⟨-150370479410,-64777737550⟩⟩,1176712⟩,
    ⟨1,⟨⟨-2720749020548,-2652029543812⟩,⟨-105698378930,-38417074510⟩⟩,980786⟩,
    ⟨1,⟨⟨-2652029543812,-2583310067076⟩,⟨-75468228530,-20930440270⟩⟩,846099⟩,
    ⟨1,⟨⟨-2583310067076,-2514590590340⟩,⟨-55028039090,-9407514190⟩⟩,753123⟩,
    ⟨1,⟨⟨-2514590590340,-2445871113604⟩,⟨-41187081650,-1877454670⟩⟩,688354⟩]

private def block3 : List Tile := [
    ⟨1,⟨⟨-2445871113604,-2377151636868⟩,⟨-31778392370,3056405810⟩⟩,642567⟩,
    ⟨1,⟨⟨-2377151636868,-2308432160132⟩,⟨-25339858610,6210161330⟩⟩,609520⟩,
    ⟨1,⟨⟨-2308432160132,-2239712683396⟩,⟨-20889198770,8150820530⟩⟩,585027⟩,
    ⟨1,⟨⟨-2239712683396,-2170993206660⟩,⟨-17768344370,9286957490⟩⟩,566273⟩,
    ⟨1,⟨⟨-2170993206660,-2102273729924⟩,⟨-15537254450,9890628530⟩⟩,551393⟩,
    ⟨1,⟨⟨-2102273729924,-2033554253188⟩,⟨-13902036530,10142830130⟩⟩,539133⟩,
    ⟨1,⟨⟨-2033554253188,-1964834776452⟩,⟨-12666551090,10163905970⟩⟩,528654⟩,
    ⟨1,⟨⟨-1964834776452,-1896115299716⟩,⟨-11699936690,10033827890⟩⟩,519406⟩,
    ⟨1,⟨⟨-1896115299716,-1827395822980⟩,⟨-10914935090,9805720370⟩⟩,511020⟩,
    ⟨1,⟨⟨-1827395822980,-1758676346244⟩,⟨-10253341490,9514863410⟩⟩,503246⟩,
    ⟨1,⟨⟨-1758676346244,-1689956869508⟩,⟨-9676321970,9184654130⟩⟩,495922⟩,
    ⟨1,⟨⟨-1689956869508,-1621237392772⟩,⟨-9157979570,8830621490⟩⟩,488923⟩,
    ⟨1,⟨⟨-1621237392772,-1552517916036⟩,⟨-8681011250,8463047090⟩⟩,482194⟩,
    ⟨1,⟨⟨-1552517916036,-1483798439300⟩,⟨-8233856690,8088727730⟩⟩,475671⟩,
    ⟨1,⟨⟨-1483798439300,-1415078962564⟩,⟨-7808791730,7712150450⟩⟩,469330⟩,
    ⟨1,⟨⟨-1415078962564,-1346359485828⟩,⟨-7400620850,7336270130⟩⟩,463138⟩,
    ⟨1,⟨⟨-1346359485828,-1277640009092⟩,⟨-7005865010,6963010610⟩⟩,457082⟩,
    ⟨1,⟨⟨-1277640009092,-1208920532356⟩,⟨-6622174130,6593633330⟩⟩,451146⟩,
    ⟨1,⟨⟨-1208920532356,-1140201055620⟩,⟨-6247941170,6228938930⟩⟩,445440⟩,
    ⟨1,⟨⟨-1140201055620,-1071481578884⟩,⟨-5882083250,5869422770⟩⟩,440165⟩,
    ⟨1,⟨⟨-1071481578884,-1002762102148⟩,⟨-5523840050,5515407410⟩⟩,435266⟩,
    ⟨1,⟨⟨-1002762102148,-934042625412⟩,⟨-5172675890,5167059890⟩⟩,430714⟩,
    ⟨1,⟨⟨-934042625412,-865323148676⟩,⟨-4828210610,4824466610⟩⟩,426460⟩]

private def block4 : List Tile := [
    ⟨1,⟨⟨-865323148676,-796603671940⟩,⟨-4490156210,4487667890⟩⟩,422475⟩,
    ⟨1,⟨⟨-796603671940,-727884195204⟩,⟨-4158305330,4156646450⟩⟩,418730⟩,
    ⟨1,⟨⟨-727884195204,-659164718468⟩,⟨-3832485170,3831379250⟩⟩,415201⟩,
    ⟨1,⟨⟨-659164718468,-590445241732⟩,⟨-3512557490,3511820210⟩⟩,411870⟩,
    ⟨1,⟨⟨-590445241732,-521725764996⟩,⟨-3198401330,3197911730⟩⟩,408714⟩,
    ⟨1,⟨⟨-521725764996,-453006288260⟩,⟨-2889907250,2889584690⟩⟩,405725⟩,
    ⟨1,⟨⟨-453006288260,-384286811524⟩,⟨-2586988850,2586769970⟩⟩,402890⟩,
    ⟨1,⟨⟨-384286811524,-315567334788⟩,⟨-2289553970,2289409970⟩⟩,400195⟩,
    ⟨1,⟨⟨-315567334788,-246847858052⟩,⟨-1997516210,1997418290⟩⟩,397634⟩,
    ⟨1,⟨⟨-246847858052,-178128381316⟩,⟨-1710794930,1710731570⟩⟩,395199⟩,
    ⟨1,⟨⟨-178128381316,-109408904580⟩,⟨-1429321010,1429274930⟩⟩,392884⟩,
    ⟨1,⟨⟨-109408904580,-40689427844⟩,⟨-1153008050,1152979250⟩⟩,390751⟩,
    ⟨1,⟨⟨-40689427844,28030048892⟩,⟨-881786930,881769650⟩⟩,389176⟩,
    ⟨1,⟨⟨28030048892,96749525628⟩,⟨-1102654130,1102642610⟩⟩,390389⟩,
    ⟨1,⟨⟨96749525628,165469002364⟩,⟨-1378010930,1378005170⟩⟩,392469⟩,
    ⟨1,⟨⟨165469002364,234188479100⟩,⟨-1658517170,1658511410⟩⟩,394874⟩,
    ⟨1,⟨⟨234188479100,302907955836⟩,⟨-1944241970,1944241970⟩⟩,397504⟩,
    ⟨1,⟨⟨302907955836,371627432572⟩,⟨-2235265970,2235265970⟩⟩,400267⟩,
    ⟨1,⟨⟨371627432572,440346909308⟩,⟨-2531658290,2531658290⟩⟩,403166⟩,
    ⟨1,⟨⟨440346909308,509066386044⟩,⟨-2833493810,2833499570⟩⟩,406214⟩,
    ⟨1,⟨⟨509066386044,577785862780⟩,⟨-3140853170,3140858930⟩⟩,409419⟩,
    ⟨1,⟨⟨577785862780,646505339516⟩,⟨-3453811250,3453822770⟩⟩,412794⟩,
    ⟨1,⟨⟨646505339516,715224816252⟩,⟨-3772448690,3772465970⟩⟩,416353⟩]

private def block5 : List Tile := [
    ⟨1,⟨⟨715224816252,783944292988⟩,⟨-4096840370,4096863410⟩⟩,420112⟩,
    ⟨1,⟨⟨783944292988,852663769724⟩,⟨-4427072690,4427107250⟩⟩,424091⟩,
    ⟨1,⟨⟨852663769724,921383246460⟩,⟨-4763214770,4763272370⟩⟩,428314⟩,
    ⟨1,⟨⟨921383246460,990102723196⟩,⟨-5105364530,5105450930⟩⟩,432808⟩,
    ⟨1,⟨⟨990102723196,1058822199932⟩,⟨-5453591090,5453723570⟩⟩,437601⟩,
    ⟨1,⟨⟨1058822199932,1127541676668⟩,⟨-5807980850,5808182450⟩⟩,442732⟩,
    ⟨1,⟨⟨1127541676668,1196261153404⟩,⟨-6168614450,6168925490⟩⟩,448242⟩,
    ⟨1,⟨⟨1196261153404,1264980630140⟩,⟨-6535572530,6536039090⟩⟩,454182⟩,
    ⟨1,⟨⟨1264980630140,1333700106876⟩,⟨-6908935730,6909638450⟩⟩,460608⟩,
    ⟨1,⟨⟨1333700106876,1402419583612⟩,⟨-7288767410,7289844530⟩⟩,467364⟩,
    ⟨1,⟨⟨1402419583612,1471139060348⟩,⟨-7675148210,7676772530⟩⟩,474274⟩,
    ⟨1,⟨⟨1471139060348,1539858537084⟩,⟨-8068118450,8070589490⟩⟩,481344⟩,
    ⟨1,⟨⟨1539858537084,1608578013820⟩,⟨-8467718450,8471479730⟩⟩,488580⟩,
    ⟨1,⟨⟨1608578013820,1677297490556⟩,⟨-8873965490,8879673650⟩⟩,495983⟩,
    ⟨1,⟨⟨1677297490556,1746016967292⟩,⟨-9286813490,9295488050⟩⟩,503568⟩,
    ⟨1,⟨⟨1746016967292,1814736444028⟩,⟨-9706170290,9719349170⟩⟩,511327⟩,
    ⟨1,⟨⟨1814736444028,1883455920764⟩,⟨-10131822770,10151844530⟩⟩,519280⟩,
    ⟨1,⟨⟨1883455920764,1952175397500⟩,⟨-10563425330,10593843890⟩⟩,527433⟩,
    ⟨1,⟨⟨1952175397500,2020894874236⟩,⟨-11000373170,11046585650⟩⟩,535794⟩,
    ⟨1,⟨⟨2020894874236,2089614350972⟩,⟨-11441704370,11511918770⟩⟩,544379⟩,
    ⟨1,⟨⟨2089614350972,2158333827708⟩,⟨-11885915570,11992608050⟩⟩,553211⟩,
    ⟨1,⟨⟨2158333827708,2227053304444⟩,⟨-12330656690,12492771890⟩⟩,562327⟩,
    ⟨1,⟨⟨2227053304444,2295772781180⟩,⟨-12772293170,13018636850⟩⟩,571756⟩]

private def block6 : List Tile := [
    ⟨1,⟨⟨2295772781180,2364492257916⟩,⟨-13205237810,13579591730⟩⟩,581569⟩,
    ⟨1,⟨⟨2364492257916,2433211734652⟩,⟨-13620948530,14189846450⟩⟩,591863⟩,
    ⟨1,⟨⟨2433211734652,2501931211388⟩,⟨-14006355890,14870920370⟩⟩,602762⟩,
    ⟨1,⟨⟨2501931211388,2570650688124⟩,⟨-14341507250,15655438130⟩⟩,614492⟩,
    ⟨1,⟨⟨2570650688124,2639370164860⟩,⟨-14595984050,16592883890⟩⟩,627349⟩,
    ⟨1,⟨⟨2639370164860,2708089641596⟩,⟨-14723435570,17758339250⟩⟩,641816⟩,
    ⟨1,⟨⟨2708089641596,2776809118332⟩,⟨-14653284530,19265719730⟩⟩,658616⟩,
    ⟨1,⟨⟨2776809118332,2845528595068⟩,⟨-14278066610,21287871410⟩⟩,678847⟩,
    ⟨1,⟨⟨2845528595068,2914248071804⟩,⟨-13434313010,24086943410⟩⟩,704161⟩,
    ⟨1,⟨⟨2914248071804,2982967548540⟩,⟨-11873422130,28060312370⟩⟩,737099⟩,
    ⟨1,⟨⟨2982967548540,3051687025276⟩,⟨-9217664690,33809708210⟩⟩,781491⟩,
    ⟨1,⟨⟨3051687025276,3120406502012⟩,⟨-4893730610,42244888370⟩⟩,843162⟩,
    ⟨1,⟨⟨3120406502012,3189125978748⟩,⟨1898547790,54737879090⟩⟩,930907⟩,
    ⟨1,⟨⟨3189125978748,3257845455484⟩,⟨12219932110,73350017330⟩⟩,1057946⟩,
    ⟨1,⟨⟨3257845455484,3326564932220⟩,⟨28123701070,101160201650⟩⟩,1243994⟩,
    ⟨1,⟨⟨3326564932220,3395284408956⟩,⟨52435342030,142726164530⟩⟩,1518070⟩,
    ⟨1,⟨⟨3395284408956,3464003885692⟩,⟨89346804430,204702687410⟩⟩,1922023⟩,
    ⟨1,⟨⟨3464003885692,3532723362428⟩,⟨144999325390,296602778930⟩⟩,2514318⟩,
    ⟨1,⟨⟨3532723362428,3601442839164⟩,⟨228217420750,431585095730⟩⟩,3372323⟩,
    ⟨1,⟨⟨3601442839164,3670162315900⟩,⟨351307232590,626929683890⟩⟩,4589361⟩,
    ⟨1,⟨⟨3670162315900,3738881792636⟩,⟨530642764750,903484454450⟩⟩,6258873⟩,
    ⟨1,⟨⟨3738881792636,3807601269372⟩,⟨786419873230,1282916223410⟩⟩,8435348⟩,
    ⟨1,⟨⟨3807601269372,3876320746108⟩,⟨1140506467150,1781546244530⟩⟩,11064787⟩]

private def block7 : List Tile := [
    ⟨1,⟨⟨3876320746108,3945040222844⟩,⟨1611114042190,2400873304370⟩⟩,13900134⟩,
    ⟨1,⟨⟨3945040222844,4013759699580⟩,⟨2203938305230,3118292991410⟩⟩,16462519⟩,
    ⟨1,⟨⟨4013759699580,4082479176316⟩,⟨2902370204110,3885103209650⟩⟩,18140318⟩,
    ⟨2,⟨⟨-3303845241498,-3235125764762⟩,⟨-3716941691570,-2740367652430⟩⟩,17519259⟩,
    ⟨2,⟨⟨-3235125764762,-3166406288026⟩,⟨-2954948244530,-2063843233870⟩⟩,15691869⟩,
    ⟨2,⟨⟨-3166406288026,-3097686811290⟩,⟨-2254683680690,-1498962435790⟩⟩,13120344⟩,
    ⟨2,⟨⟨-3097686811290,-3028967334554⟩,⟨-1659564599090,-1056639617230⟩⟩,10387768⟩,
    ⟨2,⟨⟨-3028967334554,-2960247857818⟩,⟨-1186476382130,-727414174030⟩⟩,7915039⟩,
    ⟨2,⟨⟨-2960247857818,-2891528381082⟩,⟨-829938096050,-491531425870⟩⟩,5899248⟩,
    ⟨2,⟨⟨-2891528381082,-2822808904346⟩,⟨-571866675890,-327128878030⟩⟩,4366941⟩,
    ⟨2,⟨⟨-2822808904346,-2754089427610⟩,⟨-390448949810,-214763483470⟩⟩,3255360⟩,
    ⟨2,⟨⟨-2754089427610,-2685369950874⟩,⟨-265495501490,-139010952910⟩⟩,2473335⟩,
    ⟨2,⟨⟨-2685369950874,-2616650474138⟩,⟨-180613388210,-88436758990⟩⟩,1933717⟩,
    ⟨2,⟨⟨-2616650474138,-2547930997402⟩,⟨-123467552690,-54915200590⟩⟩,1565524⟩,
    ⟨2,⟨⟨-2547930997402,-2479211520666⟩,⟨-85203308210,-32826049870⟩⟩,1315546⟩,
    ⟨2,⟨⟨-2479211520666,-2410492043930⟩,⟨-59652063410,-18349493710⟩⟩,1145809⟩,
    ⟨2,⟨⟨-2410492043930,-2341772567194⟩,⟨-42598840370,-8918870350⟩⟩,1029983⟩,
    ⟨2,⟨⟨-2341772567194,-2273053090458⟩,⟨-31199581490,-2822388430⟩⟩,950156⟩,
    ⟨2,⟨⟨-2273053090458,-2204333613722⟩,⟨-23550917810,1097804210⟩⟩,894268⟩,
    ⟨2,⟨⟨-2204333613722,-2135614136986⟩,⟨-18385845170,3596993330⟩⟩,854283⟩,
    ⟨2,⟨⟨-2135614136986,-2066894660250⟩,⟨-14863898930,5124562610⟩⟩,824853⟩,
    ⟨2,⟨⟨-2066894660250,-1998175183514⟩,⟨-12428824370,6015404210⟩⟩,802436⟩,
    ⟨2,⟨⟨-1998175183514,-1929455706778⟩,⟨-10712995250,6489872690⟩⟩,784692⟩]

private def block8 : List Tile := [
    ⟨2,⟨⟨-1929455706778,-1860736230042⟩,⟨-9473667890,6692837810⟩⟩,770081⟩,
    ⟨2,⟨⟨-1860736230042,-1792016753306⟩,⟨-8550645170,6719512370⟩⟩,757572⟩,
    ⟨2,⟨⟨-1792016753306,-1723297276570⟩,⟨-7838242610,6632444210⟩⟩,746505⟩,
    ⟨2,⟨⟨-1723297276570,-1654577799834⟩,⟨-7266735410,6472690610⟩⟩,736419⟩,
    ⟨2,⟨⟨-1654577799834,-1585858323098⟩,⟨-6790124210,6267208370⟩⟩,727034⟩,
    ⟨2,⟨⟨-1585858323098,-1517138846362⟩,⟨-6378042290,6033663410⟩⟩,718144⟩,
    ⟨2,⟨⟨-1517138846362,-1448419369626⟩,⟨-6010444850,5783633330⟩⟩,709620⟩,
    ⟨2,⟨⟨-1448419369626,-1379699892890⟩,⟨-5674083890,5524698290⟩⟩,701379⟩,
    ⟨2,⟨⟨-1379699892890,-1310980416154⟩,⟨-5360198450,5261800370⟩⟩,693365⟩,
    ⟨2,⟨⟨-1310980416154,-1242260939418⟩,⟨-5062970930,4998159410⟩⟩,685543⟩,
    ⟨2,⟨⟨-1242260939418,-1173541462682⟩,⟨-4778553650,4735860530⟩⟩,677879⟩,
    ⟨2,⟨⟨-1173541462682,-1104821985946⟩,⟨-4504366130,4476240050⟩⟩,670536⟩,
    ⟨2,⟨⟨-1104821985946,-1036102509210⟩,⟨-4238686130,4220156210⟩⟩,663729⟩,
    ⟨2,⟨⟨-1036102509210,-967383032474⟩,⟨-3980338610,3968133170⟩⟩,657400⟩,
    ⟨2,⟨⟨-967383032474,-898663555738⟩,⟨-3728534450,3720493490⟩⟩,651491⟩,
    ⟨2,⟨⟨-898663555738,-829944079002⟩,⟨-3482720690,3477421490⟩⟩,645945⟩,
    ⟨2,⟨⟨-829944079002,-761224602266⟩,⟨-3242494130,3239003570⟩⟩,640736⟩,
    ⟨2,⟨⟨-761224602266,-692505125530⟩,⟨-3007584050,3005280050⟩⟩,635823⟩,
    ⟨2,⟨⟨-692505125530,-623785648794⟩,⟨-2777765810,2776250930⟩⟩,631176⟩,
    ⟨2,⟨⟨-623785648794,-555066172058⟩,⟨-2552878130,2551875890⟩⟩,626771⟩,
    ⟨2,⟨⟨-555066172058,-486346695322⟩,⟨-2332777010,2332120370⟩⟩,622589⟩,
    ⟨2,⟨⟨-486346695322,-417627218586⟩,⟨-2117358770,2116921010⟩⟩,618612⟩,
    ⟨2,⟨⟨-417627218586,-348907741850⟩,⟨-1906513970,1906225970⟩⟩,614823⟩]

private def block9 : List Tile := [
    ⟨2,⟨⟨-348907741850,-280188265114⟩,⟨-1700156210,1699966130⟩⟩,611213⟩,
    ⟨2,⟨⟨-280188265114,-211468788378⟩,⟨-1498199090,1498072370⟩⟩,607771⟩,
    ⟨2,⟨⟨-211468788378,-142749311642⟩,⟨-1300561970,1300481330⟩⟩,604488⟩,
    ⟨2,⟨⟨-142749311642,-74029834906⟩,⟨-1107175730,1107118130⟩⟩,601357⟩,
    ⟨2,⟨⟨-74029834906,-5310358170⟩,⟨-917959730,917925170⟩⟩,598481⟩,
    ⟨2,⟨⟨-5310358170,63409118566⟩,⟨-889079090,889056050⟩⟩,598149⟩,
    ⟨2,⟨⟨63409118566,132128595302⟩,⟨-1077638450,1077621170⟩⟩,600887⟩,
    ⟨2,⟨⟨132128595302,200848072038⟩,⟨-1270356530,1270345010⟩⟩,604116⟩,
    ⟨2,⟨⟨200848072038,269567548774⟩,⟨-1467296690,1467290930⟩⟩,607781⟩,
    ⟨2,⟨⟨269567548774,338287025510⟩,⟨-1668539570,1668539570⟩⟩,611727⟩,
    ⟨2,⟨⟨338287025510,407006502246⟩,⟨-1874154290,1874148530⟩⟩,615855⟩,
    ⟨2,⟨⟨407006502246,475725978982⟩,⟨-2084209970,2084204210⟩⟩,620174⟩,
    ⟨2,⟨⟨475725978982,544445455718⟩,⟨-2298781490,2298775730⟩⟩,624699⟩,
    ⟨2,⟨⟨544445455718,613164932454⟩,⟨-2517937970,2517937970⟩⟩,629441⟩,
    ⟨2,⟨⟨613164932454,681884409190⟩,⟨-2741765810,2741765810⟩⟩,634422⟩,
    ⟨2,⟨⟨681884409190,750603885926⟩,⟨-2970334130,2970334130⟩⟩,639658⟩,
    ⟨2,⟨⟨750603885926,819323362662⟩,⟨-3203723570,3203723570⟩⟩,645175⟩,
    ⟨2,⟨⟨819323362662,888042839398⟩,⟨-3442014770,3442014770⟩⟩,651001⟩,
    ⟨2,⟨⟨888042839398,956762316134⟩,⟨-3685282610,3685288370⟩⟩,657167⟩,
    ⟨2,⟨⟨956762316134,1025481792870⟩,⟨-3933619250,3933619250⟩⟩,663711⟩,
    ⟨2,⟨⟨1025481792870,1094201269606⟩,⟨-4187093810,4187099570⟩⟩,670679⟩,
    ⟨2,⟨⟨1094201269606,1162920746342⟩,⟨-4445804210,4445809970⟩⟩,678120⟩,
    ⟨2,⟨⟨1162920746342,1231640223078⟩,⟨-4709825330,4709831090⟩⟩,686096⟩]

private def block10 : List Tile := [
    ⟨2,⟨⟨1231640223078,1300359699814⟩,⟨-4979249330,4979260850⟩⟩,694676⟩,
    ⟨2,⟨⟨1300359699814,1369079176550⟩,⟨-5254156850,5254179890⟩⟩,703937⟩,
    ⟨2,⟨⟨1369079176550,1437798653286⟩,⟨-5534645810,5534680370⟩⟩,713633⟩,
    ⟨2,⟨⟨1437798653286,1506518130022⟩,⟨-5820796850,5820854450⟩⟩,723562⟩,
    ⟨2,⟨⟨1506518130022,1575237606758⟩,⟨-6112707890,6112794290⟩⟩,733730⟩,
    ⟨2,⟨⟨1575237606758,1643957083494⟩,⟨-6410465330,6410597810⟩⟩,744145⟩,
    ⟨2,⟨⟨1643957083494,1712676560230⟩,⟨-6714161330,6714362930⟩⟩,754815⟩,
    ⟨2,⟨⟨1712676560230,1781396036966⟩,⟨-7023888050,7024199090⟩⟩,765744⟩,
    ⟨2,⟨⟨1781396036966,1850115513702⟩,⟨-7339737650,7340221490⟩⟩,776942⟩,
    ⟨2,⟨⟨1850115513702,1918834990438⟩,⟨-7661785010,7662533810⟩⟩,788417⟩,
    ⟨2,⟨⟨1918834990438,1987554467174⟩,⟨-7990122290,7991285810⟩⟩,800177⟩,
    ⟨2,⟨⟨1987554467174,2056273943910⟩,⟨-8324812850,8326621490⟩⟩,812227⟩,
    ⟨2,⟨⟨2056273943910,2124993420646⟩,⟨-8665920050,8668725170⟩⟩,824580⟩,
    ⟨2,⟨⟨2124993420646,2193712897382⟩,⟨-9013472690,9017821490⟩⟩,837244⟩,
    ⟨2,⟨⟨2193712897382,2262432374118⟩,⟨-9367453490,9374209970⟩⟩,850239⟩,
    ⟨2,⟨⟨2262432374118,2331151850854⟩,⟨-9727804850,9738288050⟩⟩,863569⟩,
    ⟨2,⟨⟨2331151850854,2399871327590⟩,⟨-10094353970,10110631730⟩⟩,877249⟩,
    ⟨2,⟨⟨2399871327590,2468590804326⟩,⟨-10466784050,10492053170⟩⟩,891302⟩,
    ⟨2,⟨⟨2468590804326,2537310281062⟩,⟨-10844536370,10883767730⟩⟩,905746⟩,
    ⟨2,⟨⟨2537310281062,2606029757798⟩,⟨-11226689330,11287595570⟩⟩,920630⟩,
    ⟨2,⟨⟨2606029757798,2674749234534⟩,⟨-11611739570,11706307250⟩⟩,935989⟩,
    ⟨2,⟨⟨2674749234534,2743468711270⟩,⟨-11997308210,12144136370⟩⟩,951885⟩,
    ⟨2,⟨⟨2743468711270,2812188188006⟩,⟨-12379599410,12607580210⟩⟩,968425⟩]

private def block11 : List Tile := [
    ⟨2,⟨⟨2812188188006,2880907664742⟩,⟨-12752680370,13106672690⟩⟩,985763⟩,
    ⟨2,⟨⟨2880907664742,2949627141478⟩,⟨-13107242930,13656913970⟩⟩,1004106⟩,
    ⟨2,⟨⟨2949627141478,3018346618214⟩,⟨-13428766130,14282282930⟩⟩,1023804⟩,
    ⟨2,⟨⟨3018346618214,3087066094950⟩,⟨-13694590130,15019948850⟩⟩,1045370⟩,
    ⟨2,⟨⟨3087066094950,3155785571686⟩,⟨-13869457970,15927511730⟩⟩,1069613⟩,
    ⟨2,⟨⟨3155785571686,3224505048422⟩,⟨-13898476850,17094274610⟩⟩,1097774⟩,
    ⟨2,⟨⟨3224505048422,3293224525158⟩,⟨-13696300850,18658713650⟩⟩,1131777⟩,
    ⟨2,⟨⟨3293224525158,3361944001894⟩,⟨-13130236850,20835515570⟩⟩,1174608⟩,
    ⟨2,⟨⟨3361944001894,3430663478630⟩,⟨-11994145970,23957401010⟩⟩,1230886⟩,
    ⟨2,⟨⟨3430663478630,3499382955366⟩,⟨-9967962290,28539625010⟩⟩,1307785⟩,
    ⟨2,⟨⟨3499382955366,3568102432102⟩,⟨-6555185330,35379146930⟩⟩,1416405⟩,
    ⟨2,⟨⟨3568102432102,3636821908838⟩,⟨-986584370,45706262450⟩⟩,1573897⟩,
    ⟨2,⟨⟨3636821908838,3705541385574⟩,⟨7613349070,61414341170⟩⟩,1806664⟩,
    ⟨2,⟨⟨3705541385574,3774260862310⟩,⟨21120474190,85403105330⟩⟩,2155065⟩,
    ⟨2,⟨⟨3774260862310,3842980339046⟩,⟨42248309710,122080032050⟩⟩,2680141⟩,
    ⟨2,⟨⟨3842980339046,3911699815782⟩,⟨75068651470,178065319730⟩⟩,3472725⟩,
    ⟨2,⟨⟨3911699815782,3980419292518⟩,⟨125710329550,263119328690⟩⟩,4664226⟩,
    ⟨2,⟨⟨3980419292518,4049138769254⟩,⟨203241784270,391214908850⟩⟩,6436384⟩,
    ⟨2,⟨⟨4049138769254,4117858245990⟩,⟨320724190030,581435429810⟩⟩,9021367⟩,
    ⟨2,⟨⟨4117858245990,4186577722726⟩,⟨496179342670,857902769330⟩⟩,12674177⟩,
    ⟨2,⟨⟨4186577722726,4255297199462⟩,⟨752794300750,1247251236530⟩⟩,17586721⟩,
    ⟨2,⟨⟨4255297199462,4324016676198⟩,⟨1117029018190,1771756738610⟩⟩,23713635⟩,
    ⟨2,⟨⟨4324016676198,4392736152934⟩,⟨1612763614030,2437488432050⟩⟩,30529599⟩]

private def block12 : List Tile := [
    ⟨2,⟨⟨4392736152934,4461455629670⟩,⟨2250401679310,3221321829170⟩⟩,36870610⟩,
    ⟨2,⟨⟨4461455629670,4530175106406⟩,⟨3013602986830,4066495925810⟩⟩,41141611⟩,
    ⟨3,⟨⟨-3226569014184,-3157849537448⟩,⟨-3900390001970,-2853096963790⟩⟩,39215015⟩,
    ⟨3,⟨⟨-3157849537448,-3089130060712⟩,⟨-3060652026290,-2113657188430⟩⟩,34852520⟩,
    ⟨3,⟨⟨-3089130060712,-3020410583976⟩,⟨-2295353738930,-1505844501070⟩⟩,28756221⟩,
    ⟨3,⟨⟨-3020410583976,-2951691107240⟩,⟨-1655023086770,-1039616668750⟩⟩,22411122⟩,
    ⟨3,⟨⟨-2951691107240,-2882971630504⟩,⟨-1156439122610,-700637310670⟩⟩,16822758⟩,
    ⟨3,⟨⟨-2882971630504,-2814252153768⟩,⟨-789505678130,-463673462350⟩⟩,12400612⟩,
    ⟨3,⟨⟨-2814252153768,-2745532677032⟩,⟨-530492613170,-302557069390⟩⟩,9139323⟩,
    ⟨3,⟨⟨-2745532677032,-2676813200296⟩,⟨-352974700850,-195085370830⟩⟩,6842339⟩,
    ⟨3,⟨⟨-2676813200296,-2608093723560⟩,⟨-233737741490,-124325925070⟩⟩,5271311⟩,
    ⟨3,⟨⟨-2608093723560,-2539374246824⟩,⟨-154709320370,-78154254670⟩⟩,4215683⟩,
    ⟨3,⟨⟨-2539374246824,-2470654770088⟩,⟨-102775121330,-48219574990⟩⟩,3512982⟩,
    ⟨3,⟨⟨-2470654770088,-2401935293352⟩,⟨-68820019250,-28909255630⟩⟩,3046544⟩,
    ⟨3,⟨⟨-2401935293352,-2333215816616⟩,⟨-46677467570,-16509190990⟩⟩,2736071⟩,
    ⟨3,⟨⟨-2333215816616,-2264496339880⟩,⟨-32246570930,-8585925070⟩⟩,2527637⟩,
    ⟨3,⟨⟨-2264496339880,-2195776863144⟩,⟨-22829817650,-3555210190⟩⟩,2385634⟩,
    ⟨3,⟨⟨-2195776863144,-2127057386408⟩,⟨-16665166130,-389894350⟩⟩,2286744⟩,
    ⟨3,⟨⟨-2127057386408,-2058337909672⟩,⟨-12606762290,1604327090⟩⟩,2215808⟩,
    ⟨3,⟨⟨-2058337909672,-1989618432936⟩,⟨-9911577650,2817671090⟩⟩,2163014⟩,
    ⟨3,⟨⟨-1989618432936,-1920898956200⟩,⟨-8098657970,3525033650⟩⟩,2122006⟩,
    ⟨3,⟨⟨-1920898956200,-1852179479464⟩,⟨-6857032370,3908350130⟩⟩,2088672⟩,
    ⟨3,⟨⟨-1852179479464,-1783460002728⟩,⟨-5985780530,4084704050⟩⟩,2060392⟩]

private def block13 : List Tile := [
    ⟨3,⟨⟨-1783460002728,-1714740525992⟩,⟨-5355123890,4129436210⟩⟩,2035437⟩,
    ⟨3,⟨⟨-1714740525992,-1646021049256⟩,⟨-4881260210,4090988210⟩⟩,2012714⟩,
    ⟨3,⟨⟨-1646021049256,-1577301572520⟩,⟨-4510057010,4000504370⟩⟩,1991517⟩,
    ⟨3,⟨⟨-1577301572520,-1508582095784⟩,⟨-4206551090,3877989170⟩⟩,1971373⟩,
    ⟨3,⟨⟨-1508582095784,-1439862619048⟩,⟨-3948163250,3736293170⟩⟩,1951993⟩,
    ⟨3,⟨⟨-1439862619048,-1371143142312⟩,⟨-3720274610,3583647410⟩⟩,1933181⟩,
    ⟨3,⟨⟨-1371143142312,-1302423665576⟩,⟨-3513444530,3425328050⟩⟩,1914806⟩,
    ⟨3,⟨⟨-1302423665576,-1233704188840⟩,⟨-3321532850,3264704690⟩⟩,1896795⟩,
    ⟨3,⟨⟨-1233704188840,-1164984712104⟩,⟨-3140570930,3103920050⟩⟩,1879091⟩,
    ⟨3,⟨⟨-1164984712104,-1096265235368⟩,⟨-2967966770,2944321970⟩⟩,1861942⟩,
    ⟨3,⟨⟨-1096265235368,-1027545758632⟩,⟨-2802015410,2786762930⟩⟩,1845977⟩,
    ⟨3,⟨⟨-1027545758632,-958826281896⟩,⟨-2641605170,2631767090⟩⟩,1831067⟩,
    ⟨3,⟨⟨-958826281896,-890106805160⟩,⟨-2485993010,2479645490⟩⟩,1817102⟩,
    ⟨3,⟨⟨-890106805160,-821387328424⟩,⟨-2334666290,2330570930⟩⟩,1803973⟩,
    ⟨3,⟨⟨-821387328424,-752667851688⟩,⟨-2187290930,2184647090⟩⟩,1791579⟩,
    ⟨3,⟨⟨-752667851688,-683948374952⟩,⟨-2043613490,2041908530⟩⟩,1779858⟩,
    ⟨3,⟨⟨-683948374952,-615228898216⟩,⟨-1903455410,1902355250⟩⟩,1768736⟩,
    ⟨3,⟨⟨-615228898216,-546509421480⟩,⟨-1766684210,1765975730⟩⟩,1758162⟩,
    ⟨3,⟨⟨-546509421480,-477789944744⟩,⟨-1633190450,1632729650⟩⟩,1748086⟩,
    ⟨3,⟨⟨-477789944744,-409070468008⟩,⟨-1502881970,1502582450⟩⟩,1738470⟩,
    ⟨3,⟨⟨-409070468008,-340350991272⟩,⟨-1375678130,1375488050⟩⟩,1729281⟩,
    ⟨3,⟨⟨-340350991272,-271631514536⟩,⟨-1251515570,1251388850⟩⟩,1720494⟩,
    ⟨3,⟨⟨-271631514536,-202912037800⟩,⟨-1130325170,1130244530⟩⟩,1712084⟩]

private def block14 : List Tile := [
    ⟨3,⟨⟨-202912037800,-134192561064⟩,⟨-1012049330,1011997490⟩⟩,1704033⟩,
    ⟨3,⟨⟨-134192561064,-65473084328⟩,⟨-896624690,896595890⟩⟩,1696326⟩,
    ⟨3,⟨⟨-65473084328,3246392408⟩,⟨-784010930,783987890⟩⟩,1689191⟩,
    ⟨3,⟨⟨3246392408,71965869144⟩,⟨-794528690,794511410⟩⟩,1689709⟩,
    ⟨3,⟨⟨71965869144,140685345880⟩,⟨-907395890,907384370⟩⟩,1697061⟩,
    ⟨3,⟨⟨140685345880,209404822616⟩,⟨-1023068210,1023062450⟩⟩,1705101⟩,
    ⟨3,⟨⟨209404822616,278124299352⟩,⟨-1141597490,1141591730⟩⟩,1713849⟩,
    ⟨3,⟨⟨278124299352,346843776088⟩,⟨-1263035570,1263029810⟩⟩,1723206⟩,
    ⟨3,⟨⟨346843776088,415563252824⟩,⟨-1387434290,1387434290⟩⟩,1732970⟩,
    ⟨3,⟨⟨415563252824,484282729560⟩,⟨-1514857010,1514851250⟩⟩,1743165⟩,
    ⟨3,⟨⟨484282729560,553002206296⟩,⟨-1645349810,1645349810⟩⟩,1753816⟩,
    ⟨3,⟨⟨553002206296,621721683032⟩,⟨-1778981810,1778981810⟩⟩,1764960⟩,
    ⟨3,⟨⟨621721683032,690441159768⟩,⟨-1915804850,1915804850⟩⟩,1776636⟩,
    ⟨3,⟨⟨690441159768,759160636504⟩,⟨-2055876530,2055876530⟩⟩,1788890⟩,
    ⟨3,⟨⟨759160636504,827880113240⟩,⟨-2199260210,2199254450⟩⟩,1801783⟩,
    ⟨3,⟨⟨827880113240,896599589976⟩,⟨-2346013490,2346013490⟩⟩,1815374⟩,
    ⟨3,⟨⟨896599589976,965319066712⟩,⟨-2496199730,2496199730⟩⟩,1829742⟩,
    ⟨3,⟨⟨965319066712,1034038543448⟩,⟨-2649888050,2649888050⟩⟩,1844976⟩,
    ⟨3,⟨⟨1034038543448,1102758020184⟩,⟨-2807141810,2807136050⟩⟩,1861177⟩,
    ⟨3,⟨⟨1102758020184,1171477496920⟩,⟨-2968018610,2968018610⟩⟩,1878466⟩,
    ⟨3,⟨⟨1171477496920,1240196973656⟩,⟨-3132587570,3132587570⟩⟩,1896987⟩,
    ⟨3,⟨⟨1240196973656,1308916450392⟩,⟨-3300923570,3300923570⟩⟩,1916903⟩,
    ⟨3,⟨⟨1308916450392,1377635927128⟩,⟨-3473089970,3473089970⟩⟩,1938407⟩]

private def block15 : List Tile := [
    ⟨3,⟨⟨1377635927128,1446355403864⟩,⟨-3649155890,3649155890⟩⟩,1961212⟩,
    ⟨3,⟨⟨1446355403864,1515074880600⟩,⟨-3829190450,3829190450⟩⟩,1984578⟩,
    ⟨3,⟨⟨1515074880600,1583794357336⟩,⟨-4013274290,4013274290⟩⟩,2008508⟩,
    ⟨3,⟨⟨1583794357336,1652513834072⟩,⟨-4201476530,4201476530⟩⟩,2033016⟩,
    ⟨3,⟨⟨1652513834072,1721233310808⟩,⟨-4393872050,4393872050⟩⟩,2058120⟩,
    ⟨3,⟨⟨1721233310808,1789952787544⟩,⟨-4590529970,4590535730⟩⟩,2083838⟩,
    ⟨3,⟨⟨1789952787544,1858672264280⟩,⟨-4791536690,4791542450⟩⟩,2110188⟩,
    ⟨3,⟨⟨1858672264280,1927391741016⟩,⟨-4996967090,4996972850⟩⟩,2137186⟩,
    ⟨3,⟨⟨1927391741016,1996111217752⟩,⟨-5206901810,5206913330⟩⟩,2164855⟩,
    ⟨3,⟨⟨1996111217752,2064830694488⟩,⟨-5421421490,5421438770⟩⟩,2193210⟩,
    ⟨3,⟨⟨2064830694488,2133550171224⟩,⟨-5640606770,5640635570⟩⟩,2222275⟩,
    ⟨3,⟨⟨2133550171224,2202269647960⟩,⟨-5864538290,5864584370⟩⟩,2252070⟩,
    ⟨3,⟨⟨2202269647960,2270989124696⟩,⟨-6093302450,6093377330⟩⟩,2282616⟩,
    ⟨3,⟨⟨2270989124696,2339708601432⟩,⟨-6326985650,6327106610⟩⟩,2313937⟩,
    ⟨3,⟨⟨2339708601432,2408428078168⟩,⟨-6565668530,6565858610⟩⟩,2346056⟩,
    ⟨3,⟨⟨2408428078168,2477147554904⟩,⟨-6809437490,6809742770⟩⟩,2378997⟩,
    ⟨3,⟨⟨2477147554904,2545867031640⟩,⟨-7058367410,7058857010⟩⟩,2412791⟩,
    ⟨3,⟨⟨2545867031640,2614586508376⟩,⟨-7312544690,7313328050⟩⟩,2447461⟩,
    ⟨3,⟨⟨2614586508376,2683305985112⟩,⟨-7572032690,7573288370⟩⟩,2483041⟩,
    ⟨3,⟨⟨2683305985112,2752025461848⟩,⟨-7836883250,7838893490⟩⟩,2519575⟩,
    ⟨3,⟨⟨2752025461848,2820744938584⟩,⟨-8107142450,8110350770⟩⟩,2557094⟩,
    ⟨3,⟨⟨2820744938584,2889464415320⟩,⟨-8382798770,8387930930⟩⟩,2595652⟩,
    ⟨3,⟨⟨2889464415320,2958183892056⟩,⟨-8663794610,8672002610⟩⟩,2635317⟩]

private def block16 : List Tile := [
    ⟨3,⟨⟨2958183892056,3026903368792⟩,⟨-8949974450,8963095730⟩⟩,2676173⟩,
    ⟨3,⟨⟨3026903368792,3095622845528⟩,⟨-9241033010,9262005170⟩⟩,2718376⟩,
    ⟨3,⟨⟨3095622845528,3164342322264⟩,⟨-9536411570,9569940530⟩⟩,2762037⟩,
    ⟨3,⟨⟨3164342322264,3233061799000⟩,⟨-9835165490,9888762290⟩⟩,2807447⟩,
    ⟨3,⟨⟨3233061799000,3301781275736⟩,⟨-10135722290,10221402290⟩⟩,2854988⟩,
    ⟨3,⟨⟨3301781275736,3370500752472⟩,⟨-10435489970,10572468530⟩⟩,2905273⟩,
    ⟨3,⟨⟨3370500752472,3439220229208⟩,⟨-10730263730,10949258930⟩⟩,2959207⟩,
    ⟨3,⟨⟨3439220229208,3507939705944⟩,⟨-11013264050,11363379890⟩⟩,3018259⟩,
    ⟨3,⟨⟨3507939705944,3576659182680⟩,⟨-11273564210,11833315250⟩⟩,3084683⟩,
    ⟨3,⟨⟨3576659182680,3645378659416⟩,⟨-11493601970,12388521650⟩⟩,3162058⟩,
    ⟨3,⟨⟨3645378659416,3714098136152⟩,⟨-11645251250,13076023730⟩⟩,3256004⟩,
    ⟨3,⟨⟨3714098136152,3782817612888⟩,⟨-11683411250,13970891570⟩⟩,3375402⟩,
    ⟨3,⟨⟨3782817612888,3851537089624⟩,⟨-11535897650,15192990770⟩⟩,3534266⟩,
    ⟨3,⟨⟨3851537089624,3920256566360⟩,⟨-11087187890,16933731890⟩⟩,3754778⟩,
    ⟨3,⟨⟨3920256566360,3988976043096⟩,⟨-10152495410,19498648370⟩⟩,4071930⟩,
    ⟨3,⟨⟨3988976043096,4057695519832⟩,⟨-8436453170,23375209010⟩⟩,4541010⟩,
    ⟨3,⟨⟨4057695519832,4126414996568⟩,⟨-5467207730,29340328370⟩⟩,5249213⟩,
    ⟨3,⟨⟨4126414996568,4195134473304⟩,⟨-491886770,38630177330⟩⟩,6333747⟩,
    ⟨3,⟨⟨4195134473304,4263853950040⟩,⟨7371613390,53206225970⟩⟩,8009931⟩,
    ⟨3,⟨⟨4263853950040,4332573426776⟩,⟨20091692110,76167072050⟩⟩,10613472⟩,
    ⟨3,⟨⟨4332573426776,4401292903512⟩,⟨40554397390,112372876850⟩⟩,14663119⟩,
    ⟨3,⟨⟨4401292903512,4470012380248⟩,⟨73259055310,169359730610⟩⟩,20948245⟩,
    ⟨3,⟨⟨4470012380248,4538731856984⟩,⟨125193692110,258598494770⟩⟩,30639976⟩]

private def block17 : List Tile := [
    ⟨3,⟨⟨4538731856984,4607451333720⟩,⟨207027682510,397031604530⟩⟩,45402822⟩,
    ⟨3,⟨⟨4607451333720,4676170810456⟩,⟨334606907470,608475214130⟩⟩,67429946⟩,
    ⟨3,⟨⟨4676170810456,4744890287192⟩,⟨530424270670,923724207410⟩⟩,99216387⟩,
    ⟨3,⟨⟨4744890287192,4813609763928⟩,⟨824077382350,1377033557810⟩⟩,142730738⟩,
    ⟨3,⟨⟨4813609763928,4882329240664⟩,⟨1249624143310,1995914056370⟩⟩,197604403⟩,
    ⟨3,⟨⟨4882329240664,4951048717400⟩,⟨1836818789710,2783466553010⟩⟩,258499170⟩,
    ⟨3,⟨⟨4951048717400,5019768194136⟩,⟨2594687183950,3700546467890⟩⟩,313446335⟩,
    ⟨3,⟨⟨5019768194136,5088487670872⟩,⟨3492832291150,4664237293490⟩⟩,346597812⟩,
    ⟨4,⟨⟨-3175654164718,-3106934687982⟩,⟨-3805680798770,-2684340789070⟩⟩,310665000⟩,
    ⟨4,⟨⟨-3106934687982,-3038215211246⟩,⟨-2878113957170,-1911021073870⟩⟩,267304650⟩,
    ⟨4,⟨⟨-3038215211246,-2969495734510⟩,⟨-2072466570290,-1307458390990⟩⟩,213821932⟩,
    ⟨4,⟨⟨-2969495734510,-2900776257774⟩,⟨-1433089774130,-867784792270⟩⟩,163052721⟩,
    ⟨4,⟨⟨-2900776257774,-2832056781038⟩,⟨-961020933170,-563351264590⟩⟩,121769381⟩,
    ⟨4,⟨⟨-2832056781038,-2763337304302⟩,⟨-630722603570,-359908922830⟩⟩,91350254⟩,
    ⟨4,⟨⟨-2763337304302,-2694617827566⟩,⟨-408200417330,-227173582030⟩⟩,70304061⟩,
    ⟨4,⟨⟨-2694617827566,-2625898350830⟩,⟨-262068468530,-141932027470⟩⟩,56301351⟩,
    ⟨4,⟨⟨-2625898350830,-2557178874094⟩,⟨-167692199090,-87758536270⟩⟩,47193680⟩,
    ⟨4,⟨⟨-2557178874094,-2488459397358⟩,⟨-107384123570,-53569526350⟩⟩,41332974⟩,
    ⟨4,⟨⟨-2488459397358,-2419739920622⟩,⟨-69094552370,-32099541070⟩⟩,37565805⟩,
    ⟨4,⟨⟨-2419739920622,-2351020443886⟩,⟨-44872335410,-18670256590⟩⟩,35125306⟩,
    ⟨4,⟨⟨-2351020443886,-2282300967150⟩,⟨-29572836530,-10302439630⟩⟩,33516779⟩,
    ⟨4,⟨⟨-2282300967150,-2213581490414⟩,⟨-19907579570,-5111936590⟩⟩,32426861⟩,
    ⟨4,⟨⟨-2213581490414,-2144862013678⟩,⟨-13790390450,-1912268110⟩⟩,31659237⟩]

private def block18 : List Tile := [
    ⟨4,⟨⟨-2144862013678,-2076142536942⟩,⟨-9904014770,42601010⟩⟩,31091759⟩,
    ⟨4,⟨⟨-2076142536942,-2007423060206⟩,⟨-7419127730,1243382450⟩⟩,30648743⟩,
    ⟨4,⟨⟨-2007423060206,-1938703583470⟩,⟨-5814541490,1947150770⟩⟩,30283402⟩,
    ⟨4,⟨⟨-1938703583470,-1869984106734⟩,⟨-4763059250,2341244210⟩⟩,29966872⟩,
    ⟨4,⟨⟨-1869984106734,-1801264629998⟩,⟨-4059406130,2542821170⟩⟩,29681333⟩,
    ⟨4,⟨⟨-1801264629998,-1732545153262⟩,⟨-3574846130,2625114290⟩⟩,29415798⟩,
    ⟨4,⟨⟨-1732545153262,-1663825676526⟩,⟨-3228647090,2633881010⟩⟩,29163496⟩,
    ⟨4,⟨⟨-1663825676526,-1595106199790⟩,⟨-2970190130,2597702450⟩⟩,28920238⟩,
    ⟨4,⟨⟨-1595106199790,-1526386723054⟩,⟨-2767714610,2534423090⟩⟩,28683427⟩,
    ⟨4,⟨⟨-1526386723054,-1457667246318⟩,⟨-2601302450,2455188530⟩⟩,28451451⟩,
    ⟨4,⟨⟨-1457667246318,-1388947769582⟩,⟨-2458448690,2366928050⟩⟩,28223311⟩,
    ⟨4,⟨⟨-1388947769582,-1320228292846⟩,⟨-2331290930,2273967410⟩⟩,27998370⟩,
    ⟨4,⟨⟨-1320228292846,-1251508816110⟩,⟨-2214892850,2178979250⟩⟩,27776228⟩,
    ⟨4,⟨⟨-1251508816110,-1182789339374⟩,⟨-2106126770,2083633970⟩⟩,27556626⟩,
    ⟨4,⟨⟨-1182789339374,-1114069862638⟩,⟨-2003034290,1988939570⟩⟩,27340149⟩,
    ⟨4,⟨⟨-1114069862638,-1045350385902⟩,⟨-1904348210,1895518130⟩⟩,27135179⟩,
    ⟨4,⟨⟨-1045350385902,-976630909166⟩,⟨-1809273650,1803738290⟩⟩,26942773⟩,
    ⟨4,⟨⟨-976630909166,-907911432430⟩,⟨-1717286450,1713818930⟩⟩,26761476⟩,
    ⟨4,⟨⟨-907911432430,-839191955694⟩,⟨-1628041010,1625869490⟩⟩,26590048⟩,
    ⟨4,⟨⟨-839191955694,-770472478958⟩,⟨-1541312690,1539953330⟩⟩,26427422⟩,
    ⟨4,⟨⟨-770472478958,-701753002222⟩,⟨-1456940210,1456087730⟩⟩,26272710⟩,
    ⟨4,⟨⟨-701753002222,-633033525486⟩,⟨-1374808370,1374272690⟩⟩,26125145⟩,
    ⟨4,⟨⟨-633033525486,-564314048750⟩,⟨-1294819250,1294485170⟩⟩,25984066⟩]

private def block19 : List Tile := [
    ⟨4,⟨⟨-564314048750,-495594572014⟩,⟨-1216915250,1216702130⟩⟩,25848920⟩,
    ⟨4,⟨⟨-495594572014,-426875095278⟩,⟨-1141027250,1140894770⟩⟩,25719230⟩,
    ⟨4,⟨⟨-426875095278,-358155618542⟩,⟨-1067114930,1067028530⟩⟩,25594602⟩,
    ⟨4,⟨⟨-358155618542,-289436141806⟩,⟨-995120690,995068850⟩⟩,25474704⟩,
    ⟨4,⟨⟨-289436141806,-220716665070⟩,⟨-925004210,924969650⟩⟩,25359261⟩,
    ⟨4,⟨⟨-220716665070,-151997188334⟩,⟨-856730930,856707890⟩⟩,25248054⟩,
    ⟨4,⟨⟨-151997188334,-83277711598⟩,⟨-790254770,790243250⟩⟩,25140914⟩,
    ⟨4,⟨⟨-83277711598,-14558234862⟩,⟨-725546930,725535410⟩⟩,25037770⟩,
    ⟨4,⟨⟨-14558234862,54161241874⟩,⟨-698647730,698641970⟩⟩,25005313⟩,
    ⟨4,⟨⟨54161241874,122880718610⟩,⟨-762618290,762618290⟩⟩,25096737⟩,
    ⟨4,⟨⟨122880718610,191600195346⟩,⟨-828339890,828334130⟩⟩,25202856⟩,
    ⟨4,⟨⟨191600195346,260319672082⟩,⟨-895835570,895835570⟩⟩,25313919⟩,
    ⟨4,⟨⟨260319672082,329039148818⟩,⟨-965157170,965157170⟩⟩,25430091⟩,
    ⟨4,⟨⟨329039148818,397758625554⟩,⟨-1036333490,1036333490⟩⟩,25550966⟩,
    ⟨4,⟨⟨397758625554,466478102290⟩,⟨-1109399090,1109399090⟩⟩,25676527⟩,
    ⟨4,⟨⟨466478102290,535197579026⟩,⟨-1184405810,1184405810⟩⟩,25807087⟩,
    ⟨4,⟨⟨535197579026,603917055762⟩,⟨-1261382450,1261382450⟩⟩,25943013⟩,
    ⟨4,⟨⟨603917055762,672636532498⟩,⟨-1340369330,1340369330⟩⟩,26084747⟩,
    ⟨4,⟨⟨672636532498,741356009234⟩,⟨-1421412530,1421412530⟩⟩,26232811⟩,
    ⟨4,⟨⟨741356009234,810075485970⟩,⟨-1504552370,1504552370⟩⟩,26387813⟩,
    ⟨4,⟨⟨810075485970,878794962706⟩,⟨-1589834930,1589834930⟩⟩,26550475⟩,
    ⟨4,⟨⟨878794962706,947514439442⟩,⟨-1677294770,1677294770⟩⟩,26721635⟩,
    ⟨4,⟨⟨947514439442,1016233916178⟩,⟨-1766983730,1766983730⟩⟩,26902269⟩]

private def block20 : List Tile := [
    ⟨4,⟨⟨1016233916178,1084953392914⟩,⟨-1858942130,1858942130⟩⟩,27093522⟩,
    ⟨4,⟨⟨1084953392914,1153672869650⟩,⟨-1953221810,1953221810⟩⟩,27296731⟩,
    ⟨4,⟨⟨1153672869650,1222392346386⟩,⟨-2049863090,2049863090⟩⟩,27513460⟩,
    ⟨4,⟨⟨1222392346386,1291111823122⟩,⟨-2148912050,2148912050⟩⟩,27745538⟩,
    ⟨4,⟨⟨1291111823122,1359831299858⟩,⟨-2250426290,2250426290⟩⟩,27995111⟩,
    ⟨4,⟨⟨1359831299858,1428550776594⟩,⟨-2354446130,2354446130⟩⟩,28264236⟩,
    ⟨4,⟨⟨1428550776594,1497270253330⟩,⟨-2461029170,2461029170⟩⟩,28544089⟩,
    ⟨4,⟨⟨1497270253330,1565989730066⟩,⟨-2570221490,2570215730⟩⟩,28830491⟩,
    ⟨4,⟨⟨1565989730066,1634709206802⟩,⟨-2682074930,2682069170⟩⟩,29123634⟩,
    ⟨4,⟨⟨1634709206802,1703428683538⟩,⟨-2796641330,2796641330⟩⟩,29423721⟩,
    ⟨4,⟨⟨1703428683538,1772148160274⟩,⟨-2913978290,2913978290⟩⟩,29730953⟩,
    ⟨4,⟨⟨1772148160274,1840867637010⟩,⟨-3034137650,3034137650⟩⟩,30045546⟩,
    ⟨4,⟨⟨1840867637010,1909587113746⟩,⟨-3157177010,3157177010⟩⟩,30367715⟩,
    ⟨4,⟨⟨1909587113746,1978306590482⟩,⟨-3283159730,3283153970⟩⟩,30697690⟩,
    ⟨4,⟨⟨1978306590482,2047026067218⟩,⟨-3412131890,3412126130⟩⟩,31035704⟩,
    ⟨4,⟨⟨2047026067218,2115745543954⟩,⟨-3544156850,3544151090⟩⟩,31381995⟩,
    ⟨4,⟨⟨2115745543954,2184465020690⟩,⟨-3679292210,3679292210⟩⟩,31736816⟩,
    ⟨4,⟨⟨2184465020690,2253184497426⟩,⟨-3817607090,3817607090⟩⟩,32100423⟩,
    ⟨4,⟨⟨2253184497426,2321903974162⟩,⟨-3959153330,3959153330⟩⟩,32473080⟩,
    ⟨4,⟨⟨2321903974162,2390623450898⟩,⟨-4104005810,4104005810⟩⟩,32855067⟩,
    ⟨4,⟨⟨2390623450898,2459342927634⟩,⟨-4252216370,4252216370⟩⟩,33246664⟩,
    ⟨4,⟨⟨2459342927634,2528062404370⟩,⟨-4403859890,4403865650⟩⟩,33648168⟩,
    ⟨4,⟨⟨2528062404370,2596781881106⟩,⟨-4558999730,4559005490⟩⟩,34059883⟩]

private def block21 : List Tile := [
    ⟨4,⟨⟨2596781881106,2665501357842⟩,⟨-4717705010,4717710770⟩⟩,34482126⟩,
    ⟨4,⟨⟨2665501357842,2734220834578⟩,⟨-4880044850,4880050610⟩⟩,34915229⟩,
    ⟨4,⟨⟨2734220834578,2802940311314⟩,⟨-5046082610,5046094130⟩⟩,35359540⟩,
    ⟨4,⟨⟨2802940311314,2871659788050⟩,⟨-5215898930,5215916210⟩⟩,35815418⟩,
    ⟨4,⟨⟨2871659788050,2940379264786⟩,⟨-5389562930,5389591730⟩⟩,36283247⟩,
    ⟨4,⟨⟨2940379264786,3009098741522⟩,⟨-5567143730,5567189810⟩⟩,36763446⟩,
    ⟨4,⟨⟨3009098741522,3077818218258⟩,⟨-5748716210,5748796850⟩⟩,37256480⟩,
    ⟨4,⟨⟨3077818218258,3146537694994⟩,⟨-5934361010,5934493490⟩⟩,37762857⟩,
    ⟨4,⟨⟨3146537694994,3215257171730⟩,⟨-6124147250,6124366130⟩⟩,38283185⟩,
    ⟨4,⟨⟨3215257171730,3283976648466⟩,⟨-6318144050,6318506930⟩⟩,38818218⟩,
    ⟨4,⟨⟨3283976648466,3352696125202⟩,⟨-6516420530,6517025330⟩⟩,39368898⟩,
    ⟨4,⟨⟨3352696125202,3421415601938⟩,⟨-6719034290,6720036530⟩⟩,39936537⟩,
    ⟨4,⟨⟨3421415601938,3490135078674⟩,⟨-6926031410,6927690290⟩⟩,40522958⟩,
    ⟨4,⟨⟨3490135078674,3520677068334⟩,⟨-7019205170,7021520690⟩⟩,36755904⟩,
    ⟨4,⟨⟨3520677068334,3551219057994⟩,⟨-7113427250,7116330290⟩⟩,36967193⟩,
    ⟨4,⟨⟨3551219057994,3581761047655⟩,⟨-7208507570,7212136370⟩⟩,37182658⟩,
    ⟨4,⟨⟨3581761047655,3612303037315⟩,⟨-7304428850,7308973490⟩⟩,37402738⟩,
    ⟨4,⟨⟨3612303037315,3642845026976⟩,⟨-7401185330,7406876210⟩⟩,37627982⟩,
    ⟨4,⟨⟨3642845026976,3673387016636⟩,⟨-7498759730,7505879090⟩⟩,37859052⟩,
    ⟨4,⟨⟨3673387016636,3703929006297⟩,⟨-7597123250,7606028210⟩⟩,38096745⟩,
    ⟨4,⟨⟨3703929006297,3734470995957⟩,⟨-7696252850,7707398450⟩⟩,38342068⟩,
    ⟨4,⟨⟨3734470995957,3765012985618⟩,⟨-7796102450,7810041650⟩⟩,38596239⟩,
    ⟨4,⟨⟨3765012985618,3795554975278⟩,⟨-7896614450,7914061490⟩⟩,38860785⟩]

private def block22 : List Tile := [
    ⟨4,⟨⟨3795554975278,3826096964938⟩,⟨-7997731250,8019561650⟩⟩,39137551⟩,
    ⟨4,⟨⟨3826096964938,3856638954599⟩,⟨-8099354930,8126668850⟩⟩,39428826⟩,
    ⟨4,⟨⟨3856638954599,3887180944259⟩,⟨-8201381810,8235555890⟩⟩,39737450⟩,
    ⟨4,⟨⟨3887180944259,3917722933920⟩,⟨-8303662130,8346424370⟩⟩,40066915⟩,
    ⟨4,⟨⟨3917722933920,3948264923580⟩,⟨-8406023090,8459527730⟩⟩,40421541⟩,
    ⟨4,⟨⟨3948264923580,3978806913241⟩,⟨-8508234290,8575177010⟩⟩,40806657⟩,
    ⟨4,⟨⟨3978806913241,4009348902901⟩,⟨-8610007730,8693769650⟩⟩,41228838⟩,
    ⟨4,⟨⟨4009348902901,4039890892562⟩,⟨-8710986290,8815795250⟩⟩,41696247⟩,
    ⟨4,⟨⟨4039890892562,4070432882222⟩,⟨-8810714930,8941858610⟩⟩,42218955⟩,
    ⟨4,⟨⟨4070432882222,4100974871882⟩,⟨-8908623410,9072714290⟩⟩,42809395⟩,
    ⟨4,⟨⟨4100974871882,4131516861543⟩,⟨-9004003250,9209324210⟩⟩,43482965⟩,
    ⟨4,⟨⟨4131516861543,4162058851203⟩,⟨-9095950130,9352863410⟩⟩,44258698⟩,
    ⟨4,⟨⟨4162058851203,4192600840864⟩,⟨-9183352370,9504812210⟩⟩,45160140⟩,
    ⟨4,⟨⟨4192600840864,4223142830524⟩,⟨-9264787250,9667019570⟩⟩,46216395⟩,
    ⟨4,⟨⟨4223142830524,4253684820185⟩,⟨-9338503730,9841795250⟩⟩,47463466⟩,
    ⟨4,⟨⟨4253684820185,4284226809845⟩,⟨-9402278450,10032030770⟩⟩,48945870⟩,
    ⟨4,⟨⟨4284226809845,4314768799506⟩,⟨-9453358130,10241343410⟩⟩,50718662⟩,
    ⟨4,⟨⟨4314768799506,4345310789166⟩,⟨-9488263730,10474237490⟩⟩,52849934⟩,
    ⟨4,⟨⟨4345310789166,4375852778826⟩,⟨-9502657970,10736369330⟩⟩,55423869⟩,
    ⟨4,⟨⟨4375852778826,4406394768487⟩,⟨-9491109170,11034794930⟩⟩,58544570⟩,
    ⟨4,⟨⟨4406394768487,4436936758147⟩,⟨-9446809010,11378355890⟩⟩,62340773⟩,
    ⟨4,⟨⟨4436936758147,4467478747808⟩,⟨-9361255730,11778099890⟩⟩,66971611⟩,
    ⟨4,⟨⟨4467478747808,4498020737468⟩,⟨-9223776050,12247845170⟩⟩,72633821⟩]

private def block23 : List Tile := [
    ⟨4,⟨⟨4498020737468,4528562727129⟩,⟨-9021052850,12804865970⟩⟩,79570574⟩,
    ⟨4,⟨⟨4528562727129,4559104716789⟩,⟨-8736382130,13470785330⟩⟩,88082408⟩,
    ⟨4,⟨⟨4559104716789,4589646706450⟩,⟨-8348895410,14272623410⟩⟩,98540679⟩,
    ⟨4,⟨⟨4589646706450,4620188696110⟩,⟨-7832471090,15244174130⟩⟩,111404160⟩,
    ⟨4,⟨⟨4620188696110,4650730685770⟩,⟨-7154421170,16427692850⟩⟩,127239467⟩,
    ⟨4,⟨⟨4650730685770,4681272675431⟩,⟨-6273884210,17875993010⟩⟩,146746192⟩,
    ⟨4,⟨⟨4681272675431,4711814665091⟩,⟨-5139751730,19655084210⟩⟩,170787718⟩,
    ⟨4,⟨⟨4711814665091,4742356654752⟩,⟨-3688122290,21847449650⟩⟩,200429136⟩,
    ⟨4,⟨⟨4742356654752,4772898644412⟩,⟨-1839121970,24556095410⟩⟩,236983454⟩,
    ⟨4,⟨⟨4772898644412,4803440634073⟩,⟨485383630,27909648050⟩⟩,282068762⟩,
    ⟨4,⟨⟨4803440634073,4833982623733⟩,⟨3325207630,32068615730⟩⟩,337678857⟩,
    ⟨4,⟨⟨4833982623733,4864524613394⟩,⟨6906188110,37233146930⟩⟩,406260718⟩,
    ⟨4,⟨⟨4864524613394,4895066603054⟩,⟨11412944590,43652632370⟩⟩,490820538⟩,
    ⟨4,⟨⟨4895066603054,4925608592714⟩,⟨17075537230,51637495730⟩⟩,595042551⟩,
    ⟨4,⟨⟨4925608592714,4956150582375⟩,⟨24180353230,61573610930⟩⟩,723431925⟩,
    ⟨4,⟨⟨4956150582375,4986692572035⟩,⟨33083458510,73939870130⟩⟩,881482290⟩,
    ⟨4,⟨⟨4986692572035,5017234561696⟩,⟨44226904270,89329357490⟩⟩,1075868919⟩,
    ⟨4,⟨⟨5017234561696,5047776551356⟩,⟨58158414670,108474698930⟩⟩,1314666755⟩,
    ⟨4,⟨⟨5047776551356,5078318541017⟩,⟨75555060430,132277950770⟩⟩,1607588373⟩,
    ⟨4,⟨⟨5078318541017,5108860530677⟩,⟨97251269710,161845223090⟩⟩,1966231297⟩,
    ⟨4,⟨⟨5108860530677,5139402520338⟩,⟨124271544910,198525847730⟩⟩,2404314439⟩,
    ⟨4,⟨⟨5139402520338,5169944509998⟩,⟨157867822030,243955198130⟩⟩,2937868992⟩,
    ⟨4,⟨⟨5169944509998,5200486499658⟩,⟨199560827470,300098972210⟩⟩,3585328638⟩]

private def block24 : List Tile := [
    ⟨4,⟨⟨5200486499658,5231028489319⟩,⟨251183900110,369295269170⟩⟩,4367435258⟩,
    ⟨4,⟨⟨5231028489319,5261570478979⟩,⟨314926185550,454288032050⟩⟩,5306839837⟩,
    ⟨4,⟨⟨5261570478979,5292112468640⟩,⟨393369960910,558242277170⟩⟩,6427234908⟩,
    ⟨4,⟨⟨5292112468640,5322654458300⟩,⟨489513864910,684727321010⟩⟩,7751812113⟩,
    ⟨4,⟨⟨5322654458300,5353196447961⟩,⟨606770046670,837649791410⟩⟩,9300810621⟩,
    ⟨4,⟨⟨5353196447961,5383738437621⟩,⟨748918742350,1021114690610⟩⟩,11087937614⟩,
    ⟨4,⟨⟨5383738437621,5414280427282⟩,⟨919999958350,1239191712050⟩⟩,13115543121⟩,
    ⟨4,⟨⟨5414280427282,5444822416942⟩,⟨1124119681870,1495569507890⟩⟩,15368673674⟩,
    ⟨4,⟨⟨5444822416942,5475364406602⟩,⟨1365150320590,1793094791090⟩⟩,17808561314⟩,
    ⟨4,⟨⟨5475364406602,5505906396263⟩,⟨1646315884750,2133220642610⟩⟩,20366726218⟩,
    ⟨4,⟨⟨5505906396263,5536448385923⟩,⟨1969673863630,2515426594610⟩⟩,22941833945⟩,
    ⟨4,⟨⟨5536448385923,5566990375584⟩,⟨2335540291150,2936716001330⟩⟩,25400236720⟩,
    ⟨4,⟨⟨5566990375584,5597532365244⟩,⟨2741946145870,3391326201650⟩⟩,27585758853⟩,
    ⟨4,⟨⟨5597532365244,5628074354905⟩,⟨3184250365390,3870783636530⟩⟩,29335498864⟩,
    ⟨4,⟨⟨5628074354905,5658616344565⟩,⟨3655046724430,4364382672050⟩⟩,30503053861⟩,
    ⟨5,⟨⟨-3218857000759,-3188315011098⟩,⟨-4732302096050,-4014823368910⟩⟩,29952492412⟩,
    ⟨5,⟨⟨-3188315011098,-3157773021438⟩,⟨-4235812721330,-3529538259790⟩⟩,29315517077⟩,
    ⟨5,⟨⟨-3157773021438,-3127231031778⟩,⟨-3744584340530,-3065721367630⟩⟩,28039571378⟩,
    ⟨5,⟨⟨-3127231031778,-3096689042117⟩,⟨-3270383660210,-2632670634190⟩⟩,26243812568⟩,
    ⟨5,⟨⟨-3096689042117,-3066147052457⟩,⟨-2823376965170,-2237086442830⟩⟩,24081779569⟩,
    ⟨5,⟨⟨-3066147052457,-3035605062796⟩,⟨-2411349465650,-1882877973070⟩⟩,21716313252⟩,
    ⟨5,⟨⟨-3035605062796,-3005063073136⟩,⟨-2039339525810,-1571349703630⟩⟩,19297500331⟩,
    ⟨5,⟨⟨-3005063073136,-2974521083475⟩,⟨-1709680412210,-1301648100430⟩⟩,16947802546⟩]

private def block25 : List Tile := [
    ⟨5,⟨⟨-2974521083475,-2943979093815⟩,⟨-1422353687090,-1071329212750⟩⟩,14755479580⟩,
    ⟨5,⟨⟨-2943979093815,-2913437104154⟩,⟨-1175518540850,-876929183950⟩⟩,12774987688⟩,
    ⟨5,⟨⟨-2913437104154,-2882895114494⟩,⟨-966088247090,-714460250830⟩⟩,11031876891⟩,
    ⟨5,⟨⟨-2882895114494,-2852353124834⟩,⟨-790259656370,-579796202830⟩⟩,9529688035⟩,
    ⟨5,⟨⟨-2852353124834,-2821811135173⟩,⟨-643943802290,-468942382030⟩⟩,8256973618⟩,
    ⟨5,⟨⟨-2821811135173,-2791269145513⟩,⟨-523081307570,-378204180430⟩⟩,7193351533⟩,
    ⟨5,⟨⟨-2791269145513,-2760727155852⟩,⟨-423850032050,-304275674830⟩⟩,6314159540⟩,
    ⟨5,⟨⟨-2760727155852,-2730185166192⟩,⟨-342784143410,-244271064910⟩⟩,5593705801⟩,
    ⟨5,⟨⟨-2730185166192,-2699643176531⟩,⟨-276827149490,-195718389070⟩⟩,5007329302⟩,
    ⟨5,⟨⟨-2699643176531,-2669101186871⟩,⟨-223339824050,-156530914510⟩⟩,4532555395⟩,
    ⟨5,⟨⟨-2669101186871,-2638559197210⟩,⟨-180079954610,-124967082190⟩⟩,4149618317⟩,
    ⟨5,⟨⟨-2638559197210,-2608017207550⟩,⟨-145166526770,-99586344910⟩⟩,3841574301⟩,
    ⟨5,⟨⟨-2608017207550,-2577475217890⟩,⟨-117037088690,-79205558350⟩⟩,3594172148⟩,
    ⟨5,⟨⟨-2577475217890,-2546933228229⟩,⟨-94403894450,-62858367310⟩⟩,3395596693⟩,
    ⟨5,⟨⟨-2546933228229,-2516391238569⟩,⟨-76212121010,-49759027150⟩⟩,3236160042⟩,
    ⟨5,⟨⟨-2516391238569,-2485849248908⟩,⟨-61601950130,-39270844750⟩⟩,3107986385⟩,
    ⟨5,⟨⟨-2485849248908,-2455307259248⟩,⟨-49875241010,-30879382990⟩⟩,3004715968⟩,
    ⟨5,⟨⟨-2455307259248,-2424765269587⟩,⟨-40466862770,-24169893070⟩⟩,2921240165⟩,
    ⟨5,⟨⟨-2424765269587,-2394223279927⟩,⟨-32920473650,-18808600270⟩⟩,2853472409⟩,
    ⟨5,⟨⟨-2394223279927,-2363681290266⟩,⟨-26868314930,-14527272910⟩⟩,2798154663⟩,
    ⟨5,⟨⟨-2363681290266,-2333139300606⟩,⟨-22014460850,-11110602190⟩⟩,2752696075⟩,
    ⟨5,⟨⟨-2333139300606,-2302597310946⟩,⟨-18121092530,-8385914830⟩⟩,2715040795⟩,
    ⟨5,⟨⟨-2302597310946,-2272055321285⟩,⟨-14997271730,-6214809550⟩⟩,2683560144⟩]

private def block26 : List Tile := [
    ⟨5,⟨⟨-2272055321285,-2241513331625⟩,⟨-12489828530,-4486463950⟩⟩,2656965652⟩,
    ⟨5,⟨⟨-2241513331625,-2210971341964⟩,⟨-10475948210,-3112127950⟩⟩,2634238957⟩,
    ⟨5,⟨⟨-2210971341964,-2180429352304⟩,⟨-8857238450,-2020798030⟩⟩,2614576063⟩,
    ⟨5,⟨⟨-2180429352304,-2149887362643⟩,⟨-7554862130,-1155651790⟩⟩,2597342404⟩,
    ⟨5,⟨⟨-2149887362643,-2119345372983⟩,⟨-6505701170,-471254350⟩⟩,2582037559⟩,
    ⟨5,⟨⟨-2119345372983,-2088803383322⟩,⟨-5659228850,70583090⟩⟩,2568267064⟩,
    ⟨5,⟨⟨-2088803383322,-2058261393662⟩,⟨-4974998450,506586290⟩⟩,2555719980⟩,
    ⟨5,⟨⟨-2058261393662,-2027719404002⟩,⟨-4420638770,847935410⟩⟩,2544151272⟩,
    ⟨5,⟨⟨-2027719404002,-1997177414341⟩,⟨-3970258610,1113724850⟩⟩,2533367982⟩,
    ⟨5,⟨⟨-1997177414341,-1966635424681⟩,⟨-3603127730,1319207090⟩⟩,2523217973⟩,
    ⟨5,⟨⟨-1966635424681,-1936093435020⟩,⟨-3302663090,1476576050⟩⟩,2513581403⟩,
    ⟨5,⟨⟨-1936093435020,-1905551445360⟩,⟨-3055610930,1595571890⟩⟩,2504363891⟩,
    ⟨5,⟨⟨-1905551445360,-1875009455699⟩,⟨-2851355570,1683987890⟩⟩,2495490978⟩,
    ⟨5,⟨⟨-1875009455699,-1844467466039⟩,⟨-2681401010,1748039090⟩⟩,2486903931⟩,
    ⟨5,⟨⟨-1844467466039,-1813925476378⟩,⟨-2538967730,1792690610⟩⟩,2478556489⟩,
    ⟨5,⟨⟨-1813925476378,-1783383486718⟩,⟨-2418612530,1821928370⟩⟩,2470412009⟩,
    ⟨5,⟨⟨-1783383486718,-1752841497058⟩,⟨-2315998130,1838908850⟩⟩,2462441629⟩,
    ⟨5,⟨⟨-1752841497058,-1722299507397⟩,⟨-2227639730,1846177970⟩⟩,2454622436⟩,
    ⟨5,⟨⟨-1722299507397,-1691757517737⟩,⟨-2150761010,1845757490⟩⟩,2446936309⟩,
    ⟨5,⟨⟨-1691757517737,-1661215528076⟩,⟨-2083132850,1839260210⟩⟩,2439368817⟩,
    ⟨5,⟨⟨-1661215528076,-1630673538416⟩,⟨-2022975410,1827982130⟩⟩,2431908501⟩,
    ⟨5,⟨⟨-1630673538416,-1600131548755⟩,⟨-1968865970,1812954290⟩⟩,2424546209⟩,
    ⟨5,⟨⟨-1600131548755,-1569589559095⟩,⟨-1919664050,1794994610⟩⟩,2417274573⟩]

private def block27 : List Tile := [
    ⟨5,⟨⟨-1569589559095,-1539047569434⟩,⟨-1874453810,1774765490⟩⟩,2410087668⟩,
    ⟨5,⟨⟨-1539047569434,-1508505579774⟩,⟨-1832503730,1752796850⟩⟩,2402980693⟩,
    ⟨5,⟨⟨-1508505579774,-1477963590114⟩,⟨-1793226290,1729491890⟩⟩,2395949734⟩,
    ⟨5,⟨⟨-1477963590114,-1447421600453⟩,⟨-1756160690,1705196210⟩⟩,2388991592⟩,
    ⟨5,⟨⟨-1447421600453,-1416879610793⟩,⟨-1720921010,1680169010⟩⟩,2382103573⟩,
    ⟨5,⟨⟨-1416879610793,-1386337621132⟩,⟨-1687213490,1654629170⟩⟩,2375283468⟩,
    ⟨5,⟨⟨-1386337621132,-1355795631472⟩,⟨-1654796210,1628743730⟩⟩,2368529372⟩,
    ⟨5,⟨⟨-1355795631472,-1325253641811⟩,⟨-1623473330,1602639410⟩⟩,2361839669⟩,
    ⟨5,⟨⟨-1325253641811,-1294711652151⟩,⟨-1593095090,1576431410⟩⟩,2355200153⟩,
    ⟨5,⟨⟨-1294711652151,-1264169662490⟩,⟨-1563523250,1550200370⟩⟩,2348804578⟩,
    ⟨5,⟨⟨-1264169662490,-1233627672830⟩,⟨-1534665650,1524015410⟩⟩,2342662063⟩,
    ⟨5,⟨⟨-1233627672830,-1203085683170⟩,⟨-1506447410,1497922610⟩⟩,2336757598⟩,
    ⟨5,⟨⟨-1203085683170,-1172543693509⟩,⟨-1478787890,1471973810⟩⟩,2331077199⟩,
    ⟨5,⟨⟨-1172543693509,-1142001703849⟩,⟨-1451646770,1446197810⟩⟩,2325607995⟩,
    ⟨5,⟨⟨-1142001703849,-1111459714188⟩,⟨-1424972210,1420617650⟩⟩,2320337934⟩,
    ⟨5,⟨⟨-1111459714188,-1080917724528⟩,⟨-1398741170,1395256370⟩⟩,2315255911⟩,
    ⟨5,⟨⟨-1080917724528,-1050375734867⟩,⟨-1372913330,1370125490⟩⟩,2310351492⟩,
    ⟨5,⟨⟨-1050375734867,-1019833745207⟩,⟨-1347465650,1345236530⟩⟩,2305615035⟩,
    ⟨5,⟨⟨-1019833745207,-989291755546⟩,⟨-1322386610,1320606770⟩⟩,2301037559⟩,
    ⟨5,⟨⟨-989291755546,-958749765886⟩,⟨-1297658930,1296230450⟩⟩,2296610677⟩,
    ⟨5,⟨⟨-958749765886,-928207776226⟩,⟨-1273265330,1272124850⟩⟩,2292326582⟩,
    ⟨5,⟨⟨-928207776226,-897665786565⟩,⟨-1249194290,1248284210⟩⟩,2288177977⟩,
    ⟨5,⟨⟨-897665786565,-867123796905⟩,⟨-1225440050,1224708530⟩⟩,2284158100⟩]

private def block28 : List Tile := [
    ⟨5,⟨⟨-867123796905,-836581807244⟩,⟨-1201991090,1201403570⟩⟩,2280260609⟩,
    ⟨5,⟨⟨-836581807244,-806039817584⟩,⟨-1178841650,1178375090⟩⟩,2276479596⟩,
    ⟨5,⟨⟨-806039817584,-775497827923⟩,⟨-1155985970,1155611570⟩⟩,2272809573⟩,
    ⟨5,⟨⟨-775497827923,-744955838263⟩,⟨-1133418290,1133118770⟩⟩,2269245406⟩,
    ⟨5,⟨⟨-744955838263,-714413848602⟩,⟨-1111132850,1110896690⟩⟩,2265782305⟩,
    ⟨5,⟨⟨-714413848602,-683871858942⟩,⟨-1089129650,1088933810⟩⟩,2262415821⟩,
    ⟨5,⟨⟨-683871858942,-653329869282⟩,⟨-1067397170,1067241650⟩⟩,2259141789⟩,
    ⟨5,⟨⟨-653329869282,-622787879621⟩,⟨-1045935410,1045814450⟩⟩,2255956347⟩,
    ⟨5,⟨⟨-622787879621,-592245889961⟩,⟨-1024744370,1024646450⟩⟩,2252855903⟩,
    ⟨5,⟨⟨-592245889961,-561703900300⟩,⟨-1003818290,1003737650⟩⟩,2249837109⟩,
    ⟨5,⟨⟨-561703900300,-531161910640⟩,⟨-983145650,983082290⟩⟩,2246896840⟩,
    ⟨5,⟨⟨-531161910640,-500619920979⟩,⟨-962737970,962686130⟩⟩,2244032244⟩,
    ⟨5,⟨⟨-500619920979,-470077931319⟩,⟨-942583730,942543410⟩⟩,2241240633⟩,
    ⟨5,⟨⟨-470077931319,-439535941658⟩,⟨-922682930,922648370⟩⟩,2238519542⟩,
    ⟨5,⟨⟨-439535941658,-408993951998⟩,⟨-903029810,903006770⟩⟩,2235866692⟩,
    ⟨5,⟨⟨-408993951998,-378451962338⟩,⟨-883624370,883607090⟩⟩,2233279988⟩,
    ⟨5,⟨⟨-378451962338,-347909972677⟩,⟨-864466610,864449330⟩⟩,2230757510⟩,
    ⟨5,⟨⟨-347909972677,-317367983017⟩,⟨-845550770,845533490⟩⟩,2228297494⟩,
    ⟨5,⟨⟨-317367983017,-286825993356⟩,⟨-826871090,826859570⟩⟩,2225898331⟩,
    ⟨5,⟨⟨-286825993356,-256284003696⟩,⟨-808427570,808416050⟩⟩,2223558577⟩,
    ⟨5,⟨⟨-256284003696,-225742014035⟩,⟨-790220210,790214450⟩⟩,2221276927⟩,
    ⟨5,⟨⟨-225742014035,-195200024375⟩,⟨-772249010,772237490⟩⟩,2219052877⟩,
    ⟨5,⟨⟨-195200024375,-164658034714⟩,⟨-754502450,754496690⟩⟩,2216894557⟩]

private def block29 : List Tile := [
    ⟨5,⟨⟨-164658034714,-134116045054⟩,⟨-736986290,736980530⟩⟩,2214803864⟩,
    ⟨5,⟨⟨-134116045054,-103574055394⟩,⟨-719694770,719689010⟩⟩,2212779822⟩,
    ⟨5,⟨⟨-103574055394,-73032065733⟩,⟨-702627890,702622130⟩⟩,2210821623⟩,
    ⟨5,⟨⟨-73032065733,-42490076073⟩,⟨-685779890,685779890⟩⟩,2208928599⟩,
    ⟨5,⟨⟨-42490076073,-11948086412⟩,⟨-669150770,669150770⟩⟩,2207100246⟩,
    ⟨5,⟨⟨-11948086412,18593903248⟩,⟨-656294450,656294450⟩⟩,2206035914⟩,
    ⟨5,⟨⟨18593903248,49135892909⟩,⟨-672750770,672750770⟩⟩,2207492604⟩,
    ⟨5,⟨⟨49135892909,79677882569⟩,⟨-689425970,689425970⟩⟩,2209334991⟩,
    ⟨5,⟨⟨79677882569,110219872230⟩,⟨-706320050,706320050⟩⟩,2211242146⟩,
    ⟨5,⟨⟨110219872230,140761861890⟩,⟨-723438770,723433010⟩⟩,2213214616⟩,
    ⟨5,⟨⟨140761861890,171303851550⟩,⟨-740776370,740776370⟩⟩,2215253081⟩,
    ⟨5,⟨⟨171303851550,201845841211⟩,⟨-758344370,758338610⟩⟩,2217358404⟩,
    ⟨5,⟨⟨201845841211,232387830871⟩,⟨-776137010,776131250⟩⟩,2219531577⟩,
    ⟨5,⟨⟨232387830871,262929820532⟩,⟨-794160050,794160050⟩⟩,2221773770⟩,
    ⟨5,⟨⟨262929820532,293471810192⟩,⟨-812413490,812413490⟩⟩,2224086314⟩,
    ⟨5,⟨⟨293471810192,324013799853⟩,⟨-830908850,830903090⟩⟩,2226470730⟩,
    ⟨5,⟨⟨324013799853,354555789513⟩,⟨-849634610,849634610⟩⟩,2228928674⟩,
    ⟨5,⟨⟨354555789513,385097779174⟩,⟨-868602290,868602290⟩⟩,2231462029⟩,
    ⟨5,⟨⟨385097779174,415639768834⟩,⟨-887817650,887811890⟩⟩,2234072861⟩,
    ⟨5,⟨⟨415639768834,446181758494⟩,⟨-907269170,907269170⟩⟩,2236763402⟩,
    ⟨5,⟨⟨446181758494,476723748155⟩,⟨-926974130,926968370⟩⟩,2239535663⟩,
    ⟨5,⟨⟨476723748155,507265737815⟩,⟨-946921010,946921010⟩⟩,2242382464⟩,
    ⟨5,⟨⟨507265737815,537807727476⟩,⟨-967127090,967127090⟩⟩,2245302452⟩]

private def block30 : List Tile := [
    ⟨5,⟨⟨537807727476,568349717136⟩,⟨-987586610,987580850⟩⟩,2248298158⟩,
    ⟨5,⟨⟨568349717136,598891706797⟩,⟨-1008299570,1008299570⟩⟩,2251372329⟩,
    ⟨5,⟨⟨598891706797,629433696457⟩,⟨-1029271730,1029271730⟩⟩,2254527935⟩,
    ⟨5,⟨⟨629433696457,659975686118⟩,⟨-1050508850,1050508850⟩⟩,2257768179⟩,
    ⟨5,⟨⟨659975686118,690517675778⟩,⟨-1072005170,1072005170⟩⟩,2261096478⟩,
    ⟨5,⟨⟨690517675778,721059665438⟩,⟨-1093772210,1093772210⟩⟩,2264516546⟩,
    ⟨5,⟨⟨721059665438,751601655099⟩,⟨-1115809970,1115809970⟩⟩,2268032341⟩,
    ⟨5,⟨⟨751601655099,782143644759⟩,⟨-1138118450,1138118450⟩⟩,2271648109⟩,
    ⟨5,⟨⟨782143644759,812685634420⟩,⟨-1160703410,1160703410⟩⟩,2275368425⟩,
    ⟨5,⟨⟨812685634420,843227624080⟩,⟨-1183564850,1183564850⟩⟩,2279198175⟩,
    ⟨5,⟨⟨843227624080,873769613741⟩,⟨-1206702770,1206702770⟩⟩,2283142596⟩,
    ⟨5,⟨⟨873769613741,904311603401⟩,⟨-1230128690,1230128690⟩⟩,2287207331⟩,
    ⟨5,⟨⟨904311603401,934853593062⟩,⟨-1253842610,1253836850⟩⟩,2291398395⟩,
    ⟨5,⟨⟨934853593062,965395582722⟩,⟨-1277838770,1277838770⟩⟩,2295722221⟩,
    ⟨5,⟨⟨965395582722,995937572382⟩,⟨-1302128690,1302128690⟩⟩,2300185745⟩,
    ⟨5,⟨⟨995937572382,1026479562043⟩,⟨-1326712370,1326712370⟩⟩,2304796364⟩,
    ⟨5,⟨⟨1026479562043,1057021551703⟩,⟨-1351595570,1351595570⟩⟩,2309562031⟩,
    ⟨5,⟨⟨1057021551703,1087563541364⟩,⟨-1376778290,1376772530⟩⟩,2314491243⟩,
    ⟨5,⟨⟨1087563541364,1118105531024⟩,⟨-1402260530,1402260530⟩⟩,2319593114⟩,
    ⟨5,⟨⟨1118105531024,1148647520685⟩,⟨-1428053810,1428048050⟩⟩,2324877448⟩,
    ⟨5,⟨⟨1148647520685,1179189510345⟩,⟨-1454152370,1454146610⟩⟩,2330354709⟩,
    ⟨5,⟨⟨1179189510345,1209731500006⟩,⟨-1480561970,1480561970⟩⟩,2336036159⟩,
    ⟨5,⟨⟨1209731500006,1240273489666⟩,⟨-1507288370,1507282610⟩⟩,2341933878⟩]

private def block31 : List Tile := [
    ⟨5,⟨⟨1240273489666,1270815479326⟩,⟨-1534331570,1534325810⟩⟩,2348060821⟩,
    ⟨5,⟨⟨1270815479326,1301357468987⟩,⟨-1561691570,1561691570⟩⟩,2354455635⟩,
    ⟨5,⟨⟨1301357468987,1331899458647⟩,⟨-1589379890,1589379890⟩⟩,2361085292⟩,
    ⟨5,⟨⟨1331899458647,1362441448308⟩,⟨-1617396530,1617396530⟩⟩,2367989249⟩,
    ⟨5,⟨⟨1362441448308,1392983437968⟩,⟨-1645741490,1645741490⟩⟩,2375184783⟩,
    ⟨5,⟨⟨1392983437968,1423525427629⟩,⟨-1674420530,1674420530⟩⟩,2382690500⟩,
    ⟨5,⟨⟨1423525427629,1454067417289⟩,⟨-1703433650,1703433650⟩⟩,2390526401⟩,
    ⟨5,⟨⟨1454067417289,1484609406950⟩,⟨-1732792370,1732786610⟩⟩,2398714059⟩,
    ⟨5,⟨⟨1484609406950,1515151396610⟩,⟨-1762485170,1762485170⟩⟩,2407276625⟩,
    ⟨5,⟨⟨1515151396610,1545693386270⟩,⟨-1792529330,1792529330⟩⟩,2416239154⟩,
    ⟨5,⟨⟨1545693386270,1576235375931⟩,⟨-1822924850,1822924850⟩⟩,2425618656⟩,
    ⟨5,⟨⟨1576235375931,1606777365591⟩,⟨-1853671730,1853671730⟩⟩,2435238769⟩,
    ⟨5,⟨⟨1606777365591,1637319355252⟩,⟨-1884775730,1884775730⟩⟩,2445027661⟩,
    ⟨5,⟨⟨1637319355252,1667861344912⟩,⟨-1916236850,1916236850⟩⟩,2454988484⟩,
    ⟨5,⟨⟨1667861344912,1698403334573⟩,⟨-1948066610,1948060850⟩⟩,2465124509⟩,
    ⟨5,⟨⟨1698403334573,1728945324233⟩,⟨-1980259250,1980253490⟩⟩,2475438988⟩,
    ⟨5,⟨⟨1728945324233,1759487313894⟩,⟨-2012820530,2012820530⟩⟩,2485935280⟩,
    ⟨5,⟨⟨1759487313894,1790029303554⟩,⟨-2045756210,2045756210⟩⟩,2496616815⟩,
    ⟨5,⟨⟨1790029303554,1820571293214⟩,⟨-2079066290,2079066290⟩⟩,2507487062⟩,
    ⟨5,⟨⟨1820571293214,1851113282875⟩,⟨-2112762290,2112762290⟩⟩,2518549615⟩,
    ⟨5,⟨⟨1851113282875,1881655272535⟩,⟨-2146844210,2146838450⟩⟩,2529808074⟩,
    ⟨5,⟨⟨1881655272535,1912197262196⟩,⟨-2181306290,2181306290⟩⟩,2541266074⟩,
    ⟨5,⟨⟨1912197262196,1942739251856⟩,⟨-2216165810,2216165810⟩⟩,2552927455⟩]

private def block32 : List Tile := [
    ⟨5,⟨⟨1942739251856,1973281241517⟩,⟨-2251422770,2251417010⟩⟩,2564796027⟩,
    ⟨5,⟨⟨1973281241517,2003823231177⟩,⟨-2287071410,2287071410⟩⟩,2576875642⟩,
    ⟨5,⟨⟨2003823231177,2034365220838⟩,⟨-2323129010,2323129010⟩⟩,2589170363⟩,
    ⟨5,⟨⟨2034365220838,2064907210498⟩,⟨-2359589810,2359589810⟩⟩,2601684191⟩,
    ⟨5,⟨⟨2064907210498,2095449200158⟩,⟨-2396465330,2396465330⟩⟩,2614421315⟩,
    ⟨5,⟨⟨2095449200158,2125991189819⟩,⟨-2433749810,2433749810⟩⟩,2627385890⟩,
    ⟨5,⟨⟨2125991189819,2156533179479⟩,⟨-2471454770,2471454770⟩⟩,2640582268⟩,
    ⟨5,⟨⟨2156533179479,2187075169140⟩,⟨-2509585970,2509585970⟩⟩,2654014852⟩,
    ⟨5,⟨⟨2187075169140,2217617158800⟩,⟨-2548137650,2548137650⟩⟩,2667688041⟩,
    ⟨5,⟨⟨2217617158800,2248159148461⟩,⟨-2587121330,2587121330⟩⟩,2681606447⟩,
    ⟨5,⟨⟨2248159148461,2278701138121⟩,⟨-2626542770,2626537010⟩⟩,2695774737⟩,
    ⟨5,⟨⟨2278701138121,2309243127782⟩,⟨-2666396210,2666396210⟩⟩,2710197569⟩,
    ⟨5,⟨⟨2309243127782,2339785117442⟩,⟨-2706698930,2706693170⟩⟩,2724879887⟩,
    ⟨5,⟨⟨2339785117442,2370327107102⟩,⟨-2747445170,2747439410⟩⟩,2739826534⟩,
    ⟨5,⟨⟨2370327107102,2400869096763⟩,⟨-2788640690,2788634930⟩⟩,2755042555⟩,
    ⟨5,⟨⟨2400869096763,2431411086423⟩,⟨-2830291250,2830291250⟩⟩,2770533083⟩,
    ⟨5,⟨⟨2431411086423,2461953076084⟩,⟨-2872402610,2872402610⟩⟩,2786303361⟩,
    ⟨5,⟨⟨2461953076084,2492495065744⟩,⟨-2914974770,2914974770⟩⟩,2802358682⟩,
    ⟨5,⟨⟨2492495065744,2523037055405⟩,⟨-2958019250,2958013490⟩⟩,2818704554⟩,
    ⟨5,⟨⟨2523037055405,2553579045065⟩,⟨-3001530290,3001530290⟩⟩,2835346420⟩,
    ⟨5,⟨⟨2553579045065,2584121034726⟩,⟨-3045525170,3045519410⟩⟩,2852290073⟩,
    ⟨5,⟨⟨2584121034726,2614663024386⟩,⟨-3089992370,3089992370⟩⟩,2869541111⟩,
    ⟨5,⟨⟨2614663024386,2645205014046⟩,⟨-3134949170,3134949170⟩⟩,2887105561⟩]

private def block33 : List Tile := [
    ⟨5,⟨⟨2645205014046,2675747003707⟩,⟨-3180401330,3180395570⟩⟩,2904989443⟩,
    ⟨5,⟨⟨2675747003707,2706288993367⟩,⟨-3226343090,3226337330⟩⟩,2923198787⟩,
    ⟨5,⟨⟨2706288993367,2736830983028⟩,⟨-3272780210,3272780210⟩⟩,2941739816⟩,
    ⟨5,⟨⟨2736830983028,2767372972688⟩,⟨-3319724210,3319724210⟩⟩,2960619002⟩,
    ⟨5,⟨⟨2767372972688,2797914962349⟩,⟨-3367180850,3367180850⟩⟩,2979842892⟩,
    ⟨5,⟨⟨2797914962349,2828456952009⟩,⟨-3415144370,3415144370⟩⟩,2999417951⟩,
    ⟨5,⟨⟨2828456952009,2858998941670⟩,⟨-3463632050,3463632050⟩⟩,3019351154⟩,
    ⟨5,⟨⟨2858998941670,2889540931330⟩,⟨-3512638130,3512638130⟩⟩,3039649252⟩,
    ⟨5,⟨⟨2889540931330,2920082920990⟩,⟨-3562174130,3562174130⟩⟩,3060319391⟩,
    ⟨5,⟨⟨2920082920990,2950624910651⟩,⟨-3612240050,3612240050⟩⟩,3081368716⟩,
    ⟨5,⟨⟨2950624910651,2981166900311⟩,⟨-3662847410,3662841650⟩⟩,3102804653⟩,
    ⟨5,⟨⟨2981166900311,3011708889972⟩,⟨-3713990450,3713990450⟩⟩,3124634541⟩,
    ⟨5,⟨⟨3011708889972,3042250879632⟩,⟨-3765686450,3765686450⟩⟩,3146866231⟩,
    ⟨5,⟨⟨3042250879632,3072792869293⟩,⟨-3817935410,3817929650⟩⟩,3169507461⟩,
    ⟨5,⟨⟨3072792869293,3103334858953⟩,⟨-3870737330,3870737330⟩⟩,3192566121⟩,
    ⟨5,⟨⟨3103334858953,3133876848614⟩,⟨-3924103730,3924103730⟩⟩,3216050466⟩,
    ⟨5,⟨⟨3133876848614,3164418838274⟩,⟨-3978040370,3978034610⟩⟩,3239968803⟩,
    ⟨5,⟨⟨3164418838274,3194960827934⟩,⟨-4032547250,4032541490⟩⟩,3264329538⟩,
    ⟨5,⟨⟨3194960827934,3225502817595⟩,⟨-4087630130,4087630130⟩⟩,3289141358⟩,
    ⟨5,⟨⟨3225502817595,3256044807255⟩,⟨-4143300530,4143300530⟩⟩,3314413227⟩,
    ⟨5,⟨⟨3256044807255,3286586796916⟩,⟨-4199558450,4199558450⟩⟩,3340154083⟩,
    ⟨5,⟨⟨3286586796916,3317128786576⟩,⟨-4256409650,4256409650⟩⟩,3366373178⟩,
    ⟨5,⟨⟨3317128786576,3347670776237⟩,⟨-4313865650,4313859890⟩⟩,3393080042⟩]

private def block34 : List Tile := [
    ⟨5,⟨⟨3347670776237,3378212765897⟩,⟨-4371920690,4371920690⟩⟩,3420284141⟩,
    ⟨5,⟨⟨3378212765897,3408754755558⟩,⟨-4430586290,4430586290⟩⟩,3447995422⟩,
    ⟨5,⟨⟨3408754755558,3439296745218⟩,⟨-4489873970,4489873970⟩⟩,3476224104⟩,
    ⟨5,⟨⟨3439296745218,3469838734878⟩,⟨-4549777970,4549777970⟩⟩,3504980244⟩,
    ⟨5,⟨⟨3469838734878,3500380724539⟩,⟨-4610315570,4610309810⟩⟩,3534274652⟩,
    ⟨5,⟨⟨3500380724539,3530922714199⟩,⟨-4671481010,4671481010⟩⟩,3564117851⟩,
    ⟨5,⟨⟨3530922714199,3561464703860⟩,⟨-4733285810,4733285810⟩⟩,3594558002⟩,
    ⟨5,⟨⟨3561464703860,3592006693520⟩,⟨-4795741490,4795735730⟩⟩,3625535310⟩,
    ⟨5,⟨⟨3592006693520,3622548683181⟩,⟨-4858842290,4858842290⟩⟩,3657095608⟩,
    ⟨5,⟨⟨3622548683181,3653090672841⟩,⟨-4922599730,4922599730⟩⟩,3689250937⟩,
    ⟨5,⟨⟨3653090672841,3683632662502⟩,⟨-4987025330,4987025330⟩⟩,3722013693⟩,
    ⟨5,⟨⟨3683632662502,3714174652162⟩,⟨-5052113330,5052113330⟩⟩,3755396255⟩,
    ⟨5,⟨⟨3714174652162,3744716641822⟩,⟨-5117881010,5117881010⟩⟩,3789411882⟩,
    ⟨5,⟨⟨3744716641822,3775258631483⟩,⟨-5184328370,5184328370⟩⟩,3824073874⟩,
    ⟨5,⟨⟨3775258631483,3805800621143⟩,⟨-5251461170,5251461170⟩⟩,3859396170⟩,
    ⟨5,⟨⟨3805800621143,3836342610804⟩,⟨-5319290930,5319290930⟩⟩,3895393363⟩,
    ⟨5,⟨⟨3836342610804,3866884600464⟩,⟨-5387817650,5387817650⟩⟩,3932080373⟩,
    ⟨5,⟨⟨3866884600464,3897426590125⟩,⟨-5457052850,5457047090⟩⟩,3969473142⟩,
    ⟨5,⟨⟨3897426590125,3927968579785⟩,⟨-5526996530,5526996530⟩⟩,4007588110⟩,
    ⟨5,⟨⟨3927968579785,3958510569446⟩,⟨-5597660210,5597660210⟩⟩,4046443022⟩,
    ⟨5,⟨⟨3958510569446,3989052559106⟩,⟨-5669049650,5669049650⟩⟩,4086056605⟩,
    ⟨5,⟨⟨3989052559106,4019594548766⟩,⟨-5741176370,5741170610⟩⟩,4126449204⟩,
    ⟨5,⟨⟨4019594548766,4050136538427⟩,⟨-5814034610,5814034610⟩⟩,4167642240⟩]

private def block35 : List Tile := [
    ⟨5,⟨⟨4050136538427,4080678528087⟩,⟨-5887641650,5887641650⟩⟩,4209659970⟩,
    ⟨5,⟨⟨4080678528087,4111220517748⟩,⟨-5961997490,5961997490⟩⟩,4252528575⟩,
    ⟨5,⟨⟨4111220517748,4141762507408⟩,⟨-6037113650,6037113650⟩⟩,4296277756⟩,
    ⟨5,⟨⟨4141762507408,4172304497069⟩,⟨-6112995890,6112995890⟩⟩,4340940868⟩,
    ⟨5,⟨⟨4172304497069,4202846486729⟩,⟨-6189655730,6189649970⟩⟩,4386556274⟩,
    ⟨5,⟨⟨4202846486729,4233388476390⟩,⟨-6267087410,6267087410⟩⟩,4433167779⟩,
    ⟨5,⟨⟨4233388476390,4263930466050⟩,⟨-6345308210,6345308210⟩⟩,4480827443⟩,
    ⟨5,⟨⟨4263930466050,4294472455710⟩,⟨-6424323890,6424323890⟩⟩,4529596420⟩,
    ⟨5,⟨⟨4294472455710,4325014445371⟩,⟨-6504140210,6504134450⟩⟩,4579547769⟩,
    ⟨5,⟨⟨4325014445371,4355556435031⟩,⟨-6584762930,6584757170⟩⟩,4630769477⟩,
    ⟨5,⟨⟨4355556435031,4386098424692⟩,⟨-6666197810,6666197810⟩⟩,4683368441⟩,
    ⟨5,⟨⟨4386098424692,4416640414352⟩,⟨-6748462130,6748456370⟩⟩,4737475939⟩,
    ⟨5,⟨⟨4416640414352,4447182404013⟩,⟨-6831550130,6831550130⟩⟩,4793252470⟩,
    ⟨5,⟨⟨4447182404013,4477724393673⟩,⟨-6915479090,6915473330⟩⟩,4850897687⟩,
    ⟨5,⟨⟨4477724393673,4508266383334⟩,⟨-7000249010,7000249010⟩⟩,4910658887⟩,
    ⟨5,⟨⟨4508266383334,4538808372994⟩,⟨-7085871410,7085871410⟩⟩,4972845056⟩,
    ⟨5,⟨⟨4538808372994,4569350362654⟩,⟨-7172357810,7172357810⟩⟩,5037842820⟩,
    ⟨5,⟨⟨4569350362654,4599892352315⟩,⟨-7259708210,7259708210⟩⟩,5106136658⟩,
    ⟨5,⟨⟨4599892352315,4630434341975⟩,⟨-7347939890,7347939890⟩⟩,5178336516⟩,
    ⟨5,⟨⟨4630434341975,4660976331636⟩,⟨-7437047090,7437047090⟩⟩,5255209350⟩,
    ⟨5,⟨⟨4660976331636,4691518321296⟩,⟨-7527052850,7527047090⟩⟩,5337724050⟩,
    ⟨5,⟨⟨4691518321296,4722060310957⟩,⟨-7617951410,7617951410⟩⟩,5427102518⟩,
    ⟨5,⟨⟨4722060310957,4752602300617⟩,⟨-7709760050,7709760050⟩⟩,5524890492⟩]

private def block36 : List Tile := [
    ⟨5,⟨⟨4752602300617,4783144290278⟩,⟨-7802484530,7802484530⟩⟩,5633042591⟩,
    ⟨5,⟨⟨4783144290278,4813686279938⟩,⟨-7896130610,7896130610⟩⟩,5754033026⟩,
    ⟨5,⟨⟨4813686279938,4844228269598⟩,⟨-7990709810,7990704050⟩⟩,5890995663⟩,
    ⟨5,⟨⟨4844228269598,4874770259259⟩,⟨-8086227890,8086222130⟩⟩,6047900808⟩,
    ⟨5,⟨⟨4874770259259,4905312248919⟩,⟨-8182690610,8182690610⟩⟩,6229780767⟩,
    ⟨5,⟨⟨4905312248919,4935854238580⟩,⟨-8280115250,8280115250⟩⟩,6443016377⟩,
    ⟨5,⟨⟨4935854238580,4966396228240⟩,⟨-8378501810,8378501810⟩⟩,6695698350⟩,
    ⟨5,⟨⟨4966396228240,4996938217901⟩,⟨-8477861810,8477861810⟩⟩,6998089776⟩,
    ⟨5,⟨⟨4996938217901,5027480207561⟩,⟨-8578206770,8578206770⟩⟩,7363210355⟩,
    ⟨5,⟨⟨5027480207561,5058022197222⟩,⟨-8679542450,8679542450⟩⟩,7807578923⟩,
    ⟨5,⟨⟨5058022197222,5088564186882⟩,⟨-8781874610,8781874610⟩⟩,8352241731⟩,
    ⟨5,⟨⟨5088564186882,5119106176542⟩,⟨-8885220530,8885220530⟩⟩,9023644028⟩,
    ⟨5,⟨⟨5119106176542,5149648166203⟩,⟨-8989580210,8989580210⟩⟩,9855621157⟩,
    ⟨5,⟨⟨5149648166203,5180190155863⟩,⟨-9094970930,9094965170⟩⟩,10891026117⟩,
    ⟨5,⟨⟨5180190155863,5210732145524⟩,⟨-9201392690,9201392690⟩⟩,12184252334⟩,
    ⟨5,⟨⟨5210732145524,5241274135184⟩,⟨-9308862770,9308857010⟩⟩,13804348533⟩,
    ⟨5,⟨⟨5241274135184,5271816124845⟩,⟨-9417381170,9417381170⟩⟩,15838968589⟩,
    ⟨5,⟨⟨5271816124845,5302358114505⟩,⟨-9526970930,9526970930⟩⟩,18399393418⟩,
    ⟨5,⟨⟨5302358114505,5332900104166⟩,⟨-9637626290,9637626290⟩⟩,21626901037⟩,
    ⟨5,⟨⟨5332900104166,5363442093826⟩,⟨-9749370290,9749370290⟩⟩,25700864986⟩,
    ⟨5,⟨⟨5363442093826,5393984083486⟩,⟨-9862202930,9862202930⟩⟩,30849030415⟩,
    ⟨5,⟨⟨5393984083486,5424526073147⟩,⟨-9976135730,9976135730⟩⟩,37360572265⟩,
    ⟨5,⟨⟨5424526073147,5455068062807⟩,⟨-10091185970,10091180210⟩⟩,45602676666⟩]

private def block37 : List Tile := [
    ⟨5,⟨⟨5455068062807,5485610052468⟩,⟨-10207353650,10207347890⟩⟩,56041599684⟩,
    ⟨5,⟨⟨5485610052468,5516152042128⟩,⟨-10324650290,10324650290⟩⟩,69269419913⟩,
    ⟨5,⟨⟨5516152042128,5546694031789⟩,⟨-10443087410,10443087410⟩⟩,86038015754⟩,
    ⟨5,⟨⟨5546694031789,5577236021449⟩,⟨-10562676530,10562676530⟩⟩,107302225804⟩,
    ⟨5,⟨⟨5577236021449,5607778011110⟩,⟨-10683429170,10683429170⟩⟩,134274674767⟩,
    ⟨5,⟨⟨5607778011110,5638320000770⟩,⟨-10805351090,10805351090⟩⟩,168495419698⟩,
    ⟨5,⟨⟨5638320000770,5668861990430⟩,⟨-10928453810,10928453810⟩⟩,211920428413⟩,
    ⟨5,⟨⟨5668861990430,5699403980091⟩,⟨-11052748850,11052748850⟩⟩,267033982080⟩,
    ⟨5,⟨⟨5699403980091,5729945969751⟩,⟨-11178247730,11178247730⟩⟩,336991479348⟩,
    ⟨5,⟨⟨5729945969751,5760487959412⟩,⟨-11304956210,11304956210⟩⟩,425800869727⟩,
    ⟨5,⟨⟨5760487959412,5791029949072⟩,⟨-11432891570,11432891570⟩⟩,538553178740⟩,
    ⟨5,⟨⟨5791029949072,5821571938733⟩,⟨-11562059570,11562059570⟩⟩,681715409201⟩,
    ⟨5,⟨⟨5821571938733,5852113928393⟩,⟨-11692477490,11692471730⟩⟩,863502725905⟩,
    ⟨5,⟨⟨5852113928393,5882655918054⟩,⟨-11824145330,11824145330⟩⟩,1094351385357⟩,
    ⟨5,⟨⟨5882655918054,5913197907714⟩,⟨-11957080370,11957080370⟩⟩,1387519728637⟩,
    ⟨5,⟨⟨5913197907714,5943739897374⟩,⟨-12091294130,12091294130⟩⟩,1759851920494⟩,
    ⟨5,⟨⟨5943739897374,5974281887035⟩,⟨-12226803890,12226798130⟩⟩,2232748569203⟩,
    ⟨5,⟨⟨5974281887035,6004823876695⟩,⟨-12363603890,12363603890⟩⟩,2833400296469⟩,
    ⟨5,⟨⟨6004823876695,6035365866356⟩,⟨-12501722930,12501722930⟩⟩,3596355612015⟩,
    ⟨5,⟨⟨6035365866356,6065907856016⟩,⟨-12641161010,12641161010⟩⟩,4565513691541⟩,
    ⟨5,⟨⟨6065907856016,6096449845677⟩,⟨-12781935410,12781935410⟩⟩,5796657435147⟩,
    ⟨5,⟨⟨6096449845677,6126991835337⟩,⟨-12924057650,12924057650⟩⟩,7360752804723⟩,
    ⟨5,⟨⟨6126991835337,6157533824998⟩,⟨-13067539250,13067539250⟩⟩,9347754297648⟩]

private def leftGrid : List Tile :=
    block0 ++ block1 ++ block2 ++ block3 ++ block4 ++
    block5 ++ block6 ++ block7 ++ block8 ++ block9 ++
    block10 ++ block11 ++ block12 ++ block13 ++ block14 ++
    block15 ++ block16 ++ block17 ++ block18

private def rightGrid : List Tile :=
    block19 ++ block20 ++ block21 ++ block22 ++ block23 ++
    block24 ++ block25 ++ block26 ++ block27 ++ block28 ++
    block29 ++ block30 ++ block31 ++ block32 ++ block33 ++
    block34 ++ block35 ++ block36 ++ block37

private def grid := leftGrid ++ rightGrid

private theorem split_cost (U : Iv) (p q : List Tile) :
        totalCost U (p ++ q) = totalCost U p + totalCost U q := by
    induction p with
    | nil => simp [totalCost]
    | cons x xs ih => rw [List.cons_append,totalCost,totalCost,ih,add_assoc]

private def subtotal (U : Iv) (qs : List Tile) :=
    totalCost U qs + totalCost ((pt 0).minus U) qs

private theorem halves {i : Index} {U : Iv} (m : ℤ)
        (a : subtotal U leftGrid ≤ m)
        (b : subtotal U rightGrid + 2*endCap i ≤ (lim i).price - m) :
        worksOn i grid U := by
    unfold worksOn grid
    rw [split_cost,split_cost]
    unfold subtotal at a b
    linarith only [a,b]

private def Segments (i : Index) (a b : ℤ) : List ℤ → Prop
    | [] => worksOn i grid ⟨a,b⟩
    | c :: cs => worksOn i grid ⟨a,c⟩ ∧ Segments i c b cs

private theorem select {i : Index} {a b : ℤ} {cs : List ℤ}
        (h : Segments i a b cs) {x : ℝ} (p : val a ≤ x) (q : x ≤ val b) :
        ∃ U : Iv, U.Has x ∧ worksOn i grid U := by
    induction cs generalizing a with
    | nil => exact ⟨⟨a,b⟩,⟨p,q⟩,h⟩
    | cons c cs ih =>
        rw [Segments] at h
        rcases le_total x (val c) with u|u
        · exact ⟨⟨a,c⟩,⟨p,u⟩,h.1⟩
        exact ih h.2 u

private def partition (i : Index) : List ℤ :=
    if i = 5 then
        [39320858111352, 39374445609153, 39428033106954, 39481620604754,
         39535208102555, 39588795600356, 39642383098156, 39695970595957,
         39749558093758, 39803145591558, 39856733089359]
    else []

private theorem cost0_0 : worksOn 0 grid (domain 0) := by
    apply halves 765755 <;> decide +kernel

private theorem cost1_0 : worksOn 1 grid (domain 1) := by
    apply halves 922220 <;> decide +kernel

private theorem cost2_0 : worksOn 2 grid (domain 2) := by
    apply halves 1509944 <;> decide +kernel

private theorem cost3_0 : worksOn 3 grid (domain 3) := by
    apply halves 4037441 <;> decide +kernel

private theorem cost4_0 : worksOn 4 grid (domain 4) := by
    apply halves 23768879 <;> decide +kernel

private theorem cost5_0 : worksOn 5 grid ⟨39267270613552,39320858111352⟩ := by
    apply halves 43501216 <;> decide +kernel

private theorem cost5_1 : worksOn 5 grid ⟨39320858111352,39374445609153⟩ := by
    apply halves 43501216 <;> decide +kernel

private theorem cost5_2 : worksOn 5 grid ⟨39374445609153,39428033106954⟩ := by
    apply halves 43501216 <;> decide +kernel

private theorem cost5_3 : worksOn 5 grid ⟨39428033106954,39481620604754⟩ := by
    apply halves 43501216 <;> decide +kernel

private theorem cost5_4 : worksOn 5 grid ⟨39481620604754,39535208102555⟩ := by
    apply halves 43501216 <;> decide +kernel

private theorem cost5_5 : worksOn 5 grid ⟨39535208102555,39588795600356⟩ := by
    apply halves 43501216 <;> decide +kernel

private theorem cost5_6 : worksOn 5 grid ⟨39588795600356,39642383098156⟩ := by
    apply halves 43501216 <;> decide +kernel

private theorem cost5_7 : worksOn 5 grid ⟨39642383098156,39695970595957⟩ := by
    apply halves 43501216 <;> decide +kernel

private theorem cost5_8 : worksOn 5 grid ⟨39695970595957,39749558093758⟩ := by
    apply halves 43501216 <;> decide +kernel

private theorem cost5_9 : worksOn 5 grid ⟨39749558093758,39803145591558⟩ := by
    apply halves 43501216 <;> decide +kernel

private theorem cost5_10 : worksOn 5 grid ⟨39803145591558,39856733089359⟩ := by
    apply halves 43501216 <;> decide +kernel

private theorem cost5_11 : worksOn 5 grid ⟨39856733089359,39910320587160⟩ := by
    apply halves 43501216 <;> decide +kernel


private theorem budget (i : Index) :
        Segments i (domain i).lo (domain i).hi (partition i) := by
    fin_cases i
    · exact cost0_0
    · exact cost1_0
    · exact cost2_0
    · exact cost3_0
    · exact cost4_0
    · change Segments 5 _ _ (partition 5)
      simp only [partition,if_true,Segments]
      exact ⟨cost5_0,cost5_1,cost5_2,cost5_3,cost5_4,cost5_5,
          cost5_6,cost5_7,cost5_8,cost5_9,cost5_10,cost5_11⟩

private theorem c0 : validGrid 1580547964928 0 block0 = true := by
    decide +kernel

private theorem c1 : validGrid 3161095929856 1580547964928 block1 = true := by
    decide +kernel

private theorem c2 : validGrid 4741643894784 3161095929856 block2 = true := by
    decide +kernel

private theorem c3 : validGrid 6322191859712 4741643894784 block3 = true := by
    decide +kernel

private theorem c4 : validGrid 7902739824640 6322191859712 block4 = true := by
    decide +kernel

private theorem c5 : validGrid 9483287789568 7902739824640 block5 = true := by
    decide +kernel

private theorem c6 : validGrid 11063835754496 9483287789568 block6 = true := by
    decide +kernel

private theorem c7 : validGrid 12644383719424 11063835754496 block7 = true := by
    decide +kernel

private theorem c8 : validGrid 14224931684352 12644383719424 block8 = true := by
    decide +kernel

private theorem c9 : validGrid 15805479649280 14224931684352 block9 = true := by
    decide +kernel

private theorem c10 : validGrid 17386027614208 15805479649280 block10 = true := by
    decide +kernel

private theorem c11 : validGrid 18966575579136 17386027614208 block11 = true := by
    decide +kernel

private theorem c12 : validGrid 20547123544064 18966575579136 block12 = true := by
    decide +kernel

private theorem c13 : validGrid 22127671508992 20547123544064 block13 = true := by
    decide +kernel

private theorem c14 : validGrid 23708219473920 22127671508992 block14 = true := by
    decide +kernel

private theorem c15 : validGrid 25288767438848 23708219473920 block15 = true := by
    decide +kernel

private theorem c16 : validGrid 26869315403776 25288767438848 block16 = true := by
    decide +kernel

private theorem c17 : validGrid 28449863368704 26869315403776 block17 = true := by
    decide +kernel

private theorem c18 : validGrid 30030411333632 28449863368704 block18 = true := by
    decide +kernel

private theorem c19 : validGrid 31610959298560 30030411333632 block19 = true := by
    decide +kernel

private theorem c20 : validGrid 33191507263488 31610959298560 block20 = true := by
    decide +kernel

private theorem c21 : validGrid 34390280357660 33191507263488 block21 = true := by
    decide +kernel

private theorem c22 : validGrid 35092746119850 34390280357660 block22 = true := by
    decide +kernel

private theorem c23 : validGrid 35795211882040 35092746119850 block23 = true := by
    decide +kernel

private theorem c24 : validGrid 36497677644231 35795211882040 block24 = true := by
    decide +kernel

private theorem c25 : validGrid 37200143406421 36497677644231 block25 = true := by
    decide +kernel

private theorem c26 : validGrid 37902609168611 37200143406421 block26 = true := by
    decide +kernel

private theorem c27 : validGrid 38605074930801 37902609168611 block27 = true := by
    decide +kernel

private theorem c28 : validGrid 39307540692992 38605074930801 block28 = true := by
    decide +kernel

private theorem c29 : validGrid 40010006455182 39307540692992 block29 = true := by
    decide +kernel

private theorem c30 : validGrid 40712472217372 40010006455182 block30 = true := by
    decide +kernel

private theorem c31 : validGrid 41414937979562 40712472217372 block31 = true := by
    decide +kernel

private theorem c32 : validGrid 42117403741752 41414937979562 block32 = true := by
    decide +kernel

private theorem c33 : validGrid 42819869503943 42117403741752 block33 = true := by
    decide +kernel

private theorem c34 : validGrid 43522335266133 42819869503943 block34 = true := by
    decide +kernel

private theorem c35 : validGrid 44224801028323 43522335266133 block35 = true := by
    decide +kernel

private theorem c36 : validGrid 44927266790513 44224801028323 block36 = true := by
    decide +kernel

private theorem c37 : validGrid 45629732552704 44927266790513 block37 = true := by
    decide +kernel

private theorem checked : validGrid stopY 0 grid = true := by
    unfold grid
    apply valid_append (b := 30030411333632)
    · apply valid_append c0
      apply valid_append c1
      apply valid_append c2
      apply valid_append c3
      apply valid_append c4
      apply valid_append c5
      apply valid_append c6
      apply valid_append c7
      apply valid_append c8
      apply valid_append c9
      apply valid_append c10
      apply valid_append c11
      apply valid_append c12
      apply valid_append c13
      apply valid_append c14
      apply valid_append c15
      apply valid_append c16
      apply valid_append c17
      exact c18
    · apply valid_append c19
      apply valid_append c20
      apply valid_append c21
      apply valid_append c22
      apply valid_append c23
      apply valid_append c24
      apply valid_append c25
      apply valid_append c26
      apply valid_append c27
      apply valid_append c28
      apply valid_append c29
      apply valid_append c30
      apply valid_append c31
      apply valid_append c32
      apply valid_append c33
      apply valid_append c34
      apply valid_append c35
      apply valid_append c36
      exact c37

theorem price (t : Edges) (ht : Panel.Starting t) (l : Bool) (i : Index) (x u w : ℝ)
        (_ : x ∈ Icc (low t l i) (t l i)) (ho : Offset t l i x u)
        (hw : firstIntegral t l u w) :
        |w - fixedGrad (u-phaseAt t l)| ≤ direct i := by
    have p := in_domain i (action_bound ht ho)
    obtain ⟨_,q,k⟩ := select (budget i) p.1 p.2
    exact on_interval ht hw p checked q k

end

end Witsenhausen.Anchor.Discharge.CoreStartPrice
