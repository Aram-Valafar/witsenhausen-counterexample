import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z17D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929442315402⟩
def d1 : SN := ⟨false,210844312635⟩
def BA : BandData :=
    ⟨⟨true,3705112629649⟩, 129118518691,
    ![⟨⟨false,1096671893617⟩,⟨false,1097189346529⟩⟩,
      ⟨⟨true,33655357012⟩,⟨true,33476762772⟩⟩, ⟨⟨false,5142589717⟩,⟨false,5160162877⟩⟩,
      ⟨⟨true,271066482⟩,⟨true,268474200⟩⟩, ⟨⟨false,42502210⟩,⟨false,42774791⟩⟩,
      ⟨⟨true,2612569⟩,⟨true,2573476⟩⟩, ⟨⟨false,415221⟩,⟨false,419532⟩⟩,
      ⟨⟨true,27524⟩,⟨true,26861⟩⟩, ⟨⟨false,4367⟩,⟨false,4515⟩⟩, ⟨⟨true,349⟩,⟨true,251⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255381800⟩,⟨false,1099767933485⟩⟩,
      ⟨⟨true,33790887990⟩,⟨true,33611651251⟩⟩, ⟨⟨false,5163923714⟩,⟨false,5181571845⟩⟩,
      ⟨⟨true,272373306⟩,⟨true,269767199⟩⟩, ⟨⟨false,42710673⟩,⟨false,42984810⟩⟩,
      ⟨⟨true,2626321⟩,⟨true,2586990⟩⟩, ⟨⟨false,417433⟩,⟨false,421766⟩⟩,
      ⟨⟨true,27677⟩,⟨true,27007⟩⟩, ⟨⟨false,4394⟩,⟨false,4539⟩⟩, ⟨⟨true,351⟩,⟨true,253⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3705112629649⟩, 130259188830,
    ![⟨⟨false,1095809207616⟩,⟨false,1096804483624⟩⟩,
      ⟨⟨true,62688282551⟩,⟨true,62473245691⟩⟩, ⟨⟨false,6381402378⟩,⟨false,6409692901⟩⟩,
      ⟨⟨true,531135000⟩,⟨true,527396778⟩⟩, ⟨⟨false,57224956⟩,⟨false,57692465⟩⟩,
      ⟨⟨true,5279600⟩,⟨true,5219379⟩⟩, ⟨⟨false,584549⟩,⟨false,592037⟩⟩,
      ⟨⟨true,56811⟩,⟨true,55813⟩⟩, ⟨⟨false,6353⟩,⟨false,6529⟩⟩, ⟨⟨true,671⟩,⟨true,593⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099015101827⟩,⟨false,1100008378051⟩⟩,
      ⟨⟨true,62954074042⟩,⟨true,62738033409⟩⟩, ⟨⟨false,6410129758⟩,⟨false,6438571395⟩⟩,
      ⟨⟨true,533777664⟩,⟨true,530017687⟩⟩, ⟨⟨false,57518477⟩,⟨false,57988845⟩⟩,
      ⟨⟨true,5308026⟩,⟨true,5247420⟩⟩, ⟨⟨false,587751⟩,⟨false,595288⟩⟩,
      ⟨⟨true,57132⟩,⟨true,56128⟩⟩, ⟨⟨false,6390⟩,⟨false,6567⟩⟩, ⟨⟨true,675⟩,⟨true,597⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10847107815977⟩,⟨false,10872226299179⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z17D
