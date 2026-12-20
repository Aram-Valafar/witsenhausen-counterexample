import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z32D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610869019406⟩
def d1 : SN := ⟨false,205628568001⟩
def BA : BandData :=
    ⟨⟨true,3612297669775⟩, 128628062527,
    ![⟨⟨false,1097013832681⟩,⟨false,1097287206412⟩⟩, ⟨⟨true,983737212⟩,⟨true,938225616⟩⟩,
      ⟨⟨false,4710659784⟩,⟨false,4714941361⟩⟩, ⟨⟨true,7999111⟩,⟨true,7239281⟩⟩,
      ⟨⟨false,37631165⟩,⟨false,37714978⟩⟩, ⟨⟨true,79564⟩,⟨true,65880⟩⟩,
      ⟨⟨false,361717⟩,⟨false,363352⟩⟩, ⟨⟨true,919⟩,⟨true,598⟩⟩,
      ⟨⟨false,3763⟩,⟨false,3883⟩⟩, ⟨⟨true,62⟩,⟨false,43⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099375391760⟩,⟨false,1099647880675⟩⟩, ⟨⟨true,987529102⟩,⟨true,942071101⟩⟩,
      ⟨⟨false,4729527802⟩,⟨false,4733837206⟩⟩, ⟨⟨true,8038272⟩,⟨true,7273028⟩⟩,
      ⟨⟨false,37812602⟩,⟨false,37897033⟩⟩, ⟨⟨true,79992⟩,⟨true,66213⟩⟩,
      ⟨⟨false,363623⟩,⟨false,365275⟩⟩, ⟨⟨true,923⟩,⟨true,604⟩⟩,
      ⟨⟨false,3784⟩,⟨false,3905⟩⟩, ⟨⟨true,61⟩,⟨false,44⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3612297669775⟩, 129095946222,
    ![⟨⟨false,1096764645112⟩,⟨false,1097055841993⟩⟩,
      ⟨⟨true,35048897685⟩,⟨true,35003927501⟩⟩, ⟨⟨false,5188649057⟩,⟨false,5195370257⟩⟩,
      ⟨⟨true,282353583⟩,⟨true,281441769⟩⟩, ⟨⟨false,43042174⟩,⟨false,43166028⟩⟩,
      ⟨⟨true,2720217⟩,⟨true,2703116⟩⟩, ⟨⟨false,421422⟩,⟨false,423721⟩⟩,
      ⟨⟨true,28638⟩,⟨true,28262⟩⟩, ⟨⟨false,4441⟩,⟨false,4559⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩],
    ![⟨⟨false,1099366305762⟩,⟨false,1099656968999⟩⟩,
      ⟨⟨true,35190325045⟩,⟨true,35145076936⟩⟩, ⟨⟨false,5210232660⟩,⟨false,5216996582⟩⟩,
      ⟨⟨true,283716349⟩,⟨true,282797798⟩⟩, ⟨⟨false,43253550⟩,⟨false,43378349⟩⟩,
      ⟨⟨true,2734545⟩,⟨true,2717316⟩⟩, ⟨⟨false,423666⟩,⟨false,425982⟩⟩,
      ⟨⟨true,28795⟩,⟨true,28419⟩⟩, ⟨⟨false,4466⟩,⟨false,4585⟩⟩, ⟨⟨true,363⟩,⟨true,270⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2420912870037⟩,⟨false,2423312436895⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z32D
