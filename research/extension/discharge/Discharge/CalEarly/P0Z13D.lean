import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z13D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610905407745⟩
def d1 : SN := ⟨false,205557507960⟩
def BA : BandData :=
    ⟨⟨true,3610993893132⟩, 128693464517,
    ![⟨⟨false,1096297601936⟩,⟨false,1098004417130⟩⟩, ⟨⟨true,216776797⟩,⟨false,91718792⟩⟩,
      ⟨⟨false,4702091169⟩,⟨false,4722845967⟩⟩, ⟨⟨true,2301125⟩,⟨false,1309601⟩⟩,
      ⟨⟨false,37536957⟩,⟨false,37801903⟩⟩, ⟨⟨true,28950⟩,⟨false,19482⟩⟩,
      ⟨⟨false,360577⟩,⟨false,364417⟩⟩, ⟨⟨true,430⟩,⟨false,332⟩⟩,
      ⟨⟨false,3749⟩,⟨false,3898⟩⟩, ⟨⟨true,56⟩,⟨false,54⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1098659211085⟩,⟨false,1100364705832⟩⟩, ⟨⟨true,217380577⟩,⟨false,91825625⟩⟩,
      ⟨⟨false,4720939772⟩,⟨false,4741757445⟩⟩, ⟨⟨true,2312246⟩,⟨false,1315981⟩⟩,
      ⟨⟨false,37718080⟩,⟨false,37984227⟩⟩, ⟨⟨true,29109⟩,⟨false,19596⟩⟩,
      ⟨⟨false,362479⟩,⟨false,366341⟩⟩, ⟨⟨true,434⟩,⟨false,337⟩⟩,
      ⟨⟨false,3769⟩,⟨false,3919⟩⟩, ⟨⟨true,55⟩,⟨false,55⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3610993893132⟩, 129158241848,
    ![⟨⟨false,1095979399874⟩,⟨false,1097865361372⟩⟩,
      ⟨⟨true,34326319955⟩,⟨true,34090436194⟩⟩, ⟨⟨false,5154710819⟩,⟨false,5183269560⟩⟩,
      ⟨⟨true,276787172⟩,⟨true,273405549⟩⟩, ⟨⟨false,42643270⟩,⟨false,43037153⟩⟩,
      ⟨⟨true,2670059⟩,⟨true,2620111⟩⟩, ⟨⟨false,416725⟩,⟨false,422528⟩⟩,
      ⟨⟨true,28151⟩,⟨true,27335⟩⟩, ⟨⟨false,4383⟩,⟨false,4548⟩⟩, ⟨⟨true,356⟩,⟨true,257⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1098570002432⟩,⟨false,1100454060222⟩⟩,
      ⟨⟨true,34464592445⟩,⟨true,34227924143⟩⟩, ⟨⟨false,5176126818⟩,⟨false,5204798924⟩⟩,
      ⟨⟨true,278121755⟩,⟨true,274723001⟩⟩, ⟨⟨false,42852588⟩,⟨false,43248577⟩⟩,
      ⟨⟨true,2684110⟩,⟨true,2633878⟩⟩, ⟨⟨false,418942⟩,⟨false,424784⟩⟩,
      ⟨⟨true,28307⟩,⟨true,27487⟩⟩, ⟨⟨false,4408⟩,⟨false,4574⟩⟩, ⟨⟨true,358⟩,⟨true,258⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2321820219700⟩,⟨false,2339298140138⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z13D
