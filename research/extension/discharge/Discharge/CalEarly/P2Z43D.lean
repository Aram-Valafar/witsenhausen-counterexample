import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z43D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526663113982⟩
def d1 : SN := ⟨false,221182345608⟩
def BA : BandData :=
    ⟨⟨true,3888484611677⟩, 130275999846,
    ![⟨⟨false,1096059147404⟩,⟨false,1096530693144⟩⟩,
      ⟨⟨true,63020330467⟩,⟨true,62854534739⟩⟩, ⟨⟨false,6408919109⟩,⟨false,6429028427⟩⟩,
      ⟨⟨true,534414189⟩,⟨true,531723886⟩⟩, ⟨⟨false,57617674⟩,⟨false,57934012⟩⟩,
      ⟨⟨true,5314596⟩,⟨true,5274279⟩⟩, ⟨⟨false,590068⟩,⟨false,594874⟩⟩,
      ⟨⟨true,57229⟩,⟨true,56526⟩⟩, ⟨⟨false,6407⟩,⟨false,6597⟩⟩, ⟨⟨true,707⟩,⟨true,571⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099278638260⟩,⟨false,1099744666673⟩⟩,
      ⟨⟨true,63287845028⟩,⟨true,63121414619⟩⟩, ⟨⟨false,6437835162⟩,⟨false,6458036509⟩⟩,
      ⟨⟨true,537075354⟩,⟨true,534371392⟩⟩, ⟨⟨false,57913866⟩,⟨false,58231906⟩⟩,
      ⟨⟨true,5343228⟩,⟨true,5302685⟩⟩, ⟨⟨false,593312⟩,⟨false,598144⟩⟩,
      ⟨⟨true,57550⟩,⟨true,56846⟩⟩, ⟨⟨false,6444⟩,⟨false,6635⟩⟩, ⟨⟨true,710⟩,⟨true,575⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3888484611677⟩, 133197746715,
    ![⟨⟨false,1094973236802⟩,⟨false,1095785427765⟩⟩,
      ⟨⟨true,85188542125⟩,⟨true,84993056503⟩⟩, ⟨⟨false,8230215857⟩,⟨false,8258077360⟩⟩,
      ⟨⟨true,797437781⟩,⟨true,793689621⟩⟩, ⟨⟨false,82196997⟩,⟨false,82678315⟩⟩,
      ⟨⟨true,8496140⟩,⟨true,8434842⟩⟩, ⟨⟨false,903737⟩,⟨false,911439⟩⟩,
      ⟨⟨true,96705⟩,⟨true,95688⟩⟩, ⟨⟨false,10445⟩,⟨false,10626⟩⟩,
      ⟨⟨true,1178⟩,⟨true,1097⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,46⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099108019833⟩,⟨false,1099915383929⟩⟩,
      ⟨⟨true,85587848994⟩,⟨true,85391432369⟩⟩, ⟨⟨false,8271474499⟩,⟨false,8299483526⟩⟩,
      ⟨⟨true,801693118⟩,⟨true,797923853⟩⟩, ⟨⟨false,82650695⟩,⟨false,83134839⟩⟩,
      ⟨⟨true,8544567⟩,⟨true,8482899⟩⟩, ⟨⟨false,908994⟩,⟨false,916745⟩⟩,
      ⟨⟨true,97278⟩,⟨true,96256⟩⟩, ⟨⟨false,10507⟩,⟨false,10689⟩⟩,
      ⟨⟨true,1185⟩,⟨true,1104⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,67168514145427⟩,⟨false,67287467718005⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z43D
