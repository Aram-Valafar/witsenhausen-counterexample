import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z60D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929457798142⟩
def d1 : SN := ⟨false,211108066648⟩
def BA : BandData :=
    ⟨⟨true,3709794525864⟩, 129108804653,
    ![⟨⟨false,1096770081619⟩,⟨false,1097061673750⟩⟩,
      ⟨⟨true,34678795160⟩,⟨true,34578528568⟩⟩, ⟨⟨false,5175295040⟩,⟨false,5186193756⟩⟩,
      ⟨⟨true,279394301⟩,⟨true,277783511⟩⟩, ⟨⟨false,42883094⟩,⟨false,43066740⟩⟩,
      ⟨⟨true,2692401⟩,⟨true,2666128⟩⟩, ⟨⟨false,419569⟩,⟨false,422692⟩⟩,
      ⟨⟨true,28354⟩,⟨true,27856⟩⟩, ⟨⟨false,4417⟩,⟨false,4549⟩⟩, ⟨⟨true,360⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367190573⟩,⟨false,1099656083955⟩⟩,
      ⟨⟨true,34818637790⟩,⟨true,34717945658⟩⟩, ⟨⟨false,5196807850⟩,⟨false,5207761305⟩⟩,
      ⟨⟨true,280742281⟩,⟨true,279121838⟩⟩, ⟨⟨false,43093622⟩,⟨false,43278461⟩⟩,
      ⟨⟨true,2706581⟩,⟨true,2680134⟩⟩, ⟨⟨false,421802⟩,⟨false,424948⟩⟩,
      ⟨⟨true,28511⟩,⟨true,28010⟩⟩, ⟨⟨false,4443⟩,⟨false,4575⟩⟩, ⟨⟨true,360⟩,⟨true,264⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709794525864⟩, 130288449285,
    ![⟨⟨false,1095922828546⟩,⟨false,1096638241736⟩⟩,
      ⟨⟨true,63488998871⟩,⟨true,63353940539⟩⟩, ⟨⟨false,6438594193⟩,⟨false,6457054497⟩⟩,
      ⟨⟨true,538950803⟩,⟨true,536467962⟩⟩, ⟨⟨false,57950213⟩,⟨false,58271405⟩⟩,
      ⟨⟨true,5363056⟩,⟨true,5320859⟩⟩, ⟨⟨false,593392⟩,⟨false,598807⟩⟩,
      ⟨⟨true,57750⟩,⟨true,57002⟩⟩, ⟨⟨false,6463⟩,⟨false,6608⟩⟩, ⟨⟨true,682⟩,⟨true,609⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099153436355⟩,⟨false,1099869935924⟩⟩,
      ⟨⟨true,63758921869⟩,⟨true,63623064678⟩⟩, ⟨⟨false,6467665759⟩,⟨false,6486243013⟩⟩,
      ⟨⟨true,541637228⟩,⟨true,539137862⟩⟩, ⟨⟨false,58247981⟩,⟨false,58571375⟩⟩,
      ⟨⟨true,5391972⟩,⟨true,5349482⟩⟩, ⟨⟨false,596647⟩,⟨false,602103⟩⟩,
      ⟨⟨true,58076⟩,⟨true,57325⟩⟩, ⟨⟨false,6501⟩,⟨false,6646⟩⟩, ⟨⟨true,685⟩,⟨true,613⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11464876713820⟩,⟨false,11479490106803⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z60D
