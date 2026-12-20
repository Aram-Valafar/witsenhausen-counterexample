import Discharge.LateralTwo
import Discharge.SideSound

/-! Signed adjacent-band derivatives. We work in the observation coordinate t = D x.
The unit step is integrated separately, so the large, cancelling terms of the
displacement derivatives have exact integrals even as D tends to infinity. -/

namespace Witsenhausen.Anchor.Discharge.LateralTwoRest

open MeasureTheory Real Set Filter Topology Fix Lateral.Ribbon Lateral.Ribbon.Nearby
open scoped ENNReal

noncomputable section
set_option maxHeartbeats 2400000
set_option maxRecDepth 5000

private def bell (a v t : ℝ) := exp (-(a*t+v*t^2/2))
private def gm (a v : ℝ) (j : ℕ) :=
    ∫ t in Ioi (0:ℝ), t^j * bell a v t

variable {a v : ℝ}

private theorem bell_int (ha : 0 < a) (hv : 0 ≤ v) (j : ℕ) :
        IntegrableOn (fun t => t^j * bell a v t) (Ioi (0:ℝ)) := by
    have h := Real.integral_rpow_mul_exp_neg_mul_Ioi
        (show 0 < (j:ℝ)+1 by positivity) ha
    rw [add_sub_cancel_right,Real.Gamma_nat_eq_factorial] at h
    simp only [Real.rpow_natCast] at h
    have i : IntegrableOn (fun t => t^j * exp (-(a*t))) (Ioi (0:ℝ)) := by
        by_contra k
        rw [integral_undef k] at h
        have hh : 0 < (1/a)^((j:ℝ)+1) * j.factorial :=
            mul_pos (Real.rpow_pos_of_pos (by positivity) _) (by positivity)
        exact hh.ne h
    apply i.mono' (by unfold bell; fun_prop)
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
    have p := mem_Ioi.mp ht
    rw [Real.norm_of_nonneg (by unfold bell; positivity)]
    exact mul_le_mul_of_nonneg_left (exp_le_exp.mpr (by nlinarith [mul_nonneg hv (sq_nonneg t)]))
        (by positivity)

private theorem gm_pos (ha : 0 < a) (hv : 0 ≤ v) (j : ℕ) : 0 < gm a v j := by
    apply (integral_pos_iff_support_of_nonneg_ae _ (bell_int ha hv j)).mpr
    · refine lt_of_lt_of_le ?_ (measure_mono (show Ioi (0:ℝ) ⊆
            Function.support (fun t => t^j * bell a v t) from fun t ht => ?_))
      · rw [Measure.restrict_apply measurableSet_Ioi, inter_self]
        simp
      have := mem_Ioi.mp ht
      exact (show 0 < t^j * bell a v t from by unfold bell; positivity).ne'
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
    have := mem_Ioi.mp ht
    unfold bell
    positivity

private theorem gm_rec (ha : 0 < a) (hv : 0 ≤ v) (j : ℕ) :
        a * gm a v j + v * gm a v (j+1) =
        (j:ℝ) * gm a v (j-1) + (0:ℝ)^j := by
    have der (x : ℝ) (_ : x ∈ Ici 0) : HasDerivAt (fun t => -(t^j * bell a v t))
            ((a*(x^j * bell a v x) + v*(x^(j+1) * bell a v x)) -
                (j:ℝ)*(x^(j-1) * bell a v x)) x := by
        have t := hasDerivAt_id' x
        apply ((t.pow j).mul (((t.const_mul a).add
            (((t.pow 2).const_mul v).div_const 2)).neg.exp)).neg.congr_deriv
        simp only [bell,Pi.neg_apply,Pi.add_apply,Pi.pow_apply]
        ring
    have tend : Tendsto (fun t => t^j * bell a v t) atTop (𝓝 0) := by
        have h := tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero j a ha
        simp only [Real.rpow_natCast] at h
        refine squeeze_zero' ?_ ?_ h
        · filter_upwards [eventually_ge_atTop (0:ℝ)] with t ht
          unfold bell
          positivity
        filter_upwards [eventually_ge_atTop (0:ℝ)] with t ht
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        unfold bell
        exact exp_le_exp.mpr (by linarith [mul_nonneg hv (sq_nonneg t)])
    have k := bell_int ha hv
    have l := (k j).const_mul a
    have r := (k (j+1)).const_mul v
    have s := (k (j-1)).const_mul (j:ℝ)
    have z := integral_Ioi_of_hasDerivAt_of_tendsto' der ((l.add r).sub s) tend.neg
    rw [integral_sub (show Integrable (fun x => a*(x^j*bell a v x)+v*(x^(j+1)*bell a v x))
        (volume.restrict (Ioi 0)) from l.add r) s,integral_add l r,integral_const_mul,
        integral_const_mul,integral_const_mul] at z
    simp only [bell,mul_zero,zero_pow (by decide : 2 ≠ 0),zero_div,add_zero,neg_zero,
        exp_zero,mul_one] at z
    unfold gm bell
    linarith only [z]


private def scale : ℤ := 10^12
private def read (n : ℤ) : ℝ := n / 10^12

private structure Box where
    lo : ℤ
    hi : ℤ

private def Has (b : Box) (x : ℝ) := read b.lo ≤ x ∧ x ≤ read b.hi

private def pt (n : ℤ) : Box := ⟨n,n⟩
private def dec (n : ℤ) (digits : ℕ := 0) := pt (n*10^(12-digits))

private instance : Add Box := ⟨fun b c => ⟨b.lo + c.lo, b.hi + c.hi⟩⟩
private instance : Sub Box := ⟨fun b c => ⟨b.lo - c.hi, b.hi - c.lo⟩⟩

private instance : Mul Box := ⟨fun b c =>
    let ll := b.lo*c.lo
    let lh := b.lo*c.hi
    let hl := b.hi*c.lo
    let hh := b.hi*c.hi
    ⟨min (min ll lh) (min hl hh) / scale,
        -(-(max (max ll lh) (max hl hh)) / scale)⟩⟩

private def reciprocal (b : Box) : Box :=
    ⟨scale^2 / b.hi, -(-(scale^2) / b.lo)⟩

private instance : Div Box := ⟨fun b c => b * reciprocal c⟩

private def Box.sqr (b : Box) := b*b
private theorem read_le {u v : ℤ} (h : u ≤ v) : read u ≤ read v := by
    unfold read
    gcongr

private theorem read_floor (u : ℤ) {v : ℤ} (hv : 0 < v) :
        read (u/v) ≤ (u:ℝ)/v/10^12 :=
    div_le_div_of_nonneg_right (ediv_le u hv) (by positivity)

private theorem read_ceil (u : ℤ) {v : ℤ} (hv : 0 < v) :
        (u:ℝ)/v/10^12 ≤ read (-(-u/v)) :=
    div_le_div_of_nonneg_right (le_ediv_up u hv) (by positivity)

private theorem point {n : ℤ} {x : ℝ} (h : read n = x) : Has (pt n) x := ⟨h.le,h.ge⟩

private theorem span {l h x z : ℝ} (t : l ≤ x ∧ x ≤ h) :
        min (z*l) (z*h) ≤ z*x ∧ z*x ≤ max (z*l) (z*h) := by
    rcases le_total 0 z with p|p
    · exact ⟨min_le_of_left_le (mul_le_mul_of_nonneg_left t.1 p),
          le_max_of_le_right (mul_le_mul_of_nonneg_left t.2 p)⟩
    exact ⟨min_le_of_right_le (mul_le_mul_of_nonpos_left t.2 p),
        le_max_of_le_left (mul_le_mul_of_nonpos_left t.1 p)⟩

variable {b c : Box} {x y : ℝ}

private theorem Has.add (h : Has b x) (k : Has c y) : Has (b+c) (x+y) := by
    change read (b.lo+c.lo) ≤ _ ∧ _ ≤ read (b.hi+c.hi)
    simpa only [read, Int.cast_add, add_div] using And.intro
        (add_le_add h.1 k.1) (add_le_add h.2 k.2)

private theorem Has.sub (h : Has b x) (k : Has c y) : Has (b-c) (x-y) := by
    change read (b.lo-c.hi) ≤ _ ∧ _ ≤ read (b.hi-c.lo)
    simpa only [read, Int.cast_sub, sub_div] using And.intro
        (sub_le_sub h.1 k.2) (sub_le_sub h.2 k.1)

private theorem Has.mul (h : Has b x) (k : Has c y) : Has (b*c) (x*y) := by
    have p := span (z := read b.lo) k
    have q := span (z := read b.hi) k
    have r := span (z := y) h
    rw [mul_comm y x, mul_comm y (read b.lo), mul_comm y (read b.hi)] at r
    have lo := (min_le_min p.1 q.1).trans r.1
    have hi := r.2.trans (max_le_max p.2 q.2)
    have a : 0 < scale := by norm_num [scale]
    constructor
    · refine le_trans (read_floor _ a) (le_trans (le_of_eq ?_) lo)
      simp only [read, scale, Int.cast_min, Int.cast_mul, Int.cast_pow, Int.cast_ofNat]
      simp only [← min_div_div_right (by positivity : (0:ℝ) ≤ 10^12)]
      ring_nf
    refine hi.trans (le_trans (le_of_eq ?_) (read_ceil _ a))
    simp only [read, scale, Int.cast_max, Int.cast_mul, Int.cast_pow, Int.cast_ofNat]
    simp only [← max_div_div_right (by positivity : (0:ℝ) ≤ 10^12)]
    ring_nf

private theorem Has.sqr (h : Has b x) : Has b.sqr (x^2) := by
    rw [sq]
    exact h.mul h

private theorem Has.div (h : Has b x) (k : Has c y) (p : 0 < c.lo) :
        Has (b/c) (x/y) := by
    rw [div_eq_mul_inv]
    refine h.mul (c := reciprocal c) ?_
    have l : 0 < read c.lo := by unfold read; positivity
    have m := l.trans_le k.1
    have n : 0 < c.hi := by
        have t := m.trans_le k.2
        unfold read at t
        exact_mod_cast (div_pos_iff_of_pos_right (by norm_num : (0:ℝ) < 10^12)).mp t
    constructor
    · refine le_trans (read_floor _ n) (le_trans (le_of_eq ?_) (one_div_le_one_div_of_le m k.2)
          |>.trans_eq (one_div y))
      norm_num [read, scale]
      field_simp
      norm_num
    rw [← one_div]
    refine (one_div_le_one_div_of_le l k.1).trans (le_trans (le_of_eq ?_) (read_ceil _ p))
    norm_num [read, scale]
    field_simp
    norm_num


private instance : Neg Box := ⟨fun b => ⟨-b.hi,-b.lo⟩⟩
private instance : OfNat Box 0 := ⟨pt 0⟩
private instance instOneBox : OfNat Box 1 := ⟨pt scale⟩

private theorem zero : Has 0 0 := point (by norm_num [read])
private theorem unit : Has 1 1 := point (by norm_num [read,scale])

private theorem Has.neg (h : Has b x) : Has (-b) (-x) := by
    change read (-b.hi) ≤ -x ∧ -x ≤ read (-b.lo)
    simpa only [read, Int.cast_neg, neg_div] using And.intro (neg_le_neg h.2) (neg_le_neg h.1)

private def Box.nn (b : Box) : Box := ⟨max 0 b.lo,b.hi⟩
private theorem Has.nn (h : Has b x) (p : 0 ≤ x) : Has b.nn x :=
    ⟨by simpa [Box.nn,read,← max_div_div_right (by positivity : (0:ℝ) ≤ 10^12)]
        using max_le p h.1,h.2⟩

private def Box.nat (n : ℕ) : Box := pt (n*scale)
private theorem has_nat (n : ℕ) : Has (Box.nat n) n := point (by
    simp only [read,scale,Int.cast_mul,Int.cast_natCast,Int.cast_pow,Int.cast_ofNat]
    ring)

private def powB (b : Box) : ℕ → Box
    | 0 => 1
    | n+1 => powB b n * b

private theorem Has.pow (h : Has b x) (n : ℕ) : Has (powB b n) (x^n) := by
    induction n with
    | zero => simpa [powB] using unit
    | succ n ih => rw [pow_succ,powB]; exact ih.mul h

/- The consecutive moment ratio R_j satisfies R_j = j d / (a + v R_(j+1)/d).
The variables below absorb the scale d. The last ratio is bounded using positivity. -/
private def descend (z w : Box) (n : ℕ) : ℕ → Box
    | 0 => ⟨0,(Box.nat n * z).hi⟩
    | depth+1 =>
        Box.nat (n-depth-1) * z / (1 + (w * descend z w n depth).nn)

private theorem pos_den (b : Box) : 0 < ((1:Box) + b.nn).lo := by
    change 0 < scale + max 0 b.lo
    exact add_pos_of_pos_of_nonneg (by norm_num [scale]) (le_max_left _ _)

private def gr (a v d : ℝ) (n : ℕ) := d * gm a v n / gm a v (n-1)

private theorem gr_eq {d : ℝ} (ha : 0 < a) (hv : 0 ≤ v) (hd : 0 < d) (n : ℕ) :
        gr a v d (n+1) = ((n:ℝ)+1)*(d/a)/(1+v/(a*d)*gr a v d (n+2)) := by
    have p := gm_pos ha hv n
    have q := gm_pos ha hv (n+1)
    have r := gm_pos ha hv (n+2)
    have k := gm_rec ha hv (n+1)
    simp only [Nat.add_sub_cancel,Nat.cast_add,Nat.cast_one,zero_pow (Nat.succ_ne_zero n),
        add_zero] at k
    unfold gr
    simp only [Nat.add_sub_cancel,show n+2-1 = n+1 by omega]
    have qq : 0 < 1+v/(a*d)*(d*gm a v (n+2)/gm a v (n+1)) := by positivity
    rw [eq_div_iff qq.ne']
    field_simp
    linarith only [k]

private theorem gr_pos {d : ℝ} (ha : 0 < a) (hv : 0 ≤ v) (hd : 0 < d) (n : ℕ) :
        0 < gr a v d n := div_pos (mul_pos hd (gm_pos ha hv _)) (gm_pos ha hv _)

private theorem descend_ok {d : ℝ} {z w : Box} (ha : 0 < a) (hv : 0 ≤ v) (hd : 0 < d)
        (hz : Has z (d/a)) (hw : Has w (v/(a*d))) (n m : ℕ) (hm : m < n) :
        Has (descend z w n m) (gr a v d (n-m)) := by
    have g := gr_pos ha hv hd
    have r (j : ℕ) : 0 ≤ v/(a*d)*gr a v d j :=
        mul_nonneg (by positivity) (g j).le
    induction m with
    | zero =>
        rw [Nat.sub_zero,descend]
        refine ⟨by simpa [read] using (g n).le, le_trans ?_ ((has_nat n).mul hz).2⟩
        cases n with
        | zero => omega
        | succ n =>
            rw [gr_eq ha hv hd, Nat.cast_add,Nat.cast_one]
            exact div_le_self (by positivity) (le_add_of_nonneg_right (r _))
    | succ m ih =>
        rw [descend]
        have t := (hw.mul (ih (by omega))).nn (r _)
        have k := ((has_nat (n-m-1)).mul hz).div (unit.add t) (pos_den _)
        obtain ⟨j,hj⟩ : ∃ j, n-m = j+2 := ⟨n-m-2,by omega⟩
        rw [show n-(m+1) = j+1 by omega,gr_eq ha hv hd,hj,show j+2-1 = j+1 by omega]
        rw [hj,show j+2-1 = j+1 by omega,Nat.cast_add,Nat.cast_one] at k
        exact k

private def mg (z w z₀ : Box) (N : ℕ) : ℕ → Box
    | 0 => z₀ / (1 + (w * descend z w N (N-1)).nn)
    | j+1 => mg z w z₀ N j * descend z w N (N-(j+1))

private theorem mg_ok {d s : ℝ} {z w z₀ : Box} (ha : 0 < a) (hv : 0 ≤ v) (hd : 0 < d)
        (hz : Has z (d/a)) (hw : Has w (v/(a*d))) (h₀ : Has z₀ (s/a))
        {N : ℕ} (hN : 0 < N) (j : ℕ) (hj : j ≤ N) :
        Has (mg z w z₀ N j) (s*d^j*gm a v j) := by
    have get (i : ℕ) (hi : 0 < i) (hi' : i ≤ N) :
            Has (descend z w N (N-i)) (gr a v d i) := by
        simpa only [Nat.sub_sub_self hi'] using descend_ok ha hv hd hz hw N (N-i) (by omega)
    induction j with
    | zero =>
        have f := hw.mul (get 1 (by decide) hN)
        have g := gr_pos ha hv hd 1
        have t := h₀.div (unit.add (f.nn (by positivity))) (pos_den _)
        rw [show s*d^0*gm a v 0 = s/a/(1+v/(a*d)*gr a v d 1) from ?_]
        · exact t
        have p := gm_pos ha hv 0
        have q := gm_pos ha hv 1
        have e := gm_rec ha hv 0
        norm_num at e
        simp only [gr, Nat.sub_self]
        rw [eq_div_iff (by positivity)]
        field_simp
        linear_combination s * e
    | succ j ih =>
        rw [mg,show s*d^(j+1)*gm a v (j+1) = s*d^j*gm a v j * gr a v d (j+1) by
            simp only [gr,Nat.add_sub_cancel,pow_succ]
            have := gm_pos ha hv j
            field_simp]
        exact (ih (by omega)).mul (get _ (by omega) hj)

/- Upper and lower polynomial bounds for the three reciprocal powers.
Substituting z = 1/(1+y) turns the checks into coefficient signs. -/
private def coeffs : ℕ → List ℤ
    | 1 => [99988569,-99794239,98353909,-92272519,76268861,-49382716,21216278,-4389575]
    | 2 => [99969672,-199332794,293327942,-360080747,353816215,-250986909,110690457,-22434164]
    | _ => [99932015,-298232378,578788538,-862342322,965763010,-745618435,346174458,-72032872]

private def tol : ℕ → ℤ
    | 1 => 11500
    | 2 => 30400
    | _ => 68100

private def peval (z : ℝ) : List ℤ → ℝ
    | [] => 0
    | h::t => h/10^8 + z*peval z t

private theorem fit (p : ℕ) (hp : p = 1 ∨ p = 2 ∨ p = 3) {z : ℝ}
        (hz : 0 < z) (hu : z ≤ 1) :
        let q := peval z (coeffs p)
        let e := (tol p:ℝ)/10^8
        q-e ≤ (1/(1+z))^p ∧ (1/(1+z))^p ≤ q+e := by
    let y := 1/z-1
    have hy : 0 ≤ y := sub_nonneg.mpr ((le_div_iff₀ hz).mpr (by linarith))
    have he : z = 1/(1+y) := by unfold y; field_simp; ring
    rw [he]
    rcases hp with rfl|rfl|rfl <;>
        norm_num only [coeffs,peval,tol,Int.cast_ofNat,Int.cast_neg] <;>
        constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

private def sc : ℕ := 1000000000000
private def scaled (n : ℕ) : ℝ := n / 10^12
private def cUp (p q : ℕ) := p / q + 1

private theorem scaled_int (n : ℕ) : scaled n = read n := by simp [scaled,read]

private theorem scaled_div (p q : ℕ) (hq : 0 < q) :
        scaled (p/q) ≤ (p:ℝ)/q/10^12 ∧ (p:ℝ)/q/10^12 ≤ scaled (cUp p q) := by
    have z : (p:ℝ)/q ≤ ((cUp p q:ℕ):ℝ) := by
        rw [div_le_iff₀ (by positivity)]
        exact_mod_cast (Nat.lt_mul_div_succ p hq).le.trans_eq (mul_comm _ _)
    exact ⟨div_le_div_of_nonneg_right (Nat.cast_div_le) (by positivity),
        div_le_div_of_nonneg_right z (by positivity)⟩

private def bracket (p : ℕ × ℕ) (x : ℝ) := scaled p.1 ≤ x ∧ x ≤ scaled p.2

private def link (A V n : ℕ) (x : ℕ × ℕ) : ℕ × ℕ :=
    let y := n * sc * sc * sc
    (y / (A*sc+V*x.2), cUp y (A*sc+V*x.1))

private theorem link_ok {A V : ℕ} (ha : 0 < A) (n : ℕ) {p : ℕ × ℕ}
        (hx : bracket p x) :
        bracket (link A V n p) (n/(scaled A + scaled V*x)) := by
    have hp : 0 < scaled A := by unfold scaled; positivity
    have hv : 0 ≤ scaled V := by unfold scaled; positivity
    have hz : 0 ≤ x := le_trans (by unfold scaled; positivity) hx.1
    have f (t : ℕ) :
            scaled (n*sc*sc*sc / (A*sc+V*t)) ≤ n/(scaled A + scaled V*scaled t) ∧
            n/(scaled A + scaled V*scaled t) ≤ scaled (cUp (n*sc*sc*sc) (A*sc+V*t)) := by
        have h := scaled_div (n*sc*sc*sc) (A*sc+V*t) (by unfold sc; positivity)
        have e : ((n*sc*sc*sc:ℕ):ℝ) / ((A*sc+V*t:ℕ):ℝ) / 10^12 =
                n/(scaled A + scaled V*scaled t) := by
            unfold sc scaled
            push_cast
            field_simp
            ring
        rwa [e] at h
    have l : 0 ≤ scaled p.1 := by unfold scaled; positivity
    exact ⟨(f _).1.trans (div_le_div_of_nonneg_left (by positivity) (by positivity)
            (add_le_add le_rfl (mul_le_mul_of_nonneg_left hx.2 hv))),
        le_trans (div_le_div_of_nonneg_left (by positivity) (by positivity)
            (add_le_add le_rfl (mul_le_mul_of_nonneg_left hx.1 hv))) (f _).2⟩

private def back (A V : ℕ) : ℕ → ℕ × ℕ
    | 0 => (0,(link A V 12 (0,0)).2)
    | m+1 => link A V (12-(m+1)) (back A V m)

private theorem back_ok {A V : ℕ} (ha : 0 < A) (m : ℕ) (hm : m < 12) :
        bracket (back A V m) (gr (scaled A) (scaled V) 1 (12-m)) := by
    have hp : 0 < scaled A := by unfold scaled; positivity
    have hv : 0 ≤ scaled V := by unfold scaled; positivity
    have k := gr_pos hp hv (show (0:ℝ) < 1 by norm_num)
    have r (n : ℕ) : gr (scaled A) (scaled V) 1 (n+1) =
            ((n:ℝ)+1)/(scaled A + scaled V*gr (scaled A) (scaled V) 1 (n+2)) := by
        rw [gr_eq hp hv (by norm_num)]
        have := k (n+2)
        field_simp
    induction m with
    | zero =>
        have z : bracket (0,0) 0 := by simp [bracket,scaled]
        have h := link_ok (V := V) ha 12 z
        refine ⟨by simpa [back,scaled] using (k 12).le,le_trans ?_ h.2⟩
        rw [show 12-0 = 11+1 by decide, r 11]
        norm_num
        exact div_le_div_of_nonneg_left (by norm_num) hp
            (le_add_of_nonneg_right (mul_nonneg hv (k _).le))
    | succ m ih =>
        have h := link_ok (V := V) ha (12-(m+1)) (ih (by omega))
        rw [back]
        convert h using 1
        obtain ⟨j,hj⟩ : ∃ j, 12-(m+1) = j+1 := ⟨11-m-1,by omega⟩
        rw [hj, r,show 12-m = j+2 by omega,Nat.cast_add,Nat.cast_one]

private def gnum (A V : ℕ) : ℕ → ℕ × ℕ
    | 0 => link A V 1 (back A V 11)
    | j+1 =>
        let p := gnum A V j
        let q := back A V (12-(j+1))
        (p.1*q.1/sc,cUp (p.2*q.2) sc)

private theorem gnum_ok {A V : ℕ} (ha : 0 < A) (j : ℕ) (hj : j ≤ 5) :
        bracket (gnum A V j) (gm (scaled A) (scaled V) j) := by
    have hp : 0 < scaled A := by unfold scaled; positivity
    have hv : 0 ≤ scaled V := by unfold scaled; positivity
    induction j with
    | zero =>
        have h := link_ok (V := V) ha 1 (back_ok (V := V) ha 11 (by decide))
        have e := gm_rec hp hv 0
        norm_num at e
        rw [gnum]
        convert h using 1
        have := gm_pos hp hv 0
        norm_num [gr]
        rw [← one_div,eq_div_iff (by have := gm_pos hp hv 1; positivity)]
        field_simp
        linarith only [e]
    | succ j ih =>
        have h := ih (by omega)
        have b := back_ok (V := V) ha (12-(j+1)) (by omega)
        rw [show 12-(12-(j+1)) = j+1 by omega] at b
        have f (u v : ℕ) : scaled (u*v/sc) ≤ scaled u * scaled v ∧
                scaled u * scaled v ≤ scaled (cUp (u*v) sc) := by
            have t := scaled_div (u*v) sc (by decide)
            have e : ((u*v:ℕ):ℝ)/(sc:ℝ)/10^12 = scaled u * scaled v := by
                unfold sc scaled
                push_cast
                ring
            rwa [e] at t
        have e : gm (scaled A) (scaled V) (j+1) =
                gm (scaled A) (scaled V) j * gr (scaled A) (scaled V) 1 (j+1) := by
            simp only [gr,Nat.add_sub_cancel,one_mul]
            exact (mul_div_cancel₀ _ (gm_pos hp hv _).ne').symm
        rw [e,gnum]
        exact ⟨(f _ _).1.trans (mul_le_mul h.1 b.1 (by unfold scaled; positivity)
                (gm_pos hp hv _).le),
            (mul_le_mul h.2 b.2 (gr_pos hp hv (by norm_num) _).le
                (by unfold scaled; positivity)).trans (f _ _).2⟩

private def atom (A V : ℤ) (j : ℕ) : Box :=
    let p := gnum A.toNat V.toNat j
    ⟨p.1,p.2⟩

private theorem atom_ok {A V : ℤ} (h : 0 < A) (hv : 0 ≤ V) (j : ℕ) (hj : j ≤ 5) :
        Has (atom A V j) (gm (read A) (read V) j) := by
    have e := gnum_ok (V := V.toNat) (show 0 < A.toNat by omega) j hj
    simpa only [bracket,scaled_int, Int.toNat_of_nonneg h.le, Int.toNat_of_nonneg hv,
        atom,Has] using e

private def delta : ℤ := 998000000000
private def decay (t : ℝ) := exp (-(0.998*t))

private def pcost (A V : ℤ) (j : ℕ) : List ℤ → Box
    | [] => 0
    | h::t => pt (h*10000)*atom A V j + pcost (A+delta) V j t

private theorem dec8 (h : ℤ) : Has (pt (h*10000)) (h/10^8) :=
    point (by unfold read; push_cast; ring)

private theorem pcost_ok {A V : ℤ} (h : 0 < A) (hv : 0 ≤ V)
        (j : ℕ) (hj : j ≤ 5) (cs : List ℤ) :
        let f := fun t => t^j * bell (read A) (read V) t * peval (decay t) cs
        IntegrableOn f (Ioi 0) ∧ Has (pcost A V j cs) (∫ t in Ioi (0:ℝ), f t) := by
    induction cs generalizing A with
    | nil => simpa [peval,pcost] using zero
    | cons c cs ih =>
        have ha : 0 < read A := by unfold read; positivity
        have hV : 0 ≤ read V := by unfold read; positivity
        obtain ⟨i,b⟩ := ih (A := A+delta) (by unfold delta; omega)
        have l := (bell_int ha hV j).const_mul ((c:ℝ)/10^8)
        have eq (t : ℝ) : t^j * bell (read A) (read V) t * peval (decay t) (c::cs) =
                (c:ℝ)/10^8 * (t^j * bell (read A) (read V) t) +
                t^j * bell (read (A+delta)) (read V) t * peval (decay t) cs := by
            have e : bell (read (A+delta)) (read V) t = bell (read A) (read V) t * decay t := by
                unfold bell decay read delta
                rw [← exp_add]
                push_cast
                congr 1
                ring
            rw [e,peval]
            ring
        dsimp only
        simp_rw [eq]
        refine ⟨l.add i,?_⟩
        rw [integral_add l i,integral_const_mul]
        exact ((dec8 c).mul (atom_ok h hv j hj)).add b


private def rfun (p : ℕ) (t : ℝ) := (1/(1+decay t))^p
private def pad (b : Box) : Box := ⟨-b.hi,b.hi⟩

private theorem pad_spec {z : ℝ} (h : Has b x) (k : Has c y) (e : |z-x| ≤ y) :
        Has (b+pad c) z := by
    have l := abs_le.mp (e.trans k.2)
    have u : Has (pad c) (z-x) := by
        change read (-c.hi) ≤ _ ∧ _ ≤ read c.hi
        simpa only [read,Int.cast_neg,neg_div] using l
    simpa only [add_sub_cancel] using h.add u

private def rcost (p : ℕ) (A V : ℤ) (j : ℕ) :=
    pcost A V j (coeffs p) + pad (pt (tol p*10000)*atom A V j)

private def Counts (b : Box) (f : ℝ → ℝ) :=
    IntegrableOn f (Ioi 0) ∧ Has b (∫ t in Ioi (0:ℝ), f t)

private theorem rcost_ok {A V : ℤ} (h : 0 < A) (hv : 0 ≤ V)
        (j : ℕ) (hj : j ≤ 5) (p : ℕ) (hp : p = 1 ∨ p = 2 ∨ p = 3) :
        Counts (rcost p A V j) (fun t => t^j * bell (read A) (read V) t * rfun p t) := by
    let f t := t^j * bell (read A) (read V) t
    have i : IntegrableOn f (Ioi 0) := bell_int (by unfold read; positivity)
        (by unfold read; positivity) j
    have m (t : ℝ) (ht : t ∈ Ioi (0:ℝ)) : 0 ≤ f t := by
        have := mem_Ioi.mp ht
        unfold f bell
        positivity
    have u : IntegrableOn (fun t => f t * rfun p t) (Ioi 0) := by
        apply i.mono' (by unfold f bell rfun decay; fun_prop)
        filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
        have l := m t ht
        unfold rfun decay
        rw [Real.norm_of_nonneg (by positivity)]
        exact mul_le_of_le_one_right l (pow_le_one₀ (by positivity)
            ((div_le_one (by positivity)).mpr (by linarith [exp_pos (-(0.998*t))])))
    obtain ⟨k,g⟩ := pcost_ok h hv j hj (coeffs p)
    refine ⟨u,pad_spec g ((dec8 _).mul (atom_ok h hv j hj)) ?_⟩
    change |(∫ t in Ioi (0:ℝ), f t * rfun p t) -
        (∫ t in Ioi (0:ℝ), f t * peval (decay t) (coeffs p))| ≤
        (tol p:ℝ)/10^8 * ∫ t in Ioi (0:ℝ), f t
    rw [← integral_sub u k,← integral_const_mul,← Real.norm_eq_abs]
    apply norm_integral_le_of_norm_le (i.const_mul _)
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
    have q := fit p hp (z := decay t) (exp_pos _)
        (exp_le_one_iff.mpr (by linarith [mem_Ioi.mp ht]))
    rw [Real.norm_eq_abs, ← mul_sub, abs_mul, abs_of_nonneg (m t ht),mul_comm _ (f t)]
    apply mul_le_mul_of_nonneg_left _ (m t ht)
    unfold rfun
    exact abs_le.mpr ⟨by linarith [q.1],by linarith [q.2]⟩

variable {f g : ℝ → ℝ}

private theorem Counts.add (h : Counts b f) (k : Counts c g) :
        Counts (b+c) (fun t => f t + g t) := by
    refine ⟨h.1.add k.1,?_⟩
    rw [integral_add h.1 k.1]
    exact h.2.add k.2

private theorem Counts.sub (h : Counts b f) (k : Counts c g) :
        Counts (b-c) (fun t => f t - g t) := by
    refine ⟨h.1.sub k.1,?_⟩
    rw [integral_sub h.1 k.1]
    exact h.2.sub k.2

private theorem Counts.mul (h : Has b x) (k : Counts c g) :
        Counts (b*c) (fun t => x * g t) := by
    refine ⟨k.1.const_mul x,?_⟩
    rw [integral_const_mul]
    exact h.mul k.2

private theorem Counts.eq (h : Counts b f) (k : ∀ t, f t = g t) : Counts b g :=
    funext k ▸ h

private inductive Term where
    | H | S | T | U

private def shape (pos : Bool) (t : ℝ) : Term → ℝ
    | .H => rfun 1 t
    | .S => if pos then rfun 1 t + rfun 2 t else rfun 1 t - rfun 2 t
    | .T => t * rfun 2 t
    | .U => 2*t*(if pos then rfun 3 t else rfun 2 t - rfun 3 t)

private def cost (pos : Bool) (A V : ℤ) (j : ℕ) : Term → Box
    | .H => rcost 1 A V j
    | .S => if pos then rcost 1 A V j + rcost 2 A V j else rcost 1 A V j - rcost 2 A V j
    | .T => rcost 2 A V (j+1)
    | .U => Box.nat 2 * (if pos then rcost 3 A V (j+1)
            else rcost 2 A V (j+1) - rcost 3 A V (j+1))

private theorem cost_ok {A V : ℤ} (h : 0 < A) (hv : 0 ≤ V) (pos : Bool)
        (j : ℕ) (hj : j ≤ 4) (i : Term) :
        Counts (cost pos A V j i)
            (fun t => t^j * bell (read A) (read V) t * shape pos t i) := by
    have a := rcost_ok h hv j (by omega) 1 (by simp)
    have b := rcost_ok h hv j (by omega) 2 (by simp)
    have c := rcost_ok h hv (j+1) (by omega) 2 (by simp)
    have d := rcost_ok h hv (j+1) (by omega) 3 (by simp)
    cases i with
    | H => exact a
    | S =>
        cases pos
        · exact (a.sub b).eq (fun t => by simp [shape,mul_sub])
        exact (a.add b).eq (fun t => by simp [shape,mul_add])
    | T => exact c.eq (fun t => by simp only [shape]; ring)
    | U =>
        cases pos
        · exact (Counts.mul (has_nat 2) (c.sub d)).eq (fun t => by simp [shape]; ring)
        exact (Counts.mul (has_nat 2) d).eq (fun t => by simp [shape]; ring)


/- A pair of integrable envelopes controls a projection for all admissible
profiles, without any measurability requirement on the selected profile. -/
private structure State where
    a : ℝ
    m : ℝ
    o : ℝ
    d : ℝ
    e : ℝ
    w : ℝ

private def State.h (s : State) := Cloud.logistic s.o
private def thick (k t : ℝ) := 1+3*k*|k*t|

private structure Regular (k t : ℝ) (s : State) : Prop where
    gain : |s.a-1| ≤ 0.56*k^2
    top : s.a ≤ 1+0.30*k^2
    mean : |s.m| ≤ 0.30*k^2
    odds : |s.o-0.998*t| ≤ 0.0063*|t|
    motion : |s.d|+|s.e| ≤ thick k t
    speed : |s.w| ≤ thick k t * |t|

private structure Outer (t : ℝ) (s : State) : Prop where
    far : t ≤ -38
    gain : |s.a| ≤ 1.107
    mean : |s.m| ≤ 0.107
    odds : s.o ≤ 0.946*t-1.748
    motion : |s.d|+|s.e| ≤ (1+|t|)^2
    speed : |s.w| ≤ (1+|t|)^2 * |t|

private def Valid (k t : ℝ) (s : State) := Regular k t s ∨ Outer t s
private def ideal (t : ℝ) : State := ⟨1,0,0.998*t,0,0,0⟩
private def chosen (k t : ℝ) (s : State) : State := by
    classical
    exact if Regular k t s then s else ideal t

private theorem good {k : ℝ} (hk : 0 ≤ k) (t : ℝ) (s : State) :
        Regular k t (chosen k t s) := by
    unfold chosen
    split
    · assumption
    constructor <;> simp [ideal,thick] <;> positivity

private abbrev Field := ℝ → State → ℝ
private def Holds (k : ℝ) (B : Box) (F : Field) : Prop :=
    ∃ l u : ℝ → ℝ, Integrable l ∧ Integrable u ∧
        read B.lo ≤ (∫ t, l t) ∧ (∫ t, u t) ≤ read B.hi ∧
        ∀ t s, Valid k t s → l t ≤ F t s ∧ F t s ≤ u t

private def Major (k : ℝ) (B : Box) (F : Field) : Prop :=
    ∃ u : ℝ → ℝ, Integrable u ∧ (∫ t, u t) ≤ read B.hi ∧
        ∀ t s, Valid k t s → F t s ≤ u t

variable {k r b₀ : ℝ} {F G : Field} {B C : Box}

private theorem Holds.major (h : Holds k B F) : Major k B F := by
    obtain ⟨_,u,_,i,_,q,a⟩ := h
    exact ⟨u,i,q,fun t s w => (a t s w).2⟩

private theorem Holds.eq (h : Holds k B F) (e : ∀ t s, F t s = G t s) :
        Holds k B G := (show F = G from funext fun t => funext (e t)) ▸ h

private theorem Holds.add (h : Holds k B F) (g : Holds k C G) :
        Holds k (B+C) (fun t s => F t s + G t s) := by
    obtain ⟨l,u,i,j,p,q,a⟩ := h
    obtain ⟨m,v,i',j',p',q',a'⟩ := g
    refine ⟨fun t => l t+m t,fun t => u t+v t,i.add i',j.add j',?_,?_,fun t s w =>
        ⟨add_le_add (a t s w).1 (a' t s w).1, add_le_add (a t s w).2 (a' t s w).2⟩⟩
    · rw [integral_add i i']
      change read (B.lo+C.lo) ≤ _
      simpa only [read,Int.cast_add,add_div] using add_le_add p p'
    · rw [integral_add j j']
      change _ ≤ read (B.hi+C.hi)
      simpa only [read,Int.cast_add,add_div] using add_le_add q q'

private theorem Holds.neg (h : Holds k B F) : Holds k (-B) (fun t s => -F t s) := by
    obtain ⟨l,u,i,j,p,q,a⟩ := h
    refine ⟨fun t => -u t,fun t => -l t,j.neg,i.neg,?_,?_,fun t s w =>
        ⟨neg_le_neg (a t s w).2,neg_le_neg (a t s w).1⟩⟩
    · rw [integral_neg]
      change read (-B.hi) ≤ _
      simpa only [read,Int.cast_neg,neg_div] using neg_le_neg q
    rw [integral_neg]
    change _ ≤ read (-B.lo)
    simpa only [read,Int.cast_neg,neg_div] using neg_le_neg p

private theorem Holds.sub (h : Holds k B F) (g : Holds k C G) :
        Holds k (B-C) (fun t s => F t s - G t s) := by
    have z : B-C = B + -C := by
        change Box.mk (B.lo-C.hi) (B.hi-C.lo) = Box.mk (B.lo + -C.hi) (B.hi + -C.lo)
        simp only [sub_eq_add_neg]
    rw [z]
    exact (h.add g.neg).eq fun _ _ => (sub_eq_add_neg _ _).symm

private theorem Holds.mul (h : Holds k B F) (hk : 0 ≤ k) (hx : Has C x) :
        Holds k (C*B) (fun t s => x*F t s) := by
    obtain ⟨l,u,i,j,p,q,a⟩ := h
    have y : (∫ t, l t) ≤ ∫ t, u t := by
        apply integral_mono i j
        intro t
        have e := a t _ (Or.inl (good hk t (ideal t)))
        exact e.1.trans e.2
    have m := hx.mul (show Has B (∫ t, l t) from ⟨p,y.trans q⟩)
    have n := hx.mul (show Has B (∫ t, u t) from ⟨p.trans y,q⟩)
    rcases le_total 0 x with e|e
    · refine ⟨fun t => x*l t,fun t => x*u t,i.const_mul _,j.const_mul _,
          by rw [integral_const_mul]; exact m.1,by rw [integral_const_mul]; exact n.2,?_⟩
      exact fun t s w => ⟨mul_le_mul_of_nonneg_left (a t s w).1 e,
          mul_le_mul_of_nonneg_left (a t s w).2 e⟩
    refine ⟨fun t => x*u t,fun t => x*l t,j.const_mul _,i.const_mul _,
        by rw [integral_const_mul]; exact n.1,by rw [integral_const_mul]; exact m.2,?_⟩
    exact fun t s w => ⟨mul_le_mul_of_nonpos_left (a t s w).2 e,
        mul_le_mul_of_nonpos_left (a t s w).1 e⟩

private theorem Major.mono (h : Major k B F) (g : ∀ t s, Valid k t s → G t s ≤ F t s) :
        Major k B G := by
    obtain ⟨u,i,q,a⟩ := h
    exact ⟨u,i,q,fun t s w => (g t s w).trans (a t s w)⟩

private theorem Major.add (h : Major k B F) (g : Major k C G) :
        Major k (B+C) (fun t s => F t s + G t s) := by
    obtain ⟨u,i,q,a⟩ := h
    obtain ⟨v,j,p,b⟩ := g
    refine ⟨fun t => u t+v t,i.add j,?_,fun t s w => add_le_add (a t s w) (b t s w)⟩
    rw [integral_add i j]
    change _ ≤ read (B.hi+C.hi)
    simpa only [read,Int.cast_add,add_div] using add_le_add q p

private theorem Major.mul (h : Major k B F) (hx : Has C x) (p : 0 ≤ x) :
        Major k (C*B) (fun t s => x*F t s) := by
    obtain ⟨u,i,q,a⟩ := h
    refine ⟨fun t => x*u t,i.const_mul _,?_,fun t s w => mul_le_mul_of_nonneg_left (a t s w) p⟩
    rw [integral_const_mul]
    refine (mul_le_mul_of_nonneg_left q p).trans ?_
    have m := (hx.mul (point (n := B.hi) rfl)).2
    refine m.trans (read_le ?_)
    change -(-(max (max _ _) (max _ _))/scale) ≤ -(-(max (max _ _) (max _ _))/scale)
    apply neg_le_neg
    apply Int.ediv_le_ediv (by norm_num [scale])
    exact neg_le_neg (max_le_max (max_le (le_max_right _ _) (le_max_right _ _))
        (max_le (le_max_right _ _) (le_max_right _ _)))

private theorem Major.symmetric (h : Major k B F) (e : ∀ t s, Valid k t s → |G t s| ≤ F t s) :
        Holds k (pad B) G := by
    obtain ⟨u,i,q,a⟩ := h
    refine ⟨fun t => -u t,u,i.neg,i,?_,q,fun t s w => abs_le.mp ((e t s w).trans (a t s w))⟩
    rw [integral_neg]
    change read (-B.hi) ≤ _
    simpa only [read,Int.cast_neg,neg_div] using neg_le_neg q

/- The dimensionless parameters are k = 1/D, r = (c+u)/D, b = u/D
and a = 1/(c+u). The box at the origin uses the closed bound on a. -/
private structure Cell where
    k : Box
    r : Box
    b : Box
    a : Box

private def Cell.varB (c : Cell) := c.k*c.k
private def Cell.step (c : Cell) (j : ℕ) := mg c.a c.a 1 12 j

private def Cell.half (c : Cell) (pos : Bool) (j : ℕ) (i : Term) : Box :=
    let R := if pos then c.r else -c.r
    let L := cost pos (1010600000000+R.hi) c.varB.hi j i
    let U := cost pos (985400000000+R.lo) c.varB.lo j i
    ⟨L.lo,U.hi⟩

private def Term.plain : Term → Bool
    | .H | .S => true
    | _ => false

private def Cell.residual (c : Cell) (j : ℕ) (i : Term) : Box :=
    let p := c.half true j i
    let n := c.half false j i
    let s := if i.plain then -p else p
    let t := if i.plain then n else -n
    (powB c.k j*c.r)*(s + (if j%2 = 0 then t else -t))

private def Cell.mag (c : Cell) (j : ℕ) (i : Term) : Box :=
    let p := c.half true j i
    let n := c.half false j i
    if i.plain then (powB c.k j*c.r)*n + c.step j
    else (powB c.k j*c.r)*(p+n)

private def Cell.metric (c : Cell) (j : ℕ) (i : Term) : Box :=
    c.mag j i + (Box.nat 3*c.k)*c.mag (j+1) i

private inductive Mode where
    | Q | L | DQ | DL | VQ | VL

private def Cell.error (c : Cell) (j : ℕ) (i : Mode) : Box :=
    let a := 1 + dec 30 2 * c.varB
    let e := dec 56 2 * c.varB
    let m := dec 30 2 * c.varB
    let h := c.b+m
    let two := Box.nat 2
    let x := two*(c.b*e+m*a)
    let y := (a+1)*e
    let z := two*(two*c.b*e+m*(two*a-1))
    let f := c.mag j
    let g := c.metric j
    match i with
    | .Q => x*f .H + y*f .S
    | .L => e*f .H
    | .DQ => z*f .H + two*a*e*f .S + x*f .T + y*f .U
    | .DL => two*e*f .H + e*f .T
    | .VQ => two*(a+h)*g .H + two*h*a*g .T + a*a*g .U
    | .VL => g .H + a*g .T

private def Cell.center (c : Cell) (j : ℕ) (i : Mode) : Box :=
    let f := c.residual j
    match i with
    | .Q => f .S + Box.nat 2*c.b*f .H
    | .L => f .H
    | .DQ => f .U + Box.nat 2*c.b*(f .T - f .H)
    | .DL => f .T - f .H
    | .VQ | .VL => 0

private def Mode.tail : Mode → Box
    | .VQ | .VL => dec 2 3
    | _ => dec 1 6

private def Cell.mom (c : Cell) (i : Mode) (j : ℕ) :=
    c.center j i + pad (c.error j i + i.tail*powB (Box.nat 5) j)

private def Cell.Z (c : Cell) (i : Mode) (j : ℕ) := c.mom i j + c.a*c.mom i (j+1)
private def Cell.W (c : Cell) (i : Mode) := c.a*c.mom i 0 - c.Z i 1

private def Cell.J (c : Cell) :=
    1 + c.Z .Q 0 - Box.nat 2*c.k*(c.a*(c.step 0+c.mom .L 0))
private def Cell.Q (c : Cell) := c.a*(c.step 0+c.mom .Q 0)
private def Cell.cross (c : Cell) :=
    c.W .Q + Box.nat 2*c.k*(c.a*(c.mom .L 1 + c.step 1))
private def Cell.D (c : Cell) :=
    c.Z .DQ 0 - Box.nat 2*c.k*(c.a*(c.mom .DL 0-c.step 0))
private def Cell.V (c : Cell) := c.Z .VQ 0 - Box.nat 2*c.k*(c.a*c.mom .VL 0)
private def Cell.QC (c : Cell) := -(c.a*(c.step 1+c.mom .Q 1))
private def Cell.QD (c : Cell) := c.a*c.mom .DQ 0
private def Cell.QV (c : Cell) := c.a*c.mom .VQ 0
private def Cell.U (c : Cell) := c.cross + Box.nat 2*c.k*(c.Z .L 0+1)
private def Cell.UC (c : Cell) :=
    c.Z .Q 2 - Box.nat 2*c.a*c.mom .Q 1 +
        Box.nat 2*c.k*(c.W .L - c.a*(c.mom .L 2 + c.step 2))
private def Cell.UD (c : Cell) :=
    c.W .DQ + Box.nat 2*c.k*(c.a*(c.mom .DL 1-c.step 1)) +
        Box.nat 2*c.k*(c.Z .DL 0-1)
private def Cell.UV (c : Cell) :=
    c.W .VQ + Box.nat 2*c.k*(c.a*c.mom .VL 1) + Box.nat 2*c.k*c.Z .VL 0

private def Box.fits (x : Box) (l h : ℤ) : Bool :=
    decide (l*1000000000 ≤ x.lo ∧ x.hi ≤ h*1000000000)

private def Box.trim (x : Box) (l h : ℤ) : Box :=
    ⟨max (l*1000000000) x.lo,min x.hi (h*1000000000)⟩

private def Cell.first (c : Cell) : Bool :=
    let j := c.J.trim 650 1010
    let o := (c.Q/j).trim (-4) 440
    (c.cross/j).fits (-70) 30 && (c.D/j).fits (-10) 470 && (c.V/j).fits (-6100) 6100 &&
    ((c.QC-o*c.cross)/j).fits (-170) 3 && ((c.QD-o*c.D)/j).fits (-190) 15 &&
    ((c.QV-o*c.V)/j).fits (-4400) 4400

private def Cell.last (c : Cell) : Bool :=
    c.U.fits (-10) 460 && c.UC.fits (-10) 140 && c.UD.fits (-1020) 10 &&
        c.UV.fits (-3900) 3900

private def make (zero : Bool) (k r : Box) : Cell :=
    let b := if zero then 0 else
        (⟨max 0 (r.lo-380000000000), min 107000000000 (r.hi-(dec 254 2*k).lo)⟩ : Box)
    let a : Box := ⟨k.lo*scale/r.hi,if r.lo ≤ 0 then 394000000000
        else min 394000000000 (-(-(k.hi*scale)/r.lo))⟩
    ⟨k,r,b,a⟩

private def leaf (z : Bool) (k r : Box) : Bool :=
    decide (r.hi*scale < 2540000000000*k.lo) ||
        if z then (make z k r).first else (make z k r).last

private structure Region (c : Cell) (k r b : ℝ) : Prop where
    kp : 0 < k
    ku : k ≤ 0.12
    rp : 0 < r
    ru : r ≤ 0.487
    bp : 0 ≤ b
    bu : b ≤ 0.107
    kbox : Has c.k k
    rbox : Has c.r r
    bbox : Has c.b b
    abox : Has c.a (k/r)
    var : 0 ≤ c.varB.lo
    small : -487000000000 ≤ c.r.lo
    large : c.r.hi ≤ 487000000000

private def Term.cut (pos : Bool) (t y : ℝ) : Term → ℝ
    | .H => y
    | .S => if pos then y*(1+(1-y)) else y*y
    | .T => t*y*(1-y)
    | .U => 2*t*y*(1-y)*(if pos then 1-y else y)

private theorem logistic_le {u z : ℝ} (h : u ≤ z) : Cloud.logistic u ≤ Cloud.logistic z := by
    unfold Cloud.logistic
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    linarith only [exp_le_exp.mpr h]

private theorem logistic_reflect (u : ℝ) : Cloud.logistic (-u) = 1-Cloud.logistic u := by
    unfold Cloud.logistic
    rw [exp_neg]
    field_simp
    ring

private theorem logistic_lip {u z d : ℝ} (hd : 0 ≤ d) (h : u-z ≤ d) :
        Cloud.logistic u ≤ exp d * Cloud.logistic z := by
    rcases le_total u z with w|w
    · exact (logistic_le w).trans
          (le_mul_of_one_le_left (logistic_mem _).1 (one_le_exp_iff.mpr hd))
    unfold Cloud.logistic
    rw [← mul_div_assoc,← exp_add]
    exact div_le_div₀ (exp_pos _).le (exp_le_exp.mpr (by linarith))
        (by positivity) (by linarith [exp_le_exp.mpr w])

private theorem cut_cmp (pos : Bool) (i : Term) {u z d t : ℝ}
        (ht : 0 ≤ t) (hd : 0 ≤ d) (e : |u-z| ≤ d) :
        Term.cut pos t (Cloud.logistic u) i ≤
        exp (2*d)*Term.cut pos t (Cloud.logistic z) i := by
    have E := one_le_exp_iff.mpr hd
    have a := logistic_mem u
    have b := logistic_mem z
    have l := logistic_lip hd (abs_le.mp e).2
    have r := logistic_lip (u := -u) (z := -z) hd (by linarith [(abs_le.mp e).1])
    rw [logistic_reflect,logistic_reflect] at r
    have p := a.1
    have q := b.1
    have i₁ := sub_nonneg.mpr a.2
    have i₂ := sub_nonneg.mpr b.2
    have s : 1+(1-Cloud.logistic u) ≤ exp d*(1+(1-Cloud.logistic z)) := by linarith
    rw [two_mul,exp_add]
    cases i with
    | H =>
        simp only [Term.cut]
        rw [mul_assoc]
        exact l.trans (le_mul_of_one_le_left (by positivity) E)
    | S =>
        cases pos
        · simpa only [Term.cut,Bool.false_eq_true,if_false,mul_mul_mul_comm (exp d)
              (Cloud.logistic z) (exp d)] using mul_le_mul l l p (by positivity)
        simp only [Term.cut,if_true]
        linarith only [mul_le_mul l s (by positivity) (by positivity)]
    | T =>
        simp only [Term.cut]
        linarith only [mul_le_mul_of_nonneg_left (mul_le_mul l r i₁ (by positivity)) ht]
    | U =>
        have w : (if pos then 1-Cloud.logistic u else Cloud.logistic u) ≤
                exp d*(if pos then 1-Cloud.logistic z else Cloud.logistic z) := by
            cases pos <;> first | exact l | exact r
        have o : 0 ≤ (if pos then 1-Cloud.logistic u else Cloud.logistic u) := by
            split <;> assumption
        have m : Cloud.logistic u * (1-Cloud.logistic u) ≤
                exp d * (Cloud.logistic z * (1-Cloud.logistic z)) := by
            rcases le_total (Cloud.logistic u) (Cloud.logistic z) with j|j
            · linarith only [mul_le_mul j r i₁ q]
            linarith only [mul_le_mul l (sub_le_sub_left j 1) i₁ (by positivity)]
        unfold Term.cut
        linarith only [mul_le_mul_of_nonneg_left (mul_le_mul m w o (by positivity)) ht]

private theorem cut_eq (pos : Bool) (t : ℝ) (i : Term) :
        Term.cut pos t (Cloud.logistic (-(0.998*t))) i = decay t * shape pos t i := by
    change Term.cut pos t (decay t / (1+decay t)) i = _
    have p : 0 < decay t := exp_pos _
    cases i <;> cases pos <;> simp [Term.cut,shape,rfun] <;> field_simp <;> ring

private def flipAt (pos : Bool) (x : ℝ) := if pos then x else -x
private def localCut (k : ℝ) (pos : Bool) (t : ℝ) (s : State) (i : Term) :=
    Term.cut pos t (Cloud.logistic (-flipAt pos (chosen k (flipAt pos t) s).o)) i

private theorem near_cut {k : ℝ} (hk : 0 ≤ k) (pos : Bool) (t : ℝ) (ht : 0 ≤ t)
        (s : State) (i : Term) :
        let w := localCut k pos t s i
        exp (-(1.0106*t)) * shape pos t i ≤ w ∧
        w ≤ exp (-(0.9854*t)) * shape pos t i := by
    let u := -flipAt pos (chosen k (flipAt pos t) s).o
    have h : |u - -(0.998*t)| ≤ 0.0063*t := by
        have p := (good hk (flipAt pos t) s).odds
        unfold u
        cases pos <;> simp only [flipAt, Bool.false_eq_true, if_true, if_false,abs_neg,
            abs_of_nonneg ht] at p ⊢ <;> rw [abs_le] at p ⊢ <;> constructor <;> linarith
    have d : 0 ≤ 0.0063*t := by positivity
    have a := cut_cmp pos i ht d h
    have b := cut_cmp (u := -(0.998*t)) (z := u) pos i ht d (by rwa [abs_sub_comm])
    rw [cut_eq,← mul_assoc,decay,← exp_add] at a
    rw [cut_eq,decay] at b
    refine ⟨?_,by convert a using 3; ring⟩
    apply le_of_mul_le_mul_left _ (exp_pos (2*(0.0063*t)))
    rw [← mul_assoc,← exp_add,show 2*(0.0063*t) + -(1.0106*t) = -(0.998*t) by ring]
    exact b

private theorem combine_integrals {f g : ℝ → ℝ} (hf : IntegrableOn f (Ioi 0))
        (hg : IntegrableOn g (Ioi 0)) :
        let w x := if 0 < x then f x else g (-x)
        Integrable w ∧ (∫ x, w x) = (∫ x in Ioi (0:ℝ), f x) + ∫ x in Ioi (0:ℝ), g x := by
    intro w
    have a : EqOn w f (Ioi 0) := fun x hx => if_pos (mem_Ioi.mp hx)
    have r : IntegrableOn w (Ioi 0) := hf.congr_fun a.symm measurableSet_Ioi
    have s : IntegrableOn w (Iic 0) := by
        rw [integrableOn_Iic_iff_integrableOn_Iio]
        have h' := hg.comp_neg
        rw [neg_Ioi, neg_zero] at h'
        exact h'.congr_fun (fun x hx => (if_neg (not_lt.mpr (mem_Iio.mp hx).le)).symm)
            measurableSet_Iio
    constructor
    · apply integrableOn_univ.mp
      rw [← Iic_union_Ioi (a := (0:ℝ))]
      exact integrableOn_union.mpr ⟨s,r⟩
    have k := integral_comp_neg_Ioi 0 w
    rw [neg_zero] at k
    rw [← setIntegral_univ, ← Iic_union_Ioi (a := (0:ℝ)),
        setIntegral_union (disjoint_left.mpr fun x hx hy => (mem_Ioi.mp hy).not_ge (mem_Iic.mp hx))
            measurableSet_Ioi s r, setIntegral_congr_fun measurableSet_Ioi a, ← k, add_comm]
    congr 1
    apply setIntegral_congr_fun measurableSet_Ioi
    intro x hx
    simp [w,(mem_Ioi.mp hx).le]

private def onlySide (pos : Bool) (f : Field) : Field :=
    fun t s => if 0 < t then (if pos then f t s else 0)
        else (if pos then 0 else f (-t) s)

private theorem half_integral (pos : Bool) (h : IntegrableOn f (Ioi 0)) :
        let g := fun t => onlySide pos (fun x _ => f x) t (ideal t)
        Integrable g ∧ (∫ t, g t) = ∫ t in Ioi (0:ℝ), f t := by
    have z : IntegrableOn (fun _ => (0:ℝ)) (Ioi (0:ℝ)) := integrable_zero _ _ _
    cases pos
    · simpa [onlySide] using combine_integrals z h
    simpa [onlySide] using combine_integrals h z

private theorem half_holds (pos : Bool) (hl : IntegrableOn f (Ioi 0))
        (hu : IntegrableOn g (Ioi 0))
        (a : read B.lo ≤ ∫ t in Ioi (0:ℝ), f t)
        (b : (∫ t in Ioi (0:ℝ), g t) ≤ read B.hi)
        (h : ∀ t, 0 ≤ t → ∀ s, f t ≤ F t s ∧ F t s ≤ g t) :
        Holds k B (onlySide pos F) := by
    obtain ⟨i,u⟩ := half_integral pos hl
    obtain ⟨j,v⟩ := half_integral pos hu
    refine ⟨_,_,i,j,a.trans_eq u.symm,v.trans_le b,?_⟩
    intro t s _
    unfold onlySide
    split
    · next ht =>
        cases pos
        · exact ⟨le_rfl,le_rfl⟩
        exact h t ht.le s
    next ht =>
        cases pos
        · exact h (-t) (by linarith) s
        exact ⟨le_rfl,le_rfl⟩

private def weight (k r : ℝ) (j : ℕ) (t : ℝ) := (k*t)^j*r*bell r (k^2) t
private def stair (t : ℝ) := if 0 < t then (1:ℝ) else 0

variable {c₀ : Cell}

private theorem step_holds (h : Region c₀ k r b₀) (j : ℕ) (hj : j ≤ 4) :
        Holds k (c₀.step j) (fun t _ => weight k r j t * stair t) := by
    have q := mg_ok h.rp (sq_nonneg k) h.kp h.abox (w := c₀.a)
        (by rw [show k^2/(r*k) = k/r by have := h.kp; have := h.rp; field_simp]; exact h.abox)
        (s := r) (z₀ := 1) (by rw [div_self h.rp.ne']; exact unit)
        (N := 12) (by norm_num) j (by omega)
    have i := (bell_int h.rp (sq_nonneg k) j).const_mul (r*k^j)
    have z := half_holds (k := k) (B := c₀.step j) true i i
        (by rw [integral_const_mul]; exact q.1) (by rw [integral_const_mul]; exact q.2)
        (F := fun t _ => r*k^j*(t^j * bell r (k^2) t)) (fun _ _ _ => ⟨le_rfl,le_rfl⟩)
    apply z.eq
    intro t s
    simp only [weight,stair,onlySide,if_true]
    split <;> ring

private theorem step_boundary (h : Region c₀ k r b₀) (j : ℕ) :
        Holds k (if j = 0 then 1 else 0)
        (fun t _ => (weight k r j t + k/r * weight k r (j+1) t -
            (j:ℝ)*(k/r)*weight k r (j-1) t)*stair t) := by
    have p := h.kp
    have q := h.rp
    let a (n : ℕ) (t : ℝ) := r*k^n * (t^n*bell r (k^2) t)
    have f (n : ℕ) : IntegrableOn (a n) (Ioi 0) :=
        (bell_int q (sq_nonneg k) n).const_mul (r*k^n)
    let g t := a j t + k/r*a (j+1) t
    have i := f j
    have l := (f (j+1)).const_mul (k/r)
    have gi : IntegrableOn g (Ioi 0) := i.add l
    have e : (∫ t in Ioi (0:ℝ), g t) =
            (j:ℝ)*(k/r)*(∫ t in Ioi (0:ℝ), a (j-1) t) + (0:ℝ)^j := by
        unfold g a
        rw [integral_add i l,integral_const_mul,integral_const_mul,
            integral_const_mul,integral_const_mul]
        have recu := gm_rec q (sq_nonneg k) j
        unfold gm at recu
        cases j with
        | zero =>
            norm_num at recu ⊢
            field_simp
            linarith only [recu]
        | succ n =>
            simp only [zero_pow (Nat.succ_ne_zero n),Nat.add_sub_cancel] at recu ⊢
            field_simp
            linear_combination k^(n+1) * recu
    let u t := g t - (j:ℝ)*(k/r)*a (j-1) t
    have l' := (f (j-1)).const_mul ((j:ℝ)*(k/r))
    have ui : IntegrableOn u (Ioi 0) := gi.sub l'
    have ht : Has (if j = 0 then 1 else 0) (∫ t in Ioi (0:ℝ), u t) := by
        unfold u
        rw [integral_sub gi l',integral_const_mul,e,add_sub_cancel_left]
        split
        · next z => simpa [z] using unit
        next z => rw [zero_pow z]; exact zero
    apply (half_holds (k := k) (F := fun t _ => u t) true ui ui ht.1 ht.2
        (fun _ _ _ => ⟨le_rfl,le_rfl⟩)).eq
    intro t s
    simp only [weight,stair,onlySide,if_true,u,g,a]
    split <;> ring

private def halfTerm (k r : ℝ) (j : ℕ) (i : Term) (pos : Bool) : Field :=
    onlySide pos fun t s => t^j * bell (flipAt pos r) (k^2) t * localCut k pos t s i

private theorem cut_nn (pos : Bool) (t : ℝ) (ht : 0 ≤ t) (o : ℝ) (i : Term) :
        0 ≤ Term.cut pos t (Cloud.logistic o) i := by
    have a := (logistic_mem o).1
    have b := sub_nonneg.mpr (logistic_mem o).2
    cases i <;> cases pos <;> simp only [Term.cut,if_true, Bool.false_eq_true,if_false] <;>
        positivity

private theorem combine_bounds (pos : Bool) (h : Counts B f) (u : Counts C g)
        (a : ∀ t, 0 ≤ t → ∀ s, f t ≤ F t s ∧ F t s ≤ g t) :
        Holds k ⟨B.lo,C.hi⟩ (onlySide pos F) :=
    half_holds pos h.1 u.1 h.2.1 u.2.2 a

private theorem half_ok (h : Region c₀ k r b₀) (pos : Bool) (j : ℕ) (hj : j ≤ 4) (i : Term) :
        Holds k (c₀.half pos j i) (halfTerm k r j i pos) := by
    let R := if pos then c₀.r else -c₀.r
    have Rb : Has R (flipAt pos r) := by cases pos <;> first | exact h.rbox.neg | exact h.rbox
    have vl := h.var
    have vb : Has c₀.varB (k^2) := h.kbox.sqr
    have vh : 0 ≤ c₀.varB.hi := by
        have := vb.2
        unfold read at this
        have e := (sq_nonneg k).trans this
        have w : (0:ℝ) ≤ c₀.varB.hi := by linarith
        exact_mod_cast w
    have a : 0 < 985400000000+R.lo := by
        have := h.small
        have := h.large
        cases pos
        · change 0 < 985400000000 + -c₀.r.hi
          omega
        change 0 < 985400000000 + c₀.r.lo
        omega
    have d : 0 < 1010600000000+R.hi := by
        have e := Rb.1.trans Rb.2
        unfold read at e
        have w : R.lo ≤ R.hi := by
            exact_mod_cast (div_le_div_iff_of_pos_right (by positivity : (0:ℝ) < 10^12)).mp e
        omega
    have l := cost_ok d vh pos j hj i
    have u := cost_ok a vl pos j hj i
    refine combine_bounds (F := fun t s =>
        t^j * bell (flipAt pos r) (k^2) t * localCut k pos t s i) pos l u ?_
    intro t ht s
    have m := near_cut h.kp.le pos t ht s i
    have nn : 0 ≤ shape pos t i := by
        apply nonneg_of_mul_nonneg_right _ (show 0 < decay t from exp_pos _)
        rw [← cut_eq]
        exact cut_nn pos t ht _ i
    have w : 0 ≤ t^j * bell (flipAt pos r) (k^2) t := by unfold bell; positivity
    constructor
    · refine le_trans ?_ (mul_le_mul_of_nonneg_left m.1 w)
      rw [← mul_assoc, mul_assoc (t^j) (bell _ _ _) (exp _)]
      apply mul_le_mul_of_nonneg_right _ nn
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      unfold bell
      rw [← exp_add,exp_le_exp]
      have e : read (1010600000000+R.hi) = 1.0106+read R.hi := by
          unfold read; push_cast; ring
      rw [e]
      linarith only [mul_le_mul_of_nonneg_right Rb.2 ht,
          mul_le_mul_of_nonneg_right vb.2 (sq_nonneg t)]
    refine (mul_le_mul_of_nonneg_left m.2 w).trans ?_
    rw [← mul_assoc (t^j * _) (exp _),mul_assoc (t^j) (bell _ _ _) (exp _)]
    apply mul_le_mul_of_nonneg_right _ nn
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    unfold bell
    rw [← exp_add,exp_le_exp]
    have e : read (985400000000+R.lo) = 0.9854+read R.lo := by
        unfold read; push_cast; ring
    rw [e]
    linarith only [mul_le_mul_of_nonneg_right Rb.1 ht,
        mul_le_mul_of_nonneg_right vb.1 (sq_nonneg t)]

private def Term.fn (i : Term) (t y : ℝ) : ℝ :=
    match i with
    | .H => y
    | .S => y*y
    | .T => t*y*(1-y)
    | .U => 2*t*y*(1-y)*y

private def Term.step (i : Term) (t : ℝ) := if i.plain then stair t else 0
private def base (k : ℝ) (i : Term) (t : ℝ) (s : State) := i.fn t (chosen k t s).h

private theorem res_ok (h : Region c₀ k r b₀) (j : ℕ) (hj : j ≤ 4) (i : Term) :
        Holds k (c₀.residual j i) (fun t s => weight k r j t * (base k i t s - i.step t)) := by
    have p := half_ok h true j hj i
    have n := half_ok h false j hj i
    have a : Holds k (if i.plain then -c₀.half true j i else c₀.half true j i)
            (fun t s => if i.plain then -halfTerm k r j i true t s
                else halfTerm k r j i true t s) := by
        split
        · next e => simpa only [e,if_true] using p.neg
        next e => simpa only [e,if_false] using p
    have b : Holds k (if i.plain then c₀.half false j i else -c₀.half false j i)
            (fun t s => if i.plain then halfTerm k r j i false t s
                else -halfTerm k r j i false t s) := by
        split
        · next e => simpa only [e,if_true] using n
        next e => simpa only [e,if_false] using n.neg
    have w := (h.kbox.pow j).mul h.rbox
    unfold Cell.residual
    dsimp only
    by_cases e : j%2 = 0
    · rw [if_pos e]
      apply ((a.add b).mul h.kp.le w).eq
      ·
        intro t s
        have pw : (-t)^j = t^j := (even_iff_two_dvd.mpr (Nat.dvd_of_mod_eq_zero e)).neg_pow t
        have bw : bell (-r) (k^2) (-t) = bell r (k^2) t := by unfold bell; ring_nf
        by_cases z : 0 < t <;> cases i <;>
            simp [halfTerm,onlySide,localCut,flipAt,base,Term.fn,Term.cut,Term.step,Term.plain,
                weight,stair,State.h,z,logistic_reflect,pw,bw,mul_pow] <;> ring
    · rw [if_neg e]
      apply ((a.add b.neg).mul h.kp.le w).eq
      ·
        intro t s
        have pw : (-t)^j = -(t^j) := (Nat.odd_iff.mpr (by omega : j%2 = 1)).neg_pow t
        have bw : bell (-r) (k^2) (-t) = bell r (k^2) t := by unfold bell; ring_nf
        by_cases z : 0 < t <;> cases i <;>
            simp [halfTerm,onlySide,localCut,flipAt,base,Term.fn,Term.cut,Term.step,Term.plain,
                weight,stair,State.h,z,logistic_reflect,pw,bw,mul_pow] <;> ring

private theorem mag_ok (h : Region c₀ k r b₀) (j : ℕ) (hj : j ≤ 4) (i : Term) :
        Major k (c₀.mag j i) (fun t s => |weight k r j t| * |base k i t s|) := by
    have p := half_ok h true j hj i
    have n := half_ok h false j hj i
    have w := (h.kbox.pow j).mul h.rbox
    have kp := h.kp
    have rp := h.rp
    have eq (t : ℝ) : |weight k r j t| = k^j*r*(|t|^j*bell r (k^2) t) := by
        have e : 0 < bell r (k^2) t := exp_pos _
        rw [weight,abs_mul,abs_mul,abs_pow,abs_mul,abs_of_pos kp,abs_of_pos rp,
            abs_of_pos e,mul_pow]
        ring
    have bw (t : ℝ) : bell (-r) (k^2) (-t) = bell r (k^2) t := by unfold bell; ring_nf
    unfold Cell.mag
    dsimp only
    split
    · next e =>
        apply ((n.mul kp.le w).major.add (step_holds h j hj).major).mono
        intro t s _
        have v := logistic_mem (chosen k t s).o
        have a := v.1
        have b := v.2
        have u : |base k i t s| ≤ 1 := by
            cases i <;> simp [Term.plain] at e
            · show |Cloud.logistic _| ≤ 1
              rwa [abs_of_nonneg a]
            change |Cloud.logistic _ * Cloud.logistic _| ≤ 1
            rw [abs_of_nonneg (mul_nonneg a a)]
            exact mul_le_one₀ b a b
        by_cases z : 0 < t
        · have l : 0 ≤ weight k r j t := by unfold weight bell; positivity
          simp only [halfTerm,onlySide,stair,if_pos z,Bool.false_eq_true,if_false,mul_zero,
              zero_add,mul_one,abs_of_nonneg l]
          exact mul_le_of_le_one_right l u
        rw [eq,abs_of_nonpos (not_lt.mp z)]
        cases i <;> simp [Term.plain] at e
        · simp [halfTerm,onlySide,localCut,flipAt,base,Term.fn,Term.cut,stair,z,State.h,
              abs_of_nonneg a,bw]
          exact le_of_eq (by ring)
        simp [halfTerm,onlySide,localCut,flipAt,base,Term.fn,Term.cut,stair,z,State.h,
            abs_of_nonneg (mul_nonneg a a),bw]
        exact le_of_eq (by ring)
    next e =>
        apply (((p.add n).mul kp.le w).major).mono
        intro t s _
        have v := logistic_mem (chosen k t s).o
        have a := v.1
        have b := sub_nonneg.mpr v.2
        rw [eq]
        by_cases z : 0 < t
        · cases i <;> simp [Term.plain] at e
          all_goals
            simp [halfTerm,onlySide,localCut,flipAt,base,Term.fn,Term.cut,z,State.h,
                abs_mul,abs_of_pos z,abs_of_nonneg a,abs_of_nonneg b,logistic_reflect]
            exact le_of_eq (by ring)
        have u := not_lt.mp z
        cases i <;> simp [Term.plain] at e
        all_goals
          simp [halfTerm,onlySide,localCut,flipAt,base,Term.fn,Term.cut,z,State.h,
              abs_mul,abs_of_nonpos u,abs_of_nonneg a,abs_of_nonneg b,bw]
          exact le_of_eq (by ring)

private theorem metric_ok (h : Region c₀ k r b₀) (j : ℕ) (hj : j ≤ 3) (i : Term) :
        Major k (c₀.metric j i) (fun t s => |weight k r j t| * (thick k t*|base k i t s|)) := by
    have m := (has_nat 3).mul h.kbox
    have kp := h.kp
    apply ((mag_ok h j (by omega) i).add
        ((mag_ok h (j+1) (by omega) i).mul m (by positivity))).mono
    intro t s _
    apply le_of_eq
    simp only [weight,thick,abs_mul,abs_pow,pow_succ]
    push_cast
    ring

/- The six rows write the profile variation as a fixed part plus a
pointwise error. The two metric rows have been multiplied by D. -/
private def Mode.value (i : Mode) (b t : ℝ) (s : State) : ℝ :=
    let H := s.h
    let S := H*H
    let T := t*H*(1-H)
    let U := 2*t*H*(1-H)*H
    let A := s.a
    let M := s.m
    let R := s.w*H*(1-H)
    match i with
    | .Q => A^2*S + 2*(b-M)*A*H
    | .L => A*H
    | .DQ => A^2*U + 2*(b-M)*A*T + 2*A*(1-A)*S + 2*(b-M)*(1-2*A)*H
    | .DL => A*T + (1-2*A)*H
    | .VQ => 2*((s.d-s.e)*(A*H+b-M)-s.d*A)*H + 2*(b-M)*A*R + A*A*(2*R*H)
    | .VL => (s.d-s.e)*H + A*R

private def Mode.main (i : Mode) (b t y : ℝ) : ℝ :=
    match i with
    | .Q => Term.fn .S t y + 2*b*y
    | .L => y
    | .DQ => Term.fn .U t y + 2*b*(Term.fn .T t y-y)
    | .DL => Term.fn .T t y-y
    | .VQ | .VL => 0

private def Mode.unitStep (i : Mode) (b : ℝ) : ℝ :=
    match i with
    | .Q => 1+2*b
    | .L => 1
    | .DQ => -(2*b)
    | .DL => -1
    | .VQ | .VL => 0

private def Mode.allow (i : Mode) (k b t y : ℝ) : ℝ :=
    let a := 1+0.30*k^2
    let e := 0.56*k^2
    let m := 0.30*k^2
    let h := b+m
    let x := 2*(b*e+m*a)
    let u := (a+1)*e
    let z := 2*(2*b*e+m*(2*a-1))
    let f (j : Term) := |j.fn t y|
    let g (j : Term) := thick k t*f j
    match i with
    | .Q => x*f .H + u*f .S
    | .L => e*f .H
    | .DQ => z*f .H + 2*a*e*f .S + x*f .T + u*f .U
    | .DL => 2*e*f .H + e*f .T
    | .VQ => 2*(a+h)*g .H + 2*h*a*g .T + a*a*g .U
    | .VL => g .H + a*g .T

private theorem abs_prod {p q x y : ℝ} (a : |x| ≤ p) (b : |y| ≤ q) :
        |x*y| ≤ p*q := by
    rw [abs_mul]
    exact mul_le_mul a b (abs_nonneg _) ((abs_nonneg _).trans a)

private theorem abs_sum {p q x y : ℝ} (a : |x| ≤ p) (b : |y| ≤ q) :
        |x+y| ≤ p+q := (abs_add_le _ _).trans (add_le_add a b)

private theorem ab {x : ℝ} (h : 0 ≤ x) : |x| ≤ x := (abs_of_nonneg h).le

private theorem regular_error (h : Region c₀ k r b₀) {t : ℝ} {s : State}
        (g : Regular k t s) (i : Mode) :
        |i.value b₀ t s - i.main b₀ t s.h| ≤ i.allow k b₀ t s.h := by
    let a := 1+0.30*k^2
    let e := 0.56*k^2
    let m := 0.30*k^2
    have ap : 0 ≤ s.a := by nlinarith [(abs_le.mp g.gain).1,h.ku,h.kp]
    have au : |s.a| ≤ a := (abs_of_nonneg ap).le.trans g.top
    have bp := h.bp
    have ba := ab bp
    have two := ab (by norm_num : (0:ℝ) ≤ 2)
    have d : |1-s.a| ≤ e := by rw [abs_sub_comm]; exact g.gain
    have j : |1-2*s.a| ≤ 2*a-1 := by
        unfold a
        rw [abs_le]
        constructor <;> nlinarith [g.top]
    have x : |2*(b₀-s.m)*s.a-2*b₀| ≤ 2*(b₀*e+m*a) := by
        rw [show 2*(b₀-s.m)*s.a-2*b₀ = 2*(b₀*(s.a-1)+(-s.m)*s.a) by ring]
        exact abs_prod two (abs_sum (abs_prod ba g.gain) (abs_prod
            (by rw [abs_neg]; exact g.mean) au))
    have y : |s.a^2-1| ≤ (a+1)*e := by
        rw [show s.a^2-1=(s.a+1)*(s.a-1) by ring]
        exact abs_prod (abs_sum au (ab zero_le_one)) g.gain
    have z : |2*(b₀-s.m)*(1-2*s.a)+2*b₀| ≤ 2*(2*b₀*e+m*(2*a-1)) := by
        rw [show 2*(b₀-s.m)*(1-2*s.a)+2*b₀ =
            2*(2*b₀*(1-s.a)+(-s.m)*(1-2*s.a)) by ring]
        exact abs_prod two (abs_sum (abs_prod (abs_prod two ba) d)
            (abs_prod (by rw [abs_neg]; exact g.mean) j))
    have eq (i : Term) : |i.fn t s.h| ≤ |i.fn t s.h| := le_rfl
    have R : |s.w*s.h*(1-s.h)| ≤ thick k t*|Term.fn .T t s.h| := by
        simp only [Term.fn,abs_mul,← mul_assoc]
        gcongr
        exact g.speed
    have dm : |s.d-s.e| ≤ thick k t := (abs_sub _ _).trans g.motion
    cases i with
    | Q =>
        refine le_trans (le_of_eq ?_) (abs_sum (abs_prod x (eq .H)) (abs_prod y (eq .S)))
        simp only [Mode.value,Mode.main,Term.fn]
        congr 1
        ring
    | L =>
        refine le_trans (le_of_eq ?_) (abs_prod g.gain (eq .H))
        simp only [Mode.value,Mode.main,Term.fn]
        congr 1
        ring
    | DQ =>
        have l := abs_prod (abs_prod two au) d
        refine le_trans (le_of_eq ?_) (abs_sum (abs_sum (abs_sum (abs_prod z (eq .H))
            (abs_prod l (eq .S))) (abs_prod x (eq .T))) (abs_prod y (eq .U)))
        simp only [Mode.value,Mode.main,Term.fn]
        congr 1
        ring
    | DL =>
        have l := abs_prod two d
        refine le_trans (le_of_eq ?_) (abs_sum (abs_prod l (eq .H)) (abs_prod g.gain (eq .T)))
        simp only [Mode.value,Mode.main,Term.fn]
        congr 1
        ring
    | VL =>
        simp only [Mode.value,Mode.main,sub_zero]
        exact abs_sum (abs_prod dm (eq .H)) (abs_prod au R)
    | VQ =>
        have hh : s.h ∈ Icc (0:ℝ) 1 := logistic_mem s.o
        have hm : |b₀-s.m| ≤ b₀+m :=
            (abs_sub _ _).trans (add_le_add ba g.mean)
        have w : |(s.d-s.e)*s.a*s.h-s.d*s.a| ≤ a*thick k t := by
            have q : |s.h| ≤ 1 := (abs_of_nonneg hh.1).le.trans hh.2
            have v : |s.h-1| ≤ 1 := by rw [abs_le]; constructor <;> linarith [hh.1,hh.2]
            have l := abs_sum (abs_prod (le_refl |s.d|) v) (abs_prod (le_refl |-s.e|) q)
            rw [abs_neg,mul_one,mul_one] at l
            refine le_trans (le_of_eq ?_) (abs_prod au (l.trans g.motion))
            congr 1
            ring
        have u := abs_sum w (abs_prod hm dm)
        have l := abs_prod (abs_prod two u) (eq .H)
        have n := abs_prod (abs_prod (abs_prod two hm) au) R
        have o : |2*(s.w*s.h*(1-s.h))*s.h| ≤ thick k t*|Term.fn .U t s.h| := by
            refine (abs_prod (abs_prod two R) (le_refl |s.h|)).trans_eq ?_
            simp only [Term.fn,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2)]
            ring
        have goal := abs_sum (abs_sum l n) (abs_prod (abs_prod au au) o)
        apply le_trans (le_of_eq ?_) (goal.trans_eq ?_)
        · simp only [Mode.value,Mode.main,Term.fn]
          congr 1
          ring
        simp only [Mode.allow,a,m]
        ring

private def Mode.charge (i : Mode) : ℝ :=
    match i with
    | .VQ | .VL => 100000
    | _ => 55

private theorem outer_bound (h : Region c₀ k r b₀) {t : ℝ} {s : State} (f : Outer t s)
        (i : Mode) :
        |i.value b₀ t s| ≤ i.charge*(|t|/38)^3*exp (0.946*t-1.748) := by
    let u := |t|/38
    let H := exp (0.946*t-1.748)
    have eu : 1 ≤ u := by unfold u; linarith [neg_le_abs t,f.far]
    have up : 0 ≤ u := by linarith
    have hp : 0 < H := exp_pos _
    have y : |s.h| ≤ H := by
        rw [abs_of_nonneg (show 0 ≤ s.h from (logistic_mem _).1)]
        unfold State.h Cloud.logistic
        exact (div_le_self (exp_pos _).le (le_add_of_nonneg_right (exp_pos _).le)).trans
            (exp_le_exp.mpr f.odds)
    have small : |s.h| ≤ 0.01 := y.trans ((exp_le_exp.mpr
        (show 0.946*t-1.748 ≤ -5 by linarith [f.far])).trans (by exp_bound))
    have less : |1-s.h| ≤ 1 := by
        rw [abs_of_nonneg (sub_nonneg.mpr (show s.h ≤ 1 from (logistic_mem _).2))]
        exact sub_le_self _ (logistic_mem _).1
    have a : |s.a| ≤ 1.2 := f.gain.trans (by norm_num)
    have m : |b₀-s.m| ≤ 0.25 := (abs_sub _ _).trans (by
        rw [abs_of_nonneg h.bp]; linarith [f.mean,h.bu])
    have two := ab (by norm_num : (0:ℝ) ≤ 2)
    have A : |s.a^2| ≤ 1.44 := by
        rw [abs_pow]
        exact (pow_le_pow_left₀ (abs_nonneg _) a 2).trans (by norm_num)
    have s₁ : |1-s.a| ≤ 2.2 := (abs_sub _ _).trans (by norm_num; linarith)
    have s₂ : |1-2*s.a| ≤ 3.4 := (abs_sub _ _).trans (by
        rw [abs_one]; linarith [abs_prod two a])
    have X : |t| ≤ 38*u := by unfold u; linarith
    have d : |s.d|+|s.e| ≤ 1521*u^2 := f.motion.trans (by
        rw [show 1521*u^2 = (39*u)^2 by ring]
        exact pow_le_pow_left₀ (by positivity) (by linarith) 2)
    have w : |s.w| ≤ 1521*u^2*(38*u) := f.speed.trans
        (mul_le_mul (by rw [show 1521*u^2=(39*u)^2 by ring]
                        exact pow_le_pow_left₀ (by positivity) (by linarith) 2)
            X (abs_nonneg _) (by positivity))
    have E := (abs_sub s.d s.e).trans d
    have L := abs_prod (abs_prod w y) less
    have du : |s.d| ≤ 1521*u^2 := by linarith [abs_nonneg s.e]
    have ad := abs_sum (abs_prod a small) m
    have ad' : |s.a*s.h+b₀-s.m| ≤ 1.2*0.01+0.25 := by rw [add_sub_assoc]; exact ad
    have fd' : |(s.d-s.e)*(s.a*s.h+b₀-s.m)-s.d*s.a| ≤
            1521*u^2*(1.2*0.01+0.25)+1521*u^2*1.2 :=
        (abs_sub _ _).trans (add_le_add (abs_prod E ad') (abs_prod du a))
    have g₀ := mul_le_mul_of_nonneg_right eu hp.le
    have g₁ := mul_le_mul_of_nonneg_right eu (show 0 ≤ u*H by positivity)
    have g₂ := mul_le_mul_of_nonneg_right eu (show 0 ≤ u^2*H by positivity)
    have m₁ := abs_prod (abs_prod two m) a
    change _ ≤ i.charge*u^3*H
    cases i <;> simp only [Mode.value,Mode.charge]
    · linarith only [hp,g₀,g₁,g₂,abs_sum (abs_prod A (abs_prod y small)) (abs_prod m₁ y)]
    · linarith only [hp,g₀,g₁,g₂,abs_prod a y]
    · have g := abs_prod (abs_prod (abs_prod (abs_prod two X) y) less) small
      linarith only [hp,g₀,g₁,g₂,abs_sum (abs_sum (abs_sum (abs_prod A g)
          (abs_prod m₁ (abs_prod (abs_prod X y) less)))
          (abs_prod (abs_prod (abs_prod two a) s₁) (abs_prod y small)))
          (abs_prod (abs_prod (abs_prod two m) s₂) y)]
    · linarith only [hp,g₀,g₁,g₂,abs_sum (abs_prod a (abs_prod (abs_prod X y) less))
          (abs_prod s₂ y)]
    · linarith only [hp,g₀,g₁,g₂,abs_sum (abs_sum (abs_prod (abs_prod two fd') y)
          (abs_prod m₁ L)) (abs_prod (abs_prod a a) (abs_prod (abs_prod two L) small))]
    linarith only [hp,g₀,g₁,g₂,abs_sum (abs_prod E y) (abs_prod a L)]

private def beyond (t : ℝ) := (Iic (-38:ℝ)).indicator (fun x => exp (0.30*(x+38))) t

private theorem beyond_sum : Integrable beyond ∧ (∫ t, beyond t) = 1/0.30 := by
    have a : (0:ℝ) < 0.30 := by norm_num
    have i : IntegrableOn (fun t => exp (0.30*(t+38))) (Iic (-38:ℝ)) := by
        simp_rw [mul_add,exp_add]
        exact (integrableOn_exp_mul_Iic a _).mul_const _
    refine ⟨i.integrable_indicator measurableSet_Iic,?_⟩
    unfold beyond
    rw [integral_indicator measurableSet_Iic]
    simp_rw [mul_add,exp_add]
    rw [integral_mul_const,integral_exp_mul_Iic a,div_mul_eq_mul_div,← exp_add]
    norm_num

private theorem decay_bound (h : Region c₀ k r b₀) {t : ℝ} (ht : t ≤ -38)
        (j : ℕ) (hj : j ≤ 3) :
        (|t|/38)^j * (|t|/38)^3 * (bell r (k^2) t * exp (0.946*t-1.748)) ≤
            0.000000005 * beyond t := by
    rw [beyond,indicator_of_mem (mem_Iic.mpr ht),abs_of_nonpos (show t ≤ 0 by linarith),
        ← pow_add]
    have a : 1 ≤ -t/38 := by linarith
    have p := pow_le_pow_right₀ a (show j+3 ≤ 6 by omega)
    have b : -t/38 ≤ exp (-t/38-1) := by linarith only [Real.add_one_le_exp (-t/38-1)]
    have m := p.trans (pow_le_pow_left₀ (by linarith) b 6)
    rw [← exp_nat_mul] at m
    unfold bell
    refine (mul_le_mul_of_nonneg_right m (by positivity)).trans ?_
    rw [← exp_add,← exp_add]
    refine le_trans ?_ (mul_le_mul_of_nonneg_right
        (show exp (-19.19) ≤ 0.000000005 by exp_bound) (exp_pos _).le)
    rw [← exp_add,exp_le_exp]
    push_cast
    linarith only [ht,mul_le_mul_of_nonpos_right h.ru (show t ≤ 0 by linarith),
        mul_nonneg (sq_nonneg k) (sq_nonneg t)]

private def tailPrice (i : Mode) (j : ℕ) :=
    5^j * 0.487 * (2*i.charge) * 0.000000005

private theorem far_error (h : Region c₀ k r b₀) (j : ℕ) (hj : j ≤ 3) (i : Mode) :
        Major k (i.tail*powB (Box.nat 5) j)
            (fun t s => |weight k r j t| *
                |i.value b₀ t s - i.value b₀ t (chosen k t s)|) := by
    obtain ⟨m,e⟩ := beyond_sum
    refine ⟨fun t => tailPrice i j * beyond t,m.const_mul _,?_,?_⟩
    · rw [integral_const_mul,e]
      have g : 0.487 * (2*i.charge) * 0.000000005 * (1/0.30) ≤ read i.tail.hi := by
          cases i <;> norm_num [Mode.tail,Mode.charge,dec,pt,read]
      have n : Has i.tail (read i.tail.hi) := by
          cases i <;> exact point rfl
      have p := (n.mul ((has_nat 5).pow j)).2
      push_cast at p
      unfold tailPrice
      linarith only [p,mul_le_mul_of_nonneg_right
          g (by positivity : (0:ℝ) ≤ 5^j)]
    intro t s v
    have ch : 0 ≤ i.charge := by cases i <;> norm_num [Mode.charge]
    dsimp only [chosen]
    split
    · simp only [sub_self,abs_zero,mul_zero]
      have : 0 ≤ beyond t := by unfold beyond; apply indicator_nonneg; intros; positivity
      unfold tailPrice
      positivity
    next bad =>
        have f := v.resolve_left bad
        have z : Outer t (ideal t) := by
            constructor
            · exact f.far
            · norm_num [ideal]
            · norm_num [ideal]
            · simp only [ideal]; linarith [f.far]
            · simp [ideal]; positivity
            simp [ideal]; positivity
        have u : |i.value b₀ t s - i.value b₀ t (ideal t)| ≤
                2*i.charge*(|t|/38)^3*exp (0.946*t-1.748) := by
            refine (abs_sub _ _).trans ?_
            linarith only [outer_bound h f i,outer_bound h z i]
        have wt : |weight k r j t| ≤
                5^j*(|t|/38)^j*0.487*bell r (k^2) t := by
            have byk := h.kp
            rw [weight,abs_mul,abs_mul,abs_pow,abs_mul,abs_of_pos byk,abs_of_pos h.rp,
                abs_of_pos (show 0 < bell r (k^2) t from exp_pos _),← mul_pow]
            exact mul_le_mul_of_nonneg_right (mul_le_mul
                (pow_le_pow_left₀ (by positivity)
                    (by linarith [mul_le_mul_of_nonneg_right h.ku (abs_nonneg t),abs_nonneg t]) j)
                    h.ru h.rp.le (by positivity)) (exp_pos _).le
        refine (mul_le_mul wt u (abs_nonneg _) ((abs_nonneg _).trans wt)).trans ?_
        unfold tailPrice
        linarith only [mul_le_mul_of_nonneg_left (decay_bound h f.far j hj)
            (show (0:ℝ) ≤ 5^j*0.487*(2*i.charge) by positivity)]

private theorem err_ok (h : Region c₀ k r b₀) (j : ℕ) (hj : j ≤ 3) (i : Mode) :
        Major k (c₀.error j i) (fun t s => |weight k r j t| *
            i.allow k b₀ t (chosen k t s).h) := by
    have f := mag_ok h j (by omega)
    have g := metric_ok h j hj
    have two : Has (Box.nat 2) 2 := by simpa using has_nat 2
    have v : Has c₀.varB (k^2) := h.kbox.sqr
    have m := (show Has (dec 30 2) 0.30 by exact point (by norm_num [read])).mul v
    have e := (show Has (dec 56 2) 0.56 by exact point (by norm_num [read])).mul v
    have a := unit.add m
    have d := h.bbox.add m
    have x := two.mul ((h.bbox.mul e).add (m.mul a))
    have y := (a.add unit).mul e
    have l := (two.mul a).sub unit
    have z := two.mul (((two.mul h.bbox).mul e).add (m.mul l))
    have bp := h.bp
    have lp : 0 ≤ 2*(1+0.30*k^2)-1 := by nlinarith
    have zp : 0 ≤ 2*(2*b₀*(0.56*k^2)+0.30*k^2*(2*(1+0.30*k^2)-1)) := by positivity
    cases i with
    | Q =>
        apply (((f .H).mul x (by positivity)).add ((f .S).mul y (by positivity))).mono
        intros
        exact le_of_eq (by simp only [Mode.allow,base]; ring)
    | L =>
        apply ((f .H).mul e (by positivity)).mono
        intros
        exact le_of_eq (by simp only [Mode.allow,base]; ring)
    | DQ =>
        apply (((((f .H).mul z zp).add ((f .S).mul ((two.mul a).mul e) (by positivity))).add
            ((f .T).mul x (by positivity))).add ((f .U).mul y (by positivity))).mono
        intros
        exact le_of_eq (by simp only [Mode.allow,base]; ring)
    | DL =>
        apply (((f .H).mul (two.mul e) (by positivity)).add ((f .T).mul e (by positivity))).mono
        intros
        exact le_of_eq (by simp only [Mode.allow,base]; ring)
    | VQ =>
        apply ((((g .H).mul (two.mul (a.add d)) (by positivity)).add
            ((g .T).mul ((two.mul d).mul a) (by positivity))).add
            ((g .U).mul (a.mul a) (by positivity))).mono
        intros
        exact le_of_eq (by simp only [Mode.allow,base]; ring)
    | VL =>
        apply ((g .H).add ((g .T).mul a (by positivity))).mono
        intros
        exact le_of_eq (by simp only [Mode.allow,base]; ring)

private theorem holds_zero (k : ℝ) : Holds k 0 (fun _ _ => 0) :=
    ⟨fun _ => 0,fun _ => 0,integrable_zero _ _ _,integrable_zero _ _ _,
        by rw [integral_zero]; exact zero.1,by rw [integral_zero]; exact zero.2,
        fun _ _ _ => ⟨le_rfl,le_rfl⟩⟩

private theorem center_ok (h : Region c₀ k r b₀) (j : ℕ) (hj : j ≤ 3) (i : Mode) :
        Holds k (c₀.center j i) (fun t s => weight k r j t *
            (i.main b₀ t (chosen k t s).h - i.unitStep b₀*stair t)) := by
    have f := res_ok h j (by omega)
    have two : Has (Box.nat 2) 2 := by simpa using has_nat 2
    have a := two.mul h.bbox
    have u := (f .T).sub (f .H)
    cases i with
    | Q =>
        apply ((f .S).add ((f .H).mul h.kp.le a)).eq
        intros; simp only [base,Mode.main,Mode.unitStep,Term.fn,Term.step,Term.plain,if_true]; ring
    | L =>
        apply (f .H).eq
        intros; simp [base,Mode.main,Mode.unitStep,Term.fn,Term.step,Term.plain]
    | DQ =>
        apply ((f .U).add (u.mul h.kp.le a)).eq
        intros; simp [base,Mode.main,Mode.unitStep,Term.fn,Term.step,Term.plain]; ring
    | DL =>
        apply u.eq
        intros; simp [base,Mode.main,Mode.unitStep,Term.fn,Term.step,Term.plain]; ring
    | VQ | VL =>
        apply (holds_zero k).eq
        intros; simp [Mode.main,Mode.unitStep]

private def residual (k r b : ℝ) (i : Mode) (j : ℕ) : Field :=
    fun t s => weight k r j t * (i.value b t s - i.unitStep b*stair t)

private theorem mom_ok (h : Region c₀ k r b₀) (i : Mode) (j : ℕ) (hj : j ≤ 3) :
        Holds k (c₀.mom i j) (residual k r b₀ i j) := by
    have v := (err_ok h j hj i).add (far_error h j hj i)
    let f : Field := fun t s =>
        weight k r j t * (i.value b₀ t s - i.main b₀ t (chosen k t s).h)
    have e : Holds k (pad (c₀.error j i + i.tail*powB (Box.nat 5) j)) f := by
        apply v.symmetric
        intro t s _
        unfold f
        rw [abs_mul,← mul_add]
        apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
        have a := regular_error h (good h.kp.le t s) i
        exact (abs_sub_le _ (i.value b₀ t (chosen k t s)) _).trans
            ((add_le_add le_rfl a).trans_eq (add_comm _ _))
    apply ((center_ok h j hj i).add e).eq
    intros
    unfold f residual
    ring

private theorem Holds.adjust (h : Holds k B F) (j : Holds k 0 G) (hk : 0 ≤ k) (x : ℝ) :
        Holds k B (fun t s => F t s + x*G t s) := by
    obtain ⟨l,u,i,n,p,q,a⟩ := j
    have z : (∫ t, l t) ≤ ∫ t, u t := by
        apply integral_mono i n
        intro t
        have e := a t _ (Or.inl (good hk t (ideal t)))
        exact e.1.trans e.2
    have pl : (∫ t, l t) = 0 := le_antisymm (z.trans (q.trans zero.1)) (zero.2.trans p)
    have pu : (∫ t, u t) = 0 := le_antisymm (q.trans zero.1) (pl.symm.le.trans z)
    have y : Holds k 0 (fun t s => x*G t s) := by
        rcases le_total 0 x with hx|hx
        · refine ⟨fun t => x*l t,fun t => x*u t,i.const_mul _,n.const_mul _,
              by rw [integral_const_mul,pl,mul_zero]; exact zero.1,
              by rw [integral_const_mul,pu,mul_zero]; exact zero.2,fun t s w =>
                ⟨mul_le_mul_of_nonneg_left (a t s w).1 hx,
                    mul_le_mul_of_nonneg_left (a t s w).2 hx⟩⟩
        exact ⟨fun t => x*u t,fun t => x*l t,n.const_mul _,i.const_mul _,
            by rw [integral_const_mul,pu,mul_zero]; exact zero.1,
            by rw [integral_const_mul,pl,mul_zero]; exact zero.2,fun t s w =>
                ⟨mul_le_mul_of_nonpos_left (a t s w).2 hx,
                    mul_le_mul_of_nonpos_left (a t s w).1 hx⟩⟩
    have e : B+(0:Box) = B := by
        change Box.mk (B.lo+0) (B.hi+0) = B
        simp
    exact e ▸ h.add y

private theorem z_ok (h : Region c₀ k r b₀) (i : Mode) (j : ℕ) (hj : j ≤ 2) :
        Holds k (c₀.Z i j) (fun t s => residual k r b₀ i j t s +
            k/r * residual k r b₀ i (j+1) t s) :=
    (mom_ok h i j (by omega)).add ((mom_ok h i (j+1) (by omega)).mul h.kp.le h.abox)

private theorem w_ok (h : Region c₀ k r b₀) (i : Mode) :
        Holds k (c₀.W i) (fun t s => k/r * residual k r b₀ i 0 t s -
            (residual k r b₀ i 1 t s + k/r * residual k r b₀ i 2 t s)) :=
    ((mom_ok h i 0 (by decide)).mul h.kp.le h.abox).sub (z_ok h i 1 (by decide))

private theorem twoB : Has (Box.nat 2) 2 := by simpa using has_nat 2

private def rowQ (k r b : ℝ) (m : Mode) : Field :=
    fun t s => bell r (k^2) t*k*m.value b t s

private def rowJ (k r b : ℝ) (m n : Mode) : Field :=
    fun t s => bell r (k^2) t*((r+k*(k*t))*m.value b t s - 2*k*k*n.value b t s)

private def rowC (k r b : ℝ) : Field :=
    fun t s => rowQ k r b .Q t s - k*t*rowJ k r b .Q .L t s

private def rowU (k r b : ℝ) (m n : Mode) : Field :=
    fun t s => rowQ k r b m t s - k*t*rowJ k r b m n t s +
        bell r (k^2) t*2*k*(r+k*(k*t))*n.value b t s

private def rowUC (k r b : ℝ) : Field :=
    fun t s => -k*t*rowU k r b .Q .L t s +
        bell r (k^2) t*2*k*k*Mode.value .L b t s - k*t*rowQ k r b .Q t s

private theorem q_ok (h : Region c₀ k r 0) : Holds k c₀.Q (rowQ k r 0 .Q) := by
    apply (((step_holds h 0 (by decide)).add (mom_ok h .Q 0
        (by decide))).mul h.kp.le h.abox).eq
    intro t s
    simp only [rowQ,residual,weight,Mode.unitStep]
    have := h.rp
    field_simp
    ring

private theorem j_ok (h : Region c₀ k r 0) : Holds k c₀.J (rowJ k r 0 .Q .L) := by
    have a := (step_holds h 0 (by decide)).add (mom_ok h .L 0 (by decide))
    have z := (step_boundary h 0).add (z_ok h .Q 0 (by decide))
    apply (z.sub ((a.mul h.kp.le h.abox).mul h.kp.le (twoB.mul h.kbox))).eq
    intro t s
    simp only [rowJ,residual,weight,Mode.unitStep]
    have := h.rp
    push_cast
    field_simp
    ring

private theorem cross_ok (h : Region c₀ k r b₀) : Holds k c₀.cross (rowC k r b₀) := by
    have a := (mom_ok h .L 1 (by decide)).add (step_holds h 1 (by decide))
    have z := (w_ok h .Q).add ((a.mul h.kp.le h.abox).mul h.kp.le (twoB.mul h.kbox))
    apply (z.adjust (step_boundary h 1) h.kp.le (-(1+2*b₀))).eq
    intro t s
    simp only [rowC,rowQ,rowJ,residual,weight,Mode.unitStep]
    have := h.rp
    push_cast
    field_simp
    ring

private theorem spacing_ok (h : Region c₀ k r 0) : Holds k c₀.D (rowJ k r 0 .DQ .DL) := by
    have a := (mom_ok h .DL 0 (by decide)).sub (step_holds h 0 (by decide))
    apply ((z_ok h .DQ 0 (by decide)).sub
        ((a.mul h.kp.le h.abox).mul h.kp.le (twoB.mul h.kbox))).eq
    intro t s
    simp only [rowJ,residual,weight,Mode.unitStep]
    have := h.rp
    field_simp
    ring

private theorem shape_ok (h : Region c₀ k r 0) : Holds k c₀.V (rowJ k r 0 .VQ .VL) := by
    have a := (mom_ok h .VL 0 (by decide)).mul h.kp.le h.abox
    apply ((z_ok h .VQ 0 (by decide)).sub (a.mul h.kp.le (twoB.mul h.kbox))).eq
    intro t s
    simp only [rowJ,residual,weight,Mode.unitStep]
    have := h.rp
    field_simp
    ring

private theorem qc_ok (h : Region c₀ k r 0) :
        Holds k c₀.QC (fun t s => -(k*t*rowQ k r 0 .Q t s)) := by
    have a := (step_holds h 1 (by decide)).add (mom_ok h .Q 1 (by decide))
    apply (a.mul h.kp.le h.abox).neg.eq
    intro t s
    simp only [rowQ,residual,weight,Mode.unitStep]
    have := h.rp
    field_simp
    ring

private theorem qd_ok (h : Region c₀ k r 0) : Holds k c₀.QD (rowQ k r 0 .DQ) := by
    apply ((mom_ok h .DQ 0 (by decide)).mul h.kp.le h.abox).eq
    intro t s
    simp only [rowQ,residual,weight,Mode.unitStep]
    have := h.rp
    field_simp
    ring

private theorem qv_ok (h : Region c₀ k r 0) : Holds k c₀.QV (rowQ k r 0 .VQ) := by
    apply ((mom_ok h .VQ 0 (by decide)).mul h.kp.le h.abox).eq
    intro t s
    simp only [rowQ,residual,weight,Mode.unitStep]
    have := h.rp
    field_simp
    ring

private theorem u_ok (h : Region c₀ k r b₀) : Holds k c₀.U (rowU k r b₀ .Q .L) := by
    have z := (z_ok h .L 0 (by decide)).add (step_boundary h 0)
    apply ((cross_ok h).add (z.mul h.kp.le (twoB.mul h.kbox))).eq
    intro t s
    simp only [rowC,rowU,residual,weight,Mode.unitStep]
    have := h.rp
    push_cast
    field_simp
    ring

private theorem ud_ok (h : Region c₀ k r b₀) : Holds k c₀.UD (rowU k r b₀ .DQ .DL) := by
    have y := (mom_ok h .DL 1 (by decide)).sub (step_holds h 1 (by decide))
    have z := (z_ok h .DL 0 (by decide)).sub (step_boundary h 0)
    have a := twoB.mul h.kbox
    have c := (w_ok h .DQ).add ((y.mul h.kp.le h.abox).mul h.kp.le a)
    apply ((c.add (z.mul h.kp.le a)).adjust (step_boundary h 1) h.kp.le (2*b₀)).eq
    intro t s
    simp only [rowU,rowQ,rowJ,residual,weight,Mode.unitStep]
    have := h.rp
    push_cast
    field_simp
    ring

private theorem uv_ok (h : Region c₀ k r b₀) : Holds k c₀.UV (rowU k r b₀ .VQ .VL) := by
    have y := (mom_ok h .VL 1 (by decide)).mul h.kp.le h.abox
    have a := twoB.mul h.kbox
    have c := (w_ok h .VQ).add (y.mul h.kp.le a)
    apply (c.add ((z_ok h .VL 0 (by decide)).mul h.kp.le a)).eq
    intro t s
    simp only [rowU,rowQ,rowJ,residual,weight,Mode.unitStep]
    have := h.rp
    field_simp
    ring

private theorem uc_ok (h : Region c₀ k r b₀) : Holds k c₀.UC (rowUC k r b₀) := by
    have y := (mom_ok h .L 2 (by decide)).add (step_holds h 2 (by decide))
    have z := (w_ok h .L).sub (y.mul h.kp.le h.abox)
    have c := (z_ok h .Q 2 (by decide)).sub
        ((mom_ok h .Q 1 (by decide)).mul h.kp.le (twoB.mul h.abox))
    have a := (c.add (z.mul h.kp.le (twoB.mul h.kbox))).adjust
        (step_boundary h 1) h.kp.le (-(2*k))
    apply (a.adjust (step_boundary h 2) h.kp.le (1+2*b₀)).eq
    intro t s
    simp only [rowUC,rowU,rowQ,rowJ,residual,weight,Mode.unitStep]
    have := h.rp
    push_cast
    field_simp
    ring

private structure Params (z : Bool) (k r b : ℝ) : Prop where
    kp : 0 < k
    ku : k ≤ 0.119048
    rp : 0 < r
    ru : r ≤ if z then 0.38 else 0.487
    bp : 0 ≤ b
    bu : b ≤ 0.107
    lower : 2.54*k ≤ r-b
    upper : r-b ≤ 0.38
    start : z = true → b = 0

private def Done (z : Bool) (i j l u : ℤ) :=
    ∀ k r b, Params z k r b → Has ⟨i,j⟩ k → Has ⟨l,u⟩ r →
        ∃ c : Cell, Region c k r b ∧ (if z then c.first else c.last) = true

private theorem splitK {z : Bool} {i j l u : ℤ} (m : ℤ)
        (a : Done z i m l u) (b : Done z m j l u) : Done z i j l u := by
    intro k r d h x y
    rcases le_total k (read m) with p|p
    · exact a k r d h ⟨x.1,p⟩ y
    exact b k r d h ⟨p,x.2⟩ y

private theorem splitR {z : Bool} {i j l u : ℤ} (m : ℤ)
        (a : Done z i j l m) (b : Done z i j m u) : Done z i j l u := by
    intro k r d h x y
    rcases le_total r (read m) with p|p
    · exact a k r d h x ⟨y.1,p⟩
    exact b k r d h x ⟨p,y.2⟩

private def verify (z : Bool) (i j l u : ℤ) : Bool :=
    let K : Box := ⟨i,j⟩
    let R : Box := ⟨l,u⟩
    decide (0 ≤ (K*K).lo ∧ -487000000000 ≤ l ∧ u ≤ 487000000000) && leaf z K R

private theorem accept {z : Bool} {i j l u : ℤ} (e : verify z i j l u = true) :
        Done z i j l u := by
    intro k r b p hk hr
    let K : Box := ⟨i,j⟩
    let R : Box := ⟨l,u⟩
    have kp := p.kp
    have rp := p.rp
    have d := p.lower
    have w := p.bp
    have cap : r ≤ 0.487 := p.ru.trans (by split <;> norm_num)
    change read i ≤ k ∧ k ≤ read j at hk
    change read l ≤ r ∧ r ≤ read u at hr
    simp only [verify,leaf,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at e
    rcases e with ⟨⟨hv,hl,hu⟩,e|e⟩
    · change u*scale < 2540000000000*i at e
      have q : (u:ℝ)*10^12 < 2540000000000*(i:ℝ) := by unfold scale at e; exact_mod_cast e
      unfold read at hk hr
      linarith only [hk.1,hr.2,q,d,w]
    refine ⟨make z K R,⟨kp,by linarith [p.ku],rp,cap,w,p.bu,hk,hr,?_,?_,hv,hl,hu⟩,e⟩
    · cases z
      · have x := (show Has (dec 254 2) 2.54 from point (by norm_num [read])).mul
            (show Has K k from hk)
        have y := p.upper
        change read (max 0 (l-380000000000)) ≤ b ∧
            b ≤ read (min 107000000000 (u-(dec 254 2*K).lo))
        unfold read at hr ⊢
        simp only [Int.cast_max,Int.cast_min,Int.cast_sub,Int.cast_ofNat,Int.cast_zero,
            ← max_div_div_right (show (0:ℝ) ≤ 10^12 by positivity),
            ← min_div_div_right (show (0:ℝ) ≤ 10^12 by positivity)]
        constructor
        · exact max_le (by linarith) (by linarith [hr.1])
        apply le_min
        · linarith [p.bu]
        have t : read (dec 254 2*K).lo ≤ 2.54*k := x.1
        unfold read at t
        linarith only [t,d,hr.2]
      rw [p.start rfl]
      exact zero
    have m : 0 < u := by
        have y := rp.trans_le hr.2
        unfold read at y
        exact_mod_cast (div_pos_iff_of_pos_right (by positivity : (0:ℝ) < 10^12)).mp y
    have q : k/r ≤ read 394000000000 := by
        rw [div_le_iff₀ rp]
        norm_num [read]
        linarith
    change read (i*scale/u) ≤ k/r ∧ k/r ≤ read
        (if l ≤ 0 then 394000000000 else min 394000000000 (-(-(j*scale)/l)))
    constructor
    · refine (read_floor _ m).trans ?_
      have y : ((i*scale:ℤ):ℝ)/u/10^12 = read i/read u := by
          unfold scale read; push_cast; field_simp; ring
      rw [y]
      exact div_le_div₀ kp.le hk.1 rp hr.2
    split
    · exact q
    next n =>
        have a : 0 < l := by omega
        have b : 0 < read l := by unfold read; positivity
        have y : read j/read l = ((j*scale:ℤ):ℝ)/l/10^12 := by
            unfold scale read; push_cast; field_simp; ring
        have t := (div_le_div₀ (kp.le.trans hk.2) hk.2 b hr.1).trans
            (y.trans_le (read_ceil _ a))
        rw [(show Monotone read from fun _ _ h => read_le h).map_min]
        exact le_min q t

private theorem support_bound {S : ℝ → ℝ → Prop} {z : ℝ} {f : ℝ → ℝ}
        (h : Quad.Below noise S z) (i : Integrable f noise)
        (k : ∀ x y, S x y → y ≤ f x) : z ≤ ∫ x, f x ∂noise := by
    have e : ENNReal.ofReal z + (∫⁻ x, ENNReal.ofReal (-f x) ∂noise) ≤
            ENNReal.ofReal (-z) + (∫⁻ x, ENNReal.ofReal (f x) ∂noise) := by
        refine le_trans (add_le_add le_rfl (lintegral_mono ?_))
            (h.trans (add_le_add le_rfl (lintegral_mono ?_)))
        · intro x
          exact le_iInf fun y => ENNReal.ofReal_le_ofReal (neg_le_neg (k x _ y.property))
        intro x
        exact iSup_le fun y => ENNReal.ofReal_le_ofReal (k x _ y.property)
    have p := Quad.signed_finite i
    have n := Quad.signed_finite (f := fun x => -f x) i.neg
    have t := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨ENNReal.ofReal_ne_top,p⟩) e
    rw [ENNReal.toReal_add ENNReal.ofReal_ne_top n,
        ENNReal.toReal_add ENNReal.ofReal_ne_top p, ENNReal.toReal_ofReal',
        ENNReal.toReal_ofReal'] at t
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part i]
    rcases le_total 0 z with e | e
    · rw [max_eq_left e, max_eq_right (neg_nonpos.mpr e)] at t
      linarith
    rw [max_eq_right e, max_eq_left (neg_nonneg.mpr e)] at t
    linarith

private theorem normalized {f : ℝ → ℝ} (i : Integrable f) :
        Integrable (fun x => f x / phi x) noise ∧
        (∫ x, f x / phi x ∂noise) = ∫ x, f x := by
    have eq (x : ℝ) : phi x * (f x / phi x) = f x := mul_div_cancel₀ _ (phi_pos x).ne'
    constructor
    · open ProbabilityTheory in
          rw [noise, gaussianReal_of_var_ne_zero 0 one_ne_zero,
              integrable_withDensity_iff_integrable_smul' (measurable_gaussianPDF _ _)
                  (.of_forall fun _ => gaussianPDF_lt_top)]
      simp only [ProbabilityTheory.toReal_gaussianPDF,smul_eq_mul]
      change Integrable (fun x => phi x * (f x / phi x)) volume
      simp_rw [eq]
      exact i
    rw [Lateral.Budget.normal]
    simp_rw [eq]

private def siteState (D : ℝ) (m n : Profile) : State :=
    ⟨gain D m,m.m*D⁻¹,m.odds,n.m,n.n,D*n.odds⟩

private theorem state_valid {D x : ℝ} {m n : Profile} (hd : 8.4 ≤ D) (s : Site D x m n) :
        Valid D⁻¹ (D*x) (siteState D m n) := by
    have d : 0 < D := by linarith
    have a := s.odds
    have u := s.step
    have v := s.change
    have e : |D*n.odds| ≤ tube D x*|D*x| := by
        rw [abs_mul,abs_mul,abs_of_pos d,mul_left_comm (tube D x)]
        exact mul_le_mul_of_nonneg_left v d.le
    have m₀ := s.means.now
    have n₀ := s.means.past
    by_cases h : -38 ≤ D*x
    · left
      have b : tube D x = thick D⁻¹ (D*x) := by
          rw [tube,if_pos h,thick,inv_mul_cancel_left₀ d.ne']
          ring
      rw [b] at u e
      obtain ⟨l,r⟩ := s.means.near h
      have t₀ := mul_nonneg m₀.1 (inv_nonneg.mpr d.le)
      have q₀ := mul_nonneg n₀.1 (inv_nonneg.mpr d.le)
      have t : m.m*D⁻¹ ≤ 0.30*(D⁻¹)^2 := (mul_le_mul_of_nonneg_right l
          (inv_nonneg.mpr d.le)).trans_eq (by ring)
      have q : m.n*D⁻¹ ≤ 0.56*(D⁻¹)^2 := (mul_le_mul_of_nonneg_right r
          (inv_nonneg.mpr d.le)).trans_eq (by ring)
      have j : |m.odds-0.998*(D*x)| ≤ 0.0063*|D*x| := by
          rw [oddsCap,if_pos h,mem_uIcc] at a
          rw [abs_le]
          rcases a with a|a <;> constructor <;>
              linarith only [a.1,a.2,le_abs_self (D*x),neg_le_abs (D*x)]
      refine ⟨?_,?_,?_,j,u,e⟩
      · simp only [siteState,gain,abs_le]
        constructor <;> linarith only [t₀,q₀,t,q,sq_nonneg D⁻¹]
      · simp only [siteState,gain]
        linarith only [q₀,t]
      exact (abs_of_nonneg t₀).le.trans t
    right
    rw [oddsCap,if_neg h] at a
    rw [tube,if_neg h] at u e
    refine ⟨(not_le.mp h).le,?_,?_,by simp only [siteState]; linarith only [a],u,e⟩
    · simp only [siteState,gain,← div_eq_mul_inv,abs_le]
      constructor <;> field_simp <;> linarith [n₀.1,n₀.2,m₀.1,m₀.2]
    simp only [siteState,← div_eq_mul_inv,abs_of_nonneg (div_nonneg m₀.1 d.le)]
    exact (div_le_iff₀ d).mpr m₀.2

private theorem upper_support {D z : ℝ} {S : ℝ → ℝ → Prop} (d : 0 < D)
        (h : Quad.Below noise S z) (v : Major D⁻¹ B F)
        (eq : ∀ x y, S x y → ∃ s, Valid D⁻¹ (D*x) s ∧
            D⁻¹*phi x*y = F (D*x) s) : z ≤ read B.hi := by
    obtain ⟨u,i,j,g⟩ := v
    have a := (integrable_comp_mul_left_iff u d.ne').mpr i
    obtain ⟨w,e⟩ := normalized (a.const_mul D)
    have z' := support_bound h w (by
        intro x y p
        obtain ⟨s,r,o⟩ := eq x y p
        have b := g _ s r
        rw [le_div_iff₀ (phi_pos _)]
        rw [← o] at b
        field_simp at b
        linarith only [b])
    rw [e,integral_const_mul,Measure.integral_comp_mul_left,
        smul_eq_mul,abs_of_pos (inv_pos.mpr d),mul_inv_cancel_left₀ d.ne'] at z'
    exact z'.trans j

private theorem project {D c u : ℝ} {a : Axis} {p q : Packet} (hd : 8.4 ≤ D)
        (h : Support D c u a p q) (α β : Packet) (v : Holds D⁻¹ B F)
        (eq : ∀ x m n, D⁻¹ * phi x * (α.dot (readings D c u x m) +
            β.dot (partials D c u x m n a)) = F (D*x) (siteState D m n)) :
        Has B (α.dot p + β.dot q) := by
    have d : 0 < D := by linarith
    have pos := upper_support d (h α β) v.major (by
        rintro x _ ⟨m,n,s,rfl⟩
        exact ⟨_,state_valid hd s,eq x m n⟩)
    let neg (a : Packet) : Packet := ⟨-a.q,-a.j,-a.p⟩
    have z (a b : Packet) : (neg a).dot b = -a.dot b := by simp only [neg,Packet.dot]; ring
    have lo := upper_support d (h (neg α) (neg β)) v.neg.major (by
        rintro x _ ⟨m,n,s,rfl⟩
        refine ⟨_,state_valid hd s,?_⟩
        rw [z,z,← neg_add, mul_neg,eq])
    rw [z,z,← neg_add] at lo
    change _ ≤ read (-B.lo) at lo
    rw [show read (-B.lo) = -read B.lo by simp [read,neg_div]] at lo
    exact ⟨neg_le_neg_iff.mp lo,pos⟩

private theorem density {D : ℝ} (d : 0 < D) (c u x : ℝ) :
        phi x * factor c u x = bell ((c+u)*D⁻¹) (D⁻¹^2) (D*x) := by
    rw [factor,phi_exp,bell]
    have e : -(x^2/2) + -(c+u)*x =
            -((c+u)*D⁻¹*(D*x) + D⁻¹^2*(D*x)^2/2) := by field_simp; ring
    rw [← e,exp_add]
    have := phi_pos 0
    field_simp

private theorem fac {D : ℝ} (d : 0 < D) (c u x : ℝ) :
        factor c u x = bell ((c+u)*D⁻¹) (D⁻¹^2) (D*x)/phi x :=
    (eq_div_iff (phi_pos _).ne').mpr ((mul_comm _ _).trans (density d c u x))

private theorem fac_rate (c C u x : ℝ) :
        factorRate c C u x = factor c u x * (-C*x) := by
    unfold factorRate factor
    ring

variable {D c u : ℝ} {p q : Packet} {i₀ : Axis}

private theorem base_q (hd : 8.4 ≤ D) (h : Support D c u i₀ p q)
        (g : Region c₀ D⁻¹ (c*D⁻¹) 0) : Has c₀.Q p.q := by
    have d : 0 < D := by linarith
    have w := project hd h ⟨1,0,0⟩ ⟨0,0,0⟩ (q_ok g) (by
        intro x m n
        simp only [Packet.dot,zero_mul,add_zero,one_mul]
        simp only [readings,packet,rowQ,priceQ,Mode.value,siteState,State.h,chance,ell,
            gain,slide,fac d,add_zero]
        have y := phi_pos x
        field_simp
        ring)
    simpa only [Packet.dot,zero_mul,add_zero,zero_add,one_mul] using w

private theorem base_j (hd : 8.4 ≤ D) (h : Support D c u i₀ p q)
        (g : Region c₀ D⁻¹ (c*D⁻¹) 0) : Has c₀.J p.j := by
    have d : 0 < D := by linarith
    have w := project hd h ⟨0,1,0⟩ ⟨0,0,0⟩ (j_ok g) (by
        intro x m n
        simp only [Packet.dot,zero_mul,add_zero,zero_add,one_mul]
        simp only [readings,packet,rowJ,priceJ,priceQ,Mode.value,siteState,State.h,
            chance,ell,gain,slide,fac d,add_zero]
        have y := phi_pos x
        field_simp
        ring)
    simpa only [Packet.dot,zero_mul,add_zero,zero_add,one_mul] using w

private theorem base_slope (hd : 8.4 ≤ D) (h : Support D c u i₀ p q)
        (g : Region c₀ D⁻¹ ((c+u)*D⁻¹) (u*D⁻¹)) : Has c₀.U p.p := by
    have d : 0 < D := by linarith
    have w := project hd h ⟨0,0,1⟩ ⟨0,0,0⟩ (u_ok g) (by
        intro x m n
        simp only [Packet.dot,zero_mul,add_zero,zero_add,one_mul]
        simp only [readings,packet,rowU,rowQ,rowJ,Nearby.slope,slopeJ,slopeQ,priceJ,priceQ,
            Mode.value,siteState,State.h,chance,ell,gain,slide,fac d,add_zero]
        have y := phi_pos x
        field_simp
        ring)
    simpa only [Packet.dot,zero_mul,add_zero,zero_add,one_mul] using w

private theorem c_j (hd : 8.4 ≤ D) (h : Support D c u .crossing p q)
        (g : Region c₀ D⁻¹ (c*D⁻¹) 0) : Has c₀.cross q.j := by
    have d : 0 < D := by linarith
    have w := project hd h ⟨0,0,0⟩ ⟨0,1,0⟩ (cross_ok g) (by
        intro x m n
        simp only [Packet.dot,zero_mul,add_zero,zero_add,one_mul]
        simp only [partials,Nearby.velocity,Axis.step,Axis.gap,Axis.shift,packetRate,fac_rate,
            rateQ,rateJ,dinv,ellRate,gainRate,slideRate,chanceRate,rowQ,rowJ,rowC,
            priceJ,priceQ,Mode.value,siteState,State.h,chance,ell,gain,slide,fac d,
            add_zero,mul_zero,one_mul]
        have y := phi_pos x
        field_simp
        ring)
    simpa only [Packet.dot,zero_mul,add_zero,zero_add,one_mul] using w

private theorem c_q (hd : 8.4 ≤ D) (h : Support D c u .crossing p q)
        (g : Region c₀ D⁻¹ (c*D⁻¹) 0) : Has c₀.QC q.q := by
    have d : 0 < D := by linarith
    have w := project hd h ⟨0,0,0⟩ ⟨1,0,0⟩ (qc_ok g) (by
        intro x m n
        simp only [Packet.dot,zero_mul,add_zero,zero_add,one_mul]
        simp only [partials,Nearby.velocity,Axis.step,Axis.gap,Axis.shift,packetRate,fac_rate,
            rateQ,rateJ,dinv,ellRate,gainRate,slideRate,chanceRate,rowQ,priceQ,
            Mode.value,siteState,State.h,chance,ell,gain,slide,fac d,add_zero,
            mul_zero,one_mul]
        have y := phi_pos x
        field_simp
        ring)
    simpa only [Packet.dot,zero_mul,add_zero,zero_add,one_mul] using w

private theorem c_slope (hd : 8.4 ≤ D) (h : Support D c u .crossing p q)
        (g : Region c₀ D⁻¹ ((c+u)*D⁻¹) (u*D⁻¹)) : Has c₀.UC q.p := by
    have d : 0 < D := by linarith
    have w := project hd h ⟨0,0,0⟩ ⟨0,0,1⟩ (uc_ok g) (by
        intro x m n
        simp only [Packet.dot,zero_mul,add_zero,zero_add,one_mul]
        simp only [partials,Nearby.velocity,Axis.step,Axis.gap,Axis.shift,packetRate,fac_rate,
            rateQ,rateJ,dinv,ellRate,gainRate,slideRate,chanceRate,Nearby.mixed,mixedJ,
            mixedQ,rowUC,rowU,rowQ,rowJ,slopeJ,slopeQ,priceJ,priceQ,Mode.value,
            siteState,State.h,chance,ell,gain,slide,fac d,add_zero,
            mul_zero,one_mul]
        have y := phi_pos x
        field_simp
        ring)
    simpa only [Packet.dot,zero_mul,add_zero,zero_add,one_mul] using w

private theorem d_j (hd : 8.4 ≤ D) (h : Support D c u .spacing p q)
        (g : Region c₀ D⁻¹ (c*D⁻¹) 0) : Has c₀.D q.j := by
    have d : 0 < D := by linarith
    have w := project hd h ⟨0,0,0⟩ ⟨0,1,0⟩ (spacing_ok g) (by
        intro x m n
        simp only [Packet.dot,zero_mul,add_zero,zero_add,one_mul]
        simp only [partials,Nearby.velocity,Axis.step,Axis.gap,Axis.shift,packetRate,fac_rate,
            rateQ,rateJ,dinv,ellRate,gainRate,slideRate,chanceRate,rowJ,
            priceJ,priceQ,Mode.value,siteState,State.h,chance,ell,gain,slide,fac d,
            add_zero,zero_add,zero_mul]
        have y := phi_pos x
        field_simp
        ring)
    simpa only [Packet.dot,zero_mul,add_zero,zero_add,one_mul] using w

private theorem d_q (hd : 8.4 ≤ D) (h : Support D c u .spacing p q)
        (g : Region c₀ D⁻¹ (c*D⁻¹) 0) : Has c₀.QD q.q := by
    have d : 0 < D := by linarith
    have w := project hd h ⟨0,0,0⟩ ⟨1,0,0⟩ (qd_ok g) (by
        intro x m n
        simp only [Packet.dot,zero_mul,add_zero,zero_add,one_mul]
        simp only [partials,Nearby.velocity,Axis.step,Axis.gap,Axis.shift,packetRate,fac_rate,
            rateQ,rateJ,dinv,ellRate,gainRate,slideRate,chanceRate,rowQ,priceQ,
            Mode.value,siteState,State.h,chance,ell,gain,slide,fac d,add_zero,zero_add,
            zero_mul]
        have y := phi_pos x
        field_simp
        ring)
    simpa only [Packet.dot,zero_mul,add_zero,zero_add,one_mul] using w

private theorem d_slope (hd : 8.4 ≤ D) (h : Support D c u .spacing p q)
        (g : Region c₀ D⁻¹ ((c+u)*D⁻¹) (u*D⁻¹)) : Has c₀.UD q.p := by
    have d : 0 < D := by linarith
    have w := project hd h ⟨0,0,0⟩ ⟨0,0,1⟩ (ud_ok g) (by
        intro x m n
        simp only [Packet.dot,zero_mul,add_zero,zero_add,one_mul]
        simp only [partials,Nearby.velocity,Axis.step,Axis.gap,Axis.shift,packetRate,fac_rate,
            rateQ,rateJ,dinv,ellRate,gainRate,slideRate,chanceRate,Nearby.mixed,mixedJ,
            mixedQ,rowU,rowQ,rowJ,slopeJ,slopeQ,priceJ,priceQ,Mode.value,
            siteState,State.h,chance,ell,gain,slide,fac d,add_zero,zero_add,zero_mul]
        have y := phi_pos x
        field_simp
        ring)
    simpa only [Packet.dot,zero_mul,add_zero,zero_add,one_mul] using w

private theorem v_j (hd : 8.4 ≤ D) (h : Support D c u .shape p q)
        (g : Region c₀ D⁻¹ (c*D⁻¹) 0) : Has c₀.V (D*q.j) := by
    have d : 0 < D := by linarith
    have w := project hd h ⟨0,0,0⟩ ⟨0,D,0⟩ (shape_ok g) (by
        intro x m n
        simp only [Packet.dot,zero_mul,add_zero,zero_add]
        simp only [partials,Nearby.velocity,Axis.step,Axis.gap,Axis.shift,packetRate,fac_rate,
            rateQ,rateJ,dinv,ellRate,gainRate,slideRate,chanceRate,rowJ,
            priceJ,priceQ,Mode.value,siteState,State.h,chance,ell,gain,slide,fac d,
            add_zero,zero_add,zero_mul]
        have y := phi_pos x
        field_simp
        ring)
    simpa only [Packet.dot,zero_mul,add_zero,zero_add,one_mul] using w

private theorem v_q (hd : 8.4 ≤ D) (h : Support D c u .shape p q)
        (g : Region c₀ D⁻¹ (c*D⁻¹) 0) : Has c₀.QV (D*q.q) := by
    have d : 0 < D := by linarith
    have w := project hd h ⟨0,0,0⟩ ⟨D,0,0⟩ (qv_ok g) (by
        intro x m n
        simp only [Packet.dot,zero_mul,add_zero,zero_add]
        simp only [partials,Nearby.velocity,Axis.step,Axis.gap,Axis.shift,packetRate,fac_rate,
            rateQ,rateJ,dinv,ellRate,gainRate,slideRate,chanceRate,rowQ,priceQ,
            Mode.value,siteState,State.h,chance,ell,gain,slide,fac d,add_zero,zero_add,
            zero_mul]
        have y := phi_pos x
        field_simp
        ring)
    simpa only [Packet.dot,zero_mul,add_zero,zero_add,one_mul] using w

private theorem v_slope (hd : 8.4 ≤ D) (h : Support D c u .shape p q)
        (g : Region c₀ D⁻¹ ((c+u)*D⁻¹) (u*D⁻¹)) : Has c₀.UV (D*q.p) := by
    have d : 0 < D := by linarith
    have w := project hd h ⟨0,0,0⟩ ⟨0,0,D⟩ (uv_ok g) (by
        intro x m n
        simp only [Packet.dot,zero_mul,add_zero,zero_add]
        simp only [partials,Nearby.velocity,Axis.step,Axis.gap,Axis.shift,packetRate,fac_rate,
            rateQ,rateJ,dinv,ellRate,gainRate,slideRate,chanceRate,Nearby.mixed,mixedJ,
            mixedQ,rowU,rowQ,rowJ,slopeJ,slopeQ,priceJ,priceQ,Mode.value,
            siteState,State.h,chance,ell,gain,slide,fac d,add_zero,zero_add,zero_mul]
        have y := phi_pos x
        field_simp
        ring)
    simpa only [Packet.dot,zero_mul,add_zero,zero_add,one_mul] using w

private theorem Has.trim {l u : ℤ} (h : Has B x)
        (a : x ∈ Icc ((l:ℝ)/1000) ((u:ℝ)/1000)) : Has (B.trim l u) x := by
    simp only [Has,Box.trim,read,Int.cast_min,Int.cast_max,Int.cast_mul,Int.cast_ofNat,
        ← max_div_div_right (show (0:ℝ) ≤ 10^12 by positivity),
        ← min_div_div_right (show (0:ℝ) ≤ 10^12 by positivity)]
    exact ⟨max_le (by linarith only [a.1]) h.1,le_min h.2 (by linarith only [a.2])⟩

private theorem Has.fits {l u : ℤ} (h : Has B x) (a : B.fits l u = true) :
        x ∈ Icc ((l:ℝ)/1000) ((u:ℝ)/1000) := by
    simp only [Box.fits,decide_eq_true_eq] at a
    have t := (read_le a.1).trans h.1
    have v := h.2.trans (read_le a.2)
    unfold read at t v
    push_cast at t v
    constructor <;> linarith

private theorem params (hd : 8.4 ≤ D) (hc : c ∈ Icc 2.54 (0.38*D))
        (hu : u ∈ Icc 0 (0.107*D)) (z : Bool) (e : z = true → u = 0) :
        Params z D⁻¹ ((c+u)*D⁻¹) (u*D⁻¹) := by
    have d : 0 < D := by linarith
    have cp : 0 < c+u := by linarith [hc.1,hu.1]
    have a := hu.1
    refine ⟨by positivity,?_,by positivity,?_,by positivity,?_,?_,?_,?_⟩
    · rw [inv_le_iff_one_le_mul₀ d]
      linarith
    · rw [← div_eq_mul_inv,div_le_iff₀ d]
      cases z
      · change c+u ≤ 0.487*D
        linarith [hc.2,hu.2]
      change c+u ≤ 0.38*D
      linarith [hc.2,e rfl]
    · rw [← div_eq_mul_inv]; exact (div_le_iff₀ d).mpr hu.2
    · linarith only [mul_le_mul_of_nonneg_right hc.1 (inv_nonneg.mpr d.le)]
    · rw [← sub_mul,add_sub_cancel_right,← div_eq_mul_inv]
      exact (div_le_iff₀ d).mpr hc.2
    intro hz
    rw [e hz,zero_mul]

private theorem Done.get {z : Bool} {u : ℤ} (h : Done z 0 119048000000 0 u)
        (p : Params z k r b₀) (e : read u = if z then 0.38 else 0.487) :
        ∃ c : Cell, Region c k r b₀ ∧ (if z then c.first else c.last) = true := by
    have a : read 0 = 0 := by norm_num [read]
    exact h _ _ _ p ⟨a.trans_le p.kp.le,p.ku.trans (by norm_num [read])⟩
        ⟨a.trans_le p.rp.le,p.ru.trans_eq e.symm⟩

private def Cell.denom (b : Cell) := b.J.trim 650 1010
private def Cell.offset (b : Cell) := (b.Q/b.denom).trim (-4) 440

private theorem Cell.denom_pos (b : Cell) : 0 < b.denom.lo :=
    lt_of_lt_of_le (show (0:ℤ) < 650*1000000000 by norm_num) (le_max_left _ _)

private theorem deriv (p q : Packet) (h : 0 < p.j) :
        (q.q-p.omega*q.j)/p.j = p.domega q := by
    unfold Packet.omega Packet.domega
    field_simp

private theorem scaled_abs {z v : ℝ} (hd : 0 < D) (h : D*z ∈ Icc (-v) v) :
        |z| ≤ v/D := by
    rw [le_div_iff₀ hd,mul_comm,← abs_of_pos hd,← abs_mul]
    exact abs_le.mpr h

private theorem limits_of_cells {c₁ : Cell} (hd : 8.4 ≤ D)
        (hc : c ∈ Icc 2.54 (0.38*D)) (hu : u ∈ Icc 0 (0.107*D))
        (h : Support D c u i₀ p q)
        (g : Region c₀ D⁻¹ (c*D⁻¹) 0) (g₁ : Region c₁ D⁻¹ ((c+u)*D⁻¹) (u*D⁻¹))
        (e : c₀.first = true) (e₁ : c₁.last = true) :
        Limits D p q i₀ := by
    have d : 0 < D := by linarith
    have w := LateralTwo.tests_weight D c u hd hc hu _ _ _ h
    have o := LateralTwo.tests_omega D c u hd hc hu _ _ _ h
    have jp : 0 < p.j := by linarith [w.1]
    have j : Has c₀.denom p.j := (base_j hd h g).trim (by norm_num at w ⊢; exact w)
    have y : Has c₀.offset p.omega :=
        ((base_q hd h g).div j c₀.denom_pos).trim (by norm_num [Packet.omega] at o ⊢; exact o)
    simp only [Cell.first,Bool.and_eq_true] at e
    simp only [Cell.last,Bool.and_eq_true] at e₁
    obtain ⟨⟨⟨⟨⟨a,b⟩,f⟩,l⟩,m⟩,n⟩ := e
    obtain ⟨⟨⟨_,s⟩,t⟩,v⟩ := e₁
    cases i₀ with
    | crossing =>
        have r := c_j hd h g
        have x := (r.div j c₀.denom_pos).fits a
        have z := (((c_q hd h g).sub (y.mul r)).div j c₀.denom_pos).fits l
        rw [deriv p q jp] at z
        have q := (c_slope hd h g₁).fits s
        norm_num [Limits] at x z q ⊢
        exact ⟨x,z,q⟩
    | spacing =>
        have r := d_j hd h g
        have x := (r.div j c₀.denom_pos).fits b
        have z := (((d_q hd h g).sub (y.mul r)).div j c₀.denom_pos).fits m
        rw [deriv p q jp] at z
        have q := (d_slope hd h g₁).fits t
        norm_num [Limits] at x z q ⊢
        exact ⟨x,z,q⟩
    | shape =>
        have r := v_j hd h g
        have x := (r.div j c₀.denom_pos).fits f
        have z := (((v_q hd h g).sub (y.mul r)).div j c₀.denom_pos).fits n
        rw [mul_div_assoc] at x
        rw [show (D*q.q-p.omega*(D*q.j))/p.j = D*((q.q-p.omega*q.j)/p.j) by ring,
            deriv p q jp] at z
        have a := (v_slope hd h g₁).fits v
        refine ⟨scaled_abs d ?_,scaled_abs d ?_,scaled_abs d ?_⟩
        · norm_num at x ⊢
          exact x
        · norm_num at z ⊢
          exact z
        norm_num at a ⊢
        exact a

/- The two closed rectangles cover the displaced and initial laws respectively.
The generator chooses the bisections only. The kernel recomputes all bounds,
including the exclusion test for rectangles lying below r = 2.54 k. -/
set_option maxHeartbeats 30000000

private theorem displaced0 : Done false 0 29762000000 0 30437500000 :=
    splitK 14881000000
        (splitR 15218750000
            (accept (by decide +kernel))
            (splitK 7440500000
                (splitR 22828125000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel)))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem displaced1 : Done false 0 14881000000 30437500000 60875000000 :=
    splitR 45656250000
        (splitK 7440500000
            (splitR 38046875000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (accept (by decide +kernel)))
        (splitK 7440500000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))

private theorem displaced2 : Done false 0 29762000000 60875000000 91312500000 :=
    splitK 14881000000
        (splitR 76093750000
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem displaced3 : Done false 0 29762000000 91312500000 121750000000 :=
    splitK 14881000000
        (splitR 106531250000
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem displaced4 : Done false 0 59524000000 60875000000 121750000000 :=
    splitK 29762000000
        (splitR 91312500000
            displaced2
            displaced3)
        (splitR 91312500000
            (splitK 44643000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 44643000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem displaced5 : Done false 0 59524000000 0 121750000000 :=
    splitR 60875000000
        (splitK 29762000000
            (splitR 30437500000
                displaced0
                (splitK 14881000000
                    displaced1
                    (accept (by decide +kernel))))
            (accept (by decide +kernel)))
        displaced4

private theorem displaced6 : Done false 0 29762000000 121750000000 152187500000 :=
    splitK 14881000000
        (splitR 136968750000
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem displaced7 : Done false 0 29762000000 152187500000 182625000000 :=
    splitK 14881000000
        (splitR 167406250000
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem displaced8 : Done false 29762000000 59524000000 121750000000 182625000000 :=
    splitR 152187500000
        (splitK 44643000000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))
        (splitK 44643000000
            (accept (by decide +kernel))
            (splitR 167406250000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem displaced9 : Done false 0 29762000000 182625000000 213062500000 :=
    splitK 14881000000
        (splitR 197843750000
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem displaced10 : Done false 0 29762000000 213062500000 243500000000 :=
    splitK 14881000000
        (splitR 228281250000
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem displaced11 : Done false 0 59524000000 121750000000 243500000000 :=
    splitR 182625000000
        (splitK 29762000000
            (splitR 152187500000
                displaced6
                displaced7)
            displaced8)
        (splitK 29762000000
            (splitR 213062500000
                displaced9
                displaced10)
            (accept (by decide +kernel)))

private theorem displaced12 : Done false 59524000000 119048000000 121750000000 182625000000 :=
    splitK 89286000000
        (splitR 152187500000
            (splitK 74405000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 74405000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem displaced13 : Done false 59524000000 89286000000 182625000000 243500000000 :=
    splitR 213062500000
        (splitK 74405000000
            (splitR 197843750000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (accept (by decide +kernel)))
        (splitK 74405000000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))

private theorem displaced14 : Done false 59524000000 119048000000 121750000000 243500000000 :=
    splitR 182625000000
        displaced12
        (splitK 89286000000
            displaced13
            (splitR 213062500000
                (accept (by decide +kernel))
                (splitK 104167000000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel)))))

private theorem displaced15 : Done false 0 29762000000 243500000000 273937500000 :=
    splitK 14881000000
        (splitR 258718750000
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem displaced16 : Done false 0 29762000000 273937500000 304375000000 :=
    splitK 14881000000
        (splitR 289156250000
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 7440500000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem displaced17 : Done false 0 29762000000 304375000000 365250000000 :=
    splitR 334812500000
        (splitK 14881000000
            (splitR 319593750000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (accept (by decide +kernel)))
        (splitK 14881000000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))

private theorem displaced18 : Done false 0 59524000000 243500000000 365250000000 :=
    splitR 304375000000
        (splitK 29762000000
            (splitR 273937500000
                displaced15
                displaced16)
            (accept (by decide +kernel)))
        (splitK 29762000000
            displaced17
            (accept (by decide +kernel)))

private theorem displaced19 : Done false 59524000000 119048000000 243500000000 304375000000 :=
    splitK 89286000000
        (splitR 273937500000
            (splitK 74405000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (accept (by decide +kernel)))
        (splitR 273937500000
            (splitK 104167000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 104167000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem displaced20 : Done false 59524000000 119048000000 243500000000 365250000000 :=
    splitR 304375000000
        displaced19
        (splitK 89286000000
            (accept (by decide +kernel))
            (splitR 334812500000
                (splitK 104167000000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel)))
                (accept (by decide +kernel))))

private theorem displaced21 : Done false 0 59524000000 365250000000 426125000000 :=
    splitK 29762000000
        (splitR 395687500000
            (splitK 14881000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 14881000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem displaced22 : Done false 0 59524000000 426125000000 487000000000 :=
    splitK 29762000000
        (splitR 456562500000
            (splitK 14881000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 14881000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem displaced23 : Done false 104167000000 119048000000 456562500000 487000000000 :=
    splitR 471781250000
        (accept (by decide +kernel))
        (splitK 111607500000
            (accept (by decide +kernel))
            (splitR 479390625000
                (accept (by decide +kernel))
                (splitK 115327750000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel)))))

private theorem displaced24 : Done false 59524000000 119048000000 426125000000 487000000000 :=
    splitK 89286000000
        (accept (by decide +kernel))
        (splitR 456562500000
            (splitK 104167000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 104167000000
                (accept (by decide +kernel))
                displaced23))

private theorem displaced25 : Done false 0 119048000000 365250000000 487000000000 :=
    splitK 59524000000
        (splitR 426125000000
            displaced21
            displaced22)
        (splitR 426125000000
            (splitK 89286000000
                (accept (by decide +kernel))
                (splitR 395687500000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel))))
            displaced24)

private theorem displaced : Done false 0 119048000000 0 487000000000 :=
    splitR 243500000000
        (splitR 121750000000
            (splitK 59524000000
                displaced5
                (accept (by decide +kernel)))
            (splitK 59524000000
                displaced11
                displaced14))
        (splitR 365250000000
            (splitK 59524000000
                displaced18
                displaced20)
            displaced25)

private theorem initial0 : Done true 0 14881000000 23750000000 47500000000 :=
    splitK 7440500000
        (splitR 35625000000
            (splitK 3720250000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (accept (by decide +kernel)))
        (splitR 35625000000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))

private theorem initial1 : Done true 0 14881000000 0 47500000000 :=
    splitR 23750000000
        (splitK 7440500000
            (splitR 11875000000
                (accept (by decide +kernel))
                (splitK 3720250000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel))))
            (accept (by decide +kernel)))
        initial0

private theorem initial2 : Done true 0 14881000000 47500000000 95000000000 :=
    splitR 71250000000
        (splitK 7440500000
            (accept (by decide +kernel))
            (splitR 59375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 7440500000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))

private theorem initial3 : Done true 14881000000 29762000000 71250000000 95000000000 :=
    splitK 22321500000
        (splitR 83125000000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))
        (splitR 83125000000
            (splitK 26041750000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 26041750000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial4 : Done true 14881000000 29762000000 47500000000 95000000000 :=
    splitR 71250000000
        (splitK 22321500000
            (splitR 59375000000
                (accept (by decide +kernel))
                (splitK 18601250000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel))))
            (accept (by decide +kernel)))
        initial3

private theorem initial5 : Done true 0 29762000000 0 95000000000 :=
    splitR 47500000000
        (splitK 14881000000
            initial1
            (splitR 23750000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 14881000000
            initial2
            initial4)

private theorem initial6 : Done true 29762000000 59524000000 47500000000 95000000000 :=
    splitK 44643000000
        (splitR 71250000000
            (accept (by decide +kernel))
            (splitK 37202500000
                (splitR 83125000000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel)))
                (accept (by decide +kernel))))
        (accept (by decide +kernel))

private theorem initial7 : Done true 14881000000 29762000000 95000000000 142500000000 :=
    splitR 118750000000
        (splitK 22321500000
            (splitR 106875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 106875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 22321500000
            (accept (by decide +kernel))
            (splitR 130625000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial8 : Done true 14881000000 29762000000 142500000000 190000000000 :=
    splitR 166250000000
        (splitK 22321500000
            (accept (by decide +kernel))
            (splitR 154375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 22321500000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))

private theorem initial9 : Done true 0 29762000000 95000000000 190000000000 :=
    splitR 142500000000
        (splitK 14881000000
            (splitR 118750000000
                (splitK 7440500000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel)))
                (accept (by decide +kernel)))
            initial7)
        (splitK 14881000000
            (splitR 166250000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            initial8)

private theorem initial10 : Done true 29762000000 44643000000 95000000000 118750000000 :=
    splitK 37202500000
        (splitR 106875000000
            (splitK 33482250000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 33482250000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitR 106875000000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))

private theorem initial11 : Done true 29762000000 44643000000 118750000000 142500000000 :=
    splitK 37202500000
        (splitR 130625000000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))
        (splitR 130625000000
            (splitK 40922750000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (accept (by decide +kernel)))

private theorem initial12 : Done true 44643000000 59524000000 95000000000 142500000000 :=
    splitR 118750000000
        (accept (by decide +kernel))
        (splitK 52083500000
            (splitR 130625000000
                (accept (by decide +kernel))
                (splitK 48363250000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel))))
            (accept (by decide +kernel)))

private theorem initial13 : Done true 29762000000 44643000000 142500000000 190000000000 :=
    splitR 166250000000
        (splitK 37202500000
            (splitR 154375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 154375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 37202500000
            (splitR 178125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 178125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial14 : Done true 44643000000 59524000000 142500000000 166250000000 :=
    splitK 52083500000
        (splitR 154375000000
            (splitK 48363250000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (accept (by decide +kernel)))
        (splitR 154375000000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))

private theorem initial15 : Done true 44643000000 59524000000 142500000000 190000000000 :=
    splitR 166250000000
        initial14
        (splitK 52083500000
            (splitR 178125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 178125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial16 : Done true 29762000000 59524000000 95000000000 190000000000 :=
    splitR 142500000000
        (splitK 44643000000
            (splitR 118750000000
                initial10
                initial11)
            initial12)
        (splitK 44643000000
            initial13
            initial15)

private theorem initial17 : Done true 0 59524000000 0 190000000000 :=
    splitR 95000000000
        (splitK 29762000000
            initial5
            (splitR 47500000000
                (accept (by decide +kernel))
                initial6))
        (splitK 29762000000
            initial9
            initial16)

private theorem initial18 : Done true 59524000000 74405000000 142500000000 190000000000 :=
    splitR 166250000000
        (splitK 66964500000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))
        (splitK 66964500000
            (splitR 178125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 178125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial19 : Done true 59524000000 119048000000 95000000000 190000000000 :=
    splitK 89286000000
        (splitR 142500000000
            (accept (by decide +kernel))
            (splitK 74405000000
                initial18
                (splitR 166250000000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel)))))
        (accept (by decide +kernel))

private theorem initial20 : Done true 0 29762000000 190000000000 285000000000 :=
    splitR 237500000000
        (splitK 14881000000
            (accept (by decide +kernel))
            (splitR 213750000000
                (splitK 22321500000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel)))
                (accept (by decide +kernel))))
        (splitK 14881000000
            (accept (by decide +kernel))
            (splitR 261250000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial21 : Done true 29762000000 44643000000 190000000000 237500000000 :=
    splitR 213750000000
        (splitK 37202500000
            (accept (by decide +kernel))
            (splitR 201875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 37202500000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))

private theorem initial22 : Done true 44643000000 59524000000 190000000000 237500000000 :=
    splitR 213750000000
        (splitK 52083500000
            (splitR 201875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 201875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 52083500000
            (splitR 225625000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 225625000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial23 : Done true 44643000000 59524000000 237500000000 285000000000 :=
    splitR 261250000000
        (splitK 52083500000
            (accept (by decide +kernel))
            (splitR 249375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 52083500000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))

private theorem initial24 : Done true 29762000000 59524000000 237500000000 285000000000 :=
    splitK 44643000000
        (splitR 261250000000
            (splitK 37202500000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 37202500000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        initial23

private theorem initial25 : Done true 29762000000 59524000000 285000000000 332500000000 :=
    splitK 44643000000
        (splitR 308750000000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))
        (splitR 308750000000
            (splitK 52083500000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 52083500000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial26 : Done true 29762000000 59524000000 285000000000 380000000000 :=
    splitR 332500000000
        initial25
        (splitK 44643000000
            (splitR 356250000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 356250000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial27 : Done true 0 59524000000 285000000000 380000000000 :=
    splitK 29762000000
        (splitR 332500000000
            (splitK 14881000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 14881000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        initial26

private theorem initial28 : Done true 0 59524000000 190000000000 380000000000 :=
    splitR 285000000000
        (splitK 29762000000
            initial20
            (splitR 237500000000
                (splitK 44643000000
                    initial21
                    initial22)
                initial24))
        initial27

private theorem initial29 : Done true 59524000000 74405000000 190000000000 237500000000 :=
    splitR 213750000000
        (splitK 66964500000
            (splitR 201875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 201875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 66964500000
            (splitR 225625000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 225625000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial30 : Done true 74405000000 89286000000 190000000000 237500000000 :=
    splitR 213750000000
        (splitK 81845500000
            (splitR 201875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (accept (by decide +kernel)))
        (splitK 81845500000
            (splitR 225625000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 225625000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial31 : Done true 59524000000 74405000000 237500000000 285000000000 :=
    splitR 261250000000
        (splitK 66964500000
            (splitR 249375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 249375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 66964500000
            (splitR 273125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 273125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial32 : Done true 74405000000 89286000000 237500000000 285000000000 :=
    splitR 261250000000
        (splitK 81845500000
            (splitR 249375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 249375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 81845500000
            (splitR 273125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 273125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial33 : Done true 89286000000 104167000000 237500000000 285000000000 :=
    splitR 261250000000
        (splitK 96726500000
            (splitR 249375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (accept (by decide +kernel)))
        (splitK 96726500000
            (splitR 273125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 273125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial34 : Done true 89286000000 119048000000 237500000000 285000000000 :=
    splitK 104167000000
        initial33
        (splitR 261250000000
            (accept (by decide +kernel))
            (splitK 111607500000
                (splitR 273125000000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel)))
                (accept (by decide +kernel))))

private theorem initial35 : Done true 59524000000 119048000000 190000000000 285000000000 :=
    splitK 89286000000
        (splitR 237500000000
            (splitK 74405000000
                initial29
                initial30)
            (splitK 74405000000
                initial31
                initial32))
        (splitR 237500000000
            (splitK 104167000000
                (splitR 213750000000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel)))
                (accept (by decide +kernel)))
            initial34)

private theorem initial36 : Done true 59524000000 74405000000 285000000000 332500000000 :=
    splitR 308750000000
        (splitK 66964500000
            (accept (by decide +kernel))
            (splitR 296875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 66964500000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))

private theorem initial37 : Done true 74405000000 89286000000 285000000000 332500000000 :=
    splitR 308750000000
        (splitK 81845500000
            (splitR 296875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 296875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 81845500000
            (splitR 320625000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 320625000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial38 : Done true 74405000000 89286000000 332500000000 380000000000 :=
    splitR 356250000000
        (splitK 81845500000
            (accept (by decide +kernel))
            (splitR 344375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 81845500000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))

private theorem initial39 : Done true 59524000000 89286000000 332500000000 380000000000 :=
    splitK 74405000000
        (splitR 356250000000
            (splitK 66964500000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 66964500000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        initial38

private theorem initial40 : Done true 89286000000 104167000000 285000000000 332500000000 :=
    splitR 308750000000
        (splitK 96726500000
            (splitR 296875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 296875000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 96726500000
            (splitR 320625000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 320625000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial41 : Done true 104167000000 119048000000 285000000000 308750000000 :=
    splitK 111607500000
        (splitR 296875000000
            (splitK 107887250000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (accept (by decide +kernel)))
        (splitR 296875000000
            (accept (by decide +kernel))
            (splitK 115327750000
                (accept (by decide +kernel))
                (splitR 302812500000
                    (accept (by decide +kernel))
                    (accept (by decide +kernel)))))

private theorem initial42 : Done true 104167000000 119048000000 308750000000 332500000000 :=
    splitK 111607500000
        (splitR 320625000000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))
        (splitR 320625000000
            (splitK 115327750000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitK 115327750000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial43 : Done true 89286000000 104167000000 332500000000 380000000000 :=
    splitR 356250000000
        (splitK 96726500000
            (splitR 344375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 344375000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))
        (splitK 96726500000
            (accept (by decide +kernel))
            (splitR 368125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial44 : Done true 104167000000 119048000000 332500000000 356250000000 :=
    splitK 111607500000
        (splitR 344375000000
            (accept (by decide +kernel))
            (accept (by decide +kernel)))
        (splitR 344375000000
            (splitK 115327750000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (accept (by decide +kernel)))

private theorem initial45 : Done true 104167000000 119048000000 332500000000 380000000000 :=
    splitR 356250000000
        initial44
        (splitK 111607500000
            (splitR 368125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel)))
            (splitR 368125000000
                (accept (by decide +kernel))
                (accept (by decide +kernel))))

private theorem initial46 : Done true 89286000000 119048000000 285000000000 380000000000 :=
    splitR 332500000000
        (splitK 104167000000
            initial40
            (splitR 308750000000
                initial41
                initial42))
        (splitK 104167000000
            initial43
            initial45)

private theorem initial47 : Done true 59524000000 119048000000 190000000000 380000000000 :=
    splitR 285000000000
        initial35
        (splitK 89286000000
            (splitR 332500000000
                (splitK 74405000000
                    initial36
                    initial37)
                initial39)
            initial46)

private theorem initial : Done true 0 119048000000 0 380000000000 :=
    splitR 190000000000
        (splitK 59524000000
            initial17
            (splitR 95000000000
                (accept (by decide +kernel))
                initial19))
        (splitK 59524000000
            initial28
            initial47)

theorem tests_slope : ∀ D c u, 8.4 ≤ D → c ∈ Icc 2.54 (0.38*D) →
        u ∈ Icc 0 (0.107*D) → ∀ a p q, Support D c u a p q →
        p.p ∈ Icc (-0.01:ℝ) 0.46 := by
    intro D c u hd hc hu a p q h
    obtain ⟨c₁,g,e⟩ := displaced.get (params hd hc hu false (by simp)) (by norm_num [read])
    change c₁.last = true at e
    simp only [Cell.last,Bool.and_eq_true] at e
    have y := (base_slope hd h g).fits e.1.1.1
    norm_num at y ⊢
    exact y

theorem tests_limits : ∀ D c u, 8.4 ≤ D → c ∈ Icc 2.54 (0.38*D) →
        u ∈ Icc 0 (0.107*D) → ∀ a p q, Support D c u a p q → Limits D p q a := by
    intro D c u hd hc hu a p q h
    obtain ⟨c₁,g,e⟩ := displaced.get (params hd hc hu false (by simp)) (by norm_num [read])
    have h₀ : (0:ℝ) ∈ Icc 0 (0.107*D) := ⟨le_rfl,by linarith⟩
    obtain ⟨c₀,f,w⟩ := initial.get (params hd hc h₀ true (fun _ => rfl)) (by norm_num [read])
    rw [add_zero,zero_mul] at f
    exact limits_of_cells hd hc hu h f g w e

end
end Witsenhausen.Anchor.Discharge.LateralTwoRest
