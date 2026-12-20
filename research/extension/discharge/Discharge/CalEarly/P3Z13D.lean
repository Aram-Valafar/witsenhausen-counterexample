import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z13D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553531875092⟩
def d1 : SN := ⟨false,233002841493⟩
def BA : BandData :=
    ⟨⟨true,4133041825683⟩, 133120454470,
    ![⟨⟨false,1095120978900⟩,⟨false,1095670970444⟩⟩,
      ⟨⟨true,84850279439⟩,⟨true,84691891553⟩⟩, ⟨⟨false,8199732025⟩,⟨false,8221934733⟩⟩,
      ⟨⟨true,792567808⟩,⟨true,789591956⟩⟩, ⟨⟨false,81771997⟩,⟨false,82147486⟩⟩,
      ⟨⟨true,8430768⟩,⟨true,8383390⟩⟩, ⟨⟨false,898289⟩,⟨false,904211⟩⟩,
      ⟨⟨true,95860⟩,⟨true,95017⟩⟩, ⟨⟨false,10347⟩,⟨false,10566⟩⟩,
      ⟨⟨true,1199⟩,⟨true,1052⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099239663505⟩,⟨false,1099783659334⟩⟩,
      ⟨⟨true,85247219661⟩,⟨true,85088136391⟩⟩, ⟨⟨false,8240769782⟩,⟨false,8263082368⟩⟩,
      ⟨⟨true,796791157⟩,⟨true,793799578⟩⟩, ⟨⟨false,82222888⟩,⟨false,82600457⟩⟩,
      ⟨⟨true,8478765⟩,⟨true,8431114⟩⟩, ⟨⟨false,903512⟩,⟨false,909469⟩⟩,
      ⟨⟨true,96428⟩,⟨true,95582⟩⟩, ⟨⟨false,10410⟩,⟨false,10629⟩⟩,
      ⟨⟨true,1206⟩,⟨true,1059⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4133041825683⟩, 134857530075,
    ![⟨⟨false,1093505661517⟩,⟨false,1095674939395⟩⟩,
      ⟨⟨true,98894746193⟩,⟨true,98516591612⟩⟩, ⟨⟨false,9790762670⟩,⟨false,9843732376⟩⟩,
      ⟨⟨true,1005849621⟩,⟨true,998847292⟩⟩, ⟨⟨false,104986964⟩,⟨false,105884044⟩⟩,
      ⟨⟨true,11289351⟩,⟨true,11176236⟩⟩, ⟨⟨false,1209329⟩,⟨false,1223469⟩⟩,
      ⟨⟨true,133590⟩,⟨true,131793⟩⟩, ⟨⟨false,14502⟩,⟨false,14772⟩⟩,
      ⟨⟨true,1661⟩,⟨true,1578⟩⟩, ⟨⟨false,158⟩,⟨false,219⟩⟩, ⟨⟨true,48⟩,⟨false,10⟩⟩],
    ![⟨⟨false,1098429968535⟩,⟨false,1100594352162⟩⟩,
      ⟨⟨true,99398273506⟩,⟨true,99018222575⟩⟩, ⟨⟨false,9843491051⟩,⟨false,9896743677⟩⟩,
      ⟨⟨true,1011502137⟩,⟨true,1004460741⟩⟩, ⟨⟨false,105594404⟩,⟨false,106496658⟩⟩,
      ⟨⟨true,11356234⟩,⟨true,11242450⟩⟩, ⟨⟨false,1216625⟩,⟨false,1230851⟩⟩,
      ⟨⟨true,134409⟩,⟨true,132601⟩⟩, ⟨⟨false,14592⟩,⟨false,14863⟩⟩,
      ⟨⟨true,1671⟩,⟨true,1588⟩⟩, ⟨⟨false,159⟩,⟨false,220⟩⟩, ⟨⟨true,48⟩,⟨false,10⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,574151810380631⟩,⟨false,576105690041481⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z13D
