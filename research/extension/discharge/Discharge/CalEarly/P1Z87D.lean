import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z87D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929395040391⟩
def d1 : SN := ⟨false,211195621338⟩
def BA : BandData :=
    ⟨⟨true,3711370523488⟩, 129099813407,
    ![⟨⟨false,1096822212017⟩,⟨false,1096999558591⟩⟩,
      ⟨⟨true,35009803277⟩,⟨true,34950788267⟩⟩, ⟨⟨false,5187057427⟩,⟨false,5194335139⟩⟩,
      ⟨⟨true,282057003⟩,⟨true,280970721⟩⟩, ⟨⟨false,43021605⟩,⟨false,43156471⟩⟩,
      ⟨⟨true,2717587⟩,⟨true,2698223⟩⟩, ⟨⟨false,421169⟩,⟨false,423635⟩⟩,
      ⟨⟨true,28611⟩,⟨true,28208⟩⟩, ⟨⟨false,4438⟩,⟨false,4560⟩⟩, ⟨⟨true,362⟩,⟨true,268⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099423707584⟩,⟨false,1099599554999⟩⟩,
      ⟨⟨true,35151056192⟩,⟨true,35091727327⟩⟩, ⟨⟨false,5208632994⟩,⟨false,5215954389⟩⟩,
      ⟨⟨true,283418234⟩,⟨true,282324506⟩⟩, ⟨⟨false,43232876⟩,⟨false,43368725⟩⟩,
      ⟨⟨true,2731905⟩,⟨true,2712398⟩⟩, ⟨⟨false,423414⟩,⟨false,425898⟩⟩,
      ⟨⟨true,28770⟩,⟨true,28363⟩⟩, ⟨⟨false,4462⟩,⟨false,4584⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711370523488⟩, 130293881831,
    ![⟨⟨false,1095986238685⟩,⟨false,1096557189461⟩⟩,
      ⟨⟨true,63747261447⟩,⟨true,63650879915⟩⟩, ⟨⟨false,6458479120⟩,⟨false,6472180282⟩⟩,
      ⟨⟨true,541451753⟩,⟨true,539578606⟩⟩, ⟨⟨false,58204783⟩,⟨false,58454784⟩⟩,
      ⟨⟨true,5389501⟩,⟨true,5356099⟩⟩, ⟨⟨false,596524⟩,⟨false,600929⟩⟩,
      ⟨⟨true,58042⟩,⟨true,57421⟩⟩, ⟨⟨false,6502⟩,⟨false,6634⟩⟩, ⟨⟨true,685⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099224946929⟩,⟨false,1099798383390⟩⟩,
      ⟨⟨true,64018531549⟩,⟨true,63921470546⟩⟩, ⟨⟨false,6487669704⟩,⟨false,6501469427⟩⟩,
      ⟨⟨true,544152285⟩,⟨true,542265333⟩⟩, ⟨⟨false,58504037⟩,⟨false,58755900⟩⟩,
      ⟨⟨true,5418576⟩,⟨true,5384920⟩⟩, ⟨⟨false,599798⟩,⟨false,604237⟩⟩,
      ⟨⟨true,58371⟩,⟨true,57745⟩⟩, ⟨⟨false,6539⟩,⟨false,6670⟩⟩, ⟨⟨true,689⟩,⟨true,618⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11679494115565⟩,⟨false,11688253452256⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z87D
