import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z77D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929418329995⟩
def d1 : SN := ⟨false,211168209163⟩
def BA : BandData :=
    ⟨⟨true,3710875927537⟩, 129113975331,
    ![⟨⟨false,1096766108562⟩,⟨false,1097058800825⟩⟩,
      ⟨⟨true,34920970016⟩,⟨true,34819560116⟩⟩, ⟨⟨false,5182046401⟩,⟨false,5193094509⟩⟩,
      ⟨⟨true,281412722⟩,⟨true,279783935⟩⟩, ⟨⟨false,42960250⟩,⟨false,43146148⟩⟩,
      ⟨⟨true,2712210⟩,⟨true,2685672⟩⟩, ⟨⟨false,420425⟩,⟨false,423581⟩⟩,
      ⟨⟨true,28566⟩,⟨true,28064⟩⟩, ⟨⟨false,4428⟩,⟨false,4559⟩⟩, ⟨⟨true,361⟩,⟨true,265⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366652826⟩,⟨false,1099656621844⟩⟩,
      ⟨⟨true,35061820511⟩,⟨true,34959983687⟩⟩, ⟨⟨false,5203598228⟩,⟨false,5214701546⟩⟩,
      ⟨⟨true,282770597⟩,⟨true,281132093⟩⟩, ⟨⟨false,43171212⟩,⟨false,43358311⟩⟩,
      ⟨⟨true,2726496⟩,⟨true,2699779⟩⟩, ⟨⟨false,422667⟩,⟨false,425841⟩⟩,
      ⟨⟨true,28723⟩,⟨true,28220⟩⟩, ⟨⟨false,4453⟩,⟨false,4586⟩⟩, ⟨⟨true,363⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710875927537⟩, 130303280986,
    ![⟨⟨false,1095914328977⟩,⟨false,1096634688714⟩⟩,
      ⟨⟨true,63680192026⟩,⟨true,63544278778⟩⟩, ⟨⟨false,6450551384⟩,⟨false,6469131351⟩⟩,
      ⟨⟨true,540886052⟩,⟨true,538387288⟩⟩, ⟨⟨false,58099471⟩,⟨false,58422759⟩⟩,
      ⟨⟨true,5384369⟩,⟨true,5341909⟩⟩, ⟨⟨false,595177⟩,⟨false,600628⟩⟩,
      ⟨⟨true,57996⟩,⟨true,57245⟩⟩, ⟨⟨false,6485⟩,⟨false,6630⟩⟩, ⟨⟨true,684⟩,⟨true,612⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099150960894⟩,⟨false,1099872413004⟩⟩,
      ⟨⟨true,63951083817⟩,⟨true,63814366693⟩⟩, ⟨⟨false,6479697937⟩,⟨false,6498395636⟩⟩,
      ⟨⟨true,543583154⟩,⟨true,541067756⟩⟩, ⟨⟨false,58398138⟩,⟨false,58723636⟩⟩,
      ⟨⟨true,5413409⟩,⟨true,5370654⟩⟩, ⟨⟨false,598446⟩,⟨false,603934⟩⟩,
      ⟨⟨true,58323⟩,⟨true,57570⟩⟩, ⟨⟨false,6521⟩,⟨false,6667⟩⟩, ⟨⟨true,688⟩,⟨true,616⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11609716248042⟩,⟨false,11624556522300⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z77D
