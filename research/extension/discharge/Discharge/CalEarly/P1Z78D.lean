import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z78D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,10929415511241⟩
def d1 : SN := ⟨false,211171746422⟩
def BA : BandData :=
    ⟨⟨true,3710939689956⟩, 129114280714,
    ![⟨⟨false,1096765873993⟩,⟨false,1097058631301⟩⟩,
      ⟨⟨true,34935205457⟩,⟨true,34833728275⟩⟩, ⟨⟨false,5182444966⟩,⟨false,5193501876⟩⟩,
      ⟨⟨true,281531419⟩,⟨true,279901572⟩⟩, ⟨⟨false,42964804⟩,⟨false,43150837⟩⟩,
      ⟨⟨true,2713377⟩,⟨true,2686819⟩⟩, ⟨⟨false,420474⟩,⟨false,423633⟩⟩,
      ⟨⟨true,28576⟩,⟨true,28076⟩⟩, ⟨⟨false,4429⟩,⟨false,4560⟩⟩, ⟨⟨true,362⟩,⟨true,265⟩⟩,
      ⟨⟨false,13⟩,⟨false,106⟩⟩, ⟨⟨true,49⟩,⟨false,44⟩⟩],
    ![⟨⟨false,1099366621251⟩,⟨false,1099656653428⟩⟩,
      ⟨⟨true,35076115223⟩,⟨true,34974211033⟩⟩, ⟨⟨false,5203999095⟩,⟨false,5215111241⟩⟩,
      ⟨⟨true,282889879⟩,⟨true,281250307⟩⟩, ⟨⟨false,43175795⟩,⟨false,43363026⟩⟩,
      ⟨⟨true,2727664⟩,⟨true,2700936⟩⟩, ⟨⟨false,422717⟩,⟨false,425894⟩⟩,
      ⟨⟨true,28735⟩,⟨true,28233⟩⟩, ⟨⟨false,4453⟩,⟨false,4586⟩⟩, ⟨⟨true,363⟩,⟨true,267⟩⟩,
      ⟨⟨false,13⟩,⟨false,107⟩⟩, ⟨⟨true,49⟩,⟨false,43⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩,
      ⟨⟨true,46⟩,⟨false,46⟩⟩, ⟨⟨true,31⟩,⟨false,61⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3710939689956⟩, 130304156770,
    ![⟨⟨false,1095913828040⟩,⟨false,1096634479666⟩⟩,
      ⟨⟨true,63691426263⟩,⟨true,63555462589⟩⟩, ⟨⟨false,6451255729⟩,⟨false,6469842758⟩⟩,
      ⟨⟨true,540999896⟩,⟨true,538500192⟩⟩, ⟨⟨false,58108271⟩,⟨false,58431679⟩⟩,
      ⟨⟨true,5385624⟩,⟨true,5343149⟩⟩, ⟨⟨false,595282⟩,⟨false,600734⟩⟩,
      ⟨⟨true,58010⟩,⟨true,57259⟩⟩, ⟨⟨false,6486⟩,⟨false,6632⟩⟩, ⟨⟨true,685⟩,⟨true,612⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩],
    ![⟨⟨false,1099150814825⟩,⟨false,1099872559170⟩⟩,
      ⟨⟨true,63962375054⟩,⟨true,63825607189⟩⟩, ⟨⟨false,6480406705⟩,⟨false,6499111509⟩⟩,
      ⟨⟨true,543697627⟩,⟨true,541181282⟩⟩, ⟨⟨false,58406988⟩,⟨false,58732612⟩⟩,
      ⟨⟨true,5414671⟩,⟨true,5371899⟩⟩, ⟨⟨false,598552⟩,⟨false,604041⟩⟩,
      ⟨⟨true,58338⟩,⟨true,57584⟩⟩, ⟨⟨false,6522⟩,⟨false,6669⟩⟩, ⟨⟨true,689⟩,⟨true,616⟩⟩,
      ⟨⟨false,49⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,26⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,21⟩,⟨false,42⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,11618297759416⟩,⟨false,11633151497994⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z78D
