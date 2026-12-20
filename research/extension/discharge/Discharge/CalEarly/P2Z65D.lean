import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z65D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526655978649⟩
def d1 : SN := ⟨false,221330911260⟩
def BA : BandData :=
    ⟨⟨true,3891119051934⟩, 130299958182,
    ![⟨⟨false,1096048153900⟩,⟨false,1096522577539⟩⟩,
      ⟨⟨true,63326851059⟩,⟨true,63158821091⟩⟩, ⟨⟨false,6427787097⟩,⟨false,6448244448⟩⟩,
      ⟨⟨true,537508854⟩,⟨true,534773846⟩⟩, ⟨⟨false,57852593⟩,⟨false,58174789⟩⟩,
      ⟨⟨true,5348647⟩,⟨true,5307623⟩⟩, ⟨⟨false,592878⟩,⟨false,597769⟩⟩,
      ⟨⟨true,57622⟩,⟨true,56910⟩⟩, ⟨⟨false,6440⟩,⟨false,6633⟩⟩, ⟨⟨true,711⟩,⟨true,576⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099277264486⟩,⟨false,1099746041031⟩⟩,
      ⟨⟨true,63595905932⟩,⟨true,63427241059⟩⟩, ⟨⟨false,6456821994⟩,⟨false,6477372215⟩⟩,
      ⟨⟨true,540186991⟩,⟨true,537438175⟩⟩, ⟨⟨false,58150208⟩,⟨false,58474128⟩⟩,
      ⟨⟨true,5377475⟩,⟨true,5336222⟩⟩, ⟨⟨false,596137⟩,⟨false,601059⟩⟩,
      ⟨⟨true,57946⟩,⟨true,57231⟩⟩, ⟨⟨false,6478⟩,⟨false,6670⟩⟩, ⟨⟨true,714⟩,⟨true,580⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3891119051934⟩, 133245213445,
    ![⟨⟨false,1094958584719⟩,⟨false,1095775607625⟩⟩,
      ⟨⟨true,85418002565⟩,⟨true,85222718345⟩⟩, ⟨⟨false,8254622955⟩,⟨false,8282464588⟩⟩,
      ⟨⟨true,800740268⟩,⟨true,796993645⟩⟩, ⟨⟨false,82555044⟩,⟨false,83036408⟩⟩,
      ⟨⟨true,8540255⟩,⟨true,8478929⟩⟩, ⟨⟨false,908602⟩,⟨false,916311⟩⟩,
      ⟨⟨true,97291⟩,⟨true,96275⟩⟩, ⟨⟨false,10510⟩,⟨false,10691⟩⟩,
      ⟨⟨true,1185⟩,⟨true,1105⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099105557522⟩,⟨false,1099917848054⟩⟩,
      ⟨⟨true,85818972982⟩,⟨true,85622745551⟩⟩, ⟨⟨false,8296060658⟩,⟨false,8324051042⟩⟩,
      ⟨⟨true,805017796⟩,⟨true,801249938⟩⟩, ⟨⟨false,83011176⟩,⟨false,83495384⟩⟩,
      ⟨⟨true,8588977⟩,⟨true,8527277⟩⟩, ⟨⟨false,913892⟩,⟨false,921650⟩⟩,
      ⟨⟨true,97870⟩,⟨true,96846⟩⟩, ⟨⟨false,10573⟩,⟨false,10756⟩⟩,
      ⟨⟨true,1193⟩,⟨true,1112⟩⟩, ⟨⟨false,101⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,33⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,68778152183225⟩,⟨false,68900344720327⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z65D
