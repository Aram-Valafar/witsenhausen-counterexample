import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z92D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929386820230⟩
def d1 : SN := ⟨false,211204463193⟩
def BA : BandData :=
    ⟨⟨true,3711530284665⟩, 129100545222,
    ![⟨⟨false,1096821639333⟩,⟨false,1096999117613⟩⟩,
      ⟨⟨true,35045331817⟩,⟨true,34986220618⟩⟩, ⟨⟨false,5188061860⟩,⟨false,5195352265⟩⟩,
      ⟨⟨true,282353118⟩,⟨true,281265277⟩⟩, ⟨⟨false,43033106⟩,⟨false,43168167⟩⟩,
      ⟨⟨true,2720496⟩,⟨true,2701107⟩⟩, ⟨⟨false,421297⟩,⟨false,423768⟩⟩,
      ⟨⟨true,28642⟩,⟨true,28238⟩⟩, ⟨⟨false,4439⟩,⟨false,4560⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099423641893⟩,⟨false,1099599620700⟩⟩,
      ⟨⟨true,35186732885⟩,⟨true,35127307593⟩⟩, ⟨⟨false,5209643218⟩,⟨false,5216977359⟩⟩,
      ⟨⟨true,283715808⟩,⟨true,282620514⟩⟩, ⟨⟨false,43244442⟩,⟨false,43380486⟩⟩,
      ⟨⟨true,2734824⟩,⟨true,2715294⟩⟩, ⟨⟨false,423543⟩,⟨false,426030⟩⟩,
      ⟨⟨true,28802⟩,⟨true,28395⟩⟩, ⟨⟨false,4463⟩,⟨false,4586⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711530284665⟩, 130296068360,
    ![⟨⟨false,1095985011325⟩,⟨false,1096556639361⟩⟩,
      ⟨⟨true,63775303543⟩,⟨true,63678823962⟩⟩, ⟨⟨false,6460244519⟩,⟨false,6473958955⟩⟩,
      ⟨⟨true,541736081⟩,⟨true,539861173⟩⟩, ⟨⟨false,58226854⟩,⟨false,58477087⟩⟩,
      ⟨⟨true,5392637⟩,⟨true,5359202⟩⟩, ⟨⟨false,596789⟩,⟨false,601198⟩⟩,
      ⟨⟨true,58080⟩,⟨true,57457⟩⟩, ⟨⟨false,6506⟩,⟨false,6636⟩⟩, ⟨⟨true,685⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099224607150⟩,⟨false,1099798723346⟩⟩,
      ⟨⟨true,64046716098⟩,⟨true,63949556376⟩⟩, ⟨⟨false,6489446183⟩,⟨false,6503259273⟩⟩,
      ⟨⟨true,544438181⟩,⟨true,542549462⟩⟩, ⟨⟨false,58526241⟩,⟨false,58778335⟩⟩,
      ⟨⟨true,5421728⟩,⟨true,5388042⟩⟩, ⟨⟨false,600065⟩,⟨false,604507⟩⟩,
      ⟨⟨true,58408⟩,⟨true,57782⟩⟩, ⟨⟨false,6543⟩,⟨false,6673⟩⟩, ⟨⟨true,689⟩,⟨true,618⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11701100790972⟩,⟨false,11709881427521⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z92D
