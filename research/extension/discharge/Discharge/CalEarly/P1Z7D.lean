import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z7D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929400489115⟩
def d1 : SN := ⟨false,210789402525⟩
def BA : BandData :=
    ⟨⟨true,3704150287004⟩, 129083160413,
    ![⟨⟨false,1096790117754⟩,⟨false,1097077112209⟩⟩,
      ⟨⟨true,33392443321⟩,⟨true,33295992517⟩⟩, ⟨⟨false,5140185328⟩,⟨false,5150564767⟩⟩,
      ⟨⟨true,268706446⟩,⟨true,267158847⟩⟩, ⟨⟨false,42481994⟩,⟨false,42657518⟩⟩,
      ⟨⟨true,2587718⟩,⟨true,2562407⟩⟩, ⟨⟨false,415106⟩,⟨false,418110⟩⟩,
      ⟨⟨true,27242⟩,⟨true,26761⟩⟩, ⟨⟨false,4367⟩,⟨false,4497⟩⟩, ⟨⟨true,346⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099369479369⟩,⟨false,1099653794563⟩⟩,
      ⟨⟨true,33526938734⟩,⟨true,33430074578⟩⟩, ⟨⟨false,5161496212⟩,⟨false,5171927963⟩⟩,
      ⟨⟨true,270002054⟩,⟨true,268445059⟩⟩, ⟨⟨false,42690277⟩,⟨false,42866949⟩⟩,
      ⟨⟨true,2601341⟩,⟨true,2575861⟩⟩, ⟨⟨false,417319⟩,⟨false,420339⟩⟩,
      ⟨⟨true,27391⟩,⟨true,26911⟩⟩, ⟨⟨false,4392⟩,⟨false,4523⟩⟩, ⟨⟨true,348⟩,⟨true,252⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3704150287004⟩, 130213728922,
    ![⟨⟨false,1095966590289⟩,⟨false,1096657743407⟩⟩,
      ⟨⟨true,62472250446⟩,⟨true,62337473207⟩⟩, ⟨⟨false,6375539704⟩,⟨false,6393945956⟩⟩,
      ⟨⟨true,528744354⟩,⟨true,526272254⟩⟩, ⟨⟨false,57164548⟩,⟨false,57483758⟩⟩,
      ⟨⟨true,5251232⟩,⟨true,5209342⟩⟩, ⟨⟨false,583997⟩,⟨false,589366⟩⟩,
      ⟨⟨true,56462⟩,⟨true,55721⟩⟩, ⟨⟨false,6349⟩,⟨false,6495⟩⟩, ⟨⟨true,666⟩,⟨true,593⟩⟩,
      ⟨⟨false,47⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099165717829⟩,⟨false,1099857646582⟩⟩,
      ⟨⟨true,62737039334⟩,⟨true,62601502148⟩⟩, ⟨⟨false,6404218721⟩,⟨false,6422737981⟩⟩,
      ⟨⟨true,531374567⟩,⟨true,528886374⟩⟩, ⟨⟨false,57457615⟩,⟨false,57778976⟩⟩,
      ⟨⟨true,5279502⟩,⟨true,5237321⟩⟩, ⟨⟨false,587196⟩,⟨false,592604⟩⟩,
      ⟨⟨true,56780⟩,⟨true,56035⟩⟩, ⟨⟨false,6385⟩,⟨false,6531⟩⟩, ⟨⟨true,671⟩,⟨true,597⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10729978354438⟩,⟨false,10743482886315⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z7D
