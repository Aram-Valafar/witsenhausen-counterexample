import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z70D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929436514926⟩
def d1 : SN := ⟨false,211143446667⟩
def BA : BandData :=
    ⟨⟨true,3710430058846⟩, 129111841479,
    ![⟨⟨false,1096767748538⟩,⟨false,1097059985124⟩⟩,
      ⟨⟨true,34821290334⟩,⟨true,34720351336⟩⟩, ⟨⟨false,5179260891⟩,⟨false,5190247429⟩⟩,
      ⟨⟨true,280581737⟩,⟨true,278960371⟩⟩, ⟨⟨false,42928413⟩,⟨false,43113383⟩⟩,
      ⟨⟨true,2704052⟩,⟨true,2677625⟩⟩, ⟨⟨false,420071⟩,⟨false,423213⟩⟩,
      ⟨⟨true,28478⟩,⟨true,27978⟩⟩, ⟨⟨false,4425⟩,⟨false,4555⟩⟩, ⟨⟨true,361⟩,⟨true,263⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366874054⟩,⟨false,1099656400558⟩⟩,
      ⟨⟨true,34961725890⟩,⟨true,34860360544⟩⟩, ⟨⟨false,5200796617⟩,⟨false,5211838169⟩⟩,
      ⟨⟨true,281935537⟩,⟨true,280304476⟩⟩, ⟨⟨false,43139198⟩,⟨false,43325363⟩⟩,
      ⟨⟨true,2718293⟩,⟨true,2691692⟩⟩, ⟨⟨false,422308⟩,⟨false,425472⟩⟩,
      ⟨⟨true,28636⟩,⟨true,28133⟩⟩, ⟨⟨false,4449⟩,⟨false,4579⟩⟩, ⟨⟨true,362⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710430058846⟩, 130297160871,
    ![⟨⟨false,1095917832401⟩,⟨false,1096636151923⟩⟩,
      ⟨⟨true,63601513725⟩,⟨true,63465953043⟩⟩, ⟨⟨false,6445624007⟩,⟨false,6464154616⟩⟩,
      ⟨⟨true,540089162⟩,⟨true,537596966⟩⟩, ⟨⟨false,58037948⟩,⟨false,58360371⟩⟩,
      ⟨⟨true,5375590⟩,⟨true,5333239⟩⟩, ⟨⟨false,594441⟩,⟨false,599878⟩⟩,
      ⟨⟨true,57895⟩,⟨true,57147⟩⟩, ⟨⟨false,6476⟩,⟨false,6621⟩⟩, ⟨⟨true,683⟩,⟨true,610⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099151981934⟩,⟨false,1099871391295⟩⟩,
      ⟨⟨true,63872006527⟩,⟨true,63735644157⟩⟩, ⟨⟨false,6474739650⟩,⟨false,6493387671⟩⟩,
      ⟨⟨true,542781866⟩,⟨true,540273079⟩⟩, ⟨⟨false,58336242⟩,⟨false,58660871⟩⟩,
      ⟨⟨true,5404578⟩,⟨true,5361933⟩⟩, ⟨⟨false,597703⟩,⟨false,603178⟩⟩,
      ⟨⟨true,58222⟩,⟨true,57468⟩⟩, ⟨⟨false,6513⟩,⟨false,6659⟩⟩, ⟨⟨true,687⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11549837679518⟩,⟨false,11564584076053⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z70D
