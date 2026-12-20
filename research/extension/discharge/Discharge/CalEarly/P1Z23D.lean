import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z23D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929465559458⟩
def d1 : SN := ⟨false,210886815853⟩
def BA : BandData :=
    ⟨⟨true,3705860452576⟩, 129121915946,
    ![⟨⟨false,1096669208736⟩,⟨false,1097187345634⟩⟩,
      ⟨⟨true,33827205114⟩,⟨true,33648056065⟩⟩, ⟨⟨false,5147220104⟩,⟨false,5164873894⟩⟩,
      ⟨⟨true,272493256⟩,⟨true,269891193⟩⟩, ⟨⟨false,42555035⟩,⟨false,42828914⟩⟩,
      ⟨⟨true,2626539⟩,⟨true,2587294⟩⟩, ⟨⟨false,415806⟩,⟨false,420136⟩⟩,
      ⟨⟨true,27670⟩,⟨true,27007⟩⟩, ⟨⟨false,4374⟩,⟨false,4521⟩⟩, ⟨⟨true,350⟩,⟨true,253⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255040202⟩,⟨false,1099768275242⟩⟩,
      ⟨⟨true,33963450140⟩,⟨true,33783655856⟩⟩, ⟨⟨false,5168580680⟩,⟨false,5186309912⟩⟩,
      ⟨⟨true,273807071⟩,⟨true,271191139⟩⟩, ⟨⟨false,42763792⟩,⟨false,43039243⟩⟩,
      ⟨⟨true,2640365⟩,⟨true,2600884⟩⟩, ⟨⟨false,418023⟩,⟨false,422379⟩⟩,
      ⟨⟨true,27826⟩,⟨true,27156⟩⟩, ⟨⟨false,4399⟩,⟨false,4546⟩⟩, ⟨⟨true,353⟩,⟨true,255⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3705860452576⟩, 130268553755,
    ![⟨⟨false,1095803359714⟩,⟨false,1096801928048⟩⟩,
      ⟨⟨true,62823765119⟩,⟨true,62609643455⟩⟩, ⟨⟨false,6389840565⟩,⟨false,6418013527⟩⟩,
      ⟨⟨true,532488011⟩,⟨true,528763865⟩⟩, ⟨⟨false,57330117⟩,⟨false,57796020⟩⟩,
      ⟨⟨true,5294368⟩,⟨true,5234332⟩⟩, ⟨⟨false,585806⟩,⟨false,593273⟩⟩,
      ⟨⟨true,56980⟩,⟨true,55985⟩⟩, ⟨⟨false,6369⟩,⟨false,6543⟩⟩, ⟨⟨true,673⟩,⟨true,596⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099013403574⟩,⟨false,1100010077841⟩⟩,
      ⟨⟨true,63090243340⟩,⟨true,62875108236⟩⟩, ⟨⟨false,6418619925⟩,⟨false,6446944714⟩⟩,
      ⟨⟨true,535138152⟩,⟨true,531392196⟩⟩, ⟨⟨false,57624263⟩,⟨false,58093029⟩⟩,
      ⟨⟨true,5322880⟩,⟨true,5262464⟩⟩, ⟨⟨false,589017⟩,⟨false,596534⟩⟩,
      ⟨⟨true,57301⟩,⟨true,56300⟩⟩, ⟨⟨false,6405⟩,⟨false,6581⟩⟩, ⟨⟨true,677⟩,⟨true,600⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10943203264640⟩,⟨false,10968569359669⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z23D
