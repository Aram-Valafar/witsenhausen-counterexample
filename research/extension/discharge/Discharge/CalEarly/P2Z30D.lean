import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z30D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526637761126⟩
def d1 : SN := ⟨false,221094460817⟩
def BA : BandData :=
    ⟨⟨true,3886932597906⟩, 130262397573,
    ![⟨⟨false,1096065458428⟩,⟨false,1096535629311⟩⟩,
      ⟨⟨true,62839182429⟩,⟨true,62673811918⟩⟩, ⟨⟨false,6397748290⟩,⟨false,6417774614⟩⟩,
      ⟨⟨true,532593620⟩,⟨true,529914125⟩⟩, ⟨⟨false,57478561⟩,⟨false,57793364⟩⟩,
      ⟨⟨true,5294623⟩,⟨true,5254495⟩⟩, ⟨⟨false,588406⟩,⟨false,593185⟩⟩,
      ⟨⟨true,56998⟩,⟨true,56297⟩⟩, ⟨⟨false,6387⟩,⟨false,6577⟩⟩, ⟨⟨true,705⟩,⟨true,568⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279314442⟩,⟨false,1099743990205⟩⟩,
      ⟨⟨true,63105785613⟩,⟨true,62939783037⟩⟩, ⟨⟨false,6426594442⟩,⟨false,6446712306⟩⟩,
      ⟨⟨true,535244784⟩,⟨true,532551693⟩⟩, ⟨⟨false,57773921⟩,⟨false,58090419⟩⟩,
      ⟨⟨true,5323140⟩,⟨true,5282785⟩⟩, ⟨⟨false,591637⟩,⟨false,596447⟩⟩,
      ⟨⟨true,57319⟩,⟨true,56616⟩⟩, ⟨⟨false,6424⟩,⟨false,6615⟩⟩, ⟨⟨true,709⟩,⟨true,572⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3886932597906⟩, 133170455073,
    ![⟨⟨false,1094981632287⟩,⟨false,1095791479703⟩⟩,
      ⟨⟨true,85053203576⟩,⟨true,84856353185⟩⟩, ⟨⟨false,8215714955⟩,⟨false,8243786999⟩⟩,
      ⟨⟨true,795502188⟩,⟨true,791725627⟩⟩, ⟨⟨false,81984315⟩,⟨false,82469196⟩⟩,
      ⟨⟨true,8470382⟩,⟨true,8408645⟩⟩, ⟨⟨false,900846⟩,⟨false,908601⟩⟩,
      ⟨⟨true,96363⟩,⟨true,95340⟩⟩, ⟨⟨false,10405⟩,⟨false,10587⟩⟩,
      ⟨⟨true,1173⟩,⟨true,1092⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099109263020⟩,⟨false,1099914139830⟩⟩,
      ⟨⟨true,85451526515⟩,⟨true,85253756639⟩⟩, ⟨⟨false,8256868137⟩,⟨false,8285087003⟩⟩,
      ⟨⟨true,799744477⟩,⟨true,795946837⟩⟩, ⟨⟨false,82436576⟩,⟨false,82924283⟩⟩,
      ⟨⟨true,8518636⟩,⟨true,8456526⟩⟩, ⟨⟨false,906086⟩,⟨false,913888⟩⟩,
      ⟨⟨true,96935⟩,⟨true,95905⟩⟩, ⟨⟨false,10468⟩,⟨false,10651⟩⟩,
      ⟨⟨true,1180⟩,⟨true,1099⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,66236849740658⟩,⟨false,66353990551081⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z30D
