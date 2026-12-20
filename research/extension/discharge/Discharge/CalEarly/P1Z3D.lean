import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z3D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929387534883⟩
def d1 : SN := ⟨false,210775230377⟩
def BA : BandData :=
    ⟨⟨true,3703902599076⟩, 129082073186,
    ![⟨⟨false,1096790976426⟩,⟨false,1097077799678⟩⟩,
      ⟨⟨true,33335095256⟩,⟨true,33238754909⟩⟩, ⟨⟨false,5138651504⟩,⟨false,5149015052⟩⟩,
      ⟨⟨true,268231152⟩,⟨true,266685514⟩⟩, ⟨⟨false,42464478⟩,⟨false,42639743⟩⟩,
      ⟨⟨true,2583071⟩,⟨true,2557792⟩⟩, ⟨⟨false,414914⟩,⟨false,417913⟩⟩,
      ⟨⟨true,27192⟩,⟨true,26712⟩⟩, ⟨⟨false,4365⟩,⟨false,4495⟩⟩, ⟨⟨true,345⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099369565344⟩,⟨false,1099653708565⟩⟩,
      ⟨⟨true,33469352600⟩,⟨true,33372599568⟩⟩, ⟨⟨false,5159953592⟩,⟨false,5170369354⟩⟩,
      ⟨⟨true,269524439⟩,⟨true,267969407⟩⟩, ⟨⟨false,42672666⟩,⟨false,42849081⟩⟩,
      ⟨⟨true,2596670⟩,⟨true,2571220⟩⟩, ⟨⟨false,417121⟩,⟨false,420141⟩⟩,
      ⟨⟨true,27341⟩,⟨true,26861⟩⟩, ⟨⟨false,4389⟩,⟨false,4518⟩⟩, ⟨⟨true,347⟩,⟨true,251⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3703902599076⟩, 130210530744,
    ![⟨⟨false,1095968496999⟩,⟨false,1096658627439⟩⟩,
      ⟨⟨true,62426856603⟩,⟨true,62291979320⟩⟩, ⟨⟨false,6372750739⟩,⟨false,6391169824⟩⟩,
      ⟨⟨true,528291753⟩,⟨true,525818206⟩⟩, ⟨⟨false,57129864⟩,⟨false,57449222⟩⟩,
      ⟨⟨true,5246296⟩,⟨true,5204389⟩⟩, ⟨⟨false,583584⟩,⟨false,588955⟩⟩,
      ⟨⟨true,56404⟩,⟨true,55665⟩⟩, ⟨⟨false,6343⟩,⟨false,6490⟩⟩, ⟨⟨true,666⟩,⟨true,592⟩⟩,
      ⟨⟨false,47⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099166239342⟩,⟨false,1099857124741⟩⟩,
      ⟨⟨true,62691417195⟩,⟨true,62555781992⟩⟩, ⟨⟨false,6401412489⟩,⟨false,6419944402⟩⟩,
      ⟨⟨true,530919475⟩,⟨true,528429856⟩⟩, ⟨⟨false,57422724⟩,⟨false,57744232⟩⟩,
      ⟨⟨true,5274537⟩,⟨true,5232342⟩⟩, ⟨⟨false,586780⟩,⟨false,592190⟩⟩,
      ⟨⟨true,56722⟩,⟨true,55978⟩⟩, ⟨⟨false,6380⟩,⟨false,6526⟩⟩, ⟨⟨true,669⟩,⟨true,595⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10698522556544⟩,⟨false,10711980814635⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z3D
