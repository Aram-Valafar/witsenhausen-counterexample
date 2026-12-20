import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z47D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929478843555⟩
def d1 : SN := ⟨false,211056755376⟩
def BA : BandData :=
    ⟨⟨true,3708875978248⟩, 129136404430,
    ![⟨⟨false,1096658065749⟩,⟨false,1097179507746⟩⟩,
      ⟨⟨true,34513774828⟩,⟨true,34330912957⟩⟩, ⟨⟨false,5165884769⟩,⟨false,5184041287⟩⟩,
      ⟨⟨true,278205877⟩,⟨true,275543460⟩⟩, ⟨⟨false,42767901⟩,⟨false,43049491⟩⟩,
      ⟨⟨true,2682560⟩,⟨true,2642425⟩⟩, ⟨⟨false,418168⟩,⟨false,422611⟩⟩,
      ⟨⟨true,28268⟩,⟨true,27586⟩⟩, ⟨⟨false,4401⟩,⟨false,4551⟩⟩, ⟨⟨true,357⟩,⟨true,259⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099253442221⟩,⟨false,1099769873972⟩⟩,
      ⟨⟨true,34652871661⟩,⟨true,34469356906⟩⟩, ⟨⟨false,5187353044⟩,⟨false,5205586889⟩⟩,
      ⟨⟨true,279547675⟩,⟨true,276871137⟩⟩, ⟨⟨false,42977852⟩,⟨false,43261048⟩⟩,
      ⟨⟨true,2696687⟩,⟨true,2656304⟩⟩, ⟨⟨false,420396⟩,⟨false,424866⟩⟩,
      ⟨⟨true,28426⟩,⟨true,27740⟩⟩, ⟨⟨false,4425⟩,⟨false,4575⟩⟩, ⟨⟨true,360⟩,⟨true,261⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3708875978248⟩, 130307951139,
    ![⟨⟨false,1095779337596⟩,⟨false,1096792200852⟩⟩,
      ⟨⟨true,63365075934⟩,⟨true,63151784156⟩⟩, ⟨⟨false,6423557386⟩,⟨false,6451645084⟩⟩,
      ⟨⟨true,537924317⟩,⟨true,534207745⟩⟩, ⟨⟨false,57750396⟩,⟨false,58215872⟩⟩,
      ⟨⟨true,5353941⟩,⟨true,5293918⟩⟩, ⟨⟨false,590833⟩,⟨false,598307⟩⟩,
      ⟨⟨true,57667⟩,⟨true,56670⟩⟩, ⟨⟨false,6429⟩,⟨false,6605⟩⟩, ⟨⟨true,680⟩,⟨true,604⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099006129368⟩,⟨false,1100017358692⟩⟩,
      ⟨⟨true,63634297675⟩,⟨true,63419961324⟩⟩, ⟨⟨false,6452546019⟩,⟨false,6480788405⟩⟩,
      ⟨⟨true,540604487⟩,⟨true,536865813⟩⟩, ⟨⟨false,58047050⟩,⟨false,58515416⟩⟩,
      ⟨⟨true,5382799⟩,⟨true,5322389⟩⟩, ⟨⟨false,594077⟩,⟨false,601597⟩⟩,
      ⟨⟨true,57994⟩,⟨true,56991⟩⟩, ⟨⟨false,6466⟩,⟨false,6642⟩⟩, ⟨⟨true,685⟩,⟨true,608⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11336899027074⟩,⟨false,11363303741771⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z47D
