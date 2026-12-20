import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z51D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553660481046⟩
def d1 : SN := ⟨false,233309138612⟩
def BA : BandData :=
    ⟨⟨true,4137020376803⟩, 133196928494,
    ![⟨⟨false,1095100029423⟩,⟨false,1095652716754⟩⟩,
      ⟨⟨true,85220346754⟩,⟨true,85061076768⟩⟩, ⟨⟨false,8238697008⟩,⟨false,8261090681⟩⟩,
      ⟨⟨true,797873869⟩,⟨true,794869232⟩⟩, ⟨⟨false,82341876⟩,⟨false,82721558⟩⟩,
      ⟨⟨true,8501516⟩,⟨true,8453581⟩⟩, ⟨⟨false,906018⟩,⟨false,912014⟩⟩,
      ⟨⟨true,96800⟩,⟨true,95951⟩⟩, ⟨⟨false,10452⟩,⟨false,10671⟩⟩,
      ⟨⟨true,1211⟩,⟨true,1066⟩⟩, ⟨⟨false,76⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,56⟩⟩],
    ![⟨⟨false,1099238341095⟩,⟨false,1099784982400⟩⟩,
      ⟨⟨true,85619945001⟩,⟨true,85459972897⟩⟩, ⟨⟨false,8280021101⟩,⟨false,8302525900⟩⟩,
      ⟨⟨true,802132664⟩,⟨true,799112115⟩⟩, ⟨⟨false,82796649⟩,⟨false,83178435⟩⟩,
      ⟨⟨true,8549983⟩,⟨true,8501775⟩⟩, ⟨⟨false,911291⟩,⟨false,917323⟩⟩,
      ⟨⟨true,97375⟩,⟨true,96519⟩⟩, ⟨⟨false,10515⟩,⟨false,10734⟩⟩,
      ⟨⟨true,1218⟩,⟨true,1073⟩⟩, ⟨⟨false,77⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,56⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,67⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4137020376803⟩, 132068221354,
    ![⟨⟨false,1093738998981⟩,⟨false,1095893238796⟩⟩,
      ⟨⟨true,96441093086⟩,⟨true,96074814635⟩⟩, ⟨⟨false,9342813579⟩,⟨false,9392926914⟩⟩,
      ⟨⟨true,938795621⟩,⟨true,932315593⟩⟩, ⟨⟨false,95943936⟩,⟨false,96756219⟩⟩,
      ⟨⟨true,10097289⟩,⟨true,9997023⟩⟩, ⟨⟨false,1059363⟩,⟨false,1071643⟩⟩,
      ⟨⟨true,114566⟩,⟨true,113029⟩⟩, ⟨⟨false,12177⟩,⟨false,12413⟩⟩,
      ⟨⟨true,1372⟩,⟨true,1291⟩⟩, ⟨⟨false,122⟩,⟨false,185⟩⟩, ⟨⟨true,45⟩,⟨false,16⟩⟩],
    ![⟨⟨false,1098437315706⟩,⟨false,1100586990563⟩⟩,
      ⟨⟨true,96911031276⟩,⟨true,96542945080⟩⟩, ⟨⟨false,9390991126⟩,⟨false,9441365868⟩⟩,
      ⟨⟨true,943851002⟩,⟨true,937335813⟩⟩, ⟨⟨false,96475951⟩,⟨false,97292777⟩⟩,
      ⟨⟨true,10154642⟩,⟨true,10053801⟩⟩, ⟨⟨false,1065491⟩,⟨false,1077842⟩⟩,
      ⟨⟨true,115239⟩,⟨true,113693⟩⟩, ⟨⟨false,12250⟩,⟨false,12487⟩⟩,
      ⟨⟨true,1380⟩,⟨true,1299⟩⟩, ⟨⟨false,123⟩,⟨false,186⟩⟩, ⟨⟨true,45⟩,⟨false,16⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,40⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,601632014402605⟩,⟨false,603679488241752⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z51D
