# Verified numerical premises of the global optimality proof

The theorem [`global_optimality`](Discharge.lean) has type
`GlobalSolution ∧ Enclosure`. It applies the analytic reduction
[`global_certificate`](../lean/AnchorStageH.lean) to a single compatible
choice of witnesses. Its type has no remaining hypotheses. The earlier
[inventory commentary](OBLIGATIONS.md) describes the state at `8b1af77`.

## Build and check

Use the pinned Lean 4.24.0 toolchain, Bash and Python 3. From the repository
root, choose a new Linux or WSL directory for the build. The setup script
symlinks the sources and keeps compiler output on the Linux filesystem.

```sh
bash research/extension/build/setup-wsl.sh
cd ~/wits-build
lake exe cache get
LEAN_NUM_THREADS=1 lake build +Discharge:olean
lake env lean -DwarningAsError=true discharge/Check.lean
python3 discharge/leaves.py
```

Keep the binary input files beside their Lean modules. They contain proposed
integers that Lean checks by kernel reduction. Use a fresh build directory
after replacing any binary input, since Lake does not track reads performed
by the custom elaborators. No external numerical search is needed.

The field checker validates all registered paths, records matches and audits
axioms. The individual theorem checks and the assembled global theorem serve
different purposes.

1. For each registered theorem, it resolves the premise path in
   `global_certificate_witnessed`. A `/∀` step retains the complete quantified
   context, including hypotheses unused by the selected field.
2. It also searches for theorems proving fields independent of earlier
   data. It indexes theorems by the head of their reducible weak head normal
   form, preserving environment order among candidates. A match still
   requires Lean's definitional equality check.
3. It checks the axiom dependencies of all loaded project declarations,
   including private and generated ones. When two modules define a shared
   theorem name, it also checks dependencies of any superseded proof.
   Only `propext`, `Classical.choice` and `Quot.sound` are allowed.
4. It writes `coverage.txt` only after validation. The separate application of
   `global_certificate` in `Discharge.lean` checks that the witnesses work
   together, including the values on which dependent fields rely.

The large generated proofs need substantial memory. Budget 16 GiB per
worker for matrix sites and Shape geometry. Some early moment calculations
exceeded 32 GiB per worker before subdivision. The final audit imports the
entire development. Allow space for file-backed pages and the compiled
artifacts. Limit parallel jobs to fit the memory available on each host.

## Coverage

The 367 entries in `coverage.txt` cover **all 584 premise leaves** in
`inventory.tsv`. The count includes each leaf once even when a theorem
covers an entire parent structure. The final audit checked 1,707,944
declarations in 27,783 imported project modules and 28 local
declarations. It found only the three standard axioms above.

| Premise | Leaves proved |
|---|---:|
| CenterCells | 61 / 61 |
| ExteriorCells | 220 / 220 |
| ShapeCells | 34 / 34 |
| ceilings | 7 / 7 |
| LocationCells | 78 / 78 |
| CalibrationCells | 108 / 108 |
| CoreCells | 30 / 30 |
| LateralCells | 9 / 9 |
| ValueCells | 37 / 37 |

## Main statements

All statements below are in `Witsenhausen.Anchor.Discharge`.

- [`global_optimality`](Discharge.lean) proves existence, uniqueness up to
  the specified null sets, an everywhere-odd representative and a strict
  value enclosure. [`Optimal`](../lean/Anchor.lean) quantifies over all Borel
  signal and receiver functions on the real line.
- `stationary_characterization` identifies the class exactly by the unique
  right-continuous stationary solution in the certified region.
- `optimal_value` retains a lower bound on movement in the discarded tails.
  The resulting interval has width 2.643777 × 10⁻³¹. `optimal_decimals`
  proves the thirty-place truncated and rounded decimals.
- `optimal_jumps` gives all discontinuities, quantitative bounds on the
  first seven positive jump locations, a lower bound on every jump size,
  and the [geometric spacing law](Discharge/Asymptotic.lean) for every
  nondecreasing optimal signal.

## What is proved

- **Stage C** ([`ShapeCert/Verified.lean`](Discharge/ShapeCert/Verified.lean)).
  The proof uses 7,062 independent trials. Reflection and exact pricing
  supply 892,162 entries at 27,427 ticks. All 384 cut blocks and 429 price
  blocks enter the same proof. At each of 49,090 cuts the inequalities
  at polygon vertices imply the required inequalities for the entire
  range of incident masses. Across six passes the income certificates
  cover 12,800,212 directed bands, sharing 7,012 geometric calculations.
  The resulting `ShapeCert.score` has the precise quantified type required
  by the ledger. The complete `shape_cells` supplies `stageC_verified`.
- **Stages A, B, D, E and G** (`Discharge.lean`). The theorems
  `stageA_verified`, `stageB_verified`, `stageD_verified`, `stageE_verified`
  and `stageG_verified` have no remaining numerical hypotheses. The location
  and calibration stages share `location_cells` and the same terminal prices.
- **Early calibration sheet** (`CalLinksEarly.lean`, `CalSheetNumericEarly.lean`).
  The pair estimates bound the debit, both averages and both deviations
  for every link. The 39 numeric records establish the price comparison,
  central bound and ties for the moving sheet. The combined proof closes
  all 78 location leaves.
- **Stage H** (`Discharge.lean`). The theorem `value_cells` assembles the
  two matrices, both prices, the coordinate bounds, seventh-jump exclusion
  and the feasible-cost witness. Applying `stageH` gives `stageH_verified`
  without numerical assumptions. Both theorems use only the three
  standard axioms listed above.
- **Stage F** (`CoreStepsCert/Verified.lean`, `Discharge.lean`). The
  theorems `core_cells` and `stageF_verified` hold without numerical
  hypotheses. The eight-term sweep uses its own intermediate boxes
  and prices in `CoreShrinkWitness.lean`. A common Gram estimate uses
  44,801 nonnegative sample points and reflection. The nonlinear
  calculation checks 2,456 observation intervals for each of the six
  distinct absolute passes and the secant. The bounds include both
  tails, the moving seams and the truncation error. The final comparison
  combines the independent scans and fixed costs, proves all twelve
  shrink steps and covers every positive secant parameter.
- **The first matrix** (`ValueFirstMatrix.lean`). Six moment proofs and
  82 blocks cover all 23,040 sites. For each accepted layout, one of
  16 phases bounds every column. The checked sums give 2,704 inequalities
  for the 13-by-13 Gram bound. Both sheets use the same proof to convert
  rescaled panel and cut estimates into a column.
- **Both center table recurrences** (`CenterStepsCert.lean`). The two
  directions hold for the same `CenterTableWitness.D`. The aggregate
  imports the checked gap, row and sum certificates.
- **The second price bounds** (`ValueSecondPrice.lean`). Ties, quadratic
  growth and steepness complete the second price conditions alongside
  the witness gradient, charge and slopes.
- **The second matrix** (`ValueSecondMatrix.lean`). All 43,776 observation
  sites have checked column bounds. The finite sums certify 21,600 Gram
  inequalities across all phase pairs. Both price and matrix proofs use
  the same second-sheet witnesses.
- **All 12 `Rounds` slope iterations** (`RoundsCells.lean`, generated by
  `gen_rounds.py`). These are six-step iterations of `nextSlope`, with
  rational certificates for each step. The tightest margin is 1.25e-6.
- **21 φ/exp/log comparisons at fixed points** (`Scalars.lean`,
  `Phi.lean`). Examples: kernel separations, Binary windows, the
  tail-induction constants and the excluded-loss bounds.
- **`GaussianCells.absolute`**: E|Z| = 2φ(0) = √(2/π) ≤ 0.8
  (`Gaussian.lean`). This is a genuine analytic premise, proved from the
  antiderivative of zφ(z).
- **`GaussianCells.truncated`**: for every a < b, the source law cut to
  (a, b) has second moment at most L²/12 about some c ∈ (a, b)
  (`Truncated.lean`). Take the exponential law ∝ e^(lx) with the same mass,
  with l chosen by the intermediate value theorem so that its mean c = −25l.
  Then log(f/g) is a parabola with vertex c, so ((x−c)² − D)(f − g) ≤ 0, and
  f's moment about c is at most g's. g's variance is at most L²/12 because
  2(cosh t − 1)(1 − t²/12) ≤ t², proved termwise against a geometric series.
- **26 premises on Gaussian probabilities** (`Tails.lean`, generated by
  `gen_tails.py`). They cover ShapeCells cuts and guard, LocationCells
  prices, CalibrationCells tail induction and strip masses, and ValueCells
  corners and negative prior. Two are very tight: `cuts.late` has relative
  slack 1.6e-4 and `prices.refined` has 1.1e-5. Both are proved.
- **All 7 existential `crest` premises** (`Crests.lean`, generated by
  `gen_crest.py`): `floor.short`, `floor.near`, the four level
  `local_rate`s and `enter.local_rate`. Each certificate is a rational k and a
  polynomial minorant of 1/(z²+k²−1) built from 2–5 squared Hermite nodes.
- **The four `Shape.Guard.sum` tests** (`Guards.lean`, generated by
  `gen_guard.py`). The shortfall increases along the 1024-cell grid, so a
  block of cells is worth its first shortfall times its mass Q(a) − Q(b)
  (`Guard.lean`). Ten shared blocks give sums ≥ 0.2217, 0.2227, 0.2274 and
  0.2405 against the threshold 0.22.
- **The three `Cloud.shell` tail integrals** (`Shell.lean`). Below 0 the
  shell is a constant times an even polynomial, so that part is exactly half
  a Gaussian moment; above 8 the integrand is at most e^(−y)/8.
- **`JumpTest` integral** `1/39 < ∫ bill` (`Jumps.lean`, generated by
  `gen_jump.py`). On 14 pieces, bill(h) ≥ φ(W)(1 − e^(6(W−3)))² h with a
  rational W ≥ w(q), integrated exactly. The certified value is 0.026331
  against 0.025641.
- **Both `chargeAt` integrals** `∫ chargeAt b ∂noise ≤ 1e-3` (`Charge.lean`).
  One majorant covers both charges: 1409 below −5; on [−5, 0) an exponential
  in z + 5 (from δ times the Gaussian); a small constant plus a multiple of
  |z| on [0, 7]; and the Gaussian moment (112z³⁶ + 8z³⁴)/49¹⁶ beyond 7. Its
  integral is at most 6.24e-4.
- **`ValueCells.excluded.prices.ceiling`** (`Ceilings.lean`, generated by
  `gen_ceiling.py`; true slack 1.8e-4, certified 1.06e-4). Bounding
  topRatio and the bias gives θ with inHigh ≤ σ(θ + 8.697z), so the price is
  at most a constant plus ∫₀⁷ φ·(u + 8.731σ(θ + 8.697z))². The integrand F
  increases and φ decreases, so on each of 32 pieces Chebyshev's inequality
  gives ∫φF ≤ A·(Q a − Q b) with A ≥ the mean of F, which is exact through
  softplus. The A's increase, so the sum telescopes into Q values at the
  31 interior points (`Ceiling.lean`).
- **All 11 `Screen` premises** (99 leaves). Each is assembled by
  `screen_of` from two halves:
  - *Guard half* (`Screens.lean`, generated by `gen_screen.py`). `width`,
    `start` and `gap` are linear in the hypotheses. `light`, `debit` and
    `heavy` are monotone in their free variables, so `screen_guard`
    (`Screen.lean`) needs one inequality at the worst corner for each. The
    tail ratio S(b)/(S(a)−S(b)) is bounded on 21 pieces of a. The tightest is
    `second`, with 1.7% room over the true ratio 0.2167, which takes 13 pieces.
  - *Payments half* (`Sides.lean`, `SideScreens.lean` generated by
    `gen_sides.py`). `screen_<name>` reduces it to two `SideOK` facts, one per
    side: E[sideScore] ≥ −loss for every t ≥ 1.9 and every x in a fixed
    interval, with D = max Dmin (G + max x 0) and fixed G, V, cut. The rest of
    both `SideBill`s is proved directly: limits, witnesses, the cut condition,
    the mean condition, the opposite debit, and the history debit.
  - *The 22 `SideOK` facts* (`SideProofs.lean`, `SideData.lean` and
    `SideCert/Part0..6.lean`, generated by `gen_sidecert.py`). Each is a
    certificate checked by `decide +kernel` against an integer checker
    (`SideCheck.lean`, fixed point 2⁻⁴⁰), with the checker proved sound
    (`SideSound.lean`). On t ∈ [1.9, 9] the certificate is a tree of t/x
    splits whose leaves are boxes. Per box, z is cut into four parts:
    - far below t, a quartic bound;
    - a debit chain on [t − SD, t);
    - a gain chain on [t, t + SG), with exact Gaussian masses from rational
      exp bounds;
    - z ≥ t + SG, which is nonnegative.
    The box passes if far + φ(t₀)·(debit − gain) ≤ loss. For t ≥ 9,
    `tailOK` bounds the far debit by exp(−tG/3) and the near debit
    (−f ≤ z²) by the moment E[r^(2j) Z^(2j+2)] with r ≥ 3/(2T). That is
    57,982 cells in all, about 6 kernel-minutes.
- **Tail-induction cells.**
  - `alert.early` (`Alerts.lean`): Mills' Q(x) ≤ φ(x)/x, then shift both
    φ's to φ(C). What remains is polynomial against e^((C+1.8)j−30.6) ≥
    1 + 5.1(j − 6).
  - `alert.middle`: the derivative of Q is −φ (by FTC). k·Q − φ decreases
    up to k = C + 1/C, and Mills' lower bound Q(C) ≥ φ(C)C/(1+C²) makes it
    ≥ 0 at C. So Q(C−w)e^(−kw) decreases in w.
  - `concentration.left/right` and `wide.exceptional` (`Afford.lean`, and
    `Affords.lean` generated by `gen_afford.py`): 72 pieces on a 1/4096
    grid, each a rational exp certificate. The lemmas `J_mono`, `J_anti`
    and `K_low` reduce `affordable` to the piece endpoints.
  - `probe.remote` (`Elementary.lean`).
- **Oscillator existentials** (`Incident.lean`, `Pairs.lean`, `Enter.lean`):
  - `incident.initial` (k = 2): crest 2 ≥ 0.3093, concavity of sin, and
    sin(3/4) = 2 sin(3/8) cos(3/8) ≥ 0.678.
  - `incident.backward` (k = 37/20): Taylor bounds cos x ≤ 1 − x²/2 + x⁴/24
    and sin x ≤ x − x³/6 + x⁵/120, from Mathlib's 1 − x²/2 ≤ cos x via three
    monotonicity steps. Then a Bernstein certificate for a degree-6
    polynomial; the minimum coefficient is 0.00343.
  - `pairs.radius`: either the offer is ≤ 0, or d > 0.77 and k = 2 pays.
  - `enter.radius` (k = 219/100): squaring removes √(0.96 − h).
  - `level.l.radius` for second/third/early/late (`Radius.lean`): the same
    squaring argument through one lemma `radius_of`, with k = 87/50 (second,
    capped by k(11/8 − D) ≤ π/2) or 37/20.
- **`middle.mass`** (`Middle.lean`): all four masses are Q values at a/5, b/5.
  Alternating Taylor bounds for e^{−y} give Q at 0.08, 0.5, 0.58, 1 and 1.425;
  two Q-monotone pieces, and 10Q(w) − 9Q(w + 0.425) antitone, do the rest.
- **`first.masses`** (`Masses.lean`, generated by `gen_masses.py`): both
  ratios reduce to Q at v = b/5 and u = a/5, using b − a > 5.05 and
  Q-monotonicity. Q is bounded by Laplace convergents for t ≥ 1 and by
  alternating Taylor series below 1, on 8 and 5 pieces.
- **`first.right/left/sharp.paid`** (`FirstPaid.lean`, `FirstSides.lean`
  generated by `gen_firstside.py`): `first_paid` assembles the `SideBill`
  the same way as the screens (a copy of `side_bill` that allows x ≥ xlo),
  and three new `SideOK` certificates (9188 cells) pay the score.
- **The four `linearMoments` premises** (`Linear.lean`, `LinearCells.lean`
  generated by `gen_linear.py`): `second/third.projection.sharp`,
  `third.projection.late`, and the fifth projection's moments (used twice).
  `moment_le_of` turns E[g] ≤ M into the sign of a primitive F of (g − M)·pdf.
  F(a) is a closed form in φ(a/5) and Q(a/5). It keeps its sign for every
  a ≥ l, because Q/φ decreases and t·Q/φ increases (Mills); so one check at
  a = l is enough. The tightest check (fifth) has 5e-9 room.
- **`second/third.projection.rough`** (`Rough.lean`, `RoughCells.lean`
  generated by `gen_rough.py`): `initialMoments`, the piecewise early bound
  over a 2-D range of (a, b). In y = x − a the integrand G(y) is fixed and
  changes sign once at some y₀. So b can be raised to its top (`trunc_le`). And
  pdf(a′ + y)/pdf(a + y) decreases in y, so I(a′) ≤ 0 follows from I(a) ≤ 0
  for a ≤ a′ (`shift_le`); no upper limit on a is needed. What is left is one
  closed form at a = minimum, split at the offset. The tightest (third, mean)
  has 0.6% room.
- **`first.toFirstProjection.coarse/fine`** (`Inner.lean`, `InnerCells.lean`
  generated by `gen_inner.py`): `InnerMoments` over `FirstRange`. Centered at
  c, each of the three moments is an integral of pdf(c + y)·G(y) over a window
  [a − c, b − c] whose ends lie in fixed ranges. The sign of G at each end says
  which way to move it (widen where G ≤ 0, cut where G ≥ 0), and `prop_up` /
  `prop_down` (the `shift_le` argument of `Rough.lean`, now for any sign
  pattern) move c to the end of its range. The square moment is first lowered
  to (2.7k)² and split at y = 0. Four closed forms remain; the tightest (fine,
  square) has 2.6e-4 room.
- **`CalibrationCells.ranks.fixed/final`** (`Series.lean`, `RankCells.lean`
  generated by `gen_ranks.py`): 19 corner cases, each a mass lower bound and
  two density tests at the box ends. The room is only about 1.5e-8 relative, so
  every bound is emulated exactly in the generator (`exp_bound`'s certificate,
  the φ(0) bracket) before Lean is written. Q below t = 2.5 comes from the series
  Φ(x) − ½ = φ(x)·Σ x^(2n+1)/(2n+1)!!, with φ(0) to sixteen digits from Mathlib's
  20-digit π (`phi_zero_lt16`); continued fractions handle larger t, where the
  depth needed at t ≈ 2 (37) was too slow for `ring`. Each case is stated with
  literal box ends and closes the `Fin` goals by definitional unfolding.
- **`CalibrationCells.final.ends` lower/upper** (`EndsTM` … `EndsFinal`): the
  risk of the outer final pair is within 1e-8 + 0.0175|θ| of 0.101118813. The
  fitted rule on the two bands is enclosed by exact integer Taylor models in the
  phase z (`EndsCalc`, sound by `EndsSound`/`EndsBand`/`EndsSeries`/`EndsCell`);
  the y-integral over [-7, 7] is 320 kernel-checked cells and the tails beyond
  ±7 cost 2·8.35²·Q(7). Data: `EndsDataBand`, `EndsDataY0-3`, `EndsData`, one
  `decide +kernel` declaration per cell. Memory: each data file peaks at about
  7.6 GB; build them one at a time.
- **`ValueCells.excluded.prices.floor`** (`Floor.lean`, `Floors.lean` generated
  by `gen_floor.py`): a lower bound on avg(inFloor u), uniform in u ∈ [0, 0.66].
  avg = a₊²·P(|z| ≤ 7) + ∫₀⁷ φ·(2a·y + y²) with y the floor. The floor's
  logistic is bounded below via the bottom ratio (a continued-fraction Q bound),
  and its mass is kept only on z − u ∈ [1, 6]. That interval is cut into 38
  pieces. On each piece the logistic-ratio bound and a slide of φ give
  closed-form exponential integrals. Seven u-intervals carry a factor
  (1 + (u₁ − u)(p + u₀)) for the dependence on u. The result is a quadratic
  in u, checked by `nlinarith`. The tightest interval, [0.29, 0.34], has
  2.7e-4 room.
- **`LateralCells.steps`** (`Steps.lean`, `StepCells.lean` generated by
  `gen_steps.py`): 34 windows, each a 1/512-grid Riemann sum of
  φ·(z − factor)·floor² against a target. A fixed-point checker bounds every
  term from below and runs under `decide +kernel`; its soundness is proved once.
  It works on `ℕ` only, because mixed-sign `ℤ` arithmetic is about 20× slower
  in the kernel. The odds change sign at the level, so the floor's exponential
  splits there. The tightest window (`middle`) has 4.5% room. All 34 check in
  about 35 s.
- **`first.reveal`** (`Reveals.lean`, generated by `gen_reveal.py`): 82
  pieces in m. The bound is monotone in v, and on each piece the exponent is
  a quadratic maximised at an endpoint. Worst piece 0.4320 against 0.435.
- **`concentration.slope.near`** (`HalfRate.lean`, generated by
  `gen_half.py`): halfRate ≥ −0.23 on z ∈ [0, 64] (true minimum −0.2182).
  Where the numerator is negative, z ∈ (1, 14); squaring and e^{z/4} ≥ its
  quadratic Taylor polynomial leave a polynomial, certified by Bernstein
  coefficients on three pieces.
- **`concentration.pair.both`** (`Both.lean`): `both` factors as
  φ(0)e^{−r²/4}(r·rate)²e^{−(w−r/2)²}; the w-integral is a half Gaussian and
  the rest a polynomial bound, giving 0.6154 ≥ 0.61.
- **`launch.mass`** (`Launch.lean`): survival T ≤ mass Y T by two Q bounds
  and monotonicity.
- **`ExteriorCells.rank.second.first`** (`RankMixed.lean`). Four displacement
  intervals cover [7/8, 15/8]. For each, a single mixed risk and velocity
  test bounds the unrestricted quadratic maximum. On each of 80 noise
  intervals, a tangent minorizes the exponential tilt. The resulting
  upper bound is convex in displacement and affine in noise at fixed
  action. Lean integrates the two interpolated endpoint bounds against
  a density majorant, accounts for both tails by likelihood ratios
  (total charge 0.001) and checks all four tests by integer arithmetic.
- **`ExteriorCells.rank.second.last`** (`RankBinary.lean`). A Gaussian test
  function in the binary integral gives a lower bound for price 7/2. After
  division by the squared displacement the comparison reduces to a convex
  function on [15/8, 21/8]. Lean verifies the second derivative and the two
  endpoint inequalities. This proof is independent of the replay grid.
- **Calibration geometry**:
  - The nominal intervals on both eleven-band boards share their edges,
    and the actual intervals share their cuts. Both outer edges and the two
    moving endpoints match the specified values (`BoardEnds.lean`).
  - `triples.profiles.base` and `triples.order` (`Triples.lean`), by
    evaluating the reference phase polynomials.
  - `family.w`, `family.cut` and `final.y` (`Edges.lean`): Chebyshev series
    with |T_j| ≤ 1 against coefficient sums.
  - ShapeCells `individual.tilt/var/bill` (`Elementary.lean`).
  - `triples.profiles.inside` (`Inside.lean`): each trial curve stays within
    Σ|c_j| of its constant term, with integer tail sums by `decide +kernel`.
  - `triples.profiles.moves` (`Moves.lean`, generated by `gen_moves.py`):
    coefficients and edges move as degree-5 polynomials in z = ±200θ with
    |z| ≤ 0.0336; Σ|aₘ|zᵐ bounds the motion and exact integer column sums
    give S + 0.1H ≤ change. The margins are about 0.5%.
  - ValueCells `coordinates.slope` (`Slope.lean`): curve 6 is a 16-mode
    polynomial in κ(x − l), and its slope lies in [0.02796, 0.02810].
- **`LocationCells.crossing.location`**, all three columns
  (`Location.lean`, `Locations.lean`, generated by `gen_location.py`). Each
  column bounds the odds ratio ρ by a Mills-ratio sandwich, bounds the loss
  pointwise, and uses convexity of the exponent in d. A fixed-point kernel
  checker then sums 2560 z-cells of width 1/512, with a lump tail, over 43
  spans per column. Each span ends with a vertex/target test at its left
  end.
- **`LateralCells.rows.one`** (`OneCells.lean`, emulated by `gen_one.py`):
  the seven one-band sums over 576 half-cells. Each cell's charge is
  monotone in a few atoms (speed, level, `exp(−7.24a)`), bracketed at scale
  2⁴⁰ and evaluated rounding up; the kernel sums the cells. After the
  1e-8 charge, absolute slack ranges from 0.0000712 to 0.00919 (rounded out).
- **`ShapeCells.convexity.mixture`** (`Mixture.lean`, `gen_mixture.py`): 37
  boxes in (d, t); per box, 832 z-cells of width 1/64 with the mixture
  polynomial, weight corner and Gaussian density sharing one fixed-point
  exponential, a nonnegative left tail and a z¹⁴⁴ moment on the right.
- **`LocationCells.kernel.cross`** (`Cross.lean`, `gen_cross.py`): witnesses
  depend on b only (T = 59/32, L, H = b ∓ 0.412, c − dy² tangent to the
  moment envelope at y² = 11/4). The sign test is exp 10 ≥ 22000 and the
  envelope integral is checked on 4 boxes in b.
- **38 small arithmetic fields** that `norm_num`/`linarith` close
  (`Auto.lean`, found automatically). Auto now looks inside conjunctions and
  through definitions.

## Tools built

| File | Contents |
|---|---|
| `Exp.lean` | The `exp_bound` tactic. It closes `L ≤ exp t`, `exp t ≤ U` and their strict forms for rational `t`. It uses Mathlib's ten-digit bounds on `e` and degree-12 Taylor bounds. Relative error is below 1e-8. |
| `Phi.lean` | φ comparisons reduced to a single exponential, and φ(0) = 1/√(2π) to nine digits. |
| `Tail.lean`, `Normal.lean` | Certified bounds on the normal tail `Q t = ∫_t^∞ φ` (see below). |
| `Crest.lean` | Gaussian moments E[Zⁿ] = (n−1)!!, and `crest_ge`: any polynomial p ≤ 1/(z²+k²−1) gives crest k ≥ (4(k²−1)E[p(Z)] − 2)/k². With A = k²−1 and W(u) = Π(u−sᵢ)², the minorant is p(z) = (W(−A) − W(z²))/(W(−A)(z²+A)). |
| `Sides.lean` | `screen_sides` (the payments half of any `Screen` from `SideOK` on both sides), `side_bill`, `tail_debit` ((G+u)φ(z+u) against φ(z+y) for all z, u past a corner), `debit_single`, `debit_split`, `shift_piece`. |
| `Screen.lean` | `screen_guard` (the Guard half of any `Screen` from corner facts), `ratio_piece`, `heavy_of`, `Q_anti`, and `screen_of`, which assembles a `Screen` from its Guard and payment halves. |
| `Ceiling.lean` | `cheb_piece` (∫_a^b wF ≤ A∫w for F increasing, w decreasing, mean of F ≤ A), softplus/logistic bounds from `exp`, and the θ reduction of the ceiling price. |
| `Fix.lean` | Fixed-point integers (`val a = a/2⁴⁰`) with directed rounding (`mulDn`/`mulUp`, `divDn`/`divUp`) and verified exp bounds `expDnN`/`expUpN`. |
| `SideCell.lean`, `SideMass.lean` | The pointwise cell bounds on sideScore, and the `Net` calculus: lower bounds on ∫ f split into positive and negative parts over unions of intervals. |
| `SideCheck.lean`, `SideSound.lean` | The `SideOK` certificate checker (boxes, split trees, tail past T) and its soundness theorem `sideOK_of_cert`. |
| `Auto.lean` | Walks every premise and proves the fields that elementary tactics close. Each proof is a kernel-checked theorem typed exactly as the field. |

### Tail bounds

- If x·N·D − (N′D − ND′) − D² is a constant c, then (−φN/D)′ = φ(1 + c/D²).
  Integrating gives Q t ≤ φ(t)N(t)/D(t) when c ≥ 0, and the reverse
  inequality when c ≤ 0.
- The convergents of Laplace's continued fraction have c = (−1)ⁿ⁺¹ n!. So
  odd convergents give upper bounds and even ones give lower bounds.
- Polynomials are coefficient lists. Their derivative is proved once, by
  induction.
- `source`, `noise`, `survival` and `Shape.mass` are all rewritten as
  values of Q.

## Notes on the numerical statements

- The `Rounds` final slopes match `anchor-scalars-01.txt`.
- The checker compares types by definitional equality.
  `CalibrationCells.fixed.mass` requires default transparency to expose
  two syntactically different presentations of the same numerals.
