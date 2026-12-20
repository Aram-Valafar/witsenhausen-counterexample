import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z2D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526508357023⟩
def d1 : SN := ⟨false,220904932366⟩
def BA : BandData :=
    ⟨⟨true,3883601702976⟩, 130233414732,
    ![⟨⟨false,1096078992562⟩,⟨false,1096546221475⟩⟩,
      ⟨⟨true,62447811325⟩,⟨true,62283356205⟩⟩, ⟨⟨false,6373785792⟩,⟨false,6393633785⟩⟩,
      ⟨⟨true,528672738⟩,⟨true,526016418⟩⟩, ⟨⟨false,57180571⟩,⟨false,57492081⟩⟩,
      ⟨⟨true,5251699⟩,⟨true,5211963⟩⟩, ⟨⟨false,584845⟩,⟨false,589572⟩⟩,
      ⟨⟨true,56504⟩,⟨true,55810⟩⟩, ⟨⟨false,6341⟩,⟨false,6535⟩⟩, ⟨⟨true,699⟩,⟨true,562⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280761092⟩,⟨false,1099742542946⟩⟩,
      ⟨⟨true,62712451698⟩,⟨true,62547370146⟩⟩, ⟨⟨false,6402482193⟩,⟨false,6422420688⟩⟩,
      ⟨⟨true,531302408⟩,⟨true,528632632⟩⟩, ⟨⟨false,57474142⟩,⟨false,57787326⟩⟩,
      ⟨⟨true,5279967⟩,⟨true,5240007⟩⟩, ⟨⟨false,588056⟩,⟨false,592812⟩⟩,
      ⟨⟨true,56823⟩,⟨true,56125⟩⟩, ⟨⟨false,6379⟩,⟨false,6571⟩⟩, ⟨⟨true,702⟩,⟨true,566⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3883601702976⟩, 133112035571,
    ![⟨⟨false,1094999670744⟩,⟨false,1095804500737⟩⟩,
      ⟨⟨true,84760798227⟩,⟨true,84560999657⟩⟩, ⟨⟨false,8184540277⟩,⟨false,8213065018⟩⟩,
      ⟨⟨true,791339025⟩,⟨true,787501540⟩⟩, ⟨⟨false,81528065⟩,⟨false,82020573⟩⟩,
      ⟨⟨true,8415106⟩,⟨true,8352430⟩⟩, ⟨⟨false,894656⟩,⟨false,902525⟩⟩,
      ⟨⟨true,95630⟩,⟨true,94593⟩⟩, ⟨⟨false,10321⟩,⟨false,10507⟩⟩,
      ⟨⟨true,1164⟩,⟨true,1082⟩⟩, ⟨⟨false,97⟩,⟨false,168⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099111925073⟩,⟨false,1099911475834⟩⟩,
      ⟨⟨true,85157004980⟩,⟨true,84956311630⟩⟩, ⟨⟨false,8225467219⟩,⟨false,8254137279⟩⟩,
      ⟨⟨true,795553315⟩,⟨true,791694819⟩⟩, ⟨⟨false,81977246⟩,⟨false,82472585⟩⟩,
      ⟨⟨true,8462990⟩,⟨true,8399941⟩⟩, ⟨⟨false,899853⟩,⟨false,907769⟩⟩,
      ⟨⟨true,96198⟩,⟨true,95153⟩⟩, ⟨⟨false,10383⟩,⟨false,10569⟩⟩,
      ⟨⟨true,1171⟩,⟨true,1089⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64278115720534⟩,⟨false,64391454026568⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z2D
