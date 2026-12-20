import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z82D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929403684041⟩
def d1 : SN := ⟨false,211185894855⟩
def BA : BandData :=
    ⟨⟨true,3711194906798⟩, 129115503604,
    ![⟨⟨false,1096764934889⟩,⟨false,1097057952320⟩⟩,
      ⟨⟨true,34992135953⟩,⟨true,34890389591⟩⟩, ⟨⟨false,5184040797⟩,⟨false,5195132926⟩⟩,
      ⟨⟨true,282006173⟩,⟨true,280372084⟩⟩, ⟨⟨false,42983048⟩,⟨false,43169612⟩⟩,
      ⟨⟨true,2718037⟩,⟨true,2691420⟩⟩, ⟨⟨false,420679⟩,⟨false,423845⟩⟩,
      ⟨⟨true,28627⟩,⟨true,28125⟩⟩, ⟨⟨false,4432⟩,⟨false,4562⟩⟩, ⟨⟨true,362⟩,⟨true,266⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366494973⟩,⟨false,1099656779739⟩⟩,
      ⟨⟨true,35133282778⟩,⟨true,35031109077⟩⟩, ⟨⟨false,5205604153⟩,⟨false,5216751631⟩⟩,
      ⟨⟨true,283366959⟩,⟨true,281723130⟩⟩, ⟨⟨false,43194136⟩,⟨false,43381901⟩⟩,
      ⟨⟨true,2732350⟩,⟨true,2705559⟩⟩, ⟨⟨false,422921⟩,⟨false,426106⟩⟩,
      ⟨⟨true,28784⟩,⟨true,28282⟩⟩, ⟨⟨false,4456⟩,⟨false,4587⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711194906798⟩, 130307663581,
    ![⟨⟨false,1095911823359⟩,⟨false,1096633643349⟩⟩,
      ⟨⟨true,63736349408⟩,⟨true,63600183892⟩⟩, ⟨⟨false,6454074216⟩,⟨false,6472689505⟩⟩,
      ⟨⟨true,541455280⟩,⟨true,538951813⟩⟩, ⟨⟨false,58143476⟩,⟨false,58467377⟩⟩,
      ⟨⟨true,5390642⟩,⟨true,5348107⟩⟩, ⟨⟨false,595706⟩,⟨false,601166⟩⟩,
      ⟨⟨true,58067⟩,⟨true,57317⟩⟩, ⟨⟨false,6491⟩,⟨false,6637⟩⟩, ⟨⟨true,685⟩,⟨true,613⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099150230109⟩,⟨false,1099873144269⟩⟩,
      ⟨⟨true,64007526202⟩,⟨true,63870555242⟩⟩, ⟨⟨false,6483242874⟩,⟨false,6501976130⟩⟩,
      ⟨⟨true,544155522⟩,⟨true,541635394⟩⟩, ⟨⟨false,58442406⟩,⟨false,58768526⟩⟩,
      ⟨⟨true,5419721⟩,⟨true,5376887⟩⟩, ⟨⟨false,598975⟩,⟨false,604474⟩⟩,
      ⟨⟨true,58397⟩,⟨true,57642⟩⟩, ⟨⟨false,6529⟩,⟨false,6675⟩⟩, ⟨⟨true,690⟩,⟨true,617⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11652692617179⟩,⟨false,11667600336982⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z82D
