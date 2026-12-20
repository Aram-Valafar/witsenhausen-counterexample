import Discharge.CalLinksBandsMid

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P2Z1D

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

def d0 : SN := ⟨false, 18526667905196⟩
def d1 : SN := ⟨false, 5899783586⟩
def BA : BandData := ⟨⟨true, 3889568510929⟩, 130292286359, ![⟨⟨false, 1096211588766⟩, ⟨false, 1096370325998⟩⟩, ⟨⟨true, 63145850965⟩, ⟨true, 62980894090⟩⟩, ⟨⟨false, 6417365956⟩, ⟨false, 6436257692⟩⟩, ⟨⟨true, 535746072⟩, ⟨true, 532924242⟩⟩, ⟨⟨false, 57714472⟩, ⟨false, 58033027⟩⟩, ⟨⟨true, 5329810⟩, ⟨true, 5286835⟩⟩, ⟨⟨false, 591172⟩, ⟨false, 596118⟩⟩, ⟨⟨true, 57408⟩, ⟨true, 56665⟩⟩, ⟨⟨false, 6420⟩, ⟨false, 6612⟩⟩, ⟨⟨true, 708⟩, ⟨true, 573⟩⟩, ⟨⟨false, 24⟩, ⟨false, 153⟩⟩, ⟨⟨true, 70⟩, ⟨false, 59⟩⟩], ![⟨⟨false, 1099435798836⟩, ⟨false, 1099587461946⟩⟩, ⟨⟨true, 63414336683⟩, ⟨true, 63248072820⟩⟩, ⟨⟨false, 6446302474⟩, ⟨false, 6465343580⟩⟩, ⟨⟨true, 538417600⟩, ⟨true, 535575318⟩⟩, ⟨⟨false, 58010951⟩, ⟨false, 58331823⟩⟩, ⟨⟨true, 5358562⟩, ⟨true, 5315285⟩⟩, ⟨⟨false, 594418⟩, ⟨false, 599398⟩⟩, ⟨⟨true, 57734⟩, ⟨true, 56983⟩⟩, ⟨⟨false, 6456⟩, ⟨false, 6650⟩⟩, ⟨⟨true, 712⟩, ⟨true, 578⟩⟩, ⟨⟨false, 25⟩, ⟨false, 154⟩⟩, ⟨⟨true, 70⟩, ⟨false, 59⟩⟩, ⟨⟨true, 43⟩, ⟨false, 85⟩⟩, ⟨⟨true, 64⟩, ⟨false, 64⟩⟩, ⟨⟨true, 43⟩, ⟨false, 85⟩⟩]⟩
def BB : BandData := ⟨⟨false, 3889568510929⟩, 133224449214, ![⟨⟨false, 1095185116837⟩, ⟨false, 1095563361574⟩⟩, ⟨⟨true, 85267955715⟩, ⟨true, 85103227468⟩⟩, ⟨⟨false, 8241611950⟩, ⟨false, 8266816222⟩⟩, ⟨⟨true, 798722372⟩, ⟨true, 795132249⟩⟩, ⟨⟨false, 82350947⟩, ⟨false, 82819957⟩⟩, ⟨⟨true, 8514249⟩, ⟨true, 8453152⟩⟩, ⟨⟨false, 905736⟩, ⟨false, 913461⟩⟩, ⟨⟨true, 96955⟩, ⟨true, 95923⟩⟩, ⟨⟨false, 10470⟩, ⟨false, 10654⟩⟩, ⟨⟨true, 1181⟩, ⟨true, 1100⟩⟩, ⟨⟨false, 100⟩, ⟨false, 170⟩⟩, ⟨⟨true, 46⟩, ⟨false, 21⟩⟩], ![⟨⟨false, 1099326081420⟩, ⟨false, 1099697205448⟩⟩, ⟨⟨true, 85668310099⟩, ⟨true, 85501925259⟩⟩, ⟨⟨false, 8282908311⟩, ⟨false, 8308333136⟩⟩, ⟨⟨true, 802990835⟩, ⟨true, 799371645⟩⟩, ⟨⟨false, 82805229⟩, ⟨false, 83277918⟩⟩, ⟨⟨true, 8562845⟩, ⟨true, 8501280⟩⟩, ⟨⟨false, 911001⟩, ⟨false, 918786⟩⟩, ⟨⟨true, 97530⟩, ⟨true, 96492⟩⟩, ⟨⟨false, 10534⟩, ⟨false, 10718⟩⟩, ⟨⟨true, 1189⟩, ⟨true, 1107⟩⟩, ⟨⟨false, 101⟩, ⟨false, 171⟩⟩, ⟨⟨true, 47⟩, ⟨false, 21⟩⟩, ⟨⟨true, 22⟩, ⟨false, 46⟩⟩, ⟨⟨true, 34⟩, ⟨false, 34⟩⟩, ⟨⟨true, 23⟩, ⟨false, 45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false, 67836914291270⟩, ⟨false, 67936151264674⟩⟩

end Witsenhausen.Anchor.Discharge.CalFixed.P2Z1D
