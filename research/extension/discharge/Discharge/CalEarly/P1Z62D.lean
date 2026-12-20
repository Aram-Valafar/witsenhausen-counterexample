import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z62D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929453983482⟩
def d1 : SN := ⟨false,211115143120⟩
def BA : BandData :=
    ⟨⟨true,3709921498532⟩, 129109410943,
    ![⟨⟨false,1096769616942⟩,⟨false,1097061335455⟩⟩,
      ⟨⟨true,34707303191⟩,⟨true,34606902126⟩⟩, ⟨⟨false,5176086942⟩,⟨false,5187003208⟩⟩,
      ⟨⟨true,279631820⟩,⟨true,278018912⟩⟩, ⟨⟨false,42892142⟩,⟨false,43076053⟩⟩,
      ⟨⟨true,2694732⟩,⟨true,2668428⟩⟩, ⟨⟨false,419669⟩,⟨false,422796⟩⟩,
      ⟨⟨true,28380⟩,⟨true,27881⟩⟩, ⟨⟨false,4418⟩,⟨false,4550⟩⟩, ⟨⟨true,360⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367127200⟩,⟨false,1099656147345⟩⟩,
      ⟨⟨true,34847264419⟩,⟨true,34746437662⟩⟩, ⟨⟨false,5197604329⟩,⟨false,5208575393⟩⟩,
      ⟨⟨true,280980960⟩,⟨true,279358394⟩⟩, ⟨⟨false,43102722⟩,⟨false,43287825⟩⟩,
      ⟨⟨true,2708922⟩,⟨true,2682444⟩⟩, ⟨⟨false,421903⟩,⟨false,425051⟩⟩,
      ⟨⟨true,28537⟩,⟨true,28035⟩⟩, ⟨⟨false,4445⟩,⟨false,4576⟩⟩, ⟨⟨true,361⟩,⟨true,264⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709921498532⟩, 130290188659,
    ![⟨⟨false,1095921830155⟩,⟨false,1096637823816⟩⟩,
      ⟨⟨true,63511512893⟩,⟨true,63376354191⟩⟩, ⟨⟨false,6439999281⟩,⟨false,6458473628⟩⟩,
      ⟨⟨true,539178468⟩,⟨true,536693760⟩⟩, ⟨⟨false,57967745⟩,⟨false,58289186⟩⟩,
      ⟨⟨true,5365561⟩,⟨true,5323336⟩⟩, ⟨⟨false,593600⟩,⟨false,599022⟩⟩,
      ⟨⟨true,57778⟩,⟨true,57033⟩⟩, ⟨⟨false,6466⟩,⟨false,6612⟩⟩, ⟨⟨true,682⟩,⟨true,609⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099153145868⟩,⟨false,1099870226601⟩⟩,
      ⟨⟨true,63781549845⟩,⟨true,63645591730⟩⟩, ⟨⟨false,6469079652⟩,⟨false,6487671046⟩⟩,
      ⟨⟨true,541866152⟩,⟨true,539364902⟩⟩, ⟨⟨false,58265618⟩,⟨false,58589260⟩⟩,
      ⟨⟨true,5394492⟩,⟨true,5351970⟩⟩, ⟨⟨false,596860⟩,⟨false,602317⟩⟩,
      ⟨⟨true,58105⟩,⟨true,57353⟩⟩, ⟨⟨false,6503⟩,⟨false,6649⟩⟩, ⟨⟨true,686⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11481814570558⟩,⟨false,11496454460313⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z62D
