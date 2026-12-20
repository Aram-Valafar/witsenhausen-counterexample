import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z34D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610866599709⟩
def d1 : SN := ⟨false,205631045770⟩
def BA : BandData :=
    ⟨⟨true,3612344162036⟩, 128628479463,
    ![⟨⟨false,1097013821672⟩,⟨false,1097287194452⟩⟩, ⟨⟨true,1015008174⟩,⟨true,969453907⟩⟩,
      ⟨⟨false,4710681079⟩,⟨false,4714965886⟩⟩, ⟨⟨true,8247149⟩,⟨true,7486781⟩⟩,
      ⟨⟨false,37631397⟩,⟨false,37715258⟩⟩, ⟨⟨true,81930⟩,⟨true,68246⟩⟩,
      ⟨⟨false,361721⟩,⟨false,363355⟩⟩, ⟨⟨true,943⟩,⟨true,624⟩⟩,
      ⟨⟨false,3763⟩,⟨false,3882⟩⟩, ⟨⟨true,62⟩,⟨false,43⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099375393009⟩,⟨false,1099647879426⟩⟩, ⟨⟨true,1018924296⟩,⟨true,973423529⟩⟩,
      ⟨⟨false,4729549223⟩,⟨false,4733861863⟩⟩, ⟨⟨true,8287497⟩,⟨true,7521713⟩⟩,
      ⟨⟨false,37812837⟩,⟨false,37897312⟩⟩, ⟨⟨true,82374⟩,⟨true,68587⟩⟩,
      ⟨⟨false,363627⟩,⟨false,365278⟩⟩, ⟨⟨true,948⟩,⟨true,628⟩⟩,
      ⟨⟨false,3784⟩,⟨false,3904⟩⟩, ⟨⟨true,61⟩,⟨false,44⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3612344162036⟩, 129096524215,
    ![⟨⟨false,1096764176891⟩,⟨false,1097055498335⟩⟩,
      ⟨⟨true,35077307539⟩,⟨true,35032272751⟩⟩, ⟨⟨false,5189455029⟩,⟨false,5196183436⟩⟩,
      ⟨⟨true,282590335⟩,⟨true,281677509⟩⟩, ⟨⟨false,43051406⟩,⟨false,43175372⟩⟩,
      ⟨⟨true,2722539⟩,⟨true,2705422⟩⟩, ⟨⟨false,421525⟩,⟨false,423823⟩⟩,
      ⟨⟨true,28661⟩,⟨true,28287⟩⟩, ⟨⟨false,4441⟩,⟨false,4559⟩⟩, ⟨⟨true,362⟩,⟨true,268⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩],
    ![⟨⟨false,1099366242765⟩,⟨false,1099657032013⟩⟩,
      ⟨⟨true,35218853490⟩,⟨true,35173540422⟩⟩, ⟨⟨false,5211043270⟩,⟨false,5217814440⟩⟩,
      ⟨⟨true,283954265⟩,⟨true,283034693⟩⟩, ⟨⟨false,43262833⟩,⟨false,43387742⟩⟩,
      ⟨⟨true,2736882⟩,⟨true,2719633⟩⟩, ⟨⟨false,423770⟩,⟨false,426088⟩⟩,
      ⟨⟨true,28820⟩,⟨true,28444⟩⟩, ⟨⟨false,4468⟩,⟨false,4586⟩⟩, ⟨⟨true,364⟩,⟨true,270⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2424162295778⟩,⟨false,2426565321503⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z34D
