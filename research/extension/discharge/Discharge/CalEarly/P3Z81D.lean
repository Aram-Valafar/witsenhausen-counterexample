import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z81D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553615345009⟩
def d1 : SN := ⟨false,233550055875⟩
def BA : BandData :=
    ⟨⟨true,4140175436704⟩, 133259493837,
    ![⟨⟨false,1095082744538⟩,⟨false,1095638950106⟩⟩,
      ⟨⟨true,85512840617⟩,⟨true,85349455156⟩⟩, ⟨⟨false,8269274953⟩,⟨false,8292368127⟩⟩,
      ⟨⟨true,802110510⟩,⟨true,799006999⟩⟩, ⟨⟨false,82789631⟩,⟨false,83182588⟩⟩,
      ⟨⟨true,8558334⟩,⟨true,8508693⟩⟩, ⟨⟨false,912094⟩,⟨false,918307⟩⟩,
      ⟨⟨true,97558⟩,⟨true,96682⟩⟩, ⟨⟨false,10534⟩,⟨false,10755⟩⟩,
      ⟨⟨true,1221⟩,⟨true,1077⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099236728510⟩,⟨false,1099786595790⟩⟩,
      ⟨⟨true,85914535859⟩,⟨true,85750454951⟩⟩, ⟨⟨false,8310826462⟩,⟨false,8334031807⟩⟩,
      ⟨⟨true,806397517⟩,⟨true,803277815⟩⟩, ⟨⟨false,83247482⟩,⟨false,83642593⟩⟩,
      ⟨⟨true,8607180⟩,⟨true,8557256⟩⟩, ⟨⟨false,917409⟩,⟨false,923658⟩⟩,
      ⟨⟨true,98138⟩,⟨true,97256⟩⟩, ⟨⟨false,10597⟩,⟨false,10819⟩⟩,
      ⟨⟨true,1228⟩,⟨true,1083⟩⟩, ⟨⟨false,78⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,89⟩⟩, ⟨⟨true,67⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4140175436704⟩, 129871139759,
    ![⟨⟨false,1093917386728⟩,⟨false,1096063383356⟩⟩,
      ⟨⟨true,94506498132⟩,⟨true,94145160717⟩⟩, ⟨⟨false,8996721033⟩,⟨false,9045379311⟩⟩,
      ⟨⟨true,888127712⟩,⟨true,881936866⟩⟩, ⟨⟨false,89230705⟩,⟨false,89994008⟩⟩,
      ⟨⟨true,9231161⟩,⟨true,9138479⟩⟩, ⟨⟨false,952260⟩,⟨false,963429⟩⟩,
      ⟨⟨true,101264⟩,⟨true,99882⟩⟩, ⟨⟨false,10579⟩,⟨false,10797⟩⟩,
      ⟨⟨true,1178⟩,⟨true,1097⟩⟩, ⟨⟨false,98⟩,⟨false,163⟩⟩, ⟨⟨true,43⟩,⟨false,20⟩⟩],
    ![⟨⟨false,1098441492117⟩,⟨false,1100582805994⟩⟩,
      ⟨⟨true,94951025288⟩,⟨true,94587963527⟩⟩, ⟨⟨false,9041524237⟩,⟨false,9090427993⟩⟩,
      ⟨⟨true,892748939⟩,⟨true,886525602⟩⟩, ⟨⟨false,89708897⟩,⟨false,90476330⟩⟩,
      ⟨⟨true,9281847⟩,⟨true,9188652⟩⟩, ⟨⟨false,957585⟩,⟨false,968817⟩⟩,
      ⟨⟨true,101840⟩,⟨true,100449⟩⟩, ⟨⟨false,10640⟩,⟨false,10858⟩⟩,
      ⟨⟨true,1184⟩,⟨true,1104⟩⟩, ⟨⟨false,99⟩,⟨false,164⟩⟩, ⟨⟨true,43⟩,⟨false,20⟩⟩,
      ⟨⟨true,21⟩,⟨false,42⟩⟩, ⟨⟨true,31⟩,⟨false,31⟩⟩, ⟨⟨true,21⟩,⟨false,41⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,624338940081554⟩,⟨false,626466652226230⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z81D
