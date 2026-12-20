import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z19D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553566046598⟩
def d1 : SN := ⟨false,233051286786⟩
def BA : BandData :=
    ⟨⟨true,4133668678651⟩, 133132477631,
    ![⟨⟨false,1095117675793⟩,⟨false,1095668091919⟩⟩,
      ⟨⟨true,84908842719⟩,⟨true,84750315171⟩⟩, ⟨⟨false,8205876062⟩,⟨false,8228108958⟩⟩,
      ⟨⟨true,793404749⟩,⟨true,790424356⟩⟩, ⟨⟨false,81861715⟩,⟨false,82237865⟩⟩,
      ⟨⟨true,8441909⟩,⟨true,8394444⟩⟩, ⟨⟨false,899505⟩,⟨false,905439⟩⟩,
      ⟨⟨true,96007⟩,⟨true,95164⟩⟩, ⟨⟨false,10364⟩,⟨false,10582⟩⟩,
      ⟨⟨true,1201⟩,⟨true,1054⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239455241⟩,⟨false,1099783867701⟩⟩,
      ⟨⟨true,85306202201⟩,⟨true,85146978208⟩⟩, ⟨⟨false,8246958900⟩,⟨false,8269301871⟩⟩,
      ⟨⟨true,797633680⟩,⟨true,794637529⟩⟩, ⟨⟨false,82313219⟩,⟨false,82691452⟩⟩,
      ⟨⟨true,8489979⟩,⟨true,8442241⟩⟩, ⟨⟨false,904735⟩,⟨false,910704⟩⟩,
      ⟨⟨true,96576⟩,⟨true,95729⟩⟩, ⟨⟨false,10426⟩,⟨false,10646⟩⟩,
      ⟨⟨true,1208⟩,⟨true,1061⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4133668678651⟩, 134416838596,
    ![⟨⟨false,1093542875871⟩,⟨false,1095709795316⟩⟩,
      ⟨⟨true,98507304066⟩,⟨true,98131029070⟩⟩, ⟨⟨false,9719288214⟩,⟨false,9771801076⟩⟩,
      ⟨⟨true,995050542⟩,⟨true,988132569⟩⟩, ⟨⟨false,103517317⟩,⟨false,104400574⟩⟩,
      ⟨⟨true,11093884⟩,⟨true,10982883⟩⟩, ⟨⟨false,1184523⟩,⟨false,1198356⟩⟩,
      ⟨⟨true,130416⟩,⟨true,128662⟩⟩, ⟨⟨false,14110⟩,⟨false,14375⟩⟩,
      ⟨⟨true,1612⟩,⟨true,1529⟩⟩, ⟨⟨false,151⟩,⟨false,213⟩⟩, ⟨⟨true,48⟩,⟨false,11⟩⟩],
    ![⟨⟨false,1098431120337⟩,⟨false,1100593198092⟩⟩,
      ⟨⟨true,99005421521⟩,⟨true,98627264324⟩⟩, ⟨⟨false,9771276934⟩,⟨false,9824069234⟩⟩,
      ⟨⟨true,1000605139⟩,⟨true,993648739⟩⟩, ⟨⟨false,104112281⟩,⟨false,105000606⟩⟩,
      ⟨⟨true,11159177⟩,⟨true,11047523⟩⟩, ⟨⟨false,1191624⟩,⟨false,1205537⟩⟩,
      ⟨⟨true,131210⟩,⟨true,129446⟩⟩, ⟨⟨false,14198⟩,⟨false,14464⟩⟩,
      ⟨⟨true,1622⟩,⟨true,1539⟩⟩, ⟨⟨false,152⟩,⟨false,214⟩⟩, ⟨⟨true,48⟩,⟨false,11⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,578398229424843⟩,⟨false,580366568087373⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z19D
