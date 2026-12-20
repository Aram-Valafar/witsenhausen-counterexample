import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z76D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929421093526⟩
def d1 : SN := ⟨false,211164671843⟩
def BA : BandData :=
    ⟨⟨true,3710812181837⟩, 129113670084,
    ![⟨⟨false,1096766343070⟩,⟨false,1097058970234⟩⟩,
      ⟨⟨true,34906733441⟩,⟨true,34805390828⟩⟩, ⟨⟨false,5181647995⟩,⟨false,5192687301⟩⟩,
      ⟨⟨true,281294022⟩,⟨true,279666293⟩⟩, ⟨⟨false,42955697⟩,⟨false,43141463⟩⟩,
      ⟨⟨true,2711045⟩,⟨true,2684525⟩⟩, ⟨⟨false,420374⟩,⟨false,423528⟩⟩,
      ⟨⟨true,28552⟩,⟨true,28051⟩⟩, ⟨⟨false,4427⟩,⟨false,4558⟩⟩, ⟨⟨true,361⟩,⟨true,265⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366684402⟩,⟨false,1099656590260⟩⟩,
      ⟨⟨true,35047524662⟩,⟨true,34945755213⟩⟩, ⟨⟨false,5203197520⟩,⟨false,5214292011⟩⟩,
      ⟨⟨true,282651315⟩,⟨true,281013871⟩⟩, ⟨⟨false,43166634⟩,⟨false,43353598⟩⟩,
      ⟨⟨true,2725322⟩,⟨true,2698625⟩⟩, ⟨⟨false,422613⟩,⟨false,425789⟩⟩,
      ⟨⟨true,28710⟩,⟨true,28207⟩⟩, ⟨⟨false,4454⟩,⟨false,4585⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710812181837⟩, 130302405573,
    ![⟨⟨false,1095914829797⟩,⟨false,1096634897782⟩⟩,
      ⟨⟨true,63668956404⟩,⟨true,63533093574⟩⟩, ⟨⟨false,6449847145⟩,⟨false,6468420053⟩⟩,
      ⟨⟨true,540772211⟩,⟨true,538274383⟩⟩, ⟨⟨false,58090676⟩,⟨false,58413841⟩⟩,
      ⟨⟨true,5383115⟩,⟨true,5340670⟩⟩, ⟨⟨false,595073⟩,⟨false,600520⟩⟩,
      ⟨⟨true,57981⟩,⟨true,57231⟩⟩, ⟨⟨false,6484⟩,⟨false,6629⟩⟩, ⟨⟨true,685⟩,⟨true,612⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099151106892⟩,⟨false,1099872266910⟩⟩,
      ⟨⟨true,63939791197⟩,⟨true,63803124802⟩⟩, ⟨⟨false,6478989279⟩,⟨false,6497679873⟩⟩,
      ⟨⟨true,543468684⟩,⟨true,540954230⟩⟩, ⟨⟨false,58389292⟩,⟨false,58714665⟩⟩,
      ⟨⟨true,5412148⟩,⟨true,5369408⟩⟩, ⟨⟨false,598339⟩,⟨false,603826⟩⟩,
      ⟨⟨true,58308⟩,⟨true,57555⟩⟩, ⟨⟨false,6520⟩,⟨false,6667⟩⟩, ⟨⟨true,688⟩,⟨true,616⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11601141607303⟩,⟨false,11615968431399⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z76D
