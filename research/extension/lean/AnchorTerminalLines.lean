import AnchorBinaryMass

/-! Two separate linear interpolations. Each price uses a convex combination
of point-pair supports at a fixed knot, then concavity on its mass interval. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace TerminalGrid

open Binary

abbrev Prices := Fin 205 → ℝ
abbrev Samples := Fin 289 → Prices

def slope (j : Fin 205) : ℝ := j.val/512
def knot (i : Fin 289) : ℝ := 384*2^(i.val/48) * (1+(i.val%48:ℕ)/48 : ℝ)

theorem slope_range (j : Fin 205) : slope j ∈ Icc (0:ℝ) (204/512) := by
    have h : (j.val:ℝ) ≤ 204 := by exact_mod_cast Nat.le_of_lt_succ j.isLt
    exact ⟨by unfold slope; positivity,div_le_div_of_nonneg_right h (by norm_num)⟩

structure Line where
    rate : ℝ
    height : ℝ

def Line.agrees (L : Line) (M : ℝ) : Prop :=
    ∀ d ∈ Icc (6:ℝ) 9.5, L.height ≤ Binary.Q M d + L.rate*d

structure Row (M : ℝ) (v : Prices) : Prop where
    range : M ∈ Icc (384:ℝ) 24576
    close : ∀ d ∈ Icc (43/8:ℝ) 6,
        0 ≤ threshold 0.362 M d ∧ ∀ j, v j ≤ short 0.362 M d + slope j*d
    lines : ∀ j, ∃ S T : Line, S.agrees M ∧ T.agrees M ∧
        ∃ t ∈ Icc (0:ℝ) 1, slope j = (1-t)*S.rate+t*T.rate ∧
            v j ≤ (1-t)*S.height+t*T.height
    far : ∀ j, v j ≤ 9.5*slope j

structure Table (S : Samples) : Prop where
    check : Check terminal
    rows : ∀ i, Row (knot i) (S i)

def Interpolate (S : Samples) (M : ℝ) (v : Prices) :=
    ∃ i : Fin 288, ∃ t ∈ Icc (0:ℝ) 1,
        M = (1-t)*knot i.castSucc + t*knot i.succ ∧
        ∀ j, v j = (1-t)*S i.castSucc j + t*S i.succ j

variable {A : Cloud} {l r u M : ℝ} {S : Samples} {v : Prices}

theorem Row.bound (c : Check terminal) (h : Row M v)
        (w : A.Within l r) (b : r-l ≤ 0.362) (p : 43/8 ≤ u-A.center)
        (j : Fin 205) : v j ≤ B A M u + slope j*(u-A.center) := by
    let d := u-A.center
    have m : 0 < M := lt_of_lt_of_le (by norm_num) h.range.1
    rcases le_or_gt d 6 with a|a
    · obtain ⟨k,s⟩ := h.close _ ⟨p,a⟩
      exact (s j).trans (add_le_add (short_bound w m b (by linarith) (by linarith) k) le_rfl)
    rcases le_or_gt d 9.5 with z|z
    · have k : Fits terminal M l r u u := by
          refine ⟨h.range,b,by norm_num [terminal],?_,?_⟩
          · change 45/8 ≤ u-r
            unfold d at a
            linarith [w.center.1]
          change u-l ≤ 9.862
          unfold d at z
          linarith [w.center.2]
      obtain ⟨L,R,f,g,t,o,e,y⟩ := h.lines j
      rw [e]
      have s := add_le_add (mul_le_mul_of_nonneg_left (f d ⟨a.le,z⟩) (sub_nonneg.mpr o.2))
          (mul_le_mul_of_nonneg_left (g d ⟨a.le,z⟩) o.1)
      change v j ≤ B A M u + _*d
      have i : Binary.Q M d ≤ B A M u := contract w c m k
      linarith only [s,y,i]
    apply le_trans (h.far j)
    linarith only [mul_le_mul_of_nonneg_left z.le (slope_range j).1,B_nn A m.le u]

theorem Interpolate.bound (h : Interpolate S M v) (c : Table S)
        (w : A.Within l r) (b : r-l ≤ 0.362) (p : 43/8 ≤ u-A.center)
        (j : Fin 205) : v j ≤ B A M u + slope j*(u-A.center) := by
    obtain ⟨i,t,g,e,h⟩ := h
    have a := c.rows i.castSucc
    have d := c.rows i.succ
    have m := sub_nonneg.mpr g.2
    have o := chord A (by linarith [a.range.1] : 0 ≤ knot i.castSucc)
        (by linarith [d.range.1] : 0 ≤ knot i.succ) u m g.1 (by ring)
    rw [e,h]
    linarith only [o,mul_le_mul_of_nonneg_left (a.bound c.check w b p j) m,
        mul_le_mul_of_nonneg_left (d.bound c.check w b p j) g.1]

end TerminalGrid

end

end Witsenhausen.Anchor
