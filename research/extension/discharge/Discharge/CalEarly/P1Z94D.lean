import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z94D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929383435561⟩
def d1 : SN := ⟨false,211207999827⟩
def BA : BandData :=
    ⟨⟨true,3711594218368⟩, 129100838185,
    ![⟨⟨false,1096821410149⟩,⟨false,1096998941076⟩⟩,
      ⟨⟨true,35059541253⟩,⟨true,35000391572⟩⟩, ⟨⟨false,5188463912⟩,⟨false,5195759394⟩⟩,
      ⟨⟨true,282471557⟩,⟨true,281383095⟩⟩, ⟨⟨false,43037710⟩,⟨false,43172850⟩⟩,
      ⟨⟨true,2721656⟩,⟨true,2702259⟩⟩, ⟨⟨false,421348⟩,⟨false,423818⟩⟩,
      ⟨⟨true,28655⟩,⟨true,28249⟩⟩, ⟨⟨false,4439⟩,⟨false,4561⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩],
    ![⟨⟨false,1099423615646⟩,⟨false,1099599646951⟩⟩,
      ⟨⟨true,35201001575⟩,⟨true,35141537708⟩⟩, ⟨⟨false,5210047583⟩,⟨false,5217386826⟩⟩,
      ⟨⟨true,283834826⟩,⟨true,282738910⟩⟩, ⟨⟨false,43249070⟩,⟨false,43385193⟩⟩,
      ⟨⟨true,2735994⟩,⟨true,2716454⟩⟩, ⟨⟨false,423594⟩,⟨false,426081⟩⟩,
      ⟨⟨true,28813⟩,⟨true,28407⟩⟩, ⟨⟨false,4465⟩,⟨false,4587⟩⟩, ⟨⟨true,364⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711594218368⟩, 130296943618,
    ![⟨⟨false,1095984520233⟩,⟨false,1096556419346⟩⟩,
      ⟨⟨true,63786517963⟩,⟨true,63689999144⟩⟩, ⟨⟨false,6460950871⟩,⟨false,6474670618⟩⟩,
      ⟨⟨true,541849813⟩,⟨true,539974200⟩⟩, ⟨⟨false,58235685⟩,⟨false,58486012⟩⟩,
      ⟨⟨true,5393891⟩,⟨true,5360443⟩⟩, ⟨⟨false,596894⟩,⟨false,601306⟩⟩,
      ⟨⟨true,58094⟩,⟨true,57472⟩⟩, ⟨⟨false,6506⟩,⟨false,6637⟩⟩, ⟨⟨true,686⟩,⟨true,615⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099224471143⟩,⟨false,1099798859425⟩⟩,
      ⟨⟨true,64057987495⟩,⟨true,63960788267⟩⟩, ⟨⟨false,6490156968⟩,⟨false,6503975406⟩⟩,
      ⟨⟨true,544552543⟩,⟨true,542663110⟩⟩, ⟨⟨false,58535124⟩,⟨false,58787314⟩⟩,
      ⟨⟨true,5422987⟩,⟨true,5389290⟩⟩, ⟨⟨false,600172⟩,⟨false,604615⟩⟩,
      ⟨⟨true,58423⟩,⟨true,57796⟩⟩, ⟨⟨false,6543⟩,⟨false,6675⟩⟩, ⟨⟨true,690⟩,⟨true,618⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11709755588671⟩,⟨false,11718544759203⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z94D
