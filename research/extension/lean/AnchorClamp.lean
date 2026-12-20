import AnchorTieSecant

/-! A relative trace held constant outside its physical interval.
Only its values and its Lipschitz estimate enter the transport. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral

open Distance Occupied

variable {p q : Policy} {a b : Chart} {d x y r s : ℝ} {l : Bool} {n : ℕ}

def hold (r s x : ℝ) := r+min (max x 0) (s-r)

def rel (p : Policy) (l : Bool) (r s x : ℝ) :=
    trace p l r s (hold r s x) - after p l r

theorem held (o : r ≤ s) (x : ℝ) : hold r s x ∈ Icc r s := by
    unfold hold
    exact ⟨le_add_of_nonneg_right (le_min (le_max_right _ _) (sub_nonneg.mpr o)),
        le_sub_iff_add_le'.mp (min_le_right _ _)⟩

theorem hold_full (x : ℝ) (h : x ∈ Icc 0 (s-r)) : hold r s x = r+x := by
    rw [hold,max_eq_left h.1,min_eq_left h.2]

theorem rel_start (p : Policy) (l : Bool) (o : r ≤ s) : rel p l r s 0 = 0 := by
    rw [rel,hold_full 0 (left_mem_Icc.mpr (sub_nonneg.mpr o)),add_zero,trace,if_pos rfl,sub_self]

structure Flat (f : ℝ → ℝ) : Prop where
    zero : f 0 = 0
    ordered : Monotone f
    slope : ∀ x y, |f x-f y| ≤ |x-y|/23

theorem Flat.cont {f : ℝ → ℝ} (h : Flat f) : Continuous f := by
    apply LipschitzWith.continuous (K := 1)
    apply LipschitzWith.of_dist_le_mul
    intro x y
    simp only [NNReal.coe_one,one_mul,Real.dist_eq]
    linarith only [h.slope x y,abs_nonneg (x-y)]

theorem Flat.cap {f : ℝ → ℝ} (h : Flat f) (e : 0 ≤ x) : f x ∈ Icc 0 (x/23) := by
    have k := h.slope x 0
    have m := h.ordered e
    rw [h.zero] at m k
    rw [sub_zero,sub_zero,abs_of_nonneg e,abs_of_nonneg m] at k
    exact ⟨m,k⟩

theorem flat (m : Monotone (enc p l)) (h : PhysicalLip p l r s (1/23))
        (o : r < s) : Flat (rel p l r s) := by
    refine ⟨rel_start p l o.le,fun x y u => sub_le_sub ?_ le_rfl,fun x y => ?_⟩
    · exact trace_mono m o (held o.le x) (held o.le y)
        (add_le_add le_rfl (min_le_min (max_le_max u le_rfl) le_rfl))
    have e := h _ (held o.le x) _ (held o.le y)
    unfold rel
    rw [sub_sub_sub_cancel_right]
    refine e.trans ?_
    rw [hold,hold,add_sub_add_left_eq_sub,one_div,inv_mul_eq_div]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    refine (abs_min_sub_min_le_max _ _ _ _).trans (max_le (abs_max_sub_max_le_abs _ _ _) ?_)
    simp

theorem rel_here (u : Root p a) (l : Bool) (n : ℕ) :
        Flat (rel p l (a.cut l n) (a.cut l (n+1))) :=
    flat (u.equations.ordered_side l) (physical_root u l n).here (physical_root u l n).hi

theorem rel_past (u : Root p a) (l : Bool) (n : ℕ) :
        Flat (rel p l (a.prev l n) (a.cut l n)) :=
    flat (u.equations.ordered_side l) (root_lip u l n) (root_ord u l n)

theorem rel_move (p : Policy) (a : Chart) (l : Bool) (n : ℕ) (w : 0 ≤ x) :
        rel p l (a.cut l n) (a.cut l (n+1)) x =
            displacement p a l n (min x (a.len l n)) := by
    simp only [rel,hold,max_eq_left w,displacement,Chart.len]

/-! Relative profile speeds on a common source coordinate.
The global cap and the short-interval correction are kept separate. -/

def extraCap (x : ℝ) := if x ≤ 7.24 then (0:ℝ) else 25/23

def hereCap (x : ℝ) := 0.04*min x 8+extraCap x

theorem rel_speed (h : Pair p a q b d) (l : Bool) (n : ℕ) (e : 0 ≤ x) :
        |rel p l (a.cut l n) (a.cut l (n+1)) x-rel q l (b.cut l n) (b.cut l (n+1)) x| ≤
            hereCap x*Distance.scale d n := by
    rw [rel_move p a l n e,rel_move q b l n e]
    let t := Distance.scale d n
    have ht : 0 ≤ t := (scale_pos h.pos n).le
    let X := min x (a.len l n)
    let Y := min x (b.len l n)
    have i : X ∈ Icc 0 (a.len l n) :=
        ⟨le_min e ((show 0 ≤ (7.24:ℝ) by norm_num).trans (h.one.geometry l n).length),
            min_le_right _ _⟩
    have j : Y ∈ Icc 0 (b.len l n) :=
        ⟨le_min e ((show 0 ≤ (7.24:ℝ) by norm_num).trans (h.two.geometry l n).length),
            min_le_right _ _⟩
    have k : |X-Y|/23 ≤ extraCap x*t := by
        unfold extraCap
        split
        · next w =>
            have a₁ : x ≤ a.len l n := w.trans (h.one.geometry l n).length
            have b₁ : x ≤ b.len l n := w.trans (h.two.geometry l n).length
            simp only [X,Y,min_eq_left a₁,min_eq_left b₁,sub_self,abs_zero,zero_div,zero_mul]
            exact le_rfl
        have v : |X-Y| ≤ 25*t :=
            (abs_min_sub_min_le_max x _ x _).trans
                (max_le (by rw [sub_self,abs_zero]; linarith) (h.length l n))
        linarith only [v]
    let z := min X Y
    have s := min_le_left X Y
    have y := min_le_right X Y
    have w := le_min i.1 j.1
    have u := disp_lip h.one i ⟨w,s.trans i.2⟩
    have v := disp_lip h.two j ⟨w,y.trans j.2⟩
    have m := h.shape w l n (s.trans i.2) (y.trans j.2)
    have z₁ : z ≤ x := s.trans (min_le_left _ _)
    have c : |X-z|+|Y-z| = |X-Y| := by
        unfold z
        rcases le_total X Y with o|o
        · simp only [min_eq_left o,sub_self,abs_zero,zero_add,abs_sub_comm Y X]
        simp only [min_eq_right o,sub_self,abs_zero,add_zero]
    have d₁ := mul_le_mul_of_nonneg_right
        (show min z 8 ≤ min x 8 from min_le_min z₁ le_rfl) ht
    unfold hereCap
    rw [abs_le]
    constructor <;> linarith only [(abs_le.mp u).1,(abs_le.mp u).2,(abs_le.mp v).1,
        (abs_le.mp v).2,(abs_le.mp m).1,(abs_le.mp m).2,c,k,d₁]

end Lateral

namespace Lateral

open Distance Occupied

variable {p q : Policy} {a b : Chart} {d x y r s : ℝ} {l : Bool} {n : ℕ}

open Reference CentralNorm Panel

/-! The inner part of the fifth comparison is a pure translation.
On the moving piece the small mismatch is priced by the physical slope. -/

theorem fifth_move (h : Paired p a q b d) (l : Bool) :
        |a.y l-b.y l| ≤ 0.0022*d := by
    have u : |a.y l-b.y l| ≤ 2.68*d*0.000802 := h.edges.small l 4
    linarith only [h.pos,u]

theorem split_large : 7.24 < base 5-prev 5 0-1 := by
    rw [prev,if_neg (by decide),cut_zero]
    change 7.24 < (40.375:ℝ)-31.972097192235628-1
    norm_num

theorem fifth_valid (h : Root p a) (l : Bool) : Valid 5 (a.y l) (a.h l) :=
    (Panel.of_root h).basic.valid l 5

theorem core_aligned (h : Paired p a q b d) (l : Bool) {u v : ℝ}
        (i : u ∈ Icc (a.y l) (a.h l)) (j : v ∈ Icc (b.y l) (b.h l))
        (s : nominal 5 (a.y l) (a.h l) u = nominal 5 (b.y l) (b.h l) v) :
        |trace p l (a.y l) (a.h l) u-trace q l (b.y l) (b.h l) v| ≤
        (if u-a.y l ≤ 7.24 then 0.00671 else 0.110)*d := by
    have x := h.core.inner.2 l 5 _ _ i j s
    have y : |phase a.toSix l-phase b.toSix l| ≤ 2.68*d*1.2e-6 := by
        cases l <;> simpa only [phase,Bool.false_eq_true,if_true,if_false,neg_sub_neg,
            abs_sub_comm (midpoint b.toFirst)] using h.core.phase
    have z : net (shapeRow 5 (nominal 5 (a.y l) (a.h l) u)) ≤
            if u-a.y l ≤ 7.24 then 0.002501 else 0.041001 := by
        split
        · next e =>
            have t : u ≤ a.y l+(base 5-prev 5 0-1) := by linarith only [split_large,e]
            have k : nominal 5 (a.y l) (a.h l) u ≤ base 5-1 := by
                simp only [nominal,show (5:Index) ≠ 0 by decide,if_false,if_pos t]
                linarith only [t]
            simp only [shapeRow,show (5:Index) ≠ 0 by decide,if_false,if_pos k]
            exact le_rfl
        by_cases t : nominal 5 (a.y l) (a.h l) u ≤ base 5-1 <;>
            simp only [shapeRow,show (5:Index) ≠ 0 by decide,if_false,t,if_true]
        · exact (show (0.002501:ℝ) ≤ 0.041001 by norm_num)
        exact le_rfl
    have w := x.trans (mul_le_mul_of_nonneg_left z
        (mul_nonneg (by norm_num) h.pos.le))
    change |trace p l (a.y l) (a.h l) u-phase a.toSix l-
        (trace q l (b.y l) (b.h l) v-phase b.toSix l)| ≤ _ at w
    rw [abs_le]
    by_cases k : u-a.y l ≤ 7.24 <;> simp only [k,if_true,if_false] at w ⊢ <;>
        constructor <;> linarith only [h.pos,(abs_le.mp w).1,
        (abs_le.mp w).2,(abs_le.mp y).1,(abs_le.mp y).2]

theorem short_pos (h : Root p a) (l : Bool) (e : x ∈ Icc (0:ℝ) 7.24) :
        hold (a.y l) (a.h l) x = a.y l+x ∧
        nominal 5 (a.y l) (a.h l) (a.y l+x) = prev 5 0+x := by
    obtain ⟨i,j⟩ := e
    have k : x ≤ a.h l-a.y l := by
        linarith only [j,(h.core.sides l).fifth.2,(h.core.sides l).sixth.1]
    have v : a.y l+x ≤ a.y l+(base 5-prev 5 0-1) :=
        add_le_add le_rfl (j.trans split_large.le)
    refine ⟨hold_full x ⟨i,k⟩,?_⟩
    simp only [nominal,show (5:Index) ≠ 0 by decide,if_false,if_pos v,add_sub_cancel_left]

theorem fifth_short (h : Paired p a q b d) (l : Bool) (e : x ∈ Icc (0:ℝ) 7.24) :
        |trace p l (a.y l) (a.h l) (hold (a.y l) (a.h l) x)-
         trace q l (b.y l) (b.h l) (hold (b.y l) (b.h l) x)| ≤ 0.00671*d := by
    obtain ⟨s,u⟩ := short_pos h.one l e
    obtain ⟨t,v⟩ := short_pos h.two l e
    have i := fifth_valid h.one l
    have j := fifth_valid h.two l
    have w := core_aligned h l (held (i.1.trans i.2).le x) (held (j.1.trans j.2).le x)
        (by rw [s,t,u,v])
    rwa [if_pos (show hold (a.y l) (a.h l) x-a.y l ≤ 7.24 by
        rw [s,add_sub_cancel_left]; exact e.2)] at w

theorem fifth_zero (h : Paired p a q b d) (l : Bool) :
        |after p l (a.y l)-after q l (b.y l)| ≤ 0.00671*d := by
    have e : (0:ℝ) ∈ Icc (0:ℝ) 7.24 := by constructor <;> norm_num
    have k := fifth_short h l e
    simpa only [(short_pos h.one l e).1,(short_pos h.two l e).1,add_zero,
        trace,if_pos rfl] using k

end Lateral

namespace Lateral

open Distance Occupied

variable {p q : Policy} {a b : Chart} {d x y r s : ℝ} {l : Bool} {n : ℕ}

open Panel Reference

/-! Motion on the remaining piece of the fifth layer and the
endpoint contribution to its relative displacement. -/

theorem fifth_dist (h : Paired p a q b d) (l : Bool) :
        |a.h l-b.h l| ≤ d ∧ |a.y l-b.y l| ≤ d :=
    ⟨h.edges.end_le l,by linarith only [h.pos,fifth_move h l]⟩

theorem fifth_pos (h : Paired p a q b d) (l r : Bool) {z : ℝ} (e : z ∈ Icc (0:ℝ) 1) :
        |pos 5 r (a.y l) (a.h l) z-pos 5 r (b.y l) (b.h l) z| ≤ d := by
    obtain ⟨u,v⟩ := fifth_dist h l
    have k : |splitAt 5 (a.y l) (a.h l)-splitAt 5 (b.y l) (b.h l)| ≤ d := by
        simpa only [splitAt,show (5:Index) ≠ 0 by decide,if_false,add_sub_add_right_eq_sub]
            using v
    let L := start 5 r (a.y l) (a.h l)-start 5 r (b.y l) (b.h l)
    let R := stop 5 r (a.y l) (a.h l)-stop 5 r (b.y l) (b.h l)
    have w : |L| ≤ d ∧ |R| ≤ d := by
        cases r
        · exact ⟨v,k⟩
        exact ⟨k,u⟩
    rw [show pos 5 r (a.y l) (a.h l) z-pos 5 r (b.y l) (b.h l) z = (1-z)*L+z*R by
        unfold L R pos mix; ring]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_mul,abs_of_nonneg (sub_nonneg.mpr e.2),abs_of_nonneg e.1]
    exact (add_le_add (mul_le_mul_of_nonneg_left w.1 (sub_nonneg.mpr e.2))
        (mul_le_mul_of_nonneg_left w.2 e.1)).trans_eq (by ring)

theorem held_fifth (h : Paired p a q b d) (l : Bool) (x : ℝ) :
        |hold (a.y l) (a.h l) x-hold (b.y l) (b.h l) x| ≤ d := by
    have e (u v : ℝ) : hold u v x = min (u+max x 0) v := by
        rw [hold,← min_add_add_left,add_sub_cancel]
    rw [e,e]
    refine (abs_min_sub_min_le_max _ _ _ _).trans (max_le ?_ (fifth_dist h l).1)
    rw [add_sub_add_right_eq_sub]
    exact (fifth_dist h l).2

theorem fifth_long (h : Paired p a q b d) (l : Bool) (x : ℝ) :
        |trace p l (a.y l) (a.h l) (hold (a.y l) (a.h l) x)-
         trace q l (b.y l) (b.h l) (hold (b.y l) (b.h l) x)| ≤ 0.192*d := by
    have i := fifth_valid h.one l
    have j := fifth_valid h.two l
    have t := held (i.1.trans i.2).le x
    obtain ⟨r,z,w,u⟩ := i.cover t
    have n := cast_mem j r w
    have m := core_aligned h l t n (by rw [← u,i.nom r w,j.nom r w])
    have v := fifth_pos h l r w
    rw [u] at v
    have a₁ := held_fifth h l x
    have b₁ := held (j.1.trans j.2).le x
    have g : PhysicalLip q l (b.y l) (b.h l) 0.041 := (h.two.core.sides l).lip 5
    have s := g _ n _ b₁
    have y := abs_sub_le (pos 5 r (b.y l) (b.h l) z) (hold (a.y l) (a.h l) x)
        (hold (b.y l) (b.h l) x)
    rw [abs_sub_comm _ (hold (a.y l) (a.h l) x)] at y
    apply (abs_sub_le _ _ _).trans
    refine (add_le_add m s).trans ?_
    split <;> linarith only [h.pos,y,v,a₁]

def fifthCap (x : ℝ) : ℝ := 0.0135 + if x ≤ 7.24 then 0 else 0.25

theorem fifth_speed (h : Paired p a q b d) (l : Bool) (k : 0 ≤ x) :
        |rel p l (a.y l) (a.h l) x-rel q l (b.y l) (b.h l) x| ≤ fifthCap x*d := by
    rw [rel,rel,sub_sub_sub_comm,fifthCap]
    refine (abs_sub _ _).trans ((add_le_add (le_refl _) (fifth_zero h l)).trans ?_)
    split
    · next e => linarith only [fifth_short h l ⟨k,e⟩,h.pos]
    linarith only [fifth_long h l x,h.pos]

end Lateral

end

end Witsenhausen.Anchor
