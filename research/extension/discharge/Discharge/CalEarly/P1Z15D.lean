import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z15D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929432795416⟩
def d1 : SN := ⟨false,210830143360⟩
def BA : BandData :=
    ⟨⟨true,3704863894967⟩, 129117390285,
    ![⟨⟨false,1096672780085⟩,⟨false,1097190016163⟩⟩,
      ⟨⟨true,33598039399⟩,⟨true,33419629847⟩⟩, ⟨⟨false,5141051359⟩,⟨false,5158597718⟩⟩,
      ⟨⟨true,270590772⟩,⟨true,268001745⟩⟩, ⟨⟨false,42484665⟩,⟨false,42756808⟩⟩,
      ⟨⟨true,2607913⟩,⟨true,2568865⟩⟩, ⟨⟨false,415025⟩,⟨false,419331⟩⟩,
      ⟨⟨true,27474⟩,⟨true,26811⟩⟩, ⟨⟨false,4365⟩,⟨false,4513⟩⟩, ⟨⟨true,349⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255488135⟩,⟨false,1099767827101⟩⟩,
      ⟨⟨true,33733332305⟩,⟨true,33554281158⟩⟩, ⟨⟨false,5162376528⟩,⟨false,5179997706⟩⟩,
      ⟨⟨true,271895272⟩,⟨true,269292429⟩⟩, ⟨⟨false,42693024⟩,⟨false,42966731⟩⟩,
      ⟨⟨true,2621640⟩,⟨true,2582357⟩⟩, ⟨⟨false,417237⟩,⟨false,421565⟩⟩,
      ⟨⟨true,27625⟩,⟨true,26958⟩⟩, ⟨⟨false,4390⟩,⟨false,4537⟩⟩, ⟨⟨true,350⟩,⟨true,252⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3704863894967⟩, 130256078782,
    ![⟨⟨false,1095811153771⟩,⟨false,1096805335075⟩⟩,
      ⟨⟨true,62643077456⟩,⟨true,62427735187⟩⟩, ⟨⟨false,6378593260⟩,⟨false,6406922960⟩⟩,
      ⟨⟨true,530684001⟩,⟨true,526941099⟩⟩, ⟨⟨false,57189961⟩,⟨false,57658006⟩⟩,
      ⟨⟨true,5274677⟩,⟨true,5214397⟩⟩, ⟨⟨false,584129⟩,⟨false,591624⟩⟩,
      ⟨⟨true,56755⟩,⟨true,55756⟩⟩, ⟨⟨false,6349⟩,⟨false,6525⟩⟩, ⟨⟨true,671⟩,⟨true,592⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099015666482⟩,⟨false,1100007812887⟩⟩,
      ⟨⟨true,62908640049⟩,⟨true,62692297221⟩⟩, ⟨⟨false,6407303343⟩,⟨false,6435783917⟩⟩,
      ⟨⟨true,533324174⟩,⟨true,529559532⟩⟩, ⟨⟨false,57483276⟩,⟨false,57954176⟩⟩,
      ⟨⟨true,5303077⟩,⟨true,5242412⟩⟩, ⟨⟨false,587330⟩,⟨false,594875⟩⟩,
      ⟨⟨true,57074⟩,⟨true,56072⟩⟩, ⟨⟨false,6385⟩,⟨false,6562⟩⟩, ⟨⟨true,674⟩,⟨true,596⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10815279369628⟩,⟨false,10840315968147⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z15D
