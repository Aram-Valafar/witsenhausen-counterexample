import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z11D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553519325936⟩
def d1 : SN := ⟨false,232986686271⟩
def BA : BandData :=
    ⟨⟨true,4132832986950⟩, 133116451111,
    ![⟨⟨false,1095122079468⟩,⟨false,1095671929692⟩⟩,
      ⟨⟨true,84830747432⟩,⟨true,84672406001⟩⟩, ⟨⟨false,8197684701⟩,⟨false,8219877366⟩⟩,
      ⟨⟨true,792288900⟩,⟨true,789314559⟩⟩, ⟨⟨false,81742110⟩,⟨false,82117379⟩⟩,
      ⟨⟨true,8427056⟩,⟨true,8379709⟩⟩, ⟨⟨false,897884⟩,⟨false,903804⟩⟩,
      ⟨⟨true,95810⟩,⟨true,94969⟩⟩, ⟨⟨false,10341⟩,⟨false,10561⟩⟩,
      ⟨⟨true,1199⟩,⟨true,1052⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099239732819⟩,⟨false,1099783589986⟩⟩,
      ⟨⟨true,85227547938⟩,⟨true,85068511480⟩⟩, ⟨⟨false,8238707444⟩,⟨false,8261009920⟩⟩,
      ⟨⟨true,796510389⟩,⟨true,793520333⟩⟩, ⟨⟨false,82192798⟩,⟨false,82570146⟩⟩,
      ⟨⟨true,8475029⟩,⟨true,8427410⟩⟩, ⟨⟨false,903104⟩,⟨false,909056⟩⟩,
      ⟨⟨true,96379⟩,⟨true,95533⟩⟩, ⟨⟨false,10404⟩,⟨false,10624⟩⟩,
      ⟨⟨true,1206⟩,⟨true,1058⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,69⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4132832986950⟩, 135004450101,
    ![⟨⟨false,1093493225660⟩,⟨false,1095663288554⟩⟩,
      ⟨⟨true,99023895278⟩,⟨true,98645113484⟩⟩, ⟨⟨false,9814649593⟩,⟨false,9867772123⟩⟩,
      ⟨⟨true,1009467106⟩,⟨true,1002436489⟩⟩, ⟨⟨false,105480387⟩,⟨false,106382113⟩⟩,
      ⟨⟨true,11355125⟩,⟨true,11241298⟩⟩, ⟨⟨false,1217695⟩,⟨false,1231940⟩⟩,
      ⟨⟨true,134663⟩,⟨true,132852⟩⟩, ⟨⟨false,14634⟩,⟨false,14906⟩⟩,
      ⟨⟨true,1678⟩,⟨true,1594⟩⟩, ⟨⟨false,160⟩,⟨false,221⟩⟩, ⟨⟨true,48⟩,⟨false,10⟩⟩],
    ![⟨⟨false,1098429585221⟩,⟨false,1100594736231⟩⟩,
      ⟨⟨true,99529234813⟩,⟨true,99148551943⟩⟩, ⟨⟨false,9867626315⟩,⟨false,9921032935⟩⟩,
      ⟨⟨true,1015152572⟩,⟨true,1008082673⟩⟩, ⟨⟨false,106092036⟩,⟨false,106998970⟩⟩,
      ⟨⟨true,11422545⟩,⟨true,11308044⟩⟩, ⟨⟨false,1225058⟩,⟨false,1239388⟩⟩,
      ⟨⟨true,135490⟩,⟨true,133667⟩⟩, ⟨⟨false,14725⟩,⟨false,14999⟩⟩,
      ⟨⟨true,1688⟩,⟨true,1605⟩⟩, ⟨⟨false,161⟩,⟨false,222⟩⟩, ⟨⟨true,49⟩,⟨false,10⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,572743902539319⟩,⟨false,574692989077996⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z11D
