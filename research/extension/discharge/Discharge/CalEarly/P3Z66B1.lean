import Discharge.CalEarly.P3Z66D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z66B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z66D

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

private def midA : Iv := ⟨⟨false,22605393302048⟩,⟨false,22607430873869⟩⟩
private def halfA : Iv := ⟨⟨false,4012627821126⟩,⟨false,4012690964779⟩⟩
private def midB : Iv := ⟨⟨false,30695038175795⟩,⟨false,30696088533532⟩⟩
private def halfB : Iv := ⟨⟨false,4075966694884⟩,⟨false,4077017052621⟩⟩
private def midDiff : Iv := ⟨⟨true,8089644873750⟩,⟨true,8088657659661⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138649632077⟩,⟨true,4138595665045⟩⟩,
    ⟨⟨false,132011939814⟩,⟨false,132012861120⟩⟩, ⟨⟨false,1176204493⟩,⟨false,1176295295⟩⟩,
    ⟨⟨true,13617573⟩,⟨true,13617450⟩⟩, ⟨⟨true,1044432⟩,⟨true,1044341⟩⟩,
    ⟨⟨false,10922⟩,⟨false,10926⟩⟩, ⟨⟨false,1355⟩,⟨false,1358⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138596364018⟩,⟨false,4138648968982⟩⟩,
    ⟨⟨false,129479141713⟩,⟨false,129515134101⟩⟩, ⟨⟨false,1412505192⟩,⟨false,1413172539⟩⟩,
    ⟨⟨true,11630051⟩,⟨true,11617676⟩⟩, ⟨⟨true,1227169⟩,⟨true,1225923⟩⟩,
    ⟨⟨false,4603⟩,⟨false,4624⟩⟩, ⟨⟨false,1818⟩,⟨false,1826⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1819688896764⟩,⟨false,1820286612196⟩⟩, [
        ⟨⟨false,1808262832682⟩,⟨false,1808866216263⟩⟩,
        ⟨⟨true,202891689665⟩,⟨true,202728270387⟩⟩,
        ⟨⟨false,22759556106⟩,⟨false,22788886152⟩⟩, ⟨⟨true,2563173919⟩,⟨true,2558615586⟩⟩,
        ⟨⟨false,288026345⟩,⟨false,288684453⟩⟩, ⟨⟨true,32557607⟩,⟨true,32466722⟩⟩,
        ⟨⟨false,3664500⟩,⟨false,3676710⟩⟩, ⟨⟨true,415764⟩,⟨true,414134⟩⟩,
        ⟨⟨false,46850⟩,⟨false,47089⟩⟩, ⟨⟨true,5359⟩,⟨true,5288⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1819688896764⟩,⟨false,1820286612196⟩⟩,
        ⟨⟨true,204176207450⟩,⟨true,204012791849⟩⟩,
        ⟨⟨false,22904157352⟩,⟨false,22933559763⟩⟩, ⟨⟨true,2579490233⟩,⟨true,2574915373⟩⟩,
        ⟨⟨false,289866116⟩,⟨false,290527053⟩⟩, ⟨⟨true,32765969⟩,⟨true,32674644⟩⟩,
        ⟨⟨false,3688030⟩,⟨false,3700303⟩⟩, ⟨⟨true,418438⟩,⟨true,416798⟩⟩,
        ⟨⟨false,47152⟩,⟨false,47393⟩⟩, ⟨⟨true,5392⟩,⟨true,5322⟩⟩,
        ⟨⟨false,582⟩,⟨false,635⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3145464252520⟩,⟨false,3146447110914⟩⟩, [
        ⟨⟨false,3127721561191⟩,⟨false,3128714195110⟩⟩,
        ⟨⟨true,331769340634⟩,⟨true,331498110154⟩⟩,
        ⟨⟨false,35349598762⟩,⟨false,35396463802⟩⟩, ⟨⟨true,3798773729⟩,⟨true,3791796215⟩⟩,
        ⟨⟨false,409031185⟩,⟨false,409997191⟩⟩, ⟨⟨true,44489424⟩,⟨true,44361147⟩⟩,
        ⟨⟨false,4835702⟩,⟨false,4852341⟩⟩, ⟨⟨true,531810⟩,⟨true,529640⟩⟩,
        ⟨⟨false,58242⟩,⟨false,58579⟩⟩, ⟨⟨true,6517⟩,⟨true,6394⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3145464252520⟩,⟨false,3146447110914⟩⟩,
        ⟨⟨true,333672519959⟩,⟨true,333401342919⟩⟩,
        ⟨⟨false,35554911021⟩,⟨false,35601878942⟩⟩, ⟨⟨true,3821064373⟩,⟨true,3814063772⟩⟩,
        ⟨⟨false,411458596⟩,⟨false,412428431⟩⟩, ⟨⟨true,44755881⟩,⟨true,44627038⟩⟩,
        ⟨⟨false,4864960⟩,⟨false,4881675⟩⟩, ⟨⟨true,535053⟩,⟨true,532871⟩⟩,
        ⟨⟨false,58600⟩,⟨false,58941⟩⟩, ⟨⟨true,6559⟩,⟨true,6432⟩⟩,
        ⟨⟨false,671⟩,⟨false,772⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4103386012201⟩,⟨false,4104610825980⟩⟩, [
        ⟨⟨false,4082336724305⟩,⟨false,4083574107732⟩⟩,
        ⟨⟨true,411076879451⟩,⟨true,410734845060⟩⟩,
        ⟨⟨false,41943360743⟩,⟨false,42000438286⟩⟩, ⟨⟨true,4350085727⟩,⟨true,4341885736⟩⟩,
        ⟨⟨false,455036576⟩,⟨false,456136681⟩⟩, ⟨⟨true,48360325⟩,⟨true,48218036⟩⟩,
        ⟨⟨false,5159799⟩,⟨false,5177887⟩⟩, ⟨⟨true,559265⟩,⟨true,556924⟩⟩,
        ⟨⟨false,60525⟩,⟨false,60919⟩⟩, ⟨⟨true,6737⟩,⟨true,6566⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4103386012201⟩,⟨false,4104610825980⟩⟩,
        ⟨⟨true,413255869193⟩,⟨true,412913935012⟩⟩,
        ⟨⟨false,42171743813⟩,⟨false,42228936320⟩⟩, ⟨⟨true,4374312933⟩,⟨true,4366087472⟩⟩,
        ⟨⟨false,457626528⟩,⟨false,458730782⟩⟩, ⟨⟨true,48640511⟩,⟨true,48497617⟩⟩,
        ⟨⟨false,5190213⟩,⟨false,5208378⟩⟩, ⟨⟨true,562605⟩,⟨true,560253⟩⟩,
        ⟨⟨false,60892⟩,⟨false,61292⟩⟩, ⟨⟨true,6780⟩,⟨true,6604⟩⟩,
        ⟨⟨false,663⟩,⟨false,813⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4789786264847⟩,⟨false,4791158455907⟩⟩, [
        ⟨⟨false,4767127296374⟩,⟨false,4768513838544⟩⟩,
        ⟨⟨true,457925473098⟩,⟨true,457537016909⟩⟩,
        ⟨⟨false,45154234353⟩,⟨false,45217064945⟩⟩, ⟨⟨true,4571769494⟩,⟨true,4562990699⟩⟩,
        ⟨⟨false,470317663⟩,⟨false,471470826⟩⟩, ⟨⟨true,49424812⟩,⟨true,49277882⟩⟩,
        ⟨⟨false,5233545⟩,⟨false,5252053⟩⟩, ⟨⟨true,564469⟩,⟨true,562053⟩⟩,
        ⟨⟨false,60862⟩,⟨false,61308⟩⟩, ⟨⟨true,6786⟩,⟨true,6567⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4789786264847⟩,⟨false,4791158455907⟩⟩,
        ⟨⟨true,460215277523⟩,⟨true,459826952153⟩⟩,
        ⟨⟨false,45390278254⟩,⟨false,45453228250⟩⟩, ⟨⟨true,4596528812⟩,⟨true,4587723776⟩⟩,
        ⟨⟨false,472944594⟩,⟨false,474101993⟩⟩, ⟨⟨true,49707588⟩,⟨true,49560045⟩⟩,
        ⟨⟨false,5264140⟩,⟨false,5282726⟩⟩, ⟨⟨true,567819⟩,⟨true,565395⟩⟩,
        ⟨⟨false,61230⟩,⟨false,61681⟩⟩, ⟨⟨true,6829⟩,⟨true,6605⟩⟩,
        ⟨⟨false,647⟩,⟨false,845⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5277552944591⟩,⟨false,5279011413762⟩⟩, [
        ⟨⟨false,5254187680570⟩,⟨false,5255661550941⟩⟩,
        ⟨⟨true,484070864106⟩,⟨true,483651952077⟩⟩,
        ⟨⟨false,46563184151⟩,⟨false,46629104236⟩⟩, ⟨⟨true,4648495011⟩,⟨true,4639466936⟩⟩,
        ⟨⟨false,474492977⟩,⟨false,475664400⟩⟩, ⟨⟨true,49655330⟩,⟨true,49507103⟩⟩,
        ⟨⟨false,5246180⟩,⟨false,5264806⟩⟩, ⟨⟨true,565200⟩,⟨true,562730⟩⟩,
        ⟨⟨false,60877⟩,⟨false,61371⟩⟩, ⟨⟨true,6818⟩,⟨true,6551⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5277552944591⟩,⟨false,5279011413762⟩⟩,
        ⟨⟨true,486398989847⟩,⟨true,485980224307⟩⟩,
        ⟨⟨false,46801321118⟩,⟨false,46867362088⟩⟩, ⟨⟨true,4673369459⟩,⟨true,4664314930⟩⟩,
        ⟨⟨false,477126250⟩,⟨false,478301929⟩⟩, ⟨⟨true,49938458⟩,⟨true,49789618⟩⟩,
        ⟨⟨false,5276795⟩,⟨false,5295499⟩⟩, ⟨⟨true,568551⟩,⟨true,566074⟩⟩,
        ⟨⟨false,61245⟩,⟨false,61744⟩⟩, ⟨⟨true,6861⟩,⟨true,6589⟩⟩,
        ⟨⟨false,631⟩,⟨false,877⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5621296149903⟩,⟨false,5622802435324⟩⟩, [
        ⟨⟨false,5597668189091⟩,⟨false,5599190430177⟩⟩,
        ⟨⟨true,497425141560⟩,⟨true,496986172852⟩⟩,
        ⟨⟨false,47087045045⟩,⟨false,47154502365⟩⟩, ⟨⟨true,4669403169⟩,⟨true,4660282820⟩⟩,
        ⟨⟨false,475328960⟩,⟨false,476505428⟩⟩, ⟨⟨true,49689514⟩,⟨true,49540998⟩⟩,
        ⟨⟨false,5247547⟩,⟨false,5266230⟩⟩, ⟨⟨true,565283⟩,⟨true,562762⟩⟩,
        ⟨⟨false,60861⟩,⟨false,61403⟩⟩, ⟨⟨true,6850⟩,⟨true,6535⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5621296149903⟩,⟨false,5622802435324⟩⟩,
        ⟨⟨true,499763699534⟩,⟨true,499324883350⟩⟩,
        ⟨⟨false,47325601225⟩,⟨false,47393179855⟩⟩, ⟨⟨true,4694294670⟩,⟨true,4685147817⟩⟩,
        ⟨⟨false,477962929⟩,⟨false,479143660⟩⟩, ⟨⟨true,49972668⟩,⟨true,49823541⟩⟩,
        ⟨⟨false,5278163⟩,⟨false,5296923⟩⟩, ⟨⟨true,568634⟩,⟨true,566106⟩⟩,
        ⟨⟨false,61229⟩,⟨false,61776⟩⟩, ⟨⟨true,6893⟩,⟨true,6573⟩⟩,
        ⟨⟨false,615⟩,⟨false,909⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5861535095122⟩,⟨false,5863065734059⟩⟩, [
        ⟨⟨false,5837835730281⟩,⟨false,5839382565277⟩⟩,
        ⟨⟨true,503191900467⟩,⟨true,502739630486⟩⟩,
        ⟨⟨false,47229258903⟩,⟨false,47297376577⟩⟩, ⟨⟨true,4673043320⟩,⟨true,4663897291⟩⟩,
        ⟨⟨false,475423049⟩,⟨false,476600462⟩⟩, ⟨⟨true,49692067⟩,⟨true,49543479⟩⟩,
        ⟨⟨false,5247590⟩,⟨false,5266322⟩⟩, ⟨⟨true,565315⟩,⟨true,562746⟩⟩,
        ⟨⟨false,60845⟩,⟨false,61435⟩⟩, ⟨⟨true,6882⟩,⟨true,6519⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5861535095122⟩,⟨false,5863065734059⟩⟩,
        ⟨⟨true,505532271720⟩,⟨true,505080155628⟩⟩,
        ⟨⟨false,47467862327⟩,⟨false,47536101403⟩⟩, ⟨⟨true,4697936085⟩,⟨true,4688763544⟩⟩,
        ⟨⟨false,478057051⟩,⟨false,479238728⟩⟩, ⟨⟨true,49975222⟩,⟨true,49826022⟩⟩,
        ⟨⟨false,5278206⟩,⟨false,5297015⟩⟩, ⟨⟨true,568666⟩,⟨true,566090⟩⟩,
        ⟨⟨false,61213⟩,⟨false,61808⟩⟩, ⟨⟨true,6925⟩,⟨true,6557⟩⟩,
        ⟨⟨false,599⟩,⟨false,941⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6028044971727⟩,⟨false,6029586215095⟩⟩, [
        ⟨⟨false,6004337220497⟩,⟨false,6005894716676⟩⟩,
        ⟨⟨true,504703203086⟩,⟨true,504242023934⟩⟩,
        ⟨⟨false,47245881376⟩,⟨false,47314184871⟩⟩, ⟨⟨true,4673250298⟩,⟨true,4664100847⟩⟩,
        ⟨⟨false,475425672⟩,⟨false,476603183⟩⟩, ⟨⟨true,49692130⟩,⟨true,49543494⟩⟩,
        ⟨⟨false,5247574⟩,⟨false,5266354⟩⟩, ⟨⟨true,565347⟩,⟨true,562730⟩⟩,
        ⟨⟨false,60829⟩,⟨false,61467⟩⟩, ⟨⟨true,6914⟩,⟨true,6503⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6028044971727⟩,⟨false,6029586215095⟩⟩,
        ⟨⟨true,507043676976⟩,⟨true,506582651708⟩⟩,
        ⟨⟨false,47484486131⟩,⟨false,47552911037⟩⟩, ⟨⟨true,4698143080⟩,⟨true,4688967116⟩⟩,
        ⟨⟨false,478059674⟩,⟨false,479241449⟩⟩, ⟨⟨true,49975285⟩,⟨true,49826037⟩⟩,
        ⟨⟨false,5278190⟩,⟨false,5297047⟩⟩, ⟨⟨true,568698⟩,⟨true,566074⟩⟩,
        ⟨⟨false,61197⟩,⟨false,61840⟩⟩, ⟨⟨true,6957⟩,⟨true,6541⟩⟩,
        ⟨⟨false,583⟩,⟨false,973⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6142494969370⟩,⟨false,6144043459672⟩⟩, [
        ⟨⟨false,6118784110510⟩,⟨false,6120348882021⟩⟩,
        ⟨⟨true,504025220062⟩,⟨true,503557989024⟩⟩,
        ⟨⟨false,47252027517⟩,⟨false,47320412147⟩⟩, ⟨⟨true,4673187465⟩,⟨true,4664036785⟩⟩,
        ⟨⟨false,475426341⟩,⟨false,476603914⟩⟩, ⟨⟨true,49692143⟩,⟨true,49543459⟩⟩,
        ⟨⟨false,5247558⟩,⟨false,5266386⟩⟩, ⟨⟨true,565364⟩,⟨true,562699⟩⟩,
        ⟨⟨false,60813⟩,⟨false,61499⟩⟩, ⟨⟨true,6931⟩,⟨true,6472⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6142494969370⟩,⟨false,6144043459672⟩⟩,
        ⟨⟨true,506365662082⟩,⟨true,505898585220⟩⟩,
        ⟨⟨false,47490632621⟩,⟨false,47559138662⟩⟩, ⟨⟨true,4698080244⟩,⟨true,4688903051⟩⟩,
        ⟨⟨false,478060344⟩,⟨false,479242180⟩⟩, ⟨⟨true,49975298⟩,⟨true,49826002⟩⟩,
        ⟨⟨false,5278174⟩,⟨false,5297079⟩⟩, ⟨⟨true,568715⟩,⟨true,566043⟩⟩,
        ⟨⟨false,61181⟩,⟨false,61872⟩⟩, ⟨⟨true,6974⟩,⟨true,6510⟩⟩,
        ⟨⟨false,567⟩,⟨false,1005⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6220508452525⟩,⟨false,6222065164187⟩⟩, [
        ⟨⟨false,6196779591091⟩,⟨false,6198352663682⟩⟩,
        ⟨⟨true,502387990431⟩,⟨true,501916584520⟩⟩,
        ⟨⟨false,47287864870⟩,⟨false,47356416038⟩⟩, ⟨⟨true,4672372891⟩,⟨true,4663216397⟩⟩,
        ⟨⟨false,475445465⟩,⟨false,476623248⟩⟩, ⟨⟨true,49691703⟩,⟨true,49542967⟩⟩,
        ⟨⟨false,5247548⟩,⟨false,5266424⟩⟩, ⟨⟨true,565380⟩,⟨true,562667⟩⟩,
        ⟨⟨false,60797⟩,⟨false,61531⟩⟩, ⟨⟨true,6947⟩,⟨true,6440⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6220508452525⟩,⟨false,6222065164187⟩⟩,
        ⟨⟨true,504728023129⟩,⟨true,504256772448⟩⟩,
        ⟨⟨false,47526479589⟩,⟨false,47595152171⟩⟩, ⟨⟨true,4697265437⟩,⟨true,4688082430⟩⟩,
        ⟨⟨false,478079475⟩,⟨false,479261520⟩⟩, ⟨⟨true,49974858⟩,⟨true,49825510⟩⟩,
        ⟨⟨false,5278164⟩,⟨false,5297117⟩⟩, ⟨⟨true,568731⟩,⟨true,566011⟩⟩,
        ⟨⟨false,61165⟩,⟨false,61904⟩⟩, ⟨⟨true,6990⟩,⟨true,6478⟩⟩,
        ⟨⟨false,551⟩,⟨false,1037⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6273244889778⟩,⟨false,6274809393681⟩⟩, [
        ⟨⟨false,6249481031962⟩,⟨false,6251061989499⟩⟩,
        ⟨⟨true,500484158701⟩,⟨true,500009836014⟩⟩,
        ⟨⟨false,47357640563⟩,⟨false,47426391482⟩⟩, ⟨⟨true,4669779467⟩,⟨true,4660612076⟩⟩,
        ⟨⟨false,475543140⟩,⟨false,476721513⟩⟩, ⟨⟨true,49687998⟩,⟨true,49539191⟩⟩,
        ⟨⟨false,5247669⟩,⟨false,5266593⟩⟩, ⟨⟨true,565396⟩,⟨true,562635⟩⟩,
        ⟨⟨false,60781⟩,⟨false,61563⟩⟩, ⟨⟨true,6963⟩,⟨true,6408⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6273244889778⟩,⟨false,6274809393681⟩⟩,
        ⟨⟨true,502822890650⟩,⟨true,502348724890⟩⟩,
        ⟨⟨false,47596304283⟩,⟨false,47665176615⟩⟩, ⟨⟨true,4694670140⟩,⟨true,4685476239⟩⟩,
        ⟨⟨false,478177217⟩,⟨false,479359857⟩⟩, ⟨⟨true,49971152⟩,⟨true,49821731⟩⟩,
        ⟨⟨false,5278285⟩,⟨false,5297286⟩⟩, ⟨⟨true,568747⟩,⟨true,565979⟩⟩,
        ⟨⟨false,61149⟩,⟨false,61936⟩⟩, ⟨⟨true,7006⟩,⟨true,6446⟩⟩,
        ⟨⟨false,535⟩,⟨false,1069⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6308598937234⟩,⟨false,6310170174070⟩⟩, [
        ⟨⟨false,6284788116675⟩,⟨false,6286375892724⟩⟩,
        ⟨⟨true,498672062581⟩,⟨true,498195679675⟩⟩,
        ⟨⟨false,47451317394⟩,⟨false,47520266312⟩⟩, ⟨⟨true,4664901888⟩,⟨true,4655719698⟩⟩,
        ⟨⟨false,475798875⟩,⟨false,476978303⟩⟩, ⟨⟨true,49674521⟩,⟨true,49525598⟩⟩,
        ⟨⟨false,5248364⟩,⟨false,5267338⟩⟩, ⟨⟨true,565381⟩,⟨true,562572⟩⟩,
        ⟨⟨false,60765⟩,⟨false,61595⟩⟩, ⟨⟨true,6979⟩,⟨true,6376⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6308598937234⟩,⟨false,6310170174070⟩⟩,
        ⟨⟨true,501008349371⟩,⟨true,500532125354⟩⟩,
        ⟨⟨false,47690109331⟩,⟨false,47759179668⟩⟩, ⟨⟨true,4689785793⟩,⟨true,4680577086⟩⟩,
        ⟨⟨false,478433314⟩,⟨false,479617009⟩⟩, ⟨⟨true,49957655⟩,⟨true,49808119⟩⟩,
        ⟨⟨false,5278982⟩,⟨false,5298032⟩⟩, ⟨⟨true,568732⟩,⟨true,565916⟩⟩,
        ⟨⟨false,61133⟩,⟨false,61968⟩⟩, ⟨⟨true,7022⟩,⟨true,6414⟩⟩,
        ⟨⟨false,519⟩,⟨false,1101⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6332103638176⟩,⟨false,6333680361919⟩⟩, [
        ⟨⟨false,6308240461648⟩,⟨false,6309833794613⟩⟩,
        ⟨⟨true,497110425403⟩,⟨true,496632575237⟩⟩,
        ⟨⟨false,47555751530⟩,⟨false,47624878931⟩⟩, ⟨⟨true,4657887521⟩,⟨true,4648688179⟩⟩,
        ⟨⟨false,476272010⟩,⟨false,477452965⟩⟩, ⟨⟨true,49642494⟩,⟨true,49493398⟩⟩,
        ⟨⟨false,5250520⟩,⟨false,5269552⟩⟩, ⟨⟨true,565257⟩,⟨true,562397⟩⟩,
        ⟨⟨false,60751⟩,⟨false,61629⟩⟩, ⟨⟨true,6995⟩,⟨true,6344⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6332103638176⟩,⟨false,6333680361919⟩⟩,
        ⟨⟨true,499443195774⟩,⟨true,498965506363⟩⟩,
        ⟨⟨false,47794780671⟩,⟨false,47864029529⟩⟩, ⟨⟨true,4682755356⟩,⟨true,4673529486⟩⟩,
        ⟨⟨false,478907540⟩,⟨false,480092765⟩⟩, ⟨⟨true,49925554⟩,⟨true,49775846⟩⟩,
        ⟨⟨false,5281144⟩,⟨false,5300250⟩⟩, ⟨⟨true,568607⟩,⟨true,565741⟩⟩,
        ⟨⟨false,61119⟩,⟨false,62002⟩⟩, ⟨⟨true,7038⟩,⟨true,6382⟩⟩,
        ⟨⟨false,503⟩,⟨false,1133⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6347600992184⟩,⟨false,6349182004739⟩⟩, [
        ⟨⟨false,6323685694884⟩,⟨false,6325283369340⟩⟩,
        ⟨⟨true,495845226029⟩,⟨true,495366315361⟩⟩,
        ⟨⟨false,47659686976⟩,⟨false,47728966602⟩⟩, ⟨⟨true,4649324524⟩,⟨true,4640107398⟩⟩,
        ⟨⟨false,476979524⟩,⟨false,478162391⟩⟩, ⟨⟨true,49583892⟩,⟨true,49434556⟩⟩,
        ⟨⟨false,5255366⟩,⟨false,5274466⟩⟩, ⟨⟨true,564876⟩,⟨true,561964⟩⟩,
        ⟨⟨false,60761⟩,⟨false,61687⟩⟩, ⟨⟨true,7011⟩,⟨true,6312⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6347600992184⟩,⟨false,6349182004739⟩⟩,
        ⟨⟨true,498173702239⟩,⟨true,497694954063⟩⟩,
        ⟨⟨false,47899070918⟩,⟨false,47968472087⟩⟩, ⟨⟨true,4674162956⟩,⟨true,4664919284⟩⟩,
        ⟨⟨false,479617496⟩,⟨false,480804636⟩⟩, ⟨⟨true,49866746⟩,⟨true,49716801⟩⟩,
        ⟨⟨false,5286010⟩,⟨false,5305181⟩⟩, ⟨⟨true,568223⟩,⟨true,565306⟩⟩,
        ⟨⟨false,61129⟩,⟨false,62060⟩⟩, ⟨⟨true,7054⟩,⟨true,6350⟩⟩,
        ⟨⟨false,487⟩,⟨false,1165⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6357734215442⟩,⟨false,6359318474300⟩⟩, [
        ⟨⟨false,6333770910904⟩,⟨false,6335371868688⟩⟩,
        ⟨⟨true,494863880912⟩,⟨true,494384190403⟩⟩,
        ⟨⟨false,47755372377⟩,⟨false,47824777176⟩⟩, ⟨⟨true,4639975536⟩,⟨true,4630741265⟩⟩,
        ⟨⟨false,477894859⟩,⟨false,479079884⟩⟩, ⟨⟨true,49494111⟩,⟨true,49344474⟩⟩,
        ⟨⟨false,5264172⟩,⟨false,5283349⟩⟩, ⟨⟨true,564028⟩,⟨true,561067⟩⟩,
        ⟨⟨false,60822⟩,⟨false,61796⟩⟩, ⟨⟨true,7027⟩,⟨true,6280⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6357734215442⟩,⟨false,6359318474300⟩⟩,
        ⟨⟨true,497187666451⟩,⟨true,496708139703⟩⟩,
        ⟨⟨false,47995215569⟩,⟨false,48064742037⟩⟩, ⟨⟨true,4664768913⟩,⟨true,4655508060⟩⟩,
        ⟨⟨false,480537259⟩,⟨false,481726565⟩⟩, ⟨⟨true,49776528⟩,⟨true,49626283⟩⟩,
        ⟨⟨false,5294859⟩,⟨false,5314106⟩⟩, ⟨⟨true,567373⟩,⟨true,564405⟩⟩,
        ⟨⟨false,61191⟩,⟨false,62170⟩⟩, ⟨⟨true,7070⟩,⟨true,6318⟩⟩,
        ⟨⟨false,471⟩,⟨false,1197⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6364305116103⟩,⟨false,6365891768677⟩⟩, [
        ⟨⟨false,6340300069984⟩,⟨false,6341903445842⟩⟩,
        ⟨⟨true,494127667637⟩,⟨true,493647406144⟩⟩,
        ⟨⟨false,47838513949⟩,⟨false,47908018886⟩⟩, ⟨⟨true,4630571805⟩,⟨true,4621321875⟩⟩,
        ⟨⟨false,478960108⟩,⟨false,480147422⟩⟩, ⟨⟨true,49373269⟩,⟨true,49223282⟩⟩,
        ⟨⟨false,5277882⟩,⟨false,5297148⟩⟩, ⟨⟨true,562489⟩,⟨true,559475⟩⟩,
        ⟨⟨false,60976⟩,⟨false,61998⟩⟩, ⟨⟨true,7031⟩,⟨true,6236⟩⟩,
        ⟨⟨false,450⟩,⟨false,1224⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6364305116103⟩,⟨false,6365891768677⟩⟩,
        ⟨⟨true,496446731874⟩,⟨true,495966634873⟩⟩,
        ⟨⟨false,48078891972⟩,⟨false,48148518755⟩⟩, ⟨⟨true,4655304502⟩,⟨true,4646027941⟩⟩,
        ⟨⟨false,481609405⟩,⟨false,482801006⟩⟩, ⟨⟨true,49654904⟩,⟨true,49504305⟩⟩,
        ⟨⟨false,5308659⟩,⟨false,5327994⟩⟩, ⟨⟨true,565822⟩,⟨true,562803⟩⟩,
        ⟨⟨false,61346⟩,⟨false,62374⟩⟩, ⟨⟨true,7074⟩,⟨true,6273⟩⟩,
        ⟨⟨false,455⟩,⟨false,1229⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5274008063125⟩,⟨false,5280360236714⟩⟩, [
        ⟨⟨false,5242168237112⟩,⟨false,5248525032708⟩⟩,
        ⟨⟨true,577225261280⟩,⟨true,576088086283⟩⟩,
        ⟨⟨false,63394549063⟩,⟨false,63568624311⟩⟩, ⟨⟨true,7010095602⟩,⟨true,6985446881⟩⟩,
        ⟨⟨false,770742036⟩,⟨false,774073287⟩⟩, ⟨⟨true,85587405⟩,⟨true,85150838⟩⟩,
        ⟨⟨false,9419438⟩,⟨false,9475447⟩⟩, ⟨⟨true,1050387⟩,⟨true,1043286⟩⟩,
        ⟨⟨false,115683⟩,⟨false,116598⟩⟩, ⟨⟨true,12977⟩,⟨true,12824⟩⟩,
        ⟨⟨false,1403⟩,⟨false,1467⟩⟩, ⟨⟨true,187⟩,⟨true,133⟩⟩], [
        ⟨⟨false,5274008063125⟩,⟨false,5280360236714⟩⟩,
        ⟨⟨true,580735950532⟩,⟨true,579596544771⟩⟩,
        ⟨⟨false,63781659249⟩,⟨false,63956287049⟩⟩, ⟨⟨true,7052958860⟩,⟨true,7028214788⟩⟩,
        ⟨⟨false,775473095⟩,⟨false,778818737⟩⟩, ⟨⟨true,86113451⟩,⟨true,85674854⟩⟩,
        ⟨⟨false,9477552⟩,⟨false,9533834⟩⟩, ⟨⟨true,1056871⟩,⟨true,1049739⟩⟩,
        ⟨⟨false,116400⟩,⟨false,117321⟩⟩, ⟨⟨true,13056⟩,⟨true,12907⟩⟩,
        ⟨⟨false,1411⟩,⟨false,1477⟩⟩, ⟨⟨true,187⟩,⟨true,134⟩⟩, ⟨⟨true,9⟩,⟨false,45⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8613443183534⟩,⟨false,8623321490711⟩⟩, [
        ⟨⟨false,8566276373608⟩,⟨false,8576165410849⟩⟩,
        ⟨⟨true,896136239567⟩,⟨true,894396891533⟩⟩,
        ⟨⟨false,93929789223⟩,⟨false,94187370674⟩⟩, ⟨⟨true,9955064037⟩,⟨true,9919875837⟩⟩,
        ⟨⟨false,1053232852⟩,⟨false,1057824799⟩⟩, ⟨⟨true,112974619⟩,⟨true,112392331⟩⟩,
        ⟨⟨false,12050843⟩,⟨false,12123325⟩⟩, ⟨⟨true,1306834⟩,⟨true,1297874⟩⟩,
        ⟨⟨false,140339⟩,⟨false,141490⟩⟩, ⟨⟨true,15419⟩,⟨true,15195⟩⟩,
        ⟨⟨false,1612⟩,⟨false,1727⟩⟩, ⟨⟨true,236⟩,⟨true,131⟩⟩], [
        ⟨⟨false,8613443183534⟩,⟨false,8623321490711⟩⟩,
        ⟨⟨true,901120532223⟩,⟨true,899378280468⟩⟩,
        ⟨⟨false,94458696175⟩,⟨false,94717018191⟩⟩, ⟨⟨true,10011631526⟩,⟨true,9976317772⟩⟩,
        ⟨⟨false,1059284780⟩,⟨false,1063895216⟩⟩, ⟨⟨true,113628981⟩,⟨true,113044148⟩⟩,
        ⟨⟨false,12121340⟩,⟨false,12194161⟩⟩, ⟨⟨true,1314527⟩,⟨true,1305530⟩⟩,
        ⟨⟨false,141174⟩,⟨false,142330⟩⟩, ⟨⟨true,15510⟩,⟨true,15289⟩⟩,
        ⟨⟨false,1620⟩,⟨false,1739⟩⟩, ⟨⟨true,236⟩,⟨true,132⟩⟩, ⟨⟨true,25⟩,⟨false,77⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10709855702235⟩,⟨false,10721636409208⟩⟩, [
        ⟨⟨false,10655701999613⟩,⟨false,10667498266420⟩⟩,
        ⟨⟨true,1066815887866⟩,⟨true,1064763780636⟩⟩,
        ⟨⟨false,107855900528⟩,⟨false,108152159239⟩⟩,
        ⟨⟨true,11100481820⟩,⟨true,11061028431⟩⟩, ⟨⟨false,1146968924⟩,⟨false,1152003038⟩⟩,
        ⟨⟨true,120736602⟩,⟨true,120110168⟩⟩, ⟨⟨false,12687754⟩,⟨false,12764555⟩⟩,
        ⟨⟨true,1359942⟩,⟨true,1350541⟩⟩, ⟨⟨false,144685⟩,⟨false,145918⟩⟩,
        ⟨⟨true,15811⟩,⟨true,15535⟩⟩, ⟨⟨false,1617⟩,⟨false,1781⟩⟩, ⟨⟨true,268⟩,⟨true,115⟩⟩], [
        ⟨⟨false,10709855702235⟩,⟨false,10721636409208⟩⟩,
        ⟨⟨true,1072372867660⟩,⟨true,1070317703107⟩⟩,
        ⟨⟨false,108431836625⟩,⟨false,108728894504⟩⟩,
        ⟨⟨true,11160930210⟩,⟨true,11121342587⟩⟩, ⟨⟨false,1153340414⟩,⟨false,1158394061⟩⟩,
        ⟨⟨true,121417512⟩,⟨true,120788418⟩⟩, ⟨⟨false,12760440⟩,⟨false,12837593⟩⟩,
        ⟨⟨true,1367817⟩,⟨true,1358377⟩⟩, ⟨⟨false,145533⟩,⟨false,146772⟩⟩,
        ⟨⟨true,15903⟩,⟨true,15629⟩⟩, ⟨⟨false,1625⟩,⟨false,1793⟩⟩, ⟨⟨true,268⟩,⟨true,116⟩⟩,
        ⟨⟨true,41⟩,⟨false,109⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12014679866460⟩,⟨false,12027451030116⟩⟩, [
        ⟨⟨false,11957563358362⟩,⟨false,11970353203982⟩⟩,
        ⟨⟨true,1154506481984⟩,⟨true,1152294580262⟩⟩,
        ⟨⟨false,113762964361⟩,⟨false,114076437806⟩⟩,
        ⟨⟨true,11502188411⟩,⟨true,11461122798⟩⟩, ⟨⟨false,1174164145⟩,⟨false,1179338940⟩⟩,
        ⟨⟨true,122603266⟩,⟨true,121965040⟩⟩, ⟨⟨false,12814676⟩,⟨false,12892465⟩⟩,
        ⟨⟨true,1368752⟩,⟨true,1359235⟩⟩, ⟨⟨false,145261⟩,⟨false,146547⟩⟩,
        ⟨⟨true,15878⟩,⟨true,15553⟩⟩, ⟨⟨false,1601⟩,⟨false,1813⟩⟩, ⟨⟨true,300⟩,⟨true,99⟩⟩], [
        ⟨⟨false,12014679866460⟩,⟨false,12027451030116⟩⟩,
        ⟨⟨true,1160264150752⟩,⟨true,1158049179129⟩⟩,
        ⟨⟨false,114352540930⟩,⟨false,114666829973⟩⟩,
        ⟨⟨true,11563569385⟩,⟨true,11522367328⟩⟩, ⟨⟨false,1180599307⟩,⟨false,1185793860⟩⟩,
        ⟨⟨true,123288570⟩,⟨true,122647662⟩⟩, ⟨⟨false,12887661⟩,⟨false,12965805⟩⟩,
        ⟨⟨true,1376648⟩,⟨true,1367092⟩⟩, ⟨⟨false,146110⟩,⟨false,147403⟩⟩,
        ⟨⟨true,15970⟩,⟨true,15647⟩⟩, ⟨⟨false,1609⟩,⟨false,1825⟩⟩, ⟨⟨true,300⟩,⟨true,100⟩⟩,
        ⟨⟨true,57⟩,⟨false,141⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12819870563537⟩,⟨false,12833133506487⟩⟩, [
        ⟨⟨false,12761620783772⟩,⟨false,12774904141530⟩⟩,
        ⟨⟨true,1197081665278⟩,⟨true,1194789333728⟩⟩,
        ⟨⟨false,116022516891⟩,⟨false,116343247495⟩⟩,
        ⟨⟨true,11623596153⟩,⟨true,11581978033⟩⟩, ⟨⟨false,1180664941⟩,⟨false,1185878592⟩⟩,
        ⟨⟨true,122957465⟩,⟨true,122316601⟩⟩, ⟨⟨false,12833773⟩,⟨false,12911765⟩⟩,
        ⟨⟨true,1369831⟩,⟨true,1360257⟩⟩, ⟨⟨false,145293⟩,⟨false,146628⟩⟩,
        ⟨⟨true,15910⟩,⟨true,15537⟩⟩, ⟨⟨false,1585⟩,⟨false,1845⟩⟩, ⟨⟨true,332⟩,⟨true,83⟩⟩], [
        ⟨⟨false,12819870563537⟩,⟨false,12833133506487⟩⟩,
        ⟨⟨true,1202899938863⟩,⟨true,1200604547280⟩⟩,
        ⟨⟨false,116615353939⟩,⟨false,116936904188⟩⟩,
        ⟨⟨true,11685153931⟩,⟨true,11643398900⟩⟩, ⟨⟨false,1187109688⟩,⟨false,1192343139⟩⟩,
        ⟨⟨true,123643299⟩,⟨true,122999748⟩⟩, ⟨⟨false,12906786⟩,⟨false,12985132⟩⟩,
        ⟨⟨true,1377727⟩,⟨true,1368115⟩⟩, ⟨⟨false,146142⟩,⟨false,147485⟩⟩,
        ⟨⟨true,16002⟩,⟨true,15631⟩⟩, ⟨⟨false,1593⟩,⟨false,1857⟩⟩, ⟨⟨true,332⟩,⟨true,84⟩⟩,
        ⟨⟨true,73⟩,⟨false,173⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13312496208331⟩,⟨false,13325987000512⟩⟩, [
        ⟨⟨false,13253878306195⟩,⟨false,13267390335783⟩⟩,
        ⟨⟨true,1216016523422⟩,⟨true,1213684049580⟩⟩,
        ⟨⟨false,116756239512⟩,⟨false,117079796367⟩⟩,
        ⟨⟨true,11652566033⟩,⟨true,11610785206⟩⟩, ⟨⟨false,1181807648⟩,⟨false,1187029912⟩⟩,
        ⟨⟨true,123003676⟩,⟨true,122362348⟩⟩, ⟨⟨false,12835600⟩,⟨false,12913659⟩⟩,
        ⟨⟨true,1369931⟩,⟨true,1360309⟩⟩, ⟨⟨false,145277⟩,⟨false,146660⟩⟩,
        ⟨⟨true,15942⟩,⟨true,15521⟩⟩, ⟨⟨false,1569⟩,⟨false,1877⟩⟩, ⟨⟨true,364⟩,⟨true,67⟩⟩], [
        ⟨⟨false,13312496208331⟩,⟨false,13325987000512⟩⟩,
        ⟨⟨true,1221849243995⟩,⟨true,1219513716087⟩⟩,
        ⟨⟨false,117349649876⟩,⟨false,117674027221⟩⟩,
        ⟨⟨true,11714146848⟩,⟨true,11672229036⟩⟩, ⟨⟨false,1188253323⟩,⟨false,1193495394⟩⟩,
        ⟨⟨true,123689549⟩,⟨true,123045533⟩⟩, ⟨⟨false,12908615⟩,⟨false,12987026⟩⟩,
        ⟨⟨true,1377828⟩,⟨true,1368167⟩⟩, ⟨⟨false,146126⟩,⟨false,147517⟩⟩,
        ⟨⟨true,16034⟩,⟨true,15615⟩⟩, ⟨⟨false,1577⟩,⟨false,1889⟩⟩, ⟨⟨true,364⟩,⟨true,68⟩⟩,
        ⟨⟨true,89⟩,⟨false,205⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13611314234825⟩,⟨false,13624898960152⟩⟩, [
        ⟨⟨false,13552608466202⟩,⟨false,13566214739290⟩⟩,
        ⟨⟨true,1223157069396⟩,⟨true,1220804483650⟩⟩,
        ⟨⟨false,116931156415⟩,⟨false,117255667609⟩⟩,
        ⟨⟨true,11657015374⟩,⟨true,11615198278⟩⟩, ⟨⟨false,1181921568⟩,⟨false,1187145122⟩⟩,
        ⟨⟨true,123006736⟩,⟨true,122365329⟩⟩, ⟨⟨false,12835657⟩,⟨false,12913766⟩⟩,
        ⟨⟨true,1369963⟩,⟨true,1360293⟩⟩, ⟨⟨false,145261⟩,⟨false,146692⟩⟩,
        ⟨⟨true,15974⟩,⟨true,15505⟩⟩, ⟨⟨false,1553⟩,⟨false,1909⟩⟩, ⟨⟨true,396⟩,⟨true,51⟩⟩], [
        ⟨⟨false,13611314234825⟩,⟨false,13624898960152⟩⟩,
        ⟨⟨true,1228992005228⟩,⟨true,1226636366841⟩⟩,
        ⟨⟨false,117524624001⟩,⟨false,117849955823⟩⟩,
        ⟨⟨true,11718597702⟩,⟨true,11676643612⟩⟩, ⟨⟨false,1188367281⟩,⟨false,1193610647⟩⟩,
        ⟨⟨true,123692609⟩,⟨true,123048516⟩⟩, ⟨⟨false,12908672⟩,⟨false,12987133⟩⟩,
        ⟨⟨true,1377860⟩,⟨true,1368151⟩⟩, ⟨⟨false,146110⟩,⟨false,147549⟩⟩,
        ⟨⟨true,16066⟩,⟨true,15599⟩⟩, ⟨⟨false,1561⟩,⟨false,1921⟩⟩, ⟨⟨true,396⟩,⟨true,52⟩⟩,
        ⟨⟨true,105⟩,⟨false,237⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13791022510834⟩,⟨false,13804637112355⟩⟩, [
        ⟨⟨false,13732307460849⟩,⟨false,13745943673617⟩⟩,
        ⟨⟨true,1224821761391⟩,⟨true,1222458862662⟩⟩,
        ⟨⟨false,116949546599⟩,⟨false,117274274484⟩⟩,
        ⟨⟨true,11657244400⟩,⟨true,11615423317⟩⟩, ⟨⟨false,1181924459⟩,⟨false,1187148121⟩⟩,
        ⟨⟨true,123006803⟩,⟨true,122365347⟩⟩, ⟨⟨false,12835641⟩,⟨false,12913798⟩⟩,
        ⟨⟨true,1369995⟩,⟨true,1360277⟩⟩, ⟨⟨false,145245⟩,⟨false,146724⟩⟩,
        ⟨⟨true,16006⟩,⟨true,15489⟩⟩, ⟨⟨false,1537⟩,⟨false,1941⟩⟩, ⟨⟨true,428⟩,⟨true,35⟩⟩], [
        ⟨⟨false,13791022510834⟩,⟨false,13804637112355⟩⟩,
        ⟨⟨true,1230656810748⟩,⟨true,1228290859364⟩⟩,
        ⟨⟨false,117543015652⟩,⟨false,117868564175⟩⟩,
        ⟨⟨true,11718826747⟩,⟨true,11676868669⟩⟩, ⟨⟨false,1188370172⟩,⟨false,1193613646⟩⟩,
        ⟨⟨true,123692676⟩,⟨true,123048534⟩⟩, ⟨⟨false,12908656⟩,⟨false,12987165⟩⟩,
        ⟨⟨true,1377892⟩,⟨true,1368135⟩⟩, ⟨⟨false,146094⟩,⟨false,147581⟩⟩,
        ⟨⟨true,16098⟩,⟨true,15583⟩⟩, ⟨⟨false,1545⟩,⟨false,1953⟩⟩, ⟨⟨true,428⟩,⟨true,36⟩⟩,
        ⟨⟨true,121⟩,⟨false,269⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13898167225201⟩,⟨false,13911798640125⟩⟩, [
        ⟨⟨false,13839449598433⟩,⟨false,13853102650727⟩⟩,
        ⟨⟨true,1224237801837⟩,⟨true,1221868952053⟩⟩,
        ⟨⟨false,116954637539⟩,⟨false,117279438200⟩⟩,
        ⟨⟨true,11657194407⟩,⟨true,11615372273⟩⟩, ⟨⟨false,1181924966⟩,⟨false,1187148689⟩⟩,
        ⟨⟨true,123006818⟩,⟨true,122365314⟩⟩, ⟨⟨false,12835625⟩,⟨false,12913830⟩⟩,
        ⟨⟨true,1370012⟩,⟨true,1360246⟩⟩, ⟨⟨false,145229⟩,⟨false,146756⟩⟩,
        ⟨⟨true,16023⟩,⟨true,15458⟩⟩, ⟨⟨false,1521⟩,⟨false,1973⟩⟩, ⟨⟨true,445⟩,⟨true,4⟩⟩], [
        ⟨⟨false,13898167225201⟩,⟨false,13911798640125⟩⟩,
        ⟨⟨true,1230072825823⟩,⟨true,1227700923610⟩⟩,
        ⟨⟨false,117548106861⟩,⟨false,117873728162⟩⟩,
        ⟨⟨true,11718776751⟩,⟨true,11676817624⟩⟩, ⟨⟨false,1188370680⟩,⟨false,1193614214⟩⟩,
        ⟨⟨true,123692691⟩,⟨true,123048501⟩⟩, ⟨⟨false,12908640⟩,⟨false,12987197⟩⟩,
        ⟨⟨true,1377909⟩,⟨true,1368104⟩⟩, ⟨⟨false,146078⟩,⟨false,147613⟩⟩,
        ⟨⟨true,16115⟩,⟨true,15552⟩⟩, ⟨⟨false,1529⟩,⟨false,1985⟩⟩, ⟨⟨true,445⟩,⟨true,5⟩⟩,
        ⟨⟨true,137⟩,⟨false,301⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13961497090036⟩,⟨false,13975148464157⟩⟩, [
        ⟨⟨false,13902765847198⟩,⟨false,13916438926745⟩⟩,
        ⟨⟨true,1222956168164⟩,⟨true,1220583353426⟩⟩,
        ⟨⟨false,116981723379⟩,⟨false,117306673743⟩⟩,
        ⟨⟨true,11656599114⟩,⟨true,11614772082⟩⟩, ⟨⟨false,1181938489⟩,⟨false,1187162398⟩⟩,
        ⟨⟨true,123006524⟩,⟨true,122364969⟩⟩, ⟨⟨false,12835612⟩,⟨false,12913865⟩⟩,
        ⟨⟨true,1370028⟩,⟨true,1360214⟩⟩, ⟨⟨false,145213⟩,⟨false,146788⟩⟩,
        ⟨⟨true,16039⟩,⟨true,15426⟩⟩, ⟨⟨false,1505⟩,⟨false,2005⟩⟩, ⟨⟨true,461⟩,⟨false,28⟩⟩], [
        ⟨⟨false,13961497090036⟩,⟨false,13975148464157⟩⟩,
        ⟨⟨true,1228790892852⟩,⟨true,1226415026465⟩⟩,
        ⟨⟨false,117575199514⟩,⟨false,117900970514⟩⟩,
        ⟨⟨true,11718181296⟩,⟨true,11676217272⟩⟩, ⟨⟨false,1188384207⟩,⟨false,1193627926⟩⟩,
        ⟨⟨true,123692397⟩,⟨true,123048156⟩⟩, ⟨⟨false,12908627⟩,⟨false,12987232⟩⟩,
        ⟨⟨true,1377925⟩,⟨true,1368072⟩⟩, ⟨⟨false,146062⟩,⟨false,147645⟩⟩,
        ⟨⟨true,16131⟩,⟨true,15520⟩⟩, ⟨⟨false,1513⟩,⟨false,2017⟩⟩, ⟨⟨true,461⟩,⟨false,27⟩⟩,
        ⟨⟨true,153⟩,⟨false,333⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13998609308348⟩,⟨false,14012278418467⟩⟩, [
        ⟨⟨false,13939854778278⟩,⟨false,13953545663233⟩⟩,
        ⟨⟨true,1221653862861⟩,⟨true,1219278289641⟩⟩,
        ⟨⟨false,117028125126⟩,⟨false,117353251310⟩⟩,
        ⟨⟨true,11654921838⟩,⟨true,11613085805⟩⟩, ⟨⟨false,1181999941⟩,⟨false,1187224317⟩⟩,
        ⟨⟨true,123004267⟩,⟨true,122362644⟩⟩, ⟨⟨false,12835673⟩,⟨false,12913976⟩⟩,
        ⟨⟨true,1370044⟩,⟨true,1360182⟩⟩, ⟨⟨false,145197⟩,⟨false,146820⟩⟩,
        ⟨⟨true,16055⟩,⟨true,15394⟩⟩, ⟨⟨false,1489⟩,⟨false,2037⟩⟩, ⟨⟨true,477⟩,⟨false,60⟩⟩], [
        ⟨⟨false,13998609308348⟩,⟨false,14012278418467⟩⟩,
        ⟨⟨true,1227487745854⟩,⟨true,1225109122030⟩⟩,
        ⟨⟨false,117621632112⟩,⟨false,117947578936⟩⟩,
        ⟨⟨true,11716502875⟩,⟨true,11674529845⟩⟩, ⟨⟨false,1188445700⟩,⟨false,1193689890⟩⟩,
        ⟨⟨true,123690137⟩,⟨true,123045829⟩⟩, ⟨⟨false,12908688⟩,⟨false,12987344⟩⟩,
        ⟨⟨true,1377941⟩,⟨true,1368040⟩⟩, ⟨⟨false,146046⟩,⟨false,147677⟩⟩,
        ⟨⟨true,16147⟩,⟨true,15488⟩⟩, ⟨⟨false,1497⟩,⟨false,2049⟩⟩, ⟨⟨true,477⟩,⟨false,59⟩⟩,
        ⟨⟨true,169⟩,⟨false,365⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14020171644361⟩,⟨false,14033854665276⟩⟩, [
        ⟨⟨false,13961389843749⟩,⟨false,13975094693547⟩⟩,
        ⟨⟨true,1220575741953⟩,⟨true,1218198207510⟩⟩,
        ⟨⟨false,117082492217⟩,⟨false,117407787493⟩⟩,
        ⟨⟨true,11652160162⟩,⟨true,11610312126⟩⟩, ⟨⟨false,1182141218⟩,⟨false,1187366416⟩⟩,
        ⟨⟨true,122997012⟩,⟨true,122355290⟩⟩, ⟨⟨false,12836027⟩,⟨false,12914381⟩⟩,
        ⟨⟨true,1370049⟩,⟨true,1360138⟩⟩, ⟨⟨false,145181⟩,⟨false,146852⟩⟩,
        ⟨⟨true,16071⟩,⟨true,15362⟩⟩, ⟨⟨false,1473⟩,⟨false,2069⟩⟩, ⟨⟨true,493⟩,⟨false,92⟩⟩], [
        ⟨⟨false,14020171644361⟩,⟨false,14033854665276⟩⟩,
        ⟨⟨true,1226408239744⟩,⟨true,1224027655603⟩⟩,
        ⟨⟨false,117676070077⟩,⟨false,118002186026⟩⟩,
        ⟨⟨true,11713737548⟩,⟨true,11671752507⟩⟩, ⟨⟨false,1188587166⟩,⟨false,1193832181⟩⟩,
        ⟨⟨true,123682872⟩,⟨true,123038469⟩⟩, ⟨⟨false,12909042⟩,⟨false,12987749⟩⟩,
        ⟨⟨true,1377946⟩,⟨true,1367996⟩⟩, ⟨⟨false,146030⟩,⟨false,147709⟩⟩,
        ⟨⟨true,16163⟩,⟨true,15456⟩⟩, ⟨⟨false,1481⟩,⟨false,2081⟩⟩, ⟨⟨true,493⟩,⟨false,91⟩⟩,
        ⟨⟨true,185⟩,⟨false,397⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14032592320721⟩,⟨false,14046285487948⟩⟩, [
        ⟨⟨false,13973784066343⟩,⟨false,13987499097961⟩⟩,
        ⟨⟨true,1219768981963⟩,⟨true,1217390025123⟩⟩,
        ⟨⟨false,117135233057⟩,⟨false,117460676226⟩⟩,
        ⟨⟨true,11648697188⟩,⟨true,11606835845⟩⟩, ⟨⟨false,1182369575⟩,⟨false,1187595915⟩⟩,
        ⟨⟨true,122981912⟩,⟨true,122340051⟩⟩, ⟨⟨false,12837010⟩,⟨false,12915417⟩⟩,
        ⟨⟨true,1370006⟩,⟨true,1360046⟩⟩, ⟨⟨false,145165⟩,⟨false,146884⟩⟩,
        ⟨⟨true,16087⟩,⟨true,15330⟩⟩, ⟨⟨false,1457⟩,⟨false,2101⟩⟩, ⟨⟨true,509⟩,⟨false,124⟩⟩], [
        ⟨⟨false,14032592320721⟩,⟨false,14046285487948⟩⟩,
        ⟨⟨true,1225599742755⟩,⟨true,1223217736799⟩⟩,
        ⟨⟨false,117728925465⟩,⟨false,118055189394⟩⟩,
        ⟨⟨true,11710266987⟩,⟨true,11668268627⟩⟩, ⟨⟨false,1188816028⟩,⟨false,1194062185⟩⟩,
        ⟨⟨true,123667736⟩,⟨true,123023198⟩⟩, ⟨⟨false,12910025⟩,⟨false,12988788⟩⟩,
        ⟨⟨true,1377903⟩,⟨true,1367904⟩⟩, ⟨⟨false,146014⟩,⟨false,147741⟩⟩,
        ⟨⟨true,16179⟩,⟨true,15424⟩⟩, ⟨⟨false,1465⟩,⟨false,2113⟩⟩, ⟨⟨true,509⟩,⟨false,123⟩⟩,
        ⟨⟨true,201⟩,⟨false,429⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14039685896642⟩,⟨false,14053386108799⟩⟩, [
        ⟨⟨false,13980854761101⟩,⟨false,13994576857466⟩⟩,
        ⟨⟨true,1219201934184⟩,⟨true,1216821950304⟩⟩,
        ⟨⟨false,117180839993⟩,⟨false,117506405074⟩⟩,
        ⟨⟨true,11645018450⟩,⟨true,11603143926⟩⟩, ⟨⟨false,1182667167⟩,⟨false,1187894861⟩⟩,
        ⟨⟨true,122957789⟩,⟨true,122315751⟩⟩, ⟨⟨false,12838949⟩,⟨false,12917418⟩⟩,
        ⟨⟨true,1369869⟩,⟨true,1359861⟩⟩, ⟨⟨false,145153⟩,⟨false,146920⟩⟩,
        ⟨⟨true,16103⟩,⟨true,15298⟩⟩, ⟨⟨false,1441⟩,⟨false,2133⟩⟩, ⟨⟨true,525⟩,⟨false,156⟩⟩], [
        ⟨⟨false,14039685896642⟩,⟨false,14053386108799⟩⟩,
        ⟨⟨true,1225030849277⟩,⟨true,1222647816297⟩⟩,
        ⟨⟨false,117774681711⟩,⟨false,118101067695⟩⟩,
        ⟨⟨true,11706576135⟩,⟨true,11664564574⟩⟩, ⟨⟨false,1189114603⟩,⟨false,1194362120⟩⟩,
        ⟨⟨true,123643531⟩,⟨true,122998820⟩⟩, ⟨⟨false,12911971⟩,⟨false,12990794⟩⟩,
        ⟨⟨true,1377766⟩,⟨true,1367718⟩⟩, ⟨⟨false,146002⟩,⟨false,147777⟩⟩,
        ⟨⟨true,16195⟩,⟨true,15392⟩⟩, ⟨⟨false,1449⟩,⟨false,2145⟩⟩, ⟨⟨true,525⟩,⟨false,155⟩⟩,
        ⟨⟨true,217⟩,⟨false,461⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14043702470291⟩,⟨false,14057407397528⟩⟩, [
        ⟨⟨false,13984853039976⟩,⟨false,13998579860255⟩⟩,
        ⟨⟨true,1218820582231⟩,⟨true,1216439870925⟩⟩,
        ⟨⟨false,117217288344⟩,⟨false,117542950089⟩⟩,
        ⟨⟨true,11641527685⟩,⟨true,11599641066⟩⟩, ⟨⟨false,1183002174⟩,⟨false,1188231324⟩⟩,
        ⟨⟨true,122925592⟩,⟨true,122283345⟩⟩, ⟨⟨false,12842031⟩,⟨false,12920566⟩⟩,
        ⟨⟨true,1369594⟩,⟨true,1359534⟩⟩, ⟨⟨false,145158⟩,⟨false,146974⟩⟩,
        ⟨⟨true,16119⟩,⟨true,15266⟩⟩, ⟨⟨false,1425⟩,⟨false,2165⟩⟩, ⟨⟨true,541⟩,⟨false,188⟩⟩], [
        ⟨⟨false,14043702470291⟩,⟨false,14057407397528⟩⟩,
        ⟨⟨true,1224647745117⟩,⟨true,1222263984227⟩⟩,
        ⟨⟨false,117811298232⟩,⟨false,118137781057⟩⟩,
        ⟨⟨true,11703069195⟩,⟨true,11661045508⟩⟩, ⟨⟨false,1189451171⟩,⟨false,1194700146⟩⟩,
        ⟨⟨true,123611184⟩,⟨true,122966262⟩⟩, ⟨⟨false,12915067⟩,⟨false,12993955⟩⟩,
        ⟨⟨true,1377489⟩,⟨true,1367391⟩⟩, ⟨⟨false,146008⟩,⟨false,147831⟩⟩,
        ⟨⟨true,16211⟩,⟨true,15360⟩⟩, ⟨⟨false,1433⟩,⟨false,2177⟩⟩, ⟨⟨true,541⟩,⟨false,187⟩⟩,
        ⟨⟨true,233⟩,⟨false,493⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14045957315770⟩,⟨false,14059665307750⟩⟩, [
        ⟨⟨false,13987094086046⟩,⟨false,14000823973162⟩⟩,
        ⟨⟨true,1218572638995⟩,⟨true,1216191423617⟩⟩,
        ⟨⟨false,117244762767⟩,⟨false,117570498996⟩⟩,
        ⟨⟨true,11638478560⟩,⟨true,11596581475⟩⟩, ⟨⟨false,1183341081⟩,⟨false,1188571674⟩⟩,
        ⟨⟨true,122887882⟩,⟨true,122245405⟩⟩, ⟨⟨false,12846215⟩,⟨false,12924821⟩⟩,
        ⟨⟨true,1369148⟩,⟨true,1359037⟩⟩, ⟨⟨false,145186⟩,⟨false,147051⟩⟩,
        ⟨⟨true,16135⟩,⟨true,15234⟩⟩, ⟨⟨false,1409⟩,⟨false,2197⟩⟩, ⟨⟨true,557⟩,⟨false,220⟩⟩], [
        ⟨⟨false,14045957315770⟩,⟨false,14059665307750⟩⟩,
        ⟨⟨true,1224398270374⟩,⟨true,1222014004592⟩⟩,
        ⟨⟨false,117838942892⟩,⟨false,118165500409⟩⟩,
        ⟨⟨true,11700001116⟩,⟨true,11657966923⟩⟩, ⟨⟨false,1189792192⟩,⟨false,1195042615⟩⟩,
        ⟨⟨true,123573239⟩,⟨true,122928084⟩⟩, ⟨⟨false,12919278⟩,⟨false,12998235⟩⟩,
        ⟨⟨true,1377039⟩,⟨true,1366891⟩⟩, ⟨⟨false,146037⟩,⟨false,147908⟩⟩,
        ⟨⟨true,16227⟩,⟨true,15328⟩⟩, ⟨⟨false,1417⟩,⟨false,2209⟩⟩, ⟨⟨true,557⟩,⟨false,219⟩⟩,
        ⟨⟨true,249⟩,⟨false,525⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,206158430208⟩,⟨false,215975498313⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,206158430208⟩,⟨false,215975498313⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z66B1
