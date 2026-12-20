import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z15D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553543844762⟩
def d1 : SN := ⟨false,233018993324⟩
def BA : BandData :=
    ⟨⟨true,4133250720576⟩, 133124459981,
    ![⟨⟨false,1095119878114⟩,⟨false,1095670011027⟩⟩,
      ⟨⟨true,84869805950⟩,⟨true,84711371628⟩⟩, ⟨⟨false,8201779696⟩,⟨false,8223992449⟩⟩,
      ⟨⟨true,792846752⟩,⟨true,789869388⟩⟩, ⟨⟨false,81801893⟩,⟨false,82177603⟩⟩,
      ⟨⟨true,8434481⟩,⟨true,8387073⟩⟩, ⟨⟨false,898694⟩,⟨false,904622⟩⟩,
      ⟨⟨true,95910⟩,⟨true,95066⟩⟩, ⟨⟨false,10352⟩,⟨false,10572⟩⟩,
      ⟨⟨true,1200⟩,⟨true,1053⟩⟩, ⟨⟨false,74⟩,⟨false,211⟩⟩, ⟨⟨true,80⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239594152⟩,⟨false,1099783728722⟩⟩,
      ⟨⟨true,85266885907⟩,⟨true,85107755845⟩⟩, ⟨⟨false,8242832477⟩,⟨false,8265155171⟩⟩,
      ⟨⟨true,797071960⟩,⟨true,794078862⟩⟩, ⟨⟨false,82252987⟩,⟨false,82630776⟩⟩,
      ⟨⟨true,8482501⟩,⟨true,8434824⟩⟩, ⟨⟨false,903920⟩,⟨false,909879⟩⟩,
      ⟨⟨true,96478⟩,⟨true,95630⟩⟩, ⟨⟨false,10415⟩,⟨false,10635⟩⟩,
      ⟨⟨true,1207⟩,⟨true,1060⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,80⟩,⟨false,57⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4133250720576⟩, 134710621394,
    ![⟨⟨false,1093518081839⟩,⟨false,1095686574070⟩⟩,
      ⟨⟨true,98765597870⟩,⟨true,98388070318⟩⟩, ⟨⟨false,9766906815⟩,⟨false,9819723938⟩⟩,
      ⟨⟨true,1002241039⟩,⟨true,995266916⟩⟩, ⟨⟨false,104495315⟩,⟨false,105387767⟩⟩,
      ⟨⟨true,11223887⟩,⟨true,11111479⟩⟩, ⟨⟨false,1201012⟩,⟨false,1215049⟩⟩,
      ⟨⟨true,132525⟩,⟨true,130743⟩⟩, ⟨⟨false,14371⟩,⟨false,14638⟩⟩,
      ⟨⟨true,1644⟩,⟨true,1561⟩⟩, ⟨⟨false,155⟩,⟨false,217⟩⟩, ⟨⟨true,48⟩,⟨false,11⟩⟩],
    ![⟨⟨false,1098430352164⟩,⟨false,1100593967777⟩⟩,
      ⟨⟨true,99267317432⟩,⟨true,98887898252⟩⟩, ⟨⟨false,9819387749⟩,⟨false,9872486629⟩⟩,
      ⟨⟨true,1007860761⟩,⟨true,1000847784⟩⟩, ⟨⟨false,105098572⟩,⟨false,105996163⟩⟩,
      ⟨⟨true,11290236⟩,⟨true,11177167⟩⟩, ⟨⟨false,1208243⟩,⟨false,1222364⟩⟩,
      ⟨⟨true,133335⟩,⟨true,131542⟩⟩, ⟨⟨false,14459⟩,⟨false,14729⟩⟩,
      ⟨⟨true,1654⟩,⟨true,1572⟩⟩, ⟨⟨false,156⟩,⟨false,218⟩⟩, ⟨⟨true,48⟩,⟨false,10⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,575563492683859⟩,⟨false,577522179258103⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z15D
