import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z18D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610896881679⟩
def d1 : SN := ⟨false,205589597112⟩
def BA : BandData :=
    ⟨⟨true,3611575552794⟩, 128655419344,
    ![⟨⟨false,1096706813557⟩,⟨false,1097594648658⟩⟩, ⟨⟨true,548624729⟩,⟨true,388968495⟩⟩,
      ⟨⟨false,4706815837⟩,⟨false,4718263698⟩⟩, ⟨⟨true,4716733⟩,⟨true,2717121⟩⟩,
      ⟨⟨false,37588723⟩,⟨false,37751618⟩⟩, ⟨⟨true,49883⟩,⟨true,21072⟩⟩,
      ⟨⟨false,361202⟩,⟨false,363803⟩⟩, ⟨⟨true,628⟩,⟨true,113⟩⟩,
      ⟨⟨false,3756⟩,⟨false,3890⟩⟩, ⟨⟨true,57⟩,⟨false,50⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099068362056⟩,⟨false,1099955072270⟩⟩, ⟨⟨true,550626234⟩,⟨true,390692650⟩⟩,
      ⟨⟨false,4725674726⟩,⟨false,4737165708⟩⟩, ⟨⟨true,4739852⟩,⟨true,2729568⟩⟩,
      ⟨⟨false,37770016⟩,⟨false,37933782⟩⟩, ⟨⟨true,50155⟩,⟨true,21172⟩⟩,
      ⟨⟨false,363110⟩,⟨false,365725⟩⟩, ⟨⟨true,630⟩,⟨true,115⟩⟩,
      ⟨⟨false,3779⟩,⟨false,3912⟩⟩, ⟨⟨true,58⟩,⟨false,50⟩⟩, ⟨⟨false,2⟩,⟨false,108⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3611575552794⟩, 129121333298,
    ![⟨⟨false,1096428805515⟩,⟨false,1097404693747⟩⟩,
      ⟨⟨true,34642976675⟩,⟨true,34514642247⟩⟩, ⟨⟨false,5171224288⟩,⟨false,5187453448⟩⟩,
      ⟨⟨true,279170228⟩,⟨true,277178102⟩⟩, ⟨⟨false,42837902⟩,⟨false,43079689⟩⟩,
      ⟨⟨true,2690939⟩,⟨true,2659465⟩⟩, ⟨⟨false,419033⟩,⟨false,422866⟩⟩,
      ⟨⟨true,28347⟩,⟨true,27778⟩⟩, ⟨⟨false,4412⟩,⟨false,4551⟩⟩, ⟨⟨true,359⟩,⟨true,261⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099024424639⟩,⟨false,1099999046893⟩⟩,
      ⟨⟨true,34782648324⟩,⟨true,34653815114⟩⟩, ⟨⟨false,5192719685⟩,⟨false,5209022285⟩⟩,
      ⟨⟨true,280516985⟩,⟨true,278513581⟩⟩, ⟨⟨false,43048213⟩,⟨false,43291447⟩⟩,
      ⟨⟨true,2705109⟩,⟨true,2673434⟩⟩, ⟨⟨false,421264⟩,⟨false,425122⟩⟩,
      ⟨⟨true,28504⟩,⟨true,27931⟩⟩, ⟨⟨false,4436⟩,⟨false,4577⟩⟩, ⟨⟨true,361⟩,⟨true,263⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2367016271289⟩,⟨false,2375985709823⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z18D
