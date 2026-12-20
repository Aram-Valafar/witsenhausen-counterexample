import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z22D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553581178598⟩
def d1 : SN := ⟨false,233075497931⟩
def BA : BandData :=
    ⟨⟨true,4133982294271⟩, 133138496574,
    ![⟨⟨false,1095116023502⟩,⟨false,1095666652213⟩⟩,
      ⟨⟨true,84938105898⟩,⟨true,84779508412⟩⟩, ⟨⟨false,8208949245⟩,⟨false,8231197252⟩⟩,
      ⟨⟨true,793823343⟩,⟨true,790840671⟩⟩, ⟨⟨false,81906613⟩,⟨false,82283094⟩⟩,
      ⟨⟨true,8447484⟩,⟨true,8399973⟩⟩, ⟨⟨false,900113⟩,⟨false,906052⟩⟩,
      ⟨⟨true,96081⟩,⟨true,95238⟩⟩, ⟨⟨false,10371⟩,⟨false,10591⟩⟩,
      ⟨⟨true,1202⟩,⟨true,1056⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239350964⟩,⟨false,1099783972030⟩⟩,
      ⟨⟨true,85335675067⟩,⟨true,85176380600⟩⟩, ⟨⟨false,8250054639⟩,⟨false,8272412821⟩⟩,
      ⟨⟨true,798055065⟩,⟨true,795056626⟩⟩, ⟨⟨false,82358421⟩,⟨false,82736986⟩⟩,
      ⟨⟨true,8495591⟩,⟨true,8447810⟩⟩, ⟨⟨false,905347⟩,⟨false,911321⟩⟩,
      ⟨⟨true,96651⟩,⟨true,95802⟩⟩, ⟨⟨false,10434⟩,⟨false,10654⟩⟩,
      ⟨⟨true,1209⟩,⟨true,1062⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4133982294271⟩, 134196531431,
    ![⟨⟨false,1093561430656⟩,⟨false,1095727168860⟩⟩,
      ⟨⟨true,98313585983⟩,⟨true,97938249783⟩⟩, ⟨⟨false,9683655801⟩,⟨false,9735941131⟩⟩,
      ⟨⟨true,989680951⟩,⟨true,982804879⟩⟩, ⟨⟨false,102788442⟩,⟨false,103664850⟩⟩,
      ⟨⟨true,10997188⟩,⟨true,10887233⟩⟩, ⟨⟨false,1172282⟩,⟨false,1185962⟩⟩,
      ⟨⟨true,128854⟩,⟨true,127122⟩⟩, ⟨⟨false,13918⟩,⟨false,14180⟩⟩,
      ⟨⟨true,1588⟩,⟨true,1505⟩⟩, ⟨⟨false,148⟩,⟨false,210⟩⟩, ⟨⟨true,47⟩,⟨false,12⟩⟩],
    ![⟨⟨false,1098431697283⟩,⟨false,1100592620010⟩⟩,
      ⟨⟨true,98809013553⟩,⟨true,98431802205⟩⟩, ⟨⟨false,9735277697⟩,⟨false,9787840734⟩⟩,
      ⟨⟨true,995187109⟩,⟨true,988272926⟩⟩, ⟨⟨false,103377249⟩,⟨false,104258674⟩⟩,
      ⟨⟨true,11061698⟩,⟨true,10951097⟩⟩, ⟨⟨false,1179286⟩,⟨false,1193047⟩⟩,
      ⟨⟨true,129636⟩,⟨true,127893⟩⟩, ⟨⟨false,14004⟩,⟨false,14266⟩⟩,
      ⟨⟨true,1598⟩,⟨true,1515⟩⟩, ⟨⟨false,150⟩,⟨false,211⟩⟩, ⟨⟨true,47⟩,⟨false,12⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,580534273399564⟩,⟨false,582509886328300⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z22D
