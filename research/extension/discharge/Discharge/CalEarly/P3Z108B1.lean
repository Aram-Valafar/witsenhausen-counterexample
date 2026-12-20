import Discharge.CalEarly.P3Z108D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z108B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z108D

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

private def midA : Iv := ⟨⟨false,22776659787470⟩,⟨false,22778700030349⟩⟩
private def halfA : Iv := ⟨⟨false,4017946255374⟩,⟨false,4018009749555⟩⟩
private def midB : Iv := ⟨⟨false,30783330635630⟩,⟨false,30784382504160⟩⟩
private def halfB : Iv := ⟨⟨false,3987672724256⟩,⟨false,3988724592786⟩⟩
private def midDiff : Iv := ⟨⟨true,8006670848162⟩,⟨true,8005682473808⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4143081745562⟩,⟨true,4143022044530⟩⟩,
    ⟨⟨false,132089789944⟩,⟨false,132090722447⟩⟩, ⟨⟨false,1183838492⟩,⟨false,1183929473⟩⟩,
    ⟨⟨true,13609170⟩,⟨true,13609031⟩⟩, ⟨⟨true,1051767⟩,⟨true,1051673⟩⟩,
    ⟨⟨false,10860⟩,⟨false,10865⟩⟩, ⟨⟨false,1372⟩,⟨false,1376⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4143025455636⟩,⟨false,4143078370130⟩⟩,
    ⟨⟨false,126460280127⟩,⟨false,126496325887⟩⟩, ⟨⟨false,1357171228⟩,⟨false,1357847170⟩⟩,
    ⟨⟨true,10654766⟩,⟨true,10641635⟩⟩, ⟨⟨true,1128888⟩,⟨true,1127574⟩⟩,
    ⟨⟨false,3511⟩,⟨false,3536⟩⟩, ⟨⟨false,1594⟩,⟨false,1603⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1864887818174⟩,⟨false,1865503963279⟩⟩, [
        ⟨⟨false,1853163839383⟩,⟨false,1853786852455⟩⟩,
        ⟨⟨true,208055933237⟩,⟨true,207878150252⟩⟩,
        ⟨⟨false,23350722220⟩,⟨false,23383047962⟩⟩, ⟨⟨true,2631588206⟩,⟨true,2626535564⟩⟩,
        ⟨⟨false,295836578⟩,⟨false,296568298⟩⟩, ⟨⟨true,33466862⟩,⟨true,33365614⟩⟩,
        ⟨⟨false,3768048⟩,⟨false,3781659⟩⟩, ⟨⟨true,427887⟩,⟨true,426073⟩⟩,
        ⟨⟨false,48228⟩,⟨false,48489⟩⟩, ⟨⟨true,5522⟩,⟨true,5447⟩⟩,
        ⟨⟨false,595⟩,⟨false,651⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩], [
        ⟨⟨false,1864887818174⟩,⟨false,1865503963279⟩⟩,
        ⟨⟨true,209374619216⟩,⟨true,209196896989⟩⟩,
        ⟨⟨false,23499258799⟩,⟨false,23531659364⟩⟩, ⟨⟨true,2648358707⟩,⟨true,2643288242⟩⟩,
        ⟨⟨false,297728512⟩,⟨false,298463327⟩⟩, ⟨⟨true,33681273⟩,⟨true,33579557⟩⟩,
        ⟨⟨false,3792266⟩,⟨false,3805955⟩⟩, ⟨⟨true,430645⟩,⟨true,428817⟩⟩,
        ⟨⟨false,48535⟩,⟨false,48802⟩⟩, ⟨⟨true,5556⟩,⟨true,5481⟩⟩,
        ⟨⟨false,602⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3219271941744⟩,⟨false,3220283947202⟩⟩, [
        ⟨⟨false,3201086856200⟩,⟨false,3202110599298⟩⟩,
        ⟨⟨true,339797785620⟩,⟨true,339502454686⟩⟩,
        ⟨⟨false,36227329164⟩,⟨false,36278995340⟩⟩, ⟨⟨true,3896250048⟩,⟨true,3888516667⟩⟩,
        ⟨⟨false,419739176⟩,⟨false,420812882⟩⟩, ⟨⟨true,45694753⟩,⟨true,45551925⟩⟩,
        ⟨⟨false,4968685⟩,⟨false,4987216⟩⟩, ⟨⟨true,546962⟩,⟨true,544550⟩⟩,
        ⟨⟨false,59921⟩,⟨false,60287⟩⟩, ⟨⟨true,6714⟩,⟨true,6583⟩⟩,
        ⟨⟨false,685⟩,⟨false,791⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩], [
        ⟨⟨false,3219271941744⟩,⟨false,3220283947202⟩⟩,
        ⟨⟨true,341749619099⟩,⟨true,341454431539⟩⟩,
        ⟨⟨false,36438037403⟩,⟨false,36489809845⟩⟩, ⟨⟨true,3919142495⟩,⟨true,3911384230⟩⟩,
        ⟨⟨false,422233583⟩,⟨false,423311476⟩⟩, ⟨⟨true,45968771⟩,⟨true,45825329⟩⟩,
        ⟨⟨false,4998783⟩,⟨false,5017410⟩⟩, ⟨⟨true,550305⟩,⟨true,547881⟩⟩,
        ⟨⟨false,60286⟩,⟨false,60659⟩⟩, ⟨⟨true,6751⟩,⟨true,6625⟩⟩,
        ⟨⟨false,692⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4194730266506⟩,⟨false,4195990249161⟩⟩, [
        ⟨⟨false,4173173535681⟩,⟨false,4174448516335⟩⟩,
        ⟨⟨true,420611300892⟩,⟨true,420238580510⟩⟩,
        ⟨⟨false,42949952471⟩,⟨false,43012888860⟩⟩, ⟨⟨true,4458784275⟩,⟨true,4449697091⟩⟩,
        ⟨⟨false,466700561⟩,⟨false,467923003⟩⟩, ⟨⟨true,49649720⟩,⟨true,49491339⟩⟩,
        ⟨⟨false,5299920⟩,⟨false,5320049⟩⟩, ⟨⟨true,575050⟩,⟨true,572452⟩⟩,
        ⟨⟨false,62256⟩,⟨false,62685⟩⟩, ⟨⟨true,6940⟩,⟨true,6759⟩⟩,
        ⟨⟨false,678⟩,⟨false,833⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩], [
        ⟨⟨false,4194730266506⟩,⟨false,4195990249161⟩⟩,
        ⟨⟨true,422844524656⟩,⟨true,422472012041⟩⟩,
        ⟨⟨false,43184213906⟩,⟨false,43247268978⟩⟩, ⟨⟨true,4483655105⟩,⟨true,4474540463⟩⟩,
        ⟨⟨false,469361111⟩,⟨false,470588083⟩⟩, ⟨⟨true,49937780⟩,⟨true,49778747⟩⟩,
        ⟨⟨false,5331202⟩,⟨false,5351431⟩⟩, ⟨⟨true,578494⟩,⟨true,575884⟩⟩,
        ⟨⟨false,62630⟩,⟨false,63063⟩⟩, ⟨⟨true,6977⟩,⟨true,6803⟩⟩,
        ⟨⟨false,685⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4891442292578⟩,⟨false,4892852903455⟩⟩, [
        ⟨⟨false,4868249353899⟩,⟨false,4869677016395⟩⟩,
        ⟨⟨true,468197856573⟩,⟨true,467774269402⟩⟩,
        ⟨⟨false,46213242034⟩,⟨false,46282528289⟩⟩, ⟨⟨true,4684282692⟩,⟨true,4674555251⟩⟩,
        ⟨⟨false,482250950⟩,⟨false,483532121⟩⟩, ⟨⟨true,50734062⟩,⟨true,50570548⟩⟩,
        ⟨⟨false,5375060⟩,⟨false,5395653⟩⟩, ⟨⟨true,580358⟩,⟨true,577682⟩⟩,
        ⟨⟨false,62602⟩,⟨false,63081⟩⟩, ⟨⟨true,6989⟩,⟨true,6760⟩⟩,
        ⟨⟨false,662⟩,⟨false,865⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩], [
        ⟨⟨false,4891442292578⟩,⟨false,4892852903455⟩⟩,
        ⟨⟨true,470543785079⟩,⟨true,470120444971⟩⟩,
        ⟨⟨false,46455300488⟩,⟨false,46524709974⟩⟩, ⟨⟨true,4709695481⟩,⟨true,4699939756⟩⟩,
        ⟨⟨false,484949184⟩,⟨false,486234978⟩⟩, ⟨⟨true,51024765⟩,⟨true,50860588⟩⟩,
        ⟨⟨false,5406525⟩,⟨false,5427219⟩⟩, ⟨⟨true,583816⟩,⟨true,581129⟩⟩,
        ⟨⟨false,62976⟩,⟨false,63460⟩⟩, ⟨⟨true,7026⟩,⟨true,6804⟩⟩,
        ⟨⟨false,669⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5384929178784⟩,⟨false,5386427743049⟩⟩, [
        ⟨⟨false,5361020542529⟩,⟨false,5362537357792⟩⟩,
        ⟨⟨true,494670637279⟩,⟨true,494213601368⟩⟩,
        ⟨⟨false,47640671689⟩,⟨false,47713366530⟩⟩, ⟨⟨true,4762090088⟩,⟨true,4752087408⟩⟩,
        ⟨⟨false,486486786⟩,⟨false,487788109⟩⟩, ⟨⟨true,50968193⟩,⟨true,50803248⟩⟩,
        ⟨⟨false,5387897⟩,⟨false,5408614⟩⟩, ⟨⟨true,581101⟩,⟨true,578371⟩⟩,
        ⟨⟨false,62617⟩,⟨false,63145⟩⟩, ⟨⟨true,7021⟩,⟨true,6744⟩⟩,
        ⟨⟨false,646⟩,⟨false,897⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩], [
        ⟨⟨false,5384929178784⟩,⟨false,5386427743049⟩⟩,
        ⟨⟨true,497055420081⟩,⟨true,496598650709⟩⟩,
        ⟨⟨false,47884853950⟩,⟨false,47957673537⟩⟩, ⟨⟨true,4787619787⟩,⟨true,4777588592⟩⟩,
        ⟨⟨false,489191459⟩,⟨false,490497436⟩⟩, ⟨⟨true,51259251⟩,⟨true,51093645⟩⟩,
        ⟨⟨false,5419382⟩,⟨false,5440205⟩⟩, ⟨⟨true,584562⟩,⟨true,581818⟩⟩,
        ⟨⟨false,62991⟩,⟨false,63524⟩⟩, ⟨⟨true,7058⟩,⟨true,6788⟩⟩,
        ⟨⟨false,653⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5731566760790⟩,⟨false,5733113960183⟩⟩, [
        ⟨⟨false,5707392745896⟩,⟨false,5708958825390⟩⟩,
        ⟨⟨true,508149382074⟩,⟨true,507670280392⟩⟩,
        ⟨⟨false,48169740907⟩,⟨false,48244129543⟩⟩, ⟨⟨true,4783230156⟩,⟨true,4773125880⟩⟩,
        ⟨⟨false,487332329⟩,⟨false,488639201⟩⟩, ⟨⟨true,51002816⟩,⟨true,50837557⟩⟩,
        ⟨⟨false,5389280⟩,⟨false,5410057⟩⟩, ⟨⟨true,581185⟩,⟨true,578406⟩⟩,
        ⟨⟨false,62601⟩,⟨false,63177⟩⟩, ⟨⟨true,7053⟩,⟨true,6728⟩⟩,
        ⟨⟨false,630⟩,⟨false,929⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩], [
        ⟨⟨false,5731566760790⟩,⟨false,5733113960183⟩⟩,
        ⟨⟨true,510544710080⟩,⟨true,510065882375⟩⟩,
        ⟨⟨false,48414347284⟩,⟨false,48488861103⟩⟩, ⟨⟨true,4808777116⟩,⟨true,4798644278⟩⟩,
        ⟨⟨false,490037707⟩,⟨false,491349235⟩⟩, ⟨⟨true,51293903⟩,⟨true,51127981⟩⟩,
        ⟨⟨false,5420767⟩,⟨false,5441649⟩⟩, ⟨⟨true,584646⟩,⟨true,581853⟩⟩,
        ⟨⟨false,62975⟩,⟨false,63556⟩⟩, ⟨⟨true,7090⟩,⟨true,6772⟩⟩,
        ⟨⟨false,637⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5973031320325⟩,⟨false,5974603252822⟩⟩, [
        ⟨⟨false,5948785379857⟩,⟨false,5950376464289⟩⟩,
        ⟨⟨true,513952030717⟩,⟨true,513458284428⟩⟩,
        ⟨⟨false,48312933649⟩,⟨false,48388047764⟩⟩, ⟨⟨true,4786900717⟩,⟨true,4776768315⟩⟩,
        ⟨⟨false,487427226⟩,⟨false,488735124⟩⟩, ⟨⟨true,51005395⟩,⟨true,50840060⟩⟩,
        ⟨⟨false,5389324⟩,⟨false,5410149⟩⟩, ⟨⟨true,581217⟩,⟨true,578390⟩⟩,
        ⟨⟨false,62585⟩,⟨false,63209⟩⟩, ⟨⟨true,7085⟩,⟨true,6712⟩⟩,
        ⟨⟨false,614⟩,⟨false,961⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩], [
        ⟨⟨false,5973031320325⟩,⟨false,5974603252822⟩⟩,
        ⟨⟨true,516349186412⟩,⟨true,515855715840⟩⟩,
        ⟨⟨false,48557587692⟩,⟨false,48632827083⟩⟩, ⟨⟨true,4812448951⟩,⟨true,4802287982⟩⟩,
        ⟨⟨false,490132637⟩,⟨false,491445192⟩⟩, ⟨⟨true,51296483⟩,⟨true,51130485⟩⟩,
        ⟨⟨false,5420811⟩,⟨false,5441741⟩⟩, ⟨⟨true,584678⟩,⟨true,581837⟩⟩,
        ⟨⟨false,62959⟩,⟨false,63588⟩⟩, ⟨⟨true,7122⟩,⟨true,6756⟩⟩,
        ⟨⟨false,621⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6139836244458⟩,⟨false,6141418952719⟩⟩, [
        ⟨⟨false,6115581873288⟩,⟨false,6117183798273⟩⟩,
        ⟨⟨true,515469087906⟩,⟨true,514965538994⟩⟩,
        ⟨⟨false,48329628432⟩,⟨false,48404944925⟩⟩, ⟨⟨true,4787109060⟩,⟨true,4776972959⟩⟩,
        ⟨⟨false,487429868⟩,⟨false,488737864⟩⟩, ⟨⟨true,51005459⟩,⟨true,50840075⟩⟩,
        ⟨⟨false,5389308⟩,⟨false,5410181⟩⟩, ⟨⟨true,581249⟩,⟨true,578374⟩⟩,
        ⟨⟨false,62569⟩,⟨false,63241⟩⟩, ⟨⟨true,7117⟩,⟨true,6696⟩⟩,
        ⟨⟨false,598⟩,⟨false,993⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩], [
        ⟨⟨false,6139836244458⟩,⟨false,6141418952719⟩⟩,
        ⟨⟨true,517866346828⟩,⟨true,517363073673⟩⟩,
        ⟨⟨false,48574283816⟩,⟨false,48649725589⟩⟩, ⟨⟨true,4812657313⟩,⟨true,4802492643⟩⟩,
        ⟨⟨false,490135279⟩,⟨false,491447932⟩⟩, ⟨⟨true,51296547⟩,⟨true,51130500⟩⟩,
        ⟨⟨false,5420795⟩,⟨false,5441773⟩⟩, ⟨⟨true,584710⟩,⟨true,581821⟩⟩,
        ⟨⟨false,62943⟩,⟨false,63620⟩⟩, ⟨⟨true,7154⟩,⟨true,6740⟩⟩,
        ⟨⟨false,605⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6254106693268⟩,⟨false,6255696740681⟩⟩, [
        ⟨⟨false,6229849221177⟩,⟨false,6231458517243⟩⟩,
        ⟨⟨true,514793271062⟩,⟨true,514283080031⟩⟩,
        ⟨⟨false,48335754129⟩,⟨false,48411158752⟩⟩, ⟨⟨true,4787046452⟩,⟨true,4776909028⟩⟩,
        ⟨⟨false,487430536⟩,⟨false,488738594⟩⟩, ⟨⟨true,51005472⟩,⟨true,50840040⟩⟩,
        ⟨⟨false,5389292⟩,⟨false,5410213⟩⟩, ⟨⟨true,581266⟩,⟨true,578343⟩⟩,
        ⟨⟨false,62553⟩,⟨false,63273⟩⟩, ⟨⟨true,7134⟩,⟨true,6665⟩⟩,
        ⟨⟨false,582⟩,⟨false,1025⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩], [
        ⟨⟨false,6254106693268⟩,⟨false,6255696740681⟩⟩,
        ⟨⟨true,517190498204⟩,⟨true,516680583222⟩⟩,
        ⟨⟨false,48580409858⟩,⟨false,48655939766⟩⟩, ⟨⟨true,4812594700⟩,⟨true,4802428708⟩⟩,
        ⟨⟨false,490135947⟩,⟨false,491448662⟩⟩, ⟨⟨true,51296560⟩,⟨true,51130465⟩⟩,
        ⟨⟨false,5420779⟩,⟨false,5441805⟩⟩, ⟨⟨true,584727⟩,⟨true,581790⟩⟩,
        ⟨⟨false,62927⟩,⟨false,63652⟩⟩, ⟨⟨true,7171⟩,⟨true,6709⟩⟩,
        ⟨⟨false,589⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6331736315039⟩,⟨false,6333334628710⟩⟩, [
        ⟨⟨false,6307460920261⟩,⟨false,6309078570478⟩⟩,
        ⟨⟨true,513164129963⟩,⟨true,512649377577⟩⟩,
        ⟨⟨false,48371415433⟩,⟨false,48447002838⟩⟩, ⟨⟨true,4786235818⟩,⟨true,4776092050⟩⟩,
        ⟨⟨false,487449569⟩,⟨false,488757856⟩⟩, ⟨⟨true,51005035⟩,⟨true,50839550⟩⟩,
        ⟨⟨false,5389282⟩,⟨false,5410251⟩⟩, ⟨⟨true,581282⟩,⟨true,578311⟩⟩,
        ⟨⟨false,62537⟩,⟨false,63305⟩⟩, ⟨⟨true,7150⟩,⟨true,6633⟩⟩,
        ⟨⟨false,566⟩,⟨false,1057⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩], [
        ⟨⟨false,6331736315039⟩,⟨false,6333334628710⟩⟩,
        ⟨⟨true,515560949569⟩,⟨true,515046474383⟩⟩,
        ⟨⟨false,48616080740⟩,⟨false,48691793424⟩⟩, ⟨⟨true,4811783832⟩,⟨true,4801611498⟩⟩,
        ⟨⟨false,490154986⟩,⟨false,491467930⟩⟩, ⟨⟨true,51296123⟩,⟨true,51129975⟩⟩,
        ⟨⟨false,5420769⟩,⟨false,5441843⟩⟩, ⟨⟨true,584743⟩,⟨true,581758⟩⟩,
        ⟨⟨false,62911⟩,⟨false,63684⟩⟩, ⟨⟨true,7187⟩,⟨true,6677⟩⟩,
        ⟨⟨false,573⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6384035951114⟩,⟨false,6385642060199⟩⟩, [
        ⟨⟨false,6359725821869⟩,⟨false,6361351369352⟩⟩,
        ⟨⟨true,511275584746⟩,⟨true,510757665472⟩⟩,
        ⟨⟨false,48440649187⟩,⟨false,48516454606⟩⟩, ⟨⟨true,4783661819⟩,⟨true,4773506160⟩⟩,
        ⟨⟨false,487546539⟩,⟨false,488855464⟩⟩, ⟨⟨true,51001357⟩,⟨true,50835796⟩⟩,
        ⟨⟨false,5389401⟩,⟨false,5410420⟩⟩, ⟨⟨true,581298⟩,⟨true,578279⟩⟩,
        ⟨⟨false,62521⟩,⟨false,63337⟩⟩, ⟨⟨true,7166⟩,⟨true,6601⟩⟩,
        ⟨⟨false,550⟩,⟨false,1089⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩], [
        ⟨⟨false,6384035951114⟩,⟨false,6385642060199⟩⟩,
        ⟨⟨true,513671112988⟩,⟨true,513153472775⟩⟩,
        ⟨⟨false,48685363160⟩,⟨false,48761293848⟩⟩, ⟨⟨true,4809207978⟩,⟨true,4799023746⟩⟩,
        ⟨⟨false,490252028⟩,⟨false,491565609⟩⟩, ⟨⟨true,51292442⟩,⟨true,51126219⟩⟩,
        ⟨⟨false,5420888⟩,⟨false,5442012⟩⟩, ⟨⟨true,584759⟩,⟨true,581726⟩⟩,
        ⟨⟨false,62895⟩,⟨false,63716⟩⟩, ⟨⟨true,7203⟩,⟨true,6645⟩⟩,
        ⟨⟨false,557⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6418977932030⟩,⟨false,6420590747711⟩⟩, [
        ⟨⟨false,6394621342961⟩,⟨false,6396253691007⟩⟩,
        ⟨⟨true,509483936364⟩,⟨true,508963797377⟩⟩,
        ⟨⟨false,48533304116⟩,⟨false,48609324160⟩⟩, ⟨⟨true,4778835599⟩,⟨true,4768663841⟩⟩,
        ⟨⟨false,487799684⟩,⟨false,489109750⟩⟩, ⟨⟨true,50988011⟩,⟨true,50822328⟩⟩,
        ⟨⟨false,5390088⟩,⟨false,5411161⟩⟩, ⟨⟨true,581283⟩,⟨true,578216⟩⟩,
        ⟨⟨false,62505⟩,⟨false,63369⟩⟩, ⟨⟨true,7182⟩,⟨true,6569⟩⟩,
        ⟨⟨false,534⟩,⟨false,1121⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩], [
        ⟨⟨false,6418977932030⟩,⟨false,6420590747711⟩⟩,
        ⟨⟨true,511877044707⟩,⟨true,511357186960⟩⟩,
        ⟨⟨false,48778145032⟩,⟨false,48854290353⟩⟩, ⟨⟨true,4804375053⟩,⟨true,4794174715⟩⟩,
        ⟨⟨false,490505527⟩,⟨false,491820252⟩⟩, ⟨⟨true,51279076⟩,⟨true,51112733⟩⟩,
        ⟨⟨false,5421576⟩,⟨false,5442754⟩⟩, ⟨⟨true,584744⟩,⟨true,581663⟩⟩,
        ⟨⟨false,62879⟩,⟨false,63748⟩⟩, ⟨⟨true,7219⟩,⟨true,6613⟩⟩,
        ⟨⟨false,541⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6442129160217⟩,⟨false,6443747419436⟩⟩, [
        ⟨⟨false,6417720948217⟩,⟨false,6419358816799⟩⟩,
        ⟨⟨true,507945096857⟩,⟨true,507423390757⟩⟩,
        ⟨⟨false,48636259928⟩,⟨false,48712472080⟩⟩, ⟨⟨true,4771917401⟩,⟨true,4761727106⟩⟩,
        ⟨⟨false,488266544⟩,⟨false,489578263⟩⟩, ⟨⟨true,50956394⟩,⟨true,50790529⟩⟩,
        ⟨⟨false,5392216⟩,⟨false,5413349⟩⟩, ⟨⟨true,581161⟩,⟨true,578045⟩⟩,
        ⟨⟨false,62491⟩,⟨false,63403⟩⟩, ⟨⟨true,7198⟩,⟨true,6537⟩⟩,
        ⟨⟨false,518⟩,⟨false,1153⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩], [
        ⟨⟨false,6442129160217⟩,⟨false,6443747419436⟩⟩,
        ⟨⟨true,510334736450⟩,⟨true,509813313695⟩⟩,
        ⟨⟨false,48881334937⟩,⟨false,48957672403⟩⟩, ⟨⟨true,4797440990⟩,⟨true,4787222099⟩⟩,
        ⟨⟨false,490973467⟩,⟨false,492289847⟩⟩, ⟨⟨true,51247385⟩,⟨true,51080858⟩⟩,
        ⟨⟨false,5423712⟩,⟨false,5444946⟩⟩, ⟨⟨true,584622⟩,⟨true,581492⟩⟩,
        ⟨⟨false,62865⟩,⟨false,63782⟩⟩, ⟨⟨true,7235⟩,⟨true,6581⟩⟩,
        ⟨⟨false,525⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6457340876114⟩,⟨false,6458963373885⟩⟩, [
        ⟨⟨false,6432881446576⟩,⟨false,6434523611880⟩⟩,
        ⟨⟨true,506702602679⟩,⟨true,506179774041⟩⟩,
        ⟨⟨false,48738381116⟩,⟨false,48814755899⟩⟩, ⟨⟨true,4763499668⟩,⟨true,4753290283⟩⟩,
        ⟨⟨false,488962403⟩,⟨false,490276177⟩⟩, ⟨⟨true,50898727⟩,⟨true,50732609⟩⟩,
        ⟨⟨false,5396989⟩,⟨false,5418187⟩⟩, ⟨⟨true,580785⟩,⟨true,577619⟩⟩,
        ⟨⟨false,62501⟩,⟨false,63461⟩⟩, ⟨⟨true,7214⟩,⟨true,6505⟩⟩,
        ⟨⟨false,502⟩,⟨false,1185⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩], [
        ⟨⟨false,6457340876114⟩,⟨false,6458963373885⟩⟩,
        ⟨⟨true,509088020411⟩,⟨true,508565477102⟩⟩,
        ⟨⟨false,48983805126⟩,⟨false,49060305308⟩⟩, ⟨⟨true,4788994325⟩,⟨true,4778756317⟩⟩,
        ⟨⟨false,491671731⟩,⟨false,492990172⟩⟩, ⟨⟨true,51189519⟩,⟨true,51022739⟩⟩,
        ⟨⟨false,5428501⟩,⟨false,5449804⟩⟩, ⟨⟨true,584245⟩,⟨true,581066⟩⟩,
        ⟨⟨false,62875⟩,⟨false,63840⟩⟩, ⟨⟨true,7251⟩,⟨true,6549⟩⟩,
        ⟨⟨false,509⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6467252847329⟩,⟨false,6468878541291⟩⟩, [
        ⟨⟨false,6442746403448⟩,⟨false,6444391806136⟩⟩,
        ⟨⟨true,505742174910⟩,⟨true,505218529602⟩⟩,
        ⟨⟨false,48832077308⟩,⟨false,48908584783⟩⟩, ⟨⟨true,4754340118⟩,⟨true,4744112456⟩⟩,
        ⟨⟨false,489859671⟩,⟨false,491175755⟩⟩, ⟨⟨true,50810674⟩,⟨true,50644233⟩⟩,
        ⟨⟨false,5405628⟩,⟨false,5426906⟩⟩, ⟨⟨true,579956⟩,⟨true,576738⟩⟩,
        ⟨⟨false,62562⟩,⟨false,63570⟩⟩, ⟨⟨true,7230⟩,⟨true,6473⟩⟩,
        ⟨⟨false,486⟩,⟨false,1217⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩], [
        ⟨⟨false,6467252847329⟩,⟨false,6468878541291⟩⟩,
        ⟨⟨true,508122996514⟩,⟨true,507599638018⟩⟩,
        ⟨⟨false,49077951549⟩,⟨false,49154584560⟩⟩, ⟨⟨true,4779790577⟩,⟨true,4769534256⟩⟩,
        ⟨⟨false,492573346⟩,⟨false,493894103⟩⟩, ⟨⟨true,51101036⟩,⟨true,50933935⟩⟩,
        ⟨⟨false,5437183⟩,⟨false,5458565⟩⟩, ⟨⟨true,583412⟩,⟨true,580182⟩⟩,
        ⟨⟨false,62936⟩,⟨false,63949⟩⟩, ⟨⟨true,7267⟩,⟨true,6517⟩⟩,
        ⟨⟨false,493⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6473657852925⟩,⟨false,6475285894910⟩⟩, [
        ⟨⟨false,6449110671485⟩,⟨false,6450758449630⟩⟩,
        ⟨⟨true,505024146893⟩,⟨true,504499909754⟩⟩,
        ⟨⟨false,48913211301⟩,⟨false,48989824092⟩⟩, ⟨⟨true,4745158239⟩,⟨true,4734914004⟩⟩,
        ⟨⟨false,490900382⟩,⟨false,492218892⟩⟩, ⟨⟨true,50692549⟩,⟨true,50525736⟩⟩,
        ⟨⟨false,5419037⟩,⟨false,5440407⟩⟩, ⟨⟨true,578451⟩,⟨true,575179⟩⟩,
        ⟨⟨false,62712⟩,⟨false,63768⟩⟩, ⟨⟨true,7234⟩,⟨true,6429⟩⟩,
        ⟨⟨false,470⟩,⟨false,1249⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩], [
        ⟨⟨false,6473657852925⟩,⟨false,6475285894910⟩⟩,
        ⟨⟨true,507400358134⟩,⟨true,506876408728⟩⟩,
        ⟨⟨false,49159608105⟩,⟨false,49236346604⟩⟩, ⟨⟨true,4770549377⟩,⟨true,4760276431⟩⟩,
        ⟨⟨false,493620803⟩,⟨false,494943995⟩⟩, ⟨⟨true,50982144⟩,⟨true,50814668⟩⟩,
        ⟨⟨false,5450682⟩,⟨false,5472153⟩⟩, ⟨⟨true,581895⟩,⟨true,578613⟩⟩,
        ⟨⟨false,63086⟩,⟨false,64151⟩⟩, ⟨⟨true,7271⟩,⟨true,6473⟩⟩,
        ⟨⟨false,477⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4951813325282⟩,⟨false,4957775326111⟩⟩, [
        ⟨⟨false,4923287533857⟩,⟨false,4929254870888⟩⟩,
        ⟨⟨true,529517577152⟩,⟨true,528464305146⟩⟩,
        ⟨⟨false,56801809549⟩,⟨false,56959986212⟩⟩, ⟨⟨true,6135415941⟩,⟨true,6113486341⟩⟩,
        ⟨⟨false,658854219⟩,⟨false,661753407⟩⟩, ⟨⟨true,71469228⟩,⟨true,71097740⟩⟩,
        ⟨⟨false,7682089⟩,⟨false,7728679⟩⟩, ⟨⟨true,836859⟩,⟨true,831083⟩⟩,
        ⟨⟨false,90006⟩,⟨false,90743⟩⟩, ⟨⟨true,9871⟩,⟨true,9740⟩⟩,
        ⟨⟨false,1035⟩,⟨false,1098⟩⟩, ⟨⟨true,144⟩,⟨true,89⟩⟩], [
        ⟨⟨false,4951813325282⟩,⟨false,4957775326111⟩⟩,
        ⟨⟨true,532589668165⟩,⟨true,531534512328⟩⟩,
        ⟨⟨false,57132690146⟩,⟨false,57291338254⟩⟩, ⟨⟨true,6171202152⟩,⟨true,6149192335⟩⟩,
        ⟨⟨false,662712279⟩,⟨false,665623348⟩⟩, ⟨⟨true,71888256⟩,⟨true,71515138⟩⟩,
        ⟨⟨false,7727306⟩,⟨false,7774107⟩⟩, ⟨⟨true,841789⟩,⟨true,835986⟩⟩,
        ⟨⟨false,90539⟩,⟨false,91281⟩⟩, ⟨⟨true,9929⟩,⟨true,9800⟩⟩,
        ⟨⟨false,1041⟩,⟨false,1103⟩⟩, ⟨⟨true,144⟩,⟨true,90⟩⟩, ⟨⟨true,13⟩,⟨false,38⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8109760595468⟩,⟨false,8119054571440⟩⟩, [
        ⟨⟨false,8067407531652⟩,⟨false,8076712992875⟩⟩,
        ⟨⟨true,824124704375⟩,⟨true,822509126843⟩⟩,
        ⟨⟨false,84350973967⟩,⟨false,84585646354⟩⟩, ⟨⟨true,8730543554⟩,⟨true,8699163203⟩⟩,
        ⟨⟨false,901962608⟩,⟨false,905967348⟩⟩, ⟨⟨true,94490845⟩,⟨true,93994435⟩⟩,
        ⟨⟨false,9842204⟩,⟨false,9902599⟩⟩, ⟨⟨true,1042496⟩,⟨true,1035197⟩⟩,
        ⟨⟨false,109310⟩,⟨false,110240⟩⟩, ⟨⟨true,11745⟩,⟨true,11546⟩⟩,
        ⟨⟨false,1184⟩,⟨false,1299⟩⟩, ⟨⟨true,186⟩,⟨true,80⟩⟩], [
        ⟨⟨false,8109760595468⟩,⟨false,8119054571440⟩⟩,
        ⟨⟨true,828495149180⟩,⟨true,826877127044⟩⟩,
        ⟨⟨false,84803875484⟩,⟨false,85039180698⟩⟩, ⟨⟨true,8777847752⟩,⟨true,8746361602⟩⟩,
        ⟨⟨false,906904897⟩,⟨false,910924931⟩⟩, ⟨⟨true,95012745⟩,⟨true,94514296⟩⟩,
        ⟨⟨false,9897117⟩,⟨false,9957777⟩⟩, ⟨⟨true,1048354⟩,⟨true,1041019⟩⟩,
        ⟨⟨false,109929⟩,⟨false,110867⟩⟩, ⟨⟨true,11810⟩,⟨true,11615⟩⟩,
        ⟨⟨false,1190⟩,⟨false,1306⟩⟩, ⟨⟨true,186⟩,⟨true,81⟩⟩, ⟨⟨true,29⟩,⟨false,70⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10107213981415⟩,⟨false,10118318206906⟩⟩, [
        ⟨⟨false,10058511623115⟩,⟨false,10069632053306⟩⟩,
        ⟨⟨true,982961496294⟩,⟨true,981051281519⟩⟩,
        ⟨⟨false,97006604414⟩,⟨false,97277013575⟩⟩, ⟨⟨true,9747130557⟩,⟨true,9711893835⟩⟩,
        ⟨⟨false,983199874⟩,⟨false,987595468⟩⟩, ⟨⟨true,101060955⟩,⟨true,100526410⟩⟩,
        ⟨⟨false,10368617⟩,⟨false,10432666⟩⟩, ⟨⟨true,1085373⟩,⟨true,1077703⟩⟩,
        ⟨⟨false,112730⟩,⟨false,113735⟩⟩, ⟨⟨true,12052⟩,⟨true,11801⟩⟩,
        ⟨⟨false,1181⟩,⟨false,1346⟩⟩, ⟨⟨true,218⟩,⟨true,64⟩⟩], [
        ⟨⟨false,10107213981415⟩,⟨false,10118318206906⟩⟩,
        ⟨⟨true,987840150491⟩,⟨true,985927369123⟩⟩,
        ⟨⟨false,97500262978⟩,⟨false,97771355579⟩⟩, ⟨⟨true,9797719316⟩,⟨true,9762369380⟩⟩,
        ⟨⟨false,988406276⟩,⟨false,992818038⟩⟩, ⟨⟨true,101604283⟩,⟨true,101067606⟩⟩,
        ⟨⟨false,10425254⟩,⟨false,10489582⟩⟩, ⟨⟨true,1091371⟩,⟨true,1083665⟩⟩,
        ⟨⟨false,113359⟩,⟨false,114375⟩⟩, ⟨⟨true,12119⟩,⟨true,11871⟩⟩,
        ⟨⟨false,1187⟩,⟨false,1353⟩⟩, ⟨⟨true,218⟩,⟨true,65⟩⟩, ⟨⟨true,45⟩,⟨false,102⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11360296294830⟩,⟨false,11372349750072⟩⟩, [
        ⟨⟨false,11308880956963⟩,⟨false,11320953640170⟩⟩,
        ⟨⟨true,1065199124891⟩,⟨true,1063136925777⟩⟩,
        ⟨⟨false,102415562424⟩,⟨false,102702023780⟩⟩,
        ⟨⟨true,10106320834⟩,⟨true,10069613713⟩⟩, ⟨⟨false,1006941753⟩,⟨false,1011462738⟩⟩,
        ⟨⟨true,102652408⟩,⟨true,102107585⟩⟩, ⟨⟨false,10474258⟩,⟨false,10539154⟩⟩,
        ⟨⟨true,1092542⟩,⟨true,1084764⟩⟩, ⟨⟨false,113183⟩,⟨false,114241⟩⟩,
        ⟨⟨true,12109⟩,⟨true,11808⟩⟩, ⟨⟨false,1165⟩,⟨false,1378⟩⟩, ⟨⟨true,250⟩,⟨true,48⟩⟩], [
        ⟨⟨false,11360296294830⟩,⟨false,11372349750072⟩⟩,
        ⟨⟨true,1070257207413⟩,⟨true,1068192436385⟩⟩,
        ⟨⟨false,102921129368⟩,⟨false,103208288446⟩⟩,
        ⟨⟨true,10157704587⟩,⟨true,10120882354⟩⟩, ⟨⟨false,1012201150⟩,⟨false,1016738496⟩⟩,
        ⟨⟨true,103199305⟩,⟨true,102652336⟩⟩, ⟨⟨false,10531135⟩,⟨false,10596310⟩⟩,
        ⟨⟨true,1098553⟩,⟨true,1090742⟩⟩, ⟨⟨false,113813⟩,⟨false,114881⟩⟩,
        ⟨⟨true,12176⟩,⟨true,11878⟩⟩, ⟨⟨false,1171⟩,⟨false,1385⟩⟩, ⟨⟨true,250⟩,⟨true,49⟩⟩,
        ⟨⟨true,61⟩,⟨false,134⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12139971484331⟩,⟨false,12152499621053⟩⟩, [
        ⟨⟨false,12087510217441⟩,⟨false,12100059258433⟩⟩,
        ⟨⟨true,1105449113709⟩,⟨true,1103309619799⟩⟩,
        ⟨⟨false,104500894932⟩,⟨false,104794188382⟩⟩,
        ⟨⟨true,10215717513⟩,⟨true,10178501990⟩⟩, ⟨⟨false,1012659839⟩,⟨false,1017215747⟩⟩,
        ⟨⟨true,102956623⟩,⟨true,102409479⟩⟩, ⟨⟨false,10490265⟩,⟨false,10555340⟩⟩,
        ⟨⟨true,1093427⟩,⟨true,1085596⟩⟩, ⟨⟨false,113204⟩,⟨false,114311⟩⟩,
        ⟨⟨true,12141⟩,⟨true,11792⟩⟩, ⟨⟨false,1149⟩,⟨false,1410⟩⟩, ⟨⟨true,282⟩,⟨true,32⟩⟩], [
        ⟨⟨false,12139971484331⟩,⟨false,12152499621053⟩⟩,
        ⟨⟨true,1110561799710⟩,⟨true,1108419744976⟩⟩,
        ⟨⟨false,105009329879⟩,⟨false,105303324601⟩⟩,
        ⟨⟨true,10267253108⟩,⟨true,10229922059⟩⟩, ⟨⟨false,1017927269⟩,⟨false,1022499579⟩⟩,
        ⟨⟨true,103503953⟩,⟨true,102954661⟩⟩, ⟨⟨false,10547163⟩,⟨false,10612518⟩⟩,
        ⟨⟨true,1099441⟩,⟨true,1091574⟩⟩, ⟨⟨false,113834⟩,⟨false,114952⟩⟩,
        ⟨⟨true,12208⟩,⟨true,11862⟩⟩, ⟨⟨false,1155⟩,⟨false,1417⟩⟩, ⟨⟨true,282⟩,⟨true,33⟩⟩,
        ⟨⟨true,77⟩,⟨false,166⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12621119827960⟩,⟨false,12633869384122⟩⟩, [
        ⟨⟨false,12568316057829⟩,⟨false,12581087316534⟩⟩,
        ⟨⟨true,1123499366268⟩,⟨true,1121320863588⟩⟩,
        ⟨⟨false,105183505896⟩,⟨false,105479486229⟩⟩,
        ⟨⟨true,10242025845⟩,⟨true,10204659265⟩⟩, ⟨⟨false,1013672561⟩,⟨false,1018236273⟩⟩,
        ⟨⟨true,102996607⟩,⟨true,102449049⟩⟩, ⟨⟨false,10491803⟩,⟨false,10556943⟩⟩,
        ⟨⟨true,1093514⟩,⟨true,1085635⟩⟩, ⟨⟨false,113188⟩,⟨false,114343⟩⟩,
        ⟨⟨true,12173⟩,⟨true,11776⟩⟩, ⟨⟨false,1133⟩,⟨false,1442⟩⟩, ⟨⟨true,314⟩,⟨true,16⟩⟩], [
        ⟨⟨false,12621119827960⟩,⟨false,12633869384122⟩⟩,
        ⟨⟨true,1128625170552⟩,⟨true,1126444113155⟩⟩,
        ⟨⟨false,105692448977⟩,⟨false,105989131322⟩⟩,
        ⟨⟨true,10293581369⟩,⟨true,10256099197⟩⟩, ⟨⟨false,1018940774⟩,⟨false,1023520896⟩⟩,
        ⟨⟨true,103543969⟩,⟨true,102994265⟩⟩, ⟨⟨false,10548703⟩,⟨false,10614121⟩⟩,
        ⟨⟨true,1099528⟩,⟨true,1091613⟩⟩, ⟨⟨false,113818⟩,⟨false,114984⟩⟩,
        ⟨⟨true,12240⟩,⟨true,11846⟩⟩, ⟨⟨false,1139⟩,⟨false,1449⟩⟩, ⟨⟨true,314⟩,⟨true,17⟩⟩,
        ⟨⟨true,93⟩,⟨false,198⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12915613143121⟩,⟨false,12928454471014⟩⟩, [
        ⟨⟨false,12862726970755⟩,⟨false,12875590304150⟩⟩,
        ⟨⟨true,1130363799134⟩,⟨true,1128165522288⟩⟩,
        ⟨⟨false,105347523960⟩,⟨false,105644420245⟩⟩,
        ⟨⟨true,10246096776⟩,⟨true,10208696251⟩⟩, ⟨⟨false,1013774230⟩,⟨false,1018339130⟩⟩,
        ⟨⟨true,102999277⟩,⟨true,102451641⟩⟩, ⟨⟨false,10491846⟩,⟨false,10557035⟩⟩,
        ⟨⟨true,1093546⟩,⟨true,1085619⟩⟩, ⟨⟨false,113172⟩,⟨false,114375⟩⟩,
        ⟨⟨true,12205⟩,⟨true,11760⟩⟩, ⟨⟨false,1117⟩,⟨false,1474⟩⟩, ⟨⟨true,346⟩,⟨true,0⟩⟩], [
        ⟨⟨false,12915613143121⟩,⟨false,12928454471014⟩⟩,
        ⟨⟨true,1135491629984⟩,⟨true,1133290799878⟩⟩,
        ⟨⟨false,105856518122⟩,⟨false,106154116536⟩⟩,
        ⟨⟨true,10297653621⟩,⟨true,10260137496⟩⟩, ⟨⟨false,1019042476⟩,⟨false,1023623785⟩⟩,
        ⟨⟨true,103546641⟩,⟨true,102996860⟩⟩, ⟨⟨false,10548746⟩,⟨false,10614213⟩⟩,
        ⟨⟨true,1099560⟩,⟨true,1091597⟩⟩, ⟨⟨false,113802⟩,⟨false,115016⟩⟩,
        ⟨⟨true,12272⟩,⟨true,11830⟩⟩, ⟨⟨false,1123⟩,⟨false,1481⟩⟩, ⟨⟨true,346⟩,⟨true,1⟩⟩,
        ⟨⟨true,109⟩,⟨false,230⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13094386605450⟩,⟨false,13107257096369⟩⟩, [
        ⟨⟨false,13041491675364⟩,⟨false,13054384234331⟩⟩,
        ⟨⟨true,1131975585761⟩,⟨true,1129767048305⟩⟩,
        ⟨⟨false,105364871535⟩,⟨false,105661977207⟩⟩,
        ⟨⟨true,10246307464⟩,⟨true,10208903191⟩⟩, ⟨⟨false,1013776822⟩,⟨false,1018341821⟩⟩,
        ⟨⟨true,102999339⟩,⟨true,102451654⟩⟩, ⟨⟨false,10491830⟩,⟨false,10557067⟩⟩,
        ⟨⟨true,1093578⟩,⟨true,1085603⟩⟩, ⟨⟨false,113156⟩,⟨false,114407⟩⟩,
        ⟨⟨true,12237⟩,⟨true,11744⟩⟩, ⟨⟨false,1101⟩,⟨false,1506⟩⟩, ⟨⟨true,378⟩,⟨false,16⟩⟩], [
        ⟨⟨false,13094386605450⟩,⟨false,13107257096369⟩⟩,
        ⟨⟨true,1137103521016⟩,⟨true,1134892430309⟩⟩,
        ⟨⟨false,105873867017⟩,⟨false,106171674820⟩⟩,
        ⟨⟨true,10297864326⟩,⟨true,10260344452⟩⟩, ⟨⟨false,1019045069⟩,⟨false,1023626477⟩⟩,
        ⟨⟨true,103546703⟩,⟨true,102996873⟩⟩, ⟨⟨false,10548730⟩,⟨false,10614245⟩⟩,
        ⟨⟨true,1099592⟩,⟨true,1091581⟩⟩, ⟨⟨false,113786⟩,⟨false,115048⟩⟩,
        ⟨⟨true,12304⟩,⟨true,11814⟩⟩, ⟨⟨false,1107⟩,⟨false,1513⟩⟩, ⟨⟨true,378⟩,⟨false,15⟩⟩,
        ⟨⟨true,125⟩,⟨false,262⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13202016177402⟩,⟨false,13214903225378⟩⟩, [
        ⟨⟨false,13149118758481⟩,⟨false,13162027900530⟩⟩,
        ⟨⟨true,1131399229925⟩,⟨true,1129184704349⟩⟩,
        ⟨⟨false,105369787154⟩,⟨false,105666964680⟩⟩,
        ⟨⟨true,10246260225⟩,⟨true,10208854933⟩⟩, ⟨⟨false,1013777293⟩,⟨false,1018342348⟩⟩,
        ⟨⟨true,102999354⟩,⟨true,102451621⟩⟩, ⟨⟨false,10491814⟩,⟨false,10557099⟩⟩,
        ⟨⟨true,1093595⟩,⟨true,1085572⟩⟩, ⟨⟨false,113140⟩,⟨false,114439⟩⟩,
        ⟨⟨true,12254⟩,⟨true,11713⟩⟩, ⟨⟨false,1085⟩,⟨false,1538⟩⟩, ⟨⟨true,395⟩,⟨false,47⟩⟩], [
        ⟨⟨false,13202016177402⟩,⟨false,13214903225378⟩⟩,
        ⟨⟨true,1136527141197⟩,⟨true,1134310062588⟩⟩,
        ⟨⟨false,105878782882⟩,⟨false,106176662540⟩⟩,
        ⟨⟨true,10297817083⟩,⟨true,10260296193⟩⟩, ⟨⟨false,1019045540⟩,⟨false,1023627004⟩⟩,
        ⟨⟨true,103546718⟩,⟨true,102996840⟩⟩, ⟨⟨false,10548714⟩,⟨false,10614277⟩⟩,
        ⟨⟨true,1099609⟩,⟨true,1091550⟩⟩, ⟨⟨false,113770⟩,⟨false,115080⟩⟩,
        ⟨⟨true,12321⟩,⟨true,11783⟩⟩, ⟨⟨false,1091⟩,⟨false,1545⟩⟩, ⟨⟨true,395⟩,⟨false,46⟩⟩,
        ⟨⟨true,141⟩,⟨false,294⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13266278287804⟩,⟨false,13279185387280⟩⟩, [
        ⟨⟨false,13213367647625⟩,⟨false,13226296909073⟩⟩,
        ⟨⟨true,1130127056357⟩,⟨true,1127908502035⟩⟩,
        ⟨⟨false,105396084098⟩,⟨false,105693410683⟩⟩,
        ⟨⟨true,10245695008⟩,⟨true,10208284940⟩⟩, ⟨⟨false,1013789851⟩,⟨false,1018355081⟩⟩,
        ⟨⟨true,102999089⟩,⟨true,102451304⟩⟩, ⟨⟨false,10491800⟩,⟨false,10557133⟩⟩,
        ⟨⟨true,1093611⟩,⟨true,1085540⟩⟩, ⟨⟨false,113124⟩,⟨false,114471⟩⟩,
        ⟨⟨true,12270⟩,⟨true,11681⟩⟩, ⟨⟨false,1069⟩,⟨false,1570⟩⟩, ⟨⟨true,411⟩,⟨false,79⟩⟩], [
        ⟨⟨false,13266278287804⟩,⟨false,13279185387280⟩⟩,
        ⟨⟨true,1135254683414⟩,⟨true,1133033576820⟩⟩,
        ⟨⟨false,105905086152⟩,⟨false,106203114864⟩⟩,
        ⟨⟨true,10297251719⟩,⟨true,10259726056⟩⟩, ⟨⟨false,1019058100⟩,⟨false,1023639740⟩⟩,
        ⟨⟨true,103546453⟩,⟨true,102996523⟩⟩, ⟨⟨false,10548700⟩,⟨false,10614311⟩⟩,
        ⟨⟨true,1099625⟩,⟨true,1091518⟩⟩, ⟨⟨false,113754⟩,⟨false,115112⟩⟩,
        ⟨⟨true,12337⟩,⟨true,11751⟩⟩, ⟨⟨false,1075⟩,⟨false,1577⟩⟩, ⟨⟨true,411⟩,⟨false,78⟩⟩,
        ⟨⟨true,157⟩,⟨false,326⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13304333011628⟩,⟨false,13317258172861⟩⟩, [
        ⟨⟨false,13251399553334⟩,⟨false,13264346946593⟩⟩,
        ⟨⟨true,1128821687035⟩,⟨true,1126600305288⟩⟩,
        ⟨⟨false,105441547667⟩,⟨false,105739050650⟩⟩,
        ⟨⟨true,10244088696⟩,⟨true,10206669788⟩⟩, ⟨⟨false,1013847371⟩,⟨false,1018413053⟩⟩,
        ⟨⟨true,102997024⟩,⟨true,102449173⟩⟩, ⟨⟨false,10491853⟩,⟨false,10557235⟩⟩,
        ⟨⟨true,1093627⟩,⟨true,1085508⟩⟩, ⟨⟨false,113108⟩,⟨false,114503⟩⟩,
        ⟨⟨true,12286⟩,⟨true,11649⟩⟩, ⟨⟨false,1053⟩,⟨false,1602⟩⟩, ⟨⟨true,427⟩,⟨false,111⟩⟩], [
        ⟨⟨false,13304333011628⟩,⟨false,13317258172861⟩⟩,
        ⟨⟨true,1133948507948⟩,⟨true,1131724574965⟩⟩,
        ⟨⟨false,105950578599⟩,⟨false,106248783718⟩⟩,
        ⟨⟨true,10295644359⟩,⟨true,10258109855⟩⟩, ⟨⟨false,1019115658⟩,⟨false,1023697751⟩⟩,
        ⟨⟨true,103544388⟩,⟨true,102994392⟩⟩, ⟨⟨false,10548753⟩,⟨false,10614413⟩⟩,
        ⟨⟨true,1099641⟩,⟨true,1091486⟩⟩, ⟨⟨false,113738⟩,⟨false,115144⟩⟩,
        ⟨⟨true,12353⟩,⟨true,11719⟩⟩, ⟨⟨false,1059⟩,⟨false,1609⟩⟩, ⟨⟨true,427⟩,⟨false,110⟩⟩,
        ⟨⟨true,173⟩,⟨false,358⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13326683776193⟩,⟨false,13339623278406⟩⟩, [
        ⟨⟨false,13273723322669⟩,⟨false,13286685112282⟩⟩,
        ⟨⟨true,1127729575635⟩,⟨true,1125506167147⟩⟩,
        ⟨⟨false,105495363726⟩,⟨false,105793037849⟩⟩,
        ⟨⟨true,10241417413⟩,⟨true,10203986613⟩⟩, ⟨⟨false,1013980900⟩,⟨false,1018547382⟩⟩,
        ⟨⟨true,102990325⟩,⟨true,102442380⟩⟩, ⟨⟨false,10492169⟩,⟨false,10557601⟩⟩,
        ⟨⟨true,1093635⟩,⟨true,1085468⟩⟩, ⟨⟨false,113092⟩,⟨false,114535⟩⟩,
        ⟨⟨true,12302⟩,⟨true,11617⟩⟩, ⟨⟨false,1037⟩,⟨false,1634⟩⟩, ⟨⟨true,443⟩,⟨false,143⟩⟩], [
        ⟨⟨false,13326683776193⟩,⟨false,13339623278406⟩⟩,
        ⟨⟨true,1132855056636⟩,⟨true,1130629097821⟩⟩,
        ⟨⟨false,106004461648⟩,⟨false,106302837943⟩⟩,
        ⟨⟨true,10292969700⟩,⟨true,10255423301⟩⟩, ⟨⟨false,1019249359⟩,⟨false,1023832250⟩⟩,
        ⟨⟨true,103537678⟩,⟨true,102987588⟩⟩, ⟨⟨false,10549069⟩,⟨false,10614779⟩⟩,
        ⟨⟨true,1099649⟩,⟨true,1091446⟩⟩, ⟨⟨false,113722⟩,⟨false,115176⟩⟩,
        ⟨⟨true,12369⟩,⟨true,11687⟩⟩, ⟨⟨false,1043⟩,⟨false,1641⟩⟩, ⟨⟨true,443⟩,⟨false,142⟩⟩,
        ⟨⟨true,189⟩,⟨false,390⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13339703639079⟩,⟨false,13352653727103⟩⟩, [
        ⟨⟨false,13286716713692⟩,⟨false,13299689126167⟩⟩,
        ⟨⟨true,1126903264761⟩,⟨true,1124678377343⟩⟩,
        ⟨⟨false,105548140204⟩,⟨false,105845965386⟩⟩,
        ⟨⟨true,10238031817⟩,⟨true,10200587710⟩⟩, ⟨⟨false,1014199017⟩,⟨false,1018766614⟩⟩,
        ⟨⟨true,102976234⟩,⟨true,102428157⟩⟩, ⟨⟨false,10493063⟩,⟨false,10558549⟩⟩,
        ⟨⟨true,1093599⟩,⟨true,1085383⟩⟩, ⟨⟨false,113076⟩,⟨false,114567⟩⟩,
        ⟨⟨true,12318⟩,⟨true,11585⟩⟩, ⟨⟨false,1021⟩,⟨false,1666⟩⟩, ⟨⟨true,459⟩,⟨false,175⟩⟩], [
        ⟨⟨false,13339703639079⟩,⟨false,13352653727103⟩⟩,
        ⟨⟨true,1132027047562⟩,⟨true,1129799610431⟩⟩,
        ⟨⟨false,106057347540⟩,⟨false,106355874971⟩⟩,
        ⟨⟨true,10289577025⟩,⟨true,10252017307⟩⟩, ⟨⟨false,1019467938⟩,⟨false,1024051944⟩⟩,
        ⟨⟨true,103523555⟩,⟨true,102973334⟩⟩, ⟨⟨false,10549965⟩,⟨false,10615729⟩⟩,
        ⟨⟨true,1099612⟩,⟨true,1091361⟩⟩, ⟨⟨false,113706⟩,⟨false,115208⟩⟩,
        ⟨⟨true,12385⟩,⟨true,11655⟩⟩, ⟨⟨false,1027⟩,⟨false,1673⟩⟩, ⟨⟨true,459⟩,⟨false,174⟩⟩,
        ⟨⟨true,205⟩,⟨false,422⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13347225939154⟩,⟨false,13360183465840⟩⟩, [
        ⟨⟨false,13294215856279⟩,⟨false,13307195728643⟩⟩,
        ⟨⟨true,1126315765910⟩,⟨true,1124089801573⟩⟩,
        ⟨⟨false,105594299036⟩,⟨false,105892249932⟩⟩,
        ⟨⟨true,10234394683⟩,⟨true,10196937277⟩⟩, ⟨⟨false,1014486434⟩,⟨false,1019055370⟩⟩,
        ⟨⟨true,102953478⟩,⟨true,102405230⟩⟩, ⟨⟨false,10494848⟩,⟨false,10560395⟩⟩,
        ⟨⟨true,1093479⟩,⟨true,1085214⟩⟩, ⟨⟨false,113062⟩,⟨false,114601⟩⟩,
        ⟨⟨true,12334⟩,⟨true,11553⟩⟩, ⟨⟨false,1005⟩,⟨false,1698⟩⟩, ⟨⟨true,475⟩,⟨false,207⟩⟩], [
        ⟨⟨false,13347225939154⟩,⟨false,13360183465840⟩⟩,
        ⟨⟨true,1131437723932⟩,⟨true,1129209209948⟩⟩,
        ⟨⟨false,106103650570⟩,⟨false,106402303857⟩⟩,
        ⟨⟨true,10285928460⟩,⟨true,10248355425⟩⟩, ⟨⟨false,1019756264⟩,⟨false,1024341612⟩⟩,
        ⟨⟨true,103500724⟩,⟨true,102950334⟩⟩, ⟨⟨false,10551759⟩,⟨false,10617579⟩⟩,
        ⟨⟨true,1099491⟩,⟨true,1091191⟩⟩, ⟨⟨false,113692⟩,⟨false,115242⟩⟩,
        ⟨⟨true,12401⟩,⟨true,11623⟩⟩, ⟨⟨false,1011⟩,⟨false,1705⟩⟩, ⟨⟨true,475⟩,⟨false,206⟩⟩,
        ⟨⟨true,221⟩,⟨false,454⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13351536413974⟩,⟨false,13364498980161⟩⟩, [
        ⟨⟨false,13298507596416⟩,⟨false,13311492518189⟩⟩,
        ⟨⟨true,1125915932182⟩,⟨true,1123689197816⟩⟩,
        ⟨⟨false,105631626090⟩,⟨false,105929677583⟩⟩,
        ⟨⟨true,10230902808⟩,⟨true,10193433075⟩⟩, ⟨⟨false,1014813761⟩,⟨false,1019384149⟩⟩,
        ⟨⟨true,102922751⟩,⟨true,102374300⟩⟩, ⟨⟨false,10497718⟩,⟨false,10563331⟩⟩,
        ⟨⟨true,1093230⟩,⟨true,1084915⟩⟩, ⟨⟨false,113065⟩,⟨false,114652⟩⟩,
        ⟨⟨true,12350⟩,⟨true,11521⟩⟩, ⟨⟨false,989⟩,⟨false,1730⟩⟩, ⟨⟨true,491⟩,⟨false,239⟩⟩], [
        ⟨⟨false,13351536413974⟩,⟨false,13364498980161⟩⟩,
        ⟨⟨true,1131036137550⟩,⟨true,1128806853092⟩⟩,
        ⟨⟨false,106141141927⟩,⟨false,106439895986⟩⟩,
        ⟨⟨true,10282421150⟩,⟨true,10244835758⟩⟩, ⟨⟨false,1020085045⟩,⟨false,1024671850⟩⟩,
        ⟨⟨true,103469860⟩,⟨true,102919267⟩⟩, ⟨⟨false,10554642⟩,⟨false,10620528⟩⟩,
        ⟨⟨true,1099241⟩,⟨true,1090890⟩⟩, ⟨⟨false,113695⟩,⟨false,115293⟩⟩,
        ⟨⟨true,12417⟩,⟨true,11591⟩⟩, ⟨⟨false,995⟩,⟨false,1737⟩⟩, ⟨⟨true,491⟩,⟨false,238⟩⟩,
        ⟨⟨true,237⟩,⟨false,486⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13353986209207⟩,⟨false,13366952091915⟩⟩, [
        ⟨⟨false,13300943087419⟩,⟨false,13313931328496⟩⟩,
        ⟨⟨true,1125652757241⟩,⟨true,1123425483722⟩⟩,
        ⟨⟨false,105660108521⟩,⟨false,105958238277⟩⟩,
        ⟨⟨true,10227815505⟩,⟨true,10190334991⟩⟩, ⟨⟨false,1015148912⟩,⟨false,1019720753⟩⟩,
        ⟨⟨true,102886329⟩,⟨true,102337651⟩⟩, ⟨⟨false,10501663⟩,⟨false,10567346⟩⟩,
        ⟨⟨true,1092819⟩,⟨true,1084456⟩⟩, ⟨⟨false,113088⟩,⟨false,114724⟩⟩,
        ⟨⟨true,12366⟩,⟨true,11489⟩⟩, ⟨⟨false,973⟩,⟨false,1762⟩⟩, ⟨⟨true,507⟩,⟨false,271⟩⟩], [
        ⟨⟨false,13353986209207⟩,⟨false,13366952091915⟩⟩,
        ⟨⟨true,1130771412088⟩,⟨true,1128541587679⟩⟩,
        ⟨⟨false,106169792693⟩,⟨false,106468625223⟩⟩,
        ⟨⟨true,10279315544⟩,⟨true,10241719333⟩⟩, ⟨⟨false,1020422190⟩,⟨false,1025010455⟩⟩,
        ⟨⟨true,103433224⟩,⟨true,102882399⟩⟩, ⟨⟨false,10558611⟩,⟨false,10624568⟩⟩,
        ⟨⟨true,1098830⟩,⟨true,1090426⟩⟩, ⟨⟨false,113719⟩,⟨false,115365⟩⟩,
        ⟨⟨true,12433⟩,⟨true,11559⟩⟩, ⟨⟨false,979⟩,⟨false,1769⟩⟩, ⟨⟨true,507⟩,⟨false,270⟩⟩,
        ⟨⟨true,253⟩,⟨false,518⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,1030792151040⟩,⟨false,1040609219145⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1030792151040⟩,⟨false,1040609219145⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z108B1
