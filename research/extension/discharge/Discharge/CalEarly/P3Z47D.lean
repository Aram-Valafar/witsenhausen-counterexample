import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z47D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553656745464⟩
def d1 : SN := ⟨false,233276955865⟩
def BA : BandData :=
    ⟨⟨true,4136600637176⟩, 133188842146,
    ![⟨⟨false,1095102237868⟩,⟨false,1095654640826⟩⟩,
      ⟨⟨true,85181485462⟩,⟨true,85022307854⟩⟩, ⟨⟨false,8234589535⟩,⟨false,8256963166⟩⟩,
      ⟨⟨true,797314729⟩,⟨true,794313119⟩⟩, ⟨⟨false,82281703⟩,⟨false,82660944⟩⟩,
      ⟨⟨true,8494048⟩,⟨true,8446173⟩⟩, ⟨⟨false,905201⟩,⟨false,911188⟩⟩,
      ⟨⟨true,96699⟩,⟨true,95851⟩⟩, ⟨⟨false,10440⟩,⟨false,10659⟩⟩,
      ⟨⟨true,1210⟩,⟨true,1064⟩⟩, ⟨⟨false,76⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238480618⟩,⟨false,1099784842808⟩⟩,
      ⟨⟨true,85580803610⟩,⟨true,85420924595⟩⟩, ⟨⟨false,8275883394⟩,⟨false,8298368020⟩⟩,
      ⟨⟨true,801569782⟩,⟨true,798552280⟩⟩, ⟨⟨false,82736067⟩,⟨false,83117410⟩⟩,
      ⟨⟨true,8542467⟩,⟨true,8494315⟩⟩, ⟨⟨false,910470⟩,⟨false,916493⟩⟩,
      ⟨⟨true,97275⟩,⟨true,96420⟩⟩, ⟨⟨false,10503⟩,⟨false,10723⟩⟩,
      ⟨⟨true,1217⟩,⟨true,1072⟩⟩, ⟨⟨false,77⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,56⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4136600637176⟩, 132361637830,
    ![⟨⟨false,1093714700121⟩,⟨false,1095870534592⟩⟩,
      ⟨⟨true,96699353831⟩,⟨true,96331827911⟩⟩, ⟨⟨false,9389437869⟩,⟨false,9439847830⟩⟩,
      ⟨⟨true,945704963⟩,⟨true,939171272⟩⟩, ⟨⟨false,96866567⟩,⟨false,97687474⟩⟩,
      ⟨⟨true,10217723⟩,⟨true,10116163⟩⟩, ⟨⟨false,1074369⟩,⟨false,1086834⟩⟩,
      ⟨⟨true,116451⟩,⟨true,114888⟩⟩, ⟨⟨false,12405⟩,⟨false,12645⟩⟩,
      ⟨⟨true,1400⟩,⟨true,1319⟩⟩, ⟨⟨false,125⟩,⟨false,188⟩⟩, ⟨⟨true,45⟩,⟨false,15⟩⟩],
    ![⟨⟨false,1098436536285⟩,⟨false,1100587771510⟩⟩,
      ⟨⟨true,97172752876⟩,⟨true,96803409996⟩⟩, ⟨⟨false,9438079674⟩,⟨false,9488753248⟩⟩,
      ⟨⟨true,950820671⟩,⟨true,944251422⟩⟩, ⟨⟨false,97406129⟩,⟨false,98231641⟩⟩,
      ⟨⟨true,10276020⟩,⟨true,10173877⟩⟩, ⟨⟨false,1080611⟩,⟨false,1093149⟩⟩,
      ⟨⟨true,117139⟩,⟨true,115566⟩⟩, ⟨⟨false,12479⟩,⟨false,12720⟩⟩,
      ⟨⟨true,1409⟩,⟨true,1327⟩⟩, ⟨⟨false,126⟩,⟨false,189⟩⟩, ⟨⟨true,45⟩,⟨false,15⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,40⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,598672906900551⟩,⟨false,600710299758104⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z47D
