import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z7D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526538968555⟩
def d1 : SN := ⟨false,220938800354⟩
def BA : BandData :=
    ⟨⟨true,3884195310707⟩, 130238558771,
    ![⟨⟨false,1096076581679⟩,⟨false,1096544333955⟩⟩,
      ⟨⟨true,62517819769⟩,⟨true,62353201368⟩⟩, ⟨⟨false,6378054994⟩,⟨false,6397934769⟩⟩,
      ⟨⟨true,529372862⟩,⟨true,526712418⟩⟩, ⟨⟨false,57233622⟩,⟨false,57545717⟩⟩,
      ⟨⟨true,5259356⟩,⟨true,5219550⟩⟩, ⟨⟨false,585478⟩,⟨false,590216⟩⟩,
      ⟨⟨true,56591⟩,⟨true,55896⟩⟩, ⟨⟨false,6350⟩,⟨false,6542⟩⟩, ⟨⟨true,700⟩,⟨true,564⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280503747⟩,⟨false,1099742800399⟩⟩,
      ⟨⟨true,62782810629⟩,⟨true,62617564792⟩⟩, ⟨⟨false,6406778054⟩,⟨false,6426748519⟩⟩,
      ⟨⟨true,532006366⟩,⟨true,529332441⟩⟩, ⟨⟨false,57527510⟩,⟨false,57841282⟩⟩,
      ⟨⟨true,5287670⟩,⟨true,5247639⟩⟩, ⟨⟨false,588691⟩,⟨false,593458⟩⟩,
      ⟨⟨true,56912⟩,⟨true,56212⟩⟩, ⟨⟨false,6387⟩,⟨false,6579⟩⟩, ⟨⟨true,704⟩,⟨true,567⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3884195310707⟩, 133122431089,
    ![⟨⟨false,1094996454157⟩,⟨false,1095802176840⟩⟩,
      ⟨⟨true,84813104332⟩,⟨true,84613833440⟩⟩, ⟨⟨false,8190101367⟩,⟨false,8218545291⟩⟩,
      ⟨⟨true,792081861⟩,⟨true,788255241⟩⟩, ⟨⟨false,81609355⟩,⟨false,82100506⟩⟩,
      ⟨⟨true,8424957⟩,⟨true,8362448⟩⟩, ⟨⟨false,895759⟩,⟨false,903607⟩⟩,
      ⟨⟨true,95761⟩,⟨true,94726⟩⟩, ⟨⟨false,10336⟩,⟨false,10521⟩⟩,
      ⟨⟨true,1166⟩,⟨true,1084⟩⟩, ⟨⟨false,98⟩,⟨false,168⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099111451376⟩,⟨false,1099911949876⟩⟩,
      ⟨⟨true,85209688670⟩,⟨true,85009518597⟩⟩, ⟨⟨false,8231068617⟩,⟨false,8259658130⟩⟩,
      ⟨⟨true,796301140⟩,⟨true,792453495⟩⟩, ⟨⟨false,82059086⟩,⟨false,82553063⟩⟩,
      ⟨⟨true,8472906⟩,⟨true,8410024⟩⟩, ⟨⟨false,900962⟩,⟨false,908859⟩⟩,
      ⟨⟨true,96329⟩,⟨true,95288⟩⟩, ⟨⟨false,10398⟩,⟨false,10584⟩⟩,
      ⟨⟨true,1172⟩,⟨true,1090⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64623161975435⟩,⟨false,64737169233179⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z7D
