import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z7D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610888618461⟩
def d1 : SN := ⟨false,205500909242⟩
def BA : BandData :=
    ⟨⟨true,3609996695465⟩, 128655040095,
    ![⟨⟨false,1096706833591⟩,⟨false,1097594549488⟩⟩, ⟨⟨false,579202804⟩,⟨false,733405543⟩⟩,
      ⟨⟨false,4707042362⟩,⟨false,4718195101⟩⟩, ⟨⟨false,4239097⟩,⟨false,6168079⟩⟩,
      ⟨⟨false,37591541⟩,⟨false,37750565⟩⟩, ⟨⟨false,35735⟩,⟨false,63602⟩⟩,
      ⟨⟨false,361239⟩,⟨false,363787⟩⟩, ⟨⟨false,268⟩,⟨false,769⟩⟩,
      ⟨⟨false,3757⟩,⟨false,3889⟩⟩, ⟨⟨true,49⟩,⟨false,61⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099068347986⟩,⟨false,1099955086351⟩⟩, ⟨⟨false,581677874⟩,⟨false,736146346⟩⟩,
      ⟨⟨false,4725901857⟩,⟨false,4737097392⟩⟩, ⟨⟨false,4258802⟩,⟨false,6198167⟩⟩,
      ⟨⟨false,37772842⟩,⟨false,37932734⟩⟩, ⟨⟨false,35910⟩,⟨false,63943⟩⟩,
      ⟨⟨false,363147⟩,⟨false,365708⟩⟩, ⟨⟨false,269⟩,⟨false,773⟩⟩,
      ⟨⟨false,3778⟩,⟨false,3910⟩⟩, ⟨⟨true,48⟩,⟨false,58⟩⟩, ⟨⟨false,3⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3609996695465⟩, 129102258160,
    ![⟨⟨false,1096446337593⟩,⟨false,1097415541806⟩⟩,
      ⟨⟨true,33615634159⟩,⟨true,33487909348⟩⟩, ⟨⟨false,5142849172⟩,⟨false,5159130561⟩⟩,
      ⟨⟨true,270641108⟩,⟨true,268662497⟩⟩, ⟨⟨false,42513331⟩,⟨false,42754750⟩⟩,
      ⟨⟨true,2607478⟩,⟨true,2576244⟩⟩, ⟨⟨false,415418⟩,⟨false,419236⟩⟩,
      ⟨⟨true,27461⟩,⟨true,26900⟩⟩, ⟨⟨false,4370⟩,⟨false,4509⟩⟩, ⟨⟨true,349⟩,⟨true,251⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099027913660⟩,⟨false,1099995554788⟩⟩,
      ⟨⟨true,33751013096⟩,⟨true,33622830217⟩⟩, ⟨⟨false,5164183280⟩,⟨false,5180534888⟩⟩,
      ⟨⟨true,271945891⟩,⟨true,269956374⟩⟩, ⟨⟨false,42721839⟩,⟨false,42964677⟩⟩,
      ⟨⟨true,2621200⟩,⟨true,2589773⟩⟩, ⟨⟨false,417630⟩,⟨false,421473⟩⟩,
      ⟨⟨true,27611⟩,⟨true,27048⟩⟩, ⟨⟨false,4396⟩,⟨false,4536⟩⟩, ⟨⟨true,350⟩,⟨true,253⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2255600959665⟩,⟨false,2264134613445⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z7D
