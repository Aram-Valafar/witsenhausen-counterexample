import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z18D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553560713253⟩
def d1 : SN := ⟨false,233043214698⟩
def BA : BandData :=
    ⟨⟨true,4133564168111⟩, 133130472389,
    ![⟨⟨false,1095118226452⟩,⟨false,1095668571751⟩⟩,
      ⟨⟨true,84899085583⟩,⟨true,84740581362⟩⟩, ⟨⟨false,8204851843⟩,⟨false,8227079700⟩⟩,
      ⟨⟨true,793265236⟩,⟨true,790285601⟩⟩, ⟨⟨false,81846756⟩,⟨false,82222798⟩⟩,
      ⟨⟨true,8440051⟩,⟨true,8392600⟩⟩, ⟨⟨false,899301⟩,⟨false,905234⟩⟩,
      ⟨⟨true,95984⟩,⟨true,95139⟩⟩, ⟨⟨false,10360⟩,⟨false,10579⟩⟩,
      ⟨⟨true,1201⟩,⟨true,1054⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239489977⟩,⟨false,1099783832948⟩⟩,
      ⟨⟨true,85296375174⟩,⟨true,85137174680⟩⟩, ⟨⟨false,8245927166⟩,⟨false,8268265063⟩⟩,
      ⟨⟨true,797493234⟩,⟨true,794497848⟩⟩, ⟨⟨false,82298156⟩,⟨false,82676281⟩⟩,
      ⟨⟨true,8488108⟩,⟨true,8440387⟩⟩, ⟨⟨false,904531⟩,⟨false,910496⟩⟩,
      ⟨⟨true,96551⟩,⟨true,95705⟩⟩, ⟨⟨false,10424⟩,⟨false,10643⟩⟩,
      ⟨⟨true,1208⟩,⟨true,1061⟩⟩, ⟨⟨false,74⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,46⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,46⟩,⟨false,91⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4133564168111⟩, 134490280005,
    ![⟨⟨false,1093536683168⟩,⟨false,1095703996044⟩⟩,
      ⟨⟨true,98571877182⟩,⟨true,98195289172⟩⟩, ⟨⟨false,9731181219⟩,⟨false,9783770045⟩⟩,
      ⟨⟨true,996844837⟩,⟨true,989912858⟩⟩, ⟨⟨false,103761156⟩,⟨false,104646703⟩⟩,
      ⟨⟨true,11126270⟩,⟨true,11014919⟩⟩, ⟨⟨false,1188628⟩,⟨false,1202510⟩⟩,
      ⟨⟨true,130941⟩,⟨true,129180⟩⟩, ⟨⟨false,14175⟩,⟨false,14441⟩⟩,
      ⟨⟨true,1620⟩,⟨true,1537⟩⟩, ⟨⟨false,152⟩,⟨false,214⟩⟩, ⟨⟨true,48⟩,⟨false,11⟩⟩],
    ![⟨⟨false,1098430928163⟩,⟨false,1100593390644⟩⟩,
      ⟨⟨true,99070893491⟩,⟨true,98692420925⟩⟩, ⟨⟨false,9783292660⟩,⟨false,9836161500⟩⟩,
      ⟨⟨true,1002415657⟩,⟨true,995445145⟩⟩, ⟨⟨false,104358184⟩,⟨false,105248817⟩⟩,
      ⟨⟨true,11191826⟩,⟨true,11079818⟩⟩, ⟨⟨false,1195760⟩,⟨false,1209725⟩⟩,
      ⟨⟨true,131739⟩,⟨true,129967⟩⟩, ⟨⟨false,14263⟩,⟨false,14529⟩⟩,
      ⟨⟨true,1630⟩,⟨true,1547⟩⟩, ⟨⟨false,153⟩,⟨false,215⟩⟩, ⟨⟨true,48⟩,⟨false,11⟩⟩,
      ⟨⟨true,18⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,19⟩,⟨false,38⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,577688120736938⟩,⟨false,579654041276359⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z18D
