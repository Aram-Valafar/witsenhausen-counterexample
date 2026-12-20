import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z25D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553595009173⟩
def d1 : SN := ⟨false,233099701377⟩
def BA : BandData :=
    ⟨⟨true,4134296035765⟩, 133144520352,
    ![⟨⟨false,1095114370830⟩,⟨false,1095665212131⟩⟩,
      ⟨⟨true,84967356706⟩,⟨true,84808689355⟩⟩, ⟨⟨false,8212023208⟩,⟨false,8234286324⟩⟩,
      ⟨⟨true,794242017⟩,⟨true,791257068⟩⟩, ⟨⟨false,81951534⟩,⟨false,82328346⟩⟩,
      ⟨⟨true,8453061⟩,⟨true,8405507⟩⟩, ⟨⟨false,900721⟩,⟨false,906668⟩⟩,
      ⟨⟨true,96155⟩,⟨true,95311⟩⟩, ⟨⟨false,10379⟩,⟨false,10599⟩⟩,
      ⟨⟨true,1203⟩,⟨true,1057⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239246693⟩,⟨false,1099784076352⟩⟩,
      ⟨⟨true,85365135602⟩,⟨true,85205770741⟩⟩, ⟨⟨false,8253151175⟩,⟨false,8275524562⟩⟩,
      ⟨⟨true,798476534⟩,⟨true,795475801⟩⟩, ⟨⟨false,82403647⟩,⟨false,82782547⟩⟩,
      ⟨⟨true,8501205⟩,⟨true,8453379⟩⟩, ⟨⟨false,905961⟩,⟨false,911940⟩⟩,
      ⟨⟨true,96726⟩,⟨true,95876⟩⟩, ⟨⟨false,10442⟩,⟨false,10662⟩⟩,
      ⟨⟨true,1210⟩,⟨true,1063⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4134296035765⟩, 133976249874,
    ![⟨⟨false,1093579950589⟩,⟨false,1095744506049⟩⟩,
      ⟨⟨true,98119869852⟩,⟨true,97745472118⟩⟩, ⟨⟨false,9648093299⟩,⟨false,9700151630⟩⟩,
      ⟨⟨true,984331270⟩,⟨true,977496924⟩⟩, ⟨⟨false,102063513⟩,⟨false,102933113⟩⟩,
      ⟨⟨true,10901178⟩,⟨true,10792259⟩⟩, ⟨⟨false,1160149⟩,⟨false,1173679⟩⟩,
      ⟨⟨true,127307⟩,⟨true,125597⟩⟩, ⟨⟨false,13729⟩,⟨false,13987⟩⟩,
      ⟨⟨true,1564⟩,⟨true,1482⟩⟩, ⟨⟨false,146⟩,⟨false,208⟩⟩, ⟨⟨true,47⟩,⟨false,12⟩⟩],
    ![⟨⟨false,1098432275011⟩,⟨false,1100592041145⟩⟩,
      ⟨⟨true,98612617540⟩,⟨true,98236351698⟩⟩, ⟨⟨false,9699350360⟩,⟨false,9751684678⟩⟩,
      ⟨⟨true,989789334⟩,⟨true,982917190⟩⟩, ⟨⟨false,102646217⟩,⟨false,103520784⟩⟩,
      ⟨⟨true,10964915⟩,⟨true,10855357⟩⟩, ⟨⟨false,1167057⟩,⟨false,1180667⟩⟩,
      ⟨⟨true,128077⟩,⟨true,126356⟩⟩, ⟨⟨false,13813⟩,⟨false,14073⟩⟩,
      ⟨⟨true,1574⟩,⟨true,1491⟩⟩, ⟨⟨false,146⟩,⟨false,209⟩⟩, ⟨⟨true,47⟩,⟨false,12⟩⟩,
      ⟨⟨true,19⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,582678924413997⟩,⟨false,584661840310020⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z25D
