import Discharge.CenterStepsCert.Ranges
import Discharge.CenterStepsCert.Side

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

open CGrid CenterTable

set_option maxHeartbeats 3000000

private theorem meet_spec {f : ℕ → ℕ} {k : ℕ} (h : (meet4 f).testBit k = true)
        (x : Corner) : (f x.val).testBit k = true := by
    change (((f 0 &&& f 1) &&& (f 2 &&& f 3)).testBit k) = true at h
    simp only [Nat.testBit_and, Bool.and_eq_true] at h
    fin_cases x
    · exact h.1.1
    · exact h.1.2
    · exact h.2.1
    exact h.2.2

private theorem cover_spec {f : ℕ → ℕ} {goal k n : ℕ}
        (h : (cover goal f n).testBit k = true) : ∃ p < n, (f p).testBit k = true := by
    induction n with
    | zero => simp [cover] at h
    | succ n ih =>
        have old (h : (cover goal f n).testBit k = true) : ∃ p < n+1, (f p).testBit k = true := by
            obtain ⟨p, hp, he⟩ := ih h
            exact ⟨p, by omega, he⟩
        unfold cover at h
        dsimp only at h
        split at h
        · exact old h
        change (cover goal f n ||| (goal &&& f n)).testBit k = true at h
        rw [Nat.testBit_or, Nat.testBit_and, Bool.or_eq_true, Bool.and_eq_true] at h
        exact h.elim old fun hp => ⟨n, by omega, hp.2⟩

private theorem short_eq (i j : Cell) (d : ℕ) (hd : i.i.val + d = j.i.val) :
        short d i.j.val j.j.val = D.short i j := by
    apply Bool.eq_iff_iff.mpr
    rw [short, Nat.ble_eq, D_short_iff, (rowSpecFlat_spec i.j.val i.j.isLt).1.2.2.2.1,
        (rowSpecFlat_spec j.j.val j.j.isLt).1.2.2.2.1,
        show j.i.val - i.i.val = d by omega]
    rfl

private theorem link_spec (H : Inputs) {i j : Cell} (hf : i.follows j)
        {d : ℕ} (hd : i.i.val + d = j.i.val) (hi : j.i.val < 912) (hu : d ≤ 368)
        (x y : Corner)
        (cut : D.short i j = true → goodCut d i.j.val j.j.val x.val y.val = true) :
        let w := linkTerms d i.j.val j.j.val x.val y.val
        ∃ p n, Lane i.i.val w.1 p (budget+budget) ∧ Lane i.i.val w.2 n (budget+budget) ∧
            ((p : ℝ) - n) / (1000000 * 2 ^ 43) ≤ D.link i j x y := by
    have hi' : i.i.val < 912 := by omega
    let c := crossing d i.j.val j.j.val x.val y.val
    unfold linkTerms
    rw [short_eq i j d hd]
    cases hs : D.short i j with
    | true =>
        have valid := cut hs
        have hc : c ≤ 2*d := Nat.ble_eq.mp (both (both valid).1).1
        have l := side_short H false i.j x hi' (n := c) (by omega)
        have r := side_short H true j.j y hi (n := 2*d-c) (by omega)
        rw [← hd] at r
        obtain ⟨p, n, hp, hn, he⟩ := l.join r
        refine ⟨p, n, hp, hn, ?_⟩
        rw [hd] at he
        rw [split_link hf hs x y hd valid]
        rw [← he, Int.cast_sub, Int.cast_natCast, Int.cast_natCast]
    | false =>
        have l := side_long H false i.j x hi' c
        have r := side_long H true j.j y hi (2*d-c)
        rw [← hd] at r
        obtain ⟨p, n, hp, hn, he⟩ := l.join r
        refine ⟨p, n, hp, hn, ?_⟩
        rw [hd] at he
        have out := outRayShiftFast_eq i.i.val (cornerPos x) i.j.val (cornerH x)
            (by fin_cases x <;> decide) i.j.isLt (by fin_cases x <;> decide)
        have inn := outRayShiftFast_eq (Nat.sub 1663 j.i.val) (Nat.sub 1 (cornerPos y))
            j.j.val (cornerH y) (by fin_cases y <;> decide) j.j.isLt (by fin_cases y <;> decide)
        change (rayValue false i.j.val x.val i.i.val : ℤ) =
            outRayInt i.i.val (cornerPos x) i.j.val (cornerH x) + 4000000000000 at out
        change (rayValue true j.j.val y.val j.i.val : ℤ) =
            inRayInt j.i.val (cornerPos y) j.j.val (cornerH y) + 4000000000000 at inn
        rw [out, inn] at he
        have hr := congrArg (Int.cast (R := ℝ)) he
        push_cast at hr
        rw [D_link_long_eq hf hs]
        linarith only [hr, outRayInt_le i x, inRayInt_le j y]

private theorem sound (H : Inputs) {i j : Cell} (hf : i.follows j) {d : ℕ}
        (hd : i.i.val + d = j.i.val) (lo : 192 ≤ j.i.val) (hi : j.i.val < 912)
        (hu : d ≤ 368) {Q : NatTree} (hq : Prices Q d)
        (hb : checkBand Q d i.j.val j.j.val = true) (q : Tag) :
        ∃ p, ∀ x y, D.L j q y ≤ D.L i p x + D.link i j x y + D.Q i j p q x y -
            D.p j q * D.h j y := by
    have marked := H.marked (i := i.i.val) (d := d) (by omega) (by omega)
    have htags := every_spec (both hb).2 q.val q.isLt
    rw [checkTags, Nat.beq_eq] at htags
    rw [← htags] at marked
    obtain ⟨p, hp, ok⟩ := cover_spec marked
    let tag : Tag := ⟨p, hp⟩
    refine ⟨tag, fun x y => ?_⟩
    have xy := meet_spec (meet_spec ok x) y
    have cut (hs : D.short i j = true) : goodCut d i.j.val j.j.val x.val y.val = true := by
        have hc := (both hb).1
        simp only [short_eq i j d hd, hs, Bool.not_true, Bool.false_or] at hc
        exact every_spec (every_spec hc
            x.val x.isLt) y.val y.isLt
    obtain ⟨a, b, ha, hneg, hlink⟩ := link_spec H hf hd hi hu x y cut
    let z := Nat.sub (Nat.add 1 (cornerPos y)) (cornerPos x)
    have hz : z < 3 := by
        have hy : cornerPos y ≤ 1 := by fin_cases y <;> decide
        change 1 + cornerPos y - cornerPos x < 3
        omega
    have hi' : i.i.val < 912 := by omega
    have li := H.price false i.j tag x hi'
    have lj := H.price true j.j q y hi
    rw [← hd] at lj
    have hv := agrees_spec (every_spec (hq tag q) z hz)
        (i := i.i.val) (by change i.i.val < 912 - d; omega)
    have left := ((li.add hv).scale 1000000).add ha
    have right := (lj.move.scale 1000000).add hneg
    have assoc (m a b : ℕ) : Nat.add (Nat.add m a) b = Nat.add m (Nat.add a b) :=
        Nat.add_assoc _ _ _
    unfold passes income at xy
    dsimp only at xy
    rw [assoc] at xy
    have hn := lane_compare (H.bias hi') left right (by decide) (by decide) xy
    simp only [qValue, show Nat.add i.i.val d = j.i.val from hd, hd] at hn
    change 1000000 * (leftShiftNat j.i.val j.j.val q.val y.val +
        phUpInt j.i.val (rowH j.j.val (cornerH y)) q.val) + b ≤
        1000000 * (leftShiftNat i.i.val i.j.val tag.val x.val +
        exactQLb i.i.val j.i.val tag.val q.val z (knot i.i.val j.i.val tag.val q.val)) + a at hn
    have hr := Nat.cast_le (α := ℝ) |>.mpr hn
    push_cast at hr
    rw [D_L_eq_leftShiftNat i hi', D_L_eq_leftShiftNat j hi]
    simp only [Int.cast_natCast]
    unfold z at hr
    linarith only [hr, hlink, D_ph_le_phUpInt j q y,
        exactQLb_le i j tag q x y (knot i.i.val j.i.val tag.val q.val)]

set_option maxRecDepth 8192 in
theorem inputs_of_ranges (hr : RangeOK rowAt 0 58)
        (hs : ∀ kind < 6, RangeOK (sumAt kind) 0 737) : Inputs where
    const := by decide +kernel
    rows := by
        intro r h b
        cases b
        · have e := hr (2*r) (by omega) (by omega)
          unfold rowAt at e
          rw [show Nat.div (2*r) 2 = r by change 2*r/2 = r; omega,
              show Nat.mod (2*r) 2 = 0 by change 2*r%2 = 0; omega] at e
          exact e
        have e := hr (2*r+1) (by omega) (by omega)
        unfold rowAt at e
        rw [show Nat.div (2*r+1) 2 = r by change (2*r+1)/2 = r; omega,
            show Nat.mod (2*r+1) 2 = 1 by change (2*r+1)%2 = 1; omega] at e
        exact e
    sums := by
        intro k hk b n hn
        cases b
        · have e := hs k (by omega) n (by omega) (by omega)
          unfold sumAt at e
          rw [show Nat.mod k 3 = k from Nat.mod_eq_of_lt hk,
              show Nat.ble 3 k = false by
                  rw [Bool.eq_false_iff]
                  exact fun h => hk.not_ge (Nat.ble_eq.mp h)] at e
          exact e
        have e := hs (3+k) (by omega) n (by omega) (by omega)
        unfold sumAt at e
        rw [show Nat.mod (3+k) 3 = k by change (3+k)%3 = k; omega,
            show Nat.ble 3 (3+k) = true by rw [Nat.ble_eq]; omega] at e
        exact e

def GapRange (a b : ℕ) : Prop := ∀ d, a ≤ d → d < b → Verified d

theorem singletonGap {d : ℕ} (h : Verified d) : GapRange d (d+1) := by
    intro k lo hi
    rwa [show k = d by omega]

theorem merge {a b : ℕ} (m : ℕ) (l : GapRange a m) (r : GapRange m b) : GapRange a b := by
    intro d lo hi
    by_cases h : d < m
    · exact l d lo h
    exact r d (by omega) hi

theorem stepL_of (H : Inputs) (G : GapRange 122 369) :
        ∀ i j : Cell, i.follows j → ∀ q, ∃ p, ∀ x y,
        D.L j q y ≤ D.L i p x + D.link i j x y + D.Q i j p q x y - D.p j q * D.h j y := by
    intro i j hf q
    by_cases lo : j.i.val < 192
    · exact stepL_lt_192 i j hf lo q
    by_cases hi : 912 ≤ j.i.val
    · exact stepL_ge_912 i j hf hi q
    by_cases far : 368 < j.i.val - i.i.val
    · exact stepL_far_valid i j hf (by omega) (by omega) far q
    have h : i.i.val + 122 ≤ j.i.val := hf
    let d := j.i.val - i.i.val
    obtain ⟨Q, prices, bands⟩ := G d (by omega) (by omega)
    refine sound H hf (d := d) (Q := Q) (by omega) (by omega) (by omega) (by omega) ?_ ?_ q
    · intro p z
      have e := prices (p.val*12+z.val) (by omega) (by omega)
      unfold pricesAt at e
      rw [show Nat.div (p.val*12+z.val) 12 = p.val by
            change (p.val*12+z.val)/12 = p.val
            omega,
          show Nat.mod (p.val*12+z.val) 12 = z.val by
            change (p.val*12+z.val)%12 = z.val
            omega] at e
      exact e
    have e := bands (i.j.val*29+j.j.val) (by omega) (by omega)
    unfold bandsAt at e
    rw [show Nat.div (i.j.val*29+j.j.val) 29 = i.j.val by
          change (i.j.val*29+j.j.val)/29 = i.j.val
          omega,
        show Nat.mod (i.j.val*29+j.j.val) 29 = j.j.val by
          change (i.j.val*29+j.j.val)%29 = j.j.val
          omega] at e
    exact e

theorem stepR_of (H : Inputs) (G : GapRange 122 369) :
        ∀ i j : Cell, i.follows j → ∀ p, ∃ q, ∀ y x,
        D.R i p x ≤ D.R j q y + D.link i j x y + D.Q i j p q x y - D.p i p * D.h i x :=
    stepR_of_stepL (stepL_of H G)

end Witsenhausen.Anchor.Discharge.CenterStepsCert
