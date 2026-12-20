import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z70D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553646858468⟩
def d1 : SN := ⟨false,233461813178⟩
def BA : BandData :=
    ⟨⟨true,4139017149683⟩, 133236383988,
    ![⟨⟨false,1095089130057⟩,⟨false,1095643954139⟩⟩,
      ⟨⟨true,85405630578⟩,⟨true,85243975159⟩⟩, ⟨⟨false,8258072986⟩,⟨false,8280873927⟩⟩,
      ⟨⟨true,800553775⟩,⟨true,797491502⟩⟩, ⟨⟨false,82625513⟩,⟨false,83012948⟩⟩,
      ⟨⟨true,8537430⟩,⟨true,8488495⟩⟩, ⟨⟨false,909865⟩,⟨false,915987⟩⟩,
      ⟨⟨true,97279⟩,⟨true,96413⟩⟩, ⟨⟨false,10503⟩,⟨false,10723⟩⟩,
      ⟨⟨true,1217⟩,⟨true,1073⟩⟩, ⟨⟨false,77⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099237354946⟩,⟨false,1099785969041⟩⟩,
      ⟨⟨true,85806556820⟩,⟨true,85644202721⟩⟩, ⟨⟨false,8299540969⟩,⟨false,8322453695⟩⟩,
      ⟨⟨true,804830418⟩,⟨true,801752064⟩⟩, ⟨⟨false,83082236⟩,⟨false,83471805⟩⟩,
      ⟨⟨true,8586135⟩,⟨true,8536922⟩⟩, ⟨⟨false,915166⟩,⟨false,921324⟩⟩,
      ⟨⟨true,97856⟩,⟨true,96986⟩⟩, ⟨⟨false,10567⟩,⟨false,10787⟩⟩,
      ⟨⟨true,1224⟩,⟨true,1080⟩⟩, ⟨⟨false,78⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩,
      ⟨⟨true,45⟩,⟨false,89⟩⟩, ⟨⟨true,67⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,89⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4139017149683⟩, 130676307447,
    ![⟨⟨false,1093852509735⟩,⟨false,1096001304688⟩⟩,
      ⟨⟨true,95215659734⟩,⟨true,94852797408⟩⟩, ⟨⟨false,9122830654⟩,⟨false,9171971641⟩⟩,
      ⟨⟨true,906478418⟩,⟨true,900189374⟩⟩, ⟨⟨false,91649272⟩,⟨false,92429376⟩⟩,
      ⟨⟨true,9541365⟩,⟨true,9446072⟩⟩, ⟨⟨false,990421⟩,⟨false,1001973⟩⟩,
      ⟨⟨true,105976⟩,⟨true,104540⟩⟩, ⟨⟨false,11142⟩,⟨false,11366⟩⟩,
      ⟨⟨true,1246⟩,⟨true,1165⟩⟩, ⟨⟨false,106⟩,⟨false,171⟩⟩, ⟨⟨true,44⟩,⟨false,18⟩⟩],
    ![⟨⟨false,1098440068463⟩,⟨false,1100584232426⟩⟩,
      ⟨⟨true,95669392027⟩,⟨true,95304774080⟩⟩, ⟨⟨false,9168849273⟩,⟨false,9218241483⟩⟩,
      ⟨⟨true,911255154⟩,⟨true,904932673⟩⟩, ⟨⟨false,92146638⟩,⟨false,92931017⟩⟩,
      ⟨⟨true,9594413⟩,⟨true,9498584⟩⟩, ⟨⟨false,996029⟩,⟨false,1007648⟩⟩,
      ⟨⟨true,106586⟩,⟨true,105142⟩⟩, ⟨⟨false,11207⟩,⟨false,11432⟩⟩,
      ⟨⟨true,1253⟩,⟨true,1172⟩⟩, ⟨⟨false,107⟩,⟨false,171⟩⟩, ⟨⟨true,44⟩,⟨false,18⟩⟩,
      ⟨⟨true,20⟩,⟨false,42⟩⟩, ⟨⟨true,31⟩,⟨false,31⟩⟩, ⟨⟨true,21⟩,⟨false,41⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,615906467330361⟩,⟨false,618004182628024⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z70D
