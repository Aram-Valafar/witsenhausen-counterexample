import Discharge.CalEarly.P3Z86D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z86B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z86D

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

private def midA : Iv := ⟨⟨false,22684882086582⟩,⟨false,22686920897331⟩⟩
private def halfA : Iv := ⟨⟨false,4015093479847⟩,⟨false,4015156785698⟩⟩
private def midB : Iv := ⟨⟨false,30736015397422⟩,⟨false,30737066455723⟩⟩
private def halfB : Iv := ⟨⟨false,4034988772693⟩,⟨false,4036039830994⟩⟩
private def midDiff : Iv := ⟨⟨true,8051133310843⟩,⟨true,8050145558390⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140704439991⟩,⟨true,4140647774421⟩⟩,
    ⟨⟨false,132047968504⟩,⟨false,132048894998⟩⟩, ⟨⟨false,1179747001⟩,⟨false,1179837885⟩⟩,
    ⟨⟨true,13613510⟩,⟨true,13613379⟩⟩, ⟨⟨true,1047824⟩,⟨true,1047731⟩⟩,
    ⟨⟨false,10894⟩,⟨false,10898⟩⟩, ⟨⟨false,1362⟩,⟨false,1366⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140649771051⟩,⟨false,4140702479212⟩⟩,
    ⟨⟨false,128076967520⟩,⟨false,128112984553⟩⟩, ⟨⟨false,1386723816⟩,⟨false,1387395108⟩⟩,
    ⟨⟨true,11169683⟩,⟨true,11156961⟩⟩, ⟨⟨true,1180844⟩,⟨true,1179565⟩⟩,
    ⟨⟨false,4073⟩,⟨false,4097⟩⟩, ⟨⟨false,1711⟩,⟨false,1720⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1840512950826⟩,⟨false,1841119143509⟩⟩, [
        ⟨⟨false,1828959521487⟩,⟨false,1829571938087⟩⟩,
        ⟨⟨true,205183879849⟩,⟨true,205013837164⟩⟩,
        ⟨⟨false,23012264375⟩,⟨false,23042965942⟩⟩, ⟨⟨true,2591373436⟩,⟨true,2586590549⟩⟩,
        ⟨⟨false,291126867⟩,⟨false,291818149⟩⟩, ⟨⟨true,32906277⟩,⟨true,32810759⟩⟩,
        ⟨⟨false,3702716⟩,⟨false,3715553⟩⟩, ⟨⟨true,420099⟩,⟨true,418382⟩⟩,
        ⟨⟨false,47320⟩,⟨false,47572⟩⟩, ⟨⟨true,5414⟩,⟨true,5340⟩⟩,
        ⟨⟨false,582⟩,⟨false,636⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1840512950826⟩,⟨false,1841119143509⟩⟩,
        ⟨⟨true,206482471269⟩,⟨true,206312458923⟩⟩,
        ⟨⟨false,23158428488⟩,⟨false,23189203435⟩⟩, ⟨⟨true,2607863747⟩,⟨true,2603063762⟩⟩,
        ⟨⟨false,292985906⟩,⟨false,293680130⟩⟩, ⟨⟨true,33116794⟩,⟨true,33020828⟩⟩,
        ⟨⟨false,3726487⟩,⟨false,3739384⟩⟩, ⟨⟨true,422796⟩,⟨true,421077⟩⟩,
        ⟨⟨false,47626⟩,⟨false,47880⟩⟩, ⟨⟨true,5449⟩,⟨true,5373⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3179480217447⟩,⟨false,3180476486787⟩⟩, [
        ⟨⟨false,3161549805666⟩,⟨false,3162556759245⟩⟩,
        ⟨⟨true,335318682348⟩,⟨true,335036329038⟩⟩,
        ⟨⟨false,35721974530⟩,⟨false,35771038244⟩⟩, ⟨⟨true,3838540133⟩,⟨true,3831219342⟩⟩,
        ⟨⟨false,413228413⟩,⟨false,414242918⟩⟩, ⟨⟨true,44945158⟩,⟨true,44810387⟩⟩,
        ⟨⟨false,4884024⟩,⟨false,4901503⟩⟩, ⟨⟨true,537142⟩,⟨true,534859⟩⟩,
        ⟨⟨false,58807⟩,⟨false,59159⟩⟩, ⟨⟨true,6585⟩,⟨true,6453⟩⟩,
        ⟨⟨false,671⟩,⟨false,773⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3179480217447⟩,⟨false,3180476486787⟩⟩,
        ⟨⟨true,337241694684⟩,⟨true,336959436775⟩⟩,
        ⟨⟨false,35929402925⟩,⟨false,35978570910⟩⟩, ⟨⟨true,3861058075⟩,⟨true,3853713404⟩⟩,
        ⟨⟨false,415680188⟩,⟨false,416698678⟩⟩, ⟨⟨true,45214267⟩,⟨true,45078907⟩⟩,
        ⟨⟨false,4913566⟩,⟨false,4931124⟩⟩, ⟨⟨true,540412⟩,⟨true,538126⟩⟩,
        ⟨⟨false,59169⟩,⟨false,59525⟩⟩, ⟨⟨true,6622⟩,⟨true,6493⟩⟩,
        ⟨⟨false,675⟩,⟨false,780⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4145495293143⟩,⟨false,4146736292098⟩⟩, [
        ⟨⟨false,4124232110650⟩,⟨false,4125486803730⟩⟩,
        ⟨⟨true,415275245570⟩,⟨true,414919038143⟩⟩,
        ⟨⟨false,42367542177⟩,⟨false,42427303116⟩⟩, ⟨⟨true,4394072225⟩,⟨true,4385469454⟩⟩,
        ⟨⟨false,459568373⟩,⟨false,460723536⟩⟩, ⟨⟨true,48843675⟩,⟨true,48694213⟩⟩,
        ⟨⟨false,5210294⟩,⟨false,5229286⟩⟩, ⟨⟨true,564779⟩,⟨true,562317⟩⟩,
        ⟨⟨false,61101⟩,⟨false,61514⟩⟩, ⟨⟨true,6808⟩,⟨true,6625⟩⟩,
        ⟨⟨false,663⟩,⟨false,814⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4145495293143⟩,⟨false,4146736292098⟩⟩,
        ⟨⟨true,417476162807⟩,⟨true,417120105726⟩⟩,
        ⟨⟨false,42598210514⟩,⟨false,42658087938⟩⟩, ⟨⟨true,4418540434⟩,⟨true,4409911311⟩⟩,
        ⟨⟨false,462183790⟩,⟨false,463343263⟩⟩, ⟨⟨true,49126602⟩,⟨true,48976509⟩⟩,
        ⟨⟨false,5240998⟩,⟨false,5260073⟩⟩, ⟨⟨true,568148⟩,⟨true,565684⟩⟩,
        ⟨⟨false,61475⟩,⟨false,61888⟩⟩, ⟨⟨true,6845⟩,⟨true,6665⟩⟩,
        ⟨⟨false,668⟩,⟨false,821⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4836658656185⟩,⟨false,4838048531231⟩⟩, [
        ⟨⟨false,4813775806619⟩,⟨false,4815181283036⟩⟩,
        ⟨⟨true,462431720363⟩,⟨true,462027027338⟩⟩,
        ⟨⟨false,45598105578⟩,⟨false,45663892948⟩⟩, ⟨⟨true,4617051689⟩,⟨true,4607842367⟩⟩,
        ⟨⟨false,474931078⟩,⟨false,476141822⟩⟩, ⟨⟨true,49913624⟩,⟨true,49759306⟩⟩,
        ⟨⟨false,5284377⟩,⟨false,5303809⟩⟩, ⟨⟨true,570008⟩,⟨true,567466⟩⟩,
        ⟨⟨false,61439⟩,⟨false,61903⟩⟩, ⟨⟨true,6857⟩,⟨true,6626⟩⟩,
        ⟨⟨false,647⟩,⟨false,846⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4836658656185⟩,⟨false,4838048531231⟩⟩,
        ⟨⟨true,464744091852⟩,⟨true,464339583794⟩⟩,
        ⟨⟨false,45836476207⟩,⟨false,45902384541⟩⟩, ⟨⟨true,4642054709⟩,⟨true,4632818230⟩⟩,
        ⟨⟨false,477583645⟩,⟨false,478798789⟩⟩, ⟨⟨true,50199153⟩,⟨true,50044194⟩⟩,
        ⟨⟨false,5315261⟩,⟨false,5334775⟩⟩, ⟨⟨true,573388⟩,⟨true,570848⟩⟩,
        ⟨⟨false,61814⟩,⟨false,62279⟩⟩, ⟨⟨true,6894⟩,⟨true,6666⟩⟩,
        ⟨⟨false,652⟩,⟨false,853⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5327069849951⟩,⟨false,5328546776029⟩⟩, [
        ⟨⟨false,5303477620206⟩,⟨false,5304971266563⟩⟩,
        ⟨⟨true,488705015498⟩,⟨true,488268473466⟩⟩,
        ⟨⟨false,47013079483⟩,⟨false,47082102238⟩⟩, ⟨⟨true,4694073046⟩,⟨true,4684602796⟩⟩,
        ⟨⟨false,479119605⟩,⟨false,480349443⟩⟩, ⟨⟨true,50144799⟩,⟨true,49989127⟩⟩,
        ⟨⟨false,5297040⟩,⟨false,5316594⟩⟩, ⟨⟨true,570740⟩,⟨true,568145⟩⟩,
        ⟨⟨false,61454⟩,⟨false,61966⟩⟩, ⟨⟨true,6889⟩,⟨true,6610⟩⟩,
        ⟨⟨false,631⟩,⟨false,878⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5327069849951⟩,⟨false,5328546776029⟩⟩,
        ⟨⟨true,491055852511⟩,⟨true,490619512862⟩⟩,
        ⟨⟨false,47253549992⟩,⟨false,47322695200⟩⟩, ⟨⟨true,4719191511⟩,⟨true,4709693885⟩⟩,
        ⟨⟨false,481778530⟩,⟨false,483012785⟩⟩, ⟨⟨true,50430680⟩,⟨true,50274366⟩⟩,
        ⟨⟨false,5327943⟩,⟨false,5347580⟩⟩, ⟨⟨true,574121⟩,⟨true,571530⟩⟩,
        ⟨⟨false,61829⟩,⟨false,62342⟩⟩, ⟨⟨true,6926⟩,⟨true,6650⟩⟩,
        ⟨⟨false,636⟩,⟨false,885⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5672152321160⟩,⟨false,5673677441554⟩⟩, [
        ⟨⟨false,5648296796803⟩,⟨false,5649839226152⟩⟩,
        ⟨⟨true,502100362005⟩,⟨true,501642825555⟩⟩,
        ⟨⟨false,47538066079⟩,⟨false,47608697283⟩⟩, ⟨⟨true,4715012639⟩,⟨true,4705445985⟩⟩,
        ⟨⟨false,479956004⟩,⟨false,481191100⟩⟩, ⟨⟨true,50178983⟩,⟨true,50023011⟩⟩,
        ⟨⟨false,5298405⟩,⟨false,5318018⟩⟩, ⟨⟨true,570823⟩,⟨true,568177⟩⟩,
        ⟨⟨false,61438⟩,⟨false,61998⟩⟩, ⟨⟨true,6921⟩,⟨true,6594⟩⟩,
        ⟨⟨false,615⟩,⟨false,910⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5672152321160⟩,⟨false,5673677441554⟩⟩,
        ⟨⟨true,504461645608⟩,⟨true,504004318221⟩⟩,
        ⟨⟨false,47778956059⟩,⟨false,47849710144⟩⟩, ⟨⟨true,4740148155⟩,⟨true,4730554076⟩⟩,
        ⟨⟨false,482615626⟩,⟨false,483855140⟩⟩, ⟨⟨true,50464894⟩,⟨true,50308279⟩⟩,
        ⟨⟨false,5329309⟩,⟨false,5349004⟩⟩, ⟨⟨true,574204⟩,⟨true,571562⟩⟩,
        ⟨⟨false,61813⟩,⟨false,62374⟩⟩, ⟨⟨true,6958⟩,⟨true,6634⟩⟩,
        ⟨⟨false,620⟩,⟨false,917⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5912958864276⟩,⟨false,5914508513570⟩⟩, [
        ⟨⟨false,5889031971389⟩,⟨false,5890599184246⟩⟩,
        ⟨⟨true,507872202422⟩,⟨true,507400735944⟩⟩,
        ⟨⟨false,47680180205⟩,⟨false,47751500950⟩⟩, ⟨⟨true,4718646289⟩,⟨true,4709052908⟩⟩,
        ⟨⟨false,480049771⟩,⟨false,481285850⟩⟩, ⟨⟨true,50181524⟩,⟨true,50025480⟩⟩,
        ⟨⟨false,5298448⟩,⟨false,5318109⟩⟩, ⟨⟨true,570855⟩,⟨true,568161⟩⟩,
        ⟨⟨false,61422⟩,⟨false,62030⟩⟩, ⟨⟨true,6953⟩,⟨true,6578⟩⟩,
        ⟨⟨false,599⟩,⟨false,942⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5912958864276⟩,⟨false,5914508513570⟩⟩,
        ⟨⟨true,510235295706⟩,⟨true,509764039826⟩⟩,
        ⟨⟨false,47921117279⟩,⟨false,47992560990⟩⟩, ⟨⟨true,4743783061⟩,⟨true,4734162248⟩⟩,
        ⟨⟨false,482709427⟩,⟨false,483949923⟩⟩, ⟨⟨true,50467437⟩,⟨true,50310749⟩⟩,
        ⟨⟨false,5329352⟩,⟨false,5349096⟩⟩, ⟨⟨true,574236⟩,⟨true,571546⟩⟩,
        ⟨⟨false,61797⟩,⟨false,62406⟩⟩, ⟨⟨true,6990⟩,⟨true,6618⟩⟩,
        ⟨⟨false,604⟩,⟨false,949⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6079605490267⟩,⟨false,6081165823212⟩⟩, [
        ⟨⟨false,6055670262811⟩,⟨false,6057248219462⟩⟩,
        ⟨⟨true,509378184550⟩,⟨true,508897389497⟩⟩,
        ⟨⟨false,47696692218⟩,⟨false,47768205658⟩⟩, ⟨⟨true,4718851487⟩,⟨true,4709254577⟩⟩,
        ⟨⟨false,480052363⟩,⟨false,481288540⟩⟩, ⟨⟨true,50181587⟩,⟨true,50025494⟩⟩,
        ⟨⟨false,5298432⟩,⟨false,5318141⟩⟩, ⟨⟨true,570887⟩,⟨true,568145⟩⟩,
        ⟨⟨false,61406⟩,⟨false,62062⟩⟩, ⟨⟨true,6985⟩,⟨true,6562⟩⟩,
        ⟨⟨false,583⟩,⟨false,974⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6079605490267⟩,⟨false,6081165823212⟩⟩,
        ⟨⟨true,511741379547⟩,⟨true,511260795106⟩⟩,
        ⟨⟨false,47937630603⟩,⟨false,48009267025⟩⟩, ⟨⟨true,4743988277⟩,⟨true,4734363934⟩⟩,
        ⟨⟨false,482712020⟩,⟨false,483952613⟩⟩, ⟨⟨true,50467500⟩,⟨true,50310763⟩⟩,
        ⟨⟨false,5329336⟩,⟨false,5349128⟩⟩, ⟨⟨true,574268⟩,⟨true,571530⟩⟩,
        ⟨⟨false,61781⟩,⟨false,62438⟩⟩, ⟨⟨true,7022⟩,⟨true,6602⟩⟩,
        ⟨⟨false,588⟩,⟨false,981⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6193972171224⟩,⟨false,6195539793794⟩⟩, [
        ⟨⟨false,6170033806372⟩,⟨false,6171619082969⟩⟩,
        ⟨⟨true,508695726115⟩,⟨true,508208601267⟩⟩,
        ⟨⟨false,47702894094⟩,⟨false,47774492412⟩⟩, ⟨⟨true,4718787872⟩,⟨true,4709189678⟩⟩,
        ⟨⟨false,480053045⟩,⟨false,481289280⟩⟩, ⟨⟨true,50181600⟩,⟨true,50025459⟩⟩,
        ⟨⟨false,5298416⟩,⟨false,5318173⟩⟩, ⟨⟨true,570904⟩,⟨true,568114⟩⟩,
        ⟨⟨false,61390⟩,⟨false,62094⟩⟩, ⟨⟨true,7002⟩,⟨true,6531⟩⟩,
        ⟨⟨false,567⟩,⟨false,1006⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6193972171224⟩,⟨false,6195539793794⟩⟩,
        ⟨⟨true,511058888839⟩,⟨true,510571974893⟩⟩,
        ⟨⟨false,47943832831⟩,⟨false,48015554136⟩⟩, ⟨⟨true,4743924658⟩,⟨true,4734299030⟩⟩,
        ⟨⟨false,482712702⟩,⟨false,483953353⟩⟩, ⟨⟨true,50467513⟩,⟨true,50310728⟩⟩,
        ⟨⟨false,5329320⟩,⟨false,5349160⟩⟩, ⟨⟨true,574285⟩,⟨true,571499⟩⟩,
        ⟨⟨false,61765⟩,⟨false,62470⟩⟩, ⟨⟨true,7039⟩,⟨true,6571⟩⟩,
        ⟨⟨false,572⟩,⟨false,1013⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6271807388677⟩,⟨false,6273383253420⟩⟩, [
        ⟨⟨false,6247850979728⟩,⟨false,6249444582275⟩⟩,
        ⟨⟨true,507058525713⟩,⟨true,506567043433⟩⟩,
        ⟨⟨false,47738806380⟩,⟨false,47810579294⟩⟩, ⟨⟨true,4717969977⟩,⟨true,4708365697⟩⟩,
        ⟨⟨false,480072287⟩,⟨false,481308740⟩⟩, ⟨⟨true,50181158⟩,⟨true,50024966⟩⟩,
        ⟨⟨false,5298406⟩,⟨false,5318211⟩⟩, ⟨⟨true,570920⟩,⟨true,568082⟩⟩,
        ⟨⟨false,61374⟩,⟨false,62126⟩⟩, ⟨⟨true,7018⟩,⟨true,6499⟩⟩,
        ⟨⟨false,551⟩,⟨false,1038⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6271807388677⟩,⟨false,6273383253420⟩⟩,
        ⟨⟨true,509421277358⟩,⟨true,508930007085⟩⟩,
        ⟨⟨false,47979754790⟩,⟨false,48051650698⟩⟩, ⟨⟨true,4743106527⟩,⟨true,4733474814⟩⟩,
        ⟨⟨false,482731947⟩,⟨false,483972818⟩⟩, ⟨⟨true,50467071⟩,⟨true,50310235⟩⟩,
        ⟨⟨false,5329310⟩,⟨false,5349198⟩⟩, ⟨⟨true,574301⟩,⟨true,571467⟩⟩,
        ⟨⟨false,61749⟩,⟨false,62502⟩⟩, ⟨⟨true,7055⟩,⟨true,6539⟩⟩,
        ⟨⟨false,556⟩,⟨false,1045⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6324340795622⟩,⟨false,6325924454086⟩⟩, [
        ⟨⟨false,6300349420877⟩,⟨false,6301950914303⟩⟩,
        ⟨⟨true,505159286996⟩,⟨true,504664769391⟩⟩,
        ⟨⟨false,47808511937⟩,⟨false,47880493538⟩⟩, ⟨⟨true,4715375576⟩,⟨true,4705759905⟩⟩,
        ⟨⟨false,480170129⟩,⟨false,481407199⟩⟩, ⟨⟨true,50177443⟩,⟨true,50021176⟩⟩,
        ⟨⟨false,5298527⟩,⟨false,5318380⟩⟩, ⟨⟨true,570936⟩,⟨true,568050⟩⟩,
        ⟨⟨false,61358⟩,⟨false,62158⟩⟩, ⟨⟨true,7034⟩,⟨true,6467⟩⟩,
        ⟨⟨false,535⟩,⟨false,1070⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6324340795622⟩,⟨false,6325924454086⟩⟩,
        ⟨⟨true,507520737238⟩,⟨true,507026433416⟩⟩,
        ⟨⟨false,48049509448⟩,⟨false,48121614030⟩⟩, ⟨⟨true,4740510254⟩,⟨true,4730867142⟩⟩,
        ⟨⟨false,482829861⟩,⟨false,484071351⟩⟩, ⟨⟨true,50463352⟩,⟨true,50306442⟩⟩,
        ⟨⟨false,5329431⟩,⟨false,5349367⟩⟩, ⟨⟨true,574317⟩,⟨true,571435⟩⟩,
        ⟨⟨false,61733⟩,⟨false,62534⟩⟩, ⟨⟨true,7071⟩,⟨true,6507⟩⟩,
        ⟨⟨false,540⟩,⟨false,1077⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6359503137202⟩,⟨false,6361093516376⟩⟩, [
        ⟨⟨false,6335464947087⟩,⟨false,6337073250857⟩⟩,
        ⟨⟨true,503355025194⟩,⟨true,502858371480⟩⟩,
        ⟨⟨false,47901885977⟩,⟨false,47974073673⟩⟩, ⟨⟨true,4710508492⟩,⟨true,4700877373⟩⟩,
        ⟨⟨false,480425590⟩,⟨false,481663760⟩⟩, ⟨⟨true,50163964⟩,⟨true,50007580⟩⟩,
        ⟨⟨false,5299222⟩,⟨false,5319127⟩⟩, ⟨⟨true,570921⟩,⟨true,567987⟩⟩,
        ⟨⟨false,61342⟩,⟨false,62190⟩⟩, ⟨⟨true,7050⟩,⟨true,6435⟩⟩,
        ⟨⟨false,519⟩,⟨false,1102⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6359503137202⟩,⟨false,6361093516376⟩⟩,
        ⟨⟨true,505714035301⟩,⟨true,505217597448⟩⟩,
        ⟨⟨false,48143011581⟩,⟨false,48215322262⟩⟩, ⟨⟨true,4735636398⟩,⟨true,4725977836⟩⟩,
        ⟨⟨false,483085684⟩,⟨false,484328271⟩⟩, ⟨⟨true,50449856⟩,⟨true,50292827⟩⟩,
        ⟨⟨false,5330128⟩,⟨false,5350115⟩⟩, ⟨⟨true,574302⟩,⟨true,571372⟩⟩,
        ⟨⟨false,61717⟩,⟨false,62566⟩⟩, ⟨⟨true,7087⟩,⟨true,6475⟩⟩,
        ⟨⟨false,524⟩,⟨false,1109⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6382843242272⟩,⟨false,6384439088201⟩⟩, [
        ⟨⟨false,6358752963016⟩,⟨false,6360366806909⟩⟩,
        ⟨⟨true,501802892165⟩,⟨true,501304723477⟩⟩,
        ⟨⟨false,48005780176⟩,⟨false,48078152980⟩⟩, ⟨⟨true,4703523996⟩,⟨true,4693875039⟩⟩,
        ⟨⟨false,480897138⟩,⟨false,482136900⟩⟩, ⟨⟨true,50132015⟩,⟨true,49975455⟩⟩,
        ⟨⟨false,5301373⟩,⟨false,5321338⟩⟩, ⟨⟨true,570797⟩,⟨true,567812⟩⟩,
        ⟨⟨false,61328⟩,⟨false,62224⟩⟩, ⟨⟨true,7066⟩,⟨true,6403⟩⟩,
        ⟨⟨false,503⟩,⟨false,1134⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6382843242272⟩,⟨false,6384439088201⟩⟩,
        ⟨⟨true,504158400566⟩,⟨true,503660449727⟩⟩,
        ⟨⟨false,48247142203⟩,⟨false,48319638035⟩⟩, ⟨⟨true,4728635870⟩,⟨true,4718959459⟩⟩,
        ⟨⟨false,483558327⟩,⟨false,484802505⟩⟩, ⟨⟨true,50417834⟩,⟨true,50260626⟩⟩,
        ⟨⟨false,5332287⟩,⟨false,5352331⟩⟩, ⟨⟨true,574178⟩,⟨true,571197⟩⟩,
        ⟨⟨false,61703⟩,⟨false,62600⟩⟩, ⟨⟨true,7103⟩,⟨true,6443⟩⟩,
        ⟨⟨false,508⟩,⟨false,1141⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6398207465946⟩,⟨false,6399807577305⟩⟩, [
        ⟨⟨false,6374065426591⟩,⟨false,6375683591236⟩⟩,
        ⟨⟨true,500547545527⟩,⟨true,500048286503⟩⟩,
        ⟨⟨false,48108990037⟩,⟨false,48181520139⟩⟩, ⟨⟨true,4695013891⟩,⟨true,4685346506⟩⟩,
        ⟨⟨false,481600847⟩,⟨false,482842595⟩⟩, ⟨⟨true,50073680⟩,⟨true,49916874⟩⟩,
        ⟨⟨false,5306203⟩,⟨false,5326234⟩⟩, ⟨⟨true,570416⟩,⟨true,567381⟩⟩,
        ⟨⟨false,61338⟩,⟨false,62282⟩⟩, ⟨⟨true,7082⟩,⟨true,6371⟩⟩,
        ⟨⟨false,487⟩,⟨false,1166⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6398207465946⟩,⟨false,6399807577305⟩⟩,
        ⟨⟨true,502898786029⟩,⟨true,502399746703⟩⟩,
        ⟨⟨false,48350704983⟩,⟨false,48423358195⟩⟩, ⟨⟨true,4720096499⟩,⟨true,4710401634⟩⟩,
        ⟨⟨false,484264472⟩,⟨false,485510636⟩⟩, ⟨⟨true,50359295⟩,⟨true,50201841⟩⟩,
        ⟨⟨false,5337131⟩,⟨false,5357245⟩⟩, ⟨⟨true,573797⟩,⟨true,570763⟩⟩,
        ⟨⟨false,61713⟩,⟨false,62658⟩⟩, ⟨⟨true,7119⟩,⟨true,6411⟩⟩,
        ⟨⟨false,492⟩,⟨false,1173⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6408237472810⟩,⟨false,6409840807132⟩⟩, [
        ⟨⟨false,6384047842678⟩,⟨false,6385669269316⟩⟩,
        ⟨⟨true,499575483784⟩,⟨true,499075427079⟩⟩,
        ⟨⟨false,48203840334⟩,⟨false,48276499285⟩⟩, ⟨⟨true,4685739668⟩,⟨true,4676054577⟩⟩,
        ⟨⟨false,482509531⟩,⟨false,483753512⟩⟩, ⟨⟨true,49984486⟩,⟨true,49827369⟩⟩,
        ⟨⟨false,5314956⟩,⟨false,5335065⟩⟩, ⟨⟨true,569575⟩,⟨true,566487⟩⟩,
        ⟨⟨false,61399⟩,⟨false,62391⟩⟩, ⟨⟨true,7098⟩,⟨true,6339⟩⟩,
        ⟨⟨false,471⟩,⟨false,1198⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6408237472810⟩,⟨false,6409840807132⟩⟩,
        ⟨⟨true,501922070881⟩,⟨true,501422235239⟩⟩,
        ⟨⟨false,48446011210⟩,⟨false,48518793410⟩⟩, ⟨⟨true,4710777509⟩,⟨true,4701064905⟩⟩,
        ⟨⟨false,485177557⟩,⟨false,486425963⟩⟩, ⟨⟨true,50269665⟩,⟨true,50111902⟩⟩,
        ⟨⟨false,5345927⟩,⟨false,5366121⟩⟩, ⟨⟨true,572950⟩,⟨true,569866⟩⟩,
        ⟨⟨false,61774⟩,⟨false,62768⟩⟩, ⟨⟨true,7135⟩,⟨true,6379⟩⟩,
        ⟨⟨false,476⟩,⟨false,1205⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6414730909841⟩,⟨false,6416336616580⟩⟩, [
        ⟨⟨false,6390499971906⟩,⟨false,6392123796805⟩⟩,
        ⟨⟨true,498847455792⟩,⟨true,498346817909⟩⟩,
        ⟨⟨false,48286114006⟩,⟨false,48358875646⟩⟩, ⟨⟨true,4676427722⟩,⟨true,4666726518⟩⟩,
        ⟨⟨false,483565103⟩,⟨false,484811444⟩⟩, ⟨⟨true,49864660⟩,⟨true,49707181⟩⟩,
        ⟨⟨false,5328559⟩,⟨false,5348760⟩⟩, ⟨⟨true,568048⟩,⟨true,564904⟩⟩,
        ⟨⟨false,61553⟩,⟨false,62593⟩⟩, ⟨⟨true,7102⟩,⟨true,6295⟩⟩,
        ⟨⟨false,455⟩,⟨false,1230⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6414730909841⟩,⟨false,6416336616580⟩⟩,
        ⟨⟨true,501189367445⟩,⟨true,500688951448⟩⟩,
        ⟨⟨false,48528814885⟩,⟨false,48601699941⟩⟩, ⟨⟨true,4701405388⟩,⟨true,4691676625⟩⟩,
        ⟨⟨false,486239975⟩,⟨false,487490747⟩⟩, ⟨⟨true,50149061⟩,⟨true,49990933⟩⟩,
        ⟨⟨false,5359620⟩,⟨false,5379906⟩⟩, ⟨⟨true,571411⟩,⟨true,568275⟩⟩,
        ⟨⟨false,61928⟩,⟨false,62970⟩⟩, ⟨⟨true,7139⟩,⟨true,6335⟩⟩,
        ⟨⟨false,460⟩,⟨false,1237⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5122400670549⟩,⟨false,5128569231812⟩⟩, [
        ⟨⟨false,5092111351218⟩,⟨false,5098284852980⟩⟩,
        ⟨⟨true,554896071823⟩,⟨true,553798419196⟩⟩,
        ⟨⟨false,60310169424⟩,⟨false,60476765682⟩⟩, ⟨⟨true,6600077843⟩,⟨true,6576708582⟩⟩,
        ⟨⟨false,718123610⟩,⟨false,721251195⟩⟩, ⟨⟨true,78921201⟩,⟨true,78515397⟩⟩,
        ⟨⟨false,8595409⟩,⟨false,8646950⟩⟩, ⟨⟨true,948619⟩,⟨true,942147⟩⟩,
        ⟨⟨false,103384⟩,⟨false,104213⟩⟩, ⟨⟨true,11481⟩,⟨true,11342⟩⟩,
        ⟨⟨false,1224⟩,⟨false,1287⟩⟩, ⟨⟨true,168⟩,⟨true,112⟩⟩], [
        ⟨⟨false,5122400670549⟩,⟨false,5128569231812⟩⟩,
        ⟨⟨true,558201157576⟩,⟨true,557101436608⟩⟩,
        ⟨⟨false,60670835084⟩,⟨false,60837945677⟩⟩, ⟨⟨true,6639599409⟩,⟨true,6616141948⟩⟩,
        ⟨⟨false,722440587⟩,⟨false,725581373⟩⟩, ⟨⟨true,79396239⟩,⟨true,78988599⟩⟩,
        ⟨⟨false,8647342⟩,⟨false,8699134⟩⟩, ⟨⟨true,954356⟩,⟨true,947854⟩⟩,
        ⟨⟨false,104009⟩,⟨false,104847⟩⟩, ⟨⟨true,11551⟩,⟨true,11409⟩⟩,
        ⟨⟨false,1232⟩,⟨false,1295⟩⟩, ⟨⟨true,168⟩,⟨true,112⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8376582601131⟩,⟨false,8386186068935⟩⟩, [
        ⟨⟨false,8331663978735⟩,⟨false,8341278504805⟩⟩,
        ⟨⟨true,862483096707⟩,⟨true,860802021245⟩⟩,
        ⟨⟨false,89456298991⟩,⟨false,89703115131⟩⟩, ⟨⟨true,9382072418⟩,⟨true,9348673542⟩⟩,
        ⟨⟨false,982214219⟩,⟨false,986529765⟩⟩, ⟨⟨true,104260820⟩,⟨true,103719076⟩⟩,
        ⟨⟨false,11004785⟩,⟨false,11071547⟩⟩, ⟨⟨true,1181014⟩,⟨true,1172843⟩⟩,
        ⟨⟨false,125496⟩,⟨false,126537⟩⟩, ⟨⟨true,13651⟩,⟨true,13444⟩⟩,
        ⟨⟨false,1402⟩,⟨false,1521⟩⟩, ⟨⟨true,214⟩,⟨true,105⟩⟩], [
        ⟨⟨false,8376582601131⟩,⟨false,8386186068935⟩⟩,
        ⟨⟨true,867180144559⟩,⟨true,865496379958⟩⟩,
        ⟨⟨false,89949521496⟩,⟨false,90197027502⟩⟩, ⟨⟨true,9434272778⟩,⟨true,9400757673⟩⟩,
        ⟨⟨false,987740574⟩,⟨false,992073102⟩⟩, ⟨⟨true,104852136⟩,⟨true,104308078⟩⟩,
        ⟨⟨false,11067824⟩,⟨false,11134890⟩⟩, ⟨⟨true,1187824⟩,⟨true,1179617⟩⟩,
        ⟨⟨false,126222⟩,⟨false,127275⟩⟩, ⟨⟨true,13731⟩,⟨true,13519⟩⟩,
        ⟨⟨false,1413⟩,⟨false,1529⟩⟩, ⟨⟨true,214⟩,⟨true,105⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10426593439659⟩,⟨false,10438056079151⟩⟩, [
        ⟨⟨false,10374982315924⟩,⟨false,10386460787293⟩⟩,
        ⟨⟨true,1027677675832⟩,⟨true,1025692353670⟩⟩,
        ⟨⟨false,102795822287⟩,⟨false,103079943311⟩⟩,
        ⟨⟨true,10467965477⟩,⟨true,10430491685⟩⟩, ⟨⟨false,1070160423⟩,⟨false,1074894252⟩⟩,
        ⟨⟨true,111468636⟩,⟨true,110885556⟩⟩, ⟨⟨false,11590096⟩,⟨false,11660866⟩⟩,
        ⟨⟨true,1229320⟩,⟨true,1220743⟩⟩, ⟨⟨false,129402⟩,⟨false,130526⟩⟩,
        ⟨⟨true,14003⟩,⟨true,13742⟩⟩, ⟨⟨false,1403⟩,⟨false,1571⟩⟩, ⟨⟨true,246⟩,⟨true,89⟩⟩], [
        ⟨⟨false,10426593439659⟩,⟨false,10438056079151⟩⟩,
        ⟨⟨true,1032917619573⟩,⟨true,1030929469246⟩⟩,
        ⟨⟨false,103333168421⟩,⟨false,103618034196⟩⟩,
        ⟨⟨true,10523769463⟩,⟨true,10486171352⟩⟩, ⟨⟨false,1075980444⟩,⟨false,1080732224⟩⟩,
        ⟨⟨true,112084097⟩,⟨true,111498595⟩⟩, ⟨⟨false,11655107⟩,⟨false,11726191⟩⟩,
        ⟨⟨true,1236292⟩,⟨true,1227678⟩⟩, ⟨⟨false,130144⟩,⟨false,131274⟩⟩,
        ⟨⟨true,14083⟩,⟨true,13817⟩⟩, ⟨⟨false,1414⟩,⟨false,1579⟩⟩, ⟨⟨true,246⟩,⟨true,89⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11707202377222⟩,⟨false,11719636165067⟩⟩, [
        ⟨⟨false,11652742576738⟩,⟨false,11665195270634⟩⟩,
        ⟨⟨true,1112864102424⟩,⟨true,1110722653013⟩⟩,
        ⟨⟨false,108475342655⟩,⟨false,108776139096⟩⟩,
        ⟨⟨true,10850252525⟩,⟨true,10811231939⟩⟩, ⟨⟨false,1095774851⟩,⟨false,1100642313⟩⟩,
        ⟨⟨true,113208872⟩,⟨true,112614697⟩⟩, ⟨⟨false,11707199⟩,⟨false,11778893⟩⟩,
        ⟨⟨true,1237367⟩,⟨true,1228680⟩⟩, ⟨⟨false,129921⟩,⟨false,131098⟩⟩,
        ⟨⟨true,14065⟩,⟨true,13754⟩⟩, ⟨⟨false,1387⟩,⟨false,1603⟩⟩, ⟨⟨true,278⟩,⟨true,73⟩⟩], [
        ⟨⟨false,11707202377222⟩,⟨false,11719636165067⟩⟩,
        ⟨⟨true,1118295024306⟩,⟨true,1116150737460⟩⟩,
        ⟨⟨false,109025536364⟩,⟨false,109327092993⟩⟩,
        ⟨⟨true,10906925886⟩,⟨true,10867778917⟩⟩, ⟨⟨false,1101653618⟩,⟨false,1106539241⟩⟩,
        ⟨⟨true,113828344⟩,⟨true,113231730⟩⟩, ⟨⟨false,11772482⟩,⟨false,11844491⟩⟩,
        ⟨⟨true,1244360⟩,⟨true,1235635⟩⟩, ⟨⟨false,130665⟩,⟨false,131847⟩⟩,
        ⟨⟨true,14145⟩,⟨true,13829⟩⟩, ⟨⟨false,1398⟩,⟨false,1611⟩⟩, ⟨⟨true,278⟩,⟨true,73⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12500475869302⟩,⟨false,12513393441284⟩⟩, [
        ⟨⟨false,12444922046552⟩,⟨false,12457860230769⟩⟩,
        ⟨⟨true,1154385743680⟩,⟨true,1152165338932⟩⟩,
        ⟨⟨false,110656608927⟩,⟨false,110964467163⟩⟩,
        ⟨⟨true,10966269375⟩,⟨true,10926716358⟩⟩, ⟨⟨false,1101923711⟩,⟨false,1106828245⟩⟩,
        ⟨⟨true,113540519⟩,⟨true,112943848⟩⟩, ⟨⟨false,11724898⟩,⟨false,11796781⟩⟩,
        ⟨⟨true,1238359⟩,⟨true,1229614⟩⟩, ⟨⟨false,129949⟩,⟨false,131175⟩⟩,
        ⟨⟨true,14097⟩,⟨true,13738⟩⟩, ⟨⟨false,1371⟩,⟨false,1635⟩⟩, ⟨⟨true,310⟩,⟨true,57⟩⟩], [
        ⟨⟨false,12500475869302⟩,⟨false,12513393441284⟩⟩,
        ⟨⟨true,1159874576865⟩,⟨true,1157651345108⟩⟩,
        ⟨⟨false,111209886637⟩,⟨false,111518508885⟩⟩,
        ⟨⟨true,11023108275⟩,⟨true,10983428434⟩⟩, ⟨⟨false,1107811361⟩,⟨false,1112734091⟩⟩,
        ⟨⟨true,114160473⟩,⟨true,113561363⟩⟩, ⟨⟨false,11790203⟩,⟨false,11862404⟩⟩,
        ⟨⟨true,1245352⟩,⟨true,1236571⟩⟩, ⟨⟨false,130693⟩,⟨false,131924⟩⟩,
        ⟨⟨true,14177⟩,⟨true,13813⟩⟩, ⟨⟨false,1382⟩,⟨false,1643⟩⟩, ⟨⟨true,310⟩,⟨true,57⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12987752290932⟩,⟨false,13000894709561⟩⟩, [
        ⟨⟨false,12931841525996⟩,⟨false,12945005368368⟩⟩,
        ⟨⟨true,1172929667114⟩,⟨true,1170669656966⟩⟩,
        ⟨⟨false,111368027934⟩,⟨false,111678649499⟩⟩,
        ⟨⟨true,10994080360⟩,⟨true,10954369807⟩⟩, ⟨⟨false,1103009720⟩,⟨false,1107922516⟩⟩,
        ⟨⟨true,113584004⟩,⟨true,112986892⟩⟩, ⟨⟨false,11726596⟩,⟨false,11798546⟩⟩,
        ⟨⟨true,1238453⟩,⟨true,1229660⟩⟩, ⟨⟨false,129933⟩,⟨false,131207⟩⟩,
        ⟨⟨true,14129⟩,⟨true,13722⟩⟩, ⟨⟨false,1355⟩,⟨false,1667⟩⟩, ⟨⟨true,342⟩,⟨true,41⟩⟩], [
        ⟨⟨false,12987752290932⟩,⟨false,13000894709561⟩⟩,
        ⟨⟨true,1178432368759⟩,⟨true,1176169537639⟩⟩,
        ⟨⟨false,111921850531⟩,⟨false,112233236899⟩⟩,
        ⟨⟨true,11050940940⟩,⟨true,11011103490⟩⟩, ⟨⟨false,1108898234⟩,⟨false,1113829232⟩⟩,
        ⟨⟨true,114203994⟩,⟨true,113604440⟩⟩, ⟨⟨false,11791903⟩,⟨false,11864172⟩⟩,
        ⟨⟨true,1245446⟩,⟨true,1236617⟩⟩, ⟨⟨false,130677⟩,⟨false,131956⟩⟩,
        ⟨⟨true,14209⟩,⟨true,13797⟩⟩, ⟨⟨false,1366⟩,⟨false,1675⟩⟩, ⟨⟨true,342⟩,⟨true,41⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13284559122328⟩,⟨false,13297794465704⟩⟩, [
        ⟨⟨false,13228562722553⟩,⟨false,13241819796963⟩⟩,
        ⟨⟨true,1179955459833⟩,⟨true,1177675501758⟩⟩,
        ⟨⟨false,111538494135⟩,⟨false,111850053485⟩⟩,
        ⟨⟨true,10998375340⟩,⟨true,10958629495⟩⟩, ⟨⟨false,1103118620⟩,⟨false,1108032669⟩⟩,
        ⟨⟨true,113586904⟩,⟨true,112989711⟩⟩, ⟨⟨false,11726650⟩,⟨false,11798648⟩⟩,
        ⟨⟨true,1238485⟩,⟨true,1229644⟩⟩, ⟨⟨false,129917⟩,⟨false,131239⟩⟩,
        ⟨⟨true,14161⟩,⟨true,13706⟩⟩, ⟨⟨false,1339⟩,⟨false,1699⟩⟩, ⟨⟨true,374⟩,⟨true,25⟩⟩], [
        ⟨⟨false,13284559122328⟩,⟨false,13297794465704⟩⟩,
        ⟨⟨true,1185460299766⟩,⟨true,1183177522170⟩⟩,
        ⟨⟨false,112092371442⟩,⟨false,112404695721⟩⟩,
        ⟨⟨true,11055237354⟩,⟨true,11015364604⟩⟩, ⟨⟨false,1109007171⟩,⟨false,1113939426⟩⟩,
        ⟨⟨true,114206895⟩,⟨true,113607259⟩⟩, ⟨⟨false,11791957⟩,⟨false,11864274⟩⟩,
        ⟨⟨true,1245478⟩,⟨true,1236601⟩⟩, ⟨⟨false,130661⟩,⟨false,131988⟩⟩,
        ⟨⟨true,14241⟩,⟨true,13781⟩⟩, ⟨⟨false,1350⟩,⟨false,1707⟩⟩, ⟨⟨true,374⟩,⟨true,25⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13463833584052⟩,⟨false,13477098471131⟩⟩, [
        ⟨⟨false,13407828069749⟩,⟨false,13421114751238⟩⟩,
        ⟨⟨true,1181604094720⟩,⟨true,1179313853300⟩⟩,
        ⟨⟨false,111556552066⟩,⟨false,111868325564⟩⟩,
        ⟨⟨true,10998598326⟩,⟨true,10958848575⟩⟩, ⟨⟨false,1103121409⟩,⟨false,1108035565⟩⟩,
        ⟨⟨true,113586970⟩,⟨true,112989727⟩⟩, ⟨⟨false,11726634⟩,⟨false,11798680⟩⟩,
        ⟨⟨true,1238517⟩,⟨true,1229628⟩⟩, ⟨⟨false,129901⟩,⟨false,131271⟩⟩,
        ⟨⟨true,14193⟩,⟨true,13690⟩⟩, ⟨⟨false,1323⟩,⟨false,1731⟩⟩, ⟨⟨true,406⟩,⟨true,9⟩⟩], [
        ⟨⟨false,13463833584052⟩,⟨false,13477098471131⟩⟩,
        ⟨⟨true,1187109045178⟩,⟨true,1184815984228⟩⟩,
        ⟨⟨false,112110430792⟩,⟨false,112422969223⟩⟩,
        ⟨⟨true,11055460360⟩,⟨true,11015583703⟩⟩, ⟨⟨false,1109009961⟩,⟨false,1113942322⟩⟩,
        ⟨⟨true,114206961⟩,⟨true,113607275⟩⟩, ⟨⟨false,11791941⟩,⟨false,11864306⟩⟩,
        ⟨⟨true,1245510⟩,⟨true,1236585⟩⟩, ⟨⟨false,130645⟩,⟨false,132020⟩⟩,
        ⟨⟨true,14273⟩,⟨true,13765⟩⟩, ⟨⟨false,1334⟩,⟨false,1739⟩⟩, ⟨⟨true,406⟩,⟨true,9⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13571202566823⟩,⟨false,13584484147994⟩⟩, [
        ⟨⟨false,13515194544652⟩,⟨false,13528497946046⟩⟩,
        ⟨⟨true,1181028792890⟩,⟨true,1178732587194⟩⟩,
        ⟨⟨false,111561505933⟩,⟨false,111873351339⟩⟩,
        ⟨⟨true,10998550339⟩,⟨true,10958799566⟩⟩, ⟨⟨false,1103121891⟩,⟨false,1108036104⟩⟩,
        ⟨⟨true,113586985⟩,⟨true,112989694⟩⟩, ⟨⟨false,11726618⟩,⟨false,11798712⟩⟩,
        ⟨⟨true,1238534⟩,⟨true,1229597⟩⟩, ⟨⟨false,129885⟩,⟨false,131303⟩⟩,
        ⟨⟨true,14210⟩,⟨true,13659⟩⟩, ⟨⟨false,1307⟩,⟨false,1763⟩⟩, ⟨⟨true,423⟩,⟨false,22⟩⟩], [
        ⟨⟨false,13571202566823⟩,⟨false,13584484147994⟩⟩,
        ⟨⟨true,1186533718985⟩,⟨true,1184234693986⟩⟩,
        ⟨⟨false,112115384910⟩,⟨false,112427995257⟩⟩,
        ⟨⟨true,11055412371⟩,⟨true,11015534691⟩⟩, ⟨⟨false,1109010443⟩,⟨false,1113942861⟩⟩,
        ⟨⟨true,114206976⟩,⟨true,113607242⟩⟩, ⟨⟨false,11791925⟩,⟨false,11864338⟩⟩,
        ⟨⟨true,1245527⟩,⟨true,1236554⟩⟩, ⟨⟨false,130629⟩,⟨false,132052⟩⟩,
        ⟨⟨true,14290⟩,⟨true,13734⟩⟩, ⟨⟨false,1318⟩,⟨false,1771⟩⟩, ⟨⟨true,423⟩,⟨false,22⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13634962657364⟩,⟨false,13648264240103⟩⟩, [
        ⟨⟨false,13578941263760⟩,⟨false,13592264734508⟩⟩,
        ⟨⟨true,1179754552807⟩,⟨true,1177454355505⟩⟩,
        ⟨⟨false,111588103289⟩,⟨false,111900097646⟩⟩,
        ⟨⟨true,10997972935⟩,⟨true,10958217345⟩⟩, ⟨⟨false,1103134850⟩,⟨false,1108049240⟩⟩,
        ⟨⟨true,113586708⟩,⟨true,112989365⟩⟩, ⟨⟨false,11726604⟩,⟨false,11798746⟩⟩,
        ⟨⟨true,1238550⟩,⟨true,1229565⟩⟩, ⟨⟨false,129869⟩,⟨false,131335⟩⟩,
        ⟨⟨true,14226⟩,⟨true,13627⟩⟩, ⟨⟨false,1291⟩,⟨false,1795⟩⟩, ⟨⟨true,439⟩,⟨false,54⟩⟩], [
        ⟨⟨false,13634962657364⟩,⟨false,13648264240103⟩⟩,
        ⟨⟨true,1185259188574⟩,⟨true,1182956172742⟩⟩,
        ⟨⟨false,112141988794⟩,⟨false,112454748086⟩⟩,
        ⟨⟨true,11054834815⟩,⟨true,11014952317⟩⟩, ⟨⟨false,1109023407⟩,⟨false,1113956001⟩⟩,
        ⟨⟨true,114206699⟩,⟨true,113606913⟩⟩, ⟨⟨false,11791911⟩,⟨false,11864372⟩⟩,
        ⟨⟨true,1245543⟩,⟨true,1236522⟩⟩, ⟨⟨false,130613⟩,⟨false,132084⟩⟩,
        ⟨⟨true,14306⟩,⟨true,13702⟩⟩, ⟨⟨false,1302⟩,⟨false,1803⟩⟩, ⟨⟨true,439⟩,⟨false,54⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13672508693657⟩,⟨false,13685828162345⟩⟩, [
        ⟨⟨false,13616464292005⟩,⟨false,13629805718281⟩⟩,
        ⟨⟨true,1178452568287⟩,⟨true,1176149582673⟩⟩,
        ⟨⟨false,111633947079⟩,⟨false,111946117172⟩⟩,
        ⟨⟨true,10996335310⟩,⟨true,10956570821⟩⟩, ⟨⟨false,1103194142⟩,⟨false,1108108991⟩⟩,
        ⟨⟨true,113584554⟩,⟨true,112987146⟩⟩, ⟨⟨false,11726661⟩,⟨false,11798851⟩⟩,
        ⟨⟨true,1238566⟩,⟨true,1229533⟩⟩, ⟨⟨false,129853⟩,⟨false,131367⟩⟩,
        ⟨⟨true,14242⟩,⟨true,13595⟩⟩, ⟨⟨false,1275⟩,⟨false,1827⟩⟩, ⟨⟨true,455⟩,⟨false,86⟩⟩], [
        ⟨⟨false,13672508693657⟩,⟨false,13685828162345⟩⟩,
        ⟨⟨true,1183956382222⟩,⟨true,1181650579122⟩⟩,
        ⟨⟨false,112187862356⟩,⟨false,112500797387⟩⟩,
        ⟨⟨true,11053196098⟩,⟨true,11013304701⟩⟩, ⟨⟨false,1109082740⟩,⟨false,1114015792⟩⟩,
        ⟨⟨true,114204545⟩,⟨true,113604694⟩⟩, ⟨⟨false,11791968⟩,⟨false,11864477⟩⟩,
        ⟨⟨true,1245559⟩,⟨true,1236490⟩⟩, ⟨⟨false,130597⟩,⟨false,132116⟩⟩,
        ⟨⟨true,14322⟩,⟨true,13670⟩⟩, ⟨⟨false,1286⟩,⟨false,1835⟩⟩, ⟨⟨true,455⟩,⟨false,86⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13694432923629⟩,⟨false,13707766500680⟩⟩, [
        ⟨⟨false,13638361428997⟩,⟨false,13651717018225⟩⟩,
        ⟨⟨true,1177368983335⟩,⟨true,1175064007719⟩⟩,
        ⟨⟨false,111687959203⟩,⟨false,112000299071⟩⟩,
        ⟨⟨true,10993623300⟩,⟨true,10953846889⟩⟩, ⟨⟨false,1103331280⟩,⟨false,1108246935⟩⟩,
        ⟨⟨true,113577592⟩,⟨true,112980088⟩⟩, ⟨⟨false,11726995⟩,⟨false,11799238⟩⟩,
        ⟨⟨true,1238572⟩,⟨true,1229491⟩⟩, ⟨⟨false,129837⟩,⟨false,131399⟩⟩,
        ⟨⟨true,14258⟩,⟨true,13563⟩⟩, ⟨⟨false,1259⟩,⟨false,1859⟩⟩, ⟨⟨true,471⟩,⟨false,118⟩⟩], [
        ⟨⟨false,13694432923629⟩,⟨false,13707766500680⟩⟩,
        ⟨⟨true,1182871436958⟩,⟨true,1180563644760⟩⟩,
        ⟨⟨false,112241943278⟩,⟨false,112555048122⟩⟩,
        ⟨⟨true,11050480582⟩,⟨true,11010577259⟩⟩, ⟨⟨false,1109220056⟩,⟨false,1114153918⟩⟩,
        ⟨⟨true,114197575⟩,⟨true,113597626⟩⟩, ⟨⟨false,11792302⟩,⟨false,11864864⟩⟩,
        ⟨⟨true,1245565⟩,⟨true,1236448⟩⟩, ⟨⟨false,130581⟩,⟨false,132148⟩⟩,
        ⟨⟨true,14338⟩,⟨true,13638⟩⟩, ⟨⟨false,1270⟩,⟨false,1867⟩⟩, ⟨⟨true,471⟩,⟨false,118⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13707127835315⟩,⟨false,13720471759962⟩⟩, [
        ⟨⟨false,13651029915206⟩,⟨false,13664395888212⟩⟩,
        ⟨⟨true,1176553785126⟩,⟨true,1174247362166⟩⟩,
        ⟨⟨false,111740643517⟩,⟨false,112053132551⟩⟩,
        ⟨⟨true,10990203498⟩,⟨true,10950413805⟩⟩, ⟨⟨false,1103554218⟩,⟨false,1108470997⟩⟩,
        ⟨⟨true,113563018⟩,⟨true,112965380⟩⟩, ⟨⟨false,11727930⟩,⟨false,11800230⟩⟩,
        ⟨⟨true,1238532⟩,⟨true,1229402⟩⟩, ⟨⟨false,129821⟩,⟨false,131431⟩⟩,
        ⟨⟨true,14274⟩,⟨true,13531⟩⟩, ⟨⟨false,1243⟩,⟨false,1891⟩⟩, ⟨⟨true,487⟩,⟨false,150⟩⟩], [
        ⟨⟨false,13707127835315⟩,⟨false,13720471759962⟩⟩,
        ⟨⟨true,1182054523403⟩,⟨true,1179745284456⟩⟩,
        ⟨⟨false,112294739422⟩,⟨false,112607993514⟩⟩,
        ⟨⟨true,11047053459⟩,⟨true,11007136839⟩⟩, ⟨⟨false,1109443478⟩,⟨false,1114378466⟩⟩,
        ⟨⟨true,114182967⟩,⟨true,113582887⟩⟩, ⟨⟨false,11793239⟩,⟨false,11865858⟩⟩,
        ⟨⟨true,1245525⟩,⟨true,1236359⟩⟩, ⟨⟨false,130565⟩,⟨false,132180⟩⟩,
        ⟨⟨true,14354⟩,⟨true,13606⟩⟩, ⟨⟨false,1254⟩,⟨false,1899⟩⟩, ⟨⟨true,487⟩,⟨false,150⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13714417039225⟩,⟨false,13727768188593⟩⟩, [
        ⟨⟨false,13658296135695⟩,⟨false,13671669353871⟩⟩,
        ⟨⟨true,1175977664218⟩,⟨true,1173670192015⟩⟩,
        ⟨⟨false,111786454887⟩,⟨false,112099067449⟩⟩,
        ⟨⟨true,10986550147⟩,⟨true,10946747243⟩⟩, ⟨⟨false,1103846402⟩,⟨false,1108764530⟩⟩,
        ⟨⟨true,113539602⟩,⟨true,112941793⟩⟩, ⟨⟨false,11729793⟩,⟨false,11802150⟩⟩,
        ⟨⟨true,1238404⟩,⟨true,1229224⟩⟩, ⟨⟨false,129808⟩,⟨false,131466⟩⟩,
        ⟨⟨true,14290⟩,⟨true,13499⟩⟩, ⟨⟨false,1227⟩,⟨false,1923⟩⟩, ⟨⟨true,503⟩,⟨false,182⟩⟩], [
        ⟨⟨false,13714417039225⟩,⟨false,13727768188593⟩⟩,
        ⟨⟨true,1181476569560⟩,⟨true,1179166281404⟩⟩,
        ⟨⟨false,112340697388⟩,⟨false,112654075150⟩⟩,
        ⟨⟨true,11043388349⟩,⟨true,11003458498⟩⟩, ⟨⟨false,1109736609⟩,⟨false,1114672946⟩⟩,
        ⟨⟨true,114159474⟩,⟨true,113559222⟩⟩, ⟨⟨false,11795107⟩,⟨false,11867787⟩⟩,
        ⟨⟨true,1245395⟩,⟨true,1236181⟩⟩, ⟨⟨false,130552⟩,⟨false,132215⟩⟩,
        ⟨⟨true,14370⟩,⟨true,13574⟩⟩, ⟨⟨false,1238⟩,⟨false,1931⟩⟩, ⟨⟨true,503⟩,⟨false,182⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13718567301987⟩,⟨false,13731923314125⟩⟩, [
        ⟨⟨false,13662427917877⟩,⟨false,13675806008138⟩⟩,
        ⟨⟨true,1175588028367⟩,⟨true,1173279809668⟩⟩,
        ⟨⟨false,111823274567⟩,⟨false,112135985499⟩⟩,
        ⟨⟨true,10983063623⟩,⟨true,10943248532⟩⟩, ⟨⟨false,1104177225⟩,⟨false,1109096807⟩⟩,
        ⟨⟨true,113508167⟩,⟨true,112910152⟩⟩, ⟨⟨false,11732767⟩,⟨false,11805189⟩⟩,
        ⟨⟨true,1238142⟩,⟨true,1228911⟩⟩, ⟨⟨false,129812⟩,⟨false,131518⟩⟩,
        ⟨⟨true,14306⟩,⟨true,13467⟩⟩, ⟨⟨false,1211⟩,⟨false,1955⟩⟩, ⟨⟨true,519⟩,⟨false,214⟩⟩], [
        ⟨⟨false,13718567301987⟩,⟨false,13731923314125⟩⟩,
        ⟨⟨true,1181085183679⟩,⟨true,1178774148573⟩⟩,
        ⟨⟨false,112377683132⟩,⟨false,112691159443⟩⟩,
        ⟨⟨true,11039886034⟩,⟨true,10999943967⟩⟩, ⟨⟨false,1110068938⟩,⟨false,1115006731⟩⟩,
        ⟨⟨true,114127894⟩,⟨true,113527437⟩⟩, ⟨⟨false,11798094⟩,⟨false,11870841⟩⟩,
        ⟨⟨true,1245132⟩,⟨true,1235868⟩⟩, ⟨⟨false,130556⟩,⟨false,132267⟩⟩,
        ⟨⟨true,14386⟩,⟨true,13542⟩⟩, ⟨⟨false,1222⟩,⟨false,1963⟩⟩, ⟨⟨true,519⟩,⟨false,214⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13720910538716⟩,⟨false,13734269729853⟩⟩, [
        ⟨⟨false,13664757134152⟩,⟨false,13678138405811⟩⟩,
        ⟨⟨true,1175333231887⟩,⟨true,1173024493372⟩⟩,
        ⟨⟨false,111851190512⟩,⟨false,112163977591⟩⟩,
        ⟨⟨true,10980000375⟩,⟨true,10940174687⟩⟩, ⟨⟨false,1104513870⟩,⟨false,1109434895⟩⟩,
        ⟨⟨true,113471131⟩,⟨true,112872888⟩⟩, ⟨⟨false,11736826⟩,⟨false,11809322⟩⟩,
        ⟨⟨true,1237715⟩,⟨true,1228433⟩⟩, ⟨⟨false,129837⟩,⟨false,131591⟩⟩,
        ⟨⟨true,14322⟩,⟨true,13435⟩⟩, ⟨⟨false,1195⟩,⟨false,1987⟩⟩, ⟨⟨true,535⟩,⟨false,246⟩⟩], [
        ⟨⟨false,13720910538716⟩,⟨false,13734269729853⟩⟩,
        ⟨⟨true,1180828848676⟩,⟨true,1178517292952⟩⟩,
        ⟨⟨false,112405768170⟩,⟨false,112719320837⟩⟩,
        ⟨⟨true,11036804176⟩,⟨true,10996851472⟩⟩, ⟨⟨false,1110407632⟩,⟨false,1115346877⟩⟩,
        ⟨⟨true,114090633⟩,⟨true,113489947⟩⟩, ⟨⟨false,11802181⟩,⟨false,11874997⟩⟩,
        ⟨⟨true,1244702⟩,⟨true,1235387⟩⟩, ⟨⟨false,130581⟩,⟨false,132340⟩⟩,
        ⟨⟨true,14402⟩,⟨true,13510⟩⟩, ⟨⟨false,1206⟩,⟨false,1995⟩⟩, ⟨⟨true,535⟩,⟨false,246⟩⟩,
        ⟨⟨true,252⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,589024086309⟩,⟨false,598841154414⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,589024086309⟩,⟨false,598841154414⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z86B0
