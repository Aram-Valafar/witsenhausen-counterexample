import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z84D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929399806868⟩
def d1 : SN := ⟨false,211190316041⟩
def BA : BandData :=
    ⟨⟨true,3711274716901⟩, 129099374729,
    ![⟨⟨false,1096822555401⟩,⟨false,1096999822925⟩⟩,
      ⟨⟨true,34988482761⟩,⟨true,34929525449⟩⟩, ⟨⟨false,5186455240⟩,⟨false,5193725342⟩⟩,
      ⟨⟨true,281879320⟩,⟨true,280793966⟩⟩, ⟨⟨false,43014714⟩,⟨false,43149458⟩⟩,
      ⟨⟨true,2715847⟩,⟨true,2696494⟩⟩, ⟨⟨false,421092⟩,⟨false,423557⟩⟩,
      ⟨⟨true,28593⟩,⟨true,28189⟩⟩, ⟨⟨false,4436⟩,⟨false,4559⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099423747022⟩,⟨false,1099599515555⟩⟩,
      ⟨⟨true,35129646778⟩,⟨true,35070375756⟩⟩, ⟨⟨false,5208027340⟩,⟨false,5215341091⟩⟩,
      ⟨⟨true,283239688⟩,⟨true,282146889⟩⟩, ⟨⟨false,43225947⟩,⟨false,43361676⟩⟩,
      ⟨⟨true,2730152⟩,⟨true,2710659⟩⟩, ⟨⟨false,423337⟩,⟨false,425820⟩⟩,
      ⟨⟨true,28750⟩,⟨true,28346⟩⟩, ⟨⟨false,4462⟩,⟨false,4583⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711274716901⟩, 130292571019,
    ![⟨⟨false,1095986974771⟩,⟨false,1096557519409⟩⟩,
      ⟨⟨true,63730432044⟩,⟨true,63634109308⟩⟩, ⟨⟨false,6457420207⟩,⟨false,6471113409⟩⟩,
      ⟨⟨true,541281158⟩,⟨true,539409067⟩⟩, ⟨⟨false,58191546⟩,⟨false,58441408⟩⟩,
      ⟨⟨true,5387622⟩,⟨true,5354235⟩⟩, ⟨⟨false,596366⟩,⟨false,600768⟩⟩,
      ⟨⟨true,58021⟩,⟨true,57400⟩⟩, ⟨⟨false,6500⟩,⟨false,6632⟩⟩, ⟨⟨true,685⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099225150715⟩,⟨false,1099798179498⟩⟩,
      ⟨⟨true,64001616683⟩,⟨true,63904614870⟩⟩, ⟨⟨false,6486604149⟩,⟨false,6500395854⟩⟩,
      ⟨⟨true,543980745⟩,⟨true,542094861⟩⟩, ⟨⟨false,58490720⟩,⟨false,58742443⟩⟩,
      ⟨⟨true,5416685⟩,⟨true,5383047⟩⟩, ⟨⟨false,599639⟩,⟨false,604077⟩⟩,
      ⟨⟨true,58350⟩,⟨true,57724⟩⟩, ⟨⟨false,6537⟩,⟨false,6669⟩⟩, ⟨⟨true,689⟩,⟨true,617⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11666550868925⟩,⟨false,11675297456344⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z84D
