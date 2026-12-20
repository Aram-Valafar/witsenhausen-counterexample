import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z33D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610867819286⟩
def d1 : SN := ⟨false,205629806835⟩
def BA : BandData :=
    ⟨⟨true,3612320906305⟩, 128628271007,
    ![⟨⟨false,1097013827231⟩,⟨false,1097287200465⟩⟩, ⟨⟨true,999372716⟩,⟨true,953839780⟩⟩,
      ⟨⟨false,4710670343⟩,⟨false,4714953529⟩⟩, ⟨⟨true,8123126⟩,⟨true,7363029⟩⟩,
      ⟨⟨false,37631279⟩,⟨false,37715119⟩⟩, ⟨⟨true,80746⟩,⟨true,67062⟩⟩,
      ⟨⟨false,361717⟩,⟨false,363355⟩⟩, ⟨⟨true,932⟩,⟨true,611⟩⟩,
      ⟨⟨false,3764⟩,⟨false,3883⟩⟩, ⟨⟨true,62⟩,⟨false,43⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099375392398⟩,⟨false,1099647880036⟩⟩, ⟨⟨true,1003226721⟩,⟨true,957747337⟩⟩,
      ⟨⟨false,4729538418⟩,⟨false,4733849439⟩⟩, ⟨⟨true,8162886⟩,⟨true,7397371⟩⟩,
      ⟨⟨false,37812718⟩,⟨false,37897173⟩⟩, ⟨⟨true,81184⟩,⟨true,67401⟩⟩,
      ⟨⟨false,363626⟩,⟨false,365275⟩⟩, ⟨⟨true,937⟩,⟨true,616⟩⟩,
      ⟨⟨false,3785⟩,⟨false,3905⟩⟩, ⟨⟨true,61⟩,⟨false,44⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3612320906305⟩, 129096235149,
    ![⟨⟨false,1096764411025⟩,⟨false,1097055670210⟩⟩,
      ⟨⟨true,35063103179⟩,⟨true,35018100695⟩⟩, ⟨⟨false,5189051964⟩,⟨false,5195776767⟩⟩,
      ⟨⟨true,282471960⟩,⟨true,281559641⟩⟩, ⟨⟨false,43046786⟩,⟨false,43170701⟩⟩,
      ⟨⟨true,2721378⟩,⟨true,2704267⟩⟩, ⟨⟨false,421473⟩,⟨false,423773⟩⟩,
      ⟨⟨true,28648⟩,⟨true,28276⟩⟩, ⟨⟨false,4441⟩,⟨false,4560⟩⟩, ⟨⟨true,362⟩,⟨true,268⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩],
    ![⟨⟨false,1099366274255⟩,⟨false,1099657000515⟩⟩,
      ⟨⟨true,35204589835⟩,⟨true,35159309249⟩⟩, ⟨⟨false,5210637885⟩,⟨false,5217405432⟩⟩,
      ⟨⟨true,283835311⟩,⟨true,282916245⟩⟩, ⟨⟨false,43258192⟩,⟨false,43383045⟩⟩,
      ⟨⟨true,2735714⟩,⟨true,2718473⟩⟩, ⟨⟨false,423718⟩,⟨false,426034⟩⟩,
      ⟨⟨true,28808⟩,⟨true,28432⟩⟩, ⟨⟨false,4467⟩,⟨false,4586⟩⟩, ⟨⟨true,363⟩,⟨true,270⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2422537019677⟩,⟨false,2424938315200⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z33D
