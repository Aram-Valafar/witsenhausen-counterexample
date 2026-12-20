import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z32D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929485479043⟩
def d1 : SN := ⟨false,210950557297⟩
def BA : BandData :=
    ⟨⟨true,3706986735173⟩, 129127046044,
    ![⟨⟨false,1096665154443⟩,⟨false,1097184330780⟩⟩,
      ⟨⟨true,34084680494⟩,⟨true,33904698917⟩⟩, ⟨⟨false,5154208815⟩,⟨false,5171983947⟩⟩,
      ⟨⟨true,274632440⟩,⟨true,272015654⟩⟩, ⟨⟨false,42634793⟩,⟨false,42910629⟩⟩,
      ⟨⟨true,2647494⟩,⟨true,2608025⟩⟩, ⟨⟨false,416692⟩,⟨false,421052⟩⟩,
      ⟨⟨true,27896⟩,⟨true,27225⟩⟩, ⟨⟨false,4383⟩,⟨false,4531⟩⟩, ⟨⟨true,353⟩,⟨true,256⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254529374⟩,⟨false,1099768786309⟩⟩,
      ⟨⟨true,34221996094⟩,⟨true,34041365169⟩⟩, ⟨⟨false,5175609519⟩,⟨false,5193460795⟩⟩,
      ⟨⟨true,275956742⟩,⟨true,273326007⟩⟩, ⟨⟨false,42843996⟩,⟨false,43121412⟩⟩,
      ⟨⟨true,2661432⟩,⟨true,2621721⟩⟩, ⟨⟨false,418913⟩,⟨false,423299⟩⟩,
      ⟨⟨true,28051⟩,⟨true,27374⟩⟩, ⟨⟨false,4409⟩,⟨false,4556⟩⟩, ⟨⟨true,355⟩,⟨true,257⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3706986735173⟩, 130282699204,
    ![⟨⟨false,1095794561044⟩,⟨false,1096798091044⟩⟩,
      ⟨⟨true,63026615735⟩,⟨true,62813863940⟩⟩, ⟨⟨false,6402528204⟩,⟨false,6430524764⟩⟩,
      ⟨⟨true,534517590⟩,⟨true,530814607⟩⟩, ⟨⟨false,57488371⟩,⟨false,57951855⟩⟩,
      ⟨⟨true,5316549⟩,⟨true,5256793⟩⟩, ⟨⟨false,587700⟩,⟨false,595137⟩⟩,
      ⟨⟨true,57235⟩,⟨true,56244⟩⟩, ⟨⟨false,6392⟩,⟨false,6567⟩⟩, ⟨⟨true,676⟩,⟨true,599⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099010844390⟩,⟨false,1100012639353⟩⟩,
      ⟨⟨true,63294124120⟩,⟨true,63080344339⟩⟩, ⟨⟨false,6431385811⟩,⟨false,6459535223⟩⟩,
      ⟨⟨true,537178967⟩,⟨true,533454094⟩⟩, ⟨⟨false,57783456⟩,⟨false,58249808⟩⟩,
      ⟨⟨true,5345190⟩,⟨true,5285050⟩⟩, ⟨⟨false,590922⟩,⟨false,598408⟩⟩,
      ⟨⟨true,57557⟩,⟨true,56561⟩⟩, ⟨⟨false,6428⟩,⟨false,6604⟩⟩, ⟨⟨true,680⟩,⟨true,603⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11089079564835⟩,⟨false,11114822070975⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z32D
