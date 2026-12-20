import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z25D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610880446747⟩
def d1 : SN := ⟨false,205615566402⟩
def BA : BandData :=
    ⟨⟨true,3612054845700⟩, 128637386643,
    ![⟨⟨false,1096911474224⟩,⟨false,1097389707759⟩⟩, ⟨⟨true,838919340⟩,⟨true,754923711⟩⟩,
      ⟨⟨false,4709341900⟩,⟨false,4716044173⟩⟩, ⟨⟨true,6907711⟩,⟨true,5729163⟩⟩,
      ⟨⟨false,37616562⟩,⟨false,37727175⟩⟩, ⟨⟨true,69708⟩,⟨true,50910⟩⟩,
      ⟨⟨false,361539⟩,⟨false,363502⟩⟩, ⟨⟨true,824⟩,⟨true,437⟩⟩,
      ⟨⟨false,3762⟩,⟨false,3885⟩⟩, ⟨⟨true,61⟩,⟨false,47⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099273027708⟩,⟨false,1099750279633⟩⟩, ⟨⟨true,842114933⟩,⟨true,758061592⟩⟩,
      ⟨⟨false,4728206842⟩,⟨false,4734941871⟩⟩, ⟨⟨true,6941540⟩,⟨true,5755797⟩⟩,
      ⟨⟨false,37797953⟩,⟨false,37909266⟩⟩, ⟨⟨true,70084⟩,⟨true,51164⟩⟩,
      ⟨⟨false,363449⟩,⟨false,365422⟩⟩, ⟨⟨true,826⟩,⟨true,439⟩⟩,
      ⟨⟨false,3783⟩,⟨false,3906⟩⟩, ⟨⟨true,60⟩,⟨false,46⟩⟩, ⟨⟨false,3⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3612054845700⟩, 129104587208,
    ![⟨⟨false,1096652464137⟩,⟨false,1097172344372⟩⟩,
      ⟨⟨true,34913960635⟩,⟨true,34840727127⟩⟩, ⟨⟨false,5182800283⟩,⟨false,5192737829⟩⟩,
      ⟨⟨true,281296385⟩,⟨true,280017644⟩⟩, ⟨⟨false,42973524⟩,⟨false,43137393⟩⟩,
      ⟨⟨true,2710508⟩,⟨true,2688521⟩⟩, ⟨⟨false,420617⟩,⟨false,423439⟩⟩,
      ⟨⟨true,28541⟩,⟨true,28100⟩⟩, ⟨⟨false,4432⟩,⟨false,4557⟩⟩, ⟨⟨true,361⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099252119298⟩,⟨false,1099771197518⟩⟩,
      ⟨⟨true,35054803652⟩,⟨true,34981217271⟩⟩, ⟨⟨false,5204354292⟩,⟨false,5214344971⟩⟩,
      ⟨⟨true,282653830⟩,⟨true,281366805⟩⟩, ⟨⟨false,43184541⟩,⟨false,43349526⟩⟩,
      ⟨⟨true,2724784⟩,⟨true,2702642⟩⟩, ⟨⟨false,422858⟩,⟨false,425698⟩⟩,
      ⟨⟨true,28700⟩,⟨true,28257⟩⟩, ⟨⟨false,4455⟩,⟨false,4583⟩⟩, ⟨⟨true,362⟩,⟨true,268⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2402807571241⟩,⟨false,2407429806704⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z25D
