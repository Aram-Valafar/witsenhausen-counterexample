import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z101D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553513826855⟩
def d1 : SN := ⟨false,233710214443⟩
def BA : BandData :=
    ⟨⟨true,4142285626039⟩, 133301676976,
    ![⟨⟨false,1095071117196⟩,⟨false,1095629842705⟩⟩,
      ⟨⟨true,85707347035⟩,⟨true,85540817165⟩⟩, ⟨⟨false,8289667911⟩,⟨false,8313293337⟩⟩,
      ⟨⟨true,804943855⟩,⟨true,801765139⟩⟩, ⟨⟨false,83088843⟩,⟨false,83491885⟩⟩,
      ⟨⟨true,8596450⟩,⟨true,8545511⟩⟩, ⟨⟨false,916161⟩,⟨false,922537⟩⟩,
      ⟨⟨true,98069⟩,⟨true,97172⟩⟩, ⟨⟨false,10590⟩,⟨false,10811⟩⟩,
      ⟨⟨true,1227⟩,⟨true,1083⟩⟩, ⟨⟨false,78⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩],
    ![⟨⟨false,1099235585610⟩,⟨false,1099787739262⟩⟩,
      ⟨⟨true,86110441857⟩,⟨true,85943222450⟩⟩, ⟨⟨false,8331371716⟩,⟨false,8355110014⟩⟩,
      ⟨⟨true,809249755⟩,⟨true,806054648⟩⟩, ⟨⟨false,83548760⟩,⟨false,83953990⟩⟩,
      ⟨⟨true,8645548⟩,⟨true,8594321⟩⟩, ⟨⟨false,921504⟩,⟨false,927916⟩⟩,
      ⟨⟨true,98652⟩,⟨true,97750⟩⟩, ⟨⟨false,10654⟩,⟨false,10876⟩⟩,
      ⟨⟨true,1234⟩,⟨true,1091⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4142285626039⟩, 128408108501,
    ![⟨⟨false,1094034154391⟩,⟨false,1096174994964⟩⟩,
      ⟨⟨true,93217251633⟩,⟨true,92858679067⟩⟩, ⟨⟨false,8769845405⟩,⟨false,8817632171⟩⟩,
      ⟨⟨true,855419459⟩,⟨true,849404551⟩⟩, ⟨⟨false,84959284⟩,⟨false,85692731⟩⟩,
      ⟨⟨true,8688180⟩,⟨true,8600102⟩⟩, ⟨⟨false,886056⟩,⟨false,896557⟩⟩,
      ⟨⟨true,93162⟩,⟨true,91871⟩⟩, ⟨⟨false,9619⟩,⟨false,9825⟩⟩, ⟨⟨true,1063⟩,⟨true,982⟩⟩,
      ⟨⟨false,84⟩,⟨false,150⟩⟩, ⟨⟨true,43⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1098444113134⟩,⟨false,1100580179874⟩⟩,
      ⟨⟨true,93645372961⟩,⟨true,93285131961⟩⟩, ⟨⟨false,8812502196⟩,⟨false,8860524253⟩⟩,
      ⟨⟨true,859768504⟩,⟨true,853722773⟩⟩, ⟨⟨false,85404212⟩,⟨false,86141536⟩⟩,
      ⟨⟨true,8734805⟩,⟨true,8646249⟩⟩, ⟨⟨false,890900⟩,⟨false,901458⟩⟩,
      ⟨⟨true,93679⟩,⟨true,92382⟩⟩, ⟨⟨false,9673⟩,⟨false,9880⟩⟩, ⟨⟨true,1069⟩,⟨true,988⟩⟩,
      ⟨⟨false,85⟩,⟨false,151⟩⟩, ⟨⟨true,43⟩,⟨false,22⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,639994975987623⟩,⟨false,642178436692845⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z101D
