import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z103D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526495940023⟩
def d1 : SN := ⟨false,221587034239⟩
def BA : BandData :=
    ⟨⟨true,3895692905298⟩, 130342801019,
    ![⟨⟨false,1096028757431⟩,⟨false,1096508791558⟩⟩,
      ⟨⟨true,63854700723⟩,⟨true,63681162428⟩⟩, ⟨⟨false,6460451620⟩,⟨false,6481739139⟩⟩,
      ⟨⟨true,542869300⟩,⟨true,540027688⟩⟩, ⟨⟨false,58259749⟩,⟨false,58595703⟩⟩,
      ⟨⟨true,5407852⟩,⟨true,5365159⟩⟩, ⟨⟨false,597745⟩,⟨false,602846⟩⟩,
      ⟨⟨true,58308⟩,⟨true,57573⟩⟩, ⟨⟨false,6501⟩,⟨false,6694⟩⟩, ⟨⟨true,719⟩,⟨true,584⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099274633776⟩,⟨false,1099748672870⟩⟩,
      ⟨⟨true,64126414394⟩,⟨true,63952245284⟩⟩, ⟨⟨false,6489693410⟩,⟨false,6511075283⟩⟩,
      ⟨⟨true,545576854⟩,⟨true,542721137⟩⟩, ⟨⟨false,58559831⟩,⟨false,58897565⟩⟩,
      ⟨⟨true,5437022⟩,⟨true,5394094⟩⟩, ⟨⟨false,601036⟩,⟨false,606163⟩⟩,
      ⟨⟨true,58636⟩,⟨true,57896⟩⟩, ⟨⟨false,6538⟩,⟨false,6732⟩⟩, ⟨⟨true,723⟩,⟨true,587⟩⟩,
      ⟨⟨false,26⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3895692905298⟩, 133328992761,
    ![⟨⟨false,1094932707173⟩,⟨false,1095759075410⟩⟩,
      ⟨⟨true,85813734796⟩,⟨true,85616492323⟩⟩, ⟨⟨false,8296713627⟩,⟨false,8324890279⟩⟩,
      ⟨⟨true,806482869⟩,⟨true,802687679⟩⟩, ⟨⟨false,83173834⟩,⟨false,83661984⟩⟩,
      ⟨⟨true,8617313⟩,⟨true,8555085⟩⟩, ⟨⟨false,917023⟩,⟨false,924851⟩⟩,
      ⟨⟨true,98320⟩,⟨true,97289⟩⟩, ⟨⟨false,10624⟩,⟨false,10806⟩⟩,
      ⟨⟨true,1199⟩,⟨true,1119⟩⟩, ⟨⟨false,103⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099100903929⟩,⟨false,1099922505107⟩⟩,
      ⟨⟨true,86217580538⟩,⟨true,86019381697⟩⟩, ⟨⟨false,8338462398⟩,⟨false,8366789970⟩⟩,
      ⟨⟨true,810798985⟩,⟨true,806982244⟩⟩, ⟨⟨false,83634198⟩,⟨false,84125235⟩⟩,
      ⟨⟨true,8666549⟩,⟨true,8603944⟩⟩, ⟨⟨false,922371⟩,⟨false,930248⟩⟩,
      ⟨⟨true,98905⟩,⟨true,97867⟩⟩, ⟨⟨false,10687⟩,⟨false,10871⟩⟩,
      ⟨⟨true,1206⟩,⟨true,1127⟩⟩, ⟨⟨false,104⟩,⟨false,172⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,71659276760040⟩,⟨false,71787407303202⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z103D
