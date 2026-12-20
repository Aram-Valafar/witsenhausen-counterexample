import AnchorRankRates

/-! Scalar tests at fixed corners only. For each signed band these are
one inner mass and two outer density comparisons, independent of phase. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

abbrev Boxes := Fin 6 → ℝ × ℝ

def fixedBoxes : Boxes := Fin.snoc fixedCaps (39.125,39.125)
def finalBoxes : Boxes :=
    Fin.snoc (fun i : Fin 5 => Reference.limits i.castSucc) (660477/16384,662428/16384)

def flipBounds (p : ℝ × ℝ) := (-p.2,-p.1)

def signed (b : Boxes) : Fin 12 → ℝ × ℝ :=
    ![flipBounds (b 5),flipBounds (b 4),flipBounds (b 3),flipBounds (b 2),flipBounds (b 1),
      flipBounds (b 0),b 0,b 1,b 2,b 3,b 4,b 5]

def contains (p : ℝ × ℝ) (x : ℝ) := x ∈ Icc p.1 p.2

structure Corners (u : RankRate) (b : Boxes) (i : Fin 11) : Prop where
    minimum : u.weight ≤ mass (signed b i.castSucc).2 (signed b i.succ).1
    outside : u.Test (signed b i.castSucc).1 (signed b i.succ).2

def Inside (P : Board 10) (b : Boxes) :=
    ∀ i, contains (signed b i.castSucc) (P.tile i).c ∧
        contains (signed b i.succ) (P.tile i).e ∧
        contains (signed b i.castSucc) (P.tile i).P.a ∧
        contains (signed b i.succ) (P.tile i).P.b

variable {b : Boxes} {x y c d : ℝ} {i : Fin 11} {u : RankRate} {P : Board 10}

theorem density_min (a : x ≤ c) (h : c ≤ y) :
        sourcePDF y ≤ sourcePDF c ∨ sourcePDF x ≤ sourcePDF c := by
    rcases le_total 0 c with p|p
    · exact Or.inl (sourcePDF_mono p h)
    exact Or.inr ((pdf_flip x).symm.le.trans
        ((sourcePDF_mono (neg_nonneg.mpr p) (neg_le_neg a)).trans (pdf_flip c).le))

theorem RankRate.Test.sub (h : u.Test x y) (p : 0 ≤ u.slope) (a : x ≤ c) (o : c ≤ d)
        (v : d ≤ y) : u.Test c d := by
    have m := mul_le_mul_of_nonneg_left (mass_mono a v) (by norm_num : (0:ℝ) ≤ 0.05)
    have k (z : ℝ) (j : z ∈ Icc x y) : 0.05*mass c d ≤ u.slope * sourcePDF z := by
        rcases density_min j.1 j.2 with g|g
        · exact m.trans (h.2.trans (mul_le_mul_of_nonneg_left g p))
        exact m.trans (h.1.trans (mul_le_mul_of_nonneg_left g p))
    exact ⟨k c ⟨a,o.trans v⟩,k d ⟨a.trans o,v⟩⟩

theorem Corners.fits (z : Corners u b i) (h : Inside P b) (p : 0 < u.slope)
        (o : (P.tile i).c < (P.tile i).e) (v : (P.tile i).P.a < (P.tile i).P.b) :
        u.Fits (P.tile i) := by
    obtain ⟨a,d,r,t⟩ := h i
    exact ⟨z.minimum.trans (mass_mono a.2 d.1),z.outside.sub p.le a.1 o.le d.2,
        z.outside.sub p.le r.1 v.le t.2⟩

theorem flip_contains {v : ℝ × ℝ} (h : contains v x) : contains (flipBounds v) (-x) :=
    ⟨neg_le_neg h.2,neg_le_neg h.1⟩

def inBoxes (b : Boxes) (e : Bool → Fin 6 → ℝ) := ∀ l i, contains (b i) (e l i)

theorem eleven_inside (q : Six) (H : Bool → ℝ) (F : Frame 5) (m : Bool)
        (h : inBoxes b (fun l => Fin.snoc (fun i : Fin 5 => q.atCut l i.castSucc) (H l)))
        (e : inBoxes b F.edge) : Inside (eleven q H F.long m) b := by
    have w (i : Fin 6) := flip_contains (h true i)
    have v (i : Fin 6) := flip_contains (e true i)
    intro i
    fin_cases i
    · exact ⟨w 5,w 4,v 5,v 4⟩
    · exact ⟨w 4,w 3,v 4,v 3⟩
    · exact ⟨w 3,w 2,v 3,v 2⟩
    · exact ⟨w 2,w 1,v 2,v 1⟩
    · exact ⟨w 1,w 0,v 1,v 0⟩
    · exact ⟨w 0,h false 0,v 0,e false 0⟩
    · exact ⟨h false 0,h false 1,e false 0,e false 1⟩
    · exact ⟨h false 1,h false 2,e false 1,e false 2⟩
    · exact ⟨h false 2,h false 3,e false 2,e false 3⟩
    · exact ⟨h false 3,h false 4,e false 3,e false 4⟩
    · exact ⟨h false 4,h false 5,e false 4,e false 5⟩

variable {q : Six} {p : Policy}

theorem fixed_inside (u : Fixed p q) (v : (cost p).toReal < provisional) :
        Inside (fixedBoard q) fixedBoxes := by
    apply eleven_inside
    · intro l i
      refine Fin.lastCases ?_ (fun j => ?_) i
      · exact ⟨le_rfl,le_rfl⟩
      simp only [fixedBoxes,Fin.snoc_castSucc]
      exact Ioo_subset_Icc_self (u.price.cuts l j)
    intro l i
    refine Fin.lastCases ?_ (fun j => ?_) i
    · change Reference.phasePoly ![39125000000000000,0,0,0,0,0]
          (200*outward (midpoint q.toFirst) l) ∈ Icc (39.125:ℝ) 39.125
      norm_num [Reference.phasePoly]
    rw [fixedBoxes,Fin.snoc_castSucc]
    have e : |200*outward (midpoint q.toFirst) l| ≤ 0.033634868 := by
        rw [abs_mul,abs_outward,abs_of_pos (by norm_num : (0:ℝ) < 200)]
        linarith only [fixed_phase u.price.charge v]
    obtain ⟨a,c⟩ := fixed_edges e j
    have k := fixed_limits.width j
    exact ⟨(le_add_of_nonneg_right k.le).trans a,c.trans (sub_le_self _ k.le)⟩

def SixthBox (q : Six) : Prop :=
    ∀ l, q.h l ∈ Icc (660477/16384:ℝ) (662428/16384)

theorem final_inside (d : SixthBox q)
        (n : ∀ l i, |finalDelta q l i| < finalWeights.limit i)
        (f : |midpoint q.toFirst| < 0.00000232505) : Inside (movingBoard q) finalBoxes := by
    apply eleven_inside
    · intro l i
      refine Fin.lastCases ?_ (fun j => ?_) i
      · exact d l
      simp only [finalBoxes,Fin.snoc_castSucc]
      exact Ioo_subset_Icc_self (final_locate n f l j)
    intro l i
    refine Fin.lastCases ?_ (fun j => ?_) i
    · change Reference.cut 5 (200*outward (midpoint q.toFirst) l) ∈
          Icc (660477/16384:ℝ) (662428/16384)
      rw [Reference.outer]
      norm_num
    rw [finalBoxes,Fin.snoc_castSucc]
    have e : |200*outward (midpoint q.toFirst) l| ≤ 0.00046501 := by
        rw [abs_mul,abs_outward,abs_of_pos (by norm_num : (0:ℝ) < 200)]
        linarith only [f]
    obtain ⟨a,c⟩ := final_edges e j
    have k : 0 < Reference.allowance j.castSucc := final_limits.width j
    exact ⟨(le_add_of_nonneg_right k.le).trans a,c.trans (sub_le_self _ k.le)⟩

end Cal

end

end Witsenhausen.Anchor
