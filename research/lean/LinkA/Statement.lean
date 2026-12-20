import Mathlib.Probability.Distributions.Gaussian.Real

open MeasureTheory ProbabilityTheory
open scoped ENNReal

namespace Witsenhausen

/-- Nonnegative extended integrals cover every Borel policy, including infinite-cost ones. -/
noncomputable def gaussianCost (s g : ℝ → ℝ) : ℝ≥0∞ :=
  ∫⁻ x, ∫⁻ z, ENNReal.ofReal
    ((s x - x)^2 / 25 + (g (s x + z) - s x)^2)
    ∂gaussianReal 0 1 ∂gaussianReal 0 25

def transferred (gain : ℕ) : ℚ :=
  160 * (56221 * 999902276 - 65536 * (gain : ℚ)) / 10^16 - 1 / 6553600

/-- Target conclusion of Link A, parameterized by the two replayed gain bounds.
The assertion is universal in the physical policies. This definition is a
statement; a proof must discharge it using the per-cell certificate interface. -/
def GaussianConnectorConclusion (g₀ g₁ : ℕ) : Prop :=
  ∀ s g : ℝ → ℝ, Measurable s → Measurable g →
    ENNReal.ofReal (((transferred g₀ + transferred g₁) / 2 : ℚ) : ℝ) ≤ gaussianCost s g

end Witsenhausen
