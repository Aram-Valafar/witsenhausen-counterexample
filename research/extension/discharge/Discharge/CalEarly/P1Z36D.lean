import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z36D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929488577037⟩
def d1 : SN := ⟨false,210978881493⟩
def BA : BandData :=
    ⟨⟨true,3707489055005⟩, 129129339412,
    ![⟨⟨false,1096663342731⟩,⟨false,1097182982862⟩⟩,
      ⟨⟨true,34198999230⟩,⟨true,34018647438⟩⟩, ⟨⟨false,5157331492⟩,⟨false,5175160715⟩⟩,
      ⟨⟨true,275582807⟩,⟨true,272959462⟩⟩, ⟨⟨false,42670440⟩,⟨false,42947148⟩⟩,
      ⟨⟨true,2656803⟩,⟨true,2617233⟩⟩, ⟨⟨false,417089⟩,⟨false,421461⟩⟩,
      ⟨⟨true,27995⟩,⟨true,27321⟩⟩, ⟨⟨false,4389⟩,⟨false,4536⟩⟩, ⟨⟨true,353⟩,⟨true,256⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254298485⟩,⟨false,1099769017306⟩⟩,
      ⟨⟨true,34336790446⟩,⟨true,34155787471⟩⟩, ⟨⟨false,5178750132⟩,⟨false,5196655812⟩⟩,
      ⟨⟨true,276911773⟩,⟨true,274274437⟩⟩, ⟨⟨false,42879844⟩,⟨false,43158138⟩⟩,
      ⟨⟨true,2670794⟩,⟨true,2630982⟩⟩, ⟨⟨false,419310⟩,⟨false,423712⟩⟩,
      ⟨⟨true,28149⟩,⟨true,27472⟩⟩, ⟨⟨false,4413⟩,⟨false,4560⟩⟩, ⟨⟨true,356⟩,⟨true,258⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3707489055005⟩, 130289023933,
    ![⟨⟨false,1095790640118⟩,⟨false,1096796384280⟩⟩,
      ⟨⟨true,63116627806⟩,⟨true,62904483715⟩⟩, ⟨⟨false,6408178831⟩,⟨false,6436096951⟩⟩,
      ⟨⟨true,535419649⟩,⟨true,531726097⟩⟩, ⟨⟨false,57558901⟩,⟨false,58021307⟩⟩,
      ⟨⟨true,5326416⟩,⟨true,5266784⟩⟩, ⟨⟨false,588546⟩,⟨false,595969⟩⟩,
      ⟨⟨true,57349⟩,⟨true,56359⟩⟩, ⟨⟨false,6401⟩,⟨false,6575⟩⟩, ⟨⟨true,678⟩,⟨true,601⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099009702482⟩,⟨false,1100013782302⟩⟩,
      ⟨⟨true,63384594072⟩,⟨true,63171415509⟩⟩, ⟨⟨false,6437071299⟩,⟨false,6465142750⟩⟩,
      ⟨⟨true,538086024⟩,⟨true,534370545⟩⟩, ⟨⟨false,57854406⟩,⟨false,58319682⟩⟩,
      ⟨⟨true,5355114⟩,⟨true,5295100⟩⟩, ⟨⟨false,591772⟩,⟨false,599244⟩⟩,
      ⟨⟨true,57672⟩,⟨true,56677⟩⟩, ⟨⟨false,6439⟩,⟨false,6614⟩⟩, ⟨⟨true,681⟩,⟨true,604⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11154588411483⟩,⟨false,11180500184409⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z36D
