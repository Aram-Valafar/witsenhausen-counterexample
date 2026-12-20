import Discharge.CalEarly.P3Z89D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z89B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z89D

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

private def midA : Iv := ⟨⟨false,22699154407048⟩,⟨false,22701193440228⟩⟩
private def halfA : Iv := ⟨⟨false,4015536698228⟩,⟨false,4015600033220⟩⟩
private def midB : Iv := ⟨⟨false,30743373166846⟩,⟨false,30744424350932⟩⟩
private def halfB : Iv := ⟨⟨false,4027630877484⟩,⟨false,4028682061570⟩⟩
private def midDiff : Iv := ⟨⟨true,8044218759800⟩,⟨true,8043230910701⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141073778414⟩,⟨true,4141016670946⟩⟩,
    ⟨⟨false,132054456500⟩,⟨false,132055383925⟩⟩, ⟨⟨false,1180383174⟩,⟨false,1180474073⟩⟩,
    ⟨⟨true,13612810⟩,⟨true,13612678⟩⟩, ⟨⟨true,1048435⟩,⟨true,1048343⟩⟩,
    ⟨⟨false,10889⟩,⟨false,10893⟩⟩, ⟨⟨false,1364⟩,⟨false,1367⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141018857929⟩,⟨false,4141071627281⟩⟩,
    ⟨⟨false,127825397707⟩,⟨false,127861419170⟩⟩, ⟨⟨false,1382112929⟩,⟨false,1382784931⟩⟩,
    ⟨⟨true,11088446⟩,⟨true,11075662⟩⟩, ⟨⟨true,1172657⟩,⟨true,1171373⟩⟩,
    ⟨⟨false,3982⟩,⟨false,4005⟩⟩, ⟨⟨false,1693⟩,⟨false,1701⟩⟩, ⟨⟨false,18⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1844280027456⟩,⟨false,1844887755991⟩⟩, [
        ⟨⟨false,1832691935180⟩,⟨false,1833305981974⟩⟩,
        ⟨⟨true,205700880371⟩,⟨true,205529672122⟩⟩,
        ⟨⟨false,23081081675⟩,⟨false,23112035623⟩⟩, ⟨⟨true,2600376282⟩,⟨true,2595550062⟩⟩,
        ⟨⟨false,292272809⟩,⟨false,292970801⟩⟩, ⟨⟨true,33051873⟩,⟨true,32955380⟩⟩,
        ⟨⟨false,3720782⟩,⟨false,3733752⟩⟩, ⟨⟨true,422353⟩,⟨true,420620⟩⟩,
        ⟨⟨false,47600⟩,⟨false,47850⟩⟩, ⟨⟨true,5448⟩,⟨true,5372⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1844280027456⟩,⟨false,1844887755991⟩⟩,
        ⟨⟨true,207003978434⟩,⟨true,206832804773⟩⟩,
        ⟨⟨false,23227822548⟩,⟨false,23258850189⟩⟩, ⟨⟨true,2616939496⟩,⟨true,2612096049⟩⟩,
        ⟨⟨false,294140933⟩,⟨false,294841896⟩⟩, ⟨⟨true,33263524⟩,⟨true,33166569⟩⟩,
        ⟨⟨false,3744687⟩,⟨false,3757722⟩⟩, ⟨⟨true,425071⟩,⟨true,423332⟩⟩,
        ⟨⟨false,47904⟩,⟨false,48157⟩⟩, ⟨⟨true,5482⟩,⟨true,5408⟩⟩,
        ⟨⟨false,592⟩,⟨false,646⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3185631647743⟩,⟨false,3186630346042⟩⟩, [
        ⟨⟨false,3167648294471⟩,⟨false,3168657831995⟩⟩,
        ⟨⟨true,336137677363⟩,⟨true,335853372251⟩⟩,
        ⟨⟨false,35827091371⟩,⟨false,35876560107⟩⟩, ⟨⟨true,3851790373⟩,⟨true,3844403071⟩⟩,
        ⟨⟨false,414854254⟩,⟨false,415878634⟩⟩, ⟨⟨true,45144740⟩,⟨true,45008588⟩⟩,
        ⟨⟨false,4907993⟩,⟨false,4925657⟩⟩, ⟨⟨true,540045⟩,⟨true,537741⟩⟩,
        ⟨⟨false,59157⟩,⟨false,59509⟩⟩, ⟨⟨true,6624⟩,⟨true,6495⟩⟩,
        ⟨⟨false,675⟩,⟨false,778⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3185631647743⟩,⟨false,3186630346042⟩⟩,
        ⟨⟨true,338067319714⟩,⟨true,337783116775⟩⟩,
        ⟨⟨false,36035337945⟩,⟨false,36084911394⟩⟩, ⟨⟨true,3874408219⟩,⟨true,3866996856⟩⟩,
        ⟨⟨false,417318084⟩,⟨false,418346489⟩⟩, ⟨⟨true,45415316⟩,⟨true,45278552⟩⟩,
        ⟨⟨false,4937707⟩,⟨false,4955457⟩⟩, ⟨⟨true,543340⟩,⟨true,541030⟩⟩,
        ⟨⟨false,59515⟩,⟨false,59873⟩⟩, ⟨⟨true,6665⟩,⟨true,6535⟩⟩,
        ⟨⟨false,681⟩,⟨false,785⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4153108263707⟩,⟨false,4154352193433⟩⟩, [
        ⟨⟨false,4131782885939⟩,⟨false,4133040702349⟩⟩,
        ⟨⟨true,416265588118⟩,⟨true,415906899926⟩⟩,
        ⟨⟨false,42491037319⟩,⟨false,42551293241⟩⟩, ⟨⟨true,4409213218⟩,⟨true,4400532107⟩⟩,
        ⟨⟨false,461380132⟩,⟨false,462546560⟩⟩, ⟨⟨true,49061401⟩,⟨true,48910398⟩⟩,
        ⟨⟨false,5235974⟩,⟨false,5255169⟩⟩, ⟨⟨true,567844⟩,⟨true,565363⟩⟩,
        ⟨⟨false,61466⟩,⟨false,61882⟩⟩, ⟨⟨true,6849⟩,⟨true,6669⟩⟩,
        ⟨⟨false,667⟩,⟨false,819⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4153108263707⟩,⟨false,4154352193433⟩⟩,
        ⟨⟨true,418474079345⟩,⟨true,418115549677⟩⟩,
        ⟨⟨false,42722617332⟩,⟨false,42782990236⟩⟩, ⟨⟨true,4433790393⟩,⟨true,4425082729⟩⟩,
        ⟨⟨false,464008464⟩,⟨false,465179248⟩⟩, ⟨⟨true,49345870⟩,⟨true,49194227⟩⟩,
        ⟨⟨false,5266859⟩,⟨false,5286141⟩⟩, ⟨⟨true,571239⟩,⟨true,568751⟩⟩,
        ⟨⟨false,61832⟩,⟨false,62254⟩⟩, ⟨⟨true,6891⟩,⟨true,6709⟩⟩,
        ⟨⟨false,674⟩,⟨false,826⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4845131023943⟩,⟨false,4846524100648⟩⟩, [
        ⟨⟨false,4822181507816⟩,⟨false,4823590400703⟩⟩,
        ⟨⟨true,463516468713⟩,⟨true,463108939933⟩⟩,
        ⟨⟨false,45730479060⟩,⟨false,45796812704⟩⟩, ⟨⟨true,4632975591⟩,⟨true,4623682261⟩⟩,
        ⟨⟨false,476807936⟩,⟨false,478030508⟩⟩, ⟨⟨true,50136702⟩,⟨true,49980789⟩⟩,
        ⟨⟨false,5310478⟩,⟨false,5330117⟩⟩, ⟨⟨true,573104⟩,⟨true,570546⟩⟩,
        ⟨⟨false,61807⟩,⟨false,62275⟩⟩, ⟨⟨true,6898⟩,⟨true,6670⟩⟩,
        ⟨⟨false,651⟩,⟨false,851⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4845131023943⟩,⟨false,4846524100648⟩⟩,
        ⟨⟨true,465836804540⟩,⟨true,465429469617⟩⟩,
        ⟨⟨false,45969794100⟩,⟨false,46036249222⟩⟩, ⟨⟨true,4658090248⟩,⟨true,4648769558⟩⟩,
        ⟨⟨false,479473633⟩,⟨false,480700650⟩⟩, ⟨⟨true,50423789⟩,⟨true,50267231⟩⟩,
        ⟨⟨false,5341548⟩,⟨false,5361272⟩⟩, ⟨⟨true,576513⟩,⟨true,573948⟩⟩,
        ⟨⟨false,62175⟩,⟨false,62648⟩⟩, ⟨⟨true,6940⟩,⟨true,6710⟩⟩,
        ⟨⟨false,658⟩,⟨false,858⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5336018940796⟩,⟨false,5337499208150⟩⟩, [
        ⟨⟨false,5312358001345⟩,⟨false,5313855216288⟩⟩,
        ⟨⟨true,489840457013⟩,⟨true,489400841638⟩⟩,
        ⟨⟨false,47149507827⟩,⟨false,47219104781⟩⟩, ⟨⟨true,4710291022⟩,⟨true,4700734278⟩⟩,
        ⟨⟨false,481016242⟩,⟨false,482258108⟩⟩, ⟨⟨true,50369188⟩,⟨true,50211906⟩⟩,
        ⟨⟨false,5323223⟩,⟨false,5342984⟩⟩, ⟨⟨true,573841⟩,⟨true,571230⟩⟩,
        ⟨⟨false,61822⟩,⟨false,62339⟩⟩, ⟨⟨true,6930⟩,⟨true,6654⟩⟩,
        ⟨⟨false,635⟩,⟨false,883⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5336018940796⟩,⟨false,5337499208150⟩⟩,
        ⟨⟨true,492199404780⟩,⟨true,491760001001⟩⟩,
        ⟨⟨false,47390932692⟩,⟨false,47460652621⟩⟩, ⟨⟨true,4735521780⟩,⟨true,4725937451⟩⟩,
        ⟨⟨false,483688336⟩,⟨false,484934671⟩⟩, ⟨⟨true,50656632⟩,⟨true,50498702⟩⟩,
        ⟨⟨false,5354313⟩,⟨false,5374163⟩⟩, ⟨⟨true,577250⟩,⟨true,574633⟩⟩,
        ⟨⟨false,62190⟩,⟨false,62712⟩⟩, ⟨⟨true,6972⟩,⟨true,6694⟩⟩,
        ⟨⟨false,642⟩,⟨false,890⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5681342626328⟩,⟨false,5682871156236⟩⟩, [
        ⟨⟨false,5657417526443⟩,⟨false,5658963599126⟩⟩,
        ⟨⟨true,503262681321⟩,⟨true,502801913051⟩⟩,
        ⟨⟨false,47676211255⟩,⟨false,47747430838⟩⟩, ⟨⟨true,4731325715⟩,⟨true,4721671613⟩⟩,
        ⟨⟨false,481857445⟩,⟨false,483104623⟩⟩, ⟨⟨true,50403610⟩,⟨true,50246025⟩⟩,
        ⟨⟨false,5324599⟩,⟨false,5344419⟩⟩, ⟨⟨true,573925⟩,⟨true,571263⟩⟩,
        ⟨⟨false,61806⟩,⟨false,62371⟩⟩, ⟨⟨true,6962⟩,⟨true,6638⟩⟩,
        ⟨⟨false,619⟩,⟨false,915⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5681342626328⟩,⟨false,5682871156236⟩⟩,
        ⟨⟨true,505632122960⟩,⟨true,505171573085⟩⟩,
        ⟨⟨false,47918058006⟩,⟨false,47989400997⟩⟩, ⟨⟨true,4756573640⟩,⟨true,4746891906⟩⟩,
        ⟨⟨false,484530239⟩,⟨false,485781892⟩⟩, ⟨⟨true,50691085⟩,⟨true,50532849⟩⟩,
        ⟨⟨false,5355689⟩,⟨false,5375598⟩⟩, ⟨⟨true,577334⟩,⟨true,574668⟩⟩,
        ⟨⟨false,62174⟩,⟨false,62744⟩⟩, ⟨⟨true,7004⟩,⟨true,6678⟩⟩,
        ⟨⟨false,626⟩,⟨false,922⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5922251309257⟩,⟨false,5923804399701⟩⟩, [
        ⟨⟨false,5898254520522⟩,⟨false,5899825411304⟩⟩,
        ⟨⟨true,509049045858⟩,⟨true,508574242294⟩⟩,
        ⟨⟨false,47818959689⟩,⟨false,47890875193⟩⟩, ⟨⟨true,4734982468⟩,⟨true,4725301352⟩⟩,
        ⟨⟨false,481951973⟩,⟨false,483200144⟩⟩, ⟨⟨true,50406175⟩,⟨true,50248518⟩⟩,
        ⟨⟨false,5324642⟩,⟨false,5344511⟩⟩, ⟨⟨true,573957⟩,⟨true,571247⟩⟩,
        ⟨⟨false,61790⟩,⟨false,62403⟩⟩, ⟨⟨true,6994⟩,⟨true,6622⟩⟩,
        ⟨⟨false,603⟩,⟨false,947⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5922251309257⟩,⟨false,5923804399701⟩⟩,
        ⟨⟨true,511420308633⟩,⟨true,510945725049⟩⟩,
        ⟨⟨false,48060853912⟩,⟨false,48132892920⟩⟩, ⟨⟨true,4760231664⟩,⟨true,4750522904⟩⟩,
        ⟨⟨false,484624805⟩,⟨false,485877445⟩⟩, ⟨⟨true,50693651⟩,⟨true,50535343⟩⟩,
        ⟨⟨false,5355732⟩,⟨false,5375690⟩⟩, ⟨⟨true,577366⟩,⟨true,574652⟩⟩,
        ⟨⟨false,62158⟩,⟨false,62776⟩⟩, ⟨⟨true,7036⟩,⟨true,6662⟩⟩,
        ⟨⟨false,610⟩,⟨false,954⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6088922523443⟩,⟨false,6090486311819⟩⟩, [
        ⟨⟨false,6064917324105⟩,⟨false,6066498973961⟩⟩,
        ⟨⟨true,510563494489⟩,⟨true,510079292828⟩⟩,
        ⟨⟨false,47835621671⟩,⟨false,47907732050⟩⟩, ⟨⟨true,4735190190⟩,⟨true,4725505501⟩⟩,
        ⟨⟨false,481954606⟩,⟨false,483202875⟩⟩, ⟨⟨true,50406239⟩,⟨true,50248533⟩⟩,
        ⟨⟨false,5324626⟩,⟨false,5344543⟩⟩, ⟨⟨true,573989⟩,⟨true,571231⟩⟩,
        ⟨⟨false,61774⟩,⟨false,62435⟩⟩, ⟨⟨true,7026⟩,⟨true,6606⟩⟩,
        ⟨⟨false,587⟩,⟨false,979⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6088922523443⟩,⟨false,6090486311819⟩⟩,
        ⟨⟨true,512934860222⟩,⟨true,512450878565⟩⟩,
        ⟨⟨false,48077517228⟩,⟨false,48149751119⟩⟩, ⟨⟨true,4760439404⟩,⟨true,4750727070⟩⟩,
        ⟨⟨false,484627439⟩,⟨false,485880176⟩⟩, ⟨⟨true,50693715⟩,⟨true,50535358⟩⟩,
        ⟨⟨false,5355716⟩,⟨false,5375722⟩⟩, ⟨⟨true,577398⟩,⟨true,574636⟩⟩,
        ⟨⟨false,62142⟩,⟨false,62808⟩⟩, ⟨⟨true,7068⟩,⟨true,6646⟩⟩,
        ⟨⟨false,594⟩,⟨false,986⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6203274241810⟩,⟨false,6204845327496⟩⟩, [
        ⟨⟨false,6179265938516⟩,⟨false,6180854916025⟩⟩,
        ⟨⟨true,509886698130⟩,⟨true,509396121087⟩⟩,
        ⟨⟨false,47841756606⟩,⟨false,47913951955⟩⟩, ⟨⟨true,4735127483⟩,⟨true,4725441511⟩⟩,
        ⟨⟨false,481955275⟩,⟨false,483203606⟩⟩, ⟨⟨true,50406252⟩,⟨true,50248498⟩⟩,
        ⟨⟨false,5324610⟩,⟨false,5344575⟩⟩, ⟨⟨true,574006⟩,⟨true,571200⟩⟩,
        ⟨⟨false,61758⟩,⟨false,62467⟩⟩, ⟨⟨true,7043⟩,⟨true,6575⟩⟩,
        ⟨⟨false,571⟩,⟨false,1011⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6203274241810⟩,⟨false,6204845327496⟩⟩,
        ⟨⟨true,512258032044⟩,⟨true,511767675293⟩⟩,
        ⟨⟨false,48083652512⟩,⟨false,48155971373⟩⟩, ⟨⟨true,4760376692⟩,⟨true,4750663078⟩⟩,
        ⟨⟨false,484628108⟩,⟨false,485880907⟩⟩, ⟨⟨true,50693728⟩,⟨true,50535323⟩⟩,
        ⟨⟨false,5355700⟩,⟨false,5375754⟩⟩, ⟨⟨true,577415⟩,⟨true,574605⟩⟩,
        ⟨⟨false,62126⟩,⟨false,62840⟩⟩, ⟨⟨true,7085⟩,⟨true,6615⟩⟩,
        ⟨⟨false,578⟩,⟨false,1018⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6281077470953⟩,⟨false,6282656802558⟩⟩, [
        ⟨⟨false,6257051208863⟩,⟨false,6258648516492⟩⟩,
        ⟨⟨true,508253900111⟩,⟨true,507758936024⟩⟩,
        ⟨⟨false,47877497476⟩,⟨false,47949868283⟩⟩, ⟨⟨true,4734315068⟩,⟨true,4724622991⟩⟩,
        ⟨⟨false,481974350⟩,⟨false,483222898⟩⟩, ⟨⟨true,50405813⟩,⟨true,50248008⟩⟩,
        ⟨⟨false,5324600⟩,⟨false,5344613⟩⟩, ⟨⟨true,574022⟩,⟨true,571168⟩⟩,
        ⟨⟨false,61742⟩,⟨false,62499⟩⟩, ⟨⟨true,7059⟩,⟨true,6543⟩⟩,
        ⟨⟨false,555⟩,⟨false,1043⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6281077470953⟩,⟨false,6282656802558⟩⟩,
        ⟨⟨true,510624825679⟩,⟨true,510130082997⟩⟩,
        ⟨⟨false,48119402980⟩,⟨false,48191897291⟩⟩, ⟨⟨true,4759564045⟩,⟨true,4749844327⟩⟩,
        ⟨⟨false,484647189⟩,⟨false,485900208⟩⟩, ⟨⟨true,50693288⟩,⟨true,50534833⟩⟩,
        ⟨⟨false,5355690⟩,⟨false,5375792⟩⟩, ⟨⟨true,577431⟩,⟨true,574573⟩⟩,
        ⟨⟨false,62110⟩,⟨false,62872⟩⟩, ⟨⟨true,7101⟩,⟨true,6583⟩⟩,
        ⟨⟨false,562⟩,⟨false,1050⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6333574478680⟩,⟨false,6335161604272⟩⟩, [
        ⟨⟨false,6309513363792⟩,⟨false,6311118563136⟩⟩,
        ⟨⟨true,506358448347⟩,⟨true,505860429939⟩⟩,
        ⟨⟨false,47946976052⟩,⟨false,48019556650⟩⟩, ⟨⟨true,4731732295⟩,⟨true,4722028776⟩⟩,
        ⟨⟨false,482071636⟩,⟨false,483320802⟩⟩, ⟨⟨true,50402124⟩,⟨true,50244245⟩⟩,
        ⟨⟨false,5324720⟩,⟨false,5344782⟩⟩, ⟨⟨true,574038⟩,⟨true,571136⟩⟩,
        ⟨⟨false,61726⟩,⟨false,62531⟩⟩, ⟨⟨true,7075⟩,⟨true,6511⟩⟩,
        ⟨⟨false,539⟩,⟨false,1075⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6333574478680⟩,⟨false,6335161604272⟩⟩,
        ⟨⟨true,508728078307⟩,⟨true,508230283101⟩⟩,
        ⟨⟨false,48188930374⟩,⟨false,48261634471⟩⟩, ⟨⟨true,4756979413⟩,⟨true,4747248246⟩⟩,
        ⟨⟨false,484744548⟩,⟨false,485998185⟩⟩, ⟨⟨true,50689596⟩,⟨true,50531066⟩⟩,
        ⟨⟨false,5355810⟩,⟨false,5375961⟩⟩, ⟨⟨true,577447⟩,⟨true,574541⟩⟩,
        ⟨⟨false,62094⟩,⟨false,62904⟩⟩, ⟨⟨true,7117⟩,⟨true,6551⟩⟩,
        ⟨⟨false,546⟩,⟨false,1082⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6368702482940⟩,⟨false,6370296327039⟩⟩, [
        ⟨⟨false,6344594681181⟩,⟨false,6346206689231⟩⟩,
        ⟨⟨true,504557569191⟩,⟨true,504057402693⟩⟩,
        ⟨⟨false,48040092291⟩,⟨false,48112880043⟩⟩, ⟨⟨true,4726882890⟩,⟨true,4717163857⟩⟩,
        ⟨⟨false,482325951⟩,⟨false,483576217⟩⟩, ⟨⟨true,50388716⟩,⟨true,50230721⟩⟩,
        ⟨⟨false,5325410⟩,⟨false,5345525⟩⟩, ⟨⟨true,574023⟩,⟨true,571073⟩⟩,
        ⟨⟨false,61710⟩,⟨false,62563⟩⟩, ⟨⟨true,7091⟩,⟨true,6479⟩⟩,
        ⟨⟨false,523⟩,⟨false,1107⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6368702482940⟩,⟨false,6370296327039⟩⟩,
        ⟨⟨true,506924767845⟩,⟨true,506424826636⟩⟩,
        ⟨⟨false,48282174133⟩,⟨false,48355085388⟩⟩, ⟨⟨true,4752123276⟩,⟨true,4742376588⟩⟩,
        ⟨⟨false,484999218⟩,⟨false,486253960⟩⟩, ⟨⟨true,50676170⟩,⟨true,50517525⟩⟩,
        ⟨⟨false,5356503⟩,⟨false,5376706⟩⟩, ⟨⟨true,577432⟩,⟨true,574478⟩⟩,
        ⟨⟨false,62078⟩,⟨false,62936⟩⟩, ⟨⟨true,7133⟩,⟨true,6519⟩⟩,
        ⟨⟨false,530⟩,⟨false,1114⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6392013133937⟩,⟨false,6393612441180⟩⟩, [
        ⟨⟨false,6367853378597⟩,⟨false,6369470923650⟩⟩,
        ⟨⟨true,503008447142⟩,⟨true,502506758270⟩⟩,
        ⟨⟨false,48143714902⟩,⟨false,48216688652⟩⟩, ⟨⟨true,4719921315⟩,⟨true,4710184365⟩⟩,
        ⟨⟨false,482795640⟩,⟨false,484047504⟩⟩, ⟨⟨true,50356914⟩,⟨true,50198740⟩⟩,
        ⟨⟨false,5327552⟩,⟨false,5347722⟩⟩, ⟨⟨true,573900⟩,⟨true,570902⟩⟩,
        ⟨⟨false,61696⟩,⟨false,62597⟩⟩, ⟨⟨true,7107⟩,⟨true,6447⟩⟩,
        ⟨⟨false,507⟩,⟨false,1139⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6392013133937⟩,⟨false,6393612441180⟩⟩,
        ⟨⟨true,505372155545⟩,⟨true,504870693957⟩⟩,
        ⟨⟨false,48386032236⟩,⟨false,48459129529⟩⟩, ⟨⟨true,4745145740⟩,⟨true,4735381125⟩⟩,
        ⟨⟨false,485469994⟩,⟨false,486726333⟩⟩, ⟨⟨true,50644294⟩,⟨true,50485471⟩⟩,
        ⟨⟨false,5358649⟩,⟨false,5378912⟩⟩, ⟨⟨true,577309⟩,⟨true,574306⟩⟩,
        ⟨⟨false,62064⟩,⟨false,62970⟩⟩, ⟨⟨true,7149⟩,⟨true,6487⟩⟩,
        ⟨⟨false,514⟩,⟨false,1146⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6407353556598⟩,⟨false,6408957125083⟩⟩, [
        ⟨⟨false,6383142176655⟩,⟨false,6384764038666⟩⟩,
        ⟨⟨true,501755721435⟩,⟨true,501252937767⟩⟩,
        ⟨⟨false,48246653691⟩,⟨false,48319785421⟩⟩, ⟨⟨true,4711438113⟩,⟨true,4701682659⟩⟩,
        ⟨⟨false,483496749⟩,⟨false,484750609⟩⟩, ⟨⟨true,50298826⟩,⟨true,50140404⟩⟩,
        ⟨⟨false,5332361⟩,⟨false,5352597⟩⟩, ⟨⟨true,573522⟩,⟨true,570473⟩⟩,
        ⟨⟨false,61706⟩,⟨false,62655⟩⟩, ⟨⟨true,7123⟩,⟨true,6415⟩⟩,
        ⟨⟨false,491⟩,⟨false,1171⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6407353556598⟩,⟨false,6408957125083⟩⟩,
        ⟨⟨true,504115175398⟩,⟨true,503612620872⟩⟩,
        ⟨⟨false,48489322642⟩,⟨false,48562577997⟩⟩, ⟨⟨true,4736633394⟩,⟨true,4726850250⟩⟩,
        ⟨⟨false,486173527⟩,⟨false,487431861⟩⟩, ⟨⟨true,50586001⟩,⟨true,50426933⟩⟩,
        ⟨⟨false,5363473⟩,⟨false,5383803⟩⟩, ⟨⟨true,576930⟩,⟨true,573877⟩⟩,
        ⟨⟨false,62074⟩,⟨false,63028⟩⟩, ⟨⟨true,7165⟩,⟨true,6455⟩⟩,
        ⟨⟨false,498⟩,⟨false,1178⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6417365127919⟩,⟨false,6418971915195⟩⟩, [
        ⟨⟨false,6393106286571⟩,⟨false,6394731406705⟩⟩,
        ⟨⟨true,500785876533⟩,⟨true,500282292595⟩⟩,
        ⟨⟨false,48341245521⟩,⟨false,48414506590⟩⟩, ⟨⟨true,4702193261⟩,⟨true,4692420036⟩⟩,
        ⟨⟨false,484402153⟩,⟨false,485658257⟩⟩, ⟨⟨true,50209994⟩,⟨true,50051261⟩⟩,
        ⟨⟨false,5341075⟩,⟨false,5361391⟩⟩, ⟨⟨true,572687⟩,⟨true,569584⟩⟩,
        ⟨⟨false,61767⟩,⟨false,62764⟩⟩, ⟨⟨true,7139⟩,⟨true,6383⟩⟩,
        ⟨⟨false,475⟩,⟨false,1203⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6417365127919⟩,⟨false,6418971915195⟩⟩,
        ⟨⟨true,503140691795⟩,⟨true,502637338385⟩⟩,
        ⟨⟨false,48584368760⟩,⟨false,48657753589⟩⟩, ⟨⟨true,4727343958⟩,⟨true,4717543006⟩⟩,
        ⟨⟨false,487083314⟩,⟨false,488343899⟩⟩, ⟨⟨true,50496736⟩,⟨true,50337355⟩⟩,
        ⟨⟨false,5372231⟩,⟨false,5392638⟩⟩, ⟨⟨true,576089⟩,⟨true,572983⟩⟩,
        ⟨⟨false,62135⟩,⟨false,63137⟩⟩, ⟨⟨true,7181⟩,⟨true,6423⟩⟩,
        ⟨⟨false,482⟩,⟨false,1210⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6423844742313⟩,⟨false,6425453898198⟩⟩, [
        ⟨⟨false,6399544711747⟩,⟨false,6401172226562⟩⟩,
        ⟨⟨true,500059669084⟩,⟨true,499555502557⟩⟩,
        ⟨⟨false,48423282588⟩,⟨false,48496646673⟩⟩, ⟨⟨true,4692911577⟩,⟨true,4683122184⟩⟩,
        ⟨⟨false,485453905⟩,⟨false,486712373⟩⟩, ⟨⟨true,50090650⟩,⟨true,49931550⟩⟩,
        ⟨⟨false,5354621⟩,⟨false,5375025⟩⟩, ⟨⟨true,571167⟩,⟨true,568011⟩⟩,
        ⟨⟨false,61921⟩,⟨false,62966⟩⟩, ⟨⟨true,7143⟩,⟨true,6339⟩⟩,
        ⟨⟨false,459⟩,⟨false,1235⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6423844742313⟩,⟨false,6425453898198⟩⟩,
        ⟨⟨true,502409824069⟩,⟨true,501905888915⟩⟩,
        ⟨⟨false,48666933909⟩,⟨false,48740421926⟩⟩, ⟨⟨true,4718002338⟩,⟨true,4708185173⟩⟩,
        ⟨⟨false,488141879⟩,⟨false,489404837⟩⟩, ⟨⟨true,50376616⟩,⟨true,50216869⟩⟩,
        ⟨⟨false,5385866⟩,⟨false,5406359⟩⟩, ⟨⟨true,574557⟩,⟨true,571400⟩⟩,
        ⟨⟨false,62289⟩,⟨false,63339⟩⟩, ⟨⟨true,7185⟩,⟨true,6379⟩⟩,
        ⟨⟨false,466⟩,⟨false,1242⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5095560937291⟩,⟨false,5101696995573⟩⟩, [
        ⟨⟨false,5065574112771⟩,⟨false,5071715202556⟩⟩,
        ⟨⟨true,550681252223⟩,⟨true,549590714280⟩⟩,
        ⟨⟨false,59708438413⟩,⟨false,59873642029⟩⟩, ⟨⟨true,6518613765⟩,⟨true,6495488886⟩⟩,
        ⟨⟨false,707556482⟩,⟨false,710644498⟩⟩, ⟨⟨true,77574643⟩,⟨true,77174883⟩⟩,
        ⟨⟨false,8428447⟩,⟨false,8479103⟩⟩, ⟨⟨true,927984⟩,⟨true,921638⟩⟩,
        ⟨⟨false,100892⟩,⟨false,101704⟩⟩, ⟨⟨true,11179⟩,⟨true,11039⟩⟩,
        ⟨⟨false,1187⟩,⟨false,1251⟩⟩, ⟨⟨true,162⟩,⟨true,106⟩⟩], [
        ⟨⟨false,5095560937291⟩,⟨false,5101696995573⟩⟩,
        ⟨⟨true,553945482016⟩,⟨true,552852909097⟩⟩,
        ⟨⟨false,60063793447⟩,⟨false,60229503793⟩⟩, ⟨⟨true,6557460275⟩,⟨true,6534248618⟩⟩,
        ⟨⟨false,711789564⟩,⟨false,714890540⟩⟩, ⟨⟨true,78039337⟩,⟨true,77637779⟩⟩,
        ⟨⟨false,8479131⟩,⟨false,8530023⟩⟩, ⟨⟨true,933570⟩,⟨true,927194⟩⟩,
        ⟨⟨false,101502⟩,⟨false,102318⟩⟩, ⟨⟨true,11245⟩,⟨true,11106⟩⟩,
        ⟨⟨false,1196⟩,⟨false,1260⟩⟩, ⟨⟨true,163⟩,⟨true,108⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8334623550893⟩,⟨false,8344178340465⟩⟩, [
        ⟨⟨false,8290147027576⟩,⟨false,8299712984387⟩⟩,
        ⟨⟨true,856089939309⟩,⟨true,854419357474⟩⟩,
        ⟨⟨false,88576606757⟩,⟨false,88821410608⟩⟩, ⟨⟨true,9267297862⟩,⟨true,9234242698⟩⟩,
        ⟨⟨false,967839603⟩,⟨false,972101104⟩⟩, ⟨⟨true,102487714⟩,⟨true,101953989⟩⟩,
        ⟨⟨false,10791404⟩,⟨false,10857020⟩⟩, ⟨⟨true,1155347⟩,⟨true,1147330⟩⟩,
        ⟨⟨false,122469⟩,⟨false,123492⟩⟩, ⟨⟨true,13291⟩,⟨true,13085⟩⟩,
        ⟨⟨false,1361⟩,⟨false,1478⟩⟩, ⟨⟨true,206⟩,⟨true,99⟩⟩], [
        ⟨⟨false,8334623550893⟩,⟨false,8344178340465⟩⟩,
        ⟨⟨true,860729441941⟩,⟨true,859056215476⟩⟩,
        ⟨⟨false,89062606716⟩,⟨false,89308090291⟩⟩, ⟨⟨true,9318609542⟩,⟨true,9285440003⟩⟩,
        ⟨⟨false,973258757⟩,⟨false,977536934⟩⟩, ⟨⟨true,103066166⟩,⟨true,102530178⟩⟩,
        ⟨⟨false,10852928⟩,⟨false,10918831⟩⟩, ⟨⟨true,1161976⟩,⟨true,1153925⟩⟩,
        ⟨⟨false,123181⟩,⟨false,124207⟩⟩, ⟨⟨true,13366⟩,⟨true,13161⟩⟩,
        ⟨⟨false,1370⟩,⟨false,1487⟩⟩, ⟨⟨true,207⟩,⟨true,101⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10376389865414⟩,⟨false,10387796149311⟩⟩, [
        ⟨⟨false,10325281846248⟩,⟨false,10336704067777⟩⟩,
        ⟨⟨true,1020200653678⟩,⟨true,1018227357229⟩⟩,
        ⟨⟨false,101794566632⟩,⟨false,102076412050⟩⟩,
        ⟨⟨true,10340547114⟩,⟨true,10303455135⟩⟩, ⟨⟨false,1054538556⟩,⟨false,1059213430⟩⟩,
        ⟨⟨true,109575249⟩,⟨true,109000769⟩⟩, ⟨⟨false,11365467⟩,⟨false,11435026⟩⟩,
        ⟨⟨true,1202605⟩,⟨true,1194186⟩⟩, ⟨⟨false,126282⟩,⟨false,127385⟩⟩,
        ⟨⟨true,13634⟩,⟨true,13376⟩⟩, ⟨⟨false,1361⟩,⟨false,1528⟩⟩, ⟨⟨true,238⟩,⟨true,83⟩⟩], [
        ⟨⟨false,10376389865414⟩,⟨false,10387796149311⟩⟩,
        ⟨⟨true,1025376723176⟩,⟨true,1023400646345⟩⟩,
        ⟨⟨false,102324064348⟩,⟨false,102606643587⟩⟩,
        ⟨⟨true,10395402235⟩,⟨true,10358187917⟩⟩, ⟨⟨false,1060245736⟩,⟨false,1064938230⟩⟩,
        ⟨⟨true,110177322⟩,⟨true,109600475⟩⟩, ⟨⟨false,11428917⟩,⟨false,11498773⟩⟩,
        ⟨⟨true,1209392⟩,⟨true,1200941⟩⟩, ⟨⟨false,127007⟩,⟨false,128113⟩⟩,
        ⟨⟨true,13712⟩,⟨true,13452⟩⟩, ⟨⟨false,1370⟩,⟨false,1537⟩⟩, ⟨⟨true,239⟩,⟨true,85⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11652687816535⟩,⟨false,11665061813819⟩⟩, [
        ⟨⟨false,11598756005557⟩,⟨false,11611149008499⟩⟩,
        ⟨⟨true,1104871811203⟩,⟨true,1102743043287⟩⟩,
        ⟨⟨false,107424466795⟩,⟨false,107722881345⟩⟩,
        ⟨⟨true,10718476894⟩,⟨true,10679851777⟩⟩, ⟨⟨false,1079792659⟩,⟨false,1084599646⟩⟩,
        ⟨⟨true,111286431⟩,⟨true,110701010⟩⟩, ⟨⟨false,11480306⟩,⟨false,11550771⟩⟩,
        ⟨⟨true,1210475⟩,⟨true,1201950⟩⟩, ⟨⟨false,126785⟩,⟨false,127944⟩⟩,
        ⟨⟨true,13695⟩,⟨true,13388⟩⟩, ⟨⟨false,1345⟩,⟨false,1560⟩⟩, ⟨⟨true,270⟩,⟨true,67⟩⟩], [
        ⟨⟨false,11652687816535⟩,⟨false,11665061813819⟩⟩,
        ⟨⟨true,1110236679593⟩,⟨true,1108105122831⟩⟩,
        ⟨⟨false,107966631370⟩,⟨false,108265794960⟩⟩,
        ⟨⟨true,10774186860⟩,⟨true,10735437374⟩⟩, ⟨⟨false,1085557445⟩,⟨false,1090382264⟩⟩,
        ⟨⟨true,111892423⟩,⟨true,111304619⟩⟩, ⟨⟨false,11544020⟩,⟨false,11614785⟩⟩,
        ⟨⟨true,1217283⟩,⟨true,1208723⟩⟩, ⟨⟨false,127511⟩,⟨false,128673⟩⟩,
        ⟨⟨true,13773⟩,⟨true,13464⟩⟩, ⟨⟨false,1354⟩,⟨false,1569⟩⟩, ⟨⟨true,271⟩,⟨true,69⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12443835307490⟩,⟨false,12456691664329⟩⟩, [
        ⟨⟨false,12388818737103⟩,⟨false,12401695801386⟩⟩,
        ⟨⟨true,1146161852786⟩,⟨true,1143954388334⟩⟩,
        ⟨⟨false,109587253758⟩,⟨false,109892689814⟩⟩,
        ⟨⟨true,10833179482⟩,⟨true,10794026413⟩⟩, ⟨⟨false,1085854248⟩,⟨false,1090697896⟩⟩,
        ⟨⟨true,111612440⟩,⟨true,111024557⟩⟩, ⟨⟨false,11497650⟩,⟨false,11568307⟩⟩,
        ⟨⟨true,1211443⟩,⟨true,1202862⟩⟩, ⟨⟨false,126811⟩,⟨false,128020⟩⟩,
        ⟨⟨true,13727⟩,⟨true,13372⟩⟩, ⟨⟨false,1329⟩,⟨false,1592⟩⟩, ⟨⟨true,302⟩,⟨true,51⟩⟩], [
        ⟨⟨false,12443835307490⟩,⟨false,12456691664329⟩⟩,
        ⟨⟨true,1151583975694⟩,⟨true,1149373732967⟩⟩,
        ⟨⟨false,110132458581⟩,⟨false,110438647441⟩⟩,
        ⟨⟨true,10889052171⟩,⟨true,10849774297⟩⟩, ⟨⟨false,1091627741⟩,⟨false,1096489256⟩⟩,
        ⟨⟨true,112218902⟩,⟨true,111628636⟩⟩, ⟨⟨false,11561389⟩,⟨false,11632342⟩⟩,
        ⟨⟨true,1218255⟩,⟨true,1209638⟩⟩, ⟨⟨false,127537⟩,⟨false,128749⟩⟩,
        ⟨⟨true,13805⟩,⟨true,13448⟩⟩, ⟨⟨false,1338⟩,⟨false,1601⟩⟩, ⟨⟨true,303⟩,⟨true,53⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12930155365998⟩,⟨false,12943236033748⟩⟩, [
        ⟨⟨false,12874784875260⟩,⟨false,12887887059685⟩⟩,
        ⟨⟨true,1164608759255⟩,⟨true,1162361778937⟩⟩,
        ⟨⟨false,110292642557⟩,⟨false,110600827727⟩⟩,
        ⟨⟨true,10860666296⟩,⟨true,10821356999⟩⟩, ⟨⟨false,1086924143⟩,⟨false,1091775958⟩⟩,
        ⟨⟨true,111655148⟩,⟨true,111066827⟩⟩, ⟨⟨false,11499313⟩,⟨false,11570033⟩⟩,
        ⟨⟨true,1211536⟩,⟨true,1202906⟩⟩, ⟨⟨false,126795⟩,⟨false,128052⟩⟩,
        ⟨⟨true,13759⟩,⟨true,13356⟩⟩, ⟨⟨false,1313⟩,⟨false,1624⟩⟩, ⟨⟨true,334⟩,⟨true,35⟩⟩], [
        ⟨⟨false,12930155365998⟩,⟨false,12943236033748⟩⟩,
        ⟨⟨true,1170044588763⟩,⟨true,1167794836217⟩⟩,
        ⟨⟨false,110838384189⟩,⟨false,111147322945⟩⟩,
        ⟨⟨true,10916560275⟩,⟨true,10877126097⟩⟩, ⟨⟨false,1092698485⟩,⟨false,1097568166⟩⟩,
        ⟨⟨true,112261642⟩,⟨true,111670940⟩⟩, ⟨⟨false,11563054⟩,⟨false,11634071⟩⟩,
        ⟨⟨true,1218348⟩,⟨true,1209682⟩⟩, ⟨⟨false,127521⟩,⟨false,128781⟩⟩,
        ⟨⟨true,13837⟩,⟨true,13432⟩⟩, ⟨⟨false,1322⟩,⟨false,1633⟩⟩, ⟨⟨true,335⟩,⟨true,37⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13226601815774⟩,⟨false,13239775228154⟩⟩, [
        ⟨⟨false,13171146481648⟩,⟨false,13184341717000⟩⟩,
        ⟨⟨true,1171597327137⟩,⟨true,1169330421941⟩⟩,
        ⟨⟨false,110461529642⟩,⟨false,110770647941⟩⟩,
        ⟨⟨true,10864905165⟩,⟨true,10825560892⟩⟩, ⟨⟨false,1087031209⟩,⟨false,1091884260⟩⟩,
        ⟨⟨true,111657987⟩,⟨true,111069588⟩⟩, ⟨⟨false,11499363⟩,⟨false,11570134⟩⟩,
        ⟨⟨true,1211568⟩,⟨true,1202890⟩⟩, ⟨⟨false,126779⟩,⟨false,128084⟩⟩,
        ⟨⟨true,13791⟩,⟨true,13340⟩⟩, ⟨⟨false,1297⟩,⟨false,1656⟩⟩, ⟨⟨true,366⟩,⟨true,19⟩⟩], [
        ⟨⟨false,13226601815774⟩,⟨false,13239775228154⟩⟩,
        ⟨⟨true,1177035266949⟩,⟨true,1174765590974⟩⟩,
        ⟨⟨false,111007325065⟩,⟨false,111317197072⟩⟩,
        ⟨⟨true,10920800548⟩,⟨true,10881331387⟩⟩, ⟨⟨false,1092805593⟩,⟨false,1097676503⟩⟩,
        ⟨⟨true,112264482⟩,⟨true,111673703⟩⟩, ⟨⟨false,11563104⟩,⟨false,11634172⟩⟩,
        ⟨⟨true,1218380⟩,⟨true,1209666⟩⟩, ⟨⟨false,127505⟩,⟨false,128813⟩⟩,
        ⟨⟨true,13869⟩,⟨true,13416⟩⟩, ⟨⟨false,1306⟩,⟨false,1665⟩⟩, ⟨⟨true,367⟩,⟨true,21⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13405798375226⟩,⟨false,13419001271883⟩⟩, [
        ⟨⟨false,13350334048957⟩,⟨false,13363558831553⟩⟩,
        ⟨⟨true,1173232960525⟩,⟨true,1170955771987⟩⟩,
        ⟨⟨false,110479343969⟩,⟨false,110788674927⟩⟩,
        ⟨⟨true,10865124007⟩,⟨true,10825775880⟩⟩, ⟨⟨false,1087033934⟩,⟨false,1091887087⟩⟩,
        ⟨⟨true,111658051⟩,⟨true,111069603⟩⟩, ⟨⟨false,11499347⟩,⟨false,11570166⟩⟩,
        ⟨⟨true,1211600⟩,⟨true,1202874⟩⟩, ⟨⟨false,126763⟩,⟨false,128116⟩⟩,
        ⟨⟨true,13823⟩,⟨true,13324⟩⟩, ⟨⟨false,1281⟩,⟨false,1688⟩⟩, ⟨⟨true,398⟩,⟨true,3⟩⟩], [
        ⟨⟨false,13405798375226⟩,⟨false,13419001271883⟩⟩,
        ⟨⟨true,1178671008796⟩,⟨true,1176391049483⟩⟩,
        ⟨⟨false,111025140774⟩,⟨false,111335225451⟩⟩,
        ⟨⟨true,10921019408⟩,⟨true,10881546393⟩⟩, ⟨⟨false,1092808318⟩,⟨false,1097679331⟩⟩,
        ⟨⟨true,112264546⟩,⟨true,111673718⟩⟩, ⟨⟨false,11563088⟩,⟨false,11634204⟩⟩,
        ⟨⟨true,1218412⟩,⟨true,1209650⟩⟩, ⟨⟨false,127489⟩,⟨false,128845⟩⟩,
        ⟨⟨true,13901⟩,⟨true,13400⟩⟩, ⟨⟨false,1290⟩,⟨false,1697⟩⟩, ⟨⟨true,399⟩,⟨true,5⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13513207765816⟩,⟨false,13526427335199⟩⟩, [
        ⟨⟨false,13457740911026⟩,⟨false,13470982392413⟩⟩,
        ⟨⟨true,1172653145939⟩,⟨true,1170369986650⟩⟩,
        ⟨⟨false,110484338708⟩,⟨false,110793741935⟩⟩,
        ⟨⟨true,10865075533⟩,⟨true,10825726372⟩⟩, ⟨⟨false,1087034421⟩,⟨false,1091887630⟩⟩,
        ⟨⟨true,111658066⟩,⟨true,111069570⟩⟩, ⟨⟨false,11499331⟩,⟨false,11570198⟩⟩,
        ⟨⟨true,1211617⟩,⟨true,1202843⟩⟩, ⟨⟨false,126747⟩,⟨false,128148⟩⟩,
        ⟨⟨true,13840⟩,⟨true,13293⟩⟩, ⟨⟨false,1265⟩,⟨false,1720⟩⟩, ⟨⟨true,415⟩,⟨false,28⟩⟩], [
        ⟨⟨false,13513207765816⟩,⟨false,13526427335199⟩⟩,
        ⟨⟨true,1178091169599⟩,⟨true,1175805239766⟩⟩,
        ⟨⟨false,111030135771⟩,⟨false,111340292715⟩⟩,
        ⟨⟨true,10920970932⟩,⟨true,10881496883⟩⟩, ⟨⟨false,1092808805⟩,⟨false,1097679874⟩⟩,
        ⟨⟨true,112264561⟩,⟨true,111673685⟩⟩, ⟨⟨false,11563072⟩,⟨false,11634236⟩⟩,
        ⟨⟨true,1218429⟩,⟨true,1209619⟩⟩, ⟨⟨false,127473⟩,⟨false,128877⟩⟩,
        ⟨⟨true,13918⟩,⟨true,13369⟩⟩, ⟨⟨false,1274⟩,⟨false,1729⟩⟩, ⟨⟨true,416⟩,⟨false,26⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13577045551976⟩,⟨false,13590285130628⟩⟩, [
        ⟨⟨false,13521565297294⟩,⟨false,13534826855914⟩⟩,
        ⟨⟨true,1171376639870⟩,⟨true,1169089481178⟩⟩,
        ⟨⟨false,110510992602⟩,⟨false,110820545175⟩⟩,
        ⟨⟨true,10864496802⟩,⟨true,10825142810⟩⟩, ⟨⟨false,1087047411⟩,⟨false,1091900797⟩⟩,
        ⟨⟨true,111657788⟩,⟨true,111069239⟩⟩, ⟨⟨false,11499317⟩,⟨false,11570232⟩⟩,
        ⟨⟨true,1211633⟩,⟨true,1202811⟩⟩, ⟨⟨false,126731⟩,⟨false,128180⟩⟩,
        ⟨⟨true,13856⟩,⟨true,13261⟩⟩, ⟨⟨false,1249⟩,⟨false,1752⟩⟩, ⟨⟨true,431⟩,⟨false,60⟩⟩], [
        ⟨⟨false,13577045551976⟩,⟨false,13590285130628⟩⟩,
        ⟨⟨true,1176814372535⟩,⟨true,1174524444071⟩⟩,
        ⟨⟨false,111056796209⟩,⟨false,111367102493⟩⟩,
        ⟨⟨true,10920392049⟩,⟨true,10880913170⟩⟩, ⟨⟨false,1092821798⟩,⟨false,1097693045⟩⟩,
        ⟨⟨true,112264283⟩,⟨true,111673354⟩⟩, ⟨⟨false,11563058⟩,⟨false,11634270⟩⟩,
        ⟨⟨true,1218445⟩,⟨true,1209587⟩⟩, ⟨⟨false,127457⟩,⟨false,128909⟩⟩,
        ⟨⟨true,13934⟩,⟨true,13337⟩⟩, ⟨⟨false,1258⟩,⟨false,1761⟩⟩, ⟨⟨true,432⟩,⟨false,58⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13614670141593⟩,⟨false,13627927633340⟩⟩, [
        ⟨⟨false,13559166855359⟩,⟨false,13572446396839⟩⟩,
        ⟨⟨true,1170072603609⟩,⟨true,1167782649120⟩⟩,
        ⟨⟨false,110556883026⟩,⟨false,110866611727⟩⟩,
        ⟨⟨true,10862858489⟩,⟨true,10823495584⟩⟩, ⟨⟨false,1087106691⟩,⟨false,1091960534⟩⟩,
        ⟨⟨true,111655636⟩,⟨true,111067022⟩⟩, ⟨⟨false,11499374⟩,⟨false,11570337⟩⟩,
        ⟨⟨true,1211649⟩,⟨true,1202779⟩⟩, ⟨⟨false,126715⟩,⟨false,128212⟩⟩,
        ⟨⟨true,13872⟩,⟨true,13229⟩⟩, ⟨⟨false,1233⟩,⟨false,1784⟩⟩, ⟨⟨true,447⟩,⟨false,92⟩⟩], [
        ⟨⟨false,13614670141593⟩,⟨false,13627927633340⟩⟩,
        ⟨⟨true,1175509514103⟩,⟨true,1173216790878⟩⟩,
        ⟨⟨false,111102716392⟩,⟨false,111413198818⟩⟩,
        ⟨⟨true,10918752645⟩,⟨true,10879264855⟩⟩, ⟨⟨false,1092881120⟩,⟨false,1097752823⟩⟩,
        ⟨⟨true,112262129⟩,⟨true,111671135⟩⟩, ⟨⟨false,11563115⟩,⟨false,11634375⟩⟩,
        ⟨⟨true,1218461⟩,⟨true,1209555⟩⟩, ⟨⟨false,127441⟩,⟨false,128941⟩⟩,
        ⟨⟨true,13950⟩,⟨true,13305⟩⟩, ⟨⟨false,1242⟩,⟨false,1793⟩⟩, ⟨⟨true,448⟩,⟨false,90⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13636660085078⟩,⟨false,13649931721044⟩⟩, [
        ⟨⟨false,13581129676749⟩,⟨false,13594423417216⟩⟩,
        ⟨⟨true,1168986805670⟩,⟨true,1166694854508⟩⟩,
        ⟨⟨false,110610953009⟩,⟨false,110920851921⟩⟩,
        ⟨⟨true,10860146244⟩,⟨true,10820771396⟩⟩, ⟨⟨false,1087243701⟩,⟨false,1092098354⟩⟩,
        ⟨⟨true,111648689⟩,⟨true,111059978⟩⟩, ⟨⟨false,11499707⟩,⟨false,11570721⟩⟩,
        ⟨⟨true,1211655⟩,⟨true,1202737⟩⟩, ⟨⟨false,126699⟩,⟨false,128244⟩⟩,
        ⟨⟨true,13888⟩,⟨true,13197⟩⟩, ⟨⟨false,1217⟩,⟨false,1816⟩⟩, ⟨⟨true,463⟩,⟨false,124⟩⟩], [
        ⟨⟨false,13636660085078⟩,⟨false,13649931721044⟩⟩,
        ⟨⟨true,1174422355727⟩,⟨true,1172127636740⟩⟩,
        ⟨⟨false,111156855113⟩,⟨false,111467507782⟩⟩,
        ⟨⟨true,10916036902⟩,⟨true,10876537167⟩⟩, ⟨⟨false,1093018309⟩,⟨false,1097890821⟩⟩,
        ⟨⟨true,112255169⟩,⟨true,111664082⟩⟩, ⟨⟨false,11563449⟩,⟨false,11634759⟩⟩,
        ⟨⟨true,1218467⟩,⟨true,1209513⟩⟩, ⟨⟨false,127425⟩,⟨false,128973⟩⟩,
        ⟨⟨true,13966⟩,⟨true,13273⟩⟩, ⟨⟨false,1226⟩,⟨false,1825⟩⟩, ⟨⟨true,464⟩,⟨false,122⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13649404938390⟩,⟨false,13662686958583⟩⟩, [
        ⟨⟨false,13593848063928⟩,⟨false,13607152224965⟩⟩,
        ⟨⟨true,1168169373322⟩,⟨true,1165875969196⟩⟩,
        ⟨⟨false,110663718295⟩,⟨false,110973766829⟩⟩,
        ⟨⟨true,10856725321⟩,⟨true,10817337165⟩⟩, ⟨⟨false,1087466442⟩,⟨false,1092322223⟩⟩,
        ⟨⟨true,111634145⟩,⟨true,111045301⟩⟩, ⟨⟨false,11500639⟩,⟨false,11571706⟩⟩,
        ⟨⟨true,1211615⟩,⟨true,1202649⟩⟩, ⟨⟨false,126683⟩,⟨false,128276⟩⟩,
        ⟨⟨true,13904⟩,⟨true,13165⟩⟩, ⟨⟨false,1201⟩,⟨false,1848⟩⟩, ⟨⟨true,479⟩,⟨false,156⟩⟩], [
        ⟨⟨false,13649404938390⟩,⟨false,13662686958583⟩⟩,
        ⟨⟨true,1173603207466⟩,⟨true,1171307036114⟩⟩,
        ⟨⟨false,111209732134⟩,⟨false,111520534502⟩⟩,
        ⟨⟨true,10912608672⟩,⟨true,10873095616⟩⟩, ⟨⟨false,1093241531⟩,⟨false,1098115169⟩⟩,
        ⟨⟨true,112240592⟩,⟨true,111649372⟩⟩, ⟨⟨false,11564384⟩,⟨false,11635748⟩⟩,
        ⟨⟨true,1218427⟩,⟨true,1209425⟩⟩, ⟨⟨false,127409⟩,⟨false,129005⟩⟩,
        ⟨⟨true,13982⟩,⟨true,13241⟩⟩, ⟨⟨false,1210⟩,⟨false,1857⟩⟩, ⟨⟨true,480⟩,⟨false,154⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13656729876420⟩,⟨false,13670019154148⟩⟩, [
        ⟨⟨false,13601149967848⟩,⟨false,13614461407002⟩⟩,
        ⟨⟨true,1167591201779⟩,⟨true,1165296743663⟩⟩,
        ⟨⟨false,110709630724⟩,⟨false,111019803241⟩⟩,
        ⟨⟨true,10853068862⟩,⟨true,10813667463⟩⟩, ⟨⟨false,1087758481⟩,⟨false,1092615610⟩⟩,
        ⟨⟨true,111610773⟩,⟨true,111021756⟩⟩, ⟨⟨false,11502494⟩,⟨false,11573620⟩⟩,
        ⟨⟨true,1211488⟩,⟨true,1202471⟩⟩, ⟨⟨false,126670⟩,⟨false,128311⟩⟩,
        ⟨⟨true,13920⟩,⟨true,13133⟩⟩, ⟨⟨false,1185⟩,⟨false,1880⟩⟩, ⟨⟨true,495⟩,⟨false,188⟩⟩], [
        ⟨⟨false,13656729876420⟩,⟨false,13670019154148⟩⟩,
        ⟨⟨true,1173023201427⟩,⟨true,1170725976132⟩⟩,
        ⟨⟨false,111255791086⟩,⟨false,111566717573⟩⟩,
        ⟨⟨true,10908940476⟩,⟨true,10869414156⟩⟩, ⟨⟨false,1093534512⟩,⟨false,1098409501⟩⟩,
        ⟨⟨true,112217144⟩,⟨true,111625752⟩⟩, ⟨⟨false,11566247⟩,⟨false,11637668⟩⟩,
        ⟨⟨true,1218300⟩,⟨true,1209247⟩⟩, ⟨⟨false,127396⟩,⟨false,129040⟩⟩,
        ⟨⟨true,13998⟩,⟨true,13209⟩⟩, ⟨⟨false,1194⟩,⟨false,1889⟩⟩, ⟨⟨true,496⟩,⟨false,186⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13660904635827⟩,⟨false,13674198803361⟩⟩, [
        ⟨⟨false,13605306191299⟩,⟨false,13618622529676⟩⟩,
        ⟨⟨true,1167199829181⟩,⟨true,1164904620657⟩⟩,
        ⟨⟨false,110746560832⟩,⟨false,111056832145⟩⟩,
        ⟨⟨true,10849576966⟩,⟨true,10810163342⟩⟩, ⟨⟨false,1088089330⟩,⟨false,1092947915⟩⟩,
        ⟨⟨true,111579381⟩,⟨true,110990156⟩⟩, ⟨⟨false,11505460⟩,⟨false,11576651⟩⟩,
        ⟨⟨true,1211226⟩,⟨true,1202160⟩⟩, ⟨⟨false,126674⟩,⟨false,128363⟩⟩,
        ⟨⟨true,13936⟩,⟨true,13101⟩⟩, ⟨⟨false,1169⟩,⟨false,1912⟩⟩, ⟨⟨true,511⟩,⟨false,220⟩⟩], [
        ⟨⟨false,13660904635827⟩,⟨false,13674198803361⟩⟩,
        ⟨⟨true,1172630076113⟩,⟨true,1170332099954⟩⟩,
        ⟨⟨false,111292887271⟩,⟨false,111603912728⟩⟩,
        ⟨⟨true,10905432810⟩,⟨true,10865894237⟩⟩, ⟨⟨false,1093866866⟩,⟨false,1098743312⟩⟩,
        ⟨⟨true,112185610⟩,⟨true,111594009⟩⟩, ⟨⟨false,11569224⟩,⟨false,11640713⟩⟩,
        ⟨⟨true,1218038⟩,⟨true,1208934⟩⟩, ⟨⟨false,127400⟩,⟨false,129092⟩⟩,
        ⟨⟨true,14014⟩,⟨true,13177⟩⟩, ⟨⟨false,1178⟩,⟨false,1921⟩⟩, ⟨⟨true,512⟩,⟨false,218⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13663264121432⟩,⟨false,13676561488945⟩⟩, [
        ⟨⟨false,13607651602142⟩,⟨false,13620971142961⟩⟩,
        ⟨⟨true,1166943652798⟩,⟨true,1164647921316⟩⟩,
        ⟨⟨false,110774585078⟩,⟨false,111084932919⟩⟩,
        ⟨⟨true,10846506540⟩,⟨true,10807082276⟩⟩, ⟨⟨false,1088426246⟩,⟨false,1093286281⟩⟩,
        ⟨⟨true,111542373⟩,⟨true,110952919⟩⟩, ⟨⟨false,11509514⟩,⟨false,11580773⟩⟩,
        ⟨⟨true,1210799⟩,⟨true,1201684⟩⟩, ⟨⟨false,126699⟩,⟨false,128436⟩⟩,
        ⟨⟨true,13952⟩,⟨true,13069⟩⟩, ⟨⟨false,1153⟩,⟨false,1944⟩⟩, ⟨⟨true,527⟩,⟨false,252⟩⟩], [
        ⟨⟨false,13663264121432⟩,⟨false,13676561488945⟩⟩,
        ⟨⟨true,1172372357612⟩,⟨true,1170073857689⟩⟩,
        ⟨⟨false,111321080745⟩,⟨false,111632182936⟩⟩,
        ⟨⟨true,10902343783⟩,⟨true,10862794534⟩⟩, ⟨⟨false,1094205830⟩,⟨false,1099083731⟩⟩,
        ⟨⟨true,112148376⟩,⟨true,111556545⟩⟩, ⟨⟨false,11573300⟩,⟨false,11644862⟩⟩,
        ⟨⟨true,1217610⟩,⟨true,1208454⟩⟩, ⟨⟨false,127425⟩,⟨false,129165⟩⟩,
        ⟨⟨true,14030⟩,⟨true,13145⟩⟩, ⟨⟨false,1162⟩,⟨false,1953⟩⟩, ⟨⟨true,528⟩,⟨false,250⟩⟩,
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
        (hz : (⟨⟨false,657743563044⟩,⟨false,667560631150⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,657743563044⟩,⟨false,667560631150⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z89B1
