import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z56D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526666492920⟩
def d1 : SN := ⟨false,221270159258⟩
def BA : BandData :=
    ⟨⟨true,3890040119384⟩, 130289928287,
    ![⟨⟨false,1096052724704⟩,⟨false,1096525829955⟩⟩,
      ⟨⟨true,63201389816⟩,⟨true,63034664045⟩⟩, ⟨⟨false,6420085985⟩,⟨false,6440347458⟩⟩,
      ⟨⟨true,536239508⟩,⟨true,533529595⟩⟩, ⟨⟨false,57756753⟩,⟨false,58075714⟩⟩,
      ⟨⟨true,5334657⟩,⟨true,5294028⟩⟩, ⟨⟨false,591732⟩,⟨false,596575⟩⟩,
      ⟨⟨true,57458⟩,⟨true,56753⟩⟩, ⟨⟨false,6426⟩,⟨false,6617⟩⟩, ⟨⟨true,708⟩,⟨true,574⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099277882422⟩,⟨false,1099745422832⟩⟩,
      ⟨⟨true,63469815055⟩,⟨true,63302453412⟩⟩, ⟨⟨false,6449072183⟩,⟨false,6469426179⟩⟩,
      ⟨⟨true,538910690⟩,⟨true,536187041⟩⟩, ⟨⟨false,58053790⟩,⟨false,58374458⟩⟩,
      ⟨⟨true,5363405⟩,⟨true,5322545⟩⟩, ⟨⟨false,594985⟩,⟨false,599856⟩⟩,
      ⟨⟨true,57784⟩,⟨true,57075⟩⟩, ⟨⟨false,6464⟩,⟨false,6655⟩⟩, ⟨⟨true,713⟩,⟨true,579⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3890040119384⟩, 133225503487,
    ![⟨⟨false,1094964695558⟩,⟨false,1095779520295⟩⟩,
      ⟨⟨true,85323945410⟩,⟨true,85129121433⟩⟩, ⟨⟨false,8244674539⟩,⟨false,8272437468⟩⟩,
      ⟨⟨true,799382445⟩,⟨true,795647219⟩⟩, ⟨⟨false,82409148⟩,⟨false,82888920⟩⟩,
      ⟨⟨true,8522084⟩,⟨true,8460969⟩⟩, ⟨⟨false,906620⟩,⟨false,914302⟩⟩,
      ⟨⟨true,97049⟩,⟨true,96036⟩⟩, ⟨⟨false,10483⟩,⟨false,10664⟩⟩,
      ⟨⟨true,1182⟩,⟨true,1101⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099106652125⟩,⟨false,1099916752644⟩⟩,
      ⟨⟨true,85724235948⟩,⟨true,85528471868⟩⟩, ⟨⟨false,8286038902⟩,⟨false,8313950072⟩⟩,
      ⟨⟨true,803650872⟩,⟨true,799894484⟩⟩, ⟨⟨false,82864285⟩,⟨false,83346889⟩⟩,
      ⟨⟨true,8570683⟩,⟨true,8509197⟩⟩, ⟨⟨false,911896⟩,⟨false,919627⟩⟩,
      ⟨⟨true,97625⟩,⟨true,96606⟩⟩, ⟨⟨false,10547⟩,⟨false,10729⟩⟩,
      ⟨⟨true,1189⟩,⟨true,1109⟩⟩, ⟨⟨false,101⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,68114603321314⟩,⟨false,68235433659412⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z56D
