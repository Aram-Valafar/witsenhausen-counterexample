import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z4D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610877572921⟩
def d1 : SN := ⟨false,205486181532⟩
def BA : BandData :=
    ⟨⟨true,3609743267261⟩, 128656969392,
    ![⟨⟨false,1096706775904⟩,⟨false,1097594501470⟩⟩, ⟨⟨false,767127020⟩,⟨false,920489356⟩⟩,
      ⟨⟨false,4707164097⟩,⟨false,4718284466⟩⟩, ⟨⟨false,5731323⟩,⟨false,7649147⟩⟩,
      ⟨⟨false,37592920⟩,⟨false,37751549⟩⟩, ⟨⟨false,49997⟩,⟨false,77713⟩⟩,
      ⟨⟨false,361255⟩,⟨false,363798⟩⟩, ⟨⟨false,417⟩,⟨false,916⟩⟩,
      ⟨⟨false,3758⟩,⟨false,3889⟩⟩, ⟨⟨true,47⟩,⟨false,62⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099068334929⟩,⟨false,1099955099419⟩⟩, ⟨⟨false,770348041⟩,⟨false,923974406⟩⟩,
      ⟨⟨false,4726024309⟩,⟨false,4737187250⟩⟩, ⟨⟨false,5758167⟩,⟨false,7686329⟩⟩,
      ⟨⟨false,37774228⟩,⟨false,37933723⟩⟩, ⟨⟨false,50249⟩,⟨false,78135⟩⟩,
      ⟨⟨false,363162⟩,⟨false,365718⟩⟩, ⟨⟨false,418⟩,⟨false,922⟩⟩,
      ⟨⟨false,3778⟩,⟨false,3910⟩⟩, ⟨⟨true,46⟩,⟨false,61⟩⟩, ⟨⟨false,3⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3609743267261⟩, 129099542394,
    ![⟨⟨false,1096449072251⟩,⟨false,1097417465844⟩⟩,
      ⟨⟨true,33444235439⟩,⟨true,33315825954⟩⟩, ⟨⟨false,5138152118⟩,⟨false,5154536575⟩⟩,
      ⟨⟨true,269223021⟩,⟨true,267235662⟩⟩, ⟨⟨false,42459538⟩,⟨false,42702201⟩⟩,
      ⟨⟨true,2593635⟩,⟨true,2562293⟩⟩, ⟨⟨false,414814⟩,⟨false,418650⟩⟩,
      ⟨⟨true,27312⟩,⟨true,26751⟩⟩, ⟨⟨false,4364⟩,⟨false,4504⟩⟩, ⟨⟨true,348⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099028359850⟩,⟨false,1099995108206⟩⟩,
      ⟨⟨true,33578897158⟩,⟨true,33450038096⟩⟩, ⟨⟨false,5159459828⟩,⟨false,5175913979⟩⟩,
      ⟨⟨true,270520829⟩,⟨true,268522582⟩⟩, ⟨⟨false,42667750⟩,⟨false,42911826⟩⟩,
      ⟨⟨true,2607286⟩,⟨true,2575748⟩⟩, ⟨⟨false,417024⟩,⟨false,420882⟩⟩,
      ⟨⟨true,27464⟩,⟨true,26900⟩⟩, ⟨⟨false,4388⟩,⟨false,4529⟩⟩, ⟨⟨true,349⟩,⟨true,252⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2237564047825⟩,⟨false,2246028326093⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z4D
