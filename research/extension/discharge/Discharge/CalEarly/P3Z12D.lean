import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z12D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553525672964⟩
def d1 : SN := ⟨false,232994764306⟩
def BA : BandData :=
    ⟨⟨true,4132937399293⟩, 133118452520,
    ![⟨⟨false,1095121529225⟩,⟨false,1095671450089⟩⟩,
      ⟨⟨true,84840514121⟩,⟨true,84682149463⟩⟩, ⟨⟨false,8198708319⟩,⟨false,8220906007⟩⟩,
      ⟨⟨true,792428350⟩,⟨true,789453251⟩⟩, ⟨⟨false,81757051⟩,⟨false,82132431⟩⟩,
      ⟨⟨true,8428913⟩,⟨true,8381549⟩⟩, ⟨⟨false,898087⟩,⟨false,904006⟩⟩,
      ⟨⟨true,95834⟩,⟨true,94994⟩⟩, ⟨⟨false,10344⟩,⟨false,10563⟩⟩,
      ⟨⟨true,1199⟩,⟨true,1052⟩⟩, ⟨⟨false,73⟩,⟨false,211⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099239698176⟩,⟨false,1099783624646⟩⟩,
      ⟨⟨true,85237384484⟩,⟨true,85078324620⟩⟩, ⟨⟨false,8239738568⟩,⟨false,8262046101⟩⟩,
      ⟨⟨true,796650770⟩,⟨true,793659951⟩⟩, ⟨⟨false,82207841⟩,⟨false,82585301⟩⟩,
      ⟨⟨true,8476897⟩,⟨true,8429261⟩⟩, ⟨⟨false,903307⟩,⟨false,909262⟩⟩,
      ⟨⟨true,96404⟩,⟨true,95557⟩⟩, ⟨⟨false,10407⟩,⟨false,10627⟩⟩,
      ⟨⟨true,1206⟩,⟨true,1058⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4132937399293⟩, 134930988671,
    ![⟨⟨false,1093499445526⟩,⟨false,1095669116016⟩⟩,
      ⟨⟨true,98959320639⟩,⟨true,98580852475⟩⟩, ⟨⟨false,9802702248⟩,⟨false,9855748335⟩⟩,
      ⟨⟨true,1007657250⟩,⟨true,1000640787⟩⟩, ⟨⟨false,105233453⟩,⟨false,106132854⟩⟩,
      ⟨⟨true,11322199⟩,⟨true,11208729⟩⟩, ⟨⟨false,1213505⟩,⟨false,1227698⟩⟩,
      ⟨⟨true,134126⟩,⟨true,132322⟩⟩, ⟨⟨false,14568⟩,⟨false,14838⟩⟩,
      ⟨⟨true,1669⟩,⟨true,1586⟩⟩, ⟨⟨false,159⟩,⟨false,220⟩⟩, ⟨⟨true,48⟩,⟨false,10⟩⟩],
    ![⟨⟨false,1098429776845⟩,⟨false,1100594544229⟩⟩,
      ⟨⟨true,99463753505⟩,⟨true,99083386628⟩⟩, ⟨⟨false,9855554687⟩,⟨false,9908884279⟩⟩,
      ⟨⟨true,1013326222⟩,⟨true,1006270584⟩⟩, ⟨⟨false,105842996⟩,⟨false,106747586⟩⟩,
      ⟨⟨true,11389350⟩,⟨true,11275208⟩⟩, ⟨⟨false,1220835⟩,⟨false,1235113⟩⟩,
      ⟨⟨true,134948⟩,⟨true,133133⟩⟩, ⟨⟨false,14659⟩,⟨false,14931⟩⟩,
      ⟨⟨true,1680⟩,⟨true,1596⟩⟩, ⟨⟨false,160⟩,⟨false,221⟩⟩, ⟨⟨true,49⟩,⟨false,10⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,573447385016786⟩,⟨false,575398866997538⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z12D
