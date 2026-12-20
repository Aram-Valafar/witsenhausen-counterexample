import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z29D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526634899732⟩
def d1 : SN := ⟨false,221087697523⟩
def BA : BandData :=
    ⟨⟨true,3886813357177⟩, 130261355082,
    ![⟨⟨false,1096065943169⟩,⟨false,1096536008536⟩⟩,
      ⟨⟨true,62825233248⟩,⟨true,62659895449⟩⟩, ⟨⟨false,6396890188⟩,⟨false,6416910129⟩⟩,
      ⟨⟨true,532453581⟩,⟨true,529774912⟩⟩, ⟨⟨false,57467881⟩,⟨false,57782565⟩⟩,
      ⟨⟨true,5293088⟩,⟨true,5252973⟩⟩, ⟨⟨false,588279⟩,⟨false,593054⟩⟩,
      ⟨⟨true,56981⟩,⟨true,56279⟩⟩, ⟨⟨false,6385⟩,⟨false,6576⟩⟩, ⟨⟨true,705⟩,⟨true,568⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279366328⟩,⟨false,1099743938297⟩⟩,
      ⟨⟨true,63091766331⟩,⟨true,62925796664⟩⟩, ⟨⟨false,6425730968⟩,⟨false,6445842416⟩⟩,
      ⟨⟨true,535103975⟩,⟨true,532411724⟩⟩, ⟨⟨false,57763175⟩,⟨false,58079554⟩⟩,
      ⟨⟨true,5321594⟩,⟨true,5281255⟩⟩, ⟨⟨false,591508⟩,⟨false,596316⟩⟩,
      ⟨⟨true,57301⟩,⟨true,56599⟩⟩, ⟨⟨false,6422⟩,⟨false,6614⟩⟩, ⟨⟨true,708⟩,⟨true,572⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3886813357177⟩, 133168360115,
    ![⟨⟨false,1094982277561⟩,⟨false,1095791945080⟩⟩,
      ⟨⟨true,85042781864⟩,⟨true,84845826408⟩⟩, ⟨⟨false,8214600209⟩,⟨false,8242688434⟩⟩,
      ⟨⟨true,795353366⟩,⟨true,791574625⟩⟩, ⟨⟨false,81967980⟩,⟨false,82453132⟩⟩,
      ⟨⟨true,8468403⟩,⟨true,8406632⟩⟩, ⟨⟨false,900624⟩,⟨false,908384⟩⟩,
      ⟨⟨true,96336⟩,⟨true,95313⟩⟩, ⟨⟨false,10402⟩,⟨false,10585⟩⟩,
      ⟨⟨true,1173⟩,⟨true,1092⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099109358447⟩,⟨false,1099914044334⟩⟩,
      ⟨⟨true,85441029151⟩,⟨true,85243155098⟩⟩, ⟨⟨false,8255745290⟩,⟨false,8283980283⟩⟩,
      ⟨⟨true,799594654⟩,⟨true,795794836⟩⟩, ⟨⟨false,82420130⟩,⟨false,82908109⟩⟩,
      ⟨⟨true,8516643⟩,⟨true,8454500⟩⟩, ⟨⟨false,905862⟩,⟨false,913669⟩⟩,
      ⟨⟨true,96908⟩,⟨true,95878⟩⟩, ⟨⟨false,10465⟩,⟨false,10648⟩⟩,
      ⟨⟨true,1180⟩,⟨true,1099⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,66165774486081⟩,⟨false,66282777109551⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z29D
