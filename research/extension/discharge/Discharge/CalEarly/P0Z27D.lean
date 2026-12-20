import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z27D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610876346142⟩
def d1 : SN := ⟨false,205620518066⟩
def BA : BandData :=
    ⟨⟨true,3612147100417⟩, 128638260064,
    ![⟨⟨false,1096911451581⟩,⟨false,1097389691524⟩⟩, ⟨⟨true,901504349⟩,⟨true,817340130⟩⟩,
      ⟨⟨false,4709374470⟩,⟨false,4716089322⟩⟩, ⟨⟨true,7404320⟩,⟨true,6223645⟩⟩,
      ⟨⟨false,37616917⟩,⟨false,37727697⟩⟩, ⟨⟨true,74448⟩,⟨true,55623⟩⟩,
      ⟨⟨false,361542⟩,⟨false,363509⟩⟩, ⟨⟨true,871⟩,⟨true,486⟩⟩,
      ⟨⟨false,3761⟩,⟨false,3885⟩⟩, ⟨⟨true,62⟩,⟨false,46⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099273027600⟩,⟨false,1099750279741⟩⟩, ⟨⟨true,904948502⟩,⟨true,820726193⟩⟩,
      ⟨⟨false,4728239639⟩,⟨false,4734987231⟩⟩, ⟨⟨true,7440521⟩,⟨true,6252655⟩⟩,
      ⟨⟨false,37798306⟩,⟨false,37909787⟩⟩, ⟨⟨true,74850⟩,⟨true,55906⟩⟩,
      ⟨⟨false,363454⟩,⟨false,365431⟩⟩, ⟨⟨true,876⟩,⟨true,490⟩⟩,
      ⟨⟨false,3783⟩,⟨false,3905⟩⟩, ⟨⟨true,60⟩,⟨false,46⟩⟩, ⟨⟨false,3⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3612147100417⟩, 129105776710,
    ![⟨⟨false,1096651486657⟩,⟨false,1097171704159⟩⟩,
      ⟨⟨true,34970868664⟩,⟨true,34897415418⟩⟩, ⟨⟨false,5184401712⟩,⟨false,5194362639⟩⟩,
      ⟨⟨true,281770685⟩,⟨true,280488617⟩⟩, ⟨⟨false,42991844⟩,⟨false,43156078⟩⟩,
      ⟨⟨true,2715161⟩,⟨true,2693124⟩⟩, ⟨⟨false,420821⟩,⟨false,423648⟩⟩,
      ⟨⟨true,28590⟩,⟨true,28150⟩⟩, ⟨⟨false,4434⟩,⟨false,4560⟩⟩, ⟨⟨true,362⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099251951141⟩,⟨false,1099771365755⟩⟩,
      ⟨⟨true,35111949057⟩,⟨true,35038141986⟩⟩, ⟨⟨false,5205964943⟩,⟨false,5215979125⟩⟩,
      ⟨⟨true,283130458⟩,⟨true,281840087⟩⟩, ⟨⟨false,43202964⟩,⟨false,43368317⟩⟩,
      ⟨⟨true,2729462⟩,⟨true,2707274⟩⟩, ⟨⟨false,423064⟩,⟨false,425910⟩⟩,
      ⟨⟨true,28748⟩,⟨true,28305⟩⟩, ⟨⟨false,4458⟩,⟨false,4584⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2409260615188⟩,⟨false,2413896037179⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z27D
