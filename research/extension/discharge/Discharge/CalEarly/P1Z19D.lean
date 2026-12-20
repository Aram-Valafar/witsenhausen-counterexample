import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z19D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929450949344⟩
def d1 : SN := ⟨false,210858481148⟩
def BA : BandData :=
    ⟨⟨true,3705361634213⟩, 129119649099,
    ![⟨⟨false,1096671002297⟩,⟨false,1097188678148⟩⟩,
      ⟨⟨true,33712657236⟩,⟨true,33533878107⟩⟩, ⟨⟨false,5144130623⟩,⟨false,5161730636⟩⟩,
      ⟨⟨true,271542131⟩,⟨true,268946595⟩⟩, ⟨⟨false,42519789⟩,⟨false,42792799⟩⟩,
      ⟨⟨true,2617226⟩,⟨true,2578080⟩⟩, ⟨⟨false,415417⟩,⟨false,419731⟩⟩,
      ⟨⟨true,27575⟩,⟨true,26910⟩⟩, ⟨⟨false,4369⟩,⟨false,4515⟩⟩, ⟨⟨true,350⟩,⟨true,252⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255268198⟩,⟨false,1099768047140⟩⟩,
      ⟨⟨true,33848426266⟩,⟨true,33669003721⟩⟩, ⟨⟨false,5165473465⟩,⟨false,5183148604⟩⟩,
      ⟨⟨true,272851284⟩,⟨true,270241910⟩⟩, ⟨⟨false,42728349⟩,⟨false,43002923⟩⟩,
      ⟨⟨true,2631000⟩,⟨true,2591622⟩⟩, ⟨⟨false,417628⟩,⟨false,421971⟩⟩,
      ⟨⟨true,27726⟩,⟨true,27057⟩⟩, ⟨⟨false,4394⟩,⟨false,4542⟩⟩, ⟨⟨true,351⟩,⟨true,254⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3705361634213⟩, 130262304668,
    ![⟨⟨false,1095807259913⟩,⟨false,1096803632012⟩⟩,
      ⟨⟨true,62733465524⟩,⟨true,62518733905⟩⟩, ⟨⟨false,6384213303⟩,⟨false,6412464644⟩⟩,
      ⟨⟨true,531585999⟩,⟨true,527852467⟩⟩, ⟨⟨false,57259978⟩,⟨false,57726954⟩⟩,
      ⟨⟨true,5284520⟩,⟨true,5224363⟩⟩, ⟨⟨false,584966⟩,⟨false,592448⟩⟩,
      ⟨⟨true,56868⟩,⟨true,55872⟩⟩, ⟨⟨false,6359⟩,⟨false,6534⟩⟩, ⟨⟨true,671⟩,⟨true,594⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099014536421⟩,⟨false,1100008943969⟩⟩,
      ⟨⟨true,62999485918⟩,⟨true,62783747306⟩⟩, ⟨⟨false,6412957994⟩,⟨false,6441360688⟩⟩,
      ⟨⟨true,534231158⟩,⟨true,530475849⟩⟩, ⟨⟨false,57553708⟩,⟨false,58023542⟩⟩,
      ⟨⟨true,5312974⟩,⟨true,5252434⟩⟩, ⟨⟨false,588174⟩,⟨false,595702⟩⟩,
      ⟨⟨true,57188⟩,⟨true,56185⟩⟩, ⟨⟨false,6396⟩,⟨false,6571⟩⟩, ⟨⟨true,676⟩,⟨true,598⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10879037706569⟩,⟨false,10904238421199⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z19D
