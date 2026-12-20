import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z31D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553618769305⟩
def d1 : SN := ⟨false,233148085082⟩
def BA : BandData :=
    ⟨⟨true,4134923895719⟩, 133156582386,
    ![⟨⟨false,1095111064129⟩,⟨false,1095662330961⟩⟩,
      ⟨⟨true,85025821263⟩,⟨true,84867014386⟩⟩, ⟨⟨false,8218173495⟩,⟨false,8240466789⟩⟩,
      ⟨⟨true,795079601⟩,⟨true,792090106⟩⟩, ⟨⟨false,82041449⟩,⟨false,82418926⟩⟩,
      ⟨⟨true,8464223⟩,⟨true,8416583⟩⟩, ⟨⟨false,901940⟩,⟨false,907898⟩⟩,
      ⟨⟨true,96305⟩,⟨true,95458⟩⟩, ⟨⟨false,10396⟩,⟨false,10615⟩⟩,
      ⟨⟨true,1205⟩,⟨true,1058⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239037991⟩,⟨false,1099784285158⟩⟩,
      ⟨⟨true,85424019737⟩,⟨true,85264514287⟩⟩, ⟨⟨false,8259346639⟩,⟨false,8281750405⟩⟩,
      ⟨⟨true,799319710⟩,⟨true,796314403⟩⟩, ⟨⟨false,82494174⟩,⟨false,82873742⟩⟩,
      ⟨⟨true,8512442⟩,⟨true,8464528⟩⟩, ⟨⟨false,907188⟩,⟨false,913179⟩⟩,
      ⟨⟨true,96875⟩,⟨true,96023⟩⟩, ⟨⟨false,10459⟩,⟨false,10679⟩⟩,
      ⟨⟨true,1212⟩,⟨true,1066⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4134923895719⟩, 133535763727,
    ![⟨⟨false,1093616886113⟩,⟨false,1095779071419⟩⟩,
      ⟨⟨true,97732443828⟩,⟨true,97359922018⟩⟩, ⟨⟨false,9577178027⟩,⟨false,9628783960⟩⟩,
      ⟨⟨true,973691483⟩,⟨true,966940062⟩⟩, ⟨⟨false,100625438⟩,⟨false,101481544⟩⟩,
      ⟨⟨true,10711203⟩,⟨true,10604332⟩⟩, ⟨⟨false,1136200⟩,⟨false,1149431⟩⟩,
      ⟨⟨true,124263⟩,⟨true,122593⟩⟩, ⟨⟨false,13356⟩,⟨false,13610⟩⟩,
      ⟨⟨true,1518⟩,⟨true,1436⟩⟩, ⟨⟨false,140⟩,⟨false,202⟩⟩, ⟨⟨true,46⟩,⟨false,13⟩⟩],
    ![⟨⟨false,1098433432910⟩,⟨false,1100590880972⟩⟩,
      ⟨⟨true,98219861691⟩,⟨true,97845485802⟩⟩, ⟨⟨false,9627711371⟩,⟨false,9679589874⟩⟩,
      ⟨⟨true,979054382⟩,⟨true,972265786⟩⟩, ⟨⟨false,101196096⟩,⟨false,102057068⟩⟩,
      ⟨⟨true,10773413⟩,⟨true,10665920⟩⟩, ⟨⟨false,1142920⟩,⟨false,1156230⟩⟩,
      ⟨⟨true,125010⟩,⟨true,123330⟩⟩, ⟨⟨false,13437⟩,⟨false,13692⟩⟩,
      ⟨⟨true,1527⟩,⟨true,1445⟩⟩, ⟨⟨false,141⟩,⟨false,203⟩⟩, ⟨⟨true,47⟩,⟨false,13⟩⟩,
      ⟨⟨true,19⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,586994193783357⟩,⟨false,588991806582667⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z31D
