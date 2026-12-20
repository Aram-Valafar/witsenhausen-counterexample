# Global Optimality in Witsenhausen's Counterexample at the Canonical Benchmark

**Uniqueness, jump geometry and a certified value to 30 decimal places**

[Preprint](../papers/global-optimality/global-optimality.pdf) ·
[LaTeX source](../papers/global-optimality/global-optimality.tex) ·
[Main Lean theorems](discharge/Discharge.lean) ·
[Proof and build instructions](discharge/STATUS.md)

## Abstract

Introduced by Witsenhausen in 1968, the two-stage scalar
linear--quadratic--Gaussian problem with a nonclassical information pattern
has stood for nearly six decades as one of the most celebrated open problems
in stochastic control, decentralized team decision theory, and information
theory. Despite its elementary statement, Witsenhausen's counterexample
exposed the limits of the classical separation principle by showing that
nonlinear signaling can strictly outperform every linear control law.
Papadimitriou and Tsitsiklis proved a discrete analogue NP-complete.
Fifty-eight years of research spanning optimal control, information theory,
optimal transport, variational quantization, and neural and numerical
optimization have yielded constructions of optimal policies but left
uniqueness open at the canonical Gaussian benchmark ($k=1/5$, source
variance $25$, noise variance $1$).

We prove global optimality, uniqueness, odd symmetry, and a 30-digit
value enclosure at this benchmark over all Borel policies. An everywhere-odd
optimal pair $(s_*,g_*)$ exists and is unique up to null sets.
Every nondecreasing representative of $s_*$ is strictly increasing,
with jumps precisely at $\pm T_n$, where $T_n\sim C\rho^n$ and
$\rho\approx1.07729339$. Each jump exceeds $6.3\%$ of the absolute
input. An enclosure of width $2.643777\times10^{-31}$ gives the
rounded minimum $0.166922310095540647682618268096$.
We bound the possible jump patterns and prove a contraction coupling
the center to both infinite tails. Lean 4 verifies the main theorems end to
end, including all numerical certificates, using only the three standard axioms.
