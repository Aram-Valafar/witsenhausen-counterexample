import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z33D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929486585507⟩
def d1 : SN := ⟨false,210957638659⟩
def BA : BandData :=
    ⟨⟨true,3707112214246⟩, 129127618611,
    ![⟨⟨false,1096664702500⟩,⟨false,1097183993990⟩⟩,
      ⟨⟨true,34113266802⟩,⟨true,33933192707⟩⟩, ⟨⟨false,5154988531⟩,⟨false,5172777174⟩⟩,
      ⟨⟨true,274870053⟩,⟨true,272251627⟩⟩, ⟨⟨false,42643696⟩,⟨false,42919750⟩⟩,
      ⟨⟨true,2649823⟩,⟨true,2610326⟩⟩, ⟨⟨false,416792⟩,⟨false,421154⟩⟩,
      ⟨⟨true,27919⟩,⟨true,27249⟩⟩, ⟨⟨false,4384⟩,⟨false,4531⟩⟩, ⟨⟨true,353⟩,⟨true,256⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254472772⟩,⟨false,1099768842938⟩⟩,
      ⟨⟨true,34250701318⟩,⟨true,34069977414⟩⟩, ⟨⟨false,5176393711⟩,⟨false,5194258576⟩⟩,
      ⟨⟨true,276195521⟩,⟨true,273563141⟩⟩, ⟨⟨false,42852946⟩,⟨false,43130583⟩⟩,
      ⟨⟨true,2663772⟩,⟨true,2624036⟩⟩, ⟨⟨false,419012⟩,⟨false,423402⟩⟩,
      ⟨⟨true,28076⟩,⟨true,27397⟩⟩, ⟨⟨false,4411⟩,⟨false,4558⟩⟩, ⟨⟨true,355⟩,⟨true,257⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3707112214246⟩, 130284278199,
    ![⟨⟨false,1095793581383⟩,⟨false,1096797664421⟩⟩,
      ⟨⟨true,63049127045⟩,⟨true,62836527244⟩⟩, ⟨⟨false,6403940185⟩,⟨false,6431917144⟩⟩,
      ⟨⟨true,534743102⟩,⟨true,531042475⟩⟩, ⟨⟨false,57505993⟩,⟨false,57969206⟩⟩,
      ⟨⟨true,5319015⟩,⟨true,5259287⟩⟩, ⟨⟨false,587911⟩,⟨false,595345⟩⟩,
      ⟨⟨true,57264⟩,⟨true,56273⟩⟩, ⟨⟨false,6395⟩,⟨false,6569⟩⟩, ⟨⟨true,677⟩,⟨true,600⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099010559187⟩,⟨false,1100012924815⟩⟩,
      ⟨⟨true,63316749900⟩,⟨true,63103120492⟩⟩, ⟨⟨false,6432806506⟩,⟨false,6460936427⟩⟩,
      ⟨⟨true,537405728⟩,⟨true,533683201⟩⟩, ⟨⟨false,57801180⟩,⟨false,58267265⟩⟩,
      ⟨⟨true,5347670⟩,⟨true,5287562⟩⟩, ⟨⟨false,591136⟩,⟨false,598618⟩⟩,
      ⟨⟨true,57587⟩,⟨true,56590⟩⟩, ⟨⟨false,6430⟩,⟨false,6607⟩⟩, ⟨⟨true,680⟩,⟨true,603⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11105417614375⟩,⟨false,11131202315550⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z33D
