import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z46D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526665842793⟩
def d1 : SN := ⟨false,221202616638⟩
def BA : BandData :=
    ⟨⟨true,3888843265169⟩, 130279152000,
    ![⟨⟨false,1096057688621⟩,⟨false,1096529552387⟩⟩,
      ⟨⟨true,63062083409⟩,⟨true,62896189566⟩⟩, ⟨⟨false,6411501061⟩,⟨false,6431629542⟩⟩,
      ⟨⟨true,534834337⟩,⟨true,532141536⟩⟩, ⟨⟨false,57649844⟩,⟨false,57966535⟩⟩,
      ⟨⟨true,5319205⟩,⟨true,5278849⟩⟩, ⟨⟨false,590453⟩,⟨false,595264⟩⟩,
      ⟨⟨true,57281⟩,⟨true,56578⟩⟩, ⟨⟨false,6411⟩,⟨false,6601⟩⟩, ⟨⟨true,707⟩,⟨true,572⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099278481868⟩,⟨false,1099744823132⟩⟩,
      ⟨⟨true,63329808291⟩,⟨true,63163279177⟩⟩, ⟨⟨false,6440433281⟩,⟨false,6460653906⟩⟩,
      ⟨⟨true,537497809⟩,⟨true,534791337⟩⟩, ⟨⟨false,57946234⟩,⟨false,58264629⟩⟩,
      ⟨⟨true,5347863⟩,⟨true,5307278⟩⟩, ⟨⟨false,593698⟩,⟨false,598535⟩⟩,
      ⟨⟨true,57605⟩,⟨true,56897⟩⟩, ⟨⟨false,6448⟩,⟨false,6640⟩⟩, ⟨⟨true,711⟩,⟨true,576⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3888843265169⟩, 133204059863,
    ![⟨⟨false,1094971297553⟩,⟨false,1095784030534⟩⟩,
      ⟨⟨true,85219736231⟩,⟨true,85024565288⟩⟩, ⟨⟨false,8233564638⟩,⟨false,8261377507⟩⟩,
      ⟨⟨true,797884700⟩,⟨true,794143107⟩⟩, ⟨⟨false,82246154⟩,⟨false,82726647⟩⟩,
      ⟨⟨true,8502094⟩,⟨true,8440897⟩⟩, ⟨⟨false,904404⟩,⟨false,912095⟩⟩,
      ⟨⟨true,96783⟩,⟨true,95769⟩⟩, ⟨⟨false,10454⟩,⟨false,10635⟩⟩,
      ⟨⟨true,1179⟩,⟨true,1098⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,46⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099107732350⟩,⟨false,1099915671624⟩⟩,
      ⟨⟨true,85619270288⟩,⟨true,85423165680⟩⟩, ⟨⟨false,8274847653⟩,⟨false,8302808210⟩⟩,
      ⟨⟨true,802143052⟩,⟨true,798380346⟩⟩, ⟨⟨false,82700184⟩,⟨false,83183504⟩⟩,
      ⟨⟨true,8550561⟩,⟨true,8488991⟩⟩, ⟨⟨false,909668⟩,⟨false,917405⟩⟩,
      ⟨⟨true,97358⟩,⟨true,96337⟩⟩, ⟨⟨false,10517⟩,⟨false,10699⟩⟩,
      ⟨⟨true,1186⟩,⟨true,1105⟩⟩, ⟨⟨false,101⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,67385555550490⟩,⟨false,67504931799948⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z46D
