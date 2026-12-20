import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z23D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610884236619⟩
def d1 : SN := ⟨false,205610616376⟩
def BA : BandData :=
    ⟨⟨true,3611962898367⟩, 128636512886,
    ![⟨⟨false,1096911495629⟩,⟨false,1097389722339⟩⟩, ⟨⟨true,776333780⟩,⟨true,692506758⟩⟩,
      ⟨⟨false,4709312248⟩,⟨false,4716001980⟩⟩, ⟨⟨true,6411105⟩,⟨true,5234672⟩⟩,
      ⟨⟨false,37616245⟩,⟨false,37726687⟩⟩, ⟨⟨true,64962⟩,⟨true,46192⟩⟩,
      ⟨⟨false,361535⟩,⟨false,363497⟩⟩, ⟨⟨true,774⟩,⟨true,387⟩⟩,
      ⟨⟨false,3762⟩,⟨false,3884⟩⟩, ⟨⟨true,61⟩,⟨false,47⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099273028022⟩,⟨false,1099750279319⟩⟩, ⟨⟨true,779280825⟩,⟨true,695396456⟩⟩,
      ⟨⟨false,4728176927⟩,⟨false,4734899530⟩⟩, ⟨⟨true,6442552⟩,⟨true,5258944⟩⟩,
      ⟨⟨false,37797631⟩,⟨false,37908776⟩⟩, ⟨⟨true,65313⟩,⟨true,46425⟩⟩,
      ⟨⟨false,363443⟩,⟨false,365416⟩⟩, ⟨⟨true,776⟩,⟨true,389⟩⟩,
      ⟨⟨false,3781⟩,⟨false,3907⟩⟩, ⟨⟨true,58⟩,⟨false,46⟩⟩, ⟨⟨false,3⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3611962898367⟩, 129103399886,
    ![⟨⟨false,1096653440323⟩,⟨false,1097172983305⟩⟩,
      ⟨⟨true,34857034552⟩,⟨true,34784020725⟩⟩, ⟨⟨false,5181201381⟩,⟨false,5191115574⟩⟩,
      ⟨⟨true,280822022⟩,⟨true,279546606⟩⟩, ⟨⟨false,42955233⟩,⟨false,43118735⟩⟩,
      ⟨⟨true,2705853⟩,⟨true,2683914⟩⟩, ⟨⟨false,420413⟩,⟨false,423230⟩⟩,
      ⟨⟨true,28492⟩,⟨true,28052⟩⟩, ⟨⟨false,4428⟩,⟨false,4554⟩⟩, ⟨⟨true,361⟩,⟨true,265⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099252287468⟩,⟨false,1099771029269⟩⟩,
      ⟨⟨true,34997640161⟩,⟨true,34924274419⟩⟩, ⟨⟨false,5202746191⟩,⟨false,5212713391⟩⟩,
      ⟨⟨true,282177137⟩,⟨true,280893457⟩⟩, ⟨⟨false,43166149⟩,⟨false,43330764⟩⟩,
      ⟨⟨true,2720106⟩,⟨true,2698011⟩⟩, ⟨⟨false,422655⟩,⟨false,425490⟩⟩,
      ⟨⟨true,28650⟩,⟨true,28209⟩⟩, ⟨⟨false,4454⟩,⟨false,4579⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2396372388646⟩,⟨false,2400981476468⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z23D
