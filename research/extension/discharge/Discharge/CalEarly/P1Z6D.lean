import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z6D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929397333659⟩
def d1 : SN := ⟨false,210785859556⟩
def BA : BandData :=
    ⟨⟨true,3704088339679⟩, 129082888418,
    ![⟨⟨false,1096790332544⟩,⟨false,1097077284209⟩⟩,
      ⟨⟨true,33378107931⟩,⟨true,33281684751⟩⟩, ⟨⟨false,5139801634⟩,⟨false,5150177098⟩⟩,
      ⟨⟨true,268587626⟩,⟨true,267040516⟩⟩, ⟨⟨false,42477610⟩,⟨false,42653070⟩⟩,
      ⟨⟨true,2586556⟩,⟨true,2561253⟩⟩, ⟨⟨false,415058⟩,⟨false,418063⟩⟩,
      ⟨⟨true,27231⟩,⟨true,26750⟩⟩, ⟨⟨false,4367⟩,⟨false,4496⟩⟩, ⟨⟨true,346⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099369500847⟩,⟨false,1099653773079⟩⟩,
      ⟨⟨true,33512543832⟩,⟨true,33415707464⟩⟩, ⟨⟨false,5161110314⟩,⟨false,5171538066⟩⟩,
      ⟨⟨true,269882659⟩,⟨true,268326151⟩⟩, ⟨⟨false,42685874⟩,⟨false,42862481⟩⟩,
      ⟨⟨true,2600172⟩,⟨true,2574700⟩⟩, ⟨⟨false,417268⟩,⟨false,420288⟩⟩,
      ⟨⟨true,27378⟩,⟨true,26897⟩⟩, ⟨⟨false,4391⟩,⟨false,4522⟩⟩, ⟨⟨true,348⟩,⟨true,252⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3704088339679⟩, 130212928832,
    ![⟨⟨false,1095967067047⟩,⟨false,1096657964467⟩⟩,
      ⟨⟨true,62460904064⟩,⟨true,62326101821⟩⟩, ⟨⟨false,6374842296⟩,⟨false,6393251755⟩⟩,
      ⟨⟨true,528631202⟩,⟨true,526158741⟩⟩, ⟨⟨false,57155874⟩,⟨false,57475119⟩⟩,
      ⟨⟨true,5249997⟩,⟨true,5208104⟩⟩, ⟨⟨false,583892⟩,⟨false,589264⟩⟩,
      ⟨⟨true,56447⟩,⟨true,55706⟩⟩, ⟨⟨false,6348⟩,⟨false,6494⟩⟩, ⟨⟨true,667⟩,⟨true,592⟩⟩,
      ⟨⟨false,47⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099165848242⟩,⟨false,1099857516087⟩⟩,
      ⟨⟨true,62725635874⟩,⟨true,62590074195⟩⟩, ⟨⟨false,6403516993⟩,⟨false,6422039417⟩⟩,
      ⟨⟨true,531260792⟩,⟨true,528772245⟩⟩, ⟨⟨false,57448890⟩,⟨false,57770289⟩⟩,
      ⟨⟨true,5278260⟩,⟨true,5236077⟩⟩, ⟨⟨false,587092⟩,⟨false,592499⟩⟩,
      ⟨⟨true,56765⟩,⟨true,56021⟩⟩, ⟨⟨false,6384⟩,⟨false,6531⟩⟩, ⟨⟨true,670⟩,⟨true,596⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10722105025656⟩,⟨false,10735597974678⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z6D
