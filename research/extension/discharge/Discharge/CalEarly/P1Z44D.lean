import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z44D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929484152467⟩
def d1 : SN := ⟨false,211035519665⟩
def BA : BandData :=
    ⟨⟨true,3708496920718⟩, 129134434419,
    ![⟨⟨false,1096659517794⟩,⟨false,1097180446779⟩⟩,
      ⟨⟨true,34427953620⟩,⟨true,34245840591⟩⟩, ⟨⟨false,5163548908⟩,⟨false,5181608394⟩⟩,
      ⟨⟨true,277490287⟩,⟨true,274839443⟩⟩, ⟨⟨false,42741290⟩,⟨false,43021443⟩⟩,
      ⟨⟨true,2675533⟩,⟨true,2635563⟩⟩, ⟨⟨false,417874⟩,⟨false,422296⟩⟩,
      ⟨⟨true,28194⟩,⟨true,27514⟩⟩, ⟨⟨false,4397⟩,⟨false,4546⟩⟩, ⟨⟨true,356⟩,⟨true,259⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099253682277⟩,⟨false,1099769633803⟩⟩,
      ⟨⟨true,34566694520⟩,⟨true,34383928938⟩⟩, ⟨⟨false,5185003603⟩,⟨false,5203140178⟩⟩,
      ⟨⟨true,278828585⟩,⟨true,276163662⟩⟩, ⟨⟨false,42951094⟩,⟨false,43232844⟩⟩,
      ⟨⟨true,2689620⟩,⟨true,2649404⟩⟩, ⟨⟨false,420099⟩,⟨false,424549⟩⟩,
      ⟨⟨true,28349⟩,⟨true,27668⟩⟩, ⟨⟨false,4423⟩,⟨false,4571⟩⟩, ⟨⟨true,359⟩,⟨true,260⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3708496920718⟩, 130302722191,
    ![⟨⟨false,1095782450346⟩,⟨false,1096793324053⟩⟩,
      ⟨⟨true,63297312920⟩,⟨true,63084455990⟩⟩, ⟨⟨false,6419364844⟩,⟨false,6447389596⟩⟩,
      ⟨⟨true,537239968⟩,⟨true,533531798⟩⟩, ⟨⟨false,57698191⟩,⟨false,58162565⟩⟩,
      ⟨⟨true,5346409⟩,⟨true,5286526⟩⟩, ⟨⟨false,590211⟩,⟨false,597664⟩⟩,
      ⟨⟨true,57580⟩,⟨true,56585⟩⟩, ⟨⟨false,6422⟩,⟨false,6596⟩⟩, ⟨⟨true,680⟩,⟨true,604⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099007120932⟩,⟨false,1100016366217⟩⟩,
      ⟨⟨true,63566192441⟩,⟨true,63352293362⟩⟩, ⟨⟨false,6448327206⟩,⟨false,6476506275⟩⟩,
      ⟨⟨true,539916369⟩,⟨true,536186150⟩⟩, ⟨⟨false,57994528⟩,⟨false,58461791⟩⟩,
      ⟨⟨true,5375225⟩,⟨true,5314954⟩⟩, ⟨⟨false,593447⟩,⟨false,600951⟩⟩,
      ⟨⟨true,57906⟩,⟨true,56905⟩⟩, ⟨⟨false,6459⟩,⟨false,6634⟩⟩, ⟨⟨true,684⟩,⟨true,607⟩⟩,
      ⟨⟨false,49⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11286860438428⟩,⟨false,11313128825017⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z44D
