import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z65D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929447847109⟩
def d1 : SN := ⟨false,211125757390⟩
def BA : BandData :=
    ⟨⟨true,3710112083113⟩, 129110321385,
    ![⟨⟨false,1096768917718⟩,⟨false,1097060828531⟩⟩,
      ⟨⟨true,34750056801⟩,⟨true,34649454026⟩⟩, ⟨⟨false,5177275984⟩,⟨false,5188218594⟩⟩,
      ⟨⟨true,279988063⟩,⟨true,278371990⟩⟩, ⟨⟨false,42905729⟩,⟨false,43090039⟩⟩,
      ⟨⟨true,2698227⟩,⟨true,2671879⟩⟩, ⟨⟨false,419819⟩,⟨false,422952⟩⟩,
      ⟨⟨true,28417⟩,⟨true,27917⟩⟩, ⟨⟨false,4420⟩,⟨false,4552⟩⟩, ⟨⟨true,360⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367032240⟩,⟨false,1099656242330⟩⟩,
      ⟨⟨true,34890195915⟩,⟨true,34789167206⟩⟩, ⟨⟨false,5198800241⟩,⟨false,5209797731⟩⟩,
      ⟨⟨true,281338956⟩,⟨true,279713204⟩⟩, ⟨⟨false,43116385⟩,⟨false,43301886⟩⟩,
      ⟨⟨true,2712435⟩,⟨true,2685914⟩⟩, ⟨⟨false,422055⟩,⟨false,425209⟩⟩,
      ⟨⟨true,28575⟩,⟨true,28072⟩⟩, ⟨⟨false,4445⟩,⟨false,4577⟩⟩, ⟨⟨true,361⟩,⟨true,265⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710112083113⟩, 130292800484,
    ![⟨⟨false,1095920331747⟩,⟨false,1096637196909⟩⟩,
      ⟨⟨true,63545273566⟩,⟨true,63409964212⟩⟩, ⟨⟨false,6442107730⟩,⟨false,6460603160⟩⟩,
      ⟨⟨true,539519975⟩,⟨true,537032458⟩⟩, ⟨⟨false,57994056⟩,⟨false,58315865⟩⟩,
      ⟨⟨true,5369321⟩,⟨true,5327047⟩⟩, ⟨⟨false,593917⟩,⟨false,599343⟩⟩,
      ⟨⟨true,57821⟩,⟨true,57074⟩⟩, ⟨⟨false,6469⟩,⟨false,6614⟩⟩, ⟨⟨true,682⟩,⟨true,609⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099152709754⟩,⟨false,1099870662999⟩⟩,
      ⟨⟨true,63815481459⟩,⟨true,63679371854⟩⟩, ⟨⟨false,6471201321⟩,⟨false,6489813934⟩⟩,
      ⟨⟨true,542209537⟩,⟨true,539705465⟩⟩, ⟨⟨false,58292091⟩,⟨false,58616100⟩⟩,
      ⟨⟨true,5398272⟩,⟨true,5355706⟩⟩, ⟨⟨false,597177⟩,⟨false,602639⟩⟩,
      ⟨⟨true,58148⟩,⟨true,57397⟩⟩, ⟨⟨false,6507⟩,⟨false,6653⟩⟩, ⟨⟨true,686⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11507272221679⟩,⟨false,11521951955954⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z65D
