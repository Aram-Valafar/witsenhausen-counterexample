import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z2D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929384157819⟩
def d1 : SN := ⟨false,210771687228⟩
def BA : BandData :=
    ⟨⟨true,3703840719336⟩, 129081801687,
    ![⟨⟨false,1096791190918⟩,⟨false,1097077971320⟩⟩,
      ⟨⟨true,33320755524⟩,⟨true,33224442792⟩⟩, ⟨⟨false,5138268447⟩,⟨false,5148628033⟩⟩,
      ⟨⟨true,268112321⟩,⟨true,266567170⟩⟩, ⟨⟨false,42460106⟩,⟨false,42635305⟩⟩,
      ⟨⟨true,2581909⟩,⟨true,2556635⟩⟩, ⟨⟨false,414864⟩,⟨false,417864⟩⟩,
      ⟨⟨true,27181⟩,⟨true,26700⟩⟩, ⟨⟨false,4365⟩,⟨false,4494⟩⟩, ⟨⟨true,345⟩,⟨true,249⟩⟩,
      ⟨⟨false,12⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099369586865⟩,⟨false,1099653687039⟩⟩,
      ⟨⟨true,33454953344⟩,⟨true,33358228098⟩⟩, ⟨⟨false,5159568338⟩,⟨false,5169980103⟩⟩,
      ⟨⟨true,269405030⟩,⟨true,267850484⟩⟩, ⟨⟨false,42668270⟩,⟨false,42844616⟩⟩,
      ⟨⟨true,2595499⟩,⟨true,2570058⟩⟩, ⟨⟨false,417074⟩,⟨false,420092⟩⟩,
      ⟨⟨true,27329⟩,⟨true,26850⟩⟩, ⟨⟨false,4389⟩,⟨false,4518⟩⟩, ⟨⟨true,347⟩,⟨true,250⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3703840719336⟩, 130209732105,
    ![⟨⟨false,1095968973435⟩,⟨false,1096658848382⟩⟩,
      ⟨⟨true,62415504688⟩,⟨true,62280602364⟩⟩, ⟨⟨false,6372053783⟩,⟨false,6390476072⟩⟩,
      ⟨⟨true,528178601⟩,⟨true,525704695⟩⟩, ⟨⟨false,57121196⟩,⟨false,57440592⟩⟩,
      ⟨⟨true,5245063⟩,⟨true,5203151⟩⟩, ⟨⟨false,583481⟩,⟨false,588852⟩⟩,
      ⟨⟨true,56390⟩,⟨true,55652⟩⟩, ⟨⟨false,6342⟩,⟨false,6489⟩⟩, ⟨⟨true,666⟩,⟨true,592⟩⟩,
      ⟨⟨false,47⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099166369648⟩,⟨false,1099856994353⟩⟩,
      ⟨⟨true,62680008208⟩,⟨true,62544348471⟩⟩, ⟨⟨false,6400711215⟩,⟨false,6419246293⟩⟩,
      ⟨⟨true,530805702⟩,⟨true,528315726⟩⟩, ⟨⟨false,57414007⟩,⟨false,57735553⟩⟩,
      ⟨⟨true,5273295⟩,⟨true,5231096⟩⟩, ⟨⟨false,586676⟩,⟨false,592086⟩⟩,
      ⟨⟨true,56708⟩,⟨true,55963⟩⟩, ⟨⟨false,6379⟩,⟨false,6525⟩⟩, ⟨⟨true,669⟩,⟨true,595⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10690674218801⟩,⟨false,10704120934191⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z2D
