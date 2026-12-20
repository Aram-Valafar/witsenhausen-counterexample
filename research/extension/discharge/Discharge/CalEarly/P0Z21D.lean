import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z21D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610888537300⟩
def d1 : SN := ⟨false,205604431150⟩
def BA : BandData :=
    ⟨⟨true,3611848396548⟩, 128658275155,
    ![⟨⟨false,1096706741614⟩,⟨false,1097594641384⟩⟩, ⟨⟨true,736634343⟩,⟨true,575975317⟩⟩,
      ⟨⟨false,4706858175⟩,⟨false,4718379812⟩⟩, ⟨⟨true,6209694⟩,⟨true,4197501⟩⟩,
      ⟨⟨false,37589114⟩,⟨false,37753005⟩⟩, ⟨⟨true,64156⟩,⟨true,35179⟩⟩,
      ⟨⟨false,361206⟩,⟨false,363818⟩⟩, ⟨⟨true,777⟩,⟨true,260⟩⟩,
      ⟨⟨false,3757⟩,⟨false,3889⟩⟩, ⟨⟨true,61⟩,⟨false,49⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099068347986⟩,⟨false,1099955086351⟩⟩, ⟨⟨true,739382090⟩,⟨true,578443448⟩⟩,
      ⟨⟨false,4725717650⟩,⟨false,4737282123⟩⟩, ⟨⟨true,6239948⟩,⟨true,4217040⟩⟩,
      ⟨⟨false,37770406⟩,⟨false,37935175⟩⟩, ⟨⟨true,64502⟩,⟨true,35352⟩⟩,
      ⟨⟨false,363113⟩,⟨false,365742⟩⟩, ⟨⟨true,781⟩,⟨true,262⟩⟩,
      ⟨⟨false,3778⟩,⟨false,3910⟩⟩, ⟨⟨true,58⟩,⟨false,48⟩⟩, ⟨⟨false,3⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3611848396548⟩, 129125106442,
    ![⟨⟨false,1096425638646⟩,⟨false,1097403044400⟩⟩,
      ⟨⟨true,34814202191⟩,⟨true,34684665962⟩⟩, ⟨⟨false,5175969456⟩,⟨false,5192322181⟩⟩,
      ⟨⟨true,280597796⟩,⟨true,278587914⟩⟩, ⟨⟨false,42892077⟩,⟨false,43135762⟩⟩,
      ⟨⟨true,2704956⟩,⟨true,2673228⟩⟩, ⟨⟨false,419632⟩,⟨false,423495⟩⟩,
      ⟨⟨true,28496⟩,⟨true,27923⟩⟩, ⟨⟨false,4417⟩,⟨false,4558⟩⟩, ⟨⟨true,361⟩,⟨true,263⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099023670287⟩,⟨false,1099999801914⟩⟩,
      ⟨⟨true,34954587096⟩,⟨true,34824547744⟩⟩, ⟨⟨false,5197492206⟩,⟨false,5213918935⟩⟩,
      ⟨⟨true,281951561⟩,⟨true,279930310⟩⟩, ⟨⟨false,43102691⟩,⟨false,43347829⟩⟩,
      ⟨⟨true,2719204⟩,⟨true,2687272⟩⟩, ⟨⟨false,421870⟩,⟨false,425756⟩⟩,
      ⟨⟨true,28654⟩,⟨true,28079⟩⟩, ⟨⟨false,4442⟩,⟨false,4583⟩⟩, ⟨⟨true,362⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2386130134313⟩,⟨false,2395176054106⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z21D
