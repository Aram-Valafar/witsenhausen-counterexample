import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z26D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929474191863⟩
def d1 : SN := ⟨false,210908064815⟩
def BA : BandData :=
    ⟨⟨true,3706235274027⟩, 129123621393,
    ![⟨⟨false,1096667859911⟩,⟨false,1097186343903⟩⟩,
      ⟨⟨true,33913069892⟩,⟨true,33733643373⟩⟩, ⟨⟨false,5149543929⟩,⟨false,5167238117⟩⟩,
      ⟨⟨true,273206449⟩,⟨true,270599488⟩⟩, ⟨⟨false,42581552⟩,⟨false,42856083⟩⟩,
      ⟨⟨true,2633524⟩,⟨true,2594207⟩⟩, ⟨⟨false,416102⟩,⟨false,420440⟩⟩,
      ⟨⟨true,27746⟩,⟨true,27079⟩⟩, ⟨⟨false,4377⟩,⟨false,4524⟩⟩, ⟨⟨true,351⟩,⟨true,254⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099254869607⟩,⟨false,1099768445917⟩⟩,
      ⟨⟨true,34049671843⟩,⟨true,33869598722⟩⟩, ⟨⟨false,5170917842⟩,⟨false,5188687708⟩⟩,
      ⟨⟨true,274523760⟩,⟨true,271902903⟩⟩, ⟨⟨false,42790456⟩,⟨false,43066563⟩⟩,
      ⟨⟨true,2647387⟩,⟨true,2607829⟩⟩, ⟨⟨false,418317⟩,⟨false,422681⟩⟩,
      ⟨⟨true,27901⟩,⟨true,27227⟩⟩, ⟨⟨false,4401⟩,⟨false,4549⟩⟩, ⟨⟨true,353⟩,⟨true,255⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3706235274027⟩, 130273255815,
    ![⟨⟨false,1095800430336⟩,⟨false,1096800649512⟩⟩,
      ⟨⟨true,62891431757⟩,⟨true,62677767109⟩⟩, ⟨⟨false,6394065730⟩,⟨false,6422179897⟩⟩,
      ⟨⟨true,533164529⟩,⟨true,529447428⟩⟩, ⟨⟨false,57382800⟩,⟨false,57847898⟩⟩,
      ⟨⟨true,5301758⟩,⟨true,5241814⟩⟩, ⟨⟨false,586436⟩,⟨false,593894⟩⟩,
      ⟨⟨true,57065⟩,⟨true,56071⟩⟩, ⟨⟨false,6376⟩,⟨false,6552⟩⟩, ⟨⟨true,675⟩,⟨true,596⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099012552083⟩,⟨false,1100010930106⟩⟩,
      ⟨⟨true,63158253355⟩,⟨true,62943570425⟩⟩, ⟨⟨false,6422871148⟩,⟨false,6451137486⟩⟩,
      ⟨⟨true,535818416⟩,⟨true,532079476⟩⟩, ⟨⟨false,57677255⟩,⟨false,58145220⟩⟩,
      ⟨⟨true,5330313⟩,⟨true,5269986⟩⟩, ⟨⟨false,589653⟩,⟨false,597156⟩⟩,
      ⟨⟨true,57387⟩,⟨true,56387⟩⟩, ⟨⟨false,6413⟩,⟨false,6589⟩⟩, ⟨⟨true,678⟩,⟨true,601⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10991596408433⟩,⟨false,11017087307223⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z26D
