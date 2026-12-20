import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z12D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929416853910⟩
def d1 : SN := ⟨false,210808888036⟩
def BA : BandData :=
    ⟨⟨true,3704491299195⟩, 129115701506,
    ![⟨⟨false,1096674107714⟩,⟨false,1097191017872⟩⟩,
      ⟨⟨true,33512030308⟩,⟨true,33333897597⟩⟩, ⟨⟨false,5138748618⟩,⟨false,5156254837⟩⟩,
      ⟨⟨true,269877100⟩,⟨true,267292948⟩⟩, ⟨⟨false,42458397⟩,⟨false,42729896⟩⟩,
      ⟨⟨true,2600927⟩,⟨true,2561956⟩⟩, ⟨⟨false,414734⟩,⟨false,419030⟩⟩,
      ⟨⟨true,27400⟩,⟨true,26738⟩⟩, ⟨⟨false,4361⟩,⟨false,4509⟩⟩, ⟨⟨true,348⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255647951⟩,⟨false,1099767667210⟩⟩,
      ⟨⟨true,33646966046⟩,⟨true,33468193106⟩⟩, ⟨⟨false,5160060573⟩,⟨false,5177641378⟩⟩,
      ⟨⟨true,271178110⟩,⟨true,268580152⟩⟩, ⟨⟨false,42666614⟩,⟨false,42939671⟩⟩,
      ⟨⟨true,2614616⟩,⟨true,2575411⟩⟩, ⟨⟨false,416942⟩,⟨false,421262⟩⟩,
      ⟨⟨true,27552⟩,⟨true,26886⟩⟩, ⟨⟨false,4386⟩,⟨false,4534⟩⟩, ⟨⟨true,349⟩,⟨true,251⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3704491299195⟩, 130251424807,
    ![⟨⟨false,1095814069862⟩,⟨false,1096806611877⟩⟩,
      ⟨⟨true,62575228586⟩,⟨true,62359427405⟩⟩, ⟨⟨false,6374382944⟩,⟨false,6402771452⟩⟩,
      ⟨⟨true,530007516⟩,⟨true,526257585⟩⟩, ⟨⟨false,57137530⟩,⟨false,57606373⟩⟩,
      ⟨⟨true,5267300⟩,⟨true,5206924⟩⟩, ⟨⟨false,583502⟩,⟨false,591007⟩⟩,
      ⟨⟨true,56670⟩,⟨true,55671⟩⟩, ⟨⟨false,6341⟩,⟨false,6516⟩⟩, ⟨⟨true,669⟩,⟨true,591⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099016512136⟩,⟨false,1100006966470⟩⟩,
      ⟨⟨true,62840447831⟩,⟨true,62623650912⟩⟩, ⟨⟨false,6403067111⟩,⟨false,6431606137⟩⟩,
      ⟨⟨true,532643952⟩,⟨true,528872309⟩⟩, ⟨⟨false,57430533⟩,⟨false,57902233⟩⟩,
      ⟨⟨true,5295656⟩,⟨true,5234899⟩⟩, ⟨⟨false,586699⟩,⟨false,594255⟩⟩,
      ⟨⟨true,56990⟩,⟨true,55984⟩⟩, ⟨⟨false,6377⟩,⟨false,6553⟩⟩, ⟨⟨true,673⟩,⟨true,595⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10767726174480⟩,⟨false,10792640494555⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z12D
