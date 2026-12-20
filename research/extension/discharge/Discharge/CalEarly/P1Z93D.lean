import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z93D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929385134795⟩
def d1 : SN := ⟨false,211206231518⟩
def BA : BandData :=
    ⟨⟨true,3711562249429⟩, 129100691688,
    ![⟨⟨false,1096821524731⟩,⟨false,1096999029366⟩⟩,
      ⟨⟨true,35052436676⟩,⟨true,34993306234⟩⟩, ⟨⟨false,5188262865⟩,⟨false,5195555809⟩⟩,
      ⟨⟨true,282412338⟩,⟨true,281324191⟩⟩, ⟨⟨false,43035406⟩,⟨false,43170506⟩⟩,
      ⟨⟨true,2721078⟩,⟨true,2701683⟩⟩, ⟨⟨false,421325⟩,⟨false,423793⟩⟩,
      ⟨⟨true,28648⟩,⟨true,28244⟩⟩, ⟨⟨false,4439⟩,⟨false,4561⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099423628750⟩,⟨false,1099599633845⟩⟩,
      ⟨⟨true,35193867368⟩,⟨true,35134422790⟩⟩, ⟨⟨false,5209845381⟩,⟨false,5217182072⟩⟩,
      ⟨⟨true,283775314⟩,⟨true,282679709⟩⟩, ⟨⟨false,43246756⟩,⟨false,43382838⟩⟩,
      ⟨⟨true,2735410⟩,⟨true,2715875⟩⟩, ⟨⟨false,423567⟩,⟨false,426054⟩⟩,
      ⟨⟨true,28806⟩,⟨true,28401⟩⟩, ⟨⟨false,4464⟩,⟨false,4586⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711562249429⟩, 130296505942,
    ![⟨⟨false,1095984765801⟩,⟨false,1096556529312⟩⟩,
      ⟨⟨true,63780910926⟩,⟨true,63684411733⟩⟩, ⟨⟨false,6460597680⟩,⟨false,6474314774⟩⟩,
      ⟨⟨true,541792947⟩,⟨true,539917687⟩⟩, ⟨⟨false,58231269⟩,⟨false,58481549⟩⟩,
      ⟨⟨true,5393262⟩,⟨true,5359822⟩⟩, ⟨⟨false,596843⟩,⟨false,601251⟩⟩,
      ⟨⟨true,58087⟩,⟨true,57465⟩⟩, ⟨⟨false,6506⟩,⟨false,6637⟩⟩, ⟨⟨true,685⟩,⟨true,615⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099224539197⟩,⟨false,1099798791335⟩⟩,
      ⟨⟨true,64052351967⟩,⟨true,63955172500⟩⟩, ⟨⟨false,6489801563⟩,⟨false,6503617325⟩⟩,
      ⟨⟨true,544495363⟩,⟨true,542606287⟩⟩, ⟨⟨false,58530681⟩,⟨false,58782826⟩⟩,
      ⟨⟨true,5422357⟩,⟨true,5388666⟩⟩, ⟨⟨false,600118⟩,⟨false,604561⟩⟩,
      ⟨⟨true,58415⟩,⟨true,57789⟩⟩, ⟨⟨false,6543⟩,⟨false,6674⟩⟩, ⟨⟨true,690⟩,⟨true,618⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11705427323724⟩,⟨false,11714212224358⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z93D
