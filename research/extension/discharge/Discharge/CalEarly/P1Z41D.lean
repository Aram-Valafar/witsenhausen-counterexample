import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z41D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929487470842⟩
def d1 : SN := ⟨false,211014281972⟩
def BA : BandData :=
    ⟨⟨true,3708118467296⟩, 129132469127,
    ![⟨⟨false,1096660967033⟩,⟨false,1097181382898⟩⟩,
      ⟨⟨true,34342092296⟩,⟨true,34160728027⟩⟩, ⟨⟨false,5161218751⟩,⟨false,5179181297⟩⟩,
      ⟨⟨true,276774573⟩,⟨true,274135289⟩⟩, ⟨⟨false,42714754⟩,⟨false,42993463⟩⟩,
      ⟨⟨true,2668504⟩,⟨true,2628700⟩⟩, ⟨⟨false,417580⟩,⟨false,421984⟩⟩,
      ⟨⟨true,28120⟩,⟨true,27443⟩⟩, ⟨⟨false,4394⟩,⟨false,4541⟩⟩, ⟨⟨true,355⟩,⟨true,258⟩⟩,
      ⟨⟨false,12⟩,⟨false,106⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099253922474⟩,⟨false,1099769393493⟩⟩,
      ⟨⟨true,34480477205⟩,⟨true,34298460699⟩⟩, ⟨⟨false,5182659894⟩,⟨false,5200699290⟩⟩,
      ⟨⟨true,278109371⟩,⟨true,275456043⟩⟩, ⟨⟨false,42924400⟩,⟨false,43204709⟩⟩,
      ⟨⟨true,2682554⟩,⟨true,2642508⟩⟩, ⟨⟨false,419804⟩,⟨false,424232⟩⟩,
      ⟨⟨true,28275⟩,⟨true,27594⟩⟩, ⟨⟨false,4418⟩,⟨false,4568⟩⟩, ⟨⟨true,357⟩,⟨true,259⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,50⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3708118467296⟩, 130297506417,
    ![⟨⟨false,1095785559209⟩,⟨false,1096794447157⟩⟩,
      ⟨⟨true,63229500182⟩,⟨true,63017077631⟩⟩, ⟨⟨false,6415176267⟩,⟨false,6443138163⟩⟩,
      ⟨⟨true,536555638⟩,⟨true,532855857⟩⟩, ⟨⟨false,57646050⟩,⟨false,58109329⟩⟩,
      ⟨⟨true,5338885⟩,⟨true,5279137⟩⟩, ⟨⟨false,589588⟩,⟨false,597026⟩⟩,
      ⟨⟨true,57493⟩,⟨true,56502⟩⟩, ⟨⟨false,6414⟩,⟨false,6590⟩⟩, ⟨⟨true,679⟩,⟨true,602⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099008110587⟩,⟨false,1100015375654⟩⟩,
      ⟨⟨true,63498037494⟩,⟨true,63284575215⟩⟩, ⟨⟨false,6444112391⟩,⟨false,6472228233⟩⟩,
      ⟨⟨true,539228278⟩,⟨true,535506494⟩⟩, ⟨⟨false,57942076⟩,⟨false,58408232⟩⟩,
      ⟨⟨true,5367655⟩,⟨true,5307524⟩⟩, ⟨⟨false,592822⟩,⟨false,600307⟩⟩,
      ⟨⟨true,57817⟩,⟨true,56820⟩⟩, ⟨⟨false,6452⟩,⟨false,6627⟩⟩, ⟨⟨true,683⟩,⟨true,606⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11237061058360⟩,⟨false,11263193877229⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z41D
