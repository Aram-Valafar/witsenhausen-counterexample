import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z8D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929403589173⟩
def d1 : SN := ⟨false,210792945448⟩
def BA : BandData :=
    ⟨⟨true,3704212251221⟩, 129083432531,
    ![⟨⟨false,1096789902949⟩,⟨false,1097076940124⟩⟩,
      ⟨⟨true,33406777622⟩,⟨true,33310299200⟩⟩, ⟨⟨false,5140569191⟩,⟨false,5150952602⟩⟩,
      ⟨⟨true,268825254⟩,⟨true,267277170⟩⟩, ⟨⟨false,42486378⟩,⟨false,42661968⟩⟩,
      ⟨⟨true,2588880⟩,⟨true,2563562⟩⟩, ⟨⟨false,415155⟩,⟨false,418162⟩⟩,
      ⟨⟨true,27253⟩,⟨true,26774⟩⟩, ⟨⟨false,4367⟩,⟨false,4498⟩⟩, ⟨⟨true,346⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099369457931⟩,⟨false,1099653816006⟩⟩,
      ⟨⟨true,33541332550⟩,⟨true,33444440603⟩⟩, ⟨⟨false,5161882274⟩,⟨false,5172318023⟩⟩,
      ⟨⟨true,270121449⟩,⟨true,268563962⟩⟩, ⟨⟨false,42694687⟩,⟨false,42871422⟩⟩,
      ⟨⟨true,2602508⟩,⟨true,2577022⟩⟩, ⟨⟨false,417366⟩,⟨false,420389⟩⟩,
      ⟨⟨true,27404⟩,⟨true,26923⟩⟩, ⟨⟨false,4393⟩,⟨false,4523⟩⟩, ⟨⟨true,348⟩,⟨true,252⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3704212251221⟩, 130214529369,
    ![⟨⟨false,1095966113295⟩,⟨false,1096657522399⟩⟩,
      ⟨⟨true,62483595457⟩,⟨true,62348843187⟩⟩, ⟨⟨false,6376237227⟩,⟨false,6394640272⟩⟩,
      ⟨⟨true,528857506⟩,⟨true,526385767⟩⟩, ⟨⟨false,57173222⟩,⟨false,57492397⟩⟩,
      ⟨⟨true,5252466⟩,⟨true,5210580⟩⟩, ⟨⟨false,584100⟩,⟨false,589470⟩⟩,
      ⟨⟨true,56475⟩,⟨true,55734⟩⟩, ⟨⟨false,6350⟩,⟨false,6496⟩⟩, ⟨⟨true,667⟩,⟨true,593⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099165587294⟩,⟨false,1099857777198⟩⟩,
      ⟨⟨true,62748441419⟩,⟨true,62612928700⟩⟩, ⟨⟨false,6404920563⟩,⟨false,6423436659⟩⟩,
      ⟨⟨true,531488338⟩,⟨true,529000506⟩⟩, ⟨⟨false,57466345⟩,⟨false,57787667⟩⟩,
      ⟨⟨true,5280744⟩,⟨true,5238567⟩⟩, ⟨⟨false,587302⟩,⟨false,592707⟩⟩,
      ⟨⟨true,56793⟩,⟨true,56050⟩⟩, ⟨⟨false,6387⟩,⟨false,6532⟩⟩, ⟨⟨true,671⟩,⟨true,596⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10737857938908⟩,⟨false,10751374070173⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z8D
