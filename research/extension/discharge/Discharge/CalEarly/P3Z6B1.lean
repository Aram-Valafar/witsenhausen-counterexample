import Discharge.CalEarly.P3Z6D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z6B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z6D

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

private def midA : Iv := ⟨⟨false,22361112265554⟩,⟨false,22363152285341⟩⟩
private def halfA : Iv := ⟨⟨false,4005080404297⟩,⟨false,4005143869040⟩⟩
private def midB : Iv := ⟨⟨false,30569123949134⟩,⟨false,30570175691398⟩⟩
private def halfB : Iv := ⟨⟨false,4201879537018⟩,⟨false,4202931279282⟩⟩
private def midDiff : Iv := ⟨⟨true,8208011683583⟩,⟨true,8207023406056⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132363287994⟩,⟨true,4132311135479⟩⟩,
    ⟨⟨false,131902337186⟩,⟨false,131903268749⟩⟩, ⟨⟨false,1165323884⟩,⟨false,1165414848⟩⟩,
    ⟨⟨true,13631886⟩,⟨true,13631750⟩⟩, ⟨⟨true,1034123⟩,⟨true,1034030⟩⟩,
    ⟨⟨false,11008⟩,⟨false,11013⟩⟩, ⟨⟨false,1331⟩,⟨false,1335⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132307250965⟩,⟨false,4132367208594⟩⟩,
    ⟨⟨false,133799466296⟩,⟨false,133835507549⟩⟩, ⟨⟨false,1492779587⟩,⟨false,1493454792⟩⟩,
    ⟨⟨true,13131926⟩,⟨true,13118860⟩⟩, ⟨⟨true,1377509⟩,⟨true,1376200⟩⟩,
    ⟨⟨false,6488⟩,⟨false,6512⟩⟩, ⟨⟨false,2181⟩,⟨false,2190⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1757321067722⟩,⟨false,1757895901982⟩⟩, [
        ⟨⟨false,1746304749383⟩,⟨false,1746884758195⟩⟩,
        ⟨⟨true,195777823863⟩,⟨true,195623306506⟩⟩,
        ⟨⟨false,21944125417⟩,⟨false,21971726923⟩⟩, ⟨⟨true,2469229632⟩,⟨true,2464950357⟩⟩,
        ⟨⟨false,277258241⟩,⟨false,277875072⟩⟩, ⟨⟨true,31312807⟩,⟨true,31227720⟩⟩,
        ⟨⟨false,3521817⟩,⟨false,3533237⟩⟩, ⟨⟨true,399216⟩,⟨true,397690⟩⟩,
        ⟨⟨false,44952⟩,⟨false,45178⟩⟩, ⟨⟨true,5139⟩,⟨true,5068⟩⟩,
        ⟨⟨false,552⟩,⟨false,605⟩⟩, ⟨⟨true,91⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1757321067722⟩,⟨false,1757895901982⟩⟩,
        ⟨⟨true,197015291044⟩,⟨true,196860762730⟩⟩,
        ⟨⟨false,22083315930⟩,⟨false,22110986690⟩⟩, ⟨⟨true,2484922477⟩,⟨true,2480627578⟩⟩,
        ⟨⟨false,279026314⟩,⟨false,279645816⟩⟩, ⟨⟨true,31512876⟩,⟨true,31427382⟩⟩,
        ⟨⟨false,3544392⟩,⟨false,3555872⟩⟩, ⟨⟨true,401779⟩,⟨true,400244⟩⟩,
        ⟨⟨false,45243⟩,⟨false,45469⟩⟩, ⟨⟨true,5171⟩,⟨true,5100⟩⟩,
        ⟨⟨false,557⟩,⟨false,606⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3043468935988⟩,⟨false,3044415681286⟩⟩, [
        ⟨⟨false,3026335358071⟩,⟨false,3027291069012⟩⟩,
        ⟨⟨true,320695959791⟩,⟨true,320439233593⟩⟩,
        ⟨⟨false,34137247048⟩,⟨false,34181401719⟩⟩, ⟨⟨true,3664800861⟩,⟨true,3658242669⟩⟩,
        ⟨⟨false,394250187⟩,⟨false,395156668⟩⟩, ⟨⟨true,42838221⟩,⟨true,42717998⟩⟩,
        ⟨⟨false,4652271⟩,⟨false,4667849⟩⟩, ⟨⟨true,511120⟩,⟨true,509084⟩⟩,
        ⟨⟨false,55930⟩,⟨false,56251⟩⟩, ⟨⟨true,6255⟩,⟨true,6133⟩⟩,
        ⟨⟨false,634⟩,⟨false,738⟩⟩, ⟨⟨true,127⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3043468935988⟩,⟨false,3044415681286⟩⟩,
        ⟨⟨true,322532063476⟩,⟨true,322275366259⟩⟩,
        ⟨⟨false,34335133047⟩,⟨false,34379386293⟩⟩, ⟨⟨true,3686264715⟩,⟨true,3679684674⟩⟩,
        ⟨⟨false,396585431⟩,⟨false,397495533⟩⟩, ⟨⟨true,43094312⟩,⟨true,42973560⟩⟩,
        ⟨⟨false,4680364⟩,⟨false,4696016⟩⟩, ⟨⟨true,514230⟩,⟨true,512180⟩⟩,
        ⟨⟨false,56276⟩,⟨false,56596⟩⟩, ⟨⟨true,6293⟩,⟨true,6168⟩⟩,
        ⟨⟨false,640⟩,⟨false,740⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3977005982514⟩,⟨false,3978187299144⟩⟩, [
        ⟨⟨false,3956655842549⟩,⟨false,3957848726834⟩⟩,
        ⟨⟨true,397914465165⟩,⟨true,397590439870⟩⟩,
        ⟨⟨false,40551736411⟩,⟨false,40605562789⟩⟩, ⟨⟨true,4200614158⟩,⟨true,4192900236⟩⟩,
        ⟨⟨false,438925287⟩,⟨false,439958397⟩⟩, ⟨⟨true,46593490⟩,⟨true,46460045⟩⟩,
        ⟨⟨false,4966441⟩,⟨false,4983383⟩⟩, ⟨⟨true,537708⟩,⟨true,535507⟩⟩,
        ⟨⟨false,58136⟩,⟨false,58518⟩⟩, ⟨⟨true,6469⟩,⟨true,6296⟩⟩,
        ⟨⟨false,625⟩,⟨false,778⟩⟩, ⟨⟨true,159⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3977005982514⟩,⟨false,3978187299144⟩⟩,
        ⟨⟨true,400018635042⟩,⟨true,399694679799⟩⟩,
        ⟨⟨false,40772025174⟩,⟨false,40825961784⟩⟩, ⟨⟨true,4223956795⟩,⟨true,4216218750⟩⟩,
        ⟨⟨false,441418084⟩,⟨false,442455122⟩⟩, ⟨⟨true,46862878⟩,⟨true,46728865⟩⟩,
        ⟨⟨false,4995655⟩,⟨false,5012672⟩⟩, ⟨⟨true,540912⟩,⟨true,538698⟩⟩,
        ⟨⟨false,58491⟩,⟨false,58871⟩⟩, ⟨⟨true,6508⟩,⟨true,6331⟩⟩,
        ⟨⟨false,631⟩,⟨false,780⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4649011872934⟩,⟨false,4650336611131⟩⟩, [
        ⟨⟨false,4627088863799⟩,⟨false,4628426841149⟩⟩,
        ⟨⟨true,443736122217⟩,⟨true,443367857058⟩⟩,
        ⟨⟨false,43689334903⟩,⟨false,43748628116⟩⟩, ⟨⟨true,4417018805⟩,⟨true,4408755613⟩⟩,
        ⟨⟨false,453829542⟩,⟨false,454912956⟩⟩, ⟨⟨true,47630632⟩,⟨true,47492784⟩⟩,
        ⟨⟨false,5038233⟩,⟨false,5055574⟩⟩, ⟨⟨true,542769⟩,⟨true,540493⟩⟩,
        ⟨⟨false,58463⟩,⟨false,58894⟩⟩, ⟨⟨true,6518⟩,⟨true,6296⟩⟩,
        ⟨⟨false,609⟩,⟨false,810⟩⟩, ⟨⟨true,191⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4649011872934⟩,⟨false,4650336611131⟩⟩,
        ⟨⟨true,445948472648⟩,⟨true,445580305255⟩⟩,
        ⟨⟨false,43917095217⟩,⟨false,43976502964⟩⟩, ⟨⟨true,4440879909⟩,⟨true,4432591854⟩⟩,
        ⟨⟨false,456358338⟩,⟨false,457445765⟩⟩, ⟨⟨true,47902540⟩,⟨true,47764115⟩⟩,
        ⟨⟨false,5067624⟩,⟨false,5085041⟩⟩, ⟨⟨true,545984⟩,⟨true,543699⟩⟩,
        ⟨⟨false,58818⟩,⟨false,59248⟩⟩, ⟨⟨true,6557⟩,⟨true,6331⟩⟩,
        ⟨⟨false,615⟩,⟨false,812⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5128762409921⟩,⟨false,5130171402496⟩⟩, [
        ⟨⟨false,5106146172824⟩,⟨false,5107569396209⟩⟩,
        ⟨⟨true,469424725522⟩,⟨true,469027356292⟩⟩,
        ⟨⟨false,45072300964⟩,⟨false,45134540546⟩⟩, ⟨⟨true,4492246038⟩,⟨true,4483745337⟩⟩,
        ⟨⟨false,457919569⟩,⟨false,459020370⟩⟩, ⟨⟨true,47856179⟩,⟨true,47717098⟩⟩,
        ⟨⟨false,5050586⟩,⟨false,5068041⟩⟩, ⟨⟨true,543484⟩,⟨true,541155⟩⟩,
        ⟨⟨false,58477⟩,⟨false,58956⟩⟩, ⟨⟨true,6550⟩,⟨true,6280⟩⟩,
        ⟨⟨false,593⟩,⟨false,842⟩⟩, ⟨⟨true,223⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5128762409921⟩,⟨false,5130171402496⟩⟩,
        ⟨⟨true,471674651096⟩,⟨true,471277394020⟩⟩,
        ⟨⟨false,45302111465⟩,⟨false,45364467023⟩⟩, ⟨⟨true,4516219797⟩,⟨true,4507694024⟩⟩,
        ⟨⟨false,460454564⟩,⟨false,461559399⟩⟩, ⟨⟨true,48128433⟩,⟨true,47988771⟩⟩,
        ⟨⟨false,5079994⟩,⟨false,5097528⟩⟩, ⟨⟨true,546701⟩,⟨true,544362⟩⟩,
        ⟨⟨false,58832⟩,⟨false,59310⟩⟩, ⟨⟨true,6589⟩,⟨true,6315⟩⟩,
        ⟨⟨false,599⟩,⟨false,844⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5468433609914⟩,⟨false,5469889431592⟩⟩, [
        ⟨⟨false,5445558399865⟩,⟨false,5447028978872⟩⟩,
        ⟨⟨true,482605147304⟩,⟨true,482188554109⟩⟩,
        ⟨⟨false,45588778285⟩,⟨false,45652489640⟩⟩, ⟨⟨true,4512833842⟩,⟨true,4504244833⟩⟩,
        ⟨⟨false,458741933⟩,⟨false,459847567⟩⟩, ⟨⟨true,47889764⟩,⟨true,47750402⟩⟩,
        ⟨⟨false,5051924⟩,⟨false,5069439⟩⟩, ⟨⟨true,543564⟩,⟨true,541186⟩⟩,
        ⟨⟨false,58461⟩,⟨false,58988⟩⟩, ⟨⟨true,6582⟩,⟨true,6264⟩⟩,
        ⟨⟨false,577⟩,⟨false,874⟩⟩, ⟨⟨true,255⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5468433609914⟩,⟨false,5469889431592⟩⟩,
        ⟨⟨true,484865346081⟩,⟨true,484448870612⟩⟩,
        ⟨⟨false,45819001136⟩,⟨false,45882828886⟩⟩, ⟨⟨true,4536824352⟩,⟨true,4528210228⟩⟩,
        ⟨⟨false,461277611⟩,⟨false,462387280⟩⟩, ⟨⟨true,48162045⟩,⟨true,48022104⟩⟩,
        ⟨⟨false,5081335⟩,⟨false,5098927⟩⟩, ⟨⟨true,546781⟩,⟨true,544393⟩⟩,
        ⟨⟨false,58816⟩,⟨false,59342⟩⟩, ⟨⟨true,6621⟩,⟨true,6299⟩⟩,
        ⟨⟨false,583⟩,⟨false,876⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5706941553070⟩,⟨false,5708421263054⟩⟩, [
        ⟨⟨false,5683995656547⟩,⟨false,5685490353116⟩⟩,
        ⟨⟨true,488321999958⟩,⟨true,487892614285⟩⟩,
        ⟨⟨false,45729581125⟩,⟨false,45793927527⟩⟩, ⟨⟨true,4516432482⟩,⟨true,4507818774⟩⟩,
        ⟨⟨false,458834851⟩,⟨false,459941392⟩⟩, ⟨⟨true,47892281⟩,⟨true,47752849⟩⟩,
        ⟨⟨false,5051966⟩,⟨false,5069530⟩⟩, ⟨⟨true,543596⟩,⟨true,541170⟩⟩,
        ⟨⟨false,58445⟩,⟨false,59020⟩⟩, ⟨⟨true,6614⟩,⟨true,6248⟩⟩,
        ⟨⟨false,561⟩,⟨false,906⟩⟩, ⟨⟨true,287⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5706941553070⟩,⟨false,5708421263054⟩⟩,
        ⟨⟨true,490583991556⟩,⟨true,490154724865⟩⟩,
        ⟨⟨false,45959850625⟩,⟨false,46024313510⟩⟩, ⟨⟨true,4540424235⟩,⟨true,4531785407⟩⟩,
        ⟨⟨false,461370561⟩,⟨false,462481140⟩⟩, ⟨⟨true,48164562⟩,⟨true,48024552⟩⟩,
        ⟨⟨false,5081377⟩,⟨false,5099018⟩⟩, ⟨⟨true,546813⟩,⟨true,544377⟩⟩,
        ⟨⟨false,58800⟩,⟨false,59374⟩⟩, ⟨⟨true,6653⟩,⟨true,6283⟩⟩,
        ⟨⟨false,567⟩,⟨false,908⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5873033216117⟩,⟨false,5874523306045⟩⟩, [
        ⟨⟨false,5850078991446⟩,⟨false,5851584122018⟩⟩,
        ⟨⟨true,489825637993⟩,⟨true,489387649965⟩⟩,
        ⟨⟨false,45746092834⟩,⟨false,45810619018⟩⟩, ⟨⟨true,4516637676⟩,⟨true,4508020650⟩⟩,
        ⟨⟨false,458837449⟩,⟨false,459944084⟩⟩, ⟨⟨true,47892344⟩,⟨true,47752864⟩⟩,
        ⟨⟨false,5051950⟩,⟨false,5069562⟩⟩, ⟨⟨true,543628⟩,⟨true,541154⟩⟩,
        ⟨⟨false,58429⟩,⟨false,59052⟩⟩, ⟨⟨true,6646⟩,⟨true,6232⟩⟩,
        ⟨⟨false,545⟩,⟨false,938⟩⟩, ⟨⟨true,319⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5873033216117⟩,⟨false,5874523306045⟩⟩,
        ⟨⟨true,492087731369⟩,⟨true,491649862310⟩⟩,
        ⟨⟨false,45976363650⟩,⟨false,46041006328⟩⟩, ⟨⟨true,4540629447⟩,⟨true,4531987302⟩⟩,
        ⟨⟨false,461373159⟩,⟨false,462483832⟩⟩, ⟨⟨true,48164625⟩,⟨true,48024567⟩⟩,
        ⟨⟨false,5081361⟩,⟨false,5099050⟩⟩, ⟨⟨true,546845⟩,⟨true,544361⟩⟩,
        ⟨⟨false,58784⟩,⟨false,59406⟩⟩, ⟨⟨true,6685⟩,⟨true,6267⟩⟩,
        ⟨⟨false,551⟩,⟨false,940⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5987739073625⟩,⟨false,5989236290127⟩⟩, [
        ⟨⟨false,5964781729680⟩,⟨false,5966294014171⟩⟩,
        ⟨⟨true,489144887465⟩,⟨true,488701028411⟩⟩,
        ⟨⟨false,45752264318⟩,⟨false,45816869634⟩⟩, ⟨⟨true,4516574579⟩,⟨true,4507956349⟩⟩,
        ⟨⟨false,458838121⟩,⟨false,459944819⟩⟩, ⟨⟨true,47892357⟩,⟨true,47752829⟩⟩,
        ⟨⟨false,5051934⟩,⟨false,5069594⟩⟩, ⟨⟨true,543645⟩,⟨true,541123⟩⟩,
        ⟨⟨false,58413⟩,⟨false,59084⟩⟩, ⟨⟨true,6663⟩,⟨true,6201⟩⟩,
        ⟨⟨false,529⟩,⟨false,970⟩⟩, ⟨⟨true,336⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5987739073625⟩,⟨false,5989236290127⟩⟩,
        ⟨⟨true,491406948853⟩,⟨true,490963209044⟩⟩,
        ⟨⟨false,45982535480⟩,⟨false,46047257299⟩⟩, ⟨⟨true,4540566345⟩,⟨true,4531922997⟩⟩,
        ⟨⟨false,461373831⟩,⟨false,462484567⟩⟩, ⟨⟨true,48164638⟩,⟨true,48024532⟩⟩,
        ⟨⟨false,5081345⟩,⟨false,5099082⟩⟩, ⟨⟨true,546862⟩,⟨true,544330⟩⟩,
        ⟨⟨false,58768⟩,⟨false,59438⟩⟩, ⟨⟨true,6702⟩,⟨true,6236⟩⟩,
        ⟨⟨false,535⟩,⟨false,972⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6066301527136⟩,⟨false,6067806922175⟩⟩, [
        ⟨⟨false,6043326061322⟩,⟨false,6044846601845⟩⟩,
        ⟨⟨true,487496300772⟩,⟨true,487048369287⟩⟩,
        ⟨⟨false,45788344607⟩,⟨false,45853112161⟩⟩, ⟨⟨true,4515754658⟩,⟨true,4507130756⟩⟩,
        ⟨⟨false,458857364⟩,⟨false,459964271⟩⟩, ⟨⟨true,47891915⟩,⟨true,47752336⟩⟩,
        ⟨⟨false,5051924⟩,⟨false,5069632⟩⟩, ⟨⟨true,543661⟩,⟨true,541091⟩⟩,
        ⟨⟨false,58397⟩,⟨false,59116⟩⟩, ⟨⟨true,6679⟩,⟨true,6169⟩⟩,
        ⟨⟨false,513⟩,⟨false,1002⟩⟩, ⟨⟨true,352⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6066301527136⟩,⟨false,6067806922175⟩⟩,
        ⟨⟨true,489757950203⟩,⟨true,489310139007⟩⟩,
        ⟨⟨false,46018625439⟩,⟨false,46083509503⟩⟩, ⟨⟨true,4539746190⟩,⟨true,4531097171⟩⟩,
        ⟨⟨false,461393081⟩,⟨false,462504025⟩⟩, ⟨⟨true,48164196⟩,⟨true,48024039⟩⟩,
        ⟨⟨false,5081335⟩,⟨false,5099120⟩⟩, ⟨⟨true,546878⟩,⟨true,544298⟩⟩,
        ⟨⟨false,58752⟩,⟨false,59470⟩⟩, ⟨⟨true,6718⟩,⟨true,6204⟩⟩,
        ⟨⟨false,519⟩,⟨false,1004⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6119665147449⟩,⟨false,6121178354199⟩⟩, [
        ⟨⟨false,6096654303384⟩,⟨false,6098182746158⟩⟩,
        ⟨⟨true,485570663880⟩,⟨true,485119869690⟩⟩,
        ⟨⟨false,45858888056⟩,⟨false,45923851167⟩⟩, ⟨⟨true,4513133902⟩,⟨true,4504499335⟩⟩,
        ⟨⟨false,458956014⟩,⟨false,460063511⟩⟩, ⟨⟨true,47888175⟩,⟨true,47748523⟩⟩,
        ⟨⟨false,5052045⟩,⟨false,5069801⟩⟩, ⟨⟨true,543677⟩,⟨true,541059⟩⟩,
        ⟨⟨false,58381⟩,⟨false,59148⟩⟩, ⟨⟨true,6695⟩,⟨true,6137⟩⟩,
        ⟨⟨false,497⟩,⟨false,1034⟩⟩, ⟨⟨true,368⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6119665147449⟩,⟨false,6121178354199⟩⟩,
        ⟨⟨true,487830998969⟩,⟨true,487380326722⟩⟩,
        ⟨⟨false,46089218382⟩,⟨false,46154297998⟩⟩, ⟨⟨true,4537123549⟩,⟨true,4528463860⟩⟩,
        ⟨⟨false,461491805⟩,⟨false,462603339⟩⟩, ⟨⟨true,48160453⟩,⟨true,48020226⟩⟩,
        ⟨⟨false,5081456⟩,⟨false,5099290⟩⟩, ⟨⟨true,546894⟩,⟨true,544266⟩⟩,
        ⟨⟨false,58736⟩,⟨false,59502⟩⟩, ⟨⟨true,6734⟩,⟨true,6172⟩⟩,
        ⟨⟨false,503⟩,⟨false,1036⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6155613280252⟩,⟨false,6157133280526⟩⟩, [
        ⟨⟨false,6132554743124⟩,⟨false,6134090063340⟩⟩,
        ⟨⟨true,483729190002⟩,⟨true,483276360312⟩⟩,
        ⟨⟨false,45954027751⟩,⟨false,46019185893⟩⟩, ⟨⟨true,4508183086⟩,⟨true,4499533970⟩⟩,
        ⟨⟨false,459215435⟩,⟨false,460323968⟩⟩, ⟨⟨true,47874510⟩,⟨true,47734746⟩⟩,
        ⟨⟨false,5052746⟩,⟨false,5070557⟩⟩, ⟨⟨true,543662⟩,⟨true,540996⟩⟩,
        ⟨⟨false,58365⟩,⟨false,59180⟩⟩, ⟨⟨true,6711⟩,⟨true,6105⟩⟩,
        ⟨⟨false,481⟩,⟨false,1066⟩⟩, ⟨⟨true,384⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6155613280252⟩,⟨false,6157133280526⟩⟩,
        ⟨⟨true,485987043370⟩,⟨true,485534337542⟩⟩,
        ⟨⟨false,46184488136⟩,⟨false,46249762785⟩⟩, ⟨⟨true,4532165870⟩,⟨true,4523491623⟩⟩,
        ⟨⟨false,461751591⟩,⟨false,462864163⟩⟩, ⟨⟨true,48146769⟩,⟨true,48006429⟩⟩,
        ⟨⟨false,5082160⟩,⟨false,5100046⟩⟩, ⟨⟨true,546879⟩,⟨true,544203⟩⟩,
        ⟨⟨false,58720⟩,⟨false,59534⟩⟩, ⟨⟨true,6750⟩,⟨true,6140⟩⟩,
        ⟨⟨false,487⟩,⟨false,1068⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6179629696001⟩,⟨false,6181155265375⟩⟩, [
        ⟨⟨false,6156517737613⟩,⟨false,6158058695799⟩⟩,
        ⟨⟨true,482134623984⟩,⟨true,481680334480⟩⟩,
        ⟨⟨false,46060592147⟩,⟨false,46125927202⟩⟩, ⟨⟨true,4501030477⟩,⟨true,4492364400⟩⟩,
        ⟨⟨false,459697563⟩,⟨false,460807610⟩⟩, ⟨⟨true,47841895⟩,⟨true,47701962⟩⟩,
        ⟨⟨false,5054940⟩,⟨false,5072809⟩⟩, ⟨⟨true,543535⟩,⟨true,540820⟩⟩,
        ⟨⟨false,58351⟩,⟨false,59214⟩⟩, ⟨⟨true,6727⟩,⟨true,6073⟩⟩,
        ⟨⟨false,465⟩,⟨false,1098⟩⟩, ⟨⟨true,400⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6179629696001⟩,⟨false,6181155265375⟩⟩,
        ⟨⟨true,484388891807⟩,⟨true,483934727990⟩⟩,
        ⟨⟨false,46291294232⟩,⟨false,46356745833⟩⟩, ⟨⟨true,4524996897⟩,⟨true,4516305675⟩⟩,
        ⟨⟨false,462234833⟩,⟨false,463348918⟩⟩, ⟨⟨true,48114078⟩,⟨true,47973565⟩⟩,
        ⟨⟨false,5084361⟩,⟨false,5102304⟩⟩, ⟨⟨true,546752⟩,⟨true,544027⟩⟩,
        ⟨⟨false,58706⟩,⟨false,59568⟩⟩, ⟨⟨true,6766⟩,⟨true,6108⟩⟩,
        ⟨⟨false,471⟩,⟨false,1100⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6195542285211⟩,⟨false,6197072232212⟩⟩, [
        ⟨⟨false,6172376890250⟩,⟨false,6173922278000⟩⟩,
        ⟨⟨true,480836473981⟩,⟨true,480381123134⟩⟩,
        ⟨⟨false,46167155910⟩,⟨false,46232642821⟩⟩, ⟨⟨true,4492257419⟩,⟨true,4483573632⟩⟩,
        ⟨⟨false,460421895⟩,⟨false,461533843⟩⟩, ⟨⟨true,47781943⟩,⟨true,47641775⟩⟩,
        ⟨⟨false,5059897⟩,⟨false,5077832⟩⟩, ⟨⟨true,543144⟩,⟨true,540379⟩⟩,
        ⟨⟨false,58362⟩,⟨false,59273⟩⟩, ⟨⟨true,6743⟩,⟨true,6041⟩⟩,
        ⟨⟨false,449⟩,⟨false,1130⟩⟩, ⟨⟨true,416⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6195542285211⟩,⟨false,6197072232212⟩⟩,
        ⟨⟨true,483086342499⟩,⟨true,482631119006⟩⟩,
        ⟨⟨false,46398221218⟩,⟨false,46463824764⟩⟩, ⟨⟨true,4516193762⟩,⟨true,4507484811⟩⟩,
        ⟨⟨false,462961664⟩,⟨false,464077651⟩⟩, ⟨⟨true,48053917⟩,⟨true,47913167⟩⟩,
        ⟨⟨false,5089334⟩,⟨false,5107343⟩⟩, ⟨⟨true,546359⟩,⟨true,543586⟩⟩,
        ⟨⟨false,58717⟩,⟨false,59627⟩⟩, ⟨⟨true,6782⟩,⟨true,6076⟩⟩,
        ⟨⟨false,455⟩,⟨false,1132⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6205998495568⟩,⟨false,6207531774268⟩⟩, [
        ⟨⟨false,6182783642355⟩,⟨false,6184332398355⟩⟩,
        ⟨⟨true,479824636045⟩,⟨true,479368499233⟩⟩,
        ⟨⟨false,46265737000⟩,⟨false,46331349595⟩⟩, ⟨⟨true,4482633074⟩,⟨true,4473932121⟩⟩,
        ⟨⟨false,461363450⟩,⟨false,462477551⟩⟩, ⟨⟨true,47689663⟩,⟨true,47549195⟩⟩,
        ⟨⟨false,5068941⟩,⟨false,5086953⟩⟩, ⟨⟨true,542275⟩,⟨true,539460⟩⟩,
        ⟨⟨false,58425⟩,⟨false,59386⟩⟩, ⟨⟨true,6759⟩,⟨true,6009⟩⟩,
        ⟨⟨false,433⟩,⟨false,1162⟩⟩, ⟨⟨true,432⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6205998495568⟩,⟨false,6207531774268⟩⟩,
        ⟨⟨true,482069675909⟩,⟨true,481613667688⟩⟩,
        ⟨⟨false,46497274691⟩,⟨false,46563004059⟩⟩, ⟨⟨true,4506523106⟩,⟨true,4497796955⟩⟩,
        ⟨⟨false,463907766⟩,⟨false,465025915⟩⟩, ⟨⟨true,47961189⟩,⟨true,47820137⟩⟩,
        ⟨⟨false,5098422⟩,⟨false,5116508⟩⟩, ⟨⟨true,545486⟩,⟨true,542662⟩⟩,
        ⟨⟨false,58782⟩,⟨false,59740⟩⟩, ⟨⟨true,6798⟩,⟨true,6044⟩⟩,
        ⟨⟨false,439⟩,⟨false,1164⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6212812596675⟩,⟨false,6214348345303⟩⟩, [
        ⟨⟨false,6189554529363⟩,⟨false,6191105779335⟩⟩,
        ⟨⟨true,479061795932⟩,⟨true,478605079529⟩⟩,
        ⟨⟨false,46351814421⟩,⟨false,46417528230⟩⟩, ⟨⟨true,4472905321⟩,⟨true,4464188592⟩⟩,
        ⟨⟨false,462464492⟩,⟨false,463580896⟩⟩, ⟨⟨true,47564867⟩,⟨true,47424043⟩⟩,
        ⟨⟨false,5083088⟩,⟨false,5101190⟩⟩, ⟨⟨true,540687⟩,⟨true,537819⟩⟩,
        ⟨⟨false,58586⟩,⟨false,59595⟩⟩, ⟨⟨true,6762⟩,⟨true,5964⟩⟩,
        ⟨⟨false,417⟩,⟨false,1194⟩⟩, ⟨⟨true,448⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6212812596675⟩,⟨false,6214348345303⟩⟩,
        ⟨⟨true,481301951978⟩,⟨true,480845364851⟩⟩,
        ⟨⟨false,46583904895⟩,⟨false,46649735660⟩⟩, ⟨⟨true,4496732686⟩,⟨true,4487990714⟩⟩,
        ⟨⟨false,465015924⟩,⟨false,466136382⟩⟩, ⟨⟨true,47835580⟩,⟨true,47694176⟩⟩,
        ⟨⟨false,5112662⟩,⟨false,5130838⟩⟩, ⟨⟨true,543888⟩,⟨true,541011⟩⟩,
        ⟨⟨false,58944⟩,⟨false,59950⟩⟩, ⟨⟨true,6801⟩,⟨true,5999⟩⟩,
        ⟨⟨false,423⟩,⟨false,1196⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5762974291914⟩,⟨false,5769940938945⟩⟩, [
        ⟨⟨false,5725836157295⟩,⟨false,5732810639251⟩⟩,
        ⟨⟨true,651467317393⟩,⟨true,650156319701⟩⟩,
        ⟨⟨false,73923141516⟩,⟨false,74131999117⟩⟩, ⟨⟨true,8446970932⟩,⟨true,8416294345⟩⟩,
        ⟨⟨false,959472575⟩,⟨false,963766486⟩⟩, ⟨⟨true,110105940⟩,⟨true,109523621⟩⟩,
        ⟨⟨false,12518086⟩,⟨false,12595345⟩⟩, ⟨⟨true,1442664⟩,⟨true,1432548⟩⟩,
        ⟨⟨false,164126⟩,⟨false,165462⟩⟩, ⟨⟨true,19016⟩,⟨true,18812⟩⟩,
        ⟨⟨false,2137⟩,⟨false,2208⟩⟩, ⟨⟨true,279⟩,⟨true,223⟩⟩], [
        ⟨⟨false,5762974291914⟩,⟨false,5769940938945⟩⟩,
        ⟨⟨true,655698167488⟩,⟨true,654384603696⟩⟩,
        ⟨⟨false,74405177416⟩,⟨false,74614726854⟩⟩, ⟨⟨true,8502120843⟩,⟨true,8471319120⟩⟩,
        ⟨⟨false,965761735⟩,⟨false,970075291⟩⟩, ⟨⟨true,110828546⟩,⟨true,110243359⟩⟩,
        ⟨⟨false,12600557⟩,⟨false,12678212⟩⟩, ⟨⟨true,1452176⟩,⟨true,1442012⟩⟩,
        ⟨⟨false,165215⟩,⟨false,166558⟩⟩, ⟨⟨true,19140⟩,⟨true,18934⟩⟩,
        ⟨⟨false,2150⟩,⟨false,2224⟩⟩, ⟨⟨true,280⟩,⟨true,223⟩⟩, ⟨⟨false,1⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9375721006951⟩,⟨false,9386518508563⟩⟩, [
        ⟨⟨false,9320877544766⟩,⟨false,9331691329437⟩⟩,
        ⟨⟨true,1007899505897⟩,⟨true,1005898034780⟩⟩,
        ⟨⟨false,109188078259⟩,⟨false,109496651020⟩⟩,
        ⟨⟨true,11962051097⟩,⟨true,11918318602⟩⟩, ⟨⟨false,1307851406⟩,⟨false,1313762725⟩⟩,
        ⟨⟨true,145015272⟩,⟨true,144239507⟩⟩, ⟨⟨false,15983325⟩,⟨false,16083194⟩⟩,
        ⟨⟨true,1791737⟩,⟨true,1778993⟩⟩, ⟨⟨false,198805⟩,⟨false,200468⟩⟩,
        ⟨⟨true,22553⟩,⟨true,22268⟩⟩, ⟨⟨false,2460⟩,⟨false,2587⟩⟩, ⟨⟨true,342⟩,⟨true,232⟩⟩], [
        ⟨⟨false,9375721006951⟩,⟨false,9386518508563⟩⟩,
        ⟨⟨true,1013889359150⟩,⟨true,1011884580200⟩⟩,
        ⟨⟨false,109845026139⟩,⟨false,110154524142⟩⟩,
        ⟨⟨true,12034670508⟩,⟨true,11990773469⟩⟩, ⟨⟨false,1315880410⟩,⟨false,1321816943⟩⟩,
        ⟨⟨true,145912556⟩,⟨true,145133201⟩⟩, ⟨⟨false,16083216⟩,⟨false,16183570⟩⟩,
        ⟨⟨true,1803003⟩,⟨true,1790206⟩⟩, ⟨⟨false,200071⟩,⟨false,201743⟩⟩,
        ⟨⟨true,22696⟩,⟨true,22407⟩⟩, ⟨⟨false,2475⟩,⟨false,2605⟩⟩, ⟨⟨true,343⟩,⟨true,232⟩⟩,
        ⟨⟨true,15⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11619944724972⟩,⟨false,11632788862533⟩⟩, [
        ⟨⟨false,11557111902095⟩,⟨false,11569978611853⟩⟩,
        ⟨⟨true,1196707334314⟩,⟨true,1194348935827⟩⟩,
        ⟨⟨false,125108809501⟩,⟨false,125463366093⟩⟩,
        ⟨⟨true,13315635408⟩,⟨true,13266642888⟩⟩, ⟨⟨false,1422316254⟩,⟨false,1428792233⟩⟩,
        ⟨⟨true,154813908⟩,⟨true,153979820⟩⟩, ⟨⟨false,16814064⟩,⟨false,16919832⟩⟩,
        ⟨⟨true,1863348⟩,⟨true,1849990⟩⟩, ⟨⟨false,204868⟩,⟨false,206628⟩⟩,
        ⟨⟨true,23104⟩,⟨true,22767⟩⟩, ⟨⟨false,2479⟩,⟨false,2657⟩⟩, ⟨⟨true,374⟩,⟨true,216⟩⟩], [
        ⟨⟨false,11619944724972⟩,⟨false,11632788862533⟩⟩,
        ⟨⟨true,1203373962424⟩,⟨true,1201012103840⟩⟩,
        ⟨⟨false,125823199114⟩,⟨false,126178753054⟩⟩,
        ⟨⟨true,13393154094⟩,⟨true,13343985769⟩⟩, ⟨⟨false,1430762164⟩,⟨false,1437264758⟩⟩,
        ⟨⟨true,155746988⟩,⟨true,154909161⟩⟩, ⟨⟨false,16917010⟩,⟨false,17023277⟩⟩,
        ⟨⟨true,1874878⟩,⟨true,1861466⟩⟩, ⟨⟨false,206154⟩,⟨false,207928⟩⟩,
        ⟨⟨true,23250⟩,⟨true,22906⟩⟩, ⟨⟨false,2494⟩,⟨false,2675⟩⟩, ⟨⟨true,375⟩,⟨true,216⟩⟩,
        ⟨⟨true,31⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13001386484847⟩,⟨false,13015285517873⟩⟩, [
        ⟨⟨false,12935201637006⟩,⟨false,12949127177804⟩⟩,
        ⟨⟨true,1292669308630⟩,⟨true,1290129244293⟩⟩,
        ⟨⟨false,131790489501⟩,⟨false,132165431503⟩⟩,
        ⟨⟨true,13785426522⟩,⟨true,13734454477⟩⟩, ⟨⟨false,1455185627⟩,⟨false,1461840396⟩⟩,
        ⟨⟨true,157146794⟩,⟨true,156297208⟩⟩, ⟨⟨false,16977975⟩,⟨false,17085077⟩⟩,
        ⟨⟨true,1875106⟩,⟨true,1861607⟩⟩, ⟨⟨false,205672⟩,⟨false,207488⟩⟩,
        ⟨⟨true,23188⟩,⟨true,22802⟩⟩, ⟨⟨false,2463⟩,⟨false,2689⟩⟩, ⟨⟨true,406⟩,⟨true,200⟩⟩], [
        ⟨⟨false,13001386484847⟩,⟨false,13015285517873⟩⟩,
        ⟨⟨true,1299570628800⟩,⟨true,1297027102510⟩⟩,
        ⟨⟨false,132521369020⟩,⟨false,132897328408⟩⟩,
        ⟨⟨true,13864110657⟩,⟨true,13812959957⟩⟩, ⟨⟨false,1463713775⟩,⟨false,1470395466⟩⟩,
        ⟨⟨true,158085739⟩,⟨true,157232384⟩⟩, ⟨⟨false,17081339⟩,⟨false,17188939⟩⟩,
        ⟨⟨true,1886663⟩,⟨true,1873110⟩⟩, ⟨⟨false,206959⟩,⟨false,208790⟩⟩,
        ⟨⟨true,23334⟩,⟨true,22941⟩⟩, ⟨⟨false,2478⟩,⟨false,2707⟩⟩, ⟨⟨true,407⟩,⟨true,200⟩⟩,
        ⟨⟨true,47⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13844016277900⟩,⟨false,13858433829851⟩⟩, [
        ⟨⟨false,13776563380461⟩,⟨false,13791009579245⟩⟩,
        ⟨⟨true,1338737528076⟩,⟨true,1336106253205⟩⟩,
        ⟨⟨false,134318218611⟩,⟨false,134701724681⟩⟩,
        ⟨⟨true,13925889639⟩,⟨true,13874242119⟩⟩, ⟨⟨false,1462959858⟩,⟨false,1469663762⟩⟩,
        ⟨⟨true,157584920⟩,⟨true,156731893⟩⟩, ⟨⟨false,17002391⟩,⟨false,17109755⟩⟩,
        ⟨⟨true,1876525⟩,⟨true,1862961⟩⟩, ⟨⟨false,205725⟩,⟨false,207591⟩⟩,
        ⟨⟨true,23220⟩,⟨true,22786⟩⟩, ⟨⟨false,2447⟩,⟨false,2721⟩⟩, ⟨⟨true,438⟩,⟨true,184⟩⟩], [
        ⟨⟨false,13844016277900⟩,⟨false,13858433829851⟩⟩,
        ⟨⟨true,1345708957102⟩,⟨true,1343074236783⟩⟩,
        ⟨⟨false,135052998141⟩,⟨false,135437526483⟩⟩,
        ⟨⟨true,14004792454⟩,⟨true,13952965669⟩⟩, ⟨⟨false,1471500262⟩,⟨false,1478231145⟩⟩,
        ⟨⟨true,158524562⟩,⟨true,157667762⟩⟩, ⟨⟨false,17105793⟩,⟨false,17213655⟩⟩,
        ⟨⟨true,1888085⟩,⟨true,1874466⟩⟩, ⟨⟨false,207012⟩,⟨false,208893⟩⟩,
        ⟨⟨true,23366⟩,⟨true,22925⟩⟩, ⟨⟨false,2462⟩,⟨false,2739⟩⟩, ⟨⟨true,439⟩,⟨true,184⟩⟩,
        ⟨⟨true,63⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14353322330535⟩,⟨false,14367977816666⟩⟩, [
        ⟨⟨false,14285462165646⟩,⟨false,14300147299413⟩⟩,
        ⟨⟨true,1358987824610⟩,⟨true,1356311072743⟩⟩,
        ⟨⟨false,135129751384⟩,⟨false,135516582235⟩⟩,
        ⟨⟨true,13959042394⟩,⟨true,13907196832⟩⟩, ⟨⟨false,1464311862⟩,⟨false,1471026601⟩⟩,
        ⟨⟨true,157641497⟩,⟨true,156787873⟩⟩, ⟨⟨false,17004710⟩,⟨false,17112144⟩⟩,
        ⟨⟨true,1876649⟩,⟨true,1863035⟩⟩, ⟨⟨false,205709⟩,⟨false,207623⟩⟩,
        ⟨⟨true,23252⟩,⟨true,22770⟩⟩, ⟨⟨false,2431⟩,⟨false,2753⟩⟩, ⟨⟨true,470⟩,⟨true,168⟩⟩], [
        ⟨⟨false,14353322330535⟩,⟨false,14367977816666⟩⟩,
        ⟨⟨true,1365975783220⟩,⟨true,1363295594435⟩⟩,
        ⟨⟨false,135865209417⟩,⟨false,136253063540⟩⟩,
        ⟨⟨true,14037973407⟩,⟨true,13985948485⟩⟩, ⟨⟨false,1472853440⟩,⟨false,1479595164⟩⟩,
        ⟨⟨true,158581187⟩,⟨true,157723792⟩⟩, ⟨⟨false,17108112⟩,⟨false,17216047⟩⟩,
        ⟨⟨true,1888209⟩,⟨true,1874540⟩⟩, ⟨⟨false,206996⟩,⟨false,208925⟩⟩,
        ⟨⟨true,23398⟩,⟨true,22909⟩⟩, ⟨⟨false,2446⟩,⟨false,2771⟩⟩, ⟨⟨true,471⟩,⟨true,168⟩⟩,
        ⟨⟨true,79⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14658363642098⟩,⟨false,14673116456253⟩⟩, [
        ⟨⟨false,14590407339265⟩,⟨false,14605190175380⟩⟩,
        ⟨⟨true,1366534776871⟩,⟨true,1363835239120⟩⟩,
        ⟨⟨false,135321060163⟩,⟨false,135709009676⟩⟩,
        ⟨⟨true,13964081340⟩,⟨true,13912191886⟩⟩, ⟨⟨false,1464445288⟩,⟨false,1471161636⟩⟩,
        ⟨⟨true,157645204⟩,⟨true,156791491⟩⟩, ⟨⟨false,17004786⟩,⟨false,17112271⟩⟩,
        ⟨⟨true,1876681⟩,⟨true,1863019⟩⟩, ⟨⟨false,205693⟩,⟨false,207655⟩⟩,
        ⟨⟨true,23284⟩,⟨true,22754⟩⟩, ⟨⟨false,2415⟩,⟨false,2785⟩⟩, ⟨⟨true,502⟩,⟨true,152⟩⟩], [
        ⟨⟨false,14658363642098⟩,⟨false,14673116456253⟩⟩,
        ⟨⟨true,1373525243406⟩,⟨true,1370822270767⟩⟩,
        ⟨⟨false,136056585248⟩,⟨false,136445558190⟩⟩,
        ⟨⟨true,14043014191⟩,⟨true,13990945364⟩⟩, ⟨⟨false,1472986915⟩,⟨false,1479730251⟩⟩,
        ⟨⟨true,158584896⟩,⟨true,157727411⟩⟩, ⟨⟨false,17108188⟩,⟨false,17216175⟩⟩,
        ⟨⟨true,1888241⟩,⟨true,1874524⟩⟩, ⟨⟨false,206980⟩,⟨false,208957⟩⟩,
        ⟨⟨true,23430⟩,⟨true,22893⟩⟩, ⟨⟨false,2430⟩,⟨false,2803⟩⟩, ⟨⟨true,503⟩,⟨true,152⟩⟩,
        ⟨⟨true,95⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14839404365209⟩,⟨false,14854188143372⟩⟩, [
        ⟨⟨false,14771437991947⟩,⟨false,14786251869191⟩⟩,
        ⟨⟨true,1368276894729⟩,⟨true,1365565678477⟩⟩,
        ⟨⟨false,135340997036⟩,⟨false,135729198644⟩⟩,
        ⟨⟨true,13964338830⟩,⟨true,13912444603⟩⟩, ⟨⟨false,1464448655⟩,⟨false,1471165126⟩⟩,
        ⟨⟨true,157645279⟩,⟨true,156791518⟩⟩, ⟨⟨false,17004770⟩,⟨false,17112303⟩⟩,
        ⟨⟨true,1876713⟩,⟨true,1863003⟩⟩, ⟨⟨false,205677⟩,⟨false,207687⟩⟩,
        ⟨⟨true,23316⟩,⟨true,22738⟩⟩, ⟨⟨false,2399⟩,⟨false,2817⟩⟩, ⟨⟨true,534⟩,⟨true,136⟩⟩], [
        ⟨⟨false,14839404365209⟩,⟨false,14854188143372⟩⟩,
        ⟨⟨true,1375267488800⟩,⟨true,1372552837695⟩⟩,
        ⟨⟨false,136076523833⟩,⟨false,136465748877⟩⟩,
        ⟨⟨true,14043271705⟩,⟨true,13991198104⟩⟩, ⟨⟨false,1472990282⟩,⟨false,1479733741⟩⟩,
        ⟨⟨true,158584971⟩,⟨true,157727438⟩⟩, ⟨⟨false,17108172⟩,⟨false,17216207⟩⟩,
        ⟨⟨true,1888273⟩,⟨true,1874508⟩⟩, ⟨⟨false,206964⟩,⟨false,208989⟩⟩,
        ⟨⟨true,23462⟩,⟨true,22877⟩⟩, ⟨⟨false,2414⟩,⟨false,2835⟩⟩, ⟨⟨true,535⟩,⟨true,136⟩⟩,
        ⟨⟨true,111⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14945868075594⟩,⟨false,14960669062260⟩⟩, [
        ⟨⟨false,14877898996398⟩,⟨false,14892730112729⟩⟩,
        ⟨⟨true,1367682707709⟩,⟨true,1364964834163⟩⟩,
        ⟨⟨false,135346336806⟩,⟨false,135734621193⟩⟩,
        ⟨⟨true,13964284811⟩,⟨true,13912389367⟩⟩, ⟨⟨false,1464449223⟩,⟨false,1471165753⟩⟩,
        ⟨⟨true,157645292⟩,⟨true,156791483⟩⟩, ⟨⟨false,17004754⟩,⟨false,17112335⟩⟩,
        ⟨⟨true,1876730⟩,⟨true,1862972⟩⟩, ⟨⟨false,205661⟩,⟨false,207719⟩⟩,
        ⟨⟨true,23333⟩,⟨true,22707⟩⟩, ⟨⟨false,2383⟩,⟨false,2849⟩⟩, ⟨⟨true,551⟩,⟨true,105⟩⟩], [
        ⟨⟨false,14945868075594⟩,⟨false,14960669062260⟩⟩,
        ⟨⟨true,1374673274335⟩,⟨true,1371951966198⟩⟩,
        ⟨⟨false,136081863901⟩,⟨false,136471171726⟩⟩,
        ⟨⟨true,14043217680⟩,⟨true,13991142864⟩⟩, ⟨⟨false,1472990850⟩,⟨false,1479734368⟩⟩,
        ⟨⟨true,158584984⟩,⟨true,157727403⟩⟩, ⟨⟨false,17108156⟩,⟨false,17216239⟩⟩,
        ⟨⟨true,1888290⟩,⟨true,1874477⟩⟩, ⟨⟨false,206948⟩,⟨false,209021⟩⟩,
        ⟨⟨true,23479⟩,⟨true,22846⟩⟩, ⟨⟨false,2398⟩,⟨false,2867⟩⟩, ⟨⟨true,552⟩,⟨true,105⟩⟩,
        ⟨⟨true,127⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15007901848652⟩,⟨false,15022722715909⟩⟩, [
        ⟨⟨false,14939918585324⟩,⟨false,14954769659731⟩⟩,
        ⟨⟨true,1366388499493⟩,⟨true,1363666306178⟩⟩,
        ⟨⟨false,135374539303⟩,⟨false,135762992748⟩⟩,
        ⟨⟨true,13963645563⟩,⟨true,13911744442⟩⟩, ⟨⟨false,1464464205⟩,⟨false,1471180948⟩⟩,
        ⟨⟨true,157644952⟩,⟨true,156791092⟩⟩, ⟨⟨false,17004741⟩,⟨false,17112371⟩⟩,
        ⟨⟨true,1876746⟩,⟨true,1862940⟩⟩, ⟨⟨false,205645⟩,⟨false,207751⟩⟩,
        ⟨⟨true,23349⟩,⟨true,22675⟩⟩, ⟨⟨false,2367⟩,⟨false,2881⟩⟩, ⟨⟨true,567⟩,⟨true,73⟩⟩], [
        ⟨⟨false,15007901848652⟩,⟨false,15022722715909⟩⟩,
        ⟨⟨true,1373378744576⟩,⟨true,1370653117583⟩⟩,
        ⟨⟨false,136110073945⟩,⟨false,136499550824⟩⟩,
        ⟨⟨true,14042578248⟩,⟨true,13990497756⟩⟩, ⟨⟨false,1473005837⟩,⟨false,1479749568⟩⟩,
        ⟨⟨true,158584644⟩,⟨true,157727012⟩⟩, ⟨⟨false,17108143⟩,⟨false,17216275⟩⟩,
        ⟨⟨true,1888306⟩,⟨true,1874445⟩⟩, ⟨⟨false,206932⟩,⟨false,209053⟩⟩,
        ⟨⟨true,23495⟩,⟨true,22814⟩⟩, ⟨⟨false,2382⟩,⟨false,2899⟩⟩, ⟨⟨true,568⟩,⟨true,73⟩⟩,
        ⟨⟨true,143⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15043719045491⟩,⟨false,15058557247253⟩⟩, [
        ⟨⟨false,14975711837114⟩,⟨false,14990580323711⟩⟩,
        ⟨⟨true,1365091405555⟩,⟨true,1362366290992⟩⟩,
        ⟨⟨false,135422238097⟩,⟨false,135810885055⟩⟩,
        ⟨⟨true,13961866007⟩,⟨true,13909954638⟩⟩, ⟨⟨false,1464531504⟩,⟨false,1471248790⟩⟩,
        ⟨⟨true,157642395⟩,⟨true,156788464⟩⟩, ⟨⟨false,17004817⟩,⟨false,17112497⟩⟩,
        ⟨⟨true,1876762⟩,⟨true,1862908⟩⟩, ⟨⟨false,205629⟩,⟨false,207783⟩⟩,
        ⟨⟨true,23365⟩,⟨true,22643⟩⟩, ⟨⟨false,2351⟩,⟨false,2913⟩⟩, ⟨⟨true,583⟩,⟨true,41⟩⟩], [
        ⟨⟨false,15043719045491⟩,⟨false,15058557247253⟩⟩,
        ⟨⟨true,1372080757366⟩,⟨true,1369352210347⟩⟩,
        ⟨⟨false,136157806530⟩,⟨false,136547476933⟩⟩,
        ⟨⟨true,14040797396⟩,⟨true,13988706657⟩⟩, ⟨⟨false,1473073185⟩,⟨false,1479817460⟩⟩,
        ⟨⟨true,158582087⟩,⟨true,157724381⟩⟩, ⟨⟨false,17108219⟩,⟨false,17216401⟩⟩,
        ⟨⟨true,1888322⟩,⟨true,1874413⟩⟩, ⟨⟨false,206916⟩,⟨false,209085⟩⟩,
        ⟨⟨true,23511⟩,⟨true,22782⟩⟩, ⟨⟨false,2366⟩,⟨false,2931⟩⟩, ⟨⟨true,584⟩,⟨true,41⟩⟩,
        ⟨⟨true,159⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15064211396506⟩,⟨false,15079062961624⟩⟩, [
        ⟨⟨false,14996176552322⟩,⟨false,15011058461975⟩⟩,
        ⟨⟨true,1364033525720⟩,⟨true,1361306390068⟩⟩,
        ⟨⟨false,135477321073⟩,⟨false,135866149420⟩⟩,
        ⟨⟨true,13958976842⟩,⟨true,13907052120⟩⟩, ⟨⟨false,1464684121⟩,⟨false,1471402346⟩⟩,
        ⟨⟨true,157634298⟩,⟨true,156780261⟩⟩, ⟨⟨false,17005229⟩,⟨false,17112959⟩⟩,
        ⟨⟨true,1876763⟩,⟨true,1862861⟩⟩, ⟨⟨false,205613⟩,⟨false,207815⟩⟩,
        ⟨⟨true,23381⟩,⟨true,22611⟩⟩, ⟨⟨false,2335⟩,⟨false,2945⟩⟩, ⟨⟨true,599⟩,⟨true,9⟩⟩], [
        ⟨⟨false,15064211396506⟩,⟨false,15079062961624⟩⟩,
        ⟨⟨true,1371021428055⟩,⟨true,1368290861026⟩⟩,
        ⟨⟨false,136212966085⟩,⟨false,136602817916⟩⟩,
        ⟨⟨true,14037904157⟩,⟨true,13985800056⟩⟩, ⟨⟨false,1473226021⟩,⟨false,1479971234⟩⟩,
        ⟨⟨true,158573980⟩,⟨true,157716165⟩⟩, ⟨⟨false,17108631⟩,⟨false,17216865⟩⟩,
        ⟨⟨true,1888323⟩,⟨true,1874366⟩⟩, ⟨⟨false,206900⟩,⟨false,209117⟩⟩,
        ⟨⟨true,23527⟩,⟨true,22750⟩⟩, ⟨⟨false,2350⟩,⟨false,2963⟩⟩, ⟨⟨true,600⟩,⟨true,9⟩⟩,
        ⟨⟨true,175⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15075829326991⟩,⟨false,15090690475861⟩⟩, [
        ⟨⟨false,15007768085199⟩,⟨false,15022659617490⟩⟩,
        ⟨⟨true,1363254238302⟩,⟨true,1360525671204⟩⟩,
        ⟨⟨false,135529939111⟩,⟨false,135918922202⟩⟩,
        ⟨⟨true,13955408454⟩,⟨true,13903469278⟩⟩, ⟨⟨false,1464927163⟩,⟨false,1471646664⟩⟩,
        ⟨⟨true,157617693⟩,⟨true,156763506⟩⟩, ⟨⟨false,17006348⟩,⟨false,17114132⟩⟩,
        ⟨⟨true,1876708⟩,⟨true,1862758⟩⟩, ⟨⟨false,205597⟩,⟨false,207847⟩⟩,
        ⟨⟨true,23397⟩,⟨true,22579⟩⟩, ⟨⟨false,2319⟩,⟨false,2977⟩⟩, ⟨⟨true,615⟩,⟨false,23⟩⟩], [
        ⟨⟨false,15075829326991⟩,⟨false,15090690475861⟩⟩,
        ⟨⟨true,1370240350389⟩,⟨true,1367508352631⟩⟩,
        ⟨⟨false,136265706059⟩,⟨false,136655712729⟩⟩,
        ⟨⟨true,14034327429⟩,⟨true,13982208855⟩⟩, ⟨⟨false,1473469636⟩,⟨false,1480216127⟩⟩,
        ⟨⟨true,158557336⟩,⟨true,157699372⟩⟩, ⟨⟨false,17109752⟩,⟨false,17218044⟩⟩,
        ⟨⟨true,1888268⟩,⟨true,1874262⟩⟩, ⟨⟨false,206884⟩,⟨false,209149⟩⟩,
        ⟨⟨true,23543⟩,⟨true,22718⟩⟩, ⟨⟨false,2334⟩,⟨false,2995⟩⟩, ⟨⟨true,616⟩,⟨false,23⟩⟩,
        ⟨⟨true,191⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15082356160788⟩,⟨false,15097223851918⟩⟩, [
        ⟨⟨false,15014272451704⟩,⟨false,15029170547963⟩⟩,
        ⟨⟨true,1362715373293⟩,⟨true,1359985797267⟩⟩,
        ⟨⟨false,135574711539⟩,⟨false,135963819156⟩⟩,
        ⟨⟨true,13951677690⟩,⟨true,13899724541⟩⟩, ⟨⟨false,1465238936⟩,⟨false,1471959924⟩⟩,
        ⟨⟨true,157591582⟩,⟨true,156737204⟩⟩, ⟨⟨false,17008520⟩,⟨false,17116367⟩⟩,
        ⟨⟨true,1876547⟩,⟨true,1862548⟩⟩, ⟨⟨false,205588⟩,⟨false,207886⟩⟩,
        ⟨⟨true,23413⟩,⟨true,22547⟩⟩, ⟨⟨false,2303⟩,⟨false,3009⟩⟩, ⟨⟨true,631⟩,⟨false,55⟩⟩], [
        ⟨⟨false,15082356160788⟩,⟨false,15097223851918⟩⟩,
        ⟨⟨true,1369699613170⟩,⟨true,1366966606599⟩⟩,
        ⟨⟨false,136310634945⟩,⟨false,136700766290⟩⟩,
        ⟨⟨true,14030583554⟩,⟨true,13978450978⟩⟩, ⟨⟨false,1473782511⟩,⟨false,1480530490⟩⟩,
        ⟨⟨true,158531134⟩,⟨true,157672977⟩⟩, ⟨⟨false,17111932⟩,⟨false,17220287⟩⟩,
        ⟨⟨true,1888107⟩,⟨true,1874052⟩⟩, ⟨⟨false,206875⟩,⟨false,209188⟩⟩,
        ⟨⟨true,23559⟩,⟨true,22686⟩⟩, ⟨⟨false,2318⟩,⟨false,3027⟩⟩, ⟨⟨true,632⟩,⟨false,55⟩⟩,
        ⟨⟨true,207⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15085989560058⟩,⟨false,15100861554868⟩⟩, [
        ⟨⟨false,15017888185630⟩,⟨false,15032790595492⟩⟩,
        ⟨⟨true,1362359059784⟩,⟨true,1359628785218⟩⟩,
        ⟨⟨false,135609897393⟩,⟨false,135999101600⟩⟩,
        ⟨⟨true,13948195955⟩,⟨true,13896230279⟩⟩, ⟨⟨false,1465584172⟩,⟨false,1472306721⟩⟩,
        ⟨⟨true,157557299⟩,⟨true,156702697⟩⟩, ⟨⟨false,17011912⟩,⟨false,17119829⟩⟩,
        ⟨⟨true,1876231⟩,⟨true,1862180⟩⟩, ⟨⟨false,205597⟩,⟨false,207943⟩⟩,
        ⟨⟨true,23429⟩,⟨true,22515⟩⟩, ⟨⟨false,2287⟩,⟨false,3041⟩⟩, ⟨⟨true,647⟩,⟨false,87⟩⟩], [
        ⟨⟨false,15085989560058⟩,⟨false,15100861554868⟩⟩,
        ⟨⟨true,1369341551565⟩,⟨true,1366607846034⟩⟩,
        ⟨⟨false,136345994145⟩,⟨false,136736222263⟩⟩,
        ⟨⟨true,14027084593⟩,⟨true,13974939458⟩⟩, ⟨⟨false,1474129464⟩,⟨false,1480879006⟩⟩,
        ⟨⟨true,158496679⟩,⟨true,157638294⟩⟩, ⟨⟨false,17115342⟩,⟨false,17223765⟩⟩,
        ⟨⟨true,1887789⟩,⟨true,1873683⟩⟩, ⟨⟨false,206884⟩,⟨false,209246⟩⟩,
        ⟨⟨true,23575⟩,⟨true,22654⟩⟩, ⟨⟨false,2302⟩,⟨false,3059⟩⟩, ⟨⟨true,648⟩,⟨false,87⟩⟩,
        ⟨⟨true,223⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15087993849713⟩,⟨false,15102868592916⟩⟩, [
        ⟨⟨false,15019879379902⟩,⟨false,15034784540952⟩⟩,
        ⟨⟨true,1362131418370⟩,⟨true,1359400670159⟩⟩,
        ⟨⟨false,135635962781⟩,⟨false,136025239788⟩⟩,
        ⟨⟨true,13945206797⟩,⟨true,13893230522⟩⟩, ⟨⟨false,1465927487⟩,⟨false,1472651546⟩⟩,
        ⟨⟨true,157517826⟩,⟨true,156662977⟩⟩, ⟨⟨false,17016439⟩,⟨false,17124429⟩⟩,
        ⟨⟨true,1875730⟩,⟨true,1861628⟩⟩, ⟨⟨false,205634⟩,⟨false,208028⟩⟩,
        ⟨⟨true,23445⟩,⟨true,22483⟩⟩, ⟨⟨false,2271⟩,⟨false,3073⟩⟩, ⟨⟨true,663⟩,⟨false,119⟩⟩], [
        ⟨⟨false,15087993849713⟩,⟨false,15102868592916⟩⟩,
        ⟨⟨true,1369112408340⟩,⟨true,1366378228411⟩⟩,
        ⟨⟨false,136372232031⟩,⟨false,136762533165⟩⟩,
        ⟨⟨true,14024075590⟩,⟨true,13971919816⟩⟩, ⟨⟨false,1474475065⟩,⟨false,1481226126⟩⟩,
        ⟨⟨true,158456940⟩,⟨true,157598311⟩⟩, ⟨⟨false,17119900⟩,⟨false,17228395⟩⟩,
        ⟨⟨true,1887285⟩,⟨true,1873127⟩⟩, ⟨⟨false,206921⟩,⟨false,209332⟩⟩,
        ⟨⟨true,23591⟩,⟨true,22622⟩⟩, ⟨⟨false,2286⟩,⟨false,3091⟩⟩, ⟨⟨true,664⟩,⟨false,119⟩⟩,
        ⟨⟨true,239⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,971889742409⟩,⟨true,962072674304⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,971889742409⟩,⟨true,962072674304⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z6B1
