import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z58D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929461391780⟩
def d1 : SN := ⟨false,211100989946⟩
def BA : BandData :=
    ⟨⟨true,3709667620185⟩, 129108198901,
    ![⟨⟨false,1096770545966⟩,⟨false,1097062011691⟩⟩,
      ⟨⟨true,34650282646⟩,⟨true,34550150508⟩⟩, ⟨⟨false,5174503774⟩,⟨false,5185384938⟩⟩,
      ⟨⟨true,279156768⟩,⟨true,277548093⟩⟩, ⟨⟨false,42874052⟩,⟨false,43057435⟩⟩,
      ⟨⟨true,2690070⟩,⟨true,2663830⟩⟩, ⟨⟨false,419466⟩,⟨false,422588⟩⟩,
      ⟨⟨true,28329⟩,⟨true,27833⟩⟩, ⟨⟨false,4417⟩,⟨false,4547⟩⟩, ⟨⟨true,359⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367253946⟩,⟨false,1099656020566⟩⟩,
      ⟨⟨true,34790006669⟩,⟨true,34689449155⟩⟩, ⟨⟨false,5196012011⟩,⟨false,5206947862⟩⟩,
      ⟨⟨true,280503585⟩,⟨true,278885260⟩⟩, ⟨⟨false,43084533⟩,⟨false,43269102⟩⟩,
      ⟨⟨true,2704235⟩,⟨true,2677821⟩⟩, ⟨⟨false,421699⟩,⟨false,424841⟩⟩,
      ⟨⟨true,28485⟩,⟨true,27987⟩⟩, ⟨⟨false,4443⟩,⟨false,4574⟩⟩, ⟨⟨true,361⟩,⟨true,263⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709667620185⟩, 130286711372,
    ![⟨⟨false,1095923826533⟩,⟨false,1096638659567⟩⟩,
      ⟨⟨true,63466479322⟩,⟨true,63331521319⟩⟩, ⟨⟨false,6437189551⟩,⟨false,6455635814⟩⟩,
      ⟨⟨true,538723137⟩,⟨true,536242165⟩⟩, ⟨⟨false,57932688⟩,⟨false,58253637⟩⟩,
      ⟨⟨true,5360548⟩,⟨true,5318384⟩⟩, ⟨⟨false,593182⟩,⟨false,598595⟩⟩,
      ⟨⟨true,57720⟩,⟨true,56975⟩⟩, ⟨⟨false,6460⟩,⟨false,6606⟩⟩, ⟨⟨true,681⟩,⟨true,609⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099153726692⟩,⟨false,1099869645398⟩⟩,
      ⟨⟨true,63736288365⟩,⟨true,63600532064⟩⟩, ⟨⟨false,6466252310⟩,⟨false,6484815435⟩⟩,
      ⟨⟨true,541408309⟩,⟨true,538910822⟩⟩, ⟨⟨false,58230349⟩,⟨false,58553496⟩⟩,
      ⟨⟨true,5389451⟩,⟨true,5346993⟩⟩, ⟨⟨false,596436⟩,⟨false,601888⟩⟩,
      ⟨⟨true,58048⟩,⟨true,57297⟩⟩, ⟨⟨false,6498⟩,⟨false,6644⟩⟩, ⟨⟨true,685⟩,⟨true,612⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11447965932844⟩,⟨false,11462552875441⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z58D
