import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z5D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610881560265⟩
def d1 : SN := ⟨false,205491089045⟩
def BA : BandData :=
    ⟨⟨true,3609827434569⟩, 128656326510,
    ![⟨⟨false,1096706796462⟩,⟨false,1097594519059⟩⟩, ⟨⟨false,704486238⟩,⟨false,858128499⟩⟩,
      ⟨⟨false,4707120591⟩,⟨false,4718251743⟩⟩, ⟨⟨false,5233922⟩,⟨false,7155454⟩⟩,
      ⟨⟨false,37592429⟩,⟨false,37751188⟩⟩, ⟨⟨false,45243⟩,⟨false,73011⟩⟩,
      ⟨⟨false,361247⟩,⟨false,363793⟩⟩, ⟨⟨false,367⟩,⟨false,867⟩⟩,
      ⟨⟨false,3758⟩,⟨false,3889⟩⟩, ⟨⟨true,47⟩,⟨false,62⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099068339140⟩,⟨false,1099955095204⟩⟩, ⟨⟨false,707458614⟩,⟨false,861365468⟩⟩,
      ⟨⟨false,4725980566⟩,⟨false,4737154312⟩⟩, ⟨⟨false,5258385⟩,⟨false,7190276⟩⟩,
      ⟨⟨false,37773733⟩,⟨false,37933360⟩⟩, ⟨⟨false,45472⟩,⟨false,73408⟩⟩,
      ⟨⟨false,363156⟩,⟨false,365713⟩⟩, ⟨⟨false,369⟩,⟨false,871⟩⟩,
      ⟨⟨false,3779⟩,⟨false,3912⟩⟩, ⟨⟨true,47⟩,⟨false,60⟩⟩, ⟨⟨false,3⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3609827434569⟩, 129100445624,
    ![⟨⟨false,1096448161847⟩,⟨false,1097416825924⟩⟩,
      ⟨⟨true,33501385775⟩,⟨true,33373204586⟩⟩, ⟨⟨false,5139715243⟩,⟨false,5156065318⟩⟩,
      ⟨⟨true,269695775⟩,⟨true,267711335⟩⟩, ⟨⟨false,42477437⟩,⟨false,42719688⟩⟩,
      ⟨⟨true,2598249⟩,⟨true,2566941⟩⟩, ⟨⟨false,415015⟩,⟨false,418846⟩⟩,
      ⟨⟨true,27362⟩,⟨true,26800⟩⟩, ⟨⟨false,4366⟩,⟨false,4505⟩⟩, ⟨⟨true,348⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099028211001⟩,⟨false,1099995257186⟩⟩,
      ⟨⟨true,33636286600⟩,⟨true,33507653003⟩⟩, ⟨⟨false,5161031731⟩,⟨false,5177451680⟩⟩,
      ⟨⟨true,270995910⟩,⟨true,269000572⟩⟩, ⟨⟨false,42685748⟩,⟨false,42929411⟩⟩,
      ⟨⟨true,2611925⟩,⟨true,2580422⟩⟩, ⟨⟨false,417224⟩,⟨false,421078⟩⟩,
      ⟨⟨true,27515⟩,⟨true,26947⟩⟩, ⟨⟨false,4390⟩,⟨false,4530⟩⟩, ⟨⟨true,349⟩,⟨true,252⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2243559763478⟩,⟨false,2252047102525⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z5D
