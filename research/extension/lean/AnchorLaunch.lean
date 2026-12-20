import AnchorAdvance

/-! Initial derivative at the sixth cut. The scalar numerator is tested
against both signs using the entire fifth band and the earlier half-line. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

def shiftTerm (u z d v : ℝ) := (u-v-d)*phi (u-z-v)

def LaunchPoint (Y T C z d : ℝ) : Prop :=
    0 ≤ d ∧ ∀ w A B : ℝ,
        (∀ v ≤ C-7.138, w*shiftTerm (T+3.15) z d v ≤ A) →
        (∀ v ∈ Icc C (C+0.412), w*shiftTerm (T+3.15) z d v ≤ B) →
        w*(survival T*phi z*d) ≤ source.real (Iio Y)*A+Shape.mass Y T*B

structure LaunchCells : Prop where
    mass : ∀ Y T : ℝ, Y ∈ Ioo 31.75 32.25 → T ∈ Ioo 39.125 42.3125 →
        survival T ≤ Shape.mass Y T
    derivative : ∀ Y T C : ℝ, Y ∈ Ioo 31.75 32.25 → T ∈ Ioo 39.125 42.3125 →
        C-Y ∈ Ioo (53/16) (73/16) → T-C ∈ Ioo 3.87895 5.5 →
        PositiveTest (fun z e => ∃ d, LaunchPoint Y T C z d ∧ e = z*d^2-2*d-0.252)

variable {s g : ℝ → ℝ} {Y T C : ℝ}

theorem old_balance (w : Facing s g) (T u z : ℝ) :
        let P := w.past T
        let d := P.h u z*P.d u z
        Integrable (fun x => shiftTerm u z d (s x)) source ∧
        (∫ x in Iio T, shiftTerm u z d (s x) ∂source) = survival T*phi z*d := by
    intro P d
    have e (x : ℝ) : shiftTerm u z d x =
            (u-d)*phi (u-z-x)-x*phi (u-z-x) := by unfold shiftTerm; ring
    have i := kernel_integrable w.measurable (u-z)
    have j := numerator_integrable w.measurable (u-z)
    simp_rw [e]
    refine ⟨(i.const_mul _).sub j,?_⟩
    rw [integral_sub (i.restrict.const_mul _) j.restrict,integral_const_mul,
        ← population_den w.measurable (source_Iio T),
        ← population_num w.measurable (source_Iio T)]
    change (u-d)*P.old.den (u-z)-P.old.num (u-z) = P.mass*phi z*d
    rw [← P.old.den_mul]
    have h := congrArg (· * P.d u z) (P.h_balance u z)
    unfold d
    unfold Past.d at h ⊢
    linarith only [h]

structure Launch (s g : ℝ → ℝ) (Y T C : ℝ) : Prop where
    facing : Facing s g
    near : Y ∈ Ioo (31.75:ℝ) 32.25
    outer : T ∈ Ioo (39.125:ℝ) 42.3125
    first : C-Y ∈ Ioo (53/16:ℝ) (73/16)
    last : T-C ∈ Ioo (3.87895:ℝ) 5.5
    value : C = rightLim s Y
    previous : 7.138 < C-leftLim s Y
    width : leftLim s T-C < 0.412
    gap : 6.088 < rightLim s T-leftLim s T
    preceding : risk g C < 0.22

namespace Launch

variable (j : Launch s g Y T C)
include j

theorem ordered : Y < T := by linarith only [j.outer.1,j.near.2]

theorem point (z : ℝ) :
        let P := j.facing.past T
        let u := T+3.15
        LaunchPoint Y T C z (P.h u z*P.d u z) := by
    intro P u
    let d := P.h u z*P.d u z
    have l : P.Behind (leftLim s T) := pop_behind j.facing.response.monotone _
    refine ⟨mul_nonneg (P.bounds _ _).1.le (by
        unfold u
        linarith only [l.lower (T+3.15) z,j.last.1,j.width]),?_⟩
    intro w A B e v
    obtain ⟨i,y⟩ := old_balance j.facing T u z
    have m := j.facing.response.monotone
    have h := integral_mono_ae ((i.const_mul w).restrict (s := Iio Y))
        (integrable_const A) (by
            filter_upwards [ae_restrict_mem measurableSet_Iio] with x hx
            exact e _ (by linarith only [m.le_leftLim (mem_Iio.mp hx),j.previous]))
    have k := integral_mono_ae ((i.const_mul w).restrict (s := Ioo Y T))
        (integrable_const B) (by
            filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
            exact v _ ⟨j.value.trans_le (m.rightLim_le hx.1),
                by linarith only [m.le_leftLim hx.2,j.width]⟩)
    have t := add_le_add h k
    rw [← integral_add_measure (i.const_mul w).integrableOn (i.const_mul w).integrableOn,
        source_cut j.ordered.le,integral_const_mul,y,setIntegral_const,setIntegral_const,
        smul_eq_mul,smul_eq_mul] at t
    exact t

theorem direction (c : LaunchCells) :
        (j.facing.past T).marginal (mean T) (T+3.15) < 0 := by
    let u := T+3.15
    let P := j.facing.past T
    let f (z : ℝ) := 2*P.h u z*P.d u z-z*P.h u z^2*P.d u z^2
    have i : Moderate f := by unfold f; fun_prop
    have e := c.derivative Y T C j.near j.outer j.first j.last
    have a := e.sound (((i.integrable 0 1).neg).sub (integrable_const 0.252))
        (fun z => ⟨_,j.point z,by simp only [Pi.sub_apply,Pi.neg_apply,f,P,u]; ring⟩)
    simp only [Pi.sub_apply] at a
    rw [integral_sub (i.integrable 0 1).neg (integrable_const _),Moments.constant] at a
    simp only [Pi.neg_def,integral_neg] at a
    change 0 < -(∫ z, f z ∂noise) - 0.252 at a
    change 0.08*(u-mean T)+P.A₁ u < 0
    rw [P.first_formula]
    change 0.08*(u-mean T)+(∫ z, f z ∂noise) < 0
    have w : u = T+3.15 := rfl
    linarith only [a,mean_ge T,w]

theorem initial (k : ContinuationCells) (c : LaunchCells) :
        (j.facing.past Y).Clear C ∧ Start s g T (leftLim s T) (rightLim s T) := by
    have l := j.previous
    have t := j.gap
    have a : Edge s g Y (leftLim s Y) C := ⟨j.facing,rfl,j.value,by linarith⟩
    have v : Edge s g T (leftLim s T) (rightLim s T) := ⟨j.facing,rfl,rfl,by linarith⟩
    have r := v.best C
    have e : conditional g T C < 1.43 := by
        unfold conditional
        nlinarith only [j.preceding,j.last.1,j.last.2]
    have h : 39 < T := by linarith only [j.outer.1]
    have u := r.trans_lt e
    unfold conditional at u
    have b : rightLim s T-T ≤ 0.06*T+3.75 := by
        nlinarith only [u,risk_nonneg g (rightLim s T),h]
    have f : risk g (rightLim s T) ≤ 0.042*(rightLim s T-leftLim s T)^2 := by
        nlinarith only [u,sq_nonneg (rightLim s T-T),t]
    have w : rightLim s Y ≥ leftLim s T-(rightLim s T-leftLim s T)/5 := by
        linarith only [j.value,j.width,t]
    have p : (j.facing.past T).Ready (leftLim s T) (rightLim s T) :=
        ⟨v.behind,v.gap,(c.mass _ _ j.near j.outer).trans
            (old_mass j.facing.response.monotone w),v.clear k.jump h f⟩
    exact ⟨a.clear_fifth k.jump (by linarith only [j.preceding]) l.le,
        ⟨v,h,b,p,next_contact p k.concentration.atom (fun _ => j.direction c)⟩⟩

end Launch
end Excess

structure TailCells : Prop where
    projection : FifthProjection
    launch : Excess.LaunchCells
    induction : Excess.ContinuationCells

theorem Located.launch {D : CGrid.Table} {p : Policy} {q : Six}
        (j : Located p q) (v : Regular p) (z : CenterCells D) (u : ExteriorCells)
        (k : TailCells) (l : Bool) :
        DensityTest p l (q.y l) ∧ Excess.Onward p l (q.h l) := by
    have f := j.terminal.fifth j.ranked l
    have e := f.start z u v j.ranked k.projection
    have t := j.step l
    have a : Excess.Launch (enc p l) (dec p l) (q.y l) (q.h l) (after p l (q.y l)) :=
        ⟨v.facing l, f.y, (j.outer l).1,t.position,t.distance,rfl,t.jump,t.band.width_lt,
            (j.outer l).2,e.exactRisk⟩
    obtain ⟨d,b⟩ := a.initial k.induction k.launch
    exact ⟨Excess.density_test (v.facing l) d,b⟩

theorem tail_chain {D : CGrid.Table} (z : CenterCells D) (u : ExteriorCells) (k : TailCells)
        (p : Policy) (q : Six) (v : Regular p) (j : Located p q) :
        ∃ a : Chart, a.toSix = q ∧ Chain p a := by
    have h := j.launch v z u k
    let State (l : Bool) := {T : ℝ // Excess.Onward p l T}
    have pick (l : Bool) (x : State l) : ∃ y : State l, ChainStep p l x.val y.val := by
        obtain ⟨y,e,f⟩ := Excess.onward x.property k.induction
        exact ⟨⟨y,f⟩,e⟩
    choose next step using pick
    let seed (l : Bool) : State l := ⟨q.h l,(h l).2⟩
    let chain (l : Bool) (n : ℕ) := (next l)^[n] (seed l)
    let a : Chart := ⟨q,fun l n => (chain l n).val,fun _ => rfl⟩
    refine ⟨a,rfl,fun l => (h l).1,?_⟩
    intro l n
    change ChainStep p l (chain l n).val (chain l (n+1)).val
    unfold chain
    rw [iterate_succ_apply']
    exact step l _

end

end Witsenhausen.Anchor
