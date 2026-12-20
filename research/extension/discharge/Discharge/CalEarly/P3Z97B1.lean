import Discharge.CalEarly.P3Z97D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z97B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z97D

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

private def midA : Iv := ⟨⟨false,22731782680917⟩,⟨false,22733822222856⟩⟩
private def halfA : Iv := ⟨⟨false,4016550525889⟩,⟨false,4016613927642⟩⟩
private def midB : Iv := ⟨⟨false,30760194217611⟩,⟨false,30761245689457⟩⟩
private def halfB : Iv := ⟨⟨false,4010809538959⟩,⟨false,4011861010805⟩⟩
private def midDiff : Iv := ⟨⟨true,8028411536697⟩,⟨true,8027423466599⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141918644458⟩,⟨true,4141860445204⟩⟩,
    ⟨⟨false,132069310515⟩,⟨false,132070240073⟩⟩, ⟨⟨false,1181837672⟩,⟨false,1181928604⟩⟩,
    ⟨⟨true,13611246⟩,⟨true,13611111⟩⟩, ⟨⟨true,1049835⟩,⟨true,1049743⟩⟩,
    ⟨⟨false,10876⟩,⟨false,10880⟩⟩, ⟨⟨false,1368⟩,⟨false,1372⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141863148365⟩,⟨false,4141915977023⟩⟩,
    ⟨⟨false,127250498570⟩,⟨false,127286530196⟩⟩, ⟨⟨false,1371592819⟩,⟨false,1372266458⟩⟩,
    ⟨⟨true,10904344⟩,⟨true,10891415⟩⟩, ⟨⟨true,1154091⟩,⟨true,1152794⟩⟩,
    ⟨⟨false,3779⟩,⟨false,3802⟩⟩, ⟨⟨false,1652⟩,⟨false,1659⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1852924383865⟩,⟨false,1853535639887⟩⟩, [
        ⟨⟨false,1841279302777⟩,⟨false,1841897106972⟩⟩,
        ⟨⟨true,206688655223⟩,⟨true,206514694879⟩⟩,
        ⟨⟨false,23194166242⟩,⟨false,23225694287⟩⟩, ⟨⟨true,2613464805⟩,⟨true,2608543843⟩⟩,
        ⟨⟨false,293767137⟩,⟨false,294479240⟩⟩, ⟨⟨true,33225864⟩,⟨true,33127378⟩⟩,
        ⟨⟨false,3740598⟩,⟨false,3753835⟩⟩, ⟨⟨true,424675⟩,⟨true,422904⟩⟩,
        ⟨⟨false,47862⟩,⟨false,48118⟩⟩, ⟨⟨true,5477⟩,⟨true,5402⟩⟩,
        ⟨⟨false,591⟩,⟨false,644⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1852924383865⟩,⟨false,1853535639887⟩⟩,
        ⟨⟨true,207998290046⟩,⟨true,207824375232⟩⟩,
        ⟨⟨false,23341660066⟩,⟨false,23373262277⟩⟩, ⟨⟨true,2630114926⟩,⟨true,2625176490⟩⟩,
        ⟨⟨false,295645244⟩,⟨false,296360369⟩⟩, ⟨⟨true,33438667⟩,⟨true,33339726⟩⟩,
        ⟨⟨false,3764637⟩,⟨false,3777938⟩⟩, ⟨⟨true,427408⟩,⟨true,425632⟩⟩,
        ⟨⟨false,48171⟩,⟨false,48426⟩⟩, ⟨⟨true,5513⟩,⟨true,5440⟩⟩,
        ⟨⟨false,595⟩,⟨false,650⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3199745032194⟩,⟨false,3200749308525⟩⟩, [
        ⟨⟨false,3181677064222⟩,⟨false,3182692555715⟩⟩,
        ⟨⟨true,337673053436⟩,⟨true,337384131907⟩⟩,
        ⟨⟨false,35994969327⟩,⟨false,36045357912⟩⟩, ⟨⟨true,3870436470⟩,⟨true,3862904324⟩⟩,
        ⟨⟨false,416902776⟩,⟨false,417947797⟩⟩, ⟨⟨true,45375364⟩,⟨true,45236414⟩⟩,
        ⟨⟨false,4933440⟩,⟨false,4951466⟩⟩, ⟨⟨true,542947⟩,⟨true,540594⟩⟩,
        ⟨⟨false,59477⟩,⟨false,59835⟩⟩, ⟨⟨true,6661⟩,⟨true,6529⟩⟩,
        ⟨⟨false,680⟩,⟨false,783⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3199745032194⟩,⟨false,3200749308525⟩⟩,
        ⟨⟨true,339612002695⟩,⟨true,339323200569⟩⟩,
        ⟨⟨false,36204248200⟩,⟨false,36254742152⟩⟩, ⟨⟨true,3893169454⟩,⟨true,3885612906⟩⟩,
        ⟨⟨false,419379425⟩,⟨false,420428539⟩⟩, ⟨⟨true,45647376⟩,⟨true,45507825⟩⟩,
        ⟨⟨false,4963318⟩,⟨false,4981423⟩⟩, ⟨⟨true,546260⟩,⟨true,543899⟩⟩,
        ⟨⟨false,59842⟩,⟨false,60199⟩⟩, ⟨⟨true,6704⟩,⟨true,6574⟩⟩,
        ⟨⟨false,685⟩,⟨false,790⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4170572539642⟩,⟨false,4171823199049⟩⟩, [
        ⟨⟨false,4149150114595⟩,⟨false,4150415125850⟩⟩,
        ⟨⟨true,418088762160⟩,⟨true,417724197521⟩⟩,
        ⟨⟨false,42683543925⟩,⟨false,42744922107⟩⟩, ⟨⟨true,4430004450⟩,⟨true,4421153351⟩⟩,
        ⟨⟨false,463611413⟩,⟨false,464801280⟩⟩, ⟨⟨true,49308094⟩,⟨true,49154004⟩⟩,
        ⟨⟨false,5262788⟩,⟨false,5282372⟩⟩, ⟨⟨true,570866⟩,⟨true,568334⟩⟩,
        ⟨⟨false,61799⟩,⟨false,62217⟩⟩, ⟨⟨true,6887⟩,⟨true,6704⟩⟩,
        ⟨⟨false,673⟩,⟨false,824⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4170572539642⟩,⟨false,4171823199049⟩⟩,
        ⟨⟨true,420307626878⟩,⟨true,419943241368⟩⟩,
        ⟨⟨false,42916248457⟩,⟨false,42977744336⟩⟩, ⟨⟨true,4454704751⟩,⟨true,4445826736⟩⟩,
        ⟨⟨false,466253250⟩,⟨false,467447553⟩⟩, ⟨⟨true,49594068⟩,⟨true,49439334⟩⟩,
        ⟨⟨false,5293842⟩,⟨false,5313508⟩⟩, ⟨⟨true,574280⟩,⟨true,571737⟩⟩,
        ⟨⟨false,62172⟩,⟨false,62591⟩⟩, ⟨⟨true,6930⟩,⟨true,6749⟩⟩,
        ⟨⟨false,678⟩,⟨false,831⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4864564784161⟩,⟨false,4865965212045⟩⟩, [
        ⟨⟨false,4841513152860⟩,⟨false,4842929914125⟩⟩,
        ⟨⟨true,465480607906⟩,⟨true,465066352865⟩⟩,
        ⟨⟨false,45932999351⟩,⟨false,46000569382⟩⟩, ⟨⟨true,4654495683⟩,⟨true,4645020616⟩⟩,
        ⟨⟨false,479090677⟩,⟨false,480337772⟩⟩, ⟨⟨true,50387191⟩,⟨true,50228101⟩⟩,
        ⟨⟨false,5337561⟩,⟨false,5357597⟩⟩, ⟨⟨true,576148⟩,⟨true,573536⟩⟩,
        ⟨⟨false,62142⟩,⟨false,62611⟩⟩, ⟨⟨true,6936⟩,⟨true,6705⟩⟩,
        ⟨⟨false,657⟩,⟨false,856⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4864564784161⟩,⟨false,4865965212045⟩⟩,
        ⟨⟨true,467811678356⟩,⟨true,467397639432⟩⟩,
        ⟨⟨false,46173464938⟩,⟨false,46241157178⟩⟩, ⟨⟨true,4679735349⟩,⟨true,4670232540⟩⟩,
        ⟨⟨false,481770018⟩,⟨false,483021634⟩⟩, ⟨⟨true,50675792⟩,⟨true,50516047⟩⟩,
        ⟨⟨false,5368796⟩,⟨false,5388915⟩⟩, ⟨⟨true,579572⟩,⟨true,576954⟩⟩,
        ⟨⟨false,62516⟩,⟨false,62986⟩⟩, ⟨⟨true,6979⟩,⟨true,6750⟩⟩,
        ⟨⟨false,662⟩,⟨false,863⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5356544726660⟩,⟨false,5358032665374⟩⟩, [
        ⟨⟨false,5332779876588⟩,⟨false,5334285308624⟩⟩,
        ⟨⟨true,491867106455⟩,⟨true,491420193096⟩⟩,
        ⟨⟨false,47355557050⟩,⟨false,47426451365⟩⟩, ⟨⟨true,4732017739⟩,⟨true,4722274299⟩⟩,
        ⟨⟨false,483310542⟩,⟨false,484577295⟩⟩, ⟨⟨true,50620367⟩,⟨true,50459881⟩⟩,
        ⟨⟨false,5350346⟩,⟨false,5370505⟩⟩, ⟨⟨true,576887⟩,⟨true,574221⟩⟩,
        ⟨⟨false,62157⟩,⟨false,62675⟩⟩, ⟨⟨true,6968⟩,⟨true,6689⟩⟩,
        ⟨⟨false,641⟩,⟨false,888⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5356544726660⟩,⟨false,5358032665374⟩⟩,
        ⟨⟨true,494236890637⟩,⟨true,493790211862⟩⟩,
        ⟨⟨false,47598138341⟩,⟨false,47669156360⟩⟩, ⟨⟨true,4757373845⟩,⟨true,4747602438⟩⟩,
        ⟨⟨false,485996300⟩,⟨false,487267592⟩⟩, ⟨⟨true,50909326⟩,⟨true,50748182⟩⟩,
        ⟨⟨false,5381600⟩,⟨false,5401846⟩⟩, ⟨⟨true,580314⟩,⟨true,577641⟩⟩,
        ⟨⟨false,62531⟩,⟨false,63050⟩⟩, ⟨⟨true,7011⟩,⟨true,6734⟩⟩,
        ⟨⟨false,646⟩,⟨false,895⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5702420715047⟩,⟨false,5703957072754⟩⟩, [
        ⟨⟨false,5678391192621⟩,⟨false,5679945653090⟩⟩,
        ⟨⟨true,505313085589⟩,⟨true,504844635873⟩⟩,
        ⟨⟨false,47883254655⟩,⟨false,47955801484⟩⟩, ⟨⟨true,4753096704⟩,⟨true,4743254132⟩⟩,
        ⟨⟨false,484153569⟩,⟨false,485425734⟩⟩, ⟨⟨true,50654872⟩,⟨true,50494079⟩⟩,
        ⟨⟨false,5351725⟩,⟨false,5371942⟩⟩, ⟨⟨true,576971⟩,⟨true,574256⟩⟩,
        ⟨⟨false,62141⟩,⟨false,62707⟩⟩, ⟨⟨true,7000⟩,⟨true,6673⟩⟩,
        ⟨⟨false,625⟩,⟨false,920⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5702420715047⟩,⟨false,5703957072754⟩⟩,
        ⟨⟨true,507693385212⟩,⟨true,507225177149⟩⟩,
        ⟨⟨false,48126258769⟩,⟨false,48198929738⟩⟩, ⟨⟨true,4778470022⟩,⟨true,4768599425⟩⟩,
        ⟨⟨false,486840027⟩,⟨false,488116737⟩⟩, ⟨⟨true,50943861⟩,⟨true,50782409⟩⟩,
        ⟨⟨false,5382979⟩,⟨false,5403285⟩⟩, ⟨⟨true,580398⟩,⟨true,577676⟩⟩,
        ⟨⟨false,62515⟩,⟨false,63082⟩⟩, ⟨⟨true,7043⟩,⟨true,6718⟩⟩,
        ⟨⟨false,630⟩,⟨false,927⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5943563162120⟩,⟨false,5945124152844⟩⟩, [
        ⟨⟨false,5919461851327⟩,⟨false,5921041208378⟩⟩,
        ⟨⟨true,511106296805⟩,⟨true,510623555644⟩⟩,
        ⟨⟨false,48026189867⟩,⟨false,48099445043⟩⟩, ⟨⟨true,4756759262⟩,⟨true,4746889207⟩⟩,
        ⟨⟨false,484248251⟩,⟨false,485521424⟩⟩, ⟨⟨true,50657442⟩,⟨true,50496575⟩⟩,
        ⟨⟨false,5351768⟩,⟨false,5372034⟩⟩, ⟨⟨true,577003⟩,⟨true,574240⟩⟩,
        ⟨⟨false,62125⟩,⟨false,62739⟩⟩, ⟨⟨true,7032⟩,⟨true,6657⟩⟩,
        ⟨⟨false,609⟩,⟨false,952⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5943563162120⟩,⟨false,5945124152844⟩⟩,
        ⟨⟨true,513488420324⟩,⟨true,513005922459⟩⟩,
        ⟨⟨false,48269241535⟩,⟨false,48342620945⟩⟩, ⟨⟨true,4782133850⟩,⟨true,4772235764⟩⟩,
        ⟨⟨false,486934745⟩,⟨false,488212462⟩⟩, ⟨⟨true,50946433⟩,⟨true,50784906⟩⟩,
        ⟨⟨false,5383022⟩,⟨false,5403377⟩⟩, ⟨⟨true,580430⟩,⟨true,577660⟩⟩,
        ⟨⟨false,62499⟩,⟨false,63114⟩⟩, ⟨⟨true,7075⟩,⟨true,6702⟩⟩,
        ⟨⟨false,614⟩,⟨false,959⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6110290627617⟩,⟨false,6111862348970⟩⟩, [
        ⟨⟨false,6086180897765⟩,⟨false,6087771048121⟩⟩,
        ⟨⟨true,512621842683⟩,⟨true,512129533220⟩⟩,
        ⟨⟨false,48042865641⟩,⟨false,48116318848⟩⟩, ⟨⟨true,4756967244⟩,⟨true,4747093564⟩⟩,
        ⟨⟨false,484250886⟩,⟨false,485524158⟩⟩, ⟨⟨true,50657506⟩,⟨true,50496590⟩⟩,
        ⟨⟨false,5351752⟩,⟨false,5372066⟩⟩, ⟨⟨true,577035⟩,⟨true,574224⟩⟩,
        ⟨⟨false,62109⟩,⟨false,62771⟩⟩, ⟨⟨true,7064⟩,⟨true,6641⟩⟩,
        ⟨⟨false,593⟩,⟨false,984⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6110290627617⟩,⟨false,6111862348970⟩⟩,
        ⟨⟨true,515004069275⟩,⟨true,514512003132⟩⟩,
        ⟨⟨false,48285918651⟩,⟨false,48359496093⟩⟩, ⟨⟨true,4782341852⟩,⟨true,4772440137⟩⟩,
        ⟨⟨false,486937380⟩,⟨false,488215197⟩⟩, ⟨⟨true,50946497⟩,⟨true,50784921⟩⟩,
        ⟨⟨false,5383006⟩,⟨false,5403409⟩⟩, ⟨⟨true,580462⟩,⟨true,577644⟩⟩,
        ⟨⟨false,62483⟩,⟨false,63146⟩⟩, ⟨⟨true,7107⟩,⟨true,6686⟩⟩,
        ⟨⟨false,598⟩,⟨false,991⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6224608136288⟩,⟨false,6226187172545⟩⟩, [
        ⟨⟨false,6200495303759⟩,⟨false,6202092800023⟩⟩,
        ⟨⟨true,511945458822⟩,⟨true,511446661645⟩⟩,
        ⟨⟨false,48048996682⟩,⟨false,48122536195⟩⟩, ⟨⟨true,4756904576⟩,⟨true,4747029598⟩⟩,
        ⟨⟨false,484251554⟩,⟨false,485524889⟩⟩, ⟨⟨true,50657519⟩,⟨true,50496555⟩⟩,
        ⟨⟨false,5351736⟩,⟨false,5372098⟩⟩, ⟨⟨true,577052⟩,⟨true,574193⟩⟩,
        ⟨⟨false,62093⟩,⟨false,62803⟩⟩, ⟨⟨true,7081⟩,⟨true,6610⟩⟩,
        ⟨⟨false,577⟩,⟨false,1016⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6224608136288⟩,⟨false,6226187172545⟩⟩,
        ⟨⟨true,514327653611⟩,⟨true,513829100044⟩⟩,
        ⟨⟨false,48292050040⟩,⟨false,48365713790⟩⟩, ⟨⟨true,4782279180⟩,⟨true,4772376168⟩⟩,
        ⟨⟨false,486938049⟩,⟨false,488215928⟩⟩, ⟨⟨true,50946510⟩,⟨true,50784886⟩⟩,
        ⟨⟨false,5382990⟩,⟨false,5403441⟩⟩, ⟨⟨true,580479⟩,⟨true,577613⟩⟩,
        ⟨⟨false,62467⟩,⟨false,63178⟩⟩, ⟨⟨true,7124⟩,⟨true,6655⟩⟩,
        ⟨⟨false,582⟩,⟨false,1023⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6302338258627⟩,⟨false,6303925549359⟩⟩, [
        ⟨⟨false,6278207482513⟩,⟨false,6279813319008⟩⟩,
        ⟨⟨true,510314200980⟩,⟨true,509810943291⟩⟩,
        ⟨⟨false,48084704039⟩,⟨false,48158422091⟩⟩, ⟨⟨true,4756092911⟩,⟨true,4746211727⟩⟩,
        ⟨⟨false,484270613⟩,⟨false,485544171⟩⟩, ⟨⟨true,50657081⟩,⟨true,50496065⟩⟩,
        ⟨⟨false,5351726⟩,⟨false,5372136⟩⟩, ⟨⟨true,577068⟩,⟨true,574161⟩⟩,
        ⟨⟨false,62077⟩,⟨false,62835⟩⟩, ⟨⟨true,7097⟩,⟨true,6578⟩⟩,
        ⟨⟨false,561⟩,⟨false,1048⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6302338258627⟩,⟨false,6303925549359⟩⟩,
        ⟨⟨true,512695987771⟩,⟨true,512192974810⟩⟩,
        ⟨⟨false,48327766981⟩,⟨false,48401609275⟩⟩, ⟨⟨true,4781467282⟩,⟨true,4771558068⟩⟩,
        ⟨⟨false,486957112⟩,⟨false,488235215⟩⟩, ⟨⟨true,50946072⟩,⟨true,50784396⟩⟩,
        ⟨⟨false,5382980⟩,⟨false,5403479⟩⟩, ⟨⟨true,580495⟩,⟨true,577581⟩⟩,
        ⟨⟨false,62451⟩,⟨false,63210⟩⟩, ⟨⟨true,7140⟩,⟨true,6623⟩⟩,
        ⟨⟨false,566⟩,⟨false,1055⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6354752116347⟩,⟨false,6356347201663⟩⟩, [
        ⟨⟨false,6330586537290⟩,⟨false,6332200267836⟩⟩,
        ⟨⟨true,508421658991⟩,⟨true,507915299493⟩⟩,
        ⟨⟨false,48154079463⟩,⟨false,48228010778⟩⟩, ⟨⟨true,4753513836⟩,⟨true,4743621020⟩⟩,
        ⟨⟨false,484367767⟩,⟨false,485641950⟩⟩, ⟨⟨true,50653396⟩,⟨true,50492305⟩⟩,
        ⟨⟨false,5351846⟩,⟨false,5372305⟩⟩, ⟨⟨true,577084⟩,⟨true,574129⟩⟩,
        ⟨⟨false,62061⟩,⟨false,62867⟩⟩, ⟨⟨true,7113⟩,⟨true,6546⟩⟩,
        ⟨⟨false,545⟩,⟨false,1080⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6354752116347⟩,⟨false,6356347201663⟩⟩,
        ⟨⟨true,510802151969⟩,⟨true,510296039011⟩⟩,
        ⟨⟨false,48397191165⟩,⟨false,48471246707⟩⟩, ⟨⟨true,4778886348⟩,⟨true,4768965497⟩⟩,
        ⟨⟨false,487054338⟩,⟨false,488333067⟩⟩, ⟨⟨true,50942384⟩,⟨true,50780633⟩⟩,
        ⟨⟨false,5383100⟩,⟨false,5403648⟩⟩, ⟨⟨true,580511⟩,⟨true,577549⟩⟩,
        ⟨⟨false,62435⟩,⟨false,63242⟩⟩, ⟨⟨true,7156⟩,⟨true,6591⟩⟩,
        ⟨⟨false,550⟩,⟨false,1087⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6389801716919⟩,⟨false,6391403515725⟩⟩, [
        ⟨⟨false,6365589546681⟩,⟨false,6367210082507⟩⟩,
        ⟨⟨true,506624670375⟩,⟨true,506116132535⟩⟩,
        ⟨⟨false,48247001268⟩,⟨false,48321142894⟩⟩, ⟨⟨true,4748674201⟩,⟨true,4738765628⟩⟩,
        ⟨⟨false,484621586⟩,⟨false,485896889⟩⟩, ⟨⟨true,50640014⟩,⟨true,50478805⟩⟩,
        ⟨⟨false,5352534⟩,⟨false,5373048⟩⟩, ⟨⟨true,577069⟩,⟨true,574066⟩⟩,
        ⟨⟨false,62045⟩,⟨false,62899⟩⟩, ⟨⟨true,7129⟩,⟨true,6514⟩⟩,
        ⟨⟨false,529⟩,⟨false,1112⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6389801716919⟩,⟨false,6391403515725⟩⟩,
        ⟨⟨true,509002736857⟩,⟨true,508494447680⟩⟩,
        ⟨⟨false,48490240248⟩,⟨false,48564506107⟩⟩, ⟨⟨true,4774039993⟩,⟨true,4764103373⟩⟩,
        ⟨⟨false,487308515⟩,⟨false,488588365⟩⟩, ⟨⟨true,50928983⟩,⟨true,50767114⟩⟩,
        ⟨⟨false,5383790⟩,⟨false,5404391⟩⟩, ⟨⟨true,580496⟩,⟨true,577486⟩⟩,
        ⟨⟨false,62419⟩,⟨false,63274⟩⟩, ⟨⟨true,7172⟩,⟨true,6559⟩⟩,
        ⟨⟨false,534⟩,⟨false,1119⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6413045145664⟩,⟨false,6414652399349⟩⟩, [
        ⟨⟨false,6388781161260⟩,⟨false,6390407227151⟩⟩,
        ⟨⟨true,505079883990⟩,⟨true,504569804849⟩⟩,
        ⟨⟨false,48350342722⟩,⟨false,48424672934⟩⟩, ⟨⟨true,4741730915⟩,⟨true,4731804163⟩⟩,
        ⟨⟨false,485090080⟩,⟨false,486367004⟩⟩, ⟨⟨true,50608289⟩,⟨true,50446901⟩⟩,
        ⟨⟨false,5354672⟩,⟨false,5375243⟩⟩, ⟨⟨true,576946⟩,⟨true,573895⟩⟩,
        ⟨⟨false,62031⟩,⟨false,62933⟩⟩, ⟨⟨true,7145⟩,⟨true,6482⟩⟩,
        ⟨⟨false,513⟩,⟨false,1144⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6413045145664⟩,⟨false,6414652399349⟩⟩,
        ⟨⟨true,507454469281⟩,⟨true,506944640855⟩⟩,
        ⟨⟨false,48593816606⟩,⟨false,48668271089⟩⟩, ⟨⟨true,4767080786⟩,⟨true,4757125977⟩⟩,
        ⟨⟨false,487778092⟩,⟨false,489059567⟩⟩, ⟨⟨true,50897187⟩,⟨true,50735134⟩⟩,
        ⟨⟨false,5385932⟩,⟨false,5406588⟩⟩, ⟨⟨true,580373⟩,⟨true,577314⟩⟩,
        ⟨⟨false,62405⟩,⟨false,63308⟩⟩, ⟨⟨true,7188⟩,⟨true,6527⟩⟩,
        ⟨⟨false,518⟩,⟨false,1151⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6428331273425⟩,⟨false,6429942778784⟩⟩, [
        ⟨⟨false,6404015836122⟩,⟨false,6405646210441⟩⟩,
        ⟨⟨true,503831474303⟩,⟨true,503320288626⟩⟩,
        ⟨⟨false,48452936627⟩,⟨false,48527426790⟩⟩, ⟨⟨true,4733275329⟩,⟨true,4723329824⟩⟩,
        ⟨⟨false,485788975⟩,⟨false,487067920⟩⟩, ⟨⟨true,50550377⟩,⟨true,50388741⟩⟩,
        ⟨⟨false,5359464⟩,⟨false,5380102⟩⟩, ⟨⟨true,576569⟩,⟨true,573469⟩⟩,
        ⟨⟨false,62041⟩,⟨false,62991⟩⟩, ⟨⟨true,7161⟩,⟨true,6450⟩⟩,
        ⟨⟨false,497⟩,⟨false,1176⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6428331273425⟩,⟨false,6429942778784⟩⟩,
        ⟨⟨true,506201818896⟩,⟨true,505690885847⟩⟩,
        ⟨⟨false,48696761026⟩,⟨false,48771375542⟩⟩, ⟨⟨true,4758596143⟩,⟨true,4748622557⟩⟩,
        ⟨⟨false,488479403⟩,⟨false,489762902⟩⟩, ⟨⟨true,50839072⟩,⟨true,50676772⟩⟩,
        ⟨⟨false,5390743⟩,⟨false,5411466⟩⟩, ⟨⟨true,579995⟩,⟨true,576885⟩⟩,
        ⟨⟨false,62415⟩,⟨false,63366⟩⟩, ⟨⟨true,7204⟩,⟨true,6495⟩⟩,
        ⟨⟨false,502⟩,⟨false,1183⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6438300809462⟩,⟨false,6439915524083⟩⟩, [
        ⟨⟨false,6413938099415⟩,⟨false,6415571723113⟩⟩,
        ⟨⟨true,502865603640⟩,⟨true,502353610736⟩⟩,
        ⟨⟨false,48547150492⟩,⟨false,48621771417⟩⟩, ⟨⟨true,4724066473⟩,⟨true,4714102984⟩⟩,
        ⟨⟨false,486690946⟩,⟨false,487972163⟩⟩, ⟨⟨true,50461871⟩,⟨true,50299922⟩⟩,
        ⟨⟨false,5368147⟩,⟨false,5388863⟩⟩, ⟨⟨true,575736⟩,⟨true,572585⟩⟩,
        ⟨⟨false,62102⟩,⟨false,63100⟩⟩, ⟨⟨true,7177⟩,⟨true,6418⟩⟩,
        ⟨⟨false,481⟩,⟨false,1208⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6438300809462⟩,⟨false,6439915524083⟩⟩,
        ⟨⟨true,505231327493⟩,⟨true,504719588648⟩⟩,
        ⟨⟨false,48791427471⟩,⟨false,48866172881⟩⟩, ⟨⟨true,4749342870⟩,⟨true,4739351257⟩⟩,
        ⟨⟨false,489385743⟩,⟨false,490671517⟩⟩, ⟨⟨true,50750135⟩,⟨true,50587521⟩⟩,
        ⟨⟨false,5399468⟩,⟨false,5420272⟩⟩, ⟨⟨true,579158⟩,⟨true,575995⟩⟩,
        ⟨⟨false,62476⟩,⟨false,63475⟩⟩, ⟨⟨true,7220⟩,⟨true,6463⟩⟩,
        ⟨⟨false,486⟩,⟨false,1215⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6444748921577⟩,⟨false,6446365996121⟩⟩, [
        ⟨⟨false,6420345212993⟩,⟨false,6421981223265⟩⟩,
        ⟨⟨true,502142849632⟩,⟨true,501630270219⟩⟩,
        ⟨⟨false,48628806290⟩,⟨false,48703531210⟩⟩, ⟨⟨true,4714826922⟩,⟨true,4704847093⟩⟩,
        ⟨⟨false,487738038⟩,⟨false,489021646⟩⟩, ⟨⟨true,50343039⟩,⟨true,50180726⟩⟩,
        ⟨⟨false,5381633⟩,⟨false,5402441⟩⟩, ⟨⟨true,574220⟩,⟨true,571017⟩⟩,
        ⟨⟨false,62252⟩,⟨false,63301⟩⟩, ⟨⟨true,7181⟩,⟨true,6374⟩⟩,
        ⟨⟨false,465⟩,⟨false,1240⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6444748921577⟩,⟨false,6446365996121⟩⟩,
        ⟨⟨true,504503934281⟩,⟨true,503991609799⟩⟩,
        ⟨⟨false,48873609023⟩,⟨false,48948458598⟩⟩, ⟨⟨true,4740043641⟩,⟨true,4730035645⟩⟩,
        ⟨⟨false,490439618⟩,⟨false,491727792⟩⟩, ⟨⟨true,50630534⟩,⟨true,50467549⟩⟩,
        ⟨⟨false,5413043⟩,⟨false,5433939⟩⟩, ⟨⟨true,577635⟩,⟨true,574417⟩⟩,
        ⟨⟨false,62630⟩,⟨false,63677⟩⟩, ⟨⟨true,7224⟩,⟨true,6419⟩⟩,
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
    ⟨true, ⟨⟨false,5034634623188⟩,⟨false,5040696903780⟩⟩, [
        ⟨⟨false,5005270516127⟩,⟨false,5011337959601⟩⟩,
        ⟨⟨true,541687076969⟩,⟨true,540612371039⟩⟩,
        ⟨⟨false,58469610944⟩,⟨false,58631822323⟩⟩, ⟨⟨true,6354811731⟩,⟨true,6332197111⟩⟩,
        ⟨⟨false,686676186⟩,⟨false,689683366⟩⟩, ⟨⟨true,74949242⟩,⟨true,74561624⟩⟩,
        ⟨⟨false,8106542⟩,⟨false,8155445⟩⟩, ⟨⟨true,888564⟩,⟨true,882463⟩⟩,
        ⟨⟨false,96167⟩,⟨false,96949⟩⟩, ⟨⟨true,10607⟩,⟨true,10474⟩⟩,
        ⟨⟨false,1122⟩,⟨false,1187⟩⟩, ⟨⟨true,152⟩,⟨true,100⟩⟩], [
        ⟨⟨false,5034634623188⟩,⟨false,5040696903780⟩⟩,
        ⟨⟨true,544869172795⟩,⟨true,543792496625⟩⟩,
        ⟨⟨false,58814472758⟩,⟨false,58977175737⟩⟩, ⟨⟨true,6392342244⟩,⟨true,6369643664⟩⟩,
        ⟨⟨false,690747514⟩,⟨false,693767198⟩⟩, ⟨⟨true,75394188⟩,⟨true,75004832⟩⟩,
        ⟨⟨false,8154853⟩,⟨false,8203982⟩⟩, ⟨⟨true,893866⟩,⟨true,887736⟩⟩,
        ⟨⟨false,96742⟩,⟨false,97530⟩⟩, ⟨⟨true,10672⟩,⟨true,10539⟩⟩,
        ⟨⟨false,1127⟩,⟨false,1190⟩⟩, ⟨⟨true,152⟩,⟨true,102⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8239346074744⟩,⟨false,8248790341700⟩⟩, [
        ⟨⟨false,8195774355875⟩,⟨false,8205229927861⟩⟩,
        ⟨⟨true,842509313265⟩,⟨true,840862093747⟩⟩,
        ⟨⟨false,86776105504⟩,⟨false,87016596255⟩⟩, ⟨⟨true,9037914024⟩,⟨true,9005573656⟩⟩,
        ⟨⟨false,939602305⟩,⟨false,943753925⟩⟩, ⟨⟨true,99049665⟩,⟨true,98531958⟩⟩,
        ⟨⟨false,10382086⟩,⟨false,10445454⟩⟩, ⟨⟨true,1106533⟩,⟨true,1098828⟩⟩,
        ⟨⟨false,116761⟩,⟨false,117743⟩⟩, ⟨⟨true,12617⟩,⟨true,12416⟩⟩,
        ⟨⟨false,1284⟩,⟨false,1401⟩⟩, ⟨⟨true,196⟩,⟨true,93⟩⟩], [
        ⟨⟨false,8239346074744⟩,⟨false,8248790341700⟩⟩,
        ⟨⟨true,847033830200⟩,⟨true,845384051711⟩⟩,
        ⟨⟨false,87247917999⟩,⟨false,87489068361⟩⟩, ⟨⟨true,9087502750⟩,⟨true,9055051684⟩⟩,
        ⟨⟨false,944815820⟩,⟨false,948983522⟩⟩, ⟨⟨true,99603660⟩,⟨true,99083777⟩⟩,
        ⟨⟨false,10440741⟩,⟨false,10504385⟩⟩, ⟨⟨true,1112830⟩,⟨true,1105089⟩⟩,
        ⟨⟨false,117430⟩,⟨false,118421⟩⟩, ⟨⟨true,12690⟩,⟨true,12491⟩⟩,
        ⟨⟨false,1289⟩,⟨false,1406⟩⟩, ⟨⟨true,196⟩,⟨true,95⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10262363277614⟩,⟨false,10273641583637⟩⟩, [
        ⟨⟨false,10212280121274⟩,⟨false,10223574481418⟩⟩,
        ⟨⟨true,1004382768093⟩,⟨true,1002436260505⟩⟩,
        ⟨⟨false,99754833574⟩,⟨false,100031811221⟩⟩,
        ⟨⟨true,10086986257⟩,⟨true,10050685967⟩⟩, ⟨⟨false,1023963833⟩,⟨false,1028519207⟩⟩,
        ⟨⟨true,105915096⟩,⟨true,105357755⟩⟩, ⟨⟨false,10935632⟩,⟨false,11002818⟩⟩,
        ⟨⟨true,1151900⟩,⟨true,1143805⟩⟩, ⟨⟨false,120402⟩,⟨false,121463⟩⟩,
        ⟨⟨true,12945⟩,⟨true,12690⟩⟩, ⟨⟨false,1284⟩,⟨false,1450⟩⟩, ⟨⟨true,228⟩,⟨true,77⟩⟩], [
        ⟨⟨false,10262363277614⟩,⟨false,10273641583637⟩⟩,
        ⟨⟨true,1009431751933⟩,⟨true,1007482555530⟩⟩,
        ⟨⟨false,100268970880⟩,⟨false,100546660748⟩⟩,
        ⟨⟨true,10140007293⟩,⟨true,10103588581⟩⟩, ⟨⟨false,1029455084⟩,⟨false,1034027446⟩⟩,
        ⟨⟨true,106491760⟩,⟨true,105932149⟩⟩, ⟨⟨false,10996125⟩,⟨false,11063600⟩⟩,
        ⟨⟨true,1158346⟩,⟨true,1150216⟩⟩, ⟨⟨false,121087⟩,⟨false,122153⟩⟩,
        ⟨⟨true,13019⟩,⟨true,12766⟩⟩, ⟨⟨false,1289⟩,⟨false,1455⟩⟩, ⟨⟨true,228⟩,⟨true,79⟩⟩,
        ⟨⟨true,45⟩,⟨false,104⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11528847803731⟩,⟨false,11541086006972⟩⟩, [
        ⟨⟨false,11475987951362⟩,⟨false,11488245257824⟩⟩,
        ⟨⟨true,1088022632560⟩,⟨true,1085922131879⟩⟩,
        ⟨⟨false,105290832951⟩,⟨false,105584160166⟩⟩,
        ⟨⟨true,10456928076⟩,⟨true,10419121355⟩⟩, ⟨⟨false,1048571385⟩,⟨false,1053256002⟩⟩,
        ⟨⟨true,107574932⟩,⟨true,107006936⟩⟩, ⟨⟨false,11046514⟩,⟨false,11114582⟩⟩,
        ⟨⟨true,1159469⟩,⟨true,1151266⟩⟩, ⟨⟨false,120885⟩,⟨false,121998⟩⟩,
        ⟨⟨true,13004⟩,⟨true,12699⟩⟩, ⟨⟨false,1268⟩,⟨false,1482⟩⟩, ⟨⟨true,260⟩,⟨true,61⟩⟩], [
        ⟨⟨false,11528847803731⟩,⟨false,11541086006972⟩⟩,
        ⟨⟨true,1093256420908⟩,⟨true,1091153224307⟩⟩,
        ⟨⟨false,105817312823⟩,⟨false,106111367084⟩⟩,
        ⟨⟨true,10510778291⟩,⟨true,10472851174⟩⟩, ⟨⟨false,1054118261⟩,⟨false,1058820063⟩⟩,
        ⟨⟨true,108155370⟩,⟨true,107585080⟩⟩, ⟨⟨false,11107260⟩,⟨false,11175616⟩⟩,
        ⟨⟨true,1165931⟩,⟨true,1157695⟩⟩, ⟨⟨false,121570⟩,⟨false,122691⟩⟩,
        ⟨⟨true,13078⟩,⟨true,12775⟩⟩, ⟨⟨false,1273⟩,⟨false,1487⟩⟩, ⟨⟨true,260⟩,⟨true,63⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12315150686106⟩,⟨false,12327868004555⟩⟩, [
        ⟨⟨false,12261222559714⟩,⟨false,12273960672389⟩⟩,
        ⟨⟨true,1128872391288⟩,⟨true,1126693788148⟩⟩,
        ⟨⟨false,107420736891⟩,⟨false,107721005224⟩⟩,
        ⟨⟨true,10569371316⟩,⟨true,10531044956⟩⟩, ⟨⟨false,1054486260⟩,⟨false,1059206792⟩⟩,
        ⟨⟨true,107891604⟩,⟨true,107321206⟩⟩, ⟨⟨false,11063283⟩,⟨false,11131536⟩⟩,
        ⟨⟨true,1160400⟩,⟨true,1152143⟩⟩, ⟨⟨false,120909⟩,⟨false,122070⟩⟩,
        ⟨⟨true,13036⟩,⟨true,12683⟩⟩, ⟨⟨false,1252⟩,⟨false,1514⟩⟩, ⟨⟨true,292⟩,⟨true,45⟩⟩], [
        ⟨⟨false,12315150686106⟩,⟨false,12327868004555⟩⟩,
        ⟨⟨true,1134162305283⟩,⟨true,1131981017021⟩⟩,
        ⟨⟨false,107950183441⟩,⟨false,108251182494⟩⟩,
        ⟨⟨true,10623379592⟩,⟨true,10584932407⟩⟩, ⟨⟨false,1060041553⟩,⟨false,1064779313⟩⟩,
        ⟨⟨true,108472498⟩,⟨true,107899804⟩⟩, ⟨⟨false,11124053⟩,⟨false,11192597⟩⟩,
        ⟨⟨true,1166863⟩,⟨true,1158573⟩⟩, ⟨⟨false,121594⟩,⟨false,122763⟩⟩,
        ⟨⟨true,13110⟩,⟨true,12759⟩⟩, ⟨⟨false,1257⟩,⟨false,1519⟩⟩, ⟨⟨true,292⟩,⟨true,47⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12799289067587⟩,⟨false,12812229475967⟩⟩, [
        ⟨⟨false,12745011862486⟩,⟨false,12757973869682⟩⟩,
        ⟨⟨true,1147151578522⟩,⟨true,1144933674521⟩⟩,
        ⟨⟨false,108116466373⟩,⟨false,108419457429⟩⟩,
        ⟨⟨true,10596356860⟩,⟨true,10557876465⟩⟩, ⟨⟨false,1055531760⟩,⟨false,1060260305⟩⟩,
        ⟨⟨true,107933144⟩,⟨true,107362319⟩⟩, ⟨⟨false,11064894⟩,⟨false,11133211⟩⟩,
        ⟨⟨true,1160488⟩,⟨true,1152183⟩⟩, ⟨⟨false,120893⟩,⟨false,122102⟩⟩,
        ⟨⟨true,13068⟩,⟨true,12667⟩⟩, ⟨⟨false,1236⟩,⟨false,1546⟩⟩, ⟨⟨true,324⟩,⟨true,29⟩⟩], [
        ⟨⟨false,12799289067587⟩,⟨false,12812229475967⟩⟩,
        ⟨⟨true,1152454948871⟩,⟨true,1150234365815⟩⟩,
        ⟨⟨false,108646437494⟩,⟨false,108950160037⟩⟩,
        ⟨⟨true,10650385840⟩,⟨true,10611784553⟩⟩, ⟨⟨false,1061087872⟩,⟨false,1065833651⟩⟩,
        ⟨⟨true,108514070⟩,⟨true,107940953⟩⟩, ⟨⟨false,11125664⟩,⟨false,11194272⟩⟩,
        ⟨⟨true,1166951⟩,⟨true,1158613⟩⟩, ⟨⟨false,121578⟩,⟨false,122795⟩⟩,
        ⟨⟨true,13142⟩,⟨true,12743⟩⟩, ⟨⟨false,1241⟩,⟨false,1551⟩⟩, ⟨⟨true,324⟩,⟨true,31⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13094912480080⟩,⟨false,13107945222443⟩⟩, [
        ⟨⟨false,13040551465603⟩,⟨false,13053606111659⟩⟩,
        ⟨⟨true,1154087723475⟩,⟨true,1151849958682⟩⟩,
        ⟨⟨false,108283291066⟩,⟨false,108587207969⟩⟩,
        ⟨⟨true,10600524372⟩,⟨true,10562009437⟩⟩, ⟨⟨false,1055636524⟩,⟨false,1060366286⟩⟩,
        ⟨⟨true,107935911⟩,⟨true,107365009⟩⟩, ⟨⟨false,11064940⟩,⟨false,11133306⟩⟩,
        ⟨⟨true,1160520⟩,⟨true,1152167⟩⟩, ⟨⟨false,120877⟩,⟨false,122134⟩⟩,
        ⟨⟨true,13100⟩,⟨true,12651⟩⟩, ⟨⟨false,1220⟩,⟨false,1578⟩⟩, ⟨⟨true,356⟩,⟨true,13⟩⟩], [
        ⟨⟨false,13094912480080⟩,⟨false,13107945222443⟩⟩,
        ⟨⟨true,1159393168548⟩,⟨true,1157152726152⟩⟩,
        ⟨⟨false,108813314823⟩,⟨false,109117963337⟩⟩,
        ⟨⟨true,10654554721⟩,⟨true,10615918888⟩⟩, ⟨⟨false,1061192673⟩,⟨false,1065939666⟩⟩,
        ⟨⟨true,108516838⟩,⟨true,107943643⟩⟩, ⟨⟨false,11125710⟩,⟨false,11194367⟩⟩,
        ⟨⟨true,1166983⟩,⟨true,1158597⟩⟩, ⟨⟨false,121562⟩,⟨false,122827⟩⟩,
        ⟨⟨true,13174⟩,⟨true,12727⟩⟩, ⟨⟨false,1225⟩,⟨false,1583⟩⟩, ⟨⟨true,356⟩,⟨true,15⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13273930934158⟩,⟨false,13286993025249⟩⟩, [
        ⟨⟨false,13219561026735⟩,⟨false,13232645084313⟩⟩,
        ⟨⟨true,1155713298598⟩,⟨true,1153465260354⟩⟩,
        ⟨⟨false,108300907886⟩,⟨false,108605036059⟩⟩,
        ⟨⟨true,10600739753⟩,⟨true,10562221005⟩⟩, ⟨⟨false,1055639192⟩,⟨false,1060369055⟩⟩,
        ⟨⟨true,107935974⟩,⟨true,107365024⟩⟩, ⟨⟨false,11064924⟩,⟨false,11133338⟩⟩,
        ⟨⟨true,1160552⟩,⟨true,1152151⟩⟩, ⟨⟨false,120861⟩,⟨false,122166⟩⟩,
        ⟨⟨true,13132⟩,⟨true,12635⟩⟩, ⟨⟨false,1204⟩,⟨false,1610⟩⟩, ⟨⟨true,388⟩,⟨false,3⟩⟩], [
        ⟨⟨false,13273930934158⟩,⟨false,13286993025249⟩⟩,
        ⟨⟨true,1161018850407⟩,⟨true,1158768134563⟩⟩,
        ⟨⟨false,108830932996⟩,⟨false,109135792791⟩⟩,
        ⟨⟨true,10654770122⟩,⟨true,10616130475⟩⟩, ⟨⟨false,1061195341⟩,⟨false,1065942436⟩⟩,
        ⟨⟨true,108516901⟩,⟨true,107943658⟩⟩, ⟨⟨false,11125694⟩,⟨false,11194399⟩⟩,
        ⟨⟨true,1167015⟩,⟨true,1158581⟩⟩, ⟨⟨false,121546⟩,⟨false,122859⟩⟩,
        ⟨⟨true,13206⟩,⟨true,12711⟩⟩, ⟨⟨false,1209⟩,⟨false,1615⟩⟩, ⟨⟨true,388⟩,⟨false,1⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13381432862705⟩,⟨false,13394511577750⟩⟩, [
        ⟨⟨false,13327060443488⟩,⟨false,13340161151075⟩⟩,
        ⟨⟨true,1155134936434⟩,⟨true,1152880920331⟩⟩,
        ⟨⟨false,108305869273⟩,⟨false,108610069539⟩⟩,
        ⟨⟨true,10600691800⟩,⟨true,10562172026⟩⟩, ⟨⟨false,1055639672⟩,⟨false,1060369591⟩⟩,
        ⟨⟨true,107935989⟩,⟨true,107364991⟩⟩, ⟨⟨false,11064908⟩,⟨false,11133370⟩⟩,
        ⟨⟨true,1160569⟩,⟨true,1152120⟩⟩, ⟨⟨false,120845⟩,⟨false,122198⟩⟩,
        ⟨⟨true,13149⟩,⟨true,12604⟩⟩, ⟨⟨false,1188⟩,⟨false,1642⟩⟩, ⟨⟨true,405⟩,⟨false,34⟩⟩], [
        ⟨⟨false,13381432862705⟩,⟨false,13394511577750⟩⟩,
        ⟨⟨true,1160440463901⟩,⟨true,1158183770417⟩⟩,
        ⟨⟨false,108835894634⟩,⟨false,109140826525⟩⟩,
        ⟨⟨true,10654722167⟩,⟨true,10616081492⟩⟩, ⟨⟨false,1061195821⟩,⟨false,1065942972⟩⟩,
        ⟨⟨true,108516916⟩,⟨true,107943625⟩⟩, ⟨⟨false,11125678⟩,⟨false,11194431⟩⟩,
        ⟨⟨true,1167032⟩,⟨true,1158550⟩⟩, ⟨⟨false,121530⟩,⟨false,122891⟩⟩,
        ⟨⟨true,13223⟩,⟨true,12680⟩⟩, ⟨⟨false,1193⟩,⟨false,1647⟩⟩, ⟨⟨true,405⟩,⟨false,32⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13445448785948⟩,⟨false,13458547527943⟩⟩, [
        ⟨⟨false,13391063042043⟩,⟨false,13404183844525⟩⟩,
        ⟨⟨true,1153860243781⟩,⟨true,1151602216066⟩⟩,
        ⟨⟨false,108332372886⟩,⟨false,108636722375⟩⟩,
        ⟨⟨true,10600118776⟩,⟨true,10561594195⟩⟩, ⟨⟨false,1055652477⟩,⟨false,1060382575⟩⟩,
        ⟨⟨true,107935717⟩,⟨true,107364667⟩⟩, ⟨⟨false,11064894⟩,⟨false,11133404⟩⟩,
        ⟨⟨true,1160585⟩,⟨true,1152088⟩⟩, ⟨⟨false,120829⟩,⟨false,122230⟩⟩,
        ⟨⟨true,13165⟩,⟨true,12572⟩⟩, ⟨⟨false,1172⟩,⟨false,1674⟩⟩, ⟨⟨true,421⟩,⟨false,66⟩⟩], [
        ⟨⟨false,13445448785948⟩,⟨false,13458547527943⟩⟩,
        ⟨⟨true,1159165483115⟩,⟨true,1156904778788⟩⟩,
        ⟨⟨false,108862404698⟩,⟨false,109167485806⟩⟩,
        ⟨⟨true,10654148998⟩,⟨true,10615503514⟩⟩, ⟨⟨false,1061208630⟩,⟨false,1065955959⟩⟩,
        ⟨⟨true,108516644⟩,⟨true,107943301⟩⟩, ⟨⟨false,11125664⟩,⟨false,11194465⟩⟩,
        ⟨⟨true,1167048⟩,⟨true,1158518⟩⟩, ⟨⟨false,121514⟩,⟨false,122923⟩⟩,
        ⟨⟨true,13239⟩,⟨true,12648⟩⟩, ⟨⟨false,1177⟩,⟨false,1679⟩⟩, ⟨⟨true,421⟩,⟨false,64⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13483253720110⟩,⟨false,13496370437523⟩⟩, [
        ⟨⟨false,13428845034271⟩,⟨false,13441983882066⟩⟩,
        ⟨⟨true,1152555635336⟩,⟨true,1150294798626⟩⟩,
        ⟨⟨false,108378084071⟩,⟨false,108682609806⟩⟩,
        ⟨⟨true,10598493961⟩,⟨true,10559960497⟩⟩, ⟨⟨false,1055711013⟩,⟨false,1060441568⟩⟩,
        ⟨⟨true,107933602⟩,⟨true,107362487⟩⟩, ⟨⟨false,11064950⟩,⟨false,11133508⟩⟩,
        ⟨⟨true,1160601⟩,⟨true,1152056⟩⟩, ⟨⟨false,120813⟩,⟨false,122262⟩⟩,
        ⟨⟨true,13181⟩,⟨true,12540⟩⟩, ⟨⟨false,1156⟩,⟨false,1706⟩⟩, ⟨⟨true,437⟩,⟨false,98⟩⟩], [
        ⟨⟨false,13483253720110⟩,⟨false,13496370437523⟩⟩,
        ⟨⟨true,1157860059257⟩,⟨true,1155596546973⟩⟩,
        ⟨⟨false,108908145271⟩,⟨false,109213402633⟩⟩,
        ⟨⟨true,10652523110⟩,⟨true,10613868741⟩⟩, ⟨⟨false,1061267204⟩,⟨false,1066014990⟩⟩,
        ⟨⟨true,108514529⟩,⟨true,107941117⟩⟩, ⟨⟨false,11125720⟩,⟨false,11194570⟩⟩,
        ⟨⟨true,1167064⟩,⟨true,1158486⟩⟩, ⟨⟨false,121498⟩,⟨false,122955⟩⟩,
        ⟨⟨true,13255⟩,⟨true,12616⟩⟩, ⟨⟨false,1161⟩,⟨false,1711⟩⟩, ⟨⟨true,437⟩,⟨false,96⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13505394742570⟩,⟨false,13518525686603⟩⟩, [
        ⟨⟨false,13450958987581⟩,⟨false,13464112117020⟩⟩,
        ⟨⟨true,1151467175738⟩,⟨true,1149204329809⟩⟩,
        ⟨⟨false,108432048090⟩,⟨false,108736744413⟩⟩,
        ⟨⟨true,10595798948⟩,⟨true,10557253564⟩⟩, ⟨⟨false,1055846554⟩,⟨false,1060577914⟩⟩,
        ⟨⟨true,107926760⟩,⟨true,107355550⟩⟩, ⟨⟨false,11065278⟩,⟨false,11133885⟩⟩,
        ⟨⟨true,1160608⟩,⟨true,1152014⟩⟩, ⟨⟨false,120797⟩,⟨false,122294⟩⟩,
        ⟨⟨true,13197⟩,⟨true,12508⟩⟩, ⟨⟨false,1140⟩,⟨false,1738⟩⟩, ⟨⟨true,453⟩,⟨false,130⟩⟩], [
        ⟨⟨false,13505394742570⟩,⟨false,13518525686603⟩⟩,
        ⟨⟨true,1156770247861⟩,⟨true,1154504727267⟩⟩,
        ⟨⟨false,108962177285⟩,⟨false,109267605276⟩⟩,
        ⟨⟨true,10649824653⟩,⟨true,10611158359⟩⟩, ⟨⟨false,1061402920⟩,⟨false,1066151513⟩⟩,
        ⟨⟨true,108507678⟩,⟨true,107934169⟩⟩, ⟨⟨false,11126048⟩,⟨false,11194947⟩⟩,
        ⟨⟨true,1167071⟩,⟨true,1158444⟩⟩, ⟨⟨false,121482⟩,⟨false,122987⟩⟩,
        ⟨⟨true,13271⟩,⟨true,12584⟩⟩, ⟨⟨false,1145⟩,⟨false,1743⟩⟩, ⟨⟨true,453⟩,⟨false,128⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13518254582752⟩,⟨false,13531395995322⟩⟩, [
        ⟨⟨false,13463792358708⟩,⟨false,13476955993337⟩⟩,
        ⟨⟨true,1150646011794⟩,⟨true,1148381702053⟩⟩,
        ⟨⟨false,108484819101⟩,⟨false,108789665644⟩⟩,
        ⟨⟨true,10592392836⟩,⟨true,10553834140⟩⟩, ⟨⟨false,1056067346⟩,⟨false,1060799828⟩⟩,
        ⟨⟨true,107912408⟩,⟨true,107341065⟩⟩, ⟨⟨false,11066193⟩,⟨false,11134857⟩⟩,
        ⟨⟨true,1160571⟩,⟨true,1151928⟩⟩, ⟨⟨false,120781⟩,⟨false,122326⟩⟩,
        ⟨⟨true,13213⟩,⟨true,12476⟩⟩, ⟨⟨false,1124⟩,⟨false,1770⟩⟩, ⟨⟨true,469⟩,⟨false,162⟩⟩], [
        ⟨⟨false,13518254582752⟩,⟨false,13531395995322⟩⟩,
        ⟨⟨true,1155947375427⟩,⟨true,1153680391634⟩⟩,
        ⟨⟨false,109015059047⟩,⟨false,109320637343⟩⟩,
        ⟨⟨true,10646411329⟩,⟨true,10607731713⟩⟩, ⟨⟨false,1061624185⟩,⟨false,1066373901⟩⟩,
        ⟨⟨true,108493295⟩,⟨true,107919654⟩⟩, ⟨⟨false,11126965⟩,⟨false,11195920⟩⟩,
        ⟨⟨true,1167034⟩,⟨true,1158358⟩⟩, ⟨⟨false,121466⟩,⟨false,123019⟩⟩,
        ⟨⟨true,13287⟩,⟨true,12552⟩⟩, ⟨⟨false,1129⟩,⟨false,1775⟩⟩, ⟨⟨true,469⟩,⟨false,160⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13525661921084⟩,⟨false,13538810666842⟩⟩, [
        ⟨⟨false,13471176610646⟩,⟨false,13484347599308⟩⟩,
        ⟨⟨true,1150063928194⟩,⟨true,1147798554890⟩⟩,
        ⟨⟨false,108530835957⟩,⟨false,108835807208⟩⟩,
        ⟨⟨true,10588744414⟩,⟨true,10550172450⟩⟩, ⟨⟨false,1056357442⟩,⟨false,1061091270⟩⟩,
        ⟨⟨true,107889294⟩,⟨true,107317779⟩⟩, ⟨⟨false,11068021⟩,⟨false,11136742⟩⟩,
        ⟨⟨true,1160447⟩,⟨true,1151754⟩⟩, ⟨⟨false,120767⟩,⟨false,122360⟩⟩,
        ⟨⟨true,13229⟩,⟨true,12444⟩⟩, ⟨⟨false,1108⟩,⟨false,1802⟩⟩, ⟨⟨true,485⟩,⟨false,194⟩⟩], [
        ⟨⟨false,13525661921084⟩,⟨false,13538810666842⟩⟩,
        ⟨⟨true,1155363461369⟩,⟨true,1153095414070⟩⟩,
        ⟨⟨false,109061221451⟩,⟨false,109366924591⟩⟩,
        ⟨⟨true,10642751300⟩,⟨true,10604058393⟩⟩, ⟨⟨false,1061915209⟩,⟨false,1066666273⟩⟩,
        ⟨⟨true,108470110⟩,⟨true,107896293⟩⟩, ⟨⟨false,11128798⟩,⟨false,11197813⟩⟩,
        ⟨⟨true,1166910⟩,⟨true,1158184⟩⟩, ⟨⟨false,121452⟩,⟨false,123054⟩⟩,
        ⟨⟨true,13303⟩,⟨true,12520⟩⟩, ⟨⟨false,1113⟩,⟨false,1807⟩⟩, ⟨⟨true,485⟩,⟨false,192⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13529893256974⟩,⟨false,13543046954969⟩⟩, [
        ⟨⟨false,13475389326845⟩,⟨false,13488565277363⟩⟩,
        ⟨⟨true,1149669013364⟩,⟨true,1147402881457⟩⟩,
        ⟨⟨false,108567933334⟩,⟨false,108873004131⟩⟩,
        ⟨⟨true,10585252418⟩,⟨true,10546668187⟩⟩, ⟨⟨false,1056686820⟩,⟨false,1061422101⟩⟩,
        ⟨⟨true,107858181⟩,⟨true,107286459⟩⟩, ⟨⟨false,11070947⟩,⟨false,11139733⟩⟩,
        ⟨⟨true,1160191⟩,⟨true,1151448⟩⟩, ⟨⟨false,120770⟩,⟨false,122412⟩⟩,
        ⟨⟨true,13245⟩,⟨true,12412⟩⟩, ⟨⟨false,1092⟩,⟨false,1834⟩⟩, ⟨⟨true,501⟩,⟨false,226⟩⟩], [
        ⟨⟨false,13529893256974⟩,⟨false,13543046954969⟩⟩,
        ⟨⟨true,1154966793791⟩,⟨true,1152697987445⟩⟩,
        ⟨⟨false,109098484161⟩,⟨false,109404287025⟩⟩,
        ⟨⟨true,10639243678⟩,⟨true,10600538474⟩⟩, ⟨⟨false,1062246065⟩,⟨false,1066998589⟩⟩,
        ⟨⟨true,108438855⟩,⟨true,107864833⟩⟩, ⟨⟨false,11131737⟩,⟨false,11200818⟩⟩,
        ⟨⟨true,1166652⟩,⟨true,1157877⟩⟩, ⟨⟨false,121455⟩,⟨false,123106⟩⟩,
        ⟨⟨true,13319⟩,⟨true,12488⟩⟩, ⟨⟨false,1097⟩,⟨false,1839⟩⟩, ⟨⟨true,501⟩,⟨false,224⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13532290331467⟩,⟨false,13545447277974⟩⟩, [
        ⟨⟨false,13477772230178⟩,⟨false,13490951431794⟩⟩,
        ⟨⟨true,1149409912228⟩,⟨true,1147143250614⟩⟩,
        ⟨⟨false,108596150073⟩,⟨false,108901298125⟩⟩,
        ⟨⟨true,10582174804⟩,⟨true,10543579873⟩⟩, ⟨⟨false,1057023007⟩,⟨false,1061759740⟩⟩,
        ⟨⟨true,107821419⟩,⟨true,107249468⟩⟩, ⟨⟨false,11074954⟩,⟨false,11143808⟩⟩,
        ⟨⟨true,1159775⟩,⟨true,1150979⟩⟩, ⟨⟨false,120794⟩,⟨false,122484⟩⟩,
        ⟨⟨true,13261⟩,⟨true,12380⟩⟩, ⟨⟨false,1076⟩,⟨false,1866⟩⟩, ⟨⟨true,517⟩,⟨false,258⟩⟩], [
        ⟨⟨false,13532290331467⟩,⟨false,13545447277974⟩⟩,
        ⟨⟨true,1154706146961⟩,⟨true,1152436810105⟩⟩,
        ⟨⟨false,109126869759⟩,⟨false,109432750080⟩⟩,
        ⟨⟨true,10636147587⟩,⟨true,10597431650⟩⟩, ⟨⟨false,1062584275⟩,⟨false,1067338256⟩⟩,
        ⟨⟨true,108401871⟩,⟨true,107827619⟩⟩, ⟨⟨false,11135768⟩,⟨false,11204921⟩⟩,
        ⟨⟨true,1166231⟩,⟨true,1157405⟩⟩, ⟨⟨false,121479⟩,⟨false,123179⟩⟩,
        ⟨⟨true,13335⟩,⟨true,12456⟩⟩, ⟨⟨false,1081⟩,⟨false,1871⟩⟩, ⟨⟨true,517⟩,⟨false,256⟩⟩,
        ⟨⟨true,253⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,814816652727⟩,⟨false,824633720832⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,814816652727⟩,⟨false,824633720832⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z97B1
