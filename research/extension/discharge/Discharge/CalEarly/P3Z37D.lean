import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z37D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553637333540⟩
def d1 : SN := ⟨false,233196437713⟩
def BA : BandData :=
    ⟨⟨true,4135552257193⟩, 133168663730,
    ![⟨⟨false,1095107755693⟩,⟨false,1095659448302⟩⟩,
      ⟨⟨true,85084236443⟩,⟨true,84925290309⟩⟩, ⟨⟨false,8224326911⟩,⟨false,8246650360⟩⟩,
      ⟨⟨true,795917508⟩,⟨true,792923467⟩⟩, ⟨⟨false,82131463⟩,⟨false,82509601⟩⟩,
      ⟨⟨true,8475397⟩,⟨true,8427667⟩⟩, ⟨⟨false,903162⟩,⟨false,909129⟩⟩,
      ⟨⟨true,96452⟩,⟨true,95604⟩⟩, ⟨⟨false,10413⟩,⟨false,10631⟩⟩,
      ⟨⟨true,1207⟩,⟨true,1061⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238829091⟩,⟨false,1099784494161⟩⟩,
      ⟨⟨true,85482854659⟩,⟨true,85323208889⟩⟩, ⟨⟨false,8265545283⟩,⟨false,8287979398⟩⟩,
      ⟨⟨true,800163218⟩,⟨true,797153333⟩⟩, ⟨⟨false,82584802⟩,⟨false,82965035⟩⟩,
      ⟨⟨true,8523691⟩,⟨true,8475689⟩⟩, ⟨⟨false,908417⟩,⟨false,914420⟩⟩,
      ⟨⟨true,97024⟩,⟨true,96172⟩⟩, ⟨⟨false,10476⟩,⟨false,10695⟩⟩,
      ⟨⟨true,1214⟩,⟨true,1068⟩⟩, ⟨⟨false,76⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4135552257193⟩, 133095380470,
    ![⟨⟨false,1093653682358⟩,⟨false,1095813491287⟩⟩,
      ⟨⟨true,97345026785⟩,⟨true,96974379561⟩⟩, ⟨⟨false,9506542412⟩,⟨false,9557698079⟩⟩,
      ⟨⟨true,963130873⟩,⟨true,956461679⟩⟩, ⟨⟨false,99202971⟩,⟨false,100045745⟩⟩,
      ⟨⟨true,10523929⟩,⟨true,10419074⟩⟩, ⟨⟨false,1112670⟩,⟨false,1125608⟩⟩,
      ⟨⟨true,121282⟩,⟨true,119653⟩⟩, ⟨⟨false,12992⟩,⟨false,13240⟩⟩,
      ⟨⟨true,1473⟩,⟨true,1391⟩⟩, ⟨⟨false,134⟩,⟨false,197⟩⟩, ⟨⟨true,46⟩,⟨false,14⟩⟩],
    ![⟨⟨false,1098434593989⟩,⟨false,1100589717613⟩⟩,
      ⟨⟨true,97827154601⟩,⟨true,97454667268⟩⟩, ⟨⟨false,9556359919⟩,⟨false,9607784772⟩⟩,
      ⟨⟨true,968399961⟩,⟨true,961694206⟩⟩, ⟨⟨false,99761795⟩,⟨false,100609337⟩⟩,
      ⟨⟨true,10584645⟩,⟨true,10479183⟩⟩, ⟨⟨false,1119207⟩,⟨false,1132223⟩⟩,
      ⟨⟨true,122006⟩,⟨true,120367⟩⟩, ⟨⟨false,13071⟩,⟨false,13320⟩⟩,
      ⟨⟨true,1482⟩,⟨true,1400⟩⟩, ⟨⟨false,135⟩,⟨false,198⟩⟩, ⟨⟨true,46⟩,⟨false,14⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,591344338436612⟩,⟨false,593356767371284⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z37D
