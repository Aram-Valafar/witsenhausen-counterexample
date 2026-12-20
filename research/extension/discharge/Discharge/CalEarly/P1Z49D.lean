import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z49D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929474827600⟩
def d1 : SN := ⟨false,211069141948⟩
def BA : BandData :=
    ⟨⟨true,3709097373983⟩, 129105479630,
    ![⟨⟨false,1096772623792⟩,⟨false,1097063536866⟩⟩,
      ⟨⟨true,34521921119⟩,⟨true,34422393382⟩⟩, ⟨⟨false,5170950879⟩,⟨false,5181753223⟩⟩,
      ⟨⟨true,278087705⟩,⟨true,276488523⟩⟩, ⟨⟨false,42833462⟩,⟨false,43015656⟩⟩,
      ⟨⟨true,2679580⟩,⟨true,2653482⟩⟩, ⟨⟨false,419015⟩,⟨false,422118⟩⟩,
      ⟨⟨true,28217⟩,⟨true,27723⟩⟩, ⟨⟨false,4411⟩,⟨false,4543⟩⟩, ⟨⟨true,356⟩,⟨true,260⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367523015⟩,⟨false,1099655751426⟩⟩,
      ⟨⟨true,34661111314⟩,⟨true,34561158929⟩⟩, ⟨⟨false,5192438592⟩,⟨false,5203295375⟩⟩,
      ⟨⟨true,279429276⟩,⟨true,277820485⟩⟩, ⟨⟨false,43043719⟩,⟨false,43227088⟩⟩,
      ⟨⟨true,2693695⟩,⟨true,2667419⟩⟩, ⟨⟨false,421247⟩,⟨false,424370⟩⟩,
      ⟨⟨true,28375⟩,⟨true,27877⟩⟩, ⟨⟨false,4436⟩,⟨false,4567⟩⟩, ⟨⟨true,359⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709097373983⟩, 130278908957,
    ![⟨⟨false,1095928312376⟩,⟨false,1096640539579⟩⟩,
      ⟨⟨true,63365073021⟩,⟨true,63230565805⟩⟩, ⟨⟨false,6430874091⟩,⟨false,6449257280⟩⟩,
      ⟨⟨true,537698680⟩,⟨true,535226098⟩⟩, ⟨⟨false,57853919⟩,⟨false,58173768⟩⟩,
      ⟨⟨true,5349280⟩,⟨true,5307254⟩⟩, ⟨⟨false,592240⟩,⟨false,597634⟩⟩,
      ⟨⟨true,57590⟩,⟨true,56848⟩⟩, ⟨⟨false,6449⟩,⟨false,6595⟩⟩, ⟨⟨true,680⟩,⟨true,607⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099155030726⟩,⟨false,1099868340516⟩⟩,
      ⟨⟨true,63634369215⟩,⟨true,63499066300⟩⟩, ⟨⟨false,6459897274⟩,⟨false,6478396917⟩⟩,
      ⟨⟨true,540378204⟩,⟨true,537889166⟩⟩, ⟨⟨false,58151109⟩,⟨false,58473146⟩⟩,
      ⟨⟨true,5378115⟩,⟨true,5335796⟩⟩, ⟨⟨false,595488⟩,⟨false,600921⟩⟩,
      ⟨⟨true,57915⟩,⟨true,57167⟩⟩, ⟨⟨false,6486⟩,⟨false,6632⟩⟩, ⟨⟨true,684⟩,⟨true,611⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11372201104000⟩,⟨false,11386669841529⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z49D
