import AnchorCalSheet

/-! Both signs of the endpoint fee. The secant of the first-moment
primitive is a physical input between the endpoints. This preserves
the sign of the nominal charge on an inward move. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

theorem F_flip (x : ℝ) : F (-x) = survival x := by
    have v := congrArg (fun μ : Measure ℝ => μ.real univ) (neg_source (Iio (-x)))
    have t : ((-·) : ℝ → ℝ) ⁻¹' Iio (-x) = Ioi x := by ext; simp
    simp only [measureReal_def,t,Measure.map_apply measurable_neg MeasurableSet.univ,
        preimage_univ,Measure.restrict_apply_univ] at v
    exact v

theorem pdf_flip (x : ℝ) : sourcePDF (-x) = sourcePDF x := by
    rw [sourcePDF_exp (-x),sourcePDF_exp x,neg_sq]

theorem dq_flip (x y : ℝ) : dq (-x) (-y) = -dq x y := by
    rw [dq,dq,F_flip,F_flip,F_tail,F_tail]
    ring

theorem toll_flip (x y b r : ℝ) : toll (-x) (-y) (-b) r = -toll x y b r := by
    unfold toll J L
    rw [dq_flip,F_flip,F_flip,pdf_flip,pdf_flip,F_tail,F_tail]
    ring

structure Endpoint where
    x : ℝ
    b : ℝ
    risk : ℝ
    square : ℝ
    shape : ℝ
    drift : ℝ

namespace Endpoint

def early : Endpoint := ⟨31.625,28.03320904,0.085739478,5.2e7,0.006,0.45⟩
def final : Endpoint := ⟨40.375,36.13753387,0.101118813,5e11,0.0045,0.625⟩

variable (H : Endpoint)

def rate (θ : ℝ) := 2e-8 + H.drift*|θ|
def penalty (y : ℝ) := H.square*dq H.x y^2 + H.shape*|y-H.x| * |dq H.x y|
def charge (θ y : ℝ) :=
    toll H.x y H.b H.risk - H.penalty y - H.rate θ*|dq H.x y|

def Test (θ y b r δ : ℝ) : Prop :=
    ∀ z ∈ uIcc H.x y,
        |((z-b)^2/25+r) - ((z-H.b)^2/25+H.risk)| + δ ≤ H.rate θ

theorem price {θ y b r δ : ℝ} (h : H.Test θ y b r δ) :
        H.charge θ y ≤ toll H.x y b r - δ*|dq H.x y| - H.penalty y := by
    obtain ⟨z,hz,j⟩ := average_endpoint H.x y
    let d := ((z-b)^2/25+r) - ((z-H.b)^2/25+H.risk)
    have k : toll H.x y b r - toll H.x y H.b H.risk = d * dq H.x y := by
        unfold toll d
        rw [j]
        ring
    have m : (|d| + δ) * |dq H.x y| ≤ H.rate θ*|dq H.x y| :=
        mul_le_mul_of_nonneg_right (h z hz) (abs_nonneg _)
    rw [add_mul,← abs_mul,← k] at m
    unfold charge
    linarith only [m,neg_le_abs (toll H.x y b r - toll H.x y H.b H.risk)]

end Endpoint

namespace Board

variable {n : ℕ} (P : Board n) (H : Endpoint) (E θ : ℝ) (x : Bool → ℝ)

def endCost := H.penalty (x false) + H.penalty (x true)

structure Ends : Prop where
    left : (P.tile 0).P.a = -H.x
    right : (P.tile (Fin.last n)).P.b = H.x
    l : (P.tile 0).c = -x true
    r : (P.tile (Fin.last n)).e = x false
    lower : H.Test θ (x true) (-((P.tile 0).P.signal 0)) (P.risk 0 0) (P.drag E 0)
    upper : H.Test θ (x false) ((P.tile (Fin.last n)).P.signal 1)
        (P.risk (Fin.last n) 1) (P.drag E (Fin.last n))

variable {P H E θ x}

theorem Ends.prices (u : P.Ends H E θ x) :
        H.charge θ (x false) + H.charge θ (x true) ≤
            P.outsideL E + P.outsideR E - endCost H x := by
    have a := H.price u.lower
    have b := H.price u.upper
    unfold outsideL outsideR Board.lower Board.upper changeL changeR endCost
    dsimp only
    rw [u.left,u.right,u.l,u.r,dq_flip,abs_neg,
        show toll (-H.x) (-x true) ((P.tile 0).P.signal 0) (P.risk 0 0) = _
          from (by simpa only [neg_neg] using
            toll_flip H.x (x true) (-((P.tile 0).P.signal 0)) (P.risk 0 0) :
                _ = -toll H.x (x true) (-((P.tile 0).P.signal 0)) (P.risk 0 0))]
    linarith only [a,b]

end Board
end Cal

end

end Witsenhausen.Anchor
