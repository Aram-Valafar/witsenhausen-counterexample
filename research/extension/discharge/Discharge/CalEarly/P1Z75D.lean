import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z75D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929423801832⟩
def d1 : SN := ⟨false,211161134463⟩
def BA : BandData :=
    ⟨⟨true,3710748452859⟩, 129113364977,
    ![⟨⟨false,1096766577508⟩,⟨false,1097059139600⟩⟩,
      ⟨⟨true,34892495740⟩,⟨true,34791220405⟩⟩, ⟨⟨false,5181249752⟩,⟨false,5192280261⟩⟩,
      ⟨⟨true,281175316⟩,⟨true,279548648⟩⟩, ⟨⟨false,42951143⟩,⟨false,43136780⟩⟩,
      ⟨⟨true,2709879⟩,⟨true,2683372⟩⟩, ⟨⟨false,420323⟩,⟨false,423477⟩⟩,
      ⟨⟨true,28540⟩,⟨true,28039⟩⟩, ⟨⟨false,4427⟩,⟨false,4558⟩⟩, ⟨⟨true,361⟩,⟨true,265⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366715990⟩,⟨false,1099656558664⟩⟩,
      ⟨⟨true,35033227687⟩,⟨true,34931525603⟩⟩, ⟨⟨false,5202796969⟩,⟨false,5213882635⟩⟩,
      ⟨⟨true,282532027⟩,⟨true,280895649⟩⟩, ⟨⟨false,43162057⟩,⟨false,43348888⟩⟩,
      ⟨⟨true,2724150⟩,⟨true,2697470⟩⟩, ⟨⟨false,422563⟩,⟨false,425737⟩⟩,
      ⟨⟨true,28698⟩,⟨true,28194⟩⟩, ⟨⟨false,4452⟩,⟨false,4584⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710748452859⟩, 130301530532,
    ![⟨⟨false,1095915330516⟩,⟨false,1096635106819⟩⟩,
      ⟨⟨true,63657719403⟩,⟨true,63521906972⟩⟩, ⟨⟨false,6449143015⟩,⟨false,6467708867⟩⟩,
      ⟨⟨true,540658368⟩,⟨true,538161481⟩⟩, ⟨⟨false,58081884⟩,⟨false,58404925⟩⟩,
      ⟨⟨true,5381860⟩,⟨true,5339431⟩⟩, ⟨⟨false,594967⟩,⟨false,600414⟩⟩,
      ⟨⟨true,57968⟩,⟨true,57216⟩⟩, ⟨⟨false,6482⟩,⟨false,6628⟩⟩, ⟨⟨true,684⟩,⟨true,612⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099151252840⟩,⟨false,1099872120867⟩⟩,
      ⟨⟨true,63928497193⟩,⟨true,63791881515⟩⟩, ⟨⟨false,6478280732⟩,⟨false,6496964222⟩⟩,
      ⟨⟨true,543354211⟩,⟨true,540840704⟩⟩, ⟨⟨false,58380445⟩,⟨false,58705694⟩⟩,
      ⟨⟨true,5410885⟩,⟨true,5368161⟩⟩, ⟨⟨false,598231⟩,⟨false,603719⟩⟩,
      ⟨⟨true,58293⟩,⟨true,57540⟩⟩, ⟨⟨false,6519⟩,⟨false,6665⟩⟩, ⟨⟨true,687⟩,⟨true,615⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11592573828378⟩,⟨false,11607387215209⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z75D
