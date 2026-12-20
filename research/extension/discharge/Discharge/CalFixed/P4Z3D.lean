import Discharge.CalLinksBandsMid

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P4Z3D

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

def d0 : SN := ⟨false, 35132199562678⟩
def d1 : SN := ⟨false, 6681842490⟩
def BA : BandData := ⟨⟨true, 4434884347822⟩, 138165956686, ![⟨⟨false, 1094165101447⟩, ⟨false, 1094402344097⟩⟩, ⟨⟨true, 102106651539⟩, ⟨true, 102025747556⟩⟩, ⟨⟨false, 10419566247⟩, ⟨false, 10432930121⟩⟩, ⟨⟨true, 1094813382⟩, ⟨true, 1092857262⟩⟩, ⟨⟨false, 117877036⟩, ⟨false, 118145711⟩⟩, ⟨⟨true, 12918520⟩, ⟨true, 12882557⟩⟩, ⟨⟨false, 1429641⟩, ⟨false, 1434390⟩⟩, ⟨⟨true, 160522⟩, ⟨true, 159864⟩⟩, ⟨⟨false, 18042⟩, ⟨false, 18170⟩⟩, ⟨⟨true, 2085⟩, ⟨true, 2024⟩⟩, ⟨⟨false, 215⟩, ⟨false, 268⟩⟩, ⟨⟨true, 52⟩, ⟨false, 1⟩⟩], ![⟨⟨false, 1099394685006⟩, ⟨false, 1099628582985⟩⟩, ⟨⟨true, 102655611198⟩, ⟨true, 102573854944⟩⟩, ⟨⟨false, 10478690767⟩, ⟨false, 10492175718⟩⟩, ⟨⟨true, 1101291983⟩, ⟨true, 1099319331⟩⟩, ⟨⟨false, 118594213⟩, ⟨false, 118865082⟩⟩, ⟨⟨true, 12999017⟩, ⟨true, 12962767⟩⟩, ⟨⟨false, 1438702⟩, ⟨false, 1443490⟩⟩, ⟨⟨true, 161555⟩, ⟨true, 160892⟩⟩, ⟨⟨false, 18159⟩, ⟨false, 18288⟩⟩, ⟨⟨true, 2098⟩, ⟨true, 2037⟩⟩, ⟨⟨false, 216⟩, ⟨false, 270⟩⟩, ⟨⟨true, 52⟩, ⟨false, 1⟩⟩, ⟨⟨true, 16⟩, ⟨false, 37⟩⟩, ⟨⟨true, 26⟩, ⟨false, 26⟩⟩, ⟨⟨true, 18⟩, ⟨false, 35⟩⟩]⟩
def BB : BandData := ⟨⟨false, 4434884347822⟩, 122045777186, ![⟨⟨false, 1094902394194⟩, ⟨false, 1095433189634⟩⟩, ⟨⟨true, 94530503725⟩, ⟨true, 94400651946⟩⟩, ⟨⟨false, 8658582699⟩, ⟨false, 8677558245⟩⟩, ⟨⟨true, 816873573⟩, ⟨true, 814422427⟩⟩, ⟨⟨false, 78228293⟩, ⟨false, 78526840⟩⟩, ⟨⟨true, 7647954⟩, ⟨true, 7612663⟩⟩, ⟨⟨false, 749600⟩, ⟨false, 753711⟩⟩, ⟨⟨true, 74895⟩, ⟨true, 74399⟩⟩, ⟨⟨false, 7433⟩, ⟨false, 7515⟩⟩, ⟨⟨true, 769⟩, ⟨true, 733⟩⟩, ⟨⟨false, 64⟩, ⟨false, 95⟩⟩, ⟨⟨true, 22⟩, ⟨false, 8⟩⟩], ![⟨⟨false, 1099248347757⟩, ⟨false, 1099774970853⟩⟩, ⟨⟨true, 94939818566⟩, ⟨true, 94808895676⟩⟩, ⟨⟨false, 8697798279⟩, ⟨false, 8716908440⟩⟩, ⟨⟨true, 820706182⟩, ⟨true, 818238818⟩⟩, ⟨⟨false, 78604104⟩, ⟨false, 78904555⟩⟩, ⟨⟨true, 7685482⟩, ⟨true, 7649971⟩⟩, ⟨⟨false, 753332⟩, ⟨false, 757469⟩⟩, ⟨⟨true, 75273⟩, ⟨true, 74775⟩⟩, ⟨⟨false, 7471⟩, ⟨false, 7553⟩⟩, ⟨⟨true, 773⟩, ⟨true, 737⟩⟩, ⟨⟨false, 65⟩, ⟨false, 96⟩⟩, ⟨⟨true, 22⟩, ⟨false, 8⟩⟩, ⟨⟨true, 10⟩, ⟨false, 20⟩⟩, ⟨⟨true, 15⟩, ⟨false, 15⟩⟩, ⟨⟨true, 10⟩, ⟨false, 20⟩⟩]⟩
def M_iv : Iv := ⟨⟨false, 9137488717646843⟩, ⟨false, 9147391492803464⟩⟩

end Witsenhausen.Anchor.Discharge.CalFixed.P4Z3D
