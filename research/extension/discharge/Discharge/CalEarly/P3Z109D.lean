import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z109D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553457291619⟩
def d1 : SN := ⟨false,233774174302⟩
def BA : BandData :=
    ⟨⟨true,4143131213947⟩, 133318610153,
    ![⟨⟨false,1095066459786⟩,⟨false,1095626196705⟩⟩,
      ⟨⟨true,85784998165⟩,⟨true,85617210259⟩⟩, ⟨⟨false,8297834284⟩,⟨false,8321673051⟩⟩,
      ⟨⟨true,806078257⟩,⟨true,802869360⟩⟩, ⟨⟨false,83208827⟩,⟨false,83615916⟩⟩,
      ⟨⟨true,8611734⟩,⟨true,8560273⟩⟩, ⟨⟨false,917793⟩,⟨false,924234⟩⟩,
      ⟨⟨true,98273⟩,⟨true,97369⟩⟩, ⟨⟨false,10611⟩,⟨false,10834⟩⟩,
      ⟨⟨true,1229⟩,⟨true,1087⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,77⟩,⟨false,54⟩⟩],
    ![⟨⟨false,1099235126823⟩,⟨false,1099788198280⟩⟩,
      ⟨⟨true,86188653328⟩,⟨true,86020178253⟩⟩, ⟨⟨false,8339599158⟩,⟨false,8363551081⟩⟩,
      ⟨⟨true,810391736⟩,⟨true,807166364⟩⟩, ⟨⟨false,83669571⟩,⟨false,84078864⟩⟩,
      ⟨⟨true,8660933⟩,⟨true,8609183⟩⟩, ⟨⟨false,923148⟩,⟨false,929626⟩⟩,
      ⟨⟨true,98857⟩,⟨true,97948⟩⟩, ⟨⟨false,10676⟩,⟨false,10900⟩⟩,
      ⟨⟨true,1236⟩,⟨true,1093⟩⟩, ⟨⟨false,80⟩,⟨false,213⟩⟩, ⟨⟨true,77⟩,⟨false,54⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,87⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4143131213947⟩, 127823227637,
    ![⟨⟨false,1094080430965⟩,⟨false,1096219185269⟩⟩,
      ⟨⟨true,92701609777⟩,⟨true,92344138574⟩⟩, ⟨⟨false,8679967356⟩,⟨false,8727408027⟩⟩,
      ⟨⟨true,842571345⟩,⟨true,836625838⟩⟩, ⟨⟨false,83295464⟩,⟨false,84017220⟩⟩,
      ⟨⟨true,8478399⟩,⟨true,8392109⟩⟩, ⟨⟨false,860687⟩,⟨false,870930⟩⟩,
      ⟨⟨true,90082⟩,⟨true,88827⟩⟩, ⟨⟨false,9257⟩,⟨false,9459⟩⟩, ⟨⟨true,1020⟩,⟨true,940⟩⟩,
      ⟨⟨false,78⟩,⟨false,146⟩⟩, ⟨⟨true,42⟩,⟨false,23⟩⟩],
    ![⟨⟨false,1098445172902⟩,⟨false,1100579118046⟩⟩,
      ⟨⟨true,93123287214⟩,⟨true,92764169610⟩⟩, ⟨⟨false,8721788116⟩,⟨false,8769460089⟩⟩,
      ⟨⟨true,846815239⟩,⟨true,840839557⟩⟩, ⟨⟨false,83727647⟩,⟨false,84453182⟩⟩,
      ⟨⟨true,8523481⟩,⟨true,8436728⟩⟩, ⟨⟨false,865349⟩,⟨false,875647⟩⟩,
      ⟨⟨true,90577⟩,⟨true,89316⟩⟩, ⟨⟨false,9308⟩,⟨false,9511⟩⟩, ⟨⟨true,1025⟩,⟨true,945⟩⟩,
      ⟨⟨false,79⟩,⟨false,146⟩⟩, ⟨⟨true,42⟩,⟨false,23⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,646376780301796⟩,⟨false,648582987765715⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z109D
