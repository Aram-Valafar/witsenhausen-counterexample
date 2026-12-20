import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z40D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929488134560⟩
def d1 : SN := ⟨false,211007202305⟩
def BA : BandData :=
    ⟨⟨true,3707992450462⟩, 129131815073,
    ![⟨⟨false,1096661449446⟩,⟨false,1097181694246⟩⟩,
      ⟨⟨true,34313462958⟩,⟨true,34132348260⟩⟩, ⟨⟨false,5160443302⟩,⟨false,5178373552⟩⟩,
      ⟨⟨true,276535976⟩,⟨true,273900543⟩⟩, ⟨⟨false,42705921⟩,⟨false,42984151⟩⟩,
      ⟨⟨true,2666160⟩,⟨true,2626413⟩⟩, ⟨⟨false,417484⟩,⟨false,421878⟩⟩,
      ⟨⟨true,28096⟩,⟨true,27419⟩⟩, ⟨⟨false,4392⟩,⟨false,4540⟩⟩, ⟨⟨true,355⟩,⟨true,258⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254002521⟩,⟨false,1099769313409⟩⟩,
      ⟨⟨true,34451729185⟩,⟨true,34269962357⟩⟩, ⟨⟨false,5181879938⟩,⟨false,5199886960⟩⟩,
      ⟨⟨true,277869603⟩,⟨true,275220139⟩⟩, ⟨⟨false,42915521⟩,⟨false,43195349⟩⟩,
      ⟨⟨true,2680198⟩,⟨true,2640209⟩⟩, ⟨⟨false,419706⟩,⟨false,424127⟩⟩,
      ⟨⟨true,28248⟩,⟨true,27571⟩⟩, ⟨⟨false,4418⟩,⟨false,4566⟩⟩, ⟨⟨true,357⟩,⟨true,260⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3707992450462⟩, 130295770751,
    ![⟨⟨false,1095786594628⟩,⟨false,1096794821488⟩⟩,
      ⟨⟨true,63206884883⟩,⟨true,62994607021⟩⟩, ⟨⟨false,6413780954⟩,⟨false,6441721921⟩⟩,
      ⟨⟨true,536327537⟩,⟨true,532630547⟩⟩, ⟨⟨false,57628687⟩,⟨false,58091597⟩⟩,
      ⟨⟨true,5336375⟩,⟨true,5276673⟩⟩, ⟨⟨false,589379⟩,⟨false,596812⟩⟩,
      ⟨⟨true,57463⟩,⟨true,56473⟩⟩, ⟨⟨false,6412⟩,⟨false,6587⟩⟩, ⟨⟨true,679⟩,⟨true,601⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099008440049⟩,⟨false,1100015045891⟩⟩,
      ⟨⟨true,63475308127⟩,⟨true,63261991347⟩⟩, ⟨⟨false,6442708344⟩,⟨false,6470803129⟩⟩,
      ⟨⟨true,538998918⟩,⟨true,535279946⟩⟩, ⟨⟨false,57924607⟩,⟨false,58390396⟩⟩,
      ⟨⟨true,5365132⟩,⟨true,5305046⟩⟩, ⟨⟨false,592613⟩,⟨false,600093⟩⟩,
      ⟨⟨true,57788⟩,⟨true,56793⟩⟩, ⟨⟨false,6449⟩,⟨false,6625⟩⟩, ⟨⟨true,682⟩,⟨true,605⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11220514207438⟩,⟨false,11246602005143⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z40D
