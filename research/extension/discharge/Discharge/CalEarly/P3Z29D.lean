import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z29D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553611426907⟩
def d1 : SN := ⟨false,233131960624⟩
def BA : BandData :=
    ⟨⟨true,4134714553278⟩, 133152559565,
    ![⟨⟨false,1095112166545⟩,⟨false,1095663291501⟩⟩,
      ⟨⟨true,85006338560⟩,⟨true,84847578165⟩⟩, ⟨⟨false,8216123052⟩,⟨false,8238406289⟩⟩,
      ⟨⟨true,794800370⟩,⟨true,791812391⟩⟩, ⟨⟨false,82011465⟩,⟨false,82388720⟩⟩,
      ⟨⟨true,8460501⟩,⟨true,8412889⟩⟩, ⟨⟨false,901535⟩,⟨false,907486⟩⟩,
      ⟨⟨true,96254⟩,⟨true,95409⟩⟩, ⟨⟨false,10390⟩,⟨false,10610⟩⟩,
      ⟨⟨true,1204⟩,⟨true,1058⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239107569⟩,⟨false,1099784215545⟩⟩,
      ⟨⟨true,85404397161⟩,⟨true,85244938548⟩⟩, ⟨⟨false,8257281130⟩,⟨false,8279674774⟩⟩,
      ⟨⟨true,799038616⟩,⟨true,796034833⟩⟩, ⟨⟨false,82463987⟩,⟨false,82843334⟩⟩,
      ⟨⟨true,8508695⟩,⟨true,8460811⟩⟩, ⟨⟨false,906779⟩,⟨false,912765⟩⟩,
      ⟨⟨true,96826⟩,⟨true,95975⟩⟩, ⟨⟨false,10453⟩,⟨false,10673⟩⟩,
      ⟨⟨true,1211⟩,⟨true,1064⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4134714553278⟩, 133682581029,
    ![⟨⟨false,1093604589738⟩,⟨false,1095767565788⟩⟩,
      ⟨⟨true,97861584878⟩,⟨true,97488437908⟩⟩, ⟨⟨false,9600785379⟩,⟨false,9652541874⟩⟩,
      ⟨⟨true,977229266⟩,⟨true,970450281⟩⟩, ⟨⟨false,101103057⟩,⟨false,101963642⟩⟩,
      ⟨⟨true,10774227⟩,⟨true,10666676⟩⟩, ⟨⟨false,1144136⟩,⟨false,1157466⟩⟩,
      ⟨⟨true,125270⟩,⟨true,123587⟩⟩, ⟨⟨false,13479⟩,⟨false,13734⟩⟩,
      ⟨⟨true,1533⟩,⟨true,1451⟩⟩, ⟨⟨false,142⟩,⟨false,203⟩⟩, ⟨⟨true,47⟩,⟨false,13⟩⟩],
    ![⟨⟨false,1098433046590⟩,⟨false,1100591268050⟩⟩,
      ⟨⟨true,98350774921⟩,⟨true,97975769201⟩⟩, ⟨⟨false,9651559083⟩,⟨false,9703589284⟩⟩,
      ⟨⟨true,982623735⟩,⟨true,975807369⟩⟩, ⟨⟨false,101677706⟩,⟨false,102543192⟩⟩,
      ⟨⟨true,10836942⟩,⟨true,10728764⟩⟩, ⟨⟨false,1150919⟩,⟨false,1164327⟩⟩,
      ⟨⟨true,126024⟩,⟨true,124332⟩⟩, ⟨⟨false,13561⟩,⟨false,13818⟩⟩,
      ⟨⟨true,1543⟩,⟨true,1460⟩⟩, ⟨⟨false,143⟩,⟨false,205⟩⟩, ⟨⟨true,47⟩,⟨false,13⟩⟩,
      ⟨⟨true,19⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,585551910233531⟩,⟨false,587544610707786⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z29D
