import Discharge.CalEarly.P3Z31D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z31B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z31D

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

private def midA : Iv := ⟨⟨false,22462840667567⟩,⟨false,22464879097045⟩⟩
private def halfA : Iv := ⟨⟨false,4008217895320⟩,⟨false,4008281151236⟩⟩
private def midB : Iv := ⟨⟨false,30621556895652⟩,⟨false,30622607738349⟩⟩
private def halfB : Iv := ⟨⟨false,4149447490067⟩,⟨false,4150498332764⟩⟩
private def midDiff : Iv := ⟨⟨true,8158716228086⟩,⟨true,8157728641301⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134976223445⟩,⟨true,4134923894340⟩⟩,
    ⟨⟨false,131947772914⟩,⟨false,131948697811⟩⟩, ⟨⟨false,1169853941⟩,⟨false,1169944799⟩⟩,
    ⟨⟨true,13625592⟩,⟨true,13625464⟩⟩, ⟨⟨true,1038396⟩,⟨true,1038303⟩⟩,
    ⟨⟨false,10973⟩,⟨false,10977⟩⟩, ⟨⟨false,1340⟩,⟨false,1344⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134921985683⟩,⟨false,4134978168022⟩⟩,
    ⟨⟨false,131998243432⟩,⟨false,132034252874⟩⟩, ⟨⟨false,1459160054⟩,⟨false,1459830130⟩⟩,
    ⟨⟨true,12490338⟩,⟨true,12477722⟩⟩, ⟨⟨true,1313430⟩,⟨true,1312162⟩⟩,
    ⟨⟨false,5651⟩,⟨false,5674⟩⟩, ⟨⟨false,2023⟩,⟨false,2031⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1782998879774⟩,⟨false,1783582901625⟩⟩, [
        ⟨⟨false,1771814021748⟩,⟨false,1772403316614⟩⟩,
        ⟨⟨true,198705291814⟩,⟨true,198548095884⟩⟩,
        ⟨⟨false,22279747641⟩,⟨false,22307843670⟩⟩, ⟨⟨true,2507853465⟩,⟨true,2503495652⟩⟩,
        ⟨⟨false,281688814⟩,⟨false,282317210⟩⟩, ⟨⟨true,31824140⟩,⟨true,31737426⟩⟩,
        ⟨⟨false,3580504⟩,⟨false,3592148⟩⟩, ⟨⟨true,406009⟩,⟨true,404453⟩⟩,
        ⟨⟨false,45732⟩,⟨false,45961⟩⟩, ⟨⟨true,5230⟩,⟨true,5157⟩⟩,
        ⟨⟨false,562⟩,⟨false,615⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1782998879774⟩,⟨false,1783582901625⟩⟩,
        ⟨⟨true,199962115093⟩,⟨true,199804908459⟩⟩,
        ⟨⟨false,22421163067⟩,⟨false,22449329605⟩⟩, ⟨⟨true,2523802563⟩,⟨true,2519428839⟩⟩,
        ⟨⟨false,283486363⟩,⟨false,284117469⟩⟩, ⟨⟨true,32027608⟩,⟨true,31940485⟩⟩,
        ⟨⟨false,3603470⟩,⟨false,3615175⟩⟩, ⟨⟨true,408617⟩,⟨true,407052⟩⟩,
        ⟨⟨false,46025⟩,⟨false,46257⟩⟩, ⟨⟨true,5264⟩,⟨true,5191⟩⟩,
        ⟨⟨false,567⟩,⟨false,621⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3085483662711⟩,⟨false,3086444902901⟩⟩, [
        ⟨⟨false,3068099441957⟩,⟨false,3069069809810⟩⟩,
        ⟨⟨true,325254877787⟩,⟨true,324993876693⟩⟩,
        ⟨⟨false,34636463623⟩,⟨false,34681380281⟩⟩, ⟨⟨true,3719900496⟩,⟨true,3713225997⟩⟩,
        ⟨⟨false,400334244⟩,⟨false,401257192⟩⟩, ⟨⟨true,43516661⟩,⟨true,43394208⟩⟩,
        ⟨⟨false,4727744⟩,⟨false,4743616⟩⟩, ⟨⟨true,519614⟩,⟨true,517541⟩⟩,
        ⟨⟨false,56880⟩,⟨false,57207⟩⟩, ⟨⟨true,6366⟩,⟨true,6238⟩⟩,
        ⟨⟨false,647⟩,⟨false,751⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3085483662711⟩,⟨false,3086444902901⟩⟩,
        ⟨⟨true,327118586495⟩,⟨true,326857615460⟩⟩,
        ⟨⟨false,34837404367⟩,⟨false,34882421332⟩⟩, ⟨⟨true,3741704271⟩,⟨true,3735007528⟩⟩,
        ⟨⟨false,402707390⟩,⟨false,403634010⟩⟩, ⟨⟨true,43777007⟩,⟨true,43654012⟩⟩,
        ⟨⟨false,4756314⟩,⟨false,4772267⟩⟩, ⟨⟨true,522777⟩,⟨true,520694⟩⟩,
        ⟨⟨false,57229⟩,⟨false,57557⟩⟩, ⟨⟨true,6406⟩,⟨true,6277⟩⟩,
        ⟨⟨false,652⟩,⟨false,758⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4029087019123⟩,⟨false,4030285788016⟩⟩, [
        ⟨⟨false,4008449116281⟩,⟨false,4009659652902⟩⟩,
        ⟨⟨true,403335192516⟩,⟨true,403005957528⟩⟩,
        ⟨⟨false,41124947741⟩,⟨false,41179675179⟩⟩, ⟨⟨true,4262099791⟩,⟨true,4254252489⟩⟩,
        ⟨⟨false,445558312⟩,⟨false,446609805⟩⟩, ⟨⟨true,47319520⟩,⟨true,47183643⟩⟩,
        ⟨⟨false,5046011⟩,⟨false,5063266⟩⟩, ⟨⟨true,546558⟩,⟨true,544321⟩⟩,
        ⟨⟨false,59117⟩,⟨false,59504⟩⟩, ⟨⟨true,6583⟩,⟨true,6404⟩⟩,
        ⟨⟨false,639⟩,⟨false,792⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4029087019123⟩,⟨false,4030285788016⟩⟩,
        ⟨⟨true,405470161757⟩,⟨true,405140998560⟩⟩,
        ⟨⟨false,41348566637⟩,⟨false,41403406216⟩⟩, ⟨⟨true,4285806155⟩,⟨true,4277934297⟩⟩,
        ⟨⟨false,448091064⟩,⟨false,449146541⟩⟩, ⟨⟨true,47593338⟩,⟨true,47456884⟩⟩,
        ⟨⟨false,5075715⟩,⟨false,5093054⟩⟩, ⟨⟨true,549817⟩,⟨true,547567⟩⟩,
        ⟨⟨false,59477⟩,⟨false,59861⟩⟩, ⟨⟨true,6623⟩,⟨true,6443⟩⟩,
        ⟨⟨false,644⟩,⟨false,799⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4707043046803⟩,⟨false,4708386818752⟩⟩, [
        ⟨⟨false,4684817082306⟩,⟨false,4686174314471⟩⟩,
        ⟨⟨true,449580999498⟩,⟨true,449206987610⟩⟩,
        ⟨⟨false,44292836757⟩,⟨false,44353099776⟩⟩, ⟨⟨true,4480681583⟩,⟨true,4472277898⟩⟩,
        ⟨⟨false,460618332⟩,⟨false,461720800⟩⟩, ⟨⟨true,48367923⟩,⟨true,48227586⟩⟩,
        ⟨⟨false,5118610⟩,⟨false,5136270⟩⟩, ⟨⟨true,551679⟩,⟨true,549368⟩⟩,
        ⟨⟨false,59447⟩,⟨false,59885⟩⟩, ⟨⟨true,6632⟩,⟨true,6405⟩⟩,
        ⟨⟨false,623⟩,⟨false,824⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4707043046803⟩,⟨false,4708386818752⟩⟩,
        ⟨⟨true,451825237313⟩,⟨true,451451325291⟩⟩,
        ⟨⟨false,44524005326⟩,⟨false,44584384845⟩⟩, ⟨⟨true,4504912041⟩,⟨true,4496483052⟩⟩,
        ⟨⟨false,463187489⟩,⟨false,464294021⟩⟩, ⟨⟨true,48644290⟩,⟨true,48503368⟩⟩,
        ⟨⟨false,5148494⟩,⟨false,5166237⟩⟩, ⟨⟨true,554949⟩,⟨true,552625⟩⟩,
        ⟨⟨false,59808⟩,⟨false,60244⟩⟩, ⟨⟨true,6672⟩,⟨true,6444⟩⟩,
        ⟨⟨false,628⟩,⟨false,831⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5190111643190⟩,⟨false,5191540477202⟩⟩, [
        ⟨⟨false,5167187053275⟩,⟨false,5168630349655⟩⟩,
        ⟨⟨true,475458464973⟩,⟨true,475055047655⟩⟩,
        ⟨⟨false,45686562541⟩,⟨false,45749803582⟩⟩, ⟨⟨true,4556527088⟩,⟨true,4547883252⟩⟩,
        ⟨⟨false,464743682⟩,⟨false,465863738⟩⟩, ⟨⟨true,48595518⟩,⟨true,48453932⟩⟩,
        ⟨⟨false,5131078⟩,⟨false,5148859⟩⟩, ⟨⟨true,552400⟩,⟨true,550037⟩⟩,
        ⟨⟨false,59461⟩,⟨false,59948⟩⟩, ⟨⟨true,6664⟩,⟨true,6389⟩⟩,
        ⟨⟨false,607⟩,⟨false,856⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5190111643190⟩,⟨false,5191540477202⟩⟩,
        ⟨⟨true,477740586579⟩,⟨true,477337283674⟩⟩,
        ⟨⟨false,45919799015⟩,⟨false,45983158014⟩⟩, ⟨⟨true,4580871221⟩,⟨true,4572201876⟩⟩,
        ⟨⟨false,467319098⟩,⟨false,468443238⟩⟩, ⟨⟨true,48872232⟩,⟨true,48730058⟩⟩,
        ⟨⟨false,5160984⟩,⟨false,5178844⟩⟩, ⟨⟨true,555672⟩,⟨true,553294⟩⟩,
        ⟨⟨false,59822⟩,⟨false,60307⟩⟩, ⟨⟨true,6704⟩,⟨true,6428⟩⟩,
        ⟨⟨false,612⟩,⟨false,863⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5531470608720⟩,⟨false,5532946665638⟩⟩, [
        ⟨⟨false,5508285507407⟩,⟨false,5509776557794⟩⟩,
        ⟨⟨true,488710819298⟩,⟨true,488288014209⟩⟩,
        ⟨⟨false,46206104214⟩,⟨false,46270830091⟩⟩, ⟨⟨true,4577247068⟩,⟨true,4568514110⟩⟩,
        ⟨⟨false,465571704⟩,⟨false,466696636⟩⟩, ⟨⟨true,48629348⟩,⟨true,48487482⟩⟩,
        ⟨⟨false,5132429⟩,⟨false,5150267⟩⟩, ⟨⟨true,552481⟩,⟨true,550069⟩⟩,
        ⟨⟨false,59445⟩,⟨false,59980⟩⟩, ⟨⟨true,6696⟩,⟨true,6373⟩⟩,
        ⟨⟨false,591⟩,⟨false,888⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5531470608720⟩,⟨false,5532946665638⟩⟩,
        ⟨⟨true,491003279995⟩,⟨true,490580594942⟩⟩,
        ⟨⟨false,46439755876⟩,⟨false,46504600135⟩⟩, ⟨⟨true,4601608070⟩,⟨true,4592849567⟩⟩,
        ⟨⟨false,468147807⟩,⟨false,469276828⟩⟩, ⟨⟨true,48906091⟩,⟨true,48763636⟩⟩,
        ⟨⟨false,5162336⟩,⟨false,5180253⟩⟩, ⟨⟨true,555753⟩,⟨true,553326⟩⟩,
        ⟨⟨false,59806⟩,⟨false,60339⟩⟩, ⟨⟨true,6736⟩,⟨true,6412⟩⟩,
        ⟨⟨false,596⟩,⟨false,895⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5770696978697⟩,⟨false,5772197110340⟩⟩, [
        ⟨⟨false,5747440894955⟩,⟨false,5748956250926⟩⟩,
        ⟨⟨true,494448308942⟩,⟨true,494012626666⟩⟩,
        ⟨⟨false,46347495020⟩,⟨false,46412860383⟩⟩, ⟨⟨true,4580862792⟩,⟨true,4572104961⟩⟩,
        ⟨⟨false,465665110⟩,⟨false,466790959⟩⟩, ⟨⟨true,48631879⟩,⟨true,48489942⟩⟩,
        ⟨⟨false,5132472⟩,⟨false,5150358⟩⟩, ⟨⟨true,552513⟩,⟨true,550053⟩⟩,
        ⟨⟨false,59429⟩,⟨false,60012⟩⟩, ⟨⟨true,6728⟩,⟨true,6357⟩⟩,
        ⟨⟨false,575⟩,⟨false,920⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5770696978697⟩,⟨false,5772197110340⟩⟩,
        ⟨⟨true,496742570955⟩,⟨true,496307009982⟩⟩,
        ⟨⟨false,46581193571⟩,⟨false,46646677414⟩⟩, ⟨⟨true,4605225046⟩,⟨true,4596441660⟩⟩,
        ⟨⟨false,468241246⟩,⟨false,469371185⟩⟩, ⟨⟨true,48908623⟩,⟨true,48766096⟩⟩,
        ⟨⟨false,5162379⟩,⟨false,5180344⟩⟩, ⟨⟨true,555785⟩,⟨true,553310⟩⟩,
        ⟨⟨false,59790⟩,⟨false,60371⟩⟩, ⟨⟨true,6768⟩,⟨true,6396⟩⟩,
        ⟨⟨false,580⟩,⟨false,927⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5936962429627⟩,⟨false,5938473032701⟩⟩, [
        ⟨⟨false,5913697993962⟩,⟨false,5915223875748⟩⟩,
        ⟨⟨true,495955086439⟩,⟨true,495510761859⟩⟩,
        ⟨⟨false,46364053486⟩,⟨false,46429599553⟩⟩, ⟨⟨true,4581068711⟩,⟨true,4572307546⟩⟩,
        ⟨⟨false,465667719⟩,⟨false,466793663⟩⟩, ⟨⟨true,48631942⟩,⟨true,48489957⟩⟩,
        ⟨⟨false,5132456⟩,⟨false,5150390⟩⟩, ⟨⟨true,552545⟩,⟨true,550037⟩⟩,
        ⟨⟨false,59413⟩,⟨false,60044⟩⟩, ⟨⟨true,6760⟩,⟨true,6341⟩⟩,
        ⟨⟨false,559⟩,⟨false,952⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5936962429627⟩,⟨false,5938473032701⟩⟩,
        ⟨⟨true,498249450586⟩,⟨true,497805247296⟩⟩,
        ⟨⟨false,46597753360⟩,⟨false,46663417920⟩⟩, ⟨⟨true,4605430985⟩,⟨true,4596644265⟩⟩,
        ⟨⟨false,468243855⟩,⟨false,469373889⟩⟩, ⟨⟨true,48908686⟩,⟨true,48766111⟩⟩,
        ⟨⟨false,5162363⟩,⟨false,5180376⟩⟩, ⟨⟨true,555817⟩,⟨true,553294⟩⟩,
        ⟨⟨false,59774⟩,⟨false,60403⟩⟩, ⟨⟨true,6800⟩,⟨true,6380⟩⟩,
        ⟨⟨false,564⟩,⟨false,959⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6051561770178⟩,⟨false,6053079548864⟩⟩, [
        ⟨⟨false,6028294220283⟩,⟨false,6029827305096⟩⟩,
        ⟨⟨true,495275459477⟩,⟨true,494825248836⟩⟩,
        ⟨⟨false,46370214757⟩,⟨false,46435840062⟩⟩, ⟨⟨true,4581005719⟩,⟨true,4572243350⟩⟩,
        ⟨⟨false,465668390⟩,⟨false,466794397⟩⟩, ⟨⟨true,48631955⟩,⟨true,48489922⟩⟩,
        ⟨⟨false,5132440⟩,⟨false,5150422⟩⟩, ⟨⟨true,552562⟩,⟨true,550006⟩⟩,
        ⟨⟨false,59397⟩,⟨false,60076⟩⟩, ⟨⟨true,6777⟩,⟨true,6310⟩⟩,
        ⟨⟨false,543⟩,⟨false,984⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6051561770178⟩,⟨false,6053079548864⟩⟩,
        ⟨⟨true,497569791688⟩,⟨true,497119702616⟩⟩,
        ⟨⟨false,46603914978⟩,⟨false,46669658779⟩⟩, ⟨⟨true,4605367989⟩,⟨true,4596580066⟩⟩,
        ⟨⟨false,468244526⟩,⟨false,469374623⟩⟩, ⟨⟨true,48908699⟩,⟨true,48766076⟩⟩,
        ⟨⟨false,5162347⟩,⟨false,5180408⟩⟩, ⟨⟨true,555834⟩,⟨true,553263⟩⟩,
        ⟨⟨false,59758⟩,⟨false,60435⟩⟩, ⟨⟨true,6817⟩,⟨true,6349⟩⟩,
        ⟨⟨false,548⟩,⟨false,991⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6129895401689⟩,⟨false,6131421374786⟩⟩, [
        ⟨⟨false,6106609780125⟩,⟨false,6108151136911⟩⟩,
        ⟨⟨true,493631588161⟩,⟨true,493177303561⟩⟩,
        ⟨⟨false,46406194561⟩,⟨false,46471982164⟩⟩, ⟨⟨true,4580188001⟩,⟨true,4571419959⟩⟩,
        ⟨⟨false,465687586⟩,⟨false,466813798⟩⟩, ⟨⟨true,48631513⟩,⟨true,48489430⟩⟩,
        ⟨⟨false,5132430⟩,⟨false,5150460⟩⟩, ⟨⟨true,552578⟩,⟨true,549974⟩⟩,
        ⟨⟨false,59381⟩,⟨false,60108⟩⟩, ⟨⟨true,6793⟩,⟨true,6278⟩⟩,
        ⟨⟨false,527⟩,⟨false,1016⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6129895401689⟩,⟨false,6131421374786⟩⟩,
        ⟨⟨true,495925509524⟩,⟨true,495471347524⟩⟩,
        ⟨⟨false,46639904432⟩,⟨false,46705810533⟩⟩, ⟨⟨true,4604550037⟩,⟨true,4595756439⟩⟩,
        ⟨⟨false,468263728⟩,⟨false,469394030⟩⟩, ⟨⟨true,48908257⟩,⟨true,48765584⟩⟩,
        ⟨⟨false,5162337⟩,⟨false,5180446⟩⟩, ⟨⟨true,555850⟩,⟨true,553231⟩⟩,
        ⟨⟨false,59742⟩,⟨false,60467⟩⟩, ⟨⟨true,6833⟩,⟨true,6317⟩⟩,
        ⟨⟨false,532⟩,⟨false,1023⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6182997241841⟩,⟨false,6184531016329⟩⟩, [
        ⟨⟨false,6159676401961⟩,⟨false,6161225650581⟩⟩,
        ⟨⟨true,491715039801⟩,⟨true,491257897858⟩⟩,
        ⟨⟨false,46476418472⟩,⟨false,46542401366⟩⟩, ⟨⟨true,4577578603⟩,⟨true,4568799912⟩⟩,
        ⟨⟨false,465785830⟩,⟨false,466912627⟩⟩, ⟨⟨true,48627789⟩,⟨true,48485634⟩⟩,
        ⟨⟨false,5132551⟩,⟨false,5150629⟩⟩, ⟨⟨true,552594⟩,⟨true,549942⟩⟩,
        ⟨⟨false,59365⟩,⟨false,60140⟩⟩, ⟨⟨true,6809⟩,⟨true,6246⟩⟩,
        ⟨⟨false,511⟩,⟨false,1048⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6182997241841⟩,⟨false,6184531016329⟩⟩,
        ⟨⟨true,494007652502⟩,⟨true,493550634821⟩⟩,
        ⟨⟨false,46710177633⟩,⟨false,46776279018⟩⟩, ⟨⟨true,4601938759⟩,⟨true,4593134508⟩⟩,
        ⟨⟨false,468362045⟩,⟨false,469492932⟩⟩, ⟨⟨true,48904529⟩,⟨true,48761784⟩⟩,
        ⟨⟨false,5162458⟩,⟨false,5180615⟩⟩, ⟨⟨true,555866⟩,⟨true,553199⟩⟩,
        ⟨⟨false,59726⟩,⟨false,60499⟩⟩, ⟨⟨true,6849⟩,⟨true,6285⟩⟩,
        ⟨⟨false,516⟩,⟨false,1055⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6218697063676⟩,⟨false,6220237604314⟩⟩, [
        ⟨⟨false,6195328836470⟩,⟨false,6196884934889⟩⟩,
        ⟨⟨true,489885835671⟩,⟨true,489426666712⟩⟩,
        ⟨⟨false,46570947681⟩,⟨false,46637124918⟩⟩, ⟨⟨true,4572658328⟩,⟨true,4563865129⟩⟩,
        ⟨⟨false,466043717⟩,⟨false,467171546⟩⟩, ⟨⟨true,48614201⟩,⟨true,48471932⟩⟩,
        ⟨⟨false,5133250⟩,⟨false,5151378⟩⟩, ⟨⟨true,552579⟩,⟨true,549879⟩⟩,
        ⟨⟨false,59349⟩,⟨false,60172⟩⟩, ⟨⟨true,6825⟩,⟨true,6214⟩⟩,
        ⟨⟨false,495⟩,⟨false,1080⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6218697063676⟩,⟨false,6220237604314⟩⟩,
        ⟨⟨true,492175981942⟩,⟨true,491716939166⟩⟩,
        ⟨⟨false,46804836131⟩,⟨false,46871131866⟩⟩, ⟨⟨true,4597011656⟩,⟨true,4588192895⟩⟩,
        ⟨⟨false,468620294⟩,⟨false,469752214⟩⟩, ⟨⟨true,48890923⟩,⟨true,48748064⟩⟩,
        ⟨⟨false,5163158⟩,⟨false,5181367⟩⟩, ⟨⟨true,555851⟩,⟨true,553136⟩⟩,
        ⟨⟨false,59710⟩,⟨false,60531⟩⟩, ⟨⟨true,6865⟩,⟨true,6253⟩⟩,
        ⟨⟨false,500⟩,⟨false,1087⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6242499296168⟩,⟨false,6244045369739⟩⟩, [
        ⟨⟨false,6219078093945⟩,⟨false,6220639793819⟩⟩,
        ⟨⟨true,488305045160⟩,⟨true,487844425862⟩⟩,
        ⟨⟨false,46676621382⟩,⟨false,46742974519⟩⟩, ⟨⟨true,4565563485⟩,⟨true,4556753412⟩⟩,
        ⟨⟨false,466522091⟩,⟨false,467651423⟩⟩, ⟨⟨true,48581832⟩,⟨true,48439394⟩⟩,
        ⟨⟨false,5135429⟩,⟨false,5153615⟩⟩, ⟨⟨true,552452⟩,⟨true,549704⟩⟩,
        ⟨⟨false,59335⟩,⟨false,60206⟩⟩, ⟨⟨true,6841⟩,⟨true,6182⟩⟩,
        ⟨⟨false,479⟩,⟨false,1112⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6242499296168⟩,⟨false,6244045369739⟩⟩,
        ⟨⟨true,490591634830⟩,⟨true,490131143523⟩⟩,
        ⟨⟨false,46910749650⟩,⟨false,46977221324⟩⟩, ⟨⟨true,4589900576⟩,⟨true,4581064927⟩⟩,
        ⟨⟨false,469099771⟩,⟨false,470233198⟩⟩, ⟨⟨true,48858478⟩,⟨true,48715450⟩⟩,
        ⟨⟨false,5165340⟩,⟨false,5183608⟩⟩, ⟨⟨true,555724⟩,⟨true,552961⟩⟩,
        ⟨⟨false,59696⟩,⟨false,60565⟩⟩, ⟨⟨true,6881⟩,⟨true,6221⟩⟩,
        ⟨⟨false,484⟩,⟨false,1119⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6258237838367⟩,⟨false,6259788250901⟩⟩, [
        ⟨⟨false,6234763751301⟩,⟨false,6236329841729⟩⟩,
        ⟨⟨true,487020700798⟩,⟨true,486559028898⟩⟩,
        ⟨⟨false,46782084399⟩,⟨false,46848588187⟩⟩, ⟨⟨true,4556878363⟩,⟨true,4548050714⟩⟩,
        ⟨⟨false,467239386⟩,⟨false,468370605⟩⟩, ⟨⟨true,48522443⟩,⟨true,48379772⟩⟩,
        ⟨⟨false,5140341⟩,⟨false,5158592⟩⟩, ⟨⟨true,552064⟩,⟨true,549267⟩⟩,
        ⟨⟨false,59346⟩,⟨false,60265⟩⟩, ⟨⟨true,6857⟩,⟨true,6150⟩⟩,
        ⟨⟨false,463⟩,⟨false,1144⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6258237838367⟩,⟨false,6259788250901⟩⟩,
        ⟨⟨true,489302935234⟩,⟨true,488841392996⟩⟩,
        ⟨⟨false,47016572360⟩,⟨false,47083194775⟩⟩, ⟨⟨true,4581185661⟩,⟨true,4572332414⟩⟩,
        ⟨⟨false,469819540⟩,⟨false,470954858⟩⟩, ⟨⟨true,48798884⟩,⟨true,48655620⟩⟩,
        ⟨⟨false,5170268⟩,⟨false,5188602⟩⟩, ⟨⟨true,555335⟩,⟨true,552523⟩⟩,
        ⟨⟨false,59707⟩,⟨false,60624⟩⟩, ⟨⟨true,6897⟩,⟨true,6189⟩⟩,
        ⟨⟨false,468⟩,⟨false,1151⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6268558474754⟩,⟨false,6270112182026⟩⟩, [
        ⟨⟨false,6245035538584⟩,⟨false,6246604959985⟩⟩,
        ⟨⟨true,486021657665⟩,⟨true,485559207889⟩⟩,
        ⟨⟨false,46879450897⟩,⟨false,46946079095⟩⟩, ⟨⟨true,4547369472⟩,⟨true,4538524822⟩⟩,
        ⟨⟨false,468169948⟩,⟨false,469303306⟩⟩, ⟨⟨true,48431211⟩,⟨true,48288242⟩⟩,
        ⟨⟨false,5149283⟩,⟨false,5167611⟩⟩, ⟨⟨true,551207⟩,⟨true,548357⟩⟩,
        ⟨⟨false,59409⟩,⟨false,60376⟩⟩, ⟨⟨true,6873⟩,⟨true,6118⟩⟩,
        ⟨⟨false,447⟩,⟨false,1176⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6268558474754⟩,⟨false,6270112182026⟩⟩,
        ⟨⟨true,488299121354⟩,⟨true,487836802464⟩⟩,
        ⟨⟨false,47114405728⟩,⟨false,47181152691⟩⟩, ⟨⟨true,4571630985⟩,⟨true,4562760705⟩⟩,
        ⟨⟨false,470754604⟩,⟨false,471892063⟩⟩, ⟨⟨true,48707207⟩,⟨true,48563645⟩⟩,
        ⟨⟨false,5179254⟩,⟨false,5197666⟩⟩, ⟨⟨true,554473⟩,⟨true,551606⟩⟩,
        ⟨⟨false,59770⟩,⟨false,60735⟩⟩, ⟨⟨true,6913⟩,⟨true,6157⟩⟩,
        ⟨⟨false,452⟩,⟨false,1183⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6275270345986⟩,⟨false,6276826490312⟩⟩, [
        ⟨⟨false,6251704814679⟩,⟨false,6253276696921⟩⟩,
        ⟨⟨true,485270006547⟩,⟨true,484806984412⟩⟩,
        ⟨⟨false,46964295037⟩,⟨false,47031023200⟩⟩, ⟨⟨true,4537777786⟩,⟨true,4528917544⟩⟩,
        ⟨⟨false,469255965⟩,⟨false,470391603⟩⟩, ⟨⟨true,48308072⟩,⟨true,48164755⟩⟩,
        ⟨⟨false,5163247⟩,⟨false,5181664⟩⟩, ⟨⟨true,549639⟩,⟨true,546736⟩⟩,
        ⟨⟨false,59565⟩,⟨false,60582⟩⟩, ⟨⟨true,6876⟩,⟨true,6073⟩⟩,
        ⟨⟨false,431⟩,⟨false,1208⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6275270345986⟩,⟨false,6276826490312⟩⟩,
        ⟨⟨true,487542654708⟩,⟨true,487079764145⟩⟩,
        ⟨⟨false,47199795112⟩,⟨false,47266642217⟩⟩, ⟨⟨true,4561977467⟩,⟨true,4553091549⟩⟩,
        ⟨⟨false,471847647⟩,⟨false,472987385⟩⟩, ⟨⟨true,48583272⟩,⟨true,48439358⟩⟩,
        ⟨⟨false,5193310⟩,⟨false,5211809⟩⟩, ⟨⟨true,552896⟩,⟨true,549976⟩⟩,
        ⟨⟨false,59929⟩,⟨false,60944⟩⟩, ⟨⟨true,6916⟩,⟨true,6112⟩⟩,
        ⟨⟨false,436⟩,⟨false,1215⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5555058374642⟩,⟨false,5561761491359⟩⟩, [
        ⟨⟨false,5520212100765⟩,⟨false,5526921238379⟩⟩,
        ⟨⟨true,619635705980⟩,⟨true,618403402748⟩⟩,
        ⟨⟨false,69370093310⟩,⟨false,69562985899⟩⟩, ⟨⟨true,7819928842⟩,⟨true,7792039217⟩⟩,
        ⟨⟨false,876398685⟩,⟨false,880244936⟩⟩, ⟨⟨true,99214011⟩,⟨true,98699849⟩⟩,
        ⟨⟨false,11129783⟩,⟨false,11197048⟩⟩, ⟨⟨true,1265291⟩,⟨true,1256605⟩⟩,
        ⟨⟨false,142038⟩,⟨false,143174⟩⟩, ⟨⟨true,16238⟩,⟨true,16057⟩⟩,
        ⟨⟨false,1798⟩,⟨false,1866⟩⟩, ⟨⟨true,235⟩,⟨true,181⟩⟩], [
        ⟨⟨false,5555058374642⟩,⟨false,5561761491359⟩⟩,
        ⟨⟨true,623552309960⟩,⟨true,622317563773⟩⟩,
        ⟨⟨false,69810336640⟩,⟨false,70003859480⟩⟩, ⟨⟨true,7869620909⟩,⟨true,7841619751⟩⟩,
        ⟨⟨false,881989632⟩,⟨false,885853097⟩⟩, ⟨⟨true,99847746⟩,⟨true,99331104⟩⟩,
        ⟨⟨false,11201144⟩,⟨false,11268751⟩⟩, ⟨⟨true,1273415⟩,⟨true,1264679⟩⟩,
        ⟨⟨false,142954⟩,⟨false,144095⟩⟩, ⟨⟨true,16341⟩,⟨true,16161⟩⟩,
        ⟨⟨false,1805⟩,⟨false,1877⟩⟩, ⟨⟨true,237⟩,⟨true,181⟩⟩, ⟨⟨true,3⟩,⟨false,51⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9051886047610⟩,⟨false,9062289541425⟩⟩, [
        ⟨⟨false,9000360512263⟩,⟨false,9010777232363⟩⟩,
        ⟨⟨true,960022733946⟩,⟨true,958140274573⟩⟩,
        ⟨⟨false,102595150944⟩,⟨false,102880269067⟩⟩,
        ⟨⟨true,11086862672⟩,⟨true,11047086400⟩⟩, ⟨⟨false,1195851108⟩,⟨false,1201148269⟩⟩,
        ⟨⟨true,130790147⟩,⟨true,130104923⟩⟩, ⟨⟨false,14222371⟩,⟨false,14309361⟩⟩,
        ⟨⟨true,1572582⟩,⟨true,1561633⟩⟩, ⟨⟨false,172158⟩,⟨false,173576⟩⟩,
        ⟨⟨true,19273⟩,⟨true,19015⟩⟩, ⟨⟨false,2069⟩,⟨false,2191⟩⟩, ⟨⟨true,291⟩,⟨true,184⟩⟩], [
        ⟨⟨false,9051886047610⟩,⟨false,9062289541425⟩⟩,
        ⟨⟨true,965574135056⟩,⟨true,963688509686⟩⟩,
        ⟨⟨false,103195764623⟩,⟨false,103481726385⟩⟩,
        ⟨⟨true,11152355928⟩,⟨true,11112432928⟩⟩, ⟨⟨false,1202994623⟩,⟨false,1208313879⟩⟩,
        ⟨⟨true,131577649⟩,⟨true,130889318⟩⟩, ⟨⟨false,14308864⟩,⟨false,14396267⟩⟩,
        ⟨⟨true,1582213⟩,⟨true,1571205⟩⟩, ⟨⟨false,173223⟩,⟨false,174649⟩⟩,
        ⟨⟨true,19389⟩,⟨true,19134⟩⟩, ⟨⟨false,2077⟩,⟨false,2204⟩⟩, ⟨⟨true,293⟩,⟨true,185⟩⟩,
        ⟨⟨true,19⟩,⟨false,83⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11233589995385⟩,⟨false,11245978456916⟩⟩, [
        ⟨⟨false,11174506358743⟩,⟨false,11186913583944⟩⟩,
        ⟨⟨true,1141100324450⟩,⟨true,1138881329781⟩⟩,
        ⟨⟨false,117658095298⟩,⟨false,117985793904⟩⟩,
        ⟨⟨true,12350092132⟩,⟨true,12305520761⟩⟩, ⟨⟨false,1301240966⟩,⟨false,1307045375⟩⟩,
        ⟨⟨true,139688701⟩,⟨true,138951831⟩⟩, ⟨⟨false,14966718⟩,⟨false,15058861⟩⟩,
        ⟨⟨true,1635868⟩,⟨true,1624387⟩⟩, ⟨⟨false,177442⟩,⟨false,178951⟩⟩,
        ⟨⟨true,19750⟩,⟨true,19441⟩⟩, ⟨⟨false,2082⟩,⟨false,2253⟩⟩, ⟨⟨true,323⟩,⟨true,168⟩⟩], [
        ⟨⟨false,11233589995385⟩,⟨false,11245978456916⟩⟩,
        ⟨⟨true,1147283329941⟩,⟨true,1145061011289⟩⟩,
        ⟨⟨false,118311590988⟩,⟨false,118640199400⟩⟩,
        ⟨⟨true,12420034668⟩,⟨true,12375306487⟩⟩, ⟨⟨false,1308757991⟩,⟨false,1314585730⟩⟩,
        ⟨⟨true,140507837⟩,⟨true,139767724⟩⟩, ⟨⟨false,15055873⟩,⟨false,15148443⟩⟩,
        ⟨⟨true,1645725⟩,⟨true,1634184⟩⟩, ⟨⟨false,178524⟩,⟨false,180042⟩⟩,
        ⟨⟨true,19868⟩,⟨true,19562⟩⟩, ⟨⟨false,2090⟩,⟨false,2266⟩⟩, ⟨⟨true,325⟩,⟨true,169⟩⟩,
        ⟨⟨true,35⟩,⟨false,115⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12582718714127⟩,⟨false,12596134555075⟩⟩, [
        ⟨⟨false,12520449987683⟩,⟨false,12533888115874⟩⟩,
        ⟨⟨true,1233545905167⟩,⟨true,1231155485214⟩⟩,
        ⟨⟨false,124007684025⟩,⟨false,124354277323⟩⟩,
        ⟨⟨true,12790418173⟩,⟨true,12744040026⟩⟩, ⟨⟨false,1331633627⟩,⟨false,1337598877⟩⟩,
        ⟨⟨true,141816121⟩,⟨true,141065501⟩⟩, ⟨⟨false,15114189⟩,⟨false,15207503⟩⟩,
        ⟨⟨true,1646303⟩,⟨true,1634693⟩⟩, ⟨⟨false,178143⟩,⟨false,179710⟩⟩,
        ⟨⟨true,19825⟩,⟨true,19467⟩⟩, ⟨⟨false,2066⟩,⟨false,2285⟩⟩, ⟨⟨true,355⟩,⟨true,152⟩⟩], [
        ⟨⟨false,12582718714127⟩,⟨false,12596134555075⟩⟩,
        ⟨⟨true,1239948891220⟩,⟨true,1237555138614⟩⟩,
        ⟨⟨false,124676425513⟩,⟨false,125023947062⟩⟩,
        ⟨⟨true,12861423551⟩,⟨true,12814886044⟩⟩, ⟨⟨false,1339224632⟩,⟨false,1345213484⟩⟩,
        ⟨⟨true,142640463⟩,⟨true,141886572⟩⟩, ⟨⟨false,15203705⟩,⟨false,15297449⟩⟩,
        ⟨⟨true,1656186⟩,⟨true,1644517⟩⟩, ⟨⟨false,179225⟩,⟨false,180802⟩⟩,
        ⟨⟨true,19943⟩,⟨true,19588⟩⟩, ⟨⟨false,2074⟩,⟨false,2298⟩⟩, ⟨⟨true,357⟩,⟨true,153⟩⟩,
        ⟨⟨true,51⟩,⟨false,147⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13409607187956⟩,⟨false,13423530139690⟩⟩, [
        ⟨⟨false,13346128032770⟩,⟨false,13360075206808⟩⟩,
        ⟨⟨true,1278133962874⟩,⟨true,1275657466340⟩⟩,
        ⟨⟨false,126420825002⟩,⟨false,126775361455⟩⟩,
        ⟨⟨true,12922660157⟩,⟨true,12875664770⟩⟩, ⟨⟨false,1338853771⟩,⟨false,1344863299⟩⟩,
        ⟨⟨true,142217368⟩,⟨true,141463686⟩⟩, ⟨⟨false,15136248⟩,⟨false,15229793⟩⟩,
        ⟨⟨true,1647569⟩,⟨true,1635900⟩⟩, ⟨⟨false,178189⟩,⟨false,179806⟩⟩,
        ⟨⟨true,19857⟩,⟨true,19451⟩⟩, ⟨⟨false,2050⟩,⟨false,2317⟩⟩, ⟨⟨true,387⟩,⟨true,136⟩⟩], [
        ⟨⟨false,13409607187956⟩,⟨false,13423530139690⟩⟩,
        ⟨⟨true,1284602959056⟩,⟨true,1282123142676⟩⟩,
        ⟨⟨false,127093188131⟩,⟨false,127448657352⟩⟩,
        ⟨⟨true,12993865820⟩,⟨true,12946710528⟩⟩, ⟨⟨false,1346455851⟩,⟨false,1352489022⟩⟩,
        ⟨⟨true,143042330⟩,⟨true,142285374⟩⟩, ⟨⟨false,15225798⟩,⟨false,15319775⟩⟩,
        ⟨⟨true,1657454⟩,⟨true,1645725⟩⟩, ⟨⟨false,179271⟩,⟨false,180898⟩⟩,
        ⟨⟨true,19975⟩,⟨true,19572⟩⟩, ⟨⟨false,2058⟩,⟨false,2330⟩⟩, ⟨⟨true,389⟩,⟨true,137⟩⟩,
        ⟨⟨true,67⟩,⟨false,179⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13911922560785⟩,⟨false,13926079145650⟩⟩, [
        ⟨⟨false,13848052817820⟩,⟨false,13862234536531⟩⟩,
        ⟨⟨true,1297828777788⟩,⟨true,1295309393800⟩⟩,
        ⟨⟨false,127199230231⟩,⟨false,127556851986⟩⟩,
        ⟨⟨true,12954013990⟩,⟨true,12906837411⟩⟩, ⟨⟨false,1340115011⟩,⟨false,1346134319⟩⟩,
        ⟨⟨true,142269404⟩,⟨true,141515188⟩⟩, ⟨⟨false,15138348⟩,⟨false,15231963⟩⟩,
        ⟨⟨true,1647681⟩,⟨true,1635964⟩⟩, ⟨⟨false,178173⟩,⟨false,179838⟩⟩,
        ⟨⟨true,19889⟩,⟨true,19435⟩⟩, ⟨⟨false,2034⟩,⟨false,2349⟩⟩, ⟨⟨true,419⟩,⟨true,120⟩⟩], [
        ⟨⟨false,13911922560785⟩,⟨false,13926079145650⟩⟩,
        ⟨⟨true,1304313408433⟩,⟨true,1301790711760⟩⟩,
        ⟨⟨false,127872226216⟩,⟨false,128230781679⟩⟩,
        ⟨⟨true,13025245594⟩,⟨true,12977909019⟩⟩, ⟨⟨false,1347718154⟩,⟨false,1353761110⟩⟩,
        ⟨⟨true,143094409⟩,⟨true,142336922⟩⟩, ⟨⟨false,15227901⟩,⟨false,15321947⟩⟩,
        ⟨⟨true,1657566⟩,⟨true,1645789⟩⟩, ⟨⟨false,179255⟩,⟨false,180930⟩⟩,
        ⟨⟨true,20007⟩,⟨true,19556⟩⟩, ⟨⟨false,2042⟩,⟨false,2362⟩⟩, ⟨⟨true,421⟩,⟨true,121⟩⟩,
        ⟨⟨true,83⟩,⟨false,211⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14214364476047⟩,⟨false,14228616941932⟩⟩, [
        ⟨⟨false,14150402108061⟩,⟨false,14164680049998⟩⟩,
        ⟨⟨true,1305204729804⟩,⟨true,1302663883881⟩⟩,
        ⟨⟨false,127383587282⟩,⟨false,127742247940⟩⟩,
        ⟨⟨true,12958800126⟩,⟨true,12911583306⟩⟩, ⟨⟨false,1340240004⟩,⟨false,1346260773⟩⟩,
        ⟨⟨true,142272828⟩,⟨true,141518526⟩⟩, ⟨⟨false,15138415⟩,⟨false,15232080⟩⟩,
        ⟨⟨true,1647713⟩,⟨true,1635948⟩⟩, ⟨⟨false,178157⟩,⟨false,179870⟩⟩,
        ⟨⟨true,19921⟩,⟨true,19419⟩⟩, ⟨⟨false,2018⟩,⟨false,2381⟩⟩, ⟨⟨true,451⟩,⟨true,104⟩⟩], [
        ⟨⟨false,14214364476047⟩,⟨false,14228616941932⟩⟩,
        ⟨⟨true,1311691743007⟩,⟨true,1309147586116⟩⟩,
        ⟨⟨false,128056646067⟩,⟨false,128416240578⟩⟩,
        ⟨⟨true,13030033421⟩,⟨true,12982656603⟩⟩, ⟨⟨false,1347843195⟩,⟨false,1353887612⟩⟩,
        ⟨⟨true,143097837⟩,⟨true,142340261⟩⟩, ⟨⟨false,15227968⟩,⟨false,15322064⟩⟩,
        ⟨⟨true,1657598⟩,⟨true,1645773⟩⟩, ⟨⟨false,179239⟩,⟨false,180962⟩⟩,
        ⟨⟨true,20039⟩,⟨true,19540⟩⟩, ⟨⟨false,2026⟩,⟨false,2394⟩⟩, ⟨⟨true,453⟩,⟨true,105⟩⟩,
        ⟨⟨true,99⟩,⟨false,243⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14394850454181⟩,⟨false,14409133423496⟩⟩, [
        ⟨⟨false,14330878350197⟩,⟨false,14345186865771⟩⟩,
        ⟨⟨true,1306914355838⟩,⟨true,1304362520263⟩⟩,
        ⟨⟨false,127402870884⟩,⟨false,127761766370⟩⟩,
        ⟨⟨true,12959045428⟩,⟨true,12911824215⟩⟩, ⟨⟨false,1340243167⟩,⟨false,1346264050⟩⟩,
        ⟨⟨true,142272901⟩,⟨true,141518548⟩⟩, ⟨⟨false,15138399⟩,⟨false,15232112⟩⟩,
        ⟨⟨true,1647745⟩,⟨true,1635932⟩⟩, ⟨⟨false,178141⟩,⟨false,179902⟩⟩,
        ⟨⟨true,19953⟩,⟨true,19403⟩⟩, ⟨⟨false,2002⟩,⟨false,2413⟩⟩, ⟨⟨true,483⟩,⟨true,88⟩⟩], [
        ⟨⟨false,14394850454181⟩,⟨false,14409133423496⟩⟩,
        ⟨⟨true,1313401490594⟩,⟨true,1310846344057⟩⟩,
        ⟨⟨false,128075931279⟩,⟨false,128435760622⟩⟩,
        ⟨⟨true,13030278746⟩,⟨true,12982897533⟩⟩, ⟨⟨false,1347846358⟩,⟨false,1353890889⟩⟩,
        ⟨⟨true,143097910⟩,⟨true,142340283⟩⟩, ⟨⟨false,15227952⟩,⟨false,15322096⟩⟩,
        ⟨⟨true,1657630⟩,⟨true,1645757⟩⟩, ⟨⟨false,179223⟩,⟨false,180994⟩⟩,
        ⟨⟨true,20071⟩,⟨true,19524⟩⟩, ⟨⟨false,2010⟩,⟨false,2426⟩⟩, ⟨⟨true,485⟩,⟨true,89⟩⟩,
        ⟨⟨true,115⟩,⟨false,275⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14501596265256⟩,⟨false,14515896275677⟩⟩, [
        ⟨⟨false,14437621509547⟩,⟨false,14451947094545⟩⟩,
        ⟨⟨true,1306324360345⟩,⟨true,1303766230144⟩⟩,
        ⟨⟨false,127408107005⟩,⟨false,127767080277⟩⟩,
        ⟨⟨true,12958993107⟩,⟨true,12911770751⟩⟩, ⟨⟨false,1340243710⟩,⟨false,1346264654⟩⟩,
        ⟨⟨true,142272914⟩,⟨true,141518513⟩⟩, ⟨⟨false,15138383⟩,⟨false,15232144⟩⟩,
        ⟨⟨true,1647762⟩,⟨true,1635901⟩⟩, ⟨⟨false,178125⟩,⟨false,179934⟩⟩,
        ⟨⟨true,19970⟩,⟨true,19372⟩⟩, ⟨⟨false,1986⟩,⟨false,2445⟩⟩, ⟨⟨true,500⟩,⟨true,57⟩⟩], [
        ⟨⟨false,14501596265256⟩,⟨false,14515896275677⟩⟩,
        ⟨⟨true,1312811468531⟩,⟨true,1310250027618⟩⟩,
        ⟨⟨false,128081167689⟩,⟨false,128441074815⟩⟩,
        ⟨⟨true,13030226420⟩,⟨true,12982844065⟩⟩, ⟨⟨false,1347846901⟩,⟨false,1353891493⟩⟩,
        ⟨⟨true,143097923⟩,⟨true,142340248⟩⟩, ⟨⟨false,15227936⟩,⟨false,15322128⟩⟩,
        ⟨⟨true,1657647⟩,⟨true,1645726⟩⟩, ⟨⟨false,179207⟩,⟨false,181026⟩⟩,
        ⟨⟨true,20088⟩,⟨true,19493⟩⟩, ⟨⟨false,1994⟩,⟨false,2458⟩⟩, ⟨⟨true,502⟩,⟨true,58⟩⟩,
        ⟨⟨true,131⟩,⟨false,307⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14564165054011⟩,⟨false,14578484972832⟩⟩, [
        ⟨⟨false,14500176351203⟩,⟨false,14514521917296⟩⟩,
        ⟨⟨true,1305035272271⟩,⟨true,1302473009108⟩⟩,
        ⟨⟨false,127435845272⟩,⟨false,127794977824⟩⟩,
        ⟨⟨true,12958372326⟩,⟨true,12911144681⟩⟩, ⟨⟨false,1340258076⟩,⟨false,1346279214⟩⟩,
        ⟨⟨true,142272594⟩,⟨true,141518142⟩⟩, ⟨⟨false,15138370⟩,⟨false,15232179⟩⟩,
        ⟨⟨true,1647778⟩,⟨true,1635869⟩⟩, ⟨⟨false,178109⟩,⟨false,179966⟩⟩,
        ⟨⟨true,19986⟩,⟨true,19340⟩⟩, ⟨⟨false,1970⟩,⟨false,2477⟩⟩, ⟨⟨true,516⟩,⟨true,25⟩⟩], [
        ⟨⟨false,14564165054011⟩,⟨false,14578484972832⟩⟩,
        ⟨⟨true,1311522068279⟩,⟨true,1308956495250⟩⟩,
        ⟨⟨false,128108913189⟩,⟨false,128468979595⟩⟩,
        ⟨⟨true,13029605465⟩,⟨true,12982217823⟩⟩, ⟨⟨false,1347861269⟩,⟨false,1353906059⟩⟩,
        ⟨⟨true,143097603⟩,⟨true,142339877⟩⟩, ⟨⟨false,15227923⟩,⟨false,15322163⟩⟩,
        ⟨⟨true,1657663⟩,⟨true,1645694⟩⟩, ⟨⟨false,179191⟩,⟨false,181058⟩⟩,
        ⟨⟨true,20104⟩,⟨true,19461⟩⟩, ⟨⟨false,1978⟩,⟨false,2490⟩⟩, ⟨⟨true,518⟩,⟨true,26⟩⟩,
        ⟨⟨true,147⟩,⟨false,339⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14600514655079⟩,⟨false,14614852069385⟩⟩, [
        ⟨⟨false,14536502279327⟩,⟨false,14550865414294⟩⟩,
        ⟨⟨true,1303735899959⟩,⟨true,1301170805520⟩⟩,
        ⟨⟨false,127483009298⟩,⟨false,127842326319⟩⟩,
        ⟨⟨true,12956635532⟩,⟨true,12909398258⟩⟩, ⟨⟨false,1340322902⟩,⟨false,1346344549⟩⟩,
        ⟨⟨true,142270166⟩,⟨true,141515644⟩⟩, ⟨⟨false,15138438⟩,⟨false,15232297⟩⟩,
        ⟨⟨true,1647794⟩,⟨true,1635837⟩⟩, ⟨⟨false,178093⟩,⟨false,179998⟩⟩,
        ⟨⟨true,20002⟩,⟨true,19308⟩⟩, ⟨⟨false,1954⟩,⟨false,2509⟩⟩, ⟨⟨true,532⟩,⟨false,7⟩⟩], [
        ⟨⟨false,14600514655079⟩,⟨false,14614852069385⟩⟩,
        ⟨⟨true,1310221824291⟩,⟨true,1307653421115⟩⟩,
        ⟨⟨false,128156109761⟩,⟨false,128516360644⟩⟩,
        ⟨⟨true,13027867440⟩,⟨true,12980470168⟩⟩, ⟨⟨false,1347926143⟩,⟨false,1353971438⟩⟩,
        ⟨⟨true,143095172⟩,⟨true,142337377⟩⟩, ⟨⟨false,15227991⟩,⟨false,15322281⟩⟩,
        ⟨⟨true,1657679⟩,⟨true,1645662⟩⟩, ⟨⟨false,179175⟩,⟨false,181090⟩⟩,
        ⟨⟨true,20120⟩,⟨true,19429⟩⟩, ⟨⟨false,1962⟩,⟨false,2522⟩⟩, ⟨⟨true,534⟩,⟨false,6⟩⟩,
        ⟨⟨true,163⟩,⟨false,371⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14621445007633⟩,⟨false,14635796006278⟩⟩, [
        ⟨⟨false,14557405144140⟩,⟨false,14571781920133⟩⟩,
        ⟨⟨true,1302669559324⟩,⟨true,1300102481450⟩⟩,
        ⟨⟨false,127537803578⟩,⟨false,127897295532⟩⟩,
        ⟨⟨true,12953799276⟩,⟨true,12906549318⟩⟩, ⟨⟨false,1340470753⟩,⟨false,1346493281⟩⟩,
        ⟨⟨true,142262426⟩,⟨true,141507804⟩⟩, ⟨⟨false,15138824⟩,⟨false,15232734⟩⟩,
        ⟨⟨true,1647797⟩,⟨true,1635791⟩⟩, ⟨⟨false,178077⟩,⟨false,180030⟩⟩,
        ⟨⟨true,20018⟩,⟨true,19276⟩⟩, ⟨⟨false,1938⟩,⟨false,2541⟩⟩, ⟨⟨true,548⟩,⟨false,39⟩⟩], [
        ⟨⟨false,14621445007633⟩,⟨false,14635796006278⟩⟩,
        ⟨⟨true,1309154060894⟩,⟨true,1306583675261⟩⟩,
        ⟨⟨false,128210978218⟩,⟨false,128571404073⟩⟩,
        ⟨⟨true,13025027286⟩,⟨true,12977617328⟩⟩, ⟨⟨false,1348074201⟩,⟨false,1354120379⟩⟩,
        ⟨⟨true,143087420⟩,⟨true,142329524⟩⟩, ⟨⟨false,15228377⟩,⟨false,15322718⟩⟩,
        ⟨⟨true,1657682⟩,⟨true,1645616⟩⟩, ⟨⟨false,179159⟩,⟨false,181122⟩⟩,
        ⟨⟨true,20136⟩,⟨true,19397⟩⟩, ⟨⟨false,1946⟩,⟨false,2554⟩⟩, ⟨⟨true,550⟩,⟨false,38⟩⟩,
        ⟨⟨true,179⟩,⟨false,403⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14633390070241⟩,⟨false,14647750879738⟩⟩, [
        ⟨⟨false,14569323781434⟩,⟨false,14583710405275⟩⟩,
        ⟨⟨true,1301878895948⟩,⟨true,1299310397643⟩⟩,
        ⟨⟨false,127590482364⟩,⟨false,127950125246⟩⟩,
        ⟨⟨true,12950274110⟩,⟨true,12903010273⟩⟩, ⟨⟨false,1340707670⟩,⟨false,1346731405⟩⟩,
        ⟨⟨true,142246457⟩,⟨true,141491691⟩⟩, ⟨⟨false,15139884⟩,⟨false,15233851⟩⟩,
        ⟨⟨true,1647747⟩,⟨true,1635693⟩⟩, ⟨⟨false,178061⟩,⟨false,180062⟩⟩,
        ⟨⟨true,20034⟩,⟨true,19244⟩⟩, ⟨⟨false,1922⟩,⟨false,2573⟩⟩, ⟨⟨true,564⟩,⟨false,71⟩⟩], [
        ⟨⟨false,14633390070241⟩,⟨false,14647750879738⟩⟩,
        ⟨⟨true,1308361629141⟩,⟨true,1305789823720⟩⟩,
        ⟨⟨false,128263775852⟩,⟨false,128624352731⟩⟩,
        ⟨⟨true,13021494095⟩,⟨true,12974070245⟩⟩, ⟨⟨false,1348311661⟩,⟨false,1354359050⟩⟩,
        ⟨⟨true,143071414⟩,⟨true,142313375⟩⟩, ⟨⟨false,15229438⟩,⟨false,15323838⟩⟩,
        ⟨⟨true,1657632⟩,⟨true,1645518⟩⟩, ⟨⟨false,179143⟩,⟨false,181154⟩⟩,
        ⟨⟨true,20152⟩,⟨true,19365⟩⟩, ⟨⟨false,1930⟩,⟨false,2586⟩⟩, ⟨⟨true,566⟩,⟨false,70⟩⟩,
        ⟨⟨true,195⟩,⟨false,435⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14640146780684⟩,⟨false,14654514334923⟩⟩, [
        ⟨⟨false,14576057849520⟩,⟨false,14590451238697⟩⟩,
        ⟨⟨true,1301328437088⟩,⟨true,1298758926541⟩⟩,
        ⟨⟨false,127635608390⟩,⟨false,127995374044⟩⟩,
        ⟨⟨true,12946564007⟩,⟨true,12899286614⟩⟩, ⟨⟨false,1341013584⟩,⟨false,1347038739⟩⟩,
        ⟨⟨true,142221181⟩,⟨true,141466231⟩⟩, ⟨⟨false,15141959⟩,⟨false,15235987⟩⟩,
        ⟨⟨true,1647595⟩,⟨true,1635493⟩⟩, ⟨⟨false,178051⟩,⟨false,180100⟩⟩,
        ⟨⟨true,20050⟩,⟨true,19212⟩⟩, ⟨⟨false,1906⟩,⟨false,2605⟩⟩, ⟨⟨true,580⟩,⟨false,103⟩⟩], [
        ⟨⟨false,14640146780684⟩,⟨false,14654514334923⟩⟩,
        ⟨⟨true,1307809308638⟩,⟨true,1305236491037⟩⟩,
        ⟨⟨false,128309055379⟩,⟨false,128669755178⟩⟩,
        ⟨⟨true,13017771297⟩,⟨true,12970333866⟩⟩, ⟨⟨false,1348618627⟩,⟨false,1354667440⟩⟩,
        ⟨⟨true,143046052⟩,⟨true,142287825⟩⟩, ⟨⟨false,15231519⟩,⟨false,15325981⟩⟩,
        ⟨⟨true,1657480⟩,⟨true,1645318⟩⟩, ⟨⟨false,179133⟩,⟨false,181192⟩⟩,
        ⟨⟨true,20168⟩,⟨true,19333⟩⟩, ⟨⟨false,1914⟩,⟨false,2618⟩⟩, ⟨⟨true,582⟩,⟨false,102⟩⟩,
        ⟨⟨true,211⟩,⟨false,467⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14643934843515⟩,⟨false,14658306866619⟩⟩, [
        ⟨⟨false,14579827984728⟩,⟨false,14594225852029⟩⟩,
        ⟨⟨true,1300961883249⟩,⟨true,1298391664676⟩⟩,
        ⟨⟨false,127671320724⟩,⟨false,128031182554⟩⟩,
        ⟨⟨true,12943077502⟩,⟨true,12895787828⟩⟩, ⟨⟨false,1341354663⟩,⟨false,1347381323⟩⟩,
        ⟨⟨true,142187766⟩,⟨true,141432595⟩⟩, ⟨⟨false,15145220⟩,⟨false,15239316⟩⟩,
        ⟨⟨true,1647295⟩,⟨true,1635144⟩⟩, ⟨⟨false,178059⟩,⟨false,180156⟩⟩,
        ⟨⟨true,20066⟩,⟨true,19180⟩⟩, ⟨⟨false,1890⟩,⟨false,2637⟩⟩, ⟨⟨true,596⟩,⟨false,135⟩⟩], [
        ⟨⟨false,14643934843515⟩,⟨false,14658306866619⟩⟩,
        ⟨⟨true,1307441004505⟩,⟨true,1304867478430⟩⟩,
        ⟨⟨false,128344938949⟩,⟨false,128705735108⟩⟩,
        ⟨⟨true,13014268006⟩,⟨true,12966818260⟩⟩, ⟨⟨false,1348961356⟩,⟨false,1355011679⟩⟩,
        ⟨⟨true,143012473⟩,⟨true,142254028⟩⟩, ⟨⟨false,15234796⟩,⟨false,15329325⟩⟩,
        ⟨⟨true,1657180⟩,⟨true,1644966⟩⟩, ⟨⟨false,179141⟩,⟨false,181248⟩⟩,
        ⟨⟨true,20184⟩,⟨true,19301⟩⟩, ⟨⟨false,1898⟩,⟨false,2650⟩⟩, ⟨⟨true,598⟩,⟨false,134⟩⟩,
        ⟨⟨true,227⟩,⟨false,499⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14646039755918⟩,⟨false,14660414653950⟩⟩, [
        ⟨⟨false,14581919510936⟩,⟨false,14596320255528⟩⟩,
        ⟨⟨true,1300725985499⟩,⟨true,1298155282222⟩⟩,
        ⟨⟨false,127697968401⟩,⟨false,128057903438⟩⟩,
        ⟨⟨true,12940062646⟩,⟨true,12892762479⟩⟩, ⟨⟨false,1341696275⟩,⟨false,1347724409⟩⟩,
        ⟨⟨true,142149018⟩,⟨true,141393607⟩⟩, ⟨⟨false,15149604⟩,⟨false,15243772⟩⟩,
        ⟨⟨true,1646817⟩,⟨true,1634615⟩⟩, ⟨⟨false,178092⟩,⟨false,180237⟩⟩,
        ⟨⟨true,20082⟩,⟨true,19148⟩⟩, ⟨⟨false,1874⟩,⟨false,2669⟩⟩, ⟨⟨true,612⟩,⟨false,167⟩⟩], [
        ⟨⟨false,14646039755918⟩,⟨false,14660414653950⟩⟩,
        ⟨⟨true,1307203592240⟩,⟨true,1304629580661⟩⟩,
        ⟨⟨false,128371758249⟩,⟨false,128732627825⟩⟩,
        ⟨⟨true,13011233674⟩,⟨true,12963773394⟩⟩, ⟨⟨false,1349305181⟩,⟨false,1355356985⟩⟩,
        ⟨⟨true,142973471⟩,⟨true,142214787⟩⟩, ⟨⟨false,15239207⟩,⟨false,15333810⟩⟩,
        ⟨⟨true,1656698⟩,⟨true,1644433⟩⟩, ⟨⟨false,179174⟩,⟨false,181331⟩⟩,
        ⟨⟨true,20200⟩,⟨true,19269⟩⟩, ⟨⟨false,1882⟩,⟨false,2682⟩⟩, ⟨⟨true,614⟩,⟨false,166⟩⟩,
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
        (hz : (⟨⟨true,481036337152⟩,⟨true,471219269047⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,481036337152⟩,⟨true,471219269047⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z31B1
