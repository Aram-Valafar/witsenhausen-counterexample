import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z45D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526665063186⟩
def d1 : SN := ⟨false,221195860049⟩
def BA : BandData :=
    ⟨⟨true,3888723693337⟩, 130278100732,
    ![⟨⟨false,1096058174999⟩,⟨false,1096529932723⟩⟩,
      ⟨⟨true,63048167859⟩,⟨true,62882306723⟩⟩, ⟨⟨false,6410640237⟩,⟨false,6430762333⟩⟩,
      ⟨⟨true,534694286⟩,⟨true,532002318⟩⟩, ⟨⟨false,57639118⟩,⟨false,57955691⟩⟩,
      ⟨⟨true,5317670⟩,⟨true,5277325⟩⟩, ⟨⟨false,590324⟩,⟨false,595133⟩⟩,
      ⟨⟨true,57263⟩,⟨true,56561⟩⟩, ⟨⟨false,6409⟩,⟨false,6600⟩⟩, ⟨⟨true,707⟩,⟨true,572⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099278534038⟩,⟨false,1099744770939⟩⟩,
      ⟨⟨true,63315822637⟩,⟨true,63149326421⟩⟩, ⟨⟨false,6439567067⟩,⟨false,6459781267⟩⟩,
      ⟨⟨true,537356989⟩,⟨true,534651356⟩⟩, ⟨⟨false,57935440⟩,⟨false,58253719⟩⟩,
      ⟨⟨true,5346318⟩,⟨true,5305747⟩⟩, ⟨⟨false,593568⟩,⟨false,598403⟩⟩,
      ⟨⟨true,57587⟩,⟨true,56879⟩⟩, ⟨⟨false,6446⟩,⟨false,6637⟩⟩, ⟨⟨true,710⟩,⟨true,576⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3888723693337⟩, 133201954854,
    ![⟨⟨false,1094971944033⟩,⟨false,1095784496292⟩⟩,
      ⟨⟨true,85209339772⟩,⟨true,85014063948⟩⟩, ⟨⟨false,8232448276⟩,⟨false,8260277359⟩⟩,
      ⟨⟨true,797735717⟩,⟨true,793991934⟩⟩, ⟨⟨false,82229765⟩,⟨false,82710533⟩⟩,
      ⟨⟨true,8500109⟩,⟨true,8438879⟩⟩, ⟨⟨false,904182⟩,⟨false,911877⟩⟩,
      ⟨⟨true,96757⟩,⟨true,95743⟩⟩, ⟨⟨false,10451⟩,⟨false,10632⟩⟩,
      ⟨⟨true,1178⟩,⟨true,1097⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,46⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099107828216⟩,⟨false,1099915575687⟩⟩,
      ⟨⟨true,85608798095⟩,⟨true,85412589492⟩⟩, ⟨⟨false,8273723167⟩,⟨false,8301699881⟩⟩,
      ⟨⟨true,801993063⟩,⟨true,798228171⟩⟩, ⟨⟨false,82683684⟩,⟨false,83167278⟩⟩,
      ⟨⟨true,8548563⟩,⟨true,8486961⟩⟩, ⟨⟨false,909441⟩,⟨false,917185⟩⟩,
      ⟨⟨true,97331⟩,⟨true,96310⟩⟩, ⟨⟨false,10513⟩,⟨false,10696⟩⟩,
      ⟨⟨true,1185⟩,⟨true,1104⟩⟩, ⟨⟨false,101⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,67313122793486⟩,⟨false,67432357957526⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z45D
