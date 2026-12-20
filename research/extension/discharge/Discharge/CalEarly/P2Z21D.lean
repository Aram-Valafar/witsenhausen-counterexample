import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z21D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526607318341⟩
def d1 : SN := ⟨false,221033576216⟩
def BA : BandData :=
    ⟨⟨true,3885860177715⟩, 130253034835,
    ![⟨⟨false,1096069817473⟩,⟨false,1096539039807⟩⟩,
      ⟨⟨true,62713564157⟩,⟨true,62548488095⟩⟩, ⟨⟨false,6390031490⟩,⟨false,6410000402⟩⟩,
      ⟨⟨true,531333287⟩,⟨true,528661256⟩⟩, ⟨⟨false,57382534⟩,⟨false,57696277⟩⟩,
      ⟨⟨true,5280815⟩,⟨true,5240811⟩⟩, ⟨⟨false,587259⟩,⟨false,592020⟩⟩,
      ⟨⟨true,56839⟩,⟨true,56140⟩⟩, ⟨⟨false,6373⟩,⟨false,6565⟩⟩, ⟨⟨true,703⟩,⟨true,566⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279780892⟩,⟨false,1099743523558⟩⟩,
      ⟨⟨true,62979536411⟩,⟨true,62813830101⟩⟩, ⟨⟨false,6418829378⟩,⟨false,6438889505⟩⟩,
      ⟨⟨true,533977539⟩,⟨true,531291956⟩⟩, ⟨⟨false,57677318⟩,⟨false,57992748⟩⟩,
      ⟨⟨true,5309252⟩,⟨true,5269026⟩⟩, ⟨⟨false,590484⟩,⟨false,595274⟩⟩,
      ⟨⟨true,57158⟩,⟨true,56459⟩⟩, ⟨⟨false,6409⟩,⟨false,6600⟩⟩, ⟨⟨true,706⟩,⟨true,570⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3885860177715⟩, 133151623143,
    ![⟨⟨false,1094987437097⟩,⟨false,1095795667013⟩⟩,
      ⟨⟨true,84959351207⟩,⟨true,84761554870⟩⟩, ⟨⟨false,8205685881⟩,⟨false,8233903488⟩⟩,
      ⟨⟨true,794163161⟩,⟨true,790366988⟩⟩, ⟨⟨false,81837391⟩,⟨false,82324729⟩⟩,
      ⟨⟨true,8452585⟩,⟨true,8390543⟩⟩, ⟨⟨false,898852⟩,⟨false,906643⟩⟩,
      ⟨⟨true,96127⟩,⟨true,95099⟩⟩, ⟨⟨false,10378⟩,⟨false,10561⟩⟩,
      ⟨⟨true,1170⟩,⟨true,1089⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099110121115⟩,⟨false,1099913281108⟩⟩,
      ⟨⟨true,85356993490⟩,⟨true,85158285625⟩⟩, ⟨⟨false,8246766208⟩,⟨false,8275130152⟩⟩,
      ⟨⟨true,798396434⟩,⟨true,794579205⟩⟩, ⟨⟨false,82288660⟩,⟨false,82778826⟩⟩,
      ⟨⟨true,8500718⟩,⟨true,8438306⟩⟩, ⟨⟨false,904076⟩,⟨false,911915⟩⟩,
      ⟨⟨true,96697⟩,⟨true,95663⟩⟩, ⟨⟨false,10441⟩,⟨false,10625⟩⟩,
      ⟨⟨true,1177⟩,⟨true,1096⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65600184665427⟩,⟨false,65716088201428⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z21D
