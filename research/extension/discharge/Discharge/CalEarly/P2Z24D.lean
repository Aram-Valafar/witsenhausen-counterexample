import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z24D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526618638732⟩
def d1 : SN := ⟨false,221053874817⟩
def BA : BandData :=
    ⟨⟨true,3886217464464⟩, 130256150829,
    ![⟨⟨false,1096068365356⟩,⟨false,1096537903589⟩⟩,
      ⟨⟨true,62755455833⟩,⟨true,62590281610⟩⟩, ⟨⟨false,6392602221⟩,⟨false,6412590269⟩⟩,
      ⟨⟨true,531753394⟩,⟨true,529078875⟩⟩, ⟨⟨false,57414519⟩,⟨false,57728615⟩⟩,
      ⟨⟨true,5285414⟩,⟨true,5245370⟩⟩, ⟨⟨false,587641⟩,⟨false,592409⟩⟩,
      ⟨⟨true,56892⟩,⟨true,56193⟩⟩, ⟨⟨false,6376⟩,⟨false,6567⟩⟩, ⟨⟨true,704⟩,⟨true,568⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279625541⟩,⟨false,1099743678975⟩⟩,
      ⟨⟨true,63021638398⟩,⟨true,62855833319⟩⟩, ⟨⟨false,6421416185⟩,⟨false,6441495554⟩⟩,
      ⟨⟨true,534399947⟩,⟨true,531711863⟩⟩, ⟨⟨false,57709496⟩,⟨false,58025276⟩⟩,
      ⟨⟨true,5313880⟩,⟨true,5273611⟩⟩, ⟨⟨false,590869⟩,⟨false,595665⟩⟩,
      ⟨⟨true,57212⟩,⟨true,56510⟩⟩, ⟨⟨false,6415⟩,⟨false,6605⟩⟩, ⟨⟨true,708⟩,⟨true,571⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3886217464464⟩, 133157894785,
    ![⟨⟨false,1094985502842⟩,⟨false,1095794271494⟩⟩,
      ⟨⟨true,84990649569⟩,⟨true,84793168645⟩⟩, ⟨⟨false,8209027993⟩,⟨false,8237197097⟩⟩,
      ⟨⟨true,794609412⟩,⟨true,790819771⟩⟩, ⟨⟨false,81886337⟩,⟨false,82372858⟩⟩,
      ⟨⟨true,8458513⟩,⟨true,8396575⟩⟩, ⟨⟨false,899517⟩,⟨false,907296⟩⟩,
      ⟨⟨true,96206⟩,⟨true,95179⟩⟩, ⟨⟨false,10387⟩,⟨false,10570⟩⟩,
      ⟨⟨true,1171⟩,⟨true,1090⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099109835307⟩,⟨false,1099913567125⟩⟩,
      ⟨⟨true,85388518689⟩,⟨true,85190123587⟩⟩, ⟨⟨false,8250132590⟩,⟨false,8278448194⟩⟩,
      ⟨⟨true,798845689⟩,⟨true,795034985⟩⟩, ⟨⟨false,82337937⟩,⟨false,82827283⟩⟩,
      ⟨⟨true,8506688⟩,⟨true,8444375⟩⟩, ⟨⟨false,904746⟩,⟨false,912574⟩⟩,
      ⟨⟨true,96775⟩,⟨true,95744⟩⟩, ⟨⟨false,10449⟩,⟨false,10633⟩⟩,
      ⟨⟨true,1179⟩,⟨true,1097⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65811654906443⟩,⟨false,65927969282068⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z24D
