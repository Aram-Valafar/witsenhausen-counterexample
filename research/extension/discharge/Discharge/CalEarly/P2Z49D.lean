import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z49D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526667401829⟩
def d1 : SN := ⟨false,221222883870⟩
def BA : BandData :=
    ⟨⟨true,3889202104631⟩, 130282309104,
    ![⟨⟨false,1096056228876⟩,⟨false,1096528410971⟩⟩,
      ⟨⟨true,63103817440⟩,⟨true,62937825490⟩⟩, ⟨⟨false,6414084537⟩,⟨false,6434232191⟩⟩,
      ⟨⟨true,535254486⟩,⟨true,532559191⟩⟩, ⟨⟨false,57682043⟩,⟨false,57999088⟩⟩,
      ⟨⟨true,5323818⟩,⟨true,5283419⟩⟩, ⟨⟨false,590839⟩,⟨false,595656⟩⟩,
      ⟨⟨true,57335⟩,⟨true,56630⟩⟩, ⟨⟨false,6415⟩,⟨false,6607⟩⟩, ⟨⟨true,707⟩,⟨true,573⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099278325295⟩,⟨false,1099744979772⟩⟩,
      ⟨⟨true,63371752644⟩,⟨true,63205124828⟩⟩, ⟨⟨false,6443032938⟩,⟨false,6463272843⟩⟩,
      ⟨⟨true,537920271⟩,⟨true,535211285⟩⟩, ⟨⟨false,57978623⟩,⟨false,58297375⟩⟩,
      ⟨⟨true,5352503⟩,⟨true,5311876⟩⟩, ⟨⟨false,594086⟩,⟨false,598927⟩⟩,
      ⟨⟨true,57658⟩,⟨true,56951⟩⟩, ⟨⟨false,6453⟩,⟨false,6644⟩⟩, ⟨⟨true,711⟩,⟨true,577⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3889202104631⟩, 133210378664,
    ![⟨⟨false,1094969357684⟩,⟨false,1095782633086⟩⟩,
      ⟨⟨true,85250916141⟩,⟨true,85056059784⟩⟩, ⟨⟨false,8236914319⟩,⟨false,8264678538⟩⟩,
      ⟨⟨true,798331710⟩,⟨true,794596690⟩⟩, ⟨⟨false,82295340⟩,⟨false,82775007⟩⟩,
      ⟨⟨true,8508051⟩,⟨true,8446955⟩⟩, ⟨⟨false,905074⟩,⟨false,912753⟩⟩,
      ⟨⟨true,96862⟩,⟨true,95850⟩⟩, ⟨⟨false,10463⟩,⟨false,10644⟩⟩,
      ⟨⟨true,1180⟩,⟨true,1099⟩⟩, ⟨⟨false,100⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099107444615⟩,⟨false,1099915959570⟩⟩,
      ⟨⟨true,85650677437⟩,⟨true,85454884746⟩⟩, ⟨⟨false,8278221726⟩,⟨false,8306133791⟩⟩,
      ⟨⟨true,802593078⟩,⟨true,798836937⟩⟩, ⟨⟨false,82749703⟩,⟨false,83232196⟩⟩,
      ⟨⟨true,8556557⟩,⟨true,8495090⟩⟩, ⟨⟨false,910339⟩,⟨false,918066⟩⟩,
      ⟨⟨true,97437⟩,⟨true,96419⟩⟩, ⟨⟨false,10525⟩,⟨false,10708⟩⟩,
      ⟨⟨true,1187⟩,⟨true,1106⟩⟩, ⟨⟨false,101⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,67603368925616⟩,⟨false,67723169478524⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z49D
