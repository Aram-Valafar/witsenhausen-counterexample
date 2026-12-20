import Discharge.ShapeCert.Charts.Tiles

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Regions

open Shape Pass Layer Set

set_option maxHeartbeats 3000000

variable {g : Pass} {k : Layer} {last : Bool} {a b : ℝ}

/-- The initial box, including the two valid choices at the third-band
switch, in units of 1/40960. -/
theorem initial (d : Domain g k last a b) :
        permitted g k last = true ∧ (limits g last k).holds (5*a) (5*b) := by
    have h := d.limits
    have v := d.stop
    cases k
    · simp only [bounds,firstRange,mem_Icc] at h
      simp only [ends] at v
      rw [if_neg (by simp [h.1])] at h
      simp only [permitted,h.1,v,Bool.not_false,Bool.and_self,true_and,limits,
          Slab.holds,Box.holds]
      norm_num
      constructor
      · constructor <;> linarith only [h.2.1.1,h.2.1.2]
      exact ⟨⟨by linarith only [h.2.2.1.1],by linarith only [h.2.2.1.2]⟩,
          by constructor <;> linarith only [h.2.2.2.1,h.2.2.2.2]⟩
    · simp only [bounds,firstRange,mem_Icc] at h
      simp only [ends] at v
      simp only [permitted,v,Bool.not_false,true_and,limits,Slab.holds,Box.holds]
      split at h <;> rename_i e <;> simp only [mem_Icc] at h <;> norm_num [e] <;>
          refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,?_,?_⟩ <;> linarith
    · simp only [bounds,mem_Icc] at h
      simp only [ends] at v
      norm_num [permitted,v,limits,Slab.holds,Box.holds]
      refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,?_,?_⟩ <;> linarith
    · simp only [bounds,mem_Icc] at h
      simp only [ends] at v
      split at v
      · rename_i e
        have h₃ := h.2.2.2 e
        norm_num [permitted,limits,v,e,Slab.holds,Box.holds]
        refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,?_,?_⟩ <;> linarith
      rename_i e
      rcases v with ⟨rfl,hv⟩ | ⟨rfl,hv⟩ <;>
          norm_num [permitted,limits,e,Slab.holds,Box.holds] <;>
          refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,?_,?_⟩ <;> linarith
    · simp only [bounds,mem_Icc] at h
      simp only [ends] at v
      split at h
      · rename_i e
        by_cases hg : g = late₂
        · have h₃ := h.2.2.2 hg
          norm_num [permitted,limits,v,if_pos e,hg,extended,Slab.holds,Box.holds]
          refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,?_,?_⟩ <;> linarith
        norm_num [permitted,limits,v,e,hg,Slab.holds,Box.holds]
        refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,?_,?_⟩ <;> linarith
      rename_i e
      norm_num [permitted,limits,v,e,Slab.holds,Box.holds]
      refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,?_,?_⟩ <;> linarith

private theorem restrict_holds {x : ℝ} {u v : Box}
        (h : u.holds (5*x)) (p : v.holds x) :
        (restrict u v).holds (5*x) := by
    simp only [Box.holds, restrict, Int.cast_min, Int.cast_max, Int.cast_mul,
        Int.cast_ofNat, max_le_iff, le_min_iff] at *
    exact ⟨⟨h.1, by linarith only [p.1]⟩, h.2, by linarith only [p.2]⟩

private theorem meet_holds {u : Slab} {j : Pass}
        (h : u.holds (5*a) (5*b)) (p : (j.envelope k).holds a b) :
        (meet u j k).holds (5*a) (5*b) := by
    refine ⟨restrict_holds h.1 p.1, restrict_holds h.2.1 p.2.1, ?_⟩
    have e := h.2.2
    rw [← mul_sub] at e ⊢
    exact restrict_holds e p.2.2

theorem trimmed (d : Domain g k last a b) :
        (trim (limits g last k) g k).holds (5*a) (5*b) := by
    have h := (initial d).2
    have use : ∀ p, prior g p → k ≠ fourth → p.uses k := by
        intro p hp hk
        cases k <;> simp_all only [Pass.uses,ne_eq,not_true_eq_false]
        have j := d.limits.1
        cases g <;> cases p <;> simp_all [prior,single]
    unfold trim
    cases g
    · exact h
    · dsimp only
      split
      · exact h
      exact meet_holds h (d.earlier split₁ rfl (use _ rfl ‹_›))
    · exact h
    · dsimp only
      split
      · exact h
      exact meet_holds h (d.earlier double₁ rfl (use _ rfl ‹_›))
    · dsimp only
      split
      · exact h
      refine meet_holds (meet_holds h ?_) ?_
      · exact d.earlier double₁ (.inl rfl) (use _ (.inl rfl) ‹_›)
      exact d.earlier double₂ (.inr rfl) (use _ (.inr rfl) ‹_›)
    · refine meet_holds ?_ (d.earlier late₁ (.inr (.inr rfl)) (by cases k <;> simp [Pass.uses]))
      dsimp only
      split
      · exact h
      refine meet_holds (meet_holds h ?_) ?_
      · exact d.earlier double₁ (.inl rfl) (use _ (.inl rfl) ‹_›)
      exact d.earlier double₂ (.inr (.inl rfl)) (use _ (.inr (.inl rfl)) ‹_›)

/-- Strict closeness matters at an exact grid point. -/
def Align (a : ℝ) (i s : ℤ) : Prop :=
    |a*8192-i| < (s:ℝ) ∧ i % s = 0

theorem of_draw {s : ℤ} (hs : 0 < s) (x : ℝ) (r : Bool) :
        Align x ((Draw.grid s x).tick r) s := by
    have pos : (0 : ℝ) < s := by exact_mod_cast hs
    cases r
    · change Align x (Draw.low s x) s
      have e := Draw.low_bound hs x
      exact ⟨abs_lt.mpr (by constructor <;> linarith), by simp [Draw.low]⟩
    change Align x (Draw.high s x) s
    have e := Draw.high_bound hs x
    exact ⟨abs_lt.mpr (by constructor <;> linarith), by simp [Draw.high]⟩

theorem Align.neg {s i : ℤ} (h : Align a i s) : Align (-a) (-i) s := by
    constructor
    · rw [Int.cast_neg, neg_mul, neg_sub_neg, abs_sub_comm]
      exact h.1
    exact Int.emod_eq_zero_of_dvd (dvd_neg.mpr (Int.dvd_of_emod_eq_zero h.2))

private theorem rounded {s i : ℤ} {v : Box} (h : v.holds (5*a))
        (p : |a*8192-i| < (s:ℝ)) : (expand v s).tick i := by
    have t := abs_lt.mp p
    have h₀ : v.lo < 5 * (i + s) := by
        have z : (v.lo : ℝ) < 5 * ((i:ℝ) + s) := by linarith only [h.1,t.2]
        exact_mod_cast z
    have h₁ : 5 * (i - s) < v.hi := by
        have z : 5 * ((i:ℝ) - s) < (v.hi:ℝ) := by linarith only [h.2,t.1]
        exact_mod_cast z
    unfold Box.tick expand
    dsimp only
    omega

theorem aligned {i j : ℤ} (d : Domain g k last a b)
        (hi : Align a i (Tag.mk k false last |>.dx g))
        (hj : Align b j (Tag.mk k false last |>.dy g)) :
        Contains g k last i j := by
    have h := trimmed d
    refine ⟨?_,hi.2,hj.2⟩
    rw [frame, if_pos (initial d).1]
    refine ⟨rounded h.1 hi.1,rounded h.2.1 hj.1,?_⟩
    have s := h.2.2
    rw [← mul_sub] at s
    apply rounded s
    rw [Int.cast_sub,Int.cast_add,abs_lt]
    constructor <;> linarith only [abs_lt.mp hi.1,abs_lt.mp hj.1]

theorem positive {i j : ℤ} (e : Corner g (⟨k,false,last⟩,i,j) a b) :
        Contains g k last i j := by
    rcases e with ⟨d,⟨u,hu⟩,⟨v,hv⟩⟩
    have h := (Tag.mk k false last).regular g
    dsimp only at hu hv
    rw [← hu,← hv]
    exact aligned (a := a) (b := b) d (of_draw h.1 a u) (of_draw h.2.2.1 b v)

theorem negative {i j : ℤ} (e : Corner g (⟨k,true,last⟩,i,j) a b) :
        Contains g k last (-j) (-i) := by
    rcases e with ⟨d,⟨u,hu⟩,⟨v,hv⟩⟩
    have h := (Tag.mk k true last).regular g
    dsimp only at hu hv
    rw [← hu,← hv]
    exact aligned (a := -b) (b := -a) d (of_draw h.2.2.1 b v).neg (of_draw h.1 a u).neg

end Witsenhausen.Anchor.Discharge.ShapeCert.Regions
