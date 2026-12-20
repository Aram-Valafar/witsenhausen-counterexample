import Discharge.ShapeCert.Trials.Stage
import Discharge.ShapeCert.Trials.Height
import Discharge.ShapeCert.Trials.Debit

open Set
namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income

open Shape Cal Gauss Transform.Fixed.Debit

set_option maxHeartbeats 1800000
set_option maxRecDepth 1500
set_option exponentiation.threshold 1024

/-- Signed, outward-rounded endpoints in the same units as Gauss.Row. -/
structure Span where
    lo : ℤ
    hi : ℤ

namespace Span

def one : ℤ := Gauss.unit

noncomputable def val (x : ℤ) : ℝ := (x:ℝ)/one

def Holds (p : Span) (x : ℝ) : Prop := x ∈ Icc (val p.lo) (val p.hi)

def point (n : ℤ) : Span := ⟨n,n⟩
def ratio (m n : ℤ) : Span := ⟨m*one/n,-((-m*one)/n)⟩
def inv (p : Span) : Span := ⟨one^2/p.hi,-((-one^2)/p.lo)⟩
def times (n : ℕ) (p : Span) : Span := ⟨n*p.lo,n*p.hi⟩
def per (p : Span) (n : ℕ) : Span := ⟨p.lo/n,-((-p.hi)/n)⟩

instance : Add Span := ⟨fun a b => ⟨a.lo+b.lo,a.hi+b.hi⟩⟩
instance : Neg Span := ⟨fun a => ⟨-a.hi,-a.lo⟩⟩
instance : Sub Span := ⟨fun a b => a + (-b)⟩
instance : Min Span := ⟨fun a b => ⟨min a.lo b.lo,min a.hi b.hi⟩⟩
instance : Max Span := ⟨fun a b => ⟨max a.lo b.lo,max a.hi b.hi⟩⟩
instance : Mul Span := ⟨fun a b =>
    let x := a.lo*b.lo
    let y := a.lo*b.hi
    let z := a.hi*b.lo
    let w := a.hi*b.hi
    ⟨min (min x y) (min z w) / one,-((-max (max x y) (max z w))/one)⟩⟩

theorem positive : 0 < one := by decide
theorem pos : 0 < (one:ℝ) := by exact_mod_cast positive

variable {p q : Span} {x y : ℝ}

theorem mono {a b : ℤ} (h : a ≤ b) : val a ≤ val b :=
    div_le_div_of_nonneg_right (Int.cast_le.mpr h) pos.le

theorem hold (n : ℤ) : (point n).Holds (val n) := ⟨le_rfl,le_rfl⟩

theorem positive_lo (h : p.Holds x) (hp : 0 < p.lo) : 0 < x :=
    (div_pos (Int.cast_pos.mpr hp) pos).trans_le h.1

private theorem floor (a : ℤ) {b : ℤ} (hb : 0 < b) :
        ((a/b:ℤ) : ℝ) ≤ a/(b:ℝ) := by
    rw [le_div_iff₀ (by exact_mod_cast hb : (0:ℝ) < b)]
    exact_mod_cast Int.ediv_mul_le a hb.ne'

private theorem ceil (a : ℤ) {b : ℤ} (hb : 0 < b) :
        a/(b:ℝ) ≤ ((-((-a)/b):ℤ) : ℝ) := by
    rw [Int.cast_neg,le_neg]
    simpa only [Int.cast_neg,neg_div] using floor (-a) hb

theorem ratio_ok (m : ℤ) {n : ℤ} (hn : 0 < n) : (ratio m n).Holds (m/(n:ℝ)) := by
    have d : (m:ℝ) / n = (↑(m*one:ℤ):ℝ)/n/one := by
        rw [Int.cast_mul,mul_div_right_comm _ (one:ℝ) (n:ℝ),mul_div_cancel_right₀ _ pos.ne']
    rw [d]
    refine ⟨div_le_div_of_nonneg_right (floor _ hn) pos.le,?_⟩
    simpa only [ratio,val,neg_mul] using div_le_div_of_nonneg_right (ceil (m*one) hn) pos.le

theorem Holds.add (a : p.Holds x) (b : q.Holds y) : (p+q).Holds (x+y) := by
    change x+y ∈ Icc (val (p.lo+q.lo)) (val (p.hi+q.hi))
    simpa only [val,Int.cast_add,add_div,mem_Icc] using
        And.intro (add_le_add a.1 b.1) (add_le_add a.2 b.2)

theorem Holds.neg (a : p.Holds x) : (-p).Holds (-x) := by
    change -x ∈ Icc (val (-p.hi)) (val (-p.lo))
    simpa only [val,Int.cast_neg,neg_div,mem_Icc] using
        And.intro (neg_le_neg a.2) (neg_le_neg a.1)

theorem Holds.sub (a : p.Holds x) (b : q.Holds y) : (p-q).Holds (x-y) := by
    rw [sub_eq_add_neg]
    exact a.add b.neg

theorem Holds.times (a : p.Holds x) (n : ℕ) : (times n p).Holds (n*x) := by
    simpa only [Holds,val,Span.times,Int.cast_mul,Int.cast_natCast,mul_div_assoc,mem_Icc] using
        And.intro (mul_le_mul_of_nonneg_left a.1 (Nat.cast_nonneg n))
            (mul_le_mul_of_nonneg_left a.2 (Nat.cast_nonneg n))

theorem Holds.per (a : p.Holds x) {n : ℕ} (hn : 0 < n) : (p.per n).Holds (x/n) := by
    have e : 0 < (n:ℤ) := by exact_mod_cast hn
    have lo := div_le_div_of_nonneg_right (floor p.lo e) pos.le
    have hi := div_le_div_of_nonneg_right (ceil p.hi e) pos.le
    rw [Int.cast_natCast,div_right_comm] at lo
    rw [Int.cast_natCast,div_right_comm] at hi
    exact ⟨lo.trans (div_le_div_of_nonneg_right a.1 (Nat.cast_nonneg n)),
        (div_le_div_of_nonneg_right a.2 (Nat.cast_nonneg n)).trans hi⟩

theorem Holds.inf (a : p.Holds x) (b : q.Holds y) : (min p q).Holds (min x y) := by
    exact ⟨le_min ((mono (min_le_left _ _)).trans a.1) ((mono (min_le_right _ _)).trans b.1),
        by rcases le_total p.hi q.hi with h|h
           · exact (min_le_left x y).trans (a.2.trans (mono (min_eq_left h).ge))
           exact (min_le_right x y).trans (b.2.trans (mono (min_eq_right h).ge))⟩

theorem Holds.sup (a : p.Holds x) (b : q.Holds y) : (max p q).Holds (max x y) := by
    exact ⟨by rcases le_total p.lo q.lo with h|h
              · exact (mono (max_eq_right h).le).trans (b.1.trans (le_max_right _ _))
              exact (mono (max_eq_left h).le).trans (a.1.trans (le_max_left _ _)),
        max_le (a.2.trans (mono (le_max_left _ _))) (b.2.trans (mono (le_max_right _ _)))⟩

private theorem blend {a b x y : ℝ} {r : Span} (h : x ∈ Icc a b)
        (l : r.Holds (a*y)) (u : r.Holds (b*y)) : r.Holds (x*y) := by
    rcases le_total 0 y with hy|hy
    · exact ⟨l.1.trans (mul_le_mul_of_nonneg_right h.1 hy),
        (mul_le_mul_of_nonneg_right h.2 hy).trans u.2⟩
    exact ⟨u.1.trans (mul_le_mul_of_nonpos_right h.2 hy),
        (mul_le_mul_of_nonpos_right h.1 hy).trans l.2⟩

private theorem corner {a b L H : ℤ} (l : L ≤ a*b) (u : a*b ≤ H) :
        (Span.mk (L/one) (-((-H)/one))).Holds (val b * val a) := by
    rw [val,val,mul_comm,div_mul_div_comm,← div_div,← Int.cast_mul]
    exact ⟨div_le_div_of_nonneg_right
        ((floor L positive).trans (mono l)) pos.le,div_le_div_of_nonneg_right
        ((mono u).trans (ceil H positive)) pos.le⟩

theorem Holds.mul (a : p.Holds x) (b : q.Holds y) : (p*q).Holds (x*y) := by
    let l := min (min (p.lo*q.lo) (p.lo*q.hi)) (min (p.hi*q.lo) (p.hi*q.hi))
    let u := max (max (p.lo*q.lo) (p.lo*q.hi)) (max (p.hi*q.lo) (p.hi*q.hi))
    change (Span.mk (l/one) (-((-u)/one))).Holds _
    apply blend a <;> rw [mul_comm] <;> apply blend b <;>
        apply corner <;> dsimp only [l,u] <;> omega

theorem Holds.inv (a : p.Holds x) (hp : 0 < p.lo) : p.inv.Holds (1/x) := by
    have hpos : 0 < val p.lo := div_pos (Int.cast_pos.mpr hp) pos
    have hh : 0 < p.hi := Int.cast_pos.mp
        ((div_pos_iff_of_pos_right pos).mp (hpos.trans_le (a.1.trans a.2)))
    have eq (n : ℤ) (hn : 0 < n) :
            1 / val n = ((↑(one^2:ℤ):ℝ) / n) / one := by
        have ho := pos
        have ht : 0 < (n:ℝ) := by exact_mod_cast hn
        rw [val,Int.cast_pow]
        field_simp
    constructor
    · refine le_trans ?_ (one_div_le_one_div_of_le (positive_lo a hp) a.2)
      rw [eq _ hh]
      exact div_le_div_of_nonneg_right (floor _ hh) pos.le
    refine le_trans (one_div_le_one_div_of_le hpos a.1) ?_
    rw [eq _ hp]
    exact div_le_div_of_nonneg_right (ceil _ hp) pos.le

def nat (n : ℕ) := point (n*one)

theorem nat_ok (n : ℕ) : (nat n).Holds n := by
    have h := hold (n*one)
    simpa only [val,Int.cast_mul,Int.cast_natCast,mul_div_cancel_right₀ _ pos.ne'] using h

def density (r : Gauss.Row) : Span := ⟨r.fl,r.fh⟩

def cdf (r : Gauss.Row) : Span := ⟨r.pl,r.ph⟩

private theorem enclosure {l u : ℕ} (h : x*Gauss.unit ∈ Icc (l:ℝ) u) :
        (Span.mk l u).Holds x := by
    rw [Holds,mem_Icc,val,val,div_le_iff₀ pos,le_div_iff₀ pos]
    simpa only [one,Int.cast_natCast] using h

theorem density_ok {r : Gauss.Row} (h : r.Contains x) :
        (density r).Holds (sourcePDF x) := enclosure h.1

theorem cdf_ok {r : Gauss.Row} (h : r.Contains x) :
        (cdf r).Holds (F x) := enclosure h.2

def loc (i : ℤ) := ratio i 8192

theorem loc_ok (i : ℤ) : (loc i).Holds (coord i) := by
    simpa only [coord,Int.cast_ofNat] using ratio_ok i (by decide : (0:ℤ) < 8192)

def moment1 (r : Gauss.Row) := -(times 25 (density r))
def moment2 (r : Gauss.Row) (z : Span) := times 25 (cdf r - z*density r)

theorem moment1_ok {r : Gauss.Row} (h : r.Contains x) : (moment1 r).Holds (L x) := by
    simpa only [L,neg_mul,Nat.cast_ofNat] using ((density_ok h).times 25).neg

theorem moment2_ok {r : Gauss.Row} (h : r.Contains x) (hz : p.Holds x) :
        (moment2 r p).Holds (J x) := by
    simpa only [J,mul_sub,← mul_assoc,Nat.cast_ofNat] using
        (((cdf_ok h).sub (hz.mul (density_ok h))).times 25)

theorem Holds.sq (a : p.Holds x) : (p*p).Holds (x^2) := by
    rw [pow_two]
    exact a.mul a

end Span
open Span

/-- One tick of the refined grid is 2⁻⁶¹ in spatial coordinates. -/
private def den : ℕ := 2^48
private def ext : ℕ := 6981869126035313575

private theorem extent :
        (ext : ℝ)/(8192*den) ≤ radius ∧ radius ≤ ((ext+1:ℕ) : ℝ)/(8192*den) := by
    rw [radius,Real.le_sqrt (by positivity) (by norm_num),Real.sqrt_le_iff]
    norm_num [ext,den]

def outer (i : ℤ) : Gauss.Row :=
    let j := i.toNat*den+ext
    let l := lookup den j
    let r := lookup den (j+1)
    ⟨r.fl,l.fh,l.pl,r.ph⟩

theorem outer_ok {i : ℤ} (hi : 0 ≤ i) (hu : i ≤ 268000) :
        (outer i).Contains (coord i+radius) := by
    let j := i.toNat*den+ext
    have a : i.toNat ≤ 268000 := by omega
    have b : j+1 ≤ 294912*den := by unfold j den ext; omega
    have e := lookup_ok (by decide : 0 < den) (show j ≤ 294912*den by omega)
    have f := lookup_ok (by decide : 0 < den) b
    have eq : (i.toNat:ℝ) = i := by exact_mod_cast Int.toNat_of_nonneg hi
    have hlo : (j:ℝ)/(8192*den) ≤ coord i+radius := by
        convert add_le_add_left extent.1 (coord i) using 1
        simp only [coord,j,Nat.cast_add,Nat.cast_mul,eq,den,Nat.cast_pow,Nat.cast_ofNat]
        ring
    have hhi : coord i+radius ≤ ((j+1:ℕ):ℝ)/(8192*den) := by
        convert add_le_add_left extent.2 (coord i) using 1
        simp only [coord,j,Nat.cast_add,Nat.cast_mul,eq,den,Nat.cast_pow,Nat.cast_ofNat]
        ring
    have hpos : 0 ≤ (j:ℝ)/(8192*den) :=
        div_nonneg (Nat.cast_nonneg _) (mul_nonneg (by norm_num) (Nat.cast_nonneg _))
    have h₁ := mul_le_mul_of_nonneg_right (sourcePDF_mono hpos hlo) (Nat.cast_nonneg Gauss.unit)
    have h₂ := mul_le_mul_of_nonneg_right (sourcePDF_mono (hpos.trans hlo) hhi)
        (Nat.cast_nonneg Gauss.unit)
    have h₃ := mul_le_mul_of_nonneg_right (F_strict.monotone hlo) (Nat.cast_nonneg Gauss.unit)
    have h₄ := mul_le_mul_of_nonneg_right (F_strict.monotone hhi) (Nat.cast_nonneg Gauss.unit)
    exact ⟨⟨f.1.1.trans h₂,h₁.trans e.1.2⟩,e.2.1.trans h₃,h₄.trans f.2.2⟩

private def reach : Span :=
    ⟨(Span.ratio ext (8192*den)).lo,(Span.ratio (ext+1) (8192*den)).hi⟩

private theorem reach_ok : reach.Holds radius := by
    have h (n : ℕ) : (Span.ratio n (8192*den)).Holds ((n:ℝ)/(8192*den)) := by
        simpa only [Int.cast_natCast,Int.cast_mul,Int.cast_ofNat] using
            ratio_ok n (by decide : (0:ℤ) < 8192*den)
    exact ⟨(h ext).1.trans extent.1,extent.2.trans (h (ext+1)).2⟩

def cone (i : ℤ) : Span :=
    let x := loc i
    let y := x+reach
    let l := atTick i
    let r := outer i
    (moment2 r y - moment2 l x - times 2 y * (moment1 r - moment1 l) +
        y*y*(cdf r - cdf l)).per 25

theorem cone_ok {i : ℤ} (hi : 0 ≤ i) (hu : i ≤ 268000) : (cone i).Holds (tail (coord i)) := by
    have l := atTick_ok i (by omega)
    have r := outer_ok hi hu
    have x := loc_ok i
    have y := x.add reach_ok
    have h := (((moment2_ok r y).sub (moment2_ok l x)).sub
        ((y.times 2).mul ((moment1_ok r).sub (moment1_ok l)))).add
        (y.sq.mul ((cdf_ok r).sub (cdf_ok l)))
    simpa only [tail,toll,dq,zero_mul,add_zero,Nat.cast_ofNat] using h.per (by decide : 0 < 25)

def fee (r s : Gauss.Row) : Span :=
    let p := cdf r - cdf s
    (p*p * (min (Span.density r) (Span.density s)).inv).per 10

theorem fee_ok {i j : ℤ} (hi : (atTick i).Contains (coord i))
        (hj : (atTick j).Contains (coord j)) (pi : 0 < (atTick i).fl)
        (pj : 0 < (atTick j).fl) : (fee (atTick i) (atTick j)).Holds (Shape.charge i j) := by
    have hm := (density_ok hi).inf (density_ok hj)
    have pos : 0 < (min (Span.density (atTick i)) (Span.density (atTick j))).lo :=
        lt_min (Int.natCast_pos.mpr pi) (Int.natCast_pos.mpr pj)
    have e := (((cdf_ok hi).sub (cdf_ok hj)).sq.mul (hm.inv pos)).per (by decide : 0 < 10)
    rw [Shape.charge]
    convert e using 1
    change 0.10 * _ / min (sourcePDF _) (sourcePDF _) = _
    push_cast
    ring

def sagBox (active : Bool) (n i : ℤ) : Span :=
    let x := atTick i
    let v := max (fee x (atTick (i-n))) (fee x (atTick (i+n)))
    if active then v else v.per 2

def sagValid (n i : ℤ) : Prop :=
    i.natAbs ≤ 294912 ∧ (i-n).natAbs ≤ 294912 ∧ (i+n).natAbs ≤ 294912 ∧
    0 < (atTick i).fl ∧ 0 < (atTick (i-n)).fl ∧ 0 < (atTick (i+n)).fl

instance (n i : ℤ) : Decidable (sagValid n i) := by unfold sagValid; infer_instance

theorem sag_ok {n i : ℤ} (active : Bool) (h : sagValid n i) :
        (sagBox active n i).Holds (sag active n i) := by
    obtain ⟨a,b,c,d,e,f⟩ := h
    have k := (fee_ok (atTick_ok i a) (atTick_ok _ b) d e).sup
        (fee_ok (atTick_ok i a) (atTick_ok _ c) d f)
    cases active
    · simpa only [Nat.cast_ofNat] using k.per (by decide : 0 < 2)
    exact k

def bonus (g : Pass) (active : Bool) (i n : ℤ) : Span :=
    if active = true ∧ ¬(extended g = true ∧ i = 258048) then cone (i+n) else Span.nat 0

theorem bonus_ok (g : Pass) (active : Bool) {i n : ℤ}
        (h : active = true → 0 ≤ i+n ∧ i+n ≤ 268000) :
        (bonus g active i n).Holds (allowance g active i n) := by
    unfold allowance bonus
    split
    · rename_i hp
      exact cone_ok (h hp.1).1 (h hp.1).2
    simpa only [Nat.cast_zero] using nat_ok 0

/-- Mixed price second moment from one packed product, correcting
the offsets used for signed prices. -/
def cross (p q : PriceData) : ℤ :=
    ↑(inner p.weighted q.reverse) - 2^16*(p.total+q.total) - 2^53

def squareSum (p q : PriceData) : ℤ := square p + square q + 2*cross p q

variable {p q : PriceData} {v w : Bin → ℤ}

theorem mean (hp : p.Valid v) : priceMean (reals 18 v) = p.total/(2^39:ℝ) := by
    rw [Transform.Fixed.Debit.mean_eq,← hp.total]
    norm_num

theorem mean_add (hp : p.Valid v) (hq : q.Valid w) :
        priceMean (fun i => reals 18 v i + reals 18 w i) =
            (↑(p.total+q.total:ℤ) : ℝ)/2^39 := by
    simp only [priceMean,mul_add,Finset.sum_add_distrib]
    change priceMean (reals 18 v) + priceMean (reals 18 w) = _
    rw [mean hp,mean hq,Int.cast_add,add_div]

theorem square_add (hp : p.Valid v) (hq : q.Valid w) :
        priceSquare (fun i => reals 18 v i + reals 18 w i) =
            (squareSum p q:ℝ)/2^57 := by
    have e := Packed.cross_eq (by decide : 1 < radix) hp.facts.1 hq.facts.2 (by decide)
    have f : priceSquare (fun i => reals 18 v i + reals 18 w i) =
            priceSquare (reals 18 v) + priceSquare (reals 18 w) +
                2*∑ i, rankMesh.m.w i * (reals 18 v i * reals 18 w i) := by
        rw [priceSquare,priceSquare,priceSquare,Finset.mul_sum,← Finset.sum_add_distrib,
            ← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl fun i _ => by ring
    rw [f,hp.square_eq,hq.square_eq,← e,Packed.cross,mean hp,mean hq,squareSum,cross,inner_eq]
    push_cast
    ring

def Certified (g : Pass) (x : Node) (lo hi cash : ℤ) : Prop :=
    ((lo:ℝ)/2^68 ≤ Draw.weight x.2.1 x.2.2 ∧ Draw.weight x.2.1 x.2.2 ≤ (hi:ℝ)/2^68) ∧
    (cash:ℝ)/2^68 ≤ capture.inputs.lowerIncome g x

def mirror (x : Node) : Node :=
    (⟨x.1.layer,!x.1.neg,x.1.last⟩,-x.2.2,-x.2.1)

def Both (g : Pass) (x : Node) (lo hi cash : ℤ) : Prop :=
    Certified g x lo hi cash ∧ Certified g (mirror x) lo hi cash

end Witsenhausen.Anchor.Discharge.ShapeCert.Income
