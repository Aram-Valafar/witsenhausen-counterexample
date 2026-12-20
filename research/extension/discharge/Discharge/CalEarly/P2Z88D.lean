import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z88D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526581421268⟩
def d1 : SN := ⟨false,221486008146⟩
def BA : BandData :=
    ⟨⟨true,3893883896840⟩, 130325793437,
    ![⟨⟨false,1096036432860⟩,⟨false,1096514243517⟩⟩,
      ⟨⟨true,63646701064⟩,⟨true,63475337887⟩⟩, ⟨⟨false,6447529120⟩,⟨false,6468488276⟩⟩,
      ⟨⟨true,540753138⟩,⟨true,537953733⟩⟩, ⟨⟨false,58098546⟩,⟨false,58429054⟩⟩,
      ⟨⟨true,5384453⟩,⟨true,5342423⟩⟩, ⟨⟨false,595817⟩,⟨false,600834⟩⟩,
      ⟨⟨true,58038⟩,⟨true,57310⟩⟩, ⟨⟨false,6477⟩,⟨false,6669⟩⟩, ⟨⟨true,715⟩,⟨true,581⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099275676512⟩,⟨false,1099747629685⟩⟩,
      ⟨⟨true,63917365143⟩,⟨true,63745369527⟩⟩, ⟨⟨false,6476688996⟩,⟨false,6497741919⟩⟩,
      ⟨⟨true,543449065⟩,⟨true,540635672⟩⟩, ⟨⟨false,58397650⟩,⟨false,58729912⟩⟩,
      ⟨⟨true,5413488⟩,⟨true,5371222⟩⟩, ⟨⟨false,599095⟩,⟨false,604141⟩⟩,
      ⟨⟨true,58365⟩,⟨true,57634⟩⟩, ⟨⟨false,6515⟩,⟨false,6705⟩⟩, ⟨⟨true,720⟩,⟨true,584⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3893883896840⟩, 133295813546,
    ![⟨⟨false,1094942937085⟩,⟨false,1095765603097⟩⟩,
      ⟨⟨true,85657793676⟩,⟨true,85461328240⟩⟩, ⟨⟨false,8280082403⟩,⟨false,8308126104⟩⟩,
      ⟨⟨true,804214189⟩,⟨true,800438280⟩⟩, ⟨⟨false,82929039⟩,⟨false,83414495⟩⟩,
      ⟨⟨true,8586830⟩,⟨true,8524960⟩⟩, ⟨⟨false,913689⟩,⟨false,921471⟩⟩,
      ⟨⟨true,97913⟩,⟨true,96888⟩⟩, ⟨⟨false,10579⟩,⟨false,10760⟩⟩,
      ⟨⟨true,1194⟩,⟨true,1113⟩⟩, ⟨⟨false,102⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099102747461⟩,⟨false,1099920660200⟩⟩,
      ⟨⟨true,86060503505⟩,⟨true,85863086902⟩⟩, ⟨⟨false,8321708115⟩,⟨false,8349901877⟩⟩,
      ⟨⟨true,808515040⟩,⟨true,804717703⟩⟩, ⟨⟨false,83387728⟩,⟨false,83876052⟩⟩,
      ⟨⟨true,8635863⟩,⟨true,8573617⟩⟩, ⟨⟨false,919013⟩,⟨false,926844⟩⟩,
      ⟨⟨true,98495⟩,⟨true,97462⟩⟩, ⟨⟨false,10643⟩,⟨false,10825⟩⟩,
      ⟨⟨true,1200⟩,⟨true,1121⟩⟩, ⟨⟨false,103⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,70506426923401⟩,⟨false,70632176869623⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z88D
