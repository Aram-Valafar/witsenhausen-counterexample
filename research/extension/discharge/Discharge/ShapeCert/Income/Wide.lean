import Discharge.ShapeCert.Income.Base

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income

open Shape Cal Gauss Set

set_option maxHeartbeats 2500000
set_option maxRecDepth 2500
set_option exponentiation.threshold 1024

structure Wide where
    a : ℕ
    b : ℕ
    c : ℕ
    d : ℕ

namespace Wide

def S : ℕ := Gauss.unit

def up (a d : ℕ) := (a+d-1)/d
def lo (p : Wide) := p.a-p.d
def hi (p : Wide) := p.b-p.c
def clean (p : Wide) : Wide := ⟨p.a-p.d,p.b-p.c,p.c-p.b,p.d-p.a⟩
def point (n : ℕ) : Wide := ⟨n,n,0,0⟩
def nat (n : ℕ) : Wide := point (n*S)
def inv (x : Wide) : Wide := ⟨S^2/x.hi,up (S^2) x.lo,0,0⟩
def times (n : ℕ) (p : Wide) : Wide := ⟨n*p.a,n*p.b,n*p.c,n*p.d⟩
def per (p : Wide) (n : ℕ) : Wide := ⟨p.a/n,up p.b n,p.c/n,up p.d n⟩

instance : Add Wide := ⟨fun x y => ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d⟩⟩
instance : Neg Wide := ⟨fun x => ⟨x.c,x.d,x.a,x.b⟩⟩
instance : Sub Wide := ⟨fun x y => x + (-y)⟩
instance : Mul Wide := ⟨fun x y =>
    ⟨(x.a*y.a+x.c*y.c)/S,up (x.b*y.b+x.d*y.d) S,
     (x.a*y.c+x.c*y.a)/S,up (x.b*y.d+x.d*y.b) S⟩⟩

def cdf (r : Gauss.Row) : Wide := ⟨r.pl,r.ph,0,0⟩
def pdf (r : Gauss.Row) : Wide := ⟨r.fl,r.fh,0,0⟩
def loc (i : ℤ) := if i < 0 then -(nat i.natAbs).per 8192 else (nat i.natAbs).per 8192

def power (x : Wide) : ℕ → Wide
    | 0 => nat 1
    | n+1 => x.power n * x

def extent (x : Wide) := point (x.hi-x.lo)

def sum (f : ℕ → Wide) : ℕ → Wide
    | 0 => nat 0
    | n+1 => sum f n + f n

def int (j : ℤ) := if j < 0 then -(nat j.natAbs) else nat j.natAbs

def fromSpan (x : Span) : Wide :=
    ⟨x.lo.toNat, x.hi.toNat, (-x.hi).toNat, (-x.lo).toNat⟩

noncomputable def val (n : ℕ) := (n:ℝ)/S

def Holds (p : Wide) (x : ℝ) : Prop :=
    ∃ u v : ℝ, x*S = u-v ∧ u ∈ Icc (p.a:ℝ) p.b ∧ v ∈ Icc (p.c:ℝ) p.d

theorem pos : (0:ℝ) < S := by exact_mod_cast (by decide : 0 < S)

variable {p q : Wide} {x y : ℝ}

theorem Holds.bounds (h : p.Holds x) :
        (p.a:ℝ)-p.d ≤ x*S ∧ x*S ≤ (p.b:ℝ)-p.c := by
    obtain ⟨u,v,e,a,b⟩ := h
    rw [e]
    exact ⟨sub_le_sub a.1 b.2,sub_le_sub a.2 b.1⟩

theorem floor (a : ℕ) {b : ℕ} (hb : 0 < b) : ((a/b:ℕ):ℝ) ≤ (a:ℝ)/b := by
    rw [le_div_iff₀ (by exact_mod_cast hb : (0:ℝ) < b)]
    exact_mod_cast Nat.div_mul_le_self a b

theorem ceil (a : ℕ) {b : ℕ} (hb : 0 < b) : (a:ℝ)/b ≤ up a b := by
    rw [div_le_iff₀ (by exact_mod_cast hb : (0:ℝ) < b)]
    have m := Nat.mod_add_div (a+b-1) b
    have e := Nat.mod_lt (a+b-1) hb
    have t : a ≤ up a b * b := by
        rw [mul_comm,up]
        omega
    exact_mod_cast t

theorem cover {p q : ℕ} (h : x*S ∈ Icc (p:ℝ) q) :
        (Wide.mk p q 0 0).Holds x :=
    ⟨x*S,0,by simp,h,by simp⟩

theorem point_ok (n : ℕ) : (point n).Holds (val n) :=
    cover (by rw [val,div_mul_cancel₀ _ pos.ne']; exact ⟨le_rfl,le_rfl⟩)

theorem nat_ok (n : ℕ) : (nat n).Holds n :=
    cover (by rw [Nat.cast_mul]; exact ⟨le_rfl,le_rfl⟩)

theorem Holds.add (a : p.Holds x) (b : q.Holds y) : (p+q).Holds (x+y) := by
    obtain ⟨u,v,e,l,r⟩ := a
    obtain ⟨s,t,g,c,d⟩ := b
    refine ⟨u+s,v+t,by rw [add_mul,e,g]; ring,?_,?_⟩
    · change u+s ∈ Icc (↑(p.a+q.a:ℕ):ℝ) ↑(p.b+q.b:ℕ)
      rw [Nat.cast_add,Nat.cast_add]
      exact ⟨add_le_add l.1 c.1,add_le_add l.2 c.2⟩
    change v+t ∈ Icc (↑(p.c+q.c:ℕ):ℝ) ↑(p.d+q.d:ℕ)
    rw [Nat.cast_add,Nat.cast_add]
    exact ⟨add_le_add r.1 d.1,add_le_add r.2 d.2⟩

theorem Holds.neg (a : p.Holds x) : (-p).Holds (-x) := by
    obtain ⟨u,v,e,l,r⟩ := a
    exact ⟨v,u,by rw [neg_mul,e,neg_sub],r,l⟩

theorem Holds.sub (a : p.Holds x) (b : q.Holds y) : (p-q).Holds (x-y) := by
    rw [sub_eq_add_neg]
    exact a.add b.neg

theorem Holds.times (a : p.Holds x) (n : ℕ) : (times n p).Holds (n*x) := by
    obtain ⟨u,v,e,l,r⟩ := a
    refine ⟨n*u,n*v,by rw [mul_assoc,e,mul_sub],?_,?_⟩
    · simp only [Wide.times,Nat.cast_mul]
      exact ⟨mul_le_mul_of_nonneg_left l.1 (by positivity),
          mul_le_mul_of_nonneg_left l.2 (by positivity)⟩
    simp only [Wide.times,Nat.cast_mul]
    exact ⟨mul_le_mul_of_nonneg_left r.1 (by positivity),
        mul_le_mul_of_nonneg_left r.2 (by positivity)⟩

private theorem div_range {i j n : ℕ} {x : ℝ} (h : x ∈ Icc (i:ℝ) j) (hn : 0 < n) :
        x/n ∈ Icc (↑(i/n:ℕ):ℝ) (up j n) :=
    ⟨(floor i hn).trans (div_le_div_of_nonneg_right h.1 (by positivity)),
        (div_le_div_of_nonneg_right h.2 (by positivity)).trans (ceil j hn)⟩

theorem Holds.per (a : p.Holds x) {n : ℕ} (hn : 0 < n) : (p.per n).Holds (x/n) := by
    obtain ⟨u,v,e,l,r⟩ := a
    exact ⟨u/n,v/n,by rw [div_mul_eq_mul_div,e,sub_div],div_range l hn,div_range r hn⟩

private theorem product {i j k l : ℕ} (a : x ∈ Icc (i:ℝ) j) (b : y ∈ Icc (k:ℝ) l) :
        x*y ∈ Icc (↑(i*k:ℕ):ℝ) ↑(j*l:ℕ) := by
    rw [Nat.cast_mul,Nat.cast_mul]
    exact ⟨mul_le_mul a.1 b.1 (by positivity) ((Nat.cast_nonneg _).trans a.1),
        mul_le_mul a.2 b.2 ((Nat.cast_nonneg _).trans b.1) (by positivity)⟩

private theorem combine {i j k l : ℕ} (a : x ∈ Icc (i:ℝ) j) (b : y ∈ Icc (k:ℝ) l) :
        (x+y)/S ∈ Icc (↑((i+k)/S:ℕ):ℝ) (up (j+l) S) := by
    apply div_range _ (by decide)
    rw [Nat.cast_add,Nat.cast_add]
    exact ⟨add_le_add a.1 b.1,add_le_add a.2 b.2⟩

theorem Holds.mul (a : p.Holds x) (b : q.Holds y) : (p*q).Holds (x*y) := by
    obtain ⟨u,v,e,l,r⟩ := a
    obtain ⟨s,t,g,c,d⟩ := b
    refine ⟨_,_,?_,combine (product l c) (product r d),combine (product l d) (product r c)⟩
    rw [← sub_div,eq_div_iff pos.ne',mul_assoc (x*y),mul_mul_mul_comm x y (S:ℝ) (S:ℝ)]
    rw [e,g]
    ring

theorem Holds.power (a : p.Holds x) (n : ℕ) : (p.power n).Holds (x^n) := by
    induction n with
    | zero => simpa only [Nat.cast_one,pow_zero] using nat_ok 1
    | succ n ih => rw [pow_succ]; exact ih.mul a

theorem sum_ok {f : ℕ → Wide} {g : ℕ → ℝ} (n : ℕ)
        (hf : ∀ i < n, (f i).Holds (g i)) :
        (sum f n).Holds (∑ i ∈ Finset.range n, g i) := by
    induction n with
    | zero => simpa only [Nat.cast_zero,Finset.range_zero,Finset.sum_empty] using nat_ok 0
    | succ n ih =>
        rw [Finset.sum_range_succ]
        exact (ih fun i h => hf i (by omega)).add (hf n (by omega))

private theorem cut (i j : ℕ) :
        (↑(i-j:ℕ):ℝ) = max ((i:ℝ)-j) 0 := by
    rcases le_total i j with h|h
    · rw [Nat.sub_eq_zero_of_le h,Nat.cast_zero,max_eq_right]
      exact sub_nonpos.mpr (Nat.cast_le.mpr h)
    rw [Nat.cast_sub h,max_eq_left]
    exact sub_nonneg.mpr (Nat.cast_le.mpr h)

private theorem pos_neg (z : ℝ) : z = max z 0 - max (-z) 0 := by
    rcases le_total 0 z with h|h
    · rw [max_eq_left h,max_eq_right (neg_nonpos.mpr h),sub_zero]
    rw [max_eq_right h,max_eq_left (neg_nonneg.mpr h),zero_sub,neg_neg]

theorem Holds.clean (a : p.Holds x) : p.clean.Holds x := by
    obtain ⟨l,r⟩ := a.bounds
    refine ⟨_,_,pos_neg _,?_,?_⟩
    · simp only [Wide.clean,cut]
      exact ⟨max_le_max l le_rfl,max_le_max r le_rfl⟩
    simp only [Wide.clean,cut]
    exact ⟨max_le_max (by linarith only [r]) le_rfl,max_le_max (by linarith only [l]) le_rfl⟩

theorem fromSpan_ok {q : Span} (h : q.Holds x) : (fromSpan q).Holds x := by
    have l : (q.lo:ℝ) ≤ x*S := (div_le_iff₀ pos).mp (by
        simpa only [Span.val,Span.one,Int.cast_natCast] using h.1)
    have r : x*S ≤ (q.hi:ℝ) := (le_div_iff₀ pos).mp (by
        simpa only [Span.val,Span.one,Int.cast_natCast] using h.2)
    have c (j : ℤ) : (j.toNat:ℝ) = max (j:ℝ) 0 := by
        rcases le_total 0 j with e|e
        · rw [max_eq_left (Int.cast_nonneg.mpr e)]
          exact_mod_cast Int.toNat_of_nonneg e
        rw [Int.toNat_of_nonpos e,Nat.cast_zero,max_eq_right (Int.cast_nonpos.mpr e)]
    refine ⟨_,_,pos_neg _,?_,?_⟩
    · simp only [fromSpan,c]
      exact ⟨max_le_max l le_rfl,max_le_max r le_rfl⟩
    simp only [fromSpan,c,Int.cast_neg]
    exact ⟨max_le_max (neg_le_neg r) le_rfl,max_le_max (neg_le_neg l) le_rfl⟩

theorem Holds.lower (h : p.Holds x) (hp : 0 < p.lo) : val p.lo ≤ x := by
    have e : p.d ≤ p.a := by unfold lo at hp; omega
    rw [val,div_le_iff₀ pos,lo,Nat.cast_sub e]
    exact h.bounds.1

theorem Holds.pos (h : p.Holds x) (hp : 0 < p.lo) : 0 < x :=
    (div_pos (Nat.cast_pos.mpr hp) Wide.pos).trans_le (h.lower hp)

theorem Holds.upper (h : p.Holds x) : x ≤ val p.hi := by
    rw [val,le_div_iff₀ Wide.pos,hi,cut]
    exact h.bounds.2.trans (le_max_left _ _)

theorem Holds.inv (a : p.Holds x) (hp : 0 < p.lo) : p.inv.Holds (1/x) := by
    have hx := a.pos hp
    have u : 0 < p.hi := Nat.cast_pos.mp
        ((div_pos_iff_of_pos_right Wide.pos).mp (hx.trans_le a.upper))
    have e (i : ℕ) (hi : 0 < i) : 1 / val i * S = (↑(S^2:ℕ):ℝ) / i := by
        have e := Wide.pos
        unfold val
        rw [Nat.cast_pow]
        field_simp
    refine cover ⟨?_,?_⟩
    · have v := mul_le_mul_of_nonneg_right (one_div_le_one_div_of_le hx a.upper) Wide.pos.le
      rw [e _ u] at v
      exact (floor _ u).trans v
    have v := mul_le_mul_of_nonneg_right
        (one_div_le_one_div_of_le (div_pos (Nat.cast_pos.mpr hp) Wide.pos) (a.lower hp))
        Wide.pos.le
    change 1 / x * S ≤ 1 / val p.lo * S at v
    rw [e _ hp] at v
    exact v.trans (ceil _ hp)

theorem int_ok (j : ℤ) : (int j).Holds j := by
    unfold int
    split
    · rename_i h
      have e : (j:ℝ) = -(j.natAbs:ℝ) := by exact_mod_cast (by omega : j = -(j.natAbs:ℤ))
      rw [e]
      exact (nat_ok _).neg
    have e : (j:ℝ) = (j.natAbs:ℝ) := by
        have z := congrArg (fun x : ℤ => (x:ℝ)) (by omega : j = (j.natAbs:ℤ))
        simpa only [Int.cast_natCast] using z
    rw [e]
    exact nat_ok _

theorem loc_ok (j : ℤ) : (loc j).Holds (coord j) := by
    have e : loc j = (int j).per 8192 := by
        unfold loc int
        split <;> rfl
    rw [e,coord]
    simpa only [Nat.cast_ofNat] using (int_ok j).per (by decide : 0 < 8192)

theorem pdf_ok {r : Gauss.Row} (h : r.Contains x) : (pdf r).Holds (sourcePDF x) := cover h.1

theorem cdf_ok {r : Gauss.Row} (h : r.Contains x) : (cdf r).Holds (F x) := cover h.2

end Wide

end Witsenhausen.Anchor.Discharge.ShapeCert.Income
