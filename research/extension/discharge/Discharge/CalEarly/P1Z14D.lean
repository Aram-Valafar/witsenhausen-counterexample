import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z14D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929427703128⟩
def d1 : SN := ⟨false,210823058439⟩
def BA : BandData :=
    ⟨⟨true,3704739628863⟩, 129116826855,
    ![⟨⟨false,1096673222909⟩,⟨false,1097190350417⟩⟩,
      ⟨⟨true,33569374059⟩,⟨true,33391056799⟩⟩, ⟨⟨false,5140283138⟩,⟨false,5157816109⟩⟩,
      ⟨⟨true,270352895⟩,⟨true,267765493⟩⟩, ⟨⟨false,42475898⟩,⟨false,42747833⟩⟩,
      ⟨⟨true,2605586⟩,⟨true,2566563⟩⟩, ⟨⟨false,414928⟩,⟨false,419229⟩⟩,
      ⟨⟨true,27449⟩,⟨true,26787⟩⟩, ⟨⟨false,4363⟩,⟨false,4511⟩⟩, ⟨⟨true,349⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255541366⟩,⟨false,1099767773845⟩⟩,
      ⟨⟨true,33704547920⟩,⟨true,33525589516⟩⟩, ⟨⟨false,5161603897⟩,⟨false,5179211610⟩⟩,
      ⟨⟨true,271656233⟩,⟨true,269055017⟩⟩, ⟨⟨false,42684211⟩,⟨false,42957704⟩⟩,
      ⟨⟨true,2619301⟩,⟨true,2580042⟩⟩, ⟨⟨false,417138⟩,⟨false,421464⟩⟩,
      ⟨⟨true,27603⟩,⟨true,26935⟩⟩, ⟨⟨false,4388⟩,⟨false,4535⟩⟩, ⟨⟨true,350⟩,⟨true,251⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3704739628863⟩, 130254526003,
    ![⟨⟨false,1095812126230⟩,⟨false,1096805760724⟩⟩,
      ⟨⟨true,62620466684⟩,⟨true,62404971510⟩⟩, ⟨⟨false,6377189372⟩,⟨false,6405538670⟩⟩,
      ⟨⟨true,530458504⟩,⟨true,526713260⟩⟩, ⟨⟨false,57172476⟩,⟨false,57640788⟩⟩,
      ⟨⟨true,5272219⟩,⟨true,5211906⟩⟩, ⟨⟨false,583920⟩,⟨false,591419⟩⟩,
      ⟨⟨true,56727⟩,⟨true,55727⟩⟩, ⟨⟨false,6346⟩,⟨false,6522⟩⟩, ⟨⟨true,670⟩,⟨true,592⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099015948563⟩,⟨false,1100007530550⟩⟩,
      ⟨⟨true,62885914823⟩,⟨true,62669420699⟩⟩, ⟨⟨false,6405890811⟩,⟨false,6434390864⟩⟩,
      ⟨⟨true,533097433⟩,⟨true,529330455⟩⟩, ⟨⟨false,57465687⟩,⟨false,57936856⟩⟩,
      ⟨⟨true,5300604⟩,⟨true,5239908⟩⟩, ⟨⟨false,587121⟩,⟨false,594667⟩⟩,
      ⟨⟨true,57046⟩,⟨true,56041⟩⟩, ⟨⟨false,6383⟩,⟨false,6559⟩⟩, ⟨⟨true,674⟩,⟨true,596⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10799403081942⟩,⟨false,10824398850491⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z14D
