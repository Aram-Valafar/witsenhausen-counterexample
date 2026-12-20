import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z51D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526667791528⟩
def d1 : SN := ⟨false,221236393244⟩
def BA : BandData :=
    ⟨⟨true,3889441434208⟩, 130284416582,
    ![⟨⟨false,1096055255231⟩,⟨false,1096527649693⟩⟩,
      ⟨⟨true,63131629611⟩,⟨true,62965572268⟩⟩, ⟨⟨false,6415807702⟩,⟨false,6435968135⟩⟩,
      ⟨⟨true,535534594⟩,⟨true,532837630⟩⟩, ⟨⟨false,57703520⟩,⟨false,58020800⟩⟩,
      ⟨⟨true,5326894⟩,⟨true,5286466⟩⟩, ⟨⟨false,591096⟩,⟨false,595915⟩⟩,
      ⟨⟨true,57370⟩,⟨true,56666⟩⟩, ⟨⟨false,6419⟩,⟨false,6610⟩⟩, ⟨⟨true,708⟩,⟨true,573⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099278220847⟩,⟨false,1099745084263⟩⟩,
      ⟨⟨true,63399705032⟩,⟨true,63233011427⟩⟩, ⟨⟨false,6444766894⟩,⟨false,6465019658⟩⟩,
      ⟨⟨true,538201921⟩,⟨true,535491256⟩⟩, ⟨⟨false,58000230⟩,⟨false,58319220⟩⟩,
      ⟨⟨true,5355601⟩,⟨true,5314942⟩⟩, ⟨⟨false,594345⟩,⟨false,599192⟩⟩,
      ⟨⟨true,57694⟩,⟨true,56986⟩⟩, ⟨⟨false,6455⟩,⟨false,6648⟩⟩, ⟨⟨true,711⟩,⟨true,577⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3889441434208⟩, 133214594331,
    ![⟨⟨false,1094968064029⟩,⟨false,1095781701344⟩⟩,
      ⟨⟨true,85271694875⟩,⟨true,85077048186⟩⟩, ⟨⟨false,8239147945⟩,⟨false,8266879717⟩⟩,
      ⟨⟨true,798629766⟩,⟨true,794899130⟩⟩, ⟨⟨false,82328147⟩,⟨false,82807263⟩⟩,
      ⟨⟨true,8512024⟩,⟨true,8450996⟩⟩, ⟨⟨false,905519⟩,⟨false,913190⟩⟩,
      ⟨⟨true,96915⟩,⟨true,95903⟩⟩, ⟨⟨false,10468⟩,⟨false,10649⟩⟩,
      ⟨⟨true,1181⟩,⟨true,1100⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099107252648⟩,⟨false,1099916151678⟩⟩,
      ⟨⟨true,85671607686⟩,⟨true,85476022888⟩⟩, ⟨⟨false,8280471617⟩,⟨false,8308351349⟩⟩,
      ⟨⟨true,802893148⟩,⟨true,799141385⟩⟩, ⟨⟨false,82782732⟩,⟨false,83264674⟩⟩,
      ⟨⟨true,8560557⟩,⟨true,8499158⟩⟩, ⟨⟨false,910790⟩,⟨false,918508⟩⟩,
      ⟨⟨true,97491⟩,⟨true,96472⟩⟩, ⟨⟨false,10532⟩,⟨false,10714⟩⟩,
      ⟨⟨true,1188⟩,⟨true,1107⟩⟩, ⟨⟨false,101⟩,⟨false,171⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,67749008187789⟩,⟨false,67869092537716⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z51D
