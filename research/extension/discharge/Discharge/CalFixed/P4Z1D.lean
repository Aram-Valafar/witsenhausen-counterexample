import Discharge.CalLinksBandsMid

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P4Z1D

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

def d0 : SN := ⟨false, 35132199548953⟩
def d1 : SN := ⟨false, 6681740751⟩
def BA : BandData := ⟨⟨true, 4434781045164⟩, 138163569754, ![⟨⟨false, 1094165599194⟩, ⟨false, 1094402787955⟩⟩, ⟨⟨true, 102100512729⟩, ⟨true, 102019595613⟩⟩, ⟨⟨false, 10418628851⟩, ⟨false, 10431994971⟩⟩, ⟨⟨true, 1094681820⟩, ⟨true, 1092725381⟩⟩, ⟨⟨false, 117860116⟩, ⟨false, 118128831⟩⟩, ⟨⟨true, 12916365⟩, ⟨true, 12880396⟩⟩, ⟨⟨false, 1429372⟩, ⟨false, 1434122⟩⟩, ⟨⟨true, 160488⟩, ⟨true, 159830⟩⟩, ⟨⟨false, 18038⟩, ⟨false, 18166⟩⟩, ⟨⟨true, 2085⟩, ⟨true, 2023⟩⟩, ⟨⟨false, 214⟩, ⟨false, 269⟩⟩, ⟨⟨true, 52⟩, ⟨false, 1⟩⟩], ![⟨⟨false, 1099394713542⟩, ⟨false, 1099628554443⟩⟩, ⟨⟨true, 102649406372⟩, ⟨true, 102567636811⟩⟩, ⟨⟨false, 10477744880⟩, ⟨false, 10491232098⟩⟩, ⟨⟨true, 1101159340⟩, ⟨true, 1099186368⟩⟩, ⟨⟨false, 118577158⟩, ⟨false, 118848067⟩⟩, ⟨⟨true, 12996845⟩, ⟨true, 12960590⟩⟩, ⟨⟨false, 1438432⟩, ⟨false, 1443220⟩⟩, ⟨⟨true, 161522⟩, ⟨true, 160858⟩⟩, ⟨⟨false, 18155⟩, ⟨false, 18285⟩⟩, ⟨⟨true, 2098⟩, ⟨true, 2036⟩⟩, ⟨⟨false, 216⟩, ⟨false, 270⟩⟩, ⟨⟨true, 52⟩, ⟨false, 1⟩⟩, ⟨⟨true, 16⟩, ⟨false, 37⟩⟩, ⟨⟨true, 26⟩, ⟨false, 26⟩⟩, ⟨⟨true, 18⟩, ⟨false, 35⟩⟩]⟩
def BB : BandData := ⟨⟨false, 4434781045164⟩, 122107086676, ![⟨⟨false, 1094897416128⟩, ⟨false, 1095428417932⟩⟩, ⟨⟨true, 94585861529⟩, ⟨true, 94455980870⟩⟩, ⟨⟨false, 8668280090⟩, ⟨false, 8687268040⟩⟩, ⟨⟨true, 818219029⟩, ⟨true, 815765121⟩⟩, ⟨⟨false, 78397612⟩, ⟨false, 78696643⟩⟩, ⟨⟨true, 7668423⟩, ⟨true, 7633057⟩⟩, ⟨⟨false, 751989⟩, ⟨false, 756111⟩⟩, ⟨⟨true, 75171⟩, ⟨true, 74674⟩⟩, ⟨⟨false, 7464⟩, ⟨false, 7546⟩⟩, ⟨⟨true, 772⟩, ⟨true, 736⟩⟩, ⟨⟨false, 65⟩, ⟨false, 96⟩⟩, ⟨⟨true, 22⟩, ⟨false, 8⟩⟩], ![⟨⟨false, 1099248241931⟩, ⟨false, 1099775076730⟩⟩, ⟨⟨true, 94995851487⟩, ⟨true, 94864898623⟩⟩, ⟨⟨false, 8707580644⟩, ⟨false, 8726703416⟩⟩, ⟨⟨true, 822061905⟩, ⟨true, 819591745⟩⟩, ⟨⟨false, 78774622⟩, ⟨false, 79075561⟩⟩, ⟨⟨true, 7706089⟩, ⟨true, 7670503⟩⟩, ⟨⟨false, 755737⟩, ⟨false, 759884⟩⟩, ⟨⟨true, 75551⟩, ⟨true, 75051⟩⟩, ⟨⟨false, 7502⟩, ⟨false, 7585⟩⟩, ⟨⟨true, 776⟩, ⟨true, 740⟩⟩, ⟨⟨false, 65⟩, ⟨false, 96⟩⟩, ⟨⟨true, 22⟩, ⟨false, 8⟩⟩, ⟨⟨true, 10⟩, ⟨false, 20⟩⟩, ⟨⟨true, 15⟩, ⟨false, 15⟩⟩, ⟨⟨true, 10⟩, ⟨false, 20⟩⟩]⟩
def M_iv : Iv := ⟨⟨false, 9126239405981853⟩, ⟨false, 9136130194825531⟩⟩

end Witsenhausen.Anchor.Discharge.CalFixed.P4Z1D
