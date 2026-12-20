import Discharge.CalLinksBandsMid

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P2Z0D

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

def d0 : SN := ⟨false, 18526667905196⟩
def d1 : SN := ⟨false, 5899682512⟩
def BA : BandData := ⟨⟨true, 3889434163620⟩, 130291141980, ![⟨⟨false, 1096212121658⟩, ⟨false, 1096370769956⟩⟩, ⟨⟨true, 63130280565⟩, ⟨true, 62965284462⟩⟩, ⟨⟨false, 6416394429⟩, ⟨false, 6435286321⟩⟩, ⟨⟨true, 535589429⟩, ⟨true, 532767294⟩⟩, ⟨⟨false, 57702346⟩, ⟨false, 58020888⟩⟩, ⟨⟨true, 5328088⟩, ⟨true, 5285116⟩⟩, ⟨⟨false, 591027⟩, ⟨false, 595972⟩⟩, ⟨⟨true, 57388⟩, ⟨true, 56645⟩⟩, ⟨⟨false, 6418⟩, ⟨false, 6610⟩⟩, ⟨⟨true, 708⟩, ⟨true, 573⟩⟩, ⟨⟨false, 24⟩, ⟨false, 153⟩⟩, ⟨⟨true, 70⟩, ⟨false, 59⟩⟩], ![⟨⟨false, 1099435845137⟩, ⟨false, 1099587415639⟩⟩, ⟨⟨true, 63398687838⟩, ⟨true, 63232384507⟩⟩, ⟨⟨false, 6445324866⟩, ⟨false, 6464366129⟩⟩, ⟨⟨true, 538260100⟩, ⟨true, 535417504⟩⟩, ⟨⟨false, 57998749⟩, ⟨false, 58319613⟩⟩, ⟨⟨true, 5356833⟩, ⟨true, 5313552⟩⟩, ⟨⟨false, 594273⟩, ⟨false, 599252⟩⟩, ⟨⟨true, 57713⟩, ⟨true, 56963⟩⟩, ⟨⟨false, 6455⟩, ⟨false, 6649⟩⟩, ⟨⟨true, 712⟩, ⟨true, 577⟩⟩, ⟨⟨false, 25⟩, ⟨false, 154⟩⟩, ⟨⟨true, 70⟩, ⟨false, 59⟩⟩, ⟨⟨true, 43⟩, ⟨false, 85⟩⟩, ⟨⟨true, 64⟩, ⟨false, 64⟩⟩, ⟨⟨true, 43⟩, ⟨false, 85⟩⟩]⟩
def BB : BandData := ⟨⟨false, 3889434163620⟩, 133221949331, ![⟨⟨false, 1095185833198⟩, ⟨false, 1095563890557⟩⟩, ⟨⟨true, 85256179719⟩, ⟨true, 85091569715⟩⟩, ⟨⟨false, 8240377460⟩, ⟨false, 8265561589⟩⟩, ⟨⟨true, 798552380⟩, ⟨true, 794965199⟩⟩, ⟨⟨false, 82332885⟩, ⟨false, 82801495⟩⟩, ⟨⟨true, 8511974⟩, ⟨true, 8450930⟩⟩, ⟨⟨false, 905491⟩, ⟨false, 913210⟩⟩, ⟨⟨true, 96924⟩, ⟨true, 95893⟩⟩, ⟨⟨false, 10467⟩, ⟨false, 10651⟩⟩, ⟨⟨true, 1181⟩, ⟨true, 1100⟩⟩, ⟨⟨false, 100⟩, ⟨false, 169⟩⟩, ⟨⟨true, 47⟩, ⟨false, 22⟩⟩], ![⟨⟨false, 1099326173262⟩, ⟨false, 1099697113576⟩⟩, ⟨⟨true, 85656448713⟩, ⟨true, 85490183644⟩⟩, ⟨⟨false, 8281664753⟩, ⟨false, 8307069230⟩⟩, ⟨⟨true, 802819698⟩, ⟨true, 799203480⟩⟩, ⟨⟨false, 82787046⟩, ⟨false, 83259328⟩⟩, ⟨⟨true, 8560555⟩, ⟨true, 8499043⟩⟩, ⟨⟨false, 910755⟩, ⟨false, 918532⟩⟩, ⟨⟨true, 97500⟩, ⟨true, 96463⟩⟩, ⟨⟨false, 10530⟩, ⟨false, 10715⟩⟩, ⟨⟨true, 1188⟩, ⟨true, 1107⟩⟩, ⟨⟨false, 100⟩, ⟨false, 170⟩⟩, ⟨⟨true, 47⟩, ⟨false, 22⟩⟩, ⟨⟨true, 22⟩, ⟨false, 46⟩⟩, ⟨⟨true, 34⟩, ⟨false, 34⟩⟩, ⟨⟨true, 23⟩, ⟨false, 45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false, 67755027450295⟩, ⟨false, 67854126622118⟩⟩

end Witsenhausen.Anchor.Discharge.CalFixed.P2Z0D
