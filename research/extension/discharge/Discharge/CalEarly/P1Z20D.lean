import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z20D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929454934076⟩
def d1 : SN := ⟨false,210865565116⟩
def BA : BandData :=
    ⟨⟨true,3705486237668⟩, 129120215058,
    ![⟨⟨false,1096670555039⟩,⟨false,1097188344119⟩⟩,
      ⟨⟨true,33741300792⟩,⟨true,33562429183⟩⟩, ⟨⟨false,5144902035⟩,⟨false,5162515484⟩⟩,
      ⟨⟨true,271779933⟩,⟨true,269182770⟩⟩, ⟨⟨false,42528592⟩,⟨false,42801816⟩⟩,
      ⟨⟨true,2619553⟩,⟨true,2580384⟩⟩, ⟨⟨false,415515⟩,⟨false,419834⟩⟩,
      ⟨⟨true,27598⟩,⟨true,26935⟩⟩, ⟨⟨false,4369⟩,⟨false,4516⟩⟩, ⟨⟨true,350⟩,⟨true,253⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255211162⟩,⟨false,1099768104203⟩⟩,
      ⟨⟨true,33877188825⟩,⟨true,33697673352⟩⟩, ⟨⟨false,5166249304⟩,⟨false,5183937959⟩⟩,
      ⟨⟨true,273090253⟩,⟨true,270479243⟩⟩, ⟨⟨false,42737198⟩,⟨false,43011992⟩⟩,
      ⟨⟨true,2633343⟩,⟨true,2593938⟩⟩, ⟨⟨false,417727⟩,⟨false,422071⟩⟩,
      ⟨⟨true,27753⟩,⟨true,27081⟩⟩, ⟨⟨false,4395⟩,⟨false,4542⟩⟩, ⟨⟨true,352⟩,⟨true,253⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3705486237668⟩, 130263864766,
    ![⟨⟨false,1095806285526⟩,⟨false,1096803206107⟩⟩,
      ⟨⟨true,62756048712⟩,⟨true,62541469649⟩⟩, ⟨⟨false,6385619441⟩,⟨false,6413851191⟩⟩,
      ⟨⟨true,531811503⟩,⟨true,528080314⟩⟩, ⟨⟨false,57277503⟩,⟨false,57744208⟩⟩,
      ⟨⟨true,5286982⟩,⟨true,5226853⟩⟩, ⟨⟨false,585176⟩,⟨false,592655⟩⟩,
      ⟨⟨true,56896⟩,⟨true,55900⟩⟩, ⟨⟨false,6361⟩,⟨false,6537⟩⟩, ⟨⟨true,672⟩,⟨true,594⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099014253466⟩,⟨false,1100009227180⟩⟩,
      ⟨⟨true,63022183562⟩,⟨true,62806595894⟩⟩, ⟨⟨false,6414372794⟩,⟨false,6442756015⟩⟩,
      ⟨⟨true,534457904⟩,⟨true,530704936⟩⟩, ⟨⟨false,57571334⟩,⟨false,58040901⟩⟩,
      ⟨⟨true,5315452⟩,⟨true,5254942⟩⟩, ⟨⟨false,588384⟩,⟨false,595909⟩⟩,
      ⟨⟨true,57217⟩,⟨true,56214⟩⟩, ⟨⟨false,6398⟩,⟨false,6573⟩⟩, ⟨⟨true,676⟩,⟨true,598⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10895040803498⟩,⟨false,10920282754072⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z20D
