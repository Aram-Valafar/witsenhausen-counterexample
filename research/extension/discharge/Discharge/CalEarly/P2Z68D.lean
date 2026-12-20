import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z68D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526650139350⟩
def d1 : SN := ⟨false,221351154228⟩
def BA : BandData :=
    ⟨⟨true,3891479066959⟩, 130303311408,
    ![⟨⟨false,1096046628301⟩,⟨false,1096521492281⟩⟩,
      ⟨⟨true,63368633652⟩,⟨true,63200168941⟩⟩, ⟨⟨false,6430357146⟩,⟨false,6450879846⟩⟩,
      ⟨⟨true,537931989⟩,⟨true,535188599⟩⟩, ⟨⟨false,57884591⟩,⟨false,58207865⟩⟩,
      ⟨⟨true,5353312⟩,⟨true,5312159⟩⟩, ⟨⟨false,593259⟩,⟨false,598167⟩⟩,
      ⟨⟨true,57676⟩,⟨true,56961⟩⟩, ⟨⟨false,6445⟩,⟨false,6637⟩⟩, ⟨⟨true,711⟩,⟨true,577⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099277058057⟩,⟨false,1099746247548⟩⟩,
      ⟨⟨true,63637898411⟩,⟨true,63468799115⟩⟩, ⟨⟨false,6459408301⟩,⟨false,6480023992⟩⟩,
      ⟨⟨true,540612444⟩,⟨true,537855222⟩⟩, ⟨⟨false,58182397⟩,⟨false,58507400⟩⟩,
      ⟨⟨true,5382169⟩,⟨true,5340783⟩⟩, ⟨⟨false,596521⟩,⟨false,601458⟩⟩,
      ⟨⟨true,58000⟩,⟨true,57283⟩⟩, ⟨⟨false,6482⟩,⟨false,6674⟩⟩, ⟨⟨true,714⟩,⟨true,580⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3891479066959⟩, 133251794702,
    ![⟨⟨false,1094956546267⟩,⟨false,1095774303096⟩⟩,
      ⟨⟨true,85449326684⟩,⟨true,85253888809⟩⟩, ⟨⟨false,8257940846⟩,⟨false,8285808757⟩⟩,
      ⟨⟨true,801193068⟩,⟨true,797442637⟩⟩, ⟨⟨false,82603731⟩,⟨false,83085629⟩⟩,
      ⟨⟨true,8546319⟩,⟨true,8484922⟩⟩, ⟨⟨false,909265⟩,⟨false,916983⟩⟩,
      ⟨⟨true,97372⟩,⟨true,96354⟩⟩, ⟨⟨false,10518⟩,⟨false,10700⟩⟩,
      ⟨⟨true,1186⟩,⟨true,1106⟩⟩, ⟨⟨false,101⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099105192063⟩,⟨false,1099918213784⟩⟩,
      ⟨⟨true,85850523822⟩,⟨true,85654141697⟩⟩, ⟨⟨false,8299403027⟩,⟨false,8327419857⟩⟩,
      ⟨⟨true,805473633⟩,⟨true,801701941⟩⟩, ⟨⟨false,83060199⟩,⟨false,83544939⟩⟩,
      ⟨⟨true,8595081⟩,⟨true,8533310⟩⟩, ⟨⟨false,914557⟩,⟨false,922325⟩⟩,
      ⟨⟨true,97951⟩,⟨true,96926⟩⟩, ⟨⟨false,10582⟩,⟨false,10765⟩⟩,
      ⟨⟨true,1194⟩,⟨true,1113⟩⟩, ⟨⟨false,101⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,34⟩,⟨false,33⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,69000913036137⟩,⟨false,69123563349219⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z68D
