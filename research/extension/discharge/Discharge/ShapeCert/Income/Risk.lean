import Discharge.ShapeCert.Income.Ledger
import Discharge.ShapeCert.Income.Symmetry
import Discharge.ShapeCert.Trials.KnotTree
import Discharge.ShapeCert.Trials.ZeroPrice

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income

open Shape Cal Gauss Wide Set Transform.Fixed.Debit

set_option maxHeartbeats 1600000
set_option maxRecDepth 2500
set_option exponentiation.threshold 1024

def risk (p k m first second mean square mixed residual : Wide) : Wide :=
    let μ := first * m.inv
    let v := second - m * (μ*μ)
    p * μ - (times 25 (p*p) * m.inv).per 4 + v.per 25 -
        ((times 4 v).per 625 + m * square - (times 4 (mixed-first*mean)).per 25) *
        (k.inv.per 4) + ((k.inv - (nat 100).per 101)*m*residual).per 625

def probability (i j : ℤ) := (cdf (atTick j)-cdf (atTick i)).clean

def payment (C : ℕ → ℕ → ℕ) (A : Plane) (p q : PriceData) (x y : Wide)
        (i j : ℤ) (jump k toll : Wide) : Wide :=
    let l := atTick i
    let r := atTick j
    let a := times 25 (pdf l)
    let b := times 25 (pdf r)
    let m := probability i j
    let t := (a-b).clean
    let v := times 25 ((cdf r - loc j*pdf r) - (cdf l - loc i*pdf l))
    let u := (edge p 1023 + edge q 1023)*a - (edge p 0 + edge q 0)*b + height C p q x y
    let d := m*m*(A.c+A.x*x+A.y*y)
    risk jump k m t v (Wide.int (p.total+q.total) |>.per (2^39))
        (Wide.int (squareSum p q) |>.per (2^57)) u d + toll

theorem risk_ok {p k m t v a s u d : Wide} {P K M T V A S U D : ℝ}
        (hp : p.Holds P) (hk : k.Holds K) (hm : m.Holds M)
        (ht : t.Holds T) (hv : v.Holds V) (ha : a.Holds A) (hs : s.Holds S)
        (hu : u.Holds U) (hd : d.Holds D) (pk : 0 < k.lo) (pm : 0 < m.lo) :
        (risk p k m t v a s u d).Holds (bandValue P K M T V A S U D) := by
    have r := hm.inv pm
    have q := hk.inv pk
    have μ := ht.mul r
    have y := hv.sub (hm.mul (μ.mul μ))
    have z := ((hp.mul μ).sub ((((hp.mul hp).times 25).mul r).per
        (by decide : 0 < 4))).add (y.per (by decide : 0 < 25))
    have l := (((y.times 4).per (by decide : 0 < 625)).add (hm.mul hs)).sub
        (((hu.sub (ht.mul ha)).times 4).per (by decide : 0 < 25))
    have b := (((q.sub ((nat_ok 100).per (by decide : 0 < 101))).mul hm).mul hd).per
        (by decide : 0 < 625)
    convert (z.sub (l.mul (q.per (by decide : 0 < 4)))).add b using 1
    unfold bandValue
    push_cast
    ring

variable {i j : ℤ} {l r : Gauss.Row} {a b : ℝ} {p q : PriceData} {v w : Bin → ℤ}

theorem before_ok (hl : l.Contains a) : (times 25 (pdf l)).Holds (-L a) := by
    simpa only [L,Nat.cast_ofNat,neg_mul,neg_neg] using (pdf_ok hl).times 25

theorem first_ok (hl : l.Contains a) (hr : r.Contains b) :
        (times 25 (pdf l)-times 25 (pdf r)).clean.Holds (L b-L a) := by
    rw [show L b-L a = -L a- -L b by ring]
    exact ((before_ok hl).sub (before_ok hr)).clean

theorem second_ok {X Y : Wide} (hl : l.Contains a) (hr : r.Contains b)
        (hx : X.Holds a) (hy : Y.Holds b) :
        (times 25 ((cdf r-Y*pdf r)-(cdf l-X*pdf l))).Holds (J b-J a) := by
    have u := (((cdf_ok hr).sub (hy.mul (pdf_ok hr))).sub
        ((cdf_ok hl).sub (hx.mul (pdf_ok hl)))).times 25
    convert u using 1
    unfold J
    push_cast
    ring

theorem mass_ok (h : coord i < coord j) (hi : (atTick i).Contains (coord i))
        (hj : (atTick j).Contains (coord j)) :
        (probability i j).Holds (mass (coord i) (coord j)) := by
    rw [Shape.mass_eq h.le]
    exact ((cdf_ok hj).sub (cdf_ok hi)).clean

theorem sum_ok' (hp : p.Valid v) (hq : q.Valid w) :
        ((Wide.int (p.total+q.total)).per (2^39)).Holds
            (priceMean (fun i => reals 18 v i+reals 18 w i)) ∧
        ((Wide.int (squareSum p q)).per (2^57)).Holds
            (priceSquare (fun i => reals 18 v i+reals 18 w i)) := by
    rw [mean_add hp hq,square_add hp hq]
    constructor
    · simpa only [Nat.cast_pow,Nat.cast_ofNat] using
          (int_ok (p.total+q.total)).per (by decide : 0 < 2^39)
    simpa only [Nat.cast_pow,Nat.cast_ofNat] using
        (int_ok (squareSum p q)).per (by decide : 0 < 2^57)

set_option maxHeartbeats 550000 in
theorem band_bound (l r : Side Bin) (p q : PriceData) {v w : Bin → ℤ}
        (hv : p.Valid v) (hw : q.Valid w)
        (el : l.e = reals 18 v) (er : r.e = reals 18 w)
        (ml : Monotone l.e) (mr : Monotone r.e)
        (hk : 0.04+l.k+r.k ∈ Ioc (0:ℝ) 1.01)
        {D : Ledger} {m n : ℤ} (cert : D.Valid m n)
        (ht : (tile m n).Inside (coord i) (coord j) (coord (reachTick m n)))
        (hi : i.natAbs ≤ 294912) (hj : j.natAbs ≤ 294912)
        (hm : 0 < (probability i j).lo)
        {P K T : Wide} {cost : ℝ} (jump : P.Holds (l.mean+r.mean))
        (slope : K.Holds (0.04+l.k+r.k)) (pk : 0 < K.lo) (toll : T.Holds cost) :
        ∃ u, (payment D.columns D.residual p q (position i (axis m)) (position j (axis n))
            i j P K T).Holds u ∧ u ≤ rankCost l r (coord i) (coord j) + cost := by
    obtain ⟨⟨_,da,db⟩,⟨z,hz⟩,⟨t,ht'⟩⟩ := cert
    have hx := position_ok da hi
    have hy := position_ok db hj
    have ei := atTick_ok i hi
    have ej := atTick_ok j hj
    obtain ⟨mix',lo⟩ := checkMixed_ok ht hz hv hw hx hy
    obtain ⟨u,hu,bu⟩ := checkVariance_ok ht ht' hx hy
    have a := ((edge_ok hv 0).add (edge_ok hw 0)).mul (before_ok ei)
    have b := ((edge_ok hv (Fin.last 1023)).add
        (edge_ok hw (Fin.last 1023))).mul (before_ok ej)
    have f := (a.sub b).add mix'
    have h := mass_ok ht.ord ei ej
    have g := (h.mul h).mul hu
    obtain ⟨mean',sq⟩ := sum_ok' hv hw
    have bound := (risk_ok jump slope h (first_ok ei ej) (second_ok ei ej (loc_ok i) (loc_ok j))
        mean' sq f g pk hm).add toll
    refine ⟨_,bound,add_le_add ?_ le_rfl⟩
    have z' := band_lower ht.ord l r hk (fun k => speed (coord i) (coord j) (middle k))
        (fun k => rankValue (tile m n) k (z k.val) (coord i) (coord j))
        (fun k => add_le_add (ml (Fin.castSucc_lt_succ k).le) (mr (Fin.castSucc_lt_succ k).le))
        lo (fun _ => (speed_pos ht.ord _).le)
        (fun k => by
            unfold speed middle
            exact (div_mul_cancel₀ _ (sourcePDF_pos _).ne').le)
    dsimp only at z'
    rw [el,er] at z'
    rw [pow_two] at bu
    exact (band_mono hk (h.pos hm).le le_rfl bu).trans z'

end Witsenhausen.Anchor.Discharge.ShapeCert.Income
