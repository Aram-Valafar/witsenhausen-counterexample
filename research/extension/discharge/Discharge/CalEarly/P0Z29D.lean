import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z29D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610872503056⟩
def d1 : SN := ⟨false,205624852111⟩
def BA : BandData :=
    ⟨⟨true,3612228075400⟩, 128627436961,
    ![⟨⟨false,1097013848581⟩,⟨false,1097287223539⟩⟩, ⟨⟨true,936830456⟩,⟨true,891382876⟩⟩,
      ⟨⟨false,4710629213⟩,⟨false,4714905954⟩⟩, ⟨⟨true,7627050⟩,⟨true,6868028⟩⟩,
      ⟨⟨false,37630827⟩,⟨false,37714578⟩⟩, ⟨⟨true,76008⟩,⟨true,62340⟩⟩,
      ⟨⟨false,361712⟩,⟨false,363348⟩⟩, ⟨⟨true,882⟩,⟨true,562⟩⟩,
      ⟨⟨false,3763⟩,⟨false,3883⟩⟩, ⟨⟨true,62⟩,⟨false,44⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099375390003⟩,⟨false,1099647882432⟩⟩, ⟨⟨true,940436012⟩,⟨true,895042166⟩⟩,
      ⟨⟨false,4729497052⟩,⟨false,4733801606⟩⟩, ⟨⟨true,7664433⟩,⟨true,6900002⟩⟩,
      ⟨⟨false,37812261⟩,⟨false,37896624⟩⟩, ⟨⟨true,76423⟩,⟨true,62653⟩⟩,
      ⟨⟨false,363620⟩,⟨false,365269⟩⟩, ⟨⟨true,887⟩,⟨true,565⟩⟩,
      ⟨⟨false,3785⟩,⟨false,3903⟩⟩, ⟨⟨true,60⟩,⟨false,44⟩⟩, ⟨⟨false,3⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3612228075400⟩, 129095080263,
    ![⟨⟨false,1096765346982⟩,⟨false,1097056356786⟩⟩,
      ⟨⟨true,35006274398⟩,⟨true,34961401116⟩⟩, ⟨⟨false,5187441278⟩,⟨false,5194151690⟩⟩,
      ⟨⟨true,281998423⟩,⟨true,281088130⟩⟩, ⟨⟨false,43028340⟩,⟨false,43152021⟩⟩,
      ⟨⟨true,2716731⟩,⟨true,2699657⟩⟩, ⟨⟨false,421267⟩,⟨false,423565⟩⟩,
      ⟨⟨true,28599⟩,⟨true,28224⟩⟩, ⟨⟨false,4438⟩,⟨false,4559⟩⟩, ⟨⟨true,362⟩,⟨true,268⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366400364⟩,⟨false,1099656874373⟩⟩,
      ⟨⟨true,35147523872⟩,⟨true,35102373172⟩⟩, ⟨⟨false,5209017942⟩,⟨false,5215770998⟩⟩,
      ⟨⟨true,283359445⟩,⟨true,282442418⟩⟩, ⟨⟨false,43239641⟩,⟨false,43364262⟩⟩,
      ⟨⟨true,2731043⟩,⟨true,2713836⟩⟩, ⟨⟨false,423512⟩,⟨false,425825⟩⟩,
      ⟨⟨true,28759⟩,⟨true,28383⟩⟩, ⟨⟨false,4463⟩,⟨false,4584⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2416047170942⟩,⟨false,2418441558413⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z29D
