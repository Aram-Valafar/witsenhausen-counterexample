import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z10D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929409623098⟩
def d1 : SN := ⟨false,210800031157⟩
def BA : BandData :=
    ⟨⟨true,3704336230324⟩, 129083977134,
    ![⟨⟨false,1096789473042⟩,⟨false,1097076595642⟩⟩,
      ⟨⟨true,33435442967⟩,⟨true,33338909294⟩⟩, ⟨⟨false,5141337386⟩,⟨false,5151728750⟩⟩,
      ⟨⟨true,269062876⟩,⟨true,267513801⟩⟩, ⟨⟨false,42495149⟩,⟨false,42670869⟩⟩,
      ⟨⟨true,2591205⟩,⟨true,2565867⟩⟩, ⟨⟨false,415253⟩,⟨false,418260⟩⟩,
      ⟨⟨true,27279⟩,⟨true,26799⟩⟩, ⟨⟨false,4370⟩,⟨false,4499⟩⟩, ⟨⟨true,347⟩,⟨true,251⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099369415038⟩,⟨false,1099653858910⟩⟩,
      ⟨⟨true,33570116915⟩,⟨true,33473169379⟩⟩, ⟨⟨false,5162654876⟩,⟨false,5173098628⟩⟩,
      ⟨⟨true,270360230⟩,⟨true,268801758⟩⟩, ⟨⟨false,42703505⟩,⟨false,42880377⟩⟩,
      ⟨⟨true,2604847⟩,⟨true,2579339⟩⟩, ⟨⟨false,417465⟩,⟨false,420490⟩⟩,
      ⟨⟨true,27430⟩,⟨true,26946⟩⟩, ⟨⟨false,4393⟩,⟨false,4523⟩⟩, ⟨⟨true,348⟩,⟨true,252⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3704336230324⟩, 130216131347,
    ![⟨⟨false,1095965159058⟩,⟨false,1096657080252⟩⟩,
      ⟨⟨true,62506281335⟩,⟨true,62371578986⟩⟩, ⟨⟨false,6377632615⟩,⟨false,6396029249⟩⟩,
      ⟨⟨true,529083810⟩,⟨true,526612795⟩⟩, ⟨⟨false,57190579⟩,⟨false,57509682⟩⟩,
      ⟨⟨true,5254938⟩,⟨true,5213059⟩⟩, ⟨⟨false,584307⟩,⟨false,589676⟩⟩,
      ⟨⟨true,56503⟩,⟨true,55764⟩⟩, ⟨⟨false,6353⟩,⟨false,6499⟩⟩, ⟨⟨true,667⟩,⟨true,593⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099165326215⟩,⟨false,1099858038442⟩⟩,
      ⟨⟨true,62771241441⟩,⟨true,62635777633⟩⟩, ⟨⟨false,6406324589⟩,⟨false,6424834365⟩⟩,
      ⟨⟨true,531715885⟩,⟨true,529228768⟩⟩, ⟨⟨false,57483806⟩,⟨false,57805054⟩⟩,
      ⟨⟨true,5283227⟩,⟨true,5241060⟩⟩, ⟨⟨false,587510⟩,⟨false,592916⟩⟩,
      ⟨⟨true,56823⟩,⟨true,56079⟩⟩, ⟨⟨false,6389⟩,⟨false,6535⟩⟩, ⟨⟨true,671⟩,⟨true,597⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10753635916675⟩,⟨false,10767175272402⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z10D
