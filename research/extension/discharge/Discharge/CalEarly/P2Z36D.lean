import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z36D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526652195185⟩
def d1 : SN := ⟨false,221135031821⟩
def BA : BandData :=
    ⟨⟨true,3887648477295⟩, 130268664033,
    ![⟨⟨false,1096062547767⟩,⟨false,1096533352544⟩⟩,
      ⟨⟨true,62922833355⟩,⟨true,62757266576⟩⟩, ⟨⟨false,6402900486⟩,⟨false,6422965103⟩⟩,
      ⟨⟨true,533433871⟩,⟨true,530749389⟩⟩, ⟨⟨false,57542709⟩,⟨false,57858219⟩⟩,
      ⟨⟨true,5303840⟩,⟨true,5263623⟩⟩, ⟨⟨false,589173⟩,⟨false,593964⟩⟩,
      ⟨⟨true,57106⟩,⟨true,56403⟩⟩, ⟨⟨false,6397⟩,⟨false,6586⟩⟩, ⟨⟨true,706⟩,⟨true,569⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279002700⟩,⟨false,1099744302079⟩⟩,
      ⟨⟨true,63189857172⟩,⟨true,63023657114⟩⟩, ⟨⟨false,6431778869⟩,⟨false,6451935251⟩⟩,
      ⟨⟨true,536089649⟩,⟨true,533391544⟩⟩, ⟨⟨false,57838453⟩,⟨false,58155661⟩⟩,
      ⟨⟨true,5332409⟩,⟨true,5291966⟩⟩, ⟨⟨false,592409⟩,⟨false,597229⟩⟩,
      ⟨⟨true,57428⟩,⟨true,56722⟩⟩, ⟨⟨false,6433⟩,⟨false,6624⟩⟩, ⟨⟨true,709⟩,⟨true,574⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3887648477295⟩, 133183038015,
    ![⟨⟨false,1094977759020⟩,⟨false,1095788687032⟩⟩,
      ⟨⟨true,85115700682⟩,⟨true,84919480416⟩⟩, ⟨⟨false,8222405561⟩,⟨false,8250380472⟩⟩,
      ⟨⟨true,796395326⟩,⟨true,792631863⟩⟩, ⟨⟨false,82082409⟩,⟨false,82565647⟩⟩,
      ⟨⟨true,8482264⟩,⟨true,8420728⟩⟩, ⟨⟨false,902179⟩,⟨false,909910⟩⟩,
      ⟨⟨true,96520⟩,⟨true,95501⟩⟩, ⟨⟨false,10424⟩,⟨false,10605⟩⟩,
      ⟨⟨true,1175⟩,⟨true,1094⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,46⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099108689795⟩,⟨false,1099914713476⟩⟩,
      ⟨⟨true,85514477629⟩,⟨true,85317332566⟩⟩, ⟨⟨false,8263607383⟩,⟨false,8291729443⟩⟩,
      ⟨⟨true,800643633⟩,⟨true,796859079⟩⟩, ⟨⟨false,82535332⟩,⟨false,83021398⟩⟩,
      ⟨⟨true,8530596⟩,⟨true,8468691⟩⟩, ⟨⟨false,907426⟩,⟨false,915204⟩⟩,
      ⟨⟨true,97094⟩,⟨true,96067⟩⟩, ⟨⟨false,10486⟩,⟨false,10668⟩⟩,
      ⟨⟨true,1182⟩,⟨true,1101⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,66665069644473⟩,⟨false,66783043345640⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z36D
