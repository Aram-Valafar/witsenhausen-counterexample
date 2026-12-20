import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z108D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553464855204⟩
def d1 : SN := ⟨false,233766182588⟩
def BA : BandData :=
    ⟨⟨true,4143025468422⟩, 133316491646,
    ![⟨⟨false,1095067042165⟩,⟨false,1095626652599⟩⟩,
      ⟨⟨true,85775296507⟩,⟨true,85607665846⟩⟩, ⟨⟨false,8296813201⟩,⟨false,8320625288⟩⟩,
      ⟨⟨true,805936424⟩,⟨true,802731303⟩⟩, ⟨⟨false,83193821⟩,⟨false,83600402⟩⟩,
      ⟨⟨true,8609823⟩,⟨true,8558425⟩⟩, ⟨⟨false,917589⟩,⟨false,924021⟩⟩,
      ⟨⟨true,98247⟩,⟨true,97344⟩⟩, ⟨⟨false,10609⟩,⟨false,10831⟩⟩,
      ⟨⟨true,1229⟩,⟨true,1086⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,77⟩,⟨false,54⟩⟩],
    ![⟨⟨false,1099235184214⟩,⟨false,1099788140860⟩⟩,
      ⟨⟨true,86178881613⟩,⟨true,86010563483⟩⟩, ⟨⟨false,8338570433⟩,⟨false,8362495645⟩⟩,
      ⟨⟨true,810248956⟩,⟨true,807027368⟩⟩, ⟨⟨false,83654461⟩,⟨false,84063244⟩⟩,
      ⟨⟨true,8659009⟩,⟨true,8607323⟩⟩, ⟨⟨false,922942⟩,⟨false,929413⟩⟩,
      ⟨⟨true,98832⟩,⟨true,97924⟩⟩, ⟨⟨false,10674⟩,⟨false,10896⟩⟩,
      ⟨⟨true,1235⟩,⟨true,1093⟩⟩, ⟨⟨false,80⟩,⟨false,213⟩⟩, ⟨⟨true,77⟩,⟨false,54⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,87⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4143025468422⟩, 127896327359,
    ![⟨⟨false,1094074659817⟩,⟨false,1096213675659⟩⟩,
      ⟨⟨true,92766063130⟩,⟨true,92408454358⟩⟩, ⟨⟨false,8691174855⟩,⟨false,8738658716⟩⟩,
      ⟨⟨true,844170056⟩,⟨true,838215902⟩⟩, ⟨⟨false,83502059⟩,⟨false,84225270⟩⟩,
      ⟨⟨true,8504395⟩,⟨true,8417882⟩⟩, ⟨⟨false,863824⟩,⟨false,874100⟩⟩,
      ⟨⟨true,90462⟩,⟨true,89202⟩⟩, ⟨⟨false,9302⟩,⟨false,9504⟩⟩, ⟨⟨true,1025⟩,⟨true,945⟩⟩,
      ⟨⟨false,80⟩,⟨false,146⟩⟩, ⟨⟨true,42⟩,⟨false,23⟩⟩],
    ![⟨⟨false,1098445040038⟩,⟨false,1100579251168⟩⟩,
      ⟨⟨true,93188542377⟩,⟨true,92829284458⟩⟩, ⟨⟨false,8733099421⟩,⟨false,8780815083⟩⟩,
      ⟨⟨true,848426980⟩,⟨true,842442571⟩⟩, ⟨⟨false,83935818⟩,⟨false,84662819⟩⟩,
      ⟨⟨true,8549666⟩,⟨true,8462691⟩⟩, ⟨⟨false,868508⟩,⟨false,878840⟩⟩,
      ⟨⟨true,90960⟩,⟨true,89694⟩⟩, ⟨⟨false,9354⟩,⟨false,9557⟩⟩, ⟨⟨true,1031⟩,⟨true,950⟩⟩,
      ⟨⟨false,80⟩,⟨false,147⟩⟩, ⟨⟨true,42⟩,⟨false,23⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,645575274879339⟩,⟨false,647778624589354⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z108D
