import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z31D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526640492289⟩
def d1 : SN := ⟨false,221101223694⟩
def BA : BandData :=
    ⟨⟨true,3887051859357⟩, 130263440612,
    ![⟨⟨false,1096064973566⟩,⟨false,1096535250019⟩⟩,
      ⟨⟨true,62853129505⟩,⟨true,62687726278⟩⟩, ⟨⟨false,6398606563⟩,⟨false,6418639270⟩⟩,
      ⟨⟨true,532733659⟩,⟨true,530053333⟩⟩, ⟨⟨false,57489246⟩,⟨false,57804169⟩⟩,
      ⟨⟨true,5296160⟩,⟨true,5256016⟩⟩, ⟨⟨false,588535⟩,⟨false,593315⟩⟩,
      ⟨⟨true,57016⟩,⟨true,56315⟩⟩, ⟨⟨false,6389⟩,⟨false,6579⟩⟩, ⟨⟨true,705⟩,⟨true,568⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099279262511⟩,⟨false,1099744042159⟩⟩,
      ⟨⟨true,63119802796⟩,⟨true,62953767299⟩⟩, ⟨⟨false,6427458081⟩,⟨false,6447582370⟩⟩,
      ⟨⟨true,535385592⟩,⟨true,532691668⟩⟩, ⟨⟨false,57784670⟩,⟨false,58101285⟩⟩,
      ⟨⟨true,5324684⟩,⟨true,5284318⟩⟩, ⟨⟨false,591767⟩,⟨false,596576⟩⟩,
      ⟨⟨true,57337⟩,⟨true,56633⟩⟩, ⟨⟨false,6425⟩,⟨false,6617⟩⟩, ⟨⟨true,709⟩,⟨true,573⟩⟩,
      ⟨⟨false,24⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3887051859357⟩, 133172550660,
    ![⟨⟨false,1094980986919⟩,⟨false,1095791014332⟩⟩,
      ⟨⟨true,85063623711⟩,⟨true,84866878366⟩⟩, ⟨⟨false,8216829804⟩,⟨false,8244885663⟩⟩,
      ⟨⟨true,795651018⟩,⟨true,791876639⟩⟩, ⟨⟨false,82000657⟩,⟨false,82485263⟩⟩,
      ⟨⟨true,8472361⟩,⟨true,8410657⟩⟩, ⟨⟨false,901068⟩,⟨false,908820⟩⟩,
      ⟨⟨true,96388⟩,⟨true,95366⟩⟩, ⟨⟨false,10408⟩,⟨false,10590⟩⟩,
      ⟨⟨true,1173⟩,⟨true,1092⟩⟩, ⟨⟨false,99⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099109167549⟩,⟨false,1099914235372⟩⟩,
      ⟨⟨true,85462022307⟩,⟨true,85264356590⟩⟩, ⟨⟨false,8257991088⟩,⟨false,8286193824⟩⟩,
      ⟨⟨true,799894310⟩,⟨true,796098851⟩⟩, ⟨⟨false,82453027⟩,⟨false,82940461⟩⟩,
      ⟨⟨true,8520627⟩,⟨true,8458552⟩⟩, ⟨⟨false,906308⟩,⟨false,914107⟩⟩,
      ⟨⟨true,96961⟩,⟨true,95933⟩⟩, ⟨⟨false,10471⟩,⟨false,10654⟩⟩,
      ⟨⟨true,1180⟩,⟨true,1099⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,66308009013717⟩,⟨false,66425288200478⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z31D
