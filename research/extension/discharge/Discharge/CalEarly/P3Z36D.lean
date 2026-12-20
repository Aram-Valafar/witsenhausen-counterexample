import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z36D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553634600047⟩
def d1 : SN := ⟨false,233188381107⟩
def BA : BandData :=
    ⟨⟨true,4135447495509⟩, 133166648834,
    ![⟨⟨false,1095108307227⟩,⟨false,1095659928853⟩⟩,
      ⟨⟨true,85074504007⟩,⟨true,84915581064⟩⟩, ⟨⟨false,8223301126⟩,⟨false,8245619551⟩⟩,
      ⟨⟨true,795777833⟩,⟨true,792784551⟩⟩, ⟨⟨false,82116453⟩,⟨false,82494481⟩⟩,
      ⟨⟨true,8473535⟩,⟨true,8425819⟩⟩, ⟨⟨false,902958⟩,⟨false,908923⟩⟩,
      ⟨⟨true,96428⟩,⟨true,95579⟩⟩, ⟨⟨false,10409⟩,⟨false,10629⟩⟩,
      ⟨⟨true,1207⟩,⟨true,1060⟩⟩, ⟨⟨false,75⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238863926⟩,⟨false,1099784459309⟩⟩,
      ⟨⟨true,85473052258⟩,⟨true,85313429853⟩⟩, ⟨⟨false,8264511954⟩,⟨false,8286941013⟩⟩,
      ⟨⟨true,800022610⟩,⟨true,797013487⟩⟩, ⟨⟨false,82569691⟩,⟨false,82949812⟩⟩,
      ⟨⟨true,8521816⟩,⟨true,8473829⟩⟩, ⟨⟨false,908213⟩,⟨false,914213⟩⟩,
      ⟨⟨true,96999⟩,⟨true,96148⟩⟩, ⟨⟨false,10472⟩,⟨false,10692⟩⟩,
      ⟨⟨true,1213⟩,⟨true,1068⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4135447495509⟩, 133168770525,
    ![⟨⟨false,1093647559334⟩,⟨false,1095807764755⟩⟩,
      ⟨⟨true,97409595633⟩,⟨true,97038636071⟩⟩, ⟨⟨false,9518295592⟩,⟨false,9569526156⟩⟩,
      ⟨⟨true,964885489⟩,⟨true,958202639⟩⟩, ⟨⟨false,99438970⟩,⟨false,100283955⟩⟩,
      ⟨⟨true,10554954⟩,⟨true,10449767⟩⟩, ⟨⟨false,1116563⟩,⟨false,1129550⟩⟩,
      ⟨⟨true,121774⟩,⟨true,120139⟩⟩, ⟨⟨false,13052⟩,⟨false,13301⟩⟩,
      ⟨⟨true,1480⟩,⟨true,1398⟩⟩, ⟨⟨false,135⟩,⟨false,197⟩⟩, ⟨⟨true,46⟩,⟨false,14⟩⟩],
    ![⟨⟨false,1098434400261⟩,⟨false,1100589911721⟩⟩,
      ⟨⟨true,97892602368⟩,⟨true,97519800372⟩⟩, ⟨⟨false,9568231863⟩,⟨false,9619732173⟩⟩,
      ⟨⟨true,970170119⟩,⟨true,963450606⟩⟩, ⟨⟨false,99999752⟩,⟨false,100849520⟩⟩,
      ⟨⟨true,10615918⟩,⟨true,10510119⟩⟩, ⟨⟨false,1123131⟩,⟨false,1136195⟩⟩,
      ⟨⟨true,122502⟩,⟨true,120856⟩⟩, ⟨⟨false,13131⟩,⟨false,13381⟩⟩,
      ⟨⟨true,1489⟩,⟨true,1407⟩⟩, ⟨⟨false,136⟩,⟨false,199⟩⟩, ⟨⟨true,46⟩,⟨false,14⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,590616879658244⟩,⟨false,592626830398883⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z36D
