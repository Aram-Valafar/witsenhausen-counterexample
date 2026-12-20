import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z99D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526521575868⟩
def d1 : SN := ⟨false,221560103607⟩
def BA : BandData :=
    ⟨⟨true,3895210052462⟩, 130338253414,
    ![⟨⟨false,1096030806593⟩,⟨false,1096510246703⟩⟩,
      ⟨⟨true,63799280337⟩,⟨true,63626322138⟩⟩, ⟨⟨false,6457001981⟩,⟨false,6478201858⟩⟩,
      ⟨⟨true,542304961⟩,⟨true,539474622⟩⟩, ⟨⟨false,58216700⟩,⟨false,58551201⟩⟩,
      ⟨⟨true,5401609⟩,⟨true,5359093⟩⟩, ⟨⟨false,597232⟩,⟨false,602309⟩⟩,
      ⟨⟨true,58236⟩,⟨true,57501⟩⟩, ⟨⟨false,6495⟩,⟨false,6686⟩⟩, ⟨⟨true,718⟩,⟨true,583⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099274912376⟩,⟨false,1099748394149⟩⟩,
      ⟨⟨true,64070714105⟩,⟨true,63897124659⟩⟩, ⟨⟨false,6486221896⟩,⟨false,6507515967⟩⟩,
      ⟨⟨true,545009416⟩,⟨true,542165000⟩⟩, ⟨⟨false,58516520⟩,⟨false,58852792⟩⟩,
      ⟨⟨true,5430743⟩,⟨true,5387992⟩⟩, ⟨⟨false,600518⟩,⟨false,605624⟩⟩,
      ⟨⟨true,58565⟩,⟨true,57827⟩⟩, ⟨⟨false,6531⟩,⟨false,6725⟩⟩, ⟨⟨true,722⟩,⟨true,586⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3895210052462⟩, 133320131211,
    ![⟨⟨false,1094935437062⟩,⟨false,1095760816399⟩⟩,
      ⟨⟨true,85772184783⟩,⟨true,85575149939⟩⟩, ⟨⟨false,8292276536⟩,⟨false,8320417661⟩⟩,
      ⟨⟨true,805877650⟩,⟨true,802087615⟩⟩, ⟨⟨false,83108485⟩,⟨false,83595917⟩⟩,
      ⟨⟨true,8609175⟩,⟨true,8547043⟩⟩, ⟨⟨false,916131⟩,⟨false,923950⟩⟩,
      ⟨⟨true,98211⟩,⟨true,97182⟩⟩, ⟨⟨false,10612⟩,⟨false,10793⟩⟩,
      ⟨⟨true,1197⟩,⟨true,1118⟩⟩, ⟨⟨false,103⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099101396340⟩,⟨false,1099922012328⟩⟩,
      ⟨⟨true,86175727496⟩,⟨true,85977737674⟩⟩, ⟨⟨false,8333992456⟩,⟨false,8362284271⟩⟩,
      ⟨⟨true,810189691⟩,⟨true,806378137⟩⟩, ⟨⟨false,83568403⟩,⟨false,84058715⟩⟩,
      ⟨⟨true,8658358⟩,⟨true,8595847⟩⟩, ⟨⟨false,921475⟩,⟨false,929339⟩⟩,
      ⟨⟨true,98796⟩,⟨true,97760⟩⟩, ⟨⟨false,10675⟩,⟨false,10858⟩⟩,
      ⟨⟨true,1204⟩,⟨true,1125⟩⟩, ⟨⟨false,103⟩,⟨false,172⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,71349836033948⟩,⟨false,71477326989925⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z99D
