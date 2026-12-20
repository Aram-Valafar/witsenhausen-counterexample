import Discharge.ShapeCert.Income.Base

open Set
namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income

open Shape Cal Transform.Fixed.Debit

set_option maxHeartbeats 2000000
set_option maxRecDepth 2000
set_option exponentiation.threshold 1024

open private Gauss.reflect_prob from Discharge.ShapeCert.Trials.Stage

private theorem pdf_neg (x : ℝ) : sourcePDF (-x) = sourcePDF x := by
    rw [sourcePDF_exp (-x),sourcePDF_exp x,neg_sq]

private theorem L_neg (x : ℝ) : L (-x) = L x := by rw [L,L,pdf_neg]

private theorem J_neg (x : ℝ) : J (-x) = 25 - J x := by
    rw [J,J,pdf_neg,Gauss.reflect_prob]
    ring

private theorem loc_neg (i : ℤ) : coord (-i) = -coord i := by simp [coord,neg_div]

private theorem mass_neg {a b : ℝ} (h : a < b) : mass (-b) (-a) = mass a b := by
    rw [Shape.mass_eq (neg_le_neg h.le),Shape.mass_eq h.le,Gauss.reflect_prob,Gauss.reflect_prob]
    ring

theorem weight_mirror {i j : ℤ} (h : i < j) : Draw.weight (-j) (-i) = Draw.weight i j := by
    rw [Draw.weight,Draw.weight,loc_neg,loc_neg]
    exact mass_neg (div_lt_div_of_pos_right (by exact_mod_cast h) (by norm_num))

set_option maxRecDepth 8400 in
private theorem symmetric_ticks : ∀ i : Bin,
        rankTick i.val + rankTick (i.rev.val+1) = 2^21 := by decide +kernel

private theorem left_rev (i : Bin) : rankMesh.r i.rev = 1 - rankMesh.l i := by
    change Shape.rank (i.rev.val+1) = 1 - Shape.rank i.val
    have e := congrArg (Nat.cast (R := ℝ)) (symmetric_ticks i)
    rw [Nat.cast_add,Nat.cast_pow,Nat.cast_ofNat] at e
    rw [Shape.rank,Shape.rank,eq_sub_iff_add_eq,← add_div,add_comm,e]
    norm_num

private theorem right_rev (i : Bin) : rankMesh.l i.rev = 1 - rankMesh.r i := by
    have e := left_rev i.rev
    rw [Fin.rev_rev] at e
    linarith only [e]

private theorem w_rev (i : Bin) : rankMesh.m.w i.rev = rankMesh.m.w i := by
    change rankMesh.r i.rev - rankMesh.l i.rev = rankMesh.r i - rankMesh.l i
    rw [left_rev,right_rev]
    ring

private theorem quant_rev {a b t : ℝ} (h : a < b) (ht : t ∈ Icc (0:ℝ) 1) :
        Shape.Q (-b) (-a) (1-t) = -Shape.Q a b t := by
    apply F_strict.injective
    rw [Q_prob (neg_lt_neg h),Gauss.reflect_prob,Gauss.reflect_prob,Q_prob h,clip_id ht,
        clip_id (show 1-t ∈ Icc (0:ℝ) 1 from ⟨sub_nonneg.mpr ht.2,sub_le_self _ ht.1⟩),
        mass_neg h,Shape.mass_eq h.le]
    ring

private theorem bin_rev {a b : ℝ} (h : a < b) (i : Bin) :
        binMean (-b) (-a) i.rev = -binMean a b i := by
    obtain ⟨hl,hm,hr⟩ := rankMesh.inside i
    rw [binMean,binMean,w_rev,mass_neg h,left_rev,right_rev,
        quant_rev h ⟨hl,hm.le.trans hr⟩,quant_rev h ⟨hl.trans hm.le,hr⟩,L_neg,L_neg]
    ring

private noncomputable def opposite (s : Side Bin) : Side Bin :=
    ⟨-s.mean,s.k,fun i => -s.e i.rev⟩

private theorem reversed {a b : ℝ} (h : a < b) (l r : Side Bin) :
        rankCost (opposite r) (opposite l) (-b) (-a) = rankCost l r a b := by
    have center (i : Bin) : rankMesh.m.center (binMean (-b) (-a)) i.rev =
            -rankMesh.m.center (binMean a b) i := by
        rw [Weights.center,Weights.center,bin_rev h,Weights.mean,Weights.mean]
        conv => lhs; arg 2; arg 1; rw [← Equiv.sum_comp Fin.revPerm]
        simp only [Fin.revPerm_apply,bin_rev h,w_rev,mul_neg,Finset.sum_neg_distrib]
        ring
    have sq : (∑ i, rankMesh.m.w i * binMean (-b) (-a) i ^ 2) =
            ∑ i, rankMesh.m.w i * binMean a b i ^ 2 := by
        conv => lhs; rw [← Equiv.sum_comp Fin.revPerm]
        simp only [Fin.revPerm_apply,bin_rev h,neg_sq,w_rev]
    have cc : centeredCost rankMesh.m (opposite r) (opposite l) (binMean (-b) (-a)) =
            centeredCost rankMesh.m l r (binMean a b) := by
        simp only [centeredCost]
        conv => lhs; rw [← Equiv.sum_comp Fin.revPerm]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [Fin.revPerm_apply,center,w_rev]
        simp only [opposite,Fin.rev_rev]
        ring
    simp only [rankCost,sq,cc,mass_neg h,J_neg,L_neg]
    simp only [opposite]
    ring

private theorem charge_neg (i j : ℤ) : Shape.charge (-i) (-j) = Shape.charge i j := by
    rw [Shape.charge,Shape.charge,loc_neg,loc_neg,Gauss.reflect_prob,Gauss.reflect_prob]
    rw [show 1-F (coord i)-(1-F (coord j)) = -(F (coord i)-F (coord j)) by ring,neg_sq]
    change _ / min (sourcePDF (-coord i)) (sourcePDF (-coord j)) = _
    rw [pdf_neg,pdf_neg]
    rfl

private theorem sag_neg (t : Bool) (n i : ℤ) : sag t n (-i) = sag t n i := by
    rw [sag,sag,show -i-n = -(i+n) by ring,show -i+n = -(i-n) by ring,
        charge_neg,charge_neg,max_comm]

private theorem right_price (d : Capture) (j : ℤ) (i : Bin) :
        (d.price (-j)).right i = -(d.price j).left i.rev := by
    simp only [Capture.price,Int.natAbs_neg,Fin.rev_rev]
    split_ifs <;> omega

private theorem incoming (d : Capture) (j : ℤ) :
        (d.price (-j)).bid.incoming = opposite (d.price j).bid.outgoing := by
    simp only [Prices.bid,Bid.incoming,Bid.outgoing,opposite,right_price,Int.cast_neg,neg_div]
    have h : (d.price (-j)).impulse = (d.price j).impulse := by
        simp only [Capture.price,Int.natAbs_neg]
    rw [h]

private theorem outgoing (d : Capture) (j : ℤ) :
        (d.price (-j)).bid.outgoing = opposite (d.price j).bid.incoming := by
    have r (i : Bin) : (d.price (-j)).left i = -(d.price j).right i.rev := by
        simpa only [neg_neg,Fin.rev_rev] using
            (congrArg Neg.neg (right_price d (-j) i.rev)).symm
    have h : (d.price (-j)).impulse = (d.price j).impulse := by
        simp only [Capture.price,Int.natAbs_neg]
    simp only [Prices.bid,Bid.incoming,Bid.outgoing,opposite,r,Int.cast_neg,neg_div,h,neg_neg]

private theorem terminal_flip : opposite (terminal Bin) = terminal Bin := by
    simp [opposite,terminal]

private theorem flip_if (t : Bool) (s : Side Bin) :
        (if t then terminal Bin else opposite s) =
            opposite (if t then terminal Bin else s) := by
    cases t <;> simp [terminal_flip]

theorem income_mirror (g : Pass) (x : Node) (h : x.2.1 < x.2.2) :
        capture.inputs.lowerIncome g (mirror x) = capture.inputs.lowerIncome g x := by
    obtain ⟨⟨k,n,s⟩,i,j⟩ := x
    change i < j at h
    have h' : coord i < coord j := div_lt_div_of_pos_right (by exact_mod_cast h) (by norm_num)
    simp only [Inputs.lowerIncome,Capture.inputs,mirror,Tag.atLeft,Tag.atRight,Bool.not_not,
        loc_neg,Tag.due,Tag.dx,Tag.dy,Tag.spacing,neg_neg,sag_neg,incoming,outgoing,flip_if,
        reversed h']
    cases n <;> simp only [Bool.not_false,Bool.not_true,if_true,
        Bool.false_eq_true,if_false] <;> ring

theorem Certified.both {g : Pass} {x : Node} {lo hi cash : ℤ}
        (h : Certified g x lo hi cash) (ord : x.2.1 < x.2.2) : Both g x lo hi cash := by
    refine ⟨h,?_⟩
    rw [Certified,income_mirror g x ord]
    exact ⟨by rw [mirror]; dsimp only; rw [weight_mirror ord]; exact h.1,h.2⟩

end Witsenhausen.Anchor.Discharge.ShapeCert.Income
