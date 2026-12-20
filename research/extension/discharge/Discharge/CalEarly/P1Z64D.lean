import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z64D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929449947816⟩
def d1 : SN := ⟨false,211122219358⟩
def BA : BandData :=
    ⟨⟨true,3710048538178⟩, 129110017768,
    ![⟨⟨false,1096769151320⟩,⟨false,1097060996965⟩⟩,
      ⟨⟨true,34735806727⟩,⟨true,34635271186⟩⟩, ⟨⟨false,5176879476⟩,⟨false,5187813306⟩⟩,
      ⟨⟨true,279869319⟩,⟨true,278254302⟩⟩, ⟨⟨false,42901199⟩,⟨false,43085375⟩⟩,
      ⟨⟨true,2697063⟩,⟨true,2670728⟩⟩, ⟨⟨false,419769⟩,⟨false,422900⟩⟩,
      ⟨⟨true,28403⟩,⟨true,27904⟩⟩, ⟨⟨false,4419⟩,⟨false,4552⟩⟩, ⟨⟨true,360⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367063882⟩,⟨false,1099656210680⟩⟩,
      ⟨⟨true,34875886546⟩,⟨true,34774925153⟩⟩, ⟨⟨false,5198401441⟩,⟨false,5209390123⟩⟩,
      ⟨⟨true,281219629⟩,⟨true,279594940⟩⟩, ⟨⟨false,43111834⟩,⟨false,43297197⟩⟩,
      ⟨⟨true,2711265⟩,⟨true,2684755⟩⟩, ⟨⟨false,422003⟩,⟨false,425158⟩⟩,
      ⟨⟨true,28561⟩,⟨true,28060⟩⟩, ⟨⟨false,4445⟩,⟨false,4577⟩⟩, ⟨⟨true,361⟩,⟨true,264⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710048538178⟩, 130291929507,
    ![⟨⟨false,1095920831318⟩,⟨false,1096637405946⟩⟩,
      ⟨⟨true,63534021390⟩,⟨true,63398762262⟩⟩, ⟨⟨false,6441404803⟩,⟨false,6459893205⟩⟩,
      ⟨⟨true,539406138⟩,⟨true,536919558⟩⟩, ⟨⟨false,57985283⟩,⟨false,58306970⟩⟩,
      ⟨⟨true,5368068⟩,⟨true,5325811⟩⟩, ⟨⟨false,593811⟩,⟨false,599235⟩⟩,
      ⟨⟨true,57807⟩,⟨true,57061⟩⟩, ⟨⟨false,6468⟩,⟨false,6614⟩⟩, ⟨⟨true,682⟩,⟨true,609⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099152855119⟩,⟨false,1099870517540⟩⟩,
      ⟨⟨true,63804172302⟩,⟨true,63668113203⟩⟩, ⟨⟨false,6470493986⟩,⟨false,6489099526⟩⟩,
      ⟨⟨true,542095077⟩,⟨true,539591944⟩⟩, ⟨⟨false,58283263⟩,⟨false,58607152⟩⟩,
      ⟨⟨true,5397013⟩,⟨true,5354461⟩⟩, ⟨⟨false,597070⟩,⟨false,602531⟩⟩,
      ⟨⟨true,58135⟩,⟨true,57382⟩⟩, ⟨⟨false,6505⟩,⟨false,6651⟩⟩, ⟨⟨true,686⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11498779547386⟩,⟨false,11513445987960⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z64D
