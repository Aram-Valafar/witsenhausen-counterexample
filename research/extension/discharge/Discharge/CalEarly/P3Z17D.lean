import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z17D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553555235185⟩
def d1 : SN := ⟨false,233035141758⟩
def BA : BandData :=
    ⟨⟨true,4133459671581⟩, 133128467688,
    ![⟨⟨false,1095118777047⟩,⟨false,1095669051538⟩⟩,
      ⟨⟨true,84889327073⟩,⟨true,84730846183⟩⟩, ⟨⟨false,8203827712⟩,⟨false,8226050527⟩⟩,
      ⟨⟨true,793125732⟩,⟨true,790146854⟩⟩, ⟨⟨false,81831798⟩,⟨false,82207727⟩⟩,
      ⟨⟨true,8438195⟩,⟨true,8390757⟩⟩, ⟨⟨false,899098⟩,⟨false,905029⟩⟩,
      ⟨⟨true,95960⟩,⟨true,95115⟩⟩, ⟨⟨false,10357⟩,⟨false,10577⟩⟩,
      ⟨⟨true,1201⟩,⟨true,1054⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239524696⟩,⟨false,1099783798212⟩⟩,
      ⟨⟨true,85286546783⟩,⟨true,85127369796⟩⟩, ⟨⟨false,8244895519⟩,⟨false,8267228343⟩⟩,
      ⟨⟨true,797352800⟩,⟨true,794358179⟩⟩, ⟨⟨false,82283098⟩,⟨false,82661110⟩⟩,
      ⟨⟨true,8486239⟩,⟨true,8438532⟩⟩, ⟨⟨false,904327⟩,⟨false,910291⟩⟩,
      ⟨⟨true,96527⟩,⟨true,95680⟩⟩, ⟨⟨false,10421⟩,⟨false,10640⟩⟩,
      ⟨⟨true,1207⟩,⟨true,1060⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4133459671581⟩, 134563724252,
    ![⟨⟨false,1093530486643⟩,⟨false,1095698192725⟩⟩,
      ⟨⟨true,98636450494⟩,⟨true,98259549444⟩⟩, ⟨⟨false,9743081992⟩,⟨false,9795746841⟩⟩,
      ⟨⟨true,998641350⟩,⟨true,991695345⟩⟩, ⟨⟨false,104005434⟩,⟨false,104893279⟩⟩,
      ⟨⟨true,11158732⟩,⟨true,11047030⟩⟩, ⟨⟨false,1192744⟩,⟨false,1206677⟩⟩,
      ⟨⟨true,131467⟩,⟨true,129698⟩⟩, ⟨⟨false,14240⟩,⟨false,14506⟩⟩,
      ⟨⟨true,1628⟩,⟨true,1545⟩⟩, ⟨⟨false,153⟩,⟨false,215⟩⟩, ⟨⟨true,48⟩,⟨false,11⟩⟩],
    ![⟨⟨false,1098430736122⟩,⟨false,1100593583063⟩⟩,
      ⟨⟨true,99136366771⟩,⟨true,98757578811⟩⟩, ⟨⟨false,9795316374⟩,⟨false,9848261817⟩⟩,
      ⟨⟨true,1004228432⟩,⟨true,997243788⟩⟩, ⟨⟨false,104604533⟩,⟨false,105497480⟩⟩,
      ⟨⟨true,11224551⟩,⟨true,11112191⟩⟩, ⟨⟨false,1199908⟩,⟨false,1213926⟩⟩,
      ⟨⟨true,132269⟩,⟨true,130490⟩⟩, ⟨⟨false,14328⟩,⟨false,14596⟩⟩,
      ⟨⟨true,1638⟩,⟨true,1555⟩⟩, ⟨⟨false,155⟩,⟨false,216⟩⟩, ⟨⟨true,48⟩,⟨false,11⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,576978962131569⟩,⟨false,578942468835416⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z17D
