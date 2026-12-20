import Discharge.SecondProjection
import Discharge.Radius

/-! Second exterior jump. A second trial atom recovers movement above b + 7.
The old action is compared with a quadratic support continued by two ramps.
The income witness is a tilted Gaussian, uniform on each observation interval.
All rounding checks use naturals and the kernel. -/

namespace Witsenhausen.Anchor.Discharge.SecondProjectionRest

open MeasureTheory ProbabilityTheory Set Real ProjectionOuter
open SecondProjection (unit pos φLo φHi phi_lo phi_hi gain_bound localMass ratio first_moment
    gauss_left shadow tariff tariff_spec bill density_pos surv_pos surv_anti ratio_shift
    moment_upper tail_move energy dual tiltMass)
open CrossBounds
open scoped ENNReal

noncomputable section

set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 1800000

/- A two-point Padé bound for the Gaussian Mills ratio. At the first
cut the standardized argument is as small as one. The polynomial
residuals certify both directions uniformly, including tiny tails. -/

private def num : List ℕ := [312390267909505, 493096915561205, 378980214850852, 182438325779230,
        59769562054051, 13632066333394, 2121687849994, 207926541067,
        10000000000]

private def den : List ℕ := [249251371710065, 592308237152197, 650350374084315, 434606401204915,
        195654539030491, 61871249904045, 13839992874461, 2131687849994,
        207926541067, 10000000000]

private def poly (L : List ℕ) := pe (L.map Nat.cast)

private theorem mills {t : ℝ} (ht : 0 < t) :
        phi t * poly num t / poly den t ≤ 1.0000001 * Q t ∧
        0.9999999 * Q t ≤ phi t * poly num t / poly den t := by
    let N := num.map (fun i => (i:ℝ))
    let D := den.map (fun i => (i:ℝ))
    let S : List ℝ := [249251371710065, 279917969242692, 157253458523110, 55626186354063,
        13216213251261, 2101687849994, 207926541067, 10000000000,
        0, 0]
    let A : List ℝ := [62126246406201627001772304225, 295267276703195067847173525610,
        675030489549822090478200187759, 987068246342705251903096919060,
        1035331833043821193246581099565, 827911447923848774770737519754,
        523563700942633638126762028215, 267999142960284175893179895734,
        129040101333289735262257374207, 29563825088863358696846860438,
        11378953016235499223672911957, 2740483520227943768082012208,
        545381455168091154897039775, 88647529957673983087038498,
        11536921781450147229779810, 1163268820056824753407196,
        85867203479966837498489, 4158530821340000000000,
        100000000000000000000]
    let B : List ℝ := [62126246192496355003072304225, 295267285638227277455073525610,
        675030497377542081435060187759, 987068254695104319485696919060,
        1035331839448971736458421099565, 827911450536269828012477519754,
        523563710270977019115822028215, 267999151079506717477079895734,
        96341008154144066423317374207, 48965508841039175420306860438,
        11378953301752418355572911957, 2740483563461700767962012208,
        545381459326621976237039775, 88647530157673983087038498,
        11536921781450147229779810, 1163268820056824753407196,
        85867203479966837498489, 4158530821340000000000,
        100000000000000000000]
    have dp (x : ℝ) (h : t ≤ x) : 0 < pe D x := by
        have hx := ht.trans_le h
        norm_num [D,den,pe]
        positivity
    have np (x : ℝ) (h : t ≤ x) : 0 ≤ pe N x ∧ x * pe N x ≤ pe D x := by
        have hx := ht.trans_le h
        refine ⟨pe_nonneg (by norm_num [N,num]) hx.le, ?_⟩
        have e : pe D x - x * pe N x = pe S x := by
            norm_num [D,N,num,den,S,pe]
            ring
        exact sub_nonneg.mp ((pe_nonneg (by norm_num [S]) hx.le).trans e.ge)
    let f (x : ℝ) := -(phi x * pe N x / pe D x)
    let v (x : ℝ) := (x*pe N x*pe D x - (pe (pd N) x*pe D x - pe N x*pe (pd D) x)) /
        pe D x ^ 2
    have bounds (x : ℝ) (hx : t ≤ x) : 0.9999999 ≤ v x ∧ v x ≤ 1.0000001 := by
        have a := pe_nonneg (p := A) (by norm_num [A]) (ht.le.trans hx)
        have b := pe_nonneg (p := B) (by norm_num [B]) (ht.le.trans hx)
        let u := x*pe N x*pe D x - (pe (pd N) x*pe D x - pe N x*pe (pd D) x)
        have e : 10^7*u - 9999999*pe D x^2 = pe A x := by
            norm_num [u,N,D,num,den,A,pe,pd,padd]
            ring
        have g : 10000001*pe D x^2 - 10^7*u = pe B x := by
            norm_num [u,N,D,num,den,B,pe,pd,padd]
            ring
        change 0.9999999 ≤ u / pe D x ^ 2 ∧ u / pe D x ^ 2 ≤ 1.0000001
        rw [le_div_iff₀ (pow_pos (dp x hx) 2),div_le_iff₀ (pow_pos (dp x hx) 2)]
        constructor <;> linarith only [e,g,a,b]
    have der (x : ℝ) (hx : x ∈ Ici t) : HasDerivAt f (phi x * v x) x := by
        apply ((((hasDerivAt_phi x).mul (hasDerivAt_pe N x)).div
            (hasDerivAt_pe D x) (dp x hx).ne').neg).congr_deriv
        simp only [Pi.mul_apply,v]
        ring
    have pos (x : ℝ) (hx : x ∈ Ioi t) : 0 ≤ phi x * v x :=
        mul_nonneg (phi_pos _).le (le_trans (by norm_num) (bounds x (le_of_lt hx)).1)
    have lim := tendsto_ratio ht dp np
    have e := integral_Ioi_of_hasDerivAt_of_nonneg' der pos lim
    have i := integrableOn_Ioi_deriv_of_nonneg' der pos lim
    rw [show poly num = pe N from rfl,show poly den = pe D from rfl,
        show phi t * pe N t / pe D t = ∫ x in Ioi t, phi x * v x by rw [e]; unfold f; ring,
        Q, ← integral_const_mul, ← integral_const_mul]
    constructor
    · refine setIntegral_mono_on i (phi_integrable.integrableOn.const_mul _)
          measurableSet_Ioi fun x hx => ?_
      rw [mul_comm (1.0000001:ℝ)]
      exact mul_le_mul_of_nonneg_left (bounds x (le_of_lt hx)).2 (phi_pos x).le
    · refine setIntegral_mono_on (phi_integrable.integrableOn.const_mul _) i
          measurableSet_Ioi fun x hx => ?_
      rw [mul_comm (0.9999999:ℝ)]
      exact mul_le_mul_of_nonneg_left (bounds x (le_of_lt hx)).1 (phi_pos x).le

private def numAt (i : ℕ) :=
    159943817169666560000000000000000000000000000000000000 +
        i * (12623281038366848000000000000000000000000000000000 +
        i * (485094675009090560000000000000000000000000000 +
        i * (11676052849870720000000000000000000000000 +
        i * (191262598572963200000000000000000000 +
        i * (2181130613343040000000000000000 +
        i * (16973502799952000000000000 +
        i * (83170616426800000000 +
        i * (200000000000000))))))))

private def denAt (i : ℕ) :=
    127616702315553280000000000000000000000000000000000000 +
        i * (15163090871096243200000000000000000000000000000000 +
        i * (832448478827923200000000000000000000000000000 +
        i * (27814809677114560000000000000000000000000 +
        i * (626094524897571200000000000000000000 +
        i * (9899399984647200000000000000000 +
        i * (110719942995688000000000000 +
        i * (852675139997600000000 +
        i * (4158530821340000 +
        i * (10000000000)))))))))

private def tailLo (i : ℕ) : ℕ :=
    10000000 * φLo i * numAt i / (10000001 * denAt i)

private def tailHi (i : ℕ) : ℕ :=
    Fix.cdiv (10000000 * φHi i * numAt i) (9999999 * denAt i)

private theorem tail {i : ℕ} (hi : 0 < i) :
        unit (tailLo i) ≤ Q (pos i) ∧ Q (pos i) ≤ unit (tailHi i) := by
    have x : 0 < pos i := by unfold pos; positivity
    have a : (numAt i : ℝ) = poly num (pos i) * 20000^9 := by
        unfold numAt
        push_cast
        norm_num [poly,num,pe,pos]
        ring
    have b : (denAt i : ℝ) = poly den (pos i) * 20000^9 := by
        unfold denAt
        push_cast
        norm_num [poly,den,pe,pos]
        ring
    have p : 0 < denAt i := by unfold denAt; positivity
    have q : 0 < poly den (pos i) := by
        norm_num [poly,den,pe]
        positivity
    have nn : 0 ≤ poly num (pos i) := pe_nonneg (by norm_num [num]) x.le
    have lo := val_ndiv_le (10000000 * φLo i * numAt i)
        (show 0 < 10000001 * denAt i by positivity)
    have up := val_cdiv_ge (10000000 * φHi i * numAt i)
        (show 0 < 9999999 * denAt i by positivity)
    have e := (div_le_iff₀ q).mp (mills x).1
    have f := (le_div_iff₀ q).mp (mills x).2
    have c := mul_le_mul_of_nonneg_right (phi_lo i) nn
    have d := mul_le_mul_of_nonneg_right (phi_hi i) nn
    change (tailLo i:ℝ) ≤ _ at lo
    change _ ≤ (tailHi i:ℝ) at up
    push_cast at lo up
    rw [a,b,le_div_iff₀ (by positivity)] at lo
    rw [a,b,div_le_iff₀ (by positivity)] at up
    unfold unit at c d ⊢
    constructor
    · apply le_of_mul_le_mul_right _ q
      linarith only [lo,e,c]
    · apply le_of_mul_le_mul_right _ q
      linarith only [up,f,d]

private theorem tails : Q 3 ≤ 0.00136 ∧ Q 4.25 ≤ 0.000011 ∧ Q 5.25 ≤ 0.00000008 := by
    have b := (tail (i := 60000) (by decide)).2
    have c := (tail (i := 85000) (by decide)).2
    have d := (tail (i := 105000) (by decide)).2
    have h : tailHi 60000 ≤ 1360000000000000 ∧
            tailHi 85000 ≤ 11000000000000 ∧ tailHi 105000 ≤ 80000000000 := by
        decide +kernel
    obtain ⟨hb,hc,hd⟩ := h
    have bound {i j : ℕ} (e : i ≤ j) : unit i ≤ unit j := by unfold unit; gcongr
    have l := b.trans (bound hb)
    have m := c.trans (bound hc)
    have n := d.trans (bound hd)
    norm_num [pos,unit] at l m n ⊢
    exact ⟨l,m,n⟩

section Observations

variable {x y w l r m c v : ℝ} {a : Point}

private theorem exp_bounds (hy : 0 ≤ y) (hx : x ≤ w) (hw : 0 < w) :
        x * (exp (y*x) - 1) ≤ x^2 * ((exp (y*w) - 1) / w) ∧
        exp (y*x) - 1 - y*x ≤ x^2 * ((exp (y*w) - 1 - y*w) / w^2) := by
    have first (a : ℝ) : exp (y*a) - 1 = a * ∫ t in (0:ℝ)..y, exp (t*a) := by
        rw [← intervalIntegral.integral_const_mul,
            intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun t => exp (t*a))]
        · simp
        · intro t _
          convert ((hasDerivAt_id' t).mul_const a).exp using 1
          ring
        · exact Continuous.intervalIntegrable (by fun_prop) _ _
    have second (a : ℝ) :
            exp (y*a) - 1 - y*a = a^2 * ∫ t in (0:ℝ)..y, (y-t)*exp (t*a) := by
        rw [← intervalIntegral.integral_const_mul,
            intervalIntegral.integral_eq_sub_of_hasDerivAt
                (f := fun t => ((y-t)*a+1)*exp (t*a))]
        · simp
          ring
        · intro t _
          convert ((((hasDerivAt_id' t).const_sub y).mul_const a).add_const 1).mul
              ((hasDerivAt_id' t).mul_const a).exp using 1
          ring
        · exact Continuous.intervalIntegrable (by fun_prop) _ _
    constructor
    · rw [first x, first w, mul_div_cancel_left₀ _ hw.ne', ← mul_assoc, ← sq]
      apply mul_le_mul_of_nonneg_left _ (sq_nonneg x)
      apply intervalIntegral.integral_mono_on hy
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      exact fun t ht => exp_le_exp.mpr (mul_le_mul_of_nonneg_left hx ht.1)
    · rw [second x, second w, mul_div_cancel_left₀ _ (pow_ne_zero 2 hw.ne')]
      apply mul_le_mul_of_nonneg_left _ (sq_nonneg x)
      apply intervalIntegral.integral_mono_on hy
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      exact fun t ht => mul_le_mul_of_nonneg_left
          (exp_le_exp.mpr (mul_le_mul_of_nonneg_left hx ht.1)) (sub_nonneg.mpr ht.2)

private theorem translate (y t c : ℝ) :
        phi (y-t) = phi (y-c) * exp ((y-c)*(t-c) - (t-c)^2/2) := by
    rw [phi_exp (y-t), phi_exp (y-c), mul_assoc, ← exp_add]
    ring_nf

private theorem density_upper (ha : Point.Local m l r c v y a) (hy : c ≤ y)
        (hw : 0 < w) (hr : r-c ≤ w) (hm : 0 ≤ m) {V : ℝ} (hv : v ≤ V) :
        a.p ≤ m * ProjectionOuter.density (y-c) w V := by
    let p := phi (y-c)
    let k := (exp ((y-c)*w) - 1 - (y-c)*w) / w^2
    have pk : 0 ≤ p*k := mul_nonneg (phi_pos _).le
        (div_nonneg (by linarith [add_one_le_exp ((y-c)*w)]) (sq_nonneg _))
    have h := ha.moments 1 0 (p-p*(y-c)*c) (p*(y-c)) (p*k) (by
        intro t ht
        simp only [one_mul, zero_mul, add_zero]
        rw [translate y t c]
        have e := (exp_bounds (sub_nonneg.mpr hy)
            (show t-c ≤ w by linarith [ht.2]) hw).2
        have f : exp ((y-c)*(t-c)-(t-c)^2/2) ≤ 1+(y-c)*(t-c)+k*(t-c)^2 := by
            apply le_trans (exp_le_exp.mpr (sub_le_self _ (by positivity)))
            unfold k
            linarith
        exact (mul_le_mul_of_nonneg_left f (phi_pos _).le).trans_eq (by unfold p; ring))
    simp only [one_mul, zero_mul, add_zero, sub_add_cancel] at h
    unfold ProjectionOuter.density
    change a.p ≤ m * (p * (1+k*V))
    apply h.trans
    apply mul_le_mul_of_nonneg_left _ hm
    linarith only [mul_le_mul_of_nonneg_left hv pk]

private theorem drift_upper (ha : Point.Local m l r c v y a) (hy : c ≤ y)
        (hw : 0 < w) (hr : r-c ≤ w) (hm : 0 < m) {L V : ℝ}
        (hl : c-l ≤ L) (hL : 0 ≤ L) (hv : v ≤ V) (hV : 0 ≤ V) :
        a.m ≤ c + drift (y-c) w L V := by
    let p := phi (y-c)
    let k := (exp ((y-c)*w) - 1) / w + L/2
    have sec : y-c ≤ (exp ((y-c)*w) - 1) / w := by
        rw [le_div_iff₀ hw]
        linarith only [add_one_le_exp ((y-c)*w)]
    have hk : y-c ≤ k := by
        unfold k
        linarith
    have k0 : 0 ≤ k := (sub_nonneg.mpr hy).trans hk
    have h := ha.moments (-c) 1 (-(p*c)) p (p*k) (by
        intro t ht
        have e : (t-c)*exp ((y-c)*(t-c) - (t-c)^2/2) ≤ t-c + k*(t-c)^2 := by
            rcases le_total c t with h | h
            · apply le_trans (mul_le_mul_of_nonneg_left
                  (exp_le_exp.mpr (sub_le_self _ (by positivity))) (sub_nonneg.mpr h))
              have s := (exp_bounds (sub_nonneg.mpr hy)
                  (show t-c ≤ w by linarith [ht.2]) hw).1
              unfold k
              linarith only [s,mul_nonneg hL (sq_nonneg (t-c))]
            · apply le_trans (mul_le_mul_of_nonpos_left (add_one_le_exp _)
                  (sub_nonpos.mpr h))
              have b : y-c - (t-c)/2 ≤ k := by
                  unfold k
                  linarith only [ht.1, hl, sec]
              linarith only [mul_le_mul_of_nonneg_right b (sq_nonneg (t-c))]
        rw [translate y t c]
        unfold p
        linarith only [mul_le_mul_of_nonneg_left e (phi_pos (y-c)).le])
    have low : m*(p*exp (-(V/2))) ≤ a.p := by
        refine le_trans (mul_le_mul_of_nonneg_left
            (mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) (phi_pos _).le) hm.le) ha.lower
        linarith
    rw [← sub_le_iff_le_add']
    refine le_min (by linarith [ha.end_le]) ?_
    change a.m-c ≤ k*V/exp (-(V/2))
    rw [le_div_iff₀ (exp_pos _)]
    apply le_of_mul_le_mul_left _ ha.pos
    have t := mul_le_mul_of_nonneg_left hv
        (mul_nonneg hm.le (mul_nonneg (show 0 ≤ p from (phi_pos _).le) k0))
    linarith only [mul_le_mul_of_nonneg_right h (exp_pos (-(V/2))).le,
        mul_le_mul_of_nonneg_right t (exp_pos (-(V/2))).le,
        mul_le_mul_of_nonneg_right low (mul_nonneg k0 hV)]

private theorem mean_lower (ha : Point.Local m l r c v y a) (hy : r ≤ y)
        (hc : c ≤ r) : c ≤ a.m := by
    have h := ha.moments c (-1) (phi (y-c)*c) (-(phi (y-c))) 0 (by
        intro t ht
        have hty : 0 ≤ y-t := by linarith [ht.2]
        have hcy : 0 ≤ y-c := by linarith
        rcases le_total t c with h | h
        · have z : phi (y-t) ≤ phi (y-c) := phi_mono (by
              rw [abs_of_nonneg hty, abs_of_nonneg hcy]
              linarith)
          linarith only [mul_le_mul_of_nonneg_left z (sub_nonneg.mpr h)]
        · have z : phi (y-c) ≤ phi (y-t) := phi_mono (by
              rw [abs_of_nonneg hty, abs_of_nonneg hcy]
              linarith)
          linarith only [mul_le_mul_of_nonneg_left z (sub_nonneg.mpr h)])
    apply le_of_mul_le_mul_left _ ha.pos
    linarith only [h]

private theorem pair_sum {a b z : Point} (ha : 0 < a.p) (hb : 0 < b.p) (hz : 0 < z.p) :
        (a.add b).pair z ≤ a.pair z + b.pair z := by
    have hab := add_pos ha hb
    have j : (z.m-(a.add b).m)^2 * (a.p+b.p) ≤
            (z.m-a.m)^2*a.p+(z.m-b.m)^2*b.p := by
        apply le_of_mul_le_mul_right _ hab
        rw [mul_assoc, ← sq, ← mul_pow]
        unfold Point.add
        dsimp
        rw [sub_mul, div_mul_cancel₀ _ hab.ne']
        linarith only [mul_nonneg (mul_pos ha hb).le (sq_nonneg (a.m-b.m))]
    unfold Point.pair inward
    change _ / (a.p+b.p+z.p) ≤ _ + _
    rw [div_le_iff₀ (by positivity)]
    have first : (z.m-a.m)^2*a.p*z.p ≤
            (z.m-a.m)^2*a.p*z.p/(a.p+z.p)*(a.p+b.p+z.p) := by
        nth_rw 1 [← div_mul_cancel₀ ((z.m-a.m)^2*a.p*z.p) (add_pos ha hz).ne']
        exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    have last : (z.m-b.m)^2*b.p*z.p ≤
            (z.m-b.m)^2*b.p*z.p/(b.p+z.p)*(a.p+b.p+z.p) := by
        nth_rw 1 [← div_mul_cancel₀ ((z.m-b.m)^2*b.p*z.p) (add_pos hb hz).ne']
        exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    change (z.m-(a.add b).m)^2*(a.p+b.p)*z.p ≤ _
    linarith only [mul_le_mul_of_nonneg_right j hz.le, first, last]

private theorem fee_pair {a b : Point} (ha : 0 < a.p) (hb : 0 < b.p) (x : ℝ) :
        a.square x + b.square x = a.pair b + (a.add b).square x := by
    unfold Point.square Point.pair Point.add inward
    dsimp
    field_simp
    ring

private theorem fee_le (i : Insertion) (y : ℝ) (ha : 0 < a.p) :
        i.fee y a ≤ a.pair (i.near y) + a.pair (i.far y) + (i.near y).pair (i.far y) := by
    have hn : 0 < (i.near y).p := mul_pos (Anchor.source_Ioo (by linarith)) (phi_pos _)
    have hf : 0 < (i.far y).p := mul_pos (Anchor.source_Ioi _) (phi_pos _)
    unfold Insertion.fee Insertion.average
    dsimp only
    rw [fee_pair ha hn, add_assoc, fee_pair (add_pos ha hn) hf]
    simp only [Point.square, sub_self, zero_pow (by decide : 2 ≠ 0), mul_zero, add_zero,
        add_assoc]
    exact add_le_add le_rfl (pair_sum ha hn hf)

variable {u : ℝ}
private theorem decay {t d D : ℝ} (h : 3 ≤ D) (ht : 1 ≤ t+D) (hd : D ≤ d) :
        d^2 * phi (t+d) ≤ D^2 * phi (t+D) := by
    let z := ((t+d)^2 - (t+D)^2)/2
    have e : phi (t+D) = exp z * phi (t+d) := by
        rw [phi_exp (t+D), phi_exp (t+d), mul_left_comm, ← exp_add]
        unfold z
        ring_nf
    have hz : d-D+(d-D)^2/2 ≤ z := by
        unfold z
        linarith only [mul_le_mul_of_nonneg_right ht (sub_nonneg.mpr hd)]
    have g : d^2 ≤ D^2*(z+1) := by
        have a : 2*D ≤ D^2 := by nlinarith
        have b : 2 ≤ D^2 := by nlinarith
        linarith only [mul_le_mul_of_nonneg_left hz (sq_nonneg D),
            mul_le_mul_of_nonneg_right a (sub_nonneg.mpr hd),
            mul_le_mul_of_nonneg_right b (sq_nonneg (d-D))]
    rw [e, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right
        (g.trans (mul_le_mul_of_nonneg_left (add_one_le_exp z) (sq_nonneg D))) (phi_pos _).le

private theorem remote_le {n D : ℝ} (ha : Point.Remote m r y a) (hn : 0 < n)
        (hD : 10 ≤ D) (hr : D ≤ u-r) :
        a.pair ⟨n*phi (y-u),u⟩ ≤ remote m n D (y-u) := by
    have hm : 0 < m := pos_of_mul_pos_left (ha.pos.trans_le ha.density) (phi_pos _).le
    have hn' := mul_pos hn (phi_pos (y-u))
    have major {d : ℝ} (h : 3 ≤ d) (ht : 1 ≤ y-u+d) (hd : d ≤ u-a.m) :
            a.pair ⟨n*phi (y-u),u⟩ ≤ d^2*(m*phi (y-u+d)) := by
        have p := a.pair_le ⟨n*phi (y-u),u⟩ ha.pos hn'.le u
        simp only [Point.square, sub_self, zero_pow (by decide : 2 ≠ 0), mul_zero,
            add_zero] at p
        have e := decay h ht hd
        rw [show y-u+(u-a.m) = y-a.m by ring] at e
        exact p.trans (by linarith only [
            mul_le_mul_of_nonneg_right ha.density (sq_nonneg (u-a.m)),
            mul_le_mul_of_nonneg_left e hm.le])
    unfold remote
    split
    next h =>
        rcases le_total (u-a.m) (-3*(y-u)) with b | b
        · have p := a.pair_le ⟨n*phi (y-u),u⟩ ha.pos hn'.le a.m
          simp only [Point.square, sub_self, zero_pow (by decide : 2 ≠ 0), mul_zero,
              zero_add, sub_sq_comm a.m u] at p
          rw [mul_comm (n*phi (y-u))] at p
          apply p.trans
          apply mul_le_mul _ (le_max_left _ _) hn'.le (by positivity)
          nlinarith only [pow_le_pow_left₀ (by linarith [ha.end_le] : 0 ≤ u-a.m) b 2]
        · have p := major (by linarith) (by linarith) b
          rw [show y-u + -3*(y-u) = -2*(y-u) by ring,
              show (-3*(y-u))^2 = 9*(y-u)^2 by ring] at p
          exact p.trans (mul_le_mul_of_nonneg_left (le_max_right _ _) (by positivity))
    next h =>
        exact major (by linarith) (by linarith) (by linarith [ha.end_le])

private theorem inward_mono {p q P Q d D : ℝ} (hp : 0 < p) (hq : 0 ≤ q)
        (pP : p ≤ P) (qQ : q ≤ Q) (dd : 0 ≤ d) (dD : d ≤ D) :
        inward p q d ≤ inward P Q D := by
    have hP := hp.trans_le pP
    have hQ := hq.trans qQ
    unfold inward
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have e : p*q*(P+Q) ≤ P*Q*(p+q) := by
        linarith only [mul_le_mul_of_nonneg_left qQ (mul_pos hp hP).le,
            mul_le_mul_of_nonneg_left pP (mul_nonneg hq hQ)]
    simp only [mul_assoc]
    apply mul_le_mul (pow_le_pow_left₀ dd dD 2) _ (by positivity) (by positivity)
    linarith only [e]

/- An upward posterior mean reduces the loss to the inserted action.
Using this reduction before bounding the likelihood shifts the argument
of the exponential by 0.23. -/
private theorem discount {D B V : ℝ} (ha : Point.Local m l r c v y a)
        (hy : 1 ≤ y-c) (hw : w ∈ Ioc (0:ℝ) 1) (hr : r-c ≤ w)
        (hm : 0 < m) (hb : 0 < B) (hv : v ≤ (1+0.23*w)*V)
        (hV : 0 ≤ V) (low : c ≤ a.m) (hd : 6.4375 ≤ D) (hu : D ≤ 8) :
        inward a.p B (c+D-a.m) ≤ inward (m*ProjectionOuter.density (y-c) w V) B D := by
    let x := y-c
    let p := phi x
    let k := (exp ((x-0.23)*w) - 1 - (x-0.23)*w) / w^2
    have hp : 0 < p := phi_pos _
    have wp := hw.1
    have kp : 0 ≤ k :=
        div_nonneg (by linarith only [add_one_le_exp ((x-0.23)*w)]) (sq_nonneg _)
    have h := ha.moments (1+0.23*c) (-0.23) (p-p*(x-0.23)*c) (p*(x-0.23)) (p*k) (by
        intro t ht
        rw [translate y t c]
        have e : (1-0.23*(t-c))*exp (x*(t-c)-(t-c)^2/2) ≤
                1+(x-0.23)*(t-c)+k*(t-c)^2 := by
            refine le_trans (mul_le_mul_of_nonneg_right
                (show 1-0.23*(t-c) ≤ exp (-0.23*(t-c)) by
                    linarith only [add_one_le_exp (-0.23*(t-c))]) (exp_pos _).le) ?_
            rw [← exp_add]
            apply le_trans (exp_le_exp.mpr
                (show -0.23*(t-c)+(x*(t-c)-(t-c)^2/2) ≤ (x-0.23)*(t-c) by
                    linarith only [sq_nonneg (t-c)]))
            have e := (exp_bounds (y := x-0.23) (by unfold x; linarith only [hy])
                (show t-c ≤ w by linarith only [ht.2,hr]) wp).2
            unfold k
            linarith only [e]
        change (1+0.23*c)*(p*exp (x*(t-c)-(t-c)^2/2)) +
            -0.23*(t*(p*exp (x*(t-c)-(t-c)^2/2))) ≤ _
        linarith only [mul_le_mul_of_nonneg_left e hp.le])
    have adj : (1+0.23*w)*k ≤ (exp (x*w)-1-x*w)/w^2 := by
        unfold k
        rw [← mul_div_assoc]
        apply div_le_div_of_nonneg_right _ (sq_nonneg _)
        have a := mul_le_mul_of_nonneg_right (add_one_le_exp (0.23*w))
            (exp_pos ((x-0.23)*w)).le
        rw [← exp_add,show 0.23*w+(x-0.23)*w = x*w by ring] at a
        linarith only [a,mul_nonneg (show 0 ≤ x-0.23 by unfold x; linarith only [hy])
            (sq_nonneg w)]
    let P := a.p*(1-0.23*(a.m-c))
    have upper : P ≤ m*ProjectionOuter.density (y-c) w V := by
        have t := (mul_le_mul_of_nonneg_left hv kp).trans
            ((show k*((1+0.23*w)*V) = (1+0.23*w)*k*V by ring).le.trans
                (mul_le_mul_of_nonneg_right adj hV))
        unfold ProjectionOuter.density P
        unfold p x at *
        linarith only [h,mul_le_mul_of_nonneg_left t (mul_pos hm hp).le]
    have ap := ha.pos
    have cap : a.m-c ≤ 1 := by linarith only [ha.end_le,hr,hw.2]
    have pp : 0 < P := mul_pos ap (by linarith only [cap])
    refine le_trans ?_ (inward_mono pp hb.le upper le_rfl (by linarith only [hd]) le_rfl)
    have d : (c+D-a.m)^2 ≤ D^2*(1-0.23*(a.m-c)) := by
        have r : 0 ≤ 2*D-0.23*D^2-(a.m-c) := by
            linarith only [mul_nonneg (sub_nonneg.mpr hd) (sub_nonneg.mpr hu),cap,hu]
        linarith only [mul_nonneg r (sub_nonneg.mpr low)]
    unfold inward
    refine div_le_div₀ (by positivity) ?_ (by positivity) ?_
    · unfold P
      linarith only [mul_le_mul_of_nonneg_right d (mul_pos ap hb).le]
    unfold P
    linarith only [mul_nonneg ap.le (sub_nonneg.mpr low)]

variable {β : ℝ} {q : Slice} {prior : Option (ℝ × ℝ)} {V L : ℝ}

private theorem gain_le (h : q.Checks prior) (hw : 0 < w) (hr : q.r-q.mean ≤ w)
        (hl : q.mean-q.l ≤ L) (hv : q.variance ≤ V) (hb : 0 ≤ β) (y : ℝ) :
        ENNReal.ofReal (gain q w L V β y) ≤ credit q.u β (q.history prior).range y := by
    unfold gain
    split
    case isFalse => simp
    rename_i hy
    refine le_iInf fun ⟨a,ha⟩ => ENNReal.ofReal_le_ofReal ?_
    obtain ⟨_,b,z,hb',hz,rfl⟩ := ha
    change Point.Local (source.real (Ioo q.a q.b)) q.l q.r q.mean q.variance y z at hz
    have hm := Anchor.source_Ioo h.ordered
    have hu := drift_upper hz hy hw hr hm hl
        ((sub_nonneg.mpr h.average.1).trans hl) hv (h.var_nn.trans hv)
    have bp := hb'.1.pos
    have bz : b.m ≤ z.m := (hb'.1.end_le.trans h.gap.le).trans hz.left
    have az : (b.add z).m ≤ z.m := by
        rw [Point.add, div_le_iff₀ (add_pos bp hz.pos)]
        linarith only [mul_le_mul_of_nonneg_left bz bp.le]
    have hh := phi_pos (y-q.mean)
    apply inward_mono (by positivity) (mul_nonneg hb (phi_pos _).le) _ le_rfl
        (le_max_left _ _)
    · exact max_le (sub_nonneg.mpr (az.trans (hz.end_le.trans h.jump.le)))
          (by linarith only [hu,az])
    · apply le_trans _ (le_add_of_nonneg_left bp.le)
      refine le_trans (mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) hh.le) hm.le) hz.lower
      linarith

end Observations

private structure Base (q : Slice) : Prop where
    eligible : q.Checks none
    start : q.c = q.l
    left : 5 ≤ q.a
    right : q.a ≤ 13
    offset : 2.375 ≤ q.c-q.a
    high : q.c-q.a ≤ 4
    short : 2.16 ≤ q.b-q.c
    long : q.b-q.c ≤ 5.25
    gap : 5.157 ≤ q.l-q.prev
    risk : q.base ≤ 0.18

private structure Frame (q : Slice) (w V L : ℝ) : Prop extends Base q where
    span : w ∈ Ioc (0:ℝ) 1
    width : q.r-q.mean ≤ w
    lower : q.mean-q.l ≤ L
    low : L ≤ 1
    effective : q.variance ≤ (1+0.23*w)*V
    nn : 0 ≤ V

private def fee (q : Slice) (D x : ℝ) :=
    ⨆ a : {a // Point.Local (localMass q) q.l q.r q.mean q.variance (x+q.mean) a},
        ENNReal.ofReal (inward a.val.p (survival q.b*phi (x-D)) (q.mean+D-a.val.m))

variable {q : Slice} {w D V L : ℝ}

open SecondProjection (distant distant_int remote_bound)

private theorem remote_pair {a b z x D : ℝ} {p : Point} (h : pooled a b (x+z) p)
        (hd : D ≤ z-b) (hD : 10 ≤ D) {B : ℝ} (hB : 1 ≤ 240000*B) (bp : 0 < B) :
        inward p.p (B*phi x) (z-p.m) ≤ distant B (240000*B) D x := by
    have t := remote_le h bp hD hd
    rw [add_sub_cancel_right] at t
    exact t.trans (remote_bound le_rfl bp.le (measureReal_le_one.trans hB)
        (mul_le_mul_of_nonneg_right (by norm_num) bp.le) _)

private def rest (B F x : ℝ) :=
    distant B (240000*B) 11.59 x + distant B (240000*B) 12.65 (x-7.25) +
    7.25^2 * (B * (Ioi (4.25:ℝ)).indicator phi x +
        F * (Iic (-3:ℝ)).indicator phi (x-7.25))

private theorem rest_bound {B F : ℝ} (hb : 0 < B) (hf : 0 < F) :
        Measurable (fun x => ENNReal.ofReal (rest B F x)) ∧
        (∫⁻ x, ENNReal.ofReal (rest B F x)) ≤ ENNReal.ofReal (B*0.00165 + F*0.072) := by
    have h := continuous_phi.measurable
    have n := h.indicator (measurableSet_Ioi (a := (4.25:ℝ)))
    have f := h.indicator (measurableSet_Iic (a := (-3:ℝ)))
    constructor
    · apply ENNReal.measurable_ofReal.comp
      have dm (d : ℝ) : Measurable (distant B (240000*B) d) := by
          unfold distant
          exact (measurable_const.mul ((h.comp (by fun_prop)).indicator measurableSet_Iic)).add
              (measurable_const.mul ((h.comp (by fun_prop)).indicator measurableSet_Ici))
      unfold rest
      exact ((dm _).add ((dm _).comp (by fun_prop))).add
          (measurable_const.mul ((measurable_const.mul n).add
              (measurable_const.mul (f.comp (by fun_prop)))))
    obtain ⟨i,e,u⟩ := distant_int (D := 11.59) hb.le
        (show 0 ≤ 240000*B by positivity)
    obtain ⟨i',e',u'⟩ := distant_int (D := 12.65) hb.le
        (show 0 ≤ 240000*B by positivity)
    have j := (phi_integrable.indicator (measurableSet_Ioi (a := (4.25:ℝ)))).const_mul B
    have k := ((phi_integrable.indicator (measurableSet_Iic (a := (-3:ℝ)))).comp_sub_right
        7.25).const_mul F
    have pos (x : ℝ) : 0 ≤ rest B F x := by
        have a : 0 ≤ (Ioi (4.25:ℝ)).indicator phi x :=
            indicator_nonneg (fun t _ => (phi_pos t).le) _
        have v : 0 ≤ (Iic (-3:ℝ)).indicator phi (x-7.25) :=
            indicator_nonneg (fun t _ => (phi_pos t).le) _
        unfold rest
        exact add_nonneg (add_nonneg (u _) (u' _)) (by positivity)
    rw [← ofReal_integral_eq_lintegral_ofReal
        (show Integrable (rest B F) volume from (i.add (i'.comp_sub_right 7.25)).add
            ((j.add k).const_mul (7.25^2:ℝ))) (.of_forall pos)]
    apply ENNReal.ofReal_le_ofReal
    unfold rest
    rw [integral_add (by exact i.add (i'.comp_sub_right 7.25))
            (by exact (j.add k).const_mul (7.25^2:ℝ)),
        integral_add i (i'.comp_sub_right 7.25), integral_sub_right_eq_self, e, e',
        integral_const_mul, integral_add j k, integral_const_mul, integral_const_mul,
        integral_sub_right_eq_self, integral_indicator measurableSet_Ioi,
        integral_indicator measurableSet_Iic, ← noise_real_eq, ← noise_real_eq,
        noise_Ioi, noise_Iic_neg]
    have a := SecondProjection.tiny_tail (t := 4) (j := 80000) (a := 32000000000000)
        (by norm_num [SecondProjection.pos]) (by decide) (by decide +kernel)
    have b := SecondProjection.tiny_tail (t := 11.59-5) (j := 131800) (a := 24000000)
        (by norm_num [SecondProjection.pos]) (by decide) (by decide +kernel)
    have c := SecondProjection.tiny_tail (t := 12.65-5) (j := 153000) (a := 13000)
        (by norm_num [SecondProjection.pos]) (by decide) (by decide +kernel)
    unfold unit at a b c
    linarith only [mul_le_mul_of_nonneg_left tails.1 hf.le,
        mul_le_mul_of_nonneg_left tails.2.1 hb.le, hb, hf,
        mul_le_mul_of_nonneg_left a hb.le,mul_le_mul_of_nonneg_left b hb.le,
        mul_le_mul_of_nonneg_left c hb.le]

private theorem separate {s n B F x z : ℝ} (hb : 0 < B) (hf : 0 < F)
        (hn : 0 < n) (hnB : n ≤ B) (hz : z-s = 7.25) :
        Point.pair ⟨n*phi x,s⟩ ⟨F*phi (x-7.25),z⟩ ≤
            7.25^2 * (B * (Ioi (4.25:ℝ)).indicator phi x +
                F * (Iic (-3:ℝ)).indicator phi (x-7.25)) := by
    have a := mul_pos hn (phi_pos x)
    have b := mul_pos hf (phi_pos (x-7.25))
    simp only [Point.pair,hz,inward]
    rw [div_le_iff₀ (add_pos a b)]
    rcases le_or_gt x 4.25 with h|h
    · rw [indicator_of_notMem (show x ∉ Ioi (4.25:ℝ) from not_lt.mpr h),
          indicator_of_mem (show x-7.25 ∈ Iic (-3:ℝ) by
              exact mem_Iic.mpr (by linarith))]
      nlinarith only [sq_nonneg (F*phi (x-7.25))]
    rw [indicator_of_mem (mem_Ioi.mpr h),
        indicator_of_notMem (show x-7.25 ∉ Iic (-3:ℝ) by simp only [mem_Iic]; linarith)]
    linarith only [mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right hnB (phi_pos x).le) b.le,
        mul_nonneg (mul_pos hb (phi_pos x)).le a.le]

private def offer (q : Slice) (D : ℝ) : Insertion :=
    ⟨q.b,q.mean+D,q.mean+D+7.25⟩

private theorem cost_point (f : Frame q w V L) (hd : 6.4375 ≤ D)
        (x : ℝ) :
        surcharge (offer q D) (q.history none).range (x+q.mean) ≤
            fee q D x + ENNReal.ofReal (rest (survival q.b) (survival (q.b+7)) (x-D)) := by
    let B := survival q.b
    let F := survival (q.b+7)
    let n := source.real (Ioo q.b (q.b+7))
    let z := q.mean+D
    let X := x-D
    have b0 : 0 < B := Anchor.source_Ioi _
    have f0 : 0 < F := Anchor.source_Ioi _
    have n0 : 0 < n := Anchor.source_Ioo (by linarith)
    have b : 1 ≤ 240000*B :=
        SecondProjection.mass_second (by linarith only [f.right,f.high,f.long])
    have e : n+F = B := by
        unfold n F B
        rw [source_Ioo (by linarith),survival_eq,survival_eq]
        ring
    have l : 11.59 ≤ z-q.prev := by
        unfold z
        linarith only [hd,f.eligible.average.1,f.gap]
    have r : 12.65 ≤ z+7.25-q.r := by
        unfold z
        linarith only [hd,f.span.2,f.width]
    have u : x+q.mean-z = X := by unfold X z; ring
    have v : x+q.mean-(z+7.25) = X-7.25 := by linarith
    refine iSup_le fun ⟨a,ha⟩ => ?_
    obtain ⟨pooledA,y,t,hy,ht,rfl⟩ := ha
    have split := (fee_le (offer q D) (x+q.mean) pooledA.pos).trans
        (add_le_add (add_le_add (pair_sum hy.1.pos ht.pos
            (mul_pos n0 (phi_pos ((x+q.mean)-z)))) le_rfl) le_rfl)
    change (offer q D).fee _ _ ≤ y.pair ⟨n*phi (x+q.mean-z),z⟩ +
        t.pair ⟨n*phi (x+q.mean-z),z⟩ +
        (y.add t).pair ⟨F*phi (x+q.mean-(z+7.25)),z+7.25⟩ +
        Point.pair ⟨n*phi (x+q.mean-z),z⟩ ⟨F*phi (x+q.mean-(z+7.25)),z+7.25⟩ at split
    rw [u,v] at split
    have h1 : pooled q.a q.prev (X+z) y := by
        rw [show X+z = x+q.mean by linarith]
        exact hy.1
    have h2 : pooled q.b q.r (X-7.25+(z+7.25)) (y.add t) := by
        rw [show X-7.25+(z+7.25) = x+q.mean by linarith]
        exact pooledA
    have p := (inward_mono hy.1.pos (mul_pos n0 (phi_pos X)).le le_rfl
        (mul_le_mul_of_nonneg_right (show n ≤ B by linarith) (phi_pos X).le)
        (show 0 ≤ z-y.m by linarith [h1.end_le]) le_rfl).trans (remote_pair h1 l (by norm_num) b b0)
    have j := (inward_mono pooledA.pos (mul_pos f0 (phi_pos (X-7.25))).le le_rfl
        (mul_le_mul_of_nonneg_right (show F ≤ B by linarith) (phi_pos (X-7.25)).le)
        (show 0 ≤ z+7.25-(y.add t).m by linarith [h2.end_le]) le_rfl).trans
            (remote_pair h2 r (by norm_num) b b0)
    have et : t.m ≤ q.r := ht.end_le
    have k := inward_mono ht.pos (mul_pos n0 (phi_pos X)).le le_rfl
        (mul_le_mul_of_nonneg_right (show n ≤ B by linarith) (phi_pos X).le)
        (show 0 ≤ z-t.m by linarith) le_rfl
    have c := separate (x := X) (s := z) (z := z+7.25) b0 f0 n0 (by linarith) (by ring)
    refine le_trans ?_ (add_le_add (le_iSup
        (fun s : {s // Point.Local (localMass q) q.l q.r q.mean q.variance (x+q.mean) s} =>
            ENNReal.ofReal (inward s.val.p (B*phi X) (z-s.val.m))) ⟨t,ht⟩) le_rfl)
    refine le_trans ?_ ENNReal.ofReal_add_le
    apply ENNReal.ofReal_le_ofReal
    apply split.trans
    change _ ≤ inward t.p (B*phi X) (z-t.m) + rest B F X
    simp only [rest,Point.pair] at c ⊢
    linarith only [p,j,k,c]

private theorem fee_bound (f : Frame q w V L) (hd : 6.4375 ≤ D) (hu : D ≤ 8)
        {n : ℕ} (hn : 0 < n) {T : ℕ → ℝ} (ht : ∀ i < n, 0 ≤ T i) :
        (∫⁻ x, fee q D x) ≤ ENNReal.ofReal
            (bill (localMass q) (survival q.b) w V D n T + survival q.b * 0.000007) := by
    let M := localMass q
    let B := survival q.b
    have bp := surv_pos q.b
    have mp : 0 < M := Anchor.source_Ioo f.eligible.ordered
    have hv := f.nn
    have r := tariff_spec mp bp hv w D hn ht
    let F := tariff M B w V D n T
    let g := (Iic (1:ℝ)).indicator (fun x => phi (x-D))
    have i : Integrable g := (phi_integrable.comp_sub_right D).indicator measurableSet_Iic
    have posF (x : ℝ) : 0 ≤ F x := by
        have p := mul_pos mp (SecondProjection.density_pos hv w x)
        have l := mul_pos bp (phi_pos (x-D))
        exact (div_nonneg (mul_nonneg (mul_nonneg (sq_nonneg _) p.le) l.le)
            (add_pos p l).le).trans (r.2.2 x)
    let A (x : ℝ) := F x + 81*B*g x
    have ag (x : ℝ) : 0 ≤ 81*B*g x :=
        mul_nonneg (mul_nonneg (by norm_num) bp.le) (indicator_nonneg (fun t _ =>
            (phi_pos _).le) _)
    have integral : (∫ x, A x) ≤ bill M B w V D n T + B * 0.000007 := by
        unfold A F
        rw [integral_add r.1 (i.const_mul _), integral_const_mul, r.2.1]
        unfold g
        rw [integral_indicator measurableSet_Iic, gauss_left]
        have p := (Q_anti (show 5.25 ≤ D-1 by linarith)).trans tails.2.2
        unfold B
        linarith only [mul_le_mul_of_nonneg_left p bp.le,bp]
    refine le_trans ?_ (ENNReal.ofReal_le_ofReal integral)
    rw [ofReal_integral_eq_lintegral_ofReal (show Integrable A volume from
        r.1.add (i.const_mul _)) (.of_forall fun x => add_nonneg (posF x) (ag x))]
    apply lintegral_mono
    intro x
    refine iSup_le fun ⟨a,ha⟩ => ENNReal.ofReal_le_ofReal ?_
    have a0 := ha.pos
    have b0 := mul_pos bp (phi_pos (x-D))
    have u : 0 ≤ q.mean+D-a.m := by
        linarith only [ha.end_le, f.width, f.span.2,hd]
    unfold A
    rcases le_total 1 x with he|he
    · have low := mean_lower ha (by linarith only [he,f.span.2,f.width]) f.eligible.average.2
      have j := discount ha (by linarith only [he]) f.span f.width mp b0
          f.effective f.nn low hd hu
      rw [add_sub_cancel_right] at j
      exact j.trans ((r.2.2 x).trans (le_add_of_nonneg_right (ag _)))
    · refine le_trans ?_ (le_add_of_nonneg_left (posF _))
      unfold g
      rw [indicator_of_mem (mem_Iic.mpr he),inward,div_le_iff₀ (add_pos a0 b0)]
      have h : (q.mean+D-a.m)^2 ≤ 9^2 :=
          pow_le_pow_left₀ u (by linarith only [hu,ha.left,f.lower,f.low]) 2
      unfold B
      linarith only [mul_le_mul_of_nonneg_right h (mul_pos a0 b0).le,
          sq_nonneg (survival q.b * phi (x-D))]

private theorem cost_bound (f : Frame q w V L) (hd : 6.4375 ≤ D) (hu : D ≤ 8)
        {n : ℕ} (hn : 0 < n) {T : ℕ → ℝ} (ht : ∀ i < n, 0 ≤ T i) {A C : ℝ}
        (hp : 0 ≤ A) (hc : 0 ≤ C)
        (he : bill (localMass q) (survival q.b) w V D n T ≤
            localMass q*A + survival q.b*C) :
        (∫⁻ x, surcharge (offer q D) (q.history none).range x) ≤ ENNReal.ofReal
            (localMass q*A + survival q.b*(C+0.001657) + survival (q.b+7)*0.072) := by
    have B := surv_pos q.b
    have F := surv_pos (q.b+7)
    have M : 0 < localMass q := Anchor.source_Ioo f.eligible.ordered
    obtain ⟨m,g⟩ := rest_bound B F
    rw [← lintegral_add_right_eq_self _ q.mean]
    refine (lintegral_mono (cost_point f hd)).trans ?_
    have hmeas : Measurable (fun x => ENNReal.ofReal
            (rest (survival q.b) (survival (q.b+7)) (x-D))) :=
        m.comp (measurable_id.sub_const D)
    rw [lintegral_add_right _ hmeas]
    simp_rw [show ∀ x, x-D = x + -D from fun x => sub_eq_add_neg _ _]
    rw [lintegral_add_right_eq_self
        (fun x => ENNReal.ofReal (rest (survival q.b) (survival (q.b+7)) x))]
    refine (add_le_add ((fee_bound f hd hu hn ht).trans
        (ENNReal.ofReal_le_ofReal (add_le_add_right he _))) g).trans ?_
    rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
    exact ENNReal.ofReal_le_ofReal (by linarith)

private theorem move_eq {b : ℝ} (hb : 0 ≤ b) (u : ℝ) :
        (∫ x in Ioi b, (u-x)^2/25 ∂source) = move b u := by
    have i := Excess.moderate b (moderate_id.sub (moderate_const b))
    have j := (moderate_const (2*(u-b))).mul (moderate_id.sub (moderate_const b))
    have linear : survival b * Excess.mean b = 25*sourcePDF b := by
        rw [Excess.mean, Excess.physical, tail_first hb]
    rw [← Excess.physical, integral_div]
    have ident (x : ℝ) : (u-x)^2 = (x-b)^2 - 2*(u-b)*(x-b) + (u-b)^2 := by ring
    rw [funext ident]
    have part : Integrable (fun x => (x-b)^2 - 2*(u-b)*(x-b)) (Excess.law b) :=
        (Excess.moderate b (moderate_id.sub (moderate_const b)).sq).sub (Excess.moderate b j)
    rw [integral_add part (integrable_const _),
        integral_sub (Excess.moderate b (moderate_id.sub (moderate_const b)).sq)
            (i.const_mul _), integral_const_mul, Excess.average, Moments.constant]
    unfold move
    have h := Excess.moment b
    unfold Excess.raw at h
    linarith only [congrArg (fun a => survival b * a) h,
        congrArg (fun a => (b-2*u) * a) linear]

private theorem movement_eq {b : ℝ} (hb : 0 ≤ b) (u v : ℝ) :
        travel (Ioi b) (Insertion.mk b u v).send = ENNReal.ofReal (ProjectionOuter.movement b u v) ∧
            0 ≤ ProjectionOuter.movement b u v := by
    haveI := no_atoms
    let f (a x : ℝ) := (a-x)^2/25
    have fi (a : ℝ) : Integrable (f a) source :=
        ((moderate_const a).sub moderate_id).sq.integrable 0 25 |>.div_const _
    let diff (x : ℝ) := f v x - f u x
    have di : Integrable diff source := (fi v).sub (fi u)
    let g := (Ici (b+7)).indicator diff
    have gi : Integrable g source := di.indicator measurableSet_Ici
    have eq (x : ℝ) : ((Insertion.mk b u v).send x - x)^2/25 = f u x + g x := by
        simp only [Insertion.send, g, Set.indicator, mem_Ici, diff, f]
        split_ifs <;> linarith
    have eval : (∫ x in Ioi b, g x ∂source) = move (b+7) v - move (b+7) u := by
        have h : 0 ≤ b+7 := by linarith
        have s : Ici (b+7) ⊆ Ioi b :=
            fun _ e => lt_of_lt_of_le (by linarith : b < b+7) e
        unfold g
        rw [setIntegral_indicator measurableSet_Ici, inter_eq_right.mpr s,
            ← Measure.restrict_congr_set Ioi_ae_eq_Ici]
        unfold diff
        rw [integral_sub (fi v).integrableOn (fi u).integrableOn, ← move_eq h, ← move_eq h]
    unfold travel ProjectionOuter.movement
    simp_rw [eq]
    have it : Integrable (fun x => f u x + g x) (source.restrict (Ioi b)) :=
        (fi u).integrableOn.add gi.integrableOn
    have pos (x : ℝ) : 0 ≤ f u x + g x := by rw [← eq]; positivity
    rw [← ofReal_integral_eq_lintegral_ofReal it (.of_forall pos),
        ← move_eq hb, ← eval, ← integral_add (fi u).integrableOn gi.integrableOn]
    exact ⟨rfl,integral_nonneg pos⟩

private def avg (b : ℝ) := Excess.mean b - b

private def saved (b y : ℝ) :=
    survival (b+7) / survival b * (0.58 * (3.375 + avg (b+7) - y) - 0.072)

private def Old (q : Slice) (J : ℝ) :=
    ENNReal.ofReal (move q.b q.u + survival q.b * (q.h-J)) ≤ oldTail q.b q.u q.h

private def Credit (q : Slice) (G : ℝ) :=
    ∃ β : ℝ, 0 ≤ β ∧ ENNReal.ofReal (localMass q * G + β*q.h) ≤
        ∫⁻ y, credit q.u β (q.history none).range y

private def Cost (q : Slice) (w V δ A C : ℝ) :=
    6.4375 ≤ δ ∧ δ ≤ 8 ∧ 0 ≤ A ∧ 0 ≤ C ∧
    ∃ n : ℕ, ∃ T : ℕ → ℝ, 0 < n ∧ (∀ i < n, 0 ≤ T i) ∧
        bill (localMass q) (survival q.b) w V δ n T ≤ localMass q*A + survival q.b*C

private theorem comparison (f : Frame q w V L) {G J A C : ℝ}
        (orig : Old q J) (earn : Credit q G) (pay : Cost q w V D A C) :
        let y := q.mean+D-q.b
        let z := q.u-q.b
        q.price + ratio q*G + saved q.b y ≤
            J + (y^2 + 2*(z-y)*avg q.b)/25 + ratio q*A + C + 0.001657 := by
    intro y z
    have b0 : 0 ≤ q.b := by linarith [f.left,f.offset,f.short]
    have b7 : 0 ≤ q.b+7 := by linarith
    have bp := surv_pos q.b
    have fp := surv_pos (q.b+7)
    have mp : 0 < localMass q := Anchor.source_Ioo f.eligible.ordered
    obtain ⟨β,hβ,hg⟩ := earn
    obtain ⟨hd,hu,ha,hc,n,T,hn,ht,hp⟩ := pay
    let u := q.mean+D
    have eq := movement_eq b0 u (u+7.25)
    have bound := (add_le_add orig hg).trans ((f.eligible.test u (u+7.25) β hβ).trans
        (add_le_add le_rfl (cost_bound f hd hu hn ht ha hc hp)))
    change _ ≤ travel (Ioi q.b) (Insertion.mk q.b u (u+7.25)).send +
        ENNReal.ofReal β * ENNReal.ofReal q.h + _ at bound
    have c := eq.2
    have t := f.eligible.risk_nn
    rw [eq.1, ← ENNReal.ofReal_mul hβ, ← ENNReal.ofReal_add c (by positivity),
        ← ENNReal.ofReal_add (add_nonneg c (mul_nonneg hβ t)) (by positivity)] at bound
    have j := ENNReal.ofReal_add_le.trans bound
    rw [ENNReal.ofReal_le_ofReal_iff (by positivity)] at j
    apply le_of_mul_le_mul_left _ bp
    unfold ratio saved
    simp only [mul_add (survival q.b), ← mul_assoc (survival q.b), mul_div_cancel₀ _ bp.ne']
    unfold Slice.price y z avg
    unfold ProjectionOuter.movement move u at j
    linear_combination j - (2*(q.u-(q.mean+D))/25) * first_moment b0 +
        0.58 * first_moment b7

private theorem noCredit (q : Slice) : Credit q 0 := by

    exact ⟨0,le_rfl,by simp⟩

/- Profile the saving that an alternative tail action can make over
staying at u. The saving at excess x is affine in x for each displacement.
A parabola bounds the nearby actions. The extra linear and quadratic
terms only start once the distant actions become competitive. -/

private def penalty (k a j g T U x : ℝ) :=
    k*x^2 + a*x + j + g*max (x-T) 0 + (max (x-U) 0)^2/25

private def Supports (z h k a j g T U : ℝ) :=
    ∀ d r, Target 0 z h d r → ∀ x : ℝ, 0 ≤ x →
        h + 0.08*(x-z)*d ≤ r + d^2/25 + penalty k a j g T U x

private theorem supported {z h k a j g T U d r : ℝ}
        (hp : Supports z h k a j g T U) (hr : Target q.b q.u q.h d r)
        (ez : z = q.u-q.b) (eh : h = q.h) {x : ℝ} (hx : q.b < x) :
        (q.u-x)^2/25 + q.h - penalty k a j g T U (x-q.b) ≤ (q.u+d-x)^2/25 + r := by
    subst z
    subst h
    have t : Target 0 (q.u-q.b) q.h d r := by
        refine ⟨hr.nonneg,hr.risk_nn,?_,hr.binary,?_⟩
        · simp only [sub_zero]
          rw [show q.u-q.b+d = q.u+d-q.b by ring]
          exact hr.tested
        · intro u hu hd
          rw [show 0-(q.u-q.b) = q.b-q.u by ring]
          exact hr.oscillator u hu hd
    linarith only [hp d r t (x-q.b) (sub_nonneg.mpr hx.le)]

private def hinge (b s : ℝ) := survival (b+s) / survival b * avg (b+s)

private def remnant (b s : ℝ) := move (b+s) (b+s) / survival b

private theorem ramp_int {b s : ℝ} (hb : 0 ≤ b) (hs : 0 ≤ s) :
        let f (x : ℝ) := max (x-b-s) 0
        IntegrableOn f (Ioi b) source ∧
        (∫ x in Ioi b, f x ∂source) = survival b * hinge b s ∧
        (∫ x in Ioi b, (f x)^2/25 ∂source) = move (b+s) (b+s) := by
    intro f
    have e (x : ℝ) : f x = (Ioi (b+s)).indicator (fun x => x-(b+s)) x := by
        simp only [f,indicator,mem_Ioi]
        split
        · rw [max_eq_left (by linarith)]
          ring
        rw [max_eq_right (by linarith)]
    have g (x : ℝ) : (f x)^2/25 =
            (Ioi (b+s)).indicator (fun x => (b+s-x)^2/25) x := by
        rw [e]
        simp only [indicator,mem_Ioi]
        split <;> ring
    have i : Integrable (fun x => x-(b+s)) source :=
        (moderate_id.sub (moderate_const _)).integrable 0 25
    have sub := Ioi_subset_Ioi (le_add_of_nonneg_right hs : b ≤ b+s)
    have t := add_nonneg hb hs
    refine ⟨by rw [funext e]; exact (i.indicator measurableSet_Ioi).integrableOn,?_,?_⟩
    · simp_rw [e]
      rw [setIntegral_indicator measurableSet_Ioi,inter_eq_right.mpr sub,
          integral_sub (moderate_id.integrable 0 25).integrableOn (integrable_const _),
          tail_first t,setIntegral_const,smul_eq_mul,hinge,avg, ← mul_assoc,
          mul_div_cancel₀ _ (surv_pos _).ne',mul_sub, first_moment t]
      rfl
    simp_rw [g]
    rw [setIntegral_indicator measurableSet_Ioi,inter_eq_right.mpr sub,move_eq t]

private theorem profile_old {k a j g T U : ℝ} (hb : 0 ≤ q.b) (ht : 0 ≤ T) (hu : 0 ≤ U)
        (p : Supports (q.u-q.b) q.h k a j g T U) :
        Old q (25*k*remnant q.b 0 + a*avg q.b + j +
            g*hinge q.b T + remnant q.b U) := by
    let b := q.b
    let f (x : ℝ) := (q.u-x)^2/25 + q.h - penalty k a j g T U (x-b)
    have fi (u : ℝ) : IntegrableOn (fun x => (u-x)^2/25) (Ioi b) source :=
        (((moderate_const u).sub moderate_id).sq.integrable 0 25 |>.div_const _).integrableOn
    have ii : IntegrableOn (fun x => x-b) (Ioi b) source :=
        ((moderate_id.sub (moderate_const b)).integrable 0 25).integrableOn
    have u := ramp_int hb hu
    have it := ramp_int hb ht
    let S (x : ℝ) := (max (x-b-U) 0)^2/25
    have si : IntegrableOn S (Ioi b) source := by
        refine (fi (b+U)).mono' (by unfold S; fun_prop) (.of_forall fun x => ?_)
        rw [norm_of_nonneg (by unfold S; positivity : 0 ≤ S x)]
        unfold S
        rcases le_total 0 (x-b-U) with h|h
        · rw [max_eq_left h]
          exact le_of_eq (by ring)
        rw [max_eq_right h]
        norm_num
        positivity
    have e (x : ℝ) : k*(x-b)^2 = 25*k*((b-x)^2/25) := by ring
    have i₁ := ((fi b).const_mul (25*k)).add (ii.const_mul a)
    have i₂ := i₁.add (integrable_const j)
    have i₃ := i₂.add (it.1.const_mul g)
    have i₄ := i₃.add si
    have w := (fi q.u).add (integrable_const q.h)
    simp only [Pi.add_def, S] at i₁ i₂ i₃ i₄ w si
    have ip : IntegrableOn f (Ioi b) source := by
        unfold f penalty
        simp_rw [e]
        exact w.sub i₄
    have ev : ∫ x in Ioi b, f x ∂source = move b q.u + survival b *
            (q.h - (25*k*remnant b 0 + a*avg b + j + g*hinge b T + remnant b U)) := by
        unfold f penalty
        simp_rw [e]
        rw [integral_sub w i₄, integral_add (fi q.u) (integrable_const _),
            integral_add i₃ si, integral_add i₂ (it.1.const_mul g),
            integral_add i₁ (integrable_const _),
            integral_add ((fi b).const_mul (25*k)) (ii.const_mul a),
            integral_const_mul, integral_const_mul, integral_const_mul,
            integral_sub (moderate_id.integrable 0 25).integrableOn (integrable_const _),
            tail_first hb,move_eq hb,move_eq hb,it.2.1,u.2.2]
        simp only [setIntegral_const,smul_eq_mul,remnant,add_zero,avg]
        change move b q.u + survival b*q.h - (25*k*move b b +
            a*(25*sourcePDF b-survival b*b) + survival b*j + g*(survival b*hinge b T)
            + move (b+U) (b+U)) = _
        have m := first_moment hb
        rw [← m]
        have bp := surv_pos b
        field_simp
        ring
    unfold Old
    rw [← ev]
    have j0 := ip.integrable.sup (integrable_const 0)
    refine (ENNReal.ofReal_le_ofReal (integral_mono ip.integrable j0 le_sup_left)).trans ?_
    rw [ofReal_integral_eq_lintegral_ofReal j0 (.of_forall fun _ => le_max_right _ _)]
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    change ENNReal.ofReal (max (f x) 0) ≤ _
    rw [ENNReal.ofReal_max, ENNReal.ofReal_zero,
        max_eq_left (show 0 ≤ ENNReal.ofReal (f x) from bot_le)]
    refine le_trans ?_ (le_max_left _ _)
    refine le_iInf fun d => le_iInf fun r => le_iInf fun hr => ENNReal.ofReal_le_ofReal ?_
    exact supported p hr rfl rfl hx

private def Inner (s H k a j T : ℝ) :=
    ∀ z h, s ≤ z → h ≤ H → ∀ d r, Target 0 z h d r → d ≤ 1.375 →
        ∀ x : ℝ, 0 ≤ x → x ≤ T →
        h + 0.08*(x-z)*d ≤ r + d^2/25 + (k*x^2 + a*x + j)

/- The estimator has n levels. Its thresholds are supplied in reverse
order. The three sums use the same traversal and require no indexing. -/

open SecondProjection (qHi expense charge excess refund accum bill_bound valid_spec slope_spec)

private structure Trial where
    d : ℕ
    base : ℕ
    slope : ℕ
    last : ℕ
    levels : List ℕ

private structure Totals where
    count : ℕ
    base : ℕ
    slope : ℕ
    last : ℕ
    valid : Bool

private def total (w d n : ℕ) : List ℕ → Totals
    | [] => ⟨0,0,0,0,true⟩
    | t :: xs =>
        let v := total w d n xs
        let r := 2*v.count+1
        ⟨v.count+1, v.base + r*qHi t, v.slope + r*SecondProjection.expense w t,
            v.last + (2*(n-v.count)-1)*qHi (d-t),
            v.valid && 20000+w ≤ t && t+20000 ≤ d⟩

private theorem total_ok (w d n : ℕ) (xs : List ℕ) (valid : (total w d n xs).valid = true) :
        let v := total w d n xs
        ∃ T : ℕ → ℕ, (∀ i < v.count, 20000+w ≤ T i ∧ T i + 20000 ≤ d) ∧
            ∀ S : ℕ → ℕ, (∀ i < v.count, S i = T i) →
                charge S v.count = v.base ∧ excess S v.count w = v.slope ∧
                accum (fun i => (2*(n-i)-1)*qHi (d-S i)) v.count = v.last := by
    induction xs with
    | nil => exact ⟨fun _ => 0, by simp [total], fun _ _ => ⟨rfl,rfl,rfl⟩⟩
    | cons t xs ih =>
        simp only [total, Bool.and_eq_true, decide_eq_true_eq] at valid
        obtain ⟨T,ht,e⟩ := ih valid.1.1
        let j := (total w d n xs).count
        refine ⟨fun i => if i = j then t else T i, ?_, ?_⟩
        · intro i h
          change i < j+1 at h
          dsimp only
          split
          · exact ⟨valid.1.2, valid.2⟩
          exact ht _ (show i < j by omega)
        intro S hs
        have g : S j = t := by simpa using hs j (Nat.lt_succ_self j)
        obtain ⟨a,b,c⟩ := e S (by
            intro i h
            simpa only [if_neg (ne_of_lt (show i < j from h))] using hs i (Nat.lt_succ_of_lt h))
        unfold charge at a
        unfold excess at b
        simp only [total,charge,excess,accum,a,b,c,show S (total w d n xs).count = t from g,
            and_self]

private def validTrial (w : ℕ) (p : Trial) : Bool :=
    let v := total w p.d p.levels.length p.levels
    let n := v.count
    v.valid && 0 < n && n = p.levels.length && 128750 ≤ p.d && p.d ≤ 160000 &&
        v.base*p.d^2*10^9 ≤ p.base*10^18*(20000*n)^2 &&
        v.last*p.d^2*10^9 ≤ p.last*10^18*(20000*n)^2 &&
        v.slope*p.d^2*10^9 ≤ p.slope*10^18*2^40*w^2*20000*n^2

private def localFee (p : Trial) (V : ℝ) :=
    ((p.base:ℝ)+V*p.slope)/10^9

private def lastFee (p : Trial) := (p.last:ℝ)/10^9

private theorem trial_ok {W : ℕ} (hw : 0 < W) {p : Trial} (v : validTrial W p = true)
        (f : Frame q (pos W) V L) :
        Cost q (pos W) V (pos p.d) (localFee p V) (lastFee p) := by
    let n := p.levels.length
    simp only [validTrial,Bool.and_eq_true,decide_eq_true_eq] at v
    obtain ⟨⟨⟨⟨⟨⟨⟨hv,hn⟩,eq⟩,dl⟩,du⟩,a⟩,b⟩,c⟩ := v
    obtain ⟨T,ht,e⟩ := total_ok W p.d n _ hv
    obtain ⟨y,z,u⟩ := e T (fun _ _ => rfl)
    rw [eq] at hn ht y z u a b c
    have h := valid_spec (d := p.d) (a := p.base) (c := p.last) (T := T) hn (by
        simp only [SecondProjection.valid,Bool.and_eq_true,decide_eq_true_eq]
        unfold refund
        rw [y,u]
        exact ⟨a,b⟩)
    have i := slope_spec (T := T) (d := p.d) (s := p.slope) hn hw (by
        simp only [SecondProjection.validSlope,decide_eq_true_eq,z]
        exact c)
    have hh := f.nn
    have m : 0 < localMass q := Anchor.source_Ioo f.eligible.ordered
    have bp := surv_pos q.b
    have h₁ : (128750:ℝ) ≤ p.d := by exact_mod_cast dl
    have h₂ : (p.d:ℝ) ≤ 160000 := by exact_mod_cast du
    refine ⟨by unfold pos; linarith,by unfold pos; linarith,by unfold localFee; positivity,
        by unfold lastFee; positivity,n,pos ∘ T,hn,
        fun _ _ => by unfold Function.comp pos; positivity,
        ?_⟩
    have k := bill_bound hw le_rfl ht (a := 1) (b := 0) zero_le_one le_rfl
        (by norm_num) f.span.1 (by ring) m.le bp.le hh
    simp only [one_mul,zero_mul,add_zero] at k
    apply k.trans
    apply add_le_add _ (mul_le_mul_of_nonneg_left h.2 bp.le)
    apply mul_le_mul_of_nonneg_left _ m.le
    unfold localFee
    linarith only [h.1,mul_le_mul_of_nonneg_left i hh]

open SecondProjection (cut cut_eq mean_lower)

private def tick (x : ℕ) : ℝ := x/100000000

private theorem tick_nn (x : ℕ) : 0 ≤ tick x := by unfold tick; positivity

private theorem tick_le {x y : ℕ} (h : x ≤ y) : tick x ≤ tick y := by unfold tick; gcongr

private theorem cut_le {x y : ℕ} (h : x ≤ y) : cut x ≤ cut y := by unfold cut; gcongr

private structure ProfileData where
    k : ℕ
    a : ℕ
    j : ℕ
    g : ℕ
    T : ℕ
    U : ℕ

private def adjustment (q : Slice) (z h : ℝ) :=
    q.price-(z^2/25+h) + 0.08*(z-(q.u-q.b))*avg q.b

private def Model (q : Slice) (z h : ℝ) (p : ProfileData) :=
    Supports (q.u-q.b) q.h (tick p.k) (tick p.a + 0.08*(z-(q.u-q.b)))
        (tick p.j + (q.price-(z^2/25+h))) (tick p.g) (cut p.T) (cut p.U)

private def regular (q : Slice) (p : ProfileData) :=
    Model q (q.u-q.b) q.h p

/- Constant lower bounds for the risk in the band preceding the far tail. -/
private theorem half_binary {d : ℝ} {i j n : ℕ} (l : (i:ℝ)/256 ≤ d)
        (u : d ≤ (j:ℝ)/256)
        (v : n * 2^40 ≤ 1000 * crossBoxDn i j 128 256 6 4) :
        (n:ℝ)/1000 ≤ cross d 0.5 1 := by
    have e := crossBoxDn_le (p := 128) (q := 256) (m_pow := 6) (U := 4)
        (by decide) (by decide) (by decide) l u
    have f : ((128:ℕ):ℝ)/256 = 0.5 := by norm_num
    have g : ((256:ℕ):ℝ)/256 = 1 := by norm_num
    rw [f,g] at e
    refine le_trans ?_ e
    have h := Nat.cast_le (α := ℝ) |>.mpr v
    unfold Fix.val
    push_cast at h ⊢
    linarith only [h]

private theorem half_lo {d : ℝ} (hd : 1.375 ≤ d) (hu : d ≤ 3.75) :
        0.414 ≤ cross d 0.5 1 := by
    rcases le_total d (360/256) with m360|l352
    · exact le_trans (by norm_num : (0.414:ℝ) ≤ ((414:ℕ):ℝ)/1000)
          (half_binary (i := 352) (j := 360) (by push_cast; linarith)
              (by push_cast; linarith) (by decide +kernel))
    rcases le_total d (384/256) with m384|l360
    · exact le_trans (by norm_num : (0.414:ℝ) ≤ ((414:ℕ):ℝ)/1000)
          (half_binary (i := 360) (j := 384) (by push_cast; linarith)
              (by push_cast; linarith) (by decide +kernel))
    rcases le_total d (448/256) with m448|l384
    · exact le_trans (by norm_num : (0.414:ℝ) ≤ ((414:ℕ):ℝ)/1000)
          (half_binary (i := 384) (j := 448) (by push_cast; linarith)
              (by push_cast; linarith) (by decide +kernel))
    rcases le_total d (512/256) with m512|l448
    · exact le_trans (by norm_num : (0.414:ℝ) ≤ ((414:ℕ):ℝ)/1000)
          (half_binary (i := 448) (j := 512) (by push_cast; linarith)
              (by push_cast; linarith) (by decide +kernel))
    rcases le_total d (704/256) with m704|l512
    · exact le_trans (by norm_num : (0.414:ℝ) ≤ ((414:ℕ):ℝ)/1000)
          (half_binary (i := 512) (j := 704) (by push_cast; linarith)
              (by push_cast; linarith) (by decide +kernel))
    rcases le_total d (832/256) with m832|l704
    · exact le_trans (by norm_num : (0.414:ℝ) ≤ ((414:ℕ):ℝ)/1000)
          (half_binary (i := 704) (j := 832) (by push_cast; linarith)
              (by push_cast; linarith) (by decide +kernel))
    rcases le_total d (912/256) with m912|l832
    · exact le_trans (by norm_num : (0.414:ℝ) ≤ ((414:ℕ):ℝ)/1000)
          (half_binary (i := 832) (j := 912) (by push_cast; linarith)
              (by push_cast; linarith) (by decide +kernel))
    exact le_trans (by norm_num : (0.414:ℝ) ≤ ((414:ℕ):ℝ)/1000)
          (half_binary (i := 912) (j := 960) (by push_cast; linarith)
              (by push_cast; linarith) (by decide +kernel))

private def halfCells : ℕ → List ℕ → Bool
    | i, [] => 1460 ≤ i
    | i, j::xs =>
        65 * 65536 * 2^40 ≤ 6553600 * crossBoxDn i j 128 256 5 4 +
            2 * i^2 * 2^40 && halfCells j xs

private theorem halfCells_ok {d : ℝ} {i : ℕ} {xs : List ℕ}
        (lo : (i:ℝ)/256 ≤ d)
        (v : halfCells i xs = true) : 0.65 ≤ cross d 0.5 1 + 0.02*d^2 := by
    induction xs generalizing i with
    | nil =>
        simp only [halfCells,decide_eq_true_eq] at v
        have u : (1460:ℝ) ≤ i := by exact_mod_cast v
        have e : 1460/256 ≤ d := by linarith only [u,lo]
        have nn : 0 ≤ cross d 0.5 1 := by
            exact integral_nonneg fun x => by
                unfold inward
                have := tilt_pos d x
                positivity
        linarith only [pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 1460/256) e 2,nn]
    | cons j xs ih =>
        simp only [halfCells,Bool.and_eq_true,decide_eq_true_eq] at v
        rcases le_total d ((j:ℝ)/256) with h|h
        · have t := crossBoxDn_le (p := 128) (q := 256) (m_pow := 5) (U := 4)
              (by decide) (by decide) (by decide) lo h
          rw [show ((128:ℕ):ℝ)/256 = 0.5 by norm_num,
              show ((256:ℕ):ℝ)/256 = 1 by norm_num] at t
          have a := Nat.cast_le (α := ℝ) |>.mpr v.1
          unfold Fix.val at t
          push_cast at a t
          linarith only [t,a,pow_le_pow_left₀ (by positivity) lo 2]
        exact ih h v.2

private theorem half_far {d : ℝ} (l : 1.98 ≤ d) :
        0.65 ≤ cross d 0.5 1 + 0.02*d^2 := by
    have cert : halfCells 506
        [593, 843, 968, 1037, 1081, 1112, 1135, 1153, 1168, 1181,
         1193, 1204, 1215, 1226, 1237, 1249, 1262, 1278, 1297, 1323, 1362, 1434, 1460] = true := by
        decide +kernel
    exact halfCells_ok (by norm_num; linarith) cert

private def curve (K P s H d : ℝ) :=
    0.04 + (P-H)*K^2/2 - max (P-H) 0*K^4*d^2/24 +
        0.08*s*(K^2*d/6-K^4*d^3/120)

private theorem curved {K P z h d r s H : ℝ} (t : Target 0 z h d r) (hd : d ≤ 1.375)
        (hs : 0 ≤ s) (hz : s ≤ z) (hh : h ≤ H)
        (k₁ : 1 < K) (k₂ : K ≤ 2) (p : P ≤ crest K) :
        h + curve K P s H d*d^2 ≤ r + d^2/25 + 0.08*z*d := by
    have d0 := t.nonneg
    have kp : 0 < K := by linarith
    have a := t.oscillator K k₁ (by nlinarith [Real.pi_gt_three])
    have b := cos_le_quartic (x := K*d) (by positivity)
    have c := sin_le_quintic (x := K*d) (by positivity)
    simp only [pe] at b c
    have lower : 1-(K*d)^2/2 ≤ cos (K*d) := by
        exact Real.one_sub_sq_div_two_le_cos
    have e := mul_le_mul_of_nonneg_left
        (show P-H ≤ crest K-h by linarith only [p,hh]) (sub_nonneg.mpr (cos_le_one (K*d)))
    have f := mul_le_mul_of_nonneg_right hz
        (sub_nonneg.mpr (sin_le (by positivity : 0 ≤ K*d)))
    have g : (P-H)*(K*d)^2/2 - max (P-H) 0*(K*d)^4/24 ≤
            (P-H)*(1-cos (K*d)) := by
        rcases le_total 0 (P-H) with y|y
        · rw [max_eq_left y]
          linarith only [mul_le_mul_of_nonneg_left b y]
        rw [max_eq_right y]
        linarith only [mul_le_mul_of_nonpos_left lower y]
    apply le_of_mul_le_mul_left _ kp
    unfold curve
    have a' := mul_le_mul_of_nonneg_left a kp.le
    rw [mul_add,mul_div_cancel₀ _ kp.ne'] at a'
    linarith only [a',mul_le_mul_of_nonneg_left e kp.le,f,
        mul_le_mul_of_nonneg_left c hs,mul_le_mul_of_nonneg_left g kp.le]

private theorem curve_low {K P s H l u v d : ℝ} (hs : 0 ≤ s)
        (hl : 0 ≤ l) (x : l ≤ d) (y : d ≤ u)
        (a : v ≤ curve K P s H l) (b : v ≤ curve K P s H u) :
        v ≤ curve K P s H d := by
    rcases (x.trans y).eq_or_lt with e|e
    · rw [le_antisymm y (e.ge.trans x)]
      exact b
    apply le_of_mul_le_mul_left _ (sub_pos.mpr e)
    have t := mul_nonneg (sub_nonneg.mpr e.le) (mul_nonneg
        (sub_nonneg.mpr x) (sub_nonneg.mpr y))
    have i := mul_nonneg t (pow_nonneg (sq_nonneg K) 2)
    unfold curve at *
    linarith only [mul_le_mul_of_nonneg_left a (sub_nonneg.mpr y),
        mul_le_mul_of_nonneg_left b (sub_nonneg.mpr x),
        mul_nonneg i (le_max_right (P-H) 0),
        mul_nonneg i (mul_nonneg hs (show 0 ≤ l+d+u by linarith only [hl,x,y]))]

private theorem mid_arc {s H k a T D v l c w z h d r x y : ℝ}
        (t : Target 0 z h d r) (hz : s ≤ z) (hh : h ≤ H)
        (hd : l ≤ d) (hk : 0 ≤ k) (hx : 0 ≤ x) (xt : x ≤ T)
        (w₀ : 0 ≤ w)
        (b : c ≤ r+w*h+(0.04-v)*d^2)
        (p : 2*k*y+a ≤ 0.08*l ∨ k = 0)
        (g : (1+w)*H+D*(T-s)^2+k*(T-y)^2 ≤ c+k*T^2+a*T)
        (e : 0.08*(T-s)*d ≤ v*d^2+D*(T-s)^2) :
        h + 0.08*(x-z)*d ≤ r + d^2/25 + (k*x^2+a*x+0) := by
    rcases le_total (0.08*d) a with u|u
    · linarith only [t.tested,mul_le_mul_of_nonneg_right u hx,mul_nonneg hk (sq_nonneg x)]
    have i : 2*k*y+a ≤ 0.08*d := by
        rcases p with p|p
        · linarith only [p,hd]
        rw [p]
        linarith only [u]
    linarith only [mul_le_mul_of_nonneg_left hh w₀,hh,b,g,e,
        mul_le_mul_of_nonneg_right hz t.nonneg,
        mul_le_mul_of_nonneg_right i (sub_nonneg.mpr xt),mul_nonneg hk (sq_nonneg (x-y))]

private theorem support_full {s H k a g T U R Y₀ Y z h : ℝ}
        (hz : s ≤ z) (hh : h ≤ H) (hk : 0 ≤ k)
        (hg : 0 ≤ g) (ht : 0 < T) (hr : 0 ≤ R) (hu : U ≤ s+R)
        (hi : Inner s H k a 0 T)
        (p : 2*k*Y₀+a ≤ 0.11 ∨ k = 0)
        (p' : 2*k*Y+a ≤ 0.1584 ∨ k = 0)
        (b : 0.1584 ≤ a ∨
            1.5*H+0.04*(T-s)^2+k*(T-Y₀)^2 ≤ 0.414+k*T^2+a*T ∨
            2*H+0.04*(T-s)^2+k*(T-Y₀)^2 ≤ 0.61+k*T^2+a*T)
        (b' : 1.5*H+0.08*(T-s)^2+k*(T-Y)^2 ≤ 0.65+k*T^2+a*T ∨
            2*H+0.08*(T-s)^2+k*(T-Y)^2 ≤ 0.73345+k*T^2+a*T)
        (l : H + 0.08*(T-s)*R ≤ R^2/25+k*T^2+a*T)
        (u : 2*k*T+a ≤ 0.08*R) (v : 0.08*R ≤ 2*k*T+a+g) :
        Supports z h k a 0 g T U := by
    intro d r t x hx
    have d0 := t.nonneg
    have r0 := t.risk_nn
    have grow {d r : ℝ} (hd : d ≤ R)
            (w : ∀ y : ℝ, 0 ≤ y → y ≤ T →
                h + 0.08*(y-z)*d ≤ r + d^2/25 + (k*y^2+a*y+0)) :
            h + 0.08*(x-z)*d ≤ r + d^2/25 +
                (k*x^2+a*x+0+g*max (x-T) 0) := by
        rcases le_total x T with e|e
        · exact (w x hx e).trans (by
              linarith only [mul_nonneg hg (le_max_right (x-T) 0)])
        rw [max_eq_left (sub_nonneg.mpr e)]
        linarith only [w T ht.le le_rfl,mul_nonneg hk (sq_nonneg (x-T)),
            mul_le_mul_of_nonneg_right
                (show 0.08*d ≤ 2*k*T+a+g by linarith only [v,hd]) (sub_nonneg.mpr e)]
    unfold penalty
    rcases le_total d R with e|e
    · rw [← add_assoc (r + _)]
      refine le_trans (grow e ?_) (le_add_of_nonneg_right (by positivity))
      intro y hy yt
      rcases le_total d 1.375 with m|m
      · exact hi z h hz hh d r t m y hy yt

      rcases le_total d 1.98 with f|f
      · have i : 2*k*Y₀+a ≤ 0.08*1.375 ∨ k = 0 := by
            norm_num
            norm_num at p
            exact p
        have e : 0.08*(T-s)*d ≤ 0.04*d^2 + 0.04*(T-s)^2 := by
            linarith only [sq_nonneg (d-(T-s))]
        rcases b with m|m|m
        · linarith only [t.tested,mul_le_mul_of_nonneg_right
              (show 0.08*d ≤ a by linarith) hy,mul_nonneg hk (sq_nonneg y)]
        · exact mid_arc (c := 0.414) t hz hh ‹1.375 ≤ d› hk hy yt (by norm_num : (0:ℝ) ≤ 0.5)
              (by linarith only [t.binary 0.5 (by norm_num),half_lo ‹1.375 ≤ d› (by linarith)]) i
                  (by linarith only [m]) e
        exact mid_arc (c := 0.61) t hz hh ‹1.375 ≤ d› hk hy yt zero_le_one
            (by linarith only [t.binary 1 zero_le_one,floor_apart d (by linarith) (by linarith)]) i
                  (by linarith only [m]) e
      have i : 2*k*Y+a ≤ 0.08*1.98 ∨ k = 0 := by
          norm_num
          norm_num at p'
          exact p'
      have e : 0.08*(T-s)*d ≤ 0.02*d^2 + 0.08*(T-s)^2 := by
          linarith only [sq_nonneg (d-2*(T-s))]
      rcases b' with n|n
      · exact mid_arc (c := 0.65) t hz hh f hk hy yt (by norm_num : (0:ℝ) ≤ 0.5)
            (by linarith only [t.binary 0.5 (by norm_num),half_far f]) i
            (by linarith only [n]) e
      exact mid_arc (c := 0.73345) t hz hh f hk hy yt zero_le_one
          (by linarith only [t.binary 1 zero_le_one,floor_long d f]) i
          (by linarith only [n]) e
    have edge := grow (r := 0) le_rfl (by
        intro y _ yt
        linarith only [hh,l,mul_le_mul_of_nonneg_right hz hr,
            mul_le_mul_of_nonneg_right u (sub_nonneg.mpr yt),mul_nonneg hk (sq_nonneg (T-y))])
    have w : 0.08*(x-z)*(d-R) ≤ (d^2-R^2)/25 + (max (x-U) 0)^2/25 := by
        have a : x-z-R ≤ max (x-U) 0 := le_max_of_le_left (by linarith only [hu,hz])
        linarith only [mul_le_mul_of_nonneg_right a (sub_nonneg.mpr e),
            sq_nonneg (max (x-U) 0 - (d-R))]
    linarith only [edge,w,r0]

private def curveCheck (s H K P d v W : ℕ) : Bool :=
    P ≤ H+W &&
    7500000000000000000000000000000000000000000*H*K^2+6250000000*K^4*W*d^2+K^4*d^3*s+
        150000000000000000000000000000000000000000000000000000000000*v ≤
        7500000000000000000000000000000000000000000*K^2*P+2000000000000000000000000000000000*K^2*
        d*s+600000000000000000000000000000000000000000000000000000000000000000

private theorem curveCheck_ok {s H K P d v W : ℕ} (h : curveCheck s H K P d v W = true) :
        (tick P) ≤ (tick H)+(tick W) ∧
        (tick v)+(tick H)*(tick K)^2/2+(tick W)*(tick K)^4*(tick d)^2/24+8*(tick s)*(tick K)^4*
            (tick d)^3/12000 ≤ 4/100+(tick P)*(tick K)^2/2+8*(tick s)*(tick K)^2*(tick d)/600 := by
    simp only [curveCheck,Bool.and_eq_true,decide_eq_true_eq] at h
    obtain ⟨h0,h1⟩ := h
    refine ⟨?_,?_⟩
    · have e := Nat.cast_le (α := ℝ) |>.mpr h0
      unfold tick
      push_cast at e
      linarith only [e]
    · have e := Nat.cast_le (α := ℝ) |>.mpr h1
      unfold tick
      push_cast at e
      linarith only [e]

private def nearCheck (k a u v : ℕ) : Bool :=
    25*a ≤ 2*u &&
    2500000000000000*a^2+16000000000000*u^2 ≤ 400000000000000*a*u+k*u^2*v

private theorem nearCheck_ok {k a u v : ℕ} (h : nearCheck k a u v = true) :
        (tick a) ≤ 8*(tick u)/100 ∧
        (8*(tick u)/100-(tick a))^2 ≤ 4*(tick k)*(tick v)*(tick u)^2 := by
    simp only [nearCheck,Bool.and_eq_true,decide_eq_true_eq] at h
    obtain ⟨h0,h1⟩ := h
    refine ⟨?_,?_⟩
    · have e := Nat.cast_le (α := ℝ) |>.mpr h0
      unfold tick
      push_cast at e
      linarith only [e]
    · have e := Nat.cast_le (α := ℝ) |>.mpr h1
      unfold tick
      push_cast at e
      linarith only [e]

private def farCheck (k a T l v : ℕ) : Bool :=
    T*k+50000000*a ≤ 4000000*l &&
    4000000*T ≤ l*v &&
    8000000*T*l ≤ T^2*k+100000000*T*a+l^2*v

private theorem farCheck_ok {k a T l v : ℕ} (h : farCheck k a T l v = true) :
        2*(tick k)*(tick T)+(tick a) ≤ 8*(tick l)/100 ∧
        4*(tick T)/100 ≤ (tick l)*(tick v) ∧
        8*(tick T)*(tick l)/100 ≤ (tick v)*(tick l)^2+(tick k)*(tick T)^2+(tick a)*(tick T) := by
    simp only [farCheck,Bool.and_eq_true,decide_eq_true_eq] at h
    obtain ⟨⟨h0,h1⟩,h2⟩ := h
    refine ⟨?_,?_,?_⟩
    · have e := Nat.cast_le (α := ℝ) |>.mpr h0
      unfold tick
      push_cast at e
      linarith only [e]
    · have e := Nat.cast_le (α := ℝ) |>.mpr h1
      unfold tick
      push_cast at e
      linarith only [e]
    · have e := Nat.cast_le (α := ℝ) |>.mpr h2
      unfold tick
      push_cast at e
      linarith only [e]

private def edgeCheck (k a T l u v : ℕ) : Bool :=
    T*k+50000000*a ≤ 4000000*l &&
    u*v ≤ 4000000*T &&
    8000000*T*u ≤ T^2*k+100000000*T*a+u^2*v

private theorem edgeCheck_ok {k a T l u v : ℕ} (h : edgeCheck k a T l u v = true) :
        2*(tick k)*(tick T)+(tick a) ≤ 8*(tick l)/100 ∧
        (tick u)*(tick v) ≤ 4*(tick T)/100 ∧
        8*(tick T)*(tick u)/100 ≤ (tick v)*(tick u)^2+(tick k)*(tick T)^2+(tick a)*(tick T) := by
    simp only [edgeCheck,Bool.and_eq_true,decide_eq_true_eq] at h
    obtain ⟨⟨h0,h1⟩,h2⟩ := h
    refine ⟨?_,?_,?_⟩
    · have e := Nat.cast_le (α := ℝ) |>.mpr h0
      unfold tick
      push_cast at e
      linarith only [e]
    · have e := Nat.cast_le (α := ℝ) |>.mpr h1
      unfold tick
      push_cast at e
      linarith only [e]
    · have e := Nat.cast_le (α := ℝ) |>.mpr h2
      unfold tick
      push_cast at e
      linarith only [e]

private def middleCheck (k a T l v : ℕ) : Bool :=
    T*k+50000000*a ≤ 4000000*l &&
    16000000000000*T^2 ≤ T^2*k*v+100000000*T*a*v

private theorem middleCheck_ok {k a T l v : ℕ} (h : middleCheck k a T l v = true) :
        2*(tick k)*(tick T)+(tick a) ≤ 8*(tick l)/100 ∧
        16*(tick T)^2/10000 ≤ (tick v)*((tick k)*(tick T)^2+(tick a)*(tick T)) := by
    simp only [middleCheck,Bool.and_eq_true,decide_eq_true_eq] at h
    obtain ⟨h0,h1⟩ := h
    refine ⟨?_,?_⟩
    · have e := Nat.cast_le (α := ℝ) |>.mpr h0
      unfold tick
      push_cast at e
      linarith only [e]
    · have e := Nat.cast_le (α := ℝ) |>.mpr h1
      unfold tick
      push_cast at e
      linarith only [e]

private theorem curveCheck_bound {s H K P d v W : ℕ} (h : curveCheck s H K P d v W = true) :
        tick v ≤ curve (tick K) (tick P) (tick s) (tick H) (tick d) := by
    obtain ⟨a,b⟩ := curveCheck_ok h
    have c : max (tick P-tick H) 0 ≤ tick W := max_le (by linarith only [a]) (tick_nn _)
    unfold curve
    linarith only [b,mul_le_mul_of_nonneg_right c
        (mul_nonneg (by positivity : 0 ≤ (tick K)^4) (sq_nonneg (tick d)))]

private structure Arc where
    right : ℕ
    v : ℕ
    cap : ℕ
    early : Bool

private def bandTest (s H k a T l : ℕ) (arc : Arc) : Bool :=
    let P := if arc.early then 30930000 else 33490000
    let K := if arc.early then 200000000 else 174000000
    8*arc.right ≤ 100*a ||
        (curveCheck s H K P l arc.v arc.cap &&
         curveCheck s H K P arc.right arc.v arc.cap &&
         ((0 < k && 0 < arc.right && nearCheck k a arc.right arc.v) ||
            (farCheck k a T l arc.v || (edgeCheck k a T l arc.right arc.v ||
                middleCheck k a T l arc.v))))

private theorem bandTest_ok {s H k a T l : ℕ} {arc : Arc}
        (test : bandTest s H k a T l arc = true)
        {z h d r x : ℝ} (hz : tick s ≤ z) (hh : h ≤ tick H)
        (t : Target 0 z h d r) (hd : d ≤ 1.375)
        (hx : 0 ≤ x) (ht : x ≤ tick T) (hl : tick l ≤ d) (hu : d ≤ tick arc.right) :
        h + 0.08*(x-z)*d ≤ r + d^2/25 + (tick k*x^2+tick a*x+0) := by
    simp only [bandTest,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq] at test
    rcases test with e|⟨⟨A,B⟩,C⟩
    · have v : 0.08*tick arc.right ≤ tick a := by
          have n := Nat.cast_le (α := ℝ) |>.mpr e
          push_cast at n
          unfold tick
          linarith only [n]
      linarith only [t.tested,mul_le_mul_of_nonneg_right
          (show 0.08*d ≤ tick a by linarith only [v,hu]) hx,
          mul_nonneg (tick_nn k) (sq_nonneg x)]
    let K := if arc.early then 200000000 else 174000000
    let P := if arc.early then 30930000 else 33490000
    have ⟨k₁,k₂,p⟩ : 1 < tick K ∧ tick K ≤ 2 ∧ tick P ≤ crest (tick K) := by
        unfold K P
        split
        · norm_num [tick]
          exact crest_two
        norm_num [tick]
        linarith only [crest_late]
    have v := curve_low (tick_nn s) (tick_nn l) hl hu
        (curveCheck_bound A) (curveCheck_bound B)
    have w := curved t hd (tick_nn s) hz hh k₁ k₂ p
    have b : h+tick arc.v*d^2 ≤ r+d^2/25+0.08*z*d := by
        linarith only [w,mul_le_mul_of_nonneg_right v (sq_nonneg d)]
    have u := tick_nn arc.v
    rcases C with ⟨⟨hk,hr⟩,c⟩|c
    · obtain ⟨_,cv⟩ := nearCheck_ok c
      have ap : 0 < tick arc.right := by unfold tick; positivity
      have p : 0 < tick k := by unfold tick; positivity
      have v : 0.08*d*x ≤ tick arc.v*d^2+tick k*x^2+tick a*x := by
          apply le_of_mul_le_mul_left _ (mul_pos p (pow_pos ap 2))
          have j := mul_le_mul_of_nonneg_right hu
              (mul_nonneg (mul_nonneg (mul_nonneg p.le ap.le) (tick_nn _ : 0 ≤ tick a)) hx)
          linarith only [sq_nonneg (2*tick k*tick arc.right*x-(0.08*tick arc.right-tick a)*d),
              mul_le_mul_of_nonneg_right cv (sq_nonneg d),j]
      linarith only [v,b]
    rcases c with c|c
    · obtain ⟨al,q,f⟩ := farCheck_ok c
      linarith only [b,f,mul_le_mul_of_nonneg_right q (sub_nonneg.mpr hl),
          mul_nonneg u (sq_nonneg (d-tick l)),mul_nonneg (tick_nn k) (sq_nonneg (x-tick T)),
          mul_le_mul_of_nonneg_right (show 2*tick k*tick T+tick a ≤ 0.08*d by
              linarith only [hl,al]) (sub_nonneg.mpr ht)]
    rcases c with c|c
    · obtain ⟨al,q,f⟩ := edgeCheck_ok c
      linarith only [b,f,mul_le_mul_of_nonneg_right q (sub_nonneg.mpr hu),
          mul_nonneg u (sq_nonneg (d-tick arc.right)),
          mul_nonneg (tick_nn k) (sq_nonneg (x-tick T)),
          mul_le_mul_of_nonneg_right (show 2*tick k*tick T+tick a ≤ 0.08*d by
              linarith only [hl,al]) (sub_nonneg.mpr ht)]
    obtain ⟨al,cv⟩ := middleCheck_ok c
    have g : 0.08*tick T*d ≤ tick arc.v*d^2+tick k*tick T^2+tick a*tick T := by
        rcases u.eq_or_lt with y|y
        · have j : tick T = 0 := by rw [← y] at cv; nlinarith
          rw [j]
          linarith only [mul_nonneg u (sq_nonneg d)]
        apply le_of_mul_le_mul_left _ y
        linarith only [cv,sq_nonneg (tick arc.v*d-0.04*tick T)]
    linarith only [b,g,mul_nonneg (tick_nn k) (sq_nonneg (x-tick T)),
        mul_le_mul_of_nonneg_right (show 2*tick k*tick T+tick a ≤ 0.08*d by
            linarith only [hl,al]) (sub_nonneg.mpr ht)]

private def arcTest (s H k a T : ℕ) : ℕ → List Arc → Bool
    | l, [] => 137500000 ≤ l
    | l, b::bs => bandTest s H k a T l b && arcTest s H k a T b.right bs

private theorem arcTest_ok {s H k a T : ℕ} {bs : List Arc}
        (v : arcTest s H k a T 0 bs = true) :
        Inner (tick s) (tick H) (tick k) (tick a) 0 (tick T) := by
    intro z h hz hh d r t hd x hx ht
    have aux {l : ℕ} (hl : tick l < d) (g : arcTest s H k a T l bs = true) :
            h+0.08*(x-z)*d ≤ r+d^2/25+(tick k*x^2+tick a*x+0) := by
        clear v
        induction bs generalizing l with
        | nil =>
            have m := tick_le (show 137500000 ≤ l by simpa only [arcTest,decide_eq_true_eq] using g)
            norm_num [tick] at m
            unfold tick at hl
            linarith only [m,hd,hl]
        | cons b bs ih =>
            simp only [arcTest,Bool.and_eq_true] at g
            rcases le_or_gt d (tick b.right) with u|u
            · exact bandTest_ok g.1 hz hh t hd hx ht hl.le u
            exact ih u g.2
    rcases t.nonneg.eq_or_lt with e|e
    · linarith only [t.tested,congrArg (fun j => (x-z)*j) e,congrArg (fun j => z*j) e,
          mul_nonneg (tick_nn k) (sq_nonneg x),mul_nonneg (tick_nn a) hx]
    exact aux (by simpa [tick] using e : tick 0 < d) v

private def capCore (s H k a g T U R : ℕ) : Bool :=
    U ≤ R+s &&
    10000000000000000*H+8000000*R*T ≤ 4000000*R^2+8000000*R*s+T^2*k+100000000*T*a &&
    T*k+50000000*a ≤ 4000000*R &&
    4000000*R ≤ T*k+50000000*a+50000000*g

private theorem capCore_ok {s H k a g T U R : ℕ} (h : capCore s H k a g T U R = true) :
        (tick U) ≤ (tick s)+(tick R) ∧
        (tick H)+8*((tick T)-(tick s))*(tick R)/100 ≤ (tick R)^2/25+(tick k)*(tick T)^2+(tick a)*
            (tick T) ∧
        2*(tick k)*(tick T)+(tick a) ≤ 8*(tick R)/100 ∧
        8*(tick R)/100 ≤ 2*(tick k)*(tick T)+(tick a)+(tick g) := by
    simp only [capCore,Bool.and_eq_true,decide_eq_true_eq] at h
    obtain ⟨⟨⟨h0,h1⟩,h2⟩,h3⟩ := h
    refine ⟨?_,?_,?_,?_⟩
    · have e := Nat.cast_le (α := ℝ) |>.mpr h0
      unfold tick
      push_cast at e
      linarith only [e]
    · have e := Nat.cast_le (α := ℝ) |>.mpr h1
      unfold tick
      push_cast at e
      linarith only [e]
    · have e := Nat.cast_le (α := ℝ) |>.mpr h2
      unfold tick
      push_cast at e
      linarith only [e]
    · have e := Nat.cast_le (α := ℝ) |>.mpr h3
      unfold tick
      push_cast at e
      linarith only [e]

private def slopeAt (k a y b : ℕ) : Bool :=
    50000000*a+k*y ≤ 50000000*b

private theorem slopeAt_ok {k a y b : ℕ} (h : slopeAt k a y b = true) :
        2*(tick k)*(tick y)+(tick a) ≤ (tick b) := by
    simp only [slopeAt,decide_eq_true_eq] at h
    have h0 := h
    have e := Nat.cast_le (α := ℝ) |>.mpr h0
    unfold tick
    push_cast at e
    linarith only [e]

private def arcPrice (s H k a T y w c v : ℕ) : Bool :=
    100000000*H*w+10000000000000000*H+T^2*v+k*y^2+s^2*v ≤ 100000000*T*a+2*T*k*y+2*T*s*v+
        10000000000000000*c

private theorem arcPrice_ok {s H k a T y w c v : ℕ} (h : arcPrice s H k a T y w c v = true) :
        (1+(tick w))*(tick H)+(tick v)*((tick T)-(tick s))^2+(tick k)*((tick T)-(tick y))^2 ≤
            (tick c)+(tick k)*(tick T)^2+(tick a)*(tick T) := by
    simp only [arcPrice,decide_eq_true_eq] at h
    have h0 := h
    have e := Nat.cast_le (α := ℝ) |>.mpr h0
    unfold tick
    push_cast at e
    linarith only [e]

/- A guard bounds the old tail on an offset and risk rectangle.
The arcs certify the oscillatory lower bound near the old action.
Two binary lower bounds take over at displacements 1.375 and 1.98. -/
private structure Guard where
    s : ℕ
    H : ℕ
    R : ℕ
    y : ℕ
    Y : ℕ
    p : ProfileData
    segments : List Arc

private def guardOK (u : Guard) : Bool :=
    let p := u.p
    let T := 25000*p.T
    p.j = 0 && 0 < T && capCore u.s u.H p.k p.a p.g T (25000*p.U) u.R &&
        (slopeAt p.k p.a u.y 11000000 || p.k = 0) &&
        (slopeAt p.k p.a u.Y 15840000 || p.k = 0) &&
        (15840000 ≤ p.a || (arcPrice u.s u.H p.k p.a T u.y 50000000 41400000 4000000 ||
            arcPrice u.s u.H p.k p.a T u.y 100000000 61000000 4000000)) &&
        (arcPrice u.s u.H p.k p.a T u.Y 50000000 65000000 8000000 ||
            arcPrice u.s u.H p.k p.a T u.Y 100000000 73345000 8000000) &&
        arcTest u.s u.H p.k p.a T 0 u.segments

private theorem guard_ok {u : Guard} (v : guardOK u = true)
        (hs : tick u.s ≤ q.u-q.b) (hh : q.h ≤ tick u.H) :
        regular q u.p := by
    simp only [guardOK,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at v
    obtain ⟨⟨⟨⟨⟨⟨⟨j,t⟩,c⟩,a⟩,b⟩,p⟩,d⟩,i⟩ := v
    obtain ⟨ct,r,l,h⟩ := capCore_ok c
    have cutTick (x : ℕ) : cut x = tick (25000*x) := by unfold cut tick; push_cast; ring
    simp only [regular,Model,Slice.price,sub_self,mul_zero,add_zero,j,cutTick,
        show tick 0 = 0 by norm_num [tick]]
    refine support_full (Y₀ := tick u.y) (Y := tick u.Y) hs hh (tick_nn _)
        (tick_nn _) (by unfold tick; positivity) (tick_nn _) ct
        (arcTest_ok i) ?_ ?_ ?_ ?_ ?_ ?_ ?_
    · rcases a with a|a
      · left
        have e := slopeAt_ok a
        rw [show tick 11000000 = 0.11 by norm_num [tick]] at e
        exact e
      right
      rw [a]
      norm_num [tick]
    · rcases b with b|b
      · left
        have e := slopeAt_ok b
        rw [show tick 15840000 = 0.1584 by norm_num [tick]] at e
        exact e
      right
      rw [b]
      norm_num [tick]
    · rcases p with p|p|p
      · left
        exact (show (0.1584:ℝ) = tick 15840000 by norm_num [tick]).le.trans (tick_le p)
      · right
        left
        have e := arcPrice_ok p
        norm_num [tick] at e ⊢
        linarith only [e]
      right
      right
      have e := arcPrice_ok p
      norm_num [tick] at e ⊢
      linarith only [e]
    · rcases d with d|d
      · left
        have e := arcPrice_ok d
        norm_num [tick] at e ⊢
        linarith only [e]
      right
      have e := arcPrice_ok d
      norm_num [tick] at e ⊢
      linarith only [e]
    · linarith only [r]
    · linarith only [l]
    linarith only [h]

private def coneCore (s H r v : ℕ) : Bool :=
    2500000000*H ≤ r^2+2*r*s &&
    v ≤ r+s

private theorem coneCore_ok {s H r v : ℕ} (h : coneCore s H r v = true) :
        (tick H) ≤ 8*(tick s)*(tick r)/100+(tick r)^2/25 ∧
        (tick v) ≤ (tick s)+(tick r) := by
    simp only [coneCore,Bool.and_eq_true,decide_eq_true_eq] at h
    obtain ⟨h0,h1⟩ := h
    refine ⟨?_,?_⟩
    · have e := Nat.cast_le (α := ℝ) |>.mpr h0
      unfold tick
      push_cast at e
      linarith only [e]
    · have e := Nat.cast_le (α := ℝ) |>.mpr h1
      unfold tick
      push_cast at e
      linarith only [e]

private def simpleTest (u : Guard) : Bool :=
    u.p.k = 0 && u.p.j = 0 && u.p.g = 0 && 100*u.p.a = 8*u.R &&
        coneCore u.s u.H u.R (25000*u.p.U)

private theorem cone_model {u : Guard} {Z H : ℝ} (e : simpleTest u = true)
        (lo : tick u.s ≤ Z) (hi : H ≤ tick u.H) (pr : q.price = Z^2/25+H) :
        Model q Z H u.p := by
    simp only [simpleTest,Bool.and_eq_true,decide_eq_true_eq] at e
    obtain ⟨⟨⟨⟨k,j⟩,g⟩,a⟩,b⟩ := e
    obtain ⟨f,m⟩ := coneCore_ok b
    have au : tick u.p.a = 0.08*tick u.R := by
        have y := congrArg (Nat.cast (R := ℝ)) a
        push_cast at y
        unfold tick
        linarith only [y]
    have h : cut u.p.U ≤ tick u.s + tick u.R := by
        rw [show ∀ i, cut i = tick (25000*i) from fun i => by unfold cut tick; push_cast; ring]
        exact m
    intro d r t x hx
    simp only [penalty,k,j,g,Slice.price,add_zero,
        show tick 0 = 0 by norm_num [tick],zero_mul,zero_add,au]

    unfold Slice.price at pr
    rcases le_total (q.u-q.b+d) (Z+tick u.R) with c|c
    · linarith only [mul_le_mul_of_nonneg_right c hx,t.tested,pr,
          sq_nonneg (max (x-cut u.p.U) 0)]
    have w : x-Z-tick u.R ≤ max (x-cut u.p.U) 0 :=
        le_max_of_le_left (by linarith only [h,lo])
    linarith only [f,hi,mul_le_mul_of_nonneg_right lo (tick_nn u.R),
        mul_le_mul_of_nonneg_right w (sub_nonneg.mpr c),t.risk_nn,
        sq_nonneg (max (x-cut u.p.U) 0-((q.u-q.b+d)-(Z+tick u.R)))]

/- Compare the likelihood at both ends of the support. Writing R for
the square root of the likelihood ratio, the mean shift is bounded by
width times (R-1)/(R+1). Three exponential tangents give the last bound. -/

private theorem posterior_bound {x : ℝ} (hx : 0 ≤ x) :
        let R := exp (0.4375*(x+0.235))
        0.875*(R-1) ≤ 0.235*exp (0.28*x)*(R+1) := by
    intro R
    have t {c t : ℝ} (hc : 0 ≤ c) (ht : c ≤ exp t) (v : ℝ) :
            c*(v-t+1) ≤ exp v := by
        refine (mul_le_mul_of_nonneg_left (add_one_le_exp _) hc).trans ?_
        exact (mul_le_mul_of_nonneg_right ht (exp_pos _).le).trans_eq
            (by rw [← exp_add,add_sub_cancel])
    let v := 0.4375*(x+0.235)
    have a := t (c := 2.05648) (t := 0.721) (by norm_num) (by exp_bound) (0.28*x)
    have b := t (c := 0.60147) (t := -0.508375) (by norm_num) (by exp_bound) (0.28*x-v)
    have c := t (c := 0.29247) (t := -1.229375) (by norm_num) (by exp_bound) (-v)
    have p : 0.875 ≤ 0.235*exp (0.28*x)+0.235*exp (0.28*x-v)+0.875*exp (-v) := by
        unfold v at *
        linarith only [a,b,c,hx]
    rw [exp_sub,exp_neg] at p
    change 0.875*(exp v-1) ≤ 0.235*exp (0.28*x)*(exp v+1)
    have y := exp_pos v
    field_simp at p
    linarith only [p]

private def Controlled (q : Slice) := ∀ x : ℝ, 0 ≤ x → ∀ a : Point,
    Point.Local (localMass q) q.l q.r q.mean q.variance (x+q.mean) a →
    a.m ≤ q.mean + 0.235*exp (0.28*x)

private theorem control (f : Base q) (hr : q.r-q.c ≤ 0.875)
        (hm : q.mean-q.c ≤ 0.47) : Controlled q := by
    intro x hx a ha
    let L := q.mean-q.l
    let w := 0.875-L
    let d := 0.235*exp (0.28*x)
    let R := exp (0.4375*(x+0.235))
    have hL : 0 ≤ L := sub_nonneg.mpr f.eligible.average.1
    have u : L ≤ 0.47 := by unfold L; rw [← f.start]; exact hm
    have wp : 0 < w := by unfold w; linarith
    have dp : 0 < d := by unfold d; positivity
    have rw' : q.r-q.mean ≤ w := by unfold w L; linarith only [hr,f.start]
    change a.m ≤ q.mean+d
    rcases le_total w d with h|h
    · linarith only [ha.end_le,rw',h]
    have key : (w-d)*L*R^2 ≤ (L+d)*w := by
        have b : 0.875*(R-1) ≤ d*(R+1) := posterior_bound hx
        have p : 0 ≤ R+1 := by unfold R; positivity
        have c : w*L*(R+1)^2 ≤ 0.875*(L*R^2+w) := by
            linarith only [sq_nonneg (w-L*R),congrArg (fun t => t*(L*R^2+w))
                (show w+L = 0.875 by unfold w; ring)]
        linarith only [mul_le_mul_of_nonneg_right c dp.le,
            mul_le_mul_of_nonneg_right b (mul_nonneg (mul_nonneg wp.le hL) p)]
    let H := phi x * exp (x*w)
    let B := phi x * exp (-x*L-L^2/2)
    have hp : 0 < H := mul_pos (phi_pos _) (exp_pos _)
    have bp : 0 < B := mul_pos (phi_pos _) (exp_pos _)
    have hb : H ≤ B*R^2 := by
        unfold H B R
        rw [mul_assoc,sq (exp _),← exp_add,← exp_add]
        apply mul_le_mul_of_nonneg_left _ (phi_pos x).le
        apply exp_le_exp.mpr
        unfold w
        linarith only [pow_le_pow_left₀ hL u 2]
    have j : (w-d)*L*H ≤ (L+d)*w*B :=
        (mul_le_mul_of_nonneg_left hb (mul_nonneg (sub_nonneg.mpr h) hL)).trans
            (by linarith only [mul_le_mul_of_nonneg_right key bp.le])
    let S := (w-d)*H
    have sn : 0 ≤ S := mul_nonneg (sub_nonneg.mpr h) hp.le
    have bound (z : ℝ) (hz : z ∈ Icc q.l q.r) :
            w*(z-q.mean-d)*phi (x+q.mean-z) ≤ S*(z-q.mean) := by
        let t := z-q.mean
        have tl : -L ≤ t := by unfold t L; linarith only [hz.1]
        have tw : t ≤ w := by unfold t; linarith only [hz.2,rw']
        have e : phi (x+q.mean-z) = phi x * exp (x*t-t^2/2) := by
            rw [translate (x+q.mean) z q.mean,add_sub_cancel_right]
        change w*(t-d)*phi (x+q.mean-z) ≤ S*t
        rcases le_total t 0 with r|r
        · have g : B ≤ phi (x+q.mean-z) := by
              rw [e]
              apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
              apply exp_le_exp.mpr
              linarith only [mul_le_mul_of_nonneg_left tl hx,pow_le_pow_left₀
                  (show 0 ≤ -t by linarith) (show -t ≤ L by linarith) 2]
          refine (mul_le_mul_of_nonpos_left g
              (mul_nonpos_of_nonneg_of_nonpos wp.le (by linarith))).trans ?_
          rcases le_total S (w*B) with s|s
          · linarith only [mul_le_mul_of_nonpos_right s r,mul_pos (mul_pos wp dp) bp]
          have k : S*L ≤ (L+d)*w*B := by unfold S; linarith only [j]
          linarith only [mul_le_mul_of_nonneg_left tl (sub_nonneg.mpr s),k]
        rcases le_total t d with g|g
        · exact le_trans (mul_nonpos_of_nonpos_of_nonneg
              (mul_nonpos_of_nonneg_of_nonpos wp.le (sub_nonpos.mpr g)) (phi_pos _).le)
              (mul_nonneg sn r)
        have a : phi (x+q.mean-z) ≤ H := by
            rw [e]
            apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
            apply exp_le_exp.mpr
            linarith only [mul_le_mul_of_nonneg_left tw hx,sq_nonneg t]
        refine (mul_le_mul_of_nonneg_left a (mul_nonneg wp.le (sub_nonneg.mpr g))).trans ?_
        unfold S
        linarith only [mul_le_mul_of_nonneg_right tw (mul_pos dp hp).le]
    have b := ha.moments (-w*(q.mean+d)) w (-S*q.mean) S 0 (by
        intro z hz
        linarith only [bound z hz])
    apply le_of_mul_le_mul_left _ (mul_pos wp ha.pos)
    linarith only [b]

private def earned (q : Slice) (V β y : ℝ) :=
    if q.mean ≤ y then
        inward (localMass q * (phi (y-q.mean)*exp (-(V/2))))
            (β*phi (y-q.u)) (max 0 (q.u-q.mean-0.235*exp (0.28*(y-q.mean))))
    else 0

private theorem earned_le {β : ℝ} (h : q.Checks none) (c : Controlled q)
        (hv : q.variance ≤ V) (hb : 0 ≤ β) (y : ℝ) :
        ENNReal.ofReal (earned q V β y) ≤ credit q.u β (q.history none).range y := by
    unfold earned localMass
    split
    case isFalse => simp
    rename_i hy
    refine le_iInf fun ⟨a,ha⟩ => ENNReal.ofReal_le_ofReal ?_
    obtain ⟨_,b,z,hb',hz,rfl⟩ := ha
    change Point.Local (source.real (Ioo q.a q.b)) q.l q.r q.mean q.variance y z at hz
    have hm := Anchor.source_Ioo h.ordered
    have hu := c (y-q.mean) (sub_nonneg.mpr hy) z (by
        rw [sub_add_cancel]
        exact hz)
    have bp := hb'.1.pos
    have bz : b.m ≤ z.m := (hb'.1.end_le.trans h.gap.le).trans hz.left
    have az : (b.add z).m ≤ z.m := by
        rw [Point.add, div_le_iff₀ (add_pos bp hz.pos)]
        linarith only [mul_le_mul_of_nonneg_left bz bp.le]
    have hh := phi_pos (y-q.mean)
    apply inward_mono (by positivity) (mul_nonneg hb (phi_pos _).le) _ le_rfl
        (le_max_left _ _)
    · exact max_le (sub_nonneg.mpr (az.trans (hz.end_le.trans h.jump.le)))
          (by linarith only [hu,az])
    · apply le_trans _ (le_add_of_nonneg_left bp.le)
      refine le_trans (mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) hh.le) hm.le) hz.lower
      linarith

open SecondProjection (bell bell_int bell_half energy_int tilt_int dual_point)

private theorem rough_dual {a k : ℝ} (hm : 0 < localMass q)
        (ha : 1 ≤ a) (hk : 0 < k) (s : ℝ) {t : ℝ} (ht : 0 ≤ t) :
        let m := localMass q * exp (-(V/2))
        ENNReal.ofReal (m * dual a s (q.u-q.mean) k (q.u-q.mean) 0.235 0.28 t) ≤
            ∫⁻ y, ENNReal.ofReal (earned q V (m*k) y) := by
    let c := q.u-q.mean
    let e : ℝ := 0.235
    let W : ℝ := 0.28
    have he : 0 ≤ e := by norm_num [e]
    intro m
    have mp : 0 < m := mul_pos hm (exp_pos _)
    let d := q.u-q.mean
    let f := (Ioi (0:ℝ)).indicator (bell a s)
    let F (x : ℝ) := m * (2*t*(c*f x - e*(exp (x*W)*bell a s x)) - t^2 *
        (bell a s x ^ 2 / phi (x-0) + (bell a s x ^ 2 / phi (x-d))/k))
    have ap : 0 < a := by linarith
    have i := (bell_int ap s).1.indicator (measurableSet_Ioi (a := (0:ℝ)))
    have j := energy_int ha s 0
    have l := energy_int ha s d
    have combined : Integrable (fun x => bell a s x ^ 2 / phi (x-0) +
            (bell a s x ^ 2 / phi (x-d))/k) := j.1.add (l.1.div_const k)
    have v := tilt_int ap s W
    have K : Integrable (fun x => c*f x - e*(exp (x*W)*bell a s x)) :=
        (i.const_mul c).sub (v.1.const_mul e)
    have p : Integrable F := ((K.const_mul (2*t)).sub
        (combined.const_mul (t^2))).const_mul m
    have eq : ∫ x, F x = m * dual a s d k c e W t := by
        unfold F f
        rw [integral_const_mul, integral_sub (K.const_mul _) (combined.const_mul _),
            integral_const_mul,
            integral_sub (i.const_mul _) (v.1.const_mul _), integral_const_mul,
            integral_const_mul, v.2,
            integral_indicator measurableSet_Ioi, bell_half ap, integral_const_mul,
            integral_add j.1 (l.1.div_const k), integral_div, j.2, l.2, dual]
        ring
    rw [← lintegral_add_right_eq_self _ q.mean, ← eq]
    have r := p.sup (integrable_zero _ _ _)
    refine le_trans (ENNReal.ofReal_le_ofReal (integral_mono p r le_sup_left)) ?_
    rw [ofReal_integral_eq_lintegral_ofReal r (.of_forall fun _ => le_max_right _ _)]
    apply lintegral_mono
    intro x
    change ENNReal.ofReal (max (F x) 0) ≤ _
    rw [ENNReal.ofReal_max, ENNReal.ofReal_zero,
        max_eq_left (show (0:ℝ≥0∞) ≤ ENNReal.ofReal (F x) from bot_le)]
    have h := phi_pos x
    have u := phi_pos (x-d)
    by_cases hx : 0 < x
    · have v : c-e*exp (x*W) ≤ max 0 (q.u-q.mean-0.235*exp (0.28*x)) :=
          le_max_of_le_right (by unfold c e W; rw [mul_comm x])
      have g := dual_point (mul_pos mp h) (mul_pos (mul_pos mp hk) u)
          (mul_nonneg (mul_nonneg mp.le ht) (phi_pos (a*(x-s))).le) v
      apply ENNReal.ofReal_le_ofReal
      rw [earned, if_pos (by linarith : q.mean ≤ x+q.mean), add_sub_cancel_right,
          show x+q.mean-q.u = x-d by unfold d; ring,
          show localMass q * (phi x * exp (-(V/2))) = m*phi x by
              unfold m; ring]
      refine le_trans (le_of_eq ?_) g
      unfold F f
      rw [indicator_of_mem (mem_Ioi.mpr hx), sub_zero]
      unfold bell
      field_simp
    · have e : F x ≤ 0 := by
          unfold F f
          rw [indicator_of_notMem (mt mem_Ioi.mp hx), mul_zero, sub_zero]
          have pos := phi_pos (a*(x-s))
          unfold bell
          exact mul_nonpos_of_nonneg_of_nonpos mp.le (sub_nonpos.mpr
              ((mul_nonpos_of_nonneg_of_nonpos (by positivity)
                  (sub_nonpos.mpr (by positivity))).trans (by positivity)))
      rw [ENNReal.ofReal_of_nonpos e]
      exact bot_le

/- Source intervals. Monotonicity of the Gaussian hazard lets us use
the same endpoint for both tails of a ratio. -/

private structure Row where
    right : ℕ
    low : ℕ
    high : ℕ
    u : ℕ
    v : ℕ
    m : ℕ
    M : ℕ
    n : ℕ
    S : ℕ
    F : ℕ
    cost : ℕ

private def validRow (p : ProfileData) (i : ℕ) (r : Row) : Bool :=
    let j := r.right
    let h := i+p.T
    let k := i+p.U
    let B := tailLo i
    let C := tailHi j
    let E := tailLo j
    let A := tailHi i
    20000 ≤ i && i ≤ j &&
    (100000000+r.u)*A ≤ 100000000*tailLo r.high &&
    100000000*tailHi r.low ≤ (100000000+r.v)*E &&
    (25000*j+r.m)*C ≤ 500000000*φLo j &&
    500000000*φHi i ≤ (25000*i+r.M)*B &&
    (25000*(j+28000)+r.n)*tailHi (j+28000) ≤ 500000000*φLo (j+28000) &&
    r.S*C ≤ 100000000*tailLo (j+28000) &&
    100000000*tailHi (i+28000) ≤ r.F*B &&
    25*p.k*(i^2+400000000)*A + 4*p.a*r.M*A + 400000000*p.j*A +
        100000000*(k^2+400000000)*tailHi k + 2000000000*p.g*φHi h ≤
    400000000*r.cost*B + 500000*p.k*i*φLo i + 2000000000000*k*φLo k +
        100000*p.g*h*tailLo h

private def Envelope (q : Slice) (z h : ℝ) (r : Row) :=
    Old q (tick r.cost+adjustment q z h) ∧ ratio q ∈ Icc (tick r.u) (tick r.v) ∧
        avg q.b ∈ Icc (tick r.m) (tick r.M) ∧ tick r.n ≤ avg (q.b+7) ∧
        survival (q.b+7) / survival q.b ∈ Icc (tick r.S) (tick r.F)

private theorem fixed_tail {i : ℕ} (hi : 0 < i) :
        unit (tailLo i) ≤ survival (cut i) ∧ survival (cut i) ≤ unit (tailHi i) := by
    rw [survival_eq,cut_eq]
    exact tail hi

private theorem remnant_le {x y d : ℝ} (hx : 5 ≤ x) (hy : x ≤ y)
        (hd : 0 ≤ d) : remnant y d ≤ remnant x d := by
    apply (div_le_iff₀ (surv_pos y)).mpr
    rw [mul_comm]
    apply tail_move hx hy hd le_rfl
    unfold remnant
    rw [mul_div_cancel₀ _ (surv_pos _).ne']

private theorem hinge_le {x y d : ℝ} (hx : 5 ≤ x) (hy : x ≤ y)
        (hd : 0 ≤ d) : hinge y d ≤ hinge x d := by
    have hx' : 0 < x := by linarith
    have h := first_moment (show 0 ≤ x+d by linarith)
    rw [sourcePDF,pdf_eq] at h
    have e : avg (y+d) ≤ avg (x+d) :=
        moment_upper (x := x+d) (by positivity) (by linarith) (by unfold avg; linarith only [h])
    have nn : 0 ≤ avg (x+d) := by
        have i := ramp_int hx'.le hd
        have j := integral_nonneg (μ := source.restrict (Ioi x))
            (f := fun z => max (z-x-d) 0) (fun z => le_max_right _ _)
        rw [i.2.1] at j
        unfold hinge at j
        exact nonneg_of_mul_nonneg_right (nonneg_of_mul_nonneg_right j (surv_pos _))
            (div_pos (surv_pos _) (surv_pos _))
    exact mul_le_mul_of_nonneg_left e (div_nonneg (surv_pos _).le (surv_pos _).le) |>.trans
        (mul_le_mul_of_nonneg_right ((div_le_div_iff₀ (surv_pos _) (surv_pos _)).mpr
            (ratio_shift hx' hy hd)) nn)

private theorem row_ok {Z H : ℝ} {p : ProfileData} {i : ℕ} {r : Row}
        (f : Base q) (hp : Model q Z H p)
        (bl : cut i ≤ q.b) (br : q.b ≤ cut r.right)
        (al : cut r.low ≤ q.a ∨ q.b-q.a ≤ cut r.right-cut r.low)
        (ar : q.a ≤ cut r.high ∨ cut i-cut r.high ≤ q.b-q.a)
        (ha : 20000 ≤ r.low) (hc : 20000 ≤ r.high) (hu : r.high ≤ i)
        (ok : validRow p i r = true) : Envelope q Z H r := by
    simp only [validRow,Bool.and_eq_true,decide_eq_true_eq] at ok

    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨li,ij⟩,rl⟩,ru⟩,ml⟩,mu⟩,nm⟩,sl⟩,su⟩,fee⟩ := ok
    have five : 5 ≤ cut i := (show 5 ≤ cut 20000 by norm_num [cut]).trans (cut_le li)
    have xi : 0 < cut i := by linarith
    have bi := fixed_tail (i := i) (by omega)
    have bj := fixed_tail (i := r.right) (by omega)
    have yi := fixed_tail (i := i+28000) (by omega)
    have yj := fixed_tail (i := r.right+28000) (by omega)
    have cut7 (k : ℕ) : cut (k+28000) = cut k+7 := by unfold cut; push_cast; ring
    rw [cut7] at yi yj
    have hi : 5*phi (cut i/5) ≤ (cut i + tick r.M)*survival (cut i) := by
        rw [cut_eq]
        refine le_trans (mul_le_mul_of_nonneg_left (phi_hi i) (by norm_num))
            (le_trans ?_ (mul_le_mul_of_nonneg_left bi.1 (add_nonneg xi.le (tick_nn _))))
        unfold unit tick cut
        have h := Nat.cast_le (α := ℝ) |>.mpr mu
        push_cast at h
        linarith only [h]
    have hm := moment_upper xi bl hi
    have jlo := (xi.trans_le bl).trans_le br
    have b0 := xi.trans_le bl
    have b1 := surv_pos q.b
    have bn : 0 < survival (cut i) := surv_pos _
    have rlow : tick r.u ≤ ratio q := by
        rw [ratio,localMass,source_Ioo f.eligible.ordered,← survival_eq,← survival_eq,
            le_div_iff₀ b1]
        have h : (1+tick r.u)*unit (tailHi i) ≤ unit (tailLo r.high) := by
            have j := Nat.cast_le (α := ℝ) |>.mpr rl
            push_cast at j
            unfold tick unit
            linarith only [j]
        have w := (mul_le_mul_of_nonneg_left bi.2
            (add_nonneg zero_le_one (tick_nn r.u))).trans
            (h.trans (fixed_tail (by omega)).1)
        rw [add_comm] at w
        rcases le_total q.a (cut r.high) with e|e
        · linarith only [w,surv_anti e,mul_le_mul_of_nonneg_left (surv_anti bl)
              (add_nonneg (tick_nn r.u) zero_le_one)]
        have u : cut i-cut r.high ≤ q.b-q.a := by rcases ar with g|g <;> linarith
        have a := SecondProjection.short_ratio
            (show 0 < cut r.high by linarith only [SecondProjection.Spacing.at_least hc])
            e (sub_nonneg.mpr (cut_le hu)) (by linarith : q.a+(cut i-cut r.high) ≤ q.b)
            (R := tick r.u) (by rwa [add_sub_cancel])
        linarith only [a]
    have rhigh : ratio q ≤ tick r.v := by
        rw [ratio,localMass,source_Ioo f.eligible.ordered,← survival_eq,← survival_eq,
            div_le_iff₀ b1]
        have h : unit (tailHi r.low) ≤ (1+tick r.v)*unit (tailLo r.right) := by
            have j := Nat.cast_le (α := ℝ) |>.mpr ru
            push_cast at j
            unfold tick unit
            linarith only [j]
        have w := (fixed_tail (i := r.low) (by omega)).2.trans (h.trans
            (mul_le_mul_of_nonneg_left bj.1 (add_nonneg zero_le_one (tick_nn r.v))))
        rcases le_total (cut r.low) q.a with e|e
        · linarith only [w,surv_anti e,mul_le_mul_of_nonneg_left (surv_anti br)
              (add_nonneg zero_le_one (tick_nn r.v))]
        have p : q.b-q.a ≤ cut r.right-cut r.low := by rcases al with g|g <;> linarith
        have a := SecondProjection.short_ratio (show 0 < q.a by linarith only [f.left]) e
            (sub_nonneg.mpr f.eligible.ordered.le)
            (by linarith : cut r.low+(q.b-q.a) ≤ cut r.right)
            (R := ratio q) (by
                rw [add_sub_cancel,ratio,localMass,source_Ioo f.eligible.ordered,
                    ← survival_eq,← survival_eq,add_mul,div_mul_cancel₀ _ b1.ne']
                linarith)
        have j : ratio q ≤ tick r.v := by
            apply le_of_mul_le_mul_right _ (surv_pos (cut r.right))
            linarith only [a,w]
        rwa [ratio,localMass,source_Ioo f.eligible.ordered,← survival_eq,← survival_eq,
            div_le_iff₀ b1] at j
    refine ⟨?_,⟨rlow,rhigh⟩,⟨?_,hm⟩,?_,?_,?_⟩
    · have ht : 0 ≤ cut p.T := by unfold cut; positivity
      have hu : 0 ≤ cut p.U := by unfold cut; positivity
      have h := profile_old b0.le ht hu hp
      apply le_trans (ENNReal.ofReal_le_ofReal ?_) h
      apply add_le_add le_rfl
      apply mul_le_mul_of_nonneg_left _ b1.le
      apply sub_le_sub_left
      unfold adjustment
      rw [show ∀ a j g b c d e t : ℝ, a+(b+c)*t+(j+d)+g+e =
          (a+b*t+j+g+e)+(d+c*t) from fun _ _ _ _ _ _ _ _ => by ring]
      refine add_le_add ?_ le_rfl
      refine le_trans (add_le_add (add_le_add (add_le_add (add_le_add
          (mul_le_mul_of_nonneg_left (remnant_le five bl le_rfl)
              (mul_nonneg (by norm_num : (0:ℝ) ≤ 25) (tick_nn p.k)))
          (mul_le_mul_of_nonneg_left hm (tick_nn p.a))) le_rfl)
          (mul_le_mul_of_nonneg_left (hinge_le five bl ht) (tick_nn p.g)))
          (remnant_le five bl hu)) ?_
      have ht' : cut i+cut p.T = cut (i+p.T) := by unfold cut; push_cast; ring
      have hu' : cut i+cut p.U = cut (i+p.U) := by unfold cut; push_cast; ring
      have bt := fixed_tail (i := i+p.T) (by omega)
      have bu := fixed_tail (i := i+p.U) (by omega)
      have h₀ := first_moment (show 0 ≤ cut i+cut p.T by positivity)
      rw [ht',sourcePDF,pdf_eq,cut_eq] at h₀
      have aux : survival (cut (i+p.T))*avg (cut (i+p.T)) =
              5*phi (pos (i+p.T))-cut (i+p.T)*survival (cut (i+p.T)) := by
          unfold avg
          linarith only [h₀]
      have lim :
            tick p.k*((cut i)^2+25)*survival (cut i) +
            (tick p.a*tick r.M + tick p.j)*survival (cut i) +
            tick p.g*5*phi (pos (i+p.T)) + (1+(cut (i+p.U))^2/25)*survival (cut (i+p.U)) ≤
            tick r.cost*survival (cut i) + tick p.k*5*cut i*phi (pos i) +
            tick p.g*cut (i+p.T)*survival (cut (i+p.T)) +
            cut (i+p.U)/5*phi (pos (i+p.U)) := by
          have nn : ∀ a, 0 ≤ cut a := fun a => by unfold cut; positivity
          have h₁ := tick_nn p.k
          have h₂ := tick_nn p.a
          have h₃ := tick_nn r.M
          have h₄ := tick_nn p.j
          have h₅ := tick_nn p.g
          have h₆ := tick_nn r.cost
          have h₇ := nn (i+p.T)
          have h₈ := nn (i+p.U)
          refine le_trans (add_le_add (add_le_add (add_le_add
              (mul_le_mul_of_nonneg_left bi.2 (by positivity))
              (mul_le_mul_of_nonneg_left bi.2 (by positivity)))
              (mul_le_mul_of_nonneg_left (phi_hi _) (by positivity)))
              (mul_le_mul_of_nonneg_left bu.2 (by positivity))) ?_
          refine le_trans ?_ (add_le_add (add_le_add (add_le_add
              (mul_le_mul_of_nonneg_left bi.1 h₆)
              (mul_le_mul_of_nonneg_left (phi_lo _) (by positivity)))
              (mul_le_mul_of_nonneg_left bt.1 (by positivity)))
              (mul_le_mul_of_nonneg_left (phi_lo _) (by positivity)))
          have g := Nat.cast_le (α := ℝ) |>.mpr fee
          unfold cut unit tick
          push_cast at g ⊢
          linarith only [g]
      unfold remnant hinge
      rw [add_zero,ht',hu',div_mul_eq_mul_div,aux]
      apply le_of_mul_le_mul_right _ bn
      simp only [add_mul,mul_assoc,div_mul_cancel₀ _ bn.ne']
      unfold move
      simp only [sourcePDF,pdf_eq,cut_eq]
      linarith only [lim]
    · apply SecondProjection.mean_lower b0 br
      rw [cut_eq]
      refine le_trans (mul_le_mul_of_nonneg_left bj.2 (add_nonneg jlo.le (tick_nn _)))
          (le_trans ?_ (mul_le_mul_of_nonneg_left (phi_lo _) (by norm_num)))
      have h := Nat.cast_le (α := ℝ) |>.mpr ml
      unfold unit tick cut
      push_cast at h
      linarith only [h]
    · apply SecondProjection.mean_lower (x := q.b+7) (by positivity)
          (show q.b+7 ≤ cut r.right+7 by linarith)
      rw [← cut7,cut_eq,cut7]
      refine le_trans (mul_le_mul_of_nonneg_left yj.2
          (add_nonneg (by positivity) (tick_nn _)))
          (le_trans ?_ (mul_le_mul_of_nonneg_left (phi_lo _) (by norm_num)))
      have h := Nat.cast_le (α := ℝ) |>.mpr nm
      unfold unit tick cut
      push_cast at h
      linarith only [h]
    · apply le_trans (b := survival (cut r.right+7) / survival (cut r.right))
      · rw [le_div_iff₀ (surv_pos _)]
        refine le_trans (mul_le_mul_of_nonneg_left bj.2 (tick_nn _)) (le_trans ?_ yj.1)
        have h := Nat.cast_le (α := ℝ) |>.mpr sl
        unfold unit tick
        push_cast at h
        linarith only [h]
      exact (div_le_div_iff₀ (surv_pos _) b1).mpr (ratio_shift b0 br (by norm_num))
    · apply le_trans ((div_le_div_iff₀ b1 bn).mpr (ratio_shift xi bl (by norm_num)))
      rw [div_le_iff₀ bn]
      refine le_trans yi.2 (le_trans ?_ (mul_le_mul_of_nonneg_left bi.1 (tick_nn _)))
      have h := Nat.cast_le (α := ℝ) |>.mpr su
      unfold unit tick
      push_cast at h
      linarith only [h]

private structure Window where
    a : ℕ
    b : ℕ
    l : ℕ
    u : ℕ
    s : ℕ
    z : ℕ
    m : ℕ
    k : ℕ
    g : ℕ
    slope : ℕ

private def within (q : Slice) (Z H : ℝ) (w : Window) :=
    q.u-q.mean ∈ Icc (tick w.a) (tick w.b) ∧
    H ∈ Icc (tick w.l) (tick w.u) ∧ Z ∈ Icc (tick w.s) (tick w.z) ∧
    tick w.m ≤ q.b-q.mean ∧ Credit q (tick w.g+tick w.slope*(tick w.b-(q.u-q.mean))-tick w.k*H)

/- A motion term, a local income term, and a far-tail saving depend on
disjoint pairs of endpoints once x is fixed. Represent each signed term
as a pair of naturals and take its minimum before adding the three. -/
private def lesser (a b : ℕ × ℕ) :=
    if a.1+b.2 ≤ b.1+a.2 then a else b

private theorem lesser_le {α : Type} {x a b : α} (f : α → ℕ × ℕ) (h : x ∈ [a,b]) :
        (lesser (f a) (f b)).1 + (f x).2 ≤ (f x).1 + (lesser (f a) (f b)).2 := by
    simp only [List.mem_cons,List.not_mem_nil,or_false] at h
    unfold lesser
    rcases h with rfl|rfl <;> split <;> omega

private def motionTerm (x d : ℕ) (v : ℕ × ℕ) : ℕ × ℕ :=
    ⟨8000000*(x*v.1+d*v.2),8000000*(x*v.2+d*v.1)⟩

private def incomeTerm (w : Window) (p : Trial) (x h R : ℕ) : ℕ × ℕ :=
    ⟨100000000*R*w.g + R*w.slope*w.b + 10^16*h,
     R*w.k*h + R*w.slope*x + 10000000*R*p.base⟩

private def laterTerm (r : Row) (w : Window) (d S : ℕ) : ℕ × ℕ :=
    ⟨1000000*S*58*(337500000+r.n+w.m),1000000*S*(58*d+720000000)⟩

private def minIncome (r : Row) (w : Window) (p : Trial) (x h : ℕ) :=
    lesser (incomeTerm w p x h r.u) (incomeTerm w p x h r.v)

private def corner (r : Row) (w : Window) (p : Trial) (x : ℕ) : Bool :=
    let d := 5000*p.d
    let a := lesser (motionTerm x d (w.s,r.M)) (motionTerm x d (w.z,r.m))
    let b := lesser (minIncome r w p x w.l) (minIncome r w p x w.u)
    let c := lesser (laterTerm r w d r.S) (laterTerm r w d r.F)
    a.2+b.2+c.2+4000000*(x^2+d^2)+10^15*p.last+10^16*(r.cost+165700) <
        a.1+b.1+c.1+8000000*d*x

private def corners (r : Row) (w : Window) (p : Trial) : Bool :=
    [w.a,w.b].all (corner r w p)

private def diff (x d t : ℝ) := (x-d)*(2*t+d-x)/25

private theorem endpoint {α : Type} (a b : α) (f : α → ℝ) {x : ℝ}
        (hx : x ∈ Icc (f a) (f b)) (c : ℝ) :
        ∃ t ∈ [a,b], c*f t ≤ c*x := by
    rcases le_total 0 c with h|h
    · exact ⟨a,by simp,mul_le_mul_of_nonneg_left hx.1 h⟩
    exact ⟨b,by simp,mul_le_mul_of_nonpos_left hx.2 h⟩

private theorem corner_ok {r : Row} {w : Window} {p : Trial} {x z m h R S : ℕ}
        (v : corner r w p x = true) (mz : (z,m) ∈ [(w.s,r.M),(w.z,r.m)])
        (mh : h ∈ [w.l,w.u]) (mR : R ∈ [r.u,r.v]) (mS : S ∈ [r.S,r.F]) :
        tick r.cost+tick R*localFee p 0+lastFee p+0.001657 <
        diff (tick x) (pos p.d) (tick z-tick m)+tick h+
        tick R*(tick w.g+tick w.slope*(tick w.b-tick x)-tick w.k*tick h)+
        tick S*(0.58*(3.375+tick r.n+tick w.m-pos p.d)-0.072) := by
    simp only [corner,decide_eq_true_eq] at v
    let d := 5000*p.d
    have a := lesser_le (motionTerm x d) mz
    have b := lesser_le (minIncome r w p x) mh
    have c := lesser_le (incomeTerm w p x h) mR
    have e := lesser_le (laterTerm r w d) mS
    have a' := Nat.cast_le (α := ℝ) |>.mpr a
    have b' := Nat.cast_le (α := ℝ) |>.mpr b
    have c' := Nat.cast_le (α := ℝ) |>.mpr c
    have e' := Nat.cast_le (α := ℝ) |>.mpr e
    have v' := Nat.cast_lt (α := ℝ) |>.mpr v
    unfold diff tick pos localFee lastFee
    simp only [d,minIncome,motionTerm,incomeTerm,laterTerm] at a' b' c' e' v'
    push_cast at a' b' c' e' v'
    linarith only [v',a',b',c',e']

private def Applicable (q : Slice) (p : Trial) :=
    ∃ w V L, Frame q w V L ∧ Cost q w V (pos p.d) (localFee p 0) (lastFee p)

private theorem exclude {Z H : ℝ} {r : Row} {w : Window} {p : Trial}
        (e : Envelope q Z H r) (hw : within q Z H w)
        (v : Applicable q p) (u : corners r w p = true)
        (bound : Z = q.u-q.b ∨
            (Z = 0 ∧ q.u-q.b ≤ 0 ∧ q.b-q.mean+avg q.b ≤ pos p.d)) : False := by
    obtain ⟨o,hr,hm,hn,hf⟩ := e
    obtain ⟨hx,hh,hz,ht,g⟩ := hw
    obtain ⟨w₀,V,L,frame,cost⟩ := v
    have c := comparison frame o g cost
    let d := pos p.d
    let X := q.u-q.mean
    let Y := q.mean+d-q.b
    let T := Z-avg q.b
    let F := survival (q.b+7)/survival q.b
    let A := localFee p 0
    have f0 : 0 ≤ F := (tick_nn _).trans hf.1
    have s : F*(0.58*(3.375+tick r.n+tick w.m-d)-0.072) ≤ saved q.b Y := by
        apply mul_le_mul_of_nonneg_left _ f0
        unfold Y
        linarith only [hn,ht]
    have mv : diff X d T ≤ diff (Z+(q.b-q.mean)) d T := by
        rcases bound with eq|⟨eq,neg,pd⟩
        · rw [eq,show X = q.u-q.b+(q.b-q.mean) by unfold X;ring]
        unfold X T diff
        rw [eq]
        linarith only [mul_nonneg
            (show 0 ≤ q.b-q.mean-(q.u-q.mean) by linarith only [neg])
            (show 0 ≤ 2*(d-avg q.b)-(q.b-q.mean)-(q.u-q.mean) by
                linarith only [pd,neg])]
    have bad : diff X d T + H + ratio q*(tick w.g+tick w.slope*(tick w.b-X)-tick w.k*H-A) +
            F*(0.58*(3.375+tick r.n+tick w.m-d)-0.072) ≤
            tick r.cost+lastFee p+0.001657 := by
        change q.price + _ + saved q.b Y ≤ _ at c
        unfold adjustment at c
        unfold diff T X A
        unfold diff T X at mv
        unfold Y d at *
        linarith only [c,s,mv]
    obtain ⟨x,mx,ex⟩ : ∃ x ∈ [w.a,w.b],
            diff (tick x) d T-ratio q*tick w.slope*tick x ≤ diff X d T-ratio q*tick w.slope*X := by
        rcases le_total (2*(T+d)-25*ratio q*tick w.slope) (X+tick w.a) with k|k
        · exact ⟨w.b,by simp,by
              unfold diff
              change tick w.a ≤ X ∧ X ≤ tick w.b at hx
              linarith only [mul_nonneg (sub_nonneg.mpr hx.2)
                  (show 0 ≤ X+tick w.b-2*(T+d)+25*ratio q*tick w.slope by linarith [hx.1,hx.2])]⟩
        exact ⟨w.a,by simp,by
            unfold diff
            linarith only [mul_nonneg (sub_nonneg.mpr (show tick w.a ≤ X from hx.1))
                (sub_nonneg.mpr k)]⟩
    obtain ⟨⟨z,m⟩,mz,ez⟩ := endpoint (w.s,r.M) (w.z,r.m)
        (fun v => tick v.1-tick v.2) (x := T)
        ⟨sub_le_sub hz.1 hm.2,sub_le_sub hz.2 hm.1⟩ (tick x-d)
    obtain ⟨h,mh,eh⟩ := endpoint w.l w.u tick hh (1-ratio q*tick w.k)
    obtain ⟨R,mR,eR⟩ := endpoint r.u r.v tick hr
        (tick w.g+tick w.slope*(tick w.b-tick x)-tick w.k*tick h-A)
    obtain ⟨S,mS,eS⟩ := endpoint r.S r.F tick hf
        (0.58*(3.375+tick r.n+tick w.m-d)-0.072)
    simp only [corners,List.all_eq_true] at u
    have i := corner_ok (u x mx) mz mh mR mS
    dsimp only at ez
    unfold diff at ex bad i
    unfold d X T F A at *
    linarith only [i,ex,ez,eh,eR,eS,bad]

/- A dual witness for an interval of incoming signal separations. Convexity
of the exponential reduces its two energy constraints to the endpoints. -/

private def gaussExp (x s a : ℕ) : Bool :=
    111*s^2+111*x^2 ≤ 20000000000*a+222*s*x

private theorem gaussExp_ok {x s a : ℕ} (h : gaussExp x s a = true) :
        555*((tick x)-(tick s))^2/1000 ≤ (tick a) := by
    simp only [gaussExp,decide_eq_true_eq] at h
    have h0 := h
    have e := Nat.cast_le (α := ℝ) |>.mpr h0
    unfold tick
    push_cast at e
    linarith only [e]

private def expTest (x y : ℕ) : Bool :=
    100000000 * Fix.nexpPosUp (Fix.cdiv (x * 2^40) 100000000) ≤ y * 2^40

private theorem expTest_ok {x y : ℕ} (h : expTest x y = true) :
        exp (tick x) ≤ tick y := by
    simp only [expTest,decide_eq_true_eq] at h
    have a := val_cdiv_ge (x*2^40) (d := 100000000) (by decide)
    have b := le_nexpPosUp (Fix.cdiv (x*2^40) 100000000)
    have c := Nat.cast_le (α := ℝ) |>.mpr h
    unfold Fix.val at b
    push_cast at a b c
    exact le_trans (exp_le_exp.mpr (by unfold tick; linarith only [a]))
        (b.trans (by unfold tick; linarith only [c]))

private structure Bell where
    k : ℕ
    s : ℕ
    t : ℕ
    a : ℕ
    b : ℕ
    c : ℕ
    e : ℕ
    A : ℕ
    B : ℕ
    C : ℕ
    E : ℕ

private structure Terms where
    η : ℕ
    c : ℕ
    e : ℕ
    w : ℕ
    b : ℕ

private def roughTerms : Terms := ⟨90800000,0,23500000,28000000,775000⟩
private def fineTerms : Terms := ⟨98900000,5300000,5510000,38600000,1472000⟩

private def Funding (q : Slice) (b : Terms) :=
    0 < tick b.η ∧ (tick b.w/2.25)^2/2 ≤ tick b.b ∧
    ∀ s t k g K : ℝ, 0 ≤ t → 0 < k → tick b.η*k ≤ K →
        g ≤ tick b.η * dual 2.25 s (q.u-q.mean) k (q.u-q.mean+tick b.c)
            (tick b.e) (tick b.w) (2.25*t) →
        Credit q (g-K*q.h)

private theorem credit_mono {g G : ℝ} (h : g ≤ G) (j : Credit q G) : Credit q g := by
    obtain ⟨β,hb,e⟩ := j
    have m : 0 ≤ localMass q := measureReal_nonneg
    exact ⟨β,hb,(ENNReal.ofReal_le_ofReal
        (add_le_add (mul_le_mul_of_nonneg_left h m) le_rfl)).trans e⟩

private theorem scale_gain {δ k g K η v h : ℝ} (hp : 0 < η) (he : η ≤ v)
        (hh : 0 ≤ h) (hK : η*k ≤ K) (e : g ≤ η*δ) (j : 0 ≤ g-K*h) :
        g-K*h ≤ v*(δ-k*h) := by
    have p : g-K*h ≤ η*(δ-k*h) := by
        linarith only [e,mul_le_mul_of_nonneg_right hK hh]
    exact p.trans (mul_le_mul_of_nonneg_right he (nonneg_of_mul_nonneg_right (j.trans p) hp))

private theorem rough_funding (f : Base q) (ctrl : Controlled q)
        (h : q.variance ≤ 0.192) : Funding q roughTerms := by
    refine ⟨by norm_num [roughTerms,tick],by norm_num [roughTerms,tick],?_⟩
    intro s t k g K ht hk hK gain
    rcases le_total (g-K*q.h) 0 with j|j
    · exact credit_mono j (noCredit q)
    have he : tick roughTerms.η ≤ exp (-(0.192/2)) := by
        norm_num [tick,roughTerms]
        exp_bound
    have y := scale_gain (by norm_num [roughTerms,tick]) he f.eligible.risk_nn hK gain j
    let m := localMass q * exp (-(0.192/2))
    have mp : 0 < localMass q := Anchor.source_Ioo f.eligible.ordered
    have hp : 0 ≤ m*k := by unfold m; positivity
    have r := rough_dual (V := 0.192) mp (by norm_num : (1:ℝ) ≤ 2.25) hk s
        (mul_nonneg (by norm_num : (0:ℝ) ≤ 2.25) ht)
    refine ⟨_,hp,le_trans (ENNReal.ofReal_le_ofReal ?_) (r.trans
        (lintegral_mono (earned_le f.eligible ctrl h hp)))⟩
    rw [show tick roughTerms.c = 0 by norm_num [tick,roughTerms],add_zero,
        show tick roughTerms.e = 0.235 by norm_num [tick,roughTerms],
        show tick roughTerms.w = 0.28 by norm_num [tick,roughTerms]] at y
    unfold m
    linarith only [mul_le_mul_of_nonneg_left y mp.le]

private theorem fine_funding (f : SecondProjection.Fine q) : Funding q fineTerms := by
    refine ⟨by norm_num [fineTerms,tick],by norm_num [fineTerms,tick],?_⟩
    intro s t k g K ht hk hK gain
    rcases le_total (g-K*q.h) 0 with j|j
    · exact credit_mono j (noCredit q)
    have he : tick fineTerms.η ≤ exp (-(0.021/2)) := by
        norm_num [tick,fineTerms]
        exp_bound
    have y := scale_gain (by norm_num [fineTerms,tick]) he f.eligible.risk_nn hK gain j
    have mp : 0 < localMass q := Anchor.source_Ioo f.eligible.ordered
    have hp : 0 ≤ localMass q*exp (-(0.021/2))*k := by positivity
    have b := gain_bound (w := 0.386) (L := 0.125) (V := 0.021) (W := 0.386)
        (a := 2.25) (c := q.u-q.mean+0.053) (e := 0.0551) (t := 2.25*t)
        mp (by norm_num) hk (by norm_num)
        (fun x hx => by linarith only [SecondProjection.mean_drift x hx]) s (by positivity)
    have l := (SecondProjection.fine_region f).2.2.2
    have hh := gain_le (L := 0.125) f.eligible (by norm_num : (0:ℝ) < 0.386)
        (by linarith only [f.width,l.1]) (by rw [← f.start];exact l.2)
        (by linarith only [f.moments.sq,sq_nonneg (q.mean-q.c)] : q.variance ≤ 0.021) hp
    refine ⟨_,hp,le_trans (ENNReal.ofReal_le_ofReal ?_) (b.trans (lintegral_mono hh))⟩
    rw [show tick fineTerms.c = 0.053 by norm_num [tick,fineTerms],
        show tick fineTerms.e = 0.0551 by norm_num [tick,fineTerms],
        show tick fineTerms.w = 0.386 by norm_num [tick,fineTerms]] at y
    linarith only [mul_le_mul_of_nonneg_left y mp.le]

private def income (b : Terms) (x t k A B E g m r : ℕ) : Bool :=
    1000*10^16*(10^8*g+m*r)*k + b.η*(2000*t*b.e*E*k + 1676*t^2*(A*k+10^8*B)) ≤
    1000*10^16*m*x*k + b.η*2000*t*99900000*(x+b.c)*k

private theorem income_ok {b : Terms} {x t k A B E g m r : ℕ}
        (h : income b x t k A B E g m r = true) :
        (tick g+tick m*(tick r-tick x))*tick k ≤ tick b.η *
            (2*tick t*(0.999*(tick x+tick b.c)-tick b.e*tick E)*tick k -
            tick t^2*1.676*(tick A*tick k+tick B)) := by
    simp only [income,decide_eq_true_eq] at h
    have e := Nat.cast_le (α := ℝ) |>.mpr h
    unfold tick
    push_cast at e
    linarith only [e]

private def bellTest (b : Terms) (w : Window) (p : Bell) : Bool :=
    140000000 ≤ p.s && 0 < p.k && w.a < w.b && b.η*p.k ≤ 10^8*w.k &&
    gaussExp 0 p.s p.a && expTest p.a p.A &&
    gaussExp w.a p.s p.b && expTest p.b p.B &&
    gaussExp w.b p.s p.c && expTest p.c p.C &&
    b.w*p.s+10^8*b.b ≤ 10^8*p.e && expTest p.e p.E &&
    income b w.a p.t p.k p.A p.B p.E w.g w.slope w.b &&
    income b w.b p.t p.k p.A p.C p.E w.g w.slope w.b

private theorem dual_income {x l r k t s A B C E g m η c e w : ℝ}
        (hd : x ∈ Icc l r) (hlt : l < r) (hx : 0 ≤ l) (hc : 0 ≤ c) (he : 0 ≤ e)
        (hη : 0 ≤ η) (hs : 1.4 ≤ s) (hk : 0 < k) (ht : 0 ≤ t)
        (a : exp (0.555*(0-s)^2) ≤ A) (b : exp (0.555*(l-s)^2) ≤ B)
        (z : exp (0.555*(r-s)^2) ≤ C) (i : exp (w*s+(w/2.25)^2/2) ≤ E)
        (u : (g+m*(r-l))*k ≤ η*(2*t*(0.999*(l+c)-e*E)*k-t^2*1.676*(A*k+B)))
        (v : (g+m*(r-r))*k ≤ η*(2*t*(0.999*(r+c)-e*E)*k-t^2*1.676*(A*k+C))) :
        g+m*(r-x) ≤ η*dual 2.25 s x k (x+c) e w (2.25*t) := by
    have y := SecondProjection.tiny_tail (t := 2.25*s) (j := 63000) (a := 1000000000000000)
        (by norm_num [pos]; linarith) (by decide) (by decide +kernel)
    have j : tiltMass 2.25 s w ≤ E := by unfold tiltMass; rwa [mul_comm s]
    unfold unit at y
    have inc : 0.999*(x+c)-e*E ≤ (x+c)*(1-Q (2.25*s))-e*tiltMass 2.25 s w := by
        linarith only [mul_le_mul_of_nonneg_left j he,mul_le_mul_of_nonneg_left y
            (show 0 ≤ x+c by linarith [hd.1])]
    let D := x
    let U := (r-D)/(r-l)
    let V := (D-l)/(r-l)
    have p : 0 < r-l := by linarith
    have hx : 0 ≤ U := div_nonneg (sub_nonneg.mpr hd.2) p.le
    have hy : 0 ≤ V := div_nonneg (sub_nonneg.mpr hd.1) p.le
    have xy : U+V = 1 := by unfold U V; field_simp; ring
    have de : D = U*l+V*r := by unfold U V; field_simp; ring
    have f : (D-s)^2 ≤ U*(l-s)^2 + V*(r-s)^2 := by
        linarith only [mul_nonneg (mul_nonneg hx hy) (sq_nonneg (l-r)),
            congrArg (fun z => (z-s)^2) de,
            congrArg (fun z => (U*l^2+V*r^2-s^2)*z) xy]
    have z₁ : exp (0.555*(D-s)^2) ≤ U*B+V*C := by
        have h := convexOn_exp.2 (mem_univ (0.555*(l-s)^2)) (mem_univ (0.555*(r-s)^2))
            hx hy xy
        simp only [smul_eq_mul] at h
        exact (exp_le_exp.mpr (by linarith only [f])).trans
            (h.trans (add_le_add (mul_le_mul_of_nonneg_left b hx)
                (mul_le_mul_of_nonneg_left z hy)))

    have da := SecondProjection.energy_upper s 0
    have db := SecondProjection.energy_upper s D
    have i := add_le_add (mul_le_mul_of_nonneg_left u hx) (mul_le_mul_of_nonneg_left v hy)
    have n := da.trans (mul_le_mul_of_nonneg_left a (by norm_num))
    have o := db.trans (mul_le_mul_of_nonneg_left z₁ (by norm_num))
    have j₁ := mul_le_mul_of_nonneg_left n (mul_nonneg (sq_nonneg t) hk.le)
    have j₂ := mul_le_mul_of_nonneg_left o (sq_nonneg t)
    apply le_of_mul_le_mul_right _ hk
    unfold dual
    rw [show ∀ x : ℝ, 2*(2.25*t)*x/2.25 = 2*t*x from fun _ => by ring]
    have i₁ := congrArg (fun v => (g+m*r)*k*v) xy
    have i₂ := congrArg (fun v => m*k*v) de
    have i₃ := congrArg (fun v => 2*t*0.999*k*v) de
    have i₄ := congrArg (fun v => (2*t*(0.999*c-e*E)-t^2*1.676*A)*k*v) xy
    have i₅ := congrArg (fun v => t^2*v) (div_mul_cancel₀ (energy 2.25 s D) hk.ne')
    unfold D at *
    linarith only [i,mul_le_mul_of_nonneg_left j₁ hη,mul_le_mul_of_nonneg_left j₂ hη,
        i₁,i₂,congrArg (η * ·) i₃,congrArg (η * ·) i₄,congrArg (η * ·) i₅,
        mul_le_mul_of_nonneg_left inc (mul_nonneg hη (mul_nonneg ht hk.le))]

private theorem bell_ok {b : Terms} {w : Window} {p : Bell} (f : Funding q b)
        (hd : q.u-q.mean ∈ Icc (tick w.a) (tick w.b))
        (cert : bellTest b w p = true) :
        Credit q (tick w.g+tick w.slope*(tick w.b-(q.u-q.mean))-tick w.k*q.h) := by
    simp only [bellTest,Bool.and_eq_true,decide_eq_true_eq] at cert
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨s,k⟩,h⟩,x⟩,al⟩,au⟩,bl⟩,bu⟩,cl⟩,cu⟩,el⟩,eu⟩,l⟩,r⟩ := cert
    have hk : 0 < tick p.k := by unfold tick; positivity
    refine f.2.2 (tick p.s) (tick p.t) (tick p.k) _ _ (tick_nn _) hk ?_ ?_
    · have j := Nat.cast_le (α := ℝ) |>.mpr x
      push_cast at j
      unfold tick
      linarith only [j]
    refine dual_income (A := tick p.A) (B := tick p.B) (C := tick p.C) (E := tick p.E)
        hd (by unfold tick; gcongr) (tick_nn _) (tick_nn _) (tick_nn _) f.1.le
        ((show 1.4 ≤ tick 140000000 by norm_num [tick]).trans (tick_le s))
        hk (tick_nn _) ?_ ?_ ?_ ?_ (income_ok l) (income_ok r)
    · have j := gaussExp_ok al
      rw [show tick 0 = 0 by norm_num [tick]] at j
      exact le_trans (exp_le_exp.mpr (by linarith only [j])) (expTest_ok au)
    · exact le_trans (exp_le_exp.mpr (by linarith only [gaussExp_ok bl])) (expTest_ok bu)
    · exact le_trans (exp_le_exp.mpr (by linarith only [gaussExp_ok cl])) (expTest_ok cu)
    refine le_trans (exp_le_exp.mpr ?_) (expTest_ok eu)
    have j := Nat.cast_le (α := ℝ) |>.mpr el
    push_cast at j
    apply le_trans (add_le_add le_rfl f.2.1)
    unfold tick
    linarith only [j]

/- Each trial is priced only after fixing a lower bound on the mean shift. -/

private structure Offer where
    trial : Trial
    shift : ℕ

private def Ready (q : Slice) (p : Offer) :=
    tick p.shift ≤ q.mean-q.c → Applicable q p.trial

private def ReadyBook (q : Slice) (book : ℕ → Offer) := ∀ j, Ready q (book j)

private def branch (i : ℕ) (a b : ℕ → Offer) (j : ℕ) := if j < i then a j else b j

private theorem branch_ok (i : ℕ) {a b : ℕ → Offer} (x : ReadyBook q a) (y : ReadyBook q b) :
        ReadyBook q (branch i a b) := by
    intro j
    unfold branch
    split
    · exact x j
    exact y j

/- On an initial slice the outgoing action may lie below b. Put
Z = max (u-b) 0 and H = price - Z²/25, so H is an upper bound on h.
When Z is positive we recover both original coordinates exactly. -/
private structure Region where
    terms : Terms
    minL : ℕ
    maxL : ℕ
    gap : ℕ
    cap : ℕ
    drift : ℕ
    minX : ℕ
    maxX : ℕ
    weight : ℕ
    shift : ℕ
    minZ : ℕ
    maxZ : ℕ
    coarse : Bool

private structure State (q : Slice) (r : Region) (Z H : ℝ) : Prop where
    base : Base q
    fund : Funding q r.terms
    price : q.price = Z^2/25+H
    risk : q.h ≤ H
    exactZ : Z = q.u-q.b ∨ (Z = 0 ∧ q.u-q.b ≤ 0)
    range : Z ∈ Icc (tick r.minZ) (tick r.maxZ)
    length : q.b-q.c ∈ Icc (cut r.minL) (cut r.maxL)
    gap : tick r.gap ≤ q.u-q.c
    cap : 0 < Z → q.u-q.c ≤ tick r.cap
    drift : q.mean-q.c ∈ Icc (0:ℝ) (tick r.drift)
    signal : q.u-q.mean ∈ Icc (tick r.minX) (tick r.maxX)
    floor : (r.weight:ℝ)*(q.b-q.c-tick r.shift)^2 ≤ 250000*q.price
    weight : 0 < r.weight
    low : 0.335625 ≤ q.price
    paid : 0.7 ≤ Z → 0.366725 ≤ q.price
    top : if r.coarse then 9.875*Z+25*H ≤ 4.9375^2+4.5 ∨ Z = 0 else q.price ≤ 0.73

variable {Z H : ℝ} {r : Region} {book : ℕ → Offer}

private theorem State.le (f : State q r Z H) : q.u-q.b ≤ Z := by
    rcases f.exactZ with h|⟨h,m⟩
    · exact h.ge
    exact m.trans h.ge

private theorem State.eq (f : State q r Z H) (h : 0 < Z) : Z = q.u-q.b := by
    exact f.exactZ.resolve_right (fun e => h.ne' e.1)

private def cover (book : ℕ → Offer) (p : ProfileData) (w : Window)
        (l u : ℕ) : ℕ → List (Row × ℕ) → Bool
    | i, [] => u+68000 < i
    | i, (r,j)::xs =>
        let a := book j
        (r.low ≤ 20000 || r.low+u+16000 ≤ r.right) &&
        (52000 ≤ r.high || i ≤ r.high+9500+l) &&
        20000 ≤ r.low && 20000 ≤ r.high && r.high ≤ i &&
        (0 < w.s || 25000*u+r.M ≤ 5000*a.trial.d) &&
        (a.shift = 0 || (0 < w.s &&
            (a.shift+w.b ≤ w.s+25000*l || a.shift+w.b+1700000000 ≤ w.s+25000*i))) &&
        validRow p i r && corners r w a.trial &&
        (u+68000 ≤ r.right || cover book p w l u r.right xs)

private theorem cover_ok {p : ProfileData} {w : Window} {l u i : ℕ} {xs : List (Row × ℕ)}
        (v : ReadyBook q book) (s : State q r Z H) (hp : Model q Z H p)
        (hw : within q Z H w) (hl : cut l ≤ q.b-q.c) (hu : q.b-q.c ≤ cut u)
        (hb : cut i ≤ q.b) (proof : cover book p w l u i xs = true) : False := by
    have f := s.base
    have hi : q.b ≤ cut (u+68000) := by
        unfold cut at hu ⊢
        push_cast
        linarith only [f.right,f.high,hu]
    have eq (a : 0 < w.s) : Z = q.u-q.b :=
        s.eq (lt_of_lt_of_le (by unfold tick; positivity) hw.2.2.1.1)
    induction xs generalizing i with
    | nil =>
        simp only [cover,decide_eq_true_eq] at proof
        exact (show cut (u+68000) < cut i by unfold cut; gcongr).not_ge (hb.trans hi)
    | cons e xs ih =>
        obtain ⟨m,j⟩ := e
        simp only [cover,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at proof
        obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨a,b⟩,c⟩,d⟩,e⟩,g⟩,y⟩,h⟩,k⟩,z⟩ := proof
        rcases le_or_gt q.b (cut m.right) with br|br
        case inr =>
            rcases z with z|z
            · exact br.not_ge (hi.trans (cut_le z))
            exact ih br.le z
        have env : Envelope q Z H m := by
            refine row_ok f hp hb br ?_ ?_ c d e h
            · rcases a with a|a
              · exact .inl ((cut_le a).trans (by norm_num [cut]; exact f.left))
              right
              have w := cut_le a
              unfold cut at w hu ⊢
              push_cast at w
              linarith only [hu,w,f.high]
            rcases b with b|b
            · exact .inl (f.right.trans (le_trans (by norm_num [cut]) (cut_le b)))
            right
            have w := cut_le b
            unfold cut at w hl ⊢
            push_cast at w
            linarith only [hl,w,f.offset]
        refine exclude env hw (v j ?_) k ?_
        · rcases y with a|⟨a,y⟩
          · rw [a]
            exact le_trans (by norm_num [tick]) s.drift.1
          have t := eq a
          have low := hw.2.2.1.1
          have top := hw.1.2
          unfold tick at low top ⊢
          unfold cut at hl hb
          rcases y with y|y <;> have n := tick_le y <;> unfold tick at n <;> push_cast at n
          · linarith only [n,low,top,hl,t]
          linarith only [n,low,top,hb,t,f.right,f.high]
        rcases g with g|g
        · exact Or.inl (eq g)
        rcases s.exactZ with z|z
        · exact Or.inl z
        refine Or.inr ⟨z.1,z.2,?_⟩
        have n := tick_le g
        have m := env.2.2.1.2
        unfold tick at m n
        unfold cut at hu
        unfold pos
        push_cast at n
        linarith only [n,m,hu,s.drift.1]

/- The ratio at the left endpoint uses the greatest feasible a there.
At the right endpoint use the least feasible a. Between endpoints,
row_ok uses the monotonicity of the hazard at fixed b-a. -/
private def makeRow (p : ProfileData) (l u i j : ℕ) : Row :=
    let low := max 20000 (j-16000-u)
    let high := min 52000 (i-9500-l)
    let h := i+p.T
    let k := i+p.U
    let B := tailLo i
    let C := tailHi j
    let A := tailHi i
    let M := Fix.cdiv (500000000*φHi i) B - 25000*i
    let fee := 25*p.k*(i^2+400000000)*A + 4*p.a*M*A + 400000000*p.j*A +
        100000000*(k^2+400000000)*tailHi k + 2000000000*p.g*φHi h
    let paid := 500000*p.k*i*φLo i + 2000000000000*k*φLo k + 100000*p.g*h*tailLo h
    ⟨j,low,high,100000000*tailLo high / A-100000000,
        Fix.cdiv (100000000*tailHi low) (tailLo j)-100000000,
        500000000*φLo j/C-25000*j,M,
        500000000*φLo (j+28000)/tailHi (j+28000)-25000*(j+28000),
        100000000*tailLo (j+28000)/C,Fix.cdiv (100000000*tailHi (i+28000)) B,
        Fix.cdiv (fee-paid) (400000000*B)⟩

private def makeRows (p : ProfileData) (l u : ℕ) : ℕ → List (ℕ × ℕ) → List (Row × ℕ)
    | _, [] => []
    | i, (j,t)::xs => (makeRow p l u i j,t)::makeRows p l u j xs

/- A strip fixes a rectangle in (Z,H). A panel cuts it by an interval
in u-mean and tightens the bounds on b-c. Its rows list successive
right endpoints for b, each paired with the index of a trial. -/
private structure Panel where
    stop : ℕ
    l : ℕ
    u : ℕ
    m : ℕ
    k : ℕ
    base : ℕ
    slope : ℕ
    bell : Bell
    rows : List (ℕ × ℕ)

private structure Strip where
    z : ℕ
    l : ℕ
    u : ℕ
    guard : Guard
    start : ℕ
    panels : List Panel

private def window (t : Strip) (h a : ℕ) (b : Panel) : Window :=
    ⟨a,b.stop,h,t.guard.H,t.guard.s,t.z,b.m,b.k,b.base,b.slope⟩

private def panelTest (r : Region) (book : ℕ → Offer) (t : Strip) (h x : ℕ) (b : Panel) : Bool :=
    let w := window t h x b
    (b.l ≤ t.l || 25000*b.l+t.z ≤ x) &&
    (t.u ≤ b.u || (0 < t.guard.s && b.stop+r.drift ≤ 25000*b.u+t.guard.s)) &&
    (b.u < b.l || ((b.m+t.z ≤ x || b.m+r.drift ≤ 25000*b.l) &&
        (bellTest r.terms w b.bell || (b.k = 0 && b.base = 0 && b.slope = 0)) &&
        cover book t.guard.p w b.l b.u (29500+b.l)
            (makeRows t.guard.p b.l b.u (29500+b.l) b.rows)))

private def panelList (r : Region) (book : ℕ → Offer) (t : Strip) (h : ℕ) :
        ℕ → List Panel → Bool
    | x, [] => t.z+25000*t.u < x || r.maxX < x
    | x, b::bs => panelTest r book t h x b &&
        (t.z+25000*t.u ≤ b.stop || r.maxX ≤ b.stop || panelList r book t h b.stop bs)

private theorem panelList_ok {t : Strip} {h x : ℕ} {bs : List Panel}
        (v : ReadyBook q book) (s : State q r Z H) (reg : Model q Z H t.guard.p)
        (hz : Z ∈ Icc (tick t.guard.s) (tick t.z)) (hh : H ∈ Icc (tick h) (tick t.guard.H))
        (hl : cut t.l ≤ q.b-q.c) (hu : q.b-q.c ≤ cut t.u)
        (hx : tick x ≤ q.u-q.mean) (ok : panelList r book t h x bs = true) : False := by
    have top : q.u-q.mean ≤ tick (t.z+25000*t.u) := by
        have z := hz.2
        unfold tick at z ⊢
        push_cast
        unfold cut at hu
        linarith only [z,hu,s.drift.1,s.le]
    induction bs generalizing x with
    | nil =>
        simp only [panelList,Bool.or_eq_true,decide_eq_true_eq] at ok
        rcases ok with ok|ok
        · exact (show tick (t.z+25000*t.u) < tick x by unfold tick; gcongr).not_ge
              (hx.trans top)
        exact (show tick r.maxX < tick x by unfold tick; gcongr).not_ge
            (hx.trans s.signal.2)
    | cons b bs ih =>
        simp only [panelList,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at ok
        rcases le_or_gt (q.u-q.mean) (tick b.stop) with y|y
        case inr =>
            rcases ok.2 with (e|e)|e
            · exact y.not_ge (top.trans (tick_le e))
            · exact y.not_ge (s.signal.2.trans (tick_le e))
            exact ih y.le e
        have a := ok.1
        simp only [panelTest,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at a
        obtain ⟨⟨l,u⟩,j⟩ := a
        have ll : cut b.l ≤ q.b-q.c := by
            rcases l with l|l
            · exact (cut_le l).trans hl
            have n := tick_le l
            have z := hz.2
            unfold tick at n hx z
            unfold cut
            push_cast at n
            linarith only [n,hx,z,s.drift.1,s.le]
        have uu : q.b-q.c ≤ cut b.u := by
            rcases u with u|⟨a,u⟩
            · exact hu.trans (cut_le u)
            have e := s.eq (lt_of_lt_of_le (by unfold tick; positivity) hz.1)
            have n := tick_le u
            have z := hz.1
            have dr := s.drift.2
            unfold tick at n y z dr
            unfold cut
            push_cast at n
            linarith only [n,y,z,dr,e]
        rcases j with j|⟨⟨m,k⟩,cov⟩
        · exact (show cut b.u < cut b.l by unfold cut; gcongr).not_ge (ll.trans uu)
        let w := window t h x b
        have xx : q.u-q.mean ∈ Icc (tick w.a) (tick w.b) := ⟨hx,y⟩
        refine cover_ok v s reg (w := w) ⟨xx,hh,hz,?_,?_⟩ ll uu ?_ cov
        · change tick b.m ≤ q.b-q.mean
          rcases m with m|m
          · have n := tick_le m
            have z := hz.2
            unfold tick at n hx z ⊢
            push_cast at n
            linarith only [n,hx,z,s.le]
          have n := tick_le m
          have dr := s.drift.2
          unfold tick at n dr ⊢
          unfold cut at ll
          push_cast at n
          linarith only [n,ll,dr]
        · rcases k with k|⟨⟨a,c⟩,d⟩
          · exact credit_mono (sub_le_sub_left
                (mul_le_mul_of_nonneg_left s.risk (tick_nn _)) _) (bell_ok s.fund xx k)
          simpa only [w,window,a,c,d,show tick 0 = 0 by norm_num [tick],zero_mul,
              add_zero,sub_zero] using noCredit q
        unfold cut at ll ⊢
        push_cast
        linarith only [s.base.left,s.base.offset,ll]

private def stripTest (r : Region) (book : ℕ → Offer) (h : ℕ) (t : Strip) : Bool :=
    let s := t.guard.s
    let H := t.guard.H
    let l := 25000*t.l
    let u := 25000*t.u
    (t.l ≤ r.minL || l+t.z ≤ r.gap ||
        l^2+45000000000000000 ≤ s^2+2500000000*h) &&
    (r.maxL ≤ t.u || (0 < s && r.cap ≤ s+u) ||
        (r.shift ≤ u && r.weight*(u^2+r.shift^2) ≥
            10000*(t.z^2+2500000000*H)+2*r.weight*u*r.shift)) &&
    (t.u < t.l || ((t.start ≤ r.minX || (0 < s && t.start+r.drift ≤ s+l)) &&
        (simpleTest t.guard || (0 < s && guardOK t.guard)) &&
        panelList r book t h t.start t.panels))

private def Block (Z H : ℝ) (h k a b : ℕ) :=
    H ∈ Icc (tick h) (tick k) → Z ∈ Icc (tick a) (tick b) → False

private theorem strip_ok {h : ℕ} {t : Strip} (v : ReadyBook q book)
        (s : State q r Z H) (ok : stripTest r book h t = true) :
        Block Z H h t.guard.H t.guard.s t.z := by
    intro hh hz
    have nn := (tick_nn _).trans hz.1
    have pos (i : 0 < t.guard.s) : 0 < Z :=
        lt_of_lt_of_le (by unfold tick; positivity) hz.1
    simp only [stripTest,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨l,u⟩,j⟩ := ok
    have ll : cut t.l ≤ q.b-q.c := by
        rcases l with (a|a)|a
        · exact (cut_le a).trans s.length.1
        · have n := tick_le a
          have z := hz.2
          have g := s.gap
          unfold tick at n z g
          push_cast at n
          unfold cut
          linarith only [n,z,g,s.le]
        have n := Nat.cast_le (α := ℝ) |>.mpr a
        have z := pow_le_pow_left₀ (tick_nn _) hz.1 2
        have e := hh.1
        have t' : 0 ≤ q.b-q.c := by linarith only [s.base.short]
        apply le_of_sq_le_sq _ t'
        unfold tick at z e
        unfold cut
        push_cast at n
        linarith only [n,z,e,s.base.eligible.price_upper,s.price,s.base.risk]
    have uu : q.b-q.c ≤ cut t.u := by
        rcases u with (a|⟨i,a⟩)|⟨i,a⟩
        · exact s.length.2.trans (cut_le a)
        · have n := tick_le a
          have z := hz.1
          have g := s.cap (pos i)
          unfold tick at n z g
          push_cast at n
          unfold cut
          linarith only [n,z,g,s.eq (pos i)]
        have n := Nat.cast_le (α := ℝ) |>.mpr a
        have z := pow_le_pow_left₀ nn hz.2 2
        have e := hh.2
        have iw := tick_le i
        have floor := s.floor
        have w : (0:ℝ) < r.weight := by exact_mod_cast s.weight
        suffices h : q.b-q.c-tick r.shift ≤ cut t.u-tick r.shift by linarith only [h]
        apply le_of_sq_le_sq
        · apply le_of_mul_le_mul_left _ w
          apply floor.trans
          apply le_trans (b := 10000*((tick t.z)^2+25*tick t.guard.H))
          · linarith only [z,e,s.price]
          unfold cut tick
          push_cast at n
          linarith only [n]
        unfold tick at iw ⊢
        unfold cut
        push_cast at iw
        linarith only [iw]
    rcases j with j|⟨⟨x,model⟩,panels⟩
    · exact (show cut t.u < cut t.l by unfold cut; gcongr).not_ge (ll.trans uu)
    refine panelList_ok v s ?_ hz hh ll uu ?_ panels
    · rcases model with m|⟨i,m⟩
      · exact cone_model m hz.1 hh.2 s.price
      have eq := s.eq (pos i)
      have he : H = q.h := by
          have p := s.price
          rw [Slice.price,eq] at p
          linarith only [p]
      rw [eq,he]
      exact guard_ok m (hz.1.trans eq.le) (s.risk.trans hh.2)
    rcases x with x|⟨i,x⟩
    · exact (tick_le x).trans s.signal.1
    have n := tick_le x
    have z := hz.1
    have dr := s.drift.2
    unfold tick at n z dr ⊢
    push_cast at n
    unfold cut at ll
    linarith only [n,z,dr,ll,s.eq (pos i)]

private theorem joinZ {a b c h k : ℕ} (u : Block Z H h k a b) (v : Block Z H h k b c) :
        Block Z H h k a c := by
    intro x y
    rcases le_total Z (tick b) with l|l
    · exact u x ⟨y.1,l⟩
    exact v x ⟨l,y.2⟩

private def Banned (H : ℝ) (h k : ℕ) := H ∈ Icc (tick h) (tick k) → False

private theorem joinH {a b c : ℕ} (u : Banned H a b) (v : Banned H b c) :
        Banned H a c := by
    intro y
    rcases le_total H (tick b) with l|l
    · exact u ⟨y.1,l⟩
    exact v ⟨l,y.2⟩

private def limits (r : Region) (h k a b : ℕ) : Bool :=
    (a ≤ r.minZ || a^2+2500000000*k ≤ 83906250000000000 ||
        (4900000000000000+2500000000*k ≤ 83906250000000000 &&
            a^2+2500000000*k ≤ 91681250000000000)) &&
    (r.maxZ ≤ b || (if r.coarse then decide (2887890625000 ≤ 9875*b+25000*h)
        else decide (182500000000000000 ≤ b^2+2500000000*h)))

private theorem band_ok {h k a b : ℕ} (s : State q r Z H) (x : Block Z H h k a b)
        (u : limits r h k a b = true) : Banned H h k := by
    intro hh
    have nn := (tick_nn _).trans s.range.1
    simp only [limits,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at u
    obtain ⟨l,y⟩ := u
    refine x hh ⟨?_,?_⟩
    · have p := hh.2
      unfold tick at p
      rcases l with (i|i)|⟨i,j⟩
      · exact (tick_le i).trans s.range.1
      · have e := Nat.cast_le (α := ℝ) |>.mpr i
        push_cast at e
        apply le_of_sq_le_sq _ nn
        unfold tick
        linarith only [e,p,s.low,s.price]
      have e := Nat.cast_le (α := ℝ) |>.mpr i
      have f := Nat.cast_le (α := ℝ) |>.mpr j
      push_cast at e f
      have z : (0.7:ℝ) ≤ Z := by
          apply le_of_sq_le_sq _ nn
          linarith only [e,p,s.low,s.price]
      apply le_of_sq_le_sq _ nn
      unfold tick
      linarith only [f,p,s.paid z,s.price]
    rcases y with i|i
    · exact s.range.2.trans (tick_le i)
    have t := s.top
    have p := hh.1
    unfold tick at p
    split at t
    next h =>
        simp only [h,if_true,decide_eq_true_eq] at i
        rcases t with t|t
        · have e := Nat.cast_le (α := ℝ) |>.mpr i
          push_cast at e
          unfold tick
          linarith only [t,p,e]
        exact t.le.trans (tick_nn _)
    next h =>
        simp [h] at i
        have e := Nat.cast_le (α := ℝ) |>.mpr i
        push_cast at e
        apply le_of_sq_le_sq _ (tick_nn _)
        unfold tick
        linarith only [t,p,e,s.price]

private abbrev Initial (q : Slice) :=
    Projection Level.second q none 2.16 (21/8) (7/8) 0.47 0.42 0 (7/8)

private theorem base_of {d w m n k t : ℝ}
        (f : Projection Level.second q none 2.16 d w m n k t) : Base q := by
    have a : q.a ∈ Icc (5:ℝ) 12.995 := f.region
    have c : q.c-q.a ∈ Ioo (19/8:ℝ) 4 := f.offset
    exact ⟨f.eligible,f.start,a.1,by linarith only [a.2],by linarith only [c.1],
        c.2.le,f.length.1.le,f.length.2.le,f.gap.le,f.risk.le⟩

private theorem rough_bounds (f : Initial q) :
        q.mean-q.c ∈ Icc (0:ℝ) 0.47 ∧ q.variance+(0.4375-(q.mean-q.c))^2 ≤ 0.19140625 := by
    have h : 0 ≤ q.mean-q.c := by rw [f.start]; exact sub_nonneg.mpr f.eligible.average.1
    have v := f.eligible.variance_cap
    rw [← f.start] at v
    exact ⟨⟨h,f.moments.mean⟩,by linarith only [v,mul_le_mul_of_nonneg_right f.width h]⟩

private def coarse : Region :=
    ⟨roughTerms,8640,21000,262500000,493750000,47000000,215500000,493750000,
        10000,87500000,0,277750000,true⟩

private def refined (l u : ℕ) : Region :=
    ⟨fineTerms,10250,17000,550000000,853000000,12500000,537500000,853000000,
        9583,17578125,l,u,false⟩

private theorem rough_state (f : Initial q) (bad : q.u-q.c ≤ 79/16) :
        ∃ Z H, State q coarse Z H ∧ H ∈ Icc (tick 5700000) (tick 128250000) := by
    have b := base_of f
    obtain ⟨d,v⟩ := rough_bounds f
    have lo : 2.625 < q.u-q.c := by linarith only [f.displacement]
    have w : q.r-q.c ≤ 0.875 := by linarith only [f.width]
    have p : 1.75 ≤ q.u-q.r := by linarith only [lo,w]
    have low : 0.335625 ≤ q.price := by
        rcases le_total (q.u-q.r) 1.98 with h|h
        · linarith only [f.eligible.tie,floor_apart (q.u-q.r) (by linarith only [p])
              (by linarith only [h]),pow_le_pow_left₀ (by norm_num) p 2]
        linarith only [f.eligible.tie,floor_long (q.u-q.r) h]
    let Z := max (q.u-q.b) 0
    let H := q.price-Z^2/25
    have eq : Z = q.u-q.b ∨ (Z = 0 ∧ q.u-q.b ≤ 0) := by
        rcases le_total 0 (q.u-q.b) with i|i
        · exact Or.inl (max_eq_left i)
        exact Or.inr ⟨max_eq_right i,i⟩
    have nz : 0 ≤ Z := le_max_right _ _
    have mz : Z ≤ 2.7775 := max_le (by linarith only [bad,b.short]) (by norm_num)
    have paid (z : 0.7 ≤ Z) : 0.366725 ≤ q.price := by
        have x : 1.98 ≤ q.u-q.r := by
            rcases eq with e|e
            · linarith only [e,z,b.short,w]
            linarith only [e.1,z]
        linarith only [f.eligible.tie,floor_long (q.u-q.r) x]
    have top : q.price ≤ (q.b-q.c)^2/25+0.18 := by
        linarith only [b.eligible.price_upper,b.risk]
    have cost : q.price = Z^2/25+H := by unfold H; ring
    refine ⟨Z,H,⟨b,rough_funding b (control b w d.2)
        (by linarith only [v,sq_nonneg (0.4375-(q.mean-q.c))]),cost,?_,eq,?_,?_,?_,?_,?_,
        ?_,?_,by decide,low,paid,?_⟩,?_,?_⟩
    · unfold H Slice.price
      rcases eq with e|e
      · rw [e]
        linarith
      rw [e.1]
      linarith only [sq_nonneg (q.u-q.b)]
    · norm_num [coarse,tick]
      exact ⟨nz,by linarith only [mz]⟩
    · norm_num [coarse,cut]
      constructor <;> linarith only [b.short,b.long]
    · norm_num [coarse,tick]
      linarith only [lo]
    · intro
      norm_num [coarse,tick]
      linarith only [bad]
    · norm_num [coarse,tick]
      constructor <;> linarith only [d.1,d.2]
    · norm_num [coarse,tick]
      constructor <;> linarith only [d.1,d.2,bad,lo]
    · norm_num [coarse,tick]
      linarith only [f.floor]
    · change 9.875*Z+25*H ≤ 4.9375^2+4.5 ∨ Z = 0
      rcases eq with e|e
      · left
        have x : q.b-q.c ≤ 4.9375-Z := by linarith only [e,bad]
        linarith only [cost,top,pow_le_pow_left₀ (by linarith only [b.short]) x 2]
      exact Or.inr e.1
    · norm_num [tick]
      rcases le_total 0.7 Z with z|z
      · linarith only [cost,paid z,pow_le_pow_left₀ nz mz 2]
      linarith only [cost,low,pow_le_pow_left₀ nz z 2]
    norm_num [tick]
    linarith only [cost,top,pow_le_pow_left₀ (by linarith only [b.short]) b.long 2,sq_nonneg Z]

private theorem fine_state {l u : ℕ} (f : SecondProjection.Fine q)
        (z : q.u-q.b ∈ Icc (tick l) (tick u)) : State q (refined l u) (q.u-q.b) q.h := by
    have b := base_of f
    have len := SecondProjection.length q f
    have gap := SecondProjection.spacing q f
    have p := SecondProjection.price q f
    have dr := (SecondProjection.fine_region f).2.2.2
    have paid : 0.366725 ≤ q.price := by
        have a : 1.98 ≤ q.u-q.r := by linarith only [gap,f.width]
        linarith only [f.eligible.tie,floor_long (q.u-q.r) a]
    have top : q.u-q.b ≤ 4.273 := by
        have a := f.eligible.risk_nn
        unfold Slice.price at p
        nlinarith only [a,p]
    refine ⟨b,fine_funding f,rfl,le_rfl,Or.inl rfl,z,?_,?_,?_,?_,?_,?_,by norm_num [refined],
        by linarith only [paid],fun _ => paid,p.le⟩
    · norm_num [refined,cut]
      constructor <;> linarith only [len.1,len.2]
    · norm_num [refined,tick]
      linarith only [gap]
    · intro
      norm_num [refined,tick]
      linarith only [len.2,top]
    · norm_num [refined,tick]
      constructor <;> linarith only [dr.1,dr.2]
    · norm_num [refined,tick]
      constructor <;> linarith only [dr.1,dr.2,top,gap,len.2]
    · norm_num [refined,tick]
      linarith only [f.floor]

/- The local fee is affine in the discounted variance. For rough cells,
bound that variance separately on each of seven intervals for the mean. -/

private structure Piece where
    W : ℕ
    E : ℕ

private def Fits (q : Slice) (v : Piece) :=
    Frame q (pos v.W) (tick v.E) 1

private def pieces : List Piece :=
    [⟨17500,7804371⟩,⟨15000,11513860⟩,⟨13500,13525211⟩,⟨12500,15081968⟩,
        ⟨11500,16228749⟩,⟨10500,16952934⟩,⟨9500,17255466⟩]

private theorem rough_fit (f : Initial q) : ∃ v ∈ pieces, Fits q v := by
    obtain ⟨⟨l,u⟩,v⟩ := rough_bounds f
    have w := f.width
    have m : q.mean-q.l ≤ 1 := by linarith only [u,f.start]
    rcases le_total (q.mean-q.c) 0.125 with a|l
    · refine ⟨⟨17500,7804371⟩,by simp [pieces],base_of f,by norm_num [pos],?_,m,
        le_rfl,?_,tick_nn _⟩
      · norm_num [pos]
        linarith only [l,w]
      norm_num [pos,tick]
      linarith only [v,pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 0.4375-0.125)
          (sub_le_sub_left a 0.4375) 2]
    rcases le_total (q.mean-q.c) 0.2 with a|l
    · refine ⟨⟨15000,11513860⟩,by simp [pieces],base_of f,by norm_num [pos],?_,m,
        le_rfl,?_,tick_nn _⟩
      · norm_num [pos]
        linarith only [l,w]
      norm_num [pos,tick]
      linarith only [v,pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 0.4375-0.2)
          (sub_le_sub_left a 0.4375) 2]
    rcases le_total (q.mean-q.c) 0.25 with a|l
    · refine ⟨⟨13500,13525211⟩,by simp [pieces],base_of f,by norm_num [pos],?_,m,
        le_rfl,?_,tick_nn _⟩
      · norm_num [pos]
        linarith only [l,w]
      norm_num [pos,tick]
      linarith only [v,pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 0.4375-0.25)
          (sub_le_sub_left a 0.4375) 2]
    rcases le_total (q.mean-q.c) 0.3 with a|l
    · refine ⟨⟨12500,15081968⟩,by simp [pieces],base_of f,by norm_num [pos],?_,m,
        le_rfl,?_,tick_nn _⟩
      · norm_num [pos]
        linarith only [l,w]
      norm_num [pos,tick]
      linarith only [v,pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 0.4375-0.3)
          (sub_le_sub_left a 0.4375) 2]
    rcases le_total (q.mean-q.c) 0.35 with a|l
    · refine ⟨⟨11500,16228749⟩,by simp [pieces],base_of f,by norm_num [pos],?_,m,
        le_rfl,?_,tick_nn _⟩
      · norm_num [pos]
        linarith only [l,w]
      norm_num [pos,tick]
      linarith only [v,pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 0.4375-0.35)
          (sub_le_sub_left a 0.4375) 2]
    rcases le_total (q.mean-q.c) 0.4 with a|l
    · refine ⟨⟨10500,16952934⟩,by simp [pieces],base_of f,by norm_num [pos],?_,m,
        le_rfl,?_,tick_nn _⟩
      · norm_num [pos]
        linarith only [l,w]
      norm_num [pos,tick]
      linarith only [v,pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 0.4375-0.4)
          (sub_le_sub_left a 0.4375) 2]
    refine ⟨⟨9500,17255466⟩,by simp [pieces],base_of f,by norm_num [pos],?_,m,
      le_rfl,?_,tick_nn _⟩
    · norm_num [pos]
      linarith only [l,w]
    norm_num [pos,tick]
    linarith only [v,sq_nonneg (0.4375-(q.mean-q.c))]

private def usable (p : Trial) (b : ℕ) : List Piece → List ℕ → Bool
    | [], [] => true
    | v::vs, s::ss => 0 < v.W && validTrial v.W ⟨p.d,b,s,p.last,p.levels⟩ &&
        100000000*b+v.E*s ≤ 100000000*p.base && usable p b vs ss
    | _, _ => false

private theorem usable_ok {p : Trial} {b : ℕ} {vs : List Piece} {ss : List ℕ}
        (fit : ∃ v ∈ vs, Fits q v) (h : usable p b vs ss = true) :
        Applicable q p := by
    obtain ⟨v,m,f⟩ := fit
    induction vs generalizing ss with
    | nil => simp at m
    | cons u vs ih =>
        cases ss with
        | nil => simp [usable] at h
        | cons s ss =>
            simp only [usable,Bool.and_eq_true,decide_eq_true_eq] at h
            rcases List.mem_cons.mp m with rfl|m
            · have j := trial_ok h.1.1.1 h.1.1.2 f
              obtain ⟨a,c,_,d,n,T,hn,ht,w⟩ := j
              have e : 0 < localMass q := Anchor.source_Ioo f.eligible.ordered
              refine ⟨_,_,_,f,a,c,by unfold localFee; positivity,d,n,T,hn,ht,?_⟩
              refine w.trans (add_le_add (mul_le_mul_of_nonneg_left ?_ e.le) le_rfl)
              have i := Nat.cast_le (α := ℝ) |>.mpr h.1.2
              push_cast at i
              simp only [localFee,tick]
              linarith only [i,Nat.cast_nonneg (α := ℝ) p.slope]
            exact ih h.2 m

private theorem early_offer (f : Initial q) (o : Offer) (b : ℕ) (ss : List ℕ)
        (h : usable o.trial b pieces ss = true) : ReadyBook q (fun _ => o) :=
    fun _ _ => usable_ok (rough_fit f) h

private def checkPiece (i : ℕ) (v : Piece) : Bool :=
    0 < v.W && v.W ≤ 20000 && 38600000 ≤ i+5000*v.W &&
        210000000000000 ≤ i^2 + 50*(2000000+23*v.W)*v.E

private theorem late_offer (f : SecondProjection.Fine q) (o : Offer) (v : Piece) (b s : ℕ)
        (test : checkPiece o.shift v = true) (h : usable o.trial b [v] [s] = true) :
        ReadyBook q (fun _ => o) := by
    intro j e
    simp only [checkPiece,Bool.and_eq_true,decide_eq_true_eq] at test
    obtain ⟨⟨⟨a,c⟩,w⟩,p⟩ := test
    have t := Nat.cast_le (α := ℝ) |>.mpr w
    have y := Nat.cast_le (α := ℝ) |>.mpr p
    have i := Nat.cast_le (α := ℝ) |>.mpr c
    push_cast at t y i
    change tick o.shift ≤ q.mean-q.c at e
    have z := pow_le_pow_left₀ (tick_nn _) e 2
    unfold tick at e z
    refine usable_ok (vs := [v]) ⟨v,by simp,base_of f,⟨?_,?_⟩,?_,?_,le_rfl,?_,tick_nn _⟩ h
    · unfold pos
      positivity
    · unfold pos
      linarith only [i]
    · unfold pos
      linarith only [e,t,f.width]
    · linarith only [f.start,f.moments.mean]
    unfold pos tick
    linarith only [y,z,f.moments.sq]

/- The two books below contain the trial displacements and estimator
thresholds in units of 1/20000, with charges in billionths. In the
strip tables, source and length cuts use 1/4000. The risk, displacement
and signal endpoints use 1/10^8. Each strip is checked independently
before joining adjacent intervals in Z and then in H. -/

private def earlyPrice0 : Offer :=
    ⟨⟨128750,15250625,0,94846840,
        [88746,84880,83034,81786,80828,80041,79367,78772,78236,77744,77286,76856,76448,
            76058,75681,75316,74959,74608,74263,73919,73577,73234,72888,72539,
            72182,71817,71442,71052,70645,70217,69761,69271,68738,68146,67476,
            66695,65744,64507,62681,58868]⟩,0⟩

private theorem earlyPrice0_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice0) :=
    early_offer f earlyPrice0 3690779
        [128553002,98442340,84547235,76646799,69670459,63498078,58026211] (by decide +kernel)

private def earlyPrice1 : Offer :=
    ⟨⟨131000,13210249,0,81815238,
        [89527,85733,83922,82697,81757,80985,80323,79740,79213,78730,78281,77859,77459,
            77075,76706,76347,75997,75653,75313,74977,74641,74304,73965,73621,
            73271,72913,72544,72162,71762,71342,70894,70413,69889,69308,68651,
            67883,66950,65735,63941,60196]⟩,0⟩

private theorem earlyPrice1_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice1) :=
    early_offer f earlyPrice1 3097915
        [113429281,86472976,74079831,67049163,60851640,55377663,50533029] (by decide +kernel)

private def earlyPrice2 : Offer :=
    ⟨⟨133750,11028794,0,67977265,
        [90499,86791,85020,83822,82903,82148,81501,80930,80416,79943,79504,79092,78700,
            78325,77964,77613,77270,76934,76602,76273,75944,75615,75283,74947,
            74605,74255,73894,73520,73129,72717,72280,71809,71297,70728,70085,
            69334,68421,67232,65477,61811]⟩,0⟩

private theorem earlyPrice2_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice2) :=
    early_offer f earlyPrice2 2488057
        [96828153,73409213,62691917,56628795,51295627,46595000,42443370] (by decide +kernel)

private def earlyPrice3 : Offer :=
    ⟨⟨136750,9002246,0,55214161,
        [91580,87960,86232,85062,84165,83428,82796,82239,81737,81276,80847,80444,80062,
            79696,79343,79000,78666,78337,78013,77691,77371,77049,76725,76397,
            76063,75721,75368,75003,74621,74219,73792,73332,72832,72276,71648,
            70915,70022,68861,67146,63563]⟩,0⟩

private theorem earlyPrice3_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice3) :=
    early_offer f earlyPrice3 1946218
        [80944982,60992647,51908191,46784528,42288385,38334703,34850713] (by decide +kernel)

private def earlyPrice4 : Offer :=
    ⟨⟨128750,10745783,0,129482477,
        [90832,86964,85117,83868,82909,82122,81447,80852,80315,79823,79365,78934,78526,
            78135,77758,77392,77035,76685,76338,75995,75652,75309,74963,74613,
            74256,73891,73515,73124,72717,72288,71832,71342,70807,70215,69544,
            68761,67809,66570,64742,60922]⟩,0⟩

private theorem earlyPrice4_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice4) :=
    early_offer f earlyPrice4 2456304
        [93668611,71135437,60809435,54962845,49816822,45278259,41267255] (by decide +kernel)

private def earlyPrice5 : Offer :=
    ⟨⟨130500,9624957,0,115449574,
        [91407,87596,85777,84546,83601,82825,82160,81574,81044,80559,80108,79684,79281,
            78896,78525,78164,77812,77467,77126,76787,76449,76111,75770,75424,
            75073,74713,74342,73958,73556,73133,72684,72200,71673,71090,70428,
            69657,68718,67497,65694,61927]⟩,0⟩

private theorem earlyPrice5_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice5) :=
    early_offer f earlyPrice5 2148061
        [85045578,64365979,54916323,49575065,44880048,40744627,37094548] (by decide +kernel)

private def earlyPrice6 : Offer :=
    ⟨⟨132500,8463053,0,101007591,
        [92076,88328,86538,85327,84398,83635,82981,82404,81884,81406,80963,80545,80149,
            79770,79405,79050,78704,78364,78029,77695,77363,77030,76695,76355,
            76009,75655,75290,74912,74517,74101,73659,73183,72664,72090,71439,
            70680,69757,68554,66780,63072]⟩,0⟩

private theorem earlyPrice6_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice6) :=
    early_offer f earlyPrice6 1837497
        [75937702,57246065,48732807,43930313,39715316,36008256,32741057] (by decide +kernel)

private def earlyPrice7 : Offer :=
    ⟨⟨134750,7297154,0,86628037,
        [92841,89161,87404,86215,85303,84554,83912,83345,82834,82366,81930,81520,81131,
            80759,80400,80052,79712,79378,79049,78721,78395,78068,77739,77405,
            77065,76718,76359,75988,75600,75191,74757,74289,73780,73216,72577,
            71831,70924,69743,67999,64356]⟩,0⟩

private theorem earlyPrice7_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice7) :=
    early_offer f earlyPrice7 1535785
        [66606810,49986756,42445194,38200373,34481283,31215925,28342801] (by decide +kernel)

private def earlyPrice8 : Offer :=
    ⟨⟨137250,6180395,0,72746812,
        [93707,90100,88378,87213,86318,85584,84954,84399,83898,83439,83011,82610,82229,
            81864,81512,81171,80837,80510,80187,79866,79546,79226,78903,78575,
            78242,77901,77550,77186,76805,76405,75979,75520,75021,74468,73841,
            73110,72220,71062,69351,65777]⟩,0⟩

private theorem earlyPrice8_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice8) :=
    early_offer f earlyPrice8 1252602
        [57317764,42798792,36238156,32554731,29333782,26511180,24032261] (by decide +kernel)

private def earlyPrice9 : Offer :=
    ⟨⟨140000,5127101,0,59739529,
        [94676,91147,89461,88321,87446,86727,86111,85567,85077,84627,84209,83816,83443,
            83086,82742,82407,82081,81761,81444,81130,80817,80504,80187,79867,
            79541,79207,78863,78507,78134,77742,77325,76876,76387,75845,75232,
            74516,73644,72510,70835,67334]⟩,0⟩

private theorem earlyPrice9_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice9) :=
    early_offer f earlyPrice9 995620
        [48326561,35882675,30285835,27152302,24418125,22027168,19931687] (by decide +kernel)

private def earlyPrice10 : Offer :=
    ⟨⟨143000,4156358,0,47911945,
        [95754,92305,90658,89544,88688,87986,87384,86852,86373,85934,85525,85141,84776,
            84427,84091,83764,83445,83132,82823,82516,82210,81903,81594,81281,
            80962,80636,80300,79951,79587,79203,78795,78357,77879,77349,76749,
            76049,75197,74088,72450,69026]⟩,0⟩

private theorem earlyPrice10_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice10) :=
    early_offer f earlyPrice10 769974
        [39858175,29411362,24736845,22127763,19856627,17875226,16142655] (by decide +kernel)

private def earlyPrice11 : Offer :=
    ⟨⟨146500,3228270,0,36755819,
        [97035,93676,92071,90986,90152,89468,88882,88364,87897,87469,87071,86697,86341,
            86001,85673,85355,85044,84739,84438,84139,83841,83542,83241,82936,
            82625,82307,81980,81640,81285,80911,80514,80087,79621,79104,78520,
            77837,77007,75926,74329,70991]⟩,0⟩

private theorem earlyPrice11_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice11) :=
    early_offer f earlyPrice11 565754
        [31569645,23124437,19368454,17279680,15466575,13889134,12513513] (by decide +kernel)

private def earlyPrice12 : Offer :=
    ⟨⟨132500,5965527,0,136132340,
        [94070,90320,88530,87319,86389,85625,84971,84394,83873,83395,82951,82534,82138,
            81758,81393,81038,80691,80351,80015,79682,79349,79016,78680,78341,
            77994,77640,77275,76896,76501,76084,75642,75165,74647,74071,73420,
            72660,71736,70532,68755,65042]⟩,0⟩

private theorem earlyPrice12_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice12) :=
    early_offer f earlyPrice12 1222836
        [55090833,41191139,34903698,31371390,28281037,25571541,23190797] (by decide +kernel)

private def earlyPrice13 : Offer :=
    ⟨⟨134250,5338348,0,120860153,
        [94636,90939,89175,87980,87064,86311,85666,85097,84584,84113,83675,83264,82873,
            82499,82138,81789,81447,81112,80780,80452,80124,79795,79464,79129,
            78788,78438,78078,77705,77315,76905,76468,75998,75487,74920,74277,
            73528,72616,71429,69677,66015]⟩,0⟩

private theorem earlyPrice13_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice13) :=
    early_offer f earlyPrice13 1065959
        [49798638,37106484,31381569,28170776,25365421,22908984,20753327] (by decide +kernel)

private def earlyPrice14 : Offer :=
    ⟨⟨136250,4689179,0,105223954,
        [95293,91656,89919,88744,87842,87102,86467,85907,85402,84938,84508,84103,83718,
            83350,82995,82651,82315,81985,81659,81335,81013,80689,80364,80034,
            79698,79354,79000,78632,78248,77844,77414,76952,76449,75890,75258,
            74521,73623,72454,70729,67123]⟩,0⟩

private theorem earlyPrice14_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice14) :=
    early_offer f earlyPrice14 908500
        [44242352,32835891,27707741,24837297,22333131,20143692,18225144] (by decide +kernel)

private def earlyPrice15 : Offer :=
    ⟨⟨138500,4038866,0,89745914,
        [96045,92473,90767,89613,88727,87999,87376,86825,86329,85874,85451,85053,84675,
            84314,83965,83627,83296,82972,82652,82334,82017,81699,81379,81055,
            80725,80387,80039,79678,79301,78904,78482,78028,77533,76984,76363,
            75638,74756,73607,71912,68367]⟩,0⟩

private theorem earlyPrice15_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice15) :=
    early_offer f earlyPrice15 756186
        [38588195,28510679,23996844,21475900,19280436,17364151,15687741] (by decide +kernel)

private def earlyPrice16 : Offer :=
    ⟨⟨140750,3466209,0,76282893,
        [96810,93300,91624,90490,89620,88905,88292,87751,87264,86816,86400,86009,85638,
            85283,84940,84608,84283,83965,83650,83338,83026,82714,82399,82081,
            81756,81424,81082,80727,80357,79966,79551,79105,78619,78079,77469,
            76756,75889,74760,73093,69608]⟩,0⟩

private theorem earlyPrice16_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice16) :=
    early_offer f earlyPrice16 626972
        [33527908,24659292,20701853,18496636,16579485,14908981,13450030] (by decide +kernel)

private def earlyPrice17 : Offer :=
    ⟨⟨143250,2912252,0,63426480,
        [97675,94232,92588,91475,90621,89920,89319,88788,88310,87871,87463,87079,86715,
            86367,86031,85704,85386,85073,84764,84458,84152,83846,83537,83225,
            82906,82580,82245,81897,81533,81150,80743,80305,79827,79298,78699,
            77999,77148,76040,74404,70983]⟩,0⟩

private theorem earlyPrice17_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice17) :=
    early_offer f earlyPrice17 506813
        [28551101,20891676,17488218,15596496,13955107,12527629,11283263] (by decide +kernel)

private def earlyPrice18 : Offer :=
    ⟨⟨146000,2392396,0,51521724,
        [98644,95271,93661,92571,91734,91047,90458,89938,89470,89040,88640,88264,87908,
            87566,87237,86917,86605,86299,85996,85696,85397,85097,84794,84488,
            84176,83857,83528,83187,82830,82455,82056,81627,81159,80641,80053,
            79368,78534,77448,75845,72492]⟩,0⟩

private theorem earlyPrice18_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice18) :=
    early_offer f earlyPrice18 398883
        [23797046,17314025,14446799,12857608,11481714,10287680,9248980] (by decide +kernel)

private def earlyPrice19 : Offer :=
    ⟨⟨136000,3432253,0,140598590,
        [97024,93379,91639,90461,89557,88814,88178,87617,87110,86646,86214,85808,85423,
            85054,84698,84353,84016,83685,83358,83034,82710,82386,82060,81729,
            81392,81047,80692,80324,79939,79534,79103,78639,78134,77575,76941,
            76201,75301,74129,72399,68782]⟩,0⟩

private theorem earlyPrice19_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice19) :=
    early_offer f earlyPrice19 630347
        [33024858,24335068,20451582,18285602,16401229,14758142,13322153] (by decide +kernel)

private def earlyPrice20 : Offer :=
    ⟨⟨137750,3062145,0,124341096,
        [97582,93988,92271,91110,90218,89486,88858,88305,87805,87347,86921,86521,86141,
            85777,85426,85086,84753,84427,84105,83785,83466,83146,82824,82498,
            82166,81826,81475,81112,80732,80333,79908,79451,78953,78400,77775,
            77045,76158,75002,73295,69726]⟩,0⟩

private theorem earlyPrice20_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice20) :=
    early_offer f earlyPrice20 547905
        [29736460,21836638,18316197,16356044,14652983,13169906,11875394] (by decide +kernel)

private def earlyPrice21 : Offer :=
    ⟨⟨139500,2725759,0,109736557,
        [98148,94603,92910,91765,90885,90163,89544,88998,88505,88054,87634,87239,86864,
            86505,86159,85823,85495,85173,84855,84540,84225,83910,83592,83270,
            82942,82607,82261,81903,81528,81134,80715,80264,79773,79228,78611,
            77891,77015,75875,74190,70669]⟩,0⟩

private theorem earlyPrice21_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice21) :=
    early_offer f earlyPrice21 475085
        [26711838,19547517,16363968,14594435,13059032,11723695,10559621] (by decide +kernel)

private def earlyPrice22 : Offer :=
    ⟨⟨141500,2379840,0,94891440,
        [98806,95315,93648,92521,91655,90944,90334,89797,89312,88867,88453,88064,87695,
            87341,87001,86670,86347,86030,85717,85406,85097,84786,84473,84156,
            83833,83503,83163,82810,82441,82053,81640,81196,80712,80175,79568,
            78859,77996,76873,75214,71745]⟩,0⟩

private theorem earlyPrice22_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice22) :=
    early_offer f earlyPrice22 402457
        [23562553,17173935,14344430,12774797,11414927,10234023,9206082] (by decide +kernel)

private def earlyPrice23 : Offer :=
    ⟨⟨143750,2035825,0,80316492,
        [99558,96127,94489,93380,92529,91830,91231,90702,90226,89788,89382,88999,88636,
            88289,87954,87629,87311,87000,86692,86387,86082,85777,85469,85157,
            84840,84515,84181,83834,83471,83089,82683,82247,81771,81244,80646,
            79949,79101,77996,76365,72954]⟩,0⟩

private theorem earlyPrice23_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice23) :=
    early_offer f earlyPrice23 332700
        [20387126,14791947,12323124,10956649,9774842,8750311,7859970] (by decide +kernel)

private def earlyPrice24 : Offer :=
    ⟨⟨146000,1735223,0,67747901,
        [100323,96950,95339,94249,93412,92724,92135,91616,91147,90717,90317,89941,89584,
            89242,88913,88593,88281,87975,87672,87372,87072,86772,86469,86163,
            85851,85532,85203,84861,84505,84129,83730,83301,82833,82314,81726,
            81041,80206,79120,77515,74160]⟩,0⟩

private theorem earlyPrice24_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice24) :=
    early_offer f earlyPrice24 273967
        [17572554,12691271,10545584,9360653,8337650,7452311,6684221] (by decide +kernel)

private def earlyPrice25 : Offer :=
    ⟨⟨148750,1420381,0,54772881,
        [101274,97969,96390,95322,94502,93828,93251,92742,92282,91861,91469,91100,90751,
            90416,90093,89780,89474,89174,88877,88583,88289,87995,87698,87398,
            87092,86779,86457,86122,85773,85405,85013,84592,84134,83625,83049,
            82377,81559,80494,78921,75632]⟩,0⟩

private theorem earlyPrice25_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice25) :=
    early_offer f earlyPrice25 214933
        [14579031,10469530,8671521,7681369,6828376,6091730,5453966] (by decide +kernel)

private def earlyPrice26 : Offer :=
    ⟨⟨141000,1790161,0,127248966,
        [100321,96816,95142,94010,93140,92426,91814,91274,90787,90341,89925,89535,89164,
            88809,88467,88135,87811,87492,87178,86866,86555,86243,85929,85610,
            85286,84954,84613,84258,83888,83498,83083,82637,82151,81612,81002,
            80290,79423,78295,76629,73145]⟩,0⟩

private theorem earlyPrice26_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice26) :=
    early_offer f earlyPrice26 288941
        [18002062,13038367,10851452,9642089,8596876,7691366,6904969] (by decide +kernel)

private def earlyPrice27 : Offer :=
    ⟨⟨142750,1589042,0,111914396,
        [100880,97422,95771,94653,93796,93091,92487,91955,91474,91033,90623,90238,89872,
            89522,89185,88857,88537,88223,87913,87605,87298,86990,86680,86366,
            86046,85719,85381,85031,84666,84281,83872,83432,82952,82421,81818,
            81116,80260,79147,77502,74064]⟩,0⟩

private theorem earlyPrice27_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice27) :=
    early_offer f earlyPrice27 249881
        [16114659,11630858,9661010,8573548,7634933,6822826,6118439] (by decide +kernel)

private def earlyPrice28 : Offer :=
    ⟨⟨144500,1407379,0,98220489,
        [101447,98036,96406,95303,94457,93762,93166,92640,92166,91731,91326,90946,90585,
            90239,89906,89583,89267,88957,88651,88347,88044,87740,87434,87124,
            86809,86486,86153,85808,85447,85067,84663,84229,83756,83231,82636,
            81943,81099,80000,78376,74982]⟩,0⟩

private theorem earlyPrice28_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice28) :=
    early_offer f earlyPrice28 215586
        [14391709,10350937,8580826,7605315,6764449,6037866,5408462] (by decide +kernel)

private def earlyPrice29 : Offer :=
    ⟨⟨146500,1221702,0,84393946,
        [102106,98745,97139,96053,95219,94534,93947,93429,92962,92534,92135,91761,91405,
            91064,90736,90418,90107,89801,89499,89200,88902,88602,88301,87995,
            87684,87366,87038,86698,86343,85968,85570,85142,84676,84159,83573,
            82890,82058,80975,79375,76030]⟩,0⟩

private theorem earlyPrice29_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice29) :=
    early_offer f earlyPrice29 181583
        [12611048,9033618,7471671,6612589,5873218,5235296,4683508] (by decide +kernel)

private def earlyPrice30 : Offer :=
    ⟨⟨148750,1038268,0,70923868,
        [102859,99553,97974,96906,96086,95412,94835,94325,93866,93444,93052,92683,92334,
            91999,91676,91363,91057,90756,90459,90165,89871,89577,89280,88980,
            88674,88361,88038,87704,87354,86986,86594,86174,85715,85206,84630,
            83957,83139,82074,80500,77208]⟩,0⟩

private theorem earlyPrice30_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice30) :=
    early_offer f earlyPrice30 149134
        [10830095,7722290,6370490,5628666,4991327,4442375,3968335] (by decide +kernel)

private def earlyPrice31 : Offer :=
    ⟨⟨151250,862892,0,58227481,
        [103710,100463,98913,97864,97058,96396,95829,95329,94878,94464,94079,93717,93373,
            93044,92727,92420,92119,91824,91533,91243,90955,90666,90374,90079,
            89779,89471,89155,88826,88483,88121,87736,87323,86872,86373,85807,
            85146,84342,83296,81750,78516]⟩,0⟩

private theorem earlyPrice31_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice31) :=
    early_offer f earlyPrice31 119291
        [9104316,6458304,5312226,4684887,4146961,3684521,3285935] (by decide +kernel)

private def earlyPrice32 : Offer :=
    ⟨⟨143750,1092206,0,131887079,
        [102762,99331,97692,96582,95731,95032,94432,93903,93426,92989,92582,92199,91836,
            91489,91154,90828,90511,90199,89891,89585,89280,88975,88667,88355,
            88038,87713,87378,87030,86668,86286,85879,85442,84966,84438,83840,
            83142,82293,81187,79554,76139]⟩,0⟩

private theorem earlyPrice32_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice32) :=
    early_offer f earlyPrice32 160793
        [11308681,8089490,6685599,5913986,5250251,4677884,4183051] (by decide +kernel)

private def earlyPrice33 : Offer :=
    ⟨⟨145500,967392,0,115664425,
        [103314,99928,98310,97215,96375,95685,95093,94571,94101,93669,93267,92890,92531,
            92188,91857,91536,91223,90915,90611,90309,90009,89707,89403,89095,
            88782,88461,88131,87788,87430,87053,86652,86220,85750,85229,84639,
            83950,83112,82020,80408,77037]⟩,0⟩

private theorem earlyPrice33_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice33) :=
    early_offer f earlyPrice33 138785
        [10095473,7196601,5935991,5244309,4650113,4138373,3696510] (by decide +kernel)

private def earlyPrice34 : Offer :=
    ⟨⟨147250,854862,0,101227108,
        [103874,100532,98935,97854,97025,96344,95760,95245,94780,94354,93957,93585,93231,
            92892,92566,92249,91939,91636,91336,91038,90741,90443,90143,89839,
            89530,89213,88887,88549,88195,87823,87427,87001,86537,86023,85440,
            84760,83932,82855,81263,77934]⟩,0⟩

private theorem earlyPrice34_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice34) :=
    early_offer f earlyPrice34 119492
        [8990958,6386820,5257622,4639108,4108472,3652066,3258482] (by decide +kernel)

private def earlyPrice35 : Offer :=
    ⟨⟨149000,753727,0,88405362,
        [104443,101143,99566,98500,97681,97008,96432,95923,95465,95044,94652,94284,93935,
            93601,93278,92966,92660,92360,92064,91770,91477,91183,90887,90587,
            90281,89969,89646,89312,88963,88596,88205,87784,87326,86818,86243,
            85572,84755,83691,82119,78832]⟩,0⟩

private theorem earlyPrice35_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice35) :=
    early_offer f earlyPrice35 102634
        [7988738,5654860,4645773,4094005,3621265,3215188,2865453] (by decide +kernel)

private def earlyPrice36 : Offer :=
    ⟨⟨151250,501629,0,89311929,
        [106356,103109,101558,100509,99703,99041,98474,97973,97522,97108,96723,96361,
            96017,95688,95371,95063,94762,94467,94176,93886,93598,93309,93017,
            92722,92421,92114,91797,91468,91124,90763,90378,89964,89513,89013,
            88447,87786,86982,85935,84387,81151]⟩,0⟩

private theorem earlyPrice36_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice36) :=
    early_offer f earlyPrice36 63502
        [5429530,3805209,3108620,2729582,2406054,2129170,1891561] (by decide +kernel)

private def earlyPrice37 : Offer :=
    ⟨⟨155500,364338,0,63369350,
        [107756,104605,103100,102082,101300,100658,100108,99622,99184,98782,98408,98057,
            97724,97404,97096,96798,96506,96219,95937,95656,95376,95095,94812,
            94526,94234,93935,93628,93309,92975,92624,92251,91849,91412,90926,
            90377,89735,88955,87938,86436,83294]⟩,0⟩

private theorem earlyPrice37_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice37) :=
    early_offer f earlyPrice37 43272
        [4013610,2788510,2266841,1984186,1743716,1538574,1363082] (by decide +kernel)

private def earlyPrice38 : Offer :=
    ⟨⟨148000,502726,0,136949980,
        [106449,103124,101536,100461,99636,98958,98378,97865,97403,96979,96584,96214,
            95862,95525,95200,94885,94577,94275,93976,93680,93384,93088,92790,
            92488,92180,91865,91540,91203,90852,90481,90087,89664,89202,88690,
            88110,87434,86610,85538,83954,80640]⟩,0⟩

private theorem earlyPrice38_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice38) :=
    early_offer f earlyPrice38 64312
        [5425738,3807704,3113061,2734836,2411838,2135271,1897819] (by decide +kernel)

private def earlyPrice39 : Offer :=
    ⟨⟨149500,451803,0,121952268,
        [106913,103624,102053,100991,100174,99504,98930,98423,97966,97546,97156,96789,
            96441,96108,95787,95475,95171,94872,94576,94283,93991,93698,93403,
            93104,92800,92488,92167,91834,91486,91119,90730,90311,89854,89348,
            88774,88105,87290,86229,84662,81385]⟩,0⟩

private theorem earlyPrice39_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice39) :=
    early_offer f earlyPrice39 56548
        [4906154,3432855,2801879,2458818,2166178,1915880,1701210] (by decide +kernel)

private def earlyPrice40 : Offer :=
    ⟨⟨156250,226921,0,81671000,
        [109940,106805,105308,104295,103517,102878,102331,101847,101412,101012,100640,
            100290,99958,99641,99335,99037,98747,98462,98180,97901,97622,97343,
            97062,96777,96486,96189,95883,95566,95234,94884,94513,94113,93678,
            93195,92648,92010,91233,90221,88726,85599]⟩,0⟩

private theorem earlyPrice40_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice40) :=
    early_offer f earlyPrice40 24963
        [2551625,1754035,1417344,1235861,1082079,951403,840040] (by decide +kernel)

private def earlyPrice41 : Offer :=
    ⟨⟨158500,190729,0,67751290,
        [110672,107586,106112,105114,104348,103719,103180,102704,102275,101882,101515,
            101171,100845,100532,100230,99937,99652,99371,99094,98819,98544,98269,
            97992,97712,97426,97133,96832,96519,96192,95848,95482,95089,94660,
            94185,93646,93018,92253,91256,89784,86705]⟩,0⟩

private theorem earlyPrice41_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice41) :=
    early_offer f earlyPrice41 20292
        [2163317,1480270,1193009,1038516,907831,796969,702647] (by decide +kernel)

private def earlyPrice42 : Offer :=
    ⟨⟨155750,202518,0,95125959,
        [110476,107331,105829,104812,104031,103390,102841,102356,101918,101517,101144,
            100793,100460,100141,99834,99536,99244,98958,98676,98395,98116,97836,
            97553,97267,96976,96678,96370,96052,95719,95368,94995,94594,94157,
            93673,93124,92483,91704,90688,89188,86050]⟩,0⟩

private theorem earlyPrice42_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice42) :=
    early_offer f earlyPrice42 21919
        [2286970,1568528,1265814,1102826,964835,847675,747913] (by decide +kernel)

private def earlyPrice43 : Offer :=
    ⟨⟨159500,151699,0,69672007,
        [111681,108617,107152,106162,105401,104776,104240,103768,103342,102951,102587,
            102245,101920,101610,101310,101020,100736,100457,100182,99908,99636,
            99363,99087,98809,98525,98234,97935,97624,97300,96958,96594,96204,
            95778,95305,94770,94146,93386,92396,90934,87875]⟩,0⟩

private theorem earlyPrice43_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice43) :=
    early_offer f earlyPrice43 15536
        [1737484,1182598,950243,825602,720377,631287,555634] (by decide +kernel)

private def earlyPrice44 : Offer :=
    ⟨⟨156000,152878,0,112507985,
        [111748,108608,107108,106093,105314,104674,104125,103641,103204,102804,102431,
            102081,101748,101430,101123,100825,100535,100249,99967,99687,99408,
            99128,98846,98561,98270,97972,97665,97347,97015,96665,96292,95892,
            95456,94972,94424,93784,93006,91992,90494,87361]⟩,0⟩

private theorem earlyPrice44_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice44) :=
    early_offer f earlyPrice44 15832
        [1746178,1190264,957206,832099,726424,636905,560847] (by decide +kernel)

private def earlyPrice45 : Offer :=
    ⟨⟨160000,112750,0,80728823,
        [113005,109950,108491,107503,106745,106122,105588,105117,104693,104303,103940,
            103600,103276,102967,102668,102378,102095,101817,101543,101271,100999,
            100727,100452,100174,99892,99602,99303,98994,98670,98330,97968,97578,
            97153,96683,96149,95527,94770,93783,92326,89276]⟩,0⟩

private theorem earlyPrice45_ok (f : Initial q) : ReadyBook q (fun _ => earlyPrice45) :=
    early_offer f earlyPrice45 10992
        [1303847,881620,705761,611727,532538,465654,408990] (by decide +kernel)

private def earlyBook : ℕ → Offer :=
    (branch 23
        (branch 11
            (branch 5
                (branch 2
                    (branch 1 (fun _ => earlyPrice0) (fun _ => earlyPrice1))
                    (branch 3
                        (fun _ => earlyPrice2)
                        (branch 4 (fun _ => earlyPrice3) (fun _ => earlyPrice4))))
                (branch 8
                    (branch 6
                        (fun _ => earlyPrice5)
                        (branch 7 (fun _ => earlyPrice6) (fun _ => earlyPrice7)))
                    (branch 9
                        (fun _ => earlyPrice8)
                        (branch 10 (fun _ => earlyPrice9) (fun _ => earlyPrice10)))))
            (branch 17
                (branch 14
                    (branch 12
                        (fun _ => earlyPrice11)
                        (branch 13 (fun _ => earlyPrice12) (fun _ => earlyPrice13)))
                    (branch 15
                        (fun _ => earlyPrice14)
                        (branch 16 (fun _ => earlyPrice15) (fun _ => earlyPrice16))))
                (branch 20
                    (branch 18
                        (fun _ => earlyPrice17)
                        (branch 19 (fun _ => earlyPrice18) (fun _ => earlyPrice19)))
                    (branch 21
                        (fun _ => earlyPrice20)
                        (branch 22 (fun _ => earlyPrice21) (fun _ => earlyPrice22))))))
        (branch 34
            (branch 28
                (branch 25
                    (branch 24 (fun _ => earlyPrice23) (fun _ => earlyPrice24))
                    (branch 26
                        (fun _ => earlyPrice25)
                        (branch 27 (fun _ => earlyPrice26) (fun _ => earlyPrice27))))
                (branch 31
                    (branch 29
                        (fun _ => earlyPrice28)
                        (branch 30 (fun _ => earlyPrice29) (fun _ => earlyPrice30)))
                    (branch 32
                        (fun _ => earlyPrice31)
                        (branch 33 (fun _ => earlyPrice32) (fun _ => earlyPrice33)))))
            (branch 40
                (branch 37
                    (branch 35
                        (fun _ => earlyPrice34)
                        (branch 36 (fun _ => earlyPrice35) (fun _ => earlyPrice36)))
                    (branch 38
                        (fun _ => earlyPrice37)
                        (branch 39 (fun _ => earlyPrice38) (fun _ => earlyPrice39))))
                (branch 43
                    (branch 41
                        (fun _ => earlyPrice40)
                        (branch 42 (fun _ => earlyPrice41) (fun _ => earlyPrice42)))
                    (branch 44
                        (fun _ => earlyPrice43)
                        (branch 45 (fun _ => earlyPrice44) (fun _ => earlyPrice45)))))))

private theorem earlyBook_ok (f : Initial q) : ReadyBook q earlyBook :=
    (branch_ok 23
        (branch_ok 11
            (branch_ok 5
                (branch_ok 2
                    (branch_ok 1 (earlyPrice0_ok f) (earlyPrice1_ok f))
                    (branch_ok 3
                        (earlyPrice2_ok f)
                        (branch_ok 4 (earlyPrice3_ok f) (earlyPrice4_ok f))))
                (branch_ok 8
                    (branch_ok 6
                        (earlyPrice5_ok f)
                        (branch_ok 7 (earlyPrice6_ok f) (earlyPrice7_ok f)))
                    (branch_ok 9
                        (earlyPrice8_ok f)
                        (branch_ok 10 (earlyPrice9_ok f) (earlyPrice10_ok f)))))
            (branch_ok 17
                (branch_ok 14
                    (branch_ok 12
                        (earlyPrice11_ok f)
                        (branch_ok 13 (earlyPrice12_ok f) (earlyPrice13_ok f)))
                    (branch_ok 15
                        (earlyPrice14_ok f)
                        (branch_ok 16 (earlyPrice15_ok f) (earlyPrice16_ok f))))
                (branch_ok 20
                    (branch_ok 18
                        (earlyPrice17_ok f)
                        (branch_ok 19 (earlyPrice18_ok f) (earlyPrice19_ok f)))
                    (branch_ok 21
                        (earlyPrice20_ok f)
                        (branch_ok 22 (earlyPrice21_ok f) (earlyPrice22_ok f))))))
        (branch_ok 34
            (branch_ok 28
                (branch_ok 25
                    (branch_ok 24 (earlyPrice23_ok f) (earlyPrice24_ok f))
                    (branch_ok 26
                        (earlyPrice25_ok f)
                        (branch_ok 27 (earlyPrice26_ok f) (earlyPrice27_ok f))))
                (branch_ok 31
                    (branch_ok 29
                        (earlyPrice28_ok f)
                        (branch_ok 30 (earlyPrice29_ok f) (earlyPrice30_ok f)))
                    (branch_ok 32
                        (earlyPrice31_ok f)
                        (branch_ok 33 (earlyPrice32_ok f) (earlyPrice33_ok f)))))
            (branch_ok 40
                (branch_ok 37
                    (branch_ok 35
                        (earlyPrice34_ok f)
                        (branch_ok 36 (earlyPrice35_ok f) (earlyPrice36_ok f)))
                    (branch_ok 38
                        (earlyPrice37_ok f)
                        (branch_ok 39 (earlyPrice38_ok f) (earlyPrice39_ok f))))
                (branch_ok 43
                    (branch_ok 41
                        (earlyPrice40_ok f)
                        (branch_ok 42 (earlyPrice41_ok f) (earlyPrice42_ok f)))
                    (branch_ok 44
                        (earlyPrice43_ok f)
                        (branch_ok 45 (earlyPrice44_ok f) (earlyPrice45_ok f)))))))

private def iniStrip0 : Strip :=
    ⟨277750000,8640,9331,
        ⟨260493824,9529687,563875000,555500000,555500000,⟨500000,6,0,39554995,22220,32974⟩,
            [⟨137500000,33290398,23960313,false⟩]⟩,
        429493824,
        [⟨493750000,8640,9331,169000000,149577404,23502824,3982487,
            ⟨164732823,238000000,5788820,314374200,203517860,363014747,67415000,
                2319048350,765361895,3771837855,196236426⟩,
            [(57627,0),(77331,6)]⟩]⟩

private theorem iniStrip0_ok :
        stripTest coarse earlyBook 5700000 iniStrip0 = true := by
    decide +kernel

private theorem iniBand0 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 5700000 9529687 :=
    band_ok s
        (strip_ok (t := iniStrip0) v s iniStrip0_ok)
        (by decide +kernel)

private def iniStrip1 : Strip :=
    ⟨268318831,8640,10094,
        ⟨241418335,13359375,544000000,516425000,516425000,⟨550000,6,0,37839320,20657,31416⟩,
            [⟨137500000,29502624,20130625,false⟩]⟩,
        410418335,
        [⟨452084167,8640,10094,169000000,138611458,32574525,8321643,
            ⟨152655790,218000000,8792295,263758200,205487727,304114455,61815000,
                1397936062,780587980,2092918404,185549221⟩,
            [(78094,0)]⟩,
         ⟨493750000,8640,10094,183765336,71927814,16238060,5641473,
            ⟨79215654,250000000,4013630,346875000,226650959,329748047,70775000,
                3209659662,964567464,2704441381,202941993⟩,
            [(44262,0),(78094,0)]⟩]⟩

private theorem iniStrip1_ok :
        stripTest coarse earlyBook 9529687 iniStrip1 = true := by
    decide +kernel

private theorem iniBand1 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 9529687 13359375 :=
    band_ok s
        (strip_ok (t := iniStrip1) v s iniStrip1_ok)
        (by decide +kernel)

private def iniStrip2 : Strip :=
    ⟨258623418,8640,10922,
        ⟨220700237,17189062,528750000,478225000,478225000,⟨625000,6,0,36322183,19129,29978⟩,
            [⟨137500000,25649769,16300938,false⟩]⟩,
        389700237,
        [⟨441725118,8640,10721,169000000,96620242,29456043,4695887,
            ⟨106409958,219000000,8159980,266183550,161719069,275315954,62095000,
                1432255404,503891455,1569213357,186069487⟩,
            [(78721,0)]⟩,
         ⟨467737559,8640,10922,183101700,66840371,19767352,9107565,
            ⟨73612743,238000000,5169178,314374200,230346777,292925371,67415000,
                2319048350,1000883067,1871365947,196236426⟩,
            [(65078,0),(78922,13)]⟩,
         ⟨480743779,8640,10922,209114141,53843427,15746021,10571764,
            ⟨59298928,248000000,4006449,341347200,267979502,300641650,70215000,
                3037050783,1458210396,2021483014,201808694⟩,
            [(46442,0),(78922,0)]⟩,
         ⟨487246889,8884,10922,222120361,48086918,13977005,11197657,
            ⟨52959160,253000000,3509089,355249950,287863121,304537408,71615000,
                3490044222,1778990587,2101789211,204653885⟩,
            [(42200,1),(60058,0),(78922,6)]⟩,
         ⟨493750000,9144,10922,228623471,42803920,12361735,10170885,
            ⟨47140880,258000000,3062929,369430200,291675456,308458247,73015000,
                4021749099,1848121037,2185833843,207539190⟩,
            [(38802,1),(39271,1),(40712,1),(45679,1),(73122,1),(78922,21)]⟩]⟩

private theorem iniStrip2_ok :
        stripTest coarse earlyBook 13359375 iniStrip2 = true := by
    decide +kernel

private theorem iniBand2 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 13359375 17189062 :=
    band_ok s
        (strip_ok (t := iniStrip2) v s iniStrip2_ok)
        (by decide +kernel)

private def iniStrip3 : Strip :=
    ⟨223376054,8640,11838,
        ⟨197824101,21018750,520350000,442825000,442825000,⟨750000,6,0,34985620,17713,28726⟩,
            [⟨137500000,21711413,12471250,false⟩]⟩,
        366824101,
        [⟨430287050,8640,11179,169000000,76667165,28442040,2114348,
            ⟨84435203,217000000,8107115,261343950,124582300,252477080,61535000,
                1364590533,347579421,1248803268,185030410⟩,
            [(79179,0)]⟩,
         ⟨462018525,8640,11838,206910996,47954949,17410500,6622144,
            ⟨52813820,241000000,4619798,322349550,198854210,271112996,68255000,
                2511575907,730487622,1504626760,197891755⟩,
            [(72603,0),(79838,21)]⟩,
         ⟨493750000,9545,11838,238642471,27764415,9780659,4500575,
            ⟨30577549,265000000,2428678,389748750,215430461,290412422,74975000,
                4927848126,862189252,1824925433,211647084⟩,
            [(45243,2),(73312,1),(79838,22)]⟩]⟩

private theorem iniStrip3_ok :
        stripTest coarse earlyBook 17189062 iniStrip3 = true := by
    decide +kernel

private def iniStrip4 : Strip :=
    ⟨248928008,8751,10815,
        ⟨223376054,21018750,520725000,470900000,470900000,⟨700000,32143,0,35033258,18836,29764⟩,
            [⟨137500000,22723782,12471250,false⟩]⟩,
        395151054,
        [⟨444450527,8751,10723,171775000,62331517,23004766,4340397,
            ⟨68647045,228000000,6347180,288511200,155064086,260022111,64615000,
                1790557291,471449055,1346671534,190818018⟩,
            [(77668,0),(78723,32)]⟩,
         ⟨469100263,8751,10815,195522519,43133465,15499408,7449743,
            ⟨47503815,246000000,4050062,335863800,218573495,276244187,69655000,
                2875000670,889718514,1583847126,200681724⟩,
            [(53216,0),(78815,5)]⟩,
         ⟨481425131,8806,10815,220172255,35279741,12482809,8604254,
            ⟨38854340,255000000,3178045,360888750,254406021,284539287,72175000,
                3692495096,1273125776,1720831798,205803162⟩,
            [(42421,1),(58697,0),(78815,6)]⟩,
         ⟨487587565,9299,10815,232497123,31347349,11068506,8924428,
            ⟨34523512,260000000,2782756,375180000,272111442,287468354,73575000,
                4259768888,1519724894,1771981563,208704670⟩,
            [(41735,1),(51653,1),(78815,6)]⟩,
         ⟨493750000,9546,10815,238659557,27764415,9780659,8029001,
            ⟨30577549,265000000,2428678,389748750,274975994,290412422,74975000,
                4927848126,1563887717,1824925433,211647084⟩,
            [(39297,1),(39924,1),(41556,1),(46311,1),(66766,1),(78815,14)]⟩]⟩

private theorem iniStrip4_ok :
        stripTest coarse earlyBook 17189062 iniStrip4 = true := by
    decide +kernel

private theorem iniBand3 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 17189062 21018750 :=
    band_ok s
        (joinZ
            (strip_ok (t := iniStrip3) v s iniStrip3_ok)
            (strip_ok (t := iniStrip4) v s iniStrip4_ok))
        (by decide +kernel)

private def iniStrip5 : Strip :=
    ⟨190302112,8640,14096,
        ⟨141371629,28678125,497550000,356375000,356375000,⟨1175000,88734,0,31340455,14255,25556⟩,
            [⟨9375000,11284216,4811875,false⟩,⟨15625000,11802372,4811875,false⟩,
                ⟨18750000,12127753,4811875,false⟩,
                ⟨21875000,12283952,4811875,false⟩,
                ⟨25000000,12435613,4811875,false⟩,
                ⟨28125000,12582577,4811875,false⟩,
                ⟨31250000,12724685,4811875,false⟩,
                ⟨37500000,12861781,4811875,false⟩,
                ⟨59375000,13120300,4811875,false⟩,
                ⟨137500000,13410758,4811875,false⟩]⟩,
        310371629,
        [⟨356216221,8640,10474,169000000,98660917,48487981,0,
            ⟨108657397,175000000,16948229,169968750,101706403,182258220,49775000,
                547223706,276506469,618781602,164501582⟩,
            [(78474,0)]⟩,
         ⟨402060814,8640,12308,169000000,65645533,31511415,3645906,
            ⟨72296842,206000000,9653586,235519800,125235268,213341128,58455000,
                1054021562,349856429,844362130,179418343⟩,
            [(80308,0)]⟩,
         ⟨447905407,8640,14096,211758702,36004720,16696102,3810281,
            ⟨39652775,239000000,4583051,317021550,147568002,242210154,67695000,
                2381261543,437400918,1126951780,196786658⟩,
            [(61798,0),(82096,7)]⟩,
         ⟨493750000,10304,14096,257603295,16475753,7314792,2450539,
            ⟨18145102,273000000,1820993,413635950,169785053,270454622,77215000,
                6257460346,546219395,1494753227,216441475⟩,
            [(43374,2),(55610,2),(82096,8)]⟩]⟩

private theorem iniStrip5_ok :
        stripTest coarse earlyBook 21018750 iniStrip5 = true := by
    decide +kernel

private def iniStrip6 : Strip :=
    ⟨214767353,8640,12138,
        ⟨190302112,28678125,498675000,412825000,412825000,⟨1000000,227994,0,31409507,16513,27559⟩,
            [⟨15625000,11284216,4811875,false⟩,⟨21875000,12435242,4811875,false⟩,
                ⟨25000000,12864564,4811875,false⟩,
                ⟨28125000,13071711,4811875,false⟩,
                ⟨31250000,13273566,4811875,false⟩,
                ⟨34375000,13469914,4811875,false⟩,
                ⟨37500000,13660544,4811875,false⟩,
                ⟨40625000,13845242,4811875,false⟩,
                ⟨43750000,14023795,4811875,false⟩,
                ⟨46875000,14195990,4811875,false⟩,
                ⟨53125000,14361615,4811875,false⟩,
                ⟨65625000,14672302,4811875,false⟩,
                ⟨112500000,15205459,4811875,false⟩,
                ⟨137500000,15349385,4811875,false⟩]⟩,
        359302112,
        [⟨426526056,8640,11329,169000000,49269508,23127303,1187969,
            ⟨54261572,223000000,6669779,275995950,103109375,229896848,63215000,
                1579920307,280413118,996389920,188165179⟩,
            [(49393,0),(79329,4)]⟩,
         ⟨460138028,8640,12138,211758703,29739577,13645086,4939745,
            ⟨32752838,248000000,3645245,341347200,176887118,249764114,70215000,
                3037050783,586422997,1215379104,201808694⟩,
            [(55263,0),(80138,6)]⟩,
         ⟨493750000,9814,12138,245370675,16475753,7314792,3285385,
            ⟨18145102,273000000,1820993,413635950,194364561,270454622,77215000,
                6257460346,698416617,1494753227,216441475⟩,
            [(42112,2),(51323,2),(80138,7)]⟩]⟩

private theorem iniStrip6_ok :
        stripTest coarse earlyBook 21018750 iniStrip6 = true := by
    decide +kernel

private def iniStrip7 : Strip :=
    ⟨226999974,9266,11160,
        ⟨214767353,28678125,500900000,442275000,442275000,⟨925000,315700,0,31574214,17691,28626⟩,
            [⟨18750000,11284216,4811875,false⟩,⟨28125000,12836528,4811875,false⟩,
                ⟨31250000,13548006,4811875,false⟩,
                ⟨34375000,13773981,4811875,false⟩,
                ⟨37500000,13993963,4811875,false⟩,
                ⟨40625000,14207712,4811875,false⟩,
                ⟨43750000,14414989,4811875,false⟩,
                ⟨46875000,14615551,4811875,false⟩,
                ⟨50000000,14809160,4811875,false⟩,
                ⟨56250000,14995575,4811875,false⟩,
                ⟨65625000,15345861,4811875,false⟩,
                ⟨87500000,15811326,4811875,false⟩,
                ⟨137500000,16318699,4811875,false⟩]⟩,
        399417353,
        [⟨446583676,9266,11153,184650000,36756768,17057701,3678425,
            ⟨40481022,238000000,4696251,314374200,144608369,241464682,67415000,
                2319048350,424645149,1118581906,196236426⟩,
            [(62723,0),(79153,13)]⟩,
         ⟨470166838,9266,11160,219583702,25463006,11519014,5783206,
            ⟨28042958,255000000,3010954,360888750,203708893,256947064,72175000,
                3692495096,766825386,1305890975,205803162⟩,
            [(51417,1),(79160,6)]⟩,
         ⟨493750000,9726,11160,243166864,16475753,7314792,4123005,
            ⟨18145102,273000000,1820993,413635950,215754930,270454622,77215000,
                6257460346,864991333,1494753227,216441475⟩,
            [(40572,2),(44423,2),(55321,2),(79160,7)]⟩]⟩

private theorem iniStrip7_ok :
        stripTest coarse earlyBook 21018750 iniStrip7 = true := by
    decide +kernel

private def iniStrip8 : Strip :=
    ⟨239232595,9722,10671,
        ⟨226999974,28678125,501575000,457000000,457000000,⟨900000,337159,0,31562842,18280,29142⟩,
            [⟨18750000,11284216,4811875,false⟩,⟨28125000,12928624,4811875,false⟩,
                ⟨31250000,13685226,4811875,false⟩,
                ⟨34375000,13926014,4811875,false⟩,
                ⟨37500000,14160673,4811875,false⟩,
                ⟨40625000,14388948,4811875,false⟩,
                ⟨43750000,14610586,4811875,false⟩,
                ⟨46875000,14825332,4811875,false⟩,
                ⟨50000000,15032933,4811875,false⟩,
                ⟨56250000,15233134,4811875,false⟩,
                ⟨65625000,15610323,4811875,false⟩,
                ⟨87500000,16114260,4811875,false⟩,
                ⟨137500000,16803355,4811875,false⟩]⟩,
        423049974,
        [⟨458399987,9722,10671,196050000,30361783,13997267,4727381,
            ⟨33438087,247000000,3753933,338599950,172014444,248029248,69935000,
                2954751071,558533516,1194475752,201244420⟩,
            [(61733,0),(78671,13)]⟩,
         ⟨476074993,9722,10671,219167392,22630916,10252643,5990391,
            ⟨24923916,260000000,2647139,375180000,218462180,259120635,73575000,
                4259768888,888728675,1334586168,208704670⟩,
            [(47409,1),(78671,5)]⟩,
         ⟨484912496,9722,10671,236842398,19107262,8622818,6341836,
            ⟨21043239,267000000,2186061,395653950,242603558,263546501,75535000,
                5227611111,1131393985,1394979776,212835632⟩,
            [(43269,1),(54080,1),(78671,6)]⟩,
         ⟨489331248,9827,10671,245679901,17755546,7948438,6619470,
            ⟨19554566,270000000,1996741,404595000,256339965,266989390,76375000,
                5716546746,1297986941,1443843720,214630981⟩,
            [(41302,1),(46252,1),(60647,6),(78671,14)]⟩,
         ⟨493750000,10003,10671,250098653,16475753,7314792,6258916,
            ⟨18145102,273000000,1820993,413635950,259735610,270454622,77215000,
                6257460346,1342818828,1494753227,216441475⟩,
            [(39565,2),(39726,2),(40149,2),(41293,2),(44598,2),(52480,2),(78671,6)]⟩]⟩

private theorem iniStrip8_ok :
        stripTest coarse earlyBook 21018750 iniStrip8 = true := by
    decide +kernel

private theorem iniBand4 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 21018750 28678125 :=
    band_ok s
        (joinZ
            (joinZ
                (strip_ok (t := iniStrip5) v s iniStrip5_ok)
                (strip_ok (t := iniStrip6) v s iniStrip6_ok))
            (joinZ
                (strip_ok (t := iniStrip7) v s iniStrip7_ok)
                (strip_ok (t := iniStrip8) v s iniStrip8_ok)))
        (by decide +kernel)

private def iniStrip9 : Strip :=
    ⟨135595387,8640,16128,
        ⟨51349001,32507812,490550000,275000000,275000000,⟨150000,8323336,0,30095665,11000,21675⟩,
            [⟨134375000,5486836,982188,false⟩,⟨137500000,6812057,982188,false⟩]⟩,
        220349001,
        [⟨254524125,8640,10008,169000000,71014096,38678412,0,
            ⟨78209356,140000000,23292730,108780000,35830589,72792553,39975000,
                296773787,143090326,207078038,149145179⟩,
            [(43421,0),(78008,0)]⟩,
         ⟨288699250,8640,11375,169000000,91999828,51119250,0,
            ⟨101321396,142000000,23898455,111910200,70272317,119439719,40535000,
                306210320,201924398,330156696,149982735⟩,
            [(79375,0)]⟩,
         ⟨357049500,8640,14109,169000000,70198105,37417938,0,
            ⟨77310688,182000000,14157187,183838200,63185252,170064918,51735000,
                628635870,188109212,547750213,167757618⟩,
            [(68780,0),(82109,12)]⟩,
         ⟨425399750,8858,16128,221454113,34229833,19114234,864241,
            ⟨37698053,229000000,5539622,291047550,91001544,214079383,64895000,
                1836552931,248436090,850618742,191353057⟩,
            [(49560,0),(84128,5)]⟩,
         ⟨459574875,11592,16128,289804363,20344941,11088971,3969234,
            ⟨22406322,254000000,2972236,358063800,163047203,234548713,71895000,
                3589643548,510628447,1043835633,205227719⟩,
            [(80024,2),(84128,36)]⟩,
         ⟨493750000,12959,16128,323979488,10779192,5738568,2507271,
            ⟨11871356,280000000,1431856,435120000,178971604,253574297,79175000,
                7757149291,598775195,1262580797,220725575⟩,
            [(53402,9),(84128,16)]⟩]⟩

private theorem iniStrip9_ok :
        stripTest coarse earlyBook 28678125 iniStrip9 = true := by
    decide +kernel

private def iniStrip10 : Strip :=
    ⟨177718580,8640,14327,
        ⟨135595387,32507812,466900000,335600000,335600000,⟨1500000,930358,0,26353643,13424,24099⟩,
            [⟨40625000,5486836,982188,false⟩,⟨71875000,7593065,982188,false⟩,
                ⟨134375000,8919606,982188,false⟩,
                ⟨137500000,10149901,982188,false⟩]⟩,
        304595387,
        [⟨351884040,8640,10532,169000000,72342601,41579367,0,
            ⟨79672468,179000000,14897928,177827550,87546817,165883347,50895000,
                591963920,239999864,525317928,166354356⟩,
            [(78532,0)]⟩,
         ⟨399172693,8640,12424,174165460,47889938,27077165,2908962,
            ⟨52742222,210000000,8373409,244755000,111727499,198614009,59575000,
                1155999003,305651382,728735089,181439123⟩,
            [(80424,0)]⟩,
         ⟨446461346,8858,14315,221454113,25352798,13904351,3087846,
            ⟨27921583,244000000,3836750,330424800,133636034,227497812,69095000,
                2722805840,380516876,972770617,199561047⟩,
            [(57314,0),(82315,7)]⟩,
         ⟨493750000,10749,14327,268742766,10779192,5738568,1832534,
            ⟨11871356,280000000,1431856,435120000,153787058,253574297,79175000,
                7757149291,465466797,1262580797,220725575⟩,
            [(41211,2),(43785,2),(51937,2),(82327,7)]⟩]⟩

private theorem iniStrip10_ok :
        stripTest coarse earlyBook 28678125 iniStrip10 = true := by
    decide +kernel

private def iniStrip11 : Strip :=
    ⟨219841773,9656,12642,
        ⟨177718580,32507812,484400000,395225000,395225000,⟨1300000,666178,0,27809973,15809,26484⟩,
            [⟨25000000,5486836,982188,false⟩,⟨34375000,7239957,982188,false⟩,
                ⟨40625000,7864508,982188,false⟩,
                ⟨43750000,8266606,982188,false⟩,
                ⟨46875000,8462778,982188,false⟩,
                ⟨50000000,8655433,982188,false⟩,
                ⟨53125000,8844372,982188,false⟩,
                ⟨56250000,9029398,982188,false⟩,
                ⟨59375000,9210310,982188,false⟩,
                ⟨65625000,9386910,982188,false⟩,
                ⟨71875000,9726378,982188,false⟩,
                ⟨84375000,10046211,982188,false⟩,
                ⟨115625000,10620611,982188,false⟩,
                ⟨137500000,11601644,982188,false⟩]⟩,
        372118580,
        [⟨432934290,9656,12089,194400000,31130493,17213517,1817134,
            ⟨34284683,234000000,4899883,303895800,105875919,219640428,66295000,
                2088347133,288279178,899262036,194050840⟩,
            [(52156,0),(80089,4)]⟩,
         ⟨463342145,9656,12642,213092517,18988501,10343083,4150450,
            ⟨20912446,257000000,2749847,366571950,171788453,236302799,72735000,
                3908424718,557272705,1062306936,206958893⟩,
            [(51879,1),(80642,6)]⟩,
         ⟨478546072,9740,12642,243500372,14628883,7840555,4929042,
            ⟨16111104,268000000,2017937,398623200,211779973,246029549,75815000,
                5385159380,831282689,1170827071,213432407⟩,
            [(42620,1),(53750,1),(80642,6)]⟩,
         ⟨486148036,10348,12642,258704299,12587095,6725001,5126385,
            ⟨13862439,274000000,1703967,416671800,232206981,249787680,77495000,
                6450340417,1019675784,1215665554,217048361⟩,
            [(42390,2),(49762,2),(80642,6)]⟩,
         ⟨493750000,10652,12642,266306263,10779192,5738568,4489195,
            ⟨11871356,280000000,1431856,435120000,235858421,253574297,79175000,
                7757149291,1057596750,1262580797,220725575⟩,
            [(40473,2),(41202,2),(42921,2),(47384,2),(64285,7),(80642,15)]⟩]⟩

private theorem iniStrip11_ok :
        stripTest coarse earlyBook 28678125 iniStrip11 = true := by
    decide +kernel

private theorem iniBand5 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 28678125 32507812 :=
    band_ok s
        (joinZ
            (strip_ok (t := iniStrip9) v s iniStrip9_ok)
            (joinZ
                (strip_ok (t := iniStrip10) v s iniStrip10_ok)
                (strip_ok (t := iniStrip11) v s iniStrip11_ok)))
        (by decide +kernel)

private def iniStrip12 : Strip :=
    ⟨52536590,8640,15738,
        ⟨0,36337500,301402975,0,0,⟨0,24112238,0,0,0,12056⟩,
            []⟩,215500000,
        [⟨244310823,8640,15738,169000000,57590220,34289135,0,
            ⟨63425352,140000000,21311865,108780000,31636388,60388151,39975000,
                296773787,137212946,182920512,149145179⟩,
            [(43424,0),(74004,0),(83738,20)]⟩,
         ⟨273121647,8640,15738,191774233,74389767,45396692,0,
            ⟨81927056,140000000,22769052,108780000,60388151,98353620,39975000,
                296773787,182920512,267389498,149145179⟩,
            [(83738,0)]⟩,
         ⟨330743295,8823,15738,220585057,66920920,39506822,0,
            ⟨73701453,170000000,16351960,160395000,59019112,143403159,48375000,
                497263560,180433323,419558000,162214606⟩,
            [(83738,0)]⟩,
         ⟨388364942,11128,15738,278206705,42944481,27081437,421805,
            ⟨47295683,207000000,8627654,237811950,84983837,182557495,58735000,
                1078460334,233926873,620636235,179921418⟩,
            [(83738,1)]⟩,
         ⟨445986590,13433,15738,335828352,20045386,12220911,1827420,
            ⟨22076416,248000000,3380715,341347200,109347860,217552729,70215000,
                3037050783,298463840,880682766,201808694⟩,
            [(83738,8)]⟩]⟩

private theorem iniStrip12_ok :
        stripTest coarse earlyBook 32507812 iniStrip12 = true := by
    decide +kernel

private def iniStrip13 : Strip :=
    ⟨105073181,8640,16268,
        ⟨52536590,36337500,480775000,285000000,285000000,⟨0,11680952,0,26781049,11400,21332⟩,
            [⟨137500000,0,0,false⟩]⟩,
        221536590,
        [⟨255563266,8640,10002,169000000,63964195,37437628,0,
            ⟨70445148,140000000,22100005,108780000,36897597,74119520,39975000,
                296773787,144625285,209844208,149145179⟩,
            [(48830,0),(78002,0)]⟩,
         ⟨289589942,8640,11363,169000000,76809016,46677116,0,
            ⟨84591427,146000000,21693713,118303800,66622807,114430297,41655000,
                326427603,194687996,314025175,151671984⟩,
            [(79363,0)]⟩,
         ⟨357643295,8640,14085,184516761,56234023,33185300,0,
            ⟨61931743,187000000,12544947,194077950,58412064,161611195,53135000,
                696417744,179341324,503348180,170122742⟩,
            [(70857,0),(82085,13)]⟩,
         ⟨425696647,10102,16268,252570114,27310530,16821635,851803,
            ⟨30077676,233000000,4877883,301303950,86224528,206082588,66015000,
                2034915729,236847262,785245232,193508258⟩,
            [(70224,1),(84268,15)]⟩,
         ⟨493750000,12824,16268,320623466,8393261,4959632,889039,
            ⟨9243679,284000000,1239140,447640800,111432566,244172597,80295000,
                8791830230,304751243,1149285997,223211597⟩,
            [(46103,8),(60512,8),(84268,16)]⟩]⟩

private theorem iniStrip13_ok :
        stripTest coarse earlyBook 32507812 iniStrip13 = true := by
    decide +kernel

private def iniStrip14 : Strip :=
    ⟨157609772,8700,15548,
        ⟨105073181,36337500,455750000,312500000,312500000,⟨550000,7524570,0,25497931,12500,22432⟩,
            [⟨93750000,0,0,false⟩,⟨137500000,3136880,0,false⟩]⟩,
        275573181,
        [⟨330117385,8700,10882,170500000,66667064,39924689,0,
            ⟨73421876,170000000,16380969,160395000,61858616,142288553,48375000,
                497263560,185630168,414907547,162214606⟩,
            [(73850,0),(78882,19)]⟩,
         ⟨384661590,8700,13064,172507613,45073801,28348708,758670,
            ⟨49640750,204000000,9119652,230968800,88276052,181144287,57895000,
                1007128193,241756424,611927038,178416408⟩,
            [(77184,0),(81064,32)]⟩,
         ⟨439205795,9082,15246,227051818,22298633,13649139,2105505,
            ⟨24557965,243000000,3834709,327721950,111377434,213656763,68815000,
                2650198141,304583274,847031443,199003057⟩,
            [(48839,0),(83246,5)]⟩,
         ⟨466477897,11263,15548,281596023,14264167,8559079,3808375,
            ⟨15709434,263000000,2262934,383887950,172319077,229788063,74415000,
                4647337185,560237587,995306586,210465173⟩,
            [(60798,2),(83548,15)]⟩,
         ⟨493750000,12354,15548,308868125,8393261,4959632,2521323,
            ⟨9243679,284000000,1239140,447640800,184804916,244172597,80295000,
                8791830230,634742463,1149285997,223211597⟩,
            [(47620,8),(74725,8),(83548,29)]⟩]⟩

private theorem iniStrip14_ok :
        stripTest coarse earlyBook 32507812 iniStrip14 = true := by
    decide +kernel

private def iniStrip15 : Strip :=
    ⟨183878067,9888,13446,
        ⟨157609772,36337500,458325000,367625000,367625000,⟨800000,5033861,0,25750140,14705,24637⟩,
            [⟨62500000,0,0,false⟩,⟨106250000,3430807,0,false⟩,⟨128125000,5294245,0,false⟩,
                ⟨134375000,5815496,0,false⟩,⟨137500000,5901995,0,false⟩]⟩,
        357809772,
        [⟨425779886,9888,12607,200200000,27317281,16814498,869579,
            ⟨30085111,233000000,4874747,301303950,86455010,206260669,66015000,
                2034915729,237393782,786644851,193508258⟩,
            [(51874,0),(80607,4)]⟩,
         ⟨459764943,9888,13446,241901819,16036944,9668237,3493129,
            ⟨17661832,258000000,2593659,369430200,156233001,225935462,73015000,
                4021749099,476992228,957690643,207539190⟩,
            [(55953,1),(81446,7)]⟩,
         ⟨493750000,11035,13446,275886876,8393261,4959632,2169162,
            ⟨9243679,284000000,1239140,447640800,171457900,244172597,80295000,
                8791830230,555433665,1149285997,223211597⟩,
            [(42325,2),(46895,2),(64140,7),(81446,16)]⟩]⟩

private theorem iniStrip15_ok :
        stripTest coarse earlyBook 32507812 iniStrip15 = true := by
    decide +kernel

private def iniStrip16 : Strip :=
    ⟨210146363,10589,12395,
        ⟨183878067,36337500,473350000,408900000,408900000,⟨775000,4639529,0,26890522,16356,26289⟩,
            [⟨56250000,0,0,false⟩,⟨100000000,3664785,0,false⟩,⟨125000000,5988582,0,false⟩,
                ⟨134375000,6773289,0,false⟩,⟨137500000,6937418,0,false⟩]⟩,
        401603067,
        [⟨447676533,10589,12395,217725000,19629509,11923222,2780424,
            ⟨21618401,249000000,3285529,344105550,129246714,219071625,70495000,
                3121989339,364176022,894161526,202374550⟩,
            [(58344,0),(80395,13)]⟩,
         ⟨470713266,10589,12395,237530170,13277746,7928408,4008949,
            ⟨14623068,266000000,2077173,392695800,183185313,232586744,75255000,
                5075235396,624544958,1023555497,212240526⟩,
            [(48150,2),(80395,6)]⟩,
         ⟨482231633,10589,12395,260566903,10613590,6307650,4316245,
            ⟨11688975,275000000,1613273,419718750,212585438,238344471,77775000,
                6649903926,838005419,1084218681,217656948⟩,
            [(42436,2),(48620,2),(76172,6),(80395,28)]⟩,
         ⟨487990816,10883,12395,272085270,9579535,5645676,4519147,
            ⟨10550148,279000000,1426808,432017550,229232187,242408245,78895000,
                7520182507,989789265,1129186382,220108408⟩,
            [(41519,2),(44095,2),(50862,7),(80395,7)]⟩,
         ⟨490870408,11113,12395,277844453,8848630,5251450,4429169,
            ⟨9745187,282000000,1319786,441358200,235498801,242129003,79735000,
                8256468116,1053800252,1126037618,221965106⟩,
            [(41309,2),(42800,2),(46249,2),(57298,7),(80395,14)]⟩,
         ⟨492310204,11228,12395,280724045,8618603,5103901,4473203,
            ⟨9491853,283000000,1278933,444493950,239816092,243149727,80015000,
                8519472342,1100292251,1137590214,222587479⟩,
            [(41232,2),(42284,2),(44598,2),(50951,7),(80395,7)]⟩,
         ⟨493750000,11286,12395,282163841,8393261,4959632,4381454,
            ⟨9243679,284000000,1239140,447640800,240831934,244172597,80295000,
                8791830230,1111526446,1149285997,223211597⟩,
            [(40922,3),(41200,3),(41775,3),(43000,3),(45782,3),(54097,7),(80395,7)]⟩]⟩

private theorem iniStrip16_ok :
        stripTest coarse earlyBook 32507812 iniStrip16 = true := by
    decide +kernel

private theorem iniBand6 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 32507812 36337500 :=
    band_ok s
        (joinZ
            (joinZ
                (strip_ok (t := iniStrip12) v s iniStrip12_ok)
                (strip_ok (t := iniStrip13) v s iniStrip13_ok))
            (joinZ
                (strip_ok (t := iniStrip14) v s iniStrip14_ok)
                (joinZ
                    (strip_ok (t := iniStrip15) v s iniStrip15_ok)
                    (strip_ok (t := iniStrip16) v s iniStrip16_ok))))
        (by decide +kernel)

private def iniStrip17 : Strip :=
    ⟨50112737,8640,16032,
        ⟨0,38252343,309242400,0,0,⟨0,24739392,0,0,0,12369⟩,
            []⟩,215500000,
        [⟨244926592,8640,16032,169000000,53605145,33252529,0,
            ⟨59036503,140000000,20543822,108780000,31636388,61103223,39975000,
                296773787,137212946,184233213,149145179⟩,
            [(42247,0),(61838,0),(84032,5)]⟩,
         ⟨274353184,8640,16032,194813855,68101626,43554928,0,
            ⟨75001790,141000000,21627208,110339550,59944088,98696048,40255000,
                301438401,182110031,268306684,149563371⟩,
            [(84032,0)]⟩,
         ⟨333206368,8969,16032,224240447,58021980,36372988,0,
            ⟨63900858,174000000,14937625,168031800,55892727,140674006,49495000,
                536726249,174879551,408262458,164041622⟩,
            [(84032,0)]⟩,
         ⟨392059552,11323,16032,283093631,35885433,24043296,503733,
            ⟨39521401,212000000,7591793,249439200,81534960,179939005,60135000,
                1211436575,225996562,604595861,182458033⟩,
            [(84032,1)]⟩,
         ⟨450912737,13677,16032,341946815,15937120,10323652,1606956,
            ⟨17551894,254000000,2826634,358063800,105785442,215199175,71895000,
                3589643548,288018469,860197433,205227719⟩,
            [(84032,8)]⟩]⟩

private theorem iniStrip17_ok :
        stripTest coarse earlyBook 36337500 iniStrip17 = true := by
    decide +kernel

private def iniStrip18 : Strip :=
    ⟨100225475,8795,16504,
        ⟨50112737,38252343,478375000,290000000,290000000,⟨0,13283815,0,24986186,11600,21139⟩,
            [⟨137500000,0,0,false⟩]⟩,
        222987737,
        [⟨256833019,8795,10149,172875000,59783580,36751323,0,
            ⟨65840947,140000000,21292952,108780000,38222653,75757247,39975000,
                296773787,146554404,213309179,149145179⟩,
            [(51205,0),(78149,4)]⟩,
         ⟨290678302,8795,11503,172875000,66811428,43312090,0,
            ⟨73580867,150000000,20067915,124875000,63343782,109836635,42775000,
                348598276,188407658,299926228,153380259⟩,
            [(79503,0)]⟩,
         ⟨358368868,8795,14211,190452827,48863961,30796014,0,
            ⟨53814934,190000000,11574592,200355000,56255469,157331821,53975000,
                741533387,175515065,482262416,171557792⟩,
            [(70139,0),(82211,13)]⟩,
         ⟨426059434,10325,16504,258143393,23306679,15343136,821254,
            ⟨25668148,236000000,4449401,309112800,83106477,200480366,66855000,
                2200188212,229576190,742463601,195140573⟩,
            [(68793,1),(84504,15)]⟩,
         ⟨493750000,13033,16504,325833959,7232280,4542779,852957,
            ⟨7965065,286000000,1135751,453967800,108872381,239538347,80855000,
                9366063656,297048076,1097240485,224465089⟩,
            [(47253,8),(65373,8),(84504,24)]⟩]⟩

private theorem iniStrip18_ok :
        stripTest coarse earlyBook 36337500 iniStrip18 = true := by
    decide +kernel

private def iniStrip19 : Strip :=
    ⟨150338212,9456,15741,
        ⟨100225475,38252343,443250000,305000000,305000000,⟨125000,10201618,0,24495883,12200,21739⟩,
            [⟨125000000,0,0,false⟩,⟨134375000,651914,0,false⟩,⟨137500000,741375,0,false⟩]⟩,
        289625475,
        [⟨340656606,9456,11498,189400000,55117160,36197272,0,
            ⟨60701718,179000000,13883563,177827550,67920877,145037364,50895000,
                591963920,197231656,426470769,166354356⟩,
            [(79498,0)]⟩,
         ⟨391687737,9456,13539,190318394,35833595,24072183,1487748,
            ⟨39464311,212000000,7609017,249439200,91866499,179196640,60135000,
                1211436575,250594270,600124172,182458033⟩,
            [(81539,0)]⟩,
         ⟨442718868,9653,15580,241349525,18186280,11843426,2222163,
            ⟨20028942,248000000,3303377,341347200,114586220,210430679,70215000,
                3037050783,314515194,820141574,201808694⟩,
            [(51752,1),(83580,6)]⟩,
         ⟨468234434,11695,15741,292380656,11759656,7542570,3520560,
            ⟨12951162,267000000,1988462,395653950,171368020,224748901,75535000,
                5227611111,554934665,946394212,212835632⟩,
            [(60070,3),(83741,15)]⟩,
         ⟨493750000,12715,15741,317896222,7232280,4542779,2436939,
            ⟨7965065,286000000,1135751,453967800,184312109,239538347,80855000,
                9366063656,631622103,1097240485,224465089⟩,
            [(49924,9),(83741,8)]⟩]⟩

private theorem iniStrip19_ok :
        stripTest coarse earlyBook 36337500 iniStrip19 = true := by
    decide +kernel

private def iniStrip20 : Strip :=
    ⟨175394581,10464,13737,
        ⟨150338212,38252343,468300000,380350000,380350000,⟨350000,8318456,0,26483095,15214,24745⟩,
            [⟨103125000,0,0,false⟩,⟨131250000,2041718,0,false⟩,
                ⟨134375000,2678959,0,false⟩,⟨137500000,2716681,0,false⟩]⟩,
        364938212,
        [⟨429344106,10464,13041,214600000,22424523,14678989,1183761,
            ⟨24696611,238000000,4223177,314374200,89428869,203199747,67415000,
                2319048350,244559560,762931047,196236426⟩,
            [(56404,0),(81041,6)]⟩,
         ⟨461547053,10464,13737,253949525,13254050,8538001,3258363,
            ⟨14596971,262000000,2283608,380974200,155422477,220995597,74135000,
                4513879157,473141717,911531504,209876694⟩,
            [(56385,1),(81737,8)]⟩,
         ⟨493750000,11446,13737,286152472,7232280,4542779,2104096,
            ⟨7965065,286000000,1135751,453967800,171033062,239538347,80855000,
                9366063656,553078977,1097240485,224465089⟩,
            [(44455,2),(54505,7),(81737,8)]⟩]⟩

private theorem iniStrip20_ok :
        stripTest coarse earlyBook 36337500 iniStrip20 = true := by
    decide +kernel

private def iniStrip21 : Strip :=
    ⟨200450950,11071,12735,
        ⟨175394581,38252343,477725000,415400000,415400000,⟨400000,7652529,0,27242272,16616,26124⟩,
            [⟨93750000,0,0,false⟩,⟨125000000,2545420,0,false⟩,⟨134375000,3547776,0,false⟩,
                ⟨137500000,3704333,0,false⟩]⟩,
        405169581,
        [⟨449459790,11071,12735,229775000,16294638,10572839,2648393,
            ⟨17945636,253000000,2904368,355249950,128513477,214210293,71615000,
                3490044222,361515514,851733016,204653885⟩,
            [(58570,0),(80735,14)]⟩,
         ⟨471604895,11071,12735,249008840,10918389,7023213,3558538,
            ⟨12024657,270000000,1838581,404595000,178742281,225577162,76375000,
                5716546746,597403639,954265378,214630981⟩,
            [(48584,2),(80735,6)]⟩,
         ⟨482677447,11071,12735,271153945,8927410,5677787,3910552,
            ⟨9831949,278000000,1452129,428926200,208029848,232505359,78615000,
                7291263913,800685845,1022722815,219492966⟩,
            [(43715,2),(51739,7),(80735,7)]⟩,
         ⟨493750000,11289,12735,282226497,7232280,4542779,3313833,
            ⟨7965065,286000000,1135751,453967800,214685201,239538347,80855000,
                9366063656,855787585,1097240485,224465089⟩,
            [(41111,3),(41711,3),(42856,3),(45154,3),(50648,7),(70689,7),(80735,22)]⟩]⟩

private theorem iniStrip21_ok :
        stripTest coarse earlyBook 36337500 iniStrip21 = true := by
    decide +kernel

private theorem iniBand7 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 36337500 38252343 :=
    band_ok s
        (joinZ
            (joinZ
                (strip_ok (t := iniStrip17) v s iniStrip17_ok)
                (strip_ok (t := iniStrip18) v s iniStrip18_ok))
            (joinZ
                (strip_ok (t := iniStrip19) v s iniStrip19_ok)
                (joinZ
                    (strip_ok (t := iniStrip20) v s iniStrip20_ok)
                    (strip_ok (t := iniStrip21) v s iniStrip21_ok))))
        (by decide +kernel)

private def iniStrip22 : Strip :=
    ⟨48900811,9000,16326,
        ⟨0,40167187,316887950,0,0,⟨0,25351036,0,0,0,12675⟩,
            []⟩,215500000,
        [⟨245693851,9000,16326,178000000,51261139,32600366,0,
            ⟨56454998,140000000,20052133,108780000,31636388,62000106,39975000,
                296773787,137212946,185893002,149145179⟩,
            [(43188,0),(67229,0),(84326,12)]⟩,
         ⟨275887702,9000,16326,196793040,62310918,41422673,0,
            ⟨68624358,144000000,20508637,115084800,57396099,96538731,41095000,
                316087220,177528503,262580446,150824995⟩,
            [(84326,0)]⟩,
         ⟨336275405,9079,16326,226986891,51881344,33853135,0,
            ⟨57138043,178000000,13807256,175846200,53180113,139033627,50615000,
                580350474,170199507,401620036,165889215⟩,
            [(78670,0),(84326,33)]⟩,
         ⟨396663108,11494,16326,287374594,30921474,21569755,520249,
            ⟨34054486,217000000,6733644,261343950,78957754,179147520,61535000,
                1364590533,220246578,599829463,185030410⟩,
            [(84326,1)]⟩,
         ⟨457050811,13910,16326,347762297,13047911,8767080,1419350,
            ⟨14369946,260000000,2369137,375180000,103656269,215501073,73575000,
                4259768888,281950882,862798276,208704670⟩,
            [(84326,8)]⟩]⟩

private theorem iniStrip22_ok :
        stripTest coarse earlyBook 38252343 iniStrip22 = true := by
    decide +kernel

private def iniStrip23 : Strip :=
    ⟨97801623,9210,16766,
        ⟨48900811,40167187,471950000,290000000,290000000,⟨0,14518044,0,23237957,11600,20834⟩,
            [⟨137500000,0,0,false⟩]⟩,
        232150811,
        [⟨297550608,9210,11826,183250000,61181114,35135570,0,
            ⟨67380081,155000000,18566203,133338750,33034975,112779751,44175000,
                379387340,139145471,308884586,155542684⟩,
            [(40211,0),(45311,0),(72719,0),(79826,19)]⟩,
         ⟨362950405,9210,14442,199748985,42753899,28590581,0,
            ⟨47085791,195000000,10423990,211038750,58367281,156550729,55375000,
                825143810,179261028,478510176,173976492⟩,
            [(77007,0),(82442,32)]⟩,
         ⟨428350202,10605,16766,265148782,20604719,14081786,1040331,
            ⟨22692421,239000000,4063272,317021550,85268552,198986920,67695000,
                2381261543,234593847,731457696,196786658⟩,
            [(69459,1),(84766,22)]⟩,
         ⟨493750000,13221,16766,330548579,6438330,4239740,843427,
            ⟨7090671,288000000,1060701,460339200,109324895,234948497,81415000,
                9982233943,298395306,1048017074,225725619⟩,
            [(47653,8),(66567,8),(84766,24)]⟩]⟩

private theorem iniStrip23_ok :
        stripTest coarse earlyBook 38252343 iniStrip23 = true := by
    decide +kernel

private def iniStrip24 : Strip :=
    ⟨146702434,9813,15838,
        ⟨97801623,40167187,445550000,312500000,312500000,⟨0,11932467,0,23711534,12500,21734⟩,
            [⟨137500000,0,0,false⟩]⟩,
        296126623,
        [⟨345532467,9813,11790,198325000,48683714,33738678,0,
            ⟨53616425,184000000,12587122,187900800,69776707,144814696,52295000,
                654700701,200926116,425522211,168699696⟩,
            [(79790,0)]⟩,
         ⟨394938311,9813,13766,198830033,31410629,21969392,1764694,
            ⟨34593203,216000000,6889679,258940800,93121564,177705002,61255000,
                1332188272,253759211,591238924,184513049⟩,
            [(81766,0)]⟩,
         ⟨444344155,9929,15742,248235877,15979155,10861891,2191449,
            ⟨17598188,251000000,3020247,349655550,114986218,207469891,71055000,
                3300158202,315775768,796214878,203511027⟩,
            [(51282,1),(83742,6)]⟩,
         ⟨469047077,11905,15838,297641721,10521487,7020060,3381640,
            ⟨11587540,269000000,1848362,401603550,170637929,222104524,76095000,
                5548071597,550897891,921695977,214030855⟩,
            [(58492,3),(83838,15)]⟩,
         ⟨493750000,12893,15838,322344643,6438330,4239740,2291943,
            ⟨7090671,288000000,1060701,460339200,181918145,234948497,81415000,
                9982233943,616680855,1048017074,225725619⟩,
            [(49805,9),(83838,8)]⟩]⟩

private theorem iniStrip24_ok :
        stripTest coarse earlyBook 38252343 iniStrip24 = true := by
    decide +kernel

private def iniStrip25 : Strip :=
    ⟨171152840,10744,13882,
        ⟨146702434,40167187,471000000,389225000,389225000,⟨0,11000006,0,26679995,15569,24708⟩,
            [⟨137500000,0,0,false⟩]⟩,
        368302434,
        [⟨431026217,10744,13253,221600000,19777784,13505653,1261892,
            ⟨21781700,241000000,3872541,322349550,89942799,200410296,68255000,
                2511575907,245819660,741943539,197891755⟩,
            [(55059,0),(81253,6)]⟩,
         ⟨462388108,10744,13882,259873377,11874206,7954428,3149121,
            ⟨13077319,264000000,2124617,386812800,154832553,218436020,74695000,
                4785272190,470358757,888496214,211055301⟩,
            [(54154,2),(81882,7)]⟩,
         ⟨493750000,11649,13882,291235268,6438330,4239740,1981194,
            ⟨7090671,288000000,1060701,460339200,168782228,234948497,81415000,
                9982233943,540769144,1048017074,225725619⟩,
            [(43186,3),(47975,7),(64907,8),(81882,16)]⟩]⟩

private theorem iniStrip25_ok :
        stripTest coarse earlyBook 38252343 iniStrip25 = true := by
    decide +kernel

private def iniStrip26 : Strip :=
    ⟨183378043,11308,12904,
        ⟨171152840,40167187,470025000,418675000,418675000,⟨50000,10508670,0,26674656,16747,25647⟩,
            [⟨131250000,0,0,false⟩,⟨134375000,595501,0,false⟩,⟨137500000,638445,0,false⟩]⟩,
        406852840,
        [⟨450301420,11308,12904,235700000,14631999,9871487,2593322,
            ⟨16114536,255000000,2707852,360888750,127979032,211691678,72175000,
                3692495096,359588567,830549032,205803162⟩,
            [(61477,1),(80904,14)]⟩,
         ⟨472025710,11308,12904,266923377,9758869,6552502,3356312,
            ⟨10747652,272000000,1714796,410611200,176442250,222057080,76935000,
                6071021680,583819983,921258792,215836287⟩,
            [(50681,2),(80904,7)]⟩,
         ⟨493750000,11545,12904,288647667,6438330,4239740,2443619,
            ⟨7090671,288000000,1060701,460339200,187953314,234948497,81415000,
                9982233943,655044601,1048017074,225725619⟩,
            [(43419,3),(48299,8),(63141,8),(80904,16)]⟩]⟩

private theorem iniStrip26_ok :
        stripTest coarse earlyBook 38252343 iniStrip26 = true := by
    decide +kernel

private def iniStrip27 : Strip :=
    ⟨195603246,11610,12415,
        ⟨183378043,40167187,471450000,433400000,433400000,⟨100000,10079546,0,26769655,17336,26193⟩,
            [⟨125000000,0,0,false⟩,⟨134375000,956646,0,false⟩,⟨137500000,1120328,0,false⟩]⟩,
        426628043,
        [⟨460189021,11610,12415,243250000,12145035,8202503,2965846,
            ⟨13375589,263000000,2201868,383887950,148596458,215803481,74415000,
                4647337185,441922606,865411396,210465173⟩,
            [(57022,1),(80415,14)]⟩,
         ⟨476969510,11610,12415,264585775,9058248,6015411,3597261,
            ⟨9976043,275000000,1557543,419718750,190337103,226393841,77775000,
                6649903926,670847083,962090573,217656948⟩,
            [(46900,2),(69263,7),(80415,22)]⟩,
         ⟨493750000,11610,12415,281366264,6438330,4239740,2714712,
            ⟨7090671,288000000,1060701,460339200,198187591,234948497,81415000,
                9982233943,725634248,1048017074,225725619⟩,
            [(41240,3),(41470,3),(41881,3),(42627,3),(44023,3),(47003,8),(54962,8),
                (80415,8)]⟩]⟩

private theorem iniStrip27_ok :
        stripTest coarse earlyBook 38252343 iniStrip27 = true := by
    decide +kernel

private theorem iniBand8 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 38252343 40167187 :=
    band_ok s
        (joinZ
            (joinZ
                (strip_ok (t := iniStrip22) v s iniStrip22_ok)
                (joinZ
                    (strip_ok (t := iniStrip23) v s iniStrip23_ok)
                    (strip_ok (t := iniStrip24) v s iniStrip24_ok)))
            (joinZ
                (strip_ok (t := iniStrip25) v s iniStrip25_ok)
                (joinZ
                    (strip_ok (t := iniStrip26) v s iniStrip26_ok)
                    (strip_ok (t := iniStrip27) v s iniStrip27_ok))))
        (by decide +kernel)

private def iniStrip28 : Strip :=
    ⟨47688885,9416,16903,
        ⟨0,43996875,331650725,0,0,⟨0,26532058,0,0,0,13266⟩,
            []⟩,215500000,
        [⟨247345485,9416,16903,188400000,48123200,31671903,0,
            ⟨52999118,140000000,19332756,108780000,31636388,63952945,39975000,
                296773787,137212946,189558871,149145179⟩,
            [(41163,0),(49581,0),(84903,4)]⟩,
         ⟨279190971,9416,16903,199656600,55365320,38780860,0,
            ⟨60975022,148000000,18994461,121567200,54775866,95521444,42215000,
                337255967,172937256,259922791,152523730⟩,
            [(84903,0)]⟩,
         ⟨342881942,9416,16903,231502086,43419576,29990856,0,
            ⟨47818916,185000000,12025092,189948750,49239262,138343228,52575000,
                668246880,163622641,398856805,169172717⟩,
            [(66560,0),(84903,14)]⟩,
         ⟨406572913,11807,16903,295193057,23507281,17439087,471961,
            ⟨25889075,227000000,5313618,285985950,74528866,178967693,64335000,
                1745907377,210704957,598751777,190284475⟩,
            [(84903,2)]⟩,
         ⟨470263885,14355,16903,358884028,8684722,6206220,1014352,
            ⟨9564671,273000000,1631549,413635950,99021564,215967374,77215000,
                6257460346,269181488,866830908,216441475⟩,
            [(64244,9),(84903,25)]⟩]⟩

private theorem iniStrip28_ok :
        stripTest coarse earlyBook 40167187 iniStrip28 = true := by
    decide +kernel

private def iniStrip29 : Strip :=
    ⟨95377770,9607,17304,
        ⟨47688885,43996875,462550000,290000000,290000000,⟨0,16579725,0,20424276,11600,20409⟩,
            [⟨137500000,0,0,false⟩]⟩,
        240863885,
        [⟨304085413,9607,12136,193175000,52433588,33038765,0,
            ⟨57746242,162000000,16562221,145654200,34518294,112044869,46135000,
                429109524,141224826,306622969,158621393⟩,
            [(44434,0),(72307,0),(80136,19)]⟩,
         ⟨367306942,9607,14665,208707643,36290435,26115164,0,
            ⟨39967439,200000000,9231192,222000000,60127442,155353452,56775000,
                920733087,182444243,472815244,176429293⟩,
            [(76228,0),(82665,27)]⟩,
         ⟨430528471,10877,17194,271929172,17279082,12536400,1151149,
            ⟨19029825,243000000,3601734,327721950,85759798,195176448,68815000,
                2650198141,235749115,704110051,199003057⟩,
            [(65456,1),(85194,16)]⟩,
         ⟨493750000,13406,17304,335150701,5416102,3822857,794950,
            ⟨5964870,291000000,957378,469979550,108048478,228146972,82255000,
                10992469058,294610742,979105996,227629701⟩,
            [(45635,9),(53940,9),(85304,15)]⟩]⟩

private theorem iniStrip29_ok :
        stripTest coarse earlyBook 40167187 iniStrip29 = true := by
    decide +kernel

private def iniStrip30 : Strip :=
    ⟨143066655,10159,15935,
        ⟨95377770,43996875,452375000,327500000,327500000,⟨0,14090878,0,22099123,13100,21910⟩,
            [⟨137500000,0,0,false⟩]⟩,
        302352770,
        [⟨350202077,10159,12073,206975000,41717528,30933767,0,
            ⟨45944413,189000000,11218991,198251550,71311121,144222909,53695000,
                726098504,204032929,423011463,171078102⟩,
            [(80073,0)]⟩,
         ⟨398051385,10159,13987,207135422,26155906,19466735,1865015,
            ⟨28806063,221000000,6061708,271067550,92647131,173976921,62655000,
                1503943123,252558145,569602869,187114399⟩,
            [(81987,0)]⟩,
         ⟨445900692,10199,15901,254984730,13307083,9653174,2056297,
            ⟨14655377,255000000,2677283,360888750,113573529,202259062,72175000,
                3692495096,311346200,755787919,205803162⟩,
            [(47977,1),(83901,6)]⟩,
         ⟨469825346,12113,15935,302834037,8910578,6324073,3115242,
            ⟨9813411,272000000,1663706,410611200,167840052,217198515,76935000,
                6071021680,535698074,877568782,215836287⟩,
            [(54125,3),(83935,15)]⟩,
         ⟨493750000,13070,15935,326758691,5416102,3822857,2067168,
            ⟨5964870,291000000,957378,469979550,177480700,228146972,82255000,
                10992469058,589914250,979105996,227629701⟩,
            [(47206,9),(63116,9),(83935,23)]⟩]⟩

private theorem iniStrip30_ok :
        stripTest coarse earlyBook 40167187 iniStrip30 = true := by
    decide +kernel

private def iniStrip31 : Strip :=
    ⟨166911097,11018,14028,
        ⟨143066655,43996875,420250000,343075000,343075000,⟨0,11833176,0,21786825,13723,22532⟩,
            [⟨137500000,0,0,false⟩]⟩,
        371516655,
        [⟨432633327,11018,13463,228450000,16549372,12051453,1251761,
            ⟨18226180,245000000,3445867,333138750,88835876,195394773,69375000,
                2797713307,243113630,705648979,200120601⟩,
            [(53606,0),(81463,6)]⟩,
         ⟨463191663,11018,14028,265722230,10074471,7176020,2917773,
            ⟨11095232,267000000,1914920,395653950,152260915,213625986,75535000,
                5227611111,458417040,846770792,212835632⟩,
            [(52520,2),(82028,7)]⟩,
         ⟨493750000,11851,14028,296280566,5416102,3822857,1788647,
            ⟨5964870,291000000,957378,469979550,164557327,228146972,82255000,
                10992469058,518398088,979105996,227629701⟩,
            [(42333,3),(44434,3),(49852,8),(70934,8),(82028,23)]⟩]⟩

private theorem iniStrip31_ok :
        stripTest coarse earlyBook 40167187 iniStrip31 = true := by
    decide +kernel

private def iniStrip32 : Strip :=
    ⟨178833318,11543,13074,
        ⟨166911097,43996875,415250000,361925000,361925000,⟨0,11000006,0,22219995,14477,23286⟩,
            [⟨137500000,0,0,false⟩]⟩,
        408486097,
        [⟨451118048,11543,13074,241575000,12454756,8930652,2432616,
            ⟨13716691,258000000,2447285,369430200,125685663,206984922,73015000,
                4021749099,351435719,792362831,207539190⟩,
            [(60386,1),(81074,14)]⟩,
         ⟨472434024,11543,13074,272284730,8475156,6008047,3177696,
            ⟨9333872,274000000,1571852,416671800,174107957,218537144,77495000,
                6450340417,570349743,889395152,217048361⟩,
            [(51077,2),(81074,7)]⟩,
         ⟨493750000,11744,13074,293600706,5416102,3822857,2186200,
            ⟨5964870,291000000,957378,469979550,182696594,228146972,82255000,
                10992469058,621500134,979105996,227629701⟩,
            [(43975,3),(50415,8),(72756,8),(81074,23)]⟩]⟩

private theorem iniStrip32_ok :
        stripTest coarse earlyBook 40167187 iniStrip32 = true := by
    decide +kernel

private def iniStrip33 : Strip :=
    ⟨190755540,11825,12597,
        ⟨178833318,43996875,440275000,398850000,398850000,⟨0,11021255,0,24200746,15954,24764⟩,
            [⟨137500000,0,0,false⟩]⟩,
        427458318,
        [⟨460604159,11825,12597,248625000,10305338,7423690,2700809,
            ⟨11349491,266000000,1992817,392695800,144681776,210182822,75255000,
                5075235396,424956983,818111313,212240526⟩,
            [(55421,1),(80597,14)]⟩,
         ⟨477177079,11825,12597,269848619,7652714,5433944,3226643,
            ⟨8428099,278000000,1407728,428926200,185060748,220176874,78615000,
                7291263913,636368416,904099053,219492966⟩,
            [(47119,2),(69274,7),(80597,22)]⟩,
         ⟨493750000,11825,12597,286421539,5416102,3822857,2417926,
            ⟨5964870,291000000,957378,469979550,192373572,228146972,82255000,
                10992469058,684648732,979105996,227629701⟩,
            [(42055,3),(43371,3),(46021,8),(52581,8),(77623,8),(80597,34)]⟩]⟩

private theorem iniStrip33_ok :
        stripTest coarse earlyBook 40167187 iniStrip33 = true := by
    decide +kernel

private theorem iniBand9 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 40167187 43996875 :=
    band_ok s
        (joinZ
            (joinZ
                (strip_ok (t := iniStrip28) v s iniStrip28_ok)
                (joinZ
                    (strip_ok (t := iniStrip29) v s iniStrip29_ok)
                    (strip_ok (t := iniStrip30) v s iniStrip30_ok)))
            (joinZ
                (strip_ok (t := iniStrip31) v s iniStrip31_ok)
                (joinZ
                    (strip_ok (t := iniStrip32) v s iniStrip32_ok)
                    (strip_ok (t := iniStrip33) v s iniStrip33_ok))))
        (by decide +kernel)

private def iniStrip34 : Strip :=
    ⟨45265031,10197,17989,
        ⟨0,51656250,359361425,0,0,⟨0,28748914,0,0,0,14374⟩,
            []⟩,215500000,
        [⟨232890625,10197,17989,207925000,36067859,27404256,0,
            ⟨39722311,140000000,16767722,108780000,31636388,47889109,39975000,
                296773787,137212946,161428332,149145179⟩,
            [(42065,1),(50677,1),(85989,5)]⟩,
         ⟨250281250,10197,17989,207925000,42458529,32931048,0,
            ⟨46760494,140000000,17895204,108780000,47889109,67498846,39975000,
                296773787,161428332,196401032,149145179⟩,
            [(65996,1),(85989,13)]⟩,
         ⟨285062500,10197,17989,207925000,43797346,33824092,0,
            ⟨48234962,156000000,16294654,135064800,49333696,92447066,44455000,
                385992596,163777230,252053369,155978814⟩,
            [(78731,1),(85989,33)]⟩,
         ⟨354625000,10197,17989,239797469,31305587,23922433,0,
            ⟨34477518,197000000,9279700,215389950,43040272,137893306,55935000,
                861840041,153787674,397066291,174953494⟩,
            [(55488,1),(85989,6)]⟩,
         ⟨424187500,12374,17989,309359969,14208734,11664986,458748,
            ⟨15648385,244000000,3408874,330424800,67920293,180194821,69095000,
                2722805840,197230505,606144494,199561047⟩,
            [(66414,7),(85989,22)]⟩,
         ⟨493750000,15156,17989,378922469,4108572,3233582,573467,
            ⟨4524858,295000000,810913,482988750,92626227,219233672,83375000,
                12519687525,252505355,895611663,230193484⟩,
            [(44675,10),(44727,10),(44870,10),(45266,10),(46394,10),(49869,10),(64398,17),
                (85989,25)]⟩]⟩

private theorem iniStrip34_ok :
        stripTest coarse earlyBook 43996875 iniStrip34 = true := by
    decide +kernel

private def iniStrip35 : Strip :=
    ⟨90530063,10356,17940,
        ⟨45265031,51656250,439550000,287500000,287500000,⟨0,20714959,0,14449042,11500,19392⟩,
            [⟨137500000,0,0,false⟩]⟩,
        257165031,
        [⟨316311273,10356,12722,211900000,40240104,29659345,0,
            ⟨44317295,173000000,13442622,166105950,39314827,113986572,49215000,
                526488604,148163806,312634854,163582948⟩,
            [(53579,0),(80722,5)]⟩,
         ⟨375457515,10356,15088,225781210,26206168,21545150,0,
            ⟨28861418,210000000,7241329,244755000,62726582,151937851,59575000,
                1155999003,187248387,456938449,181439123⟩,
            [(74094,0),(83088,26)]⟩,
         ⟨434603757,11397,17454,284927452,12267864,9974856,1203423,
            ⟨13510863,251000000,2843456,349655550,85967686,187092385,71055000,
                3300158202,236239719,649429339,203511027⟩,
            [(57885,2),(85454,14)]⟩,
         ⟨464176878,13762,17940,344073694,7344426,5898026,2408288,
            ⟨8088574,273000000,1573366,413635950,144942548,202844723,77215000,
                6257460346,426066598,760227261,216441475⟩,
            [(71919,9),(85940,29)]⟩,
         ⟨493750000,14945,17940,373646815,4108572,3233582,1565019,
            ⟨4524858,295000000,810913,482988750,158845530,219233672,83375000,
                12519687525,489617996,895611663,230193484⟩,
            [(56356,10),(85940,17)]⟩]⟩

private theorem iniStrip35_ok :
        stripTest coarse earlyBook 43996875 iniStrip35 = true := by
    decide +kernel

private def iniStrip36 : Strip :=
    ⟨135795095,10821,16129,
        ⟨90530063,51656250,439300000,332500000,332500000,⟨0,17895993,0,17248008,13300,21193⟩,
            [⟨137500000,0,0,false⟩]⟩,
        314055063,
        [⟨358978797,10821,12618,223525000,30670378,25653297,179508,
            ⟨33777949,199000000,8904749,219785550,73469055,142042346,56495000,
                900568010,208483674,413887272,175935982⟩,
            [(80618,0)]⟩,
         ⟨403902531,10821,14415,223525000,19082989,15701122,2153131,
            ⟨21016507,229000000,4823014,291047550,93764407,169779470,64895000,
                1836552931,255395739,546188900,191353057⟩,
            [(76103,0),(82415,28)]⟩,
         ⟨448826265,10821,16129,268107436,9807232,7888471,1962214,
            ⟨10800916,261000000,2176320,378071550,113337291,195796818,73855000,
                4384740334,310611550,708491716,209289862⟩,
            [(44554,2),(61874,2),(84129,15)]⟩,
         ⟨471288132,12521,16129,313031170,6475626,5163160,2610415,
            ⟨7131746,278000000,1356348,428926200,161957952,207349676,78615000,
                7291263913,505096605,795258283,219492966⟩,
            [(47724,8),(74379,8),(84129,28)]⟩,
         ⟨493750000,13419,16129,335493037,4108572,3233582,1822039,
            ⟨4524858,295000000,810913,482988750,172480156,219233672,83375000,
                12519687525,561140740,895611663,230193484⟩,
            [(43275,9),(44123,9),(46240,9),(52214,9),(78705,16),(84129,36)]⟩]⟩

private theorem iniStrip36_ok :
        stripTest coarse earlyBook 43996875 iniStrip36 = true := by
    decide +kernel

private def iniStrip37 : Strip :=
    ⟨158427611,11553,14319,
        ⟨135795095,51656250,429825000,368300000,368300000,⟨0,15668697,0,18717304,14732,22624⟩,
            [⟨137500000,0,0,false⟩]⟩,
        377620095,
        [⟨435685047,11553,13876,241825000,11997426,9770757,1244089,
            ⟨13213024,252000000,2778471,352447200,87581266,187258091,71335000,
                3393585077,240082556,650506374,204081656⟩,
            [(49217,1),(81876,5)]⟩,
         ⟨464717523,11553,14319,277257436,7346997,5873970,2468793,
            ⟨8091406,273000000,1564901,413635950,146888657,203993628,77215000,
                6257460346,434439527,769011917,216441475⟩,
            [(46885,2),(72053,7),(82319,22)]⟩,
         ⟨479233761,12251,14319,306289912,5540154,4398475,2746531,
            ⟨6101491,284000000,1136321,447640800,181256469,211545029,80295000,
                8791830230,612613895,829331933,223211597⟩,
            [(44967,3),(54525,8),(82319,15)]⟩,
         ⟨493750000,12832,14319,320806150,4108572,3233582,2151425,
            ⟨4524858,295000000,810913,482988750,188378537,219233672,83375000,
                12519687525,657835932,895611663,230193484⟩,
            [(43017,9),(44509,9),(48016,9),(58079,9),(82319,16)]⟩]⟩

private theorem iniStrip37_ok :
        stripTest coarse earlyBook 43996875 iniStrip37 = true := by
    decide +kernel

private def iniStrip38 : Strip :=
    ⟨169743869,12006,13413,
        ⟨158427611,51656250,414850000,375950000,375950000,⟨0,14632476,0,18555525,15038,22931⟩,
            [⟨137500000,0,0,false⟩]⟩,
        411577611,
        [⟨452663805,12006,13413,253150000,9139931,7350091,2095127,
            ⟨10066003,264000000,2010569,386812800,120874290,197546874,74695000,
                4785272190,334927164,720999848,211055301⟩,
            [(52504,2),(81413,7)]⟩,
         ⟨473206902,12006,13413,282919936,6149209,4926220,2583257,
            ⟨6772256,280000000,1289101,435120000,165460983,207175434,79175000,
                7757149291,523103853,793873816,220725575⟩,
            [(46407,3),(63422,8),(81413,16)]⟩,
         ⟨483478451,12138,13413,303463033,5114618,4041752,2827528,
            ⟨5632839,287000000,1034944,457147950,192435208,214250989,81135000,
                9668705252,685070852,852079708,225094472⟩,
            [(43765,3),(48944,8),(66897,8),(81413,22)]⟩,
         ⟨493750000,12549,13413,313734582,4108572,3233582,2348555,
            ⟨4524858,295000000,810913,482988750,197158903,219233672,83375000,
                12519687525,718207997,895611663,230193484⟩,
            [(42546,8),(43563,8),(45744,8),(50963,8),(68025,8),(81413,23)]⟩]⟩

private theorem iniStrip38_ok :
        stripTest coarse earlyBook 43996875 iniStrip38 = true := by
    decide +kernel

private def iniStrip39 : Strip :=
    ⟨175401998,12251,12961,
        ⟨169743869,51656250,407325000,379750000,379750000,⟨0,14147579,0,18438422,15190,23082⟩,
            [⟨137500000,0,0,false⟩]⟩,
        429018869,
        [⟨461384434,12251,12961,259275000,7716006,6210715,2322418,
            ⟨8497803,271000000,1666896,407597550,138583295,201166592,76655000,
                5890791726,399815479,747576100,215232790⟩,
            [(52003,2),(80961,7)]⟩,
         ⟨477567217,12251,12961,285982436,5687769,4532148,2691205,
            ⟨6264062,283000000,1175040,444493950,176606585,210103031,80015000,
                8519472342,584780192,817458794,222587479⟩,
            [(46028,3),(59589,8),(80961,15)]⟩,
         ⟨485658608,12251,12961,302165219,4846401,3838994,2811457,
            ⟨5337446,289000000,978744,463541550,197344655,214644075,81695000,
                10307073502,719543323,855435706,226358537⟩,
            [(43671,3),(48186,8),(62278,8),(80961,16)]⟩,
         ⟨493750000,12410,12961,310256610,4108572,3233582,2456227,
            ⟨4524858,295000000,810913,482988750,201746412,219233672,83375000,
                12519687525,751923287,895611663,230193484⟩,
            [(42322,8),(43138,8),(44815,8),(48551,8),(58737,8),(80961,16)]⟩]⟩

private theorem iniStrip39_ok :
        stripTest coarse earlyBook 43996875 iniStrip39 = true := by
    decide +kernel

private def iniStrip40 : Strip :=
    ⟨178231062,12377,12734,
        ⟨175401998,51656250,404850000,382925000,382925000,⟨0,13921974,0,18466027,15317,23210⟩,
            [⟨137500000,0,0,false⟩]⟩,
        437826998,
        [⟨465788499,12377,12734,262425000,7164805,5736820,2472757,
            ⟨7890754,274000000,1524942,416671800,148958034,204144698,77495000,
                6450340417,443523384,770174542,217048361⟩,
            [(51745,7),(80734,7)]⟩,
         ⟨479769249,12377,12734,287557437,5394794,4308572,2685041,
            ⟨5941402,285000000,1112084,450798750,181398872,210539585,80575000,
                9073902237,613486897,821035244,223837466⟩,
            [(45775,3),(57538,8),(80734,15)]⟩,
         ⟨493750000,12377,12734,301538187,4108572,3233582,2175426,
            ⟨4524858,295000000,810913,482988750,189475199,219233672,83375000,
                12519687525,665089872,895611663,230193484⟩,
            [(42183,8),(42784,8),(43994,8),(46572,8),(52825,8),(75186,8),(80734,28)]⟩]⟩

private theorem iniStrip40_ok :
        stripTest coarse earlyBook 43996875 iniStrip40 = true := by
    decide +kernel

private def iniStrip41 : Strip :=
    ⟨181060127,12442,12621,
        ⟨178231062,51656250,402325000,383250000,383250000,⟨0,13802350,0,18383651,15330,23222⟩,
            [⟨137500000,0,0,false⟩]⟩,
        442281062,
        [⟨468015531,12442,12621,264050000,6811490,5466205,2487368,
            ⟨7501640,276000000,1446242,422776800,153454124,204628302,78055000,
                6856402637,463919677,773908157,218267241⟩,
            [(50449,7),(80621,7)]⟩,
         ⟨480882765,12442,12621,286955404,5395237,4268324,2798627,
            ⟨5941890,285000000,1098831,450798750,185895500,212953820,80575000,
                9073902237,641702748,841098173,223837466⟩,
            [(45237,8),(54641,8),(80621,15)]⟩,
         ⟨487316382,12442,12621,299822638,4716095,3721944,2858656,
            ⟨5193937,290000000,945604,466755000,202221077,216082339,81975000,
                10643665296,755500888,867828033,226993229⟩,
            [(43486,8),(47015,8),(56897,8),(80621,15)]⟩,
         ⟨493750000,12442,12621,306256255,4108572,3233582,2541198,
            ⟨4524858,295000000,810913,482988750,205270029,219233672,83375000,
                12519687525,778890504,895611663,230193484⟩,
            [(42035,8),(42214,8),(42562,8),(43248,8),(44644,8),(47681,8),(55430,8),
                (80621,15)]⟩]⟩

private theorem iniStrip41_ok :
        stripTest coarse earlyBook 43996875 iniStrip41 = true := by
    decide +kernel

private theorem iniBand10 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 43996875 51656250 :=
    band_ok s
        (joinZ
            (joinZ
                (joinZ
                    (strip_ok (t := iniStrip34) v s iniStrip34_ok)
                    (strip_ok (t := iniStrip35) v s iniStrip35_ok))
                (joinZ
                    (strip_ok (t := iniStrip36) v s iniStrip36_ok)
                    (strip_ok (t := iniStrip37) v s iniStrip37_ok)))
            (joinZ
                (joinZ
                    (strip_ok (t := iniStrip38) v s iniStrip38_ok)
                    (strip_ok (t := iniStrip39) v s iniStrip39_ok))
                (joinZ
                    (strip_ok (t := iniStrip40) v s iniStrip40_ok)
                    (strip_ok (t := iniStrip41) v s iniStrip41_ok))))
        (by decide +kernel)

private def iniStrip42 : Strip :=
    ⟨40417326,11602,18486,
        ⟨0,55485937,372444425,0,0,⟨0,29795554,0,0,0,14897⟩,
            []⟩,215500000,
        [⟨250281250,11602,18486,243050000,35075554,26546035,0,
            ⟨38629464,144000000,15991515,115084800,28372988,62691158,41095000,
                316087220,132807415,187182068,150824995⟩,
            [(44510,6),(59118,6),(86486,12)]⟩,
         ⟨285062500,11602,18486,243050000,36085243,30196908,0,
            ⟨39741457,160000000,14583141,142080000,45236408,86805491,45575000,
                414043147,157202419,238227261,157735596⟩,
            [(86486,6)]⟩,
         ⟨354625000,11602,18486,244645174,25419396,21198569,0,
            ⟨27994929,201000000,8236738,224225550,39219097,130983556,57055000,
                941454186,148022037,370556432,176923987⟩,
            [(71554,6),(86486,21)]⟩,
         ⟨424187500,12568,18486,314207674,11307021,10184065,399371,
            ⟨12452666,248000000,2980279,341347200,63097343,172283296,70215000,
                3037050783,187943920,560037165,201808694⟩,
            [(67348,7),(86486,22)]⟩,
         ⟨493750000,15350,18486,383770174,3196320,2771298,489430,
            ⟨3520176,299000000,695948,496175550,86979102,210497972,84495000,
                14284433919,238641209,820693658,232786142⟩,
            [(50586,10),(73771,17),(86486,31)]⟩]⟩

private theorem iniStrip42_ok :
        stripTest coarse earlyBook 51656250 iniStrip42 = true := by
    decide +kernel

private def iniStrip43 : Strip :=
    ⟨80834652,11714,18134,
        ⟨40417326,55485937,334213700,0,0,⟨0,26737096,0,0,0,14985⟩,
            []⟩,286267326,
        [⟨338137994,11714,13789,245850000,28621083,24951578,0,
            ⟨31521016,191000000,9790153,202469550,50371042,120155221,54255000,
                757380438,165485009,332527445,172038827⟩,
            [(81789,0)]⟩,
         ⟨390008663,11714,15864,257303342,17933905,16323510,844041,
            ⟨19750996,224000000,5206687,278476800,72302524,152951763,63495000,
                1619605996,206065778,461594969,188692780⟩,
            [(83864,1)]⟩,
         ⟨441879331,12366,17939,309174011,8698264,7719428,1411651,
            ⟨9579585,260000000,2166603,375180000,93807502,183594506,73575000,
                4259768888,255505825,627105788,208704670⟩,
            [(57712,3),(85939,16)]⟩,
         ⟨493750000,14441,18134,361044679,3196320,2771298,796935,
            ⟨3520176,299000000,695948,496175550,113300493,210497972,84495000,
                14284433919,310497273,820693658,232786142⟩,
            [(45602,9),(50000,9),(66055,16),(86134,25)]⟩]⟩

private theorem iniStrip43_ok :
        stripTest coarse earlyBook 51656250 iniStrip43 = true := by
    decide +kernel

private def iniStrip44 : Strip :=
    ⟨121251978,12044,16517,
        ⟨80834652,55485937,300280950,0,0,⟨0,24022476,0,0,0,15244⟩,
            []⟩,334934652,
        [⟨374638489,12044,13633,254100000,21098056,19336334,1540667,
            ⟨23235744,214000000,6430867,254167800,81169805,143216220,60695000,
                1270096533,225172829,418774416,183482664⟩,
            [(81633,0)]⟩,
         ⟨414342326,12044,15221,254100000,13055004,11801127,2272719,
            ⟨14377757,241000000,3537291,322349550,99118814,166763970,68255000,
                2511575907,269443394,529964428,197891755⟩,
            [(74785,1),(83221,28)]⟩,
         ⟨454046163,12044,16517,293090348,7036135,6214204,1848461,
            ⟨7749047,269000000,1696981,401603550,117240375,190043558,76095000,
                5548071597,322974682,668880732,214030855⟩,
            [(46054,3),(65423,7),(84517,22)]⟩,
         ⟨473898081,13311,16517,332794185,4816929,4222066,2266879,
            ⟨5304987,284000000,1104558,447640800,160482122,200140111,80295000,
                8791830230,497696975,739941624,223211597⟩,
            [(46977,9),(61588,9),(84517,17)]⟩,
         ⟨493750000,14105,16517,352646103,3196320,2771298,1633242,
            ⟨3520176,299000000,695948,496175550,169770830,210497972,84495000,
                14284433919,546141712,820693658,232786142⟩,
            [(44160,10),(45419,10),(48462,10),(57179,10),(84517,17)]⟩]⟩

private theorem iniStrip44_ok :
        stripTest coarse earlyBook 51656250 iniStrip44 = true := by
    decide +kernel

private def iniStrip45 : Strip :=
    ⟨141460641,12575,14900,
        ⟨121251978,55485937,270432700,0,0,⟨0,21634616,0,0,0,15667⟩,
            []⟩,388626978,
        [⟨441188489,12575,14678,267375000,8691465,7753608,1334305,
            ⟨9572097,260000000,2180030,375180000,91824193,182202441,73575000,
                4259768888,250488276,618436548,208704670⟩,
            [(49834,6),(82678,7)]⟩,
         ⟨467469244,12575,14900,299727848,5484607,4813959,2176117,
            ⟨6040316,279000000,1276672,432017550,145993339,197139641,78895000,
                7520182507,430567272,718069669,220108408⟩,
            [(47131,8),(65786,8),(82900,22)]⟩,
         ⟨480609622,13040,14900,326008603,4215897,3680327,2357725,
            ⟨4643058,289000000,949378,463541550,176774555,203764073,81695000,
                10307073502,585763273,767248637,226358537⟩,
            [(45292,9),(52601,9),(82900,15)]⟩,
         ⟨493750000,13565,14900,339148981,3196320,2771298,1876391,
            ⟨3520176,299000000,695948,496175550,183050405,210497972,84495000,
                14284433919,623702965,820693658,232786142⟩,
            [(44184,9),(46583,9),(52355,9),(72537,16),(82900,29)]⟩]⟩

private theorem iniStrip45_ok :
        stripTest coarse earlyBook 51656250 iniStrip45 = true := by
    decide +kernel

private def iniStrip46 : Strip :=
    ⟨151564972,12909,14092,
        ⟨141460641,55485937,256943625,0,0,⟨0,20555490,0,0,0,15936⟩,
            []⟩,417185641,
        [⟨455467820,12909,14092,275725000,6867678,6058341,1895751,
            ⟨7563521,270000000,1649187,404595000,120233052,190910634,76375000,
                5716546746,332786355,674705653,214630981⟩,
            [(52146,7),(82092,8)]⟩,
         ⟨474608910,12909,14092,303902848,4691540,4130221,2230896,
            ⟨5166894,285000000,1079087,450798750,161278991,199531041,80575000,
                9073902237,501678811,735448558,223837466⟩,
            [(46838,8),(60950,8),(82092,16)]⟩,
         ⟨484179455,12921,14092,323043938,3886085,3396509,2362582,
            ⟨4279829,292000000,869813,473215200,185070378,204977834,82535000,
                11353963696,636429702,776617947,228267957⟩,
            [(44502,9),(49380,9),(64555,9),(82092,22)]⟩,
         ⟨493750000,13304,14092,332614483,3196320,2771298,2018693,
            ⟨3520176,299000000,695948,496175550,190317440,210497972,84495000,
                14284433919,670715187,820693658,232786142⟩,
            [(44030,9),(46556,9),(52405,9),(71595,16),(82092,24)]⟩]⟩

private theorem iniStrip46_ok :
        stripTest coarse earlyBook 51656250 iniStrip46 = true := by
    decide +kernel

private def iniStrip47 : Strip :=
    ⟨156617138,13091,13688,
        ⟨151564972,55485937,250538000,0,0,⟨0,20043040,0,0,0,16084⟩,
            []⟩,431839972,
        [⟨462794986,13091,13688,280275000,5917470,5231318,2029803,
            ⟨6517037,276000000,1401657,422776800,134787838,193652636,78055000,
                6856402637,384925022,693462071,218267241⟩,
            [(51698,7),(81688,8)]⟩,
         ⟨478272493,13091,13688,306177848,4448208,3878460,2354836,
            ⟨4898907,287000000,1005286,457147950,171516518,203047675,81135000,
                9668705252,555759345,761771725,225094472⟩,
            [(46772,8),(59238,8),(81688,16)]⟩,
         ⟨493750000,13091,13688,321655355,3196320,2771298,1788272,
            ⟨3520176,299000000,695948,496175550,178369379,210497972,84495000,
                14284433919,595180057,820693658,232786142⟩,
            [(43466,9),(45255,9),(49077,9),(58916,9),(81688,16)]⟩]⟩

private theorem iniStrip47_ok :
        stripTest coarse earlyBook 51656250 iniStrip47 = true := by
    decide +kernel

private def iniStrip48 : Strip :=
    ⟨161669304,13186,13486,
        ⟨156617138,55485937,247417250,0,0,⟨0,19793380,0,0,0,16161⟩,
            []⟩,439267138,
        [⟨466508569,13186,13486,282650000,5483128,4849907,2086204,
            ⟨6038687,279000000,1289185,432017550,142554834,195135023,78895000,
                7520182507,416013839,703818434,220108408⟩,
            [(49934,8),(81486,8)]⟩,
         ⟨480129284,13186,13486,304839265,4216391,3695426,2316310,
            ⟨4643602,289000000,954345,463541550,174876571,202743738,81695000,
                10307073502,574750421,759459933,226358537⟩,
            [(45708,8),(53768,8),(81486,15)]⟩,
         ⟨493750000,13186,13486,318459980,3196320,2771298,1857964,
            ⟨3520176,299000000,695948,496175550,182083388,210497972,84495000,
                14284433919,617700719,820693658,232786142⟩,
            [(42982,9),(43547,9),(44652,9),(46918,9),(52076,9),(67627,16),(81486,23)]⟩]⟩

private theorem iniStrip48_ok :
        stripTest coarse earlyBook 51656250 iniStrip48 = true := by
    decide +kernel

private theorem iniBand11 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 51656250 55485937 :=
    band_ok s
        (joinZ
            (joinZ
                (strip_ok (t := iniStrip42) v s iniStrip42_ok)
                (joinZ
                    (strip_ok (t := iniStrip43) v s iniStrip43_ok)
                    (strip_ok (t := iniStrip44) v s iniStrip44_ok)))
            (joinZ
                (joinZ
                    (strip_ok (t := iniStrip45) v s iniStrip45_ok)
                    (strip_ok (t := iniStrip46) v s iniStrip46_ok))
                (joinZ
                    (strip_ok (t := iniStrip47) v s iniStrip47_ok)
                    (strip_ok (t := iniStrip48) v s iniStrip48_ok))))
        (by decide +kernel)

private def iniStrip49 : Strip :=
    ⟨37993473,12245,18979,
        ⟨0,59315625,385083200,0,0,⟨0,30806656,0,0,0,15403⟩,
            []⟩,215500000,
        [⟨250281250,12245,18979,259125000,31215740,24730727,0,
            ⟨34378568,146000000,14903079,118303800,26807888,60353915,41655000,
                326427603,130745027,182857898,151671984⟩,
            [(44258,3),(53423,3),(86979,14)]⟩,
         ⟨285062500,12245,18979,259125000,31613888,27857152,0,
            ⟨34817057,163000000,13498211,147457950,42279993,82690860,46415000,
                436919814,152622892,228624013,159066156⟩,
            [(86979,3)]⟩,
         ⟨354625000,12245,18979,259125000,22474844,19768330,0,
            ⟨24752030,203000000,7666308,228709950,37375110,127595281,57615000,
                984633693,145317542,358211286,177917541⟩,
            [(75138,3),(86979,27)]⟩,
         ⟨424187500,12665,18979,316631527,9893973,9397741,406825,
            ⟨10896445,250000000,2752116,346875000,60752468,168394133,70775000,
                3209659662,183588138,538674513,202941993⟩,
            [(66798,8),(86979,22)]⟩,
         ⟨493750000,15447,18979,386194027,2688329,2488709,428335,
            ⟨2960714,302000000,625641,506182200,82860308,204062747,85335000,
                15787790802,229011740,769543635,234749782⟩,
            [(52631,10),(86979,17)]⟩]⟩

private theorem iniStrip49_ok :
        stripTest coarse earlyBook 55485937 iniStrip49 = true := by
    decide +kernel

private def iniStrip50 : Strip :=
    ⟨75986947,12339,18231,
        ⟨37993473,59315625,348959475,0,0,⟨0,27916758,0,0,0,15478⟩,
            []⟩,299468473,
        [⟨348038854,12339,14282,261475000,23640611,22325697,0,
            ⟨26035915,199000000,8239848,219785550,56021224,123279820,56495000,
                900568010,175104411,343081623,175935982⟩,
            [(82282,5)]⟩,
         ⟨396609236,12339,16225,272051907,14400292,13841384,1225878,
            ⟨15859352,231000000,4343065,296153550,76024419,152216626,65455000,
                1932762656,213879843,458214056,192427640⟩,
            [(84225,6)]⟩,
         ⟨445179618,12824,18168,320622289,7070181,6649912,1402249,
            ⟨7786542,265000000,1854111,389748750,96131501,180179056,74975000,
                4927848126,261513314,606048943,211647084⟩,
            [(61810,8),(86168,17)]⟩,
         ⟨493750000,14767,18231,369192671,2688329,2488709,760335,
            ⟨2960714,302000000,625641,506182200,113777237,204062747,85335000,
                15787790802,311981084,769543635,234749782⟩,
            [(50145,10),(72120,16),(86231,30)]⟩]⟩

private theorem iniStrip50_ok :
        stripTest coarse earlyBook 55485937 iniStrip50 = true := by
    decide +kernel

private def iniStrip51 : Strip :=
    ⟨113980420,12616,16711,
        ⟨75986947,59315625,316521775,0,0,⟨0,25321742,0,0,0,15700⟩,
            []⟩,344386947,
        [⟨419068473,12616,15604,268400000,10522442,10072391,39392,
            ⟨11588592,247000000,2987137,338599950,52637407,164321955,69935000,
                2954751071,169278326,517179359,201244420⟩,
            [(45010,6),(56677,6),(83604,13)]⟩,
         ⟨456409236,12616,16711,305088053,5684879,5360027,1675453,
            ⟨6260879,274000000,1457752,416671800,116798984,184665869,77495000,
                6450340417,321552243,633860486,217048361⟩,
            [(50228,8),(84711,8)]⟩,
         ⟨475079618,13697,16711,342428816,3963193,3708128,2009487,
            ⟨4364750,288000000,968747,460339200,157407273,194243249,81415000,
                9982233943,482626430,697569867,225725619⟩,
            [(51480,9),(84711,16)]⟩,
         ⟨493750000,14443,16711,361099198,2688329,2488709,1475465,
            ⟨2960714,302000000,625641,506182200,166258876,204062747,85335000,
                15787790802,527294358,769543635,234749782⟩,
            [(49146,10),(65056,10),(84711,24)]⟩]⟩

private theorem iniStrip51_ok :
        stripTest coarse earlyBook 55485937 iniStrip51 = true := by
    decide +kernel

private def iniStrip52 : Strip :=
    ⟨132977157,13066,15191,
        ⟨113980420,59315625,287617150,0,0,⟨0,23009372,0,0,0,16063⟩,
            []⟩,393630420,
        [⟨443690210,13066,15069,279650000,7237311,6817099,1340698,
            ⟨7970606,264000000,1907239,386812800,93262455,179201573,74695000,
                4785272190,254116987,600153777,211055301⟩,
            [(54807,7),(83069,14)]⟩,
         ⟨468720105,13066,15191,310713053,4522536,4234240,1940883,
            ⟨4980766,283000000,1121129,444493950,143308457,191430364,80015000,
                8519472342,419160859,678221429,222587479⟩,
            [(52255,8),(83191,15)]⟩,
         ⟨493750000,13429,15191,335742948,2688329,2488709,1291231,
            ⟨2960714,302000000,625641,506182200,154265544,204062747,85335000,
                15787790802,467699328,769543635,234749782⟩,
            [(46034,9),(53764,9),(83191,16)]⟩]⟩

private theorem iniStrip52_ok :
        stripTest coarse earlyBook 55485937 iniStrip52 = true := by
    decide +kernel

private def iniStrip53 : Strip :=
    ⟨151973894,13350,14431,
        ⟨132977157,59315625,274419450,0,0,⟨0,21953556,0,0,0,16295⟩,
            []⟩,419727157,
        [⟨456738578,13350,14431,286750000,5685864,5347436,1705211,
            ⟨6261964,274000000,1453147,416671800,117862044,185333303,77495000,
                6450340417,324988770,638105236,217048361⟩,
            [(51806,7),(82431,15)]⟩,
         ⟨475244289,13350,14431,304764684,3963126,3703173,2022548,
            ⟨4364676,288000000,967075,460339200,158023528,194585352,81415000,
                9982233943,485609822,699960361,225725619⟩,
            [(48077,8),(65351,8),(82431,22)]⟩,
         ⟨493750000,13350,14431,323270395,2688329,2488709,1480521,
            ⟨2960714,302000000,625641,506182200,166575390,204062747,85335000,
                15787790802,528965963,769543635,234749782⟩,
            [(43764,9),(45690,9),(50143,9),(62713,9),(82431,22)]⟩]⟩

private theorem iniStrip53_ok :
        stripTest coarse earlyBook 55485937 iniStrip53 = true := by
    decide +kernel

private theorem iniBand12 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 55485937 59315625 :=
    band_ok s
        (joinZ
            (joinZ
                (strip_ok (t := iniStrip49) v s iniStrip49_ok)
                (strip_ok (t := iniStrip50) v s iniStrip50_ok))
            (joinZ
                (strip_ok (t := iniStrip51) v s iniStrip51_ok)
                (joinZ
                    (strip_ok (t := iniStrip52) v s iniStrip52_ok)
                    (strip_ok (t := iniStrip53) v s iniStrip53_ok))))
        (by decide +kernel)

private def iniStrip54 : Strip :=
    ⟨35569620,12855,19930,
        ⟨0,66975000,409191300,0,0,⟨0,32735304,0,0,0,16367⟩,
            []⟩,215500000,
        [⟨232890625,12855,19930,274375000,24136872,21529798,0,
            ⟨26582458,143000000,13078570,113491950,29172188,44845801,40815000,
                311092311,133873064,156589573,150403275⟩,
            [(45118,9),(55425,9),(87930,9)]⟩,
         ⟨250281250,12855,19930,274375000,25532579,24023276,0,
            ⟨28119580,151000000,13169366,126545550,37218714,54705055,43055000,
                354470699,145090448,172814841,153810325⟩,
            [(69634,9),(87930,22)]⟩,
         ⟨285062500,12855,19930,274375000,26195455,24801350,0,
            ⟨28849620,167000000,12064278,154783950,38493505,77360085,47535000,
                470130204,146951888,216755727,160857711⟩,
            [(87560,9),(87930,44)]⟩,
         ⟨354625000,12855,19930,274375000,18385434,17489268,0,
            ⟨20248275,207000000,6809117,237811950,33820335,120951931,58735000,
                1078460334,140242566,335187306,179921418⟩,
            [(69964,9),(87930,22)]⟩,
         ⟨424187500,12855,19930,319055380,7941997,8219859,330271,
            ⟨8746692,254000000,2410618,358063800,56195918,160749008,71895000,
                3589643548,175410575,499027032,205227719⟩,
            [(62275,9),(87930,16)]⟩,
         ⟨493750000,15544,19930,388617880,2170498,2175945,385056,
            ⟨2390416,305000000,547596,516288750,78841414,197727422,86175000,
                17466808228,219990492,722302775,236729985⟩,
            [(52396,10),(83059,17),(87930,41)]⟩]⟩

private theorem iniStrip54_ok :
        stripTest coarse earlyBook 59315625 iniStrip54 = true := by
    decide +kernel

private def iniStrip55 : Strip :=
    ⟨71139241,12933,18328,
        ⟨35569620,66975000,375164725,0,0,⟨0,30013178,0,0,0,16429⟩,
            []⟩,311894620,
        [⟨402822310,12933,16571,276325000,10807368,10300063,0,
            ⟨11902387,239000000,3479693,317021550,29490623,148949509,67695000,
                2381261543,134300042,443485576,196786658⟩,
            [(43617,7),(47329,7),(60387,7),(84571,14)]⟩,
         ⟨448286155,13267,18328,331683069,5375155,5495683,1303664,
            ⟨5919774,271000000,1523572,407597550,96443024,174438614,76655000,
                5890791726,262329259,572238766,215232790⟩,
            [(61754,8),(86328,17)]⟩,
         ⟨493750000,15085,18328,377146914,2170498,2175945,727261,
            ⟨2390416,305000000,547596,516288750,113946619,197727422,86175000,
                17466808228,312509972,722302775,236729985⟩,
            [(52208,10),(86244,16),(86328,45)]⟩]⟩

private theorem iniStrip55_ok :
        stripTest coarse earlyBook 59315625 iniStrip55 = true := by
    decide +kernel

private def iniStrip56 : Strip :=
    ⟨106708861,13166,16905,
        ⟨71139241,66975000,344189900,0,0,⟨0,27535192,0,0,0,16613⟩,
            []⟩,353289241,
        [⟨423519620,13166,15976,282150000,8123297,8369262,331844,
            ⟨8946362,253000000,2457917,355249950,55821522,161377022,71615000,
                3490044222,174755073,502170853,204653885⟩,
            [(48780,7),(83976,7)]⟩,
         ⟨458634810,13166,16905,316810759,4406551,4503620,1519744,
            ⟨4853029,279000000,1220304,432017550,115916860,179091091,78895000,
                7520182507,318728227,599491081,220108408⟩,
            [(51878,8),(84905,9)]⟩,
         ⟨493750000,14077,16905,351925949,2170498,2175945,918460,
            ⟨2390416,305000000,547596,516288750,131000285,197727422,86175000,
                17466808228,370618428,722302775,236729985⟩,
            [(45267,9),(49255,9),(60954,9),(84905,23)]⟩]⟩

private theorem iniStrip56_ok :
        stripTest coarse earlyBook 59315625 iniStrip56 = true := by
    decide +kernel

private def iniStrip57 : Strip :=
    ⟨142278482,13545,15482,
        ⟨106708861,66975000,316167350,0,0,⟨0,25293388,0,0,0,16915⟩,
            []⟩,398333861,
        [⟨446041930,13545,15454,291625000,5504295,5666671,1190435,
            ⟨6061998,270000000,1579326,404595000,91406169,171998725,76375000,
                5716546746,249443361,558445727,214630981⟩,
            [(47423,7),(67365,7),(83454,22)]⟩,
         ⟨469895965,13545,15482,303763448,3579701,3628261,1730604,
            ⟨3942401,287000000,959329,457147950,140383563,185652684,81135000,
                9668705252,407078409,640146481,225094472⟩,
            [(46153,8),(55615,9),(83482,16)]⟩,
         ⟨481822982,13545,15482,327617483,2803262,2827399,1841080,
            ⟨3087292,296000000,729084,486268800,167830927,191642503,83655000,
                12937148573,535649193,679661729,230838929⟩,
            [(44053,9),(46329,9),(52070,9),(72738,16),(83482,28)]⟩,
         ⟨487786491,13581,15482,339544500,2436994,2463199,1835580,
            ⟨2683913,301000000,627541,502835550,181468078,193635023,85055000,
                15268172108,613911614,693339943,234093402⟩,
            [(43352,9),(43906,9),(45063,9),(47601,9),(53852,9),(77323,16),(83482,35)]⟩,
         ⟨490768245,13820,15482,345508009,2300663,2316010,1866921,
            ⟨2533769,303000000,586420,509539950,189510563,195675872,85615000,
                16326905763,665325116,707635342,235408002⟩,
            [(43695,9),(44453,9),(46034,9),(49556,9),(58802,9),(83482,16)]⟩,
         ⟨493750000,13939,15482,348489763,2170498,2175945,1785659,
            ⟨2390416,305000000,547596,516288750,191529617,197727422,86175000,
                17466808228,678894919,722302775,236729985⟩,
            [(43667,9),(44116,9),(45014,9),(46874,9),(51031,9),(62728,16),(83482,23)]⟩]⟩

private theorem iniStrip57_ok :
        stripTest coarse earlyBook 59315625 iniStrip57 = true := by
    decide +kernel

private theorem iniBand13 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 59315625 66975000 :=
    band_ok s
        (joinZ
            (joinZ
                (strip_ok (t := iniStrip54) v s iniStrip54_ok)
                (strip_ok (t := iniStrip55) v s iniStrip55_ok))
            (joinZ
                (strip_ok (t := iniStrip56) v s iniStrip56_ok)
                (strip_ok (t := iniStrip57) v s iniStrip57_ok)))
        (by decide +kernel)

private def iniStrip58 : Strip :=
    ⟨3840239,13996,21000,
        ⟨0,97612500,493995200,0,0,⟨0,39519616,0,0,0,19759⟩,
            []⟩,215500000,
        [⟨219847656,13996,21000,302900000,11759612,13093851,0,
            ⟨12951114,152000000,8060853,128227200,22378988,25548340,43335000,
                360482059,125080818,129108559,154241598⟩,
            [(43948,18),(44718,18),(46074,18),(48607,18),(53947,18),(69168,18),(89000,24)]⟩,
         ⟨224195312,13996,21000,302900000,12311567,13873632,0,
            ⟨13558994,153000000,8330896,129919950,24800781,28131688,43615000,
                366636058,128146995,132487337,154674079⟩,
            [(47384,18),(56206,18),(89000,18)]⟩,
         ⟨232890625,13996,21000,302900000,13175244,14872587,0,
            ⟨14510180,156000000,8709088,135064800,25810834,32812534,44455000,
                385992596,129447906,138836298,155978814⟩,
            [(50277,18),(70459,18),(89000,24)]⟩,
         ⟨250281250,13996,21000,302900000,14343299,16299836,0,
            ⟨15796584,163000000,9042838,147457950,27110083,42279993,46415000,
                436919814,131140730,152622892,159066156⟩,
            [(56577,18),(89000,18)]⟩,
         ⟨285062500,13996,21000,302900000,14804979,17098817,0,
            ⟨16305042,179000000,8439195,177827550,28199643,62433360,50895000,
                591963920,132577399,186700138,166354356⟩,
            [(69305,18),(89000,24)]⟩,
         ⟨354625000,13996,21000,302900000,10075702,11906783,0,
            ⟨11096588,219000000,4710432,266183550,24221610,102087481,62095000,
                1432255404,127406949,277562185,186069487⟩,
            [(75831,18),(89000,29)]⟩,
         ⟨424187500,14031,21000,350784761,4226247,5533641,187963,
            ⟨4654457,265000000,1629383,389748750,44581156,140640664,74975000,
                4927848126,156175715,408126358,211647084⟩,
            [(62991,11),(89000,24)]⟩,
         ⟨493750000,16813,21000,420347261,1089632,1397749,236986,
            ⟨1200035,316000000,353160,554200800,64960171,175352597,89255000,
                25518990674,191477805,577492905,244134716⟩,
            [(57849,18),(89000,24)]⟩]⟩

private theorem iniStrip58_ok :
        stripTest coarse earlyBook 66975000 iniStrip58 = true := by
    decide +kernel

private def iniStrip59 : Strip :=
    ⟨7680478,13997,19597,
        ⟨3840239,97612500,490169900,0,0,⟨0,39213592,0,0,0,19760⟩,
            []⟩,306765239,
        [⟨400257619,13997,17737,302925000,6090473,7146803,0,
            ⟨6707569,248000000,2493045,341347200,19166111,128662224,70215000,
                3037050783,121125997,362053658,201808694⟩,
            [(53682,8),(85737,15)]⟩,
         ⟨493750000,15703,19597,392577141,1089632,1397749,85397,
            ⟨1200035,316000000,353160,554200800,39401373,175352597,89255000,
                25518990674,148292091,577492905,244134716⟩,
            [(45818,10),(46985,10),(49293,10),(54680,17),(71437,18),(87597,30)]⟩]⟩

private theorem iniStrip59_ok :
        stripTest coarse earlyBook 66975000 iniStrip59 = true := by
    decide +kernel

private def iniStrip60 : Strip :=
    ⟨15360957,13999,19443,
        ⟨7680478,97612500,486374425,0,0,⟨0,38909954,0,0,0,19762⟩,
            []⟩,310655478,
        [⟨402202739,13999,17661,302975000,5841131,6954526,0,
            ⟨6432963,250000000,2392089,346875000,20418933,128569490,70775000,
                3209659662,122653036,361718067,202941993⟩,
            [(51688,8),(85661,14)]⟩,
         ⟨447976369,15473,19443,386841782,2805592,3652366,808775,
            ⟨3089858,282000000,1017393,441358200,80190277,152892261,79735000,
                8256468116,222977966,461320393,221965106⟩,
            [(80033,9),(87443,37)]⟩,
         ⟨493750000,17304,19443,432615412,1089632,1397749,446261,
            ⟨1200035,316000000,353160,554200800,96668579,175352597,89255000,
                25518990674,262921623,577492905,244134716⟩,
            [(65461,18),(87443,31)]⟩]⟩

private theorem iniStrip60_ok :
        stripTest coarse earlyBook 66975000 iniStrip60 = true := by
    decide +kernel

private def iniStrip61 : Strip :=
    ⟨30721914,14009,19136,
        ⟨15360957,97612500,478873025,0,0,⟨0,38309842,0,0,0,19769⟩,
            []⟩,318585957,
        [⟨406167978,14009,17513,303225000,5613064,6848651,0,
            ⟨6181788,252000000,2260602,352447200,24606978,131911099,71335000,
                3393585077,127898882,374009492,204081656⟩,
            [(49439,8),(80526,8),(85513,39)]⟩,
         ⟨449958989,15017,19136,375446064,2734279,3543728,865597,
            ⟨3011320,283000000,982572,444493950,84195447,154707938,80015000,
                8519472342,232089868,469772985,222587479⟩,
            [(66904,9),(87136,25)]⟩,
         ⟨493750000,16769,19136,419237075,1089632,1397749,467273,
            ⟨1200035,316000000,353160,554200800,99594810,175352597,89255000,
                25518990674,270728991,577492905,244134716⟩,
            [(57005,18),(87136,24)]⟩]⟩

private theorem iniStrip61_ok :
        stripTest coarse earlyBook 66975000 iniStrip61 = true := by
    decide +kernel

private def iniStrip62 : Strip :=
    ⟨61443829,14050,18522,
        ⟨30721914,97612500,464227675,0,0,⟨0,37138214,0,0,0,19797⟩,
            []⟩,334971914,
        [⟨414360957,14050,17226,304250000,4939299,6320461,0,
            ⟨5439756,258000000,1952012,369430200,32881950,135690557,73015000,
                4021749099,138932706,388415544,207539190⟩,
            [(43621,8),(43836,8),(44494,8),(46607,8),(54590,8),(85226,14)]⟩,
         ⟨454055478,14116,18522,352917128,2530861,3276669,929664,
            ⟨2787291,286000000,900249,453967800,91444771,156746673,80855000,
                9366063656,249539669,479448707,224465089⟩,
            [(48681,9),(70639,9),(86522,29)]⟩,
         ⟨473902739,15704,18522,392611649,1687317,2178051,1109714,
            ⟨1858278,301000000,573288,502835550,130014186,165919233,85055000,
                15268172108,366981724,525506478,234093402⟩,
            [(53531,10),(86522,17)]⟩,
         ⟨493750000,16498,18522,412458910,1089632,1397749,781709,
            ⟨1200035,316000000,353160,554200800,138379677,175352597,89255000,
                25518990674,399002211,577492905,244134716⟩,
            [(50970,18),(69913,18),(86522,31)]⟩]⟩

private theorem iniStrip62_ok :
        stripTest coarse earlyBook 66975000 iniStrip62 = true := by
    decide +kernel

private def iniStrip63 : Strip :=
    ⟨92165744,14210,17293,
        ⟨61443829,97612500,436357950,0,0,⟨0,34908636,0,0,0,19912⟩,
            []⟩,369693829,
        [⟨400707871,14210,15451,308250000,5960576,7851145,1583124,
            ⟨6564511,249000000,2451214,344105550,80846852,127734794,70495000,
                3121989339,224446800,358711386,202374550⟩,
            [(80310,7),(83451,36)]⟩,
         ⟨431721914,14210,16692,308542127,3763976,4906311,1449652,
            ⟨4145347,270000000,1418774,404595000,94819239,145154575,76375000,
                5716546746,258103993,426970933,214630981⟩,
            [(55781,8),(84692,16)]⟩,
         ⟨447228935,14210,17293,339556170,2876775,3730647,1824444,
            ⟨3168254,281000000,1040780,438233550,126079880,153357927,79455000,
                8002471306,352823872,463473615,221344473⟩,
            [(50460,9),(85293,16)]⟩,
         ⟨462735957,14210,17293,355063191,2104093,2732590,1430951,
            ⟨2317282,293000000,736747,476461950,132015433,159897138,82815000,
                11728648132,374399915,494794026,228908003⟩,
            [(45359,10),(50121,10),(69134,16),(85293,24)]⟩,
         ⟨470489467,14822,17293,370570213,1833167,2358963,1542656,
            ⟨2018906,298000000,625315,492862200,150615543,165127021,84215000,
                13818895673,450936088,521359799,232135253⟩,
            [(46207,10),(51592,10),(74696,17),(85293,30)]⟩,
         ⟨478242978,15132,17293,378323723,1549048,1992183,1341430,
            ⟨1705999,304000000,519558,512908800,153839022,168501416,85895000,
                16886304475,465708735,539252730,236068068⟩,
            [(45589,10),(48034,10),(55161,10),(85293,17)]⟩,
         ⟨485996489,15443,17293,386077234,1302430,1673251,1159603,
            ⟨1434394,310000000,429460,533355000,157096634,171909941,87575000,
                20717213138,481129530,557950136,240067513⟩,
            [(45066,10),(45351,10),(46019,10),(47634,10),(51870,17),(67391,17),(85293,30)]⟩,
         ⟨489873244,15753,17293,393830745,1192030,1530347,1162054,
            ⟨1312808,313000000,389696,543727950,166099208,173627002,88415000,
                22981611756,526453110,567613203,242092573⟩,
            [(45349,11),(45568,11),(46071,11),(47254,11),(50296,18),(59874,18),(85293,24)]⟩,
         ⟨491811622,15908,17293,397707500,1124327,1449701,1137961,
            ⟨1238245,315000000,367785,550698750,169722616,173506041,88975000,
                24640770471,545878458,566927028,243452095⟩,
            [(45500,11),(45707,11),(46178,11),(47272,11),(50071,18),(58599,18),(85293,24)]⟩,
         ⟨493750000,15985,17293,399645878,1089632,1397749,1117945,
            ⟨1200035,316000000,353160,554200800,171548982,175352597,89255000,
                25518990674,555939796,577492905,244134716⟩,
            [(45525,11),(45614,11),(45813,11),(46262,11),(47295,11),(49921,18),(57725,18),
                (85293,24)]⟩]⟩

private theorem iniStrip63_ok :
        stripTest coarse earlyBook 66975000 iniStrip63 = true := by
    decide +kernel

private def iniStrip64 : Strip :=
    ⟨107526701,14473,16064,
        ⟨92165744,97612500,410353700,0,0,⟨0,32828296,0,0,0,20100⟩,
            []⟩,406990744,
        [⟨450370372,14473,16064,314825000,2666353,3476872,837448,
            ⟨2936512,284000000,963394,447640800,83953314,153619009,80295000,
                8791830230,231528582,464685242,223211597⟩,
            [(44982,8),(48036,8),(59607,8),(84064,16)]⟩,
         ⟨472060186,14473,16064,342843671,1736383,2250428,1079728,
            ⟨1912315,300000000,594736,499500000,125492431,164306128,84775000,
                14767294542,350757288,517097512,233438857⟩,
            [(44246,9),(44919,9),(46640,9),(51489,9),(71277,16),(84064,29)]⟩,
         ⟨477482639,14581,16064,364533485,1550822,2005538,1391178,
            ⟨1707953,304000000,523983,512908800,156755455,167034055,85895000,
                16886304475,479490814,531397717,236068068⟩,
            [(45079,10),(47478,10),(53981,10),(82743,16),(84064,40)]⟩,
         ⟨482905093,14798,16064,369955938,1381890,1782705,1267710,
            ⟨1521905,308000000,460529,526495200,159420226,169784444,87015000,
                19343702364,492439912,546216068,238726892⟩,
            [(44981,10),(46543,10),(50380,10),(62313,17),(84064,23)]⟩,
         ⟨488327546,15015,16064,375378392,1228514,1580564,1151895,
            ⟨1352988,312000000,403777,540259200,162107458,172557290,88135000,
                22198104610,505852319,561573737,241415662⟩,
            [(44903,10),(45763,10),(47716,10),(52527,10),(69216,17),(84064,29)]⟩,
         ⟨493750000,15232,16064,380800845,1089632,1397749,1043660,
            ⟨1200035,316000000,353160,554200800,164817147,175352597,89255000,
                25518990674,519746741,577492905,244134716⟩,
            [(44844,10),(45081,10),(45587,10),(46689,10),(49200,10),(55773,17),(82540,17),
                (84064,40)]⟩]⟩

private theorem iniStrip64_ok :
        stripTest coarse earlyBook 66975000 iniStrip64 = true := by
    decide +kernel

private def iniStrip65 : Strip :=
    ⟨115207180,14642,15449,
        ⟨107526701,97612500,398035625,0,0,⟨0,31842850,0,0,0,20222⟩,
            []⟩,426576701,
        [⟨460163350,14642,15449,319050000,2219788,2882306,983247,
            ⟨2444700,291000000,781454,469979550,102014783,158820127,82255000,
                10992469058,277360476,489493634,227629701⟩,
            [(45716,9),(50419,9),(71111,15),(83449,29)]⟩,
         ⟨476956675,14642,15449,344956170,1593680,2049763,1139917,
            ⟨1755154,303000000,536009,509539950,137086769,167948133,85615000,
                16326905763,393876685,536277375,235408002⟩,
            [(45096,9),(47458,9),(54106,9),(83449,16)]⟩,
         ⟨485353337,14642,15449,361749495,1303903,1683156,1134450,
            ⟨1436016,310000000,432650,533355000,154703649,170655801,87575000,
                20717213138,469752837,550996357,240067513⟩,
            [(44399,10),(44959,10),(46210,10),(49169,10),(57271,10),(83449,17)]⟩,
         ⟨489551668,14805,15449,370146157,1192773,1534996,1149861,
            ⟨1313626,313000000,391171,543727950,164866484,172996228,88415000,
                22981611756,520003232,564044115,242092573⟩,
            [(44734,10),(45649,10),(47675,10),(52553,10),(68613,17),(83449,29)]⟩,
         ⟨493750000,14973,15449,374344488,1089632,1397749,1069210,
            ⟨1200035,316000000,353160,554200800,167167008,175352597,89255000,
                25518990674,532104696,577492905,244134716⟩,
            [(44808,10),(45502,10),(46980,10),(50318,10),(59463,17),(83449,23)]⟩]⟩

private theorem iniStrip65_ok :
        stripTest coarse earlyBook 66975000 iniStrip65 = true := by
    decide +kernel

private def iniStrip66 : Strip :=
    ⟨119047419,14735,15142,
        ⟨115207180,97612500,392044200,0,0,⟨0,31363536,0,0,0,20290⟩,
            []⟩,436582180,
        [⟨465166090,14735,15142,321375000,1993563,2591980,1019759,
            ⟨2195553,295000000,695218,482988750,111252601,160708565,83375000,
                12519687525,304203291,498825252,230193484⟩,
            [(45878,9),(50616,9),(70463,15),(83142,29)]⟩,
         ⟨479458045,14735,15142,346118671,1505633,1937167,1144406,
            ⟨1658186,305000000,503947,516288750,142375129,168917633,86175000,
                17466808228,415266913,541501868,236729985⟩,
            [(45383,9),(48183,9),(56103,9),(83142,17)]⟩,
         ⟨486604022,14735,15142,360410626,1266265,1634737,1134288,
            ⟨1394564,311000000,419136,536801550,157498527,171144088,87855000,
                21443689522,483067047,553693380,240740644⟩,
            [(44810,10),(46067,10),(48973,10),(56690,10),(83142,17)]⟩,
         ⟨490177011,14735,15142,367556603,1191287,1525905,1173611,
            ⟨1311990,313000000,388293,543727950,167267879,174223898,88415000,
                22981611756,532641706,571011396,242092573⟩,
            [(44824,10),(46071,10),(48846,10),(55753,10),(83142,17)]⟩,
         ⟨493750000,14845,15142,371129592,1089632,1397749,1082511,
            ⟨1200035,316000000,353160,554200800,168373853,175352597,89255000,
                25518990674,538565281,577492905,244134716⟩,
            [(44774,10),(45654,10),(47519,10),(51775,10),(64378,17),(83142,24)]⟩]⟩

private theorem iniStrip66_ok :
        stripTest coarse earlyBook 66975000 iniStrip66 = true := by
    decide +kernel

private def iniStrip67 : Strip :=
    ⟨120967539,14784,14989,
        ⟨119047419,97612500,389089925,0,0,⟨0,31127194,0,0,0,20325⟩,
            []⟩,441647419,
        [⟨467698709,14784,14989,322600000,1937377,2496950,1085942,
            ⟨2133675,296000000,665872,486268800,117733098,163616480,83655000,
                12937148573,324569980,513543628,230838929⟩,
            [(46395,9),(52629,9),(82989,15)]⟩,
         ⟨480724354,14784,14989,346731170,1463114,1882528,1146638,
            ⟨1611359,306000000,488453,519679800,145112923,169433730,86455000,
                18069273649,426793128,544303767,237393758⟩,
            [(45536,9),(48565,9),(57159,16),(82989,17)]⟩,
         ⟨487237177,14784,14989,359756815,1264838,1625222,1158790,
            ⟨1392993,311000000,416084,536801550,159875278,172380462,87855000,
                21443689522,494685876,560581595,240740644⟩,
            [(45116,10),(46953,10),(51356,10),(65090,17),(82989,24)]⟩,
         ⟨493750000,14784,14989,366269638,1089632,1397749,1021385,
            ⟨1200035,316000000,353160,554200800,162738048,175352597,89255000,
                25518990674,509052252,577492905,244134716⟩,
            [(44494,10),(44920,10),(45797,10),(47666,10),(51960,10),(64994,17),(82989,24)]⟩]⟩

private theorem iniStrip67_ok :
        stripTest coarse earlyBook 66975000 iniStrip67 = true := by
    decide +kernel

private def iniStrip68 : Strip :=
    ⟨122887659,14809,14912,
        ⟨120967539,97612500,387623075,0,0,⟨0,31009846,0,0,0,20343⟩,
            []⟩,444192539,
        [⟨468971269,14809,14912,323225000,1885001,2429706,1093199,
            ⟨2075992,297000000,646189,489559950,120244322,164136352,83935000,
                13370013586,332823862,516220349,231486183⟩,
            [(46057,9),(51018,9),(71794,15),(82912,29)]⟩,
         ⟨481360634,14809,14912,346083610,1423031,1839492,1123011,
            ⟨1567214,307000000,476748,523081950,145602541,168729051,86735000,
                18694594302,428887908,540481656,238059392⟩,
            [(45115,9),(46990,9),(51770,9),(68919,16),(82912,29)]⟩,
         ⟨487555317,14809,14912,358472975,1264053,1620358,1171133,
            ⟨1392128,311000000,414532,536801550,161076239,173003379,87855000,
                21443689522,500662678,564084451,240740644⟩,
            [(44906,10),(46204,10),(49187,10),(57107,17),(82912,17)]⟩,
         ⟨490652658,14809,14912,364667658,1158184,1492249,1142948,
            ⟨1275533,314000000,379452,547207800,167174037,173194197,88695000,
                23795414815,532142099,565161854,242771383⟩,
            [(44719,10),(45569,10),(47391,10),(51600,10),(64159,17),(82912,24)]⟩,
         ⟨493750000,14809,14912,367764999,1089632,1397749,1092711,
            ⟨1200035,316000000,353160,554200800,169294708,175352597,89255000,
                25518990674,543547591,577492905,244134716⟩,
            [(44537,10),(44995,10),(45932,10),(47915,10),(52453,10),(66306,17),(82912,24)]⟩]⟩

private theorem iniStrip68_ok :
        stripTest coarse earlyBook 66975000 iniStrip68 = true := by
    decide +kernel

private theorem iniBand14 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 66975000 97612500 :=
    band_ok s
        (joinZ
            (joinZ
                (joinZ
                    (strip_ok (t := iniStrip58) v s iniStrip58_ok)
                    (strip_ok (t := iniStrip59) v s iniStrip59_ok))
                (joinZ
                    (strip_ok (t := iniStrip60) v s iniStrip60_ok)
                    (joinZ
                        (strip_ok (t := iniStrip61) v s iniStrip61_ok)
                        (strip_ok (t := iniStrip62) v s iniStrip62_ok))))
            (joinZ
                (joinZ
                    (strip_ok (t := iniStrip63) v s iniStrip63_ok)
                    (joinZ
                        (strip_ok (t := iniStrip64) v s iniStrip64_ok)
                        (strip_ok (t := iniStrip65) v s iniStrip65_ok)))
                (joinZ
                    (strip_ok (t := iniStrip66) v s iniStrip66_ok)
                    (joinZ
                        (strip_ok (t := iniStrip67) v s iniStrip67_ok)
                        (strip_ok (t := iniStrip68) v s iniStrip68_ok)))))
        (by decide +kernel)

private def iniStrip69 : Strip :=
    ⟨11331092,17845,21000,
        ⟨0,128250000,566237600,0,0,⟨0,45299008,0,0,0,22649⟩,
            []⟩,215500000,
        [⟨232890625,17845,21000,399125000,5668845,7373584,0,
            ⟨6243221,173000000,4670641,166105950,10024688,19907223,49215000,
                526488604,110544380,122027011,163582948⟩,
            [(49193,18),(51436,24),(53240,24),(54623,29),(55915,29),(57078,29),(58336,33),
                (59773,33),(61427,33),(63347,33),(65600,33),(68278,33),
                (71516,33),(75523,33),(80650,33),(89000,38)]⟩,
         ⟨250281250,17845,21000,399125000,6471161,9040629,0,
            ⟨7126829,180000000,5135272,179820000,15525672,27413971,51175000,
                603876790,116795777,131539857,166820801⟩,
            [(73397,18),(89000,33)]⟩,
         ⟨285062500,17845,21000,399125000,7007383,10026133,0,
            ⟨7717382,195000000,5092272,211038750,16960893,45017460,55375000,
                825143810,118484141,156858604,173976492⟩,
            [(89000,18)]⟩,
         ⟨354625000,17845,21000,399125000,4856193,7236203,0,
            ⟨5348230,233000000,2931769,301303950,15043297,82099156,66015000,
                2034915729,116233740,227275230,193508258⟩,
            [(89000,18)]⟩,
         ⟨493750000,17845,21000,399125000,478233,711435,0,
            ⟨526688,329000000,204944,600737550,3644356,150641222,92895000,
                40641528258,103711577,451051898,253184934⟩,
            [(58520,18),(83706,29),(89000,42)]⟩]⟩

private theorem iniStrip69_ok :
        stripTest coarse earlyBook 97612500 iniStrip69 = true := by
    decide +kernel

private def iniStrip70 : Strip :=
    ⟨22662184,17850,19297,
        ⟨11331092,128250000,555019875,0,0,⟨0,44401590,0,0,0,22654⟩,
            []⟩,410581092,
        [⟨493750000,17850,19297,399250000,478233,807177,75248,
            ⟨526688,329000000,204944,600737550,36937884,150641222,92895000,
                40641528258,144683562,451051898,253184934⟩,
            [(87297,18)]⟩]⟩

private theorem iniStrip70_ok :
        stripTest coarse earlyBook 97612500 iniStrip70 = true := by
    decide +kernel

private def iniStrip71 : Strip :=
    ⟨45324368,17868,18844,
        ⟨22662184,128250000,544028725,0,0,⟨0,43522298,0,0,0,22667⟩,
            []⟩,422362184,
        [⟨493750000,17868,18844,399700000,478233,807177,119217,
            ⟨526688,329000000,204944,600737550,48376561,150641222,92895000,
                40641528258,162217139,451051898,253184934⟩,
            [(83699,18),(86844,43)]⟩]⟩

private theorem iniStrip71_ok :
        stripTest coarse earlyBook 97612500 iniStrip71 = true := by
    decide +kernel

private theorem iniBand15 (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 97612500 128250000 :=
    band_ok s
        (joinZ
            (strip_ok (t := iniStrip69) v s iniStrip69_ok)
            (joinZ
                (strip_ok (t := iniStrip70) v s iniStrip70_ok)
                (strip_ok (t := iniStrip71) v s iniStrip71_ok)))
        (by decide +kernel)

private theorem iniBan (s : State q coarse Z H)
        (v : ReadyBook q earlyBook) : Banned H 5700000 128250000 :=
    (joinH
        (joinH
            (joinH
                (joinH (iniBand0 s v) (iniBand1 s v))
                (joinH (iniBand2 s v) (iniBand3 s v)))
            (joinH
                (joinH (iniBand4 s v) (iniBand5 s v))
                (joinH (iniBand6 s v) (iniBand7 s v))))
        (joinH
            (joinH
                (joinH (iniBand8 s v) (iniBand9 s v))
                (joinH (iniBand10 s v) (iniBand11 s v)))
            (joinH
                (joinH (iniBand12 s v) (iniBand13 s v))
                (joinH (iniBand14 s v) (iniBand15 s v)))))

private def latePrice0 : Offer :=
    ⟨⟨128750,8414857,0,57282580,
        [84378,80801,79094,77940,77054,76326,75703,75153,74657,74202,73779,73381,73003,
            72642,72294,71956,71626,71302,70982,70664,70348,70030,69710,69386,
            69057,68719,68371,68011,67634,67237,66815,66362,65867,65319,64698,
            63974,63093,61945,60251,56707]⟩,0⟩

private theorem latePrice0_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice0) :=
    late_offer f latePrice0 ⟨7720,1928765⟩ 6798473 83804042
        (by decide +kernel) (by decide +kernel)

private def latePrice1 : Offer :=
    ⟨⟨131500,6951898,0,47070209,
        [85358,81856,80185,79055,78187,77475,76865,76326,75840,75395,74981,74591,74222,
            73868,73527,73196,72873,72556,72242,71931,71621,71310,70997,70680,
            70357,70027,69686,69333,68964,68576,68163,67718,67234,66697,66090,
            65380,64517,63394,61734,58263]⟩,0⟩

private theorem latePrice1_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice1) :=
    late_offer f latePrice1 ⟨7720,1928765⟩ 5571195 71584805
        (by decide +kernel) (by decide +kernel)

private def latePrice2 : Offer :=
    ⟨⟨128750,5915178,0,77563402,
        [86308,82729,81021,79865,78979,78250,77627,77076,76580,76124,75701,75303,74925,
            74564,74215,73877,73546,73222,72902,72584,72267,71950,71630,71305,
            70975,70638,70290,69929,69552,69155,68732,68278,67784,67235,66614,
            65889,65007,63859,62163,58617]⟩,0⟩

private theorem latePrice2_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice2) :=
    late_offer f latePrice2 ⟨7720,1928765⟩ 4723816 61768089
        (by decide +kernel) (by decide +kernel)

private def latePrice3 : Offer :=
    ⟨⟨129000,5815695,0,76209370,
        [86393,82821,81116,79962,79077,78351,77728,77179,76683,76229,75806,75409,75032,
            74671,74323,73986,73656,73332,73013,72695,72379,72062,71743,71419,
            71090,70753,70405,70045,69669,69273,68851,68398,67904,67357,66737,
            66014,65133,63987,62294,58755]⟩,0⟩

private theorem latePrice3_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice3) :=
    late_offer f latePrice3 ⟨7720,1928765⟩ 4640969 60905561
        (by decide +kernel) (by decide +kernel)

private def latePrice4 : Offer :=
    ⟨⟨131500,4896377,0,63747786,
        [87248,83744,82071,80940,80072,79359,78748,78209,77723,77277,76863,76473,76103,
            75749,75408,75077,74753,74436,74122,73811,73501,73190,72877,72559,
            72236,71905,71564,71211,70842,70453,70040,69595,69111,68574,67965,
            67256,66392,65268,63607,60134]⟩,0⟩

private theorem latePrice4_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice4) :=
    late_offer f latePrice4 ⟨7720,1928765⟩ 3878458 52775684
        (by decide +kernel) (by decide +kernel)

private def latePrice5 : Offer :=
    ⟨⟨134500,3958720,0,51165406,
        [88294,84868,83233,82127,81279,80582,79985,79458,78982,78546,78141,77760,77399,
            77053,76719,76395,76079,75768,75462,75158,74854,74550,74244,73933,
            73617,73294,72961,72615,72254,71874,71470,71035,70562,70036,69442,
            68748,67903,66804,65180,61783]⟩,0⟩

private theorem latePrice5_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice5) :=
    late_offer f latePrice5 ⟨7720,1928765⟩ 3107182 44149342
        (by decide +kernel) (by decide +kernel)

private def latePrice6 : Offer :=
    ⟨⟨137750,3121366,0,40042454,
        [89450,86106,84510,83430,82601,81921,81338,80823,80359,79934,79538,79166,78813,
            78475,78149,77833,77524,77221,76922,76625,76328,76031,75732,75429,
            75121,74805,74479,74142,73790,73418,73024,72599,72137,71624,71043,
            70365,69541,68467,66881,63564]⟩,0⟩

private theorem latePrice6_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice6) :=
    late_offer f latePrice6 ⟨7720,1928765⟩ 2425068 36100667
        (by decide +kernel) (by decide +kernel)

private def latePrice7 : Offer :=
    ⟨⟨141500,2350592,0,29909746,
        [90812,87557,86004,84952,84146,83483,82916,82415,81963,81549,81164,80802,80458,
            80129,79812,79504,79203,78908,78617,78327,78039,77750,77458,77163,
            76863,76556,76239,75910,75567,75206,74821,74408,73958,73458,72893,
            72233,71430,70385,68840,65611]⟩,0⟩

private theorem latePrice7_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice7) :=
    late_offer f latePrice7 ⟨7720,1928765⟩ 1804157 28330799
        (by decide +kernel) (by decide +kernel)

private def latePrice8 : Offer :=
    ⟨⟨130000,3810032,0,95008887,
        [88620,85072,83379,82234,81355,80634,80016,79470,78978,78527,78107,77713,77338,
            76980,76634,76299,75972,75650,75333,75018,74704,74389,74072,73751,
            73424,73089,72744,72386,72012,71619,71200,70750,70260,69717,69101,
            68383,67508,66370,64689,61174]⟩,0⟩

private theorem latePrice8_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice8) :=
    late_offer f latePrice8 ⟨7720,1928765⟩ 2995754 42217570
        (by decide +kernel) (by decide +kernel)

private def latePrice9 : Offer :=
    ⟨⟨132250,3264478,0,80828668,
        [89362,85875,84211,83086,82222,81512,80905,80368,79885,79441,79029,78641,78273,
            77921,77581,77251,76930,76614,76302,75992,75683,75374,75062,74746,
            74425,74096,73756,73405,73038,72651,72239,71797,71315,70781,70175,
            69469,68610,67491,65838,62383]⟩,0⟩

private theorem latePrice9_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice9) :=
    late_offer f latePrice9 ⟨7720,1928765⟩ 2549488 37069814
        (by decide +kernel) (by decide +kernel)

private def latePrice10 : Offer :=
    ⟨⟨134750,2737273,0,67265265,
        [90202,86780,85147,84043,83195,82499,81902,81376,80901,80466,80061,79681,79319,
            78974,78640,78317,78001,77691,77385,77081,76778,76474,76168,75858,
            75543,75220,74887,74542,74181,73801,73398,72964,72490,71966,71372,
            70679,69835,68737,67115,63723]⟩,0⟩

private theorem latePrice10_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice10) :=
    late_offer f latePrice10 ⟨7720,1928765⟩ 2121372 31932363
        (by decide +kernel) (by decide +kernel)

private def latePrice11 : Offer :=
    ⟨⟨137500,2243184,0,54686940,
        [91143,87791,86191,85108,84278,83595,83011,82495,82030,81603,81207,80834,80480,
            80141,79814,79497,79188,78884,78584,78286,77989,77691,77391,77088,
            76778,76462,76136,75797,75444,75072,74676,74251,73787,73273,72691,
            72011,71185,70108,68518,65194]⟩,0⟩

private theorem latePrice11_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice11) :=
    late_offer f latePrice11 ⟨7720,1928765⟩ 1723446 26946658
        (by decide +kernel) (by decide +kernel)

private def latePrice12 : Offer :=
    ⟨⟨140500,1793885,0,43377453,
        [92191,88911,87345,86286,85473,84805,84233,83728,83273,82856,82467,82102,81756,
            81424,81105,80795,80492,80194,79901,79609,79318,79027,78734,78436,
            78134,77824,77504,77173,76828,76463,76076,75660,75206,74703,74133,
            73468,72659,71605,70049,66795]⟩,0⟩

private theorem latePrice12_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice12) :=
    late_offer f latePrice12 ⟨7720,1928765⟩ 1364921 22240297
        (by decide +kernel) (by decide +kernel)

private def latePrice13 : Offer :=
    ⟨⟨133000,2212680,0,99911705,
        [91339,87870,86214,85095,84235,83529,82925,82391,81910,81468,81058,80672,80306,
            79955,79618,79290,78969,78655,78345,78037,77729,77421,77111,76797,
            76477,76149,75812,75462,75097,74712,74302,73862,73383,72851,72249,
            71546,70691,69578,67933,64495]⟩,0⟩

private theorem latePrice13_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice13) :=
    late_offer f latePrice13 ⟨7720,1928765⟩ 1704431 26351001
        (by decide +kernel) (by decide +kernel)

private def latePrice14 : Offer :=
    ⟨⟨135250,1889715,0,84651260,
        [92070,88659,87031,85930,85085,84391,83796,83271,82798,82364,81961,81581,81221,
            80876,80544,80222,79907,79598,79292,78989,78687,78384,78079,77770,
            77456,77134,76802,76458,76098,75720,75317,74885,74413,73890,73298,
            72607,71766,70671,69054,65672]⟩,0⟩

private theorem latePrice14_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice14) :=
    late_offer f latePrice14 ⟨7720,1928765⟩ 1445522 23029899
        (by decide +kernel) (by decide +kernel)

private def latePrice15 : Offer :=
    ⟨⟨137500,1607747,0,71471870,
        [92814,89459,87858,86775,85944,85261,84676,84160,83695,83268,82871,82498,82143,
            81804,81478,81160,80851,80547,80246,79948,79651,79353,79053,78749,
            78440,78123,77797,77458,77105,76732,76336,75911,75447,74932,74350,
            73670,72843,71766,70175,66848]⟩,0⟩

private theorem latePrice15_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice15) :=
    late_offer f latePrice15 ⟨7720,1928765⟩ 1221093 20046696
        (by decide +kernel) (by decide +kernel)

private def latePrice16 : Offer :=
    ⟨⟨140000,1337571,0,58979567,
        [93655,90361,88789,87725,86909,86238,85664,85157,84700,84281,83891,83524,83177,
            82844,82523,82211,81907,81608,81313,81021,80729,80436,80141,79843,
            79539,79228,78907,78575,78228,77862,77473,77055,76599,76094,75522,
            74854,74041,72984,71421,68153]⟩,0⟩

private theorem latePrice16_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice16) :=
    late_offer f latePrice16 ⟨7720,1928765⟩ 1007697 17102837
        (by decide +kernel) (by decide +kernel)

private def latePrice17 : Offer :=
    ⟨⟨143000,1066074,0,46573240,
        [94685,91460,89921,88880,88081,87424,86862,86366,85918,85508,85126,84768,84427,
            84101,83787,83482,83184,82892,82603,82316,82031,81744,81456,81163,
            80866,80561,80247,79922,79582,79224,78843,78434,77987,77493,76932,
            76279,75483,74447,72917,69718]⟩,0⟩

private theorem latePrice17_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice17) :=
    late_offer f latePrice17 ⟨7720,1928765⟩ 795192 14044276
        (by decide +kernel) (by decide +kernel)

private def latePrice18 : Offer :=
    ⟨⟨136000,1290626,0,102944749,
        [93944,90550,88930,87834,86993,86303,85711,85189,84718,84286,83885,83507,83149,
            82806,82475,82154,81841,81533,81230,80928,80627,80326,80023,79715,
            79402,79081,78751,78409,78051,77675,77274,76843,76374,75854,75264,
            74577,73740,72650,71041,67676]⟩,0⟩

private theorem latePrice18_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice18) :=
    late_offer f latePrice18 ⟨7720,1928765⟩ 973779 16427441
        (by decide +kernel) (by decide +kernel)

private def latePrice19 : Offer :=
    ⟨⟨138000,1118695,0,88542648,
        [94585,91240,89644,88564,87736,87055,86472,85957,85493,85068,84672,84300,83947,
            83609,83283,82967,82658,82355,82056,81758,81462,81165,80866,80563,
            80255,79939,79613,79276,78923,78552,78157,77733,77270,76758,76177,
            75499,74674,73601,72015,68698]⟩,0⟩

private theorem latePrice19_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice19) :=
    late_offer f latePrice19 ⟨7720,1928765⟩ 838683 14517644
        (by decide +kernel) (by decide +kernel)

private def latePrice20 : Offer :=
    ⟨⟨140250,949030,0,74488150,
        [95318,92028,90458,89395,88580,87910,87337,86830,86374,85955,85566,85200,84852,
            84520,84199,83888,83584,83286,82991,82699,82407,82115,81821,81523,
            81219,80908,80588,80256,79909,79544,79156,78738,78283,77778,77206,
            76540,75728,74672,73111,69847]⟩,0⟩

private theorem latePrice20_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice20) :=
    late_offer f latePrice20 ⟨7720,1928765⟩ 706292 12585140
        (by decide +kernel) (by decide +kernel)

private def latePrice21 : Offer :=
    ⟨⟨142500,802053,0,62445601,
        [96065,92827,91281,90236,89433,88774,88210,87712,87262,86850,86467,86107,85765,
            85438,85122,84816,84517,84223,83933,83646,83359,83071,82781,82488,
            82189,81883,81568,81241,80900,80540,80158,79747,79299,78802,78240,
            77583,76785,75745,74208,70996]⟩,0⟩

private theorem latePrice21_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice21) :=
    late_offer f latePrice21 ⟨7720,1928765⟩ 592461 10866600
        (by decide +kernel) (by decide +kernel)

private def latePrice22 : Offer :=
    ⟨⟨145250,649600,0,50102906,
        [96994,93818,92302,91276,90489,89842,89288,88800,88359,87955,87579,87225,86890,
            86569,86259,85959,85665,85377,85093,84811,84529,84247,83963,83675,
            83382,83082,82773,82452,82117,81764,81389,80986,80546,80059,79507,
            78863,78079,77059,75552,72400]⟩,0⟩

private theorem latePrice22_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice22) :=
    late_offer f latePrice22 ⟨7720,1928765⟩ 475383 9032538
        (by decide +kernel) (by decide +kernel)

private def latePrice23 : Offer :=
    ⟨⟨138750,774055,0,105686044,
        [96341,93013,91424,90349,89525,88847,88267,87755,87293,86870,86476,86106,85754,
            85418,85094,84779,84472,84170,83872,83577,83282,82986,82689,82387,
            82080,81766,81442,81106,80755,80386,79993,79571,79110,78600,78022,
            77348,76527,75458,73880,70579]⟩,0⟩

private theorem latePrice23_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice23) :=
    late_offer f latePrice23 ⟨7720,1928765⟩ 572530 10448349
        (by decide +kernel) (by decide +kernel)

private def latePrice24 : Offer :=
    ⟨⟨140500,681612,0,92387669,
        [96894,93608,92040,90978,90164,89495,88922,88417,87961,87543,87154,86788,86441,
            86109,85789,85478,85175,84877,84582,84290,83999,83707,83413,83116,
            82812,82502,82182,81851,81504,81139,80751,80334,79880,79376,78805,
            78139,77328,76273,74714,71455]⟩,0⟩

private theorem latePrice24_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice24) :=
    late_offer f latePrice24 ⟨7720,1928765⟩ 501276 9349817
        (by decide +kernel) (by decide +kernel)

private def latePrice25 : Offer :=
    ⟨⟨142750,576788,0,77477165,
        [97618,94385,92841,91797,90995,90337,89773,89275,88827,88415,88032,87673,87331,
            87004,86689,86383,86084,85791,85502,85214,84928,84641,84351,84058,
            83760,83454,83139,82813,82472,82113,81731,81321,80873,80377,79815,
            79160,78362,77323,75789,72580]⟩,0⟩

private theorem latePrice25_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice25) :=
    late_offer f latePrice25 ⟨7720,1928765⟩ 421016 8076246
        (by decide +kernel) (by decide +kernel)

private def latePrice26 : Offer :=
    ⟨⟨145000,486201,0,64747422,
        [98355,95172,93653,92625,91836,91188,90633,90143,89701,89296,88919,88565,88229,
            87907,87597,87296,87002,86713,86428,86145,85863,85580,85295,85007,
            84713,84412,84102,83781,83445,83092,82716,82312,81871,81383,80829,
            80184,79399,78376,76865,73706]⟩,0⟩

private theorem latePrice26_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice26) :=
    late_offer f latePrice26 ⟨7720,1928765⟩ 352188 6948096
        (by decide +kernel) (by decide +kernel)

private def latePrice27 : Offer :=
    ⟨⟨147500,400370,0,52821940,
        [99189,96060,94566,93556,92780,92144,91598,91116,90682,90284,89913,89565,89235,
            88918,88613,88317,88028,87745,87464,87186,86909,86631,86351,86067,
            85779,85483,85178,84862,84532,84185,83815,83418,82985,82505,81961,
            81327,80554,79549,78064,74958]⟩,0⟩

private theorem latePrice27_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice27) :=
    late_offer f latePrice27 ⟨7720,1928765⟩ 287508 5851476
        (by decide +kernel) (by decide +kernel)

private def latePrice28 : Offer :=
    ⟨⟨140750,520429,0,108813833,
        [98158,94876,93310,92250,91437,90769,90197,89692,89237,88819,88431,88066,87719,
            87387,87068,86757,86454,86157,85863,85571,85281,84989,84695,84398,
            84095,83785,83466,83135,82789,82425,82037,81621,81166,80663,80093,
            79428,78619,77565,76008,72753]⟩,0⟩

private theorem latePrice28_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice28) :=
    late_offer f latePrice28 ⟨7720,1928765⟩ 379007 7332238
        (by decide +kernel) (by decide +kernel)

private def latePrice29 : Offer :=
    ⟨⟨142500,457572,0,94939594,
        [98707,95466,93918,92872,92069,91409,90844,90345,89896,89483,89100,88739,88397,
            88069,87753,87447,87147,86854,86563,86275,85988,85700,85410,85117,
            84818,84511,84196,83869,83527,83167,82785,82373,81925,81428,80864,
            80208,79408,78367,76829,73614]⟩,0⟩

private theorem latePrice29_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice29) :=
    late_offer f latePrice29 ⟨7720,1928765⟩ 331293 6547111
        (by decide +kernel) (by decide +kernel)

private def latePrice30 : Offer :=
    ⟨⟨144500,393839,0,81023518,
        [99344,96148,94622,93590,92798,92148,91591,91099,90655,90249,89870,89515,89177,
            88854,88543,88241,87945,87656,87369,87085,86802,86518,86232,85943,
            85648,85346,85035,84712,84375,84020,83643,83237,82795,82305,81749,
            81102,80313,79286,77770,74599]⟩,0⟩

private theorem latePrice30_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice30) :=
    late_offer f latePrice30 ⟨7720,1928765⟩ 283223 5735046
        (by decide +kernel) (by decide +kernel)

private def latePrice31 : Offer :=
    ⟨⟨146750,331457,0,67568399,
        [100072,96926,95424,94408,93628,92988,92439,91955,91518,91118,90746,90395,90063,
            89745,89438,89141,88850,88565,88283,88003,87725,87445,87163,86878,
            86588,86291,85984,85667,85335,84985,84614,84214,83779,83296,82749,
            82111,81335,80324,78831,75708]⟩,0⟩

private theorem latePrice31_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice31) :=
    late_offer f latePrice31 ⟨7720,1928765⟩ 236516 4922321
        (by decide +kernel) (by decide +kernel)

private def latePrice32 : Offer :=
    ⟨⟨149250,272433,0,54996321,
        [100897,97804,96327,95328,94562,93932,93393,92917,92487,92093,91727,91383,91056,
            90744,90442,90149,89864,89583,89306,89031,88757,88482,88205,87925,
            87639,87347,87046,86734,86407,86064,85698,85306,84877,84403,83865,
            83238,82474,81480,80012,76941]⟩,0⟩

private theorem latePrice32_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice32) :=
    late_offer f latePrice32 ⟨7720,1928765⟩ 192693 4134235
        (by decide +kernel) (by decide +kernel)

private def latePrice33 : Offer :=
    ⟨⟨144500,310431,0,96158112,
        [100433,97236,95710,94678,93885,93235,92677,92185,91741,91335,90956,90600,90263,
            89940,89628,89326,89030,88740,88454,88170,87887,87603,87317,87027,
            86732,86430,86119,85796,85459,85104,84726,84321,83878,83388,82832,
            82184,81395,80368,78851,75679]⟩,0⟩

private theorem latePrice33_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice33) :=
    late_offer f latePrice33 ⟨7720,1928765⟩ 221327 4619693
        (by decide +kernel) (by decide +kernel)

private def latePrice34 : Offer :=
    ⟨⟨146250,271849,0,83558995,
        [100986,97827,96320,95300,94517,93874,93323,92837,92399,91997,91623,91272,90938,
            90619,90311,90012,89720,89434,89151,88871,88591,88310,88027,87741,
            87450,87151,86844,86525,86192,85841,85468,85067,84630,84145,83596,
            82956,82177,81162,79663,76528]⟩,0⟩

private theorem latePrice34_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice34) :=
    late_offer f latePrice34 ⟨7720,1928765⟩ 192655 4105926
        (by decide +kernel) (by decide +kernel)

private def latePrice35 : Offer :=
    ⟨⟨148500,228413,0,69536239,
        [101708,98598,97113,96109,95338,94705,94163,93684,93252,92856,92488,92142,91814,
            91499,91196,90902,90614,90332,90054,89777,89502,89225,88947,88665,
            88378,88084,87781,87467,87139,86794,86427,86032,85601,85124,84583,
            83953,83185,82186,80709,77622]⟩,0⟩

private theorem latePrice35_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice35) :=
    late_offer f latePrice35 ⟨7720,1928765⟩ 160601 3515814
        (by decide +kernel) (by decide +kernel)

private def latePrice36 : Offer :=
    ⟨⟨150750,191170,0,57665606,
        [102442,99379,97917,96928,96168,95545,95011,94539,94114,93724,93361,93021,92697,
            92387,92089,91799,91516,91238,90964,90691,90420,90148,89873,89596,
            89313,89023,88725,88416,88093,87752,87391,87001,86577,86107,85575,
            84953,84197,83213,81758,78717]⟩,0⟩

private theorem latePrice36_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice36) :=
    late_offer f latePrice36 ⟨7720,1928765⟩ 133338 2998384
        (by decide +kernel) (by decide +kernel)

private def latePrice37 : Offer :=
    ⟨⟨145750,232617,0,99784504,
        [101702,98532,97018,95995,95209,94564,94011,93523,93083,92679,92304,91951,91616,
            91296,90987,90687,90394,90107,89823,89541,89260,88979,88695,88407,
            88115,87815,87507,87187,86852,86500,86126,85723,85285,84798,84247,
            83605,82822,81804,80299,77153]⟩,0⟩

private theorem latePrice37_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice37) :=
    late_offer f latePrice37 ⟨7720,1928765⟩ 163974 3558875
        (by decide +kernel) (by decide +kernel)

private def latePrice38 : Offer :=
    ⟨⟨147750,199657,0,84868478,
        [102329,99202,97709,96699,95924,95288,94742,94261,93827,93429,93059,92711,92381,
            92065,91760,91464,91175,90892,90612,90334,90057,89779,89499,89215,
            88927,88631,88327,88011,87681,87334,86965,86568,86135,85655,85112,
            84478,83706,82701,81217,78113]⟩,0⟩

private theorem latePrice38_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice38) :=
    late_offer f latePrice38 ⟨7720,1928765⟩ 139763 3105280
        (by decide +kernel) (by decide +kernel)

private def latePrice39 : Offer :=
    ⟨⟨149750,170843,0,71979070,
        [102966,99881,98408,97412,96648,96020,95482,95007,94579,94186,93821,93478,93152,
            92840,92539,92247,91962,91683,91406,91132,90859,90585,90308,90029,
            89744,89452,89152,88841,88515,88173,87808,87416,86989,86516,85980,
            85354,84593,83601,82137,79074]⟩,0⟩

private theorem latePrice39_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice39) :=
    late_offer f latePrice39 ⟨7720,1928765⟩ 118748 2700917
        (by decide +kernel) (by decide +kernel)

private def latePrice40 : Offer :=
    ⟨⟨152000,142831,0,59607584,
        [103694,100656,99205,98224,97471,96852,96322,95854,95433,95046,94686,94348,94027,
            93720,93423,93136,92855,92579,92307,92037,91768,91498,91226,90950,
            90670,90382,90087,89780,89459,89122,88763,88377,87956,87489,86961,
            86345,85595,84618,83175,80158]⟩,0⟩

private theorem latePrice40_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice40) :=
    late_offer f latePrice40 ⟨7720,1928765⟩ 98474 2299716
        (by decide +kernel) (by decide +kernel)

private def latePrice41 : Offer :=
    ⟨⟨149000,155029,0,85477177,
        [103414,100313,98832,97831,97062,96431,95890,95413,94983,94588,94221,93876,93548,
            93234,92932,92639,92352,92071,91793,91518,91243,90967,90690,90408,
            90122,89829,89527,89214,88887,88543,88176,87782,87353,86877,86338,
            85709,84944,83947,82475,79396]⟩,0⟩

private theorem latePrice41_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice41) :=
    late_offer f latePrice41 ⟨7720,1928765⟩ 107426 2468036
        (by decide +kernel) (by decide +kernel)

private def latePrice42 : Offer :=
    ⟨⟨151000,132503,0,72399977,
        [104048,100989,99528,98540,97781,97159,96625,96154,95729,95340,94978,94637,94314,
            94004,93706,93417,93134,92856,92582,92311,92039,91767,91493,91216,
            90934,90644,90346,90038,89715,89375,89013,88625,88201,87732,87200,
            86579,85824,84840,83388,80350]⟩,0⟩

private theorem latePrice42_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice42) :=
    late_offer f latePrice42 ⟨7720,1928765⟩ 91162 2143392
        (by decide +kernel) (by decide +kernel)

private def latePrice43 : Offer :=
    ⟨⟨149750,128153,0,88065885,
        [104227,101141,99668,98672,97907,97279,96740,96265,95837,95444,95079,94735,94409,
            94097,93796,93504,93219,92939,92663,92389,92115,91841,91565,91285,
            91000,90708,90408,90096,89771,89428,89064,88672,88244,87771,87234,
            86608,85847,84855,83390,80326]⟩,0⟩

private theorem latePrice43_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice43) :=
    late_offer f latePrice43 ⟨7720,1928765⟩ 88135 2074782
        (by decide +kernel) (by decide +kernel)

private def latePrice44 : Offer :=
    ⟨⟨151750,109478,0,74541996,
        [104858,101813,100359,99376,98621,98001,97470,97001,96579,96191,95831,95492,95170,
            94862,94565,94277,93996,93720,93447,93176,92906,92636,92363,92087,
            91806,91518,91222,90914,90593,90255,89895,89508,89086,88619,88090,
            87472,86720,85742,84296,81272]⟩,0⟩

private theorem latePrice44_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice44) :=
    late_offer f latePrice44 ⟨7720,1928765⟩ 74751 1800449
        (by decide +kernel) (by decide +kernel)

private def latePrice45 : Offer :=
    ⟨⟨128750,5875832,0,77156123,
        [86252,82679,80974,79820,78935,78208,77585,77036,76540,76085,75662,75265,74888,
            74527,74179,73841,73511,73187,72867,72550,72234,71916,71597,71273,
            70944,70606,70258,69898,69522,69125,68703,68250,67756,67208,66587,
            65864,64983,63835,62141,58598]⟩,2500000⟩

private theorem latePrice45_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice45) :=
    late_offer f latePrice45 ⟨7220,1881296⟩ 4754399 59609570
        (by decide +kernel) (by decide +kernel)

private def latePrice46 : Offer :=
    ⟨⟨131500,4862238,0,63397766,
        [87191,83693,82024,80894,80028,79316,78706,78168,77683,77237,76824,76435,76065,
            75712,75371,75040,74717,74400,74087,73776,73466,73156,72843,72526,
            72203,71873,71532,71180,70811,70423,70010,69566,69082,68545,67938,
            67229,66366,65243,63584,60115]⟩,2500000⟩

private theorem latePrice46_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice46) :=
    late_offer f latePrice46 ⟨7220,1881296⟩ 3904547 50905913
        (by decide +kernel) (by decide +kernel)

private def latePrice47 : Offer :=
    ⟨⟨134500,3929885,0,50868430,
        [88236,84817,83185,82081,81234,80538,79941,79415,78941,78506,78101,77721,77359,
            77014,76681,76357,76042,75731,75425,75122,74819,74515,74209,73899,
            73584,73260,72928,72583,72222,71842,71439,71005,70531,70007,69413,
            68720,67876,66778,65156,61763]⟩,2500000⟩

private theorem latePrice47_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice47) :=
    late_offer f latePrice47 ⟨7220,1881296⟩ 3129132 42563875
        (by decide +kernel) (by decide +kernel)

private def latePrice48 : Offer :=
    ⟨⟨132250,3240883,0,80356788,
        [89301,85821,84160,83037,82174,81466,80859,80324,79841,79398,78986,78599,78232,
            77880,77541,77212,76890,76575,76263,75954,75646,75337,75026,74710,
            74389,74060,73722,73371,73004,72617,72207,71765,71283,70750,70145,
            69440,68582,67464,65813,62361]⟩,2500000⟩

private theorem latePrice48_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice48) :=
    late_offer f latePrice48 ⟨7220,1881296⟩ 2568577 35736294
        (by decide +kernel) (by decide +kernel)

private def latePrice49 : Offer :=
    ⟨⟨134750,2716743,0,66855103,
        [90141,86726,85096,83993,83147,82452,81856,81331,80857,80422,80018,79638,79277,
            78932,78599,78276,77961,77651,77346,77042,76740,76436,76131,75821,
            75506,75184,74851,74506,74146,73767,73364,72931,72458,71934,71341,
            70649,69806,68709,67089,63700]⟩,2500000⟩

private theorem latePrice49_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice49) :=
    late_offer f latePrice49 ⟨7220,1881296⟩ 2137849 30770987
        (by decide +kernel) (by decide +kernel)

private def latePrice50 : Offer :=
    ⟨⟨137500,2225548,0,54339778,
        [91082,87736,86139,85058,84229,83548,82964,82449,81985,81559,81163,80790,80437,
            80099,79773,79456,79147,78843,78544,78247,77950,77653,77353,77050,
            76741,76425,76099,75761,75408,75037,74642,74217,73754,73240,72659,
            71980,71155,70079,68491,65170]⟩,2500000⟩

private theorem latePrice50_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice50) :=
    late_offer f latePrice50 ⟨7220,1881296⟩ 1737282 25953661
        (by decide +kernel) (by decide +kernel)

private def latePrice51 : Offer :=
    ⟨⟨135000,1908570,0,85694432,
        [91924,88513,86885,85784,84939,84245,83650,83125,82652,82218,81814,81434,81074,
            80730,80397,80075,79760,79450,79145,78842,78540,78237,77932,77623,
            77308,76986,76654,76309,75950,75571,75168,74735,74264,73740,73148,
            72456,71615,70519,68901,65517]⟩,2500000⟩

private theorem latePrice51_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice51) :=
    late_offer f latePrice51 ⟨7220,1881296⟩ 1484888 22520746
        (by decide +kernel) (by decide +kernel)

private def latePrice52 : Offer :=
    ⟨⟨137500,1594808,0,71000848,
        [92749,89401,87803,86722,85892,85210,84627,84111,83647,83220,82824,82452,82098,
            81760,81433,81117,80807,80504,80204,79906,79610,79312,79012,78709,
            78400,78084,77758,77420,77067,76695,76300,75874,75411,74897,74315,
            73637,72810,71735,70146,66823]⟩,2500000⟩

private theorem latePrice52_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice52) :=
    late_offer f latePrice52 ⟨7220,1881296⟩ 1231704 19300736
        (by decide +kernel) (by decide +kernel)

private def latePrice53 : Offer :=
    ⟨⟨140000,1326410,0,58574623,
        [93590,90303,88733,87671,86856,86187,85614,85108,84651,84233,83843,83478,83130,
            82798,82477,82166,81863,81564,81270,80978,80686,80394,80100,79802,
            79498,79188,78868,78536,78189,77824,77435,77018,76563,76058,75487,
            74820,74008,72952,71391,68127]⟩,2500000⟩

private theorem latePrice53_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice53) :=
    late_offer f latePrice53 ⟨7220,1881296⟩ 1016751 16459859
        (by decide +kernel) (by decide +kernel)

private def latePrice54 : Offer :=
    ⟨⟨140000,958480,0,75406584,
        [95168,91878,90308,89246,88430,87761,87187,86681,86224,85805,85416,85050,84702,
            84370,84049,83738,83434,83136,82841,82549,82257,81965,81670,81372,
            81069,80758,80437,80105,79758,79393,79004,78587,78131,77626,77055,
            76388,75576,74519,72957,69692]⟩,2500000⟩

private theorem latePrice54_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice54) :=
    late_offer f latePrice54 ⟨7220,1881296⟩ 727001 12304203
        (by decide +kernel) (by decide +kernel)

private def latePrice55 : Offer :=
    ⟨⟨142500,794967,0,61984822,
        [95996,92765,91222,90178,89377,88720,88156,87659,87210,86799,86416,86057,85715,
            85388,85073,84768,84469,84176,83887,83599,83313,83026,82736,82443,
            82145,81840,81525,81199,80858,80499,80117,79707,79259,78763,78202,
            77546,76749,75710,74176,70967]⟩,2500000⟩

private theorem latePrice55_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice55) :=
    late_offer f latePrice55 ⟨7220,1881296⟩ 598361 10450553
        (by decide +kernel) (by decide +kernel)

private def latePrice56 : Offer :=
    ⟨⟨145250,643629,0,49717347,
        [96925,93755,92241,91218,90432,89787,89234,88746,88306,87902,87527,87174,86839,
            86519,86210,85910,85617,85329,85045,84764,84483,84201,83917,83630,
            83337,83037,82729,82408,82074,81722,81347,80945,80506,80019,79468,
            78825,78042,77023,75518,72370]⟩,2500000⟩

private theorem latePrice56_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice56) :=
    late_offer f latePrice56 ⟨7220,1881296⟩ 480277 8682927
        (by decide +kernel) (by decide +kernel)

private def latePrice57 : Offer :=
    ⟨⟨142500,582391,0,78422961,
        [97466,94233,92689,91645,90844,90186,89622,89124,88675,88264,87881,87521,87180,
            86853,86538,86232,85933,85640,85350,85063,84776,84489,84199,83906,
            83608,83302,82988,82661,82320,81961,81579,81168,80721,80225,79663,
            79007,78209,77170,75635,72425]⟩,2500000⟩

private theorem latePrice57_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice57) :=
    late_offer f latePrice57 ⟨7220,1881296⟩ 433890 7893536
        (by decide +kernel) (by decide +kernel)

private def latePrice58 : Offer :=
    ⟨⟨144750,491004,0,65544185,
        [98201,95019,93499,92472,91683,91035,90480,89990,89548,89143,88766,88412,88076,
            87754,87444,87143,86849,86560,86275,85992,85710,85427,85142,84853,
            84560,84259,83949,83628,83292,82938,82562,82158,81717,81229,80676,
            80030,79244,78221,76710,73550]⟩,2500000⟩

private theorem latePrice58_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice58) :=
    late_offer f latePrice58 ⟨7220,1881296⟩ 363230 6791787
        (by decide +kernel) (by decide +kernel)

private def latePrice59 : Offer :=
    ⟨⟨147500,396496,0,52390186,
        [99116,95994,94503,93495,92720,92085,91540,91059,90626,90228,89859,89511,89181,
            88865,88561,88265,87977,87694,87414,87136,86859,86582,86302,86019,
            85731,85435,85131,84816,84486,84139,83771,83374,82941,82462,81919,
            81285,80514,79510,78027,74925]⟩,2500000⟩

private theorem latePrice59_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice59) :=
    late_offer f latePrice59 ⟨7220,1881296⟩ 290739 5621458
        (by decide +kernel) (by decide +kernel)

private def latePrice60 : Offer :=
    ⟨⟨144500,390118,0,80378840,
        [99269,96080,94558,93528,92737,92088,91532,91041,90598,90192,89814,89460,89123,
            88800,88489,88187,87893,87604,87318,87034,86752,86468,86183,85894,
            85599,85298,84987,84665,84329,83974,83598,83192,82751,82261,81707,
            81060,80273,79247,77733,74566]⟩,2500000⟩

private theorem latePrice60_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice60) :=
    late_offer f latePrice60 ⟨7220,1881296⟩ 286442 5510851
        (by decide +kernel) (by decide +kernel)

private def latePrice61 : Offer :=
    ⟨⟨146750,328232,0,67011717,
        [99998,96858,95359,94345,93567,92927,92380,91896,91460,91061,90689,90339,90008,
            89690,89384,89087,88797,88512,88231,87952,87673,87394,87113,86828,
            86538,86242,85936,85619,85287,84938,84568,84169,83734,83252,82706,
            82069,81294,80284,78793,75674]⟩,2500000⟩

private theorem latePrice61_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice61) :=
    late_offer f latePrice61 ⟨7220,1881296⟩ 239277 4728369
        (by decide +kernel) (by decide +kernel)

private def latePrice62 : Offer :=
    ⟨⟨146250,269186,0,82863041,
        [100909,97757,96252,95234,94453,93812,93262,92777,92339,91938,91565,91214,90881,
            90562,90255,89957,89666,89380,89097,88817,88538,88258,87975,87689,
            87399,87101,86794,86475,86143,85793,85420,85020,84583,84100,83552,
            82912,82134,81121,79624,76494]⟩,2500000⟩

private theorem latePrice62_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice62) :=
    late_offer f latePrice62 ⟨7220,1881296⟩ 194992 3943721
        (by decide +kernel) (by decide +kernel)

private def latePrice63 : Offer :=
    ⟨⟨148500,226108,0,68937366,
        [101631,98527,97045,96043,95274,94642,94100,93623,93192,92797,92429,92084,91756,
            91442,91139,90846,90559,90277,89999,89723,89448,89172,88894,88613,
            88326,88033,87731,87417,87090,86745,86378,85984,85554,85077,84538,
            83908,83141,82143,80669,77586]⟩,2500000⟩

private theorem latePrice63_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice63) :=
    late_offer f latePrice63 ⟨7220,1881296⟩ 162598 3375824
        (by decide +kernel) (by decide +kernel)

private def latePrice64 : Offer :=
    ⟨⟨147750,197647,0,84133452,
        [102250,99129,97640,96632,95858,95223,94679,94199,93765,93368,92999,92651,92322,
            92006,91702,91407,91118,90835,90556,90278,90002,89724,89445,89162,
            88874,88579,88275,87960,87630,87284,86915,86519,86086,85607,85065,
            84432,83661,82658,81176,78076]⟩,2500000⟩

private theorem latePrice64_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice64) :=
    late_offer f latePrice64 ⟨7220,1881296⟩ 141553 2981639
        (by decide +kernel) (by decide +kernel)

private def latePrice65 : Offer :=
    ⟨⟨131500,6859465,0,46567584,
        [85253,81763,80097,78970,78105,77394,76786,76249,75764,75320,74907,74519,74150,
            73797,73457,73127,72804,72488,72175,71865,71556,71246,70933,70617,
            70295,69965,69625,69273,68905,68518,68105,67662,67179,66644,66037,
            65329,64468,63347,61690,58226]⟩,4000000⟩

private theorem latePrice65_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice65) :=
    late_offer f latePrice65 ⟨6920,1796996⟩ 5641045 67803106
        (by decide +kernel) (by decide +kernel)

private def latePrice66 : Offer :=
    ⟨⟨131500,4829319,0,63039176,
        [87136,83644,81977,80849,79984,79273,78664,78126,77642,77197,76784,76395,76026,
            75673,75333,75003,74680,74363,74051,73740,73431,73121,72808,72492,
            72169,71839,71499,71147,70779,70391,69978,69535,69051,68516,67909,
            67201,66339,65217,63559,60093]⟩,4000000⟩

private theorem latePrice66_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice66) :=
    late_offer f latePrice66 ⟨6920,1796996⟩ 3931605 49956316
        (by decide +kernel) (by decide +kernel)

private def latePrice67 : Offer :=
    ⟨⟨134500,3902111,0,50567353,
        [88181,84767,83137,82035,81189,80494,79899,79373,78899,78465,78061,77681,77320,
            76975,76642,76319,76004,75694,75388,75085,74782,74479,74173,73864,
            73549,73226,72894,72549,72189,71810,71406,70973,70500,69976,69383,
            68691,67848,66751,65130,61741]⟩,4000000⟩

private theorem latePrice67_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice67) :=
    late_offer f latePrice67 ⟨6920,1796996⟩ 3151673 41760641
        (by decide +kernel) (by decide +kernel)

private def latePrice68 : Offer :=
    ⟨⟨132000,3274646,0,81347976,
        [89161,85680,84018,82894,82031,81322,80715,80180,79696,79253,78841,78454,78086,
            77734,77395,77066,76744,76429,76117,75808,75499,75190,74878,74563,
            74241,73912,73574,73222,72855,72469,72057,71615,71134,70600,69995,
            69289,68430,67311,65659,62204]⟩,4000000⟩

private theorem latePrice68_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice68) :=
    late_offer f latePrice68 ⟨6920,1796996⟩ 2635205 35583862
        (by decide +kernel) (by decide +kernel)

private def latePrice69 : Offer :=
    ⟨⟨134500,2745635,0,67693722,
        [89998,86582,84952,83848,83002,82306,81711,81185,80711,80276,79872,79491,79131,
            78785,78452,78129,77814,77504,77198,76894,76591,76288,75982,75673,
            75357,75034,74702,74357,73997,73617,73214,72780,72307,71783,71189,
            70496,69653,68555,66934,63543]⟩,4000000⟩

private theorem latePrice69_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice69) :=
    late_offer f latePrice69 ⟨6920,1796996⟩ 2194865 30649467
        (by decide +kernel) (by decide +kernel)

private def latePrice70 : Offer :=
    ⟨⟨137250,2249778,0,55032239,
        [90938,87591,85993,84912,84082,83401,82817,82302,81837,81411,81015,80642,80289,
            79950,79624,79307,78998,78694,78395,78097,77800,77503,77203,76900,
            76591,76274,75948,75610,75257,74886,74490,74065,73602,73088,72506,
            71827,71001,69925,68336,65012]⟩,4000000⟩

private theorem latePrice70_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice70) :=
    late_offer f latePrice70 ⟨6920,1796996⟩ 1785061 25860751
        (by decide +kernel) (by decide +kernel)

private def latePrice71 : Offer :=
    ⟨⟨135000,1894393,0,85151211,
        [91863,88458,86832,85733,84889,84196,83602,83078,82605,82172,81769,81390,81030,
            80686,80354,80032,79717,79408,79103,78801,78499,78196,77892,77583,
            77269,76947,76615,76271,75912,75534,75132,74699,74228,73706,73114,
            72423,71583,70488,68872,65491]⟩,4000000⟩

private theorem latePrice71_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice71) :=
    late_offer f latePrice71 ⟨6920,1796996⟩ 1497393 22092370
        (by decide +kernel) (by decide +kernel)

private def latePrice72 : Offer :=
    ⟨⟨137500,1582567,0,70533751,
        [92688,89346,87750,86670,85842,85161,84578,84064,83600,83174,82778,82406,82053,
            81715,81389,81073,80764,80461,80162,79864,79568,79271,78972,78669,
            78360,78044,77719,77381,77028,76657,76262,75838,75375,74862,74281,
            73603,72777,71703,70116,66796]⟩,4000000⟩

private theorem latePrice72_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice72) :=
    late_offer f latePrice72 ⟨6920,1796996⟩ 1242384 18930611
        (by decide +kernel) (by decide +kernel)

private def latePrice73 : Offer :=
    ⟨⟨135750,1293127,0,103501965,
        [93734,90346,88728,87634,86795,86105,85514,84993,84522,84091,83690,83313,82955,
            82613,82282,81962,81649,81342,81038,80737,80437,80136,79832,79525,
            79213,78892,78563,78220,77863,77487,77087,76656,76187,75667,75078,
            74391,73555,72466,70858,67494]⟩,4000000⟩

private theorem latePrice73_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice73) :=
    late_offer f latePrice73 ⟨6920,1796996⟩ 1010079 15751121
        (by decide +kernel) (by decide +kernel)

private def latePrice74 : Offer :=
    ⟨⟨137750,1120787,0,89016531,
        [94373,91034,89441,88362,87535,86855,86273,85759,85296,84871,84476,84104,83751,
            83414,83089,82773,82464,82161,81862,81566,81270,80973,80674,80372,
            80063,79748,79423,79086,78733,78363,77968,77544,77082,76570,75989,
            75312,74488,73415,71830,68515]⟩,4000000⟩

private theorem latePrice74_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice74) :=
    late_offer f latePrice74 ⟨6920,1796996⟩ 870656 13919370
        (by decide +kernel) (by decide +kernel)

private def latePrice75 : Offer :=
    ⟨⟨142500,577475,0,77841400,
        [97399,94171,92630,91588,90788,90131,89568,89071,88623,88212,87830,87470,87129,
            86803,86488,86183,85884,85592,85302,85016,84729,84442,84153,83861,
            83563,83257,82943,82617,82277,81918,81536,81126,80679,80184,79622,
            78968,78170,77133,75600,72393]⟩,4000000⟩

private theorem latePrice75_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice75) :=
    late_offer f latePrice75 ⟨6920,1796996⟩ 438389 7739901
        (by decide +kernel) (by decide +kernel)

private def latePrice76 : Offer :=
    ⟨⟨144750,486739,0,65042993,
        [98134,94957,93440,92414,91626,90980,90425,89936,89495,89091,88714,88361,88025,
            87704,87394,87093,86800,86511,86227,85944,85662,85380,85095,84807,
            84514,84213,83904,83583,83248,82895,82519,82115,81675,81187,80635,
            79990,79205,78184,76674,73517]⟩,4000000⟩

private theorem latePrice76_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice76) :=
    late_offer f latePrice76 ⟨6920,1796996⟩ 367082 6658719
        (by decide +kernel) (by decide +kernel)

private def latePrice77 : Offer :=
    ⟨⟨147250,400734,0,53057813,
        [98966,95843,94352,93343,92569,91933,91388,90908,90474,90076,89706,89359,89029,
            88713,88408,88113,87824,87541,87261,86983,86706,86429,86149,85866,
            85577,85282,84978,84662,84333,83986,83617,83220,82787,82307,81764,
            81130,80359,79355,77871,74767]⟩,4000000⟩

private theorem latePrice77_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice77) :=
    late_offer f latePrice77 ⟨6920,1796996⟩ 299971 5607285
        (by decide +kernel) (by decide +kernel)

private def latePrice78 : Offer :=
    ⟨⟨144500,386700,0,79756800,
        [99201,96017,94497,93468,92679,92031,91476,90985,90543,90138,89761,89407,89070,
            88748,88438,88136,87842,87553,87268,86985,86703,86420,86134,85846,
            85552,85251,84941,84619,84283,83929,83553,83148,82707,82218,81665,
            81019,80232,79208,77696,74533]⟩,4000000⟩

private theorem latePrice78_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice78) :=
    late_offer f latePrice78 ⟨6920,1796996⟩ 289607 5403066
        (by decide +kernel) (by decide +kernel)

private def latePrice79 : Offer :=
    ⟨⟨146250,266754,0,82196542,
        [100838,97692,96190,95173,94393,93753,93204,92719,92283,91882,91509,91159,90827,
            90508,90201,89904,89613,89327,89045,88766,88487,88207,87925,87640,
            87349,87052,86745,86427,86095,85746,85374,84974,84538,84055,83507,
            82869,82092,81080,79585,76458]⟩,4000000⟩

private theorem latePrice79_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice79) :=
    late_offer f latePrice79 ⟨6920,1796996⟩ 197275 3866373
        (by decide +kernel) (by decide +kernel)

private def latePrice80 : Offer :=
    ⟨⟨148250,228441,0,69792062,
        [101479,98375,96894,95891,95122,94490,93948,93471,93040,92644,92277,91931,91603,
            91289,90987,90693,90406,90124,89846,89570,89295,89019,88741,88460,
            88173,87880,87577,87264,86936,86591,86224,85830,85400,84923,84383,
            83753,82987,81988,80513,77429]⟩,4000000⟩

private theorem latePrice80_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice80) :=
    late_offer f latePrice80 ⟨6920,1796996⟩ 167925 3367600
        (by decide +kernel) (by decide +kernel)

private def latePrice81 : Offer :=
    ⟨⟨147500,199635,0,85159833,
        [102099,98978,97489,96481,95707,95072,94528,94047,93614,93216,92847,92500,92170,
            91854,91550,91255,90966,90683,90403,90126,89849,89572,89292,89009,
            88721,88426,88122,87807,87478,87131,86762,86365,85933,85454,84911,
            84278,83507,82503,81021,77920]⟩,4000000⟩

private theorem latePrice81_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice81) :=
    late_offer f latePrice81 ⟨6920,1796996⟩ 146193 2973927
        (by decide +kernel) (by decide +kernel)

private def latePrice82 : Offer :=
    ⟨⟨149750,167463,0,70731755,
        [102814,99741,98274,97281,96520,95894,95358,94885,94458,94066,93703,93360,93036,
            92725,92425,92134,91850,91571,91296,91023,90750,90477,90202,89923,
            89639,89348,89049,88738,88414,88072,87709,87319,86893,86421,85886,
            85262,84503,83515,82054,79000]⟩,4000000⟩

private theorem latePrice82_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice82) :=
    late_offer f latePrice82 ⟨6920,1796996⟩ 121795 2541324
        (by decide +kernel) (by decide +kernel)

private def latePrice83 : Offer :=
    ⟨⟨148750,154960,0,85746210,
        [103181,100087,98610,97610,96843,96213,95673,95197,94767,94373,94006,93662,93335,
            93022,92720,92427,92141,91860,91583,91308,91033,90758,90481,90200,
            89914,89622,89320,89008,88681,88337,87971,87578,87149,86674,86136,
            85508,84743,83748,82277,79202]⟩,4000000⟩

private theorem latePrice83_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice83) :=
    late_offer f latePrice83 ⟨6920,1796996⟩ 112491 2363298
        (by decide +kernel) (by decide +kernel)

private def latePrice84 : Offer :=
    ⟨⟨137250,2236003,0,54740589,
        [90890,87547,85951,84871,84043,83362,82779,82264,81800,81375,80979,80607,80253,
            79915,79589,79273,78964,78661,78361,78064,77768,77471,77171,76868,
            76559,76243,75918,75580,75227,74856,74461,74036,73573,73060,72478,
            71800,70975,69900,68312,64991]⟩,5000000⟩

private theorem latePrice84_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice84) :=
    late_offer f latePrice84 ⟨6720,1717288⟩ 1797007 25563299
        (by decide +kernel) (by decide +kernel)

private def latePrice85 : Offer :=
    ⟨⟨137250,1601571,0,71498176,
        [92556,89211,87614,86534,85705,85024,84440,83925,83461,83035,82639,82267,81913,
            81575,81249,80933,80624,80320,80020,79723,79427,79129,78830,78526,
            78218,77901,77576,77238,76885,76513,76118,75693,75230,74716,74135,
            73456,72630,71555,69966,66643]⟩,5000000⟩

private theorem latePrice85_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice85) :=
    late_offer f latePrice85 ⟨6720,1717288⟩ 1275128 19009213
        (by decide +kernel) (by decide +kernel)

private def latePrice86 : Offer :=
    ⟨⟨140000,1307370,0,57847203,
        [93480,90201,88636,87577,86764,86096,85524,85020,84565,84147,83759,83394,83047,
            82716,82396,82086,81783,81485,81192,80900,80609,80318,80024,79727,
            79424,79114,78795,78464,78118,77753,77366,76949,76495,75992,75421,
            74756,73946,72892,71334,68077]⟩,5000000⟩

private theorem latePrice86_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice86) :=
    late_offer f latePrice86 ⟨6720,1717288⟩ 1033372 15955220
        (by decide +kernel) (by decide +kernel)

private def latePrice87 : Offer :=
    ⟨⟨140000,944480,0,74448383,
        [95052,91772,90206,89147,88334,87666,87094,86589,86133,85716,85327,84962,84616,
            84284,83964,83654,83350,83053,82759,82467,82176,81885,81591,81294,
            80991,80681,80361,80030,79684,79319,78931,78515,78060,77557,76986,
            76320,75510,74455,72897,69638]⟩,5000000⟩

private theorem latePrice87_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice87) :=
    late_offer f latePrice87 ⟨6720,1717288⟩ 739649 11927548
        (by decide +kernel) (by decide +kernel)

private def latePrice88 : Offer :=
    ⟨⟨142500,782990,0,61169079,
        [95880,92658,91120,90079,89280,88624,88062,87566,87119,86708,86327,85968,85627,
            85301,84987,84682,84384,84092,83803,83517,83231,82945,82656,82364,
            82066,81761,81448,81122,80782,80424,80043,79633,79187,78692,78132,
            77478,76682,75645,74114,70912]⟩,5000000⟩

private theorem latePrice88_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice88) :=
    late_offer f latePrice88 ⟨6720,1717288⟩ 609054 10128486
        (by decide +kernel) (by decide +kernel)

private def latePrice89 : Offer :=
    ⟨⟨140250,677912,0,92284643,
        [96623,93348,91784,90726,89914,89247,88675,88171,87716,87299,86911,86547,86201,
            85869,85550,85240,84937,84640,84346,84055,83765,83474,83180,82883,
            82581,82271,81952,81621,81275,80911,80524,80108,79654,79151,78581,
            77917,77108,76054,74498,71243]⟩,5000000⟩

private theorem latePrice89_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice89) :=
    late_offer f latePrice89 ⟨6720,1717288⟩ 525788 8858342
        (by decide +kernel) (by decide +kernel)

private def latePrice90 : Offer :=
    ⟨⟨142500,573501,0,77368103,
        [97345,94122,92583,91542,90742,90086,89524,89027,88580,88169,87788,87429,87088,
            86762,86448,86143,85845,85552,85263,84977,84691,84404,84115,83823,
            83525,83221,82906,82581,82241,81882,81501,81092,80645,80150,79589,
            78935,78139,77102,75570,72367]⟩,5000000⟩

private theorem latePrice90_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice90) :=
    late_offer f latePrice90 ⟨6720,1717288⟩ 442108 7651145
        (by decide +kernel) (by decide +kernel)

private def latePrice91 : Offer :=
    ⟨⟨144750,483301,0,64635007,
        [98080,94907,93392,92367,91581,90935,90381,89892,89452,89048,88672,88319,87983,
            87662,87353,87053,86759,86471,86187,85905,85623,85341,85057,84769,
            84476,84176,83867,83546,83211,82859,82484,82080,81641,81153,80601,
            79957,79173,78152,76645,73491]⟩,5000000⟩

private theorem latePrice91_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice91) :=
    late_offer f latePrice91 ⟨6720,1717288⟩ 370268 6582056
        (by decide +kernel) (by decide +kernel)

private def latePrice92 : Offer :=
    ⟨⟨147250,397817,0,52713899,
        [98911,95793,94303,93296,92523,91888,91344,90863,90430,90033,89664,89316,88987,
            88671,88367,88072,87784,87500,87221,86944,86667,86390,86110,85827,
            85539,85244,84940,84625,84296,83949,83580,83184,82752,82273,81730,
            81097,80326,79323,77840,74740]⟩,5000000⟩

private theorem latePrice92_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice92) :=
    late_offer f latePrice92 ⟨6720,1717288⟩ 302638 5542380
        (by decide +kernel) (by decide +kernel)

private def latePrice93 : Offer :=
    ⟨⟨142250,454776,0,94765161,
        [98430,95200,93657,92614,91813,91155,90592,90094,89646,89235,88852,88492,88151,
            87824,87509,87204,86905,86612,86322,86035,85749,85461,85172,84879,
            84581,84275,83961,83634,83293,82934,82553,82142,81694,81198,80637,
            79981,79183,78144,76609,73399]⟩,5000000⟩

private theorem latePrice93_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice93) :=
    late_offer f latePrice93 ⟨6720,1717288⟩ 348279 6201406
        (by decide +kernel) (by decide +kernel)

private def latePrice94 : Offer :=
    ⟨⟨146500,329226,0,67407278,
        [99792,96656,95159,94146,93368,92730,92183,91700,91264,90865,90494,90144,89813,
            89496,89190,88893,88603,88319,88038,87759,87480,87202,86921,86636,
            86347,86050,85744,85428,85097,84748,84377,83979,83544,83062,82517,
            81880,81105,80096,78606,75489]⟩,5000000⟩

private theorem latePrice94_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice94) :=
    late_offer f latePrice94 ⟨6720,1717288⟩ 249172 4661602
        (by decide +kernel) (by decide +kernel)

private def latePrice95 : Offer :=
    ⟨⟨148250,226721,0,69322608,
        [101422,98323,96843,95841,95073,94442,93901,93424,92993,92598,92231,91886,91559,
            91245,90943,90649,90363,90082,89804,89528,89253,88978,88700,88419,
            88132,87839,87537,87224,86897,86552,86186,85792,85362,84886,84347,
            83717,82951,81954,80481,77399]⟩,5000000⟩

private theorem latePrice95_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice95) :=
    late_offer f latePrice95 ⟨6720,1717288⟩ 169552 3329000
        (by decide +kernel) (by decide +kernel)

private def latePrice96 : Offer :=
    ⟨⟨147500,198141,0,84584591,
        [102041,98924,97436,96430,95657,95023,94479,93999,93567,93170,92801,92454,92124,
            91809,91505,91210,90922,90639,90360,90083,89806,89529,89250,88967,
            88680,88385,88081,87766,87437,87091,86723,86326,85895,85416,84874,
            84241,83471,82468,80987,77889]⟩,5000000⟩

private theorem latePrice96_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice96) :=
    late_offer f latePrice96 ⟨6720,1717288⟩ 147649 2940200
        (by decide +kernel) (by decide +kernel)

private def latePrice97 : Offer :=
    ⟨⟨149500,169489,0,71718397,
        [102676,99602,98134,97141,96379,95753,95216,94743,94316,93925,93560,93218,92893,
            92582,92282,91991,91707,91428,91153,90879,90606,90333,90058,89779,
            89495,89204,88904,88594,88269,87927,87564,87173,86747,86275,85740,
            85116,84356,83367,81905,78849]⟩,5000000⟩

private theorem latePrice97_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice97) :=
    late_offer f latePrice97 ⟨6720,1717288⟩ 125575 2557156
        (by decide +kernel) (by decide +kernel)

private def latePrice98 : Offer :=
    ⟨⟨131250,4855829,0,63543254,
        [86954,83464,81798,80671,79806,79095,78487,77949,77465,77020,76607,76219,75850,
            75497,75157,74827,74504,74187,73875,73565,73255,72945,72632,72316,
            71994,71664,71324,70971,70603,70215,69803,69359,68876,68340,67733,
            67025,66163,65041,63384,59916]⟩,6000000⟩

private theorem latePrice98_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice98) :=
    late_offer f latePrice98 ⟨6520,1618635⟩ 4053148 49589974
        (by decide +kernel) (by decide +kernel)

private def latePrice99 : Offer :=
    ⟨⟨134250,3923825,0,50973655,
        [87997,84585,82956,81854,81009,80314,79719,79194,78720,78286,77882,77502,77141,
            76796,76464,76141,75826,75516,75210,74907,74604,74301,73996,73686,
            73371,73049,72716,72372,72012,71632,71229,70796,70323,69799,69206,
            68513,67671,66574,64953,61562]⟩,6000000⟩

private theorem latePrice99_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice99) :=
    late_offer f latePrice99 ⟨6520,1618635⟩ 3252542 41472122
        (by decide +kernel) (by decide +kernel)

private def latePrice100 : Offer :=
    ⟨⟨134500,2710735,0,66956951,
        [89897,86490,84863,83763,82918,82225,81630,81106,80633,80199,79795,79416,79056,
            78712,78379,78057,77742,77433,77128,76825,76523,76220,75915,75606,
            75291,74969,74637,74293,73933,73555,73152,72719,72247,71724,71131,
            70440,69598,68503,66884,63499]⟩,6000000⟩

private theorem latePrice100_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice100) :=
    late_offer f latePrice100 ⟨6520,1618635⟩ 2225447 29981283
        (by decide +kernel) (by decide +kernel)

private def latePrice101 : Offer :=
    ⟨⟨135000,1869843,0,84189202,
        [91757,88361,86740,85643,84801,84110,83517,82994,82523,82090,81688,81310,80951,
            80608,80277,79955,79642,79333,79029,78727,78426,78124,77820,77512,
            77198,76877,76547,76203,75845,75468,75066,74635,74164,73643,73052,
            72363,71524,70432,68819,65444]⟩,6000000⟩

private theorem latePrice101_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice101) :=
    late_offer f latePrice101 ⟨6520,1618635⟩ 1519977 21614835
        (by decide +kernel) (by decide +kernel)

private def latePrice102 : Offer :=
    ⟨⟨139750,1322179,0,58603827,
        [93338,90058,88492,87433,86619,85952,85379,84874,84419,84001,83613,83248,82901,
            82569,82249,81939,81636,81338,81044,80752,80462,80170,79876,79579,
            79276,78965,78646,78314,77968,77604,77216,76799,76344,75841,75270,
            74604,73794,72739,71180,67920]⟩,6000000⟩

private theorem latePrice102_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice102) :=
    late_offer f latePrice102 ⟨6520,1618635⟩ 1062457 16045729
        (by decide +kernel) (by decide +kernel)

private def latePrice103 : Offer :=
    ⟨⟨137750,1105469,0,87950285,
        [94262,90933,89343,88268,87442,86765,86184,85671,85209,84785,84391,84020,83668,
            83331,83007,82692,82384,82082,81784,81487,81192,80896,80598,80296,
            79989,79674,79349,79013,78662,78292,77898,77475,77014,76502,75923,
            75248,74425,73354,71772,68463]⟩,6000000⟩

private theorem latePrice103_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice103) :=
    late_offer f latePrice103 ⟨6520,1618635⟩ 885029 13618847
        (by decide +kernel) (by decide +kernel)

private def latePrice104 : Offer :=
    ⟨⟨140000,937398,0,73953638,
        [94993,91718,90154,89096,88284,87617,87046,86541,86087,85669,85281,84917,84571,
            84239,83920,83610,83307,83010,82716,82425,82134,81843,81550,81253,
            80950,80640,80321,79990,79645,79280,78893,78477,78023,77520,76950,
            76285,75476,74422,72866,69610]⟩,6000000⟩

private theorem latePrice104_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice104) :=
    late_offer f latePrice104 ⟨6520,1618635⟩ 746323 11804646
        (by decide +kernel) (by decide +kernel)

private def latePrice105 : Offer :=
    ⟨⟨142250,791829,0,61967447,
        [95738,92514,90975,89934,89135,88479,87916,87420,86972,86562,86180,85821,85480,
            85154,84840,84535,84237,83944,83655,83369,83083,82796,82507,82215,
            81917,81612,81298,80973,80632,80274,79893,79483,79036,78541,77980,
            77326,76530,75492,73960,70756]⟩,6000000⟩

private theorem latePrice105_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice105) :=
    late_offer f latePrice105 ⟨6520,1618635⟩ 626870 10191240
        (by decide +kernel) (by decide +kernel)

private def latePrice106 : Offer :=
    ⟨⟨145000,640912,0,49688550,
        [96664,93502,91992,90971,90187,89543,88991,88505,88065,87663,87288,86936,86602,
            86282,85974,85674,85382,85095,84812,84530,84250,83969,83685,83399,
            83106,82807,82499,82180,81846,81494,81120,80718,80280,79794,79244,
            78602,77821,76803,75300,72156]⟩,6000000⟩

private theorem latePrice106_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice106) :=
    late_offer f latePrice106 ⟨6520,1618635⟩ 503818 8469700
        (by decide +kernel) (by decide +kernel)

private def latePrice107 : Offer :=
    ⟨⟨142250,579804,0,78361998,
        [97203,93979,92439,91397,90598,89941,89379,88882,88434,88024,87642,87283,86942,
            86616,86301,85996,85698,85405,85116,84829,84543,84257,83968,83675,
            83377,83072,82758,82432,82092,81733,81352,80942,80495,80000,79439,
            78784,77988,76950,75417,72212]⟩,6000000⟩

private theorem latePrice107_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice107) :=
    late_offer f latePrice107 ⟨6520,1618635⟩ 455187 7698885
        (by decide +kernel) (by decide +kernel)

private def latePrice108 : Offer :=
    ⟨⟨144750,479397,0,64170549,
        [98019,94850,93337,92314,91528,90883,90330,89842,89402,88999,88623,88271,87936,
            87615,87306,87006,86713,86426,86142,85860,85579,85297,85013,84726,
            84433,84133,83824,83504,83170,82817,82443,82040,81601,81114,80562,
            79919,79136,78116,76610,73459]⟩,6000000⟩

private theorem latePrice108_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice108) :=
    late_offer f latePrice108 ⟨6520,1618635⟩ 373951 6514501
        (by decide +kernel) (by decide +kernel)

private def latePrice109 : Offer :=
    ⟨⟨147250,394509,0,52322504,
        [98850,95735,94248,93242,92470,91836,91292,90813,90380,89984,89615,89268,88939,
            88624,88320,88025,87737,87454,87175,86898,86622,86345,86066,85783,
            85495,85201,84897,84582,84254,83907,83539,83143,82711,82233,81691,
            81058,80288,79286,77805,74708]⟩,6000000⟩

private theorem latePrice109_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice109) :=
    late_offer f latePrice109 ⟨6520,1618635⟩ 305721 5485329
        (by decide +kernel) (by decide +kernel)

private def latePrice110 : Offer :=
    ⟨⟨142250,451184,0,94095304,
        [98367,95141,93601,92559,91759,91103,90540,90043,89595,89184,88802,88443,88102,
            87776,87461,87156,86858,86565,86276,85989,85703,85416,85127,84835,
            84537,84232,83917,83591,83251,82892,82511,82101,81654,81158,80597,
            79942,79145,78107,76574,73367]⟩,6000000⟩

private theorem latePrice110_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice110) :=
    late_offer f latePrice110 ⟨6520,1618635⟩ 351818 6138864
        (by decide +kernel) (by decide +kernel)

private def latePrice111 : Offer :=
    ⟨⟨144250,388144,0,80269482,
        [99002,95821,94303,93275,92487,91839,91284,90794,90353,89948,89571,89217,88880,
            88559,88248,87947,87653,87365,87080,86797,86515,86232,85947,85658,
            85364,85064,84754,84432,84096,83743,83367,82962,82522,82033,81479,
            80834,80048,79024,77512,74350]⟩,6000000⟩

private theorem latePrice111_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice111) :=
    late_offer f latePrice111 ⟨6520,1618635⟩ 301114 5376712
        (by decide +kernel) (by decide +kernel)

private def latePrice112 : Offer :=
    ⟨⟨146500,326495,0,66903465,
        [99729,96597,95102,94091,93314,92677,92130,91648,91213,90814,90443,90095,89764,
            89447,89141,88845,88555,88271,87990,87712,87434,87156,86875,86591,
            86302,86005,85700,85384,85053,84705,84335,83936,83502,83021,82476,
            81840,81066,80059,78570,75456]⟩,6000000⟩

private theorem latePrice112_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice112) :=
    late_offer f latePrice112 ⟨6520,1618635⟩ 251805 4614358
        (by decide +kernel) (by decide +kernel)

private def latePrice113 : Offer :=
    ⟨⟨144000,311606,0,97130156,
        [100008,96821,95299,94270,93479,92831,92274,91784,91341,90935,90558,90203,89866,
            89544,89233,88931,88636,88347,88061,87778,87495,87212,86926,86637,
            86343,86041,85731,85409,85072,84718,84341,83936,83494,83004,82450,
            81803,81015,79990,78475,75306]⟩,6000000⟩

private theorem latePrice113_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice113) :=
    late_offer f latePrice113 ⟨6520,1618635⟩ 240325 4403756
        (by decide +kernel) (by decide +kernel)

private def latePrice114 : Offer :=
    ⟨⟨146000,267677,0,82703216,
        [100637,97494,95993,94978,94199,93559,93010,92526,92090,91689,91317,90967,90635,
            90317,90010,89713,89422,89137,88855,88576,88297,88017,87736,87450,
            87160,86863,86556,86239,85907,85557,85186,84786,84350,83868,83321,
            82682,81906,80894,79400,76274]⟩,6000000⟩

private theorem latePrice114_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice114) :=
    late_offer f latePrice114 ⟨6520,1618635⟩ 205374 3849090
        (by decide +kernel) (by decide +kernel)

private def latePrice115 : Offer :=
    ⟨⟨148250,224785,0,68786424,
        [101357,98262,96784,95785,95017,94387,93847,93370,92940,92546,92179,91835,91508,
            91194,90893,90599,90313,90032,89755,89480,89205,88930,88652,88372,
            88086,87793,87491,87178,86852,86507,86141,85748,85319,84843,84304,
            83676,82911,81915,80443,77365]⟩,6000000⟩

private theorem latePrice115_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice115) :=
    late_offer f latePrice115 ⟨6520,1618635⟩ 171441 3295616
        (by decide +kernel) (by decide +kernel)

private def latePrice116 : Offer :=
    ⟨⟨147500,196452,0,83930854,
        [101974,98863,97377,96372,95600,94967,94424,93945,93513,93116,92748,92401,92072,
            91757,91454,91159,90872,90589,90310,90033,89757,89481,89202,88919,
            88632,88338,88034,87720,87391,87045,86677,86282,85850,85372,84831,
            84199,83430,82428,80949,77854]⟩,6000000⟩

private theorem latePrice116_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice116) :=
    late_offer f latePrice116 ⟨6520,1618635⟩ 149332 2911040
        (by decide +kernel) (by decide +kernel)

private def latePrice117 : Offer :=
    ⟨⟨149500,168010,0,71150220,
        [102610,99540,98074,97083,96322,95697,95161,94688,94262,93871,93507,93165,92841,
            92530,92231,91940,91656,91378,91103,90829,90557,90284,90009,89730,
            89447,89156,88857,88547,88223,87881,87518,87128,86702,86231,85696,
            85073,84314,83326,81867,78813]⟩,6000000⟩

private theorem latePrice117_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice117) :=
    late_offer f latePrice117 ⟨6520,1618635⟩ 127030 2531729
        (by decide +kernel) (by decide +kernel)

private def latePrice118 : Offer :=
    ⟨⟨145000,635136,0,49292252,
        [96597,93440,91933,90913,90130,89487,88936,88450,88012,87610,87236,86884,86550,
            86231,85923,85624,85332,85045,84762,84482,84201,83921,83638,83351,
            83059,82761,82453,82134,81801,81449,81076,80675,80237,79752,79202,
            78561,77780,76764,75263,72122]⟩,7000000⟩

private theorem latePrice118_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice118) :=
    late_offer f latePrice118 ⟨6320,1500914⟩ 509185 8391610
        (by decide +kernel) (by decide +kernel)

private def latePrice119 : Offer :=
    ⟨⟨144500,484290,0,64948350,
        [97868,94699,93185,92162,91376,90731,90178,89690,89249,88846,88470,88117,87782,
            87462,87152,86852,86559,86272,85988,85706,85424,85143,84859,84571,
            84278,83978,83669,83349,83014,82662,82287,81884,81445,80958,80406,
            79763,78979,77959,76452,73299]⟩,7000000⟩

private theorem latePrice119_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice119) :=
    late_offer f latePrice119 ⟨6320,1500914⟩ 385737 6566163
        (by decide +kernel) (by decide +kernel)

private def latePrice120 : Offer :=
    ⟨⟨147250,390820,0,51884779,
        [98781,95671,94186,93182,92411,91778,91235,90756,90324,89928,89560,89213,88885,
            88570,88266,87972,87685,87402,87123,86847,86571,86294,86016,85733,
            85446,85152,84849,84534,84206,83860,83492,83097,82665,82188,81646,
            81015,80246,79245,77766,74672]⟩,7000000⟩

private theorem latePrice120_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice120) :=
    late_offer f latePrice120 ⟨6320,1500914⟩ 309231 5435902
        (by decide +kernel) (by decide +kernel)

private def latePrice121 : Offer :=
    ⟨⟨146500,323445,0,66340996,
        [99658,96531,95039,94029,93253,92617,92071,91590,91155,90757,90387,90038,89708,
            89392,89087,88790,88501,88218,87937,87659,87382,87104,86823,86540,
            86251,85955,85650,85334,85004,84656,84286,83889,83455,82975,82431,
            81796,81023,80016,78529,75419]⟩,7000000⟩

private theorem latePrice121_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice121) :=
    late_offer f latePrice121 ⟨6320,1500914⟩ 254798 4573645
        (by decide +kernel) (by decide +kernel)

private def latePrice122 : Offer :=
    ⟨⟨148000,227039,0,69612068,
        [101204,98109,96631,95631,94863,94233,93693,93216,92786,92391,92025,91680,91353,
            91040,90738,90444,90158,89877,89600,89324,89050,88774,88497,88216,
            87930,87637,87335,87022,86695,86351,85985,85591,85162,84686,84147,
            83519,82753,81757,80285,77205]⟩,7000000⟩

private theorem latePrice122_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice122) :=
    late_offer f latePrice122 ⟨6320,1500914⟩ 177139 3324639
        (by decide +kernel) (by decide +kernel)

private def latePrice123 : Offer :=
    ⟨⟨147250,198369,0,84923630,
        [101822,98710,97224,96219,95447,94813,94270,93791,93359,92962,92594,92247,91918,
            91603,91300,91005,90717,90435,90156,89879,89603,89326,89047,88765,
            88477,88182,87879,87565,87236,86890,86522,86126,85694,85216,84674,
            84042,83273,82271,80791,77695]⟩,7000000⟩

private theorem latePrice123_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice123) :=
    late_offer f latePrice123 ⟨6320,1500914⟩ 154296 2936396
        (by decide +kernel) (by decide +kernel)

private def latePrice124 : Offer :=
    ⟨⟨149500,166362,0,70516084,
        [102536,99471,98008,97018,96258,95633,95099,94627,94201,93810,93447,93106,92782,
            92472,92173,91883,91599,91321,91046,90773,90501,90229,89954,89676,
            89393,89103,88804,88494,88170,87829,87467,87077,86652,86181,85647,
            85025,84267,83280,81823,78773]⟩,7000000⟩

private theorem latePrice124_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice124) :=
    late_offer f latePrice124 ⟨6320,1500914⟩ 128686 2510202
        (by decide +kernel) (by decide +kernel)

private def latePrice125 : Offer :=
    ⟨⟨148500,153921,0,85476448,
        [102902,99816,98342,97345,96580,95952,95413,94938,94509,94116,93750,93407,93080,
            92768,92467,92175,91889,91609,91332,91058,90784,90510,90233,89953,
            89668,89376,89075,88763,88437,88094,87729,87336,86908,86434,85897,
            85270,84507,83513,82045,78975]⟩,7000000⟩

private theorem latePrice125_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice125) :=
    late_offer f latePrice125 ⟨6320,1500914⟩ 118882 2334463
        (by decide +kernel) (by decide +kernel)

private def latePrice126 : Offer :=
    ⟨⟨149500,124711,0,86211754,
        [103789,100723,99260,98269,97509,96885,96350,95878,95452,95061,94698,94356,94032,
            93722,93423,93133,92849,92571,92296,92023,91751,91478,91204,90925,
            90642,90352,90053,89743,89419,89078,88716,88326,87901,87429,86896,
            86273,85515,84528,83070,80019]⟩,7000000⟩

private theorem latePrice126_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice126) :=
    late_offer f latePrice126 ⟨6320,1500914⟩ 95759 1928895
        (by decide +kernel) (by decide +kernel)

private def latePrice127 : Offer :=
    ⟨⟨131250,4782103,0,62718232,
        [86832,83353,81692,80568,79706,78997,78390,77855,77371,76928,76516,76129,75761,
            75409,75070,74740,74419,74103,73791,73482,73173,72864,72552,72236,
            71915,71586,71247,70895,70528,70141,69730,69287,68805,68271,67665,
            66959,66099,64979,63325,59865]⟩,8000000⟩

private theorem latePrice127_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice127) :=
    late_offer f latePrice127 ⟨6120,1364002⟩ 4118049 48684174
        (by decide +kernel) (by decide +kernel)

private def latePrice128 : Offer :=
    ⟨⟨134250,3861921,0,50282340,
        [87874,84473,82849,81751,80907,80215,79621,79098,78625,78192,77789,77411,77051,
            76707,76375,76053,75739,75430,75125,74823,74521,74218,73914,73605,
            73291,72969,72637,72294,71935,71556,71154,70722,70250,69728,69136,
            68445,67604,66509,64892,61509]⟩,8000000⟩

private theorem latePrice128_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice128) :=
    late_offer f latePrice128 ⟨6120,1364002⟩ 3306599 40712670
        (by decide +kernel) (by decide +kernel)

private def latePrice129 : Offer :=
    ⟨⟨134250,2715291,0,67262217,
        [89684,86281,84657,83558,82714,82021,81428,80904,80431,79998,79595,79216,78856,
            78512,78180,77858,77543,77234,76929,76627,76325,76022,75717,75409,
            75094,74772,74441,74097,73737,73359,72957,72524,72052,71530,70937,
            70246,69405,68310,66692,63308]⟩,8000000⟩

private theorem latePrice129_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice129) :=
    late_offer f latePrice129 ⟨6120,1364002⟩ 2307537 29893942
        (by decide +kernel) (by decide +kernel)

private def latePrice130 : Offer :=
    ⟨⟨137000,1591929,0,71341245,
        [92281,88946,87354,86276,85449,84770,84188,83674,83211,82786,82391,82020,81667,
            81330,81004,80688,80380,80077,79778,79482,79186,78889,78590,78287,
            77979,77664,77339,77001,76649,76278,75884,75460,74997,74485,73904,
            73227,72402,71329,69743,66425]⟩,8000000⟩

private theorem latePrice130_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice130) :=
    late_offer f latePrice130 ⟨6120,1364002⟩ 1335869 18772680
        (by decide +kernel) (by decide +kernel)

private def latePrice131 : Offer :=
    ⟨⟨144500,479430,0,64362515,
        [97791,94628,93117,92095,91310,90666,90114,89627,89187,88784,88409,88057,87723,
            87402,87094,86794,86502,86214,85931,85649,85368,85087,84803,84516,
            84224,83924,83616,83296,82962,82610,82236,81833,81395,80908,80357,
            79715,78932,77914,76409,73260]⟩,8000000⟩

private theorem latePrice131_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice131) :=
    late_offer f latePrice131 ⟨6120,1364002⟩ 390558 6515523
        (by decide +kernel) (by decide +kernel)

private def latePrice132 : Offer :=
    ⟨⟨147000,394492,0,52472896,
        [98620,95511,94026,93022,92250,91617,91074,90595,90163,89767,89399,89052,88724,
            88409,88106,87811,87523,87241,86962,86686,86410,86133,85854,85572,
            85284,84990,84687,84373,84044,83698,83330,82935,82503,82025,81484,
            80852,80083,79081,77602,74507]⟩,8000000⟩

private theorem latePrice132_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice132) :=
    late_offer f latePrice132 ⟨6120,1364002⟩ 319623 5488903
        (by decide +kernel) (by decide +kernel)

private def latePrice133 : Offer :=
    ⟨⟨146250,326385,0,67078201,
        [99498,96372,94879,93869,93093,92457,91911,91429,90995,90597,90226,89878,89548,
            89231,88926,88630,88341,88057,87777,87499,87221,86943,86663,86379,
            86090,85794,85489,85173,84843,84495,84125,83727,83294,82813,82269,
            81634,80860,79854,78366,75255]⟩,8000000⟩

private theorem latePrice133_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice133) :=
    late_offer f latePrice133 ⟨6120,1364002⟩ 263393 4618158
        (by decide +kernel) (by decide +kernel)

private def latePrice134 : Offer :=
    ⟨⟨148000,224622,0,68940858,
        [101123,98034,96558,95560,94793,94164,93625,93149,92720,92326,91960,91616,91289,
            90976,90675,90382,90096,89816,89539,89264,88989,88715,88438,88157,
            87871,87579,87278,86965,86639,86295,85929,85536,85108,84633,84095,
            83467,82703,81707,80237,77161]⟩,8000000⟩

private theorem latePrice134_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice134) :=
    late_offer f latePrice134 ⟨6120,1364002⟩ 179602 3300519
        (by decide +kernel) (by decide +kernel)

private def latePrice135 : Offer :=
    ⟨⟨145250,228800,0,98941062,
        [101116,97967,96463,95445,94664,94023,93473,92988,92551,92149,91776,91425,91092,
            90774,90466,90168,89877,89591,89309,89028,88749,88469,88186,87900,
            87609,87311,87004,86686,86353,86003,85630,85230,84793,84309,83760,
            83121,82342,81327,79829,76695]⟩,8000000⟩

private theorem latePrice135_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice135) :=
    late_offer f latePrice135 ⟨6120,1364002⟩ 183235 3340501
        (by decide +kernel) (by decide +kernel)

private def latePrice136 : Offer :=
    ⟨⟨147250,196274,0,84101342,
        [101740,98633,97150,96146,95376,94743,94201,93723,93291,92895,92527,92181,91853,
            91539,91235,90941,90654,90372,90093,89817,89541,89265,88986,88704,
            88417,88123,87820,87506,87178,86833,86465,86070,85639,85162,84621,
            83989,83221,82221,80743,77651]⟩,8000000⟩

private theorem latePrice136_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice136) :=
    late_offer f latePrice136 ⟨6120,1364002⟩ 156502 2915791
        (by decide +kernel) (by decide +kernel)

private def latePrice137 : Offer :=
    ⟨⟨149250,167838,0,71288668,
        [102374,99309,97846,96856,96096,95472,94937,94465,94039,93649,93286,92944,92620,
            92310,92011,91721,91437,91159,90884,90611,90339,90067,89792,89514,
            89231,88940,88642,88332,88008,87667,87304,86915,86490,86018,85485,
            84862,84104,83117,81659,78608]⟩,8000000⟩

private theorem latePrice137_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice137) :=
    late_offer f latePrice137 ⟨6120,1364002⟩ 133235 2536836
        (by decide +kernel) (by decide +kernel)

private def latePrice138 : Offer :=
    ⟨⟨150500,130060,0,71638874,
        [103450,100410,98959,97977,97223,96604,96074,95606,95183,94796,94436,94097,93776,
            93468,93172,92884,92603,92327,92054,91784,91514,91243,90971,90695,
            90414,90126,89830,89523,89202,88863,88504,88117,87695,87228,86699,
            86081,85329,84350,82904,79878]⟩,8000000⟩

private theorem latePrice138_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice138) :=
    late_offer f latePrice138 ⟨6120,1364002⟩ 102586 2014197
        (by decide +kernel) (by decide +kernel)

private def latePrice139 : Offer :=
    ⟨⟨142000,573653,0,77849013,
        [96893,93680,92145,91107,90310,89656,89095,88600,88153,87744,87363,87005,86665,
            86340,86027,85722,85425,85133,84845,84559,84274,83988,83700,83408,
            83111,82807,82493,82168,81829,81471,81091,80682,80237,79742,79183,
            78530,77735,76700,75171,71971]⟩,9000000⟩

private theorem latePrice139_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice139) :=
    late_offer f latePrice139 ⟨5920,1207775⟩ 481304 7646177
        (by decide +kernel) (by decide +kernel)

private def latePrice140 : Offer :=
    ⟨⟨144500,474108,0,63724203,
        [97707,94549,93042,92021,91238,90595,90044,89558,89119,88717,88342,87991,87657,
            87337,87029,86730,86438,86151,85868,85587,85307,85026,84743,84456,
            84164,83865,83557,83238,82904,82553,82179,81777,81339,80854,80304,
            79662,78881,77863,76361,73217]⟩,9000000⟩

private theorem latePrice140_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice140) :=
    late_offer f latePrice140 ⟨5920,1207775⟩ 395924 6473330
        (by decide +kernel) (by decide +kernel)

private def latePrice141 : Offer :=
    ⟨⟨145750,264467,0,82037263,
        [100316,97184,95689,94677,93900,93262,92716,92233,91798,91399,91028,90679,90348,
            90031,89725,89429,89139,88855,88574,88295,88017,87738,87457,87173,
            86884,86587,86282,85965,85634,85285,84915,84516,84082,83600,83055,
            82418,81643,80634,79144,76025]⟩,9000000⟩

private theorem latePrice141_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice141) :=
    late_offer f latePrice141 ⟨5920,1207775⟩ 218202 3830587
        (by decide +kernel) (by decide +kernel)

private def latePrice142 : Offer :=
    ⟨⟨148000,221996,0,68205816,
        [101035,97951,96478,95482,94717,94089,93550,93075,92647,92254,91888,91545,91219,
            90906,90605,90313,90028,89748,89471,89197,88923,88649,88372,88092,
            87807,87515,87214,86902,86576,86233,85868,85476,85048,84574,84036,
            83409,82646,81653,80185,77114]⟩,9000000⟩

private theorem latePrice142_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice142) :=
    late_offer f latePrice142 ⟨5920,1207775⟩ 182364 3281376
        (by decide +kernel) (by decide +kernel)

private def latePrice143 : Offer :=
    ⟨⟨147250,193974,0,83208198,
        [101649,98549,97068,96067,95298,94666,94125,93648,93217,92822,92455,92109,91781,
            91467,91165,90871,90584,90303,90025,89749,89474,89198,88920,88638,
            88352,88058,87756,87442,87115,86770,86403,86008,85578,85101,84561,
            83931,83164,82165,80689,77602]⟩,9000000⟩

private theorem latePrice143_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice143) :=
    late_offer f latePrice143 ⟨5920,1207775⟩ 158956 2899351
        (by decide +kernel) (by decide +kernel)

private def latePrice144 : Offer :=
    ⟨⟨144750,626528,0,48839064,
        [96268,93123,91621,90605,89825,89185,88636,88151,87714,87313,86941,86590,86258,
            85939,85632,85334,85043,84758,84476,84196,83916,83636,83354,83069,
            82778,82480,82173,81855,81523,81173,80801,80400,79964,79480,78932,
            78293,77514,76501,75003,71870]⟩,10000000⟩

private theorem latePrice144_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice144) :=
    late_offer f latePrice144 ⟨5720,1032108⟩ 540203 8363886
        (by decide +kernel) (by decide +kernel)

private def latePrice145 : Offer :=
    ⟨⟨144250,477491,0,64320234,
        [97533,94376,92869,91849,91066,90423,89872,89386,88947,88545,88171,87819,87485,
            87166,86858,86559,86267,85980,85697,85416,85135,84854,84571,84285,
            83993,83694,83386,83067,82733,82382,82008,81606,81168,80683,80133,
            79491,78710,77692,76189,73045]⟩,10000000⟩

private theorem latePrice145_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice145) :=
    late_offer f latePrice145 ⟨5720,1032108⟩ 409893 6549484
        (by decide +kernel) (by decide +kernel)

private def latePrice146 : Offer :=
    ⟨⟨146750,392831,0,52423824,
        [98360,95258,93776,92774,92004,91372,90830,90352,89921,89526,89158,88812,88484,
            88170,87867,87573,87286,87004,86726,86450,86174,85898,85620,85338,
            85051,84757,84455,84141,83813,83468,83100,82705,82275,81797,81257,
            80626,79858,78858,77380,74289]⟩,10000000⟩

private theorem latePrice146_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice146) :=
    late_offer f latePrice146 ⟨5720,1032108⟩ 335846 5521212
        (by decide +kernel) (by decide +kernel)

private def latePrice147 : Offer :=
    ⟨⟨145750,261158,0,81108026,
        [100219,97094,95602,94592,93817,93180,92635,92153,91719,91321,90950,90602,90272,
            89955,89650,89354,89065,88781,88501,88222,87945,87667,87386,87103,
            86814,86518,86213,85897,85566,85218,84848,84451,84017,83536,82992,
            82356,81583,80575,79087,75974]⟩,10000000⟩

private theorem latePrice147_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice147) :=
    late_offer f latePrice147 ⟨5720,1032108⟩ 221798 3813479
        (by decide +kernel) (by decide +kernel)

private def latePrice148 : Offer :=
    ⟨⟨147750,223497,0,68824010,
        [100857,97775,96302,95306,94542,93914,93376,92901,92472,92080,91714,91371,91045,
            90732,90432,90139,89854,89574,89298,89023,88750,88475,88199,87919,
            87634,87342,87041,86729,86403,86060,85695,85303,84875,84401,83863,
            83236,82473,81480,80012,76940]⟩,10000000⟩

private theorem latePrice148_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice148) :=
    late_offer f latePrice148 ⟨5720,1032108⟩ 189187 3324225
        (by decide +kernel) (by decide +kernel)

private def latePrice149 : Offer :=
    ⟨⟨147000,195251,0,83943374,
        [101472,98373,96893,95892,95123,94492,93951,93473,93043,92648,92281,91935,91607,
            91294,90991,90698,90411,90129,89851,89576,89300,89024,88747,88465,
            88178,87885,87583,87269,86942,86597,86230,85835,85405,84929,84388,
            83758,82991,81992,80517,77429]⟩,10000000⟩

private theorem latePrice149_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice149) :=
    late_offer f latePrice149 ⟨5720,1032108⟩ 164933 2937416
        (by decide +kernel) (by decide +kernel)

private def latePrice150 : Offer :=
    ⟨⟨144250,471205,0,63560526,
        [97432,94283,92779,91762,90980,90339,89789,89304,88866,88465,88091,87740,87407,
            87088,86781,86482,86191,85905,85622,85342,85062,84782,84499,84213,
            83922,83623,83316,82997,82664,82313,81941,81539,81102,80618,80069,
            79428,78648,77633,76132,72993]⟩,11000000⟩

private theorem latePrice150_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice150) :=
    late_offer f latePrice150 ⟨5520,836876⟩ 416604 6524307
        (by decide +kernel) (by decide +kernel)

private def latePrice151 : Offer :=
    ⟨⟨147750,220381,0,67953043,
        [100751,97676,96207,95213,94451,93824,93287,92813,92386,91994,91629,91286,90961,
            90649,90349,90058,89773,89494,89218,88944,88671,88397,88121,87841,
            87557,87266,86965,86654,86329,85986,85622,85230,84804,84330,83794,
            83168,82407,81415,79950,76884]⟩,11000000⟩

private theorem latePrice151_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice151) :=
    late_offer f latePrice151 ⟨5520,836876⟩ 192642 3314564
        (by decide +kernel) (by decide +kernel)

private def latePrice152 : Offer :=
    ⟨⟨147000,192535,0,82881169,
        [101364,98272,96796,95797,95030,94400,93860,93384,92954,92560,92194,91849,91522,
            91209,90907,90614,90328,90047,89770,89494,89220,88945,88667,88386,
            88100,87807,87506,87193,86866,86522,86156,85762,85333,84857,84318,
            83689,82923,81926,80453,77371]⟩,11000000⟩

private theorem latePrice152_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice152) :=
    late_offer f latePrice152 ⟨5520,836876⟩ 168016 2929720
        (by decide +kernel) (by decide +kernel)

private def latePrice153 : Offer :=
    ⟨⟨148000,152225,0,85091525,
        [102360,99290,97823,96831,96069,95443,94907,94434,94007,93616,93252,92909,92584,
            92273,91974,91682,91398,91119,90844,90570,90297,90024,89748,89469,
            89185,88894,88595,88284,87959,87617,87254,86862,86436,85963,85428,
            84803,84043,83052,81589,78528]⟩,11000000⟩

private theorem latePrice153_ok (f : SecondProjection.Fine q) :
        ReadyBook q (fun _ => latePrice153) :=
    late_offer f latePrice153 ⟨5520,836876⟩ 132369 2372602
        (by decide +kernel) (by decide +kernel)

private def lateBook : ℕ → Offer :=
    (branch 77
        (branch 38
            (branch 19
                (branch 9
                    (branch 4
                        (branch 2
                            (branch 1 (fun _ => latePrice0) (fun _ => latePrice1))
                            (branch 3 (fun _ => latePrice2) (fun _ => latePrice3)))
                        (branch 6
                            (branch 5 (fun _ => latePrice4) (fun _ => latePrice5))
                            (branch 7
                                (fun _ => latePrice6)
                                (branch 8 (fun _ => latePrice7) (fun _ => latePrice8)))))
                    (branch 14
                        (branch 11
                            (branch 10 (fun _ => latePrice9) (fun _ => latePrice10))
                            (branch 12
                                (fun _ => latePrice11)
                                (branch 13 (fun _ => latePrice12) (fun _ => latePrice13))))
                        (branch 16
                            (branch 15 (fun _ => latePrice14) (fun _ => latePrice15))
                            (branch 17
                                (fun _ => latePrice16)
                                (branch 18 (fun _ => latePrice17) (fun _ => latePrice18))))))
                (branch 28
                    (branch 23
                        (branch 21
                            (branch 20 (fun _ => latePrice19) (fun _ => latePrice20))
                            (branch 22 (fun _ => latePrice21) (fun _ => latePrice22)))
                        (branch 25
                            (branch 24 (fun _ => latePrice23) (fun _ => latePrice24))
                            (branch 26
                                (fun _ => latePrice25)
                                (branch 27 (fun _ => latePrice26) (fun _ => latePrice27)))))
                    (branch 33
                        (branch 30
                            (branch 29 (fun _ => latePrice28) (fun _ => latePrice29))
                            (branch 31
                                (fun _ => latePrice30)
                                (branch 32 (fun _ => latePrice31) (fun _ => latePrice32))))
                        (branch 35
                            (branch 34 (fun _ => latePrice33) (fun _ => latePrice34))
                            (branch 36
                                (fun _ => latePrice35)
                                (branch 37 (fun _ => latePrice36) (fun _ => latePrice37)))))))
            (branch 57
                (branch 47
                    (branch 42
                        (branch 40
                            (branch 39 (fun _ => latePrice38) (fun _ => latePrice39))
                            (branch 41 (fun _ => latePrice40) (fun _ => latePrice41)))
                        (branch 44
                            (branch 43 (fun _ => latePrice42) (fun _ => latePrice43))
                            (branch 45
                                (fun _ => latePrice44)
                                (branch 46 (fun _ => latePrice45) (fun _ => latePrice46)))))
                    (branch 52
                        (branch 49
                            (branch 48 (fun _ => latePrice47) (fun _ => latePrice48))
                            (branch 50
                                (fun _ => latePrice49)
                                (branch 51 (fun _ => latePrice50) (fun _ => latePrice51))))
                        (branch 54
                            (branch 53 (fun _ => latePrice52) (fun _ => latePrice53))
                            (branch 55
                                (fun _ => latePrice54)
                                (branch 56 (fun _ => latePrice55) (fun _ => latePrice56))))))
                (branch 67
                    (branch 62
                        (branch 59
                            (branch 58 (fun _ => latePrice57) (fun _ => latePrice58))
                            (branch 60
                                (fun _ => latePrice59)
                                (branch 61 (fun _ => latePrice60) (fun _ => latePrice61))))
                        (branch 64
                            (branch 63 (fun _ => latePrice62) (fun _ => latePrice63))
                            (branch 65
                                (fun _ => latePrice64)
                                (branch 66 (fun _ => latePrice65) (fun _ => latePrice66)))))
                    (branch 72
                        (branch 69
                            (branch 68 (fun _ => latePrice67) (fun _ => latePrice68))
                            (branch 70
                                (fun _ => latePrice69)
                                (branch 71 (fun _ => latePrice70) (fun _ => latePrice71))))
                        (branch 74
                            (branch 73 (fun _ => latePrice72) (fun _ => latePrice73))
                            (branch 75
                                (fun _ => latePrice74)
                                (branch 76 (fun _ => latePrice75) (fun _ => latePrice76))))))))
        (branch 115
            (branch 96
                (branch 86
                    (branch 81
                        (branch 79
                            (branch 78 (fun _ => latePrice77) (fun _ => latePrice78))
                            (branch 80 (fun _ => latePrice79) (fun _ => latePrice80)))
                        (branch 83
                            (branch 82 (fun _ => latePrice81) (fun _ => latePrice82))
                            (branch 84
                                (fun _ => latePrice83)
                                (branch 85 (fun _ => latePrice84) (fun _ => latePrice85)))))
                    (branch 91
                        (branch 88
                            (branch 87 (fun _ => latePrice86) (fun _ => latePrice87))
                            (branch 89
                                (fun _ => latePrice88)
                                (branch 90 (fun _ => latePrice89) (fun _ => latePrice90))))
                        (branch 93
                            (branch 92 (fun _ => latePrice91) (fun _ => latePrice92))
                            (branch 94
                                (fun _ => latePrice93)
                                (branch 95 (fun _ => latePrice94) (fun _ => latePrice95))))))
                (branch 105
                    (branch 100
                        (branch 98
                            (branch 97 (fun _ => latePrice96) (fun _ => latePrice97))
                            (branch 99 (fun _ => latePrice98) (fun _ => latePrice99)))
                        (branch 102
                            (branch 101 (fun _ => latePrice100) (fun _ => latePrice101))
                            (branch 103
                                (fun _ => latePrice102)
                                (branch 104 (fun _ => latePrice103) (fun _ => latePrice104)))))
                    (branch 110
                        (branch 107
                            (branch 106 (fun _ => latePrice105) (fun _ => latePrice106))
                            (branch 108
                                (fun _ => latePrice107)
                                (branch 109 (fun _ => latePrice108) (fun _ => latePrice109))))
                        (branch 112
                            (branch 111 (fun _ => latePrice110) (fun _ => latePrice111))
                            (branch 113
                                (fun _ => latePrice112)
                                (branch 114 (fun _ => latePrice113) (fun _ => latePrice114)))))))
            (branch 134
                (branch 124
                    (branch 119
                        (branch 117
                            (branch 116 (fun _ => latePrice115) (fun _ => latePrice116))
                            (branch 118 (fun _ => latePrice117) (fun _ => latePrice118)))
                        (branch 121
                            (branch 120 (fun _ => latePrice119) (fun _ => latePrice120))
                            (branch 122
                                (fun _ => latePrice121)
                                (branch 123 (fun _ => latePrice122) (fun _ => latePrice123)))))
                    (branch 129
                        (branch 126
                            (branch 125 (fun _ => latePrice124) (fun _ => latePrice125))
                            (branch 127
                                (fun _ => latePrice126)
                                (branch 128 (fun _ => latePrice127) (fun _ => latePrice128))))
                        (branch 131
                            (branch 130 (fun _ => latePrice129) (fun _ => latePrice130))
                            (branch 132
                                (fun _ => latePrice131)
                                (branch 133 (fun _ => latePrice132) (fun _ => latePrice133))))))
                (branch 144
                    (branch 139
                        (branch 136
                            (branch 135 (fun _ => latePrice134) (fun _ => latePrice135))
                            (branch 137
                                (fun _ => latePrice136)
                                (branch 138 (fun _ => latePrice137) (fun _ => latePrice138))))
                        (branch 141
                            (branch 140 (fun _ => latePrice139) (fun _ => latePrice140))
                            (branch 142
                                (fun _ => latePrice141)
                                (branch 143 (fun _ => latePrice142) (fun _ => latePrice143)))))
                    (branch 149
                        (branch 146
                            (branch 145 (fun _ => latePrice144) (fun _ => latePrice145))
                            (branch 147
                                (fun _ => latePrice146)
                                (branch 148 (fun _ => latePrice147) (fun _ => latePrice148))))
                        (branch 151
                            (branch 150 (fun _ => latePrice149) (fun _ => latePrice150))
                            (branch 152
                                (fun _ => latePrice151)
                                (branch 153 (fun _ => latePrice152) (fun _ => latePrice153)))))))))

private theorem lateBook_ok (f : SecondProjection.Fine q) : ReadyBook q lateBook :=
    (branch_ok 77
        (branch_ok 38
            (branch_ok 19
                (branch_ok 9
                    (branch_ok 4
                        (branch_ok 2
                            (branch_ok 1 (latePrice0_ok f) (latePrice1_ok f))
                            (branch_ok 3 (latePrice2_ok f) (latePrice3_ok f)))
                        (branch_ok 6
                            (branch_ok 5 (latePrice4_ok f) (latePrice5_ok f))
                            (branch_ok 7
                                (latePrice6_ok f)
                                (branch_ok 8 (latePrice7_ok f) (latePrice8_ok f)))))
                    (branch_ok 14
                        (branch_ok 11
                            (branch_ok 10 (latePrice9_ok f) (latePrice10_ok f))
                            (branch_ok 12
                                (latePrice11_ok f)
                                (branch_ok 13 (latePrice12_ok f) (latePrice13_ok f))))
                        (branch_ok 16
                            (branch_ok 15 (latePrice14_ok f) (latePrice15_ok f))
                            (branch_ok 17
                                (latePrice16_ok f)
                                (branch_ok 18 (latePrice17_ok f) (latePrice18_ok f))))))
                (branch_ok 28
                    (branch_ok 23
                        (branch_ok 21
                            (branch_ok 20 (latePrice19_ok f) (latePrice20_ok f))
                            (branch_ok 22 (latePrice21_ok f) (latePrice22_ok f)))
                        (branch_ok 25
                            (branch_ok 24 (latePrice23_ok f) (latePrice24_ok f))
                            (branch_ok 26
                                (latePrice25_ok f)
                                (branch_ok 27 (latePrice26_ok f) (latePrice27_ok f)))))
                    (branch_ok 33
                        (branch_ok 30
                            (branch_ok 29 (latePrice28_ok f) (latePrice29_ok f))
                            (branch_ok 31
                                (latePrice30_ok f)
                                (branch_ok 32 (latePrice31_ok f) (latePrice32_ok f))))
                        (branch_ok 35
                            (branch_ok 34 (latePrice33_ok f) (latePrice34_ok f))
                            (branch_ok 36
                                (latePrice35_ok f)
                                (branch_ok 37 (latePrice36_ok f) (latePrice37_ok f)))))))
            (branch_ok 57
                (branch_ok 47
                    (branch_ok 42
                        (branch_ok 40
                            (branch_ok 39 (latePrice38_ok f) (latePrice39_ok f))
                            (branch_ok 41 (latePrice40_ok f) (latePrice41_ok f)))
                        (branch_ok 44
                            (branch_ok 43 (latePrice42_ok f) (latePrice43_ok f))
                            (branch_ok 45
                                (latePrice44_ok f)
                                (branch_ok 46 (latePrice45_ok f) (latePrice46_ok f)))))
                    (branch_ok 52
                        (branch_ok 49
                            (branch_ok 48 (latePrice47_ok f) (latePrice48_ok f))
                            (branch_ok 50
                                (latePrice49_ok f)
                                (branch_ok 51 (latePrice50_ok f) (latePrice51_ok f))))
                        (branch_ok 54
                            (branch_ok 53 (latePrice52_ok f) (latePrice53_ok f))
                            (branch_ok 55
                                (latePrice54_ok f)
                                (branch_ok 56 (latePrice55_ok f) (latePrice56_ok f))))))
                (branch_ok 67
                    (branch_ok 62
                        (branch_ok 59
                            (branch_ok 58 (latePrice57_ok f) (latePrice58_ok f))
                            (branch_ok 60
                                (latePrice59_ok f)
                                (branch_ok 61 (latePrice60_ok f) (latePrice61_ok f))))
                        (branch_ok 64
                            (branch_ok 63 (latePrice62_ok f) (latePrice63_ok f))
                            (branch_ok 65
                                (latePrice64_ok f)
                                (branch_ok 66 (latePrice65_ok f) (latePrice66_ok f)))))
                    (branch_ok 72
                        (branch_ok 69
                            (branch_ok 68 (latePrice67_ok f) (latePrice68_ok f))
                            (branch_ok 70
                                (latePrice69_ok f)
                                (branch_ok 71 (latePrice70_ok f) (latePrice71_ok f))))
                        (branch_ok 74
                            (branch_ok 73 (latePrice72_ok f) (latePrice73_ok f))
                            (branch_ok 75
                                (latePrice74_ok f)
                                (branch_ok 76 (latePrice75_ok f) (latePrice76_ok f))))))))
        (branch_ok 115
            (branch_ok 96
                (branch_ok 86
                    (branch_ok 81
                        (branch_ok 79
                            (branch_ok 78 (latePrice77_ok f) (latePrice78_ok f))
                            (branch_ok 80 (latePrice79_ok f) (latePrice80_ok f)))
                        (branch_ok 83
                            (branch_ok 82 (latePrice81_ok f) (latePrice82_ok f))
                            (branch_ok 84
                                (latePrice83_ok f)
                                (branch_ok 85 (latePrice84_ok f) (latePrice85_ok f)))))
                    (branch_ok 91
                        (branch_ok 88
                            (branch_ok 87 (latePrice86_ok f) (latePrice87_ok f))
                            (branch_ok 89
                                (latePrice88_ok f)
                                (branch_ok 90 (latePrice89_ok f) (latePrice90_ok f))))
                        (branch_ok 93
                            (branch_ok 92 (latePrice91_ok f) (latePrice92_ok f))
                            (branch_ok 94
                                (latePrice93_ok f)
                                (branch_ok 95 (latePrice94_ok f) (latePrice95_ok f))))))
                (branch_ok 105
                    (branch_ok 100
                        (branch_ok 98
                            (branch_ok 97 (latePrice96_ok f) (latePrice97_ok f))
                            (branch_ok 99 (latePrice98_ok f) (latePrice99_ok f)))
                        (branch_ok 102
                            (branch_ok 101 (latePrice100_ok f) (latePrice101_ok f))
                            (branch_ok 103
                                (latePrice102_ok f)
                                (branch_ok 104 (latePrice103_ok f) (latePrice104_ok f)))))
                    (branch_ok 110
                        (branch_ok 107
                            (branch_ok 106 (latePrice105_ok f) (latePrice106_ok f))
                            (branch_ok 108
                                (latePrice107_ok f)
                                (branch_ok 109 (latePrice108_ok f) (latePrice109_ok f))))
                        (branch_ok 112
                            (branch_ok 111 (latePrice110_ok f) (latePrice111_ok f))
                            (branch_ok 113
                                (latePrice112_ok f)
                                (branch_ok 114 (latePrice113_ok f) (latePrice114_ok f)))))))
            (branch_ok 134
                (branch_ok 124
                    (branch_ok 119
                        (branch_ok 117
                            (branch_ok 116 (latePrice115_ok f) (latePrice116_ok f))
                            (branch_ok 118 (latePrice117_ok f) (latePrice118_ok f)))
                        (branch_ok 121
                            (branch_ok 120 (latePrice119_ok f) (latePrice120_ok f))
                            (branch_ok 122
                                (latePrice121_ok f)
                                (branch_ok 123 (latePrice122_ok f) (latePrice123_ok f)))))
                    (branch_ok 129
                        (branch_ok 126
                            (branch_ok 125 (latePrice124_ok f) (latePrice125_ok f))
                            (branch_ok 127
                                (latePrice126_ok f)
                                (branch_ok 128 (latePrice127_ok f) (latePrice128_ok f))))
                        (branch_ok 131
                            (branch_ok 130 (latePrice129_ok f) (latePrice130_ok f))
                            (branch_ok 132
                                (latePrice131_ok f)
                                (branch_ok 133 (latePrice132_ok f) (latePrice133_ok f))))))
                (branch_ok 144
                    (branch_ok 139
                        (branch_ok 136
                            (branch_ok 135 (latePrice134_ok f) (latePrice135_ok f))
                            (branch_ok 137
                                (latePrice136_ok f)
                                (branch_ok 138 (latePrice137_ok f) (latePrice138_ok f))))
                        (branch_ok 141
                            (branch_ok 140 (latePrice139_ok f) (latePrice140_ok f))
                            (branch_ok 142
                                (latePrice141_ok f)
                                (branch_ok 143 (latePrice142_ok f) (latePrice143_ok f)))))
                    (branch_ok 149
                        (branch_ok 146
                            (branch_ok 145 (latePrice144_ok f) (latePrice145_ok f))
                            (branch_ok 147
                                (latePrice146_ok f)
                                (branch_ok 148 (latePrice147_ok f) (latePrice148_ok f))))
                        (branch_ok 151
                            (branch_ok 150 (latePrice149_ok f) (latePrice150_ok f))
                            (branch_ok 152
                                (latePrice151_ok f)
                                (branch_ok 153 (latePrice152_ok f) (latePrice153_ok f)))))))))

private def riskStrip0 : Strip :=
    ⟨216353579,13345,14242,
        ⟨169447632,25187500,507175000,396950000,396950000,⟨925000,7555,0,33222871,15878,27064⟩,
            [⟨3125000,16568324,8302500,false⟩,⟨6250000,16778954,8302500,false⟩,
                ⟨9375000,16983201,8302500,false⟩,
                ⟨25000000,17180875,8302500,false⟩,
                ⟨137500000,17286694,8302500,false⟩]⟩,
        537500000,
        [⟨572403579,13345,14242,321146421,4460870,1832129,1108849,
            ⟨4510485,330000000,332504,604395000,238962188,326115198,128852000,
                42155489252,1090936812,2607956299,362741401⟩,
            [(54168,4),(82242,10)]⟩]⟩

private theorem riskStrip0_ok :
        stripTest (refined 125000000 427300000) lateBook 22000000 riskStrip0 = true := by
    decide +kernel

private def riskStrip1 : Strip :=
    ⟨263259527,11469,15565,
        ⟨216353579,25187500,509600000,451375000,451375000,⟨825000,70801,0,33249513,18055,29038⟩,
            [⟨9375000,16568324,8302500,false⟩,⟨15625000,17358155,8302500,false⟩,
                ⟨18750000,17850514,8302500,false⟩,
                ⟨25000000,18085709,8302500,false⟩,
                ⟨37500000,18532919,8302500,false⟩,
                ⟨137500000,19145109,8302500,false⟩]⟩,
        537500000,
        [⟨566221131,11469,14495,274240473,5249654,2167798,1449573,
            ⟨5308042,325000000,397557,586218750,250617188,322941369,126922000,
                35149219293,1225791536,2526483961,355807619⟩,
            [(42533,0),(45884,0),(55290,2),(82495,4)]⟩,
         ⟨580581697,12118,15070,302961604,3650187,1475810,1380168,
            ⟨3690785,336000000,264185,626572800,294159819,332002147,131168000,
                52622453818,1894610161,2766094444,371240532⟩,
            [(46119,1),(57071,4),(83070,9)]⟩,
         ⟨594942263,12692,15565,317322170,2416164,968330,934802,
            ⟨2443037,348000000,169331,672127200,300223065,338441671,135800000,
                82987243841,2013039074,2950078020,388840871⟩,
            [(46064,4),(52706,5),(69478,9),(83565,15)]⟩,
         ⟨609302829,13267,15565,331682736,1570897,623485,621382,
            ⟨1588369,360000000,106571,719280000,306348162,344943049,140432000,
                132982149825,2140194103,3148245764,407275633⟩,
            [(47232,5),(53240,10),(66573,10),(83565,15)]⟩,
         ⟨623663395,13841,15565,346043302,1003134,393939,405380,
            ⟨1014291,372000000,65857,768031200,312535112,351506278,145064000,
                216529523938,2276788796,3361803841,426584379⟩,
            [(48744,11),(56897,11),(70665,15),(83565,16)]⟩,
         ⟨652384527,14416,15565,360403868,373787,145361,119755,
            ⟨377944,397000000,23288,874729950,285138436,361977975,154714000,
                629366908776,1731173093,3732934514,469801463⟩,
            [(47859,11),(50067,12),(51606,16),(53035,16),(54265,16),(55252,16),(55998,16),
                (56549,17),(57070,17),(57553,17),(57994,17),(58390,17),
                (58861,20),(59452,20),(60191,20),(61113,20),(62258,20),
                (63672,20),(65405,20),(67508,20),(70028,20),(72960,20),
                (75406,21),(79113,21),(83565,30)]⟩]⟩

private theorem riskStrip1_ok :
        stripTest (refined 125000000 427300000) lateBook 22000000 riskStrip1 = true := by
    decide +kernel

private def riskStrip2 : Strip :=
    ⟨286712500,11264,16272,
        ⟨263259527,25187500,511225000,505775000,505775000,⟨750000,127855,0,33183521,20231,30979⟩,
            [⟨12500000,16568324,8302500,false⟩,⟨15625000,17844043,8302500,false⟩,
                ⟨18750000,18145280,8302500,false⟩,
                ⟨21875000,18438851,8302500,false⟩,
                ⟨25000000,18724461,8302500,false⟩,
                ⟨28125000,19001815,8302500,false⟩,
                ⟨31250000,19270620,8302500,false⟩,
                ⟨34375000,19530581,8302500,false⟩,
                ⟨40625000,19781402,8302500,false⟩,
                ⟨68750000,20368856,5742500,true⟩,
                ⟨137500000,21003524,8302500,false⟩]⟩,
        537500000,
        [⟨557001562,11264,12250,269100000,6765972,2795453,2205566,
            ⟨6841225,317000000,520801,557713950,269842388,319684162,123834000,
                26431445197,1485629796,2445516938,344988191⟩,
            [(48334,0),(80250,2)]⟩,
         ⟨576503125,11264,13030,270289062,4037912,1645337,1367023,
            ⟨4082823,333000000,296548,615433950,278480684,329080434,130010000,
                47075580569,1619668903,2686446314,366966362⟩,
            [(42049,0),(44008,0),(47121,0),(54058,3),(79467,3),(81030,29)]⟩,
         ⟨596004687,11591,13810,289790625,2333240,935878,818611,
            ⟨2359191,349000000,163380,675995550,287255079,338612801,136186000,
                86260380934,1768206396,2955130810,390344697⟩,
            [(41840,1),(42443,1),(43049,4),(43901,4),(45111,4),(46858,4),(49444,4),
                (53432,4),(58016,9),(71130,9),(81810,14)]⟩,
         ⟨615506250,12371,14590,309292187,1261357,504008,453414,
            ⟨1275386,366000000,85331,743455800,293606967,345506197,142748000,
                169350902318,1884164671,3166025062,416818213⟩,
            [(44244,5),(46101,5),(47319,5),(48587,10),(50307,10),(52671,10),(55985,10),
                (60790,10),(64786,11),(74364,14),(82590,15)]⟩,
         ⟨635007812,13151,15370,328793750,682386,267505,253384,
            ⟨689975,382000000,43964,809878200,302614687,355271889,148924000,
                329045785726,2061763691,3490809987,443372461⟩,
            [(47147,10),(50247,11),(53513,15),(57923,15),(63817,15),(67146,16),(71914,16),
                (79494,19),(83370,30)]⟩,
         ⟨654509375,13931,16150,348295312,344513,134147,130784,
            ⟨348344,399000000,21426,883565550,309133265,362331976,155486000,
                687505897320,2200638526,3746172557,473442366⟩,
            [(50301,11),(55271,16),(59800,20),(64748,21),(70392,21),(74121,21),(74960,24),
                (76258,24),(79976,24),(84150,30)]⟩,
         ⟨674010937,14711,16272,367796875,174383,66408,68179,
            ⟨176322,415000000,10316,955848750,318374311,372330994,161662000,
                1416440633185,2413693187,4140120308,503603971⟩,
            [(55229,17),(63037,21),(69513,26),(74563,30),(80177,30),(84272,31)]⟩,
         ⟨693512500,15491,16272,387298437,82192,31005,32797,
            ⟨83106,432000000,4690,1035763200,325059580,379557772,168224000,
                3149650922816,2580571039,4450393981,537758829⟩,
            [(62272,22),(73160,31),(79332,35),(83266,38),(84272,39)]⟩]⟩

private theorem riskStrip2_ok :
        stripTest (refined 125000000 427300000) lateBook 22000000 riskStrip2 = true := by
    decide +kernel

private def riskStrip3 : Strip :=
    ⟨310165474,12146,17000,
        ⟨286712500,25187500,509175000,531725000,531725000,⟨725000,149365,0,32874624,21269,31835⟩,
            [⟨12500000,16568324,8302500,false⟩,⟨18750000,17962106,8302500,false⟩,
                ⟨21875000,18615421,8302500,false⟩,
                ⟨25000000,18930062,8302500,false⟩,
                ⟨28125000,19236264,8302500,false⟩,
                ⟨31250000,19533705,8302500,false⟩,
                ⟨34375000,19822066,8302500,false⟩,
                ⟨40625000,20164800,5742500,true⟩,
                ⟨65625000,20860231,5742500,true⟩,
                ⟨137500000,21932731,8302500,false⟩]⟩,
        577862500,
        [⟨587693935,12146,12540,291150000,2976761,1199368,1242534,
            ⟨3009869,342000000,212210,649150200,308752710,335028579,133484000,
                65951320871,2192279801,2851088061,379938800⟩,
            [(42927,45),(44841,45),(47802,45),(51845,46),(59860,46),(80540,48)]⟩,
         ⟨597525371,12146,12933,291150000,2177344,881152,915990,
            ⟨2201561,351000000,153468,683765550,310933305,337299910,136958000,
                93230079154,2240609568,2916586738,393369820⟩,
            [(43151,4),(45136,4),(47754,4),(49469,4),(50652,4),(51748,5),(53761,9),
                (57838,9),(67924,9),(80933,14)]⟩,
         ⟨607356807,12146,13326,291150000,1632228,654285,698351,
            ⟨1650382,359000000,112188,715289550,315763657,342330125,140046000,
                127780047560,2351495426,3067049907,405706579⟩,
            [(44216,4),(45858,4),(47145,5),(48182,5),(49641,9),(51789,9),(55033,9),
                (59032,9),(65052,10),(77953,13),(81326,24)]⟩,
         ⟨617188243,12146,13720,297191333,1213586,481635,527857,
            ⟨1227083,367000000,81327,747523950,320631241,347397571,143134000,
                176382407412,2468787939,3226476314,418430241⟩,
            [(45185,4),(47950,10),(51392,10),(55305,10),(57596,10),(59277,11),(61442,11),
                (64494,14),(70980,14),(81720,14)]⟩,
         ⟨627019679,12280,14113,307022769,894904,351470,395527,
            ⟨904857,375000000,58459,780468750,325536056,352502249,146222000,
                245206915549,2592896180,3395453726,431552938⟩,
            [(46567,10),(49678,11),(52463,11),(56254,14),(60788,14),(64684,15),(70570,15),
                (74143,15),(82113,19)]⟩,
         ⟨636851115,12674,14506,316854205,631761,248871,281230,
            ⟨638787,384000000,40792,818380800,327775033,354831960,149696000,
                358247076948,2651605319,3475486632,446808543⟩,
            [(48381,10),(52781,15),(57049,15),(61633,16),(66412,16),(68605,19),(72092,19),
                (78216,19),(82506,25)]⟩,
         ⟨646682551,13067,14899,326685641,458070,178433,207090,
            ⟨463164,392000000,28824,852835200,332733981,359990770,152784000,
                505610650369,2786411918,3659485659,460821233⟩,
            [(50119,11),(55954,16),(61274,20),(68345,20),(72304,20),(74066,21),(76387,21),
                (82899,24)]⟩,
         ⟨656513987,13460,15293,336517077,329365,126810,151157,
            ⟨333028,400000000,20193,888000000,337730160,365186812,155872000,
                718679073881,2929162387,3854660853,475273386⟩,
            [(52550,16),(60003,20),(65913,21),(72342,24),(74991,25),(78558,25),(83293,25)]⟩,
         ⟨666345422,13853,15686,346348513,226364,87333,104582,
            ⟨228881,409000000,13715,928409550,340010615,367557998,159346000,
                1076543158471,2996728092,3947154294,492074529⟩,
            [(55478,16),(63849,21),(71122,26),(77319,26),(80279,30),(83686,30)]⟩,
         ⟨676176858,14247,16079,356179948,160017,60974,75014,
            ⟨161796,417000000,9444,965083950,345060925,372808173,162434000,
                1553482412367,3151958978,4159923303,507506839⟩,
            [(58813,21),(68699,26),(77159,31),(82235,31),(84079,34)]⟩,
         ⟨686008294,14640,16472,366011384,107989,41209,50948,
            ⟨109190,426000000,6297,1007191800,347365955,375203937,165908000,
                2366891825867,3225456393,4260788671,525447451⟩,
            [(61953,21),(72847,31),(80360,35),(84472,35)]⟩,
         ⟨695839730,15033,16866,375842820,75042,28262,35915,
            ⟨75876,434000000,4262,1045375800,352470401,380508246,168996000,
                3467443672088,3394372514,4492895481,541926394⟩,
            [(65759,26),(77405,35),(84459,41),(84866,42)]⟩,
         ⟨705671166,15426,17000,385674256,49729,18745,23943,
            ⟨50282,443000000,2790,1089181950,354800007,382928586,172470000,
                5373498190458,3474376288,4602965489,561083753⟩,
            [(69596,31),(81747,39),(85000,42)]⟩,
         ⟨715502602,15820,17000,395505692,33966,12627,16569,
            ⟨34343,451000000,1855,1128875550,359958586,388287027,175558000,
                7991792907979,3658308080,4856340532,578680312⟩,
            [(73797,35),(85000,44)]⟩,
         ⟨735165474,16213,17000,405337128,14245,5297,5868,
            ⟨14403,469000000,759,1220783550,337237607,393184531,182506000,
                20035288196702,2914770183,5100100356,620316720⟩,
            [(77339,36),(85000,44)]⟩]⟩

private theorem riskStrip3_ok :
        stripTest (refined 125000000 427300000) lateBook 22000000 riskStrip3 = true := by
    decide +kernel

private def riskStrip4 : Strip :=
    ⟨321891961,13035,17000,
        ⟨310165474,25187500,509725000,557675000,557675000,⟨675000,215306,0,33034083,22307,32795⟩,
            [⟨15625000,16568324,8302500,false⟩,⟨21875000,18440046,8302500,false⟩,
                ⟨25000000,19135663,8302500,false⟩,
                ⟨28125000,19470712,8302500,false⟩,
                ⟨31250000,19796790,8302500,false⟩,
                ⟨34375000,20179598,5742500,true⟩,
                ⟨37500000,20584610,5742500,true⟩,
                ⟨43750000,20975481,5742500,true⟩,
                ⟨62500000,21712378,5742500,true⟩,
                ⟨134375000,22773391,5742500,true⟩,
                ⟨137500000,22861939,8302500,false⟩]⟩,
        623540474,
        [⟨631249941,13035,13344,313375000,767855,302509,354239,
            ⟨776395,379000000,49999,797207550,331890242,353146682,147766000,
                289886772584,2763000778,3417405807,438267821⟩,
            [(48783,69),(53466,72),(59630,72),(65631,72),(68309,72),(70461,73),(74727,73),
                (81344,74)]⟩,
         ⟨638959409,13035,13652,313375000,605254,235507,283275,
            ⟨611985,385000000,38476,822648750,336546636,357949367,150082000,
                373867855494,2894699388,3585538161,448536557⟩,
            [(49413,11),(54970,15),(58958,15),(62142,16),(64391,16),(66967,19),(70329,19),
                (74091,19),(76235,20),(81652,20)]⟩,
         ⟨642814143,13035,13806,317067448,517600,202943,260718,
            ⟨523356,389000000,32971,839831550,346762370,357539987,151626000,
                443958197144,3206046658,3570889689,455515702⟩,
            [(51595,15),(58640,16),(65742,20),(74079,20),(78592,20),(81806,25)]⟩,
         ⟨646668877,13035,13961,320922182,458094,178473,232389,
            ⟨463189,392000000,28831,852835200,349137926,359952115,152784000,
                505610650369,3283119926,3658071359,460821233⟩,
            [(52856,15),(60841,20),(68374,20),(73378,21),(78656,21),(81961,25)]⟩,
         ⟨654378345,13035,14269,324776916,357439,137466,170634,
            ⟨361414,398000000,21957,879142200,343190968,364800700,155100000,
                657757884827,3093566360,3839806241,471618401⟩,
            [(53415,15),(61019,20),(65888,21),(69014,21),(71813,24),(75013,24),(76804,24),
                (79301,25),(82269,29)]⟩,
         ⟨662087813,13299,14577,332486384,267601,103005,128478,
            ⟨270577,405000000,16273,910338750,345152053,366822497,157802000,
                898568020148,3154832604,3918229436,484535251⟩,
            [(55864,16),(64082,21),(70099,25),(74504,25),(76644,25),(77160,25),(77422,26),
                (77951,26),(79096,26),(82577,29)]⟩,
         ⟨669797281,13607,14886,340195852,199175,76720,96167,
            ⟨201390,412000000,11990,942079200,347118724,368849882,160504000,
                1234235349953,3217491914,3998477754,497805873⟩,
            [(58182,20),(67500,25),(72078,26),(76231,30),(80387,30),(82390,31),(82886,34)]⟩,
         ⟨677506749,13916,15194,347905320,153050,58151,74894,
            ⟨154752,418000000,8990,969718200,351880383,373757828,162820000,
                1627168891781,3374404071,4199616398,509469601⟩,
            [(61195,21),(70957,26),(75944,31),(78650,31),(80414,33),(82980,34),
                (83194,123)]⟩,
         ⟨685216217,14224,15503,355614788,112680,42826,55438,
            ⟨113933,425000000,6551,1002468750,353866104,375804262,165522000,
                2257701202410,3442080026,4286444182,523423133⟩,
            [(63768,21),(74285,31),(78926,34),(81602,35),(83288,35),(83503,123)]⟩,
         ⟨692925685,14532,15811,363324256,82476,31351,40793,
            ⟨83393,432000000,4746,1035763200,355857412,377856283,168224000,
                3149650922816,3511309438,4375311588,537758829⟩,
            [(66768,26),(77531,34),(81634,38),(83407,39),(83811,39)]⟩,
         ⟨700635153,14841,16119,371033724,62403,23381,31273,
            ⟨63097,438000000,3503,1064734200,360678433,382823591,170540000,
                4208059556700,3684737312,4598135141,550358667⟩,
            [(69582,26),(80934,39),(84119,41)]⟩,
         ⟨708344621,15149,16428,378743192,45181,16924,22764,
            ⟨45683,445000000,2510,1099038750,362688790,384894662,173242000,
                5930135890681,3759563301,4694358775,565432083⟩,
            [(72736,31),(84284,42),(84428,138)]⟩,
         ⟨716054089,15458,16736,386452660,32522,12177,16473,
            ⟨32883,452000000,1788,1133887200,364704735,386971319,175944000,
                8402519728905,3836123139,4792863771,580918335⟩,
            [(75724,35),(84736,42)]⟩,
         ⟨746891961,15766,17000,394162128,8591,3160,2941,
            ⟨8686,479000000,446,1273397550,311880259,398301871,186366000,
                33907462694743,2261927888,5367883073,644729073⟩,
            [(77074,35),(85000,44)]⟩]⟩

private theorem riskStrip4_ok :
        stripTest (refined 125000000 427300000) lateBook 22000000 riskStrip4 = true := by
    decide +kernel

private def riskStrip5 : Strip :=
    ⟨327755204,13482,17000,
        ⟨321891961,25187500,509475000,571900000,571900000,⟨675000,207393,0,32829958,22876,33254⟩,
            [⟨15625000,16568324,8302500,false⟩,⟨21875000,18513737,8302500,false⟩,
                ⟨25000000,19238464,8302500,false⟩,
                ⟨28125000,19587936,8302500,false⟩,
                ⟨31250000,19934165,5742500,true⟩,
                ⟨34375000,20371222,5742500,true⟩,
                ⟨40625000,20794515,5742500,true⟩,
                ⟨56250000,21597293,5742500,true⟩,
                ⟨137500000,22926671,5742500,true⟩]⟩,
        646441961,
        [⟨653086538,13482,13748,324550000,372674,143651,181155,
            ⟨376819,397000000,22988,874729950,345328171,363970748,154714000,
                629366908776,3160393728,3808069574,469801463⟩,
            [(55103,85),(63738,87),(69267,88),(73714,89),(79375,89),(81748,93)]⟩,
         ⟨656408827,13482,13881,325331334,329522,127040,171267,
            ⟨333187,400000000,20233,888000000,355493017,364887451,155872000,
                718679073881,3498537686,3843138757,475273386⟩,
            [(56772,53),(65676,54),(73616,57),(80679,57),(81881,60)]⟩,
         ⟨659731116,13482,14014,328653623,291053,112226,151642,
            ⟨294290,403000000,17789,901369950,356398987,365805306,157030000,
                821485599229,3530377400,3878575579,480809041⟩,
            [(57500,16),(66278,21),(73261,25),(76773,25),(78105,26),(81673,29),(82014,62)]⟩,
         ⟨666375693,13482,14280,331975912,226332,87287,111158,
            ⟨228849,409000000,13707,928409550,348906814,367644473,159346000,
                1076543158471,3275541003,3950569072,492074529⟩,
            [(58007,16),(66353,21),(71083,25),(72955,25),(74333,29),(75473,29),(76383,29),
                (77087,29),(77619,29),(78014,29),(78302,29),(78510,29),
                (78660,29),(78767,29),(78843,29),(79015,30),(79524,30),
                (81149,30),(82280,33)]⟩,
         ⟨669697982,13544,14413,338620489,199266,76852,104626,
            ⟨201482,412000000,12012,942079200,359123813,368565788,160504000,
                1234235349953,3627896622,3987134439,497805873⟩,
            [(60772,20),(70915,25),(77466,30),(80740,30),(82413,33)]⟩,
         ⟨673020271,13677,14546,341942778,181919,69175,96499,
            ⟨183942,414000000,10761,951247800,362867092,372357830,161276000,
                1352747390481,3766272657,4141231500,501663806⟩,
            [(61967,21),(72326,30),(78263,31),(81970,31),(82546,34)]⟩,
         ⟨679664848,13810,14811,345265067,140348,53361,70177,
            ⟨141908,420000000,8225,979020000,355306880,374213375,163592000,
                1785787739439,3492031670,4218791267,513417928⟩,
            [(62836,21),(72765,30),(76460,31),(78953,34),(81031,34),(82691,34),
                (82811,143)]⟩,
         ⟨682987137,14076,14944,351909644,123074,46789,65767,
            ⟨124442,423000000,7179,993055950,365616486,375142879,164750000,
                2054883444827,3871258962,4258187913,519397864⟩,
            [(65479,25),(76630,31),(81742,35),(82944,35)]⟩,
         ⟨686309426,14209,15077,355231933,107811,40981,57761,
            ⟨109010,426000000,6260,1007191800,366535257,376073535,165908000,
                2366891825867,3906990862,4298001973,525447451⟩,
            [(66857,25),(78308,34),(83077,38)]⟩,
         ⟨692954004,14342,15343,358554222,82463,31334,41658,
            ⟨83380,432000000,4744,1035763200,358936728,377938307,168224000,
                3149650922816,3621115716,4378901865,537758829⟩,
            [(67743,26),(78423,34),(81797,38),(82913,38),(83245,38),(83343,149)]⟩,
         ⟨699598582,14607,15609,365198800,62805,23853,31860,
            ⟨63503,438000000,3579,1064734200,360758571,379807691,170540000,
                4208059556700,3687691370,4461530271,550358667⟩,
            [(70242,26),(81186,38),(83609,39)]⟩,
         ⟨712887737,14873,16140,371843378,37434,13994,17043,
            ⟨37850,449000000,2063,1118885550,348538054,386483895,174786000,
                7231996423815,3263484362,4769559045,574230100⟩,
            [(72037,31),(81859,39),(83652,39),(83943,41),(84140,125)]⟩,
         ⟨726176893,15405,16672,385132533,21098,7872,9699,
            ⟨21332,461000000,1141,1179491550,352133248,390269255,179418000,
                13257655094662,3382947555,4953564692,601454078⟩,
            [(77327,35),(84672,42)]⟩,
         ⟨752755204,15936,17000,398421689,6641,2428,2475,
            ⟨6714,484000000,341,1300120800,325505544,400872947,188296000,
                44294815061472,2592105157,5507684932,657293198⟩,
            [(82113,42),(85000,44)]⟩]⟩

private theorem riskStrip5_ok :
        stripTest (refined 125000000 427300000) lateBook 22000000 riskStrip5 = true := by
    decide +kernel

private def riskStrip6 : Strip :=
    ⟨333618448,13706,17000,
        ⟨327755204,25187500,510200000,577775000,577775000,⟨650000,245370,0,33059556,23111,33518⟩,
            [⟨15625000,16568324,8302500,false⟩,⟨21875000,18550583,8302500,false⟩,
                ⟨25000000,19289864,8302500,false⟩,
                ⟨28125000,19646548,8302500,false⟩,
                ⟨31250000,20020722,5742500,true⟩,
                ⟨34375000,20467034,5742500,true⟩,
                ⟨37500000,20899467,5742500,true⟩,
                ⟨43750000,21317382,5742500,true⟩,
                ⟨56250000,22107093,5742500,true⟩,
                ⟨131250000,23484124,5742500,true⟩,
                ⟨137500000,23558844,8302500,false⟩]⟩,
        657905204,
        [⟨664199781,13706,13958,330150000,246198,94897,121564,
            ⟨248936,407000000,14948,919351950,349391489,367142087,158574000,
                983319809455,3291455267,3930771737,488290340⟩,
            [(58772,102),(68032,107),(73614,107),(76831,108),(79978,110),(81958,111)]⟩,
         ⟨667347070,13706,14084,330581333,217085,83867,114066,
            ⟨219499,410000000,13152,932955000,358627285,367562706,159732000,
                1126606062266,3609927746,3947340130,493977607⟩,
            [(60540,54),(70338,57),(74960,60),(79403,60),(82084,60)]⟩,
         ⟨668920714,13706,14147,333728622,207609,79732,112986,
            ⟨209918,411000000,12476,937511550,364711703,369203176,160118000,
                1179127936620,3836390449,4012629120,495888046⟩,
            [(61547,20),(71384,25),(76641,30),(79433,30),(80476,30),(81562,33),(82147,34)]⟩,
         ⟨670494359,13706,14210,335302266,198491,75778,108474,
            ⟨200698,412000000,11830,942079200,366345806,370847302,160504000,
                1234235349953,3899596036,4079147120,497805873⟩,
            [(62089,20),(71925,25),(77054,30),(79201,30),(80224,31),(81339,33),(82210,34)]⟩,
         ⟨673641648,13706,14336,336875911,174720,66852,92746,
            ⟨176663,415000000,10391,955848750,362289390,371270037,161662000,
                1416440633185,3744577552,4096427602,503603971⟩,
            [(62410,20),(71999,25),(76493,30),(78053,30),(78519,30),(78921,33),(79323,33),
                (79728,33),(80141,33),(80566,33),(81011,33),(81534,34),
                (82336,34)]⟩,
         ⟨676788937,13706,14462,340023200,153630,58913,81625,
            ⟨155338,418000000,9118,969718200,362707220,371693013,162820000,
                1627168891781,3760256252,4113791204,509469601⟩,
            [(63466,21),(73580,30),(77273,30),(78568,34),(79846,34),(81171,34),(82462,34)]⟩,
         ⟨679936226,13726,14588,343170489,140133,53094,75080,
            ⟨141691,420000000,8180,979020000,365970098,374995971,163592000,
                1785787739439,3884972430,4251936887,513417928⟩,
            [(64580,21),(75132,30),(79253,34),(81349,34),(82275,34),(82588,79)]⟩,
         ⟨681509870,13852,14651,346317778,128854,49222,70981,
            ⟨130287,422000000,7568,988366200,369247587,373766819,164364000,
                1960739363711,4014411564,4199994002,517396853⟩,
            [(65728,25),(76465,30),(80913,34),(82342,34),(82651,81)]⟩,
         ⟨683083515,13915,14714,347891422,123007,46705,68058,
            ⟨124375,423000000,7165,993055950,370891809,375421063,164750000,
                2054883444827,4080963030,4270050002,519397864⟩,
            [(66476,25),(77206,31),(81386,34),(82714,38)]⟩,
         ⟨686230803,13978,14840,349465067,107859,41041,57954,
            ⟨109058,426000000,6270,1007191800,366810232,375846394,165908000,
                2366891825867,3917748895,4288250527,525447451⟩,
            [(66967,25),(77588,34),(81110,34),(82481,38),(82840,64)]⟩,
         ⟨689378092,14104,14965,352612355,94473,36023,50805,
            ⟨95523,429000000,5480,1021427550,367230658,376271967,167066000,
                2728999691125,3934254803,4306539052,531567499⟩,
            [(68167,25),(79093,34),(82452,38),(82965,38)]⟩,
         ⟨695672670,14230,15217,355759644,75120,28353,38382,
            ⟨75955,434000000,4276,1045375800,361959733,380022854,168996000,
                3467443672088,3732253614,4471140168,541926394⟩,
            [(69078,26),(79434,34),(82189,38),(82887,38),(83217,81)]⟩,
         ⟨701967248,14482,15469,362054222,57249,21695,29326,
            ⟨57885,440000000,3245,1074480000,362795254,380878957,171312000,
                4638818167634,3763568014,4509582050,554623878⟩,
            [(71371,30),(82065,38),(83469,38)]⟩,
         ⟨708261826,14733,15721,368348800,45206,16952,23385,
            ⟨45708,445000000,2515,1099038750,366478525,384652680,173242000,
                5930135890681,3904774977,4683013005,565432083⟩,
            [(74097,31),(83721,39)]⟩,
         ⟨720850981,14985,16224,374643378,26807,9983,12463,
            ⟨27105,456000000,1457,1154044800,353179961,389310534,177488000,
                10279047792983,3418543275,4906300754,589957315⟩,
            [(75520,35),(84224,41)]⟩,
         ⟨733440137,15489,16728,387232533,15664,5790,7347,
            ⟨15838,467000000,831,1210393950,357643780,393996424,181734000,
                18058186517748,3574597946,5141676262,615546313⟩,
            [(80870,39),(84728,42)]⟩,
         ⟨758618448,15992,17000,399821689,5116,1860,1962,
            ⟨5172,489000000,259,1327121550,331617943,403452297,190226000,
                58025068268694,2755487388,5651595402,670102166⟩,
            [(85000,44)]⟩]⟩

private theorem riskStrip6_ok :
        stripTest (refined 125000000 427300000) lateBook 22000000 riskStrip6 = true := by
    decide +kernel

private def riskStrip7 : Strip :=
    ⟨336550069,13931,17000,
        ⟨333618448,25187500,508125000,583625000,583625000,⟨650000,240501,0,32822375,23345,33669⟩,
            [⟨15625000,16568324,8302500,false⟩,⟨21875000,18587428,8302500,false⟩,
                ⟨25000000,19341265,8302500,false⟩,
                ⟨28125000,19705160,8302500,false⟩,
                ⟨31250000,20107280,5742500,true⟩,
                ⟨34375000,20562846,5742500,true⟩,
                ⟨37500000,21004420,5742500,true⟩,
                ⟨43750000,21431349,5742500,true⟩,
                ⟨59375000,22238665,5742500,true⟩,
                ⟨134375000,23847197,5742500,true⟩,
                ⟨137500000,23791146,8302500,false⟩]⟩,
        669393448,
        [⟨675153236,13931,14162,335775000,167002,63568,84586,
            ⟨168859,416000000,9859,960460800,356355730,372740219,162048000,
                1483297468223,3528850595,4157097429,505551639⟩,
            [(63331,104),(73385,111),(78364,111),(81404,113),(82162,114)]⟩,
         ⟨678033130,13931,14277,338603167,147002,56271,78648,
            ⟨148636,419000000,8694,974363550,364160366,372394802,163206000,
                1704539742410,3815297210,4142762879,511439954⟩,
            [(64713,55),(75188,60),(78774,62),(81372,62),(82277,62)]⟩,
         ⟨679473077,13931,14335,341483061,140494,53549,77572,
            ⟨142056,420000000,8256,979020000,369525084,373660842,163592000,
                1785787739439,4025566906,4195545332,513417928⟩,
            [(65515,21),(76037,30),(79818,34),(81470,34),(82107,34),(82335,114)]⟩,
         ⟨680913025,13931,14392,342923008,134246,50947,74377,
            ⟨135739,421000000,7839,983687550,370786241,374929033,163978000,
                1871116157533,4076657112,4249091678,515403550⟩,
            [(65958,21),(76541,30),(80471,34),(81867,34),(82304,34),(82392,147)]⟩,
         ⟨682352972,13931,14450,344362956,123490,47333,68127,
            ⟨124863,423000000,7270,993055950,369181163,373315001,164750000,
                2054883444827,4011745917,4181060478,519397864⟩,
            [(66495,25),(76936,30),(80758,34),(81896,34),(82197,34),(82450,114)]⟩,
         ⟨683792919,13931,14507,345802903,117968,45021,65280,
            ⟨119280,424000000,6901,997756800,370441733,374582603,165136000,
                2153786871725,4062636866,4234397018,521406614⟩,
            [(67128,25),(77517,31),(81256,34),(82208,34),(82507,96)]⟩,
         ⟨686672814,13931,14623,347242850,107587,40704,58266,
            ⟨108783,426000000,6214,1007191800,368837400,377124254,165908000,
                2366891825867,3997978696,4343399981,525447451⟩,
            [(67569,25),(78022,34),(81304,34),(82031,34),(82178,34),(82244,38),(82623,64)]⟩,
         ⟨689552708,14004,14738,350122745,94382,35907,51078,
            ⟨95431,429000000,5461,1021427550,368493799,376776811,167066000,
                2728999691125,3984265174,4328335328,531567499⟩,
            [(68641,25),(79400,34),(82186,38),(82738,38)]⟩,
         ⟨692432603,14120,14853,353002639,85958,32417,46807,
            ⟨86914,431000000,4910,1030973550,371014741,379325883,167838000,
                3002349439125,4085982924,4440085963,535687081⟩,
            [(69788,26),(80581,34),(82853,38)]⟩,
         ⟨698192391,14235,15083,355882534,68469,25736,35487,
            ⟨69230,436000000,3868,1055032800,364955124,381533917,169768000,
                3818996258528,3845740404,4539214944,546126256⟩,
            [(70575,26),(80866,35),(83083,38)]⟩,
         ⟨703952180,14465,15314,361642322,54372,20367,28334,
            ⟨54976,441000000,3038,1079369550,367120990,383748362,171698000,
                4871272168494,3929942549,4640854586,556768863⟩,
            [(72779,30),(83314,38)]⟩,
         ⟨715471758,14696,15775,367402111,33974,12635,16068,
            ⟨34351,451000000,1857,1128875550,355115670,388196475,175558000,
                7991792907979,3485360936,4851945009,578680312⟩,
            [(74435,31),(83775,39)]⟩,
         ⟨738510913,15156,16696,378921689,12272,4559,4778,
            ⟨12408,472000000,651,1236451200,328995659,394205771,183664000,
                23433617311861,2684169844,5152451482,627541740⟩,
            [(77516,35),(84696,42)]⟩,
         ⟨761550069,16078,17000,401960844,4393,1604,1753,
            ⟨4441,492000000,223,1343455200,337260348,403247681,191384000,
                68320620295022,2915433107,5640043156,677907052⟩,
            [(85000,44)]⟩]⟩

private theorem riskStrip7_ok :
        stripTest (refined 125000000 427300000) lateBook 22000000 riskStrip7 = true := by
    decide +kernel

private def riskStrip8 : Strip :=
    ⟨339481691,14043,17000,
        ⟨336550069,25187500,511075000,589075000,589075000,⟨650000,238071,0,32989955,23563,33905⟩,
            [⟨15625000,16568324,8302500,false⟩,⟨21875000,18605851,8302500,false⟩,
                ⟨25000000,19366965,8302500,false⟩,
                ⟨28125000,19734466,8302500,false⟩,
                ⟨31250000,20150558,5742500,true⟩,
                ⟨34375000,20610752,5742500,true⟩,
                ⟨37500000,21056896,5742500,true⟩,
                ⟨43750000,21488332,5742500,true⟩,
                ⟨59375000,22304451,5742500,true⟩,
                ⟨137500000,23595142,5742500,true⟩]⟩,
        675125069,
        [⟨680709857,14043,14267,338575000,134398,51139,68597,
            ⟨135892,421000000,7871,983687550,358416507,374343115,163978000,
                1871116157533,3602326826,4224268278,515403550⟩,
            [(65328,105),(75930,111),(79985,114),(82267,114)]⟩,
         ⟨683502251,14043,14379,341228166,118147,45259,63529,
            ⟨119461,424000000,6940,997756800,365744727,373744872,165136000,
                2153786871725,3876226688,4199072331,521406614⟩,
            [(67149,75),(77613,78),(81581,79),(82379,79)]⟩,
         ⟨684898448,14043,14434,344020560,112876,43077,62598,
            ⟨114131,425000000,6593,1002468750,370869947,374886979,165522000,
                2257701202410,4080070947,4247305141,523423133⟩,
            [(68090,57),(78703,62),(82090,62),(82434,62)]⟩,
         ⟨686294646,14043,14490,345416757,107820,40992,59948,
            ⟨109019,426000000,6262,1007191800,372007656,376030831,165908000,
                2366891825867,4126755344,4296166946,525447451⟩,
            [(68296,25),(78667,34),(81651,34),(82267,34),(82490,114)]⟩,
         ⟨689087040,14043,14602,346812955,98320,37097,53538,
            ⟨99413,428000000,5645,1016671200,370274490,378323756,166680000,
                2602237439308,4055848069,4395812869,529519603⟩,
            [(68676,25),(79087,34),(81724,34),(82210,34),(82602,64)]⟩,
         ⟨691879435,14043,14714,349605349,86240,32758,46877,
            ⟨87199,431000000,4966,1030973550,369679508,377722342,167838000,
                3002349439125,4031788150,4369455174,535687081⟩,
            [(69591,25),(80201,34),(82714,38)]⟩,
         ⟨697464224,14095,14937,352397744,68774,26097,35578,
            ⟨69538,436000000,3927,1055032800,363382284,379417650,169768000,
                3818996258528,3785726261,4444162367,546126256⟩,
            [(70363,26),(80485,34),(82822,38),(82937,143)]⟩,
         ⟨708633802,14319,15384,357982533,45092,16827,21334,
            ⟨45593,445000000,2495,1099038750,353746924,385740438,173242000,
                5930135890681,3437980198,4734230912,565432083⟩,
            [(71802,30),(81324,38),(83056,38),(83384,81)]⟩,
         ⟨719803380,14766,15831,369152111,28109,10461,13420,
            ⟨28421,455000000,1529,1148988750,357032086,389170607,177102000,
                9772253832952,3552799084,4899440316,587684469⟩,
            [(76261,34),(83831,39)]⟩,
         ⟨764481691,15212,17000,380321689,3767,1381,1036,
            ⟨3808,495000000,191,1359888750,280477907,403043119,192542000,
                80523343898127,1652342499,5628517564,685802844⟩,
            [(77955,35),(85000,42)]⟩]⟩

private theorem riskStrip8_ok :
        stripTest (refined 125000000 427300000) lateBook 22000000 riskStrip8 = true := by
    decide +kernel

private def riskStrip9 : Strip :=
    ⟨345344935,14156,17000,
        ⟨339481691,25187500,510000000,592000000,592000000,⟨650000,235643,0,32868358,23680,33979⟩,
            [⟨15625000,16568324,8302500,false⟩,⟨21875000,18624274,8302500,false⟩,
                ⟨25000000,19392665,8302500,false⟩,
                ⟨28125000,19763772,8302500,false⟩,
                ⟨31250000,20193837,5742500,true⟩,
                ⟨34375000,20658659,5742500,true⟩,
                ⟨37500000,21109372,5742500,true⟩,
                ⟨43750000,21545315,5742500,true⟩,
                ⟨62500000,22370237,5742500,true⟩,
                ⟨137500000,23728836,5742500,true⟩]⟩,
        680881691,
        [⟨683677417,14156,14268,341400000,118041,45116,63561,
            ⟨119353,424000000,6916,997756800,366234528,374249603,165136000,
                2153786871725,3895259057,4220319927,521406614⟩,
            [(69027,139),(81510,141),(82268,141)]⟩,
         ⟨686473143,14156,14380,341400000,107712,40856,58374,
            ⟨108909,426000000,6239,1007191800,368506965,376546734,165908000,
                2366891825867,3984789777,4318388271,525447451⟩,
            [(68849,107),(79627,114),(82380,114)]⟩,
         ⟨689268869,14156,14492,341400000,94528,36095,51149,
            ⟨95579,429000000,5492,1021427550,367922928,375956358,167066000,
                2728999691125,3961584959,4292968653,531567499⟩,
            [(69270,75),(79587,79),(82167,79),(82492,79)]⟩,
         ⟨690666732,14156,14548,343923934,90250,34330,50291,
            ⟨91253,430000000,5213,1026195000,373072923,377106656,167452000,
                2862254578805,4170951292,4342635697,533623315⟩,
            [(70043,57),(80565,62),(82548,62)]⟩,
         ⟨692064596,14156,14604,345321797,86148,32644,48216,
            ⟨87106,431000000,4948,1030973550,374218805,378258715,167838000,
                3002349439125,4219020353,4392954718,535687081⟩,
            [(70233,25),(80524,34),(82604,38)]⟩,
         ⟨694860322,14156,14716,346719661,78450,29499,42958,
            ⟨79322,433000000,4454,1040563950,372485281,380568097,168610000,
                3304546106739,4146512905,4495585329,539838590⟩,
            [(70607,26),(80812,34),(82716,38)]⟩,
         ⟨697656049,14156,14827,349515387,68696,26002,37593,
            ⟨69460,436000000,3912,1055032800,371898098,379974579,169768000,
                3818996258528,4122236629,4468982246,546126256⟩,
            [(71627,26),(81740,38),(82827,38)]⟩,
         ⟨703247502,14156,15051,352311114,54616,20648,28418,
            ⟨55223,441000000,3083,1079369550,365591418,381694326,171698000,
                4871272168494,3870288636,4546502096,556768863⟩,
            [(72433,30),(82444,38),(83051,38)]⟩,
         ⟨714430407,14316,15498,357902567,35601,13231,16936,
            ⟨35996,450000000,1947,1123875000,355945350,388075093,175172000,
                7601986757543,3514398572,4846059194,576450912⟩,
            [(73962,31),(83361,38),(83498,143)]⟩,
         ⟨725613313,14763,15946,369085472,22056,8172,10569,
            ⟨22301,460000000,1185,1174380000,359278318,391554898,179032000,
                12597011818829,3633506236,5017660992,599136940⟩,
            [(78602,35),(83946,41)]⟩,
         ⟨770344935,15210,17000,380268378,2883,1051,793,
            ⟨2915,500000000,144,1387500000,282502587,405629431,194472000,
                106129455652847,1686138119,5775987384,699167392⟩,
            [(80560,39),(85000,42)]⟩]⟩

private theorem riskStrip9_ok :
        stripTest (refined 125000000 427300000) lateBook 22000000 riskStrip9 = true := by
    decide +kernel

private def riskStrip10 : Strip :=
    ⟨357071422,14381,17000,
        ⟨345344935,25187500,510400000,597850000,597850000,⟨625000,292704,0,33066172,23914,34229⟩,
            [⟨15625000,16568324,8302500,false⟩,⟨25000000,18661120,8302500,false⟩,
                ⟨28125000,19822384,8302500,false⟩,
                ⟨31250000,20280394,5742500,true⟩,
                ⟨34375000,20754471,5742500,true⟩,
                ⟨40625000,21214325,5742500,true⟩,
                ⟨50000000,22088668,5742500,true⟩,
                ⟨78125000,23276654,5742500,true⟩,
                ⟨137500000,24255750,8302500,false⟩]⟩,
        692369935,
        [⟨697976277,14381,14606,347025000,68563,25844,35584,
            ⟨69325,436000000,3886,1055032800,364776767,380905212,169768000,
                3818996258528,3838887370,4510766196,546126256⟩,
            [(71476,107),(81265,114),(82606,114)]⟩,
         ⟨703582620,14381,14830,347025000,54502,20515,28432,
            ⟨55108,441000000,3062,1079369550,366504279,382670460,171698000,
                4871272168494,3905780742,4591099360,556768863⟩,
            [(72583,30),(81604,34),(82830,38)]⟩,
         ⟨714795306,14381,15279,347025000,34134,12809,16151,
            ⟨34513,451000000,1884,1128875550,354078789,386213198,175558000,
                7991792907979,3449408604,4756665451,578680312⟩,
            [(74052,30),(82776,38),(83279,38)]⟩,
         ⟨737220678,14381,16176,357723884,13456,4940,5319,
            ⟨13605,470000000,706,1225995000,332582318,396308244,182892000,
                21107103205645,2782189165,5261927199,622715770⟩,
            [(77021,34),(84176,41)]⟩,
         ⟨782071422,15205,17000,380149256,1674,602,474,
            ⟨1692,510000000,82,1443555000,286542263,410826866,198332000,
                185900136454933,1755647154,6084128939,726682886⟩,
            [(85000,42)]⟩]⟩

private theorem riskStrip10_ok :
        stripTest (refined 125000000 427300000) lateBook 22000000 riskStrip10 = true := by
    decide +kernel

private theorem riskBand0 (s : State q (refined 125000000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 22000000 25187500 :=
    band_ok s
        (joinZ
            (joinZ
                (joinZ
                    (strip_ok (t := riskStrip0) v s riskStrip0_ok)
                    (strip_ok (t := riskStrip1) v s riskStrip1_ok))
                (joinZ
                    (strip_ok (t := riskStrip2) v s riskStrip2_ok)
                    (joinZ
                        (strip_ok (t := riskStrip3) v s riskStrip3_ok)
                        (strip_ok (t := riskStrip4) v s riskStrip4_ok))))
            (joinZ
                (joinZ
                    (strip_ok (t := riskStrip5) v s riskStrip5_ok)
                    (joinZ
                        (strip_ok (t := riskStrip6) v s riskStrip6_ok)
                        (strip_ok (t := riskStrip7) v s riskStrip7_ok)))
                (joinZ
                    (strip_ok (t := riskStrip8) v s riskStrip8_ok)
                    (joinZ
                        (strip_ok (t := riskStrip9) v s riskStrip9_ok)
                        (strip_ok (t := riskStrip10) v s riskStrip10_ok)))))
        (by decide +kernel)

private def riskStrip11 : Strip :=
    ⟨244879912,12204,15487,
        ⟨144026907,28375000,499875000,361550000,361550000,⟨1150000,105917,0,31568434,14462,25756⟩,
            [⟨15625000,11743086,5115000,false⟩,⟨25000000,12600484,5115000,false⟩,
                ⟨40625000,13060755,5115000,false⟩,
                ⟨137500000,13723628,5115000,false⟩]⟩,
        537500000,
        [⟨561138728,12204,15487,292620088,4679445,2152798,1593110,
            ⟨4731491,324000000,398421,582616800,252981488,312103009,126536000,
                33905692047,1255118245,2266971948,354436848⟩,
            [(43070,1),(46738,4),(61352,3),(83487,10)]⟩,
         ⟨572958092,12650,15487,316258816,3374689,1546290,1472041,
            ⟨3412223,334000000,280506,619135800,286335610,316910383,130396000,
                48850905142,1752022802,2378615837,368385590⟩,
            [(43640,1),(47627,4),(61243,4),(83487,10)]⟩,
         ⟨584777456,13123,15487,328078180,2403921,1096358,1067663,
            ⟨2430658,344000000,195034,656764800,290941034,321754498,134256000,
                71169396909,1834597749,2496675102,382883279⟩,
            [(43151,5),(44333,5),(47108,5),(54456,5),(83487,9)]⟩,
         ⟨596596820,13595,15487,339897544,1691442,767358,764516,
            ⟨1710254,354000000,133921,695503800,295583200,326635355,138116000,
                104841837743,1921770521,2621557108,397951519⟩,
            [(44208,5),(46574,5),(50512,5),(61201,10),(83487,11)]⟩,
         ⟨608416184,14068,15487,351716908,1215981,541101,564235,
            ⟨1229505,363000000,92669,731317950,302849483,334271524,141590000,
                149993867117,2066610318,2829585253,412019298⟩,
            [(45368,6),(48653,6),(55396,11),(72954,11),(83487,20)]⟩,
         ⟨632054912,14541,15487,363536272,566830,248807,218146,
            ⟨573134,383000000,41094,814123950,282009131,344257339,149310000,
                343317064824,1677838264,3126731774,445087186⟩,
            [(45320,6),(46438,6),(47733,11),(49135,12),(51013,12),(53962,15),(60077,15),
                (71281,16),(83487,20)]⟩]⟩

private theorem riskStrip11_ok :
        stripTest (refined 125000000 427300000) lateBook 25187500 riskStrip11 = true := by
    decide +kernel

private def riskStrip12 : Strip :=
    ⟨295306415,11166,16953,
        ⟨244879912,28375000,501800000,477400000,477400000,⟨850000,340807,0,31687394,19096,29867⟩,
            [⟨18750000,11743086,5115000,false⟩,⟨25000000,13518038,5115000,false⟩,
                ⟨31250000,14068934,5115000,false⟩,
                ⟨34375000,14595799,5115000,false⟩,
                ⟨37500000,14849536,5115000,false⟩,
                ⟨40625000,15096442,5115000,false⟩,
                ⟨43750000,15336245,5115000,false⟩,
                ⟨46875000,15568671,5115000,false⟩,
                ⟨50000000,15793445,5115000,false⟩,
                ⟨53125000,16010293,5115000,false⟩,
                ⟨56250000,16218941,5115000,false⟩,
                ⟨62500000,16419115,5115000,false⟩,
                ⟨75000000,16792948,5115000,false⟩,
                ⟨112500000,17426871,5115000,false⟩,
                ⟨137500000,17751746,5115000,false⟩]⟩,
        537500000,
        [⟨560203926,11166,13113,266650000,4682986,2177315,1606175,
            ⟨4735071,324000000,403648,582616800,252981488,309647236,126536000,
                33905692047,1255118245,2211978287,354436848⟩,
            [(41962,0),(44427,0),(49636,0),(67951,2),(81113,9)]⟩,
         ⟨571555889,11166,13568,266650000,3489702,1603720,1529902,
            ⟨3528515,333000000,291616,615433950,286500014,315844463,130010000,
                47075580569,1754905567,2353396344,366966362⟩,
            [(45381,0),(54592,2),(81568,2)]⟩,
         ⟨582907853,11166,14022,276249474,2573051,1167935,1154601,
            ⟨2601669,342000000,208392,649150200,292462280,322103095,133484000,
                65951320871,1862719855,2505393624,379938800⟩,
            [(44811,2),(51622,4),(65853,4),(82022,9)]⟩,
         ⟨605611780,11504,14930,287601438,1310458,586933,491650,
            ⟨1325033,361000000,100968,723281550,273299179,332083823,140818000,
                138411399673,1537882849,2768354602,408850755⟩,
            [(42935,4),(44597,4),(45813,4),(46912,5),(47990,5),(49087,9),(50783,9),
                (53454,9),(57792,9),(62912,10),(69600,13),(82930,13)]⟩,
         ⟨628315707,12412,15838,310305365,638054,281346,248089,
            ⟨645150,380000000,46732,801420000,282498748,342216832,148152000,
                302358955953,1686073390,3063577122,439962804⟩,
            [(46454,5),(49653,11),(52400,14),(55959,15),(61212,15),(67759,15),(72662,16),
                (82564,19),(83838,34)]⟩,
         ⟨651019634,13320,16746,333009292,296927,128622,119402,
            ⟨300229,399000000,20657,883565550,291850599,352502123,155486000,
                687505897320,1851360728,3395449447,473442366⟩,
            [(50481,11),(56320,20),(63436,21),(73145,21),(79545,24),(84746,30)]⟩,
         ⟨673723561,14228,16953,355713219,127233,54793,52369,
            ⟨128648,419000000,8521,974363550,298773764,360106714,163206000,
                1704539742410,1984074478,3663731074,511439954⟩,
            [(56145,21),(66111,26),(74574,31),(84801,31),(84953,43)]⟩,
         ⟨696427488,15136,16953,378417146,51953,22206,21868,
            ⟨52530,439000000,3348,1069601550,305778083,367792460,170926000,
                4417947088344,2128028017,3956419728,552487156⟩,
            [(64758,26),(77871,35),(84953,41)]⟩,
         ⟨719131415,16044,16953,401121073,21041,8785,9130,
            ⟨21275,458000000,1286,1164190200,315504553,378452369,178260000,
                11376634292641,2345410494,4401470093,594529411⟩,
            [(74205,35),(84953,44)]⟩]⟩

private theorem riskStrip12_ok :
        stripTest (refined 125000000 427300000) lateBook 25187500 riskStrip12 = true := by
    decide +kernel

private def riskStrip13 : Strip :=
    ⟨345732918,12972,17000,
        ⟨295306415,28375000,502075000,535325000,535325000,⟨750000,459254,0,31676872,21413,31895⟩,
            [⟨21875000,11743086,5115000,false⟩,⟨31250000,14238418,5115000,false⟩,
                ⟨34375000,15222526,5115000,false⟩,
                ⟨37500000,15536762,5115000,false⟩,
                ⟨40625000,15843549,5115000,false⟩,
                ⟨43750000,16142554,5115000,false⟩,
                ⟨46875000,16433449,5115000,false⟩,
                ⟨50000000,16715901,5115000,false⟩,
                ⟨53125000,16989582,5115000,false⟩,
                ⟨56250000,17254160,5115000,false⟩,
                ⟨59375000,17509306,5115000,false⟩,
                ⟨62500000,17754688,5115000,false⟩,
                ⟨68750000,17989976,5115000,false⟩,
                ⟨81250000,18428949,5115000,false⟩,
                ⟨109375000,19171232,5115000,false⟩,
                ⟨137500000,19749646,5115000,false⟩]⟩,
        607106415,
        [⟨617333071,12972,13382,311800000,902945,402315,435479,
            ⟨912987,371000000,67957,763907550,309391628,336773900,144678000,
                207782198268,2206331513,2901285479,424940937⟩,
            [(46465,4),(48676,9),(50045,10),(51115,10),(51901,10),(52452,10),(52954,13),
                (53590,13),(54393,13),(55402,13),(56663,13),(58223,13),
                (60126,13),(61345,13),(62319,14),(63703,14),(65727,14),
                (68832,14),(72046,14),(76270,15),(81382,19)]⟩,
         ⟨622446399,12972,13586,311800000,774204,342423,415932,
            ⟨782814,375000000,57386,780468750,325925512,339824949,146222000,
                245206915549,2603014060,2991169348,431552938⟩,
            [(48663,10),(53559,14),(58780,14),(64682,15),(69583,15),(75592,18),(81586,19)]⟩,
         ⟨627559727,12972,13791,311800000,639700,284668,343983,
            ⟨646814,380000000,47342,801420000,326230423,340136293,148152000,
                302358955953,2610963048,3000496687,439962804⟩,
            [(49420,10),(54978,14),(60051,15),(63818,15),(69256,18),(76683,18),(81791,19)]⟩,
         ⟨632673055,12972,13995,311800000,546061,241163,296460,
            ⟨552134,384000000,39798,818380800,329233441,343202500,149696000,
                358247076948,2690559911,3093923131,446808543⟩,
            [(50193,10),(56647,15),(61608,18),(68703,19),(75556,19),(81995,20)]⟩,
         ⟨637786383,12972,14200,311800000,465093,203825,254863,
            ⟨470265,388000000,33379,835519200,332250217,346282467,151240000,
                425220095833,2772964813,3190697603,453760800⟩,
            [(51441,14),(58412,15),(65307,19),(72919,20),(77257,20),(82200,23)]⟩,
         ⟨642899711,12972,14404,311800000,381402,168135,209178,
            ⟨385644,393000000,27329,857191950,332558072,346596754,153170000,
                528125744293,2781514677,3200741326,462603441⟩,
            [(52953,15),(60861,19),(67369,20),(72779,23),(79109,23),(82404,29)]⟩,
         ⟨648013040,12972,14609,311800000,323405,141441,179041,
            ⟨327002,397000000,22818,874729950,335590007,349691882,154714000,
                629366908776,2867139886,3301357433,469801463⟩,
            [(54611,15),(63420,20),(72733,24),(78494,24),(82609,25)]⟩,
         ⟨658239696,12972,15018,311800000,222697,97163,112979,
            ⟨225173,406000000,15445,914839800,325065229,353117997,158188000,
                939937052385,2580716819,3416425665,486409172⟩,
            [(55283,15),(63354,20),(67735,24),(70777,25),(72770,25),(73929,25),(74554,25),
                (74877,25),(75041,25),(75212,28),(75413,28),(75649,28),
                (75927,28),(76257,28),(76649,28),(77120,28),(77690,28),
                (78390,28),(79117,29),(81728,29),(83018,33)]⟩,
         ⟨668466353,12972,15427,312506778,157614,67630,81434,
            ⟨159367,414000000,10595,951247800,331074312,359379843,161276000,
                1352747390481,2740548348,3637197026,501663806⟩,
            [(58375,20),(68044,25),(72787,30),(76194,30),(78214,30),(79268,30),(79779,30),
                (80018,30),(80187,33),(80804,33),(83282,33),(83427,135)]⟩,
         ⟨678693009,12972,15836,322733435,106518,45561,55570,
            ⟨107702,423000000,7037,993055950,334408205,362852978,164750000,
                2054883444827,2833455403,3765741123,519397864⟩,
            [(61923,20),(72733,30),(77399,34),(80120,34),(81446,34),(82308,37),(83836,37)]⟩,
         ⟨688919666,13318,16245,332960091,71285,30384,37548,
            ⟨72077,432000000,4628,1035763200,337758796,366342818,168224000,
                3149650922816,2930001302,3899479518,537758829⟩,
            [(65842,25),(77409,34),(81767,38),(83388,38),(83909,38),(84245,83)]⟩,
         ⟨699146322,13727,16654,343186748,47242,20059,25130,
            ⟨47767,441000000,3014,1079369550,341126093,369849356,171698000,
                4871272168494,3030343069,4038641881,556768863⟩,
            [(69700,30),(81796,38),(84654,41)]⟩,
         ⟨709372979,14136,17000,353413404,31004,13110,16633,
            ⟨31348,450000000,1943,1123875000,344510089,373372600,175172000,
                7601986757543,3134644584,4183469421,576450912⟩,
            [(73736,34),(85000,43)]⟩,
         ⟨729826292,14545,17000,363640061,12966,5432,5876,
            ⟨13110,468000000,784,1215583200,323348079,380469190,182120000,
                19020010870493,2536780348,4491141079,617926913⟩,
            [(77720,35),(85000,43)]⟩,
         ⟨770732918,15363,17000,384093374,2016,826,662,
            ⟨2038,504000000,113,1409788800,283036204,394862795,196016000,
                132627922001814,1695159688,5186415779,710046305⟩,
            [(85000,42)]⟩]⟩

private theorem riskStrip13_ok :
        stripTest (refined 125000000 427300000) lateBook 25187500 riskStrip13 = true := by
    decide +kernel

private theorem riskBand1 (s : State q (refined 125000000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 25187500 28375000 :=
    band_ok s
        (joinZ
            (strip_ok (t := riskStrip11) v s riskStrip11_ok)
            (joinZ
                (strip_ok (t := riskStrip12) v s riskStrip12_ok)
                (strip_ok (t := riskStrip13) v s riskStrip13_ok)))
        (by decide +kernel)

private def riskStrip14 : Strip :=
    ⟨177252432,14909,14757,
        ⟨125000000,34750000,458675000,327500000,327500000,⟨1025000,4246948,0,25733303,13100,23347⟩,
            [⟨81250000,2092611,0,false⟩,⟨134375000,5782768,0,false⟩,
                ⟨137500000,7019765,0,false⟩]⟩,
        537500000,
        []⟩

private theorem riskStrip14_ok :
        stripTest (refined 125000000 427300000) lateBook 28375000 riskStrip14 = true := by
    decide +kernel

private def riskStrip15 : Strip :=
    ⟨229504865,12819,15968,
        ⟨177252432,34750000,453700000,374775000,374775000,⟨1200000,1934850,0,25366551,14991,25238⟩,
            [⟨37500000,2092611,0,false⟩,⟨59375000,4718738,0,false⟩,
                ⟨71875000,6114356,0,false⟩,⟨84375000,6833312,0,false⟩,
                ⟨93750000,7479280,0,false⟩,⟨103125000,7908222,0,false⟩,
                ⟨112500000,8283614,0,false⟩,⟨121875000,8600101,0,false⟩,
                ⟨128125000,8852327,0,false⟩,⟨134375000,8982133,0,false⟩,
                ⟨137500000,9079411,0,false⟩]⟩,
        537500000,
        [⟨560301216,12819,15822,307995135,3269322,1761235,1305570,
            ⟨3305684,329000000,326682,600737550,241270988,296926402,128466000,
                40641528258,1116417377,1947757922,361343918⟩,
            [(49352,4),(81326,4),(83822,33)]⟩,
         ⟨583102432,13231,15968,330796351,1719585,916294,716194,
            ⟨1738710,348000000,163578,672127200,250148526,306766003,135800000,
                82987243841,1220060158,2149155421,388840871⟩,
            [(45637,5),(52176,5),(71182,9),(83968,16)]⟩,
         ⟨605903648,14143,15968,353597567,864647,454627,374611,
            ⟨874263,367000000,78239,747523950,259186450,316765990,143134000,
                176382407412,1335464815,2375183761,418430241⟩,
            [(47416,6),(54719,10),(70694,11),(83968,16)]⟩,
         ⟨628704865,15055,15968,376398783,415572,215114,186854,
            ⟨420194,386000000,35741,826927800,268384760,326926366,150468000,
                390213063816,1464131901,2629197239,450271254⟩,
            [(50167,12),(62286,16),(83968,20)]⟩]⟩

private theorem riskStrip15_ok :
        stripTest (refined 125000000 427300000) lateBook 28375000 riskStrip15 = true := by
    decide +kernel

private def riskStrip16 : Strip :=
    ⟨281757298,11214,17000,
        ⟨229504865,34750000,476950000,452025000,452025000,⟨1025000,1707800,0,27181689,18081,28258⟩,
            [⟨31250000,2092611,0,false⟩,⟨46875000,4945015,0,false⟩,
                ⟨56250000,6290966,0,false⟩,⟨62500000,7054367,0,false⟩,
                ⟨68750000,7540616,0,false⟩,⟨75000000,8006321,0,false⟩,
                ⟨78125000,8449428,0,false⟩,⟨81250000,8661865,0,false⟩,
                ⟨84375000,8867882,0,false⟩,⟨87500000,9067222,0,false⟩,
                ⟨90625000,9259628,0,false⟩,⟨93750000,9444844,0,false⟩,
                ⟨96875000,9622613,0,false⟩,⟨100000000,9792677,0,false⟩,
                ⟨103125000,9954781,0,false⟩,⟨106250000,10108667,0,false⟩,
                ⟨112500000,10254078,0,false⟩,⟨118750000,10518450,0,false⟩,
                ⟨125000000,10745843,0,false⟩,⟨128125000,10934202,0,false⟩,
                ⟨131250000,11013102,0,false⟩,⟨134375000,11081473,0,false⟩,
                ⟨137500000,11139058,0,false⟩]⟩,
        537500000,
        [⟨548078581,11214,13243,267850000,4503569,2443565,2221630,
            ⟨4553659,319000000,462973,564773550,264969488,291247330,124606000,
                28364841625,1414972063,1840225664,347661807⟩,
            [(45425,0),(59293,2),(81243,8)]⟩,
         ⟨558657162,11214,13667,267850000,3379279,1830291,1695199,
            ⟨3416864,328000000,340468,597091200,268811930,295275132,128080000,
                39186288690,1470399610,1915859271,359951819⟩,
            [(43188,0),(48269,0),(63418,2),(81667,9)]⟩,
         ⟨569235743,11214,14090,276899864,2591454,1382606,1334952,
            ⟨2620277,336000000,252569,626572800,275147976,301913961,131168000,
                52622453818,1566579637,2047366877,371240532⟩,
            [(42627,0),(45410,3),(51786,3),(69077,4),(82090,13)]⟩,
         ⟨579814324,11499,14513,287478445,1907726,1014899,998347,
            ⟨1928944,345000000,182158,660588750,279063260,306014606,134642000,
                73943582762,1629132244,2133067250,384364064⟩,
            [(43043,3),(46677,4),(54263,4),(71723,8),(82513,14)]⟩,
         ⟨600971486,11922,15359,298057026,1037444,540831,463644,
            ⟨1048982,362000000,93791,727294200,263309093,316945910,141204000,
                144078300803,1391671910,2379461038,410431969⟩,
            [(42598,4),(43725,4),(44697,4),(45544,5),(46442,5),(47336,5),(48515,9),
                (50576,9),(54291,9),(59739,10),(68314,10),(83359,14)]⟩,
         ⟨622128649,12768,16205,319214188,525106,271226,241965,
            ⟨530946,380000000,45513,801420000,270997607,325375869,148152000,
                302358955953,1502891588,2588746023,439962804⟩,
            [(46019,5),(49020,11),(51603,15),(56082,15),(64232,15),(73684,16),(84205,20)]⟩,
         ⟨643285811,13614,17000,340371351,255370,130456,121155,
            ⟨258210,398000000,21209,879142200,278796765,333916467,155100000,
                657757884827,1624796468,2819556427,471618401⟩,
            [(49796,11),(55119,16),(62712,21),(74173,21),(85000,25)]⟩,
         ⟨664442973,14461,17000,361528513,119314,60179,58207,
            ⟨120641,416000000,9490,960460800,286706562,342567706,162048000,
                1483297468223,1758534035,3074345298,505551639⟩,
            [(54133,17),(64457,26),(80415,30),(85000,31)]⟩,
         ⟨685600135,15307,17000,382685675,53548,26621,26818,
            ⟨54143,434000000,4076,1045375800,294727000,351329586,168996000,
                3467443672088,1905386561,3355869047,541926394⟩,
            [(61765,22),(77479,35),(85000,39)]⟩,
         ⟨706757298,16153,17000,403842837,22197,11012,11305,
            ⟨22443,453000000,1639,1138909950,300270667,357379853,176330000,
                8835335938030,2013997549,3565176056,583165013⟩,
            [(70284,31),(85000,44)]⟩]⟩

private theorem riskStrip16_ok :
        stripTest (refined 125000000 427300000) lateBook 28375000 riskStrip16 = true := by
    decide +kernel

private def riskStrip17 : Strip :=
    ⟨334009731,12981,17000,
        ⟨281757298,34750000,486575000,519275000,519275000,⟨900000,1586777,0,27992274,20771,30733⟩,
            [⟨28125000,2092611,0,false⟩,⟨40625000,5253238,0,false⟩,
                ⟨50000000,6597849,0,false⟩,⟨56250000,7564377,0,false⟩,
                ⟨59375000,8184032,0,false⟩,⟨62500000,8485505,0,false⟩,
                ⟨65625000,8780988,0,false⟩,⟨68750000,9070166,0,false⟩,
                ⟨71875000,9352723,0,false⟩,⟨75000000,9628344,0,false⟩,
                ⟨78125000,9896714,0,false⟩,⟨81250000,10157517,0,false⟩,
                ⟨84375000,10410439,0,false⟩,⟨87500000,10655164,0,false⟩,
                ⟨90625000,10891376,0,false⟩,⟨93750000,11118761,0,false⟩,
                ⟨96875000,11337003,0,false⟩,⟨100000000,11545787,0,false⟩,
                ⟨103125000,11744797,0,false⟩,⟨109375000,11933719,0,false⟩,
                ⟨115625000,12280036,0,false⟩,⟨121875000,12582215,0,false⟩,
                ⟨131250000,12837734,0,false⟩,⟨137500000,13128008,0,false⟩]⟩,
        593782298,
        [⟨604109012,12981,13395,312025000,929872,486252,509426,
            ⟨940214,365000000,83912,739398750,290494437,317310814,142362000,
                162617758558,1826422759,2388159648,415212396⟩,
            [(45080,4),(46376,4),(47415,9),(48289,9),(48966,9),(49620,10),(50489,10),
                (51647,10),(53192,10),(55257,10),(58020,10),(60186,10),
                (62836,13),(68389,13),(81395,14)]⟩,
         ⟨614435727,12981,13808,312025000,663302,346315,367842,
            ⟨670679,374000000,58809,776311800,293873374,320841831,145836000,
                235222742905,1889190910,2473992438,429890355⟩,
            [(46304,4),(48555,10),(49970,10),(51110,10),(51968,10),(53188,14),(54998,14),
                (57719,14),(61885,14),(66295,14),(70397,15),(78176,15),
                (81808,24)]⟩,
         ⟨624762441,12981,14221,312025000,485085,249434,274666,
            ⟨490480,382000000,41687,809878200,299846338,327081496,148924000,
                329045785726,2005469679,2633279078,443372461⟩,
            [(48069,10),(51253,14),(54387,14),(57686,15),(60773,15),(63244,15),(67344,18),
                (72509,18),(81350,19),(82221,33)]⟩,
         ⟨635089156,12981,14634,312025000,339569,174186,194505,
            ⟨343345,391000000,28663,848489550,303279078,330666315,152398000,
                484109154649,2075507470,2729389772,459045892⟩,
            [(49681,10),(55163,15),(59635,19),(64323,19),(71073,20),(75617,20),(82634,23)]⟩,
         ⟨645415870,12981,15047,312025000,235378,120402,136374,
            ⟨237995,400000000,19514,888000000,306731358,334270669,155872000,
                718679073881,2148410975,2829561061,475273386⟩,
            [(51707,15),(58881,19),(64599,20),(72962,24),(78306,24),(83047,25)]⟩,
         ⟨655742585,12981,15460,312025000,161560,82379,94647,
            ⟨163356,409000000,13153,928409550,310203173,337894564,159346000,
                1076543158471,2224309738,2933982008,492074529⟩,
            [(54676,15),(63732,20),(70841,25),(80961,29),(83460,30)]⟩,
         ⟨666069299,12981,15873,321732854,109807,55792,65054,
            ⟨111028,418000000,8779,969718200,313694529,341537993,162820000,
                1627168891781,2303339894,3042850794,509469601⟩,
            [(57900,20),(68993,25),(77778,33),(83873,33)]⟩,
         ⟨676396014,13282,16286,332059568,76737,38309,46307,
            ⟨77590,426000000,5940,1007191800,319864640,347974810,165908000,
                2366891825867,2449934544,3245154651,525447451⟩,
            [(61628,21),(74248,30),(83925,37),(84286,64)]⟩,
         ⟨686722728,13695,16699,342386283,51174,25437,31210,
            ⟨51743,435000000,3889,1050198750,323409798,351672042,169382000,
                3638775152823,2538346507,3367381123,544022272⟩,
            [(65586,25),(79720,38),(84699,41)]⟩,
         ⟨697049443,14108,17000,352712997,33793,16718,20829,
            ⟨34168,444000000,2521,1094104800,326974491,355388815,172856000,
                5644646808728,2630462845,3494894039,563253722⟩,
            [(69626,30),(84918,43),(85000,126)]⟩,
         ⟨717702872,14521,17000,363039712,14304,7003,7470,
            ⟨14463,462000000,1028,1184614200,306627736,362880972,179804000,
                13954494302408,2146185901,3766795452,603780177⟩,
            [(73472,31),(85000,43)]⟩,
         ⟨759009731,15347,17000,383693141,2182,1057,825,
            ⟨2206,499000000,147,1381955550,265461752,375208085,194086000,
                100405313453387,1421954633,4260965413,696473808⟩,
            [(82321,42),(85000,42)]⟩]⟩

private theorem riskStrip17_ok :
        stripTest (refined 125000000 427300000) lateBook 28375000 riskStrip17 = true := by
    decide +kernel

private theorem riskBand2 (s : State q (refined 125000000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 28375000 34750000 :=
    band_ok s
        (joinZ
            (joinZ
                (strip_ok (t := riskStrip14) v s riskStrip14_ok)
                (strip_ok (t := riskStrip15) v s riskStrip15_ok))
            (joinZ
                (strip_ok (t := riskStrip16) v s riskStrip16_ok)
                (strip_ok (t := riskStrip17) v s riskStrip17_ok)))
        (by decide +kernel)

private def riskStrip18 : Strip :=
    ⟨171058230,15157,15553,
        ⟨125000000,41125000,428250000,325000000,325000000,⟨0,11165391,0,23094610,13000,22130⟩,
            [⟨137500000,0,0,false⟩]⟩,
        537500000,
        [⟨559883230,15157,15553,366441770,2165203,1383635,1016493,
            ⟨2189285,335000000,257060,622848750,227584688,280677193,130782000,
                50698808398,973616089,1655638670,369810306⟩,
            [(57742,5),(83553,11)]⟩]⟩

private theorem riskStrip18_ok :
        stripTest (refined 125000000 427300000) lateBook 34750000 riskStrip18 = true := by
    decide +kernel

private def riskStrip19 : Strip :=
    ⟨217116461,13315,16527,
        ⟨171058230,41125000,468825000,418575000,418575000,⟨0,11000006,0,26505995,16743,25595⟩,
            [⟨137500000,0,0,false⟩]⟩,
        537500000,
        [⟨549098932,13315,15622,320383539,2906635,1863929,1642401,
            ⟨2938963,326000000,352825,589831800,248263988,276240891,127308000,
                36442399102,1197282957,1583794923,357183690⟩,
            [(46256,5),(56084,4),(83622,10)]⟩,
         ⟨560697865,13315,16086,331982471,2162116,1369705,1256236,
            ⟨2186163,335000000,254092,622848750,254402858,282714371,130782000,
                50698808398,1273085508,1689712874,369810306⟩,
            [(43829,5),(46044,5),(51433,5),(68479,5),(84086,15)]⟩,
         ⟨572296797,13743,16527,343581404,1541277,975909,910506,
            ⟨1558419,345000000,177526,660588750,258216908,286734279,134642000,
                73943582762,1322579488,1759021516,384364064⟩,
            [(43524,5),(44052,5),(45064,5),(47072,5),(51359,5),(62267,5),(84527,15)]⟩,
         ⟨583895730,14207,16527,355180336,1121342,700380,679993,
            ⟨1133813,354000000,124968,695503800,264476879,293328860,138116000,
                104841837743,1408018923,1878931957,397951519⟩,
            [(44188,5),(44997,5),(46368,5),(48568,6),(52824,6),(63552,10),(84527,15)]⟩,
         ⟨595494662,14671,16527,366779269,780770,486821,480932,
            ⟨789453,364000000,85250,735352800,268365434,297423271,141976000,
                156169648598,1463848970,1957459810,413612766⟩,
            [(45342,6),(46891,6),(49325,11),(54319,11),(66028,11),(84527,16)]⟩,
         ⟨607093595,15135,16527,378378201,555468,341160,350670,
            ⟨561646,373000000,58647,772165950,274746505,304138953,145450000,
                225670147180,1560302882,2093431190,428234176⟩,
            [(46546,6),(49630,12),(55566,12),(67124,16),(84527,20)]⟩,
         ⟨630291461,15599,16527,389977134,253776,154887,133676,
            ⟨256598,393000000,25696,857191950,254390175,312505168,153170000,
                528125744293,1272924052,2276107136,462603441⟩,
            [(47117,12),(49055,12),(50602,12),(52830,17),(56293,17),(61499,17),(71513,21),
                (84527,22)]⟩]⟩

private theorem riskStrip19_ok :
        stripTest (refined 125000000 427300000) lateBook 34750000 riskStrip19 = true := by
    decide +kernel

private def riskStrip20 : Strip :=
    ⟨240145576,12394,17000,
        ⟨217116461,41125000,465650000,474625000,474625000,⟨75000,10246788,0,26293276,18985,27310⟩,
            [⟨125000000,0,0,false⟩,⟨134375000,806468,0,false⟩,⟨137500000,1000266,0,false⟩]⟩,
        537500000,
        [⟨545477848,12394,13635,297354424,3199333,2054319,1925531,
            ⟨3234917,323000000,391348,579025950,255356888,274704981,126150000,
                32709789536,1285289246,1559655116,353071359⟩,
            [(43995,1),(48772,4),(63938,4),(81635,10)]⟩,
         ⟨553455697,12394,13954,305332272,2634716,1674149,1619358,
            ⟨2664020,329000000,314473,600737550,260087756,279610998,128466000,
                40641528258,1347555847,1638080103,361343918⟩,
            [(42701,1),(44143,1),(47349,4),(55417,4),(81954,9)]⟩,
         ⟨557444621,12532,14114,313310121,2313798,1480473,1535702,
            ⟨2339532,333000000,276208,615433950,269733965,279583403,130010000,
                47075580569,1484019905,1637628138,366966362⟩,
            [(42835,1),(44266,4),(47245,4),(54134,4),(76672,9),(82114,20)]⟩,
         ⟨561433545,12691,14273,317299045,2092963,1331892,1403135,
            ⟨2116241,336000000,246780,626572800,272159347,282052572,131168000,
                52622453818,1520453092,1678567292,371240532⟩,
            [(42829,4),(44032,4),(46398,4),(51488,4),(64485,4),(82273,14)]⟩,
         ⟨565422469,12851,14433,321287969,1890798,1196573,1280219,
            ⟨1911828,339000000,220195,637811550,274595585,284532597,132326000,
                58881703594,1557949849,1720716678,375564485⟩,
            [(43050,4),(44326,4),(46750,4),(51736,4),(63970,5),(82433,10)]⟩,
         ⟨569411394,13011,14592,325276893,1705978,1073513,1166429,
            ⟨1724952,342000000,196213,649150200,277042679,287023479,133484000,
                65951320871,1596544646,1764115969,379938800⟩,
            [(43353,5),(44847,5),(47621,5),(53251,5),(67314,10),(82592,15)]⟩,
         ⟨577389242,13170,14911,329265818,1340107,844054,857298,
            ⟨1355012,349000000,152238,675995550,269625564,289497135,136186000,
                86260380934,1482412084,1808298336,390344697⟩,
            [(43207,5),(44094,5),(45590,5),(48200,5),(53047,5),(63421,10),(82911,14)]⟩,
         ⟨585367091,13489,15231,337243666,1081073,672816,705064,
            ⟨1093097,355000000,119758,699438750,274486212,294532932,138502000,
                109049554496,1556246804,1901692402,399490581⟩,
            [(44427,5),(46288,5),(48458,6),(52403,10),(61423,10),(83231,11)]⟩,
         ⟨601322788,13808,15869,345221515,648457,403762,371365,
            ⟨655669,369000000,70052,755693550,259821686,299555022,143906000,
                191397115309,1343975170,1999635927,421673023⟩,
            [(44230,5),(45005,5),(45611,5),(46158,6),(46677,6),(47485,11),(48796,11),
                (50971,11),(54721,11),(59430,11),(69444,15),(83869,16)]⟩,
         ⟨617278485,14447,16507,361177212,393237,241597,231679,
            ⟨397610,382000000,40883,809878200,266968794,307225609,148924000,
                329045785726,1443546377,2159055802,443372461⟩,
            [(46496,6),(48870,11),(51228,16),(55393,16),(63337,16),(75418,19),(84507,20)]⟩,
         ⟨633234182,15085,17000,377132909,233320,141275,141234,
            ⟨235915,395000000,23333,865938750,274212874,314993167,153942000,
                576400313157,1551998798,2333447009,466188560⟩,
            [(49326,12),(53628,17),(60568,21),(71135,21),(85000,25)]⟩,
         ⟨665145576,15723,17000,393088606,74161,44048,35416,
            ⟨74985,422000000,6945,988366200,247640333,328114730,164364000,
                1960739363711,1189839278,2660628059,517396853⟩,
            [(51081,17),(55460,17),(59530,22),(62814,26),(65746,26),(68424,31),(71697,31),
                (75338,31),(79405,32),(85000,34)]⟩]⟩

private theorem riskStrip20_ok :
        stripTest (refined 125000000 427300000) lateBook 34750000 riskStrip20 = true := by
    decide +kernel

private def riskStrip21 : Strip :=
    ⟨251660133,12620,17000,
        ⟨240145576,41125000,448875000,490150000,490150000,⟨150000,9528817,0,24910734,19606,27560⟩,
            [⟨118750000,0,0,false⟩,⟨134375000,1496565,0,false⟩,
                ⟨137500000,1908010,0,false⟩]⟩,
        543145576,
        [⟨551490235,12620,12954,303000000,2724911,1746223,1646166,
            ⟨2755218,328000000,329166,597091200,256896285,277210763,128080000,
                39186288690,1305228025,1599230438,359951819⟩,
            [(44372,65),(49502,66),(64885,66),(80954,69)]⟩,
         ⟨559834895,12620,13288,303000000,2233712,1410603,1382920,
            ⟨2258556,334000000,262055,619135800,262526113,283057769,130396000,
                48850905142,1380817945,1695525288,368385590⟩,
            [(42994,1),(44592,4),(47852,4),(55520,4),(81288,9)]⟩,
         ⟨568179555,12620,13622,308174762,1765346,1111809,1108013,
            ⟨1784980,341000000,203636,645359550,265782348,286438554,133098000,
                63498126868,1426520678,1753827333,378475063⟩,
            [(42658,4),(43585,4),(45225,4),(48265,4),(54452,4),(71091,9),(81622,15)]⟩,
         ⟨576524215,12660,13956,316519422,1386698,870690,882121,
            ⟨1402121,348000000,157261,672127200,269058653,289839409,135800000,
                82987243841,1474031903,1814498276,388840871⟩,
            [(43147,4),(44569,4),(46718,5),(50478,5),(57680,5),(78581,9),(81956,25)]⟩,
         ⟨593213534,12994,14623,324864082,840118,523805,469479,
            ⟨849462,362000000,92062,727294200,255414546,296701326,141204000,
                144078300803,1286030532,1943378916,410431969⟩,
            [(42934,5),(43414,5),(43923,5),(44447,5),(44969,5),(45471,5),(45936,5),
                (46352,5),(46712,5),(47014,5),(47302,10),(47772,10),
                (48546,10),(49841,10),(52068,10),(56091,10),(61930,11),
                (75997,14),(82623,20)]⟩,
         ⟨609902854,13662,15291,341553401,496710,307144,284990,
            ⟨502234,376000000,52574,784636800,261858543,303643526,146608000,
                255643247311,1371630719,2083085415,433221952⟩,
            [(45476,5),(47487,11),(49605,11),(51765,12),(55041,12),(60865,15),(69959,16),
                (83291,19)]⟩,
         ⟨626592173,14329,15958,358242721,286586,175543,168652,
            ⟨289773,390000000,29287,844155000,268382822,310666003,152012000,
                463573480964,1464103526,2234628371,457277390⟩,
            [(48317,11),(52090,16),(56853,17),(64319,17),(76409,21),(83958,21)]⟩,
         ⟨643281493,14997,16626,374932040,161350,97787,97283,
            ⟨163144,404000000,15913,905848800,274987379,317768763,157416000,
                859115101246,1564065776,2399121281,482668550⟩,
            [(51164,16),(58055,21),(68649,25),(84626,26)]⟩,
         ⟨676660133,15664,17000,391621360,47500,28088,22430,
            ⟨48028,432000000,4358,1035763200,247751275,332215123,168224000,
                3149650922816,1191160042,2771991839,537758829⟩,
            [(53697,17),(61068,22),(66470,26),(70433,31),(72994,31),(75521,35),(77795,35),
                (80213,36),(83386,36),(85000,39)]⟩]⟩

private theorem riskStrip21_ok :
        stripTest (refined 125000000 427300000) lateBook 34750000 riskStrip21 = true := by
    decide +kernel

private def riskStrip22 : Strip :=
    ⟨263174691,12974,17000,
        ⟨251660133,41125000,450250000,504175000,504175000,⟨175000,9232012,0,25023377,20167,28076⟩,
            [⟨112500000,0,0,false⟩,⟨131250000,1681364,0,false⟩,
                ⟨134375000,2298738,0,false⟩,⟨137500000,2361882,0,false⟩]⟩,
        563510133,
        [⟨571301667,12974,13286,311850000,1594661,1007991,1012727,
            ⟨1612397,344000000,183664,656764800,267425077,286746566,134256000,
                71169396909,1450148083,1759237660,382883279⟩,
            [(42901,66),(43594,66),(44735,66),(46665,66),(50061,66),(55412,67),(71485,68),
                (81286,72)]⟩,
         ⟨579093202,12974,13598,311850000,1292190,808963,835316,
            ⟨1306562,350000000,145488,679875000,271808075,291284509,136572000,
                89672568397,1515121536,1840909968,391854339⟩,
            [(42967,4),(43562,4),(44260,4),(45086,5),(46379,5),(48449,5),(51724,5),
                (57266,9),(72454,9),(81598,15)]⟩,
         ⟨586884737,12974,13909,315918511,1008618,633098,657059,
            ⟨1019836,357000000,112422,707341950,273755917,293300808,139274000,
                118017675707,1544923010,1878404953,402586583⟩,
            [(43567,5),(44830,5),(46191,5),(47532,5),(49344,9),(52642,10),(59293,10),
                (73595,10),(81909,15)]⟩,
         ⟨594676272,12974,14221,323710046,809129,502691,536197,
            ⟨818128,363000000,88140,731317950,278190284,297890118,141590000,
                149993867117,1614972207,1966619517,412019298⟩,
            [(44648,5),(46434,5),(49159,10),(53035,10),(59406,11),(72968,11),(82221,15)]⟩,
         ⟨610259342,13260,14844,331501581,496046,305500,291438,
            ⟨501563,376000000,52261,784636800,265397182,304569789,146608000,
                255643247311,1421036774,2102469902,433221952⟩,
            [(45105,5),(46585,10),(47999,11),(49375,11),(50574,11),(51774,11),(53320,15),
                (55974,15),(60765,15),(68078,15),(81821,16),(82844,34)]⟩,
         ⟨625842412,13883,15468,347084651,297729,181574,179175,
            ⟨301040,389000000,30325,839831550,271704116,311323522,151626000,
                443958197144,1513547249,2249369888,455515702⟩,
            [(47746,11),(50682,16),(54249,16),(58332,16),(64571,20),(74852,20),(83468,21)]⟩,
         ⟨641425481,14506,16091,362667721,174937,105538,107745,
            ⟨176882,402000000,17220,896902200,278085112,318151314,156644000,
                785591476588,1613274602,2408316721,478956695⟩,
            [(50404,12),(56002,17),(62937,21),(74841,25),(84091,26)]⟩,
         ⟨657008551,15130,16714,378250790,97014,58609,60584,
            ⟨98093,416000000,9350,960460800,282032394,322372426,162048000,
                1483297468223,1678228625,2512150520,505551639⟩,
            [(53874,17),(62987,26),(75774,31),(84714,31)]⟩,
         ⟨688174691,15753,17000,393833860,30054,17685,14936,
            ⟨30388,442000000,2701,1084270200,256569158,336340981,172084000,
                5115942418868,1300965248,2888752411,558922144⟩,
            [(57756,22),(67788,27),(74290,35),(78245,39),(80965,39),(83297,42),(85000,42)]⟩]⟩

private theorem riskStrip22_ok :
        stripTest (refined 125000000 427300000) lateBook 34750000 riskStrip22 = true := by
    decide +kernel

private def riskStrip23 : Strip :=
    ⟨286203806,13334,17000,
        ⟨263174691,41125000,447625000,515675000,515675000,⟨200000,8936314,0,24810987,20627,28431⟩,
            [⟨109375000,0,0,false⟩,⟨131250000,1957674,0,false⟩,
                ⟨134375000,2749721,0,false⟩,⟨137500000,2815754,0,false⟩]⟩,
        584024691,
        [⟨587999038,13334,13493,320850000,973067,610993,682325,
            ⟨983889,358000000,108301,711310200,283533744,293592545,139660000,
                122795074795,1703614802,1883892956,404143570⟩,
            [(43726,127),(44428,127),(44944,127),(45303,127),(45582,128),(45834,128),
                (46056,128),(46249,128),(46414,128),(46553,128),(46669,128),
                (46764,128),(46842,128),(46905,128),(46956,128),(46997,128),
                (47030,128),(47057,129),(47101,129),(47173,129),(47292,129),
                (47488,129),(47813,129),(48355,129),(49271,129),(50850,129),
                (53672,129),(59063,129),(70892,129),(81493,130)]⟩,
         ⟨589986211,13334,13573,320850000,936292,582457,688264,
            ⟨946705,359000000,102900,715289550,291045105,296118195,140046000,
                127780047560,1836508028,1932079449,405706579⟩,
            [(43970,98),(44764,98),(45394,99),(45895,99),(46274,99),(46568,100),
                (47043,100),(47818,100),(49097,100),(51171,100),(54340,100),
                (59033,100),(66446,101),(81573,101)]⟩,
         ⟨591973385,13334,13652,320850000,871567,543998,640608,
            ⟨881260,361000000,95803,723281550,291012501,296085311,140818000,
                138411399673,1835909350,1931444208,408850755⟩,
            [(43969,66),(44734,66),(45288,67),(45709,67),(46016,67),(46232,67),(46382,67),
                (46484,67),(46605,69),(46767,69),(46983,69),(47269,69),
                (47644,69),(48129,69),(48744,69),(49503,69),(50553,69),
                (51970,69),(53735,69),(55995,70),(59957,70),(67752,71),
                (81652,71)]⟩,
         ⟨593960558,13334,13732,320850000,838077,518211,621636,
            ⟨847398,362000000,90961,727294200,293527056,298621638,141204000,
                144078300803,1882659618,1981058479,410431969⟩,
            [(44078,46),(44932,47),(45565,47),(46006,47),(46299,47),(46487,47),(46681,49),
                (46917,49),(47202,49),(47540,49),(47934,49),(48384,49),
                (48883,49),(49419,49),(50039,49),(50839,49),(51842,49),
                (52982,49),(54816,50),(57866,50),(63204,50),(76464,51),
                (81732,54)]⟩,
         ⟨595947732,13334,13811,320850000,779639,483671,578258,
            ⟨788310,364000000,84632,735352800,293494314,298588615,141976000,
                156169648598,1882043298,1980404382,413612766⟩,
            [(44162,4),(45119,5),(45778,5),(46200,5),(46458,5),(46692,10),(46946,10),
                (47216,10),(47497,10),(47785,10),(48073,10),(48355,10),
                (48625,10),(48877,10),(49108,10),(49315,10),(49533,11),
                (49863,11),(50366,11),(51137,11),(52331,11),(54157,11),
                (56693,11),(60102,11),(67367,14),(81811,14)]⟩,
         ⟨599922080,13334,13970,320850000,696495,429429,501843,
            ⟨704241,367000000,74662,747523950,290914706,301102460,143134000,
                176382407412,1834114800,2030819706,418430241⟩,
            [(44356,5),(45434,5),(46114,5),(46514,10),(46909,10),(47287,10),(47637,10),
                (47952,10),(48227,10),(48462,10),(48658,10),(48818,10),
                (48947,10),(49049,10),(49130,10),(49193,10),(49242,10),
                (49279,10),(49315,11),(49359,11),(49411,11),(49473,11),
                (49547,11),(49634,11),(49737,11),(49858,11),(50003,11),
                (50198,11),(50459,11),(50808,11),(51272,11),(51887,11),
                (52697,11),(53754,11),(55110,11),(57056,14),(60870,14),
                (69091,14),(81970,15)]⟩,
         ⟨603896427,13334,14129,320850000,601038,372999,432976,
            ⟨607722,371000000,64451,763907550,290849519,301036139,144678000,
                207782198268,1832919585,2029473292,424940937⟩,
            [(44925,5),(46221,5),(47191,10),(47970,10),(48547,10),(48948,10),(49316,11),
                (49651,11),(49948,11),(50230,11),(50551,11),(50913,11),
                (51317,11),(51762,11),(52245,11),(52868,14),(53878,14),
                (55519,14),(57968,15),(62602,15),(72343,15),(82129,19)]⟩,
         ⟨607870774,13334,14288,320850000,535548,330262,389221,
            ⟨541504,374000000,56708,776311800,293330638,303560242,145836000,
                235222742905,1878965365,2081351261,429890355⟩,
            [(45474,5),(47188,10),(48416,10),(49367,11),(50083,11),(50724,11),(51790,15),
                (53608,15),(56786,15),(61533,15),(66992,15),(78469,16),
                (82288,25)]⟩,
         ⟨615819469,13334,14606,321666968,409349,252429,278435,
            ⟨413901,381000000,42813,805643550,285660432,306028016,148538000,
                315402754367,1740233374,2133353314,441664342⟩,
            [(45822,5),(47717,10),(48995,11),(49824,11),(50312,11),(50675,15),(51153,15),
                (51775,15),(52572,15),(53573,15),(54795,15),(56513,16),
                (59228,16),(63580,16),(68159,19),(78849,19),(82606,25)]⟩,
         ⟨623768163,13334,14924,329615663,322027,195974,222891,
            ⟨325608,387000000,32832,831217950,290588840,311128355,150854000,
                407318081576,1828147771,2244984142,452012659⟩,
            [(47001,10),(49749,11),(51760,15),(53954,16),(56434,16),(58967,16),(62995,20),
                (70830,20),(80430,21),(82924,30)]⟩,
         ⟨631716858,13502,15242,337564357,243412,148052,169889,
            ⟨246119,394000000,24509,861559800,293003419,313626641,153556000,
                551704682377,1872827081,2301776733,464392541⟩,
            [(48587,11),(52363,16),(56109,16),(60291,20),(66555,21),(74025,24),(83242,24)]⟩,
         ⟨647614248,13820,15878,345513052,136618,82952,83812,
            ⟨138137,408000000,13415,923875200,277773241,318653183,158960000,
                1028819088522,1608251103,2420433696,490178783⟩,
            [(49669,11),(54061,16),(57467,20),(60515,21),(62972,21),(65294,25),(67884,25),
                (71757,26),(78058,26),(83878,30)]⟩,
         ⟨663511637,14456,16514,361410442,77723,46450,48894,
            ⟨78587,421000000,7342,983687550,285014797,326406013,163978000,
                1871116157533,1729034011,2615551666,515403550⟩,
            [(53149,16),(61219,21),(67595,26),(73166,31),(82224,34),(84514,35)]⟩,
         ⟨679409027,15092,17000,377307831,41658,24808,26620,
            ⟨42121,435000000,3835,1050198750,289807504,331533538,169382000,
                3638775152823,1813919452,2753162600,544022272⟩,
            [(58629,21),(70200,31),(78548,39),(85000,41)]⟩,
         ⟨711203806,15728,17000,393205221,11599,6749,5853,
            ⟨11727,462000000,1000,1184614200,262330102,344669080,179804000,
                13954494302408,1378114041,3139632351,603780177⟩,
            [(64226,26),(77174,35),(83129,42),(85000,44)]⟩]⟩

private theorem riskStrip23_ok :
        stripTest (refined 125000000 427300000) lateBook 34750000 riskStrip23 = true := by
    decide +kernel

private def riskStrip24 : Strip :=
    ⟨309232922,14073,17000,
        ⟨286203806,41125000,426450000,528725000,528725000,⟨250000,8346756,0,23125620,21149,28506⟩,
            [⟨103125000,0,0,false⟩,⟨128125000,2438550,0,false⟩,
                ⟨134375000,3566425,0,false⟩,⟨137500000,3723498,0,false⟩]⟩,
        625528806,
        [⟨632322813,14073,14345,339325000,234329,143389,166529,
            ⟨236935,395000000,23717,865938750,294946594,312587753,153942000,
                576400313157,1909575273,2277987636,466188560⟩,
            [(49368,84),(53993,85),(57653,86),(61431,87),(65252,87),(69525,88),(77729,89),
                (82345,90)]⟩,
         ⟨639116820,14073,14617,339325000,190025,114721,137135,
            ⟨192138,400000000,18782,888000000,299555087,317331538,155872000,
                718679073881,1999637227,2388654621,475273386⟩,
            [(50141,11),(55583,16),(60133,20),(63912,20),(67705,25),(74512,25),(80554,25),
                (82617,30)]⟩,
         ⟨652704835,14073,15161,339325000,114997,69330,74263,
            ⟨116276,412000000,11129,942079200,286280378,321560438,160504000,
                1234235349953,1751055392,2491834752,497805873⟩,
            [(51040,15),(57075,16),(61615,20),(64470,21),(66667,25),(68398,25),(69631,25),
                (70445,25),(70955,25),(71327,30),(71902,30),(72796,30),
                (74196,30),(76412,30),(79987,30),(83161,30)]⟩,
         ⟨666292849,14073,15704,343471913,70970,42137,46835,
            ⟨71759,423000000,6633,993055950,292841928,328512328,164750000,
                2054883444827,1869805075,2671227721,519397864⟩,
            [(55153,16),(64121,21),(70106,26),(74168,30),(77631,34),(80999,34),(83704,37)]⟩,
         ⟨679880864,14282,16248,357059927,41527,24590,27767,
            ⟨41988,435000000,3799,1050198750,296904921,332814839,169382000,
                3638775152823,1947339569,2788665866,544022272⟩,
            [(59844,21),(71640,30),(78761,35),(84208,41),(84248,153)]⟩,
         ⟨693468878,14825,16791,370647942,23879,14093,16183,
            ⟨24144,447000000,2138,1108939950,300995908,337145339,174014000,
                6547341756664,2028656979,2912082023,569814111⟩,
            [(64941,26),(79066,38),(84791,42)]⟩,
         ⟨707056893,15369,17000,384235956,13494,7934,9250,
            ⟨13644,459000000,1182,1169279550,305114884,341503834,178646000,
                11970617775974,2113961652,3041811565,596828729⟩,
            [(70713,31),(85000,42)]⟩,
         ⟨734232922,15912,17000,397823971,4261,2448,2377,
            ⟨4308,482000000,352,1289398200,281110859,353099031,187524000,
                39791034720986,1662834203,3415777767,652238431⟩,
            [(76401,35),(85000,44)]⟩]⟩

private theorem riskStrip24_ok :
        stripTest (refined 125000000 427300000) lateBook 34750000 riskStrip24 = true := by
    decide +kernel

private theorem riskBand3 (s : State q (refined 125000000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 34750000 41125000 :=
    band_ok s
        (joinZ
            (joinZ
                (strip_ok (t := riskStrip18) v s riskStrip18_ok)
                (joinZ
                    (strip_ok (t := riskStrip19) v s riskStrip19_ok)
                    (strip_ok (t := riskStrip20) v s riskStrip20_ok)))
            (joinZ
                (joinZ
                    (strip_ok (t := riskStrip21) v s riskStrip21_ok)
                    (strip_ok (t := riskStrip22) v s riskStrip22_ok))
                (joinZ
                    (strip_ok (t := riskStrip23) v s riskStrip23_ok)
                    (strip_ok (t := riskStrip24) v s riskStrip24_ok))))
        (by decide +kernel)

private def riskStrip25 : Strip :=
    ⟨203644872,13854,17000,
        ⟨125000000,47500000,435075000,350000000,350000000,⟨0,14314292,0,20491709,14000,22403⟩,
            [⟨137500000,0,0,false⟩]⟩,
        537500000,
        [⟨548893109,13854,17000,333855128,2056551,1516473,1328285,
            ⟨2079424,331000000,287371,608063550,236664488,263499609,129238000,
                43730701518,1066156140,1394325795,364144289⟩,
            [(45122,5),(49816,5),(65736,5),(85000,15)]⟩,
         ⟨554589663,13854,17000,345248237,1799273,1312815,1318727,
            ⟨1819285,335000000,246295,622848750,253913955,267618892,130782000,
                50698808398,1266876545,1452961413,369810306⟩,
            [(44611,5),(47610,5),(55821,5),(85000,10)]⟩,
         ⟨560286218,14037,17000,350944791,1522491,1112278,1123942,
            ⟨1539424,340000000,206643,641580000,255570416,269319400,132712000,
                61142970918,1288036631,1477880412,377016965⟩,
            [(44499,5),(46701,5),(52218,5),(70439,10),(85000,16)]⟩,
         ⟨565982772,14265,17000,356641346,1284329,939352,954910,
            ⟨1298613,345000000,172838,660588750,257232264,271025290,134642000,
                73943582762,1309620692,1503307691,384364064⟩,
            [(44580,5),(46357,5),(50493,5),(61838,10),(85000,15)]⟩,
         ⟨571679327,14493,17000,362337900,1115173,806565,843439,
            ⟨1127576,349000000,146971,675995550,261302455,275202759,136186000,
                86260380934,1364024413,1567438091,390344697⟩,
            [(44938,5),(46919,6),(51383,6),(63947,10),(85000,15)]⟩,
         ⟨583072436,14721,17000,368034455,782408,566758,539361,
            ⟨791110,359000000,101350,715289550,251040354,278656934,140046000,
                127780047560,1230989660,1622526086,405706579⟩,
            [(44642,6),(45431,6),(46928,6),(49659,6),(56037,11),(76378,11),(85000,21)]⟩,
         ⟨605858654,15177,17000,379427564,397507,281278,233588,
            ⟨401928,377000000,48485,788815950,235685462,290688374,146994000,
                266553348983,1055769123,1829968306,434897420⟩,
            [(44788,6),(44911,6),(45045,6),(45190,6),(45345,6),(45509,6),(45679,6),
                (45853,6),(46029,6),(46203,6),(46373,6),(46536,6),(46740,11),
                (47028,11),(47533,12),(48430,12),(50019,12),(52781,12),
                (57917,12),(71591,16),(85000,21)]⟩,
         ⟨628644872,16088,17000,402213782,186852,130455,113941,
            ⟨188930,396000000,21712,870328800,244425634,300386183,154328000,
                602268227931,1152197798,2016325383,467991525⟩,
            [(48372,12),(51559,17),(56678,21),(68860,21),(85000,25)]⟩]⟩

private theorem riskStrip25_ok :
        stripTest (refined 125000000 427300000) lateBook 41125000 riskStrip25 = true := by
    decide +kernel

private def riskStrip26 : Strip :=
    ⟨242967308,12603,17000,
        ⟨203644872,47500000,387575000,381150000,381150000,⟨0,11138201,0,19867800,15246,23648⟩,
            [⟨137500000,0,0,false⟩]⟩,
        537500000,
        [⟨570116827,12603,15159,302575000,1155964,839651,527798,
            ⟨1168821,348000000,153409,672127200,199301888,273814161,135800000,
                82987243841,733765186,1545823097,388840871⟩,
            [(42189,1),(42300,4),(42480,4),(42774,4),(43256,4),(44055,4),(45400,4),
                (47726,4),(51947,4),(59307,9),(82502,10),(83159,34)]⟩,
         ⟨602733654,13085,16464,327149519,430518,307462,209839,
            ⟨435306,375000000,53265,780468750,211291698,287837526,146222000,
                245206915549,827233637,1778535312,431552938⟩,
            [(45850,5),(49545,11),(54295,14),(64432,14),(83361,16),(84464,38)]⟩,
         ⟨635350481,14390,17000,359766346,146234,102184,75629,
            ⟨147860,402000000,16838,896902200,223631700,302211081,156644000,
                785591476588,935879928,2053459060,478956695⟩,
            [(51387,16),(61153,21),(79744,25),(85000,30)]⟩,
         ⟨667967308,15695,17000,392383173,43630,30084,23592,
            ⟨44115,430000000,4729,1026195000,234036952,314287841,167452000,
                2862254578805,1038507335,2317046507,533623315⟩,
            [(60252,22),(81605,38),(85000,38)]⟩]⟩

private theorem riskStrip26_ok :
        stripTest (refined 125000000 427300000) lateBook 41125000 riskStrip26 = true := by
    decide +kernel

private def riskStrip27 : Strip :=
    ⟨282289745,13673,17000,
        ⟨242967308,47500000,452400000,485475000,485475000,⟨0,11000006,0,25191995,19419,27814⟩,
            [⟨137500000,0,0,false⟩]⟩,
        572292308,
        [⟨589166987,13673,14348,329325000,651563,470235,410478,
            ⟨658809,364000000,83257,735352800,240790555,281385955,141976000,
                156169648598,1111066603,1667414891,413612766⟩,
            [(46171,5),(50804,10),(58803,10),(73120,14),(82348,18)]⟩,
         ⟨606041667,13673,15023,329325000,384065,274638,249029,
            ⟨388336,378000000,47333,793006200,247482806,288616661,147380000,
                277959913534,1187966435,1792446627,436579368⟩,
            [(48414,10),(55424,15),(66755,15),(83023,19)]⟩,
         ⟨639791026,13673,16373,329325000,123908,86655,63124,
            ⟨125286,406000000,14186,914839800,222092511,303353254,158188000,
                939937052385,921585261,2077047569,486409172⟩,
            [(49387,11),(53062,16),(55977,16),(58701,20),(60952,20),(62767,21),(65006,25),
                (68396,25),(73541,25),(81193,25),(84373,33)]⟩,
         ⟨673540385,14300,17000,357501281,34860,24040,18592,
            ⟨35247,435000000,3750,1050198750,232763473,315803410,169382000,
                3638775152823,1025366016,2352430402,544022272⟩,
            [(57562,21),(68925,30),(77401,35),(85000,41)]⟩,
         ⟨707289745,15650,17000,391250640,8842,5988,4927,
            ⟨8940,464000000,893,1194892800,243684810,328503946,180576000,
                15465127160875,1143693580,2671003828,608459399⟩,
            [(71058,31),(85000,44)]⟩]⟩

private theorem riskStrip27_ok :
        stripTest (refined 125000000 427300000) lateBook 41125000 riskStrip27 = true := by
    decide +kernel

private theorem riskBand4 (s : State q (refined 125000000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 41125000 47500000 :=
    band_ok s
        (joinZ
            (strip_ok (t := riskStrip25) v s riskStrip25_ok)
            (joinZ
                (strip_ok (t := riskStrip26) v s riskStrip26_ok)
                (strip_ok (t := riskStrip27) v s riskStrip27_ok)))
        (by decide +kernel)

private def riskStrip28 : Strip :=
    ⟨156871906,15725,17000,
        ⟨125000000,60250000,282737675,0,0,⟨0,22619014,0,0,0,16309⟩,
            []⟩,537500000,
        [⟨548592976,15725,17000,380628094,1323457,1160956,1022007,
            ⟨1338176,337000000,220319,630307950,223111388,248482311,131554000,
                54625150433,931023079,1199899757,372676290⟩,
            [(46642,6),(50297,6),(62639,11),(85000,16)]⟩,
         ⟨554139464,15725,17000,391721070,1119682,985327,964880,
            ⟨1132135,342000000,185202,649150200,236877651,249767495,133484000,
                65951320871,1068431214,1215420196,379938800⟩,
            [(45549,6),(46281,6),(47990,6),(52310,6),(67920,11),(85000,21)]⟩,
         ⟨556912708,15890,17000,397267558,1044819,915516,956280,
            ⟨1056439,344000000,171250,656764800,245080199,251591608,134256000,
                71169396909,1159764419,1237794278,382883279⟩,
            [(45577,6),(45988,6),(46906,6),(49040,6),(54962,12),(79877,11),(85000,31)]⟩,
         ⟨559685953,16001,17000,400040802,974362,850080,898946,
            ⟨985199,346000000,158247,664423800,246887146,253422361,135028000,
                76834434636,1180911228,1260663939,385850577⟩,
            [(45557,7),(45676,7),(45930,7),(46478,7),(47688,7),(50695,12),(59705,12),
                (85000,16)]⟩,
         ⟨562459197,16112,17000,402814047,908095,788786,844462,
            ⟨918195,348000000,146136,672127200,248700732,255259747,135800000,
                82987243841,1202523454,1284041310,388840871⟩,
            [(45616,7),(45624,7),(45641,7),(45676,7),(45749,7),(45903,7),(46228,7),
                (46923,7),(48457,12),(52420,12),(65184,12),(85000,17)]⟩,
         ⟨563845819,16223,17000,405587291,849506,744954,805771,
            ⟨858954,350000000,137708,679875000,250520953,253801691,136572000,
                89672568397,1224612463,1265455096,391854339⟩,
            [(45742,7),(45781,7),(45862,7),(46030,7),(46382,7),(47129,7),(48812,12),
                (53177,12),(67608,12),(85000,21)]⟩,
         ⟨565232441,16278,17000,406973913,819807,717319,780674,
            ⟨828925,351000000,132284,683765550,251433552,254720241,136958000,
                93230079154,1235839415,1277132483,393369820⟩,
            [(45787,7),(45806,7),(45845,7),(45925,7),(46091,7),(46435,7),(47160,7),
                (48778,12),(52920,12),(66184,12),(85000,21)]⟩,
         ⟨566619063,16334,17000,408360535,791023,690592,756154,
            ⟨799821,352000000,127054,687667200,252347811,255640450,137344000,
                96939483981,1247189996,1288939011,394891162⟩,
            [(45842,7),(45859,7),(45893,7),(45963,7),(46106,7),(46401,7),(47015,7),
                (48333,12),(51601,12),(61170,12),(85000,16)]⟩,
         ⟨568005685,16389,17000,409747157,763132,664747,732427,
            ⟨771619,353000000,122010,691579950,253263728,256562318,137730000,
                100807666302,1258665695,1300876265,396418387⟩,
            [(45895,7),(45908,7),(45934,7),(45987,7),(46095,7),(46316,7),(46773,7),
                (47730,7),(49966,12),(55905,12),(77931,12),(85000,26)]⟩,
         ⟨569392307,16445,17000,411133779,736109,639762,709133,
            ⟨744296,354000000,117148,695503800,254181305,257485845,138116000,
                104841837743,1270268071,1312945856,397951519⟩,
            [(45957,7),(45982,7),(46032,7),(46133,7),(46339,7),(46760,7),(47635,7),
                (49643,12),(54835,12),(72525,12),(85000,22)]⟩,
         ⟨570778929,16500,17000,412520401,709932,615610,686560,
            ⟨717828,355000000,112460,699438750,255100541,258411032,138502000,
                109049554496,1281998665,1325149426,399490581⟩,
            [(46023,7),(46070,7),(46164,7),(46354,7),(46739,7),(47531,7),(49315,12),
                (53810,12),(68015,12),(85000,21)]⟩,
         ⟨572165551,16556,17000,413907023,684579,592268,664636,
            ⟨692193,356000000,107943,703384800,256021436,259337878,138888000,
                113438734537,1293859054,1337488615,401035594⟩,
            [(46098,7),(46182,7),(46350,7),(46688,7),(47376,7),(48884,12),(52575,12),
                (63344,12),(85000,17)]⟩,
         ⟨573552173,16611,17000,415293645,660027,569714,643217,
            ⟨667368,357000000,103589,707341950,256943990,260266383,139274000,
                118017675707,1305850833,1349965096,402586583⟩,
            [(46177,7),(46308,7),(46569,7),(47094,7),(48176,12),(50727,12),(57450,12),
                (83143,16),(85000,39)]⟩,
         ⟨574938795,16667,17000,416680267,616322,537088,597062,
            ⟨623176,359000000,97445,715289550,255481124,258794076,140046000,
                127780047560,1286887031,1330235065,405706579⟩,
            [(46190,7),(46235,7),(46324,7),(46499,7),(46846,7),(47540,7),(49062,12),
                (52748,12),(63280,12),(85000,17)]⟩,
         ⟨576325417,16722,17000,418066889,594047,516483,577662,
            ⟨600654,360000000,93488,719280000,256402706,259721608,140432000,
                132982149825,1298801567,1342630820,407275633⟩,
            [(46285,7),(46408,7),(46649,7),(47125,7),(48079,12),(50278,12),(55842,12),
                (74085,12),(85000,26)]⟩,
         ⟨579098661,16778,17000,419453511,551625,477369,526639,
            ⟨557760,362000000,86008,727294200,254941384,261581649,141204000,
                144078300803,1279959898,1367838009,410431969⟩,
            [(46279,7),(46281,7),(46285,7),(46292,7),(46305,7),(46330,7),(46377,7),
                (46465,7),(46631,7),(46945,7),(47543,7),(48863,12),(51960,12),
                (60246,12),(85000,17)]⟩,
         ⟨581871906,16889,17000,422226755,511908,440912,492455,
            ⟨517601,364000000,79074,735352800,256784259,263448330,141976000,
                156169648598,1303766649,1393610982,413612766⟩,
            [(46492,7),(46667,7),(46965,7),(47564,12),(48882,12),(51933,12),(59916,12),
                (85000,17)]⟩]⟩

private theorem riskStrip28_ok :
        stripTest (refined 125000000 427300000) lateBook 47500000 riskStrip28 = true := by
    decide +kernel

private def riskStrip29 : Strip :=
    ⟨172807859,15087,17000,
        ⟨156871906,60250000,261737475,0,0,⟨0,20938998,0,0,0,16744⟩,
            []⟩,537500000,
        [⟨552576964,15087,16329,364692141,1195461,1043879,866752,
            ⟨1208757,340000000,196720,641580000,216484688,250798760,132712000,
                61142970918,871326765,1228019252,377016965⟩,
            [(46714,6),(52059,6),(71864,11),(84329,21)]⟩,
         ⟨567653929,15190,16932,379769105,763961,667841,566738,
            ⟨772458,353000000,122656,691579950,221061854,255723517,137730000,
                100807666302,912135658,1290010138,396418387⟩,
            [(45168,6),(46113,6),(48044,6),(52270,6),(64559,11),(84932,16)]⟩,
         ⟨582730894,15793,17000,394846070,494039,426829,378663,
            ⟨499533,365000000,76444,739398750,227930813,263107420,142362000,
                162617758558,976991856,1388868112,415212396⟩,
            [(45967,6),(47074,7),(49287,12),(54284,12),(68078,12),(85000,21)]⟩,
         ⟨597807859,16396,17000,409923035,313481,267339,247888,
            ⟨316967,377000000,46723,788815950,234904865,270596414,146994000,
                266553348983,1047559903,1496874170,434897420⟩,
            [(48001,12),(51440,12),(58980,16),(82601,17),(85000,36)]⟩]⟩

private theorem riskStrip29_ok :
        stripTest (refined 125000000 427300000) lateBook 47500000 riskStrip29 = true := by
    decide +kernel

private def riskStrip30 : Strip :=
    ⟨188743812,14450,17000,
        ⟨172807859,60250000,252030425,0,0,⟨0,20162434,0,0,0,16993⟩,
            []⟩,537500000,
        [⟨547030476,14450,15469,348756188,1369496,1205930,1082149,
            ⟨1384727,336000000,229492,626572800,225342488,247162933,131168000,
                52622453818,952028591,1184172523,371240532⟩,
            [(45145,5),(47985,5),(55600,5),(83469,10)]⟩,
         ⟨551795714,14450,15660,358286664,1197951,1054186,1043788,
            ⟨1211275,340000000,198951,641580000,237881980,248958706,132712000,
                61142970918,1079215845,1205629657,377016965⟩,
            [(44809,5),(46693,5),(51104,5),(64140,10),(83660,15)]⟩,
         ⟨556560953,14522,15851,363051902,1045798,919590,918610,
            ⟨1057429,344000000,172124,656764800,239643777,250760982,134256000,
                71169396909,1098397915,1227555419,382883279⟩,
            [(44556,6),(45655,6),(48017,6),(53609,6),(72704,11),(83851,20)]⟩,
         ⟨561326191,14712,16041,367817141,911144,800488,806780,
            ⟨921278,348000000,148612,672127200,241412075,252569754,135800000,
                82987243841,1117993608,1249961121,388840871⟩,
            [(44879,6),(46226,6),(49079,6),(55808,6),(81339,11),(84041,34)]⟩,
         ⟨566091429,14903,16232,372582379,817599,709211,737234,
            ⟨826692,351000000,130585,683765550,245515942,256766992,136958000,
                93230079154,1164829038,1303541547,393369820⟩,
            [(45419,6),(47463,6),(51860,6),(63981,11),(84232,16)]⟩,
         ⟨575621906,15093,16613,377347617,614881,532108,515609,
            ⟨621719,359000000,96423,715289550,238022073,260434029,140046000,
                127780047560,1080728810,1352230157,405706579⟩,
            [(45147,6),(46077,6),(47623,6),(50630,11),(58149,11),(83662,15),(84613,39)]⟩,
         ⟨594682859,15475,17000,386878094,339519,292064,247149,
            ⟨343295,375000000,51305,780468750,223382778,267846100,146222000,
                245206915549,933553214,1456266411,431552938⟩,
            [(45033,6),(45097,6),(45167,6),(45244,6),(45328,6),(45419,6),(45517,6),
                (45621,6),(45731,6),(45847,6),(45967,6),(46090,6),(46216,6),
                (46343,6),(46519,12),(46842,12),(47439,12),(48557,12),
                (50699,12),(55010,12),(63925,16),(85000,17)]⟩,
         ⟨613743812,16237,17000,405939047,181570,155011,136315,
            ⟨183589,391000000,26425,848489550,230251225,275362173,152398000,
                484109154649,999927160,1569938800,459045892⟩,
            [(47853,12),(50221,17),(54438,17),(62300,17),(83131,22),(85000,40)]⟩]⟩

private theorem riskStrip30_ok :
        stripTest (refined 125000000 427300000) lateBook 47500000 riskStrip30 = true := by
    decide +kernel

private def riskStrip31 : Strip :=
    ⟨196711788,14131,17000,
        ⟨188743812,60250000,242822225,0,0,⟨0,19425778,0,0,0,17262⟩,
            []⟩,537500000,
        [⟨548026473,14131,14872,340788212,1325295,1169075,1027827,
            ⟨1340035,337000000,222096,630307950,223111388,247153557,131554000,
                54625150433,931023079,1184061500,372676290⟩,
            [(45260,5),(49068,5),(59845,5),(82872,11)]⟩,
         ⟨558552947,14131,15293,351314685,1008305,879378,803877,
            ⟨1019519,345000000,164018,660588750,228769606,253106980,134642000,
                73943582762,985221261,1256694307,384364064⟩,
            [(44461,5),(46149,5),(49799,5),(58887,5),(83293,11)]⟩,
         ⟨569079420,14473,15714,361841159,736853,642442,597056,
            ⟨745048,354000000,117705,695503800,232222591,256738321,138116000,
                104841837743,1019834967,1303167862,397951519⟩,
            [(44939,6),(46786,6),(50515,6),(59157,11),(83714,11)]⟩,
         ⟨579605894,14894,16135,372367632,550566,473974,457883,
            ⟨556689,362000000,85320,727294200,237994469,262805405,141204000,
                144078300803,1080430527,1384679850,410431969⟩,
            [(46209,6),(49384,11),(56852,11),(78171,15),(84135,26)]⟩,
         ⟨600658841,15315,16977,382894106,280141,240406,198794,
            ⟨283256,380000000,41830,801420000,221125947,270231299,148152000,
                302358955953,912720460,1491418824,439962804⟩,
            [(46043,6),(47564,12),(49793,12),(53227,16),(61185,16),(80680,17),(84977,31)]⟩,
         ⟨621711788,16157,17000,403947053,141783,119588,104773,
            ⟨143359,397000000,20136,874729950,230196926,280249402,154714000,
                629366908776,999384357,1648571124,469801463⟩,
            [(49419,12),(54339,17),(64323,21),(85000,25)]⟩]⟩

private theorem riskStrip31_ok :
        stripTest (refined 125000000 427300000) lateBook 47500000 riskStrip31 = true := by
    decide +kernel

private def riskStrip32 : Strip :=
    ⟨204679765,13812,17000,
        ⟨196711788,60250000,238398000,0,0,⟨0,19071840,0,0,0,17404⟩,
            []⟩,537500000,
        [⟨543261235,13812,14362,332820235,1512770,1335197,1272331,
            ⟨1529595,333000000,255791,615433950,232102388,245364318,130010000,
                47075580569,1018609832,1163064216,366966362⟩,
            [(44812,5),(48337,5),(58114,5),(82362,10)]⟩,
         ⟨549022470,13812,14593,338581470,1282349,1133191,1087509,
            ⟨1296611,338000000,214909,634054200,233833569,247144180,131940000,
                56710359843,1036397334,1183950476,374117600⟩,
            [(44223,5),(46177,5),(50728,5),(63879,5),(82593,15)]⟩,
         ⟨554783705,13812,14823,344342705,1117763,977362,965938,
            ⟨1130195,342000000,183486,649150200,237863583,251286824,133484000,
                65951320871,1079017319,1234027422,379938800⟩,
            [(44081,5),(45650,5),(49042,5),(57418,5),(82823,10)]⟩,
         ⟨560544941,14004,15054,350103940,942200,824572,820761,
            ⟨952679,347000000,153280,668269950,239616078,253088003,135414000,
                79847167983,1098093712,1256455847,387342838⟩,
            [(44444,5),(46311,5),(50015,5),(58622,10),(83054,10)]⟩,
         ⟨572067411,14234,15515,355865176,684818,593068,550463,
            ⟨692434,356000000,108107,703384800,232204413,259102450,138888000,
                113438734537,1019649599,1334343496,401035594⟩,
            [(44044,5),(44491,5),(45206,6),(46527,6),(49053,6),(53861,10),(67498,10),
                (83515,16)]⟩,
         ⟨583589882,14695,15976,367387646,476717,413129,389248,
            ⟨482019,366000000,73890,743455800,235673968,262766730,142748000,
                169350902318,1055647780,1384144428,416818213⟩,
            [(45520,6),(47474,11),(51593,11),(59294,12),(83976,15)]⟩,
         ⟨606634823,15156,16897,378910117,230424,197234,159444,
            ⟨232986,385000000,33997,822648750,218880574,272627071,150082000,
                373867855494,892454852,1527581273,448536557⟩,
            [(45956,6),(47223,12),(48817,12),(50619,16),(53795,16),(59775,16),(73404,17),
                (84897,21)]⟩,
         ⟨629679765,16078,17000,401955058,106382,89721,76641,
            ⟨107565,404000000,14927,905848800,227887837,282669028,157416000,
                859115101246,976572075,1688946881,482668550⟩,
            [(49757,12),(54528,17),(63309,22),(83614,26),(85000,40)]⟩]⟩

private theorem riskStrip32_ok :
        stripTest (refined 125000000 427300000) lateBook 47500000 riskStrip32 = true := by
    decide +kernel

private def riskStrip33 : Strip :=
    ⟨212647741,13602,17000,
        ⟨204679765,60250000,234089900,0,0,⟨0,18727192,0,0,0,17550⟩,
            []⟩,537500000,
        [⟨543759233,13602,14064,327550000,1511007,1327153,1265841,
            ⟨1527812,333000000,254011,615433950,232102388,246527972,130010000,
                47075580569,1018609832,1176677310,366966362⟩,
            [(43419,5),(44095,5),(45579,5),(49068,5),(58847,5),(82064,10)]⟩,
         ⟨546888850,13602,14189,331111492,1369952,1208013,1219190,
            ⟨1385189,336000000,229950,626572800,239559639,246831295,131168000,
                52622453818,1097474134,1180251861,371240532⟩,
            [(43437,5),(44128,5),(45593,5),(48893,5),(57515,5),(82189,10)]⟩,
         ⟨550018467,13602,14314,334241109,1279182,1119337,1152153,
            ⟨1293409,338000000,211886,634054200,242171762,249482659,131940000,
                56710359843,1126519203,1211963168,374117600⟩,
            [(43409,5),(44028,5),(45305,5),(48072,5),(54786,5),(79061,10),(82314,25)]⟩,
         ⟨553148084,13602,14439,337370726,1157697,1016954,1044153,
            ⟨1170573,341000000,191471,645359550,242472394,249787793,133098000,
                63498126868,1129910976,1215666927,378475063⟩,
            [(43344,5),(43819,5),(44767,5),(46723,5),(51057,5),(62470,5),(82439,14)]⟩,
         ⟨556277701,13620,14564,340500343,1079406,940786,985040,
            ⟨1091411,343000000,176157,652951950,245100306,252454947,133870000,
                68506895698,1159997636,1248526901,381408198⟩,
            [(43502,5),(44245,5),(45725,5),(48822,5),(56046,5),(82176,10),(82564,62)]⟩,
         ⟨562536935,13745,14815,343629960,879961,772759,759390,
            ⟨889748,349000000,143168,675995550,238450452,253069026,136186000,
                86260380934,1085368356,1256217432,390344697⟩,
            [(43359,5),(43570,5),(43964,5),(44708,5),(46142,5),(48659,5),(53332,10),
                (67420,10),(82815,15)]⟩,
         ⟨568796168,13995,15065,349889194,737496,644848,644807,
            ⟨745698,354000000,118206,695503800,241356476,256062536,138116000,
                104841837743,1117372188,1294390939,397951519⟩,
            [(44115,5),(45020,5),(46452,6),(49219,6),(55004,10),(72710,10),(83065,20)]⟩,
         ⟨575055402,14245,15316,356148427,616086,536245,545625,
            ⟨622938,359000000,97271,715289550,244280099,259073649,140046000,
                127780047560,1150522167,1333959247,405706579⟩,
            [(44824,6),(46497,6),(49204,10),(55385,11),(73287,11),(83316,20)]⟩,
         ⟨587573870,14496,15816,362407661,425744,366981,344802,
            ⟨430479,369000000,65208,755693550,235646500,265148679,143906000,
                191397115309,1055357854,1417509839,421673023⟩,
            [(45133,6),(46432,6),(48652,11),(52410,11),(60222,12),(82968,16),(83816,39)]⟩,
         ⟨612610805,14997,16818,374926129,188938,161285,127511,
            ⟨191039,390000000,27543,844155000,216646660,275033417,152012000,
                463573480964,872739213,1564786006,457277390⟩,
            [(45991,6),(47346,11),(48778,12),(50180,12),(51823,16),(54603,17),(59875,17),
                (71430,20),(84818,21)]⟩,
         ⟨637647741,15998,17000,399963064,79345,66896,55745,
            ⟨80227,411000000,10999,937511550,225590388,285099052,160118000,
                1179127936620,954391597,1730491422,495888046⟩,
            [(50217,12),(55287,17),(63074,26),(81135,27),(85000,35)]⟩]⟩

private theorem riskStrip33_ok :
        stripTest (refined 125000000 427300000) lateBook 47500000 riskStrip33 = true := by
    decide +kernel

private def riskStrip34 : Strip :=
    ⟨220615718,13796,17000,
        ⟨212647741,60250000,229895000,0,0,⟨0,18391600,0,0,0,17701⟩,
            []⟩,545047741,
        [⟨551333239,13796,14048,332400000,1236573,1080539,1053122,
            ⟨1250326,339000000,204070,637811550,235628978,250223995,132326000,
                58881703594,1055172950,1220981273,375564485⟩,
            [(43573,99),(44129,99),(45270,99),(47719,99),(53538,99),(73117,100),
                (82048,103)]⟩,
         ⟨554475988,13796,14174,332400000,1118707,981185,1012203,
            ⟨1131149,342000000,184309,649150200,243203248,250560553,133484000,
                65951320871,1138199226,1225097506,379938800⟩,
            [(43371,47),(43515,47),(43793,47),(44336,47),(45415,47),(47640,47),(52605,47),
                (66672,49),(82174,52)]⟩,
         ⟨556047363,13796,14236,333860270,1080135,943588,1012616,
            ⟨1092148,343000000,176757,652951950,248207619,251909943,133870000,
                68506895698,1196608251,1241740889,381408198⟩,
            [(43471,5),(43805,5),(44448,5),(45713,5),(48302,5),(54074,5),(71758,10),
                (82236,19)]⟩,
         ⟨557618738,13796,14299,335431645,1010913,889912,943568,
            ⟨1022156,345000000,166269,660588750,247202492,250897340,134642000,
                73943582762,1184641062,1229230431,384364064⟩,
            [(43492,5),(43862,5),(44568,5),(45944,5),(48740,5),(54938,5),(74586,10),
                (82299,20)]⟩,
         ⟨560761487,13796,14425,337003020,941608,822267,863384,
            ⟨952080,347000000,152790,668269950,246199404,253601552,135414000,
                79847167983,1172817469,1262924960,387342838⟩,
            [(43490,5),(43852,5),(44533,5),(45841,5),(48278,5),(52481,5),(64548,10),
                (82425,15)]⟩,
         ⟨563904236,13796,14551,340145769,849367,744395,779922,
            ⟨858813,350000000,137589,679875000,246533245,253940374,136572000,
                89672568397,1176739358,1267211285,391854339⟩,
            [(43674,5),(44298,5),(45320,5),(46962,5),(49574,6),(55720,10),(75766,10),
                (82551,20)]⟩,
         ⟨570189735,13796,14802,343288518,711309,620504,624135,
            ⟨719220,355000000,113475,699438750,242207438,257001753,138502000,
                109049554496,1126921172,1306605349,399490581⟩,
            [(43611,5),(44055,5),(44669,5),(45492,5),(46702,6),(48979,6),(53687,10),
                (66670,10),(82802,15)]⟩,
         ⟨582760732,13982,15305,349574017,493983,426650,396396,
            ⟨499477,365000000,76408,739398750,233670692,263179538,142362000,
                162617758558,1034710655,1389870097,415212396⟩,
            [(43829,5),(44210,5),(44616,5),(45035,5),(45492,6),(46066,6),(46764,6),
                (48076,11),(50717,11),(56454,11),(68353,15),(83305,15)]⟩,
         ⟨595331729,14485,15808,362145014,338563,289268,278784,
            ⟨342328,375000000,50757,780468750,239563096,269430693,146222000,
                245206915549,1097512074,1479526105,431552938⟩,
            [(45730,6),(47767,11),(50620,12),(56180,15),(69468,16),(83808,20)]⟩,
         ⟨620473723,14988,16814,374716011,147732,124740,101415,
            ⟨149375,396000000,21044,870328800,220518917,279655911,154328000,
                602268227931,907196756,1638815980,467991525⟩,
            [(46835,11),(49075,12),(51060,16),(53266,17),(56869,21),(64849,21),(79378,22),
                (84814,30)]⟩,
         ⟨645615718,15994,17000,399858005,60976,50744,43568,
            ⟨61654,417000000,8245,965083950,229778636,290071564,162434000,
                1553482412367,995212763,1818715618,507506839⟩,
            [(51533,17),(58718,22),(70078,31),(85000,31)]⟩]⟩

private theorem riskStrip34_ok :
        stripTest (refined 125000000 427300000) lateBook 47500000 riskStrip34 = true := by
    decide +kernel

private def riskStrip35 : Strip :=
    ⟨228583694,13995,17000,
        ⟨220615718,60250000,225810425,0,0,⟨0,18064834,0,0,0,17857⟩,
            []⟩,557990718,
        [⟨563965279,13995,14234,337375000,849219,743809,740054,
            ⟨858664,350000000,137466,679875000,240093771,254085331,136572000,
                89672568397,1103351778,1269049528,391854339⟩,
            [(43814,99),(44381,99),(45399,99),(47248,99),(49835,99),(56144,100),
                (77514,100),(82234,107)]⟩,
         ⟨569939840,13995,14473,337375000,711855,622555,626606,
            ⟨719772,355000000,113901,699438750,242349008,256405199,138502000,
                109049554496,1128517684,1298833946,399490581⟩,
            [(43600,5),(43746,5),(43948,5),(44225,5),(44600,5),(45099,5),(45745,5),
                (46550,5),(47819,6),(50358,10),(56364,10),(74362,10),
                (82473,20)]⟩,
         ⟨581888962,13995,14951,341356146,511873,440805,415980,
            ⟨517566,364000000,79053,735352800,235382259,263489579,141976000,
                156169648598,1052572847,1394185951,413612766⟩,
            [(43696,5),(43920,5),(44165,5),(44429,5),(44707,5),(44994,5),(45282,5),
                (45565,5),(45836,5),(46089,5),(46386,6),(46753,10),(47355,11),
                (48520,11),(50849,11),(55823,11),(65342,14),(82951,15)]⟩,
         ⟨605787206,14132,15907,353305268,239279,204169,163350,
            ⟨241940,384000000,35237,818380800,217338230,273002085,149696000,
                358247076948,878795734,1533320672,446808543⟩,
            [(44321,5),(44869,5),(45356,6),(45775,6),(46122,6),(46399,6),(46681,11),
                (46983,11),(47299,11),(47622,11),(47942,11),(48250,11),
                (48539,11),(48802,11),(49036,11),(49240,11),(49413,11),
                (49558,11),(49678,11),(49775,11),(49854,11),(49917,11),
                (49967,11),(50015,12),(50065,12),(50117,12),(50171,12),
                (50227,12),(50284,12),(50357,16),(50483,16),(50701,16),
                (51078,16),(51730,16),(52905,16),(55074,16),(59179,16),
                (67113,16),(83907,20)]⟩,
         ⟨629685450,15088,16863,377203512,106378,89712,75511,
            ⟨107561,404000000,14925,905848800,225985325,282683269,157416000,
                859115101246,958168296,1689187421,482668550⟩,
            [(48527,12),(51806,16),(55523,21),(61157,22),(73982,25),(84863,26)]⟩,
         ⟨653583694,16044,17000,401101756,44971,37394,33115,
            ⟨45471,424000000,6006,997756800,234801100,292533133,165136000,
                2153786871725,1046473466,1864040116,521406614⟩,
            [(53091,17),(62530,26),(78307,35),(85000,35)]⟩]⟩

private theorem riskStrip35_ok :
        stripTest (refined 125000000 427300000) lateBook 47500000 riskStrip35 = true := by
    decide +kernel

private def riskStrip36 : Strip :=
    ⟨236551671,14198,17000,
        ⟨228583694,60250000,221833350,0,0,⟨0,17746668,0,0,0,18016⟩,
            []⟩,571033694,
        [⟨582348441,14198,14651,342450000,494735,429118,404498,
            ⟨500237,365000000,76906,739398750,235596852,262183914,142362000,
                162617758558,1054834020,1376100875,415212396⟩,
            [(43946,5),(44207,5),(44477,5),(44749,5),(45018,5),(45278,5),(45523,5),
                (45749,5),(45953,5),(46134,5),(46292,5),(46442,10),(46670,10),
                (47015,10),(47529,10),(48430,11),(50170,11),(53689,11),
                (61094,11),(82105,15),(82651,34)]⟩,
         ⟨593663188,14198,15104,345796770,352437,302760,294933,
            ⟨356356,374000000,53270,776311800,240920355,267798135,145836000,
                235222742905,1112509704,1455568080,429890355⟩,
            [(45118,5),(46367,6),(48001,11),(49939,11),(53068,15),(60472,15),(78674,16),
                (83104,25)]⟩,
         ⟨616292682,14284,16009,357111517,167391,142500,118663,
            ⟨169252,393000000,24197,857191950,223474719,276720902,153170000,
                528125744293,934411927,1591415589,462603441⟩,
            [(45996,6),(47946,11),(49470,11),(50827,16),(52344,16),(54357,16),(57186,20),
                (62778,20),(75061,21),(84009,24)]⟩,
         ⟨661551671,15189,17000,379741011,32970,27386,17139,
            ⟨33336,431000000,4349,1030973550,190550248,295005106,167838000,
                3002349439125,672278485,1910692931,535687081⟩,
            [(49474,12),(52722,17),(55648,21),(58496,21),(60978,22),(63191,26),(65233,26),
                (66911,26),(68170,31),(69455,31),(70688,31),(71798,31),
                (72740,31),(73499,31),(74402,35),(75583,35),(77077,35),
                (78881,35),(81943,38),(85000,38)]⟩]⟩

private theorem riskStrip36_ok :
        stripTest (refined 125000000 427300000) lateBook 47500000 riskStrip36 = true := by
    decide +kernel

private def riskStrip37 : Strip :=
    ⟨252487624,14405,17000,
        ⟨236551671,60250000,217960925,0,0,⟨0,17436874,0,0,0,18180⟩,
            []⟩,584176671,
        [⟨595840540,14405,14872,347625000,326846,281141,272268,
            ⟨330481,376000000,49295,784636800,240523272,268230740,146608000,
                255643247311,1108100876,1461878580,433221952⟩,
            [(44576,5),(45118,5),(45533,5),(45836,5),(46050,5),(46198,5),(46299,5),
                (46367,5),(46412,5),(46453,10),(46495,10),(46537,10),
                (46580,10),(46623,10),(46666,10),(46709,10),(46752,10),
                (46794,10),(46836,10),(46877,10),(46917,10),(46956,10),
                (46994,10),(47031,10),(47067,10),(47101,10),(47134,10),
                (47165,10),(47195,10),(47229,11),(47269,11),(47315,11),
                (47369,11),(47432,11),(47505,11),(47589,11),(47685,11),
                (47794,11),(47916,11),(48052,11),(48203,11),(48367,11),
                (48544,11),(48732,11),(48928,11),(49130,11),(49334,11),
                (49536,11),(49733,11),(49921,11),(50098,11),(50262,11),
                (50411,11),(50598,15),(50951,15),(51638,15),(52995,15),
                (55751,15),(61625,15),(74230,16),(82872,20)]⟩,
         ⟨607504409,14405,15339,347625000,229455,194599,196135,
            ⟨232007,385000000,33493,822648750,246718220,274770577,150082000,
                373867855494,1178918046,1560678523,448536557⟩,
            [(45902,5),(47786,11),(49415,11),(50728,16),(52767,16),(56035,16),(61148,19),
                (74457,20),(83339,21)]⟩,
         ⟨630832147,14405,16272,355016785,102047,86048,73264,
            ⟨103181,405000000,14291,910338750,227594598,283050881,157802000,
                898568020148,973712579,1695408505,484535251⟩,
            [(47278,11),(49715,11),(51615,16),(53374,16),(55137,16),(57211,21),(60006,21),
                (63465,25),(70308,25),(84272,26)]⟩,
         ⟨654159885,15133,17000,378344523,43199,36141,32004,
            ⟨43679,425000000,5801,1002468750,235136144,291454104,165522000,
                2257701202410,1049985493,1844034709,523423133⟩,
            [(51632,16),(58983,21),(67120,26),(80692,35),(85000,35)]⟩,
         ⟨677487624,16066,17000,401672261,17407,14419,13293,
            ⟨17600,445000000,2240,1099038750,242800610,299980249,173242000,
                5930135890681,1133625618,2008157023,565432083⟩,
            [(59113,22),(74414,35),(85000,44)]⟩]⟩

private theorem riskStrip37_ok :
        stripTest (refined 125000000 427300000) lateBook 47500000 riskStrip37 = true := by
    decide +kernel

private theorem riskBand5 (s : State q (refined 125000000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 47500000 60250000 :=
    band_ok s
        (joinZ
            (joinZ
                (joinZ
                    (strip_ok (t := riskStrip28) v s riskStrip28_ok)
                    (strip_ok (t := riskStrip29) v s riskStrip29_ok))
                (joinZ
                    (strip_ok (t := riskStrip30) v s riskStrip30_ok)
                    (joinZ
                        (strip_ok (t := riskStrip31) v s riskStrip31_ok)
                        (strip_ok (t := riskStrip32) v s riskStrip32_ok))))
            (joinZ
                (joinZ
                    (strip_ok (t := riskStrip33) v s riskStrip33_ok)
                    (strip_ok (t := riskStrip34) v s riskStrip34_ok))
                (joinZ
                    (strip_ok (t := riskStrip35) v s riskStrip35_ok)
                    (joinZ
                        (strip_ok (t := riskStrip36) v s riskStrip36_ok)
                        (strip_ok (t := riskStrip37) v s riskStrip37_ok)))))
        (by decide +kernel)

private def riskStrip38 : Strip :=
    ⟨178535711,14858,17000,
        ⟨125000000,73000000,320112350,0,0,⟨0,25608988,0,0,0,17804⟩,
            []⟩,537500000,
        [⟨570517855,14858,17000,358964289,427353,447677,278010,
            ⟨432106,362000000,81910,727294200,170941388,241312312,141204000,
                144078300803,552572180,1116878820,410431969⟩,
            [(47107,6),(53114,11),(68802,11),(85000,16)]⟩,
         ⟨603535711,15679,17000,391982144,152248,156811,106327,
            ⟨153941,389000000,27191,839831550,182865461,255441921,151626000,
                443958197144,622550529,1286382631,455515702⟩,
            [(50800,17),(64379,17),(85000,22)]⟩]⟩

private theorem riskStrip38_ok :
        stripTest (refined 125000000 427300000) lateBook 60250000 riskStrip38 = true := by
    decide +kernel

private theorem riskBand6 (s : State q (refined 125000000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 60250000 73000000 :=
    band_ok s
        (strip_ok (t := riskStrip38) v s riskStrip38_ok)
        (by decide +kernel)

private theorem riskBan (s : State q (refined 125000000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 22000000 73000000 :=
    (joinH
        (joinH (riskBand0 s v) (joinH (riskBand1 s v) (riskBand2 s v)))
        (joinH
            (joinH (riskBand3 s v) (riskBand4 s v))
            (joinH (riskBand5 s v) (riskBand6 s v))))

private def lowStrip0 : Strip :=
    ⟨250000000,12000,13495,
        ⟨237025842,14200000,541700000,509550000,509550000,⟨575000,6,0,37476170,20382,31149⟩,
            [⟨137500000,28663061,19290000,false⟩]⟩,
        537500000,
        [⟨562437500,12000,13495,287500000,20064593,4813706,3425527,
            ⟨20287758,304000000,886418,512908800,302598488,370684175,118816000,
                16886304475,2061429733,4072498354,328103854⟩,
            [(66459,0),(81495,14)]⟩,
         ⟨587375000,12497,13495,312437500,10791687,2513385,1946157,
            ⟨10911715,324000000,443861,582616800,315531050,384983468,126536000,
                33905692047,2346032040,4698529499,354436848⟩,
            [(42347,5),(43278,5),(45940,5),(54728,5),(81495,9)]⟩]⟩

private theorem lowStrip0_ok :
        stripTest (refined 125000000 250000000) lateBook 11600000 lowStrip0 = true := by
    decide +kernel

private theorem lowBand0 (s : State q (refined 125000000 250000000) Z H)
        (v : ReadyBook q lateBook) : Banned H 11600000 14200000 :=
    band_ok s
        (strip_ok (t := lowStrip0) v s lowStrip0_ok)
        (by decide +kernel)

private def lowStrip1 : Strip :=
    ⟨236446455,12542,13489,
        ⟨222892911,16800000,530525000,482900000,482900000,⟨625000,6,0,36405745,19316,30136⟩,
            [⟨137500000,26044667,16690000,false⟩]⟩,
        537500000,
        [⟨573671455,12542,13489,301053545,10621545,2957266,1765170,
            ⟨10739681,318000000,534615,561238200,267400388,362791806,124220000,
                27379564317,1449790100,3763438248,346322419⟩,
            [(53722,1),(81489,9)]⟩]⟩

private theorem lowStrip1_ok :
        stripTest (refined 125000000 250000000) lateBook 14200000 lowStrip1 = true := by
    decide +kernel

private def lowStrip2 : Strip :=
    ⟨250000000,12000,13913,
        ⟨236446455,16800000,529125000,496450000,496450000,⟨600000,17553,0,36355048,19858,30622⟩,
            [⟨137500000,26581659,16690000,false⟩]⟩,
        537500000,
        [⟨567662500,12000,13749,287500000,12414459,3470849,2296155,
            ⟨12552536,313000000,633851,543727950,279721388,359934089,122290000,
                22981611756,1639889378,3657412014,339702484⟩,
            [(54905,1),(81749,4)]⟩,
         ⟨582743750,12706,13913,317662500,8222932,2288922,2101357,
            ⟨8314390,326000000,407623,589831800,324124240,365841311,127308000,
                36442399102,2556546457,3879972311,357183690⟩,
            [(45825,1),(58246,4),(81913,10)]⟩,
         ⟨590284375,13309,13913,332743750,6751256,1861239,2038053,
            ⟨6826345,332000000,327381,611743200,348941977,370245042,129624000,
                45369810066,3276692984,4054653879,365552602⟩,
            [(44998,5),(50597,5),(73231,5),(81913,19)]⟩,
         ⟨594054687,13611,13913,340284375,6106546,1675216,2004343,
            ⟨6174465,335000000,292861,622848750,361694123,372456787,130782000,
                50698808398,3722353529,4145331566,369810306⟩,
            [(44631,5),(48108,5),(58212,5),(81913,10)]⟩,
         ⟨597825000,13762,13913,344054687,5516872,1505889,1823190,
            ⟨5578232,338000000,261663,634054200,363880216,374675120,131940000,
                56710359843,3804623613,4238316368,374117600⟩,
            [(43687,5),(44525,5),(46253,5),(50192,5),(61930,5),(81913,11)]⟩]⟩

private theorem lowStrip2_ok :
        stripTest (refined 125000000 250000000) lateBook 14200000 lowStrip2 = true := by
    decide +kernel

private theorem lowBand1 (s : State q (refined 125000000 250000000) Z H)
        (v : ReadyBook q lateBook) : Banned H 14200000 16800000 :=
    band_ok s
        (joinZ
            (strip_ok (t := lowStrip1) v s lowStrip1_ok)
            (strip_ok (t := lowStrip2) v s lowStrip2_ok))
        (by decide +kernel)

private def lowStrip3 : Strip :=
    ⟨220761748,13169,13864,
        ⟨191523497,22000000,516650000,431525000,431525000,⟨775000,6,0,34643358,17261,28326⟩,
            [⟨137500000,20684917,11490000,false⟩]⟩,
        537500000,
        [⟨567361748,13169,13864,316738252,7663202,2656216,1750265,
            ⟨7748434,320000000,485795,568320000,262549688,339592481,124992000,
                29388836968,1381143511,2984223913,349006375⟩,
            [(62397,4),(81864,11)]⟩]⟩

private theorem lowStrip3_ok :
        stripTest (refined 125000000 250000000) lateBook 16800000 lowStrip3 = true := by
    decide +kernel

private def lowStrip4 : Strip :=
    ⟨235380874,12584,14281,
        ⟨220761748,22000000,518825000,465775000,465775000,⟨725000,63682,0,34688582,18631,29583⟩,
            [⟨128125000,21859999,8930000,true⟩,⟨137500000,21843337,11490000,false⟩]⟩,
        537500000,
        [⟨564952937,12584,14268,302119126,8162312,2833505,1945314,
            ⟨8253096,318000000,520345,561238200,267400388,338470930,124220000,
                27379564317,1449790100,2950941309,346322419⟩,
            [(59133,1),(82268,10)]⟩,
         ⟨578679405,13182,14281,329572063,5731976,1961294,1843351,
            ⟨5795729,329000000,351936,600737550,308989527,345985920,128466000,
                40641528258,2197477645,3181249701,361343918⟩,
            [(52155,5),(82281,5)]⟩,
         ⟨592405874,13731,14281,343298531,3834698,1310011,1254211,
            ⟨3877348,341000000,229861,645359550,313527823,350787270,133098000,
                63498126868,2299503287,3337718892,378475063⟩,
            [(47927,5),(61314,5),(82281,11)]⟩]⟩

private theorem lowStrip4_ok :
        stripTest (refined 125000000 250000000) lateBook 16800000 lowStrip4 = true := by
    decide +kernel

private def lowStrip5 : Strip :=
    ⟨250000000,12000,14710,
        ⟨235380874,22000000,515575000,480400000,480400000,⟨725000,1193,0,34279008,19216,30038⟩,
            [⟨3125000,21859999,8930000,true⟩,⟨131250000,22246410,8930000,true⟩,
                ⟨137500000,22422547,11490000,false⟩]⟩,
        537500000,
        [⟨557562500,12000,13388,287500000,9833509,3435253,2670589,
            ⟨9942880,312000000,638910,540259200,282218888,334670225,121904000,
                22198104610,1681361341,2840889358,338393760⟩,
            [(59978,0),(81388,9)]⟩,
         ⟨577625000,12302,14190,307562500,5922207,2024398,1680568,
            ⟨5988075,328000000,363890,597091200,292479125,345835156,128080000,
                39186288690,1863033657,3176457135,359951819⟩,
            [(45319,1),(55876,4),(82190,9)]⟩,
         ⟨587656250,13105,14592,327625000,4393600,1505054,1534704,
            ⟨4442467,337000000,266128,630307950,321347168,348698484,131554000,
                54625150433,2486526079,3268724172,372676290⟩,
            [(44975,5),(50441,5),(67946,5),(82592,15)]⟩,
         ⟨597687500,13506,14710,337656250,3338216,1129765,1188466,
            ⟨3375344,345000000,196545,660588750,326795409,354372899,134642000,
                73943582762,2625756375,3459568593,384364064⟩,
            [(43512,5),(44436,5),(46193,5),(49825,5),(58442,5),(82710,10)]⟩,
         ⟨602703125,13907,14710,347687500,2900647,975560,1151202,
            ⟨2932908,349000000,168362,675995550,343242374,357227280,136186000,
                86260380934,3095157048,3559740708,390344697⟩,
            [(44421,5),(46154,5),(49272,5),(55169,5),(74106,10),(82710,20)]⟩,
         ⟨607718750,14108,14710,352703125,2515123,840519,1007152,
            ⟨2543097,353000000,143908,691579950,346051662,360093111,137730000,
                100807666302,3183341806,3663232731,396418387⟩,
            [(44212,5),(45138,5),(46586,5),(48928,5),(52818,5),(61490,11),(82710,15)]⟩,
         ⟨612734375,14308,14710,357718750,2103520,708268,842447,
            ⟨2126916,358000000,120331,711310200,346094971,360137291,139660000,
                122795074795,3184720778,3664851504,404143570⟩,
            [(43984,5),(44223,5),(44549,5),(44994,5),(45603,5),(46277,6),(47263,6),
                (48736,6),(51012,6),(55062,11),(65441,11),(82710,15)]⟩,
         ⟨617750000,14509,14710,362734375,1816039,607461,733727,
            ⟨1836237,362000000,102402,727294200,348915884,363014747,141204000,
                144078300803,3275838108,3771837855,410431969⟩,
            [(44266,6),(44605,6),(45053,6),(45647,6),(46438,6),(47498,6),(48930,6),
                (50887,6),(54001,11),(60631,11),(79201,15),(82710,30)]⟩]⟩

private theorem lowStrip5_ok :
        stripTest (refined 125000000 250000000) lateBook 16800000 lowStrip5 = true := by
    decide +kernel

private theorem lowBand2 (s : State q (refined 125000000 250000000) Z H)
        (v : ReadyBook q lateBook) : Banned H 16800000 22000000 :=
    band_ok s
        (joinZ
            (strip_ok (t := lowStrip3) v s lowStrip3_ok)
            (joinZ
                (strip_ok (t := lowStrip4) v s lowStrip4_ok)
                (strip_ok (t := lowStrip5) v s lowStrip5_ok)))
        (by decide +kernel)

private theorem lowBan (s : State q (refined 125000000 250000000) Z H)
        (v : ReadyBook q lateBook) : Banned H 11600000 22000000 :=
    (joinH (lowBand0 s v) (joinH (lowBand1 s v) (lowBand2 s v)))

private def highStrip0 : Strip :=
    ⟨427200188,14441,17000,
        ⟨418750000,362500,1080700,0,0,⟨0,86456,0,0,0,16793⟩,
            []⟩,767275000,
        [⟨809737594,14441,16140,348525000,28059772,107611,81424,
            ⟨28371862,418000000,13841,969718200,677061293,851693802,162820000,
                1627168891781,87184611117,499872430777,509469601⟩,
            [(58626,21),(78599,27),(84140,35)]⟩,
         ⟨852200188,15301,17000,382537406,4623504,17231,13798,
            ⟨4674928,457000000,2114,1159111950,690552147,866816697,177874000,
                10813324553088,99776868443,581483081773,592238951⟩,
            [(76266,36),(85000,44)]⟩]⟩

private theorem highStrip0_ok :
        stripTest (refined 418750000 427300000) lateBook 0 highStrip0 = true := by
    decide +kernel

private theorem highBand0 (s : State q (refined 418750000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 0 362500 :=
    band_ok s
        (strip_ok (t := highStrip0) v s highStrip0_ok)
        (by decide +kernel)

private def highStrip1 : Strip :=
    ⟨426138182,14491,17000,
        ⟨418750000,725000,2158625,0,0,⟨0,172690,0,0,0,16836⟩,
            []⟩,768525000,
        [⟨789178295,14491,15318,349775000,7802684,82012,97180,
            ⟨7889468,422000000,10837,988366200,666441645,748250447,164364000,
                1960739363711,78400582512,177668486316,517396853⟩,
            [(67588,26),(83318,30)]⟩,
         ⟨809831591,14521,16144,363040113,3440619,35085,43595,
            ⟨3478886,440000000,4526,1074480000,676686424,759103502,171312000,
                4638818167634,86858394861,198036216854,554623878⟩,
            [(71790,32),(84144,38)]⟩,
         ⟨851138182,15347,17000,383693409,540418,5387,4575,
            ⟨546428,478000000,664,1268086200,611122737,772738171,185980000,
                32153510263143,45089178688,226965180846,642245216⟩,
            [(74652,36),(85000,44)]⟩]⟩

private theorem highStrip1_ok :
        stripTest (refined 418750000 427300000) lateBook 362500 highStrip1 = true := by
    decide +kernel

private theorem highBand1 (s : State q (refined 418750000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 362500 725000 :=
    band_ok s
        (strip_ok (t := highStrip1) v s highStrip1_ok)
        (by decide +kernel)

private def highStrip2 : Strip :=
    ⟨425073524,14541,17000,
        ⟨418750000,1450000,4306225,0,0,⟨0,344498,0,0,0,16922⟩,
            []⟩,769775000,
        [⟨779812315,14541,14943,351025000,2711607,55106,82492,
            ⟨2741766,429000000,7380,1021427550,644508184,683034506,167066000,
                2728999691125,62959820137,92551011420,531567499⟩,
            [(60886,21),(72287,30),(81651,34),(82943,35)]⟩,
         ⟨789849631,14541,15344,354738791,1796907,36212,55004,
            ⟨1816892,438000000,4792,1064734200,648437906,687079804,170540000,
                4208059556700,65483222666,96371734431,550358667⟩,
            [(64645,22),(78253,35),(83344,39)]⟩,
         ⟨799886946,14591,15746,364776107,1179345,23562,36334,
            ⟨1192462,447000000,3082,1108939950,652379576,691137042,174014000,
                6547341756664,68115900085,100362168384,569814111⟩,
            [(69064,27),(83746,39)]⟩,
         ⟨809924262,14992,16147,374813422,766593,15180,23761,
            ⟨775119,456000000,1963,1154044800,656333186,695206227,177488000,
                10279047792983,70862881785,104530320466,589957315⟩,
            [(73502,32),(84147,42)]⟩,
         ⟨850073524,15394,17000,384850738,118495,2304,2009,
            ⟨119812,493000000,285,1348921950,557447483,707633334,191770000,
                72159513134084,26361107872,118362061830,680528830⟩,
            [(72732,32),(84307,44),(85000,44)]⟩]⟩

private theorem highStrip2_ok :
        stripTest (refined 418750000 427300000) lateBook 725000 highStrip2 = true := by
    decide +kernel

private theorem highBand2 (s : State q (refined 418750000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 725000 1450000 :=
    band_ok s
        (strip_ok (t := highStrip2) v s highStrip2_ok)
        (by decide +kernel)

private def highStrip3 : Strip :=
    ⟨422936166,14641,17000,
        ⟨418750000,1812500,5375950,0,0,⟨0,430076,0,0,0,16965⟩,
            []⟩,772275000,
        [⟨777003822,14641,14831,353525000,1362536,39553,67078,
            ⟨1377690,435000000,5321,1050198750,631337063,649164710,169382000,
                3638775152823,55190207508,65960891101,544022272⟩,
            [(63836,118),(76769,121),(82831,123)]⟩,
         ⟨781732645,14641,15020,354067656,1084058,31805,53311,
            ⟨1096115,440000000,4256,1074480000,630322248,648135664,171312000,
                4638818167634,54632961295,65285603658,554623878⟩,
            [(64149,56),(76286,61),(81054,63),(83020,64)]⟩,
         ⟨786461468,14641,15209,358796479,898740,26152,44387,
            ⟨908736,444000000,3480,1094104800,633051535,650903207,172856000,
                5644646808728,56144586061,67117645147,563253722⟩,
            [(65475,26),(78054,35),(82495,38),(83209,38)]⟩,
         ⟨791190291,14641,15398,363525302,743549,21457,36880,
            ⟨751819,448000000,2839,1113907200,635786718,653676646,174400000,
                6880777323266,57701437545,69005165722,572017844⟩,
            [(67730,27),(80722,35),(83398,39)]⟩,
         ⟨800647937,14730,15776,368254125,483854,13993,21654,
            ⟨489235,457000000,1832,1159111950,619841486,655421171,177874000,
                10813324553088,49196858377,70219539821,592238951⟩,
            [(68922,27),(81879,39),(83776,39)]⟩,
         ⟨810105583,15108,16155,377711771,326387,9279,14739,
            ⟨330017,465000000,1202,1200048750,625260434,660993142,180962000,
                16283415382433,51936366461,74243210121,610812591⟩,
            [(73176,32),(84155,42)]⟩,
         ⟨847936166,15486,17000,387169417,54102,1518,1398,
            ⟨54703,500000000,189,1387500000,533718373,671880645,194472000,
                106129455652847,20792630838,82782886672,699167392⟩,
            [(74535,36),(85000,44)]⟩]⟩

private theorem highStrip3_ok :
        stripTest (refined 418750000 427300000) lateBook 1450000 highStrip3 = true := by
    decide +kernel

private theorem highBand3 (s : State q (refined 418750000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 1450000 1812500 :=
    band_ok s
        (strip_ok (t := highStrip3) v s highStrip3_ok)
        (by decide +kernel)

private def highStrip4 : Strip :=
    ⟨421863426,14690,17000,
        ⟨418750000,2175000,6442975,0,0,⟨0,515438,0,0,0,17007⟩,
            []⟩,773500000,
        [⟨775792607,14690,14782,354750000,914927,32286,57140,
            ⟨925103,439000000,4354,1069601550,620990888,629532394,170926000,
                4417947088344,49765590298,54203140378,552487156⟩,
            [(65217,144),(77995,147),(82782,149)]⟩,
         ⟨776938910,14690,14828,354750000,873362,30777,56006,
            ⟨883075,440000000,4144,1074480000,625799546,630079452,171312000,
                4638818167634,52217117747,54500475550,554623878⟩,
            [(65716,140),(78359,141),(82828,143)]⟩,
         ⟨778085214,14690,14874,355075484,833582,29335,53563,
            ⟨842853,441000000,3945,1079369550,626344980,630626751,171698000,
                4871272168494,52502705801,54799573843,556768863⟩,
            [(65307,118),(77443,121),(81643,122),(82874,123)]⟩,
         ⟨779231517,14690,14920,356221788,795516,27957,51120,
            ⟨804364,442000000,3754,1084270200,626890655,631174284,172084000,
                5115942418868,52789983028,55100442519,558922144⟩,
            [(65374,106),(77391,112),(81406,115),(82597,116),(82920,116)]⟩,
         ⟨780377821,14690,14966,357368091,759096,26640,48852,
            ⟨767538,443000000,3573,1089181950,627436564,631722058,172470000,
                5373498190458,53078956344,55403096591,561083753⟩,
            [(65516,91),(77411,94),(81355,95),(82416,96),(82713,96),(82966,116)]⟩,
         ⟨781524124,14690,15011,358514395,724253,25383,46584,
            ⟨732308,444000000,3399,1094104800,627982714,632270066,172856000,
                5644646808728,53369640126,55707543427,563253722⟩,
            [(65709,76),(77669,80),(81433,80),(82382,81),(82634,81),(82699,81),(82716,81),
                (83011,96)]⟩,
         ⟨781810700,14690,15023,359660698,723517,25231,47456,
            ⟨731564,444000000,3378,1094104800,632270066,633344184,172856000,
                5644646808728,55707543427,56309133287,563253722⟩,
            [(66278,76),(78538,80),(82061,81),(82999,81),(83023,152)]⟩,
         ⟨782097276,14690,15034,359947274,692198,24468,45363,
            ⟨699896,445000000,3275,1099038750,629600035,630671883,173242000,
                5930135890681,54239816327,54824311568,565432083⟩,
            [(65999,58),(78006,63),(81576,63),(82514,64),(82749,64),(83034,96)]⟩,
         ⟨782670428,14690,15057,360233850,690925,24181,45188,
            ⟨698609,445000000,3234,1099038750,630671883,632818315,173242000,
                5930135890681,54824311568,56013798229,565432083⟩,
            [(66105,58),(78171,63),(81680,63),(82617,64),(82848,64),(83057,123)]⟩,
         ⟨783243579,14690,15080,360807002,660294,23308,43095,
            ⟨667638,446000000,3116,1103983800,629075723,631219436,173628000,
                6230755718640,53956174695,55125327088,567618868⟩,
            [(66322,58),(78567,63),(82049,64),(82946,64),(83080,143)]⟩,
         ⟨783816731,14690,15103,361380153,659049,23033,43095,
            ⟨666379,446000000,3076,1103983800,631219436,633366798,173628000,
                6230755718640,55125327088,56321868474,567618868⟩,
            [(66279,26),(78296,35),(81632,35),(82453,38),(82648,38),(82693,38),(82704,38),
                (83103,64)]⟩,
         ⟨784963035,14690,15149,361953305,628566,21937,40652,
            ⟨635557,447000000,2926,1108939950,629622583,633915523,174014000,
                6547341756664,54252047700,56631770123,569814111⟩,
            [(66469,27),(78613,35),(81884,38),(82696,38),(82881,38),(83149,96)]⟩,
         ⟨787255642,14690,15241,363099609,571553,19892,35985,
            ⟨577910,449000000,2646,1118885550,626434943,635013681,174786000,
                7231996423815,52549960062,57257103728,574230100⟩,
            [(66981,27),(79202,35),(82371,38),(83096,38),(83241,136)]⟩,
         ⟨791840856,14690,15424,365392216,471871,16330,28330,
            ⟨477119,453000000,2161,1138909950,620083930,637212848,176330000,
                8835335938030,49316277912,58530230844,583165013⟩,
            [(67842,27),(80071,35),(83220,39),(83424,124)]⟩,
         ⟨801011284,14799,15791,369977430,305908,10664,16596,
            ⟨309310,462000000,1396,1184614200,603812197,637854012,179804000,
                13954494302408,41910520332,58906711252,603780177⟩,
            [(69166,27),(81222,39),(83791,39)]⟩,
         ⟨810181713,15165,16158,379147858,205602,7084,11242,
            ⟨207888,470000000,918,1225995000,608105010,642265969,182892000,
                21107103205645,43748836026,61563834591,622715770⟩,
            [(73339,32),(84158,42)]⟩,
         ⟨846863426,15532,17000,388318287,36992,1237,1185,
            ⟨37403,503000000,154,1404199950,523701357,656243410,195630000,
                125418874189376,18810749292,70799292473,707310810⟩,
            [(75230,36),(85000,44)]⟩]⟩

private theorem highStrip4_ok :
        stripTest (refined 418750000 427300000) lateBook 1812500 highStrip4 = true := by
    decide +kernel

private theorem highBand4 (s : State q (refined 418750000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 1812500 2175000 :=
    band_ok s
        (strip_ok (t := highStrip4) v s highStrip4_ok)
        (by decide +kernel)

private def highStrip5 : Strip :=
    ⟨420787952,14739,17000,
        ⟨418750000,2356250,6975500,0,0,⟨0,558040,0,0,0,17029⟩,
            []⟩,774725000,
        [⟨776945717,14739,14828,355975000,664837,26327,46651,
            ⟨672231,443000000,3547,1089181950,610730190,618934568,172470000,
                5373498190458,44912529413,48752700332,561083753⟩,
            [(65895,145),(78131,147),(82352,149),(82828,149)]⟩,
         ⟨779166434,14739,14917,356157765,605301,23935,42508,
            ⟨612033,445000000,3216,1099038750,611543173,619752992,173242000,
                5930135890681,45279148900,49153341367,565432083⟩,
            [(65908,131),(77611,133),(81429,134),(82492,136),(82791,136),(82917,143)]⟩,
         ⟨779721613,14739,14939,358378482,578496,23078,41968,
            ⟨584930,446000000,3099,1103983800,616049294,618104139,173628000,
                6230755718640,47366150415,48349520149,567618868⟩,
            [(66575,119),(78622,122),(82107,123),(82939,123)]⟩,
         ⟨780276792,14739,14962,358933661,577461,22817,42148,
            ⟨583883,446000000,3062,1103983800,618104139,620162404,173628000,
                6230755718640,48349520149,49354993557,567618868⟩,
            [(66515,108),(78249,115),(81684,115),(82600,116),(82829,116),(82962,143)]⟩,
         ⟨780831971,14739,14984,359488840,551838,21998,40167,
            ⟨557975,447000000,2950,1108939950,616457482,618513006,174014000,
                6547341756664,47559888496,48547610068,569814111⟩,
            [(66739,108),(78636,115),(82022,116),(82913,116),(82984,149)]⟩,
         ⟨781387151,14739,15006,360044019,550836,21749,40347,
            ⟨556962,447000000,2915,1108939950,618513006,620571956,174014000,
                6547341756664,48547610068,49557542409,569814111⟩,
            [(66641,91),(78423,95),(81712,95),(82536,96),(82734,96),(82781,96),
                (83006,116)]⟩,
         ⟨781942330,14739,15028,360599199,526345,20966,38366,
            ⟨532199,448000000,2808,1113907200,616865809,618922013,174400000,
                6880777323266,47754485387,48746579814,572017844⟩,
            [(66857,91),(78785,95),(82017,96),(82831,96),(83028,123)]⟩,
         ⟨782497510,14739,15050,361154378,525376,20729,38365,
            ⟨531219,448000000,2774,1113907200,618922013,620981643,174400000,
                6880777323266,48746579814,49760989681,572017844⟩,
            [(66863,77),(78671,80),(81805,80),(82561,81),(82736,81),(82775,81),(83050,96)]⟩,
         ⟨783052689,14739,15073,361709558,501970,19981,36564,
            ⟨507553,449000000,2673,1118885550,617274270,619331155,174786000,
                7231996423815,47949942748,48946431105,574230100⟩,
            [(67160,77),(79037,80),(82107,81),(82844,81),(83073,116)]⟩,
         ⟨783330279,14739,15084,362264737,501520,19867,37105,
            ⟨507098,449000000,2657,1118885550,619331155,620360882,174786000,
                7231996423815,48946431105,49453049639,574230100⟩,
            [(67022,59),(78761,63),(81820,64),(82565,64),(82732,64),(82769,64),(83084,81)]⟩,
         ⟨783607869,14739,15095,362542327,501034,19753,37105,
            ⟨506606,449000000,2640,1118885550,620360882,621391465,174786000,
                7231996423815,49453049639,49965339614,574230100⟩,
            [(67179,59),(78945,63),(81985,64),(82709,64),(82868,64),(83095,116)]⟩,
         ⟨784718227,14739,15139,362819917,477763,18822,34493,
            ⟨483076,450000000,2513,1123875000,617682867,621801418,175172000,
                7601986757543,48146265587,50170594459,576450912⟩,
            [(67265,59),(79038,63),(82056,64),(82762,64),(82915,64),(83139,116)]⟩,
         ⟨785828586,14739,15184,363930275,455519,17932,32962,
            ⟨460585,451000000,2391,1128875550,618091596,622211511,175558000,
                7991792907979,48343456049,50376763008,578680312⟩,
            [(67474,27),(79132,35),(82000,38),(82650,38),(82787,38),(83184,64)]⟩,
         ⟨788049303,14739,15272,365040634,413942,16271,29224,
            ⟨418545,453000000,2164,1138909950,614800516,623032097,176330000,
                8835335938030,46778330273,50791848409,583165013⟩,
            [(67925,27),(79592,35),(82415,38),(83012,38),(83272,116)]⟩,
         ⟨792490738,14739,15450,367261351,341340,13376,22988,
            ⟨345136,457000000,1769,1159111950,608244708,624674896,177874000,
                10813324553088,43809994984,51633147896,592238951⟩,
            [(68694,27),(80288,35),(83210,39),(83450,117)]⟩,
         ⟨801373607,14868,15805,371702786,230786,8987,14173,
            ⟨233352,465000000,1177,1200048750,595238519,627966980,180962000,
                16283415382433,38466975627,53361243608,610812591⟩,
            [(69967,27),(81640,39),(83805,39)]⟩,
         ⟨810256476,15223,16161,380585655,154856,5992,9557,
            ⟨156578,473000000,777,1241695950,598452204,631267715,184050000,
                24695452778437,39723261468,55151947471,629968732⟩,
            [(74060,32),(84161,42)]⟩,
         ⟨845787952,15578,17000,389468524,29086,1094,1080,
            ⟨29409,505000000,137,1415388750,517157415,644557177,196402000,
                140266912974521,17619197194,62990673599,712792381⟩,
            [(76170,36),(85000,44)]⟩]⟩

private theorem highStrip5_ok :
        stripTest (refined 418750000 427300000) lateBook 2175000 highStrip5 = true := by
    decide +kernel

private theorem highBand5 (s : State q (refined 418750000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 2175000 2356250 :=
    band_ok s
        (strip_ok (t := highStrip5) v s highStrip5_ok)
        (by decide +kernel)

private def highStrip6 : Strip :=
    ⟨420249183,14764,17000,
        ⟨418750000,2446875,7241500,0,0,⟨0,579320,0,0,0,17039⟩,
            []⟩,775350000,
        [⟨777534349,14764,14852,356600000,569755,23830,42117,
            ⟨576092,445000000,3209,1099038750,605677730,613713968,173242000,
                5930135890681,42699713360,46272812580,565432083⟩,
            [(66416,145),(78355,147),(82183,149),(82852,149)]⟩,
         ⟨778626523,14764,14896,357285166,543590,22726,41202,
            ⟨549635,446000000,3056,1103983800,610028387,614054242,173628000,
                6230755718640,44598435384,46430535123,567618868⟩,
            [(66994,140),(78968,142),(82620,143),(82896,143)]⟩,
         ⟨779718698,14764,14939,358377340,518565,21671,39279,
            ⟨524332,447000000,2911,1108939950,610367637,614394613,174014000,
                6547341756664,44749992509,46588840459,569814111⟩,
            [(66984,131),(78868,134),(82282,136),(82939,136)]⟩,
         ⟨780810872,14764,14983,359469515,494634,20662,37539,
            ⟨500135,448000000,2772,1113907200,610706986,614735075,174400000,
                6880777323266,44902109118,46747728080,572017844⟩,
            [(67012,119),(78850,122),(82074,123),(82897,123),(82983,149)]⟩,
         ⟨781356959,14764,15005,360561689,493619,20427,38089,
            ⟨499109,448000000,2738,1113907200,614735075,616754085,174400000,
                6880777323266,46747728080,47701161959,572017844⟩,
            [(67218,108),(78941,115),(82096,116),(82879,116),(83005,143)]⟩,
         ⟨781630003,14764,15016,361107776,472190,19809,36257,
            ⟨477441,449000000,2655,1118885550,613059373,614067090,174786000,
                7231996423815,45970902286,46436500901,574230100⟩,
            [(67517,109),(79328,115),(82453,116),(83016,116)]⟩,
         ⟨781903047,14764,15027,361380820,471753,19698,36624,
            ⟨476999,449000000,2639,1118885550,614067090,615075635,174786000,
                7231996423815,46436500901,46907203543,574230100⟩,
            [(67333,92),(78965,95),(81982,96),(82716,96),(82881,96),(83027,136)]⟩,
         ⟨782449134,14764,15048,361653864,470776,19474,36257,
            ⟨476012,449000000,2607,1118885550,615075635,617095204,174786000,
                7231996423815,46907203543,47864157532,574230100⟩,
            [(67466,92),(79122,95),(82116,96),(82830,96),(83048,123)]⟩,
         ⟨782995222,14764,15070,362199951,449877,18777,34609,
            ⟨454880,450000000,2512,1123875000,613399469,615416290,175172000,
                7601986757543,46127513649,47067267756,576450912⟩,
            [(67463,77),(78992,80),(81893,81),(82583,81),(82735,81),(82768,81),(82775,81),
                (83070,96)]⟩,
         ⟨783541309,14764,15092,362746039,448939,18563,34609,
            ⟨453932,450000000,2482,1123875000,615416290,617436417,175172000,
                7601986757543,47067267756,48027755210,576450912⟩,
            [(67748,77),(79341,80),(82206,81),(82860,81),(83092,116)]⟩,
         ⟨783814353,14764,15103,363292126,429370,17997,33327,
            ⟨434145,451000000,2406,1128875550,613739659,614747935,175558000,
                7991792907979,46284702056,46753740224,578680312⟩,
            [(68034,77),(79679,80),(82524,81),(83103,81)]⟩,
         ⟨784087397,14764,15114,363565170,428965,17896,33327,
            ⟨433736,451000000,2391,1128875550,614747935,615757038,175558000,
                7991792907979,46753740224,47227922087,578680312⟩,
            [(67762,59),(79246,63),(82107,64),(82756,64),(82893,64),(83114,116)]⟩,
         ⟨785179571,14764,15158,363838214,408978,17055,31130,
            ⟨413526,452000000,2276,1133887200,612065318,616097878,175944000,
                8402519728905,45516190022,47389168377,580918335⟩,
            [(67839,59),(79307,63),(82157,64),(82793,64),(82925,64),(83158,116)]⟩,
         ⟨786271746,14764,15201,364930388,389876,16251,29757,
            ⟨394212,453000000,2166,1138909950,612405135,616438815,176330000,
                8835335938030,45671124872,47551011320,583165013⟩,
            [(68025,27),(79389,35),(82112,38),(82702,38),(82822,38),(83201,64)]⟩,
         ⟨788456096,14764,15289,366022563,354183,14751,26323,
            ⟨358122,455000000,1961,1148988750,609062382,617120973,177102000,
                9772253832952,44169686470,47876493236,587684469⟩,
            [(68441,27),(79823,35),(82495,38),(83040,38),(83289,116)]⟩,
         ⟨792824795,14764,15463,368206913,291890,12135,20715,
            ⟨295136,459000000,1605,1169279550,602404322,618486416,178646000,
                11970617775974,41324606738,48534702975,596828729⟩,
            [(69162,27),(80505,35),(83253,39),(83463,124)]⟩,
         ⟨801562193,14903,15813,372575612,197134,8165,12761,
            ⟨199326,467000000,1069,1210393950,589197974,621221829,181734000,
                18058186517748,36212148168,49880652261,615546313⟩,
            [(70372,27),(81937,39),(83813,39)]⟩,
         ⟨810299591,15252,16162,381313010,138236,5599,9053,
            ⟨139773,474000000,726,1246951800,595498297,627690653,184436000,
                26028123555580,38567034276,53213995621,632405111⟩,
            [(74455,32),(84162,42)]⟩,
         ⟨845249183,15602,17000,390050408,25954,1033,1018,
            ⟨26242,506000000,129,1420999800,513920239,638749546,196788000,
                148362355401265,17057965806,59436610050,715549076⟩,
            [(76620,36),(85000,44)]⟩]⟩

private theorem highStrip6_ok :
        stripTest (refined 418750000 427300000) lateBook 2356250 highStrip6 = true := by
    decide +kernel

private theorem highBand6 (s : State q (refined 418750000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 2356250 2446875 :=
    band_ok s
        (strip_ok (t := highStrip6) v s highStrip6_ok)
        (by decide +kernel)

private def highStrip7 : Strip :=
    ⟨419979539,14776,17000,
        ⟨418750000,2537500,7507350,0,0,⟨0,600588,0,0,0,17050⟩,
            []⟩,775650000,
        [⟨777816548,14776,14863,356900000,521853,22534,40017,
            ⟨527657,446000000,3034,1103983800,603113630,611067330,173628000,
                6230755718640,41618767499,45064203047,567618868⟩,
            [(66604,145),(78381,147),(81957,149),(82863,149)]⟩,
         ⟨778899822,14776,14906,357837009,497845,21492,39140,
            ⟨503382,447000000,2890,1108939950,607389716,611374080,174014000,
                6547341756664,43437019758,45202649724,569814111⟩,
            [(67171,140),(79011,142),(82451,143),(82906,143)]⟩,
         ⟨779983096,14776,14950,358920283,474886,20496,37294,
            ⟨480167,448000000,2752,1113907200,607695542,611680907,174400000,
                6880777323266,43570064797,45341556651,572017844⟩,
            [(67159,131),(78919,134),(82162,136),(82950,136)]⟩,
         ⟨781066370,14776,14993,360003557,452933,19543,35632,
            ⟨457970,449000000,2621,1118885550,608001445,611987812,174786000,
                7231996423815,43703550998,45480925912,574230100⟩,
            [(67185,119),(78897,122),(81990,123),(82755,123),(82929,123),(82993,149)]⟩,
         ⟨782149644,14776,15036,361086831,431943,18632,34063,
            ⟨436747,450000000,2496,1123875000,608307425,612294793,175172000,
                7601986757543,43837479916,45620758232,576450912⟩,
            [(67389,109),(78935,115),(81968,116),(82699,116),(82862,116),(83036,136)]⟩,
         ⟨782691281,14776,15058,362170105,431004,18420,34524,
            ⟨435797,450000000,2466,1123875000,612294793,614293361,175172000,
                7601986757543,45620758232,46541692200,576450912⟩,
            [(67685,92),(79190,95),(82076,96),(82744,96),(82888,96),(83058,136)]⟩,
         ⟨782962099,14776,15069,362711742,412286,17862,33232,
            ⟨416871,451000000,2390,1128875550,610606038,611603536,175558000,
                7991792907979,44856804208,45306489003,578680312⟩,
            [(67977,92),(79543,95),(82410,96),(83048,96),(83069,152)]⟩,
         ⟨783232918,14776,15080,362982560,411879,17762,33232,
            ⟨416460,451000000,2376,1128875550,611603536,612601851,175558000,
                7991792907979,45306489003,45761055707,578680312⟩,
            [(67837,77),(79269,80),(82058,81),(82689,81),(82822,81),(83080,116)]⟩,
         ⟨783774555,14776,15101,363253379,410978,17560,32863,
            ⟨415549,451000000,2347,1128875550,612601851,614600920,175558000,
                7991792907979,45761055707,46685055714,578680312⟩,
            [(67957,77),(79409,80),(82181,81),(82797,81),(82925,81),(83101,136)]⟩,
         ⟨784045373,14776,15112,363795016,393090,17026,31386,
            ⟨397462,452000000,2276,1133887200,610912673,611910421,175944000,
                8402519728905,44994561969,45445741385,580918335⟩,
            [(68234,77),(79739,80),(82495,81),(83086,81),(83112,152)]⟩,
         ⟨784316192,14776,15123,364065834,392701,16931,31386,
            ⟨397068,452000000,2262,1133887200,611910421,612908986,175944000,
                8402519728905,45445741385,45901819983,580918335⟩,
            [(67974,59),(79328,63),(82102,64),(82713,64),(82839,64),(83123,96)]⟩,
         ⟨785399466,14776,15166,364336653,374373,16136,29540,
            ⟨378536,453000000,2153,1138909950,609225826,613216198,176330000,
                8835335938030,44241938202,46043052713,583165013⟩,
            [(68049,59),(79391,63),(82155,64),(82755,64),(82877,64),(83166,96)]⟩,
         ⟨786482740,14776,15210,365419927,356857,15377,28155,
            ⟨360826,454000000,2049,1143943800,609532114,613523487,176716000,
                9291477931446,44377653684,46184755557,585420380⟩,
            [(68224,27),(79473,35),(82109,38),(82679,38),(82792,38),(82814,38),(83210,64)]⟩,
         ⟨788649288,14776,15296,366503201,324133,13959,24970,
            ⟨327738,456000000,1856,1154044800,606164570,614138296,177488000,
                10279047792983,42908099486,46469578251,589957315⟩,
            [(68630,27),(79902,35),(82481,38),(83006,38),(83296,97)]⟩,
         ⟨792982384,14776,15470,368669749,267039,11487,19616,
            ⟨270009,460000000,1519,1174380000,599457468,615368838,179032000,
                12597011818829,40124598986,47044938694,599136940⟩,
            [(69331,27),(80575,35),(83250,39),(83470,124)]⟩,
         ⟨801648576,14920,15816,373002845,180238,7734,12104,
            ⟨182242,468000000,1013,1215583200,586155203,617833617,182120000,
                19020010870493,35126890114,48218900817,617926913⟩,
            [(70595,32),(82061,39),(83816,39)]⟩,
         ⟨810314769,15266,16163,381669037,126327,5308,8562,
            ⟨127732,475000000,688,1252218750,592181072,624019769,184822000,
                27435756067881,37308665820,51295990813,634850912⟩,
            [(74585,32),(84163,42)]⟩,
         ⟨844979539,15613,17000,390335230,23679,983,969,
            ⟨23942,507000000,123,1426621950,510599163,633977437,197174000,
                156942442327297,16500761598,56666843974,718316433⟩,
            [(76781,36),(85000,44)]⟩]⟩

private theorem highStrip7_ok :
        stripTest (refined 418750000 427300000) lateBook 2446875 highStrip7 = true := by
    decide +kernel

private theorem highBand7 (s : State q (refined 418750000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 2446875 2537500 :=
    band_ok s
        (strip_ok (t := highStrip7) v s highStrip7_ok)
        (by decide +kernel)

private def highStrip8 : Strip :=
    ⟨419709722,14788,17000,
        ⟨418750000,2718750,8038525,0,0,⟨0,643082,0,0,0,17071⟩,
            []⟩,775950000,
        [⟨777024370,14788,14831,357200000,469766,21519,38720,
            ⟨474990,447000000,2901,1108939950,600554969,604484271,174014000,
                6547341756664,40567392249,42193138681,569814111⟩,
            [(67277,150),(79370,151),(82831,152)]⟩,
         ⟨778098741,14788,14874,357314648,448121,20526,36951,
            ⟨453105,448000000,2763,1113907200,600826551,604756743,174400000,
                6880777323266,40677715726,42308259935,572017844⟩,
            [(67171,145),(79078,148),(82432,149),(82874,149)]⟩,
         ⟨779173111,14788,14917,358389019,427425,19576,35276,
            ⟨432178,449000000,2632,1118885550,601098197,605029272,174786000,
                7231996423815,40788365333,42423719472,574230100⟩,
            [(67201,140),(78835,142),(82110,143),(82917,143)]⟩,
         ⟨780247482,14788,14960,359463389,407637,18668,33601,
            ⟨412170,450000000,2507,1123875000,601369901,605301867,175172000,
                7601986757543,40899339645,42539522175,576450912⟩,
            [(67193,131),(78763,134),(81901,136),(82666,136),(82837,136),(82960,143)]⟩,
         ⟨780516074,14788,14971,360537760,407247,18565,34252,
            ⟨411776,450000000,2492,1123875000,605301867,606286858,175172000,
                7601986757543,42539522175,42960603039,576450912⟩,
            [(67288,120),(78890,122),(81915,122),(82610,123),(82762,123),(82795,123),
                (82971,136)]⟩,
         ⟨780784667,14788,14982,360806352,406831,18461,34252,
            ⟨411355,450000000,2477,1123875000,606286858,607272653,175172000,
                7601986757543,42960603039,43386200830,576450912⟩,
            [(67442,120),(79078,122),(82059,123),(82749,123),(82897,123),(82982,149)]⟩,
         ⟨781321852,14788,15003,361074945,388719,17800,32391,
            ⟨393042,451000000,2387,1128875550,603606493,605574519,175558000,
                7991792907979,41824397325,42655665294,578680312⟩,
            [(67566,120),(79207,122),(82189,123),(82867,123),(83003,143)]⟩,
         ⟨781456148,14788,15009,361612130,388536,17751,32763,
            ⟨392857,451000000,2380,1128875550,605574519,606067025,175558000,
                7991792907979,42655665294,42866265188,578680312⟩,
            [(67523,109),(78962,115),(81928,116),(82612,116),(82758,116),(82789,116),
                (83009,123)]⟩,
         ⟨781590444,14788,15014,361746426,388347,17701,33508,
            ⟨392666,451000000,2373,1128875550,606067025,606559732,175558000,
                7991792907979,42866265188,43077991444,578680312⟩,
            [(67597,109),(79056,115),(82012,116),(82686,116),(82829,116),(83014,123)]⟩,
         ⟨781859037,14788,15025,361880722,387948,17603,32391,
            ⟨392262,451000000,2359,1128875550,606559732,607545749,175558000,
                7991792907979,43077991444,43504848747,578680312⟩,
            [(67661,109),(79133,115),(82077,116),(82742,116),(82882,116),(83025,136)]⟩,
         ⟨782396223,14788,15046,362149315,370636,16970,30901,
            ⟨374758,452000000,2273,1133887200,603878763,605847237,175944000,
                8402519728905,41938427777,42772153741,580918335⟩,
            [(67779,109),(79260,115),(82194,116),(82858,116),(83046,123)]⟩,
         ⟨782530519,14788,15052,362686501,370461,16923,31274,
            ⟨374581,452000000,2266,1133887200,605847237,606339854,175944000,
                8402519728905,42772153741,42983376474,580918335⟩,
            [(67770,92),(79147,95),(81977,96),(82629,96),(82765,96),(82792,96),
                (83052,116)]⟩,
         ⟨782664815,14788,15057,362820797,370280,16876,31274,
            ⟨374398,452000000,2260,1133887200,606339854,606832671,175944000,
                8402519728905,42983376474,43195728685,580918335⟩,
            [(67841,92),(79235,95),(82060,96),(82701,96),(82833,96),(83057,116)]⟩,
         ⟨782933408,14788,15068,362955093,369898,16782,31274,
            ⟨374012,452000000,2246,1133887200,606832671,607818909,175944000,
                8402519728905,43195728685,43623849048,580918335⟩,
            [(67902,92),(79307,95),(82127,96),(82757,96),(82885,96),(83068,123)]⟩,
         ⟨783202001,14788,15079,363223686,369491,16687,31274,
            ⟨373600,452000000,2233,1133887200,607818909,608805949,175944000,
                8402519728905,43623849048,44056565919,580918335⟩,
            [(68038,92),(79474,95),(82283,96),(82892,96),(83079,123)]⟩,
         ⟨783336297,14788,15084,363492279,369277,16639,31274,
            ⟨373384,452000000,2226,1133887200,608805949,609299767,175944000,
                8402519728905,44056565919,44274663231,580918335⟩,
            [(68182,92),(79650,95),(82447,96),(83035,96),(83084,152)]⟩,
         ⟨783470594,14788,15089,363626575,353353,16177,29784,
            ⟨357283,453000000,2164,1138909950,605627484,606120015,176330000,
                8835335938030,42678263851,42888986041,583165013⟩,
            [(67971,77),(79291,80),(82009,81),(82627,81),(82759,81),(82786,81),(82792,81),
                (83089,96)]⟩,
         ⟨784007779,14788,15111,363760872,352648,15997,29598,
            ⟨356570,453000000,2139,1138909950,606120015,608092132,176330000,
                8835335938030,42888986041,43743202414,583165013⟩,
            [(68011,77),(79332,80),(82043,81),(82654,81),(82783,81),(82810,81),(82816,81),
                (83111,96)]⟩,
         ⟨784276372,14788,15122,364298057,352259,15907,29784,
            ⟨356176,453000000,2126,1138909950,608092132,609079393,176330000,
                8835335938030,43743202414,44177200815,583165013⟩,
            [(68291,77),(79677,80),(82374,81),(82960,81),(83122,136)]⟩,
         ⟨784410668,14788,15127,364566650,352055,15861,29784,
            ⟨355970,453000000,2119,1138909950,609079393,609573322,176330000,
                8835335938030,44177200815,44395944596,583165013⟩,
            [(68428,77),(79843,80),(82531,81),(83099,81),(83127,152)]⟩,
         ⟨784544965,14788,15132,364700946,351844,15815,29784,
            ⟨355757,453000000,2113,1138909950,609573322,610067455,176330000,
                8835335938030,44395944596,44615862505,583165013⟩,
            [(68114,59),(79377,63),(82078,64),(82677,64),(82801,64),(83132,81)]⟩,
         ⟨785082150,14788,15154,364835243,336164,15248,28109,
            ⟨339902,454000000,2036,1143943800,606392856,608365415,176716000,
                9291477931446,43006164562,43862908643,585420380⟩,
            [(68147,59),(79401,63),(82090,64),(82681,64),(82803,64),(82828,64),(83154,81)]⟩,
         ⟨785619335,14788,15175,365372428,335394,15074,28295,
            ⟨339124,454000000,2011,1143943800,608365415,610341178,176716000,
                9291477931446,43862908643,44738153675,585420380⟩,
            [(68410,59),(79720,63),(82393,64),(82960,64),(83175,123)]⟩,
         ⟨785887927,14788,15186,365909613,320745,14614,26806,
            ⟨324312,455000000,1949,1148988750,606665753,607651853,177102000,
                9772253832952,43123687380,43551033629,587684469⟩,
            [(68672,59),(80028,63),(82681,64),(83186,64)]⟩,
         ⟨786156520,14788,15197,366178205,320412,14532,26806,
            ⟨323975,455000000,1938,1148988750,607651853,608638757,177102000,
                9772253832952,43551033629,43982968407,587684469⟩,
            [(68464,27),(79671,35),(82237,38),(82777,38),(82884,38),(83197,81)]⟩,
         ⟨786693706,14788,15218,366446798,319676,14366,26992,
            ⟨323231,455000000,1914,1148988750,608638757,610614967,177102000,
                9772253832952,43982968407,44860809651,587684469⟩,
            [(68572,27),(79795,35),(82353,38),(82882,38),(83218,81)]⟩,
         ⟨788842447,14788,15304,366983984,290315,13043,23641,
            ⟨293543,457000000,1734,1159111950,603273566,611162724,177874000,
                10813324553088,41685384148,45107212104,592238951⟩,
            [(68686,27),(79868,35),(82385,38),(82893,38),(82990,38),(83304,82)]⟩,
         ⟨793139930,14788,15476,369132725,239099,10737,18545,
            ⟨241758,461000000,1420,1179491550,596517719,612258979,179418000,
                13257655094662,38962205919,45604422539,601454078⟩,
            [(69381,27),(80552,35),(83168,39),(83476,82)]⟩,
         ⟨801734895,14937,15820,373430208,161276,7233,11436,
            ⟨163069,469000000,947,1220783550,583120153,614454433,182506000,
                20035288196702,34076787611,46616718241,620316720⟩,
            [(70673,32),(82065,39),(83820,39)]⟩,
         ⟨810329861,15281,16164,382025173,107976,4836,7678,
            ⟨109176,477000000,627,1262785950,585262774,616653820,185594000,
                30493670230434,34814802213,47653358358,639770928⟩,
            [(74590,32),(84164,42)]⟩,
         ⟨844709722,15624,17000,390620139,21124,922,910,
            ⟨21358,508000000,115,1432255200,507288564,629222575,197560000,
                166037161664420,15963431055,54035468624,721094493⟩,
            [(76832,36),(85000,44)]⟩]⟩

private theorem highStrip8_ok :
        stripTest (refined 418750000 427300000) lateBook 2537500 highStrip8 = true := by
    decide +kernel

private theorem highBand8 (s : State q (refined 418750000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 2537500 2718750 :=
    band_ok s
        (strip_ok (t := highStrip8) v s highStrip8_ok)
        (by decide +kernel)

private def highStrip9 : Strip :=
    ⟨419169566,14813,17000,
        ⟨418750000,2900000,8569050,0,0,⟨0,685524,0,0,0,17092⟩,
            []⟩,776575000,
        [⟨777631165,14813,14856,357825000,397260,19307,34937,
            ⟨401678,449000000,2601,1118885550,595544863,599391357,174786000,
                7231996423815,38584997583,40098080979,574230100⟩,
            [(67685,150),(79543,151),(82856,152)]⟩,
         ⟨778687330,14813,14898,358461599,378896,18419,33233,
            ⟨383110,450000000,2478,1123875000,595749101,599596254,175172000,
                7601986757543,38663883341,40180324973,576450912⟩,
            [(67592,146),(79305,148),(82484,149),(82898,149)]⟩,
         ⟨779743495,14813,14940,359517764,361340,17569,31718,
            ⟨365358,451000000,2361,1128875550,595953374,599801185,175558000,
                7991792907979,38742943937,40262751344,578680312⟩,
            [(67614,140),(79106,142),(82186,143),(82940,143)]⟩,
         ⟨780799660,14813,14982,360573929,344557,16757,30203,
            ⟨348389,452000000,2249,1133887200,596157682,600006152,175944000,
                8402519728905,38822179786,40345361333,580918335⟩,
            [(67698,132),(79083,134),(81989,136),(82687,136),(82842,136),(82982,143)]⟩,
         ⟨781063701,14813,14993,361630094,344204,16665,30677,
            ⟨348032,452000000,2236,1133887200,600006152,600970203,175944000,
                8402519728905,40345361333,40736192069,580918335⟩,
            [(68310,132),(79861,134),(82734,136),(82993,136)]⟩,
         ⟨781327742,14813,15004,361894135,343828,16572,31055,
            ⟨347652,452000000,2223,1133887200,600970203,601935028,175944000,
                8402519728905,40736192069,41131127187,580918335⟩,
            [(67971,120),(79388,122),(82169,123),(82804,123),(82940,123),(83004,149)]⟩,
         ⟨781855825,14813,15025,362158176,328515,15980,29162,
            ⟨332168,453000000,2142,1138909950,598285040,600211153,176330000,
                8835335938030,39656913945,40428154561,583165013⟩,
            [(68086,120),(79508,122),(82270,123),(82890,123),(83025,143)]⟩,
         ⟨782119866,14813,15035,362686259,328179,15892,29540,
            ⟨331829,453000000,2130,1138909950,600211153,601175369,176330000,
                8835335938030,40428154561,40819854679,583165013⟩,
            [(68030,109),(79281,115),(82024,116),(82649,116),(82782,116),(82810,116),
                (82815,116),(83035,123)]⟩,
         ⟨782383907,14813,15046,362950300,327822,15804,29540,
            ⟨331468,453000000,2117,1138909950,601175369,602140358,176330000,
                8835335938030,40819854679,41215668495,583165013⟩,
            [(68166,109),(79449,115),(82184,116),(82795,116),(82923,116),(83046,143)]⟩,
         ⟨782911990,14813,15067,363214341,313183,15237,27836,
            ⟨316666,454000000,2040,1143943800,598489747,600416190,176716000,
                9291477931446,39738177572,40511132275,585420380⟩,
            [(68274,109),(79566,115),(82285,116),(82882,116),(83067,123)]⟩,
         ⟨783044010,14813,15072,363742424,313027,15196,28026,
            ⟨316508,454000000,2034,1143943800,600416190,600898281,176716000,
                9291477931446,40511132275,40706904318,585420380⟩,
            [(68562,109),(79926,115),(82632,116),(83072,116)]⟩,
         ⟨783176031,14813,15078,363874444,312864,15154,28025,
            ⟨316343,454000000,2028,1143943800,600898281,601380570,176716000,
                9291477931446,40706904318,40903703429,585420380⟩,
            [(68324,92),(79542,95),(82172,96),(82745,96),(82862,96),(83078,123)]⟩,
         ⟨783440072,14813,15088,364006465,312524,15070,28025,
            ⟨315999,454000000,2016,1143943800,601380570,602345724,176716000,
                9291477931446,40903703429,41300398438,585420380⟩,
            [(68382,92),(79610,95),(82235,96),(82803,96),(82918,96),(83088,136)]⟩,
         ⟨783968155,14813,15109,364270506,298533,14527,26700,
            ⟨301853,455000000,1943,1148988750,598694489,600621261,177102000,
                9772253832952,39819621658,40594294100,587684469⟩,
            [(68484,92),(79720,95),(82331,96),(82886,96),(83109,116)]⟩,
         ⟨784496237,14813,15130,364798589,297905,14368,26511,
            ⟨301218,455000000,1920,1148988750,600621261,602551125,177102000,
                9772253832952,40594294100,41385317051,587684469⟩,
            [(68477,77),(79633,80),(82171,81),(82710,81),(82818,81),(82839,81),(83130,96)]⟩,
         ⟨785024320,14813,15151,365326671,284535,13849,25374,
            ⟨287699,456000000,1850,1154044800,598899267,600826368,177488000,
                10279047792983,39901247030,40677641285,589957315⟩,
            [(68715,77),(79911,80),(82433,81),(82952,81),(83151,123)]⟩,
         ⟨785552402,14813,15173,365854754,283936,13697,25374,
            ⟨287094,456000000,1828,1154044800,600826368,602756561,177488000,
                10279047792983,40677641285,41470424782,589957315⟩,
            [(68608,59),(79709,63),(82237,64),(82761,64),(82863,64),(83173,81)]⟩,
         ⟨786080485,14813,15194,366382836,283262,13542,25374,
            ⟨286412,456000000,1806,1154044800,602756561,604689853,177488000,
                10279047792983,41470424782,42279969403,589957315⟩,
            [(68852,59),(80003,63),(82519,64),(83024,64),(83194,136)]⟩,
         ⟨786608567,14813,15215,366910919,270592,13056,24049,
            ⟨273601,457000000,1740,1159111950,601031510,602962032,177874000,
                10813324553088,40761173863,41555722079,592238951⟩,
            [(68761,27),(79792,35),(82222,38),(82714,38),(82808,38),(82826,38),(83215,64)]⟩,
         ⟨787136650,14813,15236,367439001,269950,12908,24238,
            ⟨272952,457000000,1720,1159111950,602962032,604895653,177874000,
                10813324553088,41555722079,42367071177,592238951⟩,
            [(68996,27),(80073,35),(82494,38),(82970,38),(83236,97)]⟩,
         ⟨789248980,14813,15320,367967084,245088,11724,21208,
            ⟨247813,459000000,1558,1169279550,597588819,605307358,178646000,
                11970617775974,39381773088,42541858084,596828729⟩,
            [(69101,27),(80144,35),(82534,38),(83006,39),(83320,82)]⟩,
         ⟨793473641,14813,15489,370079414,201740,9657,16687,
            ⟨203983,463000000,1277,1189747950,590733104,606131193,180190000,
                14689590718968,36772340557,42893780440,606115273⟩,
            [(69756,27),(80799,35),(83343,39),(83489,137)]⟩,
         ⟨801922962,14972,15827,374304075,135928,6516,10261,
            ⟨137439,471000000,853,1231217550,577140333,607780538,183278000,
                22238724778603,32098786872,43607113352,625124098⟩,
            [(71177,32),(82404,39),(83827,39)]⟩,
         ⟨810372283,15310,16165,382753396,95107,4482,7243,
            ⟨96164,478000000,581,1268086200,582339774,613115907,185980000,
                32153510263143,33811894446,45996898823,642245216⟩,
            [(75026,36),(84165,42)]⟩,
         ⟨844169566,15648,17000,391202717,18595,863,866,
            ⟨18801,509000000,108,1437899550,504080154,623479441,197946000,
                175678413692215,15459387860,51019571669,723883297⟩,
            [(77167,36),(85000,44)]⟩]⟩

private theorem highStrip9_ok :
        stripTest (refined 418750000 427300000) lateBook 2718750 highStrip9 = true := by
    decide +kernel

private theorem highBand9 (s : State q (refined 418750000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 2718750 2900000 :=
    band_ok s
        (strip_ok (t := highStrip9) v s highStrip9_ok)
        (by decide +kernel)

private theorem highBan (s : State q (refined 418750000 427300000) Z H)
        (v : ReadyBook q lateBook) : Banned H 0 2900000 :=
    (joinH
        (joinH
            (joinH (highBand0 s v) (highBand1 s v))
            (joinH (highBand2 s v) (joinH (highBand3 s v) (highBand4 s v))))
        (joinH
            (joinH (highBand5 s v) (highBand6 s v))
            (joinH (highBand7 s v) (joinH (highBand8 s v) (highBand9 s v)))))

/-- Initial separation of the second exterior jump. -/
theorem initial (q : Slice) (f : Projection Level.second q none
        2.16 (21/8) (7/8) 0.47 0.42 0 (7/8)) : 79/16 < q.u-q.c := by
    by_contra! h
    obtain ⟨Z,H,s,x⟩ := rough_state f h
    exact iniBan s (earlyBook_ok f) x

private theorem offset (f : SecondProjection.Fine q) :
        q.u-q.b ∈ Icc (tick 125000000) (tick 427300000) := by
    have p := SecondProjection.price q f
    have len := (SecondProjection.length q f).2
    have d := SecondProjection.spacing q f
    unfold Slice.price at p
    norm_num [tick]
    constructor
    · linarith only [len,d]
    nlinarith only [p,f.eligible.risk_nn]

/-- Final conditional risk at the second jump. -/
theorem risk (q : Slice) (f : SecondProjection.Fine q) : q.h < 0.22 := by
    by_contra! h
    have p := SecondProjection.price q f
    unfold Slice.price at p
    apply riskBan (fine_state f (offset f)) (lateBook_ok f)
    norm_num [tick]
    constructor <;> linarith only [p,h,sq_nonneg (q.u-q.b)]

/-- Both strict outgoing displacement bounds at the second jump. -/
theorem outgoing (q : Slice) (f : SecondProjection.Fine q) :
        q.u-q.b ∈ Ioo (2.5:ℝ) 4.1875 := by
    have v := lateBook_ok f
    have z := offset f
    constructor
    · by_contra! h
      have r := risk q f
      have s := fine_state f ⟨z.1,show q.u-q.b ≤ tick 250000000 by
          norm_num [tick]; linarith only [h]⟩
      have u := z.1
      norm_num [tick] at u
      have p := s.paid (by linarith only [u])
      unfold Slice.price at p
      apply lowBan s v
      norm_num [tick]
      constructor <;> nlinarith only [r,u,h,p]
    by_contra! h
    have p := SecondProjection.price q f
    unfold Slice.price at p
    apply highBan (fine_state f ⟨show tick 418750000 ≤ q.u-q.b by
        norm_num [tick]; linarith only [h],z.2⟩) v
    norm_num [tick]
    constructor <;> nlinarith only [p,h,f.eligible.risk_nn]

end

end Witsenhausen.Anchor.Discharge.SecondProjectionRest
