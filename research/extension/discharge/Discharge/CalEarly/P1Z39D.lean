import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z39D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929488577052⟩
def d1 : SN := ⟨false,211000122423⟩
def BA : BandData :=
    ⟨⟨true,3707866500803⟩, 129131161544,
    ![⟨⟨false,1096661931583⟩,⟨false,1097182005288⟩⟩,
      ⟨⟨true,34284829167⟩,⟨true,34103964039⟩⟩, ⟨⟨false,5159668483⟩,⟨false,5177566449⟩⟩,
      ⟨⟨true,276297359⟩,⟨true,273665777⟩⟩, ⟨⟨false,42697097⟩,⟨false,42974847⟩⟩,
      ⟨⟨true,2663817⟩,⟨true,2624124⟩⟩, ⟨⟨false,417384⟩,⟨false,421772⟩⟩,
      ⟨⟨true,28070⟩,⟨true,27394⟩⟩, ⟨⟨false,4391⟩,⟨false,4538⟩⟩, ⟨⟨true,354⟩,⟨true,257⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254082605⟩,⟨false,1099769233287⟩⟩,
      ⟨⟨true,34422976712⟩,⟨true,34241459556⟩⟩, ⟨⟨false,5181100617⟩,⟨false,5199075275⟩⟩,
      ⟨⟨true,277629822⟩,⟨true,274984221⟩⟩, ⟨⟨false,42906643⟩,⟨false,43185992⟩⟩,
      ⟨⟨true,2677843⟩,⟨true,2637909⟩⟩, ⟨⟨false,419608⟩,⟨false,424021⟩⟩,
      ⟨⟨true,28224⟩,⟨true,27545⟩⟩, ⟨⟨false,4416⟩,⟨false,4565⟩⟩, ⟨⟨true,357⟩,⟨true,259⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3707866500803⟩, 130294036547,
    ![⟨⟨false,1095787629642⟩,⟨false,1096795195781⟩⟩,
      ⟨⟨true,63184264063⟩,⟨true,62972130843⟩⟩, ⟨⟨false,6412386085⟩,⟨false,6440306132⟩⟩,
      ⟨⟨true,536099432⟩,⟨true,532405236⟩⟩, ⟨⟨false,57611327⟩,⟨false,58073874⟩⟩,
      ⟨⟨true,5333869⟩,⟨true,5274214⟩⟩, ⟨⟨false,589173⟩,⟨false,596599⟩⟩,
      ⟨⟨true,57434⟩,⟨true,56445⟩⟩, ⟨⟨false,6409⟩,⟨false,6584⟩⟩, ⟨⟨true,679⟩,⟨true,602⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099008769330⟩,⟨false,1100014716308⟩⟩,
      ⟨⟨true,63452573240⟩,⟨true,63239401909⟩⟩, ⟨⟨false,6441304738⟩,⟨false,6469378480⟩⟩,
      ⟨⟨true,538769561⟩,⟨true,535053397⟩⟩, ⟨⟨false,57907144⟩,⟨false,58372569⟩⟩,
      ⟨⟨true,5362611⟩,⟨true,5302571⟩⟩, ⟨⟨false,592405⟩,⟨false,599879⟩⟩,
      ⟨⟨true,57759⟩,⟨true,56763⟩⟩, ⟨⟨false,6446⟩,⟨false,6621⟩⟩, ⟨⟨true,682⟩,⟨true,605⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11203993750104⟩,⟨false,11230036610692⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z39D
