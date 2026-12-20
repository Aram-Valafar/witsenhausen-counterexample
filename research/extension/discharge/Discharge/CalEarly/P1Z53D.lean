import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z53D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929469408803⟩
def d1 : SN := ⟨false,211083297183⟩
def BA : BandData :=
    ⟨⟨true,3709350649156⟩, 129106686861,
    ![⟨⟨false,1096771701606⟩,⟨false,1097062859569⟩⟩,
      ⟨⟨true,34578981866⟩,⟨true,34479185555⟩⟩, ⟨⟨false,5172528356⟩,⟨false,5183365716⟩⟩,
      ⟨⟨true,278562882⟩,⟨true,276959479⟩⟩, ⟨⟨false,42851485⟩,⟨false,43034203⟩⟩,
      ⟨⟨true,2684241⟩,⟨true,2658082⟩⟩, ⟨⟨false,419215⟩,⟨false,422327⟩⟩,
      ⟨⟨true,28267⟩,⟨true,27774⟩⟩, ⟨⟨false,4414⟩,⟨false,4544⟩⟩, ⟨⟨true,356⟩,⟨true,261⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367404504⟩,⟨false,1099655869968⟩⟩,
      ⟨⟨true,34718409338⟩,⟨true,34618188053⟩⟩, ⟨⟨false,5194025181⟩,⟨false,5204917089⟩⟩,
      ⟨⟨true,279906783⟩,⟨true,278293757⟩⟩, ⟨⟨false,43061838⟩,⟨false,43245744⟩⟩,
      ⟨⟨true,2698377⟩,⟨true,2672042⟩⟩, ⟨⟨false,421448⟩,⟨false,424581⟩⟩,
      ⟨⟨true,28424⟩,⟨true,27925⟩⟩, ⟨⟨false,4439⟩,⟨false,4570⟩⟩, ⟨⟨true,360⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709350649156⟩, 130282373031,
    ![⟨⟨false,1095926319689⟩,⟨false,1096639704117⟩⟩,
      ⟨⟨true,63410156269⟩,⟨true,63275448873⟩⟩, ⟨⟨false,6433679864⟩,⟨false,6452091064⟩⟩,
      ⟨⟨true,538153988⟩,⟨true,535677681⟩⟩, ⟨⟨false,57888910⟩,⟨false,58209246⟩⟩,
      ⟨⟨true,5354286⟩,⟨true,5312199⟩⟩, ⟨⟨false,592658⟩,⟨false,598060⟩⟩,
      ⟨⟨true,57649⟩,⟨true,56903⟩⟩, ⟨⟨false,6453⟩,⟨false,6600⟩⟩, ⟨⟨true,681⟩,⟨true,608⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099154451611⟩,⟨false,1099868920007⟩⟩,
      ⟨⟨true,63679680432⟩,⟨true,63544176125⟩⟩, ⟨⟨false,6462720626⟩,⟨false,6481248464⟩⟩,
      ⟨⟨true,540836022⟩,⟨true,538343230⟩⟩, ⟨⟨false,58186309⟩,⟨false,58508836⟩⟩,
      ⟨⟨true,5383153⟩,⟨true,5340774⟩⟩, ⟨⟨false,595910⟩,⟨false,601350⟩⟩,
      ⟨⟨true,57973⟩,⟨true,57225⟩⟩, ⟨⟨false,6492⟩,⟨false,6637⟩⟩, ⟨⟨true,685⟩,⟨true,611⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11405807071470⟩,⟨false,11420328207441⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z53D
