import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z2D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610872159568⟩
def d1 : SN := ⟨false,205480049573⟩
def BA : BandData :=
    ⟨⟨true,3609638492423⟩, 128636860942,
    ![⟨⟨false,1096911492494⟩,⟨false,1097389608782⟩⟩, ⟨⟨false,882023072⟩,⟨false,961821167⟩⟩,
      ⟨⟨false,4709539963⟩,⟨false,4716007221⟩⟩, ⟨⟨false,6747346⟩,⟨false,7871699⟩⟩,
      ⟨⟨false,37619013⟩,⟨false,37726532⟩⟩, ⟨⟨false,60731⟩,⟨false,78803⟩⟩,
      ⟨⟨false,361571⟩,⟨false,363492⟩⟩, ⟨⟨false,540⟩,⟨false,917⟩⟩,
      ⟨⟨false,3762⟩,⟨false,3885⟩⟩, ⟨⟨true,44⟩,⟨false,62⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099273027657⟩,⟨false,1099750279683⟩⟩, ⟨⟨false,885662185⟩,⟨false,965508992⟩⟩,
      ⟨⟨false,4728405370⟩,⟨false,4734905368⟩⟩, ⟨⟨false,6778837⟩,⟨false,7910156⟩⟩,
      ⟨⟨false,37800410⟩,⟨false,37908623⟩⟩, ⟨⟨false,61035⟩,⟨false,79229⟩⟩,
      ⟨⟨false,363479⟩,⟨false,365414⟩⟩, ⟨⟨false,545⟩,⟨false,920⟩⟩,
      ⟨⟨false,3783⟩,⟨false,3906⟩⟩, ⟨⟨true,46⟩,⟨false,60⟩⟩, ⟨⟨false,3⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3609638492423⟩, 129074965217,
    ![⟨⟨false,1096677797940⟩,⟨false,1097190475811⟩⟩,
      ⟨⟨true,33344338310⟩,⟨true,33272490934⟩⟩, ⟨⟨false,5139482975⟩,⟨false,5149339817⟩⟩,
      ⟨⟨true,268262694⟩,⟨true,267009648⟩⟩, ⟨⟨false,42477900⟩,⟨false,42639533⟩⟩,
      ⟨⟨true,2582944⟩,⟨true,2561390⟩⟩, ⟨⟨false,415096⟩,⟨false,417878⟩⟩,
      ⟨⟨true,27186⟩,⟨true,26757⟩⟩, ⟨⟨false,4367⟩,⟨false,4495⟩⟩, ⟨⟨true,345⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255861613⟩,⟨false,1099767453449⟩⟩,
      ⟨⟨true,33478636709⟩,⟨true,33406472590⟩⟩, ⟨⟨false,5160789551⟩,⟨false,5170696234⟩⟩,
      ⟨⟨true,269556123⟩,⟨true,268295139⟩⟩, ⟨⟨false,42686159⟩,⟨false,42848870⟩⟩,
      ⟨⟨true,2596538⟩,⟨true,2574837⟩⟩, ⟨⟨false,417305⟩,⟨false,420105⟩⟩,
      ⟨⟨true,27336⟩,⟨true,26904⟩⟩, ⟨⟨false,4392⟩,⟨false,4518⟩⟩, ⟨⟨true,347⟩,⟨true,252⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2232166896025⟩,⟨false,2236447946574⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z2D
