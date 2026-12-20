import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z85D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929398231844⟩
def d1 : SN := ⟨false,211192084489⟩
def BA : BandData :=
    ⟨⟨true,3711306648253⟩, 129099520919,
    ![⟨⟨false,1096822440948⟩,⟨false,1096999734829⟩⟩,
      ⟨⟨true,34995589884⟩,⟨true,34936613340⟩⟩, ⟨⟨false,5186655929⟩,⟨false,5193928568⟩⟩,
      ⟨⟨true,281938550⟩,⟨true,280852887⟩⟩, ⟨⟨false,43017012⟩,⟨false,43151797⟩⟩,
      ⟨⟨true,2716428⟩,⟨true,2697070⟩⟩, ⟨⟨false,421119⟩,⟨false,423584⟩⟩,
      ⟨⟨true,28599⟩,⟨true,28196⟩⟩, ⟨⟨false,4438⟩,⟨false,4558⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099423733872⟩,⟨false,1099599528707⟩⟩,
      ⟨⟨true,35136783536⟩,⟨true,35077493234⟩⟩, ⟨⟨false,5208229186⟩,⟨false,5215545484⟩⟩,
      ⟨⟨true,283299204⟩,⟨true,282206094⟩⟩, ⟨⟨false,43228260⟩,⟨false,43364026⟩⟩,
      ⟨⟨true,2730737⟩,⟨true,2711239⟩⟩, ⟨⟨false,423362⟩,⟨false,425847⟩⟩,
      ⟨⟨true,28757⟩,⟨true,28351⟩⟩, ⟨⟨false,4461⟩,⟨false,4584⟩⟩, ⟨⟨true,363⟩,⟨true,269⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3711306648253⟩, 130293007863,
    ![⟨⟨false,1095986729444⟩,⟨false,1096557409414⟩⟩,
      ⟨⟨true,63736042188⟩,⟨true,63639699861⟩⟩, ⟨⟨false,6457773151⟩,⟨false,6471469007⟩⟩,
      ⟨⟨true,541338024⟩,⟨true,539465580⟩⟩, ⟨⟨false,58195958⟩,⟨false,58445866⟩⟩,
      ⟨⟨true,5388248⟩,⟨true,5354856⟩⟩, ⟨⟨false,596419⟩,⟨false,600823⟩⟩,
      ⟨⟨true,58029⟩,⟨true,57406⟩⟩, ⟨⟨false,6500⟩,⟨false,6632⟩⟩, ⟨⟨true,685⟩,⟨true,615⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099225082814⟩,⟨false,1099798247434⟩⟩,
      ⟨⟨true,64007255317⟩,⟨true,63910233777⟩⟩, ⟨⟨false,6486959305⟩,⟨false,6500753683⟩⟩,
      ⟨⟨true,544037927⟩,⟨true,542151687⟩⟩, ⟨⟨false,58495159⟩,⟨false,58746929⟩⟩,
      ⟨⟨true,5417315⟩,⟨true,5383671⟩⟩, ⟨⟨false,599692⟩,⟨false,604130⟩⟩,
      ⟨⟨true,58357⟩,⟨true,57731⟩⟩, ⟨⟨false,6538⟩,⟨false,6670⟩⟩, ⟨⟨true,689⟩,⟨true,618⟩⟩,
      ⟨⟨false,50⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11670863557372⟩,⟨false,11679614390921⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z85D
