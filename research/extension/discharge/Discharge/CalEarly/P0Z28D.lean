import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z28D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610874179252⟩
def d1 : SN := ⟨false,205622994510⟩
def BA : BandData :=
    ⟨⟨true,3612193343027⟩, 128638696653,
    ![⟨⟨false,1096911439768⟩,⟨false,1097389682800⟩⟩, ⟨⟨true,932796638⟩,⟨true,848548124⟩⟩,
      ⟨⟨false,4709391844⟩,⟨false,4716113001⟩⟩, ⟨⟨true,7652624⟩,⟨true,6470890⟩⟩,
      ⟨⟨false,37617104⟩,⟨false,37727971⟩⟩, ⟨⟨true,76818⟩,⟨true,57985⟩⟩,
      ⟨⟨false,361545⟩,⟨false,363513⟩⟩, ⟨⟨true,898⟩,⟨true,511⟩⟩,
      ⟨⟨false,3761⟩,⟨false,3885⟩⟩, ⟨⟨true,62⟩,⟨false,46⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099273027588⟩,⟨false,1099750279752⟩⟩, ⟨⟨true,936365060⟩,⟨true,852058271⟩⟩,
      ⟨⟨false,4728257129⟩,⟨false,4735011038⟩⟩, ⟨⟨true,7690012⟩,⟨true,6501077⟩⟩,
      ⟨⟨false,37798493⟩,⟨false,37910062⟩⟩, ⟨⟨true,77238⟩,⟨true,58277⟩⟩,
      ⟨⟨false,363453⟩,⟨false,365432⟩⟩, ⟨⟨true,898⟩,⟨true,514⟩⟩,
      ⟨⟨false,3783⟩,⟨false,3905⟩⟩, ⟨⟨true,60⟩,⟨false,46⟩⟩, ⟨⟨false,3⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3612193343027⟩, 129106372275,
    ![⟨⟨false,1096650997462⟩,⟨false,1097171383547⟩⟩,
      ⟨⟨true,34999315904⟩,⟨true,34925752767⟩⟩, ⟨⟨false,5185203376⟩,⟨false,5195176006⟩⟩,
      ⟨⟨true,282007817⟩,⟨true,280724081⟩⟩, ⟨⟨false,43001018⟩,⟨false,43165432⟩⟩,
      ⟨⟨true,2717490⟩,⟨true,2695426⟩⟩, ⟨⟨false,420923⟩,⟨false,423751⟩⟩,
      ⟨⟨true,28615⟩,⟨true,28175⟩⟩, ⟨⟨false,4434⟩,⟨false,4561⟩⟩, ⟨⟨true,362⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099251867086⟩,⟨false,1099771449849⟩⟩,
      ⟨⟨true,35140514971⟩,⟨true,35066597532⟩⟩, ⟨⟨false,5206771217⟩,⟨false,5216797161⟩⟩,
      ⟨⟨true,283368756⟩,⟨true,282076709⟩⟩, ⟨⟨false,43212188⟩,⟨false,43377722⟩⟩,
      ⟨⟨true,2731800⟩,⟨true,2709588⟩⟩, ⟨⟨false,423165⟩,⟨false,426014⟩⟩,
      ⟨⟨true,28772⟩,⟨true,28329⟩⟩, ⟨⟨false,4459⟩,⟨false,4585⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2412493851594⟩,⟨false,2417135881490⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z28D
