import Discharge.ShapeCert.Trials.Compress
import Discharge.ShapeCert.Trials.Invoice

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence

open Shape Frozen Detail

set_option exponentiation.threshold 1024

noncomputable def scale (v : ℤ) := phi 0 * (v : ℝ) / chargeDen

private theorem scaled {v t s r : ℤ} (e : |v - (2 * t - s)| ≤ 2 ^ 510)
        (h : Round v (2 * r)) :
        |scale t - ((r : ℝ) / 2 ^ 56 + scale s / 2)| ≤ 7e-16 := by
    have p : phi 0 ≤ 1 := by
        rw [phi_zero_eq]
        exact inv_le_one_of_one_le₀ (Real.one_le_sqrt.mpr (by linarith [Real.pi_gt_three]))
    have m : |(v : ℝ) - (2 * (t : ℝ) - s)| ≤ 2 ^ 510 := by exact_mod_cast e
    have d : 0 < (chargeDen : ℝ) := by norm_num [chargeDen]
    have w : |scale v - (2 * scale t - scale s)| ≤ 1e-19 := by
        rw [show scale v - (2 * scale t - scale s) =
                phi 0 * ((v : ℝ) - (2 * t - s)) / chargeDen by unfold scale; ring,
            abs_div, abs_of_pos d, div_le_iff₀ d, abs_mul, abs_of_pos (phi_pos _)]
        exact (mul_le_mul p m (abs_nonneg _) (by norm_num)).trans (by norm_num [chargeDen])
    have q : |scale v - 2 * (r : ℝ) / 2 ^ 56| ≤ 7e-16 := by
        simpa only [Int.cast_mul, Int.cast_ofNat] using h.error
    rw [abs_le] at w q ⊢
    constructor <;> linarith only [w, q]

abbrev Outputs := Bin → Bool → ℤ

noncomputable def gridValues (x : Profile Bin) (p : Predict) (i : Bin) (s : Bool) :=
    scale (reverseCode s (x.atom i) (x.center i) p)

def Correct (x : Profile Bin) (p w : Predict) (r : Outputs) : Prop :=
    ∀ i s, |gridValues x w i s - ((r i s : ℝ) / 2 ^ 56 + gridValues x p i s / 2)|
        ≤ 7e-16

def Packet.tests (q : Packet) (T : Columns) (x : Profile Bin) (r : Outputs) (i : Bin) :=
    Backward.roundedAt (q.compute T (x.delta i) false) (2 * r i false) &&
    Backward.roundedAt (q.compute T (x.delta i) true) (2 * r i true)

theorem Packet.Verified.correct {x : Profile Bin} {q : Packet} {T : Columns} {p w : Predict}
        {r : Outputs} {z : ℤ} (h : q.Verified T z p w)
        (hx : Limits x z) (hp : Bounded p) (hw : Bounded w)
        (ok : ∀ i, q.tests T x r i = true) :
        Correct x p w r := by
    intro i s
    have d : Round (q.compute T (x.delta i) s) (2 * r i s) := by
        have e := ok i
        rw [tests, Bool.and_eq_true] at e
        unfold Round
        cases s
        · exact of_decide_eq_true e.1
        exact of_decide_eq_true e.2
    apply scaled _ d
    rw [h.evaluation (hx.shift i) hx.center hp hw, hx.origin]
    have u := hx.shift i
    rw [Profile.delta, hx.origin] at u
    rw [Profile.delta, hx.origin]
    exact line_error u hx.center hp hw s

structure Check where
    u : Forward
    v : Forward
    p : Predict
    q : Predict
    w : Predict
    left : Packet
    right : Packet
    one : Outputs
    two : Outputs

namespace Check

variable (h : Check)

def observations (T : Columns) (a b : ℤ) := Forward.tests T h.u h.v a b h.p h.q h.w

def bins (T : Columns) (x y : Profile Bin) (i : Bin) :=
    h.left.tests T x h.one i && h.right.tests T y h.two i

structure Valid (T : Columns) (x y : Profile Bin) (a b : ℤ) : Prop where
    l : h.u.Valid T x
    r : h.v.Valid T y
    grid : Blocks.grid (h.observations T a b) = true
    first : h.left.Verified T a h.p h.w
    second : h.right.Verified T b h.q h.w
    bins : Blocks.verify (h.bins T x y) = true

structure Results (x y : Profile Bin) : Prop where
    l : x.Forward h.p
    r : y.Forward h.q
    w : (x.join y).Forward h.w
    one : Correct x h.p h.w h.one
    two : Correct y h.q h.w h.two

variable {h} {T : Columns} {x y : Profile Bin} {a b : ℤ}

theorem Valid.results (v : h.Valid T x y a b) (hx : Limits x a) (hy : Limits y b) :
        h.Results x y := by
    obtain ⟨A, B, C⟩ := Forward.sufficient v.l v.r hx hy v.grid
    have D (i : Bin) := Blocks.verify_ok v.bins i
    simp only [Check.bins, Bool.and_eq_true] at D
    have l : Bounded h.p := fun j hj => (A j hj).1
    have r : Bounded h.q := fun j hj => (B j hj).1
    have w : Bounded h.w := fun j hj => (C j hj).1
    exact ⟨A, B, C, v.first.correct hx l w (fun i => (D i).1),
        v.second.correct hy r w (fun i => (D i).2)⟩

end Check
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence