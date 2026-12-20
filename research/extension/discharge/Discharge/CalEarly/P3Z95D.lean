import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z95D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553550261904⟩
def d1 : SN := ⟨false,233662205516⟩
def BA : BandData :=
    ⟨⟨true,4141652000823⟩, 133288999474,
    ![⟨⟨false,1095074607884⟩,⟨false,1095632576030⟩⟩,
      ⟨⟨true,85649051828⟩,⟨true,85483465573⟩⟩, ⟨⟨false,8283546581⟩,⟨false,8307012133⟩⟩,
      ⟨⟨true,804093450⟩,⟨true,800937335⟩⟩, ⟨⟨false,82998968⟩,⟨false,83398979⟩⟩,
      ⟨⟨true,8585001⟩,⟨true,8534451⟩⟩, ⟨⟨false,914938⟩,⟨false,921264⟩⟩,
      ⟨⟨true,97915⟩,⟨true,97024⟩⟩, ⟨⟨false,10573⟩,⟨false,10795⟩⟩,
      ⟨⟨true,1225⟩,⟨true,1081⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩],
    ![⟨⟨false,1099235929153⟩,⟨false,1099787395547⟩⟩,
      ⟨⟨true,86051726590⟩,⟨true,85885449014⟩⟩, ⟨⟨false,8325204641⟩,⟨false,8348782855⟩⟩,
      ⟨⟨true,808393678⟩,⟨true,805221228⟩⟩, ⟨⟨false,83458265⟩,⟨false,83860453⟩⟩,
      ⟨⟨true,8634024⟩,⟨true,8583190⟩⟩, ⟨⟨false,920273⟩,⟨false,926635⟩⟩,
      ⟨⟨true,98497⟩,⟨true,97601⟩⟩, ⟨⟨false,10637⟩,⟨false,10859⟩⟩,
      ⟨⟨true,1232⟩,⟨true,1088⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4141652000823⟩, 128846893537,
    ![⟨⟨false,1093999285682⟩,⟨false,1096141681675⟩⟩,
      ⟨⟨true,93604004857⟩,⟨true,93244605059⟩⟩, ⟨⟨false,8837581057⟩,⟨false,8885628246⟩⟩,
      ⟨⟨true,865143454⟩,⟨true,859076143⟩⟩, ⟨⟨false,86223828⟩,⟨false,86966135⟩⟩,
      ⟨⟨true,8848270⟩,⟨true,8758830⟩⟩, ⟨⟨false,905495⟩,⟨false,916193⟩⟩,
      ⟨⟨true,95532⟩,⟨true,94213⟩⟩, ⟨⟨false,9898⟩,⟨false,10108⟩⟩, ⟨⟨true,1096⟩,⟨true,1016⟩⟩,
      ⟨⟨false,88⟩,⟨false,154⟩⟩, ⟨⟨true,43⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1098443322673⟩,⟨false,1100580971873⟩⟩,
      ⟨⟨true,94037003374⟩,⟨true,93675918490⟩⟩, ⟨⟨false,8880873270⟩,⟨false,8929158774⟩⟩,
      ⟨⟨true,869572744⟩,⟨true,863474118⟩⟩, ⟨⟨false,86678523⟩,⟨false,87424782⟩⟩,
      ⟨⟨true,8896082⟩,⟨true,8806155⟩⟩, ⟨⟨false,910479⟩,⟨false,921236⟩⟩,
      ⟨⟨true,96065⟩,⟨true,94740⟩⟩, ⟨⟨false,9955⟩,⟨false,10165⟩⟩, ⟨⟨true,1103⟩,⟨true,1022⟩⟩,
      ⟨⟨false,89⟩,⟨false,155⟩⟩, ⟨⟨true,43⟩,⟨false,21⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,635253697841924⟩,⟨false,637420267221143⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z95D
