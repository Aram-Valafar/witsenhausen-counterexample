import Discharge.CalEarly.P3Z91D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z91B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z91D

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

private def midA : Iv := ⟨⟨false,22707310715581⟩,⟨false,22709349875874⟩⟩
private def halfA : Iv := ⟨⟨false,4015790056449⟩,⟨false,4015853408097⟩⟩
private def midB : Iv := ⟨⟨false,30747578000223⟩,⟨false,30748629256194⟩⟩
private def halfB : Iv := ⟨⟨false,4023425972222⟩,⟨false,4024477228193⟩⟩
private def midDiff : Iv := ⟨⟨true,8040267284644⟩,⟨true,8039279380316⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141284913713⟩,⟨true,4141227533328⟩⟩,
    ⟨⟨false,132058166833⟩,⟨false,132059094791⟩⟩, ⟨⟨false,1180746748⟩,⟨false,1180837655⟩⟩,
    ⟨⟨true,13612415⟩,⟨true,13612282⟩⟩, ⟨⟨true,1048785⟩,⟨true,1048693⟩⟩,
    ⟨⟨false,10886⟩,⟨false,10890⟩⟩, ⟨⟨false,1364⟩,⟨false,1368⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141229849472⟩,⟨false,4141282633415⟩⟩,
    ⟨⟨false,127681657576⟩,⟨false,127717681570⟩⟩, ⟨⟨false,1379480412⟩,⟨false,1380152820⟩⟩,
    ⟨⟨true,11042215⟩,⟨true,11029395⟩⟩, ⟨⟨true,1167996⟩,⟨true,1166710⟩⟩,
    ⟨⟨false,3931⟩,⟨false,3954⟩⟩, ⟨⟨false,1682⟩,⟨false,1691⟩⟩, ⟨⟨false,18⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1846436689215⟩,⟨false,1847045297353⟩⟩, [
        ⟨⟨false,1834834380442⟩,⟨false,1835449364099⟩⟩,
        ⟨⟨true,205947304595⟩,⟨true,205775410525⟩⟩,
        ⟨⟨false,23109291960⟩,⟨false,23140388956⟩⟩, ⟨⟨true,2603641173⟩,⟨true,2598791348⟩⟩,
        ⟨⟨false,292645547⟩,⟨false,293347057⟩⟩, ⟨⟨true,33095274⟩,⟨true,32998277⟩⟩,
        ⟨⟨false,3725723⟩,⟨false,3738760⟩⟩, ⟨⟨true,422933⟩,⟨true,421191⟩⟩,
        ⟨⟨false,47664⟩,⟨false,47917⟩⟩, ⟨⟨true,5458⟩,⟨true,5382⟩⟩,
        ⟨⟨false,587⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1846436689215⟩,⟨false,1847045297353⟩⟩,
        ⟨⟨true,207252033250⟩,⟨true,207080176488⟩⟩,
        ⟨⟨false,23256220646⟩,⟨false,23287391456⟩⟩, ⟨⟨true,2620226063⟩,⟨true,2615358946⟩⟩,
        ⟨⟨false,294516163⟩,⟨false,295220654⟩⟩, ⟨⟨true,33307208⟩,⟨true,33209757⟩⟩,
        ⟨⟨false,3749662⟩,⟨false,3762765⟩⟩, ⟨⟨true,425654⟩,⟨true,423906⟩⟩,
        ⟨⟨false,47971⟩,⟨false,48226⟩⟩, ⟨⟨true,5491⟩,⟨true,5415⟩⟩,
        ⟨⟨false,594⟩,⟨false,647⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3189153075078⟩,⟨false,3190153164444⟩⟩, [
        ⟨⟨false,3171148612173⟩,⟨false,3172159634451⟩⟩,
        ⟨⟨true,336520744394⟩,⟨true,336235288711⟩⟩,
        ⟨⟨false,35868973526⟩,⟨false,35918671495⟩⟩, ⟨⟨true,3856441886⟩,⟨true,3849018487⟩⟩,
        ⟨⟨false,415365258⟩,⟨false,416394783⟩⟩, ⟨⟨true,45202270⟩,⟨true,45065413⟩⟩,
        ⟨⟨false,4914339⟩,⟨false,4932094⟩⟩, ⟨⟨true,540772⟩,⟨true,538456⟩⟩,
        ⟨⟨false,59235⟩,⟨false,59590⟩⟩, ⟨⟨true,6639⟩,⟨true,6506⟩⟩,
        ⟨⟨false,676⟩,⟨false,779⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3189153075078⟩,⟨false,3190153164444⟩⟩,
        ⟨⟨true,338452708507⟩,⟨true,338167359275⟩⟩,
        ⟨⟨false,36077477609⟩,⟨false,36127280459⟩⟩, ⟨⟨true,3879088451⟩,⟨true,3871640901⟩⟩,
        ⟨⟨false,417832285⟩,⟨false,418865852⟩⟩, ⟨⟨true,45473196⟩,⟨true,45335742⟩⟩,
        ⟨⟨false,4944093⟩,⟨false,4961933⟩⟩, ⟨⟨true,544072⟩,⟨true,541746⟩⟩,
        ⟨⟨false,59600⟩,⟨false,59958⟩⟩, ⟨⟨true,6675⟩,⟨true,6544⟩⟩,
        ⟨⟨false,683⟩,⟨false,786⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4157466078327⟩,⟨false,4158711686435⟩⟩, [
        ⟨⟨false,4136116488129⟩,⟨false,4137376098832⟩⟩,
        ⟨⟨true,416720485383⟩,⟨true,416360332406⟩⟩,
        ⟨⟨false,42539066086⟩,⟨false,42599601723⟩⟩, ⟨⟨true,4414400058⟩,⟨true,4405676581⟩⟩,
        ⟨⟨false,461936743⟩,⟨false,463109013⟩⟩, ⟨⟨true,49122941⟩,⟨true,48971160⟩⟩,
        ⟨⟨false,5242662⟩,⟨false,5261955⟩⟩, ⟨⟨true,568600⟩,⟨true,566105⟩⟩,
        ⟨⟨false,61549⟩,⟨false,61964⟩⟩, ⟨⟨true,6864⟩,⟨true,6680⟩⟩,
        ⟨⟨false,668⟩,⟨false,820⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4157466078327⟩,⟨false,4158711686435⟩⟩,
        ⟨⟨true,418931564547⟩,⟨true,418571575209⟩⟩,
        ⟨⟨false,42770926625⟩,⟨false,42831579415⟩⟩, ⟨⟨true,4439007944⟩,⟨true,4430257824⟩⟩,
        ⟨⟨false,464568440⟩,⟨false,465745092⟩⟩, ⟨⟨true,49407780⟩,⟨true,49255367⟩⟩,
        ⟨⟨false,5273588⟩,⟨false,5292969⟩⟩, ⟨⟨true,572002⟩,⟨true,569493⟩⟩,
        ⟨⟨false,61922⟩,⟨false,62341⟩⟩, ⟨⟨true,6901⟩,⟨true,6718⟩⟩,
        ⟨⟨false,676⟩,⟨false,827⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4849980537587⟩,⟨false,4851375447729⟩⟩, [
        ⟨⟨false,4827005543940⟩,⟨false,4828416399180⟩⟩,
        ⟨⟨true,464006556736⟩,⟨true,463597351163⟩⟩,
        ⟨⟨false,45781007509⟩,⟨false,45847649336⟩⟩, ⟨⟨true,4638344365⟩,⟨true,4629005732⟩⟩,
        ⟨⟨false,477377395⟩,⟨false,478606071⟩⟩, ⟨⟨true,50199191⟩,⟨true,50042478⟩⟩,
        ⟨⟨false,5317233⟩,⟨false,5336972⟩⟩, ⟨⟨true,573865⟩,⟨true,571295⟩⟩,
        ⟨⟨false,61890⟩,⟨false,62357⟩⟩, ⟨⟨true,6913⟩,⟨true,6681⟩⟩,
        ⟨⟨false,652⟩,⟨false,852⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4849980537587⟩,⟨false,4851375447729⟩⟩,
        ⟨⟨true,466329570637⟩,⟨true,465920564453⟩⟩,
        ⟨⟨false,46020609574⟩,⟨false,46087373055⟩⟩, ⟨⟨true,4663490198⟩,⟨true,4654124114⟩⟩,
        ⟨⟨false,480046488⟩,⟨false,481279642⟩⟩, ⟨⟨true,50486648⟩,⟨true,50329297⟩⟩,
        ⟨⟨false,5348343⟩,⟨false,5368170⟩⟩, ⟨⟨true,577278⟩,⟨true,574694⟩⟩,
        ⟨⟨false,62265⟩,⟨false,62735⟩⟩, ⟨⟨true,6950⟩,⟨true,6719⟩⟩,
        ⟨⟨false,660⟩,⟨false,859⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5341141151109⟩,⟨false,5342623331796⟩⟩, [
        ⟨⟨false,5317454285853⟩,⟨false,5318953550160⟩⟩,
        ⟨⟨true,490346153666⟩,⟨true,489904718816⟩⟩,
        ⟨⟨false,47200917384⟩,⟨false,47270837735⟩⟩, ⟨⟨true,4715711382⟩,⟨true,4706108095⟩⟩,
        ⟨⟨false,481588587⟩,⟨false,482836646⟩⟩, ⟨⟨true,50431848⟩,⟨true,50273760⟩⟩,
        ⟨⟨false,5329988⟩,⟨false,5349852⟩⟩, ⟨⟨true,574602⟩,⟨true,571980⟩⟩,
        ⟨⟨false,61905⟩,⟨false,62421⟩⟩, ⟨⟨true,6945⟩,⟨true,6665⟩⟩,
        ⟨⟨false,636⟩,⟨false,884⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5341141151109⟩,⟨false,5342623331796⟩⟩,
        ⟨⟨true,492707804923⟩,⟨true,492266587377⟩⟩,
        ⟨⟨false,47442630740⟩,⟨false,47512674241⟩⟩, ⟨⟨true,4740973401⟩,⟨true,4731342439⟩⟩,
        ⟨⟨false,484264085⟩,⟨false,485516640⟩⟩, ⟨⟨true,50719664⟩,⟨true,50560931⟩⟩,
        ⟨⟨false,5361118⟩,⟨false,5381068⟩⟩, ⟨⟨true,578016⟩,⟨true,575379⟩⟩,
        ⟨⟨false,62280⟩,⟨false,62799⟩⟩, ⟨⟨true,6982⟩,⟨true,6703⟩⟩,
        ⟨⟨false,644⟩,⟨false,891⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5686602787601⟩,⟨false,5688133269889⟩⟩, [
        ⟨⟨false,5662651634072⟩,⟨false,5664199798720⟩⟩,
        ⟨⟨true,503774310791⟩,⟨true,503311627303⟩⟩,
        ⟨⟨false,47727869091⟩,⟨false,47799419532⟩⟩, ⟨⟨true,4736757132⟩,⟨true,4727056042⟩⟩,
        ⟨⟨false,482430246⟩,⟨false,483683642⟩⟩, ⟨⟨true,50466290⟩,⟨true,50307899⟩⟩,
        ⟨⟨false,5331364⟩,⟨false,5351287⟩⟩, ⟨⟨true,574686⟩,⟨true,572014⟩⟩,
        ⟨⟨false,61889⟩,⟨false,62453⟩⟩, ⟨⟨true,6977⟩,⟨true,6649⟩⟩,
        ⟨⟨false,620⟩,⟨false,916⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5686602787601⟩,⟨false,5688133269889⟩⟩,
        ⟨⟨true,506146461307⟩,⟨true,505684001989⟩⟩,
        ⟨⟨false,47970004570⟩,⟨false,48041678593⟩⟩, ⟨⟨true,4762036327⟩,⟨true,4752307516⟩⟩,
        ⟨⟨false,485106442⟩,⟨false,486364343⟩⟩, ⟨⟨true,50754136⟩,⟨true,50595100⟩⟩,
        ⟨⟨false,5362494⟩,⟨false,5382503⟩⟩, ⟨⟨true,578100⟩,⟨true,575414⟩⟩,
        ⟨⟨false,62264⟩,⟨false,62831⟩⟩, ⟨⟨true,7014⟩,⟨true,6687⟩⟩,
        ⟨⟨false,628⟩,⟨false,923⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5927569872195⟩,⟨false,5929124933116⟩⟩, [
        ⟨⟨false,5903547004959⟩,⟨false,5905120007299⟩⟩,
        ⟨⟨true,509562385663⟩,⟨true,509085602899⟩⟩,
        ⟨⟨false,47870664178⟩,⟨false,47942913646⟩⟩, ⟨⟨true,4740415338⟩,⟨true,4730687111⟩⟩,
        ⟨⟨false,482524813⟩,⟨false,483779203⟩⟩, ⟨⟨true,50468857⟩,⟨true,50310393⟩⟩,
        ⟨⟨false,5331407⟩,⟨false,5351379⟩⟩, ⟨⟨true,574718⟩,⟨true,571998⟩⟩,
        ⟨⟨false,61873⟩,⟨false,62485⟩⟩, ⟨⟨true,7009⟩,⟨true,6633⟩⟩,
        ⟨⟨false,604⟩,⟨false,948⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5927569872195⟩,⟨false,5929124933116⟩⟩,
        ⟨⟨true,511936358008⟩,⟨true,511459801009⟩⟩,
        ⟨⟨false,48112847152⟩,⟨false,48185220290⟩⟩, ⟨⟨true,4765695800⟩,⟨true,4755939851⟩⟩,
        ⟨⟨false,485201042⟩,⟨false,486459940⟩⟩, ⟨⟨true,50756704⟩,⟨true,50597596⟩⟩,
        ⟨⟨false,5362537⟩,⟨false,5382595⟩⟩, ⟨⟨true,578132⟩,⟨true,575398⟩⟩,
        ⟨⟨false,62248⟩,⟨false,62863⟩⟩, ⟨⟨true,7046⟩,⟨true,6671⟩⟩,
        ⟨⟨false,612⟩,⟨false,955⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6094255142727⟩,⟨false,6095820909733⟩⟩, [
        ⟨⟨false,6070223862769⟩,⟨false,6071807632730⟩⟩,
        ⟨⟨true,511077108456⟩,⟨true,510590885058⟩⟩,
        ⟨⟨false,47887329609⟩,⟨false,47959774735⟩⟩, ⟨⟨true,4740623126⟩,⟨true,4730891311⟩⟩,
        ⟨⟨false,482527447⟩,⟨false,483781935⟩⟩, ⟨⟨true,50468921⟩,⟨true,50310408⟩⟩,
        ⟨⟨false,5331391⟩,⟨false,5351411⟩⟩, ⟨⟨true,574750⟩,⟨true,571982⟩⟩,
        ⟨⟨false,61857⟩,⟨false,62517⟩⟩, ⟨⟨true,7041⟩,⟨true,6617⟩⟩,
        ⟨⟨false,588⟩,⟨false,980⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6094255142727⟩,⟨false,6095820909733⟩⟩,
        ⟨⟨true,513451183787⟩,⟨true,512965186180⟩⟩,
        ⟨⟨false,48129513917⟩,⟨false,48202082727⟩⟩, ⟨⟨true,4765903605⟩,⟨true,4756144069⟩⟩,
        ⟨⟨false,485203676⟩,⟨false,486462672⟩⟩, ⟨⟨true,50756768⟩,⟨true,50597611⟩⟩,
        ⟨⟨false,5362521⟩,⟨false,5382627⟩⟩, ⟨⟨true,578164⟩,⟨true,575382⟩⟩,
        ⟨⟨false,62232⟩,⟨false,62895⟩⟩, ⟨⟨true,7078⟩,⟨true,6655⟩⟩,
        ⟨⟨false,596⟩,⟨false,987⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6208598309908⟩,⟨false,6210171378620⟩⟩, [
        ⟨⟨false,6184563926314⟩,⟨false,6186155028490⟩⟩,
        ⟨⟨true,510400415231⟩,⟨true,509907788365⟩⟩,
        ⟨⟨false,47893463571⟩,⟨false,47965994000⟩⟩, ⟨⟨true,4740560427⟩,⟨true,4730827327⟩⟩,
        ⟨⟨false,482528116⟩,⟨false,483782666⟩⟩, ⟨⟨true,50468934⟩,⟨true,50310373⟩⟩,
        ⟨⟨false,5331375⟩,⟨false,5351443⟩⟩, ⟨⟨true,574767⟩,⟨true,571951⟩⟩,
        ⟨⟨false,61841⟩,⟨false,62549⟩⟩, ⟨⟨true,7058⟩,⟨true,6586⟩⟩,
        ⟨⟨false,572⟩,⟨false,1012⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6208598309908⟩,⟨false,6210171378620⟩⟩,
        ⟨⟨true,512774458743⟩,⟨true,512282057963⟩⟩,
        ⟨⟨false,48135648227⟩,⟨false,48208302340⟩⟩, ⟨⟨true,4765840902⟩,⟨true,4756080081⟩⟩,
        ⟨⟨false,485204345⟩,⟨false,486463403⟩⟩, ⟨⟨true,50756781⟩,⟨true,50597576⟩⟩,
        ⟨⟨false,5362505⟩,⟨false,5382659⟩⟩, ⟨⟨true,578181⟩,⟨true,575351⟩⟩,
        ⟨⟨false,62216⟩,⟨false,62927⟩⟩, ⟨⟨true,7095⟩,⟨true,6624⟩⟩,
        ⟨⟨false,580⟩,⟨false,1019⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6286383261133⟩,⟨false,6287964577903⟩⟩, [
        ⟨⟨false,6262330922547⟩,⟨false,6263930357367⟩⟩,
        ⟨⟨true,508768002313⟩,⟨true,508270970026⟩⟩,
        ⟨⟨false,47929196061⟩,⟨false,48001902716⟩⟩, ⟨⟨true,4739748202⟩,⟨true,4730008970⟩⟩,
        ⟨⟨false,482547187⟩,⟨false,483801958⟩⟩, ⟨⟨true,50468495⟩,⟨true,50309883⟩⟩,
        ⟨⟨false,5331365⟩,⟨false,5351481⟩⟩, ⟨⟨true,574783⟩,⟨true,571919⟩⟩,
        ⟨⟨false,61825⟩,⟨false,62581⟩⟩, ⟨⟨true,7074⟩,⟨true,6554⟩⟩,
        ⟨⟨false,556⟩,⟨false,1044⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6286383261133⟩,⟨false,6287964577903⟩⟩,
        ⟨⟨true,511141637569⟩,⟨true,510644832476⟩⟩,
        ⟨⟨false,48171390309⟩,⟨false,48244220649⟩⟩, ⟨⟨true,4765028442⟩,⟨true,4755261493⟩⟩,
        ⟨⟨false,485223422⟩,⟨false,486482699⟩⟩, ⟨⟨true,50756342⟩,⟨true,50597086⟩⟩,
        ⟨⟨false,5362495⟩,⟨false,5382697⟩⟩, ⟨⟨true,578197⟩,⟨true,575319⟩⟩,
        ⟨⟨false,62200⟩,⟨false,62959⟩⟩, ⟨⟨true,7111⟩,⟨true,6592⟩⟩,
        ⟨⟨false,564⟩,⟨false,1051⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6338859475068⟩,⟨false,6340448585979⟩⟩, [
        ⟨⟨false,6314772296155⟩,⟨false,6316379623273⟩⟩,
        ⟨⟨true,506873278232⟩,⟨true,506373179741⟩⟩,
        ⟨⟨false,47998648842⟩,⟨false,48071566157⟩⟩, ⟨⟨true,4737166352⟩,⟨true,4727415630⟩⟩,
        ⟨⟨false,482644441⟩,⟨false,483899828⟩⟩, ⟨⟨true,50464807⟩,⟨true,50306120⟩⟩,
        ⟨⟨false,5331485⟩,⟨false,5351650⟩⟩, ⟨⟨true,574799⟩,⟨true,571887⟩⟩,
        ⟨⟨false,61809⟩,⟨false,62613⟩⟩, ⟨⟨true,7090⟩,⟨true,6522⟩⟩,
        ⟨⟨false,540⟩,⟨false,1076⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6338859475068⟩,⟨false,6340448585979⟩⟩,
        ⟨⟨true,509245618330⟩,⟨true,508745748829⟩⟩,
        ⟨⟨false,48240891893⟩,⟨false,48313932884⟩⟩, ⟨⟨true,4762444732⟩,⟨true,4752666290⟩⟩,
        ⟨⟨false,485320746⟩,⟨false,486580646⟩⟩, ⟨⟨true,50752651⟩,⟨true,50593321⟩⟩,
        ⟨⟨false,5362615⟩,⟨false,5382866⟩⟩, ⟨⟨true,578213⟩,⟨true,575287⟩⟩,
        ⟨⟨false,62184⟩,⟨false,62991⟩⟩, ⟨⟨true,7127⟩,⟨true,6560⟩⟩,
        ⟨⟨false,548⟩,⟨false,1083⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6373967867757⟩,⟨false,6375563695926⟩⟩, [
        ⟨⟨false,6349834025908⟩,⟨false,6351448160880⟩⟩,
        ⟨⟨true,505073372242⟩,⟨true,504571118081⟩⟩,
        ⟨⟨false,48091716445⟩,⟨false,48164841707⟩⟩, ⟨⟨true,4732319393⟩,⟨true,4722553091⟩⟩,
        ⟨⟨false,482898631⟩,⟨false,484155125⟩⟩, ⟨⟨true,50451406⟩,⟨true,50292604⟩⟩,
        ⟨⟨false,5332175⟩,⟨false,5352393⟩⟩, ⟨⟨true,574784⟩,⟨true,571824⟩⟩,
        ⟨⟨false,61793⟩,⟨false,62645⟩⟩, ⟨⟨true,7106⟩,⟨true,6490⟩⟩,
        ⟨⟨false,524⟩,⟨false,1108⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6373967867757⟩,⟨false,6375563695926⟩⟩,
        ⟨⟨true,507443282240⟩,⟨true,506941259167⟩⟩,
        ⟨⟨false,48334086956⟩,⟨false,48407335894⟩⟩, ⟨⟨true,4757591043⟩,⟨true,4747797016⟩⟩,
        ⟨⟨false,485575294⟩,⟨false,486836303⟩⟩, ⟨⟨true,50739231⟩,⟨true,50579785⟩⟩,
        ⟨⟨false,5363307⟩,⟨false,5383610⟩⟩, ⟨⟨true,578198⟩,⟨true,575224⟩⟩,
        ⟨⟨false,62168⟩,⟨false,63023⟩⟩, ⟨⟨true,7143⟩,⟨true,6528⟩⟩,
        ⟨⟨false,532⟩,⟨false,1115⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6397261699976⟩,⟨false,6398862989220⟩⟩, [
        ⟨⟨false,6373075939423⟩,⟨false,6374695609663⟩⟩,
        ⟨⟨true,503525334954⟩,⟨true,503021553676⟩⟩,
        ⟨⟨false,48195268711⟩,⟨false,48268580620⟩⟩, ⟨⟨true,4725362393⟩,⟨true,4715578108⟩⟩,
        ⟨⟨false,483368020⟩,⟨false,484626120⟩⟩, ⟨⟨true,50419622⟩,⟨true,50260644⟩⟩,
        ⟨⟨false,5334315⟩,⟨false,5354590⟩⟩, ⟨⟨true,574661⟩,⟨true,571653⟩⟩,
        ⟨⟨false,61779⟩,⟨false,62679⟩⟩, ⟨⟨true,7122⟩,⟨true,6458⟩⟩,
        ⟨⟨false,508⟩,⟨false,1140⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6397261699976⟩,⟨false,6398862989220⟩⟩,
        ⟨⟨true,505891756967⟩,⟨true,505388208786⟩⟩,
        ⟨⟨false,48437874571⟩,⟨false,48511310195⟩⟩, ⟨⟨true,4750618094⟩,⟨true,4740806073⟩⟩,
        ⟨⟨false,486045770⟩,⟨false,487308385⟩⟩, ⟨⟨true,50707375⟩,⟨true,50547750⟩⟩,
        ⟨⟨false,5365452⟩,⟨false,5385814⟩⟩, ⟨⟨true,578075⟩,⟨true,575052⟩⟩,
        ⟨⟨false,62154⟩,⟨false,63057⟩⟩, ⟨⟨true,7159⟩,⟨true,6496⟩⟩,
        ⟨⟨false,516⟩,⟨false,1147⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6412588534906⟩,⟨false,6414194083003⟩⟩, [
        ⟨⟨false,6388351192721⟩,⟨false,6389975177783⟩⟩,
        ⟨⟨true,502273689346⟩,⟨true,501768810329⟩⟩,
        ⟨⟨false,48298121194⟩,⟨false,48371591573⟩⟩, ⟨⟨true,4716886103⟩,⟨true,4707083250⟩⟩,
        ⟨⟨false,484068575⟩,⟨false,485328676⟩⟩, ⟨⟨true,50361579⟩,⟨true,50202353⟩⟩,
        ⟨⟨false,5339117⟩,⟨false,5359462⟩⟩, ⟨⟨true,574283⟩,⟨true,571226⟩⟩,
        ⟨⟨false,61789⟩,⟨false,62737⟩⟩, ⟨⟨true,7138⟩,⟨true,6426⟩⟩,
        ⟨⟨false,492⟩,⟨false,1172⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6412588534906⟩,⟨false,6414194083003⟩⟩,
        ⟨⟨true,504635860359⟩,⟨true,504131216309⟩⟩,
        ⟨⟨false,48541078394⟩,⟨false,48614672577⟩⟩, ⟨⟨true,4742112680⟩,⟨true,4732282069⟩⟩,
        ⟨⟨false,486748747⟩,⟨false,488013363⟩⟩, ⟨⟨true,50649129⟩,⟨true,50489257⟩⟩,
        ⟨⟨false,5370270⟩,⟨false,5390703⟩⟩, ⟨⟨true,577696⟩,⟨true,574623⟩⟩,
        ⟨⟨false,62164⟩,⟨false,63115⟩⟩, ⟨⟨true,7175⟩,⟨true,6464⟩⟩,
        ⟨⟨false,500⟩,⟨false,1179⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6422589583968⟩,⟨false,6424198348469⟩⟩, [
        ⟨⟨false,6398304827601⟩,⟨false,6399932068594⟩⟩,
        ⟨⟨true,501304839254⟩,⟨true,500799158216⟩⟩,
        ⟨⟨false,48392618414⟩,⟨false,48466218492⟩⟩, ⟨⟨true,4707650260⟩,⟨true,4697829583⟩⟩,
        ⟨⟨false,484973122⟩,⟨false,486235469⟩⟩, ⟨⟨true,50272828⟩,⟨true,50113291⟩⟩,
        ⟨⟨false,5347823⟩,⟨false,5368248⟩⟩, ⟨⟨true,573448⟩,⟨true,570338⟩⟩,
        ⟨⟨false,61850⟩,⟨false,62846⟩⟩, ⟨⟨true,7154⟩,⟨true,6394⟩⟩,
        ⟨⟨false,476⟩,⟨false,1204⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6422589583968⟩,⟨false,6424198348469⟩⟩,
        ⟨⟨true,503662376058⟩,⟨true,503156931392⟩⟩,
        ⟨⟨false,48636029479⟩,⟨false,48709753488⟩⟩, ⟨⟨true,4732832295⟩,⟨true,4722983822⟩⟩,
        ⟨⟨false,487657675⟩,⟨false,488924543⟩⟩, ⟨⟨true,50559946⟩,⟨true,50399762⟩⟩,
        ⟨⟨false,5379018⟩,⟨false,5399528⟩⟩, ⟨⟨true,576856⟩,⟨true,573729⟩⟩,
        ⟨⟨false,62225⟩,⟨false,63224⟩⟩, ⟨⟨true,7191⟩,⟨true,6432⟩⟩,
        ⟨⟨false,484⟩,⟨false,1211⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6429061310759⟩,⟨false,6430672441696⟩⟩, [
        ⟨⟨false,6404735412917⟩,⟨false,6406365046559⟩⟩,
        ⟨⟨true,500579496460⟩,⟨true,500073231849⟩⟩,
        ⟨⟨false,48474560022⟩,⟨false,48548263363⟩⟩, ⟨⟨true,4698379125⟩,⟨true,4688542238⟩⟩,
        ⟨⟨false,486023705⟩,⟨false,487288427⟩⟩, ⟨⟨true,50153611⟩,⟨true,49993709⟩⟩,
        ⟨⟨false,5361354⟩,⟨false,5381868⟩⟩, ⟨⟨true,571928⟩,⟨true,568767⟩⟩,
        ⟨⟨false,62002⟩,⟨false,63048⟩⟩, ⟨⟨true,7158⟩,⟨true,6350⟩⟩,
        ⟨⟨false,460⟩,⟨false,1236⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6429061310759⟩,⟨false,6430672441696⟩⟩,
        ⟨⟨true,502932378265⟩,⟨true,502426350870⟩⟩,
        ⟨⟨false,48718498585⟩,⟨false,48792326032⟩⟩, ⟨⟨true,4723501289⟩,⟨true,4713636557⟩⟩,
        ⟨⟨false,488715064⟩,⟨false,489984314⟩⟩, ⟨⟨true,50439954⟩,⟨true,50279404⟩⟩,
        ⟨⟨false,5392636⟩,⟨false,5413235⟩⟩, ⟨⟨true,575327⟩,⟨true,572146⟩⟩,
        ⟨⟨false,62379⟩,⟨false,63426⟩⟩, ⟨⟨true,7195⟩,⟨true,6388⟩⟩,
        ⟨⟨false,468⟩,⟨false,1243⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5080274438263⟩,⟨false,5086391984893⟩⟩, [
        ⟨⟨false,5050444332510⟩,⟨false,5056566943943⟩⟩,
        ⟨⟨true,548421287480⟩,⟨true,547334726881⟩⟩,
        ⟨⟨false,59396667512⟩,⟨false,59561118460⟩⟩, ⟨⟨true,6477323983⟩,⟨true,6454327633⟩⟩,
        ⟨⟨false,702284568⟩,⟨false,705352191⟩⟩, ⟨⟨true,76910688⟩,⟨true,76513999⟩⟩,
        ⟨⟨false,8346903⟩,⟨false,8397115⟩⟩, ⟨⟨true,917980⟩,⟨true,911701⟩⟩,
        ⟨⟨false,99691⟩,⟨false,100495⟩⟩, ⟨⟨true,11035⟩,⟨true,10896⟩⟩,
        ⟨⟨false,1172⟩,⟨false,1236⟩⟩, ⟨⟨true,159⟩,⟨true,106⟩⟩], [
        ⟨⟨false,5080274438263⟩,⟨false,5086391984893⟩⟩,
        ⟨⟨true,551664813362⟩,⟨true,550576234130⟩⟩,
        ⟨⟨false,59749373162⟩,⟨false,59914327019⟩⟩, ⟨⟨true,6515837677⟩,⟨true,6492755266⟩⟩,
        ⟨⟨false,706476672⟩,⟨false,709557142⟩⟩, ⟨⟨true,77370375⟩,⟨true,76971895⟩⟩,
        ⟨⟨false,8396984⟩,⟨false,8447430⟩⟩, ⟨⟨true,923494⟩,⟨true,917183⟩⟩,
        ⟨⟨false,100291⟩,⟨false,101100⟩⟩, ⟨⟨true,11100⟩,⟨true,10960⟩⟩,
        ⟨⟨false,1176⟩,⟨false,1240⟩⟩, ⟨⟨true,160⟩,⟨true,107⟩⟩, ⟨⟨true,12⟩,⟨false,41⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8310722256136⟩,⟨false,8320249318373⟩⟩, [
        ⟨⟨false,8266473409794⟩,⟨false,8276011674223⟩⟩,
        ⟨⟨true,852678088561⟩,⟨true,851013375059⟩⟩,
        ⟨⟨false,88123549805⟩,⟨false,88367268890⟩⟩, ⟨⟨true,9209484741⟩,⟨true,9176609599⟩⟩,
        ⟨⟨false,960711059⟩,⟨false,964944842⟩⟩, ⟨⟨true,101618343⟩,⟨true,101088662⟩⟩,
        ⟨⟨false,10687728⟩,⟨false,10752774⟩⟩, ⟨⟨true,1142962⟩,⟨true,1135027⟩⟩,
        ⟨⟨false,121016⟩,⟨false,122033⟩⟩, ⟨⟨true,13122⟩,⟨true,12914⟩⟩,
        ⟨⟨false,1343⟩,⟨false,1460⟩⟩, ⟨⟨true,203⟩,⟨true,99⟩⟩], [
        ⟨⟨false,8310722256136⟩,⟨false,8320249318373⟩⟩,
        ⟨⟨true,857288610188⟩,⟨true,855621273671⟩⟩,
        ⟨⟨false,88605968082⟩,⟨false,88850361813⟩⟩, ⟨⟨true,9260360737⟩,⟨true,9227372151⟩⟩,
        ⟨⟨false,966078123⟩,⟨false,970328435⟩⟩, ⟨⟨true,102190588⟩,⟨true,101658669⟩⟩,
        ⟨⟨false,10748524⟩,⟨false,10813853⟩⟩, ⟨⟨true,1149509⟩,⟨true,1141533⟩⟩,
        ⟨⟨false,121716⟩,⟨false,122735⟩⟩, ⟨⟨true,13198⟩,⟨true,12989⟩⟩,
        ⟨⟨false,1348⟩,⟨false,1464⟩⟩, ⟨⟨true,204⟩,⟨true,100⟩⟩, ⟨⟨true,28⟩,⟨false,73⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10347788845109⟩,⟨false,10359163025700⟩⟩, [
        ⟨⟨false,10296938687608⟩,⟨false,10308328835466⟩⟩,
        ⟨⟨true,1016227203679⟩,⟨true,1014260635688⟩⟩,
        ⟨⟨false,101281363255⟩,⟨false,101561984514⟩⟩,
        ⟨⟨true,10276645712⟩,⟨true,10239753106⟩⟩, ⟨⟨false,1046820430⟩,⟨false,1051465162⟩⟩,
        ⟨⟨true,108649763⟩,⟨true,108079613⟩⟩, ⟨⟨false,11256598⟩,⟨false,11325557⟩⟩,
        ⟨⟨true,1189741⟩,⟨true,1181409⟩⟩, ⟨⟨false,124784⟩,⟨false,125882⟩⟩,
        ⟨⟨true,13461⟩,⟨true,13201⟩⟩, ⟨⟨false,1343⟩,⟨false,1509⟩⟩, ⟨⟨true,235⟩,⟨true,83⟩⟩], [
        ⟨⟨false,10347788845109⟩,⟨false,10359163025700⟩⟩,
        ⟨⟨true,1021371245116⟩,⟨true,1019401919848⟩⟩,
        ⟨⟨false,101806983428⟩,⟨false,102088333055⟩⟩,
        ⟨⟨true,10331037074⟩,⟨true,10294023113⟩⟩, ⟨⟨false,1052472915⟩,⟨false,1057135111⟩⟩,
        ⟨⟨true,109245388⟩,⟨true,108672896⟩⟩, ⟨⟨false,11319297⟩,⟨false,11388549⟩⟩,
        ⟨⟨true,1196446⟩,⟨true,1188072⟩⟩, ⟨⟨false,125498⟩,⟨false,126596⟩⟩,
        ⟨⟨true,13537⟩,⟨true,13277⟩⟩, ⟨⟨false,1348⟩,⟨false,1513⟩⟩, ⟨⟨true,236⟩,⟨true,84⟩⟩,
        ⟨⟨true,44⟩,⟨false,105⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11621628191810⟩,⟨false,11633968127165⟩⟩, [
        ⟨⟨false,11567966076600⟩,⟨false,11580325042506⟩⟩,
        ⟨⟨true,1100639627124⟩,⟨true,1098517958644⟩⟩,
        ⟨⟨false,106887668365⟩,⟨false,107184803611⟩⟩,
        ⟨⟨true,10652565049⟩,⟨true,10614146024⟩⟩, ⟨⟨false,1071911537⟩,⟨false,1076687660⟩⟩,
        ⟨⟨true,110347978⟩,⟨true,109766961⟩⟩, ⟨⟨false,11370436⟩,⟨false,11440295⟩⟩,
        ⟨⟨true,1197534⟩,⟨true,1189097⟩⟩, ⟨⟨false,125283⟩,⟨false,126432⟩⟩,
        ⟨⟨true,13522⟩,⟨true,13212⟩⟩, ⟨⟨false,1327⟩,⟨false,1541⟩⟩, ⟨⟨true,267⟩,⟨true,67⟩⟩], [
        ⟨⟨false,11621628191810⟩,⟨false,11633968127165⟩⟩,
        ⟨⟨true,1105971462128⟩,⟨true,1103847028241⟩⟩,
        ⟨⟨false,107425873642⟩,⟨false,107723752373⟩⟩,
        ⟨⟨true,10707804776⟩,⟨true,10669262376⟩⟩, ⟨⟨false,1077621129⟩,⟨false,1082414919⟩⟩,
        ⟨⟨true,110947488⟩,⟨true,110364106⟩⟩, ⟨⟨false,11433395⟩,⟨false,11503551⟩⟩,
        ⟨⟨true,1204261⟩,⟨true,1195775⟩⟩, ⟨⟨false,125999⟩,⟨false,127148⟩⟩,
        ⟨⟨true,13598⟩,⟨true,13288⟩⟩, ⟨⟨false,1332⟩,⟨false,1545⟩⟩, ⟨⟨true,268⟩,⟨true,68⟩⟩,
        ⟨⟨true,60⟩,⟨false,137⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12411562597665⟩,⟨false,12424384079910⟩⟩, [
        ⟨⟨false,12356819863018⟩,⟨false,12369662074926⟩⟩,
        ⟨⟨true,1141819274262⟩,⟨true,1139619058287⟩⟩,
        ⟨⟨false,109042197437⟩,⟨false,109346334008⟩⟩,
        ⟨⟨true,10766699317⟩,⟨true,10727754435⟩⟩, ⟨⟨false,1077936162⟩,⟨false,1082748756⟩⟩,
        ⟨⟨true,110671628⟩,⟨true,110088169⟩⟩, ⟨⟨false,11387634⟩,⟨false,11457682⟩⟩,
        ⟨⟨true,1198495⟩,⟨true,1190001⟩⟩, ⟨⟨false,125309⟩,⟨false,126508⟩⟩,
        ⟨⟨true,13554⟩,⟨true,13196⟩⟩, ⟨⟨false,1311⟩,⟨false,1573⟩⟩, ⟨⟨true,299⟩,⟨true,51⟩⟩], [
        ⟨⟨false,12411562597665⟩,⟨false,12424384079910⟩⟩,
        ⟨⟨true,1147208079824⟩,⟨true,1145005109071⟩⟩,
        ⟨⟨false,109583424427⟩,⟨false,109888308223⟩⟩,
        ⟨⟨true,10822100601⟩,⟨true,10783031894⟩⟩, ⟨⟨false,1083654388⟩,⟨false,1088484685⟩⟩,
        ⟨⟨true,111271606⟩,⟨true,110685779⟩⟩, ⟨⟨false,11450620⟩,⟨false,11520964⟩⟩,
        ⟨⟨true,1205223⟩,⟨true,1196680⟩⟩, ⟨⟨false,126025⟩,⟨false,127224⟩⟩,
        ⟨⟨true,13630⟩,⟨true,13272⟩⟩, ⟨⟨false,1316⟩,⟨false,1577⟩⟩, ⟨⟨true,300⟩,⟨true,52⟩⟩,
        ⟨⟨true,76⟩,⟨false,169⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12897336676453⟩,⟨false,12910382163894⟩⟩, [
        ⟨⟨false,12842241236584⟩,⟨false,12855308261734⟩⟩,
        ⟨⟨true,1160224154279⟩,⟨true,1157984476397⟩⟩,
        ⟨⟨false,109745161997⟩,⟨false,110052041060⟩⟩,
        ⟨⟨true,10794060117⟩,⟨true,10754959555⟩⟩, ⟨⟨false,1078999912⟩,⟨false,1083820635⟩⟩,
        ⟨⟨true,110714040⟩,⟨true,110130147⟩⟩, ⟨⟨false,11389284⟩,⟨false,11459398⟩⟩,
        ⟨⟨true,1198587⟩,⟨true,1190044⟩⟩, ⟨⟨false,125293⟩,⟨false,126540⟩⟩,
        ⟨⟨true,13586⟩,⟨true,13180⟩⟩, ⟨⟨false,1295⟩,⟨false,1605⟩⟩, ⟨⟨true,331⟩,⟨true,35⟩⟩], [
        ⟨⟨false,12897336676453⟩,⟨false,12910382163894⟩⟩,
        ⟨⟨true,1165626603533⟩,⟨true,1163384176923⟩⟩,
        ⟨⟨false,110286922714⟩,⟨false,110594549778⟩⟩,
        ⟨⟨true,10849482543⟩,⟨true,10810258083⟩⟩, ⟨⟨false,1084718980⟩,⟨false,1089557406⟩⟩,
        ⟨⟨true,111314053⟩,⟨true,110727790⟩⟩, ⟨⟨false,11452272⟩,⟨false,11522681⟩⟩,
        ⟨⟨true,1205315⟩,⟨true,1196724⟩⟩, ⟨⟨false,126009⟩,⟨false,127256⟩⟩,
        ⟨⟨true,13662⟩,⟨true,13256⟩⟩, ⟨⟨false,1300⟩,⟨false,1609⟩⟩, ⟨⟨true,332⟩,⟨true,36⟩⟩,
        ⟨⟨true,92⟩,⟨false,201⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13193577276526⟩,⟨false,13206715405820⟩⟩, [
        ⟨⟨false,13138397252618⟩,⟨false,13151557225556⟩⟩,
        ⟨⟨true,1167199595195⟩,⟨true,1164940008541⟩⟩,
        ⟨⟨false,109913531806⟩,⟨false,110221342168⟩⟩,
        ⟨⟨true,10798281058⟩,⟨true,10759145629⟩⟩, ⟨⟨false,1079106400⟩,⟨false,1083928351⟩⟩,
        ⟨⟨true,110716863⟩,⟨true,110132889⟩⟩, ⟨⟨false,11389334⟩,⟨false,11459497⟩⟩,
        ⟨⟨true,1198619⟩,⟨true,1190028⟩⟩, ⟨⟨false,125277⟩,⟨false,126572⟩⟩,
        ⟨⟨true,13618⟩,⟨true,13164⟩⟩, ⟨⟨false,1279⟩,⟨false,1637⟩⟩, ⟨⟨true,363⟩,⟨true,19⟩⟩], [
        ⟨⟨false,13193577276526⟩,⟨false,13206715405820⟩⟩,
        ⟨⟨true,1172604145816⟩,⟨true,1170341811879⟩⟩,
        ⟨⟨false,110455346022⟩,⟨false,110763904507⟩⟩,
        ⟨⟨true,10853704879⟩,⟨true,10814445544⟩⟩, ⟨⟨false,1084825506⟩,⟨false,1089665160⟩⟩,
        ⟨⟨true,111316876⟩,⟨true,110730536⟩⟩, ⟨⟨false,11452322⟩,⟨false,11522780⟩⟩,
        ⟨⟨true,1205347⟩,⟨true,1196708⟩⟩, ⟨⟨false,125993⟩,⟨false,127288⟩⟩,
        ⟨⟨true,13694⟩,⟨true,13240⟩⟩, ⟨⟨false,1284⟩,⟨false,1641⟩⟩, ⟨⟨true,364⟩,⟨true,20⟩⟩,
        ⟨⟨true,108⟩,⟨false,233⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13372729315240⟩,⟨false,13385896894886⟩⟩, [
        ⟨⟨false,13317540324057⟩,⟨false,13330729810269⟩⟩,
        ⟨⟨true,1168832711626⟩,⟨true,1166562844149⟩⟩,
        ⟨⟨false,109931296619⟩,⟨false,110239319294⟩⟩,
        ⟨⟨true,10798499030⟩,⟨true,10759359758⟩⟩, ⟨⟨false,1079109108⟩,⟨false,1083931163⟩⟩,
        ⟨⟨true,110716927⟩,⟨true,110132904⟩⟩, ⟨⟨false,11389318⟩,⟨false,11459529⟩⟩,
        ⟨⟨true,1198651⟩,⟨true,1190012⟩⟩, ⟨⟨false,125261⟩,⟨false,126604⟩⟩,
        ⟨⟨true,13650⟩,⟨true,13148⟩⟩, ⟨⟨false,1263⟩,⟨false,1669⟩⟩, ⟨⟨true,395⟩,⟨true,3⟩⟩], [
        ⟨⟨false,13372729315240⟩,⟨false,13385896894886⟩⟩,
        ⟨⟨true,1174237370274⟩,⟨true,1171964755514⟩⟩,
        ⟨⟨false,110473112212⟩,⟨false,110781883019⟩⟩,
        ⟨⟨true,10853922871⟩,⟨true,10814659691⟩⟩, ⟨⟨false,1084828214⟩,⟨false,1089667973⟩⟩,
        ⟨⟨true,111316940⟩,⟨true,110730551⟩⟩, ⟨⟨false,11452306⟩,⟨false,11522812⟩⟩,
        ⟨⟨true,1205379⟩,⟨true,1196692⟩⟩, ⟨⟨false,125977⟩,⟨false,127320⟩⟩,
        ⟨⟨true,13726⟩,⟨true,13224⟩⟩, ⟨⟨false,1268⟩,⟨false,1673⟩⟩, ⟨⟨true,396⟩,⟨true,4⟩⟩,
        ⟨⟨true,124⟩,⟨false,265⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13480161817185⟩,⟨false,13493346057354⟩⟩, [
        ⟨⟨false,13424970301662⟩,⟨false,13438176474461⟩⟩,
        ⟨⟨true,1168253259616⟩,⟨true,1165977419641⟩⟩,
        ⟨⟨false,109936283015⟩,⟨false,110244377911⟩⟩,
        ⟨⟨true,10798450686⟩,⟨true,10759310385⟩⟩, ⟨⟨false,1079109593⟩,⟨false,1083931706⟩⟩,
        ⟨⟨true,110716942⟩,⟨true,110132871⟩⟩, ⟨⟨false,11389302⟩,⟨false,11459561⟩⟩,
        ⟨⟨true,1198668⟩,⟨true,1189981⟩⟩, ⟨⟨false,125245⟩,⟨false,126636⟩⟩,
        ⟨⟨true,13667⟩,⟨true,13117⟩⟩, ⟨⟨false,1247⟩,⟨false,1701⟩⟩, ⟨⟨true,412⟩,⟨false,28⟩⟩], [
        ⟨⟨false,13480161817185⟩,⟨false,13493346057354⟩⟩,
        ⟨⟨true,1173657893726⟩,⟨true,1171379306686⟩⟩,
        ⟨⟨false,110478098863⟩,⟨false,110786941895⟩⟩,
        ⟨⟨true,10853874524⟩,⟨true,10814610314⟩⟩, ⟨⟨false,1084828699⟩,⟨false,1089668516⟩⟩,
        ⟨⟨true,111316955⟩,⟨true,110730518⟩⟩, ⟨⟨false,11452290⟩,⟨false,11522844⟩⟩,
        ⟨⟨true,1205396⟩,⟨true,1196661⟩⟩, ⟨⟨false,125961⟩,⟨false,127352⟩⟩,
        ⟨⟨true,13743⟩,⟨true,13193⟩⟩, ⟨⟨false,1252⟩,⟨false,1705⟩⟩, ⟨⟨true,413⟩,⟨false,27⟩⟩,
        ⟨⟨true,140⟩,⟨false,297⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13544044066174⟩,⟨false,13557248320019⟩⟩, [
        ⟨⟨false,13488839169553⟩,⟨false,13502065423999⟩⟩,
        ⟨⟨true,1166977205439⟩,⟨true,1164697363026⟩⟩,
        ⟨⟨false,109962899342⟩,⟨false,110271143551⟩⟩,
        ⟨⟨true,10797873385⟩,⟨true,10758728260⟩⟩, ⟨⟨false,1079122536⟩,⟨false,1083944828⟩⟩,
        ⟨⟨true,110716666⟩,⟨true,110132544⟩⟩, ⟨⟨false,11389288⟩,⟨false,11459595⟩⟩,
        ⟨⟨true,1198684⟩,⟨true,1189949⟩⟩, ⟨⟨false,125229⟩,⟨false,126668⟩⟩,
        ⟨⟨true,13683⟩,⟨true,13085⟩⟩, ⟨⟨false,1231⟩,⟨false,1733⟩⟩, ⟨⟨true,428⟩,⟨false,60⟩⟩], [
        ⟨⟨false,13544044066174⟩,⟨false,13557248320019⟩⟩,
        ⟨⟨true,1172381549269⟩,⟨true,1170098960564⟩⟩,
        ⟨⟨false,110504721709⟩,⟨false,110813714050⟩⟩,
        ⟨⟨true,10853297072⟩,⟨true,10814028036⟩⟩, ⟨⟨false,1084841645⟩,⟨false,1089681642⟩⟩,
        ⟨⟨true,111316679⟩,⟨true,110730191⟩⟩, ⟨⟨false,11452276⟩,⟨false,11522878⟩⟩,
        ⟨⟨true,1205412⟩,⟨true,1196629⟩⟩, ⟨⟨false,125945⟩,⟨false,127384⟩⟩,
        ⟨⟨true,13759⟩,⟨true,13161⟩⟩, ⟨⟨false,1236⟩,⟨false,1737⟩⟩, ⟨⟨true,429⟩,⟨false,59⟩⟩,
        ⟨⟨true,156⟩,⟨false,329⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13581713638181⟩,⟨false,13594935820666⟩⟩, [
        ⟨⟨false,13526485732381⟩,⟨false,13539729985263⟩⟩,
        ⟨⟨true,1165673024664⟩,⟨true,1163390383167⟩⟩,
        ⟨⟨false,110008745022⟩,⟨false,110317165391⟩⟩,
        ⟨⟨true,10796238451⟩,⟨true,10757084421⟩⟩, ⟨⟨false,1079181629⟩,⟨false,1084004381⟩⟩,
        ⟨⟨true,110714523⟩,⟨true,110130337⟩⟩, ⟨⟨false,11389345⟩,⟨false,11459700⟩⟩,
        ⟨⟨true,1198700⟩,⟨true,1189917⟩⟩, ⟨⟨false,125213⟩,⟨false,126700⟩⟩,
        ⟨⟨true,13699⟩,⟨true,13053⟩⟩, ⟨⟨false,1215⟩,⟨false,1765⟩⟩, ⟨⟨true,444⟩,⟨false,92⟩⟩], [
        ⟨⟨false,13581713638181⟩,⟨false,13594935820666⟩⟩,
        ⟨⟨true,1171076548011⟩,⟨true,1168791161265⟩⟩,
        ⟨⟨false,110550597056⟩,⟨false,110859765567⟩⟩,
        ⟨⟨true,10851661048⟩,⟨true,10812383108⟩⟩, ⟨⟨false,1084900779⟩,⟨false,1089741237⟩⟩,
        ⟨⟨true,111314536⟩,⟨true,110727980⟩⟩, ⟨⟨false,11452333⟩,⟨false,11522983⟩⟩,
        ⟨⟨true,1205428⟩,⟨true,1196597⟩⟩, ⟨⟨false,125929⟩,⟨false,127416⟩⟩,
        ⟨⟨true,13775⟩,⟨true,13129⟩⟩, ⟨⟨false,1220⟩,⟨false,1769⟩⟩, ⟨⟨true,445⟩,⟨false,91⟩⟩,
        ⟨⟨true,172⟩,⟨false,361⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13603741236828⟩,⟨false,13616977584068⟩⟩, [
        ⟨⟨false,13548486222105⟩,⟨false,13561744694574⟩⟩,
        ⟨⟨true,1164586560868⟩,⟨true,1162301919576⟩⟩,
        ⟨⟨false,110062788643⟩,⟨false,110371379320⟩⟩,
        ⟨⟨true,10793530511⟩,⟨true,10754364546⟩⟩, ⟨⟨false,1079318272⟩,⟨false,1084141832⟩⟩,
        ⟨⟨true,110707601⟩,⟨true,110123322⟩⟩, ⟨⟨false,11389676⟩,⟨false,11460082⟩⟩,
        ⟨⟨true,1198706⟩,⟨true,1189875⟩⟩, ⟨⟨false,125197⟩,⟨false,126732⟩⟩,
        ⟨⟨true,13715⟩,⟨true,13021⟩⟩, ⟨⟨false,1199⟩,⟨false,1797⟩⟩, ⟨⟨true,460⟩,⟨false,124⟩⟩], [
        ⟨⟨false,13603741236828⟩,⟨false,13616977584068⟩⟩,
        ⟨⟨true,1169988725937⟩,⟨true,1167701340307⟩⟩,
        ⟨⟨false,110604709225⟩,⟨false,110914048080⟩⟩,
        ⟨⟨true,10848949625⟩,⟨true,10809659741⟩⟩, ⟨⟨false,1085037601⟩,⟨false,1089878867⟩⟩,
        ⟨⟨true,111307604⟩,⟨true,110720955⟩⟩, ⟨⟨false,11452664⟩,⟨false,11523365⟩⟩,
        ⟨⟨true,1205434⟩,⟨true,1196555⟩⟩, ⟨⟨false,125913⟩,⟨false,127448⟩⟩,
        ⟨⟨true,13791⟩,⟨true,13097⟩⟩, ⟨⟨false,1204⟩,⟨false,1801⟩⟩, ⟨⟨true,461⟩,⟨false,123⟩⟩,
        ⟨⟨true,188⟩,⟨false,393⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13616514727726⟩,⟨false,13629761480192⟩⟩, [
        ⟨⟨false,13561233246070⟩,⟨false,13574502160187⟩⟩,
        ⟨⟨true,1163768196552⟩,⟨true,1161482099591⟩⟩,
        ⟨⟨false,110115555497⟩,⟨false,110424295946⟩⟩,
        ⟨⟨true,10790113280⟩,⟨true,10750934009⟩⟩, ⟨⟨false,1079540527⟩,⟨false,1084365210⟩⟩,
        ⟨⟨true,110693103⟩,⟨true,110108692⟩⟩, ⟨⟨false,11390605⟩,⟨false,11461065⟩⟩,
        ⟨⟨true,1198667⟩,⟨true,1189787⟩⟩, ⟨⟨false,125181⟩,⟨false,126764⟩⟩,
        ⟨⟨true,13731⟩,⟨true,12989⟩⟩, ⟨⟨false,1183⟩,⟨false,1829⟩⟩, ⟨⟨true,476⟩,⟨false,156⟩⟩], [
        ⟨⟨false,13616514727726⟩,⟨false,13629761480192⟩⟩,
        ⟨⟨true,1169168647556⟩,⟨true,1166879806865⟩⟩,
        ⟨⟨false,110657587567⟩,⟨false,110967076273⟩⟩,
        ⟨⟨true,10845525112⟩,⟨true,10806221910⟩⟩, ⟨⟨false,1085260333⟩,⟨false,1090102723⟩⟩,
        ⟨⟨true,111293076⟩,⟨true,110706294⟩⟩, ⟨⟨false,11453594⟩,⟨false,11524350⟩⟩,
        ⟨⟨true,1205395⟩,⟨true,1196467⟩⟩, ⟨⟨false,125897⟩,⟨false,127480⟩⟩,
        ⟨⟨true,13807⟩,⟨true,13065⟩⟩, ⟨⟨false,1188⟩,⟨false,1833⟩⟩, ⟨⟨true,477⟩,⟨false,155⟩⟩,
        ⟨⟨true,204⟩,⟨false,425⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13623860171330⟩,⟨false,13637114200164⟩⟩, [
        ⟨⟨false,13568555642446⟩,⟨false,13581831853580⟩⟩,
        ⟨⟨true,1163189049067⟩,⟨true,1160901895738⟩⟩,
        ⟨⟨false,110161494123⟩,⟨false,110470358736⟩⟩,
        ⟨⟨true,10786458816⟩,⟨true,10747266296⟩⟩, ⟨⟨false,1079832079⟩,⟨false,1084658111⟩⟩,
        ⟨⟨true,110669798⟩,⟨true,110085214⟩⟩, ⟨⟨false,11392453⟩,⟨false,11462974⟩⟩,
        ⟨⟨true,1198541⟩,⟨true,1189612⟩⟩, ⟨⟨false,125168⟩,⟨false,126799⟩⟩,
        ⟨⟨true,13747⟩,⟨true,12957⟩⟩, ⟨⟨false,1167⟩,⟨false,1861⟩⟩, ⟨⟨true,492⟩,⟨false,188⟩⟩], [
        ⟨⟨false,13623860171330⟩,⟨false,13637114200164⟩⟩,
        ⟨⟨true,1168587666578⟩,⟨true,1166297769571⟩⟩,
        ⟨⟨false,110703672475⟩,⟨false,111013285478⟩⟩,
        ⟨⟨true,10841858943⟩,⟨true,10802542470⟩⟩, ⟨⟨false,1085552828⟩,⟨false,1090396564⟩⟩,
        ⟨⟨true,111269695⟩,⟨true,110682737⟩⟩, ⟨⟨false,11455447⟩,⟨false,11526264⟩⟩,
        ⟨⟨true,1205269⟩,⟨true,1196290⟩⟩, ⟨⟨false,125884⟩,⟨false,127515⟩⟩,
        ⟨⟨true,13823⟩,⟨true,13033⟩⟩, ⟨⟨false,1172⟩,⟨false,1865⟩⟩, ⟨⟨true,493⟩,⟨false,187⟩⟩,
        ⟨⟨true,220⟩,⟨false,457⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13628048998396⟩,⟨false,13641307932561⟩⟩, [
        ⟨⟨false,13572725912613⟩,⟨false,13586007038547⟩⟩,
        ⟨⟨true,1162796793675⟩,⟨true,1160508887903⟩⟩,
        ⟨⟨false,110198466065⟩,⟨false,110507429661⟩⟩,
        ⟨⟨true,10782966877⟩,⟨true,10743762125⟩⟩, ⟨⟨false,1080162563⟩,⟨false,1084990049⟩⟩,
        ⟨⟨true,110638475⟩,⟨true,110053685⟩⟩, ⟨⟨false,11395408⟩,⟨false,11465995⟩⟩,
        ⟨⟨true,1198281⟩,⟨true,1189302⟩⟩, ⟨⟨false,125172⟩,⟨false,126851⟩⟩,
        ⟨⟨true,13763⟩,⟨true,12925⟩⟩, ⟨⟨false,1151⟩,⟨false,1893⟩⟩, ⟨⟨true,508⟩,⟨false,220⟩⟩], [
        ⟨⟨false,13628048998396⟩,⟨false,13641307932561⟩⟩,
        ⟨⟨true,1168193658457⟩,⟨true,1165903008544⟩⟩,
        ⟨⟨false,110740810308⟩,⟨false,111050522469⟩⟩,
        ⟨⟨true,10838351274⟩,⟨true,10799022535⟩⟩, ⟨⟨false,1085884807⟩,⟨false,1090730002⟩⟩,
        ⟨⟨true,111238229⟩,⟨true,110651066⟩⟩, ⟨⟨false,11458415⟩,⟨false,11529296⟩⟩,
        ⟨⟨true,1205007⟩,⟨true,1195979⟩⟩, ⟨⟨false,125888⟩,⟨false,127567⟩⟩,
        ⟨⟨true,13839⟩,⟨true,13001⟩⟩, ⟨⟨false,1156⟩,⟨false,1897⟩⟩, ⟨⟨true,509⟩,⟨false,219⟩⟩,
        ⟨⟨true,236⟩,⟨false,489⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13630417822470⟩,⟨false,13643679968683⟩⟩, [
        ⟨⟨false,13575080637860⟩,⟨false,13588364978325⟩⟩,
        ⟨⟨true,1162539889084⟩,⟨true,1160251458678⟩⟩,
        ⟨⟨false,110226538374⟩,⟨false,110535578679⟩⟩,
        ⟨⟨true,10779894642⟩,⟨true,10740679237⟩⟩, ⟨⟨false,1080499299⟩,⟨false,1085328233⟩⟩,
        ⟨⟨true,110601528⟩,⟨true,110016510⟩⟩, ⟨⟨false,11399449⟩,⟨false,11470107⟩⟩,
        ⟨⟨true,1197858⟩,⟨true,1188827⟩⟩, ⟨⟨false,125197⟩,⟨false,126924⟩⟩,
        ⟨⟨true,13779⟩,⟨true,12893⟩⟩, ⟨⟨false,1135⟩,⟨false,1925⟩⟩, ⟨⟨true,524⟩,⟨false,252⟩⟩], [
        ⟨⟨false,13630417822470⟩,⟨false,13643679968683⟩⟩,
        ⟨⟨true,1167935210851⟩,⟨true,1165644035495⟩⟩,
        ⟨⟨false,110769051755⟩,⟨false,111078840828⟩⟩,
        ⟨⟨true,10835260470⟩,⟨true,10795921042⟩⟩, ⟨⟨false,1086223584⟩,⟨false,1091070232⟩⟩,
        ⟨⟨true,111201060⟩,⟨true,110613666⟩⟩, ⟨⟨false,11462482⟩,⟨false,11533434⟩⟩,
        ⟨⟨true,1204580⟩,⟨true,1195502⟩⟩, ⟨⟨false,125913⟩,⟨false,127640⟩⟩,
        ⟨⟨true,13855⟩,⟨true,12969⟩⟩, ⟨⟨false,1140⟩,⟨false,1929⟩⟩, ⟨⟨true,525⟩,⟨false,251⟩⟩,
        ⟨⟨true,252⟩,⟨false,521⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,697011835465⟩,⟨false,706828903570⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,697011835465⟩,⟨false,706828903570⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z91B1
