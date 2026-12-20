import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z57D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929463105710⟩
def d1 : SN := ⟨false,211097451508⟩
def BA : BandData :=
    ⟨⟨true,3709604192471⟩, 129107896229,
    ![⟨⟨false,1096770778007⟩,⟨false,1097062180818⟩⟩,
      ⟨⟨true,34636024709⟩,⟨true,34535959777⟩⟩, ⟨⟨false,5174108374⟩,⟨false,5184980770⟩⟩,
      ⟨⟨true,279038003⟩,⟨true,277430378⟩⟩, ⟨⟨false,42869534⟩,⟨false,43052783⟩⟩,
      ⟨⟨true,2688902⟩,⟨true,2662680⟩⟩, ⟨⟨false,419417⟩,⟨false,422534⟩⟩,
      ⟨⟨true,28317⟩,⟨true,27821⟩⟩, ⟨⟨false,4415⟩,⟨false,4547⟩⟩, ⟨⟨true,359⟩,⟨true,262⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099367285617⟩,⟨false,1099655988887⟩⟩,
      ⟨⟨true,34775689426⟩,⟨true,34675199203⟩⟩, ⟨⟨false,5195614329⟩,⟨false,5206541382⟩⟩,
      ⟨⟨true,280384229⟩,⟨true,278766969⟩⟩, ⟨⟨false,43079990⟩,⟨false,43264425⟩⟩,
      ⟨⟨true,2703064⟩,⟨true,2676666⟩⟩, ⟨⟨false,421649⟩,⟨false,424791⟩⟩,
      ⟨⟨true,28474⟩,⟨true,27974⟩⟩, ⟨⟨false,4442⟩,⟨false,4572⟩⟩, ⟨⟨true,361⟩,⟨true,263⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3709604192471⟩, 130285842973,
    ![⟨⟨false,1095924325384⟩,⟨false,1096638868531⟩⟩,
      ⟨⟨true,63455217473⟩,⟨true,63320309617⟩⟩, ⟨⟨false,6436487393⟩,⟨false,6454926640⟩⟩,
      ⟨⟨true,538609307⟩,⟨true,536129268⟩⟩, ⟨⟨false,57923929⟩,⟨false,58244755⟩⟩,
      ⟨⟨true,5359296⟩,⟨true,5317148⟩⟩, ⟨⟨false,593077⟩,⟨false,598487⟩⟩,
      ⟨⟨true,57706⟩,⟨true,56961⟩⟩, ⟨⟨false,6459⟩,⟨false,6604⟩⟩, ⟨⟨true,681⟩,⟨true,608⟩⟩,
      ⟨⟨false,48⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099153871741⟩,⟨false,1099869500255⟩⟩,
      ⟨⟨true,63724969538⟩,⟨true,63589263657⟩⟩, ⟨⟨false,6465545751⟩,⟨false,6484101815⟩⟩,
      ⟨⟨true,541293851⟩,⟨true,538797302⟩⟩, ⟨⟨false,58221537⟩,⟨false,58544561⟩⟩,
      ⟨⟨true,5388192⟩,⟨true,5345748⟩⟩, ⟨⟨false,596331⟩,⟨false,601781⟩⟩,
      ⟨⟨true,58032⟩,⟨true,57283⟩⟩, ⟨⟨false,6496⟩,⟨false,6642⟩⟩, ⟨⟨true,685⟩,⟨true,611⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,39⟩,⟨false,26⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11439520676448⟩,⟨false,11454094419515⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z57D
