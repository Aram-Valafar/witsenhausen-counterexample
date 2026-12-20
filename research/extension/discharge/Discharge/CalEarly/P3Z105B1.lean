import Discharge.CalEarly.P3Z105D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z105B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z105D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1090921693184⟩, ⟨true,1082331758592⟩, ⟨true,1073741824000⟩,
    ⟨true,1065151889408⟩, ⟨true,1056561954816⟩, ⟨true,1047972020224⟩, ⟨true,1039382085632⟩,
    ⟨true,1030792151040⟩, ⟨true,1022202216448⟩, ⟨true,1013612281856⟩, ⟨true,1005022347264⟩,
    ⟨true,996432412672⟩, ⟨true,987842478080⟩, ⟨true,979252543488⟩, ⟨true,970662608896⟩,
    ⟨true,962072674304⟩, ⟨true,953482739712⟩, ⟨true,944892805120⟩, ⟨true,936302870528⟩,
    ⟨true,927712935936⟩, ⟨true,919123001344⟩, ⟨true,910533066752⟩, ⟨true,901943132160⟩,
    ⟨true,893353197568⟩, ⟨true,884763262976⟩, ⟨true,876173328384⟩, ⟨true,867583393792⟩,
    ⟨true,858993459200⟩, ⟨true,850403524608⟩, ⟨true,841813590016⟩, ⟨true,833223655424⟩,
    ⟨true,824633720832⟩, ⟨true,816043786240⟩, ⟨true,807453851648⟩, ⟨true,798863917056⟩,
    ⟨true,790273982464⟩, ⟨true,781684047872⟩, ⟨true,773094113280⟩, ⟨true,764504178688⟩,
    ⟨true,755914244096⟩, ⟨true,747324309504⟩, ⟨true,738734374912⟩, ⟨true,730144440320⟩,
    ⟨true,721554505728⟩, ⟨true,712964571136⟩, ⟨true,704374636544⟩, ⟨true,695784701952⟩,
    ⟨true,687194767360⟩, ⟨true,678604832768⟩, ⟨true,670014898176⟩, ⟨true,661424963584⟩,
    ⟨true,652835028992⟩, ⟨true,644245094400⟩, ⟨true,635655159808⟩, ⟨true,627065225216⟩,
    ⟨true,618475290624⟩, ⟨true,609885356032⟩, ⟨true,601295421440⟩, ⟨true,592705486848⟩,
    ⟨true,584115552256⟩, ⟨true,575525617664⟩, ⟨true,566935683072⟩, ⟨true,558345748480⟩,
    ⟨true,549755813888⟩, ⟨true,541165879296⟩, ⟨true,532575944704⟩, ⟨true,523986010112⟩,
    ⟨true,515396075520⟩, ⟨true,506806140928⟩, ⟨true,498216206336⟩, ⟨true,489626271744⟩,
    ⟨true,481036337152⟩, ⟨true,472446402560⟩, ⟨true,463856467968⟩, ⟨true,455266533376⟩,
    ⟨true,446676598784⟩, ⟨true,438086664192⟩, ⟨true,429496729600⟩, ⟨true,420906795008⟩,
    ⟨true,412316860416⟩, ⟨true,403726925824⟩, ⟨true,395136991232⟩, ⟨true,386547056640⟩,
    ⟨true,377957122048⟩, ⟨true,369367187456⟩, ⟨true,360777252864⟩, ⟨true,352187318272⟩,
    ⟨true,343597383680⟩, ⟨true,335007449088⟩, ⟨true,326417514496⟩, ⟨true,317827579904⟩,
    ⟨true,309237645312⟩, ⟨true,300647710720⟩, ⟨true,292057776128⟩, ⟨true,283467841536⟩,
    ⟨true,274877906944⟩, ⟨true,266287972352⟩, ⟨true,257698037760⟩, ⟨true,249108103168⟩,
    ⟨true,240518168576⟩, ⟨true,231928233984⟩, ⟨true,223338299392⟩, ⟨true,214748364800⟩,
    ⟨true,206158430208⟩, ⟨true,197568495616⟩, ⟨true,188978561024⟩, ⟨true,180388626432⟩,
    ⟨true,171798691840⟩, ⟨true,163208757248⟩, ⟨true,154618822656⟩, ⟨true,146028888064⟩,
    ⟨true,137438953472⟩, ⟨true,128849018880⟩, ⟨true,120259084288⟩, ⟨true,111669149696⟩,
    ⟨true,103079215104⟩, ⟨true,94489280512⟩, ⟨true,85899345920⟩, ⟨true,77309411328⟩,
    ⟨true,68719476736⟩, ⟨true,60129542144⟩, ⟨true,51539607552⟩, ⟨true,42949672960⟩,
    ⟨true,34359738368⟩, ⟨true,25769803776⟩, ⟨true,17179869184⟩, ⟨true,8589934592⟩,
    ⟨false,0⟩, ⟨false,8589934592⟩, ⟨false,17179869184⟩, ⟨false,25769803776⟩,
    ⟨false,34359738368⟩, ⟨false,42949672960⟩, ⟨false,51539607552⟩, ⟨false,60129542144⟩,
    ⟨false,68719476736⟩, ⟨false,77309411328⟩, ⟨false,85899345920⟩, ⟨false,94489280512⟩,
    ⟨false,103079215104⟩, ⟨false,111669149696⟩, ⟨false,120259084288⟩, ⟨false,128849018880⟩,
    ⟨false,137438953472⟩, ⟨false,146028888064⟩, ⟨false,154618822656⟩, ⟨false,163208757248⟩,
    ⟨false,171798691840⟩, ⟨false,180388626432⟩, ⟨false,188978561024⟩, ⟨false,197568495616⟩,
    ⟨false,206158430208⟩, ⟨false,214748364800⟩, ⟨false,223338299392⟩, ⟨false,231928233984⟩,
    ⟨false,240518168576⟩, ⟨false,249108103168⟩, ⟨false,257698037760⟩, ⟨false,266287972352⟩,
    ⟨false,274877906944⟩, ⟨false,283467841536⟩, ⟨false,292057776128⟩, ⟨false,300647710720⟩,
    ⟨false,309237645312⟩, ⟨false,317827579904⟩, ⟨false,326417514496⟩, ⟨false,335007449088⟩,
    ⟨false,343597383680⟩, ⟨false,352187318272⟩, ⟨false,360777252864⟩, ⟨false,369367187456⟩,
    ⟨false,377957122048⟩, ⟨false,386547056640⟩, ⟨false,395136991232⟩, ⟨false,403726925824⟩,
    ⟨false,412316860416⟩, ⟨false,420906795008⟩, ⟨false,429496729600⟩, ⟨false,438086664192⟩,
    ⟨false,446676598784⟩, ⟨false,455266533376⟩, ⟨false,463856467968⟩, ⟨false,472446402560⟩,
    ⟨false,481036337152⟩, ⟨false,489626271744⟩, ⟨false,498216206336⟩, ⟨false,506806140928⟩,
    ⟨false,515396075520⟩, ⟨false,523986010112⟩, ⟨false,532575944704⟩, ⟨false,541165879296⟩,
    ⟨false,549755813888⟩, ⟨false,558345748480⟩, ⟨false,566935683072⟩, ⟨false,575525617664⟩,
    ⟨false,584115552256⟩, ⟨false,592705486848⟩, ⟨false,601295421440⟩, ⟨false,609885356032⟩,
    ⟨false,618475290624⟩, ⟨false,627065225216⟩, ⟨false,635655159808⟩, ⟨false,644245094400⟩,
    ⟨false,652835028992⟩, ⟨false,661424963584⟩, ⟨false,670014898176⟩, ⟨false,678604832768⟩,
    ⟨false,687194767360⟩, ⟨false,695784701952⟩, ⟨false,704374636544⟩, ⟨false,712964571136⟩,
    ⟨false,721554505728⟩, ⟨false,730144440320⟩, ⟨false,738734374912⟩, ⟨false,747324309504⟩,
    ⟨false,755914244096⟩, ⟨false,764504178688⟩, ⟨false,773094113280⟩, ⟨false,781684047872⟩,
    ⟨false,790273982464⟩, ⟨false,798863917056⟩, ⟨false,807453851648⟩, ⟨false,816043786240⟩,
    ⟨false,824633720832⟩, ⟨false,833223655424⟩, ⟨false,841813590016⟩, ⟨false,850403524608⟩,
    ⟨false,858993459200⟩, ⟨false,867583393792⟩, ⟨false,876173328384⟩, ⟨false,884763262976⟩,
    ⟨false,893353197568⟩, ⟨false,901943132160⟩, ⟨false,910533066752⟩, ⟨false,919123001344⟩,
    ⟨false,927712935936⟩, ⟨false,936302870528⟩, ⟨false,944892805120⟩, ⟨false,953482739712⟩,
    ⟨false,962072674304⟩, ⟨false,970662608896⟩, ⟨false,979252543488⟩, ⟨false,987842478080⟩,
    ⟨false,996432412672⟩, ⟨false,1005022347264⟩, ⟨false,1013612281856⟩,
    ⟨false,1022202216448⟩, ⟨false,1030792151040⟩, ⟨false,1039382085632⟩,
    ⟨false,1047972020224⟩, ⟨false,1056561954816⟩, ⟨false,1065151889408⟩,
    ⟨false,1073741824000⟩, ⟨false,1082331758592⟩, ⟨false,1090921693184⟩,
    ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,22764419057917⟩,⟨false,22766459109570⟩⟩
private def halfA : Iv := ⟨⟨false,4017565405023⟩,⟨false,4017628873970⟩⟩
private def midB : Iv := ⟨⟨false,30777019845678⟩,⟨false,30778071605977⟩⟩
private def halfB : Iv := ⟨⟨false,3993983622439⟩,⟨false,3995035382738⟩⟩
private def midDiff : Iv := ⟨⟨true,8012600787763⟩,⟨true,8011612496405⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142764374715⟩,⟨true,4142705083222⟩⟩,
    ⟨⟨false,132084198318⟩,⟨false,132085130014⟩⟩, ⟨⟨false,1183292713⟩,⟨false,1183383678⟩⟩,
    ⟨⟨true,13609728⟩,⟨true,13609591⟩⟩, ⟨⟨true,1051239⟩,⟨true,1051146⟩⟩,
    ⟨⟨false,10864⟩,⟨false,10869⟩⟩, ⟨⟨false,1371⟩,⟨false,1375⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142708301397⟩,⟨false,4142761192230⟩⟩,
    ⟨⟨false,126675763418⟩,⟨false,126711805314⟩⟩, ⟨⟨false,1361099364⟩,⟨false,1361774674⟩⟩,
    ⟨⟨true,10722426⟩,⟨true,10709350⟩⟩, ⟨⟨true,1135724⟩,⟨true,1134415⟩⟩,
    ⟨⟨false,3582⟩,⟨false,3606⟩⟩, ⟨⟨false,1609⟩,⟨false,1618⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1861616133815⟩,⟨false,1862230941216⟩⟩, [
        ⟨⟨false,1849913734584⟩,⟨false,1850535322304⟩⟩,
        ⟨⟨true,207681991395⟩,⟨true,207505255212⟩⟩,
        ⟨⟨false,23307902328⟩,⟨false,23340009596⟩⟩, ⟨⟨true,2626630854⟩,⟨true,2621614278⟩⟩,
        ⟨⟨false,295270480⟩,⟨false,295996831⟩⟩, ⟨⟨true,33400931⟩,⟨true,33300443⟩⟩,
        ⟨⟨false,3760537⟩,⟨false,3774049⟩⟩, ⟨⟨true,427010⟩,⟨true,425205⟩⟩,
        ⟨⟨false,48125⟩,⟨false,48388⟩⟩, ⟨⟨true,5508⟩,⟨true,5433⟩⟩,
        ⟨⟨false,594⟩,⟨false,649⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1861616133815⟩,⟨false,1862230941216⟩⟩,
        ⟨⟨true,208998201607⟩,⟨true,208821522005⟩⟩,
        ⟨⟨false,23456153665⟩,⟨false,23488335571⟩⟩, ⟨⟨true,2643368420⟩,⟨true,2638334122⟩⟩,
        ⟨⟨false,297158635⟩,⟨false,297888057⟩⟩, ⟨⟨true,33614902⟩,⟨true,33513947⟩⟩,
        ⟨⟨false,3784711⟩,⟨false,3798286⟩⟩, ⟨⟨true,429758⟩,⟨true,427946⟩⟩,
        ⟨⟨false,48439⟩,⟨false,48701⟩⟩, ⟨⟨true,5544⟩,⟨true,5468⟩⟩,
        ⟨⟨false,601⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3213932470763⟩,⟨false,3214942361661⟩⟩, [
        ⟨⟨false,3195779415343⟩,⟨false,3196800900757⟩⟩,
        ⟨⟨true,339216746455⟩,⟨true,338923170359⟩⟩,
        ⟨⟨false,36163782113⟩,⟨false,36215098443⟩⟩, ⟨⟨true,3889189783⟩,⟨true,3881511512⟩⟩,
        ⟨⟨false,418963340⟩,⟨false,420029191⟩⟩, ⟨⟨true,45607381⟩,⟨true,45465624⟩⟩,
        ⟨⟨false,4959043⟩,⟨false,4977439⟩⟩, ⟨⟨true,545867⟩,⟨true,543468⟩⟩,
        ⟨⟨false,59796⟩,⟨false,60165⟩⟩, ⟨⟨true,6699⟩,⟨true,6568⟩⟩,
        ⟨⟨false,684⟩,⟨false,789⟩⟩, ⟨⟨true,131⟩,⟨true,33⟩⟩], [
        ⟨⟨false,3213932470763⟩,⟨false,3214942361661⟩⟩,
        ⟨⟨true,341165056003⟩,⟨true,340871616717⟩⟩,
        ⟨⟨false,36374099380⟩,⟨false,36425521728⟩⟩, ⟨⟨true,3912038606⟩,⟨true,3904335588⟩⟩,
        ⟨⟨false,421452889⟩,⟨false,422522902⟩⟩, ⟨⟨true,45880853⟩,⟨true,45738474⟩⟩,
        ⟨⟨false,4989083⟩,⟨false,5007564⟩⟩, ⟨⟨true,549197⟩,⟨true,546791⟩⟩,
        ⟨⟨false,60168⟩,⟨false,60534⟩⟩, ⟨⟨true,6738⟩,⟨true,6610⟩⟩,
        ⟨⟨false,691⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4188125156283⟩,⟨false,4189382588433⟩⟩, [
        ⟨⟨false,4166605154032⟩,⟨false,4167877407240⟩⟩,
        ⟨⟨true,419921528926⟩,⟨true,419551041156⟩⟩,
        ⟨⟨false,42877098164⟩,⟨false,42939607925⟩⟩, ⟨⟨true,4450913111⟩,⟨true,4441890574⟩⟩,
        ⟨⟨false,465855627⟩,⟨false,467069147⟩⟩, ⟨⟨true,49556266⟩,⟨true,49399070⟩⟩,
        ⟨⟨false,5289762⟩,⟨false,5309744⟩⟩, ⟨⟨true,573912⟩,⟨true,571325⟩⟩,
        ⟨⟨false,62126⟩,⟨false,62558⟩⟩, ⟨⟨true,6925⟩,⟨true,6743⟩⟩,
        ⟨⟨false,677⟩,⟨false,830⟩⟩, ⟨⟨true,163⟩,⟨true,17⟩⟩], [
        ⟨⟨false,4188125156283⟩,⟨false,4189382588433⟩⟩,
        ⟨⟨true,422150825581⟩,⟨true,421780537736⟩⟩,
        ⟨⟨false,43110933760⟩,⟨false,43173561928⟩⟩, ⟨⟨true,4475737287⟩,⟨true,4466687451⟩⟩,
        ⟨⟨false,468511054⟩,⟨false,469729085⟩⟩, ⟨⟨true,49843759⟩,⟨true,49685902⟩⟩,
        ⟨⟨false,5320983⟩,⟨false,5341054⟩⟩, ⟨⟨true,577341⟩,⟨true,574751⟩⟩,
        ⟨⟨false,62508⟩,⟨false,62934⟩⟩, ⟨⟨true,6964⟩,⟨true,6788⟩⟩,
        ⟨⟨false,684⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4884094071752⟩,⟨false,4885501897027⟩⟩, [
        ⟨⟨false,4860939775006⟩,⟨false,4862364455246⟩⟩,
        ⟨⟨true,467454880255⟩,⟨true,467033847380⟩⟩,
        ⟨⟨false,46136607254⟩,⟨false,46205423664⟩⟩, ⟨⟨true,4676136264⟩,⟨true,4666477929⟩⟩,
        ⟨⟨false,481386575⟩,⟨false,482658417⟩⟩, ⟨⟨true,50639174⟩,⟨true,50476881⟩⟩,
        ⟨⟨false,5364804⟩,⟨false,5385242⟩⟩, ⟨⟨true,579212⟩,⟨true,576547⟩⟩,
        ⟨⟨false,62471⟩,⟨false,62953⟩⟩, ⟨⟨true,6974⟩,⟨true,6744⟩⟩,
        ⟨⟨false,661⟩,⟨false,862⟩⟩, ⟨⟨true,195⟩,⟨true,1⟩⟩], [
        ⟨⟨false,4884094071752⟩,⟨false,4885501897027⟩⟩,
        ⟨⟨true,469796745272⟩,⟨true,469375950983⟩⟩,
        ⟨⟨false,46378230038⟩,⟨false,46447169397⟩⟩, ⟨⟨true,4701501691⟩,⟨true,4691815232⟩⟩,
        ⟨⟨false,484079638⟩,⟨false,485356079⟩⟩, ⟨⟨true,50929305⟩,⟨true,50766342⟩⟩,
        ⟨⟨false,5396206⟩,⟨false,5416737⟩⟩, ⟨⟨true,582655⟩,⟨true,579987⟩⟩,
        ⟨⟨false,62854⟩,⟨false,63331⟩⟩, ⟨⟨true,7013⟩,⟨true,6789⟩⟩,
        ⟨⟨false,668⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5377169350795⟩,⟨false,5378665008465⟩⟩, [
        ⟨⟨false,5353300033668⟩,⟨false,5354813734903⟩⟩,
        ⟨⟨true,493904091433⟩,⟨true,493449825837⟩⟩,
        ⟨⟨false,47562705931⟩,⟨false,47634907879⟩⟩, ⟨⟨true,4753865703⟩,⟨true,4743934000⟩⟩,
        ⟨⟨false,485618048⟩,⟨false,486909905⟩⟩, ⟨⟨true,50873041⟩,⟨true,50709329⟩⟩,
        ⟨⟨false,5377626⟩,⟨false,5398191⟩⟩, ⟨⟨true,579955⟩,⟨true,577236⟩⟩,
        ⟨⟨false,62486⟩,⟨false,63017⟩⟩, ⟨⟨true,7006⟩,⟨true,6728⟩⟩,
        ⟨⟨false,645⟩,⟨false,894⟩⟩, ⟨⟨true,227⟩,⟨false,15⟩⟩], [
        ⟨⟨false,5377169350795⟩,⟨false,5378665008465⟩⟩,
        ⟨⟨true,496284772340⟩,⟨true,495830764534⟩⟩,
        ⟨⟨false,47806450305⟩,⟨false,47878776716⟩⟩, ⟨⟨true,4779347909⟩,⟨true,4769387858⟩⟩,
        ⟨⟨false,488317549⟩,⟨false,489614022⟩⟩, ⟨⟨true,51163529⟩,⟨true,50999146⟩⟩,
        ⟨⟨false,5409048⟩,⟨false,5429705⟩⟩, ⟨⟨true,583398⟩,⟨true,580676⟩⟩,
        ⟨⟨false,62869⟩,⟨false,63395⟩⟩, ⟨⟨true,7045⟩,⟨true,6773⟩⟩,
        ⟨⟨false,652⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5723598974960⟩,⟨false,5725143208680⟩⟩, [
        ⟨⟨false,5699464472088⟩,⟨false,5701027373109⟩⟩,
        ⟨⟨true,507373888329⟩,⟨true,506897701564⟩⟩,
        ⟨⟨false,48091400537⟩,⟨false,48165285008⟩⟩, ⟨⟨true,4774989080⟩,⟨true,4764956454⟩⟩,
        ⟨⟨false,486462906⟩,⟨false,487760274⟩⟩, ⟨⟨true,50907631⟩,⟨true,50743606⟩⟩,
        ⟨⟨false,5379006⟩,⟨false,5399633⟩⟩, ⟨⟨true,580039⟩,⟨true,577271⟩⟩,
        ⟨⟨false,62470⟩,⟨false,63049⟩⟩, ⟨⟨true,7038⟩,⟨true,6712⟩⟩,
        ⟨⟨false,629⟩,⟨false,926⟩⟩, ⟨⟨true,259⟩,⟨false,31⟩⟩], [
        ⟨⟨false,5723598974960⟩,⟨false,5725143208680⟩⟩,
        ⟨⟨true,509765106310⟩,⟨true,509289184670⟩⟩,
        ⟨⟨false,48335568675⟩,⟨false,48409578041⟩⟩, ⟨⟨true,4800488532⟩,⟨true,4790427512⟩⟩,
        ⟨⟨false,489163108⟩,⟨false,490465097⟩⟩, ⟨⟨true,51198147⟩,⟨true,51033453⟩⟩,
        ⟨⟨false,5410431⟩,⟨false,5431148⟩⟩, ⟨⟨true,583482⟩,⟨true,580711⟩⟩,
        ⟨⟨false,62853⟩,⟨false,63427⟩⟩, ⟨⟨true,7077⟩,⟨true,6757⟩⟩,
        ⟨⟨false,636⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5964975606665⟩,⟨false,5966544546156⟩⟩, [
        ⟨⟨false,5940769215682⟩,⟨false,5942357092048⟩⟩,
        ⟨⟨true,513173960467⟩,⟨true,512683225495⟩⟩,
        ⟨⟨false,48234522964⟩,⟨false,48309128231⟩⟩, ⟨⟨true,4778657456⟩,⟨true,4768596878⟩⟩,
        ⟨⟨false,486557741⟩,⟨false,487856133⟩⟩, ⟨⟨true,50910206⟩,⟨true,50746107⟩⟩,
        ⟨⟨false,5379050⟩,⟨false,5399725⟩⟩, ⟨⟨true,580071⟩,⟨true,577255⟩⟩,
        ⟨⟨false,62454⟩,⟨false,63081⟩⟩, ⟨⟨true,7070⟩,⟨true,6696⟩⟩,
        ⟨⟨false,613⟩,⟨false,958⟩⟩, ⟨⟨true,291⟩,⟨false,47⟩⟩], [
        ⟨⟨false,5964975606665⟩,⟨false,5966544546156⟩⟩,
        ⟨⟨true,515567005099⟩,⟨true,515076536971⟩⟩,
        ⟨⟨false,48478738736⟩,⟨false,48553468995⟩⟩, ⟨⟨true,4804158183⟩,⟨true,4794069204⟩⟩,
        ⟨⟨false,489257979⟩,⟨false,490560990⟩⟩, ⟨⟨true,51200724⟩,⟨true,51035954⟩⟩,
        ⟨⟨false,5410475⟩,⟨false,5431240⟩⟩, ⟨⟨true,583514⟩,⟨true,580695⟩⟩,
        ⟨⟨false,62837⟩,⟨false,63459⟩⟩, ⟨⟨true,7109⟩,⟨true,6741⟩⟩,
        ⟨⟨false,620⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6131759392719⟩,⟨false,6133339095645⟩⟩, [
        ⟨⟨false,6107544574206⟩,⟨false,6109143278224⟩⟩,
        ⟨⟨true,514690605186⟩,⟨true,514190131516⟩⟩,
        ⟨⟨false,48251212558⟩,⟨false,48326019014⟩⟩, ⟨⟨true,4778865703⟩,⟨true,4768801442⟩⟩,
        ⟨⟨false,486560380⟩,⟨false,487858873⟩⟩, ⟨⟨true,50910270⟩,⟨true,50746122⟩⟩,
        ⟨⟨false,5379034⟩,⟨false,5399757⟩⟩, ⟨⟨true,580103⟩,⟨true,577239⟩⟩,
        ⟨⟨false,62438⟩,⟨false,63113⟩⟩, ⟨⟨true,7102⟩,⟨true,6680⟩⟩,
        ⟨⟨false,597⟩,⟨false,990⟩⟩, ⟨⟨true,323⟩,⟨false,63⟩⟩], [
        ⟨⟨false,6131759392719⟩,⟨false,6133339095645⟩⟩,
        ⟨⟨true,517083753007⟩,⟨true,516583546217⟩⟩,
        ⟨⟨false,48495429672⟩,⟨false,48570361125⟩⟩, ⟨⟨true,4804366447⟩,⟨true,4794273785⟩⟩,
        ⟨⟨false,489260618⟩,⟨false,490563730⟩⟩, ⟨⟨true,51200788⟩,⟨true,51035969⟩⟩,
        ⟨⟨false,5410459⟩,⟨false,5431272⟩⟩, ⟨⟨true,583546⟩,⟨true,580679⟩⟩,
        ⟨⟨false,62821⟩,⟨false,63491⟩⟩, ⟨⟨true,7141⟩,⟨true,6725⟩⟩,
        ⟨⟨false,604⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6246042678503⟩,⟨false,6247629713970⟩⟩, [
        ⟨⟨false,6221824758590⟩,⟨false,6223430826826⟩⟩,
        ⟨⟨true,514014633727⟩,⟨true,513507560030⟩⟩,
        ⟨⟨false,48257339711⟩,⟨false,48332233802⟩⟩, ⟨⟨true,4778803078⟩,⟨true,4768737501⟩⟩,
        ⟨⟨false,486561048⟩,⟨false,487859603⟩⟩, ⟨⟨true,50910283⟩,⟨true,50746087⟩⟩,
        ⟨⟨false,5379018⟩,⟨false,5399789⟩⟩, ⟨⟨true,580120⟩,⟨true,577208⟩⟩,
        ⟨⟨false,62422⟩,⟨false,63145⟩⟩, ⟨⟨true,7119⟩,⟨true,6649⟩⟩,
        ⟨⟨false,581⟩,⟨false,1022⟩⟩, ⟨⟨true,340⟩,⟨false,94⟩⟩], [
        ⟨⟨false,6246042678503⟩,⟨false,6247629713970⟩⟩,
        ⟨⟨true,516407749758⟩,⟨true,515900943236⟩⟩,
        ⟨⟨false,48501557171⟩,⟨false,48576576261⟩⟩, ⟨⟨true,4804303819⟩,⟨true,4794209840⟩⟩,
        ⟨⟨false,489261286⟩,⟨false,490564460⟩⟩, ⟨⟨true,51200801⟩,⟨true,51035934⟩⟩,
        ⟨⟨false,5410443⟩,⟨false,5431304⟩⟩, ⟨⟨true,583563⟩,⟨true,580648⟩⟩,
        ⟨⟨false,62805⟩,⟨false,63523⟩⟩, ⟨⟨true,7158⟩,⟨true,6694⟩⟩,
        ⟨⟨false,588⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6323699707063⟩,⟨false,6325295005577⟩⟩, [
        ⟨⟨false,6299463858769⟩,⟨false,6301078277361⟩⟩,
        ⟨⟨true,512384915455⟩,⟨true,511873307876⟩⟩,
        ⟨⟨false,48293013569⟩,⟨false,48368089290⟩⟩, ⟨⟨true,4777992160⟩,⟨true,4767920276⟩⟩,
        ⟨⟨false,486580087⟩,⟨false,487878871⟩⟩, ⟨⟨true,50909846⟩,⟨true,50745597⟩⟩,
        ⟨⟨false,5379008⟩,⟨false,5399827⟩⟩, ⟨⟨true,580136⟩,⟨true,577176⟩⟩,
        ⟨⟨false,62406⟩,⟨false,63177⟩⟩, ⟨⟨true,7135⟩,⟨true,6617⟩⟩,
        ⟨⟨false,565⟩,⟨false,1054⟩⟩, ⟨⟨true,356⟩,⟨false,126⟩⟩], [
        ⟨⟨false,6323699707063⟩,⟨false,6325295005577⟩⟩,
        ⟨⟨true,514777623824⟩,⟨true,514266284564⟩⟩,
        ⟨⟨false,48537240611⟩,⟨false,48612441324⟩⟩, ⟨⟨true,4803492672⟩,⟨true,4793392389⟩⟩,
        ⟨⟨false,489280332⟩,⟨false,490583733⟩⟩, ⟨⟨true,51200363⟩,⟨true,51035444⟩⟩,
        ⟨⟨false,5410433⟩,⟨false,5431342⟩⟩, ⟨⟨true,583579⟩,⟨true,580616⟩⟩,
        ⟨⟨false,62789⟩,⟨false,63555⟩⟩, ⟨⟨true,7174⟩,⟨true,6662⟩⟩,
        ⟨⟨false,572⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6376030481894⟩,⟨false,6377633575600⟩⟩, [
        ⟨⟨false,6351759880467⟩,⟨false,6353382195453⟩⟩,
        ⟨⟨true,510495280691⟩,⟨true,509980523941⟩⟩,
        ⟨⟨false,48362285942⟩,⟨false,48437578383⟩⟩, ⟨⟨true,4775416778⟩,⟨true,4765333072⟩⟩,
        ⟨⟨false,486677109⟩,⟨false,487976525⟩⟩, ⟨⟨true,50906166⟩,⟨true,50741842⟩⟩,
        ⟨⟨false,5379127⟩,⟨false,5399996⟩⟩, ⟨⟨true,580152⟩,⟨true,577144⟩⟩,
        ⟨⟨false,62390⟩,⟨false,63209⟩⟩, ⟨⟨true,7151⟩,⟨true,6585⟩⟩,
        ⟨⟨false,549⟩,⟨false,1086⟩⟩, ⟨⟨true,372⟩,⟨false,158⟩⟩], [
        ⟨⟨false,6376030481894⟩,⟨false,6377633575600⟩⟩,
        ⟨⟨true,512886697028⟩,⟨true,512372210444⟩⟩,
        ⟨⟨false,48606561676⟩,⟨false,48681979099⟩⟩, ⟨⟨true,4800915433⟩,⟨true,4790803325⟩⟩,
        ⟨⟨false,489377424⟩,⟨false,490681461⟩⟩, ⟨⟨true,51196680⟩,⟨true,51031687⟩⟩,
        ⟨⟨false,5410552⟩,⟨false,5431511⟩⟩, ⟨⟨true,583595⟩,⟨true,580584⟩⟩,
        ⟨⟨false,62773⟩,⟨false,63587⟩⟩, ⟨⟨true,7190⟩,⟨true,6630⟩⟩,
        ⟨⟨false,556⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6411001792337⟩,⟨false,6412611594512⟩⟩, [
        ⟨⟨false,6386684695283⟩,⟨false,6388313812118⟩⟩,
        ⟨⟨true,508702176946⟩,⟨true,508185211736⟩⟩,
        ⟨⟨false,48455013604⟩,⟨false,48530519494⟩⟩, ⟨⟨true,4770586901⟩,⟨true,4760487190⟩⟩,
        ⟨⟨false,486930436⟩,⟨false,488230990⟩⟩, ⟨⟨true,50892810⟩,⟨true,50728367⟩⟩,
        ⟨⟨false,5379814⟩,⟨false,5400737⟩⟩, ⟨⟨true,580137⟩,⟨true,577081⟩⟩,
        ⟨⟨false,62374⟩,⟨false,63241⟩⟩, ⟨⟨true,7167⟩,⟨true,6553⟩⟩,
        ⟨⟨false,533⟩,⟨false,1118⟩⟩, ⟨⟨true,388⟩,⟨false,190⟩⟩], [
        ⟨⟨false,6411001792337⟩,⟨false,6412611594512⟩⟩,
        ⟨⟨true,511091171586⟩,⟨true,510574478710⟩⟩,
        ⟨⟨false,48699416371⟩,⟨false,48775047250⟩⟩, ⟨⟨true,4796078846⟩,⟨true,4785950725⟩⟩,
        ⟨⟨false,489631108⟩,⟨false,490936284⟩⟩, ⟨⟨true,51183303⟩,⟨true,51018193⟩⟩,
        ⟨⟨false,5411240⟩,⟨false,5432254⟩⟩, ⟨⟨true,583580⟩,⟨true,580521⟩⟩,
        ⟨⟨false,62757⟩,⟨false,63619⟩⟩, ⟨⟨true,7206⟩,⟨true,6598⟩⟩,
        ⟨⟨false,540⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6434178139726⟩,⟨false,6435793388538⟩⟩, [
        ⟨⟨false,6409809367641⟩,⟨false,6411444007613⟩⟩,
        ⟨⟨true,507161717241⟩,⟨true,506643191943⟩⟩,
        ⟨⟨false,48558074484⟩,⟨false,48633771521⟩⟩, ⟨⟨true,4763661866⟩,⟨true,4753543716⟩⟩,
        ⟨⟨false,487397741⟩,⟨false,488699941⟩⟩, ⟨⟨true,50861164⟩,⟨true,50696539⟩⟩,
        ⟨⟨false,5381943⟩,⟨false,5402927⟩⟩, ⟨⟨true,580015⟩,⟨true,576910⟩⟩,
        ⟨⟨false,62360⟩,⟨false,63275⟩⟩, ⟨⟨true,7183⟩,⟨true,6521⟩⟩,
        ⟨⟨false,517⟩,⟨false,1150⟩⟩, ⟨⟨true,404⟩,⟨false,222⟩⟩], [
        ⟨⟨false,6434178139726⟩,⟨false,6435793388538⟩⟩,
        ⟨⟨true,509547239743⟩,⟨true,509028988865⟩⟩,
        ⟨⟨false,48802711564⟩,⟨false,48878533632⟩⟩, ⟨⟨true,4789137932⟩,⟨true,4778991357⟩⟩,
        ⟨⟨false,490099492⟩,⟨false,491406317⟩⟩, ⟨⟨true,51151582⟩,⟨true,50986292⟩⟩,
        ⟨⟨false,5413378⟩,⟨false,5434449⟩⟩, ⟨⟨true,583457⟩,⟨true,580350⟩⟩,
        ⟨⟨false,62743⟩,⟨false,63653⟩⟩, ⟨⟨true,7222⟩,⟨true,6566⟩⟩,
        ⟨⟨false,524⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6449410121823⟩,⟨false,6451029612762⟩⟩, [
        ⟨⟨false,6424990068093⟩,⟨false,6426629007981⟩⟩,
        ⟨⟨true,505917611925⟩,⟨true,505397968434⟩⟩,
        ⟨⟨false,48660324424⟩,⟨false,48736183361⟩⟩, ⟨⟨true,4755233824⟩,⟨true,4745096674⟩⟩,
        ⟨⟨false,488094426⟩,⟨false,489398674⟩⟩, ⟨⟨true,50803430⟩,⟨true,50638555⟩⟩,
        ⟨⟨false,5386719⟩,⟨false,5407773⟩⟩, ⟨⟨true,579638⟩,⟨true,576484⟩⟩,
        ⟨⟨false,62370⟩,⟨false,63333⟩⟩, ⟨⟨true,7199⟩,⟨true,6489⟩⟩,
        ⟨⟨false,501⟩,⟨false,1182⟩⟩, ⟨⟨true,420⟩,⟨false,254⟩⟩], [
        ⟨⟨false,6449410121823⟩,⟨false,6451029612762⟩⟩,
        ⟨⟨true,508298907432⟩,⟨true,507779540333⟩⟩,
        ⟨⟨false,48905310919⟩,⟨false,48981294969⟩⟩, ⟨⟨true,4780680923⟩,⟨true,4770515324⟩⟩,
        ⟨⟨false,490798587⟩,⟨false,492107462⟩⟩, ⟨⟨true,51093649⟩,⟨true,50928109⟩⟩,
        ⟨⟨false,5418172⟩,⟨false,5439310⟩⟩, ⟨⟨true,583080⟩,⟨true,579923⟩⟩,
        ⟨⟨false,62753⟩,⟨false,63711⟩⟩, ⟨⟨true,7238⟩,⟨true,6534⟩⟩,
        ⟨⟨false,508⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6459337765737⟩,⟨false,6460960456434⟩⟩, [
        ⟨⟨false,6434870627311⟩,⟨false,6436512807851⟩⟩,
        ⟨⟨true,504955702220⟩,⟨true,504435244611⟩⟩,
        ⟨⟨false,48754161566⟩,⟨false,48830152679⟩⟩, ⟨⟨true,4746060848⟩,⟨true,4735905502⟩⟩,
        ⟨⟨false,488992974⟩,⟨false,490299522⟩⟩, ⟨⟨true,50715253⟩,⟨true,50550058⟩⟩,
        ⟨⟨false,5395371⟩,⟨false,5416505⟩⟩, ⟨⟨true,578808⟩,⟨true,575603⟩⟩,
        ⟨⟨false,62431⟩,⟨false,63442⟩⟩, ⟨⟨true,7215⟩,⟨true,6457⟩⟩,
        ⟨⟨false,485⟩,⟨false,1214⟩⟩, ⟨⟨true,436⟩,⟨false,286⟩⟩], [
        ⟨⟨false,6459337765737⟩,⟨false,6460960456434⟩⟩,
        ⟨⟨true,507332394894⟩,⟨true,506812215155⟩⟩,
        ⟨⟨false,48999598936⟩,⟨false,49075715285⟩⟩, ⟨⟨true,4771463690⟩,⟨true,4761279856⟩⟩,
        ⟨⟨false,491701489⟩,⟨false,493012671⟩⟩, ⟨⟨true,51005041⟩,⟨true,50839183⟩⟩,
        ⟨⟨false,5426866⟩,⟨false,5448083⟩⟩, ⟨⟨true,582247⟩,⟨true,579037⟩⟩,
        ⟨⟨false,62814⟩,⟨false,63820⟩⟩, ⟨⟨true,7254⟩,⟨true,6502⟩⟩,
        ⟨⟨false,492⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6465754503691⟩,⟨false,6467379545650⟩⟩, [
        ⟨⟨false,6441246556669⟩,⟨false,6442891115696⟩⟩,
        ⟨⟨true,504236387877⟩,⟨true,503715339872⟩⟩,
        ⟨⟨false,48835437593⟩,⟨false,48911533661⟩⟩, ⟨⟨true,4736863270⟩,⟨true,4726691413⟩⟩,
        ⟨⟨false,490035421⟩,⟨false,491344388⟩⟩, ⟨⟨true,50596934⟩,⟨true,50431373⟩⟩,
        ⟨⟨false,5408802⟩,⟨false,5430025⟩⟩, ⟨⟨true,577301⟩,⟨true,574040⟩⟩,
        ⟨⟨false,62581⟩,⟨false,63640⟩⟩, ⟨⟨true,7219⟩,⟨true,6413⟩⟩,
        ⟨⟨false,469⟩,⟨false,1246⟩⟩, ⟨⟨true,452⟩,⟨false,318⟩⟩], [
        ⟨⟨false,6465754503691⟩,⟨false,6467379545650⟩⟩,
        ⟨⟨true,506608462337⟩,⟨true,506087693112⟩⟩,
        ⟨⟨false,49081398391⟩,⟨false,49157619872⟩⟩, ⟨⟨true,4762206693⟩,⟨true,4752006301⟩⟩,
        ⟨⟨false,492750693⟩,⟨false,494064302⟩⟩, ⟨⟨true,50885955⟩,⟨true,50719727⟩⟩,
        ⟨⟨false,5440384⟩,⟨false,5461694⟩⟩, ⟨⟨true,580729⟩,⟨true,577467⟩⟩,
        ⟨⟨false,62965⟩,⟨false,64022⟩⟩, ⟨⟨true,7258⟩,⟨true,6458⟩⟩,
        ⟨⟨false,476⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
        ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

private theorem stepA240 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA224 (grid.drop 240) = accA240 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA240 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    joinBand grid 112 stepA112 <|
    joinBand grid 128 stepA128 <|
    joinBand grid 144 stepA144 <|
    joinBand grid 160 stepA160 <|
    joinBand grid 176 stepA176 <|
    joinBand grid 192 stepA192 <|
    joinBand grid 208 stepA208 <|
    joinBand grid 224 stepA224 <|
    stepA240

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,4974292035707⟩,⟨false,4980281252653⟩⟩, [
        ⟨⟨false,4945539650875⟩,⟨false,4951534157701⟩⟩,
        ⟨⟨true,532814007195⟩,⟨true,531754926602⟩⟩,
        ⟨⟨false,57252616808⟩,⟨false,57411885045⟩⟩, ⟨⟨true,6194589733⟩,⟨true,6172475153⟩⟩,
        ⟨⟨false,666341553⟩,⟨false,669269844⟩⟩, ⟨⟨true,72403674⟩,⟨true,72027847⟩⟩,
        ⟨⟨false,7795807⟩,⟨false,7843018⟩⟩, ⟨⟨true,850684⟩,⟨true,844816⟩⟩,
        ⟨⟨false,91649⟩,⟨false,92398⟩⟩, ⟨⟨true,10068⟩,⟨true,9935⟩⟩,
        ⟨⟨false,1056⟩,⟨false,1117⟩⟩, ⟨⟨true,145⟩,⟨true,93⟩⟩], [
        ⟨⟨false,4974292035707⟩,⟨false,4980281252653⟩⟩,
        ⟨⟨true,535915767293⟩,⟨true,534854779601⟩⟩,
        ⟨⟨false,57587259926⟩,⟨false,57747005022⟩⟩, ⟨⟨true,6230844312⟩,⟨true,6208648506⟩⟩,
        ⟨⟨false,670256748⟩,⟨false,673197090⟩⟩, ⟨⟨true,72829630⟩,⟨true,72452143⟩⟩,
        ⟨⟨false,7841845⟩,⟨false,7889275⟩⟩, ⟨⟨true,855711⟩,⟨true,849821⟩⟩,
        ⟨⟨false,92194⟩,⟨false,92947⟩⟩, ⟨⟨true,10128⟩,⟨true,9996⟩⟩,
        ⟨⟨false,1065⟩,⟨false,1126⟩⟩, ⟨⟨true,146⟩,⟨true,93⟩⟩, ⟨⟨true,13⟩,⟨false,39⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8144939536182⟩,⟨false,8154274309289⟩⟩, [
        ⟨⟨false,8102257007149⟩,⟨false,8111603217535⟩⟩,
        ⟨⟨true,829105747635⟩,⟨true,827481593416⟩⟩,
        ⟨⟨false,85006621543⟩,⟨false,85242868389⟩⟩, ⟨⟨true,8813460691⟩,⟨true,8781821058⟩⟩,
        ⟨⟨false,912093760⟩,⟨false,916138090⟩⟩, ⟨⟨true,95715155⟩,⟨true,95213021⟩⟩,
        ⟨⟨false,9986867⟩,⟨false,10048061⟩⟩, ⟨⟨true,1059623⟩,⟨true,1052204⟩⟩,
        ⟨⟨false,111298⟩,⟨false,112246⟩⟩, ⟨⟨true,11976⟩,⟨true,11776⟩⟩,
        ⟨⟨false,1208⟩,⟨false,1322⟩⟩, ⟨⟨true,187⟩,⟨true,84⟩⟩], [
        ⟨⟨false,8144939536182⟩,⟨false,8154274309289⟩⟩,
        ⟨⟨true,833517754596⟩,⟨true,831891124969⟩⟩,
        ⟨⟨false,85464613100⟩,⟨false,85701499976⟩⟩, ⟨⟨true,8861378412⟩,⟨true,8829631649⟩⟩,
        ⟨⟨false,917108720⟩,⟨false,921168559⟩⟩, ⟨⟨true,96245639⟩,⟨true,95741421⟩⟩,
        ⟨⟨false,10042777⟩,⟨false,10104235⟩⟩, ⟨⟨true,1065596⟩,⟨true,1058147⟩⟩,
        ⟨⟨false,111931⟩,⟨false,112882⟩⟩, ⟨⟨true,12043⟩,⟨true,11848⟩⟩,
        ⟨⟨false,1218⟩,⟨false,1332⟩⟩, ⟨⟨true,188⟩,⟨true,84⟩⟩, ⟨⟨true,29⟩,⟨false,71⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10149340107222⟩,⟨false,10160491593845⟩⟩, [
        ⟨⟨false,10100264397528⟩,⟨false,10111432049054⟩⟩,
        ⟨⟨true,988766200176⟩,⟨true,986846146762⟩⟩,
        ⟨⟨false,97749703430⟩,⟨false,98021890271⟩⟩, ⟨⟨true,9838821170⟩,⟨true,9803297162⟩⟩,
        ⟨⟨false,994172938⟩,⟨false,998611600⟩⟩, ⟨⟨true,102364669⟩,⟨true,101823996⟩⟩,
        ⟨⟨false,10520559⟩,⟨false,10585450⟩⟩, ⟨⟨true,1103165⟩,⟨true,1095372⟩⟩,
        ⟨⟨false,114776⟩,⟨false,115802⟩⟩, ⟨⟨true,12288⟩,⟨true,12037⟩⟩,
        ⟨⟨false,1206⟩,⟨false,1369⟩⟩, ⟨⟨true,219⟩,⟨true,68⟩⟩], [
        ⟨⟨false,10149340107222⟩,⟨false,10160491593845⟩⟩,
        ⟨⟨true,993690807228⟩,⟨true,991768154304⟩⟩,
        ⟨⟨false,98248874504⟩,⟨false,98521752523⟩⟩, ⟨⟨true,9890063176⟩,⟨true,9854424541⟩⟩,
        ⟨⟨false,999455665⟩,⟨false,1003910720⟩⟩, ⟨⟨true,102916910⟩,⟨true,102374065⟩⟩,
        ⟨⟨false,10578225⟩,⟨false,10643389⟩⟩, ⟨⟨true,1109280⟩,⟨true,1101458⟩⟩,
        ⟨⟨false,115420⟩,⟨false,116450⟩⟩, ⟨⟨true,12356⟩,⟨true,12109⟩⟩,
        ⟨⟨false,1216⟩,⟨false,1381⟩⟩, ⟨⟨true,220⟩,⟨true,68⟩⟩, ⟨⟨true,45⟩,⟨false,103⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11406067108678⟩,⟨false,11418170725359⟩⟩, [
        ⟨⟨false,11354261160854⟩,⟨false,11366383972703⟩⟩,
        ⟨⟨true,1071384451108⟩,⟨true,1069311867970⟩⟩,
        ⟨⟨false,103193072742⟩,⟨false,103481392406⟩⟩,
        ⟨⟨true,10200917314⟩,⟨true,10163913156⟩⟩, ⟨⟨false,1018148265⟩,⟨false,1022713355⟩⟩,
        ⟨⟨true,103974517⟩,⟨true,103423473⟩⟩, ⟨⟨false,10627606⟩,⟨false,10693354⟩⟩,
        ⟨⟨true,1110440⟩,⟨true,1102542⟩⟩, ⟨⟨false,115236⟩,⟨false,116313⟩⟩,
        ⟨⟨true,12346⟩,⟨true,12045⟩⟩, ⟨⟨false,1190⟩,⟨false,1401⟩⟩, ⟨⟨true,251⟩,⟨true,52⟩⟩], [
        ⟨⟨false,11406067108678⟩,⟨false,11418170725359⟩⟩,
        ⟨⟨true,1076489939518⟩,⟨true,1074414751058⟩⟩,
        ⟨⟨false,103704269287⟩,⟨false,103993294553⟩⟩,
        ⟨⟨true,10252963511⟩,⟨true,10215842809⟩⟩, ⟨⟨false,1023484693⟩,⟨false,1028066372⟩⟩,
        ⟨⟨true,104530388⟩,⟨true,103977143⟩⟩, ⟨⟨false,10685515⟩,⟨false,10751538⟩⟩,
        ⟨⟨true,1116570⟩,⟨true,1108644⟩⟩, ⟨⟨false,115881⟩,⟨false,116964⟩⟩,
        ⟨⟨true,12414⟩,⟨true,12117⟩⟩, ⟨⟨false,1200⟩,⟨false,1413⟩⟩, ⟨⟨true,252⟩,⟨true,52⟩⟩,
        ⟨⟨true,61⟩,⟨false,135⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12187545989711⟩,⟨false,12200125494004⟩⟩, [
        ⟨⟨false,12134688055578⟩,⟨false,12147288435354⟩⟩,
        ⟨⟨true,1111797370465⟩,⟨true,1109647273122⟩⟩,
        ⟨⟨false,105290487706⟩,⟨false,105585669055⟩⟩,
        ⟨⟨true,10311138043⟩,⟨true,10273622430⟩⟩, ⟨⟨false,1023919460⟩,⟨false,1028519740⟩⟩,
        ⟨⟨true,104282088⟩,⟨true,103728698⟩⟩, ⟨⟨false,10643818⟩,⟨false,10709748⟩⟩,
        ⟨⟨true,1111340⟩,⟨true,1103385⟩⟩, ⟨⟨false,115258⟩,⟨false,116384⟩⟩,
        ⟨⟨true,12378⟩,⟨true,12029⟩⟩, ⟨⟨false,1174⟩,⟨false,1433⟩⟩, ⟨⟨true,283⟩,⟨true,36⟩⟩], [
        ⟨⟨false,12187545989711⟩,⟨false,12200125494004⟩⟩,
        ⟨⟨true,1116957874068⟩,⟨true,1114805182423⟩⟩,
        ⟨⟨false,105804578888⟩,⟨false,106100469412⟩⟩,
        ⟨⟨true,10363337750⟩,⟨true,10325705187⟩⟩, ⟨⟨false,1029264028⟩,⟨false,1033880932⟩⟩,
        ⟨⟨true,104838396⟩,⟨true,104282805⟩⟩, ⟨⟨false,10701749⟩,⟨false,10767953⟩⟩,
        ⟨⟨true,1117470⟩,⟨true,1109488⟩⟩, ⟨⟨false,115903⟩,⟨false,117035⟩⟩,
        ⟨⟨true,12446⟩,⟨true,12101⟩⟩, ⟨⟨false,1184⟩,⟨false,1445⟩⟩, ⟨⟨true,284⟩,⟨true,36⟩⟩,
        ⟨⟨true,77⟩,⟨false,167⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12669508675792⟩,⟨false,12682310054152⟩⟩, [
        ⟨⟨false,12616306454450⟩,⟨false,12629129508276⟩⟩,
        ⟨⟨true,1129909867380⟩,⟨true,1127720681902⟩⟩,
        ⟨⟨false,105976657810⟩,⟨false,106274535770⟩⟩,
        ⟨⟨true,10337629695⟩,⟨true,10299962222⟩⟩, ⟨⟨false,1024941032⟩,⟨false,1029549179⟩⟩,
        ⟨⟨true,104322492⟩,⟨true,103768687⟩⟩, ⟨⟨false,10645377⟩,⟨false,10711367⟩⟩,
        ⟨⟨true,1111428⟩,⟨true,1103424⟩⟩, ⟨⟨false,115242⟩,⟨false,116416⟩⟩,
        ⟨⟨true,12410⟩,⟨true,12013⟩⟩, ⟨⟨false,1158⟩,⟨false,1465⟩⟩, ⟨⟨true,315⟩,⟨true,20⟩⟩], [
        ⟨⟨false,12669508675792⟩,⟨false,12682310054152⟩⟩,
        ⟨⟨true,1135083580785⟩,⟨true,1132891807092⟩⟩,
        ⟨⟨false,106491261566⟩,⟨false,106789849451⟩⟩,
        ⟨⟨true,10389849543⟩,⟨true,10352065049⟩⟩, ⟨⟨false,1030286396⟩,⟨false,1034911167⟩⟩,
        ⟨⟨true,104878833⟩,⟨true,104322825⟩⟩, ⟨⟨false,10703309⟩,⟨false,10769574⟩⟩,
        ⟨⟨true,1117558⟩,⟨true,1109527⟩⟩, ⟨⟨false,115887⟩,⟨false,117067⟩⟩,
        ⟨⟨true,12478⟩,⟨true,12085⟩⟩, ⟨⟨false,1168⟩,⟨false,1477⟩⟩, ⟨⟨true,316⟩,⟨true,20⟩⟩,
        ⟨⟨true,93⟩,⟨false,199⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12964310017472⟩,⟨false,12977203320635⟩⟩, [
        ⟨⟨false,12911025011795⟩,⟨false,12923940293917⟩⟩,
        ⟨⟨true,1136793815734⟩,⟨true,1134584832569⟩⟩,
        ⟨⟨false,106141437981⟩,⟨false,106440234582⟩⟩,
        ⟨⟨true,10341726796⟩,⟨true,10304025210⟩⟩, ⟨⟨false,1025043536⟩,⟨false,1029652879⟩⟩,
        ⟨⟨true,104325187⟩,⟨true,103771305⟩⟩, ⟨⟨false,10645421⟩,⟨false,10711461⟩⟩,
        ⟨⟨true,1111460⟩,⟨true,1103408⟩⟩, ⟨⟨false,115226⟩,⟨false,116448⟩⟩,
        ⟨⟨true,12442⟩,⟨true,11997⟩⟩, ⟨⟨false,1142⟩,⟨false,1497⟩⟩, ⟨⟨true,347⟩,⟨true,4⟩⟩], [
        ⟨⟨false,12964310017472⟩,⟨false,12977203320635⟩⟩,
        ⟨⟨true,1141969568756⟩,⟨true,1139757998827⟩⟩,
        ⟨⟨false,106656093232⟩,⟨false,106955599887⟩⟩,
        ⟨⟨true,10393947972⟩,⟨true,10356129363⟩⟩, ⟨⟨false,1030388936⟩,⟨false,1035014900⟩⟩,
        ⟨⟨true,104881529⟩,⟨true,104325445⟩⟩, ⟨⟨false,10703353⟩,⟨false,10769668⟩⟩,
        ⟨⟨true,1117590⟩,⟨true,1109511⟩⟩, ⟨⟨false,115871⟩,⟨false,117099⟩⟩,
        ⟨⟨true,12510⟩,⟨true,12069⟩⟩, ⟨⟨false,1152⟩,⟨false,1509⟩⟩, ⟨⟨true,348⟩,⟨true,4⟩⟩,
        ⟨⟨true,109⟩,⟨false,231⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13143150306771⟩,⟨false,13156072823536⟩⟩, [
        ⟨⟨false,13089856506630⟩,⟨false,13102801064963⟩⟩,
        ⟨⟨true,1138409358094⟩,⟨true,1136190110868⟩⟩,
        ⟨⟨false,106158858719⟩,⟨false,106457865218⟩⟩,
        ⟨⟨true,10341938756⟩,⟨true,10304233405⟩⟩, ⟨⟨false,1025046147⟩,⟨false,1029655593⟩⟩,
        ⟨⟨true,104325250⟩,⟨true,103771319⟩⟩, ⟨⟨false,10645405⟩,⟨false,10711493⟩⟩,
        ⟨⟨true,1111492⟩,⟨true,1103392⟩⟩, ⟨⟨false,115210⟩,⟨false,116480⟩⟩,
        ⟨⟨true,12474⟩,⟨true,11981⟩⟩, ⟨⟨false,1126⟩,⟨false,1529⟩⟩, ⟨⟨true,379⟩,⟨false,12⟩⟩], [
        ⟨⟨false,13143150306771⟩,⟨false,13156072823536⟩⟩,
        ⟨⟨true,1143585216155⟩,⟨true,1141363382168⟩⟩,
        ⟨⟨false,106673515292⟩,⟨false,106973231861⟩⟩,
        ⟨⟨true,10394159950⟩,⟨true,10356337575⟩⟩, ⟨⟨false,1030391547⟩,⟨false,1035017614⟩⟩,
        ⟨⟨true,104881592⟩,⟨true,104325459⟩⟩, ⟨⟨false,10703337⟩,⟨false,10769700⟩⟩,
        ⟨⟨true,1117622⟩,⟨true,1109495⟩⟩, ⟨⟨false,115855⟩,⟨false,117131⟩⟩,
        ⟨⟨true,12542⟩,⟨true,12053⟩⟩, ⟨⟨false,1136⟩,⟨false,1541⟩⟩, ⟨⟨true,380⟩,⟨false,12⟩⟩,
        ⟨⟨true,125⟩,⟨false,263⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13250745020436⟩,⟨false,13263684112482⟩⟩, [
        ⟨⟨false,13197448725200⟩,⟨false,13210409884853⟩⟩,
        ⟨⟨true,1137832454026⟩,⟨true,1135607221503⟩⟩,
        ⟨⟨false,106163786809⟩,⟨false,106462865226⟩⟩,
        ⟨⟨true,10341891322⟩,⟨true,10304184953⟩⟩, ⟨⟨false,1025046620⟩,⟨false,1029656122⟩⟩,
        ⟨⟨true,104325265⟩,⟨true,103771286⟩⟩, ⟨⟨false,10645389⟩,⟨false,10711525⟩⟩,
        ⟨⟨true,1111509⟩,⟨true,1103361⟩⟩, ⟨⟨false,115194⟩,⟨false,116512⟩⟩,
        ⟨⟨true,12491⟩,⟨true,11950⟩⟩, ⟨⟨false,1110⟩,⟨false,1561⟩⟩, ⟨⟨true,396⟩,⟨false,43⟩⟩], [
        ⟨⟨false,13250745020436⟩,⟨false,13263684112482⟩⟩,
        ⟨⟨true,1143008288004⟩,⟨true,1140780468942⟩⟩,
        ⟨⟨false,106678443634⟩,⟨false,106978232119⟩⟩,
        ⟨⟨true,10394112513⟩,⟨true,10356289119⟩⟩, ⟨⟨false,1030392020⟩,⟨false,1035018143⟩⟩,
        ⟨⟨true,104881607⟩,⟨true,104325426⟩⟩, ⟨⟨false,10703321⟩,⟨false,10769732⟩⟩,
        ⟨⟨true,1117639⟩,⟨true,1109464⟩⟩, ⟨⟨false,115839⟩,⟨false,117163⟩⟩,
        ⟨⟨true,12559⟩,⟨true,12022⟩⟩, ⟨⟨false,1120⟩,⟨false,1573⟩⟩, ⟨⟨true,397⟩,⟨false,43⟩⟩,
        ⟨⟨true,141⟩,⟨false,295⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13314939845017⟩,⟨false,13327898981844⟩⟩, [
        ⟨⟨false,13261630300314⟩,⟨false,13274611572658⟩⟩,
        ⟨⟨true,1136559590485⟩,⟨true,1134330333911⟩⟩,
        ⟨⟨false,106190140122⟩,⟨false,106489367639⟩⟩,
        ⟨⟨true,10341323981⟩,⟨true,10303612829⟩⟩, ⟨⟨false,1025059245⟩,⟨false,1029668923⟩⟩,
        ⟨⟨true,104324999⟩,⟨true,103770969⟩⟩, ⟨⟨false,10645375⟩,⟨false,10711559⟩⟩,
        ⟨⟨true,1111525⟩,⟨true,1103329⟩⟩, ⟨⟨false,115178⟩,⟨false,116544⟩⟩,
        ⟨⟨true,12507⟩,⟨true,11918⟩⟩, ⟨⟨false,1094⟩,⟨false,1593⟩⟩, ⟨⟨true,412⟩,⟨false,75⟩⟩], [
        ⟨⟨false,13314939845017⟩,⟨false,13327898981844⟩⟩,
        ⟨⟨true,1141735139177⟩,⟨true,1139503296833⟩⟩,
        ⟨⟨false,106704803306⟩,⟨false,107004740886⟩⟩,
        ⟨⟨true,10393545024⟩,⟨true,10355716848⟩⟩, ⟨⟨false,1030404647⟩,⟨false,1035030946⟩⟩,
        ⟨⟨true,104881341⟩,⟨true,104325109⟩⟩, ⟨⟨false,10703307⟩,⟨false,10769766⟩⟩,
        ⟨⟨true,1117655⟩,⟨true,1109432⟩⟩, ⟨⟨false,115823⟩,⟨false,117195⟩⟩,
        ⟨⟨true,12575⟩,⟨true,11990⟩⟩, ⟨⟨false,1104⟩,⟨false,1605⟩⟩, ⟨⟨true,413⟩,⟨false,75⟩⟩,
        ⟨⟨true,157⟩,⟨false,327⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13352926234884⟩,⟨false,13365903409848⟩⟩, [
        ⟨⟨false,13299593838224⟩,⟨false,13312593218724⟩⟩,
        ⟨⟨true,1135254425679⟩,⟨true,1133022346732⟩⟩,
        ⟨⟨false,106235671354⟩,⟨false,106535075234⟩⟩,
        ⟨⟨true,10339712629⟩,⟨true,10301992625⟩⟩, ⟨⟨false,1025117042⟩,⟨false,1029727175⟩⟩,
        ⟨⟨true,104322921⟩,⟨true,103768825⟩⟩, ⟨⟨false,10645429⟩,⟨false,10711662⟩⟩,
        ⟨⟨true,1111541⟩,⟨true,1103297⟩⟩, ⟨⟨false,115162⟩,⟨false,116576⟩⟩,
        ⟨⟨true,12523⟩,⟨true,11886⟩⟩, ⟨⟨false,1078⟩,⟨false,1625⟩⟩, ⟨⟨true,428⟩,⟨false,107⟩⟩], [
        ⟨⟨false,13352926234884⟩,⟨false,13365903409848⟩⟩,
        ⟨⟨true,1140429165704⟩,⟨true,1138194502017⟩⟩,
        ⟨⟨false,106750363555⟩,⟨false,107050477504⟩⟩,
        ⟨⟨true,10391932617⟩,⟨true,10354095588⟩⟩, ⟨⟨false,1030462481⟩,⟨false,1035089236⟩⟩,
        ⟨⟨true,104879262⟩,⟨true,104322965⟩⟩, ⟨⟨false,10703361⟩,⟨false,10769869⟩⟩,
        ⟨⟨true,1117671⟩,⟨true,1109400⟩⟩, ⟨⟨false,115807⟩,⟨false,117227⟩⟩,
        ⟨⟨true,12591⟩,⟨true,11958⟩⟩, ⟨⟨false,1088⟩,⟨false,1637⟩⟩, ⟨⟨true,429⟩,⟨false,107⟩⟩,
        ⟨⟨true,173⟩,⟨false,359⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13375219565017⟩,⟨false,13388211049653⟩⟩, [
        ⟨⟨false,13321860152841⟩,⟨false,13334873898288⟩⟩,
        ⟨⟨true,1134163309276⟩,⟨true,1131929208401⟩⟩,
        ⟨⟨false,106289528023⟩,⟨false,106589102893⟩⟩,
        ⟨⟨true,10337034868⟩,⟨true,10299302967⟩⟩, ⟨⟨false,1025251118⟩,⟨false,1029862052⟩⟩,
        ⟨⟨true,104316183⟩,⟨true,103761992⟩⟩, ⟨⟨false,10645747⟩,⟨false,10712032⟩⟩,
        ⟨⟨true,1111549⟩,⟨true,1103257⟩⟩, ⟨⟨false,115146⟩,⟨false,116608⟩⟩,
        ⟨⟨true,12539⟩,⟨true,11854⟩⟩, ⟨⟨false,1062⟩,⟨false,1657⟩⟩, ⟨⟨true,444⟩,⟨false,139⟩⟩], [
        ⟨⟨false,13375219565017⟩,⟨false,13388211049653⟩⟩,
        ⟨⟨true,1139336706148⟩,⟨true,1137100021441⟩⟩,
        ⟨⟨false,106804287489⟩,⟨false,107104572464⟩⟩,
        ⟨⟨true,10389251466⟩,⟨true,10351402531⟩⟩, ⟨⟨false,1030596730⟩,⟨false,1035224284⟩⟩,
        ⟨⟨true,104872517⟩,⟨true,104316122⟩⟩, ⟨⟨false,10703679⟩,⟨false,10770240⟩⟩,
        ⟨⟨true,1117679⟩,⟨true,1109360⟩⟩, ⟨⟨false,115791⟩,⟨false,117259⟩⟩,
        ⟨⟨true,12607⟩,⟨true,11926⟩⟩, ⟨⟨false,1072⟩,⟨false,1669⟩⟩, ⟨⟨true,445⟩,⟨false,139⟩⟩,
        ⟨⟨true,189⟩,⟨false,391⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13388195563729⟩,⟨false,13401197602031⟩⟩, [
        ⟨⟨false,13334809680315⟩,⟨false,13347834016374⟩⟩,
        ⟨⟨true,1133338403928⟩,⟨true,1131102828264⟩⟩,
        ⟨⟨false,106342303286⟩,⟨false,106642028986⟩⟩,
        ⟨⟨true,10333643659⟩,⟨true,10295898451⟩⟩, ⟨⟨false,1025469967⟩,⟨false,1030082015⟩⟩,
        ⟨⟨true,104302021⟩,⟨true,103747699⟩⟩, ⟨⟨false,10646647⟩,⟨false,10712985⟩⟩,
        ⟨⟨true,1111512⟩,⟨true,1103172⟩⟩, ⟨⟨false,115130⟩,⟨false,116640⟩⟩,
        ⟨⟨true,12555⟩,⟨true,11822⟩⟩, ⟨⟨false,1046⟩,⟨false,1689⟩⟩, ⟨⟨true,460⟩,⟨false,171⟩⟩], [
        ⟨⟨false,13388195563729⟩,⟨false,13401197602031⟩⟩,
        ⟨⟨true,1138510099783⟩,⟨true,1136271940908⟩⟩,
        ⟨⟨false,106857172529⟩,⟨false,107157608416⟩⟩,
        ⟨⟨true,10385853143⟩,⟨true,10347990888⟩⟩, ⟨⟨false,1030816039⟩,⟨false,1035444711⟩⟩,
        ⟨⟨true,104858323⟩,⟨true,104301798⟩⟩, ⟨⟨false,10704580⟩,⟨false,10771195⟩⟩,
        ⟨⟨true,1117642⟩,⟨true,1109275⟩⟩, ⟨⟨false,115775⟩,⟨false,117291⟩⟩,
        ⟨⟨true,12623⟩,⟨true,11894⟩⟩, ⟨⟨false,1056⟩,⟨false,1701⟩⟩, ⟨⟨true,461⟩,⟨false,171⟩⟩,
        ⟨⟨true,205⟩,⟨false,423⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13395686318147⟩,⟨false,13408695766176⟩⟩, [
        ⟨⟨false,13342277296541⟩,⟨false,13355309063452⟩⟩,
        ⟨⟨true,1132752386116⟩,⟨true,1130515737201⟩⟩,
        ⟨⟨false,106388423584⟩,⟨false,106688274726⟩⟩,
        ⟨⟨true,10330003416⟩,⟨true,10292244921⟩⟩, ⟨⟨false,1025758115⟩,⟨false,1030371506⟩⟩,
        ⟨⟨true,104279168⟩,⟨true,103724673⟩⟩, ⟨⟨false,10648444⟩,⟨false,10714844⟩⟩,
        ⟨⟨true,1111391⟩,⟨true,1103000⟩⟩, ⟨⟨false,115116⟩,⟨false,116674⟩⟩,
        ⟨⟨true,12571⟩,⟨true,11790⟩⟩, ⟨⟨false,1030⟩,⟨false,1721⟩⟩, ⟨⟨true,476⟩,⟨false,203⟩⟩], [
        ⟨⟨false,13395686318147⟩,⟨false,13408695766176⟩⟩,
        ⟨⟨true,1137922255627⟩,⟨true,1135683023564⟩⟩,
        ⟨⟨false,106903437398⟩,⟨false,107203998861⟩⟩,
        ⟨⟨true,10382201422⟩,⟨true,10344325858⟩⟩, ⟨⟨false,1031105102⟩,⟨false,1035735118⟩⟩,
        ⟨⟨true,104835396⟩,⟨true,104278699⟩⟩, ⟨⟨false,10706382⟩,⟨false,10773058⟩⟩,
        ⟨⟨true,1117519⟩,⟨true,1109103⟩⟩, ⟨⟨false,115761⟩,⟨false,117325⟩⟩,
        ⟨⟨true,12639⟩,⟨true,11862⟩⟩, ⟨⟨false,1040⟩,⟨false,1733⟩⟩, ⟨⟨true,477⟩,⟨false,203⟩⟩,
        ⟨⟨true,221⟩,⟨false,455⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13399975053446⟩,⟨false,13412989517006⟩⟩, [
        ⟨⟨false,13346547328498⟩,⟨false,13359584120775⟩⟩,
        ⟨⟨true,1132353899476⟩,⟨true,1130116483665⟩⟩,
        ⟨⟨false,106425688039⟩,⟨false,106725639487⟩⟩,
        ⟨⟨true,10326511482⟩,⟨true,10288740672⟩⟩, ⟨⟨false,1026086007⟩,⟨false,1030700849⟩⟩,
        ⟨⟨true,104248335⟩,⟨true,103693635⟩⟩, ⟨⟨false,10651330⟩,⟨false,10717794⟩⟩,
        ⟨⟨true,1111140⟩,⟨true,1102699⟩⟩, ⟨⟨false,115119⟩,⟨false,116725⟩⟩,
        ⟨⟨true,12587⟩,⟨true,11758⟩⟩, ⟨⟨false,1014⟩,⟨false,1753⟩⟩, ⟨⟨true,492⟩,⟨false,235⟩⟩], [
        ⟨⟨false,13399975053446⟩,⟨false,13412989517006⟩⟩,
        ⟨⟨true,1137522016292⟩,⟨true,1135282016889⟩⟩,
        ⟨⟨false,106940866436⟩,⟨false,107241528383⟩⟩,
        ⟨⟨true,10378693999⟩,⟨true,10340806092⟩⟩, ⟨⟨false,1031434454⟩,⟨false,1036065926⟩⟩,
        ⟨⟨true,104804426⟩,⟨true,104247521⟩⟩, ⟨⟨false,10709280⟩,⟨false,10776021⟩⟩,
        ⟨⟨true,1117266⟩,⟨true,1108801⟩⟩, ⟨⟨false,115764⟩,⟨false,117376⟩⟩,
        ⟨⟨true,12655⟩,⟨true,11830⟩⟩, ⟨⟨false,1024⟩,⟨false,1765⟩⟩, ⟨⟨true,493⟩,⟨false,235⟩⟩,
        ⟨⟨true,237⟩,⟨false,487⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13402410349931⟩,⟨false,13415428111314⟩⟩, [
        ⟨⟨false,13348968357103⟩,⟨false,13362008449933⟩⟩,
        ⟨⟨true,1132091841612⟩,⟨true,1129853889242⟩⟩,
        ⟨⟨false,106454097894⟩,⟨false,106754127330⟩⟩,
        ⟨⟨true,10323426798⟩,⟨true,10285645230⟩⟩, ⟨⟨false,1026421447⟩,⟨false,1031037737⟩⟩,
        ⟨⟨true,104211822⟩,⟨true,103656891⟩⟩, ⟨⟨false,10655292⟩,⟨false,10721827⟩⟩,
        ⟨⟨true,1110729⟩,⟨true,1102235⟩⟩, ⟨⟨false,115143⟩,⟨false,116797⟩⟩,
        ⟨⟨true,12603⟩,⟨true,11726⟩⟩, ⟨⟨false,998⟩,⟨false,1785⟩⟩, ⟨⟨true,508⟩,⟨false,267⟩⟩], [
        ⟨⟨false,13402410349931⟩,⟨false,13415428111314⟩⟩,
        ⟨⟨true,1137258409210⟩,⟨true,1135017872451⟩⟩,
        ⟨⟨false,106969444767⟩,⟨false,107270184911⟩⟩,
        ⟨⟨true,10375590966⟩,⟨true,10337692263⟩⟩, ⟨⟨false,1031771894⟩,⟨false,1036404823⟩⟩,
        ⟨⟨true,104767692⟩,⟨true,104210558⟩⟩, ⟨⟨false,10713266⟩,⟨false,10780078⟩⟩,
        ⟨⟨true,1116850⟩,⟨true,1108337⟩⟩, ⟨⟨false,115788⟩,⟨false,117448⟩⟩,
        ⟨⟨true,12671⟩,⟨true,11798⟩⟩, ⟨⟨false,1008⟩,⟨false,1797⟩⟩, ⟨⟨true,509⟩,⟨false,267⟩⟩,
        ⟨⟨true,253⟩,⟨false,519⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

private theorem stepB240 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB224 (grid.drop 240) = accB240 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB240 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    joinBand grid 112 stepB112 <|
    joinBand grid 128 stepB128 <|
    joinBand grid 144 stepB144 <|
    joinBand grid 160 stepB160 <|
    joinBand grid 176 stepB176 <|
    joinBand grid 192 stepB192 <|
    joinBand grid 208 stepB208 <|
    joinBand grid 224 stepB224 <|
    stepB240

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,971889742409⟩,⟨false,981706810514⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,971889742409⟩,⟨false,981706810514⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z105B1
