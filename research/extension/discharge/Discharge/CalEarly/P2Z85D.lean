import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z85D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526595028866⟩
def d1 : SN := ⟨false,221465791114⟩
def BA : BandData :=
    ⟨⟨true,3893522648590⟩, 130322407012,
    ![⟨⟨false,1096037964937⟩,⟨false,1096515332391⟩⟩,
      ⟨⟨true,63605044519⟩,⟨true,63434116131⟩⟩, ⟨⟨false,6444949082⟩,⟨false,6465842685⟩⟩,
      ⟨⟨true,540329934⟩,⟨true,537538952⟩⟩, ⟨⟨false,58066381⟩,⟨false,58395801⟩⟩,
      ⟨⟨true,5379779⟩,⟨true,5337877⟩⟩, ⟨⟨false,595432⟩,⟨false,600433⟩⟩,
      ⟨⟨true,57982⟩,⟨true,57258⟩⟩, ⟨⟨false,6473⟩,⟨false,6665⟩⟩, ⟨⟨true,714⟩,⟨true,580⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099275884337⟩,⟨false,1099747421771⟩⟩,
      ⟨⟨true,63875498686⟩,⟨true,63703937546⟩⟩, ⟨⟨false,6474092613⟩,⟨false,6495079865⟩⟩,
      ⟨⟨true,543023539⟩,⟨true,540218590⟩⟩, ⟨⟨false,58365292⟩,⟨false,58696461⟩⟩,
      ⟨⟨true,5408787⟩,⟨true,5366652⟩⟩, ⟨⟨false,598708⟩,⟨false,603737⟩⟩,
      ⟨⟨true,58309⟩,⟨true,57581⟩⟩, ⟨⟨false,6510⟩,⟨false,6702⟩⟩, ⟨⟨true,719⟩,⟨true,584⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3893522648590⟩, 133289194795,
    ![⟨⟨false,1094944980607⟩,⟨false,1095766908492⟩⟩,
      ⟨⟨true,85626563542⟩,⟨true,85430252593⟩⟩, ⟨⟨false,8276758709⟩,⟨false,8304775975⟩⟩,
      ⟨⟨true,803760749⟩,⟨true,799988670⟩⟩, ⟨⟨false,82880162⟩,⟨false,83365084⟩⟩,
      ⟨⟨true,8580744⟩,⟨true,8518945⟩⟩, ⟨⟨false,913023⟩,⟨false,920796⟩⟩,
      ⟨⟨true,97832⟩,⟨true,96808⟩⟩, ⟨⟨false,10569⟩,⟨false,10751⟩⟩,
      ⟨⟨true,1193⟩,⟨true,1112⟩⟩, ⟨⟨false,102⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099103115024⟩,⟨false,1099920292363⟩⟩,
      ⟨⟨true,86029046331⟩,⟨true,85831785256⟩⟩, ⟨⟨false,8318359848⟩,⟨false,8346527004⟩⟩,
      ⟨⟨true,808058552⟩,⟨true,804265074⟩⟩, ⟨⟨false,83338518⟩,⟨false,83826304⟩⟩,
      ⟨⟨true,8629736⟩,⟨true,8567561⟩⟩, ⟨⟨false,918344⟩,⟨false,926165⟩⟩,
      ⟨⟨true,98413⟩,⟨true,97382⟩⟩, ⟨⟨false,10633⟩,⟨false,10816⟩⟩,
      ⟨⟨true,1200⟩,⟨true,1120⟩⟩, ⟨⟨false,103⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,34⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,70278313977303⟩,⟨false,70403593603727⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z85D
