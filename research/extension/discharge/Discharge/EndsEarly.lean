import Discharge.EndsEarlyCore
import Discharge.EndsETot0
import Discharge.EndsETot1
import Discharge.EndsETot2
import Discharge.EndsETot3
import Discharge.EndsETot4
import Discharge.EndsETot5
import Discharge.EndsETot6

/-! The risk of the early pair, bounded on seven phase boxes through the certified model,
and the two endpoint tests of the early board. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor Real MeasureTheory Set

theorem goodE0 : GoodE 0 BdE0 :=
    good_ofG (PE 0) BdE0 (nine_sound (zcE 0) 4) (nine_sound (zcE 0) 3) (28 * Bn) (20 * Bn)
        bandAE0 bandBE0 amaxAE0 amaxBE0 okAE0 okBE0 halfAE0 halfBE0 (kapE 0).1 (kapE 0).2

theorem gaE0 : G BdE0.aA ≤ 0.125 := by
    show G 2214870412107311130 ≤ 0.125; unfold G; rw [Bn_eq]; norm_num

theorem gbE0 : G BdE0.aB ≤ 0.128 := by
    show G 2234745616765972646 ≤ 0.128; unfold G; rw [Bn_eq]; norm_num

theorem goodE1 : GoodE 1 BdE1 :=
    good_ofG (PE 1) BdE1 (nine_sound (zcE 1) 4) (nine_sound (zcE 1) 3) (28 * Bn) (20 * Bn)
        bandAE1 bandBE1 amaxAE1 amaxBE1 okAE1 okBE1 halfAE1 halfBE1 (kapE 1).1 (kapE 1).2

theorem gaE1 : G BdE1.aA ≤ 0.125 := by
    show G 2214869892276394136 ≤ 0.125; unfold G; rw [Bn_eq]; norm_num

theorem gbE1 : G BdE1.aB ≤ 0.128 := by
    show G 2259042431361220479 ≤ 0.128; unfold G; rw [Bn_eq]; norm_num

theorem goodE2 : GoodE 2 BdE2 :=
    good_ofG (PE 2) BdE2 (nine_sound (zcE 2) 4) (nine_sound (zcE 2) 3) (28 * Bn) (20 * Bn)
        bandAE2 bandBE2 amaxAE2 amaxBE2 okAE2 okBE2 halfAE2 halfBE2 (kapE 2).1 (kapE 2).2

theorem gaE2 : G BdE2.aA ≤ 0.125 := by
    show G 2216393505376619643 ≤ 0.125; unfold G; rw [Bn_eq]; norm_num

theorem gbE2 : G BdE2.aB ≤ 0.128 := by
    show G 2324907719949957892 ≤ 0.128; unfold G; rw [Bn_eq]; norm_num

theorem goodE3 : GoodE 3 BdE3 :=
    good_ofG (PE 3) BdE3 (nine_sound (zcE 3) 4) (nine_sound (zcE 3) 3) (28 * Bn) (20 * Bn)
        bandAE3 bandBE3 amaxAE3 amaxBE3 okAE3 okBE3 halfAE3 halfBE3 (kapE 3).1 (kapE 3).2

theorem gaE3 : G BdE3.aA ≤ 0.125 := by
    show G 2214205954172959473 ≤ 0.125; unfold G; rw [Bn_eq]; norm_num

theorem gbE3 : G BdE3.aB ≤ 0.128 := by
    show G 2340952935386549196 ≤ 0.128; unfold G; rw [Bn_eq]; norm_num

theorem goodE4 : GoodE 4 BdE4 :=
    good_ofG (PE 4) BdE4 (nine_sound (zcE 4) 4) (nine_sound (zcE 4) 3) (28 * Bn) (20 * Bn)
        bandAE4 bandBE4 amaxAE4 amaxBE4 okAE4 okBE4 halfAE4 halfBE4 (kapE 4).1 (kapE 4).2

theorem gaE4 : G BdE4.aA ≤ 0.125 := by
    show G 2214871470323781756 ≤ 0.125; unfold G; rw [Bn_eq]; norm_num

theorem gbE4 : G BdE4.aB ≤ 0.128 := by
    show G 2266301958631176007 ≤ 0.128; unfold G; rw [Bn_eq]; norm_num

theorem goodE5 : GoodE 5 BdE5 :=
    good_ofG (PE 5) BdE5 (nine_sound (zcE 5) 4) (nine_sound (zcE 5) 3) (28 * Bn) (20 * Bn)
        bandAE5 bandBE5 amaxAE5 amaxBE5 okAE5 okBE5 halfAE5 halfBE5 (kapE 5).1 (kapE 5).2

theorem gaE5 : G BdE5.aA ≤ 0.125 := by
    show G 2276442633356457761 ≤ 0.125; unfold G; rw [Bn_eq]; norm_num

theorem gbE5 : G BdE5.aB ≤ 0.128 := by
    show G 2329551293380012356 ≤ 0.128; unfold G; rw [Bn_eq]; norm_num

theorem goodE6 : GoodE 6 BdE6 :=
    good_ofG (PE 6) BdE6 (nine_sound (zcE 6) 4) (nine_sound (zcE 6) 3) (28 * Bn) (20 * Bn)
        bandAE6 bandBE6 amaxAE6 amaxBE6 okAE6 okBE6 halfAE6 halfBE6 (kapE 6).1 (kapE 6).2

theorem gaE6 : G BdE6.aA ≤ 0.125 := by
    show G 2292881871004231394 ≤ 0.125; unfold G; rw [Bn_eq]; norm_num

theorem gbE6 : G BdE6.aB ≤ 0.128 := by
    show G 2344640262162425830 ≤ 0.128; unfold G; rw [Bn_eq]; norm_num

theorem early_le (θ : ℝ) (hθ : |θ| < 3/16) (l : Bool) :
        |(if l then EndsRisk.riskEarlyLower θ else EndsRisk.riskEarlyUpper θ) - 0.085739478| ≤
            1e-8 + 0.03 * |θ| := by
    obtain ⟨b, hb, hs⟩ := box_cover (EndsRisk.early_phase hθ l)
    interval_cases b
    · exact early_box goodE0 halfAE0 halfBE0 gaE0 gbE0 totalE0 rfl numE0 l hs
    · exact early_box goodE1 halfAE1 halfBE1 gaE1 gbE1 totalE1 rfl numE1 l hs
    · exact early_box goodE2 halfAE2 halfBE2 gaE2 gbE2 totalE2 rfl numE2 l hs
    · exact early_box goodE3 halfAE3 halfBE3 gaE3 gbE3 totalE3 rfl numE3 l hs
    · exact early_box goodE4 halfAE4 halfBE4 gaE4 gbE4 totalE4 rfl numE4 l hs
    · exact early_box goodE5 halfAE5 halfBE5 gaE5 gbE5 totalE5 rfl numE5 l hs
    · exact early_box goodE6 halfAE6 halfBE6 gaE6 gbE6 totalE6 rfl numE6 l hs

open Cal in
theorem early_lower (e : Extended) (hr : ∀ l, RankBox e l) (hm : Moving e) :
        Endpoint.early.Test (Witsenhausen.Anchor.midpoint e.toFirst) (e.moving true)
            (-(((early e).tile 0).P.signal 0)) ((early e).risk 0 0)
            ((early e).drag 2e-12 0) :=
    EndsRisk.early_lower (fun θ hθ => by simpa using early_le θ hθ true) e hr hm

open Cal in
theorem early_upper (e : Extended) (hr : ∀ l, RankBox e l) (hm : Moving e) :
        Endpoint.early.Test (Witsenhausen.Anchor.midpoint e.toFirst) (e.moving false)
            (((early e).tile (Fin.last 8)).P.signal 1) ((early e).risk (Fin.last 8) 1)
            ((early e).drag 2e-12 (Fin.last 8)) :=
    EndsRisk.early_upper (fun θ hθ => by simpa using early_le θ hθ false) e hr hm

end Witsenhausen.Anchor.Discharge.EndsTM
