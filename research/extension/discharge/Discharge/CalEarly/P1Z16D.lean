import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z16D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929437666170⟩
def d1 : SN := ⟨false,210837228092⟩
def BA : BandData :=
    ⟨⟨true,3704988228567⟩, 129117954241,
    ![⟨⟨false,1096672336958⟩,⟨false,1097189681542⟩⟩,
      ⟨⟨true,33626700390⟩,⟨true,33448198494⟩⟩, ⟨⟨false,5141820223⟩,⟨false,5159379973⟩⟩,
      ⟨⟨true,270828633⟩,⟨true,268237980⟩⟩, ⟨⟨false,42493431⟩,⟨false,42765792⟩⟩,
      ⟨⟨true,2610242⟩,⟨true,2571172⟩⟩, ⟨⟨false,415122⟩,⟨false,419429⟩⟩,
      ⟨⟨true,27500⟩,⟨true,26836⟩⟩, ⟨⟨false,4365⟩,⟨false,4513⟩⟩, ⟨⟨true,349⟩,⟨true,251⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255434915⟩,⟨false,1099767880345⟩⟩,
      ⟨⟨true,33762112340⟩,⟨true,33582968391⟩⟩, ⟨⟨false,5163149800⟩,⟨false,5180784449⟩⟩,
      ⟨⟨true,272134298⟩,⟨true,269529822⟩⟩, ⟨⟨false,42701844⟩,⟨false,42975769⟩⟩,
      ⟨⟨true,2623979⟩,⟨true,2584671⟩⟩, ⟨⟨false,417334⟩,⟨false,421667⟩⟩,
      ⟨⟨true,27652⟩,⟨true,26983⟩⟩, ⟨⟨false,4392⟩,⟨false,4538⟩⟩, ⟨⟨true,350⟩,⟨true,252⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3704988228567⟩, 130257633080,
    ![⟨⟨false,1095810180914⟩,⟨false,1096804909393⟩⟩,
      ⟨⟨true,62665682767⟩,⟨true,62450493228⟩⟩, ⟨⟨false,6379997593⟩,⟨false,6408307704⟩⟩,
      ⟨⟨true,530909500⟩,⟨true,527168938⟩⟩, ⟨⟨false,57207456⟩,⟨false,57675233⟩⟩,
      ⟨⟨true,5277139⟩,⟨true,5216888⟩⟩, ⟨⟨false,584339⟩,⟨false,591828⟩⟩,
      ⟨⟨true,56782⟩,⟨true,55786⟩⟩, ⟨⟨false,6351⟩,⟨false,6527⟩⟩, ⟨⟨true,671⟩,⟨true,593⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099015384243⟩,⟨false,1100008095380⟩⟩,
      ⟨⟨true,62931359806⟩,⟨true,62715168101⟩⟩, ⟨⟨false,6408716322⟩,⟨false,6437177429⟩⟩,
      ⟨⟨true,533550920⟩,⟨true,529788610⟩⟩, ⟨⟨false,57500873⟩,⟨false,57971504⟩⟩,
      ⟨⟨true,5305552⟩,⟨true,5244917⟩⟩, ⟨⟨false,587540⟩,⟨false,595082⟩⟩,
      ⟨⟨true,57103⟩,⟨true,56099⟩⟩, ⟨⟨false,6386⟩,⟨false,6563⟩⟩, ⟨⟨true,674⟩,⟨true,596⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10831180931718⟩,⟨false,10856258433774⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z16D
