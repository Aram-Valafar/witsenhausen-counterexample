import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z42D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929486585911⟩
def d1 : SN := ⟨false,211021361421⟩
def BA : BandData :=
    ⟨⟨true,3708244551292⟩, 129133123699,
    ![⟨⟨false,1096660484243⟩,⟨false,1097181071181⟩⟩,
      ⟨⟨true,34370717192⟩,⟨true,34189103341⟩⟩, ⟨⟨false,5161994835⟩,⟨false,5179989687⟩⟩,
      ⟨⟨true,277013162⟩,⟨true,274370026⟩⟩, ⟨⟨false,42723591⟩,⟨false,43002781⟩⟩,
      ⟨⟨true,2670848⟩,⟨true,2630985⟩⟩, ⟨⟨false,417679⟩,⟨false,422086⟩⟩,
      ⟨⟨true,28146⟩,⟨true,27467⟩⟩, ⟨⟨false,4395⟩,⟨false,4543⟩⟩, ⟨⟨true,356⟩,⟨true,258⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099253842389⟩,⟨false,1099769473616⟩⟩,
      ⟨⟨true,34509220771⟩,⟨true,34326954578⟩⟩, ⟨⟨false,5183440493⟩,⟨false,5201512272⟩⟩,
      ⟨⟨true,278349124⟩,⟨true,275691932⟩⟩, ⟨⟨false,42933295⟩,⟨false,43214078⟩⟩,
      ⟨⟨true,2684908⟩,⟨true,2644806⟩⟩, ⟨⟨false,419904⟩,⟨false,424338⟩⟩,
      ⟨⟨true,28299⟩,⟨true,27618⟩⟩, ⟨⟨false,4420⟩,⟨false,4567⟩⟩, ⟨⟨true,358⟩,⟨true,259⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3708244551292⟩, 130299243545,
    ![⟨⟨false,1095784523357⟩,⟨false,1096794072809⟩⟩,
      ⟨⟨true,63252109951⟩,⟨true,63039542657⟩⟩, ⟨⟨false,6416572017⟩,⟨false,6444554859⟩⟩,
      ⟨⟨true,536783747⟩,⟨true,533081169⟩⟩, ⟨⟨false,57663423⟩,⟨false,58127067⟩⟩,
      ⟨⟨true,5341391⟩,⟨true,5281599⟩⟩, ⟨⟨false,589794⟩,⟨false,597239⟩⟩,
      ⟨⟨true,57522⟩,⟨true,56529⟩⟩, ⟨⟨false,6416⟩,⟨false,6592⟩⟩, ⟨⟨true,679⟩,⟨true,603⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099007780898⟩,⟨false,1100015705646⟩⟩,
      ⟨⟨true,63520761332⟩,⟨true,63307153503⟩⟩, ⟨⟨false,6445516884⟩,⟨false,6473653793⟩⟩,
      ⟨⟨true,539457639⟩,⟨true,535733045⟩⟩, ⟨⟨false,57959552⟩,⟨false,58426077⟩⟩,
      ⟨⟨true,5370177⟩,⟨true,5310001⟩⟩, ⟨⟨false,593031⟩,⟨false,600522⟩⟩,
      ⟨⟨true,57847⟩,⟨true,56848⟩⟩, ⟨⟨false,6453⟩,⟨false,6630⟩⟩, ⟨⟨true,683⟩,⟨true,606⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11253634350045⟩,⟨false,11279812275659⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z42D
