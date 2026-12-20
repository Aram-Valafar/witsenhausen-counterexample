import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z21D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553576279241⟩
def d1 : SN := ⟨false,233067428404⟩
def BA : BandData :=
    ⟨⟨true,4133877741737⟩, 133136489722,
    ![⟨⟨false,1095116574304⟩,⟨false,1095667132123⟩⟩,
      ⟨⟨true,84928352879⟩,⟨true,84769778702⟩⟩, ⟨⟨false,8207924762⟩,⟨false,8230167734⟩⟩,
      ⟨⟨true,793683802⟩,⟨true,790701890⟩⟩, ⟨⟨false,81891644⟩,⟨false,82268015⟩⟩,
      ⟨⟨true,8445625⟩,⟨true,8398129⟩⟩, ⟨⟨false,899908⟩,⟨false,905848⟩⟩,
      ⟨⟨true,96057⟩,⟨true,95213⟩⟩, ⟨⟨false,10369⟩,⟨false,10588⟩⟩,
      ⟨⟨true,1202⟩,⟨true,1055⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239385721⟩,⟨false,1099783937255⟩⟩,
      ⟨⟨true,85325852146⟩,⟨true,85166581165⟩⟩, ⟨⟨false,8249022639⟩,⟨false,8271375750⟩⟩,
      ⟨⟨true,797914594⟩,⟨true,794916916⟩⟩, ⟨⟨false,82343350⟩,⟨false,82721805⟩⟩,
      ⟨⟨true,8493719⟩,⟨true,8445953⟩⟩, ⟨⟨false,905143⟩,⟨false,911115⟩⟩,
      ⟨⟨true,96626⟩,⟨true,95778⟩⟩, ⟨⟨false,10431⟩,⟨false,10652⟩⟩,
      ⟨⟨true,1209⟩,⟨true,1062⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4133877741737⟩, 134269964309,
    ![⟨⟨false,1093555249573⟩,⟨false,1095721381725⟩⟩,
      ⟨⟨true,98378158467⟩,⟨true,98002509367⟩⟩, ⟨⟨false,9695525504⟩,⟨false,9747886620⟩⟩,
      ⟨⟨true,991468600⟩,⟨true,984578582⟩⟩, ⟨⟨false,103030961⟩,⟨false,103909648⟩⟩,
      ⟨⟨true,11029344⟩,⟨true,10919040⟩⟩, ⟨⟨false,1176351⟩,⟨false,1190081⟩⟩,
      ⟨⟨true,129373⟩,⟨true,127633⟩⟩, ⟨⟨false,13982⟩,⟨false,14245⟩⟩,
      ⟨⟨true,1596⟩,⟨true,1513⟩⟩, ⟨⟨false,149⟩,⟨false,211⟩⟩, ⟨⟨true,47⟩,⟨false,12⟩⟩],
    ![⟨⟨false,1098431504865⟩,⟨false,1100592812807⟩⟩,
      ⟨⟨true,98874481553⟩,⟨true,98496954958⟩⟩, ⟨⟨false,9747269453⟩,⟨false,9799908851⟩⟩,
      ⟨⟨true,996990867⟩,⟨true,990062631⟩⟩, ⟨⟨false,103621814⟩,⟨false,104505536⟩⟩,
      ⟨⟨true,11094115⟩,⟨true,10983162⟩⟩, ⟨⟨false,1183386⟩,⟨false,1197198⟩⟩,
      ⟨⟨true,130158⟩,⟨true,128408⟩⟩, ⟨⟨false,14068⟩,⟨false,14332⟩⟩,
      ⟨⟨true,1606⟩,⟨true,1523⟩⟩, ⟨⟨false,151⟩,⟨false,212⟩⟩, ⟨⟨true,48⟩,⟨false,11⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,579821304646568⟩,⟨false,581794489171302⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z21D
