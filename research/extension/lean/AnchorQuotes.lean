import AnchorShares

/-! The scalar Gaussian formulas at the fixed integer trial atoms. These
are the quantities to be enclosed by the trial quadrature. They contain
neither an unknown receiver nor an unknown displacement. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Weights

variable {ι : Type} [Fintype ι] [Nonempty ι] (m n : Weights ι)

def ordinate (a : ι → ℝ) (y : ℝ) :=
    (∑ i, m.w i*(a i*tilt (a i) y)) / ∑ i, m.w i*tilt (a i) y

def riskAt (a : ι → ℝ) (x : ℝ) :=
    ∫ z, (m.ordinate a (x+z)-x)^2 ∂noise

def slope (a : ι → ℝ) (x : ℝ) :=
    ∫ z, z*(m.ordinate a (x+z)-x)^2 - 2*(m.ordinate a (x+z)-x) ∂noise

def mmse (a : ι → ℝ) := ∑ i, m.w i*m.riskAt a (a i)

def quote (a e b f : ι → ℝ) (d : ℝ) :=
    let M := m.join n
    let u := Sum.elim a b
    let G (i : ι) := M.slope u (a i) - m.slope a (a i)/2
    let H (i : ι) := M.slope u (b i) - n.slope b (b i)/2
    let τ := ∑ i, m.w i*(0.125*m.center a i^2+e i*m.center a i+
        2*(m.center G i-0.25*m.center a i-e i)^2)
    let σ := ∑ i, n.w i*(0.125*n.center b i^2+f i*n.center b i+
        2*(n.center H i-0.25*n.center b i-f i)^2)
    M.mmse u - m.mmse a/2 - n.mmse b/2 - τ - σ +
        (∑ i, m.w i*G i)*(n.mean b-m.mean a-d)

theorem ordinate_eq (a : ι → ℝ) : m.ordinate a = (m.cloud a).predict := by
    ext y
    rw [ordinate,← first,← weight,mul_div_cancel_left₀ _ ((m.cloud a).weight_pos _).ne']

theorem slope_eq (a : ι → ℝ) : m.slope a = velocity (m.cloud a).predict := by
    ext x
    rw [velocity_integral (m.moderate _),slope,ordinate_eq]
    rfl

theorem mmse_eq (a : ι → ℝ) : m.mmse a = (m.cloud a).D := by
    rw [Cloud.D,area]
    simp only [mmse,riskAt,ordinate_eq,risk]

theorem quote_eq (a e b f : ι → ℝ) (d : ℝ) : m.quote n a e b f d = m.line n a e b f d := by
    simp only [quote,slope_eq,mmse_eq,merge]
    rfl

end Weights

namespace Shape

abbrev TrialIndex := Fin 7541 × Fin 19

structure Book (ι : Type) where
    knot : Fin 7541 → ℤ
    proper : ∀ i, 0 < knot i ∧ knot i < 2^24
    left : TrialIndex → ι → ℤ
    right : TrialIndex → ι → ℤ

namespace Book

variable {ι : Type} (B : Book ι)

def share (j : TrialIndex) := (B.knot j.1 : ℝ) / 2^24

def a (j : TrialIndex) (i : ι) := (B.left j i : ℝ) / 81920
def b (j : TrialIndex) (i : ι) := (B.right j i : ℝ) / 81920

theorem first_pos (j : TrialIndex) : 0 < B.share j := by
    have h := (B.proper j.1).1
    unfold share
    positivity

theorem second_pos (j : TrialIndex) : 0 < 1-B.share j := by
    have h : (B.knot j.1 : ℝ) < 2^24 := by exact_mod_cast (B.proper j.1).2
    rw [sub_pos,share,div_lt_iff₀ (by norm_num),one_mul]
    exact h

variable [Fintype ι] (m : Weights ι)

/-- Tests on the fixed 7541 × 19 trial rows, including reflected knots. -/
def Checked : Prop := ∀ j : TrialIndex, ∃ l r u v,
    Cloud.Rates (B.share j) (1-B.share j) l r u v ∧
    (∀ i, B.a j i ∈ Icc l r) ∧ ∀ i, B.b j i ∈ Icc u v

def value (j : TrialIndex) (e f : ι → ℝ) (d : ℝ) :=
    (m.scaleBy (B.first_pos j)).quote (m.scaleBy (B.second_pos j)) (B.a j) e (B.b j) f d

def ValidFor (j : TrialIndex) (l r u v : ℝ) :=
    Cloud.Rates (B.share j) (1-B.share j) l r u v

variable {B} [Nonempty ι] {l r u v : ℝ} {x y : ι → ℝ}

theorem Checked.line (c : Checked B) (k : KernelCells) (z : m.total = 1)
        (j : TrialIndex) (t : B.ValidFor j l r u v)
        (h : ∀ i, x i ∈ Icc l r) (w : ∀ i, y i ∈ Icc u v)
        (e f : ι → ℝ) {g : ℝ → ℝ} (q : Moderate g) :
        B.value m j e f (m.mean y-m.mean x) ≤
            B.share j * (m.gross x g - m.fee x e) +
            (1-B.share j) * (m.gross y g - m.fee y f) := by
    let M := m.scaleBy (B.first_pos j)
    let N := m.scaleBy (B.second_pos j)
    have T : M.total = B.share j := by unfold M; rw [m.total_scale,z,mul_one]
    have U : N.total = 1-B.share j := by unfold N; rw [m.total_scale,z,mul_one]
    obtain ⟨a,b,d,s,i,h₁,h₂⟩ := c j
    have t₁ : M.Pair N (B.a j) (B.b j) := ⟨a,b,d,s,by rw [T,U];exact i,h₁,h₂⟩
    have t₂ : M.Pair N x y := ⟨l,r,u,v,by rw [T,U];exact t,h,w⟩
    have p := (t₁.trial_line t₂ k e f).trans (m.gross_le x y _ _ q)
    unfold M N at p
    rw [Weights.fee_scale,Weights.fee_scale,Weights.mean_scale,Weights.mean_scale] at p
    rw [value,Weights.quote_eq]
    linarith only [p]

end Book
end Shape

end

end Witsenhausen.Anchor
