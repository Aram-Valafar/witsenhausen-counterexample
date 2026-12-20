import Discharge.CalLinksBandsMid

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P4Z2D

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

def d0 : SN := ⟨false, 35132199562678⟩
def d1 : SN := ⟨false, 6681791621⟩
def BA : BandData := ⟨⟨true, 4434832696017⟩, 138164756694, ![⟨⟨false, 1094165350428⟩, ⟨false, 1094402565379⟩⟩, ⟨⟨true, 102103586932⟩, ⟨true, 102022678049⟩⟩, ⟨⟨false, 10419098743⟩, ⟨false, 10432463434⟩⟩, ⟨⟨true, 1094747738⟩, ⟨true, 1092791504⟩⟩, ⟨⟨false, 117868602⟩, ⟨false, 118137289⟩⟩, ⟨⟨true, 12917445⟩, ⟨true, 12881480⟩⟩, ⟨⟨false, 1429507⟩, ⟨false, 1434257⟩⟩, ⟨⟨true, 160505⟩, ⟨true, 159847⟩⟩, ⟨⟨false, 18040⟩, ⟨false, 18168⟩⟩, ⟨⟨true, 2085⟩, ⟨true, 2023⟩⟩, ⟨⟨false, 214⟩, ⟨false, 269⟩⟩, ⟨⟨true, 52⟩, ⟨false, 1⟩⟩], ![⟨⟨false, 1099394699831⟩, ⟨false, 1099628568157⟩⟩, ⟨⟨true, 102652513678⟩, ⟨true, 102570752432⟩⟩, ⟨⟨false, 10478219031⟩, ⟨false, 10491704809⟩⟩, ⟨⟨true, 1101225800⟩, ⟨true, 1099253034⟩⟩, ⟨⟨false, 118585712⟩, ⟨false, 118856594⟩⟩, ⟨⟨true, 12997934⟩, ⟨true, 12961682⟩⟩, ⟨⟨false, 1438567⟩, ⟨false, 1443355⟩⟩, ⟨⟨true, 161539⟩, ⟨true, 160876⟩⟩, ⟨⟨false, 18157⟩, ⟨false, 18287⟩⟩, ⟨⟨true, 2098⟩, ⟨true, 2037⟩⟩, ⟨⟨false, 216⟩, ⟨false, 270⟩⟩, ⟨⟨true, 52⟩, ⟨false, 1⟩⟩, ⟨⟨true, 16⟩, ⟨false, 37⟩⟩, ⟨⟨true, 26⟩, ⟨false, 26⟩⟩, ⟨⟨true, 18⟩, ⟨false, 35⟩⟩]⟩
def BB : BandData := ⟨⟨false, 4434832696017⟩, 122076422419, ![⟨⟨false, 1094899905064⟩, ⟨false, 1095430801315⟩⟩, ⟨⟨true, 94558189694⟩, ⟨true, 94428325544⟩⟩, ⟨⟨false, 8663432247⟩, ⟨false, 8682413655⟩⟩, ⟨⟨true, 817546281⟩, ⟨true, 815093800⟩⟩, ⟨⟨false, 78312945⟩, ⟨false, 78611728⟩⟩, ⟨⟨true, 7658185⟩, ⟨true, 7622858⟩⟩, ⟨⟨false, 750794⟩, ⟨false, 754911⟩⟩, ⟨⟨true, 75033⟩, ⟨true, 74537⟩⟩, ⟨⟨false, 7448⟩, ⟨false, 7531⟩⟩, ⟨⟨true, 771⟩, ⟨true, 735⟩⟩, ⟨⟨false, 64⟩, ⟨false, 96⟩⟩, ⟨⟨true, 22⟩, ⟨false, 8⟩⟩], ![⟨⟨false, 1099248295004⟩, ⟨false, 1099775023631⟩⟩, ⟨⟨true, 94967842085⟩, ⟨true, 94836906268⟩⟩, ⟨⟨false, 8702690307⟩, ⟨false, 8721806433⟩⟩, ⟨⟨true, 821384022⟩, ⟨true, 818915306⟩⟩, ⟨⟨false, 78689354⟩, ⟨false, 78990044⟩⟩, ⟨⟨true, 7695782⟩, ⟨true, 7660234⟩⟩, ⟨⟨false, 754534⟩, ⟨false, 758676⟩⟩, ⟨⟨true, 75412⟩, ⟨true, 74913⟩⟩, ⟨⟨false, 7486⟩, ⟨false, 7569⟩⟩, ⟨⟨true, 774⟩, ⟨true, 738⟩⟩, ⟨⟨false, 65⟩, ⟨false, 96⟩⟩, ⟨⟨true, 22⟩, ⟨false, 8⟩⟩, ⟨⟨true, 10⟩, ⟨false, 20⟩⟩, ⟨⟨true, 15⟩, ⟨false, 15⟩⟩, ⟨⟨true, 10⟩, ⟨false, 20⟩⟩]⟩
def M_iv : Iv := ⟨⟨false, 9131862121645215⟩, ⟨false, 9141758999081094⟩⟩

end Witsenhausen.Anchor.Discharge.CalFixed.P4Z2D
