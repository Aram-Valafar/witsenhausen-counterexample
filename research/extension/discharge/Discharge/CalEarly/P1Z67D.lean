import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z67D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929443479961⟩
def d1 : SN := ⟨false,211132833278⟩
def BA : BandData :=
    ⟨⟨true,3710239223199⟩, 129110929016,
    ![⟨⟨false,1096768450268⟩,⟨false,1097060491450⟩⟩,
      ⟨⟨true,34778553590⟩,⟨true,34677816333⟩⟩, ⟨⟨false,5178069469⟩,⟨false,5189029649⟩⟩,
      ⟨⟨true,280225547⟩,⟨true,278607352⟩⟩, ⟨⟨false,42914797⟩,⟨false,43099374⟩⟩,
      ⟨⟨true,2700555⟩,⟨true,2674176⟩⟩, ⟨⟨false,419920⟩,⟨false,423058⟩⟩,
      ⟨⟨true,28440⟩,⟨true,27941⟩⟩, ⟨⟨false,4421⟩,⟨false,4552⟩⟩, ⟨⟨true,360⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366968956⟩,⟨false,1099656305631⟩⟩,
      ⟨⟨true,34918811287⟩,⟨true,34817647929⟩⟩, ⟨⟨false,5199598312⟩,⟨false,5210613422⟩⟩,
      ⟨⟨true,281577596⟩,⟨true,279949726⟩⟩, ⟨⟨false,43125505⟩,⟨false,43311271⟩⟩,
      ⟨⟨true,2714778⟩,⟨true,2688224⟩⟩, ⟨⟨false,422156⟩,⟨false,425315⟩⟩,
      ⟨⟨true,28598⟩,⟨true,28095⟩⟩, ⟨⟨false,4447⟩,⟨false,4578⟩⟩, ⟨⟨true,361⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710239223199⟩, 130294543536,
    ![⟨⟨false,1095919332351⟩,⟨false,1096636778957⟩⟩,
      ⟨⟨true,63567773769⟩,⟨true,63432363925⟩⟩, ⟨⟨false,6443513914⟩,⟨false,6462023409⟩⟩,
      ⟨⟨true,539747649⟩,⟨true,537258260⟩⟩, ⟨⟨false,58011608⟩,⟨false,58333662⟩⟩,
      ⟨⟨true,5371827⟩,⟨true,5329524⟩⟩, ⟨⟨false,594125⟩,⟨false,599556⟩⟩,
      ⟨⟨true,57851⟩,⟨true,57103⟩⟩, ⟨⟨false,6472⟩,⟨false,6617⟩⟩, ⟨⟨true,683⟩,⟨true,610⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099152418744⟩,⟨false,1099870954199⟩⟩,
      ⟨⟨true,63838095620⟩,⟨true,63701884968⟩⟩, ⟨⟨false,6472616319⟩,⟨false,6491243091⟩⟩,
      ⟨⟨true,542438466⟩,⟨true,539932510⟩⟩, ⟨⟨false,58309746⟩,⟨false,58634002⟩⟩,
      ⟨⟨true,5400795⟩,⟨true,5358198⟩⟩, ⟨⟨false,597388⟩,⟨false,602855⟩⟩,
      ⟨⟨true,58178⟩,⟨true,57426⟩⟩, ⟨⟨false,6509⟩,⟨false,6655⟩⟩, ⟨⟨true,686⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11524277968626⟩,⟨false,11538984330219⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z67D
