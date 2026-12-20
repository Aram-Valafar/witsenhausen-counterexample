import AnchorTerminalEnvelope

/-! At the artificial cutoff the next jump may still be ahead. Pay the
price on the intervening segment by movement and integrate the mean
debit on the actual Gaussian ray, including the linear term in x. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace TerminalGrid

open Cal

variable {C : Cell} {S : Samples} {R W : ℝ} {A : Cloud} {s g : ℝ → ℝ}

def gradient (R x : ℝ) := rate + if R = 32.5 then 2*(x-R)/25 else 0
def gamma (R : ℝ) := rate + if R = 32.5 then 2/R else 0

theorem gamma_bounds (R : ℝ) : gamma R ∈ Icc (0:ℝ) 2 := by
    unfold gamma rate
    split
    · subst R; norm_num
    norm_num

theorem gradient_le (R : ℝ) :
        Integrable (gradient R) (Excess.law R) ∧
        (∫ x, gradient R x ∂Excess.law R) ≤ gamma R := by
    by_cases h : R = 32.5
    · have t : Accounts (Excess.law R) (fun x => x-R) (Excess.mean R-R) := by
          have i := Excess.moderate R moderate_id
          exact ⟨i.sub (integrable_const _),by
              rw [integral_sub i (integrable_const _),integral_const,
                  measureReal_univ_eq_one,one_smul]; rfl⟩
      have j : Accounts (Excess.law R) (fun _ => rate) rate :=
          ⟨integrable_const _,by simp⟩
      have k := j.add (t.scale (2/25))
      have e : gradient R = fun x => rate+2/25*(x-R) := by
          ext x
          rw [gradient,if_pos h]
          ring
      rw [e,gamma,if_pos h,k.total]
      refine ⟨k.int,?_⟩
      have f := Excess.mean_le (show 0 < R by rw [h]; norm_num)
      rw [h] at f ⊢
      linarith only [f]
    rw [show gradient R = fun _ => rate by ext; simp [gradient,h]]
    simp [gamma,h]

structure Future (S : Samples) (C : Cell) (R : ℝ) : Prop where
    test : Tested S C
    start : C.y ≤ R
    extra : R = 32.5 → C.price R ≤ (R-mean-0.406)^2/25

theorem Future.before (h : Future S C R) (e : R = 32.5)
        {x u : ℝ} (v : R < x) (p : u ≤ A.center + 0.406) (g : ℝ → ℝ) :
        C.price x ≤ conditional g x u + gradient R x*|A.center-mean| := by
    have q := (C.decreasing v.le).trans (h.extra e)
    have b : 0 < R-mean-0.406 := by rw [e,mean]; norm_num
    have d := mul_le_mul_of_nonneg_left (show A.center-mean ≤ |A.center-mean| from le_abs_self _)
        (show 0 ≤ 2*(x-mean-0.406) by linarith)
    have l : 2*(R-mean-0.406)/25 ≤ rate := by rw [e,mean,rate]; norm_num
    rw [conditional,gradient,if_pos e]
    linarith only [q,d,mul_le_mul_of_nonneg_right l (abs_nonneg (A.center-mean)),
        sq_nonneg (x-u-(x-mean-0.406)),risk_nonneg g u,
        mul_le_mul_of_nonneg_left p (show 0 ≤ 2*(x-mean-0.406) by linarith),
        pow_le_pow_left₀ b.le (show R-mean-0.406 ≤ x-mean-0.406 by linarith) 2]

def nominal (C : Cell) (R : ℝ) := ∫ x in Ioi R, C.price x ∂source

theorem Future.integrate (h : Future S C R) (a : Table S)
        {l r : ℝ} (f : A.Within l r) (b : r-l ≤ 0.362)
        (w : W ≤ stop) (m : Facing s g)
        (y : A.mass = survival W-survival R)
        (v : ∀ᵐ x ∂Excess.law R, (R = 32.5 ∧ s x ≤ A.center+0.406) ∨
            43/8 ≤ s x-A.center) :
        nominal C R ≤ fringe s g R A + survival R *
            (C.change*displacement W + gamma R * |A.center-mean|) := by
    let d := A.high g/survival R + C.change*displacement W
    have u : 0 < survival R := source_Ioi _
    have i : Accounts (Excess.law R) (fun _ => d) d := ⟨integrable_const _,by simp⟩
    obtain ⟨k,t⟩ := gradient_le R
    have n := ((Accounts.known (m.envelope_int R)).add i).add
        ((Accounts.known k).scale |A.center-mean|)
    have g₀ : 0 ≤ d := add_nonneg (div_nonneg (f.high_nn m.moderate) u.le)
        (mul_nonneg h.test.nn (le_max_right _ _))
    have j := (Accounts.known (C.integrable R)).compare n (by
        filter_upwards [Excess.above R,v] with x z o
        rcases o with ⟨e,p⟩|p
        · have q := h.before e z p g
          unfold envelope
          linarith only [g₀,q]
        have q := h.test.point a f b p w h.start m.moderate y x
        have e : rate ≤ gradient R x := by
            unfold gradient
            split
            · linarith
            linarith
        unfold d envelope
        linarith only [q,mul_le_mul_of_nonneg_right e (abs_nonneg (A.center-mean))])
    rw [nominal,fringe,rayCost,← Excess.physical,← Excess.physical]
    unfold d at j
    linarith only [mul_le_mul_of_nonneg_left j u.le,mul_div_cancel₀ (A.high g) u.ne',
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right t
            (abs_nonneg (A.center-mean))) u.le]

end TerminalGrid

end

end Witsenhausen.Anchor
