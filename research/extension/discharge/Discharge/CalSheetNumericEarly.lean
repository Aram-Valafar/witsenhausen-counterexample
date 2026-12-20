import Discharge.CalEarly.NumPrice
import Discharge.CalEarly.NumCenter
import Discharge.CalEarly.NumTie0
import Discharge.CalEarly.NumTie1
import Discharge.CalEarly.NumTie2
import Discharge.CalEarly.NumTie3
import Discharge.CalEarly.NumTie4
import Discharge.CalEarly.NumTie5
import Discharge.CalEarly.NumTie6
import Discharge.CalEarly.NumTie7
import Discharge.CalLinksEarly

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Early

open Tabulate

theorem early_accepts : earlyScheme.accepts earlyData := by
    refine ⟨early_price,?_,center,?_⟩
    · intro l j
      cases l <;> fin_cases j
      · exact bound5
      · exact bound6
      · exact bound7
      · exact bound2
      · exact bound1
      · exact bound0
    intro l
    cases l
    · exact bound4
    · exact bound3

theorem verified : Reflection.Half 39 earlyScheme id receipts :=
    ⟨recorded,early_accepts⟩

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Early

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric

open Cal

theorem early_numeric :
        ∀ e, (∀ l, RankBox e l) → Moving e →
            Numeric (early e) earlyWeights (earlyDelta e) 7 true 2e-12
                (earlyFloor + 1.058e-7*(midpoint e.toFirst)^2)
                (Board.endCost Endpoint.early e.moving) :=
    early_of_records Early.verified
        (Short.all_matrices (fun z => (Short.checked z).1) fun e h k j =>
            ⟨CalLinksEarly.early_avgA e h k j,CalLinksEarly.early_avgB e h k j⟩)

end Witsenhausen.Anchor.Discharge.CalSheetNumeric
