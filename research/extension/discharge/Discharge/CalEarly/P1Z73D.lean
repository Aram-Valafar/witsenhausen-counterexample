import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z73D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929429052763⟩
def d1 : SN := ⟨false,211154059524⟩
def BA : BandData :=
    ⟨⟨true,3710621045073⟩, 129112755160,
    ![⟨⟨false,1096767046126⟩,⟨false,1097059478109⟩⟩,
      ⟨⟨true,34864016955⟩,⟨true,34762876173⟩⟩, ⟨⟨false,5180453732⟩,⟨false,5191466647⟩⟩,
      ⟨⟨true,280937896⟩,⟨true,279313351⟩⟩, ⟨⟨false,42942045⟩,⟨false,43127413⟩⟩,
      ⟨⟨true,2707549⟩,⟨true,2681075⟩⟩, ⟨⟨false,420223⟩,⟨false,423373⟩⟩,
      ⟨⟨true,28515⟩,⟨true,28014⟩⟩, ⟨⟨false,4426⟩,⟨false,4558⟩⟩, ⟨⟨true,361⟩,⟨true,264⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366779184⟩,⟨false,1099656495453⟩⟩,
      ⟨⟨true,35004630352⟩,⟨true,34903062975⟩⟩, ⟨⟨false,5201996353⟩,⟨false,5213064366⟩⟩,
      ⟨⟨true,282293443⟩,⟨true,280659190⟩⟩, ⟨⟨false,43152904⟩,⟨false,43339473⟩⟩,
      ⟨⟨true,2721808⟩,⟨true,2695158⟩⟩, ⟨⟨false,422461⟩,⟨false,425629⟩⟩,
      ⟨⟨true,28674⟩,⟨true,28171⟩⟩, ⟨⟨false,4450⟩,⟨false,4582⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710621045073⟩, 130299781550,
    ![⟨⟨false,1095916331606⟩,⟨false,1096635524935⟩⟩,
      ⟨⟨true,63635241261⟩,⟨true,63499529592⟩⟩, ⟨⟨false,6447735086⟩,⟨false,6466286830⟩⟩,
      ⟨⟨true,540430682⟩,⟨true,537935673⟩⟩, ⟨⟨false,58064305⟩,⟨false,58387098⟩⟩,
      ⟨⟨true,5379352⟩,⟨true,5336955⟩⟩, ⟨⟨false,594756⟩,⟨false,600199⟩⟩,
      ⟨⟨true,57938⟩,⟨true,57189⟩⟩, ⟨⟨false,6479⟩,⟨false,6625⟩⟩, ⟨⟨true,684⟩,⟨true,612⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099151544583⟩,⟨false,1099871828932⟩⟩,
      ⟨⟨true,63905905054⟩,⟨true,63769390763⟩⟩, ⟨⟨false,6476863969⟩,⟨false,6495533263⟩⟩,
      ⟨⟨true,543125269⟩,⟨true,540613653⟩⟩, ⟨⟨false,58362759⟩,⟨false,58687760⟩⟩,
      ⟨⟨true,5408361⟩,⟨true,5365669⟩⟩, ⟨⟨false,598021⟩,⟨false,603502⟩⟩,
      ⟨⟨true,58264⟩,⟨true,57511⟩⟩, ⟨⟨false,6516⟩,⟨false,6662⟩⟩, ⟨⟨true,687⟩,⟨true,615⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11575458838403⟩,⟨false,11590245390457⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z73D
