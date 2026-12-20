import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z20D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553571235251⟩
def d1 : SN := ⟨false,233059358022⟩
def BA : BandData :=
    ⟨⟨true,4133773203195⟩, 133134483408,
    ![⟨⟨false,1095117125066⟩,⟨false,1095667612046⟩⟩,
      ⟨⟨true,84918598487⟩,⟨true,84760047618⟩⟩, ⟨⟨false,8206900370⟩,⟨false,8229138304⟩⟩,
      ⟨⟨true,793544273⟩,⟨true,790563117⟩⟩, ⟨⟨false,81876679⟩,⟨false,82252941⟩⟩,
      ⟨⟨true,8443767⟩,⟨true,8396286⟩⟩, ⟨⟨false,899707⟩,⟨false,905644⟩⟩,
      ⟨⟨true,96032⟩,⟨true,95188⟩⟩, ⟨⟨false,10366⟩,⟨false,10585⟩⟩,
      ⟨⟨true,1201⟩,⟨true,1054⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,80⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239420476⟩,⟨false,1099783902483⟩⟩,
      ⟨⟨true,85316027857⟩,⟨true,85156780367⟩⟩, ⟨⟨false,8247990725⟩,⟨false,8270338766⟩⟩,
      ⟨⟨true,797774132⟩,⟨true,794777218⟩⟩, ⟨⟨false,82328284⟩,⟨false,82706628⟩⟩,
      ⟨⟨true,8491849⟩,⟨true,8444096⟩⟩, ⟨⟨false,904940⟩,⟨false,910910⟩⟩,
      ⟨⟨true,96601⟩,⟨true,95753⟩⟩, ⟨⟨false,10429⟩,⟨false,10649⟩⟩,
      ⟨⟨true,1209⟩,⟨true,1062⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,80⟩,⟨false,57⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4133773203195⟩, 134343400031,
    ![⟨⟨false,1093549064639⟩,⟨false,1095715590553⟩⟩,
      ⟨⟨true,98442731160⟩,⟨true,98066769134⟩⟩, ⟨⟨false,9707402976⟩,⟨false,9759839934⟩⟩,
      ⟨⟨true,993258464⟩,⟨true,986354478⟩⟩, ⟨⟨false,103273919⟩,⟨false,104154888⟩⟩,
      ⟨⟨true,11061576⟩,⟨true,10950924⟩⟩, ⟨⟨false,1180431⟩,⟨false,1194213⟩⟩,
      ⟨⟨true,129894⟩,⟨true,128147⟩⟩, ⟨⟨false,14046⟩,⟨false,14309⟩⟩,
      ⟨⟨true,1604⟩,⟨true,1521⟩⟩, ⟨⟨false,151⟩,⟨false,212⟩⟩, ⟨⟨true,48⟩,⟨false,12⟩⟩],
    ![⟨⟨false,1098431312550⟩,⟨false,1100593005500⟩⟩,
      ⟨⟨true,98939950875⟩,⟨true,98562108998⟩⟩, ⟨⟨false,9759269199⟩,⟨false,9811985018⟩⟩,
      ⟨⟨true,998796876⟩,⟨true,991854569⟩⟩, ⟨⟨false,103866825⟩,⟨false,104752845⟩⟩,
      ⟨⟨true,11126607⟩,⟨true,11015305⟩⟩, ⟨⟨false,1187499⟩,⟨false,1201362⟩⟩,
      ⟨⟨true,130683⟩,⟨true,128926⟩⟩, ⟨⟨false,14133⟩,⟨false,14397⟩⟩,
      ⟨⟨true,1613⟩,⟨true,1531⟩⟩, ⟨⟨false,152⟩,⟨false,213⟩⟩, ⟨⟨true,48⟩,⟨false,11⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,579109289894367⟩,⟨false,581080050361454⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z20D
