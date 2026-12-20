import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z28D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526631908090⟩
def d1 : SN := ⟨false,221080933813⟩
def BA : BandData :=
    ⟨⟨true,3886694137171⟩, 130260313135,
    ![⟨⟨false,1096066427807⟩,⟨false,1096536387701⟩⟩,
      ⟨⟨true,62811281972⟩,⟨true,62645976882⟩⟩, ⟨⟨false,6396032254⟩,⟨false,6416045814⟩⟩,
      ⟨⟨true,532313540⟩,⟨true,529635703⟩⟩, ⟨⟨false,57457204⟩,⟨false,57771770⟩⟩,
      ⟨⟨true,5291555⟩,⟨true,5251453⟩⟩, ⟨⟨false,588150⟩,⟨false,592925⟩⟩,
      ⟨⟨true,56964⟩,⟨true,56263⟩⟩, ⟨⟨false,6384⟩,⟨false,6574⟩⟩, ⟨⟨true,704⟩,⟨true,568⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279418212⟩,⟨false,1099743886392⟩⟩,
      ⟨⟨true,63077744948⟩,⟨true,62911808197⟩⟩, ⟨⟨false,6424867668⟩,⟨false,6444972699⟩⟩,
      ⟨⟨true,534963172⟩,⟨true,532271749⟩⟩, ⟨⟨false,57752436⟩,⟨false,58068694⟩⟩,
      ⟨⟨true,5320053⟩,⟨true,5279726⟩⟩, ⟨⟨false,591381⟩,⟨false,596184⟩⟩,
      ⟨⟨true,57284⟩,⟨true,56582⟩⟩, ⟨⟨false,6421⟩,⟨false,6612⟩⟩, ⟨⟨true,708⟩,⟨true,572⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3886694137171⟩, 133166265794,
    ![⟨⟨false,1094982922785⟩,⟨false,1095792410420⟩⟩,
      ⟨⟨true,85032358570⟩,⟨true,84835298040⟩⟩, ⟨⟨false,8213485561⟩,⟨false,8241589967⟩⟩,
      ⟨⟨true,795204556⟩,⟨true,791423632⟩⟩, ⟨⟨false,81951643⟩,⟨false,82437071⟩⟩,
      ⟨⟨true,8466424⟩,⟨true,8404619⟩⟩, ⟨⟨false,900404⟩,⟨false,908168⟩⟩,
      ⟨⟨true,96310⟩,⟨true,95286⟩⟩, ⟨⟨false,10399⟩,⟨false,10582⟩⟩,
      ⟨⟨true,1172⟩,⟨true,1092⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099109453876⟩,⟨false,1099913948835⟩⟩,
      ⟨⟨true,85430530213⟩,⟨true,85232551970⟩⟩, ⟨⟨false,8254622544⟩,⟨false,8282873663⟩⟩,
      ⟨⟨true,799444840⟩,⟨true,795642844⟩⟩, ⟨⟨false,82403684⟩,⟨false,82891939⟩⟩,
      ⟨⟨true,8514651⟩,⟨true,8452475⟩⟩, ⟨⟨false,905638⟩,⟨false,913449⟩⟩,
      ⟨⟨true,96881⟩,⟨true,95851⟩⟩, ⟨⟨false,10462⟩,⟨false,10645⟩⟩,
      ⟨⟨true,1180⟩,⟨true,1099⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,66094783165939⟩,⟨false,66211647782903⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z28D
