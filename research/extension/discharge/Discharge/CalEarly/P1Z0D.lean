import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z0D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929377237473⟩
def d1 : SN := ⟨false,210764600794⟩
def BA : BandData :=
    ⟨⟨true,3703717010560⟩, 129081259068,
    ![⟨⟨false,1096791619690⟩,⟨false,1097078314344⟩⟩,
      ⟨⟨true,33292072811⟩,⟨true,33195815285⟩⟩, ⟨⟨false,5137502817⟩,⟨false,5147854468⟩⟩,
      ⟨⟨true,267874650⟩,⟨true,266330475⟩⟩, ⟨⟨false,42451363⟩,⟨false,42626433⟩⟩,
      ⟨⟨true,2579584⟩,⟨true,2554327⟩⟩, ⟨⟨false,414767⟩,⟨false,417764⟩⟩,
      ⟨⟨true,27155⟩,⟨true,26675⟩⟩, ⟨⟨false,4363⟩,⟨false,4493⟩⟩, ⟨⟨true,345⟩,⟨true,249⟩⟩,
      ⟨⟨false,12⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099369629951⟩,⟨false,1099653643942⟩⟩,
      ⟨⟨true,33426151581⟩,⟨true,33329481873⟩⟩, ⟨⟨false,5158798318⟩,⟨false,5169202100⟩⟩,
      ⟨⟨true,269166192⟩,⟨true,267612627⟩⟩, ⟨⟨false,42659481⟩,⟨false,42835695⟩⟩,
      ⟨⟨true,2593163⟩,⟨true,2567739⟩⟩, ⟨⟨false,416974⟩,⟨false,419991⟩⟩,
      ⟨⟨true,27305⟩,⟨true,26825⟩⟩, ⟨⟨false,4387⟩,⟨false,4517⟩⟩, ⟨⟨true,347⟩,⟨true,250⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3703717010560⟩, 130208135907,
    ![⟨⟨false,1095969926027⟩,⟨false,1096659290327⟩⟩,
      ⟨⟨true,62392796705⟩,⟨true,62257844275⟩⟩, ⟨⟨false,6370660205⟩,⟨false,6389088912⟩⟩,
      ⟨⟨true,527952303⟩,⟨true,525477675⟩⟩, ⟨⟨false,57103870⟩,⟨false,57423340⟩⟩,
      ⟨⟨true,5242593⟩,⟨true,5200676⟩⟩, ⟨⟨false,583272⟩,⟨false,588646⟩⟩,
      ⟨⟨true,56361⟩,⟨true,55623⟩⟩, ⟨⟨false,6340⟩,⟨false,6486⟩⟩, ⟨⟨true,665⟩,⟨true,591⟩⟩,
      ⟨⟨false,47⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099166630058⟩,⟨false,1099856733779⟩⟩,
      ⟨⟨true,62657186082⟩,⟨true,62521477247⟩⟩, ⟨⟨false,6399309012⟩,⟨false,6417850419⟩⟩,
      ⟨⟨true,530578160⟩,⟨true,528087470⟩⟩, ⟨⟨false,57396579⟩,⟨false,57718195⟩⟩,
      ⟨⟨true,5270814⟩,⟨true,5228603⟩⟩, ⟨⟨false,586468⟩,⟨false,591876⟩⟩,
      ⟨⟨true,56680⟩,⟨true,55935⟩⟩, ⟨⟨false,6377⟩,⟨false,6522⟩⟩, ⟨⟨true,669⟩,⟨true,595⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10674996238453⟩,⟨false,10688419902914⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z0D
