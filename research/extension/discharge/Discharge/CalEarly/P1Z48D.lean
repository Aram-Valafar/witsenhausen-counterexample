import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z48D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929476631642⟩
def d1 : SN := ⟨false,211063833501⟩
def BA : BandData :=
    ⟨⟨true,3709002464944⟩, 129137062152,
    ![⟨⟨false,1096657581149⟩,⟨false,1097179194088⟩⟩,
      ⟨⟨true,34542372964⟩,⟨true,34359261466⟩⟩, ⟨⟨false,5166664658⟩,⟨false,5184853535⟩⟩,
      ⟨⟨true,278444379⟩,⟨true,275778098⟩⟩, ⟨⟨false,42776787⟩,⟨false,43058857⟩⟩,
      ⟨⟨true,2684905⟩,⟨true,2644713⟩⟩, ⟨⟨false,418266⟩,⟨false,422717⟩⟩,
      ⟨⟨true,28294⟩,⟨true,27611⟩⟩, ⟨⟨false,4403⟩,⟨false,4552⟩⟩, ⟨⟨true,358⟩,⟨true,259⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099253362266⟩,⟨false,1099769953965⟩⟩,
      ⟨⟨true,34681588421⟩,⟨true,34497823937⟩⟩, ⟨⟨false,5188137469⟩,⟨false,5206403753⟩⟩,
      ⟨⟨true,279787341⟩,⟨true,277106931⟩⟩, ⟨⟨false,42986787⟩,⟨false,43270467⟩⟩,
      ⟨⟨true,2699042⟩,⟨true,2658604⟩⟩, ⟨⟨false,420494⟩,⟨false,424971⟩⟩,
      ⟨⟨true,28450⟩,⟨true,27764⟩⟩, ⟨⟨false,4427⟩,⟨false,4575⟩⟩, ⟨⟨true,360⟩,⟨true,261⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709002464944⟩, 130309697051,
    ![⟨⟨false,1095778299136⟩,⟨false,1096791826383⟩⟩,
      ⟨⟨true,63387652561⟩,⟨true,63174215728⟩⟩, ⟨⟨false,6424955778⟩,⟨false,6453064480⟩⟩,
      ⟨⟨true,538152440⟩,⟨true,534433065⟩⟩, ⟨⟨false,57767813⟩,⟨false,58233655⟩⟩,
      ⟨⟨true,5356451⟩,⟨true,5296382⟩⟩, ⟨⟨false,591042⟩,⟨false,598519⟩⟩,
      ⟨⟨true,57696⟩,⟨true,56699⟩⟩, ⟨⟨false,6433⟩,⟨false,6608⟩⟩, ⟨⟨true,681⟩,⟨true,605⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099005798462⟩,⟨false,1100017689903⟩⟩,
      ⟨⟨true,63656988374⟩,⟨true,63442506165⟩⟩, ⟨⟨false,6453953175⟩,⟨false,6482216691⟩⟩,
      ⟨⟨true,540833862⟩,⟨true,537092371⟩⟩, ⟨⟨false,58064570⟩,⟨false,58533309⟩⟩,
      ⟨⟨true,5385325⟩,⟨true,5324868⟩⟩, ⟨⟨false,594286⟩,⟨false,601812⟩⟩,
      ⟨⟨true,58023⟩,⟨true,57019⟩⟩, ⟨⟨false,6469⟩,⟨false,6645⟩⟩, ⟨⟨true,685⟩,⟨true,608⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11353631931031⟩,⟨false,11380082254980⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z48D
