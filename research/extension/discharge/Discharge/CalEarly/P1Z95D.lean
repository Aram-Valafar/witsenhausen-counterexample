import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z95D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929381722526⟩
def d1 : SN := ⟨false,211209768121⟩
def BA : BandData :=
    ⟨⟨true,3711626191482⟩, 129100984721,
    ![⟨⟨false,1096821295507⟩,⟨false,1096998852758⟩⟩,
      ⟨⟨true,35066645544⟩,⟨true,35007476626⟩⟩, ⟨⟨false,5188664996⟩,⟨false,5195963019⟩⟩,
      ⟨⟨true,282530776⟩,⟨true,281442006⟩⟩, ⟨⟨false,43040009⟩,⟨false,43175184⟩⟩,
      ⟨⟨true,2722238⟩,⟨true,2702836⟩⟩, ⟨⟨false,421375⟩,⟨false,423844⟩⟩,
      ⟨⟨true,28660⟩,⟨true,28255⟩⟩, ⟨⟨false,4440⟩,⟨false,4560⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩],
    ![⟨⟨false,1099423602498⟩,⟨false,1099599660102⟩⟩,
      ⟨⟨true,35208135498⟩,⟨true,35148652340⟩⟩, ⟨⟨false,5210249828⟩,⟨false,5217591616⟩⟩,
      ⟨⟨true,283894334⟩,⟨true,282798107⟩⟩, ⟨⟨false,43251385⟩,⟨false,43387547⟩⟩,
      ⟨⟨true,2736578⟩,⟨true,2717031⟩⟩, ⟨⟨false,423620⟩,⟨false,426108⟩⟩,
      ⟨⟨true,28819⟩,⟨true,28412⟩⟩, ⟨⟨false,4465⟩,⟨false,4587⟩⟩, ⟨⟨true,364⟩,⟨true,270⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711626191482⟩, 130297381385,
    ![⟨⟨false,1095984274646⟩,⟨false,1096556309351⟩⟩,
      ⟨⟨true,63792124655⟩,⟨true,63695586213⟩⟩, ⟨⟨false,6461304087⟩,⟨false,6475026490⟩⟩,
      ⟨⟨true,541906679⟩,⟨true,540030713⟩⟩, ⟨⟨false,58240101⟩,⟨false,58490474⟩⟩,
      ⟨⟨true,5394517⟩,⟨true,5361064⟩⟩, ⟨⟨false,596947⟩,⟨false,601359⟩⟩,
      ⟨⟨true,58101⟩,⟨true,57478⟩⟩, ⟨⟨false,6507⟩,⟨false,6638⟩⟩, ⟨⟨true,686⟩,⟨true,615⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099224403103⟩,⟨false,1099798927500⟩⟩,
      ⟨⟨true,64063622673⟩,⟨true,63966403693⟩⟩, ⟨⟨false,6490512401⟩,⟨false,6504333515⟩⟩,
      ⟨⟨true,544609723⟩,⟨true,542719935⟩⟩, ⟨⟨false,58539568⟩,⟨false,58791804⟩⟩,
      ⟨⟨true,5423619⟩,⟨true,5389916⟩⟩, ⟨⟨false,600226⟩,⟨false,604669⟩⟩,
      ⟨⟨true,58430⟩,⟨true,57803⟩⟩, ⟨⟨false,6544⟩,⟨false,6675⟩⟩, ⟨⟨true,689⟩,⟨true,618⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11714085589013⟩,⟨false,11722879031156⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z95D
