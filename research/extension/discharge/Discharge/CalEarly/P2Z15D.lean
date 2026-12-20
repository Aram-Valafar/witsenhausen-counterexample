import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z15D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526581157045⟩
def d1 : SN := ⟨false,220992967860⟩
def BA : BandData :=
    ⟨⟨true,3885146164641⟩, 130246817607,
    ![⟨⟨false,1096072718928⟩,⟨false,1096541310329⟩⟩,
      ⟨⟨true,62629724053⟩,⟨true,62464844317⟩⟩, ⟨⟨false,6384894622⟩,⟨false,6404825290⟩⟩,
      ⟨⟨true,530493092⟩,⟨true,527826031⟩⟩, ⟨⟨false,57318645⟩,⟨false,57631684⟩⟩,
      ⟨⟨true,5271612⟩,⟨true,5231697⟩⟩, ⟨⟨false,586494⟩,⟨false,591247⟩⟩,
      ⟨⟨true,56733⟩,⟨true,56036⟩⟩, ⟨⟨false,6364⟩,⟨false,6554⟩⟩, ⟨⟨true,702⟩,⟨true,565⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280091137⟩,⟨false,1099743213183⟩⟩,
      ⟨⟨true,62895275701⟩,⟨true,62729766930⟩⟩, ⟨⟨false,6413660403⟩,⟨false,6433682064⟩⟩,
      ⟨⟨true,533132734⟩,⟨true,530452156⟩⟩, ⟨⟨false,57613047⟩,⟨false,57927767⟩⟩,
      ⟨⟨true,5299998⟩,⟨true,5259854⟩⟩, ⟨⟨false,589715⟩,⟨false,594492⟩⟩,
      ⟨⟨true,57053⟩,⟨true,56354⟩⟩, ⟨⟨false,6399⟩,⟨false,6591⟩⟩, ⟨⟨true,706⟩,⟨true,569⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3885146164641⟩, 133139096860,
    ![⟨⟨false,1094991303598⟩,⟨false,1095798457395⟩⟩,
      ⟨⟨true,84896711731⟩,⟨true,84698284270⟩⟩, ⟨⟨false,8199004401⟩,⟨false,8227318959⟩⟩,
      ⟨⟨true,793270926⟩,⟨true,789461707⟩⟩, ⟨⟨false,81739585⟩,⟨false,82228556⟩⟩,
      ⟨⟨true,8440735⟩,⟨true,8378493⟩⟩, ⟨⟨false,897525⟩,⟨false,905340⟩⟩,
      ⟨⟨true,95969⟩,⟨true,94939⟩⟩, ⟨⟨false,10360⟩,⟨false,10544⟩⟩,
      ⟨⟨true,1168⟩,⟨true,1087⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099110691994⟩,⟨false,1099912709812⟩⟩,
      ⟨⟨true,85293900480⟩,⟨true,85094566787⟩⟩, ⟨⟨false,8240036228⟩,⟨false,8268496805⟩⟩,
      ⟨⟨true,797498199⟩,⟨true,793667934⟩⟩, ⟨⟨false,82190195⟩,⟨false,82681995⟩⟩,
      ⟨⟨true,8488789⟩,⟨true,8426177⟩⟩, ⟨⟨false,902740⟩,⟨false,910604⟩⟩,
      ⟨⟨true,96539⟩,⟨true,95501⟩⟩, ⟨⟨false,10422⟩,⟨false,10607⟩⟩,
      ⟨⟨true,1175⟩,⟨true,1093⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65179484054156⟩,⟨false,65294570671149⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z15D
