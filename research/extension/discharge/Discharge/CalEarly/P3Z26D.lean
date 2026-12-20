import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z26D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553599330300⟩
def d1 : SN := ⟨false,233107767478⟩
def BA : BandData :=
    ⟨⟨true,4134400644207⟩, 133146529349,
    ![⟨⟨false,1095113819841⟩,⟨false,1095664732058⟩⟩,
      ⟨⟨true,84977104228⟩,⟨true,84818413603⟩⟩, ⟨⟨false,8213048038⟩,⟨false,8235316185⟩⟩,
      ⟨⟨true,794381591⟩,⟨true,791395886⟩⟩, ⟨⟨false,81966513⟩,⟨false,82343434⟩⟩,
      ⟨⟨true,8454920⟩,⟨true,8407352⟩⟩, ⟨⟨false,900924⟩,⟨false,906872⟩⟩,
      ⟨⟨true,96180⟩,⟨true,95336⟩⟩, ⟨⟨false,10382⟩,⟨false,10602⟩⟩,
      ⟨⟨true,1203⟩,⟨true,1057⟩⟩, ⟨⟨false,74⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099239211925⟩,⟨false,1099784111138⟩⟩,
      ⟨⟨true,85374953044⟩,⟨true,85215564732⟩⟩, ⟨⟨false,8254183532⟩,⟨false,8276561982⟩⟩,
      ⟨⟨true,798617040⟩,⟨true,795615547⟩⟩, ⟨⟨false,82418728⟩,⟨false,82797741⟩⟩,
      ⟨⟨true,8503075⟩,⟨true,8455236⟩⟩, ⟨⟨false,906165⟩,⟨false,912146⟩⟩,
      ⟨⟨true,96750⟩,⟨true,95901⟩⟩, ⟨⟨false,10445⟩,⟨false,10664⟩⟩,
      ⟨⟨true,1210⟩,⟨true,1064⟩⟩, ⟨⟨false,75⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,91⟩⟩, ⟨⟨true,68⟩,⟨false,68⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4134400644207⟩, 133902828386,
    ![⟨⟨false,1093586116193⟩,⟨false,1095750277060⟩⟩,
      ⟨⟨true,98055298257⟩,⟨true,97681213267⟩⟩, ⟨⟨false,9636254667⟩,⟨false,9688237449⟩⟩,
      ⟨⟨true,982552461⟩,⟨true,975731984⟩⟩, ⟨⟨false,101822745⟩,⟨false,102690085⟩⟩,
      ⟨⟨true,10869328⟩,⟨true,10760751⟩⟩, ⟨⟨false,1156128⟩,⟨false,1169607⟩⟩,
      ⟨⟨true,126796⟩,⟨true,125092⟩⟩, ⟨⟨false,13666⟩,⟨false,13924⟩⟩,
      ⟨⟨true,1556⟩,⟨true,1474⟩⟩, ⟨⟨false,145⟩,⟨false,206⟩⟩, ⟨⟨true,47⟩,⟨false,12⟩⟩],
    ![⟨⟨false,1098432467783⟩,⟨false,1100591847994⟩⟩,
      ⟨⟨true,98547154873⟩,⟨true,98171204116⟩⟩, ⟨⟨false,9687390558⟩,⟨false,9739648757⟩⟩,
      ⟨⟨true,987994569⟩,⟨true,981136399⟩⟩, ⟨⟨false,102403426⟩,⟨false,103275717⟩⟩,
      ⟨⟨true,10932807⟩,⟨true,10823594⟩⟩, ⟨⟨false,1163004⟩,⟨false,1176564⟩⟩,
      ⟨⟨true,127561⟩,⟨true,125848⟩⟩, ⟨⟨false,13750⟩,⟨false,14009⟩⟩,
      ⟨⟨true,1566⟩,⟨true,1483⟩⟩, ⟨⟨false,146⟩,⟨false,208⟩⟩, ⟨⟨true,47⟩,⟨false,12⟩⟩,
      ⟨⟨true,19⟩,⟨false,40⟩⟩, ⟨⟨true,29⟩,⟨false,29⟩⟩, ⟨⟨true,20⟩,⟨false,39⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,583395726442441⟩,⟨false,585381084012252⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z26D
