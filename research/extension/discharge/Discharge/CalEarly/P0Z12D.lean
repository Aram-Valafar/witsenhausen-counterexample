import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z12D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610905407816⟩
def d1 : SN := ⟨false,205547648603⟩
def BA : BandData :=
    ⟨⟨true,3610817538639⟩, 128692848307,
    ![⟨⟨false,1096297619309⟩,⟨false,1098004399839⟩⟩, ⟨⟨true,91103662⟩,⟨false,216161668⟩⟩,
      ⟨⟨false,4702125870⟩,⟨false,4722811067⟩⟩, ⟨⟨true,1301672⟩,⟨false,2293197⟩⟩,
      ⟨⟨false,37537413⟩,⟨false,37801443⟩⟩, ⟨⟨true,19378⟩,⟨false,28847⟩⟩,
      ⟨⟨false,360584⟩,⟨false,364409⟩⟩, ⟨⟨true,330⟩,⟨false,430⟩⟩,
      ⟨⟨false,3749⟩,⟨false,3898⟩⟩, ⟨⟨true,54⟩,⟨false,56⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1098659211085⟩,⟨false,1100364705832⟩⟩, ⟨⟨true,91209174⟩,⟨false,216764122⟩⟩,
      ⟨⟨false,4720974476⟩,⟨false,4741722545⟩⟩, ⟨⟨true,1308021⟩,⟨false,2304289⟩⟩,
      ⟨⟨false,37718539⟩,⟨false,37983767⟩⟩, ⟨⟨true,19490⟩,⟨false,29002⟩⟩,
      ⟨⟨false,362485⟩,⟨false,366333⟩⟩, ⟨⟨true,335⟩,⟨false,432⟩⟩,
      ⟨⟨false,3769⟩,⟨false,3919⟩⟩, ⟨⟨true,55⟩,⟨false,55⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3610817538639⟩, 129155763033,
    ![⟨⟨false,1095981521453⟩,⟨false,1097866207653⟩⟩,
      ⟨⟨true,34212427473⟩,⟨true,33976813200⟩⟩, ⟨⟨false,5151590997⟩,⟨false,5180146991⟩⟩,
      ⟨⟨true,275842456⟩,⟨true,272465325⟩⟩, ⟨⟨false,42607717⟩,⟨false,43001366⟩⟩,
      ⟨⟨true,2660821⟩,⟨true,2610944⟩⟩, ⟨⟨false,416329⟩,⟨false,422128⟩⟩,
      ⟨⟨true,28054⟩,⟨true,27238⟩⟩, ⟨⟨false,4378⟩,⟨false,4544⟩⟩, ⟨⟨true,354⟩,⟨true,255⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1098570736663⟩,⟨false,1100453324732⟩⟩,
      ⟨⟨true,34350220791⟩,⟨true,34113829700⟩⟩, ⟨⟨false,5172989151⟩,⟨false,5201657910⟩⟩,
      ⟨⟨true,277172365⟩,⟨true,273778183⟩⟩, ⟨⟨false,42816838⟩,⟨false,43212580⟩⟩,
      ⟨⟨true,2674828⟩,⟨true,2624662⟩⟩, ⟨⟨false,418548⟩,⟨false,424383⟩⟩,
      ⟨⟨true,28209⟩,⟨true,27391⟩⟩, ⟨⟨false,4403⟩,⟨false,4571⟩⟩, ⟨⟨true,356⟩,⟨true,257⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2309414064695⟩,⟨false,2326795509058⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z12D
