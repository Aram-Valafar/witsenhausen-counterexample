import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z88D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929393423961⟩
def d1 : SN := ⟨false,211197389740⟩
def BA : BandData :=
    ⟨⟨true,3711402467371⟩, 129099959702,
    ![⟨⟨false,1096822097535⟩,⟨false,1096999470408⟩⟩,
      ⟨⟨true,35016909547⟩,⟨true,34957875298⟩⟩, ⟨⟨false,5187258235⟩,⟨false,5194538486⟩⟩,
      ⟨⟨true,282116227⟩,⟨true,281029630⟩⟩, ⟨⟨false,43023903⟩,⟨false,43158807⟩⟩,
      ⟨⟨true,2718170⟩,⟨true,2698800⟩⟩, ⟨⟨false,421194⟩,⟨false,423663⟩⟩,
      ⟨⟨true,28616⟩,⟨true,28213⟩⟩, ⟨⟨false,4438⟩,⟨false,4560⟩⟩, ⟨⟨true,362⟩,⟨true,268⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099423694473⟩,⟨false,1099599568112⟩⟩,
      ⟨⟨true,35158192098⟩,⟨true,35098843950⟩⟩, ⟨⟨false,5208834961⟩,⟨false,5216158904⟩⟩,
      ⟨⟨true,283477751⟩,⟨true,282383707⟩⟩, ⟨⟨false,43235190⟩,⟨false,43371076⟩⟩,
      ⟨⟨true,2732488⟩,⟨true,2712976⟩⟩, ⟨⟨false,423439⟩,⟨false,425925⟩⟩,
      ⟨⟨true,28776⟩,⟨true,28370⟩⟩, ⟨⟨false,4462⟩,⟨false,4585⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711402467371⟩, 130294318954,
    ![⟨⟨false,1095985993252⟩,⟨false,1096557079428⟩⟩,
      ⟨⟨true,63752870555⟩,⟨true,63656469423⟩⟩, ⟨⟨false,6458832145⟩,⟨false,6472535958⟩⟩,
      ⟨⟨true,541508616⟩,⟨true,539635118⟩⟩, ⟨⟨false,58209195⟩,⟨false,58459242⟩⟩,
      ⟨⟨true,5390129⟩,⟨true,5356718⟩⟩, ⟨⟨false,596576⟩,⟨false,600983⟩⟩,
      ⟨⟨true,58050⟩,⟨true,57429⟩⟩, ⟨⟨false,6503⟩,⟨false,6634⟩⟩, ⟨⟨true,685⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099224879017⟩,⟨false,1099798451338⟩⟩,
      ⟨⟨true,64024169148⟩,⟨true,63927088408⟩⟩, ⟨⟨false,6488024944⟩,⟨false,6501827339⟩⟩,
      ⟨⟨true,544209462⟩,⟨true,542322161⟩⟩, ⟨⟨false,58508476⟩,⟨false,58760385⟩⟩,
      ⟨⟨true,5419207⟩,⟨true,5385545⟩⟩, ⟨⟨false,599853⟩,⟨false,604291⟩⟩,
      ⟨⟨true,58379⟩,⟨true,57751⟩⟩, ⟨⟨false,6540⟩,⟨false,6672⟩⟩, ⟨⟨true,689⟩,⟨true,618⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11683811986926⟩,⟨false,11692575582214⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z88D
