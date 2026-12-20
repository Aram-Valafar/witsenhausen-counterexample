import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z26D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610878435298⟩
def d1 : SN := ⟨false,205618042030⟩
def BA : BandData :=
    ⟨⟨true,3612100934639⟩, 128637823395,
    ![⟨⟨false,1096911463068⟩,⟨false,1097389699825⟩⟩, ⟨⟨true,870211917⟩,⟨true,786131989⟩⟩,
      ⟨⟨false,4709357821⟩,⟨false,4716066381⟩⟩, ⟨⟨true,7156021⟩,⟨true,5976405⟩⟩,
      ⟨⟨false,37616736⟩,⟨false,37727433⟩⟩, ⟨⟨true,72076⟩,⟨true,53268⟩⟩,
      ⟨⟨false,361541⟩,⟨false,363506⟩⟩, ⟨⟨true,849⟩,⟨true,463⟩⟩,
      ⟨⟨false,3761⟩,⟨false,3885⟩⟩, ⟨⟨true,61⟩,⟨false,46⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099273027633⟩,⟨false,1099750279708⟩⟩, ⟨⟨true,873531791⟩,⟨true,789393964⟩⟩,
      ⟨⟨false,4728222892⟩,⟨false,4734964173⟩⟩, ⟨⟨true,7191030⟩,⟨true,6004228⟩⟩,
      ⟨⟨false,37798122⟩,⟨false,37909523⟩⟩, ⟨⟨true,72468⟩,⟨true,53534⟩⟩,
      ⟨⟨false,363449⟩,⟨false,365425⟩⟩, ⟨⟨true,852⟩,⟨true,464⟩⟩,
      ⟨⟨false,3783⟩,⟨false,3906⟩⟩, ⟨⟨true,60⟩,⟨false,46⟩⟩, ⟨⟨false,3⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3612100934639⟩, 129105181686,
    ![⟨⟨false,1096651975540⟩,⟨false,1097172024422⟩⟩,
      ⟨⟨true,34942416909⟩,⟨true,34869073544⟩⟩, ⟨⟨false,5183600682⟩,⟨false,5193549914⟩⟩,
      ⟨⟨true,281533541⟩,⟨true,280253136⟩⟩, ⟨⟨false,42982680⟩,⟨false,43146735⟩⟩,
      ⟨⟨true,2712835⟩,⟨true,2690823⟩⟩, ⟨⟨false,420720⟩,⟨false,423543⟩⟩,
      ⟨⟨true,28566⟩,⟨true,28126⟩⟩, ⟨⟨false,4433⟩,⟨false,4559⟩⟩, ⟨⟨true,361⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099252035216⟩,⟨false,1099771281640⟩⟩,
      ⟨⟨true,35083378616⟩,⟨true,35009681900⟩⟩, ⟨⟨false,5205159298⟩,⟨false,5215161723⟩⟩,
      ⟨⟨true,282892152⟩,⟨true,281603455⟩⟩, ⟨⟨false,43193749⟩,⟨false,43358917⟩⟩,
      ⟨⟨true,2727122⟩,⟨true,2704957⟩⟩, ⟨⟨false,422962⟩,⟨false,425804⟩⟩,
      ⟨⟨true,28724⟩,⟨true,28281⟩⟩, ⟨⟨false,4457⟩,⟨false,4584⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2406031857390⟩,⟨false,2410660680839⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z26D
