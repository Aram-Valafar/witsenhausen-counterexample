import AnchorTailMass

/-! Stage F uses both closed forbidden ranges. The two slopes have
opposite signs after adding the movement square. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace EndGap

open StripPrice Cal

def leftEnd (j : ℤ) := (j:ℝ)/4096
def rightEnd (j : ℤ) := ((j:ℝ)+1)/4096

def lowBin (L R : ℝ) (i : Bin) :=
    (start i-0.412)^2 * noise.real (Ioi (Binary.threshold 0.412 (ideal L) (start i+0.01))) +
        max (start i+reference-full R) 0 ^ 2 / 25

def centerShift (L R : ℝ) := mean L + (R-L) - reference
def lowerVar (L R : ℝ) := StripPrice.variance L * Real.exp (-5.2*(R-L)/25)

def loss (L R : ℝ) :=
    let w := max |dq 40.375 L| |dq 40.375 R|
    let u := max |L-40.375| |R-40.375|
    toll 40.375 L 36.13753387 0.101118813 -
        5e11*w^2 - w*(0.0045*u+0.00000148) - survival L*0.00000536 -
        squareDebit 2e-12 (1.4*survival L) - squareDebit 7.5e-13 (0.4*survival L)

def hurdle : ℝ := 2.351069e-16 + 6.96e-19

structure Line (L R v x p k : ℝ) : Prop where
    support : ∀ d ∈ Icc (7.55:ℝ) 10, k-p*d ≤ Binary.Q (ideal L) d
    atEdge : v ≤ fraction L*(k-p*x + (x-centerShift L R)^2/25 + 0.03845*lowerVar L R)

structure Cell (L R v : ℝ) : Prop where
    value : v ∈ Ioc (0:ℝ) 1
    reach : centerShift L R < 6
    short : ∀ i, v ≤ fraction L*lowBin L R i
    far : v ≤ fraction L*((10-centerShift L R)^2/25)
    lo : ∃ p k, Line L R v 8.6 p k ∧ 2*(8.6-centerShift L R)/25-p < 0
    hi : ∃ p k, Line L R v 8.805 p k ∧ 0 < 2*(8.805-centerShift L R)/25-p
    price : hurdle ≤ loss L R + survival R*v

def Cells : Prop := ∀ j : ℤ, 165119 ≤ j → j < 165608 →
    ∃ v, Cell (leftEnd j) (rightEnd j) v

variable {L R v d x p k H : ℝ}

structure Site (L R H : ℝ) : Prop where
    left : 39.125 ≤ L
    within : H ∈ Icc L R
    right : R ≤ 42.3125

theorem Site.knots (t : Site L R H) :
        mean H-reference ≤ centerShift L R ∧ lowerVar L R ≤ StripPrice.variance H := by
    have b := sub_nonneg.mpr t.within.1
    have e := sub_le_sub_right t.within.2 L
    have m := mean_shift b L
    have y := variance_shift b L
    rw [add_sub_cancel] at m y
    refine ⟨sub_le_sub_right (m.trans (add_le_add_left e _)) _,?_⟩
    exact (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by linarith only [e]))
        (variance_nn L)).trans y

theorem Site.small (t : Site L R H) (z : Ratios) {i : Bin}
        (w : d ∈ Icc (start i) (start i+0.01)) :
        lowBin L R i ≤ (d+reference-mean H)^2/25+Binary.short 0.412 (ideal L) d := by
    have a : 6 ≤ start i := le_add_of_nonneg_right (by positivity)
    have b := t.left.trans t.within.1
    have m := ideal_bounds z (L := L) ⟨t.left,t.within.1.trans (t.within.2.trans t.right)⟩
    have y := threshold_mono m.1 le_rfl (a.trans w.1) w.2
    rw [lowBin,add_comm]
    apply add_le_add
    · have h := (to_full (show (0:ℝ) ≤ H by linarith)).trans (full_mono t.within.2)
      apply div_le_div_of_nonneg_right _ (by norm_num)
      rw [← sq_abs (d+reference-mean H)]
      exact pow_le_pow_left₀ (le_max_right _ _) (max_le
          ((sub_le_sub (add_le_add_right w.1 _) h).trans (le_abs_self _)) (abs_nonneg _)) _
    exact mul_le_mul (pow_le_pow_left₀ (by linarith only [a]) (sub_le_sub_right w.1 _) 2)
        (measureReal_mono (Ioi_subset_Ioi y)) measureReal_nonneg (sq_nonneg _)

theorem Cell.fullPrice (c : Cell L R v) (t : Site L R H) {a b : ℝ}
        (w : v ≤ fraction L*a) (e : a ≤ b) : v ≤ fraction H*b := by
    have p := pos_of_mul_pos_right (c.value.1.trans_le w) (fraction_bounds L).1.le
    exact w.trans (mul_le_mul (fraction_mono t.within.1) e p.le (fraction_bounds H).1.le)

theorem Cell.edge (c : Cell L R v) (t : Site L R H) (m : d ∈ Icc (7.55:ℝ) 10)
        (a : Line L R v x p k) (b : 0 ≤ (2*(x-centerShift L R)/25-p)*(d-x)) :
        v ≤ StripPrice.nominal H d (Binary.Q (ideal L) d + 0.03845*StripPrice.variance H) := by
    have w := pow_le_pow_left₀ (show 0 ≤ d-centerShift L R by
        linarith only [c.reach,m.1]) (show d-centerShift L R ≤ d+reference-mean H by
        linarith only [t.knots.1]) 2
    exact c.fullPrice t a.atEdge (by linarith only [b,w,a.support d m,t.knots.2,sq_nonneg (d-x)])

theorem Cell.apply {s g : ℝ → ℝ} {l θ : ℝ} {A : Cloud}
        (c : Cell L R v) (t : Site L R H) (z : Inputs) (u : Past.AtomCells)
        (j : Pair s g H l A) (gap : ¬ j.distance ∈ Ioo (8.6:ℝ) 8.805)
        (r : A.mass/survival H ∈ Icc (30000:ℝ) 7000000)
        (e : discount d θ * ideal L ≤ A.mass/survival H) :
        survival H*v ≤ fringe s g H A + survival H*allowance d θ A.center := by
    have m := ideal_bounds z.mass (L := L) ⟨t.left,t.within.1.trans (t.within.2.trans t.right)⟩
    have y := Ioc_subset_Icc_self c.value
    rcases le_or_gt j.distance 7.55 with w|w
    · obtain ⟨i,hi⟩ := bin_cover ⟨j.distance_ge,w⟩
      exact j.near u m e y (c.fullPrice t (c.short i) (t.small z.mass hi))
    rcases le_or_gt j.distance 10 with b|b
    · apply j.intermediate z.binary m r e ⟨w.le,b⟩ y
      rcases le_or_gt j.distance 8.6 with h|h
      · obtain ⟨p,k,a,i⟩ := c.lo
        exact c.edge t ⟨w.le,b⟩ a
            (mul_nonneg_of_nonpos_of_nonpos i.le (sub_nonpos.mpr h))
      obtain ⟨p,k,a,i⟩ := c.hi
      exact c.edge t ⟨w.le,b⟩ a
          (mul_nonneg i.le (sub_nonneg.mpr (le_of_not_gt fun q => gap ⟨h,q⟩)))
    apply j.distant y d θ
    apply c.fullPrice t c.far
    rw [add_zero]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    exact pow_le_pow_left₀ (by linarith only [c.reach]) (by linarith only [b,t.knots.1]) _

end EndGap

namespace EndGap

open StripPrice Cal

variable {L R v H θ d a : ℝ} {s g : ℝ → ℝ} {A : Cloud}

/-! Transfer the closed cell test to a side of the moving comparison.
The squared debits use the left survival and the credit uses the right. -/

def quote (L R v : ℝ) : Quote :=
    ⟨survival R*v,1.4*survival L,0.4*survival L,1e-8*survival L,2.3*survival L⟩

theorem Site.price (t : Site L R H) (f : |θ| < 0.000002326) (v : ℝ) :
        loss L R + survival R*v ≤
            ((quote L R v).price Endpoint.final Terms.final H).amount Terms.final θ := by
    let w := max |dq 40.375 L| |dq 40.375 R|
    let u := max |L-40.375| |R-40.375|
    have a : |H-40.375| ≤ u :=
        between_abs (sub_le_sub_right t.within.1 _) (sub_le_sub_right t.within.2 _)
    have b : |dq 40.375 H| ≤ w :=
        between_abs (sub_le_sub_right (Shape.F_strict.monotone t.within.1) _)
            (sub_le_sub_right (Shape.F_strict.monotone t.within.2) _)
    have p : 0 ≤ w := (abs_nonneg _).trans b
    have h := pow_le_pow_left₀ (abs_nonneg _) b 2
    rw [sq_abs] at h
    have i := mul_le_mul a b (abs_nonneg _) ((abs_nonneg _).trans a)
    have j := mul_le_mul_of_nonneg_right (show 2e-8+0.625*|θ| ≤ 0.00000148 by
        linarith only [outgoing_debits.1,f]) p
    have k := mul_le_mul_of_nonneg_right (show 1e-8+2.3*|θ| ≤ 0.00000536 by
        linarith only [outgoing_debits.2.1,f]) (source_Ioi L).le
    have r : toll 40.375 L 36.13753387 0.101118813 ≤
            toll 40.375 H 36.13753387 0.101118813 := by
        have z : 0 ≤ toll L H 36.13753387 0.101118813 := by
            rw [toll_integral,intervalIntegral.integral_of_le t.within.1]
            exact integral_nonneg (fun x =>
                mul_nonneg (by positivity) (sourcePDF_pos x).le)
        rw [toll_tail] at z
        rw [toll_tail,toll_tail]
        exact sub_le_sub_left (sub_nonneg.mp z) _
    change (1e-8+2.3*|θ|)*survival L ≤ 0.00000536*survival L at k
    simp only [Price.amount,Quote.price,quote,Terms.final,Endpoint.charge,Endpoint.rate,
        Endpoint.penalty,Endpoint.final,abs_zero,mul_zero,add_zero,loss]
    unfold w u at *
    linarith only [h,i,j,k,r,b,sq_nonneg θ,mul_le_mul_of_nonneg_right b (abs_nonneg θ)]

theorem Cell.pay {Y l : ℝ} (c : Cell L R v) (t : Site L R H)
        (z : Inputs) (u : Past.AtomCells) (j : Pair s g H l A)
        (gap : ¬ j.distance ∈ Ioo (8.6:ℝ) 8.805)
        (f : |θ| < 0.000002326) (y : Y ∈ Ioo (31.93512:ℝ) 32.00906)
        (e : A.mass = Shape.mass Y H)
        (x : Y ≤ 31.972098+(|d|+1.226*|θ|))
        (w : |a-reference| ≤ 3e-9+1.27*|θ|) :
        hurdle ≤ sideCost Endpoint.final Terms.final θ H d a s g A := by
    have h := t.left.trans t.within.1
    have o : Y ≤ H := by linarith only [y.2,h]
    have m := (enough z.mass y.2.le h).trans_eq e.symm
    have ratio : A.mass/survival H = TerminalGrid.ratio Y H := by
        rw [e,Cal.mass_tail o,sub_div,div_self (StripPrice.survival_pos H).ne']
        rfl
    have paid := c.apply t z u j gap
        (ratio.symm ▸ StripPrice.bounds z.mass (Y := Y) (H := H)
            ⟨by linarith only [y.1],by linarith only [y.2]⟩ ⟨h,t.within.2.trans t.right⟩)
        ((adjusted z.mass x o t.left t.within.1).trans_eq ratio.symm)
    refine (c.price.trans (t.price f v)).trans ?_
    apply Quote.pay (by norm_num [Terms.final]) (by norm_num [Terms.final])
        (by change 7.5e-13 ≤ _; linarith only [m])
    have b : 0 ≤ allowance d θ A.center := by unfold allowance StripPrice.debit; positivity
    have i := mul_le_mul (survival_mono t.within.1) (change w d A.center) b (source_Ioi L).le
    have k := mul_le_mul_of_nonneg_right (survival_mono t.within.2) c.value.1.le
    dsimp only [quote]
    unfold allowance at paid
    linarith only [i,paid,k]

end EndGap

section

/-! Reconstruct the actual moving-board comparison. A SixthPrice witness
by itself need not identify its two numbers with the physical side costs. -/

open Cal

structure PriorCells (D : CGrid.Table) (S : TerminalGrid.Samples) : Prop where
    central : CenterCells D
    outer : ExteriorCells
    shape : Shape.RatioCells
    location : LocationCells S
    calibration : CalibrationCells

structure Repriced (p : Policy) (a : Chart) : Prop where
    board : (movingBoard a.toSix).Geometry p.signal
    plan : finalSheet a.toSix
    savings : (movingBoard a.toSix).profileCost p.signal < finalGap
    charge : StripPrice.center + StripPrice.raw board false + StripPrice.raw board true ≤
        (cost p).toReal
    floors : ∀ l, finalSide ≤ StripPrice.raw board l

variable {p : Policy} {a : Chart} {side : Bool → ℝ}
    {D : CGrid.Table} {S : TerminalGrid.Samples}

theorem Calibrated.fifth_range (h : Calibrated p a side) (l : Bool) :
        a.y l ∈ Ioo (31.93512:ℝ) 32.00906 := by
    have e : a.y l ∈ Ioo (31.97165730:ℝ) 31.97253709 := h.sharp.inner l 4
    exact ⟨by linarith only [e.1],by linarith only [e.2]⟩

theorem Calibrated.reprice (h : Calibrated p a side) (r : Regular p)
        (u : PriorCells D S) : Repriced p a := by
    have j := h.located
    have phase : |midpoint a.toFirst| < 0.000168175 :=
        (h.sharp.available h.cap).2.2.2.trans (by norm_num)
    have cap := h.cap.trans (show trialCap < provisional by norm_num [trialCap,provisional])
    have n := (terminal_location u.central u.outer u.shape u.location r j.ranked
        j.ranked.moving cap).2
    have c := u.location.kernel
    have v := u.calibration
    have f := fixed_calibration u.central u.outer u.shape c v.fixed r j n cap
    have g : (movingBoard a.toSix).Geometry p.signal :=
        eleven_geometry r (sites u.central u.outer u.shape r j.ranked) j v.fixed.mass
            u.shape.cuts (x := a.h) (fun l => (j.outer l).1.1.le) (fun _ => le_rfl) _ true
    have z : finalZone a.toSix := ⟨phase,f.narrow,fun l => (j.outer l).1⟩
    have k := v.final.sheet _ z
    obtain ⟨R,m,x⟩ := Sheet.moving k (v.final.ends _ z) g r c final_limits Terms.final rfl
        (by norm_num [Terms.final])
    have extra := Triple.payment v.triples v.ranks f r j cap g
    let s := StripPrice.raw g
    change finalBase + _ + R + (movingBoard a.toSix).profileCost p.signal +
        s false + s true ≤ (cost p).toReal at x
    have y (l : Bool) : finalSide ≤ s l :=
        (StripPrice.charge v.strip v.tail v.final g r j h.chain phase h.fifth_range
            (h.chain.strip r.toStationary) l).bill.floor
    refine ⟨g,k,?_,?_,y⟩
    · unfold finalGap
      linarith only [x,extra,m.nonneg,y false,y true,h.cap]
    change StripPrice.center + s false + s true ≤ _
    unfold StripPrice.center
    linarith only [x,extra,m.nonneg,g.profile_total (Sheet.plan k)]

namespace EndGap

variable {l : Bool} {j : ℤ}

theorem site_of_cell (e : OutgoingCell (a.h l) j) :
        Site (leftEnd j) (rightEnd j) (a.h l) := by
    have x : (165119:ℝ) ≤ j := by exact_mod_cast e.1
    have y : (j:ℝ) < 165608 := by exact_mod_cast e.2.1
    exact ⟨by unfold leftEnd; linarith only [x],e.2.2,
        by unfold rightEnd; linarith only [y]⟩

theorem payment (u : PriorCells D S) (c : Cells) (r : Regular p) (h : Calibrated p a side)
        (g : Repriced p a) (e : OutgoingCell (a.h l) j)
        (f : Forbidden p a l) : hurdle ≤ StripPrice.raw g.board l := by
    obtain ⟨v,b⟩ := c j e.1 e.2.1
    have q := u.calibration
    have t := StripPrice.pair q.tail.launch r h.located h.chain l (h.chain.strip r.toStationary l)
    have m := (h.sharp.available h.cap).2.2.2
    have s : |midpoint a.toFirst| < 0.000168175 := m.trans (by norm_num)
    rw [StripPrice.raw,Board.Geometry.side,final_population g.board r h.located l]
    apply b.pay (site_of_cell e) q.strip q.tail.induction.concentration.atom t _ m
        (h.fifth_range l)
    · exact population_mass _ _
    · have w := q.final.y _ s l
      change a.y l ≤ 31.972098 + (|a.y l-(finalFrame (midpoint a.toFirst)).edge l 4|+
          1.226*|midpoint a.toFirst|)
      linarith only [w,le_abs_self (a.y l-(finalFrame (midpoint a.toFirst)).edge l 4)]
    · exact q.final.mean a.toSix s l
    unfold Forbidden stripMean priorMean at f
    rw [mean_eq (StripPrice.ordered _),mean_eq (h.located.step l).band.ordered] at f
    unfold StripPrice.Pair.distance StripPrice.Pair.fresh StripPrice.strip
    rw [center_eq,center_eq]
    exact f

theorem outgoing (u : PriorCells D S) (c : Cells) (r : Regular p)
        (h : Calibrated p a side) : EndpointTest p a := by
    have g := h.reprice r u
    have z : interiorFloor + sideFloor ≤ StripPrice.center + finalSide := by
        norm_num [interiorFloor,sideFloor,StripPrice.center,finalBase,interactionFloor,finalSide]
    intro l j e f
    have w := payment u c r h g e f
    change interiorFloor + sideFloor + hurdle ≤ _
    cases l <;> linarith only [w,g.charge,g.floors true,g.floors false,z]

end EndGap

end

end

end Witsenhausen.Anchor
