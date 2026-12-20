import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z55D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526667012331⟩
def d1 : SN := ⟨false,221263406905⟩
def BA : BandData :=
    ⟨⟨true,3889920341080⟩, 130288816612,
    ![⟨⟨false,1096053231998⟩,⟨false,1096526191074⟩⟩,
      ⟨⟨true,63187439173⟩,⟨true,63020858299⟩⟩, ⟨⟨false,6419231144⟩,⟨false,6439470870⟩⟩,
      ⟨⟨true,536098474⟩,⟨true,533391348⟩⟩, ⟨⟨false,57746120⟩,⟨false,58064718⟩⟩,
      ⟨⟨true,5333104⟩,⟨true,5292516⟩⟩, ⟨⟨false,591604⟩,⟨false,596443⟩⟩,
      ⟨⟨true,57440⟩,⟨true,56737⟩⟩, ⟨⟨false,6424⟩,⟨false,6615⟩⟩, ⟨⟨true,708⟩,⟨true,574⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099277950944⟩,⟨false,1099745354281⟩⟩,
      ⟨⟨true,63455794452⟩,⟨true,63288577605⟩⟩, ⟨⟨false,6448211936⟩,⟨false,6468544144⟩⟩,
      ⟨⟨true,538768886⟩,⟨true,536048033⟩⟩, ⟨⟨false,58043090⟩,⟨false,58363399⟩⟩,
      ⟨⟨true,5361844⟩,⟨true,5321028⟩⟩, ⟨⟨false,594858⟩,⟨false,599722⟩⟩,
      ⟨⟨true,57767⟩,⟨true,57058⟩⟩, ⟨⟨false,6462⟩,⟨false,6654⟩⟩, ⟨⟨true,712⟩,⟨true,578⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3889920341080⟩, 133223316621,
    ![⟨⟨false,1094965374131⟩,⟨false,1095779955035⟩⟩,
      ⟨⟨true,85313486757⟩,⟨true,85118713848⟩⟩, ⟨⟨false,8243569647⟩,⟨false,8271323844⟩⟩,
      ⟨⟨true,799231627⟩,⟨true,795497666⟩⟩, ⟨⟨false,82392952⟩,⟨false,82872547⟩⟩,
      ⟨⟨true,8520068⟩,⟨true,8458974⟩⟩, ⟨⟨false,906400⟩,⟨false,914080⟩⟩,
      ⟨⟨true,97023⟩,⟨true,96009⟩⟩, ⟨⟨false,10480⟩,⟨false,10662⟩⟩,
      ⟨⟨true,1182⟩,⟨true,1101⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099106773509⟩,⟨false,1099916631171⟩⟩,
      ⟨⟨true,85713701780⟩,⟨true,85517989110⟩⟩, ⟨⟨false,8284925870⟩,⟨false,8312828250⟩⟩,
      ⟨⟨true,803499046⟩,⟨true,799743930⟩⟩, ⟨⟨false,82847979⟩,⟨false,83330405⟩⟩,
      ⟨⟨true,8568654⟩,⟨true,8507190⟩⟩, ⟨⟨false,911675⟩,⟨false,919402⟩⟩,
      ⟨⟨true,97598⟩,⟨true,96580⟩⟩, ⟨⟨false,10544⟩,⟨false,10726⟩⟩,
      ⟨⟨true,1189⟩,⟨true,1108⟩⟩, ⟨⟨false,101⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,68041311545657⟩,⟨false,68161991535030⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z55D
