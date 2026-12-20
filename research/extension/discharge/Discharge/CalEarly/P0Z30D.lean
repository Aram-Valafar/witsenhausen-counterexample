import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z30D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610871361288⟩
def d1 : SN := ⟨false,205626090640⟩
def BA : BandData :=
    ⟨⟨true,3612251254321⟩, 128627645501,
    ![⟨⟨false,1097013843364⟩,⟨false,1097287217913⟩⟩, ⟨⟨true,952466081⟩,⟨true,906997166⟩⟩,
      ⟨⟨false,4710639221⟩,⟨false,4714917573⟩⟩, ⟨⟨true,7751070⟩,⟨true,6991777⟩⟩,
      ⟨⟨false,37630936⟩,⟨false,37714709⟩⟩, ⟨⟨true,77194⟩,⟨true,63523⟩⟩,
      ⟨⟨false,361714⟩,⟨false,363350⟩⟩, ⟨⟨true,895⟩,⟨true,574⟩⟩,
      ⟨⟨false,3762⟩,⟨false,3883⟩⟩, ⟨⟨true,62⟩,⟨false,43⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099375390599⟩,⟨false,1099647881836⟩⟩, ⟨⟨true,956133745⟩,⟨true,910718518⟩⟩,
      ⟨⟨false,4729507122⟩,⟨false,4733813289⟩⟩, ⟨⟨true,7789049⟩,⟨true,7024345⟩⟩,
      ⟨⟨false,37812372⟩,⟨false,37896762⟩⟩, ⟨⟨true,77612⟩,⟨true,63837⟩⟩,
      ⟨⟨false,363622⟩,⟨false,365269⟩⟩, ⟨⟨true,898⟩,⟨true,578⟩⟩,
      ⟨⟨false,3784⟩,⟨false,3903⟩⟩, ⟨⟨true,60⟩,⟨false,44⟩⟩, ⟨⟨false,3⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3612251254321⟩, 129095368780,
    ![⟨⟨false,1096765113117⟩,⟨false,1097056185281⟩⟩,
      ⟨⟨true,35020483289⟩,⟨true,34975577711⟩⟩, ⟨⟨false,5187843715⟩,⟨false,5194557717⟩⟩,
      ⟨⟨true,282116816⟩,⟨true,281206012⟩⟩, ⟨⟨false,43032953⟩,⟨false,43156688⟩⟩,
      ⟨⟨true,2717894⟩,⟨true,2700810⟩⟩, ⟨⟨false,421319⟩,⟨false,423616⟩⟩,
      ⟨⟨true,28613⟩,⟨true,28238⟩⟩, ⟨⟨false,4440⟩,⟨false,4559⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366368823⟩,⟨false,1099656905922⟩⟩,
      ⟨⟨true,35161792060⟩,⟨true,35116608900⟩⟩, ⟨⟨false,5209422689⟩,⟨false,5216179367⟩⟩,
      ⟨⟨true,283478416⟩,⟨true,282560881⟩⟩, ⟨⟨false,43244276⟩,⟨false,43368953⟩⟩,
      ⟨⟨true,2732209⟩,⟨true,2714996⟩⟩, ⟨⟨false,423563⟩,⟨false,425879⟩⟩,
      ⟨⟨true,28771⟩,⟨true,28395⟩⟩, ⟨⟨false,4464⟩,⟨false,4584⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2417667946238⟩,⟨false,2420064059213⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z30D
