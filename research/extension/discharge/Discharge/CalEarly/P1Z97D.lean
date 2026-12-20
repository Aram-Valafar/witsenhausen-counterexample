import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z97D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929378255058⟩
def d1 : SN := ⟨false,211213304662⟩
def BA : BandData :=
    ⟨⟨true,3711690150236⟩, 129101277892,
    ![⟨⟨false,1096821066239⟩,⟨false,1096998676090⟩⟩,
      ⟨⟨true,35080853278⟩,⟨true,35021645875⟩⟩, ⟨⟨false,5189067283⟩,⟨false,5196370383⟩⟩,
      ⟨⟨true,282649208⟩,⟨true,281559817⟩⟩, ⟨⟨false,43044616⟩,⟨false,43179870⟩⟩,
      ⟨⟨true,2723401⟩,⟨true,2703986⟩⟩, ⟨⟨false,421426⟩,⟨false,423898⟩⟩,
      ⟨⟨true,28672⟩,⟨true,28266⟩⟩, ⟨⟨false,4439⟩,⟨false,4562⟩⟩, ⟨⟨true,362⟩,⟨true,268⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩],
    ![⟨⟨false,1099423576285⟩,⟨false,1099599686319⟩⟩,
      ⟨⟨true,35222402479⟩,⟨true,35162880751⟩⟩, ⟨⟨false,5210654431⟩,⟨false,5218001323⟩⟩,
      ⟨⟨true,284013348⟩,⟨true,282916495⟩⟩, ⟨⟨false,43256017⟩,⟨false,43392254⟩⟩,
      ⟨⟨true,2737747⟩,⟨true,2718189⟩⟩, ⟨⟨false,423671⟩,⟨false,426161⟩⟩,
      ⟨⟨true,28832⟩,⟨true,28426⟩⟩, ⟨⟨false,4467⟩,⟨false,4588⟩⟩, ⟨⟨true,364⟩,⟨true,270⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711690150236⟩, 130298257199,
    ![⟨⟨false,1095983783382⟩,⟨false,1096556089253⟩⟩,
      ⟨⟨true,63803337004⟩,⟨true,63706759305⟩⟩, ⟨⟨false,6462010602⟩,⟨false,6475738320⟩⟩,
      ⟨⟨true,542020414⟩,⟨true,540143742⟩⟩, ⟨⟨false,58248934⟩,⟨false,58499402⟩⟩,
      ⟨⟨true,5395772⟩,⟨true,5362306⟩⟩, ⟨⟨false,597054⟩,⟨false,601466⟩⟩,
      ⟨⟨true,58116⟩,⟨true,57494⟩⟩, ⟨⟨false,6508⟩,⟨false,6639⟩⟩, ⟨⟨true,686⟩,⟨true,615⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099224267080⟩,⟨false,1099799063594⟩⟩,
      ⟨⟨true,64074892005⟩,⟨true,63977633499⟩⟩, ⟨⟨false,6491223353⟩,⟨false,6505049816⟩⟩,
      ⟨⟨true,544724083⟩,⟨true,542833587⟩⟩, ⟨⟨false,58548456⟩,⟨false,58800783⟩⟩,
      ⟨⟨true,5424879⟩,⟨true,5391166⟩⟩, ⟨⟨false,600331⟩,⟨false,604777⟩⟩,
      ⟨⟨true,58444⟩,⟨true,57817⟩⟩, ⟨⟨false,6545⟩,⟨false,6677⟩⟩, ⟨⟨true,689⟩,⟨true,619⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11722750797766⟩,⟨false,11731552787785⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z97D
