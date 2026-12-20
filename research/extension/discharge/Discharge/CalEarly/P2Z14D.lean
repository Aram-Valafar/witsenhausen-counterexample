import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z14D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526576340284⟩
def d1 : SN := ⟨false,220986198358⟩
def BA : BandData :=
    ⟨⟨true,3885027235152⟩, 130245783342,
    ![⟨⟨false,1096073202140⟩,⟨false,1096541688523⟩⟩,
      ⟨⟨true,62615743350⟩,⟨true,62450896310⟩⟩, ⟨⟨false,6384039070⟩,⟨false,6403963373⟩⟩,
      ⟨⟨true,530353060⟩,⟨true,527686831⟩⟩, ⟨⟨false,57308006⟩,⟨false,57620927⟩⟩,
      ⟨⟨true,5270082⟩,⟨true,5230176⟩⟩, ⟨⟨false,586366⟩,⟨false,591117⟩⟩,
      ⟨⟨true,56715⟩,⟨true,56018⟩⟩, ⟨⟨false,6360⟩,⟨false,6552⟩⟩, ⟨⟨true,701⟩,⟨true,565⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280142770⟩,⟨false,1099743161528⟩⟩,
      ⟨⟨true,62881224898⟩,⟨true,62715749017⟩⟩, ⟨⟨false,6412799508⟩,⟨false,6432814761⟩⟩,
      ⟨⟨true,532991937⟩,⟨true,530312187⟩⟩, ⟨⟨false,57602342⟩,⟨false,57916946⟩⟩,
      ⟨⟨true,5298458⟩,⟨true,5258329⟩⟩, ⟨⟨false,589587⟩,⟨false,594363⟩⟩,
      ⟨⟨true,57035⟩,⟨true,56334⟩⟩, ⟨⟨false,6399⟩,⟨false,6590⟩⟩, ⟨⟨true,705⟩,⟨true,570⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3885027235152⟩, 133137011406,
    ![⟨⟨false,1094991947662⟩,⟨false,1095798922405⟩⟩,
      ⟨⟨true,84886266332⟩,⟨true,84687733532⟩⟩, ⟨⟨false,8197891171⟩,⟨false,8226221898⟩⟩,
      ⟨⟨true,793122258⟩,⟨true,789310862⟩⟩, ⟨⟨false,81723296⟩,⟨false,82212540⟩⟩,
      ⟨⟨true,8438761⟩,⟨true,8376486⟩⟩, ⟨⟨false,897304⟩,⟨false,905124⟩⟩,
      ⟨⟨true,95943⟩,⟨true,94912⟩⟩, ⟨⟨false,10357⟩,⟨false,10541⟩⟩,
      ⟨⟨true,1168⟩,⟨true,1087⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099110787025⟩,⟨false,1099912614711⟩⟩,
      ⟨⟨true,85283379515⟩,⟨true,85083941362⟩⟩, ⟨⟨false,8238914918⟩,⟨false,8267391610⟩⟩,
      ⟨⟨true,797348532⟩,⟨true,793516093⟩⟩, ⟨⟨false,82173794⟩,⟨false,82665868⟩⟩,
      ⟨⟨true,8486803⟩,⟨true,8424156⟩⟩, ⟨⟨false,902518⟩,⟨false,910386⟩⟩,
      ⟨⟨true,96512⟩,⟨true,95474⟩⟩, ⟨⟨false,10419⟩,⟨false,10604⟩⟩,
      ⟨⟨true,1175⟩,⟨true,1093⟩⟩, ⟨⟨false,98⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65109656401824⟩,⟨false,65224607484114⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z14D
