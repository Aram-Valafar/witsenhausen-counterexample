import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z27D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929476626503⟩
def d1 : SN := ⟨false,210915147403⟩
def BA : BandData :=
    ⟨⟨true,3706360349238⟩, 129124190892,
    ![⟨⟨false,1096667409680⟩,⟨false,1097186009260⟩⟩,
      ⟨⟨true,33941682688⟩,⟨true,33762163669⟩⟩, ⟨⟨false,5150319809⟩,⟨false,5168027477⟩⟩,
      ⟨⟨true,273444152⟩,⟨true,270835552⟩⟩, ⟨⟨false,42590408⟩,⟨false,42865153⟩⟩,
      ⟨⟨true,2635852⟩,⟨true,2596508⟩⟩, ⟨⟨false,416199⟩,⟨false,420540⟩⟩,
      ⟨⟨true,27769⟩,⟨true,27104⟩⟩, ⟨⟨false,4379⟩,⟨false,4526⟩⟩, ⟨⟨true,351⟩,⟨true,255⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254812792⟩,⟨false,1099768502759⟩⟩,
      ⟨⟨true,34078403598⟩,⟨true,33898237516⟩⟩, ⟨⟨false,5171698183⟩,⟨false,5189481603⟩⟩,
      ⟨⟨true,274762624⟩,⟨true,272140123⟩⟩, ⟨⟨false,42799363⟩,⟨false,43075683⟩⟩,
      ⟨⟨true,2649727⟩,⟨true,2610144⟩⟩, ⟨⟨false,418416⟩,⟨false,422784⟩⟩,
      ⟨⟨true,27926⟩,⟨true,27253⟩⟩, ⟨⟨false,4403⟩,⟨false,4550⟩⟩, ⟨⟨true,353⟩,⟨true,255⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3706360349238⟩, 130274826081,
    ![⟨⟨false,1095799453151⟩,⟨false,1096800223208⟩⟩,
      ⟨⟨true,62913976242⟩,⟨true,62700463849⟩⟩, ⟨⟨false,6395475018⟩,⟨false,6423569589⟩⟩,
      ⟨⟨true,533390036⟩,⟨true,529675286⟩⟩, ⟨⟨false,57400374⟩,⟨false,57865205⟩⟩,
      ⟨⟨true,5304224⟩,⟨true,5244311⟩⟩, ⟨⟨false,586647⟩,⟨false,594099⟩⟩,
      ⟨⟨true,57093⟩,⟨true,56100⟩⟩, ⟨⟨false,6379⟩,⟨false,6555⟩⟩, ⟨⟨true,675⟩,⟨true,596⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099012267942⟩,⟨false,1100011214505⟩⟩,
      ⟨⟨true,63180912304⟩,⟨true,62966380009⟩⟩, ⟨⟨false,6424289129⟩,⟨false,6452535982⟩⟩,
      ⟨⟨true,536045173⟩,⟨true,532308574⟩⟩, ⟨⟨false,57694940⟩,⟨false,58162631⟩⟩,
      ⟨⟨true,5332791⟩,⟨true,5272498⟩⟩, ⟨⟨false,589863⟩,⟨false,597366⟩⟩,
      ⟨⟨true,57416⟩,⟨true,56415⟩⟩, ⟨⟨false,6415⟩,⟨false,6591⟩⟩, ⟨⟨true,678⟩,⟨true,601⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11007778928122⟩,⟨false,11033311575274⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z27D
