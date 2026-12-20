import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z11D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929412556968⟩
def d1 : SN := ⟨false,210803573943⟩
def BA : BandData :=
    ⟨⟨true,3704398245208⟩, 129084249628,
    ![⟨⟨false,1096789258003⟩,⟨false,1097076423252⟩⟩,
      ⟨⟨true,33449774005⟩,⟨true,33353212701⟩⟩, ⟨⟨false,5141721729⟩,⟨false,5152117066⟩⟩,
      ⟨⟨true,269181677⟩,⟨true,267632113⟩⟩, ⟨⟨false,42499538⟩,⟨false,42675323⟩⟩,
      ⟨⟨true,2592366⟩,⟨true,2567025⟩⟩, ⟨⟨false,415302⟩,⟨false,418309⟩⟩,
      ⟨⟨true,27290⟩,⟨true,26812⟩⟩, ⟨⟨false,4370⟩,⟨false,4499⟩⟩, ⟨⟨true,346⟩,⟨true,251⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099369393625⟩,⟨false,1099653880329⟩⟩,
      ⟨⟨true,33584507463⟩,⟨true,33487532130⟩⟩, ⟨⟨false,5163041419⟩,⟨false,5173489177⟩⟩,
      ⟨⟨true,270479611⟩,⟨true,268920648⟩⟩, ⟨⟨false,42707919⟩,⟨false,42884854⟩⟩,
      ⟨⟨true,2606014⟩,⟨true,2580501⟩⟩, ⟨⟨false,417514⟩,⟨false,420539⟩⟩,
      ⟨⟨true,27441⟩,⟨true,26959⟩⟩, ⟨⟨false,4395⟩,⟨false,4524⟩⟩, ⟨⟨true,348⟩,⟨true,252⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3704398245208⟩, 130216932883,
    ![⟨⟨false,1095964681879⟩,⟨false,1096656859210⟩⟩,
      ⟨⟨true,62517622189⟩,⟨true,62382944790⟩⟩, ⟨⟨false,6378330474⟩,⟨false,6396723903⟩⟩,
      ⟨⟨true,529196961⟩,⟨true,526726308⟩⟩, ⟨⟨false,57199263⟩,⟨false,57518323⟩⟩,
      ⟨⟨true,5256173⟩,⟨true,5214297⟩⟩, ⟨⟨false,584412⟩,⟨false,589780⟩⟩,
      ⟨⟨true,56518⟩,⟨true,55779⟩⟩, ⟨⟨false,6354⟩,⟨false,6500⟩⟩, ⟨⟨true,667⟩,⟨true,593⟩⟩,
      ⟨⟨false,47⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099165195540⟩,⟨false,1099858169200⟩⟩,
      ⟨⟨true,62782639374⟩,⟨true,62647200005⟩⟩, ⟨⟨false,6407026773⟩,⟨false,6425533387⟩⟩,
      ⟨⟨true,531829665⟩,⟨true,529342900⟩⟩, ⟨⟨false,57492538⟩,⟨false,57813752⟩⟩,
      ⟨⟨true,5284469⟩,⟨true,5242306⟩⟩, ⟨⟨false,587615⟩,⟨false,593019⟩⟩,
      ⟨⟨true,56836⟩,⟨true,56093⟩⟩, ⟨⟨false,6391⟩,⟨false,6536⟩⟩, ⟨⟨true,671⟩,⟨true,597⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10761534318946⟩,⟨false,10775085301322⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z11D
