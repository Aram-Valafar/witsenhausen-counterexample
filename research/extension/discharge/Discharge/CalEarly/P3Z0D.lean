import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z0D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553439936734⟩
def d1 : SN := ⟨false,232897772232⟩
def BA : BandData :=
    ⟨⟨true,4131685379903⟩, 133094471244,
    ![⟨⟨false,1095128129214⟩,⟨false,1095677202713⟩⟩,
      ⟨⟨true,84723223097⟩,⟨true,84565137441⟩⟩, ⟨⟨false,8186430677⟩,⟨false,8208568084⟩⟩,
      ⟨⟨true,790755542⟩,⟨true,787789514⟩⟩, ⟨⟨false,81577935⟩,⟨false,81951996⟩⟩,
      ⟨⟨true,8406670⟩,⟨true,8359482⟩⟩, ⟨⟨false,895662⟩,⟨false,901561⟩⟩,
      ⟨⟨true,95541⟩,⟨true,94701⟩⟩, ⟨⟨false,10311⟩,⟨false,10530⟩⟩,
      ⟨⟨true,1195⟩,⟨true,1048⟩⟩, ⟨⟨false,72⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099240113754⟩,⟨false,1099783208863⟩⟩,
      ⟨⟨true,85119255492⟩,⟨true,84960476749⟩⟩, ⟨⟨false,8227370931⟩,⟨false,8249617789⟩⟩,
      ⟨⟨true,794966817⟩,⟨true,791985130⟩⟩, ⟨⟨false,82027508⟩,⟨false,82403638⟩⟩,
      ⟨⟨true,8454506⟩,⟨true,8407047⟩⟩, ⟨⟨false,900867⟩,⟨false,906799⟩⟩,
      ⟨⟨true,96107⟩,⟨true,95262⟩⟩, ⟨⟨false,10374⟩,⟨false,10593⟩⟩,
      ⟨⟨true,1203⟩,⟨true,1055⟩⟩, ⟨⟨false,73⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩,
      ⟨⟨true,46⟩,⟨false,92⟩⟩, ⟨⟨true,69⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4131685379903⟩, 135812712577,
    ![⟨⟨false,1093424551656⟩,⟨false,1095598920354⟩⟩,
      ⟨⟨true,99734227502⟩,⟨true,99351992735⟩⟩, ⟨⟨false,9946582915⟩,⟨false,10000550362⟩⟩,
      ⟨⟨true,1029522884⟩,⟨true,1022335259⟩⟩, ⟨⟨false,108226114⟩,⟨false,109153725⟩⟩,
      ⟨⟨true,11722474⟩,⟨true,11604666⟩⟩, ⟨⟨false,1264584⟩,⟨false,1279413⟩⟩,
      ⟨⟨true,140699⟩,⟨true,138804⟩⟩, ⟨⟨false,15382⟩,⟨false,15665⟩⟩,
      ⟨⟨true,1772⟩,⟨true,1688⟩⟩, ⟨⟨false,171⟩,⟨false,232⟩⟩, ⟨⟨true,49⟩,⟨false,8⟩⟩],
    ![⟨⟨false,1098427483092⟩,⟨false,1100596842508⟩⟩,
      ⟨⟨true,100249614469⟩,⟨true,99865452504⟩⟩, ⟨⟨false,10000941630⟩,⟨false,10055199656⟩⟩,
      ⟨⟨true,1035392378⟩,⟨true,1028164272⟩⟩, ⟨⟨false,108861349⟩,⟨false,109794365⟩⟩,
      ⟨⟨true,11792918⟩,⟨true,11674406⟩⟩, ⟨⟨false,1272322⟩,⟨false,1287243⟩⟩,
      ⟨⟨true,141573⟩,⟨true,139667⟩⟩, ⟨⟨false,15479⟩,⟨false,15764⟩⟩,
      ⟨⟨true,1783⟩,⟨true,1699⟩⟩, ⟨⟨false,173⟩,⟨false,234⟩⟩, ⟨⟨true,49⟩,⟨false,8⟩⟩,
      ⟨⟨true,18⟩,⟨false,39⟩⟩, ⟨⟨true,28⟩,⟨false,28⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,565067416496227⟩,⟨false,566990369393211⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z0D
