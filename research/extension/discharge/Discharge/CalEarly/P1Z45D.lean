import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z45D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929482603982⟩
def d1 : SN := ⟨false,211042598457⟩
def BA : BandData :=
    ⟨⟨true,3708623206122⟩, 129135090561,
    ![⟨⟨false,1096659034112⟩,⟨false,1097180134099⟩⟩,
      ⟨⟨true,34456565150⟩,⟨true,34274202517⟩⟩, ⟨⟨false,5164326895⟩,⟨false,5182418716⟩⟩,
      ⟨⟨true,277728831⟩,⟨true,275074132⟩⟩, ⟨⟨false,42750154⟩,⟨false,43030785⟩⟩,
      ⟨⟨true,2677874⟩,⟨true,2637850⟩⟩, ⟨⟨false,417972⟩,⟨false,422403⟩⟩,
      ⟨⟨true,28219⟩,⟨true,27538⟩⟩, ⟨⟨false,4399⟩,⟨false,4547⟩⟩, ⟨⟨true,356⟩,⟨true,259⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099253602271⟩,⟨false,1099769713846⟩⟩,
      ⟨⟨true,34595424704⟩,⟨true,34412409405⟩⟩, ⟨⟨false,5185786112⟩,⟨false,5203955103⟩⟩,
      ⟨⟨true,279068301⟩,⟨true,276399501⟩⟩, ⟨⟨false,42960004⟩,⟨false,43242237⟩⟩,
      ⟨⟨true,2691975⟩,⟨true,2651705⟩⟩, ⟨⟨false,420200⟩,⟨false,424656⟩⟩,
      ⟨⟨true,28374⟩,⟨true,27692⟩⟩, ⟨⟨false,4423⟩,⟨false,4573⟩⟩, ⟨⟨true,359⟩,⟨true,260⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3708623206122⟩, 130304463708,
    ![⟨⟨false,1095781413192⟩,⟨false,1096792949661⟩⟩,
      ⟨⟨true,63319906117⟩,⟨true,63106904287⟩⟩, ⟨⟨false,6420761917⟩,⟨false,6448807641⟩⟩,
      ⟨⟨true,537468080⟩,⟨true,533757111⟩⟩, ⟨⟨false,57715585⟩,⟨false,58180327⟩⟩,
      ⟨⟨true,5348921⟩,⟨true,5288989⟩⟩, ⟨⟨false,590418⟩,⟨false,597878⟩⟩,
      ⟨⟨true,57609⟩,⟨true,56615⟩⟩, ⟨⟨false,6425⟩,⟨false,6600⟩⟩, ⟨⟨true,680⟩,⟨true,604⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099006790627⟩,⟨false,1100016696826⟩⟩,
      ⟨⟨true,63588899710⟩,⟨true,63374854925⟩⟩, ⟨⟨false,6449733034⟩,⟨false,6477933199⟩⟩,
      ⟨⟨true,540145740⟩,⟨true,536412702⟩⟩, ⟨⟨false,58012026⟩,⟨false,58479659⟩⟩,
      ⟨⟨true,5377749⟩,⟨true,5317433⟩⟩, ⟨⟨false,593658⟩,⟨false,601167⟩⟩,
      ⟨⟨true,57934⟩,⟨true,56933⟩⟩, ⟨⟨false,6460⟩,⟨false,6637⟩⟩, ⟨⟨true,685⟩,⟨true,607⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11303513327834⟩,⟨false,11329827071705⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z45D
