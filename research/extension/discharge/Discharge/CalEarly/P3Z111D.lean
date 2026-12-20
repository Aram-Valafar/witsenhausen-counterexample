import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z111D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553441739065⟩
def d1 : SN := ⟨false,233790154919⟩
def BA : BandData :=
    ⟨⟨true,4143342745246⟩, 133322848765,
    ![⟨⟨false,1095065294861⟩,⟨false,1095625284946⟩⟩,
      ⟨⟨true,85804397417⟩,⟨true,85636295036⟩⟩, ⟨⟨false,8299876698⟩,⟨false,8323768834⟩⟩,
      ⟨⟨true,806361952⟩,⟨true,803145505⟩⟩, ⟨⟨false,83238848⟩,⟨false,83646953⟩⟩,
      ⟨⟨true,8615556⟩,⟨true,8563965⟩⟩, ⟨⟨false,918202⟩,⟨false,924660⟩⟩,
      ⟨⟨true,98325⟩,⟨true,97418⟩⟩, ⟨⟨false,10618⟩,⟨false,10840⟩⟩,
      ⟨⟨true,1230⟩,⟨true,1087⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,77⟩,⟨false,54⟩⟩],
    ![⟨⟨false,1099235011975⟩,⟨false,1099788313186⟩⟩,
      ⟨⟨true,86208192713⟩,⟨true,86039403749⟩⟩, ⟨⟨false,8341656851⟩,⟨false,8365662215⟩⟩,
      ⟨⟨true,810677327⟩,⟨true,807444382⟩⟩, ⟨⟨false,83699801⟩,⟨false,84110111⟩⟩,
      ⟨⟨true,8664783⟩,⟨true,8612901⟩⟩, ⟨⟨false,923558⟩,⟨false,930055⟩⟩,
      ⟨⟨true,98908⟩,⟨true,97999⟩⟩, ⟨⟨false,10681⟩,⟨false,10905⟩⟩,
      ⟨⟨true,1237⟩,⟨true,1094⟩⟩, ⟨⟨false,81⟩,⟨false,213⟩⟩, ⟨⟨true,77⟩,⟨false,54⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,65⟩⟩, ⟨⟨true,44⟩,⟨false,87⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4143342745246⟩, 127677037105,
    ![⟨⟨false,1094091961768⟩,⟨false,1096230192251⟩⟩,
      ⟨⟨true,92572704725⟩,⟨true,92215508583⟩⟩, ⟨⟨false,8657575728⟩,⟨false,8704930078⟩⟩,
      ⟨⟨true,839380171⟩,⟨true,833451930⟩⟩, ⟨⟨false,82883453⟩,⟨false,83602308⟩⟩,
      ⟨⟨true,8426603⟩,⟨true,8340757⟩⟩, ⟨⟨false,854442⟩,⟨false,864621⟩⟩,
      ⟨⟨true,89326⟩,⟨true,88079⟩⟩, ⟨⟨false,9168⟩,⟨false,9369⟩⟩, ⟨⟨true,1010⟩,⟨true,929⟩⟩,
      ⟨⟨false,78⟩,⟨false,144⟩⟩, ⟨⟨true,42⟩,⟨false,23⟩⟩],
    ![⟨⟨false,1098445438941⟩,⟨false,1100578851490⟩⟩,
      ⟨⟨true,92992781694⟩,⟨true,92633944626⟩⟩, ⟨⟨false,8699189465⟩,⟨false,8746774128⟩⟩,
      ⟨⟨true,843598104⟩,⟨true,837639848⟩⟩, ⟨⟨false,83312498⟩,⟨false,84035107⟩⟩,
      ⟨⟨true,8471306⟩,⟨true,8385000⟩⟩, ⟨⟨false,859059⟩,⟨false,869294⟩⟩,
      ⟨⟨true,89816⟩,⟨true,88563⟩⟩, ⟨⟨false,9220⟩,⟨false,9421⟩⟩, ⟨⟨true,1015⟩,⟨true,935⟩⟩,
      ⟨⟨false,78⟩,⟨false,145⟩⟩, ⟨⟨true,42⟩,⟨false,23⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,647983047094105⟩,⟨false,650194982239037⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z111D
