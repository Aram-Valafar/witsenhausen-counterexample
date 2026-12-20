import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z81D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526611361652⟩
def d1 : SN := ⟨false,221438828982⟩
def BA : BandData :=
    ⟨⟨true,3893041271596⟩, 130317899534,
    ![⟨⟨false,1096040006218⟩,⟨false,1096516783360⟩⟩,
      ⟨⟨true,63549473059⟩,⟨true,63379124378⟩⟩, ⟨⟨false,6441511358⟩,⟨false,6462317601⟩⟩,
      ⟨⟨true,539765686⟩,⟨true,536985917⟩⟩, ⟨⟨false,58023533⟩,⟨false,58351504⟩⟩,
      ⟨⟨true,5373549⟩,⟨true,5331824⟩⟩, ⟨⟨false,594918⟩,⟨false,599900⟩⟩,
      ⟨⟨true,57910⟩,⟨true,57188⟩⟩, ⟨⟨false,6465⟩,⟨false,6658⟩⟩, ⟨⟨true,714⟩,⟨true,579⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099276161127⟩,⟨false,1099747144862⟩⟩,
      ⟨⟨true,63819647355⟩,⟨true,63648665487⟩⟩, ⟨⟨false,6470633117⟩,⟨false,6491532854⟩⟩,
      ⟨⟨true,542456195⟩,⟨true,539662489⟩⟩, ⟨⟨false,58322185⟩,⟨false,58651901⟩⟩,
      ⟨⟨true,5402519⟩,⟨true,5360561⟩⟩, ⟨⟨false,598193⟩,⟨false,603200⟩⟩,
      ⟨⟨true,58239⟩,⟨true,57513⟩⟩, ⟨⟨false,6503⟩,⟨false,6695⟩⟩, ⟨⟨true,718⟩,⟨true,583⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3893041271596⟩, 133280378528,
    ![⟨⟨false,1094947704132⟩,⟨false,1095768648747⟩⟩,
      ⟨⟨true,85584901472⟩,⟨true,85388796312⟩⟩, ⟨⟨false,8272328460⟩,⟨false,8300310520⟩⟩,
      ⟨⟨true,803156311⟩,⟨true,799389339⟩⟩, ⟨⟨false,82815038⟩,⟨false,83299246⟩⟩,
      ⟨⟨true,8572634⟩,⟨true,8510930⟩⟩, ⟨⟨false,912138⟩,⟨false,919898⟩⟩,
      ⟨⟨true,97723⟩,⟨true,96700⟩⟩, ⟨⟨false,10557⟩,⟨false,10739⟩⟩,
      ⟨⟨true,1191⟩,⟨true,1111⟩⟩, ⟨⟨false,102⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099103604671⟩,⟨false,1099919802353⟩⟩,
      ⟨⟨true,85987081617⟩,⟨true,85790027713⟩⟩, ⟨⟨false,8313896863⟩,⟨false,8342028584⟩⟩,
      ⟨⟨true,807450053⟩,⟨true,803661711⟩⟩, ⟨⟨false,83272949⟩,⟨false,83760016⟩⟩,
      ⟨⟨true,8621573⟩,⟨true,8559493⟩⟩, ⟨⟨false,917451⟩,⟨false,925260⟩⟩,
      ⟨⟨true,98303⟩,⟨true,97276⟩⟩, ⟨⟨false,10621⟩,⟨false,10804⟩⟩,
      ⟨⟨true,1198⟩,⟨true,1118⟩⟩, ⟨⟨false,102⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,34⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,69975425354483⟩,⟨false,70100080877240⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z81D
