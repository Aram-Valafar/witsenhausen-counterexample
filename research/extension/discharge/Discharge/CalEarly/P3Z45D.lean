import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z45D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553654014774⟩
def d1 : SN := ⟨false,233260859224⟩
def BA : BandData :=
    ⟨⟨true,4136390850326⟩, 133184802181,
    ![⟨⟨false,1095103341816⟩,⟨false,1095655602644⟩⟩,
      ⟨⟨true,85162046612⟩,⟨true,85002915235⟩⟩, ⟨⟨false,8232536318⟩,⟨false,8254899917⟩⟩,
      ⟨⟨true,797035215⟩,⟨true,794035117⟩⟩, ⟨⟨false,82251632⟩,⟨false,82630651⟩⟩,
      ⟨⟨true,8490315⟩,⟨true,8442468⟩⟩, ⟨⟨false,904791⟩,⟨false,910775⟩⟩,
      ⟨⟨true,96650⟩,⟨true,95802⟩⟩, ⟨⟨false,10435⟩,⟨false,10654⟩⟩,
      ⟨⟨true,1209⟩,⟨true,1064⟩⟩, ⟨⟨false,75⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238550340⟩,⟨false,1099784773051⟩⟩,
      ⟨⟨true,85561224737⟩,⟨true,85401392308⟩⟩, ⟨⟨false,8273815072⟩,⟨false,8296289600⟩⟩,
      ⟨⟨true,801288395⟩,⟨true,798272417⟩⟩, ⟨⟨false,82705794⟩,⟨false,83086911⟩⟩,
      ⟨⟨true,8538708⟩,⟨true,8490587⟩⟩, ⟨⟨false,910057⟩,⟨false,916077⟩⟩,
      ⟨⟨true,97224⟩,⟨true,96370⟩⟩, ⟨⟨false,10498⟩,⟨false,10718⟩⟩,
      ⟨⟨true,1216⟩,⟨true,1071⟩⟩, ⟨⟨false,76⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4136390850326⟩, 132508363358,
    ![⟨⟨false,1093702527527⟩,⟨false,1095859158232⟩⟩,
      ⟨⟨true,96828486071⟩,⟨true,96460336192⟩⟩, ⟨⟨false,9412796626⟩,⟨false,9463355255⟩⟩,
      ⟨⟨true,949172687⟩,⟨true,942612050⟩⟩, ⟨⟨false,97330432⟩,⟨false,98155676⟩⟩,
      ⟨⟨true,10278378⟩,⟨true,10176165⟩⟩, ⟨⟨false,1081938⟩,⟨false,1094497⟩⟩,
      ⟨⟨true,117404⟩,⟨true,115828⟩⟩, ⟨⟨false,12520⟩,⟨false,12762⟩⟩,
      ⟨⟨true,1414⟩,⟨true,1333⟩⟩, ⟨⟨false,127⟩,⟨false,190⟩⟩, ⟨⟨true,45⟩,⟨false,15⟩⟩],
    ![⟨⟨false,1098436147114⟩,⟨false,1100588161443⟩⟩,
      ⟨⟨true,97303622097⟩,⟨true,96933650645⟩⟩, ⟨⟨false,9461671848⟩,⟨false,9512495195⟩⟩,
      ⟨⟨true,954318777⟩,⟨true,947722383⟩⟩, ⟨⟨false,97873800⟩,⟨false,98703683⟩⟩,
      ⟨⟨true,10337151⟩,⟨true,10234351⟩⟩, ⟨⟨false,1088239⟩,⟨false,1100871⟩⟩,
      ⟨⟨true,118098⟩,⟨true,116513⟩⟩, ⟨⟨false,12595⟩,⟨false,12838⟩⟩,
      ⟨⟨true,1423⟩,⟨true,1341⟩⟩, ⟨⟨false,128⟩,⟨false,191⟩⟩, ⟨⟨true,45⟩,⟨false,15⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,40⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,597199307072833⟩,⟨false,599231680031363⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z45D
