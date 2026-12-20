import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z1D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553447879615⟩
def d1 : SN := ⟨false,232905859528⟩
def BA : BandData :=
    ⟨⟨true,4131789637350⟩, 133096466715,
    ![⟨⟨false,1095127579464⟩,⟨false,1095676723556⟩⟩,
      ⟨⟨true,84733004914⟩,⟨true,84574895986⟩⟩, ⟨⟨false,8187453332⟩,⟨false,8209595764⟩⟩,
      ⟨⟨true,790894893⟩,⟨true,787928111⟩⟩, ⟨⟨false,81592846⟩,⟨false,81967018⟩⟩,
      ⟨⟨true,8408520⟩,⟨true,8361319⟩⟩, ⟨⟨false,895864⟩,⟨false,901764⟩⟩,
      ⟨⟨true,95565⟩,⟨true,94725⟩⟩, ⟨⟨false,10315⟩,⟨false,10534⟩⟩,
      ⟨⟨true,1195⟩,⟨true,1048⟩⟩, ⟨⟨false,72⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099240079133⟩,⟨false,1099783243501⟩⟩,
      ⟨⟨true,85129107114⟩,⟨true,84970304922⟩⟩, ⟨⟨false,8228401079⟩,⟨false,8250652994⟩⟩,
      ⟨⟨true,795107095⟩,⟨true,792124648⟩⟩, ⟨⟨false,82042521⟩,⟨false,82418762⟩⟩,
      ⟨⟨true,8456369⟩,⟨true,8408898⟩⟩, ⟨⟨false,901070⟩,⟨false,907003⟩⟩,
      ⟨⟨true,96131⟩,⟨true,95286⟩⟩, ⟨⟨false,10376⟩,⟨false,10596⟩⟩,
      ⟨⟨true,1203⟩,⟨true,1055⟩⟩, ⟨⟨false,73⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,69⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4131789637350⟩, 135739220047,
    ![⟨⟨false,1093430814100⟩,⟨false,1095604792182⟩⟩,
      ⟨⟨true,99669651057⟩,⟨true,99287730431⟩⟩, ⟨⟨false,9934550148⟩,⟨false,9988440479⟩⟩,
      ⟨⟨true,1027688441⟩,⟨true,1020515190⟩⟩, ⟨⟨false,107974260⟩,⟨false,108899495⟩⟩,
      ⟨⟨true,11688685⟩,⟨true,11571243⟩⟩, ⟨⟨false,1260259⟩,⟨false,1275035⟩⟩,
      ⟨⟨true,140140⟩,⟨true,138254⟩⟩, ⟨⟨false,15313⟩,⟨false,15594⟩⟩,
      ⟨⟨true,1763⟩,⟨true,1679⟩⟩, ⟨⟨false,170⟩,⟨false,231⟩⟩, ⟨⟨true,49⟩,⟨false,9⟩⟩],
    ![⟨⟨false,1098427673761⟩,⟨false,1100596651462⟩⟩,
      ⟨⟨true,100184118995⟩,⟨true,99800273557⟩⟩, ⟨⟨false,9988782096⟩,⟨false,10042962411⟩⟩,
      ⟨⟨true,1033541008⟩,⟨true,1026327387⟩⟩, ⟨⟨false,108607320⟩,⟨false,109537941⟩⟩,
      ⟨⟨true,11758849⟩,⟨true,11640706⟩⟩, ⟨⟨false,1267963⟩,⟨false,1282829⟩⟩,
      ⟨⟨true,141011⟩,⟨true,139112⟩⟩, ⟨⟨false,15409⟩,⟨false,15693⟩⟩,
      ⟨⟨true,1774⟩,⟨true,1690⟩⟩, ⟨⟨false,172⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,8⟩⟩,
      ⟨⟨true,18⟩,⟨false,39⟩⟩, ⟨⟨true,28⟩,⟨false,28⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,565760620337258⟩,⟨false,567685932719312⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z1D
