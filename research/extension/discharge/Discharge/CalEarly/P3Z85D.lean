import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z85D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553599600830⟩
def d1 : SN := ⟨false,233582116926⟩
def BA : BandData :=
    ⟨⟨true,4140597040766⟩, 133267913387,
    ![⟨⟨false,1095080420879⟩,⟨false,1095637129531⟩⟩,
      ⟨⟨true,85551785269⟩,⟨true,85387770891⟩⟩, ⟨⟨false,8273350900⟩,⟨false,8296550410⟩⟩,
      ⟨⟨true,802676880⟩,⟨true,799558350⟩⟩, ⟨⟨false,82849387⟩,⟨false,83244358⟩⟩,
      ⟨⟨true,8565948⟩,⟨true,8516046⟩⟩, ⟨⟨false,912905⟩,⟨false,919151⟩⟩,
      ⟨⟨true,97661⟩,⟨true,96778⟩⟩, ⟨⟨false,10545⟩,⟨false,10765⟩⟩,
      ⟨⟨true,1222⟩,⟨true,1078⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099236500372⟩,⟨false,1099786824041⟩⟩,
      ⟨⟨true,85953760283⟩,⟨true,85789051634⟩⟩, ⟨⟨false,8314932824⟩,⟨false,8338244650⟩⟩,
      ⟨⟨true,806967658⟩,⟨true,803832898⟩⟩, ⟨⟨false,83307651⟩,⟨false,83704783⟩⟩,
      ⟨⟨true,8614844⟩,⟨true,8564659⟩⟩, ⟨⟨false,918227⟩,⟨false,924507⟩⟩,
      ⟨⟨true,98240⟩,⟨true,97355⟩⟩, ⟨⟨false,10609⟩,⟨false,10830⟩⟩,
      ⟨⟨true,1230⟩,⟨true,1085⟩⟩, ⟨⟨false,78⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,67⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4140597040766⟩, 129578439247,
    ![⟨⟨false,1093940863216⟩,⟨false,1096085835542⟩⟩,
      ⟨⟨true,94248633819⟩,⟨true,93887850380⟩⟩, ⟨⟨false,8951096678⟩,⟨false,8999579985⟩⟩,
      ⟨⟨true,881518503⟩,⟨true,875363116⟩⟩, ⟨⟨false,88363502⟩,⟨false,89120762⟩⟩,
      ⟨⟨true,9120415⟩,⟨true,9028669⟩⟩, ⟨⟨false,938695⟩,⟨false,949728⟩⟩,
      ⟨⟨true,99596⟩,⟨true,98233⟩⟩, ⟨⟨false,10381⟩,⟨false,10595⟩⟩,
      ⟨⟨true,1154⟩,⟨true,1073⟩⟩, ⟨⟨false,95⟩,⟨false,160⟩⟩, ⟨⟨true,43⟩,⟨false,20⟩⟩],
    ![⟨⟨false,1098442013008⟩,⟨false,1100582284089⟩⟩,
      ⟨⟨true,94689845783⟩,⟨true,94327349275⟩⟩, ⟨⟨false,8995464094⟩,⟨false,9044190816⟩⟩,
      ⟨⟨true,886084213⟩,⟨true,879896676⟩⟩, ⟨⟨false,88834878⟩,⟨false,89596216⟩⟩,
      ⟨⟨true,9170266⟩,⟨true,9078013⟩⟩, ⟨⟨false,943921⟩,⟨false,955015⟩⟩,
      ⟨⟨true,100159⟩,⟨true,98789⟩⟩, ⟨⟨false,10440⟩,⟨false,10656⟩⟩,
      ⟨⟨true,1161⟩,⟨true,1080⟩⟩, ⟨⟨false,96⟩,⟨false,161⟩⟩, ⟨⟨true,43⟩,⟨false,20⟩⟩,
      ⟨⟨true,21⟩,⟨false,42⟩⟩, ⟨⟨true,31⟩,⟨false,31⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,627436431490393⟩,⟨false,629575166719309⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z85D
