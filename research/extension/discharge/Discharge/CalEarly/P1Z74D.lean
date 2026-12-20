import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z74D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929426454912⟩
def d1 : SN := ⟨false,211157597023⟩
def BA : BandData :=
    ⟨⟨true,3710684740604⟩, 129113060001,
    ![⟨⟨false,1096766811866⟩,⟨false,1097059308890⟩⟩,
      ⟨⟨true,34878256911⟩,⟨true,34777048856⟩⟩, ⟨⟨false,5180851660⟩,⟨false,5191873375⟩⟩,
      ⟨⟨true,281056607⟩,⟨true,279431003⟩⟩, ⟨⟨false,42946594⟩,⟨false,43132093⟩⟩,
      ⟨⟨true,2708712⟩,⟨true,2682223⟩⟩, ⟨⟨false,420273⟩,⟨false,423426⟩⟩,
      ⟨⟨true,28528⟩,⟨true,28026⟩⟩, ⟨⟨false,4427⟩,⟨false,4558⟩⟩, ⟨⟨true,361⟩,⟨true,264⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366747589⟩,⟨false,1099656527056⟩⟩,
      ⟨⟨true,35018929586⟩,⟨true,34917294856⟩⟩, ⟨⟨false,5202396584⟩,⟨false,5213473422⟩⟩,
      ⟨⟨true,282412738⟩,⟨true,280777421⟩⟩, ⟨⟨false,43157483⟩,⟨false,43344179⟩⟩,
      ⟨⟨true,2722983⟩,⟨true,2696313⟩⟩, ⟨⟨false,422512⟩,⟨false,425684⟩⟩,
      ⟨⟨true,28686⟩,⟨true,28182⟩⟩, ⟨⟨false,4451⟩,⟨false,4582⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710684740604⟩, 130300655856,
    ![⟨⟨false,1095915831136⟩,⟨false,1096635315865⟩⟩,
      ⟨⟨true,63646481020⟩,⟨true,63510718979⟩⟩, ⟨⟨false,6448438995⟩,⟨false,6466997792⟩⟩,
      ⟨⟨true,540544525⟩,⟨true,538048576⟩⟩, ⟨⟨false,58073094⟩,⟨false,58396010⟩⟩,
      ⟨⟨true,5380607⟩,⟨true,5338192⟩⟩, ⟨⟨false,594861⟩,⟨false,600306⟩⟩,
      ⟨⟨true,57953⟩,⟨true,57203⟩⟩, ⟨⟨false,6480⟩,⟨false,6626⟩⟩, ⟨⟨true,684⟩,⟨true,612⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099151398746⟩,⟨false,1099871974865⟩⟩,
      ⟨⟨true,63917201816⟩,⟨true,63780636835⟩⟩, ⟨⟨false,6477572297⟩,⟨false,6496248687⟩⟩,
      ⟨⟨true,543239739⟩,⟨true,540727178⟩⟩, ⟨⟨false,58371601⟩,⟨false,58696728⟩⟩,
      ⟨⟨true,5409625⟩,⟨true,5366916⟩⟩, ⟨⟨false,598128⟩,⟨false,603610⟩⟩,
      ⟨⟨true,58280⟩,⟨true,57525⟩⟩, ⟨⟨false,6517⟩,⟨false,6663⟩⟩, ⟨⟨true,687⟩,⟨true,615⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11584012908362⟩,⟨false,11598812870788⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z74D
