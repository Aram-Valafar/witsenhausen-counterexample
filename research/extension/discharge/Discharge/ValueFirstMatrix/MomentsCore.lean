import Discharge.CalLinksBands
import Discharge.ValueFirstMatrix.Data
import Discharge.ValueFirstMatrix.Analytic

/-! Certified Jet2 midpoint quadrature for all 6 bands' `mInZ` (20 moments) and
`wOutZ` (27 moments) in `Discharge/ValueFirstMatrix/Data.lean`.
Each band `0..5` is verified in a tiny standalone shard `M0..M5.lean`. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.MomentsCore

open Witsenhausen.Anchor Witsenhausen.Anchor.Frozen
open Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.CalLinksCore
open Witsenhausen.Anchor.Discharge.CalLinksKernel
open Witsenhausen.Anchor.Discharge.CalLinksEval
open Witsenhausen.Anchor.Discharge.CalLinksDriver
open Witsenhausen.Anchor.Discharge.CalLinksBands
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.NatKernel
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Data

/-! ### 1. Local `Jet2On` (differentiability only on `[a, b]`, supporting `divPos` cleanly) -/

def Jet2On (J : Jet2) (f : ℝ → ℝ) (a b : ℝ) : Prop :=
  ∃ f' f'' : ℝ → ℝ,
    (∀ x ∈ Icc a b, HasDerivAt f (f' x) x) ∧
    (∀ x ∈ Icc a b, HasDerivAt f' (f'' x) x) ∧
    (∀ x ∈ Icc a b, J.v.Has (f x)) ∧
    (∀ x ∈ Icc a b, J.d1.Has (f' x)) ∧
    (∀ x ∈ Icc a b, J.d2.Has (f'' x))

theorem Jet2On.of_has {J : Jet2} {f : ℝ → ℝ} {a b : ℝ} (h : J.Has f a b) : Jet2On J f a b :=
  ⟨deriv f, deriv (deriv f), fun x _ => (h.1 x).hasDerivAt, fun x _ => (h.2.1 x).hasDerivAt,
   h.2.2.1, h.2.2.2.1, h.2.2.2.2⟩

theorem Jet2On.mul {A B : Jet2} {f g : ℝ → ℝ} {a b : ℝ}
    (hf : Jet2On A f a b) (hg : Jet2On B g a b) :
    Jet2On (A.mul B) (fun x => f x * g x) a b := by
  obtain ⟨f', f'', hf1, hf2, hfv, hfd1, hfd2⟩ := hf
  obtain ⟨g', g'', hg1, hg2, hgv, hgd1, hgd2⟩ := hg
  refine ⟨fun x => f' x * g x + f x * g' x,
          fun x => f'' x * g x + (f' x * g' x + f' x * g' x) + f x * g'' x,
          fun x hx => (hf1 x hx).mul (hg1 x hx),
          fun x hx => (((hf2 x hx).mul (hg1 x hx)).add ((hf1 x hx).mul (hg2 x hx))).congr_deriv (by ring),
          fun x hx => (hfv x hx).mul (hgv x hx),
          fun x hx => ((hfd1 x hx).mul (hgv x hx)).add ((hfv x hx).mul (hgd1 x hx)),
          fun x hx => (((hfd2 x hx).mul (hgv x hx)).add
            (((hfd1 x hx).mul (hgd1 x hx)).add ((hfd1 x hx).mul (hgd1 x hx)))).add
            ((hfv x hx).mul (hgd2 x hx))⟩

theorem Jet2On.divPos {A B : Jet2} {f g : ℝ → ℝ} {a b : ℝ}
    (hf : Jet2On A f a b) (hg : Jet2On B g a b)
    (hpos : (!B.v.lo.neg && Nat.blt 0 B.v.lo.mag && !B.v.hi.neg && Nat.blt 0 B.v.hi.mag) = true)
    (hpos2 : (!B.v.sq.lo.neg && Nat.blt 0 B.v.sq.lo.mag && !B.v.sq.hi.neg && Nat.blt 0 B.v.sq.hi.mag) = true) :
    Jet2On (A.divPos B) (fun x => f x / g x) a b := by
  obtain ⟨f', f'', hf1, hf2, hfv, hfd1, hfd2⟩ := hf
  obtain ⟨g', g'', hg1, hg2, hgv, hgd1, hgd2⟩ := hg
  have hg_pos : ∀ x ∈ Icc a b, 0 < g x := fun x hx => by
    have hlo_n : B.v.lo.neg = false := by revert hpos; cases B.v.lo.neg <;> simp
    have hlo_m : 0 < B.v.lo.mag := by
      have : Nat.blt 0 B.v.lo.mag = true := by revert hpos; cases B.v.lo.neg <;> simp_all
      exact Nat.blt_eq.mp this
    have hlo_pos : 0 < B.v.lo.toReal := by
      simp only [SN.toReal, hlo_n, Bool.false_eq_true, ↓reduceIte]
      exact div_pos (Nat.cast_pos.mpr hlo_m) S_pos
    exact lt_of_lt_of_le hlo_pos (hgv x hx).1
  let q' (x : ℝ) := (f' x * g x - f x * g' x) / (g x) ^ 2
  let q'' (x : ℝ) := (f'' x - (q' x * g' x + q' x * g' x) - (f x / g x) * g'' x) / g x
  have hdv : ∀ x ∈ Icc a b, (A.v.divPos B.v).Has (f x / g x) := fun x hx =>
    (hfv x hx).divPos (hgv x hx) hpos
  have hdd1 : ∀ x ∈ Icc a b, (((A.d1.mul B.v).sub (A.v.mul B.d1)).divPos B.v.sq).Has (q' x) := fun x hx =>
    (((hfd1 x hx).mul (hgv x hx)).sub ((hfv x hx).mul (hgd1 x hx))).divPos (hgv x hx).sq hpos2
  refine ⟨q', q'', fun x hx => (hf1 x hx).div (hg1 x hx) (hg_pos x hx).ne', ?_, hdv, hdd1, fun x hx =>
    (((hfd2 x hx).sub (((hdd1 x hx).mul (hgd1 x hx)).add ((hdd1 x hx).mul (hgd1 x hx)))).sub
      ((hdv x hx).mul (hgd2 x hx))).divPos (hgv x hx) hpos⟩
  intro x hx
  have hg0 : g x ≠ 0 := (hg_pos x hx).ne'
  have hnum : HasDerivAt (fun t => f' t * g t - f t * g' t)
      ((f'' x * g x + f' x * g' x) - (f' x * g' x + f x * g'' x)) x :=
    ((hf2 x hx).mul (hg1 x hx)).sub ((hf1 x hx).mul (hg2 x hx))
  have hden : HasDerivAt (fun t => (g t) ^ 2) (2 * (g x) ^ (2 - 1) * g' x) x := (hg1 x hx).pow 2
  exact (hnum.div hden (pow_ne_zero 2 hg0)).congr_deriv (by unfold q'' q'; field_simp [hg0]; ring)

theorem midAdd_sound_on {acc mid d2 : Iv} {f : ℝ → ℝ} {prev y0 y1 : ℝ} {dy : ℕ}
    (hacc : acc.Has prev) (hmid : mid.Has (f ((y0 + y1) / 2)))
    (hJ : ∃ J : Jet2, J.d2 = d2 ∧ Jet2On J f y0 y1)
    (hy : y0 ≤ y1) (hdy : y1 - y0 = (dy : ℝ) / S) :
    (midAdd acc mid d2 dy).Has (prev + ∫ x in y0..y1, f x) := by
  obtain ⟨J, rfl, f', f'', hd1, hd2, _, _, hfd2⟩ := hJ
  have hS : (0 : ℝ) < S := S_pos
  have hcont : ContinuousOn f (Icc y0 y1) := fun x hx => (hd1 x hx).continuousAt.continuousWithinAt
  have hm := midpoint_rule_bound hy hcont hd1 hd2 (fun x hx => (hfd2 x hx).abs_le_maxAbs)
  have hdy_nn : 0 ≤ (dy : ℝ) / S := by positivity
  have hdy2 : ((dy : ℝ) / S) ^ 2 ≤ (nmulUp dy dy : ℝ) / S := by rw [sq]; exact le_nmulUp dy dy
  have hdy3 : ((dy : ℝ) / S) ^ 3 ≤ (nmulUp dy (nmulUp dy dy) : ℝ) / S := by
    rw [show ((dy : ℝ) / S) ^ 3 = ((dy : ℝ) / S) * ((dy : ℝ) / S) ^ 2 by ring]
    exact (mul_le_mul_of_nonneg_left hdy2 hdy_nn).trans (le_nmulUp dy (nmulUp dy dy))
  have hM2_nn : (0 : ℝ) ≤ (J.d2.maxAbs : ℝ) / S := by positivity
  have hprod : ((J.d2.maxAbs : ℝ) / S) * ((dy : ℝ) / S) ^ 3 ≤
      (nmulUp J.d2.maxAbs (nmulUp dy (nmulUp dy dy)) : ℝ) / S :=
    (mul_le_mul_of_nonneg_left hdy3 hM2_nn).trans (le_nmulUp _ _)
  let err := (Nat.add 23 (nmulUp J.d2.maxAbs (nmulUp dy (nmulUp dy dy)))) / 24
  have herr : ((J.d2.maxAbs : ℝ) / S) * (y1 - y0) ^ 3 / 24 ≤ (err : ℝ) / S := by
    rw [hdy]
    have h1 : ((J.d2.maxAbs : ℝ) / S) * ((dy : ℝ) / S) ^ 3 / 24 ≤
        ((nmulUp J.d2.maxAbs (nmulUp dy (nmulUp dy dy)) : ℝ) / S) / 24 :=
      div_le_div_of_nonneg_right hprod (by norm_num)
    have hnat : nmulUp J.d2.maxAbs (nmulUp dy (nmulUp dy dy)) ≤ 24 * err := by
      change nmulUp J.d2.maxAbs (nmulUp dy (nmulUp dy dy)) ≤
        24 * ((23 + nmulUp J.d2.maxAbs (nmulUp dy (nmulUp dy dy))) / 24)
      omega
    have hR : (nmulUp J.d2.maxAbs (nmulUp dy (nmulUp dy dy)) : ℝ) ≤ 24 * (err : ℝ) := by exact_mod_cast hnat
    have h2 : ((nmulUp J.d2.maxAbs (nmulUp dy (nmulUp dy dy)) : ℝ) / S) / 24 ≤ (err : ℝ) / S := by
      rw [div_div, div_le_div_iff₀ (by positivity) hS]; nlinarith
    exact h1.trans h2
  have hdiff : |(∫ x in y0..y1, f x) - (y1 - y0) * f ((y0 + y1) / 2)| ≤ (err : ℝ) / S := hm.trans herr
  have herr_iv : (Iv.symm err).Has ((∫ x in y0..y1, f x) - (y1 - y0) * f ((y0 + y1) / 2)) := by
    have h1 := abs_le.mp hdiff
    exact ⟨by simp only [Iv.symm, SN.toReal_negOf]; linarith, by simp only [Iv.symm, SN.toReal_pos]; linarith⟩
  have hdy_iv : (Iv.pt (SN.pos dy)).Has (y1 - y0) := by
    rw [hdy, ← SN.toReal_pos]; exact Iv.Has.pt
  have htot := (hacc.add (hmid.mul hdy_iv)).add herr_iv
  have heq : prev + f ((y0 + y1) / 2) * (y1 - y0) + ((∫ x in y0..y1, f x) - (y1 - y0) * f ((y0 + y1) / 2)) =
      prev + ∫ x in y0..y1, f x := by ring
  exact heq ▸ htot

/-! ### 2. General `chebEvalJet2` and Horner `polyEvalIv`/`polyEvalJet2` -/

theorem chebEvalJet2_has {N : ℕ} (hN : 0 < N) {cIv : Fin N → Iv} {c : Fin N → ℝ}
    {uJ : Jet2} {u : ℝ → ℝ} {s0 s1 : ℝ}
    (hc : ∀ k : Fin N, (cIv k).Has (c k)) (hu : uJ.Has u s0 s1) :
    (chebEvalJet2 N cIv uJ).Has (fun s => ∑ k : Fin N, c k * Reference.mode (u s) k.val) s0 s1 := by
  unfold chebEvalJet2; simp only [hN, ↓reduceDIte]
  have hgo : ∀ (rem : ℕ) (hrem : rem < N) (tPrev tCur acc : Jet2) (accF : ℝ → ℝ),
      tPrev.Has (fun s => Reference.mode (u s) (N - 1 - rem)) s0 s1 →
      tCur.Has (fun s => Reference.mode (u s) (N - rem)) s0 s1 →
      acc.Has accF s0 s1 →
      (chebEvalJet2.go N cIv uJ (Jet2.const (Iv.pt twoSN)) rem tPrev tCur acc).Has
        (fun s => accF s + ∑ j ∈ Finset.Ico (N - rem) N,
          if hj : j < N then c ⟨j, hj⟩ * Reference.mode (u s) j else 0) s0 s1 := by
    intro rem; induction rem with
    | zero =>
      intro _ _ _ _ _ _ _ hacc
      simpa only [chebEvalJet2.go, Nat.sub_zero, Finset.Ico_self, Finset.sum_empty, add_zero] using hacc
    | succ rem ih =>
      intro hrem tPrev tCur acc accF hPrev hCur hacc
      unfold chebEvalJet2.go
      have hidx : N - (rem + 1) < N := by omega
      have hstep : N - (rem + 1) + 1 = N - rem := by omega
      have hPrev' : N - 1 - rem = N - (rem + 1) := by omega
      have hTnext : (((Jet2.const (Iv.pt twoSN)).mul (uJ.mul tCur)).sub tPrev).Has
          (fun s => Reference.mode (u s) (N - rem)) s0 s1 := by
        have hm : (fun s => Reference.mode (u s) (N - rem)) =
            fun s => 2 * (u s * Reference.mode (u s) (N - (rem + 1))) -
              Reference.mode (u s) (N - 1 - (rem + 1)) := funext fun s => by
          have hk : N - rem = (N - 1 - (rem + 1)) + 2 := by omega
          have hk1 : (N - 1 - (rem + 1)) + 1 = N - (rem + 1) := by omega
          rw [hk, Reference.mode, hk1]; ring
        rw [hm]
        exact (((Jet2.Has.const (twoSN_eq ▸ Iv.Has.pt)).mul (hu.mul hCur)).sub hPrev)
      have hterm : (if h : N - (rem + 1) < N then (Jet2.const (cIv ⟨N - (rem + 1), h⟩)).mul tCur else jet2Zero).Has
          (fun s => c ⟨N - (rem + 1), hidx⟩ * Reference.mode (u s) (N - (rem + 1))) s0 s1 := by
        simp only [hidx, ↓reduceDIte]; exact (Jet2.Has.const (hc ⟨N - (rem + 1), hidx⟩)).mul hCur
      have hres := ih (by omega) tCur _ (acc.add _)
        (fun s => accF s + c ⟨N - (rem + 1), hidx⟩ * Reference.mode (u s) (N - (rem + 1)))
        (hPrev' ▸ hCur) hTnext (hacc.add hterm)
      have hsum_split : (fun s => accF s + ∑ j ∈ Finset.Ico (N - (rem + 1)) N,
            (if hj : j < N then c ⟨j, hj⟩ * Reference.mode (u s) j else 0)) =
          fun s => (accF s + c ⟨N - (rem + 1), hidx⟩ * Reference.mode (u s) (N - (rem + 1))) +
            ∑ j ∈ Finset.Ico (N - rem) N, (if hj : j < N then c ⟨j, hj⟩ * Reference.mode (u s) j else 0) :=
        funext fun s => by
          rw [Finset.sum_eq_sum_Ico_succ_bot hidx, hstep]; simp only [hidx, ↓reduceDIte]; ring
      exact hsum_split ▸ hres
  have hstart : (Jet2.const (cIv ⟨0, hN⟩)).Has (fun s => c ⟨0, hN⟩ * Reference.mode (u s) 0) s0 s1 := by
    simpa only [Reference.mode, mul_one] using Jet2.Has.const (hc ⟨0, hN⟩)
  have hmain := hgo (N - 1) (Nat.sub_lt hN zero_lt_one) (Jet2.const Iv.one) uJ
    (Jet2.const (cIv ⟨0, hN⟩)) (fun s => c ⟨0, hN⟩ * Reference.mode (u s) 0)
    (by have : N - 1 - (N - 1) = 0 := by omega
        simpa only [this, Reference.mode] using Jet2.Has.const Iv.Has.one)
    (by have : N - (N - 1) = 1 := by omega
        simpa only [this, Reference.mode] using hu)
    hstart
  have hsum_all : (fun s => ∑ k : Fin N, c k * Reference.mode (u s) k.val) =
      fun s => c ⟨0, hN⟩ * Reference.mode (u s) 0 +
        ∑ j ∈ Finset.Ico (N - (N - 1)) N, (if hj : j < N then c ⟨j, hj⟩ * Reference.mode (u s) j else 0) :=
    funext fun s => by
      have h1 : N - (N - 1) = 1 := by omega
      rw [h1]
      have hbij : ∑ k : Fin N, c k * Reference.mode (u s) k.val =
          ∑ j ∈ Finset.Ico 0 N, (if hj : j < N then c ⟨j, hj⟩ * Reference.mode (u s) j else 0) := by
        rw [Nat.Ico_zero_eq_range, ← Fin.sum_univ_eq_sum_range]
        refine Finset.sum_congr rfl fun k _ => by simp [k.isLt]
      rw [hbij, Finset.sum_eq_sum_Ico_succ_bot hN]; simp [hN]
  exact hsum_all ▸ hmain

noncomputable def evalPolySN : List (Bool × ℕ) → ℝ → ℝ
  | [], _ => 0
  | (sg, mg) :: rest, z => SN.toReal ⟨sg, mg⟩ + z * evalPolySN rest z

def polyEvalIv (cs : List (Bool × ℕ)) (x : Iv) : Iv :=
  cs.foldr (fun (sg, mg) acc => (Iv.pt ⟨sg, mg⟩).add (x.mul acc)) Iv.zero

def polyEvalJet2 (cs : List (Bool × ℕ)) (xJ : Jet2) : Jet2 :=
  cs.foldr (fun (sg, mg) acc => (Jet2.const (Iv.pt ⟨sg, mg⟩)).add (xJ.mul acc)) jet2Zero

theorem polyEvalIv_sound (cs : List (Bool × ℕ)) {xIv : Iv} {x : ℝ} (hx : xIv.Has x) :
    (polyEvalIv cs xIv).Has (evalPolySN cs x) := by
  induction cs with
  | nil => exact Iv.Has.zero
  | cons hd tl ih =>
    rcases hd with ⟨sg, mg⟩
    exact Iv.Has.pt.add (hx.mul ih)

theorem polyEvalJet2_sound (cs : List (Bool × ℕ)) {xJ : Jet2} {f : ℝ → ℝ} {a b : ℝ}
    (hx : xJ.Has f a b) :
    (polyEvalJet2 cs xJ).Has (fun s => evalPolySN cs (f s)) a b := by
  induction cs with
  | nil => exact Jet2.Has.const Iv.Has.zero
  | cons hd tl ih =>
    rcases hd with ⟨sg, mg⟩
    exact (Jet2.Has.const Iv.Has.pt).add (hx.mul ih)

/-! ### 3. Piece Parameters & Jet2 Quadrature Loops (`M_in` & `W_out`) -/

def loInE15 : Fin 6 → ℤ
  | ⟨0, _⟩ => 0
  | ⟨1, _⟩ => 3294624723518283
  | ⟨2, _⟩ => 9963610405449927
  | ⟨3, _⟩ => 16872317220805644
  | ⟨4, _⟩ => 24168841339096252
  | ⟨5, _⟩ => 31972137192235628

def hiInE15 : Fin 6 → ℤ
  | ⟨0, _⟩ => 3294624523518283
  | ⟨1, _⟩ => 9963610205449927
  | ⟨2, _⟩ => 16872317020805644
  | ⟨3, _⟩ => 24168841139096252
  | ⟨4, _⟩ => 31972057192235628
  | ⟨5, _⟩ => 40312000000000000

def loOutE15 : Fin 6 → ℤ
  | ⟨0, _⟩ => 0
  | ⟨1, _⟩ => 3294624523518283
  | ⟨2, _⟩ => 9963610205449927
  | ⟨3, _⟩ => 16872317020805644
  | ⟨4, _⟩ => 24168841139096252
  | ⟨5, _⟩ => 31972057192235628

def hiOutE15 : Fin 6 → ℤ
  | ⟨0, _⟩ => 3294624723518283
  | ⟨1, _⟩ => 9963610405449927
  | ⟨2, _⟩ => 16872317220805644
  | ⟨3, _⟩ => 24168841339096252
  | ⟨4, _⟩ => 31972137192235628
  | ⟨5, _⟩ => 40432000000000000

def lRefE15 : Fin 6 → ℤ
  | ⟨0, _⟩ => -3294624623518282
  | ⟨1, _⟩ => 3294624623518282
  | ⟨2, _⟩ => 9963610305449920
  | ⟨3, _⟩ => 16872317120805412
  | ⟨4, _⟩ => 24168841239031836
  | ⟨5, _⟩ => 31972096890738512

def rRefE15 : Fin 6 → ℤ
  | ⟨0, _⟩ => 3294624623518282
  | ⟨1, _⟩ => 9963610305449920
  | ⟨2, _⟩ => 16872317120805412
  | ⟨3, _⟩ => 24168841239031836
  | ⟨4, _⟩ => 31972096890738512
  | ⟨5, _⟩ => 40371663097874120

def nPanelsHalf : Fin 6 → ℕ
  | ⟨0, _⟩ => 16 | ⟨1, _⟩ => 32 | ⟨2, _⟩ => 64
  | ⟨3, _⟩ => 128 | ⟨4, _⟩ => 256 | ⟨5, _⟩ => 256

def negInv50Iv : Iv := ⟨SN.negOf ((S + 49) / 50), SN.negOf (S / 50)⟩
def eightIv : Iv := Iv.pt (SN.pos (8 * S))

theorem negInv50Iv_sound : negInv50Iv.Has (-(1 / 50 : ℝ)) := by
  have hS : (0 : ℝ) < S := S_pos
  unfold negInv50Iv Iv.Has
  simp only [SN.toReal_negOf]
  constructor <;> norm_num [S]

theorem eightIv_sound : eightIv.Has (8 : ℝ) := by
  unfold eightIv; simp only [Iv.Has, Iv.pt, SN.toReal_pos, S]; norm_num

def cZeroIv (bi : Fin 6) : Fin 16 → Iv := fun j =>
  if j.val = 0 then Iv.zero else intDiv15Iv (Trial.curves ⟨6 + bi.val, by omega⟩ j)

def mkSGrid (nh : ℕ) : List SN :=
  let step := S / nh
  (List.range nh).map (fun i => SN.negOf ((nh - i) * step)) ++
  (List.range (nh + 1)).map (fun i => SN.pos (i * step))

def isPosIv (I : Iv) : Bool :=
  !I.lo.neg && Nat.blt 0 I.lo.mag && !I.hi.neg && Nat.blt 0 I.hi.mag

def isExpOk (I : Iv) : Bool := I.hi.neg || Nat.blt 0 (expNegDn I.hi.mag)

def updateMoments (dy : ℕ) (d8m : Iv) (d8J : Jet2) :
    List Iv → Iv → Jet2 → List Iv
  | [], _, _ => []
  | a :: as, pm, pJ =>
    midAdd a pm pJ.d2 dy :: updateMoments dy d8m d8J as (pm.mul d8m) (pJ.mul d8J)

def runMinLoop (cZ : Fin 16 → Iv) (halfIv twoMid alpIv betIv : Iv) :
    List SN → Bool × List Iv → Bool × List Iv
  | s0 :: s1 :: rest, (ok, acc) =>
    let dy := (SN.sub s1 s0).mag
    let smIv := (Iv.add (Iv.pt s0) (Iv.pt s1)).divNat 2
    let sIv : Iv := ⟨s0, s1⟩
    let um := alpIv.add (betIv.mul smIv)
    let dm := chebEvalIv 16 cZ um
    let d8m := eightIv.mul dm
    let hsm := halfIv.mul smIv
    let wArgM := negInv50Iv.mul (hsm.mul (twoMid.add hsm))
    let wm := wArgM.exp
    let eArgM := (Iv.pt negHalfSN).mul dm.sq
    let wem := wm.mul eArgM.exp
    let sJ := Jet2.var sIv
    let uJ := (Jet2.const alpIv).add ((Jet2.const betIv).mul sJ)
    let dJ := chebEvalJet2 16 cZ uJ
    let d8J := (Jet2.const eightIv).mul dJ
    let hsJ := (Jet2.const halfIv).mul sJ
    let wArgJ := (Jet2.const negInv50Iv).mul (hsJ.mul ((Jet2.const twoMid).add hsJ))
    let wJ := wArgJ.exp
    let eArgJ := (Jet2.const (Iv.pt negHalfSN)).mul dJ.sq
    let weJ := wJ.mul eArgJ.exp
    let ok' := ok && isExpOk wArgM && isExpOk eArgM && isExpOk wArgJ.v && isExpOk eArgJ.v
    runMinLoop cZ halfIv twoMid alpIv betIv (s1 :: rest) (ok', updateMoments dy d8m d8J acc wem weJ)
  | _, st => st

def evalMinPiece (bi : Fin 6) : Bool × List Iv :=
  let loE := loInE15 bi; let hiE := hiInE15 bi
  let lR := lRefE15 bi; let rR := rRefE15 bi
  let midIv := (intDiv15Iv loE |>.add (intDiv15Iv hiE)).divNat 2
  let halfIv := (intDiv15Iv hiE |>.sub (intDiv15Iv loE)).divNat 2
  let twoMid := midIv.add midIv
  let denR := intDiv15Iv (rR - lR)
  let alpIv := (intDiv15Iv (loE + hiE - lR - rR)).divPos denR
  let betIv := (intDiv15Iv (hiE - loE)).divPos denR
  let (ok, acc) := runMinLoop (cZeroIv bi) halfIv twoMid alpIv betIv
    (mkSGrid (nPanelsHalf bi)) (isPosIv denR, List.replicate 20 Iv.zero)
  (ok, acc.map (halfIv.mul ·))

def runWoutLoop (cZ : Fin 16 → Iv) (kc : List (Bool × ℕ)) (halfIv twoMid alpIv betIv : Iv) :
    List SN → Bool × List Iv → Bool × List Iv
  | s0 :: s1 :: rest, (ok, acc) =>
    let dy := (SN.sub s1 s0).mag
    let smIv := (Iv.add (Iv.pt s0) (Iv.pt s1)).divNat 2
    let sIv : Iv := ⟨s0, s1⟩
    let um := alpIv.add (betIv.mul smIv)
    let dm := chebEvalIv 16 cZ um
    let d8m := eightIv.mul dm
    let km := polyEvalIv kc dm
    let hsm := halfIv.mul smIv
    let wArgM := negInv50Iv.mul (hsm.mul (twoMid.add hsm))
    let wm := wArgM.exp
    let eArgM := dm.sq.neg
    let wem := (wm.mul eArgM.exp).divPos km
    let sJ := Jet2.var sIv
    let uJ := (Jet2.const alpIv).add ((Jet2.const betIv).mul sJ)
    let dJ := chebEvalJet2 16 cZ uJ
    let d8J := (Jet2.const eightIv).mul dJ
    let kJ := polyEvalJet2 kc dJ
    let hsJ := (Jet2.const halfIv).mul sJ
    let wArgJ := (Jet2.const negInv50Iv).mul (hsJ.mul ((Jet2.const twoMid).add hsJ))
    let wJ := wArgJ.exp
    let eArgJ := dJ.sq.neg
    let weJ := (wJ.mul eArgJ.exp).divPos kJ
    let ok' := ok && isExpOk wArgM && isExpOk eArgM && isExpOk wArgJ.v && isExpOk eArgJ.v &&
               isPosIv km && isPosIv kJ.v && isPosIv kJ.v.sq
    runWoutLoop cZ kc halfIv twoMid alpIv betIv (s1 :: rest) (ok', updateMoments dy d8m d8J acc wem weJ)
  | _, st => st

def evalWoutPiece (bi : Fin 6) : Bool × List Iv :=
  let loE := loOutE15 bi; let hiE := hiOutE15 bi
  let lR := lRefE15 bi; let rR := rRefE15 bi
  let midIv := (intDiv15Iv loE |>.add (intDiv15Iv hiE)).divNat 2
  let halfIv := (intDiv15Iv hiE |>.sub (intDiv15Iv loE)).divNat 2
  let twoMid := midIv.add midIv
  let denR := intDiv15Iv (rR - lR)
  let alpIv := (intDiv15Iv (loE + hiE - lR - rR)).divPos denR
  let betIv := (intDiv15Iv (hiE - loE)).divPos denR
  let (ok, acc) := runWoutLoop (cZeroIv bi) (kLoSNData bi) halfIv twoMid alpIv betIv
    (mkSGrid (nPanelsHalf bi)) (isPosIv denR, List.replicate 27 Iv.zero)
  (ok, acc.map (halfIv.mul ·))

/-! ### 4. High-Precision (`2^128`) Enclosure Check of `evalMinPiece` / `evalWoutPiece` against `mInZ` / `wOutZ` -/

/-- Certified `2^128` `[lo, hi]` bounds on `sourcePDF(mid) * exp(sB / 1000)` using
`ScalarIntegrals.Fixed.Pi.constant` (`±1e-90`) and `ScalarIntegrals.Fixed.decay` (`±1e-134`). -/
def pdfMidScaled128 (loE hiE : ℤ) (sB : ℕ) : ℕ × ℕ :=
  let sumE := (loE + hiE).natAbs
  let num := sumE * sumE - 200 * sB * (10 ^ 27)
  let den := 200 * (10 ^ 30)
  let sc := ScalarIntegrals.Fixed.scale
  let dec := ScalarIntegrals.Fixed.decay num den
  let phiLo := ScalarIntegrals.Fixed.Pi.constant - 1
  let phiHi := ScalarIntegrals.Fixed.Pi.constant + 1
  let denom := 5 * (10 ^ 90) * sc
  let pDn := ((phiLo * (dec - 10 ^ 21)) <<< 128) / denom
  let pUp := (((phiHi * (dec + 10 ^ 21)) <<< 128) + denom - 1) / denom
  (pDn, pUp)

/-- Exact zero-intermediate-rounding check that `(I / 2^40) * ([pDn, pUp] / 2^128) / scaleDen ⊆ target / 2^64`.
Since `40 + 128 - 64 = 104`, `target / 2^64 ≤ (I / 2^40) * (p / 2^128) / scaleDen` iff
`target * (scaleDen <<< 104) ≤ I * p`! -/
def checkIvScaled128InSIv (I : Iv) (pDn pUp scaleDen : ℕ) (target : SIv) : Bool :=
  let d104 := scaleDen <<< 104
  let okLo : Bool :=
    if I.lo.neg then
      target.lo.isNeg && I.lo.mag * pUp ≤ target.lo.mag * d104
    else
      target.lo.isNeg || target.lo.mag * d104 ≤ I.lo.mag * pDn
  let okHi : Bool :=
    if I.hi.neg then
      !target.hi.isNeg || target.hi.mag * d104 ≤ I.hi.mag * pDn
    else
      !target.hi.isNeg && I.hi.mag * pUp ≤ target.hi.mag * d104
  okLo && okHi

private def checkListScaled128 (pDn pUp : ℕ) (useFact : Bool) :
    ℕ → ℕ → List Iv → List SIv → Bool
  | _, _, [], [] => true
  | m, p8, I :: Is, t :: ts =>
    let den := if useFact then p8 * m.factorial else p8
    checkIvScaled128InSIv I pDn pUp den t && checkListScaled128 pDn pUp useFact (m + 1) (p8 * 8) Is ts
  | _, _, _, _ => false

def checkPieceMoments (bi : Fin 6) : Bool :=
  let sB := sBand bi.val
  let (pInDn, pInUp) := pdfMidScaled128 (loInE15 bi) (hiInE15 bi) sB
  let (pOutDn, pOutUp) := pdfMidScaled128 (loOutE15 bi) (hiOutE15 bi) sB
  let (okIn, minIvs) := evalMinPiece bi
  let (okOut, woutIvs) := evalWoutPiece bi
  okIn && okOut &&
  checkListScaled128 pInDn pInUp true 0 1 minIvs (mInZ bi.val) &&
  checkListScaled128 pOutDn pOutUp false 0 1 woutIvs (wOutZ bi.val)

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.MomentsCore
