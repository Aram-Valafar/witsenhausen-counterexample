import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z14D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553537932348⟩
def d1 : SN := ⟨false,233010917833⟩
def BA : BandData :=
    ⟨⟨true,4133146266112⟩, 133122456954,
    ![⟨⟨false,1095120428520⟩,⟨false,1095670490756⟩⟩,
      ⟨⟨true,84860043380⟩,⟨true,84701632279⟩⟩, ⟨⟨false,8200755819⟩,⟨false,8222963548⟩⟩,
      ⟨⟨true,792707274⟩,⟨true,789730667⟩⟩, ⟨⟨false,81786944⟩,⟨false,82162544⟩⟩,
      ⟨⟨true,8432624⟩,⟨true,8385232⟩⟩, ⟨⟨false,898491⟩,⟨false,904417⟩⟩,
      ⟨⟨true,95885⟩,⟨true,95041⟩⟩, ⟨⟨false,10349⟩,⟨false,10569⟩⟩,
      ⟨⟨true,1200⟩,⟨true,1053⟩⟩, ⟨⟨false,74⟩,⟨false,211⟩⟩, ⟨⟨true,80⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239628829⟩,⟨false,1099783694027⟩⟩,
      ⟨⟨true,85257053470⟩,⟨true,85097946800⟩⟩, ⟨⟨false,8241801085⟩,⟨false,8264118729⟩⟩,
      ⟨⟨true,796931552⟩,⟨true,793939218⟩⟩, ⟨⟨false,82237936⟩,⟨false,82615614⟩⟩,
      ⟨⟨true,8480633⟩,⟨true,8432969⟩⟩, ⟨⟨false,903715⟩,⟨false,909674⟩⟩,
      ⟨⟨true,96452⟩,⟨true,95606⟩⟩, ⟨⟨false,10412⟩,⟨false,10632⟩⟩,
      ⟨⟨true,1207⟩,⟨true,1059⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,80⟩,⟨false,57⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4133146266112⟩, 134784074318,
    ![⟨⟨false,1093511873618⟩,⟨false,1095680758741⟩⟩,
      ⟨⟨true,98830171933⟩,⟨true,98452330892⟩⟩, ⟨⟨false,9778830860⟩,⟨false,9831724244⟩⟩,
      ⟨⟨true,1004044218⟩,⟨true,997056003⟩⟩, ⟨⟨false,104740918⟩,⟨false,105635681⟩⟩,
      ⟨⟨true,11256580⟩,⟨true,11143820⟩⟩, ⟨⟨false,1205164⟩,⟨false,1219253⟩⟩,
      ⟨⟨true,133057⟩,⟨true,131267⟩⟩, ⟨⟨false,14436⟩,⟨false,14705⟩⟩,
      ⟨⟨true,1653⟩,⟨true,1570⟩⟩, ⟨⟨false,157⟩,⟨false,218⟩⟩, ⟨⟨true,48⟩,⟨false,11⟩⟩],
    ![⟨⟨false,1098430160315⟩,⟨false,1100594160004⟩⟩,
      ⟨⟨true,99332794811⟩,⟨true,98953059784⟩⟩, ⟨⟨false,9831435405⟩,⟨false,9884611127⟩⟩,
      ⟨⟨true,1009680318⟩,⟨true,1002653141⟩⟩, ⟨⟨false,105346264⟩,⟨false,106246183⟩⟩,
      ⟨⟨true,11323196⟩,⟨true,11209770⟩⟩, ⟨⟨false,1212428⟩,⟨false,1226601⟩⟩,
      ⟨⟨true,133871⟩,⟨true,132070⟩⟩, ⟨⟨false,14525⟩,⟨false,14796⟩⟩,
      ⟨⟨true,1663⟩,⟨true,1580⟩⟩, ⟨⟨false,158⟩,⟨false,219⟩⟩, ⟨⟨true,48⟩,⟨false,10⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,574857179022253⟩,⟨false,576813460674004⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z14D
