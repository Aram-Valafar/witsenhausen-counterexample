import Discharge.EndsSeries
import Mathlib.Analysis.Real.Pi.Bounds

/-! Soundness of one `w`-cell and of the total: `total Bd` encloses
`∫_{-7}^{7} ĝ(w)² φ(w) dw` as a function of the phase. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor Real MeasureTheory

/-- `∫ E α^j e^{ωα}` over a band. -/
noncomputable def SX (E al : ℝ → ℝ → ℝ) (j : ℕ) (ω z : ℝ) : ℝ :=
    ∫ u in (-1 : ℝ)..1, E z u * al z u ^ j * exp (ω * al z u)

theorem SX_cont {E al : ℝ → ℝ → ℝ} {z : ℝ} (hc : Continuous (al z) ∧ Continuous (E z)) (j : ℕ) :
        Continuous fun ω => SX E al j ω z := by
    unfold SX
    apply intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    exact ((hc.2.comp continuous_snd).mul ((hc.1.comp continuous_snd).pow j)).mul
        (continuous_exp.comp (continuous_fst.mul (hc.1.comp continuous_snd)))

/-- The fitted rule, shifted by the outer value: the true quantity of a cell. -/
noncomputable def gtR (EA aA EB aB : ℝ → ℝ → ℝ) (κ w z : ℝ) : ℝ :=
    (SX EA aA 1 (w - F cA) z + F cA * SX EA aA 0 (w - F cA) z +
        exp (κ + F lamI * w) * (SX EB aB 1 (w - F cB) z + F cB * SX EB aB 0 (w - F cB) z)) /
    (SX EA aA 0 (w - F cA) z + exp (κ + F lamI * w) * SX EB aB 0 (w - F cB) z)

structure Good (Bd : Bands) (EA aA EB aB : ℝ → ℝ → ℝ) (κ : ℝ) : Prop where
    nA : LHas Bd.nA (fun n z => if n < 25 then ∫ u in (-1 : ℝ)..1, EA z u * aA z u ^ n else 0)
    nB : LHas Bd.nB (fun n z => if n < 25 then ∫ u in (-1 : ℝ)..1, EB z u * aB z u ^ n else 0)
    alA : ∀ z, |z| ≤ G Z0 → ∀ u, |u| ≤ 1 → |aA z u| ≤ G Bd.aA
    alB : ∀ z, |z| ≤ G Z0 → ∀ u, |u| ≤ 1 → |aB z u| ≤ G Bd.aB
    absA : ∀ z, |z| ≤ G Z0 → ∫ u in (-1 : ℝ)..1, |EA z u| = |∫ u in (-1 : ℝ)..1, EA z u|
    absB : ∀ z, |z| ≤ G Z0 → ∫ u in (-1 : ℝ)..1, |EB z u| = |∫ u in (-1 : ℝ)..1, EB z u|
    cA' : ∀ z, Continuous (aA z) ∧ Continuous (EA z)
    cB' : ∀ z, Continuous (aB z) ∧ Continuous (EB z)
    k1 : F Bd.kLo ≤ κ
    k2 : κ ≤ F Bd.kHi
    pos : ∀ z, |z| ≤ G Z0 → ∀ ω, 0 < SX EA aA 0 ω z ∧ 0 < SX EB aB 0 ω z

def cellD (s : ℕ) : Dom := ⟨Bn / 2 ^ s, Z0, 8⟩

def gT (Bd : Bands) (s : ℕ) (wc : ℤ) : TM :=
    let d := cellD s
    let sA0 := series d s Bd.nA Bd.aA (wc - cA) 0
    let sA1 := series d s Bd.nA Bd.aA (wc - cA) 1
    let sB0 := series d s Bd.nB Bd.aB (wc - cB) 0
    let sB1 := series d s Bd.nB Bd.aB (wc - cB) 1
    let lw := lamI * wc / Bn
    let lo := Bd.kLo + lw
    let hi := Bd.kHi + lw + 1
    if hi ≤ 0 then
        let R := mul d (expT d 16 ⟨[(0, 0), (lamI, 0)], 0, 0, true⟩) (ivc (expLo lo) (expHi hi))
        let num := add sA1 (mul d R (add (mul d sB0 (cst lamI 0)) sB1))
        let den := add sA0 (mul d R sB0)
        addc (mul d num (invT d 24 den)) cA
    else
        let R := mul d (expT d 16 ⟨[(0, 0), (-lamI, 0)], 0, 0, true⟩) (ivc (expLo (-hi)) (expHi (-lo)))
        let num := add sB1 (mul d R (add (mul d sA0 (cst (-lamI) 0)) sA1))
        let den := add sB0 (mul d R sA0)
        addc (mul d num (invT d 24 den)) cB

def phT (s : ℕ) (wc : ℤ) : TM :=
    expT (cellD s) 16 (add (cst (-(wc * wc) / (2 * Bn)) 1)
        ⟨[(0, 0), (-wc, 0), (-(Bn / 2 : ℕ), 0)], 0, 0, true⟩)

theorem cell_eq (Bd : Bands) (s : ℕ) (wc : ℤ) : cell Bd s wc = intT s (mul (cellD s)
        (mul (cellD s) (mul (cellD s) (gT Bd s wc) (gT Bd s wc)) (phT s wc))
        (ivc 7359186146747302452 7359186146747302453)) := rfl

theorem has_lin (d : Dom) (a : ℤ) :
        (⟨[(0, 0), (a, 0)], 0, 0, true⟩ : TM).Has d (fun v _ => F a * v) := by
    intro _ v t _
    simp only [eval, aff, F_zero, zero_mul, add_zero, mul_zero, zero_add, G, Nat.cast_zero,
        zero_div]
    rw [show F a * v - v * F a = 0 by ring, abs_zero]

theorem has_quad (d : Dom) (a b : ℤ) :
        (⟨[(0, 0), (a, 0), (b, 0)], 0, 0, true⟩ : TM).Has d (fun v _ => F a * v + F b * v ^ 2) := by
    intro _ v t _
    simp only [eval, aff, F_zero, zero_mul, add_zero, mul_zero, zero_add, G, Nat.cast_zero, zero_div]
    have : F a * v + F b * v ^ 2 - v * (F a + v * F b) = 0 := by ring
    rw [this, abs_zero]

theorem has_expLin (d : Dom) (a : ℤ) {c : ℝ} {lo hi : ℤ} (h1 : F lo ≤ c) (h2 : c ≤ F hi) :
        (mul d (expT d 16 ⟨[(0, 0), (a, 0)], 0, 0, true⟩) (ivc (expLo lo) (expHi hi))).Has d
            (fun v _ => exp (F a * v + c)) := by
    have h := has_mul (has_expT (K := 16) (has_lin d a))
        (has_ivc d (x := exp c) ((exp_mem lo).1.trans (exp_le_exp.mpr h1))
            ((exp_le_exp.mpr h2).trans (exp_mem hi).2))
    exact has_congr h fun v z _ => by simp only [← exp_add]

theorem F_one : F 1 = G 1 := by simp [F, G]

theorem F_ediv_int (A : ℤ) {D : ℤ} (hD : 0 < D) :
        |(A : ℝ) / (D * Bn) - F (A / D)| ≤ G 1 := by
    have h1 := Int.ediv_mul_le A hD.ne'
    have h2 := Int.lt_ediv_add_one_mul_self A hD
    have hB := Bn_pos
    have hDr : (0 : ℝ) < D := by exact_mod_cast hD
    set q := A / D
    have k1 : (q : ℝ) * D ≤ A := by exact_mod_cast h1
    have k2 : (A : ℝ) < ((q : ℝ) + 1) * D := by exact_mod_cast h2
    unfold F G
    have e : (A : ℝ) / (D * Bn) - q / Bn = (A - q * D) / (D * Bn) := by field_simp
    rw [e, abs_le]; push_cast
    constructor
    · have : 0 ≤ (A - q * D : ℝ) / (D * Bn) := div_nonneg (by linarith) (by positivity)
      have : 0 ≤ 1 / (Bn : ℝ) := by positivity
      linarith
    · rw [div_le_div_iff₀ (by positivity) hB]; nlinarith

theorem formA {a0 a1 b0 b1 ρ ca cb lam : ℝ} (hl : lam = cb - ca) (ha : 0 < a0) (hb : 0 < b0)
        (hρ : 0 < ρ) : (a1 + ρ * (b0 * lam + b1)) * (a0 + ρ * b0)⁻¹ + ca =
            (a1 + ca * a0 + ρ * (b1 + cb * b0)) / (a0 + ρ * b0) := by
    have : 0 < a0 + ρ * b0 := by positivity
    field_simp; rw [hl]; ring

theorem formB {a0 a1 b0 b1 ρ ca cb lam : ℝ} (hl : lam = cb - ca) (ha : 0 < a0) (hb : 0 < b0)
        (hρ : 0 < ρ) : (b1 + ρ⁻¹ * (a0 * (-lam) + a1)) * (b0 + ρ⁻¹ * a0)⁻¹ + cb =
            (a1 + ca * a0 + ρ * (b1 + cb * b0)) / (a0 + ρ * b0) := by
    have : 0 < a0 + ρ * b0 := by positivity
    have : 0 < b0 + ρ⁻¹ * a0 := by positivity
    field_simp; rw [hl]; ring

theorem has_seriesS {d : Dom} {s : ℕ} (hd : d.t0 = Z0) (hh : d.h = Bn / 2 ^ s) {nus : List TM}
        {am : ℕ} {om : ℤ} {j : ℕ} (hj : j ≤ 1) {al E : ℝ → ℝ → ℝ}
        (hn : LHas nus (fun n z => if n < 25 then ∫ u in (-1 : ℝ)..1, E z u * al z u ^ n else 0))
        (hal : ∀ z, |z| ≤ G Z0 → ∀ u, |u| ≤ 1 → |al z u| ≤ G am)
        (habs : ∀ z, |z| ≤ G Z0 → ∫ u in (-1 : ℝ)..1, |E z u| = |∫ u in (-1 : ℝ)..1, E z u|)
        (hc : ∀ z, Continuous (al z) ∧ Continuous (E z)) :
        (series d s nus am om j).Has d (fun v z => SX E al j (F om + v) z) :=
    has_series hd hh hj hn hal habs hc

theorem has_gT {Bd : Bands} {EA aA EB aB : ℝ → ℝ → ℝ} {κ : ℝ} (H : Good Bd EA aA EB aB κ)
        (s : ℕ) (wc : ℤ) : (gT Bd s wc).Has (cellD s) (fun v z => gtR EA aA EB aB κ (F wc + v) z) := by
    have hd : (cellD s).t0 = Z0 := rfl
    have hh : (cellD s).h = Bn / 2 ^ s := rfl
    have sA0 := has_seriesS hd hh (om := wc - cA) (j := 0) (by norm_num) H.nA H.alA H.absA H.cA'
    have sA1 := has_seriesS hd hh (om := wc - cA) (j := 1) le_rfl H.nA H.alA H.absA H.cA'
    have sB0 := has_seriesS hd hh (om := wc - cB) (j := 0) (by norm_num) H.nB H.alB H.absB H.cB'
    have sB1 := has_seriesS hd hh (om := wc - cB) (j := 1) le_rfl H.nB H.alB H.absB H.cB'
    have hFs (c : ℤ) (v : ℝ) : F (wc - c) + v = F wc + v - F c := by
        rw [sub_eq_add_neg, F_add, F_neg]; ring
    have hlam : F lamI = F cB - F cA := by unfold lamI; rw [sub_eq_add_neg, F_add, F_neg]; ring
    have hlw := F_ediv (lamI * wc)
    have hcw : ((lamI * wc : ℤ) : ℝ) / (Bn : ℝ) ^ 2 = F lamI * F wc := by unfold F; push_cast; ring
    rw [hcw] at hlw
    have hL := hlam
    set c := κ + F lamI * F wc with hc
    have lo1 : F (Bd.kLo + lamI * wc / ↑Bn) ≤ c := by rw [F_add]; linarith [H.k1, hlw.1]
    have hi1 : c ≤ F (Bd.kHi + lamI * wc / ↑Bn + 1) := by
        rw [F_add, F_add, F_one]; linarith [H.k2, hlw.2]
    have hlamC : (cst lamI 0).Has (cellD s) (fun _ _ => F lamI) := has_cst _ (by simp [G])
    have hlamN : (cst (-lamI) 0).Has (cellD s) (fun _ _ => -F lamI) :=
        has_cst _ (by rw [F_neg]; simp [G])
    unfold gT
    dsimp only
    split_ifs with hhi
    · have hR := has_expLin (cellD s) lamI lo1 hi1
      have hnum := has_add sA1 (has_mul hR (has_add (has_mul sB0 hlamC) sB1))
      have hden := has_add sA0 (has_mul hR sB0)
      have hg := has_addc (has_mul hnum (has_invT (K := 24) hden)) cA
      refine has_congr hg fun v z hv => ?_
      obtain ⟨pa, pb⟩ := H.pos z hv.2 (F wc + v - F cA)
      have pb' := (H.pos z hv.2 (F wc + v - F cB)).2
      have e1 : exp (F lamI * v + c) = exp (κ + F lamI * (F wc + v)) := by rw [hc]; ring_nf
      simp only [hFs, e1]
      exact formA hL pa pb' (exp_pos _)
    · have hR := has_expLin (cellD s) (-lamI) (c := -c)
          (lo := -(Bd.kHi + lamI * wc / ↑Bn + 1)) (hi := -(Bd.kLo + lamI * wc / ↑Bn))
          (by rw [F_neg]; linarith) (by rw [F_neg]; linarith)
      have hnum := has_add sB1 (has_mul hR (has_add (has_mul sA0 hlamN) sA1))
      have hden := has_add sB0 (has_mul hR sA0)
      have hg := has_addc (has_mul hnum (has_invT (K := 24) hden)) cB
      refine has_congr hg fun v z hv => ?_
      obtain ⟨pa, _⟩ := H.pos z hv.2 (F wc + v - F cA)
      have pb' := (H.pos z hv.2 (F wc + v - F cB)).2
      have e1 : exp (F (-lamI) * v + -c) = (exp (κ + F lamI * (F wc + v)))⁻¹ := by
          rw [← exp_neg, F_neg, hc]; ring_nf
      simp only [hFs, e1]
      exact formB hL pa pb' (exp_pos _)

theorem gtR_cont {Bd : Bands} {EA aA EB aB : ℝ → ℝ → ℝ} {κ : ℝ} (H : Good Bd EA aA EB aB κ)
        {z : ℝ} (hz : |z| ≤ G Z0) : Continuous fun w => gtR EA aA EB aB κ w z := by
    have sa : Continuous fun w : ℝ => w - F cA := by fun_prop
    have sb : Continuous fun w : ℝ => w - F cB := by fun_prop
    have a0 := (SX_cont (H.cA' z) 0).comp sa
    have a1 := (SX_cont (H.cA' z) 1).comp sa
    have b0 := (SX_cont (H.cB' z) 0).comp sb
    have b1 := (SX_cont (H.cB' z) 1).comp sb
    have r : Continuous fun w : ℝ => exp (κ + F lamI * w) := by fun_prop
    unfold gtR
    refine Continuous.div ?_ ?_ fun w => ?_
    · exact (a1.add (continuous_const.mul a0)).add (r.mul (b1.add (continuous_const.mul b0)))
    · exact a0.add (r.mul b0)
    · have p1 := (H.pos z hz (w - F cA)).1
      have p2 := (H.pos z hz (w - F cB)).2
      exact (add_pos p1 (mul_pos (exp_pos _) p2)).ne'

theorem invsqrt_lo : F 7359186146747302452 ≤ (√(2 * π))⁻¹ := by
    have hp := pi_lt_d20
    unfold F; rw [Bn_eq]
    rw [le_inv_comm₀ (by norm_num) (by positivity)]
    calc √(2 * π) ≤ √(((7359186146747302452 : ℤ) / 2 ^ 64 : ℝ)⁻¹ ^ 2) :=
            Real.sqrt_le_sqrt (by
                have : (2 : ℝ) * π ≤ 2 * 3.14159265358979323847 := by linarith
                refine this.trans ?_; norm_num)
        _ = _ := Real.sqrt_sq (by norm_num)

theorem invsqrt_hi : (√(2 * π))⁻¹ ≤ F 7359186146747302453 := by
    have hp := pi_gt_d20
    unfold F; rw [Bn_eq]
    rw [inv_le_comm₀ (by positivity) (by norm_num)]
    calc ((7359186146747302453 : ℤ) / 2 ^ 64 : ℝ)⁻¹ = √(((7359186146747302453 : ℤ) / 2 ^ 64 : ℝ)⁻¹ ^ 2) :=
            (Real.sqrt_sq (by norm_num)).symm
        _ ≤ √(2 * π) := Real.sqrt_le_sqrt (by
                have : (2 : ℝ) * 3.14159265358979323846 ≤ 2 * π := by linarith
                refine le_trans ?_ this; norm_num)

theorem G_cellD {s : ℕ} (hs : s ≤ 64) : G (cellD s).h = 1 / 2 ^ s := by
    have hB : Bn = 2 ^ 64 := by norm_num [Bn]
    have e : (Bn / 2 ^ s : ℕ) * 2 ^ s = Bn := by
        rw [hB]; exact Nat.div_mul_cancel (pow_dvd_pow 2 hs)
    have e' : ((Bn / 2 ^ s : ℕ) : ℝ) * 2 ^ s = Bn := by exact_mod_cast e
    have hX : ((Bn / 2 ^ s : ℕ) : ℝ) ≠ 0 := by
        intro h0; rw [h0, zero_mul] at e'; exact Bn_pos.ne' e'.symm
    simp only [cellD, G]
    rw [← e']; field_simp

/-- The integrand of the risk on the window, at phase `z`. -/
noncomputable def rI (EA aA EB aB : ℝ → ℝ → ℝ) (κ z w : ℝ) : ℝ :=
    gtR EA aA EB aB κ w z ^ 2 * (exp (-w ^ 2 / 2) * (√(2 * π))⁻¹)

theorem rI_cont {Bd : Bands} {EA aA EB aB : ℝ → ℝ → ℝ} {κ : ℝ} (H : Good Bd EA aA EB aB κ)
        {z : ℝ} (hz : |z| ≤ G Z0) : Continuous (rI EA aA EB aB κ z) := by
    have := gtR_cont H hz
    unfold rI; fun_prop

theorem has_cell {Bd : Bands} {EA aA EB aB : ℝ → ℝ → ℝ} {κ : ℝ} (H : Good Bd EA aA EB aB κ)
        {s : ℕ} (hs : s ≤ 64) (wc : ℤ) (d : Dom) (hd : d.t0 = Z0) :
        (cell Bd s wc).Has d (fun _ z => ∫ v in -(1 / 2 ^ s : ℝ)..(1 / 2 ^ s),
            rI EA aA EB aB κ z (F wc + v)) := by
    have hg := has_gT H s wc
    have hconst : |-(F wc) ^ 2 / 2 - F (-(wc * wc) / (2 * Bn))| ≤ G 1 := by
        have := F_ediv_int (-(wc * wc)) (D := 2 * Bn) (by have := Bn_natpos; omega)
        have e : (((-(wc * wc) : ℤ)) : ℝ) / (((2 * Bn : ℤ)) * Bn) = -(F wc) ^ 2 / 2 := by
            unfold F; push_cast; field_simp
        rwa [e] at this
    have hph := has_expT (K := 16) (has_add (has_cst (cellD s) hconst) (has_quad (cellD s) (-wc)
        (-(Bn / 2 : ℕ))))
    have hc := has_ivc (cellD s) invsqrt_lo invsqrt_hi
    have hI := has_mul (has_mul (has_mul hg hg) hph) hc
    rw [cell_eq]
    refine has_intT (G_cellD hs) (has_congr hI fun v z _ => ?_) (fun z hz => ?_) d hd
    · have ex : -(F wc) ^ 2 / 2 + (F (-wc) * v + F (-((Bn / 2 : ℕ) : ℤ)) * v ^ 2) =
              -(F wc + v) ^ 2 / 2 := by
          rw [F_neg, F_neg, F_half]; ring
      beta_reduce
      rw [ex]; unfold rI; ring
    · exact (rI_cont H hz).comp (continuous_add_left _)

/-! ### The total -/

theorem has_fold {Bd : Bands} {EA aA EB aB : ℝ → ℝ → ℝ} {κ : ℝ} (H : Good Bd EA aA EB aB κ)
        (d : Dom) (hd : d.t0 = Z0) : ∀ (L : List (ℕ × ℤ)) (acc : TM) (A : ℝ → ℝ),
        (∀ sw ∈ L, sw.1 ≤ 64) → acc.Has d (fun _ z => A z) →
        (L.foldl (fun acc sw => add acc (cell Bd sw.1 sw.2)) acc).Has d (fun _ z => A z +
            (L.map fun sw => ∫ v in -(1 / 2 ^ sw.1 : ℝ)..(1 / 2 ^ sw.1),
                rI EA aA EB aB κ z (F sw.2 + v)).sum)
    | [], acc, A, _, h => by simpa using h
    | sw :: L, acc, A, hL, h => by
        have h' := has_add h (has_cell H (hL sw (by simp)) sw.2 d hd)
        have := has_fold H d hd L _ _ (fun x hx => hL x (by simp [hx])) h'
        simp only [List.foldl_cons, List.map_cons, List.sum_cons]
        refine has_congr this fun v z _ => ?_
        ring

def mkL (a : ℤ) (s n : ℕ) : List (ℕ × ℤ) :=
    (List.range n).map fun k => (s, a * Bn + (2 * k + 1) * ((Bn / 2 ^ s : ℕ) : ℤ))

theorem cellList_eq : cellList = mkL (-7) 5 144 ++ mkL 2 7 128 ++ mkL 4 5 48 := by
    rfl

theorem sum_mkL {f : ℝ → ℝ} (hf : Continuous f) (a : ℤ) {s : ℕ} (hs : s ≤ 64) (n : ℕ) :
        ((mkL a s n).map fun sw => ∫ v in -(1 / 2 ^ sw.1 : ℝ)..(1 / 2 ^ sw.1), f (F sw.2 + v)).sum =
            ∫ u in (a : ℝ)..(a + 2 * n / 2 ^ s), f u := by
    have hB : Bn = 2 ^ 64 := by norm_num [Bn]
    have e : (Bn / 2 ^ s : ℕ) * 2 ^ s = Bn := by
        rw [hB]; exact Nat.div_mul_cancel (pow_dvd_pow 2 hs)
    have e' : ((Bn / 2 ^ s : ℕ) : ℝ) = Bn / 2 ^ s := by
        rw [eq_div_iff (by positivity)]; exact_mod_cast e
    have e3 : (((Bn / 2 ^ s : ℕ) : ℤ) : ℝ) = Bn / 2 ^ s := by rw [Int.cast_natCast]; exact e'
    have hF (k : ℕ) : F (a * Bn + (2 * k + 1) * ((Bn / 2 ^ s : ℕ) : ℤ)) = a + (2 * k + 1) / 2 ^ s := by
        unfold F; simp only [Int.cast_add, Int.cast_mul, e3]; push_cast; field_simp
    induction n with
    | zero => simp [mkL]
    | succ n ih =>
        have hsplit : mkL a s (n + 1) = mkL a s n ++ [(s, a * Bn + (2 * n + 1) * ((Bn / 2 ^ s : ℕ) : ℤ))] := by
            simp [mkL, List.range_succ]
        rw [hsplit, List.map_append, List.sum_append, ih]
        simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
        have b1 : (a : ℝ) + (2 * n + 1) / 2 ^ s + -(1 / 2 ^ s) = a + 2 * n / 2 ^ s := by ring
        have b2 : (a : ℝ) + (2 * n + 1) / 2 ^ s + 1 / 2 ^ s = a + 2 * ((n + 1 : ℕ) : ℝ) / 2 ^ s := by
            push_cast; ring
        rw [hF, intervalIntegral.integral_comp_add_left f, b1, b2,
            intervalIntegral.integral_add_adjacent_intervals (hf.intervalIntegrable _ _)
                (hf.intervalIntegrable _ _)]

theorem has_total {Bd : Bands} {EA aA EB aB : ℝ → ℝ → ℝ} {κ : ℝ} (H : Good Bd EA aA EB aB κ)
        (d : Dom) (hd : d.t0 = Z0) :
        (total Bd).Has d (fun _ z => ∫ w in (-7 : ℝ)..7, rI EA aA EB aB κ z w) := by
    have h := has_fold H d hd cellList zeroT (fun _ => 0) (by
        rw [cellList_eq]; intro sw hsw
        simp only [mkL, List.mem_append, List.mem_map] at hsw
        rcases hsw with ((⟨k, _, rfl⟩ | ⟨k, _, rfl⟩) | ⟨k, _, rfl⟩) <;> norm_num)
        (has_zero d)
    refine has_congr h fun v z hv => ?_
    have hc := rI_cont H (hd ▸ hv.2)
    rw [cellList_eq, List.map_append, List.map_append, List.sum_append, List.sum_append,
        sum_mkL hc _ (by norm_num), sum_mkL hc _ (by norm_num), sum_mkL hc _ (by norm_num), zero_add]
    have i1 : ((-7 : ℤ) : ℝ) + 2 * ((144 : ℕ) : ℝ) / 2 ^ 5 = ((2 : ℤ) : ℝ) := by norm_num
    have i2 : ((2 : ℤ) : ℝ) + 2 * ((128 : ℕ) : ℝ) / 2 ^ 7 = ((4 : ℤ) : ℝ) := by norm_num
    have i3 : ((4 : ℤ) : ℝ) + 2 * ((48 : ℕ) : ℝ) / 2 ^ 5 = (7 : ℝ) := by norm_num
    rw [i1, i2, i3, intervalIntegral.integral_add_adjacent_intervals (hc.intervalIntegrable _ _)
            (hc.intervalIntegrable _ _),
        intervalIntegral.integral_add_adjacent_intervals (hc.intervalIntegrable _ _)
            (hc.intervalIntegrable _ _)]
    norm_num

end Witsenhausen.Anchor.Discharge.EndsTM
