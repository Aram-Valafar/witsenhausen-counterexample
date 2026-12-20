import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z107D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553472276949⟩
def d1 : SN := ⟨false,233758189937⟩
def BA : BandData :=
    ⟨⟨true,4142919736321⟩, 133314373671,
    ![⟨⟨false,1095067624483⟩,⟨false,1095627108387⟩⟩,
      ⟨⟨true,85765593495⟩,⟨true,85598120083⟩⟩, ⟨⟨false,8295792198⟩,⟨false,8319577611⟩⟩,
      ⟨⟨true,805794600⟩,⟨true,802593253⟩⟩, ⟨⟨false,83178815⟩,⟨false,83584891⟩⟩,
      ⟨⟨true,8607911⟩,⟨true,8556581⟩⟩, ⟨⟨false,917384⟩,⟨false,923809⟩⟩,
      ⟨⟨true,98222⟩,⟨true,97320⟩⟩, ⟨⟨false,10606⟩,⟨false,10828⟩⟩,
      ⟨⟨true,1229⟩,⟨true,1086⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,77⟩,⟨false,54⟩⟩],
    ![⟨⟨false,1099235241598⟩,⟨false,1099788083447⟩⟩,
      ⟨⟨true,86169108547⟩,⟨true,86000947373⟩⟩, ⟨⟨false,8337541795⟩,⟨false,8361440295⟩⟩,
      ⟨⟨true,810106184⟩,⟨true,806888382⟩⟩, ⟨⟨false,83639353⟩,⟨false,84047628⟩⟩,
      ⟨⟨true,8657084⟩,⟨true,8605466⟩⟩, ⟨⟨false,922737⟩,⟨false,929199⟩⟩,
      ⟨⟨true,98806⟩,⟨true,97898⟩⟩, ⟨⟨false,10670⟩,⟨false,10893⟩⟩,
      ⟨⟨true,1235⟩,⟨true,1093⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,77⟩,⟨false,54⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4142919736321⟩, 127969430053,
    ![⟨⟨false,1094068884850⟩,⟨false,1096208162059⟩⟩,
      ⟨⟨true,92830517026⟩,⟨true,92472770649⟩⟩, ⟨⟨false,8702390138⟩,⟨false,8749917213⟩⟩,
      ⟨⟨true,845770850⟩,⟨true,839808043⟩⟩, ⟨⟨false,83709048⟩,⟨false,84433715⟩⟩,
      ⟨⟨true,8530454⟩,⟨true,8443721⟩⟩, ⟨⟨false,866971⟩,⟨false,877278⟩⟩,
      ⟨⟨true,90843⟩,⟨true,89580⟩⟩, ⟨⟨false,9346⟩,⟨false,9549⟩⟩, ⟨⟨true,1031⟩,⟨true,950⟩⟩,
      ⟨⟨false,80⟩,⟨false,147⟩⟩, ⟨⟨true,42⟩,⟨false,23⟩⟩],
    ![⟨⟨false,1098444907311⟩,⟨false,1100579384153⟩⟩,
      ⟨⟨true,93253799127⟩,⟨true,92894400860⟩⟩, ⟨⟨false,8744418712⟩,⟨false,8792178081⟩⟩,
      ⟨⟨true,850040836⟩,⟨true,844047692⟩⟩, ⟨⟨false,84144388⟩,⟨false,84872858⟩⟩,
      ⟨⟨true,8575917⟩,⟨true,8488717⟩⟩, ⟨⟨false,871678⟩,⟨false,882041⟩⟩,
      ⟨⟨true,91344⟩,⟨true,90073⟩⟩, ⟨⟨false,9398⟩,⟨false,9602⟩⟩, ⟨⟨true,1036⟩,⟨true,956⟩⟩,
      ⟨⟨false,81⟩,⟨false,147⟩⟩, ⟨⟨true,42⟩,⟨false,23⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,644774852554276⟩,⟨false,646975348836617⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z107D
