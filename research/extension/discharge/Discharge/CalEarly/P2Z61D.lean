import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z61D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526661949012⟩
def d1 : SN := ⟨false,221303914639⟩
def BA : BandData :=
    ⟨⟨true,3890639320249⟩, 130295494937,
    ![⟨⟨false,1096050186422⟩,⟨false,1096524023691⟩⟩,
      ⟨⟨true,63271111519⟩,⟨true,63103661199⟩⟩, ⟨⟨false,6424362707⟩,⟨false,6444732969⟩⟩,
      ⟨⟨true,536944690⟩,⟨true,534220844⟩⟩, ⟨⟨false,57809972⟩,⟨false,58130724⟩⟩,
      ⟨⟨true,5342428⟩,⟨true,5301581⟩⟩, ⟨⟨false,592368⟩,⟨false,597239⟩⟩,
      ⟨⟨true,57551⟩,⟨true,56840⟩⟩, ⟨⟨false,6435⟩,⟨false,6626⟩⟩, ⟨⟨true,709⟩,⟨true,576⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099277539340⟩,⟨false,1099745766060⟩⟩,
      ⟨⟨true,63539886551⟩,⟨true,63371800898⟩⟩, ⟨⟨false,6453375946⟩,⟨false,6473838921⟩⟩,
      ⟨⟨true,539619735⟩,⟨true,536882110⟩⟩, ⟨⟨false,58107325⟩,⟨false,58429802⟩⟩,
      ⟨⟨true,5371221⟩,⟨true,5330142⟩⟩, ⟨⟨false,595625⟩,⟨false,600522⟩⟩,
      ⟨⟨true,57874⟩,⟨true,57160⟩⟩, ⟨⟨false,6472⟩,⟨false,6663⟩⟩, ⟨⟨true,714⟩,⟨true,579⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3890639320249⟩, 133236447200,
    ![⟨⟨false,1094961301490⟩,⟨false,1095777346728⟩⟩,
      ⟨⟨true,85376215095⟩,⟨true,85181135565⟩⟩, ⟨⟨false,8250200460⟩,⟨false,8278007090⟩⟩,
      ⟨⟨true,800136685⟩,⟨true,796395131⟩⟩, ⟨⟨false,82490171⟩,⟨false,82970827⟩⟩,
      ⟨⟨true,8532175⟩,⟨true,8470941⟩⟩, ⟨⟨false,907721⟩,⟨false,915418⟩⟩,
      ⟨⟨true,97184⟩,⟨true,96168⟩⟩, ⟨⟨false,10499⟩,⟨false,10679⟩⟩,
      ⟨⟨true,1184⟩,⟨true,1104⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099106044362⟩,⟨false,1099917360855⟩⟩,
      ⟨⟨true,85776883290⟩,⟨true,85580861930⟩⟩, ⟨⟨false,8291605554⟩,⟨false,8319560704⟩⟩,
      ⟨⟨true,804410166⟩,⟨true,800647408⟩⟩, ⟨⟨false,82945861⟩,⟨false,83429353⟩⟩,
      ⟨⟨true,8580844⟩,⟨true,8519238⟩⟩, ⟨⟨false,913004⟩,⟨false,920750⟩⟩,
      ⟨⟨true,97762⟩,⟨true,96739⟩⟩, ⟨⟨false,10561⟩,⟨false,10744⟩⟩,
      ⟨⟨true,1191⟩,⟨true,1110⟩⟩, ⟨⟨false,101⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,68482367575116⟩,⟨false,68603952661487⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z61D
