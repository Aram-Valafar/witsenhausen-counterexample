import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z15D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610902439087⟩
def d1 : SN := ⟨false,205574777980⟩
def BA : BandData :=
    ⟨⟨true,3611305478204⟩, 128652560571,
    ![⟨⟨false,1096706873121⟩,⟨false,1097594641852⟩⟩, ⟨⟨true,360613387⟩,⟨true,201957429⟩⟩,
      ⟨⟨false,4706799640⟩,⟨false,4718174233⟩⟩, ⟨⟨true,3223771⟩,⟨true,1236712⟩⟩,
      ⟨⟨false,37588629⟩,⟨false,37750529⟩⟩, ⟨⟨true,35613⟩,⟨true,6964⟩⟩,
      ⟨⟨false,361203⟩,⟨false,363790⟩⟩, ⟨⟨true,478⟩,⟨false,30⟩⟩,
      ⟨⟨false,3757⟩,⟨false,3890⟩⟩, ⟨⟨true,56⟩,⟨false,51⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099068377098⟩,⟨false,1099955057216⟩⟩, ⟨⟨true,361868517⟩,⟨true,202937716⟩⟩,
      ⟨⟨false,4725658077⟩,⟨false,4737076094⟩⟩, ⟨⟨true,3239752⟩,⟨true,1242073⟩⟩,
      ⟨⟨false,37769922⟩,⟨false,37932688⟩⟩, ⟨⟨true,35806⟩,⟨true,6991⟩⟩,
      ⟨⟨false,363111⟩,⟨false,365710⟩⟩, ⟨⟨true,481⟩,⟨false,34⟩⟩,
      ⟨⟨false,3779⟩,⟨false,3913⟩⟩, ⟨⟨true,56⟩,⟨false,51⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3611305478204⟩, 129117579197,
    ![⟨⟨false,1096431945076⟩,⟨false,1097406350662⟩⟩,
      ⟨⟨true,34471590067⟩,⟨true,34344456418⟩⟩, ⟨⟨false,5166501811⟩,⟨false,5182607912⟩⟩,
      ⟨⟨true,277742139⟩,⟨true,275767727⟩⟩, ⟨⟨false,42784003⟩,⟨false,43023901⟩⟩,
      ⟨⟨true,2676922⟩,⟨true,2645701⟩⟩, ⟨⟨false,418432⟩,⟨false,422242⟩⟩,
      ⟨⟨true,28198⟩,⟨true,27634⟩⟩, ⟨⟨false,4405⟩,⟨false,4544⟩⟩, ⟨⟨true,355⟩,⟨true,260⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099025153807⟩,⟨false,1099998317079⟩⟩,
      ⟨⟨true,34610548195⟩,⟨true,34482920106⟩⟩, ⟨⟨false,5187969982⟩,⟨false,5204148974⟩⟩,
      ⟨⟨true,279081887⟩,⟨true,277096285⟩⟩, ⟨⟨false,42994013⟩,⟨false,43235348⟩⟩,
      ⟨⟨true,2691018⟩,⟨true,2659597⟩⟩, ⟨⟨false,420663⟩,⟨false,424493⟩⟩,
      ⟨⟨true,28354⟩,⟨true,27785⟩⟩, ⟨⟨false,4430⟩,⟨false,4568⟩⟩, ⟨⟨true,359⟩,⟨true,261⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2348060507577⟩,⟨false,2356954192534⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z15D
