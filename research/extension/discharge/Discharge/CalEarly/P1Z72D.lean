import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z72D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929431595384⟩
def d1 : SN := ⟨false,211150521964⟩
def BA : BandData :=
    ⟨⟨true,3710557366269⟩, 129112450464,
    ![⟨⟨false,1096767280353⟩,⟨false,1097059647193⟩⟩,
      ⟨⟨true,34849775872⟩,⟨true,34748702359⟩⟩, ⟨⟨false,5180055957⟩,⟨false,5191060079⟩⟩,
      ⟨⟨true,280819177⟩,⟨true,279195694⟩⟩, ⟨⟨false,42937497⟩,⟨false,43122735⟩⟩,
      ⟨⟨true,2706382⟩,⟨true,2679923⟩⟩, ⟨⟨false,420174⟩,⟨false,423318⟩⟩,
      ⟨⟨true,28504⟩,⟨true,28003⟩⟩, ⟨⟨false,4426⟩,⟨false,4556⟩⟩, ⟨⟨true,361⟩,⟨true,263⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366810818⟩,⟨false,1099656463810⟩⟩,
      ⟨⟨true,34990329985⟩,⟨true,34888829966⟩⟩, ⟨⟨false,5201596283⟩,⟨false,5212655475⟩⟩,
      ⟨⟨true,282174143⟩,⟨true,280540957⟩⟩, ⟨⟨false,43148335⟩,⟨false,43334767⟩⟩,
      ⟨⟨true,2720637⟩,⟨true,2694001⟩⟩, ⟨⟨false,422411⟩,⟨false,425578⟩⟩,
      ⟨⟨true,28661⟩,⟨true,28158⟩⟩, ⟨⟨false,4450⟩,⟨false,4581⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710557366269⟩, 130298907614,
    ![⟨⟨false,1095916831988⟩,⟨false,1096635733922⟩⟩,
      ⟨⟨true,63624000118⟩,⟨true,63488338815⟩⟩, ⟨⟨false,6447031284⟩,⟨false,6465575978⟩⟩,
      ⟨⟨true,540316841⟩,⟨true,537822768⟩⟩, ⟨⟨false,58055518⟩,⟨false,58378186⟩⟩,
      ⟨⟨true,5378096⟩,⟨true,5335714⟩⟩, ⟨⟨false,594651⟩,⟨false,600091⟩⟩,
      ⟨⟨true,57924⟩,⟨true,57176⟩⟩, ⟨⟨false,6477⟩,⟨false,6623⟩⟩, ⟨⟨true,684⟩,⟨true,612⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099151690434⟩,⟨false,1099871682986⟩⟩,
      ⟨⟨true,63894606913⟩,⟨true,63758143298⟩⟩, ⟨⟨false,6476155754⟩,⟨false,6494817950⟩⟩,
      ⟨⟨true,543010801⟩,⟨true,540500127⟩⟩, ⟨⟨false,58353918⟩,⟨false,58678797⟩⟩,
      ⟨⟨true,5407100⟩,⟨true,5364424⟩⟩, ⟨⟨false,597915⟩,⟨false,603394⟩⟩,
      ⟨⟨true,58249⟩,⟨true,57497⟩⟩, ⟨⟨false,6515⟩,⟨false,6661⟩⟩, ⟨⟨true,687⟩,⟨true,616⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11566911613567⟩,⟨false,11581684768866⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z72D
