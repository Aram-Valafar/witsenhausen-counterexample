import Discharge.CoreStepsCert.Amounts
import Discharge.CoreStepsCert.GramFixed

/-! Nominal receiver and density on the observation mesh.
The receiver derivative is a conditional variance. A supporting exponential
for the density gives a local linear lower estimate and a single Gaussian
minorant on the final part of the mesh. -/

open MeasureTheory Set
namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric

open Parameters Reference CentralNorm Panel CoreShrinkWitness
open CoreStart (receiver total_pos)

noncomputable section
set_option maxHeartbeats 2500000

namespace Nominal

def mean (f : ℝ → ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    refWeight i r z * f (orient l (signal i 0 (coord i r z)))

structure Moment (f : ℝ → ℝ) (c : ℝ) : Prop where
    integrable : ∀ l i r, Integrable (mean f l i r) Shape.uniform
    value : (∑ l, ∑ i, ∑ r, ∫ z, mean f l i r z ∂Shape.uniform) = c

namespace Moment

variable {f g : ℝ → ℝ} {a b : ℝ}

theorem sub (h : Moment f a) (k : Moment g b) :
        Moment (fun x => f x - g x) (a-b) := by
    have eq (l i r) : mean (fun x => f x - g x) l i r =
            fun z => mean f l i r z - mean g l i r z := by
        funext z
        simp only [mean,mul_sub]
    refine ⟨fun l i r => ?_,?_⟩
    · rw [eq]
      exact (h.integrable l i r).sub (k.integrable l i r)
    simp only [eq,integral_sub (h.integrable _ _ _) (k.integrable _ _ _),
        Finset.sum_sub_distrib,h.value,k.value]

theorem scale (h : Moment f a) (t : ℝ) : Moment (fun x => t * f x) (t*a) := by
    have eq (l i r) : mean (fun x => t * f x) l i r =
            fun z => t * mean f l i r z := by
        funext z
        exact mul_left_comm _ _ _
    refine ⟨fun l i r => ?_,?_⟩
    · rw [eq]
      exact (h.integrable l i r).const_mul _
    simp only [eq,integral_const_mul,← Finset.mul_sum,h.value]

open private Envelope.positive from Discharge.CoreStepsCert in
theorem le (h : Moment f a) (k : Moment g b) (hf : ∀ x, |x| ≤ 36.2 → f x ≤ g x) :
        a ≤ b := by
    rw [← h.value,← k.value]
    refine Finset.sum_le_sum fun l _ => Finset.sum_le_sum fun i _ =>
        Finset.sum_le_sum fun r _ => integral_mono_ae (h.integrable _ _ _) (k.integrable _ _ _) ?_
    filter_upwards [Shape.uniform_ae] with z hz
    refine mul_le_mul_of_nonneg_left (hf _ ?_) (Envelope.positive _ _ _)
    rw [orient_abs]
    exact Gram.Sampling.Near.abs (i := i) (range_signal i (coord_mem i r (Ioo_subset_Icc_self hz)))

theorem score (y c : ℝ) :
        Moment (fun x => (x-c)*phi (y-x)) ((receiver y-c)*fixedTotal false y) :=
    ⟨Bayes.finite y c,Bayes.balance y c⟩

theorem mass (y : ℝ) : Moment (fun x => phi (y-x)) (fixedTotal false y) := by
    have h := (score y 0).sub (score y 1)
    rwa [show (fun x => (x-0)*phi (y-x) - (x-1)*phi (y-x)) = (fun x => phi (y-x))
        by funext x; ring,show (receiver y-0)*fixedTotal false y -
            (receiver y-1)*fixedTotal false y = fixedTotal false y by ring] at h

theorem rate (y c : ℝ) :
        Moment (fun x => (x-y)*((x-c)*phi (y-x))) (Bayes.totalRate y c) := by
    have eq (l i r) : mean (fun x => (x-y)*((x-c)*phi (y-x))) l i r =
            Bayes.densityRate y c l i r := by
        funext z
        simp only [mean,Bayes.densityRate,Bayes.nominal,row,Panel.term]
        ring
    refine ⟨fun l i r => ?_,?_⟩
    · rw [eq]
      exact Bayes.density_finite _ _ _ _ _
    simp only [eq,Bayes.totalRate]

end Moment

theorem derivative_bounds (y : ℝ) : deriv receiver y ∈ Icc (0:ℝ) 1400 := by
    let c := receiver y
    have m := Moment.mass y
    have z := Moment.score y c
    have d := Moment.rate y c
    have w : receiver y - c = 0 := sub_self _
    rw [(Bayes.receiver_deriv y).deriv]
    constructor
    · refine div_nonneg ?_ (total_pos y).le
      have h := (z.scale (c-y)).le d fun x _ => by
          linarith only [mul_nonneg (sq_nonneg (x-c)) (phi_pos (y-x)).le]
      rw [w,zero_mul,mul_zero] at h
      exact h
    rw [div_le_iff₀ (total_pos y)]
    have h := (d.sub (z.scale (-(y+c)))).le (m.scale 1400) fun x hx => by
        have q : x^2 ≤ (36.2:ℝ)^2 := by
            exact sq_le_sq.mpr (by rw [abs_of_pos (by norm_num : (0:ℝ) < 36.2)]; exact hx)
        linarith only [mul_nonneg (by linarith only [q,sq_nonneg c] :
            0 ≤ 1400 - x^2 + c^2) (phi_pos (y-x)).le]
    rw [w,zero_mul,mul_zero,sub_zero] at h
    exact h

theorem increasing : Monotone receiver :=
    monotone_of_deriv_nonneg (fun y => (Bayes.receiver_deriv y).differentiableAt)
        (fun y => (derivative_bounds y).1)

theorem range (y : ℝ) : |receiver y| ≤ 36.2 := by
    have h := Moment.score y (receiver y)
    have m := Moment.mass y
    have v : receiver y - receiver y = 0 := sub_self _
    rw [abs_le]
    constructor
    · have q := (m.scale (-36.2-receiver y)).le h fun x hx =>
          mul_le_mul_of_nonneg_right (sub_le_sub_right (abs_le.mp hx).1 _) (phi_pos _).le
      rw [v,zero_mul] at q
      exact sub_nonpos.mp (nonpos_of_mul_nonpos_left q (total_pos y))
    have q := h.le (m.scale (36.2-receiver y)) fun x hx =>
        mul_le_mul_of_nonneg_right (sub_le_sub_right (abs_le.mp hx).2 _) (phi_pos _).le
    rw [v,zero_mul] at q
    exact sub_nonneg.mp (nonneg_of_mul_nonneg_left q (total_pos y))

theorem nonneg {y : ℝ} (hy : 0 ≤ y) : 0 ≤ receiver y := by
    have h := Bayes.reflect true 0
    simp only [orient,if_true,neg_zero] at h
    exact le_trans (by linarith only [h] : 0 ≤ receiver 0) (increasing hy)

theorem supporting (m y : ℝ) :
        fixedTotal false m * Real.exp ((receiver m-m)*(y-m)-(y-m)^2/2) ≤ fixedTotal false y := by
    let E := (receiver m-m)*(y-m)-(y-m)^2/2
    have h := ((Moment.mass m).scale (Real.exp E)).sub
        ((Moment.score m (receiver m)).scale (-Real.exp E * (y-m)))
    have j := h.le (Moment.mass y) fun x _ => by
        have eq : phi (y-x) = Real.exp E * phi (m-x) * Real.exp ((x-receiver m)*(y-m)) := by
            rw [phi_exp,phi_exp (m-x),mul_left_comm, mul_assoc,← Real.exp_add,← Real.exp_add]
            unfold E
            ring_nf
        rw [eq]
        have a := mul_le_mul_of_nonneg_left (Real.add_one_le_exp ((x-receiver m)*(y-m)))
            (mul_nonneg (Real.exp_pos E).le (phi_pos (m-x)).le)
        linarith only [a]
    rw [sub_self,zero_mul,mul_zero,sub_zero,mul_comm] at j
    exact j

theorem linear (m y : ℝ) :
        fixedTotal false m * (1+(receiver m-m)*(y-m)-(y-m)^2/2) ≤ fixedTotal false y := by
    refine le_trans (mul_le_mul_of_nonneg_left ?_ (total_pos m).le) (supporting m y)
    linarith only [Real.add_one_le_exp ((receiver m-m)*(y-m)-(y-m)^2/2)]

theorem tail {y : ℝ} (hy : 41.25 ≤ y)
        (hg : 35.86 ≤ receiver 41.25) (hp : 1.7e-17 ≤ fixedTotal false 41.25) :
        8e-11 * phi (y-35.86) ≤ fixedTotal false y := by
    have h₀ : 8e-11 * phi (41.25-35.86) ≤ fixedTotal false 41.25 := by
        rw [phi_exp]
        have e : Real.exp (-((41.25-35.86)^2/2)) ≤ 5.1e-7 := by exp_bound
        have z := mul_le_mul phi_zero_lt.le e (Real.exp_pos _).le (by norm_num)
        linarith only [hp,z]
    have e : phi (y-35.86) = phi (41.25-35.86) *
            Real.exp ((35.86-41.25)*(y-41.25)-(y-41.25)^2/2) := by
        rw [phi_exp,phi_exp (41.25-35.86),mul_assoc,← Real.exp_add]
        ring_nf
    rw [e,← mul_assoc]
    refine le_trans (mul_le_mul h₀ (Real.exp_le_exp.mpr ?_) (Real.exp_pos _).le
        (total_pos _).le) (supporting 41.25 y)
    linarith only [mul_nonneg (sub_nonneg.mpr hg) (sub_nonneg.mpr hy)]

open CoreStartBase (atoms table_eq data)
open CoreStartBase.Source.Fixed (T read atomsOf nodesOf bands)

structure Table where
    mass : ℕ
    first : ℕ
    deriving DecidableEq

def start (i : ℕ) := 4224 + 3*tick i

def table (i : ℕ) (xs : List CoreStartBase.Source.Fixed.Atom) : Table :=
    let f := CoreStartBase.Source.Fixed.total 384 (start i)
    ⟨f 0 xs,f 1 xs⟩

structure Sample where
    d : ℕ
    n : ℕ

def Table.sample (t : Table) (i k : ℕ) : Sample :=
    ⟨read 384 (start i) k 0 t.mass, read 384 (start i) k 1 t.first⟩

def error : ℕ := 5 * 10^13
def base : ℕ := 10^12

def Sample.Valid (p : Sample) (y : ℝ) : Prop :=
    |(p.d:ℝ)-T*fixedTotal false y| ≤ error ∧
    |(p.n:ℝ)-T*((60+receiver y)*fixedTotal false y)| ≤ error

theorem valid {t : Table} {i k : ℕ} (ht : t = table i atoms) (hk : k < 512) :
        (t.sample i k).Valid (((start i:ℝ)+k)/384-11) := by
    subst t
    obtain ⟨a,b⟩ := Gram.Sampling.density_sample table_eq data (by decide : 384 ≤ 384)
        (start i) k hk
    simp only [Sample.Valid,Table.sample,table,T,error,abs_le,Nat.cast_ofNat] at *
    push_cast at *
    constructor <;> constructor <;> linarith only [a,b]

structure Block where
    lo : ℕ
    hi : ℕ
    den : ℕ

structure Cell where
    lo : ℕ
    hi : ℕ
    den : ℕ

def Block.get (b : Block) (j : ℕ) : Cell :=
    ⟨(b.lo >>> (48*j)) % 2^48, (b.hi >>> (48*j)) % 2^48,
        (b.den >>> (512*j)) % 2^512⟩

def middle (a b : ℕ) := 3*(a+b)/2

def Table.make (t : Table) (i j : ℕ) : Cell :=
    let a := tick (i+j)
    let b := tick (i+j+1)
    let x := t.sample i (3*a-3*tick i)
    let y := t.sample i (3*b-3*tick i)
    let z := t.sample i (middle a b-3*tick i)
    let lo := (x.n-error)*base / (x.d+error) - 60*base
    let hi := (y.n+error)*base / (y.d-error) + 1 - 60*base
    let w := b-a
    let s := CoreStartBase.Source.Fixed.diff (256*z.n) ((60*256+a+b)*z.d)
    let d := (z.d-error)*(2*256^2-w^2) - 2*w*(s+120*256*error)
    ⟨lo,hi,d * Bound.scale / (T*(2*256^2))⟩

def block (t : Table) (i : ℕ) : ℕ → Block
    | 0 => ⟨0,0,0⟩
    | j+1 =>
        let r := t.make i j
        let b := block t i j
        ⟨b.lo + (r.lo <<< (48*j)), b.hi + (r.hi <<< (48*j)), b.den + (r.den <<< (512*j))⟩

def Cell.read (c : Cell) : Reading :=
    ⟨.lowRatio c.lo base, .ofRatio c.hi base, ⟨c.den⟩⟩

def Sample.lower (x : Sample) (q : ℕ) : Prop :=
    q = 0 ∨ (60*base+q)*(x.d+error) + base*error ≤ base*x.n

def Sample.upper (x : Sample) (q : ℕ) : Prop :=
    base*(x.n+error)+(60*base+q)*error ≤ (60*base+q)*x.d

instance (x : Sample) (q : ℕ) : Decidable (x.lower q) := by
    unfold Sample.lower
    infer_instance

instance (x : Sample) (q : ℕ) : Decidable (x.upper q) := by
    unfold Sample.upper
    infer_instance

variable {x : Sample} {y : ℝ} {q : ℕ}

theorem Sample.Valid.lower (h : x.Valid y) (hy : 0 ≤ y) (u : x.lower q) :
        (Bound.lowRatio q base).val ≤ receiver y := by
    refine (Bound.ratio_low _ (by decide : 0 < base)).trans ?_
    rcases u with u | u
    · rw [u,Nat.cast_zero,zero_div]
      exact nonneg hy
    have v : (60*(base:ℝ)+q)*(x.d+(error:ℝ)) + (base:ℝ)*error ≤ (base:ℝ)*x.n :=
        by exact_mod_cast u
    rw [div_le_iff₀ (show (0:ℝ) < base by norm_num [base])]
    apply le_of_mul_le_mul_right _ (show (0:ℝ) < T*fixedTotal false y from
        mul_pos (by norm_num [T]) (total_pos y))
    obtain ⟨a,b⟩ := h
    linarith only [v,mul_le_mul_of_nonneg_left (abs_le.mp a).1
        (by positivity : (0:ℝ) ≤ 60*(base:ℝ)+q),
        mul_le_mul_of_nonneg_left (abs_le.mp b).2 (Nat.cast_nonneg base : (0:ℝ) ≤ base)]

theorem Sample.Valid.upper (h : x.Valid y) (u : x.upper q) :
        receiver y ≤ (Bound.ofRatio q base).val := by
    refine le_trans ?_ (Bound.ratio_high _ (by decide : 0 < base))
    have v : (base:ℝ)*(x.n+(error:ℝ))+(60*(base:ℝ)+q)*error ≤ (60*(base:ℝ)+q)*x.d :=
        by exact_mod_cast (show _ ≤ _ from u)
    rw [le_div_iff₀ (show (0:ℝ) < base by norm_num [base])]
    apply le_of_mul_le_mul_right _ (show (0:ℝ) < T*fixedTotal false y from
        mul_pos (by norm_num [T]) (total_pos y))
    obtain ⟨a,b⟩ := h
    linarith only [v,mul_le_mul_of_nonneg_left (abs_le.mp a).2
        (by positivity : (0:ℝ) ≤ 60*(base:ℝ)+q),
        mul_le_mul_of_nonneg_left (abs_le.mp b).1 (Nat.cast_nonneg base : (0:ℝ) ≤ base)]

/-- The midpoint first moment is shifted by 60. In units of 1/256
the cell has midpoint a+b and half-width b-a. The common sample
error inflates the absolute first moment by at most 120 times its value. -/
def Sample.price (x : Sample) (a b v : ℕ) : Prop :=
    let w := (b:ℤ)-a
    let M := (a:ℤ)+b
    let R := |256*(x.n:ℤ)-(60*256+M)*x.d| + 120*256*error
    (v:ℤ)*(T*(2*256^2:ℤ)) ≤ (Bound.scale:ℤ) *
        (((x.d:ℤ)-error)*(2*256^2-w^2) - 2*w*R)

instance (x : Sample) (a b v : ℕ) : Decidable (x.price a b v) := by
    unfold Sample.price
    infer_instance

theorem Sample.Valid.slope {m : ℝ} (h : x.Valid m) (hm : m ∈ Icc (0:ℝ) 56) :
        |256*(T:ℝ)*fixedTotal false m*(receiver m-m)| ≤
            |256*(x.n:ℝ)-(60*256+256*m)*x.d| + 120*256*error := by
    obtain ⟨a,b⟩ := h
    have t := mul_le_mul_of_nonneg_left (abs_le.mp a).1
        (by linarith only [hm.1] : 0 ≤ 60*256+256*m)
    have u := mul_le_mul_of_nonneg_left (abs_le.mp a).2
        (by linarith only [hm.1] : 0 ≤ 60*256+256*m)
    have v := mul_le_mul_of_nonneg_right hm.2 (show (0:ℝ) ≤ error by positivity)
    have p := abs_le.mp (le_refl |256*(x.n:ℝ)-(60*256+256*m)*x.d|)
    rw [abs_le]
    constructor <;> linarith only [t,u,v,abs_le.mp b,p,(Nat.cast_nonneg error : (0:ℝ) ≤ error)]

theorem Sample.Valid.density {a b : ℕ} {v : ℕ} (hab : a ≤ b) (hw : b ≤ a+4)
        (hb : b ≤ 7168) (h : x.Valid (((a:ℝ)+b)/256))
        (p : x.price a b v) (hy : y ∈ Icc ((a:ℝ)/128) ((b:ℝ)/128)) :
        (Bound.mk v).val ≤ fixedTotal false y := by
    let m := ((a:ℝ)+b)/256
    let w := (b:ℝ)-a
    let R := |256*(x.n:ℝ)-(60*256+256*m)*x.d| + 120*256*error
    have ua : (a:ℝ) ≤ b := by exact_mod_cast hab
    have ub : (b:ℝ) ≤ 7168 := by exact_mod_cast hb
    have uw : w ≤ 4 := sub_le_iff_le_add'.mpr (by exact_mod_cast hw)
    have uw' : 0 ≤ w := sub_nonneg.mpr ua
    have hm : m ∈ Icc (0:ℝ) 56 := ⟨by unfold m; positivity,by unfold m; linarith⟩
    have r : |256*(T:ℝ)*fixedTotal false m*(receiver m-m)| ≤ R := h.slope hm
    have e : |256*(y-m)| ≤ w := by
        unfold w m
        rw [abs_le]
        constructor <;> linarith only [hy.1,hy.2]
    have s := mul_le_mul e r (abs_nonneg _) uw'
    rw [← abs_mul,abs_le] at s
    have sq : (256*(y-m))^2 ≤ w^2 := sq_le_sq.mpr (by rwa [abs_of_nonneg uw'])
    have t := mul_le_mul_of_nonneg_left sq (show 0 ≤ (T:ℝ)*fixedTotal false m from
        mul_nonneg (Nat.cast_nonneg _) (total_pos _).le)
    have d : (x.d:ℝ)-error ≤ T*fixedTotal false m := by linarith only [(abs_le.mp h.1).2]
    have k := mul_le_mul_of_nonneg_right d
        (show 0 ≤ 2*256^2-w^2 by nlinarith only [uw,uw'])
    have u : (v:ℝ)*(T*(2*256^2:ℝ)) ≤ (Bound.scale:ℝ) *
            (((x.d:ℝ)-error)*(2*256^2-w^2) - 2*w*R) := by
        unfold R w m
        rw [show 256*(((a:ℝ)+b)/256) = (a:ℝ)+b by ring]
        unfold Sample.price at p
        dsimp only at p
        exact_mod_cast p
    have j : (Bound.mk v).val * ((T:ℝ)*(2*256^2)) ≤
            ((x.d:ℝ)-error)*(2*256^2-w^2) - 2*w*R := by
        rw [Bound.val,div_mul_eq_mul_div,div_le_iff₀ Bound.scale_real,mul_comm _ (Bound.scale:ℝ)]
        exact u
    refine le_trans ?_ (linear m y)
    apply le_of_mul_le_mul_right _ (by norm_num [T] : (0:ℝ) < T*(2*256^2))
    linarith only [j,k,t,s.1]

/-- A slab contains at most 512 equally spaced samples. Adjacent
slabs may share a boundary sample. Each cell uses both endpoints
and the exact midpoint. -/
def Test (i j : ℕ) (t : Table) (b : Block) : Prop :=
    let a := tick (i+j)
    let z := tick (i+j+1)
    let c := b.get j
    let L := 3*a-3*tick i
    let U := 3*z-3*tick i
    let M := middle a z-3*tick i
    a ≤ z ∧ z ≤ a+4 ∧ z ≤ 7168 ∧
    L < 512 ∧ U < 512 ∧ M < 512 ∧
    3*tick i+L = 3*a ∧ 3*tick i+U = 3*z ∧ 2*(3*tick i+M) = 3*(a+z) ∧
    (t.sample i L).lower c.lo ∧ (t.sample i U).upper c.hi ∧ (t.sample i M).price a z c.den

instance (i j : ℕ) (t : Table) (b : Block) : Decidable (Test i j t b) := by
    unfold Test
    infer_instance

theorem Test.valid {i j : ℕ} {t : Table} {b : Block}
        (ht : t = table i atoms) (h : Test i j t b) : ((b.get j).read).Valid (i+j) := by
    let a := tick (i+j)
    let z := tick (i+j+1)
    let L := 3*a-3*tick i
    let U := 3*z-3*tick i
    let M := middle a z-3*tick i
    obtain ⟨haz,hw,hz,hl,hu,hm,el,eu,em,p,q,r⟩ := h
    have dl := Nominal.valid ht hl
    have du := Nominal.valid ht hu
    have dm := Nominal.valid ht hm
    have fl : (3:ℝ)*tick i+L = 3*(a:ℝ) := by exact_mod_cast el
    have fu : (3:ℝ)*tick i+U = 3*(z:ℝ) := by exact_mod_cast eu
    have fm : 2*((3:ℝ)*tick i+M) = 3*((a:ℝ)+z) := by exact_mod_cast em
    have ek (k w : ℕ) (e : (3:ℝ)*tick i+k = 3*(w:ℝ)) :
            ((start i:ℝ)+k)/384-11 = (w:ℝ)/128 := by
        unfold start
        push_cast
        linarith only [e]
    have ekm : ((start i:ℝ)+M)/384-11 = ((a:ℝ)+z)/256 := by
        unfold start
        push_cast
        linarith only [fm]
    rw [ek L a fl] at dl
    rw [ek U z fu] at du
    rw [ekm] at dm
    intro y hy
    exact ⟨⟨(dl.lower (by positivity) p).trans (increasing hy.1),
        (increasing hy.2).trans (du.upper q)⟩,dm.density haz hw hz r hy⟩

def Covers (f : ℕ → Reading) (i n : ℕ) : Prop :=
    ∀ j : ℕ, j < n → (f j).Valid (i+j)

def Block.atCell (b : Block) (j : ℕ) := (b.get j).read

theorem covers {i n : ℕ} {b : Block} {t : Table} (ht : t = table i atoms)
        (h : ∀ j : Fin n, Test i j.val t b) : Covers b.atCell i n :=
    fun j hj => Test.valid ht (h ⟨j,hj⟩)

def append (n : ℕ) (f g : ℕ → Reading) (j : ℕ) := if j < n then f j else g (j-n)

theorem Covers.append {i n m : ℕ} {f g : ℕ → Reading}
        (h : Covers f i n) (k : Covers g (i+n) m) : Covers (Nominal.append n f g) i (n+m) := by
    intro j hj
    unfold Nominal.append
    split
    · exact h j (by omega)
    have u := k (j-n) (by omega)
    rwa [show i+n+(j-n) = i+j by omega] at u

/-- A single observation at 41.25 controls the remaining exterior cells. -/
structure AnchorPoint : Prop where
    action : 35.86 ≤ receiver 41.25
    density : 1.7e-17 ≤ fixedTotal false 41.25

theorem anchor_of_cell {r : Reading} (h : r.Valid 2064)
        (a : 3586*Bound.scale ≤ 100*r.low.n)
        (d : 17*Bound.scale ≤ 10^18*r.floor.n) : AnchorPoint := by
    have ha : knot 2064 = 41.25 := by norm_num [knot,tick]
    have hb : knot 2064 ≤ knot (2064+1) := by norm_num [knot,tick]
    obtain ⟨u,v⟩ := h 41.25 (ha ▸ (left_mem_Icc.mpr hb))
    constructor
    · refine le_trans ?_ u.1
      rw [Bound.val,le_div_iff₀ Bound.scale_real]
      have e : 3586*(Bound.scale:ℝ) ≤ 100*r.low.n := by exact_mod_cast a
      linarith only [e]
    refine le_trans ?_ v
    rw [Bound.val,le_div_iff₀ Bound.scale_real]
    have e : 17*(Bound.scale:ℝ) ≤ 10^18*r.floor.n := by exact_mod_cast d
    linarith only [e]

def gapInt (i : ℕ) : ℤ := (tick (i+1):ℤ)*7812500000000 - 35860000000000000

def outer (i : ℕ) : Reading :=
    let q := Gram.Fixed.gaussian (gapInt i)
    ⟨.lowRatio 3499 100,.ofRatio 3621 100,.lowRatio (8*q.lo.toNat) (10^141)⟩

theorem outer_valid (h : AnchorPoint) (i : ℕ) (hi : 2272 ≤ i) : (outer i).Valid i := by
    intro y hy
    have e : 44.5 ≤ knot i := by
        rw [knot,tick,if_neg (by omega),if_neg (by omega),if_neg (by omega)]
        push_cast
        linarith only [Nat.cast_nonneg (i-2272) (α := ℝ)]
    have hy' : 41.25 ≤ y := by linarith only [hy.1,e]
    refine ⟨⟨?_,?_⟩,?_⟩
    · exact (Bound.ratio_low 3499 (by decide : 0 < 100)).trans
          (le_trans (by norm_num) (h.action.trans (increasing hy')))
    · exact (abs_le.mp (range y)).2.trans
          (le_trans (by norm_num) (Bound.ratio_high 3621 (by decide : 0 < 100)))
    have m : phi (knot (i+1)-35.86) ≤ phi (y-35.86) := by
        apply phi_mono
        rw [abs_of_nonneg (by linarith only [hy'] : 0 ≤ y-35.86),
            abs_of_nonneg (by linarith only [hy',hy.2] : 0 ≤ knot (i+1)-35.86)]
        linarith only [hy.2]
    apply le_trans _ (tail hy' h.action h.density)
    apply le_trans _ (mul_le_mul_of_nonneg_left m (by norm_num : (0:ℝ) ≤ 8e-11))
    let q := Gram.Fixed.gaussian (gapInt i)
    have k := (Gram.Fixed.gaussian_spec (gapInt i)).1
    rw [show Gram.Fixed.real (gapInt i) = knot (i+1)-35.86 by
        unfold Gram.Fixed.real gapInt knot
        push_cast
        ring,Gram.Fixed.unit] at k
    have u : (q.lo.toNat:ℝ) ≤ 10^130*phi (knot (i+1)-35.86) := by
        by_cases hv : 0 ≤ q.lo
        · rw [← Int.cast_natCast,Int.toNat_of_nonneg hv]
          norm_num at k ⊢
          exact k
        rw [Int.toNat_of_nonpos (le_of_not_ge hv),Nat.cast_zero]
        exact mul_nonneg (by norm_num) (phi_pos _).le
    refine le_trans (Bound.ratio_low (8*q.lo.toNat) (by decide : 0 < 10^141)) ?_
    push_cast
    linarith only [u]

set_option maxHeartbeats 500000000
set_option maxRecDepth 30000
set_option Elab.async false

open Lean Elab Command in
def issue (i n : ℕ) : CommandElabM Unit := do
    let save := fun (name ty : Name) (value : Expr) => do
        let id := (← getCurrNamespace) ++ name
        let decl := Declaration.defnDecl {
            name := id
            levelParams := []
            type := mkConst ty
            value := value
            hints := .regular 1
            safety := .safe }
        if ty == ``Block then
            liftCoreM (addAndCompile decl)
        else
            liftCoreM (addDecl decl)
        pure (mkIdent id)
    let t := table i (atomsOf (nodesOf bands))
    let b := block t i n
    let a ← save `samples ``Table (mkApp2 (mkConst ``Table.mk) (mkNatLit t.mass)
        (mkNatLit t.first))
    let out ← save `sheet ``Block (mkApp3 (mkConst ``Block.mk) (mkNatLit b.lo)
        (mkNatLit b.hi) (mkNatLit b.den))
    let result := mkIdent `checked
    elabCommand (← `(theorem $result : Covers ($out).atCell $(quote i) $(quote n) := by
        apply covers (t := $a)
        · decide +kernel
        decide +kernel))

end Nominal

theorem derivative_cap (y : ℝ) : |deriv receiver y| ≤ 1400 := by
    rw [abs_of_nonneg (Nominal.derivative_bounds y).1]
    exact (Nominal.derivative_bounds y).2

end
end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric
