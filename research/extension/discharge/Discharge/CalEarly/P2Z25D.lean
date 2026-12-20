import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z25D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526622151522⟩
def d1 : SN := ⟨false,221060640189⟩
def BA : BandData :=
    ⟨⟨true,3886336601537⟩, 130257190581,
    ![⟨⟨false,1096067881122⟩,⟨false,1096537524736⟩⟩,
      ⟨⟨true,62769415525⟩,⟨true,62604208582⟩⟩, ⟨⟨false,6393459471⟩,⟨false,6413453898⟩⟩,
      ⟨⟨true,531893428⟩,⟨true,529218081⟩⟩, ⟨⟨false,57425186⟩,⟨false,57739400⟩⟩,
      ⟨⟨true,5286950⟩,⟨true,5246891⟩⟩, ⟨⟨false,587767⟩,⟨false,592539⟩⟩,
      ⟨⟨true,56911⟩,⟨true,56210⟩⟩, ⟨⟨false,6378⟩,⟨false,6568⟩⟩, ⟨⟨true,703⟩,⟨true,568⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279573725⟩,⟨false,1099743730812⟩⟩,
      ⟨⟨true,63035668185⟩,⟨true,62869830189⟩⟩, ⟨⟨false,6422278798⟩,⟨false,6442364584⟩⟩,
      ⟨⟨true,534540755⟩,⟨true,531851833⟩⟩, ⟨⟨false,57720223⟩,⟨false,58036129⟩⟩,
      ⟨⟨true,5315423⟩,⟨true,5275141⟩⟩, ⟨⟨false,590996⟩,⟨false,595794⟩⟩,
      ⟨⟨true,57231⟩,⟨true,56529⟩⟩, ⟨⟨false,6416⟩,⟨false,6606⟩⟩, ⟨⟨true,708⟩,⟨true,571⟩⟩,
      ⟨⟨false,24⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3886336601537⟩, 133159986588,
    ![⟨⟨false,1094984857902⟩,⟨false,1095793806267⟩⟩,
      ⟨⟨true,85001079193⟩,⟨true,84803703387⟩⟩, ⟨⟨false,8210142234⟩,⟨false,8238295164⟩⟩,
      ⟨⟨true,794758182⟩,⟨true,790970721⟩⟩, ⟨⟨false,81902660⟩,⟨false,82388904⟩⟩,
      ⟨⟨true,8460491⟩,⟨true,8398584⟩⟩, ⟨⟨false,899739⟩,⟨false,907514⟩⟩,
      ⟨⟨true,96232⟩,⟨true,95206⟩⟩, ⟨⟨false,10390⟩,⟨false,10573⟩⟩,
      ⟨⟨true,1172⟩,⟨true,1091⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099109739974⟩,⟨false,1099913662528⟩⟩,
      ⟨⟨true,85399023936⟩,⟨true,85200733068⟩⟩, ⟨⟨false,8251254924⟩,⟨false,8279554410⟩⟩,
      ⟨⟨true,798995462⟩,⟨true,795186935⟩⟩, ⟨⟨false,82354368⟩,⟨false,82843443⟩⟩,
      ⟨⟨true,8508677⟩,⟨true,8446400⟩⟩, ⟨⟨false,904968⟩,⟨false,912792⟩⟩,
      ⟨⟨true,96802⟩,⟨true,95771⟩⟩, ⟨⟨false,10453⟩,⟨false,10636⟩⟩,
      ⟨⟨true,1179⟩,⟨true,1097⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,65882311631231⟩,⟨false,65998763290629⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z25D
