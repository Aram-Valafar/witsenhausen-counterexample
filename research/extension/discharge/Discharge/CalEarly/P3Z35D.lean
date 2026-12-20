import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z35D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553631722377⟩
def d1 : SN := ⟨false,233180323633⟩
def BA : BandData :=
    ⟨⟨true,4135342747726⟩, 133164634471,
    ![⟨⟨false,1095108858678⟩,⟨false,1095660409361⟩⟩,
      ⟨⟨true,85064770202⟩,⟨true,84905870452⟩⟩, ⟨⟨false,8222275425⟩,⟨false,8244588827⟩⟩,
      ⟨⟨true,795638170⟩,⟨true,792645645⟩⟩, ⟨⟨false,82101449⟩,⟨false,82479365⟩⟩,
      ⟨⟨true,8471673⟩,⟨true,8423971⟩⟩, ⟨⟨false,902753⟩,⟨false,908718⟩⟩,
      ⟨⟨true,96403⟩,⟨true,95555⟩⟩, ⟨⟨false,10407⟩,⟨false,10627⟩⟩,
      ⟨⟨true,1206⟩,⟨true,1060⟩⟩, ⟨⟨false,75⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238898720⟩,⟨false,1099784424498⟩⟩,
      ⟨⟨true,85463248487⟩,⟨true,85303649458⟩⟩, ⟨⟨false,8263478714⟩,⟨false,8285902718⟩⟩,
      ⟨⟨true,799882012⟩,⟨true,796873653⟩⟩, ⟨⟨false,82554581⟩,⟨false,82934594⟩⟩,
      ⟨⟨true,8519941⟩,⟨true,8471968⟩⟩, ⟨⟨false,908007⟩,⟨false,914005⟩⟩,
      ⟨⟨true,96974⟩,⟨true,96123⟩⟩, ⟨⟨false,10470⟩,⟨false,10690⟩⟩,
      ⟨⟨true,1213⟩,⟨true,1067⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4135342747726⟩, 133242163441,
    ![⟨⟨false,1093641432398⟩,⟨false,1095802034127⟩⟩,
      ⟨⟨true,97474164753⟩,⟨true,97102892817⟩⟩, ⟨⟨false,9530056543⟩,⟨false,9581362062⟩⟩,
      ⟨⟨true,966642297⟩,⟨true,959945773⟩⟩, ⟨⟨false,99675400⟩,⟨false,100522600⟩⟩,
      ⟨⟨true,10586056⟩,⟨true,10480532⟩⟩, ⟨⟨false,1120467⟩,⟨false,1133503⟩⟩,
      ⟨⟨true,122268⟩,⟨true,120626⟩⟩, ⟨⟨false,13113⟩,⟨false,13362⟩⟩,
      ⟨⟨true,1487⟩,⟨true,1405⟩⟩, ⟨⟨false,136⟩,⟨false,199⟩⟩, ⟨⟨true,46⟩,⟨false,14⟩⟩],
    ![⟨⟨false,1098434206578⟩,⟨false,1100590105784⟩⟩,
      ⟨⟨true,97958051506⟩,⟨true,97584934813⟩⟩, ⟨⟨false,9580111790⟩,⟨false,9631687618⟩⟩,
      ⟨⟨true,971942507⟩,⟨true,965209217⟩⟩, ⟨⟨false,100238145⟩,⟨false,101090145⟩⟩,
      ⟨⟨true,10647267⟩,⟨true,10541131⟩⟩, ⟨⟨false,1127066⟩,⟨false,1140177⟩⟩,
      ⟨⟨true,123000⟩,⟨true,121348⟩⟩, ⟨⟨false,13192⟩,⟨false,13443⟩⟩,
      ⟨⟨true,1496⟩,⟨true,1414⟩⟩, ⟨⟨false,137⟩,⟨false,199⟩⟩, ⟨⟨true,46⟩,⟨false,14⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,589890396629147⟩,⟨false,591897872924729⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z35D
