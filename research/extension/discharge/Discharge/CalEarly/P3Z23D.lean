import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z23D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553585933352⟩
def d1 : SN := ⟨false,233083566603⟩
def BA : BandData :=
    ⟨⟨true,4134086860791⟩, 133140503966,
    ![⟨⟨false,1095115472658⟩,⟨false,1095666172228⟩⟩,
      ⟨⟨true,84947857539⟩,⟨true,84789236756⟩⟩, ⟨⟨false,8209973809⟩,⟨false,8232226855⟩⟩,
      ⟨⟨true,793962891⟩,⟨true,790979461⟩⟩, ⟨⟨false,81921583⟩,⟨false,82298175⟩⟩,
      ⟨⟨true,8449341⟩,⟨true,8401816⟩⟩, ⟨⟨false,900314⟩,⟨false,906257⟩⟩,
      ⟨⟨true,96106⟩,⟨true,95262⟩⟩, ⟨⟨false,10374⟩,⟨false,10593⟩⟩,
      ⟨⟨true,1202⟩,⟨true,1056⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239316216⟩,⟨false,1099784006795⟩⟩,
      ⟨⟨true,85345496612⟩,⟨true,85186178675⟩⟩, ⟨⟨false,8251086731⟩,⟨false,8273449978⟩⟩,
      ⟨⟨true,798195546⟩,⟨true,795196342⟩⟩, ⟨⟨false,82373493⟩,⟨false,82752171⟩⟩,
      ⟨⟨true,8497463⟩,⟨true,8449666⟩⟩, ⟨⟨false,905552⟩,⟨false,911528⟩⟩,
      ⟨⟨true,96676⟩,⟨true,95827⟩⟩, ⟨⟨false,10437⟩,⟨false,10658⟩⟩,
      ⟨⟨true,1210⟩,⟨true,1062⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4134086860791⟩, 134123101398,
    ![⟨⟨false,1093567607828⟩,⟨false,1095732951954⟩⟩,
      ⟨⟨true,98249013719⟩,⟨true,97873990378⟩⟩, ⟨⟨false,9671793867⟩,⟨false,9724003470⟩⟩,
      ⟨⟨true,987895513⟩,⟨true,981033370⟩⟩, ⟨⟨false,102546362⟩,⟨false,103420496⟩⟩,
      ⟨⟨true,10965109⟩,⟨true,10855499⟩⟩, ⟨⟨false,1168227⟩,⟨false,1181856⟩⟩,
      ⟨⟨true,128336⟩,⟨true,126611⟩⟩, ⟨⟨false,13855⟩,⟨false,14115⟩⟩,
      ⟨⟨true,1580⟩,⟨true,1498⟩⟩, ⟨⟨false,148⟩,⟨false,209⟩⟩, ⟨⟨true,47⟩,⟨false,12⟩⟩],
    ![⟨⟨false,1098431889765⟩,⟨false,1100592427149⟩⟩,
      ⟨⟨true,98743546884⟩,⟨true,98366650746⟩⟩, ⟨⟨false,9723293930⟩,⟨false,9775780666⟩⟩,
      ⟨⟨true,993385602⟩,⟨true,986485451⟩⟩, ⟨⟨false,103133128⟩,⟨false,104012263⟩⟩,
      ⟨⟨true,11029359⟩,⟨true,10919107⟩⟩, ⟨⟨false,1175198⟩,⟨false,1188908⟩⟩,
      ⟨⟨true,129114⟩,⟨true,127379⟩⟩, ⟨⟨false,13940⟩,⟨false,14202⟩⟩,
      ⟨⟨true,1590⟩,⟨true,1507⟩⟩, ⟨⟨false,149⟩,⟨false,210⟩⟩, ⟨⟨true,47⟩,⟨false,12⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,581248199347351⟩,⟨false,583226242927793⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z23D
