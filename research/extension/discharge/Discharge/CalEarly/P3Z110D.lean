import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z110D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553449586227⟩
def d1 : SN := ⟨false,233782165079⟩
def BA : BandData :=
    ⟨⟨true,4143236972891⟩, 133320729194,
    ![⟨⟨false,1095065877370⟩,⟨false,1095625740846⟩⟩,
      ⟨⟨true,85794698463⟩,⟨true,85626753319⟩⟩, ⟨⟨false,8298855449⟩,⟨false,8322720900⟩⟩,
      ⟨⟨true,806220099⟩,⟨true,803007427⟩⟩, ⟨⟨false,83223838⟩,⟨false,83631431⟩⟩,
      ⟨⟨true,8613644⟩,⟨true,8562118⟩⟩, ⟨⟨false,917997⟩,⟨false,924447⟩⟩,
      ⟨⟨true,98298⟩,⟨true,97394⟩⟩, ⟨⟨false,10614⟩,⟨false,10837⟩⟩,
      ⟨⟨true,1229⟩,⟨true,1087⟩⟩, ⟨⟨false,79⟩,⟨false,213⟩⟩, ⟨⟨true,77⟩,⟨false,54⟩⟩],
    ![⟨⟨false,1099235069413⟩,⟨false,1099788255719⟩⟩,
      ⟨⟨true,86198423690⟩,⟨true,86029791671⟩⟩, ⟨⟨false,8340627961⟩,⟨false,8364606604⟩⟩,
      ⟨⟨true,810534527⟩,⟨true,807305368⟩⟩, ⟨⟨false,83684684⟩,⟨false,84094486⟩⟩,
      ⟨⟨true,8662858⟩,⟨true,8611042⟩⟩, ⟨⟨false,923354⟩,⟨false,929840⟩⟩,
      ⟨⟨true,98882⟩,⟨true,97973⟩⟩, ⟨⟨false,10679⟩,⟨false,10902⟩⟩,
      ⟨⟨true,1236⟩,⟨true,1094⟩⟩, ⟨⟨false,80⟩,⟨false,213⟩⟩, ⟨⟨true,77⟩,⟨false,54⟩⟩,
      ⟨⟨true,44⟩,⟨false,88⟩⟩, ⟨⟨true,66⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,87⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4143236972891⟩, 127750130883,
    ![⟨⟨false,1094086198233⟩,⟨false,1096224690796⟩⟩,
      ⟨⟨true,92637156974⟩,⟨true,92279823315⟩⟩, ⟨⟨false,8668767649⟩,⟨false,8716165149⟩⟩,
      ⟨⟨true,840974717⟩,⟨true,835037848⟩⟩, ⟨⟨false,83089262⟩,⟨false,83809567⟩⟩,
      ⟨⟨true,8452469⟩,⟨true,8366401⟩⟩, ⟨⟨false,857560⟩,⟨false,867771⟩⟩,
      ⟨⟨true,89703⟩,⟨true,88452⟩⟩, ⟨⟨false,9213⟩,⟨false,9414⟩⟩, ⟨⟨true,1015⟩,⟨true,934⟩⟩,
      ⟨⟨false,78⟩,⟨false,145⟩⟩, ⟨⟨true,42⟩,⟨false,23⟩⟩],
    ![⟨⟨false,1098445305825⟩,⟨false,1100578984865⟩⟩,
      ⟨⟨true,93058033654⟩,⟨true,92699056333⟩⟩, ⟨⟨false,8710484798⟩,⟨false,8758113106⟩⟩,
      ⟨⟨true,845205616⟩,⟨true,839238651⟩⟩, ⟨⟨false,83519873⟩,⟨false,84243944⟩⟩,
      ⟨⟨true,8497361⟩,⟨true,8410832⟩⟩, ⟨⟨false,862199⟩,⟨false,872466⟩⟩,
      ⟨⟨true,90196⟩,⟨true,88939⟩⟩, ⟨⟨false,9264⟩,⟨false,9466⟩⟩, ⟨⟨true,1021⟩,⟨true,940⟩⟩,
      ⟨⟨false,79⟩,⟨false,146⟩⟩, ⟨⟨true,42⟩,⟨false,23⟩⟩, ⟨⟨true,21⟩,⟨false,43⟩⟩,
      ⟨⟨true,32⟩,⟨false,32⟩⟩, ⟨⟨true,22⟩,⟨false,43⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,647179370998689⟩,⟨false,649388439815019⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z110D
