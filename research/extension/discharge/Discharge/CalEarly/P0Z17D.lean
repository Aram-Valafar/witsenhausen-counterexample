import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z17D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610899043538⟩
def d1 : SN := ⟨false,205584655741⟩
def BA : BandData :=
    ⟨⟨true,3611485220170⟩, 128654466747,
    ![⟨⟨false,1096706834781⟩,⟨false,1097594647978⟩⟩, ⟨⟨true,485954247⟩,⟨true,326631871⟩⟩,
      ⟨⟨false,4706807532⟩,⟨false,4718230916⟩⟩, ⟨⟨true,4219076⟩,⟨true,2223653⟩⟩,
      ⟨⟨false,37588662⟩,⟨false,37751222⟩⟩, ⟨⟨true,45123⟩,⟨true,16367⟩⟩,
      ⟨⟨false,361203⟩,⟨false,363798⟩⟩, ⟨⟨true,578⟩,⟨true,65⟩⟩, ⟨⟨false,3758⟩,⟨false,3890⟩⟩,
      ⟨⟨true,57⟩,⟨false,51⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099068366947⟩,⟨false,1099955067375⟩⟩, ⟨⟨true,487706908⟩,⟨true,328108148⟩⟩,
      ⟨⟨false,4725666253⟩,⟨false,4737132861⟩⟩, ⟨⟨true,4239818⟩,⟨true,2233738⟩⟩,
      ⟨⟨false,37769950⟩,⟨false,37933381⟩⟩, ⟨⟨true,45372⟩,⟨true,16445⟩⟩,
      ⟨⟨false,363111⟩,⟨false,365718⟩⟩, ⟨⟨true,582⟩,⟨true,65⟩⟩, ⟨⟨false,3778⟩,⟨false,3911⟩⟩,
      ⟨⟨true,58⟩,⟨false,51⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3611485220170⟩, 129120079825,
    ![⟨⟨false,1096429853390⟩,⟨false,1097405246911⟩⟩,
      ⟨⟨true,34585865709⟩,⟨true,34457931581⟩⟩, ⟨⟨false,5169647605⟩,⟨false,5185835698⟩⟩,
      ⟨⟨true,278694256⟩,⟨true,276708039⟩⟩, ⟨⟨false,42819905⟩,⟨false,43061062⟩⟩,
      ⟨⟨true,2686266⟩,⟨true,2654878⟩⟩, ⟨⟨false,418831⟩,⟨false,422656⟩⟩,
      ⟨⟨true,28296⟩,⟨true,27731⟩⟩, ⟨⟨false,4409⟩,⟨false,4549⟩⟩, ⟨⟨true,358⟩,⟨true,260⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099024668461⟩,⟨false,1099998802854⟩⟩,
      ⟨⟨true,34725299549⟩,⟨true,34596868085⟩⟩, ⟨⟨false,5191133909⟩,⟨false,5207395263⟩⟩,
      ⟨⟨true,280038678⟩,⟨true,278041209⟩⟩, ⟨⟨false,43030116⟩,⟨false,43272718⟩⟩,
      ⟨⟨true,2700413⟩,⟨true,2668822⟩⟩, ⟨⟨false,421062⟩,⟨false,424913⟩⟩,
      ⟨⟨true,28454⟩,⟨true,27883⟩⟩, ⟨⟨false,4434⟩,⟨false,4575⟩⟩, ⟨⟨true,360⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2360680183035⟩,⟨false,2369624294514⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z17D
