import AnchorHull

/-! The conditional budget, written on independent pairs. Signed terms
are integrated separately, including both copies of the receiver penalty. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

structure Accounts {Ω : Type} [MeasurableSpace Ω] (μ : Measure Ω) (f : Ω → ℝ)
        (v : ℝ) : Prop where
    int : Integrable f μ
    total : (∫ x, f x ∂μ) = v

namespace Accounts

variable {Ω : Type} [MeasurableSpace Ω] {μ : Measure Ω} {f g : Ω → ℝ} {v w : ℝ}

theorem compare (a : Accounts μ f v) (b : Accounts μ g w) (h : ∀ᵐ x ∂μ, f x ≤ g x) :
        v ≤ w := a.total ▸ b.total ▸ integral_mono_ae a.int b.int h

theorem add (a : Accounts μ f v) (b : Accounts μ g w) :
        Accounts μ (fun x => f x + g x) (v+w) :=
    ⟨a.int.add b.int, by rw [integral_add a.int b.int,a.total,b.total]⟩

theorem scale (a : Accounts μ f v) (c : ℝ) :
        Accounts μ (fun x => c*f x) (c*v) :=
    ⟨a.int.const_mul c, by rw [integral_const_mul,a.total]⟩

theorem known (i : Integrable f μ) : Accounts μ f (∫ x, f x ∂μ) := ⟨i,rfl⟩

theorem twice [IsProbabilityMeasure μ] (a : Accounts μ f v) :
        Accounts (μ.prod μ) (fun z => f z.1+f z.2) (2*v) := by
    refine ⟨(a.int.comp_fst _).add (a.int.comp_snd _),?_⟩
    rw [integral_add (a.int.comp_fst _) (a.int.comp_snd _),integral_fun_fst,
        integral_fun_snd,measureReal_univ_eq_one,one_smul,a.total,two_mul]

theorem copies [IsProbabilityMeasure μ] (i : MemLp f 2 μ) (k : MemLp g 2 μ) :
        Accounts (μ.prod μ) (fun z => (f z.1-f z.2)*(g z.1-g z.2)) (2*covariance f g μ) :=
    ⟨((i.comp_fst _).sub (i.comp_snd _)).integrable_mul
        ((k.comp_fst _).sub (k.comp_snd _)), Moments.copies i k⟩

end Accounts

namespace Excess

variable {s g : ℝ → ℝ} {T a b ξ : ℝ}

theorem squared (w : Facing s g) (T : ℝ) :
        Accounts ((law T).prod (law T)) (fun z => (s z.1-s z.2)^2) (2*stdev s T^2) := by
    have l := signal_lp w T
    rw [stdev_sq]
    exact ⟨((l.comp_fst _).sub (l.comp_snd _)).integrable_sq,Moments.copies_sq l⟩

namespace Current

variable (j : Current s g T a b ξ) {η cap : ℝ} {n : ℕ} {h : Hull n}
include j

theorem invest (k : Past.AtomCells) (d : Past.PenaltyCells)
        (e : h.Check η cap) (p : 0 ≤ η) (q : η < 0.04) :
        0.08*(center s T-ξ)^2+2*η*stdev s T^2 < cap := by
    have m := signal_lp j.facing T
    have l := (Accounts.copies (id_lp T) m).scale 0.08
    have t : Accounts (law T) (fun x => (s x-ξ)^2) (stdev s T^2+(center s T-ξ)^2) :=
        ⟨(Moments.center_lp m ξ).integrable_sq,by rw [stdev_sq,Moments.square m]; rfl⟩
    have r : Accounts (law T) (fun x => j.past.R g (s x)) j.L := ⟨j.residual_int k,rfl⟩
    have v := squared j.facing T
    obtain ⟨z,c⟩ := e.evaluate q j.start
    obtain ⟨i,bound⟩ := j.pair_bound k d
    have H := ((((l.add (v.scale η)).add (t.twice.scale 0.04)).add r.twice)).compare
        ((((Accounts.known z).add (v.scale 0.04)).add (Accounts.known i)).add
            (Accounts.known j.budget.1).twice) (by
                filter_upwards [both_above T] with z u
                dsimp only [id]
                have a := j.lower k (j.next u.1)
                have b := j.lower k (j.next u.2)
                have w := fixed_distance (s z.1-ξ) (s z.2-ξ)
                rw [sub_sub_sub_cancel_right] at w
                have g := e.cover p q (abs_nonneg (s z.1-s z.2)) |z.1-z.2|
                unfold debit Past.Q at g
                rw [sq_abs,logCost_abs] at g
                unfold Past.J at a b
                unfold Past.Q
                have o : (z.1-z.2)*(s z.1-s z.2) ≤ |z.1-z.2| * |s z.1-s z.2| :=
                    (le_abs_self _).trans_eq (abs_mul _ _)
                linarith only [o,a,b,w,g])
    have B := j.budget.2
    unfold delta at B
    linarith only [H,B,c,bound]

theorem preliminary (k : Past.AtomCells) (d : Past.PenaltyCells)
        {f : Hull 3582} {f' : Hull 3545} (l : f.Check 0 (0.08*0.173^2))
        (u : f'.Check 0.0175 (0.035*0.365^2)) :
        |center s T-ξ| < 0.173 ∧ stdev s T < 0.365 := by
    have a := j.invest k d l (by norm_num) (by norm_num)
    have b := j.invest k d u (by norm_num) (by norm_num)
    constructor
    · nlinarith only [a,sq_abs (center s T-ξ)]
    · nlinarith only [b,sq_nonneg (center s T-ξ)]

end Current
end Excess

end

end Witsenhausen.Anchor
