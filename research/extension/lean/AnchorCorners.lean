import AnchorPrices

/-! Physical coordinates, four-corner interpolation and integer tables for
the center certificate. The two position orientations have separate prefix scores. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace CGrid

open Tariff Mesh

structure Cell where
    i : Fin 1664
    j : Fin 29

def Cell.left (c : Cell) : ℝ := ((c.i.val:ℝ)-832)/32
def Cell.right (c : Cell) := c.left + 1/32
def Cell.mid (c : Cell) := c.left + 1/64
def Cell.pos (c : Cell) : Corner → ℝ := ![c.left,c.left,c.right,c.right]
def Cell.follows (a b : Cell) := a.i.val + 122 ≤ b.i.val

abbrev Tag := Fin 12
def tag (k : ℕ) : Tag := ⟨k%12,Nat.mod_lt _ (by decide)⟩

theorem tag_val (k : Tag) : tag k.val = k :=
    Fin.ext (Nat.mod_eq_of_lt k.isLt)

structure Table where
    row : Fin 29 → Tariff
    mass : Fin 2688 → ℕ
    rate : Fin 1664 → Tag → ℕ
    left : Cell → Tag → Corner → ℤ
    right : Cell → Tag → Corner → ℤ
    charge : Fin 1664 → Fin 1664 → Tag → Tag → Corner → Corner → ℤ

def Table.w (D : Table) (i : ℤ) : ℕ :=
    if h : (i+1344).toNat < 2688 then D.mass ⟨(i+1344).toNat,h⟩ else 0

def Table.p (D : Table) (c : Cell) (k : Tag) : ℝ := D.rate c.i k / (2:ℝ)^18
def Table.L (D : Table) (c : Cell) (k : Tag) (a : Corner) : ℝ := D.left c k a / (2:ℝ)^43
def Table.R (D : Table) (c : Cell) (k : Tag) (a : Corner) : ℝ := D.right c k a / (2:ℝ)^43
def Table.Q (D : Table) (c e : Cell) (k l : Tag) (a b : Corner) : ℝ :=
    D.charge c.i e.i k l a b / (2:ℝ)^43

def Table.h (D : Table) (c : Cell) : Corner → ℝ :=
    let r := D.row c.j
    ![r.lo,r.hi,r.lo,r.hi]

variable {D : Table} {i j : Cell} {a b h k : ℝ}

theorem Cell.pos_mem (i : Cell) (x : Corner) : i.pos x ∈ Icc i.left i.right := by
    have t : i.left ≤ i.right := by unfold right; linarith
    fin_cases x <;> simp [pos,t]

theorem Table.h_mem (D : Table) (i : Cell) (v : (D.row i.j).Valid) (x : Corner) :
        D.h i x ∈ Icc (D.row i.j).lo (D.row i.j).hi := by
    fin_cases x <;> simp [Table.h,v.lt.le]

theorem Table.p_nn (D : Table) (i : Cell) (t : Tag) : 0 ≤ D.p i t := by
    unfold Table.p
    positivity

theorem Cell.mid_bounds (ha : a ∈ Icc i.left i.right) : |i.mid-a| ≤ 1/64 := by
    unfold mid
    have := ha.2
    unfold right at this
    exact abs_le.mpr ⟨by linarith, by linarith [ha.1]⟩

theorem Cell.index_order (ha : a ∈ Icc i.left i.right) (hb : b ∈ Icc j.left j.right)
        (l : 61/16 < b-a) : i.follows j := by
    have z := hb.2
    have y := ha.1
    unfold Cell.right Cell.left at z
    unfold Cell.left at y
    have r : (i.i.val:ℝ) + 121 < j.i.val := by linarith
    have t : i.i.val + 121 < j.i.val := by exact_mod_cast r
    unfold follows
    omega

theorem Cell.mid_order (e : i.follows j) : i.mid ≤ j.mid := by
    have h : i.i.val ≤ j.i.val := by unfold follows at e; omega
    have : (i.i.val:ℝ) ≤ j.i.val := by exact_mod_cast h
    unfold mid left
    linarith

def mix (u v : ℝ) (hu : u ∈ Icc (0:ℝ) 1) (hv : v ∈ Icc (0:ℝ) 1) :
        Center.Mix Corner where
    w := ![(1-u)*(1-v),(1-u)*v,u*(1-v),u*v]
    positive x := by
        have a := sub_nonneg.mpr hu.2
        have b := sub_nonneg.mpr hv.2
        fin_cases x
        · exact mul_nonneg a b
        · exact mul_nonneg a hv.1
        · exact mul_nonneg hu.1 b
        · exact mul_nonneg hu.1 hv.1
    mass := by simp [Corner,Fin.sum_univ_succ]; ring

structure Box (D : Table) (i : Cell) (a h : ℝ) : Prop where
    pos : a ∈ Icc i.left i.right
    ht : h ∈ Icc (D.row i.j).lo (D.row i.j).hi

structure Interpolates (D : Table) (i : Cell) (a h : ℝ)
        (m : Center.Mix Corner) : Prop extends Box D i a h where
    pos_eq : m.avg i.pos = a
    ht_eq : m.avg (D.h i) = h

theorem Box.mix_exists (v : (D.row i.j).Valid) (e : Box D i a h) :
        ∃ m, Interpolates D i a h m := by
    let r := D.row i.j
    let u := 32*(a-i.left)
    let t := (h-r.lo)/(r.hi-r.lo)
    have hu : u ∈ Icc (0:ℝ) 1 := by
        have R := e.pos.2
        unfold Cell.right at R
        unfold u
        exact ⟨by linarith [e.pos.1], by linarith⟩
    have p : 0 < r.hi-r.lo := sub_pos.mpr v.lt
    have ht : t ∈ Icc (0:ℝ) 1 :=
        ⟨div_nonneg (sub_nonneg.mpr e.ht.1) p.le,
            (div_le_one p).mpr (sub_le_sub_right e.ht.2 _)⟩
    refine ⟨mix u t hu ht,e,?_,?_⟩
    · simp [Center.Mix.avg,Corner,mix,Cell.pos,Fin.sum_univ_succ,Cell.right,u]
      ring
    · have eq : t*(r.hi-r.lo) = h-r.lo := div_mul_cancel₀ _ p.ne'
      simp [Center.Mix.avg,Corner,mix,Table.h,Fin.sum_univ_succ]
      unfold r at eq
      linarith

variable {m n : Center.Mix Corner}

theorem Interpolates.variance (e : Interpolates D i a h m) :
        m.avg (fun l => (i.pos l-a)^2) / 25 ≤ centerDebit := by
    have v := m.variance i.pos _ _ i.pos_mem
    rw [e.pos_eq,Cell.right,add_sub_cancel_left] at v
    unfold centerDebit
    linarith

theorem Interpolates.parabola (e : Interpolates D i a h m)
        (v : (D.row i.j).Valid) (x : ℝ) (w : Corner → ℝ)
        (u : ∀ l, w l ≤ (D.row i.j).near (D.h i l) (x-i.pos l)) :
        m.avg w ≤ (D.row i.j).near h (x-a) + centerDebit := by
    have l := m.mono fun t => (u t).trans (min_le_left _ _)
    have r := m.mono fun t => (u t).trans (min_le_right _ _)
    rw [Center.Mix.const] at l
    rw [Center.Mix.add,Center.Mix.scale,Center.Mix.squared,e.pos_eq,e.ht_eq] at r
    have p : 0 ≤ m.avg (fun l => (i.pos l-a)^2) := by
        unfold Center.Mix.avg
        exact Finset.sum_nonneg fun t _ => mul_nonneg (m.positive _) (sq_nonneg _)
    rw [near, ← min_add_add_right]
    exact le_min (by linarith [show 0 ≤ centerDebit by norm_num [centerDebit]])
        (by linarith [e.variance,mul_le_mul_of_nonneg_right v.cap p])

theorem positive_square (x y : ℝ) :
        max x 0 ^ 2 ≤ max y 0 ^ 2 + 2*max y 0*(x-y) + (x-y)^2 := by
    rcases le_total 0 x with l|l <;> rcases le_total 0 y with r|r
    · rw [max_eq_left l,max_eq_left r]; linarith
    · rw [max_eq_left l,max_eq_right r]; nlinarith
    · rw [max_eq_right l,max_eq_left r]; nlinarith [sq_nonneg x]
    · rw [max_eq_right l,max_eq_right r]; nlinarith [sq_nonneg (x-y)]

theorem Interpolates.ray (e : Interpolates D i a h m) (v : (D.row i.j).Valid)
        (x s : ℝ) (hs : s^2 = 1) :
        m.avg (fun l => (D.row i.j).ray (D.h i l) (s*(x-i.pos l))) ≤
            (D.row i.j).ray h (s*(x-a)) + centerDebit := by
    let r := D.row i.j
    let u := r.radius-s*(x-a)
    let w l := r.ray (D.h i l) (s*(x-i.pos l))
    have near_eq (z t : ℝ) : r.near z (s*t) = r.near z t := by
        rw [near,near,mul_pow,hs,one_mul]
    change m.avg w ≤ min (r.near h (s*(x-a))) (0.305+max u 0 ^ 2/25) + centerDebit
    rw [near_eq, ← min_add_add_right]
    refine le_min (e.parabola v x w (fun l => (ray_le _ _ _).trans_eq (near_eq _ _))) ?_
    have y (l : Corner) : w l ≤ (0.305 + max u 0 ^ 2/25) +
            (2*max u 0*s/25)*(i.pos l-a) + (1/25)*(i.pos l-a)^2 := by
        have z := positive_square (r.radius-s*(x-i.pos l)) u
        rw [show r.radius-s*(x-i.pos l)-u = s*(i.pos l-a) by unfold u; ring,
            mul_pow s,hs] at z
        exact (min_le_right _ _).trans (by linarith)
    have y' := m.mono y
    simp only [Center.Mix.add,Center.Mix.scale,Center.Mix.sub,Center.Mix.const,e.pos_eq,
        sub_self,mul_zero,add_zero] at y'
    linarith [e.variance]

theorem Interpolates.ray_right (e : Interpolates D i a h m) (v : (D.row i.j).Valid)
        (x : ℝ) : m.avg (fun l => (D.row i.j).ray (D.h i l) (x-i.pos l)) ≤
        (D.row i.j).ray h (x-a) + centerDebit := by
    simpa only [one_mul] using e.ray v x 1 (by norm_num)

theorem Interpolates.ray_left (e : Interpolates D i a h m) (v : (D.row i.j).Valid)
        (x : ℝ) : m.avg (fun l => (D.row i.j).ray (D.h i l) (i.pos l-x)) ≤
        (D.row i.j).ray h (a-x) + centerDebit := by
    simpa only [neg_one_mul,neg_sub] using e.ray v x (-1) (by norm_num)

def Table.short (D : Table) (i j : Cell) :=
    decide (j.right-i.left ≤ (D.row i.j).reach + (D.row j.j).reach)

theorem Table.separate (e : D.short i j = false) :
        i.right + (D.row i.j).radius ≤ j.left - (D.row j.j).radius := by
    simp only [short,decide_eq_false_iff_not,not_le,Cell.right] at e
    unfold Cell.right radius
    linarith

theorem Table.fits (D : Table) (u : a ∈ Icc i.left i.right) (t : b ∈ Icc j.left j.right) :
        Fits (D.row i.j) (D.row j.j) (D.short i j) a b := by
    constructor
    · intro y
      simp only [short,decide_eq_true_eq] at y
      linarith [u.1,t.2]
    · intro y
      linarith [Table.separate y,u.2,t.1]

theorem Interpolates.between (e : Interpolates D i a h m) (f : Interpolates D j b k n)
        (v : (D.row i.j).Valid) (z : (D.row j.j).Valid) (x : ℝ) :
        m.pair n (fun l r => (D.row i.j).between (D.row j.j) (D.short i j)
            (D.h i l) (D.h j r) (i.pos l) (j.pos r) x) ≤
        (D.row i.j).between (D.row j.j) (D.short i j) h k a b x + centerDebit := by
    cases hs : D.short i j
    · simp only [Tariff.between,Bool.false_eq_true,if_false,Center.Mix.pair,
          Center.Mix.sub,Center.Mix.add,Center.Mix.const]
      have u := Table.separate hs
      rcases le_total (i.right+(D.row i.j).radius) x with y|y
      · have p (t : Corner) : (D.row i.j).ray (D.h i t) (x-i.pos t) = 0.305 :=
            v.plateau (D.h_mem i v t) (by linarith [(i.pos_mem t).2])
        simp_rw [p,Center.Mix.const,v.plateau e.ht (by linarith [e.pos.2] :
            (D.row i.j).radius ≤ x-a)]
        linarith [f.ray_left z x]
      · have p (t : Corner) : (D.row j.j).ray (D.h j t) (j.pos t-x) = 0.305 :=
            z.plateau (D.h_mem j z t) (by linarith [(j.pos_mem t).1])
        simp_rw [p,Center.Mix.const,z.plateau f.ht (by linarith [f.pos.1] :
            (D.row j.j).radius ≤ b-x)]
        linarith [e.ray_right v x]
    · simp only [Tariff.between,if_true,Center.Mix.pair,← min_add_add_right]
      apply le_min
      · apply e.parabola v
        intro l
        exact (n.mono fun r => min_le_left _ _).trans_eq (n.const _)
      · have sym (l : Corner) : (D.row j.j).near (D.h j l) (j.pos l-x) =
                (D.row j.j).near (D.h j l) (x-j.pos l) := by
            unfold near
            rw [sub_sq_comm]
        rw [show (D.row j.j).near k (b-x) = (D.row j.j).near k (x-b) by
            unfold near; rw [sub_sq_comm]]
        refine le_trans (m.mono fun l => n.mono fun r =>
            (min_le_right _ _).trans_eq (sym r)) ?_
        rw [Center.Mix.const]
        exact f.parabola z x _ (fun _ => le_rfl)

def BinaryChecks (D : Table) : Prop :=
    ∀ i j : Cell, i.follows j → ∀ p q : Tag,
    ∀ d ∈ Icc (j.left-i.right) (j.right-i.left),
    ∃ K l : ℝ, 0 ≤ K ∧ ∀ x y : Corner,
        D.Q i j p q x y + K*(1/32)^2/4 ≤
            cross d (D.p i p) (D.p j q) + l*(j.pos y-i.pos x-d) +
                K/2*(j.pos y-i.pos x-d)^2

theorem Interpolates.binary (e : Interpolates D i a h m) (f : Interpolates D j b k n)
        (c : BinaryChecks D) (d : i.follows j) (p q : Tag) :
        m.pair n (D.Q i j p q) ≤ cross (b-a) (D.p i p) (D.p j q) := by
    obtain ⟨K,s,y,u⟩ := c i j d p q (b-a) ⟨by linarith [e.pos.2,f.pos.1],
        by linarith [e.pos.1,f.pos.2]⟩
    have t := m.gap_price n i.pos j.pos i.left j.left (1/32) K s
        (cross (b-a) (D.p i p) (D.p j q)) i.pos_mem j.pos_mem y
        (fun x z => D.Q i j p q x z + K*(1/32)^2/4)
        (by rw [f.pos_eq,e.pos_eq]; exact u)
    simpa only [add_sub_cancel_right] using t

end CGrid

end

end Witsenhausen.Anchor
