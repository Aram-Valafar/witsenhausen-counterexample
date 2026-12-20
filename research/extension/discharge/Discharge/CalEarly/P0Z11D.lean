import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z11D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610904176309⟩
def d1 : SN := ⟨false,205537795992⟩
def BA : BandData :=
    ⟨⟨true,3610642416786⟩, 128693832931,
    ![⟨⟨false,1096297601186⟩,⟨false,1098004401080⟩⟩, ⟨⟨false,34540646⟩,⟨false,340605057⟩⟩,
      ⟨⟨false,4702159167⟩,⟨false,4722801142⟩⟩, ⟨⟨true,302246⟩,⟨false,3276807⟩⟩,
      ⟨⟨false,37537811⟩,⟨false,37801309⟩⟩, ⟨⟨true,9812⟩,⟨false,38200⟩⟩,
      ⟨⟨false,360590⟩,⟨false,364409⟩⟩, ⟨⟨true,231⟩,⟨false,526⟩⟩,
      ⟨⟨false,3750⟩,⟨false,3898⟩⟩, ⟨⟨true,53⟩,⟨false,56⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1098659187885⟩,⟨false,1100364729067⟩⟩, ⟨⟨false,34933096⟩,⟨false,341703129⟩⟩,
      ⟨⟨false,4721007845⟩,⟨false,4741712625⟩⟩, ⟨⟨true,303820⟩,⟨false,3292616⟩⟩,
      ⟨⟨false,37718936⟩,⟨false,37983635⟩⟩, ⟨⟨true,9869⟩,⟨false,38406⟩⟩,
      ⟨⟨false,362493⟩,⟨false,366329⟩⟩, ⟨⟨true,232⟩,⟨false,530⟩⟩,
      ⟨⟨false,3769⟩,⟨false,3919⟩⟩, ⟨⟨true,54⟩,⟨false,57⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3610642416786⟩, 129154220357,
    ![⟨⟨false,1095983532989⟩,⟨false,1097867349785⟩⟩,
      ⟨⟨true,34098778163⟩,⟨true,33862178392⟩⟩, ⟨⟨false,5148369267⟩,⟨false,5177072245⟩⟩,
      ⟨⟨true,274901908⟩,⟨true,271511674⟩⟩, ⟨⟨false,42570733⟩,⟨false,42966216⟩⟩,
      ⟨⟨true,2651646⟩,⟨true,2601597⟩⟩, ⟨⟨false,415918⟩,⟨false,421740⟩⟩,
      ⟨⟨true,27957⟩,⟨true,27142⟩⟩, ⟨⟨false,4374⟩,⟨false,4540⟩⟩, ⟨⟨true,353⟩,⟨true,254⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1098571224885⟩,⟨false,1100452835674⟩⟩,
      ⟨⟨true,34236091492⟩,⟨true,33998725447⟩⟩, ⟨⟨false,5169749630⟩,⟨false,5198564775⟩⟩,
      ⟨⟨true,276227147⟩,⟨true,272819910⟩⟩, ⟨⟨false,42779652⟩,⟨false,43177234⟩⟩,
      ⟨⟨true,2665604⟩,⟨true,2615263⟩⟩, ⟨⟨false,418130⟩,⟨false,423988⟩⟩,
      ⟨⟨true,28111⟩,⟨true,27290⟩⟩, ⟨⟨false,4399⟩,⟨false,4565⟩⟩, ⟨⟨true,356⟩,⟨true,256⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2297075892907⟩,⟨false,2314363139599⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z11D
