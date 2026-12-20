import Discharge.CalLinksBandsMid

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P4Z0D

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

def d0 : SN := ⟨false, 35132199521503⟩
def d1 : SN := ⟨false, 6681689879⟩
def BA : BandData := ⟨⟨true, 4434729395262⟩, 138162395654, ![⟨⟨false, 1094165849132⟩, ⟨false, 1094403011645⟩⟩, ⟨⟨true, 102097425806⟩, ⟨true, 102016500467⟩⟩, ⟨⟨false, 10418156609⟩, ⟨false, 10431524155⟩⟩, ⟨⟨true, 1094615544⟩, ⟨true, 1092658900⟩⟩, ⟨⟨false, 117851581⟩, ⟨false, 118120322⟩⟩, ⟨⟨true, 12915277⟩, ⟨true, 12879306⟩⟩, ⟨⟨false, 1429237⟩, ⟨false, 1433987⟩⟩, ⟨⟨true, 160471⟩, ⟨true, 159813⟩⟩, ⟨⟨false, 18035⟩, ⟨false, 18164⟩⟩, ⟨⟨true, 2084⟩, ⟨true, 2023⟩⟩, ⟨⟨false, 214⟩, ⟨false, 269⟩⟩, ⟨⟨true, 52⟩, ⟨false, 1⟩⟩], ![⟨⟨false, 1099394727245⟩, ⟨false, 1099628540737⟩⟩, ⟨⟨true, 102646286161⟩, ⟨true, 102564508296⟩⟩, ⟨⟨false, 10477268355⟩, ⟨false, 10490757010⟩⟩, ⟨⟨true, 1101092516⟩, ⟨true, 1099119339⟩⟩, ⟨⟨false, 118568556⟩, ⟨false, 118839491⟩⟩, ⟨⟨true, 12995751⟩, ⟨true, 12959491⟩⟩, ⟨⟨false, 1438296⟩, ⟨false, 1443084⟩⟩, ⟨⟨true, 161505⟩, ⟨true, 160841⟩⟩, ⟨⟨false, 18153⟩, ⟨false, 18283⟩⟩, ⟨⟨true, 2098⟩, ⟨true, 2036⟩⟩, ⟨⟨false, 216⟩, ⟨false, 270⟩⟩, ⟨⟨true, 52⟩, ⟨false, 1⟩⟩, ⟨⟨true, 16⟩, ⟨false, 37⟩⟩, ⟨⟨true, 26⟩, ⟨false, 26⟩⟩, ⟨⟨true, 18⟩, ⟨false, 35⟩⟩]⟩
def BB : BandData := ⟨⟨false, 4434729395262⟩, 122137765945, ![⟨⟨false, 1094894927755⟩, ⟨false, 1095426035028⟩⟩, ⟨⟨true, 94613518965⟩, ⟨true, 94483621811⟩⟩, ⟨⟨false, 8673126868⟩, ⟨false, 8692121356⟩⟩, ⟨⟨true, 818891812⟩, ⟨true, 816436476⟩⟩, ⟨⟨false, 78482306⟩, ⟨false, 78781585⟩⟩, ⟨⟨true, 7678666⟩, ⟨true, 7643262⟩⟩, ⟨⟨false, 753185⟩, ⟨false, 757312⟩⟩, ⟨⟨true, 75310⟩, ⟨true, 74812⟩⟩, ⟨⟨false, 7479⟩, ⟨false, 7562⟩⟩, ⟨⟨true, 774⟩, ⟨true, 738⟩⟩, ⟨⟨false, 65⟩, ⟨false, 96⟩⟩, ⟨⟨true, 22⟩, ⟨false, 8⟩⟩], ![⟨⟨false, 1099248188917⟩, ⟨false, 1099775129770⟩⟩, ⟨⟨true, 95023846508⟩, ⟨true, 94892876612⟩⟩, ⟨⟨false, 8712469929⟩, ⟨false, 8731599343⟩⟩, ⟨⟨true, 822739825⟩, ⟨true, 820268222⟩⟩, ⟨⟨false, 78859916⟩, ⟨false, 79161105⟩⟩, ⟨⟨true, 7716402⟩, ⟨true, 7680777⟩⟩, ⟨⟨false, 756941⟩, ⟨false, 761094⟩⟩, ⟨⟨true, 75691⟩, ⟨true, 75190⟩⟩, ⟨⟨false, 7518⟩, ⟨false, 7600⟩⟩, ⟨⟨true, 778⟩, ⟨true, 742⟩⟩, ⟨⟨false, 65⟩, ⟨false, 96⟩⟩, ⟨⟨true, 22⟩, ⟨false, 8⟩⟩, ⟨⟨true, 10⟩, ⟨false, 20⟩⟩, ⟨⟨true, 15⟩, ⟨false, 15⟩⟩, ⟨⟨true, 10⟩, ⟨false, 20⟩⟩]⟩
def M_iv : Iv := ⟨⟨false, 9120620341784437⟩, ⟨false, 9130505047484811⟩⟩

end Witsenhausen.Anchor.Discharge.CalFixed.P4Z0D
