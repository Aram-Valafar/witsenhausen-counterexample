import Discharge.ShapeCert.Income.Geometry

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income

open Shape Cal Gauss Wide Set

set_option maxHeartbeats 3000000
set_option maxRecDepth 3000
set_option exponentiation.threshold 1024

def heightTerms (z f e : Wide) : ℕ → Wide
    | 0 => times 25 f - e
    | 1 => -(z*f)
    | 2 => -(f.per 2)
    | 3 => -((z*f).per 150)
    | 4 => -(((Wide.nat 25+times 2 (z*z))*f).per 15000)
    | _ => -(((times 175 z+times 6 (z.power 3))*f).per 1875000)

def shifted (f : ℕ → Wide) (a : Wide) (n : ℕ) : Wide :=
    Wide.sum (fun k => if n ≤ k then times (k.choose n) (f k*a.power (k-n))
                       else Wide.nat 0) 6

def form (t : Tile) (r : Wide) (j : ℤ) (n k : ℕ) : Wide :=
    let p := atTick j
    let f := pdf p
    let D := quad t r p
    let err := remCost t.rad (floorPDF t r p) (gap t r p)
    let c := shifted (heightTerms (loc j) f err) (D.c*f.inv) n
    times (n.choose k) (c * (D.x*f.inv).power k * (D.y*f.inv).power (n-k))


def bias : ℕ := 2^48
def code (x : Wide) := ((x.a*2^46 + bias*S)-(x.d*2^46))/S


noncomputable def value (u : ℕ) := ((↑(u % 2^49:ℕ):ℝ)-bias)/2^46

variable {p q : Wide} {x y r z e β δ R : ℝ}

theorem value_le (h : p.Holds x) (hp : 0 < code p) : value (code p) ≤ x := by
    have u : p.d*2^46 ≤ p.a*2^46 + bias*S := by
        by_contra! hn
        rw [code,Nat.sub_eq_zero_of_le hn.le,Nat.zero_div] at hp
        omega
    have a := floor ((p.a*2^46 + bias*S) - p.d*2^46) (by decide : 0 < S)
    have t := (Nat.cast_le (α := ℝ)).mpr (Nat.mod_le (code p) (2^49))
    rw [Nat.cast_sub u] at a
    have b := (le_div_iff₀ Wide.pos).mp (t.trans a)
    simp only [Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat] at b
    rw [value,div_le_iff₀ (by norm_num : (0:ℝ) < 2^46),← mul_le_mul_iff_left₀ Wide.pos]
    linarith only [b,h.bounds.1]

noncomputable def term (z f e : ℝ) : ℕ → ℝ
    | 0 => 25*f-e
    | 1 => -(z*f)
    | 2 => -(f/2)
    | 3 => -(z*f/150)
    | 4 => -((25+2*(z*z))*f/15000)
    | _ => -((175*z+6*z^3)*f/1875000)

theorem terms_ok {g : Wide} (hz : p.Holds z) (hf : q.Holds x) (he : g.Holds e)
        (n : ℕ) (hn : n < 6) : (heightTerms p q g n).Holds (term z x e n) := by
    interval_cases n
    · simpa only [Nat.cast_ofNat] using (hf.times 25).sub he
    · exact (hz.mul hf).neg
    · simpa only [Nat.cast_ofNat] using (hf.per (by decide : 0 < 2)).neg
    · simpa only [Nat.cast_ofNat] using ((hz.mul hf).per (by decide : 0 < 150)).neg
    · simpa only [Nat.cast_ofNat] using
          ((((nat_ok 25).add ((hz.mul hz).times 2)).mul hf).per (by decide : 0 < 15000)).neg
    simpa only [Nat.cast_ofNat] using
        ((((hz.times 175).add ((hz.power 3).times 6)).mul hf).per (by decide : 0 < 1875000)).neg

theorem rem_ok {g : Wide} (hr : g.Holds R) (hb : p.Holds β) (hp : 0 < p.lo)
        (hd : q.Holds δ) :
        (remCost g p q).Holds (Height.remainder R β * δ^6/720) := by
    have u := ((nat_ok 4375).add ((hr.mul hr).times 1150)).add ((hr.power 4).times 24)
    have v := ((u.mul ((hd.mul (hb.inv hp)).power 6)).mul hb).per
        (by decide : 0 < 390625*720)
    have h := hb.pos hp
    convert v using 1
    unfold Height.remainder
    push_cast
    field_simp
    ring

theorem correction (hz : 0 < x) (z u e : ℝ) :
        (∑ n ∈ Finset.range 6, term z x e n * (u*(1/x))^n) =
        25*x - z*u + (-1/x)*u^2/2 + (-z/(25*x^2))*u^3/6 +
            (-(25+2*z^2)/(625*x^3))*u^4/24 +
            (-(175*z+6*z^3)/(15625*x^4))*u^5/120 - e := by
    norm_num [Finset.sum_range_succ,term]
    field_simp
    ring

noncomputable def shift (f : ℕ → ℝ) (c : ℝ) (n : ℕ) :=
    ∑ k ∈ Finset.range 6, if n ≤ k then (k.choose n:ℝ)*(f k*c^(k-n)) else 0

theorem shifted_ok {f : ℕ → Wide} {g : ℕ → ℝ} (h : ∀ i < 6, (f i).Holds (g i))
        (hc : p.Holds x) (n : ℕ) : (shifted f p n).Holds (shift g x n) := by
    refine sum_ok _ fun k hk => ?_
    split
    · exact ((h k hk).mul (hc.power _)).times _
    simpa only [Nat.cast_zero] using nat_ok 0

theorem shift_eq (f : ℕ → ℝ) (c x : ℝ) :
        (∑ n ∈ Finset.range 6, shift f c n * x^n) =
            ∑ k ∈ Finset.range 6, f k * (c+x)^k := by
    simp only [shift,Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k hk => ?_
    have u := Finset.mem_range.mp hk
    rw [add_comm c x,add_pow,Finset.mul_sum]
    refine (Finset.sum_subset (f := fun n =>
        (if n ≤ k then (k.choose n:ℝ)*(f k*c^(k-n)) else 0)*x^n)
        (Finset.range_mono (show k+1 ≤ 6 by omega)) ?_).symm.trans ?_
    · intro n _ hn
      rw [Finset.mem_range] at hn
      simp only [if_neg (by omega : ¬n ≤ k),zero_mul]
    apply Finset.sum_congr rfl
    intro n hn
    rw [if_pos (Nat.le_of_lt_succ (Finset.mem_range.mp hn))]
    ring

noncomputable def eval2 (f : ℕ → ℕ → ℝ) (x y : ℝ) :=
    ∑ n ∈ Finset.range 6, ∑ k ∈ Finset.range (n+1), f n k * x^k * y^(n-k)

def monomial (f : ℕ → Wide) (c u v : Wide) (n k : ℕ) :=
    times (n.choose k) (shifted f c n * u.power k * v.power (n-k))

theorem eval_lower {X Y c u v : ℝ} {C U V : Wide} {f : ℕ → Wide} {g : ℕ → ℝ}
        (h : ∀ i < 6, (f i).Holds (g i)) (hc : C.Holds c) (hu : U.Holds u) (hv : V.Holds v)
        (hx : 0 ≤ X) (hy : 0 ≤ Y)
        (hp : ∀ n < 6, ∀ k ≤ n, 0 < code (monomial f C U V n k)) :
        eval2 (fun n k => value (code (monomial f C U V n k))) X Y ≤
            ∑ n ∈ Finset.range 6, g n * (c+(u*X+v*Y))^n := by
    rw [← shift_eq]
    refine Finset.sum_le_sum fun n hn => ?_
    rw [add_pow,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro k hk
    have q := (((shifted_ok h hc n).mul (hu.power k)).mul
        (hv.power (n-k))).times (n.choose k)
    have w := value_le q (hp n (Finset.mem_range.mp hn) k
        (Nat.le_of_lt_succ (Finset.mem_range.mp hk)))
    refine (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right w
        (pow_nonneg hx k)) (pow_nonneg hy (n-k))).trans ?_
    apply le_of_eq
    ring

theorem height_lower {y : ℝ} (hr : 0 < β) (h : |F y-F z| ≤ δ) (R : ℝ) :
        (∑ n ∈ Finset.range 6, term z (sourcePDF z) (Height.remainder R β * δ^6/720) n *
            ((F y-F z)*(1/sourcePDF z))^n) ≤ Height.approx z (F y) (Height.remainder R β) := by
    rw [correction (sourcePDF_pos z)]
    unfold Height.approx Height.second Height.third Height.fourth Height.fifth L
    dsimp only
    have w : (F y-F z)^6 ≤ δ^6 := by
        simpa only [Even.pow_abs (by decide : Even 6)] using
            pow_le_pow_left₀ (abs_nonneg _) h 6
    have k : 0 ≤ Height.remainder R β := by unfold Height.remainder; positivity
    linarith only [mul_le_mul_of_nonneg_left w k]

open private mix_eq from Discharge.ShapeCert.Trials.BandBox

def ValidRank (t : Tile) (k : ℤ) (i : ℕ) (j : ℤ) : Prop :=
    j.natAbs ≤ 294912 ∧ |j| ≤ k ∧ 0 < (atTick j).fl ∧
        0 < (floorPDF t (place i) (atTick j)).a

instance (t : Tile) (k : ℤ) (i : ℕ) (j : ℤ) : Decidable (ValidRank t k i j) := by
    unfold ValidRank
    infer_instance

noncomputable def rankValue (t : Tile) (i : Interior) (j : ℤ) (a b : ℝ) :=
    eval2 (fun n k => value (code (form t (place i.val) j n k)))
        (unitPos t.a a) (unitPos t.b b)

private theorem gap_self (t : Tile) (p : Wide) (q : Gauss.Row) :
        (gap t p q).Holds (val (gap t p q).a) := point_ok _

private theorem floor_self (t : Tile) (p : Wide) (q : Gauss.Row) :
        (floorPDF t p q).Holds (val (floorPDF t p q).a) := point_ok _

private theorem point_pos (u : ℕ) : 0 < (point u).lo ↔ 0 < (point u).a := by
    simp only [lo,point,Nat.sub_zero]

private theorem floor_pos (t : Tile) (p : Wide) (q : Gauss.Row) :
        0 < (floorPDF t p q).lo ↔ 0 < (floorPDF t p q).a :=
    point_pos _

theorem rank_lower {t : Tile} {a b : ℝ} {K j : ℤ} {i : Interior}
        (ht : t.Inside a b (coord K)) (h : ValidRank t K i.val j)
        (hp : ∀ n < 6, ∀ k ≤ n, 0 < code (form t (place i.val) j n k)) :
        rankValue t i j a b ≤ -L (Shape.Q a b (boundary i)) := by
    obtain ⟨hj,hz,hf,hg⟩ := h
    have he : boundary i ∈ Icc (0:ℝ) 1 := by
        obtain ⟨l,u,r⟩ := rankMesh.inside i.castSucc
        exact ⟨l.trans u.le,r⟩
    have hq := Q_in ht.ord (boundary i)
    have hy := abs_le.mpr (And.intro (ht.left.trans hq.1) (hq.2.trans ht.right))
    have w : |coord j| ≤ coord K := by
        rw [coord,abs_div,abs_of_pos (by norm_num : (0:ℝ) < 8192)]
        exact div_le_div_of_nonneg_right (by exact_mod_cast hz) (by norm_num)
    have p := place_ok i
    have q := atTick_ok j hj
    have gap' := gap_ok ht p q
    rw [mix_eq ht.ord he] at gap'
    have v := quad_ok p q t
    have f := pdf_ok q
    have d := f.inv (by simpa only [lo,pdf,Nat.sub_zero] using hf)
    have e := floor_self t (place i.val) (atTick j)
    have u := (floor_pos t (place i.val) (atTick j)).mpr hg
    have y := e.pos u
    have c := rem_ok ht.rad e u (gap_self t (place i.val) (atTick j))
    have l := eval_lower (terms_ok (loc_ok j) f c) (v.c.mul d) (v.x.mul d) (v.y.mul d)
        (unitPos_nn ht.lowA) (unitPos_nn ht.lowB) hp
    refine l.trans (le_trans ?_ (Height.lower w hy y (floor_bound ht p q hg w he)))
    refine le_trans ?_ (height_lower y gap' (coord K))
    apply le_of_eq
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [← mix_eq ht.ord he,← plane_eq ht]
    ring

end Witsenhausen.Anchor.Discharge.ShapeCert.Income
