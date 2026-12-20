import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z88D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553586295110⟩
def d1 : SN := ⟨false,233606153132⟩
def BA : BandData :=
    ⟨⟨true,4140913386464⟩, 133274233633,
    ![⟨⟨false,1095078677535⟩,⟨false,1095635763808⟩⟩,
      ⟨⟨true,85580979493⟩,⟨true,85416493488⟩⟩, ⟨⟨false,8276408732⟩,⟨false,8299688029⟩⟩,
      ⟨⟨true,803101751⟩,⟨true,799971955⟩⟩, ⟨⟨false,82894235⟩,⟨false,83290715⟩⟩,
      ⟨⟨true,8571660⟩,⟨true,8521566⟩⟩, ⟨⟨false,913514⟩,⟨false,919784⟩⟩,
      ⟨⟨true,97737⟩,⟨true,96852⟩⟩, ⟨⟨false,10553⟩,⟨false,10775⟩⟩,
      ⟨⟨true,1223⟩,⟨true,1079⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩],
    ![⟨⟨false,1099236329105⟩,⟨false,1099786995395⟩⟩,
      ⟨⟨true,85983164382⟩,⟨true,85817984993⟩⟩, ⟨⟨false,8318013484⟩,⟨false,8341405200⟩⟩,
      ⟨⟨true,807395363⟩,⟨true,804249303⟩⟩, ⟨⟨false,83352807⟩,⟨false,83751454⟩⟩,
      ⟨⟨true,8620593⟩,⟨true,8570214⟩⟩, ⟨⟨false,918841⟩,⟨false,925147⟩⟩,
      ⟨⟨true,98317⟩,⟨true,97428⟩⟩, ⟨⟨false,10617⟩,⟨false,10839⟩⟩,
      ⟨⟨true,1230⟩,⟨true,1086⟩⟩, ⟨⟨false,78⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4140913386464⟩, 129358944665,
    ![⟨⟨false,1093958430227⟩,⟨false,1096102632073⟩⟩,
      ⟨⟨true,94055240259⟩,⟨true,93694872104⟩⟩, ⟨⟨false,8916960201⟩,⟨false,8965312476⟩⟩,
      ⟨⟨true,876583827⟩,⟨true,870454949⟩⟩, ⟨⟨false,87717363⟩,⟨false,88470114⟩⟩,
      ⟨⟨true,9038066⟩,⟨true,8947017⟩⟩, ⟨⟨false,928629⟩,⟨false,939560⟩⟩,
      ⟨⟨true,98361⟩,⟨true,97012⟩⟩, ⟨⟨false,10234⟩,⟨false,10447⟩⟩,
      ⟨⟨true,1136⟩,⟨true,1056⟩⟩, ⟨⟨false,93⟩,⟨false,158⟩⟩, ⟨⟨true,43⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1098442404767⟩,⟨false,1100581891566⟩⟩,
      ⟨⟨true,94493977024⟩,⟨true,94131904227⟩⟩, ⟨⟨false,8961002922⟩,⟨false,9009597075⟩⟩,
      ⟨⟨true,881108257⟩,⟨true,874947482⟩⟩, ⟨⟨false,88183680⟩,⟨false,88940472⟩⟩,
      ⟨⟨true,9087297⟩,⟨true,8995748⟩⟩, ⟨⟨false,933781⟩,⟨false,944773⟩⟩,
      ⟨⟨true,98916⟩,⟨true,97559⟩⟩, ⟨⟨false,10292⟩,⟨false,10506⟩⟩,
      ⟨⟨true,1143⟩,⟨true,1062⟩⟩, ⟨⟨false,94⟩,⟨false,159⟩⟩, ⟨⟨true,43⟩,⟨false,21⟩⟩,
      ⟨⟨true,21⟩,⟨false,42⟩⟩, ⟨⟨true,31⟩,⟨false,31⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,629770543530783⟩,⟨false,631917587417828⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z88D
