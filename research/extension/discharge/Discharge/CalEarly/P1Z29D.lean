import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z29D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929480831614⟩
def d1 : SN := ⟨false,210929311973⟩
def BA : BandData :=
    ⟨⟨true,3706610701675⟩, 129125331419,
    ![⟨⟨false,1096666508451⟩,⟨false,1097185338936⟩⟩,
      ⟨⟨true,33998895049⟩,⟨true,33819191022⟩⟩, ⟨⟨false,5151873498⟩,⟨false,5169608140⟩⟩,
      ⟨⟨true,273919506⟩,⟨true,271307642⟩⟩, ⟨⟨false,42608140⟩,⟨false,42883323⟩⟩,
      ⟨⟨true,2640509⟩,⟨true,2601116⟩⟩, ⟨⟨false,416397⟩,⟨false,420747⟩⟩,
      ⟨⟨true,27820⟩,⟨true,27152⟩⟩, ⟨⟨false,4381⟩,⟨false,4529⟩⟩, ⟨⟨true,352⟩,⟨true,254⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254699328⟩,⟨false,1099768616275⟩⟩,
      ⟨⟨true,34135853862⟩,⟨true,33955501854⟩⟩, ⟨⟨false,5173260791⟩,⟨false,5191071336⟩⟩,
      ⟨⟨true,275240317⟩,⟨true,272614523⟩⟩, ⟨⟨false,42817191⟩,⟨false,43093952⟩⟩,
      ⟨⟨true,2654410⟩,⟨true,2614777⟩⟩, ⟨⟨false,418615⟩,⟨false,422990⟩⟩,
      ⟨⟨true,27975⟩,⟨true,27301⟩⟩, ⟨⟨false,4406⟩,⟨false,4552⟩⟩, ⟨⟨true,353⟩,⟨true,256⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3706610701675⟩, 130277970961,
    ![⟨⟨false,1095797497508⟩,⟨false,1096799370487⟩⟩,
      ⟨⟨true,62959048627⟩,⟨true,62745840604⟩⟩, ⟨⟨false,6398294942⟩,⟨false,6426350320⟩⟩,
      ⟨⟨true,533841054⟩,⟨true,530131009⟩⟩, ⟨⟨false,57435552⟩,⟨false,57899842⟩⟩,
      ⟨⟨true,5309152⟩,⟨true,5249300⟩⟩, ⟨⟨false,587069⟩,⟨false,594515⟩⟩,
      ⟨⟨true,57151⟩,⟨true,56159⟩⟩, ⟨⟨false,6384⟩,⟨false,6558⟩⟩, ⟨⟨true,676⟩,⟨true,598⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099011699053⟩,⟨false,1100011783911⟩⟩,
      ⟨⟨true,63226213616⟩,⟨true,63011982459⟩⟩, ⟨⟨false,6427126445⟩,⟨false,6455334325⟩⟩,
      ⟨⟨true,536498684⟩,⟨true,532766775⟩⟩, ⟨⟨false,57730322⟩,⟨false,58197480⟩⟩,
      ⟨⟨true,5337748⟩,⟨true,5277517⟩⟩, ⟨⟨false,590287⟩,⟨false,597784⟩⟩,
      ⟨⟨true,57472⟩,⟨true,56474⟩⟩, ⟨⟨false,6420⟩,⟨false,6596⟩⟩, ⟨⟨true,679⟩,⟨true,602⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11040221439684⟩,⟨false,11065837807141⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z29D
