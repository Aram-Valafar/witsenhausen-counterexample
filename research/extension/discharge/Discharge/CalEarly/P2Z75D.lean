import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z75D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526631978607⟩
def d1 : SN := ⟨false,221398372776⟩
def BA : BandData :=
    ⟨⟨true,3892319822304⟩, 130311154938,
    ![⟨⟨false,1096043064825⟩,⟨false,1096518957950⟩⟩,
      ⟨⟨true,63466052842⟩,⟨true,63296573698⟩⟩, ⟨⟨false,6436359760⟩,⟨false,6457035071⟩⟩,
      ⟨⟨true,538919341⟩,⟨true,536156379⟩⟩, ⟨⟨false,57959346⟩,⟨false,58285148⟩⟩,
      ⟨⟨true,5364203⟩,⟨true,5322744⟩⟩, ⟨⟨false,594153⟩,⟨false,599101⟩⟩,
      ⟨⟨true,57801⟩,⟨true,57084⟩⟩, ⟨⟨false,6456⟩,⟨false,6648⟩⟩, ⟨⟨true,712⟩,⟨true,578⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099276575577⟩,⟨false,1099746730235⟩⟩,
      ⟨⟨true,63735807340⟩,⟨true,63565694368⟩⟩, ⟨⟨false,6465448904⟩,⟨false,6486217472⟩⟩,
      ⟨⟨true,541605208⟩,⟨true,538828360⟩⟩, ⟨⟨false,58257608⟩,⟨false,58585149⟩⟩,
      ⟨⟨true,5393125⟩,⟨true,5351429⟩⟩, ⟨⟨false,597419⟩,⟨false,602396⟩⟩,
      ⟨⟨true,58129⟩,⟨true,57407⟩⟩, ⟨⟨false,6493⟩,⟨false,6686⟩⟩, ⟨⟨true,715⟩,⟨true,581⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3892319822304⟩, 133267172866,
    ![⟨⟨false,1094951786879⟩,⟨false,1095771258799⟩⟩,
      ⟨⟨true,85522361403⟩,⟨true,85326564504⟩⟩, ⟨⟨false,8265685991⟩,⟨false,8293615313⟩⟩,
      ⟨⟨true,802249975⟩,⟨true,798490645⟩⟩, ⟨⟨false,82717448⟩,⟨false,83200587⟩⟩,
      ⟨⟨true,8560482⟩,⟨true,8498918⟩⟩, ⟨⟨false,910810⟩,⟨false,918552⟩⟩,
      ⟨⟨true,97561⟩,⟨true,96540⟩⟩, ⟨⟨false,10539⟩,⟨false,10721⟩⟩,
      ⟨⟨true,1189⟩,⟨true,1109⟩⟩, ⟨⟨false,101⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099104338010⟩,⟨false,1099919068469⟩⟩,
      ⟨⟨true,85924087740⟩,⟨true,85727344176⟩⟩, ⟨⟨false,8307205334⟩,⟨false,8335283977⟩⟩,
      ⟨⟨true,806537631⟩,⟨true,802756981⟩⟩, ⟨⟨false,83174690⟩,⟨false,83660683⟩⟩,
      ⟨⟨true,8609337⟩,⟨true,8547401⟩⟩, ⟨⟨false,916115⟩,⟨false,923904⟩⟩,
      ⟨⟨true,98141⟩,⟨true,97114⟩⟩, ⟨⟨false,10603⟩,⟨false,10785⟩⟩,
      ⟨⟨true,1197⟩,⟨true,1116⟩⟩, ⟨⟨false,102⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,34⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,69523781674388⟩,⟨false,69647507348593⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z75D
