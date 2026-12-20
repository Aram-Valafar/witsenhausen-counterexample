import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z48D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526667012098⟩
def d1 : SN := ⟨false,221216128549⟩
def BA : BandData :=
    ⟨⟨true,3889082470819⟩, 130281256184,
    ![⟨⟨false,1096056715556⟩,⟨false,1096528791514⟩⟩,
      ⟨⟨true,63089908196⟩,⟨true,62923948952⟩⟩, ⟨⟨false,6413223209⟩,⟨false,6433364471⟩⟩,
      ⟨⟨true,535114434⟩,⟨true,532419971⟩⟩, ⟨⟨false,57671305⟩,⟨false,57988233⟩⟩,
      ⟨⟨true,5322282⟩,⟨true,5281893⟩⟩, ⟨⟨false,590711⟩,⟨false,595524⟩⟩,
      ⟨⟨true,57317⟩,⟨true,56613⟩⟩, ⟨⟨false,6414⟩,⟨false,6604⟩⟩, ⟨⟨true,707⟩,⟨true,572⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099278377497⟩,⟨false,1099744927547⟩⟩,
      ⟨⟨true,63357773295⟩,⟨true,63191178381⟩⟩, ⟨⟨false,6442166214⟩,⟨false,6462399695⟩⟩,
      ⟨⟨true,537779450⟩,⟨true,535071302⟩⟩, ⟨⟨false,57967822⟩,⟨false,58286458⟩⟩,
      ⟨⟨true,5350958⟩,⟨true,5310345⟩⟩, ⟨⟨false,593958⟩,⟨false,598798⟩⟩,
      ⟨⟨true,57641⟩,⟨true,56934⟩⟩, ⟨⟨false,6450⟩,⟨false,6643⟩⟩, ⟨⟨true,711⟩,⟨true,577⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3889082470819⟩, 133208271770,
    ![⟨⟨false,1094970004353⟩,⟨false,1095783098943⟩⟩,
      ⟨⟨true,85240524412⟩,⟨true,85045563207⟩⟩, ⟨⟨false,8235797659⟩,⟨false,8263578095⟩⟩,
      ⟨⟨true,798182697⟩,⟨true,794445486⟩⟩, ⟨⟨false,82278940⟩,⟨false,82758884⟩⟩,
      ⟨⟨true,8506065⟩,⟨true,8444936⟩⟩, ⟨⟨false,904851⟩,⟨false,912534⟩⟩,
      ⟨⟨true,96836⟩,⟨true,95823⟩⟩, ⟨⟨false,10459⟩,⟨false,10641⟩⟩,
      ⟨⟨true,1179⟩,⟨true,1099⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099107540538⟩,⟨false,1099915863577⟩⟩,
      ⟨⟨true,85640209956⟩,⟨true,85444313305⟩⟩, ⟨⟨false,8277096933⟩,⟨false,8305025165⟩⟩,
      ⟨⟨true,802443058⟩,⟨true,798684730⟩⟩, ⟨⟨false,82733194⟩,⟨false,83215963⟩⟩,
      ⟨⟨true,8554558⟩,⟨true,8493056⟩⟩, ⟨⟨false,910116⟩,⟨false,917846⟩⟩,
      ⟨⟨true,97411⟩,⟨true,96392⟩⟩, ⟨⟨false,10523⟩,⟨false,10704⟩⟩,
      ⟨⟨true,1186⟩,⟨true,1105⟩⟩, ⟨⟨false,101⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,67530678505183⟩,⟨false,67650337452358⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z48D
