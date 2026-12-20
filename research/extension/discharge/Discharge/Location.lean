import Discharge.Steps
import Discharge.Guard
import Discharge.Screen
import Discharge.Alerts
import Discharge.Series
import AnchorSixth

/-! `LocationCells.crossing.location`: each column's debit beats its target.

For fixed `a, b, d` the loss is `(d−0.42)·r/(r + e^{dz+d²/2})`, where `r` is the
odds ratio `P(a,b)/P(b,∞)`. A Mills-ratio sandwich bounds `r` below by `ρ − 1`.
The checker splits `d ∈ (6.5, 9)` into intervals `[l/512, r/512]` and `z` into
cells of width 1/512. On each cell it has a fixed-point lower bound on the mass
and upper bounds on the exponential at both ends of the interval (the exponent
is convex in `d`). It sums the squared losses over the cells where the
indicator `1 ≤ −z·v` provably holds, with one lump for the far tail. It then
checks the target at the left end of the interval, where a vertex condition
puts the smallest margin. -/

namespace Witsenhausen.Anchor.Discharge.Loc

open MeasureTheory ProbabilityTheory Real Set Fix SideCheck Steps
open scoped ENNReal

/-! ### Checker -/

/-- k/512 at scale 2⁴⁰. -/
def nt (k : ℕ) : ℕ := Nat.mul k 2147483648

/-- ⌈0.42·2⁴⁰⌉. -/
def C42 : ℕ := 461794883666

/-- An upper bound on exp(−(l/512)(k/512) + (l/512)²/2). -/
def expAt (l k : ℕ) : ℕ :=
    if 2 * k ≤ l then nexpPosUp (Nat.mul (Nat.sub (l * l) (2 * l * k)) 2097152)
    else expNegUp (Nat.mul (Nat.sub (2 * l * k) (l * l)) 2097152)

def stepE (E F : ℕ) : ℕ := cdiv (Nat.mul E F) N1

/-- A lower bound on `r/(r + max(EL, ER))`. -/
def gOf (RL EL ER : ℕ) : ℕ := ndiv RL (Nat.add RL (max EL ER))

/-- The squared loss on a set of mass `w` past `k/512`, if the indicator holds. -/
def lgain (RL LM EL ER k w : ℕ) : ℕ :=
    if N1 ≤ nmul (nmul LM (gOf RL EL ER)) (nt k) then
        nmul (nmul (gOf RL EL ER) (gOf RL EL ER)) w else 0

def lrun (RL LM FL FR : ℕ) : ℕ → ℕ → ℕ → List ℕ → ℕ
    | _, _, _, [] => 0
    | k, EL, ER, w :: ws => Nat.add (lgain RL LM EL ER k w)
        (lrun RL LM FL FR (k + 1) (stepE EL FL) (stepE ER FR) ws)

def lsum : List ℕ → ℕ
    | [] => 0
    | w :: ws => Nat.add w (lsum ws)

theorem lgain_eq (RL LM EL ER k w : ℕ) : lgain RL LM EL ER k w =
        if N1 ≤ nmul (nmul LM (gOf RL EL ER)) (nt k) then
            nmul (nmul (gOf RL EL ER) (gOf RL EL ER)) w else 0 := rfl
theorem lrun_nil (RL LM FL FR k EL ER : ℕ) : lrun RL LM FL FR k EL ER [] = 0 := rfl
theorem lrun_cons (RL LM FL FR k EL ER w : ℕ) (ws : List ℕ) :
        lrun RL LM FL FR k EL ER (w :: ws) = lgain RL LM EL ER k w +
            lrun RL LM FL FR (k + 1) (stepE EL FL) (stepE ER FR) ws := rfl
theorem lsum_nil : lsum [] = 0 := rfl
theorem lsum_cons (w : ℕ) (ws : List ℕ) : lsum (w :: ws) = w + lsum ws := rfl

attribute [irreducible] lgain lrun lsum

/-- ⌊φ(0)·2⁴⁰⌋, below `0.3989422804014326`. -/
def PL0 : ℕ := 438641676112

/-- A lower bound on the mass of `(−(k+1)/512, −k/512]`. -/
def wcell (k : ℕ) : ℕ := Nat.div (nphi ⟨0, 0, 0, 0, 0, 0, PL0⟩ k) 512

def wOK : ℕ → List ℕ → Bool
    | _, [] => true
    | k, w :: ws => Nat.beq w (wcell k) && wOK (k + 1) ws

/-- `d ∈ [l/512, r/512]`; explicit cells `c … c+n−1`, then the lump to `z = −6`. -/
structure Span where
    l : ℕ
    r : ℕ
    c : ℕ
    n : ℕ

def spanA (W : List ℕ) (RL : ℕ) (s : Span) : ℕ :=
    Nat.add
        (lrun RL (Nat.sub (nt s.l) C42) (expNegUp (Nat.mul s.l 4194304))
            (expNegUp (Nat.mul s.r 4194304)) s.c (expAt s.l s.c) (expAt s.r s.c)
            ((W.drop (s.c - 512)).take s.n))
        (lgain RL (Nat.sub (nt s.l) C42) (expAt s.l (s.c + s.n)) (expAt s.r (s.c + s.n))
            (s.c + s.n) (lsum (W.drop (s.c + s.n - 512))))

theorem spanA_eq (W : List ℕ) (RL : ℕ) (s : Span) : spanA W RL s =
        lrun RL (Nat.sub (nt s.l) C42) (expNegUp (Nat.mul s.l 4194304))
            (expNegUp (Nat.mul s.r 4194304)) s.c (expAt s.l s.c) (expAt s.r s.c)
            ((W.drop (s.c - 512)).take s.n) +
        lgain RL (Nat.sub (nt s.l) C42) (expAt s.l (s.c + s.n)) (expAt s.r (s.c + s.n))
            (s.c + s.n) (lsum (W.drop (s.c + s.n - 512))) := rfl

attribute [irreducible] spanA

/-- The vertex condition and the target at `d = L`. -/
def spanTest (L LM HU A : ℕ) : Bool :=
    decide (84 * A * N1 + 8 * HU * N1 ≤ 200 * L * A + 8 * L * N1 ∧
        7310753976817037300970938831541895168 + 2 * HU * L * N1 <
            25 * LM * LM * A + L * L * N1)

def spanOK (W : List ℕ) (RL HU : ℕ) (s : Span) : Bool :=
    decide (512 ≤ s.c ∧ s.c + s.n ≤ 3072 ∧ s.l ≤ s.r ∧ C42 ≤ nt s.l) &&
        spanTest (nt s.l) (Nat.sub (nt s.l) C42) HU (spanA W RL s)

def lcover (W : List ℕ) (RL HU : ℕ) : ℕ → List Span → Bool
    | p, [] => decide (4608 ≤ p)
    | p, s :: ss => (Nat.beq s.l p && spanOK W RL HU s) && lcover W RL HU s.r ss

/-! ### Cells and weights -/

/-- The cell edge k/512. -/
noncomputable def tk (k : ℕ) : ℝ := (k : ℝ) / 512

theorem tk_mono {i j : ℕ} (h : i ≤ j) : tk i ≤ tk j := by
    unfold tk
    exact div_le_div_of_nonneg_right (by exact_mod_cast h) (by norm_num)

theorem tk_nonneg (k : ℕ) : 0 ≤ tk k := by unfold tk; positivity

theorem one_le_tk {k : ℕ} (h : 512 ≤ k) : 1 ≤ tk k := by
    unfold tk
    rw [le_div_iff₀ (by norm_num)]
    have : (512 : ℝ) ≤ k := by exact_mod_cast h
    linarith

theorem tk_le_six {k : ℕ} (h : k ≤ 3072) : tk k ≤ 6 := by
    unfold tk
    rw [div_le_iff₀ (by norm_num)]
    have : (k : ℝ) ≤ 3072 := by exact_mod_cast h
    linarith

theorem val_nt (k : ℕ) : val (nt k : ℤ) = tk k := by
    show val (((k * 2147483648 : ℕ)) : ℤ) = _
    unfold val tk
    push_cast
    ring

theorem cell_mass (k : ℕ) : phi (tk (k + 1)) / 512 ≤ Q (tk k) - Q (tk (k + 1)) := by
    have hle : tk k ≤ tk (k + 1) := tk_mono (Nat.le_succ k)
    rw [← integral_phi hle]
    have c : Continuous phi :=
        continuous_iff_continuousAt.2 fun x => (hasDerivAt_phi x).continuousAt
    have m := intervalIntegral.integral_mono_on (μ := volume) hle
        (f := fun _ => phi (tk (k + 1))) (g := phi)
        (continuous_const.intervalIntegrable _ _) (c.intervalIntegrable _ _)
        (fun x hx => phi_anti ((tk_nonneg k).trans hx.1) hx.2)
    rw [intervalIntegral.integral_const, smul_eq_mul] at m
    have e : tk (k + 1) - tk k = 1 / 512 := by unfold tk; push_cast; ring
    rw [e] at m
    linarith

theorem phi0_ge : val (PL0 : ℤ) ≤ phi 0 := by
    have h := phi_zero_gt16
    have e : val (PL0 : ℤ) ≤ 0.3989422804014326 := by unfold val PL0; norm_num
    linarith

theorem wcell_le (k : ℕ) : val (wcell k : ℤ) ≤ Q (tk k) - Q (tk (k + 1)) := by
    have n := nphi_le ⟨0, 0, 0, 0, 0, 0, PL0⟩ phi0_ge k
    have e : Lateral.Budget.Window.edge (k + 1) = tk (k + 1) := rfl
    rw [e] at n
    unfold wcell
    rw [show Nat.div (nphi ⟨0, 0, 0, 0, 0, 0, PL0⟩ k) 512 =
        nphi ⟨0, 0, 0, 0, 0, 0, PL0⟩ k / 512 from rfl, Int.natCast_div]
    refine (val_ediv_le _ (by norm_num)).trans ?_
    refine le_trans ?_ (cell_mass k)
    push_cast
    exact div_le_div_of_nonneg_right n (by norm_num)

/-- Each weight is below the mass of its cell. -/
def Wt : ℕ → List ℕ → Prop
    | _, [] => True
    | k, w :: ws => val (w : ℤ) ≤ Q (tk k) - Q (tk (k + 1)) ∧ Wt (k + 1) ws

theorem Wt_nil (k : ℕ) : Wt k [] = True := rfl
theorem Wt_cons (k w : ℕ) (ws : List ℕ) :
        Wt k (w :: ws) = (val (w : ℤ) ≤ Q (tk k) - Q (tk (k + 1)) ∧ Wt (k + 1) ws) := rfl

attribute [irreducible] Wt

theorem wOK_sound : ∀ (ws : List ℕ) (k : ℕ), wOK k ws = true → Wt k ws
    | [], _, _ => by rw [Wt_nil]; trivial
    | w :: ws, k, h => by
        simp only [wOK, Bool.and_eq_true] at h
        rw [Wt_cons]
        refine ⟨?_, wOK_sound ws (k + 1) h.2⟩
        rw [Nat.eq_of_beq_eq_true h.1]
        exact wcell_le k

theorem Wt_drop : ∀ (m : ℕ) (ws : List ℕ) (k : ℕ), Wt k ws → Wt (k + m) (ws.drop m)
    | 0, ws, k, h => by simpa using h
    | m + 1, [], k, _ => by rw [List.drop_nil, Wt_nil]; trivial
    | m + 1, w :: ws, k, h => by
        rw [Wt_cons] at h
        rw [List.drop_succ_cons, show k + (m + 1) = k + 1 + m by omega]
        exact Wt_drop m ws (k + 1) h.2

theorem Wt_take : ∀ (n : ℕ) (ws : List ℕ) (k : ℕ), Wt k ws → Wt k (ws.take n)
    | 0, ws, k, _ => by rw [List.take_zero, Wt_nil]; trivial
    | n + 1, [], k, _ => by rw [List.take_nil, Wt_nil]; trivial
    | n + 1, w :: ws, k, h => by
        rw [Wt_cons] at h
        rw [List.take_succ_cons, Wt_cons]
        exact ⟨h.1, Wt_take n ws (k + 1) h.2⟩

theorem lsum_le : ∀ (ws : List ℕ) (k : ℕ), Wt k ws →
        val (lsum ws : ℤ) ≤ Q (tk k) - Q (tk (k + ws.length))
    | [], k, _ => by simp [lsum_nil]
    | w :: ws, k, h => by
        rw [Wt_cons] at h
        have ih := lsum_le ws (k + 1) h.2
        rw [lsum_cons, Nat.cast_add, val_add,
            List.length_cons, show k + (ws.length + 1) = k + 1 + ws.length by omega]
        linarith [h.1]

/-! ### The loss on one cell -/

theorem shortfall_nonneg (a b d z : ℝ) : 0 ≤ Location.shortfall a b d z := by
    simp only [Location.shortfall]
    split_ifs <;> positivity

theorem loss_ge {a b d z G : ℝ} (hab : a < b) (hd : 0.42 < d)
        (hG : G * (source.real (Ioo a b) * phi (d + z) + survival b * phi z) ≤
            source.real (Ioo a b) * phi (d + z)) :
        (d - 0.42) * G ≤ Location.loss a b d z := by
    have m : 0 < source.real (Ioo a b) * phi (d + z) :=
        mul_pos (Witsenhausen.Anchor.source_Ioo hab) (phi_pos _)
    have n : 0 < survival b * phi z :=
        mul_pos (Witsenhausen.Anchor.survival_pos _) (phi_pos _)
    unfold Location.loss Location.odds
    rw [le_div_iff₀ (by linarith)]
    have := mul_le_mul_of_nonneg_left hG (by linarith : (0 : ℝ) ≤ d - 0.42)
    linarith

/-- The odds-ratio bound `r₀ ≤ P(a,b)/P(b,∞)` and `G·(r₀+E) ≤ r₀` give `G ≤ odds/(odds + …)`. -/
theorem g_bound {a b d z G r0 E : ℝ} (hr0 : 0 < r0)
        (hS : r0 * survival b ≤ source.real (Ioo a b)) (hG0 : 0 ≤ G) (hG : G * (r0 + E) ≤ r0)
        (hE : exp (d * z + d ^ 2 / 2) ≤ E) :
        G * (source.real (Ioo a b) * phi (d + z) + survival b * phi z) ≤
            source.real (Ioo a b) * phi (d + z) := by
    have hz : phi z = phi (d + z) * exp (d * z + d ^ 2 / 2) := by
        rw [phi_shift z (d + z)]; congr 2; ring
    rw [hz]
    have Sb := Witsenhausen.Anchor.survival_pos b
    have p := phi_pos (d + z)
    have Et := exp_pos (d * z + d ^ 2 / 2)
    have GE : 0 ≤ G * E := mul_nonneg hG0 (Et.le.trans hE)
    have G1 : G ≤ 1 := by nlinarith
    have a1 : G * exp (d * z + d ^ 2 / 2) ≤ r0 * (1 - G) := by
        nlinarith [mul_le_mul_of_nonneg_left hE hG0]
    have a2 : r0 * (1 - G) * survival b ≤ source.real (Ioo a b) * (1 - G) := by
        nlinarith [mul_le_mul_of_nonneg_right hS (sub_nonneg.2 G1)]
    have k1 : G * (survival b * exp (d * z + d ^ 2 / 2)) ≤ source.real (Ioo a b) * (1 - G) := by
        nlinarith [mul_le_mul_of_nonneg_right a1 Sb.le]
    have k2 : G * (source.real (Ioo a b) + survival b * exp (d * z + d ^ 2 / 2)) ≤
            source.real (Ioo a b) := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_right k2 p.le]

theorem shortfall_ge {a b d z G : ℝ} (hab : a < b) (hd : 0.42 < d) (hG0 : 0 ≤ G)
        (hG : G * (source.real (Ioo a b) * phi (d + z) + survival b * phi z) ≤
            source.real (Ioo a b) * phi (d + z))
        (hz : z ∈ Icc (-6 : ℝ) (-1)) (hind : 1 ≤ -z * ((d - 0.42) * G)) :
        ((d - 0.42) * G) ^ 2 ≤ Location.shortfall a b d z := by
    have l := loss_ge hab hd hG
    have hv : 1 ≤ -z * Location.loss a b d z :=
        hind.trans (mul_le_mul_of_nonneg_left l (by linarith [hz.2]))
    simp only [Location.shortfall]
    rw [if_pos ⟨hz, hv⟩]
    exact pow_le_pow_left₀ (mul_nonneg (by linarith) hG0) l 2

/-- The exponent `dz + d²/2` is convex in `d`: its maximum over `[L, R]` sits at an end. -/
theorem expo_le {L R d t z : ℝ} (hL : L ≤ d) (hR : d ≤ R) (hd : 0 ≤ d) (hz : z ≤ -t) :
        d * z + d ^ 2 / 2 ≤ max (-(L * t) + L ^ 2 / 2) (-(R * t) + R ^ 2 / 2) := by
    have h1 : d * z ≤ -(d * t) := by nlinarith
    rcases eq_or_lt_of_le (hL.trans hR) with e | e
    · have : d = L := le_antisymm (by rw [e]; exact hR) hL
      subst this
      exact le_max_of_le_left (by linarith)
    rcases le_total (-(L * t) + L ^ 2 / 2) (-(R * t) + R ^ 2 / 2) with c | c
    · have m : t ≤ (R + L) / 2 := by
          by_contra h
          push_neg at h
          nlinarith [mul_lt_mul_of_pos_left h (sub_pos.2 e)]
      refine le_max_of_le_right ?_
      nlinarith [mul_nonneg (sub_nonneg.2 hR) (by linarith : (0 : ℝ) ≤ (R + d) / 2 - t)]
    · have m : (R + L) / 2 ≤ t := by
          by_contra h
          push_neg at h
          nlinarith [mul_lt_mul_of_pos_left h (sub_pos.2 e)]
      refine le_max_of_le_left ?_
      nlinarith [mul_nonneg (sub_nonneg.2 hL) (by linarith : (0 : ℝ) ≤ t - (L + d) / 2)]

theorem exp_le_max {L R d t z EL ER : ℝ} (hL : L ≤ d) (hR : d ≤ R) (hd : 0 ≤ d) (hz : z ≤ -t)
        (hEL : exp (-(L * t) + L ^ 2 / 2) ≤ EL) (hER : exp (-(R * t) + R ^ 2 / 2) ≤ ER) :
        exp (d * z + d ^ 2 / 2) ≤ max EL ER := by
    refine (exp_le_exp.2 (expo_le hL hR hd hz)).trans ?_
    rw [exp_monotone.map_max]
    exact max_le_max hEL hER

/-- The hypotheses shared by one `d`-interval. -/
structure Ctx (a b d L R : ℝ) (RL LM : ℕ) : Prop where
    ab : a < b
    rl : 0 < RL
    S : val (RL : ℤ) * survival b ≤ source.real (Ioo a b)
    lm : val (LM : ℤ) ≤ d - 0.42
    big : 0.42 < d
    Ld : L ≤ d
    dR : d ≤ R

theorem lgain_net {a b d L R : ℝ} {RL LM : ℕ} (h : Ctx a b d L R RL LM) {EL ER k w : ℕ}
        {A : Set ℝ} (hA : MeasurableSet A) (hAz : ∀ z ∈ A, z ∈ Icc (-6 : ℝ) (-1) ∧ z ≤ -tk k)
        (hEL : exp (-(L * tk k) + L ^ 2 / 2) ≤ val (EL : ℤ))
        (hER : exp (-(R * tk k) + R ^ 2 / 2) ≤ val (ER : ℤ))
        (hw : val (w : ℤ) ≤ noise.real A) :
        Net (Location.shortfall a b d) A ((d - 0.42) ^ 2 * val (lgain RL LM EL ER k w : ℤ)) := by
    rw [lgain_eq]
    split_ifs with hi
    · set g := gOf RL EL ER
      have G0 : 0 ≤ val (g : ℤ) := val_nat_nonneg _
      have hr0 : 0 < val (RL : ℤ) := val_pos (by exact_mod_cast h.rl)
      have E0 : 0 < max (val (EL : ℤ)) (val (ER : ℤ)) :=
          lt_max_of_lt_left ((exp_pos _).trans_le hEL)
      have hpos : 0 < Nat.add RL (max EL ER) := Nat.add_pos_left h.rl _
      have hg := val_ndiv_le RL hpos
      have vd : val ((Nat.add RL (max EL ER) : ℕ) : ℤ) =
              val (RL : ℤ) + max (val (EL : ℤ)) (val (ER : ℤ)) := by
          rw [show Nat.add RL (max EL ER) = RL + max EL ER from rfl]
          push_cast
          rw [val_add, val_max]
      rw [vd] at hg
      have hG : val (g : ℤ) * (val (RL : ℤ) + max (val (EL : ℤ)) (val (ER : ℤ))) ≤
              val (RL : ℤ) := (le_div_iff₀ (by linarith)).1 hg
      have d0 : 0 ≤ d := by linarith [h.big]
      have hb : ∀ z ∈ A, val (g : ℤ) * (source.real (Ioo a b) * phi (d + z) +
              survival b * phi z) ≤ source.real (Ioo a b) * phi (d + z) := fun z hz =>
          g_bound hr0 h.S G0 hG (exp_le_max h.Ld h.dR d0 (hAz z hz).2 hEL hER)
      have LM0 := val_nat_nonneg LM
      have t0 := tk_nonneg k
      have i1 : 1 ≤ val (LM : ℤ) * val (g : ℤ) * tk k := by
          have v1 := val_nmul_le (nmul LM g) (nt k)
          have v2 := val_nmul_le LM g
          rw [val_nt] at v1
          have one : (1 : ℝ) ≤ val (nmul (nmul LM g) (nt k) : ℤ) := by
              rw [← val_N1]; exact val_le (by exact_mod_cast hi)
          nlinarith [mul_le_mul_of_nonneg_right v2 t0]
      have hind : ∀ z ∈ A, 1 ≤ -z * ((d - 0.42) * val (g : ℤ)) := fun z hz => by
          have zt := (hAz z hz).2
          have a1 : val (LM : ℤ) * val (g : ℤ) ≤ (d - 0.42) * val (g : ℤ) :=
              mul_le_mul_of_nonneg_right h.lm G0
          have a2 : 0 ≤ (d - 0.42) * val (g : ℤ) := mul_nonneg (by linarith [h.big]) G0
          have b1 := mul_le_mul_of_nonneg_right a1 t0
          have b2 := mul_le_mul_of_nonneg_left (by linarith : tk k ≤ -z) a2
          nlinarith
      have net := Net.pos hA (sq_nonneg ((d - 0.42) * val (g : ℤ)))
          (fun z hz => shortfall_ge h.ab h.big G0 (hb z hz) (hAz z hz).1 (hind z hz)) hw
      refine net.mono ?_
      have gg : val (nmul (nmul g g) w : ℤ) ≤ val (g : ℤ) * val (g : ℤ) * val (w : ℤ) :=
          (val_nmul_le _ _).trans
              (mul_le_mul_of_nonneg_right (val_nmul_le g g) (val_nat_nonneg w))
      calc (d - 0.42) ^ 2 * val (nmul (nmul g g) w : ℤ)
              ≤ (d - 0.42) ^ 2 * (val (g : ℤ) * val (g : ℤ) * val (w : ℤ)) :=
                mul_le_mul_of_nonneg_left gg (sq_nonneg _)
          _ = ((d - 0.42) * val (g : ℤ)) ^ 2 * val (w : ℤ) := by ring
    · refine (Net.pos (v := 0) (m := 0) hA le_rfl (fun z _ => shortfall_nonneg a b d z)
          measureReal_nonneg).mono ?_
      simp

/-! ### Runs of cells -/

theorem step_ok {L : ℝ} {k E F : ℕ} (hE : exp (-(L * tk k) + L ^ 2 / 2) ≤ val (E : ℤ))
        (hF : exp (-(L / 512)) ≤ val (F : ℤ)) :
        exp (-(L * tk (k + 1)) + L ^ 2 / 2) ≤ val (stepE E F : ℤ) := by
    have c := le_val_cdiv (Nat.mul E F)
    have v : val ((Nat.mul E F : ℕ) : ℤ) / 2 ^ 40 = val (E : ℤ) * val (F : ℤ) := by
        rw [show Nat.mul E F = E * F from rfl]; unfold val; push_cast; ring
    rw [v] at c
    refine le_trans ?_ (c.trans_eq rfl)
    rw [show -(L * tk (k + 1)) + L ^ 2 / 2 = (-(L * tk k) + L ^ 2 / 2) + -(L / 512) by
        unfold tk; push_cast; ring, exp_add]
    exact mul_le_mul hE hF (exp_pos _).le (val_nat_nonneg _)

theorem expAt_le (l k : ℕ) : exp (-(tk l * tk k) + tk l ^ 2 / 2) ≤ val (expAt l k : ℤ) := by
    unfold expAt
    split_ifs with c
    · have c' : 2 * l * k ≤ l * l := by
          calc 2 * l * k = l * (2 * k) := by ring
              _ ≤ l * l := Nat.mul_le_mul_left l c
      have e : val ((Nat.mul (Nat.sub (l * l) (2 * l * k)) 2097152 : ℕ) : ℤ) =
              -(tk l * tk k) + tk l ^ 2 / 2 := by
          rw [show Nat.mul (Nat.sub (l * l) (2 * l * k)) 2097152 =
              (l * l - 2 * l * k) * 2097152 from rfl]
          unfold val tk
          push_cast [Nat.cast_sub c']
          ring
      rw [← e]
      exact exp_le_nexpPosUp _
    · have c' : l * l ≤ 2 * l * k := by
          calc l * l ≤ l * (2 * k) := Nat.mul_le_mul_left l (by omega)
              _ = 2 * l * k := by ring
      have e : val ((Nat.mul (Nat.sub (2 * l * k) (l * l)) 2097152 : ℕ) : ℤ) =
              -(-(tk l * tk k) + tk l ^ 2 / 2) := by
          rw [show Nat.mul (Nat.sub (2 * l * k) (l * l)) 2097152 =
              (2 * l * k - l * l) * 2097152 from rfl]
          unfold val tk
          push_cast [Nat.cast_sub c']
          ring
      have := exp_le_expNegUp (Nat.mul (Nat.sub (2 * l * k) (l * l)) 2097152)
      rwa [e, neg_neg] at this

theorem fstep_le (l : ℕ) : exp (-(tk l / 512)) ≤ val (expNegUp (Nat.mul l 4194304) : ℤ) := by
    have := exp_le_expNegUp (Nat.mul l 4194304)
    have e : val ((Nat.mul l 4194304 : ℕ) : ℤ) = tk l / 512 := by
        rw [show Nat.mul l 4194304 = l * 4194304 from rfl]; unfold val tk; push_cast; ring
    rwa [e] at this

theorem lrun_net {a b d L R : ℝ} {RL LM FL FR : ℕ} (h : Ctx a b d L R RL LM)
        (hFL : exp (-(L / 512)) ≤ val (FL : ℤ)) (hFR : exp (-(R / 512)) ≤ val (FR : ℤ)) :
        ∀ (ws : List ℕ) (k EL ER : ℕ), Wt k ws → 512 ≤ k → k + ws.length ≤ 3072 →
            exp (-(L * tk k) + L ^ 2 / 2) ≤ val (EL : ℤ) →
            exp (-(R * tk k) + R ^ 2 / 2) ≤ val (ER : ℤ) →
            Net (Location.shortfall a b d) (Ioc (-tk (k + ws.length)) (-tk k))
                ((d - 0.42) ^ 2 * val (lrun RL LM FL FR k EL ER ws : ℤ))
    | [], k, EL, ER, _, _, _, _, _ => by
        have := Net.empty (f := Location.shortfall a b d)
        simpa [lrun_nil] using this
    | w :: ws, k, EL, ER, hW, hk, hlen, hEL, hER => by
        rw [Wt_cons] at hW
        simp only [List.length_cons] at hlen ⊢
        have ih := lrun_net h hFL hFR ws (k + 1) (stepE EL FL) (stepE ER FR) hW.2 (by omega)
            (by omega) (step_ok hEL hFL) (step_ok hER hFR)
        have m1 : tk k ≤ tk (k + 1) := tk_mono (by omega)
        have m2 : tk (k + 1) ≤ tk (k + 1 + ws.length) := tk_mono (by omega)
        have six := tk_le_six (show k + 1 ≤ 3072 by omega)
        have one := one_le_tk hk
        have cell := lgain_net h (A := Ioc (-tk (k + 1)) (-tk k)) (k := k) (w := w)
            measurableSet_Ioc
            (fun z hz => ⟨⟨by linarith [hz.1], by linarith [hz.2]⟩, hz.2⟩) hEL hER
            (hW.1.trans_eq (noise_Ioc_neg m1).symm)
        have u := ih.union cell
            (disjoint_left.mpr fun z h1 h2 => absurd h2.1 (not_lt.mpr h1.2)) measurableSet_Ioc
        rw [Ioc_union_Ioc_eq_Ioc (neg_le_neg m2) (neg_le_neg m1),
            show k + 1 + ws.length = k + (ws.length + 1) by omega] at u
        refine u.mono (le_of_eq ?_)
        rw [lrun_cons]
        push_cast
        rw [val_add]
        ring

theorem lump_net {a b d : ℝ} {l r RL LM m : ℕ} {W : List ℕ} (h : Ctx a b d (tk l) (tk r) RL LM)
        (hW : Wt 512 W) (hWl : W.length = 2560) (hm1 : 512 ≤ m) (hm2 : m ≤ 3072) :
        Net (Location.shortfall a b d) (Ioc (-6) (-tk m))
            ((d - 0.42) ^ 2 *
                val (lgain RL LM (expAt l m) (expAt r m) m (lsum (W.drop (m - 512))) : ℤ)) := by
    have hd := Wt_drop (m - 512) W 512 hW
    rw [show 512 + (m - 512) = m by omega] at hd
    have s := lsum_le _ _ hd
    rw [List.length_drop, hWl, show m + (2560 - (m - 512)) = 3072 by omega] at s
    have e6 : tk 3072 = 6 := by unfold tk; norm_num
    rw [e6] at s
    have m6 := tk_le_six hm2
    have one := one_le_tk hm1
    refine lgain_net h measurableSet_Ioc
        (fun z hz => ⟨⟨hz.1.le, by linarith [hz.2]⟩, hz.2⟩) (expAt_le l m) (expAt_le r m) ?_
    rw [noise_Ioc_neg m6]
    exact s

/-! ### Intervals and columns -/

theorem test_real {A L LM HU : ℕ} (h1 : 84 * A * N1 + 8 * HU * N1 ≤ 200 * L * A + 8 * L * N1)
        (h2 : 7310753976817037300970938831541895168 + 2 * HU * L * N1 <
            25 * LM * LM * A + L * L * N1) :
        84 * val (A : ℤ) + 8 * val (HU : ℤ) ≤ 200 * val (L : ℤ) * val (A : ℤ) + 8 * val (L : ℤ) ∧
        5.5 + 2 * val (HU : ℤ) * val (L : ℤ) <
            25 * val (LM : ℤ) ^ 2 * val (A : ℤ) + val (L : ℤ) ^ 2 := by
    have q1 : ((84 * A * N1 + 8 * HU * N1 : ℕ) : ℝ) ≤ ((200 * L * A + 8 * L * N1 : ℕ) : ℝ) := by
        exact_mod_cast h1
    have q2 : ((7310753976817037300970938831541895168 + 2 * HU * L * N1 : ℕ) : ℝ) <
            ((25 * LM * LM * A + L * L * N1 : ℕ) : ℝ) := by
        exact_mod_cast h2
    simp only [N1] at q1 q2
    push_cast at q1 q2
    unfold val
    push_cast
    constructor <;> linarith

theorem final_ineq {al ll ee mm hi d : ℝ} (hal : 0 ≤ al) (hm0 : 0 ≤ mm) (hm : mm ≤ ll - 0.42)
        (hd : ll ≤ d) (hhi : hi ≤ ee) (hl : 0 ≤ ll)
        (hv : 84 * al + 8 * ee ≤ 200 * ll * al + 8 * ll)
        (hp : 5.5 + 2 * ee * ll < 25 * mm ^ 2 * al + ll ^ 2) :
        0.22 + d * (2 * hi - d) / 25 < (d - 0.42) ^ 2 * al := by
    have m2 : mm ^ 2 ≤ (ll - 0.42) ^ 2 := pow_le_pow_left₀ hm0 hm 2
    have f0 : 0.22 + ll * (2 * hi - ll) / 25 < (ll - 0.42) ^ 2 * al := by
        nlinarith [mul_le_mul_of_nonneg_right m2 hal, mul_le_mul_of_nonneg_right hhi hl]
    have B : 0 ≤ 200 * ll * al - 84 * al + 8 * ll - 8 * hi := by nlinarith
    have D : 0 ≤ d - ll := by linarith
    nlinarith [mul_nonneg D B, mul_nonneg (mul_nonneg D D) hal, mul_nonneg D D]

theorem net_debit {a b d r : ℝ} {A : Set ℝ} (h : Net (Location.shortfall a b d) A r) :
        ENNReal.ofReal r ≤ Location.debit a b d := by
    obtain ⟨P, N, _, N0, hPN, hP, -⟩ := h
    exact (ENNReal.ofReal_le_ofReal (by linarith)).trans
        (hP.trans (setLIntegral_le_lintegral _ _))

theorem span_sound {a b d hi : ℝ} {W : List ℕ} {RL HU : ℕ} {s : Span} (hW : Wt 512 W)
        (hWl : W.length = 2560) (hab : a < b) (hRL : 0 < RL)
        (hS : val (RL : ℤ) * survival b ≤ source.real (Ioo a b)) (hHU : hi ≤ val (HU : ℤ))
        (hok : spanOK W RL HU s = true) (h1 : tk s.l ≤ d) (h2 : d ≤ tk s.r) :
        ∃ k : ℝ, 0 ≤ k ∧ ENNReal.ofReal k ≤ Location.debit a b d ∧
            0.22 + d * (2 * hi - d) / 25 < k := by
    unfold spanOK spanTest at hok
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hok
    obtain ⟨⟨hc, hcn, -, hC⟩, hv, hp⟩ := hok
    have vC : (0.42 : ℝ) < val (C42 : ℤ) := by unfold val C42; norm_num
    have vLM : val ((Nat.sub (nt s.l) C42 : ℕ) : ℤ) = tk s.l - val (C42 : ℤ) := by
        rw [show Nat.sub (nt s.l) C42 = nt s.l - C42 from rfl, Nat.cast_sub hC, val_sub, val_nt]
    have LM0 := val_nat_nonneg (Nat.sub (nt s.l) C42)
    have ctx : Ctx a b d (tk s.l) (tk s.r) RL (Nat.sub (nt s.l) C42) :=
        ⟨hab, hRL, hS, by rw [vLM]; linarith, by linarith, h1, h2⟩
    have wt : Wt s.c (W.drop (s.c - 512)) := by
        have := Wt_drop (s.c - 512) W 512 hW
        rwa [show 512 + (s.c - 512) = s.c by omega] at this
    have len : ((W.drop (s.c - 512)).take s.n).length = s.n := by
        simp only [List.length_take, List.length_drop, hWl]
        omega
    have run := lrun_net ctx (fstep_le s.l) (fstep_le s.r) ((W.drop (s.c - 512)).take s.n) s.c
        (expAt s.l s.c) (expAt s.r s.c) (Wt_take _ _ _ wt) hc (by rw [len]; exact hcn)
        (expAt_le _ _) (expAt_le _ _)
    rw [len] at run
    have lump := lump_net (m := s.c + s.n) ctx hW hWl (by omega) hcn
    have u := lump.union run
        (disjoint_left.mpr fun z h1 h2 => absurd h2.1 (not_lt.mpr h1.2)) measurableSet_Ioc
    have net := u.mono (r' := (d - 0.42) ^ 2 * val (spanA W RL s : ℤ)) (le_of_eq (by
        rw [spanA_eq]
        push_cast
        rw [val_add]
        ring))
    refine ⟨_, mul_nonneg (sq_nonneg _) (val_nat_nonneg _), net_debit net, ?_⟩
    obtain ⟨t1, t2⟩ := test_real hv hp
    rw [val_nt] at t1 t2
    exact final_ineq (val_nat_nonneg _) LM0 (by rw [vLM]; linarith) h1 hHU (tk_nonneg _) t1 t2

theorem lcover_sound {W : List ℕ} {RL HU : ℕ} : ∀ (ss : List Span) (p : ℕ),
        lcover W RL HU p ss = true → ∀ d : ℝ, tk p ≤ d → d < 9 →
            ∃ s : Span, spanOK W RL HU s = true ∧ tk s.l ≤ d ∧ d ≤ tk s.r
    | [], p, h, d, h1, h2 => by
        simp only [lcover, decide_eq_true_eq] at h
        have : (4608 : ℝ) ≤ p := by exact_mod_cast h
        have : (9 : ℝ) ≤ tk p := by unfold tk; rw [le_div_iff₀ (by norm_num)]; linarith
        linarith
    | s :: ss, p, h, d, h1, h2 => by
        simp only [lcover, Bool.and_eq_true] at h
        obtain ⟨⟨hl, hok⟩, hr⟩ := h
        by_cases hd : d ≤ tk s.r
        · exact ⟨s, hok, by rw [Nat.eq_of_beq_eq_true hl]; exact h1, hd⟩
        · exact lcover_sound ss s.r hr d (not_le.mp hd).le h2

theorem column_of {lo hi : ℝ} {W : List ℕ} {RL HU : ℕ} {ss : List Span} (hlo : 0 ≤ lo)
        (hS : ∀ a b : ℝ, a ∈ Icc (31.75 : ℝ) 32.25 → 53 / 16 + lo < b - a →
            val (RL : ℤ) * survival b ≤ source.real (Ioo a b))
        (hRL : 0 < RL) (hHU : hi ≤ val (HU : ℤ)) (hW : wOK 512 W = true)
        (hWl : W.length = 2560) (hc : lcover W RL HU 3328 ss = true) : Location.Column lo hi := by
    intro a b d ha hb hd
    have hab : a < b := by linarith [hb.1]
    obtain ⟨s, hok, h1, h2⟩ := lcover_sound ss 3328 hc d
        (by unfold tk; norm_num; linarith [hd.1]) hd.2
    exact span_sound (wOK_sound W 512 hW) hWl hab hRL (hS a b ha hb.1) hHU hok h1 h2

/-! ### The odds ratio -/

/-- Q(q) ≤ φ(q)(q²+2)/(q³+3q). -/
theorem mills_up3 {q : ℝ} (hq : 0 < q) : Q q ≤ phi q * ((q ^ 2 + 2) / (q ^ 3 + 3 * q)) := by
    have eN : ∀ x, pe [2, 0, 1] x = x ^ 2 + 2 := fun x => by simp only [pe]; ring
    have eD : ∀ x, pe [0, 3, 0, 1] x = x ^ 3 + 3 * x := fun x => by simp only [pe]; ring
    have h := Q_le_ratio (N := [2, 0, 1]) (D := [0, 3, 0, 1]) (c := 6) hq
        (fun x hx => by
            have := hq.trans_le hx
            rw [eD]; positivity)
        (fun x hx => by
            have := hq.trans_le hx
            rw [eN, eD]; constructor <;> nlinarith)
        (fun x => by simp only [pe, pd, padd]; ring) (by norm_num)
    rw [eN, eD] at h
    rwa [mul_div_assoc] at h

theorem ratio_piece {ρ pl pr δ EL p q : ℝ} (hpl : 1 ≤ pl) (hδ : 0 ≤ δ)
        (hEL : EL ≤ exp (δ * (2 * pl + δ) / 2)) (hρ : 0 ≤ ρ)
        (hnum : ρ * ((pl + δ) ^ 2 + 2) * (pr ^ 2 + 1) ≤ EL * pr * ((pl + δ) ^ 3 + 3 * (pl + δ)))
        (hp : pl ≤ p) (hpr : p ≤ pr) (hq : p + δ ≤ q) : ρ * Q q ≤ Q p := by
    have sp : 0 < p + δ := by linarith
    have s0p : 1 ≤ pl + δ := by linarith
    have h1 : Q q ≤ phi (p + δ) * (((p + δ) ^ 2 + 2) / ((p + δ) ^ 3 + 3 * (p + δ))) :=
        (Q_anti hq).trans (mills_up3 sp)
    have D0 : 0 < (pl + δ) ^ 3 + 3 * (pl + δ) := by
        nlinarith [pow_pos (by linarith : (0 : ℝ) < pl + δ) 3]
    have D1 : 0 < (p + δ) ^ 3 + 3 * (p + δ) := by nlinarith [pow_pos sp 3]
    have h2 : ((p + δ) ^ 2 + 2) / ((p + δ) ^ 3 + 3 * (p + δ)) ≤
            ((pl + δ) ^ 2 + 2) / ((pl + δ) ^ 3 + 3 * (pl + δ)) := by
        rw [div_le_div_iff₀ D1 D0]
        have K : 0 ≤ (p + δ) ^ 2 * (pl + δ) ^ 2 + 2 * (p + δ) ^ 2 - (p + δ) * (pl + δ) +
                2 * (pl + δ) ^ 2 + 6 := by
            nlinarith [sq_nonneg (p - pl), sq_nonneg (p + δ), sq_nonneg (pl + δ),
                mul_nonneg (sq_nonneg (p + δ)) (sq_nonneg (pl + δ))]
        nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ p - pl) K]
    have h3 : phi (p + δ) * EL ≤ phi p := by
        rw [phi_shift (p + δ) p]
        have : exp ((p ^ 2 - (p + δ) ^ 2) / 2) * EL ≤ 1 := by
            calc exp ((p ^ 2 - (p + δ) ^ 2) / 2) * EL
                    ≤ exp ((p ^ 2 - (p + δ) ^ 2) / 2) * exp (δ * (2 * pl + δ) / 2) :=
                      mul_le_mul_of_nonneg_left hEL (exp_pos _).le
                _ = exp ((p ^ 2 - (p + δ) ^ 2) / 2 + δ * (2 * pl + δ) / 2) := (exp_add _ _).symm
                _ ≤ exp 0 := exp_le_exp.2 (by nlinarith [mul_nonneg hδ (sub_nonneg.2 hp)])
                _ = 1 := exp_zero
        calc phi p * exp ((p ^ 2 - (p + δ) ^ 2) / 2) * EL
                = phi p * (exp ((p ^ 2 - (p + δ) ^ 2) / 2) * EL) := by ring
            _ ≤ phi p * 1 := mul_le_mul_of_nonneg_left this (phi_pos p).le
            _ = phi p := mul_one _
    have h4 : phi p * (pr / (pr ^ 2 + 1)) ≤ Q p := by
        refine le_trans ?_ (Q_ge_mills (hpl.trans hp))
        rw [mul_div_assoc]
        refine mul_le_mul_of_nonneg_left ?_ (phi_pos p).le
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have : 1 ≤ p * pr := by nlinarith
        nlinarith [mul_nonneg (sub_nonneg.2 hpr) (by linarith : (0 : ℝ) ≤ p * pr - 1)]
    have h5 : ρ * (((pl + δ) ^ 2 + 2) / ((pl + δ) ^ 3 + 3 * (pl + δ))) ≤
            EL * (pr / (pr ^ 2 + 1)) := by
        rw [← mul_div_assoc, ← mul_div_assoc, div_le_div_iff₀ D0 (by positivity)]
        linarith
    have ph := (phi_pos (p + δ)).le
    have m0 : 0 ≤ pr / (pr ^ 2 + 1) := div_nonneg (by linarith) (by positivity)
    calc ρ * Q q ≤ ρ * (phi (p + δ) * (((p + δ) ^ 2 + 2) / ((p + δ) ^ 3 + 3 * (p + δ)))) :=
            mul_le_mul_of_nonneg_left h1 hρ
        _ ≤ ρ * (phi (p + δ) * (((pl + δ) ^ 2 + 2) / ((pl + δ) ^ 3 + 3 * (pl + δ)))) :=
            mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h2 ph) hρ
        _ = phi (p + δ) * (ρ * (((pl + δ) ^ 2 + 2) / ((pl + δ) ^ 3 + 3 * (pl + δ)))) := by ring
        _ ≤ phi (p + δ) * (EL * (pr / (pr ^ 2 + 1))) := mul_le_mul_of_nonneg_left h5 ph
        _ = (phi (p + δ) * EL) * (pr / (pr ^ 2 + 1)) := by ring
        _ ≤ phi p * (pr / (pr ^ 2 + 1)) := mul_le_mul_of_nonneg_right h3 m0
        _ ≤ Q p := h4

theorem S_of {lo ρ : ℝ} {RL : ℕ} (hlo : 0 ≤ lo)
        (hr : ∀ p q : ℝ, p ∈ Icc (6.35 : ℝ) 6.45 → p + (53 / 16 + lo) / 5 ≤ q → ρ * Q q ≤ Q p)
        (hRL : val (RL : ℤ) ≤ ρ - 1) :
        ∀ a b : ℝ, a ∈ Icc (31.75 : ℝ) 32.25 → 53 / 16 + lo < b - a →
            val (RL : ℤ) * survival b ≤ source.real (Ioo a b) := by
    intro a b ha hb
    have hab : a < b := by linarith
    rw [Witsenhausen.Anchor.Discharge.survival_eq, Witsenhausen.Anchor.Discharge.source_Ioo hab]
    have := hr (a / 5) (b / 5) ⟨by linarith [ha.1], by linarith [ha.2]⟩ (by linarith)
    have hQ := Q_nonneg (b / 5)
    nlinarith [mul_le_mul_of_nonneg_right hRL hQ]

end Witsenhausen.Anchor.Discharge.Loc
