import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z71D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929434082772⟩
def d1 : SN := ⟨false,211146984346⟩
def BA : BandData :=
    ⟨⟨true,3710493704193⟩, 129112145903,
    ![⟨⟨false,1096767514454⟩,⟨false,1097059816239⟩⟩,
      ⟨⟨true,34835533667⟩,⟨true,34734527409⟩⟩, ⟨⟨false,5179658347⟩,⟨false,5190653676⟩⟩,
      ⟨⟨true,280700457⟩,⟨true,279078035⟩⟩, ⟨⟨false,42932955⟩,⟨false,43118059⟩⟩,
      ⟨⟨true,2705217⟩,⟨true,2678775⟩⟩, ⟨⟨false,420122⟩,⟨false,423264⟩⟩,
      ⟨⟨true,28492⟩,⟨true,27990⟩⟩, ⟨⟨false,4425⟩,⟨false,4555⟩⟩, ⟨⟨true,361⟩,⟨true,263⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366842411⟩,⟨false,1099656432209⟩⟩,
      ⟨⟨true,34976028504⟩,⟨true,34874595819⟩⟩, ⟨⟨false,5201196369⟩,⟨false,5212246740⟩⟩,
      ⟨⟨true,282054839⟩,⟨true,280422719⟩⟩, ⟨⟨false,43143767⟩,⟨false,43330063⟩⟩,
      ⟨⟨true,2719465⟩,⟨true,2692848⟩⟩, ⟨⟨false,422360⟩,⟨false,425526⟩⟩,
      ⟨⟨true,28649⟩,⟨true,28146⟩⟩, ⟨⟨false,4449⟩,⟨false,4580⟩⟩, ⟨⟨true,362⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710493704193⟩, 130298034054,
    ![⟨⟨false,1095917332267⟩,⟨false,1096635942946⟩⟩,
      ⟨⟨true,63612757607⟩,⟨true,63477146630⟩⟩, ⟨⟨false,6446327594⟩,⟨false,6464865241⟩⟩,
      ⟨⟨true,540203001⟩,⟨true,537709867⟩⟩, ⟨⟨false,58046732⟩,⟨false,58369278⟩⟩,
      ⟨⟨true,5376842⟩,⟨true,5334478⟩⟩, ⟨⟨false,594546⟩,⟨false,599984⟩⟩,
      ⟨⟨true,57909⟩,⟨true,57161⟩⟩, ⟨⟨false,6477⟩,⟨false,6623⟩⟩, ⟨⟨true,683⟩,⟨true,610⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099151836199⟩,⟨false,1099871537125⟩⟩,
      ⟨⟨true,63883307408⟩,⟨true,63746894428⟩⟩, ⟨⟨false,6475447648⟩,⟨false,6494102753⟩⟩,
      ⟨⟨true,542896332⟩,⟨true,540386602⟩⟩, ⟨⟨false,58345081⟩,⟨false,58669832⟩⟩,
      ⟨⟨true,5405841⟩,⟨true,5363177⟩⟩, ⟨⟨false,597810⟩,⟨false,603285⟩⟩,
      ⟨⟨true,58235⟩,⟨true,57482⟩⟩, ⟨⟨false,6513⟩,⟨false,6660⟩⟩, ⟨⟨true,687⟩,⟨true,614⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11558371229078⟩,⟨false,11573130998724⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z71D
