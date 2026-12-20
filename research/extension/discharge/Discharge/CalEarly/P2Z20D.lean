import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z20D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526603284151⟩
def d1 : SN := ⟨false,221026809189⟩
def BA : BandData :=
    ⟨⟨true,3885741123633⟩, 130251997263,
    ![⟨⟨false,1096070301278⟩,⟨false,1096539418406⟩⟩,
      ⟨⟨true,62699596062⟩,⟨true,62534552720⟩⟩, ⟨⟨false,6389174914⟩,⟨false,6409137454⟩⟩,
      ⟨⟨true,531193254⟩,⟨true,528522051⟩⟩, ⟨⟨false,57371881⟩,⟨false,57685506⟩⟩,
      ⟨⟨true,5279281⟩,⟨true,5239292⟩⟩, ⟨⟨false,587132⟩,⟨false,591892⟩⟩,
      ⟨⟨true,56821⟩,⟨true,56123⟩⟩, ⟨⟨false,6372⟩,⟨false,6562⟩⟩, ⟨⟨true,703⟩,⟨true,566⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279832621⟩,⟨false,1099743471808⟩⟩,
      ⟨⟨true,62965498214⟩,⟨true,62799824824⟩⟩, ⟨⟨false,6417967453⟩,⟨false,6438021166⟩⟩,
      ⟨⟨true,533836734⟩,⟨true,531151990⟩⟩, ⟨⟨false,57666598⟩,⟨false,57981913⟩⟩,
      ⟨⟨true,5307708⟩,⟨true,5267498⟩⟩, ⟨⟨false,590356⟩,⟨false,595142⟩⟩,
      ⟨⟨true,57141⟩,⟨true,56441⟩⟩, ⟨⟨false,6408⟩,⟨false,6598⟩⟩, ⟨⟨true,707⟩,⟨true,570⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3885741123633⟩, 133149533849,
    ![⟨⟨false,1094988081715⟩,⟨false,1095796132146⟩⟩,
      ⟨⟨true,84948915252⟩,⟨true,84751013760⟩⟩, ⟨⟨false,8204572047⟩,⟨false,8232805816⟩⟩,
      ⟨⟨true,794014431⟩,⟨true,790216080⟩⟩, ⟨⟨false,81821083⟩,⟨false,82308693⟩⟩,
      ⟨⟨true,8450607⟩,⟨true,8388535⟩⟩, ⟨⟨false,898631⟩,⟨false,906426⟩⟩,
      ⟨⟨true,96101⟩,⟨true,95072⟩⟩, ⟨⟨false,10375⟩,⟨false,10558⟩⟩,
      ⟨⟨true,1170⟩,⟨true,1089⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099110216310⟩,⟨false,1099913185843⟩⟩,
      ⟨⟨true,85346481933⟩,⟨true,85147669795⟩⟩, ⟨⟨false,8245644287⟩,⟨false,8274024340⟩⟩,
      ⟨⟨true,798246702⟩,⟨true,794427300⟩⟩, ⟨⟨false,82272241⟩,⟨false,82762679⟩⟩,
      ⟨⟨true,8498729⟩,⟨true,8436283⟩⟩, ⟨⟨false,903854⟩,⟨false,911697⟩⟩,
      ⟨⟨true,96670⟩,⟨true,95636⟩⟩, ⟨⟨false,10438⟩,⟨false,10621⟩⟩,
      ⟨⟨true,1177⟩,⟨true,1095⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65529860843113⟩,⟨false,65645627788065⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z20D
