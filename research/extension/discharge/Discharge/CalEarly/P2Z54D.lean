import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z54D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526667401914⟩
def d1 : SN := ⟨false,221256654126⟩
def BA : BandData :=
    ⟨⟨true,3889800583406⟩, 130287705485,
    ![⟨⟨false,1096053739234⟩,⟨false,1096526552097⟩⟩,
      ⟨⟨true,63173486428⟩,⟨true,63007050463⟩⟩, ⟨⟨false,6418376468⟩,⟨false,6438594452⟩⟩,
      ⟨⟨true,535957444⟩,⟨true,533253099⟩⟩, ⟨⟨false,57735489⟩,⟨false,58053728⟩⟩,
      ⟨⟨true,5331552⟩,⟨true,5291008⟩⟩, ⟨⟨false,591478⟩,⟨false,596311⟩⟩,
      ⟨⟨true,57424⟩,⟨true,56718⟩⟩, ⟨⟨false,6422⟩,⟨false,6613⟩⟩, ⟨⟨true,708⟩,⟨true,574⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099278019481⟩,⟨false,1099745285716⟩⟩,
      ⟨⟨true,63441771752⟩,⟨true,63274699705⟩⟩, ⟨⟨false,6447351859⟩,⟨false,6467662282⟩⟩,
      ⟨⟨true,538627081⟩,⟨true,535909019⟩⟩, ⟨⟨false,58032396⟩,⟨false,58352344⟩⟩,
      ⟨⟨true,5360282⟩,⟨true,5319510⟩⟩, ⟨⟨false,594729⟩,⟨false,599587⟩⟩,
      ⟨⟨true,57748⟩,⟨true,57039⟩⟩, ⟨⟨false,6461⟩,⟨false,6652⟩⟩, ⟨⟨true,712⟩,⟨true,578⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3889800583406⟩, 133221130388,
    ![⟨⟨false,1094966052573⟩,⟨false,1095780389652⟩⟩,
      ⟨⟨true,85303026536⟩,⟨true,85108304684⟩⟩, ⟨⟨false,8242464854⟩,⟨false,8270210321⟩⟩,
      ⟨⟨true,799080822⟩,⟨true,795348125⟩⟩, ⟨⟨false,82376761⟩,⟨false,82856179⟩⟩,
      ⟨⟨true,8518052⟩,⟨true,8456980⟩⟩, ⟨⟨false,906179⟩,⟨false,913858⟩⟩,
      ⟨⟨true,96996⟩,⟨true,95983⟩⟩, ⟨⟨false,10478⟩,⟨false,10659⟩⟩,
      ⟨⟨true,1181⟩,⟨true,1101⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099106894953⟩,⟨false,1099916509637⟩⟩,
      ⟨⟨true,85703166049⟩,⟨true,85507504781⟩⟩, ⟨⟨false,8283812937⟩,⟨false,8311706532⟩⟩,
      ⟨⟨true,803347230⟩,⟨true,799593386⟩⟩, ⟨⟨false,82831677⟩,⟨false,83313926⟩⟩,
      ⟨⟨true,8566623⟩,⟨true,8505183⟩⟩, ⟨⟨false,911454⟩,⟨false,919177⟩⟩,
      ⟨⟨true,97571⟩,⟨true,96553⟩⟩, ⟨⟨false,10541⟩,⟨false,10723⟩⟩,
      ⟨⟨true,1189⟩,⟨true,1108⟩⟩, ⟨⟨false,101⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,67968106528673⟩,⟨false,68088636395075⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z54D
