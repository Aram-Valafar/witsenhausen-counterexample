import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z25D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929471535817⟩
def d1 : SN := ⟨false,210900982026⟩
def BA : BandData :=
    ⟨⟨true,3706110266171⟩, 129123052402,
    ![⟨⟨false,1096668309786⟩,⟨false,1097186678155⟩⟩,
      ⟨⟨true,33884452702⟩,⟨true,33705118674⟩⟩, ⟨⟨false,5148768676⟩,⟨false,5166449402⟩⟩,
      ⟨⟨true,272968734⟩,⟨true,270363405⟩⟩, ⟨⟨false,42572705⟩,⟨false,42847018⟩⟩,
      ⟨⟨true,2631197⟩,⟨true,2591903⟩⟩, ⟨⟨false,416003⟩,⟨false,420340⟩⟩,
      ⟨⟨true,27721⟩,⟨true,27056⟩⟩, ⟨⟨false,4377⟩,⟨false,4525⟩⟩, ⟨⟨true,351⟩,⟨true,254⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254926417⟩,⟨false,1099768389081⟩⟩,
      ⟨⟨true,34020935685⟩,⟨true,33840955512⟩⟩, ⟨⟨false,5170138144⟩,⟨false,5187894460⟩⟩,
      ⟨⟨true,274284877⟩,⟨true,271665665⟩⟩, ⟨⟨false,42781558⟩,⟨false,43057445⟩⟩,
      ⟨⟨true,2645049⟩,⟨true,2605515⟩⟩, ⟨⟨false,418217⟩,⟨false,422579⟩⟩,
      ⟨⟨true,27875⟩,⟨true,27204⟩⟩, ⟨⟨false,4400⟩,⟨false,4548⟩⟩, ⟨⟨true,353⟩,⟨true,255⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3706110266171⟩, 130271687008,
    ![⟨⟨false,1095801407216⟩,⟨false,1096801075738⟩⟩,
      ⟨⟨true,62868881735⟩,⟨true,62655064799⟩⟩, ⟨⟨false,6392656889⟩,⟨false,6420790658⟩⟩,
      ⟨⟨true,532939023⟩,⟨true,529219571⟩⟩, ⟨⟨false,57365231⟩,⟨false,57830597⟩⟩,
      ⟨⟨true,5299296⟩,⟨true,5239320⟩⟩, ⟨⟨false,586225⟩,⟨false,593687⟩⟩,
      ⟨⟨true,57037⟩,⟨true,56043⟩⟩, ⟨⟨false,6374⟩,⟨false,6549⟩⟩, ⟨⟨true,674⟩,⟨true,596⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099012836103⟩,⟨false,1100010645828⟩⟩,
      ⟨⟨true,63135588875⟩,⟨true,62920755264⟩⟩, ⟨⟨false,6421453618⟩,⟨false,6449739443⟩⟩,
      ⟨⟨true,535591663⟩,⟨true,531850383⟩⟩, ⟨⟨false,57659585⟩,⟨false,58127816⟩⟩,
      ⟨⟨true,5327834⟩,⟨true,5267479⟩⟩, ⟨⟨false,589441⟩,⟨false,596949⟩⟩,
      ⟨⟨true,57360⟩,⟨true,56358⟩⟩, ⟨⟨false,6410⟩,⟨false,6587⟩⟩, ⟨⟨true,678⟩,⟨true,601⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10975439655971⟩,⟨false,11000888879935⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z25D
