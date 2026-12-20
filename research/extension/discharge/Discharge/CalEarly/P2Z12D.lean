import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z12D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526566315296⟩
def d1 : SN := ⟨false,220972658122⟩
def BA : BandData :=
    ⟨⟨true,3884789438510⟩, 130243716449,
    ![⟨⟨false,1096074168224⟩,⟨false,1096542444707⟩⟩,
      ⟨⟨true,62587775686⟩,⟨true,62422993974⟩⟩, ⟨⟨false,6382328478⟩,⟨false,6402240055⟩⟩,
      ⟨⟨true,530073003⟩,⟨true,527408425⟩⟩, ⟨⟨false,57286741⟩,⟨false,57599424⟩⟩,
      ⟨⟨true,5267017⟩,⟨true,5227140⟩⟩, ⟨⟨false,586112⟩,⟨false,590858⟩⟩,
      ⟨⟨true,56680⟩,⟨true,55984⟩⟩, ⟨⟨false,6359⟩,⟨false,6550⟩⟩, ⟨⟨true,701⟩,⟨true,564⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280245980⟩,⟨false,1099743058274⟩⟩,
      ⟨⟨true,62853117041⟩,⟨true,62687706891⟩⟩, ⟨⟨false,6411078234⟩,⟨false,6431080683⟩⟩,
      ⟨⟨true,532710342⟩,⟨true,530032258⟩⟩, ⟨⟨false,57580951⟩,⟨false,57895315⟩⟩,
      ⟨⟨true,5295373⟩,⟨true,5255273⟩⟩, ⟨⟨false,589331⟩,⟨false,594104⟩⟩,
      ⟨⟨true,57000⟩,⟨true,56299⟩⟩, ⟨⟨false,6396⟩,⟨false,6586⟩⟩, ⟨⟨true,705⟩,⟨true,569⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3884789438510⟩, 133132842438,
    ![⟨⟨false,1094993235621⟩,⟨false,1095799852320⟩⟩,
      ⟨⟨true,84865370822⟩,⟨true,84666627217⟩⟩, ⟨⟨false,8195665003⟩,⟨false,8224028078⟩⟩,
      ⟨⟨true,792824952⟩,⟨true,789009204⟩⟩, ⟨⟨false,81690725⟩,⟨false,82180514⟩⟩,
      ⟨⟨true,8434815⟩,⟨true,8372473⟩⟩, ⟨⟨false,896862⟩,⟨false,904690⟩⟩,
      ⟨⟨true,95891⟩,⟨true,94859⟩⟩, ⟨⟨false,10351⟩,⟨false,10535⟩⟩,
      ⟨⟨true,1167⟩,⟨true,1085⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099110976999⟩,⟨false,1099912424599⟩⟩,
      ⟨⟨true,85262332877⟩,⟨true,85062685684⟩⟩, ⟨⟨false,8236672602⟩,⟨false,8265181533⟩⟩,
      ⟨⟨true,797049226⟩,⟨true,793212441⟩⟩, ⟨⟨false,82141006⟩,⟨false,82633621⟩⟩,
      ⟨⟨true,8482830⟩,⟨true,8420117⟩⟩, ⟨⟨false,902074⟩,⟨false,909949⟩⟩,
      ⟨⟨true,96460⟩,⟨true,95421⟩⟩, ⟨⟨false,10413⟩,⟨false,10598⟩⟩,
      ⟨⟨true,1174⟩,⟨true,1092⟩⟩, ⟨⟨false,98⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64970247954232⟩,⟨false,65084928518298⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z12D
