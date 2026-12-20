import AnchorTripleShift

/-! Match the seven signed populations needed for the correction to
their phase-zero profiles. Keep the uniform bound separate from the
first absolute moment used to control the observation integrals. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Triple

open Cal

abbrev BandNo := Fin 7

def trial (i : BandNo) (θ : ℝ) := (Eleven.atPhase θ).long (innerBand i)
def centerOf (i : BandNo) :=
    let U := trial i 0
    if U.mirror then -U.coeff 0 else U.coeff 0

def ref (i : BandNo) (t : ℝ) := (trial i 0).signal t-centerOf i

def change (i : BandNo) : ℝ :=
    ![1.8564e-5,1.7988e-5,2.5435e-5,3.6851e-5] (bandIndex i)

def error (i : BandNo) := (fixedRate (bandIndex i)).offset + change i

structure Profiles : Prop where
    base : ∀ i, (trial i 0).a < (trial i 0).b
    inside : ∀ i, ∀ x ∈ Icc (trial i 0).a (trial i 0).b,
        |(trial i 0).physical x-centerOf i|+change i+fixedWidth (bandIndex i) ≤ 0.13
    moves : ∀ i, ∀ θ : ℝ, |θ| < 0.00016817434 →
        Motion (trial i 0) (trial i θ) θ (change i)

theorem ref_small (v : Profiles) (i : BandNo) : Small (ref i) :=
    (small_cont ((trial i 0).smooth_physical.continuous.comp
        (Q_cont (v.base i)))).sub (small_const _)

theorem mean_absolute {u : ℝ → ℝ} (h : Small u) :
        avg (fun t => |u t|)^2 ≤ avg u^2+Cal.variance u := by
    have q := variance_pos h.abs
    simp only [Cal.variance,sq_abs] at q ⊢
    linarith only [q]

theorem rms {I : Interval} {s : ℝ → ℝ} {i : Fin 4}
        (p : Small (I.diff s)) (v : (fixedRate i).Fits I)
        (w : I.energy s < fixedGap) :
        avg (fun t => |I.diff s t|) ≤ (fixedRate i).offset := by
    have a := fixed_rate i
    have k : 0 < I.m := by
        apply lt_of_lt_of_le _ v.mass
        fin_cases i <;> norm_num [fixedRate,Matrix.cons_val]
    have d := a.mean.trans (mul_le_mul_of_nonneg_right v.mass (by positivity))
    have t := (mul_lt_mul_iff_right₀ k).mp (w.trans_le d)
    have z : avg (fun t => |I.diff s t|)^2 < (fixedRate i).offset^2 := by
        linarith only [t,mean_absolute p,variance_pos p]
    exact (abs_lt_of_sq_lt_sq' z a.offset).2.le

variable {p : Policy} {q : Six}

def actualSignal (p : Policy) (q : Six) (i : BandNo) :=
    shift (((fixedBoard q).tile (innerBand i)).signal p.signal)
        (midpoint q.toFirst+centerOf i)

theorem profile_error (v : Profiles) (u : Cal.RankCells) (f : Fixed p q) (r : Regular p)
        (j : Located p q) (cap : (cost p).toReal < provisional) (i : BandNo) :
        (∀ t ∈ Ioo (0:ℝ) 1, |actualSignal p q i t| ≤ 0.13 ∧ |ref i t| ≤ 0.13) ∧
        avg (fun t => |actualSignal p q i t-ref i t|) ≤ error i := by
    let I := (fixedBoard q).tile (innerBand i)
    have a := f.geometry.band (innerBand i)
    have b := (Sheet.plan f.sheet).nominal (innerBand i)
    have d := a.small b
    have w := (u.fixed i).fits (fixed_inside f cap) (fixed_rate _).positive a.ordered b.ordered
    have m := rms d w (Board.Live.payment f.geometry (Sheet.plan f.sheet) f.profiles _)
    have c := v.moves i _ (fixed_phase f.price.charge cap)
    have y (t : ℝ) (ht : t ∈ Ioo (0:ℝ) 1) :
            |actualSignal p q i t-ref i t| ≤ |I.diff p.signal t| + change i := by
        have g : |I.P.signal t-midpoint q.toFirst-(trial i 0).signal t| ≤ change i :=
            c.compare (v.base i) b ht
        change |I.signal p.signal t - (midpoint q.toFirst+centerOf i) -
            ((trial i 0).signal t-centerOf i)| ≤ _
        rw [show I.signal p.signal t - (midpoint q.toFirst+centerOf i) -
            ((trial i 0).signal t-centerOf i) = I.diff p.signal t +
            (I.P.signal t-midpoint q.toFirst-(trial i 0).signal t) by
                rw [Interval.diff,Pi.sub_apply]; ring]
        exact (abs_add_le _ _).trans (add_le_add le_rfl g)
    constructor
    · intro t ht
      have e : |I.diff p.signal t| < fixedWidth (bandIndex i) := fixed_error u f r j cap i t ht
      have g : |ref i t|+change i+fixedWidth (bandIndex i) ≤ 0.13 :=
          v.inside i _ (Shape.Q_in (v.base i) t)
      have t₀ := y t ht
      have t₁ := abs_sub_abs_le_abs_sub (actualSignal p q i t) (ref i t)
      constructor <;> linarith only [g,t₀,t₁,e,abs_nonneg (actualSignal p q i t-ref i t)]
    have h : Small (actualSignal p q i) := a.arc.small.sub (small_const _)
    have z : avg (fun t => |actualSignal p q i t-ref i t|) ≤
            avg (fun t => |I.diff p.signal t| + change i) :=
        integral_mono_ae (h.sub (ref_small v i)).abs.int (d.abs.add (small_const _)).int
            (Shape.uniform_ae.mono y)
    rw [avg_add d.abs (small_const _),avg_const] at z
    exact z.trans (add_le_add m le_rfl)

end Triple

end

end Witsenhausen.Anchor
