import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z31D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929484151248⟩
def d1 : SN := ⟨false,210943475728⟩
def BA : BandData :=
    ⟨⟨true,3706861323379⟩, 129126473985,
    ![⟨⟨false,1096665606060⟩,⟨false,1097184667184⟩⟩,
      ⟨⟨true,34056089766⟩,⟨true,33876200706⟩⟩, ⟨⟨false,5153429738⟩,⟨false,5171191370⟩⟩,
      ⟨⟨true,274394811⟩,⟨true,271779664⟩⟩, ⟨⟨false,42625902⟩,⟨false,42901518⟩⟩,
      ⟨⟨true,2645165⟩,⟨true,2605720⟩⟩, ⟨⟨false,416595⟩,⟨false,420950⟩⟩,
      ⟨⟨true,27871⟩,⟨true,27200⟩⟩, ⟨⟨false,4383⟩,⟨false,4530⟩⟩, ⟨⟨true,353⟩,⟨true,256⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254585994⟩,⟨false,1099768729663⟩⟩,
      ⟨⟨true,34193286442⟩,⟨true,34012748494⟩⟩, ⟨⟨false,5174825967⟩,⟨false,5192663661⟩⟩,
      ⟨⟨true,275717951⟩,⟨true,273088862⟩⟩, ⟨⟨false,42835056⟩,⟨false,43112250⟩⟩,
      ⟨⟨true,2659091⟩,⟨true,2619406⟩⟩, ⟨⟨false,418813⟩,⟨false,423196⟩⟩,
      ⟨⟨true,28024⟩,⟨true,27350⟩⟩, ⟨⟨false,4409⟩,⟨false,4556⟩⟩, ⟨⟨true,354⟩,⟨true,257⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3706861323379⟩, 130281121665,
    ![⟨⟨false,1095795540230⟩,⟨false,1096798517562⟩⟩,
      ⟨⟨true,63004098900⟩,⟨true,62791195072⟩⟩, ⟨⟨false,6401116666⟩,⟨false,6429132833⟩⟩,
      ⟨⟨true,534292078⟩,⟨true,530586740⟩⟩, ⟨⟨false,57470758⟩,⟨false,57934510⟩⟩,
      ⟨⟨true,5314084⟩,⟨true,5254294⟩⟩, ⟨⟨false,587489⟩,⟨false,594930⟩⟩,
      ⟨⟨true,57206⟩,⟨true,56215⟩⟩, ⟨⟨false,6389⟩,⟨false,6565⟩⟩, ⟨⟨true,676⟩,⟨true,599⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099011129475⟩,⟨false,1100012354008⟩⟩,
      ⟨⟨true,63271492816⟩,⟨true,63057562622⟩⟩, ⟨⟨false,6429965570⟩,⟨false,6458134471⟩⟩,
      ⟨⟨true,536952204⟩,⟨true,533224985⟩⟩, ⟨⟨false,57765737⟩,⟨false,58232358⟩⟩,
      ⟨⟨true,5342710⟩,⟨true,5282539⟩⟩, ⟨⟨false,590710⟩,⟨false,598200⟩⟩,
      ⟨⟨true,57529⟩,⟨true,56532⟩⟩, ⟨⟨false,6425⟩,⟨false,6601⟩⟩, ⟨⟨true,680⟩,⟨true,602⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11072767547753⟩,⟨false,11098467934813⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z31D
