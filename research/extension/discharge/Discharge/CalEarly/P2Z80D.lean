import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z80D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526615121400⟩
def d1 : SN := ⟨false,221432087363⟩
def BA : BandData :=
    ⟨⟨true,3892920978683⟩, 130316774054,
    ![⟨⟨false,1096040516243⟩,⟨false,1096517145944⟩⟩,
      ⟨⟨true,63535574938⟩,⟨true,63365371183⟩⟩, ⟨⟨false,6440652340⟩,⟨false,6461436758⟩⟩,
      ⟨⟨true,539624624⟩,⟨true,536847658⟩⟩, ⟨⟨false,58012831⟩,⟨false,58340436⟩⟩,
      ⟨⟨true,5371993⟩,⟨true,5330310⟩⟩, ⟨⟨false,594790⟩,⟨false,599767⟩⟩,
      ⟨⟨true,57891⟩,⟨true,57171⟩⟩, ⟨⟨false,6464⟩,⟨false,6656⟩⟩, ⟨⟨true,714⟩,⟨true,579⟩⟩,
      ⟨⟨false,25⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩],
    ![⟨⟨false,1099276230257⟩,⟨false,1099747075702⟩⟩,
      ⟨⟨true,63805679270⟩,⟨true,63634842218⟩⟩, ⟨⟨false,6469768663⟩,⟨false,6490646530⟩⟩,
      ⟨⟨true,542314361⟩,⟨true,539523468⟩⟩, ⟨⟨false,58311416⟩,⟨false,58640769⟩⟩,
      ⟨⟨true,5400955⟩,⟨true,5359039⟩⟩, ⟨⟨false,598062⟩,⟨false,603066⟩⟩,
      ⟨⟨true,58219⟩,⟨true,57494⟩⟩, ⟨⟨false,6501⟩,⟨false,6694⟩⟩, ⟨⟨true,717⟩,⟨true,583⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,59⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3892920978683⟩, 133278176021,
    ![⟨⟨false,1094948384790⟩,⟨false,1095769083821⟩⟩,
      ⟨⟨true,85574482043⟩,⟨true,85378428289⟩⟩, ⟨⟨false,8271221142⟩,⟨false,8299194404⟩⟩,
      ⟨⟨true,803005228⟩,⟨true,799239529⟩⟩, ⟨⟨false,82798766⟩,⟨false,83282796⟩⟩,
      ⟨⟨true,8570607⟩,⟨true,8508927⟩⟩, ⟨⟨false,911916⟩,⟨false,919673⟩⟩,
      ⟨⟨true,97696⟩,⟨true,96673⟩⟩, ⟨⟨false,10554⟩,⟨false,10736⟩⟩,
      ⟨⟨true,1191⟩,⟨true,1111⟩⟩, ⟨⟨false,102⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099103726943⟩,⟨false,1099919679990⟩⟩,
      ⟨⟨true,85976586540⟩,⟨true,85779584387⟩⟩, ⟨⟨false,8312781364⟩,⟨false,8340904233⟩⟩,
      ⟨⟨true,807297957⟩,⟨true,803510897⟩⟩, ⟨⟨false,83256564⟩,⟨false,83743453⟩⟩,
      ⟨⟨true,8619532⟩,⟨true,8557476⟩⟩, ⟨⟨false,917228⟩,⟨false,925033⟩⟩,
      ⟨⟨true,98276⟩,⟨true,97248⟩⟩, ⟨⟨false,10618⟩,⟨false,10801⟩⟩,
      ⟨⟨true,1198⟩,⟨true,1118⟩⟩, ⟨⟨false,102⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,34⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,69899927806158⟩,⟨false,70024427820261⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z80D
