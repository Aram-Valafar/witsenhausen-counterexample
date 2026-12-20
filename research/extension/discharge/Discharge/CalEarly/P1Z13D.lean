import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z13D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929422389297⟩
def d1 : SN := ⟨false,210815973330⟩
def BA : BandData :=
    ⟨⟨true,3704615430269⟩, 129116263930,
    ![⟨⟨false,1096673665421⟩,⟨false,1097190684309⟩⟩,
      ⟨⟨true,33540704368⟩,⟨true,33362479381⟩⟩, ⟨⟨false,5139515562⟩,⟨false,5157035148⟩⟩,
      ⟨⟨true,270115007⟩,⟨true,267529227⟩⟩, ⟨⟨false,42467146⟩,⟨false,42738858⟩⟩,
      ⟨⟨true,2603254⟩,⟨true,2564260⟩⟩, ⟨⟨false,414830⟩,⟨false,419128⟩⟩,
      ⟨⟨true,27425⟩,⟨true,26761⟩⟩, ⟨⟨false,4362⟩,⟨false,4510⟩⟩, ⟨⟨true,348⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255594608⟩,⟨false,1099767720578⟩⟩,
      ⟨⟨true,33675759168⟩,⟨true,33496893499⟩⟩, ⟨⟨false,5160831913⟩,⟨false,5178426169⟩⟩,
      ⟨⟨true,271417180⟩,⟨true,268817595⟩⟩, ⟨⟨false,42675406⟩,⟨false,42948681⟩⟩,
      ⟨⟨true,2616957⟩,⟨true,2577726⟩⟩, ⟨⟨false,417042⟩,⟨false,421364⟩⟩,
      ⟨⟨true,27575⟩,⟨true,26909⟩⟩, ⟨⟨false,4387⟩,⟨false,4535⟩⟩, ⟨⟨true,350⟩,⟨true,251⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3704615430269⟩, 130252974680,
    ![⟨⟨false,1095813098235⟩,⟨false,1096806186327⟩⟩,
      ⟨⟨true,62597850401⟩,⟨true,62382202245⟩⟩, ⟨⟨false,6375785933⟩,⟨false,6404154832⟩⟩,
      ⟨⟨true,530233009⟩,⟨true,526485422⟩⟩, ⟨⟨false,57155002⟩,⟨false,57623576⟩⟩,
      ⟨⟨true,5269761⟩,⟨true,5209414⟩⟩, ⟨⟨false,583710⟩,⟨false,591215⟩⟩,
      ⟨⟨true,56698⟩,⟨true,55699⟩⟩, ⟨⟨false,6344⟩,⟨false,6519⟩⟩, ⟨⟨true,670⟩,⟨true,592⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099016230440⟩,⟨false,1100007248420⟩⟩,
      ⟨⟨true,62863184096⟩,⟨true,62646538593⟩⟩, ⟨⟨false,6404478732⟩,⟨false,6432998271⟩⟩,
      ⟨⟨true,532870692⟩,⟨true,529101383⟩⟩, ⟨⟨false,57448106⟩,⟨false,57919540⟩⟩,
      ⟨⟨true,5298131⟩,⟨true,5237405⟩⟩, ⟨⟨false,586910⟩,⟨false,594460⟩⟩,
      ⟨⟨true,57018⟩,⟨true,56013⟩⟩, ⟨⟨false,6380⟩,⟨false,6557⟩⟩, ⟨⟨true,673⟩,⟨true,596⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10783552032464⟩,⟨false,10808507039579⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z13D
