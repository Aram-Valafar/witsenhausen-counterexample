import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z5D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526527115825⟩
def d1 : SN := ⟨false,220925254383⟩
def BA : BandData :=
    ⟨⟨true,3883957805181⟩, 130236499515,
    ![⟨⟨false,1096077546346⟩,⟨false,1096545089179⟩⟩,
      ⟨⟨true,62489822693⟩,⟨true,62325269609⟩⟩, ⟨⟨false,6376346799⟩,⟨false,6396213861⟩⟩,
      ⟨⟨true,529092810⟩,⟨true,526434017⟩⟩, ⟨⟨false,57212391⟩,⟨false,57524256⟩⟩,
      ⟨⟨true,5256292⟩,⟨true,5216513⟩⟩, ⟨⟨false,585224⟩,⟨false,589959⟩⟩,
      ⟨⟨true,56557⟩,⟨true,55862⟩⟩, ⟨⟨false,6347⟩,⟨false,6539⟩⟩, ⟨⟨true,699⟩,⟨true,563⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280606741⟩,⟨false,1099742697361⟩⟩,
      ⟨⟨true,62754673358⟩,⟨true,62589493241⟩⟩, ⟨⟨false,6405059193⟩,⟨false,6425016866⟩⟩,
      ⟨⟨true,531724781⟩,⟨true,529052517⟩⟩, ⟨⟨false,57506154⟩,⟨false,57819693⟩⟩,
      ⟨⟨true,5284587⟩,⟨true,5244584⟩⟩, ⟨⟨false,588439⟩,⟨false,593199⟩⟩,
      ⟨⟨true,56876⟩,⟨true,56177⟩⟩, ⟨⟨false,6384⟩,⟨false,6576⟩⟩, ⟨⟨true,703⟩,⟨true,566⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3883957805181⟩, 133118270980,
    ![⟨⟨false,1094997741026⟩,⟨false,1095803106467⟩⟩,
      ⟨⟨true,84792186649⟩,⟨true,84592704728⟩⟩, ⟨⟨false,8187876623⟩,⟨false,8216352881⟩⟩,
      ⟨⟨true,791784698⟩,⟨true,787953729⟩⟩, ⟨⟨false,81576830⟩,⟨false,82068524⟩⟩,
      ⟨⟨true,8421015⟩,⟨true,8358440⟩⟩, ⟨⟨false,895317⟩,⟨false,903174⟩⟩,
      ⟨⟨true,95709⟩,⟨true,94672⟩⟩, ⟨⟨false,10330⟩,⟨false,10515⟩⟩,
      ⟨⟨true,1165⟩,⟨true,1083⟩⟩, ⟨⟨false,98⟩,⟨false,168⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099111640934⟩,⟨false,1099911760180⟩⟩,
      ⟨⟨true,85188619934⟩,⟨true,84988240597⟩⟩, ⟨⟨false,8228827746⟩,⟨false,8257449482⟩⟩,
      ⟨⟨true,796001981⟩,⟨true,792149992⟩⟩, ⟨⟨false,82026341⟩,⟨false,82520863⟩⟩,
      ⟨⟨true,8468939⟩,⟨true,8405991⟩⟩, ⟨⟨false,900520⟩,⟨false,908421⟩⟩,
      ⟨⟨true,96276⟩,⟨true,95234⟩⟩, ⟨⟨false,10392⟩,⟨false,10578⟩⟩,
      ⟨⟨true,1172⟩,⟨true,1089⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64484899445539⟩,⟨false,64598638618411⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z5D
