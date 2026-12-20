import Discharge.CalEarly.P3Z32D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z32B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z32D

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

private def midA : Iv := ⟨⟨false,22466911458489⟩,⟨false,22468949824427⟩⟩
private def halfA : Iv := ⟨⟨false,4008343612568⟩,⟨false,4008406860164⟩⟩
private def midB : Iv := ⟨⟨false,30623655149736⟩,⟨false,30624705956504⟩⟩
private def halfB : Iv := ⟨⟨false,4147349271912⟩,⟨false,4148400078680⟩⟩
private def midDiff : Iv := ⟨⟨true,8156743691250⟩,⟨true,8155756132074⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135080922566⟩,⟨true,4135028586422⟩⟩,
    ⟨⟨false,131949597285⟩,⟨false,131950521916⟩⟩, ⟨⟨false,1170035247⟩,⟨false,1170126101⟩⟩,
    ⟨⟨true,13625350⟩,⟨true,13625223⟩⟩, ⟨⟨true,1038567⟩,⟨true,1038475⟩⟩,
    ⟨⟨false,10972⟩,⟨false,10976⟩⟩, ⟨⟨false,1341⟩,⟨false,1344⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135026756654⟩,⟨false,4135082788257⟩⟩,
    ⟨⟨false,131926226849⟩,⟨false,131962235026⟩⟩, ⟨⟨false,1457820355⟩,⟨false,1458490228⟩⟩,
    ⟨⟨true,12465147⟩,⟨true,12452549⟩⟩, ⟨⟨true,1310909⟩,⟨true,1309643⟩⟩,
    ⟨⟨false,5620⟩,⟨false,5642⟩⟩, ⟨⟨false,2017⟩,⟨false,2024⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1784035091705⟩,⟨false,1784619484659⟩⟩, [
        ⟨⟨false,1772843429228⟩,⟨false,1773433099140⟩⟩,
        ⟨⟨true,198823455070⟩,⟨true,198666150966⟩⟩,
        ⟨⟨false,22293297676⟩,⟨false,22321413684⟩⟩, ⟨⟨true,2509413177⟩,⟨true,2505052191⟩⟩,
        ⟨⟨false,281867771⟩,⟨false,282496629⟩⟩, ⟨⟨true,31844794⟩,⟨true,31758021⟩⟩,
        ⟨⟨false,3582877⟩,⟨false,3594527⟩⟩, ⟨⟨true,406281⟩,⟨true,404724⟩⟩,
        ⟨⟨false,45764⟩,⟨false,45992⟩⟩, ⟨⟨true,5233⟩,⟨true,5160⟩⟩,
        ⟨⟨false,564⟩,⟨false,616⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1784035091705⟩,⟨false,1784619484659⟩⟩,
        ⟨⟨true,200081059997⟩,⟨true,199923745191⟩⟩,
        ⟨⟨false,22434802970⟩,⟨false,22462989539⟩⟩, ⟨⟨true,2525372628⟩,⟨true,2520995718⟩⟩,
        ⟨⟨false,283666509⟩,⟨false,284298084⟩⟩, ⟨⟨true,32048403⟩,⟨true,31961215⟩⟩,
        ⟨⟨false,3605858⟩,⟨false,3617571⟩⟩, ⟨⟨true,408892⟩,⟨true,407329⟩⟩,
        ⟨⟨false,46058⟩,⟨false,46289⟩⟩, ⟨⟨true,5267⟩,⟨true,5193⟩⟩,
        ⟨⟨false,567⟩,⟨false,621⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3087178499469⟩,⟨false,3088140324884⟩⟩, [
        ⟨⟨false,3069784162636⟩,⟨false,3070755122221⟩⟩,
        ⟨⟨true,325438829296⟩,⟨true,325177655626⟩⟩,
        ⟨⟨false,34656612209⟩,⟨false,34701559635⟩⟩, ⟨⟨true,3722124914⟩,⟨true,3715445722⟩⟩,
        ⟨⟨false,400579925⟩,⟨false,401503532⟩⟩, ⟨⟨true,43544062⟩,⟨true,43421521⟩⟩,
        ⟨⟨false,4730795⟩,⟨false,4746678⟩⟩, ⟨⟨true,519954⟩,⟨true,517880⟩⟩,
        ⟨⟨false,56919⟩,⟨false,57243⟩⟩, ⟨⟨true,6370⟩,⟨true,6242⟩⟩,
        ⟨⟨false,649⟩,⟨false,752⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3087178499469⟩,⟨false,3088140324884⟩⟩,
        ⟨⟨true,327303652453⟩,⟨true,327042508880⟩⟩,
        ⟨⟨false,34857676309⟩,⟨false,34902724116⟩⟩, ⟨⟨true,3743942420⟩,⟨true,3737240965⟩⟩,
        ⟨⟨false,402954600⟩,⟨false,403881892⟩⟩, ⟨⟨true,43804582⟩,⟨true,43681498⟩⟩,
        ⟨⟨false,4759384⟩,⟨false,4775344⟩⟩, ⟨⟨true,523121⟩,⟨true,521041⟩⟩,
        ⟨⟨false,57268⟩,⟨false,57594⟩⟩, ⟨⟨true,6409⟩,⟨true,6280⟩⟩,
        ⟨⟨false,653⟩,⟨false,758⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4031187283166⟩,⟨false,4032386756551⟩⟩, [
        ⟨⟨false,4010537768449⟩,⟨false,4011749017587⟩⟩,
        ⟨⟨true,403553863144⟩,⟨true,403224417913⟩⟩,
        ⟨⟨false,41148078077⟩,⟨false,41202841895⟩⟩, ⟨⟨true,4264581610⟩,⟨true,4256728928⟩⟩,
        ⟨⟨false,445826123⟩,⟨false,446878357⟩⟩, ⟨⟨true,47348839⟩,⟨true,47212865⟩⟩,
        ⟨⟨false,5049228⟩,⟨false,5066494⟩⟩, ⟨⟨true,546911⟩,⟨true,544672⟩⟩,
        ⟨⟨false,59157⟩,⟨false,59542⟩⟩, ⟨⟨true,6587⟩,⟨true,6408⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4031187283166⟩,⟨false,4032386756551⟩⟩,
        ⟨⟨true,405690075595⟩,⟨true,405360702215⟩⟩,
        ⟨⟨false,41371831434⟩,⟨false,41426707468⟩⟩, ⟨⟨true,4288302665⟩,⟨true,4280425406⟩⟩,
        ⟨⟨false,448360491⟩,⟨false,449416717⟩⟩, ⟨⟨true,47622841⟩,⟨true,47486285⟩⟩,
        ⟨⟨false,5078951⟩,⟨false,5096300⟩⟩, ⟨⟨true,550177⟩,⟨true,547931⟩⟩,
        ⟨⟨false,59516⟩,⟨false,59900⟩⟩, ⟨⟨true,6626⟩,⟨true,6446⟩⟩,
        ⟨⟨false,645⟩,⟨false,799⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4709382720533⟩,⟨false,4710727260700⟩⟩, [
        ⟨⟨false,4687144532548⟩,⟨false,4688502541786⟩⟩,
        ⟨⟨true,449816741154⟩,⟨true,449442497403⟩⟩,
        ⟨⟨false,44317186559⟩,⟨false,44377488728⟩⟩, ⟨⟨true,4483251073⟩,⟨true,4474841727⟩⟩,
        ⟨⟨false,460892420⟩,⟨false,461995651⟩⟩, ⟨⟨true,48397694⟩,⟨true,48257260⟩⟩,
        ⟨⟨false,5121862⟩,⟨false,5139530⟩⟩, ⟨⟨true,552033⟩,⟨true,549720⟩⟩,
        ⟨⟨false,59487⟩,⟨false,59924⟩⟩, ⟨⟨true,6636⟩,⟨true,6409⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4709382720533⟩,⟨false,4710727260700⟩⟩,
        ⟨⟨true,452062265991⟩,⟨true,451688122180⟩⟩,
        ⟨⟨false,44548492740⟩,⟨false,44608911481⟩⟩, ⟨⟨true,4507496453⟩,⟨true,4499061772⟩⟩,
        ⟨⟨false,463463208⟩,⟨false,464570514⟩⟩, ⟨⟨true,48674247⟩,⟨true,48533222⟩⟩,
        ⟨⟨false,5151763⟩,⟨false,5169517⟩⟩, ⟨⟨true,555312⟩,⟨true,552990⟩⟩,
        ⟨⟨false,59847⟩,⟨false,60283⟩⟩, ⟨⟨true,6675⟩,⟨true,6447⟩⟩,
        ⟨⟨false,629⟩,⟨false,831⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5192584690147⟩,⟨false,5194014324919⟩⟩, [
        ⟨⟨false,5169647659654⟩,⟨false,5171091766074⟩⟩,
        ⟨⟨true,475701800606⟩,⟨true,475298139312⟩⟩,
        ⟨⟨false,45711345119⟩,⟨false,45774626583⟩⟩, ⟨⟨true,4559121450⟩,⟨true,4550471853⟩⟩,
        ⟨⟨false,465019190⟩,⟨false,466140020⟩⟩, ⟨⟨true,48625373⟩,⟨true,48483687⟩⟩,
        ⟨⟨false,5134335⟩,⟨false,5152119⟩⟩, ⟨⟨true,552755⟩,⟨true,550389⟩⟩,
        ⟨⟨false,59501⟩,⟨false,59987⟩⟩, ⟨⟨true,6668⟩,⟨true,6393⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5192584690147⟩,⟨false,5194014324919⟩⟩,
        ⟨⟨true,477985221653⟩,⟨true,477581674856⟩⟩,
        ⟨⟨false,45944719920⟩,⟨false,46008119410⟩⟩, ⟨⟨true,4583480545⟩,⟨true,4574805408⟩⟩,
        ⟨⟨false,467596239⟩,⟨false,468721162⟩⟩, ⟨⟨true,48902276⟩,⟨true,48759995⟩⟩,
        ⟨⟨false,5164257⟩,⟨false,5182127⟩⟩, ⟨⟨true,556035⟩,⟨true,553659⟩⟩,
        ⟨⟨false,59861⟩,⟨false,60346⟩⟩, ⟨⟨true,6707⟩,⟨true,6431⟩⟩,
        ⟨⟨false,613⟩,⟨false,863⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5534011429989⟩,⟨false,5535488303507⟩⟩, [
        ⟨⟨false,5510813826281⟩,⟨false,5512305702723⟩⟩,
        ⟨⟨true,488957044539⟩,⟨true,488533988904⟩⟩,
        ⟨⟨false,46231009932⟩,⟨false,46295776761⟩⟩, ⟨⟨true,4579846743⟩,⟨true,4571107991⟩⟩,
        ⟨⟨false,465847440⟩,⟨false,466973148⟩⟩, ⟨⟨true,48659213⟩,⟨true,48517247⟩⟩,
        ⟨⟨false,5135686⟩,⟨false,5153527⟩⟩, ⟨⟨true,552836⟩,⟨true,550421⟩⟩,
        ⟨⟨false,59485⟩,⟨false,60019⟩⟩, ⟨⟨true,6700⟩,⟨true,6377⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5534011429989⟩,⟨false,5535488303507⟩⟩,
        ⟨⟨true,491250807329⟩,⟨true,490827871816⟩⟩,
        ⟨⟨false,46464800035⟩,⟨false,46529685314⟩⟩, ⟨⟨true,4604222720⟩,⟨true,4595458378⟩⟩,
        ⟨⟨false,468425175⟩,⟨false,469554980⟩⟩, ⟨⟨true,48936147⟩,⟨true,48793582⟩⟩,
        ⟨⟨false,5165609⟩,⟨false,5183537⟩⟩, ⟨⟨true,556116⟩,⟨true,553691⟩⟩,
        ⟨⟨false,59845⟩,⟨false,60378⟩⟩, ⟨⟨true,6739⟩,⟨true,6415⟩⟩,
        ⟨⟨false,597⟩,⟨false,895⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5773266620790⟩,⟨false,5774767576530⟩⟩, [
        ⟨⟨false,5749998022775⟩,⟨false,5751514212355⟩⟩,
        ⟨⟨true,494695362438⟩,⟨true,494259426223⟩⟩,
        ⟨⟨false,46372424345⟩,⟨false,46437830838⟩⟩, ⟨⟨true,4583463155⟩,⟨true,4574699516⟩⟩,
        ⟨⟨false,465940867⟩,⟨false,467067490⟩⟩, ⟨⟨true,48661746⟩,⟨true,48519707⟩⟩,
        ⟨⟨false,5135729⟩,⟨false,5153618⟩⟩, ⟨⟨true,552868⟩,⟨true,550405⟩⟩,
        ⟨⟨false,59469⟩,⟨false,60051⟩⟩, ⟨⟨true,6732⟩,⟨true,6361⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5773266620790⟩,⟨false,5774767576530⟩⟩,
        ⟨⟨true,496990926885⟩,⟨true,496555112058⟩⟩,
        ⟨⟨false,46606261352⟩,⟨false,46671786386⟩⟩, ⟨⟨true,4607840385⟩,⟨true,4599051149⟩⟩,
        ⟨⟨false,468518636⟩,⟨false,469649353⟩⟩, ⟨⟨true,48938680⟩,⟨true,48796043⟩⟩,
        ⟨⟨false,5165652⟩,⟨false,5183628⟩⟩, ⟨⟨true,556148⟩,⟨true,553675⟩⟩,
        ⟨⟨false,59829⟩,⟨false,60410⟩⟩, ⟨⟨true,6771⟩,⟨true,6399⟩⟩,
        ⟨⟨false,581⟩,⟨false,927⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5939539037129⟩,⟨false,5941050467979⟩⟩, [
        ⟨⟨false,5916262086234⟩,⟨false,5917788805328⟩⟩,
        ⟨⟨true,496202265810⟩,⟨true,495757685696⟩⟩,
        ⟨⟨false,46388984687⟩,⟨false,46454571924⟩⟩, ⟨⟨true,4583669104⟩,⟨true,4574902129⟩⟩,
        ⟨⟨false,465943476⟩,⟨false,467070194⟩⟩, ⟨⟨true,48661809⟩,⟨true,48519722⟩⟩,
        ⟨⟨false,5135713⟩,⟨false,5153650⟩⟩, ⟨⟨true,552900⟩,⟨true,550389⟩⟩,
        ⟨⟨false,59453⟩,⟨false,60083⟩⟩, ⟨⟨true,6764⟩,⟨true,6345⟩⟩,
        ⟨⟨false,561⟩,⟨false,953⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5939539037129⟩,⟨false,5941050467979⟩⟩,
        ⟨⟨true,498497932408⟩,⟨true,498053473668⟩⟩,
        ⟨⟨false,46622823018⟩,⟨false,46688528805⟩⟩, ⟨⟨true,4608046350⟩,⟨true,4599253781⟩⟩,
        ⟨⟨false,468521245⟩,⟨false,469652057⟩⟩, ⟨⟨true,48938743⟩,⟨true,48796058⟩⟩,
        ⟨⟨false,5165636⟩,⟨false,5183660⟩⟩, ⟨⟨true,556180⟩,⟨true,553659⟩⟩,
        ⟨⟨false,59813⟩,⟨false,60442⟩⟩, ⟨⟨true,6803⟩,⟨true,6383⟩⟩,
        ⟨⟨false,565⟩,⟨false,959⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6054134114301⟩,⟨false,6055652722722⟩⟩, [
        ⟨⟨false,6030854049374⟩,⟨false,6032387973468⟩⟩,
        ⟨⟨true,495522683770⟩,⟨true,495072216998⟩⟩,
        ⟨⟨false,46395145548⟩,⟨false,46460812031⟩⟩, ⟨⟨true,4583606115⟩,⟨true,4574837939⟩⟩,
        ⟨⟨false,465944147⟩,⟨false,467070928⟩⟩, ⟨⟨true,48661822⟩,⟨true,48519687⟩⟩,
        ⟨⟨false,5135697⟩,⟨false,5153682⟩⟩, ⟨⟨true,552917⟩,⟨true,550358⟩⟩,
        ⟨⟨false,59437⟩,⟨false,60115⟩⟩, ⟨⟨true,6781⟩,⟨true,6314⟩⟩,
        ⟨⟨false,545⟩,⟨false,985⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6054134114301⟩,⟨false,6055652722722⟩⟩,
        ⟨⟨true,497818318438⟩,⟨true,497367973313⟩⟩,
        ⟨⟨false,46628984230⟩,⟨false,46694769265⟩⟩, ⟨⟨true,4607983357⟩,⟨true,4599189584⟩⟩,
        ⟨⟨false,468521916⟩,⟨false,469652791⟩⟩, ⟨⟨true,48938756⟩,⟨true,48796023⟩⟩,
        ⟨⟨false,5165620⟩,⟨false,5183692⟩⟩, ⟨⟨true,556197⟩,⟨true,553628⟩⟩,
        ⟨⟨false,59797⟩,⟨false,60474⟩⟩, ⟨⟨true,6820⟩,⟨true,6352⟩⟩,
        ⟨⟨false,549⟩,⟨false,991⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6132458595445⟩,⟨false,6133985398919⟩⟩, [
        ⟨⟨false,6109160460858⟩,⟨false,6110702657566⟩⟩,
        ⟨⟨true,493879000952⟩,⟨true,493424460165⟩⟩,
        ⟨⟨false,46431121334⟩,⟨false,46496950120⟩⟩, ⟨⟨true,4582788487⟩,⟨true,4574014635⟩⟩,
        ⟨⟨false,465963343⟩,⟨false,467090327⟩⟩, ⟨⟨true,48661380⟩,⟨true,48519195⟩⟩,
        ⟨⟨false,5135687⟩,⟨false,5153720⟩⟩, ⟨⟨true,552933⟩,⟨true,550326⟩⟩,
        ⟨⟨false,59421⟩,⟨false,60147⟩⟩, ⟨⟨true,6797⟩,⟨true,6282⟩⟩,
        ⟨⟨false,529⟩,⟨false,1017⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6132458595445⟩,⟨false,6133985398919⟩⟩,
        ⟨⟨true,496174224814⟩,⟨true,495719806706⟩⟩,
        ⟨⟨false,46664969667⟩,⟨false,46730917001⟩⟩, ⟨⟨true,4607165495⟩,⟨true,4598366048⟩⟩,
        ⟨⟨false,468541118⟩,⟨false,469672196⟩⟩, ⟨⟨true,48938314⟩,⟨true,48795531⟩⟩,
        ⟨⟨false,5165610⟩,⟨false,5183730⟩⟩, ⟨⟨true,556213⟩,⟨true,553596⟩⟩,
        ⟨⟨false,59781⟩,⟨false,60506⟩⟩, ⟨⟨true,6836⟩,⟨true,6320⟩⟩,
        ⟨⟨false,533⟩,⟨false,1023⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6185549977887⟩,⟨false,6187084582339⟩⟩, [
        ⟨⟨false,6162216631375⟩,⟨false,6163766719498⟩⟩,
        ⟨⟨true,491962815628⟩,⟨true,491505417716⟩⟩,
        ⟨⟨false,46501332482⟩,⟨false,46567356551⟩⟩, ⟨⟨true,4580179541⟩,⟨true,4571395042⟩⟩,
        ⟨⟨false,466061573⟩,⟨false,467189139⟩⟩, ⟨⟨true,48657656⟩,⟨true,48515400⟩⟩,
        ⟨⟨false,5135808⟩,⟨false,5153889⟩⟩, ⟨⟨true,552949⟩,⟨true,550294⟩⟩,
        ⟨⟨false,59405⟩,⟨false,60179⟩⟩, ⟨⟨true,6813⟩,⟨true,6250⟩⟩,
        ⟨⟨false,513⟩,⟨false,1049⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6185549977887⟩,⟨false,6187084582339⟩⟩,
        ⟨⟨true,494256731058⟩,⟨true,493799457480⟩⟩,
        ⟨⟨false,46735230099⟩,⟨false,46801372707⟩⟩, ⟨⟨true,4604554672⟩,⟨true,4595744573⟩⟩,
        ⟨⟨false,468639420⟩,⟨false,469771081⟩⟩, ⟨⟨true,48934586⟩,⟨true,48791732⟩⟩,
        ⟨⟨false,5165731⟩,⟨false,5183899⟩⟩, ⟨⟨true,556229⟩,⟨true,553564⟩⟩,
        ⟨⟨false,59765⟩,⟨false,60538⟩⟩, ⟨⟨true,6852⟩,⟨true,6288⟩⟩,
        ⟨⟨false,517⟩,⟨false,1055⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6221239890358⟩,⟨false,6222781259863⟩⟩, [
        ⟨⟨false,6197859168721⟩,⟨false,6199416105540⟩⟩,
        ⟨⟨true,490134101143⟩,⟨true,489674676558⟩⟩,
        ⟨⟨false,46595837329⟩,⟨false,46662055713⟩⟩, ⟨⟨true,4575260483⟩,⟨true,4566461478⟩⟩,
        ⟨⟨false,466319400⟩,⟨false,467447998⟩⟩, ⟨⟨true,48644071⟩,⟨true,48501704⟩⟩,
        ⟨⟨false,5136506⟩,⟨false,5154638⟩⟩, ⟨⟨true,552934⟩,⟨true,550231⟩⟩,
        ⟨⟨false,59389⟩,⟨false,60211⟩⟩, ⟨⟨true,6829⟩,⟨true,6218⟩⟩,
        ⟨⟨false,497⟩,⟨false,1081⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6221239890358⟩,⟨false,6222781259863⟩⟩,
        ⟨⟨true,492425550758⟩,⟨true,491966252421⟩⟩,
        ⟨⟨false,46829864205⟩,⟨false,46896201134⟩⟩, ⟨⟨true,4599628790⟩,⟨true,4590804182⟩⟩,
        ⟨⟨false,468897609⟩,⟨false,470030303⟩⟩, ⟨⟨true,48920982⟩,⟨true,48778017⟩⟩,
        ⟨⟨false,5166431⟩,⟨false,5184651⟩⟩, ⟨⟨true,556214⟩,⟨true,553501⟩⟩,
        ⟨⟨false,59749⟩,⟨false,60570⟩⟩, ⟨⟨true,6868⟩,⟨true,6256⟩⟩,
        ⟨⟨false,501⟩,⟨false,1087⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6245033584368⟩,⟨false,6246580485362⟩⟩, [
        ⟨⟨false,6221599905506⟩,⟨false,6223162442319⟩⟩,
        ⟨⟨true,488553859824⟩,⟨true,488092985281⟩⟩,
        ⟨⟨false,46701475518⟩,⟨false,46767869764⟩⟩, ⟨⟨true,4568167945⟩,⟨true,4559352070⟩⟩,
        ⟨⟨false,466797622⟩,⟨false,467927724⟩⟩, ⟨⟨true,48611710⟩,⟨true,48469175⟩⟩,
        ⟨⟨false,5138685⟩,⟨false,5156875⟩⟩, ⟨⟨true,552807⟩,⟨true,550056⟩⟩,
        ⟨⟨false,59375⟩,⟨false,60245⟩⟩, ⟨⟨true,6845⟩,⟨true,6186⟩⟩,
        ⟨⟨false,481⟩,⟨false,1113⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6245033584368⟩,⟨false,6246580485362⟩⟩,
        ⟨⟨true,490841753987⟩,⟨true,490381007505⟩⟩,
        ⟨⟨false,46935742140⟩,⟨false,47002254966⟩⟩, ⟨⟨true,4592520016⟩,⟨true,4583678526⟩⟩,
        ⟨⟨false,469376934⟩,⟨false,470511137⟩⟩, ⟨⟨true,48888545⟩,⟨true,48745410⟩⟩,
        ⟨⟨false,5168613⟩,⟨false,5186892⟩⟩, ⟨⟨true,556087⟩,⟨true,553326⟩⟩,
        ⟨⟨false,59735⟩,⟨false,60604⟩⟩, ⟨⟨true,6884⟩,⟨true,6224⟩⟩,
        ⟨⟨false,485⟩,⟨false,1119⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6260765195448⟩,⟨false,6262316433876⟩⟩, [
        ⟨⟨false,6237278653724⟩,⟨false,6238845579535⟩⟩,
        ⟨⟨true,487270065296⟩,⟨true,486808138498⟩⟩,
        ⟨⟨false,46806894691⟩,⟨false,46873439541⟩⟩, ⟨⟨true,4559486326⟩,⟨true,4550652880⟩⟩,
        ⟨⟨false,467514638⟩,⟨false,468646626⟩⟩, ⟨⟨true,48552343⟩,⟨true,48409574⟩⟩,
        ⟨⟨false,5143596⟩,⟨false,5161852⟩⟩, ⟨⟨true,552419⟩,⟨true,549619⟩⟩,
        ⟨⟨false,59386⟩,⟨false,60304⟩⟩, ⟨⟨true,6861⟩,⟨true,6154⟩⟩,
        ⟨⟨false,465⟩,⟨false,1145⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6260765195448⟩,⟨false,6262316433876⟩⟩,
        ⟨⟨true,489553605977⟩,⟨true,489091808913⟩⟩,
        ⟨⟨false,47041520869⟩,⟨false,47108184382⟩⟩, ⟨⟨true,4583808615⟩,⟨true,4574949533⟩⟩,
        ⟨⟨false,470096423⟩,⟨false,471232518⟩⟩, ⟨⟨true,48828972⟩,⟨true,48685603⟩⟩,
        ⟨⟨false,5173540⟩,⟨false,5191884⟩⟩, ⟨⟨true,555698⟩,⟨true,552888⟩⟩,
        ⟨⟨false,59746⟩,⟨false,60663⟩⟩, ⟨⟨true,6900⟩,⟨true,6192⟩⟩,
        ⟨⟨false,469⟩,⟨false,1151⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6271080438584⟩,⟨false,6272634970279⟩⟩, [
        ⟨⟨false,6247545071994⟩,⟨false,6249115327297⟩⟩,
        ⟨⟨true,486271531208⟩,⟨true,485808826855⟩⟩,
        ⟨⟨false,46904212862⟩,⟨false,46970882070⟩⟩, ⟨⟨true,4549982030⟩,⟨true,4541131589⟩⟩,
        ⟨⟨false,468444765⟩,⟨false,469578889⟩⟩, ⟨⟨true,48461151⟩,⟨true,48318085⟩⟩,
        ⟨⟨false,5152534⟩,⟨false,5170868⟩⟩, ⟨⟨true,551562⟩,⟨true,548709⟩⟩,
        ⟨⟨false,59449⟩,⟨false,60415⟩⟩, ⟨⟨true,6877⟩,⟨true,6122⟩⟩,
        ⟨⟨false,449⟩,⟨false,1177⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6271080438584⟩,⟨false,6272634970279⟩⟩,
        ⟨⟨true,488550303446⟩,⟨true,488087730051⟩⟩,
        ⟨⟨false,47139305691⟩,⟨false,47206093702⟩⟩, ⟨⟨true,4574258554⟩,⟨true,4565382444⟩⟩,
        ⟨⟨false,471031046⟩,⟨false,472169286⟩⟩, ⟨⟨true,48737337⟩,⟨true,48593668⟩⟩,
        ⟨⟨false,5182524⟩,⟨false,5200943⟩⟩, ⟨⟨true,554836⟩,⟨true,551971⟩⟩,
        ⟨⟨false,59809⟩,⟨false,60774⟩⟩, ⟨⟨true,6916⟩,⟨true,6160⟩⟩,
        ⟨⟨false,453⟩,⟨false,1183⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6277788247382⟩,⟨false,6279345214823⟩⟩, [
        ⟨⟨false,6254210310255⟩,⟨false,6255783025088⟩⟩,
        ⟨⟨true,485520324777⟩,⟨true,485057048353⟩⟩,
        ⟨⟨false,46989007978⟩,⟨false,47055777105⟩⟩, ⟨⟨true,4540395755⟩,⟨true,4531529729⟩⟩,
        ⟨⟨false,469530183⟩,⟨false,470666583⟩⟩, ⟨⟨true,48338079⟩,⟨true,48194663⟩⟩,
        ⟨⟨false,5166492⟩,⟨false,5184913⟩⟩, ⟨⟨true,549996⟩,⟨true,547088⟩⟩,
        ⟨⟨false,59605⟩,⟨false,60621⟩⟩, ⟨⟨true,6880⟩,⟨true,6077⟩⟩,
        ⟨⟨false,433⟩,⟨false,1209⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6277788247382⟩,⟨false,6279345214823⟩⟩,
        ⟨⟨true,487794284200⟩,⟨true,487331139418⟩⟩,
        ⟨⟨false,47224645751⟩,⟨false,47291533857⟩⟩, ⟨⟨true,4564610480⟩,⟨true,4555718737⟩⟩,
        ⟨⟨false,472123485⟩,⟨false,473264009⟩⟩, ⟨⟨true,48613466⟩,⟨true,48469448⟩⟩,
        ⟨⟨false,5196572⟩,⟨false,5215080⟩⟩, ⟨⟨true,553259⟩,⟨true,550343⟩⟩,
        ⟨⟨false,59968⟩,⟨false,60983⟩⟩, ⟨⟨true,6919⟩,⟨true,6115⟩⟩,
        ⟨⟨false,437⟩,⟨false,1215⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5546866988609⟩,⟨false,5553559734241⟩⟩, [
        ⟨⟨false,5512109842481⟩,⟨false,5518808539723⟩⟩,
        ⟨⟨true,618389421512⟩,⟨true,617160186971⟩⟩,
        ⟨⟨false,69193016565⟩,⟨false,69385291724⟩⟩, ⟨⟨true,7795708934⟩,⟨true,7767926248⟩⟩,
        ⟨⟨false,873211973⟩,⟨false,877041178⟩⟩, ⟨⟨true,98799132⟩,⟨true,98287540⟩⟩,
        ⟨⟨false,11077269⟩,⟨false,11144161⟩⟩, ⟨⟨true,1258631⟩,⟨true,1249994⟩⟩,
        ⟨⟨false,141215⟩,⟨false,142340⟩⟩, ⟨⟨true,16134⟩,⟨true,15955⟩⟩,
        ⟨⟨false,1783⟩,⟨false,1854⟩⟩, ⟨⟨true,233⟩,⟨true,179⟩⟩], [
        ⟨⟨false,5546866988609⟩,⟨false,5553559734241⟩⟩,
        ⟨⟨true,622293888053⟩,⟨true,621062215374⟩⟩,
        ⟨⟨false,69631656864⟩,⟨false,69824559909⟩⟩, ⟨⟨true,7845193119⟩,⟨true,7817299403⟩⟩,
        ⟨⟨false,878776515⟩,⟨false,882622842⟩⟩, ⟨⟨true,99429523⟩,⟨true,98915477⟩⟩,
        ⟨⟨false,11148216⟩,⟨false,11215447⟩⟩, ⟨⟨true,1266702⟩,⟨true,1258023⟩⟩,
        ⟨⟨false,142122⟩,⟨false,143258⟩⟩, ⟨⟨true,16239⟩,⟨true,16060⟩⟩,
        ⟨⟨false,1793⟩,⟨false,1864⟩⟩, ⟨⟨true,235⟩,⟨true,179⟩⟩, ⟨⟨true,3⟩,⟨false,51⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9039118914116⟩,⟨false,9049506892719⟩⟩, [
        ⟨⟨false,8987722490656⟩,⟨false,8998123578561⟩⟩,
        ⟨⟨true,958146980935⟩,⟨true,956269165097⟩⟩,
        ⟨⟨false,102338577800⟩,⟨false,102622788376⟩⟩,
        ⟨⟨true,11053038463⟩,⟨true,11013414057⟩⟩, ⟨⟨false,1191552532⟩,⟨false,1196826297⟩⟩,
        ⟨⟨true,130248050⟩,⟨true,129566241⟩⟩, ⟨⟨false,14155736⟩,⟨false,14242239⟩⟩,
        ⟨⟨true,1564351⟩,⟨true,1553464⟩⟩, ⟨⟨false,171163⟩,⟨false,172574⟩⟩,
        ⟨⟨true,19148⟩,⟨true,18894⟩⟩, ⟨⟨false,2051⟩,⟨false,2178⟩⟩, ⟨⟨true,289⟩,⟨true,182⟩⟩], [
        ⟨⟨false,9039118914116⟩,⟨false,9049506892719⟩⟩,
        ⟨⟨true,963681437443⟩,⟨true,961800461188⟩⟩,
        ⟨⟨false,102937029539⟩,⟨false,103222080619⟩⟩,
        ⟨⟨true,11118260166⟩,⟨true,11078489695⟩⟩, ⟨⟨false,1198662543⟩,⟨false,1203958289⟩⟩,
        ⟨⟨true,131031423⟩,⟨true,130346536⟩⟩, ⟨⟨false,14241727⟩,⟨false,14328644⟩⟩,
        ⟨⟨true,1573918⟩,⟨true,1562978⟩⟩, ⟨⟨false,172219⟩,⟨false,173638⟩⟩,
        ⟨⟨true,19271⟩,⟨true,19013⟩⟩, ⟨⟨false,2061⟩,⟨false,2189⟩⟩, ⟨⟨true,291⟩,⟨true,183⟩⟩,
        ⟨⟨true,19⟩,⟨false,83⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11218349905030⟩,⟨false,11230720415549⟩⟩, [
        ⟨⟨false,11159412222681⟩,⟨false,11171801350826⟩⟩,
        ⟨⟨true,1138920650585⟩,⟨true,1136707097518⟩⟩,
        ⟨⟨false,117368020131⟩,⟨false,117694679121⟩⟩,
        ⟨⟨true,12312763210⟩,⟨true,12268361598⟩⟩, ⟨⟨false,1296592817⟩,⟨false,1302371633⟩⟩,
        ⟨⟨true,139112181⟩,⟨true,138378975⟩⟩, ⟨⟨false,14896806⟩,⟨false,14988428⟩⟩,
        ⟨⟨true,1627323⟩,⟨true,1615908⟩⟩, ⟨⟨false,176416⟩,⟨false,177919⟩⟩,
        ⟨⟨true,19624⟩,⟨true,19315⟩⟩, ⟨⟨false,2063⟩,⟨false,2240⟩⟩, ⟨⟨true,321⟩,⟨true,166⟩⟩], [
        ⟨⟨false,11218349905030⟩,⟨false,11230720415549⟩⟩,
        ⟨⟨true,1145084959415⟩,⟨true,1142868087731⟩⟩,
        ⟨⟨false,118019178248⟩,⟨false,118346743683⟩⟩,
        ⟨⟨true,12382416981⟩,⟨true,12337859271⟩⟩, ⟨⟨false,1304074687⟩,⟨false,1309876717⟩⟩,
        ⟨⟨true,139927030⟩,⟨true,139190611⟩⟩, ⟨⟨false,14985439⟩,⟨false,15077499⟩⟩,
        ⟨⟨true,1637112⟩,⟨true,1625647⟩⟩, ⟨⟨false,177490⟩,⟨false,179003⟩⟩,
        ⟨⟨true,19747⟩,⟨true,19439⟩⟩, ⟨⟨false,2073⟩,⟨false,2251⟩⟩, ⟨⟨true,323⟩,⟨true,167⟩⟩,
        ⟨⟨true,35⟩,⟨false,115⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12566197702856⟩,⟨false,12579594503852⟩⟩, [
        ⟨⟨false,12504081465462⟩,⟨false,12517500391682⟩⟩,
        ⟨⟨true,1231227660174⟩,⟨true,1228843083489⟩⟩,
        ⟨⟨false,123704608246⟩,⟨false,124050103956⟩⟩,
        ⟨⟨true,12751943704⟩,⟨true,12705741982⟩⟩, ⟨⟨false,1326889852⟩,⟨false,1332828826⟩⟩,
        ⟨⟨true,141231725⟩,⟨true,140484837⟩⟩, ⟨⟨false,15043650⟩,⟨false,15136439⟩⟩,
        ⟨⟨true,1637707⟩,⟨true,1626164⟩⟩, ⟨⟨false,177113⟩,⟨false,178670⟩⟩,
        ⟨⟨true,19699⟩,⟨true,19341⟩⟩, ⟨⟨false,2047⟩,⟨false,2272⟩⟩, ⟨⟨true,353⟩,⟨true,150⟩⟩], [
        ⟨⟨false,12566197702856⟩,⟨false,12579594503852⟩⟩,
        ⟨⟨true,1237611377616⟩,⟨true,1235223473380⟩⟩,
        ⟨⟨false,124370964121⟩,⟨false,124717384675⟩⟩,
        ⟨⟨true,12822656382⟩,⟨true,12776296023⟩⟩, ⟨⟨false,1334445388⟩,⟨false,1340407850⟩⟩,
        ⟨⟨true,142051753⟩,⟨true,141301626⟩⟩, ⟨⟨false,15132645⟩,⟨false,15225876⟩⟩,
        ⟨⟨true,1647524⟩,⟨true,1635928⟩⟩, ⟨⟨false,178189⟩,⟨false,179756⟩⟩,
        ⟨⟨true,19822⟩,⟨true,19465⟩⟩, ⟨⟨false,2057⟩,⟨false,2283⟩⟩, ⟨⟨true,355⟩,⟨true,151⟩⟩,
        ⟨⟨true,51⟩,⟨false,147⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13392460740515⟩,⟨false,13406364199997⟩⟩, [
        ⟨⟨false,13329136335595⟩,⟨false,13343063847419⟩⟩,
        ⟨⟨true,1275757243197⟩,⟨true,1273286791840⟩⟩,
        ⟨⟨false,126113252171⟩,⟨false,126466666835⟩⟩,
        ⟨⟨true,12883865286⟩,⟨true,12837048580⟩⟩, ⟨⟨false,1334088555⟩,⟨false,1340071614⟩⟩,
        ⟨⟨true,141631554⟩,⟨true,140881620⟩⟩, ⟨⟨false,15065621⟩,⟨false,15158640⟩⟩,
        ⟨⟨true,1638968⟩,⟨true,1627366⟩⟩, ⟨⟨false,177157⟩,⟨false,178765⟩⟩,
        ⟨⟨true,19731⟩,⟨true,19325⟩⟩, ⟨⟨false,2031⟩,⟨false,2304⟩⟩, ⟨⟨true,385⟩,⟨true,134⟩⟩], [
        ⟨⟨false,13392460740515⟩,⟨false,13406364199997⟩⟩,
        ⟨⟨true,1282206811026⟩,⟨true,1279733044780⟩⟩,
        ⟨⟨false,126783218912⟩,⟨false,127137562927⟩⟩,
        ⟨⟨true,12954777543⟩,⟨true,12907801652⟩⟩, ⟨⟨false,1341655116⟩,⟨false,1347661715⟩⟩,
        ⟨⟨true,142452202⟩,⟨true,141699022⟩⟩, ⟨⟨false,15154647⟩,⟨false,15248111⟩⟩,
        ⟨⟨true,1648786⟩,⟨true,1637131⟩⟩, ⟨⟨false,178234⟩,⟨false,179852⟩⟩,
        ⟨⟨true,19854⟩,⟨true,19449⟩⟩, ⟨⟨false,2041⟩,⟨false,2315⟩⟩, ⟨⟨true,387⟩,⟨true,135⟩⟩,
        ⟨⟨true,67⟩,⟨false,179⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13894497688689⟩,⟨false,13908634610511⟩⟩, [
        ⟨⟨false,13830783352264⟩,⟨false,13844945234494⟩⟩,
        ⟨⟨true,1295430054379⟩,⟨true,1292916817736⟩⟩,
        ⟨⟨false,126890353866⟩,⟨false,127246844472⟩⟩,
        ⟨⟨true,12915148832⟩,⟨true,12868151590⟩⟩, ⟨⟨false,1335346269⟩,⟨false,1341339072⟩⟩,
        ⟨⟨true,141683416⟩,⟨true,140932951⟩⟩, ⟨⟨false,15067712⟩,⟨false,15160801⟩⟩,
        ⟨⟨true,1639080⟩,⟨true,1627430⟩⟩, ⟨⟨false,177141⟩,⟨false,178797⟩⟩,
        ⟨⟨true,19763⟩,⟨true,19309⟩⟩, ⟨⟨false,2015⟩,⟨false,2336⟩⟩, ⟨⟨true,417⟩,⟨true,118⟩⟩], [
        ⟨⟨false,13894497688689⟩,⟨false,13908634610511⟩⟩,
        ⟨⟨true,1301895221700⟩,⟨true,1299378677272⟩⟩,
        ⟨⟨false,127560951698⟩,⟨false,127918372588⟩⟩,
        ⟨⟨true,12986086945⟩,⟨true,12938930424⟩⟩, ⟨⟨false,1342913896⟩,⟨false,1348930238⟩⟩,
        ⟨⟨true,142504108⟩,⟨true,141750394⟩⟩, ⟨⟨false,15156740⟩,⟨false,15250273⟩⟩,
        ⟨⟨true,1648898⟩,⟨true,1637195⟩⟩, ⟨⟨false,178218⟩,⟨false,179884⟩⟩,
        ⟨⟨true,19886⟩,⟨true,19433⟩⟩, ⟨⟨false,2025⟩,⟨false,2347⟩⟩, ⟨⟨true,419⟩,⟨true,119⟩⟩,
        ⟨⟨true,83⟩,⟨false,211⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14196835816152⟩,⟨false,14211068561439⟩⟩, [
        ⟨⟨false,14133028993302⟩,⟨false,14147287039946⟩⟩,
        ⟨⟨true,1302799213055⟩,⟨true,1300264566924⟩⟩,
        ⟨⟨false,127074436632⟩,⟨false,127431963013⟩⟩,
        ⟨⟨true,12919925064⟩,⟨true,12872887724⟩⟩, ⟨⟨false,1335470935⟩,⟨false,1341465194⟩⟩,
        ⟨⟨true,141686830⟩,⟨true,140936280⟩⟩, ⟨⟨false,15067778⟩,⟨false,15160917⟩⟩,
        ⟨⟨true,1639112⟩,⟨true,1627414⟩⟩, ⟨⟨false,177125⟩,⟨false,178829⟩⟩,
        ⟨⟨true,19795⟩,⟨true,19293⟩⟩, ⟨⟨false,1999⟩,⟨false,2368⟩⟩, ⟨⟨true,449⟩,⟨true,102⟩⟩], [
        ⟨⟨false,14196835816152⟩,⟨false,14211068561439⟩⟩,
        ⟨⟨true,1309266758029⟩,⟨true,1306728805811⟩⟩,
        ⟨⟨false,127745097098⟩,⟨false,128103553907⟩⟩,
        ⟨⟨true,12990864863⟩,⟨true,12943668243⟩⟩, ⟨⟨false,1343038608⟩,⟨false,1349056405⟩⟩,
        ⟨⟨true,142507525⟩,⟨true,141753723⟩⟩, ⟨⟨false,15156806⟩,⟨false,15250389⟩⟩,
        ⟨⟨true,1648930⟩,⟨true,1637179⟩⟩, ⟨⟨false,178202⟩,⟨false,179916⟩⟩,
        ⟨⟨true,19918⟩,⟨true,19417⟩⟩, ⟨⟨false,2009⟩,⟨false,2379⟩⟩, ⟨⟨true,451⟩,⟨true,103⟩⟩,
        ⟨⟨true,99⟩,⟨false,243⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14377299591264⟩,⟨false,14391562821638⟩⟩, [
        ⟨⟨false,14313483045640⟩,⟨false,14327771647310⟩⟩,
        ⟨⟨true,1304507544557⟩,⟨true,1301961936198⟩⟩,
        ⟨⟨false,127093694402⟩,⟨false,127451454931⟩⟩,
        ⟨⟨true,12920169888⟩,⟨true,12873128171⟩⟩, ⟨⟨false,1335474091⟩,⟨false,1341468464⟩⟩,
        ⟨⟨true,141686903⟩,⟨true,140936302⟩⟩, ⟨⟨false,15067762⟩,⟨false,15160949⟩⟩,
        ⟨⟨true,1639144⟩,⟨true,1627398⟩⟩, ⟨⟨false,177109⟩,⟨false,178861⟩⟩,
        ⟨⟨true,19827⟩,⟨true,19277⟩⟩, ⟨⟨false,1983⟩,⟨false,2400⟩⟩, ⟨⟨true,481⟩,⟨true,86⟩⟩], [
        ⟨⟨false,14377299591264⟩,⟨false,14391562821638⟩⟩,
        ⟨⟨true,1310975210853⟩,⟨true,1308426296404⟩⟩,
        ⟨⟨false,127764356465⟩,⟨false,128123047434⟩⟩,
        ⟨⟨true,12991109708⟩,⟨true,12943908712⟩⟩, ⟨⟨false,1343041764⟩,⟨false,1349059675⟩⟩,
        ⟨⟨true,142507598⟩,⟨true,141753745⟩⟩, ⟨⟨false,15156790⟩,⟨false,15250421⟩⟩,
        ⟨⟨true,1648962⟩,⟨true,1637163⟩⟩, ⟨⟨false,178186⟩,⟨false,179948⟩⟩,
        ⟨⟨true,19950⟩,⟨true,19401⟩⟩, ⟨⟨false,1993⟩,⟨false,2411⟩⟩, ⟨⟨true,483⟩,⟨true,87⟩⟩,
        ⟨⟨true,115⟩,⟨false,275⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14484056735253⟩,⟨false,14498337000059⟩⟩, [
        ⟨⟨false,14420237540068⟩,⟨false,14434543204392⟩⟩,
        ⟨⟨true,1303917717775⟩,⟨true,1301365829301⟩⟩,
        ⟨⟨false,127098926389⟩,⟨false,127456764507⟩⟩,
        ⟨⟨true,12920117631⟩,⟨true,12873074776⟩⟩, ⟨⟨false,1335474633⟩,⟨false,1341469066⟩⟩,
        ⟨⟨true,141686916⟩,⟨true,140936267⟩⟩, ⟨⟨false,15067746⟩,⟨false,15160981⟩⟩,
        ⟨⟨true,1639161⟩,⟨true,1627367⟩⟩, ⟨⟨false,177093⟩,⟨false,178893⟩⟩,
        ⟨⟨true,19844⟩,⟨true,19246⟩⟩, ⟨⟨false,1967⟩,⟨false,2432⟩⟩, ⟨⟨true,498⟩,⟨true,55⟩⟩], [
        ⟨⟨false,14484056735253⟩,⟨false,14498337000059⟩⟩,
        ⟨⟨true,1310385357531⟩,⟨true,1307830163219⟩⟩,
        ⟨⟨false,127769588736⟩,⟨false,128128357295⟩⟩,
        ⟨⟨true,12991057449⟩,⟨true,12943855314⟩⟩, ⟨⟨false,1343042306⟩,⟨false,1349060277⟩⟩,
        ⟨⟨true,142507611⟩,⟨true,141753710⟩⟩, ⟨⟨false,15156774⟩,⟨false,15250453⟩⟩,
        ⟨⟨true,1648979⟩,⟨true,1637132⟩⟩, ⟨⟨false,178170⟩,⟨false,179980⟩⟩,
        ⟨⟨true,19967⟩,⟨true,19370⟩⟩, ⟨⟨false,1977⟩,⟨false,2443⟩⟩, ⟨⟨true,500⟩,⟨true,56⟩⟩,
        ⟨⟨true,131⟩,⟨false,307⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14546647072894⟩,⟨false,14560947247222⟩⟩, [
        ⟨⟨false,14482813940090⟩,⟨false,14497139586449⟩⟩,
        ⟨⟨true,1302628837406⟩,⟨true,1300072823499⟩⟩,
        ⟨⟨false,127126646081⟩,⟨false,127484643088⟩⟩,
        ⟨⟨true,12919497583⟩,⟨true,12872449453⟩⟩, ⟨⟨false,1335488975⟩,⟨false,1341483602⟩⟩,
        ⟨⟨true,141686597⟩,⟨true,140935896⟩⟩, ⟨⟨false,15067733⟩,⟨false,15161016⟩⟩,
        ⟨⟨true,1639177⟩,⟨true,1627335⟩⟩, ⟨⟨false,177077⟩,⟨false,178925⟩⟩,
        ⟨⟨true,19860⟩,⟨true,19214⟩⟩, ⟨⟨false,1951⟩,⟨false,2464⟩⟩, ⟨⟨true,514⟩,⟨true,23⟩⟩], [
        ⟨⟨false,14546647072894⟩,⟨false,14560947247222⟩⟩,
        ⟨⟨true,1309096165360⟩,⟨true,1306536846456⟩⟩,
        ⟨⟨false,127797315653⟩,⟨false,128156243093⟩⟩,
        ⟨⟨true,12990437229⟩,⟨true,12943229820⟩⟩, ⟨⟨false,1343056652⟩,⟨false,1349074816⟩⟩,
        ⟨⟨true,142507292⟩,⟨true,141753339⟩⟩, ⟨⟨false,15156761⟩,⟨false,15250488⟩⟩,
        ⟨⟨true,1648995⟩,⟨true,1637100⟩⟩, ⟨⟨false,178154⟩,⟨false,180012⟩⟩,
        ⟨⟨true,19983⟩,⟨true,19338⟩⟩, ⟨⟨false,1961⟩,⟨false,2475⟩⟩, ⟨⟨true,516⟩,⟨true,24⟩⟩,
        ⟨⟨true,147⟩,⟨false,339⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14583018181675⟩,⟨false,14597335857973⟩⟩, [
        ⟨⟨false,14519161386873⟩,⟨false,14533504608434⟩⟩,
        ⟨⟨true,1301329376721⟩,⟨true,1298770535190⟩⟩,
        ⟨⟨false,127173788573⟩,⟨false,127531969686⟩⟩,
        ⟨⟨true,12917762493⟩,⟨true,12870704760⟩⟩, ⟨⟨false,1335553704⟩,⟨false,1341548837⟩⟩,
        ⟨⟨true,141684171⟩,⟨true,140933403⟩⟩, ⟨⟨false,15067801⟩,⟨false,15161132⟩⟩,
        ⟨⟨true,1639193⟩,⟨true,1627303⟩⟩, ⟨⟨false,177061⟩,⟨false,178957⟩⟩,
        ⟨⟨true,19876⟩,⟨true,19182⟩⟩, ⟨⟨false,1935⟩,⟨false,2496⟩⟩, ⟨⟨true,530⟩,⟨false,9⟩⟩], [
        ⟨⟨false,14583018181675⟩,⟨false,14597335857973⟩⟩,
        ⟨⟨true,1307795833860⟩,⟨true,1305233688462⟩⟩,
        ⟨⟨false,127844490646⟩,⟨false,128203602201⟩⟩,
        ⟨⟨true,12988700909⟩,⟨true,12941483895⟩⟩, ⟨⟨false,1343121428⟩,⟨false,1349140099⟩⟩,
        ⟨⟨true,142504865⟩,⟨true,141750843⟩⟩, ⟨⟨false,15156829⟩,⟨false,15250604⟩⟩,
        ⟨⟨true,1649011⟩,⟨true,1637068⟩⟩, ⟨⟨false,178138⟩,⟨false,180044⟩⟩,
        ⟨⟨true,19999⟩,⟨true,19306⟩⟩, ⟨⟨false,1945⟩,⟨false,2507⟩⟩, ⟨⟨true,532⟩,⟨false,8⟩⟩,
        ⟨⟨true,163⟩,⟨false,371⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14603966283911⟩,⟨false,14618297553494⟩⟩, [
        ⟨⟨false,14540082007423⟩,⟨false,14554438878834⟩⟩,
        ⟨⟨true,1300262698195⟩,⟨true,1297701874762⟩⟩,
        ⟨⟨false,127228571045⟩,⟨false,127586926827⟩⟩,
        ⟨⟨true,12914928355⟩,⟨true,12867857967⟩⟩, ⟨⟨false,1335701366⟩,⟨false,1341697380⟩⟩,
        ⟨⟨true,141676444⟩,⟨true,140925576⟩⟩, ⟨⟨false,15068186⟩,⟨false,15161568⟩⟩,
        ⟨⟨true,1639196⟩,⟨true,1627257⟩⟩, ⟨⟨false,177045⟩,⟨false,178989⟩⟩,
        ⟨⟨true,19892⟩,⟨true,19150⟩⟩, ⟨⟨false,1919⟩,⟨false,2528⟩⟩, ⟨⟨true,546⟩,⟨false,41⟩⟩], [
        ⟨⟨false,14603966283911⟩,⟨false,14618297553494⟩⟩,
        ⟨⟨true,1306727733641⟩,⟨true,1304163607319⟩⟩,
        ⟨⟨false,127899347197⟩,⟨false,128258633464⟩⟩,
        ⟨⟨true,12985862886⟩,⟨true,12938633207⟩⟩, ⟨⟨false,1343269295⟩,⟨false,1349288847⟩⟩,
        ⟨⟨true,142497127⟩,⟨true,141743005⟩⟩, ⟨⟨false,15157215⟩,⟨false,15251041⟩⟩,
        ⟨⟨true,1649014⟩,⟨true,1637022⟩⟩, ⟨⟨false,178122⟩,⟨false,180076⟩⟩,
        ⟨⟨true,20015⟩,⟨true,19274⟩⟩, ⟨⟨false,1929⟩,⟨false,2539⟩⟩, ⟨⟨true,548⟩,⟨false,40⟩⟩,
        ⟨⟨true,179⟩,⟨false,403⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14615924646704⟩,⟨false,14630265736350⟩⟩, [
        ⟨⟨false,14552013943924⟩,⟨false,14566380672325⟩⟩,
        ⟨⟨true,1299471577519⟩,⟨true,1296909334123⟩⟩,
        ⟨⟨false,127281251997⟩,⟨false,127639758552⟩⟩,
        ⟨⟨true,12911404938⟩,⟨true,12864320693⟩⟩, ⟨⟨false,1335938037⟩,⟨false,1341935258⟩⟩,
        ⟨⟨true,141660501⟩,⟨true,140909489⟩⟩, ⟨⟨false,15069244⟩,⟨false,15162681⟩⟩,
        ⟨⟨true,1639146⟩,⟨true,1627159⟩⟩, ⟨⟨false,177029⟩,⟨false,179021⟩⟩,
        ⟨⟨true,19908⟩,⟨true,19118⟩⟩, ⟨⟨false,1903⟩,⟨false,2560⟩⟩, ⟨⟨true,562⟩,⟨false,73⟩⟩], [
        ⟨⟨false,14615924646704⟩,⟨false,14630265736350⟩⟩,
        ⟨⟨true,1305934845469⟩,⟨true,1303369299830⟩⟩,
        ⟨⟨false,127952146873⟩,⟨false,128311584007⟩⟩,
        ⟨⟨true,12982331458⟩,⟨true,12935087907⟩⟩, ⟨⟨false,1343506510⟩,⟨false,1349527268⟩⟩,
        ⟨⟨true,142481145⟩,⟨true,141726879⟩⟩, ⟨⟨false,15158275⟩,⟨false,15252158⟩⟩,
        ⟨⟨true,1648964⟩,⟨true,1636924⟩⟩, ⟨⟨false,178106⟩,⟨false,180108⟩⟩,
        ⟨⟨true,20031⟩,⟨true,19242⟩⟩, ⟨⟨false,1913⟩,⟨false,2571⟩⟩, ⟨⟨true,564⟩,⟨false,72⟩⟩,
        ⟨⟨true,195⟩,⟨false,435⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14622690734980⟩,⟨false,14637038577614⟩⟩, [
        ⟨⟨false,14558757382919⟩,⟨false,14573130884861⟩⟩,
        ⟨⟨true,1298920650416⟩,⟨true,1296357394658⟩⟩,
        ⟨⟨false,127326392007⟩,⟨false,127685021265⟩⟩,
        ⟨⟨true,12907695692⟩,⟨true,12860597904⟩⟩, ⟨⟨false,1336243713⟩,⟨false,1342242354⟩⟩,
        ⟨⟨true,141635258⟩,⟨true,140884064⟩⟩, ⟨⟨false,15071314⟩,⟨false,15164813⟩⟩,
        ⟨⟨true,1638995⟩,⟨true,1626959⟩⟩, ⟨⟨false,177019⟩,⟨false,179059⟩⟩,
        ⟨⟨true,19924⟩,⟨true,19086⟩⟩, ⟨⟨false,1887⟩,⟨false,2592⟩⟩, ⟨⟨true,578⟩,⟨false,105⟩⟩], [
        ⟨⟨false,14622690734980⟩,⟨false,14637038577614⟩⟩,
        ⟨⟨true,1305382057161⟩,⟨true,1302815499222⟩⟩,
        ⟨⟨false,127997440267⟩,⟨false,128357000249⟩⟩,
        ⟨⟨true,12978609533⟩,⟨true,12931352415⟩⟩, ⟨⟨false,1343813240⟩,⟨false,1349835419⟩⟩,
        ⟨⟨true,142455815⟩,⟨true,141701364⟩⟩, ⟨⟨false,15160352⟩,⟨false,15254296⟩⟩,
        ⟨⟨true,1648812⟩,⟨true,1636724⟩⟩, ⟨⟨false,178096⟩,⟨false,180146⟩⟩,
        ⟨⟨true,20047⟩,⟨true,19210⟩⟩, ⟨⟨false,1897⟩,⟨false,2603⟩⟩, ⟨⟨true,580⟩,⟨false,104⟩⟩,
        ⟨⟨true,211⟩,⟨false,467⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14626485129524⟩,⟨false,14640837447773⟩⟩, [
        ⟨⟨false,14562533839352⟩,⟨false,14576911826142⟩⟩,
        ⟨⟨true,1298553681258⟩,⟨true,1295989717099⟩⟩,
        ⟨⟨false,127362125399⟩,⟨false,127720850813⟩⟩,
        ⟨⟨true,12904209026⟩,⟨true,12857098966⟩⟩, ⟨⟨false,1336584623⟩,⟨false,1342584767⟩⟩,
        ⟨⟨true,141601877⟩,⟨true,140850464⟩⟩, ⟨⟨false,15074570⟩,⟨false,15168137⟩⟩,
        ⟨⟨true,1638696⟩,⟨true,1626611⟩⟩, ⟨⟨false,177027⟩,⟨false,179115⟩⟩,
        ⟨⟨true,19940⟩,⟨true,19054⟩⟩, ⟨⟨false,1871⟩,⟨false,2624⟩⟩, ⟨⟨true,594⟩,⟨false,137⟩⟩], [
        ⟨⟨false,14626485129524⟩,⟨false,14640837447773⟩⟩,
        ⟨⟨true,1305013337635⟩,⟨true,1302446070846⟩⟩,
        ⟨⟨false,128033344810⟩,⟨false,128393001134⟩⟩,
        ⟨⟨true,12975106098⟩,⟨true,12927836676⟩⟩, ⟨⟨false,1344155799⟩,⟨false,1350179485⟩⟩,
        ⟨⟨true,142422270⟩,⟨true,141667604⟩⟩, ⟨⟨false,15163624⟩,⟨false,15257635⟩⟩,
        ⟨⟨true,1648512⟩,⟨true,1636373⟩⟩, ⟨⟨false,178104⟩,⟨false,180202⟩⟩,
        ⟨⟨true,20063⟩,⟨true,19178⟩⟩, ⟨⟨false,1881⟩,⟨false,2635⟩⟩, ⟨⟨true,596⟩,⟨false,136⟩⟩,
        ⟨⟨true,227⟩,⟨false,499⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14628594176274⟩,⟨false,14642949374635⟩⟩, [
        ⟨⟨false,14564629488199⟩,⟨false,14579010357452⟩⟩,
        ⟨⟨true,1298317447290⟩,⟨true,1295752997983⟩⟩,
        ⟨⟨false,127388796518⟩,⟨false,127747595157⟩⟩,
        ⟨⟨true,12901193165⟩,⟨true,12854072612⟩⟩, ⟨⟨false,1336926163⟩,⟨false,1342927782⟩⟩,
        ⟨⟨true,141563158⟩,⟨true,140811504⟩⟩, ⟨⟨false,15078947⟩,⟨false,15172588⟩⟩,
        ⟨⟨true,1638220⟩,⟨true,1626083⟩⟩, ⟨⟨false,177060⟩,⟨false,179196⟩⟩,
        ⟨⟨true,19956⟩,⟨true,19022⟩⟩, ⟨⟨false,1855⟩,⟨false,2656⟩⟩, ⟨⟨true,610⟩,⟨false,169⟩⟩], [
        ⟨⟨false,14628594176274⟩,⟨false,14642949374635⟩⟩,
        ⟨⟨true,1304775588652⟩,⟨true,1302207835913⟩⟩,
        ⟨⟨false,128060187514⟩,⟨false,128419917271⟩⟩,
        ⟨⟨true,12972070774⟩,⟨true,12924790821⟩⟩, ⟨⟨false,1344499549⟩,⟨false,1350524716⟩⟩,
        ⟨⟨true,142383297⟩,⟨true,141628394⟩⟩, ⟨⟨false,15168031⟩,⟨false,15262115⟩⟩,
        ⟨⟨true,1648032⟩,⟨true,1635841⟩⟩, ⟨⟨false,178137⟩,⟨false,180284⟩⟩,
        ⟨⟨true,20079⟩,⟨true,19146⟩⟩, ⟨⟨false,1865⟩,⟨false,2667⟩⟩, ⟨⟨true,612⟩,⟨false,168⟩⟩,
        ⟨⟨true,243⟩,⟨false,531⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,461402200942⟩,⟨true,451585132837⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,461402200942⟩,⟨true,451585132837⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z32B1
