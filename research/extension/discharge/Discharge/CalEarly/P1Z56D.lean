import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z56D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929464764380⟩
def d1 : SN := ⟨false,211093913012⟩
def BA : BandData :=
    ⟨⟨true,3709540781510⟩, 129107593688,
    ![⟨⟨false,1096771009217⟩,⟨false,1097062350636⟩⟩,
      ⟨⟨true,34621765672⟩,⟨true,34521767908⟩⟩, ⟨⟨false,5173713132⟩,⟨false,5184576766⟩⟩,
      ⟨⟨true,278919229⟩,⟨true,277312659⟩⟩, ⟨⟨false,42865021⟩,⟨false,43048134⟩⟩,
      ⟨⟨true,2687740⟩,⟨true,2661529⟩⟩, ⟨⟨false,419366⟩,⟨false,422483⟩⟩,
      ⟨⟨true,28305⟩,⟨true,27809⟩⟩, ⟨⟨false,4416⟩,⟨false,4546⟩⟩, ⟨⟨true,358⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367315707⟩,⟨false,1099655958789⟩⟩,
      ⟨⟨true,34761371081⟩,⟨true,34660948101⟩⟩, ⟨⟨false,5195216804⟩,⟨false,5206135065⟩⟩,
      ⟨⟨true,280264875⟩,⟨true,278648671⟩⟩, ⟨⟨false,43075447⟩,⟨false,43259751⟩⟩,
      ⟨⟨true,2701892⟩,⟨true,2675510⟩⟩, ⟨⟨false,421600⟩,⟨false,424737⟩⟩,
      ⟨⟨true,28462⟩,⟨true,27961⟩⟩, ⟨⟨false,4441⟩,⟨false,4572⟩⟩, ⟨⟨true,361⟩,⟨true,263⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709540781510⟩, 130284974934,
    ![⟨⟨false,1095924824120⟩,⟨false,1096639077411⟩⟩,
      ⟨⟨true,63443954244⟩,⟨true,63309096524⟩⟩, ⟨⟨false,6435785344⟩,⟨false,6454217580⟩⟩,
      ⟨⟨true,538495476⟩,⟨true,536016371⟩⟩, ⟨⟨false,57915172⟩,⟨false,58235875⟩⟩,
      ⟨⟨true,5358046⟩,⟨true,5315911⟩⟩, ⟨⟨false,592973⟩,⟨false,598381⟩⟩,
      ⟨⟨true,57692⟩,⟨true,56946⟩⟩, ⟨⟨false,6457⟩,⟨false,6603⟩⟩, ⟨⟨true,681⟩,⟨true,608⟩⟩,
      ⟨⟨false,48⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099154016813⟩,⟨false,1099869355088⟩⟩,
      ⟨⟨true,63713649334⟩,⟨true,63577993870⟩⟩, ⟨⟨false,6464839303⟩,⟨false,6483388310⟩⟩,
      ⟨⟨true,541179391⟩,⟨true,538683785⟩⟩, ⟨⟨false,58212728⟩,⟨false,58535628⟩⟩,
      ⟨⟨true,5386931⟩,⟨true,5344506⟩⟩, ⟨⟨false,596226⟩,⟨false,601673⟩⟩,
      ⟨⟨true,58017⟩,⟨true,57268⟩⟩, ⟨⟨false,6495⟩,⟨false,6641⟩⟩, ⟨⟨true,685⟩,⟨true,612⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11431082163425⟩,⟨false,11445642734357⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z56D
