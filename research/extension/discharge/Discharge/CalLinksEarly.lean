import Discharge.CalEarly.Sectors
import Discharge.CalEarly.Fields
import Discharge.CalEarly.P0All
import Discharge.CalEarly.P1All
import Discharge.CalEarly.P2All
import Discharge.CalEarly.P3All

namespace Witsenhausen.Anchor.Discharge.CalLinksEarly

open Set Cal Shape CalEarly CalSheetNumeric

private theorem pairs : AllPairs := by
    intro p θ t hz ht
    fin_cases p
    · exact P0All.pair_ok hz ht
    · exact P1All.pair_ok hz ht
    · exact P2All.pair_ok hz ht
    · exact P3All.pair_ok hz ht

theorem early_debit (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e) (j : Fin 8) :
    let J := (early e).link j
    Cal.debit J.M J.c J.A.P.signal J.B.P.signal J.t ≤ J.rates.K :=
    (link_fields Short.checked pairs e h m j).1

theorem early_avgA (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e) (j : Fin 8) :
    let J := (early e).link j
    J.sign * avg J.hA ∈ Icc J.rates.lowA J.rates.highA :=
    (link_fields Short.checked pairs e h m j).2.1

theorem early_avgB (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e) (j : Fin 8) :
    let J := (early e).link j
    J.sign * avg J.hB ∈ Icc J.rates.lowB J.rates.highB :=
    (link_fields Short.checked pairs e h m j).2.2.1

theorem early_sdA (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e) (j : Fin 8) :
    let J := (early e).link j
    sd J.hA ≤ J.rates.devA :=
    (link_fields Short.checked pairs e h m j).2.2.2.1

theorem early_sdB (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e) (j : Fin 8) :
    let J := (early e).link j
    sd J.hB ≤ J.rates.devB :=
    (link_fields Short.checked pairs e h m j).2.2.2.2

end Witsenhausen.Anchor.Discharge.CalLinksEarly
