import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z81D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929406723665⟩
def d1 : SN := ⟨false,211182357838⟩
def BA : BandData :=
    ⟨⟨true,3711131077516⟩, 129115197677,
    ![⟨⟨false,1096765169789⟩,⟨false,1097058122192⟩⟩,
      ⟨⟨true,34977905019⟩,⟨true,34876225962⟩⟩, ⟨⟨false,5183641606⟩,⟨false,5194724925⟩⟩,
      ⟨⟨true,281887491⟩,⟨true,280254460⟩⟩, ⟨⟨false,42978483⟩,⟨false,43164917⟩⟩,
      ⟨⟨true,2716872⟩,⟨true,2690271⟩⟩, ⟨⟨false,420628⟩,⟨false,423792⟩⟩,
      ⟨⟨true,28613⟩,⟨true,28111⟩⟩, ⟨⟨false,4431⟩,⟨false,4562⟩⟩, ⟨⟨true,362⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366526543⟩,⟨false,1099656748161⟩⟩,
      ⟨⟨true,35118992585⟩,⟨true,35016886268⟩⟩, ⟨⟨false,5205202648⟩,⟨false,5216341293⟩⟩,
      ⟨⟨true,283247694⟩,⟨true,281604928⟩⟩, ⟨⟨false,43189552⟩,⟨false,43377184⟩⟩,
      ⟨⟨true,2731180⟩,⟨true,2704406⟩⟩, ⟨⟨false,422868⟩,⟨false,426054⟩⟩,
      ⟨⟨true,28771⟩,⟨true,28269⟩⟩, ⟨⟨false,4455⟩,⟨false,4586⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711131077516⟩, 130306786326,
    ![⟨⟨false,1095912324695⟩,⟨false,1096633852445⟩⟩,
      ⟨⟨true,63725120691⟩,⟨true,63589005653⟩⟩, ⟨⟨false,6453369432⟩,⟨false,6471977655⟩⟩,
      ⟨⟨true,541341434⟩,⟨true,538838906⟩⟩, ⟨⟨false,58134670⟩,⟨false,58458450⟩⟩,
      ⟨⟨true,5389388⟩,⟨true,5346866⟩⟩, ⟨⟨false,595599⟩,⟨false,601059⟩⟩,
      ⟨⟨true,58053⟩,⟨true,57303⟩⟩, ⟨⟨false,6490⟩,⟨false,6636⟩⟩, ⟨⟨true,685⟩,⟨true,613⟩⟩,
      ⟨⟨false,49⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099150376349⟩,⟨false,1099872997933⟩⟩,
      ⟨⟨true,63996240485⟩,⟨true,63859320318⟩⟩, ⟨⟨false,6482533667⟩,⟨false,6501259805⟩⟩,
      ⟨⟨true,544041048⟩,⟨true,541521866⟩⟩, ⟨⟨false,58433548⟩,⟨false,58759543⟩⟩,
      ⟨⟨true,5418458⟩,⟨true,5375638⟩⟩, ⟨⟨false,598868⟩,⟨false,604366⟩⟩,
      ⟨⟨true,58380⟩,⟨true,57627⟩⟩, ⟨⟨false,6528⟩,⟨false,6673⟩⟩, ⟨⟨true,689⟩,⟨true,617⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11644083568545⟩,⟨false,11658977772275⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z81D
