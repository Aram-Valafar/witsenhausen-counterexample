import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z69D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929438891843⟩
def d1 : SN := ⟨false,211139908930⟩
def BA : BandData :=
    ⟨⟨true,3710366430230⟩, 129111537190,
    ![⟨⟨false,1096767982504⟩,⟨false,1097060154013⟩⟩,
      ⟨⟨true,34807045880⟩,⟨true,34706174129⟩⟩, ⟨⟨false,5178863591⟩,⟨false,5189841346⟩⟩,
      ⟨⟨true,280463010⟩,⟨true,278842698⟩⟩, ⟨⟨false,42923871⟩,⟨false,43108711⟩⟩,
      ⟨⟨true,2702886⟩,⟨true,2676474⟩⟩, ⟨⟨false,420021⟩,⟨false,423161⟩⟩,
      ⟨⟨true,28466⟩,⟨true,27966⟩⟩, ⟨⟨false,4423⟩,⟨false,4554⟩⟩, ⟨⟨true,361⟩,⟨true,263⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366905666⟩,⟨false,1099656368937⟩⟩,
      ⟨⟨true,34947422152⟩,⟨true,34846124132⟩⟩, ⟨⟨false,5200397020⟩,⟨false,5211429762⟩⟩,
      ⟨⟨true,281816223⟩,⟨true,280186229⟩⟩, ⟨⟨false,43134631⟩,⟨false,43320665⟩⟩,
      ⟨⟨true,2717121⟩,⟨true,2690537⟩⟩, ⟨⟨false,422258⟩,⟨false,425419⟩⟩,
      ⟨⟨true,28622⟩,⟨true,28122⟩⟩, ⟨⟨false,4449⟩,⟨false,4579⟩⟩, ⟨⟨true,362⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710366430230⟩, 130296288061,
    ![⟨⟨false,1095918332507⟩,⟨false,1096636360962⟩⟩,
      ⟨⟨true,63590268454⟩,⟨true,63454758062⟩⟩, ⟨⟨false,6444920534⟩,⟨false,6463444101⟩⟩,
      ⟨⟨true,539975322⟩,⟨true,537484064⟩⟩, ⟨⟨false,58029165⟩,⟨false,58351466⟩⟩,
      ⟨⟨true,5374335⟩,⟨true,5332001⟩⟩, ⟨⟨false,594335⟩,⟨false,599770⟩⟩,
      ⟨⟨true,57879⟩,⟨true,57132⟩⟩, ⟨⟨false,6474⟩,⟨false,6620⟩⟩, ⟨⟨true,683⟩,⟨true,610⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099152127588⟩,⟨false,1099871245546⟩⟩,
      ⟨⟨true,63860704262⟩,⟨true,63724392489⟩⟩, ⟨⟨false,6474031762⟩,⟨false,6492672697⟩⟩,
      ⟨⟨true,542667397⟩,⟨true,540159557⟩⟩, ⟨⟨false,58327407⟩,⟨false,58651916⟩⟩,
      ⟨⟨true,5403317⟩,⟨true,5360687⟩⟩, ⟨⟨false,597598⟩,⟨false,603070⟩⟩,
      ⟨⟨true,58206⟩,⟨true,57454⟩⟩, ⟨⟨false,6511⟩,⟨false,6657⟩⟩, ⟨⟨true,687⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11541310957397⟩,⟨false,11556043995245⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z69D
