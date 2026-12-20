import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z91D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,18526566650170⟩
def d1 : SN := ⟨false,221506221252⟩
def BA : BandData :=
    ⟨⟨true,3894245329701⟩, 130329184924,
    ![⟨⟨false,1096034899731⟩,⟨false,1096513154191⟩⟩,
      ⟨⟨true,63688338792⟩,⟨true,63516540649⟩⟩, ⟨⟨false,6450110641⟩,⟨false,6471135407⟩⟩,
      ⟨⟨true,541176348⟩,⟨true,538368516⟩⟩, ⟨⟨false,58130735⟩,⟨false,58462332⟩⟩,
      ⟨⟨true,5389130⟩,⟨true,5346967⟩⟩, ⟨⟨false,596203⟩,⟨false,601238⟩⟩,
      ⟨⟨true,58091⟩,⟨true,57361⟩⟩, ⟨⟨false,6482⟩,⟨false,6675⟩⟩, ⟨⟨true,716⟩,⟨true,582⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩],
    ![⟨⟨false,1099275468398⟩,⟨false,1099747837889⟩⟩,
      ⟨⟨true,63959212779⟩,⟨true,63786782529⟩⟩, ⟨⟨false,6479286876⟩,⟨false,6500405519⟩⟩,
      ⟨⟨true,543874600⟩,⟨true,541052754⟩⟩, ⟨⟨false,58430036⟩,⟨false,58763388⟩⟩,
      ⟨⟨true,5418194⟩,⟨true,5375792⟩⟩, ⟨⟨false,599482⟩,⟨false,604544⟩⟩,
      ⟨⟨true,58419⟩,⟨true,57688⟩⟩, ⟨⟨false,6519⟩,⟨false,6711⟩⟩, ⟨⟨true,721⟩,⟨true,585⟩⟩,
      ⟨⟨false,26⟩,⟨false,153⟩⟩, ⟨⟨true,69⟩,⟨false,58⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩,
      ⟨⟨true,63⟩,⟨false,63⟩⟩, ⟨⟨true,42⟩,⟨false,84⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,3894245329701⟩, 133302438117,
    ![⟨⟨false,1094940892654⟩,⟨false,1095764297784⟩⟩,
      ⟨⟨true,85689009956⟩,⟨true,85492389473⟩⟩, ⟨⟨false,8283406931⟩,⟨false,8311477157⟩⟩,
      ⟨⟨true,804667730⟩,⟨true,800887975⟩⟩, ⟨⟨false,82977941⟩,⟨false,83463935⟩⟩,
      ⟨⟨true,8592918⟩,⟨true,8530979⟩⟩, ⟨⟨false,914354⟩,⟨false,922146⟩⟩,
      ⟨⟨true,97994⟩,⟨true,96968⟩⟩, ⟨⟨false,10587⟩,⟨false,10769⟩⟩,
      ⟨⟨true,1195⟩,⟨true,1114⟩⟩, ⟨⟨false,102⟩,⟨false,170⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩],
    ![⟨⟨false,1099102379412⟩,⟨false,1099921028523⟩⟩,
      ⟨⟨true,86091946870⟩,⟨true,85894374181⟩⟩, ⟨⟨false,8325057224⟩,⟨false,8353277685⟩⟩,
      ⟨⟨true,808971632⟩,⟨true,805170424⟩⟩, ⟨⟨false,83436965⟩,⟨false,83925831⟩⟩,
      ⟨⟨true,8641994⟩,⟨true,8579675⟩⟩, ⟨⟨false,919684⟩,⟨false,927523⟩⟩,
      ⟨⟨true,98577⟩,⟨true,97545⟩⟩, ⟨⟨false,10651⟩,⟨false,10834⟩⟩,
      ⟨⟨true,1202⟩,⟨true,1122⟩⟩, ⟨⟨false,103⟩,⟨false,171⟩⟩, ⟨⟨true,46⟩,⟨false,21⟩⟩,
      ⟨⟨true,22⟩,⟨false,45⟩⟩, ⟨⟨true,33⟩,⟨false,33⟩⟩, ⟨⟨true,22⟩,⟨false,44⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,70735354661615⟩,⟨false,70861576859407⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z91D
