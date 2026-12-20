import AnchorStripMass

/-! For short separations, average the tangent of the single insertion
price. For long separations, contract the added population first by
reflection, then contract the old population against that point. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Cloud Binary

variable {A B : Cloud} {q l r u v : ℝ}

theorem jensen (z : Past.AtomCells) (h : A.Within l r) (k : B.Within u v)
        (p : 0 < q) (j : (Past.mk A q p).Ready r u) (e : B.mass = q) :
        q*Binary.B A (A.mass/q) B.center ≤ (A.merge B).D - A.D := by
    let P := Past.mk A q p
    let g := (A.merge B).predict
    have m : Moderate g := (h.merge k).bounded_predict
    have c : ConvexOn ℝ (Icc u v) P.A :=
        convex_slope P.deriv_A P.deriv_first fun _ hx => by
            obtain ⟨a,b⟩ := j.signs z hx.1
            linarith only [a,b]
    have o : r ≤ u := by linarith only [j.gap]
    have s (x : ℝ) (hx : x ∈ Icc u v) :
            P.A B.center + (x-B.center)*P.A₁ B.center ≤ A.high g/q + risk g x := by
        have y := pay h m p (o.trans hx.1)
        rw [binary A p] at y
        exact (tangent c k.center hx (P.deriv_A _)).trans y
    have i := (k.int.sub' (integrable_const B.center)).mul_const (P.A₁ B.center)
    have t := integral_mono_ae ((integrable_const (P.A B.center)).add i)
        ((integrable_const (A.high g/q)).add (k.area_int m)) (k.bound.mono (fun x hx => s x hx))
    simp only [Pi.add_apply] at t
    rw [integral_add (integrable_const _) i,integral_add (integrable_const _) (k.area_int m),
        integral_const_mass,integral_const_mass,integral_mul_const,
        integral_sub k.int (integrable_const _),integral_const_mass,← mass_mul_center,e,
        sub_self,zero_mul,add_zero,mul_div_cancel₀ _ p.ne'] at t
    change q*P.A B.center ≤ A.high g+B.area g at t
    have d : (A.merge B).D = A.area g+B.area g := h.area_merge k m
    rw [binary A p,d]
    linarith only [t,h.split_area m,h.low_nn m]

theorem short_cost (z : Past.AtomCells) (h : A.Within l r) (k : B.Within u v)
        (p : 0 < q) (j : (Past.mk A q p).Ready r u) :
        Binary.B A (A.mass/q) B.center ≤ increment A B p := by
    have t := jensen z h (raised_within k p) p j (raised_mass B p)
    rw [raised_center,mul_comm] at t
    exact (le_div_iff₀ p).mpr t

theorem point_mirror {m : ℝ} (a : 0 < m) (x : ℝ) :
        (Binary.point a x).mirror = Binary.point a (-x) := by
    apply ext_measure
    exact (Measure.map_smul _ _ _).trans
        (congrArg (ENNReal.ofReal m • ·) (Measure.map_dirac measurable_neg x))

theorem contract_second (z : Check reflected)
        (h : A.Within l r) (k : B.Within u v)
        (d : Fits reflected (B.mass/A.mass) (-v) (-u) (-r) (-l)) :
        (A.merge (Binary.point B.mass_pos B.center)).D ≤ (A.merge B).D - B.D := by
    have j : Pair reflected B.mirror A.mirror (-v) (-u) (-r) (-l) :=
        ⟨k.mirror,h.mirror,by rw [mass_mirror,mass_mirror]; exact d⟩
    have y := j.shrink z
    have t : Binary.point B.mirror.mass_pos B.mirror.center =
            (Binary.point B.mass_pos B.center).mirror := by
        rw [point_mirror,center_mirror]
        apply ext_measure
        simp only [Binary.point,mass_mirror]
    rw [t,← merge_mirror,← merge_mirror,((point_in _ k.center).merge h).D_mirror,
        (k.merge h).D_mirror,k.D_mirror,merge_comm B,merge_comm _ A] at y
    exact y

theorem long_cost (z : Check reflected) (h : A.Within l r) (k : B.Within u v)
        (p : 0 < q) (d : Fits reflected (q/A.mass) (-v) (-u) (-r) (-l)) :
        Binary.B A (A.mass/q) B.center + (raised B p).D/q ≤ increment A B p := by
    have t := contract_second z h (raised_within k p) (by rw [raised_mass]; exact d)
    have e : Binary.point (raised B p).mass_pos (raised B p).center = Binary.point p B.center := by
        apply ext_measure
        simp only [Binary.point,raised_mass,raised_center]
    rw [e] at t
    apply le_of_mul_le_mul_left _ p
    rw [increment,mul_add,gain h p,mul_div_cancel₀ _ p.ne',mul_div_cancel₀ _ p.ne']
    linarith only [t]

end StripPrice

end

end Witsenhausen.Anchor
