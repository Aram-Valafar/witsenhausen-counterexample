import Discharge.CalEarly.P3Z82D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z82B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z82D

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

private def midA : Iv := ⟨⟨false,22668572764108⟩,⟨false,22670611320670⟩⟩
private def halfA : Iv := ⟨⟨false,4014587191775⟩,⟨false,4014650464335⟩⟩
private def midB : Iv := ⟨⟨false,30727607592150⟩,⟨false,30728658506711⟩⟩
private def halfB : Iv := ⟨⟨false,4043396721705⟩,⟨false,4044447636266⟩⟩
private def midDiff : Iv := ⟨⟨true,8059034828045⟩,⟨true,8058047186038⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140282522149⟩,⟨true,4140226402570⟩⟩,
    ⟨⟨false,132040561585⟩,⟨false,132041487014⟩⟩, ⟨⟨false,1179020074⟩,⟨false,1179110942⟩⟩,
    ⟨⟨true,13614321⟩,⟨true,13614191⟩⟩, ⟨⟨true,1047127⟩,⟨true,1047034⟩⟩,
    ⟨⟨false,10900⟩,⟨false,10904⟩⟩, ⟨⟨false,1361⟩,⟨false,1364⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140228140650⟩,⟨false,4140280819924⟩⟩,
    ⟨⟨false,128364514149⟩,⟨false,128400526123⟩⟩, ⟨⟨false,1391999594⟩,⟨false,1392670074⟩⟩,
    ⟨⟨true,11263042⟩,⟨true,11250391⟩⟩, ⟨⟨true,1190248⟩,⟨true,1188977⟩⟩,
    ⟨⟨false,4178⟩,⟨false,4202⟩⟩, ⟨⟨false,1733⟩,⟨false,1742⟩⟩, ⟨⟨false,17⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1836218729736⟩,⟨false,1836823172492⟩⟩, [
        ⟨⟨false,1824693572126⟩,⟨false,1825304125002⟩⟩,
        ⟨⟨true,204693518596⟩,⟨true,204524838675⟩⟩,
        ⟨⟨false,22956163039⟩,⟨false,22986580543⟩⟩, ⟨⟨true,2584884647⟩,⟨true,2580148608⟩⟩,
        ⟨⟨false,290386514⟩,⟨false,291070821⟩⟩, ⟨⟨true,32820134⟩,⟨true,32725594⟩⟩,
        ⟨⟨false,3692914⟩,⟨false,3705615⟩⟩, ⟨⟨true,418951⟩,⟨true,417255⟩⟩,
        ⟨⟨false,47193⟩,⟨false,47441⟩⟩, ⟨⟨true,5401⟩,⟨true,5325⟩⟩,
        ⟨⟨false,582⟩,⟨false,634⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1836218729736⟩,⟨false,1836823172492⟩⟩,
        ⟨⟨true,205988869315⟩,⟨true,205820214326⟩⟩,
        ⟨⟨false,23101954112⟩,⟨false,23132444763⟩⟩, ⟨⟨true,2601331930⟩,⟨true,2596578914⟩⟩,
        ⟨⟨false,292240607⟩,⟨false,292927839⟩⟩, ⟨⟨true,33030079⟩,⟨true,32935093⟩⟩,
        ⟨⟨false,3716616⟩,⟨false,3729378⟩⟩, ⟨⟨true,421644⟩,⟨true,419939⟩⟩,
        ⟨⟨false,47497⟩,⟨false,47746⟩⟩, ⟨⟨true,5433⟩,⟨true,5358⟩⟩,
        ⟨⟨false,585⟩,⟨false,638⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3172467219623⟩,⟨false,3173460721109⟩⟩, [
        ⟨⟨false,3154578791693⟩,⟨false,3155582791347⟩⟩,
        ⟨⟨true,334556307585⟩,⟨true,334276241194⟩⟩,
        ⟨⟨false,35638676004⟩,⟨false,35687284390⟩⟩, ⟨⟨true,3829294935⟩,⟨true,3822045783⟩⟩,
        ⟨⟨false,412213394⟩,⟨false,413217696⟩⟩, ⟨⟨true,44830968⟩,⟨true,44697574⟩⟩,
        ⟨⟨false,4871433⟩,⟨false,4888733⟩⟩, ⟨⟨true,535708⟩,⟨true,533450⟩⟩,
        ⟨⟨false,58652⟩,⟨false,59001⟩⟩, ⟨⟨true,6568⟩,⟨true,6435⟩⟩,
        ⟨⟨false,671⟩,⟨false,771⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3172467219623⟩,⟨false,3173460721109⟩⟩,
        ⟨⟨true,336474705291⟩,⟨true,336194725779⟩⟩,
        ⟨⟨false,35845592913⟩,⟨false,35894305248⟩⟩, ⟨⟨true,3851755864⟩,⟨true,3844483007⟩⟩,
        ⟨⟨false,414658819⟩,⟨false,415667079⟩⟩, ⟨⟨true,45099364⟩,⟨true,44965382⟩⟩,
        ⟨⟨false,4900899⟩,⟨false,4918272⟩⟩, ⟨⟨true,538972⟩,⟨true,536706⟩⟩,
        ⟨⟨false,59014⟩,⟨false,59365⟩⟩, ⟨⟨true,6605⟩,⟨true,6474⟩⟩,
        ⟨⟨false,674⟩,⟨false,775⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4136815288471⟩,⟨false,4138052947515⟩⟩, [
        ⟨⟨false,4115600263515⟩,⟨false,4116851386392⟩⟩,
        ⟨⟨true,414369827778⟩,⟨true,414016532594⟩⟩,
        ⟨⟨false,42272013508⟩,⟨false,42331218753⟩⟩, ⟨⟨true,4383762757⟩,⟨true,4375244074⟩⟩,
        ⟨⟨false,458462763⟩,⟨false,459606331⟩⟩, ⟨⟨true,48721525⟩,⟨true,48573580⟩⟩,
        ⟨⟨false,5197025⟩,⟨false,5215828⟩⟩, ⟨⟨true,563285⟩,⟨true,560854⟩⟩,
        ⟨⟨false,60944⟩,⟨false,61353⟩⟩, ⟨⟨true,6789⟩,⟨true,6607⟩⟩,
        ⟨⟨false,663⟩,⟨false,812⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4136815288471⟩,⟨false,4138052947515⟩⟩,
        ⟨⟨true,416565601211⟩,⟨true,416212446185⟩⟩,
        ⟨⟨false,42502124651⟩,⟨false,42561446021⟩⟩, ⟨⟨true,4408169992⟩,⟨true,4399625151⟩⟩,
        ⟨⟨false,461071483⟩,⟨false,462219342⟩⟩, ⟨⟨true,49003709⟩,⟨true,48855139⟩⟩,
        ⟨⟨false,5227653⟩,⟨false,5246529⟩⟩, ⟨⟨true,566646⟩,⟨true,564207⟩⟩,
        ⟨⟨false,61314⟩,⟨false,61722⟩⟩, ⟨⟨true,6827⟩,⟨true,6646⟩⟩,
        ⟨⟨false,666⟩,⟨false,816⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4826998157360⟩,⟨false,4828384383602⟩⟩, [
        ⟨⟨false,4804165982739⟩,⟨false,4805567554220⟩⟩,
        ⟨⟨true,461456202875⟩,⟨true,461054844354⟩⟩,
        ⟨⟨false,45497602692⟩,⟨false,45562777722⟩⟩, ⟨⟨true,4606380555⟩,⟨true,4597261148⟩⟩,
        ⟨⟨false,473799959⟩,⟨false,474998568⟩⟩, ⟨⟨true,49789593⟩,⟨true,49636842⟩⟩,
        ⟨⟨false,5270976⟩,⟨false,5290213⟩⟩, ⟨⟨true,568500⟩,⟨true,565994⟩⟩,
        ⟨⟨false,61282⟩,⟨false,61742⟩⟩, ⟨⟨true,6838⟩,⟨true,6608⟩⟩,
        ⟨⟨false,647⟩,⟨false,844⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4826998157360⟩,⟨false,4828384383602⟩⟩,
        ⟨⟨true,463763251365⟩,⟨true,463362066804⟩⟩,
        ⟨⟨false,45735403229⟩,⟨false,45800698849⟩⟩, ⟨⟨true,4631321670⟩,⟨true,4622175309⟩⟩,
        ⟨⟨false,476445761⟩,⟨false,477648756⟩⟩, ⟨⟨true,50074378⟩,⟨true,49920988⟩⟩,
        ⟨⟨false,5301783⟩,⟨false,5321097⟩⟩, ⟨⟨true,571876⟩,⟨true,569359⟩⟩,
        ⟨⟨false,61652⟩,⟨false,62111⟩⟩, ⟨⟨true,6876⟩,⟨true,6647⟩⟩,
        ⟨⟨false,650⟩,⟨false,848⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5316865296664⟩,⟨false,5318338414736⟩⟩, [
        ⟨⟨false,5293324633805⟩,⟨false,5294814201849⟩⟩,
        ⟨⟨true,487698400515⟩,⟨true,487265477440⟩⟩,
        ⟨⟨false,46910823502⟩,⟨false,46979203622⟩⟩, ⟨⟨true,4683299401⟩,⟨true,4673921530⟩⟩,
        ⟨⟨false,477982760⟩,⟨false,479200282⟩⟩, ⟨⟨true,50020424⟩,⟨true,49866335⟩⟩,
        ⟨⟨false,5283619⟩,⟨false,5302978⟩⟩, ⟨⟨true,569230⟩,⟨true,566672⟩⟩,
        ⟨⟨false,61297⟩,⟨false,61805⟩⟩, ⟨⟨true,6870⟩,⟨true,6592⟩⟩,
        ⟨⟨false,631⟩,⟨false,876⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5316865296664⟩,⟨false,5318338414736⟩⟩,
        ⟨⟨true,490043864029⟩,⟨true,489611131967⟩⟩,
        ⟨⟨false,47150721009⟩,⟨false,47219223205⟩⟩, ⟨⟨true,4708355793⟩,⟨true,4698950751⟩⟩,
        ⟨⟨false,480634909⟩,⟨false,481856839⟩⟩, ⟨⟨true,50305566⟩,⟨true,50150831⟩⟩,
        ⟨⟨false,5314446⟩,⟨false,5333881⟩⟩, ⟨⟨true,572608⟩,⟨true,570038⟩⟩,
        ⟨⟨false,61667⟩,⟨false,62174⟩⟩, ⟨⟨true,6908⟩,⟨true,6631⟩⟩,
        ⟨⟨false,634⟩,⟨false,880⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5661672405458⟩,⟨false,5663193640015⟩⟩, [
        ⟨⟨false,5637868702175⟩,⟨false,5639406968294⟩⟩,
        ⟨⟨true,501081928478⟩,⟨true,500628202034⟩⟩,
        ⟨⟨false,47435316464⟩,⟨false,47505290167⟩⟩, ⟨⟨true,4704217049⟩,⟨true,4694743663⟩⟩,
        ⟨⟨false,478818257⟩,⟨false,480040988⟩⟩, ⟨⟨true,50054567⟩,⟨true,49900181⟩⟩,
        ⟨⟨false,5284980⟩,⟨false,5304401⟩⟩, ⟨⟨true,569313⟩,⟨true,566704⟩⟩,
        ⟨⟨false,61281⟩,⟨false,61837⟩⟩, ⟨⟨true,6902⟩,⟨true,6576⟩⟩,
        ⟨⟨false,615⟩,⟨false,908⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5661672405458⟩,⟨false,5663193640015⟩⟩,
        ⟨⟨true,503437827897⟩,⟨true,502984299004⟩⟩,
        ⟨⟨false,47675632982⟩,⟨false,47745729185⟩⟩, ⟨⟨true,4729290470⟩,⟨true,4719789861⟩⟩,
        ⟨⟨false,481471100⟩,⟨false,482698243⟩⟩, ⟨⟨true,50339737⟩,⟨true,50184704⟩⟩,
        ⟨⟨false,5315810⟩,⟨false,5335305⟩⟩, ⟨⟨true,572691⟩,⟨true,570070⟩⟩,
        ⟨⟨false,61651⟩,⟨false,62206⟩⟩, ⟨⟨true,6940⟩,⟨true,6615⟩⟩,
        ⟨⟨false,618⟩,⟨false,912⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5902362315605⟩,⟨false,5903908042964⟩⟩, [
        ⟨⟨false,5878487293104⟩,⟨false,5880050303644⟩⟩,
        ⟨⟨true,506850365477⟩,⟨true,506382836814⟩⟩,
        ⟨⟨false,47577338059⟩,⟨false,47647995117⟩⟩, ⟨⟨true,4707847833⟩,⟨true,4698347951⟩⟩,
        ⟨⟨false,478911948⟩,⟨false,480135651⟩⟩, ⟨⟨true,50057105⟩,⟨true,49902647⟩⟩,
        ⟨⟨false,5285023⟩,⟨false,5304492⟩⟩, ⟨⟨true,569345⟩,⟨true,566688⟩⟩,
        ⟨⟨false,61265⟩,⟨false,61869⟩⟩, ⟨⟨true,6934⟩,⟨true,6560⟩⟩,
        ⟨⟨false,599⟩,⟨false,940⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5902362315605⟩,⟨false,5903908042964⟩⟩,
        ⟨⟨true,509208073218⟩,⟨true,508740743611⟩⟩,
        ⟨⟨false,47817701630⟩,⟨false,47888481277⟩⟩, ⟨⟨true,4732922506⟩,⟨true,4723395397⟩⟩,
        ⟨⟨false,481564824⟩,⟨false,482792942⟩⟩, ⟨⟨true,50342277⟩,⟨true,50187172⟩⟩,
        ⟨⟨false,5315853⟩,⟨false,5335396⟩⟩, ⟨⟨true,572723⟩,⟨true,570054⟩⟩,
        ⟨⟨false,61635⟩,⟨false,62238⟩⟩, ⟨⟨true,6972⟩,⟨true,6599⟩⟩,
        ⟨⟨false,602⟩,⟨false,944⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6068980857005⟩,⟨false,6070537251724⟩⟩, [
        ⟨⟨false,6045097504089⟩,⟨false,6046671241368⟩⟩,
        ⟨⟨true,508355805367⟩,⟨true,507879033179⟩⟩,
        ⟨⟨false,47593843310⟩,⟨false,47664691497⟩⟩, ⟨⟨true,4708052903⟩,⟨true,4698549519⟩⟩,
        ⟨⟨false,478914539⟩,⟨false,480138339⟩⟩, ⟨⟨true,50057168⟩,⟨true,49902661⟩⟩,
        ⟨⟨false,5285007⟩,⟨false,5304524⟩⟩, ⟨⟨true,569377⟩,⟨true,566672⟩⟩,
        ⟨⟨false,61249⟩,⟨false,61901⟩⟩, ⟨⟨true,6966⟩,⟨true,6544⟩⟩,
        ⟨⟨false,583⟩,⟨false,972⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6068980857005⟩,⟨false,6070537251724⟩⟩,
        ⟨⟨true,510713614766⟩,⟨true,510237041646⟩⟩,
        ⟨⟨false,47834208193⟩,⟨false,47905178980⟩⟩, ⟨⟨true,4733127594⟩,⟨true,4723596982⟩⟩,
        ⟨⟨false,481567415⟩,⟨false,482795631⟩⟩, ⟨⟨true,50342340⟩,⟨true,50187186⟩⟩,
        ⟨⟨false,5315837⟩,⟨false,5335428⟩⟩, ⟨⟨true,572755⟩,⟨true,570038⟩⟩,
        ⟨⟨false,61619⟩,⟨false,62270⟩⟩, ⟨⟨true,7004⟩,⟨true,6583⟩⟩,
        ⟨⟨false,586⟩,⟨false,976⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6183364634969⟩,⟨false,6184928310540⟩⟩, [
        ⟨⟨false,6159478144025⟩,⟨false,6161059192140⟩⟩,
        ⟨⟨true,507673142616⟩,⟨true,507190096852⟩⟩,
        ⟨⟨false,47600047120⟩,⟨false,47670979513⟩⟩, ⟨⟨true,4707989267⟩,⟨true,4698484606⟩⟩,
        ⟨⟨false,478915221⟩,⟨false,480139079⟩⟩, ⟨⟨true,50057181⟩,⟨true,49902626⟩⟩,
        ⟨⟨false,5284991⟩,⟨false,5304556⟩⟩, ⟨⟨true,569394⟩,⟨true,566641⟩⟩,
        ⟨⟨false,61233⟩,⟨false,61933⟩⟩, ⟨⟨true,6983⟩,⟨true,6513⟩⟩,
        ⟨⟨false,567⟩,⟨false,1004⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6183364634969⟩,⟨false,6184928310540⟩⟩,
        ⟨⟨true,510030919735⟩,⟨true,509548073327⟩⟩,
        ⟨⟨false,47840412355⟩,⟨false,47911467353⟩⟩, ⟨⟨true,4733063954⟩,⟨true,4723532067⟩⟩,
        ⟨⟨false,481568097⟩,⟨false,482796372⟩⟩, ⟨⟨true,50342353⟩,⟨true,50187151⟩⟩,
        ⟨⟨false,5315821⟩,⟨false,5335460⟩⟩, ⟨⟨true,572772⟩,⟨true,570007⟩⟩,
        ⟨⟨false,61603⟩,⟨false,62302⟩⟩, ⟨⟨true,7021⟩,⟨true,6552⟩⟩,
        ⟨⟨false,570⟩,⟨false,1008⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6261236413518⟩,⟨false,6262808326986⟩⟩, [
        ⟨⟨false,6237331870869⟩,⟨false,6238921239883⟩⟩,
        ⟨⟨true,506035171917⟩,⟨true,505547805549⟩⟩,
        ⟨⟨false,47635976168⟩,⟨false,47707081610⟩⟩, ⟨⟨true,4707170995⟩,⟨true,4697660298⟩⟩,
        ⟨⟨false,478934468⟩,⟨false,480158546⟩⟩, ⟨⟨true,50056739⟩,⟨true,49902133⟩⟩,
        ⟨⟨false,5284981⟩,⟨false,5304594⟩⟩, ⟨⟨true,569410⟩,⟨true,566609⟩⟩,
        ⟨⟨false,61217⟩,⟨false,61965⟩⟩, ⟨⟨true,6999⟩,⟨true,6481⟩⟩,
        ⟨⟨false,551⟩,⟨false,1036⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6261236413518⟩,⟨false,6262808326986⟩⟩,
        ⟨⟨true,508392537789⟩,⟨true,507905371874⟩⟩,
        ⟨⟨false,47876351082⟩,⟨false,47947579129⟩⟩, ⟨⟨true,4732245449⟩,⟨true,4722707526⟩⟩,
        ⟨⟨false,481587352⟩,⟨false,482815842⟩⟩, ⟨⟨true,50341911⟩,⟨true,50186657⟩⟩,
        ⟨⟨false,5315811⟩,⟨false,5335498⟩⟩, ⟨⟨true,572788⟩,⟨true,569975⟩⟩,
        ⟨⟨false,61587⟩,⟨false,62334⟩⟩, ⟨⟨true,7037⟩,⟨true,6520⟩⟩,
        ⟨⟨false,554⟩,⟨false,1040⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6313811435276⟩,⟨false,6315391142164⟩⟩, [
        ⟨⟨false,6289871901855⟩,⟨false,6291469160572⟩⟩,
        ⟨⟨true,504134476089⟩,⟨true,503644098243⟩⟩,
        ⟨⟨false,47705733407⟩,⟨false,47777045789⟩⟩, ⟨⟨true,4704574742⟩,⟨true,4695052745⟩⟩,
        ⟨⟨false,479032377⟩,⟨false,480257066⟩⟩, ⟨⟨true,50053020⟩,⟨true,49898340⟩⟩,
        ⟨⟨false,5285102⟩,⟨false,5304763⟩⟩, ⟨⟨true,569426⟩,⟨true,566577⟩⟩,
        ⟨⟨false,61201⟩,⟨false,61997⟩⟩, ⟨⟨true,7015⟩,⟨true,6449⟩⟩,
        ⟨⟨false,535⟩,⟨false,1068⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6313811435276⟩,⟨false,6315391142164⟩⟩,
        ⟨⟨true,506490539663⟩,⟨true,506000364035⟩⟩,
        ⟨⟨false,47946157448⟩,⟨false,48017592432⟩⟩, ⟨⟨true,4729647322⟩,⟨true,4720098096⟩⟩,
        ⟨⟨false,481685331⟩,⟨false,482914434⟩⟩, ⟨⟨true,50338188⟩,⟨true,50182861⟩⟩,
        ⟨⟨false,5315932⟩,⟨false,5335667⟩⟩, ⟨⟨true,572804⟩,⟨true,569943⟩⟩,
        ⟨⟨false,61571⟩,⟨false,62366⟩⟩, ⟨⟨true,7053⟩,⟨true,6488⟩⟩,
        ⟨⟨false,538⟩,⟨false,1072⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6349013046129⟩,⟨false,6350599476234⟩⟩, [
        ⟨⟨false,6325026649362⟩,⟨false,6326630720131⟩⟩,
        ⟨⟨true,502328264632⟩,⟨true,501835765901⟩⟩,
        ⟨⟨false,47799204931⟩,⟨false,47870721818⟩⟩, ⟨⟨true,4699702755⟩,⟨true,4690165438⟩⟩,
        ⟨⟨false,479288087⟩,⟨false,480513865⟩⟩, ⟨⟨true,50039529⟩,⟨true,49884733⟩⟩,
        ⟨⟨false,5285798⟩,⟨false,5305510⟩⟩, ⟨⟨true,569411⟩,⟨true,566514⟩⟩,
        ⟨⟨false,61185⟩,⟨false,62029⟩⟩, ⟨⟨true,7031⟩,⟨true,6417⟩⟩,
        ⟨⟨false,519⟩,⟨false,1100⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6349013046129⟩,⟨false,6350599476234⟩⟩,
        ⟨⟨true,504681885666⟩,⟨true,504189591201⟩⟩,
        ⟨⟨false,48039757185⟩,⟨false,48111396683⟩⟩, ⟨⟨true,4724768559⟩,⟨true,4715204005⟩⟩,
        ⟨⟨false,481941399⟩,⟨false,483171595⟩⟩, ⟨⟨true,50324678⟩,⟨true,50169232⟩⟩,
        ⟨⟨false,5316629⟩,⟨false,5336415⟩⟩, ⟨⟨true,572789⟩,⟨true,569880⟩⟩,
        ⟨⟨false,61555⟩,⟨false,62398⟩⟩, ⟨⟨true,7069⟩,⟨true,6456⟩⟩,
        ⟨⟨false,522⟩,⟨false,1104⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6372386846064⟩,⟨false,6373978747054⟩⟩, [
        ⟨⟨false,6348348290214⟩,⟨false,6349957904574⟩⟩,
        ⟨⟨true,500773957404⟩,⟨true,500279953235⟩⟩,
        ⟨⟨false,47903240178⟩,⟨false,47974940875⟩⟩, ⟨⟨true,4692709078⟩,⟨true,4683154056⟩⟩,
        ⟨⟨false,479760233⟩,⟨false,480987593⟩⟩, ⟨⟨true,50007541⟩,⟨true,49852569⟩⟩,
        ⟨⟨false,5287954⟩,⟨false,5307724⟩⟩, ⟨⟨true,569287⟩,⟨true,566339⟩⟩,
        ⟨⟨false,61171⟩,⟨false,62063⟩⟩, ⟨⟨true,7047⟩,⟨true,6385⟩⟩,
        ⟨⟨false,503⟩,⟨false,1132⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6372386846064⟩,⟨false,6373978747054⟩⟩,
        ⟨⟨true,503124072186⟩,⟨true,502630274238⟩⟩,
        ⟨⟨false,48144029156⟩,⟨false,48215852504⟩⟩, ⟨⟨true,4717758830⟩,⟨true,4708176561⟩⟩,
        ⟨⟨false,482414640⟩,⟨false,483646419⟩⟩, ⟨⟨true,50292612⟩,⟨true,50136994⟩⟩,
        ⟨⟨false,5318790⟩,⟨false,5338632⟩⟩, ⟨⟨true,572665⟩,⟨true,569705⟩⟩,
        ⟨⟨false,61541⟩,⟨false,62432⟩⟩, ⟨⟨true,7085⟩,⟨true,6424⟩⟩,
        ⟨⟨false,506⟩,⟨false,1136⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6387778305951⟩,⟨false,6389374477164⟩⟩, [
        ⟨⟨false,6363687903812⟩,⟨false,6365301843188⟩⟩,
        ⟨⟨true,499516444905⟩,⟨true,499021356328⟩⟩,
        ⟨⟨false,48006623172⟩,⟨false,48078480170⟩⟩, ⟨⟨true,4684185105⟩,⟨true,4674611783⟩⟩,
        ⟨⟨false,480465054⟩,⟨false,481694385⟩⟩, ⟨⟨true,49949116⟩,⟨true,49793899⟩⟩,
        ⟨⟨false,5292788⟩,⟨false,5312629⟩⟩, ⟨⟨true,568906⟩,⟨true,565906⟩⟩,
        ⟨⟨false,61181⟩,⟨false,62121⟩⟩, ⟨⟨true,7063⟩,⟨true,6353⟩⟩,
        ⟨⟨false,487⟩,⟨false,1164⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6387778305951⟩,⟨false,6389374477164⟩⟩,
        ⟨⟨true,501862284890⟩,⟨true,501367404355⟩⟩,
        ⟨⟨false,48247765622⟩,⟨false,48319745356⟩⟩, ⟨⟨true,4709205546⟩,⟨true,4699604949⟩⟩,
        ⟨⟨false,483121901⟩,⟨false,484355654⟩⟩, ⟨⟨true,50233985⟩,⟨true,50078122⟩⟩,
        ⟨⟨false,5323645⟩,⟨false,5343554⟩⟩, ⟨⟨true,572283⟩,⟨true,569271⟩⟩,
        ⟨⟨false,61551⟩,⟨false,62490⟩⟩, ⟨⟨true,7101⟩,⟨true,6392⟩⟩,
        ⟨⟨false,490⟩,⟨false,1168⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6397829415669⟩,⟨false,6399428814627⟩⟩, [
        ⟨⟨false,6373691327991⟩,⟨false,6375308533738⟩⟩,
        ⟨⟨true,498542387388⟩,⟨true,498046504645⟩⟩,
        ⟨⟨false,48101663330⟩,⟨false,48173648460⟩⟩, ⟨⟨true,4674892794⟩,⟨true,4665301873⟩⟩,
        ⟨⟨false,481375461⟩,⟨false,482607012⟩⟩, ⟨⟨true,49859757⟩,⟨true,49704231⟩⟩,
        ⟨⟨false,5301556⟩,⟨false,5321476⟩⟩, ⟨⟨true,568060⟩,⟨true,565010⟩⟩,
        ⟨⟨false,61242⟩,⟨false,62230⟩⟩, ⟨⟨true,7079⟩,⟨true,6321⟩⟩,
        ⟨⟨false,471⟩,⟨false,1196⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6397829415669⟩,⟨false,6399428814627⟩⟩,
        ⟨⟨true,500883564937⟩,⟨true,500387891587⟩⟩,
        ⟨⟨false,48343262573⟩,⟨false,48415370572⟩⟩, ⟨⟨true,4699868389⟩,⟨true,4690250157⟩⟩,
        ⟨⟨false,484036720⟩,⟨false,485272698⟩⟩, ⟨⟨true,50144192⟩,⟨true,49988019⟩⟩,
        ⟨⟨false,5332458⟩,⟨false,5352442⟩⟩, ⟨⟨true,571435⟩,⟨true,568373⟩⟩,
        ⟨⟨false,61612⟩,⟨false,62600⟩⟩, ⟨⟨true,7117⟩,⟨true,6360⟩⟩,
        ⟨⟨false,474⟩,⟨false,1200⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6404338680158⟩,⟨false,6405940455890⟩⟩, [
        ⟨⟨false,6380159188830⟩,⟨false,6381778796898⟩⟩,
        ⟨⟨true,497812623877⟩,⟨true,497316161950⟩⟩,
        ⟨⟨false,48184128655⟩,⟨false,48256215977⟩⟩, ⟨⟨true,4665559663⟩,⟨true,4655952716⟩⟩,
        ⟨⟨false,482433380⟩,⟨false,483667274⟩⟩, ⟨⟨true,49739672⟩,⟨true,49583786⟩⟩,
        ⟨⟨false,5315189⟩,⟨false,5335198⟩⟩, ⟨⟨true,566527⟩,⟨true,563426⟩⟩,
        ⟨⟨false,61396⟩,⟨false,62432⟩⟩, ⟨⟨true,7083⟩,⟨true,6277⟩⟩,
        ⟨⟨false,455⟩,⟨false,1228⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6404338680158⟩,⟨false,6405940455890⟩⟩,
        ⟨⟨true,500149115388⟩,⟨true,499652863657⟩⟩,
        ⟨⟨false,48426259071⟩,⟨false,48498469434⟩⟩, ⟨⟨true,4690474954⟩,⟨true,4680840650⟩⟩,
        ⟨⟨false,485101494⟩,⟨false,486339827⟩⟩, ⟨⟨true,50023326⟩,⟨true,49866791⟩⟩,
        ⟨⟨false,5346180⟩,⟨false,5366252⟩⟩, ⟨⟨true,569895⟩,⟨true,566778⟩⟩,
        ⟨⟨false,61766⟩,⟨false,62803⟩⟩, ⟨⟨true,7121⟩,⟨true,6316⟩⟩,
        ⟨⟨false,458⟩,⟨false,1232⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5153212687586⟩,⟨false,5159418563303⟩⟩, [
        ⟨⟨false,5122605175707⟩,⟨false,5128815922390⟩⟩,
        ⟨⟨true,559467152659⟩,⟨true,558361464131⟩⟩,
        ⟨⟨false,60943152647⟩,⟨false,61111274020⟩⟩, ⟨⟨true,6684233048⟩,⟨true,6660602487⟩⟩,
        ⟨⟨false,728911118⟩,⟨false,732080296⟩⟩, ⟨⟨true,80285182⟩,⟨true,79873105⟩⟩,
        ⟨⟨false,8763600⟩,⟨false,8816053⟩⟩, ⟨⟨true,969330⟩,⟨true,962734⟩⟩,
        ⟨⟨false,105878⟩,⟨false,106726⟩⟩, ⟨⟨true,11783⟩,⟨true,11638⟩⟩,
        ⟨⟨false,1258⟩,⟨false,1325⟩⟩, ⟨⟨true,168⟩,⟨true,117⟩⟩], [
        ⟨⟨false,5153212687586⟩,⟨false,5159418563303⟩⟩,
        ⟨⟨true,562814437920⟩,⟨true,561706647595⟩⟩,
        ⟨⟨false,61309239672⟩,⟨false,61477883204⟩⟩, ⟨⟨true,6724438350⟩,⟨true,6700718129⟩⟩,
        ⟨⟨false,733312607⟩,⟨false,736495237⟩⟩, ⟨⟨true,80770608⟩,⟨true,80356646⟩⟩,
        ⟨⟨false,8816787⟩,⟨false,8869491⟩⟩, ⟨⟨true,975218⟩,⟨true,968593⟩⟩,
        ⟨⟨false,106522⟩,⟨false,107375⟩⟩, ⟨⟨true,11853⟩,⟨true,11713⟩⟩,
        ⟨⟨false,1268⟩,⟨false,1333⟩⟩, ⟨⟨true,168⟩,⟨true,118⟩⟩, ⟨⟨true,11⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8424741646615⟩,⟨false,8434400988554⟩⟩, [
        ⟨⟨false,8379360903094⟩,⟨false,8389031229458⟩⟩,
        ⟨⟨true,869381676329⟩,⟨true,867688748372⟩⟩,
        ⟨⟨false,90375855077⟩,⟨false,90624868496⟩⟩, ⟨⟨true,9499874188⟩,⟨true,9466109439⟩⟩,
        ⟨⟨false,996797602⟩,⟨false,1001169673⟩⟩, ⟨⟨true,106046478⟩,⟨true,105496455⟩⟩,
        ⟨⟨false,11218595⟩,⟨false,11286521⟩⟩, ⟨⟨true,1206653⟩,⟨true,1198325⟩⟩,
        ⟨⟨false,128509⟩,⟨false,129575⟩⟩, ⟨⟨true,14006⟩,⟨true,13794⟩⟩,
        ⟨⟨false,1444⟩,⟨false,1560⟩⟩, ⟨⟨true,214⟩,⟨true,112⟩⟩], [
        ⟨⟨false,8424741646615⟩,⟨false,8434400988554⟩⟩,
        ⟨⟨true,874137778909⟩,⟨true,872442117532⟩⟩,
        ⟨⟨false,90876405058⟩,⟨false,91126118741⟩⟩, ⟨⟨true,9552969458⟩,⟨true,9519086572⟩⟩,
        ⟨⟨false,1002431378⟩,⟨false,1006820744⟩⟩, ⟨⟨true,106650648⟩,⟨true,106098256⟩⟩,
        ⟨⟨false,11283152⟩,⟨false,11351382⟩⟩, ⟨⟨true,1213643⟩,⟨true,1205277⟩⟩,
        ⟨⟨false,129258⟩,⟨false,130331⟩⟩, ⟨⟨true,14089⟩,⟨true,13880⟩⟩,
        ⟨⟨false,1455⟩,⟨false,1570⟩⟩, ⟨⟨true,214⟩,⟨true,113⟩⟩, ⟨⟨true,27⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10484206020565⟩,⟨false,10495733338578⟩⟩, [
        ⟨⟨false,10432071613134⟩,⟨false,10443614699588⟩⟩,
        ⟨⟨true,1035709800405⟩,⟨true,1033710891683⟩⟩,
        ⟨⟨false,103837250067⟩,⟨false,104123850164⟩⟩,
        ⟨⟨true,10598153234⟩,⟨true,10560274326⟩⟩, ⟨⟨false,1085948182⟩,⟨false,1090743479⟩⟩,
        ⟨⟨true,113369401⟩,⟨true,112777455⟩⟩, ⟨⟨false,11814600⟩,⟨false,11886601⟩⟩,
        ⟨⟨true,1255953⟩,⟨true,1247209⟩⟩, ⟨⟨false,132506⟩,⟨false,133653⟩⟩,
        ⟨⟨true,14364⟩,⟨true,14100⟩⟩, ⟨⟨false,1445⟩,⟨false,1613⟩⟩, ⟨⟨true,246⟩,⟨true,96⟩⟩], [
        ⟨⟨false,10484206020565⟩,⟨false,10495733338578⟩⟩,
        ⟨⟨true,1041014997956⟩,⟨true,1039013213730⟩⟩,
        ⟨⟨false,104382528054⟩,⟨false,104669884068⟩⟩,
        ⟨⟨true,10654909728⟩,⟨true,10616904463⟩⟩, ⟨⟨false,1091880993⟩,⟨false,1096694560⟩⟩,
        ⟨⟨true,113998208⟩,⟨true,113403792⟩⟩, ⟨⟨false,11881173⟩,⟨false,11953487⟩⟩,
        ⟨⟨true,1263110⟩,⟨true,1254325⟩⟩, ⟨⟨false,133268⟩,⟨false,134425⟩⟩,
        ⟨⟨true,14448⟩,⟨true,14187⟩⟩, ⟨⟨false,1456⟩,⟨false,1623⟩⟩, ⟨⟨true,246⟩,⟨true,97⟩⟩,
        ⟨⟨true,43⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11769754948247⟩,⟨false,11782257351622⟩⟩, [
        ⟨⟨false,11714747910323⟩,⟨false,11727269165787⟩⟩,
        ⟨⟨true,1121417861118⟩,⟨true,1119262078096⟩⟩,
        ⟨⟨false,109564529307⟩,⟨false,109867916171⟩⟩,
        ⟨⟨true,10984526495⟩,⟨true,10945087188⟩⟩, ⟨⟨false,1111895309⟩,⟨false,1116825709⟩⟩,
        ⟨⟨true,115136213⟩,⟨true,114533029⟩⟩, ⟨⟨false,11933763⟩,⟨false,12006704⟩⟩,
        ⟨⟨true,1264160⟩,⟨true,1255306⟩⟩, ⟨⟨false,133036⟩,⟨false,134238⟩⟩,
        ⟨⟨true,14427⟩,⟨true,14113⟩⟩, ⟨⟨false,1429⟩,⟨false,1645⟩⟩, ⟨⟨true,278⟩,⟨true,80⟩⟩], [
        ⟨⟨false,11769754948247⟩,⟨false,11782257351622⟩⟩,
        ⟨⟨true,1126916080174⟩,⟨true,1124757411682⟩⟩,
        ⟨⟨false,110122821743⟩,⟨false,110426980168⟩⟩,
        ⟨⟨true,11042165651⟩,⟨true,11002597889⟩⟩, ⟨⟨false,1117887900⟩,⟨false,1122836780⟩⟩,
        ⟨⟨true,115769111⟩,⟨true,115163434⟩⟩, ⟨⟨false,12000611⟩,⟨false,12073867⟩⟩,
        ⟨⟨true,1271337⟩,⟨true,1262443⟩⟩, ⟨⟨false,133799⟩,⟨false,135011⟩⟩,
        ⟨⟨true,14511⟩,⟨true,14200⟩⟩, ⟨⟨false,1440⟩,⟨false,1655⟩⟩, ⟨⟨true,278⟩,⟨true,81⟩⟩,
        ⟨⟨true,59⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12565462992044⟩,⟨false,12578450811574⟩⟩, [
        ⟨⟨false,12509353561117⟩,⟨false,12522361944248⟩⟩,
        ⟨⟨true,1163161794564⟩,⟨true,1160926756408⟩⟩,
        ⟨⟨false,111762492476⟩,⟨false,112072981834⟩⟩,
        ⟨⟨true,11101697431⟩,⟨true,11061721459⟩⟩, ⟨⟨false,1118119570⟩,⟨false,1123087421⟩⟩,
        ⟨⟨true,115472690⟩,⟨true,114866975⟩⟩, ⟨⟨false,11951757⟩,⟨false,12024894⟩⟩,
        ⟨⟨true,1265170⟩,⟨true,1256258⟩⟩, ⟨⟨false,133064⟩,⟨false,134316⟩⟩,
        ⟨⟨true,14459⟩,⟨true,14097⟩⟩, ⟨⟨false,1413⟩,⟨false,1677⟩⟩, ⟨⟨true,310⟩,⟨true,64⟩⟩], [
        ⟨⟨false,12565462992044⟩,⟨false,12578450811574⟩⟩,
        ⟨⟨true,1168718501568⟩,⟨true,1166480588250⟩⟩,
        ⟨⟨false,112323906725⟩,⟨false,112635171511⟩⟩,
        ⟨⟨true,11159504539⟩,⟨true,11119399662⟩⟩, ⟨⟨false,1124121196⟩,⟨false,1129107563⟩⟩,
        ⟨⟨true,116106079⟩,⟨true,115497871⟩⟩, ⟨⟨false,12018634⟩,⟨false,12092083⟩⟩,
        ⟨⟨true,1272349⟩,⟨true,1263397⟩⟩, ⟨⟨false,133827⟩,⟨false,135089⟩⟩,
        ⟨⟨true,14543⟩,⟨true,14184⟩⟩, ⟨⟨false,1424⟩,⟨false,1687⟩⟩, ⟨⟨true,310⟩,⟨true,65⟩⟩,
        ⟨⟨true,75⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13053833799987⟩,⟨false,13067047079662⟩⟩, [
        ⟨⟨false,12997364972504⟩,⟨false,13010599629604⟩⟩,
        ⟨⟨true,1181790230496⟩,⟨true,1179515478518⟩⟩,
        ⟨⟨false,112478808115⟩,⟨false,112792074130⟩⟩,
        ⟨⟨true,11129764142⟩,⟨true,11089629523⟩⟩, ⟨⟨false,1119218106⟩,⟨false,1124194297⟩⟩,
        ⟨⟨true,115516779⟩,⟨true,114910617⟩⟩, ⟨⟨false,11953483⟩,⟨false,12026688⟩⟩,
        ⟨⟨true,1265266⟩,⟨true,1256304⟩⟩, ⟨⟨false,133048⟩,⟨false,134348⟩⟩,
        ⟨⟨true,14491⟩,⟨true,14081⟩⟩, ⟨⟨false,1397⟩,⟨false,1709⟩⟩, ⟨⟨true,342⟩,⟨true,48⟩⟩], [
        ⟨⟨false,13053833799987⟩,⟨false,13067047079662⟩⟩,
        ⟨⟨true,1187360933628⟩,⟨true,1185083312507⟩⟩,
        ⟨⟨false,113040773525⟩,⟨false,113354815787⟩⟩,
        ⟨⟨true,11187593225⟩,⟨true,11147329630⟩⟩, ⟨⟨false,1125220611⟩,⟨false,1130215321⟩⟩,
        ⟨⟨true,116150202⟩,⟨true,115541547⟩⟩, ⟨⟨false,12020362⟩,⟨false,12093879⟩⟩,
        ⟨⟨true,1272445⟩,⟨true,1263443⟩⟩, ⟨⟨false,133811⟩,⟨false,135121⟩⟩,
        ⟨⟨true,14575⟩,⟨true,14168⟩⟩, ⟨⟨false,1408⟩,⟨false,1719⟩⟩, ⟨⟨true,342⟩,⟨true,49⟩⟩,
        ⟨⟨true,91⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13351052721145⟩,⟨false,13364359131732⟩⟩, [
        ⟨⟨false,13294497735385⟩,⟨false,13307825831385⟩⟩,
        ⟨⟨true,1188842381479⟩,⟨true,1186547649211⟩⟩,
        ⟨⟨false,112650318360⟩,⟨false,112964525835⟩⟩,
        ⟨⟨true,11134095502⟩,⟨true,11093925370⟩⟩, ⟨⟨false,1119328188⟩,⟨false,1124305641⟩⟩,
        ⟨⟨true,115519715⟩,⟨true,114913474⟩⟩, ⟨⟨false,11953537⟩,⟨false,12026790⟩⟩,
        ⟨⟨true,1265298⟩,⟨true,1256288⟩⟩, ⟨⟨false,133032⟩,⟨false,134380⟩⟩,
        ⟨⟨true,14523⟩,⟨true,14065⟩⟩, ⟨⟨false,1381⟩,⟨false,1741⟩⟩, ⟨⟨true,374⟩,⟨true,32⟩⟩], [
        ⟨⟨false,13351052721145⟩,⟨false,13364359131732⟩⟩,
        ⟨⟨true,1194415241041⟩,⟨true,1192117641076⟩⟩,
        ⟨⟨false,113212339069⟩,⟨false,113527322923⟩⟩,
        ⟨⟨true,11191926034⟩,⟨true,11151626924⟩⟩, ⟨⟨false,1125330732⟩,⟨false,1130326704⟩⟩,
        ⟨⟨true,116153140⟩,⟨true,115544404⟩⟩, ⟨⟨false,12020416⟩,⟨false,12093981⟩⟩,
        ⟨⟨true,1272477⟩,⟨true,1263427⟩⟩, ⟨⟨false,133795⟩,⟨false,135153⟩⟩,
        ⟨⟨true,14607⟩,⟨true,14152⟩⟩, ⟨⟨false,1392⟩,⟨false,1751⟩⟩, ⟨⟨true,374⟩,⟨true,33⟩⟩,
        ⟨⟨true,107⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13530416199905⟩,⟨false,13543752222199⟩⟩, [
        ⟨⟨false,13473852049382⟩,⟨false,13487209820566⟩⟩,
        ⟨⟨true,1190496060394⟩,⟨true,1188191039677⟩⟩,
        ⟨⟨false,112668476297⟩,⟨false,112982898622⟩⟩,
        ⟨⟨true,11134320254⟩,⟨true,11094146198⟩⟩, ⟨⟨false,1119331008⟩,⟨false,1124308567⟩⟩,
        ⟨⟨true,115519781⟩,⟨true,114913492⟩⟩, ⟨⟨false,11953521⟩,⟨false,12026822⟩⟩,
        ⟨⟨true,1265330⟩,⟨true,1256272⟩⟩, ⟨⟨false,133016⟩,⟨false,134412⟩⟩,
        ⟨⟨true,14555⟩,⟨true,14049⟩⟩, ⟨⟨false,1365⟩,⟨false,1773⟩⟩, ⟨⟨true,406⟩,⟨true,16⟩⟩], [
        ⟨⟨false,13530416199905⟩,⟨false,13543752222199⟩⟩,
        ⟨⟨true,1196069031352⟩,⟨true,1193761142942⟩⟩,
        ⟨⟨false,113230498438⟩,⟨false,113545697151⟩⟩,
        ⟨⟨true,11192150803⟩,⟨true,11151847769⟩⟩, ⟨⟨false,1125333552⟩,⟨false,1130329631⟩⟩,
        ⟨⟨true,116153206⟩,⟨true,115544422⟩⟩, ⟨⟨false,12020400⟩,⟨false,12094013⟩⟩,
        ⟨⟨true,1272509⟩,⟨true,1263411⟩⟩, ⟨⟨false,133779⟩,⟨false,135185⟩⟩,
        ⟨⟨true,14639⟩,⟨true,14136⟩⟩, ⟨⟨false,1376⟩,⟨false,1783⟩⟩, ⟨⟨true,406⟩,⟨true,17⟩⟩,
        ⟨⟨true,123⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13637739060014⟩,⟨false,13651091800824⟩⟩, [
        ⟨⟨false,13581172393253⟩,⟨false,13594546908785⟩⟩,
        ⟨⟨true,1189920030781⟩,⟨true,1187609049256⟩⟩,
        ⟨⟨false,112673446835⟩,⟨false,112987941155⟩⟩,
        ⟨⟨true,11134272006⟩,⟨true,11094096924⟩⟩, ⟨⟨false,1119331493⟩,⟨false,1124309110⟩⟩,
        ⟨⟨true,115519796⟩,⟨true,114913459⟩⟩, ⟨⟨false,11953505⟩,⟨false,12026854⟩⟩,
        ⟨⟨true,1265347⟩,⟨true,1256241⟩⟩, ⟨⟨false,133000⟩,⟨false,134444⟩⟩,
        ⟨⟨true,14572⟩,⟨true,14018⟩⟩, ⟨⟨false,1349⟩,⟨false,1805⟩⟩, ⟨⟨true,423⟩,⟨false,15⟩⟩], [
        ⟨⟨false,13637739060014⟩,⟨false,13651091800824⟩⟩,
        ⟨⟨true,1195492977247⟩,⟨true,1193179128254⟩⟩,
        ⟨⟨false,113235469235⟩,⟨false,113550739937⟩⟩,
        ⟨⟨true,11192102551⟩,⟨true,11151798491⟩⟩, ⟨⟨false,1125334037⟩,⟨false,1130330174⟩⟩,
        ⟨⟨true,116153221⟩,⟨true,115544389⟩⟩, ⟨⟨false,12020384⟩,⟨false,12094045⟩⟩,
        ⟨⟨true,1272526⟩,⟨true,1263380⟩⟩, ⟨⟨false,133763⟩,⟨false,135217⟩⟩,
        ⟨⟨true,14656⟩,⟨true,14105⟩⟩, ⟨⟨false,1360⟩,⟨false,1815⟩⟩, ⟨⟨true,423⟩,⟨false,14⟩⟩,
        ⟨⟨true,139⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13701410533377⟩,⟨false,13714783267004⟩⟩, [
        ⟨⟨false,13644830457594⟩,⟨false,13658225033745⟩⟩,
        ⟨⟨true,1188644887374⟩,⟨true,1186329920266⟩⟩,
        ⟨⟨false,112700119302⟩,⟨false,113014762628⟩⟩,
        ⟨⟨true,11133691738⟩,⟨true,11093511831⟩⟩, ⟨⟨false,1119344544⟩,⟨false,1124322340⟩⟩,
        ⟨⟨true,115519516⟩,⟨true,114913127⟩⟩, ⟨⟨false,11953491⟩,⟨false,12026888⟩⟩,
        ⟨⟨true,1265363⟩,⟨true,1256209⟩⟩, ⟨⟨false,132984⟩,⟨false,134476⟩⟩,
        ⟨⟨true,14588⟩,⟨true,13986⟩⟩, ⟨⟨false,1333⟩,⟨false,1837⟩⟩, ⟨⟨true,439⟩,⟨false,47⟩⟩], [
        ⟨⟨false,13701410533377⟩,⟨false,13714783267004⟩⟩,
        ⟨⟨true,1194217542074⟩,⟨true,1191899708276⟩⟩,
        ⟨⟨false,113262148273⟩,⟨false,113577567980⟩⟩,
        ⟨⟨true,11191522135⟩,⟨true,11151213242⟩⟩, ⟨⟨false,1125347091⟩,⟨false,1130343408⟩⟩,
        ⟨⟨true,116152941⟩,⟨true,115544057⟩⟩, ⟨⟨false,12020370⟩,⟨false,12094079⟩⟩,
        ⟨⟨true,1272542⟩,⟨true,1263348⟩⟩, ⟨⟨false,133747⟩,⟨false,135249⟩⟩,
        ⟨⟨true,14672⟩,⟨true,14073⟩⟩, ⟨⟨false,1344⟩,⟨false,1847⟩⟩, ⟨⟨true,439⟩,⟨false,46⟩⟩,
        ⟨⟨true,155⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13738867052218⟩,⟨false,13752257640852⟩⟩, [
        ⟨⟨false,13682263923743⟩,⟨false,13695676424418⟩⟩,
        ⟨⟨true,1187343192958⟩,⟨true,1185025444060⟩⟩,
        ⟨⟨false,112746052384⟩,⟨false,113060871383⟩⟩,
        ⟨⟨true,11132047357⟩,⟨true,11091858536⟩⟩, ⟨⟨false,1119404210⟩,⟨false,1124382466⟩⟩,
        ⟨⟨true,115517345⟩,⟨true,114910888⟩⟩, ⟨⟨false,11953548⟩,⟨false,12026993⟩⟩,
        ⟨⟨true,1265379⟩,⟨true,1256177⟩⟩, ⟨⟨false,132968⟩,⟨false,134508⟩⟩,
        ⟨⟨true,14604⟩,⟨true,13954⟩⟩, ⟨⟨false,1317⟩,⟨false,1869⟩⟩, ⟨⟨true,455⟩,⟨false,79⟩⟩], [
        ⟨⟨false,13738867052218⟩,⟨false,13752257640852⟩⟩,
        ⟨⟨true,1192915022445⟩,⟨true,1190594407903⟩⟩,
        ⟨⟨false,113308111306⟩,⟨false,113623706697⟩⟩,
        ⟨⟨true,11189876652⟩,⟨true,11149558844⟩⟩, ⟨⟨false,1125406800⟩,⟨false,1130403579⟩⟩,
        ⟨⟨true,116150769⟩,⟨true,115541815⟩⟩, ⟨⟨false,12020427⟩,⟨false,12094184⟩⟩,
        ⟨⟨true,1272558⟩,⟨true,1263316⟩⟩, ⟨⟨false,133731⟩,⟨false,135281⟩⟩,
        ⟨⟨true,14688⟩,⟨true,14041⟩⟩, ⟨⟨false,1328⟩,⟨false,1879⟩⟩, ⟨⟨true,455⟩,⟨false,78⟩⟩,
        ⟨⟨true,171⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13760716465236⟩,⟨false,13774121121406⟩⟩, [
        ⟨⟨false,13704086217622⟩,⟨false,13717512840291⟩⟩,
        ⟨⟨true,1186260937427⟩,⟨true,1183941204719⟩⟩,
        ⟨⟨false,112800116866⟩,⟨false,113115105448⟩⟩,
        ⟨⟨true,11129326747⟩,⟨true,11089125989⟩⟩, ⟨⟨false,1119542084⟩,⟨false,1124521150⟩⟩,
        ⟨⟨true,115510332⟩,⟨true,114903780⟩⟩, ⟨⟨false,11953887⟩,⟨false,12027381⟩⟩,
        ⟨⟨true,1265385⟩,⟨true,1256135⟩⟩, ⟨⟨false,132952⟩,⟨false,134540⟩⟩,
        ⟨⟨true,14620⟩,⟨true,13922⟩⟩, ⟨⟨false,1301⟩,⟨false,1901⟩⟩, ⟨⟨true,471⟩,⟨false,111⟩⟩], [
        ⟨⟨false,13760716465236⟩,⟨false,13774121121406⟩⟩,
        ⟨⟨true,1191831402291⟩,⟨true,1189508804847⟩⟩,
        ⟨⟨false,113362244953⟩,⟨false,113678009966⟩⟩,
        ⟨⟨true,11187152510⟩,⟨true,11146822761⟩⟩, ⟨⟨false,1125544855⟩,⟨false,1130542446⟩⟩,
        ⟨⟨true,116143746⟩,⟨true,115534695⟩⟩, ⟨⟨false,12020766⟩,⟨false,12094573⟩⟩,
        ⟨⟨true,1272564⟩,⟨true,1263274⟩⟩, ⟨⟨false,133715⟩,⟨false,135313⟩⟩,
        ⟨⟨true,14704⟩,⟨true,14009⟩⟩, ⟨⟨false,1312⟩,⟨false,1911⟩⟩, ⟨⟨true,471⟩,⟨false,110⟩⟩,
        ⟨⟨true,187⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13773354570978⟩,⟨false,13786769533074⟩⟩, [
        ⟨⟨false,13716697899666⟩,⟨false,13730134864287⟩⟩,
        ⟨⟨true,1185447596069⟩,⟨true,1183126421358⟩⟩,
        ⟨⟨false,112852797680⟩,⟨false,113167935130⟩⟩,
        ⟨⟨true,11125899592⟩,⟨true,11085685550⟩⟩, ⟨⟨false,1119765998⟩,⟨false,1124746190⟩⟩,
        ⟨⟨true,115495661⟩,⟨true,114888975⟩⟩, ⟨⟨false,11954833⟩,⟨false,12028380⟩⟩,
        ⟨⟨true,1265344⟩,⟨true,1256046⟩⟩, ⟨⟨false,132936⟩,⟨false,134572⟩⟩,
        ⟨⟨true,14636⟩,⟨true,13890⟩⟩, ⟨⟨false,1285⟩,⟨false,1933⟩⟩, ⟨⟨true,487⟩,⟨false,143⟩⟩], [
        ⟨⟨false,13773354570978⟩,⟨false,13786769533074⟩⟩,
        ⟨⟨true,1191016341895⟩,⟨true,1188692303048⟩⟩,
        ⟨⟨false,113415038088⟩,⟨false,113730952049⟩⟩,
        ⟨⟨true,11183717986⟩,⟨true,11143374941⟩⟩, ⟨⟨false,1125769256⟩,⟨false,1130767975⟩⟩,
        ⟨⟨true,116129042⟩,⟨true,115519858⟩⟩, ⟨⟨false,12021714⟩,⟨false,12095573⟩⟩,
        ⟨⟨true,1272523⟩,⟨true,1263185⟩⟩, ⟨⟨false,133699⟩,⟨false,135345⟩⟩,
        ⟨⟨true,14720⟩,⟨true,13977⟩⟩, ⟨⟨false,1296⟩,⟨false,1943⟩⟩, ⟨⟨true,487⟩,⟨false,142⟩⟩,
        ⟨⟨true,203⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13780603169439⟩,⟨false,13794025318960⟩⟩, [
        ⟨⟨false,13723923541030⟩,⟨false,13737367713381⟩⟩,
        ⟨⟨true,1184873415915⟩,⟨true,1182551196677⟩⟩,
        ⟨⟨false,112898556484⟩,⟨false,113213817100⟩⟩,
        ⟨⟨true,11122242302⟩,⟨true,11082015057⟩⟩, ⟨⟨false,1120059153⟩,⟨false,1125040691⟩⟩,
        ⟨⟨true,115472114⟩,⟨true,114865257⟩⟩, ⟨⟨false,11956712⟩,⟨false,12030315⟩⟩,
        ⟨⟨true,1265214⟩,⟨true,1255867⟩⟩, ⟨⟨false,132923⟩,⟨false,134607⟩⟩,
        ⟨⟨true,14652⟩,⟨true,13858⟩⟩, ⟨⟨false,1269⟩,⟨false,1965⟩⟩, ⟨⟨true,503⟩,⟨false,175⟩⟩], [
        ⟨⟨false,13780603169439⟩,⟨false,13794025318960⟩⟩,
        ⟨⟨true,1190440326822⟩,⟨true,1188115243486⟩⟩,
        ⟨⟨false,113460943971⟩,⟨false,113776981241⟩⟩,
        ⟨⟨true,11180048872⟩,⟨true,11139692603⟩⟩, ⟨⟨false,1126063363⟩,⟨false,1131063430⟩⟩,
        ⟨⟨true,116105420⟩,⟨true,115496063⟩⟩, ⟨⟨false,12023596⟩,⟨false,12097517⟩⟩,
        ⟨⟨true,1272392⟩,⟨true,1263006⟩⟩, ⟨⟨false,133686⟩,⟨false,135380⟩⟩,
        ⟨⟨true,14736⟩,⟨true,13945⟩⟩, ⟨⟨false,1280⟩,⟨false,1975⟩⟩, ⟨⟨true,503⟩,⟨false,174⟩⟩,
        ⟨⟨true,219⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13784725624651⟩,⟨false,13798152606237⟩⟩, [
        ⟨⟨false,13728027557483⟩,⟨false,13741476571117⟩⟩,
        ⟨⟨true,1184485532297⟩,⟨true,1182162570594⟩⟩,
        ⟨⟨false,112935292620⟩,⟨false,113250651234⟩⟩,
        ⟨⟨true,11118755903⟩,⟨true,11078516490⟩⟩, ⟨⟨false,1120390705⟩,⟨false,1125373696⟩⟩,
        ⟨⟨true,115440537⟩,⟨true,114833475⟩⟩, ⟨⟨false,11959704⟩,⟨false,12033374⟩⟩,
        ⟨⟨true,1264949⟩,⟨true,1255552⟩⟩, ⟨⟨false,132927⟩,⟨false,134659⟩⟩,
        ⟨⟨true,14668⟩,⟨true,13826⟩⟩, ⟨⟨false,1253⟩,⟨false,1997⟩⟩, ⟨⟨true,519⟩,⟨false,207⟩⟩], [
        ⟨⟨false,13784725624651⟩,⟨false,13798152606237⟩⟩,
        ⟨⟨true,1190050693229⟩,⟨true,1187724866966⟩⟩,
        ⟨⟨false,113497846533⟩,⟨false,113813981981⟩⟩,
        ⟨⟨true,11176546612⟩,⟨true,11136178149⟩⟩, ⟨⟨false,1126396430⟩,⟨false,1131397954⟩⟩,
        ⟨⟨true,116073698⟩,⟨true,115464137⟩⟩, ⟨⟨false,12026604⟩,⟨false,12100591⟩⟩,
        ⟨⟨true,1272127⟩,⟨true,1262690⟩⟩, ⟨⟨false,133690⟩,⟨false,135433⟩⟩,
        ⟨⟨true,14752⟩,⟨true,13913⟩⟩, ⟨⟨false,1264⟩,⟨false,2007⟩⟩, ⟨⟨true,519⟩,⟨false,206⟩⟩,
        ⟨⟨true,235⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13787050435876⟩,⟨false,13800480572659⟩⟩, [
        ⟨⟨false,13730338396191⟩,⟨false,13743790567356⟩⟩,
        ⟨⟨true,1184232178457⟩,⟨true,1181908700258⟩⟩,
        ⟨⟨false,112963112845⟩,⟨false,113278547248⟩⟩,
        ⟨⟨true,11115696301⟩,⟨true,11075446322⟩⟩, ⟨⟨false,1120727704⟩,⟨false,1125712140⟩⟩,
        ⟨⟨true,115403377⟩,⟨true,114796090⟩⟩, ⟨⟨false,11963790⟩,⟨false,12037528⟩⟩,
        ⟨⟨true,1264517⟩,⟨true,1255071⟩⟩, ⟨⟨false,132952⟩,⟨false,134733⟩⟩,
        ⟨⟨true,14684⟩,⟨true,13794⟩⟩, ⟨⟨false,1237⟩,⟨false,2029⟩⟩, ⟨⟨true,535⟩,⟨false,239⟩⟩], [
        ⟨⟨false,13787050435876⟩,⟨false,13800480572659⟩⟩,
        ⟨⟨true,1189795802676⟩,⟨true,1187469459122⟩⟩,
        ⟨⟨false,113525836034⟩,⟨false,113842047476⟩⟩,
        ⟨⟨true,11173468337⟩,⟨true,11133089268⟩⟩, ⟨⟨false,1126735491⟩,⟨false,1131738466⟩⟩,
        ⟨⟨true,116036312⟩,⟨true,115426523⟩⟩, ⟨⟨false,12030712⟩,⟨false,12104772⟩⟩,
        ⟨⟨true,1271694⟩,⟨true,1262206⟩⟩, ⟨⟨false,133716⟩,⟨false,135507⟩⟩,
        ⟨⟨true,14768⟩,⟨true,13881⟩⟩, ⟨⟨false,1248⟩,⟨false,2039⟩⟩, ⟨⟨true,535⟩,⟨false,238⟩⟩,
        ⟨⟨true,251⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,510487541467⟩,⟨false,520304609572⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,510487541467⟩,⟨false,520304609572⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z82B0
