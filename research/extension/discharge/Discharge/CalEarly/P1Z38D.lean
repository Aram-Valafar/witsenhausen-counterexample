import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z38D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929488798304⟩
def d1 : SN := ⟨false,210993042326⟩
def BA : BandData :=
    ⟨⟨true,3707740618332⟩, 129130508535,
    ![⟨⟨false,1096662413464⟩,⟨false,1097182316204⟩⟩,
      ⟨⟨true,34256190937⟩,⟨true,34075575372⟩⟩, ⟨⟨false,5158894304⟩,⟨false,5176759993⟩⟩,
      ⟨⟨true,276058728⟩,⟨true,273430997⟩⟩, ⟨⟨false,42688278⟩,⟨false,42965555⟩⟩,
      ⟨⟨true,2661474⟩,⟨true,2621838⟩⟩, ⟨⟨false,417288⟩,⟨false,421666⟩⟩,
      ⟨⟨true,28045⟩,⟨true,27370⟩⟩, ⟨⟨false,4390⟩,⟨false,4538⟩⟩, ⟨⟨true,354⟩,⟨true,257⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254162751⟩,⟨false,1099769153104⟩⟩,
      ⟨⟨true,34394219782⟩,⟨true,34212952295⟩⟩, ⟨⟨false,5180321935⟩,⟨false,5198264238⟩⟩,
      ⟨⟨true,277390025⟩,⟨true,274748285⟩⟩, ⟨⟨false,42897780⟩,⟨false,43176643⟩⟩,
      ⟨⟨true,2675487⟩,⟨true,2635609⟩⟩, ⟨⟨false,419509⟩,⟨false,423919⟩⟩,
      ⟨⟨true,28199⟩,⟨true,27521⟩⟩, ⟨⟨false,4415⟩,⟨false,4563⟩⟩, ⟨⟨true,357⟩,⟨true,259⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3707740618332⟩, 130292303806,
    ![⟨⟨false,1095788664199⟩,⟨false,1096795570080⟩⟩,
      ⟨⟨true,63161637715⟩,⟨true,62949649082⟩⟩, ⟨⟨false,6410991655⟩,⟨false,6438890789⟩⟩,
      ⟨⟨true,535871334⟩,⟨true,532179926⟩⟩, ⟨⟨false,57593977⟩,⟨false,58056158⟩⟩,
      ⟨⟨true,5331363⟩,⟨true,5271753⟩⟩, ⟨⟨false,588964⟩,⟨false,596387⟩⟩,
      ⟨⟨true,57404⟩,⟨true,56417⟩⟩, ⟨⟨false,6406⟩,⟨false,6581⟩⟩, ⟨⟨true,679⟩,⟨true,601⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099009098368⟩,⟨false,1100014386969⟩⟩,
      ⟨⟨true,63429832827⟩,⟨true,63216806887⟩⟩, ⟨⟨false,6439901578⟩,⟨false,6467954285⟩⟩,
      ⟨⟨true,538540208⟩,⟨true,534826851⟩⟩, ⟨⟨false,57889690⟩,⟨false,58354744⟩⟩,
      ⟨⟨true,5360090⟩,⟨true,5300096⟩⟩, ⟨⟨false,592197⟩,⟨false,599664⟩⟩,
      ⟨⟨true,57730⟩,⟨true,56735⟩⟩, ⟨⟨false,6444⟩,⟨false,6619⟩⟩, ⟨⟨true,682⟩,⟨true,604⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11187499641418⟩,⟨false,11213497648218⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z38D
