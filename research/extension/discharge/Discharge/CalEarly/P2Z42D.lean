import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z42D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526661944353⟩
def d1 : SN := ⟨false,221175587756⟩
def BA : BandData :=
    ⟨⟨true,3888365101857⟩, 130274950228,
    ![⟨⟨false,1096059633491⟩,⟨false,1096531073280⟩⟩,
      ⟨⟨true,63006408609⟩,⟨true,62840645589⟩⟩, ⟨⟨false,6408058794⟩,⟨false,6428161726⟩⟩,
      ⟨⟨true,534274142⟩,⟨true,531584669⟩⟩, ⟨⟨false,57606954⟩,⟨false,57923174⟩⟩,
      ⟨⟨true,5313057⟩,⟨true,5272757⟩⟩, ⟨⟨false,589940⟩,⟨false,594744⟩⟩,
      ⟨⟨true,57210⟩,⟨true,56507⟩⟩, ⟨⟨false,6405⟩,⟨false,6596⟩⟩, ⟨⟨true,707⟩,⟨true,571⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099278690393⟩,⟨false,1099744614519⟩⟩,
      ⟨⟨true,63273853067⟩,⟨true,63107455559⟩⟩, ⟨⟨false,6436969463⟩,⟨false,6457164385⟩⟩,
      ⟨⟨true,536934535⟩,⟨true,534231414⟩⟩, ⟨⟨false,57903086⟩,⟨false,58221007⟩⟩,
      ⟨⟨true,5341682⟩,⟨true,5301153⟩⟩, ⟨⟨false,593181⟩,⟨false,598012⟩⟩,
      ⟨⟨true,57533⟩,⟨true,56827⟩⟩, ⟨⟨false,6443⟩,⟨false,6633⟩⟩, ⟨⟨true,710⟩,⟨true,575⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3888365101857⟩, 133195643587,
    ![⟨⟨false,1094973883064⟩,⟨false,1095785893413⟩⟩,
      ⟨⟨true,85178140935⟩,⟨true,84982550404⟩⟩, ⟨⟨false,8229099798⟩,⟨false,8256977509⟩⟩,
      ⟨⟨true,797288829⟩,⟨true,793538483⟩⟩, ⟨⟨false,82180618⟩,⟨false,82662210⟩⟩,
      ⟨⟨true,8494158⟩,⟨true,8432825⟩⟩, ⟨⟨false,903514⟩,⟨false,911220⟩⟩,
      ⟨⟨true,96678⟩,⟨true,95662⟩⟩, ⟨⟨false,10441⟩,⟨false,10623⟩⟩,
      ⟨⟨true,1178⟩,⟨true,1097⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,46⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099108115662⟩,⟨false,1099915288030⟩⟩,
      ⟨⟨true,85577372084⟩,⟨true,85380851439⟩⟩, ⟨⟨false,8270350319⟩,⟨false,8298375498⟩⟩,
      ⟨⟨true,801543161⟩,⟨true,797771709⟩⟩, ⟨⟨false,82634205⟩,⟨false,83118623⟩⟩,
      ⟨⟨true,8542571⟩,⟨true,8480867⟩⟩, ⟨⟨false,908769⟩,⟨false,916524⟩⟩,
      ⟨⟨true,97252⟩,⟨true,96229⟩⟩, ⟨⟨false,10504⟩,⟨false,10687⟩⟩,
      ⟨⟨true,1184⟩,⟨true,1104⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,67096338046829⟩,⟨false,67215151097534⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z42D
