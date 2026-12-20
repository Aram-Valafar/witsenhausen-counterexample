import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z64D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526657665777⟩
def d1 : SN := ⟨false,221324162746⟩
def BA : BandData :=
    ⟨⟨true,3890999088111⟩, 130298841542,
    ![⟨⟨false,1096048662188⟩,⟨false,1096522939158⟩⟩,
      ⟨⟨true,63312919324⟩,⟨true,63145034271⟩⟩, ⟨⟨false,6426930746⟩,⟨false,6447366324⟩⟩,
      ⟨⟨true,537367810⟩,⟨true,534635594⟩⟩, ⟨⟨false,57841935⟩,⟨false,58163767⟩⟩,
      ⟨⟨true,5347090⟩,⟨true,5306110⟩⟩, ⟨⟨false,592750⟩,⟨false,597636⟩⟩,
      ⟨⟨true,57604⟩,⟨true,56892⟩⟩, ⟨⟨false,6440⟩,⟨false,6631⟩⟩, ⟨⟨true,710⟩,⟨true,576⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099277333226⟩,⟨false,1099745972262⟩⟩,
      ⟨⟨true,63581904238⟩,⟨true,63413384170⟩⟩, ⟨⟨false,6455960228⟩,⟨false,6476488635⟩⟩,
      ⟨⟨true,540045177⟩,⟨true,537299156⟩⟩, ⟨⟨false,58139481⟩,⟨false,58463039⟩⟩,
      ⟨⟨true,5375912⟩,⟨true,5334702⟩⟩, ⟨⟨false,596010⟩,⟨false,600924⟩⟩,
      ⟨⟨true,57926⟩,⟨true,57213⟩⟩, ⟨⟨false,6477⟩,⟨false,6668⟩⟩, ⟨⟨true,714⟩,⟨true,580⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3890999088111⟩, 133243020944,
    ![⟨⟨false,1094959264013⟩,⟨false,1095776042394⟩⟩,
      ⟨⟨true,85407558057⟩,⟨true,85212325030⟩⟩, ⟨⟨false,8253517184⟩,⟨false,8281350063⟩⟩,
      ⟨⟨true,800589356⟩,⟨true,796844001⟩⟩, ⟨⟨false,82538821⟩,⟨false,83020009⟩⟩,
      ⟨⟨true,8538234⟩,⟨true,8476930⟩⟩, ⟨⟨false,908381⟩,⟨false,916089⟩⟩,
      ⟨⟨true,97264⟩,⟨true,96248⟩⟩, ⟨⟨false,10506⟩,⟨false,10688⟩⟩,
      ⟨⟨true,1185⟩,⟨true,1105⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099105679308⟩,⟨false,1099917726178⟩⟩,
      ⟨⟨true,85808452909⟩,⟨true,85612277016⟩⟩, ⟨⟨false,8294946735⟩,⟨false,8322928305⟩⟩,
      ⟨⟨true,804865873⟩,⟨true,801099288⟩⟩, ⟨⟨false,82994843⟩,⟨false,83478871⟩⟩,
      ⟨⟨true,8586943⟩,⟨true,8525267⟩⟩, ⟨⟨false,913670⟩,⟨false,921426⟩⟩,
      ⟨⟨true,97842⟩,⟨true,96818⟩⟩, ⟨⟨false,10570⟩,⟨false,10753⟩⟩,
      ⟨⟨true,1193⟩,⟨true,1111⟩⟩, ⟨⟨false,101⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,33⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,68704074469339⟩,⟨false,68826114862496⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z64D
