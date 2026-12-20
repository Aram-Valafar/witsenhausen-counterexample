import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z11D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526561107038⟩
def d1 : SN := ⟨false,220965887388⟩
def BA : BandData :=
    ⟨⟨true,3884670571365⟩, 130242683819,
    ![⟨⟨false,1096074651144⟩,⟨false,1096542822712⟩⟩,
      ⟨⟨true,62573788703⟩,⟨true,62409039661⟩⟩, ⟨⟨false,6381473440⟩,⟨false,6401378659⟩⟩,
      ⟨⟨true,529932973⟩,⟨true,527269224⟩⟩, ⟨⟨false,57276110⟩,⟨false,57588677⟩⟩,
      ⟨⟨true,5265484⟩,⟨true,5225622⟩⟩, ⟨⟨false,585986⟩,⟨false,590729⟩⟩,
      ⟨⟨true,56662⟩,⟨true,55964⟩⟩, ⟨⟨false,6356⟩,⟨false,6548⟩⟩, ⟨⟨true,701⟩,⟨true,564⟩⟩,
      ⟨⟨false,23⟩,⟨false,153⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩],
    ![⟨⟨false,1099280297591⟩,⟨false,1099743006642⟩⟩,
      ⟨⟨true,62839059960⟩,⟨true,62673682676⟩⟩, ⟨⟨false,6410217851⟩,⟨false,6430213903⟩⟩,
      ⟨⟨true,532569547⟩,⟨true,529892292⟩⟩, ⟨⟨false,57570255⟩,⟨false,57884503⟩⟩,
      ⟨⟨true,5293831⟩,⟨true,5253745⟩⟩, ⟨⟨false,589204⟩,⟨false,593974⟩⟩,
      ⟨⟨true,56983⟩,⟨true,56282⟩⟩, ⟨⟨false,6395⟩,⟨false,6585⟩⟩, ⟨⟨true,705⟩,⟨true,568⟩⟩,
      ⟨⟨false,23⟩,⟨false,154⟩⟩, ⟨⟨true,70⟩,⟨false,60⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩,
      ⟨⟨true,65⟩,⟨false,65⟩⟩, ⟨⟨true,43⟩,⟨false,86⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3884670571365⟩, 133130758902,
    ![⟨⟨false,1094993879482⟩,⟨false,1095800317278⟩⟩,
      ⟨⟨true,84854920690⟩,⟨true,84656071659⟩⟩, ⟨⟨false,8194552070⟩,⟨false,8222931320⟩⟩,
      ⟨⟨true,792676313⟩,⟨true,788858391⟩⟩, ⟨⟨false,81674445⟩,⟨false,82164506⟩⟩,
      ⟨⟨true,8432843⟩,⟨true,8370468⟩⟩, ⟨⟨false,896641⟩,⟨false,904472⟩⟩,
      ⟨⟨true,95865⟩,⟨true,94832⟩⟩, ⟨⟨false,10348⟩,⟨false,10532⟩⟩,
      ⟨⟨true,1167⟩,⟨true,1085⟩⟩, ⟨⟨false,98⟩,⟨false,169⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩],
    ![⟨⟨false,1099111071916⟩,⟨false,1099912329613⟩⟩,
      ⟨⟨true,85251807195⟩,⟨true,85052055454⟩⟩, ⟨⟨false,8235551597⟩,⟨false,8264076649⟩⟩,
      ⟨⟨true,796899589⟩,⟨true,793060630⟩⟩, ⟨⟨false,82124614⟩,⟨false,82617505⟩⟩,
      ⟨⟨true,8480844⟩,⟨true,8418098⟩⟩, ⟨⟨false,901851⟩,⟨false,909730⟩⟩,
      ⟨⟨true,96433⟩,⟨true,95394⟩⟩, ⟨⟨false,10410⟩,⟨false,10595⟩⟩,
      ⟨⟨true,1174⟩,⟨true,1092⟩⟩, ⟨⟨false,99⟩,⟨false,170⟩⟩, ⟨⟨true,47⟩,⟨false,22⟩⟩,
      ⟨⟨true,23⟩,⟨false,47⟩⟩, ⟨⟨true,35⟩,⟨false,34⟩⟩, ⟨⟨true,23⟩,⟨false,46⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,64900666961337⟩,⟨false,65015212502520⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z11D
