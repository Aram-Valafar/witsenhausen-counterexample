import Discharge.CalLinksBandsMid

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P3D

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

def d0 : SN := ⟨false, 26556755146832⟩
def d1 : SN := ⟨false, 6278044571⟩
def BA : BandData := ⟨⟨true, 4140585895761⟩, 133324681689, ![⟨⟨false, 1095116995095⟩, ⟨false, 1095631852324⟩⟩, ⟨⟨true, 85387122524⟩, ⟨true, 84972330015⟩⟩, ⟨⟨false, 8222555529⟩, ⟨false, 8284680213⟩⟩, ⟨⟨true, 801280073⟩, ⟨true, 792418151⟩⟩, ⟨⟨false, 82008936⟩, ⟨false, 83146079⟩⟩, ⟨⟨true, 8556245⟩, ⟨true, 8409291⟩⟩, ⟨⟨false, 900391⟩, ⟨false, 918618⟩⟩, ⟨⟨true, 97597⟩, ⟨true, 95259⟩⟩, ⟨⟨false, 10390⟩, ⟨false, 10731⟩⟩, ⟨⟨true, 1190⟩, ⟨true, 1090⟩⟩, ⟨⟨false, 98⟩, ⟨false, 171⟩⟩, ⟨⟨true, 46⟩, ⟨false, 22⟩⟩], ![⟨⟨false, 1099266508014⟩, ⟨false, 1099756802196⟩⟩, ⟨⟨true, 85788605793⟩, ⟨true, 85369819046⟩⟩, ⟨⟨false, 8263695323⟩, ⟨false, 8326345528⟩⟩, ⟨⟨true, 805568052⟩, ⟨true, 796637066⟩⟩, ⟨⟨false, 82460696⟩, ⟨false, 83606466⟩⟩, ⟨⟨true, 8605146⟩, ⟨true, 8457103⟩⟩, ⟨⟨false, 905619⟩, ⟨false, 923978⟩⟩, ⟨⟨true, 98178⟩, ⟨true, 95823⟩⟩, ⟨⟨false, 10452⟩, ⟨false, 10796⟩⟩, ⟨⟨true, 1198⟩, ⟨true, 1097⟩⟩, ⟨⟨false, 99⟩, ⟨false, 172⟩⟩, ⟨⟨true, 47⟩, ⟨false, 22⟩⟩, ⟨⟨true, 22⟩, ⟨false, 46⟩⟩, ⟨⟨true, 34⟩, ⟨false, 34⟩⟩, ⟨⟨true, 23⟩, ⟨false, 45⟩⟩]⟩
def BB : BandData := ⟨⟨false, 4140585895761⟩, 138316906264, ![⟨⟨false, 1093798872466⟩, ⟨false, 1094770974860⟩⟩, ⟨⟨true, 102273710030⟩, ⟨true, 101840704327⟩⟩, ⟨⟨false, 10386990655⟩, ⟨false, 10461831495⟩⟩, ⟨⟨true, 1099109357⟩, ⟨true, 1087951478⟩⟩, ⟨⟨false, 117191155⟩, ⟨false, 118739642⟩⟩, ⟨⟨true, 12998026⟩, ⟨true, 12789777⟩⟩, ⟨⟨false, 1417392⟩, ⟨false, 1444779⟩⟩, ⟨⟨true, 161854⟩, ⟨true, 158276⟩⟩, ⟨⟨false, 17846⟩, ⟨false, 18328⟩⟩, ⟨⟨true, 2095⟩, ⟨true, 2011⟩⟩, ⟨⟨false, 221⟩, ⟨false, 255⟩⟩, ⟨⟨true, 40⟩, ⟨true, 12⟩⟩], ![⟨⟨false, 1099037546562⟩, ⟨false, 1099985913490⟩⟩, ⟨⟨true, 102824595209⟩, ⟨true, 102386577931⟩⟩, ⟨⟨false, 10445795385⟩, ⟨false, 10521350415⟩⟩, ⟨⟨true, 1105625140⟩, ⟨true, 1094369660⟩⟩, ⟨⟨false, 117902479⟩, ⟨false, 119463929⟩⟩, ⟨⟨true, 13079164⟩, ⟨true, 12869219⟩⟩, ⟨⟨false, 1426355⟩, ⟨false, 1453961⟩⟩, ⟨⟨true, 162899⟩, ⟨true, 159292⟩⟩, ⟨⟨false, 17962⟩, ⟨false, 18448⟩⟩, ⟨⟨true, 2109⟩, ⟨true, 2024⟩⟩, ⟨⟨false, 223⟩, ⟨false, 257⟩⟩, ⟨⟨true, 41⟩, ⟨true, 12⟩⟩, ⟨⟨true, 7⟩, ⟨false, 21⟩⟩, ⟨⟨true, 14⟩, ⟨false, 13⟩⟩, ⟨⟨true, 9⟩, ⟨false, 18⟩⟩]⟩
def M_iv : Iv := ⟨⟨false, 604896615249849⟩, ⟨false, 607128589980924⟩⟩

end Witsenhausen.Anchor.Discharge.CalFixed.P3D
