import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z9D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610898025352⟩
def d1 : SN := ⟨false,205518111114⟩
def BA : BandData :=
    ⟨⟨true,3610295872746⟩, 128695798580,
    ![⟨⟨false,1096297546453⟩,⟨false,1098004396824⟩⟩, ⟨⟨false,285685825⟩,⟨false,589490567⟩⟩,
      ⟨⟨false,4702261055⟩,⟨false,4722816276⟩⟩, ⟨⟨false,1695253⟩,⟨false,5244044⟩⟩,
      ⟨⟨false,37539001⟩,⟨false,37801431⟩⟩, ⟨⟨false,9318⟩,⟨false,56918⟩⟩,
      ⟨⟨false,360604⟩,⟨false,364406⟩⟩, ⟨⟨true,29⟩,⟨false,721⟩⟩,
      ⟨⟨false,3750⟩,⟨false,3897⟩⟩, ⟨⟨true,51⟩,⟨false,60⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1098659140507⟩,⟨false,1100364776520⟩⟩, ⟨⟨false,287074024⟩,⟨false,591579982⟩⟩,
      ⟨⟨false,4721110174⟩,⟨false,4741727972⟩⟩, ⟨⟨false,1703224⟩,⟨false,5269279⟩⟩,
      ⟨⟨false,37720127⟩,⟨false,37983758⟩⟩, ⟨⟨false,9363⟩,⟨false,57223⟩⟩,
      ⟨⟨false,362508⟩,⟨false,366330⟩⟩, ⟨⟨true,31⟩,⟨false,723⟩⟩,
      ⟨⟨false,3771⟩,⟨false,3919⟩⟩, ⟨⟨true,51⟩,⟨false,58⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3610295872746⟩, 129151159007,
    ![⟨⟨false,1095987540601⟩,⟨false,1097869624509⟩⟩,
      ⟨⟨true,33871267255⟩,⟨true,33632696747⟩⟩, ⟨⟨false,5141956411⟩,⟨false,5170953630⟩⟩,
      ⟨⟨true,273020067⟩,⟨true,269603668⟩⟩, ⟨⟨false,42497141⟩,⟨false,42896297⟩⟩,
      ⟨⟨true,2633295⟩,⟨true,2582897⟩⟩, ⟨⟨false,415092⟩,⟨false,420963⟩⟩,
      ⟨⟨true,27761⟩,⟨true,26943⟩⟩, ⟨⟨false,4364⟩,⟨false,4532⟩⟩, ⟨⟨true,352⟩,⟨true,253⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1098572189491⟩,⟨false,1100451869417⟩⟩,
      ⟨⟨true,34007620252⟩,⟨true,33768304522⟩⟩, ⟨⟨false,5163301381⟩,⟨false,5192409593⟩⟩,
      ⟨⟨true,274335967⟩,⟨true,270902670⟩⟩, ⟨⟨false,42705658⟩,⟨false,43106909⟩⟩,
      ⟨⟨true,2647152⟩,⟨true,2596468⟩⟩, ⟨⟨false,417302⟩,⟨false,423206⟩⟩,
      ⟨⟨true,27915⟩,⟨true,27090⟩⟩, ⟨⟨false,4390⟩,⟨false,4556⟩⟩, ⟨⟨true,353⟩,⟨true,254⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2272603229805⟩,⟨false,2289703680606⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z9D
