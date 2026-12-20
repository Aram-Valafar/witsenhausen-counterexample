import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z30D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929482602110⟩
def d1 : SN := ⟨false,210936393953⟩
def BA : BandData :=
    ⟨⟨true,3706735978875⟩, 129125902444,
    ![⟨⟨false,1096666057376⟩,⟨false,1097185003263⟩⟩,
      ⟨⟨true,34027494618⟩,⟨true,33847698075⟩⟩, ⟨⟨false,5152651297⟩,⟨false,5170399432⟩⟩,
      ⟨⟨true,274157168⟩,⟨true,271543661⟩⟩, ⟨⟨false,42617016⟩,⟨false,42892417⟩⟩,
      ⟨⟨true,2642838⟩,⟨true,2603416⟩⟩, ⟨⟨false,416498⟩,⟨false,420849⟩⟩,
      ⟨⟨true,27844⟩,⟨true,27177⟩⟩, ⟨⟨false,4381⟩,⟨false,4530⟩⟩, ⟨⟨true,353⟩,⟨true,254⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254642615⟩,⟨false,1099768673016⟩⟩,
      ⟨⟨true,34164572366⟩,⟨true,33984127387⟩⟩, ⟨⟨false,5174043061⟩,⟨false,5191867176⟩⟩,
      ⟨⟨true,275479138⟩,⟨true,272851700⟩⟩, ⟨⟨false,42826117⟩,⟨false,43103097⟩⟩,
      ⟨⟨true,2656751⟩,⟨true,2617092⟩⟩, ⟨⟨false,418713⟩,⟨false,423093⟩⟩,
      ⟨⟨true,27999⟩,⟨true,27326⟩⟩, ⟨⟨false,4407⟩,⟨false,4554⟩⟩, ⟨⟨true,353⟩,⟨true,257⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3706735978875⟩, 130279545586,
    ![⟨⟨false,1095796519026⟩,⟨false,1096798944056⟩⟩,
      ⟨⟨true,62981576531⟩,⟨true,62768520627⟩⟩, ⟨⟨false,6399705581⟩,⟨false,6427741353⟩⟩,
      ⟨⟨true,534066566⟩,⟨true,530358873⟩⟩, ⟨⟨false,57453151⟩,⟨false,57917173⟩⟩,
      ⟨⟨true,5311617⟩,⟨true,5251796⟩⟩, ⟨⟨false,587279⟩,⟨false,594722⟩⟩,
      ⟨⟨true,57178⟩,⟨true,56186⟩⟩, ⟨⟨false,6387⟩,⟨false,6562⟩⟩, ⟨⟨true,676⟩,⟨true,598⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099011414366⟩,⟨false,1100012068858⟩⟩,
      ⟨⟨true,63248855984⟩,⟨true,63034775329⟩⟩, ⟨⟨false,6428545782⟩,⟨false,6456734173⟩⟩,
      ⟨⟨true,536725445⟩,⟨true,532995877⟩⟩, ⟨⟨false,57748026⟩,⟨false,58214915⟩⟩,
      ⟨⟨true,5340230⟩,⟨true,5280027⟩⟩, ⟨⟨false,590498⟩,⟨false,597990⟩⟩,
      ⟨⟨true,57501⟩,⟨true,56502⟩⟩, ⟨⟨false,6422⟩,⟨false,6599⟩⟩, ⟨⟨true,679⟩,⟨true,602⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11056481522137⟩,⟨false,11082139859310⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z30D
