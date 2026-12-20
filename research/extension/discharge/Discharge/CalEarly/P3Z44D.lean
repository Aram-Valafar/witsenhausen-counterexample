import Discharge.CalEarly.Bins

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z44D

open CalLinksKernel CalLinksDriver


def d0 : SN := ⟨false,26553652433595⟩
def d1 : SN := ⟨false,233252809590⟩
def BA : BandData :=
    ⟨⟨true,4136285977664⟩, 133182783000,
    ![⟨⟨false,1095103893729⟩,⟨false,1095656083499⟩⟩,
      ⟨⟨true,85152325134⟩,⟨true,84993216881⟩⟩, ⟨⟨false,8231509839⟩,⟨false,8253868421⟩⟩,
      ⟨⟨true,796895467⟩,⟨true,793896128⟩⟩, ⟨⟨false,82236603⟩,⟨false,82615512⟩⟩,
      ⟨⟨true,8488449⟩,⟨true,8440617⟩⟩, ⟨⟨false,904589⟩,⟨false,910571⟩⟩,
      ⟨⟨true,96625⟩,⟨true,95777⟩⟩, ⟨⟨false,10432⟩,⟨false,10651⟩⟩,
      ⟨⟨true,1209⟩,⟨true,1064⟩⟩, ⟨⟨false,75⟩,⟨false,212⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩],
    ![⟨⟨false,1099238585215⟩,⟨false,1099784738159⟩⟩,
      ⟨⟨true,85551433254⟩,⟨true,85391624130⟩⟩, ⟨⟨false,8272781040⟩,⟨false,8295250519⟩⟩,
      ⟨⟨true,801147718⟩,⟨true,798132499⟩⟩, ⟨⟨false,82690660⟩,⟨false,83071669⟩⟩,
      ⟨⟨true,8536829⟩,⟨true,8488724⟩⟩, ⟨⟨false,909852⟩,⟨false,915870⟩⟩,
      ⟨⟨true,97199⟩,⟨true,96345⟩⟩, ⟨⟨false,10495⟩,⟨false,10714⟩⟩,
      ⟨⟨true,1216⟩,⟨true,1071⟩⟩, ⟨⟨false,76⟩,⟨false,213⟩⟩, ⟨⟨true,79⟩,⟨false,57⟩⟩,
      ⟨⟨true,45⟩,⟨false,90⟩⟩, ⟨⟨true,68⟩,⟨false,67⟩⟩, ⟨⟨true,45⟩,⟨false,90⟩⟩]⟩
def BB : BandData :=
    ⟨⟨false,4136285977664⟩, 132581730442,
    ![⟨⟨false,1093696435446⟩,⟨false,1095853464018⟩⟩,
      ⟨⟨true,96893052640⟩,⟨true,96524590727⟩⟩, ⟨⟨false,9424487660⟩,⟨false,9475120711⟩⟩,
      ⟨⟨true,950909819⟩,⟨true,944335677⟩⟩, ⟨⟨false,97563003⟩,⟨false,98390422⟩⟩,
      ⟨⟨true,10308814⟩,⟨true,10206275⟩⟩, ⟨⟨false,1085741⟩,⟨false,1098345⟩⟩,
      ⟨⟨true,117883⟩,⟨true,116300⟩⟩, ⟨⟨false,12579⟩,⟨false,12821⟩⟩,
      ⟨⟨true,1422⟩,⟨true,1340⟩⟩, ⟨⟨false,128⟩,⟨false,191⟩⟩, ⟨⟨true,46⟩,⟨false,15⟩⟩],
    ![⟨⟨false,1098435952697⟩,⟨false,1100588356241⟩⟩,
      ⟨⟨true,97369058802⟩,⟨true,96998773004⟩⟩, ⟨⟨false,9473479910⟩,⟨false,9524378236⟩⟩,
      ⟨⟨true,956071153⟩,⟨true,949461157⟩⟩, ⟨⟨false,98108283⟩,⟨false,98940358⟩⟩,
      ⟨⟨true,10367828⟩,⟨true,10264697⟩⟩, ⟨⟨false,1092070⟩,⟨false,1104749⟩⟩,
      ⟨⟨true,118581⟩,⟨true,116989⟩⟩, ⟨⟨false,12654⟩,⟨false,12898⟩⟩,
      ⟨⟨true,1430⟩,⟨true,1348⟩⟩, ⟨⟨false,129⟩,⟨false,192⟩⟩, ⟨⟨true,46⟩,⟨false,15⟩⟩,
      ⟨⟨true,19⟩,⟨false,41⟩⟩, ⟨⟨true,30⟩,⟨false,30⟩⟩, ⟨⟨true,20⟩,⟨false,40⟩⟩]⟩
def M_iv : Iv := ⟨⟨false,596463990826720⟩,⟨false,598493859121067⟩⟩

def bands : Bands := ⟨BA,BB,M_iv⟩

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z44D
