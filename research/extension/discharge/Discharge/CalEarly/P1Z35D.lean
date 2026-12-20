import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z35D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929488134490⟩
def d1 : SN := ⟨false,210971800758⟩
def BA : BandData :=
    ⟨⟨true,3707363374175⟩, 129128765296,
    ![⟨⟨false,1096663797531⟩,⟨false,1097183319352⟩⟩,
      ⟨⟨true,34170426145⟩,⟨true,33990166988⟩⟩, ⟨⟨false,5156549871⟩,⟨false,5174365552⟩⟩,
      ⟨⟨true,275345236⟩,⟨true,272723534⟩⟩, ⟨⟨false,42661520⟩,⟨false,42938006⟩⟩,
      ⟨⟨true,2654476⟩,⟨true,2614929⟩⟩, ⟨⟨false,416991⟩,⟨false,421359⟩⟩,
      ⟨⟨true,27971⟩,⟨true,27297⟩⟩, ⟨⟨false,4387⟩,⟨false,4535⟩⟩, ⟨⟨true,352⟩,⟨true,256⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254359057⟩,⟨false,1099768956706⟩⟩,
      ⟨⟨true,34308098471⟩,⟨true,34127188589⟩⟩, ⟨⟨false,5177964021⟩,⟨false,5195856080⟩⟩,
      ⟨⟨true,276673034⟩,⟨true,274037354⟩⟩, ⟨⟨false,42870867⟩,⟨false,43148944⟩⟩,
      ⟨⟨true,2668451⟩,⟨true,2628666⟩⟩, ⟨⟨false,419211⟩,⟨false,423605⟩⟩,
      ⟨⟨true,28125⟩,⟨true,27448⟩⟩, ⟨⟨false,4412⟩,⟨false,4559⟩⟩, ⟨⟨true,355⟩,⟨true,258⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3707363374175⟩, 130287440566,
    ![⟨⟨false,1095791620938⟩,⟨false,1096796811051⟩⟩,
      ⟨⟨true,63094133083⟩,⟨true,62881837128⟩⟩, ⟨⟨false,6406765500⟩,⟨false,6434703236⟩⟩,
      ⟨⟨true,535194135⟩,⟨true,531498224⟩⟩, ⟨⟨false,57541259⟩,⟨false,58003932⟩⟩,
      ⟨⟨true,5323949⟩,⟨true,5264285⟩⟩, ⟨⟨false,588332⟩,⟨false,595760⟩⟩,
      ⟨⟨true,57320⟩,⟨true,56330⟩⟩, ⟨⟨false,6399⟩,⟨false,6574⟩⟩, ⟨⟨true,677⟩,⟨true,600⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099009988218⟩,⟨false,1100013496306⟩⟩,
      ⟨⟨true,63361984878⟩,⟨true,63148656073⟩⟩, ⟨⟨false,6435649252⟩,⟨false,6463740193⟩⟩,
      ⟨⟨true,537859259⟩,⟨true,534141428⟩⟩, ⟨⟨false,57836658⟩,⟨false,58302201⟩⟩,
      ⟨⟨true,5352632⟩,⟨true,5292585⟩⟩, ⟨⟨false,591561⟩,⟨false,599037⟩⟩,
      ⟨⟨true,57645⟩,⟨true,56648⟩⟩, ⟨⟨false,6436⟩,⟨false,6612⟩⟩, ⟨⟨true,681⟩,⟨true,604⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11138171998705⟩,⟨false,11164041319531⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z35D
