import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z3D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553463329735⟩
def d1 : SN := ⟨false,232922031606⟩
def BA : BandData :=
    ⟨⟨true,4131998194571⟩, 133100459274,
    ![⟨⟨false,1095126479882⟩,⟨false,1095675765084⟩⟩,
      ⟨⟨true,84752564419⟩,⟨true,84594408964⟩⟩, ⟨⟨false,8189498906⟩,⟨false,8211651385⟩⟩,
      ⟨⟨true,791173623⟩,⟨true,788205329⟩⟩, ⟨⟨false,81622678⟩,⟨false,81997067⟩⟩,
      ⟨⟨true,8412227⟩,⟨true,8364995⟩⟩, ⟨⟨false,896268⟩,⟨false,902171⟩⟩,
      ⟨⟨true,95614⟩,⟨true,94774⟩⟩, ⟨⟨false,10319⟩,⟨false,10539⟩⟩,
      ⟨⟨true,1197⟩,⟨true,1049⟩⟩, ⟨⟨false,72⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099240009932⟩,⟨false,1099783312735⟩⟩,
      ⟨⟨true,85148806245⟩,⟨true,84989957172⟩⟩, ⟨⟨false,8230461639⟩,⟨false,8252723668⟩⟩,
      ⟨⟨true,795387682⟩,⟨true,792403711⟩⟩, ⟨⟨false,82072554⟩,⟨false,82449017⟩⟩,
      ⟨⟨true,8460100⟩,⟨true,8412597⟩⟩, ⟨⟨false,901477⟩,⟨false,907415⟩⟩,
      ⟨⟨true,96181⟩,⟨true,95335⟩⟩, ⟨⟨false,10382⟩,⟨false,10601⟩⟩,
      ⟨⟨true,1203⟩,⟨true,1056⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,58⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,69⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4131998194571⟩, 135592243456,
    ![⟨⟨false,1093443327421⟩,⟨false,1095616523791⟩⟩,
      ⟨⟨true,99540498611⟩,⟨true,99159206116⟩⟩, ⟨⟨false,9910507911⟩,⟨false,9964244193⟩⟩,
      ⟨⟨true,1024026280⟩,⟨true,1016881716⟩⟩, ⟨⟨false,107471902⟩,⟨false,108392399⟩⟩,
      ⟨⟨true,11621343⟩,⟨true,11504632⟩⟩, ⟨⟨false,1251647⟩,⟨false,1266315⟩⟩,
      ⟨⟨true,139030⟩,⟨true,137158⟩⟩, ⟨⟨false,15175⟩,⟨false,15455⟩⟩,
      ⟨⟨true,1746⟩,⟨true,1662⟩⟩, ⟨⟨false,168⟩,⟨false,229⟩⟩, ⟨⟨true,49⟩,⟨false,9⟩⟩],
    ![⟨⟨false,1098428055389⟩,⟨false,1100596269080⟩⟩,
      ⟨⟨true,100053131879⟩,⟨true,99669919330⟩⟩, ⟨⟨false,9964487005⟩,⟨false,10018512084⟩⟩,
      ⟨⟨true,1029845112⟩,⟨true,1022660396⟩⟩, ⟨⟨false,108100631⟩,⟨false,109026477⟩⟩,
      ⟨⟨true,11690951⟩,⟨true,11573545⟩⟩, ⟨⟨false,1259281⟩,⟨false,1274040⟩⟩,
      ⟨⟨true,139891⟩,⟨true,138008⟩⟩, ⟨⟨false,15270⟩,⟨false,15551⟩⟩,
      ⟨⟨true,1757⟩,⟨true,1673⟩⟩, ⟨⟨false,169⟩,⟨false,230⟩⟩, ⟨⟨true,49⟩,⟨false,9⟩⟩,
      ⟨⟨true,18⟩,⟨false,39⟩⟩, ⟨⟨true,28⟩,⟨false,28⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,567149811702675⟩,⟨false,569079853724265⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z3D
