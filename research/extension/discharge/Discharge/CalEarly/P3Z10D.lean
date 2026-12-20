import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z10D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553512833977⟩
def d1 : SN := ⟨false,232978607391⟩
def BA : BandData :=
    ⟨⟨true,4132728588659⟩, 133114450245,
    ![⟨⟨false,1095122629703⟩,⟨false,1095672409237⟩⟩,
      ⟨⟨true,84820979362⟩,⟨true,84662661173⟩⟩, ⟨⟨false,8196661172⟩,⟨false,8218848812⟩⟩,
      ⟨⟨true,792149459⟩,⟨true,789175876⟩⟩, ⟨⟨false,81727172⟩,⟨false,82102332⟩⟩,
      ⟨⟨true,8425202⟩,⟨true,8377868⟩⟩, ⟨⟨false,897683⟩,⟨false,903599⟩⟩,
      ⟨⟨true,95786⟩,⟨true,94944⟩⟩, ⟨⟨false,10339⟩,⟨false,10558⟩⟩,
      ⟨⟨true,1199⟩,⟨true,1051⟩⟩, ⟨⟨false,73⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099239767479⟩,⟨false,1099783555308⟩⟩,
      ⟨⟨true,85217710022⟩,⟨true,85058696974⟩⟩, ⟨⟨false,8237676406⟩,⟨false,8259973830⟩⟩,
      ⟨⟨true,796370018⟩,⟨true,793380725⟩⟩, ⟨⟨false,82177757⟩,⟨false,82554996⟩⟩,
      ⟨⟨true,8473164⟩,⟨true,8425557⟩⟩, ⟨⟨false,902899⟩,⟨false,908852⟩⟩,
      ⟨⟨true,96354⟩,⟨true,95508⟩⟩, ⟨⟨false,10401⟩,⟨false,10621⟩⟩,
      ⟨⟨true,1206⟩,⟨true,1058⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,69⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4132728588659⟩, 135077914364,
    ![⟨⟨false,1093487001936⟩,⟨false,1095657457077⟩⟩,
      ⟨⟨true,99088470093⟩,⟨true,98709374624⟩⟩, ⟨⟨false,9826604701⟩,⟨false,9879803737⟩⟩,
      ⟨⟨true,1011279190⟩,⟨true,1004234400⟩⟩, ⟨⟨false,105727766⟩,⟨false,106631820⟩⟩,
      ⟨⟨true,11388129⟩,⟨true,11273944⟩⟩, ⟨⟨false,1221896⟩,⟨false,1236193⟩⟩,
      ⟨⟨true,135203⟩,⟨true,133383⟩⟩, ⟨⟨false,14701⟩,⟨false,14973⟩⟩,
      ⟨⟨true,1686⟩,⟨true,1603⟩⟩, ⟨⟨false,161⟩,⟨false,222⟩⟩, ⟨⟨true,49⟩,⟨false,10⟩⟩],
    ![⟨⟨false,1098429393691⟩,⟨false,1100594928138⟩⟩,
      ⟨⟨true,99594717417⟩,⟨true,99213718507⟩⟩, ⟨⟨false,9879705933⟩,⟨false,9933189642⟩⟩,
      ⟨⟨true,1016981189⟩,⟨true,1009897009⟩⟩, ⟨⟨false,106341527⟩,⟨false,107250809⟩⟩,
      ⟨⟨true,11455820⟩,⟨true,11340959⟩⟩, ⟨⟨false,1229292⟩,⟨false,1243675⟩⟩,
      ⟨⟨true,136033⟩,⟨true,134204⟩⟩, ⟨⟨false,14793⟩,⟨false,15066⟩⟩,
      ⟨⟨true,1697⟩,⟨true,1613⟩⟩, ⟨⟨false,162⟩,⟨false,223⟩⟩, ⟨⟨true,49⟩,⟨false,10⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,572041361213703⟩,⟨false,573988055899542⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z10D
