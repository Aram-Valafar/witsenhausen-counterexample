import Discharge.Both
import Discharge.Fix
import Discharge.Afford
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series

/-! Tail induction. Gaussian pair bounds, slope allocations for the two reserve
budgets, and fixed-point certificates for both concentration passes. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory Real Set Filter

/-- Put t = w + a, where a is 0 or 1. Two exponential factors absorb
the distance x + d and the denominator 1 + 2t in the sensitivity bound. -/
private theorem density_transfer {w x a k : ℝ} (ha : a ≤ 1) (ht : 0 ≤ w+a)
        (hx : 0 ≤ x) (hu : x ≤ 2*(w+a)) (hk : exp (6*(a-1.8)) ≤ k)
        (d : ℝ) (hd : 6 ≤ d) :
        phi 1.8*phi (w+d) ≤ k*phi (w-x)*phi (d-1.8) ∧
        phi 1.8*((x+d)*phi (w+d)) ≤
            (6*k/(1+2*(w+a)))*phi (w-x)*phi (d-1.8) := by
    let t := w+a
    let b := 1.8-a
    let E := (x^2-2*w*x)/2 - (w+1.8)*d
    have id : phi 1.8*phi (w+d) = exp E * (phi (w-x)*phi (d-1.8)) := by
        rw [phi_shift 1.8 (d-1.8), phi_shift (w+d) (w-x)]
        rw [show E = ((d-1.8)^2-1.8^2)/2 + ((w-x)^2-(w+d)^2)/2 by unfold E; ring,
            exp_add]
        ring
    have bpos : 0.8 ≤ b := by unfold b; linarith
    have slack : E + (2*t + (2*t+b*(d-6))) ≤ 6*(a-1.8) := by
        unfold E t b
        nlinarith only [mul_nonneg ht (sub_nonneg.mpr hd),
            mul_le_mul_of_nonneg_left hu hx, mul_le_of_le_one_left hx ha, hu]
    have prod : exp E * exp (2*t + (2*t+b*(d-6))) ≤ k := by
        rw [← exp_add]
        exact (exp_le_exp.mpr slack).trans hk
    have p : 0 ≤ phi (w-x)*phi (d-1.8) :=
        mul_nonneg (phi_pos _).le (phi_pos _).le
    have db := mul_nonneg (show 0 ≤ b by linarith) (sub_nonneg.mpr hd)
    constructor
    · rw [id, mul_assoc k]
      apply mul_le_mul_of_nonneg_right _ p
      apply le_trans _ prod
      exact le_mul_of_one_le_right (exp_pos _).le (one_le_exp_iff.mpr (by
          change 0 ≤ t at ht
          linarith))
    have h₁ : 1+2*t ≤ exp (2*t) := by linarith only [add_one_le_exp (2*t)]
    have h₂ : x+d ≤ 6*exp (2*t+b*(d-6)) := by
        change x ≤ 2*t at hu
        linarith only [add_one_le_exp (2*t+b*(d-6)), hu, hx, hd,
            mul_le_mul_of_nonneg_right bpos (sub_nonneg.mpr hd)]
    rw [mul_left_comm, id, ← mul_assoc, mul_assoc (6*k/_)]
    apply mul_le_mul_of_nonneg_right _ p
    apply (le_div_iff₀ (by linarith : 0 < 1+2*(w+a))).mpr
    calc
        _ = 6 * (exp E * ((1+2*t) * ((x+d)/6))) := by unfold t; ring
        _ ≤ 6 * (exp E * (exp (2*t) * exp (2*t+b*(d-6)))) := by
            gcongr
            linarith
        _ ≤ 6*k := by rw [← exp_add]; gcongr

theorem pair_limits : ∀ r w x : ℝ, 0 ≤ r → r/2-1 ≤ w → x ∈ Icc 0 r →
        ∃ k v : ℝ, 0 ≤ k ∧ 0 ≤ v ∧ k ≤ 1 ∧
        0 ≤ 1-v*max (x-w) 0 ∧ Past.rate r w ≤ (1-k)*(1-v*max (x-w) 0) ∧
        ∀ d : ℝ, 6 ≤ d →
            phi 1.8*phi (w+d) ≤ k*phi (w-x)*phi (d-1.8) ∧
            phi 1.8*((x+d)*phi (w+d)) ≤ v*phi (w-x)*phi (d-1.8) := by
    rintro r w x hr hw ⟨hx, hu⟩
    unfold Past.rate
    rw [if_neg (not_lt.mpr hw)]
    split
    · have ht : 0 ≤ w+1 := by linarith
      have e : exp (6*((1:ℝ)-1.8)) ≤ 0.0083 := by exp_bound
      have m : max (x-w) 0 ≤ 1+2*(w+1) := max_le (by linarith) (by linarith)
      have h : 6*0.0083/(1+2*(w+1))*max (x-w) 0 ≤ 6*0.0083 := by
          rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
          gcongr
      exact ⟨_, _, by norm_num, by positivity, by norm_num, by linarith, by linarith,
          density_transfer le_rfl ht hx (by linarith) e⟩
    · have ht : 0 ≤ w+0 := by linarith
      have e : exp (6*((0:ℝ)-1.8)) ≤ 0.000021 := by exp_bound
      have m : max (x-w) 0 ≤ w+0 := max_le (by linarith) ht
      have h : 6*0.000021/(1+2*(w+0))*max (x-w) 0 ≤ 3*0.000021 := by
          rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
          linarith
      exact ⟨_, _, by norm_num, by positivity, by norm_num, by linarith, by linarith,
          density_transfer (by norm_num) ht hx (by linarith) e⟩

/-- After centering, the denominator contributes a hyperbolic cosine.
Its Gaussian majorant dilates the density by exactly the scale in K. -/
private theorem solo_density {s r : ℝ} (hs : s^2 = 1+r^2/4) (u : ℝ) :
        exp (-(r^2)/8) * phi (s*u) / 2 ≤
        phi (u+r/2)*phi (u+r/2-r)/(phi (u+r/2)+phi (u+r/2-r)) := by
    let w := u+r/2
    have ratio (v : ℝ) :
            exp (-(r^2)/8)*phi (s*u) / phi v =
            exp (-(r^2)/8 + (v^2-(s*u)^2)/2) := by
        rw [phi_shift (s*u) v, exp_add]
        have := (phi_pos v).ne'
        field_simp
    have h : exp (-(r^2)/8)*phi (s*u) / phi w +
            exp (-(r^2)/8)*phi (s*u) / phi (w-r) ≤ 2 := by
        rw [ratio, ratio, show -(r^2)/8 + (w^2-(s*u)^2)/2 =
                -((r*u/2)^2/2) + r*u/2 by unfold w; rw [mul_pow s, hs]; ring,
            show -(r^2)/8 + ((w-r)^2-(s*u)^2)/2 =
                -((r*u/2)^2/2) + -(r*u/2) by unfold w; rw [mul_pow s, hs]; ring,
            exp_add, exp_add, ← mul_add, exp_neg, inv_mul_le_iff₀ (exp_pos _)]
        have b := cosh_le_exp_half_sq (r*u/2)
        rw [cosh_eq] at b
        linarith
    have p := phi_pos w
    have q := phi_pos (w-r)
    field_simp at h
    rw [neg_div]
    rw [le_div_iff₀ (add_pos p q)]
    change _ * (phi w + phi (w-r)) ≤ phi w * phi (w-r)
    linarith only [h]

theorem pair_solo : ∀ r : ℝ, 0 ≤ r → ENNReal.ofReal (Past.K r) ≤
        ∫⁻ w, ENNReal.ofReal (Past.solo r w) := by
    intro r _
    let s := √(1+r^2/4)
    have hs : s^2 = 1+r^2/4 := sq_sqrt (by positivity)
    have h₁ : 1 ≤ s := Real.one_le_sqrt.mpr (by linarith [sq_nonneg r])
    have sp : 0 < s := by linarith
    let A := exp (-(r^2)/8) / 2 * (r*0.94)^2
    have ap : 0 ≤ A := by unfold A; positivity
    let f := (Ioi (-1:ℝ)).indicator phi
    have i : Integrable f := phi_integrable.indicator measurableSet_Ioi
    have pt (u : ℝ) : A*f (s*u) ≤ Past.solo r (u+r/2) := by
        have p := phi_pos (u+r/2)
        have q := phi_pos (u+r/2-r)
        by_cases h : s*u ∈ Ioi (-1:ℝ)
        · have hu : -1 < u := by
              by_contra! e
              linarith only [h.out, mul_le_mul_of_nonneg_left e sp.le, h₁]
          have b : (0.94:ℝ)^2 ≤ (Past.rate r (u+r/2))^2 := by
              unfold Past.rate
              rw [if_neg (by linarith)]
              split <;> norm_num
          unfold f A Past.solo
          rw [indicator_of_mem h, show exp (-(r^2)/8) / 2 * (r*0.94)^2 * phi (s*u) =
              exp (-(r^2)/8)*phi (s*u) / 2 * (r*0.94)^2 by ring, mul_pow r, mul_pow r]
          exact mul_le_mul (solo_density hs u) (mul_le_mul_of_nonneg_left b (sq_nonneg _))
              (by positivity) (by positivity)
        · unfold f Past.solo
          rw [indicator_of_notMem h, mul_zero]
          positivity
    have j := ((integrable_comp_mul_left_iff f sp.ne').mpr i).const_mul A
    rw [← lintegral_add_right_eq_self (μ := volume) _ (r/2)]
    refine le_trans ?_ (lintegral_mono fun u => ENNReal.ofReal_le_ofReal (pt u))
    apply le_trans _ (Excess.upper_integral j)
    apply ENNReal.ofReal_le_ofReal
    rw [integral_const_mul, Measure.integral_comp_mul_left f s, abs_of_pos (inv_pos.mpr sp),
        smul_eq_mul, integral_indicator measurableSet_Ioi]
    have tail : 0.84 ≤ Q (-1) := by
        linarith only [Q_add_Q_neg 1, Q_up7 (x := 1) zero_le_one, phi_zero_gt]
    change Past.K r ≤ A * (s⁻¹ * Q (-1))
    refine le_trans ?_ (mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left tail (inv_pos.mpr sp).le) ap)
    change 0.37*r^2*exp (-(r^2)/8) / s ≤ _
    unfold A
    rw [div_eq_mul_inv]
    linarith only [show 0 ≤ r^2*exp (-(r^2)/8)*s⁻¹ by positivity]

namespace TailHull

open Fix Excess

/-- Heights and prices are multiplied by 1600, the reciprocal of one
grid step in slope. The reserve parameter is (16-m)/400. -/
private def node (m H : ℤ) (j : ℕ) : Bool :=
    let q := 67108864*(j:ℤ)*j
    let t := 2147483648*(j:ℤ)
    let d := H - 4*m*q - 976*mulDn q (expDnN ((-q)/4))
    decide (2*expUpN (-((-d)/1280)) ≤ expDnN t + expDnN (-t))

private def fee (k : ℤ) :=
    mulUp (divUp (25*one) (39*one+k)) (expUpN (-((78*k+mulDn k k)/50)))

private def check (m : ℤ) : List (ℕ × ℤ) → ℕ → ℤ → ℤ → Bool
    | [], j, _, C => decide (4096 ≤ j ∧ 0 ≤ C)
    | (w,k) :: rest, j, H, C =>
        decide (0 ≤ k) &&
        (List.range w).all (fun i => node m (H+((i:ℤ)+1)*k) (j+i+1)) &&
        check m rest (j+w) (H+w*k) (C-w*fee k)

private theorem scale_mul (a b : ℤ) : val (a*b) = a*val b := by
    unfold val
    push_cast
    ring

private theorem node_sound {m H : ℤ} {j : ℕ} (h : node m H j = true) :
        val H/1600 ≤ debit (0.04-(m:ℝ)/400) (j/128) := by
    let q := 67108864*(j:ℤ)*j
    let t := 2147483648*(j:ℤ)
    let d := H - 4*m*q - 976*mulDn q (expDnN ((-q)/4))
    have hq : val q = ((j:ℝ)/128)^2 := by unfold q val; push_cast; ring
    have ht : val t = (j:ℝ)/128/4 := by unfold t val; push_cast; ring
    have c : val d/1280 ≤ logCost (j/128) := by
        rw [logCost, le_log_iff_exp_le (cosh_pos _), cosh_eq, ← ht]
        have b := le_val_ediv_up d (d := 1280) (by norm_num)
        push_cast at b
        have a := val_le (of_decide_eq_true h : 2*expUpN (-((-d)/1280)) ≤
            expDnN t + expDnN (-t))
        rw [scale_mul, val_add] at a
        push_cast at a
        have e := expDnN_le (-t)
        rw [val_neg] at e
        linarith only [a, e, expDnN_le t, (exp_le_exp.mpr b).trans (le_expUpN _)]
    have low : val ((-q)/4) ≤ -(((j:ℝ)/128)^2)/4 := by
        have b := val_ediv_le (-q) (d := 4) (by norm_num)
        rw [val_neg, hq] at b
        exact_mod_cast b
    have u := (mulDn_le q (expDnN ((-q)/4))).trans
        (mul_le_mul_of_nonneg_left ((expDnN_le _).trans (exp_le_exp.mpr low))
            (show 0 ≤ val q by rw [hq]; positivity))
    unfold d at c
    rw [val_sub, val_sub, scale_mul (4*m), scale_mul 976, hq] at c
    push_cast at c
    rw [hq] at u
    unfold debit Past.Q
    linarith only [c,u]

private theorem fee_sound {k : ℤ} (hk : 0 ≤ k) : charge (val k) ≤ val (fee k) := by
    have h := val_nonneg hk
    have f := le_divUp (25*one) (show 0 < 39*one+k by have := one_pos; positivity)
    rw [val_add, scale_mul, scale_mul, val_one] at f
    norm_num at f
    have b := val_ediv_le (78*k+mulDn k k) (d := 50) (by norm_num)
    rw [val_add, scale_mul] at b
    push_cast at b
    have e : -39*val k/25-val k^2/50 ≤ val (-((78*k+mulDn k k)/50)) := by
        rw [val_neg]
        linarith only [b, mulDn_le k k]
    exact (mul_le_mul f ((exp_le_exp.mpr e).trans (le_expUpN _)) (exp_pos _).le
        (le_trans (by positivity) f)).trans (le_mulUp _ _)

/-- A block of width w buys w/1600 of slope at a single knot. At a node
inside this block use only the required fraction. For later nodes consume
the whole block and pass its height to the remaining allocation. -/
private theorem check_sound {m : ℤ} {xs : List (ℕ × ℤ)} {n j : ℕ} {H C : ℤ}
        (size : xs.length ≤ n) (ok : check m xs j H C = true) :
        ∃ f : Hull n, (∀ i, 0 ≤ f.slope i) ∧ (∀ i, 0 ≤ f.knot i) ∧
        f.price ≤ val C/1600 ∧
        ∀ a : ℕ, j < a → a ≤ 4096 → ∃ u : Fin n → ℝ,
            (∀ i, u i ∈ Icc 0 (f.slope i)) ∧
            (∑ i, u i) = ((a:ℝ)-j)/1600 ∧
            val H/1600 + (∑ i, u i*f.knot i) ≤ debit (0.04-(m:ℝ)/400) (a/128) := by
    induction xs generalizing n j H C with
    | nil =>
        simp only [check, decide_eq_true_eq] at ok
        refine ⟨⟨fun _ => 0, fun _ => 0⟩, fun _ => le_rfl, fun _ => le_rfl, ?_, ?_⟩
        · simpa [Hull.price] using (div_nonneg (val_nonneg ok.2) (by norm_num : (0:ℝ) ≤ 1600))
        · intro a ha hb
          exact False.elim ((not_lt.mpr (hb.trans ok.1)) ha)
    | cons x xs ih =>
        obtain ⟨w,k⟩ := x
        cases n with
        | zero => simp at size
        | succ n =>
            simp only [List.length_cons, Nat.succ_le_succ_iff] at size
            simp only [check, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true,
                List.mem_range] at ok
            obtain ⟨⟨hk,steps⟩,tail⟩ := ok
            obtain ⟨f,fs,fk,fp,fn⟩ := ih size tail
            let g : Hull (n+1) := ⟨Fin.cons ((w:ℝ)/1600) f.slope, Fin.cons (val k) f.knot⟩
            refine ⟨g, Fin.cases (by simp [g]; positivity) (fun i => by simpa [g] using fs i),
                Fin.cases (by simpa [g] using val_nonneg hk)
                    (fun i => by simpa [g] using fk i), ?_, ?_⟩
            · rw [val_sub, scale_mul] at fp
              push_cast at fp
              unfold Hull.price at fp ⊢
              rw [Fin.sum_univ_succ]
              simp only [g, Fin.cons_zero, Fin.cons_succ]
              linarith only [fp, mul_le_mul_of_nonneg_left (fee_sound hk) (Nat.cast_nonneg w)]
            intro a ha hb
            by_cases small : a ≤ j+w
            · obtain ⟨i,rfl⟩ : ∃ i, a = j+i+1 := ⟨a-j-1, by omega⟩
              have step := node_sound (steps i (by omega))
              rw [val_add, scale_mul] at step
              push_cast at step
              let b := ((i:ℝ)+1)/1600
              refine ⟨Fin.cons b (fun _ => 0), ?_, ?_, ?_⟩
              · refine Fin.cases ?_ (fun l => by simpa [g] using fs l)
                simp only [Fin.cons_zero, g, mem_Icc, b]
                have hi : (i:ℝ)+1 ≤ w := by exact_mod_cast (by omega : i+1 ≤ w)
                exact ⟨by positivity, by gcongr⟩
              · rw [Fin.sum_univ_succ]
                simp [b]
                ring
              · rw [Fin.sum_univ_succ]
                simp [g,b]
                linarith only [step]
            · obtain ⟨u,hu,s,p⟩ := fn a (by omega) hb
              rw [val_add, scale_mul] at p
              push_cast at s p
              refine ⟨Fin.cons ((w:ℝ)/1600) u, Fin.cases (by simp [g]; positivity)
                  (fun i => by simpa [g] using hu i), ?_, ?_⟩
              · rw [Fin.sum_univ_succ]
                simp only [Fin.cons_zero, Fin.cons_succ, s]
                ring
              · rw [Fin.sum_univ_succ]
                simp only [g, Fin.cons_zero, Fin.cons_succ]
                linarith only [p]

private theorem finish {m C : ℤ} {xs : List (ℕ × ℤ)} {n : ℕ} {η cap : ℝ}
        (ok : check m xs 0 0 C = true) (size : xs.length ≤ n)
        (param : 0.04-(m:ℝ)/400 = η)
        (cost : val C/1600 + allowance + 0.0016/(0.04-η)*premium (threshold η) < cap) :
        ∃ f : Hull n, f.Check η cap := by
    obtain ⟨f,fs,fk,fp,fn⟩ := check_sound size ok
    refine ⟨f, fs, fk, ?_, ?_⟩
    · intro j
      rcases Nat.eq_zero_or_pos j.val with h|h
      · exact ⟨fun _ => 0, fun i => ⟨le_rfl, fs i⟩, by simp [h],
            by simp [h, debit, Past.Q, logCost]⟩
      obtain ⟨u,hu,s,p⟩ := fn j.val h (by omega)
      rw [param] at p
      refine ⟨u, hu, ?_, by simpa [val] using p⟩
      rw [s, Nat.cast_zero]
      ring
    · unfold Hull.total
      linarith only [fp,cost]

private def hinges16 : List (ℕ × ℤ) := [
    (1, 72475472485), (1, 217417702880), (1, 362322797178), (1, 507167839651),
    (1, 651928828780), (1, 796581782258), (1, 941102742460), (1, 1085467781918),
    (1, 1229653008785), (1, 1373634572285), (1, 1517388668155), (1, 1660891544073),
    (1, 1804119505070), (1, 1947048918928), (1, 2089656221557), (1, 2231917922357),
    (1, 2373810609551), (1, 2515310955511), (1, 2656395722037), (1, 2797041765636),
    (1, 2937226042755), (1, 3076925614991), (1, 3216117654282), (1, 3354779448048),
    (1, 3492888404308), (1, 3630422056776), (1, 3767358069892), (1, 3903674243848),
    (1, 4039348519547), (515, 4080343748598), (2, 4114217684793), (2, 4227896471739),
    (2, 4265270355703), (2, 4377063134205), (2, 4413792261826), (2, 4523643559341),
    (2, 4559711742392), (2, 4667574275548), (2, 4702967959510), (2, 4808802286100),
    (2, 4843510432016), (2, 4947284595742), (2, 4981298560140), (2, 5082987730013),
    (2, 5116301143599), (2, 5215887249805), (2, 5248495895460), (2, 5345967263512),
    (2, 5377868954175), (2, 5473219938947), (2, 5504414395915), (2, 5597645017107),
    (2, 5628133749207), (2, 5719249329695), (2, 5749035513798), (2, 5838046322169),
    (2, 5867134685437), (2, 5954055583947), (4, 5982452288214), (4, 6178841125378),
    (4, 6204854283269), (4, 6391792273388), (4, 6416513094148), (4, 6594287501209),
    (4, 6617768580140), (4, 6786717142195), (4, 6809015949479), (4, 6969516243501),
    (4, 6990693788939), (4, 7143153469526), (4, 7163273101375), (4, 7308121049588),
    (4, 7327247387935), (8, 7464925785045), (8, 7632106343663), (8, 7755581875728),
    (8, 7908290486808), (8, 8019954212767), (8, 8160004218180), (8, 8261780217884),
    (8, 8391118651413), (8, 8484616579350), (8, 8605046451290), (16, 8691703532330),
    (16, 8996711203468), (16, 9065949213094), (16, 9349507502065), (16, 9407559889521),
    (16, 9677543910550), (16, 9728604054581), (16, 9990127415792), (16, 10036949038018),
    (16, 10293123972592), (40, 10337384039721), (40, 11030728060855), (40, 11067527074764),
    (40, 11751378826124), (40, 11784454649170), (80, 12462733916978), (80, 13198182004513),
    (80, 13866199899706), (80, 14593830282069), (160, 15256276642023), (160, 17361701221103),
    (160, 18016513631806), (2196, 20115973402071)]

set_option maxRecDepth 12000 in
set_option maxHeartbeats 4000000 in
private theorem valid16 : check 16 hinges16 0 0 4117496887399 = true := by
    decide +kernel

private def hinges9 : List (ℕ × ℤ) := [
    (1, 70596424293), (1, 211780558304), (1, 352927556218), (1, 494014502307),
    (1, 635017395052), (1, 775912252146), (1, 916675115964), (1, 1057282059038),
    (1, 1197709189521), (1, 1337932656637), (1, 1477928656123), (1, 1617673435657),
    (1, 1757143300270), (1, 1896314617744), (1, 2035163823989), (1, 2173667428404),
    (1, 2311802019216), (1, 2449544268791), (1, 2586870938933), (1, 2723758886148),
    (1, 2860185066883), (552, 2985307127179), (2, 2994345471346), (2, 3082129456435),
    (2, 3110803395419), (2, 3196470680238), (2, 3224437420339), (2, 3307983809909),
    (2, 3335243530636), (2, 3416670404216), (2, 3443225042547), (2, 3522538992762),
    (2, 3548392124101), (2, 3625604600726), (2, 3650761321652), (2, 3725888281088),
    (4, 3750355094319), (4, 3919242193397), (4, 3941333038394), (4, 4100802054199),
    (4, 4121606821000), (4, 4271951936926), (4, 4291523907735), (4, 4433088405863),
    (4, 4451485563608), (4, 4584651296021), (4, 4601935005730), (4, 4727112745484),
    (4, 4743346569978), (4, 4860967275121), (4, 4876215925108), (8, 4986722928163),
    (8, 5119050707162), (8, 5215478051137), (8, 5333467460503), (8, 5418197682339),
    (8, 5523657505060), (8, 5598605232844), (8, 5693472072582), (8, 5760236794446),
    (8, 5846300841024), (16, 5906308492159), (16, 6116221955733), (16, 6159040765813),
    (16, 6347743358730), (16, 6379684800018), (16, 6554730405850), (16, 6580146616720),
    (16, 6746602007664), (16, 6767982406692), (16, 6929108564995), (40, 6947963588299),
    (40, 7365695957670), (40, 7377289220720), (40, 7785509011942), (40, 7793490742731),
    (80, 8196092742830), (80, 8605822061923), (80, 8998114315222), (80, 9400120381641),
    (160, 9786814698771), (160, 10965349057922), (160, 11344399624492), (2195, 12517015536556)]

set_option maxRecDepth 12000 in
set_option maxHeartbeats 4000000 in
private theorem valid9 : check 9 hinges9 0 0 8138704663834 = true := by
    decide +kernel

end TailHull

open TailHull Excess

theorem concentration_zero : ∃ f : Hull 3582, f.Check 0 (0.08*0.173^2) := by
    refine finish valid16 (by decide) (by norm_num) ?_
    unfold allowance premium threshold Fix.val
    have e : exp (-39*((0.04-0)*32*12.5)/25) ≤ 2e-11 := by exp_bound
    linarith only [e]

theorem concentration_reserve : ∃ f : Hull 3545, f.Check 0.0175 (0.035*0.365^2) := by
    refine finish valid9 (by decide) (by norm_num) ?_
    unfold allowance premium threshold Fix.val
    have e : exp (-39*((0.04-0.0175)*32*12.5)/25) ≤ 8e-7 := by exp_bound
    linarith only [e]

namespace TailPass

open Fix

private structure Plan where
    budget : ℤ
    h : ℕ
    e : ℤ

private def sqGrid (i : ℕ) : ℤ := 67108864*(i:ℤ)*i

private def ramp (i : ℕ) : ℤ := 8589934592*(i:ℤ)-190215511606

/-- Three integer Newton steps propose a square root. Each bin checks
the squared upper bound directly before using it in the denominator. -/
private def root (i : ℕ) : ℤ :=
    let q := (65536+(i+1)^2)*65536
    let improve (s : ℕ) := (s + q/s)/2
    16777216*((improve (improve (improve ((257+i)*256))) : ℤ)+1)

private def kernel (i : ℕ) : ℤ :=
    divDn (37*mulDn (sqGrid i) (expDnN ((-sqGrid (i+1))/8))) (root i)

private def scalar (i : ℕ) (t : ℤ) := 4*mulDn (ramp i) (ramp i)+20*t+40*(expDnN ((-t-1)/2)-one)

/-- J, K, and the budget are scaled by 100. Subtract one fixed-point unit
before division for the strict price inequality. -/
private def ceiling (p : Plan) (i : ℕ) : ℤ :=
    if i < 23 then 0 else (16*(scalar i (ramp i)+kernel i-p.budget-1))/((i:ℤ)+1)

private def below (p : Plan) (i : ℕ) : Bool :=
    decide (0 < root i ∧ 4*one+sqGrid (i+1) ≤ 4*mulDn (root i) (root i)) &&
    decide (i < p.h ∨ 25*((i:ℤ)+1)*one <
        624*(scalar i (-ramp i-1)+kernel i-p.budget))

private def probability (z : ℤ) : ℤ :=
    if 0 < z then expUpN (-((48*one+78*z+mulDn z z)/50)) else one

private def high (p : Plan) (i : ℕ) : ℤ :=
    let q := sqGrid (p.h+i)
    mulUp q (max (p.e*one-61*expDnN ((-q)/4)) 0)

private def low (p : Plan) (i : ℕ) : ℤ :=
    let q := sqGrid (p.h+i)
    mulDn q (max (p.e*one-61*expUpN (-(q/4))) 0)

private structure Bill where
    threshold : ℤ
    cost : ℤ
    valid : Bool

private def total (p : Plan) : ℕ → Bill
    | 0 => ⟨8246337208320, 0, true⟩
    | n+1 =>
        let b := total p n
        let i := 2047-n
        let z := min b.threshold (ceiling p i)
        ⟨z, b.cost + mulUp (high p (i+1) - low p i) (probability z), b.valid && below p i⟩

private def first : Plan := ⟨6899286748300,61,44⟩
private def second : Plan := ⟨3594927272605,48,48⟩

private theorem sqGrid_val (i : ℕ) : val (sqGrid i) = ((i:ℝ)/128)^2 := by
    unfold sqGrid val
    push_cast
    ring

private theorem ramp_bound (i : ℕ) :
        val (ramp i) ≤ (i:ℝ)/128-0.173 ∧ (i:ℝ)/128-0.173 ≤ val (ramp i+1) := by
    unfold val ramp
    push_cast
    constructor <;> linarith

private theorem scalar_le {i : ℕ} {t : ℤ} {x : ℝ} (l : val t ≤ x) (u : x ≤ val (t+1))
        (sq : val (ramp i) ^ 2 ≤ x^2) : val (scalar i t) ≤ 100*Past.J x := by
    have e : val ((-t-1)/2) ≤ -x/2 := by
        have a := val_ediv_le (-t-1) (d := 2) (by norm_num)
        rw [val_sub, val_neg] at a
        rw [val_add] at u
        push_cast at a
        linarith
    unfold scalar Past.J Past.remainder
    rw [val_add, val_add, scale_mul, scale_mul, scale_mul, val_sub, val_one]
    push_cast
    linarith only [l,sq,mulDn_le (ramp i) (ramp i), (expDnN_le _).trans (exp_le_exp.mpr e)]

private theorem kernel_le {i : ℕ} {x : ℝ} (hl : (i:ℝ)/128 ≤ |x|)
        (hu : |x| ≤ ((i:ℝ)+1)/128) (hp : 0 < root i)
        (hs : 4*one+sqGrid (i+1) ≤ 4*mulDn (root i) (root i)) :
        val (kernel i) ≤ 100*Past.K x := by
    let E := expDnN ((-sqGrid (i+1))/8)
    have a := val_ediv_le (-sqGrid (i+1)) (d := 8) (by norm_num)
    rw [val_neg, sqGrid_val] at a
    push_cast at a
    have e : val E ≤ exp (-(((i:ℝ)+1)/128)^2/8) := (expDnN_le _).trans (exp_le_exp.mpr a)
    have s := val_le hs
    rw [val_add, scale_mul, val_one, sqGrid_val, scale_mul] at s
    push_cast at s
    have up : 1+(((i:ℝ)+1)/128)^2/4 ≤ val (root i)^2 := by
        linarith only [s, mulDn_le (root i) (root i)]
    have p := val_pos hp
    have k := K_low (by positivity) ⟨hl,hu⟩ le_rfl
        (exp_pos (-(((i:ℝ)+1)/128)^2/8)).le up p
    refine (divDn_le _ hp).trans ?_
    rw [scale_mul]
    push_cast
    have m := mulDn_le (sqGrid i) E
    rw [sqGrid_val] at m
    have h := m.trans (mul_le_mul_of_nonneg_left e (sq_nonneg _))
    apply le_trans _ (mul_le_mul_of_nonneg_left k (by norm_num : (0:ℝ) ≤ 100))
    rw [← mul_div_assoc, div_le_div_iff_of_pos_right p]
    linarith only [h]

private theorem cell_sound {i : ℕ} {p : Plan} {r : ℝ}
        (b : 100*budgetAt r ≤ val p.budget) (start : 23 ≤ p.h)
        (h : below p i = true) :
        (∀ z d v : ℝ, (i:ℝ)/128 ≤ d → d ≤ ((i:ℝ)+1)/128 → |v| < 0.173 →
            affordable r z d v → 0 < val (ceiling p i) → val (ceiling p i) < z) ∧
        (∀ z d v : ℝ, (i:ℝ)/128 ≤ -d → -d ≤ ((i:ℝ)+1)/128 → |v| < 0.173 →
            affordable r z d v → -(25/39) ≤ z → -(p.h:ℝ)/128 ≤ d) := by
    simp only [below, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨hp,hs⟩,neg⟩ := h
    have small (hi : i < p.h) : (i:ℝ)+1 ≤ p.h := by exact_mod_cast hi
    by_cases hi : i < 23
    · constructor
      · simp [ceiling, hi, val]
      · intro z d v _ hu _ _ _
        linarith only [hu,small (hi.trans_le start)]
    have hi' : (23:ℝ) ≤ i := by exact_mod_cast (not_lt.mp hi)
    obtain ⟨l,u⟩ := ramp_bound i
    have rp : 0 ≤ val (ramp i) := by unfold val ramp; push_cast; linarith
    have sq := pow_le_pow_left₀ rp l 2
    constructor
    · intro z d v hl hu hv a hz
      have j := (scalar_le l u sq).trans (mul_le_mul_of_nonneg_left
          (J_mono (by linarith) (by linarith [(abs_lt.mp hv).1] : (i:ℝ)/128-0.173 ≤ d+v))
          (by norm_num : (0:ℝ) ≤ 100))
      have k := kernel_le (x := d) (by rwa [abs_of_nonneg (by linarith)])
          (by rwa [abs_of_nonneg (by linarith)]) hp hs
      unfold ceiling at hz ⊢
      rw [if_neg hi] at hz ⊢
      refine lt_of_mul_lt_mul_right ?_ (show 0 ≤ d by linarith)
      apply lt_of_le_of_lt (mul_le_mul_of_nonneg_left hu hz.le)
      have q := val_ediv_le (16*(scalar i (ramp i)+kernel i-p.budget-1))
          (d := (i:ℤ)+1) (by positivity)
      rw [scale_mul, val_sub, val_sub, val_add] at q
      push_cast at q
      rw [le_div_iff₀ (by positivity)] at q
      unfold affordable at a
      linarith only [q, a, b, j, k, val_pos (by norm_num : (0:ℤ) < 1)]
    · intro z d v hl hu hv a hz
      rcases neg with lt|lt
      · linarith only [small lt,hu]
      have j := scalar_le (i := i) (t := -ramp i-1) (x := -((i:ℝ)/128-0.173))
          (by rw [val_sub, val_neg]; rw [val_add] at u; linarith)
          (by rw [sub_add_cancel, val_neg]; linarith)
          (by rwa [neg_sq])
      have j' := J_anti (by linarith : -((i:ℝ)/128-0.173) ≤ 0)
          (by linarith [(abs_lt.mp hv).2] : d+v ≤ -((i:ℝ)/128-0.173))
      have k := kernel_le (x := d) (by rwa [abs_of_nonpos (by linarith)])
          (by rwa [abs_of_nonpos (by linarith)]) hp hs
      have q := val_lt lt
      rw [scale_mul, val_one, scale_mul, val_sub, val_add] at q
      push_cast at q
      unfold affordable at a
      linarith only [q, a, b, j, j', k, hu, mul_le_mul_of_nonpos_right hz
          (show d ≤ 0 by linarith)]

private theorem prob_le (z : ℤ) : chance (val z) ≤ val (probability z) := by
    unfold probability chance
    by_cases hz : 0 < z
    · rw [if_pos hz, if_pos (val_pos hz)]
      apply le_trans _ (le_expUpN _)
      apply exp_le_exp.mpr
      rw [val_neg]
      have b := val_ediv_le (48*one+78*z+mulDn z z) (d := 50) (by norm_num)
      rw [val_add,val_add,scale_mul,scale_mul,val_one] at b
      push_cast at b
      linarith only [b,mulDn_le z z]
    rw [if_neg hz, if_neg (fun h => hz (pos_of_val h)), val_one]

private theorem bounds (p : Plan) (i : ℕ) :
        val (low p i) ≤ 100*rebate (p.e/100) (p.h/128+i/128) ∧
        100*rebate (p.e/100) (p.h/128+i/128) ≤ val (high p i) := by
    let q := sqGrid (p.h+i)
    have eq : val q = ((p.h:ℝ)/128+i/128)^2 := by
        unfold q
        rw [sqGrid_val]
        push_cast
        ring
    have pos : 0 ≤ val q := by rw [eq]; positivity
    have mx (a : ℤ) : val (max a 0) = max (val a) 0 := by
        have f : Monotone val := fun _ _ h => val_le h
        rw [f.map_max, show val 0 = 0 by norm_num [val]]
    have r : 100*rebate (p.e/100) (p.h/128+i/128) =
            val q * max ((p.e:ℝ)-61*exp (-val q/4)) 0 := by
        unfold rebate
        rw [eq, ← mul_assoc, mul_max_of_nonneg _ _ (by norm_num : (0:ℝ) ≤ 100)]
        ring_nf
    rw [r]
    constructor
    · refine (mulDn_le q _).trans (mul_le_mul_of_nonneg_left ?_ pos)
      rw [mx, val_sub, scale_mul, scale_mul, val_one]
      push_cast
      refine max_le_max ?_ le_rfl
      have h := val_ediv_le q (d := 4) (by norm_num)
      push_cast at h
      have e : -val q/4 ≤ val (-(q/4)) := by rw [val_neg]; linarith
      linarith only [(exp_le_exp.mpr e).trans (le_expUpN _)]
    · refine le_trans (mul_le_mul_of_nonneg_left ?_ pos) (le_mulUp q _)
      rw [mx, val_sub, scale_mul, scale_mul, val_one]
      push_cast
      refine max_le_max ?_ le_rfl
      have h := val_ediv_le (-q) (d := 4) (by norm_num)
      rw [val_neg] at h
      push_cast at h
      linarith only [(expDnN_le _).trans (exp_le_exp.mpr h)]

private theorem price (p : Plan) (i : ℕ) (z : ℤ) :
        100*(increment (p.e/100) (p.h/128) i * chance (val z)) ≤
        val (mulUp (high p (i+1) - low p i) (probability z)) := by
    have u := (bounds p (i+1)).2
    push_cast at u
    have d : 100*increment (p.e/100) (p.h/128) i ≤ val (high p (i+1) - low p i) := by
        rw [val_sub,increment]
        linarith only [u,(bounds p i).1]
    rw [← mul_assoc]
    have pos := increment_nn (by positivity : (0:ℝ) ≤ p.h/128) (p.e/100) i
    exact (mul_le_mul d (prob_le z) (by unfold chance; split <;> positivity)
        (le_trans (by positivity) d)).trans (le_mulUp _ _)

/-- Work backwards from the last bin. A price certified on this bin is
clipped to the smallest price in all later bins, so it remains valid for
every larger positive displacement. -/
private theorem total_sound {p : Plan} {r : ℝ}
        (b : 100*budgetAt r ≤ val p.budget) (start : 23 ≤ p.h)
        (n : ℕ) (hn : n ≤ 2048) (ok : (total p n).valid = true) :
        ∃ t : ℕ → ℝ,
        (n ≠ 0 → ∀ z d v : ℝ, ((2048-n:ℕ):ℝ)/128 ≤ -d → -d ≤ 16 → |v| < 0.173 →
            affordable r z d v → -(25/39) ≤ z → -(p.h:ℝ)/128 ≤ d) ∧
        (∀ j : ℕ, 2048-n ≤ j → j < 2048 →
            val (total p n).threshold ≤ t j ∧ t j ≤ 7.5 ∧
            (0 < t j → ∀ z d v : ℝ, j/128 ≤ d → d ≤ 16 → |v| < 0.173 →
                affordable r z d v → t j < z)) ∧
        (n ≠ 0 → 0 < val (total p n).threshold → ∀ z d v : ℝ, ((2048-n:ℕ):ℝ)/128 ≤ d →
            d ≤ 16 → |v| < 0.173 → affordable r z d v → val (total p n).threshold < z) ∧
        val (total p n).threshold ≤ 7.5 ∧
        100*(∑ i ∈ Finset.Ico (2048-n) 2048,
            increment (p.e/100) (p.h/128) i * chance (t i)) ≤ val (total p n).cost := by
    induction n with
    | zero =>
        simp only [Nat.sub_zero, Nat.cast_ofNat, total]
        exact ⟨fun _ => 0, fun h => (h rfl).elim, fun j hj hj' => False.elim (by omega),
            fun h => (h rfl).elim, by norm_num [val], by simp [val]⟩
    | succ n ih =>
        let i := 2047-n
        have hi : i+1 = 2048-n := by unfold i; omega
        have h0 : 2048-(n+1) = i := by unfold i; omega
        let z := min (total p n).threshold (ceiling p i)
        rw [total, Bool.and_eq_true] at ok
        obtain ⟨t,neg,good,pos,cap,cost⟩ := ih (by omega) ok.1
        rw [← hi] at neg good pos cost
        push_cast at neg pos
        have zl : val z ≤ val (total p n).threshold := val_le (min_le_left _ _)
        have zu : val z ≤ val (ceiling p i) := val_le (min_le_right _ _)
        obtain ⟨here,back⟩ := cell_sound b start ok.2
        have all (hz : 0 < val z) (y d v : ℝ) (hl : (i:ℝ)/128 ≤ d)
                (hu : d ≤ 16) (hv : |v| < 0.173) (a : affordable r y d v) : val z < y := by
            rcases le_or_gt d (((i:ℝ)+1)/128) with h|h
            · exact zu.trans_lt (here y d v hl h hv a (hz.trans_le zu))
            have hn' : n ≠ 0 := by rintro rfl; norm_num [i] at h; linarith
            exact zl.trans_lt (pos hn' (hz.trans_le zl) y d v h.le hu hv a)
        let u (j : ℕ) := if j = i then val z else t j
        rw [h0,total]
        refine ⟨u, ?_, ?_, fun _ => all, zl.trans cap, ?_⟩
        · intro _ y d v hl hu hv a hy
          rcases le_or_gt (-d) (((i:ℝ)+1)/128) with h|h
          · exact back y d v hl h hv a hy
          have hn' : n ≠ 0 := by rintro rfl; norm_num [i] at h; linarith
          exact neg hn' y d v h.le hu hv a hy
        · intro j hj hj'
          by_cases e : j = i
          · subst j
            rw [show u i = val z from if_pos rfl]
            exact ⟨le_rfl,zl.trans cap,all⟩
          rw [show u j = t j from if_neg e]
          obtain ⟨l,r⟩ := good j (by omega) hj'
          exact ⟨zl.trans l,r⟩
        · let f (s : ℕ → ℝ) (j : ℕ) :=
              increment (p.e/100) (p.h/128) j * chance (s j)
          have same : ∑ j ∈ Finset.Ico (i+1) 2048, f u j =
                  ∑ j ∈ Finset.Ico (i+1) 2048, f t j := by
              refine Finset.sum_congr rfl fun j hj => ?_
              have e : j ≠ i := by have := (Finset.mem_Ico.mp hj).1; omega
              simp [f,u,e]
          change 100*(∑ j ∈ Finset.Ico i 2048, f u j) ≤
              val ((total p n).cost + mulUp (high p (i+1)-low p i) (probability z))
          rw [← Finset.sum_Ico_consecutive (f u) (Nat.le_succ i)
              (show i+1 ≤ 2048 by omega), same, Finset.sum_Ico_succ_top le_rfl,
              Finset.Ico_self, Finset.sum_empty, zero_add, val_add]
          have e : f u i = increment (p.e/100) (p.h/128) i * chance (val z) := by
              simp [u,f]
          rw [e, add_comm, mul_add]
          exact add_le_add cost (price _ _ _)

private theorem pass {p : Plan} {r h η target : ℝ} {C : ℤ}
        (checked : (total p 2048).valid = true ∧ (total p 2048).cost ≤ C)
        (b : 100*budgetAt r ≤ val p.budget) (start : 23 ≤ p.h)
        (he : (p.h:ℝ)/128 = h) (ee : (p.e:ℝ)/100 = η)
        (limit : rebate η h + val C/100 + join η h + η*extraCost h <
            (0.04+η)*target^2-0.08*(25/39)*target) :
        ∃ t, Excess.Pass r h η target t := by
    obtain ⟨t,neg,good,_,_,cost⟩ := total_sound b start 2048 le_rfl checked.1
    rw [ee,he, Nat.sub_self, ← Finset.range_eq_Ico] at cost
    refine ⟨fun j => t j.val, ⟨?_, ?_, ?_⟩, ?_⟩
    · rintro z d v hz ⟨hd,hu⟩ hv a
      rw [← he, ← neg_div]
      exact neg (by decide) z d v (by norm_num; linarith) (by linarith) hv a hz
    · intro j
      exact (good j.val (by omega) j.isLt).2.2
    · intro j
      exact (good j.val (by omega) j.isLt).2.1
    · unfold correctionCap
      rw [Fin.sum_univ_eq_sum_range (fun i => increment η h i * chance (t i))]
      have k := cost.trans (val_le checked.2)
      linarith only [k,limit]

private theorem price_limit {h η goal : ℝ} {C : ℤ} (hp : 0 ≤ h) (ep : 0 ≤ η)
        (e : η ≤ 0.61*exp (-(h^2)/4)) (hu : h ≤ 1)
        (test : val C/100 + 0.000001 + η*(2*0.00000627*
            ((16+h)/(0.48*39/25)+1/(0.48*39/25)^2)) < goal) :
        rebate η h + val C/100 + join η h + η*extraCost h < goal := by
    have j : join η h ≤ 0.000001 := by
        have d : exp (-((h+16)^2)/4) ≤ 1e-10 := by
            apply le_trans _ (show exp (-25) ≤ 1e-10 by exp_bound)
            exact exp_le_exp.mpr (by nlinarith)
        unfold Excess.join rebate
        have a := mul_le_mul_of_nonneg_right (le_max_left
            (η-0.61*exp (-((h+16)^2)/4)) 0) (sq_nonneg (h+16))
        have u := mul_le_mul_of_nonneg_right d (sq_nonneg (h+16))
        nlinarith only [a,u,show (h+16)^2 ≤ 289 by nlinarith]
    have x : exp (-0.48*39*16/25) ≤ 0.00000627 := by exp_bound
    have y := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left x (by norm_num : (0:ℝ) ≤ 2))
        (show 0 ≤ (16+h)/(0.48*39/25)+1/(0.48*39/25)^2 by positivity)) ep
    unfold rebate extraCost
    rw [max_eq_right (sub_nonpos.mpr e), zero_mul]
    linarith only [j,y,test]

set_option maxHeartbeats 1000000 in
set_option maxRecDepth 30000 in
private theorem first_valid :
        (total first 2048).valid = true ∧ (total first 2048).cost ≤ 1306000000000 := by
    decide +kernel

set_option maxHeartbeats 1000000 in
set_option maxRecDepth 30000 in
private theorem second_valid :
        (total second 2048).valid = true ∧ (total second 2048).cost ≤ 1180000000000 := by
    decide +kernel

end TailPass

theorem concentration_first : ∃ t, Excess.Pass 0.365 0.4765625 0.44 0.225 t := by
    refine TailPass.pass TailPass.first_valid
        (by norm_num [Fix.val, TailPass.first, budgetAt]) (by decide)
        (by norm_num [TailPass.first]) (by norm_num [TailPass.first]) ?_
    apply TailPass.price_limit (by norm_num) (by norm_num) _ (by norm_num) (by norm_num [Fix.val])
    rw [← div_le_iff₀' (by norm_num : (0:ℝ) < 0.61)]
    exp_bound

theorem concentration_second : ∃ t, Excess.Pass 0.225 0.375 0.48 0.203 t := by
    refine TailPass.pass TailPass.second_valid
        (by norm_num [Fix.val, TailPass.second, budgetAt]) (by decide)
        (by norm_num [TailPass.second]) (by norm_num [TailPass.second]) ?_
    apply TailPass.price_limit (by norm_num) (by norm_num) _ (by norm_num) (by norm_num [Fix.val])
    rw [← div_le_iff₀' (by norm_num : (0:ℝ) < 0.61)]
    exp_bound

end Witsenhausen.Anchor.Discharge
