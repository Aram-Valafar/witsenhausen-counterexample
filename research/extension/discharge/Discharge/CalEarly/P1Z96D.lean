import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z96D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929379995691⟩
def d1 : SN := ⟨false,211211536399⟩
def BA : BandData :=
    ⟨⟨true,3711658168772⟩, 129101131290,
    ![⟨⟨false,1096821180873⟩,⟨false,1096998764435⟩⟩,
      ⟨⟨true,35073749553⟩,⟨true,35014561393⟩⟩, ⟨⟨false,5188866123⟩,⟨false,5196166679⟩⟩,
      ⟨⟨true,282589989⟩,⟨true,281500910⟩⟩, ⟨⟨false,43042313⟩,⟨false,43177531⟩⟩,
      ⟨⟨true,2722820⟩,⟨true,2703411⟩⟩, ⟨⟨false,421400⟩,⟨false,423872⟩⟩,
      ⟨⟨true,28666⟩,⟨true,28261⟩⟩, ⟨⟨false,4439⟩,⟨false,4561⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩],
    ![⟨⟨false,1099423589372⟩,⟨false,1099599673229⟩⟩,
      ⟨⟨true,35215269128⟩,⟨true,35155766687⟩⟩, ⟨⟨false,5210452110⟩,⟨false,5217796452⟩⟩,
      ⟨⟨true,283953841⟩,⟨true,282857304⟩⟩, ⟨⟨false,43253700⟩,⟨false,43389903⟩⟩,
      ⟨⟨true,2737163⟩,⟨true,2717611⟩⟩, ⟨⟨false,423646⟩,⟨false,426134⟩⟩,
      ⟨⟨true,28826⟩,⟨true,28420⟩⟩, ⟨⟨false,4465⟩,⟨false,4587⟩⟩, ⟨⟨true,364⟩,⟨true,270⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711658168772⟩, 130297819248,
    ![⟨⟨false,1095984029010⟩,⟨false,1096556199299⟩⟩,
      ⟨⟨true,63797731002⟩,⟨true,63701172932⟩⟩, ⟨⟨false,6461657333⟩,⟨false,6475382393⟩⟩,
      ⟨⟨true,541963546⟩,⟨true,540087228⟩⟩, ⟨⟨false,58244517⟩,⟨false,58494936⟩⟩,
      ⟨⟨true,5395145⟩,⟨true,5361685⟩⟩, ⟨⟨false,596999⟩,⟨false,601413⟩⟩,
      ⟨⟨true,58109⟩,⟨true,57486⟩⟩, ⟨⟨false,6507⟩,⟨false,6639⟩⟩, ⟨⟨true,685⟩,⟨true,615⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099224335092⟩,⟨false,1099798995546⟩⟩,
      ⟨⟨true,64069257512⟩,⟨true,63972018771⟩⟩, ⟨⟨false,6490867864⟩,⟨false,6504691651⟩⟩,
      ⟨⟨true,544666902⟩,⟨true,542776761⟩⟩, ⟨⟨false,58544011⟩,⟨false,58796293⟩⟩,
      ⟨⟨true,5424250⟩,⟨true,5390539⟩⟩, ⟨⟨false,600280⟩,⟨false,604725⟩⟩,
      ⟨⟨true,58438⟩,⟨true,57810⟩⟩, ⟨⟨false,6544⟩,⟨false,6676⟩⟩, ⟨⟨true,689⟩,⟨true,618⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11718417326864⟩,⟨false,11727215038425⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z96D
