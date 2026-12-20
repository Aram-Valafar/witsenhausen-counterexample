import Discharge.CalEarly.P3Z96D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z96B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z96D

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

private def midA : Iv := ⟨⟨false,22727703703467⟩,⟨false,22729743181712⟩⟩
private def halfA : Iv := ⟨⟨false,4016423739894⟩,⟨false,4016487133259⟩⟩
private def midB : Iv := ⟨⟨false,30758091335889⟩,⟨false,30759142771694⟩⟩
private def halfB : Iv := ⟨⟨false,4012912456722⟩,⟨false,4013963892527⟩⟩
private def midDiff : Iv := ⟨⟨true,8030387632424⟩,⟨true,8029399589978⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141812988845⟩,⟨true,4141754926136⟩⟩,
    ⟨⟨false,132067451915⟩,⟨false,132068381204⟩⟩, ⟨⟨false,1181655831⟩,⟨false,1181746758⟩⟩,
    ⟨⟨true,13611440⟩,⟨true,13611305⟩⟩, ⟨⟨true,1049660⟩,⟨true,1049567⟩⟩,
    ⟨⟨false,10877⟩,⟨false,10882⟩⟩, ⟨⟨false,1367⟩,⟨false,1371⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141757564869⟩,⟨false,4141810385845⟩⟩,
    ⟨⟨false,127322352006⟩,⟨false,127358382351⟩⟩, ⟨⟨false,1372906380⟩,⟨false,1373579810⟩⟩,
    ⟨⟨true,10927237⟩,⟨true,10914326⟩⟩, ⟨⟨true,1156401⟩,⟨true,1155105⟩⟩,
    ⟨⟨false,3803⟩,⟨false,3828⟩⟩, ⟨⟨false,1656⟩,⟨false,1664⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1851841253468⟩,⟨false,1852452067156⟩⟩, [
        ⟨⟨false,1840203313948⟩,⟨false,1840820646933⟩⟩,
        ⟨⟨true,206564879896⟩,⟨true,206391264952⟩⟩,
        ⟨⟨false,23179995138⟩,⟨false,23211451119⟩⟩, ⟨⟨true,2611824508⟩,⟨true,2606915440⟩⟩,
        ⟨⟨false,293579852⟩,⟨false,294290187⟩⟩, ⟨⟨true,33204051⟩,⟨true,33105823⟩⟩,
        ⟨⟨false,3738113⟩,⟨false,3751317⟩⟩, ⟨⟨true,424383⟩,⟨true,422619⟩⟩,
        ⟨⟨false,47830⟩,⟨false,48086⟩⟩, ⟨⟨true,5474⟩,⟨true,5400⟩⟩,
        ⟨⟨false,589⟩,⟨false,644⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1851841253468⟩,⟨false,1852452067156⟩⟩,
        ⟨⟨true,207873695519⟩,⟨true,207700124727⟩⟩,
        ⟨⟨false,23327394595⟩,⟨false,23358924683⟩⟩, ⟨⟨true,2628463736⟩,⟨true,2623537224⟩⟩,
        ⟨⟨false,295456706⟩,⟨false,296170056⟩⟩, ⟨⟨true,33416717⟩,⟨true,33318023⟩⟩,
        ⟨⟨false,3762135⟩,⟨false,3775407⟩⟩, ⟨⟨true,427116⟩,⟨true,425342⟩⟩,
        ⟨⟨false,48138⟩,⟨false,48395⟩⟩, ⟨⟨true,5508⟩,⟨true,5435⟩⟩,
        ⟨⟨false,595⟩,⟨false,650⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3197976818374⟩,⟨false,3198980395277⟩⟩, [
        ⟨⟨false,3179919452993⟩,⟨false,3180934197876⟩⟩,
        ⟨⟨true,337480677541⟩,⟨true,337192335310⟩⟩,
        ⟨⟨false,35973933593⟩,⟨false,36024206737⟩⟩, ⟨⟨true,3868099855⟩,⟨true,3860585892⟩⟩,
        ⟨⟨false,416646048⟩,⟨false,417688486⟩⟩, ⟨⟨true,45346455⟩,⟨true,45207864⟩⟩,
        ⟨⟨false,4930252⟩,⟨false,4948230⟩⟩, ⟨⟨true,542583⟩,⟨true,540239⟩⟩,
        ⟨⟨false,59436⟩,⟨false,59795⟩⟩, ⟨⟨true,6657⟩,⟨true,6526⟩⟩,
        ⟨⟨false,678⟩,⟨false,783⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3197976818374⟩,⟨false,3198980395277⟩⟩,
        ⟨⟨true,339418460527⟩,⟨true,339130235536⟩⟩,
        ⟨⟨false,36183083101⟩,⟨false,36233461522⟩⟩, ⟨⟨true,3890818410⟩,⟨true,3883280084⟩⟩,
        ⟨⟨false,419121091⟩,⟨false,420167607⟩⟩, ⟨⟨true,45618293⟩,⟨true,45479092⟩⟩,
        ⟨⟨false,4960107⟩,⟨false,4978172⟩⟩, ⟨⟨true,545898⟩,⟨true,543538⟩⟩,
        ⟨⟨false,59802⟩,⟨false,60162⟩⟩, ⟨⟨true,6696⟩,⟨true,6568⟩⟩,
        ⟨⟨false,685⟩,⟨false,790⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4168384684497⟩,⟨false,4169634500119⟩⟩, [
        ⟨⟨false,4146974419237⟩,⟨false,4148238528333⟩⟩,
        ⟨⟨true,417860341855⟩,⟨true,417496514532⟩⟩,
        ⟨⟨false,42659423456⟩,⟨false,42720660816⟩⟩, ⟨⟨true,4427399133⟩,⟨true,4418569374⟩⟩,
        ⟨⟨false,463331792⟩,⟨false,464518727⟩⟩, ⟨⟨true,49277172⟩,⟨true,49123479⟩⟩,
        ⟨⟨false,5259427⟩,⟨false,5278960⟩⟩, ⟨⟨true,570491⟩,⟨true,567964⟩⟩,
        ⟨⟨false,61755⟩,⟨false,62176⟩⟩, ⟨⟨true,6883⟩,⟨true,6701⟩⟩,
        ⟨⟨false,671⟩,⟨false,824⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4168384684497⟩,⟨false,4169634500119⟩⟩,
        ⟨⟨true,420077906701⟩,⟨true,419714255916⟩⟩,
        ⟨⟨false,42891987072⟩,⟨false,42953342025⟩⟩, ⟨⟨true,4452084005⟩,⟨true,4443227371⟩⟩,
        ⟨⟨false,465971933⟩,⟨false,467163289⟩⟩, ⟨⟨true,49562962⟩,⟨true,49408618⟩⟩,
        ⟨⟨false,5290460⟩,⟨false,5310083⟩⟩, ⟨⟨true,573903⟩,⟨true,571361⟩⟩,
        ⟨⟨false,62131⟩,⟨false,62552⟩⟩, ⟨⟨true,6922⟩,⟨true,6743⟩⟩,
        ⟨⟨false,678⟩,⟨false,831⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4862130351097⟩,⟨false,4863529857296⟩⟩, [
        ⟨⟨false,4839091514187⟩,⟨false,4840507288858⟩⟩,
        ⟨⟨true,465234537433⟩,⟨true,464821126242⟩⟩,
        ⟨⟨false,45907624993⟩,⟨false,45975039889⟩⟩, ⟨⟨true,4651799096⟩,⟨true,4642346835⟩⟩,
        ⟨⟨false,478804612⟩,⟨false,480048640⟩⟩, ⟨⟨true,50355792⟩,⟨true,50197110⟩⟩,
        ⟨⟨false,5334166⟩,⟨false,5354149⟩⟩, ⟨⟨true,575767⟩,⟨true,573164⟩⟩,
        ⟨⟨false,62098⟩,⟨false,62570⟩⟩, ⟨⟨true,6932⟩,⟨true,6702⟩⟩,
        ⟨⟨false,655⟩,⟨false,856⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4862130351097⟩,⟨false,4863529857296⟩⟩,
        ⟨⟨true,467564262786⟩,⟨true,467151064911⟩⟩,
        ⟨⟨false,46147946402⟩,⟨false,46215483409⟩⟩, ⟨⟨true,4677023094⟩,⟨true,4667543142⟩⟩,
        ⟨⟨false,481482238⟩,⟨false,482730774⟩⟩, ⟨⟨true,50644209⟩,⟨true,50484866⟩⟩,
        ⟨⟨false,5365381⟩,⟨false,5385456⟩⟩, ⟨⟨true,579194⟩,⟨true,576575⟩⟩,
        ⟨⟨false,62475⟩,⟨false,62946⟩⟩, ⟨⟨true,6971⟩,⟨true,6744⟩⟩,
        ⟨⟨false,662⟩,⟨false,863⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5353973609591⟩,⟨false,5355460586479⟩⟩, [
        ⟨⟨false,5330221778675⟩,⟨false,5331726180406⟩⟩,
        ⟨⟨true,491613211141⟩,⟨true,491167213262⟩⟩,
        ⟨⟨false,47329740923⟩,⟨false,47400472458⟩⟩, ⟨⟨true,4729295283⟩,⟨true,4719575270⟩⟩,
        ⟨⟨false,483023033⟩,⟨false,484286670⟩⟩, ⟨⟨true,50588882⟩,⟨true,50428806⟩⟩,
        ⟨⟨false,5346945⟩,⟨false,5367052⟩⟩, ⟨⟨true,576505⟩,⟨true,573849⟩⟩,
        ⟨⟨false,62113⟩,⟨false,62634⟩⟩, ⟨⟨true,6964⟩,⟨true,6686⟩⟩,
        ⟨⟨false,639⟩,⟨false,888⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5353973609591⟩,⟨false,5355460586479⟩⟩,
        ⟨⟨true,493981637481⟩,⟨true,493535871292⟩⟩,
        ⟨⟨false,47572177296⟩,⟨false,47643032438⟩⟩, ⟨⟨true,4754635681⟩,⟨true,4744887748⟩⟩,
        ⟨⟨false,485707073⟩,⟨false,486975238⟩⟩, ⟨⟨true,50877658⟩,⟨true,50716920⟩⟩,
        ⟨⟨false,5378179⟩,⟨false,5398380⟩⟩, ⟨⟨true,579936⟩,⟨true,577261⟩⟩,
        ⟨⟨false,62490⟩,⟨false,63010⟩⟩, ⟨⟨true,7003⟩,⟨true,6728⟩⟩,
        ⟨⟨false,646⟩,⟨false,895⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5699780487291⟩,⟨false,5701315863585⟩⟩, [
        ⟨⟨false,5675764048095⟩,⟨false,5677317456884⟩⟩,
        ⟨⟨true,505056217475⟩,⟨true,504588731266⟩⟩,
        ⟨⟨false,47857314101⟩,⟨false,47929694409⟩⟩, ⟨⟨true,4750368708⟩,⟨true,4740549783⟩⟩,
        ⟨⟨false,483865830⟩,⟨false,485134868⟩⟩, ⟨⟨true,50623379⟩,⟨true,50462995⟩⟩,
        ⟨⟨false,5348323⟩,⟨false,5368488⟩⟩, ⟨⟨true,576589⟩,⟨true,573884⟩⟩,
        ⟨⟨false,62097⟩,⟨false,62666⟩⟩, ⟨⟨true,6996⟩,⟨true,6670⟩⟩,
        ⟨⟨false,623⟩,⟨false,920⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5699780487291⟩,⟨false,5701315863585⟩⟩,
        ⟨⟨true,507435156555⟩,⟨true,506967909068⟩⟩,
        ⟨⟨false,48100173181⟩,⟨false,48172677530⟩⟩, ⟨⟨true,4775726309⟩,⟨true,4765879414⟩⟩,
        ⟨⟨false,486550570⟩,⟨false,487824141⟩⟩, ⟨⟨true,50912182⟩,⟨true,50751134⟩⟩,
        ⟨⟨false,5379558⟩,⟨false,5399818⟩⟩, ⟨⟨true,580020⟩,⟨true,577296⟩⟩,
        ⟨⟨false,62474⟩,⟨false,63042⟩⟩, ⟨⟨true,7035⟩,⟨true,6712⟩⟩,
        ⟨⟨false,630⟩,⟨false,927⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5940893690872⟩,⟨false,5942453691103⟩⟩, [
        ⟨⟨false,5916805475762⟩,⟨false,5918383771300⟩⟩,
        ⟨⟨true,510848572073⟩,⟨true,510366826483⟩⟩,
        ⟨⟨false,48000225945⟩,⟨false,48073313042⟩⟩, ⟨⟨true,4754030542⟩,⟨true,4744184189⟩⟩,
        ⟨⟨false,483960493⟩,⟨false,485230538⟩⟩, ⟨⟨true,50625948⟩,⟨true,50465491⟩⟩,
        ⟨⟨false,5348366⟩,⟨false,5368580⟩⟩, ⟨⟨true,576621⟩,⟨true,573868⟩⟩,
        ⟨⟨false,62081⟩,⟨false,62698⟩⟩, ⟨⟨true,7028⟩,⟨true,6654⟩⟩,
        ⟨⟨false,607⟩,⟨false,952⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5940893690872⟩,⟨false,5942453691103⟩⟩,
        ⟨⟨true,513229334702⟩,⟨true,512747829471⟩⟩,
        ⟨⟨false,48243132571⟩,⟨false,48316343802⟩⟩, ⟨⟨true,4779389413⟩,⟨true,4769515087⟩⟩,
        ⟨⟨false,486645267⟩,⟨false,487919845⟩⟩, ⟨⟨true,50914753⟩,⟨true,50753630⟩⟩,
        ⟨⟨false,5379601⟩,⟨false,5399910⟩⟩, ⟨⟨true,580052⟩,⟨true,577280⟩⟩,
        ⟨⟨false,62458⟩,⟨false,63074⟩⟩, ⟨⟨true,7067⟩,⟨true,6696⟩⟩,
        ⟨⟨false,614⟩,⟨false,959⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6107614121165⟩,⟨false,6109184847934⟩⟩, [
        ⟨⟨false,6083517488055⟩,⟨false,6085106572617⟩⟩,
        ⟨⟨true,512363980705⟩,⟨true,511872688103⟩⟩,
        ⟨⟨false,48016899996⟩,⟨false,48090184725⟩⟩, ⟨⟨true,4754238492⟩,⟨true,4744388520⟩⟩,
        ⟨⟨false,483963128⟩,⟨false,485233271⟩⟩, ⟨⟨true,50626012⟩,⟨true,50465506⟩⟩,
        ⟨⟨false,5348350⟩,⟨false,5368612⟩⟩, ⟨⟨true,576653⟩,⟨true,573852⟩⟩,
        ⟨⟨false,62065⟩,⟨false,62730⟩⟩, ⟨⟨true,7060⟩,⟨true,6638⟩⟩,
        ⟨⟨false,591⟩,⟨false,984⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6107614121165⟩,⟨false,6109184847934⟩⟩,
        ⟨⟨true,514744846391⟩,⟨true,514253794181⟩⟩,
        ⟨⟨false,48259807958⟩,⟨false,48333216832⟩⟩, ⟨⟨true,4779597381⟩,⟨true,4769719435⟩⟩,
        ⟨⟨false,486647902⟩,⟨false,487922578⟩⟩, ⟨⟨true,50914817⟩,⟨true,50753645⟩⟩,
        ⟨⟨false,5379585⟩,⟨false,5399942⟩⟩, ⟨⟨true,580084⟩,⟨true,577264⟩⟩,
        ⟨⟨false,62442⟩,⟨false,63106⟩⟩, ⟨⟨true,7099⟩,⟨true,6680⟩⟩,
        ⟨⟨false,598⟩,⟨false,991⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6221935906768⟩,⟨false,6223513946239⟩⟩, [
        ⟨⟨false,6197836170819⟩,⟨false,6199432599010⟩⟩,
        ⟨⟨true,511687545285⟩,⟨true,511189779014⟩⟩,
        ⟨⟨false,48023031524⟩,⟨false,48096402389⟩⟩, ⟨⟨true,4754175821⟩,⟨true,4744324551⟩⟩,
        ⟨⟨false,483963797⟩,⟨false,485234002⟩⟩, ⟨⟨true,50626025⟩,⟨true,50465471⟩⟩,
        ⟨⟨false,5348334⟩,⟨false,5368644⟩⟩, ⟨⟨true,576670⟩,⟨true,573821⟩⟩,
        ⟨⟨false,62049⟩,⟨false,62762⟩⟩, ⟨⟨true,7077⟩,⟨true,6607⟩⟩,
        ⟨⟨false,575⟩,⟨false,1016⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6221935906768⟩,⟨false,6223513946239⟩⟩,
        ⟨⟨true,514068379164⟩,⟨true,513570853576⟩⟩,
        ⟨⟨false,48265939834⟩,⟨false,48339434846⟩⟩, ⟨⟨true,4779534704⟩,⟨true,4769655461⟩⟩,
        ⟨⟨false,486648571⟩,⟨false,487923309⟩⟩, ⟨⟨true,50914830⟩,⟨true,50753610⟩⟩,
        ⟨⟨false,5379569⟩,⟨false,5399974⟩⟩, ⟨⟨true,580101⟩,⟨true,577233⟩⟩,
        ⟨⟨false,62426⟩,⟨false,63138⟩⟩, ⟨⟨true,7116⟩,⟨true,6649⟩⟩,
        ⟨⟨false,582⟩,⟨false,1023⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6299675166743⟩,⟨false,6301261459623⟩⟩, [
        ⟨⟨false,6275557485311⟩,⟨false,6277162252469⟩⟩,
        ⟨⟨true,510056094955⟩,⟨true,509553877348⟩⟩,
        ⟨⟨false,48058743066⟩,⟨false,48132292089⟩⟩, ⟨⟨true,4753364062⟩,⟨true,4743506600⟩⟩,
        ⟨⟨false,483982859⟩,⟨false,485253285⟩⟩, ⟨⟨true,50625587⟩,⟨true,50464981⟩⟩,
        ⟨⟨false,5348324⟩,⟨false,5368682⟩⟩, ⟨⟨true,576686⟩,⟨true,573789⟩⟩,
        ⟨⟨false,62033⟩,⟨false,62794⟩⟩, ⟨⟨true,7093⟩,⟨true,6575⟩⟩,
        ⟨⟨false,559⟩,⟨false,1048⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6299675166743⟩,⟨false,6301261459623⟩⟩,
        ⟨⟨true,512436520791⟩,⟨true,511934544987⟩⟩,
        ⟨⟨false,48301660963⟩,⟨false,48375334137⟩⟩, ⟨⟨true,4778722713⟩,⟨true,4768837278⟩⟩,
        ⟨⟨false,486667637⟩,⟨false,487942597⟩⟩, ⟨⟨true,50914392⟩,⟨true,50753120⟩⟩,
        ⟨⟨false,5379559⟩,⟨false,5400012⟩⟩, ⟨⟨true,580117⟩,⟨true,577201⟩⟩,
        ⟨⟨false,62410⟩,⟨false,63170⟩⟩, ⟨⟨true,7132⟩,⟨true,6617⟩⟩,
        ⟨⟨false,566⟩,⟨false,1055⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6352099414546⟩,⟨false,6353693501934⟩⟩, [
        ⟨⟨false,6327946923936⟩,⟨false,6329559584862⟩⟩,
        ⟨⟨true,508163189385⟩,⟨true,507657875897⟩⟩,
        ⟨⟨false,48128131380⟩,⟨false,48201893230⟩⟩, ⟨⟨true,4750784524⟩,⟨true,4740915456⟩⟩,
        ⟨⟨false,484080032⟩,⟨false,485351078⟩⟩, ⟨⟨true,50621901⟩,⟨true,50461221⟩⟩,
        ⟨⟨false,5348444⟩,⟨false,5368851⟩⟩, ⟨⟨true,576702⟩,⟨true,573757⟩⟩,
        ⟨⟨false,62017⟩,⟨false,62826⟩⟩, ⟨⟨true,7109⟩,⟨true,6543⟩⟩,
        ⟨⟨false,543⟩,⟨false,1080⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6352099414546⟩,⟨false,6353693501934⟩⟩,
        ⟨⟨true,510542321179⟩,⟨true,510037251311⟩⟩,
        ⟨⟨false,48371098042⟩,⟨false,48444984034⟩⟩, ⟨⟨true,4776141316⟩,⟨true,4766244267⟩⟩,
        ⟨⟨false,486764878⟩,⟨false,488040465⟩⟩, ⟨⟨true,50910704⟩,⟨true,50749357⟩⟩,
        ⟨⟨false,5379679⟩,⟨false,5400181⟩⟩, ⟨⟨true,580133⟩,⟨true,577169⟩⟩,
        ⟨⟨false,62394⟩,⟨false,63202⟩⟩, ⟨⟨true,7148⟩,⟨true,6585⟩⟩,
        ⟨⟨false,550⟩,⟨false,1087⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6387158809368⟩,⟨false,6388759610874⟩⟩, [
        ⟨⟨false,6362959715625⟩,⟨false,6364579182255⟩⟩,
        ⟨⟨true,506365714760⟩,⟨true,505858226704⟩⟩,
        ⟨⟨false,48221077474⟩,⟨false,48295049242⟩⟩, ⟨⟨true,4745943668⟩,⟨true,4736058871⟩⟩,
        ⟨⟨false,484333914⟩,⟨false,485606078⟩⟩, ⟨⟨true,50608518⟩,⟨true,50447718⟩⟩,
        ⟨⟨false,5349132⟩,⟨false,5369594⟩⟩, ⟨⟨true,576687⟩,⟨true,573694⟩⟩,
        ⟨⟨false,62001⟩,⟨false,62858⟩⟩, ⟨⟨true,7125⟩,⟨true,6511⟩⟩,
        ⟨⟨false,527⟩,⟨false,1112⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6387158809368⟩,⟨false,6388759610874⟩⟩,
        ⟨⟨true,508742419456⟩,⟨true,508235177141⟩⟩,
        ⟨⟨false,48464171443⟩,⟨false,48538267357⟩⟩, ⟨⟨true,4771293739⟩,⟨true,4761380953⟩⟩,
        ⟨⟨false,487019117⟩,⟨false,488295823⟩⟩, ⟨⟨true,50897300⟩,⟨true,50735836⟩⟩,
        ⟨⟨false,5380369⟩,⟨false,5400924⟩⟩, ⟨⟨true,580118⟩,⟨true,577106⟩⟩,
        ⟨⟨false,62378⟩,⟨false,63234⟩⟩, ⟨⟨true,7164⟩,⟨true,6553⟩⟩,
        ⟨⟨false,534⟩,⟨false,1119⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6410410633186⟩,⟨false,6412016890607⟩⟩, [
        ⟨⟨false,6386159707866⟩,⟨false,6387784705432⟩⟩,
        ⟨⟨true,504820386904⟩,⟨true,504311359919⟩⟩,
        ⟨⟨false,48324454043⟩,⟨false,48398614070⟩⟩, ⟨⟨true,4738998096⟩,⟨true,4729095153⟩⟩,
        ⟨⟨false,484802559⟩,⟨false,486076342⟩⟩, ⟨⟨true,50576785⟩,⟨true,50415804⟩⟩,
        ⟨⟨false,5351270⟩,⟨false,5371790⟩⟩, ⟨⟨true,576564⟩,⟨true,573523⟩⟩,
        ⟨⟨false,61987⟩,⟨false,62892⟩⟩, ⟨⟨true,7141⟩,⟨true,6479⟩⟩,
        ⟨⟨false,511⟩,⟨false,1144⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6410410633186⟩,⟨false,6412016890607⟩⟩,
        ⟨⟨true,507193609282⟩,⟨true,506684830071⟩⟩,
        ⟨⟨false,48567782989⟩,⟨false,48642067204⟩⟩, ⟨⟨true,4764332242⟩,⟨true,4754401301⟩⟩,
        ⟨⟨false,487488844⟩,⟨false,488767170⟩⟩, ⟨⟨true,50865491⟩,⟨true,50703848⟩⟩,
        ⟨⟨false,5382512⟩,⟨false,5403121⟩⟩, ⟨⟨true,579995⟩,⟨true,576934⟩⟩,
        ⟨⟨false,62364⟩,⟨false,63268⟩⟩, ⟨⟨true,7180⟩,⟨true,6521⟩⟩,
        ⟨⟨false,518⟩,⟨false,1151⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6425703539645⟩,⟨false,6427314049932⟩⟩, [
        ⟨⟨false,6401401139986⟩,⟨false,6403030447046⟩⟩,
        ⟨⟨true,503571438353⟩,⟨true,503061306293⟩⟩,
        ⟨⟨false,48427091011⟩,⟨false,48501410739⟩⟩, ⟨⟨true,4730539062⟩,⟨true,4720617401⟩⟩,
        ⟨⟨false,485501733⟩,⟨false,486777530⟩⟩, ⟨⟨true,50518852⟩,⟨true,50357623⟩⟩,
        ⟨⟨false,5356064⟩,⟨false,5376649⟩⟩, ⟨⟨true,576187⟩,⟨true,573096⟩⟩,
        ⟨⟨false,61997⟩,⟨false,62950⟩⟩, ⟨⟨true,7157⟩,⟨true,6447⟩⟩,
        ⟨⟨false,495⟩,⟨false,1176⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6425703539645⟩,⟨false,6427314049932⟩⟩,
        ⟨⟨true,505940418315⟩,⟨true,505430535940⟩⟩,
        ⟨⟨false,48670770610⟩,⟨false,48745214607⟩⟩, ⟨⟨true,4755844141⟩,⟨true,4745894455⟩⟩,
        ⟨⟨false,488190433⟩,⟨false,489470779⟩⟩, ⟨⟨true,50807356⟩,⟨true,50645466⟩⟩,
        ⟨⟨false,5387323⟩,⟨false,5407999⟩⟩, ⟨⟨true,579617⟩,⟨true,576505⟩⟩,
        ⟨⟨false,62374⟩,⟨false,63326⟩⟩, ⟨⟨true,7196⟩,⟨true,6489⟩⟩,
        ⟨⟨false,502⟩,⟨false,1183⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6435678322256⟩,⟨false,6437292042997⟩⟩, [
        ⟨⟨false,6411328626307⟩,⟨false,6412961183833⟩⟩,
        ⟨⟨true,502605071637⟩,⟨true,502094133216⟩⟩,
        ⟨⟨false,48521352054⟩,⟨false,48595802367⟩⟩, ⟨⟨true,4721325713⟩,⟨true,4711386091⟩⟩,
        ⟨⟨false,486404132⟩,⟨false,487682197⟩⟩, ⟨⟨true,50430308⟩,⟨true,50268765⟩⟩,
        ⟨⟨false,5364753⟩,⟨false,5385416⟩⟩, ⟨⟨true,575354⟩,⟨true,572212⟩⟩,
        ⟨⟨false,62058⟩,⟨false,63059⟩⟩, ⟨⟨true,7173⟩,⟨true,6415⟩⟩,
        ⟨⟨false,479⟩,⟨false,1208⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6435678322256⟩,⟨false,6437292042997⟩⟩,
        ⟨⟨true,504969428620⟩,⟨true,504458741305⟩⟩,
        ⟨⟨false,48765484449⟩,⟨false,48840059159⟩⟩, ⟨⟨true,4746586353⟩,⟨true,4736618670⟩⟩,
        ⟨⟨false,489097203⟩,⟨false,490379822⟩⟩, ⟨⟨true,50718380⟩,⟨true,50556175⟩⟩,
        ⟨⟨false,5396054⟩,⟨false,5416807⟩⟩, ⟨⟨true,578779⟩,⟨true,575614⟩⟩,
        ⟨⟨false,62435⟩,⟨false,63435⟩⟩, ⟨⟨true,7212⟩,⟨true,6457⟩⟩,
        ⟨⟨false,486⟩,⟨false,1215⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6442130365139⟩,⟨false,6443746446890⟩⟩, [
        ⟨⟨false,6417739646861⟩,⟨false,6419374591974⟩⟩,
        ⟨⟨true,501881886704⟩,⟨true,501370362262⟩⟩,
        ⟨⟨false,48603055431⟩,⟨false,48677609615⟩⟩, ⟨⟨true,4712080902⟩,⟨true,4702124964⟩⟩,
        ⟨⟨false,487451804⟩,⟨false,488732260⟩⟩, ⟨⟨true,50311414⟩,⟨true,50149503⟩⟩,
        ⟨⟨false,5378250⟩,⟨false,5399000⟩⟩, ⟨⟨true,573837⟩,⟨true,570644⟩⟩,
        ⟨⟨false,62208⟩,⟨false,63261⟩⟩, ⟨⟨true,7177⟩,⟨true,6371⟩⟩,
        ⟨⟨false,463⟩,⟨false,1240⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6442130365139⟩,⟨false,6443746446890⟩⟩,
        ⟨⟨true,504241601855⟩,⟨true,503730329382⟩⟩,
        ⟨⟨false,48847713867⟩,⟨false,48922392623⟩⟩, ⟨⟨true,4737281837⟩,⟨true,4727297789⟩⟩,
        ⟨⟨false,490151662⟩,⟨false,491436679⟩⟩, ⟨⟨true,50598715⟩,⟨true,50436139⟩⟩,
        ⟨⟨false,5409638⟩,⟨false,5430480⟩⟩, ⟨⟨true,577255⟩,⟨true,574033⟩⟩,
        ⟨⟨false,62589⟩,⟨false,63637⟩⟩, ⟨⟨true,7216⟩,⟨true,6413⟩⟩,
        ⟨⟨false,470⟩,⟨false,1247⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5042218416682⟩,⟨false,5048289879851⟩⟩, [
        ⟨⟨false,5012777074541⟩,⟨false,5018853684503⟩⟩,
        ⟨⟨true,542804700437⟩,⟨true,541728027429⟩⟩,
        ⟨⟨false,58623264017⟩,⟨false,58785846606⟩⟩, ⟨⟨true,6375089824⟩,⟨true,6352412009⟩⟩,
        ⟨⟨false,689256123⟩,⟨false,692273307⟩⟩, ⟨⟨true,75273006⟩,⟨true,74883890⟩⟩,
        ⟨⟨false,8146159⟩,⟨false,8195284⟩⟩, ⟨⟨true,893404⟩,⟨true,887278⟩⟩,
        ⟨⟨false,96746⟩,⟨false,97532⟩⟩, ⟨⟨true,10677⟩,⟨true,10543⟩⟩,
        ⟨⟨false,1128⟩,⟨false,1191⟩⟩, ⟨⟨true,152⟩,⟨true,101⟩⟩], [
        ⟨⟨false,5042218416682⟩,⟨false,5048289879851⟩⟩,
        ⟨⟨true,545996963964⟩,⟨true,544918312727⟩⟩,
        ⟨⟨false,58969422342⟩,⟨false,59132498395⟩⟩, ⟨⟨true,6412782623⟩,⟨true,6390020504⟩⟩,
        ⟨⟨false,693347362⟩,⟨false,696377098⟩⟩, ⟨⟨true,75720378⟩,⟨true,75329514⟩⟩,
        ⟨⟨false,8194760⟩,⟨false,8244113⟩⟩, ⟨⟨true,898740⟩,⟨true,892586⟩⟩,
        ⟨⟨false,97326⟩,⟨false,98117⟩⟩, ⟨⟨true,10741⟩,⟨true,10606⟩⟩,
        ⟨⟨false,1138⟩,⟨false,1197⟩⟩, ⟨⟨true,154⟩,⟨true,103⟩⟩, ⟨⟨true,12⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8251208027073⟩,⟨false,8260666052214⟩⟩, [
        ⟨⟨false,8207524066188⟩,⟨false,8216993379498⟩⟩,
        ⟨⟨true,844197172551⟩,⟨true,842547049977⟩⟩,
        ⟨⟨false,86999463117⟩,⟨false,87240489016⟩⟩, ⟨⟨true,9066315506⟩,⟨true,9033886593⟩⟩,
        ⟨⟨false,943091777⟩,⟨false,947256992⟩⟩, ⟨⟨true,99473700⟩,⟨true,98954017⟩⟩,
        ⟨⟨false,10432468⟩,⟨false,10496118⟩⟩, ⟨⟨true,1112528⟩,⟨true,1104789⟩⟩,
        ⟨⟨false,117460⟩,⟨false,118449⟩⟩, ⟨⟨true,12699⟩,⟨true,12496⟩⟩,
        ⟨⟨false,1291⟩,⟨false,1408⟩⟩, ⟨⟨true,196⟩,⟨true,94⟩⟩], [
        ⟨⟨false,8251208027073⟩,⟨false,8260666052214⟩⟩,
        ⟨⟨true,848735926353⟩,⟨true,847083234236⟩⟩,
        ⟨⟨false,87473028827⟩,⟨false,87714716823⟩⟩, ⟨⟨true,9116116728⟩,⟨true,9083576671⟩⟩,
        ⟨⟨false,948330606⟩,⟨false,952511969⟩⟩, ⟨⟨true,100030701⟩,⟨true,99508829⟩⟩,
        ⟨⟨false,10491474⟩,⟨false,10555403⟩⟩, ⟨⟨true,1118867⟩,⟨true,1111090⟩⟩,
        ⟨⟨false,118132⟩,⟨false,119132⟩⟩, ⟨⟨true,12770⟩,⟨true,12568⟩⟩,
        ⟨⟨false,1301⟩,⟨false,1415⟩⟩, ⟨⟨true,198⟩,⟨true,96⟩⟩, ⟨⟨true,28⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10276561613577⟩,⟨false,10287855852630⟩⟩, [
        ⟨⟨false,10226351306913⟩,⟨false,10237661585864⟩⟩,
        ⟨⟨true,1006348954310⟩,⟨true,1004399117623⟩⟩,
        ⟨⟨false,100007898228⟩,⟨false,100285479892⟩⟩,
        ⟨⟨true,10118384267⟩,⟨true,10081985898⟩⟩, ⟨⟨false,1027742451⟩,⟨false,1032312607⟩⟩,
        ⟨⟨true,106366549⟩,⟨true,105807099⟩⟩, ⟨⟨false,10988541⟩,⟨false,11056029⟩⟩,
        ⟨⟨true,1158127⟩,⟨true,1149999⟩⟩, ⟨⟨false,121123⟩,⟨false,122191⟩⟩,
        ⟨⟨true,13028⟩,⟨true,12774⟩⟩, ⟨⟨false,1291⟩,⟨false,1457⟩⟩, ⟨⟨true,228⟩,⟨true,78⟩⟩], [
        ⟨⟨false,10276561613577⟩,⟨false,10287855852630⟩⟩,
        ⟨⟨true,1011413674689⟩,⟨true,1009461137876⟩⟩,
        ⟨⟨false,100523933840⟩,⟨false,100802230400⟩⟩,
        ⟨⟨true,10171631524⟩,⟨true,10135114249⟩⟩, ⟨⟨false,1033260280⟩,⟨false,1037847503⟩⟩,
        ⟨⟨true,106946342⟩,⟨true,106384597⟩⟩, ⟨⟨false,11049397⟩,⟨false,11117172⟩⟩,
        ⟨⟨true,1164617⟩,⟨true,1156451⟩⟩, ⟨⟨false,121807⟩,⟨false,122888⟩⟩,
        ⟨⟨true,13099⟩,⟨true,12846⟩⟩, ⟨⟨false,1301⟩,⟨false,1464⟩⟩, ⟨⟨true,230⟩,⟨true,80⟩⟩,
        ⟨⟨true,44⟩,⟨false,104⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11544269757981⟩,⟨false,11556524868528⟩⟩, [
        ⟨⟨false,11491276903357⟩,⟨false,11503551105231⟩⟩,
        ⟨⟨true,1090117199734⟩,⟨true,1088013186117⟩⟩,
        ⟨⟨false,105555565446⟩,⟨false,105849523959⟩⟩,
        ⟨⟨true,10489316758⟩,⟨true,10451408645⟩⟩, ⟨⟨false,1052430032⟩,⟨false,1057129785⟩⟩,
        ⟨⟨true,108032728⟩,⟨true,107462586⟩⟩, ⟨⟨false,11099908⟩,⟨false,11168284⟩⟩,
        ⟨⟨true,1165734⟩,⟨true,1157499⟩⟩, ⟨⟨false,121607⟩,⟨false,122730⟩⟩,
        ⟨⟨true,13088⟩,⟨true,12783⟩⟩, ⟨⟨false,1275⟩,⟨false,1489⟩⟩, ⟨⟨true,260⟩,⟨true,62⟩⟩], [
        ⟨⟨false,11544269757981⟩,⟨false,11556524868528⟩⟩,
        ⟨⟨true,1095367220006⟩,⟨true,1093260498983⟩⟩,
        ⟨⟨false,106083983765⟩,⟨false,106378672043⟩⟩,
        ⟨⟨true,10543396362⟩,⟨true,10505367365⟩⟩, ⟨⟨false,1058003730⟩,⟨false,1062720750⟩⟩,
        ⟨⟨true,108616310⟩,⟨true,108043854⟩⟩, ⟨⟨false,11161022⟩,⟨false,11229682⟩⟩,
        ⟨⟨true,1172240⟩,⟨true,1163967⟩⟩, ⟨⟨false,122291⟩,⟨false,123429⟩⟩,
        ⟨⟨true,13159⟩,⟨true,12855⟩⟩, ⟨⟨false,1285⟩,⟨false,1496⟩⟩, ⟨⟨true,262⟩,⟨true,64⟩⟩,
        ⟨⟨true,60⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12331177089093⟩,⟨false,12343911719435⟩⟩, [
        ⟨⟨false,12277113910618⟩,⟨false,12289869324663⟩⟩,
        ⟨⟨true,1131021805127⟩,⟨true,1128839615185⟩⟩,
        ⟨⟨false,107689558146⟩,⟨false,107990467769⟩⟩,
        ⟨⟨true,10602040389⟩,⟨true,10563611608⟩⟩, ⟨⟨false,1058363080⟩,⟨false,1063098843⟩⟩,
        ⟨⟨true,108350555⟩,⟨true,107778005⟩⟩, ⟨⟨false,11116748⟩,⟨false,11185310⟩⟩,
        ⟨⟨true,1166674⟩,⟨true,1158379⟩⟩, ⟨⟨false,121631⟩,⟨false,122803⟩⟩,
        ⟨⟨true,13120⟩,⟨true,12767⟩⟩, ⟨⟨false,1259⟩,⟨false,1521⟩⟩, ⟨⟨true,292⟩,⟨true,46⟩⟩], [
        ⟨⟨false,12331177089093⟩,⟨false,12343911719435⟩⟩,
        ⟨⟨true,1136328091138⟩,⟨true,1134143204567⟩⟩,
        ⟨⟨false,108220952257⟩,⟨false,108522595325⟩⟩,
        ⟨⟨true,10656278633⟩,⟨true,10617728536⟩⟩, ⟨⟨false,1063945230⟩,⟨false,1068698299⟩⟩,
        ⟨⟨true,108934591⟩,⟨true,108359724⟩⟩, ⟨⟨false,11177885⟩,⟨false,11246735⟩⟩,
        ⟨⟨true,1173181⟩,⟨true,1164848⟩⟩, ⟨⟨false,122315⟩,⟨false,123502⟩⟩,
        ⟨⟨true,13191⟩,⟨true,12839⟩⟩, ⟨⟨false,1269⟩,⟨false,1528⟩⟩, ⟨⟨true,294⟩,⟨true,48⟩⟩,
        ⟨⟨true,76⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12815587853227⟩,⟨false,12828545725816⟩⟩, [
        ⟨⟨false,12761174993575⟩,⟨false,12774154455032⟩⟩,
        ⟨⟨true,1149321900904⟩,⟨true,1147100383399⟩⟩,
        ⟨⟨false,108386489567⟩,⟨false,108690125186⟩⟩,
        ⟨⟨true,10629088183⟩,⟨true,10590505098⟩⟩, ⟨⟨false,1059411605⟩,⟨false,1064155397⟩⟩,
        ⟨⟨true,108392241⟩,⟨true,107819263⟩⟩, ⟨⟨false,11118366⟩,⟨false,11186989⟩⟩,
        ⟨⟨true,1166762⟩,⟨true,1158419⟩⟩, ⟨⟨false,121615⟩,⟨false,122835⟩⟩,
        ⟨⟨true,13152⟩,⟨true,12751⟩⟩, ⟨⟨false,1243⟩,⟨false,1553⟩⟩, ⟨⟨true,324⟩,⟨true,30⟩⟩], [
        ⟨⟨false,12815587853227⟩,⟨false,12828545725816⟩⟩,
        ⟨⟨true,1154641674345⟩,⟨true,1152417466285⟩⟩,
        ⟨⟨false,108918409768⟩,⟨false,109222779601⟩⟩,
        ⟨⟨true,10683347207⟩,⟨true,10644642733⟩⟩, ⟨⟨false,1064994579⟩,⟨false,1069755680⟩⟩,
        ⟨⟨true,108976310⟩,⟨true,108401015⟩⟩, ⟨⟨false,11179504⟩,⟨false,11248415⟩⟩,
        ⟨⟨true,1173269⟩,⟨true,1164888⟩⟩, ⟨⟨false,122299⟩,⟨false,123534⟩⟩,
        ⟨⟨true,13223⟩,⟨true,12823⟩⟩, ⟨⟨false,1253⟩,⟨false,1560⟩⟩, ⟨⟨true,326⟩,⟨true,32⟩⟩,
        ⟨⟨true,92⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13111314092622⟩,⟨false,13124364350442⟩⟩, [
        ⟨⟨false,13056817294836⟩,⟨false,13069889446574⟩⟩,
        ⟨⟨true,1156264586327⟩,⟨true,1154023200100⟩⟩,
        ⟨⟨false,108553571086⟩,⟨false,108858133451⟩⟩,
        ⟨⟨true,10633264562⟩,⟨true,10594646886⟩⟩, ⟨⟨false,1059516655⟩,⟨false,1064261665⟩⟩,
        ⟨⟨true,108395017⟩,⟨true,107821961⟩⟩, ⟨⟨false,11118412⟩,⟨false,11187086⟩⟩,
        ⟨⟨true,1166794⟩,⟨true,1158403⟩⟩, ⟨⟨false,121599⟩,⟨false,122867⟩⟩,
        ⟨⟨true,13184⟩,⟨true,12735⟩⟩, ⟨⟨false,1227⟩,⟨false,1585⟩⟩, ⟨⟨true,356⟩,⟨true,14⟩⟩], [
        ⟨⟨false,13111314092622⟩,⟨false,13124364350442⟩⟩,
        ⟨⟨true,1161586438914⟩,⟨true,1159342363585⟩⟩,
        ⟨⟨false,109085544058⟩,⟨false,109390840769⟩⟩,
        ⟨⟨true,10687524961⟩,⟨true,10648785886⟩⟩, ⟨⟨false,1065099665⟩,⟨false,1069861983⟩⟩,
        ⟨⟨true,108979086⟩,⟨true,108403716⟩⟩, ⟨⟨false,11179550⟩,⟨false,11248512⟩⟩,
        ⟨⟨true,1173301⟩,⟨true,1164872⟩⟩, ⟨⟨false,122283⟩,⟨false,123566⟩⟩,
        ⟨⟨true,13255⟩,⟨true,12807⟩⟩, ⟨⟨false,1237⟩,⟨false,1592⟩⟩, ⟨⟨true,358⟩,⟨true,16⟩⟩,
        ⟨⟨true,108⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13290354813129⟩,⟨false,13303434436605⟩⟩, [
        ⟨⟨false,13235849110038⟩,⟨false,13248950690246⟩⟩,
        ⟨⟨true,1157891417326⟩,⟨true,1155639756462⟩⟩,
        ⟨⟨false,108571212515⟩,⟨false,108875986323⟩⟩,
        ⟨⟨true,10633480374⟩,⟨true,10594858878⟩⟩, ⟨⟨false,1059519332⟩,⟨false,1064264441⟩⟩,
        ⟨⟨true,108395080⟩,⟨true,107821976⟩⟩, ⟨⟨false,11118396⟩,⟨false,11187118⟩⟩,
        ⟨⟨true,1166826⟩,⟨true,1158387⟩⟩, ⟨⟨false,121583⟩,⟨false,122899⟩⟩,
        ⟨⟨true,13216⟩,⟨true,12719⟩⟩, ⟨⟨false,1211⟩,⟨false,1617⟩⟩, ⟨⟨true,388⟩,⟨false,2⟩⟩], [
        ⟨⟨false,13290354813129⟩,⟨false,13303434436605⟩⟩,
        ⟨⟨true,1163213376868⟩,⟨true,1160959026901⟩⟩,
        ⟨⟨false,109103186844⟩,⟨false,109408695008⟩⟩,
        ⟨⟨true,10687740790⟩,⟨true,10648997897⟩⟩, ⟨⟨false,1065102342⟩,⟨false,1069864759⟩⟩,
        ⟨⟨true,108979149⟩,⟨true,108403731⟩⟩, ⟨⟨false,11179534⟩,⟨false,11248544⟩⟩,
        ⟨⟨true,1173333⟩,⟨true,1164856⟩⟩, ⟨⟨false,122267⟩,⟨false,123598⟩⟩,
        ⟨⟨true,13287⟩,⟨true,12791⟩⟩, ⟨⟨false,1221⟩,⟨false,1624⟩⟩, ⟨⟨true,390⟩,⟨true,0⟩⟩,
        ⟨⟨true,124⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13397845160927⟩,⟨false,13410941414450⟩⟩, [
        ⟨⟨false,13343336943948⟩,⟨false,13356455180264⟩⟩,
        ⟨⟨true,1157312873295⟩,⟨true,1155055235491⟩⟩,
        ⟨⟨false,108576178068⟩,⟨false,108881023989⟩⟩,
        ⟨⟨true,10633432357⟩,⟨true,10594809835⟩⟩, ⟨⟨false,1059519813⟩,⟨false,1064264979⟩⟩,
        ⟨⟨true,108395095⟩,⟨true,107821943⟩⟩, ⟨⟨false,11118380⟩,⟨false,11187150⟩⟩,
        ⟨⟨true,1166843⟩,⟨true,1158356⟩⟩, ⟨⟨false,121567⟩,⟨false,122931⟩⟩,
        ⟨⟨true,13233⟩,⟨true,12688⟩⟩, ⟨⟨false,1195⟩,⟨false,1649⟩⟩, ⟨⟨true,405⟩,⟨false,33⟩⟩], [
        ⟨⟨false,13397845160927⟩,⟨false,13410941414450⟩⟩,
        ⟨⟨true,1162634808462⟩,⟨true,1160374481776⟩⟩,
        ⟨⟨false,109108152652⟩,⟨false,109413732929⟩⟩,
        ⟨⟨true,10687692770⟩,⟨true,10648948851⟩⟩, ⟨⟨false,1065102823⟩,⟨false,1069865297⟩⟩,
        ⟨⟨true,108979164⟩,⟨true,108403698⟩⟩, ⟨⟨false,11179518⟩,⟨false,11248576⟩⟩,
        ⟨⟨true,1173350⟩,⟨true,1164825⟩⟩, ⟨⟨false,122251⟩,⟨false,123630⟩⟩,
        ⟨⟨true,13304⟩,⟨true,12760⟩⟩, ⟨⟨false,1205⟩,⟨false,1656⟩⟩, ⟨⟨true,407⟩,⟨false,31⟩⟩,
        ⟨⟨true,140⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13461838775316⟩,⟨false,13474955053572⟩⟩, [
        ⟨⟨false,13407317224249⟩,⟨false,13420455553242⟩⟩,
        ⟨⟨true,1156037953110⟩,⟨true,1153776305230⟩⟩,
        ⟨⟨false,108602700468⟩,⟨false,108907695626⟩⟩,
        ⟨⟨true,10632858621⟩,⟨true,10594231290⟩⟩, ⟨⟨false,1059532644⟩,⟨false,1064277987⟩⟩,
        ⟨⟨true,108394823⟩,⟨true,107821619⟩⟩, ⟨⟨false,11118366⟩,⟨false,11187184⟩⟩,
        ⟨⟨true,1166859⟩,⟨true,1158324⟩⟩, ⟨⟨false,121551⟩,⟨false,122963⟩⟩,
        ⟨⟨true,13249⟩,⟨true,12656⟩⟩, ⟨⟨false,1179⟩,⟨false,1681⟩⟩, ⟨⟨true,421⟩,⟨false,65⟩⟩], [
        ⟨⟨false,13461838775316⟩,⟨false,13474955053572⟩⟩,
        ⟨⟨true,1161359599783⟩,⟨true,1159095263801⟩⟩,
        ⟨⟨false,109134681514⟩,⟨false,109440411024⟩⟩,
        ⟨⟨true,10687118885⟩,⟨true,10648370156⟩⟩, ⟨⟨false,1065115656⟩,⟨false,1069878307⟩⟩,
        ⟨⟨true,108978892⟩,⟨true,108403374⟩⟩, ⟨⟨false,11179504⟩,⟨false,11248610⟩⟩,
        ⟨⟨true,1173366⟩,⟨true,1164793⟩⟩, ⟨⟨false,122235⟩,⟨false,123662⟩⟩,
        ⟨⟨true,13320⟩,⟨true,12728⟩⟩, ⟨⟨false,1189⟩,⟨false,1688⟩⟩, ⟨⟨true,423⟩,⟨false,63⟩⟩,
        ⟨⟨true,156⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13499621105803⟩,⟨false,13512755351669⟩⟩, [
        ⟨⟨false,13445076601582⟩,⟨false,13458232968057⟩⟩,
        ⟨⟨true,1154733415328⟩,⟨true,1152468960113⟩⟩,
        ⟨⟨false,108648434100⟩,⟨false,108953605485⟩⟩,
        ⟨⟨true,10631232119⟩,⟨true,10592595901⟩⟩, ⟨⟨false,1059591274⟩,⟨false,1064337071⟩⟩,
        ⟨⟨true,108392706⟩,⟨true,107819433⟩⟩, ⟨⟨false,11118422⟩,⟨false,11187289⟩⟩,
        ⟨⟨true,1166875⟩,⟨true,1158292⟩⟩, ⟨⟨false,121535⟩,⟨false,122995⟩⟩,
        ⟨⟨true,13265⟩,⟨true,12624⟩⟩, ⟨⟨false,1163⟩,⟨false,1713⟩⟩, ⟨⟨true,437⟩,⟨false,97⟩⟩], [
        ⟨⟨false,13499621105803⟩,⟨false,13512755351669⟩⟩,
        ⟨⟨true,1160054245743⟩,⟨true,1157787103464⟩⟩,
        ⟨⟨false,109180444581⟩,⟨false,109486350324⟩⟩,
        ⟨⟨true,10685491309⟩,⟨true,10646733690⟩⟩, ⟨⟨false,1065174326⟩,⟨false,1069937432⟩⟩,
        ⟨⟨true,108976773⟩,⟨true,108401187⟩⟩, ⟨⟨false,11179560⟩,⟨false,11248715⟩⟩,
        ⟨⟨true,1173382⟩,⟨true,1164761⟩⟩, ⟨⟨false,122219⟩,⟨false,123694⟩⟩,
        ⟨⟨true,13336⟩,⟨true,12696⟩⟩, ⟨⟨false,1173⟩,⟨false,1720⟩⟩, ⟨⟨true,439⟩,⟨false,95⟩⟩,
        ⟨⟨true,172⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13521743176423⟩,⟨false,13534891638575⟩⟩, [
        ⟨⟨false,13467171596397⟩,⟨false,13480342234154⟩⟩,
        ⟨⟨true,1153645288179⟩,⟨true,1151378825321⟩⟩,
        ⟨⟨false,108702411439⟩,⟨false,109007753364⟩⟩,
        ⟨⟨true,10628534953⟩,⟨true,10589886812⟩⟩, ⟨⟨false,1059726999⟩,⟨false,1064473598⟩⟩,
        ⟨⟨true,108385849⟩,⟨true,107812484⟩⟩, ⟨⟨false,11118750⟩,⟨false,11187667⟩⟩,
        ⟨⟨true,1166881⟩,⟨true,1158250⟩⟩, ⟨⟨false,121519⟩,⟨false,123027⟩⟩,
        ⟨⟨true,13281⟩,⟨true,12592⟩⟩, ⟨⟨false,1147⟩,⟨false,1745⟩⟩, ⟨⟨true,453⟩,⟨false,129⟩⟩], [
        ⟨⟨false,13521743176423⟩,⟨false,13534891638575⟩⟩,
        ⟨⟨true,1158964765713⟩,⟨true,1156695616703⟩⟩,
        ⟨⟨false,109234490010⟩,⟨false,109540566329⟩⟩,
        ⟨⟨true,10682790692⟩,⟨true,10644021142⟩⟩, ⟨⟨false,1065310225⟩,⟨false,1070074138⟩⟩,
        ⟨⟨true,108969909⟩,⟨true,108394225⟩⟩, ⟨⟨false,11179888⟩,⟨false,11249093⟩⟩,
        ⟨⟨true,1173388⟩,⟨true,1164719⟩⟩, ⟨⟨false,122203⟩,⟨false,123726⟩⟩,
        ⟨⟨true,13352⟩,⟨true,12664⟩⟩, ⟨⟨false,1157⟩,⟨false,1752⟩⟩, ⟨⟨true,455⟩,⟨false,127⟩⟩,
        ⟨⟨true,188⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13534588579439⟩,⟨false,13547747499545⟩⟩, [
        ⟨⟨false,13479990530686⟩,⟨false,13493171663005⟩⟩,
        ⟨⟨true,1152824591222⟩,⟨true,1150556665918⟩⟩,
        ⟨⟨false,108755181812⟩,⟨false,109060673883⟩⟩,
        ⟨⟨true,10625126983⟩,⟨true,10586465534⟩⟩, ⟨⟨false,1059948035⟩,⟨false,1064695757⟩⟩,
        ⟨⟨true,108371473⟩,⟨true,107797976⟩⟩, ⟨⟨false,11119667⟩,⟨false,11188640⟩⟩,
        ⟨⟨true,1166844⟩,⟨true,1158164⟩⟩, ⟨⟨false,121503⟩,⟨false,123059⟩⟩,
        ⟨⟨true,13297⟩,⟨true,12560⟩⟩, ⟨⟨false,1131⟩,⟨false,1777⟩⟩, ⟨⟨true,469⟩,⟨false,161⟩⟩], [
        ⟨⟨false,13534588579439⟩,⟨false,13547747499545⟩⟩,
        ⟨⟨true,1158142359335⟩,⟨true,1155871748489⟩⟩,
        ⟨⟨false,109287371258⟩,⟨false,109593597807⟩⟩,
        ⟨⟨true,10679375500⟩,⟨true,10640592628⟩⟩, ⟨⟨false,1065531733⟩,⟨false,1070296770⟩⟩,
        ⟨⟨true,108955500⟩,⟨true,108379684⟩⟩, ⟨⟨false,11180806⟩,⟨false,11250069⟩⟩,
        ⟨⟨true,1173351⟩,⟨true,1164633⟩⟩, ⟨⟨false,122187⟩,⟨false,123758⟩⟩,
        ⟨⟨true,13368⟩,⟨true,12632⟩⟩, ⟨⟨false,1141⟩,⟨false,1784⟩⟩, ⟨⟨true,471⟩,⟨false,159⟩⟩,
        ⟨⟨true,204⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13541985562455⟩,⟨false,13555151806246⟩⟩, [
        ⟨⟨false,13487364433820⟩,⟨false,13500552910633⟩⟩,
        ⟨⟨true,1152242997836⟩,⟨true,1149974010178⟩⟩,
        ⟨⟨false,108801185669⟩,⟨false,109106802353⟩⟩,
        ⟨⟨true,10621477546⟩,⟨true,10582802832⟩⟩, ⟨⟨false,1060238373⟩,⟨false,1064987440⟩⟩,
        ⟨⟨true,108348328⟩,⟨true,107774659⟩⟩, ⟨⟨false,11121497⟩,⟨false,11190530⟩⟩,
        ⟨⟨true,1166720⟩,⟨true,1157990⟩⟩, ⟨⟨false,121489⟩,⟨false,123094⟩⟩,
        ⟨⟨true,13313⟩,⟨true,12528⟩⟩, ⟨⟨false,1115⟩,⟨false,1809⟩⟩, ⟨⟨true,485⟩,⟨false,193⟩⟩], [
        ⟨⟨false,13541985562455⟩,⟨false,13555151806246⟩⟩,
        ⟨⟨true,1157558934985⟩,⟨true,1155287261839⟩⟩,
        ⟨⟨false,109333520784⟩,⟨false,109639872083⟩⟩,
        ⟨⟨true,10675714440⟩,⟨true,10636918282⟩⟩, ⟨⟨false,1065823002⟩,⟨false,1070589388⟩⟩,
        ⟨⟨true,108932281⟩,⟨true,108356292⟩⟩, ⟨⟨false,11182640⟩,⟨false,11251965⟩⟩,
        ⟨⟨true,1173227⟩,⟨true,1164459⟩⟩, ⟨⟨false,122173⟩,⟨false,123793⟩⟩,
        ⟨⟨true,13384⟩,⟨true,12600⟩⟩, ⟨⟨false,1125⟩,⟨false,1816⟩⟩, ⟨⟨true,487⟩,⟨false,191⟩⟩,
        ⟨⟨true,220⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13546209781544⟩,⟨false,13559380969714⟩⟩, [
        ⟨⟨false,13491570043674⟩,⟨false,13504763474467⟩⟩,
        ⟨⟨true,1151848527398⟩,⟨true,1149578782172⟩⟩,
        ⟨⟨false,108838262149⟩,⟨false,109143978280⟩⟩,
        ⟨⟨true,10617985555⟩,⟨true,10579298578⟩⟩, ⟨⟨false,1060567936⟩,⟨false,1065318457⟩⟩,
        ⟨⟨true,108317180⟩,⟨true,107743306⟩⟩, ⟨⟨false,11124427⟩,⟨false,11193526⟩⟩,
        ⟨⟨true,1166464⟩,⟨true,1157684⟩⟩, ⟨⟨false,121492⟩,⟨false,123146⟩⟩,
        ⟨⟨true,13329⟩,⟨true,12496⟩⟩, ⟨⟨false,1099⟩,⟨false,1841⟩⟩, ⟨⟨true,501⟩,⟨false,225⟩⟩], [
        ⟨⟨false,13546209781544⟩,⟨false,13559380969714⟩⟩,
        ⟨⟨true,1157162711804⟩,⟨true,1154890280634⟩⟩,
        ⟨⟨false,109370762689⟩,⟨false,109677213617⟩⟩,
        ⟨⟨true,10672206806⟩,⟨true,10633398353⟩⟩, ⟨⟨false,1066154048⟩,⟨false,1070921891⟩⟩,
        ⟨⟨true,108900992⟩,⟨true,108324796⟩⟩, ⟨⟨false,11185583⟩,⟨false,11254973⟩⟩,
        ⟨⟨true,1172969⟩,⟨true,1164151⟩⟩, ⟨⟨false,122177⟩,⟨false,123845⟩⟩,
        ⟨⟨true,13400⟩,⟨true,12568⟩⟩, ⟨⟨false,1109⟩,⟨false,1848⟩⟩, ⟨⟨true,503⟩,⟨false,223⟩⟩,
        ⟨⟨true,236⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13548602123033⟩,⟨false,13561776553603⟩⟩, [
        ⟨⟨false,13493948226064⟩,⟨false,13507144901836⟩⟩,
        ⟨⟨true,1151589793600⟩,⟨true,1149319519513⟩⟩,
        ⟨⟨false,108866454793⟩,⟨false,109172248083⟩⟩,
        ⟨⟨true,10614908832⟩,⟨true,10576211163⟩⟩, ⟨⟨false,1060904214⟩,⟨false,1065656187⟩⟩,
        ⟨⟨true,108280386⟩,⟨true,107706286⟩⟩, ⟨⟨false,11128438⟩,⟨false,11197611⟩⟩,
        ⟨⟨true,1166043⟩,⟨true,1157215⟩⟩, ⟨⟨false,121516⟩,⟨false,123219⟩⟩,
        ⟨⟨true,13345⟩,⟨true,12464⟩⟩, ⟨⟨false,1083⟩,⟨false,1873⟩⟩, ⟨⟨true,517⟩,⟨false,257⟩⟩], [
        ⟨⟨false,13548602123033⟩,⟨false,13561776553603⟩⟩,
        ⟨⟨true,1156902432753⟩,⟨true,1154629471923⟩⟩,
        ⟨⟨false,109399124234⟩,⟨false,109705652533⟩⟩,
        ⟨⟨true,10669111591⟩,⟨true,10630292412⟩⟩, ⟨⟨false,1066492356⟩,⟨false,1071261654⟩⟩,
        ⟨⟨true,108863976⟩,⟨true,108287553⟩⟩, ⟨⟨false,11189622⟩,⟨false,11259080⟩⟩,
        ⟨⟨true,1172548⟩,⟨true,1163677⟩⟩, ⟨⟨false,122202⟩,⟨false,123918⟩⟩,
        ⟨⟨true,13416⟩,⟨true,12536⟩⟩, ⟨⟨false,1093⟩,⟨false,1880⟩⟩, ⟨⟨true,519⟩,⟨false,255⟩⟩,
        ⟨⟨true,252⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,795182516516⟩,⟨false,804999584622⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,795182516516⟩,⟨false,804999584622⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z96B1
