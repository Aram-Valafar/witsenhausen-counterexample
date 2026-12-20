import AnchorTrigger

/-! Close the induction for arbitrary finite T using a cover of the entire
closed rectangle. The next state carries all hypotheses for reuse. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

def Coverage := ∃ tiles : Fin 532 → Tile, ∀ q t : ℝ, Domain q t →
    ∃ i, (tiles i).Contains q t ∧ (tiles i).Check ∧
        Displacements (tiles i) ∧ Triggers (tiles i)

structure ContinuationCells : Prop where
    jump : JumpTest.Cells
    concentration : ConcentrationCells
    wide : WideCells
    miss : MissCells
    alert : AlertCells
    probe : ProbeCells
    trigger : TriggerCells
    rectangles : Coverage

variable {s g : ℝ → ℝ} {T R q t a b : ℝ} {B : Tile}

theorem next_contact {P : Past} {x : ℝ} (j : P.Ready a b) (k : Past.AtomCells)
        (h : b < x → P.marginal (mean T) x < 0) :
        ∃ ξ, P.Contact b (mean T) ξ ∧ x ≤ ξ := by
    obtain ⟨ξ,m⟩ := j.contact k (mean T)
    refine ⟨ξ,m,?_⟩
    rcases le_or_gt x b with e|e
    · exact e.trans m.domain
    exact (m.beyond j k e.le (h e)).le

theorem Inside.advance (h : Inside T R q t B) (j : Walk s g T a b R)
        (k : ContinuationCells) (d : Displacements B) (r : Triggers B)
        (w : b+span T ≤ rightLim s R) :
        Start s g R (leftLim s R) (rightLim s R) ∧
        leftLim s R-b < (rightLim s R-leftLim s R)/5 := by
    obtain ⟨e,i,risk⟩ := h.next_edge j k.alert k.miss k.probe d w
    have u : Edge s g R (leftLim s R) (rightLim s R) :=
        ⟨j.facing,rfl,rfl,e.le⟩
    have y := j.start.trans j.ordered
    have m : survival R ≤ (j.facing.past R).old.μ.real
            (Icc (leftLim s R-(rightLim s R-leftLim s R)/5) (leftLim s R)) :=
        (h.double k.probe.mass).trans (old_mass j.facing.response.monotone
            (by rw [← j.right]; linarith only [i]))
    have f : (j.facing.past R).Ready (leftLim s R) (rightLim s R) :=
        ⟨u.behind,e.le,m,u.clear k.jump y risk.le⟩
    refine ⟨⟨u,y,h.new_height j k.alert k.miss,f,next_contact f k.concentration.atom ?_⟩,i⟩
    intro v
    have a := h.propagate j k.alert k.miss k.probe r k.trigger e.le v.le
    have g := f.decrease k.concentration.atom v.le
    unfold Past.marginal
    linarith only [a,g,mean_ge R]

theorem Start.advance (j : Start s g T a b) (k : ContinuationCells) :
        ∃ R, Walk s g T a b R ∧ Start s g R (leftLim s R) (rightLim s R) ∧
            leftLim s R-b < (rightLim s R-leftLim s R)/5 ∧ R < b+0.06*T+4.2 ∧
            center s T ∈ Icc b (b+0.055) ∧ stdev s T < 0.203 := by
    obtain ⟨V,u,w,m,v⟩ := j.walk k.concentration k.wide
    obtain ⟨tiles,l⟩ := k.rectangles
    obtain ⟨i,x,y,d,r⟩ := l _ _ u.scale.compact
    have h : Inside T (testAt T b V) (1/T) ((testAt T b V-T)/T) (tiles i) :=
        ⟨u.scale,x,y⟩
    have a := testAt_eq h u k.alert k.miss
    rw [a] at u h
    obtain ⟨z,t⟩ := h.advance u k d r w
    exact ⟨V,u,z,t,h.shorter u k.alert k.miss,m,v⟩

theorem density_test {p : Policy} {l : Bool} {g : ℝ → ℝ}
        (w : Facing (enc p l) g) (e : (w.past T).Clear (after p l T)) :
        DensityTest p l T := by
    unfold Past.Clear at e
    simp only [Facing.past,leftPop,population_den] at e
    exact e

theorem moments_at {p : Policy} {l : Bool} (w : Facing (enc p l) g) (T : ℝ) :
        tailMean p l T = center (enc p l) T ∧ tailVar p l T = stdev (enc p l) T^2 := by
    have m : tailMean p l T = center (enc p l) T := (integral T (enc p l)).symm
    refine ⟨m,?_⟩
    unfold tailVar
    rw [m,← integral,stdev_sq,Moments.square (signal_lp w T)]
    simp [center]

def Onward (p : Policy) (l : Bool) (T : ℝ) :=
    Start (enc p l) (dec p l) T (before p l T) (after p l T)

theorem onward {p : Policy} {l : Bool} (h : Onward p l T) (k : ContinuationCells) :
        ∃ R, ChainStep p l T R ∧ Onward p l R := by
    obtain ⟨R,j,next,i,t,m,v⟩ := Start.advance h k
    obtain ⟨u,w⟩ := moments_at j.facing T
    refine ⟨R,⟨j.start,⟨j.shift,j.upper⟩,j.gap,j.entry,⟨j.lower,?_⟩,?_,
        ⟨j.ordered,fun _ => j.smooth,i⟩,density_test j.facing j.ready.clear,
        u ▸ m,?_,j.toEdge.best⟩,next⟩
    · linarith only [t,j.upper]
    · linarith only [t]
    · rw [w]
      exact pow_lt_pow_left₀ v (stdev_nn _ _) (by decide)

end Excess

end

end Witsenhausen.Anchor
