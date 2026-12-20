import Discharge.ShapeCert.Income.Risk

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income

open Shape Cal Gauss Wide Set Transform.Fixed.Debit

set_option maxHeartbeats 1200000
set_option maxRecDepth 2500
set_option exponentiation.threshold 1024

noncomputable def lhs (i : ℤ) := (capture.price i).bid.incoming

noncomputable def rhs (last : Bool) (j : ℤ) :=
    if last then terminal Bin else (capture.price j).bid.outgoing

def jump (last : Bool) (p q : Table) :=
    (Wide.int ((if last then 0 else q.impulse)-p.impulse)).per (2^45)

def rightPrice (last : Bool) (q : Table) := if last then zeroPrice else q.left

def slope (last : Bool) := (nat (if last then 659046 else 290000)).per 1000000

def toll (g : Pass) (last : Bool) (dx dy i j : ℤ) :=
    Wide.fromSpan (bonus g last j dy) -
        (Wide.fromSpan (sagBox false dx i) + Wide.fromSpan (sagBox last dy j))

def rate (g : Pass) (last : Bool) (dx dy i j : ℤ) (D : Ledger) (m n : ℤ) (p q : Table) :=
    payment D.columns D.residual p.right (rightPrice last q)
        (position i (axis m)) (position j (axis n)) i j (jump last p q) (slope last)
        (toll g last dx dy i j)

variable {i j dx dy m n : ℤ} {p q : Table} {D : Ledger}

theorem jump_ok (hp : p.Valid i) (hq : q.Valid j) (last : Bool) :
        (jump last p q).Holds ((lhs i).mean+(rhs last j).mean) := by
    convert (int_ok ((if last then 0 else q.impulse)-p.impulse)).per (by decide : 0 < 2^45)
        using 1
    cases last <;> simp only [lhs,rhs,Bool.false_eq_true,if_false,if_true,terminal,
        Bid.incoming,Bid.outgoing,Prices.bid,hp.impulse,hq.impulse,scale,
        Int.cast_sub,Int.cast_zero,Nat.cast_pow,Nat.cast_ofNat] <;> ring

theorem slope_ok (i j : ℤ) (last : Bool) :
        let k := 0.04+(lhs i).k+(rhs last j).k
        k ∈ Ioc (0:ℝ) 1.01 ∧ (slope last).Holds k ∧ 0 < (slope last).lo := by
    intro k
    refine ⟨?_,?_,?_⟩
    · cases last <;> norm_num [k,lhs,rhs,Bid.incoming,Bid.outgoing,terminal]
    · convert (nat_ok (if last then 659046 else 290000)).per (by decide : 0 < 1000000)
          using 1
      cases last <;> norm_num [k,lhs,rhs,Bid.incoming,Bid.outgoing,terminal]
    cases last <;> decide

theorem right_ok (hq : q.Valid j) (last : Bool) :
        ∃ v : Bin → ℤ, (rightPrice last q).Valid v ∧ (rhs last j).e = reals 18 v ∧
            Monotone (rhs last j).e := by
    cases last
    · exact ⟨_,hq.left,rfl,(price_mono j).1⟩
    exact ⟨_,zeroPrice_valid,by funext x; simp [rhs,terminal,reals],monotone_const⟩

def conditions (last : Bool) (dx dy i j : ℤ) :=
    sagValid dx i ∧ sagValid dy j ∧ (last = true → 0 ≤ j+dy ∧ j+dy ≤ 268000) ∧
        0 < (probability i j).lo

instance (last : Bool) (dx dy i j : ℤ) : Decidable (conditions last dx dy i j) := by
    unfold conditions
    infer_instance

theorem rate_ok (g : Pass) (last : Bool) (h : conditions last dx dy i j)
        (cert : D.Valid m n) (hp : p.Valid i) (hq : q.Valid j)
        (ht : (tile m n).Inside (coord i) (coord j) (coord (reachTick m n))) :
        ∃ u, (rate g last dx dy i j D m n p q).Holds u ∧
            u ≤ rankCost (lhs i) (rhs last j) (coord i) (coord j) -
                (sag false dx i + sag last dy j) + allowance g last j dy := by
    obtain ⟨hl,hr,he,hm⟩ := h
    obtain ⟨v,hv,ev,mv⟩ := right_ok hq last
    obtain ⟨hk,hs,ps⟩ := slope_ok i j last
    have c := (fromSpan_ok (bonus_ok g last he)).sub ((fromSpan_ok (sag_ok false hl)).add
        (fromSpan_ok (sag_ok last hr)))
    obtain ⟨u,r,b⟩ := band_bound (lhs i) (rhs last j) _ _ hp.right hv rfl ev (price_mono i).2
        mv hk cert ht hl.1 hr.1 hm (jump_ok hp hq last) hs ps c
    exact ⟨u,r,by linarith only [b]⟩

def lower (x : Wide) : ℤ := ((x.a:ℤ)-x.d)*2^68 / (S:ℤ)
def upper (x : Wide) : ℤ := -lower (-x)

private theorem lower_ok {p : Wide} {x : ℝ} (h : p.Holds x) : (lower p:ℝ)/2^68 ≤ x := by
    have hp := Wide.pos
    have b : (lower p:ℝ) * S ≤ ((p.a:ℝ)-p.d)*2^68 := by
        have z := Int.ediv_mul_le (((p.a:ℤ)-p.d)*2^68) (by decide : (S:ℤ) ≠ 0)
        unfold lower
        exact_mod_cast z
    rw [div_le_iff₀ (by norm_num : (0:ℝ) < 2^68),← mul_le_mul_iff_left₀ hp]
    linarith only [b,h.bounds.1]

private theorem upper_ok {p : Wide} {x : ℝ} (h : p.Holds x) : x ≤ (upper p:ℝ)/2^68 := by
    rw [upper,Int.cast_neg,neg_div,le_neg]
    exact lower_ok h.neg

def direct (k : Layer) (last : Bool) := Tag.mk k false last

abbrev Extra := Pass → Layer → Bool → ℤ → ℤ → ℤ → ℤ → ℤ → Bool

def Earns (f : Extra) (g : Pass) (k : Layer) (last : Bool) (i j : ℤ) :=
    ∃ lo hi cash, Both g (direct k last,i,j) lo hi cash ∧ f g k last i j lo hi cash = true

noncomputable def checkOne (D : Ledger) (m n : ℤ) (f : Extra) (g : Pass)
        (k : Layer) (last : Bool) (i j : ℤ) : Bool :=
    let dx := (direct k last).dx g
    let dy := (direct k last).dy g
    let c := probability i j
    let w := rate g last dx dy i j D m n (KnotTree.table i) (KnotTree.table j)
    KnotTree.needed i && KnotTree.needed j && decide (conditions last dx dy i j) &&
        f g k last i j (lower c) (upper c) (lower w)

theorem checkOne_ok {f : Extra} {g : Pass} {k : Layer} {last : Bool}
        (cert : D.Valid m n) (h : checkOne D m n f g k last i j = true)
        (ord : i < j) (u : (i+512)/1024 = m) (v : (j+512)/1024 = n) :
        Earns f g k last i j := by
    simp only [checkOne,Bool.and_eq_true,decide_eq_true_eq] at h
    have box := inside cert.dims ord u v
    have pr := mass_ok box.ord (atTick_ok _ h.1.2.1.1) (atTick_ok _ h.1.2.2.1.1)
    obtain ⟨w,hc,e⟩ := rate_ok g last h.1.2 cert (KnotTree.valid i h.1.1.1)
        (KnotTree.valid j h.1.1.2) box
    refine ⟨_,_,_,Certified.both ?_ ord,h.2⟩
    refine ⟨⟨lower_ok pr,upper_ok pr⟩,(lower_ok hc).trans ?_⟩
    simpa only [direct,Inputs.lowerIncome,Capture.inputs,Tag.atLeft,Tag.atRight,
        Bool.not_false,Bool.false_and,Bool.true_and,Bool.false_eq_true,if_false,
        lhs,rhs,Tag.due,allowance,false_and,add_zero] using e

end Witsenhausen.Anchor.Discharge.ShapeCert.Income
