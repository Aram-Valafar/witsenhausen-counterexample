import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z70D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526645598387⟩
def d1 : SN := ⟨false,221364647394⟩
def BA : BandData :=
    ⟨⟨true,3891719179904⟩, 130305549654,
    ![⟨⟨false,1096045610708⟩,⟨false,1096520768527⟩⟩,
      ⟨⟨true,63396478212⟩,⟨true,63227723664⟩⟩, ⟨⟨false,6432071346⟩,⟨false,6452637635⟩⟩,
      ⟨⟨true,538214085⟩,⟨true,535465106⟩⟩, ⟨⟨false,57905935⟩,⟨false,58229931⟩⟩,
      ⟨⟨true,5356426⟩,⟨true,5315182⟩⟩, ⟨⟨false,593516⟩,⟨false,598433⟩⟩,
      ⟨⟨true,57713⟩,⟨true,56996⟩⟩, ⟨⟨false,6449⟩,⟨false,6641⟩⟩, ⟨⟨true,712⟩,⟨true,577⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099276920322⟩,⟨false,1099746385342⟩⟩,
      ⟨⟨true,63665882895⟩,⟨true,63496493983⟩⟩, ⟨⟨false,6461133344⟩,⟨false,6481792698⟩⟩,
      ⟨⟨true,540896085⟩,⟨true,538133258⟩⟩, ⟨⟨false,58203873⟩,⟨false,58529602⟩⟩,
      ⟨⟨true,5385299⟩,⟨true,5343823⟩⟩, ⟨⟨false,596775⟩,⟨false,601725⟩⟩,
      ⟨⟨true,58038⟩,⟨true,57318⟩⟩, ⟨⟨false,6486⟩,⟨false,6677⟩⟩, ⟨⟨true,715⟩,⟨true,581⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3891719179904⟩, 133256185337,
    ![⟨⟨false,1094955186871⟩,⟨false,1095773433368⟩⟩,
      ⟨⟨true,85470201589⟩,⟨true,85274661200⟩⟩, ⟨⟨false,8260153257⟩,⟨false,8288038706⟩⟩,
      ⟨⟨true,801494989⟩,⟨true,797742017⟩⟩, ⟨⟨false,82636207⟩,⟨false,83118458⟩⟩,
      ⟨⟨true,8550362⟩,⟨true,8488919⟩⟩, ⟨⟨false,909705⟩,⟨false,917431⟩⟩,
      ⟨⟨true,97427⟩,⟨true,96407⟩⟩, ⟨⟨false,10524⟩,⟨false,10706⟩⟩,
      ⟨⟨true,1187⟩,⟨true,1106⟩⟩, ⟨⟨false,101⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099104948225⟩,⟨false,1099918457803⟩⟩,
      ⟨⟨true,85871549898⟩,⟨true,85675064573⟩⟩, ⟨⟨false,8301631764⟩,⟨false,8329666243⟩⟩,
      ⟨⟨true,805777578⟩,⟨true,802003328⟩⟩, ⟨⟨false,83092894⟩,⟨false,83577993⟩⟩,
      ⟨⟨true,8599153⟩,⟨true,8537334⟩⟩, ⟨⟨false,915002⟩,⟨false,922776⟩⟩,
      ⟨⟨true,98005⟩,⟨true,96980⟩⟩, ⟨⟨false,10589⟩,⟨false,10771⟩⟩,
      ⟨⟨true,1194⟩,⟨true,1114⟩⟩, ⟨⟨false,102⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,34⟩,⟨false,33⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,69149861227813⟩,⟨false,69272817741783⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z70D
