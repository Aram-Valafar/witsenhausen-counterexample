import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z3D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610874382108⟩
def d1 : SN := ⟨false,205482502032⟩
def BA : BandData :=
    ⟨⟨true,3609680344446⟩, 128636501458,
    ![⟨⟨false,1096911502396⟩,⟨false,1097389620191⟩⟩, ⟨⟨false,850738384⟩,⟨false,930605894⟩⟩,
      ⟨⟨false,4709517385⟩,⟨false,4715987279⟩⟩, ⟨⟨false,6499115⟩,⟨false,7624386⟩⟩,
      ⟨⟨false,37618761⟩,⟨false,37726312⟩⟩, ⟨⟨false,58359⟩,⟨false,76444⟩⟩,
      ⟨⟨false,361567⟩,⟨false,363489⟩⟩, ⟨⟨false,515⟩,⟨false,892⟩⟩,
      ⟨⟨false,3761⟩,⟨false,3885⟩⟩, ⟨⟨true,46⟩,⟨false,62⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099273027588⟩,⟨false,1099750279752⟩⟩, ⟨⟨false,854253244⟩,⟨false,934169610⟩⟩,
      ⟨⟨false,4728382683⟩,⟨false,4734885304⟩⟩, ⟨⟨false,6529419⟩,⟨false,7661665⟩⟩,
      ⟨⟨false,37800153⟩,⟨false,37908400⟩⟩, ⟨⟨false,58652⟩,⟨false,76859⟩⟩,
      ⟨⟨false,363475⟩,⟨false,365410⟩⟩, ⟨⟨false,520⟩,⟨false,895⟩⟩,
      ⟨⟨false,3783⟩,⟨false,3905⟩⟩, ⟨⟨true,46⟩,⟨false,60⟩⟩, ⟨⟨false,3⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3609680344446⟩, 129075453800,
    ![⟨⟨false,1096677361947⟩,⟨false,1097190138550⟩⟩,
      ⟨⟨true,33372959639⟩,⟨true,33301160246⟩⟩, ⟨⟨false,5140257685⟩,⟨false,5150107193⟩⟩,
      ⟨⟨true,268499568⟩,⟨true,267247080⟩⟩, ⟨⟨false,42486764⟩,⟨false,42648314⟩⟩,
      ⟨⟨true,2585255⟩,⟨true,2563712⟩⟩, ⟨⟨false,415194⟩,⟨false,417975⟩⟩,
      ⟨⟨true,27210⟩,⟨true,26781⟩⟩, ⟨⟨false,4369⟩,⟨false,4495⟩⟩, ⟨⟨true,345⟩,⟨true,250⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099255808127⟩,⟨false,1099767506960⟩⟩,
      ⟨⟨true,33507377316⟩,⟨true,33435260356⟩⟩, ⟨⟨false,5161568654⟩,⟨false,5171468062⟩⟩,
      ⟨⟨true,269794158⟩,⟨true,268533728⟩⟩, ⟨⟨false,42695072⟩,⟨false,42857702⟩⟩,
      ⟨⟨true,2598862⟩,⟨true,2577171⟩⟩, ⟨⟨false,417404⟩,⟨false,420203⟩⟩,
      ⟨⟨true,27360⟩,⟨true,26928⟩⟩, ⟨⟨false,4394⟩,⟨false,4520⟩⟩, ⟨⟨true,347⟩,⟨true,252⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2235155175937⟩,⟨false,2239442087430⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z3D
