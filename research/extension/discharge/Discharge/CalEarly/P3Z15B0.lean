import Discharge.CalEarly.P3Z15D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z15B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z15D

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

private def midA : Iv := ⟨⟨false,22395690992229⟩,⟨false,22397730470475⟩⟩
private def halfA : Iv := ⟨⟨false,4006145975853⟩,⟨false,4006209369218⟩⟩
private def midB : Iv := ⟨⟨false,30586946098250⟩,⟨false,30587997534055⟩⟩
private def halfB : Iv := ⟨⟨false,4184057694361⟩,⟨false,4185109130166⟩⟩
private def midDiff : Iv := ⟨⟨true,8191255106023⟩,⟨true,8190267063577⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133250721209⟩,⟨true,4133198472929⟩⟩,
    ⟨⟨false,131917747860⟩,⟨false,131918677149⟩⟩, ⟨⟨false,1166863542⟩,⟨false,1166954469⟩⟩,
    ⟨⟨true,13629694⟩,⟨true,13629559⟩⟩, ⟨⟨true,1035573⟩,⟨true,1035480⟩⟩,
    ⟨⟨false,10996⟩,⟨false,11001⟩⟩, ⟨⟨false,1335⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133195297392⟩,⟨false,4133253932796⟩⟩,
    ⟨⟨false,133186876562⟩,⟨false,133222906907⟩⟩, ⟨⟨false,1481321684⟩,⟨false,1481995114⟩⟩,
    ⟨⟨true,12911230⟩,⟨true,12898319⟩⟩, ⟨⟨true,1355491⟩,⟨true,1354195⟩⟩,
    ⟨⟨false,6193⟩,⟨false,6218⟩⟩, ⟨⟨false,2126⟩,⟨false,2134⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1766002656635⟩,⟨false,1766580595039⟩⟩, [
        ⟨⟨false,1754938710628⟩,⟨false,1755521862505⟩⟩,
        ⟨⟨true,196685132941⟩,⟨true,196529680247⟩⟩,
        ⟨⟨false,22039001298⟩,⟨false,22066768035⟩⟩, ⟨⟨true,2479150868⟩,⟨true,2474846848⟩⟩,
        ⟨⟨false,278286126⟩,⟨false,278906372⟩⟩, ⟨⟨true,31419456⟩,⟨true,31333919⟩⟩,
        ⟨⟨false,3532716⟩,⟨false,3544196⟩⟩, ⟨⟨true,400331⟩,⟨true,398798⟩⟩,
        ⟨⟨false,45066⟩,⟨false,45291⟩⟩, ⟨⟨true,5151⟩,⟨true,5078⟩⟩,
        ⟨⟨false,556⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1766002656635⟩,⟨false,1766580595039⟩⟩,
        ⟨⟨true,197927567579⟩,⟨true,197772104530⟩⟩,
        ⟨⟨false,22178707813⟩,⟨false,22206544126⟩⟩, ⟨⟨true,2494897103⟩,⟨true,2490577384⟩⟩,
        ⟨⟨false,280059672⟩,⟨false,280682595⟩⟩, ⟨⟨true,31620083⟩,⟨true,31534139⟩⟩,
        ⟨⟨false,3555348⟩,⟨false,3566886⟩⟩, ⟨⟨true,402901⟩,⟨true,401358⟩⟩,
        ⟨⟨false,45353⟩,⟨false,45581⟩⟩, ⟨⟨true,5183⟩,⟨true,5112⟩⟩,
        ⟨⟨false,557⟩,⟨false,608⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3057677415904⟩,⟨false,3058629059334⟩⟩, [
        ⟨⟨false,3040474397620⟩,⟨false,3041435070157⟩⟩,
        ⟨⟨true,322094632999⟩,⟨true,321836407406⟩⟩,
        ⟨⟨false,34275596120⟩,⟨false,34320004898⟩⟩, ⟨⟨true,3678552562⟩,⟨true,3671958027⟩⟩,
        ⟨⟨false,395609954⟩,⟨false,396521231⟩⟩, ⟨⟨true,42973462⟩,⟨true,42852632⟩⟩,
        ⟨⟨false,4665561⟩,⟨false,4681216⟩⟩, ⟨⟨true,512431⟩,⟨true,510387⟩⟩,
        ⟨⟨false,56059⟩,⟨false,56378⟩⟩, ⟨⟨true,6270⟩,⟨true,6143⟩⟩,
        ⟨⟨false,639⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3057677415904⟩,⟨false,3058629059334⟩⟩,
        ⟨⟨true,323937619779⟩,⟨true,323679424291⟩⟩,
        ⟨⟨false,34474164651⟩,⟨false,34518672440⟩⟩, ⟨⟨true,3700084101⟩,⟨true,3693467616⟩⟩,
        ⟨⟨false,397951877⟩,⟨false,398866776⟩⟩, ⟨⟨true,43230214⟩,⟨true,43108847⟩⟩,
        ⟨⟨false,4693720⟩,⟨false,4709448⟩⟩, ⟨⟨true,515550⟩,⟨true,513494⟩⟩,
        ⟨⟨false,56400⟩,⟨false,56724⟩⟩, ⟨⟨true,6306⟩,⟨true,6182⟩⟩,
        ⟨⟨false,641⟩,⟨false,741⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3994622092230⟩,⟨false,3995809307095⟩⟩, [
        ⟨⟨false,3974193628827⟩,⟨false,3975392489138⟩⟩,
        ⟨⟨true,399560783829⟩,⟨true,399234923610⟩⟩,
        ⟨⟨false,40707793385⟩,⟨false,40761919563⟩⟩, ⟨⟨true,4215610471⟩,⟨true,4207855187⟩⟩,
        ⟨⟨false,440369000⟩,⟨false,441407404⟩⟩, ⟨⟨true,46734173⟩,⟨true,46600076⟩⟩,
        ⟨⟨false,4980050⟩,⟨false,4997071⟩⟩, ⟨⟨true,539034⟩,⟨true,536828⟩⟩,
        ⟨⟨false,58265⟩,⟨false,58646⟩⟩, ⟨⟨true,6483⟩,⟨true,6306⟩⟩,
        ⟨⟨false,630⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3994622092230⟩,⟨false,3995809307095⟩⟩,
        ⟨⟨true,401672458370⟩,⟨true,401346669643⟩⟩,
        ⟨⟨false,40928806801⟩,⟨false,40983043678⟩⟩, ⟨⟨true,4239023507⟩,⟨true,4231243990⟩⟩,
        ⟨⟨false,442868630⟩,⟨false,443910967⟩⟩, ⟨⟨true,47004228⟩,⟨true,46869557⟩⟩,
        ⟨⟨false,5009328⟩,⟨false,5026423⟩⟩, ⟨⟨true,542248⟩,⟨true,540028⟩⟩,
        ⟨⟨false,58615⟩,⟨false,58999⟩⟩, ⟨⟨true,6521⟩,⟨true,6345⟩⟩,
        ⟨⟨false,632⟩,⟨false,781⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4668643478030⟩,⟨false,4669974649580⟩⟩, [
        ⟨⟨false,4646639182549⟩,⟨false,4647983678651⟩⟩,
        ⟨⟨true,445494298254⟩,⟨true,445124001308⟩⟩,
        ⟨⟨false,43851296115⟩,⟨false,43910911175⟩⟩, ⟨⟨true,4432303989⟩,⟨true,4423997505⟩⟩,
        ⟨⟨false,455284907⟩,⟨false,456373762⟩⟩, ⟨⟨true,47771572⟩,⟨true,47633062⟩⟩,
        ⟨⟨false,5051822⟩,⟨false,5069244⟩⟩, ⟨⟨true,544091⟩,⟨true,541812⟩⟩,
        ⟨⟨false,58590⟩,⟨false,59021⟩⟩, ⟨⟨true,6532⟩,⟨true,6306⟩⟩,
        ⟨⟨false,614⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4668643478030⟩,⟨false,4669974649580⟩⟩,
        ⟨⟨true,447714297262⟩,⟨true,447344099666⟩⟩,
        ⟨⟨false,44079786936⟩,⟨false,44139517009⟩⟩, ⟨⟨true,4456235619⟩,⟨true,4447904160⟩⟩,
        ⟨⟨false,457820519⟩,⟨false,458913399⟩⟩, ⟨⟨true,48044144⟩,⟨true,47905052⟩⟩,
        ⟨⟨false,5081275⟩,⟨false,5098771⟩⟩, ⟨⟨true,547319⟩,⟨true,545020⟩⟩,
        ⟨⟨false,58942⟩,⟨false,59375⟩⟩, ⟨⟨true,6570⟩,⟨true,6345⟩⟩,
        ⟨⟨false,616⟩,⟨false,813⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5149518653437⟩,⟨false,5150934352774⟩⟩, [
        ⟨⟨false,5126820523348⟩,⟨false,5128250542488⟩⟩,
        ⟨⟨true,471224162310⟩,⟨true,470824647614⟩⟩,
        ⟨⟨false,45235467644⟩,⟨false,45298038697⟩⟩, ⟨⟨true,4507543072⟩,⟨true,4498998466⟩⟩,
        ⟨⟨false,459372630⟩,⟨false,460478912⟩⟩, ⟨⟨true,47996835⟩,⟨true,47857095⟩⟩,
        ⟨⟨false,5064149⟩,⟨false,5081688⟩⟩, ⟨⟨true,544802⟩,⟨true,542473⟩⟩,
        ⟨⟨false,58604⟩,⟨false,59083⟩⟩, ⟨⟨true,6564⟩,⟨true,6290⟩⟩,
        ⟨⟨false,598⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5149518653437⟩,⟨false,5150934352774⟩⟩,
        ⟨⟨true,473481742170⟩,⟨true,473082341265⟩⟩,
        ⟨⟨false,45466007507⟩,⟨false,45528695017⟩⟩, ⟨⟨true,4531587211⟩,⟨true,4523017433⟩⟩,
        ⟨⟨false,461914432⟩,⟨false,463024753⟩⟩, ⟨⟨true,48269752⟩,⟨true,48129427⟩⟩,
        ⟨⟨false,5093622⟩,⟨false,5111233⟩⟩, ⟨⟨true,548032⟩,⟨true,545682⟩⟩,
        ⟨⟨false,58956⟩,⟨false,59437⟩⟩, ⟨⟨true,6602⟩,⟨true,6329⟩⟩,
        ⟨⟨false,600⟩,⟨false,845⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5489762274258⟩,⟨false,5491224936060⟩⟩, [
        ⟨⟨false,5466805276198⟩,⟨false,5468282785673⟩⟩,
        ⟨⟨true,484412852798⟩,⟨true,483994049789⟩⟩,
        ⟨⟨false,45751732421⟩,⟨false,45815778707⟩⟩, ⟨⟨true,4528101868⟩,⟨true,4519468837⟩⟩,
        ⟨⟨false,460193015⟩,⟨false,461304130⟩⟩, ⟨⟨true,48030306⟩,⟨true,47890287⟩⟩,
        ⟨⟨false,5065483⟩,⟨false,5083081⟩⟩, ⟨⟨true,544881⟩,⟨true,542504⟩⟩,
        ⟨⟨false,58588⟩,⟨false,59115⟩⟩, ⟨⟨true,6596⟩,⟨true,6274⟩⟩,
        ⟨⟨false,582⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5489762274258⟩,⟨false,5491224936060⟩⟩,
        ⟨⟨true,486680691310⟩,⟨true,486262007674⟩⟩,
        ⟨⟨false,45982683648⟩,⟨false,46046846803⟩⟩, ⟨⟨true,4552162701⟩,⟨true,4543504455⟩⟩,
        ⟨⟨false,462735498⟩,⟨false,463850654⟩⟩, ⟨⟨true,48303255⟩,⟨true,48162648⟩⟩,
        ⟨⟨false,5094958⟩,⟨false,5112626⟩⟩, ⟨⟨true,548111⟩,⟨true,545713⟩⟩,
        ⟨⟨false,58940⟩,⟨false,59469⟩⟩, ⟨⟨true,6634⟩,⟨true,6313⟩⟩,
        ⟨⟨false,584⟩,⟨false,877⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5728514031468⟩,⟨false,5730000644728⟩⟩, [
        ⟨⟨false,5705486518012⟩,⟨false,5706988208466⟩⟩,
        ⟨⟨true,490125378670⟩,⟨true,489693747822⟩⟩,
        ⟨⟨false,45892192639⟩,⟨false,45956874634⟩⟩, ⟨⟨true,4531686164⟩,⟨true,4523028457⟩⟩,
        ⟨⟨false,460285419⟩,⟨false,461397439⟩⟩, ⟨⟨true,48032804⟩,⟨true,47892715⟩⟩,
        ⟨⟨false,5065525⟩,⟨false,5083172⟩⟩, ⟨⟨true,544913⟩,⟨true,542488⟩⟩,
        ⟨⟨false,58572⟩,⟨false,59147⟩⟩, ⟨⟨true,6628⟩,⟨true,6258⟩⟩,
        ⟨⟨false,566⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5728514031468⟩,⟨false,5730000644728⟩⟩,
        ⟨⟨true,492395002833⟩,⟨true,491963492615⟩⟩,
        ⟨⟨false,46123190262⟩,⟨false,46187989214⟩⟩, ⟨⟨true,4555748235⟩,⟨true,4547065301⟩⟩,
        ⟨⟨false,462827935⟩,⟨false,463943997⟩⟩, ⟨⟨true,48305755⟩,⟨true,48165079⟩⟩,
        ⟨⟨false,5095000⟩,⟨false,5112717⟩⟩, ⟨⟨true,548143⟩,⟨true,545697⟩⟩,
        ⟨⟨false,58924⟩,⟨false,59501⟩⟩, ⟨⟨true,6666⟩,⟨true,6297⟩⟩,
        ⟨⟨false,568⟩,⟨false,909⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5894664707526⟩,⟨false,5896161731729⟩⟩, [
        ⟨⟨false,5871628929086⟩,⟨false,5873141084360⟩⟩,
        ⟨⟨true,491622193388⟩,⟨true,491181941708⟩⟩,
        ⟨⟨false,45908578416⟩,⟨false,45973439788⟩⟩, ⟨⟨true,4531889232⟩,⟨true,4523228230⟩⟩,
        ⟨⟨false,460287983⟩,⟨false,461400098⟩⟩, ⟨⟨true,48032867⟩,⟨true,47892729⟩⟩,
        ⟨⟨false,5065509⟩,⟨false,5083204⟩⟩, ⟨⟨true,544945⟩,⟨true,542472⟩⟩,
        ⟨⟨false,58556⟩,⟨false,59179⟩⟩, ⟨⟨true,6660⟩,⟨true,6242⟩⟩,
        ⟨⟨false,550⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5894664707526⟩,⟨false,5896161731729⟩⟩,
        ⟨⟨true,493891918269⟩,⟨true,493451787208⟩⟩,
        ⟨⟨false,46139577340⟩,⟨false,46204555677⟩⟩, ⟨⟨true,4555951319⟩,⟨true,4547265092⟩⟩,
        ⟨⟨false,462830499⟩,⟨false,463946657⟩⟩, ⟨⟨true,48305818⟩,⟨true,48165093⟩⟩,
        ⟨⟨false,5094984⟩,⟨false,5112749⟩⟩, ⟨⟨true,548175⟩,⟨true,545681⟩⟩,
        ⟨⟨false,58908⟩,⟨false,59533⟩⟩, ⟨⟨true,6698⟩,⟨true,6281⟩⟩,
        ⟨⟨false,552⟩,⟨false,941⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6009334363869⟩,⟨false,6010838531273⟩⟩, [
        ⟨⟨false,5986295435153⟩,⟨false,5987814761258⟩⟩,
        ⟨⟨true,490936380007⟩,⟨true,490490248590⟩⟩,
        ⟨⟨false,45914811372⟩,⟨false,45979752364⟩⟩, ⟨⟨true,4531825285⟩,⟨true,4523163070⟩⟩,
        ⟨⟨false,460288670⟩,⟨false,461400843⟩⟩, ⟨⟨true,48032880⟩,⟨true,47892694⟩⟩,
        ⟨⟨false,5065493⟩,⟨false,5083236⟩⟩, ⟨⟨true,544962⟩,⟨true,542441⟩⟩,
        ⟨⟨false,58540⟩,⟨false,59211⟩⟩, ⟨⟨true,6677⟩,⟨true,6211⟩⟩,
        ⟨⟨false,534⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6009334363869⟩,⟨false,6010838531273⟩⟩,
        ⟨⟨true,493206072472⟩,⟨true,492760061953⟩⟩,
        ⟨⟨false,46145810654⟩,⟨false,46210868609⟩⟩, ⟨⟨true,4555887368⟩,⟨true,4547199928⟩⟩,
        ⟨⟨false,462831186⟩,⟨false,463947402⟩⟩, ⟨⟨true,48305831⟩,⟨true,48165058⟩⟩,
        ⟨⟨false,5094968⟩,⟨false,5112781⟩⟩, ⟨⟨true,548192⟩,⟨true,545650⟩⟩,
        ⟨⟨false,58892⟩,⟨false,59565⟩⟩, ⟨⟨true,6715⟩,⟨true,6250⟩⟩,
        ⟨⟨false,536⟩,⟨false,973⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6087819004393⟩,⟨false,6089331355718⟩⟩, [
        ⟨⟨false,6064761892347⟩,⟨false,6066289480132⟩⟩,
        ⟨⟨true,489285672674⟩,⟨true,488835465694⟩⟩,
        ⟨⟨false,45951014043⟩,⟨false,46016117760⟩⟩, ⟨⟨true,4531000970⟩,⟨true,4522333055⟩⟩,
        ⟨⟨false,460308056⟩,⟨false,461420434⟩⟩, ⟨⟨true,48032435⟩,⟨true,47892196⟩⟩,
        ⟨⟨false,5065483⟩,⟨false,5083274⟩⟩, ⟨⟨true,544978⟩,⟨true,542409⟩⟩,
        ⟨⟨false,58524⟩,⟨false,59243⟩⟩, ⟨⟨true,6693⟩,⟨true,6179⟩⟩,
        ⟨⟨false,518⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6087819004393⟩,⟨false,6089331355718⟩⟩,
        ⟨⟨true,491554950981⟩,⟨true,491104865935⟩⟩,
        ⟨⟨false,46182023074⟩,⟨false,46247243751⟩⟩, ⟨⟨true,4555062817⟩,⟨true,4546369675⟩⟩,
        ⟨⟨false,462850576⟩,⟨false,463966999⟩⟩, ⟨⟨true,48305386⟩,⟨true,48164560⟩⟩,
        ⟨⟨false,5094958⟩,⟨false,5112819⟩⟩, ⟨⟨true,548208⟩,⟨true,545618⟩⟩,
        ⟨⟨false,58876⟩,⟨false,59597⟩⟩, ⟨⟨true,6731⟩,⟨true,6218⟩⟩,
        ⟨⟨false,520⟩,⟨false,1005⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6141093546694⟩,⟨false,6142613706217⟩⟩, [
        ⟨⟨false,6118001019289⟩,⟨false,6119536505954⟩⟩,
        ⟨⟨true,487360603744⟩,⟨true,486907534007⟩⟩,
        ⟨⟨false,46021631328⟩,⟨false,46086930909⟩⟩, ⟨⟨true,4528374036⟩,⟨true,4519695429⟩⟩,
        ⟨⟨false,460407068⟩,⟨false,461520034⟩⟩, ⟨⟨true,48028676⟩,⟨true,47888366⟩⟩,
        ⟨⟨false,5065604⟩,⟨false,5083444⟩⟩, ⟨⟨true,544994⟩,⟨true,542377⟩⟩,
        ⟨⟨false,58508⟩,⟨false,59275⟩⟩, ⟨⟨true,6709⟩,⟨true,6147⟩⟩,
        ⟨⟨false,502⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6141093546694⟩,⟨false,6142613706217⟩⟩,
        ⟨⟨true,489628564607⟩,⟨true,489175618469⟩⟩,
        ⟨⟨false,46252690033⟩,⟨false,46318106567⟩⟩, ⟨⟨true,4552433990⟩,⟨true,4543730151⟩⟩,
        ⟨⟨false,462949659⟩,⟨false,464066673⟩⟩, ⟨⟨true,48301626⟩,⟨true,48160726⟩⟩,
        ⟨⟨false,5095079⟩,⟨false,5112990⟩⟩, ⟨⟨true,548224⟩,⟨true,545586⟩⟩,
        ⟨⟨false,58860⟩,⟨false,59629⟩⟩, ⟨⟨true,6747⟩,⟨true,6186⟩⟩,
        ⟨⟨false,504⟩,⟨false,1037⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6176957129311⟩,⟨false,6178484073039⟩⟩, [
        ⟨⟨false,6153816925520⟩,⟨false,6155359280339⟩⟩,
        ⟨⟨true,485521611429⟩,⟨true,485066507752⟩⟩,
        ⟨⟨false,46116737486⟩,⟨false,46182232175⟩⟩, ⟨⟨true,4523420094⟩,⟨true,4514726915⟩⟩,
        ⟨⟨false,460666907⟩,⟨false,461780910⟩⟩, ⟨⟨true,48014976⟩,⟨true,47874551⟩⟩,
        ⟨⟨false,5066310⟩,⟨false,5084202⟩⟩, ⟨⟨true,544979⟩,⟨true,542314⟩⟩,
        ⟨⟨false,58492⟩,⟨false,59307⟩⟩, ⟨⟨true,6725⟩,⟨true,6115⟩⟩,
        ⟨⟨false,486⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6176957129311⟩,⟨false,6178484073039⟩⟩,
        ⟨⟨true,487787089000⟩,⟨true,487332110841⟩⟩,
        ⟨⟨false,46347926456⟩,⟨false,46413538108⟩⟩, ⟨⟨true,4547473167⟩,⟨true,4538754753⟩⟩,
        ⟨⟨false,463209864⟩,⟨false,464327915⟩⟩, ⟨⟨true,48287907⟩,⟨true,48146896⟩⟩,
        ⟨⟨false,5095786⟩,⟨false,5113748⟩⟩, ⟨⟨true,548209⟩,⟨true,545523⟩⟩,
        ⟨⟨false,58844⟩,⟨false,59661⟩⟩, ⟨⟨true,6763⟩,⟨true,6154⟩⟩,
        ⟨⟨false,488⟩,⟨false,1069⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6200900567049⟩,⟨false,6202433067559⟩⟩, [
        ⟨⟨false,6177707018409⟩,⟨false,6179254998848⟩⟩,
        ⟨⟨true,483930609510⟩,⟨true,483474048316⟩⟩,
        ⟨⟨false,46223149120⟩,⟨false,46288820622⟩⟩, ⟨⟨true,4516272037⟩,⟨true,4507561895⟩⟩,
        ⟨⟨false,461149115⟩,⟨false,462264628⟩⟩, ⟨⟨true,47982331⟩,⟨true,47841736⟩⟩,
        ⟨⟨false,5068510⟩,⟨false,5086458⟩⟩, ⟨⟨true,544852⟩,⟨true,542138⟩⟩,
        ⟨⟨false,58478⟩,⟨false,59341⟩⟩, ⟨⟨true,6741⟩,⟨true,6083⟩⟩,
        ⟨⟨false,470⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6200900567049⟩,⟨false,6202433067559⟩⟩,
        ⟨⟨true,486192503810⟩,⟨true,485736069954⟩⟩,
        ⟨⟨false,46454579828⟩,⟨false,46520368335⟩⟩, ⟨⟨true,4540308737⟩,⟨true,4531573341⟩⟩,
        ⟨⟨false,463693186⟩,⟨false,464812748⟩⟩, ⟨⟨true,48255187⟩,⟨true,48114006⟩⟩,
        ⟨⟨false,5097989⟩,⟨false,5116009⟩⟩, ⟨⟨true,548081⟩,⟨true,545346⟩⟩,
        ⟨⟨false,58830⟩,⟨false,59695⟩⟩, ⟨⟨true,6779⟩,⟨true,6122⟩⟩,
        ⟨⟨false,472⟩,⟨false,1101⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6216753814122⟩,⟨false,6218290679078⟩⟩, [
        ⟨⟨false,6193506955486⟩,⟨false,6195059352261⟩⟩,
        ⟨⟨true,482636421128⟩,⟨true,482178800860⟩⟩,
        ⟨⟨false,46329460077⟩,⟨false,46395283212⟩⟩, ⟨⟨true,4507513854⟩,⟨true,4498786018⟩⟩,
        ⟨⟨false,461872710⟩,⟨false,462990122⟩⟩, ⟨⟨true,47922398⟩,⟨true,47781567⟩⟩,
        ⟨⟨false,5073467⟩,⟨false,5091483⟩⟩, ⟨⟨true,544460⟩,⟨true,541697⟩⟩,
        ⟨⟨false,58489⟩,⟨false,59400⟩⟩, ⟨⟨true,6757⟩,⟨true,6051⟩⟩,
        ⟨⟨false,454⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6216753814122⟩,⟨false,6218290679078⟩⟩,
        ⟨⟨true,484893923563⟩,⟨true,484436432306⟩⟩,
        ⟨⟨false,46561253639⟩,⟨false,46627193862⟩⟩, ⟨⟨true,4531520489⟩,⟨true,4522767375⟩⟩,
        ⟨⟨false,464419278⟩,⟨false,465540744⟩⟩, ⟨⟨true,48195047⟩,⟨true,48053628⟩⟩,
        ⟨⟨false,5102964⟩,⟨false,5121052⟩⟩, ⟨⟨true,547688⟩,⟨true,544905⟩⟩,
        ⟨⟨false,58841⟩,⟨false,59755⟩⟩, ⟨⟨true,6795⟩,⟨true,6090⟩⟩,
        ⟨⟨false,456⟩,⟨false,1133⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6227163768801⟩,⟨false,6228703952845⟩⟩, [
        ⟨⟨false,6203867611805⟩,⟨false,6205423364158⟩⟩,
        ⟨⟨true,481628460961⟩,⟨true,481170056992⟩⟩,
        ⟨⟨false,46427722070⟩,⟨false,46493670597⟩⟩, ⟨⟨true,4497914943⟩,⟨true,4489169973⟩⟩,
        ⟨⟨false,462812331⟩,⟨false,463931899⟩⟩, ⟨⟨true,47830251⟩,⟨true,47689120⟩⟩,
        ⟨⟨false,5082504⟩,⟨false,5100596⟩⟩, ⟨⟨true,543591⟩,⟨true,540778⟩⟩,
        ⟨⟨false,58552⟩,⟨false,59513⟩⟩, ⟨⟨true,6773⟩,⟨true,6019⟩⟩,
        ⟨⟨false,438⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6227163768801⟩,⟨false,6228703952845⟩⟩,
        ⟨⟨true,483881147488⟩,⟨true,483422873763⟩⟩,
        ⟨⟨false,46659987052⟩,⟨false,46726052800⟩⟩, ⟨⟨true,4521875337⟩,⟨true,4513105052⟩⟩,
        ⟨⟨false,465363449⟩,⟨false,466487073⟩⟩, ⟨⟨true,48102451⟩,⟨true,47960732⟩⟩,
        ⟨⟨false,5112045⟩,⟨false,5130210⟩⟩, ⟨⟨true,546817⟩,⟨true,543982⟩⟩,
        ⟨⟨false,58906⟩,⟨false,59868⟩⟩, ⟨⟨true,6811⟩,⟨true,6058⟩⟩,
        ⟨⟨false,440⟩,⟨false,1165⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6233942967080⟩,⟨false,6235485609832⟩⟩, [
        ⟨⟨false,6210603771183⟩,⟨false,6212162006230⟩⟩,
        ⟨⟨true,480869124836⟩,⟨true,480410143408⟩⟩,
        ⟨⟨false,46513450136⟩,⟨false,46579499554⟩⟩, ⟨⟨true,4488221483⟩,⟨true,4479460774⟩⟩,
        ⟨⟨false,463910080⟩,⟨false,465031944⟩⟩, ⟨⟨true,47705761⟩,⟨true,47564278⟩⟩,
        ⟨⟨false,5096625⟩,⟨false,5114804⟩⟩, ⟨⟨true,542007⟩,⟨true,539138⟩⟩,
        ⟨⟨false,58713⟩,⟨false,59722⟩⟩, ⟨⟨true,6776⟩,⟨true,5974⟩⟩,
        ⟨⟨false,422⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6233942967080⟩,⟨false,6235485609832⟩⟩,
        ⟨⟨true,483116944742⟩,⟨true,482658094242⟩⟩,
        ⟨⟨false,46746266250⟩,⟨false,46812433071⟩⟩, ⟨⟨true,4512119362⟩,⟨true,4503333294⟩⟩,
        ⟨⟨false,466468300⟩,⟨false,467594232⟩⟩, ⟨⟨true,47977151⟩,⟨true,47835078⟩⟩,
        ⟨⟨false,5126259⟩,⟨false,5144510⟩⟩, ⟨⟨true,545220⟩,⟨true,542334⟩⟩,
        ⟨⟨false,59068⟩,⟨false,60078⟩⟩, ⟨⟨true,6814⟩,⟨true,6013⟩⟩,
        ⟨⟨false,424⟩,⟨false,1197⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5691604432968⟩,⟨false,5698480557479⟩⟩, [
        ⟨⟨false,5655229025313⟩,⟨false,5662112312331⟩⟩,
        ⟨⟨true,640763423827⟩,⟨true,639479484117⟩⟩,
        ⟨⟨false,72407988730⟩,⟨false,72611380207⟩⟩, ⟨⟨true,8239362242⟩,⟨true,8209636688⟩⟩,
        ⟨⟨false,932035104⟩,⟨false,936176568⟩⟩, ⟨⟨true,106509853⟩,⟨true,105950723⟩⟩,
        ⟨⟨false,12059522⟩,⟨false,12133386⟩⟩, ⟨⟨true,1383981⟩,⟨true,1374350⟩⟩,
        ⟨⟨false,156808⟩,⟨false,158073⟩⟩, ⟨⟨true,18092⟩,⟨true,17895⟩⟩,
        ⟨⟨false,2023⟩,⟨false,2095⟩⟩, ⟨⟨true,263⟩,⟨true,208⟩⟩], [
        ⟨⟨false,5691604432968⟩,⟨false,5698480557479⟩⟩,
        ⟨⟨true,644890239822⟩,⟨true,643603770946⟩⟩,
        ⟨⟨false,72876220365⟩,⟨false,73080283231⟩⟩, ⟨⟨true,8292710310⟩,⟨true,8262864181⟩⟩,
        ⟨⟨false,938093618⟩,⟨false,942253915⟩⟩, ⟨⟨true,107203057⟩,⟨true,106641189⟩⟩,
        ⟨⟨false,12138311⟩,⟨false,12212554⟩⟩, ⟨⟨true,1393030⟩,⟨true,1383355⟩⟩,
        ⟨⟨false,157836⟩,⟨false,159109⟩⟩, ⟨⟨true,18211⟩,⟨true,18016⟩⟩,
        ⟨⟨false,2039⟩,⟨false,2110⟩⟩, ⟨⟨true,265⟩,⟨true,212⟩⟩, ⟨⟨false,0⟩,⟨false,55⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9264608429725⟩,⟨false,9275270639509⟩⟩, [
        ⟨⟨false,9210865670808⟩,⟨false,9221543041031⟩⟩,
        ⟨⟨true,991840660639⟩,⟨true,989880104467⟩⟩,
        ⟨⟨false,107001071899⟩,⟨false,107301620501⟩⟩,
        ⟨⟨true,11673240198⟩,⟨true,11630856090⟩⟩, ⟨⟨false,1270979689⟩,⟨false,1276682174⟩⟩,
        ⟨⟨true,140332946⟩,⟨true,139587931⟩⟩, ⟨⟨false,15403315⟩,⟨false,15498812⟩⟩,
        ⟨⟨true,1719415⟩,⟨true,1707282⟩⟩, ⟨⟨false,189998⟩,⟨false,191575⟩⟩,
        ⟨⟨true,21465⟩,⟨true,21188⟩⟩, ⟨⟨false,2328⟩,⟨false,2457⟩⟩, ⟨⟨true,323⟩,⟨true,215⟩⟩], [
        ⟨⟨false,9264608429725⟩,⟨false,9275270639509⟩⟩,
        ⟨⟨true,997685840470⟩,⟨true,995722017530⟩⟩,
        ⟨⟨false,107639472324⟩,⟨false,107940919144⟩⟩,
        ⟨⟨true,11743514135⟩,⟨true,11700971451⟩⟩, ⟨⟨false,1278717009⟩,⟨false,1284443664⟩⟩,
        ⟨⟨true,141194002⟩,⟨true,140445561⟩⟩, ⟨⟨false,15498775⟩,⟨false,15594736⟩⟩,
        ⟨⟨true,1730137⟩,⟨true,1717951⟩⟩, ⟨⟨false,191189⟩,⟨false,192779⟩⟩,
        ⟨⟨true,21598⟩,⟨true,21324⟩⟩, ⟨⟨false,2346⟩,⟨false,2472⟩⟩, ⟨⟨true,325⟩,⟨true,219⟩⟩,
        ⟨⟨true,16⟩,⟨false,87⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11487424901025⟩,⟨false,11500112611595⟩⟩, [
        ⟨⟨false,11425832795308⟩,⟨false,11438541687114⟩⟩,
        ⟨⟨true,1178096056246⟩,⟨true,1175785581526⟩⟩,
        ⟨⟨false,122643353450⟩,⟨false,122988727053⟩⟩,
        ⟨⟨true,12997734768⟩,⟨true,12950247768⟩⟩, ⟨⟨false,1382535719⟩,⟨false,1388783559⟩⟩,
        ⟨⟨true,149843451⟩,⟨true,149042349⟩⟩, ⟨⟨false,16206410⟩,⟨false,16307554⟩⟩,
        ⟨⟨true,1788358⟩,⟨true,1775638⟩⟩, ⟨⟨false,195813⟩,⟨false,197484⟩⟩,
        ⟨⟨true,21994⟩,⟨true,21661⟩⟩, ⟨⟨false,2345⟩,⟨false,2525⟩⟩, ⟨⟨true,355⟩,⟨true,199⟩⟩], [
        ⟨⟨false,11487424901025⟩,⟨false,11500112611595⟩⟩,
        ⟨⟨true,1184603470889⟩,⟨true,1182289574288⟩⟩,
        ⟨⟨false,123337733863⟩,⟨false,123684075867⟩⟩,
        ⟨⟨true,13072763948⟩,⟨true,13025107504⟩⟩, ⟨⟨false,1390676055⟩,⟨false,1396949413⟩⟩,
        ⟨⟨true,150738965⟩,⟨true,149934294⟩⟩, ⟨⟨false,16304799⟩,⟨false,16406421⟩⟩,
        ⟨⟨true,1799332⟩,⟨true,1786558⟩⟩, ⟨⟨false,197022⟩,⟨false,198710⟩⟩,
        ⟨⟨true,22129⟩,⟨true,21800⟩⟩, ⟨⟨false,2364⟩,⟨false,2540⟩⟩, ⟨⟨true,357⟩,⟨true,203⟩⟩,
        ⟨⟨true,32⟩,⟨false,119⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12857817550764⟩,⟨false,12871550737591⟩⟩, [
        ⟨⟨false,12792926455837⟩,⟨false,12806684614257⟩⟩,
        ⟨⟨true,1272915815667⟩,⟨true,1270427197008⟩⟩,
        ⟨⟨false,129219554232⟩,⟨false,129584807794⟩⟩,
        ⟨⟨true,13458265069⟩,⟨true,13408856479⟩⟩, ⟨⟨false,1414631150⟩,⟨false,1421051812⟩⟩,
        ⟨⟨true,152112243⟩,⟨true,151296223⟩⟩, ⟨⟨false,16365199⟩,⟨false,16467623⟩⟩,
        ⟨⟨true,1799702⟩,⟨true,1786846⟩⟩, ⟨⟨false,196585⟩,⟨false,198313⟩⟩,
        ⟨⟨true,22075⟩,⟨true,21694⟩⟩, ⟨⟨false,2329⟩,⟨false,2557⟩⟩, ⟨⟨true,387⟩,⟨true,183⟩⟩], [
        ⟨⟨false,12857817550764⟩,⟨false,12871550737591⟩⟩,
        ⟨⟨true,1279653299789⟩,⟨true,1277161254768⟩⟩,
        ⟨⟨false,129930035695⟩,⟨false,130296277198⟩⟩,
        ⟨⟨true,13534427699⟩,⟨true,13484846913⟩⟩, ⟨⟨false,1422851154⟩,⟨false,1429297627⟩⟩,
        ⟨⟨true,153013417⟩,⟨true,152193802⟩⟩, ⟨⟨false,16463986⟩,⟨false,16566890⟩⟩,
        ⟨⟨true,1810703⟩,⟨true,1797795⟩⟩, ⟨⟨false,197797⟩,⟨false,199541⟩⟩,
        ⟨⟨true,22211⟩,⟨true,21833⟩⟩, ⟨⟨false,2348⟩,⟨false,2572⟩⟩, ⟨⟨true,389⟩,⟨true,187⟩⟩,
        ⟨⟨true,48⟩,⟨false,151⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13695072538829⟩,⟨false,13709320343932⟩⟩, [
        ⟨⟨false,13628931059184⟩,⟨false,13643205903983⟩⟩,
        ⟨⟨true,1318516423147⟩,⟨true,1315938362148⟩⟩,
        ⟨⟨false,131712170913⟩,⟨false,132085779373⟩⟩,
        ⟨⟨true,13596242641⟩,⟨true,13546177869⟩⟩, ⟨⟨false,1422239114⟩,⟨false,1428707318⟩⟩,
        ⟨⟨true,152539326⟩,⟨true,151719986⟩⟩, ⟨⟨false,16388910⟩,⟨false,16491585⟩⟩,
        ⟨⟨true,1801072⟩,⟨true,1788159⟩⟩, ⟨⟨false,196635⟩,⟨false,198414⟩⟩,
        ⟨⟨true,22107⟩,⟨true,21678⟩⟩, ⟨⟨false,2313⟩,⟨false,2589⟩⟩, ⟨⟨true,419⟩,⟨true,167⟩⟩], [
        ⟨⟨false,13695072538829⟩,⟨false,13709320343932⟩⟩,
        ⟨⟨true,1325322777479⟩,⟨true,1322741305282⟩⟩,
        ⟨⟨false,132426468824⟩,⟨false,132801069999⟩⟩,
        ⟨⟨true,13672618441⟩,⟨true,13622380889⟩⟩, ⟨⟨false,1430471018⟩,⟨false,1436965090⟩⟩,
        ⟨⟨true,153441173⟩,⟨true,152618233⟩⟩, ⟨⟨false,16487735⟩,⟨false,16590889⟩⟩,
        ⟨⟨true,1812077⟩,⟨true,1799110⟩⟩, ⟨⟨false,197847⟩,⟨false,199642⟩⟩,
        ⟨⟨true,22243⟩,⟨true,21817⟩⟩, ⟨⟨false,2332⟩,⟨false,2604⟩⟩, ⟨⟨true,421⟩,⟨true,171⟩⟩,
        ⟨⟨true,64⟩,⟨false,183⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14201995279364⟩,⟨false,14216479549582⟩⟩, [
        ⟨⟨false,14135451309857⟩,⟨false,14149963590065⟩⟩,
        ⟨⟨true,1338600716033⟩,⟨true,1335978072041⟩⟩,
        ⟨⟨false,132514225251⟩,⟨false,132891078746⟩⟩,
        ⟨⟨true,13628889200⟩,⟨true,13578631854⟩⟩, ⟨⟨false,1423565816⟩,⟨false,1430044520⟩⟩,
        ⟨⟨true,152594640⟩,⟨true,151774722⟩⟩, ⟨⟨false,16391167⟩,⟨false,16493914⟩⟩,
        ⟨⟨true,1801194⟩,⟨true,1788232⟩⟩, ⟨⟨false,196619⟩,⟨false,198446⟩⟩,
        ⟨⟨true,22139⟩,⟨true,21662⟩⟩, ⟨⟨false,2297⟩,⟨false,2621⟩⟩, ⟨⟨true,451⟩,⟨true,151⟩⟩], [
        ⟨⟨false,14201995279364⟩,⟨false,14216479549582⟩⟩,
        ⟨⟨true,1345423348305⟩,⟨true,1342797301160⟩⟩,
        ⟨⟨false,133229188927⟩,⟨false,133607036125⟩⟩,
        ⟨⟨true,13705292574⟩,⟨true,13654862352⟩⟩, ⟨⟨false,1431798869⟩,⟨false,1438303440⟩⟩,
        ⟨⟨true,153496534⟩,⟨true,152673016⟩⟩, ⟨⟨false,16489995⟩,⟨false,16593220⟩⟩,
        ⟨⟨true,1812199⟩,⟨true,1799183⟩⟩, ⟨⟨false,197831⟩,⟨false,199674⟩⟩,
        ⟨⟨true,22275⟩,⟨true,21801⟩⟩, ⟨⟨false,2316⟩,⟨false,2636⟩⟩, ⟨⟨true,453⟩,⟨true,155⟩⟩,
        ⟨⟨true,80⟩,⟨false,215⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14506151785430⟩,⟨false,14520732889884⟩⟩, [
        ⟨⟨false,14439512527030⟩,⟨false,14454122005160⟩⟩,
        ⟨⟨true,1346103710193⟩,⟨true,1343458738915⟩⟩,
        ⟨⟨false,132703859994⟩,⟨false,133081806306⟩⟩,
        ⟨⟨true,13633868165⟩,⟨true,13583568056⟩⟩, ⟨⟨false,1423697260⟩,⟨false,1430177530⟩⟩,
        ⟨⟨true,152598281⟩,⟨true,151778271⟩⟩, ⟨⟨false,16391242⟩,⟨false,16494038⟩⟩,
        ⟨⟨true,1801226⟩,⟨true,1788216⟩⟩, ⟨⟨false,196603⟩,⟨false,198478⟩⟩,
        ⟨⟨true,22171⟩,⟨true,21646⟩⟩, ⟨⟨false,2281⟩,⟨false,2653⟩⟩, ⟨⟨true,483⟩,⟨true,135⟩⟩], [
        ⟨⟨false,14506151785430⟩,⟨false,14520732889884⟩⟩,
        ⟨⟨true,1352928820725⟩,⟨true,1350280448223⟩⟩,
        ⟨⟨false,133418889719⟩,⟨false,133797829888⟩⟩,
        ⟨⟨true,13710273340⟩,⟨true,13659800346⟩⟩, ⟨⟨false,1431930364⟩,⟨false,1438436500⟩⟩,
        ⟨⟨true,153500178⟩,⟨true,152676567⟩⟩, ⟨⟨false,16490070⟩,⟨false,16593344⟩⟩,
        ⟨⟨true,1812231⟩,⟨true,1799167⟩⟩, ⟨⟨false,197815⟩,⟨false,199706⟩⟩,
        ⟨⟨true,22307⟩,⟨true,21785⟩⟩, ⟨⟨false,2300⟩,⟨false,2668⟩⟩, ⟨⟨true,485⟩,⟨true,139⟩⟩,
        ⟨⟨true,96⟩,⟨false,247⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14687003967072⟩,⟨false,14701615878487⟩⟩, [
        ⟨⟨false,14620354670431⟩,⟨false,14634995030626⟩⟩,
        ⟨⟨true,1347843340936⟩,⟨true,1345186930747⟩⟩,
        ⟨⟨false,132723736989⟩,⟨false,133101930425⟩⟩,
        ⟨⟨true,13634124317⟩,⟨true,13583819531⟩⟩, ⟨⟨false,1423700601⟩,⟨false,1430180993⟩⟩,
        ⟨⟨true,152598356⟩,⟨true,151778297⟩⟩, ⟨⟨false,16391226⟩,⟨false,16494070⟩⟩,
        ⟨⟨true,1801258⟩,⟨true,1788200⟩⟩, ⟨⟨false,196587⟩,⟨false,198510⟩⟩,
        ⟨⟨true,22203⟩,⟨true,21630⟩⟩, ⟨⟨false,2265⟩,⟨false,2685⟩⟩, ⟨⟨true,515⟩,⟨true,119⟩⟩], [
        ⟨⟨false,14687003967072⟩,⟨false,14701615878487⟩⟩,
        ⟨⟨true,1354668578361⟩,⟨true,1352008766980⟩⟩,
        ⟨⟨false,133438768409⟩,⟨false,133817955714⟩⟩,
        ⟨⟨true,13710529517⟩,⟨true,13660051842⟩⟩, ⟨⟨false,1431933706⟩,⟨false,1438439963⟩⟩,
        ⟨⟨true,153500253⟩,⟨true,152676593⟩⟩, ⟨⟨false,16490054⟩,⟨false,16593376⟩⟩,
        ⟨⟨true,1812263⟩,⟨true,1799151⟩⟩, ⟨⟨false,197799⟩,⟨false,199738⟩⟩,
        ⟨⟨true,22339⟩,⟨true,21769⟩⟩, ⟨⟨false,2284⟩,⟨false,2700⟩⟩, ⟨⟨true,517⟩,⟨true,123⟩⟩,
        ⟨⟨true,112⟩,⟨false,279⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14793563328510⟩,⟨false,14808192391432⟩⟩, [
        ⟨⟨false,14726911372730⟩,⟨false,14741568913960⟩⟩,
        ⟨⟨true,1347255633476⟩,⟨true,1344592692756⟩⟩,
        ⟨⟨false,132728985320⟩,⟨false,133107259349⟩⟩,
        ⟨⟨true,13634071630⟩,⟨true,13583765663⟩⟩, ⟨⟨false,1423701149⟩,⟨false,1430181603⟩⟩,
        ⟨⟨true,152598369⟩,⟨true,151778262⟩⟩, ⟨⟨false,16391210⟩,⟨false,16494102⟩⟩,
        ⟨⟨true,1801275⟩,⟨true,1788169⟩⟩, ⟨⟨false,196571⟩,⟨false,198542⟩⟩,
        ⟨⟨true,22220⟩,⟨true,21599⟩⟩, ⟨⟨false,2249⟩,⟨false,2717⟩⟩, ⟨⟨true,532⟩,⟨true,88⟩⟩], [
        ⟨⟨false,14793563328510⟩,⟨false,14808192391432⟩⟩,
        ⟨⟨true,1354080844135⟩,⟨true,1351414502479⟩⟩,
        ⟨⟨false,133444017027⟩,⟨false,133823284927⟩⟩,
        ⟨⟨true,13710476827⟩,⟨true,13659997972⟩⟩, ⟨⟨false,1431934254⟩,⟨false,1438440574⟩⟩,
        ⟨⟨true,153500266⟩,⟨true,152676558⟩⟩, ⟨⟨false,16490038⟩,⟨false,16593408⟩⟩,
        ⟨⟨true,1812280⟩,⟨true,1799120⟩⟩, ⟨⟨false,197783⟩,⟨false,199770⟩⟩,
        ⟨⟨true,22356⟩,⟨true,21738⟩⟩, ⟨⟨false,2268⟩,⟨false,2732⟩⟩, ⟨⟨true,534⟩,⟨true,92⟩⟩,
        ⟨⟨true,128⟩,⟨false,311⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14855778210078⟩,⟨false,14870427162941⟩⟩, [
        ⟨⟨false,14789112212277⟩,⟨false,14803789719086⟩⟩,
        ⟨⟨true,1345966103099⟩,⟨true,1343298908339⟩⟩,
        ⟨⟨false,132756907436⟩,⟨false,133135346705⟩⟩,
        ⟨⟨true,13633442676⟩,⟨true,13583131192⟩⟩, ⟨⟨false,1423715800⟩,⟨false,1430196459⟩⟩,
        ⟨⟨true,152598043⟩,⟨true,151777880⟩⟩, ⟨⟨false,16391197⟩,⟨false,16494137⟩⟩,
        ⟨⟨true,1801291⟩,⟨true,1788137⟩⟩, ⟨⟨false,196555⟩,⟨false,198574⟩⟩,
        ⟨⟨true,22236⟩,⟨true,21567⟩⟩, ⟨⟨false,2233⟩,⟨false,2749⟩⟩, ⟨⟨true,548⟩,⟨true,56⟩⟩], [
        ⟨⟨false,14855778210078⟩,⟨false,14870427162941⟩⟩,
        ⟨⟨true,1352790997416⟩,⟨true,1350120402605⟩⟩,
        ⟨⟨false,133471946522⟩,⟨false,133851379659⟩⟩,
        ⟨⟨true,13709847694⟩,⟨true,13659363324⟩⟩, ⟨⟨false,1431948909⟩,⟨false,1438455435⟩⟩,
        ⟨⟨true,153499940⟩,⟨true,152676176⟩⟩, ⟨⟨false,16490025⟩,⟨false,16593443⟩⟩,
        ⟨⟨true,1812296⟩,⟨true,1799088⟩⟩, ⟨⟨false,197767⟩,⟨false,199802⟩⟩,
        ⟨⟨true,22372⟩,⟨true,21706⟩⟩, ⟨⟨false,2252⟩,⟨false,2764⟩⟩, ⟨⟨true,550⟩,⟨true,60⟩⟩,
        ⟨⟨true,144⟩,⟨false,343⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14891775289086⟩,⟨false,14906441630875⟩⟩, [
        ⟨⟨false,14825085500112⟩,⟨false,14839780471941⟩⟩,
        ⟨⟨true,1344669925875⟩,⟨true,1341999841877⟩⟩,
        ⟨⟨false,132804302084⟩,⟨false,133182931428⟩⟩,
        ⟨⟨true,13631684446⟩,⟨true,13581362959⟩⟩, ⟨⟨false,1423781917⟩,⟨false,1430263103⟩⟩,
        ⟨⟨true,152595547⟩,⟨true,151775312⟩⟩, ⟨⟨false,16391272⟩,⟨false,16494261⟩⟩,
        ⟨⟨true,1801307⟩,⟨true,1788105⟩⟩, ⟨⟨false,196539⟩,⟨false,198606⟩⟩,
        ⟨⟨true,22252⟩,⟨true,21535⟩⟩, ⟨⟨false,2217⟩,⟨false,2781⟩⟩, ⟨⟨true,564⟩,⟨true,24⟩⟩], [
        ⟨⟨false,14891775289086⟩,⟨false,14906441630875⟩⟩,
        ⟨⟨true,1351493937673⟩,⟨true,1348820454808⟩⟩,
        ⟨⟨false,133519374369⟩,⟨false,133898997591⟩⟩,
        ⟨⟨true,13708088198⟩,⟨true,13657593822⟩⟩, ⟨⟨false,1432015074⟩,⟨false,1438522130⟩⟩,
        ⟨⟨true,153497443⟩,⟨true,152673607⟩⟩, ⟨⟨false,16490100⟩,⟨false,16593567⟩⟩,
        ⟨⟨true,1812312⟩,⟨true,1799056⟩⟩, ⟨⟨false,197751⟩,⟨false,199834⟩⟩,
        ⟨⟨true,22388⟩,⟨true,21674⟩⟩, ⟨⟨false,2236⟩,⟨false,2796⟩⟩, ⟨⟨true,566⟩,⟨true,28⟩⟩,
        ⟨⟨true,160⟩,⟨false,375⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14912415330075⟩,⟨false,14927095109800⟩⟩, [
        ⟨⟨false,14845698005380⟩,⟨false,14860406473749⟩⟩,
        ⟨⟨true,1343610142904⟩,⟨true,1340938051575⟩⟩,
        ⟨⟨false,132859187750⟩,⟨false,133237996038⟩⟩,
        ⟨⟨true,13628821061⟩,⟨true,13578486481⟩⟩, ⟨⟨false,1423932362⟩,⟨false,1430414466⟩⟩,
        ⟨⟨true,152587608⟩,⟨true,151767270⟩⟩, ⟨⟨false,16391671⟩,⟨false,16494711⟩⟩,
        ⟨⟨true,1801309⟩,⟨true,1788058⟩⟩, ⟨⟨false,196523⟩,⟨false,198638⟩⟩,
        ⟨⟨true,22268⟩,⟨true,21503⟩⟩, ⟨⟨false,2201⟩,⟨false,2813⟩⟩, ⟨⟨true,580⟩,⟨false,8⟩⟩], [
        ⟨⟨false,14912415330075⟩,⟨false,14927095109800⟩⟩,
        ⟨⟨true,1350432718220⟩,⟨true,1347757229066⟩⟩,
        ⟨⟨false,133574335519⟩,⟨false,133954137725⟩⟩,
        ⟨⟨true,13705220819⟩,⟨true,13654713340⟩⟩, ⟨⟨false,1432165730⟩,⟨false,1438673704⟩⟩,
        ⟨⟨true,153489492⟩,⟨true,152665552⟩⟩, ⟨⟨false,16490499⟩,⟨false,16594018⟩⟩,
        ⟨⟨true,1812314⟩,⟨true,1799009⟩⟩, ⟨⟨false,197735⟩,⟨false,199866⟩⟩,
        ⟨⟨true,22404⟩,⟨true,21642⟩⟩, ⟨⟨false,2220⟩,⟨false,2828⟩⟩, ⟨⟨true,582⟩,⟨false,4⟩⟩,
        ⟨⟨true,176⟩,⟨false,407⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14924143335540⟩,⟨false,14938832775508⟩⟩, [
        ⟨⟨false,14857399640342⟩,⟨false,14872117807167⟩⟩,
        ⟨⟨true,1342827553107⟩,⟨true,1340154034787⟩⟩,
        ⟨⟨false,132911753675⟩,⟨false,133290715238⟩⟩,
        ⟨⟨true,13625274750⟩,⟨true,13574925932⟩⟩, ⟨⟨false,1424172645⟩,⟨false,1430656000⟩⟩,
        ⟨⟨true,152571279⟩,⟨true,151750792⟩⟩, ⟨⟨false,16392766⟩,⟨false,16495859⟩⟩,
        ⟨⟨true,1801257⟩,⟨true,1787958⟩⟩, ⟨⟨false,196507⟩,⟨false,198670⟩⟩,
        ⟨⟨true,22284⟩,⟨true,21471⟩⟩, ⟨⟨false,2185⟩,⟨false,2845⟩⟩, ⟨⟨true,596⟩,⟨false,40⟩⟩], [
        ⟨⟨false,14924143335540⟩,⟨false,14938832775508⟩⟩,
        ⟨⟨true,1349648349315⟩,⟨true,1346971433860⟩⟩,
        ⟨⟨false,133627021992⟩,⟨false,134006977565⟩⟩,
        ⟨⟨true,13701666301⟩,⟨true,13651144575⟩⟩, ⟨⟨false,1432406575⟩,⟨false,1438915799⟩⟩,
        ⟨⟨true,153473123⟩,⟨true,152649036⟩⟩, ⟨⟨false,16491595⟩,⟨false,16595170⟩⟩,
        ⟨⟨true,1812262⟩,⟨true,1798909⟩⟩, ⟨⟨false,197719⟩,⟨false,199898⟩⟩,
        ⟨⟨true,22420⟩,⟨true,21610⟩⟩, ⟨⟨false,2204⟩,⟨false,2860⟩⟩, ⟨⟨true,598⟩,⟨false,36⟩⟩,
        ⟨⟨true,192⟩,⟨false,439⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14930747350864⟩,⟨false,14945443401150⟩⟩, [
        ⟨⟨false,14863981154233⟩,⟨false,14878705952700⟩⟩,
        ⟨⟨true,1342285080770⟩,⟨true,1339610552855⟩⟩,
        ⟨⟨false,132956595802⟩,⟨false,133335681184⟩⟩,
        ⟨⟨true,13621557234⟩,⟨true,13571194604⟩⟩, ⟨⟨false,1424481729⟩,⟨false,1430966544⟩⟩,
        ⟨⟨true,152545526⟩,⟨true,151724851⟩⟩, ⟨⟨false,16394896⟩,⟨false,16498052⟩⟩,
        ⟨⟨true,1801101⟩,⟨true,1787751⟩⟩, ⟨⟨false,196498⟩,⟨false,198709⟩⟩,
        ⟨⟨true,22300⟩,⟨true,21439⟩⟩, ⟨⟨false,2169⟩,⟨false,2877⟩⟩, ⟨⟨true,612⟩,⟨false,72⟩⟩], [
        ⟨⟨false,14930747350864⟩,⟨false,14945443401150⟩⟩,
        ⟨⟨true,1349104011487⟩,⟨true,1346426086533⟩⟩,
        ⟨⟨false,133672019220⟩,⟨false,134052098763⟩⟩,
        ⟨⟨true,13697935852⟩,⟨true,13647400289⟩⟩, ⟨⟨false,1432716740⟩,⟨false,1439227425⟩⟩,
        ⟨⟨true,153447280⟩,⟨true,152623003⟩⟩, ⟨⟨false,16493734⟩,⟨false,16597371⟩⟩,
        ⟨⟨true,1812105⟩,⟨true,1798701⟩⟩, ⟨⟨false,197710⟩,⟨false,199937⟩⟩,
        ⟨⟨true,22436⟩,⟨true,21578⟩⟩, ⟨⟨false,2188⟩,⟨false,2892⟩⟩, ⟨⟨true,614⟩,⟨false,68⟩⟩,
        ⟨⟨true,208⟩,⟨false,471⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14934432561292⟩,⟨false,14949132970659⟩⟩, [
        ⟨⟨false,14867648627250⟩,⟨false,14882377794485⟩⟩,
        ⟨⟨true,1341925488668⟩,⟨true,1339250259284⟩⟩,
        ⟨⟨false,132991926651⟩,⟨false,133371108409⟩⟩,
        ⟨⟨true,13618078746⟩,⟨true,13567703687⟩⟩, ⟨⟨false,1424824908⟩,⟨false,1431311263⟩⟩,
        ⟨⟨true,152511619⟩,⟨true,151690721⟩⟩, ⟨⟨false,16398234⟩,⟨false,16501458⟩⟩,
        ⟨⟨true,1800791⟩,⟨true,1787391⟩⟩, ⟨⟨false,196507⟩,⟨false,198766⟩⟩,
        ⟨⟨true,22316⟩,⟨true,21407⟩⟩, ⟨⟨false,2153⟩,⟨false,2909⟩⟩, ⟨⟨true,628⟩,⟨false,104⟩⟩], [
        ⟨⟨false,14934432561292⟩,⟨false,14949132970659⟩⟩,
        ⟨⟨true,1348742672984⟩,⟨true,1346064046145⟩⟩,
        ⟨⟨false,133707522377⟩,⟨false,134087698471⟩⟩,
        ⟨⟨true,13694440328⟩,⟨true,13643892304⟩⟩, ⟨⟨false,1433061608⟩,⟨false,1439573836⟩⟩,
        ⟨⟨true,153413205⟩,⟨true,152588706⟩⟩, ⟨⟨false,16497089⟩,⟨false,16600794⟩⟩,
        ⟨⟨true,1811793⟩,⟨true,1798338⟩⟩, ⟨⟨false,197719⟩,⟨false,199994⟩⟩,
        ⟨⟨true,22452⟩,⟨true,21546⟩⟩, ⟨⟨false,2172⟩,⟨false,2924⟩⟩, ⟨⟨true,630⟩,⟨false,100⟩⟩,
        ⟨⟨true,224⟩,⟨false,503⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14936470479814⟩,⟨false,14951173679907⟩⟩, [
        ⟨⟨false,14869673362871⟩,⟨false,14884405323487⟩⟩,
        ⟨⟨true,1341695166957⟩,⟨true,1339019460380⟩⟩,
        ⟨⟨false,133018167461⟩,⟨false,133397422098⟩⟩,
        ⟨⟨true,13615084470⟩,⟨true,13564698860⟩⟩, ⟨⟨false,1425167096⟩,⟨false,1431654950⟩⟩,
        ⟨⟨true,152472468⟩,⟨true,151651329⟩⟩, ⟨⟨false,16402702⟩,⟨false,16505998⟩⟩,
        ⟨⟨true,1800300⟩,⟨true,1786848⟩⟩, ⟨⟨false,196542⟩,⟨false,198850⟩⟩,
        ⟨⟨true,22332⟩,⟨true,21375⟩⟩, ⟨⟨false,2137⟩,⟨false,2941⟩⟩, ⟨⟨true,644⟩,⟨false,136⟩⟩], [
        ⟨⟨false,14936470479814⟩,⟨false,14951173679907⟩⟩,
        ⟨⟨true,1348510846965⟩,⟨true,1345831742163⟩⟩,
        ⟨⟨false,133733935113⟩,⟨false,134114184299⟩⟩,
        ⟨⟨true,13691426372⟩,⟨true,13640867757⟩⟩, ⟨⟨false,1433406055⟩,⟨false,1439919784⟩⟩,
        ⟨⟨true,153373798⟩,⟨true,152549055⟩⟩, ⟨⟨false,16501587⟩,⟨false,16605363⟩⟩,
        ⟨⟨true,1811298⟩,⟨true,1797790⟩⟩, ⟨⟨false,197755⟩,⟨false,200079⟩⟩,
        ⟨⟨true,22468⟩,⟨true,21514⟩⟩, ⟨⟨false,2156⟩,⟨false,2956⟩⟩, ⟨⟨true,646⟩,⟨false,132⟩⟩,
        ⟨⟨true,240⟩,⟨false,535⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,804999584622⟩,⟨true,795182516516⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,804999584622⟩,⟨true,795182516516⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z15B0
