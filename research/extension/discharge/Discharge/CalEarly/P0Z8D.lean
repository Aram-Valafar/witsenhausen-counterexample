import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z8D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610893109318⟩
def d1 : SN := ⟨false,205508278904⟩
def BA : BandData :=
    ⟨⟨true,3610124451424⟩, 128696779597,
    ![⟨⟨false,1096297509834⟩,⟨false,1098004386272⟩⟩, ⟨⟨false,411255755⟩,⟨false,713932790⟩⟩,
      ⟨⟨false,4702329694⟩,⟨false,4722841334⟩⟩, ⟨⟨false,2693867⟩,⟨false,6227664⟩⟩,
      ⟨⟨false,37539793⟩,⟨false,37801684⟩⟩, ⟨⟨false,18880⟩,⟨false,66278⟩⟩,
      ⟨⟨false,360612⟩,⟨false,364408⟩⟩, ⟨⟨false,71⟩,⟨false,820⟩⟩,
      ⟨⟨false,3751⟩,⟨false,3898⟩⟩, ⟨⟨true,51⟩,⟨false,61⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1098659116314⟩,⟨false,1100364800750⟩⟩, ⟨⟨false,413141718⟩,⟨false,716517813⟩⟩,
      ⟨⟨false,4721179139⟩,⟨false,4741753244⟩⟩, ⟨⟨false,2706609⟩,⟨false,6257612⟩⟩,
      ⟨⟨false,37720921⟩,⟨false,37984017⟩⟩, ⟨⟨false,18972⟩,⟨false,66632⟩⟩,
      ⟨⟨false,362516⟩,⟨false,366334⟩⟩, ⟨⟨false,72⟩,⟨false,824⟩⟩,
      ⟨⟨false,3772⟩,⟨false,3919⟩⟩, ⟨⟨true,51⟩,⟨false,61⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3610124451424⟩, 129149640210,
    ![⟨⟨false,1095989534293⟩,⟨false,1097870754228⟩⟩,
      ⟨⟨true,33757406065⟩,⟨true,33517850401⟩⟩, ⟨⟨false,5138765326⟩,⟨false,5167909795⟩⟩,
      ⟨⟨true,272078773⟩,⟨true,268649318⟩⟩, ⟨⟨false,42460528⟩,⟨false,42861518⟩⟩,
      ⟨⟨true,2624117⟩,⟨true,2573549⟩⟩, ⟨⟨false,414680⟩,⟨false,420576⟩⟩,
      ⟨⟨true,27663⟩,⟨true,26842⟩⟩, ⟨⟨false,4360⟩,⟨false,4526⟩⟩, ⟨⟨true,350⟩,⟨true,251⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,45⟩⟩],
    ![⟨⟨false,1098572671729⟩,⟨false,1100451386354⟩⟩,
      ⟨⟨true,33893278731⟩,⟨true,33652988340⟩⟩, ⟨⟨false,5160092688⟩,⟨false,5189347565⟩⟩,
      ⟨⟨true,273390010⟩,⟨true,269943702⟩⟩, ⟨⟨false,42668848⟩,⟨false,43071934⟩⟩,
      ⟨⟨true,2637929⟩,⟨true,2587068⟩⟩, ⟨⟨false,416893⟩,⟨false,422819⟩⟩,
      ⟨⟨true,27817⟩,⟨true,26989⟩⟩, ⟨⟨false,4384⟩,⟨false,4553⟩⟩, ⟨⟨true,353⟩,⟨true,253⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,45⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2260467944807⟩,⟨false,2277475786214⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z8D
