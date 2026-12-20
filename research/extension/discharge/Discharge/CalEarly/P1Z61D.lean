import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z61D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929455918439⟩
def d1 : SN := ⟨false,211111604913⟩
def BA : BandData :=
    ⟨⟨true,3709858003825⟩, 129109107729,
    ![⟨⟨false,1096769849331⟩,⟨false,1097061504628⟩⟩,
      ⟨⟨true,34693049736⟩,⟨true,34592715908⟩⟩, ⟨⟨false,5175690910⟩,⟨false,5186598404⟩⟩,
      ⟨⟨true,279513063⟩,⟨true,277901213⟩⟩, ⟨⟨false,42887615⟩,⟨false,43071395⟩⟩,
      ⟨⟨true,2693566⟩,⟨true,2667278⟩⟩, ⟨⟨false,419617⟩,⟨false,422745⟩⟩,
      ⟨⟨true,28367⟩,⟨true,27868⟩⟩, ⟨⟨false,4418⟩,⟨false,4550⟩⟩, ⟨⟨true,359⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367158895⟩,⟨false,1099656115642⟩⟩,
      ⟨⟨true,34832951668⟩,⟨true,34732192220⟩⟩, ⟨⟨false,5197206011⟩,⟨false,5208168267⟩⟩,
      ⟨⟨true,280861621⟩,⟨true,279240116⟩⟩, ⟨⟨false,43098169⟩,⟨false,43283140⟩⟩,
      ⟨⟨true,2707750⟩,⟨true,2681287⟩⟩, ⟨⟨false,421853⟩,⟨false,425000⟩⟩,
      ⟨⟨true,28524⟩,⟨true,28024⟩⟩, ⟨⟨false,4444⟩,⟨false,4575⟩⟩, ⟨⟨true,360⟩,⟨true,264⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709858003825⟩, 130289318789,
    ![⟨⟨false,1095922329386⟩,⟨false,1096638032811⟩⟩,
      ⟨⟨true,63500256573⟩,⟨true,63365148060⟩⟩, ⟨⟨false,6439296683⟩,⟨false,6457764006⟩⟩,
      ⟨⟨true,539064635⟩,⟨true,536580861⟩⟩, ⟨⟨false,57958978⟩,⟨false,58280294⟩⟩,
      ⟨⟨true,5364309⟩,⟨true,5322096⟩⟩, ⟨⟨false,593496⟩,⟨false,598915⟩⟩,
      ⟨⟨true,57763⟩,⟨true,57017⟩⟩, ⟨⟨false,6465⟩,⟨false,6610⟩⟩, ⟨⟨true,682⟩,⟨true,609⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099153291116⟩,⟨false,1099870081257⟩⟩,
      ⟨⟨true,63770236551⟩,⟨true,63634328904⟩⟩, ⟨⟨false,6468372649⟩,⟨false,6486956973⟩⟩,
      ⟨⟨true,541751688⟩,⟨true,539251381⟩⟩, ⟨⟨false,58256798⟩,⟨false,58580315⟩⟩,
      ⟨⟨true,5393232⟩,⟨true,5350727⟩⟩, ⟨⟨false,596753⟩,⟨false,602210⟩⟩,
      ⟨⟨true,58091⟩,⟨true,57338⟩⟩, ⟨⟨false,6502⟩,⟨false,6648⟩⟩, ⟨⟨true,685⟩,⟨true,613⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11473342256598⟩,⟨false,11487968889942⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z61D
