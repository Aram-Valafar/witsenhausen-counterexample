import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z84D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553603750882⟩
def d1 : SN := ⟨false,233574103030⟩
def BA : BandData :=
    ⟨⟨true,4140491619358⟩, 133265807700,
    ![⟨⟨false,1095081001858⟩,⟨false,1095637584753⟩⟩,
      ⟨⟨true,85542051148⟩,⟨true,85378193989⟩⟩, ⟨⟨false,8272331788⟩,⟨false,8295504712⟩⟩,
      ⟨⟨true,802535271⟩,⟨true,799420497⟩⟩, ⟨⟨false,82834444⟩,⟨false,83228911⟩⟩,
      ⟨⟨true,8564045⟩,⟨true,8514207⟩⟩, ⟨⟨false,912701⟩,⟨false,918939⟩⟩,
      ⟨⟨true,97635⟩,⟨true,96754⟩⟩, ⟨⟨false,10542⟩,⟨false,10763⟩⟩,
      ⟨⟨true,1222⟩,⟨true,1078⟩⟩, ⟨⟨false,78⟩,⟨false,212⟩⟩, ⟨⟨true,78⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099236557398⟩,⟨false,1099786766987⟩⟩,
      ⟨⟨true,85943956212⟩,⟨true,85779404487⟩⟩, ⟨⟨false,8313906108⟩,⟨false,8337191310⟩⟩,
      ⟨⟨true,806825108⟩,⟨true,803694114⟩⟩, ⟨⟨false,83292605⟩,⟨false,83689233⟩⟩,
      ⟨⟨true,8612927⟩,⟨true,8562809⟩⟩, ⟨⟨false,918022⟩,⟨false,924294⟩⟩,
      ⟨⟨true,98214⟩,⟨true,97331⟩⟩, ⟨⟨false,10606⟩,⟨false,10827⟩⟩,
      ⟨⟨true,1229⟩,⟨true,1084⟩⟩, ⟨⟨false,78⟩,⟨false,213⟩⟩, ⟨⟨true,78⟩,⟨false,55⟩⟩,
      ⟨⟨true,44⟩,⟨false,89⟩⟩, ⟨⟨true,67⟩,⟨false,66⟩⟩, ⟨⟨true,44⟩,⟨false,88⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4140491619358⟩, 129651609978,
    ![⟨⟨false,1093934999835⟩,⟨false,1096080228634⟩⟩,
      ⟨⟨true,94313099239⟩,⟨true,93952177330⟩⟩, ⟨⟨false,8962491082⟩,⟨false,9011018103⟩⟩,
      ⟨⟨true,883167626⟩,⟨true,877003388⟩⟩, ⟨⟨false,88579692⟩,⟨false,89338460⟩⟩,
      ⟨⟨true,9148000⟩,⟨true,9056020⟩⟩, ⟨⟨false,942071⟩,⟨false,953137⟩⟩,
      ⟨⟨true,100011⟩,⟨true,98643⟩⟩, ⟨⟨false,10430⟩,⟨false,10645⟩⟩,
      ⟨⟨true,1160⟩,⟨true,1079⟩⟩, ⟨⟨false,96⟩,⟨false,161⟩⟩, ⟨⟨true,43⟩,⟨false,20⟩⟩],
    ![⟨⟨false,1098441882606⟩,⟨false,1100582414744⟩⟩,
      ⟨⟨true,94755138397⟩,⟨true,94392500605⟩⟩, ⟨⟨false,9006967137⟩,⟨false,9055738089⟩⟩,
      ⟨⟨true,887747164⟩,⟨true,881550690⟩⟩, ⟨⟨false,89052764⟩,⟨false,89815624⟩⟩,
      ⟨⟨true,9198057⟩,⟨true,9105570⟩⟩, ⟨⟨false,947321⟩,⟨false,958450⟩⟩,
      ⟨⟨true,100577⟩,⟨true,99202⟩⟩, ⟨⟨false,10490⟩,⟨false,10706⟩⟩,
      ⟨⟨true,1166⟩,⟨true,1086⟩⟩, ⟨⟨false,97⟩,⟨false,162⟩⟩, ⟨⟨true,43⟩,⟨false,20⟩⟩,
      ⟨⟨true,21⟩,⟨false,42⟩⟩, ⟨⟨true,31⟩,⟨false,31⟩⟩, ⟨⟨true,21⟩,⟨false,41⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,626660491059944⟩,⟨false,628796464678793⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z84D
