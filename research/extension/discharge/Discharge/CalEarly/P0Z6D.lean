import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z6D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610885242185⟩
def d1 : SN := ⟨false,205495998282⟩
def BA : BandData :=
    ⟨⟨true,3609911910655⟩, 128655683338,
    ![⟨⟨false,1096706815729⟩,⟨false,1097594535066⟩⟩, ⟨⟨false,641844896⟩,⟨false,795767131⟩⟩,
      ⟨⟨false,4707080021⟩,⟨false,4718221946⟩⟩, ⟨⟨false,4736515⟩,⟨false,6661767⟩⟩,
      ⟨⟨false,37591971⟩,⟨false,37750860⟩⟩, ⟨⟨false,40488⟩,⟨false,68308⟩⟩,
      ⟨⟨false,361242⟩,⟨false,363791⟩⟩, ⟨⟨false,316⟩,⟨false,817⟩⟩,
      ⟨⟨false,3758⟩,⟨false,3889⟩⟩, ⟨⟨true,48⟩,⟨false,61⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099068343520⟩,⟨false,1099955090821⟩⟩, ⟨⟨false,644568620⟩,⟨false,798756020⟩⟩,
      ⟨⟨false,4725939746⟩,⟨false,4737124370⟩⟩, ⟨⟨false,4758595⟩,⟨false,6694220⟩⟩,
      ⟨⟨false,37773271⟩,⟨false,37933030⟩⟩, ⟨⟨false,40690⟩,⟨false,68675⟩⟩,
      ⟨⟨false,363151⟩,⟨false,365710⟩⟩, ⟨⟨false,319⟩,⟨false,821⟩⟩,
      ⟨⟨false,3780⟩,⟨false,3910⟩⟩, ⟨⟨true,48⟩,⟨false,60⟩⟩, ⟨⟨false,3⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3609911910655⟩, 129101350866,
    ![⟨⟨false,1096447250295⟩,⟨false,1097416184554⟩⟩,
      ⟨⟨true,33558518679⟩,⟨true,33430565743⟩⟩, ⟨⟨false,5141280929⟩,⟨false,5157596647⟩⟩,
      ⟨⟨true,270168470⟩,⟨true,268186945⟩⟩, ⟨⟨false,42495373⟩,⟨false,42737201⟩⟩,
      ⟨⟨true,2602860⟩,⟨true,2571591⟩⟩, ⟨⟨false,415215⟩,⟨false,419039⟩⟩,
      ⟨⟨true,27409⟩,⟨true,26851⟩⟩, ⟨⟨false,4368⟩,⟨false,4509⟩⟩, ⟨⟨true,348⟩,⟨true,251⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099028062290⟩,⟨false,1099995406027⟩⟩,
      ⟨⟨true,33693658575⟩,⟨true,33565250398⟩⟩, ⟨⟨false,5162606220⟩,⟨false,5178991982⟩⟩,
      ⟨⟨true,271470930⟩,⟨true,269478505⟩⟩, ⟨⟨false,42703780⟩,⟨false,42947029⟩⟩,
      ⟨⟨true,2616562⟩,⟨true,2585097⟩⟩, ⟨⟨false,417427⟩,⟨false,421273⟩⟩,
      ⟨⟨true,27563⟩,⟨true,26998⟩⟩, ⟨⟨false,4393⟩,⟨false,4533⟩⟩, ⟨⟨true,349⟩,⟨true,253⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2249572051346⟩,⟨false,2258082515217⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z6D
