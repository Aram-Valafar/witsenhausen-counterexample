import AnchorFourth

/-! Stage B from local scalar inputs. A later invocation on a supplied
initial geometry identifies its cuts by the absence of interior jumps. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

structure ExteriorCells : Prop where
    first : FirstSlope
    rank : RankCells
    second : SecondCells
    third : ThirdCells
    fourth : FourthCells

variable {D : CGrid.Table} {p : Policy} {q : First} {l : Bool} {a b c k W : ℝ}

/-- A smooth band ending at a jump has a unique right endpoint. -/
theorem Band.end_le (w : Band p l a b k W) (m : Monotone (enc p l))
        (j : Jump (enc p l) c) (e : a < c) : b ≤ c := by
    by_contra! h
    obtain ⟨d,_,v⟩ := w.smooth c ⟨e,h⟩
    exact ((jump_iff m c).mp j) v.continuousAt

theorem Band.identify {k₀ W₀ d₁ d₂ : ℝ} (u : Band p l a b k W) (v : Band p l a c k₀ W₀)
        (m : Monotone (enc p l)) (p₁ : 0 ≤ d₁) (p₂ : 0 ≤ d₂)
        (j : d₁ < gap p l b) (y : d₂ < gap p l c) : b = c :=
    le_antisymm (u.end_le m (sub_pos.mp (p₂.trans_lt y)) v.ordered)
        (v.end_le m (sub_pos.mp (p₁.trans_lt j)) u.ordered)

def assemble (d : First) (v u w : ℝ) : Cuts :=
    ⟨d,fun _ => v,fun _ => u,fun _ => w⟩

theorem march (z : CenterCells D) (b : ExteriorCells) (r : Regular p)
        (h : Central p q) (l : Bool) :
        ∃ v u w, Exterior p (assemble q v u w) l ∧ ThirdEnd (enc p l) (dec p l) v u w := by
    have j := h.lead z r l
    obtain ⟨v,f,i,g⟩ := j.first z.floor z.incident b.first z.gaussian
    obtain ⟨u,y⟩ := second_jump (f.second_start g) z.floor z.gaussian b.second b.rank
    obtain ⟨w,t⟩ := third_jump y.third_input z.floor z.gaussian b.third b.rank
    exact ⟨v,u,w,
        ⟨⟨f.span.1,by change v - q.c l < 3.875; linarith only [f.short]⟩,
            ⟨f.out,f.start_end.2.2⟩,g,i.band,y.span,y.range,y.enter.gap,
            y.band.band,t.span,t.range,t.gap,t.offset,t.band.band⟩,t⟩

theorem third_at {d : Cuts} (z : CenterCells D) (b : ExteriorCells) (r : Regular p)
        (h : Initial p d) (l : Bool) :
        ThirdEnd (enc p l) (dec p l) (d.v l) (d.u l) (d.w l) := by
    obtain ⟨v,u,w,e,t⟩ := march z b r h.center l
    have a₀ := h.exterior l
    have m := (r.facing l).response.monotone
    have x : d.v l = v := a₀.v_band.identify e.v_band m
        (by norm_num) (by norm_num) a₀.v_gap e.v_gap
    have y : d.u l = u := (x ▸ a₀.u_band : Band p l v (d.u l) 0.0402 0.332).identify
        e.u_band m (by norm_num) (by norm_num) a₀.u_gap e.u_gap
    have k : d.w l = w := (y ▸ a₀.w_band : Band p l u (d.w l) 0.0405 0.362).identify
        e.w_band m (by norm_num) (by norm_num) a₀.w_gap e.w_gap
    rwa [x,y,k]

theorem stageB (z : CenterCells D) (b : ExteriorCells) : StageB := by
    constructor
    · intro p d r h
      choose v u w m t using march z b r h
      refine ⟨⟨d,v,u,w⟩,rfl,fun l => ?_,?_⟩
      · have e := m l
        exact ⟨e.first,e.v_cut,e.v_gap,e.v_band,e.second,e.u_cut,e.u_gap,e.u_band,
            e.third,e.w_cut,e.w_gap,e.w_offset,e.w_band⟩
      · intro l k
        obtain ⟨y,j,a,f⟩ := (t l).early_fourth z.floor z.gaussian b.fourth b.rank k
        exact ⟨y,j,a,f.band⟩
    · intro p d r h _ i
      have u (l : Bool) : ∃ y, Late p ⟨d,fun _ => y⟩ l := by
          have t := third_at z b r h l
          obtain ⟨k,m,n⟩ := i l
          obtain ⟨e,q⟩ := t.sharpen b.third.projection k m n
          obtain ⟨y,j,y₁,y₂,f⟩ := t.late_fourth z.floor z.gaussian b.fourth b.rank q
          exact ⟨y,e,j,y₁,y₂,q.risk_lt,q.offset,f.band⟩
      choose y hy using u
      refine ⟨⟨d,y⟩,rfl,fun l => ?_⟩
      have e := hy l
      exact ⟨e.third,e.span,e.y_gap,e.spacing,e.risk_lt,e.offset,e.band⟩

end

end Witsenhausen.Anchor
