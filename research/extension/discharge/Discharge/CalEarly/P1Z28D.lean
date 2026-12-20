import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z28D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929478839749⟩
def d1 : SN := ⟨false,210922229789⟩
def BA : BandData :=
    ⟨⟨true,3706485491792⟩, 129124760902,
    ![⟨⟨false,1096666959215⟩,⟨false,1097185674274⟩⟩,
      ⟨⟨true,33970291069⟩,⟨true,33790679551⟩⟩, ⟨⟨false,5151096338⟩,⟨false,5168817486⟩⟩,
      ⟨⟨true,273681839⟩,⟨true,271071604⟩⟩, ⟨⟨false,42599271⟩,⟨false,42874235⟩⟩,
      ⟨⟨true,2638182⟩,⟨true,2598810⟩⟩, ⟨⟨false,416299⟩,⟨false,420646⟩⟩,
      ⟨⟨true,27796⟩,⟨true,27128⟩⟩, ⟨⟨false,4379⟩,⟨false,4527⟩⟩, ⟨⟨true,352⟩,⟨true,254⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254756039⟩,⟨false,1099768559539⟩⟩,
      ⟨⟨true,34107130940⟩,⟨true,33926871894⟩⟩, ⟨⟨false,5172479166⟩,⟨false,5190276145⟩⟩,
      ⟨⟨true,275001479⟩,⟨true,272377334⟩⟩, ⟨⟨false,42808273⟩,⟨false,43084814⟩⟩,
      ⟨⟨true,2652069⟩,⟨true,2612462⟩⟩, ⟨⟨false,418515⟩,⟨false,422888⟩⟩,
      ⟨⟨true,27950⟩,⟨true,27278⟩⟩, ⟨⟨false,4404⟩,⟨false,4551⟩⟩, ⟨⟨true,353⟩,⟨true,256⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3706485491792⟩, 130276397792,
    ![⟨⟨false,1095798475535⟩,⟨false,1096799796898⟩⟩,
      ⟨⟨true,62936515199⟩,⟨true,62723155012⟩⟩, ⟨⟨false,6396884753⟩,⟨false,6424959728⟩⟩,
      ⟨⟨true,533615542⟩,⟨true,529903148⟩⟩, ⟨⟨false,57417959⟩,⟨false,57882520⟩⟩,
      ⟨⟨true,5306687⟩,⟨true,5246803⟩⟩, ⟨⟨false,586857⟩,⟨false,594307⟩⟩,
      ⟨⟨true,57124⟩,⟨true,56128⟩⟩, ⟨⟨false,6381⟩,⟨false,6556⟩⟩, ⟨⟨true,675⟩,⟨true,598⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099011983563⟩,⟨false,1100011499142⟩⟩,
      ⟨⟨true,63203565722⟩,⟨true,62989184017⟩⟩, ⟨⟨false,6425707563⟩,⟨false,6453934926⟩⟩,
      ⟨⟨true,536271927⟩,⟨true,532537672⟩⟩, ⟨⟨false,57712627⟩,⟨false,58180051⟩⟩,
      ⟨⟨true,5335272⟩,⟨true,5275006⟩⟩, ⟨⟨false,590075⟩,⟨false,597575⟩⟩,
      ⟨⟨true,57445⟩,⟨true,56445⟩⟩, ⟨⟨false,6418⟩,⟨false,6594⟩⟩, ⟨⟨true,679⟩,⟨true,602⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11023987255627⟩,⟨false,11049561728245⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z28D
