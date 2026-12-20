import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z8D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526544699025⟩
def d1 : SN := ⟨false,220945572726⟩
def BA : BandData :=
    ⟨⟨true,3884314094676⟩, 130239589214,
    ![⟨⟨false,1096076099196⟩,⟨false,1096543956246⟩⟩,
      ⟨⟨true,62531815155⟩,⟨true,62367164091⟩⟩, ⟨⟨false,6378909349⟩,⟨false,6398795483⟩⟩,
      ⟨⟨true,529512887⟩,⟨true,526851617⟩⟩, ⟨⟨false,57244237⟩,⟨false,57556452⟩⟩,
      ⟨⟨true,5260886⟩,⟨true,5221066⟩⟩, ⟨⟨false,585606⟩,⟨false,590345⟩⟩,
      ⟨⟨true,56609⟩,⟨true,55914⟩⟩, ⟨⟨false,6351⟩,⟨false,6544⟩⟩, ⟨⟨true,701⟩,⟨true,564⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280452228⟩,⟨false,1099742851939⟩⟩,
      ⟨⟨true,62796876113⟩,⟨true,62631597417⟩⟩, ⟨⟨false,6407637744⟩,⟨false,6427614604⟩⟩,
      ⟨⟨true,532147161⟩,⟨true,529472402⟩⟩, ⟨⟨false,57538191⟩,⟨false,57852084⟩⟩,
      ⟨⟨true,5289208⟩,⟨true,5249165⟩⟩, ⟨⟨false,588819⟩,⟨false,593586⟩⟩,
      ⟨⟨true,56930⟩,⟨true,56229⟩⟩, ⟨⟨false,6389⟩,⟨false,6581⟩⟩, ⟨⟨true,704⟩,⟨true,567⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3884314094676⟩, 133124512090,
    ![⟨⟨false,1094995810623⟩,⟨false,1095801711976⟩⟩,
      ⟨⟨true,84823560797⟩,⟨true,84624395393⟩⟩, ⟨⟨false,8191213889⟩,⟨false,8219641648⟩⟩,
      ⟨⟨true,792230460⟩,⟨true,788406012⟩⟩, ⟨⟨false,81625622⟩,⟨false,82116501⟩⟩,
      ⟨⟨true,8426927⟩,⟨true,8364452⟩⟩, ⟨⟨false,895978⟩,⟨false,903823⟩⟩,
      ⟨⟨true,95788⟩,⟨true,94752⟩⟩, ⟨⟨false,10340⟩,⟨false,10524⟩⟩,
      ⟨⟨true,1166⟩,⟨true,1084⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099111356565⟩,⟨false,1099912044757⟩⟩,
      ⟨⟨true,85220220667⟩,⟨true,85020155203⟩⟩, ⟨⟨false,8232189206⟩,⟨false,8260762606⟩⟩,
      ⟨⟨true,796450737⟩,⟨true,792605264⟩⟩, ⟨⟨false,82075464⟩,⟨false,82569170⟩⟩,
      ⟨⟨true,8474890⟩,⟨true,8412042⟩⟩, ⟨⟨false,901185⟩,⟨false,909077⟩⟩,
      ⟨⟨true,96355⟩,⟨true,95315⟩⟩, ⟨⟨false,10401⟩,⟨false,10587⟩⟩,
      ⟨⟨true,1173⟩,⟨true,1091⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64692415586418⟩,⟨false,64806557165519⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z8D
