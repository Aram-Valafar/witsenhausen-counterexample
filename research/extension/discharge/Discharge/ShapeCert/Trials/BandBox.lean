import Discharge.ShapeCert.Trials.RankBound
import Discharge.ShapeCert.Trials.PriceOrder

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Shape Cal Set

noncomputable section

variable {a b : ℝ}

/-- A rectangle in endpoint probability coordinates. -/
structure Box where
    xl : ℝ
    xh : ℝ
    yl : ℝ
    yh : ℝ
    radius : ℝ

structure Box.Contains (p : Box) (a b : ℝ) : Prop where
    l : F a ∈ Icc p.xl p.xh
    r : F b ∈ Icc p.yl p.yh
    left : -p.radius ≤ a
    right : b ≤ p.radius

def mix (t x y : ℝ) := (1 - t) * x + t * y

private theorem mix_eq (h : a < b) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
        mix t (F a) (F b) = F (Shape.Q a b t) := by
    rw [mix, Q_prob h, clip_id ht, mass_eq h.le]
    ring

structure Probe where
    z : ℝ
    floor : ℝ

structure Probe.Valid (s : Probe) (p : Box) (t : ℝ) : Prop where
    pos : 0 < s.floor
    inside : |s.z| ≤ p.radius
    low : p.radius * (F s.z - mix t p.xl p.yl) ≤ 25 * (sourcePDF s.z - s.floor)
    high : p.radius * (mix t p.xh p.yh - F s.z) ≤ 25 * (sourcePDF s.z - s.floor)

private theorem Probe.Valid.pdf {s : Probe} {p : Box} {t : ℝ}
        (h : a < b) (r : p.Contains a b) (ht : t ∈ Icc (0 : ℝ) 1) (v : s.Valid p t)
        (x : ℝ) (hx : x ∈ uIcc (Shape.Q a b t) s.z) : s.floor ≤ sourcePDF x := by
    have hb : 0 ≤ p.radius := (abs_nonneg _).trans v.inside
    have e := mix_eq h ht
    have t' := sub_nonneg.mpr ht.2
    have l : mix t p.xl p.yl ≤ F (Shape.Q a b t) := by
        rw [← e]
        exact add_le_add (mul_le_mul_of_nonneg_left r.l.1 t')
            (mul_le_mul_of_nonneg_left r.r.1 ht.1)
    have u : F (Shape.Q a b t) ≤ mix t p.xh p.yh := by
        rw [← e]
        exact add_le_add (mul_le_mul_of_nonneg_left r.l.2 t')
            (mul_le_mul_of_nonneg_left r.r.2 ht.1)
    have q := Q_in h t
    have bound : |x| ≤ p.radius := abs_le.mpr
        ⟨le_trans (le_min (r.left.trans q.1) (abs_le.mp v.inside).1) hx.1,
            le_trans hx.2 (max_le (q.2.trans r.right) (abs_le.mp v.inside).2)⟩
    have dist : p.radius * |F s.z - F x| ≤ 25 * (sourcePDF s.z - s.floor) := by
        rcases mem_uIcc.mp hx with g | g
        · rw [abs_of_nonneg (sub_nonneg.mpr (F_strict.monotone g.2))]
          exact (mul_le_mul_of_nonneg_left
              (sub_le_sub le_rfl (l.trans (F_strict.monotone g.1))) hb).trans v.low
        rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr (F_strict.monotone g.1))]
        exact (mul_le_mul_of_nonneg_left
            (sub_le_sub ((F_strict.monotone g.2).trans u) le_rfl) hb).trans v.high
    have bnd := (mul_le_mul_of_nonneg_right bound (abs_nonneg _)).trans dist
    rw [← abs_mul] at bnd
    have w := bend_nn x s.z
    rw [bend, L, L] at w
    linarith only [w, (abs_le.mp bnd).1]

private theorem height_quadratic {z y d : ℝ} (hd : 0 < d)
        (lo : ∀ x ∈ uIcc y z, d ≤ sourcePDF x) :
        -L z - z * (F y - F z) - (F y - F z) ^ 2 / (2 * d) ≤ -L y := by
    have p := bend_physical lo
    unfold bend at p
    rw [sub_le_iff_le_add', ← sub_le_iff_le_add, le_div_iff₀ (by positivity : 0 < 2 * d)]
    linarith only [mul_le_mul_of_nonneg_left p hd.le,
        sq_nonneg (d * (y - z) - (F y - F z))]

/-- A polynomial A + Bq + Cq² with q the rank-weighted endpoint CDF. -/
structure Polynomial2 where
    const : ℝ
    slope : ℝ
    curve : ℝ

def Polynomial2.eval (s : Polynomial2) (q : ℝ) := s.const + s.slope * q + s.curve * q ^ 2

def Probe.height (s : Probe) : Polynomial2 :=
    ⟨-L s.z + s.z * F s.z - (F s.z) ^ 2 / (2 * s.floor),
        F s.z / s.floor - s.z, -1 / (2 * s.floor)⟩

private theorem height_lower {s : Probe} {p : Box} {t : ℝ}
        (h : a < b) (r : p.Contains a b) (ht : t ∈ Icc (0 : ℝ) 1) (v : s.Valid p t) :
        s.height.eval (mix t (F a) (F b)) ≤ -L (Shape.Q a b t) := by
    rw [mix_eq h ht]
    apply le_trans _ (height_quadratic v.pos (Probe.Valid.pdf h r ht v))
    apply le_of_eq
    unfold Polynomial2.eval Probe.height
    dsimp only
    ring

/-- The squared inverse density has an affine minorant at every
nonnegative proposed reciprocal density. No range condition is necessary. -/
def reciprocal (z d : ℝ) : Polynomial2 :=
    ⟨3 * d ^ 2 - 2 * d ^ 3 * (sourcePDF z + z * F z / 25), 2 * d ^ 3 * z / 25, 0⟩

private theorem reciprocal_lower {d t : ℝ} (h : a < b) (ht : t ∈ Icc (0 : ℝ) 1)
        (z : ℝ) (hd : 0 ≤ d) :
        mass a b ^ 2 * (reciprocal z d).eval (mix t (F a) (F b)) ≤
            speed a b t ^ 2 := by
    rw [mix_eq h ht, speed, div_pow, ← mul_one_div]
    apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
    let y := Shape.Q a b t
    have w := bend_nn z y
    rw [bend, L, L] at w
    have e : (reciprocal z d).eval (F y) ≤ 3 * d ^ 2 - 2 * d ^ 3 * sourcePDF y := by
        simp only [reciprocal, Polynomial2.eval]
        linarith only [mul_nonneg (pow_nonneg hd 3) w]
    refine e.trans ?_
    have hp := sourcePDF_pos y
    rw [le_div_iff₀ (sq_pos_of_pos hp)]
    change _ * sourcePDF y ^ 2 ≤ 1
    linarith only [mul_nonneg (sq_nonneg (1 - d * sourcePDF y))
        (by positivity : 0 ≤ 1 + 2 * d * sourcePDF y)]

/-- The six coefficients of a weighted sum can be evaluated once for a
whole rectangle. When the weights are price increments, one table is
needed per left endpoint and one per right endpoint. -/
structure Surface where
    c : ℝ
    x : ℝ
    y : ℝ
    xx : ℝ
    xy : ℝ
    yy : ℝ

def Surface.eval (v : Surface) (l r : ℝ) :=
    v.c + v.x * l + v.y * r + v.xx * l ^ 2 + v.xy * (l * r) + v.yy * r ^ 2

variable {ι : Type} [Fintype ι]

def collect (w t : ι → ℝ) (f : ι → Polynomial2) : Surface :=
    ⟨∑ i, w i * (f i).const,
     ∑ i, w i * (f i).slope * (1 - t i),
     ∑ i, w i * (f i).slope * t i,
     ∑ i, w i * (f i).curve * (1 - t i) ^ 2,
     ∑ i, w i * (f i).curve * (2 * (1 - t i) * t i),
     ∑ i, w i * (f i).curve * t i ^ 2⟩

theorem collect_eval (w t : ι → ℝ) (f : ι → Polynomial2) (l r : ℝ) :
        (collect w t f).eval l r = ∑ i, w i * (f i).eval (mix (t i) l r) := by
    simp only [collect, Surface.eval, Finset.sum_mul, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    unfold Polynomial2.eval mix
    ring

def boundary (i : Interior) := rankMesh.r i.castSucc
def middle (i : Bin) := (rankMesh.l i + rankMesh.r i) / 2

def heightTable (s : Interior → Probe) (e : Bin → ℝ) :=
    collect (fun i => e i.succ - e i.castSucc) boundary (fun i => (s i).height)

def residualTable (z d : Bin → ℝ) :=
    collect (fun i => rankMesh.m.w i ^ 3 / 12) middle (fun i => reciprocal (z i) (d i))

def mixedTable (s : Interior → Probe) (e : Bin → ℝ) (a b : ℝ) :=
    e 0 * (-L a) - e (Fin.last 1023) * (-L b) + (heightTable s e).eval (F a) (F b)

private theorem mixed_eq (s : Interior → Probe) (l r : Bin → ℝ) (a b : ℝ) :
        mixedTable s l a b + mixedTable s r a b =
            priceSum (fun i => l i + r i) (-L a) (-L b)
                (fun i => (s i).height.eval (mix (boundary i) (F a) (F b))) := by
    simp only [mixedTable, priceSum, heightTable, collect_eval]
    rw [add_add_add_comm, ← Finset.sum_add_distrib]
    apply congrArg₂ (· + ·)
    · ring
    apply Finset.sum_congr rfl
    intro i _
    ring

private theorem residualTable_lower (h : a < b) (z d : Bin → ℝ) (hd : ∀ i, 0 ≤ d i) :
        mass a b ^ 2 * (residualTable z d).eval (F a) (F b) ≤
            ∑ i, rankMesh.m.w i ^ 3 * speed a b (middle i) ^ 2 / 12 := by
    rw [residualTable, collect_eval, Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    obtain ⟨hl, hlt, hr⟩ := rankMesh.inside i
    have ht : middle i ∈ Icc (0 : ℝ) 1 := by unfold middle; constructor <;> linarith
    have w := rankMesh.m.pos i
    have e := mul_le_mul_of_nonneg_left (reciprocal_lower h ht (z i) (hd i))
        (pow_nonneg w.le 3)
    linarith only [e]

theorem band_of_tables {p : Box} (h : a < b) (box : p.Contains a b) (l r : Side Bin)
        (hk : 0.04 + l.k + r.k ∈ Ioc (0 : ℝ) 1.01)
        (ml : Monotone l.e) (mr : Monotone r.e)
        (s : Interior → Probe) (hs : ∀ i, (s i).Valid p (boundary i))
        (z d : Bin → ℝ) (hd : ∀ i, 0 ≤ d i) :
        let e i := l.e i + r.e i
        bandValue (l.mean + r.mean) (0.04 + l.k + r.k) (mass a b)
            (L b - L a) (J b - J a) (priceMean e) (priceSquare e)
            (mixedTable s l.e a b + mixedTable s r.e a b)
            (mass a b ^ 2 * (residualTable z d).eval (F a) (F b)) ≤ rankCost l r a b := by
    intro e
    rw [mixed_eq]
    refine (band_mono hk (source_Ioo h).le le_rfl (residualTable_lower h z d hd)).trans ?_
    apply band_lower h l r hk (fun i => speed a b (middle i))
        (fun i => (s i).height.eval (mix (boundary i) (F a) (F b)))
    · exact fun i => add_le_add (ml (Fin.castSucc_lt_succ i).le)
          (mr (Fin.castSucc_lt_succ i).le)
    · intro i
      obtain ⟨hl, hlt, hr⟩ := rankMesh.inside i.castSucc
      exact height_lower h box ⟨hl.trans hlt.le, hr⟩ (hs i)
    · exact fun _ => (speed_pos h _).le
    intro i
    unfold speed middle
    exact (div_mul_cancel₀ _ (sourcePDF_pos _).ne').le

def bandEstimate (s : Interior → Probe) (z d : Bin → ℝ) (l r : Side Bin) (a b : ℝ) :=
    let e i := l.e i + r.e i
    bandValue (l.mean + r.mean) (0.04 + l.k + r.k) (mass a b)
        (L b - L a) (J b - J a) (priceMean e) (priceSquare e)
        (mixedTable s l.e a b + mixedTable s r.e a b)
        (mass a b ^ 2 * (residualTable z d).eval (F a) (F b))

def estimateIncome (s : Interior → Probe) (z d : Bin → ℝ) (g : Pass) (x : Node) :=
    let l := if x.1.atLeft then terminal Bin else (capture.price x.2.1).bid.incoming
    let r := if x.1.atRight then terminal Bin else (capture.price x.2.2).bid.outgoing
    bandEstimate s z d l r (coord x.2.1) (coord x.2.2) - x.1.due g x.2.1 x.2.2 +
        allowance g x.1.atLeft (-x.2.1) (x.1.dx g) + allowance g x.1.atRight x.2.2 (x.1.dy g)

theorem income_of_tables {p : Box} {g : Pass} {x : Node}
        (h : coord x.2.1 < coord x.2.2) (box : p.Contains (coord x.2.1) (coord x.2.2))
        (s : Interior → Probe) (hs : ∀ i, (s i).Valid p (boundary i))
        (z d : Bin → ℝ) (hd : ∀ i, 0 ≤ d i) :
        estimateIncome s z d g x ≤ capture.inputs.lowerIncome g x := by
    unfold estimateIncome Inputs.lowerIncome
    refine add_le_add (add_le_add (sub_le_sub ?_ le_rfl) le_rfl) le_rfl
    apply band_of_tables h box _ _ _ _ _ s hs z d hd
    · cases n : x.1.neg <;> cases e : x.1.last <;>
          norm_num [Tag.atLeft, Tag.atRight, n, e, terminal, Bid.incoming, Bid.outgoing]
    · split
      · exact monotone_const
      exact (price_mono _).2
    split
    · exact monotone_const
    exact (price_mono _).1

end
end Witsenhausen.Anchor.Discharge.ShapeCert
