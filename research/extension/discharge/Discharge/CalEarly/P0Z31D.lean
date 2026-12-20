import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z31D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,3610870200072⟩
def d1 : SN := ⟨false,205627329270⟩
def BA : BandData :=
    ⟨⟨true,3612274452447⟩, 128627854023,
    ![⟨⟨false,1097013838086⟩,⟨false,1097287212243⟩⟩, ⟨⟨true,968101671⟩,⟨true,922611414⟩⟩,
      ⟨⟨false,4710649412⟩,⟨false,4714929379⟩⟩, ⟨⟨true,7875090⟩,⟨true,7115530⟩⟩,
      ⟨⟨false,37631049⟩,⟨false,37714842⟩⟩, ⟨⟨true,78379⟩,⟨true,64700⟩⟩,
      ⟨⟨false,361715⟩,⟨false,363350⟩⟩, ⟨⟨true,906⟩,⟨true,587⟩⟩,
      ⟨⟨false,3763⟩,⟨false,3884⟩⟩, ⟨⟨true,62⟩,⟨false,43⟩⟩, ⟨⟨false,2⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩],
    ![⟨⟨false,1099375391146⟩,⟨false,1099647881289⟩⟩, ⟨⟨true,971831449⟩,⟨true,926394830⟩⟩,
      ⟨⟨false,4729517369⟩,⟨false,4733825154⟩⟩, ⟨⟨true,7913661⟩,⟨true,7148689⟩⟩,
      ⟨⟨false,37812483⟩,⟨false,37896894⟩⟩, ⟨⟨true,78801⟩,⟨true,65029⟩⟩,
      ⟨⟨false,363624⟩,⟨false,365272⟩⟩, ⟨⟨true,910⟩,⟨true,591⟩⟩,
      ⟨⟨false,3785⟩,⟨false,3904⟩⟩, ⟨⟨true,61⟩,⟨false,44⟩⟩, ⟨⟨false,3⟩,⟨false,107⟩⟩,
      ⟨⟨true,52⟩,⟨false,52⟩⟩, ⟨⟨true,35⟩,⟨false,69⟩⟩, ⟨⟨true,52⟩,⟨false,52⟩⟩,
      ⟨⟨true,35⟩,⟨false,69⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3612274452447⟩, 129095657431,
    ![⟨⟨false,1096764879120⟩,⟨false,1097056013642⟩⟩,
      ⟨⟨true,35034691056⟩,⟨true,34989753178⟩⟩, ⟨⟨false,5188246307⟩,⟨false,5194963905⟩⟩,
      ⟨⟨true,282235201⟩,⟨true,281323894⟩⟩, ⟨⟨false,43037561⟩,⟨false,43161358⟩⟩,
      ⟨⟨true,2719054⟩,⟨true,2701964⟩⟩, ⟨⟨false,421369⟩,⟨false,423668⟩⟩,
      ⟨⟨true,28624⟩,⟨true,28250⟩⟩, ⟨⟨false,4440⟩,⟨false,4559⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366337329⟩,⟨false,1099656937424⟩⟩,
      ⟨⟨true,35176059122⟩,⟨true,35130843489⟩⟩, ⟨⟨false,5209827594⟩,⟨false,5216587895⟩⟩,
      ⟨⟨true,283597383⟩,⟨true,282679340⟩⟩, ⟨⟨false,43248913⟩,⟨false,43373648⟩⟩,
      ⟨⟨true,2733377⟩,⟨true,2716156⟩⟩, ⟨⟨false,423612⟩,⟨false,425931⟩⟩,
      ⟨⟨true,28783⟩,⟨true,28406⟩⟩, ⟨⟨false,4465⟩,⟨false,4585⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,2419289845609⟩,⟨false,2421687685080⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z31D
