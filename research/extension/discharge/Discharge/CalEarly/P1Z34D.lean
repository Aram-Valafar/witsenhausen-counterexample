import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z34D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929487470651⟩
def d1 : SN := ⟨false,210964719813⟩
def BA : BandData :=
    ⟨⟨true,3707237760584⟩, 129128191694,
    ![⟨⟨false,1096664250366⟩,⟨false,1097183656854⟩⟩,
      ⟨⟨true,34141848682⟩,⟨true,33961682061⟩⟩, ⟨⟨false,5155768879⟩,⟨false,5173571042⟩⟩,
      ⟨⟨true,275107648⟩,⟨true,272487590⟩⟩, ⟨⟨false,42652604⟩,⟨false,42928872⟩⟩,
      ⟨⟨true,2652151⟩,⟨true,2612627⟩⟩, ⟨⟨false,416892⟩,⟨false,421256⟩⟩,
      ⟨⟨true,27946⟩,⟨true,27274⟩⟩, ⟨⟨false,4385⟩,⟨false,4533⟩⟩, ⟨⟨true,352⟩,⟨true,256⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254416273⟩,⟨false,1099768899463⟩⟩,
      ⟨⟨true,34279402109⟩,⟨true,34098585221⟩⟩, ⟨⟨false,5177178548⟩,⟨false,5195057004⟩⟩,
      ⟨⟨true,276434287⟩,⟨true,273800254⟩⟩, ⟨⟨false,42861904⟩,⟨false,43139759⟩⟩,
      ⟨⟨true,2666113⟩,⟨true,2626352⟩⟩, ⟨⟨false,419110⟩,⟨false,423505⟩⟩,
      ⟨⟨true,28101⟩,⟨true,27423⟩⟩, ⟨⟨false,4410⟩,⟨false,4558⟩⟩, ⟨⟨true,355⟩,⟨true,257⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3707237760584⟩, 130285858655,
    ![⟨⟨false,1095792601383⟩,⟨false,1096797237767⟩⟩,
      ⟨⟨true,63071632826⟩,⟨true,62859184972⟩⟩, ⟨⟨false,6405352618⟩,⟨false,6433309967⟩⟩,
      ⟨⟨true,534968617⟩,⟨true,531270349⟩⟩, ⟨⟨false,57523622⟩,⟨false,57986567⟩⟩,
      ⟨⟨true,5321482⟩,⟨true,5261786⟩⟩, ⟨⟨false,588124⟩,⟨false,595552⟩⟩,
      ⟨⟨true,57292⟩,⟨true,56302⟩⟩, ⟨⟨false,6397⟩,⟨false,6571⟩⟩, ⟨⟨true,677⟩,⟨true,601⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099010273790⟩,⟨false,1100013210473⟩⟩,
      ⟨⟨true,63339370152⟩,⟨true,63125891068⟩⟩, ⟨⟨false,6434227653⟩,⟨false,6462338085⟩⟩,
      ⟨⟨true,537632493⟩,⟨true,533912314⟩⟩, ⟨⟨false,57818917⟩,⟨false,58284729⟩⟩,
      ⟨⟨true,5350152⟩,⟨true,5290073⟩⟩, ⟨⟨false,591348⟩,⟨false,598828⟩⟩,
      ⟨⟨true,57616⟩,⟨true,56618⟩⟩, ⟨⟨false,6433⟩,⟨false,6609⟩⟩, ⟨⟨true,680⟩,⟨true,603⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11121781745814⟩,⟨false,11147608716054⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z34D
