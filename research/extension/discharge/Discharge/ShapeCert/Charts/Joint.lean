import Discharge.ShapeCert.Trials.Paired

/-!
# Two-sided tests at a shared cut

Each marked point records the smallest grade at which it participates.
A triangle of three rays is tested once, at the more restrictive grade
allowed by both marks. The same weights pay for the reflected cut.
-/

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Charts

open Shape Transform.Fixed.Debit

set_option maxHeartbeats 1500000

structure Mark where
    point : Transform.Fixed.Debit.Point
    grade : Grade

abbrev Trace := List Mark

def vertices (s : Trace) (h : Grade) : Set Vertex :=
    {v | ∃ x ∈ s, ratio x.grade ≤ ratio h ∧ x.point.vertex = v}

structure Side where
    receive : Trace
    demand : Trace

def Pays (j : ℤ) (x y : Trace) : Prop :=
    ∀ h, ∀ v ∈ vertices x h, ∀ w ∈ vertices y h,
        Dual capture.book (capture.price j).bid h v.mass w.mass (v.debt + w.debt)

structure Joint (j : ℤ) (x y : Side) : Prop where
    front : Pays j x.demand y.receive
    back : Pays j x.receive y.demand

def level (x y : Mark) :=
    if ratio x.grade ≤ ratio y.grade then y.grade else x.grade

theorem level_le {x y : Mark} {h : Grade} (a : ratio x.grade ≤ ratio h)
        (b : ratio y.grade ≤ ratio h) : ratio (level x y) ≤ ratio h := by
    unfold level
    split <;> assumption

private theorem wider {a b : Grade} (le : ratio a ≤ ratio b) {s : ℤ}
        (p : qualifies a s = true) : qualifies b s = true := by
    simp only [qualifies, decide_eq_true_eq] at p ⊢
    have hp : 0 ≤ ratio a := by cases a <;> decide
    have h0 : 0 ≤ s := by
        by_contra! hn
        have r := mul_nonpos_of_nonneg_of_nonpos hp hn.le
        linarith only [p.2,r,hn]
    have h1 : 0 ≤ 2^24 - s := by
        by_contra! hn
        have r := mul_nonpos_of_nonneg_of_nonpos hp hn.le
        linarith only [p.1,r,hn]
    exact ⟨p.1.trans (mul_le_mul_of_nonneg_right le h1),
        p.2.trans (mul_le_mul_of_nonneg_right le h0)⟩

private theorem monotone {u : Mixture} {x y : Transform.Fixed.Debit.Point} {p : ℤ} {a b : Grade}
        (le : ratio a ≤ ratio b) (v : u.fits x y p a = true) :
        u.fits x y p b = true := by
    simp only [Mixture.fits,Bool.and_eq_true] at v ⊢
    obtain ⟨⟨⟨⟨p,r⟩,⟨q,s⟩⟩,⟨d,t⟩⟩,e⟩ := v
    exact ⟨⟨⟨⟨p,wider le r⟩,⟨q,wider le s⟩⟩,⟨d,wider le t⟩⟩,e⟩

def opposite (u : Mixture) : Mixture := ⟨fun i => (u.ray i).flip,u.weight⟩

private theorem reflected {u : Mixture} {x y : Transform.Fixed.Debit.Point} {p : ℤ} {a : Grade}
        (v : u.fits x y p a = true) : (opposite u).fits y x p a = true := by
    simp only [Mixture.fits, Bool.and_eq_true, qualifies, decide_eq_true_eq, opposite,
        Rate.flip, sub_sub_cancel, Mixture.fee] at v ⊢
    obtain ⟨⟨⟨⟨p,r,s⟩,⟨q,t,w⟩⟩,⟨d,u,v⟩⟩,l,h,z,f⟩ := v
    rw [add_comm y.debt,add_comm y.mass]
    exact ⟨⟨⟨⟨p,s,r⟩,⟨q,w,t⟩⟩,⟨d,v,u⟩⟩,h,l,z,f⟩

def Receipt (j : ℤ) (x y : Mark) : Prop :=
    ∃ u : Mixture, (∀ i, ∃ k, Paired (u.ray i) j k) ∧
        u.fits x.point y.point (capture.price j).impulse (level x y) = true

theorem both {j : ℤ} {s t : Trace} (pr : ∀ x ∈ s, ∀ y ∈ t, Receipt j x y) :
        Pays j s t ∧ Pays (-j) t s := by
    constructor
    · rintro h _ ⟨x,hx,ax,rfl⟩ _ ⟨y,hy,ay,rfl⟩
      obtain ⟨u,v,f⟩ := pr x hx y hy
      choose k hk using v
      exact u.valid k (fun i => (hk i).direct) (monotone (level_le ax ay) f)
    rintro h _ ⟨y,hy,ay,rfl⟩ _ ⟨x,hx,ax,rfl⟩
    obtain ⟨u,v,f⟩ := pr x hx y hy
    choose k hk using v
    apply (opposite u).valid (fun i => Transform.Fixed.opposite (k i))
        (fun i => (hk i).reverse)
    have hi : (capture.price (-j)).impulse = (capture.price j).impulse := by
        change capture.impulse (-j).natAbs = capture.impulse j.natAbs
        rw [Int.natAbs_neg]
    rw [hi]
    exact reflected (monotone (level_le ax ay) f)

/-- The three indices have eight bits each. A weight is a number of
units of mass 2⁻⁶⁸. Index validity is checked even at a zero weight. -/
def slot (w i : ℕ) := (w >>> (77*i)) % 256

def unpack (q : List Rate) (w : ℕ) : Mixture :=
    ⟨fun i => q.getD (slot w i.val) ⟨0,0,0⟩,
        fun i => ((w >>> (77*i.val+8)) % 2^69 : ℕ)⟩

def check (q : List Rate) (p : ℤ) (w : ℕ) (x y : Mark) : Bool :=
    Nat.blt (slot w 0) q.length && Nat.blt (slot w 1) q.length &&
    Nat.blt (slot w 2) q.length &&
    (unpack q w).fits x.point y.point p (level x y)

theorem receipt {q : List Rate} {j p : ℤ} {w : ℕ} {x y : Mark}
        (rates : ∀ v ∈ q, ∃ k, Paired v j k)
        (cash : (capture.price j).impulse = p)
        (ok : check q p w x y = true) : Receipt j x y := by
    simp only [check, Bool.and_eq_true, Nat.blt_eq] at ok
    refine ⟨unpack q w,?_,by rw [cash]; exact ok.2⟩
    intro i
    have u : slot w i.val < q.length := by
        fin_cases i
        · exact ok.1.1.1
        · exact ok.1.1.2
        exact ok.1.2
    apply rates
    change q.getD (slot w i.val) _ ∈ q
    simp only [List.getD, List.getElem?_eq_getElem u, Option.getD_some]
    exact List.getElem_mem _

def pairs (q : List Rate) (p : ℤ) (w : ℕ) (xs ys : Trace) : Bool :=
    xs.zipIdx.all fun (x,i) =>
        ys.zipIdx.all fun (y,j) =>
            check q p (w >>> (231 * (i * ys.length + j))) x y

theorem passes {q : List Rate} {j p : ℤ} {w : ℕ} {xs ys : Trace}
        (rates : ∀ v ∈ q, ∃ k, Paired v j k)
        (cash : (capture.price j).impulse = p)
        (ok : pairs q p w xs ys = true) :
        Pays j xs ys ∧ Pays (-j) ys xs := by
    apply both
    intro x hx y hy
    obtain ⟨i,hi,hxi⟩ := List.mem_iff_getElem.mp hx
    obtain ⟨j,hj,hyj⟩ := List.mem_iff_getElem.mp hy
    rw [pairs,List.all_eq_true] at ok
    have u := ok (x,i) (by
        rw [List.mk_mem_zipIdx_iff_getElem?,List.getElem?_eq_getElem hi,hxi])
    simp only [List.all_eq_true] at u
    exact receipt rates cash (u (y,j) (by
        rw [List.mk_mem_zipIdx_iff_getElem?,List.getElem?_eq_getElem hj,hyj]))

end Witsenhausen.Anchor.Discharge.ShapeCert.Charts
