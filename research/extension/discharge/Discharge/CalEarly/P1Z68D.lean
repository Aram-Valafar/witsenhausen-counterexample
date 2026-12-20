import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z68D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929441213522⟩
def d1 : SN := ⟨false,211136371133⟩
def BA : BandData :=
    ⟨⟨true,3710302818348⟩, 129111233038,
    ![⟨⟨false,1096768216408⟩,⟨false,1097060322790⟩⟩,
      ⟨⟨true,34792800300⟩,⟨true,34691995793⟩⟩, ⟨⟨false,5178466450⟩,⟨false,5189435415⟩⟩,
      ⟨⟨true,280344280⟩,⟨true,278725026⟩⟩, ⟨⟨false,42919332⟩,⟨false,43104040⟩⟩,
      ⟨⟨true,2701722⟩,⟨true,2675327⟩⟩, ⟨⟨false,419970⟩,⟨false,423110⟩⟩,
      ⟨⟨true,28453⟩,⟨true,27954⟩⟩, ⟨⟨false,4422⟩,⟨false,4553⟩⟩, ⟨⟨true,360⟩,⟨true,263⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366937287⟩,⟨false,1099656337308⟩⟩,
      ⟨⟨true,34933117281⟩,⟨true,34831886593⟩⟩, ⟨⟨false,5199997587⟩,⟨false,5211021511⟩⟩,
      ⟨⟨true,281696914⟩,⟨true,280067978⟩⟩, ⟨⟨false,43130069⟩,⟨false,43315966⟩⟩,
      ⟨⟨true,2715952⟩,⟨true,2689380⟩⟩, ⟨⟨false,422208⟩,⟨false,425367⟩⟩,
      ⟨⟨true,28611⟩,⟨true,28109⟩⟩, ⟨⟨false,4448⟩,⟨false,4580⟩⟩, ⟨⟨true,362⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710302818348⟩, 130295415611,
    ![⟨⟨false,1095918832528⟩,⟨false,1096636569986⟩⟩,
      ⟨⟨true,63579021802⟩,⟨true,63443561689⟩⟩, ⟨⟨false,6444217168⟩,⟨false,6462733699⟩⟩,
      ⟨⟨true,539861485⟩,⟨true,537371163⟩⟩, ⟨⟨false,58020387⟩,⟨false,58342565⟩⟩,
      ⟨⟨true,5373082⟩,⟨true,5330762⟩⟩, ⟨⟨false,594230⟩,⟨false,599663⟩⟩,
      ⟨⟨true,57865⟩,⟨true,57118⟩⟩, ⟨⟨false,6473⟩,⟨false,6619⟩⟩, ⟨⟨true,683⟩,⟨true,610⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099152273171⟩,⟨false,1099871099868⟩⟩,
      ⟨⟨true,63849400630⟩,⟨true,63713139431⟩⟩, ⟨⟨false,6473323984⟩,⟨false,6491957837⟩⟩,
      ⟨⟨true,542552932⟩,⟨true,540046035⟩⟩, ⟨⟨false,58318577⟩,⟨false,58642958⟩⟩,
      ⟨⟨true,5402055⟩,⟨true,5359443⟩⟩, ⟨⟨false,597492⟩,⟨false,602963⟩⟩,
      ⟨⟨true,58192⟩,⟨true,57439⟩⟩, ⟨⟨false,6510⟩,⟨false,6656⟩⟩, ⟨⟨true,686⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11532791055772⟩,⟨false,11547510747507⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z68D
