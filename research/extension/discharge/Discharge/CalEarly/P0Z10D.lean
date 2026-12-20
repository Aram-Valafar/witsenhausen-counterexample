import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z10D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610901714920⟩
def d1 : SN := ⟨false,205527950153⟩
def BA : BandData :=
    ⟨⟨true,3610468528010⟩, 128694816354,
    ![⟨⟨false,1096297576885⟩,⟨false,1098004401778⟩⟩, ⟨⟨false,160113712⟩,⟨false,465048035⟩⟩,
      ⟨⟨false,4702204212⟩,⟨false,4722802879⟩⟩, ⟨⟨false,696624⟩,⟨false,4260425⟩⟩,
      ⟨⟨false,37538340⟩,⟨false,37801302⟩⟩, ⟨⟨true,245⟩,⟨false,47561⟩⟩,
      ⟨⟨false,360594⟩,⟨false,364406⟩⟩, ⟨⟨true,128⟩,⟨false,624⟩⟩,
      ⟨⟨false,3750⟩,⟨false,3897⟩⟩, ⟨⟨true,53⟩,⟨false,58⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1098659164358⟩,⟨false,1100364752631⟩⟩, ⟨⟨false,161004040⟩,⟨false,466641722⟩⟩,
      ⟨⟨false,4721053078⟩,⟨false,4741714438⟩⟩, ⟨⟨false,699825⟩,⟨false,4280945⟩⟩,
      ⟨⟨false,37719465⟩,⟨false,37983630⟩⟩, ⟨⟨true,252⟩,⟨false,47816⟩⟩,
      ⟨⟨false,362499⟩,⟨false,366329⟩⟩, ⟨⟨true,132⟩,⟨false,628⟩⟩,
      ⟨⟨false,3771⟩,⟨false,3920⟩⟩, ⟨⟨true,53⟩,⟨false,58⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3610468528010⟩, 129152685700,
    ![⟨⟨false,1095985539415⟩,⟨false,1097868489705⟩⟩,
      ⟨⟨true,33985058014⟩,⟨true,33747472816⟩⟩, ⟨⟨false,5145157729⟩,⟨false,5174007784⟩⟩,
      ⟨⟨true,273961110⟩,⟨true,270557787⟩⟩, ⟨⟨false,42533876⟩,⟨false,42931194⟩⟩,
      ⟨⟨true,2642472⟩,⟨true,2592249⟩⟩, ⟨⟨false,415502⟩,⟨false,421350⟩⟩,
      ⟨⟨true,27856⟩,⟨true,27041⟩⟩, ⟨⟨false,4370⟩,⟨false,4536⟩⟩, ⟨⟨true,353⟩,⟨true,253⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1098571707187⟩,⟨false,1100452352546⟩⟩,
      ⟨⟨true,34121891239⟩,⟨true,33883550287⟩⟩, ⟨⟨false,5166520364⟩,⟨false,5195482002⟩⟩,
      ⟨⟨true,275281682⟩,⟨true,271861403⟩⟩, ⟨⟨false,42742593⟩,⟨false,43142007⟩⟩,
      ⟨⟨true,2656380⟩,⟨true,2605866⟩⟩, ⟨⟨false,417714⟩,⟨false,423597⟩⟩,
      ⟨⟨true,28014⟩,⟨true,27191⟩⟩, ⟨⟨false,4395⟩,⟨false,4560⟩⟩, ⟨⟨true,354⟩,⟨true,255⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2284805747173⟩,⟨false,2301999332087⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z10D
