import Discharge.CalLinksBandsMid

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P1D

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

def d0 : SN := ⟨false, 10929488865676⟩
def d1 : SN := ⟨false, 5626386802⟩
def BA : BandData := ⟨⟨true, 3707677714097⟩, 129153932966, ![⟨⟨false, 1096784883256⟩, ⟨false, 1097060174861⟩⟩, ⟨⟨true, 34268037076⟩, ⟨true, 34035209968⟩⟩, ⟨⟨false, 5158470907⟩, ⟨false, 5176402338⟩⟩, ⟨⟨true, 276296936⟩, ⟨true, 272957074⟩⟩, ⟨⟨false, 42674859⟩, ⟨false, 42970204⟩⟩, ⟨⟨true, 2665171⟩, ⟨true, 2615857⟩⟩, ⟨⟨false, 417073⟩, ⟨false, 421787⟩⟩, ⟨⟨true, 28098⟩, ⟨true, 27294⟩⟩, ⟨⟨false, 4387⟩, ⟨false, 4541⟩⟩, ⟨⟨true, 355⟩, ⟨true, 256⟩⟩, ⟨⟨false, 13⟩, ⟨false, 106⟩⟩, ⟨⟨true, 50⟩, ⟨false, 44⟩⟩], ![⟨⟨false, 1099377179983⟩, ⟨false, 1099646092011⟩⟩, ⟨⟨true, 34406346737⟩, ⟨true, 34172188325⟩⟩, ⟨⟨false, 5179877600⟩, ⟨false, 5197923177⟩⟩, ⟨⟨true, 277631427⟩, ⟨true, 274270030⟩⟩, ⟨⟨false, 42884120⟩, ⟨false, 43181487⟩⟩, ⟨⟨true, 2679224⟩, ⟨true, 2629576⟩⟩, ⟨⟨false, 419292⟩, ⟨false, 424040⟩⟩, ⟨⟨true, 28253⟩, ⟨true, 27444⟩⟩, ⟨⟨false, 4413⟩, ⟨false, 4566⟩⟩, ⟨⟨true, 357⟩, ⟨true, 258⟩⟩, ⟨⟨false, 13⟩, ⟨false, 106⟩⟩, ⟨⟨true, 50⟩, ⟨false, 44⟩⟩, ⟨⟨true, 31⟩, ⟨false, 62⟩⟩, ⟨⟨true, 46⟩, ⟨false, 46⟩⟩, ⟨⟨true, 31⟩, ⟨false, 62⟩⟩]⟩
def BB : BandData := ⟨⟨false, 3707677714097⟩, 130315730587, ![⟨⟨false, 1095948497578⟩, ⟨false, 1096636462278⟩⟩, ⟨⟨true, 63155031396⟩, ⟨true, 62933743893⟩⟩, ⟨⟨false, 6409542101⟩, ⟨false, 6438946991⟩⟩, ⟨⟨true, 535998716⟩, ⟨true, 531828199⟩⟩, ⟨⟨false, 57559463⟩, ⟨false, 58073548⟩⟩, ⟨⟨true, 5334539⟩, ⟨true, 5266157⟩⟩, ⟨⟨false, 588405⟩, ⟨false, 596745⟩⟩, ⟨⟨true, 57461⟩, ⟨true, 56333⟩⟩, ⟨⟨false, 6399⟩, ⟨false, 6588⟩⟩, ⟨⟨true, 679⟩, ⟨true, 600⟩⟩, ⟨⟨false, 48⟩, ⟨false, 114⟩⟩, ⟨⟨true, 39⟩, ⟨false, 26⟩⟩], ![⟨⟨false, 1099169927887⟩, ⟨false, 1099853433890⟩⟩, ⟨⟨true, 63423491861⟩, ⟨true, 63200523796⟩⟩, ⟨⟨false, 6438416026⟩, ⟨false, 6468037909⟩⟩, ⟨⟨true, 538671003⟩, ⟨true, 534470497⟩⟩, ⟨⟨false, 57854715⟩, ⟨false, 58372500⟩⟩, ⟨⟨true, 5363313⟩, ⟨true, 5294440⟩⟩, ⟨⟨false, 591629⟩, ⟨false, 600028⟩⟩, ⟨⟨true, 57786⟩, ⟨true, 56651⟩⟩, ⟨⟨false, 6436⟩, ⟨false, 6625⟩⟩, ⟨⟨true, 683⟩, ⟨true, 604⟩⟩, ⟨⟨false, 49⟩, ⟨false, 114⟩⟩, ⟨⟨true, 39⟩, ⟨false, 26⟩⟩, ⟨⟨true, 22⟩, ⟨false, 43⟩⟩, ⟨⟨true, 32⟩, ⟨false, 32⟩⟩, ⟨⟨true, 22⟩, ⟨false, 43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false, 11178036714382⟩, ⟨false, 11206467815529⟩⟩

end Witsenhausen.Anchor.Discharge.CalFixed.P1D
