import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z100D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526515360497⟩
def d1 : SN := ⟨false,221566836926⟩
def BA : BandData :=
    ⟨⟨true,3895330734971⟩, 130339389481,
    ![⟨⟨false,1096030294463⟩,⟨false,1096509882982⟩⟩,
      ⟨⟨true,63813138587⟩,⟨true,63640035364⟩⟩, ⟨⟨false,6457864143⟩,⟨false,6479085925⟩⟩,
      ⟨⟨true,542446047⟩,⟨true,539612888⟩⟩, ⟨⟨false,58227457⟩,⟨false,58562323⟩⟩,
      ⟨⟨true,5403168⟩,⟨true,5360610⟩⟩, ⟨⟨false,597361⟩,⟨false,602442⟩⟩,
      ⟨⟨true,58254⟩,⟨true,57519⟩⟩, ⟨⟨false,6496⟩,⟨false,6688⟩⟩, ⟨⟨true,719⟩,⟨true,584⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099274842748⟩,⟨false,1099748463808⟩⟩,
      ⟨⟨true,64084642330⟩,⟨true,63910907968⟩⟩, ⟨⟨false,6487089522⟩,⟨false,6508405542⟩⟩,
      ⟨⟨true,545151275⟩,⟨true,542304035⟩⟩, ⟨⟨false,58527344⟩,⟨false,58863978⟩⟩,
      ⟨⟨true,5432313⟩,⟨true,5389517⟩⟩, ⟨⟨false,600647⟩,⟨false,605759⟩⟩,
      ⟨⟨true,58583⟩,⟨true,57845⟩⟩, ⟨⟨false,6534⟩,⟨false,6727⟩⟩, ⟨⟨true,723⟩,⟨true,587⟩⟩,
      ⟨⟨false,26⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3895330734971⟩, 133322345662,
    ![⟨⟨false,1094934754703⟩,⟨false,1095760381177⟩⟩,
      ⟨⟨true,85782574624⟩,⟨true,85585487900⟩⟩, ⟨⟨false,8293385667⟩,⟨false,8321535667⟩⟩,
      ⟨⟨true,806028939⟩,⟨true,802237615⟩⟩, ⟨⟨false,83124818⟩,⟨false,83612429⟩⟩,
      ⟨⟨true,8611209⟩,⟨true,8549053⟩⟩, ⟨⟨false,916354⟩,⟨false,924174⟩⟩,
      ⟨⟨true,98239⟩,⟨true,97209⟩⟩, ⟨⟨false,10615⟩,⟨false,10797⟩⟩,
      ⟨⟨true,1197⟩,⟨true,1119⟩⟩, ⟨⟨false,103⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099101273287⟩,⟨false,1099922135473⟩⟩,
      ⟨⟨true,86186193087⟩,⟨true,85988151034⟩⟩, ⟨⟨false,8335109797⟩,⟨false,8363410545⟩⟩,
      ⟨⟨true,810341998⟩,⟨true,806529147⟩⟩, ⟨⟨false,83584846⟩,⟨false,84075341⟩⟩,
      ⟨⟨true,8660406⟩,⟨true,8597872⟩⟩, ⟨⟨false,921698⟩,⟨false,929565⟩⟩,
      ⟨⟨true,98824⟩,⟨true,97787⟩⟩, ⟨⟨false,10679⟩,⟨false,10861⟩⟩,
      ⟨⟨true,1205⟩,⟨true,1126⟩⟩, ⟨⟨false,103⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,71427058172679⟩,⟨false,71554708725810⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z100D
