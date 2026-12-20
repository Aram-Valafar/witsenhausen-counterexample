import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z83D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929401368089⟩
def d1 : SN := ⟨false,211188547578⟩
def BA : BandData :=
    ⟨⟨true,3711242789727⟩, 129099228574,
    ![⟨⟨false,1096822669849⟩,⟨false,1096999910978⟩⟩,
      ⟨⟨true,34981375356⟩,⟨true,34922437278⟩⟩, ⟨⟨false,5186254594⟩,⟨false,5193522155⟩⟩,
      ⟨⟨true,281820094⟩,⟨true,280735052⟩⟩, ⟨⟨false,43012420⟩,⟨false,43147124⟩⟩,
      ⟨⟨true,2715267⟩,⟨true,2695917⟩⟩, ⟨⟨false,421066⟩,⟨false,423533⟩⟩,
      ⟨⟨true,28587⟩,⟨true,28183⟩⟩, ⟨⟨false,4436⟩,⟨false,4559⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099423760189⟩,⟨false,1099599502385⟩⟩,
      ⟨⟨true,35122509738⟩,⟨true,35063257999⟩⟩, ⟨⟨false,5207825535⟩,⟨false,5215136740⟩⟩,
      ⟨⟨true,283180167⟩,⟨true,282087680⟩⟩, ⟨⟨false,43223639⟩,⟨false,43359328⟩⟩,
      ⟨⟨true,2729569⟩,⟨true,2710081⟩⟩, ⟨⟨false,423311⟩,⟨false,425792⟩⟩,
      ⟨⟨true,28745⟩,⟨true,28340⟩⟩, ⟨⟨false,4461⟩,⟨false,4583⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711242789727⟩, 130292134266,
    ![⟨⟨false,1095987220123⟩,⟨false,1096557629388⟩⟩,
      ⟨⟨true,63724821552⟩,⟨true,63628518411⟩⟩, ⟨⟨false,6457067292⟩,⟨false,6470757843⟩⟩,
      ⟨⟨true,541224295⟩,⟨true,539352556⟩⟩, ⟨⟨false,58187135⟩,⟨false,58436951⟩⟩,
      ⟨⟨true,5386995⟩,⟨true,5353614⟩⟩, ⟨⟨false,596312⟩,⟨false,600715⟩⟩,
      ⟨⟨true,58015⟩,⟨true,57393⟩⟩, ⟨⟨false,6500⟩,⟨false,6631⟩⟩, ⟨⟨true,685⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,113⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099225218609⟩,⟨false,1099798111568⟩⟩,
      ⟨⟨true,63995977702⟩,⟨true,63898995617⟩⟩, ⟨⟨false,6486249019⟩,⟨false,6500038054⟩⟩,
      ⟨⟨true,543923568⟩,⟨true,542038036⟩⟩, ⟨⟨false,58486283⟩,⟨false,58737958⟩⟩,
      ⟨⟨true,5416053⟩,⟨true,5382422⟩⟩, ⟨⟨false,599587⟩,⟨false,604022⟩⟩,
      ⟨⟨true,58342⟩,⟨true,57718⟩⟩, ⟨⟨false,6537⟩,⟨false,6668⟩⟩, ⟨⟨true,688⟩,⟨true,617⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11662239910705⟩,⟨false,11670982248959⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z83D
