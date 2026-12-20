import Discharge.CalLinksBandsMid

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P4Z5D

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

def d0 : SN := ⟨false, 35132199521506⟩
def d1 : SN := ⟨false, 6681944226⟩
def BA : BandData := ⟨⟨true, 4434987654284⟩, 138168401186, ![⟨⟨false, 1094164606904⟩, ⟨false, 1094401907939⟩⟩, ⟨⟨true, 102112743015⟩, ⟨true, 102031842158⟩⟩, ⟨⟨false, 10420493051⟩, ⟨false, 10433856518⟩⟩, ⟨⟨true, 1094943602⟩, ⟨true, 1092987524⟩⟩, ⟨⟨false, 117893729⟩, ⟨false, 118162403⟩⟩, ⟨⟨true, 12920650⟩, ⟨true, 12884686⟩⟩, ⟨⟨false, 1429905⟩, ⟨false, 1434654⟩⟩, ⟨⟨true, 160554⟩, ⟨true, 159897⟩⟩, ⟨⟨false, 18046⟩, ⟨false, 18174⟩⟩, ⟨⟨true, 2085⟩, ⟨true, 2024⟩⟩, ⟨⟨false, 215⟩, ⟨false, 269⟩⟩, ⟨⟨true, 52⟩, ⟨false, 1⟩⟩], ![⟨⟨false, 1099394655255⟩, ⟨false, 1099628612743⟩⟩, ⟨⟨true, 102661767950⟩, ⟨true, 102580015045⟩⟩, ⟨⟨false, 10479625963⟩, ⟨false, 10493110485⟩⟩, ⟨⟨true, 1101423271⟩, ⟨true, 1099450664⟩⟩, ⟨⟨false, 118611039⟩, ⟨false, 118881908⟩⟩, ⟨⟨true, 13001164⟩, ⟨true, 12964913⟩⟩, ⟨⟨false, 1438969⟩, ⟨false, 1443756⟩⟩, ⟨⟨true, 161589⟩, ⟨true, 160925⟩⟩, ⟨⟨false, 18163⟩, ⟨false, 18293⟩⟩, ⟨⟨true, 2099⟩, ⟨true, 2037⟩⟩, ⟨⟨false, 216⟩, ⟨false, 270⟩⟩, ⟨⟨true, 52⟩, ⟨false, 1⟩⟩, ⟨⟨true, 16⟩, ⟨false, 37⟩⟩, ⟨⟨true, 26⟩, ⟨false, 26⟩⟩, ⟨⟨true, 18⟩, ⟨false, 35⟩⟩]⟩
def BB : BandData := ⟨⟨false, 4434987654284⟩, 121984532736, ![⟨⟨false, 1094907365531⟩, ⟨false, 1095437968242⟩⟩, ⟨⟨true, 94475096353⟩, ⟨true, 94345261103⟩⟩, ⟨⟨false, 8648880342⟩, ⟨false, 8667845515⟩⟩, ⟨⟨true, 815528435⟩, ⟨true, 813079778⟩⟩, ⟨⟨false, 78059070⟩, ⟨false, 78357168⟩⟩, ⟨⟨true, 7627512⟩, ⟨true, 7592292⟩⟩, ⟨⟨false, 747214⟩, ⟨false, 751316⟩⟩, ⟨⟨true, 74619⟩, ⟨true, 74125⟩⟩, ⟨⟨false, 7401⟩, ⟨false, 7483⟩⟩, ⟨⟨true, 765⟩, ⟨true, 729⟩⟩, ⟨⟨false, 64⟩, ⟨false, 95⟩⟩, ⟨⟨true, 22⟩, ⟨false, 8⟩⟩], ![⟨⟨false, 1099248445308⟩, ⟨false, 1099774873255⟩⟩, ⟨⟨true, 94883736123⟩, ⟨true, 94752830895⟩⟩, ⟨⟨false, 8688011002⟩, ⟨false, 8707110583⟩⟩, ⟨⟨true, 819350790⟩, ⟨true, 816885947⟩⟩, ⟨⟨false, 78433685⟩, ⟨false, 78733681⟩⟩, ⟨⟨true, 7664901⟩, ⟨true, 7629462⟩⟩, ⟨⟨false, 750931⟩, ⟨false, 755057⟩⟩, ⟨⟨true, 74996⟩, ⟨true, 74498⟩⟩, ⟨⟨false, 7439⟩, ⟨false, 7521⟩⟩, ⟨⟨true, 769⟩, ⟨true, 733⟩⟩, ⟨⟨false, 64⟩, ⟨false, 95⟩⟩, ⟨⟨true, 22⟩, ⟨false, 8⟩⟩, ⟨⟨true, 10⟩, ⟨false, 20⟩⟩, ⟨⟨true, 15⟩, ⟨false, 15⟩⟩, ⟨⟨true, 10⟩, ⟨false, 20⟩⟩]⟩
def M_iv : Iv := ⟨⟨false, 9148752629339502⟩, ⟨false, 9158667836365039⟩⟩

end Witsenhausen.Anchor.Discharge.CalFixed.P4Z5D
