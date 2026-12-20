import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z24D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929468658353⟩
def d1 : SN := ⟨false,210893899039⟩
def BA : BandData :=
    ⟨⟨true,3705985325683⟩, 129122483921,
    ![⟨⟨false,1096668759416⟩,⟨false,1097187012110⟩⟩,
      ⟨⟨true,33855831105⟩,⟨true,33676589564⟩⟩, ⟨⟨false,5147994070⟩,⟨false,5165661328⟩⟩,
      ⟨⟨true,272731001⟩,⟨true,270127308⟩⟩, ⟨⟨false,42563867⟩,⟨false,42837963⟩⟩,
      ⟨⟨true,2628868⟩,⟨true,2589598⟩⟩, ⟨⟨false,415907⟩,⟨false,420238⟩⟩,
      ⟨⟨true,27696⟩,⟨true,27030⟩⟩, ⟨⟨false,4376⟩,⟨false,4523⟩⟩, ⟨⟨true,351⟩,⟨true,253⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254983304⟩,⟨false,1099768332167⟩⟩,
      ⟨⟨true,33992195112⟩,⟨true,33812307887⟩⟩, ⟨⟨false,5169359090⟩,⟨false,5187101863⟩⟩,
      ⟨⟨true,274045983⟩,⟨true,271428407⟩⟩, ⟨⟨false,42772674⟩,⟨false,43048337⟩⟩,
      ⟨⟨true,2642708⟩,⟨true,2603197⟩⟩, ⟨⟨false,418120⟩,⟨false,422479⟩⟩,
      ⟨⟨true,27851⟩,⟨true,27180⟩⟩, ⟨⟨false,4399⟩,⟨false,4547⟩⟩, ⟨⟨true,353⟩,⟨true,255⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3705985325683⟩, 130270119655,
    ![⟨⟨false,1095802383637⟩,⟨false,1096801501911⟩⟩,
      ⟨⟨true,62846326197⟩,⟨true,62632356914⟩⟩, ⟨⟨false,6391248503⟩,⟨false,6419401869⟩⟩,
      ⟨⟨true,532713518⟩,⟨true,528991716⟩⟩, ⟨⟨false,57347669⟩,⟨false,57813306⟩⟩,
      ⟨⟨true,5296831⟩,⟨true,5236826⟩⟩, ⟨⟨false,586015⟩,⟨false,593480⟩⟩,
      ⟨⟨true,57008⟩,⟨true,56014⟩⟩, ⟨⟨false,6371⟩,⟨false,6546⟩⟩, ⟨⟨true,674⟩,⟨true,596⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099013119924⟩,⟨false,1100010361749⟩⟩,
      ⟨⟨true,63112918875⟩,⟨true,62897934538⟩⟩, ⟨⟨false,6420036545⟩,⟨false,6448341854⟩⟩,
      ⟨⟨true,535364907⟩,⟨true,531621288⟩⟩, ⟨⟨false,57641919⟩,⟨false,58110416⟩⟩,
      ⟨⟨true,5325358⟩,⟨true,5264970⟩⟩, ⟨⟨false,589229⟩,⟨false,596742⟩⟩,
      ⟨⟨true,57330⟩,⟨true,56328⟩⟩, ⟨⟨false,6408⟩,⟨false,6584⟩⟩, ⟨⟨true,677⟩,⟨true,600⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10959308622321⟩,⟨false,10984716245561⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z24D
