import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z100D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553520254759⟩
def d1 : SN := ⟨false,233702215271⟩
def BA : BandData :=
    ⟨⟨true,4142179988111⟩, 133299562724,
    ![⟨⟨false,1095071699086⟩,⟨false,1095630298342⟩⟩,
      ⟨⟨true,85697634551⟩,⟨true,85531261949⟩⟩, ⟨⟨false,8288647485⟩,⟨false,8312246256⟩⟩,
      ⟨⟨true,804802097⟩,⟨true,801627148⟩⟩, ⟨⟨false,83073858⟩,⟨false,83476393⟩⟩,
      ⟨⟨true,8594541⟩,⟨true,8543665⟩⟩, ⟨⟨false,915956⟩,⟨false,922325⟩⟩,
      ⟨⟨true,98043⟩,⟨true,97147⟩⟩, ⟨⟨false,10587⟩,⟨false,10808⟩⟩,
      ⟨⟨true,1227⟩,⟨true,1083⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩],
    ![⟨⟨false,1099235642883⟩,⟨false,1099787681960⟩⟩,
      ⟨⟨true,86100659354⟩,⟨true,85933596913⟩⟩, ⟨⟨false,8330343659⟩,⟨false,8354055268⟩⟩,
      ⟨⟨true,809107054⟩,⟨true,805915723⟩⟩, ⟨⟨false,83533673⟩,⟨false,83938393⟩⟩,
      ⟨⟨true,8643626⟩,⟨true,8592466⟩⟩, ⟨⟨false,921300⟩,⟨false,927703⟩⟩,
      ⟨⟨true,98626⟩,⟨true,97724⟩⟩, ⟨⟨false,10651⟩,⟨false,10873⟩⟩,
      ⟨⟨true,1234⟩,⟨true,1091⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4142179988111⟩, 128481231949,
    ![⟨⟨false,1094028352516⟩,⟨false,1096169452872⟩⟩,
      ⟨⟨true,93281709240⟩,⟨true,92922998871⟩⟩, ⟨⟨false,8781115209⟩,⟨false,8828945328⟩⟩,
      ⟨⟨true,857034881⟩,⟨true,851011262⟩⟩, ⟨⟨false,85169044⟩,⟨false,85903963⟩⟩,
      ⟨⟨true,8714696⟩,⟨true,8626393⟩⟩, ⟨⟨false,889271⟩,⟨false,899805⟩⟩,
      ⟨⟨true,93553⟩,⟨true,92258⟩⟩, ⟨⟨false,9665⟩,⟨false,9871⟩⟩, ⟨⟨true,1068⟩,⟨true,988⟩⟩,
      ⟨⟨false,85⟩,⟨false,151⟩⟩, ⟨⟨true,43⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1098443981102⟩,⟨false,1100580312163⟩⟩,
      ⟨⟨true,93710640790⟩,⟨true,93350259221⟩⟩, ⟨⟨false,8823877402⟩,⟨false,8871943313⟩⟩,
      ⟨⟨true,861397218⟩,⟨true,855342693⟩⟩, ⟨⟨false,85615588⟩,⟨false,86354396⟩⟩,
      ⟨⟨true,8761517⟩,⟨true,8672735⟩⟩, ⟨⟨false,894138⟩,⟨false,904730⟩⟩,
      ⟨⟨true,94073⟩,⟨true,92771⟩⟩, ⟨⟨false,9720⟩,⟨false,9927⟩⟩, ⟨⟨true,1074⟩,⟨true,994⟩⟩,
      ⟨⟨false,85⟩,⟨false,151⟩⟩, ⟨⟨true,43⟩,⟨false,22⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,639202091977937⟩,⟨false,641382727098378⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z100D
