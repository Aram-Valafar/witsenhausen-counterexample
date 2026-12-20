import Discharge.CalEarly.P3Z82D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z82B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z82D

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

private def midA : Iv := ⟨⟨false,22670611318511⟩,⟨false,22672649906846⟩⟩
private def halfA : Iv := ⟨⟨false,4014650463354⟩,⟨false,4014713740075⟩⟩
private def midB : Iv := ⟨⟨false,30728658505141⟩,⟨false,30729709437669⟩⟩
private def halfB : Iv := ⟨⟨false,4042345790747⟩,⟨false,4043396723275⟩⟩
private def midDiff : Iv := ⟨⟨true,8058047186632⟩,⟨true,8057059530821⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140335232095⟩,⟨true,4140279080046⟩⟩,
    ⟨⟨false,132041486986⟩,⟨false,132042412549⟩⟩, ⟨⟨false,1179110932⟩,⟨false,1179201801⟩⟩,
    ⟨⟨true,13614219⟩,⟨true,13614089⟩⟩, ⟨⟨true,1047214⟩,⟨true,1047121⟩⟩,
    ⟨⟨false,10899⟩,⟨false,10903⟩⟩, ⟨⟨false,1361⟩,⟨false,1365⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140280814667⟩,⟨false,4140333533327⟩⟩,
    ⟨⟨false,128328568591⟩,⟨false,128364581196⟩⟩, ⟨⟨false,1391339761⟩,⟨false,1392010343⟩⟩,
    ⟨⟨true,11251343⟩,⟨true,11238682⟩⟩, ⟨⟨true,1189070⟩,⟨true,1187797⟩⟩,
    ⟨⟨false,4164⟩,⟨false,4189⟩⟩, ⟨⟨false,1730⟩,⟨false,1740⟩⟩, ⟨⟨false,17⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1836754866320⟩,⟨false,1837359527470⟩⟩, [
        ⟨⟨false,1825216370879⟩,⟨false,1825827150708⟩⟩,
        ⟨⟨true,204841111744⟩,⟨true,204672293105⟩⟩,
        ⟨⟨false,22982663968⟩,⟨false,23013119568⟩⟩, ⟨⟨true,2588987006⟩,⟨true,2584243015⟩⟩,
        ⟨⟨false,290972628⟩,⟨false,291658377⟩⟩, ⟨⟨true,32900515⟩,⟨true,32805739⟩⟩,
        ⟨⟨false,3703543⟩,⟨false,3716282⟩⟩, ⟨⟨true,420335⟩,⟨true,418634⟩⟩,
        ⟨⟨false,47368⟩,⟨false,47617⟩⟩, ⟨⟨true,5421⟩,⟨true,5345⟩⟩,
        ⟨⟨false,583⟩,⟨false,636⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1836754866320⟩,⟨false,1837359527470⟩⟩,
        ⟨⟨true,206138521634⟩,⟨true,205969728087⟩⟩,
        ⟨⟨false,23128749723⟩,⟨false,23159278613⟩⟩, ⟨⟨true,2605474610⟩,⟨true,2600713607⟩⟩,
        ⟨⟨false,292832071⟩,⟨false,293520741⟩⟩, ⟨⟨true,33111154⟩,⟨true,33015936⟩⟩,
        ⟨⟨false,3727336⟩,⟨false,3740135⟩⟩, ⟨⟨true,423040⟩,⟨true,421332⟩⟩,
        ⟨⟨false,47675⟩,⟨false,47925⟩⟩, ⟨⟨true,5456⟩,⟨true,5382⟩⟩,
        ⟨⟨false,587⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3173342842312⟩,⟨false,3174336689274⟩⟩, [
        ⟨⟨false,3155433141684⟩,⟨false,3156437501399⟩⟩,
        ⟨⟨true,334801005700⟩,⟨true,334520710333⟩⟩,
        ⟨⟨false,35680960636⟩,⟨false,35729630631⟩⟩, ⟨⟨true,3835562435⟩,⟨true,3828300871⟩⟩,
        ⟨⟨false,413071627⟩,⟨false,414078087⟩⟩, ⟨⟨true,44944093⟩,⟨true,44810352⟩⟩,
        ⟨⟨false,4885856⟩,⟨false,4903205⟩⟩, ⟨⟨true,537522⟩,⟨true,535260⟩⟩,
        ⟨⟨false,58875⟩,⟨false,59223⟩⟩, ⟨⟨true,6594⟩,⟨true,6460⟩⟩,
        ⟨⟨false,672⟩,⟨false,773⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3173342842312⟩,⟨false,3174336689274⟩⟩,
        ⟨⟨true,336722548044⟩,⟨true,336442339877⟩⟩,
        ⟨⟨false,35888308911⟩,⟨false,35937083059⟩⟩, ⟨⟨true,3858080093⟩,⟨true,3850794771⟩⟩,
        ⟨⟨false,415524302⟩,⟨false,416534727⟩⟩, ⟨⟨true,45213397⟩,⟨true,45079078⟩⟩,
        ⟨⟨false,4915431⟩,⟨false,4932858⟩⟩, ⟨⟨true,540804⟩,⟨true,538533⟩⟩,
        ⟨⟨false,59235⟩,⟨false,59591⟩⟩, ⟨⟨true,6633⟩,⟨true,6506⟩⟩,
        ⟨⟨false,676⟩,⟨false,779⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4137899093359⟩,⟨false,4139137169289⟩⟩, [
        ⟨⟨false,4116658200107⟩,⟨false,4117909758604⟩⟩,
        ⟨⟨true,414678134567⟩,⟨true,414324552118⟩⟩,
        ⟨⟨false,42323448623⟩,⟨false,42382729792⟩⟩, ⟨⟨true,4391116627⟩,⟨true,4382583106⟩⟩,
        ⟨⟨false,459438326⟩,⟨false,460584397⟩⟩, ⟨⟨true,48846757⟩,⟨true,48698424⟩⟩,
        ⟨⟨false,5212649⟩,⟨false,5231504⟩⟩, ⟨⟨true,565215⟩,⟨true,562778⟩⟩,
        ⟨⟨false,61178⟩,⟨false,61586⟩⟩, ⟨⟨true,6818⟩,⟨true,6632⟩⟩,
        ⟨⟨false,664⟩,⟨false,814⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4137899093359⟩,⟨false,4139137169289⟩⟩,
        ⟨⟨true,416877596664⟩,⟨true,416524154827⟩⟩,
        ⟨⟨false,42554050018⟩,⟨false,42613447547⟩⟩, ⟨⟨true,4415586651⟩,⟨true,4407026914⟩⟩,
        ⟨⟨false,462054898⟩,⟨false,463205265⟩⟩, ⟨⟨true,49129906⟩,⟨true,48980959⟩⟩,
        ⟨⟨false,5243389⟩,⟨false,5262325⟩⟩, ⟨⟨true,568597⟩,⟨true,566151⟩⟩,
        ⟨⟨false,61543⟩,⟨false,61964⟩⟩, ⟨⟨true,6858⟩,⟨true,6679⟩⟩,
        ⟨⟨false,668⟩,⟨false,820⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4828204426495⟩,⟨false,4829591108146⟩⟩, [
        ⟨⟨false,4805343812658⟩,⟨false,4806745861121⟩⟩,
        ⟨⟨true,461806111992⟩,⟨true,461404428845⟩⟩,
        ⟨⟨false,45554161059⟩,⟨false,45619420610⟩⟩, ⟨⟨true,4614243740⟩,⟨true,4605108227⟩⟩,
        ⟨⟨false,474821286⟩,⟨false,476022554⟩⟩, ⟨⟨true,49918751⟩,⟨true,49765591⟩⟩,
        ⟨⟨false,5286922⟩,⟨false,5306213⟩⟩, ⟨⟨true,570459⟩,⟨true,567943⟩⟩,
        ⟨⟨false,61519⟩,⟨false,61977⟩⟩, ⟨⟨true,6867⟩,⟨true,6633⟩⟩,
        ⟨⟨false,648⟩,⟨false,846⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4828204426495⟩,⟨false,4829591108146⟩⟩,
        ⟨⟨true,464117103928⟩,⟨true,463715595287⟩⟩,
        ⟨⟨false,45792474806⟩,⟨false,45857855191⟩⟩, ⟨⟨true,4639249603⟩,⟨true,4630087075⟩⟩,
        ⟨⟨false,477475104⟩,⟨false,478680757⟩⟩, ⟨⟨true,50204511⟩,⟨true,50050727⟩⟩,
        ⟨⟨false,5317846⟩,⟨false,5337218⟩⟩, ⟨⟨true,573856⟩,⟨true,571331⟩⟩,
        ⟨⟨false,61884⟩,⟨false,62356⟩⟩, ⟨⟨true,6907⟩,⟨true,6680⟩⟩,
        ⟨⟨false,652⟩,⟨false,852⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5318139527627⟩,⟨false,5319613120980⟩⟩, [
        ⟨⟨false,5294569056440⟩,⟨false,5296059123157⟩⟩,
        ⟨⟨true,488075569154⟩,⟨true,487642297701⟩⟩,
        ⟨⟨false,46970111857⟩,⟨false,47038581593⟩⟩, ⟨⟨true,4691378981⟩,⟨true,4681984377⟩⟩,
        ⟨⟨false,479019511⟩,⟨false,480239759⟩⟩, ⟨⟨true,50150636⟩,⟨true,49996126⟩⟩,
        ⟨⟨false,5299632⟩,⟨false,5319046⟩⟩, ⟨⟨true,571194⟩,⟨true,568625⟩⟩,
        ⟨⟨false,61534⟩,⟨false,62040⟩⟩, ⟨⟨true,6899⟩,⟨true,6617⟩⟩,
        ⟨⟨false,632⟩,⟨false,878⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5318139527627⟩,⟨false,5319613120980⟩⟩,
        ⟨⟨true,490425084260⟩,⟨true,489992004419⟩⟩,
        ⟨⟨false,47210530308⟩,⟨false,47279122369⟩⟩, ⟨⟨true,4716500650⟩,⟨true,4707078807⟩⟩,
        ⟨⟨false,481679711⟩,⟨false,482904364⟩⟩, ⟨⟨true,50436752⟩,⟨true,50281616⟩⟩,
        ⟨⟨false,5330578⟩,⟨false,5350071⟩⟩, ⟨⟨true,574592⟩,⟨true,572013⟩⟩,
        ⟨⟨false,61899⟩,⟨false,62419⟩⟩, ⟨⟨true,6939⟩,⟨true,6664⟩⟩,
        ⟨⟨false,636⟩,⟨false,884⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5662981038591⟩,⟨false,5664502758143⟩⟩, [
        ⟨⟨false,5639146853702⟩,⟨false,5640685629371⟩⟩,
        ⟨⟨true,501477059401⟩,⟨true,501022969623⟩⟩,
        ⟨⟨false,47495947697⟩,⟨false,47566013995⟩⟩, ⟨⟨true,4712375045⟩,⟨true,4702884637⟩⟩,
        ⟨⟨false,479859121⟩,⟨false,481084598⟩⟩, ⟨⟨true,50184985⟩,⟨true,50030178⟩⟩,
        ⟨⟨false,5301004⟩,⟨false,5320478⟩⟩, ⟨⟨true,571277⟩,⟨true,568658⟩⟩,
        ⟨⟨false,61518⟩,⟨false,62072⟩⟩, ⟨⟨true,6931⟩,⟨true,6601⟩⟩,
        ⟨⟨false,616⟩,⟨false,910⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5662981038591⟩,⟨false,5664502758143⟩⟩,
        ⟨⟨true,503837049563⟩,⟨true,503383157962⟩⟩,
        ⟨⟨false,47736787223⟩,⟨false,47806976271⟩⟩, ⟨⟨true,4737513845⟩,⟨true,4727996147⟩⟩,
        ⟨⟨false,482520018⟩,⟨false,483749907⟩⟩, ⟨⟨true,50471131⟩,⟨true,50315694⟩⟩,
        ⟨⟨false,5331953⟩,⟨false,5351503⟩⟩, ⟨⟨true,574676⟩,⟨true,572046⟩⟩,
        ⟨⟨false,61883⟩,⟨false,62451⟩⟩, ⟨⟨true,6971⟩,⟨true,6648⟩⟩,
        ⟨⟨false,620⟩,⟨false,916⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5903685522124⟩,⟨false,5905231739004⟩⟩, [
        ⟨⟨false,5879779735272⟩,⟨false,5881343260592⟩⟩,
        ⟨⟨true,507257444689⟩,⟨true,506789543377⟩⟩,
        ⟨⟨false,47638533056⟩,⟨false,47709284427⟩⟩, ⟨⟨true,4716026731⟩,⟨true,4706509719⟩⟩,
        ⟨⟨false,479953517⟩,⟨false,481179968⟩⟩, ⟨⟨true,50187548⟩,⟨true,50032668⟩⟩,
        ⟨⟨false,5301047⟩,⟨false,5320570⟩⟩, ⟨⟨true,571309⟩,⟨true,568642⟩⟩,
        ⟨⟨false,61502⟩,⟨false,62104⟩⟩, ⟨⟨true,6963⟩,⟨true,6585⟩⟩,
        ⟨⟨false,600⟩,⟨false,942⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5903685522124⟩,⟨false,5905231739004⟩⟩,
        ⟨⟨true,509619253595⟩,⟨true,509151551975⟩⟩,
        ⟨⟨false,47879419984⟩,⟨false,47950294200⟩⟩, ⟨⟨true,4741166801⟩,⟨true,4731622488⟩⟩,
        ⟨⟨false,482614446⟩,⟨false,483845314⟩⟩, ⟨⟨true,50473694⟩,⟨true,50318184⟩⟩,
        ⟨⟨false,5331996⟩,⟨false,5351595⟩⟩, ⟨⟨true,574708⟩,⟨true,572030⟩⟩,
        ⟨⟨false,61867⟩,⟨false,62483⟩⟩, ⟨⟨true,7003⟩,⟨true,6632⟩⟩,
        ⟨⟨false,604⟩,⟨false,948⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6070307573148⟩,⟨false,6071864459422⟩⟩, [
        ⟨⟨false,6046393383075⟩,⟨false,6047967637594⟩⟩,
        ⟨⟨true,508770934503⟩,⟨true,508293783945⟩⟩,
        ⟨⟨false,47655182990⟩,⟨false,47726126478⟩⟩, ⟨⟨true,4716234226⟩,⟨true,4706713689⟩⟩,
        ⟨⟨false,479956146⟩,⟨false,481182695⟩⟩, ⟨⟨true,50187612⟩,⟨true,50032683⟩⟩,
        ⟨⟨false,5301031⟩,⟨false,5320602⟩⟩, ⟨⟨true,571341⟩,⟨true,568626⟩⟩,
        ⟨⟨false,61486⟩,⟨false,62136⟩⟩, ⟨⟨true,6995⟩,⟨true,6569⟩⟩,
        ⟨⟨false,584⟩,⟨false,974⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6070307573148⟩,⟨false,6071864459422⟩⟩,
        ⟨⟨true,511132846271⟩,⟨true,510655895414⟩⟩,
        ⟨⟨false,47896071253⟩,⟨false,47967137594⟩⟩, ⟨⟨true,4741374315⟩,⟨true,4731826475⟩⟩,
        ⟨⟨false,482617075⟩,⟨false,483848041⟩⟩, ⟨⟨true,50473758⟩,⟨true,50318199⟩⟩,
        ⟨⟨false,5331980⟩,⟨false,5351627⟩⟩, ⟨⟨true,574740⟩,⟨true,572014⟩⟩,
        ⟨⟨false,61851⟩,⟨false,62515⟩⟩, ⟨⟨true,7035⟩,⟨true,6616⟩⟩,
        ⟨⟨false,588⟩,⟨false,980⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6184689214168⟩,⟨false,6186253382392⟩⟩, [
        ⟨⟨false,6160771919022⟩,⟨false,6162353485236⟩⟩,
        ⟨⟨true,508093777106⟩,⟨true,507610349527⟩⟩,
        ⟨⟨false,47661321331⟩,⟨false,47732348627⟩⟩, ⟨⟨true,4716171479⟩,⟨true,4706649678⟩⟩,
        ⟨⟨false,479956815⟩,⟨false,481183426⟩⟩, ⟨⟨true,50187625⟩,⟨true,50032648⟩⟩,
        ⟨⟨false,5301015⟩,⟨false,5320634⟩⟩, ⟨⟨true,571358⟩,⟨true,568595⟩⟩,
        ⟨⟨false,61470⟩,⟨false,62168⟩⟩, ⟨⟨true,7012⟩,⟨true,6538⟩⟩,
        ⟨⟨false,568⟩,⟨false,1006⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6184689214168⟩,⟨false,6186253382392⟩⟩,
        ⟨⟨true,510455657038⟩,⟨true,509972429451⟩⟩,
        ⟨⟨false,47902209943⟩,⟨false,47973360092⟩⟩, ⟨⟨true,4741311566⟩,⟨true,4731762460⟩⟩,
        ⟨⟨false,482617744⟩,⟨false,483848772⟩⟩, ⟨⟨true,50473771⟩,⟨true,50318164⟩⟩,
        ⟨⟨false,5331964⟩,⟨false,5351659⟩⟩, ⟨⟨true,574757⟩,⟨true,571983⟩⟩,
        ⟨⟨false,61835⟩,⟨false,62547⟩⟩, ⟨⟨true,7052⟩,⟨true,6585⟩⟩,
        ⟨⟨false,572⟩,⟨false,1012⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6262556422397⟩,⟨false,6264128829063⟩⟩, [
        ⟨⟨false,6238621155137⟩,⟨false,6240211042631⟩⟩,
        ⟨⟨true,506459630901⟩,⟨true,505971880702⟩⟩,
        ⟨⟨false,47697091546⟩,⟨false,47768291591⟩⟩, ⟨⟨true,4715358407⟩,⟨true,4705830590⟩⟩,
        ⟨⟨false,479975906⟩,⟨false,481202730⟩⟩, ⟨⟨true,50187185⟩,⟨true,50032158⟩⟩,
        ⟨⟨false,5301005⟩,⟨false,5320672⟩⟩, ⟨⟨true,571374⟩,⟨true,568563⟩⟩,
        ⟨⟨false,61454⟩,⟨false,62200⟩⟩, ⟨⟨true,7028⟩,⟨true,6506⟩⟩,
        ⟨⟨false,552⟩,⟨false,1038⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6262556422397⟩,⟨false,6264128829063⟩⟩,
        ⟨⟨true,508821102193⟩,⟨true,508333553074⟩⟩,
        ⟨⟨false,47937989759⟩,⟨false,48009312657⟩⟩, ⟨⟨true,4740498260⟩,⟨true,4730943142⟩⟩,
        ⟨⟨false,482636842⟩,⟨false,483868084⟩⟩, ⟨⟨true,50473331⟩,⟨true,50317673⟩⟩,
        ⟨⟨false,5331954⟩,⟨false,5351697⟩⟩, ⟨⟨true,574773⟩,⟨true,571951⟩⟩,
        ⟨⟨false,61819⟩,⟨false,62579⟩⟩, ⟨⟨true,7068⟩,⟨true,6553⟩⟩,
        ⟨⟨false,556⟩,⟨false,1044⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6315126241385⟩,⟨false,6316706441512⟩⟩, [
        ⟨⟨false,6291156077666⟩,⟨false,6292753854826⟩⟩,
        ⟨⟨true,504561630969⟩,⟨true,504070868152⟩⟩,
        ⟨⟨false,47766660459⟩,⟨false,47838067253⟩⟩, ⟨⟨true,4712772395⟩,⟨true,4703233303⟩⟩,
        ⟨⟨false,480073310⟩,⟨false,481300743⟩⟩, ⟨⟨true,50183490⟩,⟨true,50028390⟩⟩,
        ⟨⟨false,5301125⟩,⟨false,5320841⟩⟩, ⟨⟨true,571390⟩,⟨true,568531⟩⟩,
        ⟨⟨false,61438⟩,⟨false,62232⟩⟩, ⟨⟨true,7044⟩,⟨true,6474⟩⟩,
        ⟨⟨false,536⟩,⟨false,1070⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6315126241385⟩,⟨false,6316706441512⟩⟩,
        ⟨⟨true,506921805092⟩,⟨true,506431245114⟩⟩,
        ⟨⟨false,48007607552⟩,⟨false,48079137187⟩⟩, ⟨⟨true,4737910383⟩,⟨true,4728343987⟩⟩,
        ⟨⟨false,482734319⟩,⟨false,483966170⟩⟩, ⟨⟨true,50469634⟩,⟨true,50313902⟩⟩,
        ⟨⟨false,5332074⟩,⟨false,5351866⟩⟩, ⟨⟨true,574789⟩,⟨true,571919⟩⟩,
        ⟨⟨false,61803⟩,⟨false,62611⟩⟩, ⟨⟨true,7084⟩,⟨true,6521⟩⟩,
        ⟨⟨false,540⟩,⟨false,1076⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6350322942026⟩,⟨false,6351909865057⟩⟩, [
        ⟨⟨false,6326306007591⟩,⟨false,6327910596455⟩⟩,
        ⟨⟨true,502757342930⟩,⟨true,502264458623⟩⟩,
        ⟨⟨false,47859947061⟩,⟨false,47931558238⟩⟩, ⟨⟨true,4707914429⟩,⟨true,4698360040⟩⟩,
        ⟨⟨false,480328056⟩,⟨false,481556577⟩⟩, ⟨⟨true,50170060⟩,⟨true,50014846⟩⟩,
        ⟨⟨false,5301818⟩,⟨false,5321586⟩⟩, ⟨⟨true,571375⟩,⟨true,568468⟩⟩,
        ⟨⟨false,61422⟩,⟨false,62264⟩⟩, ⟨⟨true,7060⟩,⟨true,6442⟩⟩,
        ⟨⟨false,520⟩,⟨false,1102⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6350322942026⟩,⟨false,6351909865057⟩⟩,
        ⟨⟨true,505115081537⟩,⟨true,504622402118⟩⟩,
        ⟨⟨false,48101021887⟩,⟨false,48172755906⟩⟩, ⟨⟨true,4733045673⟩,⟨true,4723463973⟩⟩,
        ⟨⟨false,482989425⟩,⟨false,484222366⟩⟩, ⟨⟨true,50456184⟩,⟨true,50300337⟩⟩,
        ⟨⟨false,5332768⟩,⟨false,5352611⟩⟩, ⟨⟨true,574774⟩,⟨true,571856⟩⟩,
        ⟨⟨false,61787⟩,⟨false,62643⟩⟩, ⟨⟨true,7100⟩,⟨true,6489⟩⟩,
        ⟨⟨false,524⟩,⟨false,1108⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6373692528175⟩,⟨false,6375284921573⟩⟩, [
        ⟨⟨false,6349623517937⟩,⟨false,6351233649866⟩⟩,
        ⟨⟨true,501204419808⟩,⟨true,500710029781⟩⟩,
        ⟨⟨false,47963816151⟩,⟨false,48035611053⟩⟩, ⟨⟨true,4700936817⟩,⟨true,4691364744⟩⟩,
        ⟨⟨false,480798790⟩,⟨false,482028888⟩⟩, ⟨⟨true,50138190⟩,⟨true,49982799⟩⟩,
        ⟨⟨false,5303964⟩,⟨false,5323790⟩⟩, ⟨⟨true,571252⟩,⟨true,568296⟩⟩,
        ⟨⟨false,61408⟩,⟨false,62298⟩⟩, ⟨⟨true,7076⟩,⟨true,6410⟩⟩,
        ⟨⟨false,504⟩,⟨false,1134⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6373692528175⟩,⟨false,6375284921573⟩⟩,
        ⟨⟨true,503558660214⟩,⟨true,503064477033⟩⟩,
        ⟨⟨false,48205126991⟩,⟨false,48277044775⟩⟩, ⟨⟨true,4726052070⟩,⟨true,4716452675⟩⟩,
        ⟨⟨false,483461250⟩,⟨false,484695768⟩⟩, ⟨⟨true,50424239⟩,⟨true,50268218⟩⟩,
        ⟨⟨false,5334917⟩,⟨false,5354822⟩⟩, ⟨⟨true,574651⟩,⟨true,571682⟩⟩,
        ⟨⟨false,61773⟩,⟨false,62677⟩⟩, ⟨⟨true,7116⟩,⟨true,6457⟩⟩,
        ⟨⟨false,508⟩,⟨false,1140⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6389080581492⟩,⟨false,6390677244508⟩⟩, [
        ⟨⟨false,6364959796036⟩,⟨false,6366574252384⟩⟩,
        ⟨⟨true,499947908014⟩,⟨true,499452433527⟩⟩,
        ⟨⟨false,48067057462⟩,⟨false,48139008610⟩⟩, ⟨⟨true,4692429392⟩,⟨true,4682839035⟩⟩,
        ⟨⟨false,481501844⟩,⟨false,482733909⟩⟩, ⟨⟨true,50079943⟩,⟨true,49924311⟩⟩,
        ⟨⟨false,5308782⟩,⟨false,5328677⟩⟩, ⟨⟨true,570873⟩,⟨true,567867⟩⟩,
        ⟨⟨false,61418⟩,⟨false,62356⟩⟩, ⟨⟨true,7092⟩,⟨true,6378⟩⟩,
        ⟨⟨false,488⟩,⟨false,1166⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6389080581492⟩,⟨false,6390677244508⟩⟩,
        ⟨⟨true,502297881923⟩,⟨true,501802616107⟩⟩,
        ⟨⟨false,48308720889⟩,⟨false,48380794999⟩⟩, ⟨⟨true,4717515423⟩,⟨true,4707897719⟩⟩,
        ⟨⟨false,484166734⟩,⟨false,485403224⟩⟩, ⟨⟨true,50365790⟩,⟨true,50209527⟩⟩,
        ⟨⟨false,5339754⟩,⟨false,5359726⟩⟩, ⟨⟨true,574270⟩,⟨true,571251⟩⟩,
        ⟨⟨false,61783⟩,⟨false,62735⟩⟩, ⟨⟨true,7132⟩,⟨true,6425⟩⟩,
        ⟨⟨false,492⟩,⟨false,1172⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6399129051393⟩,⟨false,6400728941547⟩⟩, [
        ⟨⟨false,6374960638949⟩,⟨false,6376578361073⟩⟩,
        ⟨⟨true,498974574734⟩,⟨true,498478306122⟩⟩,
        ⟨⟨false,48161981025⟩,⟨false,48234060258⟩⟩, ⟨⟨true,4683152947⟩,⟨true,4673545010⟩⟩,
        ⟨⟨false,482410262⟩,⟨false,483644543⟩⟩, ⟨⟨true,49990822⟩,⟨true,49834883⟩⟩,
        ⟨⟨false,5317522⟩,⟨false,5337499⟩⟩, ⟨⟨true,570033⟩,⟨true,566973⟩⟩,
        ⟨⟨false,61479⟩,⟨false,62465⟩⟩, ⟨⟨true,7108⟩,⟨true,6346⟩⟩,
        ⟨⟨false,472⟩,⟨false,1198⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6399129051393⟩,⟨false,6400728941547⟩⟩,
        ⟨⟨true,501319894175⟩,⟨true,500823835589⟩⟩,
        ⟨⟨false,48404100250⟩,⟨false,48476302577⟩⟩, ⟨⟨true,4708194253⟩,⟨true,4698558931⟩⟩,
        ⟨⟨false,485079550⟩,⟨false,486318261⟩⟩, ⟨⟨true,50276238⟩,⟨true,50119663⟩⟩,
        ⟨⟨false,5348537⟩,⟨false,5368588⟩⟩, ⟨⟨true,573424⟩,⟨true,570355⟩⟩,
        ⟨⟨false,61844⟩,⟨false,62844⟩⟩, ⟨⟨true,7148⟩,⟨true,6393⟩⟩,
        ⟨⟨false,476⟩,⟨false,1204⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6405636335692⟩,⟨false,6407238602071⟩⟩, [
        ⟨⟨false,6381426566575⟩,⟨false,6383046690482⟩⟩,
        ⟨⟨true,498245334181⟩,⟨true,497748486462⟩⟩,
        ⟨⟨false,48244352928⟩,⟨false,48316534316⟩⟩, ⟨⟨true,4673834260⟩,⟨true,4664210309⟩⟩,
        ⟨⟨false,483466106⟩,⟨false,484702728⟩⟩, ⟨⟨true,49871023⟩,⟨true,49714724⟩⟩,
        ⟨⟨false,5331118⟩,⟨false,5351183⟩⟩, ⟨⟨true,568507⟩,⟨true,565392⟩⟩,
        ⟨⟨false,61633⟩,⟨false,62667⟩⟩, ⟨⟨true,7112⟩,⟨true,6302⟩⟩,
        ⟨⟨false,456⟩,⟨false,1230⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6405636335692⟩,⟨false,6407238602071⟩⟩,
        ⟨⟨true,500585974842⟩,⟨true,500089337956⟩⟩,
        ⟨⟨false,48487002284⟩,⟨false,48559306935⟩⟩, ⟨⟨true,4698815403⟩,⟨true,4689164021⟩⟩,
        ⟨⟨false,486142233⟩,⟨false,487383294⟩⟩, ⟨⟨true,50155661⟩,⟨true,49998726⟩⟩,
        ⟨⟨false,5362221⟩,⟨false,5382361⟩⟩, ⟨⟨true,571887⟩,⟨true,568766⟩⟩,
        ⟨⟨false,61998⟩,⟨false,63046⟩⟩, ⟨⟨true,7152⟩,⟨true,6349⟩⟩,
        ⟨⟨false,460⟩,⟨false,1236⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5149353119121⟩,⟨false,5155554320804⟩⟩, [
        ⟨⟨false,5118812272838⟩,⟨false,5125018386234⟩⟩,
        ⟨⟨true,558651466086⟩,⟨true,557546909732⟩⟩,
        ⟨⟨false,60810570197⟩,⟨false,60978431617⟩⟩, ⟨⟨true,6664929789⟩,⟨true,6641350105⟩⟩,
        ⟨⟨false,726284277⟩,⟨false,729444593⟩⟩, ⟨⟨true,79939067⟩,⟨true,79528418⟩⟩,
        ⟨⟨false,8719559⟩,⟨false,8771794⟩⟩, ⟨⟨true,963778⟩,⟨true,957212⟩⟩,
        ⟨⟨false,105194⟩,⟨false,106041⟩⟩, ⟨⟨true,11699⟩,⟨true,11556⟩⟩,
        ⟨⟨false,1248⟩,⟨false,1313⟩⟩, ⟨⟨true,168⟩,⟨true,114⟩⟩], [
        ⟨⟨false,5149353119121⟩,⟨false,5155554320804⟩⟩,
        ⟨⟨true,561989064795⟩,⟨true,560882415366⟩⟩,
        ⟨⟨false,61175336984⟩,⟨false,61343718711⟩⟩, ⟨⟨true,6704961526⟩,⟨true,6681292525⟩⟩,
        ⟨⟨false,730663637⟩,⟨false,733837343⟩⟩, ⟨⟨true,80421705⟩,⟨true,80009186⟩⟩,
        ⟨⟨false,8772405⟩,⟨false,8824889⟩⟩, ⟨⟨true,969623⟩,⟨true,963030⟩⟩,
        ⟨⟨false,105837⟩,⟨false,106687⟩⟩, ⟨⟨true,11769⟩,⟨true,11627⟩⟩,
        ⟨⟨false,1256⟩,⟨false,1324⟩⟩, ⟨⟨true,168⟩,⟨true,115⟩⟩, ⟨⟨true,11⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8418709738465⟩,⟨false,8428362081856⟩⟩, [
        ⟨⟨false,8373428530141⟩,⟨false,8383091914031⟩⟩,
        ⟨⟨true,868119592935⟩,⟨true,866428332511⟩⟩,
        ⟨⟨false,90177832212⟩,⟨false,90426465650⟩⟩, ⟨⟨true,9472124241⟩,⟨true,9438432184⟩⟩,
        ⟨⟨false,993158096⟩,⟨false,997517862⟩⟩, ⟨⟨true,105583150⟩,⟨true,105035050⟩⟩,
        ⟨⟨false,11161475⟩,⟨false,11229117⟩⟩, ⟨⟨true,1199655⟩,⟨true,1191368⟩⟩,
        ⟨⟨false,127666⟩,⟨false,128735⟩⟩, ⟨⟨true,13908⟩,⟨true,13697⟩⟩,
        ⟨⟨false,1432⟩,⟨false,1548⟩⟩, ⟨⟨true,214⟩,⟨true,109⟩⟩], [
        ⟨⟨false,8418709738465⟩,⟨false,8428362081856⟩⟩,
        ⟨⟨true,872861774829⟩,⟨true,871167792902⟩⟩,
        ⟨⟨false,90676553446⟩,⟨false,90925884644⟩⟩, ⟨⟨true,9524987222⟩,⟨true,9491177493⟩⟩,
        ⟨⟨false,998763180⟩,⟨false,1003140154⟩⟩, ⟨⟨true,106183807⟩,⟨true,105633359⟩⟩,
        ⟨⟨false,11225608⟩,⟨false,11293555⟩⟩, ⟨⟨true,1206593⟩,⟨true,1198271⟩⟩,
        ⟨⟨false,128417⟩,⟨false,129484⟩⟩, ⟨⟨true,13986⟩,⟨true,13775⟩⟩,
        ⟨⟨false,1440⟩,⟨false,1560⟩⟩, ⟨⟨true,214⟩,⟨true,110⟩⟩, ⟨⟨true,27⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10476990597269⟩,⟨false,10488509814290⟩⟩, [
        ⟨⟨false,10424971347421⟩,⟨false,10436506393870⟩⟩,
        ⟨⟨true,1034207954490⟩,⟨true,1032210952312⟩⟩,
        ⟨⟨false,103608094774⟩,⟨false,103894261209⟩⟩,
        ⟨⟨true,10566915908⟩,⟨true,10529118682⟩⟩, ⟨⟨false,1081948349⟩,⟨false,1086730078⟩⟩,
        ⟨⟨true,112870225⟩,⟨true,112280368⟩⟩, ⟨⟨false,11754050⟩,⟨false,11825745⟩⟩,
        ⟨⟨true,1248630⟩,⟨true,1239926⟩⟩, ⟨⟨false,131634⟩,⟨false,132785⟩⟩,
        ⟨⟨true,14264⟩,⟨true,14001⟩⟩, ⟨⟨false,1433⟩,⟨false,1601⟩⟩, ⟨⟨true,246⟩,⟨true,93⟩⟩], [
        ⟨⟨false,10476990597269⟩,⟨false,10488509814290⟩⟩,
        ⟨⟨true,1039497484903⟩,⟨true,1037497620197⟩⟩,
        ⟨⟨false,104151363216⟩,⟨false,104438282845⟩⟩,
        ⟨⟨true,10623422170⟩,⟨true,10585499091⟩⟩, ⟨⟨false,1087850750⟩,⟨false,1092650652⟩⟩,
        ⟨⟨true,113495363⟩,⟨true,112903047⟩⟩, ⟨⟨false,11820183⟩,⟨false,11892193⟩⟩,
        ⟨⟨true,1255732⟩,⟨true,1246995⟩⟩, ⟨⟨false,132399⟩,⟨false,133547⟩⟩,
        ⟨⟨true,14343⟩,⟨true,14080⟩⟩, ⟨⟨false,1441⟩,⟨false,1613⟩⟩, ⟨⟨true,246⟩,⟨true,94⟩⟩,
        ⟨⟨true,43⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11761921258657⟩,⟨false,11774415068255⟩⟩, [
        ⟨⟨false,11707036479718⟩,⟨false,11719549203279⟩⟩,
        ⟨⟨true,1119789481373⟩,⟨true,1117635703115⟩⟩,
        ⟨⟨false,109321210987⟩,⟨false,109624140823⟩⟩,
        ⟨⟨true,10951953499⟩,⟨true,10912599427⟩⟩, ⟨⟨false,1107780148⟩,⟨false,1112696552⟩⟩,
        ⟨⟨true,114627473⟩,⟨true,114026423⟩⟩, ⟨⟨false,11872448⟩,⟨false,11945078⟩⟩,
        ⟨⟨true,1256778⟩,⟨true,1247962⟩⟩, ⟨⟨false,132160⟩,⟨false,133364⟩⟩,
        ⟨⟨true,14326⟩,⟨true,14014⟩⟩, ⟨⟨false,1417⟩,⟨false,1633⟩⟩, ⟨⟨true,278⟩,⟨true,77⟩⟩], [
        ⟨⟨false,11761921258657⟩,⟨false,11774415068255⟩⟩,
        ⟨⟨true,1125271365006⟩,⟨true,1123114714546⟩⟩,
        ⟨⟨false,109877436040⟩,⟨false,110181134650⟩⟩,
        ⟨⟨true,11009337640⟩,⟨true,10969855625⟩⟩, ⟨⟨false,1113741950⟩,⟨false,1118676731⟩⟩,
        ⟨⟨true,115256670⟩,⟨true,114653142⟩⟩, ⟨⟨false,11938859⟩,⟨false,12011804⟩⟩,
        ⟨⟨true,1263899⟩,⟨true,1255051⟩⟩, ⟨⟨false,132925⟩,⟨false,134126⟩⟩,
        ⟨⟨true,14406⟩,⟨true,14093⟩⟩, ⟨⟨false,1425⟩,⟨false,1645⟩⟩, ⟨⟨true,278⟩,⟨true,78⟩⟩,
        ⟨⟨true,59⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12557324701308⟩,⟨false,12570303722871⟩⟩, [
        ⟨⟨false,12501340574724⟩,⟨false,12514340221514⟩⟩,
        ⟨⟨true,1161467607891⟩,⟨true,1159234609343⟩⟩,
        ⟨⟨false,111513096619⟩,⟨false,111823118989⟩⟩,
        ⟨⟨true,11068663612⟩,⟨true,11028774213⟩⟩, ⟨⟨false,1113972649⟩,⟨false,1118926366⟩⟩,
        ⟨⟨true,114961848⟩,⟨true,114358281⟩⟩, ⟨⟨false,11890311⟩,⟨false,11963134⟩⟩,
        ⟨⟨true,1257780⟩,⟨true,1248906⟩⟩, ⟨⟨false,132188⟩,⟨false,133441⟩⟩,
        ⟨⟨true,14358⟩,⟨true,13998⟩⟩, ⟨⟨false,1401⟩,⟨false,1665⟩⟩, ⟨⟨true,310⟩,⟨true,61⟩⟩], [
        ⟨⟨false,12557324701308⟩,⟨false,12570303722871⟩⟩,
        ⟨⟨true,1167007749108⟩,⟨true,1164771888720⟩⟩,
        ⟨⟨false,112072427563⟩,⟨false,112383222553⟩⟩,
        ⟨⟨true,11126214655⟩,⟨true,11086196866⟩⟩, ⟨⟨false,1119943416⟩,⟨false,1124915554⟩⟩,
        ⟨⟨true,115591534⟩,⟨true,114985485⟩⟩, ⟨⟨false,11956749⟩,⟨false,12029887⟩⟩,
        ⟨⟨true,1264902⟩,⟨true,1255996⟩⟩, ⟨⟨false,132953⟩,⟨false,134203⟩⟩,
        ⟨⟨true,14438⟩,⟨true,14077⟩⟩, ⟨⟨false,1409⟩,⟨false,1677⟩⟩, ⟨⟨true,310⟩,⟨true,62⟩⟩,
        ⟨⟨true,75⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13045558629330⟩,⟨false,13058763034284⟩⟩, [
        ⟨⟨false,12989216304579⟩,⟨false,13002442148029⟩⟩,
        ⟨⟨true,1180062115067⟩,⟨true,1177789411174⟩⟩,
        ⟨⟨false,112227019883⟩,⟨false,112539814653⟩⟩,
        ⟨⟨true,11096595169⟩,⟨true,11056547589⟩⟩, ⟨⟨false,1115064278⟩,⟨false,1120026298⟩⟩,
        ⟨⟨true,115005595⟩,⟨true,114401583⟩⟩, ⟨⟨false,11892023⟩,⟨false,11964908⟩⟩,
        ⟨⟨true,1257874⟩,⟨true,1248952⟩⟩, ⟨⟨false,132172⟩,⟨false,133473⟩⟩,
        ⟨⟨true,14390⟩,⟨true,13982⟩⟩, ⟨⟨false,1385⟩,⟨false,1697⟩⟩, ⟨⟨true,342⟩,⟨true,45⟩⟩], [
        ⟨⟨false,13045558629330⟩,⟨false,13058763034284⟩⟩,
        ⟨⟨true,1185616184908⟩,⟨true,1183340625197⟩⟩,
        ⟨⟨false,112786898528⟩,⟨false,113100466725⟩⟩,
        ⟨⟨true,11154168017⟩,⟨true,11113991977⟩⟩, ⟨⟨false,1121035919⟩,⟨false,1126016359⟩⟩,
        ⟨⟨true,115635318⟩,⟨true,115028823⟩⟩, ⟨⟨false,11958462⟩,⟨false,12031664⟩⟩,
        ⟨⟨true,1264996⟩,⟨true,1256042⟩⟩, ⟨⟨false,132937⟩,⟨false,134235⟩⟩,
        ⟨⟨true,14470⟩,⟨true,14061⟩⟩, ⟨⟨false,1393⟩,⟨false,1709⟩⟩, ⟨⟨true,342⟩,⟨true,46⟩⟩,
        ⟨⟨true,91⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13342726026150⟩,⟨false,13356023536230⟩⟩, [
        ⟨⟨false,13286297945867⟩,⟨false,13299617201971⟩⟩,
        ⟨⟨true,1187096738771⟩,⟨true,1184804053433⟩⟩,
        ⟨⟨false,112397726304⟩,⟨false,112711460610⟩⟩,
        ⟨⟨true,11100897255⟩,⟨true,11060814305⟩⟩, ⟨⟨false,1115173392⟩,⟨false,1120136668⟩⟩,
        ⟨⟨true,115008500⟩,⟨true,114404409⟩⟩, ⟨⟨false,11892077⟩,⟨false,11965010⟩⟩,
        ⟨⟨true,1257906⟩,⟨true,1248936⟩⟩, ⟨⟨false,132156⟩,⟨false,133505⟩⟩,
        ⟨⟨true,14422⟩,⟨true,13966⟩⟩, ⟨⟨false,1369⟩,⟨false,1729⟩⟩, ⟨⟨true,374⟩,⟨true,29⟩⟩], [
        ⟨⟨false,13342726026150⟩,⟨false,13356023536230⟩⟩,
        ⟨⟨true,1192652950438⟩,⟨true,1190357410726⟩⟩,
        ⟨⟨false,112957659762⟩,⟨false,113272167628⟩⟩,
        ⟨⟨true,11158471540⟩,⟨true,11118260123⟩⟩, ⟨⟨false,1121145071⟩,⟨false,1126126766⟩⟩,
        ⟨⟨true,115638225⟩,⟨true,115031651⟩⟩, ⟨⟨false,11958516⟩,⟨false,12031766⟩⟩,
        ⟨⟨true,1265028⟩,⟨true,1256026⟩⟩, ⟨⟨false,132921⟩,⟨false,134267⟩⟩,
        ⟨⟨true,14502⟩,⟨true,14045⟩⟩, ⟨⟨false,1377⟩,⟨false,1741⟩⟩, ⟨⟨true,374⟩,⟨true,30⟩⟩,
        ⟨⟨true,107⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13522078378604⟩,⟨false,13535405491894⟩⟩, [
        ⟨⟨false,13465641218788⟩,⟨false,13478990141224⟩⟩,
        ⟨⟨true,1188741193965⟩,⟨true,1186438216408⟩⟩,
        ⟨⟨false,112415714627⟩,⟨false,112729662817⟩⟩,
        ⟨⟨true,11101119158⟩,⟨true,11061032313⟩⟩, ⟨⟨false,1115176166⟩,⟨false,1120139548⟩⟩,
        ⟨⟨true,115008566⟩,⟨true,114404425⟩⟩, ⟨⟨false,11892061⟩,⟨false,11965042⟩⟩,
        ⟨⟨true,1257938⟩,⟨true,1248920⟩⟩, ⟨⟨false,132140⟩,⟨false,133537⟩⟩,
        ⟨⟨true,14454⟩,⟨true,13950⟩⟩, ⟨⟨false,1353⟩,⟨false,1761⟩⟩, ⟨⟨true,406⟩,⟨true,13⟩⟩], [
        ⟨⟨false,13522078378604⟩,⟨false,13535405491894⟩⟩,
        ⟨⟨true,1194297515618⟩,⟨true,1191991683675⟩⟩,
        ⟨⟨false,112975649495⟩,⟨false,113290371255⟩⟩,
        ⟨⟨true,11158693464⟩,⟨true,11118478151⟩⟩, ⟨⟨false,1121147845⟩,⟨false,1126129646⟩⟩,
        ⟨⟨true,115638291⟩,⟨true,115031667⟩⟩, ⟨⟨false,11958500⟩,⟨false,12031798⟩⟩,
        ⟨⟨true,1265060⟩,⟨true,1256010⟩⟩, ⟨⟨false,132905⟩,⟨false,134299⟩⟩,
        ⟨⟨true,14534⟩,⟨true,14029⟩⟩, ⟨⟨false,1361⟩,⟨false,1773⟩⟩, ⟨⟨true,406⟩,⟨true,14⟩⟩,
        ⟨⟨true,123⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13629407000687⟩,⟨false,13642750829434⟩⟩, [
        ⟨⟨false,13572967297678⟩,⟨false,13586332961664⟩⟩,
        ⟨⟨true,1188160113071⟩,⟨true,1185851170852⟩⟩,
        ⟨⟨false,112420738595⟩,⟨false,112734759209⟩⟩,
        ⟨⟨true,11101070224⟩,⟨true,11060982343⟩⟩, ⟨⟨false,1115176661⟩,⟨false,1120140101⟩⟩,
        ⟨⟨true,115008581⟩,⟨true,114404392⟩⟩, ⟨⟨false,11892045⟩,⟨false,11965074⟩⟩,
        ⟨⟨true,1257955⟩,⟨true,1248889⟩⟩, ⟨⟨false,132124⟩,⟨false,133569⟩⟩,
        ⟨⟨true,14471⟩,⟨true,13919⟩⟩, ⟨⟨false,1337⟩,⟨false,1793⟩⟩, ⟨⟨true,423⟩,⟨false,18⟩⟩], [
        ⟨⟨false,13629407000687⟩,⟨false,13642750829434⟩⟩,
        ⟨⟨true,1193716409884⟩,⟨true,1191404613505⟩⟩,
        ⟨⟨false,112980673723⟩,⟨false,113295467907⟩⟩,
        ⟨⟨true,11158644527⟩,⟨true,11118428177⟩⟩, ⟨⟨false,1121148340⟩,⟨false,1126130199⟩⟩,
        ⟨⟨true,115638306⟩,⟨true,115031634⟩⟩, ⟨⟨false,11958484⟩,⟨false,12031830⟩⟩,
        ⟨⟨true,1265077⟩,⟨true,1255979⟩⟩, ⟨⟨false,132889⟩,⟨false,134331⟩⟩,
        ⟨⟨true,14551⟩,⟨true,13998⟩⟩, ⟨⟨false,1345⟩,⟨false,1805⟩⟩, ⟨⟨true,423⟩,⟨false,17⟩⟩,
        ⟨⟨true,139⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13693089540838⟩,⟨false,13706453363493⟩⟩, [
        ⟨⟨false,13636636372128⟩,⟨false,13650022098027⟩⟩,
        ⟨⟨true,1186882033005⟩,⟨true,1184569101951⟩⟩,
        ⟨⟨false,112447523969⟩,⟨false,112761694040⟩⟩,
        ⟨⟨true,11100486475⟩,⟨true,11060393744⟩⟩, ⟨⟨false,1115189813⟩,⟨false,1120153435⟩⟩,
        ⟨⟨true,115008297⟩,⟨true,114404060⟩⟩, ⟨⟨false,11892031⟩,⟨false,11965108⟩⟩,
        ⟨⟨true,1257971⟩,⟨true,1248857⟩⟩, ⟨⟨false,132108⟩,⟨false,133601⟩⟩,
        ⟨⟨true,14487⟩,⟨true,13887⟩⟩, ⟨⟨false,1321⟩,⟨false,1825⟩⟩, ⟨⟨true,439⟩,⟨false,50⟩⟩], [
        ⟨⟨false,13693089540838⟩,⟨false,13706453363493⟩⟩,
        ⟨⟨true,1192438036305⟩,⟨true,1190122251869⟩⟩,
        ⟨⟨false,113007465718⟩,⟨false,113322409360⟩⟩,
        ⟨⟨true,11158060625⟩,⟨true,11117839423⟩⟩, ⟨⟨false,1121161494⟩,⟨false,1126143534⟩⟩,
        ⟨⟨true,115638022⟩,⟨true,115031302⟩⟩, ⟨⟨false,11958470⟩,⟨false,12031864⟩⟩,
        ⟨⟨true,1265093⟩,⟨true,1255947⟩⟩, ⟨⟨false,132873⟩,⟨false,134363⟩⟩,
        ⟨⟨true,14567⟩,⟨true,13966⟩⟩, ⟨⟨false,1329⟩,⟨false,1837⟩⟩, ⟨⟨true,439⟩,⟨false,49⟩⟩,
        ⟨⟨true,155⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13730557234350⟩,⟨false,13743938915878⟩⟩, [
        ⟨⟨false,13674080955963⟩,⟨false,13687484610390⟩⟩,
        ⟨⟨true,1185578510191⟩,⟨true,1183262794783⟩⟩,
        ⟨⟨false,112493570634⟩,⟨false,112807916746⟩⟩,
        ⟨⟨true,11098836332⟩,⟨true,11058734662⟩⟩, ⟨⟨false,1115249746⟩,⟨false,1120213833⟩⟩,
        ⟨⟨true,115006115⟩,⟨true,114401811⟩⟩, ⟨⟨false,11892088⟩,⟨false,11965213⟩⟩,
        ⟨⟨true,1257987⟩,⟨true,1248825⟩⟩, ⟨⟨false,132092⟩,⟨false,133633⟩⟩,
        ⟨⟨true,14503⟩,⟨true,13855⟩⟩, ⟨⟨false,1305⟩,⟨false,1857⟩⟩, ⟨⟨true,455⟩,⟨false,82⟩⟩], [
        ⟨⟨false,13730557234350⟩,⟨false,13743938915878⟩⟩,
        ⟨⟨true,1191133685391⟩,⟨true,1188815117639⟩⟩,
        ⟨⟨false,113053542474⟩,⟨false,113368662159⟩⟩,
        ⟨⟨true,11156409371⟩,⟨true,11116179230⟩⟩, ⟨⟨false,1121221471⟩,⟨false,1126203974⟩⟩,
        ⟨⟨true,115635838⟩,⟨true,115029051⟩⟩, ⟨⟨false,11958527⟩,⟨false,12031969⟩⟩,
        ⟨⟨true,1265109⟩,⟨true,1255915⟩⟩, ⟨⟨false,132857⟩,⟨false,134395⟩⟩,
        ⟨⟨true,14583⟩,⟨true,13934⟩⟩, ⟨⟨false,1313⟩,⟨false,1869⟩⟩, ⟨⟨true,455⟩,⟨false,81⟩⟩,
        ⟨⟨true,171⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13752415982955⟩,⟨false,13765811737111⟩⟩, [
        ⟨⟨false,13695912536704⟩,⟨false,13709330318307⟩⟩,
        ⟨⟨true,1184495044979⟩,⟨true,1182177343780⟩⟩,
        ⟨⟨false,112547732230⟩,⟨false,112862248205⟩⟩,
        ⟨⟨true,11096109025⟩,⟨true,11055995391⟩⟩, ⟨⟨false,1115388048⟩,⟨false,1120352948⟩⟩,
        ⟨⟨true,114999074⟩,⟨true,114394674⟩⟩, ⟨⟨false,11892427⟩,⟨false,11965603⟩⟩,
        ⟨⟨true,1257993⟩,⟨true,1248783⟩⟩, ⟨⟨false,132076⟩,⟨false,133665⟩⟩,
        ⟨⟨true,14519⟩,⟨true,13823⟩⟩, ⟨⟨false,1289⟩,⟨false,1889⟩⟩, ⟨⟨true,471⟩,⟨false,114⟩⟩], [
        ⟨⟨false,13752415982955⟩,⟨false,13765811737111⟩⟩,
        ⟨⟨true,1190048852198⟩,⟨true,1187728299562⟩⟩,
        ⟨⟨false,113107773450⟩,⟨false,113423063037⟩⟩,
        ⟨⟨true,11153678519⟩,⟨true,11113436412⟩⟩, ⟨⟨false,1121359958⟩,⟨false,1126343275⟩⟩,
        ⟨⟨true,115628786⟩,⟨true,115021905⟩⟩, ⟨⟨false,11958867⟩,⟨false,12032359⟩⟩,
        ⟨⟨true,1265115⟩,⟨true,1255873⟩⟩, ⟨⟨false,132841⟩,⟨false,134427⟩⟩,
        ⟨⟨true,14599⟩,⟨true,13902⟩⟩, ⟨⟨false,1297⟩,⟨false,1901⟩⟩, ⟨⟨true,471⟩,⟨false,113⟩⟩,
        ⟨⟨true,187⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13765061173730⟩,⟨false,13778467239009⟩⟩, [
        ⟨⟨false,13708531264488⟩,⟨false,13721959393301⟩⟩,
        ⟨⟨true,1183680869617⟩,⟨true,1181361724844⟩⟩,
        ⟨⟨false,112600491323⟩,⟨false,112915156392⟩⟩,
        ⟨⟨true,11092675220⟩,⟨true,11052548278⟩⟩, ⟨⟨false,1115612494⟩,⟨false,1120578527⟩⟩,
        ⟨⟨true,114984362⟩,⟨true,114379829⟩⟩, ⟨⟨false,11893375⟩,⟨false,11966604⟩⟩,
        ⟨⟨true,1257952⟩,⟨true,1248694⟩⟩, ⟨⟨false,132060⟩,⟨false,133697⟩⟩,
        ⟨⟨true,14535⟩,⟨true,13791⟩⟩, ⟨⟨false,1273⟩,⟨false,1921⟩⟩, ⟨⟨true,487⟩,⟨false,146⟩⟩], [
        ⟨⟨false,13765061173730⟩,⟨false,13778467239009⟩⟩,
        ⟨⟨true,1189232954464⟩,⟨true,1186910958852⟩⟩,
        ⟨⟨false,113160645132⟩,⟨false,113476083896⟩⟩,
        ⟨⟨true,11150237322⟩,⟨true,11109981895⟩⟩, ⟨⟨false,1121584894⟩,⟨false,1126569341⟩⟩,
        ⟨⟨true,115614042⟩,⟨true,115007026⟩⟩, ⟨⟨false,11959816⟩,⟨false,12033363⟩⟩,
        ⟨⟨true,1265074⟩,⟨true,1255784⟩⟩, ⟨⟨false,132825⟩,⟨false,134459⟩⟩,
        ⟨⟨true,14615⟩,⟨true,13870⟩⟩, ⟨⟨false,1281⟩,⟨false,1933⟩⟩, ⟨⟨true,487⟩,⟨false,145⟩⟩,
        ⟨⟨true,203⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13772314834301⟩,⟨false,13785728091656⟩⟩, [
        ⟨⟨false,13715761937093⟩,⟨false,13729197278326⟩⟩,
        ⟨⟨true,1183106102946⟩,⟨true,1180785912478⟩⟩,
        ⟨⟨false,112646311595⟩,⟨false,112961100009⟩⟩,
        ⟨⟨true,11089011852⟩,⟨true,11048871687⟩⟩, ⟨⟨false,1115906226⟩,⟨false,1120873609⟩⟩,
        ⟨⟨true,114960761⟩,⟨true,114356056⟩⟩, ⟨⟨false,11895256⟩,⟨false,11968544⟩⟩,
        ⟨⟨true,1257821⟩,⟨true,1248515⟩⟩, ⟨⟨false,132047⟩,⟨false,133732⟩⟩,
        ⟨⟨true,14551⟩,⟨true,13759⟩⟩, ⟨⟨false,1257⟩,⟨false,1953⟩⟩, ⟨⟨true,503⟩,⟨false,178⟩⟩], [
        ⟨⟨false,13772314834301⟩,⟨false,13785728091656⟩⟩,
        ⟨⟨true,1188656349825⟩,⟨true,1186333308554⟩⟩,
        ⟨⟨false,113206612773⟩,⟨false,113522175027⟩⟩,
        ⟨⟨true,11146562102⟩,⟨true,11106293430⟩⟩, ⟨⟨false,1121879582⟩,⟨false,1126865382⟩⟩,
        ⟨⟨true,115590363⟩,⟨true,114983176⟩⟩, ⟨⟨false,11961703⟩,⟨false,12035311⟩⟩,
        ⟨⟨true,1264943⟩,⟨true,1255605⟩⟩, ⟨⟨false,132812⟩,⟨false,134494⟩⟩,
        ⟨⟨true,14631⟩,⟨true,13838⟩⟩, ⟨⟨false,1265⟩,⟨false,1965⟩⟩, ⟨⟨true,503⟩,⟨false,177⟩⟩,
        ⟨⟨true,219⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13776440754507⟩,⟨false,13789858847749⟩⟩, [
        ⟨⟨false,13719869394682⟩,⟨false,13733309581042⟩⟩,
        ⟨⟨true,1182717805674⟩,⟨true,1180396871872⟩⟩,
        ⟨⟨false,112683095204⟩,⟨false,112997981759⟩⟩,
        ⟨⟨true,11085520166⟩,⟨true,11045367816⟩⟩, ⟨⟨false,1116238354⟩,⟨false,1121207193⟩⟩,
        ⟨⟨true,114929122⟩,⟨true,114324210⟩⟩, ⟨⟨false,11898256⟩,⟨false,11971608⟩⟩,
        ⟨⟨true,1257556⟩,⟨true,1248200⟩⟩, ⟨⟨false,132051⟩,⟨false,133785⟩⟩,
        ⟨⟨true,14567⟩,⟨true,13727⟩⟩, ⟨⟨false,1241⟩,⟨false,1985⟩⟩, ⟨⟨true,519⟩,⟨false,210⟩⟩], [
        ⟨⟨false,13776440754507⟩,⟨false,13789858847749⟩⟩,
        ⟨⟨true,1188266299923⟩,⟨true,1185942514854⟩⟩,
        ⟨⟨false,113243563104⟩,⟨false,113559223675⟩⟩,
        ⟨⟨true,11143054526⟩,⟨true,11102773641⟩⟩, ⟨⟨false,1122213231⟩,⟨false,1127200487⟩⟩,
        ⟨⟨true,115558578⟩,⟨true,114951187⟩⟩, ⟨⟨false,11964718⟩,⟨false,12038389⟩⟩,
        ⟨⟨true,1264676⟩,⟨true,1255288⟩⟩, ⟨⟨false,132816⟩,⟨false,134547⟩⟩,
        ⟨⟨true,14647⟩,⟨true,13806⟩⟩, ⟨⟨false,1249⟩,⟨false,1997⟩⟩, ⟨⟨true,519⟩,⟨false,209⟩⟩,
        ⟨⟨true,235⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13778767860527⟩,⟨false,13792189111928⟩⟩, [
        ⟨⟨false,13722182510030⟩,⟨false,13735625856895⟩⟩,
        ⟨⟨true,1182464162447⟩,⟨true,1180142711511⟩⟩,
        ⟨⟨false,112710951542⟩,⟨false,113025913993⟩⟩,
        ⟨⟨true,11082456124⟩,⟨true,11042293186⟩⟩, ⟨⟨false,1116575892⟩,⟨false,1121546178⟩⟩,
        ⟨⟨true,114891898⟩,⟨true,114286758⟩⟩, ⟨⟨false,11902347⟩,⟨false,11975773⟩⟩,
        ⟨⟨true,1257124⟩,⟨true,1247718⟩⟩, ⟨⟨false,132076⟩,⟨false,133859⟩⟩,
        ⟨⟨true,14583⟩,⟨true,13695⟩⟩, ⟨⟨false,1225⟩,⟨false,2017⟩⟩, ⟨⟨true,535⟩,⟨false,242⟩⟩], [
        ⟨⟨false,13778767860527⟩,⟨false,13792189111928⟩⟩,
        ⟨⟨true,1188011117757⟩,⟨true,1185686814745⟩⟩,
        ⟨⟨false,113271588983⟩,⟨false,113587325661⟩⟩,
        ⟨⟨true,11139971776⟩,⟨true,11099680268⟩⟩, ⟨⟨false,1122552840⟩,⟨false,1127541547⟩⟩,
        ⟨⟨true,115521127⟩,⟨true,114913506⟩⟩, ⟨⟨false,11968836⟩,⟨false,12042576⟩⟩,
        ⟨⟨true,1264242⟩,⟨true,1254802⟩⟩, ⟨⟨false,132842⟩,⟨false,134621⟩⟩,
        ⟨⟨true,14663⟩,⟨true,13774⟩⟩, ⟨⟨false,1233⟩,⟨false,2029⟩⟩, ⟨⟨true,535⟩,⟨false,241⟩⟩,
        ⟨⟨true,251⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,520304609572⟩,⟨false,530121677678⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,520304609572⟩,⟨false,530121677678⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z82B1
