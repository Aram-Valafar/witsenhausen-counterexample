import AnchorExterior
import AnchorLocation

/-! The fifth exterior comparison. Recover the strengthened fourth gap
at W before applying the two-insertion tests. The forcing estimate at H
uses an upper integral with the early slope constraint inside it. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {p : Policy} {e : Extended} {l : Bool} {D : CGrid.Table}
variable {s g : ℝ → ℝ} {a b c : ℝ}

namespace Level

def outgoing : Level :=
    ⟨24.125,24.25,3.4375,3.8125,5.888,0.21,0.85,0.04081,0.56,0.64,73/16⟩

def fifth : Level :=
    ⟨31.75,32.25,53/16,73/16,7.138,0.23,0.96,0.19,0.66,0.68,5.5⟩

theorem valid_outgoing : outgoing.Valid := by constructor <;> norm_num [outgoing]
theorem valid_fifth : fifth.Valid := by constructor <;> norm_num [fifth]

end Level

structure FifthProjection : Prop where
    moments : linearMoments 24.125 0.04081 (3/64) 0.0036
    compare : ∀ q : Slice, q.b ∈ Ioo (31.75:ℝ) 32.25 →
        Projection Level.outgoing q none (61/16) 5.75 0.362 (3/64) 0.0036 0.04081 (89/512) →
        Result q (61/16) (73/16) 7.5 0.22 0.92 ∧ q.u-q.b ∈ Ioo (53/16:ℝ) (73/16)

theorem FifthInput.approach (w : FifthInput p e l) (z : CenterCells D) (u : ExteriorCells)
        (r : Regular p) (j : Ranked p e) :
        Reaches .outgoing (enc p l) (dec p l) (e.w l) (e.y l) ∧
        Ruling (enc p l) (dec p l) (e.w l) (e.y l) 0.04081 := by
    have t := third_at z u r j.initial l
    obtain ⟨h,k,n⟩ := j.prior.late_input l
    obtain ⟨_,v⟩ := t.sharpen u.third.projection h k n
    obtain ⟨y,_,hy,_,band⟩ := t.late_fourth z.floor z.gaussian u.fourth u.rank v
    have f := j.fourth l
    have eq : e.y l = y := f.band.identify band.band (r.ordered_side l)
        (by norm_num) (by norm_num) f.y_gap hy
    subst y
    have a₁ := band.ruling
    have a₂ : e.y l - rightLim (enc p l) (e.w l) ∈ Ioo (61/16:ℝ) (73/16) := w.distance
    have a₃ : 5.75 < rightLim (enc p l) (e.y l) - rightLim (enc p l) (e.w l) := w.spacing
    refine ⟨⟨⟨v.facing, Level.valid_outgoing, Ioo_subset_Icc_self w.w, w.offset, v.gap,
        w.risk_lt,v.cost_lt⟩, by norm_num [Level.outgoing], ?_, ?_, ?_, ?_, ?_⟩, a₁⟩
    · linarith only [a₂.1]
    · change e.y l < _ + 73/16
      linarith only [a₂.2]
    · change _ ≤ _ + 0.64
      linarith only [a₁.width,w.width]
    · change _ + 0.64 ≤ _
      linarith only [a₃]
    · intro x hx
      have hh : x ≤ e.w l + 3.4375 := hx.2
      exact a₁.start _ ⟨hx.1, by linarith only [hh,f.span.1]⟩

structure FifthStart (s g : ℝ → ℝ) (a b : ℝ) : Prop extends Starts .fifth s g b where
    earlier : Reaches .outgoing s g a b
    exactRisk : risk g (rightLim s b) < 0.22
    spacing : 7.5 < rightLim s b - rightLim s a

theorem FifthInput.start (w : FifthInput p e l) (z : CenterCells D) (u : ExteriorCells)
        (r : Regular p) (j : Ranked p e) (k : FifthProjection) :
        FifthStart (enc p l) (dec p l) (e.w l) (e.y l) := by
    obtain ⟨f,m⟩ := w.approach z u r j
    have h : Jump (enc p l) (e.y l) :=
        sub_pos.mp (lt_trans (by norm_num) (j.fourth l).y_gap)
    have q := f.smooth_moments k.moments w.w.1.le m (by norm_num) (by norm_num)
    have v := f.growth m (v := 89/512) (by norm_num)
        (lt_trans (by norm_num) w.distance.1) (by norm_num [Level.outgoing])
    have d := m.width.trans w.width.le
    obtain ⟨g,offset⟩ := k.compare f.slice w.y
        (f.entry h (by simp) w.distance.1 w.spacing d q v)
    have price : envelope (enc p l) (dec p l) (e.y l) < 0.92 := by
        rw [← price_eq f.facing f.lt (rightLim (enc p l) (e.w l))]
        exact g.price
    have sp : 7.5 < rightLim (enc p l) (e.y l) - rightLim (enc p l) (e.w l) := g.spacing
    refine ⟨⟨f.facing, Level.valid_fifth, Ioo_subset_Icc_self w.y, offset, ?_,
        lt_trans g.risk (by norm_num [Level.fifth]), ?_⟩, f, g.risk, sp⟩
    · change 7.138 < _
      linarith only [d,sp]
    · exact price.trans (by norm_num [Level.fifth])

def firstStrip (a b c y : ℝ) :=
    ∫⁻ x in Ioo a b, ⨆ d : {d // Level.fifth.accepts a b x d},
        ENNReal.ofReal (phi (y-(c+d))) ∂source

def shortHistory (a b c y : ℝ) (x : Point) :=
    pooled b (c+0.68) y x ∧ ∃ u v : Point, pooled a (c-7.138) y u ∧
        Point.Remote (source.real (Ioo a b)) (c+0.68) y v ∧ c ≤ v.m ∧
        ENNReal.ofReal v.p ≤ firstStrip a b c y ∧ u.add v = x

structure FifthExit : Prop where
    enter : EntranceCells 0.23 0.96 0.19 0.66
    force : ∀ a c : ℝ, a ∈ Icc (31.75:ℝ) 32.25 → c-a ∈ Ioo (53/16:ℝ) (73/16) →
        ExitGain (c+5.5) ((5.5-0.68)^2/25) (shortHistory a (c+5.5) c)

theorem strip_likelihood (m : Monotone s) (h : a < b) (hr : leftLim s b ≤ c+0.68)
        (hc : c = rightLim s a) (hg : 7.138 < c-leftLim s a)
        (k : ∀ x ∈ Ioc a (a+53/16), s x-c ≤ 0.19*(x-a)) (y : ℝ) :
        shortHistory a b c y ((leftPop m.measurable b).point y) := by
    refine ⟨remote_left m hr _,_,_,remote_left m (by linarith) _,remote_middle m hr h _,
        hc.le.trans ((pop_support m h).predict _).1,?_,add_point m.measurable h _⟩
    change ENNReal.ofReal ((middlePop m.measurable h).den y) ≤ _
    rw [middlePop,population_den]
    refine (positive_integral (kernel_integrable m.measurable y).restrict).trans ?_
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
    have ok : Level.fifth.accepts a b x (s x-c) :=
        ⟨sub_nonneg.mpr (hc.le.trans (m.rightLim_le hx.1)), fun j => k x ⟨hx.1,j⟩,
            fun _ => by change _ ≤ 0.68; linarith only [hr,m.le_leftLim hx.2]⟩
    have u := le_iSup (fun d : {d // Level.fifth.accepts a b x d} =>
        ENNReal.ofReal (phi (y-(c+d)))) ⟨_,ok⟩
    simpa only [add_sub_cancel] using u

theorem fifth_reach (w : Starts .fifth s g a) (f : FloorCells) (z : FifthExit) :
        ∃ b, Reaches .fifth s g a b := by
    have h := w.facing
    have r := h.response
    have m := r.monotone
    let u := rightLim s a
    let R := u+5.5
    obtain ⟨c,l,t,v,k⟩ := entrance z.enter f r h.moderate w.before w.risk_lt.le w.cost_lt.le
    have cap (x : ℝ) (j : x ∈ Ioc a (a+53/16)) : s x-u ≤ 0.19*(x-a) := by
        have q : 53/16 < rightLim s a-a := w.offset.1
        exact k.start _ ⟨j.1,by linarith only [j.2,q,l]⟩
    have lb : rightLim s c < u+0.68 := by unfold u; linarith only [v,t]
    have lt : a < R := by unfold R u; linarith only [w.before]
    have ub : u+0.68 < leftLim s R := by
        by_contra! e
        have y : (5.5-0.68)^2/25 ≤ envelope s g R := by
            rw [r.value_at (r.left h.moderate R),conditional,sub_sq_comm (leftLim s R)]
            refine le_add_of_le_of_nonneg ?_ (risk_nonneg _ _)
            have i : 5.5-0.68 ≤ R-leftLim s R := by unfold R at e ⊢; linarith
            exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (by norm_num) i 2) (by norm_num)
        exact exit_impossible h y _ (strip_likelihood m lt e rfl w.gap cap)
            (z.force a u w.region w.offset)
    obtain ⟨b,⟨j₁,j₂⟩,q,p⟩ := strict_cross m lb ub
    exact ⟨b,w,z.enter.slope,l.trans j₁,j₂,q,p,cap⟩

def fifthDepth := Depth.split 24.125 8.125

structure FifthBand : Prop where
    exit : FifthExit
    tests : Level.fifth.Tests (11/8) (29/16) 6.5 3
    screen : Screen .fifth 6.3125 0.68 6.5 0.68 0.02 fifthDepth
    sharp : Rounds 1 10.0625 0.02 0.056 0.0409

theorem FifthStart.next (w : FifthStart s g a b) (f : FloorCells)
        (m : GaussianCells) (u : FifthBand) :
        ∃ c, Reaches .fifth s g b c ∧ 6.5 < rightLim s c-rightLim s b ∧
            3 < c-rightLim s b ∧ Smooth s g b c 0.0409 0.412 := by
    obtain ⟨c,r⟩ := fifth_reach w.toStarts f u.exit
    obtain ⟨h,d,l⟩ := r.tests f u.tests
    have lb : 24.125 ≤ a := w.earlier.region.1
    have ub : b ≤ 32.25 := w.region.2
    have q : 5.888 < rightLim s a-leftLim s a := w.earlier.gap
    have t : AdjacentData s b fifthDepth (some (a,leftLim s a)) :=
        split_data lb w.earlier.lt (by linarith only [lb,ub]) (by linarith only [q,w.spacing])
    have v : leftLim s c-rightLim s b ≤ 0.68 := sub_le_iff_le_add'.mpr r.left
    have z : rightLim s b-b ∈ Ioo (53/16:ℝ) (73/16) := w.offset
    have e : c < rightLim s b+5.5 := r.stop
    have p := r.pressure t h u.screen (by linarith only [z.1,l]) v d.le v (by norm_num)
    have i := p.begin m v (k := 0.056) (by norm_num) (by norm_num [inputRate,coarse])
    exact ⟨c,r,d,l,p.complete m (by linarith only [z.2,e]) i u.sharp (by norm_num)⟩

end

end Witsenhausen.Anchor
