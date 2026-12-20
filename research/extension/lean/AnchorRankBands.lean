import AnchorRankTube

/-! All eleven actual intervals inherit the required physical slope.
Cropping at the fixed endpoint and taking the full sixth band are both
instances of the same interval argument. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {s : ℝ → ℝ} {a b c k z : ℝ} {p : Policy} {l : Bool} {q : Six}

theorem widen (h : Ramp s a b k) (e : k ≤ 0.05) : Ramp s a b 0.05 :=
    ⟨h.mono,h.order,by norm_num,fun u v m =>
        (h.lip u v m).trans (mul_le_mul_of_nonneg_right e (sub_nonneg.mpr m))⟩

theorem reverse_ramp (h : Ramp (enc p true) a b 0.05) : Ramp p.signal (-b) (-a) 0.05 := by
    simpa [enc,turn,show reflect (reflect p.signal) = p.signal by ext; simp [reflect]]
        using h.mirror

theorem side_ramps (r : Regular p) (v : Located p q) (l : Bool)
        (e : q.y l < c) (u : c ≤ q.h l) :
        Ramp (enc p l) (q.t l) (q.v l) 0.05 ∧
        Ramp (enc p l) (q.v l) (q.u l) 0.05 ∧
        Ramp (enc p l) (q.u l) (q.w l) 0.05 ∧
        Ramp (enc p l) (q.w l) (q.y l) 0.05 ∧
        Ramp (enc p l) (q.y l) c 0.05 := by
    have m := r.ordered_side l
    have j := v.ranked.initial.exterior l
    exact ⟨widen (whole j.v_band m) (by norm_num),widen (whole j.u_band m) (by norm_num),
        widen (whole j.w_band m) (by norm_num),
        widen (whole (v.ranked.fourth l).band m) (by norm_num),
        widen (crop (v.step l).band m e u) (by norm_num)⟩

def Slopes (P : Board 10) (p : Policy) :=
    ∀ i, Ramp p.signal (P.tile i).c (P.tile i).e 0.05

theorem ramps (r : Regular p) (v : Located p q) (x : Bool → ℝ)
        (o : ∀ l, q.y l < x l) (w : ∀ l, x l ≤ q.h l)
        (F : Fin 11 → Curve) (b : Bool) : Slopes (eleven q x F b) p := by
    obtain ⟨a₁,a₂,a₃,a₄,a₅⟩ := side_ramps r v true (o true) (w true)
    obtain ⟨b₁,b₂,b₃,b₄,b₅⟩ := side_ramps r v false (o false) (w false)
    intro i
    fin_cases i
    · exact reverse_ramp a₅
    · exact reverse_ramp a₄
    · exact reverse_ramp a₃
    · exact reverse_ramp a₂
    · exact reverse_ramp a₁
    · exact widen (whole v.ranked.middle.band r.ordered) (by norm_num)
    · exact b₁
    · exact b₂
    · exact b₃
    · exact b₄
    · exact b₅

theorem fixed_slopes (r : Regular p) (v : Located p q) : Slopes (fixedBoard q) p :=
    ramps r v (fun _ => 39.125) (fun l => (v.fixed l).1)
        (fun l => (v.fixed l).2.1.le) _ false

theorem final_slopes (r : Regular p) (v : Located p q) : Slopes (movingBoard q) p :=
    ramps r v q.h (fun l => (v.step l).band.ordered) (fun _ => le_rfl) _ true

theorem rank_neg (h : a < b) (x : ℝ) : rank (-b) (-a) (-x) = 1-rank a b x := by
    have t (x : ℝ) : survival (-x) = 1 - survival x := by
        linarith only [F_flip x,F_tail (-x)]
    unfold rank
    rw [t b,t a,t x,show (1-survival b)-(1-survival a) = survival a-survival b by ring]
    have e : 0 < survival a - survival b := by rw [← mass_tail h.le]; exact source_Ioo h
    field_simp
    ring

theorem trace_neg (r : Regular p) (h : a < b) (x : ℝ) :
        insideValue p.signal (-b) (-a) (-x) = -trace p true a b x := by
    simp only [insideValue,trace,right_trace r,left_trace r,neg_inj]
    by_cases i : x = a
    · subst x
      simp [h.ne]
    rw [if_neg i,if_neg i]
    split <;> simp [enc,turn,reflect]

end Cal

end

end Witsenhausen.Anchor
