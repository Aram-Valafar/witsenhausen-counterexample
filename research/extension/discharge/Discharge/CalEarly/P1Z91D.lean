import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z91D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929388491864⟩
def d1 : SN := ⟨false,211202694853⟩
def BA : BandData :=
    ⟨⟨true,3711498324078⟩, 129100398793,
    ![⟨⟨false,1096821753882⟩,⟨false,1096999205840⟩⟩,
      ⟨⟨true,35038226675⟩,⟨true,34979134713⟩⟩, ⟨⟨false,5187860895⟩,⟨false,5195148759⟩⟩,
      ⟨⟨true,282293895⟩,⟨true,281206368⟩⟩, ⟨⟨false,43030806⟩,⟨false,43165826⟩⟩,
      ⟨⟨true,2719914⟩,⟨true,2700529⟩⟩, ⟨⟨false,421272⟩,⟨false,423742⟩⟩,
      ⟨⟨true,28638⟩,⟨true,28233⟩⟩, ⟨⟨false,4439⟩,⟨false,4560⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099423655021⟩,⟨false,1099599607571⟩⟩,
      ⟨⟨true,35179598113⟩,⟨true,35120192108⟩⟩, ⟨⟨false,5209441092⟩,⟨false,5216772683⟩⟩,
      ⟨⟨true,283656292⟩,⟨true,282561313⟩⟩, ⟨⟨false,43242128⟩,⟨false,43378133⟩⟩,
      ⟨⟨true,2734239⟩,⟨true,2714715⟩⟩, ⟨⟨false,423517⟩,⟨false,426005⟩⟩,
      ⟨⟨true,28795⟩,⟨true,28388⟩⟩, ⟨⟨false,4462⟩,⟨false,4586⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711498324078⟩, 130295630873,
    ![⟨⟨false,1095985256850⟩,⟨false,1096556749373⟩⟩,
      ⟨⟨true,63769695816⟩,⟨true,63673235850⟩⟩, ⟨⟨false,6459891385⟩,⟨false,6473603164⟩⟩,
      ⟨⟨true,541679216⟩,⟨true,539804658⟩⟩, ⟨⟨false,58222438⟩,⟨false,58472626⟩⟩,
      ⟨⟨true,5392011⟩,⟨true,5358581⟩⟩, ⟨⟨false,596737⟩,⟨false,601143⟩⟩,
      ⟨⟨true,58072⟩,⟨true,57451⟩⟩, ⟨⟨false,6505⟩,⟨false,6635⟩⟩, ⟨⟨true,685⟩,⟨true,615⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099224675143⟩,⟨false,1099798655318⟩⟩,
      ⟨⟨true,64041079876⟩,⟨true,63943939906⟩⟩, ⟨⟨false,6489090832⟩,⟨false,6502901249⟩⟩,
      ⟨⟨true,544381002⟩,⟨true,542492635⟩⟩, ⟨⟨false,58521801⟩,⟨false,58773847⟩⟩,
      ⟨⟨true,5421097⟩,⟨true,5387418⟩⟩, ⟨⟨false,600012⟩,⟨false,604454⟩⟩,
      ⟨⟨true,58401⟩,⟨true,57774⟩⟩, ⟨⟨false,6542⟩,⟨false,6673⟩⟩, ⟨⟨true,689⟩,⟨true,618⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11696775991746⟩,⟨false,11705552365171⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z91D
