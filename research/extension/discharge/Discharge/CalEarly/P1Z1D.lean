import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z1D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929380725349⟩
def d1 : SN := ⟨false,210768144033⟩
def BA : BandData :=
    ⟨⟨true,3703778856497⟩, 129081530316,
    ![⟨⟨false,1096791405361⟩,⟨false,1097078142859⟩⟩,
      ⟨⟨true,33306414712⟩,⟨true,33210129585⟩⟩, ⟨⟨false,5137885553⟩,⟨false,5148241171⟩⟩,
      ⟨⟨true,267993486⟩,⟨true,266448824⟩⟩, ⟨⟨false,42455735⟩,⟨false,42630871⟩⟩,
      ⟨⟨true,2580746⟩,⟨true,2555482⟩⟩, ⟨⟨false,414814⟩,⟨false,417811⟩⟩,
      ⟨⟨true,27167⟩,⟨true,26686⟩⟩, ⟨⟨false,4364⟩,⟨false,4494⟩⟩, ⟨⟨true,345⟩,⟨true,249⟩⟩,
      ⟨⟨false,12⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099369608419⟩,⟨false,1099653665480⟩⟩,
      ⟨⟨true,33440553010⟩,⟨true,33343855529⟩⟩, ⟨⟨false,5159183251⟩,⟨false,5169591020⟩⟩,
      ⟨⟨true,269285608⟩,⟨true,267731560⟩⟩, ⟨⟨false,42663874⟩,⟨false,42840153⟩⟩,
      ⟨⟨true,2594332⟩,⟨true,2568899⟩⟩, ⟨⟨false,417025⟩,⟨false,420043⟩⟩,
      ⟨⟨true,27317⟩,⟨true,26836⟩⟩, ⟨⟨false,4388⟩,⟨false,4518⟩⟩, ⟨⟨true,347⟩,⟨true,250⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩,
      ⟨⟨true,47⟩,⟨false,47⟩⟩, ⟨⟨true,31⟩,⟨false,62⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3703778856497⟩, 130208933826,
    ![⟨⟨false,1095969449781⟩,⟨false,1096659069388⟩⟩,
      ⟨⟨true,62404151388⟩,⟨true,62269224013⟩⟩, ⟨⟨false,6371356936⟩,⟨false,6389782437⟩⟩,
      ⟨⟨true,528065452⟩,⟨true,525591182⟩⟩, ⟨⟨false,57112532⟩,⟨false,57431966⟩⟩,
      ⟨⟨true,5243828⟩,⟨true,5201913⟩⟩, ⟨⟨false,583376⟩,⟨false,588748⟩⟩,
      ⟨⟨true,56376⟩,⟨true,55637⟩⟩, ⟨⟨false,6342⟩,⟨false,6487⟩⟩, ⟨⟨true,665⟩,⟨true,592⟩⟩,
      ⟨⟨false,47⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩],
    ![⟨⟨false,1099166499855⟩,⟨false,1099856864064⟩⟩,
      ⟨⟨true,62668597834⟩,⟨true,62532913554⟩⟩, ⟨⟨false,6400010058⟩,⟨false,6418548301⟩⟩,
      ⟨⟨true,530691931⟩,⟨true,528201597⟩⟩, ⟨⟨false,57405291⟩,⟨false,57726873⟩⟩,
      ⟨⟨true,5272054⟩,⟨true,5229850⟩⟩, ⟨⟨false,586572⟩,⟨false,591981⟩⟩,
      ⟨⟨true,56694⟩,⟨true,55950⟩⟩, ⟨⟨false,6377⟩,⟨false,6524⟩⟩, ⟨⟨true,669⟩,⟨true,595⟩⟩,
      ⟨⟨false,47⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,27⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,10682832116127⟩,⟨false,10696267298952⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z1D
