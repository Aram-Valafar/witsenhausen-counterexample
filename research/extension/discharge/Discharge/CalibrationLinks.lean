import Discharge.Calibration
import Discharge.Series
import Discharge.Middle

/-! Mass ratios and translated support boxes for the two eleven-band plans.
Track the sign of the common phase at the central cuts. For the other
cuts, independent intervals suffice. All populations use the same integer
scale, so the denominator cancels in the link comparisons. -/

namespace Witsenhausen.Anchor.Discharge.Calibration

open Cal Reference Set
noncomputable section

/-- A cut interval in thousandths, and the corresponding bounds on the
upper tail probability in units of 10⁻¹⁸. -/
structure Span where
    lo : ℤ
    hi : ℤ
    lower : ℤ
    upper : ℤ

def Span.Certified (a : Span) : Prop :=
    a.lower / (10:ℝ)^18 ≤ Q (a.hi/5000) ∧ Q (a.lo/5000) ≤ a.upper / (10:ℝ)^18

def S : List ℝ := [0, 1, 0, 1/3, 0, 1/15, 0, 1/105, 0, 1/945, 0, 1/10395,
    0, 1/135135, 0, 1/2027025, 0, 1/34459425, 0, 1/654729075, 0, 1/13749310575,
    0, 1/316234143225, 0, 1/7905853580625]

theorem series_id (x : ℝ) :
        pe (pd S) x - x * pe S x = 1 - 1/7905853580625 * x^26 := by
    simp only [S,pe,pd,padd]
    ring

theorem small_lower {x L : ℝ} (hx : 0 ≤ x) (hs : 0 < pe S x)
        (h : Real.exp (-(x^2/2)) ≤
          (1/2 - 0.3989422804014327 / 7905853580625 * x^27 / 27 - L) /
              (0.3989422804014327 * pe S x)) : L ≤ Q x := by
    have t := (le_div_iff₀ (by positivity)).mp h
    refine le_Q_series hx (by norm_num) (by norm_num [S,pe]) series_id hs.le le_rfl ?_
    norm_num
    linarith only [t]

theorem small_upper {x U : ℝ} (hx : 0 ≤ x) (hs : 0 < pe S x)
        (h : (1/2-U) / (0.3989422804014326 * pe S x) ≤ Real.exp (-(x^2/2))) :
        Q x ≤ U := by
    have t := (div_le_iff₀ (by positivity)).mp h
    refine Q_le_series hx (by norm_num) (by norm_num [S,pe]) series_id hs.le le_rfl
        (Real.exp_pos _).le ?_
    linarith only [t]

def num6 : List ℝ := [0,33,0,14,0,1]
def den6 : List ℝ := [15,0,45,0,15,0,1]
def num7 : List ℝ := [48,0,87,0,20,0,1]
def den7 : List ℝ := [0,105,0,105,0,21,0,1]

theorem large_lower {x L : ℝ} (hx : 0 < x) (hn : 0 < pe num6 x)
        (hd : 0 < pe den6 x) (hm : 720 ≤ pe den6 x ^ 2)
        (h : L * pe den6 x / (0.39894228 * pe num6 x) ≤ Real.exp (-(x^2/2))) :
        L ≤ Q x := by
    refine le_Q_of (N := num6) (D := den6) (R := [15,0,12,0,1]) (c := -720)
        hx (by norm_num [num6])
        (by norm_num [den6]) (by norm_num) hd
        (fun x => by simp only [num6,den6,pe]; ring)
        (fun x => by simp only [num6,den6,pe,pd,padd]; ring) (by norm_num)
        (by simpa only [neg_neg] using hm) le_rfl (Real.exp_pos _).le ?_
    rw [le_div_iff₀ hd]
    linarith only [(div_le_iff₀ (by positivity)).mp h]

theorem large_upper {x U : ℝ} (hx : 0 < x) (hn : 0 < pe num7 x)
        (hd : 0 < pe den7 x)
        (h : Real.exp (-(x^2/2)) ≤ U * pe den7 x / (0.398942281 * pe num7 x)) :
        Q x ≤ U := by
    refine Q_le_of (N := num7) (D := den7) (R := [0,57,0,18,0,1]) (c := 5040)
        hx (by norm_num [num7])
        (by norm_num [den7]) (by norm_num) hd
        (fun x => by simp only [num7,den7,pe]; ring)
        (fun x => by simp only [num7,den7,pe,pd,padd]; ring) (by norm_num) le_rfl ?_
    rw [div_le_iff₀ hd]
    linarith only [(le_div_iff₀ (by positivity)).mp h]

/-- The fixed sheet distinguishes the two signs of its innermost cut.
Farther out only the last three cuts need distinct actual and nominal boxes. -/
inductive Cut where
    | f0neg | f0pos | f1 | m0 | m1
    | f2 | f3 | f4 | f5 | actual3 | actual4
    | m2 | m3 | m4 | m5 | moving4 | moving5

def span : Cut → Span
    | .f0neg => ⟨3290,3295,254947884326517136,255269065589056785⟩
    | .f0pos => ⟨3294,3299,254691091651152200,255012103672222109⟩
    | .f1 => ⟨9959,9969,23086763309450688,23196539005395825⟩
    | .m0 => ⟨3294,3295,254947884326517136,255012103672222109⟩
    | .m1 => ⟨9963,9964,23141484282064860,23152668881545535⟩
    | .f2 => ⟨16867,16878,368264522939497,371233124447277⟩
    | .f3 => ⟨24164,24174,666397121469,673130236155⟩
    | .f4 => ⟨31966,31978,79959064,81224777⟩
    | .f5 => ⟨39125,39125,2538,2539⟩
    | .actual3 => ⟨24146,24192,654441917020,685413500748⟩
    | .actual4 => ⟨31778,32222,58029309,103807318⟩
    | .m2 => ⟨16872,16873,369605128108436,369886997867518⟩
    | .m3 => ⟨24168,24170,669082215954,670429516549⟩
    | .m4 => ⟨31971,31973,80484082,80695038⟩
    | .m5 => ⟨40375,40375,337,338⟩
    | .moving4 => ⟨31934,32011,76576924,84696474⟩
    | .moving5 => ⟨39125,42313,13,2539⟩

set_option maxHeartbeats 4500000 in
theorem certified (j : Cut) : (span j).Certified := by
    cases j
    case f0neg | f0pos | f1 | m0 | m1 =>
        constructor
        · apply small_lower <;> norm_num [span,pe,S]
          exp_bound
        · apply small_upper <;> norm_num [span,pe,S]
          exp_bound
    all_goals
        constructor
        · apply large_lower <;> norm_num [span,pe,num6,den6]
          exp_bound
        · apply large_upper <;> norm_num [span,pe,num7,den7]
          exp_bound

def cuts (moving actual pos : Bool) : Fin 6 → Cut :=
    if moving then
        ![.m0,.m1,.m2,.m3,if actual then .moving4 else .m4,if actual then .moving5 else .m5]
    else
        ![if pos then .f0pos else .f0neg,.f1,.f2,if actual then .actual3 else .f3,
            if actual then .actual4 else .f4,.f5]

def floorZ (s : Bool) (k : ℤ) : ℤ := if s then 0 else -k
def ceilZ (s : Bool) (k : ℤ) : ℤ := if s then k else 0

def Sector (s : Bool) (z : ℝ) (k : ℤ) : Prop :=
    |z| ≤ 1 ∧ (floorZ s k : ℝ) ≤ 1000*z ∧ 1000*z ≤ (ceilZ s k : ℝ)

/-- Only the constant and linear terms use the sign of the phase. The
remaining terms are bounded uniformly by the sum of absolute coefficients. -/
def remSum {n : ℕ} (c : Fin (n+2) → ℤ) : ℤ := ∑ j : Fin n, |c j.succ.succ|

abbrev Fits {n : ℕ} (c : Fin (n+2) → ℤ) (s : Bool) (k eps : ℤ) (j : Cut) : Prop :=
    0 ≤ c 1 ∧
    1000*((span j).lo*10^12 + eps*10^6) ≤ 1000*(c 0-remSum c) + c 1 * floorZ s k ∧
    1000*(c 0+remSum c) + c 1 * ceilZ s k ≤ 1000*((span j).hi*10^12 - eps*10^6)

def InSpan (j : Cut) (x : ℝ) : Prop :=
    x ∈ Icc ((span j).lo / (1000:ℝ)) ((span j).hi / (1000:ℝ))

theorem cut_location {n : ℕ} {c : Fin (n+2) → ℤ} {s : Bool} {k eps : ℤ} {j : Cut}
        {x z : ℝ} (h : Fits c s k eps j) (hz : Sector s z k)
        (hx : |x - (∑ i, (c i : ℝ)*mode z i)/10^15| ≤ (eps : ℝ)/10^9) :
        InSpan j x := by
    have tail : |∑ i : Fin n, (c i.succ.succ : ℝ)*mode z i.succ.succ| ≤
            (remSum c : ℝ) := by
        rw [remSum,Int.cast_sum]
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
        rw [Int.cast_abs,abs_mul]
        exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hz.1 _)
    rw [Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.val_zero,
        show mode z 0 = 1 from rfl, mul_one,
        show (0 : Fin (n+1)).succ = 1 from rfl, show (1 : Fin (n+2)).val = 1 from rfl,
        show mode z 1 = z from rfl] at hx
    have hc : (0:ℝ) ≤ c 1 := by exact_mod_cast h.1
    have a : (1000:ℝ)*((span j).lo*10^12 + (eps:ℝ)*10^6) ≤
            1000*((c 0:ℝ)-remSum c) + (c 1:ℝ) * floorZ s k := by
        exact_mod_cast h.2.1
    have b : (1000:ℝ)*((c 0:ℝ)+remSum c) + (c 1:ℝ)*ceilZ s k ≤
            1000*((span j).hi*(10:ℝ)^12 - (eps:ℝ)*10^6) := by
        exact_mod_cast h.2.2
    constructor
    · linarith only [a,(abs_le.mp tail).1,(abs_le.mp hx).1,mul_le_mul_of_nonneg_left hz.2.1 hc]
    · linarith only [b,(abs_le.mp tail).2,(abs_le.mp hx).2,mul_le_mul_of_nonneg_left hz.2.2 hc]

def earlyError : Fin 4 → ℤ := ![14917,52682,347695,17071000]
def fixedError : Fin 5 → ℤ := ![739,2497,15571,309040,36758931]

def nineCoeffs (i : Fin 4) (j : Fin 10) : ℤ := 10*Nine.edges i.castSucc j

theorem fits_nominal : ∀ b s i,
        Fits (knots b i) s (if b then 34 else 810) 0 (cuts b false s i) := by
    decide +kernel

theorem fits_fixed : ∀ s (i : Fin 4),
        Fits (nineCoeffs i) s 22 (earlyError i)
            (cuts false true s i.castSucc.castSucc) := by
    decide +kernel

theorem fits_moving : ∀ s (i : Fin 5),
        Fits (Eleven.edges i.castSucc) s 34 (fixedError i) (cuts true true s i.castSucc) := by
    decide +kernel

def Sign (s : Bool) (t : ℝ) : Prop := if s then 0 ≤ t else t ≤ 0

theorem sector_of {s : Bool} {t : ℝ} {k : ℤ}
        (a : Sign s t) (u : |t| ≤ (k:ℝ)/1000) (v : k ≤ 1000) :
        Sector s t k := by
    have e : (k:ℝ) ≤ 1000 := by exact_mod_cast v
    refine ⟨by linarith,?_⟩
    cases s <;> simp [Sign,floorZ,ceilZ] at a ⊢ <;>
        constructor <;> linarith [(abs_le.mp u).1,(abs_le.mp u).2]

def zone (b : Bool) (q : Six) := if b then finalZone q else fixedZone q
def boundary (b : Bool) (q : Six) : Bool → ℝ := if b then q.h else fun _ => 39.125

theorem sector {b : Bool} {q : Six} (h : zone b q) {s l : Bool}
        (a : Sign s (outward (midpoint q.toFirst) l)) :
        Sector s (200*outward (midpoint q.toFirst) l) (if b then 34 else 810) := by
    apply sector_of
    · cases s <;> simp [Sign] at a ⊢ <;> linarith
    · rw [abs_mul,Cal.abs_outward]
      cases b
      · change fixedZone q at h
        norm_num
        linarith only [h.1]
      · change finalZone q at h
        norm_num
        linarith only [h.1]
    · split <;> decide

theorem nominal_span {b : Bool} {q : Six} (h : zone b q) {s l : Bool}
        (a : Sign s (outward (midpoint q.toFirst) l)) (i : Fin 6) :
        InSpan (cuts b false s i) ((frame b (midpoint q.toFirst)).edge l i) := by
    apply cut_location (fits_nominal b s i) (sector h a)
    rw [← phase_sum]
    have e : (frame b (midpoint q.toFirst)).edge l i =
            phasePoly (knots b i) (200*outward (midpoint q.toFirst) l) := by
        cases b <;> rfl
    rw [e,sub_self,abs_zero,Int.cast_zero,zero_div]

theorem fixed_span {q : Six} (h : fixedZone q) {s l : Bool}
        (a : Sign s (outward (midpoint q.toFirst) l)) (i : Fin 6) :
        InSpan (cuts false true s i) (physical q (boundary false q) l i) := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · change (39.125:ℝ) ∈ Icc ((39125:ℤ)/(1000:ℝ)) ((39125:ℤ)/(1000:ℝ))
      norm_num
    rw [physical_cast]
    refine Fin.lastCases ?_ (fun k => ?_) j
    · change q.y l ∈ Icc ((31778:ℤ)/(1000:ℝ)) ((32222:ℤ)/(1000:ℝ))
      obtain ⟨t,u⟩ := h.2.2 l
      norm_num
      constructor <;> linarith
    have z : Sector s (16*outward (midpoint q.toFirst) l/3) 22 := by
        apply sector_of
        · cases s <;> simp [Sign] at a ⊢ <;> linarith
        · rw [abs_div,abs_mul,Cal.abs_outward]
          norm_num
          linarith only [h.1]
        · decide
    apply cut_location (fits_fixed s k) z
    have eq : q.atCut l k.castSucc.castSucc = shortCuts q.toExtended l k := by
        fin_cases k <;> rfl
    have eps : ∀ j, earlyWeights.limit j = (earlyError j : ℝ)/10^9 := by
        intro j
        fin_cases j <;> norm_num [earlyWeights,earlyError,Matrix.cons_val]
    have eg : ∀ z, (∑ j, (nineCoeffs k j : ℝ)*mode z j)/10^15 =
            Nine.eval (Nine.edges k.castSucc) z := by
        intro z
        simp only [nineCoeffs,Nine.eval,Int.cast_mul,Int.cast_ofNat,mul_assoc,
            ← Finset.mul_sum]
        ring
    rw [eq,← eps,eg]
    exact (h.2.1 l k).le

theorem moving_span {q : Six} (h : finalZone q) {s l : Bool}
        (a : Sign s (outward (midpoint q.toFirst) l)) (i : Fin 6) :
        InSpan (cuts true true s i) (physical q (boundary true q) l i) := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · change q.h l ∈ Icc ((39125:ℤ)/(1000:ℝ)) ((42313:ℤ)/(1000:ℝ))
      obtain ⟨t,u⟩ := h.2.2 l
      norm_num
      constructor <;> linarith
    rw [physical_cast]
    apply cut_location (fits_moving s j) (sector (b := true) h a)
    have eps : ∀ k, fixedWeights.limit k = (fixedError k : ℝ)/10^9 := by
        intro k
        fin_cases k <;> norm_num [fixedWeights,fixedError,Matrix.cons_val]
    rw [← eps,← phase_sum]
    exact (h.2.1 l j).le

def side (p l : Bool) := if l then !p else p

theorem sign_exists (θ : ℝ) : ∃ p, ∀ l, Sign (side p l) (outward θ l) := by
    rcases le_total 0 θ with h|h
    · exact ⟨true,by intro l; cases l <;> simp [Sign,side,outward,h]⟩
    · exact ⟨false,by intro l; cases l <;> simp [Sign,side,outward,h]⟩

def Enclosed (b a p : Bool) (x : Bool → Fin 6 → ℝ) : Prop :=
    ∀ l i, InSpan (cuts b a (side p l) i) (x l i)

structure Window where
    lo : ℤ
    hi : ℤ
    deriving DecidableEq

def Window.Contains (w : Window) (x : ℝ) : Prop :=
    (w.lo:ℝ) ≤ x*10^18 ∧ x*10^18 ≤ (w.hi:ℝ)

def Window.flip (w : Window) : Window := ⟨10^18-w.hi,10^18-w.lo⟩
def Window.diff (v w : Window) : Window := ⟨v.lo-w.hi,v.hi-w.lo⟩

theorem Window.Contains.flip {w : Window} {x : ℝ} (h : w.Contains (Q x)) :
        w.flip.Contains (Q (-x)) := by
    obtain ⟨u,v⟩ := h
    unfold Window.Contains Window.flip
    push_cast
    constructor <;> linarith only [u,v,Q_add_Q_neg x]

theorem Window.Contains.diff {v w : Window} {x y : ℝ} (h : v.Contains x) (k : w.Contains y) :
        (v.diff w).Contains (x-y) := by
    unfold Window.Contains Window.diff
    push_cast
    constructor <;> linarith only [h.1,h.2,k.1,k.2]

def prob (j : Cut) : Window := ⟨(span j).lower,(span j).upper⟩

theorem prob_contains {j : Cut} {x : ℝ} (h : InSpan j x) :
        (prob j).Contains (Q (x/5)) := by
    obtain ⟨lo,hi⟩ := certified j
    obtain ⟨a,b⟩ := h
    exact ⟨(div_le_iff₀ (by norm_num : (0:ℝ) < 10^18)).mp (lo.trans (Q_anti (by linarith))),
        (le_div_iff₀ (by norm_num : (0:ℝ) < 10^18)).mp ((Q_anti (by linarith)).trans hi)⟩

def population (b a s : Bool) (i : Fin 6) : Window :=
    let start := if i = 0 then (prob (cuts b a (!s) 0)).flip else prob (cuts b a s (i-1))
    start.diff (prob (cuts b a s i))

theorem population_zero : ∀ b a s, population b a s 0 = population b a (!s) 0 := by
    decide +kernel

theorem population_contains {b a p : Bool} {x : Bool → Fin 6 → ℝ} (h : Enclosed b a p x)
        (r : Near x) (l : Bool) (i : Fin 6) :
        (population b a (side p l) i).Contains (Shape.mass (previous x l i) (x l i)) := by
    have o : previous x l i < x l i := by linarith only [length r l i]
    rw [Shape.mass,Discharge.source_Ioo o]
    unfold population
    apply Window.Contains.diff _ (prob_contains (h l i))
    unfold previous
    split
    · have e : side p (!l) = !(side p l) := by cases l <;> simp [side]
      rw [neg_div,← e]
      exact (prob_contains (h (!l) 0)).flip
    · exact prob_contains (h l (i-1))

/-- Tilt caps are measured in units of 1/256. -/
def cap (b : Bool) : Fin 5 → ℤ := if b then ![1,1,1,1,16] else ![1,4,16,16,96]
def odds (i : Fin 5) : ℤ := if i = 4 then 15000 else 1000

abbrev Compatible (M N X Y : Window) (c o : ℤ) : Prop :=
    0 < M.lo ∧ 0 < N.lo ∧ 0 < X.lo ∧ 0 < Y.lo ∧
    0 ≤ o ∧ 0 ≤ c ∧ c ≤ 96 ∧ X.hi ≤ o*Y.lo ∧ Y.hi ≤ o*X.lo ∧
    (256-c)*(X.hi*N.hi) ≤ 256*(Y.lo*M.lo) ∧
    256*(Y.hi*M.hi) ≤ (256+c)*(X.lo*N.lo)

theorem compatible : ∀ b s (i : Fin 5),
        Compatible (population b false s i.castSucc) (population b false s i.succ)
            (population b true s i.castSucc) (population b true s i.succ)
            (cap b i) (odds i) := by
    decide +kernel

theorem Window.Contains.pos {W : Window} {x : ℝ} (h : W.Contains x) (p : 0 < W.lo) :
        0 < x := by
    have a : (0:ℝ) < W.lo := by exact_mod_cast p
    linarith only [a,h.1]

theorem Window.Contains.bound {W V : Window} {x y : ℝ} (h : W.Contains x)
        (k : V.Contains y) {o : ℤ} (ho : 0 ≤ o) (a : W.hi ≤ o*V.lo) : x ≤ o*y := by
    have u : (W.hi:ℝ) ≤ (o:ℝ)*V.lo := by exact_mod_cast a
    have v : (0:ℝ) ≤ o := by exact_mod_cast ho
    linarith only [u,h.2,mul_le_mul_of_nonneg_left k.1 v]

theorem Window.Contains.product {W V : Window} {x y : ℝ} (h : W.Contains x)
        (k : V.Contains y) (p : 0 < W.lo) (q : 0 < V.lo) :
        (W.lo:ℝ)*V.lo ≤ x*y*10^36 ∧ x*y*10^36 ≤ (W.hi:ℝ)*V.hi := by
    have a : (0:ℝ) ≤ W.lo := by exact_mod_cast p.le
    have b : (0:ℝ) ≤ V.lo := by exact_mod_cast q.le
    rw [show x*y*10^36 = (x*10^18)*(y*10^18) by ring]
    exact ⟨mul_le_mul h.1 k.1 b (a.trans h.1),
        mul_le_mul h.2 k.2 (b.trans k.1) (a.trans (h.1.trans h.2))⟩

structure Estimate (m n x y c o : ℝ) : Prop where
    x_pos : 0 < x
    y_pos : 0 < y
    near_le : x ≤ o*y
    far_le : y ≤ o*x
    tilt : |ratio m n x y| ≤ c/256
    small : c/256 ≤ 3/8

theorem estimate {M N X Y : Window} {m n x y : ℝ} {c o : ℤ}
        (a : M.Contains m) (b : N.Contains n) (d : X.Contains x) (e : Y.Contains y)
        (k : Compatible M N X Y c o) : Estimate m n x y c o := by
    obtain ⟨pm,pn,px,py,po,pc,sc,near,far,lo,hi⟩ := k
    have M0 := a.pos pm
    have N0 := b.pos pn
    have X0 := d.pos px
    have Y0 := e.pos py
    have C0 : (0:ℝ) ≤ c := by exact_mod_cast pc
    have CS : (c:ℝ) ≤ 96 := by exact_mod_cast sc
    refine ⟨X0,Y0,d.bound e po near,e.bound d po far,?_,by linarith⟩
    have A := d.product b px pn
    have B := e.product a py pm
    have l : (256-(c:ℝ))*((X.hi:ℝ)*N.hi) ≤ 256*((Y.lo:ℝ)*M.lo) := by exact_mod_cast lo
    have u : (256:ℝ)*((Y.hi:ℝ)*M.hi) ≤ (256+(c:ℝ))*((X.lo:ℝ)*N.lo) := by exact_mod_cast hi
    have pos := mul_pos X0 N0
    rw [ratio,show y/n/(x/m) = y*m/(x*n) by field_simp,abs_le]
    constructor
    · rw [le_sub_iff_add_le,le_div_iff₀ pos]
      linarith only [l,mul_le_mul_of_nonneg_left A.2 (show 0 ≤ 256-(c:ℝ) by linarith),B.1]
    · rw [sub_le_iff_le_add,div_le_iff₀ pos]
      linarith only [u,mul_le_mul_of_nonneg_left A.1 (show 0 ≤ 256+(c:ℝ) by linarith),B.2]

def center : Fin 6 → ℤ := ![0,6568,13312,20387,27919,36000]
def atSignal (i : Fin 6) : ℝ := center i / (1000:ℝ)

theorem center_data : ∀ b i,
        |data b i 0 0 - center i * 10^12| + rad (data b i 0) +
        (∑ j : Fin 15, (|data b i j.succ 0| + rad (data b i j.succ))) ≤ 16*10^13 := by
    decide +kernel

theorem signal_radius {b : Bool} {θ : ℝ} (ht : |200*θ| ≤ 1) {l : Bool} {i : Fin 6}
        {P : Curve} (hc : P.coeff = (frame b θ).coeff l i) (ho : P.a < P.b)
        {x : ℝ} (hx : x ∈ Icc P.a P.b) :
        |P.physical x - outward (atSignal i) P.mirror| ≤ 0.16 := by
    let z := 200*outward θ l
    have hz : |z| ≤ 1 := by
        unfold z
        rwa [abs_mul,Cal.abs_outward,← abs_mul]
    have e (j) : P.coeff j = phasePoly (data b i j) z := by
        rw [hc]
        cases b <;> rfl
    let d := data b i
    have bound : |(d 0 0:ℝ)-center i*(10:ℝ)^12| + rad (d 0) +
            (∑ j : Fin 15, (|(d j.succ 0:ℝ)| + (rad (d j.succ):ℝ))) ≤ 16*10^13 := by
        exact_mod_cast center_data b i
    have tail : (∑ j : Fin 15, |P.coeff j.succ|)*10^15 ≤
            ∑ j : Fin 15, (|(d j.succ 0:ℝ)| + (rad (d j.succ):ℝ)) := by
        rw [Finset.sum_mul]
        apply Finset.sum_le_sum
        intro j _
        rw [e,← abs_of_pos (show (0:ℝ) < 10^15 by norm_num),← abs_mul]
        linarith only [(abs_sub_abs_le_abs_sub _ _).trans (phase_radius (d j.succ) hz)]
    have h₀ : |P.coeff 0 - atSignal i| * 10^15 ≤
            |(d 0 0:ℝ)-center i*(10:ℝ)^12| + rad (d 0) := by
        rw [e,← abs_of_pos (show (0:ℝ) < 10^15 by norm_num),← abs_mul,sub_mul,
            show atSignal i * 10^15 = center i*(10:ℝ)^12 by unfold atSignal; ring]
        rw [add_comm]
        exact (abs_sub_le _ (d 0 0:ℝ) _).trans
            (add_le_add_right (phase_radius (d 0) hz) _)
    have h := curve_dev P ho hx
    have y : |outward (P.coeff 0) P.mirror - outward (atSignal i) P.mirror| =
            |P.coeff 0 - atSignal i| := by
        unfold outward
        split
        · rw [neg_sub_neg,abs_sub_comm]
        · rfl
    refine (abs_sub_le _ (outward (P.coeff 0) P.mirror) _).trans ?_
    rw [y]
    exact (add_le_add_right h _).trans (by linarith only [bound,h₀,tail])

/-- The interval keeps physical increasing order. Its labels count away
from the centre even on the reflected side. -/
def tile (x : Bool → Fin 6 → ℝ) (F : Frame 5) (l : Bool) (i : Fin 6) : Cal.Interval :=
    if l then ⟨F.left i,-x true i,-previous x true i⟩
    else ⟨F.row false i,previous x false i,x false i⟩

structure Band (b s l : Bool) (i : Fin 6) (I : Cal.Interval) : Prop where
    nominal : (population b false s i).Contains I.P.m
    actual : (population b true s i).Contains I.m
    low : |I.P.low - outward (atSignal i) l| ≤ 0.16
    high : |I.P.high - outward (atSignal i) l| ≤ 0.16

theorem band_of {b p : Bool} {θ : ℝ} {x : Bool → Fin 6 → ℝ}
        (ht : |200*θ| ≤ 1) (hx : Near x) (n : Enclosed b false p (frame b θ).edge)
        (a : Enclosed b true p x) (l : Bool) (i : Fin 6) :
        Band b (side p l) l i (tile x (frame b θ) l i) := by
    let F := frame b θ
    let I := tile x F l i
    have e : I.P.coeff = F.coeff l i := by cases l <;> rfl
    have mi : I.P.mirror = l := by cases l <;> rfl
    have pos : F.prev l i < F.edge l i :=
        sub_pos.mp (lt_of_lt_of_le (by norm_num : (0:ℝ) < 5.6) (length (near_frame b ht) l i))
    have ord : I.P.a < I.P.b := by
        cases l
        · exact pos
        · exact neg_lt_neg pos
    have ne : I.P.m = Shape.mass (previous F.edge l i) (F.edge l i) := by
        cases l
        · rfl
        · exact Shape.mass_flip _ _
    have ae : I.m = Shape.mass (previous x l i) (x l i) := by
        cases l
        · rfl
        · exact Shape.mass_flip _ _
    refine ⟨?_,?_,?_,?_⟩
    · exact ne.symm ▸ population_contains n (near_frame b ht) l i
    · exact ae.symm ▸ population_contains a hx l i
    · have t := signal_radius ht e ord (left_mem_Icc.mpr ord.le)
      rw [mi] at t
      exact t
    · have t := signal_radius ht e ord (right_mem_Icc.mpr ord.le)
      rw [mi] at t
      exact t

theorem Band.central {b s : Bool} {I : Cal.Interval} (h : Band b s false 0 I) :
        Band b (!s) true 0 I := by
    have e : outward (atSignal 0) true = outward (atSignal 0) false := by
        norm_num [outward,atSignal,center]
    refine ⟨?_,?_,e.symm ▸ h.low,e.symm ▸ h.high⟩
    · rw [← population_zero b false s]
      exact h.nominal
    · rw [← population_zero b true s]
      exact h.actual

theorem odds_limit : 1000 ≤ Cloud.oddsLimit 6 := by
    unfold Cloud.oddsLimit
    exp_bound

theorem range_of {last : Bool} {m n L H a b c d u v : ℝ} (pm : 0 < m) (pn : 0 < n)
        (mn : m ≤ (if last then 15000 else 1000)*n)
        (nm : n ≤ (if last then 15000 else 1000)*m)
        (g : (if last then 7.5 else 6.5) ≤ H-L) (w : H-L ≤ 8.5)
        (xa : |a-L| ≤ 0.16) (xb : |b-L| ≤ 0.16)
        (xc : |c-H| ≤ 0.16) (xd : |d-H| ≤ 0.16)
        (tu : |u| ≤ 0.075) (tv : |v| ≤ 0.075) :
        Cal.Range last m n (a+u) (b+u) (c+v) (d+v) := by
    obtain ⟨a₁,a₂⟩ := abs_le.mp xa
    obtain ⟨b₁,b₂⟩ := abs_le.mp xb
    obtain ⟨c₁,c₂⟩ := abs_le.mp xc
    obtain ⟨d₁,d₂⟩ := abs_le.mp xd
    obtain ⟨u₁,u₂⟩ := abs_le.mp tu
    obtain ⟨v₁,v₂⟩ := abs_le.mp tv
    have l : b+u-(a+u) ≤ 0.32 := by linarith only [a₁,b₂]
    have r : d+v-(c+v) ≤ 0.32 := by linarith only [c₁,d₂]
    have sp : d+v-(a+u) ≤ 9 := by linarith only [a₁,d₂,u₁,v₂,w]
    have gp : (if last then 7 else 6) ≤ c+v-(b+u) := by
        cases last <;> simp at g ⊢ <;> linarith only [g,b₂,c₁,u₂,v₁]
    cases last
    · change Cloud.Rates m n _ _ _ _
      change 6 ≤ _ at gp
      change m ≤ 1000*n at mn
      change n ≤ 1000*m at nm
      have ol := odds_limit.trans (Cloud.oddsLimit_mono (by norm_num) gp)
      exact ⟨⟨by linarith only [l],by linarith only [r],by linarith only [gp],
              by linarith only [sp],mn.trans (mul_le_mul_of_nonneg_right ol pn.le),
              nm.trans (mul_le_mul_of_nonneg_right ol pm.le)⟩,
          by linarith only [mn,pn],by linarith only [nm,pm]⟩
    · exact (show Cloud.Outer.Box m n _ _ _ _ from
          ⟨by linarith only [l],by linarith only [r],gp,by linarith only [sp],mn,nm⟩)

def rates (b : Bool) := if b then RateBox.moving else RateBox.fixed

theorem rate_cap (b : Bool) (i : Fin 5) : (rates b i).cap = (cap b i : ℝ)/256 := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · cases b
      · change (3:ℝ)/8 = ((96:ℤ):ℝ)/256
        norm_num
      · change (1:ℝ)/16 = ((16:ℤ):ℝ)/256
        norm_num
    cases b <;> simp only [rates,Bool.false_eq_true,ite_false,ite_true,RateBox.moving,
        RateBox.fixed,Fin.lastCases_castSucc] <;> fin_cases j <;>
        norm_num [RateBox.common,cap,Matrix.cons_val]

theorem signal_gap (i : Fin 5) :
        (if i = 4 then 7.5 else 6.5) ≤ atSignal i.succ - atSignal i.castSucc ∧
        atSignal i.succ - atSignal i.castSucc ≤ 8.5 := by
    have ht : ∀ j : Fin 5,
            (if j = 4 then 7500 else 6500) ≤ center j.succ - center j.castSucc ∧
            center j.succ - center j.castSucc ≤ 8500 := by decide +kernel
    have u : (if i = 4 then (7500:ℝ) else 6500) ≤
            (center i.succ:ℝ) - center i.castSucc ∧
            (center i.succ:ℝ)-center i.castSucc ≤ 8500 := by exact_mod_cast ht i
    unfold atSignal
    by_cases h : i = 4 <;> simp only [h,↓reduceIte] at u ⊢ <;>
        constructor <;> linarith only [u.1,u.2]

def LinkBox (J : Link) : Prop :=
    Oriented J.rev J.last J.A.m J.B.m
        (J.A.P.low+J.c*J.t) (J.A.P.high+J.c*J.t)
        (J.B.P.low+ -J.c*J.t) (J.B.P.high+ -J.c*J.t)

def LinkTilt (J : Link) : Prop := |J.t| ≤ J.rates.cap

theorem band_link {b s : Bool} {i : Fin 5} {J : Link}
        (e : J.rates = rates b i) (k : J.last = decide (i = 4))
        (a : Band b s J.rev i.castSucc J.A) (d : Band b s J.rev i.succ J.B) :
        LinkBox J ∧ LinkTilt J := by
    have h := estimate a.nominal d.nominal a.actual d.actual (compatible b s i)
    have t : |J.t| ≤ (cap b i : ℝ)/256 := h.tilt
    refine ⟨?_,by unfold LinkTilt; rw [e,rate_cap]; exact t⟩
    have x : |J.c*J.t| ≤ 0.075 := by
        have u : |J.c| = 0.2 := by
            unfold Link.c Link.sign
            split <;> norm_num
        rw [abs_mul,u]
        linarith only [t,h.small]
    have y : |-J.c*J.t| ≤ 0.075 := by rwa [neg_mul,abs_neg]
    have o : (odds i : ℝ) = if J.last then 15000 else 1000 := by
        rw [k]
        simp [odds,apply_ite (Int.cast (R := ℝ))]
    have m := h.near_le
    have n := h.far_le
    rw [o] at m n
    have gp : (if J.last then 7.5 else 6.5) ≤ atSignal i.succ - atSignal i.castSucc := by
        rw [k]
        simpa using (signal_gap i).1
    have sp := (signal_gap i).2
    obtain ⟨_,_,a₁,a₂⟩ := a
    obtain ⟨_,_,b₁,b₂⟩ := d
    unfold LinkBox Oriented
    by_cases rev : J.rev = true
    · rw [if_pos rev]
      simp only [outward,rev,ite_true] at a₁ a₂ b₁ b₂
      exact range_of h.y_pos h.x_pos n m (by rw [neg_sub_neg]; exact gp)
          (by rw [neg_sub_neg]; exact sp) b₁ b₂ a₁ a₂ y x
    · rw [if_neg rev]
      simp only [outward,rev] at a₁ a₂ b₁ b₂
      exact range_of h.x_pos h.y_pos m n gp sp a₁ a₂ b₁ b₂ x y

theorem eleven_links {b p : Bool} {q : Six} {x : Bool → ℝ} {F : Frame 5}
        (bands : ∀ l i, Band b (side p l) l i (tile (physical q x) F l i))
        (j : Fin 10) : LinkBox ((eleven q x F.long b).link j) ∧
            LinkTilt ((eleven q x F.long b).link j) := by
    fin_cases j
    · exact band_link (i := 4) rfl rfl (bands true 4) (bands true 5)
    · exact band_link (i := 3) rfl rfl (bands true 3) (bands true 4)
    · exact band_link (i := 2) rfl rfl (bands true 2) (bands true 3)
    · exact band_link (i := 1) rfl rfl (bands true 1) (bands true 2)
    · exact band_link (i := 0) rfl rfl (bands false 0).central (bands true 1)
    · exact band_link (i := 0) rfl rfl (bands false 0) (bands false 1)
    · exact band_link (i := 1) rfl rfl (bands false 1) (bands false 2)
    · exact band_link (i := 2) rfl rfl (bands false 2) (bands false 3)
    · exact band_link (i := 3) rfl rfl (bands false 3) (bands false 4)
    · exact band_link (i := 4) rfl rfl (bands false 4) (bands false 5)

def plan (b : Bool) (q : Six) :=
    eleven q (boundary b q) (frame b (midpoint q.toFirst)).long b

theorem links {b : Bool} {q : Six} (h : zone b q) (j : Fin 10) :
        LinkBox ((plan b q).link j) ∧ LinkTilt ((plan b q).link j) := by
    obtain ⟨p,hp⟩ := sign_exists (midpoint q.toFirst)
    have ht : |200*midpoint q.toFirst| ≤ 1 := (sector h (hp false)).1
    have hx : Near (physical q (boundary b q)) := by
        cases b
        · exact fixed_near q h
        · exact moving_near q h
    have n : Enclosed b false p (frame b (midpoint q.toFirst)).edge :=
        fun l i => nominal_span h (hp l) i
    have a : Enclosed b true p (physical q (boundary b q)) := by
        intro l i
        cases b
        · exact fixed_span h (hp l) i
        · exact moving_span h (hp l) i
    exact eleven_links (band_of ht hx n a) j

theorem fixed_box (q : Six) (h : fixedZone q) (j : Fin 10) :
        LinkBox ((fixedBoard q).link j) := (links (b := false) h j).1

theorem fixed_ratio (q : Six) (h : fixedZone q) (j : Fin 10) :
        LinkTilt ((fixedBoard q).link j) := (links (b := false) h j).2

theorem moving_box (q : Six) (h : finalZone q) (j : Fin 10) :
        LinkBox ((movingBoard q).link j) := (links (b := true) h j).1

theorem moving_ratio (q : Six) (h : finalZone q) (j : Fin 10) :
        LinkTilt ((movingBoard q).link j) := (links (b := true) h j).2

end
end Witsenhausen.Anchor.Discharge.Calibration
