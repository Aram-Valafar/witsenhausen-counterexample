import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z14D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610904174416⟩
def d1 : SN := ⟨false,205567374034⟩
def BA : BandData :=
    ⟨⟨true,3611171479823⟩, 128695681560,
    ![⟨⟨false,1096297548989⟩,⟨false,1098004453157⟩⟩, ⟨⟨true,342450450⟩,⟨true,32696687⟩⟩,
      ⟨⟨false,4702054846⟩,⟨false,4722906054⟩⟩, ⟨⟨true,3300592⟩,⟨false,326029⟩⟩,
      ⟨⟨false,37536439⟩,⟨false,37802694⟩⟩, ⟨⟨true,38516⟩,⟨false,10129⟩⟩,
      ⟨⟨false,360572⟩,⟨false,364427⟩⟩, ⟨⟨true,531⟩,⟨false,236⟩⟩,
      ⟨⟨false,3750⟩,⟨false,3898⟩⟩, ⟨⟨true,56⟩,⟨false,53⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1098659187885⟩,⟨false,1100364729067⟩⟩, ⟨⟨true,343552492⟩,⟨true,33085169⟩⟩,
      ⟨⟨false,4720903523⟩,⟨false,4741817539⟩⟩, ⟨⟨true,3316494⟩,⟨false,327699⟩⟩,
      ⟨⟨false,37717562⟩,⟨false,37985021⟩⟩, ⟨⟨true,38725⟩,⟨false,10189⟩⟩,
      ⟨⟨false,362474⟩,⟨false,366347⟩⟩, ⟨⟨true,535⟩,⟨false,236⟩⟩,
      ⟨⟨false,3769⟩,⟨false,3919⟩⟩, ⟨⟨true,57⟩,⟨false,54⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3611171479823⟩, 129161038141,
    ![⟨⟨false,1095976974757⟩,⟨false,1097864610620⟩⟩,
      ⟨⟨true,34441083302⟩,⟨true,34203674423⟩⟩, ⟨⟨false,5157803360⟩,⟨false,5186514982⟩⟩,
      ⟨⟨true,277744895⟩,⟨true,274341122⟩⟩, ⟨⟨false,42678429⟩,⟨false,43074629⟩⟩,
      ⟨⟨true,2679473⟩,⟨true,2629217⟩⟩, ⟨⟨false,417112⟩,⟨false,422951⟩⟩,
      ⟨⟨true,28251⟩,⟨true,27433⟩⟩, ⟨⟨false,4388⟩,⟨false,4554⟩⟩, ⟨⟨true,357⟩,⟨true,257⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1098569188595⟩,⟨false,1100454875455⟩⟩,
      ⟨⟨true,34579832715⟩,⟨true,34341634393⟩⟩, ⟨⟨false,5179237254⟩,⟨false,5208062858⟩⟩,
      ⟨⟨true,279084175⟩,⟨true,275663166⟩⟩, ⟨⟨false,42887942⟩,⟨false,43286265⟩⟩,
      ⟨⟨true,2693581⟩,⟨true,2643029⟩⟩, ⟨⟨false,419335⟩,⟨false,425206⟩⟩,
      ⟨⟨true,28409⟩,⟨true,27583⟩⟩, ⟨⟨false,4412⟩,⟨false,4579⟩⟩, ⟨⟨true,360⟩,⟨true,259⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2334293905818⟩,⟨false,2351870588018⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z14D
