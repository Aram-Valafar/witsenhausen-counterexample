import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z104D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553493690800⟩
def d1 : SN := ⟨false,233734206383⟩
def BA : BandData :=
    ⟨⟨true,4142602620640⟩, 133308022928,
    ![⟨⟨false,1095069371074⟩,⟨false,1095628475688⟩⟩,
      ⟨⟨true,85736476355⟩,⟨true,85569474704⟩⟩, ⟨⟨false,8292729685⟩,⟨false,8316435091⟩⟩,
      ⟨⟨true,805369187⟩,⟨true,802179155⟩⟩, ⟨⟨false,83133819⟩,⟨false,83538376⟩⟩,
      ⟨⟨true,8602177⟩,⟨true,8551043⟩⟩, ⟨⟨false,916772⟩,⟨false,923173⟩⟩,
      ⟨⟨true,98146⟩,⟨true,97246⟩⟩, ⟨⟨false,10597⟩,⟨false,10819⟩⟩,
      ⟨⟨true,1228⟩,⟨true,1084⟩⟩, ⟨⟨false,79⟩,⟨false,212⟩⟩, ⟨⟨true,77⟩,⟨false,55⟩⟩],
    ![⟨⟨false,1099235413661⟩,⟨false,1099787911298⟩⟩,
      ⟨⟨true,86139781273⟩,⟨true,85972090967⟩⟩, ⟨⟨false,8334456379⟩,⟨false,8358274763⟩⟩,
      ⟨⟨true,809677929⟩,⟨true,806471474⟩⟩, ⟨⟨false,83594042⟩,⟨false,84000796⟩⟩,
      ⟨⟨true,8651315⟩,⟨true,8599893⟩⟩, ⟨⟨false,922120⟩,⟨false,928557⟩⟩,
      ⟨⟨true,98728⟩,⟨true,97824⟩⟩, ⟨⟨false,10663⟩,⟨false,10885⟩⟩,
      ⟨⟨true,1235⟩,⟨true,1092⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,54⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4142602620641⟩, 128188755934,
    ![⟨⟨false,1094051536926⟩,⟨false,1096191596780⟩⟩,
      ⟨⟨true,93023881946⟩,⟨true,92665722610⟩⟩, ⟨⟨false,8736082724⟩,⟨false,8783739553⟩⟩,
      ⟨⟨true,850585751⟩,⟨true,844596931⟩⟩, ⟨⟨false,84332384⟩,⟨false,85061431⟩⟩,
      ⟨⟨true,8609023⟩,⟨true,8521619⟩⟩, ⟨⟨false,876469⟩,⟨false,886872⟩⟩,
      ⟨⟨true,91996⟩,⟨true,90719⟩⟩, ⟨⟨false,9481⟩,⟨false,9686⟩⟩, ⟨⟨true,1047⟩,⟨true,966⟩⟩,
      ⟨⟨false,82⟩,⟨false,149⟩⟩, ⟨⟨true,43⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1098444509771⟩,⟨false,1100579782466⟩⟩,
      ⟨⟨true,93449578926⟩,⟨true,93089759439⟩⟩, ⟨⟨false,8778424510⟩,⟨false,8826315128⟩⟩,
      ⟨⟨true,854895118⟩,⟨true,848875720⟩⟩, ⟨⟨false,84772496⟩,⟨false,85505383⟩⟩,
      ⟨⟨true,8655064⟩,⟨true,8567188⟩⟩, ⟨⟨false,881244⟩,⟨false,891705⟩⟩,
      ⟨⟨true,92505⟩,⟨true,91221⟩⟩, ⟨⟨false,9535⟩,⟨false,9740⟩⟩, ⟨⟨true,1052⟩,⟨true,972⟩⟩,
      ⟨⟨false,83⟩,⟨false,149⟩⟩, ⟨⟨true,43⟩,⟨false,22⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,642380067909414⟩,⟨false,644572028921045⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z104D
