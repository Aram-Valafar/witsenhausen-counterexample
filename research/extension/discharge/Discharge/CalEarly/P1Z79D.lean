import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z79D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929412637267⟩
def d1 : SN := ⟨false,211175283621⟩
def BA : BandData :=
    ⟨⟨true,3711003469094⟩, 129114586234,
    ![⟨⟨false,1096765639293⟩,⟨false,1097058461675⟩⟩,
      ⟨⟨true,34949439776⟩,⟨true,34847895303⟩⟩, ⟨⟨false,5182843685⟩,⟨false,5193909396⟩⟩,
      ⟨⟨true,281650115⟩,⟨true,280019207⟩⟩, ⟨⟨false,42969362⟩,⟨false,43155529⟩⟩,
      ⟨⟨true,2714541⟩,⟨true,2687973⟩⟩, ⟨⟨false,420526⟩,⟨false,423686⟩⟩,
      ⟨⟨true,28589⟩,⟨true,28087⟩⟩, ⟨⟨false,4431⟩,⟨false,4561⟩⟩, ⟨⟨true,362⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366589653⟩,⟨false,1099656685033⟩⟩,
      ⟨⟨true,35090408811⟩,⟨true,34988437245⟩⟩, ⟨⟨false,5204400120⟩,⟨false,5215521099⟩⟩,
      ⟨⟨true,283009157⟩,⟨true,281368519⟩⟩, ⟨⟨false,43180377⟩,⟨false,43367743⟩⟩,
      ⟨⟨true,2728837⟩,⟨true,2702093⟩⟩, ⟨⟨false,422766⟩,⟨false,425947⟩⟩,
      ⟨⟨true,28747⟩,⟨true,28245⟩⟩, ⟨⟨false,4455⟩,⟨false,4585⟩⟩, ⟨⟨true,363⟩,⟨true,268⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711003469094⟩, 130305032918,
    ![⟨⟨false,1095913327039⟩,⟨false,1096634270549⟩⟩,
      ⟨⟨true,63702659120⟩,⟨true,63566645006⟩⟩, ⟨⟨false,6451960190⟩,⟨false,6470554281⟩⟩,
      ⟨⟨true,541113741⟩,⟨true,538613096⟩⟩, ⟨⟨false,58117068⟩,⟨false,58440599⟩⟩,
      ⟨⟨true,5386879⟩,⟨true,5344387⟩⟩, ⟨⟨false,595390⟩,⟨false,600843⟩⟩,
      ⟨⟨true,58024⟩,⟨true,57274⟩⟩, ⟨⟨false,6487⟩,⟨false,6633⟩⟩, ⟨⟨true,685⟩,⟨true,612⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099150668746⟩,⟨false,1099872705344⟩⟩,
      ⟨⟨true,63973664914⟩,⟨true,63836846295⟩⟩, ⟨⟨false,6481115580⟩,⟨false,6499827496⟩⟩,
      ⟨⟨true,543812097⟩,⟨true,541294808⟩⟩, ⟨⟨false,58415839⟩,⟨false,58741588⟩⟩,
      ⟨⟨true,5415934⟩,⟨true,5373146⟩⟩, ⟨⟨false,598657⟩,⟨false,604149⟩⟩,
      ⟨⟨true,58352⟩,⟨true,57598⟩⟩, ⟨⟨false,6524⟩,⟨false,6671⟩⟩, ⟨⟨true,689⟩,⟨true,616⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11626886147048⟩,⟨false,11641753358610⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z79D
