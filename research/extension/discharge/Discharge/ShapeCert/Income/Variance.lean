import Discharge.ShapeCert.Income.Columns

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income

open Shape Cal Gauss Wide Set Packed Transform.Fixed.Debit

set_option maxHeartbeats 2200000
set_option maxRecDepth 2500
set_option exponentiation.threshold 1024

open private residualTable_lower from Discharge.ShapeCert.Trials.BandBox

def variance (t : Tile) (i : ℕ) (j : ℤ) : Plane :=
    let p := atTick j
    let inv := (pdf p).inv
    let m := ((width i).power 3 * (inv*inv)).per 12
    let g := (times 2 (m * loc j * inv)).per 25
    let a := quad t (midpoint i) p
    ⟨m+g*a.c,g*a.x,g*a.y⟩



def Plane.eval (p : Plane) (x y : Wide) := p.c+p.x*x+p.y*y

def Plane.add (p q : Plane) : Plane := ⟨p.c+q.c,p.x+q.x,p.y+q.y⟩

def totalPlane (f : ℕ → Plane) : ℕ → ℕ → Plane
    | 0, i => f i
    | n+1, i => (totalPlane f n i).add (totalPlane f n (i+2^n))

variable {p q : Plane} {X Y : Wide} {x y a b : ℝ}

theorem total_ok {f : ℕ → Plane} {c d e : ℕ → ℝ} (n i : ℕ)
        (h : ∀ j < 2^n, (f (i+j)).Covers (c (i+j)) (d (i+j)) (e (i+j))) :
        (totalPlane f n i).Covers (∑ j ∈ Finset.range (2^n), c (i+j))
            (∑ j ∈ Finset.range (2^n), d (i+j)) (∑ j ∈ Finset.range (2^n), e (i+j)) := by
    induction n generalizing i with
    | zero => simpa [totalPlane] using h 0 (by decide)
    | succ n ih =>
        have l := ih i (fun j hj => h j (by rw [pow_succ]; omega))
        have r := ih (i+2^n) (fun j hj => by
            rw [add_assoc]
            exact h (2^n+j) (by rw [pow_succ]; omega))
        rw [totalPlane,pow_succ,mul_two,Finset.sum_range_add,Finset.sum_range_add,
            Finset.sum_range_add]
        simp only [add_assoc] at r
        exact ⟨l.c.add r.c,l.x.add r.x,l.y.add r.y⟩

def probeOK (j : ℤ) : Prop := j.natAbs ≤ 294912 ∧ 0 < (atTick j).fl

instance (j : ℤ) : Decidable (probeOK j) := by unfold probeOK; infer_instance

noncomputable def midTerm (j : ℤ) (i : ℕ) (a b : ℝ) :=
    let k := Transform.Fixed.Blocks.index i
    rankMesh.m.w k ^ 3 / 12 *
        (reciprocal (coord j) (1/sourcePDF (coord j))).eval (mix (middle k) (F a) (F b))

theorem variance_ok {t : Tile} {R : ℝ} (ht : t.Inside a b R)
        (i : ℕ) (hi : i < 1024) (j : ℤ) (h : probeOK j) :
        ∃ c d e, (variance t i j).Covers c d e ∧
            c+d*unitPos t.a a+e*unitPos t.b b = midTerm j i a b := by
    let k : Bin := ⟨i,hi⟩
    have f := pdf_ok (atTick_ok j h.1)
    have w := width_ok k
    have u := f.inv (by simpa only [lo,pdf,Nat.sub_zero] using h.2)
    have m := ((w.power 3).mul (u.mul u)).per (by decide : 0 < 12)
    have g := ((((m.mul (loc_ok j)).mul u).times 2)).per (by decide : 0 < 25)
    have d := quad_ok (midpoint_ok k) (atTick_ok j h.1) t
    refine ⟨_,_,_,⟨m.add (g.mul d.c),g.mul d.x,g.mul d.y⟩,?_⟩
    unfold midTerm
    rw [show Transform.Fixed.Blocks.index i = k from Transform.Fixed.Blocks.index_val k]
    simp only [reciprocal,Polynomial2.eval,zero_mul,add_zero,Nat.cast_ofNat]
    have v := (sourcePDF_pos (coord j)).ne'
    rw [show mix (middle k) (F a) (F b) = (mix (middle k) (F a) (F b)-F (coord j)) +
        F (coord j) by ring,← plane_eq ht]
    field_simp
    ring

theorem variance_sum {t : Tile} {R : ℝ} (ht : t.Inside a b R)
        (z : ℕ → ℤ) (h : ∀ i < 1024, probeOK (z i))
        (hx : X.Holds (unitPos t.a a)) (hy : Y.Holds (unitPos t.b b)) :
        ∃ u, ((totalPlane (fun i => variance t i (z i)) 10 0).eval X Y).Holds u ∧
           mass a b ^ 2 * u ≤ ∑ i, rankMesh.m.w i ^ 3 * speed a b (middle i) ^ 2 / 12 := by
    have aux (i : ℕ) : ∃ c d e, i < 1024 →
            (variance t i (z i)).Covers c d e ∧
            c+d*unitPos t.a a+e*unitPos t.b b = midTerm (z i) i a b := by
        by_cases hi : i < 1024
        · obtain ⟨c,d,e,hc⟩ := variance_ok ht i hi _ (h i hi)
          exact ⟨c,d,e,fun _ => hc⟩
        exact ⟨0,0,0,fun p => (hi p).elim⟩
    choose c d e he using aux
    have w := total_ok (f := fun i => variance t i (z i)) (c := c) (d := d) (e := e)
        10 0 (fun i hi => by rw [zero_add]; exact (he i hi).1)
    simp only [zero_add] at w
    refine ⟨_,(w.c.add (w.x.mul hx)).add (w.y.mul hy),?_⟩
    let q (i : Bin) := coord (z i.val)
    refine le_trans ?_ (residualTable_lower ht.ord q (fun i => 1/sourcePDF (q i))
        (fun i => (one_div_pos.mpr (sourcePDF_pos _)).le))
    apply le_of_eq
    apply congrArg (_ * ·)
    rw [residualTable,collect_eval,Finset.sum_mul,Finset.sum_mul,
        ← Finset.sum_add_distrib,← Finset.sum_add_distrib]
    have m (F : ℕ → ℝ) : (∑ i ∈ Finset.range (2^10), F i) = ∑ i : Bin, F i.val :=
        (Fin.sum_univ_eq_sum_range F 1024).symm
    rw [m]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [(he i.val i.isLt).2,midTerm,Transform.Fixed.Blocks.index_val]

end Witsenhausen.Anchor.Discharge.ShapeCert.Income
