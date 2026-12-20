import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z9D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929406633834⟩
def d1 : SN := ⟨false,210796488326⟩
def BA : BandData :=
    ⟨⟨true,3704274232328⟩, 129083704771,
    ![⟨⟨false,1096789688027⟩,⟨false,1097076767920⟩⟩,
      ⟨⟨true,33421110837⟩,⟨true,33324604790⟩⟩, ⟨⟨false,5140953208⟩,⟨false,5151340591⟩⟩,
      ⟨⟨true,268944067⟩,⟨true,267395488⟩⟩, ⟨⟨false,42490760⟩,⟨false,42666415⟩⟩,
      ⟨⟨true,2590045⟩,⟨true,2564716⟩⟩, ⟨⟨false,415204⟩,⟨false,418210⟩⟩,
      ⟨⟨true,27265⟩,⟨true,26786⟩⟩, ⟨⟨false,4369⟩,⟨false,4498⟩⟩, ⟨⟨true,347⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099369436480⟩,⟨false,1099653837463⟩⟩,
      ⟨⟨true,33555725279⟩,⟨true,33458805534⟩⟩, ⟨⟨false,5162268492⟩,⟨false,5172708244⟩⟩,
      ⟨⟨true,270240840⟩,⟨true,268682863⟩⟩, ⟨⟨false,42699096⟩,⟨false,42875901⟩⟩,
      ⟨⟨true,2603680⟩,⟨true,2578184⟩⟩, ⟨⟨false,417415⟩,⟨false,420439⟩⟩,
      ⟨⟨true,27417⟩,⟨true,26935⟩⟩, ⟨⟨false,4394⟩,⟨false,4523⟩⟩, ⟨⟨true,348⟩,⟨true,252⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3704274232328⟩, 130215330176,
    ![⟨⟨false,1095965636235⟩,⟨false,1096657301297⟩⟩,
      ⟨⟨true,62494939087⟩,⟨true,62360211784⟩⟩, ⟨⟨false,6376934861⟩,⟨false,6395334703⟩⟩,
      ⟨⟨true,528970658⟩,⟨true,526499283⟩⟩, ⟨⟨false,57181900⟩,⟨false,57501037⟩⟩,
      ⟨⟨true,5253703⟩,⟨true,5211818⟩⟩, ⟨⟨false,584205⟩,⟨false,589574⟩⟩,
      ⟨⟨true,56489⟩,⟨true,55748⟩⟩, ⟨⟨false,6352⟩,⟨false,6497⟩⟩, ⟨⟨true,667⟩,⟨true,593⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099165456805⟩,⟨false,1099857907770⟩⟩,
      ⟨⟨true,62759842121⟩,⟨true,62624353867⟩⟩, ⟨⟨false,6405622522⟩,⟨false,6424135456⟩⟩,
      ⟨⟨true,531602114⟩,⟨true,529114637⟩⟩, ⟨⟨false,57475073⟩,⟨false,57796360⟩⟩,
      ⟨⟨true,5281986⟩,⟨true,5239813⟩⟩, ⟨⟨false,587406⟩,⟨false,592811⟩⟩,
      ⟨⟨true,56808⟩,⟨true,56064⟩⟩, ⟨⟨false,6388⟩,⟨false,6533⟩⟩, ⟨⟨true,671⟩,⟨true,597⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10745743792532⟩,⟨false,10759271530385⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z9D
