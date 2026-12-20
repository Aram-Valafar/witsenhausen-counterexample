import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z105D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553486694781⟩
def d1 : SN := ⟨false,233742201834⟩
def BA : BandData :=
    ⟨⟨true,4142708312423⟩, 133310139309,
    ![⟨⟨false,1095068788902⟩,⟨false,1095628019979⟩⟩,
      ⟨⟨true,85746183420⟩,⟨true,85579024511⟩⟩, ⟨⟨false,8293750439⟩,⟨false,8317482510⟩⟩,
      ⟨⟨true,805510980⟩,⟨true,802317178⟩⟩, ⟨⟨false,83148815⟩,⟨false,83553879⟩⟩,
      ⟨⟨true,8604088⟩,⟨true,8552889⟩⟩, ⟨⟨false,916976⟩,⟨false,923385⟩⟩,
      ⟨⟨true,98171⟩,⟨true,97271⟩⟩, ⟨⟨false,10600⟩,⟨false,10823⟩⟩,
      ⟨⟨true,1228⟩,⟨true,1085⟩⟩, ⟨⟨false,79⟩,⟨false,212⟩⟩, ⟨⟨true,77⟩,⟨false,55⟩⟩],
    ![⟨⟨false,1099235356294⟩,⟨false,1099787968694⟩⟩,
      ⟨⟨true,86149558378⟩,⟨true,85981711112⟩⟩, ⟨⟨false,8335484767⟩,⟨false,8359329853⟩⟩,
      ⟨⟨true,809820669⟩,⟨true,806610434⟩⟩, ⟨⟨false,83609144⟩,⟨false,84016405⟩⟩,
      ⟨⟨true,8653236⟩,⟨true,8601750⟩⟩, ⟨⟨false,922325⟩,⟨false,928770⟩⟩,
      ⟨⟨true,98754⟩,⟨true,97849⟩⟩, ⟨⟨false,10665⟩,⟨false,10888⟩⟩,
      ⟨⟨true,1235⟩,⟨true,1092⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,54⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4142708312423⟩, 128115644336,
    ![⟨⟨false,1094057323425⟩,⟨false,1096197122574⟩⟩,
      ⟨⟨true,92959426432⟩,⟨true,92601404785⟩⟩, ⟨⟨false,8724844074⟩,⟨false,8772457629⟩⟩,
      ⟨⟨true,848978696⟩,⟨true,842998556⟩⟩, ⟨⟨false,84124211⟩,⟨false,84851795⟩⟩,
      ⟨⟨true,8582768⟩,⟨true,8495588⟩⟩, ⟨⟨false,873294⟩,⟨false,883664⟩⟩,
      ⟨⟨true,91611⟩,⟨true,90337⟩⟩, ⟨⟨false,9436⟩,⟨false,9640⟩⟩, ⟨⟨true,1041⟩,⟨true,961⟩⟩,
      ⟨⟨false,81⟩,⟨false,148⟩⟩, ⟨⟨true,42⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1098444642196⟩,⟨false,1100579649784⟩⟩,
      ⟨⟨true,93384317401⟩,⟨true,93024638359⟩⟩, ⟨⟨false,8767081256⟩,⟨false,8814928102⟩⟩,
      ⟨⟨true,853274903⟩,⟨true,847264265⟩⟩, ⟨⟨false,84562727⟩,⟨false,85294139⟩⟩,
      ⟨⟨true,8628615⟩,⟨true,8540966⟩⟩, ⟨⟨false,878045⟩,⟨false,888473⟩⟩,
      ⟨⟨true,92117⟩,⟨true,90837⟩⟩, ⟨⟨false,9489⟩,⟨false,9694⟩⟩, ⟨⟨true,1047⟩,⟨true,966⟩⟩,
      ⟨⟨false,82⟩,⟨false,149⟩⟩, ⟨⟨true,42⟩,⟨false,22⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,643177250528497⟩,⟨false,645372052824489⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z105D
