import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z38D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526655965281⟩
def d1 : SN := ⟨false,221148552144⟩
def BA : BandData :=
    ⟨⟨true,3887887269390⟩, 130270757237,
    ![⟨⟨false,1096061576755⟩,⟨false,1096532593062⟩⟩,
      ⟨⟨true,62950700185⟩,⟨true,62785067988⟩⟩, ⟨⟨false,6404619243⟩,⟨false,6424696630⟩⟩,
      ⟨⟨true,533713962⟩,⟨true,531027813⟩⟩, ⟨⟨false,57564110⟩,⟨false,57879860⟩⟩,
      ⟨⟨true,5306910⟩,⟨true,5266667⟩⟩, ⟨⟨false,589427⟩,⟨false,594223⟩⟩,
      ⟨⟨true,57139⟩,⟨true,56437⟩⟩, ⟨⟨false,6398⟩,⟨false,6589⟩⟩, ⟨⟨true,706⟩,⟨true,570⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099278898668⟩,⟨false,1099744406155⟩⟩,
      ⟨⟨true,63217864212⟩,⟨true,63051598335⟩⟩, ⟨⟨false,6433508382⟩,⟨false,6453677612⟩⟩,
      ⟨⟨true,536371275⟩,⟨true,533671497⟩⟩, ⟨⟨false,57859985⟩,⟨false,58177432⟩⟩,
      ⟨⟨true,5335499⟩,⟨true,5295028⟩⟩, ⟨⟨false,592667⟩,⟨false,597490⟩⟩,
      ⟨⟨true,57462⟩,⟨true,56755⟩⟩, ⟨⟨false,6435⟩,⟨false,6627⟩⟩, ⟨⟨true,709⟩,⟨true,574⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3887887269390⟩, 133187237357,
    ![⟨⟨false,1094976467303⟩,⟨false,1095787755945⟩⟩,
      ⟨⟨true,85136520416⟩,⟨true,84940510103⟩⟩, ⟨⟨false,8224636570⟩,⟨false,8252579091⟩⟩,
      ⟨⟨true,796693121⟩,⟨true,792934027⟩⟩, ⟨⟨false,82115132⟩,⟨false,82597823⟩⟩,
      ⟨⟨true,8486227⟩,⟨true,8424758⟩⟩, ⟨⟨false,902624⟩,⟨false,910347⟩⟩,
      ⟨⟨true,96573⟩,⟨true,95555⟩⟩, ⟨⟨false,10430⟩,⟨false,10611⟩⟩,
      ⟨⟨true,1176⟩,⟨true,1095⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,46⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099108498503⟩,⟨false,1099914904908⟩⟩,
      ⟨⟨true,85535448743⟩,⟨true,85338511861⟩⟩, ⟨⟨false,8265854618⟩,⟨false,8293944393⟩⟩,
      ⟨⟨true,800943435⟩,⟨true,797163246⟩⟩, ⟨⟨false,82568277⟩,⟨false,83053793⟩⟩,
      ⟨⟨true,8534586⟩,⟨true,8472747⟩⟩, ⟨⟨false,907873⟩,⟨false,915645⟩⟩,
      ⟨⟨true,97146⟩,⟨true,96121⟩⟩, ⟨⟨false,10493⟩,⟨false,10675⟩⟩,
      ⟨⟨true,1183⟩,⟨true,1102⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,66808485902318⟩,⟨false,66926738658578⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z38D
