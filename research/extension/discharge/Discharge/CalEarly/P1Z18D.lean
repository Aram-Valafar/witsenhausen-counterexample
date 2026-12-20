import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z18D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929446743123⟩
def d1 : SN := ⟨false,210851396988⟩
def BA : BandData :=
    ⟨⟨true,3705237098202⟩, 129119083640,
    ![⟨⟨false,1096671448261⟩,⟨false,1097189011849⟩⟩,
      ⟨⟨true,33684009309⟩,⟨true,33505322654⟩⟩, ⟨⟨false,5143359857⟩,⟨false,5160946435⟩⟩,
      ⟨⟨true,271304311⟩,⟨true,268710406⟩⟩, ⟨⟨false,42510994⟩,⟨false,42783787⟩⟩,
      ⟨⟨true,2614898⟩,⟨true,2575779⟩⟩, ⟨⟨false,415318⟩,⟨false,419632⟩⟩,
      ⟨⟨true,27549⟩,⟨true,26884⟩⟩, ⟨⟨false,4368⟩,⟨false,4515⟩⟩, ⟨⟨true,349⟩,⟨true,251⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255325308⟩,⟨false,1099767990004⟩⟩,
      ⟨⟨true,33819659319⟩,⟨true,33640329705⟩⟩, ⟨⟨false,5164698270⟩,⟨false,5182359899⟩⟩,
      ⟨⟨true,272612303⟩,⟨true,270004562⟩⟩, ⟨⟨false,42719504⟩,⟨false,42993864⟩⟩,
      ⟨⟨true,2628660⟩,⟨true,2589305⟩⟩, ⟨⟨false,417529⟩,⟨false,421869⟩⟩,
      ⟨⟨true,27700⟩,⟨true,27033⟩⟩, ⟨⟨false,4393⟩,⟨false,4541⟩⟩, ⟨⟨true,351⟩,⟨true,253⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3705237098202⟩, 130260746023,
    ![⟨⟨false,1095808234016⟩,⟨false,1096804057858⟩⟩,
      ⟨⟨true,62710876797⟩,⟨true,62495992586⟩⟩, ⟨⟨false,6382807615⟩,⟨false,6411078549⟩⟩,
      ⟨⟨true,531360499⟩,⟨true,527624625⟩⟩, ⟨⟨false,57242463⟩,⟨false,57709703⟩⟩,
      ⟨⟨true,5282060⟩,⟨true,5221868⟩⟩, ⟨⟨false,584757⟩,⟨false,592241⟩⟩,
      ⟨⟨true,56839⟩,⟨true,55843⟩⟩, ⟨⟨false,6356⟩,⟨false,6532⟩⟩, ⟨⟨true,671⟩,⟨true,594⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099014819208⟩,⟨false,1100008660926⟩⟩,
      ⟨⟨true,62976782742⟩,⟨true,62760893143⟩⟩, ⟨⟨false,6411543644⟩,⟨false,6439965815⟩⟩,
      ⟨⟨true,534004409⟩,⟨true,530246768⟩⟩, ⟨⟨false,57536090⟩,⟨false,58006190⟩⟩,
      ⟨⟨true,5310502⟩,⟨true,5249928⟩⟩, ⟨⟨false,587963⟩,⟨false,595497⟩⟩,
      ⟨⟨true,57161⟩,⟨true,56156⟩⟩, ⟨⟨false,6393⟩,⟨false,6568⟩⟩, ⟨⟨true,675⟩,⟨true,597⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10863060064004⟩,⟨false,10888219617078⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z18D
