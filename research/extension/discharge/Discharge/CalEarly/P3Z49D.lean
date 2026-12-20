import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z49D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553658900805⟩
def d1 : SN := ⟨false,233293048997⟩
def BA : BandData :=
    ⟨⟨true,4136810479351⟩, 133192884249,
    ![⟨⟨false,1095101133735⟩,⟨false,1095653678839⟩⟩,
      ⟨⟨true,85200918846⟩,⟨true,85041695033⟩⟩, ⟨⟨false,8236643096⟩,⟨false,8259026751⟩⟩,
      ⟨⟨true,797594283⟩,⟨true,794591157⟩⟩, ⟨⟨false,82311784⟩,⟨false,82691246⟩⟩,
      ⟨⟨true,8497782⟩,⟨true,8449874⟩⟩, ⟨⟨false,905609⟩,⟨false,911602⟩⟩,
      ⟨⟨true,96750⟩,⟨true,95900⟩⟩, ⟨⟨false,10445⟩,⟨false,10664⟩⟩,
      ⟨⟨true,1211⟩,⟨true,1065⟩⟩, ⟨⟨false,76⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238410860⟩,⟨false,1099784912601⟩⟩,
      ⟨⟨true,85600377034⟩,⟨true,85440451461⟩⟩, ⟨⟨false,8277952074⟩,⟨false,8300446786⟩⟩,
      ⟨⟨true,801851205⟩,⟨true,798832181⟩⟩, ⟨⟨false,82766353⟩,⟨false,83147915⟩⟩,
      ⟨⟨true,8546223⟩,⟨true,8498044⟩⟩, ⟨⟨false,910879⟩,⟨false,916908⟩⟩,
      ⟨⟨true,97324⟩,⟨true,96470⟩⟩, ⟨⟨false,10510⟩,⟨false,10728⟩⟩,
      ⟨⟨true,1217⟩,⟨true,1072⟩⟩, ⟨⟨false,77⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,56⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,67⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4136810479351⟩, 132214923826,
    ![⟨⟨false,1093726857295⟩,⟨false,1095881894759⟩⟩,
      ⟨⟨true,96570222823⟩,⟨true,96203320718⟩⟩, ⟨⟨false,9366110187⟩,⟨false,9416371715⟩⟩,
      ⟨⟨true,942245945⟩,⟨true,935739123⟩⟩, ⟨⟨false,96404404⟩,⟨false,97220990⟩⟩,
      ⟨⟨true,10157361⟩,⟨true,10056450⟩⟩, ⟨⟨false,1066844⟩,⟨false,1079215⟩⟩,
      ⟨⟨true,115506⟩,⟨true,113955⟩⟩, ⟨⟨false,12291⟩,⟨false,12529⟩⟩,
      ⟨⟨true,1386⟩,⟨true,1304⟩⟩, ⟨⟨false,124⟩,⟨false,187⟩⟩, ⟨⟨true,45⟩,⟨false,15⟩⟩],
    ![⟨⟨false,1098436925825⟩,⟨false,1100587381207⟩⟩,
      ⟨⟨true,97041889258⟩,⟨true,96673174802⟩⟩, ⟨⟨false,9414519434⟩,⟨false,9465043471⟩⟩,
      ⟨⟨true,947331416⟩,⟨true,940789237⟩⟩, ⟨⟨false,96940180⟩,⟨false,97761342⟩⟩,
      ⟨⟨true,10215184⟩,⟨true,10113693⟩⟩, ⟨⟨false,1073029⟩,⟨false,1085473⟩⟩,
      ⟨⟨true,116186⟩,⟨true,114626⟩⟩, ⟨⟨false,12364⟩,⟨false,12603⟩⟩,
      ⟨⟨true,1394⟩,⟨true,1313⟩⟩, ⟨⟨false,124⟩,⟨false,187⟩⟩, ⟨⟨true,45⟩,⟨false,15⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,40⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,600150471633012⟩,⟨false,602192898095428⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z49D
