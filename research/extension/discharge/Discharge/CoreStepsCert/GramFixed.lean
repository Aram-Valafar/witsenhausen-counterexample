import Discharge.CoreStepsCert.GramBudget

/-! Integer certification of normalized Hermite features on the common lattice. -/

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Gram.Fixed
open Parameters Reference CentralNorm Panel CoreShrinkWitness

noncomputable section
set_option maxHeartbeats 2000000
set_option exponentiation.threshold 1024
set_option maxRecDepth 4096

/-- Signed integer intervals with 130 decimal places. This precision
retains a positive lower endpoint for the density at the last node. -/
def unit : ℤ := 10^130

theorem unit_pos : (0:ℝ) < unit := by norm_num [unit]

structure Band where
    lo : ℤ
    hi : ℤ

namespace Band

def Holds (a : Band) (x : ℝ) : Prop := a.lo ≤ (unit:ℝ)*x ∧ (unit:ℝ)*x ≤ a.hi

def sub (a b : Band) : Band := ⟨a.lo - b.hi, a.hi - b.lo⟩
def neg (a : Band) : Band := ⟨-a.hi,-a.lo⟩
def times (a : Band) (n : ℕ) : Band := ⟨n * a.lo,n * a.hi⟩
def quot (a : Band) (n : ℕ) : Band := ⟨a.lo / n,a.hi / n + 1⟩

def mul (a b : Band) : Band :=
    let ll := a.lo * b.lo
    let lh := a.lo * b.hi
    let hl := a.hi * b.lo
    let hh := a.hi * b.hi
    ⟨min (min ll lh) (min hl hh) / unit,max (max ll lh) (max hl hh) / unit + 1⟩

variable {a b : Band} {x y : ℝ}

theorem Holds.sub (h : a.Holds x) (k : b.Holds y) : (a.sub b).Holds (x-y) := by
    simp only [Holds,Band.sub,Int.cast_sub,mul_sub]
    exact ⟨sub_le_sub h.1 k.2,sub_le_sub h.2 k.1⟩

theorem Holds.neg (h : a.Holds x) : a.neg.Holds (-x) := by
    simpa only [Holds,Band.neg,Int.cast_neg,mul_neg,neg_le_neg_iff] using And.intro h.2 h.1

theorem Holds.times (h : a.Holds x) (n : ℕ) : (a.times n).Holds (n*x) := by
    simp only [Holds,Band.times,Int.cast_mul,Int.cast_natCast,mul_left_comm (unit:ℝ) (n:ℝ)]
    exact ⟨mul_le_mul_of_nonneg_left h.1 (by positivity),
        mul_le_mul_of_nonneg_left h.2 (by positivity)⟩

theorem round (z : ℤ) {d : ℤ} (hd : 0 < d) :
        (↑(z/d) : ℝ)*d ≤ z ∧ (z:ℝ) ≤ ↑(z/d+1)*d := by
    exact_mod_cast And.intro (Int.ediv_mul_le z hd.ne')
        (Int.lt_ediv_add_one_mul_self z hd).le

theorem Holds.quot (h : a.Holds x) {n : ℕ} (hn : 0 < n) : (a.quot n).Holds (x/n) := by
    have hn' : (0:ℤ) < n := by exact_mod_cast hn
    have hn'' : (0:ℝ) < (↑n:ℤ) := by exact_mod_cast hn
    have l := (round a.lo hn').1.trans h.1
    have r := h.2.trans (round a.hi hn').2
    rw [Int.cast_natCast] at l r hn''
    rw [Holds,Band.quot,← mul_div_assoc,le_div_iff₀ hn'',div_le_iff₀ hn'']
    exact ⟨l,r⟩

private theorem product {u v w z : ℝ} (h : u ≤ x ∧ x ≤ v) (k : w ≤ y ∧ y ≤ z) :
        min (min (u*w) (u*z)) (min (v*w) (v*z)) ≤ x*y ∧
        x*y ≤ max (max (u*w) (u*z)) (max (v*w) (v*z)) := by
    have aux (t : ℝ) : min (t*w) (t*z) ≤ t*y ∧ t*y ≤ max (t*w) (t*z) := by
        rcases le_total 0 t with ht|ht
        · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_left k.1 ht),
              (mul_le_mul_of_nonneg_left k.2 ht).trans (le_max_right _ _)⟩
        exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_left k.2 ht),
            (mul_le_mul_of_nonpos_left k.1 ht).trans (le_max_left _ _)⟩
    rcases le_total 0 y with hy|hy
    · exact ⟨(min_le_left _ _).trans ((aux u).1.trans (mul_le_mul_of_nonneg_right h.1 hy)),
          (mul_le_mul_of_nonneg_right h.2 hy).trans ((aux v).2.trans (le_max_right _ _))⟩
    exact ⟨(min_le_right _ _).trans ((aux v).1.trans (mul_le_mul_of_nonpos_right h.2 hy)),
        (mul_le_mul_of_nonpos_right h.1 hy).trans ((aux u).2.trans (le_max_left _ _))⟩

theorem Holds.mul (h : a.Holds x) (k : b.Holds y) : (a.mul b).Holds (x*y) := by
    have hp : 0 < unit := by norm_num [unit]
    have e : (unit:ℝ)*(x*y)*unit = ((unit:ℝ)*x)*(unit*y) := by ring
    rw [Holds,Band.mul]
    apply And.intro <;> apply (mul_le_mul_iff_left₀ unit_pos).mp <;> rw [e]
    · refine (round _ hp).1.trans ?_
      simp only [Int.cast_min,Int.cast_mul]
      exact (product h k).1
    refine le_trans ?_ (round _ hp).2
    simp only [Int.cast_max,Int.cast_mul]
    exact (product h k).2

end Band

open CoreStartBase.Source.Fixed (decay decay_spec)
open CoreStartBase.Source.Fixed.Pi (constant)

/-- Signals and lattice positions use the exact 15-place reference unit. -/
def real (z : ℤ) : ℝ := (z:ℝ) / 10^15

def exact15 (z : ℤ) : Band := ⟨z*10^115,z*10^115⟩

theorem exact15_spec (z : ℤ) : (exact15 z).Holds (real z) := by
    simp only [Band.Holds,exact15,real,unit]
    push_cast
    constructor <;> apply le_of_eq <;> ring

def gaussian (z : ℤ) : Band :=
    let a : ℤ := constant * (10:ℤ)^40
    let t : ℤ := (decay (z.natAbs^2) (2*10^30) * 10^130 / CoreStartBase.Source.Fixed.scale : ℕ)
    Band.mul ⟨a-10^40,a+10^40⟩ ⟨t-1,t+2⟩

theorem gaussian_spec (z : ℤ) : (gaussian z).Holds (phi (real z)) := by
    rw [phi_exp]
    unfold gaussian
    apply Band.Holds.mul
    · have h := abs_le.mp CoreStartBase.Source.Fixed.Pi.density
      simp only [Band.Holds,unit]
      norm_num at h ⊢
      constructor <;> linarith only [h]
    let d := decay (z.natAbs^2) (2*10^30)
    let t := d * 10^130 / CoreStartBase.Source.Fixed.scale
    have a : (t:ℝ)*CoreStartBase.Source.Fixed.scale ≤ (d:ℝ)*10^130 := by
        exact_mod_cast Nat.div_mul_le_self (d*10^130) CoreStartBase.Source.Fixed.scale
    have b : (d:ℝ)*10^130 ≤ ((t:ℝ)+1)*CoreStartBase.Source.Fixed.scale := by
        rw [mul_comm ((t:ℝ)+1)]
        exact_mod_cast (Nat.lt_mul_div_succ (d*10^130)
            CoreStartBase.Source.Fixed.spos).le
    have k : |CoreStartBase.Source.Fixed.value d - Real.exp (-(real z ^ 2 / 2))| ≤ 1e-134 := by
        have e := (decay_spec (z.natAbs^2) (by norm_num : 0 < 2*10^30)).2
        simp only [Nat.cast_pow,Int.cast_natAbs,Int.cast_abs,sq_abs,Nat.cast_mul,
            Nat.cast_ofNat] at e
        rw [real,show ((z:ℝ)/10^15)^2/2 = (z:ℝ)^2/(2*10^30) by ring]
        exact e
    change (Band.mk ((t:ℤ)-1) ((t:ℤ)+2)).Holds _
    simp only [Band.Holds]
    have l : (t:ℝ) ≤ CoreStartBase.Source.Fixed.value d * 10^130 := by
        rw [CoreStartBase.Source.Fixed.value,div_mul_eq_mul_div,
            le_div_iff₀ CoreStartBase.Source.Fixed.sreal]
        exact a
    have r : CoreStartBase.Source.Fixed.value d * 10^130 ≤ (t:ℝ)+1 := by
        rw [CoreStartBase.Source.Fixed.value,div_mul_eq_mul_div,
            div_le_iff₀ CoreStartBase.Source.Fixed.sreal]
        exact b
    rw [abs_le] at k
    push_cast
    rw [unit]
    push_cast
    constructor <;> linarith only [l,r,k]

/-- Start Newton's iteration at a power of two found by binary search.
The two final integer comparisons certify the result independently. -/
def exponent (x : ℕ) : ℕ → ℕ → ℕ
    | 0, a => a
    | n+1, a =>
        let b := a + 2^n
        exponent x n (if 2^(2*b) ≤ x then b else a)

def newton (x : ℕ) : ℕ → ℕ
    | 0 => 2^(exponent x 10 0 + 1)
    | n+1 => let y := newton x n; (y + x/y)/2

def root (n : ℤ) := newton (10^390 / n.toNat) 11

def encloses (n : ℤ) : Bool :=
    decide (root n ^ 2 * n.toNat ≤ 10^390 ∧ 10^390 ≤ (root n + 1)^2 * n.toNat)

theorem root_spec {n : ℤ} (hn : 0 < n) (c : encloses n = true) :
        (root n:ℝ)^2 * n ≤ (unit:ℝ)^3 ∧
        (unit:ℝ)^3 ≤ ((root n:ℝ)+1)^2 * n := by
    have a : (n.toNat:ℝ) = n := by exact_mod_cast Int.toNat_of_nonneg hn.le
    have e : (unit:ℝ)^3 = 10^390 := by norm_num [unit]
    rw [e,← a]
    exact_mod_cast of_decide_eq_true c

def certified (p : Band) : Bool :=
    decide (0 < p.lo) && encloses p.lo && encloses p.hi

def reciprocal (p : Band) : Band := ⟨root p.hi, (root p.lo:ℤ)+1⟩

theorem reciprocal_spec {p : Band} {x : ℝ} (h : p.Holds x) (c : certified p = true) :
        (reciprocal p).Holds (Real.sqrt x)⁻¹ := by
    simp only [certified,Bool.and_eq_true,decide_eq_true_eq] at c
    obtain ⟨⟨hp,hl⟩,hh⟩ := c
    have hp' : (0:ℝ) < p.lo := by exact_mod_cast hp
    have hq : 0 < p.hi := by exact_mod_cast hp'.trans_le (h.1.trans h.2)
    have hx := pos_of_mul_pos_right (hp'.trans_le h.1) unit_pos.le
    have k : ((unit:ℝ) * (Real.sqrt x)⁻¹)^2 * ((unit:ℝ)*x) = (unit:ℝ)^3 := by
        rw [mul_pow,inv_pow,Real.sq_sqrt hx.le]
        field_simp
    have u := hp'.trans_le h.1
    have v := mul_nonneg unit_pos.le (inv_nonneg.mpr (Real.sqrt_nonneg x))
    simp only [Band.Holds,reciprocal,Int.cast_natCast,Int.cast_add,Int.cast_one]
    constructor
    · rw [← sq_le_sq₀ (by positivity) v,← mul_le_mul_iff_left₀ u,k]
      exact (mul_le_mul_of_nonneg_left h.2 (sq_nonneg _)).trans (root_spec hq hh).1
    rw [← sq_le_sq₀ v (by positivity),← mul_le_mul_iff_left₀ u,k]
    exact (root_spec hp hl).2.trans (mul_le_mul_of_nonneg_left h.1 (sq_nonneg _))

open CoreStartBase (atoms table_eq data)
open CoreStartBase.Source.Fixed (T read)
open CoreStart (receiver total_pos)

/-- The same packed pair of readings serves a whole block of observations. -/
structure Table where
    start : ℕ
    mass : ℕ
    first : ℕ
    deriving DecidableEq

def tableOf (p : ℕ) (xs : List CoreStartBase.Source.Fixed.Atom) : Table :=
    let z := CoreStartBase.Source.Fixed.total 800 (8800+p)
    ⟨p,z 0 xs,z 1 xs⟩

open CoreStartBase.Source.Fixed (atomsOf nodesOf bands)

def Table.Valid (t : Table) :=
    ∃ xs, xs = atomsOf (nodesOf bands) ∧ t = tableOf t.start xs

theorem Table.valid {t : Table} (h : t = tableOf t.start atoms) : t.Valid :=
    ⟨atoms,table_eq,h⟩

def sample (t : Table) (k l : ℕ) : Band :=
    let z := if l = 0 then t.mass else t.first
    let m : ℤ := read 800 (8800+t.start) k l z * (10:ℤ)^50
    ⟨m - 5*10^63,m + 5*10^63⟩

def position (k : ℕ) : ℤ := k * 1250000000000

theorem position_eq (k : ℕ) : real (position k) = Sampling.pitch * k := by
    unfold real position Sampling.pitch
    push_cast
    ring

theorem coarsen {z : ℕ} {x : ℝ} (h : |(z:ℝ)/T-x| ≤ 5e-67) :
        (Band.mk (z*10^50-5*10^63) (z*10^50+5*10^63)).Holds x := by
    rw [abs_le,T] at h
    simp only [Band.Holds,unit]
    push_cast at h ⊢
    constructor <;> linarith only [h]

theorem sample_spec {t : Table} (ht : t.Valid) (k : ℕ) (hk : k < 512) :
        let y := real (position (t.start+k))
        (sample t k 0).Holds (fixedTotal false y) ∧
            (sample t k 1).Holds ((60 + receiver y) * fixedTotal false y) := by
    let p := t.start
    obtain ⟨xs,hxs,heq⟩ := ht
    rw [show t = tableOf p xs from heq]
    obtain ⟨a,b⟩ := Sampling.density_sample hxs data (by decide : 384 ≤ 800)
        (8800+p) k hk
    have he : ((↑(8800+p:ℕ):ℝ)+k)/800-11 = real (position (p+k)) := by
        rw [position_eq,Sampling.pitch]
        push_cast
        ring
    rw [Nat.cast_ofNat,he] at a b
    simp only [tableOf,sample,if_true,Nat.one_ne_zero,if_false]
    exact ⟨coarsen a,coarsen b⟩

def edge (y : ℤ) : ℤ := |y - Panel.coefficient 5 0| + 280000000000000

theorem edge_eq (y : ℤ) : real (edge y) = |real y - Panel.center 5| + 0.28 := by
    rw [Panel.center,Panel.scaled,real,real,edge,← sub_div,abs_div]
    push_cast
    rw [abs_of_pos (by norm_num : (0:ℝ) < 10^15)]
    ring

def sharpen (y : ℤ) (p : Band) : Band :=
    ⟨max p.lo ((gaussian (edge y)).quot (10^15)).lo,p.hi⟩

theorem refine_density {p q : Band} {x z : ℝ}
        (h : p.Holds x) (k : q.Holds z) (l : 1e-15*z ≤ x) :
        (Band.mk (max p.lo (q.quot (10^15)).lo) p.hi).Holds x := by
    have t := k.quot (by norm_num : 0 < 10^15)
    rw [Nat.cast_pow,Nat.cast_ofNat,div_eq_inv_mul,
        show ((10:ℝ)^15)⁻¹ = 1e-15 by norm_num] at t
    simp only [Band.Holds,Int.cast_max]
    exact ⟨max_le h.1 (t.1.trans (mul_le_mul_of_nonneg_left l unit_pos.le)),h.2⟩

theorem sharpen_spec {y : ℤ} {p : Band} (h : p.Holds (fixedTotal false (real y))) :
        (sharpen y p).Holds (fixedTotal false (real y)) := by
    apply refine_density h (gaussian_spec (edge y))
    rw [edge_eq]
    apply Sampling.density_lower
    rw [Sampling.Near,sub_self,abs_zero,amplitude]
    exact Finset.sum_nonneg (fun _ _ => abs_nonneg _)

/-- The coarse receiver bound is useful where the numerator and denominator
are both below the absolute precision of the observation ledger. -/
def predict (r n : Band) : Band :=
    let a := n.mul (r.mul r)
    ⟨max (a.lo-60*unit) (-38*unit),min (a.hi-60*unit) (38*unit)⟩

theorem predict_spec {y : ℝ} {r n : Band}
        (hr : r.Holds (Real.sqrt (fixedTotal false y))⁻¹)
        (hn : n.Holds ((60+receiver y)*fixedTotal false y)) :
        (predict r n).Holds (receiver y) := by
    have hx := total_pos y
    have h := hn.mul (hr.mul hr)
    rw [← pow_two,inv_pow,Real.sq_sqrt hx.le,mul_assoc,mul_inv_cancel₀ hx.ne',mul_one] at h
    have q := abs_le.mp (CoreStartBase.Observation.receiver_bound y)
    simp only [Band.Holds,predict,Int.cast_min,Int.cast_max,Int.cast_sub,Int.cast_neg,
        Int.cast_mul,Int.cast_ofNat]
    constructor
    · exact max_le (by linarith only [h.1])
          (by rw [mul_comm]; exact mul_le_mul_of_nonneg_left q.1 unit_pos.le)
    exact le_min (by linarith only [h.2])
        (by rw [mul_comm (38:ℝ)]; exact mul_le_mul_of_nonneg_left q.2 unit_pos.le)

/-- Gaussian times the probabilists' Hermite polynomial. The integer
recurrence shares subexpressions across adjacent orders. -/
def wave (z : ℤ) : ℕ → Band
    | 0 => gaussian z
    | 1 => (exact15 z).mul (gaussian z)
    | n+2 => ((exact15 z).mul (wave z (n+1))).sub ((wave z n).times (n+1))

theorem wave_spec {y x : ℝ} {z : ℤ} (h : real z = y-x) (n : ℕ) :
        (wave z n).Holds (hermite y n x) := by
    have q := exact15_spec z
    have r := gaussian_spec z
    rw [h] at q r
    induction n using Nat.twoStepInduction with
    | zero => exact r
    | one => exact q.mul r
    | more n a b =>
        have e := (q.mul b).sub (a.times (n+1))
        rw [Nat.cast_add,Nat.cast_one] at e
        exact e

def rateAt (y x : ℤ) (g : Band) (n : ℕ) : Band :=
    let z := y-x
    ((wave z n).times (n+1)).sub ((g.sub (exact15 x)).mul (wave z (n+1)))

theorem real_sub (y x : ℤ) : real (y-x) = real y - real x := by
    rw [real,Int.cast_sub,sub_div,real,real]

theorem rateAt_spec (y x : ℤ) {g : Band} (h : g.Holds (receiver (real y))) (n : ℕ) :
        (rateAt y x g n).Holds (rate (real y) (receiver (real y)) n (real x)) := by
    have w := wave_spec (real_sub y x)
    have e := ((w n).times (n+1)).sub ((h.sub (exact15_spec x)).mul (w (n+1)))
    rw [Nat.cast_add,Nat.cast_one,← neg_sub (real x),neg_mul,sub_neg_eq_add] at e
    exact e

def sign (l : Bool) (z : ℤ) : ℤ := if l then -z else z
def reflect (l : Bool) (a : Band) : Band := if l then a.neg else a

theorem sign_eq (l : Bool) (z : ℤ) : real (sign l z) = orient l (real z) := by
    cases l <;> simp [real,orient,sign,neg_div]

theorem reflect_spec {a : Band} {x : ℝ} (h : a.Holds x) (l : Bool) :
        (reflect l a).Holds (orient l x) := by
    cases l
    · exact h
    exact h.neg

def panelAt (y : ℤ) (g : Band) (l : Bool) (i : Index) (n : ℕ) : Band :=
    let v := rateAt (sign l y) (Panel.coefficient i 0) (reflect l g) n
    (reflect l v).quot n.factorial

theorem panelAt_spec (y : ℤ) {g : Band} (h : g.Holds (receiver (real y)))
        (l : Bool) (i : Index) (n : Fin 8) :
        (panelAt y g l i n.val).Holds (family (face l i n) (real y)) := by
    have eq : orient l (receiver (real y)) = receiver (real (sign l y)) := by
        rw [sign_eq]
        have u := congrArg (orient l) (Bayes.reflect l (real y))
        cases l
        · rfl
        simpa [orient] using u.symm
    have a := reflect_spec h l
    rw [eq] at a
    have k := (reflect_spec (rateAt_spec _ (Panel.coefficient i 0) a n.val) l).quot
        (Nat.factorial_pos n.val)
    rw [sign_eq,show real (Panel.coefficient i 0) = Panel.center i by
        rw [Panel.center,Panel.scaled,real]] at k
    exact k

open ReferenceEnergy (actionInt action_eq)

def termAt (y : ℤ) (g : Band) (l : Bool) (x : ℤ) : Band :=
    ((exact15 (sign l x)).sub g).mul (gaussian (y-sign l x))

theorem termAt_spec (y : ℤ) {g : Band} (h : g.Holds (receiver (real y)))
        (l : Bool) (x : ℤ) :
        (termAt y g l x).Holds (Panel.row (real y) (receiver (real y)) l (real x)) := by
    have t := ((exact15_spec (sign l x)).sub h).mul (gaussian_spec (y-sign l x))
    rw [real_sub,sign_eq] at t
    exact t

def seamAt (y : ℤ) (g : Band) (l : Bool) (j : Fin 5) : Band :=
    (termAt y g l (actionInt j.castSucc true)).sub (termAt y g l (actionInt j.succ false))

theorem seamAt_spec (y : ℤ) {g : Band} (h : g.Holds (receiver (real y)))
        (l : Bool) (j : Fin 5) :
        (seamAt y g l j).Holds (family (cut l j) (real y)) := by
    have left : Envelope.Baseline.before j = real (actionInt j.castSucc true) :=
        action_eq j.castSucc true
    have right : Envelope.Baseline.after j = real (actionInt j.succ false) :=
        action_eq j.succ false
    rw [cut,family,Bayes.seam,left,right]
    exact (termAt_spec y h l (actionInt _ true)).sub (termAt_spec y h l (actionInt _ false))

abbrev Col := Fin 53

def slot (l : Bool) (a : Col) : Slot :=
    if h : a.val < 48 then face l ⟨a.val/8,by omega⟩ ⟨a.val%8,by omega⟩
    else cut l ⟨a.val-48,by omega⟩

def index : Slot → Col
    | (_,.inl (i,n)) => ⟨i.val*8+n.val,by omega⟩
    | (_,.inr j) => ⟨48+j.val, by omega⟩

theorem slot_index (a : Slot) : slot a.1 (index a) = a := by
    rcases a with ⟨l,⟨i,n⟩|j⟩
    · simp only [index,slot,dif_pos (show i.val*8+n.val < 48 by omega),face]
      congr 4 <;> omega
    simp only [index,slot,dif_neg (show ¬48+j.val < 48 by omega),cut]
    congr 3
    omega

theorem slot_flip (l : Bool) (a : Col) : flip (slot l a) = slot (!l) a := by
    unfold slot
    split <;> rfl

def featureAt (y : ℤ) (g : Band) (l : Bool) (a : Col) : Band :=
    if h : a.val < 48 then panelAt y g l ⟨a.val/8,by omega⟩ (a.val%8)
    else seamAt y g l ⟨a.val-48,by omega⟩

theorem featureAt_spec (y : ℤ) {g : Band} (h : g.Holds (receiver (real y)))
        (l : Bool) (a : Col) :
        (featureAt y g l a).Holds (family (slot l a) (real y)) := by
    unfold featureAt slot
    split
    · exact panelAt_spec y h l ⟨a.val/8,by omega⟩ ⟨a.val%8,by omega⟩
    exact seamAt_spec y h l ⟨a.val-48,by omega⟩

/-- The exponent list is indexed directly in the interpreter. Its link to
the witness's matrix encoding is checked pointwise by the kernel. -/
def power (a : Col) : ℕ :=
    [1,5,9,12,15,18,22,25, 1,5,8,12,15,18,22,25, 3,7,10,13,17,20,23,26,
        6,9,13,16,19,22,26,29, 10,14,17,20,23,27,30,33, 17,20,23,26,30,33,36,39,
        1,2,5,9,16].getD a.val 0

open private expVec from Discharge.CoreShrinkWitness in
theorem power_eq : ∀ a : Col, expVec a = -(power a:ℤ) := by decide +kernel

def factor (a : Col) : ℕ := 2^power a

theorem factor_pos (a : Col) : 0 < factor a := by
    exact pow_pos (by decide : 0 < (2:ℕ)) _

def normalized (l : Bool) (a : Col) (y : ℝ) :=
    family (slot l a) y * (Real.sqrt (fixedTotal false y))⁻¹ / factor a

def evaluate (t : Table) (k : ℕ) (l : Bool) (a : Col) : Band :=
    let y := position (t.start+k)
    let r := reciprocal (sharpen y (sample t k 0))
    let g := predict r (sample t k 1)
    ((featureAt y g l a).mul r).quot (factor a)

theorem evaluate_spec {t : Table} (ht : t.Valid) {k : ℕ} (hk : k < 512)
        (hp : certified (sharpen (position (t.start+k)) (sample t k 0)) = true) (l : Bool)
        (a : Col) :
        (evaluate t k l a).Holds (normalized l a (Sampling.pitch * (↑(t.start+k:ℕ)))) := by
    rw [← position_eq]
    obtain ⟨hd,hn⟩ := sample_spec ht k hk
    have r := reciprocal_spec (sharpen_spec (y := position (t.start+k)) hd) hp
    have w := featureAt_spec (position (t.start+k)) (predict_spec r hn) l a
    exact (w.mul r).quot (factor_pos a)

/-- A lane is the fixed-point value shifted by one, so the entire
outer product can be computed by unsigned integer multiplication. -/
def W : ℕ := 10^21

def code (b : Band) : ℕ := (b.lo + unit).toNat / 10^109

def fits (b : Band) : Bool :=
    decide (-unit ≤ b.lo ∧ b.hi ≤ unit ∧ b.hi ≤ b.lo + 10^109)

def decode (v : ℕ) : ℝ := (v:ℝ)/W - 1

theorem code_spec {b : Band} {x : ℝ} (h : b.Holds x) (hb : fits b = true) :
        code b ≤ 2*W ∧ |x| ≤ 1 ∧ |decode (code b) - x| ≤ 2e-21 := by
    obtain ⟨hl,hu,he⟩ := of_decide_eq_true hb
    have e : ((b.lo + unit).toNat:ℝ) = (b.lo:ℝ) + unit := by
        exact_mod_cast Int.toNat_of_nonneg (show 0 ≤ b.lo + unit by omega)
    have a : (code b:ℝ)*10^109 ≤ (b.lo:ℝ) + unit := by
        rw [← e]
        exact_mod_cast Nat.div_mul_le_self (b.lo+unit).toNat (10^109)
    have c : (b.lo:ℝ) + unit ≤ 10^109 * ((code b:ℝ)+1) := by
        rw [← e]
        exact_mod_cast (Nat.lt_mul_div_succ (b.lo+unit).toNat (by norm_num : 0 < 10^109)).le
    have j : (-(unit:ℝ) ≤ b.lo ∧ (b.hi:ℝ) ≤ unit ∧ (b.hi:ℝ) ≤ (b.lo:ℝ) + 10^109) := by
        exact_mod_cast And.intro hl (And.intro hu he)
    unfold Band.Holds at h
    have d : (code b:ℝ) ≤ 2*W := by
        rw [show (W:ℝ) = 10^21 by norm_num [W]]
        norm_num [unit] at a j h
        linarith only [a,j,h]
    refine ⟨by exact_mod_cast d,?_,?_⟩
    · norm_num [unit,abs_le] at h j ⊢
      constructor <;> linarith only [j,h]
    rw [abs_le,decode]
    norm_num [unit,W] at a c j h ⊢
    constructor <;> linarith only [j,h,a,c]

def checkCols (f : Col → Bool) : ℕ → Bool
    | 0 => true
    | n+1 => f (Fin.ofNat 53 n) && checkCols f n

def checkNode (t : Table) (k : ℕ) : Bool :=
    certified (sharpen (position (t.start+k)) (sample t k 0)) &&
        checkCols (fun i => fits (evaluate t k false i) && fits (evaluate t k true i)) 53

theorem checkCols_spec {f : Col → Bool} {n : ℕ} (h : checkCols f n = true)
        (i : Col) (hi : i.val < n) : f i = true := by
    induction n with
    | zero => omega
    | succ n ih =>
        rw [checkCols,Bool.and_eq_true] at h
        rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with h'|h'
        · exact ih h.2 h'
        have e : Fin.ofNat 53 n = i := by
            ext
            change n%53 = i.val
            rw [← h',Nat.mod_eq_of_lt i.isLt]
        exact e ▸ h.1

def lane (t : Table) (k : ℕ) (l : Bool) (i : ℕ) : ℕ :=
    code (evaluate t k l (Fin.ofNat 53 i))

theorem lane_spec {t : Table} (ht : t.Valid) {k : ℕ} (hk : k < 512) (hc : checkNode t k = true)
        (l : Bool) (i : Col) :
        lane t k l i.val ≤ 2*W ∧ |normalized l i (Sampling.pitch * ↑(t.start+k:ℕ))| ≤ 1 ∧
        |decode (lane t k l i.val) - normalized l i (Sampling.pitch * ↑(t.start+k:ℕ))| ≤ 2e-21 := by
    rw [checkNode,Bool.and_eq_true] at hc
    have g := checkCols_spec hc.2 i i.isLt
    rw [Bool.and_eq_true] at g
    have e : Fin.ofNat 53 i.val = i := by
        ext
        exact Nat.mod_eq_of_lt i.isLt
    simp only [lane,e]
    exact code_spec (evaluate_spec ht hk hc.1 l i) (by cases l; exact g.1; exact g.2)

/-- A single integer represents a vector or a matrix. In a matrix the
row is the slow digit and the column is the fast digit. -/
def pack (b : ℕ) (f : ℕ → ℕ) : ℕ → ℕ
    | 0 => 0
    | n+1 => pack b f n + (f n <<< (b*n))

def digit (b z i : ℕ) := (z >>> (b*i)) % 2^b

def vector (f : ℕ → ℕ) := pack 160 f 53
def matrix (f : ℕ → ℕ → ℕ) := pack (160*53) (fun i => vector (f i)) 53
def outer (f g : ℕ → ℕ) := pack (160*53) f 53 * vector g

structure Packet where
    mass : ℕ
    sum : ℕ
    same : ℕ
    cross : ℕ

def Packet.plus (a b : Packet) : Packet :=
    ⟨a.mass+b.mass,a.sum+b.sum,a.same+b.same,a.cross+b.cross⟩

def multiplicity (k : ℕ) : ℕ := if k = 0 then 1 else 2

def packet (t : Table) (k : ℕ) : Packet :=
    let u := lane t k false
    let v := lane t k true
    let w := multiplicity (t.start+k)
    ⟨2*w,w*(vector u + vector v),w*(outer u u + outer v v),w*(outer u v + outer v u)⟩

def block (t : Table) (p : ℕ) : ℕ → Packet
    | 0 => ⟨0,0,0,0⟩
    | n+1 => (block t p n).plus (packet t (p+n))

def good (t : Table) (p : ℕ) : ℕ → Bool
    | 0 => true
    | n+1 => checkNode t (p+n) && good t p n

def Packet.agrees (a b : Packet) : Bool :=
    Nat.beq a.mass b.mass && Nat.beq a.sum b.sum &&
        Nat.beq a.same b.same && Nat.beq a.cross b.cross

theorem pack_expand (b n : ℕ) (f : ℕ → ℕ) :
        pack b f n = ∑ i ∈ Finset.range n, f i * (2^b)^i := by
    induction n with
    | zero => simp [pack]
    | succ n ih => rw [pack,ih,Finset.sum_range_succ,Nat.shiftLeft_eq,pow_mul]

theorem pack_head (b n : ℕ) (f : ℕ → ℕ) :
        pack b f (n+1) = f 0 + 2^b * pack b (fun i => f (i+1)) n := by
    rw [pack_expand,pack_expand,Finset.sum_range_succ',pow_zero,mul_one,add_comm,
        Finset.mul_sum]
    apply congrArg (f 0 + ·)
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [pow_succ,mul_comm (2^b),mul_assoc]

theorem pack_lt {n b : ℕ} {f : ℕ → ℕ} (h : ∀ i < n, f i < 2^b) :
        pack b f n < 2^(b*n) := by
    induction n with
    | zero => simp [pack]
    | succ n ih =>
        have t := ih fun i hi => h i (by omega)
        rw [pack,Nat.shiftLeft_eq,Nat.mul_succ,pow_add,mul_comm (2^(b*n))]
        exact (Nat.add_lt_add_right t _).trans_le (by
            rw [add_comm,← Nat.succ_mul]
            exact Nat.mul_le_mul_right _ (h n (by omega)))

theorem digit_pack {n i b : ℕ} {f : ℕ → ℕ} (h : ∀ j < n, f j < 2^b) (hi : i < n) :
        digit b (pack b f n) i = f i := by
    unfold digit
    rw [Nat.shiftRight_eq_div_pow,pow_mul]
    induction i generalizing n f with
    | zero =>
        cases n with
        | zero => omega
        | succ n =>
            rw [pow_zero,Nat.div_one,pack_head,Nat.add_mul_mod_self_left,
                Nat.mod_eq_of_lt (h _ hi)]
    | succ i ih =>
        cases n with
        | zero => omega
        | succ n =>
            rw [pow_succ',← Nat.div_div_eq_div_mul,pack_head,
                Nat.add_mul_div_left _ _ (by positivity),Nat.div_eq_of_lt (h 0 (by omega)),
                zero_add]
            exact ih (f := fun j => f (j+1)) (fun j hj => h _ (by omega)) (by omega)

theorem pack_add (b n : ℕ) (f g : ℕ → ℕ) :
        pack b (fun i => f i + g i) n = pack b f n + pack b g n := by
    simp only [pack_expand,add_mul,Finset.sum_add_distrib]

theorem pack_mul (b n z : ℕ) (f : ℕ → ℕ) :
        pack b (fun i => z*f i) n = z * pack b f n := by
    simp only [pack_expand,mul_assoc,Finset.mul_sum]

theorem outer_eq (f g : ℕ → ℕ) :
        matrix (fun i j => f i*g j) = outer f g := by
    simp only [matrix,vector,pack_mul,outer]
    rw [pack_expand,pack_expand (160*53),Finset.sum_mul]
    exact Finset.sum_congr rfl fun _ _ => mul_right_comm _ _ _

def entry (z : ℕ) (i j : Col) := digit 160 (digit (160*53) z i.val) j.val

theorem entry_matrix {f : ℕ → ℕ → ℕ} (h : ∀ i j : Col, f i.val j.val < 2^160)
        (i j : Col) : entry (matrix f) i j = f i.val j.val := by
    have v (a : ℕ) (ha : a < 53) : vector (f a) < 2^(160*53) :=
        pack_lt (fun b hb => h ⟨a,ha⟩ ⟨b,hb⟩)
    rw [entry,matrix,digit_pack v i.isLt]
    exact digit_pack (fun b hb => h i ⟨b,hb⟩) j.isLt

/-- The packed representation is linear without any digit bounds.
Digit bounds are needed only at the end, when the ledger is read. -/
structure Ledger where
    mass : ℕ
    sum : ℕ → ℕ
    gram : Bool → ℕ → ℕ → ℕ

def Ledger.encode (a : Ledger) : Packet :=
    ⟨a.mass,vector a.sum,matrix (a.gram false),matrix (a.gram true)⟩

def Ledger.plus (a b : Ledger) : Ledger :=
    ⟨a.mass+b.mass,fun i => a.sum i + b.sum i,
        fun l i j => a.gram l i j + b.gram l i j⟩

theorem Ledger.encode_plus (a b : Ledger) :
        (a.plus b).encode = a.encode.plus b.encode := by
    simp only [Ledger.encode,Packet.plus,Ledger.plus,matrix,vector,pack_add]

def measure (w : ℕ) (u v : ℕ → ℕ) : Ledger :=
    ⟨2*w,fun i => w*(u i+v i),fun l i j =>
        w*(u i*(if l then v j else u j) + v i*(if l then u j else v j))⟩

theorem matrix_expand (w : ℕ) (u v x y : ℕ → ℕ) :
        matrix (fun i j => w*(u i*x j + v i*y j)) = w*(outer u x + outer v y) := by
    rw [← outer_eq,← outer_eq]
    simp only [matrix,vector,pack_mul,pack_add]

theorem measure_encode (t : Table) (k : ℕ) :
        (measure (multiplicity (t.start+k)) (lane t k false) (lane t k true)).encode =
            packet t k := by
    simp only [measure,Ledger.encode,packet,Bool.false_eq_true,if_true,if_false,
        matrix_expand,vector,pack_mul,pack_add]

theorem Packet.eq_of_agrees {a b : Packet} (h : a.agrees b = true) : a = b := by
    cases a
    cases b
    simp only [agrees,Bool.and_eq_true,Nat.beq_eq] at h
    obtain ⟨⟨⟨rfl,rfl⟩,rfl⟩,rfl⟩ := h
    rfl

def Ledger.centered (d : Ledger) (l : Bool) (i j : Col) : ℝ :=
    (d.gram l i.val j.val:ℝ) / (W:ℝ)^2 -
        ((d.sum i.val:ℝ)+d.sum j.val) / W + d.mass

theorem Ledger.centered_plus (a b : Ledger) (l : Bool) (i j : Col) :
        (a.plus b).centered l i j = a.centered l i j + b.centered l i j := by
    simp only [Ledger.centered,Ledger.plus,Nat.cast_add]
    ring

def pairValue (x : Bool → ℕ → ℝ) (l : Bool) (i j : Col) :=
    x false i.val * x l j.val + x true i.val * x (!l) j.val

theorem centered_measure (w : ℕ) (f : Bool → ℕ → ℕ) (l : Bool) (i j : Col) :
        (measure w (f false) (f true)).centered l i j =
            w * pairValue (fun a b => decode (f a b)) l i j := by
    cases l <;> simp only [measure,Ledger.centered,pairValue,decode,if_true,
        Bool.false_eq_true,if_false,Bool.not_true,Bool.not_false,Nat.cast_add,Nat.cast_mul,
        Nat.cast_ofNat] <;> ring

/-- A scan records a contiguous interval of certified nodes. Adjacent
intervals can be joined by checking a fixed number of integer additions. -/
inductive Scan : ℕ → ℕ → Packet → Prop
    | start (p : ℕ) : Scan p 0 ⟨0,0,0,0⟩
    | step {t : Table} {p n : ℕ} {u v : Packet} (ht : t.Valid)
        (a : Scan t.start p u) (h : p+n ≤ 512)
        (check : (good t p n && (u.plus (block t p n)).agrees v) = true) :
        Scan t.start (p+n) v
    | join {p n m : ℕ} {u v w : Packet}
        (a : Scan p n u) (b : Scan (p+n) m v) (eq : (u.plus v).agrees w = true) :
        Scan p (n+m) w

/- Candidate generation is outside the proof. Evaluate the recurrence
once per band and store numeric literals directly in the environment.
Each shard checks the table, all enclosures, and every packed product. -/
private def taps (y : ℤ) (g r : Band) (l : Bool) : Array ℕ := Id.run do
    let mut a := #[]
    for b in [:6] do
        let c := Panel.coefficient (Fin.ofNat 6 b) 0
        let z := sign l y - c
        let d := (reflect l g).sub (exact15 c)
        let mut u := gaussian z
        let mut v := (exact15 z).mul u
        for n in [:8] do
            let t := u.times (n+1)
            let f := (reflect l (t.sub (d.mul v))).quot n.factorial
            a := a.push (code ((f.mul r).quot (factor (Fin.ofNat 53 a.size))))
            let w := ((exact15 z).mul v).sub t
            u := v
            v := w
    for j in [:5] do
        let h := seamAt y g l (Fin.ofNat 5 j)
        a := a.push (code ((h.mul r).quot (factor (Fin.ofNat 53 a.size))))
    return a

private def candidate (t : Table) (k : ℕ) : Packet := Id.run do
    let y := position (t.start+k)
    let r := reciprocal (sharpen y (sample t k 0))
    let g := predict r (sample t k 1)
    let a := taps y g r false
    let b := taps y g r true
    let u := fun i : ℕ => a[i]!
    let h := fun i : ℕ => b[i]!
    let w := multiplicity (t.start+k)
    return ⟨2*w,w*(vector u + vector h),w*(outer u u + outer h h),w*(outer u h + outer h u)⟩

open Lean Elab Command in
def emit (start count size : ℕ) : CommandElabM Unit := do
    unless 0 < count ∧ count ≤ 512 ∧ 0 < size do
        throwError "invalid Gram block size"
    let save := fun (name ty : Name) (value : Expr) => do
        let id := (← getCurrNamespace) ++ name
        liftCoreM <| addDecl (.defnDecl {
            name := id
            levelParams := []
            type := mkConst ty
            value := value
            hints := .regular 1
            safety := .safe })
        pure (mkIdent id)
    let storePacket := fun (name : Name) (a : Packet) =>
        save name ``Packet (mkApp4 (mkConst ``Packet.mk) (mkNatLit a.mass)
            (mkNatLit a.sum) (mkNatLit a.same) (mkNatLit a.cross))
    let t := tableOf start (atomsOf (nodesOf bands))
    let tab ← save `observations ``Table (mkApp3 (mkConst ``Table.mk) (mkNatLit t.start)
        (mkNatLit t.mass) (mkNatLit t.first))
    let valid := mkIdent `observations_valid
    elabCommand (← `(theorem $valid : Table.Valid $tab := by
        apply Table.valid
        decide +kernel))
    let mut acc : Packet := ⟨0,0,0,0⟩
    let init := mkIdent `checked0
    elabCommand (← `(theorem $init : Scan $(quote start) 0 ⟨0,0,0,0⟩ :=
        Scan.start $(quote start)))
    let mut prev := init
    for j in [:((count+size-1)/size)] do
        let p := j*size
        let n := min size (count-p)
        let mut a : Packet := ⟨0,0,0,0⟩
        for k in [p:p+n] do
            a := a.plus (candidate t k)
        acc := acc.plus a
        let total ← storePacket (.mkSimple s!"sum{p+n}") acc
        let h := mkIdent (.mkSimple s!"checked{p+n}")
        elabCommand (← `(theorem $h : Scan $(quote start) $(quote (p+n)) $total := by
            exact Scan.step (p := $(quote p)) (n := $(quote n)) $valid $prev
                (by decide) (by decide +kernel)))
        prev := h
    let out := mkIdent (.mkSimple s!"sum{count}")
    let cert := mkIdent `checked
    elabCommand (← `(theorem $cert : Scan $(quote start) $(quote count) $out := $prev))

def node (l : Bool) (i j : Col) (k : ℕ) : ℝ :=
    let y := Sampling.pitch * k
    multiplicity k * (normalized false i y * normalized l j y +
        normalized true i y * normalized (!l) j y)

def interval (p n : ℕ) (l : Bool) (i j : Col) :=
    ∑ k ∈ Finset.range n, node l i j (p+k)

structure Correct (p n : ℕ) (d : Ledger) : Prop where
    first : ∀ i : Col, d.sum i.val ≤ n * (8*W)
    second : ∀ l (i j : Col), d.gram l i.val j.val ≤ n * (16*W^2)
    error : ∀ l i j, |d.centered l i j - interval p n l i j| ≤ n * (16e-21:ℝ)

theorem Correct.join {p n m : ℕ} {a b : Ledger}
        (h : Correct p n a) (k : Correct (p+n) m b) : Correct p (n+m) (a.plus b) := by
    constructor
    · intro i
      rw [add_mul]
      exact Nat.add_le_add (h.first i) (k.first i)
    · intro l i j
      rw [add_mul]
      exact Nat.add_le_add (h.second l i j) (k.second l i j)
    intro l i j
    have e : interval p (n+m) l i j = interval p n l i j + interval (p+n) m l i j := by
        simp only [interval,Finset.sum_range_add,add_assoc]
    rw [Ledger.centered_plus,e,add_sub_add_comm,Nat.cast_add,add_mul]
    exact (abs_add_le _ _).trans (add_le_add (h.error l i j) (k.error l i j))

theorem product_error {a b : ℕ} {x y : ℝ} (ha : a ≤ 2*W)
        (hx : |decode a - x| ≤ 2e-21) (hy : |decode b - y| ≤ 2e-21) (h : |y| ≤ 1) :
        |decode a * decode b - x*y| ≤ 4e-21 := by
    have t : (a:ℝ) ≤ 2*W := by exact_mod_cast ha
    have u : |decode a| ≤ 1 := by
        have k : 0 < (W:ℝ) := by norm_num [W]
        rw [decode,abs_le]
        constructor
        · linarith only [div_nonneg (Nat.cast_nonneg (α := ℝ) a) k.le]
        linarith only [(div_le_iff₀ k).mpr t]
    rw [show decode a * decode b - x*y = decode a * (decode b - y) + (decode a - x)*y
        by ring]
    apply (abs_add_le _ _).trans
    rw [abs_mul,abs_mul]
    exact (add_le_add (mul_le_mul u hy (abs_nonneg _) zero_le_one)
        (mul_le_mul hx h (abs_nonneg _) (by norm_num))).trans (by norm_num)

theorem step_correct {t : Table} (ht : t.Valid) {k : ℕ} (hk : k < 512)
        (hc : checkNode t k = true) :
        Correct (t.start+k) 1
            (measure (multiplicity (t.start+k)) (lane t k false) (lane t k true)) := by
    have h := lane_spec ht hk hc
    have hw : multiplicity (t.start+k) ≤ 2 := by unfold multiplicity; split <;> decide
    constructor
    · intro i
      exact (Nat.mul_le_mul hw (Nat.add_le_add (h false i).1 (h true i).1)).trans
          (by norm_num [W])
    · intro l i j
      have q (a b : Bool) := Nat.mul_le_mul (h a i).1 (h b j).1
      cases l
      · exact (Nat.mul_le_mul hw (Nat.add_le_add (q false false) (q true true))).trans
            (by norm_num [W])
      exact (Nat.mul_le_mul hw (Nat.add_le_add (q false true) (q true false))).trans
          (by norm_num [W])
    intro l i j
    have q (a b : Bool) := product_error (h a i).1 (h a i).2.2 (h b j).2.2 (h b j).2.1
    simp only [centered_measure,interval,Finset.sum_range_one,add_zero,node,pairValue,
        ← mul_sub,add_sub_add_comm,abs_mul,Nat.abs_cast,Nat.cast_one,one_mul]
    refine (mul_le_mul (show (multiplicity (t.start+k):ℝ) ≤ 2 by exact_mod_cast hw)
        ((abs_add_le _ _).trans (add_le_add (q false l) (q true (!l))))
        (abs_nonneg _) (by norm_num)).trans ?_
    norm_num

theorem block_correct {t : Table} (ht : t.Valid) (p n : ℕ) (h : p+n ≤ 512)
        (g : good t p n = true) :
        ∃ d : Ledger, d.encode = block t p n ∧ Correct (t.start+p) n d := by
    induction n with
    | zero =>
        let d : Ledger := ⟨0,fun _ => 0,fun _ _ _ => 0⟩
        refine ⟨d,?_,?_⟩
        · simp only [d,Ledger.encode,matrix,vector,pack_expand,block,zero_mul,
              Finset.sum_const_zero]
        constructor <;> intros <;> simp [d,Ledger.centered,interval]
    | succ n ih =>
        rw [good,Bool.and_eq_true] at g
        obtain ⟨d,hd,c⟩ := ih (by omega) g.2
        have hc := step_correct ht (by omega : p+n < 512) g.1
        rw [← add_assoc] at hc
        refine ⟨_,?_,c.join hc⟩
        rw [Ledger.encode_plus,add_assoc t.start,measure_encode,hd,block]

theorem Scan.correct {p n : ℕ} {v : Packet} (h : Scan p n v) :
        ∃ d : Ledger, d.encode = v ∧ Correct p n d := by
    induction h with
    | start p =>
        let d : Ledger := ⟨0,fun _ => 0,fun _ _ _ => 0⟩
        refine ⟨d,?_,?_⟩
        · simp only [d,Ledger.encode,matrix,vector,pack_expand,zero_mul,Finset.sum_const_zero]
        constructor <;> intros <;> simp [d,Ledger.centered,interval]
    | step ht _ h k ih =>
        rw [Bool.and_eq_true] at k
        obtain ⟨a,ha,x⟩ := ih
        obtain ⟨b,hb,y⟩ := block_correct ht _ _ h k.1
        refine ⟨_,?_,x.join y⟩
        rw [Ledger.encode_plus,ha,hb,Packet.eq_of_agrees k.2]
    | join _ _ he i j =>
        obtain ⟨a,ha,h⟩ := i
        obtain ⟨b,hb,k⟩ := j
        refine ⟨a.plus b,?_,h.join k⟩
        rw [Ledger.encode_plus,ha,hb,Packet.eq_of_agrees he]

def Packet.cell (v : Packet) (l : Bool) (i j : Col) : ℤ :=
    let z := entry (if l then v.cross else v.same) i j
    let a := digit 160 v.sum i.val
    let b := digit 160 v.sum j.val
    (z:ℤ) - (a+b:ℕ) * (W:ℤ) + v.mass * (W:ℤ)^2

theorem Scan.approx {v : Packet} (h : Scan 0 44801 v) (l : Bool) (i j : Col) :
        |(v.cell l i j:ℝ) / (W:ℝ)^2 - interval 0 44801 l i j| ≤ 44801 * (16e-21:ℝ) := by
    obtain ⟨d,rfl,k⟩ := h.correct
    have hs : ∀ a < 53, d.sum a < 2^160 := fun a ha =>
        (k.first ⟨a,ha⟩).trans_lt (by decide +kernel)
    have hg (r : Bool) : ∀ a b : Col, d.gram r a.val b.val < 2^160 := fun a b =>
        (k.second r a b).trans_lt (by decide +kernel)
    have he : (d.encode.cell l i j : ℝ) / (W:ℝ)^2 = d.centered l i j := by
        have w : (0:ℝ) < W := by norm_num [W]
        cases l <;> simp only [Packet.cell,Ledger.encode,if_true,Bool.false_eq_true,
            if_false,entry_matrix (hg _),vector,digit_pack hs i.isLt,digit_pack hs j.isLt,
            Ledger.centered] <;> push_cast <;> field_simp
    rw [he]
    simpa only [Nat.cast_ofNat] using k.error l i j

def scales (i j : Col) : ℝ := (factor i:ℝ)*factor j

theorem scales_one (i j : Col) : 1 ≤ scales i j := by
    unfold scales
    exact_mod_cast (show 1 ≤ factor i*factor j from
        Nat.mul_pos (factor_pos i) (factor_pos j))

theorem normalized_mul (a b : Bool) (i j : Col) (y : ℝ) :
        normalized a i y * normalized b j y =
            kernel family (slot a i) (slot b j) y / scales i j := by
    have h := total_pos y
    rw [normalized,normalized,div_mul_div_comm,scales,kernel,mul_mul_mul_comm,
        ← pow_two,inv_pow,Real.sq_sqrt h.le,← div_eq_mul_inv]

theorem interval_eq (l : Bool) (i j : Col) :
        interval 0 44801 l i j =
            1600 * Sampling.sampleSum (slot false i) (slot l j) / scales i j := by
    have e := kernel_flip (slot false i) (slot l j) 0
    rw [neg_zero,slot_flip,slot_flip,Bool.not_false] at e
    rw [interval,Finset.sum_range_succ',← Fin.sum_univ_eq_sum_range]
    simp only [node,zero_add,multiplicity,Nat.succ_ne_zero,if_false,if_true,normalized_mul,
        Nat.cast_one,Nat.cast_ofNat,Nat.cast_add,Nat.cast_zero,mul_zero,e,one_mul,
        Sampling.sampleSum,slot_flip,Bool.not_false,← add_div,← mul_div_assoc,
        ← Finset.sum_div,← Finset.mul_sum,Sampling.pitch]
    ring

open private geFwd goFwd pget from Discharge.CoreShrinkWitness in
def target (l : Bool) (i j : Col) : ℤ :=
    if l then pget geFwd i j - pget goFwd i j
    else pget geFwd i j + pget goFwd i j

open private ofSlot toSlot ofSlot_toSlot dScale K G0_t G1_t Ge_t Go_t matPack Q14
    geFwd goFwd pget from Discharge.CoreShrinkWitness in
theorem model_eq (l : Bool) (i j : Col) :
        s.model.gram (feature (slot false i)) (feature (slot l j)) =
            (target l i j:ℝ) / (2*10^14) * scales i j := by
    have fe (L : Bool) (a : Col) : feature (slot L a) = (L,toSlot a) := by
        unfold slot toSlot
        split <;> rfl
    have se (a : Col) : dScale a = (factor a:ℝ)⁻¹ := by
        rw [dScale,power_eq,zpow_neg,zpow_natCast,factor,Nat.cast_pow,Nat.cast_ofNat]
    rw [fe,fe]
    change K.gram (false,toSlot i) (l,toSlot j) = _
    simp only [K,ofSlot_toSlot,se,← mul_inv,div_inv_eq_mul,scales]
    apply congrArg (· * ((factor i:ℝ)*factor j))
    cases l <;> simp only [G0_t,G1_t,Matrix.smul_apply,Matrix.add_apply,Matrix.sub_apply,
        Ge_t,Go_t,matPack,Matrix.of_apply,target,Q14,Int.cast_pow,Int.cast_ofNat,Int.cast_add,
        Int.cast_sub,smul_eq_mul,Bool.false_eq_true,if_true,if_false] <;> ring

/-- A discrepancy in units of 10⁻¹⁸, rounded upwards and
including both the integration and the feature quantization errors. -/
def discrepancy (v : Packet) (l : Bool) (i j : Col) : ℕ :=
    (v.cell l i j - target l i j * (800*10^28)).natAbs / (1600*10^24) + 4

def cost (v : Packet) (l : Bool) (i j : Col) : ℕ :=
    discrepancy v l i j * factor i * factor j

def error (v : Packet) (a b : Slot) : ℝ :=
    (cost v (if a.1 then !b.1 else b.1) (index a) (index b):ℝ) / 10^18

theorem step_bound (x y : ℤ) :
        |(x:ℝ)/(W:ℝ)^2 - 1600*((y:ℝ)/(2*10^14))| / 1600 + 3e-18 ≤
        (((x-y*(800*10^28)).natAbs / (1600*10^24) + 4 : ℕ):ℝ) / 10^18 := by
    let z := x - y*(800*10^28)
    let q := z.natAbs / (1600*10^24)
    have h : (z.natAbs:ℝ) ≤ 1600*10^24*((q:ℝ)+1) := by
        exact_mod_cast (Nat.lt_mul_div_succ z.natAbs (by norm_num : 0 < 1600*10^24)).le
    rw [show (x:ℝ)/(W:ℝ)^2 - 1600*((y:ℝ)/(2*10^14)) = (z:ℝ)/10^42 by
        simp only [W,z]; push_cast; ring,abs_div,abs_of_pos (by norm_num : (0:ℝ)<10^42)]
    rw [Int.cast_natAbs,Int.cast_abs] at h
    change _ ≤ ((↑(q+4:ℕ)):ℝ) / 10^18
    push_cast
    linarith only [h]

theorem combine_errors {s x t a : ℝ} (ha : 1 ≤ a)
        (hx : |x - 1600*s/a| ≤ 44801*(16e-21:ℝ)) :
        2e-18 + |s - t*a| ≤ (|x - 1600*t| / 1600 + 3e-18)*a := by
    have h : 0 < a := by linarith only [ha]
    have e : |s - t*a| = |1600*s/a - 1600*t| * a / 1600 := by
        rw [show s - t*a = (1600*s/a - 1600*t)*a/1600 by field_simp,
            abs_div,abs_mul,abs_of_pos h,abs_of_pos (by norm_num : (0:ℝ)<1600)]
    rw [e]
    have v : |1600*s/a - 1600*t| ≤ 44801*16e-21 + |x-1600*t| := by
        rw [abs_sub_comm] at hx
        exact (abs_sub_le _ _ _).trans (add_le_add hx le_rfl)
    linarith only [ha,mul_le_mul_of_nonneg_right v h.le]

theorem Scan.sample {v : Packet} (h : Scan 0 44801 v) (l : Bool) (i j : Col) :
        2e-18 + |Sampling.sampleSum (slot false i) (slot l j) -
            s.model.gram (feature (slot false i)) (feature (slot l j))| ≤
            (cost v l i j:ℝ) / 10^18 := by
    have q := h.approx l i j
    rw [interval_eq] at q
    rw [model_eq]
    refine (combine_errors (scales_one i j) q).trans ?_
    have e := mul_le_mul_of_nonneg_right (step_bound (v.cell l i j) (target l i j))
        (zero_le_one.trans (scales_one i j))
    refine e.trans_eq ?_
    unfold cost discrepancy scales
    simp only [Nat.cast_mul]
    ring

theorem Scan.verified {v : Packet} (h : Scan 0 44801 v) : Verified family (error v) := by
    apply Sampling.verified_of_samples
    · intro a b
      have eq (a : Slot) : index (flip a) = index a := by
          rcases a with ⟨_,_|_⟩ <;> rfl
      rw [error,error,eq,eq]
      simp only [flip]
      cases a.1 <;> cases b.1 <;> rfl
    intro a b ha
    have v := h.sample b.1 (index a) (index b)
    rw [← ha,slot_index,slot_index] at v
    rw [error,ha]
    exact v

end
end Witsenhausen.Anchor.Discharge.CoreStepsCert.Gram.Fixed
