import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z102D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526502542558⟩
def d1 : SN := ⟨false,221580302242⟩
def BA : BandData :=
    ⟨⟨true,3895572161393⟩, 130341663282,
    ![⟨⟨false,1096029269880⟩,⟨false,1096509155438⟩⟩,
      ⟨⟨true,63840848776⟩,⟨true,63667455513⟩⟩, ⟨⟨false,6459588961⟩,⟨false,6480854564⟩⟩,
      ⟨⟨true,542728214⟩,⟨true,539889423⟩⟩, ⟨⟨false,58248983⟩,⟨false,58584574⟩⟩,
      ⟨⟨true,5406291⟩,⟨true,5363643⟩⟩, ⟨⟨false,597617⟩,⟨false,602711⟩⟩,
      ⟨⟨true,58291⟩,⟨true,57554⟩⟩, ⟨⟨false,6499⟩,⟨false,6692⟩⟩, ⟨⟨true,719⟩,⟨true,584⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099274703456⟩,⟨false,1099748603159⟩⟩,
      ⟨⟨true,64112492471⟩,⟨true,63938468281⟩⟩, ⟨⟨false,6488825282⟩,⟨false,6510185199⟩⟩,
      ⟨⟨true,545434993⟩,⟨true,542582103⟩⟩, ⟨⟨false,58548998⟩,⟨false,58886367⟩⟩,
      ⟨⟨true,5435451⟩,⟨true,5392568⟩⟩, ⟨⟨false,600906⟩,⟨false,606029⟩⟩,
      ⟨⟨true,58619⟩,⟨true,57878⟩⟩, ⟨⟨false,6538⟩,⟨false,6730⟩⟩, ⟨⟨true,722⟩,⟨true,587⟩⟩,
      ⟨⟨false,26⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3895572161393⟩, 133326776437,
    ![⟨⟨false,1094933389743⟩,⟨false,1095759510664⟩⟩,
      ⟨⟨true,85803349633⟩,⟨true,85606159092⟩⟩, ⟨⟨false,8295604213⟩,⟨false,8323771977⟩⟩,
      ⟨⟨true,806331547⟩,⟨true,802537648⟩⟩, ⟨⟨false,83157492⟩,⟨false,83645463⟩⟩,
      ⟨⟨true,8615278⟩,⟨true,8553076⟩⟩, ⟨⟨false,916800⟩,⟨false,924626⟩⟩,
      ⟨⟨true,98294⟩,⟨true,97263⟩⟩, ⟨⟨false,10621⟩,⟨false,10803⟩⟩,
      ⟨⟨true,1198⟩,⟨true,1119⟩⟩, ⟨⟨false,103⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099101027094⟩,⟨false,1099922381850⟩⟩,
      ⟨⟨true,86207119612⟩,⟨true,86008973050⟩⟩, ⟨⟨false,8337344767⟩,⟨false,8365663395⟩⟩,
      ⟨⟨true,810646645⟩,⟨true,806831201⟩⟩, ⟨⟨false,83617744⟩,⟨false,84108600⟩⟩,
      ⟨⟨true,8664501⟩,⟨true,8601918⟩⟩, ⟨⟨false,922147⟩,⟨false,930021⟩⟩,
      ⟨⟨true,98878⟩,⟨true,97841⟩⟩, ⟨⟨false,10685⟩,⟨false,10867⟩⟩,
      ⟨⟨true,1205⟩,⟨true,1127⟩⟩, ⟨⟨false,104⟩,⟨false,172⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,71581778415111⟩,⟨false,71709748754165⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z102D
