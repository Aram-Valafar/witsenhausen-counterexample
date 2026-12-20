import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z24D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553590543534⟩
def d1 : SN := ⟨false,233091634419⟩
def BA : BandData :=
    ⟨⟨true,4134191441291⟩, 133142511887,
    ![⟨⟨false,1095114921777⟩,⟨false,1095665692211⟩⟩,
      ⟨⟨true,84957607807⟩,⟨true,84798963743⟩⟩, ⟨⟨false,8210998466⟩,⟨false,8233256545⟩⟩,
      ⟨⟨true,794102448⟩,⟨true,791118259⟩⟩, ⟨⟨false,81936558⟩,⟨false,82313258⟩⟩,
      ⟨⟨true,8451201⟩,⟨true,8403662⟩⟩, ⟨⟨false,900518⟩,⟨false,906462⟩⟩,
      ⟨⟨true,96130⟩,⟨true,95287⟩⟩, ⟨⟨false,10377⟩,⟨false,10596⟩⟩,
      ⟨⟨true,1203⟩,⟨true,1056⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239281461⟩,⟨false,1099784041567⟩⟩,
      ⟨⟨true,85355316791⟩,⟨true,85195975388⟩⟩, ⟨⟨false,8252118907⟩,⟨false,8274487227⟩⟩,
      ⟨⟨true,798336035⟩,⟨true,795336067⟩⟩, ⟨⟨false,82388570⟩,⟨false,82767360⟩⟩,
      ⟨⟨true,8499334⟩,⟨true,8451523⟩⟩, ⟨⟨false,905757⟩,⟨false,911735⟩⟩,
      ⟨⟨true,96700⟩,⟨true,95852⟩⟩, ⟨⟨false,10439⟩,⟨false,10660⟩⟩,
      ⟨⟨true,1210⟩,⟨true,1063⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4134191441291⟩, 134049674211,
    ![⟨⟨false,1093573781147⟩,⟨false,1095738731059⟩⟩,
      ⟨⟨true,98184441673⟩,⟨true,97809731150⟩⟩, ⟨⟨false,9659939698⟩,⟨false,9712073636⟩⟩,
      ⟨⟨true,986112288⟩,⟨true,979264051⟩⟩, ⟨⟨false,102304719⟩,⟨false,103176584⟩⟩,
      ⟨⟨true,10933106⟩,⟨true,10823841⟩⟩, ⟨⟨false,1164182⟩,⟨false,1177760⟩⟩,
      ⟨⟨true,127821⟩,⟨true,126103⟩⟩, ⟨⟨false,13792⟩,⟨false,14051⟩⟩,
      ⟨⟨true,1572⟩,⟨true,1489⟩⟩, ⟨⟨false,147⟩,⟨false,208⟩⟩, ⟨⟨true,47⟩,⟨false,12⟩⟩],
    ![⟨⟨false,1098432082334⟩,⟨false,1100592234201⟩⟩,
      ⟨⟨true,98678081546⟩,⟨true,98301500568⟩⟩, ⟨⟨false,9711318149⟩,⟨false,9763728648⟩⟩,
      ⟨⟨true,991586344⟩,⟨true,984700207⟩⟩, ⟨⟨false,102889451⟩,⟨false,103766300⟩⟩,
      ⟨⟨true,10997099⟩,⟨true,10887194⟩⟩, ⟨⟨false,1171121⟩,⟨false,1184781⟩⟩,
      ⟨⟨true,128595⟩,⟨true,126866⟩⟩, ⟨⟨false,13876⟩,⟨false,14137⟩⟩,
      ⟨⟨true,1582⟩,⟨true,1499⟩⟩, ⟨⟨false,148⟩,⟨false,210⟩⟩, ⟨⟨true,47⟩,⟨false,12⟩⟩,
      ⟨⟨true,19⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,581963082177583⟩,⟨false,583943560800123⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z24D
