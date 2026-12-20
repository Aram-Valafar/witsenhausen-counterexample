import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z22D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610886015094⟩
def d1 : SN := ⟨false,205608141978⟩
def BA : BandData :=
    ⟨⟨true,3611917039988⟩, 128636075897,
    ![⟨⟨false,1096911505841⟩,⟨false,1097389729020⟩⟩, ⟨⟨true,745040826⟩,⟨true,661298075⟩⟩,
      ⟨⟨false,4709298507⟩,⟨false,4715981986⟩⟩, ⟨⟨true,6162800⟩,⟨true,4987427⟩⟩,
      ⟨⟨false,37616100⟩,⟨false,37726461⟩⟩, ⟨⟨true,62590⟩,⟨true,43835⟩⟩,
      ⟨⟨false,361533⟩,⟨false,363494⟩⟩, ⟨⟨true,749⟩,⟨true,362⟩⟩,
      ⟨⟨false,3762⟩,⟨false,3884⟩⟩, ⟨⟨true,60⟩,⟨false,47⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099273028249⟩,⟨false,1099750279092⟩⟩, ⟨⟨true,747863584⟩,⟨true,664063692⟩⟩,
      ⟨⟨false,4728163064⟩,⟨false,4734879473⟩⟩, ⟨⟨true,6193066⟩,⟨true,5010518⟩⟩,
      ⟨⟨false,37797484⟩,⟨false,37908543⟩⟩, ⟨⟨true,62927⟩,⟨true,44052⟩⟩,
      ⟨⟨false,363442⟩,⟨false,365413⟩⟩, ⟨⟨true,752⟩,⟨true,364⟩⟩,
      ⟨⟨false,3782⟩,⟨false,3907⟩⟩, ⟨⟨true,58⟩,⟨false,47⟩⟩, ⟨⟨false,3⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3611917039988⟩, 129102807039,
    ![⟨⟨false,1096653927926⟩,⟨false,1097173302292⟩⟩,
      ⟨⟨true,34828564763⟩,⟨true,34755660744⟩⟩, ⟨⟨false,5180402877⟩,⟨false,5190305408⟩⟩,
      ⟨⟨true,280584819⟩,⟨true,279311064⟩⟩, ⟨⟨false,42946099⟩,⟨false,43109421⟩⟩,
      ⟨⟨true,2703524⟩,⟨true,2681612⟩⟩, ⟨⟨false,420313⟩,⟨false,423126⟩⟩,
      ⟨⟨true,28466⟩,⟨true,28026⟩⟩, ⟨⟨false,4427⟩,⟨false,4553⟩⟩, ⟨⟨true,361⟩,⟨true,265⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099252371577⟩,⟨false,1099770945120⟩⟩,
      ⟨⟨true,34969051657⟩,⟨true,34895796195⟩⟩, ⟨⟨false,5201943094⟩,⟨false,5211898565⟩⟩,
      ⟨⟨true,281938771⟩,⟨true,280656760⟩⟩, ⟨⟨false,43156964⟩,⟨false,43321399⟩⟩,
      ⟨⟨true,2717765⟩,⟨true,2695698⟩⟩, ⟨⟨false,422552⟩,⟨false,425385⟩⟩,
      ⟨⟨true,28624⟩,⟨true,28181⟩⟩, ⟨⟨false,4452⟩,⟨false,4577⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2393161478736⟩,⟨false,2397764007019⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z22D
