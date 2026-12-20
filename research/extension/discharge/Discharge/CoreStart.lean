import Discharge.SideSound
import Discharge.Truncated

/-! The fixed reference receiver. All numerical enclosures use the scale of
`Fix`. Each band is normalized by a separate constant before quadrature,
so even the last band is integrated at a scale near one. -/

namespace Witsenhausen.Anchor.Discharge.CoreStart

open MeasureTheory Set Real Reference Panel Fix
open SideCheck (val_zero val_max val_min halfDn halfUp halfDn_le le_halfUp)

noncomputable section

structure Box where
    lo : ℤ
    hi : ℤ

def pt (n : ℤ) : Box := ⟨n,n⟩
def symm (n : ℤ) : Box := ⟨-n,n⟩
def Box.Has (a : Box) (x : ℝ) := val a.lo ≤ x ∧ x ≤ val a.hi

namespace Box

variable {a b : Box} {x y : ℝ}

theorem exactVal (n : ℤ) : (pt n).Has (val n) := ⟨le_rfl, le_rfl⟩
theorem unit : (pt one).Has 1 := val_one ▸ exactVal one
theorem zero : (pt 0).Has 0 := val_zero ▸ exactVal 0

theorem symmetric {n : ℤ} (h : |x| ≤ val n) : (symm n).Has x := by
    simpa only [Has, symm, val_neg] using abs_le.mp h

def plus (a b : Box) : Box := ⟨a.lo+b.lo,a.hi+b.hi⟩
def minus (a b : Box) : Box := ⟨a.lo-b.hi,a.hi-b.lo⟩
def half (a : Box) : Box := ⟨halfDn a.lo,halfUp a.hi⟩

theorem Has.add (h : a.Has x) (k : b.Has y) : (a.plus b).Has (x+y) := by
    simp only [Has, plus, val_add]
    exact ⟨add_le_add h.1 k.1, add_le_add h.2 k.2⟩

theorem Has.sub (h : a.Has x) (k : b.Has y) : (a.minus b).Has (x-y) := by
    simp only [Has, minus, val_sub]
    exact ⟨sub_le_sub h.1 k.2, sub_le_sub h.2 k.1⟩

theorem Has.half (h : a.Has x) : a.half.Has (x/2) :=
    ⟨(halfDn_le _).trans (by linarith only [h.1]),
        le_trans (by linarith only [h.2]) (le_halfUp _)⟩

def times (a b : Box) : Box :=
    let p := a.lo * b.lo
    let q := a.lo * b.hi
    let r := a.hi * b.lo
    let s := a.hi * b.hi
    ⟨min (min p q) (min r s) / one, -(-max (max p q) (max r s) / one)⟩

private theorem corners {l r u v : ℝ} (h : l ≤ x ∧ x ≤ r) (k : u ≤ y ∧ y ≤ v) :
        min (min (l*u) (l*v)) (min (r*u) (r*v)) ≤ x*y ∧
        x*y ≤ max (max (l*u) (l*v)) (max (r*u) (r*v)) := by
    have aux (c : ℝ) : min (c*u) (c*v) ≤ c*y ∧ c*y ≤ max (c*u) (c*v) := by
        rcases le_total 0 c with d|d
        · exact ⟨min_le_of_left_le (mul_le_mul_of_nonneg_left k.1 d),
            le_max_of_le_right (mul_le_mul_of_nonneg_left k.2 d)⟩
        exact ⟨min_le_of_right_le (mul_le_mul_of_nonpos_left k.2 d),
            le_max_of_le_left (mul_le_mul_of_nonpos_left k.1 d)⟩
    rcases le_total 0 y with d|d
    · exact ⟨min_le_of_left_le ((aux l).1.trans (mul_le_mul_of_nonneg_right h.1 d)),
        le_max_of_le_right ((mul_le_mul_of_nonneg_right h.2 d).trans (aux r).2)⟩
    exact ⟨min_le_of_right_le ((aux r).1.trans (mul_le_mul_of_nonpos_right h.2 d)),
        le_max_of_le_left ((mul_le_mul_of_nonpos_right h.1 d).trans (aux l).2)⟩

theorem Has.mul (h : a.Has x) (k : b.Has y) : (a.times b).Has (x*y) := by
    have o : (0:ℝ) ≤ one := by rw [one_eq]; norm_num
    have m := corners h k
    unfold times Has
    dsimp only
    constructor
    · refine (val_ediv_le _ Fix.one_pos).trans ?_
      simpa only [val_min, ← min_div_div_right o, val_mul] using m.1
    refine le_trans ?_ (le_val_ediv_up _ Fix.one_pos)
    simpa only [val_max, ← max_div_div_right o, val_mul] using m.2

def cap (a : Box) : ℤ := max (-a.lo) a.hi

theorem Has.abs (h : a.Has x) : |x| ≤ val a.cap := by
    rw [cap, val_max, val_neg, abs_le']
    exact ⟨le_max_of_le_right h.2, le_max_of_le_left (neg_le_neg h.1)⟩

def expon (a : Box) : Box :=
    ⟨if a.lo < -38*one then 0 else expDnN a.lo, expUpN (max (-38*one) a.hi)⟩

theorem Has.exp (h : a.Has x) : a.expon.Has (Real.exp x) := by
    refine ⟨?_, (exp_le_exp.mpr (h.2.trans (val_le (le_max_right _ _)))).trans
        (le_expUpN _)⟩
    simp only [expon]
    split
    · rw [val_zero]
      exact (exp_pos _).le
    exact (expDnN_le _).trans (exp_le_exp.mpr h.1)

def frac (p d : ℤ) : Box := ⟨p*one/d, -(-(p*one)/d)⟩

theorem rational (p : ℤ) {d : ℤ} (hd : 0 < d) : (frac p d).Has ((p : ℝ)/d) := by
    have k : val (p*one) = (p:ℝ) := by unfold val; push_cast; rw [one_eq]; ring
    exact ⟨(val_ediv_le _ hd).trans_eq (by rw [k]),
        le_trans (le_of_eq (by rw [k])) (le_val_ediv_up _ hd)⟩

theorem Has.integral {l r : ℝ} {f : ℝ → ℝ} (hw : a.Has (r-l)) (hl : l ≤ r)
        (hi : IntervalIntegrable f volume l r) (hf : ∀ x ∈ Icc l r, b.Has (f x)) :
        (a.times b).Has (∫ x in l..r, f x) := by
    have lower := intervalIntegral.integral_mono_on hl
        (continuous_const.intervalIntegrable l r) hi (fun x h => (hf x h).1)
    have upper := intervalIntegral.integral_mono_on hl hi
        (continuous_const.intervalIntegrable l r) (fun x h => (hf x h).2)
    rw [intervalIntegral.integral_const, smul_eq_mul] at lower upper
    exact ⟨(hw.mul (show b.Has (val b.lo) from
        ⟨le_rfl, ((hf l ⟨le_rfl,hl⟩).1.trans (hf l ⟨le_rfl,hl⟩).2)⟩)).1.trans lower,
        upper.trans (hw.mul (show b.Has (val b.hi) from
            ⟨(hf l ⟨le_rfl,hl⟩).1.trans (hf l ⟨le_rfl,hl⟩).2, le_rfl⟩)).2⟩

def quad (F : Box → Box) : ℕ → Box → Box → Box
    | 0, a, b => (b.minus a).times (F ⟨a.lo,b.hi⟩)
    | n+1, a, b =>
        let m := (a.plus b).half
        (quad F n a m).plus (quad F n m b)

theorem quad_spec (F : Box → Box) {f : ℝ → ℝ} (hf : Continuous f) (n : ℕ)
        (ha : a.Has x) (hb : b.Has y) (h : x ≤ y)
        (hF : ∀ q z, q.Has z → z ∈ Icc x y → (F q).Has (f z)) :
        (quad F n a b).Has (∫ z in x..y, f z) := by
    induction n generalizing a b x y with
    | zero =>
        exact (hb.sub ha).integral h (hf.intervalIntegrable _ _) fun z hz =>
            hF _ z ⟨ha.1.trans hz.1, hz.2.trans hb.2⟩ hz
    | succ n ih =>
        have hm := (ha.add hb).half
        have l : x ≤ (x+y)/2 := by linarith
        have r : (x+y)/2 ≤ y := by linarith
        rw [← intervalIntegral.integral_add_adjacent_intervals
            (hf.intervalIntegrable x ((x+y)/2)) (hf.intervalIntegrable _ y)]
        exact (ih ha hm l fun q z e t => hF q z e ⟨t.1,t.2.trans r⟩).add
            (ih hm hb r fun q z e t => hF q z e ⟨l.trans t.1,t.2⟩)

end Box

open Box

/-- The reference point, log normalizer, radius, bounds on three moments,
and the coefficient of the affine curvature minorant for the row. -/
structure Band where
    μ : ℤ
    A : ℤ
    r : ℤ
    T : ℤ
    E : ℤ
    V : ℤ
    K : ℤ

def band : Index → Band :=
    ![
        ⟨0,1995768518588,129742372078,582741163,340848605,4793870698,0⟩,
        ⟨7187515008388,1172748383843,164926744167,1781208837,406819303,4189139302,50577534878⟩,
        ⟨14573839426202,-1378419400761,194613558117,3650378605,461794884,2865327302,120946279056⟩,
        ⟨22330583546792,-5910961961401,219902325556,5882387209,505775349,1693247907,164926744167⟩,
        ⟨30594725382382,-12851023172508,241892558111,8741117441,538760698,956575117,164926744167⟩,
        ⟨39472198727706,-22774633967542,263882790667,12204579069,571746047,560750931,164926744167⟩]

def edge (i : Index) : ℤ := edges i 0 - edges i 2 + edges i 4
def start (i : Index) := if i = 0 then -edge 0 else edge (i-1)
def rest (i : Index) := ∑ j : Fin 13, |coefficient i j.succ.succ.succ|

def dec15 (n : ℤ) := frac n (10^15)
def curve (i : Index) (x : Box) : Box :=
    let a := dec15 (start i)
    let t := ((x.minus a).times (frac (2*10^15) (edge i-start i))).minus (pt one)
    let c := fun n => dec15 (coefficient i n)
    let second := (((t.plus t).times t).minus (pt one))
    let d := ((c 0).plus ((c 1).times t)).plus ((c 2).times second)
    (d.plus (symm (dec15 (rest i)).hi)).minus (pt (band i).μ)

def weight (i : Index) (x : Box) : Box :=
    (((pt 0).minus ((x.times x).times (frac 1 50))).minus (pt (band i).A)).expon

def sourceQuad (i : Index) (f : Box → Box) : Box :=
    Box.quad (fun x => (weight i x).times (f (curve i x))) 9 (dec15 (start i)) (dec15 (edge i))

def sourceOK (i : Index) : Bool :=
    let b := band i
    let m := sourceQuad i (fun _ => pt one)
    let u := sourceQuad i id
    let v := sourceQuad i (fun d => d.times d)
    decide (one-b.T ≤ m.lo ∧ m.hi ≤ one+b.T ∧ -b.E ≤ u.lo ∧ u.hi ≤ b.E ∧ v.hi ≤ b.V)

set_option maxHeartbeats 0 in
set_option maxRecDepth 4000 in
theorem source_checked (i : Index) : sourceOK i = true := by
    fin_cases i <;> decide +kernel

def lower (i : Index) := prev i 0
def upper (i : Index) := Reference.base i
def massFn (i : Index) (x : ℝ) := exp (0 - x*x*(1/50) - val (band i).A)
def dev (i : Index) (x : ℝ) := signal i 0 x - val (band i).μ

theorem order (i : Index) : lower i < upper i := by
    unfold lower upper
    linarith only [nominal_width i]

theorem scaledEnds (i : Index) :
        lower i = (start i : ℝ)/10^15 ∧ upper i = (edge i : ℝ)/10^15 := by
    have endEq (j : Index) : Reference.base j = (edge j : ℝ)/10^15 := by
        rw [← cut_zero]
        simp [cut,phasePoly,edge]
        ring
    simp only [lower,upper,prev,neg_zero,cut_zero,endEq,start]
    split <;> simp [neg_div]

theorem sheet (i : Index) :
        0 < edge i - start i ∧
        |coefficient i 0 * one - (band i).μ * 10^15| + size i * one ≤
            (band i).r * 10^15 ∧
        size i * 1000 ≤ 132 * 10^15 ∧ 0 ≤ (band i).K ∧
        (band i).r ≤ one/4 ∧ |(band i).μ| ≤ 37*one ∧ 0 ≤ (band i).V := by
    revert i
    decide +kernel

theorem dec15_spec (k : ℤ) : (dec15 k).Has ((k:ℝ)/10^15) := by
    have h := rational k (d := (10:ℤ)^15) (by norm_num)
    norm_num at h
    norm_num [dec15]
    exact h

theorem curve_spec (i : Index) {q : Box} {x : ℝ} (e : q.Has x)
        (h : x ∈ Icc (lower i) (upper i)) : (curve i q).Has (dev i x) := by
    let t := 2*(x-lower i)/(upper i-lower i)-1
    have a := (order i)
    have ht : t ∈ Icc (-1:ℝ) 1 := by
        have l := div_nonneg (show 0 ≤ 2*(x-lower i) by linarith only [h.1])
            (sub_pos.mpr a).le
        have r : 2*(x-lower i)/(upper i-lower i) ≤ 2 :=
            (div_le_iff₀ (sub_pos.mpr a)).mpr (by linarith only [h.2])
        unfold t
        constructor <;> linarith only [l,r]
    have el : (dec15 (start i)).Has (lower i) := (scaledEnds i).1.symm ▸ dec15_spec _
    have ht' := ((e.sub el).mul (rational (2*10^15) (sheet i).1)).sub Box.unit
    rw [show (x-lower i) * (↑(2*10^15:ℤ) / ↑(edge i-start i)) - 1 = t by
        unfold t
        rw [(scaledEnds i).1,(scaledEnds i).2,← sub_div,← Int.cast_sub,div_div_eq_mul_div]
        norm_num
        ring] at ht'
    let c := fun j => phasePoly (curves i j) 0
    have v (j : Fin 16) : (dec15 (coefficient i j)).Has (c j) := by
        rw [show c j = _ from scaled i j]
        exact dec15_spec _
    let tail := ∑ j : Fin 13, c j.succ.succ.succ * mode t j.succ.succ.succ
    have tailBound : |tail| ≤ (rest i : ℝ)/10^15 := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        simp only [rest, Int.cast_sum, Int.cast_abs, Finset.sum_div]
        refine Finset.sum_le_sum fun j _ => ?_
        rw [abs_mul,show c _ = _ from scaled i _,abs_div,
            abs_of_pos (by norm_num : (0:ℝ) < 10^15)]
        exact mul_le_of_le_one_right (by positivity) (mode_bound ht _)
    have value : signal i 0 x = c 0 + c 1*t + c 2*( (t+t)*t - 1) + tail := by
        simp only [signal,cut_zero]
        change (∑ j : Fin 16, c j * mode t j) = _
        rw [Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ]
        change c 0*1 + (c 1*t + (c 2*(2*t*t-1) + tail)) = _
        ring
    rw [dev,value]
    exact ((((v 0).add ((v 1).mul ht')).add ((v 2).mul
        (((ht'.add ht').mul ht').sub Box.unit))).add
            (symmetric (tailBound.trans (dec15_spec _).2))).sub (exactVal _)

@[fun_prop] theorem signal_cont (i : Index) : Continuous (signal i 0) := by
    unfold signal
    apply continuous_finset_sum
    intro j _
    exact continuous_const.mul ((Cal.mode_smooth _).continuous.comp (by fun_prop))

@[fun_prop] theorem dev_cont (i : Index) : Continuous (dev i) := by
    unfold dev
    fun_prop

@[fun_prop] theorem mass_cont (i : Index) : Continuous (massFn i) := by
    unfold massFn
    fun_prop

def avg (i : Index) (f : ℝ → ℝ) :=
    ∫ x in lower i..upper i, massFn i x * f (dev i x)

theorem source_spec (i : Index) {F : Box → Box} {f : ℝ → ℝ} (c : Continuous f)
        (p : ∀ q z, q.Has z → (F q).Has (f z)) : (sourceQuad i F).Has (avg i f) := by
    have lo : (dec15 (start i)).Has (lower i) := (scaledEnds i).1.symm ▸ dec15_spec _
    have hi : (dec15 (edge i)).Has (upper i) := (scaledEnds i).2.symm ▸ dec15_spec _
    refine quad_spec _ ((mass_cont i).mul (c.comp (dev_cont i))) _ lo hi (order i).le ?_
    intro q z hz h
    have g : (frac 1 50).Has (1/50) := by
        simpa using rational 1 (d := 50) (by norm_num)
    exact (((Box.zero.sub ((hz.mul hz).mul g)).sub (exactVal _)).exp).mul
        (p _ _ (curve_spec i hz h))

/-- A centered linear test on a signed copy of a band. The first exponential
converts between reference normalizers. The second bounds the remainder
after integrating the constant and linear terms of the tilted likelihood. -/
def test (i j : Index) (neg : Bool) (t : Box) (g : ℤ) : Box :=
    let a := band i
    let b := band j
    let d := (if neg then -b.μ else b.μ) - a.μ
    let z := t.minus (pt d)
    let D := pt z.cap
    let k := d-g
    let e := (pt (b.A-a.A)).plus ((pt d).times (t.minus (pt d).half))
    let f := (e.plus (D.times (pt b.r))).expon
    let m := (pt one).plus ((symm b.T).plus (z.times (symm b.E)))
    let main := e.expon.times (((pt k).times m).plus (symm b.E))
    let h := ((D.times D).plus (pt one)).half
    let rem : Box := ⟨-(halfUp one),h.hi⟩
    let a1 := (D.plus (pt b.r).half).hi
    let err := (((pt k).times rem).plus (symm a1)).times ⟨0,b.V⟩
    main.plus (f.times err)

def sumBox {n : ℕ} (f : Fin n → Box) : Box :=
    ⟨∑ j, (f j).lo, ∑ j, (f j).hi⟩

def balance (i : Index) (t : Box) (g : ℤ) : Box :=
    (test i 0 false t g).plus (sumBox fun j : Fin 5 =>
        (test i j.succ false t g).plus (test i j.succ true t g))

structure Cell where
    t : Box
    g : Box

def Cell.ok (i : Index) (c : Cell) : Bool :=
    decide (c.t.lo ≤ c.t.hi ∧ 0 ≤ (balance i c.t c.g.lo).lo ∧
        (balance i c.t c.g.hi).hi ≤ 0)

def cost (u : Box) (c : Cell) : Box :=
    let z := c.t.minus u
    let w := z.times z
    let a := (w.minus (pt one)).times
        (c.g.times (c.g.minus (u.plus u)))
    let h := a.half.minus ((z.plus z).times c.g)
    let p := ((pt 0).minus w.half).expon
    (pt (c.t.hi - c.t.lo)).times (p.times h)

def bill (u : Box) : List Cell → ℤ
    | [] => 0
    | c :: cs => (cost u c).lo + bill u cs

def valid (i : Index) (l r : ℤ) : List Cell → Bool
    | [] => decide (l = r)
    | c :: cs => decide (l = c.t.lo) && c.ok i && valid i c.t.hi r cs

theorem join {i : Index} {l m r : ℤ} {a b : List Cell}
        (h : valid i l m a = true) (k : valid i m r b = true) :
        valid i l r (a ++ b) = true := by
    induction a generalizing l with
    | nil =>
        simp only [valid,decide_eq_true_eq] at h
        exact h.symm ▸ k
    | cons c cs ih =>
        simp only [valid, List.cons_append, Bool.and_eq_true] at h ⊢
        exact ⟨h.1, ih h.2⟩

def pivot : Index → ℤ :=
    ![266081813922,300377929069,329408914981,351667445859,368697481055,382678686573]

def phiZero : Box := ⟨438641675671,438641676771⟩

def works (i : Index) (cs : List Cell) (a b : ℤ) : Bool :=
    decide (66190599993 + mulUp (band i).K (pivot i-a) ≤
        (phiZero.times (pt (bill ⟨a,b⟩ cs))).lo)

def covers (i : Index) (cs : List Cell) : List ℤ → Prop
    | [] | [_] => True
    | a :: b :: xs => works i cs a b = true ∧ covers i cs (b :: xs)

theorem radius (i : Index) :
        |center i - val (band i).μ| + amplitude i ≤ val (band i).r ∧
        amplitude i ≤ 0.132 ∧ val (band i).r ≤ 0.25 ∧
        |val (band i).μ| ≤ 37 ∧ 0 ≤ val (band i).K := by
    obtain ⟨_,a,b,c,d,e,_⟩ := sheet i
    have a' : |(coefficient i 0 : ℝ)*2^40 - (band i).μ*10^15| + (size i:ℝ)*2^40 ≤
            (band i).r*10^15 := by
        rw [← one_eq]
        exact_mod_cast a
    have b' : (size i:ℝ)*1000 ≤ 132*10^15 := by exact_mod_cast b
    have e' : |((band i).μ : ℝ)| ≤ 37*2^40 := by rw [← one_eq]; exact_mod_cast e
    have j : val (band i).r ≤ 0.25 := (val_le d).trans (by norm_num [val,one])
    refine ⟨?_,?_,j,?_,val_nonneg c⟩
    · rw [Panel.center,scaled,amp_scaled,val,val]
      have q := (abs_le.mp (show |(coefficient i 0 : ℝ)*2^40 - (band i).μ*10^15| ≤
          (band i).r*10^15 - (size i:ℝ)*2^40 from le_sub_iff_add_le.mpr a'))
      rw [← le_sub_iff_add_le,abs_le]
      constructor <;> linarith only [q.1,q.2]
    · rw [amp_scaled]
      linarith only [b']
    rw [val,abs_div,abs_of_pos (by norm_num : (0:ℝ) < 2^40)]
    linarith only [e']

theorem dev_bound (i : Index) {x : ℝ} (h : x ∈ Icc (lower i) (upper i)) :
        |dev i x| ≤ val (band i).r := by
    rw [dev, ← sub_add_sub_cancel (signal i 0 x) (center i)]
    exact (abs_add_le _ _).trans ((add_le_add (range_signal i h) le_rfl).trans
        ((add_comm _ _).trans_le (radius i).1))

theorem moments (i : Index) (checked : sourceOK i = true) :
        (symm (band i).T).Has (avg i (fun _ => 1) - 1) ∧
        |avg i id| ≤ val (band i).E ∧
        (⟨0,(band i).V⟩ : Box).Has (avg i (fun x => x*x)) := by
    simp only [sourceOK,decide_eq_true_eq] at checked
    obtain ⟨l,r,u,v,w⟩ := checked
    have a := source_spec i (F := fun _ => pt one) (continuous_const (y := (1:ℝ)))
        (fun _ _ _ => Box.unit)
    have b := source_spec i (F := id) continuous_id (fun _ _ h => h)
    have c := source_spec i (F := fun d => d.times d) (continuous_id.mul continuous_id)
        (fun _ _ h => h.mul h)
    have lo := (val_le l).trans a.1
    have hi := a.2.trans (val_le r)
    rw [val_sub,val_one] at lo
    rw [val_add,val_one] at hi
    refine ⟨symmetric (abs_le.mpr ⟨by linarith only [lo],by linarith only [hi]⟩),
        abs_le.mpr ⟨?_,b.2.trans (val_le v)⟩,?_,c.2.trans (val_le w)⟩
    · rw [← val_neg]
      exact (val_le u).trans b.1
    rw [val_zero]
    exact intervalIntegral.integral_nonneg (order i).le fun x _ =>
        mul_nonneg (exp_pos _).le (mul_self_nonneg _)

private theorem decreasing {f f' : ℝ → ℝ} {x : ℝ} (hx : 0 ≤ x)
        (d : ∀ y, HasDerivAt f (f' y) y) (h : ∀ y, 0 ≤ y → f' y ≤ 0) :
        f x ≤ f 0 := by
    rcases hx.eq_or_lt with b|b
    · rw [b]
    obtain ⟨z,hz,k⟩ := exists_hasDerivAt_eq_slope f f' b
        (continuous_iff_continuousAt.mpr fun y => (d y).continuousAt).continuousOn
        (fun y _ => d y)
    apply sub_nonpos.mp
    have a := (div_le_iff₀ (sub_pos.mpr b)).mp
        (show (f x - f 0) / (x - 0) ≤ 0 from k ▸ h z hz.1.le)
    simpa using a

private theorem exp_linear (x : ℝ) :
        exp x ≤ 1 + x + exp |x| * x^2/2 := by
    rcases le_total 0 x with p|p
    · have e := decreasing (f := fun y => exp y*(1-y^2/2) - (1+y))
          (f' := fun y => exp y*(1-y^2/2-y)-1) p (by
              intro y
              convert (((Real.hasDerivAt_exp y).mul
                  ((((hasDerivAt_id' y).pow 2).div_const 2).const_sub 1)).sub
                    ((hasDerivAt_id' y).const_add 1)) using 1
              simp only [Pi.pow_apply]
              ring) (by
              intro y _
              have a := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (-y))
                  (exp_pos y).le
              rw [← exp_add,add_neg_cancel,exp_zero] at a
              nlinarith only [a, mul_nonneg (exp_pos y).le (sq_nonneg y)])
      rw [abs_of_nonneg p]
      simp only [exp_zero] at e
      linarith only [e]
    have e := decreasing (f := fun y => exp (-y) - (1-y+y^2/2))
        (f' := fun y => -exp (-y) + 1-y) (neg_nonneg.mpr p) (by
            intro y
            convert ((hasDerivAt_id' y).neg.exp.sub
                (((hasDerivAt_id' y).const_sub 1).add
                    (((hasDerivAt_id' y).pow 2).div_const 2))) using 1
            simp only [Pi.neg_apply]
            ring) (by intro y _; linarith only [Real.add_one_le_exp (-y)])
    simp only [neg_neg, neg_zero, exp_zero] at e
    linarith only [e,mul_le_mul_of_nonneg_right (one_le_exp (abs_nonneg x)) (sq_nonneg x)]

def likelihood (z x : ℝ) := exp (z*x-x^2/2)

theorem likelihood_bounds {z x D r : ℝ} (hz : |z| ≤ D) (hx : |x| ≤ r) :
        let p := likelihood z x
        let w := exp (D*r)*(x*x)
        (-1/2)*w ≤ p-1-z*x ∧ p-1-z*x ≤ ((D*D+1)/2)*w ∧
        |x*(p-1)| ≤ (D+r/2)*w := by
    have hn := (abs_nonneg _).trans hz
    have hr := (abs_nonneg _).trans hx
    have h := mul_le_mul hz hx (abs_nonneg _) hn
    rw [← abs_mul] at h
    have ha := exp_le_exp.mpr h
    have p := one_le_exp (mul_nonneg hn hr)
    have t := Real.add_one_le_exp (z*x-x^2/2)
    have q : likelihood z x ≤ exp (z*x) :=
        exp_le_exp.mpr (sub_le_self _ (by positivity))
    have u := mul_le_mul_of_nonneg_right p (sq_nonneg x)
    have v := mul_le_mul ha (show (z*x)^2 ≤ D^2*x^2 by
        rw [mul_pow]
        exact mul_le_mul_of_nonneg_right (sq_le_sq.mpr (hz.trans (le_abs_self _)))
            (sq_nonneg _)) (sq_nonneg _) (exp_pos _).le
    have c : |likelihood z x - 1| ≤ (D+r/2)*exp (D*r)*|x| := by
        have g := mul_le_mul_of_nonneg_right hz (abs_nonneg x)
        rw [← abs_mul] at g
        have f := mul_le_mul_of_nonneg_right hx (abs_nonneg x)
        rw [← sq, sq_abs] at f
        rw [abs_le]
        constructor
        · have e := mul_le_mul_of_nonneg_right p
              (show 0 ≤ (D+r/2)*|x| by positivity)
          unfold likelihood
          linarith only [e,t,(abs_le.mp g).1,f]
        have e := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (-(z*x))) (exp_pos (z*x)).le
        rw [← exp_add,add_neg_cancel,exp_zero] at e
        have j := mul_le_mul ((le_abs_self (z*x)).trans g)
            ((exp_le_exp.mpr (le_abs_self _)).trans ha) (exp_pos _).le (by positivity)
        linarith only [q,e,j,show 0 ≤ r*exp (D*r)*|x| by positivity]
    dsimp only
    refine ⟨?_,?_,?_⟩
    · unfold likelihood
      linarith only [t,u]
    · linarith only [q,exp_linear (z*x),v,mul_nonneg (exp_pos (D*r)).le (sq_nonneg x)]
    rw [abs_mul]
    refine (mul_le_mul_of_nonneg_left c (abs_nonneg x)).trans_eq ?_
    rw [show |x| *((D+r/2)*exp (D*r)*|x|) = (D+r/2)*exp (D*r)*|x|^2 by ring,sq_abs]
    ring

theorem avg_mono (i : Index) {f g : ℝ → ℝ} (cf : Continuous f) (cg : Continuous g)
        (h : ∀ x, |x| ≤ val (band i).r → f x ≤ g x) : avg i f ≤ avg i g :=
    intervalIntegral.integral_mono_on (order i).le
        (((mass_cont i).mul (cf.comp (dev_cont i))).intervalIntegrable _ _)
        (((mass_cont i).mul (cg.comp (dev_cont i))).intervalIntegrable _ _)
        fun _ hx => mul_le_mul_of_nonneg_left (h _ (dev_bound i hx)) (exp_pos _).le

theorem avg_mul (i : Index) (c : ℝ) (f : ℝ → ℝ) :
        avg i (fun x => c*f x) = c*avg i f := by
    unfold avg
    rw [← intervalIntegral.integral_const_mul]
    simp only [mul_left_comm (massFn i _) c]

theorem avg_add (i : Index) {f g : ℝ → ℝ} (cf : Continuous f) (cg : Continuous g) :
        avg i (fun x => f x + g x) = avg i f + avg i g := by
    unfold avg
    simp only [mul_add]
    exact intervalIntegral.integral_add
        (((mass_cont i).mul (cf.comp (dev_cont i))).intervalIntegrable _ _)
        (((mass_cont i).mul (cg.comp (dev_cont i))).intervalIntegrable _ _)

/-- Express a bounded remainder as a coefficient times the second moment. -/
theorem factor (i : Index) {f : ℝ → ℝ} (cf : Continuous f) {A B C : ℝ}
        (ha : A ≤ B) (hc : 0 ≤ C)
        (h : ∀ x, |x| ≤ val (band i).r →
            A*(C*(x*x)) ≤ f x ∧ f x ≤ B*(C*(x*x))) :
        ∃ u ∈ Icc A B, avg i f = u*(C*avg i (fun x => x*x)) := by
    have l := avg_mono i (f := fun x => A*(C*(x*x))) (by fun_prop) cf
        fun x b => (h x b).1
    have r := avg_mono i (g := fun x => B*(C*(x*x))) cf (by fun_prop)
        fun x b => (h x b).2
    rw [avg_mul,avg_mul] at l r
    have p : 0 ≤ C*avg i (fun x => x*x) :=
        mul_nonneg hc (intervalIntegral.integral_nonneg (order i).le fun _ _ =>
            mul_nonneg (exp_pos _).le (mul_self_nonneg _))
    rcases p.eq_or_lt with e|e
    · rw [← e,mul_zero] at l r
      exact ⟨A,⟨le_rfl,ha⟩,by rw [← e,mul_zero,le_antisymm r l]⟩
    exact ⟨_,⟨(le_div_iff₀ e).mpr l,(div_le_iff₀ e).mpr r⟩,
        (div_mul_cancel₀ _ e.ne').symm⟩

def sign (n : Bool) : ℝ := if n then -1 else 1

theorem sign_abs (n : Bool) (x : ℝ) : |sign n * x| = |x| := by
    cases n <;> simp [sign]

theorem moment_expansion (j : Index) (neg : Bool) (k z D : ℝ) (hz : |z| ≤ D) :
        let r := val (band j).r
        let m := avg j (fun _ => 1)
        let s := sign neg * avg j id
        let v := avg j (fun x => x*x)
        ∃ p q : ℝ, p ∈ Icc (-1/2) ((D*D+1)/2) ∧ |q| ≤ D+r/2 ∧
            avg j (fun x => (k+sign neg*x)*likelihood z (sign neg*x)) =
                k*(m+z*s)+s + (k*p+q)*(exp (D*r)*v) := by
    let r := val (band j).r
    have hr : 0 ≤ r := (abs_nonneg _).trans
        (dev_bound j (left_mem_Icc.mpr (order j).le))
    have hd := (abs_nonneg _).trans hz
    let X := fun x => sign neg*x
    let p := fun x => likelihood z (X x) - 1 - z*X x
    let q := fun x => X x*(likelihood z (X x)-1)
    have cp : Continuous p := by unfold p likelihood X; fun_prop
    have cq : Continuous q := by unfold q likelihood X; fun_prop
    have bounds (x : ℝ) (h : |x| ≤ r) :
            let w := exp (D*r)*(x*x)
            (-1/2)*w ≤ p x ∧ p x ≤ ((D*D+1)/2)*w ∧
            |q x| ≤ (D+r/2)*w := by
        have t := likelihood_bounds hz (show |X x| ≤ r by simpa only [X,sign_abs] using h)
        have e : X x*X x = x*x := by cases neg <;> simp [X,sign]
        dsimp only at t
        rw [e] at t
        exact t
    obtain ⟨a,ha,ea⟩ := factor j cp (A := -1/2) (B := (D*D+1)/2)
        (by nlinarith) (exp_pos (D*r)).le fun x h => ⟨(bounds x h).1,(bounds x h).2.1⟩
    obtain ⟨b,hb,eb⟩ := factor j cq (A := -(D+r/2)) (B := D+r/2)
        (by linarith) (exp_pos (D*r)).le (fun x h => by
            rw [neg_mul]
            exact abs_le.mp (bounds x h).2.2)
    refine ⟨a,b,ha,abs_le.mpr hb,?_⟩
    have cx : Continuous X := by unfold X; fun_prop
    have eq : (fun x => (k+sign neg*x)*likelihood z (sign neg*x)) =
            fun x => (k*((1+z*X x)+p x)) + (X x+q x) := by
        funext x
        unfold p q X
        ring
    have sx : avg j X = sign neg * avg j id := avg_mul j _ id
    rw [eq,avg_add j (by fun_prop) (by fun_prop),avg_mul,
        avg_add j (by fun_prop) cp,avg_add j continuous_const (by fun_prop),
        avg_mul,avg_add j cx cq,ea,eb,sx]
    ring

def displacement (i j : Index) (n : Bool) :=
    (if n then -(band j).μ else (band j).μ) - (band i).μ

def logWeight (i j : Index) (n : Bool) (t : ℝ) :=
    let d := val (displacement i j n)
    val (band j).A-val (band i).A + d*(t-d/2)

def normalized (i j : Index) (n : Bool) (t g : ℝ) :=
    let d := val (displacement i j n)
    exp (logWeight i j n t) * avg j
        (fun x => (d-g+sign n*x)*likelihood (t-d) (sign n*x))

theorem test_spec (i j : Index) (n : Bool) {t : ℝ} {T : Box} (ht : T.Has t)
        (g : ℤ) (checked : sourceOK j = true) :
        (test i j n T g).Has (normalized i j n t (val g)) := by
    let d := displacement i j n
    let D := (T.minus (pt d)).cap
    have z := ht.sub (exactVal d)
    have k := (exactVal d).sub (exactVal g)
    have w := ((exactVal (band j).A).sub (exactVal (band i).A)).add
        ((exactVal d).mul (ht.sub (exactVal d).half))
    obtain ⟨m,s,v⟩ := moments j checked
    have hs := symmetric (show |sign n * avg j id| ≤ val (band j).E by rw [sign_abs]; exact s)
    obtain ⟨p,q,hp,hq,e⟩ := moment_expansion j n (val d-val g) _ _ z.abs
    have a := ((exactVal D).mul (exactVal D)).add Box.unit
    have b := (exactVal D).add (exactVal (band j).r).half
    have pp : (⟨-(halfUp one),((((pt D).times (pt D)).plus (pt one)).half).hi⟩ : Box).Has p := by
        refine ⟨?_,hp.2.trans a.half.2⟩
        simp only [val_neg]
        have f := le_halfUp one
        rw [val_one] at f
        linarith only [f,hp.1]
    have q' := symmetric (hq.trans b.2)
    have l := w.exp.mul ((k.mul (Box.unit.add (m.add (z.mul hs)))).add hs)
    have s' := (w.add ((exactVal D).mul (exactVal (band j).r))).exp.mul
        (((k.mul pp).add q').mul v)
    have z' := l.add s'
    rw [exp_add _ (val D * val (band j).r)] at z'
    unfold normalized
    dsimp only
    rw [e]
    convert z' using 1
    unfold D d logWeight
    dsimp only
    ring

def receiver (y : ℝ) := fixedTotal true y / fixedTotal false y

def density (i : Index) (t : ℝ) :=
    phi 0/5 * phi 0 * exp (val (band i).A - t^2/2)

theorem density_pos (i : Index) (t : ℝ) : 0 < density i t :=
    mul_pos (mul_pos (div_pos (phi_pos _) (by norm_num)) (phi_pos _)) (exp_pos _)

theorem term_formula (f : Bool) (j : Index) (y : ℝ) :
        fixedTerm f j y =
            ∫ x in lower j..upper j, (phi 0 / 5 * exp (-(x^2/50))) *
                ((if f then signal j 0 x else 1) * phi (y - signal j 0 x)) := by
    rw [intervalIntegral.integral_of_le (order j).le, integral_Ioc_eq_integral_Ioo,
        fixedTerm,setIntegral_source _ measurableSet_Ioo]
    simp only [source_pdf_exp,lower,upper]

theorem term_cont (f : Bool) (j : Index) : Continuous (fixedTerm f j) := by
    have h := funext (term_formula f j)
    rw [h]
    apply intervalIntegral.continuous_parametric_intervalIntegral_of_continuous _
        continuous_const
    cases f <;> simp only [if_true, Bool.false_eq_true, if_false] <;>
        fun_prop

theorem total_cont (f : Bool) : Continuous (fixedTotal f) := by
    unfold fixedTotal
    refine (term_cont f 0).add (continuous_finset_sum _ fun j _ => ?_)
    exact (term_cont f _).add
        (continuous_const.mul ((term_cont f _).comp continuous_id.neg))

theorem term_pos (j : Index) (y : ℝ) : 0 < fixedTerm false j y := by
    rw [term_formula,intervalIntegral.integral_of_le (order j).le]
    let F := fun x => phi 0/5 * exp (-(x^2/50)) * (1 * phi (y - signal j 0 x))
    have h (x : ℝ) : 0 < F x :=
        mul_pos (mul_pos (div_pos (phi_pos _) (by norm_num)) (exp_pos _))
            (mul_pos zero_lt_one (phi_pos _))
    have c : Continuous F := by unfold F; fun_prop
    change 0 < ∫ x in Ioc (lower j) (upper j), F x
    rw [setIntegral_pos_iff_support_of_nonneg_ae
        (Filter.Eventually.of_forall fun x => (h x).le)
        (c.integrableOn_Icc.mono_set Ioc_subset_Icc_self)]
    rw [show Function.support F = univ from Set.eq_univ_of_forall fun x => (h x).ne',
        univ_inter,Real.volume_Ioc]
    exact ENNReal.ofReal_pos.mpr (sub_pos.mpr (order j))

theorem total_pos (y : ℝ) : 0 < fixedTotal false y := by
    simp only [fixedTotal,Bool.false_eq_true,if_false,one_mul]
    exact add_pos_of_pos_of_nonneg (term_pos _ _)
        (Finset.sum_nonneg fun _ _ => add_nonneg (term_pos _ _).le (term_pos _ _).le)

theorem term_bound (j : Index) (y : ℝ) :
        |fixedTerm true j y| ≤ 38 * fixedTerm false j y := by
    rw [term_formula,term_formula]
    simp only [if_true,Bool.false_eq_true,if_false,one_mul]
    rw [← intervalIntegral.integral_const_mul,abs_le,← intervalIntegral.integral_neg]
    have h (x : ℝ) (hx : x ∈ Icc (lower j) (upper j)) :
            |signal j 0 x| ≤ 38 := by
        have d := dev_bound j hx
        obtain ⟨_,_,r,s,_⟩ := radius j
        unfold dev at d
        linarith only [d,r,s,abs_sub_abs_le_abs_sub (signal j 0 x) (val (band j).μ)]
    constructor <;> apply intervalIntegral.integral_mono_on (order j).le
    all_goals try exact Continuous.intervalIntegrable (by fun_prop) _ _
    all_goals
        intro x hx
        have d := mul_le_mul_of_nonneg_left
            (mul_le_mul_of_nonneg_right (h x hx) (phi_pos (y-signal j 0 x)).le)
            (mul_pos (div_pos (phi_pos 0) (by norm_num : (0:ℝ) < 5)) (exp_pos (-(x^2/50)))).le
        have a := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
            (le_abs_self (signal j 0 x)) (phi_pos (y-signal j 0 x)).le)
            (mul_pos (div_pos (phi_pos 0) (by norm_num : (0:ℝ) < 5)) (exp_pos (-(x^2/50)))).le
        have b := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
            (neg_le_abs (signal j 0 x)) (phi_pos (y-signal j 0 x)).le)
            (mul_pos (div_pos (phi_pos 0) (by norm_num : (0:ℝ) < 5)) (exp_pos (-(x^2/50)))).le
        linarith only [d,a,b]

theorem receiver_moderate : Moderate receiver := by
    refine ⟨((total_cont true).div (total_cont false) (fun y => (total_pos y).ne')).measurable,
        38,0,by norm_num,fun y => ?_⟩
    rw [receiver,zero_mul,exp_zero,mul_one,abs_div,abs_of_pos (total_pos y),
        div_le_iff₀ (total_pos y)]
    simp only [fixedTotal,if_true,Bool.false_eq_true,if_false,one_mul,neg_one_mul,
        mul_add, Finset.mul_sum]
    refine (abs_add_le _ _).trans (add_le_add (term_bound _ _)
        ((Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)))
    refine (abs_add_le _ _).trans (add_le_add (term_bound _ _) ?_)
    rw [abs_neg]
    exact term_bound _ _

def signedTerm (j : Index) (n : Bool) (y g : ℝ) :=
    sign n * fixedTerm true j (sign n*y) - g * fixedTerm false j (sign n*y)

set_option maxHeartbeats 700000 in
theorem signed_eq (i j : Index) (n : Bool) (t g : ℝ) :
        signedTerm j n (val (band i).μ+t) (val (band i).μ+g) =
            density i t * normalized i j n t g := by
    unfold signedTerm normalized avg
    dsimp only
    rw [term_formula,term_formula,← intervalIntegral.integral_const_mul,
        ← intervalIntegral.integral_const_mul,← intervalIntegral.integral_sub,
        ← intervalIntegral.integral_const_mul,← intervalIntegral.integral_const_mul]
    · apply intervalIntegral.integral_congr
      intro x _
      have eq := phi_exp (sign n*(val (band i).μ+t) - signal j 0 x)
      dsimp only
      rw [eq]
      let d := val (displacement i j n)
      have ex :
              exp (val (band i).A - t^2/2) * exp (logWeight i j n t) *
              exp (0 - x*x*(1/50) - val (band j).A) *
              likelihood (t-d) (sign n * dev j x) =
              exp (-(x^2/50)) * exp (-((sign n*(val (band i).μ+t) - signal j 0 x)^2/2)) := by
          unfold likelihood
          simp only [← exp_add]
          congr 1
          unfold d logWeight dev displacement
          cases n <;> simp only [sign,if_true,Bool.false_eq_true,if_false,val_neg,val_sub] <;> ring
      have lin : d-g+sign n*dev j x = sign n*signal j 0 x - (val (band i).μ+g) := by
          unfold d dev displacement
          cases n <;> simp only [sign,if_true,Bool.false_eq_true,if_false,val_neg,val_sub] <;> ring
      unfold density massFn
      simp only [if_true,Bool.false_eq_true,if_false]
      convert congrArg (fun z => phi 0/5*phi 0*(d-g+sign n*dev j x)*z) ex.symm using 1
      · rw [lin]
        ring
      unfold d
      ring
    all_goals
        simp only [if_true,Bool.false_eq_true,if_false]
        exact Continuous.intervalIntegrable (by fun_prop) _ _

theorem sum_spec {n : ℕ} {f : Fin n → Box} {g : Fin n → ℝ}
        (h : ∀ j, (f j).Has (g j)) : (sumBox f).Has (∑ j, g j) := by
    simp only [Has,sumBox,val,Int.cast_sum,Finset.sum_div]
    exact ⟨Finset.sum_le_sum fun j _ => (h j).1,Finset.sum_le_sum fun j _ => (h j).2⟩

def total (i : Index) (t g : ℝ) :=
    normalized i 0 false t g + ∑ j : Fin 5,
        (normalized i j.succ false t g + normalized i j.succ true t g)

theorem total_eq (i : Index) (t g : ℝ) :
        let y := val (band i).μ + t
        fixedTotal true y - (val (band i).μ + g) * fixedTotal false y =
            density i t * total i t g := by
    dsimp only
    unfold total
    rw [mul_add,Finset.mul_sum]
    simp only [mul_add,← signed_eq,fixedTotal,Finset.mul_sum,signedTerm,sign,if_true,
        Bool.false_eq_true,if_false,one_mul,neg_one_mul]
    rw [add_sub_add_comm,← Finset.sum_sub_distrib]
    congr 1
    refine Finset.sum_congr rfl fun j _ => ?_
    ring

variable (checked : ∀ j : Index, sourceOK j = true)

include checked in
theorem cell_spec (i : Index) (c : Cell) (h : c.ok i = true) {t : ℝ} (p : c.t.Has t) :
        c.g.Has (receiver (val (band i).μ+t) - val (band i).μ) := by
    simp only [Cell.ok,decide_eq_true_eq] at h
    have b (g : ℤ) : (balance i c.t g).Has (total i t (val g)) :=
        (test_spec i 0 false p g (checked _)).add (sum_spec fun j : Fin 5 =>
            (test_spec i j.succ false p g (checked _)).add
                (test_spec i j.succ true p g (checked _)))
    have e := total_eq i t
    have d := total_pos (val (band i).μ+t)
    unfold receiver Has
    rw [le_sub_iff_add_le,sub_le_iff_le_add,le_div_iff₀ d,div_le_iff₀ d]
    have l := mul_nonneg (density_pos i t).le
        (val_zero.symm.trans_le ((val_le h.2.1).trans (b c.g.lo).1))
    have u := mul_le_mul_of_nonneg_left
        ((b c.g.hi).2.trans (val_le h.2.2)) (density_pos i t).le
    rw [val_zero] at u
    constructor <;> linarith only [e (val c.g.lo),e (val c.g.hi),l,u]

def increment (i : Index) (u z : ℝ) :=
    let g := receiver (val (band i).μ + u + z) - val (band i).μ
    (z*z-1)*(g*(g-(u+u)))/2 - (z+z)*g

theorem increment_int (i : Index) (u : ℝ) : Integrable (increment i u) noise := by
    let k := moderate_const (val (band i).μ)
    have g := (receiver_moderate.translate (val (band i).μ + u)).sub k
    have a := (moderate_id.mul moderate_id).sub (moderate_const 1)
    exact (((a.mul (g.mul (g.sub (moderate_const (u+u))))).div_const 2).sub
        ((moderate_id.add moderate_id).mul g)).integrable 0 1

def scoreFn (i : Index) (u z : ℝ) := exp (0-z*z/2) * increment i u z

theorem score_int (i : Index) (u : ℝ) : Integrable (scoreFn i u) volume := by
    have h := (Lateral.Budget.normal_int (increment_int i u)).const_mul (phi 0)⁻¹
    refine h.congr (.of_forall fun z => ?_)
    dsimp only
    rw [scoreFn,phi_exp z, ← mul_assoc,← mul_assoc, inv_mul_cancel₀ (phi_pos _).ne',one_mul]
    rw [zero_sub,pow_two]

include checked in
theorem cost_spec (i : Index) (c : Cell) (h : c.ok i = true) {u : ℝ} {U : Box}
        (hu : U.Has u) :
        (cost U c).Has (∫ z in val c.t.lo-u..val c.t.hi-u, scoreFn i u z) := by
    have o := (of_decide_eq_true h : c.t.lo ≤ c.t.hi ∧ _).1
    have f : (pt (c.t.hi-c.t.lo)).Has (val c.t.hi-val c.t.lo) := by
        rw [← val_sub]
        exact exactVal _
    rw [← intervalIntegral.integral_comp_sub_right]
    let Z := c.t.minus U
    let W := Z.times Z
    let P := ((pt 0).minus W.half).expon
    let A := (W.minus (pt one)).times (c.g.times (c.g.minus (U.plus U)))
    let H := A.half.minus ((Z.plus Z).times c.g)
    have b := Box.Has.integral (b := P.times H) f (val_le o)
        (((score_int i u).comp_sub_right u).intervalIntegrable) (by
            intro t ht
            have z := Box.Has.sub (show c.t.Has t from ht) hu
            have q := z.mul z
            have g := cell_spec checked i c h (t := t) ht
            have m := ((q.sub Box.unit).mul (g.mul (g.sub (hu.add hu)))).half.sub
                ((z.add z).mul g)
            dsimp only [scoreFn,increment]
            rw [add_assoc,add_sub_cancel]
            exact (Box.zero.sub q.half).exp.mul m)
    exact b

include checked in
theorem bill_spec (i : Index) (cs : List Cell) {l r : ℤ} (h : valid i l r cs = true)
        {u : ℝ} {U : Box} (hu : U.Has u) :
        val (bill U cs) ≤ ∫ z in val l-u..val r-u, scoreFn i u z := by
    induction cs generalizing l with
    | nil =>
        simp only [valid,decide_eq_true_eq] at h
        simp [h,bill]
    | cons c cs ih =>
        simp only [valid,Bool.and_eq_true,decide_eq_true_eq] at h
        rw [h.1.1,bill,val_add]
        refine (add_le_add (cost_spec checked i c h.1.2 hu).1 (ih h.2)).trans_eq ?_
        exact intervalIntegral.integral_add_adjacent_intervals
            (score_int i u).intervalIntegrable (score_int i u).intervalIntegrable

def tail (z : ℝ) := (tilt 5 z + tilt (-5) z)*0.0001

theorem tail_int : Integrable tail noise ∧ (∫ z, tail z ∂noise) = 0.0002 := by
    have h (v : ℝ) : (∫ z, tilt v z ∂noise) = 1 := by
        have k := smooth_eq (f := fun _ => (1:ℝ)) measurable_const v
        simpa [smooth] using k
    have a (v : ℝ) : Integrable (tilt v) noise := (moderate_tilt _).integrable _ _
    refine ⟨((a 5).add (a (-5))).mul_const _,?_⟩
    unfold tail
    rw [integral_mul_const, integral_add (a _) (a _),h,h]
    norm_num

theorem tail_nonneg (z : ℝ) : 0 ≤ tail z :=
    mul_nonneg (add_nonneg (exp_pos _).le (exp_pos _).le) (by norm_num)

theorem tail_estimate {z : ℝ} (hz : 5.5 ≤ |z|) : z^2 ≤ tail z := by
    have h (x : ℝ) (a : 5.5 ≤ x) : x^2 ≤ tilt 5 x * 0.0001 := by
        have q : (1000:ℝ) ≤ exp 7.5 := by exp_bound
        have r : x*100 ≤ exp (5*x/2 - 5^2/4) := by
            rw [show 5*x/2 - 5^2/4 = 7.5 + 2.5*(x-5.5) by ring,exp_add]
            have b := mul_le_mul q (Real.add_one_le_exp (2.5*(x-5.5)))
                (by linarith) (exp_pos _).le
            linarith only [a,b]
        have k := mul_self_le_mul_self (by linarith) r
        rw [← exp_add,show 5*x/2 - 5^2/4 + (5*x/2 - 5^2/4) = 5*x - 5^2/2 by ring] at k
        unfold tilt
        linarith only [k]
    have p := h _ hz
    rw [sq_abs] at p
    unfold tail
    rcases le_total 0 z with k|k
    · rw [abs_of_nonneg k] at p
      exact p.trans (mul_le_mul_of_nonneg_right
          (le_add_of_nonneg_right (exp_pos _).le) (by norm_num))
    rw [abs_of_nonpos k,show tilt 5 (-z) = tilt (-5) z by unfold tilt; congr 1; ring] at p
    exact p.trans (mul_le_mul_of_nonneg_right
        (le_add_of_nonneg_left (exp_pos _).le) (by norm_num))

theorem tail_paid (i : Index) {u z : ℝ} (hu : |u| ≤ 0.5) (h : 5.5 ≤ |z|) :
        0 ≤ increment i u z + tail z := by
    let g := receiver (val (band i).μ+u+z) - val (band i).μ
    have a := (sq_le_sq.mpr (show |u| ≤ |(0.5:ℝ)| by
        rwa [abs_of_pos (by norm_num : (0:ℝ)<0.5)]))
    have b : 5.5^2 ≤ z^2 := by simpa using pow_le_pow_left₀ (by norm_num) h 2
    have r : 0 ≤ z*z-1 := by nlinarith only [b]
    have w := mul_nonneg r (sq_nonneg (g-2*u))
    have v := mul_le_mul_of_nonneg_left a r
    have d := mul_nonneg (show 0 ≤ z*z-2 by nlinarith only [b]) (sq_nonneg g)
    change 0 ≤ (z*z-1)*(g*(g-(u+u)))/2 - (z+z)*g + tail z
    linarith only [w,v,d,sq_nonneg (z*g-8),b,tail_estimate h]

theorem full_integral (i : Index) {u : ℝ} (hu : |u| ≤ 0.5) :
        phi 0 * (∫ z in -6-u..6-u, scoreFn i u z)
        ≤ (∫ z, increment i u z ∂noise) + 0.0002 := by
    let F := fun z => phi z * increment i u z
    let G := fun z => phi z * tail z
    let S := Ioc (-6-u) (6-u)
    have f : Integrable F volume := Lateral.Budget.normal_int (increment_int i u)
    have g : Integrable G volume := Lateral.Budget.normal_int tail_int.1
    have hs : MeasurableSet S := measurableSet_Ioc
    have eq : F = fun z => phi 0 * scoreFn i u z := by
        funext z
        unfold F scoreFn
        rw [phi_exp z,zero_sub,pow_two,mul_assoc]
    rw [intervalIntegral.integral_of_le (by linarith),← integral_const_mul,← eq,
        ← tail_int.2,Lateral.Budget.normal,Lateral.Budget.normal]
    change (∫ z in S, F z) ≤ (∫ z, F z) + ∫ z, G z
    rw [← integral_add f g,← integral_add_compl (f := fun x => F x + G x) hs (f.add g),
        integral_add f.integrableOn g.integrableOn]
    have n : 0 ≤ ∫ z in S, G z :=
        setIntegral_nonneg hs fun z _ => mul_nonneg (phi_pos _).le (tail_nonneg z)
    refine (le_add_of_nonneg_right n).trans (le_add_of_nonneg_right
        (setIntegral_nonneg hs.compl ?_))
    intro z hz
    have p : 5.5 ≤ |z| := by
        by_contra! b
        exact hz ⟨by linarith [(abs_lt.mp b).1,(abs_le.mp hu).1],
            by linarith [(abs_lt.mp b).2,(abs_le.mp hu).2]⟩
    change 0 ≤ phi z * increment i u z + phi z * tail z
    rw [← mul_add]
    exact mul_nonneg (phi_pos _).le (tail_paid i hu p)

def last : ℤ → List ℤ → ℤ
    | a, [] => a
    | _, b :: xs => last b xs

def Table (i : Index) : Prop :=
    ∃ (cs : List Cell) (a : ℤ) (xs : List ℤ),
        valid i (-6*one) (6*one) cs = true ∧ covers i cs (a :: xs) ∧
        val a ≤ center i - val (band i).μ - 0.35 ∧
        center i - val (band i).μ + 0.35 ≤ val (last a xs)

theorem select_box {i : Index} {cs : List Cell} {a : ℤ} {xs : List ℤ} {u : ℝ}
        (h : covers i cs (a :: xs)) (l : val a ≤ u) (r : u ≤ val (last a xs))
        (hn : val a < val (last a xs)) :
        ∃ b c, (⟨b,c⟩ : Box).Has u ∧ works i cs b c = true := by
    induction xs generalizing a with
    | nil =>
        exact (lt_irrefl _ hn).elim
    | cons b xs ih =>
        rw [covers] at h
        rcases le_or_gt u (val b) with k|k
        · exact ⟨a,b,⟨l,k⟩,h.1⟩
        exact ih h.2 k.le r (k.trans_le r)

theorem pivot_bounds (i : Index) :
        |center i - val (band i).μ| ≤ 0.15 ∧
        center i + 0.241 ≤ val (band i).μ + val (pivot i) := by
    have c : ∀ j : Index,
            |coefficient j 0 * one - (band j).μ*10^15| *100 ≤ one*10^15*15 ∧
            coefficient j 0*one + 241*10^12*one ≤
            ((band j).μ + pivot j)*10^15 := by decide +kernel
    obtain ⟨a,b⟩ := c i
    have h : |(coefficient i 0 : ℝ)*2^40 - (band i).μ*10^15| *100 ≤ 2^40*10^15*15 := by
        rw [← one_eq]
        exact_mod_cast a
    have k : (coefficient i 0:ℝ)*2^40 + 241*10^12*2^40 ≤
            ((band i).μ + (pivot i : ℝ))*10^15 := by
        rw [← one_eq]
        exact_mod_cast b
    rw [Panel.center,scaled,val,val]
    have q := abs_le.mp ((le_div_iff₀ (by norm_num : (0:ℝ) < 100)).mpr h)
    rw [abs_le]
    exact ⟨⟨by linarith only [q.1],by linarith only [q.2]⟩,by linarith only [k]⟩

include checked in
theorem table_bound {i : Index} (t : Table i) {v : ℝ} (h : |v - center i| ≤ 0.35) :
        let u := v - val (band i).μ
        0.06 + val (band i).K * (val (pivot i) - u) ≤ ∫ z, increment i u z ∂noise := by
    obtain ⟨cs,a,xs,validity,cov,l,r⟩ := t
    let u := v - val (band i).μ
    have l' : val a ≤ u := by unfold u; linarith only [l,(abs_le.mp h).1]
    have r' : u ≤ val (last a xs) := by unfold u; linarith only [r,(abs_le.mp h).2]
    have hn : val a < val (last a xs) := by linarith only [l,r]
    obtain ⟨b,c,j,w⟩ := select_box cov l' r' hn
    have p : |u| ≤ 0.5 := by
        unfold u
        rw [← sub_add_sub_cancel v (center i)]
        exact (abs_add_le _ _).trans
            ((add_le_add h (pivot_bounds i).1).trans (by norm_num))
    have k := bill_spec checked i cs validity j
    rw [SideCheck.val_zmul,SideCheck.val_zmul,val_one] at k
    norm_num at k
    have p0 : phiZero.Has (phi 0) := by
        refine ⟨le_trans ?_ phi_zero_gt.le,phi_zero_lt.le.trans ?_⟩ <;>
            norm_num [phiZero,val]
    have d := (val_le (of_decide_eq_true w)).trans (p0.mul (exactVal _)).1
    rw [val_add] at d
    have q := (d.trans (mul_le_mul_of_nonneg_left k (phi_pos _).le)).trans
        (full_integral i p)
    have m := le_mulUp (band i).K (pivot i-b)
    rw [val_sub] at m
    have n := mul_le_mul_of_nonneg_left (sub_le_sub_left j.1 (val (pivot i)))
        (radius i).2.2.2.2
    have e : 0.0602 ≤ val 66190599993 := by norm_num [val]
    change 0.06 + val (band i).K * (val (pivot i) - u) ≤ ∫ z, increment i u z ∂noise
    linarith only [q,m,n,e]

theorem curvature_eq (i : Index) (v : ℝ) :
        curvature receiver v =
            2 + 2 * ∫ z, increment i (v-val (band i).μ) z ∂noise := by
    let u := v-val (band i).μ
    obtain ⟨j,h⟩ := Lateral.baseline u
    rw [curvature_integral receiver_moderate, ← integral_const_mul]
    refine Eq.trans ?_ (congrArg (fun a => a + ∫ z, 2 * increment i u z ∂noise) h)
    dsimp only
    rw [← integral_add j ((increment_int i u).const_mul _)]
    apply integral_congr_ae
    filter_upwards with z
    dsimp only [err,increment,u]
    rw [add_sub_cancel]
    ring

theorem gradient_formula : fixedGrad = fun v => velocity receiver v / 2 := by
    funext v
    have e := half_value receiver_moderate true 0 v
    rw [Cal.first_eq receiver_moderate] at e
    simpa only [zero_add] using e

/- On a secant from a reference signal the midpoint stays below the
pivot, even at the outermost admissible comparison action. -/
include checked in
theorem slope_of_table {i : Index} (t : Table i) (x v : ℝ)
        (hx : x ∈ Icc (prev i 0) (Reference.base i)) (hv : |v-center i| ≤ 0.35) :
        1.1*|v-signal i 0 x| ≤
            |0.04*(v-signal i 0 x) + (fixedGrad v-fixedGrad (signal i 0 x))| := by
    let k := val (band i).K
    let p := val (band i).μ + val (pivot i)
    let a := signal i 0 x
    let B := Icc (center i-0.35) (center i+0.35)
    let F := fun z => 0.04*z + velocity receiver z/2 -
        (1.1*z + k*(p*z-z^2/2))
    have d (z : ℝ) : HasDerivAt F
            (0.04+curvature receiver z/2 - (1.1 + k*(p-z))) z := by
        have r := hasDerivAt_id' z
        unfold F
        convert (((r.const_mul 0.04).add ((velocity_deriv receiver_moderate z).div_const 2)).sub
            ((r.const_mul 1.1).add (((r.const_mul p).sub ((r.pow 2).div_const 2)).const_mul k)))
            using 1
        ring
    have mono : MonotoneOn F B := by
        refine monotoneOn_of_deriv_nonneg (convex_Icc _ _)
            (continuous_iff_continuousAt.mpr fun z => (d z).continuousAt).continuousOn
            (fun z _ => (d z).differentiableAt.differentiableWithinAt) ?_
        intro z hz
        have m := interior_subset hz
        have h : |z-center i| ≤ 0.35 := by
            rw [abs_le]
            constructor <;> linarith only [m.1,m.2]
        rw [(d z).deriv,curvature_eq i]
        unfold k p
        linarith only [table_bound checked t h]
    have ha : |a - center i| ≤ 0.132 :=
        (range_signal i hx).trans (radius i).2.1
    have r : a ∈ B := by
        constructor <;> linarith only [(abs_le.mp ha).1,(abs_le.mp ha).2]
    have s : v ∈ B := by
        constructor <;> linarith only [(abs_le.mp hv).1,(abs_le.mp hv).2]
    have h : 0 ≤ k*(p-(v+a)/2) := by
        apply mul_nonneg (radius i).2.2.2.2
        unfold p
        linarith only [(pivot_bounds i).2,(abs_le.mp ha).2,(abs_le.mp hv).2]
    rw [gradient_formula]
    change 1.1*|v-a| ≤ |0.04*(v-a) + (velocity receiver v/2-velocity receiver a/2)|
    rcases le_total a v with e|e
    · rw [abs_of_nonneg (sub_nonneg.mpr e)]
      apply le_trans _ (le_abs_self _)
      have m := mono r s e
      unfold F at m
      linarith only [m,mul_nonneg h (sub_nonneg.mpr e)]
    rw [abs_of_nonpos (sub_nonpos.mpr e)]
    apply le_trans _ (neg_le_abs _)
    have m := mono s r e
    unfold F at m
    linarith only [m,mul_nonneg h (sub_nonneg.mpr e)]
/- Generated dyadic observation intervals and enclosing receiver offsets.
The checker verifies adjacency and both residual signs for each interval.
Each charge is recomputed on the complete list of cells. -/

section

-- Keep the six independent kernel reductions from retaining their caches together.
set_option Elab.async false
set_option maxRecDepth 5000
set_option maxHeartbeats 0

private def slab1_0 : List Cell := [
    ⟨⟨-6597069766656,-6322191859712⟩,⟨-7212397335545,-7162632008122⟩⟩,
    ⟨⟨-6322191859712,-6047313952768⟩,⟨-7220136916595,-7154889677869⟩⟩,
    ⟨⟨-6047313952768,-5772436045824⟩,⟨-7228321001596,-7146691610671⟩⟩,
    ⟨⟨-5772436045824,-5497558138880⟩,⟨-7236948354258,-7137993088453⟩⟩,
    ⟨⟨-5497558138880,-5360119185408⟩,⟨-7211086488214,-7163745808365⟩⟩,
    ⟨⟨-5360119185408,-5291399708672⟩,⟨-7203739722401,-7170994320002⟩⟩,
    ⟨⟨-5291399708672,-5222680231936⟩,⟨-7204346764241,-7170238588295⟩⟩,
    ⟨⟨-5222680231936,-5153960755200⟩,⟨-7204927363719,-7169434579347⟩⟩,
    ⟨⟨-5153960755200,-5085241278464⟩,⟨-7205463607809,-7168562650422⟩⟩,
    ⟨⟨-5085241278464,-5016521801728⟩,⟨-7205928489218,-7167593376399⟩⟩,
    ⟨⟨-5016521801728,-4982162063360⟩,⟨-7202510448897,-7170673585873⟩⟩,
    ⟨⟨-4982162063360,-4947802324992⟩,⟨-7202603298754,-7170163936540⟩⟩,
    ⟨⟨-4947802324992,-4913442586624⟩,⟨-7202652901954,-7169603419700⟩⟩,
    ⟨⟨-4913442586624,-4879082848256⟩,⟨-7202649022643,-7168981023927⟩⟩,
    ⟨⟨-4879082848256,-4844723109888⟩,⟨-7202579104702,-7168283264731⟩⟩,
    ⟨⟨-4844723109888,-4810363371520⟩,⟨-7202427747375,-7167493629617⟩⟩,
    ⟨⟨-4810363371520,-4776003633152⟩,⟨-7202176062944,-7166591899198⟩⟩,
    ⟨⟨-4776003633152,-4741643894784⟩,⟨-7201800890191,-7165553316955⟩⟩,
    ⟨⟨-4741643894784,-4707284156416⟩,⟨-7201273831657,-7164347574378⟩⟩,
    ⟨⟨-4707284156416,-4672924418048⟩,⟨-7200560075869,-7162937571096⟩⟩,
    ⟨⟨-4672924418048,-4638564679680⟩,⟨-7199616957436,-7161277901149⟩⟩,
    ⟨⟨-4638564679680,-4621384810496⟩,⟨-7197192907024,-7162198042287⟩⟩,
    ⟨⟨-4621384810496,-4604204941312⟩,⟨-7196526852953,-7161189323960⟩⟩,
    ⟨⟨-4604204941312,-4587025072128⟩,⟨-7195774605721,-7160087650263⟩⟩,
    ⟨⟨-4587025072128,-4569845202944⟩,⟨-7194926888371,-7158883184963⟩⟩,
    ⟨⟨-4569845202944,-4552665333760⟩,⟨-7193973436292,-7157565052098⟩⟩,
    ⟨⟨-4552665333760,-4535485464576⟩,⟨-7192902893379,-7156121227485⟩⟩,
    ⟨⟨-4535485464576,-4518305595392⟩,⟨-7191702697569,-7154538419223⟩⟩]

private def slab1_1 : List Cell := [
    ⟨⟨-4518305595392,-4501125726208⟩,⟨-7190358954726,-7152801936161⟩⟩,
    ⟨⟨-4501125726208,-4483945857024⟩,⟨-7188856299791,-7150895543207⟩⟩,
    ⟨⟨-4483945857024,-4466765987840⟩,⟨-7187218395313,-7148801302275⟩⟩,
    ⟨⟨-4466765987840,-4449586118656⟩,⟨-7185571044282,-7146499397569⟩⟩,
    ⟨⟨-4449586118656,-4432406249472⟩,⟨-7183735057439,-7143967943856⟩⟩,
    ⟨⟨-4432406249472,-4415226380288⟩,⟨-7181690398074,-7141182776242⟩⟩,
    ⟨⟨-4415226380288,-4398046511104⟩,⟨-7179414932540,-7138117219952⟩⟩,
    ⟨⟨-4398046511104,-4380866641920⟩,⟨-7176884216989,-7134741838497⟩⟩,
    ⟨⟨-4380866641920,-4363686772736⟩,⟨-7174071263814,-7131024158590⟩⟩,
    ⟨⟨-4363686772736,-4346506903552⟩,⟨-7170946286173,-7126928370126⟩⟩,
    ⟨⟨-4346506903552,-4329327034368⟩,⟨-7167476418948,-7122414999530⟩⟩,
    ⟨⟨-4329327034368,-4312147165184⟩,⟨-7163625414428,-7117440554823⟩⟩,
    ⟨⟨-4312147165184,-4294967296000⟩,⟨-7159353311022,-7111957140787⟩⟩,
    ⟨⟨-4294967296000,-4277787426816⟩,⟨-7154616073331,-7105912042797⟩⟩,
    ⟨⟨-4277787426816,-4260607557632⟩,⟨-7149365201988,-7099247278030⟩⟩,
    ⟨⟨-4260607557632,-4243427688448⟩,⟨-7143547311805,-7091899113095⟩⟩,
    ⟨⟨-4243427688448,-4226247819264⟩,⟨-7137103676998,-7083797547531⟩⟩,
    ⟨⟨-4226247819264,-4217657884672⟩,⟨-7129895405352,-7080495719521⟩⟩,
    ⟨⟨-4217657884672,-4209067950080⟩,⟨-7126047024759,-7075925914739⟩⟩,
    ⟨⟨-4209067950080,-4200478015488⟩,⟨-7121998921555,-7071127681305⟩⟩,
    ⟨⟨-4200478015488,-4191888080896⟩,⟨-7117741146745,-7066089756846⟩⟩,
    ⟨⟨-4191888080896,-4183298146304⟩,⟨-7113263282734,-7060800358192⟩⟩,
    ⟨⟨-4183298146304,-4174708211712⟩,⟨-7108554424093,-7055247160978⟩⟩,
    ⟨⟨-4174708211712,-4166118277120⟩,⟨-7103603157853,-7049417278869⟩⟩,
    ⟨⟨-4166118277120,-4157528342528⟩,⟨-7098397543338,-7043297242417⟩⟩,
    ⟨⟨-4157528342528,-4148938407936⟩,⟨-7092925091576,-7036872977632⟩⟩,
    ⟨⟨-4148938407936,-4140348473344⟩,⟨-7087172744326,-7030129784296⟩⟩,
    ⟨⟨-4140348473344,-4131758538752⟩,⟨-7081126852763,-7023052314113⟩⟩]

private def slab1_2 : List Cell := [
    ⟨⟨-4131758538752,-4123168604160⟩,⟨-7074773155868,-7015624548757⟩⟩,
    ⟨⟨-4123168604160,-4114578669568⟩,⟨-7068096758603,-7007829777914⟩⟩,
    ⟨⟨-4114578669568,-4105988734976⟩,⟨-7061082109912,-6999650577412⟩⟩,
    ⟨⟨-4105988734976,-4097398800384⟩,⟨-7053712980658,-6991068787564⟩⟩,
    ⟨⟨-4097398800384,-4088808865792⟩,⟨-7045972441575,-6982065491845⟩⟩,
    ⟨⟨-4088808865792,-4080218931200⟩,⟨-7037842841329,-6972620996041⟩⟩,
    ⟨⟨-4080218931200,-4071628996608⟩,⟨-7029305784833,-6962714808046⟩⟩,
    ⟨⟨-4071628996608,-4063039062016⟩,⟨-7020342111927,-6952325618469⟩⟩,
    ⟨⟨-4063039062016,-4054449127424⟩,⟨-7010931876569,-6941431282254⟩⟩,
    ⟨⟨-4054449127424,-4045859192832⟩,⟨-7001054326729,-6930008801530⟩⟩,
    ⟨⟨-4045859192832,-4037269258240⟩,⟨-6990687885134,-6918034309929⟩⟩,
    ⟨⟨-4037269258240,-4028679323648⟩,⟨-6979810131093,-6905483058626⟩⟩,
    ⟨⟨-4028679323648,-4020089389056⟩,⟨-6968397783611,-6892329404393⟩⟩,
    ⟨⟨-4020089389056,-4011499454464⟩,⟨-6956426686043,-6878546799970⟩⟩,
    ⟨⟨-4011499454464,-4002909519872⟩,⟨-6943871792552,-6864107787087⟩⟩,
    ⟨⟨-4002909519872,-3994319585280⟩,⟨-6930707156661,-6848983992494⟩⟩,
    ⟨⟨-3994319585280,-3985729650688⟩,⟨-6916905922218,-6833146127394⟩⟩,
    ⟨⟨-3985729650688,-3977139716096⟩,⟨-6902440317113,-6816563990683⟩⟩,
    ⟨⟨-3977139716096,-3968549781504⟩,⟨-6887281650121,-6799206476440⟩⟩,
    ⟨⟨-3968549781504,-3959959846912⟩,⟨-6871400311252,-6781041586136⟩⟩,
    ⟨⟨-3959959846912,-3951369912320⟩,⟨-6854765776047,-6762036446056⟩⟩,
    ⟨⟨-3951369912320,-3942779977728⟩,⟨-6837346614260,-6742157330454⟩⟩,
    ⟨⟨-3942779977728,-3934190043136⟩,⟨-6819110503397,-6721369690970⟩⟩,
    ⟨⟨-3934190043136,-3925600108544⟩,⟨-6800024247631,-6699638192896⟩⟩,
    ⟨⟨-3925600108544,-3917010173952⟩,⟨-6780053802597,-6676926758848⟩⟩,
    ⟨⟨-3917010173952,-3908420239360⟩,⟨-6759164306643,-6653198620453⟩⟩,
    ⟨⟨-3908420239360,-3899830304768⟩,⟨-6737320119078,-6628416378654⟩⟩,
    ⟨⟨-3899830304768,-3891240370176⟩,⟨-6714484866030,-6602542073241⟩⟩]

private def slab1_3 : List Cell := [
    ⟨⟨-3891240370176,-3882650435584⟩,⟨-6690621494491,-6575537262209⟩⟩,
    ⟨⟨-3882650435584,-3874060500992⟩,⟨-6665692335184,-6547363111549⟩⟩,
    ⟨⟨-3874060500992,-3865470566400⟩,⟨-6639659174831,-6517980496047⟩⟩,
    ⟨⟨-3865470566400,-3856880631808⟩,⟨-6612483338453,-6487350111628⟩⟩,
    ⟨⟨-3856880631808,-3848290697216⟩,⟨-6584125782287,-6455432599775⟩⟩,
    ⟨⟨-3848290697216,-3839700762624⟩,⟨-6554547197887,-6422188684445⟩⟩,
    ⟨⟨-3839700762624,-3831110828032⟩,⟨-6523708127947,-6387579321910⟩⟩,
    ⟨⟨-3831110828032,-3822520893440⟩,⟨-6491569094357,-6351565863785⟩⟩,
    ⟨⟨-3822520893440,-3813930958848⟩,⟨-6458090738906,-6314110233486⟩⟩,
    ⟨⟨-3813930958848,-3805341024256⟩,⟨-6423233977015,-6275175116190⟩⟩,
    ⟨⟨-3805341024256,-3796751089664⟩,⟨-6386960164771,-6234724162257⟩⟩,
    ⟨⟨-3796751089664,-3788161155072⟩,⟨-6349231279445,-6192722203923⟩⟩,
    ⟨⟨-3788161155072,-3779571220480⟩,⟨-6310010113542,-6149135484904⟩⟩,
    ⟨⟨-3779571220480,-3775276253184⟩,⟨-6269157652410,-6127420331520⟩⟩,
    ⟨⟨-3775276253184,-3770981285888⟩,⟨-6248197251674,-6104616509266⟩⟩,
    ⟨⟨-3770981285888,-3766686318592⟩,⟨-6226841723467,-6081400872943⟩⟩,
    ⟨⟨-3766686318592,-3762391351296⟩,⟨-6205086933028,-6057769843698⟩⟩,
    ⟨⟨-3762391351296,-3758096384000⟩,⟨-6182928853201,-6033719986734⟩⟩,
    ⟨⟨-3758096384000,-3753801416704⟩,⟨-6160363572388,-6009248019930⟩⟩,
    ⟨⟨-3753801416704,-3749506449408⟩,⟨-6137387302670,-5984350822584⟩⟩,
    ⟨⟨-3749506449408,-3745211482112⟩,⟨-6113996388090,-5959025444270⟩⟩,
    ⟨⟨-3745211482112,-3740916514816⟩,⟨-6090187313089,-5933269113794⟩⟩,
    ⟨⟨-3740916514816,-3736621547520⟩,⟨-6065956711085,-5907079248225⟩⟩,
    ⟨⟨-3736621547520,-3732326580224⟩,⟨-6041301373177,-5880453461999⟩⟩,
    ⟨⟨-3732326580224,-3728031612928⟩,⟨-6016218256966,-5853389576065⟩⟩,
    ⟨⟨-3728031612928,-3723736645632⟩,⟨-5990704495488,-5825885627061⟩⟩,
    ⟨⟨-3723736645632,-3719441678336⟩,⟨-5964757406222,-5797939876509⟩⟩,
    ⟨⟨-3719441678336,-3715146711040⟩,⟨-5938374500179,-5769550819985⟩⟩]

private def slab1_4 : List Cell := [
    ⟨⟨-3715146711040,-3710851743744⟩,⟨-5911553491049,-5740717196268⟩⟩,
    ⟨⟨-3710851743744,-3706556776448⟩,⟨-5884292304373,-5711437996433⟩⟩,
    ⟨⟨-3706556776448,-3702261809152⟩,⟨-5856589086747,-5681712472858⟩⟩,
    ⟨⟨-3702261809152,-3697966841856⟩,⟨-5828442215020,-5651540148141⟩⟩,
    ⟨⟨-3697966841856,-3693671874560⟩,⟨-5799850305462,-5620920823877⟩⟩,
    ⟨⟨-3693671874560,-3689376907264⟩,⟨-5770812222899,-5589854589288⟩⟩,
    ⟨⟨-3689376907264,-3685081939968⟩,⟨-5741327089770,-5558341829669⟩⟩,
    ⟨⟨-3685081939968,-3680786972672⟩,⟨-5711394295097,-5526383234625⟩⟩,
    ⟨⟨-3680786972672,-3676492005376⟩,⟨-5681013503333,-5493979806074⟩⟩,
    ⟨⟨-3676492005376,-3672197038080⟩,⟨-5650184663072,-5461132865977⟩⟩,
    ⟨⟨-3672197038080,-3667902070784⟩,⟨-5618908015586,-5427844063782⟩⟩,
    ⟨⟨-3667902070784,-3663607103488⟩,⟨-5587184103166,-5394115383532⟩⟩,
    ⟨⟨-3663607103488,-3659312136192⟩,⟨-5555013777231,-5359949150629⟩⟩,
    ⟨⟨-3659312136192,-3655017168896⟩,⟨-5522398206195,-5325348038206⟩⟩,
    ⟨⟨-3655017168896,-3650722201600⟩,⟨-5489338883041,-5290315073083⟩⟩,
    ⟨⟨-3650722201600,-3646427234304⟩,⟨-5455837632584,-5254853641286⟩⟩,
    ⟨⟨-3646427234304,-3642132267008⟩,⟨-5421896618393,-5218967493082⟩⟩,
    ⟨⟨-3642132267008,-3637837299712⟩,⟨-5387518349339,-5182660747516⟩⟩,
    ⟨⟨-3637837299712,-3633542332416⟩,⟨-5352705685744,-5145937896417⟩⟩,
    ⟨⟨-3633542332416,-3629247365120⟩,⟨-5317461845090,-5108803807833⟩⟩,
    ⟨⟨-3629247365120,-3624952397824⟩,⟨-5281790407272,-5071263728895⟩⟩,
    ⟨⟨-3624952397824,-3620657430528⟩,⟨-5245695319356,-5033323288049⟩⟩,
    ⟨⟨-3620657430528,-3616362463232⟩,⟨-5209180899817,-4994988496663⟩⟩,
    ⟨⟨-3616362463232,-3612067495936⟩,⟨-5172251842230,-4956265749968⟩⟩,
    ⟨⟨-3612067495936,-3607772528640⟩,⟨-5134913218377,-4917161827304⟩⟩,
    ⟨⟨-3607772528640,-3603477561344⟩,⟨-5097170480759,-4877683891678⟩⟩,
    ⟨⟨-3603477561344,-3599182594048⟩,⟨-5059029464479,-4837839488582⟩⟩,
    ⟨⟨-3599182594048,-3594887626752⟩,⟨-5020496388460,-4797636544079⟩⟩]

private def slab1_5 : List Cell := [
    ⟨⟨-3594887626752,-3590592659456⟩,⟨-4981577856005,-4757083362131⟩⟩,
    ⟨⟨-3590592659456,-3586297692160⟩,⟨-4942280854644,-4716188621152⟩⟩,
    ⟨⟨-3586297692160,-3582002724864⟩,⟨-4902612755277,-4674961369793⟩⟩,
    ⟨⟨-3582002724864,-3577707757568⟩,⟨-4862581310568,-4633411021930⟩⟩,
    ⟨⟨-3577707757568,-3573412790272⟩,⟨-4822194652605,-4591547350868⟩⟩,
    ⟨⟨-3573412790272,-3569117822976⟩,⟨-4781461289783,-4549380482741⟩⟩,
    ⟨⟨-3569117822976,-3564822855680⟩,⟨-4740390102918,-4506920889126⟩⟩,
    ⟨⟨-3564822855680,-3560527888384⟩,⟨-4698990340580,-4464179378865⟩⟩,
    ⟨⟨-3560527888384,-3556232921088⟩,⟨-4657271613625,-4421167089091⟩⟩,
    ⟨⟨-3556232921088,-3551937953792⟩,⟨-4615243888947,-4377895475494⟩⟩,
    ⟨⟨-3551937953792,-3547642986496⟩,⟨-4572917482426,-4334376301806⟩⟩,
    ⟨⟨-3547642986496,-3543348019200⟩,⟨-4530303051082,-4290621628549⟩⟩,
    ⟨⟨-3543348019200,-3539053051904⟩,⟨-4487411584451,-4246643801044⟩⟩,
    ⟨⟨-3539053051904,-3534758084608⟩,⟨-4444254395168,-4202455436709⟩⟩,
    ⟨⟨-3534758084608,-3530463117312⟩,⟨-4400843108788,-4158069411675⟩⟩,
    ⟨⟨-3530463117312,-3526168150016⟩,⟨-4357189652853,-4113498846737⟩⟩,
    ⟨⟨-3526168150016,-3521873182720⟩,⟨-4313306245208,-4068757092675⟩⟩,
    ⟨⟨-3521873182720,-3517578215424⟩,⟨-4269205381613,-4023857714980⟩⟩,
    ⟨⟨-3517578215424,-3513283248128⟩,⟨-4224899822644,-3978814478011⟩⟩,
    ⟨⟨-3513283248128,-3508988280832⟩,⟨-4180402579932,-3933641328632⟩⟩,
    ⟨⟨-3508988280832,-3504693313536⟩,⟨-4135726901754,-3888352379358⟩⟩,
    ⟨⟨-3504693313536,-3500398346240⟩,⟨-4090886258014,-3842961891058⟩⟩,
    ⟨⟨-3500398346240,-3496103378944⟩,⟨-4045894324646,-3797484255260⟩⟩,
    ⟨⟨-3496103378944,-3491808411648⟩,⟨-4000764967476,-3751933976102⟩⟩,
    ⟨⟨-3491808411648,-3487513444352⟩,⟨-3955512225579,-3706325651970⟩⟩,
    ⟨⟨-3487513444352,-3483218477056⟩,⟨-3910150294174,-3660673956886⟩⟩,
    ⟨⟨-3483218477056,-3478923509760⟩,⟨-3864693507109,-3614993621684⟩⟩,
    ⟨⟨-3478923509760,-3474628542464⟩,⟨-3819156318956,-3569299415032⟩⟩]

private def slab1_6 : List Cell := [
    ⟨⟨-3474628542464,-3470333575168⟩,⟨-3773553286800,-3523606124345⟩⟩,
    ⟨⟨-3470333575168,-3466038607872⟩,⟨-3727899051732,-3477928536651⟩⟩,
    ⟨⟨-3466038607872,-3461743640576⟩,⟨-3682208320120,-3432281419453⟩⟩,
    ⟨⟨-3461743640576,-3457448673280⟩,⟨-3636495844709,-3386679501646⟩⟩,
    ⟨⟨-3457448673280,-3453153705984⟩,⟨-3590776405582,-3341137454542⟩⟩,
    ⟨⟨-3453153705984,-3448858738688⟩,⟨-3545064791056,-3295669873041⟩⟩,
    ⟨⟨-3448858738688,-3444563771392⟩,⟨-3499375778552,-3250291257028⟩⟩,
    ⟨⟨-3444563771392,-3440268804096⟩,⟨-3453724115497,-3205015993010⟩⟩,
    ⟨⟨-3440268804096,-3435973836800⟩,⟨-3408124500310,-3159858336074⟩⟩,
    ⟨⟨-3435973836800,-3431678869504⟩,⟨-3362591563520,-3114832392192⟩⟩,
    ⟨⟨-3431678869504,-3427383902208⟩,⟨-3317139849072,-3069952100929⟩⟩,
    ⟨⟨-3427383902208,-3423088934912⟩,⟨-3271783795876,-3025231218599⟩⟩,
    ⟨⟨-3423088934912,-3418793967616⟩,⟨-3226537719630,-2980683301902⟩⟩,
    ⟨⟨-3418793967616,-3414499000320⟩,⟨-3181415794989,-2936321692091⟩⟩,
    ⟨⟨-3414499000320,-3410204033024⟩,⟨-3136432038110,-2892159499702⟩⟩,
    ⟨⟨-3410204033024,-3405909065728⟩,⟨-3091600289622,-2848209589884⟩⟩,
    ⟨⟨-3405909065728,-3401614098432⟩,⟨-3046934198067,-2804484568360⟩⟩,
    ⟨⟨-3401614098432,-3397319131136⟩,⟨-3002447203848,-2760996768050⟩⟩,
    ⟨⟨-3397319131136,-3393024163840⟩,⟨-2958152523729,-2717758236376⟩⟩,
    ⟨⟨-3393024163840,-3388729196544⟩,⟨-2914063135909,-2674780723289⟩⟩,
    ⟨⟨-3388729196544,-3384434229248⟩,⟨-2870191765727,-2632075670017⟩⟩,
    ⟨⟨-3384434229248,-3380139261952⟩,⟨-2826550872003,-2589654198574⟩⟩,
    ⟨⟨-3380139261952,-3375844294656⟩,⟨-2783152634058,-2547527102026⟩⟩,
    ⟨⟨-3375844294656,-3371549327360⟩,⟨-2740008939436,-2505704835540⟩⟩,
    ⟨⟨-3371549327360,-3367254360064⟩,⟨-2697131372352,-2464197508214⟩⟩,
    ⟨⟨-3367254360064,-3362959392768⟩,⟨-2654531202870,-2423014875707⟩⟩,
    ⟨⟨-3362959392768,-3358664425472⟩,⟨-2612219376856,-2382166333653⟩⟩,
    ⟨⟨-3358664425472,-3354369458176⟩,⟨-2570206506684,-2341660911883⟩⟩]

private def slab1_7 : List Cell := [
    ⟨⟨-3354369458176,-3350074490880⟩,⟨-2528502862742,-2301507269430⟩⟩,
    ⟨⟨-3350074490880,-3345779523584⟩,⟨-2487118365709,-2261713690325⟩⟩,
    ⟨⟨-3345779523584,-3341484556288⟩,⟨-2446062579639,-2222288080176⟩⟩,
    ⟨⟨-3341484556288,-3337189588992⟩,⟨-2405344705829,-2183237963510⟩⟩,
    ⟨⟨-3337189588992,-3332894621696⟩,⟨-2364973577484,-2144570481876⟩⟩,
    ⟨⟨-3332894621696,-3328599654400⟩,⟨-2324957655175,-2106292392688⟩⟩,
    ⟨⟨-3328599654400,-3324304687104⟩,⟨-2285305023067,-2068410068798⟩⟩,
    ⟨⟨-3324304687104,-3315714752512⟩,⟨-2246199617826,-1993379708339⟩⟩,
    ⟨⟨-3315714752512,-3307124817920⟩,⟨-2168775130411,-1920488252083⟩⟩,
    ⟨⟨-3307124817920,-3298534883328⟩,⟨-2092917394906,-1849283984694⟩⟩,
    ⟨⟨-3298534883328,-3289944948736⟩,⟨-2018674270701,-1779798168647⟩⟩,
    ⟨⟨-3289944948736,-3281355014144⟩,⟨-1946087511585,-1712056239327⟩⟩,
    ⟨⟨-3281355014144,-3272765079552⟩,⟨-1875192838372,-1646077974253⟩⟩,
    ⟨⟨-3272765079552,-3264175144960⟩,⟨-1806020049777,-1581877690746⟩⟩,
    ⟨⟨-3264175144960,-3255585210368⟩,⟨-1738593168072,-1519464468233⟩⟩,
    ⟨⟨-3255585210368,-3246995275776⟩,⟨-1672930615868,-1458842391331⟩⟩,
    ⟨⟨-3246995275776,-3238405341184⟩,⟨-1609045420231,-1400010809970⟩⟩,
    ⟨⟨-3238405341184,-3229815406592⟩,⟨-1546945440336,-1342964612878⟩⟩,
    ⟨⟨-3229815406592,-3221225472000⟩,⟨-1486633614820,-1287694510944⟩⟩,
    ⟨⟨-3221225472000,-3212635537408⟩,⟨-1428108225122,-1234187327154⟩⟩,
    ⟨⟨-3212635537408,-3204045602816⟩,⟨-1371363171210,-1182426290023⟩⟩,
    ⟨⟨-3204045602816,-3195455668224⟩,⟨-1316388256231,-1132391327709⟩⟩,
    ⟨⟨-3195455668224,-3186865733632⟩,⟨-1263169476895,-1084059360224⟩⟩,
    ⟨⟨-3186865733632,-3178275799040⟩,⟨-1211689316552,-1037404587473⟩⟩,
    ⟨⟨-3178275799040,-3169685864448⟩,⟨-1161927038251,-992398771089⟩⟩,
    ⟨⟨-3169685864448,-3161095929856⟩,⟨-1113858975270,-949011508314⟩⟩,
    ⟨⟨-3161095929856,-3152505995264⟩,⟨-1067458816925,-907210496468⟩⟩,
    ⟨⟨-3152505995264,-3143916060672⟩,⟨-1022697887717,-866961786745⟩⟩]

private def slab1_8 : List Cell := [
    ⟨⟨-3143916060672,-3135326126080⟩,⟨-979545418140,-828230026384⟩⟩,
    ⟨⟨-3135326126080,-3126736191488⟩,⟨-937968805757,-790978688429⟩⟩,
    ⟨⟨-3126736191488,-3118146256896⟩,⟨-897933865374,-755170288538⟩⟩,
    ⟨⟨-3118146256896,-3109556322304⟩,⟨-859405067400,-720766588483⟩⟩,
    ⟨⟨-3109556322304,-3100966387712⟩,⟨-822345763694,-687728786132⟩⟩,
    ⟨⟨-3100966387712,-3092376453120⟩,⟨-786718400385,-656017691898⟩⟩,
    ⟨⟨-3092376453120,-3083786518528⟩,⟨-752484717373,-625593891725⟩⟩,
    ⟨⟨-3083786518528,-3075196583936⟩,⟨-719605934347,-596417896843⟩⟩,
    ⟨⟨-3075196583936,-3066606649344⟩,⟨-688042923317,-568450280585⟩⟩,
    ⟨⟨-3066606649344,-3058016714752⟩,⟨-657756367801,-541651802663⟩⟩,
    ⟨⟨-3058016714752,-3049426780160⟩,⟨-628706908879,-515983521362⟩⟩,
    ⟨⟨-3049426780160,-3040836845568⟩,⟨-600855278472,-491406894154⟩⟩,
    ⟨⟨-3040836845568,-3032246910976⟩,⟨-574162420226,-467883867298⟩⟩,
    ⟨⟨-3032246910976,-3023656976384⟩,⟨-548589598491,-445376954987⟩⟩,
    ⟨⟨-3023656976384,-3015067041792⟩,⟨-524098495904,-423849308657⟩⟩,
    ⟨⟨-3015067041792,-3006477107200⟩,⟨-500651300137,-403264777059⟩⟩,
    ⟨⟨-3006477107200,-2997887172608⟩,⟨-478210780391,-383587957705⟩⟩,
    ⟨⟨-2997887172608,-2989297238016⟩,⟨-456740354233,-364784240300⟩⟩,
    ⟨⟨-2989297238016,-2980707303424⟩,⟨-436204145397,-346819842752⟩⟩,
    ⟨⟨-2980707303424,-2972117368832⟩,⟨-416567033129,-329661840343⟩⟩,
    ⟨⟨-2972117368832,-2963527434240⟩,⟨-397794693711,-313278188632⟩⟩,
    ⟨⟨-2963527434240,-2954937499648⟩,⟨-379853634730,-297637740627⟩⟩,
    ⟨⟨-2954937499648,-2937757630464⟩,⟨-362795717221,-268245217164⟩⟩,
    ⟨⟨-2937757630464,-2920577761280⟩,⟨-330773701383,-241710135013⟩⟩,
    ⟨⟨-2920577761280,-2903397892096⟩,⟨-301577470212,-217579530896⟩⟩,
    ⟨⟨-2903397892096,-2886218022912⟩,⟨-274978368079,-195651779871⟩⟩,
    ⟨⟨-2886218022912,-2869038153728⟩,⟨-250762336447,-175739404021⟩⟩,
    ⟨⟨-2869038153728,-2851858284544⟩,⟨-228729718896,-157668595913⟩⟩]

private def slab1_9 : List Cell := [
    ⟨⟨-2851858284544,-2834678415360⟩,⟨-208694901345,-141278647744⟩⟩,
    ⟨⟨-2834678415360,-2817498546176⟩,⟨-190485827655,-126421315362⟩⟩,
    ⟨⟨-2817498546176,-2800318676992⟩,⟨-173943424658,-112960141156⟩⟩,
    ⟨⟨-2800318676992,-2783138807808⟩,⟨-158920965019,-100769755323⟩⟩,
    ⟨⟨-2783138807808,-2765958938624⟩,⟨-145283391301,-89735171090⟩⟩,
    ⟨⟨-2765958938624,-2748779069440⟩,⟨-132906620189,-79751086085⟩⟩,
    ⟨⟨-2748779069440,-2731599200256⟩,⟨-121676841968,-70721199235⟩⟩,
    ⟨⟨-2731599200256,-2714419331072⟩,⟨-111489827094,-62557550171⟩⟩,
    ⟨⟨-2714419331072,-2697239461888⟩,⟨-102250248903,-55179886172⟩⟩,
    ⟨⟨-2697239461888,-2680059592704⟩,⟨-93871029197,-48515060062⟩⟩,
    ⟨⟨-2680059592704,-2662879723520⟩,⟨-86272711523,-42496461182⟩⟩,
    ⟨⟨-2662879723520,-2645699854336⟩,⟨-79382865424,-37063480538⟩⟩,
    ⟨⟨-2645699854336,-2628519985152⟩,⟨-73135523653,-32161010407⟩⟩,
    ⟨⟨-2628519985152,-2611340115968⟩,⟨-67470653368,-27738978060⟩⟩,
    ⟨⟨-2611340115968,-2594160246784⟩,⟨-62333661519,-23751912803⟩⟩,
    ⟨⟨-2594160246784,-2576980377600⟩,⟨-57674934063,-20158545170⟩⟩,
    ⟨⟨-2576980377600,-2542620639232⟩,⟨-53471824456,-13851315600⟩⟩,
    ⟨⟨-2542620639232,-2508260900864⟩,⟨-46156652919,-8875580692⟩⟩,
    ⟨⟨-2508260900864,-2473901162496⟩,⟨-40131335086,-4854713234⟩⟩,
    ⟨⟨-2473901162496,-2439541424128⟩,⟨-35162480212,-1614207276⟩⟩,
    ⟨⟨-2439541424128,-2405181685760⟩,⟨-31058485056,1011978318⟩⟩,
    ⟨⟨-2405181685760,-2370821947392⟩,⟨-27662222613,3141900459⟩⟩,
    ⟨⟨-2370821947392,-2336462209024⟩,⟨-24844952055,4835721286⟩⟩,
    ⟨⟨-2336462209024,-2302102470656⟩,⟨-22501265875,6174038901⟩⟩,
    ⟨⟨-2302102470656,-2267742732288⟩,⟨-20544910804,7222678348⟩⟩,
    ⟨⟨-2267742732288,-2233382993920⟩,⟨-18905340162,8035379156⟩⟩,
    ⟨⟨-2233382993920,-2199023255552⟩,⟨-17524875437,8656000642⟩⟩,
    ⟨⟨-2199023255552,-2164663517184⟩,⟨-16356373278,9120329235⟩⟩]

private def slab1_10 : List Cell := [
    ⟨⟨-2164663517184,-2130303778816⟩,⟨-15361310480,9457558145⟩⟩,
    ⟨⟨-2130303778816,-2095944040448⟩,⟨-14508213755,9691497792⟩⟩,
    ⟨⟨-2095944040448,-2061584302080⟩,⟨-13771373345,9841565317⟩⟩,
    ⟨⟨-2061584302080,-2027224563712⟩,⟨-13129789912,9923593062⟩⟩,
    ⟨⟨-2027224563712,-1992864825344⟩,⟨-12566312896,9950488845⟩⟩,
    ⟨⟨-1992864825344,-1958505086976⟩,⟨-12066935860,9932775004⟩⟩,
    ⟨⟨-1958505086976,-1924145348608⟩,⟨-11620220439,9879028346⟩⟩,
    ⟨⟨-1924145348608,-1889785610240⟩,⟨-11216825556,9796239121⟩⟩,
    ⟨⟨-1889785610240,-1855425871872⟩,⟨-10849122772,9690103884⟩⟩,
    ⟨⟨-1855425871872,-1821066133504⟩,⟨-10510882072,9565264368⟩⟩,
    ⟨⟨-1821066133504,-1786706395136⟩,⟨-10197015225,9425502307⟩⟩,
    ⟨⟨-1786706395136,-1752346656768⟩,⟨-9903366199,9273898310⟩⟩,
    ⟨⟨-1752346656768,-1717986918400⟩,⟨-9626540026,9112961407⟩⟩,
    ⟨⟨-1717986918400,-1683627180032⟩,⟨-9363763058,8944734680⟩⟩,
    ⟨⟨-1683627180032,-1649267441664⟩,⟨-9112768884,8770881382⟩⟩,
    ⟨⟨-1649267441664,-1614907703296⟩,⟨-8871705186,8592755147⟩⟩,
    ⟨⟨-1614907703296,-1580547964928⟩,⟨-8639057696,8411457233⟩⟩,
    ⟨⟨-1580547964928,-1546188226560⟩,⟨-8413588123,8227883183⟩⟩,
    ⟨⟨-1546188226560,-1511828488192⟩,⟨-8194283478,8042760866⟩⟩,
    ⟨⟨-1511828488192,-1477468749824⟩,⟨-7980314704,7856681483⟩⟩,
    ⟨⟨-1477468749824,-1443109011456⟩,⟨-7771002908,7670124848⟩⟩,
    ⟨⟨-1443109011456,-1408749273088⟩,⟨-7565791794,7483479992⟩⟩,
    ⟨⟨-1408749273088,-1374389534720⟩,⟨-7364225161,7297061958⟩⟩,
    ⟨⟨-1374389534720,-1340029796352⟩,⟨-7165928532,7111125495⟩⟩,
    ⟨⟨-1340029796352,-1305670057984⟩,⟨-6970594159,6925876214⟩⟩,
    ⟨⟨-1305670057984,-1271310319616⟩,⟨-6777968782,6741479690⟩⟩,
    ⟨⟨-1271310319616,-1236950581248⟩,⟨-6587843636,6558068873⟩⟩,
    ⟨⟨-1236950581248,-1202590842880⟩,⟨-6400046295,6375750134⟩⟩]

private def slab1_11 : List Cell := [
    ⟨⟨-1202590842880,-1168231104512⟩,⟨-6214434008,6194608191⟩⟩,
    ⟨⟨-1168231104512,-1133871366144⟩,⟨-6030888268,6014710125⟩⟩,
    ⟨⟨-1133871366144,-1099511627776⟩,⟨-5849310369,5836108653⟩⟩,
    ⟨⟨-1099511627776,-1065151889408⟩,⟨-5669617787,5658844796⟩⟩,
    ⟨⟨-1065151889408,-1030792151040⟩,⟨-5491741218,5482950053⟩⟩,
    ⟨⟨-1030792151040,-996432412672⟩,⟨-5315622166,5308448175⟩⟩,
    ⟨⟨-996432412672,-962072674304⟩,⟨-5141210970,5135356610⟩⟩,
    ⟨⟨-962072674304,-893353197568⟩,⟨-4968470408,4964055637⟩⟩,
    ⟨⟨-893353197568,-824633720832⟩,⟨-4627832181,4624891454⟩⟩,
    ⟨⟨-824633720832,-755914244096⟩,⟨-4293475683,4291516749⟩⟩,
    ⟨⟨-755914244096,-687194767360⟩,⟨-3965214509,3963909530⟩⟩,
    ⟨⟨-687194767360,-618475290624⟩,⟨-3642897978,3642028607⟩⟩,
    ⟨⟨-618475290624,-549755813888⟩,⟨-3326399559,3325820365⟩⟩,
    ⟨⟨-549755813888,-481036337152⟩,⟨-3015609149,3015223263⟩⟩,
    ⟨⟨-481036337152,-412316860416⟩,⟨-2710427920,2710170819⟩⟩,
    ⟨⟨-412316860416,-343597383680⟩,⟨-2410764881,2410593584⟩⟩,
    ⟨⟨-343597383680,-274877906944⟩,⟨-2116534580,2116420460⟩⟩,
    ⟨⟨-274877906944,-206158430208⟩,⟨-1827655572,1827579559⟩⟩,
    ⟨⟨-206158430208,-137438953472⟩,⟨-1544049385,1543998781⟩⟩,
    ⟨⟨-137438953472,-68719476736⟩,⟨-1265639838,1265606193⟩⟩,
    ⟨⟨-68719476736,0⟩,⟨-992352571,992330267⟩⟩,
    ⟨⟨0,68719476736⟩,⟨-992347649,992332966⟩⟩,
    ⟨⟨68719476736,137438953472⟩,⟨-1265624257,1265614746⟩⟩,
    ⟨⟨137438953472,206158430208⟩,⟨-1544020562,1544014643⟩⟩,
    ⟨⟨206158430208,274877906944⟩,⟨-1827608729,1827605420⟩⟩,
    ⟨⟨274877906944,343597383680⟩,⟨-2116461949,2116460711⟩⟩,
    ⟨⟨343597383680,412316860416⟩,⟨-2410654415,2410655058⟩⟩,
    ⟨⟨412316860416,481036337152⟩,⟨-2710261292,2710263948⟩⟩]

private def slab1_12 : List Cell := [
    ⟨⟨481036337152,549755813888⟩,⟨-3015358703,3015363856⟩⟩,
    ⟨⟨549755813888,618475290624⟩,⟨-3326023716,3326032285⟩⟩,
    ⟨⟨618475290624,687194767360⟩,⟨-3642334321,3642347826⟩⟩,
    ⟨⟨687194767360,755914244096⟩,⟨-3964369399,3964390232⟩⟩,
    ⟨⟨755914244096,824633720832⟩,⟨-4292208681,4292240528⟩⟩,
    ⟨⟨824633720832,893353197568⟩,⟨-4625932670,4625981165⟩⟩,
    ⟨⟨893353197568,962072674304⟩,⟨-4965622526,4965696251⟩⟩,
    ⟨⟨962072674304,1030792151040⟩,⟨-5311359889,5311471891⟩⟩,
    ⟨⟨1030792151040,1065151889408⟩,⟨-5486510113,5486659830⟩⟩,
    ⟨⟨1065151889408,1099511627776⟩,⟨-5663211978,5663396498⟩⟩,
    ⟨⟨1099511627776,1133871366144⟩,⟨-5841465943,5841693354⟩⟩,
    ⟨⟨1133871366144,1168231104512⟩,⟨-6021281992,6021562262⟩⟩,
    ⟨⟨1168231104512,1202590842880⟩,⟨-6202669994,6203015408⟩⟩,
    ⟨⟨1202590842880,1236950581248⟩,⟨-6385639655,6386065356⟩⟩,
    ⟨⟨1236950581248,1271310319616⟩,⟨-6570200470,6570725124⟩⟩,
    ⟨⟨1271310319616,1305670057984⟩,⟨-6756361657,6757008269⟩⟩,
    ⟨⟨1305670057984,1340029796352⟩,⟨-6944132074,6944929003⟩⟩,
    ⟨⟨1340029796352,1374389534720⟩,⟨-7133520123,7134502321⟩⟩,
    ⟨⟨1374389534720,1408749273088⟩,⟨-7324533624,7325744174⟩⟩,
    ⟨⟨1408749273088,1443109011456⟩,⟨-7517179666,7518671674⟩⟩,
    ⟨⟨1443109011456,1477468749824⟩,⟨-7711464416,7713303342⟩⟩,
    ⟨⟨1477468749824,1511828488192⟩,⟨-7907392894,7909659426⟩⟩,
    ⟨⟨1511828488192,1546188226560⟩,⟨-8104968680,8107762280⟩⟩,
    ⟨⟨1546188226560,1580547964928⟩,⟨-8304193571,8307636840⟩⟩,
    ⟨⟨1580547964928,1614907703296⟩,⟨-8505067137,8509311206⟩⟩,
    ⟨⟨1614907703296,1649267441664⟩,⟨-8707586192,8712817358⟩⟩,
    ⟨⟨1649267441664,1683627180032⟩,⟨-8911744132,8918192043⟩⟩,
    ⟨⟨1683627180032,1717986918400⟩,⟨-9117530114,9125477862⟩⟩]

private def slab1_13 : List Cell := [
    ⟨⟨1717986918400,1752346656768⟩,⟨-9324928054,9334724615⟩⟩,
    ⟨⟨1752346656768,1786706395136⟩,⟨-9533915383,9545990951⟩⟩,
    ⟨⟨1786706395136,1821066133504⟩,⟨-9744461512,9759346412⟩⟩,
    ⟨⟨1821066133504,1855425871872⟩,⟨-9956525944,9974873937⟩⟩,
    ⟨⟨1855425871872,1889785610240⟩,⟨-10170055935,10192672964⟩⟩,
    ⟨⟨1889785610240,1924145348608⟩,⟨-10384983620,10412863235⟩⟩,
    ⟨⟨1924145348608,1958505086976⟩,⟨-10601222455,10635589503⟩⟩,
    ⟨⟨1958505086976,1992864825344⟩,⟨-10818662837,10861027313⟩⟩,
    ⟨⟨1992864825344,2027224563712⟩,⟨-11037166693,11089390144⟩⟩,
    ⟨⟨2027224563712,2061584302080⟩,⟨-11256560810,11320938199⟩⟩,
    ⟨⟨2061584302080,2095944040448⟩,⟨-11476628596,11555989239⟩⟩,
    ⟨⟨2095944040448,2130303778816⟩,⟨-11697099931,11794931936⟩⟩,
    ⟨⟨2130303778816,2164663517184⟩,⟨-11917638630,12038242328⟩⟩,
    ⟨⟨2164663517184,2199023255552⟩,⟨-12137826982,12286504098⟩⟩,
    ⟨⟨2199023255552,2233382993920⟩,⟨-12357146675,12540433561⟩⟩,
    ⟨⟨2233382993920,2267742732288⟩,⟨-12574955267,12800910464⟩⟩,
    ⟨⟨2267742732288,2302102470656⟩,⟨-12790457148,13069015934⟩⟩,
    ⟨⟨2302102470656,2336462209024⟩,⟨-13002667725,13346079252⟩⟩,
    ⟨⟨2336462209024,2370821947392⟩,⟨-13210369235,13633735485⟩⟩,
    ⟨⟨2370821947392,2405181685760⟩,⟨-13412056231,13933996516⟩⟩,
    ⟨⟨2405181685760,2439541424128⟩,⟨-13605868343,14249338568⟩⟩,
    ⟨⟨2439541424128,2473901162496⟩,⟨-13789507321,14582810057⟩⟩,
    ⟨⟨2473901162496,2508260900864⟩,⟨-13960134716,14938164486⟩⟩,
    ⟨⟨2508260900864,2542620639232⟩,⟨-14114245669,15320024195⟩⟩,
    ⟨⟨2542620639232,2576980377600⟩,⟨-14247513248,15734082105⟩⟩,
    ⟨⟨2576980377600,2611340115968⟩,⟨-14354596467,16187350254⟩⟩,
    ⟨⟨2611340115968,2645699854336⟩,⟨-14428903545,16688465953⟩⟩,
    ⟨⟨2645699854336,2680059592704⟩,⟨-14462299986,17248068854⟩⟩]

private def slab1_14 : List Cell := [
    ⟨⟨2680059592704,2714419331072⟩,⟨-14444748696,17879265288⟩⟩,
    ⟨⟨2714419331072,2748779069440⟩,⟨-14363866364,18598199936⟩⟩,
    ⟨⟨2748779069440,2783138807808⟩,⟨-14204376757,19424759457⟩⟩,
    ⟨⟨2783138807808,2817498546176⟩,⟨-13947437148,20383438254⟩⟩,
    ⟨⟨2817498546176,2851858284544⟩,⟨-13569808709,21504403277⟩⟩,
    ⟨⟨2851858284544,2886218022912⟩,⟨-13042835134,22824802950⟩⟩,
    ⟨⟨2886218022912,2920577761280⟩,⟨-12331185789,24390375167⟩⟩,
    ⟨⟨2920577761280,2954937499648⟩,⟨-11391310069,26257421105⟩⟩,
    ⟨⟨2954937499648,2989297238016⟩,⟨-10169538035,28495225683⟩⟩,
    ⟨⟨2989297238016,3023656976384⟩,⟨-8599748616,31189022086⟩⟩,
    ⟨⟨3023656976384,3058016714752⟩,⟨-6600510272,34443617119⟩⟩,
    ⟨⟨3058016714752,3092376453120⟩,⟨-4071579876,38387816238⟩⟩,
    ⟨⟨3092376453120,3126736191488⟩,⟨-889623545,43179811877⟩⟩,
    ⟨⟨3126736191488,3143916060672⟩,⟨3147526796,45941279029⟩⟩,
    ⟨⟨3143916060672,3161095929856⟩,⟨5419618049,49001049041⟩⟩,
    ⟨⟨3161095929856,3178275799040⟩,⟨7955039401,52379841779⟩⟩,
    ⟨⟨3178275799040,3195455668224⟩,⟨10782460020,56112143136⟩⟩,
    ⟨⟨3195455668224,3212635537408⟩,⟨13933612382,60236098340⟩⟩,
    ⟨⟨3212635537408,3229815406592⟩,⟨17443607426,64793882793⟩⟩,
    ⟨⟨3229815406592,3246995275776⟩,⟨21351279293,69832106400⟩⟩,
    ⟨⟨3246995275776,3264175144960⟩,⟨25699561790,75402253438⟩⟩,
    ⟨⟨3264175144960,3281355014144⟩,⟨30535898649,81561159871⟩⟩,
    ⟨⟨3281355014144,3298534883328⟩,⟨35912689605,88371529823⟩⟩,
    ⟨⟨3298534883328,3315714752512⟩,⟨41887774169,95902492560⟩⟩,
    ⟨⟨3315714752512,3332894621696⟩,⟨48524954719,104230200892⟩⟩,
    ⟨⟨3332894621696,3350074490880⟩,⟨55894560204,113438471240⟩⟩,
    ⟨⟨3350074490880,3367254360064⟩,⟨64074051236,123619464788⟩⟩,
    ⟨⟨3367254360064,3384434229248⟩,⟨73148666688,134874408025⟩⟩]

private def slab1_15 : List Cell := [
    ⟨⟨3384434229248,3401614098432⟩,⟨83212111013,147314349539⟩⟩,
    ⟨⟨3401614098432,3418793967616⟩,⟨94367280357,161060948205⟩⟩,
    ⟨⟨3418793967616,3435973836800⟩,⟨106727024062,176247285642⟩⟩,
    ⟨⟨3435973836800,3453153705984⟩,⟨120414936296,193018693139⟩⟩,
    ⟨⟨3453153705984,3470333575168⟩,⟨135566170310,211533579959⟩⟩,
    ⟨⟨3470333575168,3487513444352⟩,⟨152328264969,231964246020⟩⟩,
    ⟨⟨3487513444352,3504693313536⟩,⟨170861969881,254497657288⟩⟩,
    ⟨⟨3504693313536,3521873182720⟩,⟨191342051411,279336156855⟩⟩,
    ⟨⟨3521873182720,3539053051904⟩,⟨213958057121,306698078442⟩⟩,
    ⟨⟨3539053051904,3556232921088⟩,⟨238915010679,336818222096⟩⟩,
    ⟨⟨3556232921088,3564822855680⟩,⟨266639505997,352933435151⟩⟩,
    ⟨⟨3564822855680,3573412790272⟩,⟨281440107082,369888435770⟩⟩,
    ⟨⟨3573412790272,3582002724864⟩,⟨296971931136,387662611993⟩⟩,
    ⟨⟨3582002724864,3590592659456⟩,⟨313267311512,406291069163⟩⟩,
    ⟨⟨3590592659456,3599182594048⟩,⟨330359631953,425809933297⟩⟩,
    ⟨⟨3599182594048,3607772528640⟩,⟨348283319661,446256328131⟩⟩,
    ⟨⟨3607772528640,3616362463232⟩,⟨367073832854,467668344944⟩⟩,
    ⟨⟨3616362463232,3624952397824⟩,⟨386767642200,490085004466⟩⟩,
    ⟨⟨3624952397824,3633542332416⟩,⟨407402205496,513546210176⟩⟩,
    ⟨⟨3633542332416,3642132267008⟩,⟨429015934921,538092692231⟩⟩,
    ⟨⟨3642132267008,3650722201600⟩,⟨451648156173,563765941291⟩⟩,
    ⟨⟨3650722201600,3659312136192⟩,⟨475339058771,590608131464⟩⟩,
    ⟨⟨3659312136192,3667902070784⟩,⟨500129636785,618662031624⟩⟩,
    ⟨⟨3667902070784,3676492005376⟩,⟨526061619243,647970904336⟩⟩,
    ⟨⟨3676492005376,3685081939968⟩,⟨553177389456,678578391662⟩⟩,
    ⟨⟨3685081939968,3693671874560⟩,⟨581519892514,710528387139⟩⟩,
    ⟨⟨3693671874560,3702261809152⟩,⟨611132530201,743864893283⟩⟩,
    ⟨⟨3702261809152,3710851743744⟩,⟨642059042618,778631864014⟩⟩]

private def slab1_16 : List Cell := [
    ⟨⟨3710851743744,3719441678336⟩,⟨674343375830,814873031509⟩⟩,
    ⟨⟨3719441678336,3728031612928⟩,⟨708029534908,852631717046⟩⟩,
    ⟨⟨3728031612928,3736621547520⟩,⟨743161421801,891950625575⟩⟩,
    ⟨⟨3736621547520,3745211482112⟩,⟨779782657568,932871623851⟩⟩,
    ⟨⟨3745211482112,3753801416704⟩,⟨817936388606,975435502159⟩⟩,
    ⟨⟨3753801416704,3762391351296⟩,⟨857665076614,1019681719842⟩⟩,
    ⟨⟨3762391351296,3770981285888⟩,⟨899010272234,1065648135056⟩⟩,
    ⟨⟨3770981285888,3779571220480⟩,⟨942012372422,1113370719437⟩⟩,
    ⟨⟨3779571220480,3788161155072⟩,⟨986710361853,1162883258603⟩⟩,
    ⟨⟨3788161155072,3796751089664⟩,⟨1033141538860,1214217039726⟩⟩,
    ⟨⟨3796751089664,3805341024256⟩,⟨1081341226657,1267400527708⟩⟩,
    ⟨⟨3805341024256,3813930958848⟩,⟨1131342470874,1322459031821⟩⟩,
    ⟨⟨3813930958848,3822520893440⟩,⟨1183175724729,1379414365025⟩⟩,
    ⟨⟨3822520893440,3831110828032⟩,⟨1236868523455,1438284498503⟩⟩,
    ⟨⟨3831110828032,3839700762624⟩,⟨1292445149948,1499083214330⟩⟩,
    ⟨⟨3839700762624,3848290697216⟩,⟨1349926293947,1561819759530⟩⟩,
    ⟨⟨3848290697216,3856880631808⟩,⟨1409328707370,1626498505107⟩⟩,
    ⟨⟨3856880631808,3865470566400⟩,⟨1470664858829,1693118613947⟩⟩,
    ⟨⟨3865470566400,3874060500992⟩,⟨1533942590638,1761673721793⟩⟩,
    ⟨⟨3874060500992,3882650435584⟩,⟨1599164781996,1832151635710⟩⟩,
    ⟨⟨3882650435584,3891240370176⟩,⟨1666329022288,1904534054653⟩⟩,
    ⟨⟨3891240370176,3899830304768⟩,⟨1735427298754,1978796316892⟩⟩,
    ⟨⟨3899830304768,3908420239360⟩,⟨1806445702968,2054907179080⟩⟩,
    ⟨⟨3908420239360,3917010173952⟩,⟨1879364160752,2132828631731⟩⟩,
    ⟨⟨3917010173952,3925600108544⟩,⟨1954156190240,2212515755752⟩⟩,
    ⟨⟨3925600108544,3934190043136⟩,⟨2030788692859,2293916624454⟩⟩,
    ⟨⟨3934190043136,3942779977728⟩,⟨2109221781895,2376972255139⟩⟩,
    ⟨⟨3942779977728,3951369912320⟩,⟨2189408653203,2461616613929⟩⟩]

private def slab1_17 : List Cell := [
    ⟨⟨3951369912320,3959959846912⟩,⟨2271295502342,2547776676980⟩⟩,
    ⟨⟨3959959846912,3968549781504⟩,⟨2354821492068,2635372550578⟩⟩,
    ⟨⟨3968549781504,3977139716096⟩,⟨2439918773675,2724317651875⟩⟩,
    ⟨⟨3977139716096,3985729650688⟩,⟨2526512565096,2814518951235⟩⟩,
    ⟨⟨3985729650688,3994319585280⟩,⟨2614521288018,2905877276228⟩⟩,
    ⟨⟨3994319585280,3998614552576⟩,⟨2704352859934,2951822468186⟩⟩,
    ⟨⟨3998614552576,4002909519872⟩,⟨2749493355641,2998151843776⟩⟩,
    ⟨⟨4002909519872,4007204487168⟩,⟨2794929541728,3044716777784⟩⟩,
    ⟨⟨4007204487168,4011499454464⟩,⟨2840648662050,3091503013668⟩⟩,
    ⟨⟨4011499454464,4015794421760⟩,⟨2886637607562,3138496006029⟩⟩,
    ⟨⟨4015794421760,4020089389056⟩,⟨2932882929570,3185680937647⟩⟩,
    ⟨⟨4020089389056,4024384356352⟩,⟨2979370853860,3233042737268⟩⟩,
    ⟨⟨4024384356352,4028679323648⟩,⟨3026087295682,3280566098086⟩⟩,
    ⟨⟨4028679323648,4032974290944⟩,⟨3073017875563,3328235496890⟩⟩,
    ⟨⟨4032974290944,4037269258240⟩,⟨3120147935914,3376035213812⟩⟩,
    ⟨⟨4037269258240,4041564225536⟩,⟨3167462558384,3423949352643⟩⟩,
    ⟨⟨4041564225536,4045859192832⟩,⟨3214946581943,3471961861636⟩⟩,
    ⟨⟨4045859192832,4050154160128⟩,⟨3262584621622,3520056554769⟩⟩,
    ⟨⟨4050154160128,4054449127424⟩,⟨3310361087885,3568217133388⟩⟩,
    ⟨⟨4054449127424,4058744094720⟩,⟨3358260206571,3616427208174⟩⟩,
    ⟨⟨4058744094720,4063039062016⟩,⟨3406266039362,3664670321376⟩⟩,
    ⟨⟨4063039062016,4067334029312⟩,⟨3454362504707,3712929969247⟩⟩,
    ⟨⟨4067334029312,4071628996608⟩,⟨3502533399169,3761189624604⟩⟩,
    ⟨⟨4071628996608,4075923963904⟩,⟨3550762419104,3809432759468⟩⟩,
    ⟨⟨4075923963904,4080218931200⟩,⟨3599033182642,3857642867700⟩⟩,
    ⟨⟨4080218931200,4084513898496⟩,⟨3647329251883,3905803487578⟩⟩,
    ⟨⟨4084513898496,4088808865792⟩,⟨3695634155259,3953898224245⟩⟩,
    ⟨⟨4088808865792,4093103833088⟩,⟨3743931409993,4001910771962⟩⟩]

private def slab1_18 : List Cell := [
    ⟨⟨4093103833088,4097398800384⟩,⟨3792204544586,4049824936107⟩⟩,
    ⟨⟨4097398800384,4101693767680⟩,⟨3840437121272,4097624654850⟩⟩,
    ⟨⟨4101693767680,4105988734976⟩,⟨3888612758375,4145294020451⟩⟩,
    ⟨⟨4105988734976,4110283702272⟩,⟨3936715152506,4192817300118⟩⟩,
    ⟨⟨4110283702272,4114578669568⟩,⟨3984728100523,4240178956363⟩⟩,
    ⟨⟨4114578669568,4118873636864⟩,⟨4032635521217,4287363666810⟩⟩,
    ⟨⟨4118873636864,4123168604160⟩,⟨4080421476631,4334356343400⟩⟩,
    ⟨⟨4123168604160,4127463571456⟩,⟨4128070192979,4381142150940⟩⟩,
    ⟨⟨4127463571456,4131758538752⟩,⟨4175566081098,4427706524955⟩⟩,
    ⟨⟨4131758538752,4136053506048⟩,⟨4222893756373,4474035188794⟩⟩,
    ⟨⟨4136053506048,4140348473344⟩,⟨4270038058088,4520114169962⟩⟩,
    ⟨⟨4140348473344,4144643440640⟩,⟨4316984068152,4565929815628⟩⟩,
    ⟨⟨4144643440640,4148938407936⟩,⟨4363717129157,4611468807290⟩⟩,
    ⟨⟨4148938407936,4153233375232⟩,⟨4410222861711,4656718174555⟩⟩,
    ⟨⟨4153233375232,4157528342528⟩,⟨4456487181024,4701665308023⟩⟩,
    ⟨⟨4157528342528,4161823309824⟩,⟨4502496312698,4746297971248⟩⟩,
    ⟨⟨4161823309824,4166118277120⟩,⟨4548236807685,4790604311757⟩⟩,
    ⟨⟨4166118277120,4170413244416⟩,⟨4593695556397,4834572871116⟩⟩,
    ⟨⟨4170413244416,4174708211712⟩,⟨4638859801928,4878192594042⟩⟩,
    ⟨⟨4174708211712,4179003179008⟩,⟨4683717152372,4921452836535⟩⟩,
    ⟨⟨4179003179008,4183298146304⟩,⟨4728255592218,4964343373056⟩⟩,
    ⟨⟨4183298146304,4187593113600⟩,⟨4772463492812,5006854402728⟩⟩,
    ⟨⟨4187593113600,4191888080896⟩,⟨4816329621861,5048976554585⟩⟩,
    ⟨⟨4191888080896,4196183048192⟩,⟨4859843151995,5090700891860⟩⟩,
    ⟨⟨4196183048192,4200478015488⟩,⟨4902993668354,5132018915342⟩⟩,
    ⟨⟨4200478015488,4204772982784⟩,⟨4945771175235,5172922565802⟩⟩,
    ⟨⟨4204772982784,4209067950080⟩,⟨4988166101769,5213404225519⟩⟩,
    ⟨⟨4209067950080,4213362917376⟩,⟨5030169306657,5253456718909⟩⟩]

private def slab1_19 : List Cell := [
    ⟨⟨4213362917376,4217657884672⟩,⟨5071772081975,5293073312310⟩⟩,
    ⟨⟨4217657884672,4221952851968⟩,⟨5112966156042,5332247712910⟩⟩,
    ⟨⟨4221952851968,4226247819264⟩,⟨5153743695396,5370974066880⟩⟩,
    ⟨⟨4226247819264,4230542786560⟩,⟨5194097305872,5409246956722⟩⟩,
    ⟨⟨4230542786560,4234837753856⟩,⟨5234020032819,5447061397869⟩⟩,
    ⟨⟨4234837753856,4239132721152⟩,⟨5273505360473,5484412834574⟩⟩,
    ⟨⟨4239132721152,4243427688448⟩,⟨5312547210517,5521297135108⟩⟩,
    ⟨⟨4243427688448,4247722655744⟩,⟨5351139939855,5557710586326⟩⟩,
    ⟨⟨4247722655744,4252017623040⟩,⟨5389278337625,5593649887609⟩⟩,
    ⟨⟨4252017623040,4256312590336⟩,⟨5426957621489,5629112144244⟩⟩,
    ⟨⟨4256312590336,4260607557632⟩,⟨5464173433235,5664094860260⟩⟩,
    ⟨⟨4260607557632,4264902524928⟩,⟨5500921833715,5698595930772⟩⟩,
    ⟨⟨4264902524928,4269197492224⟩,⟨5537199297165,5732613633860⟩⟩,
    ⟨⟨4269197492224,4273492459520⟩,⟨5573002704935,5766146622024⟩⟩,
    ⟨⟨4273492459520,4277787426816⟩,⟨5608329338674,5799193913260⟩⟩,
    ⟨⟨4277787426816,4282082394112⟩,⟨5643176872995,5831754881777⟩⟩,
    ⟨⟨4282082394112,4286377361408⟩,⟨5677543367673,5863829248415⟩⟩,
    ⟨⟨4286377361408,4290672328704⟩,⟨5711427259395,5895417070771⟩⟩,
    ⟨⟨4290672328704,4294967296000⟩,⟨5744827353114,5926518733100⟩⟩,
    ⟨⟨4294967296000,4299262263296⟩,⟨5777742813038,5957134935998⟩⟩,
    ⟨⟨4299262263296,4303557230592⟩,⟨5810173153290,5987266685920⟩⟩,
    ⟨⟨4303557230592,4307852197888⟩,⟨5842118228274,6016915284547⟩⟩,
    ⟨⟨4307852197888,4312147165184⟩,⟨5873578222784,6046082318059⟩⟩,
    ⟨⟨4312147165184,4316442132480⟩,⟨5904553641891,6074769646310⟩⟩,
    ⟨⟨4316442132480,4320737099776⟩,⟨5935045300645,6102979391972⟩⟩,
    ⟨⟨4320737099776,4325032067072⟩,⟨5965054313609,6130713929638⟩⟩,
    ⟨⟨4325032067072,4329327034368⟩,⟨5994582084277,6157975874943⟩⟩,
    ⟨⟨4329327034368,4333622001664⟩,⟨6023630294395,6184768073706⟩⟩]

private def slab1_20 : List Cell := [
    ⟨⟨4333622001664,4337916968960⟩,⟨6052200893217,6211093591124⟩⟩,
    ⟨⟨4337916968960,4342211936256⟩,⟨6080296086715,6236955701042⟩⟩,
    ⟨⟨4342211936256,4346506903552⟩,⟨6107918326794,6262357875319⟩⟩,
    ⟨⟨4346506903552,4350801870848⟩,⟨6135070300502,6287303773306⟩⟩,
    ⟨⟨4350801870848,4355096838144⟩,⟨6161754919297,6311797231457⟩⟩,
    ⟨⟨4355096838144,4363686772736⟩,⟨6187459322467,6359517668460⟩⟩,
    ⟨⟨4363686772736,4372276707328⟩,⟨6238526265614,6405401640194⟩⟩,
    ⟨⟨4372276707328,4380866641920⟩,⟨6287778684226,6449561969142⟩⟩,
    ⟨⟨4380866641920,4389456576512⟩,⟨6335248194841,6492036598249⟩⟩,
    ⟨⟨4389456576512,4398046511104⟩,⟨6380968848679,6532865079803⟩⟩,
    ⟨⟨4398046511104,4406636445696⟩,⟨6424976823405,6572088304172⟩⟩,
    ⟨⟨4406636445696,4415226380288⟩,⟨6467310127932,6609748244338⟩⟩,
    ⟨⟨4415226380288,4423816314880⟩,⟨6508008321404,6645887716647⟩⟩,
    ⟨⟨4423816314880,4432406249472⟩,⟨6547112247272,6680550158008⟩⟩,
    ⟨⟨4432406249472,4440996184064⟩,⟨6584663783070,6713779419568⟩⟩,
    ⟨⟨4440996184064,4449586118656⟩,⟨6620705606285,6745619576721⟩⟩,
    ⟨⟨4449586118656,4458176053248⟩,⟨6655280976504,6776114755156⟩⟩,
    ⟨⟨4458176053248,4466765987840⟩,⟨6688433533833,6805308972556⟩⟩,
    ⟨⟨4466765987840,4475355922432⟩,⟨6720207113412,6833245995415⟩⟩,
    ⟨⟨4475355922432,4483945857024⟩,⟨6750645575736,6859969210397⟩⟩,
    ⟨⟨4483945857024,4492535791616⟩,⟨6779792652342,6885521509572⟩⟩,
    ⟨⟨4492535791616,4501125726208⟩,⟨6807691806356,6909945188837⟩⟩,
    ⟨⟨4501125726208,4509715660800⟩,⟨6834386107300,6933281858777⟩⟩,
    ⟨⟨4509715660800,4518305595392⟩,⟨6859918119502,6955572367212⟩⟩,
    ⟨⟨4518305595392,4526895529984⟩,⟨6884329803418,6976856732673⟩⟩,
    ⟨⟨4526895529984,4535485464576⟩,⟨6907662429123,6997174088032⟩⟩,
    ⟨⟨4535485464576,4544075399168⟩,⟨6929956501238,7016562633542⟩⟩,
    ⟨⟨4544075399168,4552665333760⟩,⟨6951251694533,7035059598540⟩⟩]

private def slab1_21 : List Cell := [
    ⟨⟨4552665333760,4561255268352⟩,⟨6971586799448,7052701211098⟩⟩,
    ⟨⟨4561255268352,4569845202944⟩,⟨6990999676805,7069522674931⟩⟩,
    ⟨⟨4569845202944,4578435137536⟩,⟨7009527220968,7085558152896⟩⟩,
    ⟨⟨4578435137536,4587025072128⟩,⟨7027205330763,7100840756449⟩⟩,
    ⟨⟨4587025072128,4595615006720⟩,⟨7044068887463,7115402540475⟩⟩,
    ⟨⟨4595615006720,4604204941312⟩,⟨7060151739205,7129274502900⟩⟩,
    ⟨⟨4604204941312,4612794875904⟩,⟨7075486691212,7142486588587⟩⟩,
    ⟨⟨4612794875904,4621384810496⟩,⟨7090105501234,7155067697001⟩⟩,
    ⟨⟨4621384810496,4629974745088⟩,⟨7104038879663,7167045693198⟩⟩,
    ⟨⟨4629974745088,4638564679680⟩,⟨7117316493800,7178447421695⟩⟩,
    ⟨⟨4638564679680,4647154614272⟩,⟨7129966975800,7189298722856⟩⟩,
    ⟨⟨4647154614272,4655744548864⟩,⟨7142017933835,7199624451406⟩⟩,
    ⟨⟨4655744548864,4664334483456⟩,⟨7153495966075,7209448496763⟩⟩,
    ⟨⟨4664334483456,4672924418048⟩,⟨7164426677089,7218793804878⟩⟩,
    ⟨⟨4672924418048,4681514352640⟩,⟨7174834696331,7227682401315⟩⟩,
    ⟨⟨4681514352640,4690104287232⟩,⟨7184743698380,7236135415322⟩⟩,
    ⟨⟨4690104287232,4698694221824⟩,⟨7194176424639,7244173104667⟩⟩,
    ⟨⟨4698694221824,4707284156416⟩,⟨7203154706239,7251814881047⟩⟩,
    ⟨⟨4707284156416,4715874091008⟩,⟨7211699487892,7259079335884⟩⟩,
    ⟨⟨4715874091008,4724464025600⟩,⟨7219830852489,7265984266353⟩⟩,
    ⟨⟨4724464025600,4733053960192⟩,⟨7227568046246,7272546701502⟩⟩,
    ⟨⟨4733053960192,4741643894784⟩,⟨7234929504210,7278782928334⟩⟩,
    ⟨⟨4741643894784,4750233829376⟩,⟨7241932875997,7284708517745⟩⟩,
    ⟨⟨4750233829376,4758823763968⟩,⟨7248595051594,7290338350232⟩⟩,
    ⟨⟨4758823763968,4767413698560⟩,⟨7254932187131,7295686641276⟩⟩,
    ⟨⟨4767413698560,4776003633152⟩,⟨7260959730500,7300766966331⟩⟩,
    ⟨⟨4776003633152,4784593567744⟩,⟨7266692446733,7305592285370⟩⟩,
    ⟨⟨4784593567744,4793183502336⟩,⟨7272144443066,7310174966930⟩⟩]

private def slab1_22 : List Cell := [
    ⟨⟨4793183502336,4810363371520⟩,⟨7276659136452,7318712560455⟩⟩,
    ⟨⟨4810363371520,4827543240704⟩,⟨7286286419310,7326359865026⟩⟩,
    ⟨⟨4827543240704,4844723109888⟩,⟨7294991338678,7333251327236⟩⟩,
    ⟨⟨4844723109888,4861902979072⟩,⟨7302861320436,7339459559283⟩⟩,
    ⟨⟨4861902979072,4879082848256⟩,⟨7309975849618,7345050438440⟩⟩,
    ⟨⟨4879082848256,4896262717440⟩,⟨7316407125327,7350083686866⟩⟩,
    ⟨⟨4896262717440,4913442586624⟩,⟨7322220674531,7354613410169⟩⟩,
    ⟨⟨4913442586624,4930622455808⟩,⟨7327475924624,7358688595876⟩⟩,
    ⟨⟨4930622455808,4947802324992⟩,⟨7332226735367,7362353573378⟩⟩,
    ⟨⟨4947802324992,4964982194176⟩,⟨7336521891342,7365648437178⟩⟩,
    ⟨⟨4964982194176,4982162063360⟩,⟨7340405556463,7368609435448⟩⟩,
    ⟨⟨4982162063360,4999341932544⟩,⟨7343917692341,7371269325988⟩⟩,
    ⟨⟨4999341932544,5016521801728⟩,⟨7347094442469,7373657701732⟩⟩,
    ⟨⟨5016521801728,5033701670912⟩,⟨7349968484285,7375801287907⟩⟩,
    ⟨⟨5033701670912,5050881540096⟩,⟨7352569351219,7377724212931⟩⟩,
    ⟨⟨5050881540096,5068061409280⟩,⟨7354923726789,7379448255040⟩⟩,
    ⟨⟨5068061409280,5085241278464⟩,⟨7357055712800,7380993066586⟩⟩,
    ⟨⟨5085241278464,5102421147648⟩,⟨7358987073606,7382376377786⟩⟩,
    ⟨⟨5102421147648,5119601016832⟩,⟨7360737458318,7383614181664⟩⟩,
    ⟨⟨5119601016832,5136780886016⟩,⟨7362324602754,7384720901773⟩⟩,
    ⟨⟨5136780886016,5153960755200⟩,⟨7363764512797,7385709544195⟩⟩,
    ⟨⟨5153960755200,5171140624384⟩,⟨7365071630751,7386627281241⟩⟩,
    ⟨⟨5171140624384,5188320493568⟩,⟨7366258986158,7387518085238⟩⟩,
    ⟨⟨5188320493568,5205500362752⟩,⟨7367338332437,7388310951215⟩⟩,
    ⟨⟨5205500362752,5222680231936⟩,⟨7368320270613,7389015646512⟩⟩,
    ⟨⟨5222680231936,5257039970304⟩,⟨7368116223173,7390730860489⟩⟩,
    ⟨⟨5257039970304,5291399708672⟩,⟨7369696972890,7391753384649⟩⟩,
    ⟨⟨5291399708672,5325759447040⟩,⟨7371018862732,7392543959059⟩⟩]

private def slab1_23 : List Cell := [
    ⟨⟨5325759447040,5360119185408⟩,⟨7372130121501,7393146802043⟩⟩,
    ⟨⟨5360119185408,5394478923776⟩,⟨7373069943110,7393597786347⟩⟩,
    ⟨⟨5394478923776,5428838662144⟩,⟨7373870173540,7393926008202⟩⟩,
    ⟨⟨5428838662144,5463198400512⟩,⟨7374556684990,7394155063271⟩⟩,
    ⟨⟨5463198400512,5497558138880⟩,⟨7375150494437,7394304083610⟩⟩,
    ⟨⟨5497558138880,5531917877248⟩,⟨7375668673676,7394388579953⟩⟩,
    ⟨⟨5531917877248,5566277615616⟩,⟨7376125089373,7394421125608⟩⟩,
    ⟨⟨5566277615616,5634997092352⟩,⟨7374447828752,7396492785789⟩⟩,
    ⟨⟨5634997092352,5703716569088⟩,⟨7375234206663,7396290146636⟩⟩,
    ⟨⟨5703716569088,5772436045824⟩,⟨7375905961097,7396002633445⟩⟩,
    ⟨⟨5772436045824,5841155522560⟩,⟨7376499121878,7395662400749⟩⟩,
    ⟨⟨5841155522560,5909874999296⟩,⟨7377037490879,7395290526805⟩⟩,
    ⟨⟨5909874999296,6047313952768⟩,⟨7372993265450,7399443669984⟩⟩,
    ⟨⟨6047313952768,6184752906240⟩,⟨7374361734460,7398195236774⟩⟩,
    ⟨⟨6184752906240,6322191859712⟩,⟨7375642342076,7396966660810⟩⟩,
    ⟨⟨6322191859712,6597069766656⟩,⟨7364309454665,7408321946312⟩⟩]

private def cells1 : List Cell :=
    slab1_0 ++ (
    slab1_1 ++ (
    slab1_2 ++ (
    slab1_3 ++ (
    slab1_4 ++ (
    slab1_5 ++ (
    slab1_6 ++ (
    slab1_7 ++ (
    slab1_8 ++ (
    slab1_9 ++ (
    slab1_10 ++ (
    slab1_11 ++ (
    slab1_12 ++ (
    slab1_13 ++ (
    slab1_14 ++ (
    slab1_15 ++ (
    slab1_16 ++ (
    slab1_17 ++ (
    slab1_18 ++ (
    slab1_19 ++ (
    slab1_20 ++ (
    slab1_21 ++ (
    slab1_22 ++ (
    slab1_23)))))))))))))))))))))))

private def cuts1 : List ℤ :=
    [-252676419703, -166914512736, -94346745303, -33873605775,
     16703929103, 58485370958, 92570231419, 121157533741,
     145346789552, 166237510480, 184929208152, 201421882569,
     216815045358, 231108696519, 244302836052, 256397463958,
     267392580235, 278387696513, 288283301163, 298178905813,
     308074510463, 317970115113, 327865719763, 337761324413,
     347656929063, 357552533713, 367448138363, 378443254641,
     389438370919, 401532998824, 413627626730, 420224696496]

private theorem row1 : Table 1 := by
    refine ⟨cells1, (-351632466203), cuts1, ?_, ?_, ?_, ?_⟩
    · have z0 : valid 1 (-6597069766656) (-4518305595392) slab1_0 = true := by
          decide +kernel
      have z1 : valid 1 (-4518305595392) (-4131758538752) slab1_1 = true := by
          decide +kernel
      have z2 : valid 1 (-4131758538752) (-3891240370176) slab1_2 = true := by
          decide +kernel
      have z3 : valid 1 (-3891240370176) (-3715146711040) slab1_3 = true := by
          decide +kernel
      have z4 : valid 1 (-3715146711040) (-3594887626752) slab1_4 = true := by
          decide +kernel
      have z5 : valid 1 (-3594887626752) (-3474628542464) slab1_5 = true := by
          decide +kernel
      have z6 : valid 1 (-3474628542464) (-3354369458176) slab1_6 = true := by
          decide +kernel
      have z7 : valid 1 (-3354369458176) (-3143916060672) slab1_7 = true := by
          decide +kernel
      have z8 : valid 1 (-3143916060672) (-2851858284544) slab1_8 = true := by
          decide +kernel
      have z9 : valid 1 (-2851858284544) (-2164663517184) slab1_9 = true := by
          decide +kernel
      have z10 : valid 1 (-2164663517184) (-1202590842880) slab1_10 = true := by
          decide +kernel
      have z11 : valid 1 (-1202590842880) (481036337152) slab1_11 = true := by
          decide +kernel
      have z12 : valid 1 (481036337152) (1717986918400) slab1_12 = true := by
          decide +kernel
      have z13 : valid 1 (1717986918400) (2680059592704) slab1_13 = true := by
          decide +kernel
      have z14 : valid 1 (2680059592704) (3384434229248) slab1_14 = true := by
          decide +kernel
      have z15 : valid 1 (3384434229248) (3710851743744) slab1_15 = true := by
          decide +kernel
      have z16 : valid 1 (3710851743744) (3951369912320) slab1_16 = true := by
          decide +kernel
      have z17 : valid 1 (3951369912320) (4093103833088) slab1_17 = true := by
          decide +kernel
      have z18 : valid 1 (4093103833088) (4213362917376) slab1_18 = true := by
          decide +kernel
      have z19 : valid 1 (4213362917376) (4333622001664) slab1_19 = true := by
          decide +kernel
      have z20 : valid 1 (4333622001664) (4552665333760) slab1_20 = true := by
          decide +kernel
      have z21 : valid 1 (4552665333760) (4793183502336) slab1_21 = true := by
          decide +kernel
      have z22 : valid 1 (4793183502336) (5325759447040) slab1_22 = true := by
          decide +kernel
      have z23 : valid 1 (5325759447040) (6597069766656) slab1_23 = true := by
          decide +kernel
      exact
          join z0 <|
          join z1 <|
          join z2 <|
          join z3 <|
          join z4 <|
          join z5 <|
          join z6 <|
          join z7 <|
          join z8 <|
          join z9 <|
          join z10 <|
          join z11 <|
          join z12 <|
          join z13 <|
          join z14 <|
          join z15 <|
          join z16 <|
          join z17 <|
          join z18 <|
          join z19 <|
          join z20 <|
          join z21 <|
          join z22 <|
          z23
    · unfold cuts1
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      trivial
    all_goals
        rw [Panel.center,scaled,show coefficient 1 0 = 6568198954059681 from rfl,
            show (band 1).μ = 7187515008388 from rfl]
        norm_num [val,cuts1,last]

private def slab0_0 : List Cell := [
    ⟨⟨-6597069766656,-6322191859712⟩,⟨-7210726969768,-7164300050843⟩⟩,
    ⟨⟨-6322191859712,-6047313952768⟩,⟨-7217896732069,-7157118042924⟩⟩,
    ⟨⟨-6047313952768,-5772436045824⟩,⟨-7225567988377,-7149384445175⟩⟩,
    ⟨⟨-5772436045824,-5497558138880⟩,⟨-7233673883800,-7140960995893⟩⟩,
    ⟨⟨-5497558138880,-5360119185408⟩,⟨-7209330484455,-7164816448538⟩⟩,
    ⟨⟨-5360119185408,-5222680231936⟩,⟨-7210771614720,-7162264904371⟩⟩,
    ⟨⟨-5222680231936,-5153960755200⟩,⟨-7202820397917,-7169224162703⟩⟩,
    ⟨⟨-5153960755200,-5085241278464⟩,⟨-7202785034383,-7167759290451⟩⟩,
    ⟨⟨-5085241278464,-5016521801728⟩,⟨-7202399666598,-7165890678997⟩⟩,
    ⟨⟨-5016521801728,-4947802324992⟩,⟨-7201482202386,-7163422072328⟩⟩,
    ⟨⟨-4947802324992,-4879082848256⟩,⟨-7199758921365,-7160059438556⟩⟩,
    ⟨⟨-4879082848256,-4844723109888⟩,⟨-7194799459386,-7161611839674⟩⟩,
    ⟨⟨-4844723109888,-4810363371520⟩,⟨-7193079255589,-7159132421605⟩⟩,
    ⟨⟨-4810363371520,-4776003633152⟩,⟨-7190905401654,-7156161036029⟩⟩,
    ⟨⟨-4776003633152,-4741643894784⟩,⟨-7188175238731,-7152588302235⟩⟩,
    ⟨⟨-4741643894784,-4707284156416⟩,⟨-7185324360931,-7148280644517⟩⟩,
    ⟨⟨-4707284156416,-4672924418048⟩,⟨-7181944954703,-7143075061271⟩⟩,
    ⟨⟨-4672924418048,-4638564679680⟩,⟨-7177754148569,-7136772824628⟩⟩,
    ⟨⟨-4638564679680,-4604204941312⟩,⟨-7172570619920,-7129131923150⟩⟩,
    ⟨⟨-4604204941312,-4569845202944⟩,⟨-7166173306670,-7119858043528⟩⟩,
    ⟨⟨-4569845202944,-4535485464576⟩,⟨-7158293044367,-7108593878866⟩⟩,
    ⟨⟨-4535485464576,-4501125726208⟩,⟨-7148602616192,-7094906557983⟩⟩,
    ⟨⟨-4501125726208,-4483945857024⟩,⟨-7136565094371,-7088938397397⟩⟩,
    ⟨⟨-4483945857024,-4466765987840⟩,⟨-7129639852368,-7080237255886⟩⟩,
    ⟨⟨-4466765987840,-4449586118656⟩,⟨-7121975029123,-7070644518994⟩⟩,
    ⟨⟨-4449586118656,-4432406249472⟩,⟨-7113494871910,-7060070145308⟩⟩,
    ⟨⟨-4432406249472,-4415226380288⟩,⟨-7104116299594,-7048415607538⟩⟩,
    ⟨⟨-4415226380288,-4398046511104⟩,⟨-7093748288522,-7035573229176⟩⟩]

private def slab0_1 : List Cell := [
    ⟨⟨-4398046511104,-4380866641920⟩,⟨-7082291228551,-7021425500556⟩⟩,
    ⟨⟨-4380866641920,-4363686772736⟩,⟨-7069636253208,-7005844381861⟩⟩,
    ⟨⟨-4363686772736,-4346506903552⟩,⟨-7055664549688,-6988690603084⟩⟩,
    ⟨⟨-4346506903552,-4329327034368⟩,⟨-7040246656522,-6969812973947⟩⟩,
    ⟨⟨-4329327034368,-4312147165184⟩,⟨-7023241759277,-6949047720216⟩⟩,
    ⟨⟨-4312147165184,-4294967296000⟩,⟨-7004496997700,-6926217866954⟩⟩,
    ⟨⟨-4294967296000,-4277787426816⟩,⟨-6983846801269,-6901132693857⟩⟩,
    ⟨⟨-4277787426816,-4260607557632⟩,⟨-6961112274272,-6873587293118⟩⟩,
    ⟨⟨-4260607557632,-4243427688448⟩,⟨-6936100656288,-6843362266052⟩⟩,
    ⟨⟨-4243427688448,-4226247819264⟩,⟨-6908604889285,-6810223601111⟩⟩,
    ⟨⟨-4226247819264,-4209067950080⟩,⟨-6878403328512,-6773922782555⟩⟩,
    ⟨⟨-4209067950080,-4191888080896⟩,⟨-6845259640770,-6734197185971⟩⟩,
    ⟨⟨-4191888080896,-4174708211712⟩,⟨-6808922940442,-6690770823469⟩⟩,
    ⟨⟨-4174708211712,-4157528342528⟩,⟨-6769128220551,-6643355507459⟩⟩,
    ⟨⟨-4157528342528,-4140348473344⟩,⟨-6725597142809,-6591652506790⟩⟩,
    ⟨⟨-4140348473344,-4123168604160⟩,⟨-6678039256585,-6535354771898⟩⟩,
    ⟨⟨-4123168604160,-4105988734976⟩,⟨-6626153721444,-6474149805650⟩⟩,
    ⟨⟨-4105988734976,-4088808865792⟩,⟨-6569631610490,-6407723252617⟩⟩,
    ⟨⟨-4088808865792,-4071628996608⟩,⟨-6508158871369,-6335763270422⟩⟩,
    ⟨⟨-4071628996608,-4054449127424⟩,⟨-6441420017225,-6257965731307⟩⟩,
    ⟨⟨-4054449127424,-4037269258240⟩,⟨-6369102610042,-6174040278926⟩⟩,
    ⟨⟨-4037269258240,-4020089389056⟩,⟨-6290902582335,-6083717233546⟩⟩,
    ⟨⟨-4020089389056,-4011499454464⟩,⟨-6206331724915,-6037380468022⟩⟩,
    ⟨⟨-4011499454464,-4002909519872⟩,⟨-6161740842890,-5988064877778⟩⟩,
    ⟨⟨-4002909519872,-3994319585280⟩,⟨-6115508432530,-5937037572626⟩⟩,
    ⟨⟨-3994319585280,-3985729650688⟩,⟨-6067605664806,-5884277031662⟩⟩,
    ⟨⟨-3985729650688,-3977139716096⟩,⟨-6018006077528,-5829764878035⟩⟩,
    ⟨⟨-3977139716096,-3968549781504⟩,⟨-5966685855313,-5773486171522⟩⟩]

private def slab0_2 : List Cell := [
    ⟨⟨-3968549781504,-3959959846912⟩,⟨-5913624116237,-5715429701816⟩⟩,
    ⟨⟨-3959959846912,-3951369912320⟩,⟨-5858803203225,-5655588279834⟩⟩,
    ⟨⟨-3951369912320,-3942779977728⟩,⟨-5802208977942,-5593959024118⟩⟩,
    ⟨⟨-3942779977728,-3934190043136⟩,⟨-5743831114711,-5530543639154⟩⟩,
    ⟨⟨-3934190043136,-3925600108544⟩,⟨-5683663391683,-5465348682227⟩⟩,
    ⟨⟨-3925600108544,-3917010173952⟩,⟨-5621703976255,-5398385815244⟩⟩,
    ⟨⟨-3917010173952,-3908420239360⟩,⟨-5557955701488,-5329672037821⟩⟩,
    ⟨⟨-3908420239360,-3899830304768⟩,⟨-5492426330074,-5259229897854⟩⟩,
    ⟨⟨-3899830304768,-3891240370176⟩,⟨-5425128802239,-5187087675734⟩⟩,
    ⟨⟨-3891240370176,-3882650435584⟩,⟨-5356081463833,-5113279538417⟩⟩,
    ⟨⟨-3882650435584,-3874060500992⟩,⟨-5285308270786,-5037845659652⟩⟩,
    ⟨⟨-3874060500992,-3865470566400⟩,⟨-5212838966102,-4960832302849⟩⟩,
    ⟨⟨-3865470566400,-3856880631808⟩,⟨-5138709225593,-4882291863303⟩⟩,
    ⟨⟨-3856880631808,-3848290697216⟩,⟨-5062960768699,-4802282866857⟩⟩,
    ⟨⟨-3848290697216,-3839700762624⟩,⟨-4985641430917,-4720869922445⟩⟩,
    ⟨⟨-3839700762624,-3831110828032⟩,⟨-4906805194640,-4638123626501⟩⟩,
    ⟨⟨-3831110828032,-3822520893440⟩,⟨-4826512175574,-4554120417740⟩⟩,
    ⟨⟨-3822520893440,-3813930958848⟩,⟨-4744828562327,-4468942381448⟩⟩,
    ⟨⟨-3813930958848,-3805341024256⟩,⟨-4661826507265,-4382677003121⟩⟩,
    ⟨⟨-3805341024256,-3796751089664⟩,⟨-4577583967335,-4295416871982⟩⟩,
    ⟨⟨-3796751089664,-3788161155072⟩,⟨-4492184494164,-4207259335675⟩⟩,
    ⟨⟨-3788161155072,-3779571220480⟩,⟨-4405716973485,-4118306108204⟩⟩,
    ⟨⟨-3779571220480,-3770981285888⟩,⟨-4318275314619,-4028662833931⟩⟩,
    ⟨⟨-3770981285888,-3762391351296⟩,⟨-4229958091554,-3938438611188⟩⟩,
    ⟨⟨-3762391351296,-3753801416704⟩,⟨-4140868137881,-3847745479767⟩⟩,
    ⟨⟨-3753801416704,-3745211482112⟩,⟨-4051112098657,-3756697877160⟩⟩,
    ⟨⟨-3745211482112,-3736621547520⟩,⟨-3960799942930,-3665412069038⟩⟩,
    ⟨⟨-3736621547520,-3728031612928⟩,⟨-3870044441409,-3574005559851⟩⟩]

private def slab0_3 : List Cell := [
    ⟨⟨-3728031612928,-3719441678336⟩,⟨-3778960614332,-3482596489886⟩⟩,
    ⟨⟨-3719441678336,-3710851743744⟩,⟨-3687665155152,-3391303025300⟩⟩,
    ⟨⟨-3710851743744,-3702261809152⟩,⟨-3596275836090,-3300242747821⟩⟩,
    ⟨⟨-3702261809152,-3693671874560⟩,⟨-3504910901945,-3209532050800⟩⟩,
    ⟨⟨-3693671874560,-3685081939968⟩,⟨-3413688458782,-3119285548186⟩⟩,
    ⟨⟨-3685081939968,-3676492005376⟩,⟨-3322725864177,-3029615502745⟩⟩,
    ⟨⟨-3676492005376,-3667902070784⟩,⟨-3232139125733,-2940631279495⟩⟩,
    ⟨⟨-3667902070784,-3659312136192⟩,⟨-3142042314340,-2852438829874⟩⟩,
    ⟨⟨-3659312136192,-3650722201600⟩,⟨-3052546998467,-2765140211588⟩⟩,
    ⟨⟨-3650722201600,-3642132267008⟩,⟨-2963761705313,-2678833148467⟩⟩,
    ⟨⟨-3642132267008,-3633542332416⟩,⟨-2875791414189,-2593610633973⟩⟩,
    ⟨⟨-3633542332416,-3624952397824⟩,⟨-2788737086927,-2509560581245⟩⟩,
    ⟨⟨-3624952397824,-3607772528640⟩,⟨-2703050028491,-2344247644742⟩⟩,
    ⟨⟨-3607772528640,-3590592659456⟩,⟨-2534356981177,-2185642128059⟩⟩,
    ⟨⟨-3590592659456,-3573412790272⟩,⟨-2370743946273,-2033139465430⟩⟩,
    ⟨⟨-3573412790272,-3556232921088⟩,⟨-2212790255130,-1887137582303⟩⟩,
    ⟨⟨-3556232921088,-3539053051904⟩,⟨-2060979435817,-1747937121674⟩⟩,
    ⟨⟨-3539053051904,-3521873182720⟩,⟨-1915697177241,-1615744545166⟩⟩,
    ⟨⟨-3521873182720,-3504693313536⟩,⟨-1777232196800,-1490677414248⟩⟩,
    ⟨⟨-3504693313536,-3487513444352⟩,⟨-1645779658945,-1372771379681⟩⟩,
    ⟨⟨-3487513444352,-3470333575168⟩,⟨-1521446710901,-1261988396448⟩⟩,
    ⟨⟨-3470333575168,-3453153705984⟩,⟨-1404259659917,-1158225701186⟩⟩,
    ⟨⟨-3453153705984,-3435973836800⟩,⟨-1294172310336,-1061325132208⟩⟩,
    ⟨⟨-3435973836800,-3418793967616⟩,⟨-1191075002355,-971082430773⟩⟩,
    ⟨⟨-3418793967616,-3401614098432⟩,⟨-1094803940060,-887256229005⟩⟩,
    ⟨⟨-3401614098432,-3384434229248⟩,⟨-1005150456490,-809576498586⟩⟩,
    ⟨⟨-3384434229248,-3367254360064⟩,⟨-921869930873,-737752300098⟩⟩,
    ⟨⟨-3367254360064,-3350074490880⟩,⟨-844690141692,-671478732253⟩⟩]

private def slab0_4 : List Cell := [
    ⟨⟨-3350074490880,-3332894621696⟩,⟨-773318904256,-610443031235⟩⟩,
    ⟨⟨-3332894621696,-3315714752512⟩,⟨-707450899715,-554329811954⟩⟩,
    ⟨⟨-3315714752512,-3298534883328⟩,⟨-646773652061,-502825475292⟩⟩,
    ⟨⟨-3298534883328,-3281355014144⟩,⟨-590972649943,-455621828929⟩⟩,
    ⟨⟨-3281355014144,-3264175144960⟩,⟨-539735641050,-412418985197⟩⟩,
    ⟨⟨-3264175144960,-3246995275776⟩,⟨-492756149179,-372927608721⟩⟩,
    ⟨⟨-3246995275776,-3229815406592⟩,⟨-449736278952,-336870590737⟩⟩,
    ⟨⟨-3229815406592,-3212635537408⟩,⟨-410388881657,-303984227097⟩⟩,
    ⟨⟨-3212635537408,-3195455668224⟩,⟨-374439159180,-274018974121⟩⟩,
    ⟨⟨-3195455668224,-3161095929856⟩,⟨-341776796854,-221519452443⟩⟩,
    ⟨⟨-3161095929856,-3126736191488⟩,⟨-284560920093,-178530114500⟩⟩,
    ⟨⟨-3126736191488,-3092376453120⟩,⟨-237117406468,-143109715423⟩⟩,
    ⟨⟨-3092376453120,-3058016714752⟩,⟨-197873594499,-113993487736⟩⟩,
    ⟨⟨-3058016714752,-3023656976384⟩,⟨-165475295679,-90107977362⟩⟩,
    ⟨⟨-3023656976384,-2989297238016⟩,⟨-138768402901,-70548926822⟩⟩,
    ⟨⟨-2989297238016,-2954937499648⟩,⟨-116777416310,-54559207509⟩⟩,
    ⟨⟨-2954937499648,-2920577761280⟩,⟨-98683260323,-41507977722⟩⟩,
    ⟨⟨-2920577761280,-2886218022912⟩,⟨-83801875847,-30871699420⟩⟩,
    ⟨⟨-2886218022912,-2851858284544⟩,⟨-71564434258,-22217282704⟩⟩,
    ⟨⟨-2851858284544,-2817498546176⟩,⟨-61499583906,-15187395576⟩⟩,
    ⟨⟨-2817498546176,-2748779069440⟩,⟨-53258634361,-4568420437⟩⟩,
    ⟨⟨-2748779069440,-2680059592704⟩,⟨-40804323737,2181171999⟩⟩,
    ⟨⟨-2680059592704,-2611340115968⟩,⟨-32316269684,6587670299⟩⟩,
    ⟨⟨-2611340115968,-2542620639232⟩,⟨-26484316191,9350137938⟩⟩,
    ⟨⟨-2542620639232,-2473901162496⟩,⟨-22429153305,11020477994⟩⟩,
    ⟨⟨-2473901162496,-2405181685760⟩,⟨-19562121043,11966508283⟩⟩,
    ⟨⟨-2405181685760,-2336462209024⟩,⟨-17489786687,12433092063⟩⟩,
    ⟨⟨-2336462209024,-2267742732288⟩,⟨-15949477713,12583115710⟩⟩]

private def slab0_5 : List Cell := [
    ⟨⟨-2267742732288,-2199023255552⟩,⟨-14765939339,12524874571⟩⟩,
    ⟨⟨-2199023255552,-2130303778816⟩,⟨-13822287246,12330338832⟩⟩,
    ⟨⟨-2130303778816,-2061584302080⟩,⟨-13040581296,12047320476⟩⟩,
    ⟨⟨-2061584302080,-1992864825344⟩,⟨-12368851353,11707570647⟩⟩,
    ⟨⟨-1992864825344,-1924145348608⟩,⟨-11772439962,11332165488⟩⟩,
    ⟨⟨-1924145348608,-1855425871872⟩,⟨-11228228853,10935087063⟩⟩,
    ⟨⟨-1855425871872,-1786706395136⟩,⟨-10720790045,10525603621⟩⟩,
    ⟨⟨-1786706395136,-1717986918400⟩,⟨-10239820550,10109851505⟩⟩,
    ⟨⟨-1717986918400,-1649267441664⟩,⟨-9778432814,9691886350⟩⟩,
    ⟨⟨-1649267441664,-1580547964928⟩,⟨-9332015512,9274381569⟩⟩,
    ⟨⟨-1580547964928,-1511828488192⟩,⟨-8897474433,8859092454⟩⟩,
    ⟨⟨-1511828488192,-1443109011456⟩,⟨-8472726633,8447164516⟩⟩,
    ⟨⟨-1443109011456,-1374389534720⟩,⟨-8056363345,8039338348⟩⟩,
    ⟨⟨-1374389534720,-1305670057984⟩,⟨-7647425348,7636085732⟩⟩,
    ⟨⟨-1305670057984,-1236950581248⟩,⟨-7245253260,7237700058⟩⟩,
    ⟨⟨-1236950581248,-1168231104512⟩,⟨-6849387759,6844356399⟩⟩,
    ⟨⟨-1168231104512,-1099511627776⟩,⟨-6459503088,6456151415⟩⟩,
    ⟨⟨-1099511627776,-962072674304⟩,⟨-6075368482,6073405273⟩⟩,
    ⟨⟨-962072674304,-824633720832⟩,⟨-5323650149,5322778005⟩⟩,
    ⟨⟨-824633720832,-687194767360⟩,⟨-4593233861,4592846356⟩⟩,
    ⟨⟨-687194767360,-549755813888⟩,⟨-3883422503,3883250364⟩⟩,
    ⟨⟨-549755813888,-412316860416⟩,⟨-3193663575,3193587257⟩⟩,
    ⟨⟨-412316860416,-274877906944⟩,⟨-2523473659,2523440198⟩⟩,
    ⟨⟨-274877906944,-137438953472⟩,⟨-1872404717,1872390904⟩⟩,
    ⟨⟨-137438953472,0⟩,⟨-1240028975,1240025235⟩⟩,
    ⟨⟨0,137438953472⟩,⟨-1240025235,1240028975⟩⟩,
    ⟨⟨137438953472,274877906944⟩,⟨-1872390904,1872404717⟩⟩,
    ⟨⟨274877906944,412316860416⟩,⟨-2523440198,2523473659⟩⟩]

private def slab0_6 : List Cell := [
    ⟨⟨412316860416,549755813888⟩,⟨-3193587257,3193663575⟩⟩,
    ⟨⟨549755813888,687194767360⟩,⟨-3883250364,3883422503⟩⟩,
    ⟨⟨687194767360,824633720832⟩,⟨-4592846356,4593233861⟩⟩,
    ⟨⟨824633720832,962072674304⟩,⟨-5322778005,5323650149⟩⟩,
    ⟨⟨962072674304,1099511627776⟩,⟨-6073405273,6075368482⟩⟩,
    ⟨⟨1099511627776,1168231104512⟩,⟨-6456151415,6459503088⟩⟩,
    ⟨⟨1168231104512,1236950581248⟩,⟨-6844356399,6849387759⟩⟩,
    ⟨⟨1236950581248,1305670057984⟩,⟨-7237700058,7245253260⟩⟩,
    ⟨⟨1305670057984,1374389534720⟩,⟨-7636085732,7647425348⟩⟩,
    ⟨⟨1374389534720,1443109011456⟩,⟨-8039338348,8056363345⟩⟩,
    ⟨⟨1443109011456,1511828488192⟩,⟨-8447164516,8472726633⟩⟩,
    ⟨⟨1511828488192,1580547964928⟩,⟨-8859092454,8897474433⟩⟩,
    ⟨⟨1580547964928,1649267441664⟩,⟨-9274381569,9332015512⟩⟩,
    ⟨⟨1649267441664,1717986918400⟩,⟨-9691886350,9778432814⟩⟩,
    ⟨⟨1717986918400,1786706395136⟩,⟨-10109851505,10239820550⟩⟩,
    ⟨⟨1786706395136,1855425871872⟩,⟨-10525603621,10720790045⟩⟩,
    ⟨⟨1855425871872,1924145348608⟩,⟨-10935087063,11228228853⟩⟩,
    ⟨⟨1924145348608,1992864825344⟩,⟨-11332165488,11772439962⟩⟩,
    ⟨⟨1992864825344,2061584302080⟩,⟨-11707570647,12368851353⟩⟩,
    ⟨⟨2061584302080,2130303778816⟩,⟨-12047320476,13040581296⟩⟩,
    ⟨⟨2130303778816,2199023255552⟩,⟨-12330338832,13822287246⟩⟩,
    ⟨⟨2199023255552,2267742732288⟩,⟨-12524874571,14765939339⟩⟩,
    ⟨⟨2267742732288,2336462209024⟩,⟨-12583115710,15949477713⟩⟩,
    ⟨⟨2336462209024,2405181685760⟩,⟨-12433092063,17489786687⟩⟩,
    ⟨⟨2405181685760,2473901162496⟩,⟨-11966508283,19562121043⟩⟩,
    ⟨⟨2473901162496,2542620639232⟩,⟨-11020477994,22429153305⟩⟩,
    ⟨⟨2542620639232,2611340115968⟩,⟨-9350137938,26484316191⟩⟩,
    ⟨⟨2611340115968,2680059592704⟩,⟨-6587670299,32316269684⟩⟩]

private def slab0_7 : List Cell := [
    ⟨⟨2680059592704,2748779069440⟩,⟨-2181171999,40804323737⟩⟩,
    ⟨⟨2748779069440,2817498546176⟩,⟨4568420437,53258634361⟩⟩,
    ⟨⟨2817498546176,2851858284544⟩,⟨15187395576,61499583906⟩⟩,
    ⟨⟨2851858284544,2886218022912⟩,⟨22217282704,71564434258⟩⟩,
    ⟨⟨2886218022912,2920577761280⟩,⟨30871699420,83801875847⟩⟩,
    ⟨⟨2920577761280,2954937499648⟩,⟨41507977722,98683260323⟩⟩,
    ⟨⟨2954937499648,2989297238016⟩,⟨54559207509,116777416310⟩⟩,
    ⟨⟨2989297238016,3023656976384⟩,⟨70548926822,138768402901⟩⟩,
    ⟨⟨3023656976384,3058016714752⟩,⟨90107977362,165475295679⟩⟩,
    ⟨⟨3058016714752,3092376453120⟩,⟨113993487736,197873594499⟩⟩,
    ⟨⟨3092376453120,3126736191488⟩,⟨143109715423,237117406468⟩⟩,
    ⟨⟨3126736191488,3161095929856⟩,⟨178530114500,284560920093⟩⟩,
    ⟨⟨3161095929856,3195455668224⟩,⟨221519452443,341776796854⟩⟩,
    ⟨⟨3195455668224,3212635537408⟩,⟨274018974121,374439159180⟩⟩,
    ⟨⟨3212635537408,3229815406592⟩,⟨303984227097,410388881657⟩⟩,
    ⟨⟨3229815406592,3246995275776⟩,⟨336870590737,449736278952⟩⟩,
    ⟨⟨3246995275776,3264175144960⟩,⟨372927608721,492756149179⟩⟩,
    ⟨⟨3264175144960,3281355014144⟩,⟨412418985197,539735641050⟩⟩,
    ⟨⟨3281355014144,3298534883328⟩,⟨455621828929,590972649943⟩⟩,
    ⟨⟨3298534883328,3315714752512⟩,⟨502825475292,646773652061⟩⟩,
    ⟨⟨3315714752512,3332894621696⟩,⟨554329811954,707450899715⟩⟩,
    ⟨⟨3332894621696,3350074490880⟩,⟨610443031235,773318904256⟩⟩,
    ⟨⟨3350074490880,3367254360064⟩,⟨671478732253,844690141692⟩⟩,
    ⟨⟨3367254360064,3384434229248⟩,⟨737752300098,921869930873⟩⟩,
    ⟨⟨3384434229248,3401614098432⟩,⟨809576498586,1005150456490⟩⟩,
    ⟨⟨3401614098432,3418793967616⟩,⟨887256229005,1094803940060⟩⟩,
    ⟨⟨3418793967616,3435973836800⟩,⟨971082430773,1191075002355⟩⟩,
    ⟨⟨3435973836800,3453153705984⟩,⟨1061325132208,1294172310336⟩⟩]

private def slab0_8 : List Cell := [
    ⟨⟨3453153705984,3470333575168⟩,⟨1158225701186,1404259659917⟩⟩,
    ⟨⟨3470333575168,3487513444352⟩,⟨1261988396448,1521446710901⟩⟩,
    ⟨⟨3487513444352,3504693313536⟩,⟨1372771379681,1645779658945⟩⟩,
    ⟨⟨3504693313536,3521873182720⟩,⟨1490677414248,1777232196800⟩⟩,
    ⟨⟨3521873182720,3539053051904⟩,⟨1615744545166,1915697177241⟩⟩,
    ⟨⟨3539053051904,3556232921088⟩,⟨1747937121674,2060979435817⟩⟩,
    ⟨⟨3556232921088,3573412790272⟩,⟨1887137582303,2212790255130⟩⟩,
    ⟨⟨3573412790272,3590592659456⟩,⟨2033139465430,2370743946273⟩⟩,
    ⟨⟨3590592659456,3607772528640⟩,⟨2185642128059,2534356981177⟩⟩,
    ⟨⟨3607772528640,3624952397824⟩,⟨2344247644742,2703050028491⟩⟩,
    ⟨⟨3624952397824,3633542332416⟩,⟨2509560581245,2788737086927⟩⟩,
    ⟨⟨3633542332416,3642132267008⟩,⟨2593610633973,2875791414189⟩⟩,
    ⟨⟨3642132267008,3650722201600⟩,⟨2678833148467,2963761705313⟩⟩,
    ⟨⟨3650722201600,3659312136192⟩,⟨2765140211588,3052546998467⟩⟩,
    ⟨⟨3659312136192,3667902070784⟩,⟨2852438829874,3142042314340⟩⟩,
    ⟨⟨3667902070784,3676492005376⟩,⟨2940631279495,3232139125733⟩⟩,
    ⟨⟨3676492005376,3685081939968⟩,⟨3029615502745,3322725864177⟩⟩,
    ⟨⟨3685081939968,3693671874560⟩,⟨3119285548186,3413688458782⟩⟩,
    ⟨⟨3693671874560,3702261809152⟩,⟨3209532050800,3504910901945⟩⟩,
    ⟨⟨3702261809152,3710851743744⟩,⟨3300242747821,3596275836090⟩⟩,
    ⟨⟨3710851743744,3719441678336⟩,⟨3391303025300,3687665155152⟩⟩,
    ⟨⟨3719441678336,3728031612928⟩,⟨3482596489886,3778960614332⟩⟩,
    ⟨⟨3728031612928,3736621547520⟩,⟨3574005559851,3870044441409⟩⟩,
    ⟨⟨3736621547520,3745211482112⟩,⟨3665412069038,3960799942930⟩⟩,
    ⟨⟨3745211482112,3753801416704⟩,⟨3756697877160,4051112098657⟩⟩,
    ⟨⟨3753801416704,3762391351296⟩,⟨3847745479767,4140868137881⟩⟩,
    ⟨⟨3762391351296,3770981285888⟩,⟨3938438611188,4229958091554⟩⟩,
    ⟨⟨3770981285888,3779571220480⟩,⟨4028662833931,4318275314619⟩⟩]

private def slab0_9 : List Cell := [
    ⟨⟨3779571220480,3788161155072⟩,⟨4118306108204,4405716973485⟩⟩,
    ⟨⟨3788161155072,3796751089664⟩,⟨4207259335675,4492184494164⟩⟩,
    ⟨⟨3796751089664,3805341024256⟩,⟨4295416871982,4577583967335⟩⟩,
    ⟨⟨3805341024256,3813930958848⟩,⟨4382677003121,4661826507265⟩⟩,
    ⟨⟨3813930958848,3822520893440⟩,⟨4468942381448,4744828562327⟩⟩,
    ⟨⟨3822520893440,3831110828032⟩,⟨4554120417740,4826512175574⟩⟩,
    ⟨⟨3831110828032,3839700762624⟩,⟨4638123626501,4906805194640⟩⟩,
    ⟨⟨3839700762624,3848290697216⟩,⟨4720869922445,4985641430917⟩⟩,
    ⟨⟨3848290697216,3856880631808⟩,⟨4802282866857,5062960768699⟩⟩,
    ⟨⟨3856880631808,3865470566400⟩,⟨4882291863303,5138709225593⟩⟩,
    ⟨⟨3865470566400,3874060500992⟩,⟨4960832302849,5212838966102⟩⟩,
    ⟨⟨3874060500992,3882650435584⟩,⟨5037845659652,5285308270786⟩⟩,
    ⟨⟨3882650435584,3891240370176⟩,⟨5113279538417,5356081463833⟩⟩,
    ⟨⟨3891240370176,3899830304768⟩,⟨5187087675734,5425128802239⟩⟩,
    ⟨⟨3899830304768,3908420239360⟩,⟨5259229897854,5492426330074⟩⟩,
    ⟨⟨3908420239360,3917010173952⟩,⟨5329672037821,5557955701488⟩⟩,
    ⟨⟨3917010173952,3925600108544⟩,⟨5398385815244,5621703976255⟩⟩,
    ⟨⟨3925600108544,3934190043136⟩,⟨5465348682227,5683663391683⟩⟩,
    ⟨⟨3934190043136,3942779977728⟩,⟨5530543639154,5743831114711⟩⟩,
    ⟨⟨3942779977728,3951369912320⟩,⟨5593959024118,5802208977942⟩⟩,
    ⟨⟨3951369912320,3959959846912⟩,⟨5655588279834,5858803203225⟩⟩,
    ⟨⟨3959959846912,3968549781504⟩,⟨5715429701816,5913624116237⟩⟩,
    ⟨⟨3968549781504,3977139716096⟩,⟨5773486171522,5966685855313⟩⟩,
    ⟨⟨3977139716096,3985729650688⟩,⟨5829764878035,6018006077528⟩⟩,
    ⟨⟨3985729650688,3994319585280⟩,⟨5884277031662,6067605664806⟩⟩,
    ⟨⟨3994319585280,4002909519872⟩,⟨5937037572626,6115508432530⟩⟩,
    ⟨⟨4002909519872,4011499454464⟩,⟨5988064877778,6161740842890⟩⟩,
    ⟨⟨4011499454464,4020089389056⟩,⟨6037380468022,6206331724915⟩⟩]

private def slab0_10 : List Cell := [
    ⟨⟨4020089389056,4037269258240⟩,⟨6083717233546,6290902582335⟩⟩,
    ⟨⟨4037269258240,4054449127424⟩,⟨6174040278926,6369102610042⟩⟩,
    ⟨⟨4054449127424,4071628996608⟩,⟨6257965731307,6441420017225⟩⟩,
    ⟨⟨4071628996608,4088808865792⟩,⟨6335763270422,6508158871369⟩⟩,
    ⟨⟨4088808865792,4105988734976⟩,⟨6407723252617,6569631610490⟩⟩,
    ⟨⟨4105988734976,4123168604160⟩,⟨6474149805650,6626153721444⟩⟩,
    ⟨⟨4123168604160,4140348473344⟩,⟨6535354771898,6678039256585⟩⟩,
    ⟨⟨4140348473344,4157528342528⟩,⟨6591652506790,6725597142809⟩⟩,
    ⟨⟨4157528342528,4174708211712⟩,⟨6643355507459,6769128220551⟩⟩,
    ⟨⟨4174708211712,4191888080896⟩,⟨6690770823469,6808922940442⟩⟩,
    ⟨⟨4191888080896,4209067950080⟩,⟨6734197185971,6845259640770⟩⟩,
    ⟨⟨4209067950080,4226247819264⟩,⟨6773922782555,6878403328512⟩⟩,
    ⟨⟨4226247819264,4243427688448⟩,⟨6810223601111,6908604889285⟩⟩,
    ⟨⟨4243427688448,4260607557632⟩,⟨6843362266052,6936100656288⟩⟩,
    ⟨⟨4260607557632,4277787426816⟩,⟨6873587293118,6961112274272⟩⟩,
    ⟨⟨4277787426816,4294967296000⟩,⟨6901132693857,6983846801269⟩⟩,
    ⟨⟨4294967296000,4312147165184⟩,⟨6926217866954,7004496997700⟩⟩,
    ⟨⟨4312147165184,4329327034368⟩,⟨6949047720216,7023241759277⟩⟩,
    ⟨⟨4329327034368,4346506903552⟩,⟨6969812973947,7040246656522⟩⟩,
    ⟨⟨4346506903552,4363686772736⟩,⟨6988690603084,7055664549688⟩⟩,
    ⟨⟨4363686772736,4380866641920⟩,⟨7005844381861,7069636253208⟩⟩,
    ⟨⟨4380866641920,4398046511104⟩,⟨7021425500556,7082291228551⟩⟩,
    ⟨⟨4398046511104,4415226380288⟩,⟨7035573229176,7093748288522⟩⟩,
    ⟨⟨4415226380288,4432406249472⟩,⟨7048415607538,7104116299594⟩⟩,
    ⟨⟨4432406249472,4449586118656⟩,⟨7060070145308,7113494871910⟩⟩,
    ⟨⟨4449586118656,4466765987840⟩,⟨7070644518994,7121975029123⟩⟩,
    ⟨⟨4466765987840,4483945857024⟩,⟨7080237255886,7129639852368⟩⟩,
    ⟨⟨4483945857024,4501125726208⟩,⟨7088938397397,7136565094371⟩⟩]

private def slab0_11 : List Cell := [
    ⟨⟨4501125726208,4535485464576⟩,⟨7094906557983,7148602616192⟩⟩,
    ⟨⟨4535485464576,4569845202944⟩,⟨7108593878866,7158293044367⟩⟩,
    ⟨⟨4569845202944,4604204941312⟩,⟨7119858043528,7166173306670⟩⟩,
    ⟨⟨4604204941312,4638564679680⟩,⟨7129131923150,7172570619920⟩⟩,
    ⟨⟨4638564679680,4672924418048⟩,⟨7136772824628,7177754148569⟩⟩,
    ⟨⟨4672924418048,4707284156416⟩,⟨7143075061271,7181944954703⟩⟩,
    ⟨⟨4707284156416,4741643894784⟩,⟨7148280644517,7185324360931⟩⟩,
    ⟨⟨4741643894784,4776003633152⟩,⟨7152588302235,7188175238731⟩⟩,
    ⟨⟨4776003633152,4810363371520⟩,⟨7156161036029,7190905401654⟩⟩,
    ⟨⟨4810363371520,4844723109888⟩,⟨7159132421605,7193079255589⟩⟩,
    ⟨⟨4844723109888,4879082848256⟩,⟨7161611839674,7194799459386⟩⟩,
    ⟨⟨4879082848256,4947802324992⟩,⟨7160059438556,7199758921365⟩⟩,
    ⟨⟨4947802324992,5016521801728⟩,⟨7163422072328,7201482202386⟩⟩,
    ⟨⟨5016521801728,5085241278464⟩,⟨7165890678997,7202399666598⟩⟩,
    ⟨⟨5085241278464,5153960755200⟩,⟨7167759290451,7202785034383⟩⟩,
    ⟨⟨5153960755200,5222680231936⟩,⟨7169224162703,7202820397917⟩⟩,
    ⟨⟨5222680231936,5360119185408⟩,⟨7162264904371,7210771614720⟩⟩,
    ⟨⟨5360119185408,5497558138880⟩,⟨7164816448538,7209330484455⟩⟩,
    ⟨⟨5497558138880,5772436045824⟩,⟨7140960995893,7233673883800⟩⟩,
    ⟨⟨5772436045824,6047313952768⟩,⟨7149384445175,7225567988377⟩⟩,
    ⟨⟨6047313952768,6322191859712⟩,⟨7157118042924,7217896732069⟩⟩,
    ⟨⟨6322191859712,6597069766656⟩,⟨7164300050843,7210726969768⟩⟩]

private def cells0 : List Cell :=
    slab0_0 ++ (
    slab0_1 ++ (
    slab0_2 ++ (
    slab0_3 ++ (
    slab0_4 ++ (
    slab0_5 ++ (
    slab0_6 ++ (
    slab0_7 ++ (
    slab0_8 ++ (
    slab0_9 ++ (
    slab0_10 ++ (
    slab0_11)))))))))))

private def cuts0 : List ℤ :=
    [-332052511588, -283673999966, -240793046482, -202310139510,
     -168225279049, -136339441844, -106652627894, -78065325572,
     -50577534877, -23089744183, 4398046512, 31885837206,
     59373627900, 86861418595, 115448720917, 146235046495,
     179220395328, 215504279045, 255086697645, 299067162756,
     349644697633, 384829080717]

private theorem row0 : Table 0 := by
    refine ⟨cells0, (-385928581350), cuts0, ?_, ?_, ?_, ?_⟩
    · have z0 : valid 0 (-6597069766656) (-4398046511104) slab0_0 = true := by
          decide +kernel
      have z1 : valid 0 (-4398046511104) (-3968549781504) slab0_1 = true := by
          decide +kernel
      have z2 : valid 0 (-3968549781504) (-3728031612928) slab0_2 = true := by
          decide +kernel
      have z3 : valid 0 (-3728031612928) (-3350074490880) slab0_3 = true := by
          decide +kernel
      have z4 : valid 0 (-3350074490880) (-2267742732288) slab0_4 = true := by
          decide +kernel
      have z5 : valid 0 (-2267742732288) (412316860416) slab0_5 = true := by
          decide +kernel
      have z6 : valid 0 (412316860416) (2680059592704) slab0_6 = true := by
          decide +kernel
      have z7 : valid 0 (2680059592704) (3453153705984) slab0_7 = true := by
          decide +kernel
      have z8 : valid 0 (3453153705984) (3779571220480) slab0_8 = true := by
          decide +kernel
      have z9 : valid 0 (3779571220480) (4020089389056) slab0_9 = true := by
          decide +kernel
      have z10 : valid 0 (4020089389056) (4501125726208) slab0_10 = true := by
          decide +kernel
      have z11 : valid 0 (4501125726208) (6597069766656) slab0_11 = true := by
          decide +kernel
      exact
          join z0 <|
          join z1 <|
          join z2 <|
          join z3 <|
          join z4 <|
          join z5 <|
          join z6 <|
          join z7 <|
          join z8 <|
          join z9 <|
          join z10 <|
          z11
    · unfold cuts0
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      trivial
    all_goals
        rw [Panel.center,scaled,show coefficient 0 0 = 0 from rfl,
            show (band 0).μ = 0 from rfl]
        norm_num [val,cuts0,last]

private def slab2_0 : List Cell := [
    ⟨⟨-6597069766656,-6322191859712⟩,⟨-7416002827821,-7356645842320⟩⟩,
    ⟨⟨-6322191859712,-6047313952768⟩,⟨-7423908832281,-7348739119577⟩⟩,
    ⟨⟨-6047313952768,-5772436045824⟩,⟨-7432386069785,-7340258056676⟩⟩,
    ⟨⟨-5772436045824,-5497558138880⟩,⟨-7441461098061,-7331162630442⟩⟩,
    ⟨⟨-5497558138880,-5222680231936⟩,⟨-7451134063668,-7321380828129⟩⟩,
    ⟨⟨-5222680231936,-5085241278464⟩,⟨-7416158499969,-7356184072654⟩⟩,
    ⟨⟨-5085241278464,-4947802324992⟩,⟨-7418225347714,-7353715868202⟩⟩,
    ⟨⟨-4947802324992,-4879082848256⟩,⟨-7407709519000,-7363867111631⟩⟩,
    ⟨⟨-4879082848256,-4810363371520⟩,⟨-7408211744829,-7362807194943⟩⟩,
    ⟨⟨-4810363371520,-4741643894784⟩,⟨-7408585979898,-7361585167718⟩⟩,
    ⟨⟨-4741643894784,-4672924418048⟩,⟨-7408758955816,-7360123419240⟩⟩,
    ⟨⟨-4672924418048,-4604204941312⟩,⟨-7408619117224,-7358304220317⟩⟩,
    ⟨⟨-4604204941312,-4535485464576⟩,⟨-7407996711357,-7355948990506⟩⟩,
    ⟨⟨-4535485464576,-4501125726208⟩,⟨-7402437176732,-7359495320172⟩⟩,
    ⟨⟨-4501125726208,-4466765987840⟩,⟨-7401564205840,-7357872983912⟩⟩,
    ⟨⟨-4466765987840,-4432406249472⟩,⟨-7400410901168,-7355950477505⟩⟩,
    ⟨⟨-4432406249472,-4398046511104⟩,⟨-7398911388718,-7353658936353⟩⟩,
    ⟨⟨-4398046511104,-4363686772736⟩,⟨-7396984539603,-7350913644842⟩⟩,
    ⟨⟨-4363686772736,-4329327034368⟩,⟨-7394530481216,-7347610432791⟩⟩,
    ⟨⟨-4329327034368,-4294967296000⟩,⟨-7391426332841,-7343621276796⟩⟩,
    ⟨⟨-4294967296000,-4260607557632⟩,⟨-7387521005051,-7338788943721⟩⟩,
    ⟨⟨-4260607557632,-4226247819264⟩,⟨-7383431520336,-7332920486949⟩⟩,
    ⟨⟨-4226247819264,-4191888080896⟩,⟨-7378654648526,-7325779378853⟩⟩,
    ⟨⟨-4191888080896,-4157528342528⟩,⟨-7372713619368,-7317076037802⟩⟩,
    ⟨⟨-4157528342528,-4140348473344⟩,⟨-7365191750768,-7314553840431⟩⟩,
    ⟨⟨-4140348473344,-4123168604160⟩,⟨-7360868280563,-7309000124203⟩⟩,
    ⟨⟨-4123168604160,-4105988734976⟩,⟨-7356059436887,-7302861122004⟩⟩,
    ⟨⟨-4105988734976,-4088808865792⟩,⟨-7350713100376,-7296074495602⟩⟩]

private def slab2_1 : List Cell := [
    ⟨⟨-4088808865792,-4071628996608⟩,⟨-7344771739150,-7288571516406⟩⟩,
    ⟨⟨-4071628996608,-4054449127424⟩,⟨-7338171887890,-7280276469653⟩⟩,
    ⟨⟨-4054449127424,-4037269258240⟩,⟨-7330843586362,-7271106016934⟩⟩,
    ⟨⟨-4037269258240,-4020089389056⟩,⟨-7322709776569,-7260968517601⟩⟩,
    ⟨⟨-4020089389056,-4002909519872⟩,⟨-7313685658387,-7249763310688⟩⟩,
    ⟨⟨-4002909519872,-3985729650688⟩,⟨-7303678004393,-7237379960354⟩⟩,
    ⟨⟨-3985729650688,-3968549781504⟩,⟨-7292584435762,-7223697469654⟩⟩,
    ⟨⟨-3968549781504,-3951369912320⟩,⟨-7280292662525,-7208583469580⟩⟩,
    ⟨⟨-3951369912320,-3934190043136⟩,⟨-7266679693346,-7191893393021⟩⟩,
    ⟨⟨-3934190043136,-3917010173952⟩,⟨-7251611022187,-7173469646521⟩⟩,
    ⟨⟨-3917010173952,-3899830304768⟩,⟨-7234939802028,-7153140796618⟩⟩,
    ⟨⟨-3899830304768,-3882650435584⟩,⟨-7216506019116,-7130720792102⟩⟩,
    ⟨⟨-3882650435584,-3865470566400⟩,⟨-7196135685226,-7106008248923⟩⟩,
    ⟨⟨-3865470566400,-3848290697216⟩,⟨-7173640070101,-7078785830613⟩⟩,
    ⟨⟨-3848290697216,-3831110828032⟩,⟨-7148815001690,-7048819764027⟩⟩,
    ⟨⟨-3831110828032,-3813930958848⟩,⟨-7121440268084,-7015859537943⟩⟩,
    ⟨⟨-3813930958848,-3796751089664⟩,⟨-7091279162063,-6979637840351⟩⟩,
    ⟨⟨-3796751089664,-3779571220480⟩,⟨-7058078216938,-6939870799042⟩⟩,
    ⟨⟨-3779571220480,-3762391351296⟩,⟨-7021567190755,-6896258598889⟩⟩,
    ⟨⟨-3762391351296,-3745211482112⟩,⟨-6981459364594,-6848486557654⟩⟩,
    ⟨⟨-3745211482112,-3728031612928⟩,⟨-6937452229454,-6796226749405⟩⟩,
    ⟨⟨-3728031612928,-3710851743744⟩,⟨-6889228644351,-6739140269969⟩⟩,
    ⟨⟨-3710851743744,-3693671874560⟩,⟨-6836458555241,-6676880241007⟩⟩,
    ⟨⟨-3693671874560,-3685081939968⟩,⟨-6778614478088,-6645185600808⟩⟩,
    ⟨⟨-3685081939968,-3676492005376⟩,⟨-6747839168294,-6610587949841⟩⟩,
    ⟨⟨-3676492005376,-3667902070784⟩,⟨-6715711007522,-6574521418935⟩⟩,
    ⟨⟨-3667902070784,-3659312136192⟩,⟨-6682185985926,-6536942639371⟩⟩,
    ⟨⟨-3659312136192,-3650722201600⟩,⟨-6647220177224,-6497808834237⟩⟩]

private def slab2_2 : List Cell := [
    ⟨⟨-3650722201600,-3642132267008⟩,⟨-6610769914653,-6457078038353⟩⟩,
    ⟨⟨-3642132267008,-3633542332416⟩,⟨-6572791982889,-6414709334627⟩⟩,
    ⟨⟨-3633542332416,-3624952397824⟩,⟨-6533243826201,-6370663106628⟩⟩,
    ⟨⟨-3624952397824,-3616362463232⟩,⟨-6492083772941,-6324901306989⟩⟩,
    ⟨⟨-3616362463232,-3607772528640⟩,⟨-6449271276319,-6277387740999⟩⟩,
    ⟨⟨-3607772528640,-3599182594048⟩,⟨-6404767171185,-6228088364462⟩⟩,
    ⟨⟨-3599182594048,-3590592659456⟩,⟨-6358533946356,-6176971594652⟩⟩,
    ⟨⟨-3590592659456,-3582002724864⟩,⟨-6310536031761,-6124008632849⟩⟩,
    ⟨⟨-3582002724864,-3573412790272⟩,⟨-6260740099398,-6069173796638⟩⟩,
    ⟨⟨-3573412790272,-3564822855680⟩,⟨-6209115376838,-6012444859809⟩⟩,
    ⟨⟨-3564822855680,-3556232921088⟩,⟨-6155633971673,-5953803397340⟩⟩,
    ⟨⟨-3556232921088,-3547642986496⟩,⟨-6100271204984,-5893235132600⟩⟩,
    ⟨⟨-3547642986496,-3539053051904⟩,⟨-6043005951576,-5830730283560⟩⟩,
    ⟨⟨-3539053051904,-3530463117312⟩,⟨-5983820984363,-5766283904460⟩⟩,
    ⟨⟨-3530463117312,-3521873182720⟩,⟨-5922703319960,-5699896219062⟩⟩,
    ⟨⟨-3521873182720,-3513283248128⟩,⟨-5859644562170,-5631572941330⟩⟩,
    ⟨⟨-3513283248128,-3504693313536⟩,⟨-5794641239743,-5561325579157⟩⟩,
    ⟨⟨-3504693313536,-3496103378944⟩,⟨-5727695134491,-5489171716503⟩⟩,
    ⟨⟨-3496103378944,-3487513444352⟩,⟨-5658813595536,-5415135269263⟩⟩,
    ⟨⟨-3487513444352,-3478923509760⟩,⟨-5588009835270,-5339246710020⟩⟩,
    ⟨⟨-3478923509760,-3470333575168⟩,⟨-5515303202431,-5261543256961⟩⟩,
    ⟨⟨-3470333575168,-3461743640576⟩,⟨-5440719427557,-5182069022255⟩⟩,
    ⟨⟨-3461743640576,-3453153705984⟩,⟨-5364290836100,-5100875115465⟩⟩,
    ⟨⟨-3453153705984,-3444563771392⟩,⟨-5286056524458,-5018019697841⟩⟩,
    ⟨⟨-3444563771392,-3435973836800⟩,⟨-5206062494402,-4933567983773⟩⟩,
    ⟨⟨-3435973836800,-3427383902208⟩,⟨-5124361741541,-4847592186208⟩⟩,
    ⟨⟨-3427383902208,-3418793967616⟩,⟨-5041014293863,-4760171403445⟩⟩,
    ⟨⟨-3418793967616,-3410204033024⟩,⟨-4956087196804,-4671391445459⟩⟩]

private def slab2_3 : List Cell := [
    ⟨⟨-3410204033024,-3401614098432⟩,⟨-4869654441857,-4581344598701⟩⟩,
    ⟨⟨-3401614098432,-3393024163840⟩,⟨-4781796836382,-4490129329211⟩⟩,
    ⟨⟨-3393024163840,-3384434229248⟩,⟨-4692601813014,-4397849924803⟩⟩,
    ⟨⟨-3384434229248,-3375844294656⟩,⟨-4602163177889,-4304616078061⟩⟩,
    ⟨⟨-3375844294656,-3367254360064⟩,⟨-4510580797797,-4210542412873⟩⟩,
    ⟨⟨-3367254360064,-3358664425472⟩,⟨-4417960227306,-4115747958199⟩⟩,
    ⟨⟨-3358664425472,-3350074490880⟩,⟨-4324412277864,-4020355573716⟩⟩,
    ⟨⟨-3350074490880,-3341484556288⟩,⟨-4230052531876,-3924491332871⟩⟩,
    ⟨⟨-3341484556288,-3332894621696⟩,⟨-4135000805682,-3828283869669⟩⟩,
    ⟨⟨-3332894621696,-3324304687104⟩,⟨-4039380566313,-3731863696207⟩⟩,
    ⟨⟨-3324304687104,-3315714752512⟩,⟨-3943318307717,-3635362498562⟩⟩,
    ⟨⟨-3315714752512,-3307124817920⟩,⟨-3846942892949,-3538912419043⟩⟩,
    ⟨⟨-3307124817920,-3298534883328⟩,⟨-3750384869430,-3442645333081⟩⟩,
    ⟨⟨-3298534883328,-3289944948736⟩,⟨-3653775764927,-3346692129179⟩⟩,
    ⟨⟨-3289944948736,-3281355014144⟩,⟨-3557247372291,-3251182000232⟩⟩,
    ⟨⟨-3281355014144,-3272765079552⟩,⟨-3460931031176,-3156241754332⟩⟩,
    ⟨⟨-3272765079552,-3264175144960⟩,⟨-3364956915064,-3061995152796⟩⟩,
    ⟨⟨-3264175144960,-3255585210368⟩,⟨-3269453331785,-2968562282601⟩⟩,
    ⟨⟨-3255585210368,-3246995275776⟩,⟨-3174546045467,-2876058969759⟩⟩,
    ⟨⟨-3246995275776,-3238405341184⟩,⟨-3080357627422,-2784596239405⟩⟩,
    ⟨⟨-3238405341184,-3229815406592⟩,⟨-2987006842936,-2694279827489⟩⟩,
    ⟨⟨-3229815406592,-3221225472000⟩,⟨-2894608080210,-2605209748038⟩⟩,
    ⟨⟨-3221225472000,-3212635537408⟩,⟨-2803270826944,-2517479918995⟩⟩,
    ⟨⟨-3212635537408,-3204045602816⟩,⟨-2713099199163,-2431177848649⟩⟩,
    ⟨⟨-3204045602816,-3195455668224⟩,⟨-2624191525961,-2346384383673⟩⟩,
    ⟨⟨-3195455668224,-3186865733632⟩,⟨-2536639992879,-2263173518876⟩⟩,
    ⟨⟨-3186865733632,-3178275799040⟩,⟨-2450530345644,-2181612267851⟩⟩,
    ⟨⟨-3178275799040,-3169685864448⟩,⟨-2365941655065,-2101760592871⟩⟩]

private def slab2_4 : List Cell := [
    ⟨⟨-3169685864448,-3161095929856⟩,⟨-2282946142919,-2023671391650⟩⟩,
    ⟨⟨-3161095929856,-3152505995264⟩,⟨-2201609067829,-1947390537930⟩⟩,
    ⟨⟨-3152505995264,-3143916060672⟩,⟨-2121988669306,-1872956972300⟩⟩,
    ⟨⟨-3143916060672,-3135326126080⟩,⟨-2044136167437,-1800402839197⟩⟩,
    ⟨⟨-3135326126080,-3126736191488⟩,⟨-1968095815060,-1729753665725⟩⟩,
    ⟨⟨-3126736191488,-3109556322304⟩,⟨-1894289287642,-1593421271581⟩⟩,
    ⟨⟨-3109556322304,-3092376453120⟩,⟨-1751554251426,-1465730640469⟩⟩,
    ⟨⟨-3092376453120,-3075196583936⟩,⟨-1616501302709,-1345801134807⟩⟩,
    ⟨⟨-3075196583936,-3058016714752⟩,⟨-1489202201794,-1233545470896⟩⟩,
    ⟨⟨-3058016714752,-3040836845568⟩,⟨-1369641147513,-1128808536314⟩⟩,
    ⟨⟨-3040836845568,-3023656976384⟩,⟨-1257725078131,-1031378447377⟩⟩,
    ⟨⟨-3023656976384,-3006477107200⟩,⟨-1153294534222,-940997343075⟩⟩,
    ⟨⟨-3006477107200,-2989297238016⟩,⟨-1056134613929,-857371603345⟩⟩,
    ⟨⟨-2989297238016,-2972117368832⟩,⟨-965985633704,-780181266099⟩⟩,
    ⟨⟨-2972117368832,-2954937499648⟩,⟨-882553194906,-709088496693⟩⟩,
    ⟨⟨-2954937499648,-2937757630464⟩,⟨-805517441377,-643745032298⟩⟩,
    ⟨⟨-2937757630464,-2920577761280⟩,⟨-734541370395,-583798580197⟩⟩,
    ⟨⟨-2920577761280,-2903397892096⟩,⟨-669278126014,-528898193073⟩⟩,
    ⟨⟨-2903397892096,-2886218022912⟩,⟨-609377258393,-478698676675⟩⟩,
    ⟨⟨-2886218022912,-2869038153728⟩,⟨-554489975050,-432864107069⟩⟩,
    ⟨⟨-2869038153728,-2851858284544⟩,⟨-504273440813,-391070547679⟩⟩,
    ⟨⟨-2851858284544,-2834678415360⟩,⟨-458394203966,-353008062207⟩⟩,
    ⟨⟨-2834678415360,-2817498546176⟩,⟨-416530838233,-318382119975⟩⟩,
    ⟨⟨-2817498546176,-2800318676992⟩,⟨-378375895579,-286914486693⟩⟩,
    ⟨⟨-2800318676992,-2783138807808⟩,⟨-343637264868,-258343687501⟩⟩,
    ⟨⟨-2783138807808,-2748779069440⟩,⟨-312216412108,-208569205233⟩⟩,
    ⟨⟨-2748779069440,-2714419331072⟩,⟨-257391248169,-168071164672⟩⟩,
    ⟨⟨-2714419331072,-2680059592704⟩,⟨-212236984272,-134924733949⟩⟩]

private def slab2_5 : List Cell := [
    ⟨⟨-2680059592704,-2645699854336⟩,⟨-175135678288,-107853574055⟩⟩,
    ⟨⟨-2645699854336,-2611340115968⟩,⟨-144708226051,-85785067733⟩⟩,
    ⟨⟨-2611340115968,-2576980377600⟩,⟨-119790305570,-67824010433⟩⟩,
    ⟨⟨-2576980377600,-2542620639232⟩,⟨-99406411978,-53227398518⟩⟩,
    ⟨⟨-2542620639232,-2508260900864⟩,⟨-82744227958,-41381298343⟩⟩,
    ⟨⟨-2508260900864,-2473901162496⟩,⟨-69130645441,-31780246761⟩⟩,
    ⟨⟨-2473901162496,-2439541424128⟩,⟨-58010114006,-24009293420⟩⟩,
    ⟨⟨-2439541424128,-2405181685760⟩,⟨-48925571400,-17728591575⟩⟩,
    ⟨⟨-2405181685760,-2336462209024⟩,⟨-41546162201,-8345315319⟩⟩,
    ⟨⟨-2336462209024,-2267742732288⟩,⟨-30494850628,-2453462990⟩⟩,
    ⟨⟨-2267742732288,-2199023255552⟩,⟨-23076730194,1336631912⟩⟩,
    ⟨⟨-2199023255552,-2130303778816⟩,⟨-18064224437,3745205037⟩⟩,
    ⟨⟨-2130303778816,-2061584302080⟩,⟨-14643196425,5213346871⟩⟩,
    ⟨⟨-2061584302080,-1992864825344⟩,⟨-12274884258,6065289382⟩⟩,
    ⟨⟨-1992864825344,-1924145348608⟩,⟨-10603256326,6514352573⟩⟩,
    ⟨⟨-1924145348608,-1855425871872⟩,⟨-9393240460,6700790411⟩⟩,
    ⟨⟨-1855425871872,-1786706395136⟩,⟨-8489708301,6716770128⟩⟩,
    ⟨⟨-1786706395136,-1717986918400⟩,⟨-7790314002,6622832308⟩⟩,
    ⟨⟨-1717986918400,-1649267441664⟩,⟨-7227538746,6458725664⟩⟩,
    ⟨⟨-1649267441664,-1511828488192⟩,⟨-6758010613,6314673314⟩⟩,
    ⟨⟨-1511828488192,-1374389534720⟩,⟨-5984550970,5792107079⟩⟩,
    ⟨⟨-1374389534720,-1236950581248⟩,⟨-5337480236,5253926047⟩⟩,
    ⟨⟨-1236950581248,-1099511627776⟩,⟨-4757684228,4721398834⟩⟩,
    ⟨⟨-1099511627776,-962072674304⟩,⟨-4219067842,4203306304⟩⟩,
    ⟨⟨-962072674304,-824633720832⟩,⟨-3709901666,3703053544⟩⟩,
    ⟨⟨-824633720832,-687194767360⟩,⟨-3224713864,3221737726⟩⟩,
    ⟨⟨-687194767360,-549755813888⟩,⟨-2760764963,2759471227⟩⟩,
    ⟨⟨-549755813888,-412316860416⟩,⟨-2316514639,2315952102⟩⟩]

private def slab2_6 : List Cell := [
    ⟨⟨-412316860416,-274877906944⟩,⟨-1890954530,1890709865⟩⟩,
    ⟨⟨-274877906944,-137438953472⟩,⟨-1483317678,1483211238⟩⟩,
    ⟨⟨-137438953472,0⟩,⟨-1092951801,1092905484⟩⟩,
    ⟨⟨0,137438953472⟩,⟨-1092932181,1092912024⟩⟩,
    ⟨⟨137438953472,274877906944⟩,⟨-1483244528,1483235766⟩⟩,
    ⟨⟨274877906944,549755813888⟩,⟨-2316098339,2316095114⟩⟩,
    ⟨⟨549755813888,687194767360⟩,⟨-2759804006,2759803529⟩⟩,
    ⟨⟨687194767360,824633720832⟩,⟨-3222508261,3222508545⟩⟩,
    ⟨⟨824633720832,962072674304⟩,⟨-3704839602,3704840906⟩⟩,
    ⟨⟨962072674304,1099511627776⟩,⟨-4207447042,4207450449⟩⟩,
    ⟨⟨1099511627776,1236950581248⟩,⟨-4730998728,4731007042⟩⟩,
    ⟨⟨1236950581248,1374389534720⟩,⟨-5276182086,5276202138⟩⟩,
    ⟨⟨1374389534720,1511828488192⟩,⟨-5843703464,5843751736⟩⟩,
    ⟨⟨1511828488192,1580547964928⟩,⟨-6136055079,6136141218⟩⟩,
    ⟨⟨1580547964928,1649267441664⟩,⟨-6434268818,6434402492⟩⟩,
    ⟨⟨1649267441664,1717986918400⟩,⟨-6738428514,6738635959⟩⟩,
    ⟨⟨1717986918400,1786706395136⟩,⟨-7048624795,7048946737⟩⟩,
    ⟨⟨1786706395136,1855425871872⟩,⟨-7364946709,7365446360⟩⟩,
    ⟨⟨1855425871872,1924145348608⟩,⟨-7687480082,7688255563⟩⟩,
    ⟨⟨1924145348608,1992864825344⟩,⟨-8016304959,8017508586⟩⟩,
    ⟨⟨1992864825344,2061584302080⟩,⟨-8351491618,8353359839⟩⟩,
    ⟨⟨2061584302080,2130303778816⟩,⟨-8693094362,8695994239⟩⟩,
    ⟨⟨2130303778816,2199023255552⟩,⟨-9041141845,9045643229⟩⟩,
    ⟨⟨2199023255552,2267742732288⟩,⟨-9395622045,9402609629⟩⟩,
    ⟨⟨2267742732288,2336462209024⟩,⟨-9756458869,9767306187⟩⟩,
    ⟨⟨2336462209024,2405181685760⟩,⟨-10123475789,10140315383⟩⟩,
    ⟨⟨2405181685760,2473901162496⟩,⟨-10496339292,10522482239⟩⟩,
    ⟨⟨2473901162496,2542620639232⟩,⟨-10874470966,10915058322⟩⟩]

private def slab2_7 : List Cell := [
    ⟨⟨2542620639232,2611340115968⟩,⟨-11256910811,11319925232⟩⟩,
    ⟨⟨2611340115968,2680059592704⟩,⟨-11642104758,11739941433⟩⟩,
    ⟨⟨2680059592704,2748779069440⟩,⟨-12027574342,12179480537⟩⟩,
    ⟨⟨2748779069440,2817498546176⟩,⟨-12409403209,12645266729⟩⟩,
    ⟨⟨2817498546176,2886218022912⟩,⟨-12781438922,13147671351⟩⟩,
    ⟨⟨2886218022912,3023656976384⟩,⟨-13572135619,14336071654⟩⟩,
    ⟨⟨3023656976384,3161095929856⟩,⟨-14168057550,16009453901⟩⟩,
    ⟨⟨3161095929856,3298534883328⟩,⟨-14368018405,18806532878⟩⟩,
    ⟨⟨3298534883328,3367254360064⟩,⟨-13066690427,21038345301⟩⟩,
    ⟨⟨3367254360064,3435973836800⟩,⟨-11875095177,24251821753⟩⟩,
    ⟨⟨3435973836800,3504693313536⟩,⟨-9762355191,28975612896⟩⟩,
    ⟨⟨3504693313536,3573412790272⟩,⟨-6214868034,36033945606⟩⟩,
    ⟨⟨3573412790272,3642132267008⟩,⟨-437026005,46698950201⟩⟩,
    ⟨⟨3642132267008,3710851743744⟩,⟨8451761958,62927790380⟩⟩,
    ⟨⟨3710851743744,3779571220480⟩,⟨22437301668,87716488441⟩⟩,
    ⟨⟨3779571220480,3848290697216⟩,⟨44300991053,125615514524⟩⟩,
    ⟨⟨3848290697216,3882650435584⟩,⟨78662683040,151435631023⟩⟩,
    ⟨⟨3882650435584,3917010173952⟩,⟨102077215563,183371816025⟩⟩,
    ⟨⟨3917010173952,3951369912320⟩,⟨131103669589,222733846122⟩⟩,
    ⟨⟨3951369912320,3985729650688⟩,⟨167012781829,271155000065⟩⟩,
    ⟨⟨3985729650688,4020089389056⟩,⟨211330752963,330571417628⟩⟩,
    ⟨⟨4020089389056,4054449127424⟩,⟨265873614586,403248689542⟩⟩,
    ⟨⟨4054449127424,4088808865792⟩,⟨332776883331,491794184008⟩⟩,
    ⟨⟨4088808865792,4123168604160⟩,⟨414514139859,599144560041⟩⟩,
    ⟨⟨4123168604160,4157528342528⟩,⟨513895293247,728514568175⟩⟩,
    ⟨⟨4157528342528,4191888080896⟩,⟨634032015543,883290438461⟩⟩,
    ⟨⟨4191888080896,4226247819264⟩,⟨778254741900,1066850357616⟩⟩,
    ⟨⟨4226247819264,4260607557632⟩,⟨949963893762,1282297942937⟩⟩]

private def slab2_8 : List Cell := [
    ⟨⟨4260607557632,4294967296000⟩,⟨1152399487251,1532104904732⟩⟩,
    ⟨⟨4294967296000,4329327034368⟩,⟨1388320550831,1817678445101⟩⟩,
    ⟨⟨4329327034368,4346506903552⟩,⟨1660830952422,1973612347268⟩⟩,
    ⟨⟨4346506903552,4363686772736⟩,⟨1810039331387,2138583888991⟩⟩,
    ⟨⟨4363686772736,4380866641920⟩,⟨1968158558370,2311985538428⟩⟩,
    ⟨⟨4380866641920,4398046511104⟩,⟨2134972012999,2493353683924⟩⟩,
    ⟨⟨4398046511104,4415226380288⟩,⟨2310128573091,2682080625148⟩⟩,
    ⟨⟨4415226380288,4432406249472⟩,⟨2493136123939,2877416001097⟩⟩,
    ⟨⟨4432406249472,4449586118656⟩,⟨2683359225692,3078473504942⟩⟩,
    ⟨⟨4449586118656,4466765987840⟩,⟨2880021623624,3284243120397⟩⟩,
    ⟨⟨4466765987840,4483945857024⟩,⟨3082214061684,3493608763582⟩⟩,
    ⟨⟨4483945857024,4501125726208⟩,⟨3288907560025,3705370832060⟩⟩,
    ⟨⟨4501125726208,4518305595392⟩,⟨3498971962790,3918272787290⟩⟩,
    ⟨⟨4518305595392,4535485464576⟩,⟨3711199184624,4131030570228⟩⟩,
    ⟨⟨4535485464576,4552665333760⟩,⟨3924330222031,4342363411531⟩⟩,
    ⟨⟨4552665333760,4569845202944⟩,⟨4137084689852,4551024477956⟩⟩,
    ⟨⟨4569845202944,4587025072128⟩,⟨4348191431004,4755829810498⟩⟩,
    ⟨⟨4587025072128,4604204941312⟩,⟨4556418655907,4955684155923⟩⟩,
    ⟨⟨4604204941312,4621384810496⟩,⟨4760602108600,5149602552653⟩⟩,
    ⟨⟨4621384810496,4638564679680⟩,⟨4959669924183,5336726872045⟩⟩,
    ⟨⟨4638564679680,4655744548864⟩,⟨5152663115401,5516336896524⟩⟩,
    ⟨⟨4655744548864,4672924418048⟩,⟨5338750971153,5687855894867⟩⟩,
    ⟨⟨4672924418048,4690104287232⟩,⟨5517241026216,5850850995293⟩⟩,
    ⟨⟨4690104287232,4707284156416⟩,⟨5687583629010,6005028931100⟩⟩,
    ⟨⟨4707284156416,4724464025600⟩,⟨5849371458139,6150227925668⟩⟩,
    ⟨⟨4724464025600,4741643894784⟩,⟨6002334593753,6286406589522⟩⟩,
    ⟨⟨4741643894784,4758823763968⟩,⟨6146331923094,6413630727999⟩⟩,
    ⟨⟨4758823763968,4776003633152⟩,⟨6281339749040,6532058917132⟩⟩]

private def slab2_9 : List Cell := [
    ⟨⟨4776003633152,4793183502336⟩,⟨6407438483290,6641927614856⟩⟩,
    ⟨⟨4793183502336,4810363371520⟩,⟨6524798256113,6743536452807⟩⟩,
    ⟨⟨4810363371520,4827543240704⟩,⟨6633664179343,6837234217559⟩⟩,
    ⟨⟨4827543240704,4844723109888⟩,⟨6734341876283,6923405893081⟩⟩,
    ⟨⟨4844723109888,4861902979072⟩,⟨6827183757406,7002461008733⟩⟩,
    ⟨⟨4861902979072,4879082848256⟩,⟨6912576387150,7074823425903⟩⟩,
    ⟨⟨4879082848256,4913442586624⟩,⟨6989449844230,7201322295708⟩⟩,
    ⟨⟨4913442586624,4947802324992⟩,⟨7126806249754,7305998023572⟩⟩,
    ⟨⟨4947802324992,4982162063360⟩,⟨7241082782838,7392196783519⟩⟩,
    ⟨⟨4982162063360,5016521801728⟩,⟨7335550511506,7462825503673⟩⟩,
    ⟨⟨5016521801728,5050881540096⟩,⟨7413232627228,7520457921454⟩⟩,
    ⟨⟨5050881540096,5085241278464⟩,⟨7476837436321,7567325492228⟩⟩,
    ⟨⟨5085241278464,5119601016832⟩,⟨7528734831128,7605331835663⟩⟩,
    ⟨⟨5119601016832,5153960755200⟩,⟨7570961513788,7636080505613⟩⟩,
    ⟨⟨5153960755200,5188320493568⟩,⟨7605243469941,7660908932950⟩⟩,
    ⟨⟨5188320493568,5222680231936⟩,⟨7633027377243,7680923864381⟩⟩,
    ⟨⟨5222680231936,5257039970304⟩,⟨7655515332678,7697035462845⟩⟩,
    ⟨⟨5257039970304,5291399708672⟩,⟨7673699362535,7709988524373⟩⟩,
    ⟨⟨5291399708672,5360119185408⟩,⟨7686224324879,7728858602767⟩⟩,
    ⟨⟨5360119185408,5428838662144⟩,⟨7707784697277,7740888330568⟩⟩,
    ⟨⟨5428838662144,5497558138880⟩,⟨7721880932041,7748572648375⟩⟩,
    ⟨⟨5497558138880,5566277615616⟩,⟨7731124113770,7753449543050⟩⟩,
    ⟨⟨5566277615616,5634997092352⟩,⟨7737219157414,7756516016150⟩⟩,
    ⟨⟨5634997092352,5772436045824⟩,⟨7736410420242,7764226489370⟩⟩,
    ⟨⟨5772436045824,5909874999296⟩,⟨7741409736711,7766739278417⟩⟩,
    ⟨⟨5909874999296,6047313952768⟩,⟨7744059141965,7767211133355⟩⟩,
    ⟨⟨6047313952768,6322191859712⟩,⟨7730678790930,7781881474387⟩⟩,
    ⟨⟨6322191859712,6597069766656⟩,⟨7735443552139,7777884442803⟩⟩]

private def cells2 : List Cell :=
    slab2_0 ++ (
    slab2_1 ++ (
    slab2_2 ++ (
    slab2_3 ++ (
    slab2_4 ++ (
    slab2_5 ++ (
    slab2_6 ++ (
    slab2_7 ++ (
    slab2_8 ++ (
    slab2_9)))))))))

private def cuts2 : List ℤ :=
    [-210451294257, -110395736130, -23534317535, 50132961526,
     110606101053, 161183635931, 202965077787, 238149449875,
     268935775453, 295324054520, 318413798703, 339304519631,
     357996217303, 375588403347, 392081077764, 407474240553,
     421767891714, 436061542875, 449255682408]

private theorem row2 : Table 2 := by
    refine ⟨cells2, (-322601480291), cuts2, ?_, ?_, ?_, ?_⟩
    · have z0 : valid 2 (-6597069766656) (-4088808865792) slab2_0 = true := by
          decide +kernel
      have z1 : valid 2 (-4088808865792) (-3650722201600) slab2_1 = true := by
          decide +kernel
      have z2 : valid 2 (-3650722201600) (-3410204033024) slab2_2 = true := by
          decide +kernel
      have z3 : valid 2 (-3410204033024) (-3169685864448) slab2_3 = true := by
          decide +kernel
      have z4 : valid 2 (-3169685864448) (-2680059592704) slab2_4 = true := by
          decide +kernel
      have z5 : valid 2 (-2680059592704) (-412316860416) slab2_5 = true := by
          decide +kernel
      have z6 : valid 2 (-412316860416) (2542620639232) slab2_6 = true := by
          decide +kernel
      have z7 : valid 2 (2542620639232) (4260607557632) slab2_7 = true := by
          decide +kernel
      have z8 : valid 2 (4260607557632) (4776003633152) slab2_8 = true := by
          decide +kernel
      have z9 : valid 2 (4776003633152) (6597069766656) slab2_9 = true := by
          decide +kernel
      exact
          join z0 <|
          join z1 <|
          join z2 <|
          join z3 <|
          join z4 <|
          join z5 <|
          join z6 <|
          join z7 <|
          join z8 <|
          z9
    · unfold cuts2
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      trivial
    all_goals
        rw [Panel.center,scaled,show coefficient 2 0 = 13312425405511134 from rfl,
            show (band 2).μ = 14573839426202 from rfl]
        norm_num [val,cuts2,last]

private def slab3_0 : List Cell := [
    ⟨⟨-6597069766656,-6322191859712⟩,⟨-7789214086953,-7724274113014⟩⟩,
    ⟨⟨-6322191859712,-6047313952768⟩,⟨-7796158746804,-7717329254673⟩⟩,
    ⟨⟨-6047313952768,-5772436045824⟩,⟨-7803677677192,-7709809171741⟩⟩,
    ⟨⟨-5772436045824,-5497558138880⟩,⟨-7811807200241,-7701672950697⟩⟩,
    ⟨⟨-5497558138880,-5222680231936⟩,⟨-7820575255090,-7692865951279⟩⟩,
    ⟨⟨-5222680231936,-4947802324992⟩,⟨-7829949306044,-7683265363723⟩⟩,
    ⟨⟨-4947802324992,-4810363371520⟩,⟨-7788632872597,-7724201169373⟩⟩,
    ⟨⟨-4810363371520,-4672924418048⟩,⟨-7790317532754,-7721592749563⟩⟩,
    ⟨⟨-4672924418048,-4535485464576⟩,⟨-7791443564382,-7718238546036⟩⟩,
    ⟨⟨-4535485464576,-4466765987840⟩,⟨-7778073461866,-7729518603357⟩⟩,
    ⟨⟨-4466765987840,-4398046511104⟩,⟨-7777221144781,-7727110653494⟩⟩,
    ⟨⟨-4398046511104,-4329327034368⟩,⟨-7775498241072,-7723771910481⟩⟩,
    ⟨⟨-4329327034368,-4260607557632⟩,⟨-7772416397418,-7718997606200⟩⟩,
    ⟨⟨-4260607557632,-4191888080896⟩,⟨-7767218921099,-7712007002931⟩⟩,
    ⟨⟨-4191888080896,-4123168604160⟩,⟨-7758735624804,-7701594805664⟩⟩,
    ⟨⟨-4123168604160,-4054449127424⟩,⟨-7749582823221,-7685905897655⟩⟩,
    ⟨⟨-4054449127424,-4020089389056⟩,⟨-7736067344727,-7681087307149⟩⟩,
    ⟨⟨-4020089389056,-3985729650688⟩,⟨-7726842098431,-7668028850930⟩⟩,
    ⟨⟨-3985729650688,-3951369912320⟩,⟨-7715322897659,-7651895802999⟩⟩,
    ⟨⟨-3951369912320,-3917010173952⟩,⟨-7700963159092,-7631964260517⟩⟩,
    ⟨⟨-3917010173952,-3882650435584⟩,⟨-7683091535099,-7607349288547⟩⟩,
    ⟨⟨-3882650435584,-3848290697216⟩,⟨-7660886335696,-7576974270954⟩⟩,
    ⟨⟨-3848290697216,-3813930958848⟩,⟨-7633346289472,-7539537260747⟩⟩,
    ⟨⟨-3813930958848,-3779571220480⟩,⟨-7599258033037,-7493475733385⟩⟩,
    ⟨⟨-3779571220480,-3745211482112⟩,⟨-7557161389238,-7436932365192⟩⟩,
    ⟨⟨-3745211482112,-3710851743744⟩,⟨-7505314534413,-7367726213708⟩⟩,
    ⟨⟨-3710851743744,-3676492005376⟩,⟨-7441662681915,-7283336054371⟩⟩,
    ⟨⟨-3676492005376,-3642132267008⟩,⟨-7363816025340,-7180905610191⟩⟩]

private def slab3_1 : List Cell := [
    ⟨⟨-3642132267008,-3624952397824⟩,⟨-7268734189690,-7124916083832⟩⟩,
    ⟨⟨-3624952397824,-3607772528640⟩,⟨-7214042463633,-7060273015796⟩⟩,
    ⟨⟨-3607772528640,-3590592659456⟩,⟨-7153955297450,-6989493797946⟩⟩,
    ⟨⟨-3590592659456,-3573412790272⟩,⟨-7088054453515,-6912149784316⟩⟩,
    ⟨⟨-3573412790272,-3556232921088⟩,⟨-7015913982268,-6827815774455⟩⟩,
    ⟨⟨-3556232921088,-3539053051904⟩,⟨-6937106038003,-6736078317896⟩⟩,
    ⟨⟨-3539053051904,-3521873182720⟩,⟨-6851208045133,-6636545493789⟩⟩,
    ⟨⟨-3521873182720,-3504693313536⟩,⟨-6757811296161,-6528858146410⟩⟩,
    ⟨⟨-3504693313536,-3487513444352⟩,⟨-6656531012525,-6412702471742⟩⟩,
    ⟨⟨-3487513444352,-3470333575168⟩,⟨-6547017830486,-6287823744774⟩⟩,
    ⟨⟨-3470333575168,-3453153705984⟩,⟨-6428970585088,-6154040854058⟩⟩,
    ⟨⟨-3453153705984,-3435973836800⟩,⟨-6302150156712,-6011261175088⟩⟩,
    ⟨⟨-3435973836800,-3418793967616⟩,⟨-6166394020081,-5859495176412⟩⟩,
    ⟨⟨-3418793967616,-3401614098432⟩,⟨-6021631001073,-5698870024933⟩⟩,
    ⟨⟨-3401614098432,-3384434229248⟩,⟨-5867895612292,-5529641355670⟩⟩,
    ⟨⟨-3384434229248,-3367254360064⟩,⟨-5705341217366,-5352202314205⟩⟩,
    ⟨⟨-3367254360064,-3350074490880⟩,⟨-5534251182815,-5167088985085⟩⟩,
    ⟨⟨-3350074490880,-3332894621696⟩,⟨-5355047132652,-4974981401129⟩⟩,
    ⟨⟨-3332894621696,-3315714752512⟩,⟨-5168293441831,-4776699495523⟩⟩,
    ⟨⟨-3315714752512,-3298534883328⟩,⟨-4974697203367,-4573193609871⟩⟩,
    ⟨⟨-3298534883328,-3281355014144⟩,⟨-4775103087055,-4365529494601⟩⟩,
    ⟨⟨-3281355014144,-3264175144960⟩,⟨-4570482771878,-4154868109029⟩⟩,
    ⟨⟨-3264175144960,-3246995275776⟩,⟨-4361918964778,-3942440912255⟩⟩,
    ⟨⟨-3246995275776,-3229815406592⟩,⟨-4150584389182,-3729521691928⟩⟩,
    ⟨⟨-3229815406592,-3212635537408⟩,⟨-3937716501882,-3517396264245⟩⟩,
    ⟨⟨-3212635537408,-3195455668224⟩,⟨-3724589035853,-3307331559931⟩⟩,
    ⟨⟨-3195455668224,-3178275799040⟩,⟨-3512481729365,-3100545664095⟩⟩,
    ⟨⟨-3178275799040,-3161095929856⟩,⟨-3302649755819,-2898180295829⟩⟩]

private def slab3_2 : List Cell := [
    ⟨⟨-3161095929856,-3143916060672⟩,⟨-3096294394223,-2701277006911⟩⟩,
    ⟨⟨-3143916060672,-3126736191488⟩,⟨-2894536373927,-2510758074229⟩⟩,
    ⟨⟨-3126736191488,-3109556322304⟩,⟨-2698393102912,-2327412694931⟩⟩,
    ⟨⟨-3109556322304,-3092376453120⟩,⟨-2508760674716,-2151888708708⟩⟩,
    ⟨⟨-3092376453120,-3075196583936⟩,⟨-2326401183065,-1984689708254⟩⟩,
    ⟨⟨-3075196583936,-3058016714752⟩,⟨-2151935496364,-1826177089347⟩⟩,
    ⟨⟨-3058016714752,-3023656976384⟩,⟨-1986617737068,-1534563188426⟩⟩,
    ⟨⟨-3023656976384,-2989297238016⟩,⟨-1680681491605,-1280454440195⟩⟩,
    ⟨⟨-2989297238016,-2954937499648⟩,⟨-1410604387228,-1060987019895⟩⟩,
    ⟨⟨-2954937499648,-2920577761280⟩,⟨-1175786878868,-873802528771⟩⟩,
    ⟨⟨-2920577761280,-2886218022912⟩,⟨-974311804914,-715855387367⟩⟩,
    ⟨⟨-2886218022912,-2851858284544⟩,⟨-803397869047,-583782258031⟩⟩,
    ⟨⟨-2851858284544,-2817498546176⟩,⟨-659799441059,-474181336985⟩⟩,
    ⟨⟨-2817498546176,-2783138807808⟩,⟨-540122435666,-383803220266⟩⟩,
    ⟨⟨-2783138807808,-2748779069440⟩,⟨-441050310753,-309666504662⟩⟩,
    ⟨⟨-2748779069440,-2680059592704⟩,⟨-359886327797,-199215662652⟩⟩,
    ⟨⟨-2680059592704,-2611340115968⟩,⟨-238344549865,-127031263227⟩⟩,
    ⟨⟨-2611340115968,-2542620639232⟩,⟨-157747538065,-79912988116⟩⟩,
    ⟨⟨-2542620639232,-2473901162496⟩,⟨-104765742891,-49356525120⟩⟩,
    ⟨⟨-2473901162496,-2405181685760⟩,⟨-70119499107,-29640767509⟩⟩,
    ⟨⟨-2405181685760,-2336462209024⟩,⟨-47524544498,-16977601887⟩⟩,
    ⟨⟨-2336462209024,-2199023255552⟩,⟨-32872608502,-3446721398⟩⟩,
    ⟨⟨-2199023255552,-2061584302080⟩,⟨-16934599184,1783766646⟩⟩,
    ⟨⟨-2061584302080,-1924145348608⟩,⟨-10030670302,3727464996⟩⟩,
    ⟨⟨-1924145348608,-1649267441664⟩,⟨-6925564244,4708707294⟩⟩,
    ⟨⟨-1649267441664,-1374389534720⟩,⟨-4529985930,4145428162⟩⟩,
    ⟨⟨-1374389534720,-1099511627776⟩,⟨-3524064584,3457292208⟩⟩,
    ⟨⟨-1099511627776,-824633720832⟩,⟨-2810397311,2798790212⟩⟩]

private def slab3_3 : List Cell := [
    ⟨⟨-824633720832,-549755813888⟩,⟨-2194738560,2192718440⟩⟩,
    ⟨⟨-549755813888,-274877906944⟩,⟨-1639975005,1639622972⟩⟩,
    ⟨⟨-274877906944,0⟩,⟨-1136528915,1136467487⟩⟩,
    ⟨⟨0,274877906944⟩,⟨-1136483911,1136473176⟩⟩,
    ⟨⟨274877906944,549755813888⟩,⟨-1639664900,1639663021⟩⟩,
    ⟨⟨549755813888,824633720832⟩,⟨-2192954888,2192954561⟩⟩,
    ⟨⟨824633720832,1099511627776⟩,⟨-2800175402,2800175363⟩⟩,
    ⟨⟨1099511627776,1374389534720⟩,⟨-3465414153,3465414264⟩⟩,
    ⟨⟨1374389534720,1649267441664⟩,⟨-4193038240,4193039029⟩⟩,
    ⟨⟨1649267441664,1924145348608⟩,⟨-4987711191,4987716328⟩⟩,
    ⟨⟨1924145348608,2199023255552⟩,⟨-5854410140,5854443565⟩⟩,
    ⟨⟨2199023255552,2473901162496⟩,⟨-6798434418,6798652019⟩⟩,
    ⟨⟨2473901162496,2748779069440⟩,⟨-7825350620,7826768087⟩⟩,
    ⟨⟨2748779069440,3023656976384⟩,⟨-8940513837,8949752347⟩⟩,
    ⟨⟨3023656976384,3298534883328⟩,⟨-10145800938,10206043889⟩⟩,
    ⟨⟨3298534883328,3573412790272⟩,⟨-11418047712,11811051502⟩⟩,
    ⟨⟨3573412790272,3848290697216⟩,⟨-12567477650,15131911880⟩⟩,
    ⟨⟨3848290697216,4123168604160⟩,⟨-12309419826,29030264667⟩⟩,
    ⟨⟨4123168604160,4398046511104⟩,⟨-2193860611,110459218343⟩⟩,
    ⟨⟨4398046511104,4535485464576⟩,⟨70673714133,253576842743⟩⟩,
    ⟨⟨4535485464576,4672924418048⟩,⟨201194415777,596729512703⟩⟩,
    ⟨⟨4672924418048,4810363371520⟩,⟨517207574689,1352660409568⟩⟩,
    ⟨⟨4810363371520,4947802324992⟩,⟨1222178934130,2743799910952⟩⟩,
    ⟨⟨4947802324992,5085241278464⟩,⟨2548701419627,4620184725490⟩⟩,
    ⟨⟨5085241278464,5222680231936⟩,⟨4401584011121,6316223203155⟩⟩,
    ⟨⟨5222680231936,5360119185408⟩,⟨6145722678752,7376909614800⟩⟩,
    ⟨⟨5360119185408,5497558138880⟩,⟨7274242059148,7895614034774⟩⟩,
    ⟨⟨5497558138880,5772436045824⟩,⟨7816976147491,8209615775120⟩⟩]

private def slab3_4 : List Cell := [
    ⟨⟨5772436045824,6047313952768⟩,⟨8168978719620,8259238080206⟩⟩,
    ⟨⟨6047313952768,6322191859712⟩,⟨8229165446577,8279354851855⟩⟩,
    ⟨⟨6322191859712,6597069766656⟩,⟨8241405208966,8283841024321⟩⟩]

private def cells3 : List Cell :=
    slab3_0 ++ (
    slab3_1 ++ (
    slab3_2 ++ (
    slab3_3 ++ (
    slab3_4))))

private def cuts3 : List ℤ :=
    [-164003507568, -41957716885, 64694911010, 154854864487,
     231820678432, 297791376098, 356065492370, 407742538876,
     456121050498, 471514213287]

private theorem row3 : Table 3 := by
    refine ⟨cells3, (-300342949413), cuts3, ?_, ?_, ?_, ?_⟩
    · have z0 : valid 3 (-6597069766656) (-3642132267008) slab3_0 = true := by
          decide +kernel
      have z1 : valid 3 (-3642132267008) (-3161095929856) slab3_1 = true := by
          decide +kernel
      have z2 : valid 3 (-3161095929856) (-824633720832) slab3_2 = true := by
          decide +kernel
      have z3 : valid 3 (-824633720832) (5772436045824) slab3_3 = true := by
          decide +kernel
      have z4 : valid 3 (5772436045824) (6597069766656) slab3_4 = true := by
          decide +kernel
      exact
          join z0 <|
          join z1 <|
          join z2 <|
          join z3 <|
          z4
    · unfold cuts3
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      trivial
    all_goals
        rw [Panel.center,scaled,show coefficient 3 0 = 20387387102099504 from rfl,
            show (band 3).μ = 22330583546792 from rfl]
        norm_num [val,cuts3,last]

private def slab4_0 : List Cell := [
    ⟨⟨-6597069766656,-6322191859712⟩,⟨-8297351011482,-8230932649855⟩⟩,
    ⟨⟨-6322191859712,-6047313952768⟩,⟨-8303104767506,-8225178839423⟩⟩,
    ⟨⟨-6047313952768,-5772436045824⟩,⟨-8309374957174,-8218908294524⟩⟩,
    ⟨⟨-5772436045824,-5497558138880⟩,⟨-8316199203947,-8212081727491⟩⟩,
    ⟨⟨-5497558138880,-5222680231936⟩,⟨-8323613269281,-8204652501749⟩⟩,
    ⟨⟨-5222680231936,-4947802324992⟩,⟨-8331626124094,-8196540559004⟩⟩,
    ⟨⟨-4947802324992,-4672924418048⟩,⟨-8340055420713,-8187463462513⟩⟩,
    ⟨⟨-4672924418048,-4535485464576⟩,⟨-8294627073841,-8231714490347⟩⟩,
    ⟨⟨-4535485464576,-4398046511104⟩,⟨-8295014547155,-8228303975482⟩⟩,
    ⟨⟨-4398046511104,-4329327034368⟩,⟨-8281646872407,-8238713275999⟩⟩,
    ⟨⟨-4329327034368,-4260607557632⟩,⟨-8279928259424,-8235688372955⟩⟩,
    ⟨⟨-4260607557632,-4191888080896⟩,⟨-8276825020491,-8231211554565⟩⟩,
    ⟨⟨-4191888080896,-4123168604160⟩,⟨-8271503547214,-8224425491002⟩⟩,
    ⟨⟨-4123168604160,-4054449127424⟩,⟨-8263238914853,-8213966806545⟩⟩,
    ⟨⟨-4054449127424,-3985729650688⟩,⟨-8254531773688,-8197673947461⟩⟩,
    ⟨⟨-3985729650688,-3917010173952⟩,⟨-8240439236846,-8172136652610⟩⟩,
    ⟨⟨-3917010173952,-3882650435584⟩,⟨-8217569361252,-8159726927804⟩⟩,
    ⟨⟨-3882650435584,-3848290697216⟩,⟨-8201581652890,-8137487670090⟩⟩,
    ⟨⟨-3848290697216,-3813930958848⟩,⟨-8181413456873,-8109607312798⟩⟩,
    ⟨⟨-3813930958848,-3779571220480⟩,⟨-8156014208064,-8074693174194⟩⟩,
    ⟨⟨-3779571220480,-3745211482112⟩,⟨-8124086872519,-8031040335551⟩⟩,
    ⟨⟨-3745211482112,-3710851743744⟩,⟨-8084040229705,-7976579936869⟩⟩,
    ⟨⟨-3710851743744,-3676492005376⟩,⟨-8033937866673,-7908829740094⟩⟩,
    ⟨⟨-3676492005376,-3642132267008⟩,⟨-7971447593261,-7824854788732⟩⟩,
    ⟨⟨-3642132267008,-3607772528640⟩,⟨-7893797822477,-7721250414372⟩⟩,
    ⟨⟨-3607772528640,-3573412790272⟩,⟨-7797751425847,-7594165333850⟩⟩,
    ⟨⟨-3573412790272,-3539053051904⟩,⟨-7679612674884,-7439388463201⟩⟩,
    ⟨⟨-3539053051904,-3504693313536⟩,⟨-7535288678429,-7252527657391⟩⟩]

private def slab4_1 : List Cell := [
    ⟨⟨-3504693313536,-3470333575168⟩,⟨-7360431950668,-7029308736273⟩⟩,
    ⟨⟨-3470333575168,-3435973836800⟩,⟨-7150692842473,-6766014212971⟩⟩,
    ⟨⟨-3435973836800,-3418793967616⟩,⟨-6901592366618,-6621136798288⟩⟩,
    ⟨⟨-3418793967616,-3401614098432⟩,⟨-6761687810330,-6462724795359⟩⟩,
    ⟨⟨-3401614098432,-3384434229248⟩,⟨-6611028815905,-6293407019259⟩⟩,
    ⟨⟨-3384434229248,-3367254360064⟩,⟨-6449480544444,-6113300519082⟩⟩,
    ⟨⟨-3367254360064,-3350074490880⟩,⟨-6277047485294,-5922695115208⟩⟩,
    ⟨⟨-3350074490880,-3332894621696⟩,⟨-6093893352471,-5722067699618⟩⟩,
    ⟨⟨-3332894621696,-3315714752512⟩,⟨-5900358169014,-5512091158469⟩⟩,
    ⟨⟨-3315714752512,-3298534883328⟩,⟨-5696971074481,-5293636546639⟩⟩,
    ⟨⟨-3298534883328,-3281355014144⟩,⟨-5484457405776,-5067767419972⟩⟩,
    ⟨⟨-3281355014144,-3264175144960⟩,⟨-5263738760453,-4835725666982⟩⟩,
    ⟨⟨-3264175144960,-3246995275776⟩,⟨-5035925069151,-4598908754297⟩⟩,
    ⟨⟨-3246995275776,-3229815406592⟩,⟨-4802298174519,-4358838960359⟩⟩,
    ⟨⟨-3229815406592,-3212635537408⟩,⟨-4564287007603,-4117125849000⟩⟩,
    ⟨⟨-3212635537408,-3195455668224⟩,⟨-4323435114792,-3875423845634⟩⟩,
    ⟨⟨-3195455668224,-3178275799040⟩,⟨-4081361945253,-3635387242005⟩⟩,
    ⟨⟨-3178275799040,-3161095929856⟩,⟨-3839719877884,-3398625205180⟩⟩,
    ⟨⟨-3161095929856,-3126736191488⟩,⟨-3601034564631,-2939064664575⟩⟩,
    ⟨⟨-3126736191488,-3092376453120⟩,⟨-3134317609722,-2511078946067⟩⟩,
    ⟨⟨-3092376453120,-3058016714752⟩,⟨-2693412130715,-2120357341914⟩⟩,
    ⟨⟨-3058016714752,-3023656976384⟩,⟨-2287111808957,-1771490745260⟩⟩,
    ⟨⟨-3023656976384,-2989297238016⟩,⟨-1921181388734,-1466120964554⟩⟩,
    ⟨⟨-2989297238016,-2954937499648⟩,⟨-1598346230663,-1203438476237⟩⟩,
    ⟨⟨-2954937499648,-2920577761280⟩,⟨-1318677608497,-980840586042⟩⟩,
    ⟨⟨-2920577761280,-2886218022912⟩,⟨-1080203595190,-794597289009⟩⟩,
    ⟨⟨-2886218022912,-2851858284544⟩,⟨-879580531221,-640425550071⟩⟩,
    ⟨⟨-2851858284544,-2817498546176⟩,⟨-712705382368,-513927489661⟩⟩]

private def slab4_2 : List Cell := [
    ⟨⟨-2817498546176,-2748779069440⟩,⟨-575727001034,-326767058190⟩⟩,
    ⟨⟨-2748779069440,-2680059592704⟩,⟨-371807221721,-205789769309⟩⟩,
    ⟨⟨-2680059592704,-2611340115968⟩,⟨-238449182658,-128299691613⟩⟩,
    ⟨⟨-2611340115968,-2542620639232⟩,⟨-152553024190,-79136790342⟩⟩,
    ⟨⟨-2542620639232,-2473901162496⟩,⟨-97755059359,-48146596617⟩⟩,
    ⟨⟨-2473901162496,-2336462209024⟩,⟨-63130299960,-16287912391⟩⟩,
    ⟨⟨-2336462209024,-2199023255552⟩,⟨-27195655122,-4111607268⟩⟩,
    ⟨⟨-2199023255552,-1924145348608⟩,⟨-12885681139,2490177209⟩⟩,
    ⟨⟨-1924145348608,-1649267441664⟩,⟨-4602744344,2998698486⟩⟩,
    ⟨⟨-1649267441664,-1374389534720⟩,⟨-2926012974,2678445045⟩⟩,
    ⟨⟨-1374389534720,-1099511627776⟩,⟨-2306751162,2268506761⟩⟩,
    ⟨⟨-1099511627776,-824633720832⟩,⟨-1884529275,1878614935⟩⟩,
    ⟨⟨-824633720832,-549755813888⟩,⟨-1523804072,1522888389⟩⟩,
    ⟨⟨-549755813888,-274877906944⟩,⟨-1201219065,1201077122⟩⟩,
    ⟨⟨-274877906944,0⟩,⟨-910935290,910913258⟩⟩,
    ⟨⟨0,274877906944⟩,⟨-910918624,910915200⟩⟩,
    ⟨⟨274877906944,549755813888⟩,⟨-1201092673,1201092140⟩⟩,
    ⟨⟨549755813888,824633720832⟩,⟨-1522987645,1522987562⟩⟩,
    ⟨⟨824633720832,1099511627776⟩,⟨-1879267442,1879267429⟩⟩,
    ⟨⟨1099511627776,1374389534720⟩,⟨-2272798136,2272798134⟩⟩,
    ⟨⟨1374389534720,1649267441664⟩,⟨-2706660872,2706660874⟩⟩,
    ⟨⟨1649267441664,1924145348608⟩,⟨-3184166862,3184166874⟩⟩,
    ⟨⟨1924145348608,2199023255552⟩,⟨-3708873576,3708873668⟩⟩,
    ⟨⟨2199023255552,2473901162496⟩,⟨-4284602047,4284602740⟩⟩,
    ⟨⟨2473901162496,2748779069440⟩,⟨-4915455123,4915460313⟩⟩,
    ⟨⟨2748779069440,3023656976384⟩,⟨-5605835159,5605874062⟩⟩,
    ⟨⟨3023656976384,3298534883328⟩,⟨-6360449381,6360741149⟩⟩,
    ⟨⟨3298534883328,3573412790272⟩,⟨-7184213486,7186402609⟩⟩]

private def slab4_3 : List Cell := [
    ⟨⟨3573412790272,3848290697216⟩,⟨-8081378776,8097809796⟩⟩,
    ⟨⟨3848290697216,4123168604160⟩,⟨-9048795922,9172163543⟩⟩,
    ⟨⟨4123168604160,4398046511104⟩,⟨-10024971008,10951463595⟩⟩,
    ⟨⟨4398046511104,4672924418048⟩,⟨-10505948000,17462529031⟩⟩,
    ⟨⟨4672924418048,4947802324992⟩,⟨-6653088373,58715177083⟩⟩,
    ⟨⟨4947802324992,5222680231936⟩,⟨28849678836,349405645032⟩⟩,
    ⟨⟨5222680231936,5497558138880⟩,⟨291584380227,2038010666900⟩⟩,
    ⟨⟨5497558138880,5772436045824⟩,⟨1858039228651,6130261338282⟩⟩,
    ⟨⟨5772436045824,6047313952768⟩,⟨5900660837349,8380742031234⟩⟩,
    ⟨⟨6047313952768,6322191859712⟩,⟨8297875795438,8810840695388⟩⟩,
    ⟨⟨6322191859712,6597069766656⟩,⟨8776423566241,8871033988793⟩⟩]

private def cells4 : List Cell :=
    slab4_0 ++ (
    slab4_1 ++ (
    slab4_2 ++ (
    slab4_3)))

private def cuts4 : List ℤ :=
    [-85400821216, 89421527600, 235656574094, 359901388033,
     469852550811, 487444747850]

private theorem row4 : Table 4 := by
    refine ⟨cells4, (-283312914217), cuts4, ?_, ?_, ?_, ?_⟩
    · have z0 : valid 4 (-6597069766656) (-3504693313536) slab4_0 = true := by
          decide +kernel
      have z1 : valid 4 (-3504693313536) (-2817498546176) slab4_1 = true := by
          decide +kernel
      have z2 : valid 4 (-2817498546176) (3573412790272) slab4_2 = true := by
          decide +kernel
      have z3 : valid 4 (3573412790272) (6597069766656) slab4_3 = true := by
          decide +kernel
      exact
          join z0 <|
          join z1 <|
          join z2 <|
          z3
    · unfold cuts4
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      trivial
    all_goals
        rw [Panel.center,scaled,show coefficient 4 0 = 27919069043051018 from rfl,
            show (band 4).μ = 30594725382382 from rfl]
        norm_num [val,cuts4,last]

private def slab5_0 : List Cell := [
    ⟨⟨-6597069766656,-6322191859712⟩,⟨-8911242789980,-8843703898491⟩⟩,
    ⟨⟨-6322191859712,-6047313952768⟩,⟨-8916154322948,-8838792351355⟩⟩,
    ⟨⟨-6047313952768,-5772436045824⟩,⟨-8921529986304,-8833416581552⟩⟩,
    ⟨⟨-5772436045824,-5497558138880⟩,⟨-8927406728215,-8827539039617⟩⟩,
    ⟨⟨-5497558138880,-5222680231936⟩,⟨-8933822358571,-8821117395018⟩⟩,
    ⟨⟨-5222680231936,-4947802324992⟩,⟨-8940803168093,-8814091362628⟩⟩,
    ⟨⟨-4947802324992,-4672924418048⟩,⟨-8948269260428,-8806285160802⟩⟩,
    ⟨⟨-4672924418048,-4535485464576⟩,⟨-8904168926354,-8849707879610⟩⟩,
    ⟨⟨-4535485464576,-4398046511104⟩,⟨-8904788098047,-8847224805926⟩⟩,
    ⟨⟨-4398046511104,-4260607557632⟩,⟨-8903875272812,-8843027686785⟩⟩,
    ⟨⟨-4260607557632,-4191888080896⟩,⟨-8889741961907,-8851906566777⟩⟩,
    ⟨⟨-4191888080896,-4123168604160⟩,⟨-8885964037854,-8846970548959⟩⟩,
    ⟨⟨-4123168604160,-4054449127424⟩,⟨-8879391226401,-8839130820787⟩⟩,
    ⟨⟨-4054449127424,-3985729650688⟩,⟨-8872116161193,-8826507202963⟩⟩,
    ⟨⟨-3985729650688,-3917010173952⟩,⟨-8861252292489,-8806015894342⟩⟩,
    ⟨⟨-3917010173952,-3848290697216⟩,⟨-8843146188330,-8772629996549⟩⟩,
    ⟨⟨-3848290697216,-3813930958848⟩,⟨-8812964403851,-8753594427593⟩⟩,
    ⟨⟨-3813930958848,-3779571220480⟩,⟨-8791311112726,-8723169214042⟩⟩,
    ⟨⟨-3779571220480,-3745211482112⟩,⟨-8763572766986,-8684385496570⟩⟩,
    ⟨⟨-3745211482112,-3710851743744⟩,⟨-8728107982267,-8635040281935⟩⟩,
    ⟨⟨-3710851743744,-3676492005376⟩,⟨-8682868929980,-8572418202502⟩⟩,
    ⟨⟨-3676492005376,-3642132267008⟩,⟨-8625323498830,-8493215015511⟩⟩,
    ⟨⟨-3642132267008,-3607772528640⟩,⟨-8552377199291,-8393477278308⟩⟩,
    ⟨⟨-3607772528640,-3573412790272⟩,⟨-8460305929691,-8268579963198⟩⟩,
    ⟨⟨-3573412790272,-3539053051904⟩,⟨-8344718162990,-8113274249322⟩⟩,
    ⟨⟨-3539053051904,-3504693313536⟩,⟨-8200574850124,-7921848734560⟩⟩,
    ⟨⟨-3504693313536,-3470333575168⟩,⟨-8022306334091,-7688454780341⟩⟩,
    ⟨⟨-3470333575168,-3435973836800⟩,⟨-7804074757584,-7407643107330⟩⟩]

private def slab5_1 : List Cell := [
    ⟨⟨-3435973836800,-3401614098432⟩,⟨-7540231625517,-7075133331956⟩⟩,
    ⟨⟨-3401614098432,-3384434229248⟩,⟨-7225506343289,-6890975658540⟩⟩,
    ⟨⟨-3384434229248,-3367254360064⟩,⟨-7048428772177,-6691035667697⟩⟩,
    ⟨⟨-3367254360064,-3350074490880⟩,⟨-6857825658762,-6477822225597⟩⟩,
    ⟨⟨-3350074490880,-3332894621696⟩,⟨-6653769712637,-6251827180074⟩⟩,
    ⟨⟨-3332894621696,-3315714752512⟩,⟨-6436571253492,-6013817297007⟩⟩,
    ⟨⟨-3315714752512,-3298534883328⟩,⟨-6206802114296,-5764842941369⟩⟩,
    ⟨⟨-3298534883328,-3281355014144⟩,⟨-5965311399033,-5506234560141⟩⟩,
    ⟨⟨-3281355014144,-3264175144960⟩,⟨-5713230624842,-5239585449464⟩⟩,
    ⟨⟨-3264175144960,-3246995275776⟩,⟨-5451966237027,-4966720286945⟩⟩,
    ⟨⟨-3246995275776,-3229815406592⟩,⟨-5183178267407,-4689650126084⟩⟩,
    ⟨⟨-3229815406592,-3212635537408⟩,⟨-4908744968073,-4410515841717⟩⟩,
    ⟨⟨-3212635537408,-3195455668224⟩,⟨-4630714491340,-4131523205661⟩⟩,
    ⟨⟨-3195455668224,-3178275799040⟩,⟨-4351245950032,-3854873679643⟩⟩,
    ⟨⟨-3178275799040,-3161095929856⟩,⟨-4072543301300,-3582695490794⟩⟩,
    ⟨⟨-3161095929856,-3126736191488⟩,⟨-3797582046398,-3058047469507⟩⟩,
    ⟨⟨-3126736191488,-3092376453120⟩,⟨-3263070312753,-2574080330156⟩⟩,
    ⟨⟨-3092376453120,-3058016714752⟩,⟨-2763089306637,-2138363281063⟩⟩,
    ⟨⟨-3058016714752,-3023656976384⟩,⟨-2308412484114,-1755681141762⟩⟩,
    ⟨⟨-3023656976384,-2989297238016⟩,⟨-1905414421481,-1426821902076⟩⟩,
    ⟨⟨-2989297238016,-2954937499648⟩,⟨-1556266799040,-1149466472010⟩⟩,
    ⟨⟨-2954937499648,-2920577761280⟩,⟨-1259693040204,-919226019234⟩⟩,
    ⟨⟨-2920577761280,-2886218022912⟩,⟨-1011974779597,-730599002728⟩⟩,
    ⟨⟨-2886218022912,-2817498546176⟩,⟨-808542683590,-454213298131⟩⟩,
    ⟨⟨-2817498546176,-2748779069440⟩,⟨-508281468355,-278777281977⟩⟩,
    ⟨⟨-2748779069440,-2680059592704⟩,⟨-315622773336,-169290333583⟩⟩,
    ⟨⟨-2680059592704,-2611340115968⟩,⟨-194733048855,-101854905725⟩⟩,
    ⟨⟨-2611340115968,-2473901162496⟩,⟨-120136668273,-35373144615⟩⟩]

private def slab5_2 : List Cell := [
    ⟨⟨-2473901162496,-2336462209024⟩,⟨-46074234740,-11212881114⟩⟩,
    ⟨⟨-2336462209024,-2199023255552⟩,⟨-18554332842,-2485390429⟩⟩,
    ⟨⟨-2199023255552,-1924145348608⟩,⟨-8359275063,1842984165⟩⟩,
    ⟨⟨-1924145348608,-1649267441664⟩,⟨-2978310148,2105101679⟩⟩,
    ⟨⟨-1649267441664,-1374389534720⟩,⟨-2002686703,1885625267⟩⟩,
    ⟨⟨-1374389534720,-1099511627776⟩,⟨-1643114426,1627407744⟩⟩,
    ⟨⟨-1099511627776,-824633720832⟩,⟨-1389155507,1387045996⟩⟩,
    ⟨⟨-824633720832,-549755813888⟩,⟨-1170414033,1170130412⟩⟩,
    ⟨⟨-549755813888,-274877906944⟩,⟨-975679591,975641415⟩⟩,
    ⟨⟨-274877906944,0⟩,⟨-801823227,801818083⟩⟩,
    ⟨⟨0,274877906944⟩,⟨-801819197,801818503⟩⟩,
    ⟨⟨274877906944,549755813888⟩,⟨-975645165,975645072⟩⟩,
    ⟨⟨549755813888,824633720832⟩,⟨-1170158137,1170158125⟩⟩,
    ⟨⟨824633720832,1099511627776⟩,⟨-1387255492,1387255490⟩⟩,
    ⟨⟨1099511627776,1374389534720⟩,⟨-1628990896,1628990896⟩⟩,
    ⟨⟨1374389534720,1649267441664⟩,⟨-1897586059,1897586059⟩⟩,
    ⟨⟨1649267441664,1924145348608⟩,⟨-2195443657,2195443657⟩⟩,
    ⟨⟨1924145348608,2199023255552⟩,⟨-2525161252,2525161252⟩⟩,
    ⟨⟨2199023255552,2473901162496⟩,⟨-2889546255,2889546255⟩⟩,
    ⟨⟨2473901162496,2748779069440⟩,⟨-3291632000,3291632000⟩⟩,
    ⟨⟨2748779069440,3023656976384⟩,⟨-3734695011,3734695011⟩⟩,
    ⟨⟨3023656976384,3298534883328⟩,⟨-4222273546,4222273546⟩⟩,
    ⟨⟨3298534883328,3573412790272⟩,⟨-4758187515,4758187515⟩⟩,
    ⟨⟨3573412790272,3848290697216⟩,⟨-5346559872,5346559872⟩⟩,
    ⟨⟨3848290697216,4123168604160⟩,⟨-5991839579,5991839579⟩⟩,
    ⟨⟨4123168604160,4398046511104⟩,⟨-6698826277,6698826277⟩⟩,
    ⟨⟨4398046511104,4672924418048⟩,⟨-7472696763,7472696763⟩⟩,
    ⟨⟨4672924418048,4947802324992⟩,⟨-8319033420,8319033420⟩⟩]

private def slab5_3 : List Cell := [
    ⟨⟨4947802324992,5222680231936⟩,⟨-9243854749,9243854749⟩⟩,
    ⟨⟨5222680231936,5497558138880⟩,⟨-10253648131,10253648131⟩⟩,
    ⟨⟨5497558138880,5772436045824⟩,⟨-11355405008,11355405008⟩⟩,
    ⟨⟨5772436045824,6047313952768⟩,⟨-12556658647,12556658647⟩⟩,
    ⟨⟨6047313952768,6322191859712⟩,⟨-13865524674,13865524674⟩⟩,
    ⟨⟨6322191859712,6597069766656⟩,⟨-15290744590,15290744590⟩⟩]

private def cells5 : List Cell :=
    slab5_0 ++ (
    slab5_1 ++ (
    slab5_2 ++ (
    slab5_3)))

private def cuts5 : List ℤ :=
    [-10946476171, 206756826129, 384877709829, 502525454001]

private theorem row5 : Table 5 := by
    refine ⟨cells5, (-269331708699), cuts5, ?_, ?_, ?_, ?_⟩
    · have z0 : valid 5 (-6597069766656) (-3435973836800) slab5_0 = true := by
          decide +kernel
      have z1 : valid 5 (-3435973836800) (-2473901162496) slab5_1 = true := by
          decide +kernel
      have z2 : valid 5 (-2473901162496) (4947802324992) slab5_2 = true := by
          decide +kernel
      have z3 : valid 5 (4947802324992) (6597069766656) slab5_3 = true := by
          decide +kernel
      exact
          join z0 <|
          join z1 <|
          join z2 <|
          z3
    · unfold cuts5
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      refine ⟨by decide +kernel, ?_⟩
      trivial
    all_goals
        rw [Panel.center,scaled,show coefficient 5 0 = 36005799848095650 from rfl,
            show (band 5).μ = 39472198727706 from rfl]
        norm_num [val,cuts5,last]

end

theorem slope (i : Index) (x v : ℝ)
        (hx : x ∈ Icc (prev i 0) (Reference.base i)) (hv : |v-center i| ≤ 0.35) :
        1.1*|v-signal i 0 x| ≤
            |0.04*(v-signal i 0 x) + (fixedGrad v-fixedGrad (signal i 0 x))| := by
    refine slope_of_table source_checked ?_ x v hx hv
    fin_cases i
    · exact row0
    · exact row1
    · exact row2
    · exact row3
    · exact row4
    · exact row5

end

end Witsenhausen.Anchor.Discharge.CoreStart
