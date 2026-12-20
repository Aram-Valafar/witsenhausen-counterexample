import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z55D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929466367787⟩
def d1 : SN := ⟨false,211090374460⟩
def BA : BandData :=
    ⟨⟨true,3709477387302⟩, 129107291273,
    ![⟨⟨false,1096771240088⟩,⟨false,1097062520365⟩⟩,
      ⟨⟨true,34607505523⟩,⟨true,34507574913⟩⟩, ⟨⟨false,5173318047⟩,⟨false,5184172924⟩⟩,
      ⟨⟨true,278800447⟩,⟨true,277194936⟩⟩, ⟨⟨false,42860506⟩,⟨false,43043490⟩⟩,
      ⟨⟨true,2686574⟩,⟨true,2660380⟩⟩, ⟨⟨false,419317⟩,⟨false,422431⟩⟩,
      ⟨⟨true,28293⟩,⟨true,27796⟩⟩, ⟨⟨false,4415⟩,⟨false,4546⟩⟩, ⟨⟨true,357⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367345291⟩,⟨false,1099655929196⟩⟩,
      ⟨⟨true,34747051623⟩,⟨true,34646695877⟩⟩, ⟨⟨false,5194819436⟩,⟨false,5205728915⟩⟩,
      ⟨⟨true,280145511⟩,⟨true,278530371⟩⟩, ⟨⟨false,43070912⟩,⟨false,43255081⟩⟩,
      ⟨⟨true,2700720⟩,⟨true,2674353⟩⟩, ⟨⟨false,421551⟩,⟨false,424684⟩⟩,
      ⟨⟨true,28449⟩,⟨true,27949⟩⟩, ⟨⟨false,4440⟩,⟨false,4571⟩⟩, ⟨⟨true,360⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709477387302⟩, 130284107265,
    ![⟨⟨false,1095925322748⟩,⟨false,1096639286314⟩⟩,
      ⟨⟨true,63432689635⟩,⟨true,63297882035⟩⟩, ⟨⟨false,6435083409⟩,⟨false,6453508627⟩⟩,
      ⟨⟨true,538381647⟩,⟨true,535903473⟩⟩, ⟨⟨false,57906416⟩,⟨false,58226997⟩⟩,
      ⟨⟨true,5356791⟩,⟨true,5314672⟩⟩, ⟨⟨false,592867⟩,⟨false,598274⟩⟩,
      ⟨⟨true,57677⟩,⟨true,56932⟩⟩, ⟨⟨false,6456⟩,⟨false,6603⟩⟩, ⟨⟨true,681⟩,⟨true,608⟩⟩,
      ⟨⟨false,48⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099154161797⟩,⟨false,1099869210010⟩⟩,
      ⟨⟨true,63702327747⟩,⟨true,63566722679⟩⟩, ⟨⟨false,6464132966⟩,⟨false,6482674914⟩⟩,
      ⟨⟨true,541064934⟩,⟨true,538570268⟩⟩, ⟨⟨false,58203918⟩,⟨false,58526695⟩⟩,
      ⟨⟨true,5385672⟩,⟨true,5343260⟩⟩, ⟨⟨false,596120⟩,⟨false,601566⟩⟩,
      ⟨⟨true,58002⟩,⟨true,57254⟩⟩, ⟨⟨false,6494⟩,⟨false,6639⟩⟩, ⟨⟨true,685⟩,⟨true,611⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11422650395283⟩,⟨false,11437197808411⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z55D
