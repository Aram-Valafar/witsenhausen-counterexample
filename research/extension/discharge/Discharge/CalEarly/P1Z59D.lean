import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z59D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929459622590⟩
def d1 : SN := ⟨false,211104528326⟩
def BA : BandData :=
    ⟨⟨true,3709731064650⟩, 129108501711,
    ![⟨⟨false,1096770313831⟩,⟨false,1097061842754⟩⟩,
      ⟨⟨true,34664539469⟩,⟨true,34564340100⟩⟩, ⟨⟨false,5174899326⟩,⟨false,5185789269⟩⟩,
      ⟨⟨true,279275536⟩,⟨true,277665807⟩⟩, ⟨⟨false,42878572⟩,⟨false,43062086⟩⟩,
      ⟨⟨true,2691236⟩,⟨true,2664978⟩⟩, ⟨⟨false,419517⟩,⟨false,422640⟩⟩,
      ⟨⟨true,28342⟩,⟨true,27845⟩⟩, ⟨⟨false,4417⟩,⟨false,4549⟩⟩, ⟨⟨true,359⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367222259⟩,⟨false,1099656052261⟩⟩,
      ⟨⟨true,34804322794⟩,⟨true,34703697972⟩⟩, ⟨⟨false,5196409850⟩,⟨false,5207354501⟩⟩,
      ⟨⟨true,280622936⟩,⟨true,279003550⟩⟩, ⟨⟨false,43089078⟩,⟨false,43273781⟩⟩,
      ⟨⟨true,2705407⟩,⟨true,2678978⟩⟩, ⟨⟨false,421752⟩,⟨false,424894⟩⟩,
      ⟨⟨true,28500⟩,⟨true,27999⟩⟩, ⟨⟨false,4443⟩,⟨false,4574⟩⟩, ⟨⟨true,360⟩,⟨true,264⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709731064650⟩, 130287580145,
    ![⟨⟨false,1095923327592⟩,⟨false,1096638450673⟩⟩,
      ⟨⟨true,63477739787⟩,⟨true,63342731626⟩⟩, ⟨⟨false,6437891819⟩,⟨false,6456345098⟩⟩,
      ⟨⟨true,538836971⟩,⟨true,536355063⟩⟩, ⟨⟨false,57941449⟩,⟨false,58262522⟩⟩,
      ⟨⟨true,5361802⟩,⟨true,5319623⟩⟩, ⟨⟨false,593285⟩,⟨false,598701⟩⟩,
      ⟨⟨true,57735⟩,⟨true,56988⟩⟩, ⟨⟨false,6461⟩,⟨false,6607⟩⟩, ⟨⟨true,682⟩,⟨true,609⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099153581541⟩,⟨false,1099869790643⟩⟩,
      ⟨⟨true,63747605807⟩,⟨true,63611799070⟩⟩, ⟨⟨false,6466958977⟩,⟨false,6485529169⟩⟩,
      ⟨⟨true,541522768⟩,⟨true,539024339⟩⟩, ⟨⟨false,58239164⟩,⟨false,58562434⟩⟩,
      ⟨⟨true,5390711⟩,⟨true,5348239⟩⟩, ⟨⟨false,596543⟩,⟨false,601996⟩⟩,
      ⟨⟨true,58063⟩,⟨true,57311⟩⟩, ⟨⟨false,6499⟩,⟨false,6645⟩⟩, ⟨⟨true,685⟩,⟨true,613⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11456417941340⟩,⟨false,11471018101199⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z59D
