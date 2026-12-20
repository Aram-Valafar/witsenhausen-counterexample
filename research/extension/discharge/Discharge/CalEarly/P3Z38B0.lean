import Discharge.CalEarly.P3Z38D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z38B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z38D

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

private def midA : Iv := ⟨⟨false,22489303082320⟩,⟨false,22491341098818⟩⟩
private def halfA : Iv := ⟨⟨false,4009035355891⟩,⟨false,4009098557740⟩⟩
private def midB : Iv := ⟨⟨false,30635196833314⟩,⟨false,30636247442487⟩⟩
private def halfB : Iv := ⟨⟨false,4135807785929⟩,⟨false,4136858395102⟩⟩
private def midDiff : Iv := ⟨⟨true,8145893750996⟩,⟨true,8144906343666⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135657034380⟩,⟨true,4135604623670⟩⟩,
    ⟨⟨false,131959640855⟩,⟨false,131960564023⟩⟩, ⟨⟨false,1171032578⟩,⟨false,1171123410⟩⟩,
    ⟨⟨true,13624032⟩,⟨true,13623906⟩⟩, ⟨⟨true,1039511⟩,⟨true,1039420⟩⟩,
    ⟨⟨false,10964⟩,⟨false,10968⟩⟩, ⟨⟨false,1343⟩,⟨false,1347⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135603263579⟩,⟨false,4135658430385⟩⟩,
    ⟨⟨false,131530180300⟩,⟨false,131566181527⟩⟩, ⟨⟨false,1450459061⟩,⟨false,1451127823⟩⟩,
    ⟨⟨true,12327234⟩,⟨true,12314733⟩⟩, ⟨⟨true,1297105⟩,⟨true,1295848⟩⟩,
    ⟨⟨false,5446⟩,⟨false,5469⟩⟩, ⟨⟨false,1983⟩,⟨false,1992⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1789746869433⟩,⟨false,1790333308498⟩⟩, [
        ⟨⟨false,1778527191249⟩,⟨false,1779118934943⟩⟩,
        ⟨⟨true,199391153195⟩,⟨true,199233221631⟩⟩,
        ⟨⟨false,22349119486⟩,⟨false,22377343777⟩⟩, ⟨⟨true,2514826587⟩,⟨true,2510449927⟩⟩,
        ⟨⟨false,282377011⟩,⟨false,283007943⟩⟩, ⟨⟨true,31891414⟩,⟨true,31804373⟩⟩,
        ⟨⟨false,3586866⟩,⟨false,3598548⟩⟩, ⟨⟨true,406595⟩,⟨true,405035⟩⟩,
        ⟨⟨false,45783⟩,⟨false,46012⟩⟩, ⟨⟨true,5234⟩,⟨true,5160⟩⟩,
        ⟨⟨false,563⟩,⟨false,617⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1789746869433⟩,⟨false,1790333308498⟩⟩,
        ⟨⟨true,200651466432⟩,⟨true,200493524758⟩⟩,
        ⟨⟨false,22490880332⟩,⟨false,22519175361⟩⟩, ⟨⟨true,2530809343⟩,⟨true,2526416710⟩⟩,
        ⟨⟨false,284177750⟩,⟨false,284811406⟩⟩, ⟨⟨true,32095180⟩,⟨true,32007726⟩⟩,
        ⟨⟨false,3609857⟩,⟨false,3621601⟩⟩, ⟨⟨true,409208⟩,⟨true,407638⟩⟩,
        ⟨⟨false,46077⟩,⟨false,46307⟩⟩, ⟨⟨true,5268⟩,⟨true,5194⟩⟩,
        ⟨⟨false,566⟩,⟨false,621⟩⟩, ⟨⟨true,92⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3096519843243⟩,⟨false,3097484895533⟩⟩, [
        ⟨⟨false,3079085283455⟩,⟨false,3080059514774⟩⟩,
        ⟨⟨true,326307722737⟩,⟨true,326045541759⟩⟩,
        ⟨⟨false,34736767978⟩,⟨false,34781881617⟩⟩, ⟨⟨true,3729434366⟩,⟨true,3722732280⟩⟩,
        ⟨⟨false,401226218⟩,⟨false,402152717⟩⟩, ⟨⟨true,43599516⟩,⟨true,43476624⟩⟩,
        ⟨⟨false,4735185⟩,⟨false,4751104⟩⟩, ⟨⟨true,520261⟩,⟨true,518186⟩⟩,
        ⟨⟨false,56933⟩,⟨false,57260⟩⟩, ⟨⟨true,6369⟩,⟨true,6241⟩⟩,
        ⟨⟨false,647⟩,⟨false,753⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3096519843243⟩,⟨false,3097484895533⟩⟩,
        ⟨⟨true,328176201311⟩,⟨true,327914051440⟩⟩,
        ⟨⟨false,34938156382⟩,⟨false,34983370639⟩⟩, ⟨⟨true,3751279574⟩,⟨true,3744555174⟩⟩,
        ⟨⟨false,403603095⟩,⟨false,404533281⟩⟩, ⟨⟨true,43860193⟩,⟨true,43736755⟩⟩,
        ⟨⟨false,4763777⟩,⟨false,4779780⟩⟩, ⟨⟨true,523431⟩,⟨true,521341⟩⟩,
        ⟨⟨false,57283⟩,⟨false,57608⟩⟩, ⟨⟨true,6410⟩,⟨true,6280⟩⟩,
        ⟨⟨false,653⟩,⟨false,757⟩⟩, ⟨⟨true,128⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4042762316822⟩,⟨false,4043965674365⟩⟩, [
        ⟨⟨false,4022068064625⟩,⟨false,4023283252692⟩⟩,
        ⟨⟨true,404569436348⟩,⟨true,404238756588⟩⟩,
        ⟨⟨false,41237233554⟩,⟨false,41292193098⟩⟩, ⟨⟨true,4272380828⟩,⟨true,4264502224⟩⟩,
        ⟨⟨false,446491186⟩,⟨false,447546589⟩⟩, ⟨⟨true,47404064⟩,⟨true,47267716⟩⟩,
        ⟨⟨false,5053444⟩,⟨false,5070749⟩⟩, ⟨⟨true,547192⟩,⟨true,544952⟩⟩,
        ⟨⟨false,59169⟩,⟨false,59556⟩⟩, ⟨⟨true,6585⟩,⟨true,6406⟩⟩,
        ⟨⟨false,638⟩,⟨false,794⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4042762316822⟩,⟨false,4043965674365⟩⟩,
        ⟨⟨true,406709548190⟩,⟨true,406378941525⟩⟩,
        ⟨⟨false,41461320639⟩,⟨false,41516392652⟩⟩, ⟨⟨true,4296129462⟩,⟨true,4288226229⟩⟩,
        ⟨⟨false,449027671⟩,⟨false,450087064⟩⟩, ⟨⟨true,47678209⟩,⟨true,47541275⟩⟩,
        ⟨⟨false,5083167⟩,⟨false,5100561⟩⟩, ⟨⟨true,550461⟩,⟨true,548203⟩⟩,
        ⟨⟨false,59525⟩,⟨false,59911⟩⟩, ⟨⟨true,6627⟩,⟨true,6447⟩⟩,
        ⟨⟨false,644⟩,⟨false,798⟩⟩, ⟨⟨true,160⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4722276448809⟩,⟨false,4723625224312⟩⟩, [
        ⟨⟨false,4699992360582⟩,⟨false,4701354665167⟩⟩,
        ⟨⟨true,450894204042⟩,⟨true,450518591396⟩⟩,
        ⟨⟨false,44408657028⟩,⟨false,44469168936⟩⟩, ⟨⟨true,4491079746⟩,⟨true,4482643376⟩⟩,
        ⟨⟨false,461550464⟩,⟨false,462656941⟩⟩, ⟨⟨true,48451820⟩,⟨true,48311008⟩⟩,
        ⟨⟨false,5125958⟩,⟨false,5143667⟩⟩, ⟨⟨true,552302⟩,⟨true,549986⟩⟩,
        ⟨⟨false,59498⟩,⟨false,59937⟩⟩, ⟨⟨true,6634⟩,⟨true,6407⟩⟩,
        ⟨⟨false,622⟩,⟨false,826⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4722276448809⟩,⟨false,4723625224312⟩⟩,
        ⟨⟨true,453143642529⟩,⟨true,452768131178⟩⟩,
        ⟨⟨false,44640293432⟩,⟨false,44700922165⟩⟩, ⟨⟨true,4515352152⟩,⟨true,4506890399⟩⟩,
        ⟨⟨false,464123312⟩,⟨false,465233860⟩⟩, ⟨⟨true,48728511⟩,⟨true,48587103⟩⟩,
        ⟨⟨false,5155857⟩,⟨false,5173659⟩⟩, ⟨⟨true,555585⟩,⟨true,553251⟩⟩,
        ⟨⟨false,59855⟩,⟨false,60292⟩⟩, ⟨⟨true,6676⟩,⟨true,6448⟩⟩,
        ⟨⟨false,628⟩,⟨false,830⟩⟩, ⟨⟨true,192⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5206212870261⟩,⟨false,5207646919559⟩⟩, [
        ⟨⟨false,5183229977945⟩,⟨false,5184678561267⟩⟩,
        ⟨⟨true,476798130047⟩,⟨true,476393021409⟩⟩,
        ⟨⟨false,45802735075⟩,⟨false,45866232179⟩⟩, ⟨⟨true,4566887526⟩,⟨true,4558210609⟩⟩,
        ⟨⟨false,465670651⟩,⟨false,466794733⟩⟩, ⟨⟨true,48678966⟩,⟨true,48536901⟩⟩,
        ⟨⟨false,5138394⟩,⟨false,5156219⟩⟩, ⟨⟨true,553019⟩,⟨true,550652⟩⟩,
        ⟨⟨false,59512⟩,⟨false,60000⟩⟩, ⟨⟨true,6666⟩,⟨true,6391⟩⟩,
        ⟨⟨false,606⟩,⟨false,858⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5206212870261⟩,⟨false,5207646919559⟩⟩,
        ⟨⟨true,479085433289⟩,⟨true,478680440532⟩⟩,
        ⟨⟨false,46036436807⟩,⟨false,46100052186⟩⟩, ⟨⟨true,4591273383⟩,⟨true,4582570872⟩⟩,
        ⟨⟨false,468249741⟩,⟨false,469377914⟩⟩, ⟨⟨true,48956004⟩,⟨true,48813343⟩⟩,
        ⟨⟨false,5168309⟩,⟨false,5186231⟩⟩, ⟨⟨true,556304⟩,⟨true,553918⟩⟩,
        ⟨⟨false,59869⟩,⟨false,60355⟩⟩, ⟨⟨true,6708⟩,⟨true,6432⟩⟩,
        ⟨⟨false,612⟩,⟨false,862⟩⟩, ⟨⟨true,224⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5548012732798⟩,⟨false,5549494108148⟩⟩, [
        ⟨⟨false,5524769558434⟩,⟨false,5526265999905⟩⟩,
        ⟨⟨true,490053038298⟩,⟨true,489628490226⟩⟩,
        ⟨⟨false,46321816443⟩,⟨false,46386800817⟩⟩, ⟨⟨true,4587567643⟩,⟨true,4578801549⟩⟩,
        ⟨⟨false,466496221⟩,⟨false,467625175⟩⟩, ⟨⟨true,48712661⟩,⟨true,48570318⟩⟩,
        ⟨⟨false,5139739⟩,⟨false,5157620⟩⟩, ⟨⟨true,553099⟩,⟨true,550683⟩⟩,
        ⟨⟨false,59496⟩,⟨false,60032⟩⟩, ⟨⟨true,6698⟩,⟨true,6375⟩⟩,
        ⟨⟨false,590⟩,⟨false,890⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5548012732798⟩,⟨false,5549494108148⟩⟩,
        ⟨⟨true,492350660670⟩,⟨true,491926234106⟩⟩,
        ⟨⟨false,46555932138⟩,⟨false,46621035212⟩⟩, ⟨⟨true,4611970304⟩,⟨true,4603178577⟩⟩,
        ⟨⟨false,469075995⟩,⟨false,470209044⟩⟩, ⟨⟨true,48989729⟩,⟨true,48846787⟩⟩,
        ⟨⟨false,5169654⟩,⟨false,5187633⟩⟩, ⟨⟨true,556384⟩,⟨true,553949⟩⟩,
        ⟨⟨false,59853⟩,⟨false,60387⟩⟩, ⟨⟨true,6740⟩,⟨true,6416⟩⟩,
        ⟨⟨false,596⟩,⟨false,894⟩⟩, ⟨⟨true,256⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5787426553592⟩,⟨false,5788932052458⟩⟩, [
        ⟨⟨false,5764112592708⟩,⟨false,5765633388670⟩⟩,
        ⟨⟨true,495784520720⟩,⟨true,495347066735⟩⟩,
        ⟨⟨false,46462815302⟩,⟨false,46528439465⟩⟩, ⟨⟨true,4591167563⟩,⟨true,4582376616⟩⟩,
        ⟨⟨false,466589070⟩,⟨false,467718938⟩⟩, ⟨⟨true,48715175⟩,⟨true,48572760⟩⟩,
        ⟨⟨false,5139781⟩,⟨false,5157711⟩⟩, ⟨⟨true,553131⟩,⟨true,550667⟩⟩,
        ⟨⟨false,59480⟩,⟨false,60064⟩⟩, ⟨⟨true,6730⟩,⟨true,6359⟩⟩,
        ⟨⟨false,574⟩,⟨false,922⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5787426553592⟩,⟨false,5788932052458⟩⟩,
        ⟨⟨true,498083936511⟩,⟨true,497646605291⟩⟩,
        ⟨⟨false,46696977614⟩,⟨false,46762720567⟩⟩, ⟨⟨true,4615571462⟩,⟨true,4606754881⟩⟩,
        ⟨⟨false,469168878⟩,⟨false,470302843⟩⟩, ⟨⟨true,48992244⟩,⟨true,48849230⟩⟩,
        ⟨⟨false,5169696⟩,⟨false,5187724⟩⟩, ⟨⟨true,556416⟩,⟨true,553933⟩⟩,
        ⟨⟨false,59837⟩,⟨false,60419⟩⟩, ⟨⟨true,6772⟩,⟨true,6400⟩⟩,
        ⟨⟨false,580⟩,⟨false,926⟩⟩, ⟨⟨true,288⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5953737298826⟩,⟨false,5955253293053⟩⟩, [
        ⟨⟨false,5930415051400⟩,⟨false,5931946396902⟩⟩,
        ⟨⟨true,497284195869⟩,⟨true,496838084279⟩⟩,
        ⟨⟨false,46479243463⟩,⟨false,46545047849⟩⟩, ⟨⟨true,4591371289⟩,⟨true,4582577027⟩⟩,
        ⟨⟨false,466591643⟩,⟨false,467721605⟩⟩, ⟨⟨true,48715238⟩,⟨true,48572774⟩⟩,
        ⟨⟨false,5139765⟩,⟨false,5157743⟩⟩, ⟨⟨true,553163⟩,⟨true,550651⟩⟩,
        ⟨⟨false,59464⟩,⟨false,60096⟩⟩, ⟨⟨true,6762⟩,⟨true,6343⟩⟩,
        ⟨⟨false,558⟩,⟨false,954⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5953737298826⟩,⟨false,5955253293053⟩⟩,
        ⟨⟨true,499583712706⟩,⟨true,499137723864⟩⟩,
        ⟨⟨false,46713407082⟩,⟨false,46779330266⟩⟩, ⟨⟨true,4615775206⟩,⟨true,4606955310⟩⟩,
        ⟨⟨false,469171452⟩,⟨false,470305510⟩⟩, ⟨⟨true,48992307⟩,⟨true,48849244⟩⟩,
        ⟨⟨false,5169680⟩,⟨false,5187756⟩⟩, ⟨⟨true,556448⟩,⟨true,553917⟩⟩,
        ⟨⟨false,59821⟩,⟨false,60451⟩⟩, ⟨⟨true,6804⟩,⟨true,6384⟩⟩,
        ⟨⟨false,564⟩,⟨false,958⟩⟩, ⟨⟨true,320⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6068308923678⟩,⟨false,6069832106318⟩⟩, [
        ⟨⟨false,6044983530561⟩,⟨false,6046522092174⟩⟩,
        ⟨⟨true,496599403849⟩,⟨true,496147398708⟩⟩,
        ⟨⟨false,46485467133⟩,⟨false,46551351237⟩⟩, ⟨⟨true,4591307439⟩,⟨true,4582511961⟩⟩,
        ⟨⟨false,466592327⟩,⟨false,467722349⟩⟩, ⟨⟨true,48715251⟩,⟨true,48572739⟩⟩,
        ⟨⟨false,5139749⟩,⟨false,5157775⟩⟩, ⟨⟨true,553180⟩,⟨true,550620⟩⟩,
        ⟨⟨false,59448⟩,⟨false,60128⟩⟩, ⟨⟨true,6779⟩,⟨true,6312⟩⟩,
        ⟨⟨false,542⟩,⟨false,986⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6068308923678⟩,⟨false,6069832106318⟩⟩,
        ⟨⟨true,498898888318⟩,⟨true,498447006203⟩⟩,
        ⟨⟨false,46719631106⟩,⟨false,46785634010⟩⟩, ⟨⟨true,4615711354⟩,⟨true,4606890241⟩⟩,
        ⟨⟨false,469172136⟩,⟨false,470306254⟩⟩, ⟨⟨true,48992320⟩,⟨true,48849209⟩⟩,
        ⟨⟨false,5169664⟩,⟨false,5187788⟩⟩, ⟨⟨true,556465⟩,⟨true,553886⟩⟩,
        ⟨⟨false,59805⟩,⟨false,60483⟩⟩, ⟨⟨true,6821⟩,⟨true,6353⟩⟩,
        ⟨⟨false,548⟩,⟨false,990⟩⟩, ⟨⟨true,337⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6146583081298⟩,⟨false,6148114462494⟩⟩, [
        ⟨⟨false,6123239550976⟩,⟨false,6124786388963⟩⟩,
        ⟨⟨true,494953031704⟩,⟨true,494496949618⟩⟩,
        ⟨⟨false,46521577474⟩,⟨false,46587624365⟩⟩, ⟨⟨true,4590485148⟩,⟨true,4581683966⟩⟩,
        ⟨⟨false,466611666⟩,⟨false,467741894⟩⟩, ⟨⟨true,48714807⟩,⟨true,48572243⟩⟩,
        ⟨⟨false,5139739⟩,⟨false,5157813⟩⟩, ⟨⟨true,553196⟩,⟨true,550588⟩⟩,
        ⟨⟨false,59432⟩,⟨false,60160⟩⟩, ⟨⟨true,6795⟩,⟨true,6280⟩⟩,
        ⟨⟨false,526⟩,⟨false,1018⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6146583081298⟩,⟨false,6148114462494⟩⟩,
        ⟨⟨true,497252103023⟩,⟨true,496796145005⟩⟩,
        ⟨⟨false,46755751170⟩,⟨false,46821916860⟩⟩, ⟨⟨true,4614888827⟩,⟨true,4606062008⟩⟩,
        ⟨⟨false,469191482⟩,⟨false,470325806⟩⟩, ⟨⟨true,48991876⟩,⟨true,48848713⟩⟩,
        ⟨⟨false,5169654⟩,⟨false,5187826⟩⟩, ⟨⟨true,556481⟩,⟨true,553854⟩⟩,
        ⟨⟨false,59789⟩,⟨false,60515⟩⟩, ⟨⟨true,6837⟩,⟨true,6321⟩⟩,
        ⟨⟨false,532⟩,⟨false,1022⟩⟩, ⟨⟨true,353⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6199616964934⟩,⟨false,6201156144845⟩⟩, [
        ⟨⟨false,6176238166384⟩,⟨false,6177792893671⟩⟩,
        ⟨⟨true,493036321194⟩,⟨true,492577381313⟩⟩,
        ⟨⟨false,46591900804⟩,⟨false,46658143313⟩⟩, ⟨⟨true,4587868663⟩,⟨true,4579056804⟩⟩,
        ⟨⟨false,466710303⟩,⟨false,467841117⟩⟩, ⟨⟨true,48711063⟩,⟨true,48568425⟩⟩,
        ⟨⟨false,5139860⟩,⟨false,5157983⟩⟩, ⟨⟨true,553212⟩,⟨true,550556⟩⟩,
        ⟨⟨false,59416⟩,⟨false,60192⟩⟩, ⟨⟨true,6811⟩,⟨true,6248⟩⟩,
        ⟨⟨false,510⟩,⟨false,1050⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6199616964934⟩,⟨false,6201156144845⟩⟩,
        ⟨⟨true,495334080298⟩,⟨true,494875266148⟩⟩,
        ⟨⟨false,46826123987⟩,⟨false,46892485289⟩⟩, ⟨⟨true,4612270456⟩,⟨true,4603432951⟩⟩,
        ⟨⟨false,469290190⟩,⟨false,470425104⟩⟩, ⟨⟨true,48988129⟩,⟨true,48844895⟩⟩,
        ⟨⟨false,5169775⟩,⟨false,5187996⟩⟩, ⟨⟨true,556497⟩,⟨true,553822⟩⟩,
        ⟨⟨false,59773⟩,⟨false,60547⟩⟩, ⟨⟨true,6853⟩,⟨true,6289⟩⟩,
        ⟨⟨false,516⟩,⟨false,1054⟩⟩, ⟨⟨true,369⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6235252407613⟩,⟨false,6236798346566⟩⟩, [
        ⟨⟨false,6211826213842⟩,⟨false,6213387783888⟩⟩,
        ⟨⟨true,491208607500⟩,⟨true,490747641501⟩⟩,
        ⟨⟨false,46686445534⟩,⟨false,46752882521⟩⟩, ⟨⟨true,4582942818⟩,⟨true,4574116430⟩⟩,
        ⟨⟨false,466968729⟩,⟨false,468100577⟩⟩, ⟨⟨true,48697434⟩,⟨true,48554683⟩⟩,
        ⟨⟨false,5140561⟩,⟨false,5158738⟩⟩, ⟨⟨true,553197⟩,⟨true,550493⟩⟩,
        ⟨⟨false,59400⟩,⟨false,60224⟩⟩, ⟨⟨true,6827⟩,⟨true,6216⟩⟩,
        ⟨⟨false,494⟩,⟨false,1082⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6235252407613⟩,⟨false,6236798346566⟩⟩,
        ⟨⟨true,493503897378⟩,⟨true,493043059032⟩⟩,
        ⟨⟨false,46920798276⟩,⟨false,46987354064⟩⟩, ⟨⟨true,4607337768⟩,⟨true,4598485724⟩⟩,
        ⟨⟨false,469548981⟩,⟨false,470684928⟩⟩, ⟨⟨true,48974481⟩,⟨true,48831135⟩⟩,
        ⟨⟨false,5170476⟩,⟨false,5188752⟩⟩, ⟨⟨true,556482⟩,⟨true,553759⟩⟩,
        ⟨⟨false,59757⟩,⟨false,60579⟩⟩, ⟨⟨true,6869⟩,⟨true,6257⟩⟩,
        ⟨⟨false,500⟩,⟨false,1086⟩⟩, ⟨⟨true,385⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6258999179588⟩,⟨false,6260550642101⟩⟩, [
        ⟨⟨false,6235520051107⟩,⟨false,6237087213233⟩⟩,
        ⟨⟨true,489630260622⟩,⟨true,489167845821⟩⟩,
        ⟨⟨false,46792038539⟩,⟨false,46858651408⟩⟩, ⟨⟨true,4575847881⟩,⟨true,4567004606⟩⟩,
        ⟨⟨false,467447479⟩,⟨false,468580832⟩⟩, ⟨⟨true,48665012⟩,⟨true,48522095⟩⟩,
        ⟨⟨false,5142744⟩,⟨false,5160980⟩⟩, ⟨⟨true,553070⟩,⟨true,550318⟩⟩,
        ⟨⟨false,59386⟩,⟨false,60258⟩⟩, ⟨⟨true,6843⟩,⟨true,6184⟩⟩,
        ⟨⟨false,478⟩,⟨false,1114⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6258999179588⟩,⟨false,6260550642101⟩⟩,
        ⟨⟨true,491921993839⟩,⟨true,491459708506⟩⟩,
        ⟨⟨false,47026631288⟩,⟨false,47093362996⟩⟩, ⟨⟨true,4600226568⟩,⟨true,4591357624⟩⟩,
        ⟨⟨false,470028838⟩,⟨false,471166290⟩⟩, ⟨⟨true,48941986⟩,⟨true,48798471⟩⟩,
        ⟨⟨false,5172666⟩,⟨false,5191000⟩⟩, ⟨⟨true,556355⟩,⟨true,553583⟩⟩,
        ⟨⟨false,59743⟩,⟨false,60613⟩⟩, ⟨⟨true,6885⟩,⟨true,6225⟩⟩,
        ⟨⟨false,484⟩,⟨false,1118⟩⟩, ⟨⟨true,401⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6274692711758⟩,⟨false,6276248503233⟩⟩, [
        ⟨⟨false,6251160780046⟩,⟨false,6252732322697⟩⟩,
        ⟨⟨true,488348746899⟩,⟨true,487885281045⟩⟩,
        ⟨⟨false,46897338467⟩,⟨false,46964101863⟩⟩, ⟨⟨true,4567170502⟩,⟨true,4558309656⟩⟩,
        ⟨⟨false,468164603⟩,⟨false,469299841⟩⟩, ⟨⟨true,48605600⟩,⟨true,48462445⟩⟩,
        ⟨⟨false,5147659⟩,⟨false,5165961⟩⟩, ⟨⟨true,552682⟩,⟨true,549881⟩⟩,
        ⟨⟨false,59397⟩,⟨false,60317⟩⟩, ⟨⟨true,6859⟩,⟨true,6152⟩⟩,
        ⟨⟨false,462⟩,⟨false,1146⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6274692711758⟩,⟨false,6276248503233⟩⟩,
        ⟨⟨true,490636128744⟩,⟨true,490172794040⟩⟩,
        ⟨⟨false,47132290829⟩,⟨false,47199173144⟩⟩, ⟨⟨true,4591519383⟩,⟨true,4582632844⟩⟩,
        ⟨⟨false,470748438⟩,⟨false,471887782⟩⟩, ⟨⟨true,48882367⟩,⟨true,48738617⟩⟩,
        ⟨⟨false,5177598⟩,⟨false,5196000⟩⟩, ⟨⟨true,555966⟩,⟨true,553143⟩⟩,
        ⟨⟨false,59754⟩,⟨false,60672⟩⟩, ⟨⟨true,6901⟩,⟨true,6193⟩⟩,
        ⟨⟨false,468⟩,⟨false,1150⟩⟩, ⟨⟨true,417⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6284978332751⟩,⟨false,6286537409411⟩⟩, [
        ⟨⟨false,6261397661810⟩,⟨false,6262972525838⟩⟩,
        ⟨⟨true,487352525808⟩,⟨true,486888283676⟩⟩,
        ⟨⟨false,46994485614⟩,⟨false,47061373227⟩⟩, ⟨⟨true,4557677612⟩,⟨true,4548799779⟩⟩,
        ⟨⟨false,469094129⟩,⟨false,470231506⟩⟩, ⟨⟨true,48514416⟩,⟨true,48370965⟩⟩,
        ⟨⟨false,5156603⟩,⟨false,5174981⟩⟩, ⟨⟨true,551823⟩,⟨true,548970⟩⟩,
        ⟨⟨false,59460⟩,⟨false,60428⟩⟩, ⟨⟨true,6875⟩,⟨true,6120⟩⟩,
        ⟨⟨false,446⟩,⟨false,1178⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6284978332751⟩,⟨false,6286537409411⟩⟩,
        ⟨⟨true,489635144918⟩,⟨true,489171035157⟩⟩,
        ⟨⟨false,47229904331⟩,⟨false,47296910996⟩⟩, ⟨⟨true,4581980734⟩,⟨true,4573077172⟩⟩,
        ⟨⟨false,471682462⟩,⟨false,472823951⟩⟩, ⟨⟨true,48790740⟩,⟨true,48646694⟩⟩,
        ⟨⟨false,5186585⟩,⟨false,5205065⟩⟩, ⟨⟨true,555100⟩,⟨true,552226⟩⟩,
        ⟨⟨false,59817⟩,⟨false,60783⟩⟩, ⟨⟨true,6917⟩,⟨true,6161⟩⟩,
        ⟨⟨false,452⟩,⟨false,1182⟩⟩, ⟨⟨true,433⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6291663834812⟩,⟨false,6293225340041⟩⟩, [
        ⟨⟨false,6268040692730⟩,⟨false,6269618009073⟩⟩,
        ⟨⟨true,486603448831⟩,⟨true,486138635875⟩⟩,
        ⟨⟨false,47079082438⟩,⟨false,47146069786⟩⟩, ⟨⟨true,4548109010⟩,⟨true,4539215607⟩⟩,
        ⟨⟨false,470178083⟩,⟨false,471317735⟩⟩, ⟨⟨true,48391449⟩,⟨true,48247650⟩⟩,
        ⟨⟨false,5170556⟩,⟨false,5189021⟩⟩, ⟨⟨true,550256⟩,⟨true,547349⟩⟩,
        ⟨⟨false,59616⟩,⟨false,60634⟩⟩, ⟨⟨true,6878⟩,⟨true,6075⟩⟩,
        ⟨⟨false,430⟩,⟨false,1210⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6291663834812⟩,⟨false,6293225340041⟩⟩,
        ⟨⟨true,488881263980⟩,⟨true,488416584083⟩⟩,
        ⟨⟨false,47315045362⟩,⟨false,47382151947⟩⟩, ⟨⟨true,4572350384⟩,⟨true,4563431209⟩⟩,
        ⟨⟨false,472773433⟩,⟨false,473917203⟩⟩, ⟨⟨true,48666976⟩,⟨true,48522580⟩⟩,
        ⟨⟨false,5200628⟩,⟨false,5219197⟩⟩, ⟨⟨true,553523⟩,⟨true,550597⟩⟩,
        ⟨⟨false,59976⟩,⟨false,60992⟩⟩, ⟨⟨true,6920⟩,⟨true,6116⟩⟩,
        ⟨⟨false,436⟩,⟨false,1214⟩⟩, ⟨⟨true,449⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5501985291517⟩,⟨false,5508621225635⟩⟩, [
        ⟨⟨false,5467685809458⟩,⟨false,5474327284254⟩⟩,
        ⟨⟨true,611828975219⟩,⟨true,610616381293⟩⟩,
        ⟨⟨false,68283739746⟩,⟨false,68472721895⟩⟩, ⟨⟨true,7673396030⟩,⟨true,7646175245⟩⟩,
        ⟨⟨false,857319313⟩,⟨false,861060089⟩⟩, ⟨⟨true,96749281⟩,⟨true,96250905⟩⟩,
        ⟨⟨false,10819875⟩,⟨false,10884856⟩⟩, ⟨⟨true,1226178⟩,⟨true,1217815⟩⟩,
        ⟨⟨false,137224⟩,⟨false,138315⟩⟩, ⟨⟨true,15636⟩,⟨true,15465⟩⟩,
        ⟨⟨false,1725⟩,⟨false,1790⟩⟩, ⟨⟨true,226⟩,⟨true,171⟩⟩], [
        ⟨⟨false,5501985291517⟩,⟨false,5508621225635⟩⟩,
        ⟨⟨true,615672159111⟩,⟨true,614457148501⟩⟩,
        ⟨⟨false,68714385178⟩,⟨false,68903983363⟩⟩, ⟨⟨true,7721853244⟩,⟨true,7694524038⟩⟩,
        ⟨⟨false,862754408⟩,⟨false,866511841⟩⟩, ⟨⟨true,97363417⟩,⟨true,96862661⟩⟩,
        ⟨⟨false,10888811⟩,⟨false,10954129⟩⟩, ⟨⟨true,1234004⟩,⟨true,1225593⟩⟩,
        ⟨⟨false,138103⟩,⟨false,139202⟩⟩, ⟨⟨true,15738⟩,⟨true,15563⟩⟩,
        ⟨⟨false,1735⟩,⟨false,1803⟩⟩, ⟨⟨true,229⟩,⟨true,172⟩⟩, ⟨⟨true,5⟩,⟨false,50⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8969153986076⟩,⟨false,8979456962296⟩⟩, [
        ⟨⟨false,8918417703351⟩,⟨false,8928733102264⟩⟩,
        ⟨⟨true,948304207495⟩,⟨true,946451583857⟩⟩,
        ⟨⟨false,101026763682⟩,⟨false,101306136867⟩⟩,
        ⟨⟨true,10883008875⟩,⟨true,10844181383⟩⟩, ⟨⟨false,1170212882⟩,⟨false,1175365500⟩⟩,
        ⟨⟨true,127581265⟩,⟨true,126916979⟩⟩, ⟨⟨false,13830443⟩,⟨false,13914487⟩⟩,
        ⟨⟨true,1524388⟩,⟨true,1513843⟩⟩, ⟨⟨false,166365⟩,⟨false,167729⟩⟩,
        ⟨⟨true,18562⟩,⟨true,18318⟩⟩, ⟨⟨false,1983⟩,⟨false,2102⟩⟩, ⟨⟨true,281⟩,⟨true,172⟩⟩], [
        ⟨⟨false,8969153986076⟩,⟨false,8979456962296⟩⟩,
        ⟨⟨true,953753503721⟩,⟨true,951897743321⟩⟩,
        ⟨⟨false,101614482253⟩,⟨false,101894680290⟩⟩,
        ⟨⟨true,10946894878⟩,⟨true,10907924733⟩⟩, ⟨⟨false,1177159317⟩,⟨false,1182333333⟩⟩,
        ⟨⟨true,128344622⟩,⟨true,127677352⟩⟩, ⟨⟨false,13914017⟩,⟨false,13998468⟩⟩,
        ⟨⟨true,1533666⟩,⟨true,1523064⟩⟩, ⟨⟨false,167387⟩,⟨false,168760⟩⟩,
        ⟨⟨true,18681⟩,⟨true,18430⟩⟩, ⟨⟨false,1993⟩,⟨false,2118⟩⟩, ⟨⟨true,284⟩,⟨true,173⟩⟩,
        ⟨⟨true,21⟩,⟨false,82⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11134821809769⟩,⟨false,11147093963120⟩⟩, [
        ⟨⟨false,11076627823321⟩,⟨false,11088917743143⟩⟩,
        ⟨⟨true,1127515697756⟩,⟨true,1125331680374⟩⟩,
        ⟨⟨false,115890029948⟩,⟨false,116211150339⟩⟩,
        ⟨⟨true,12125728889⟩,⟨true,12082217189⟩⟩, ⟨⟨false,1273583912⟩,⟨false,1279230387⟩⟩,
        ⟨⟨true,136282824⟩,⟨true,135568410⟩⟩, ⟨⟨false,14556162⟩,⟨false,14645190⟩⟩,
        ⟨⟨true,1585900⟩,⟨true,1574842⟩⟩, ⟨⟨false,171484⟩,⟨false,172940⟩⟩,
        ⟨⟨true,19024⟩,⟨true,18728⟩⟩, ⟨⟨false,1994⟩,⟨false,2164⟩⟩, ⟨⟨true,313⟩,⟨true,156⟩⟩], [
        ⟨⟨false,11134821809769⟩,⟨false,11147093963120⟩⟩,
        ⟨⟨true,1133586347836⟩,⟨true,1131399033692⟩⟩,
        ⟨⟨false,116529616100⟩,⟨false,116851626171⟩⟩,
        ⟨⟨true,12193965700⟩,⟨true,12150301534⟩⟩, ⟨⟨false,1280894496⟩,⟨false,1286563573⟩⟩,
        ⟨⟨true,137076930⟩,⟨true,136359401⟩⟩, ⟨⟨false,14642316⟩,⟨false,14731765⟩⟩,
        ⟨⟨true,1595397⟩,⟨true,1584280⟩⟩, ⟨⟨false,172523⟩,⟨false,173985⟩⟩,
        ⟨⟨true,19146⟩,⟨true,18840⟩⟩, ⟨⟨false,2004⟩,⟨false,2180⟩⟩, ⟨⟨true,316⟩,⟨true,157⟩⟩,
        ⟨⟨true,37⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12475640447270⟩,⟨false,12488932918128⟩⟩, [
        ⟨⟨false,12414299295140⟩,⟨false,12427612950713⟩⟩,
        ⟨⟨true,1219126874519⟩,⟨true,1216774027530⟩⟩,
        ⟨⟨false,122164192257⟩,⟨false,122503842834⟩⟩,
        ⟨⟨true,12559550660⟩,⟨true,12514273131⟩⟩, ⟨⟨false,1303441830⟩,⟨false,1309245010⟩⟩,
        ⟨⟨true,138366637⟩,⟨true,137638867⟩⟩, ⟨⟨false,14700198⟩,⟨false,14790361⟩⟩,
        ⟨⟨true,1596062⟩,⟨true,1584878⟩⟩, ⟨⟨false,172162⟩,⟨false,173674⟩⟩,
        ⟨⟨true,19098⟩,⟨true,18753⟩⟩, ⟨⟨false,1978⟩,⟨false,2196⟩⟩, ⟨⟨true,345⟩,⟨true,140⟩⟩], [
        ⟨⟨false,12475640447270⟩,⟨false,12488932918128⟩⟩,
        ⟨⟨true,1225414258784⟩,⟨true,1223058104487⟩⟩,
        ⟨⟨false,122818755539⟩,⟨false,123159313903⟩⟩,
        ⟨⟨true,12628828542⟩,⟨true,12583396060⟩⟩, ⟨⟨false,1310824673⟩,⟨false,1316650715⟩⟩,
        ⟨⟨true,139165810⟩,⟨true,138434901⟩⟩, ⟨⟨false,14786704⟩,⟨false,14877290⟩⟩,
        ⟨⟨true,1605586⟩,⟨true,1594341⟩⟩, ⟨⟨false,173204⟩,⟨false,174720⟩⟩,
        ⟨⟨true,19220⟩,⟨true,18865⟩⟩, ⟨⟨false,1988⟩,⟨false,2212⟩⟩, ⟨⟨true,348⟩,⟨true,141⟩⟩,
        ⟨⟨true,53⟩,⟨false,146⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13298469378617⟩,⟨false,13312266025798⟩⟩, [
        ⟨⟨false,13235930331277⟩,⟨false,13249750046602⟩⟩,
        ⟨⟨true,1263374892675⟩,⟨true,1260937279843⟩⟩,
        ⟨⟨false,124552421960⟩,⟨false,124899864413⟩⟩,
        ⟨⟨true,12690063195⟩,⟨true,12644182074⟩⟩, ⟨⟨false,1310548275⟩,⟨false,1316394624⟩⟩,
        ⟨⟨true,138760451⟩,⟨true,138029700⟩⟩, ⟨⟨false,14721790⟩,⟨false,14812178⟩⟩,
        ⟨⟨true,1597298⟩,⟨true,1586056⟩⟩, ⟨⟨false,172204⟩,⟨false,173766⟩⟩,
        ⟨⟨true,19130⟩,⟨true,18737⟩⟩, ⟨⟨false,1962⟩,⟨false,2228⟩⟩, ⟨⟨true,377⟩,⟨true,124⟩⟩], [
        ⟨⟨false,13298469378617⟩,⟨false,13312266025798⟩⟩,
        ⟨⟨true,1269727425311⟩,⟨true,1267286517024⟩⟩,
        ⟨⟨false,125210549739⟩,⟨false,125558904419⟩⟩,
        ⟨⟨true,12759537656⟩,⟨true,12713501048⟩⟩, ⟨⟨false,1317941956⟩,⟨false,1323811211⟩⟩,
        ⟨⟨true,139560231⟩,⟨true,138826336⟩⟩, ⟨⟨false,14808329⟩,⟨false,14899143⟩⟩,
        ⟨⟨true,1606824⟩,⟨true,1595519⟩⟩, ⟨⟨false,173246⟩,⟨false,174813⟩⟩,
        ⟨⟨true,19252⟩,⟨true,18849⟩⟩, ⟨⟨false,1972⟩,⟨false,2244⟩⟩, ⟨⟨true,380⟩,⟨true,125⟩⟩,
        ⟨⟨true,69⟩,⟨false,178⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13798976647405⟩,⟨false,13813005819117⟩⟩, [
        ⟨⟨false,13736050332011⟩,⟨false,13750103461163⟩⟩,
        ⟨⟨true,1282950774322⟩,⟨true,1280470941589⟩⟩,
        ⟨⟨false,125324243125⟩,⟨false,125674713080⟩⟩,
        ⟨⟨true,12721072957⟩,⟨true,12675014503⟩⟩, ⟨⟨false,1311792635⟩,⟨false,1317648535⟩⟩,
        ⟨⟨true,138811657⟩,⟨true,138080385⟩⟩, ⟨⟨false,14723850⟩,⟨false,14814307⟩⟩,
        ⟨⟨true,1597410⟩,⟨true,1586118⟩⟩, ⟨⟨false,172188⟩,⟨false,173798⟩⟩,
        ⟨⟨true,19162⟩,⟨true,18721⟩⟩, ⟨⟨false,1946⟩,⟨false,2260⟩⟩, ⟨⟨true,409⟩,⟨true,108⟩⟩], [
        ⟨⟨false,13798976647405⟩,⟨false,13813005819117⟩⟩,
        ⟨⟨true,1289318770422⟩,⟨true,1286835649050⟩⟩,
        ⟨⟨false,125982995270⟩,⟨false,126334378373⟩⟩,
        ⟨⟨true,12790572948⟩,⟨true,12744358915⟩⟩, ⟨⟨false,1319187363⟩,⟨false,1325066172⟩⟩,
        ⟨⟨true,139611481⟩,⟨true,138877064⟩⟩, ⟨⟨false,14810393⟩,⟨false,14901273⟩⟩,
        ⟨⟨true,1606936⟩,⟨true,1595581⟩⟩, ⟨⟨false,173230⟩,⟨false,174845⟩⟩,
        ⟨⟨true,19284⟩,⟨true,18833⟩⟩, ⟨⟨false,1956⟩,⟨false,2276⟩⟩, ⟨⟨true,412⟩,⟨true,109⟩⟩,
        ⟨⟨true,85⟩,⟨false,210⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14100744202116⟩,⟨false,14114868881228⟩⟩, [
        ⟨⟨false,14037725810564⟩,⟨false,14051874781571⟩⟩,
        ⟨⟨true,1290296998820⟩,⟨true,1287796049701⟩⟩,
        ⟨⟨false,125507519857⟩,⟨false,125859010004⟩⟩,
        ⟨⟨true,12725821290⟩,⟨true,12679723385⟩⟩, ⟨⟨false,1311916404⟩,⟨false,1317773735⟩⟩,
        ⟨⟨true,138815040⟩,⟨true,138083686⟩⟩, ⟨⟨false,14723915⟩,⟨false,14814422⟩⟩,
        ⟨⟨true,1597442⟩,⟨true,1586102⟩⟩, ⟨⟨false,172172⟩,⟨false,173830⟩⟩,
        ⟨⟨true,19194⟩,⟨true,18705⟩⟩, ⟨⟨false,1930⟩,⟨false,2292⟩⟩, ⟨⟨true,441⟩,⟨true,92⟩⟩], [
        ⟨⟨false,14100744202116⟩,⟨false,14114868881228⟩⟩,
        ⟨⟨true,1296667358812⟩,⟨true,1294163122683⟩⟩,
        ⟨⟨false,126166334185⟩,⟨false,126518737626⟩⟩,
        ⟨⟨true,12795322956⟩,⟨true,12749069464⟩⟩, ⟨⟨false,1319311176⟩,⟨false,1325191419⟩⟩,
        ⟨⟨true,139614866⟩,⟨true,138880367⟩⟩, ⟨⟨false,14810458⟩,⟨false,14901388⟩⟩,
        ⟨⟨true,1606968⟩,⟨true,1595565⟩⟩, ⟨⟨false,173214⟩,⟨false,174877⟩⟩,
        ⟨⟨true,19316⟩,⟨true,18817⟩⟩, ⟨⟨false,1940⟩,⟨false,2308⟩⟩, ⟨⟨true,444⟩,⟨true,93⟩⟩,
        ⟨⟨true,101⟩,⟨false,242⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14281085842651⟩,⟨false,14295240906098⟩⟩, [
        ⟨⟨false,14218057719667⟩,⟨false,14232237143811⟩⟩,
        ⟨⟨true,1292006807520⟩,⟨true,1289495051249⟩⟩,
        ⟨⟨false,125526797479⟩,⟨false,125878518966⟩⟩,
        ⟨⟨true,12726066272⟩,⟨true,12679964037⟩⟩, ⟨⟨false,1311919560⟩,⟨false,1317777004⟩⟩,
        ⟨⟨true,138815113⟩,⟨true,138083708⟩⟩, ⟨⟨false,14723899⟩,⟨false,14814454⟩⟩,
        ⟨⟨true,1597474⟩,⟨true,1586086⟩⟩, ⟨⟨false,172156⟩,⟨false,173862⟩⟩,
        ⟨⟨true,19226⟩,⟨true,18689⟩⟩, ⟨⟨false,1914⟩,⟨false,2324⟩⟩, ⟨⟨true,473⟩,⟨true,76⟩⟩], [
        ⟨⟨false,14281085842651⟩,⟨false,14295240906098⟩⟩,
        ⟨⟨true,1298377288921⟩,⟨true,1295862245647⟩⟩,
        ⟨⟨false,126185613404⟩,⟨false,126538248199⟩⟩,
        ⟨⟨true,12795567961⟩,⟨true,12749310138⟩⟩, ⟨⟨false,1319314333⟩,⟨false,1325194688⟩⟩,
        ⟨⟨true,139614939⟩,⟨true,138880389⟩⟩, ⟨⟨false,14810442⟩,⟨false,14901420⟩⟩,
        ⟨⟨true,1607000⟩,⟨true,1595549⟩⟩, ⟨⟨false,173198⟩,⟨false,174909⟩⟩,
        ⟨⟨true,19348⟩,⟨true,18801⟩⟩, ⟨⟨false,1924⟩,⟨false,2340⟩⟩, ⟨⟨true,476⟩,⟨true,77⟩⟩,
        ⟨⟨true,117⟩,⟨false,274⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14387905385181⟩,⟨false,14402077446322⟩⟩, [
        ⟨⟨false,14324874652739⟩,⟨false,14339071102042⟩⟩,
        ⟨⟨true,1291422998137⟩,⟨true,1288905045027⟩⟩,
        ⟨⟨false,125531950792⟩,⟨false,125883748326⟩⟩,
        ⟨⟨true,12726015126⟩,⟨true,12679911780⟩⟩, ⟨⟨false,1311920088⟩,⟨false,1317777589⟩⟩,
        ⟨⟨true,138815126⟩,⟨true,138083673⟩⟩, ⟨⟨false,14723883⟩,⟨false,14814486⟩⟩,
        ⟨⟨true,1597491⟩,⟨true,1586055⟩⟩, ⟨⟨false,172140⟩,⟨false,173894⟩⟩,
        ⟨⟨true,19243⟩,⟨true,18658⟩⟩, ⟨⟨false,1898⟩,⟨false,2356⟩⟩, ⟨⟨true,490⟩,⟨true,45⟩⟩], [
        ⟨⟨false,14387905385181⟩,⟨false,14402077446322⟩⟩,
        ⟨⟨true,1297793453568⟩,⟨true,1295272213692⟩⟩,
        ⟨⟨false,126190766992⟩,⟨false,126543477837⟩⟩,
        ⟨⟨true,12795516812⟩,⟨true,12749257877⟩⟩, ⟨⟨false,1319314861⟩,⟨false,1325195273⟩⟩,
        ⟨⟨true,139614952⟩,⟨true,138880354⟩⟩, ⟨⟨false,14810426⟩,⟨false,14901452⟩⟩,
        ⟨⟨true,1607017⟩,⟨true,1595518⟩⟩, ⟨⟨false,173182⟩,⟨false,174941⟩⟩,
        ⟨⟨true,19365⟩,⟨true,18770⟩⟩, ⟨⟨false,1908⟩,⟨false,2372⟩⟩, ⟨⟨true,493⟩,⟨true,46⟩⟩,
        ⟨⟨true,133⟩,⟨false,306⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14450614446862⟩,⟨false,14464806423761⟩⟩, [
        ⟨⟨false,14387569890449⟩,⟨false,14401786326772⟩⟩,
        ⟨⟨true,1290138249428⟩,⟨true,1287616214816⟩⟩,
        ⟨⟨false,125559445797⟩,⟨false,125911399625⟩⟩,
        ⟨⟨true,12725403040⟩,⟨true,12679294528⟩⟩, ⟨⟨false,1311934178⟩,⟨false,1317791873⟩⟩,
        ⟨⟨true,138814816⟩,⟨true,138083310⟩⟩, ⟨⟨false,14723870⟩,⟨false,14814521⟩⟩,
        ⟨⟨true,1597507⟩,⟨true,1586023⟩⟩, ⟨⟨false,172124⟩,⟨false,173926⟩⟩,
        ⟨⟨true,19259⟩,⟨true,18626⟩⟩, ⟨⟨false,1882⟩,⟨false,2388⟩⟩, ⟨⟨true,506⟩,⟨true,13⟩⟩], [
        ⟨⟨false,14450614446862⟩,⟨false,14464806423761⟩⟩,
        ⟨⟨true,1296508397071⟩,⟨true,1293983076523⟩⟩,
        ⟨⟨false,126218269097⟩,⟨false,126571136226⟩⟩,
        ⟨⟨true,12794904560⟩,⟨true,12748640456⟩⟩, ⟨⟨false,1319328953⟩,⟨false,1325209561⟩⟩,
        ⟨⟨true,139614641⟩,⟨true,138879991⟩⟩, ⟨⟨false,14810413⟩,⟨false,14901487⟩⟩,
        ⟨⟨true,1607033⟩,⟨true,1595486⟩⟩, ⟨⟨false,173166⟩,⟨false,174973⟩⟩,
        ⟨⟨true,19381⟩,⟨true,18738⟩⟩, ⟨⟨false,1892⟩,⟨false,2404⟩⟩, ⟨⟨true,509⟩,⟨true,14⟩⟩,
        ⟨⟨true,149⟩,⟨false,338⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14487104141560⟩,⟨false,14501313656238⟩⟩, [
        ⟨⟨false,14424036045534⟩,⟨false,14438270091794⟩⟩,
        ⟨⟨true,1288840041423⟩,⟨true,1286315201073⟩⟩,
        ⟨⟨false,125606345985⟩,⟨false,125958481572⟩⟩,
        ⟨⟨true,12723684026⟩,⟨true,12677566074⟩⟩, ⟨⟨false,1311998045⟩,⟨false,1317856235⟩⟩,
        ⟨⟨true,138812434⟩,⟨true,138080857⟩⟩, ⟨⟨false,14723937⟩,⟨false,14814636⟩⟩,
        ⟨⟨true,1597523⟩,⟨true,1585991⟩⟩, ⟨⟨false,172108⟩,⟨false,173958⟩⟩,
        ⟨⟨true,19275⟩,⟨true,18594⟩⟩, ⟨⟨false,1866⟩,⟨false,2420⟩⟩, ⟨⟨true,522⟩,⟨false,19⟩⟩], [
        ⟨⟨false,14487104141560⟩,⟨false,14501313656238⟩⟩,
        ⟨⟨true,1295209326345⟩,⟨true,1292681201172⟩⟩,
        ⟨⟨false,126265201350⟩,⟨false,126618250246⟩⟩,
        ⟨⟨true,12793184339⟩,⟨true,12746910792⟩⟩, ⟨⟨false,1319392864⟩,⟨false,1325273969⟩⟩,
        ⟨⟨true,139612258⟩,⟨true,138877538⟩⟩, ⟨⟨false,14810480⟩,⟨false,14901602⟩⟩,
        ⟨⟨true,1607049⟩,⟨true,1595454⟩⟩, ⟨⟨false,173150⟩,⟨false,175005⟩⟩,
        ⟨⟨true,19397⟩,⟨true,18706⟩⟩, ⟨⟨false,1876⟩,⟨false,2436⟩⟩, ⟨⟨true,525⟩,⟨false,18⟩⟩,
        ⟨⟨true,165⟩,⟨false,370⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14508150186536⟩,⟨false,14522373343824⟩⟩, [
        ⟨⟨false,14445054693276⟩,⟨false,14459302437973⟩⟩,
        ⟨⟨true,1287772503892⟩,⟨true,1285245691370⟩⟩,
        ⟨⟨false,125660961529⟩,⟨false,126013270098⟩⟩,
        ⟨⟨true,12720869368⟩,⟨true,12674738937⟩⟩, ⟨⟨false,1312144130⟩,⟨false,1318003185⟩⟩,
        ⟨⟨true,138804822⟩,⟨true,138073144⟩⟩, ⟨⟨false,14724317⟩,⟨false,14815065⟩⟩,
        ⟨⟨true,1597526⟩,⟨true,1585946⟩⟩, ⟨⟨false,172092⟩,⟨false,173990⟩⟩,
        ⟨⟨true,19291⟩,⟨true,18562⟩⟩, ⟨⟨false,1850⟩,⟨false,2452⟩⟩, ⟨⟨true,538⟩,⟨false,51⟩⟩], [
        ⟨⟨false,14508150186536⟩,⟨false,14522373343824⟩⟩,
        ⟨⟨true,1294140376932⟩,⟨true,1291610280548⟩⟩,
        ⟨⟨false,126319890183⟩,⟨false,126673112101⟩⟩,
        ⟨⟨true,12790365848⟩,⟨true,12744079820⟩⟩, ⟨⟨false,1319539151⟩,⟨false,1325421121⟩⟩,
        ⟨⟨true,139604634⟩,⟨true,138869812⟩⟩, ⟨⟨false,14810860⟩,⟨false,14902032⟩⟩,
        ⟨⟨true,1607052⟩,⟨true,1595409⟩⟩, ⟨⟨false,173134⟩,⟨false,175037⟩⟩,
        ⟨⟨true,19413⟩,⟨true,18674⟩⟩, ⟨⟨false,1860⟩,⟨false,2468⟩⟩, ⟨⟨true,541⟩,⟨false,50⟩⟩,
        ⟨⟨true,181⟩,⟨false,402⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14520182000117⟩,⟨false,14534415028354⟩⟩, [
        ⟨⟨false,14457060113243⟩,⟨false,14471317765350⟩⟩,
        ⟨⟨true,1286979434309⟩,⟨true,1284451205306⟩⟩,
        ⟨⟨false,125713578610⟩,⟨false,126066036913⟩⟩,
        ⟨⟨true,12717363105⟩,⟨true,12671218971⟩⟩, ⟨⟨false,1312378789⟩,⟨false,1318239031⟩⟩,
        ⟨⟨true,138789072⟩,⟨true,138057253⟩⟩, ⟨⟨false,14725357⟩,⟨false,14816161⟩⟩,
        ⟨⟨true,1597479⟩,⟨true,1585849⟩⟩, ⟨⟨false,172076⟩,⟨false,174022⟩⟩,
        ⟨⟨true,19307⟩,⟨true,18530⟩⟩, ⟨⟨false,1834⟩,⟨false,2484⟩⟩, ⟨⟨true,554⟩,⟨false,83⟩⟩], [
        ⟨⟨false,14520182000117⟩,⟨false,14534415028354⟩⟩,
        ⟨⟨true,1293345548504⟩,⟨true,1290814036264⟩⟩,
        ⟨⟨false,126372624979⟩,⟨false,126725996717⟩⟩,
        ⟨⟨true,12786851673⟩,⟨true,12740551929⟩⟩, ⟨⟨false,1319774344⟩,⟨false,1325657502⟩⟩,
        ⟨⟨true,139588845⟩,⟨true,138853885⟩⟩, ⟨⟨false,14811903⟩,⟨false,14903132⟩⟩,
        ⟨⟨true,1607005⟩,⟨true,1595312⟩⟩, ⟨⟨false,173118⟩,⟨false,175069⟩⟩,
        ⟨⟨true,19429⟩,⟨true,18642⟩⟩, ⟨⟨false,1844⟩,⟨false,2500⟩⟩, ⟨⟨true,557⟩,⟨false,82⟩⟩,
        ⟨⟨true,197⟩,⟨false,434⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14526999922123⟩,⟨false,14541239748906⟩⟩, [
        ⟨⟨false,14463855374406⟩,⟨false,14478119845346⟩⟩,
        ⟨⟨true,1286426247197⟩,⟨true,1283897005756⟩⟩,
        ⟨⟨false,125758742778⟩,⟨false,126111323255⟩⟩,
        ⟨⟨true,12713665044⟩,⟨true,12667507483⟩⟩, ⟨⟨false,1312682465⟩,⟨false,1318544108⟩⟩,
        ⟨⟨true,138764083⟩,⟨true,138032082⟩⟩, ⟨⟨false,14727398⟩,⟨false,14818263⟩⟩,
        ⟨⟨true,1597333⟩,⟨true,1585653⟩⟩, ⟨⟨false,172065⟩,⟨false,174060⟩⟩,
        ⟨⟨true,19323⟩,⟨true,18498⟩⟩, ⟨⟨false,1818⟩,⟨false,2516⟩⟩, ⟨⟨true,570⟩,⟨false,115⟩⟩], [
        ⟨⟨false,14526999922123⟩,⟨false,14541239748906⟩⟩,
        ⟨⟨true,1292790505843⟩,⟨true,1290257981214⟩⟩,
        ⟨⟨false,126417941520⟩,⟨false,126771435581⟩⟩,
        ⟨⟨true,12783141062⟩,⟨true,12736827867⟩⟩, ⟨⟨false,1320079055⟩,⟨false,1325963619⟩⟩,
        ⟨⟨true,139563769⟩,⟨true,138828628⟩⟩, ⟨⟨false,14813952⟩,⟨false,14905242⟩⟩,
        ⟨⟨true,1606858⟩,⟨true,1595115⟩⟩, ⟨⟨false,173108⟩,⟨false,175107⟩⟩,
        ⟨⟨true,19445⟩,⟨true,18610⟩⟩, ⟨⟨false,1828⟩,⟨false,2532⟩⟩, ⟨⟨true,573⟩,⟨false,114⟩⟩,
        ⟨⟨true,213⟩,⟨false,466⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14530829344724⟩,⟨false,14545073684446⟩⟩, [
        ⟨⟨false,14467666818814⟩,⟨false,14481935811772⟩⟩,
        ⟨⟨true,1286057165703⟩,⟨true,1283527214149⟩⟩,
        ⟨⟨false,125794556984⟩,⟨false,126147233425⟩⟩,
        ⟨⟨true,12710182630⟩,⟨true,12664012866⟩⟩, ⟨⟨false,1313021776⟩,⟨false,1318884910⟩⟩,
        ⟨⟨true,138730973⟩,⟨true,137998756⟩⟩, ⟨⟨false,14730617⟩,⟨false,14821549⟩⟩,
        ⟨⟨true,1597039⟩,⟨true,1585309⟩⟩, ⟨⟨false,172072⟩,⟨false,174115⟩⟩,
        ⟨⟨true,19339⟩,⟨true,18466⟩⟩, ⟨⟨false,1802⟩,⟨false,2548⟩⟩, ⟨⟨true,586⟩,⟨false,147⟩⟩], [
        ⟨⟨false,14530829344724⟩,⟨false,14545073684446⟩⟩,
        ⟨⟨true,1292419676162⟩,⟨true,1289886440966⟩⟩,
        ⟨⟨false,126453926076⟩,⟨false,126807516274⟩⟩,
        ⟨⟨true,12779642013⟩,⟨true,12733316587⟩⟩, ⟨⟨false,1320419995⟩,⟨false,1326306055⟩⟩,
        ⟨⟨true,139530498⟩,⟨true,138795142⟩⟩, ⟨⟨false,14817185⟩,⟨false,14908544⟩⟩,
        ⟨⟨true,1606562⟩,⟨true,1594768⟩⟩, ⟨⟨false,173115⟩,⟨false,175162⟩⟩,
        ⟨⟨true,19461⟩,⟨true,18578⟩⟩, ⟨⟨false,1812⟩,⟨false,2564⟩⟩, ⟨⟨true,589⟩,⟨false,146⟩⟩,
        ⟨⟨true,229⟩,⟨false,498⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14532961284311⟩,⟨false,14547208532870⟩⟩, [
        ⟨⟨false,14469785307363⟩,⟨false,14484057211408⟩⟩,
        ⟨⟨true,1285819173848⟩,⟨true,1283288734905⟩⟩,
        ⟨⟨false,125821334708⟩,⟨false,126174084391⟩⟩,
        ⟨⟨true,12707165065⟩,⟨true,12660984844⟩⟩, ⟨⟨false,1313362341⟩,⟨false,1319226938⟩⟩,
        ⟨⟨true,138692496⟩,⟨true,137960044⟩⟩, ⟨⟨false,14734952⟩,⟨false,14825956⟩⟩,
        ⟨⟨true,1596569⟩,⟨true,1584787⟩⟩, ⟨⟨false,172105⟩,⟨false,174196⟩⟩,
        ⟨⟨true,19355⟩,⟨true,18434⟩⟩, ⟨⟨false,1786⟩,⟨false,2580⟩⟩, ⟨⟨true,602⟩,⟨false,179⟩⟩], [
        ⟨⟨false,14532961284311⟩,⟨false,14547208532870⟩⟩,
        ⟨⟨true,1292180168477⟩,⟨true,1289646445091⟩⟩,
        ⟨⟨false,126480874891⟩,⟨false,126834538539⟩⟩,
        ⟨⟨true,12776605106⟩,⟨true,12730269186⟩⟩, ⟨⟨false,1320762749⟩,⟨false,1326650278⟩⟩,
        ⟨⟨true,139491773⟩,⟨true,138756177⟩⟩, ⟨⟨false,14821547⟩,⟨false,14912980⟩⟩,
        ⟨⟨true,1606088⟩,⟨true,1594243⟩⟩, ⟨⟨false,173148⟩,⟨false,175243⟩⟩,
        ⟨⟨true,19477⟩,⟨true,18546⟩⟩, ⟨⟨false,1796⟩,⟨false,2596⟩⟩, ⟨⟨true,605⟩,⟨false,178⟩⟩,
        ⟨⟨true,245⟩,⟨false,530⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,353414451785⟩,⟨true,343597383680⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,353414451785⟩,⟨true,343597383680⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z38B0
