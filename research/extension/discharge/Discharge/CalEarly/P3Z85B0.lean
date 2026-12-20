import Discharge.CalEarly.P3Z85D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z85B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z85D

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

private def midA : Iv := ⟨⟨false,22680804565851⟩,⟨false,22682843313051⟩⟩
private def halfA : Iv := ⟨⟨false,4014966883097⟩,⟨false,4015030180625⟩⟩
private def midB : Iv := ⟨⟨false,30733913338683⟩,⟨false,30734964361047⟩⟩
private def halfB : Iv := ⟨⟨false,4037090867369⟩,⟨false,4038141889733⟩⟩
private def midDiff : Iv := ⟨⟨true,8053108772834⟩,⟨true,8052121047993⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140598940151⟩,⟨true,4140542411070⟩⟩,
    ⟨⟨false,132046115980⟩,⟨false,132047042207⟩⟩, ⟨⟨false,1179565257⟩,⟨false,1179656136⟩⟩,
    ⟨⟨true,13613712⟩,⟨true,13613581⟩⟩, ⟨⟨true,1047650⟩,⟨true,1047557⟩⟩,
    ⟨⟨false,10895⟩,⟨false,10900⟩⟩, ⟨⟨false,1362⟩,⟨false,1366⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140544343075⟩,⟨false,4140597043997⟩⟩,
    ⟨⟨false,128148850353⟩,⟨false,128184866122⟩⟩, ⟨⟨false,1388042143⟩,⟨false,1388713231⟩⟩,
    ⟨⟨true,11192972⟩,⟨true,11180267⟩⟩, ⟨⟨true,1183190⟩,⟨true,1181913⟩⟩,
    ⟨⟨false,4099⟩,⟨false,4123⟩⟩, ⟨⟨false,1717⟩,⟨false,1726⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1839438295847⟩,⟨false,1840044050500⟩⟩, [
        ⟨⟨false,1827891942073⟩,⟨false,1828503892185⟩⟩,
        ⟨⟨true,205061160613⟩,⟨true,204891459121⟩⟩,
        ⟨⟨false,22998223944⟩,⟨false,23028854382⟩⟩, ⟨⟨true,2589749446⟩,⟨true,2584978288⟩⟩,
        ⟨⟨false,290941571⟩,⟨false,291631105⟩⟩, ⟨⟨true,32884714⟩,⟨true,32789444⟩⟩,
        ⟨⟨false,3700264⟩,⟨false,3713064⟩⟩, ⟨⟨true,419813⟩,⟨true,418098⟩⟩,
        ⟨⟨false,47289⟩,⟨false,47541⟩⟩, ⟨⟨true,5409⟩,⟨true,5336⟩⟩,
        ⟨⟨false,582⟩,⟨false,635⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1839438295847⟩,⟨false,1840044050500⟩⟩,
        ⟨⟨true,206358940954⟩,⟨true,206189268460⟩⟩,
        ⟨⟨false,23144294688⟩,⟨false,23174998451⟩⟩, ⟨⟨true,2606228987⟩,⟨true,2601440762⟩⟩,
        ⟨⟨false,292799373⟩,⟨false,293491844⟩⟩, ⟨⟨true,33095088⟩,⟨true,32999372⟩⟩,
        ⟨⟨false,3724017⟩,⟨false,3736877⟩⟩, ⟨⟨true,422510⟩,⟨true,420791⟩⟩,
        ⟨⟨false,47594⟩,⟨false,47847⟩⟩, ⟨⟨true,5444⟩,⟨true,5371⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3177725249087⟩,⟨false,3178720825592⟩⟩, [
        ⟨⟨false,3159805344212⟩,⟨false,3160811558382⟩⟩,
        ⟨⟨true,335127895791⟩,⟨true,334846115029⟩⟩,
        ⟨⟨false,35701128228⟩,⟨false,35750077938⟩⟩, ⟨⟨true,3836226353⟩,⟨true,3828923499⟩⟩,
        ⟨⟨false,412974379⟩,⟨false,413986326⟩⟩, ⟨⟨true,44916576⟩,⟨true,44782150⟩⟩,
        ⟨⟨false,4880874⟩,⟨false,4898306⟩⟩, ⟨⟨true,536784⟩,⟨true,534504⟩⟩,
        ⟨⟨false,58767⟩,⟨false,59123⟩⟩, ⟨⟨true,6577⟩,⟨true,6449⟩⟩,
        ⟨⟨false,671⟩,⟨false,772⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3177725249087⟩,⟨false,3178720825592⟩⟩,
        ⟨⟨true,337049753228⟩,⟨true,336768065739⟩⟩,
        ⟨⟨false,35908428608⟩,⟨false,35957482512⟩⟩, ⟨⟨true,3858730024⟩,⟨true,3851403335⟩⟩,
        ⟨⟨false,415424564⟩,⟨false,416440494⟩⟩, ⟨⟨true,45185509⟩,⟨true,45050496⟩⟩,
        ⟨⟨false,4910398⟩,⟨false,4927905⟩⟩, ⟨⟨true,540055⟩,⟨true,537767⟩⟩,
        ⟨⟨false,59131⟩,⟨false,59484⟩⟩, ⟨⟨true,6617⟩,⟨true,6490⟩⟩,
        ⟨⟨false,675⟩,⟨false,779⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4143323240931⟩,⟨false,4144563403864⟩⟩, [
        ⟨⟨false,4122072110074⟩,⟨false,4123325909515⟩⟩,
        ⟨⟨true,415048668630⟩,⟨true,414693190256⟩⟩,
        ⟨⟨false,42343635720⟩,⟨false,42403257535⟩⟩, ⟨⟨true,4391492142⟩,⟨true,4382910422⟩⟩,
        ⟨⟨false,459291673⟩,⟨false,460443923⟩⟩, ⟨⟨true,48813100⟩,⟨true,48664017⟩⟩,
        ⟨⟨false,5206973⟩,⟨false,5225916⟩⟩, ⟨⟨true,564405⟩,⟨true,561950⟩⟩,
        ⟨⟨false,61060⟩,⟨false,61477⟩⟩, ⟨⟨true,6799⟩,⟨true,6621⟩⟩,
        ⟨⟨false,663⟩,⟨false,813⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4143323240931⟩,⟨false,4144563403864⟩⟩,
        ⟨⟨true,417248298554⟩,⟨true,416892967992⟩⟩,
        ⟨⟨false,42574164606⟩,⟨false,42633902817⟩⟩, ⟨⟨true,4415945087⟩,⟨true,4407337066⟩⟩,
        ⟨⟨false,461905409⟩,⟨false,463061979⟩⟩, ⟨⟨true,49095846⟩,⟨true,48946134⟩⟩,
        ⟨⟨false,5237660⟩,⟨false,5256682⟩⟩, ⟨⟨true,567777⟩,⟨true,565311⟩⟩,
        ⟨⟨false,61436⟩,⟨false,61847⟩⟩, ⟨⟨true,6840⟩,⟨true,6662⟩⟩,
        ⟨⟨false,667⟩,⟨false,820⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4834241313177⟩,⟨false,4835630274881⟩⟩, [
        ⟨⟨false,4811371145060⟩,⟨false,4812775644065⟩⟩,
        ⟨⟨true,462187605938⟩,⟨true,461783747634⟩⟩,
        ⟨⟨false,45572954637⟩,⟨false,45638588706⟩⟩, ⟨⟨true,4614381123⟩,⟨true,4605194308⟩⟩,
        ⟨⟨false,474647995⟩,⟨false,475855691⟩⟩, ⟨⟨true,49882579⟩,⟨true,49728653⟩⟩,
        ⟨⟨false,5281023⟩,⟨false,5300404⟩⟩, ⟨⟨true,569631⟩,⟨true,567097⟩⟩,
        ⟨⟨false,61398⟩,⟨false,61866⟩⟩, ⟨⟨true,6848⟩,⟨true,6622⟩⟩,
        ⟨⟨false,647⟩,⟨false,845⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4834241313177⟩,⟨false,4835630274881⟩⟩,
        ⟨⟨true,464498645279⟩,⟨true,464094969205⟩⟩,
        ⟨⟨false,45811182587⟩,⟨false,45876937533⟩⟩, ⟨⟨true,4639368641⟩,⟨true,4630154728⟩⟩,
        ⟨⟨false,477298863⟩,⟨false,478510973⟩⟩, ⟨⟨true,50167926⟩,⟨true,50013360⟩⟩,
        ⟨⟨false,5311889⟩,⟨false,5331352⟩⟩, ⟨⟨true,573015⟩,⟨true,570475⟩⟩,
        ⟨⟨false,61774⟩,⟨false,62238⟩⟩, ⟨⟨true,6889⟩,⟨true,6663⟩⟩,
        ⟨⟨false,651⟩,⟨false,852⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5324516416171⟩,⟨false,5325992389072⟩⟩, [
        ⟨⟨false,5300937090997⟩,⟨false,5302429716568⟩⟩,
        ⟨⟨true,488453121992⟩,⟨true,488017485845⟩⟩,
        ⟨⟨false,46987489987⟩,⟨false,47056351863⟩⟩, ⟨⟨true,4691376831⟩,⟨true,4681929711⟩⟩,
        ⟨⟨false,478835088⟩,⟨false,480061836⟩⟩, ⟨⟨true,50113668⟩,⟨true,49958390⟩⟩,
        ⟨⟨false,5293680⟩,⟨false,5313184⟩⟩, ⟨⟨true,570363⟩,⟨true,567776⟩⟩,
        ⟨⟨false,61413⟩,⟨false,61929⟩⟩, ⟨⟨true,6880⟩,⟨true,6606⟩⟩,
        ⟨⟨false,631⟩,⟨false,877⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5324516416171⟩,⟨false,5325992389072⟩⟩,
        ⟨⟨true,490802614224⟩,⟨true,490367177632⟩⟩,
        ⟨⟨false,47227817088⟩,⟨false,47296801329⟩⟩, ⟨⟨true,4716479757⟩,⟨true,4707005312⟩⟩,
        ⟨⟨false,481492313⟩,⟨false,482723491⟩⟩, ⟨⟨true,50399367⟩,⟨true,50243450⟩⟩,
        ⟨⟨false,5324567⟩,⟨false,5344151⟩⟩, ⟨⟨true,573748⟩,⟨true,571157⟩⟩,
        ⟨⟨false,61789⟩,⟨false,62301⟩⟩, ⟨⟨true,6921⟩,⟨true,6647⟩⟩,
        ⟨⟨false,635⟩,⟨false,884⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5669530015679⟩,⟨false,5671054163425⟩⟩, [
        ⟨⟨false,5645687459468⟩,⟨false,5647228846787⟩⟩,
        ⟨⟨true,501845512393⟩,⟨true,501388929624⟩⟩,
        ⟨⟨false,47512353109⟩,⟨false,47582819715⟩⟩, ⟨⟨true,4712310936⟩,⟨true,4702767630⟩⟩,
        ⟨⟨false,479671263⟩,⟨false,480903255⟩⟩, ⟨⟨true,50147842⟩,⟨true,49992263⟩⟩,
        ⟨⟨false,5295044⟩,⟨false,5314608⟩⟩, ⟨⟨true,570446⟩,⟨true,567808⟩⟩,
        ⟨⟨false,61397⟩,⟨false,61961⟩⟩, ⟨⟨true,6912⟩,⟨true,6590⟩⟩,
        ⟨⟨false,615⟩,⟨false,909⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5669530015679⟩,⟨false,5671054163425⟩⟩,
        ⟨⟨true,504205448554⟩,⟨true,503749071967⟩⟩,
        ⟨⟨false,47753099567⟩,⟨false,47823688967⟩⟩, ⟨⟨true,4737430899⟩,⟨true,4727860232⟩⟩,
        ⟨⟨false,482329182⟩,⟨false,483565608⟩⟩, ⟨⟨true,50433568⟩,⟨true,50277352⟩⟩,
        ⟨⟨false,5325933⟩,⟨false,5345575⟩⟩, ⟨⟨true,573831⟩,⟨true,571189⟩⟩,
        ⟨⟨false,61773⟩,⟨false,62333⟩⟩, ⟨⟨true,6953⟩,⟨true,6631⟩⟩,
        ⟨⟨false,619⟩,⟨false,916⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5910307390734⟩,⟨false,5911856058348⟩⟩, [
        ⟨⟨false,5886393478339⟩,⟨false,5887959639372⟩⟩,
        ⟨⟨true,507616501627⟩,⟨true,507146020787⟩⟩,
        ⟨⟨false,47654444094⟩,⟨false,47725598693⟩⟩, ⟨⟨true,4715943870⟩,⟨true,4706373894⟩⟩,
        ⟨⟨false,479765010⟩,⟨false,480997984⟩⟩, ⟨⟨true,50150383⟩,⟨true,49994732⟩⟩,
        ⟨⟨false,5295087⟩,⟨false,5314699⟩⟩, ⟨⟨true,570478⟩,⟨true,567792⟩⟩,
        ⟨⟨false,61381⟩,⟨false,61993⟩⟩, ⟨⟨true,6944⟩,⟨true,6574⟩⟩,
        ⟨⟨false,599⟩,⟨false,941⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5910307390734⟩,⟨false,5911856058348⟩⟩,
        ⟨⟨true,509978247127⟩,⟨true,509507974004⟩⟩,
        ⟨⟨false,47895237631⟩,⟨false,47966515115⟩⟩, ⟨⟨true,4741065087⟩,⟨true,4731467745⟩⟩,
        ⟨⟨false,482422965⟩,⟨false,483660368⟩⟩, ⟨⟨true,50436109⟩,⟨true,50279821⟩⟩,
        ⟨⟨false,5325976⟩,⟨false,5345667⟩⟩, ⟨⟨true,573863⟩,⟨true,571173⟩⟩,
        ⟨⟨false,61757⟩,⟨false,62365⟩⟩, ⟨⟨true,6985⟩,⟨true,6615⟩⟩,
        ⟨⟨false,603⟩,⟨false,948⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6076946993963⟩,⟨false,6078506341147⟩⟩, [
        ⟨⟨false,6053024748033⟩,⟨false,6054601648596⟩⟩,
        ⟨⟨true,509122348160⟩,⟨true,508642560009⟩⟩,
        ⟨⟨false,47670954418⟩,⟨false,47742301316⟩⟩, ⟨⟨true,4716149037⟩,⟨true,4706575538⟩⟩,
        ⟨⟨false,479767601⟩,⟨false,481000674⟩⟩, ⟨⟨true,50150446⟩,⟨true,49994746⟩⟩,
        ⟨⟨false,5295071⟩,⟨false,5314731⟩⟩, ⟨⟨true,570510⟩,⟨true,567776⟩⟩,
        ⟨⟨false,61365⟩,⟨false,62025⟩⟩, ⟨⟨true,6976⟩,⟨true,6558⟩⟩,
        ⟨⟨false,583⟩,⟨false,973⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6076946993963⟩,⟨false,6078506341147⟩⟩,
        ⟨⟨true,511484195357⟩,⟨true,511004614938⟩⟩,
        ⟨⟨false,47911749269⟩,⟨false,47983219061⟩⟩, ⟨⟨true,4741270274⟩,⟨true,4731669408⟩⟩,
        ⟨⟨false,482425556⟩,⟨false,483663058⟩⟩, ⟨⟨true,50436172⟩,⟨true,50279835⟩⟩,
        ⟨⟨false,5325960⟩,⟨false,5345699⟩⟩, ⟨⟨true,573895⟩,⟨true,571157⟩⟩,
        ⟨⟨false,61741⟩,⟨false,62397⟩⟩, ⟨⟨true,7017⟩,⟨true,6599⟩⟩,
        ⟨⟨false,587⟩,⟨false,980⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6191317949481⟩,⟨false,6192884584102⟩⟩, [
        ⟨⟨false,6167392566000⟩,⟨false,6168976784234⟩⟩,
        ⟨⟨true,508439838650⟩,⟨true,507953734756⟩⟩,
        ⟨⟨false,47677156777⟩,⟨false,47748588385⟩⟩, ⟨⟨true,4716085417⟩,⟨true,4706510635⟩⟩,
        ⟨⟨false,479768283⟩,⟨false,481001414⟩⟩, ⟨⟨true,50150459⟩,⟨true,49994711⟩⟩,
        ⟨⟨false,5295055⟩,⟨false,5314763⟩⟩, ⟨⟨true,570527⟩,⟨true,567745⟩⟩,
        ⟨⟨false,61349⟩,⟨false,62057⟩⟩, ⟨⟨true,6993⟩,⟨true,6527⟩⟩,
        ⟨⟨false,567⟩,⟨false,1005⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6191317949481⟩,⟨false,6192884584102⟩⟩,
        ⟨⟨true,510801653569⟩,⟨true,510315757699⟩⟩,
        ⟨⟨false,47917951981⟩,⟨false,47989506486⟩⟩, ⟨⟨true,4741206648⟩,⟨true,4731604501⟩⟩,
        ⟨⟨false,482426238⟩,⟨false,483663798⟩⟩, ⟨⟨true,50436185⟩,⟨true,50279800⟩⟩,
        ⟨⟨false,5325944⟩,⟨false,5345731⟩⟩, ⟨⟨true,573912⟩,⟨true,571126⟩⟩,
        ⟨⟨false,61725⟩,⟨false,62429⟩⟩, ⟨⟨true,7034⟩,⟨true,6568⟩⟩,
        ⟨⟨false,571⟩,⟨false,1012⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6269162306903⟩,⟨false,6270737182634⟩⟩, [
        ⟨⟨false,6245218877424⟩,⟨false,6246811420347⟩⟩,
        ⟨⟨true,506802445685⟩,⟨true,506311993567⟩⟩,
        ⟨⟨false,47713073251⟩,⟨false,47784679071⟩⟩, ⟨⟨true,4715267429⟩,⟨true,4705686571⟩⟩,
        ⟨⟨false,479787525⟩,⟨false,481020875⟩⟩, ⟨⟨true,50150017⟩,⟨true,49994218⟩⟩,
        ⟨⟨false,5295045⟩,⟨false,5314801⟩⟩, ⟨⟨true,570543⟩,⟨true,567713⟩⟩,
        ⟨⟨false,61333⟩,⟨false,62089⟩⟩, ⟨⟨true,7009⟩,⟨true,6495⟩⟩,
        ⟨⟨false,551⟩,⟨false,1037⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6269162306903⟩,⟨false,6270737182634⟩⟩,
        ⟨⟨true,509163849488⟩,⟨true,508673606488⟩⟩,
        ⟨⟨false,47953878128⟩,⟨false,48025606851⟩⟩, ⟨⟨true,4740388423⟩,⟨true,4730780202⟩⟩,
        ⟨⟨false,482445485⟩,⟨false,483683265⟩⟩, ⟨⟨true,50435743⟩,⟨true,50279307⟩⟩,
        ⟨⟨false,5325934⟩,⟨false,5345769⟩⟩, ⟨⟨true,573928⟩,⟨true,571094⟩⟩,
        ⟨⟨false,61709⟩,⟨false,62461⟩⟩, ⟨⟨true,7050⟩,⟨true,6536⟩⟩,
        ⟨⟨false,555⟩,⟨false,1044⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6321706115984⟩,⟨false,6323288785358⟩⟩, [
        ⟨⟨false,6297727714462⟩,⟨false,6299328147974⟩⟩,
        ⟨⟨true,504902842753⟩,⟨true,504409361262⟩⟩,
        ⟨⟨false,47782791727⟩,⟨false,47854605796⟩⟩, ⟨⟨true,4712672566⟩,⟨true,4703080338⟩⟩,
        ⟨⟨false,479885385⟩,⟨false,481119350⟩⟩, ⟨⟨true,50146301⟩,⟨true,49990428⟩⟩,
        ⟨⟨false,5295166⟩,⟨false,5314970⟩⟩, ⟨⟨true,570559⟩,⟨true,567681⟩⟩,
        ⟨⟨false,61317⟩,⟨false,62121⟩⟩, ⟨⟨true,7025⟩,⟨true,6463⟩⟩,
        ⟨⟨false,535⟩,⟨false,1069⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6321706115984⟩,⟨false,6323288785358⟩⟩,
        ⟨⟨true,507262944929⟩,⟨true,506769674332⟩⟩,
        ⟨⟨false,48023645712⟩,⟨false,48095582672⟩⟩, ⟨⟨true,4737791687⟩,⟨true,4728172089⟩⟩,
        ⟨⟨false,482543417⟩,⟨false,483781813⟩⟩, ⟨⟨true,50432024⟩,⟨true,50275513⟩⟩,
        ⟨⟨false,5326055⟩,⟨false,5345938⟩⟩, ⟨⟨true,573944⟩,⟨true,571062⟩⟩,
        ⟨⟨false,61693⟩,⟨false,62493⟩⟩, ⟨⟨true,7066⟩,⟨true,6504⟩⟩,
        ⟨⟨false,539⟩,⟨false,1076⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6356878272219⟩,⟨false,6358467662930⟩⟩, [
        ⟨⟨false,6332853043337⟩,⟨false,6334460287619⟩⟩,
        ⟨⟨true,503098093670⟩,⟨true,502602479872⟩⟩,
        ⟨⟨false,47876190131⟩,⟨false,47948209898⟩⟩, ⟨⟨true,4707804253⟩,⟨true,4698196615⟩⟩,
        ⟨⟨false,480140909⟩,⟨false,481375969⟩⟩, ⟨⟨true,50132817⟩,⟨true,49976831⟩⟩,
        ⟨⟨false,5295861⟩,⟨false,5315717⟩⟩, ⟨⟨true,570544⟩,⟨true,567618⟩⟩,
        ⟨⟨false,61301⟩,⟨false,62153⟩⟩, ⟨⟨true,7041⟩,⟨true,6431⟩⟩,
        ⟨⟨false,519⟩,⟨false,1101⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6356878272219⟩,⟨false,6358467662930⟩⟩,
        ⟨⟨true,505455755112⟩,⟨true,504960354275⟩⟩,
        ⟨⟨false,48117172240⟩,⟨false,48189314903⟩⟩, ⟨⟨true,4732916605⟩,⟨true,4723281586⟩⟩,
        ⟨⟨false,482799299⟩,⟨false,484038794⟩⟩, ⟨⟨true,50418520⟩,⟨true,50261897⟩⟩,
        ⟨⟨false,5326752⟩,⟨false,5346686⟩⟩, ⟨⟨true,573929⟩,⟨true,570999⟩⟩,
        ⟨⟨false,61677⟩,⟨false,62525⟩⟩, ⟨⟨true,7082⟩,⟨true,6472⟩⟩,
        ⟨⟨false,523⟩,⟨false,1108⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6380226797699⟩,⟨false,6381821656199⟩⟩, [
        ⟨⟨false,6356149462194⟩,⟨false,6357762247471⟩⟩,
        ⟨⟨true,501545417299⟩,⟨true,501048290910⟩⟩,
        ⟨⟨false,47980119578⟩,⟨false,48052324131⟩⟩, ⟨⟨true,4700817463⟩,⟨true,4691192020⟩⟩,
        ⟨⟨false,480612608⟩,⟨false,481849257⟩⟩, ⟨⟨true,50100857⟩,⟨true,49944694⟩⟩,
        ⟨⟨false,5298014⟩,⟨false,5317928⟩⟩, ⟨⟨true,570420⟩,⟨true,567443⟩⟩,
        ⟨⟨false,61287⟩,⟨false,62187⟩⟩, ⟨⟨true,7057⟩,⟨true,6399⟩⟩,
        ⟨⟨false,503⟩,⟨false,1133⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6380226797699⟩,⟨false,6381821656199⟩⟩,
        ⟨⟨true,503899575903⟩,⟨true,503402664451⟩⟩,
        ⟨⟨false,48221338186⟩,⟨false,48293665674⟩⟩, ⟨⟨true,4725913777⟩,⟨true,4716260941⟩⟩,
        ⟨⟨false,483272090⟩,⟨false,484513174⟩⟩, ⟨⟨true,50386485⟩,⟨true,50229687⟩⟩,
        ⟨⟨false,5328912⟩,⟨false,5348903⟩⟩, ⟨⟨true,573805⟩,⟨true,570824⟩⟩,
        ⟨⟨false,61663⟩,⟨false,62559⟩⟩, ⟨⟨true,7098⟩,⟨true,6440⟩⟩,
        ⟨⟨false,507⟩,⟨false,1140⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6395597826917⟩,⟨false,6397196952047⟩⟩, [
        ⟨⟨false,6371468709778⟩,⟨false,6373085816872⟩⟩,
        ⟨⟨true,500289529467⟩,⟨true,499791314226⟩⟩,
        ⟨⟨false,48083372703⟩,⟨false,48155734305⟩⟩, ⟨⟨true,4692303891⟩,⟨true,4682660054⟩⟩,
        ⟨⟨false,481316595⟩,⟨false,482555225⟩⟩, ⟨⟨true,50042499⟩,⟨true,49886093⟩⟩,
        ⟨⟨false,5302844⟩,⟨false,5322825⟩⟩, ⟨⟨true,570039⟩,⟨true,567012⟩⟩,
        ⟨⟨false,61297⟩,⟨false,62245⟩⟩, ⟨⟨true,7073⟩,⟨true,6367⟩⟩,
        ⟨⟨false,487⟩,⟨false,1165⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6395597826917⟩,⟨false,6397196952047⟩⟩,
        ⟨⟨true,502639418455⟩,⟨true,502141419983⟩⟩,
        ⟨⟨false,48324944368⟩,⟨false,48397428985⟩⟩, ⟨⟨true,4717370930⟩,⟨true,4707699670⟩⟩,
        ⟨⟨false,483978513⟩,⟨false,485221581⟩⟩, ⟨⟨true,50327925⟩,⟨true,50170881⟩⟩,
        ⟨⟨false,5333760⟩,⟨false,5353818⟩⟩, ⟨⟨true,573424⟩,⟨true,570390⟩⟩,
        ⟨⟨false,61673⟩,⟨false,62617⟩⟩, ⟨⟨true,7114⟩,⟨true,6408⟩⟩,
        ⟨⟨false,491⟩,⟨false,1172⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6405633106126⟩,⟨false,6407235455415⟩⟩, [
        ⟨⟨false,6381456374534⟩,⟨false,6383076744712⟩⟩,
        ⟨⟨true,499316969098⟩,⟨true,498817957046⟩⟩,
        ⟨⟨false,48178270437⟩,⟨false,48250760705⟩⟩, ⟨⟨true,4683025148⟩,⟨true,4673363633⟩⟩,
        ⟨⟨false,482225710⟩,⟨false,483466569⟩⟩, ⟨⟨true,49953262⟩,⟨true,49796548⟩⟩,
        ⟨⟨false,5311600⟩,⟨false,5331663⟩⟩, ⟨⟨true,569197⟩,⟨true,566118⟩⟩,
        ⟨⟨false,61358⟩,⟨false,62354⟩⟩, ⟨⟨true,7089⟩,⟨true,6335⟩⟩,
        ⟨⟨false,471⟩,⟨false,1197⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6405633106126⟩,⟨false,6407235455415⟩⟩,
        ⟨⟨true,501662202417⟩,⟨true,501163408505⟩⟩,
        ⟨⟨false,48420298247⟩,⟨false,48492911671⟩⟩, ⟨⟨true,4708047399⟩,⟨true,4698358428⟩⟩,
        ⟨⟨false,484892032⟩,⟨false,486137336⟩⟩, ⟨⟨true,50238254⟩,⟨true,50080902⟩⟩,
        ⟨⟨false,5342558⟩,⟨false,5362696⟩⟩, ⟨⟨true,572576⟩,⟨true,569493⟩⟩,
        ⟨⟨false,61734⟩,⟨false,62727⟩⟩, ⟨⟨true,7130⟩,⟨true,6376⟩⟩,
        ⟨⟨false,475⟩,⟨false,1204⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6412130497003⟩,⟨false,6413735219796⟩⟩, [
        ⟨⟨false,6387912433665⟩,⟨false,6389535203116⟩⟩,
        ⟨⟨true,498588507553⟩,⟨true,498088914816⟩⟩,
        ⟨⟨false,48260591990⟩,⟨false,48333184815⟩⟩, ⟨⟨true,4673707908⟩,⟨true,4664030303⟩⟩,
        ⟨⟨false,483281868⟩,⟨false,484525084⟩⟩, ⟨⟨true,49833373⟩,⟨true,49676298⟩⟩,
        ⟨⟨false,5325212⟩,⟨false,5345364⟩⟩, ⟨⟨true,567668⟩,⟨true,564535⟩⟩,
        ⟨⟨false,61512⟩,⟨false,62556⟩⟩, ⟨⟨true,7093⟩,⟨true,6291⟩⟩,
        ⟨⟨false,455⟩,⟨false,1229⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6412130497003⟩,⟨false,6413735219796⟩⟩,
        ⟨⟨true,500929062777⟩,⟨true,500429689002⟩⟩,
        ⟨⟨false,48503150092⟩,⟨false,48575866249⟩⟩, ⟨⟨true,4698669954⟩,⟨true,4688964846⟩⟩,
        ⟨⟨false,485955039⟩,⟨false,487202706⟩⟩, ⟨⟨true,50117583⟩,⟨true,49959869⟩⟩,
        ⟨⟨false,5356259⟩,⟨false,5376486⟩⟩, ⟨⟨true,571037⟩,⟨true,567901⟩⟩,
        ⟨⟨false,61888⟩,⟨false,62929⟩⟩, ⟨⟨true,7134⟩,⟨true,6332⟩⟩,
        ⟨⟨false,459⟩,⟨false,1236⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5130089855480⟩,⟨false,5136267728415⟩⟩, [
        ⟨⟨false,5099721251969⟩,⟨false,5105904048092⟩⟩,
        ⟨⟨true,556035955659⟩,⟨true,554936298744⟩⟩,
        ⟨⟨false,60467891102⟩,⟨false,60634867518⟩⟩, ⟨⟨true,6621030082⟩,⟨true,6597595738⟩⟩,
        ⟨⟨false,720807194⟩,⟨false,723945132⟩⟩, ⟨⟨true,79260236⟩,⟨true,78852874⟩⟩,
        ⟨⟨false,8637183⟩,⟨false,8688944⟩⟩, ⟨⟨true,953758⟩,⟨true,947257⟩⟩,
        ⟨⟨false,104002⟩,⟨false,104837⟩⟩, ⟨⟨true,11557⟩,⟨true,11414⟩⟩,
        ⟨⟨false,1235⟩,⟨false,1296⟩⟩, ⟨⟨true,168⟩,⟨true,112⟩⟩], [
        ⟨⟨false,5130089855480⟩,⟨false,5136267728415⟩⟩,
        ⟨⟨true,559351547807⟩,⟨true,558249814219⟩⟩,
        ⟨⟨false,60829905419⟩,⟨false,60997398109⟩⟩, ⟨⟨true,6660721599⟩,⟨true,6637198691⟩⟩,
        ⟨⟨false,725145161⟩,⟨false,728296361⟩⟩, ⟨⟨true,79737853⟩,⟨true,79328639⟩⟩,
        ⟨⟨false,8689426⟩,⟨false,8741437⟩⟩, ⟨⟨true,959529⟩,⟨true,953004⟩⟩,
        ⟨⟨false,104633⟩,⟨false,105474⟩⟩, ⟨⟨true,11627⟩,⟨true,11482⟩⟩,
        ⟨⟨false,1239⟩,⟨false,1302⟩⟩, ⟨⟨true,168⟩,⟨true,113⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8388601756043⟩,⟨false,8398219167877⟩⟩, [
        ⟨⟨false,8343567977968⟩,⟨false,8353196429677⟩⟩,
        ⟨⟨true,864203524168⟩,⟨true,862519492284⟩⟩,
        ⟨⟨false,89685443843⟩,⟨false,89932807730⟩⟩, ⟨⟨true,9411403708⟩,⟨true,9377913699⟩⟩,
        ⟨⟨false,985842315⟩,⟨false,990171936⟩⟩, ⟨⟨true,104704696⟩,⟨true,104160890⟩⟩,
        ⟨⟨false,11057890⟩,⟨false,11124935⟩⟩, ⟨⟨true,1187375⟩,⟨true,1179166⟩⟩,
        ⟨⟨false,126242⟩,⟨false,127291⟩⟩, ⟨⟨true,13741⟩,⟨true,13528⟩⟩,
        ⟨⟨false,1415⟩,⟨false,1530⟩⟩, ⟨⟨true,214⟩,⟨true,105⟩⟩], [
        ⟨⟨false,8388601756043⟩,⟨false,8398219167877⟩⟩,
        ⟨⟨true,868915275877⟩,⟨true,867228543824⟩⟩,
        ⟨⟨false,90180489294⟩,⟨false,90428545630⟩⟩, ⟨⟨true,9463826523⟩,⟨true,9430219805⟩⟩,
        ⟨⟨false,991395357⟩,⟨false,995742029⟩⟩, ⟨⟨true,105299198⟩,⟨true,104753071⟩⟩,
        ⟨⟨false,11121304⟩,⟨false,11188655⟩⟩, ⟨⟨true,1194225⟩,⟨true,1185986⟩⟩,
        ⟨⟨false,126976⟩,⟨false,128032⟩⟩, ⟨⟨true,13821⟩,⟨true,13608⟩⟩,
        ⟨⟨false,1422⟩,⟨false,1536⟩⟩, ⟨⟨true,214⟩,⟨true,106⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10440972854029⟩,⟨false,10452451635559⟩⟩, [
        ⟨⟨false,10389231327048⟩,⟨false,10400725924631⟩⟩,
        ⟨⟨true,1029680913710⟩,⟨true,1027692202412⟩⟩,
        ⟨⟨false,103055349334⟩,⟨false,103340088386⟩⟩,
        ⟨⟨true,10500382060⟩,⟨true,10462807352⟩⟩, ⟨⟨false,1074088278⟩,⟨false,1078837411⟩⟩,
        ⟨⟨true,111941138⟩,⟨true,111355846⟩⟩, ⟨⟨false,11645858⟩,⟨false,11716925⟩⟩,
        ⟨⟨true,1235926⟩,⟨true,1227311⟩⟩, ⟨⟨false,130174⟩,⟨false,131302⟩⟩,
        ⟨⟨true,14095⟩,⟨true,13829⟩⟩, ⟨⟨false,1416⟩,⟨false,1583⟩⟩, ⟨⟨true,246⟩,⟨true,89⟩⟩], [
        ⟨⟨false,10440972854029⟩,⟨false,10452451635559⟩⟩,
        ⟨⟨true,1034937105467⟩,⟨true,1032945554207⟩⟩,
        ⟨⟨false,103594668838⟩,⟨false,103880155412⟩⟩,
        ⟨⟨true,10556422823⟩,⟨true,10518723289⟩⟩, ⟨⟨false,1079936320⟩,⟨false,1084703475⟩⟩,
        ⟨⟨true,112559907⟩,⟨true,111972187⟩⟩, ⟨⟨false,11711256⟩,⟨false,11782639⟩⟩,
        ⟨⟨true,1242942⟩,⟨true,1234291⟩⟩, ⟨⟨false,130921⟩,⟨false,132058⟩⟩,
        ⟨⟨true,14175⟩,⟨true,13910⟩⟩, ⟨⟨false,1423⟩,⟨false,1589⟩⟩, ⟨⟨true,246⟩,⟨true,90⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11722815473725⟩,⟨false,11735266386676⟩⟩, [
        ⟨⟨false,11668219296764⟩,⟨false,11680689102328⟩⟩,
        ⟨⟨true,1114997519593⟩,⟨true,1112852494583⟩⟩,
        ⟨⟨false,108746779110⟩,⟨false,109048221353⟩⟩,
        ⟨⟨true,10883687243⟩,⟨true,10844562350⟩⟩, ⟨⟨false,1099785537⟩,⟨false,1104668665⟩⟩,
        ⟨⟨true,113687986⟩,⟨true,113091561⟩⟩, ⟨⟨false,11763472⟩,⟨false,11835466⟩⟩,
        ⟨⟨true,1244012⟩,⟨true,1235288⟩⟩, ⟨⟨false,130696⟩,⟨false,131876⟩⟩,
        ⟨⟨true,14157⟩,⟨true,13841⟩⟩, ⟨⟨false,1400⟩,⟨false,1615⟩⟩, ⟨⟨true,278⟩,⟨true,73⟩⟩], [
        ⟨⟨false,11722815473725⟩,⟨false,11735266386676⟩⟩,
        ⟨⟨true,1120445198619⟩,⟨true,1118297324208⟩⟩,
        ⟨⟨false,109298987733⟩,⟨false,109601192989⟩⟩,
        ⟨⟨true,10940600685⟩,⟨true,10901348896⟩⟩, ⟨⟨false,1105692579⟩,⟨false,1110593942⟩⟩,
        ⟨⟨true,114310785⟩,⟨true,113711914⟩⟩, ⟨⟨false,11829144⟩,⟨false,11901454⟩⟩,
        ⟨⟨true,1251049⟩,⟨true,1242288⟩⟩, ⟨⟨false,131444⟩,⟨false,132634⟩⟩,
        ⟨⟨true,14237⟩,⟨true,13922⟩⟩, ⟨⟨false,1407⟩,⟨false,1621⟩⟩, ⟨⟨true,278⟩,⟨true,74⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12516697120005⟩,⟨false,12529632224737⟩⟩, [
        ⟨⟨false,12461004832796⟩,⟨false,12473960537664⟩⟩,
        ⟨⟨true,1156574652555⟩,⟨true,1154350597360⟩⟩,
        ⟨⟨false,110932210229⟩,⟨false,111240724427⟩⟩,
        ⟨⟨true,10999991731⟩,⟨true,10960333351⟩⟩, ⟨⟨false,1105953173⟩,⟨false,1110873471⟩⟩,
        ⟨⟨true,114020836⟩,⟨true,113421903⟩⟩, ⟨⟨false,11781243⟩,⟨false,11853427⟩⟩,
        ⟨⟨true,1245005⟩,⟨true,1236226⟩⟩, ⟨⟨false,130724⟩,⟨false,131953⟩⟩,
        ⟨⟨true,14189⟩,⟨true,13825⟩⟩, ⟨⟨false,1384⟩,⟨false,1647⟩⟩, ⟨⟨true,310⟩,⟨true,57⟩⟩], [
        ⟨⟨false,12516697120005⟩,⟨false,12529632224737⟩⟩,
        ⟨⟨true,1162080386607⟩,⟨true,1159853492405⟩⟩,
        ⟨⟨false,111487512270⟩,⟨false,111796793310⟩⟩,
        ⟨⟨true,11057071314⟩,⟨true,11017285593⟩⟩, ⟨⟨false,1111869134⟩,⟨false,1116807704⟩⟩,
        ⟨⟨true,114644121⟩,⟨true,114042740⟩⟩, ⟨⟨false,11846939⟩,⟨false,11919442⟩⟩,
        ⟨⟨true,1252044⟩,⟨true,1243229⟩⟩, ⟨⟨false,131472⟩,⟨false,132711⟩⟩,
        ⟨⟨true,14269⟩,⟨true,13906⟩⟩, ⟨⟨false,1391⟩,⟨false,1653⟩⟩, ⟨⟨true,310⟩,⟨true,58⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13004246998254⟩,⟨false,13017407102893⟩⟩, [
        ⟨⟨false,12948197156458⟩,⟨false,12961378673309⟩⟩,
        ⟨⟨true,1175139679882⟩,⟨true,1172875992216⟩⟩,
        ⟨⟨false,111644851023⟩,⟨false,111956131876⟩⟩,
        ⟨⟨true,11027866471⟩,⟨true,10988050279⟩⟩, ⟨⟨false,1107042302⟩,⟨false,1111970881⟩⟩,
        ⟨⟨true,114064472⟩,⟨true,113465095⟩⟩, ⟨⟨false,11782950⟩,⟨false,11855197⟩⟩,
        ⟨⟨true,1245099⟩,⟨true,1236272⟩⟩, ⟨⟨false,130708⟩,⟨false,131985⟩⟩,
        ⟨⟨true,14221⟩,⟨true,13809⟩⟩, ⟨⟨false,1368⟩,⟨false,1679⟩⟩, ⟨⟨true,342⟩,⟨true,41⟩⟩], [
        ⟨⟨false,13004246998254⟩,⟨false,13017407102893⟩⟩,
        ⟨⟨true,1180659314223⟩,⟨true,1178392793581⟩⟩,
        ⟨⟨false,112200699514⟩,⟨false,112512748008⟩⟩,
        ⟨⟨true,11084967803⟩,⟨true,11045024203⟩⟩, ⟨⟨false,1112959131⟩,⟨false,1117905987⟩⟩,
        ⟨⟨true,114687794⟩,⟨true,114085967⟩⟩, ⟨⟨false,11848649⟩,⟨false,11921213⟩⟩,
        ⟨⟨true,1252138⟩,⟨true,1243275⟩⟩, ⟨⟨false,131456⟩,⟨false,132743⟩⟩,
        ⟨⟨true,14301⟩,⟨true,13890⟩⟩, ⟨⟨false,1375⟩,⟨false,1685⟩⟩, ⟨⟨true,342⟩,⟨true,42⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13301156829610⟩,⟨false,13314409910508⟩⟩, [
        ⟨⟨false,13245021222328⟩,⟨false,13258296022897⟩⟩,
        ⟨⟨true,1182172056856⟩,⟨true,1179888413189⟩⟩,
        ⟨⟨false,111815577813⟩,⟨false,112127797364⟩⟩,
        ⟨⟨true,11032170523⟩,⟨true,10992318986⟩⟩, ⟨⟨false,1107151497⟩,⟨false,1112081332⟩⟩,
        ⟨⟨true,114067378⟩,⟨true,113467926⟩⟩, ⟨⟨false,11783004⟩,⟨false,11855299⟩⟩,
        ⟨⟨true,1245131⟩,⟨true,1236256⟩⟩, ⟨⟨false,130692⟩,⟨false,132017⟩⟩,
        ⟨⟨true,14253⟩,⟨true,13793⟩⟩, ⟨⟨false,1352⟩,⟨false,1711⟩⟩, ⟨⟨true,374⟩,⟨true,25⟩⟩], [
        ⟨⟨false,13301156829610⟩,⟨false,13314409910508⟩⟩,
        ⟨⟨true,1187693834015⟩,⟨true,1185407358808⟩⟩,
        ⟨⟨false,112371481159⟩,⟨false,112684468483⟩⟩,
        ⟨⟨true,11089273298⟩,⟨true,11049294338⟩⟩, ⟨⟨false,1113068365⟩,⟨false,1118016476⟩⟩,
        ⟨⟨true,114690704⟩,⟨true,114088798⟩⟩, ⟨⟨false,11848703⟩,⟨false,11921315⟩⟩,
        ⟨⟨true,1252170⟩,⟨true,1243259⟩⟩, ⟨⟨false,131440⟩,⟨false,132775⟩⟩,
        ⟨⟨true,14333⟩,⟨true,13874⟩⟩, ⟨⟨false,1359⟩,⟨false,1717⟩⟩, ⟨⟨true,374⟩,⟨true,26⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13480453547004⟩,⟨false,13493736188602⟩⟩, [
        ⟨⟨false,13424308812652⟩,⟨false,13437613237321⟩⟩,
        ⟨⟨true,1183821952162⟩,⟨true,1181528023872⟩⟩,
        ⟨⟨false,111833660712⟩,⟨false,112146094586⟩⟩,
        ⟨⟨true,11032393950⟩,⟨true,10992538501⟩⟩, ⟨⟨false,1107154293⟩,⟨false,1112084235⟩⟩,
        ⟨⟨true,114067444⟩,⟨true,113467942⟩⟩, ⟨⟨false,11782988⟩,⟨false,11855331⟩⟩,
        ⟨⟨true,1245163⟩,⟨true,1236240⟩⟩, ⟨⟨false,130676⟩,⟨false,132049⟩⟩,
        ⟨⟨true,14285⟩,⟨true,13777⟩⟩, ⟨⟨false,1336⟩,⟨false,1743⟩⟩, ⟨⟨true,406⟩,⟨true,9⟩⟩], [
        ⟨⟨false,13480453547004⟩,⟨false,13493736188602⟩⟩,
        ⟨⟨true,1189343840060⟩,⟨true,1187047080230⟩⟩,
        ⟨⟨false,112389565478⟩,⟨false,112702767134⟩⟩,
        ⟨⟨true,11089496744⟩,⟨true,11049513873⟩⟩, ⟨⟨false,1113071161⟩,⟨false,1118019379⟩⟩,
        ⟨⟨true,114690770⟩,⟨true,114088814⟩⟩, ⟨⟨false,11848687⟩,⟨false,11921347⟩⟩,
        ⟨⟨true,1252202⟩,⟨true,1243243⟩⟩, ⟨⟨false,131424⟩,⟨false,132807⟩⟩,
        ⟨⟨true,14365⟩,⟨true,13858⟩⟩, ⟨⟨false,1343⟩,⟨false,1749⟩⟩, ⟨⟨true,406⟩,⟨true,10⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13587810993342⟩,⟨false,13601110335139⟩⟩, [
        ⟨⟨false,13531663749033⟩,⟨false,13544984899714⟩⟩,
        ⟨⟨true,1183246468256⟩,⟨true,1180946576562⟩⟩,
        ⟨⟨false,111838618747⟩,⟨false,112151124547⟩⟩,
        ⟨⟨true,11032345896⟩,⟨true,10992489425⟩⟩, ⟨⟨false,1107154775⟩,⟨false,1112084775⟩⟩,
        ⟨⟨true,114067459⟩,⟨true,113467909⟩⟩, ⟨⟨false,11782972⟩,⟨false,11855363⟩⟩,
        ⟨⟨true,1245180⟩,⟨true,1236209⟩⟩, ⟨⟨false,130660⟩,⟨false,132081⟩⟩,
        ⟨⟨true,14302⟩,⟨true,13746⟩⟩, ⟨⟨false,1320⟩,⟨false,1775⟩⟩, ⟨⟨true,423⟩,⟨false,22⟩⟩], [
        ⟨⟨false,13587810993342⟩,⟨false,13601110335139⟩⟩,
        ⟨⟨true,1188768331761⟩,⟨true,1186465608752⟩⟩,
        ⟨⟨false,112394523766⟩,⟨false,112707797351⟩⟩,
        ⟨⟨true,11089448689⟩,⟨true,11049464793⟩⟩, ⟨⟨false,1113071643⟩,⟨false,1118019919⟩⟩,
        ⟨⟨true,114690785⟩,⟨true,114088781⟩⟩, ⟨⟨false,11848671⟩,⟨false,11921379⟩⟩,
        ⟨⟨true,1252219⟩,⟨true,1243212⟩⟩, ⟨⟨false,131408⟩,⟨false,132839⟩⟩,
        ⟨⟨true,14382⟩,⟨true,13827⟩⟩, ⟨⟨false,1327⟩,⟨false,1781⟩⟩, ⟨⟨true,423⟩,⟨false,21⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13651548911820⟩,⟨false,13664868252993⟩⟩, [
        ⟨⟨false,13595388286683⟩,⟨false,13608729504526⟩⟩,
        ⟨⟨true,1181972001981⟩,⟨true,1179668120188⟩⟩,
        ⟨⟨false,111865234885⟩,⟨false,112177889645⟩⟩,
        ⟨⟨true,11031767776⟩,⟨true,10991906487⟩⟩, ⟨⟨false,1107167756⟩,⟨false,1112097935⟩⟩,
        ⟨⟨true,114067181⟩,⟨true,113467578⟩⟩, ⟨⟨false,11782958⟩,⟨false,11855397⟩⟩,
        ⟨⟨true,1245196⟩,⟨true,1236177⟩⟩, ⟨⟨false,130644⟩,⟨false,132113⟩⟩,
        ⟨⟨true,14318⟩,⟨true,13714⟩⟩, ⟨⟨false,1304⟩,⟨false,1807⟩⟩, ⟨⟨true,439⟩,⟨false,54⟩⟩], [
        ⟨⟨false,13651548911820⟩,⟨false,13664868252993⟩⟩,
        ⟨⟨true,1187493574798⟩,⟨true,1185186862466⟩⟩,
        ⟨⟨false,112421146440⟩,⟨false,112734568982⟩⟩,
        ⟨⟨true,11088870417⟩,⟨true,11048881703⟩⟩, ⟨⟨false,1113084628⟩,⟨false,1118033083⟩⟩,
        ⟨⟨true,114690507⟩,⟨true,114088450⟩⟩, ⟨⟨false,11848657⟩,⟨false,11921413⟩⟩,
        ⟨⟨true,1252235⟩,⟨true,1243180⟩⟩, ⟨⟨false,131392⟩,⟨false,132871⟩⟩,
        ⟨⟨true,14398⟩,⟨true,13795⟩⟩, ⟨⟨false,1311⟩,⟨false,1813⟩⟩, ⟨⟨true,439⟩,⟨false,53⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13689072543005⟩,⟨false,13702409762385⟩⟩, [
        ⟨⟨false,13632888898655⟩,⟨false,13646248064264⟩⟩,
        ⟨⟨true,1180670089621⟩,⟨true,1178363421155⟩⟩,
        ⟨⟨false,111911101017⟩,⟨false,112223931494⟩⟩,
        ⟨⟨true,11030128462⟩,⟨true,10990258271⟩⟩, ⟨⟨false,1107227143⟩,⟨false,1112157783⟩⟩,
        ⟨⟨true,114065024⟩,⟨true,113465353⟩⟩, ⟨⟨false,11783015⟩,⟨false,11855502⟩⟩,
        ⟨⟨true,1245212⟩,⟨true,1236145⟩⟩, ⟨⟨false,130628⟩,⟨false,132145⟩⟩,
        ⟨⟨true,14334⟩,⟨true,13682⟩⟩, ⟨⟨false,1288⟩,⟨false,1839⟩⟩, ⟨⟨true,455⟩,⟨false,86⟩⟩], [
        ⟨⟨false,13689072543005⟩,⟨false,13702409762385⟩⟩,
        ⟨⟨true,1186190839765⟩,⟨true,1183881341795⟩⟩,
        ⟨⟨false,112467042385⟩,⟨false,112780640652⟩⟩,
        ⟨⟨true,11087230008⟩,⟨true,11047232390⟩⟩, ⟨⟨false,1113144055⟩,⟨false,1118092970⟩⟩,
        ⟨⟨true,114688348⟩,⟨true,114086224⟩⟩, ⟨⟨false,11848714⟩,⟨false,11921518⟩⟩,
        ⟨⟨true,1252251⟩,⟨true,1243148⟩⟩, ⟨⟨false,131376⟩,⟨false,132903⟩⟩,
        ⟨⟨true,14414⟩,⟨true,13763⟩⟩, ⟨⟨false,1295⟩,⟨false,1845⟩⟩, ⟨⟨true,455⟩,⟨false,85⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13710978040368⟩,⟨false,13724329357890⟩⟩, [
        ⟨⟨false,13654767296482⟩,⟨false,13668140614788⟩⟩,
        ⟨⟨true,1179586836915⟩,⟨true,1177278180004⟩⟩,
        ⟨⟨false,111965126265⟩,⟨false,112278126468⟩⟩,
        ⟨⟨true,11027414300⟩,⟨true,10987532185⟩⟩, ⟨⟨false,1107364463⟩,⟨false,1112295912⟩⟩,
        ⟨⟨true,114058049⟩,⟨true,113458282⟩⟩, ⟨⟨false,11783349⟩,⟨false,11855889⟩⟩,
        ⟨⟨true,1245218⟩,⟨true,1236103⟩⟩, ⟨⟨false,130612⟩,⟨false,132177⟩⟩,
        ⟨⟨true,14350⟩,⟨true,13650⟩⟩, ⟨⟨false,1272⟩,⟨false,1871⟩⟩, ⟨⟨true,471⟩,⟨false,118⟩⟩], [
        ⟨⟨false,13710978040368⟩,⟨false,13724329357890⟩⟩,
        ⟨⟨true,1185106225672⟩,⟨true,1182794740153⟩⟩,
        ⟨⟨false,112521136518⟩,⟨false,112834904551⟩⟩,
        ⟨⟨true,11084512334⟩,⟨true,11044502790⟩⟩, ⟨⟨false,1113281555⟩,⟨false,1118231281⟩⟩,
        ⟨⟨true,114681365⟩,⟨true,114079145⟩⟩, ⟨⟨false,11849050⟩,⟨false,11921905⟩⟩,
        ⟨⟨true,1252257⟩,⟨true,1243106⟩⟩, ⟨⟨false,131360⟩,⟨false,132935⟩⟩,
        ⟨⟨true,14430⟩,⟨true,13731⟩⟩, ⟨⟨false,1279⟩,⟨false,1877⟩⟩, ⟨⟨true,471⟩,⟨false,117⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13723658723604⟩,⟨false,13737020378287⟩⟩, [
        ⟨⟨false,13667421554667⟩,⟨false,13680805246277⟩⟩,
        ⟨⟨true,1178772103155⟩,⟨true,1176462000233⟩⟩,
        ⟨⟨false,112017809738⟩,⟨false,112330959035⟩⟩,
        ⟨⟨true,11023992658⟩,⟨true,10984097261⟩⟩, ⟨⟨false,1107587646⟩,⟨false,1112520218⟩⟩,
        ⟨⟨true,114043451⟩,⟨true,113443548⟩⟩, ⟨⟨false,11784286⟩,⟨false,11856883⟩⟩,
        ⟨⟨true,1245178⟩,⟨true,1236014⟩⟩, ⟨⟨false,130596⟩,⟨false,132209⟩⟩,
        ⟨⟨true,14366⟩,⟨true,13618⟩⟩, ⟨⟨false,1256⟩,⟨false,1903⟩⟩, ⟨⟨true,487⟩,⟨false,150⟩⟩], [
        ⟨⟨false,13723658723604⟩,⟨false,13737020378287⟩⟩,
        ⟨⟨true,1184289775639⟩,⟨true,1181976844709⟩⟩,
        ⟨⟨false,112573931943⟩,⟨false,112887849150⟩⟩,
        ⟨⟨true,11081083358⟩,⟨true,11041060518⟩⟩, ⟨⟨false,1113505221⟩,⟨false,1118456073⟩⟩,
        ⟨⟨true,114666736⟩,⟨true,114064379⟩⟩, ⟨⟨false,11849988⟩,⟨false,11922901⟩⟩,
        ⟨⟨true,1252217⟩,⟨true,1243017⟩⟩, ⟨⟨false,131344⟩,⟨false,132967⟩⟩,
        ⟨⟨true,14446⟩,⟨true,13699⟩⟩, ⟨⟨false,1263⟩,⟨false,1909⟩⟩, ⟨⟨true,487⟩,⟨false,149⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13730937752855⟩,⟨false,13744306622918⟩⟩, [
        ⟨⟨false,13674677607069⟩,⟨false,13688068534465⟩⟩,
        ⟨⟨true,1178196467950⟩,⟨true,1175885316968⟩⟩,
        ⟨⟨false,112063607987⟩,⟨false,112376880723⟩⟩,
        ⟨⟨true,11020338319⟩,⟨true,10980429714⟩⟩, ⟨⟨false,1107880075⟩,⟨false,1112813993⟩⟩,
        ⟨⟨true,114020003⟩,⟨true,113419928⟩⟩, ⟨⟨false,11786151⟩,⟨false,11858810⟩⟩,
        ⟨⟨true,1245048⟩,⟨true,1235836⟩⟩, ⟨⟨false,130583⟩,⟨false,132244⟩⟩,
        ⟨⟨true,14382⟩,⟨true,13586⟩⟩, ⟨⟨false,1240⟩,⟨false,1935⟩⟩, ⟨⟨true,503⟩,⟨false,182⟩⟩], [
        ⟨⟨false,13730937752855⟩,⟨false,13744306622918⟩⟩,
        ⟨⟨true,1183712307005⟩,⟨true,1181398328048⟩⟩,
        ⟨⟨false,112619876912⟩,⟨false,112933917697⟩⟩,
        ⟨⟨true,11077417244⟩,⟨true,11037381176⟩⟩, ⟨⟨false,1113798596⟩,⟨false,1118750799⟩⟩,
        ⟨⟨true,114643212⟩,⟨true,114040682⟩⟩, ⟨⟨false,11851859⟩,⟨false,11924832⟩⟩,
        ⟨⟨true,1252087⟩,⟨true,1242838⟩⟩, ⟨⟨false,131331⟩,⟨false,133002⟩⟩,
        ⟨⟨true,14462⟩,⟨true,13667⟩⟩, ⟨⟨false,1247⟩,⟨false,1941⟩⟩, ⟨⟨true,503⟩,⟨false,181⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13735081044924⟩,⟨false,13748454770056⟩⟩, [
        ⟨⟨false,13678802429007⟩,⟨false,13692198220770⟩⟩,
        ⟨⟨true,1177807270841⟩,⟨true,1175495374377⟩⟩,
        ⟨⟨false,112100406787⟩,⟨false,112413777796⟩⟩,
        ⟨⟨true,11016851821⟩,⟨true,10976931036⟩⟩, ⟨⟨false,1108211082⟩,⟨false,1113146451⟩⟩,
        ⟨⟨true,113988533⟩,⟨true,113388252⟩⟩, ⟨⟨false,11789130⟩,⟨false,11861856⟩⟩,
        ⟨⟨true,1244785⟩,⟨true,1235523⟩⟩, ⟨⟨false,130587⟩,⟨false,132296⟩⟩,
        ⟨⟨true,14398⟩,⟨true,13554⟩⟩, ⟨⟨false,1224⟩,⟨false,1967⟩⟩, ⟨⟨true,519⟩,⟨false,214⟩⟩], [
        ⟨⟨false,13735081044924⟩,⟨false,13748454770056⟩⟩,
        ⟨⟨true,1183321359884⟩,⟨true,1181006634983⟩⟩,
        ⟨⟨false,112656841866⟩,⟨false,112970981105⟩⟩,
        ⟨⟨true,11073914938⟩,⟨true,11033866660⟩⟩, ⟨⟨false,1114131110⟩,⟨false,1119084769⟩⟩,
        ⟨⟨true,114611599⟩,⟨true,114008861⟩⟩, ⟨⟨false,11854851⟩,⟨false,11927890⟩⟩,
        ⟨⟨true,1251822⟩,⟨true,1242525⟩⟩, ⟨⟨false,131335⟩,⟨false,133054⟩⟩,
        ⟨⟨true,14478⟩,⟨true,13635⟩⟩, ⟨⟨false,1231⟩,⟨false,1973⟩⟩, ⟨⟨true,519⟩,⟨false,213⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13737419660861⟩,⟨false,13750796559021⟩⟩, [
        ⟨⟨false,13681127036484⟩,⟨false,13694526003658⟩⟩,
        ⟨⟨true,1177552835756⟩,⟨true,1175240420311⟩⟩,
        ⟨⟨false,112128298788⟩,⟨false,112441745853⟩⟩,
        ⟨⟨true,11013789483⟩,⟨true,10973858107⟩⟩, ⟨⟨false,1108547814⟩,⟨false,1113484629⟩⟩,
        ⟨⟨true,113951467⟩,⟨true,113350957⟩⟩, ⟨⟨false,11793199⟩,⟨false,11865994⟩⟩,
        ⟨⟨true,1244358⟩,⟨true,1235043⟩⟩, ⟨⟨false,130612⟩,⟨false,132369⟩⟩,
        ⟨⟨true,14414⟩,⟨true,13522⟩⟩, ⟨⟨false,1208⟩,⟨false,1999⟩⟩, ⟨⟨true,535⟩,⟨false,246⟩⟩], [
        ⟨⟨false,13737419660861⟩,⟨false,13750796559021⟩⟩,
        ⟨⟨true,1183065386731⟩,⟨true,1180750142045⟩⟩,
        ⟨⟨false,112684903002⟩,⟨false,112999118509⟩⟩,
        ⟨⟨true,11070833971⟩,⟨true,11030775067⟩⟩, ⟨⟨false,1114469899⟩,⟨false,1119425010⟩⟩,
        ⟨⟨true,114574308⟩,⟨true,113971339⟩⟩, ⟨⟨false,11858942⟩,⟨false,11932055⟩⟩,
        ⟨⟨true,1251390⟩,⟨true,1242043⟩⟩, ⟨⟨false,131360⟩,⟨false,133127⟩⟩,
        ⟨⟨true,14494⟩,⟨true,13603⟩⟩, ⟨⟨false,1215⟩,⟨false,2005⟩⟩, ⟨⟨true,535⟩,⟨false,245⟩⟩,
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
        (hz : (⟨⟨false,569389950098⟩,⟨false,579207018204⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,569389950098⟩,⟨false,579207018204⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z85B0
