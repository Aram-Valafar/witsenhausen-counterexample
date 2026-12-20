import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z0D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526495197837⟩
def d1 : SN := ⟨false,220891382319⟩
def BA : BandData :=
    ⟨⟨true,3883364405604⟩, 130231360931,
    ![⟨⟨false,1096079956226⟩,⟨false,1096546975987⟩⟩,
      ⟨⟨true,62419793240⟩,⟨true,62255403426⟩⟩, ⟨⟨false,6372079306⟩,⟨false,6391914595⟩⟩,
      ⟨⟨true,528392688⟩,⟨true,525738024⟩⟩, ⟨⟨false,57159370⟩,⟨false,57470648⟩⟩,
      ⟨⟨true,5248636⟩,⟨true,5208930⟩⟩, ⟨⟨false,584592⟩,⟨false,589317⟩⟩,
      ⟨⟨true,56468⟩,⟨true,55774⟩⟩, ⟨⟨false,6338⟩,⟨false,6532⟩⟩, ⟨⟨true,699⟩,⟨true,561⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280863939⟩,⟨false,1099742440056⟩⟩,
      ⟨⟨true,62684293417⟩,⟨true,62519277578⟩⟩, ⟨⟨false,6400765055⟩,⟨false,6420690767⟩⟩,
      ⟨⟨true,531020828⟩,⟨true,528352710⟩⟩, ⟨⟨false,57452814⟩,⟨false,57765763⟩⟩,
      ⟨⟨true,5276887⟩,⟨true,5236956⟩⟩, ⟨⟨false,587801⟩,⟨false,592551⟩⟩,
      ⟨⟨true,56786⟩,⟨true,56089⟩⟩, ⟨⟨false,6376⟩,⟨false,6568⟩⟩, ⟨⟨true,702⟩,⟨true,565⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3883364405604⟩, 133107881802,
    ![⟨⟨false,1095000956841⟩,⟨false,1095805430147⟩⟩,
      ⟨⟨true,84739864682⟩,⟨true,84539854930⟩⟩, ⟨⟨false,8182316557⟩,⟨false,8210873619⟩⟩,
      ⟨⟨true,791041961⟩,⟨true,787200135⟩⟩, ⟨⟨false,81495572⟩,⟨false,81988623⟩⟩,
      ⟨⟨true,8411170⟩,⟨true,8348426⟩⟩, ⟨⟨false,894216⟩,⟨false,902093⟩⟩,
      ⟨⟨true,95578⟩,⟨true,94540⟩⟩, ⟨⟨false,10315⟩,⟨false,10500⟩⟩,
      ⟨⟨true,1164⟩,⟨true,1081⟩⟩, ⟨⟨false,97⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099112114344⟩,⟨false,1099911286426⟩⟩,
      ⟨⟨true,85135920440⟩,⟨true,84935017664⟩⟩, ⟨⟨false,8223227384⟩,⟨false,8251929657⟩⟩,
      ⟨⟨true,795254256⟩,⟨true,791391422⟩⟩, ⟨⟨false,81944537⟩,⟨false,82440415⟩⟩,
      ⟨⟨true,8459026⟩,⟨true,8395911⟩⟩, ⟨⟨false,899409⟩,⟨false,907334⟩⟩,
      ⟨⟨true,96145⟩,⟨true,95100⟩⟩, ⟨⟨false,10377⟩,⟨false,10564⟩⟩,
      ⟨⟨true,1170⟩,⟨true,1088⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64140665433711⟩,⟨false,64253737354385⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z0D
