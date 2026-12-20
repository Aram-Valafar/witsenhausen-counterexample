import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z86D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929396643018⟩
def d1 : SN := ⟨false,211193852921⟩
def BA : BandData :=
    ⟨⟨true,3711338583782⟩, 129099667145,
    ![⟨⟨false,1096822326537⟩,⟨false,1096999646736⟩⟩,
      ⟨⟨true,35002696719⟩,⟨true,34943700943⟩⟩, ⟨⟨false,5186856659⟩,⟨false,5194131834⟩⟩,
      ⟨⟨true,281997776⟩,⟨true,280911802⟩⟩, ⟨⟨false,43019308⟩,⟨false,43154135⟩⟩,
      ⟨⟨true,2717009⟩,⟨true,2697648⟩⟩, ⟨⟨false,421144⟩,⟨false,423609⟩⟩,
      ⟨⟨true,28605⟩,⟨true,28201⟩⟩, ⟨⟨false,4438⟩,⟨false,4559⟩⟩, ⟨⟨true,362⟩,⟨true,268⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099423720769⟩,⟨false,1099599541812⟩⟩,
      ⟨⟨true,35143920000⟩,⟨true,35084610419⟩⟩, ⟨⟨false,5208431069⟩,⟨false,5215749919⟩⟩,
      ⟨⟨true,283358717⟩,⟨true,282265299⟩⟩, ⟨⟨false,43230568⟩,⟨false,43366375⟩⟩,
      ⟨⟨true,2731320⟩,⟨true,2711819⟩⟩, ⟨⟨false,423389⟩,⟨false,425873⟩⟩,
      ⟨⟨true,28764⟩,⟨true,28359⟩⟩, ⟨⟨false,4461⟩,⟨false,4584⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711338583782⟩, 130293444803,
    ![⟨⟨false,1095986484077⟩,⟨false,1096557299451⟩⟩,
      ⟨⟨true,63741651989⟩,⟨true,63645290060⟩⟩, ⟨⟨false,6458126123⟩,⟨false,6471824631⟩⟩,
      ⟨⟨true,541394887⟩,⟨true,539522092⟩⟩, ⟨⟨false,58200370⟩,⟨false,58450325⟩⟩,
      ⟨⟨true,5388874⟩,⟨true,5355476⟩⟩, ⟨⟨false,596472⟩,⟨false,600874⟩⟩,
      ⟨⟨true,58035⟩,⟨true,57414⟩⟩, ⟨⟨false,6502⟩,⟨false,6633⟩⟩, ⟨⟨true,685⟩,⟨true,615⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099225014870⟩,⟨false,1099798315414⟩⟩,
      ⟨⟨true,64012893605⟩,⟨true,63915852334⟩⟩, ⟨⟨false,6487314491⟩,⟨false,6501111540⟩⟩,
      ⟨⟨true,544095104⟩,⟨true,542208512⟩⟩, ⟨⟨false,58499599⟩,⟨false,58751414⟩⟩,
      ⟨⟨true,5417945⟩,⟨true,5384294⟩⟩, ⟨⟨false,599746⟩,⟨false,604183⟩⟩,
      ⟨⟨true,58365⟩,⟨true,57738⟩⟩, ⟨⟨false,6539⟩,⟨false,6670⟩⟩, ⟨⟨true,689⟩,⟨true,618⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11675177970978⟩,⟨false,11683933056745⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z86D
