import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z43D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929485479782⟩
def d1 : SN := ⟨false,211028440653⟩
def BA : BandData :=
    ⟨⟨true,3708370702437⟩, 129133778794,
    ![⟨⟨false,1096660001177⟩,⟨false,1097180759167⟩⟩,
      ⟨⟨true,34399337638⟩,⟨true,34217474197⟩⟩, ⟨⟨false,5162771556⟩,⟨false,5180798722⟩⟩,
      ⟨⟨true,277251731⟩,⟨true,274604743⟩⟩, ⟨⟨false,42732437⟩,⟨false,43012107⟩⟩,
      ⟨⟨true,2673188⟩,⟨true,2633273⟩⟩, ⟨⟨false,417777⟩,⟨false,422192⟩⟩,
      ⟨⟨true,28170⟩,⟨true,27490⟩⟩, ⟨⟨false,4396⟩,⟨false,4545⟩⟩, ⟨⟨true,356⟩,⟨true,259⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099253762327⟩,⟨false,1099769553715⟩⟩,
      ⟨⟨true,34537959877⟩,⟨true,34355443994⟩⟩, ⟨⟨false,5184221728⟩,⟨false,5202325898⟩⟩,
      ⟨⟨true,278588865⟩,⟨true,275927806⟩⟩, ⟨⟨false,42942187⟩,⟨false,43223457⟩⟩,
      ⟨⟨true,2687265⟩,⟨true,2647106⟩⟩, ⟨⟨false,420001⟩,⟨false,424442⟩⟩,
      ⟨⟨true,28326⟩,⟨true,27643⟩⟩, ⟨⟨false,4422⟩,⟨false,4570⟩⟩, ⟨⟨true,358⟩,⟨true,260⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3708370702437⟩, 130300982133,
    ![⟨⟨false,1095783487062⟩,⟨false,1096793698435⟩⟩,
      ⟨⟨true,63274714200⟩,⟨true,63062002114⟩⟩, ⟨⟨false,6417968211⟩,⟨false,6445972002⟩⟩,
      ⟨⟨true,537011857⟩,⟨true,533306484⟩⟩, ⟨⟨false,57680803⟩,⟨false,58144812⟩⟩,
      ⟨⟨true,5343901⟩,⟨true,5284062⟩⟩, ⟨⟨false,590002⟩,⟨false,597451⟩⟩,
      ⟨⟨true,57552⟩,⟨true,56558⟩⟩, ⟨⟨false,6419⟩,⟨false,6595⟩⟩, ⟨⟨true,680⟩,⟨true,603⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099007451026⟩,⟨false,1100016035820⟩⟩,
      ⟨⟨true,63543479651⟩,⟨true,63329726225⟩⟩, ⟨⟨false,6446921825⟩,⟨false,6475079808⟩⟩,
      ⟨⟨true,539687004⟩,⟨true,535959597⟩⟩, ⟨⟨false,57977036⟩,⟨false,58443932⟩⟩,
      ⟨⟨true,5372700⟩,⟨true,5312479⟩⟩, ⟨⟨false,593239⟩,⟨false,600736⟩⟩,
      ⟨⟨true,57876⟩,⟨true,56876⟩⟩, ⟨⟨false,6456⟩,⟨false,6632⟩⟩, ⟨⟨true,684⟩,⟨true,607⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11270234129480⟩,⟨false,11296457241356⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z43D
