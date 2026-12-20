import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z55D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553661917230⟩
def d1 : SN := ⟨false,233341307264⟩
def BA : BandData :=
    ⟨⟨true,4137440337329⟩, 133205023394,
    ![⟨⟨false,1095097820192⟩,⟨false,1095650792015⟩⟩,
      ⟨⟨true,85259186160⟩,⟨true,85099823934⟩⟩, ⟨⟨false,8242805858⟩,⟨false,8265219559⟩⟩,
      ⟨⟨true,798433151⟩,⟨true,795425489⟩⟩, ⟨⟨false,82402091⟩,⟨false,82782215⟩⟩,
      ⟨⟨true,8508991⟩,⟨true,8460997⟩⟩, ⟨⟨false,906835⟩,⟨false,912839⟩⟩,
      ⟨⟨true,96899⟩,⟨true,96048⟩⟩, ⟨⟨false,10462⟩,⟨false,10681⟩⟩,
      ⟨⟨true,1212⟩,⟨true,1067⟩⟩, ⟨⟨false,76⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099238201505⟩,⟨false,1099785122059⟩⟩,
      ⟨⟨true,85659064580⟩,⟨true,85498999524⟩⟩, ⟨⟨false,8284160205⟩,⟨false,8306685168⟩⟩,
      ⟨⟨true,802695688⟩,⟨true,799672097⟩⟩, ⟨⟨false,82857278⟩,⟨false,83239507⟩⟩,
      ⟨⟨true,8557509⟩,⟨true,8509239⟩⟩, ⟨⟨false,912113⟩,⟨false,918153⟩⟩,
      ⟨⟨true,97475⟩,⟨true,96618⟩⟩, ⟨⟨false,10526⟩,⟨false,10746⟩⟩,
      ⟨⟨true,1219⟩,⟨true,1075⟩⟩, ⟨⟨false,77⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,56⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,67⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,89⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4137440337329⟩, 131774851043,
    ![⟨⟨false,1093763235963⟩,⟨false,1095915878369⟩⟩,
      ⟨⟨true,96182837526⟩,⟨true,95817805942⟩⟩, ⟨⟨false,9296313597⟩,⟨false,9346131249⟩⟩,
      ⟨⟨true,931921008⟩,⟨true,925494338⟩⟩, ⟨⟨false,95028070⟩,⟨false,95831798⟩⟩,
      ⟨⟨true,9978011⟩,⟨true,9879025⟩⟩, ⟨⟨false,1044537⟩,⟨false,1056632⟩⟩,
      ⟨⟨true,112708⟩,⟨true,111195⟩⟩, ⟨⟨false,11953⟩,⟨false,12186⟩⟩,
      ⟨⟨true,1344⟩,⟨true,1263⟩⟩, ⟨⟨false,119⟩,⟨false,182⟩⟩, ⟨⟨true,45⟩,⟨false,17⟩⟩],
    ![⟨⟨false,1098438096568⟩,⟨false,1100586208173⟩⟩,
      ⟨⟨true,96649332309⟩,⟨true,96282502167⟩⟩, ⟨⟨false,9344030300⟩,⟨false,9394107170⟩⟩,
      ⟨⟨true,936916644⟩,⟨true,930455206⟩⟩, ⟨⟨false,95552628⟩,⟨false,96360839⟩⟩,
      ⟨⟨true,10034432⟩,⟨true,9934881⟩⟩, ⟨⟨false,1050551⟩,⟨false,1062717⟩⟩,
      ⟨⟨true,113367⟩,⟨true,111845⟩⟩, ⟨⟨false,12024⟩,⟨false,12258⟩⟩,
      ⟨⟨true,1352⟩,⟨true,1271⟩⟩, ⟨⟨false,119⟩,⟨false,183⟩⟩, ⟨⟨true,45⟩,⟨false,16⟩⟩,
      ⟨⟨true,20⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,40⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,604607076732547⟩,⟨false,606664686653391⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z55D
