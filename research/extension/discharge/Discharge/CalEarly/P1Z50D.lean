import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z50D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929473555810⟩
def d1 : SN := ⟨false,211072680841⟩
def BA : BandData :=
    ⟨⟨true,3709160667632⟩, 129105781242,
    ![⟨⟨false,1096772393351⟩,⟨false,1097063367665⟩⟩,
      ⟨⟨true,34536187982⟩,⟨true,34436593103⟩⟩, ⟨⟨false,5171345010⟩,⟨false,5182156108⟩⟩,
      ⟨⟨true,278206504⟩,⟨true,276606268⟩⟩, ⟨⟨false,42837966⟩,⟨false,43020287⟩⟩,
      ⟨⟨true,2680747⟩,⟨true,2654633⟩⟩, ⟨⟨false,419066⟩,⟨false,422171⟩⟩,
      ⟨⟨true,28231⟩,⟨true,27735⟩⟩, ⟨⟨false,4412⟩,⟨false,4543⟩⟩, ⟨⟨true,356⟩,⟨true,260⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367493384⟩,⟨false,1099655781065⟩⟩,
      ⟨⟨true,34675437502⟩,⟨true,34575417892⟩⟩, ⟨⟨false,5192834999⟩,⟨false,5203700563⟩⟩,
      ⟨⟨true,279548657⟩,⟨true,277938806⟩⟩, ⟨⟨false,43048240⟩,⟨false,43231749⟩⟩,
      ⟨⟨true,2694864⟩,⟨true,2668575⟩⟩, ⟨⟨false,421298⟩,⟨false,424423⟩⟩,
      ⟨⟨true,28387⟩,⟨true,27889⟩⟩, ⟨⟨false,4436⟩,⟨false,4568⟩⟩, ⟨⟨true,359⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709160667632⟩, 130279774425,
    ![⟨⟨false,1095927814357⟩,⟨false,1096640330727⟩⟩,
      ⟨⟨true,63376345902⟩,⟨true,63241788666⟩⟩, ⟨⟨false,6431575367⟩,⟨false,6449965558⟩⟩,
      ⟨⟨true,537812507⟩,⟨true,535338993⟩⟩, ⟨⟨false,57862663⟩,⟨false,58182634⟩⟩,
      ⟨⟨true,5350532⟩,⟨true,5308493⟩⟩, ⟨⟨false,592344⟩,⟨false,597741⟩⟩,
      ⟨⟨true,57606⟩,⟨true,56862⟩⟩, ⟨⟨false,6450⟩,⟨false,6596⟩⟩, ⟨⟨true,679⟩,⟨true,607⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099154886018⟩,⟨false,1099868485318⟩⟩,
      ⟨⟨true,63645699090⟩,⟨true,63510345843⟩⟩, ⟨⟨false,6460602947⟩,⟨false,6479109632⟩⟩,
      ⟨⟨true,540492660⟩,⟨true,538002683⟩⟩, ⟨⟨false,58159905⟩,⟨false,58482065⟩⟩,
      ⟨⟨true,5379375⟩,⟨true,5337042⟩⟩, ⟨⟨false,595594⟩,⟨false,601028⟩⟩,
      ⟨⟨true,57929⟩,⟨true,57182⟩⟩, ⟨⟨false,6487⟩,⟨false,6633⟩⟩, ⟨⟨true,684⟩,⟨true,611⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11380592524646⟩,⟨false,11395074342702⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z50D
