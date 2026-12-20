import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z60D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526663117319⟩
def d1 : SN := ⟨false,221297164416⟩
def BA : BandData :=
    ⟨⟨true,3890519438842⟩, 130294380506,
    ![⟨⟨false,1096050694288⟩,⟨false,1096524385047⟩⟩,
      ⟨⟨true,63257171382⟩,⟨true,63089865971⟩⟩, ⟨⟨false,6423507031⟩,⟨false,6443855527⟩⟩,
      ⟨⟨true,536803651⟩,⟨true,534082594⟩⟩, ⟨⟨false,57799322⟩,⟨false,58119715⟩⟩,
      ⟨⟨true,5340873⟩,⟨true,5300068⟩⟩, ⟨⟨false,592241⟩,⟨false,597106⟩⟩,
      ⟨⟨true,57532⟩,⟨true,56822⟩⟩, ⟨⟨false,6433⟩,⟨false,6624⟩⟩, ⟨⟨true,709⟩,⟨true,575⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099277607984⟩,⟨false,1099745697387⟩⟩,
      ⟨⟨true,63525876454⟩,⟨true,63357935602⟩⟩, ⟨⟨false,6452514856⟩,⟨false,6472956029⟩⟩,
      ⟨⟨true,539477922⟩,⟨true,536743094⟩⟩, ⟨⟨false,58096614⟩,⟨false,58418728⟩⟩,
      ⟨⟨true,5369657⟩,⟨true,5328623⟩⟩, ⟨⟨false,595496⟩,⟨false,600389⟩⟩,
      ⟨⟨true,57856⟩,⟨true,57145⟩⟩, ⟨⟨false,6470⟩,⟨false,6661⟩⟩, ⟨⟨true,713⟩,⟨true,579⟩⟩,
      ⟨⟨false,25⟩,⟨false,154⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩,
      ⟨⟨true,64⟩,⟨false,64⟩⟩, ⟨⟨true,43⟩,⟨false,85⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3890519438842⟩, 133234257201,
    ![⟨⟨false,1094961980447⟩,⟨false,1095777781490⟩⟩,
      ⟨⟨true,85365764299⟩,⟨true,85170735906⟩⟩, ⟨⟨false,8249095082⟩,⟨false,8276892966⟩⟩,
      ⟨⟨true,799985815⟩,⟨true,796245530⟩⟩, ⟨⟨false,82473960⟩,⟨false,82954436⟩⟩,
      ⟨⟨true,8530157⟩,⟨true,8468947⟩⟩, ⟨⟨false,907501⟩,⟨false,915194⟩⟩,
      ⟨⟨true,97157⟩,⟨true,96142⟩⟩, ⟨⟨false,10495⟩,⟨false,10677⟩⟩,
      ⟨⟨true,1184⟩,⟨true,1103⟩⟩, ⟨⟨false,100⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099106165967⟩,⟨false,1099917239160⟩⟩,
      ⟨⟨true,85766356957⟩,⟨true,85570387076⟩⟩, ⟨⟨false,8290492026⟩,⟨false,8318438376⟩⟩,
      ⟨⟨true,804258286⟩,⟨true,800496802⟩⟩, ⟨⟨false,82929538⟩,⟨false,83412854⟩⟩,
      ⟨⟨true,8578810⟩,⟨true,8517229⟩⟩, ⟨⟨false,912783⟩,⟨false,920525⟩⟩,
      ⟨⟨true,97733⟩,⟨true,96713⟩⟩, ⟨⟨false,10558⟩,⟨false,10741⟩⟩,
      ⟨⟨true,1191⟩,⟨true,1110⟩⟩, ⟨⟨false,101⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,46⟩⟩, ⟨⟨true,34⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,45⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,68408640309127⟩,⟨false,68530074037374⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z60D
