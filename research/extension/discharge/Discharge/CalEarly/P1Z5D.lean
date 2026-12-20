import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z5D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929394122802⟩
def d1 : SN := ⟨false,210782316542⟩
def BA : BandData :=
    ⟨⟨true,3704026409249⟩, 129082616551,
    ![⟨⟨false,1096790547247⟩,⟨false,1097077456141⟩⟩,
      ⟨⟨true,33363771461⟩,⟨true,33267375888⟩⟩, ⟨⟨false,5139418095⟩,⟨false,5149789589⟩⟩,
      ⟨⟨true,268468806⟩,⟨true,266922186⟩⟩, ⟨⟨false,42473231⟩,⟨false,42648626⟩⟩,
      ⟨⟨true,2585395⟩,⟨true,2560101⟩⟩, ⟨⟨false,415011⟩,⟨false,418010⟩⟩,
      ⟨⟨true,27218⟩,⟨true,26736⟩⟩, ⟨⟨false,4366⟩,⟨false,4496⟩⟩, ⟨⟨true,345⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099369522343⟩,⟨false,1099653751578⟩⟩,
      ⟨⟨true,33498147841⟩,⟨true,33401339254⟩⟩, ⟨⟨false,5160724579⟩,⟨false,5171148333⟩⟩,
      ⟨⟨true,269763255⟩,⟨true,268207240⟩⟩, ⟨⟨false,42681467⟩,⟨false,42858010⟩⟩,
      ⟨⟨true,2599003⟩,⟨true,2573540⟩⟩, ⟨⟨false,417221⟩,⟨false,420240⟩⟩,
      ⟨⟨true,27368⟩,⟨true,26885⟩⟩, ⟨⟨false,4391⟩,⟨false,4521⟩⟩, ⟨⟨true,348⟩,⟨true,252⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3704026409249⟩, 130212129108,
    ![⟨⟨false,1095967543792⟩,⟨false,1096658185501⟩⟩,
      ⟨⟨true,62449556292⟩,⟨true,62314729045⟩⟩, ⟨⟨false,6374144996⟩,⟨false,6392557663⟩⟩,
      ⟨⟨true,528518053⟩,⟨true,526045231⟩⟩, ⟨⟨false,57147203⟩,⟨false,57466485⟩⟩,
      ⟨⟨true,5248765⟩,⟨true,5206866⟩⟩, ⟨⟨false,583789⟩,⟨false,589161⟩⟩,
      ⟨⟨true,56433⟩,⟨true,55693⟩⟩, ⟨⟨false,6347⟩,⟨false,6492⟩⟩, ⟨⟨true,667⟩,⟨true,592⟩⟩,
      ⟨⟨false,47⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099165978620⟩,⟨false,1099857385626⟩⟩,
      ⟨⟨true,62714231032⟩,⟨true,62578644854⟩⟩, ⟨⟨false,6402815377⟩,⟨false,6421340962⟩⟩,
      ⟨⟨true,531147017⟩,⟨true,528658114⟩⟩, ⟨⟨false,57440167⟩,⟨false,57761602⟩⟩,
      ⟨⟨true,5277019⟩,⟨true,5234831⟩⟩, ⟨⟨false,586987⟩,⟨false,592396⟩⟩,
      ⟨⟨true,56751⟩,⟨true,56007⟩⟩, ⟨⟨false,6383⟩,⟨false,6529⟩⟩, ⟨⟨true,670⟩,⟨true,595⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10714237955309⟩,⟨false,10727719330194⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z5D
