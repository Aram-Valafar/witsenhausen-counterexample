import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z37D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929488798304⟩
def d1 : SN := ⟨false,210985962016⟩
def BA : BandData :=
    ⟨⟨true,3707614803061⟩, 129129914043,
    ![⟨⟨false,1096662887698⟩,⟨false,1097182646692⟩⟩,
      ⟨⟨true,34227567873⟩,⟨true,34047123427⟩⟩, ⟨⟨false,5158113749⟩,⟨false,5175956521⟩⟩,
      ⟨⟨true,275820361⟩,⟨true,273195369⟩⟩, ⟨⟨false,42679370⟩,⟨false,42956298⟩⟩,
      ⟨⟨true,2659133⟩,⟨true,2619539⟩⟩, ⟨⟨false,417189⟩,⟨false,421563⟩⟩,
      ⟨⟨true,28020⟩,⟨true,27345⟩⟩, ⟨⟨false,4390⟩,⟨false,4536⟩⟩, ⟨⟨true,353⟩,⟨true,257⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254237957⟩,⟨false,1099769077862⟩⟩,
      ⟨⟨true,34365477976⟩,⟨true,34184381890⟩⟩, ⟨⟨false,5179536882⟩,⟨false,5197456186⟩⟩,
      ⟨⟨true,277150490⟩,⟨true,274511506⟩⟩, ⟨⟨false,42888823⟩,⟨false,43167339⟩⟩,
      ⟨⟨true,2673135⟩,⟨true,2633297⟩⟩, ⟨⟨false,419409⟩,⟨false,423813⟩⟩,
      ⟨⟨true,28175⟩,⟨true,27497⟩⟩, ⟨⟨false,4414⟩,⟨false,4562⟩⟩, ⟨⟨true,357⟩,⟨true,259⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3707614803061⟩, 130290608760,
    ![⟨⟨false,1095789658947⟩,⟨false,1096795957472⟩⟩,
      ⟨⟨true,63139116997⟩,⟨true,62927124724⟩⟩, ⟨⟨false,6409592609⟩,⟨false,6437491113⟩⟩,
      ⟨⟨true,535645169⟩,⟨true,531953974⟩⟩, ⟨⟨false,57576556⟩,⟨false,58038689⟩⟩,
      ⟨⟨true,5328884⟩,⟨true,5269281⟩⟩, ⟨⟨false,588756⟩,⟨false,596178⟩⟩,
      ⟨⟨true,57377⟩,⟨true,56388⟩⟩, ⟨⟨false,6404⟩,⟨false,6579⟩⟩, ⟨⟨true,678⟩,⟨true,601⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099009416558⟩,⟨false,1100014068488⟩⟩,
      ⟨⟨true,63407197736⟩,⟨true,63194169370⟩⟩, ⟨⟨false,6438493805⟩,⟨false,6466545757⟩⟩,
      ⟨⟨true,538312792⟩,⟨true,534599664⟩⟩, ⟨⟨false,57872165⟩,⟨false,58337170⟩⟩,
      ⟨⟨true,5357597⟩,⟨true,5297612⟩⟩, ⟨⟨false,591985⟩,⟨false,599454⟩⟩,
      ⟨⟨true,57703⟩,⟨true,56705⟩⟩, ⟨⟨false,6441⟩,⟨false,6617⟩⟩, ⟨⟨true,681⟩,⟨true,604⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11171031031586⟩,⟨false,11196985342653⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z37D
