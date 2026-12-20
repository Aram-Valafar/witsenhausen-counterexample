import Discharge.ShapeCert.Income.Wide

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income

open Shape Cal Gauss Wide Set

set_option maxHeartbeats 2500000
set_option maxRecDepth 2500
set_option exponentiation.threshold 1024

open private mix_eq reciprocal_lower from Discharge.ShapeCert.Trials.BandBox

structure Tile where
    a : Wide
    b : Wide
    rad : Wide

def axis (m : ℤ) : Wide :=
    ⟨(atTick (m*1024-512)).pl, (atTick (m*1024+512)).ph,0,0⟩

def tile (m n : ℤ) : Tile :=
    ⟨axis m, axis n, loc (1024*max |m| |n| + 512)⟩

def position (m : ℤ) (p : Wide) := (cdf (atTick m) - point p.lo).clean * p.extent.inv

def frac (n : ℕ) := (nat n).per (2^21)
def place (i : ℕ) := frac (rankTick (i+1))
def midpoint (i : ℕ) := (frac (rankTick i)+place i).per 2
def width (i : ℕ) := (place i-frac (rankTick i)).clean

/-- A rank probability in a tile is c + x*u + y*v, after translating
the intercept by the reference CDF. Both coordinates are nonnegative. -/
structure Plane where
    c : Wide
    x : Wide
    y : Wide

def quad (t : Tile) (r : Wide) (z : Gauss.Row) : Plane :=
    let s := (Wide.nat 1 - r).clean
    ⟨(s*point t.a.lo + r*point t.b.lo - cdf z).clean, s*t.a.extent, r*t.b.extent⟩

def gap (t : Tile) (r : Wide) (z : Gauss.Row) : Wide :=
    let w := (Wide.nat 1-r).clean*t.a + r*t.b - cdf z
    let a := w.d-w.a
    let b := w.b-w.c
    point (a-b+b)

def floorPDF (t : Tile) (r : Wide) (z : Gauss.Row) :=
    point (pdf z - (t.rad*gap t r z).per 25).lo

def remCost (z β δ : Wide) : Wide :=
    let m := Wide.nat 4375 + times 1150 (z*z) + times 24 (z.power 4)
    (m * (δ*β.inv).power 6 * β).per (390625*720)



noncomputable def unitPos (p : Wide) (x : ℝ) :=
    (F x-val p.lo)*(1/val (p.hi-p.lo))

structure Tile.Inside (t : Tile) (a b R : ℝ) : Prop where
    ord : a < b
    left : -R ≤ a
    right : b ≤ R
    rad : t.rad.Holds R
    ax : t.a.Holds (F a)
    by' : t.b.Holds (F b)
    lowA : val t.a.lo ≤ F a
    lowB : val t.b.lo ≤ F b
    posA : 0 < t.a.hi-t.a.lo
    posB : 0 < t.b.hi-t.b.lo

def reachTick (m n : ℤ) := 1024*max |m| |n| + 512

def dimensions (m n : ℤ) : Prop :=
    reachTick m n ≤ 294912 ∧ 0 < (axis m).hi - (axis m).lo ∧
        0 < (axis n).hi - (axis n).lo

instance (m n : ℤ) : Decidable (dimensions m n) := by unfold dimensions; infer_instance

variable {m n i j : ℤ} {a b R r z : ℝ} {t : Tile} {p : Wide} {q : Gauss.Row}

private theorem coord_le {i j : ℤ} (h : i ≤ j) : coord i ≤ coord j :=
    div_le_div_of_nonneg_right (Int.cast_le.mpr h) (by norm_num)

theorem axis_ok (e : (i+512)/1024 = m) (h : 1024*|m|+512 ≤ 294912) :
        (axis m).Holds (F (coord i)) ∧ val (axis m).lo ≤ F (coord i) := by
    have em := abs_le.mp (le_refl |m|)
    have l := (atTick_ok (m*1024-512) (by omega)).2.1
    have u := (atTick_ok (m*1024+512) (by omega)).2.2
    have x := l.trans (mul_le_mul_of_nonneg_right
        (F_strict.monotone (coord_le (by omega : m*1024-512 ≤ i))) (Nat.cast_nonneg _))
    have y := (mul_le_mul_of_nonneg_right
        (F_strict.monotone (coord_le (by omega : i ≤ m*1024+512))) (Nat.cast_nonneg _)).trans u
    refine ⟨cover ⟨x,y⟩,(div_le_iff₀ Wide.pos).mpr ?_⟩
    simpa only [axis,lo,Nat.sub_zero] using x

theorem inside (d : dimensions m n) (h : i < j)
        (l : (i+512)/1024 = m) (u : (j+512)/1024 = n) :
        (tile m n).Inside (coord i) (coord j) (coord (reachTick m n)) := by
    obtain ⟨hd,hp,hq⟩ := d
    have em := abs_le.mp (le_refl |m|)
    have en := abs_le.mp (le_refl |n|)
    unfold reachTick at hd
    have x := axis_ok l (by omega)
    have y := axis_ok u (by omega)
    refine ⟨div_lt_div_of_pos_right (Int.cast_lt.mpr h) (by norm_num),?_,
        coord_le (by unfold reachTick; omega),loc_ok _,x.1,y.1,x.2,y.2,hp,hq⟩
    rw [show -coord (reachTick m n) = coord (-reachTick m n) by simp [coord,neg_div]]
    exact coord_le (by unfold reachTick; omega)

theorem position_ok (hp : 0 < p.hi-p.lo) (hi : i.natAbs ≤ 294912) :
        (position i p).Holds (unitPos p (coord i)) :=
    ((cdf_ok (atTick_ok i hi)).sub (point_ok p.lo)).clean.mul
        ((point_ok (p.hi-p.lo)).inv (by simpa only [point,lo,Nat.sub_zero] using hp))

theorem unitPos_nn (h : val p.lo ≤ F a) : 0 ≤ unitPos p a := by
    exact mul_nonneg (sub_nonneg.mpr h) (by unfold val; positivity)

theorem frac_ok (i : ℕ) : (frac (rankTick i)).Holds (Shape.rank i) := by
    simpa only [Shape.rank,Nat.cast_pow,Nat.cast_ofNat] using
        (nat_ok (rankTick i)).per (by decide : 0 < 2^21)

theorem place_ok (i : Interior) : (place i.val).Holds (boundary i) := frac_ok (i.val+1)

theorem width_ok (i : Bin) : (width i.val).Holds (rankMesh.m.w i) :=
    ((frac_ok (i.val+1)).sub (frac_ok i.val)).clean

theorem midpoint_ok (i : Bin) : (midpoint i.val).Holds (middle i) := by
    simpa only [Nat.cast_ofNat] using
        ((frac_ok i.val).add (frac_ok (i.val+1))).per (by decide : 0 < 2)

structure Plane.Covers (d : Plane) (u v w : ℝ) : Prop where
    c : d.c.Holds u
    x : d.x.Holds v
    y : d.y.Holds w

theorem quad_ok (hr : p.Holds r) (h : q.Contains z) (t : Tile) :
        (quad t p q).Covers (mix r (val t.a.lo) (val t.b.lo) - F z)
            ((1-r)*val (t.a.hi-t.a.lo)) (r*val (t.b.hi-t.b.lo)) := by
    have o : (Wide.nat 1).Holds 1 := by simpa only [Nat.cast_one] using nat_ok 1
    have s := (o.sub hr).clean
    exact ⟨(((s.mul (point_ok t.a.lo)).add (hr.mul (point_ok t.b.lo))).sub (cdf_ok h)).clean,
        s.mul (point_ok _),hr.mul (point_ok _)⟩

theorem plane_eq (ht : t.Inside a b R) (r z : ℝ) :
        mix r (val t.a.lo) (val t.b.lo) - F z +
            (1-r)*val (t.a.hi-t.a.lo)*unitPos t.a a +
            r*val (t.b.hi-t.b.lo)*unitPos t.b b = mix r (F a) (F b) - F z := by
    have ha : val (t.a.hi-t.a.lo) ≠ 0 := (div_pos (Nat.cast_pos.mpr ht.posA) Wide.pos).ne'
    have hb : val (t.b.hi-t.b.lo) ≠ 0 := (div_pos (Nat.cast_pos.mpr ht.posB) Wide.pos).ne'
    unfold mix unitPos
    field_simp
    ring

private theorem abs_bound (h : p.Holds a) :
        |a| ≤ val ((p.d-p.a)-(p.b-p.c)+(p.b-p.c)) := by
    have e := h.bounds
    rw [val,le_div_iff₀ Wide.pos,show |a| * S = |a*S| by rw [abs_mul,abs_of_pos Wide.pos]]
    have u (i j : ℕ) : (i:ℝ)-j ≤ ↑(i-j:ℕ) := by
        rw [sub_le_iff_le_add]
        exact_mod_cast (by omega : i ≤ i-j+j)
    have w : (↑(p.d-p.a:ℕ):ℝ) ≤ ↑((p.d-p.a)-(p.b-p.c)+(p.b-p.c):ℕ) :=
        Nat.cast_le.mpr (by omega)
    have v : (↑(p.b-p.c:ℕ):ℝ) ≤ ↑((p.d-p.a)-(p.b-p.c)+(p.b-p.c):ℕ) :=
        Nat.cast_le.mpr (by omega)
    exact abs_le.mpr ⟨by linarith only [e.1,u p.d p.a,w],e.2.trans ((u p.b p.c).trans v)⟩

theorem gap_ok (ht : t.Inside a b R) (hr : p.Holds r) (h : q.Contains z) :
        |mix r (F a) (F b) - F z| ≤ val (gap t p q).a := by
    have o : (Wide.nat 1).Holds 1 := by simpa only [Nat.cast_one] using nat_ok 1
    exact abs_bound ((((o.sub hr).clean.mul ht.ax).add (hr.mul ht.by')).sub (cdf_ok h))

theorem floor_ok (ht : t.Inside a b R) (h : q.Contains z)
        (hp : 0 < (floorPDF t p q).a) :
        val (floorPDF t p q).a ≤ sourcePDF z - R * val (gap t p q).a / 25 := by
    have e := (pdf_ok h).sub ((ht.rad.mul (point_ok (gap t p q).a)).per (by decide : 0 < 25))
    simpa only [Nat.cast_ofNat] using e.lower hp

theorem floor_bound (ht : t.Inside a b R) (hr : p.Holds r) (h : q.Contains z)
        (hp : 0 < (floorPDF t p q).a) (hz : |z| ≤ R) (he : r ∈ Icc (0:ℝ) 1)
        (x : ℝ) (hx : x ∈ uIcc (Shape.Q a b r) z) :
        val (floorPDF t p q).a ≤ sourcePDF x := by
    have y := Q_in ht.ord r
    have bound : |x| ≤ R := abs_le.mpr
        ⟨le_trans (le_min (ht.left.trans y.1) (abs_le.mp hz).1) hx.1,
            hx.2.trans (max_le (y.2.trans ht.right) (abs_le.mp hz).2)⟩
    have e := gap_ok ht hr h
    rw [mix_eq ht.ord he] at e
    have d : |F z-F x| ≤ val (gap t p q).a := by
        rcases mem_uIcc.mp hx with w|w
        · rw [abs_sub_comm] at e
          rw [abs_of_nonneg (sub_nonneg.mpr (F_strict.monotone w.2))]
          exact (sub_le_sub le_rfl (F_strict.monotone w.1)).trans ((le_abs_self _).trans e)
        rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr (F_strict.monotone w.1))]
        exact (sub_le_sub (F_strict.monotone w.2) le_rfl).trans ((le_abs_self _).trans e)
    have w := mul_le_mul bound d (abs_nonneg _) ((abs_nonneg _).trans hz)
    rw [← abs_mul] at w
    have s := bend_nn x z
    rw [bend,L,L] at s
    linarith only [s,(abs_le.mp w).1,floor_ok ht h hp]

end Witsenhausen.Anchor.Discharge.ShapeCert.Income
