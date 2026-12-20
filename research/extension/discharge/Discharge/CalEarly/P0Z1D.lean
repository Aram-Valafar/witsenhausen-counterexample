import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z1D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610869860795⟩
def d1 : SN := ⟨false,205477597548⟩
def BA : BandData :=
    ⟨⟨true,3609596717624⟩, 128637220344,
    ![⟨⟨false,1096911482268⟩,⟨false,1097389596959⟩⟩, ⟨⟨false,913307611⟩,⟨false,993036286⟩⟩,
      ⟨⟨false,4709563270⟩,⟨false,4716027893⟩⟩, ⟨⟨false,6995578⟩,⟨false,8119008⟩⟩,
      ⟨⟨false,37619277⟩,⟨false,37726762⟩⟩, ⟨⟨false,63101⟩,⟨false,81162⟩⟩,
      ⟨⟨false,361574⟩,⟨false,363493⟩⟩, ⟨⟨false,564⟩,⟨false,939⟩⟩,
      ⟨⟨false,3761⟩,⟨false,3885⟩⟩, ⟨⟨true,44⟩,⟨false,62⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099273027769⟩,⟨false,1099750279572⟩⟩, ⟨⟨false,917070976⟩,⟨false,996848222⟩⟩,
      ⟨⟨false,4728428799⟩,⟨false,4734926171⟩⟩, ⟨⟨false,7028254⟩,⟨false,8158650⟩⟩,
      ⟨⟨false,37800675⟩,⟨false,37908855⟩⟩, ⟨⟨false,63420⟩,⟨false,81600⟩⟩,
      ⟨⟨false,363480⟩,⟨false,365417⟩⟩, ⟨⟨false,570⟩,⟨false,946⟩⟩,
      ⟨⟨false,3783⟩,⟨false,3906⟩⟩, ⟨⟨true,44⟩,⟨false,61⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3609596717624⟩, 129074477133,
    ![⟨⟨false,1096678233632⟩,⟨false,1097190812720⟩⟩,
      ⟨⟨true,33315712636⟩,⟨true,33243817269⟩⟩, ⟨⟨false,5138708909⟩,⟨false,5148573086⟩⟩,
      ⟨⟨true,268025804⟩,⟨true,266772204⟩⟩, ⟨⟨false,42469043⟩,⟨false,42630759⟩⟩,
      ⟨⟨true,2580629⟩,⟨true,2559070⟩⟩, ⟨⟨false,414996⟩,⟨false,417780⟩⟩,
      ⟨⟨true,27162⟩,⟨true,26733⟩⟩, ⟨⟨false,4366⟩,⟨false,4493⟩⟩, ⟨⟨true,345⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255915130⟩,⟨false,1099767399906⟩⟩,
      ⟨⟨true,33449891758⟩,⟨true,33377680454⟩⟩, ⟨⟨false,5160011093⟩,⟨false,5169925061⟩⟩,
      ⟨⟨true,269318074⟩,⟨true,268056534⟩⟩, ⟨⟨false,42677250⟩,⟨false,42840044⟩⟩,
      ⟨⟨true,2594213⟩,⟨true,2572509⟩⟩, ⟨⟨false,417205⟩,⟨false,420006⟩⟩,
      ⟨⟨true,27313⟩,⟨true,26879⟩⟩, ⟨⟨false,4391⟩,⟨false,4518⟩⟩, ⟨⟨true,347⟩,⟨true,251⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2229182735947⟩,⟨false,2233457933733⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z1D
