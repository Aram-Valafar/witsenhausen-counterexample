import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z82D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553611623005⟩
def d1 : SN := ⟨false,233558072504⟩
def BA : BandData :=
    ⟨⟨true,4140280817321⟩, 133261597929,
    ![⟨⟨false,1095082163707⟩,⟨false,1095638495014⟩⟩,
      ⟨⟨true,85522578821⟩,⟨true,85359036118⟩⟩, ⟨⟨false,8270293814⟩,⟨false,8293413568⟩⟩,
      ⟨⟨true,802252087⟩,⟨true,799144822⟩⟩, ⟨⟨false,82804564⟩,⟨false,83198024⟩⟩,
      ⟨⟨true,8560238⟩,⟨true,8510530⟩⟩, ⟨⟨false,912295⟩,⟨false,918518⟩⟩,
      ⟨⟨true,97583⟩,⟨true,96706⟩⟩, ⟨⟨false,10537⟩,⟨false,10757⟩⟩,
      ⟨⟨true,1221⟩,⟨true,1077⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099236671492⟩,⟨false,1099786652836⟩⟩,
      ⟨⟨true,85924343999⟩,⟨true,85760106142⟩⟩, ⟨⟨false,8311852928⟩,⟨false,8335084887⟩⟩,
      ⟨⟨true,806540038⟩,⟨true,803416572⟩⟩, ⟨⟨false,83262518⟩,⟨false,83658137⟩⟩,
      ⟨⟨true,8609096⟩,⟨true,8559104⟩⟩, ⟨⟨false,917615⟩,⟨false,923869⟩⟩,
      ⟨⟨true,98163⟩,⟨true,97281⟩⟩, ⟨⟨false,10601⟩,⟨false,10822⟩⟩,
      ⟨⟨true,1228⟩,⟨true,1084⟩⟩, ⟨⟨false,78⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,89⟩⟩, ⟨⟨true,67⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4140280817321⟩, 129797960238,
    ![⟨⟨false,1093923261615⟩,⟨false,1096069002491⟩⟩,
      ⟨⟨true,94442031402⟩,⟨true,94080832506⟩⟩, ⟨⟨false,8985303260⟩,⟨false,9033917767⟩⟩,
      ⟨⟨true,886472230⟩,⟨true,880290261⟩⟩, ⟨⟨false,89013293⟩,⟨false,89775083⟩⟩,
      ⟨⟨true,9203373⟩,⟨true,9110926⟩⟩, ⟨⟨false,948853⟩,⟨false,959988⟩⟩,
      ⟨⟨true,100845⟩,⟨true,99467⟩⟩, ⟨⟨false,10529⟩,⟨false,10745⟩⟩,
      ⟨⟨true,1172⟩,⟨true,1091⟩⟩, ⟨⟨false,97⟩,⟨false,162⟩⟩, ⟨⟨true,43⟩,⟨false,20⟩⟩],
    ![⟨⟨false,1098441622171⟩,⟨false,1100582675687⟩⟩,
      ⟨⟨true,94885728156⟩,⟨true,94522807737⟩⟩, ⟨⟨false,9029997208⟩,⟨false,9078856679⟩⟩,
      ⟨⟨true,891079526⟩,⟨true,884865152⟩⟩, ⟨⟨false,89489774⟩,⟨false,90255680⟩⟩,
      ⟨⟨true,9253849⟩,⟨true,9160890⟩⟩, ⟨⟨false,954154⟩,⟨false,965351⟩⟩,
      ⟨⟨true,101418⟩,⟨true,100032⟩⟩, ⟨⟨false,10590⟩,⟨false,10807⟩⟩,
      ⟨⟨true,1178⟩,⟨true,1098⟩⟩, ⟨⟨false,98⟩,⟨false,163⟩⟩, ⟨⟨true,43⟩,⟨false,20⟩⟩,
      ⟨⟨true,21⟩,⟨false,42⟩⟩, ⟨⟨true,31⟩,⟨false,31⟩⟩, ⟨⟨true,21⟩,⟨false,41⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,625111747082633⟩,⟨false,627242209123990⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z82D
