import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z101D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526509016055⟩
def d1 : SN := ⟨false,221573569804⟩
def BA : BandData :=
    ⟨⟨true,3895451437949⟩, 130340526104,
    ![⟨⟨false,1096029782213⟩,⟨false,1096509519226⟩⟩,
      ⟨⟨true,63826994730⟩,⟨true,63653746490⟩⟩, ⟨⟨false,6458726471⟩,⟨false,6479970160⟩⟩,
      ⟨⟨true,542587126⟩,⟨true,539751158⟩⟩, ⟨⟨false,58238219⟩,⟨false,58573447⟩⟩,
      ⟨⟨true,5404730⟩,⟨true,5362126⟩⟩, ⟨⟨false,597489⟩,⟨false,602578⟩⟩,
      ⟨⟨true,58272⟩,⟨true,57537⟩⟩, ⟨⟨false,6497⟩,⟨false,6690⟩⟩, ⟨⟨true,719⟩,⟨true,584⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099274773104⟩,⟨false,1099748533482⟩⟩,
      ⟨⟨true,64098568447⟩,⟨true,63924689179⟩⟩, ⟨⟨false,6487957319⟩,⟨false,6509295286⟩⟩,
      ⟨⟨true,545293135⟩,⟨true,542443069⟩⟩, ⟨⟨false,58538169⟩,⟨false,58875171⟩⟩,
      ⟨⟨true,5433881⟩,⟨true,5391041⟩⟩, ⟨⟨false,600778⟩,⟨false,605892⟩⟩,
      ⟨⟨true,58600⟩,⟨true,57861⟩⟩, ⟨⟨false,6536⟩,⟨false,6729⟩⟩, ⟨⟨true,722⟩,⟨true,587⟩⟩,
      ⟨⟨false,26⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3895451437949⟩, 133324560737,
    ![⟨⟨false,1094934072237⟩,⟨false,1095759945940⟩⟩,
      ⟨⟨true,85792962905⟩,⟨true,85595824281⟩⟩, ⟨⟨false,8294494890⟩,⟨false,8322653771⟩⟩,
      ⟨⟨true,806180237⟩,⟨true,802387625⟩⟩, ⟨⟨false,83141154⟩,⟨false,83628944⟩⟩,
      ⟨⟨true,8613244⟩,⟨true,8551064⟩⟩, ⟨⟨false,916578⟩,⟨false,924401⟩⟩,
      ⟨⟨true,98266⟩,⟨true,97235⟩⟩, ⟨⟨false,10618⟩,⟨false,10800⟩⟩,
      ⟨⟨true,1198⟩,⟨true,1119⟩⟩, ⟨⟨false,103⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099101150194⟩,⟨false,1099922258658⟩⟩,
      ⟨⟨true,86196657125⟩,⟨true,85998562826⟩⟩, ⟨⟨false,8336227233⟩,⟨false,8364536920⟩⟩,
      ⟨⟨true,810494317⟩,⟨true,806680170⟩⟩, ⟨⟨false,83601294⟩,⟨false,84091970⟩⟩,
      ⟨⟨true,8662454⟩,⟨true,8599895⟩⟩, ⟨⟨false,921923⟩,⟨false,929793⟩⟩,
      ⟨⟨true,98851⟩,⟨true,97814⟩⟩, ⟨⟨false,10681⟩,⟨false,10864⟩⟩,
      ⟨⟨true,1205⟩,⟨true,1126⟩⟩, ⟨⟨false,104⟩,⟨false,172⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,71504372264480⟩,⟨false,71632182591589⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z101D
