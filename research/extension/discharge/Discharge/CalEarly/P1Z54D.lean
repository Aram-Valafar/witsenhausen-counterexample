import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z54D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929467915928⟩
def d1 : SN := ⟨false,211086835850⟩
def BA : BandData :=
    ⟨⟨true,3709414009851⟩, 129106989004,
    ![⟨⟨false,1096771470877⟩,⟨false,1097062689987⟩⟩,
      ⟨⟨true,34593244255⟩,⟨true,34493380793⟩⟩, ⟨⟨false,5172923128⟩,⟨false,5183769241⟩⟩,
      ⟨⟨true,278681666⟩,⟨true,277077209⟩⟩, ⟨⟨false,42855993⟩,⟨false,43038847⟩⟩,
      ⟨⟨true,2685407⟩,⟨true,2659231⟩⟩, ⟨⟨false,419267⟩,⟨false,422379⟩⟩,
      ⟨⟨true,28278⟩,⟨true,27784⟩⟩, ⟨⟨false,4414⟩,⟨false,4545⟩⟩, ⟨⟨true,357⟩,⟨true,261⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367374894⟩,⟨false,1099655899586⟩⟩,
      ⟨⟨true,34732731037⟩,⟨true,34632442525⟩⟩, ⟨⟨false,5194422231⟩,⟨false,5205322919⟩⟩,
      ⟨⟨true,280026150⟩,⟨true,278412067⟩⟩, ⟨⟨false,43066372⟩,⟨false,43250411⟩⟩,
      ⟨⟨true,2699548⟩,⟨true,2673199⟩⟩, ⟨⟨false,421499⟩,⟨false,424633⟩⟩,
      ⟨⟨true,28438⟩,⟨true,27938⟩⟩, ⟨⟨false,4439⟩,⟨false,4570⟩⟩, ⟨⟨true,360⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709414009851⟩, 130283239964,
    ![⟨⟨false,1095925821278⟩,⟨false,1096639495234⟩⟩,
      ⟨⟨true,63421423642⟩,⟨true,63286666152⟩⟩, ⟨⟨false,6434381578⟩,⟨false,6452799791⟩⟩,
      ⟨⟨true,538267819⟩,⟨true,535790576⟩⟩, ⟨⟨false,57897661⟩,⟨false,58218121⟩⟩,
      ⟨⟨true,5355539⟩,⟨true,5313437⟩⟩, ⟨⟨false,592762⟩,⟨false,598169⟩⟩,
      ⟨⟨true,57663⟩,⟨true,56917⟩⟩, ⟨⟨false,6455⟩,⟨false,6601⟩⟩, ⟨⟨true,680⟩,⟨true,608⟩⟩,
      ⟨⟨false,48⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099154306715⟩,⟨false,1099869064998⟩⟩,
      ⟨⟨true,63691004781⟩,⟨true,63555450099⟩⟩, ⟨⟨false,6463426741⟩,⟨false,6481961631⟩⟩,
      ⟨⟨true,540950478⟩,⟨true,538456747⟩⟩, ⟨⟨false,58195113⟩,⟨false,58517765⟩⟩,
      ⟨⟨true,5384413⟩,⟨true,5342017⟩⟩, ⟨⟨false,596015⟩,⟨false,601457⟩⟩,
      ⟨⟨true,57988⟩,⟨true,57239⟩⟩, ⟨⟨false,6492⟩,⟨false,6639⟩⟩, ⟨⟨true,685⟩,⟨true,611⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11414225364337⟩,⟨false,11428759636533⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z54D
