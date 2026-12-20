import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z82D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526607472507⟩
def d1 : SN := ⟨false,221445570167⟩
def BA : BandData :=
    ⟨⟨true,3893161585048⟩, 130319025574,
    ![⟨⟨false,1096039496046⟩,⟨false,1096516420677⟩⟩,
      ⟨⟨true,63563369073⟩,⟨true,63392875466⟩⟩, ⟨⟨false,6442370541⟩,⟨false,6463198620⟩⟩,
      ⟨⟨true,539906748⟩,⟨true,537124174⟩⟩, ⟨⟨false,58034242⟩,⟨false,58362574⟩⟩,
      ⟨⟨true,5375107⟩,⟨true,5333339⟩⟩, ⟨⟨false,595048⟩,⟨false,600031⟩⟩,
      ⟨⟨true,57928⟩,⟨true,57206⟩⟩, ⟨⟨false,6467⟩,⟨false,6659⟩⟩, ⟨⟨true,714⟩,⟨true,579⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099276091956⟩,⟨false,1099747214063⟩⟩,
      ⟨⟨true,63833613340⟩,⟨true,63662486653⟩⟩, ⟨⟨false,6471497739⟩,⟨false,6492419349⟩⟩,
      ⟨⟨true,542598027⟩,⟨true,539801516⟩⟩, ⟨⟨false,58332955⟩,⟨false,58663038⟩⟩,
      ⟨⟨true,5404084⟩,⟨true,5362085⟩⟩, ⟨⟨false,598321⟩,⟨false,603334⟩⟩,
      ⟨⟨true,58257⟩,⟨true,57530⟩⟩, ⟨⟨false,6505⟩,⟨false,6698⟩⟩, ⟨⟨true,718⟩,⟨true,583⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3893161585048⟩, 133282581657,
    ![⟨⟨false,1094947023342⟩,⟨false,1095768213731⟩⟩,
      ⟨⟨true,85595319342⟩,⟨true,85399162749⟩⟩, ⟨⟨false,8273435880⟩,⟨false,8301426738⟩⟩,
      ⟨⟨true,803307405⟩,⟨true,799539156⟩⟩, ⟨⟨false,82831316⟩,⟨false,83315701⟩⟩,
      ⟨⟨true,8574661⟩,⟨true,8512933⟩⟩, ⟨⟨false,912359⟩,⟨false,920122⟩⟩,
      ⟨⟨true,97751⟩,⟨true,96726⟩⟩, ⟨⟨false,10560⟩,⟨false,10742⟩⟩,
      ⟨⟨true,1192⟩,⟨true,1112⟩⟩, ⟨⟨false,102⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099103482285⟩,⟨false,1099919924830⟩⟩,
      ⟨⟨true,85997575140⟩,⟨true,85800469457⟩⟩, ⟨⟨false,8315012464⟩,⟨false,8343153039⟩⟩,
      ⟨⟨true,807602162⟩,⟨true,803812537⟩⟩, ⟨⟨false,83289336⟩,⟨false,83776584⟩⟩,
      ⟨⟨true,8623613⟩,⟨true,8561508⟩⟩, ⟨⟨false,917675⟩,⟨false,925485⟩⟩,
      ⟨⟨true,98331⟩,⟨true,97302⟩⟩, ⟨⟨false,10624⟩,⟨false,10806⟩⟩,
      ⟨⟨true,1199⟩,⟨true,1118⟩⟩, ⟨⟨false,102⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,34⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,70051012639159⟩,⟨false,70175823884091⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z82D
