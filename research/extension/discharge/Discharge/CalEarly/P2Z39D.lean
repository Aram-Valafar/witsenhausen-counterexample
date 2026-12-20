import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z39D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526657655165⟩
def d1 : SN := ⟨false,221155311676⟩
def BA : BandData :=
    ⟨⟨true,3888006696478⟩, 130271804658,
    ![⟨⟨false,1096061091077⟩,⟨false,1096532213219⟩⟩,
      ⟨⟨true,62964630440⟩,⟨true,62798965542⟩⟩, ⟨⟨false,6405478879⟩,⟨false,6425562649⟩⟩,
      ⟨⟨true,533854005⟩,⟨true,531167025⟩⟩, ⟨⟨false,57574817⟩,⟨false,57890682⟩⟩,
      ⟨⟨true,5308447⟩,⟨true,5268189⟩⟩, ⟨⟨false,589554⟩,⟨false,594352⟩⟩,
      ⟨⟨true,57157⟩,⟨true,56455⟩⟩, ⟨⟨false,6400⟩,⟨false,6590⟩⟩, ⟨⟨true,707⟩,⟨true,571⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099278846607⟩,⟨false,1099744458238⟩⟩,
      ⟨⟨true,63231864576⟩,⟨true,63065565793⟩⟩, ⟨⟨false,6434373396⟩,⟨false,6454549044⟩⟩,
      ⟨⟨true,536512088⟩,⟨true,533811478⟩⟩, ⟨⟨false,57870753⟩,⟨false,58188318⟩⟩,
      ⟨⟨true,5337044⟩,⟨true,5296560⟩⟩, ⟨⟨false,592796⟩,⟨false,597621⟩⟩,
      ⟨⟨true,57479⟩,⟨true,56774⟩⟩, ⟨⟨false,6437⟩,⟨false,6628⟩⟩, ⟨⟨true,710⟩,⟨true,575⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3888006696478⟩, 133189337972,
    ![⟨⟨false,1094975821350⟩,⟨false,1095787290360⟩⟩,
      ⟨⟨true,85146927914⟩,⟨true,84951022561⟩⟩, ⟨⟨false,8225752225⟩,⟨false,8253678546⟩⟩,
      ⟨⟨true,796842031⟩,⟨true,793085125⟩⟩, ⟨⟨false,82131498⟩,⟨false,82613914⟩⟩,
      ⟨⟨true,8488209⟩,⟨true,8426774⟩⟩, ⟨⟨false,902847⟩,⟨false,910565⟩⟩,
      ⟨⟨true,96599⟩,⟨true,95581⟩⟩, ⟨⟨false,10433⟩,⟨false,10614⟩⟩,
      ⟨⟨true,1177⟩,⟨true,1095⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,46⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099108402813⟩,⟨false,1099915000669⟩⟩,
      ⟨⟨true,85545931938⟩,⟨true,85349099131⟩⟩, ⟨⟨false,8266978390⟩,⟨false,8295052021⟩⟩,
      ⟨⟨true,801093350⟩,⟨true,797315346⟩⟩, ⟨⟨false,82584755⟩,⟨false,83069996⟩⟩,
      ⟨⟨true,8536582⟩,⟨true,8474778⟩⟩, ⟨⟨false,908098⟩,⟨false,915864⟩⟩,
      ⟨⟨true,97172⟩,⟨true,96148⟩⟩, ⟨⟨false,10495⟩,⟨false,10678⟩⟩,
      ⟨⟨true,1183⟩,⟨true,1103⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,66880321319453⟩,⟨false,66998713875488⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z39D
