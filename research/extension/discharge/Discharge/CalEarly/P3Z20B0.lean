import Discharge.CalEarly.P3Z20D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z20B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z20D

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

private def midA : Iv := ⟨⟨false,22416035718589⟩,⟨false,22418074878882⟩⟩
private def halfA : Iv := ⟨⟨false,4006773348825⟩,⟨false,4006836700473⟩⟩
private def midB : Iv := ⟨⟨false,30597432147916⟩,⟨false,30598483403886⟩⟩
private def halfB : Iv := ⟨⟨false,4173571824530⟩,⟨false,4174623080500⟩⟩
private def midDiff : Iv := ⟨⟨true,8181396429329⟩,⟨true,8180408525002⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133773204063⟩,⟨true,4133720920313⟩⟩,
    ⟨⟨false,131926831006⟩,⟨false,131927758964⟩⟩, ⟨⟨false,1167769492⟩,⟨false,1167860399⟩⟩,
    ⟨⟨true,13628429⟩,⟨true,13628296⟩⟩, ⟨⟨true,1036426⟩,⟨true,1036334⟩⟩,
    ⟨⟨false,10990⟩,⟨false,10994⟩⟩, ⟨⟨false,1336⟩,⟨false,1340⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133718139868⟩,⟨false,4133776020446⟩⟩,
    ⟨⟨false,132826613240⟩,⟨false,132862637234⟩⟩, ⟨⟨false,1474594812⟩,⟨false,1475267220⟩⟩,
    ⟨⟨true,12782642⟩,⟨true,12769822⟩⟩, ⟨⟨true,1342649⟩,⟨true,1341363⟩⟩,
    ⟨⟨false,6027⟩,⟨false,6050⟩⟩, ⟨⟨false,2094⟩,⟨false,2103⟩⟩, ⟨⟨false,22⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1771132923956⟩,⟨false,1771712697919⟩⟩, [
        ⟨⟨false,1760035340627⟩,⟨false,1760620347831⟩⟩,
        ⟨⟨true,197269712772⟩,⟨true,197113724653⟩⟩,
        ⟨⟨false,22105985230⟩,⟨false,22133850784⟩⟩, ⟨⟨true,2486855421⟩,⟨true,2482535715⟩⟩,
        ⟨⟨false,279169458⟩,⟨false,279792010⟩⟩, ⟨⟨true,31521347⟩,⟨true,31435490⟩⟩,
        ⟨⟨false,3544401⟩,⟨false,3555930⟩⟩, ⟨⟨true,401684⟩,⟨true,400145⟩⟩,
        ⟨⟨false,45219⟩,⟨false,45448⟩⟩, ⟨⟨true,5167⟩,⟨true,5094⟩⟩,
        ⟨⟨false,557⟩,⟨false,606⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1771132923956⟩,⟨false,1771712697919⟩⟩,
        ⟨⟨true,198516008473⟩,⟨true,198360010065⟩⟩,
        ⟨⟨false,22246135327⟩,⟨false,22274070713⟩⟩, ⟨⟨true,2502652718⟩,⟨true,2498317254⟩⟩,
        ⟨⟨false,280948876⟩,⟨false,281574113⟩⟩, ⟨⟨true,31722654⟩,⟨true,31636382⟩⟩,
        ⟨⟨false,3567117⟩,⟨false,3578695⟩⟩, ⟨⟨true,404261⟩,⟨true,402713⟩⟩,
        ⟨⟨false,45510⟩,⟨false,45740⟩⟩, ⟨⟨true,5201⟩,⟨true,5128⟩⟩,
        ⟨⟨false,557⟩,⟨false,613⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3066072072958⟩,⟨false,3067026612419⟩⟩, [
        ⟨⟨false,3048819032175⟩,⟨false,3049782633236⟩⟩,
        ⟨⟨true,323005001168⟩,⟨true,322745920986⟩⟩,
        ⟨⟨false,34375228294⟩,⟨false,34419789342⟩⟩, ⟨⟨true,3689543161⟩,⟨true,3682925387⟩⟩,
        ⟨⟨false,396822870⟩,⟨false,397737429⟩⟩, ⟨⟨true,43108641⟩,⟨true,42987375⟩⟩,
        ⟨⟨false,4680588⟩,⟨false,4696306⟩⟩, ⟨⟨true,514122⟩,⟨true,512070⟩⟩,
        ⟨⟨false,56245⟩,⟨false,56569⟩⟩, ⟨⟨true,6289⟩,⟨true,6162⟩⟩,
        ⟨⟨false,640⟩,⟨false,739⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3066072072958⟩,⟨false,3067026612419⟩⟩,
        ⟨⟨true,324853494221⟩,⟨true,324594444378⟩⟩,
        ⟨⟨false,34574405811⟩,⟨false,34619066225⟩⟩, ⟨⟨true,3711142427⟩,⟨true,3704502631⟩⟩,
        ⟨⟨false,399172340⟩,⟨false,400090532⟩⟩, ⟨⟨true,43366242⟩,⟨true,43244430⟩⟩,
        ⟨⟨false,4708848⟩,⟨false,4724628⟩⟩, ⟨⟨true,517249⟩,⟨true,515185⟩⟩,
        ⟨⟨false,56592⟩,⟨false,56917⟩⟩, ⟨⟨true,6328⟩,⟨true,6202⟩⟩,
        ⟨⟨false,641⟩,⟨false,748⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4005028399333⟩,⟨false,4006219101212⟩⟩, [
        ⟨⟨false,3984542506490⟩,⟨false,3985744893874⟩⟩,
        ⟨⟨true,400643246453⟩,⟨true,400316344707⟩⟩,
        ⟨⟨false,40822190530⟩,⟨false,40876496773⟩⟩, ⟨⟨true,4227874410⟩,⟨true,4220092478⟩⟩,
        ⟨⟨false,441691296⟩,⟨false,442733368⟩⟩, ⟨⟨true,46878832⟩,⟨true,46744251⟩⟩,
        ⟨⟨false,4995891⟩,⟨false,5012980⟩⟩, ⟨⟨true,540797⟩,⟨true,538581⟩⟩,
        ⟨⟨false,58459⟩,⟨false,58840⟩⟩, ⟨⟨true,6502⟩,⟨true,6325⟩⟩,
        ⟨⟨false,631⟩,⟨false,779⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4005028399333⟩,⟨false,4006219101212⟩⟩,
        ⟨⟨true,402761064207⟩,⟨true,402434234308⟩⟩,
        ⟨⟨false,41043867803⟩,⟨false,41098285139⟩⟩, ⟨⟨true,4251359913⟩,⟨true,4243553668⟩⟩,
        ⟨⟨false,444198885⟩,⟨false,445244899⟩⟩, ⟨⟨true,47149767⟩,⟨true,47014610⟩⟩,
        ⟨⟨false,5025273⟩,⟨false,5042426⟩⟩, ⟨⟨true,544018⟩,⟨true,541791⟩⟩,
        ⟨⟨false,58813⟩,⟨false,59198⟩⟩, ⟨⟨true,6543⟩,⟨true,6366⟩⟩,
        ⟨⟨false,632⟩,⟨false,789⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4680238997651⟩,⟨false,4681573972230⟩⟩, [
        ⟨⟨false,4658174241992⟩,⟨false,4659522585404⟩⟩,
        ⟨⟨true,446661452520⟩,⟨true,446290006617⟩⟩,
        ⟨⟨false,43971735863⟩,⟨false,44031544728⟩⟩, ⟨⟨true,4445001850⟩,⟨true,4436667301⟩⟩,
        ⟨⟨false,456638216⟩,⟨false,457730879⟩⟩, ⟨⟨true,47918471⟩,⟨true,47779466⟩⟩,
        ⟨⟨false,5067821⟩,⟨false,5085313⟩⟩, ⟨⟨true,545867⟩,⟨true,543573⟩⟩,
        ⟨⟨false,58786⟩,⟨false,59216⟩⟩, ⟨⟨true,6551⟩,⟨true,6325⟩⟩,
        ⟨⟨false,615⟩,⟨false,811⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4680238997651⟩,⟨false,4681573972230⟩⟩,
        ⟨⟨true,448887811594⟩,⟨true,448516465465⟩⟩,
        ⟨⟨false,44200906091⟩,⟨false,44260830381⟩⟩, ⟨⟨true,4469007071⟩,⟨true,4460647458⟩⟩,
        ⟨⟨false,459181876⟩,⟨false,460278560⟩⟩, ⟨⟨true,48191929⟩,⟨true,48052340⟩⟩,
        ⟨⟨false,5097380⟩,⟨false,5114936⟩⟩, ⟨⟨true,549097⟩,⟨true,546799⟩⟩,
        ⟨⟨false,59140⟩,⟨false,59576⟩⟩, ⟨⟨true,6592⟩,⟨true,6367⟩⟩,
        ⟨⟨false,616⟩,⟨false,821⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5161777407558⟩,⟨false,5163197071334⟩⟩, [
        ⟨⟨false,5139017741109⟩,⟨false,5140451771057⟩⟩,
        ⟨⟨true,472429019512⟩,⟨true,472028295550⟩⟩,
        ⟨⟨false,45358052739⟩,⟨false,45420823925⟩⟩, ⟨⟨true,4520364064⟩,⟨true,4511790868⟩⟩,
        ⟨⟨false,460732969⟩,⟨false,461843090⟩⟩, ⟨⟨true,48144141⟩,⟨true,48003900⟩⟩,
        ⟨⟨false,5080175⟩,⟨false,5097781⟩⟩, ⟨⟨true,546581⟩,⟨true,544235⟩⟩,
        ⟨⟨false,58800⟩,⟨false,59278⟩⟩, ⟨⟨true,6583⟩,⟨true,6309⟩⟩,
        ⟨⟨false,599⟩,⟨false,843⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5161777407558⟩,⟨false,5163197071334⟩⟩,
        ⟨⟨true,474693020905⟩,⟨true,474292411192⟩⟩,
        ⟨⟨false,45589275536⟩,⟨false,45652163591⟩⟩, ⟨⟨true,4544482001⟩,⟨true,4535883537⟩⟩,
        ⟨⟨false,463282832⟩,⟨false,464396988⟩⟩, ⟨⟨true,48417943⟩,⟨true,48277116⟩⟩,
        ⟨⟨false,5109750⟩,⟨false,5127422⟩⟩, ⟨⟨true,549813⟩,⟨true,547462⟩⟩,
        ⟨⟨false,59154⟩,⟨false,59638⟩⟩, ⟨⟨true,6624⟩,⟨true,6351⟩⟩,
        ⟨⟨false,600⟩,⟨false,853⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5502358428736⟩,⟨false,5503825133677⟩⟩, [
        ⟨⟨false,5479339587882⟩,⟨false,5480821187796⟩⟩,
        ⟨⟨true,485632062586⟩,⟨true,485212017517⟩⟩,
        ⟨⟨false,45874927856⟩,⟨false,45939176884⟩⟩, ⟨⟨true,4540949140⟩,⟨true,4532287362⟩⟩,
        ⟨⟨false,461554479⟩,⟨false,462669438⟩⟩, ⟨⟨true,48177661⟩,⟨true,48037141⟩⟩,
        ⟨⟨false,5081511⟩,⟨false,5099175⟩⟩, ⟨⟨true,546660⟩,⟨true,544266⟩⟩,
        ⟨⟨false,58784⟩,⟨false,59310⟩⟩, ⟨⟨true,6615⟩,⟨true,6293⟩⟩,
        ⟨⟨false,583⟩,⟨false,875⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5502358428736⟩,⟨false,5503825133677⟩⟩,
        ⟨⟨true,487906335732⟩,⟨true,487486410504⟩⟩,
        ⟨⟨false,46106562576⟩,⟨false,46170928894⟩⟩, ⟨⟨true,4565083800⟩,⟨true,4556396704⟩⟩,
        ⟨⟨false,464105021⟩,⟨false,465224022⟩⟩, ⟨⟨true,48451491⟩,⟨true,48310384⟩⟩,
        ⟨⟨false,5111086⟩,⟨false,5128816⟩⟩, ⟨⟨true,549892⟩,⟨true,547493⟩⟩,
        ⟨⟨false,59138⟩,⟨false,59670⟩⟩, ⟨⟨true,6656⟩,⟨true,6335⟩⟩,
        ⟨⟨false,584⟩,⟨false,885⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5741253822852⟩,⟨false,5742744516503⟩⟩, [
        ⟨⟨false,5718164407805⟩,⟨false,5719670226271⟩⟩,
        ⟨⟨true,491348699840⟩,⟨true,490915809970⟩⟩,
        ⟨⟨false,46015504864⟩,⟨false,46080390488⟩⟩, ⟨⟨true,4544536825⟩,⟨true,4535850327⟩⟩,
        ⟨⟨false,461646980⟩,⟨false,462762845⟩⟩, ⟨⟨true,48180164⟩,⟨true,48039574⟩⟩,
        ⟨⟨false,5081553⟩,⟨false,5099266⟩⟩, ⟨⟨true,546692⟩,⟨true,544250⟩⟩,
        ⟨⟨false,58768⟩,⟨false,59342⟩⟩, ⟨⟨true,6647⟩,⟨true,6277⟩⟩,
        ⟨⟨false,567⟩,⟨false,907⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5741253822852⟩,⟨false,5742744516503⟩⟩,
        ⟨⟨true,493624760326⟩,⟨true,493191991551⟩⟩,
        ⟨⟨false,46247186026⟩,⟨false,46312189025⟩⟩, ⟨⟨true,4568672724⟩,⟨true,4559960898⟩⟩,
        ⟨⟨false,464197555⟩,⟨false,465317465⟩⟩, ⟨⟨true,48453995⟩,⟨true,48312817⟩⟩,
        ⟨⟨false,5111128⟩,⟨false,5128907⟩⟩, ⟨⟨true,549924⟩,⟨true,547477⟩⟩,
        ⟨⟨false,59122⟩,⟨false,59702⟩⟩, ⟨⟨true,6688⟩,⟨true,6319⟩⟩,
        ⟨⟨false,568⟩,⟨false,917⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5907439248450⟩,⟨false,5908940371347⟩⟩, [
        ⟨⟨false,5884341563742⟩,⟨false,5885857865392⟩⟩,
        ⟨⟨true,492846135341⟩,⟨true,492404616631⟩⟩,
        ⟨⟨false,46031899839⟩,⟨false,46096965019⟩⟩, ⟨⟨true,4544740036⟩,⟨true,4536050238⟩⟩,
        ⟨⟨false,461649546⟩,⟨false,462765505⟩⟩, ⟨⟨true,48180227⟩,⟨true,48039588⟩⟩,
        ⟨⟨false,5081537⟩,⟨false,5099298⟩⟩, ⟨⟨true,546724⟩,⟨true,544234⟩⟩,
        ⟨⟨false,58752⟩,⟨false,59374⟩⟩, ⟨⟨true,6679⟩,⟨true,6261⟩⟩,
        ⟨⟨false,551⟩,⟨false,939⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5907439248450⟩,⟨false,5908940371347⟩⟩,
        ⟨⟨true,495122296615⟩,⟨true,494680898990⟩⟩,
        ⟨⟨false,46263582302⟩,⟨false,46328764867⟩⟩, ⟨⟨true,4568875951⟩,⟨true,4560160828⟩⟩,
        ⟨⟨false,464200121⟩,⟨false,465320126⟩⟩, ⟨⟨true,48454058⟩,⟨true,48312831⟩⟩,
        ⟨⟨false,5111112⟩,⟨false,5128939⟩⟩, ⟨⟨true,549956⟩,⟨true,547461⟩⟩,
        ⟨⟨false,59106⟩,⟨false,59734⟩⟩, ⟨⟨true,6720⟩,⟨true,6303⟩⟩,
        ⟨⟨false,552⟩,⟨false,949⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6022087602959⟩,⟨false,6023595878859⟩⟩, [
        ⟨⟨false,5998986768967⟩,⟨false,6000510251272⟩⟩,
        ⟨⟨true,492160544051⟩,⟨true,491713142581⟩⟩,
        ⟨⟨false,46038130774⟩,⟨false,46103275597⟩⟩, ⟨⟨true,4544676110⟩,⟨true,4535985096⟩⟩,
        ⟨⟨false,461650232⟩,⟨false,462766249⟩⟩, ⟨⟨true,48180240⟩,⟨true,48039553⟩⟩,
        ⟨⟨false,5081521⟩,⟨false,5099330⟩⟩, ⟨⟨true,546741⟩,⟨true,544203⟩⟩,
        ⟨⟨false,58736⟩,⟨false,59406⟩⟩, ⟨⟨true,6696⟩,⟨true,6230⟩⟩,
        ⟨⟨false,535⟩,⟨false,971⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6022087602959⟩,⟨false,6023595878859⟩⟩,
        ⟨⟨true,494436672922⟩,⟨true,493989392814⟩⟩,
        ⟨⟨false,46269813592⟩,⟨false,46335075803⟩⟩, ⟨⟨true,4568812021⟩,⟨true,4560095683⟩⟩,
        ⟨⟨false,464200808⟩,⟨false,465320870⟩⟩, ⟨⟨true,48454071⟩,⟨true,48312796⟩⟩,
        ⟨⟨false,5111096⟩,⟨false,5128971⟩⟩, ⟨⟨true,549973⟩,⟨true,547430⟩⟩,
        ⟨⟨false,59090⟩,⟨false,59766⟩⟩, ⟨⟨true,6737⟩,⟨true,6272⟩⟩,
        ⟨⟨false,536⟩,⟨false,981⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6100526477620⟩,⟨false,6102042940614⟩⟩, [
        ⟨⟨false,6077407470332⟩,⟨false,6078939217498⟩⟩,
        ⟨⟨true,490510779542⟩,⟨true,490059302191⟩⟩,
        ⟨⟨false,46074313361⟩,⟨false,46139620925⟩⟩, ⟨⟨true,4543852235⟩,⟨true,4535155520⟩⟩,
        ⟨⟨false,461669607⟩,⟨false,462785831⟩⟩, ⟨⟨true,48179795⟩,⟨true,48039055⟩⟩,
        ⟨⟨false,5081511⟩,⟨false,5099368⟩⟩, ⟨⟨true,546757⟩,⟨true,544171⟩⟩,
        ⟨⟨false,58720⟩,⟨false,59438⟩⟩, ⟨⟨true,6712⟩,⟨true,6198⟩⟩,
        ⟨⟨false,519⟩,⟨false,1003⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6100526477620⟩,⟨false,6102042940614⟩⟩,
        ⟨⟨true,492786494471⟩,⟨true,492335139523⟩⟩,
        ⟨⟨false,46306005918⟩,⟨false,46371430868⟩⟩, ⟨⟨true,4567987911⟩,⟨true,4559265871⟩⟩,
        ⟨⟨false,464220189⟩,⟨false,465340459⟩⟩, ⟨⟨true,48453626⟩,⟨true,48312298⟩⟩,
        ⟨⟨false,5111086⟩,⟨false,5129009⟩⟩, ⟨⟨true,549989⟩,⟨true,547398⟩⟩,
        ⟨⟨false,59074⟩,⟨false,59798⟩⟩, ⟨⟨true,6753⟩,⟨true,6240⟩⟩,
        ⟨⟨false,520⟩,⟨false,1013⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6153748656092⟩,⟨false,6155272925210⟩⟩, [
        ⟨⟨false,6130594265460⟩,⟨false,6132133909415⟩⟩,
        ⟨⟨true,488587529402⟩,⟨true,488133190363⟩⟩,
        ⟨⟨false,46144866675⟩,⟨false,46210370056⟩⟩, ⟨⟨true,4541227577⟩,⟨true,4532520171⟩⟩,
        ⟨⟨false,461768537⟩,⟨false,462885348⟩⟩, ⟨⟨true,48176036⟩,⟨true,48035227⟩⟩,
        ⟨⟨false,5081632⟩,⟨false,5099538⟩⟩, ⟨⟨true,546773⟩,⟨true,544139⟩⟩,
        ⟨⟨false,58704⟩,⟨false,59470⟩⟩, ⟨⟨true,6728⟩,⟨true,6166⟩⟩,
        ⟨⟨false,503⟩,⟨false,1035⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6153748656092⟩,⟨false,6155272925210⟩⟩,
        ⟨⟨true,490861928026⟩,⟨true,490407713055⟩⟩,
        ⟨⟨false,46376608869⟩,⟨false,46442229621⟩⟩, ⟨⟨true,4565361358⟩,⟨true,4556628623⟩⟩,
        ⟨⟨false,464319191⟩,⟨false,465440052⟩⟩, ⟨⟨true,48449867⟩,⟨true,48308469⟩⟩,
        ⟨⟨false,5111207⟩,⟨false,5129179⟩⟩, ⟨⟨true,550005⟩,⟨true,547366⟩⟩,
        ⟨⟨false,59058⟩,⟨false,59830⟩⟩, ⟨⟨true,6769⟩,⟨true,6208⟩⟩,
        ⟨⟨false,504⟩,⟨false,1045⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6189562563206⟩,⟨false,6191093611046⟩⟩, [
        ⟨⟨false,6166360557408⟩,⟨false,6167907063988⟩⟩,
        ⟨⟨true,486750992910⟩,⟨true,486294621624⟩⟩,
        ⟨⟨false,46239850585⟩,⟨false,46305548940⟩⟩, ⟨⟨true,4536279757⟩,⟨true,4527557783⟩⟩,
        ⟨⟨false,462028068⟩,⟨false,463145915⟩⟩, ⟨⟨true,48162350⟩,⟨true,48021431⟩⟩,
        ⟨⟨false,5082337⟩,⟨false,5100294⟩⟩, ⟨⟨true,546758⟩,⟨true,544076⟩⟩,
        ⟨⟨false,58688⟩,⟨false,59502⟩⟩, ⟨⟨true,6744⟩,⟨true,6134⟩⟩,
        ⟨⟨false,487⟩,⟨false,1067⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6189562563206⟩,⟨false,6191093611046⟩⟩,
        ⟨⟨true,489022911301⟩,⟨true,488566666012⟩⟩,
        ⟨⟨false,46471722891⟩,⟨false,46537538625⟩⟩, ⟨⟨true,4560406662⟩,⟨true,4551659356⟩⟩,
        ⟨⟨false,464579088⟩,⟨false,465700986⟩⟩, ⟨⟨true,48436164⟩,⟨true,48294650⟩⟩,
        ⟨⟨false,5111914⟩,⟨false,5129937⟩⟩, ⟨⟨true,549990⟩,⟨true,547303⟩⟩,
        ⟨⟨false,59042⟩,⟨false,59862⟩⟩, ⟨⟨true,6785⟩,⟨true,6176⟩⟩,
        ⟨⟨false,488⟩,⟨false,1077⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6213463147667⟩,⟨false,6214999745056⟩⟩, [
        ⟨⟨false,6190207886384⟩,⟨false,6191760011280⟩⟩,
        ⟨⟨true,485162748413⟩,⟨true,484704921502⟩⟩,
        ⟨⟨false,46346083853⟩,⟨false,46411958819⟩⟩, ⟨⟨true,4529143277⟩,⟨true,4520404354⟩⟩,
        ⟨⟨false,462509519⟩,⟨false,463628879⟩⟩, ⟨⟨true,48129755⟩,⟨true,47988662⟩⟩,
        ⟨⟨false,5084533⟩,⟨false,5102547⟩⟩, ⟨⟨true,546631⟩,⟨true,543900⟩⟩,
        ⟨⟨false,58674⟩,⟨false,59536⟩⟩, ⟨⟨true,6760⟩,⟨true,6102⟩⟩,
        ⟨⟨false,471⟩,⟨false,1099⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6213463147667⟩,⟨false,6214999745056⟩⟩,
        ⟨⟨true,487431089330⟩,⟨true,486973390239⟩⟩,
        ⟨⟨false,46578197522⟩,⟨false,46644189905⟩⟩, ⟨⟨true,4553253828⟩,⟨true,4544489558⟩⟩,
        ⟨⟨false,465061651⟩,⟨false,466185061⟩⟩, ⟨⟨true,48403492⟩,⟨true,48261808⟩⟩,
        ⟨⟨false,5114115⟩,⟨false,5132195⟩⟩, ⟨⟨true,549863⟩,⟨true,547127⟩⟩,
        ⟨⟨false,59028⟩,⟨false,59896⟩⟩, ⟨⟨true,6801⟩,⟨true,6144⟩⟩,
        ⟨⟨false,472⟩,⟨false,1109⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6229281567628⟩,⟨false,6230822521733⟩⟩, [
        ⟨⟨false,6205973106844⟩,⟨false,6207529640261⟩⟩,
        ⟨⟨true,483871323677⟩,⟨true,483412439437⟩⟩,
        ⟨⟨false,46452174373⟩,⟨false,46518200732⟩⟩, ⟨⟨true,4520402712⟩,⟨true,4511646118⟩⟩,
        ⟨⟨false,463231702⟩,⟨false,464352957⟩⟩, ⟨⟨true,48069936⟩,⟨true,47928608⟩⟩,
        ⟨⟨false,5089483⟩,⟨false,5107561⟩⟩, ⟨⟨true,546240⟩,⟨true,543459⟩⟩,
        ⟨⟨false,58685⟩,⟨false,59595⟩⟩, ⟨⟨true,6776⟩,⟨true,6070⟩⟩,
        ⟨⟨false,455⟩,⟨false,1131⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6229281567628⟩,⟨false,6230822521733⟩⟩,
        ⟨⟨true,486135281559⟩,⟨true,485676526814⟩⟩,
        ⟨⟨false,46684650188⟩,⟨false,46750794046⟩⟩, ⟨⟨true,4544483253⟩,⟨true,4535701292⟩⟩,
        ⟨⟨false,465786329⟩,⟨false,466911640⟩⟩, ⟨⟨true,48343465⟩,⟨true,48201544⟩⟩,
        ⟨⟨false,5119081⟩,⟨false,5137227⟩⟩, ⟨⟨true,549470⟩,⟨true,546686⟩⟩,
        ⟨⟨false,59039⟩,⟨false,59955⟩⟩, ⟨⟨true,6817⟩,⟨true,6112⟩⟩,
        ⟨⟨false,456⟩,⟨false,1141⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6239664390429⟩,⟨false,6241208656229⟩⟩, [
        ⟨⟨false,6216306753280⟩,⟨false,6217866634816⟩⟩,
        ⟨⟨true,482865925002⟩,⟨true,482406258672⟩⟩,
        ⟨⟨false,46550193120⟩,⟨false,46616344617⟩⟩, ⟨⟨true,4510826931⟩,⟨true,4502053237⟩⟩,
        ⟨⟨false,464169120⟩,⟨false,465292527⟩⟩, ⟨⟨true,47978000⟩,⟨true,47836373⟩⟩,
        ⟨⟨false,5098499⟩,⟨false,5116651⟩⟩, ⟨⟨true,545371⟩,⟨true,542541⟩⟩,
        ⟨⟨false,58748⟩,⟨false,59707⟩⟩, ⟨⟨true,6792⟩,⟨true,6038⟩⟩,
        ⟨⟨false,439⟩,⟨false,1163⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6239664390429⟩,⟨false,6241208656229⟩⟩,
        ⟨⟨true,485125078572⟩,⟨true,484665542972⟩⟩,
        ⟨⟨false,46783139252⟩,⟨false,46849408378⟩⟩, ⟨⟨true,4534861336⟩,⟨true,4526062239⟩⟩,
        ⟨⟨false,466728282⟩,⟨false,467855751⟩⟩, ⟨⟨true,48251083⟩,⟨true,48108859⟩⟩,
        ⟨⟨false,5128140⟩,⟨false,5146362⟩⟩, ⟨⟨true,548599⟩,⟨true,545763⟩⟩,
        ⟨⟨false,59103⟩,⟨false,60068⟩⟩, ⟨⟨true,6833⟩,⟨true,6080⟩⟩,
        ⟨⟨false,440⟩,⟨false,1173⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6246423127359⟩,⟨false,6247969845288⟩⟩, [
        ⟨⟨false,6223022575275⟩,⟨false,6224584932876⟩⟩,
        ⟨⟨true,482108829072⟩,⟨true,481648586727⟩⟩,
        ⟨⟨false,46635674189⟩,⟨false,46701926325⟩⟩, ⟨⟨true,4501160729⟩,⟨true,4492371334⟩⟩,
        ⟨⟨false,465263860⟩,⟨false,466389558⟩⟩, ⟨⟨true,47853842⟩,⟨true,47711862⟩⟩,
        ⟨⟨false,5112584⟩,⟨false,5130823⟩⟩, ⟨⟨true,543792⟩,⟨true,540906⟩⟩,
        ⟨⟨false,58909⟩,⟨false,59916⟩⟩, ⟨⟨true,6795⟩,⟨true,5993⟩⟩,
        ⟨⟨false,423⟩,⟨false,1195⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6246423127359⟩,⟨false,6247969845288⟩⟩,
        ⟨⟨true,484363129694⟩,⟨true,483903018775⟩⟩,
        ⟨⟨false,46869169942⟩,⟨false,46935539889⟩⟩, ⟨⟨true,4525132788⟩,⟨true,4516317944⟩⟩,
        ⟨⟨false,467830104⟩,⟨false,468959873⟩⟩, ⟨⟨true,48126116⟩,⟨true,47983541⟩⟩,
        ⟨⟨false,5142318⟩,⟨false,5160627⟩⟩, ⟨⟨true,547006⟩,⟨true,544118⟩⟩,
        ⟨⟨false,59264⟩,⟨false,60278⟩⟩, ⟨⟨true,6836⟩,⟨true,6035⟩⟩,
        ⟨⟨false,424⟩,⟨false,1205⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5649949578092⟩,⟨false,5656772899583⟩⟩, [
        ⟨⟨false,5614034264937⟩,⟨false,5620864384594⟩⟩,
        ⟨⟨true,634380015063⟩,⟨true,633111857825⟩⟩,
        ⟨⟨false,71493966776⟩,⟨false,71694152831⟩⟩, ⟨⟨true,8113346539⟩,⟨true,8084181172⟩⟩,
        ⟨⟨false,915321522⟩,⟨false,919372908⟩⟩, ⟨⟨true,104316106⟩,⟨true,103770700⟩⟩,
        ⟨⟨false,11779599⟩,⟨false,11851446⟩⟩, ⟨⟨true,1348179⟩,⟨true,1338838⟩⟩,
        ⟨⟨false,152344⟩,⟨false,153569⟩⟩, ⟨⟨true,17531⟩,⟨true,17341⟩⟩,
        ⟨⟨false,1954⟩,⟨false,2025⟩⟩, ⟨⟨true,255⟩,⟨true,199⟩⟩], [
        ⟨⟨false,5649949578092⟩,⟨false,5656772899583⟩⟩,
        ⟨⟨true,638443676934⟩,⟨true,637173015257⟩⟩,
        ⟨⟨false,71953790113⟩,⟨false,72154635159⟩⟩, ⟨⟨true,8165595322⟩,⟨true,8136312131⟩⟩,
        ⟨⟨false,921239255⟩,⟨false,925308979⟩⟩, ⟨⟨true,104991371⟩,⟨true,104443308⟩⟩,
        ⟨⟨false,11856141⟩,⟨false,11928356⟩⟩, ⟨⟨true,1356946⟩,⟨true,1347558⟩⟩,
        ⟨⟨false,153337⟩,⟨false,154571⟩⟩, ⟨⟨true,17642⟩,⟨true,17452⟩⟩,
        ⟨⟨false,1968⟩,⟨false,2040⟩⟩, ⟨⟨true,257⟩,⟨true,201⟩⟩, ⟨⟨false,0⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9199734799479⟩,⟨false,9210318068233⟩⟩, [
        ⟨⟨false,9146658089184⟩,⟨false,9157255904527⟩⟩,
        ⟨⟨true,982240227141⟩,⟨true,980303537377⟩⟩,
        ⟨⟨false,105677604578⟩,⟨false,105973444254⟩⟩,
        ⟨⟨true,11497359234⟩,⟨true,11455770324⟩⟩, ⟨⟨false,1248446567⟩,⟨false,1254025472⟩⟩,
        ⟨⟨true,137467830⟩,⟨true,136741052⟩⟩, ⟨⟨false,15048246⟩,⟨false,15141144⟩⟩,
        ⟨⟨true,1675176⟩,⟨true,1663409⟩⟩, ⟨⟨false,184609⟩,⟨false,186140⟩⟩,
        ⟨⟨true,20802⟩,⟨true,20532⟩⟩, ⟨⟨false,2249⟩,⟨false,2372⟩⟩, ⟨⟨true,314⟩,⟨true,204⟩⟩], [
        ⟨⟨false,9199734799479⟩,⟨false,9210318068233⟩⟩,
        ⟨⟨true,987997293342⟩,⟨true,986057365290⟩⟩,
        ⟨⟨false,106304671139⟩,⟨false,106601392602⟩⟩,
        ⟨⟨true,11566197857⟩,⟨true,11524453968⟩⟩, ⟨⟨false,1256005341⟩,⟨false,1261607783⟩⟩,
        ⟨⟨true,138306726⟩,⟨true,137576621⟩⟩, ⟨⟨false,15140999⟩,⟨false,15234345⟩⟩,
        ⟨⟨true,1685569⟩,⟨true,1673743⟩⟩, ⟨⟨false,185764⟩,⟨false,187302⟩⟩,
        ⟨⟨true,20927⟩,⟨true,20659⟩⟩, ⟨⟨false,2263⟩,⟨false,2392⟩⟩, ⟨⟨true,316⟩,⟨true,206⟩⟩,
        ⟨⟨true,16⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11410031338210⟩,⟨false,11422627756612⟩⟩, [
        ⟨⟨false,11349191832060⟩,⟨false,11361808666976⟩⟩,
        ⟨⟨true,1166946043657⟩,⟨true,1164663523062⟩⟩,
        ⟨⟨false,121147735016⟩,⟨false,121487716603⟩⟩,
        ⟨⟨true,12803698042⟩,⟨true,12757099680⟩⟩, ⟨⟨false,1358176814⟩,⟨false,1364289522⟩⟩,
        ⟨⟨true,146797022⟩,⟨true,146015504⟩⟩, ⟨⟨false,15833920⟩,⟨false,15932313⟩⟩,
        ⟨⟨true,1742437⟩,⟨true,1730101⟩⟩, ⟨⟨false,190264⟩,⟨false,191887⟩⟩,
        ⟨⟨true,21315⟩,⟨true,20992⟩⟩, ⟨⟨false,2264⟩,⟨false,2440⟩⟩, ⟨⟨true,346⟩,⟨true,188⟩⟩], [
        ⟨⟨false,11410031338210⟩,⟨false,11422627756612⟩⟩,
        ⟨⟨true,1173356268132⟩,⟨true,1171070352986⟩⟩,
        ⟨⟨false,121829864202⟩,⟨false,122170796561⟩⟩,
        ⟨⟨true,12877201257⟩,⟨true,12830437287⟩⟩, ⟨⟨false,1366129853⟩,⟨false,1372267412⟩⟩,
        ⟨⟨true,147669540⟩,⟨true,146884548⟩⟩, ⟨⟨false,15929520⟩,⟨false,16028373⟩⟩,
        ⟨⟨true,1753074⟩,⟨true,1740678⟩⟩, ⟨⟨false,191439⟩,⟨false,193072⟩⟩,
        ⟨⟨true,21441⟩,⟨true,21120⟩⟩, ⟨⟨false,2278⟩,⟨false,2460⟩⟩, ⟨⟨true,348⟩,⟨true,190⟩⟩,
        ⟨⟨true,32⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12773954707652⟩,⟨false,12787591092488⟩⟩, [
        ⟨⟨false,12709849710803⟩,⟨false,12723510219838⟩⟩,
        ⟨⟨true,1261061072880⟩,⟨true,1258602460504⟩⟩,
        ⟨⟨false,127657296040⟩,⟨false,128016858434⟩⟩,
        ⟨⟨true,13258307762⟩,⟨true,13209822522⟩⟩, ⟨⟨false,1389773907⟩,⟨false,1396055828⟩⟩,
        ⟨⟨true,149024418⟩,⟨true,148228332⟩⟩, ⟨⟨false,15989391⟩,⟨false,16089032⟩⟩,
        ⟨⟨true,1753514⟩,⟨true,1741044⟩⟩, ⟨⟨false,191013⟩,⟨false,192693⟩⟩,
        ⟨⟨true,21396⟩,⟨true,21022⟩⟩, ⟨⟨false,2248⟩,⟨false,2472⟩⟩, ⟨⟨true,378⟩,⟨true,172⟩⟩], [
        ⟨⟨false,12773954707652⟩,⟨false,12787591092488⟩⟩,
        ⟨⟨true,1267698410763⟩,⟨true,1265236397981⟩⟩,
        ⟨⟨false,128355275951⟩,⟨false,128715808333⟩⟩,
        ⟨⟨true,13332923752⟩,⟨true,13284270214⟩⟩, ⟨⟨false,1397804949⟩,⟨false,1404112005⟩⟩,
        ⟨⟨true,149902463⟩,⟨true,149102876⟩⟩, ⟨⟨false,16085379⟩,⟨false,16185482⟩⟩,
        ⟨⟨true,1764180⟩,⟨true,1751647⟩⟩, ⟨⟨false,192191⟩,⟨false,193880⟩⟩,
        ⟨⟨true,21522⟩,⟨true,21150⟩⟩, ⟨⟨false,2262⟩,⟨false,2492⟩⟩, ⟨⟨true,380⟩,⟨true,174⟩⟩,
        ⟨⟨true,48⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13608059001487⟩,⟨false,13622207720663⟩⟩, [
        ⟨⟨false,13542715181535⟩,⟨false,13556890052115⟩⟩,
        ⟨⟨true,1306365107179⟩,⟨true,1303818080905⟩⟩,
        ⟨⟨false,130126920668⟩,⟨false,130494713380⟩⟩,
        ⟨⟨true,13394633275⟩,⟨true,13345503559⟩⟩, ⟨⟨false,1397270352⟩,⟨false,1403598840⟩⟩,
        ⟨⟨true,149444066⟩,⟨true,148644739⟩⟩, ⟨⟨false,16012627⟩,⟨false,16112514⟩⟩,
        ⟨⟨true,1754858⟩,⟨true,1742325⟩⟩, ⟨⟨false,191062⟩,⟨false,192791⟩⟩,
        ⟨⟨true,21428⟩,⟨true,21006⟩⟩, ⟨⟨false,2232⟩,⟨false,2504⟩⟩, ⟨⟨true,410⟩,⟨true,156⟩⟩], [
        ⟨⟨false,13608059001487⟩,⟨false,13622207720663⟩⟩,
        ⟨⟨true,1313070491616⟩,⟨true,1310520079360⟩⟩,
        ⟨⟨false,130828661004⟩,⟨false,131197428397⟩⟩,
        ⟨⟨true,13469458730⟩,⟨true,13420160140⟩⟩, ⟨⟨false,1405313060⟩,⟨false,1411666730⟩⟩,
        ⟨⟨true,150322768⟩,⟨true,149519940⟩⟩, ⟨⟨false,16108651⟩,⟨false,16209001⟩⟩,
        ⟨⟨true,1765525⟩,⟨true,1752930⟩⟩, ⟨⟨false,192240⟩,⟨false,193978⟩⟩,
        ⟨⟨true,21554⟩,⟨true,21134⟩⟩, ⟨⟨false,2246⟩,⟨false,2524⟩⟩, ⟨⟨true,412⟩,⟨true,158⟩⟩,
        ⟨⟨true,64⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14113582911007⟩,⟨false,14127967234438⟩⟩, [
        ⟨⟨false,14047839947993⟩,⟨false,14062251375207⟩⟩,
        ⟨⟨true,1326338130118⟩,⟨true,1323747039369⟩⟩,
        ⟨⟨false,130922327931⟩,⟨false,131293317634⟩⟩,
        ⟨⟨true,13426918228⟩,⟨true,13377599324⟩⟩, ⟨⟨false,1398578777⟩,⟨false,1404917549⟩⟩,
        ⟨⟨true,149498463⟩,⟨true,148698571⟩⟩, ⟨⟨false,16014841⟩,⟨false,16114799⟩⟩,
        ⟨⟨true,1754976⟩,⟨true,1742395⟩⟩, ⟨⟨false,191046⟩,⟨false,192823⟩⟩,
        ⟨⟨true,21460⟩,⟨true,20990⟩⟩, ⟨⟨false,2216⟩,⟨false,2536⟩⟩, ⟨⟨true,442⟩,⟨true,140⟩⟩], [
        ⟨⟨false,14113582911007⟩,⟨false,14127967234438⟩⟩,
        ⟨⟨true,1333059612562⟩,⟨true,1330465143607⟩⟩,
        ⟨⟨false,131624724842⟩,⟨false,131996690199⟩⟩,
        ⟨⟨true,13501770798⟩,⟨true,13452282927⟩⟩, ⟨⟨false,1406622609⟩,⟨false,1412986568⟩⟩,
        ⟨⟨true,150377211⟩,⟨true,149573820⟩⟩, ⟨⟨false,16110867⟩,⟨false,16211289⟩⟩,
        ⟨⟨true,1765643⟩,⟨true,1753000⟩⟩, ⟨⟨false,192224⟩,⟨false,194010⟩⟩,
        ⟨⟨true,21586⟩,⟨true,21118⟩⟩, ⟨⟨false,2230⟩,⟨false,2556⟩⟩, ⟨⟨true,444⟩,⟨true,142⟩⟩,
        ⟨⟨true,80⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14417219428581⟩,⟨false,14431700296640⟩⟩, [
        ⟨⟨false,14351381881751⟩,⟨false,14365890210823⟩⟩,
        ⟨⟨true,1333806882475⟩,⟨true,1331193729410⟩⟩,
        ⟨⟨false,131110567409⟩,⟨false,131482633924⟩⟩,
        ⟨⟨true,13431846329⟩,⟨true,13382485395⟩⟩, ⟨⟨false,1398708521⟩,⟨false,1405048829⟩⟩,
        ⟨⟨true,149502044⟩,⟨true,148702066⟩⟩, ⟨⟨false,16014913⟩,⟨false,16114922⟩⟩,
        ⟨⟨true,1755008⟩,⟨true,1742379⟩⟩, ⟨⟨false,191030⟩,⟨false,192855⟩⟩,
        ⟨⟨true,21492⟩,⟨true,20974⟩⟩, ⟨⟨false,2200⟩,⟨false,2568⟩⟩, ⟨⟨true,474⟩,⟨true,124⟩⟩], [
        ⟨⟨false,14417219428581⟩,⟨false,14431700296640⟩⟩,
        ⟨⟨true,1340530817961⟩,⟨true,1337914288545⟩⟩,
        ⟨⟨false,131813029510⟩,⟨false,132186071830⟩⟩,
        ⟨⟨true,13506700672⟩,⟨true,13457170763⟩⟩, ⟨⟨false,1406752401⟩,⟨false,1413117896⟩⟩,
        ⟨⟨true,150380798⟩,⟨true,149577319⟩⟩, ⟨⟨false,16110939⟩,⟨false,16211412⟩⟩,
        ⟨⟨true,1765675⟩,⟨true,1752984⟩⟩, ⟨⟨false,192208⟩,⟨false,194042⟩⟩,
        ⟨⟨true,21618⟩,⟨true,21102⟩⟩, ⟨⟨false,2214⟩,⟨false,2588⟩⟩, ⟨⟨true,476⟩,⟨true,126⟩⟩,
        ⟨⟨true,96⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14597960668759⟩,⟨false,14612472251606⟩⟩, [
        ⟨⟨false,14532113150914⟩,⟨false,14546652268493⟩⟩,
        ⟨⟨true,1335540012409⟩,⟨true,1332915558224⟩⟩,
        ⟨⟨false,131130313087⟩,⟨false,131502623256⟩⟩,
        ⟨⟨true,13432100021⟩,⟨true,13382734486⟩⟩, ⟨⟨false,1398711823⟩,⟨false,1405052250⟩⟩,
        ⟨⟨true,149502118⟩,⟨true,148702092⟩⟩, ⟨⟨false,16014897⟩,⟨false,16114954⟩⟩,
        ⟨⟨true,1755040⟩,⟨true,1742363⟩⟩, ⟨⟨false,191014⟩,⟨false,192887⟩⟩,
        ⟨⟨true,21524⟩,⟨true,20958⟩⟩, ⟨⟨false,2184⟩,⟨false,2600⟩⟩, ⟨⟨true,506⟩,⟨true,108⟩⟩], [
        ⟨⟨false,14597960668759⟩,⟨false,14612472251606⟩⟩,
        ⟨⟨true,1342264073585⟩,⟨true,1339636243066⟩⟩,
        ⟨⟨false,131832776859⟩,⟨false,132206062847⟩⟩,
        ⟨⟨true,13506954388⟩,⟨true,13457419878⟩⟩, ⟨⟨false,1406755703⟩,⟨false,1413121317⟩⟩,
        ⟨⟨true,150380872⟩,⟨true,149577345⟩⟩, ⟨⟨false,16110923⟩,⟨false,16211444⟩⟩,
        ⟨⟨true,1765707⟩,⟨true,1752968⟩⟩, ⟨⟨false,192192⟩,⟨false,194074⟩⟩,
        ⟨⟨true,21650⟩,⟨true,21086⟩⟩, ⟨⟨false,2198⟩,⟨false,2620⟩⟩, ⟨⟨true,508⟩,⟨true,110⟩⟩,
        ⟨⟨true,112⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14704576422009⟩,⟨false,14719105122882⟩⟩, [
        ⟨⟨false,14638726255846⟩,⟨false,14653282520530⟩⟩,
        ⟨⟨true,1334953148738⟩,⟨true,1332322236522⟩⟩,
        ⟨⟨false,131135540722⟩,⟨false,131507930494⟩⟩,
        ⟨⟨true,13432047671⟩,⟨true,13382680972⟩⟩, ⟨⟨false,1398712369⟩,⟨false,1405052855⟩⟩,
        ⟨⟨true,149502131⟩,⟨true,148702057⟩⟩, ⟨⟨false,16014881⟩,⟨false,16114986⟩⟩,
        ⟨⟨true,1755057⟩,⟨true,1742332⟩⟩, ⟨⟨false,190998⟩,⟨false,192919⟩⟩,
        ⟨⟨true,21541⟩,⟨true,20927⟩⟩, ⟨⟨false,2168⟩,⟨false,2632⟩⟩, ⟨⟨true,523⟩,⟨true,77⟩⟩], [
        ⟨⟨false,14704576422009⟩,⟨false,14719105122882⟩⟩,
        ⟨⟨true,1341677183324⟩,⟨true,1339042895022⟩⟩,
        ⟨⟨false,131838004780⟩,⟨false,132211370370⟩⟩,
        ⟨⟨true,13506902036⟩,⟨true,13457366360⟩⟩, ⟨⟨false,1406756249⟩,⟨false,1413121922⟩⟩,
        ⟨⟨true,150380885⟩,⟨true,149577310⟩⟩, ⟨⟨false,16110907⟩,⟨false,16211476⟩⟩,
        ⟨⟨true,1765724⟩,⟨true,1752937⟩⟩, ⟨⟨false,192176⟩,⟨false,194106⟩⟩,
        ⟨⟨true,21667⟩,⟨true,21055⟩⟩, ⟨⟨false,2182⟩,⟨false,2652⟩⟩, ⟨⟨true,525⟩,⟨true,79⟩⟩,
        ⟨⟨true,128⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14766898220579⟩,⟨false,14781446816948⟩⟩, [
        ⟨⟨false,14701034059790⟩,⟨false,14715610294649⟩⟩,
        ⟨⟨true,1333664647775⟩,⟨true,1331029518830⟩⟩,
        ⟨⟨false,131163370007⟩,⟨false,131535923070⟩⟩,
        ⟨⟨true,13431422401⟩,⟨true,13382050265⟩⟩, ⟨⟨false,1398726899⟩,⟨false,1405067585⟩⟩,
        ⟨⟨true,149501807⟩,⟨true,148701680⟩⟩, ⟨⟨false,16014868⟩,⟨false,16115021⟩⟩,
        ⟨⟨true,1755073⟩,⟨true,1742300⟩⟩, ⟨⟨false,190982⟩,⟨false,192951⟩⟩,
        ⟨⟨true,21557⟩,⟨true,20895⟩⟩, ⟨⟨false,2152⟩,⟨false,2664⟩⟩, ⟨⟨true,539⟩,⟨true,45⟩⟩], [
        ⟨⟨false,14766898220579⟩,⟨false,14781446816948⟩⟩,
        ⟨⟨true,1340388367887⟩,⟨true,1337749863731⟩⟩,
        ⟨⟨false,131865841384⟩,⟨false,132239370261⟩⟩,
        ⟨⟨true,13506276592⟩,⟨true,13456735477⟩⟩, ⟨⟨false,1406770782⟩,⟨false,1413136656⟩⟩,
        ⟨⟨true,150380560⟩,⟨true,149576933⟩⟩, ⟨⟨false,16110894⟩,⟨false,16211511⟩⟩,
        ⟨⟨true,1765740⟩,⟨true,1752905⟩⟩, ⟨⟨false,192160⟩,⟨false,194138⟩⟩,
        ⟨⟨true,21683⟩,⟨true,21023⟩⟩, ⟨⟨false,2166⟩,⟨false,2684⟩⟩, ⟨⟨true,541⟩,⟨true,47⟩⟩,
        ⟨⟨true,144⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14803001657184⟩,⟨false,14817567674640⟩⟩, [
        ⟨⟨false,14737113759663⟩,⟨false,14751707490846⟩⟩,
        ⟨⟨true,1332368019464⟩,⟨true,1329730019234⟩⟩,
        ⟨⟨false,131210657661⟩,⟨false,131583398995⟩⟩,
        ⟨⟨true,13429672715⟩,⟨true,13380290701⟩⟩, ⟨⟨false,1398792522⟩,⟨false,1405133729⟩⟩,
        ⟨⟨true,149499337⟩,⟨true,148699139⟩⟩, ⟨⟨false,16014940⟩,⟨false,16115144⟩⟩,
        ⟨⟨true,1755089⟩,⟨true,1742268⟩⟩, ⟨⟨false,190966⟩,⟨false,192983⟩⟩,
        ⟨⟨true,21573⟩,⟨true,20863⟩⟩, ⟨⟨false,2136⟩,⟨false,2696⟩⟩, ⟨⟨true,555⟩,⟨true,13⟩⟩], [
        ⟨⟨false,14803001657184⟩,⟨false,14817567674640⟩⟩,
        ⟨⟨true,1339090861370⟩,⟨true,1336449487096⟩⟩,
        ⟨⟨false,131913161987⟩,⟨false,132286879140⟩⟩,
        ⟨⟨true,13504525655⟩,⟨true,13454974657⟩⟩, ⟨⟨false,1406836455⟩,⟨false,1413202850⟩⟩,
        ⟨⟨true,150378087⟩,⟨true,149574390⟩⟩, ⟨⟨false,16110966⟩,⟨false,16211634⟩⟩,
        ⟨⟨true,1765756⟩,⟨true,1752873⟩⟩, ⟨⟨false,192144⟩,⟨false,194170⟩⟩,
        ⟨⟨true,21699⟩,⟨true,20991⟩⟩, ⟨⟨false,2150⟩,⟨false,2716⟩⟩, ⟨⟨true,557⟩,⟨true,15⟩⟩,
        ⟨⟨true,160⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14823729164322⟩,⟨false,14838308663852⟩⟩, [
        ⟨⟨false,14757813760727⟩,⟨false,14772421031989⟩⟩,
        ⟨⟨true,1331306548815⟩,⟨true,1328666548752⟩⟩,
        ⟨⟨false,131265485509⟩,⟨false,131638404498⟩⟩,
        ⟨⟨true,13426819906⟩,⟨true,13377424932⟩⟩, ⟨⟨false,1398942015⟩,⟨false,1405284127⟩⟩,
        ⟨⟨true,149491469⟩,⟨true,148691168⟩⟩, ⟨⟨false,16015337⟩,⟨false,16115591⟩⟩,
        ⟨⟨true,1755091⟩,⟨true,1742222⟩⟩, ⟨⟨false,190950⟩,⟨false,193015⟩⟩,
        ⟨⟨true,21589⟩,⟨true,20831⟩⟩, ⟨⟨false,2120⟩,⟨false,2728⟩⟩, ⟨⟨true,571⟩,⟨false,19⟩⟩], [
        ⟨⟨false,14823729164322⟩,⟨false,14838308663852⟩⟩,
        ⟨⟨true,1338027959572⟩,⟨true,1335384586499⟩⟩,
        ⟨⟨false,131968064842⟩,⟨false,132341959689⟩⟩,
        ⟨⟨true,13501668887⟩,⟨true,13452104922⟩⟩, ⟨⟨false,1406986160⟩,⟨false,1413353460⟩⟩,
        ⟨⟨true,150370208⟩,⟨true,149566408⟩⟩, ⟨⟨false,16111363⟩,⟨false,16212081⟩⟩,
        ⟨⟨true,1765758⟩,⟨true,1752827⟩⟩, ⟨⟨false,192128⟩,⟨false,194202⟩⟩,
        ⟨⟨true,21715⟩,⟨true,20959⟩⟩, ⟨⟨false,2134⟩,⟨false,2748⟩⟩, ⟨⟨true,573⟩,⟨false,17⟩⟩,
        ⟨⟨true,176⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14835522470306⟩,⟨false,14850111675418⟩⟩, [
        ⟨⟨false,14769580690722⟩,⟨false,14784197705402⟩⟩,
        ⟨⟨true,1330521688592⟩,⟨true,1327880263723⟩⟩,
        ⟨⟨false,131318063470⟩,⟨false,131691134974⟩⟩,
        ⟨⟨true,13423282230⟩,⟨true,13373873139⟩⟩, ⟨⟨false,1399181074⟩,⟨false,1405524423⟩⟩,
        ⟨⟨true,149475266⟩,⟨true,148674821⟩⟩, ⟨⟨false,16016418⟩,⟨false,16116731⟩⟩,
        ⟨⟨true,1755039⟩,⟨true,1742122⟩⟩, ⟨⟨false,190934⟩,⟨false,193047⟩⟩,
        ⟨⟨true,21605⟩,⟨true,20799⟩⟩, ⟨⟨false,2104⟩,⟨false,2760⟩⟩, ⟨⟨true,587⟩,⟨false,51⟩⟩], [
        ⟨⟨false,14835522470306⟩,⟨false,14850111675418⟩⟩,
        ⟨⟨true,1337241324610⟩,⟨true,1334596527409⟩⟩,
        ⟨⟨false,132020762736⟩,⟨false,132394810192⟩⟩,
        ⟨⟨true,13498123072⟩,⟨true,13448544976⟩⟩, ⟨⟨false,1407225775⟩,⟨false,1413594311⟩⟩,
        ⟨⟨true,150353968⟩,⟨true,149550021⟩⟩, ⟨⟨false,16112446⟩,⟨false,16213224⟩⟩,
        ⟨⟨true,1765706⟩,⟨true,1752727⟩⟩, ⟨⟨false,192112⟩,⟨false,194234⟩⟩,
        ⟨⟨true,21731⟩,⟨true,20927⟩⟩, ⟨⟨false,2118⟩,⟨false,2780⟩⟩, ⟨⟨true,589⟩,⟨false,49⟩⟩,
        ⟨⟨true,192⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14842172353575⟩,⟨false,14856768209410⟩⟩, [
        ⟨⟨false,14776208037625⟩,⟨false,14790831724129⟩⟩,
        ⟨⟨true,1329976902466⟩,⟨true,1327334467330⟩⟩,
        ⟨⟨false,131362976154⟩,⟨false,131736171131⟩⟩,
        ⟨⟨true,13419568845⟩,⟨true,13370146024⟩⟩, ⟨⟨false,1399488984⟩,⟨false,1405833784⟩⟩,
        ⟨⟨true,149449681⟩,⟨true,148649048⟩⟩, ⟨⟨false,16018530⟩,⟨false,16118906⟩⟩,
        ⟨⟨true,1754884⟩,⟨true,1741919⟩⟩, ⟨⟨false,190924⟩,⟨false,193086⟩⟩,
        ⟨⟨true,21621⟩,⟨true,20767⟩⟩, ⟨⟨false,2088⟩,⟨false,2792⟩⟩, ⟨⟨true,603⟩,⟨false,83⟩⟩], [
        ⟨⟨false,14842172353575⟩,⟨false,14856768209410⟩⟩,
        ⟨⟨true,1336694675101⟩,⟨true,1334048867725⟩⟩,
        ⟨⟨false,132065829935⟩,⟨false,132440001006⟩⟩,
        ⟨⟨true,13494396836⟩,⟨true,13444804987⟩⟩, ⟨⟨false,1407534759⟩,⟨false,1413904744⟩⟩,
        ⟨⟨true,150328292⟩,⟨true,149524158⟩⟩, ⟨⟨false,16114565⟩,⟨false,16215405⟩⟩,
        ⟨⟨true,1765551⟩,⟨true,1752523⟩⟩, ⟨⟨false,192102⟩,⟨false,194273⟩⟩,
        ⟨⟨true,21747⟩,⟨true,20895⟩⟩, ⟨⟨false,2102⟩,⟨false,2812⟩⟩, ⟨⟨true,605⟩,⟨false,81⟩⟩,
        ⟨⟨true,208⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14845888411175⟩,⟨false,14860488659034⟩⟩, [
        ⟨⟨false,14779906305459⟩,⟨false,14794534393557⟩⟩,
        ⟨⟨true,1329615267192⟩,⟨true,1326972128692⟩⟩,
        ⟨⟨false,131398412087⟩,⟨false,131771703350⟩⟩,
        ⟨⟨true,13416089401⟩,⟨true,13366654203⟩⟩, ⟨⟨false,1399831331⟩,⟨false,1406177659⟩⟩,
        ⟨⟨true,149415945⟩,⟨true,148615092⟩⟩, ⟨⟨false,16021841⟩,⟨false,16122285⟩⟩,
        ⟨⟨true,1754579⟩,⟨true,1741562⟩⟩, ⟨⟨false,190932⟩,⟨false,193142⟩⟩,
        ⟨⟨true,21637⟩,⟨true,20735⟩⟩, ⟨⟨false,2072⟩,⟨false,2824⟩⟩, ⟨⟨true,619⟩,⟨false,115⟩⟩], [
        ⟨⟨false,14845888411175⟩,⟨false,14860488659034⟩⟩,
        ⟨⟨true,1336331292994⟩,⟨true,1333684781822⟩⟩,
        ⟨⟨false,132101437752⟩,⟨false,132475705295⟩⟩,
        ⟨⟨true,13490900445⟩,⟨true,13441296185⟩⟩, ⟨⟨false,1407878782⟩,⟨false,1414250299⟩⟩,
        ⟨⟨true,150294390⟩,⟨true,149490037⟩⟩, ⟨⟨false,16117893⟩,⟨false,16218802⟩⟩,
        ⟨⟨true,1765243⟩,⟨true,1752165⟩⟩, ⟨⟨false,192110⟩,⟨false,194330⟩⟩,
        ⟨⟨true,21763⟩,⟨true,20863⟩⟩, ⟨⟨false,2086⟩,⟨false,2844⟩⟩, ⟨⟨true,621⟩,⟨false,113⟩⟩,
        ⟨⟨true,224⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14847946389567⟩,⟨false,14862549453386⟩⟩, [
        ⟨⟨false,14781951042916⟩,⟨false,14796581949542⟩⟩,
        ⟨⟨true,1329383298712⟩,⟨true,1326739680809⟩⟩,
        ⟨⟨false,131424769097⟩,⟨false,131798133323⟩⟩,
        ⟨⟨true,13413089994⟩,⟨true,13363644264⟩⟩, ⟨⟨false,1400173178⟩,⟨false,1406520998⟩⟩,
        ⟨⟨true,149376941⟩,⟨true,148575848⟩⟩, ⟨⟨false,16026279⟩,⟨false,16126799⟩⟩,
        ⟨⟨true,1754092⟩,⟨true,1741024⟩⟩, ⟨⟨false,190967⟩,⟨false,193225⟩⟩,
        ⟨⟨true,21653⟩,⟨true,20703⟩⟩, ⟨⟨false,2056⟩,⟨false,2856⟩⟩, ⟨⟨true,635⟩,⟨false,147⟩⟩], [
        ⟨⟨false,14847946389567⟩,⟨false,14862549453386⟩⟩,
        ⟨⟨true,1336097817666⟩,⟨true,1333450826315⟩⟩,
        ⟨⟨false,132127966510⟩,⟨false,132502307234⟩⟩,
        ⟨⟨true,13487881430⟩,⟨true,13438266601⟩⟩, ⟨⟨false,1408222873⟩,⟨false,1414595887⟩⟩,
        ⟨⟨true,150255130⟩,⟨true,149450535⟩⟩, ⟨⟨false,16122361⟩,⟨false,16223344⟩⟩,
        ⟨⟨true,1764753⟩,⟨true,1751624⟩⟩, ⟨⟨false,192145⟩,⟨false,194413⟩⟩,
        ⟨⟨true,21779⟩,⟨true,20831⟩⟩, ⟨⟨false,2070⟩,⟨false,2876⟩⟩, ⟨⟨true,637⟩,⟨false,145⟩⟩,
        ⟨⟨true,240⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,706828903570⟩,⟨true,697011835465⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,706828903570⟩,⟨true,697011835465⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z20B0
