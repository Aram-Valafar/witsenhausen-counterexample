import Discharge.CalEarly.P3Z106D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z106B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z106D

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

private def midA : Iv := ⟨⟨false,22768499174574⟩,⟨false,22770539289964⟩⟩
private def halfA : Iv := ⟨⟨false,4017692338748⟩,⟨false,4017755816104⟩⟩
private def midB : Iv := ⟨⟨false,30779123370869⟩,⟨false,30780175167242⟩⟩
private def halfB : Iv := ⟨⟨false,3991880061174⟩,⟨false,3992931857547⟩⟩
private def midDiff : Iv := ⟨⟨true,8010624196297⟩,⟨true,8009635877276⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142870151566⟩,⟨true,4142810723555⟩⟩,
    ⟨⟨false,132086061665⟩,⟨false,132086993631⟩⟩, ⟨⟨false,1183474632⟩,⟨false,1183565602⟩⟩,
    ⟨⟨true,13609541⟩,⟨true,13609404⟩⟩, ⟨⟨true,1051415⟩,⟨true,1051322⟩⟩,
    ⟨⟨false,10863⟩,⟨false,10867⟩⟩, ⟨⟨false,1371⟩,⟨false,1375⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142814006051⟩,⟨false,4142866904752⟩⟩,
    ⟨⟨false,126603933083⟩,⟨false,126639976266⟩⟩, ⟨⟨false,1359789566⟩,⟨false,1360465086⟩⟩,
    ⟨⟨true,10699839⟩,⟨true,10686746⟩⟩, ⟨⟨true,1133443⟩,⟨true,1132132⟩⟩,
    ⟨⟨false,3558⟩,⟨false,3582⟩⟩, ⟨⟨false,1603⟩,⟨false,1612⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1862705949541⟩,⟨false,1863321202391⟩⟩, [
        ⟨⟨false,1850996362304⟩,⟨false,1851618424689⟩⟩,
        ⟨⟨true,207806551159⟩,⟨true,207629466399⟩⟩,
        ⟨⟨false,23322165370⟩,⟨false,23354345384⟩⟩, ⟨⟨true,2628282081⟩,⟨true,2623253498⟩⟩,
        ⟨⟨false,295459039⟩,⟨false,296187176⟩⟩, ⟨⟨true,33422890⟩,⟨true,33322151⟩⟩,
        ⟨⟨false,3763039⟩,⟨false,3776583⟩⟩, ⟨⟨true,427302⟩,⟨true,425496⟩⟩,
        ⟨⟨false,48160⟩,⟨false,48423⟩⟩, ⟨⟨true,5513⟩,⟨true,5439⟩⟩,
        ⟨⟨false,595⟩,⟨false,650⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩], [
        ⟨⟨false,1862705949541⟩,⟨false,1863321202391⟩⟩,
        ⟨⟨true,209123586012⟩,⟨true,208946559234⟩⟩,
        ⟨⟨false,23470511715⟩,⟨false,23502766428⟩⟩, ⟨⟨true,2645030620⟩,⟨true,2639984282⟩⟩,
        ⟨⟨false,297348452⟩,⟨false,298079667⟩⟩, ⟨⟨true,33637007⟩,⟨true,33535802⟩⟩,
        ⟨⟨false,3787230⟩,⟨false,3800841⟩⟩, ⟨⟨true,430052⟩,⟨true,428237⟩⟩,
        ⟨⟨false,48470⟩,⟨false,48735⟩⟩, ⟨⟨true,5552⟩,⟨true,5475⟩⟩,
        ⟨⟨false,602⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3215711129465⟩,⟨false,3216721724543⟩⟩, [
        ⟨⟨false,3197547404776⟩,⟨false,3198569642033⟩⟩,
        ⟨⟨true,339410295324⟩,⟨true,339116134855⟩⟩,
        ⟨⟨false,36184949750⟩,⟨false,36236382577⟩⟩, ⟨⟨true,3891541512⟩,⟨true,3883844896⟩⟩,
        ⟨⟨false,419221760⟩,⟨false,420290229⟩⟩, ⟨⟨true,45636484⟩,⟨true,45494369⟩⟩,
        ⟨⟨false,4962253⟩,⟨false,4980693⟩⟩, ⟨⟨true,546232⟩,⟨true,543829⟩⟩,
        ⟨⟨false,59839⟩,⟨false,60208⟩⟩, ⟨⟨true,6705⟩,⟨true,6574⟩⟩,
        ⟨⟨false,685⟩,⟨false,790⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩], [
        ⟨⟨false,3215711129465⟩,⟨false,3216721724543⟩⟩,
        ⟨⟨true,341359778668⟩,⟨true,341065757211⟩⟩,
        ⟨⟨false,36395397245⟩,⟨false,36446936168⟩⟩, ⟨⟨true,3914404872⟩,⟨true,3906683459⟩⟩,
        ⟨⟨false,421712930⟩,⟨false,422785566⟩⟩, ⟨⟨true,45910134⟩,⟨true,45767406⟩⟩,
        ⟨⟨false,4992314⟩,⟨false,5010842⟩⟩, ⟨⟨true,549565⟩,⟨true,547154⟩⟩,
        ⟨⟨false,60208⟩,⟨false,60578⟩⟩, ⟨⟨true,6746⟩,⟨true,6617⟩⟩,
        ⟨⟨false,692⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4190325470215⟩,⟨false,4191583751768⟩⟩, [
        ⟨⟨false,4168793233433⟩,⟨false,4170066394963⟩⟩,
        ⟨⟨true,420151302015⟩,⟨true,419780070736⟩⟩,
        ⟨⟨false,42901366443⟩,⟨false,42964018278⟩⟩, ⟨⟨true,4453534978⟩,⟨true,4444490920⟩⟩,
        ⟨⟨false,466137067⟩,⟨false,467353563⟩⟩, ⟨⟨true,49587394⟩,⟨true,49429803⟩⟩,
        ⟨⟨false,5293143⟩,⟨false,5313174⟩⟩, ⟨⟨true,574290⟩,⟨true,571703⟩⟩,
        ⟨⟨false,62172⟩,⟨false,62601⟩⟩, ⟨⟨true,6931⟩,⟨true,6749⟩⟩,
        ⟨⟨false,678⟩,⟨false,832⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩], [
        ⟨⟨false,4190325470215⟩,⟨false,4191583751768⟩⟩,
        ⟨⟨true,422381906779⟩,⟨true,422010878055⟩⟩,
        ⟨⟨false,43135343888⟩,⟨false,43198114210⟩⟩, ⟨⟨true,4478374703⟩,⟨true,4469303284⟩⟩,
        ⟨⟨false,468794202⟩,⟨false,470015208⟩⟩, ⟨⟨true,49875072⟩,⟨true,49716827⟩⟩,
        ⟨⟨false,5324387⟩,⟨false,5344508⟩⟩, ⟨⟨true,577724⟩,⟨true,575124⟩⟩,
        ⟨⟨false,62549⟩,⟨false,62980⟩⟩, ⟨⟨true,6972⟩,⟨true,6795⟩⟩,
        ⟨⟨false,685⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4886541976374⟩,⟨false,4887950729369⟩⟩, [
        ⟨⟨false,4863374807622⟩,⟨false,4864800481092⟩⟩,
        ⟨⟨true,467702379645⟩,⟨true,467280496103⟩⟩,
        ⟨⟨false,46162135061⟩,⟨false,46231107942⟩⟩, ⟨⟨true,4678849836⟩,⟨true,4669168496⟩⟩,
        ⟨⟨false,481674492⟩,⟨false,482949442⟩⟩, ⟨⟨true,50670779⟩,⟨true,50508079⟩⟩,
        ⟨⟨false,5368216⟩,⟨false,5388707⟩⟩, ⟨⟨true,579591⟩,⟨true,576928⟩⟩,
        ⟨⟨false,62517⟩,⟨false,62996⟩⟩, ⟨⟨true,6980⟩,⟨true,6750⟩⟩,
        ⟨⟨false,662⟩,⟨false,864⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩], [
        ⟨⟨false,4886541976374⟩,⟨false,4887950729369⟩⟩,
        ⟨⟨true,470045598206⟩,⟨true,469623956091⟩⟩,
        ⟨⟨false,46403902969⟩,⟨false,46472998882⟩⟩, ⟨⟨true,4704231050⟩,⟨true,4694521522⟩⟩,
        ⟨⟨false,484369279⟩,⟨false,485648832⟩⟩, ⟨⟨true,50961098⟩,⟨true,50797735⟩⟩,
        ⟨⟨false,5399643⟩,⟨false,5420226⟩⟩, ⟨⟨true,583041⟩,⟨true,580361⟩⟩,
        ⟨⟨false,62895⟩,⟨false,63377⟩⟩, ⟨⟨true,7021⟩,⟨true,6796⟩⟩,
        ⟨⟨false,669⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5379754405853⟩,⟨false,5381251031575⟩⟩, [
        ⟨⟨false,5355871991085⟩,⟨false,5357386729480⟩⟩,
        ⟨⟨true,494159444160⟩,⟨true,493704255928⟩⟩,
        ⟨⟨false,47588677206⟩,⟨false,47661043310⟩⟩, ⟨⟨true,4756605250⟩,⟨true,4746649918⟩⟩,
        ⟨⟨false,485907418⟩,⟨false,487202430⟩⟩, ⟨⟨true,50904730⟩,⟨true,50740609⟩⟩,
        ⟨⟨false,5381044⟩,⟨false,5401661⟩⟩, ⟨⟨true,580334⟩,⟨true,577617⟩⟩,
        ⟨⟨false,62532⟩,⟨false,63060⟩⟩, ⟨⟨true,7012⟩,⟨true,6734⟩⟩,
        ⟨⟨false,646⟩,⟨false,896⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩], [
        ⟨⟨false,5379754405853⟩,⟨false,5381251031575⟩⟩,
        ⟨⟨true,496541491409⟩,⟨true,496086563894⟩⟩,
        ⟨⟨false,47832567445⟩,⟨false,47905058087⟩⟩, ⟨⟨true,4782103284⟩,⟨true,4772119541⟩⟩,
        ⟨⟨false,488608644⟩,⟨false,489908279⟩⟩, ⟨⟨true,51195413⟩,⟨true,51030624⟩⟩,
        ⟨⟨false,5412490⟩,⟨false,5433200⟩⟩, ⟨⟨true,583786⟩,⟨true,581050⟩⟩,
        ⟨⟨false,62910⟩,⟨false,63441⟩⟩, ⟨⟨true,7053⟩,⟨true,6780⟩⟩,
        ⟨⟨false,653⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5726253328396⟩,⟨false,5727798549873⟩⟩, [
        ⟨⟨false,5702105663612⟩,⟨false,5703669623287⟩⟩,
        ⟨⟨true,507632222704⟩,⟨true,507155065120⟩⟩,
        ⟨⟨false,48117496639⟩,⟨false,48191549023⟩⟩, ⟨⟨true,4777734189⟩,⟨true,4767677709⟩⟩,
        ⟨⟨false,486752504⟩,⟨false,488053039⟩⟩, ⟨⟨true,50939330⟩,⟨true,50774897⟩⟩,
        ⟨⟨false,5382425⟩,⟨false,5403104⟩⟩, ⟨⟨true,580418⟩,⟨true,577652⟩⟩,
        ⟨⟨false,62516⟩,⟨false,63092⟩⟩, ⟨⟨true,7044⟩,⟨true,6718⟩⟩,
        ⟨⟨false,630⟩,⟨false,928⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩], [
        ⟨⟨false,5726253328396⟩,⟨false,5727798549873⟩⟩,
        ⟨⟨true,510024809738⟩,⟨true,509547920237⟩⟩,
        ⟨⟨false,48361810757⟩,⟨false,48435988113⟩⟩, ⟨⟨true,4803249473⟩,⟨true,4793164538⟩⟩,
        ⟨⟨false,489454433⟩,⟨false,490759597⟩⟩, ⟨⟨true,51230043⟩,⟨true,51064942⟩⟩,
        ⟨⟨false,5413873⟩,⟨false,5434643⟩⟩, ⟨⟨true,583870⟩,⟨true,581085⟩⟩,
        ⟨⟨false,62894⟩,⟨false,63473⟩⟩, ⟨⟨true,7085⟩,⟨true,6764⟩⟩,
        ⟨⟨false,637⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5967659262795⟩,⟨false,5969229199147⟩⟩, [
        ⟨⟨false,5943439697412⟩,⟨false,5945028642294⟩⟩,
        ⟨⟨true,513433153452⟩,⟨true,512941415541⟩⟩,
        ⟨⟨false,48260642496⟩,⟨false,48335417240⟩⟩, ⟨⟨true,4781403297⟩,⟨true,4771318804⟩⟩,
        ⟨⟨false,486847363⟩,⟨false,488148920⟩⟩, ⟨⟨true,50941906⟩,⟨true,50777398⟩⟩,
        ⟨⟨false,5382469⟩,⟨false,5403196⟩⟩, ⟨⟨true,580450⟩,⟨true,577636⟩⟩,
        ⟨⟨false,62500⟩,⟨false,63124⟩⟩, ⟨⟨true,7076⟩,⟨true,6702⟩⟩,
        ⟨⟨false,614⟩,⟨false,960⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩], [
        ⟨⟨false,5967659262795⟩,⟨false,5969229199147⟩⟩,
        ⟨⟨true,515827567484⟩,⟨true,515336099379⟩⟩,
        ⟨⟨false,48505004263⟩,⟨false,48579904069⟩⟩, ⟨⟨true,4806919852⟩,⟨true,4796806900⟩⟩,
        ⟨⟨false,489549324⟩,⟨false,490855512⟩⟩, ⟨⟨true,51232621⟩,⟨true,51067444⟩⟩,
        ⟨⟨false,5413917⟩,⟨false,5434735⟩⟩, ⟨⟨true,583902⟩,⟨true,581069⟩⟩,
        ⟨⟨false,62878⟩,⟨false,63505⟩⟩, ⟨⟨true,7117⟩,⟨true,6748⟩⟩,
        ⟨⟨false,621⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6134450093793⟩,⟨false,6136030797691⟩⟩, [
        ⟨⟨false,6110222099825⟩,⟨false,6111821876657⟩⟩,
        ⟨⟨true,514949935640⟩,⟨true,514448437722⟩⟩,
        ⟨⟨false,48277333822⟩,⟨false,48352310144⟩⟩, ⟨⟨true,4781611574⟩,⟨true,4771523393⟩⟩,
        ⟨⟨false,486850002⟩,⟨false,488151660⟩⟩, ⟨⟨true,50941970⟩,⟨true,50777413⟩⟩,
        ⟨⟨false,5382453⟩,⟨false,5403228⟩⟩, ⟨⟨true,580482⟩,⟨true,577620⟩⟩,
        ⟨⟨false,62484⟩,⟨false,63156⟩⟩, ⟨⟨true,7108⟩,⟨true,6686⟩⟩,
        ⟨⟨false,598⟩,⟨false,992⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩], [
        ⟨⟨false,6134450093793⟩,⟨false,6136030797691⟩⟩,
        ⟨⟨true,517344452868⟩,⟨true,516843224799⟩⟩,
        ⟨⟨false,48521696927⟩,⟨false,48596798323⟩⟩, ⟨⟨true,4807128150⟩,⟨true,4797011509⟩⟩,
        ⟨⟨false,489551965⟩,⟨false,490858252⟩⟩, ⟨⟨true,51232685⟩,⟨true,51067459⟩⟩,
        ⟨⟨false,5413901⟩,⟨false,5434767⟩⟩, ⟨⟨true,583934⟩,⟨true,581053⟩⟩,
        ⟨⟨false,62862⟩,⟨false,63537⟩⟩, ⟨⟨true,7149⟩,⟨true,6732⟩⟩,
        ⟨⟨false,605⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6248729100795⟩,⟨false,6250317139433⟩⟩, [
        ⟨⟨false,6224498005585⟩,⟨false,6226105148915⟩⟩,
        ⟨⟨true,514274015719⟩,⟨true,513765903747⟩⟩,
        ⟨⟨false,48283460490⟩,⟨false,48358524609⟩⟩, ⟨⟨true,4781548954⟩,⟨true,4771459454⟩⟩,
        ⟨⟨false,486850670⟩,⟨false,488152390⟩⟩, ⟨⟨true,50941983⟩,⟨true,50777378⟩⟩,
        ⟨⟨false,5382437⟩,⟨false,5403260⟩⟩, ⟨⟨true,580499⟩,⟨true,577589⟩⟩,
        ⟨⟨false,62468⟩,⟨false,63188⟩⟩, ⟨⟨true,7125⟩,⟨true,6655⟩⟩,
        ⟨⟨false,582⟩,⟨false,1024⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩], [
        ⟨⟨false,6248729100795⟩,⟨false,6250317139433⟩⟩,
        ⟨⟨true,516668501162⟩,⟨true,516160659330⟩⟩,
        ⟨⟨false,48527823940⟩,⟨false,48603013141⟩⟩, ⟨⟨true,4807065525⟩,⟨true,4796947568⟩⟩,
        ⟨⟨false,489552633⟩,⟨false,490858982⟩⟩, ⟨⟨true,51232698⟩,⟨true,51067424⟩⟩,
        ⟨⟨false,5413885⟩,⟨false,5434799⟩⟩, ⟨⟨true,583951⟩,⟨true,581022⟩⟩,
        ⟨⟨false,62846⟩,⟨false,63569⟩⟩, ⟨⟨true,7166⟩,⟨true,6701⟩⟩,
        ⟨⟨false,589⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6326376993552⟩,⟨false,6327973296313⟩⟩, [
        ⟨⟨false,6302127971865⟩,⟨false,6303743466806⟩⟩,
        ⟨⟨true,512644489847⟩,⟨true,512131834836⟩⟩,
        ⟨⟨false,48319130163⟩,⟨false,48394376295⟩⟩, ⟨⟨true,4780738131⟩,⟨true,4770642312⟩⟩,
        ⟨⟨false,486869708⟩,⟨false,488171657⟩⟩, ⟨⟨true,50941546⟩,⟨true,50776888⟩⟩,
        ⟨⟨false,5382427⟩,⟨false,5403298⟩⟩, ⟨⟨true,580515⟩,⟨true,577557⟩⟩,
        ⟨⟨false,62452⟩,⟨false,63220⟩⟩, ⟨⟨true,7141⟩,⟨true,6623⟩⟩,
        ⟨⟨false,566⟩,⟨false,1056⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩], [
        ⟨⟨false,6326376993552⟩,⟨false,6327973296313⟩⟩,
        ⟨⟨true,515038567675⟩,⟨true,514526183940⟩⟩,
        ⟨⟨false,48563503193⟩,⟨false,48638874400⟩⟩, ⟨⟨true,4806254472⟩,⟨true,4796130194⟩⟩,
        ⟨⟨false,489571676⟩,⟨false,490878252⟩⟩, ⟨⟨true,51232261⟩,⟨true,51066934⟩⟩,
        ⟨⟨false,5413875⟩,⟨false,5434837⟩⟩, ⟨⟨true,583967⟩,⟨true,580990⟩⟩,
        ⟨⟨false,62830⟩,⟨false,63601⟩⟩, ⟨⟨true,7182⟩,⟨true,6669⟩⟩,
        ⟨⟨false,573⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6378697387748⟩,⟨false,6380301485777⟩⟩, [
        ⟨⟨false,6354413619150⟩,⟨false,6356037010778⟩⟩,
        ⟨⟨true,510755218309⟩,⟨true,510239408210⟩⟩,
        ⟨⟨false,48388389661⟩,⟨false,48463852946⟩⟩, ⟨⟨true,4778163212⟩,⟨true,4768055547⟩⟩,
        ⟨⟨false,486966712⟩,⟨false,488269294⟩⟩, ⟨⟨true,50937866⟩,⟨true,50773134⟩⟩,
        ⟨⟨false,5382546⟩,⟨false,5403467⟩⟩, ⟨⟨true,580531⟩,⟨true,577525⟩⟩,
        ⟨⟨false,62436⟩,⟨false,63252⟩⟩, ⟨⟨true,7157⟩,⟨true,6591⟩⟩,
        ⟨⟨false,550⟩,⟨false,1088⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩], [
        ⟨⟨false,6378697387748⟩,⟨false,6380301485777⟩⟩,
        ⟨⟨true,513148004321⟩,⟨true,512632467366⟩⟩,
        ⟨⟨false,48632811377⟩,⟨false,48708399724⟩⟩, ⟨⟨true,4803677694⟩,⟨true,4793541570⟩⟩,
        ⟨⟨false,489668750⟩,⟨false,490975965⟩⟩, ⟨⟨true,51228578⟩,⟨true,51063178⟩⟩,
        ⟨⟨false,5413994⟩,⟨false,5435006⟩⟩, ⟨⟨true,583983⟩,⟨true,580958⟩⟩,
        ⟨⟨false,62814⟩,⟨false,63633⟩⟩, ⟨⟨true,7198⟩,⟨true,6637⟩⟩,
        ⟨⟨false,557⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6413658919906⟩,⟨false,6415269725784⟩⟩, [
        ⟨⟨false,6389328667621⟩,⟨false,6390958860664⟩⟩,
        ⟨⟨true,508962599774⟩,⟨true,508444577460⟩⟩,
        ⟨⟨false,48481093073⟩,⟨false,48556770202⟩⟩, ⟨⟨true,4773334554⟩,⟨true,4763210852⟩⟩,
        ⟨⟨false,487219976⟩,⟨false,488523699⟩⟩, ⟨⟨true,50924512⟩,⟨true,50759662⟩⟩,
        ⟨⟨false,5383233⟩,⟨false,5404208⟩⟩, ⟨⟨true,580516⟩,⟨true,577462⟩⟩,
        ⟨⟨false,62420⟩,⟨false,63284⟩⟩, ⟨⟨true,7173⟩,⟨true,6559⟩⟩,
        ⟨⟨false,534⟩,⟨false,1120⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩], [
        ⟨⟨false,6413658919906⟩,⟨false,6415269725784⟩⟩,
        ⟨⟨true,511352964689⟩,⟨true,510835217688⟩⟩,
        ⟨⟨false,48725641795⟩,⟨false,48801443990⟩⟩, ⟨⟨true,4798842329⟩,⟨true,4788690160⟩⟩,
        ⟨⟨false,489922372⟩,⟨false,491230728⟩⟩, ⟨⟨true,51215203⟩,⟨true,51049684⟩⟩,
        ⟨⟨false,5414682⟩,⟨false,5435748⟩⟩, ⟨⟨true,583968⟩,⟨true,580895⟩⟩,
        ⟨⟨false,62798⟩,⟨false,63665⟩⟩, ⟨⟨true,7214⟩,⟨true,6605⟩⟩,
        ⟨⟨false,541⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6436826892027⟩,⟨false,6438443143511⟩⟩, [
        ⟨⟨false,6412444982085⟩,⟨false,6414080697395⟩⟩,
        ⟨⟨true,507422680278⟩,⟨true,506903095525⟩⟩,
        ⟨⟨false,48584118920⟩,⟨false,48659987518⟩⟩, ⟨⟨true,4766411799⟩,⟨true,4756269624⟩⟩,
        ⟨⟨false,487687132⟩,⟨false,488992502⟩⟩, ⟨⟨true,50892877⟩,⟨true,50727843⟩⟩,
        ⟨⟨false,5385362⟩,⟨false,5406397⟩⟩, ⟨⟨true,580394⟩,⟨true,577291⟩⟩,
        ⟨⟨false,62406⟩,⟨false,63318⟩⟩, ⟨⟨true,7189⟩,⟨true,6527⟩⟩,
        ⟨⟨false,518⟩,⟨false,1152⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩], [
        ⟨⟨false,6436826892027⟩,⟨false,6438443143511⟩⟩,
        ⟨⟨true,509809574185⟩,⟨true,509290266836⟩⟩,
        ⟨⟨false,48828901883⟩,⟨false,48904895586⟩⟩, ⟨⟨true,4791903696⟩,⟨true,4781733045⟩⟩,
        ⟨⟨false,490390607⟩,⟨false,491700615⟩⟩, ⟨⟨true,51183493⟩,⟨true,51017791⟩⟩,
        ⟨⟨false,5416820⟩,⟨false,5437943⟩⟩, ⟨⟨true,583845⟩,⟨true,580724⟩⟩,
        ⟨⟨false,62784⟩,⟨false,63699⟩⟩, ⟨⟨true,7230⟩,⟨true,6573⟩⟩,
        ⟨⟨false,525⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6452052116398⟩,⟨false,6453672608817⟩⟩, [
        ⟨⟨false,6427618946187⟩,⟨false,6429258960346⟩⟩,
        ⟨⟨true,506179112192⟩,⟨true,505658407795⟩⟩,
        ⟨⟨false,48686325925⟩,⟨false,48762356669⟩⟩, ⟨⟨true,4757987194⟩,⟨true,4747825991⟩⟩,
        ⟨⟨false,488383543⟩,⟨false,489690964⟩⟩, ⟨⟨true,50835167⟩,⟨true,50669880⟩⟩,
        ⟨⟨false,5390138⟩,⟨false,5411241⟩⟩, ⟨⟨true,580018⟩,⟨true,576865⟩⟩,
        ⟨⟨false,62416⟩,⟨false,63376⟩⟩, ⟨⟨true,7205⟩,⟨true,6495⟩⟩,
        ⟨⟨false,502⟩,⟨false,1184⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩], [
        ⟨⟨false,6452052116398⟩,⟨false,6453672608817⟩⟩,
        ⟨⟨true,508561780814⟩,⟨true,508041355796⟩⟩,
        ⟨⟨false,48931458168⟩,⟨false,49007614098⟩⟩, ⟨⟨true,4783450134⟩,⟨true,4773260430⟩⟩,
        ⟨⟨false,491089423⟩,⟨false,492401485⟩⟩, ⟨⟨true,51125582⟩,⟨true,50959626⟩⟩,
        ⟨⟨false,5421614⟩,⟨false,5442802⟩⟩, ⟨⟨true,583468⟩,⟨true,580297⟩⟩,
        ⟨⟨false,62794⟩,⟨false,63757⟩⟩, ⟨⟨true,7246⟩,⟨true,6541⟩⟩,
        ⟨⟨false,509⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6461974533849⟩,⟨false,6463598224837⟩⟩, [
        ⟨⟨false,6437494302403⟩,⟨false,6439137556120⟩⟩,
        ⟨⟨true,505217696674⟩,⟨true,504696177304⟩⟩,
        ⟨⟨false,48780116061⟩,⟨false,48856279158⟩⟩, ⟨⟨true,4748818695⟩,⟨true,4738639268⟩⟩,
        ⟨⟨false,489281666⟩,⟨false,490591389⟩⟩, ⟨⟨true,50747031⟩,⟨true,50581424⟩⟩,
        ⟨⟨false,5398786⟩,⟨false,5419967⟩⟩, ⟨⟨true,579189⟩,⟨true,575984⟩⟩,
        ⟨⟨false,62477⟩,⟨false,63485⟩⟩, ⟨⟨true,7221⟩,⟨true,6463⟩⟩,
        ⟨⟨false,486⟩,⟨false,1216⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩], [
        ⟨⟨false,6461974533849⟩,⟨false,6463598224837⟩⟩,
        ⟨⟨true,507595764697⟩,⟨true,507074526187⟩⟩,
        ⟨⟨false,49025698967⟩,⟨false,49101987373⟩⟩, ⟨⟨true,4774237398⟩,⟨true,4764029431⟩⟩,
        ⟨⟨false,491991897⟩,⟨false,493306267⟩⟩, ⟨⟨true,51037014⟩,⟨true,50870742⟩⟩,
        ⟨⟨false,5430304⟩,⟨false,5451572⟩⟩, ⟨⟨true,582635⟩,⟨true,579411⟩⟩,
        ⟨⟨false,62855⟩,⟨false,63866⟩⟩, ⟨⟨true,7262⟩,⟨true,6509⟩⟩,
        ⟨⟨false,493⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6468387359021⟩,⟨false,6470013400194⟩⟩, [
        ⟨⟨false,6443866342670⟩,⟨false,6445511973867⟩⟩,
        ⟨⟨true,504498811317⟩,⟨true,503976701077⟩⟩,
        ⟨⟨false,48861344717⟩,⟨false,48937612893⟩⟩, ⟨⟨true,4739626350⟩,⟨true,4729430395⟩⟩,
        ⟨⟨false,490323536⟩,⟨false,491635681⟩⟩, ⟨⟨true,50628778⟩,⟨true,50462800⟩⟩,
        ⟨⟨false,5412208⟩,⟨false,5433482⟩⟩, ⟨⟨true,577683⟩,⟨true,574422⟩⟩,
        ⟨⟨false,62627⟩,⟨false,63683⟩⟩, ⟨⟨true,7225⟩,⟨true,6419⟩⟩,
        ⟨⟨false,470⟩,⟨false,1248⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩], [
        ⟨⟨false,6468387359021⟩,⟨false,6470013400194⟩⟩,
        ⟨⟨true,506872263747⟩,⟨true,506350435276⟩⟩,
        ⟨⟨false,49107450767⟩,⟨false,49183844423⟩⟩, ⟨⟨true,4764985669⟩,⟨true,4754761122⟩⟩,
        ⟨⟨false,493040517⟩,⟨false,494357317⟩⟩, ⟨⟨true,50917993⟩,⟨true,50751348⟩⟩,
        ⟨⟨false,5443815⟩,⟨false,5465173⟩⟩, ⟨⟨true,581117⟩,⟨true,577841⟩⟩,
        ⟨⟨false,63006⟩,⟨false,64068⟩⟩, ⟨⟨true,7266⟩,⟨true,6465⟩⟩,
        ⟨⟨false,477⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4966790076873⟩,⟨false,4972770210899⟩⟩, [
        ⟨⟨false,4938113392062⟩,⟨false,4944098831706⟩⟩,
        ⟨⟨true,531713327352⟩,⟨true,530656185981⟩⟩,
        ⟨⟨false,57102012229⟩,⟨false,57260915887⟩⟩, ⟨⟨true,6174810400⟩,⟨true,6152757633⟩⟩,
        ⟨⟨false,663837472⟩,⟨false,666756035⟩⟩, ⟨⟨true,72090981⟩,⟨true,71716609⟩⟩,
        ⟨⟨false,7757735⟩,⟨false,7804735⟩⟩, ⟨⟨true,846050⟩,⟨true,840221⟩⟩,
        ⟨⟨false,91100⟩,⟨false,91845⟩⟩, ⟨⟨true,9999⟩,⟨true,9871⟩⟩,
        ⟨⟨false,1049⟩,⟨false,1113⟩⟩, ⟨⟨true,144⟩,⟨true,91⟩⟩], [
        ⟨⟨false,4966790076873⟩,⟨false,4972770210899⟩⟩,
        ⟨⟨true,534805170242⟩,⟨true,533746129582⟩⟩,
        ⟨⟨false,57435397000⟩,⟨false,57594775697⟩⟩, ⟨⟨true,6210908249⟩,⟨true,6188774599⟩⟩,
        ⟨⟨false,667733539⟩,⟨false,670664092⟩⟩, ⟨⟨true,72514622⟩,⟨true,72138592⟩⟩,
        ⟨⟨false,7803491⟩,⟨false,7850715⟩⟩, ⟨⟨true,851046⟩,⟨true,845186⟩⟩,
        ⟨⟨false,91639⟩,⟨false,92389⟩⟩, ⟨⟨true,10059⟩,⟨true,9931⟩⟩,
        ⟨⟨false,1055⟩,⟨false,1117⟩⟩, ⟨⟨true,145⟩,⟨true,91⟩⟩, ⟨⟨true,13⟩,⟨false,39⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8133199706010⟩,⟨false,8142520864200⟩⟩, [
        ⟨⟨false,8090627238629⟩,⟨false,8099959850414⟩⟩,
        ⟨⟨true,827442664934⟩,⟨true,825821373975⟩⟩,
        ⟨⟨false,84787595535⟩,⟨false,85023316545⟩⟩, ⟨⟨true,8785746229⟩,⟨true,8754193237⟩⟩,
        ⟨⟨false,908705617⟩,⟨false,912736717⟩⟩, ⟨⟨true,95305483⟩,⟨true,94805265⟩⟩,
        ⟨⟨false,9938436⟩,⟨false,9999361⟩⟩, ⟨⟨true,1053883⟩,⟨true,1046514⟩⟩,
        ⟨⟨false,110632⟩,⟨false,111574⟩⟩, ⟨⟨true,11896⟩,⟨true,11703⟩⟩,
        ⟨⟨false,1200⟩,⟨false,1317⟩⟩, ⟨⟨true,186⟩,⟨true,82⟩⟩], [
        ⟨⟨false,8133199706010⟩,⟨false,8142520864200⟩⟩,
        ⟨⟨true,831840779962⟩,⟨true,830217023923⟩⟩,
        ⟨⟨false,85243884840⟩,⟨false,85480243459⟩⟩, ⟨⟨true,8833458661⟩,⟨true,8801798981⟩⟩,
        ⟨⟨false,913696247⟩,⟨false,917742777⟩⟩, ⟨⟨true,95833099⟩,⟨true,95330799⟩⟩,
        ⟨⟨false,9994004⟩,⟨false,10055202⟩⟩, ⟨⟨true,1059817⟩,⟨true,1052406⟩⟩,
        ⟨⟨false,111260⟩,⟨false,112204⟩⟩, ⟨⟨true,11966⟩,⟨true,11772⟩⟩,
        ⟨⟨false,1206⟩,⟨false,1322⟩⟩, ⟨⟨true,187⟩,⟨true,82⟩⟩, ⟨⟨true,29⟩,⟨false,71⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10135282487965⟩,⟨false,10146418202946⟩⟩, [
        ⟨⟨false,10086331496460⟩,⟨false,10097483389856⟩⟩,
        ⟨⟨true,986828188350⟩,⟨true,984911419393⟩⟩,
        ⟨⟨false,97501471680⟩,⟨false,97773064834⟩⟩, ⟨⟨true,9808175079⟩,⟨true,9772747069⟩⟩,
        ⟨⟨false,990503316⟩,⟨false,994927589⟩⟩, ⟨⟨true,101928435⟩,⟨true,101389816⟩⟩,
        ⟨⟨false,10469691⟩,⟨false,10534301⟩⟩, ⟨⟨true,1097202⟩,⟨true,1089460⟩⟩,
        ⟨⟨false,114092⟩,⟨false,115109⟩⟩, ⟨⟨true,12206⟩,⟨true,11962⟩⟩,
        ⟨⟨false,1198⟩,⟨false,1364⟩⟩, ⟨⟨true,218⟩,⟨true,66⟩⟩], [
        ⟨⟨false,10135282487965⟩,⟨false,10146418202946⟩⟩,
        ⟨⟨true,991737436331⟩,⟨true,989818078891⟩⟩,
        ⟨⟨false,97998799257⟩,⟨false,98271080989⟩⟩, ⟨⟨true,9859198511⟩,⟨true,9823656341⟩⟩,
        ⟨⟨false,995760493⟩,⟨false,1000201071⟩⟩, ⟨⟨true,102477702⟩,⟨true,101936901⟩⟩,
        ⟨⟨false,10527005⟩,⟨false,10591896⟩⟩, ⟨⟨true,1103278⟩,⟨true,1095493⟩⟩,
        ⟨⟨false,114732⟩,⟨false,115753⟩⟩, ⟨⟨true,12277⟩,⟨true,12032⟩⟩,
        ⟨⟨false,1204⟩,⟨false,1369⟩⟩, ⟨⟨true,219⟩,⟨true,66⟩⟩, ⟨⟨true,45⟩,⟨false,103⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11390793722482⟩,⟨false,11402880600008⟩⟩, [
        ⟨⟨false,11339118255588⟩,⟨false,11351224339420⟩⟩,
        ⟨⟨true,1069319415065⟩,⟨true,1067250298380⟩⟩,
        ⟨⟨false,102933350941⟩,⟨false,103221050000⟩⟩,
        ⟨⟨true,10169300416⟩,⟨true,10132395511⟩⟩, ⟨⟨false,1014400606⟩,⟨false,1018950964⟩⟩,
        ⟨⟨true,103532130⟩,⟨true,102983173⟩⟩, ⟨⟨false,10576268⟩,⟨false,10641733⟩⟩,
        ⟨⟨true,1104443⟩,⟨true,1096594⟩⟩, ⟨⟨false,114549⟩,⟨false,115619⟩⟩,
        ⟨⟨true,12263⟩,⟨true,11969⟩⟩, ⟨⟨false,1182⟩,⟨false,1396⟩⟩, ⟨⟨true,250⟩,⟨true,50⟩⟩], [
        ⟨⟨false,11390793722482⟩,⟨false,11402880600008⟩⟩,
        ⟨⟨true,1074409058965⟩,⟨true,1072337348153⟩⟩,
        ⟨⟨false,103442664845⟩,⟨false,103731066867⟩⟩,
        ⟨⟨true,10221124960⟩,⟨true,10184103990⟩⟩, ⟨⟨false,1019711252⟩,⟨false,1024278101⟩⟩,
        ⟨⟨true,104085003⟩,⟨true,103533846⟩⟩, ⟨⟨false,10633825⟩,⟨false,10699568⟩⟩,
        ⟨⟨true,1110532⟩,⟨true,1102642⟩⟩, ⟨⟨false,115191⟩,⟨false,116264⟩⟩,
        ⟨⟨true,12334⟩,⟨true,12039⟩⟩, ⟨⟨false,1188⟩,⟨false,1401⟩⟩, ⟨⟨true,251⟩,⟨true,50⟩⟩,
        ⟨⟨true,61⟩,⟨false,135⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12171671051366⟩,⟨false,12184233414169⟩⟩, [
        ⟨⟨false,12118945620308⟩,⟨false,12131528868425⟩⟩,
        ⟨⟨true,1109677970751⟩,⟨true,1107531413072⟩⟩,
        ⟨⟨false,105026732326⟩,⟨false,105321283190⟩⟩,
        ⟨⟨true,10279245893⟩,⟨true,10241830558⟩⟩, ⟨⟨false,1020154050⟩,⟨false,1024739515⟩⟩,
        ⟨⟨true,103838581⟩,⟨true,103287283⟩⟩, ⟨⟨false,10592413⟩,⟨false,10658054⟩⟩,
        ⟨⟨true,1105339⟩,⟨true,1097431⟩⟩, ⟨⟨false,114570⟩,⟨false,115690⟩⟩,
        ⟨⟨true,12295⟩,⟨true,11953⟩⟩, ⟨⟨false,1166⟩,⟨false,1428⟩⟩, ⟨⟨true,282⟩,⟨true,34⟩⟩], [
        ⟨⟨false,12171671051366⟩,⟨false,12184233414169⟩⟩,
        ⟨⟨true,1114822492321⟩,⟨true,1112673351559⟩⟩,
        ⟨⟨false,105538931967⟩,⟨false,105834189357⟩⟩,
        ⟨⟨true,10331223391⟩,⟨true,10293691577⟩⟩, ⟨⟨false,1025472799⟩,⟨false,1030074790⟩⟩,
        ⟨⟨true,104391888⟩,⟨true,103838390⟩⟩, ⟨⟨false,10649991⟩,⟨false,10715914⟩⟩,
        ⟨⟨true,1111429⟩,⟨true,1103480⟩⟩, ⟨⟨false,115212⟩,⟨false,116335⟩⟩,
        ⟨⟨true,12366⟩,⟨true,12023⟩⟩, ⟨⟨false,1172⟩,⟨false,1433⟩⟩, ⟨⟨true,283⟩,⟨true,34⟩⟩,
        ⟨⟨true,77⟩,⟨false,167⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12653362196391⟩,⟨false,12666146281649⟩⟩, [
        ⟨⟨false,12600293073555⟩,⟨false,12613098843537⟩⟩,
        ⟨⟨true,1127769703536⟩,⟨true,1125584084203⟩⟩,
        ⟨⟨false,105711714498⟩,⟨false,106008958726⟩⟩,
        ⟨⟨true,10305676323⟩,⟨true,10268109399⟩⟩, ⟨⟨false,1021172662⟩,⟨false,1025765979⟩⟩,
        ⟨⟨true,103878845⟩,⟨true,103327133⟩⟩, ⟨⟨false,10593966⟩,⟨false,10659668⟩⟩,
        ⟨⟨true,1105426⟩,⟨true,1097470⟩⟩, ⟨⟨false,114554⟩,⟨false,115722⟩⟩,
        ⟨⟨true,12327⟩,⟨true,11937⟩⟩, ⟨⟨false,1150⟩,⟨false,1460⟩⟩, ⟨⟨true,314⟩,⟨true,18⟩⟩], [
        ⟨⟨false,12653362196391⟩,⟨false,12666146281649⟩⟩,
        ⟨⟨true,1132927404346⟩,⟨true,1130739208024⟩⟩,
        ⟨⟨false,106224425234⟩,⟨false,106522376731⟩⟩,
        ⟨⟨true,10357673892⟩,⟨true,10319990416⟩⟩, ⟨⟨false,1026492201⟩,⟨false,1031102045⟩⟩,
        ⟨⟨true,104432184⟩,⟨true,103878271⟩⟩, ⟨⟨false,10651545⟩,⟨false,10717532⟩⟩,
        ⟨⟨true,1111516⟩,⟨true,1103519⟩⟩, ⟨⟨false,115196⟩,⟨false,116367⟩⟩,
        ⟨⟨true,12398⟩,⟨true,12007⟩⟩, ⟨⟨false,1156⟩,⟨false,1465⟩⟩, ⟨⟨true,315⟩,⟨true,18⟩⟩,
        ⟨⟨true,93⟩,⟨false,199⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12948060847391⟩,⟨false,12960936806387⟩⟩, [
        ⟨⟨false,12894909067720⟩,⟨false,12907807014758⟩⟩,
        ⟨⟨true,1134647143202⟩,⟨true,1132441734027⟩⟩,
        ⟨⟨false,105876240353⟩,⟨false,106174402329⟩⟩,
        ⟨⟨true,10309764684⟩,⟨true,10272163705⟩⟩, ⟨⟨false,1021274889⟩,⟨false,1025869397⟩⟩,
        ⟨⟨true,103881531⟩,⟨true,103329743⟩⟩, ⟨⟨false,10594010⟩,⟨false,10659761⟩⟩,
        ⟨⟨true,1105458⟩,⟨true,1097454⟩⟩, ⟨⟨false,114538⟩,⟨false,115754⟩⟩,
        ⟨⟨true,12359⟩,⟨true,11921⟩⟩, ⟨⟨false,1134⟩,⟨false,1492⟩⟩, ⟨⟨true,346⟩,⟨true,2⟩⟩], [
        ⟨⟨false,12948060847391⟩,⟨false,12960936806387⟩⟩,
        ⟨⟨true,1139806879269⟩,⟨true,1137598894562⟩⟩,
        ⟨⟨false,106389002449⟩,⟨false,106687871812⟩⟩,
        ⟨⟨true,10361763578⟩,⟨true,10324046047⟩⟩, ⟨⟨false,1026594461⟩,⟨false,1031205497⟩⟩,
        ⟨⟨true,104434871⟩,⟨true,103880881⟩⟩, ⟨⟨false,10651589⟩,⟨false,10717625⟩⟩,
        ⟨⟨true,1111548⟩,⟨true,1103503⟩⟩, ⟨⟨false,115180⟩,⟨false,116399⟩⟩,
        ⟨⟨true,12430⟩,⟨true,11991⟩⟩, ⟨⟨false,1140⟩,⟨false,1497⟩⟩, ⟨⟨true,347⟩,⟨true,2⟩⟩,
        ⟨⟨true,109⟩,⟨false,231⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13126878861951⟩,⟨false,13139784017683⟩⟩, [
        ⟨⟨false,13073718300072⟩,⟨false,13086645506443⟩⟩,
        ⟨⟨true,1136261433253⟩,⟨true,1134045761172⟩⟩,
        ⟨⟨false,105893636679⟩,⟨false,106192008386⟩⟩,
        ⟨⟨true,10309976222⟩,⟨true,10272371479⟩⟩, ⟨⟨false,1021277495⟩,⟨false,1025872102⟩⟩,
        ⟨⟨true,103881593⟩,⟨true,103329756⟩⟩, ⟨⟨false,10593994⟩,⟨false,10659793⟩⟩,
        ⟨⟨true,1105490⟩,⟨true,1097438⟩⟩, ⟨⟨false,114522⟩,⟨false,115786⟩⟩,
        ⟨⟨true,12391⟩,⟨true,11905⟩⟩, ⟨⟨false,1118⟩,⟨false,1524⟩⟩, ⟨⟨true,378⟩,⟨false,14⟩⟩], [
        ⟨⟨false,13126878861951⟩,⟨false,13139784017683⟩⟩,
        ⟨⟨true,1141421274150⟩,⟨true,1139203026540⟩⟩,
        ⟨⟨false,106406400099⟩,⟨false,106705479202⟩⟩,
        ⟨⟨true,10361975130⟩,⟨true,10324253839⟩⟩, ⟨⟨false,1026597067⟩,⟨false,1031208202⟩⟩,
        ⟨⟨true,104434933⟩,⟨true,103880894⟩⟩, ⟨⟨false,10651573⟩,⟨false,10717657⟩⟩,
        ⟨⟨true,1111580⟩,⟨true,1103487⟩⟩, ⟨⟨false,115164⟩,⟨false,116431⟩⟩,
        ⟨⟨true,12462⟩,⟨true,11975⟩⟩, ⟨⟨false,1124⟩,⟨false,1529⟩⟩, ⟨⟨true,379⟩,⟨false,14⟩⟩,
        ⟨⟨true,125⟩,⟨false,263⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13234485191170⟩,⟨false,13247406916108⟩⟩, [
        ⟨⟨false,13181322136283⟩,⟨false,13194265937893⟩⟩,
        ⟨⟨true,1135684711836⟩,⟨true,1133463053528⟩⟩,
        ⟨⟨false,105898560611⟩,⟨false,106197004215⟩⟩,
        ⟨⟨true,10309928855⟩,⟨true,10272323091⟩⟩, ⟨⟨false,1021277967⟩,⟨false,1025872631⟩⟩,
        ⟨⟨true,103881608⟩,⟨true,103329723⟩⟩, ⟨⟨false,10593978⟩,⟨false,10659825⟩⟩,
        ⟨⟨true,1105507⟩,⟨true,1097407⟩⟩, ⟨⟨false,114506⟩,⟨false,115818⟩⟩,
        ⟨⟨true,12408⟩,⟨true,11874⟩⟩, ⟨⟨false,1102⟩,⟨false,1556⟩⟩, ⟨⟨true,395⟩,⟨false,45⟩⟩], [
        ⟨⟨false,13234485191170⟩,⟨false,13247406916108⟩⟩,
        ⟨⟨true,1140844528689⟩,⟨true,1138620295064⟩⟩,
        ⟨⟨false,106411324282⟩,⟨false,106710475279⟩⟩,
        ⟨⟨true,10361927759⟩,⟨true,10324205449⟩⟩, ⟨⟨false,1026597539⟩,⟨false,1031208731⟩⟩,
        ⟨⟨true,104434948⟩,⟨true,103880861⟩⟩, ⟨⟨false,10651557⟩,⟨false,10717689⟩⟩,
        ⟨⟨true,1111597⟩,⟨true,1103456⟩⟩, ⟨⟨false,115148⟩,⟨false,116463⟩⟩,
        ⟨⟨true,12479⟩,⟨true,11944⟩⟩, ⟨⟨false,1108⟩,⟨false,1561⟩⟩, ⟨⟨true,396⟩,⟨false,45⟩⟩,
        ⟨⟨true,141⟩,⟨false,295⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13298702432348⟩,⟨false,13311644204299⟩⟩, [
        ⟨⟨false,13245526137395⟩,⟨false,13258490053929⟩⟩,
        ⟨⟨true,1134412078039⟩,⟨true,1132186394116⟩⟩,
        ⟨⟨false,105924895136⟩,⟨false,106223487822⟩⟩,
        ⟨⟨true,10309362224⟩,⟨true,10271751677⟩⟩, ⟨⟨false,1021290567⟩,⟨false,1025885409⟩⟩,
        ⟨⟨true,103881342⟩,⟨true,103329406⟩⟩, ⟨⟨false,10593964⟩,⟨false,10659859⟩⟩,
        ⟨⟨true,1105523⟩,⟨true,1097375⟩⟩, ⟨⟨false,114490⟩,⟨false,115850⟩⟩,
        ⟨⟨true,12424⟩,⟨true,11842⟩⟩, ⟨⟨false,1086⟩,⟨false,1588⟩⟩, ⟨⟨true,411⟩,⟨false,77⟩⟩], [
        ⟨⟨false,13298702432348⟩,⟨false,13311644204299⟩⟩,
        ⟨⟨true,1139571609962⟩,⟨true,1137343351494⟩⟩,
        ⟨⟨false,106437665150⟩,⟨false,106736965236⟩⟩,
        ⟨⟨true,10361360978⟩,⟨true,10323633890⟩⟩, ⟨⟨false,1026610142⟩,⟨false,1031221511⟩⟩,
        ⟨⟨true,104434682⟩,⟨true,103880544⟩⟩, ⟨⟨false,10651543⟩,⟨false,10717723⟩⟩,
        ⟨⟨true,1111613⟩,⟨true,1103424⟩⟩, ⟨⟨false,115132⟩,⟨false,116495⟩⟩,
        ⟨⟨true,12495⟩,⟨true,11912⟩⟩, ⟨⟨false,1092⟩,⟨false,1593⟩⟩, ⟨⟨true,412⟩,⟨false,77⟩⟩,
        ⟨⟨true,157⟩,⟨false,327⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13336711582698⟩,⟨false,13349671400646⟩⟩, [
        ⟨⟨false,13283512447064⟩,⟨false,13296494479626⟩⟩,
        ⟨⟨true,1133106844810⟩,⟨true,1130878336829⟩⟩,
        ⟨⟨false,105970403823⟩,⟨false,106269172888⟩⟩,
        ⟨⟨true,10307752555⟩,⟨true,10270133158⟩⟩, ⟨⟨false,1021348272⟩,⟨false,1025943565⟩⟩,
        ⟨⟨true,103879268⟩,⟨true,103327265⟩⟩, ⟨⟨false,10594018⟩,⟨false,10659961⟩⟩,
        ⟨⟨true,1105539⟩,⟨true,1097343⟩⟩, ⟨⟨false,114474⟩,⟨false,115882⟩⟩,
        ⟨⟨true,12440⟩,⟨true,11810⟩⟩, ⟨⟨false,1070⟩,⟨false,1620⟩⟩, ⟨⟨true,427⟩,⟨false,109⟩⟩], [
        ⟨⟨false,13336711582698⟩,⟨false,13349671400646⟩⟩,
        ⟨⟨true,1138265568907⟩,⟨true,1136034487419⟩⟩,
        ⟨⟨false,106483202814⟩,⟨false,106782679274⟩⟩,
        ⟨⟨true,10359750255⟩,⟨true,10322014315⟩⟩, ⟨⟨false,1026667885⟩,⟨false,1031279707⟩⟩,
        ⟨⟨true,104432608⟩,⟨true,103878403⟩⟩, ⟨⟨false,10651597⟩,⟨false,10717825⟩⟩,
        ⟨⟨true,1111629⟩,⟨true,1103392⟩⟩, ⟨⟨false,115116⟩,⟨false,116527⟩⟩,
        ⟨⟨true,12511⟩,⟨true,11880⟩⟩, ⟨⟨false,1076⟩,⟨false,1625⟩⟩, ⟨⟨true,428⟩,⟨false,109⟩⟩,
        ⟨⟨true,173⟩,⟨false,359⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13359024038237⟩,⟨false,13371998176286⟩⟩, [
        ⟨⟨false,13305797893839⟩,⟨false,13318794301807⟩⟩,
        ⟨⟨true,1132015396660⟩,⟨true,1129784865149⟩⟩,
        ⟨⟨false,106024246977⟩,⟨false,106323187084⟩⟩,
        ⟨⟨true,10305076952⟩,⟨true,10267445662⟩⟩, ⟨⟨false,1021482169⟩,⟨false,1026078260⟩⟩,
        ⟨⟨true,103872544⟩,⟨true,103320445⟩⟩, ⟨⟨false,10594336⟩,⟨false,10660328⟩⟩,
        ⟨⟨true,1105547⟩,⟨true,1097303⟩⟩, ⟨⟨false,114458⟩,⟨false,115914⟩⟩,
        ⟨⟨true,12456⟩,⟨true,11778⟩⟩, ⟨⟨false,1054⟩,⟨false,1652⟩⟩, ⟨⟨true,443⟩,⟨false,141⟩⟩], [
        ⟨⟨false,13359024038237⟩,⟨false,13371998176286⟩⟩,
        ⟨⟨true,1137172778687⟩,⟨true,1134939674573⟩⟩,
        ⟨⟨false,106537113142⟩,⟨false,106836760675⟩⟩,
        ⟨⟨true,10357071267⟩,⟨true,10319323426⟩⟩, ⟨⟨false,1026801951⟩,⟨false,1031414574⟩⟩,
        ⟨⟨true,104425873⟩,⟨true,103871574⟩⟩, ⟨⟨false,10651915⟩,⟨false,10718193⟩⟩,
        ⟨⟨true,1111637⟩,⟨true,1103352⟩⟩, ⟨⟨false,115100⟩,⟨false,116559⟩⟩,
        ⟨⟨true,12527⟩,⟨true,11848⟩⟩, ⟨⟨false,1060⟩,⟨false,1657⟩⟩, ⟨⟨true,444⟩,⟨false,141⟩⟩,
        ⟨⟨true,189⟩,⟨false,391⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13372014639794⟩,⟨false,13384999342210⟩⟩, [
        ⟨⟨false,13318762023938⟩,⟨false,13331769033258⟩⟩,
        ⟨⟨true,1131190022955⟩,⟨true,1128958015275⟩⟩,
        ⟨⟨false,106077022666⟩,⟨false,106376113681⟩⟩,
        ⟨⟨true,10301687611⟩,⟨true,10264043014⟩⟩, ⟨⟨false,1021700772⟩,⟨false,1026297981⟩⟩,
        ⟨⟨true,103858404⟩,⟨true,103306173⟩⟩, ⟨⟨false,10595234⟩,⟨false,10661278⟩⟩,
        ⟨⟨true,1105510⟩,⟨true,1097218⟩⟩, ⟨⟨false,114442⟩,⟨false,115946⟩⟩,
        ⟨⟨true,12472⟩,⟨true,11746⟩⟩, ⟨⟨false,1038⟩,⟨false,1684⟩⟩, ⟨⟨true,459⟩,⟨false,173⟩⟩], [
        ⟨⟨false,13372014639794⟩,⟨false,13384999342210⟩⟩,
        ⟨⟨true,1136345704900⟩,⟨true,1134111125240⟩⟩,
        ⟨⟨false,106589998489⟩,⟨false,106889797009⟩⟩,
        ⟨⟨true,10353674824⟩,⟨true,10315913663⟩⟩, ⟨⟨false,1027021017⟩,⟨false,1031634757⟩⟩,
        ⟨⟨true,104411702⟩,⟨true,103857272⟩⟩, ⟨⟨false,10652815⟩,⟨false,10719146⟩⟩,
        ⟨⟨true,1111600⟩,⟨true,1103267⟩⟩, ⟨⟨false,115084⟩,⟨false,116591⟩⟩,
        ⟨⟨true,12543⟩,⟨true,11816⟩⟩, ⟨⟨false,1044⟩,⟨false,1689⟩⟩, ⟨⟨true,460⟩,⟨false,173⟩⟩,
        ⟨⟨true,205⟩,⟨false,423⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13379515893316⟩,⟨false,13392508015089⟩⟩, [
        ⟨⟨false,13326240132824⟩,⟨false,13339254582663⟩⟩,
        ⟨⟨true,1130603511812⟩,⟨true,1128370429655⟩⟩,
        ⟨⟨false,106123155826⟩,⟨false,106422372372⟩⟩,
        ⟨⟨true,10298048401⟩,⟨true,10260390514⟩⟩, ⟨⟨false,1021988675⟩,⟨false,1026587227⟩⟩,
        ⟨⟨true,103835584⟩,⟨true,103283180⟩⟩, ⟨⟨false,10597030⟩,⟨false,10663130⟩⟩,
        ⟨⟨true,1105389⟩,⟨true,1097047⟩⟩, ⟨⟨false,114428⟩,⟨false,115980⟩⟩,
        ⟨⟨true,12488⟩,⟨true,11714⟩⟩, ⟨⟨false,1022⟩,⟨false,1716⟩⟩, ⟨⟨true,475⟩,⟨false,205⟩⟩], [
        ⟨⟨false,13379515893316⟩,⟨false,13392508015089⟩⟩,
        ⟨⟨true,1135757367932⟩,⟨true,1133521713863⟩⟩,
        ⟨⟨false,106636276097⟩,⟨false,106936200286⟩⟩,
        ⟨⟨true,10350024156⟩,⟨true,10312249681⟩⟩, ⟨⟨false,1027309834⟩,⟨false,1031924917⟩⟩,
        ⟨⟨true,104388806⟩,⟨true,103834206⟩⟩, ⟨⟨false,10654614⟩,⟨false,10721006⟩⟩,
        ⟨⟨true,1111478⟩,⟨true,1103095⟩⟩, ⟨⟨false,115070⟩,⟨false,116625⟩⟩,
        ⟨⟨true,12559⟩,⟨true,11784⟩⟩, ⟨⟨false,1028⟩,⟨false,1721⟩⟩, ⟨⟨true,476⟩,⟨false,205⟩⟩,
        ⟨⟨true,221⟩,⟨false,455⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13383811862030⟩,⟨false,13396809007313⟩⟩, [
        ⟨⟨false,13330517387748⟩,⟨false,13343536870956⟩⟩,
        ⟨⟨true,1130204576607⟩,⟨true,1127970726514⟩⟩,
        ⟨⟨false,106160441152⟩,⟨false,106459758098⟩⟩,
        ⟨⟨true,10294556484⟩,⟨true,10256886275⟩⟩, ⟨⟨false,1022316378⟩,⟨false,1026916382⟩⟩,
        ⟨⟨true,103804786⟩,⟨true,103252178⟩⟩, ⟨⟨false,10599910⟩,⟨false,10666077⟩⟩,
        ⟨⟨true,1105140⟩,⟨true,1096746⟩⟩, ⟨⟨false,114431⟩,⟨false,116031⟩⟩,
        ⟨⟨true,12504⟩,⟨true,11682⟩⟩, ⟨⟨false,1006⟩,⟨false,1748⟩⟩, ⟨⟨true,491⟩,⟨false,237⟩⟩], [
        ⟨⟨false,13383811862030⟩,⟨false,13396809007313⟩⟩,
        ⟨⟨true,1135356680043⟩,⟨true,1133120257594⟩⟩,
        ⟨⟨false,106673725911⟩,⟨false,106973750680⟩⟩,
        ⟨⟨true,10346516768⟩,⟨true,10308729945⟩⟩, ⟨⟨false,1027638996⟩,⟨false,1032255535⟩⟩,
        ⟨⟨true,104357869⟩,⟨true,103803063⟩⟩, ⟨⟨false,10657508⟩,⟨false,10723966⟩⟩,
        ⟨⟨true,1111226⟩,⟨true,1102794⟩⟩, ⟨⟨false,115073⟩,⟨false,116676⟩⟩,
        ⟨⟨true,12575⟩,⟨true,11752⟩⟩, ⟨⟨false,1012⟩,⟨false,1753⟩⟩, ⟨⟨true,492⟩,⟨false,237⟩⟩,
        ⟨⟨true,237⟩,⟨false,487⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13386251981335⟩,⟨false,13399252430660⟩⟩, [
        ⟨⟨false,13332943227061⟩,⟨false,13345966017062⟩⟩,
        ⟨⟨true,1129942146890⟩,⟨true,1127707759377⟩⟩,
        ⟨⟨false,106188875190⟩,⟨false,106488270215⟩⟩,
        ⟨⟨true,10291470925⟩,⟨true,10253789951⟩⟩, ⟨⟨false,1022651718⟩,⟨false,1027253178⟩⟩,
        ⟨⟨true,103768304⟩,⟨true,103215466⟩⟩, ⟨⟨false,10603867⟩,⟨false,10670103⟩⟩,
        ⟨⟨true,1104729⟩,⟨true,1096285⟩⟩, ⟨⟨false,114455⟩,⟨false,116103⟩⟩,
        ⟨⟨true,12520⟩,⟨true,11650⟩⟩, ⟨⟨false,990⟩,⟨false,1780⟩⟩, ⟨⟨true,507⟩,⟨false,269⟩⟩], [
        ⟨⟨false,13386251981335⟩,⟨false,13399252430660⟩⟩,
        ⟨⟨true,1135092700671⟩,⟨true,1132855740005⟩⟩,
        ⟨⟨false,106702328382⟩,⟨false,107002431433⟩⟩,
        ⟨⟨true,10343412875⟩,⟨true,10305615247⟩⟩, ⟨⟨false,1027976337⟩,⟨false,1032594336⟩⟩,
        ⟨⟨true,104321168⟩,⟨true,103766134⟩⟩, ⟨⟨false,10661487⟩,⟨false,10728018⟩⟩,
        ⟨⟨true,1110813⟩,⟨true,1102330⟩⟩, ⟨⟨false,115097⟩,⟨false,116748⟩⟩,
        ⟨⟨true,12591⟩,⟨true,11720⟩⟩, ⟨⟨false,996⟩,⟨false,1785⟩⟩, ⟨⟨true,508⟩,⟨false,269⟩⟩,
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
        (hz : (⟨⟨false,991523878620⟩,⟨false,1001340946725⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,991523878620⟩,⟨false,1001340946725⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z106B1
