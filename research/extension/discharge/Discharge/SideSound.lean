import Discharge.SideCheck

/-! Soundness of the `SideOK` checker: `Cert.check S … = true` gives `paid` for
every `(t, x)` in the root box. Each lemma reads one checker function back
into the real bounds of `SideCell` and `SideMass`. -/

namespace Witsenhausen.Anchor.Discharge.SideCheck

open MeasureTheory Real Set Cloud Fix

/-! ### Fixed-point helpers -/

theorem val_max (a b : ℤ) : val (max a b) = max (val a) (val b) :=
    Monotone.map_max fun _ _ h => val_le h

theorem val_min (a b : ℤ) : val (min a b) = min (val a) (val b) :=
    Monotone.map_min fun _ _ h => val_le h

@[simp] theorem val_zero : val 0 = 0 := by simp [val]

theorem val_zmul (k a : ℤ) : val (k * a) = k * val a := by unfold val; push_cast; ring

theorem val_two : val (2 * one) = 2 := by rw [val_zmul, val_one]; norm_num

theorem halfDn_le (a : ℤ) : val (halfDn a) ≤ val a / 2 := by
    have := val_ediv_le a (d := 2) (by norm_num)
    exact_mod_cast this

theorem le_halfUp (a : ℤ) : val a / 2 ≤ val (halfUp a) := by
    have := le_val_ediv_up a (d := 2) (by norm_num)
    exact_mod_cast this

theorem val_EPS : (0.0001 : ℝ) ≤ val EPS := by unfold val EPS; norm_num

theorem phi0_le : phi 0 ≤ val PHI0 :=
    phi_zero_lt.le.trans (by unfold val PHI0; norm_num)

theorem expUpN_pos (a : ℤ) : 0 < expUpN a := pos_of_val ((exp_pos _).trans_le (le_expUpN a))

theorem divDn_nonneg {a b : ℤ} (ha : 0 ≤ a) (hb : 0 < b) : 0 ≤ divDn a b :=
    Int.ediv_nonneg (mul_nonneg ha one_pos.le) hb.le

/-! ### Gain side -/

theorem quadDn_sound {c0 k z0 : ℤ} (hk : 0 < k) (hc : val c0 ≤ val z0^2 - 1) :
        val (quadDn c0 k z0) ≤ quadLow (val k) (val z0) := by
    have k0 := val_pos hk
    unfold quadDn
    split_ifs with h2
    · refine quadLow_of_first ?_ ?_
      · have := (val_le h2).trans (mulDn_le k z0)
        rwa [val_two] at this
      · rw [val_sub, val_zmul]
        have := halfDn_le (mulDn c0 k)
        have := mulDn_le c0 k
        have := mul_le_mul_of_nonneg_right hc k0.le
        push_cast
        linarith
    · refine quadLow_of_min k0 ?_
      rw [val_add, val_neg]
      have h1 := le_divUp (2*one) hk
      have h2 := halfDn_le (-k)
      rw [val_two] at h1
      rw [val_neg] at h2
      rw [neg_div]
      linarith

theorem corner_sound {c0 gl z0 w u : ℤ} (h : corner c0 gl z0 w = some u)
        (hc : val c0 ≤ val z0^2 - 1) :
        val w ≤ val gl ∧ 0 < val gl + val w ∧
            val u ≤ (val gl - val w) * quadLow (val gl + val w) (val z0) := by
    unfold corner at h
    split_ifs at h with hw
    obtain ⟨h1, h2⟩ := hw
    cases h
    refine ⟨val_le h1, by rw [← val_add]; exact val_pos h2, ?_⟩
    have q := quadDn_sound h2 hc
    rw [val_add] at q
    calc _ ≤ val (gl - w) * val (quadDn c0 (gl + w) z0) := mulDn_le _ _
        _ ≤ _ := by
            rw [val_sub]
            exact mul_le_mul_of_nonneg_left q (by linarith [val_le h1])

/-- `σ0` from the checker is below the logistic weight at every `s ≥ a`, `G ≥ Glo`. -/
theorem sigma_sound {Glo a : ℤ} {G s : ℝ} (hG : val Glo ≤ G) (hG0 : 0 ≤ val Glo) (ha : 0 ≤ a)
        (hs : val a ≤ s) :
        0 ≤ val (divDn one (one + expUpN (-(mulDn Glo a)))) ∧
            val (divDn one (one + expUpN (-(mulDn Glo a)))) ≤ 1/(1 + exp (-(G*s))) := by
    have E0 := expUpN_pos (-(mulDn Glo a))
    have p : 0 < one + expUpN (-(mulDn Glo a)) := by linarith [one_pos]
    refine ⟨val_nonneg (divDn_nonneg one_pos.le p), ?_⟩
    refine sigma_mono hG hG0 hs (val_nonneg ha) ?_
    refine (divDn_le one p).trans ?_
    rw [val_one, val_add, val_one]
    have e := le_expUpN (-(mulDn Glo a))
    rw [val_neg] at e
    have m : exp (-(val Glo * val a)) ≤ exp (-val (mulDn Glo a)) :=
        exp_le_exp.2 (neg_le_neg (mulDn_le Glo a))
    exact one_div_le_one_div_of_le (by positivity) (by linarith)

theorem gainVal_sound {S : Side} {B : Box} {a v : ℤ} {t x s D G V cut : ℝ}
        (h : gainVal S B a = some v) (hG : val S.Glo ≤ G) (hG0 : 0 ≤ val S.Glo)
        (hx : x ∈ Icc (val B.x0) (val B.x1)) (hD : val B.D0 ≤ D) (ht : val B.t0 ≤ t)
        (hs : val a ≤ s) :
        val v ≤ sideScore t x D G V cut (t + s) := by
    unfold gainVal at h
    dsimp only at h
    split_ifs at h with hc
    obtain ⟨ha, hz, hc0, hgl, hv, hxD⟩ := hc
    obtain ⟨σ0, σ1⟩ := sigma_sound (s := s) hG hG0 ha hs
    set σ := divDn one (one + expUpN (-(mulDn S.Glo a)))
    set z0 := B.t0 + a
    set gl := B.x0 + mulDn (B.D0 - B.x0) σ - EPS
    set c0 := mulDn z0 z0 - one
    have hc0' : val c0 ≤ val z0^2 - 1 := by
        rw [val_sub, val_one]; have := mulDn_le z0 z0; nlinarith
    have gl0 := val_nonneg hgl
    cases e1 : corner c0 gl z0 B.x0 <;> cases e2 : corner c0 gl z0 B.x1 <;>
        cases e3 : corner c0 gl z0 one <;> simp only [e1, e2, e3, reduceCtorEq] at h
    rename_i u₀ u₁ u₂
    cases h
    obtain ⟨k₀, p₀, q₀⟩ := corner_sound e1 hc0'
    obtain ⟨k₁, p₁, q₁⟩ := corner_sound e2 hc0'
    obtain ⟨k₂, p₂, q₂⟩ := corner_sound e3 hc0'
    rw [val_one] at k₂ p₂ q₂
    have hz' : val z0 ≤ t + s := by rw [val_add]; linarith
    have hz1 : 1 ≤ val z0 := by have := val_le hz; rwa [val_one] at this
    have hgl' : val gl ≤ val B.x0 + (val B.D0 - val B.x0) * val σ - 0.0001 := by
        rw [val_sub, val_add]
        have := mulDn_le (B.D0 - B.x0) σ
        rw [val_sub] at this
        linarith [val_EPS]
    have hv' : 2 * val z0 ≤ (val z0^2 - 1) * val gl := by
        have h1 := (val_le hv).trans (mulDn_le c0 gl)
        rw [val_zmul] at h1
        push_cast at h1
        nlinarith [mul_le_mul_of_nonneg_right hc0' gl0]
    have g := gain_cell (t := t) (x := x) (s := s) (D := D) (G := G) (V := V) (cut := cut)
        ((val_nonneg ha).trans hs) hx hD (val_le hxD) σ0 σ1 hgl' hz' hz1 hv'
        ⟨k₀, p₀, le_rfl⟩ ⟨k₁, p₁, le_rfl⟩ ⟨k₂, p₂, le_rfl⟩
    refine le_trans ?_ g
    rw [val_min, val_min]
    exact min_le_min q₀ (min_le_min q₁ q₂)

theorem Net.empty {f : ℝ → ℝ} : Net f ∅ 0 := by
    have := Net.pos (f := f) (v := 0) (m := 0) MeasurableSet.empty le_rfl
        (fun z hz => absurd hz (notMem_empty z)) measureReal_nonneg
    simpa using this

theorem gainCell_sound {S : Side} {B : Box} {a b r : ℤ} {t x D G V cut : ℝ}
        (h : gainCell S B a b = some r) (hG : val S.Glo ≤ G) (hG0 : 0 ≤ val S.Glo)
        (hx : x ∈ Icc (val B.x0) (val B.x1)) (hD : val B.D0 ≤ D)
        (ht : t ∈ Icc (val B.t0) (val B.t1)) (ht0 : 0 ≤ val B.t0) (ha : 0 ≤ val a)
        (hab : val a < val b) :
        Net (sideScore t x D G V cut) (Ico (t + val a) (t + val b)) (phi t * val r) := by
    unfold gainCell at h
    cases hv : gainVal S B a with
    | none => rw [hv] at h; exact absurd h (by simp)
    | some v =>
    rw [hv] at h
    dsimp only at h
    have pt : ∀ z ∈ Ico (t + val a) (t + val b), val v ≤ sideScore t x D G V cut z := fun z hz => by
        have := gainVal_sound (V := V) (cut := cut) hv hG hG0 hx hD ht.1 (s := z - t) (by linarith [hz.1])
        rwa [add_sub_cancel] at this
    have φ0 := (phi_pos t).le
    have mass := gain_mass t hab.le
    have t0 : 0 ≤ t := ht0.trans ht.1
    by_cases h0 : 0 ≤ v
    · rw [if_pos h0] at h
      by_cases hk : 0 < B.t1 + halfUp (a + b)
      · rw [if_pos hk] at h
        cases h
        set k1 := B.t1 + halfUp (a + b)
        set num := expDnN (-(mulUp B.t1 a) + halfDn (-(mulUp a a))) -
            expUpN (-(mulDn B.t1 b) + halfUp (-(mulDn b b)))
        have hM : val (if 0 ≤ num then divDn num k1 else 0) ≤
                ∫ s in val a..val b, exp (-(t*s) - s^2/2) := by
            split_ifs with hn
            · have kk : val B.t1 + (val a + val b)/2 ≤ val k1 := by
                  have := le_halfUp (a + b); rw [val_add] at this
                  simp only [k1]; rw [val_add]; linarith
              have kp : 0 < val B.t1 + (val a + val b)/2 := by linarith [ht.2]
              have eA : val (-(mulUp B.t1 a) + halfDn (-(mulUp a a))) ≤ -(val B.t1 * val a) - val a^2/2 := by
                  rw [val_add, val_neg]
                  have := halfDn_le (-(mulUp a a)); rw [val_neg] at this
                  have := le_mulUp B.t1 a; have := le_mulUp a a
                  nlinarith
              have eB : -(val B.t1 * val b) - val b^2/2 ≤ val (-(mulDn B.t1 b) + halfUp (-(mulDn b b))) := by
                  rw [val_add, val_neg]
                  have := le_halfUp (-(mulDn b b)); rw [val_neg] at this
                  have := mulDn_le B.t1 b; have := mulDn_le b b
                  nlinarith
              have hnum : val num ≤ exp (-(val B.t1 * val a) - val a^2/2) - exp (-(val B.t1 * val b) - val b^2/2) := by
                  simp only [num]; rw [val_sub]
                  have := (expDnN_le _).trans (exp_le_exp.2 eA)
                  have := (exp_le_exp.2 eB).trans (le_expUpN _)
                  linarith
              have n0 := val_nonneg hn
              refine (divDn_le num (by exact_mod_cast hk)).trans ?_
              refine le_trans ?_ (gain_int_ge ht.2 ha hab.le kp)
              calc val num / val k1 ≤ val num / (val B.t1 + (val a + val b)/2) :=
                      div_le_div_of_nonneg_left n0 kp kk
                  _ ≤ _ := div_le_div_of_nonneg_right hnum kp.le
            · rw [val_zero]
              exact intervalIntegral.integral_nonneg hab.le fun s _ => (exp_pos _).le
        have net := Net.pos measurableSet_Ico (val_nonneg h0) pt
            (m := phi t * val (if 0 ≤ num then divDn num k1 else 0))
            (by rw [mass]; exact mul_le_mul_of_nonneg_left hM φ0)
        refine net.mono ?_
        have := mul_le_mul_of_nonneg_left (mulDn_le v (if 0 ≤ num then divDn num k1 else 0)) φ0
        linarith
      · rw [if_neg hk] at h; exact absurd h (by simp)
    · rw [if_neg h0] at h
      by_cases hk : 0 < B.t0 + halfDn (a + b)
      · rw [if_pos hk] at h
        cases h
        set p := halfDn (a + b)
        set k0 := B.t0 + p
        set num := expUpN (halfUp (mulUp p p) - mulDn k0 a) - expDnN (halfDn (mulDn p p) - mulUp k0 b)
        have kp : 0 < val B.t0 + val p := by rw [← val_add]; exact val_pos hk
        have eA : val p^2/2 - (val B.t0 + val p) * val a ≤ val (halfUp (mulUp p p) - mulDn k0 a) := by
            rw [val_sub, ← val_add]
            have := le_halfUp (mulUp p p); have := le_mulUp p p; have := mulDn_le k0 a
            nlinarith
        have eB : val (halfDn (mulDn p p) - mulUp k0 b) ≤ val p^2/2 - (val B.t0 + val p) * val b := by
            rw [val_sub, ← val_add]
            have := halfDn_le (mulDn p p); have := mulDn_le p p; have := le_mulUp k0 b
            nlinarith
        have hnum : exp (val p^2/2 - (val B.t0 + val p) * val a) - exp (val p^2/2 - (val B.t0 + val p) * val b)
                ≤ val num := by
            simp only [num]; rw [val_sub]
            have := (exp_le_exp.2 eA).trans (le_expUpN _)
            have := (expDnN_le _).trans (exp_le_exp.2 eB)
            linarith
        have hM : ∫ s in val a..val b, exp (-(t*s) - s^2/2) ≤ val (divUp num k0) := by
            refine (gain_int_le ht.1 ha hab.le kp).trans ?_
            refine le_trans ?_ (le_divUp num hk)
            rw [show val k0 = val B.t0 + val p by simp only [k0]; rw [val_add]]
            exact div_le_div_of_nonneg_right hnum kp.le
        have v0 : val v ≤ 0 := by have := val_lt (not_le.1 h0); rw [val_zero] at this; linarith
        have net := Net.neg measurableSet_Ico v0 pt (M := phi t * val (divUp num k0))
            (by rw [mass]; exact mul_le_mul_of_nonneg_left hM φ0)
        refine net.mono ?_
        rw [val_neg]
        have := mul_le_mul_of_nonneg_left (le_mulUp (-v) (divUp num k0)) φ0
        rw [val_neg] at this
        linarith
      · rw [if_neg hk] at h; exact absurd h (by simp)

theorem gainChain_sound {S : Side} {B : Box} {t x D G V cut : ℝ}
        (hG : val S.Glo ≤ G) (hG0 : 0 ≤ val S.Glo)
        (hx : x ∈ Icc (val B.x0) (val B.x1)) (hD : val B.D0 ≤ D)
        (ht : t ∈ Icc (val B.t0) (val B.t1)) (ht0 : 0 ≤ val B.t0) :
        ∀ (l : List ℤ) (a R : ℤ), gainChain S B a l = some R → 0 ≤ val a →
            val a ≤ val S.SG ∧
            Net (sideScore t x D G V cut) (Ico (t + val a) (t + val S.SG)) (phi t * val R) := by
    intro l
    induction l with
    | nil =>
        intro a R h ha
        simp only [gainChain] at h
        split_ifs at h with e
        cases h; subst e
        refine ⟨le_rfl, ?_⟩
        rw [Ico_self, val_zero, mul_zero]
        exact Net.empty
    | cons b rest ih =>
        intro a R h ha
        simp only [gainChain] at h
        split_ifs at h with hab
        cases e1 : gainCell S B a b <;> cases e2 : gainChain S B b rest <;>
            simp only [e1, e2, reduceCtorEq] at h
        rename_i r R'
        cases h
        have hab' := val_lt hab
        obtain ⟨hb, net2⟩ := ih b R' e2 (by linarith)
        have net1 := gainCell_sound (V := V) (cut := cut) e1 hG hG0 hx hD ht ht0 ha hab'
        refine ⟨hab'.le.trans hb, ?_⟩
        have u := net1.union net2 Ico_disjoint_Ico_same measurableSet_Ico
        rw [Ico_union_Ico_eq_Ico (by linarith) (by linarith)] at u
        rw [val_add, mul_add]
        exact u

/-! ### Debit side -/

theorem debitFree_sound {S : Side} {a clo Bhi fv : ℤ} {s cut : ℝ}
        (h : debitFree S a clo Bhi = some fv) (hcut : cut ≤ val S.cuthi) (hs : val a < s) :
        s < cut → 0 < val clo ∧ val Bhi^2/(2*val clo) ≤ val fv := by
    intro hsc
    unfold debitFree at h
    split_ifs at h with h1 h2
    · cases h
      have c2 : (0:ℤ) < 2*clo := by linarith
      refine ⟨val_pos h2, ?_⟩
      refine le_trans ?_ (le_divUp _ c2)
      rw [val_zmul]
      push_cast
      have := le_mulUp Bhi Bhi
      have := val_pos h2
      gcongr
      nlinarith
    · have := val_le (not_lt.1 h1)
      linarith

theorem debitCap_sound {S : Side} {B : Box} {a b clo chi Bhi Blo cv : ℤ} {s cut : ℝ}
        (h : debitCap S B a b clo chi Bhi Blo = some cv) (hcut : val S.cutlo ≤ cut)
        (hcl0 : 0 ≤ val S.cutlo) (hm0 : 0 ≤ val B.mlo) (hVl : 0 ≤ val S.Vlo)
        (hVh : 0 ≤ val S.Vhi) (hB0 : 0 ≤ val Bhi) (hcc : val clo ≤ val chi) (hs : s ≤ val b) :
        cut ≤ s → ∃ Elo Ehi : ℝ, Elo ≤ exp (max (val a) cut * val B.mlo) ∧
            exp (val b * val B.mhi) ≤ Ehi ∧ 0 ≤ Elo ∧
            (if 0 < val clo then
                min ((val B.mlo + val b * val S.Vhi)/(1 + Elo)) (val Bhi/val clo) * val Bhi -
                    val clo * (min ((val B.mhi + max (val a) cut * val S.Vlo)/(1 + Ehi))
                        (val Blo/val chi))^2/2
            else (val B.mlo + val b * val S.Vhi)/(1 + Elo) * val Bhi +
                max 0 (-val clo) * ((val B.mlo + val b * val S.Vhi)/(1 + Elo))^2/2) ≤ val cv := by
    intro hcs
    unfold debitCap at h
    dsimp only at h
    by_cases hcb : S.cutlo ≤ b
    swap
    · exact absurd hcs (not_le.2 ((hs.trans_lt (val_lt (not_le.1 hcb))).trans_le hcut))
    rw [if_pos hcb] at h
    set sa := max a S.cutlo
    set Elo := expDnN (mulDn sa B.mlo)
    set Ehi := expUpN (mulUp b B.mhi)
    by_cases hE : 0 ≤ Elo
    swap
    · rw [if_neg hE] at h; exact absurd h (by simp)
    rw [if_pos hE] at h
    have vsa : val sa ≤ max (val a) cut := by
        simp only [sa]; rw [val_max]; exact max_le_max le_rfl hcut
    have hElo : val Elo ≤ exp (max (val a) cut * val B.mlo) :=
        (expDnN_le _).trans (exp_le_exp.2 ((mulDn_le _ _).trans
            (mul_le_mul_of_nonneg_right vsa hm0)))
    have hEhi : exp (val b * val B.mhi) ≤ val Ehi :=
        (exp_le_exp.2 (le_mulUp _ _)).trans (le_expUpN _)
    have E0 := val_nonneg hE
    have Eh0 : 0 < val Ehi := (exp_pos _).trans_le hEhi
    refine ⟨val Elo, val Ehi, hElo, hEhi, E0, ?_⟩
    have p1 : (0:ℤ) < one + Elo := by linarith [one_pos]
    have p2 : (0:ℤ) < one + Ehi := pos_of_val (by rw [val_add, val_one]; linarith)
    set caphi := divUp (B.mlo + mulUp b S.Vhi) (one + Elo)
    have chu : (val B.mlo + val b * val S.Vhi)/(1 + val Elo) ≤ val caphi := by
        refine le_trans ?_ (le_divUp _ p1)
        rw [val_add, val_add, val_one]
        exact div_le_div_of_nonneg_right (by linarith [le_mulUp b S.Vhi]) (by linarith)
    have chn : 0 ≤ (val B.mlo + val b * val S.Vhi)/(1 + val Elo) :=
        div_nonneg (by nlinarith [hcl0.trans hcut, val_nonneg hE]) (by linarith)
    by_cases hc : 0 < clo
    · rw [if_pos hc] at h
      rw [if_pos (val_pos hc)]
      set L := min (divDn (B.mhi + mulDn sa S.Vlo) (one + Ehi)) (divDn Blo chi)
      by_cases hL : 0 ≤ L
      swap
      · rw [if_neg hL] at h; exact absurd h (by simp)
      rw [if_pos hL] at h
      cases h
      have ch0 : 0 < chi := pos_of_val ((val_pos hc).trans_le hcc)
      set m := min ((val B.mhi + max (val a) cut * val S.Vlo)/(1 + val Ehi)) (val Blo/val chi)
      have hLm : val L ≤ m := by
          simp only [L, m]; rw [val_min]
          refine min_le_min ?_ (divDn_le _ ch0)
          refine (divDn_le _ p2).trans ?_
          rw [val_add, val_add, val_one]
          have k1 := mulDn_le sa S.Vlo
          have k2 := mul_le_mul_of_nonneg_right vsa hVl
          exact div_le_div_of_nonneg_right (by linarith) (by linarith)
      have L0 := val_nonneg hL
      have hU : min ((val B.mlo + val b * val S.Vhi)/(1 + val Elo)) (val Bhi/val clo) ≤
              val (min caphi (divUp Bhi clo)) := by
          rw [val_min]; exact min_le_min chu (le_divUp _ hc)
      have t1 := (mul_le_mul_of_nonneg_right hU hB0).trans (le_mulUp (min caphi (divUp Bhi clo)) Bhi)
      have c0 := val_pos hc
      have a2 : val (mulDn L L) ≤ m^2 :=
          (mulDn_le L L).trans (by rw [← sq]; exact pow_le_pow_left₀ L0 hLm 2)
      have a1 := mulDn_le clo (mulDn L L)
      have a3 := mul_le_mul_of_nonneg_left a2 c0.le
      have t2 : val (halfDn (mulDn clo (mulDn L L))) ≤ val clo * m^2/2 := by
          have := halfDn_le (mulDn clo (mulDn L L))
          linarith
      rw [val_sub]
      linarith
    · rw [if_neg hc] at h
      rw [if_neg (fun c => hc (pos_of_val c))]
      cases h
      have t1 := (mul_le_mul_of_nonneg_right chu hB0).trans (le_mulUp caphi Bhi)
      have m0 : 0 ≤ max 0 (-val clo) := le_max_left _ _
      have sq' : ((val B.mlo + val b * val S.Vhi)/(1 + val Elo))^2 ≤ val (mulUp caphi caphi) :=
          (pow_le_pow_left₀ chn chu 2).trans (by rw [sq]; exact le_mulUp _ _)
      have t2 : max 0 (-val clo) * ((val B.mlo + val b * val S.Vhi)/(1 + val Elo))^2/2 ≤
              val (halfUp (mulUp (max 0 (-clo)) (mulUp caphi caphi))) := by
          refine le_trans ?_ (le_halfUp _)
          have e : val (max 0 (-clo)) = max 0 (-val clo) := by rw [val_max, val_zero, val_neg]
          have k := le_mulUp (max 0 (-clo)) (mulUp caphi caphi)
          rw [e] at k
          have := mul_le_mul_of_nonneg_left sq' m0
          linarith
      rw [val_add]
      linarith

theorem debitDrop_sound {S : Side} {B : Box} {a b d : ℤ} {t x D G V cut : ℝ}
        (h : debitDrop S B a b = some d)
        (ht : t ∈ Icc (val B.t0) (val B.t1)) (hx : x ∈ Icc (val B.x0) (val B.x1))
        (hm : D - x ∈ Icc (val B.mlo) (val B.mhi)) (hml : val S.Glo ≤ val B.mlo)
        (hG0 : 0 ≤ val S.Glo) (hV : V ∈ Icc (val S.Vlo) (val S.Vhi)) (hVl : 0 ≤ val S.Vlo)
        (hcut : cut ∈ Icc (val S.cutlo) (val S.cuthi)) (hcl0 : 0 ≤ val S.cutlo)
        (hcutG : 1 + exp (-(cut * val S.Glo)) ≤ cut * val S.Glo) (ha : 0 ≤ val a) :
        0 ≤ val d ∧ ∀ s ∈ Ioc (val a) (val b), -val d ≤ sideScore t x D G V cut (t - s) := by
    unfold debitDrop at h
    dsimp only at h
    set zl := B.t0 - b
    set zh := B.t1 - a
    set zm := max zl (max (-zh) 0)
    set clo := mulDn zm zm - one
    set chi := max (mulUp zl zl) (mulUp zh zh) - one
    set alo := max (-one) (B.x0 - mulUp b S.Vhi)
    set ahi := max (-one) (B.x1 - mulDn a S.Vlo)
    set lo := min (min (min (mulDn clo alo) (mulDn clo ahi)) (min (mulDn chi alo) (mulDn chi ahi))) clo
    set hi := max (max (mulUp clo alo) (mulUp clo ahi)) (max (mulUp chi alo) (mulUp chi ahi))
    set Bhi := max 0 (2*zh - lo)
    set Blo := max 0 (2*zl - hi)
    cases e1 : debitFree S a clo Bhi <;> cases e2 : debitCap S B a b clo chi Bhi Blo <;>
        simp only [e1, e2, reduceCtorEq] at h
    rename_i fv cv
    cases h
    refine ⟨by rw [val_max, val_zero]; exact le_max_left _ _, fun s hs => ?_⟩
    have hz : t - s ∈ Icc (val zl) (val zh) := by
        constructor
        · simp only [zl]; rw [val_sub]; linarith [ht.1, hs.2]
        · simp only [zh]; rw [val_sub]; linarith [ht.2, hs.1]
    have sqb := sq_bounds hz
    have hclo : val clo ≤ (t - s)^2 - 1 := by
        have e : val zm = max (val zl) (max (-val zh) 0) := by
            simp only [zm]; rw [val_max, val_max, val_neg, val_zero]
        have k := mulDn_le zm zm
        rw [e, ← sq] at k
        simp only [clo]; rw [val_sub, val_one]
        linarith [sqb.1]
    have hchi : (t - s)^2 - 1 ≤ val chi := by
        simp only [chi]; rw [val_sub, val_one, val_max]
        have := max_le_max (le_mulUp zl zl) (le_mulUp zh zh)
        rw [← sq, ← sq] at this
        linarith [sqb.2]
    have halo : val alo ≤ max (-1) (val B.x0 - val b * val S.Vhi) := by
        simp only [alo]; rw [val_max, val_neg, val_one, val_sub]
        exact max_le_max le_rfl (by linarith [le_mulUp b S.Vhi])
    have hahi : max (-1) (val B.x1 - val a * val S.Vlo) ≤ val ahi := by
        simp only [ahi]; rw [val_max, val_neg, val_one, val_sub]
        exact max_le_max le_rfl (by linarith [mulDn_le a S.Vlo])
    have hlo : val lo ≤ min (min (min (val clo * val alo) (val clo * val ahi))
            (min (val chi * val alo) (val chi * val ahi))) (val clo) := by
        simp only [lo, val_min]
        exact min_le_min (min_le_min (min_le_min (mulDn_le _ _) (mulDn_le _ _))
            (min_le_min (mulDn_le _ _) (mulDn_le _ _))) le_rfl
    have hhi : max (max (val clo * val alo) (val clo * val ahi))
            (max (val chi * val alo) (val chi * val ahi)) ≤ val hi := by
        simp only [hi, val_max]
        exact max_le_max (max_le_max (le_mulUp _ _) (le_mulUp _ _))
            (max_le_max (le_mulUp _ _) (le_mulUp _ _))
    have eBhi : val Bhi = max 0 (2 * val zh - val lo) := by
        simp only [Bhi]; rw [val_max, val_zero, val_sub, val_zmul]; push_cast; ring_nf
    have eBlo : val Blo = max 0 (2 * val zl - val hi) := by
        simp only [Blo]; rw [val_max, val_zero, val_sub, val_zmul]; push_cast; ring_nf
    have B0 : 0 ≤ val Bhi := by rw [eBhi]; exact le_max_left _ _
    have Vh0 : 0 ≤ val S.Vhi := hVl.trans (hV.1.trans hV.2)
    have fr := debitFree_sound e1 hcut.2 hs.1
    have cp := debitCap_sound (s := s) e2 hcut.1 hcl0 (hG0.trans hml) hVl Vh0 B0
        (hclo.trans hchi) hs.2
    have df : val fv ≤ val (max 0 (max fv cv)) := val_le (le_max_of_le_right (le_max_left _ _))
    have dc : val cv ≤ val (max 0 (max fv cv)) := val_le (le_max_of_le_right (le_max_right _ _))
    refine debit_cell (zl := val zl) (zh := val zh) (r0 := val a) (r1 := val b) (x0 := val B.x0)
        (x1 := val B.x1) (Vlo := val S.Vlo) (Vhi := val S.Vhi) (mlo := val B.mlo)
        (mhi := val B.mhi) (clo := val clo) (chi := val chi) (alo := val alo) (ahi := val ahi)
        (lo := val lo) (hi := val hi) (Gc := val S.Glo) hs ha hz hx hV hVl hm hml hG0
        (hcl0.trans hcut.1) hcutG hclo hchi halo hahi hlo hhi ?_ ?_
    · intro hsc
      obtain ⟨c0, hf⟩ := fr hsc
      refine ⟨c0, ?_⟩
      rw [← eBhi]
      exact hf.trans df
    · intro hsc
      obtain ⟨Elo, Ehi, h1, h2, h3, h4⟩ := cp hsc
      refine ⟨Elo, Ehi, h1, h2, h3, ?_⟩
      rw [← eBhi, ← eBlo]
      exact h4.trans dc

theorem debitCell_sound {S : Side} {B : Box} {a b r : ℤ} {t x D G V cut : ℝ}
        (h : debitCell S B a b = some r)
        (ht : t ∈ Icc (val B.t0) (val B.t1)) (hx : x ∈ Icc (val B.x0) (val B.x1))
        (hm : D - x ∈ Icc (val B.mlo) (val B.mhi)) (hml : val S.Glo ≤ val B.mlo)
        (hG0 : 0 ≤ val S.Glo) (hV : V ∈ Icc (val S.Vlo) (val S.Vhi)) (hVl : 0 ≤ val S.Vlo)
        (hcut : cut ∈ Icc (val S.cutlo) (val S.cuthi)) (hcl0 : 0 ≤ val S.cutlo)
        (hcutG : 1 + exp (-(cut * val S.Glo)) ≤ cut * val S.Glo) (ha : 0 ≤ val a)
        (hab : val a < val b) :
        Net (sideScore t x D G V cut) (Ico (t - val b) (t - val a)) (phi t * val r) := by
    unfold debitCell at h
    cases hd : debitDrop S B a b with
    | none => rw [hd] at h; exact absurd h (by simp)
    | some d =>
    rw [hd] at h
    dsimp only at h
    cases h
    obtain ⟨d0, pt⟩ := debitDrop_sound (G := G) hd ht hx hm hml hG0 hV hVl hcut hcl0 hcutG ha
    have φ0 := (phi_pos t).le
    set p := halfDn (a + b)
    set κ := B.t1 - p
    set hh := halfUp (mulUp p p)
    set trap := halfUp (mulUp (b - a) (expUpN (hh + mulUp κ a) + expUpN (hh + mulUp κ b)))
    have vκ : val κ = val B.t1 - val p := by simp only [κ]; rw [val_sub]
    have hp : val p^2/2 ≤ val hh := by
        have := le_halfUp (mulUp p p); have := le_mulUp p p; rw [← sq] at *; linarith
    have e1 : val p^2/2 + (val B.t1 - val p) * val a ≤ val (hh + mulUp κ a) := by
        rw [val_add]; have := le_mulUp κ a; rw [vκ] at this; linarith
    have e2 : val p^2/2 + (val B.t1 - val p) * val b ≤ val (hh + mulUp κ b) := by
        rw [val_add]; have := le_mulUp κ b; rw [vκ] at this; linarith
    have hM : ∫ s in val a..val b, exp (t*s - s^2/2) ≤ val trap := by
        refine (debit_int_le ht.2 ha hab (p := val p)).trans ?_
        refine le_trans ?_ (le_halfUp _)
        have k := le_mulUp (b - a) (expUpN (hh + mulUp κ a) + expUpN (hh + mulUp κ b))
        rw [val_sub, val_add] at k
        have x1 := (exp_le_exp.2 e1).trans (le_expUpN _)
        have x2 := (exp_le_exp.2 e2).trans (le_expUpN _)
        have w : 0 ≤ val b - val a := by linarith
        have := mul_le_mul_of_nonneg_left (add_le_add x1 x2) w
        linarith
    have net := Net.neg (f := sideScore t x D G V cut) (A := Ico (t - val b) (t - val a))
        measurableSet_Ico (v := -val d)
        (by linarith) (fun z hz => by
            have := pt (t - z) ⟨by linarith [hz.2], by linarith [hz.1]⟩
            rwa [sub_sub_cancel] at this)
        (M := phi t * val trap) (by rw [debit_mass t hab.le]; exact mul_le_mul_of_nonneg_left hM φ0)
    refine net.mono ?_
    rw [val_neg]
    have := mul_le_mul_of_nonneg_left (le_mulUp d trap) φ0
    linarith

theorem debitChain_sound {S : Side} {B : Box} {t x D G V cut : ℝ}
        (ht : t ∈ Icc (val B.t0) (val B.t1)) (hx : x ∈ Icc (val B.x0) (val B.x1))
        (hm : D - x ∈ Icc (val B.mlo) (val B.mhi)) (hml : val S.Glo ≤ val B.mlo)
        (hG0 : 0 ≤ val S.Glo) (hV : V ∈ Icc (val S.Vlo) (val S.Vhi)) (hVl : 0 ≤ val S.Vlo)
        (hcut : cut ∈ Icc (val S.cutlo) (val S.cuthi)) (hcl0 : 0 ≤ val S.cutlo)
        (hcutG : 1 + exp (-(cut * val S.Glo)) ≤ cut * val S.Glo) :
        ∀ (l : List ℤ) (a R : ℤ), debitChain S B a l = some R → 0 ≤ val a →
            val a ≤ val S.SD ∧
            Net (sideScore t x D G V cut) (Ico (t - val S.SD) (t - val a)) (phi t * val R) := by
    intro l
    induction l with
    | nil =>
        intro a R h ha
        simp only [debitChain] at h
        split_ifs at h with e
        cases h; subst e
        refine ⟨le_rfl, ?_⟩
        rw [Ico_self, val_zero, mul_zero]
        exact Net.empty
    | cons b rest ih =>
        intro a R h ha
        simp only [debitChain] at h
        split_ifs at h with hab
        cases e1 : debitCell S B a b <;> cases e2 : debitChain S B b rest <;>
            simp only [e1, e2, reduceCtorEq] at h
        rename_i r R'
        cases h
        have hab' := val_lt hab
        obtain ⟨hb, net2⟩ := ih b R' e2 (by linarith)
        have net1 := debitCell_sound (G := G) e1 ht hx hm hml hG0 hV hVl hcut hcl0 hcutG ha hab'
        refine ⟨hab'.le.trans hb, ?_⟩
        have u := net2.union net1 Ico_disjoint_Ico_same measurableSet_Ico
        rw [Ico_union_Ico_eq_Ico (by linarith) (by linarith)] at u
        rw [val_add, mul_add, add_comm]
        exact u

/-! ### Box and certificate -/

/-- The real data a `Side` record brackets. -/
structure Side.Holds (S : Side) (Dmin G V cut loss : ℝ) : Prop where
    G : G ∈ Icc (val S.Glo) (val S.Ghi)
    D : Dmin ∈ Icc (val S.Dlo) (val S.Dhi)
    V : V ∈ Icc (val S.Vlo) (val S.Vhi)
    cut : cut ∈ Icc (val S.cutlo) (val S.cuthi)
    loss : val S.loss ≤ loss

theorem Side.ok_sound {S : Side} (h : S.ok = true) :
        0 ≤ val S.Glo ∧ 0 ≤ val S.Vlo ∧ 0 ≤ val S.cutlo ∧ 0 ≤ val S.loss ∧ 0 < val S.SG ∧
        1 ≤ val S.SD ∧ val S.cuthi ≤ val S.SD ∧ 2 * val S.Vhi ≤ val S.SD * val S.Glo^2 ∧
        ∀ c, val S.cutlo ≤ c → 1 + exp (-(c * val S.Glo)) ≤ c * val S.Glo := by
    simp only [Side.ok, decide_eq_true_eq] at h
    obtain ⟨g, v, c, l, sg, sd, cs, vv, cg⟩ := h
    have g0 := val_nonneg g
    have sd1 : 1 ≤ val S.SD := by have := val_le sd; rwa [val_one] at this
    refine ⟨g0, val_nonneg v, val_nonneg c, val_nonneg l, val_pos sg, sd1, val_le cs, ?_, ?_⟩
    · have k1 := (val_le vv).trans (mulDn_le _ _)
      rw [val_zmul] at k1
      push_cast at k1
      have k2 := mul_le_mul_of_nonneg_left (mulDn_le S.Glo S.Glo) (by linarith : 0 ≤ val S.SD)
      rw [sq]
      linarith
    · intro c' hc
      have k := val_le cg
      rw [val_add, val_one] at k
      have e := le_expUpN (-(mulDn S.cutlo S.Glo))
      rw [val_neg] at e
      have hw : val (mulDn S.cutlo S.Glo) ≤ c' * val S.Glo :=
          (mulDn_le _ _).trans (mul_le_mul_of_nonneg_right hc g0)
      have := exp_le_exp.2 (neg_le_neg hw)
      linarith

theorem Box.mk'_sound {S : Side} {t0 t1 x0 x1 : ℤ} {Dmin G x : ℝ}
        (hG : G ∈ Icc (val S.Glo) (val S.Ghi)) (hD : Dmin ∈ Icc (val S.Dlo) (val S.Dhi))
        (hx : x ∈ Icc (val x0) (val x1)) :
        val (Box.mk' S t0 t1 x0 x1).D0 ≤ max Dmin (G + max x 0) ∧
        max Dmin (G + max x 0) - x ∈
            Icc (val (Box.mk' S t0 t1 x0 x1).mlo) (val (Box.mk' S t0 t1 x0 x1).mhi) ∧
        val S.Glo ≤ val (Box.mk' S t0 t1 x0 x1).mlo := by
    simp only [Box.mk', val_max, val_sub, val_add, val_zero]
    have d0 := max_le_max hD.1 (add_le_add hG.1 (max_le_max hx.1 (le_refl (0:ℝ))))
    have d1 := max_le_max hD.2 (add_le_add hG.2 (max_le_max hx.2 (le_refl (0:ℝ))))
    have gx := le_max_right Dmin (G + max x 0)
    have xm := le_max_left x 0
    refine ⟨d0, ⟨max_le (by linarith [hx.2]) (by linarith [hG.1]), by linarith [hx.1]⟩,
        le_max_right _ _⟩

theorem phi_box {t0 : ℤ} {t : ℝ} (h0 : 0 ≤ val t0) (ht : val t0 ≤ t) :
        phi t ≤ val (mulUp PHI0 (expUpN (halfUp (-(mulDn t0 t0))))) := by
    refine le_trans ?_ (le_mulUp _ _)
    have e := le_expUpN (halfUp (-(mulDn t0 t0)))
    have h1 := le_halfUp (-(mulDn t0 t0))
    rw [val_neg] at h1
    have h2 := mulDn_le t0 t0
    have h3 : val t0 * val t0 ≤ t^2 := by nlinarith
    have m : exp ((0^2 - t^2)/2) ≤ val (expUpN (halfUp (-(mulDn t0 t0)))) :=
        (exp_le_exp.2 (by linarith)).trans e
    rw [phi_shift t 0]
    exact mul_le_mul phi0_le m (exp_pos _).le ((phi_pos 0).le.trans phi0_le)

theorem boxOK_sound {S : Side} {t0 t1 x0 x1 : ℤ} {gs ds : List ℤ} {Dmin G V cut loss t x : ℝ}
        (h : boxOK S t0 t1 x0 x1 gs ds = true) (hS : S.ok = true)
        (H : S.Holds Dmin G V cut loss)
        (ht : t ∈ Icc (val t0) (val t1)) (hx : x ∈ Icc (val x0) (val x1)) :
        paid loss (sideScore t x (max Dmin (G + max x 0)) G V cut) := by
    obtain ⟨g0, v0, c0, l0, sg0, sd1, csd, h2V, hcG⟩ := Side.ok_sound hS
    obtain ⟨hD0, hm, hml⟩ := Box.mk'_sound (t0 := t0) (t1 := t1) H.G H.D hx
    unfold boxOK at h
    dsimp only at h
    rw [Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨t00, t01, -, -, x11⟩, h⟩ := h
    set B := Box.mk' S t0 t1 x0 x1
    set D := max Dmin (G + max x 0)
    set f := sideScore t x D G V cut
    set E := expUpN (-(mulDn S.SD S.Glo))
    set ph := mulUp PHI0 (expUpN (halfUp (-(mulDn t0 t0))))
    cases e1 : gainChain S B 0 gs <;> cases e2 : debitChain S B 0 ds <;>
        cases e3 : gainVal S B S.SG <;>
        simp only [e1, e2, e3, Bool.false_eq_true, decide_eq_true_eq] at h
    rename_i g d v
    obtain ⟨hv, hpay⟩ := h
    have htB : t ∈ Icc (val B.t0) (val B.t1) := ht
    have hxB : x ∈ Icc (val B.x0) (val B.x1) := hx
    have ht0 : 0 ≤ val B.t0 := val_nonneg t00
    have hG0 : 0 ≤ G := g0.trans H.G.1
    have hV0 : 0 ≤ V := v0.trans H.V.1
    have hGD : G ≤ D - x := by linarith [le_max_right Dmin (G + max x 0), le_max_left x 0]
    have φ0 := (phi_pos t).le
    -- the four regions
    obtain ⟨-, NG⟩ := gainChain_sound (V := V) (cut := cut) H.G.1 g0 hxB hD0 htB ht0 gs 0 g e1
        (by simp)
    obtain ⟨-, ND⟩ := debitChain_sound (G := G) htB hxB hm hml g0 H.V v0 H.cut c0
        (hcG cut H.cut.1) ds 0 d e2 (by simp)
    rw [val_zero, add_zero] at NG
    rw [val_zero, sub_zero] at ND
    have NT : Net f (Ici (t + val S.SG)) (val v * 0) :=
        Net.pos measurableSet_Ici (val_nonneg hv) (fun z hz => by
            have := gainVal_sound (V := V) (cut := cut) (s := z - t) e3 H.G.1 g0 hxB hD0 htB.1
                (by linarith [mem_Ici.1 hz])
            rwa [show t + (z - t) = z by ring] at this) measureReal_nonneg
    have ht1 : 0 ≤ val t1 := by linarith [val_nonneg t00, ht.1, ht.2]
    have Er0 : 0 ≤ val E := (exp_pos _).le.trans (le_expUpN _)
    have A0 : 0 ≤ val B.mhi + val t1 * V := by
        have : 0 ≤ val t1 * V := mul_nonneg ht1 hV0
        linarith [hm.2]
    have hE : exp (-(val S.SD * G)) ≤ val E := by
        refine (exp_le_exp.2 ?_).trans (le_expUpN _)
        rw [val_neg]
        have := (mulDn_le S.SD S.Glo).trans
            (mul_le_mul_of_nonneg_left H.G.1 (by linarith : 0 ≤ val S.SD))
        linarith
    have h2V' : 2 * V ≤ val S.SD * G^2 := by
        have := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ g0 H.G.1 2)
            (by linarith : 0 ≤ val S.SD)
        linarith [H.V.2]
    have hx1 : x ≤ 1 := by have := val_le x11; rw [val_one] at this; linarith [hx.2]
    have NF := Net.quartic (f := f) (A := Iio (t - val S.SD)) measurableSet_Iio
        (mul_nonneg Er0 (by linarith : 0 ≤ 3*(val B.mhi + val t1 * V) + 2*V))
        (mul_nonneg Er0 (by linarith : 0 ≤ 2*(val B.mhi + val t1 * V) + 3*V)) (mul_nonneg Er0 hV0)
        (fun z hz => far_debit (E := val E) (A := val B.mhi + val t1 * V) (z := z)
            (by linarith [mem_Iio.1 hz]) sd1 (H.cut.2.trans csd) hx1 hV0 hG0
            hGD hm.2 h2V' hE ht.2 ht1 le_rfl)
    -- glue
    have N1 := NF.union ND ((Iio_disjoint_Ici le_rfl).mono_right Ico_subset_Ici_self)
        measurableSet_Ico
    rw [Iio_union_Ico_eq_Iio (by linarith)] at N1
    have N2 := N1.union NG ((Iio_disjoint_Ici le_rfl).mono_right Ico_subset_Ici_self)
        measurableSet_Ico
    rw [Iio_union_Ico_eq_Iio (by linarith)] at N2
    have N3 := N2.union NT (Iio_disjoint_Ici le_rfl) measurableSet_Ici
    rw [Iio_union_Ici] at N3
    refine Net.paid (N3.mono ?_) (l0.trans H.loss)
    -- the arithmetic
    have hp := val_le hpay
    rw [val_add] at hp
    have far1 := le_mulUp E (5*(B.mhi + mulUp t1 S.Vhi) + 8*S.Vhi)
    rw [val_add, val_zmul, val_zmul, val_add] at far1
    push_cast at far1
    have far2 : val t1 * V ≤ val (mulUp t1 S.Vhi) :=
        (mul_le_mul_of_nonneg_left H.V.2 ht1).trans (le_mulUp _ _)
    have far3 := mul_le_mul_of_nonneg_left
        (show 5*(val B.mhi + val t1 * V) + 8*V ≤
            5*(val B.mhi + val (mulUp t1 S.Vhi)) + 8*val S.Vhi by linarith [H.V.2]) Er0
    have pu := le_mulUp ph (max 0 (-(g + d)))
    rw [val_max, val_zero, val_neg, val_add] at pu
    have pp := mul_le_mul_of_nonneg_right (phi_box (t := t) (val_nonneg t00) ht.1)
        (le_max_left 0 (-(val g + val d)))
    have pd := mul_le_mul_of_nonneg_left (le_max_right 0 (-(val g + val d))) φ0
    linarith [H.loss]

/-- A checked certificate pays on its whole root box. -/
theorem Cert.check_sound {S : Side} (hS : S.ok = true) {Dmin G V cut loss : ℝ}
        (H : S.Holds Dmin G V cut loss) :
        ∀ (c : Cert) (t0 t1 x0 x1 : ℤ), c.check S t0 t1 x0 x1 = true →
            ∀ t x, t ∈ Icc (val t0) (val t1) → x ∈ Icc (val x0) (val x1) →
                paid loss (sideScore t x (max Dmin (G + max x 0)) G V cut) := by
    intro c
    induction c with
    | box gs ds => intro t0 t1 x0 x1 h t x ht hx; exact boxOK_sound h hS H ht hx
    | splitT m l r ihl ihr =>
        intro t0 t1 x0 x1 h t x ht hx
        simp only [Cert.check, Bool.and_eq_true] at h
        by_cases hm : t ≤ val m
        · exact ihl _ _ _ _ h.1 t x ⟨ht.1, hm⟩ hx
        · exact ihr _ _ _ _ h.2 t x ⟨(not_le.1 hm).le, ht.2⟩ hx
    | splitX m l r ihl ihr =>
        intro t0 t1 x0 x1 h t x ht hx
        simp only [Cert.check, Bool.and_eq_true] at h
        by_cases hm : x ≤ val m
        · exact ihl _ _ _ _ h.1 t x ht ⟨hx.1, hm⟩
        · exact ihr _ _ _ _ h.2 t x ht ⟨(not_le.1 hm).le, hx.2⟩

/-! ### Tail -/

theorem maxDrop_le {c B cap : ℝ} {free : Bool} (hc : 0 < c) :
        maxDrop c B cap free ≤ B^2/(2*c) := by
    have key : ∀ u : ℝ, u*(B - c*u/2) ≤ B^2/(2*c) := fun u => by
        have e : B^2/(2*c) - u*(B - c*u/2) = (B - c*u)^2/(2*c) := by field_simp; ring
        have : 0 ≤ (B - c*u)^2/(2*c) := by positivity
        linarith
    unfold maxDrop
    exact key _

/-- Close below `t` the debit is at most `z²`. -/
theorem near_debit {t x D G V cut z : ℝ} (hz : 5 ≤ z) (hzt : z < t) :
        -sideScore t x D G V cut z ≤ z^2 := by
    unfold sideScore
    rw [if_neg (by linarith)]
    dsimp only
    rw [neg_neg]
    have c0 : 0 < z^2 - 1 := by nlinarith
    refine (maxDrop_le c0).trans ?_
    set a := max (-1) (x - (t - z)*V)
    have a1 : -1 ≤ a := le_max_left _ _
    have m1 : -(z^2 - 1) ≤ min ((z^2 - 1)*a) (z^2 - 1) := le_min (by nlinarith) (by linarith)
    have B0 : 0 ≤ penalty z a := le_max_left _ _
    have B1 : penalty z a ≤ z^2 + 2*z - 1 := by
        unfold penalty; exact max_le (by nlinarith) (by linarith)
    have B2 := pow_le_pow_left₀ B0 B1 2
    have p : 0 ≤ z^2 * (z - 5) * (z + 1) := by
        have := sq_nonneg z; apply mul_nonneg (mul_nonneg this (by linarith)) (by linarith)
    rw [div_le_iff₀ (by linarith)]
    nlinarith

theorem Net.dom {f q : ℝ → ℝ} {A : Set ℝ} (hA : MeasurableSet A) (hq : ∀ z, 0 ≤ q z)
        (hi : Integrable q noise) (h : ∀ z ∈ A, -f z ≤ q z) :
        Net f A (-(∫ z, q z ∂noise)) := by
    have I0 : 0 ≤ ∫ z, q z ∂noise := integral_nonneg hq
    refine ⟨0, ∫ z, q z ∂noise, le_rfl, I0, by linarith, by simp, ?_⟩
    calc _ ≤ ∫⁻ z in A, ENNReal.ofReal (q z) ∂noise :=
            setLIntegral_mono' hA fun z hz => ENNReal.ofReal_le_ofReal (h z hz)
        _ ≤ ∫⁻ z, ENNReal.ofReal (q z) ∂noise := setLIntegral_le_lintegral _ _
        _ = _ := (ofReal_integral_eq_lintegral_ofReal hi (ae_of_all _ hq)).symm

theorem gm_dfact (j : ℕ) : gm (2*j + 2) = dfact (2*j + 1) := by
    induction j with
    | zero => simp [gm, dfact]
    | succ j ih =>
        rw [show 2*(j+1) + 2 = (2*j + 2) + 2 by ring, gm, ih,
            show 2*(j+1) + 1 = (2*j + 1) + 2 by ring, dfact]
        push_cast; ring

theorem le_powUp {r : ℤ} (hr : 0 ≤ val r) : ∀ n, (val r)^n ≤ val (powUp r n)
    | 0 => by simp [powUp, val_one]
    | n + 1 => by
        rw [powUp, pow_succ']
        exact (mul_le_mul_of_nonneg_left (le_powUp hr n) hr).trans (le_mulUp _ _)

/-- The `t/3`-far debit bound is worst at `t = T`. -/
theorem far_tail {t T G V m : ℝ} (hT : T ≤ t) (hT0 : 0 ≤ T) (hG : 0 ≤ G) (hm : 0 ≤ m)
        (hV : 0 ≤ V) (h15 : 15*V ≤ 5*m*G) :
        exp (-(t/3*G)) * (5*(m + t*V) + 8*V) ≤ exp (-(T/3*G)) * (5*m + 5*T*V + 8*V) := by
    have c0 : 0 ≤ 5*m + 5*T*V + 8*V := by positivity
    have u0 : 0 ≤ t - T := by linarith
    have e1 : exp (-(t/3*G)) = exp (-(T/3*G)) * exp (-((t - T)/3*G)) := by
        rw [← exp_add]; ring_nf
    have p1 := mul_le_mul_of_nonneg_left (add_one_le_exp ((t - T)/3*G)) c0
    have p2 := mul_le_mul_of_nonneg_right h15 u0
    have p3 : 5*m*G*(t - T) ≤ (5*m + 5*T*V + 8*V)*G*(t - T) :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (by nlinarith) hG) u0
    rw [e1, mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ (exp_pos _).le
    rw [exp_neg, inv_mul_le_iff₀ (exp_pos _)]
    linarith

/-- Past `T` a passing `tailOK` pays outright. -/
theorem tailOK_sound {S : Side} {T x0 x1 r : ℤ} {j : ℕ} {Dmin G V cut loss t x : ℝ}
        (h : tailOK S T x0 x1 r j = true) (hS : S.ok = true) (H : S.Holds Dmin G V cut loss)
        (ht : val T ≤ t) (hx : x ∈ Icc (val x0) (val x1)) :
        paid loss (sideScore t x (max Dmin (G + max x 0)) G V cut) := by
    obtain ⟨g0, v0, -, l0, -, -, -, -, -⟩ := Side.ok_sound hS
    obtain ⟨hD0, hm, -⟩ := Box.mk'_sound (t0 := T) (t1 := T) H.G H.D hx
    unfold tailOK at h
    dsimp only at h
    rw [Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨hT, x11, r0, hr, hcT, h6V, h15⟩, h⟩ := h
    set B := Box.mk' S T T x0 x1
    set D := max Dmin (G + max x 0)
    set f := sideScore t x D G V cut
    set E := expUpN (-(mulDn (T / 3) S.Glo))
    cases e3 : gainVal S B 0 <;>
        simp only [e3, Bool.false_eq_true, decide_eq_true_eq] at h
    rename_i v
    obtain ⟨hv, hpay⟩ := h
    have hxB : x ∈ Icc (val B.x0) (val B.x1) := hx
    have hG0 : 0 ≤ G := g0.trans H.G.1
    have hV0 : 0 ≤ V := v0.trans H.V.1
    have hGD : G ≤ D - x := by linarith [le_max_right Dmin (G + max x 0), le_max_left x 0]
    have m0 : 0 ≤ val B.mhi := by linarith [hm.2]
    have T75 : 15 ≤ 2 * val T := by
        have := val_le hT; rw [val_zmul, val_zmul, val_one] at this; push_cast at this; linarith
    have T0 : 0 ≤ T := by
        by_contra! n; linarith [val_pos (neg_pos.2 n), val_neg T]
    have hx1 : x ≤ 1 := by have := val_le x11; rw [val_one] at this; linarith [hx.2]
    -- far: `z < 2t/3`
    have h2V : 2*V ≤ t/3 * G^2 := by
        have k1 := (val_le h6V).trans (mulDn_le _ _)
        rw [val_zmul] at k1
        push_cast at k1
        have k2 := mul_le_mul_of_nonneg_left (mulDn_le S.Glo S.Glo) (by linarith : 0 ≤ val T)
        have k3 : val T * (val S.Glo * val S.Glo) ≤ t * G^2 := by
            rw [← sq]
            exact mul_le_mul ht (pow_le_pow_left₀ g0 H.G.1 2) (sq_nonneg _) (by linarith)
        linarith [H.V.2]
    have hcut : cut ≤ t/3 := by
        have := val_le hcT; rw [val_zmul] at this; push_cast at this; linarith [H.cut.2]
    have NF := Net.quartic (f := f) (A := Iio (t - t/3)) measurableSet_Iio
        (mul_nonneg (exp_pos _).le (by nlinarith : 0 ≤ 3*(val B.mhi + t*V) + 2*V))
        (mul_nonneg (exp_pos _).le (by nlinarith : 0 ≤ 2*(val B.mhi + t*V) + 3*V))
        (mul_nonneg (exp_pos _).le hV0)
        (fun z hz => far_debit (SD := t/3) (E := exp (-(t/3*G))) (A := val B.mhi + t*V)
            (z := z) (by linarith [mem_Iio.1 hz]) (by linarith) hcut hx1 hV0 hG0 hGD hm.2 h2V
            le_rfl le_rfl (by linarith) le_rfl)
    -- near: `2t/3 ≤ z < t`
    have r0' : 0 ≤ val r := val_nonneg r0
    have rT : 3/2 ≤ val T * val r := by
        have k1 := val_le hr
        rw [val_zmul, val_zmul, val_one] at k1
        push_cast at k1
        linarith [mulDn_le T r]
    have ND := Net.dom (f := f) (q := fun z => val r^(2*j) * z^(2*j + 2))
        (A := Ico (t - t/3) t) measurableSet_Ico
        (fun z => mul_nonneg (pow_nonneg r0' _) (Even.pow_nonneg ⟨j + 1, by ring⟩ z))
        ((noise_integrable_pow (2*j + 2)).const_mul _) (fun z hz => by
            have z5 : 5 ≤ z := by linarith [hz.1]
            have rz : 1 ≤ val r * z := by
                have := mul_le_mul_of_nonneg_left (show 2 * val T / 3 ≤ z by linarith [hz.1]) r0'
                linarith
            have := one_le_pow₀ (n := 2*j) rz
            have e : val r^(2*j) * z^(2*j + 2) = z^2 * (val r * z)^(2*j) := by ring
            show -f z ≤ val r^(2*j) * z^(2*j + 2)
            rw [e]
            exact (near_debit z5 hz.2).trans (le_mul_of_one_le_right (sq_nonneg z) this))
    rw [MeasureTheory.integral_const_mul, noise_moment, gm_dfact] at ND
    -- gain: `z ≥ t`
    have NT : Net f (Ici t) (val v * 0) :=
        Net.pos measurableSet_Ici (val_nonneg hv) (fun z hz => by
            have := gainVal_sound (V := V) (cut := cut) (s := z - t) e3 H.G.1 g0 hxB hD0 ht
                (by rw [val_zero]; linarith [mem_Ici.1 hz])
            rwa [show t + (z - t) = z by ring] at this) measureReal_nonneg
    have N1 := NF.union ND ((Iio_disjoint_Ici le_rfl).mono_right Ico_subset_Ici_self)
        measurableSet_Ico
    rw [Iio_union_Ico_eq_Iio (by linarith)] at N1
    have N2 := N1.union NT (Iio_disjoint_Ici le_rfl) measurableSet_Ici
    rw [Iio_union_Ici] at N2
    refine Net.paid (N2.mono ?_) (l0.trans H.loss)
    -- the arithmetic
    have hp := val_le hpay
    rw [val_add, val_zmul] at hp
    push_cast at hp
    have ft := far_tail ht (by linarith) hG0 m0 hV0 (by
        have := (val_le h15).trans (mulDn_le _ _)
        rw [val_zmul, val_zmul] at this
        push_cast at this
        have := mul_le_mul_of_nonneg_left H.G.1 (by linarith : 0 ≤ 5 * val B.mhi)
        linarith [H.V.2])
    have hE : exp (-(val T/3*G)) ≤ val E := by
        refine (exp_le_exp.2 ?_).trans (le_expUpN _)
        rw [val_neg]
        have d3 := val_ediv_le T (d := 3) (by norm_num)
        push_cast at d3
        have d0 : 0 ≤ val (T / 3) := val_nonneg (Int.ediv_nonneg T0 (by norm_num))
        have k1 := mulDn_le (T / 3) S.Glo
        have k2 := mul_le_mul_of_nonneg_left H.G.1 d0
        have k3 := mul_le_mul_of_nonneg_right d3 hG0
        linarith
    have far1 := le_mulUp E (5*B.mhi + 5*mulUp T S.Vhi + 8*S.Vhi)
    rw [val_add, val_add, val_zmul, val_zmul, val_zmul] at far1
    push_cast at far1
    have far2 : val T * V ≤ val (mulUp T S.Vhi) :=
        (mul_le_mul_of_nonneg_left H.V.2 (by linarith)).trans (le_mulUp _ _)
    have E0 : 0 ≤ val E := (exp_pos _).le.trans (le_expUpN _)
    have far3 := mul_le_mul_of_nonneg_left (show 5*val B.mhi + 5*val T*V + 8*V ≤
        5*val B.mhi + 5*val (mulUp T S.Vhi) + 8*val S.Vhi by linarith [H.V.2]) E0
    have far4 := mul_le_mul_of_nonneg_right hE (by have := mul_nonneg (by linarith : (0:ℝ) ≤ val T) hV0; linarith :
        0 ≤ 5*val B.mhi + 5*val T*V + 8*V)
    have nr := mul_le_mul_of_nonneg_left (le_powUp r0' (2*j))
        (Nat.cast_nonneg (α := ℝ) (dfact (2*j + 1)))
    linarith [H.loss]

/-- `SideOK` from a side record, a certificate for `t ∈ [t0, T]` and a tail past `T`. -/
theorem sideOK_of_cert {S : Side} {c : Cert} {t0 T x0 x1 r : ℤ} {j : ℕ}
        {Dmin G V cut loss xlo xhi : ℝ} (hS : S.ok = true)
        (hc : c.check S t0 T x0 x1 = true) (hT : tailOK S T x0 x1 r j = true)
        (H : S.Holds Dmin G V cut loss) (h19 : val t0 ≤ 1.9) (hxl : val x0 ≤ xlo)
        (hxh : xhi ≤ val x1) : SideOK Dmin G V cut loss xlo xhi := by
    intro t x ht hx
    have hx' : x ∈ Icc (val x0) (val x1) := ⟨hxl.trans hx.1, hx.2.trans hxh⟩
    by_cases h : t ≤ val T
    · exact Cert.check_sound hS H c _ _ _ _ hc t x ⟨h19.trans ht, h⟩ hx'
    · exact tailOK_sound hT hS H (not_le.1 h).le hx'

end Witsenhausen.Anchor.Discharge.SideCheck
