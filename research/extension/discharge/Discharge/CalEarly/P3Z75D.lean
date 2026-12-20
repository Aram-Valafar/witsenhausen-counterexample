import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z75D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553634678175⟩
def d1 : SN := ⟨false,233501937048⟩
def BA : BandData :=
    ⟨⟨true,4139543439060⟩, 133246880479,
    ![⟨⟨false,1095086228378⟩,⟨false,1095641680026⟩⟩,
      ⟨⟨true,85454382830⟩,⟨true,85291940936⟩⟩, ⟨⟨false,8263163533⟩,⟨false,8286097272⟩⟩,
      ⟨⟨true,801261240⟩,⟨true,798180236⟩⟩, ⟨⟨false,82700072⟩,⟨false,83090018⟩⟩,
      ⟨⟨true,8546927⟩,⟨true,8497671⟩⟩, ⟨⟨false,910877⟩,⟨false,917042⟩⟩,
      ⟨⟨true,97405⟩,⟨true,96535⟩⟩, ⟨⟨false,10517⟩,⟨false,10737⟩⟩,
      ⟨⟨true,1218⟩,⟨true,1074⟩⟩, ⟨⟨false,77⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099237070384⟩,⟨false,1099786253744⟩⟩,
      ⟨⟨true,85855658551⟩,⟨true,85692519444⟩⟩, ⟨⟨false,8304669467⟩,⟨false,8327715161⟩⟩,
      ⟨⟨true,805542592⟩,⟨true,802445455⟩⟩, ⟨⟨false,83157306⟩,⟨false,83549394⟩⟩,
      ⟨⟨true,8595696⟩,⟨true,8546160⟩⟩, ⟨⟨false,916185⟩,⟨false,922384⟩⟩,
      ⟨⟨true,97984⟩,⟨true,97108⟩⟩, ⟨⟨false,10582⟩,⟨false,10802⟩⟩,
      ⟨⟨true,1226⟩,⟨true,1081⟩⟩, ⟨⟨false,78⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩,
      ⟨⟨true,45⟩,⟨false,89⟩⟩, ⟨⟨true,67⟩,⟨false,66⟩⟩, ⟨⟨true,45⟩,⟨false,89⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4139543439060⟩, 130310278331,
    ![⟨⟨false,1093882056890⟩,⟨false,1096029583189⟩⟩,
      ⟨⟨true,94893307433⟩,⟨true,94531138520⟩⟩, ⟨⟨false,9065391255⟩,⟨false,9114312547⟩⟩,
      ⟨⟨true,898105229⟩,⟨true,891860945⟩⟩, ⟨⟨false,90543761⟩,⟨false,91316193⟩⟩,
      ⟨⟨true,9399330⟩,⟨true,9305231⟩⟩, ⟨⟨false,972918⟩,⟨false,984294⟩⟩,
      ⟨⟨true,103812⟩,⟨true,102400⟩⟩, ⟨⟨false,10883⟩,⟨false,11104⟩⟩,
      ⟨⟨true,1215⟩,⟨true,1134⟩⟩, ⟨⟨false,103⟩,⟨false,167⟩⟩, ⟨⟨true,44⟩,⟨false,19⟩⟩],
    ![⟨⟨false,1098440713991⟩,⟨false,1100583585638⟩⟩,
      ⟨⟨true,95342839471⟩,⟨true,94978929200⟩⟩, ⟨⟨false,9110854308⟩,⟨false,9160024201⟩⟩,
      ⟨⟨true,902810760⟩,⟨true,896533471⟩⟩, ⟨⟨false,91032331⟩,⟨false,91808973⟩⟩,
      ⟨⟨true,9451292⟩,⟨true,9356668⟩⟩, ⟨⟨false,978395⟩,⟨false,989837⟩⟩,
      ⟨⟨true,104406⟩,⟨true,102985⟩⟩, ⟨⟨false,10946⟩,⟨false,11168⟩⟩,
      ⟨⟨true,1222⟩,⟨true,1141⟩⟩, ⟨⟨false,103⟩,⟨false,168⟩⟩, ⟨⟨true,44⟩,⟨false,19⟩⟩,
      ⟨⟨true,20⟩,⟨false,42⟩⟩, ⟨⟨true,31⟩,⟨false,31⟩⟩, ⟨⟨true,21⟩,⟨false,41⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,619723916279881⟩,⟨false,621835208863520⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z75D
