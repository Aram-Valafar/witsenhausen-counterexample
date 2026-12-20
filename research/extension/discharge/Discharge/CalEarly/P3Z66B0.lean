import Discharge.CalEarly.P3Z66D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z66B0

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

private def midA : Iv := ⟨⟨false,22603355762329⟩,⟨false,22605393302391⟩⟩
private def halfA : Iv := ⟨⟨false,4012564681788⟩,⟨false,4012627821285⟩⟩
private def midB : Iv := ⟨⟨false,30693987836266⟩,⟨false,30695038176045⟩⟩
private def halfB : Iv := ⟨⟨false,4077017052371⟩,⟨false,4078067392150⟩⟩
private def midDiff : Iv := ⟨⟨true,8090632073940⟩,⟨true,8089644873653⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138597031393⟩,⟨true,4138543096819⟩⟩,
    ⟨⟨false,132011018652⟩,⟨false,132011939826⟩⟩, ⟨⟨false,1176113701⟩,⟨false,1176204502⟩⟩,
    ⟨⟨true,13617681⟩,⟨true,13617558⟩⟩, ⟨⟨true,1044345⟩,⟨true,1044253⟩⟩,
    ⟨⟨false,10923⟩,⟨false,10927⟩⟩, ⟨⟨false,1354⟩,⟨false,1358⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138543799242⟩,⟨false,4138596364850⟩⟩,
    ⟨⟨false,129515107588⟩,⟨false,129551099343⟩⟩, ⟨⟨false,1413168295⟩,⟨false,1413835539⟩⟩,
    ⟨⟨true,11642030⟩,⟨true,11629663⟩⟩, ⟨⟨true,1228373⟩,⟨true,1227127⟩⟩,
    ⟨⟨false,4617⟩,⟨false,4638⟩⟩, ⟨⟨false,1821⟩,⟨false,1829⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1819158580200⟩,⟨false,1819756080200⟩⟩, [
        ⟨⟨false,1807745700052⟩,⟨false,1808348860116⟩⟩,
        ⟨⟨true,202745758154⟩,⟨true,202582474894⟩⟩,
        ⟨⟨false,22733360205⟩,⟨false,22762653174⟩⟩, ⟨⟨true,2559119887⟩,⟨true,2554569251⟩⟩,
        ⟨⟨false,287447240⟩,⟨false,288103961⟩⟩, ⟨⟨true,32478215⟩,⟨true,32387553⟩⟩,
        ⟨⟨false,3654002⟩,⟨false,3666177⟩⟩, ⟨⟨true,414395⟩,⟨true,412772⟩⟩,
        ⟨⟨false,46676⟩,⟨false,46911⟩⟩, ⟨⟨true,5339⟩,⟨true,5264⟩⟩,
        ⟨⟨false,576⟩,⟨false,626⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1819158580200⟩,⟨false,1819756080200⟩⟩,
        ⟨⟨true,204028240970⟩,⟨true,203864961274⟩⟩,
        ⟨⟨false,22877670300⟩,⟨false,22907035501⟩⟩, ⟨⟨true,2575396367⟩,⟨true,2570829247⟩⟩,
        ⟨⟨false,289281733⟩,⟨false,289941275⟩⟩, ⟨⟨true,32685884⟩,⟨true,32594795⟩⟩,
        ⟨⟨false,3677445⟩,⟨false,3689676⟩⟩, ⟨⟨true,417059⟩,⟨true,415427⟩⟩,
        ⟨⟨false,46977⟩,⟨false,47214⟩⟩, ⟨⟨true,5370⟩,⟨true,5296⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3144597729691⟩,⟨false,3145580247219⟩⟩, [
        ⟨⟨false,3126876075042⟩,⟨false,3127868354078⟩⟩,
        ⟨⟨true,331527283110⟩,⟨true,331256277308⟩⟩,
        ⟨⟨false,35307782273⟩,⟨false,35354587356⟩⟩, ⟨⟨true,3792577535⟩,⟨true,3785612039⟩⟩,
        ⟨⟨false,408182908⟩,⟨false,409146822⟩⟩, ⟨⟨true,44377652⟩,⟨true,44249707⟩⟩,
        ⟨⟨false,4821453⟩,⟨false,4838044⟩⟩, ⟨⟨true,530016⟩,⟨true,527851⟩⟩,
        ⟨⟨false,58022⟩,⟨false,58354⟩⟩, ⟨⟨true,6494⟩,⟨true,6366⟩⟩,
        ⟨⟨false,665⟩,⟨false,763⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3144597729691⟩,⟨false,3145580247219⟩⟩,
        ⟨⟨true,333427353497⟩,⟨true,333156400859⟩⟩,
        ⟨⟨false,35512668175⟩,⟨false,35559575951⟩⟩, ⟨⟨true,3814812122⟩,⟨true,3807823598⟩⟩,
        ⟨⟨false,410603155⟩,⟨false,411570894⟩⟩, ⟨⟨true,44643204⟩,⟨true,44514699⟩⟩,
        ⟨⟨false,4850602⟩,⟨false,4867261⟩⟩, ⟨⟨true,533242⟩,⟨true,531071⟩⟩,
        ⟨⟨false,58378⟩,⟨false,58711⟩⟩, ⟨⟨true,6529⟩,⟨true,6402⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4102313068025⟩,⟨false,4103537470341⟩⟩, [
        ⟨⟨false,4081289370254⟩,⟨false,4082526324175⟩⟩,
        ⟨⟨true,410771778974⟩,⟨true,410430026620⟩⟩,
        ⟨⟨false,41892477492⟩,⟨false,41949481142⟩⟩, ⟨⟨true,4342813414⟩,⟨true,4334627793⟩⟩,
        ⟨⟨false,454072097⟩,⟨false,455169781⟩⟩, ⟨⟨true,48236565⟩,⟨true,48094651⟩⟩,
        ⟨⟨false,5144363⟩,⟨false,5162397⟩⟩, ⟨⟨true,557355⟩,⟨true,555018⟩⟩,
        ⟨⟨false,60291⟩,⟨false,60686⟩⟩, ⟨⟨true,6714⟩,⟨true,6535⟩⟩,
        ⟨⟨false,657⟩,⟨false,804⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4102313068025⟩,⟨false,4103537470341⟩⟩,
        ⟨⟨true,412947120872⟩,⟨true,412605468327⟩⟩,
        ⟨⟨false,42120375885⟩,⟨false,42177494285⟩⟩, ⟨⟨true,4366978567⟩,⟨true,4358767538⟩⟩,
        ⟨⟨false,456654290⟩,⟨false,457756113⟩⟩, ⟨⟨true,48515793⟩,⟨true,48373275⟩⟩,
        ⟨⟨false,5174664⟩,⟨false,5192768⟩⟩, ⟨⟨true,560680⟩,⟨true,558337⟩⟩,
        ⟨⟨false,60656⟩,⟨false,61051⟩⟩, ⟨⟨true,6750⟩,⟨true,6573⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4788591743890⟩,⟨false,4789963485249⟩⟩, [
        ⟨⟨false,4765960915932⟩,⟨false,4767346987651⟩⟩,
        ⟨⟨true,457579090386⟩,⟨true,457190953071⟩⟩,
        ⟨⟨false,45098268600⟩,⟨false,45161016932⟩⟩, ⟨⟨true,4563992075⟩,⟨true,4555228881⟩⟩,
        ⟨⟨false,469307808⟩,⟨false,470458401⟩⟩, ⟨⟨true,49297161⟩,⟨true,49150622⟩⟩,
        ⟨⟨false,5217789⟩,⟨false,5236240⟩⟩, ⟨⟨true,562533⟩,⟨true,560122⟩⟩,
        ⟨⟨false,60625⟩,⟨false,61073⟩⟩, ⟨⟨true,6763⟩,⟨true,6536⟩⟩,
        ⟨⟨false,641⟩,⟨false,836⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4788591743890⟩,⟨false,4789963485249⟩⟩,
        ⟨⟨true,459864994279⟩,⟨true,459476987300⟩⟩,
        ⟨⟨false,45333805066⟩,⟨false,45396672569⟩⟩, ⟨⟨true,4588687396⟩,⟨true,4579898024⟩⟩,
        ⟨⟨false,471926821⟩,⟨false,473081634⟩⟩, ⟨⟨true,49578967⟩,⟨true,49431817⟩⟩,
        ⟨⟨false,5248269⟩,⟨false,5266793⟩⟩, ⟨⟨true,565871⟩,⟨true,563452⟩⟩,
        ⟨⟨false,60992⟩,⟨false,61439⟩⟩, ⟨⟨true,6799⟩,⟨true,6574⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5276290871443⟩,⟨false,5277748871197⟩⟩, [
        ⟨⟨false,5252955107759⟩,⟨false,5254428486211⟩⟩,
        ⟨⟨true,483697398546⟩,⟨true,483278828860⟩⟩,
        ⟨⟨false,46504506836⟩,⟨false,46570339711⟩⟩, ⟨⟨true,4640502724⟩,⟨true,4631490869⟩⟩,
        ⟨⟨false,473467804⟩,⟨false,474636598⟩⟩, ⟨⟨true,49526635⟩,⟨true,49378804⟩⟩,
        ⟨⟨false,5230356⟩,⟨false,5248926⟩⟩, ⟨⟨true,563260⟩,⟨true,560795⟩⟩,
        ⟨⟨false,60640⟩,⟨false,61136⟩⟩, ⟨⟨true,6795⟩,⟨true,6520⟩⟩,
        ⟨⟨false,625⟩,⟨false,868⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5276290871443⟩,⟨false,5277748871197⟩⟩,
        ⟨⟨true,486021516365⟩,⟨true,485603092641⟩⟩,
        ⟨⟨false,46742128691⟩,⟨false,46808082206⟩⟩, ⟨⟨true,4665312654⟩,⟨true,4656274404⟩⟩,
        ⟨⟨false,476093126⟩,⟨false,477266160⟩⟩, ⟨⟨true,49808792⟩,⟨true,49660348⟩⟩,
        ⟨⟨false,5260858⟩,⟨false,5279498⟩⟩, ⟨⟨true,566599⟩,⟨true,564126⟩⟩,
        ⟨⟨false,61007⟩,⟨false,61502⟩⟩, ⟨⟨true,6831⟩,⟨true,6558⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5619999839827⟩,⟨false,5621505646175⟩⟩, [
        ⟨⟨false,5596402048863⟩,⟨false,5597923787263⟩⟩,
        ⟨⟨true,497033808070⟩,⟨true,496595196525⟩⟩,
        ⟨⟨false,47027032295⟩,⟨false,47094399508⟩⟩, ⟨⟨true,4661332933⟩,⟨true,4652229077⟩⟩,
        ⟨⟨false,474299704⟩,⟨false,475473518⟩⟩, ⟨⟨true,49560613⟩,⟨true,49412491⟩⟩,
        ⟨⟨false,5231711⟩,⟨false,5250341⟩⟩, ⟨⟨true,563341⟩,⟨true,560827⟩⟩,
        ⟨⟨false,60624⟩,⟨false,61168⟩⟩, ⟨⟨true,6827⟩,⟨true,6504⟩⟩,
        ⟨⟨false,609⟩,⟨false,900⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5619999839827⟩,⟨false,5621505646175⟩⟩,
        ⟨⟨true,499368319203⟩,⟨true,498929859630⟩⟩,
        ⟨⟨false,47265071311⟩,⟨false,47332559592⟩⟩, ⟨⟨true,4686159808⟩,⟨true,4677029518⟩⟩,
        ⟨⟨false,476925716⟩,⟨false,478103773⟩⟩, ⟨⟨true,49842799⟩,⟨true,49694068⟩⟩,
        ⟨⟨false,5262215⟩,⟨false,5280914⟩⟩, ⟨⟨true,566680⟩,⟨true,564158⟩⟩,
        ⟨⟨false,60991⟩,⟨false,61534⟩⟩, ⟨⟨true,6863⟩,⟨true,6542⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5860224263898⟩,⟨false,5861754419270⟩⟩, [
        ⟨⟨false,5836555350407⟩,⟨false,5838101677546⟩⟩,
        ⟨⟨true,502788666585⟩,⟨true,502336763025⟩⟩,
        ⟨⟨false,47168684842⟩,⟨false,47236710746⟩⟩, ⟨⟨true,4664952278⟩,⟨true,4655822856⟩⟩,
        ⟨⟨false,474393095⟩,⟨false,475567846⟩⟩, ⟨⟨true,49563142⟩,⟨true,49414949⟩⟩,
        ⟨⟨false,5231754⟩,⟨false,5250432⟩⟩, ⟨⟨true,563373⟩,⟨true,560811⟩⟩,
        ⟨⟨false,60608⟩,⟨false,61200⟩⟩, ⟨⟨true,6859⟩,⟨true,6488⟩⟩,
        ⟨⟨false,593⟩,⟨false,932⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5860224263898⟩,⟨false,5861754419270⟩⟩,
        ⟨⟨true,505124980625⟩,⟨true,504673230397⟩⟩,
        ⟨⟨false,47406770751⟩,⟨false,47474917809⟩⟩, ⟨⟨true,4689780404⟩,⟨true,4680624540⟩⟩,
        ⟨⟨false,477019140⟩,⟨false,478198135⟩⟩, ⟨⟨true,49845328⟩,⟨true,49696526⟩⟩,
        ⟨⟨false,5262258⟩,⟨false,5281005⟩⟩, ⟨⟨true,566712⟩,⟨true,564142⟩⟩,
        ⟨⟨false,60975⟩,⟨false,61566⟩⟩, ⟨⟨true,6895⟩,⟨true,6526⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6026730639505⟩,⟨false,6028271397275⟩⟩, [
        ⟨⟨false,6003053412179⟩,⟨false,6004610398058⟩⟩,
        ⟨⟨true,504291941401⟩,⟨true,503831134367⟩⟩,
        ⟨⟨false,47185163105⟩,⟨false,47253373881⟩⟩, ⟨⟨true,4665156838⟩,⟨true,4656024023⟩⟩,
        ⟨⟨false,474395680⟩,⟨false,475570526⟩⟩, ⟨⟨true,49563205⟩,⟨true,49414963⟩⟩,
        ⟨⟨false,5231738⟩,⟨false,5250464⟩⟩, ⟨⟨true,563405⟩,⟨true,560795⟩⟩,
        ⟨⟨false,60592⟩,⟨false,61232⟩⟩, ⟨⟨true,6891⟩,⟨true,6472⟩⟩,
        ⟨⟨false,577⟩,⟨false,964⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6026730639505⟩,⟨false,6028271397275⟩⟩,
        ⟨⟨true,506628356873⟩,⟨true,506167703174⟩⟩,
        ⟨⟨false,47423250327⟩,⟨false,47491582261⟩⟩, ⟨⟨true,4689984980⟩,⟨true,4680825725⟩⟩,
        ⟨⟨false,477021725⟩,⟨false,478200815⟩⟩, ⟨⟨true,49845391⟩,⟨true,49696540⟩⟩,
        ⟨⟨false,5262242⟩,⟨false,5281037⟩⟩, ⟨⟨true,566744⟩,⟨true,564126⟩⟩,
        ⟨⟨false,60959⟩,⟨false,61598⟩⟩, ⟨⟨true,6927⟩,⟨true,6510⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6141182772440⟩,⟨false,6142730776054⟩⟩, [
        ⟨⟨false,6117502404565⟩,⟨false,6119066664921⟩⟩,
        ⟨⟨true,503608461107⟩,⟨true,503141605642⟩⟩,
        ⟨⟨false,47191374653⟩,⟨false,47259666950⟩⟩, ⟨⟨true,4665093118⟩,⟨true,4655959065⟩⟩,
        ⟨⟨false,474396363⟩,⟨false,475571269⟩⟩, ⟨⟨true,49563218⟩,⟨true,49414928⟩⟩,
        ⟨⟨false,5231722⟩,⟨false,5250496⟩⟩, ⟨⟨true,563422⟩,⟨true,560764⟩⟩,
        ⟨⟨false,60576⟩,⟨false,61264⟩⟩, ⟨⟨true,6908⟩,⟨true,6441⟩⟩,
        ⟨⟨false,561⟩,⟨false,996⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6141182772440⟩,⟨false,6142730776054⟩⟩,
        ⟨⟨true,505944844267⟩,⟨true,505478142418⟩⟩,
        ⟨⟨false,47429462229⟩,⟨false,47497875687⟩⟩, ⟨⟨true,4689921257⟩,⟨true,4680760762⟩⟩,
        ⟨⟨false,477022408⟩,⟨false,478201558⟩⟩, ⟨⟨true,49845404⟩,⟨true,49696505⟩⟩,
        ⟨⟨false,5262226⟩,⟨false,5281069⟩⟩, ⟨⟨true,566761⟩,⟨true,564095⟩⟩,
        ⟨⟨false,60943⟩,⟨false,61630⟩⟩, ⟨⟨true,6944⟩,⟨true,6479⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6219200827512⟩,⟨false,6220757051949⟩⟩, [
        ⟨⟨false,6195502377499⟩,⟨false,6197074938538⟩⟩,
        ⟨⟨true,501967407647⟩,⟨true,501496379342⟩⟩,
        ⟨⟨false,47227370810⟩,⟨false,47295829930⟩⟩, ⟨⟨true,4664273346⟩,⟨true,4655133457⟩⟩,
        ⟨⟨false,474415646⟩,⟨false,475590763⟩⟩, ⟨⟨true,49562774⟩,⟨true,49414433⟩⟩,
        ⟨⟨false,5231712⟩,⟨false,5250534⟩⟩, ⟨⟨true,563438⟩,⟨true,560732⟩⟩,
        ⟨⟨false,60560⟩,⟨false,61296⟩⟩, ⟨⟨true,6924⟩,⟨true,6409⟩⟩,
        ⟨⟨false,545⟩,⟨false,1028⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6219200827512⟩,⟨false,6220757051949⟩⟩,
        ⟨⟨true,504303378877⟩,⟨true,503832505247⟩⟩,
        ⟨⟨false,47465468078⟩,⟨false,47534048364⟩⟩, ⟨⟨true,4689101250⟩,⟨true,4679934922⟩⟩,
        ⟨⟨false,477041697⟩,⟨false,478221059⟩⟩, ⟨⟨true,49844960⟩,⟨true,49696010⟩⟩,
        ⟨⟨false,5262216⟩,⟨false,5281107⟩⟩, ⟨⟨true,566777⟩,⟨true,564063⟩⟩,
        ⟨⟨false,60927⟩,⟨false,61662⟩⟩, ⟨⟨true,6960⟩,⟨true,6447⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6271942475894⟩,⟨false,6273506492537⟩⟩, [
        ⟨⟨false,6248208935099⟩,⟨false,6249789381117⟩⟩,
        ⟨⟨true,500060876967⟩,⟨true,499586933037⟩⟩,
        ⟨⟨false,47297335018⟩,⟨false,47365994072⟩⟩, ⟨⟨true,4661669672⟩,⟨true,4652518867⟩⟩,
        ⟨⟨false,474513824⟩,⟨false,475689535⟩⟩, ⟨⟨true,49559048⟩,⟨true,49410633⟩⟩,
        ⟨⟨false,5231833⟩,⟨false,5250703⟩⟩, ⟨⟨true,563454⟩,⟨true,560700⟩⟩,
        ⟨⟨false,60544⟩,⟨false,61328⟩⟩, ⟨⟨true,6940⟩,⟨true,6377⟩⟩,
        ⟨⟨false,529⟩,⟨false,1060⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6271942475894⟩,⟨false,6273506492537⟩⟩,
        ⟨⟨true,502395542312⟩,⟨true,501921754757⟩⟩,
        ⟨⟨false,47535481547⟩,⟨false,47604261757⟩⟩, ⟨⟨true,4686495694⟩,⟨true,4677318447⟩⟩,
        ⟨⟨false,477139946⟩,⟨false,478319903⟩⟩, ⟨⟨true,49841230⟩,⟨true,49692206⟩⟩,
        ⟨⟨false,5262337⟩,⟨false,5281276⟩⟩, ⟨⟨true,566793⟩,⟨true,564031⟩⟩,
        ⟨⟨false,60911⟩,⟨false,61694⟩⟩, ⟨⟨true,6976⟩,⟨true,6415⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6307301447755⟩,⟨false,6308872197654⟩⟩, [
        ⟨⟨false,6283520851378⟩,⟨false,6285108116258⟩⟩,
        ⟨⟨true,498246852715⟩,⟨true,497770849173⟩⟩,
        ⟨⟨false,47391197196⟩,⟨false,47460054362⟩⟩, ⟨⟨true,4656778042⟩,⟨true,4647612418⟩⟩,
        ⟨⟨false,474770526⟩,⟨false,475947294⟩⟩, ⟨⟨true,49545508⟩,⟨true,49396978⟩⟩,
        ⟨⟨false,5232530⟩,⟨false,5251452⟩⟩, ⟨⟨true,563439⟩,⟨true,560637⟩⟩,
        ⟨⟨false,60528⟩,⟨false,61360⟩⟩, ⟨⟨true,6956⟩,⟨true,6345⟩⟩,
        ⟨⟨false,513⟩,⟨false,1092⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6307301447755⟩,⟨false,6308872197654⟩⟩,
        ⟨⟨true,500579065854⟩,⟨true,500103220658⟩⟩,
        ⟨⟨false,47629472424⟩,⟨false,47698450755⟩⟩, ⟨⟨true,4681597264⟩,⟨true,4672405191⟩⟩,
        ⟨⟨false,477397011⟩,⟨false,478578024⟩⟩, ⟨⟨true,49827668⟩,⟨true,49678531⟩⟩,
        ⟨⟨false,5263035⟩,⟨false,5282025⟩⟩, ⟨⟨true,566778⟩,⟨true,563968⟩⟩,
        ⟨⟨false,60895⟩,⟨false,61726⟩⟩, ⟨⟨true,6992⟩,⟨true,6383⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6330810380139⟩,⟨false,6332386617466⟩⟩, [
        ⟨⟨false,6306977344220⟩,⟨false,6308570166536⟩⟩,
        ⟨⟨true,496683826189⟩,⟨true,496206355682⟩⟩,
        ⟨⟨false,47495798086⟩,⟨false,47564833815⟩⟩, ⟨⟨true,4649747554⟩,⟨true,4640564760⟩⟩,
        ⟨⟨false,475245078⟩,⟨false,476423377⟩⟩, ⟨⟨true,49513362⟩,⟨true,49364660⟩⟩,
        ⟨⟨false,5234696⟩,⟨false,5253677⟩⟩, ⟨⟨true,563312⟩,⟨true,560462⟩⟩,
        ⟨⟨false,60514⟩,⟨false,61394⟩⟩, ⟨⟨true,6972⟩,⟨true,6313⟩⟩,
        ⟨⟨false,497⟩,⟨false,1124⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6330810380139⟩,⟨false,6332386617466⟩⟩,
        ⟨⟨true,499012514831⟩,⟨true,498535204534⟩⟩,
        ⟨⟨false,47734311226⟩,⟨false,47803468159⟩⟩, ⟨⟨true,4674550646⟩,⟨true,4665341394⟩⟩,
        ⟨⟨false,477872660⟩,⟨false,479055207⟩⟩, ⟨⟨true,49795447⟩,⟨true,49646139⟩⟩,
        ⟨⟨false,5265205⟩,⟨false,5284253⟩⟩, ⟨⟨true,566651⟩,⟨true,563793⟩⟩,
        ⟨⟨false,60881⟩,⟨false,61760⟩⟩, ⟨⟨true,7008⟩,⟨true,6351⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6346311159464⟩,⟨false,6347891686199⟩⟩, [
        ⟨⟨false,6322425931349⟩,⟨false,6324023095756⟩⟩,
        ⟨⟨true,495417620986⟩,⟨true,494939090032⟩⟩,
        ⟨⟨false,47599875906⟩,⟨false,47669063914⟩⟩, ⟨⟨true,4641167932⟩,⟨true,4631967335⟩⟩,
        ⟨⟨false,475954368⟩,⟨false,477134581⟩⟩, ⟨⟨true,49454577⟩,⟨true,49305640⟩⟩,
        ⟨⟨false,5239562⟩,⟨false,5258608⟩⟩, ⟨⟨true,562927⟩,⟨true,560027⟩⟩,
        ⟨⟨false,60524⟩,⟨false,61452⟩⟩, ⟨⟨true,6988⟩,⟨true,6281⟩⟩,
        ⟨⟨false,481⟩,⟨false,1156⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6346311159464⟩,⟨false,6347891686199⟩⟩,
        ⟨⟨true,497742007129⟩,⟨true,497263638121⟩⟩,
        ⟨⟨false,47838744739⟩,⟨false,47908054038⟩⟩, ⟨⟨true,4665941531⟩,⟨true,4656714457⟩⟩,
        ⟨⟨false,478584399⟩,⟨false,479768866⟩⟩, ⟨⟨true,49736457⟩,⟨true,49586914⟩⟩,
        ⟨⟨false,5270087⟩,⟨false,5289204⟩⟩, ⟨⟨true,566264⟩,⟨true,563357⟩⟩,
        ⟨⟨false,60891⟩,⟨false,61819⟩⟩, ⟨⟨true,7024⟩,⟨true,6319⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6356447040565⟩,⟨false,6358030814192⟩⟩, [
        ⟨⟨false,6332513746295⟩,⟨false,6334114194615⟩⟩,
        ⟨⟨true,494435546946⟩,⟨true,493956236114⟩⟩,
        ⟨⟨false,47695678624⟩,⟨false,47764991851⟩⟩, ⟨⟨true,4631802979⟩,⟨true,4622585226⟩⟩,
        ⟨⟨false,476871704⟩,⟨false,478054077⟩⟩, ⟨⟨true,49364555⟩,⟨true,49215317⟩⟩,
        ⟨⟨false,5248396⟩,⟨false,5267519⟩⟩, ⟨⟨true,562078⟩,⟨true,559127⟩⟩,
        ⟨⟨false,60585⟩,⟨false,61562⟩⟩, ⟨⟨true,7004⟩,⟨true,6249⟩⟩,
        ⟨⟨false,465⟩,⟨false,1188⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6356447040565⟩,⟨false,6358030814192⟩⟩,
        ⟨⟨true,496755234400⟩,⟨true,496276086787⟩⟩,
        ⟨⟨false,47935007717⟩,⟨false,48004442356⟩⟩, ⟨⟨true,4656531401⟩,⟨true,4647287136⟩⟩,
        ⟨⟨false,479506176⟩,⟨false,480692811⟩⟩, ⟨⟨true,49645999⟩,⟨true,49496155⟩⟩,
        ⟨⟨false,5278962⟩,⟨false,5298157⟩⟩, ⟨⟨true,565411⟩,⟨true,562454⟩⟩,
        ⟨⟨false,60953⟩,⟨false,61930⟩⟩, ⟨⟨true,7040⟩,⟨true,6287⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6363019937576⟩,⟨false,6364606105467⟩⟩, [
        ⟨⟨false,6339044854391⟩,⟨false,6340647721330⟩⟩,
        ⟨⟨true,493698806624⟩,⟨true,493218924734⟩⟩,
        ⟨⟨false,47778914324⟩,⟨false,47848327724⟩⟩, ⟨⟨true,4622384698⟩,⟨true,4613151275⟩⟩,
        ⟨⟨false,477939043⟩,⟨false,479123706⟩⟩, ⟨⟨true,49243428⟩,⟨true,49093835⟩⟩,
        ⟨⟨false,5262144⟩,⟨false,5281358⟩⟩, ⟨⟨true,560535⟩,⟨true,557528⟩⟩,
        ⟨⟨false,60739⟩,⟨false,61765⟩⟩, ⟨⟨true,7008⟩,⟨true,6204⟩⟩,
        ⟨⟨false,449⟩,⟨false,1220⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6363019937576⟩,⟨false,6364606105467⟩⟩,
        ⟨⟨true,496013765459⟩,⟨true,495534047522⟩⟩,
        ⟨⟨false,48018779300⟩,⟨false,48088314288⟩⟩, ⟨⟨true,4647052294⟩,⟨true,4637792314⟩⟩,
        ⟨⟨false,480580430⟩,⟨false,481769362⟩⟩, ⟨⟨true,49524085⟩,⟨true,49373885⟩⟩,
        ⟨⟨false,5292801⟩,⟨false,5312085⟩⟩, ⟨⟨true,563857⟩,⟨true,560848⟩⟩,
        ⟨⟨false,61109⟩,⟨false,62134⟩⟩, ⟨⟨true,7043⟩,⟨true,6242⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5277941898215⟩,⟨false,5284298836396⟩⟩, [
        ⟨⟨false,5246033141841⟩,⟨false,5252394659074⟩⟩,
        ⟨⟨true,578061815577⟩,⟨true,576923481176⟩⟩,
        ⟨⟨false,63531625118⟩,⟨false,63705967991⟩⟩, ⟨⟨true,7030222729⟩,⟨true,7005521276⟩⟩,
        ⟨⟨false,773504812⟩,⟨false,776845326⟩⟩, ⟨⟨true,85954606⟩,⟨true,85516541⟩⟩,
        ⟨⟨false,9466573⟩,⟨false,9522816⟩⟩, ⟨⟨true,1056377⟩,⟨true,1049245⟩⟩,
        ⟨⟨false,116422⟩,⟨false,117345⟩⟩, ⟨⟨true,13068⟩,⟨true,12917⟩⟩,
        ⟨⟨false,1413⟩,⟨false,1479⟩⟩, ⟨⟨true,188⟩,⟨true,135⟩⟩], [
        ⟨⟨false,5277941898215⟩,⟨false,5284298836396⟩⟩,
        ⟨⟨true,581582605728⟩,⟨true,580442031377⟩⟩,
        ⟨⟨false,63920123954⟩,⟨false,64095021327⟩⟩, ⟨⟨true,7073270152⟩,⟨true,7048472972⟩⟩,
        ⟨⟨false,778259558⟩,⟨false,781614527⟩⟩, ⟨⟨true,86483661⟩,⟨true,86043554⟩⟩,
        ⟨⟨false,9525066⟩,⟨false,9581574⟩⟩, ⟨⟨true,1062913⟩,⟨true,1055744⟩⟩,
        ⟨⟨false,117149⟩,⟨false,118074⟩⟩, ⟨⟨true,13148⟩,⟨true,12999⟩⟩,
        ⟨⟨false,1423⟩,⟨false,1489⟩⟩, ⟨⟨true,189⟩,⟨true,135⟩⟩, ⟨⟨true,9⟩,⟨false,45⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8619585783065⟩,⟨false,8629471218999⟩⟩, [
        ⟨⟨false,8572316152933⟩,⟨false,8582212259594⟩⟩,
        ⟨⟨true,897429318851⟩,⟨true,895688264659⟩⟩,
        ⟨⟨false,94134333178⟩,⟨false,94392305416⟩⟩, ⟨⟨true,9983973936⟩,⟨true,9948710458⟩⟩,
        ⟨⟨false,1057057793⟩,⟨false,1061662585⟩⟩, ⟨⟨true,113465840⟩,⟨true,112881535⟩⟩,
        ⟨⟨false,12111941⟩,⟨false,12184724⟩⟩, ⟨⟨true,1314379⟩,⟨true,1305380⟩⟩,
        ⟨⟨false,141248⟩,⟨false,142407⟩⟩, ⟨⟨true,15527⟩,⟨true,15304⟩⟩,
        ⟨⟨false,1623⟩,⟨false,1742⟩⟩, ⟨⟨true,237⟩,⟨true,133⟩⟩], [
        ⟨⟨false,8619585783065⟩,⟨false,8629471218999⟩⟩,
        ⟨⟨true,902428115342⟩,⟨true,900684144873⟩⟩,
        ⟨⟨false,94665162158⟩,⟨false,94923877609⟩⟩, ⟨⟨true,10040787728⟩,⟨true,10005398194⟩⟩,
        ⟨⟨false,1063140417⟩,⟨false,1067763788⟩⟩, ⟨⟨true,114123991⟩,⟨true,113537127⟩⟩,
        ⟨⟨false,12182901⟩,⟨false,12256019⟩⟩, ⟨⟨true,1322133⟩,⟨true,1313092⟩⟩,
        ⟨⟨false,142094⟩,⟨false,143255⟩⟩, ⟨⟨true,15619⟩,⟨true,15399⟩⟩,
        ⟨⟨false,1634⟩,⟨false,1752⟩⟩, ⟨⟨true,238⟩,⟨true,133⟩⟩, ⟨⟨true,25⟩,⟨false,77⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10717198559272⟩,⟨false,10728987513447⟩⟩, [
        ⟨⟨false,10662925978090⟩,⟨false,10674730427610⟩⟩,
        ⟨⟨true,1068353416821⟩,⟨true,1066299360015⟩⟩,
        ⟨⟨false,108092444390⟩,⟨false,108389148772⟩⟩,
        ⟨⟨true,11133007121⟩,⟨true,11093469202⟩⟩, ⟨⟨false,1151170712⟩,⟨false,1156218982⟩⟩,
        ⟨⟨true,121265640⟩,⟨true,120637024⟩⟩, ⟨⟨false,12752505⟩,⟨false,12829628⟩⟩,
        ⟨⟨true,1367836⟩,⟨true,1358390⟩⟩, ⟨⟨false,145625⟩,⟨false,146868⟩⟩,
        ⟨⟨true,15923⟩,⟨true,15646⟩⟩, ⟨⟨false,1628⟩,⟨false,1798⟩⟩, ⟨⟨true,269⟩,⟨true,117⟩⟩], [
        ⟨⟨false,10717198559272⟩,⟨false,10728987513447⟩⟩,
        ⟨⟨true,1073926711109⟩,⟨true,1071869583333⟩⟩,
        ⟨⟨false,108670491610⟩,⟨false,108967998037⟩⟩,
        ⟨⟨true,11193720749⟩,⟨true,11154048048⟩⟩, ⟨⟨false,1157574731⟩,⟨false,1162642624⟩⟩,
        ⟨⟨true,121950513⟩,⟨true,121319224⟩⟩, ⟨⟨false,12825669⟩,⟨false,12903142⟩⟩,
        ⟨⟨true,1375773⟩,⟨true,1366290⟩⟩, ⟨⟨false,146485⟩,⟨false,147731⟩⟩,
        ⟨⟨true,16015⟩,⟨true,15742⟩⟩, ⟨⟨false,1639⟩,⟨false,1809⟩⟩, ⟨⟨true,270⟩,⟨true,117⟩⟩,
        ⟨⟨true,41⟩,⟨false,109⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12022648026544⟩,⟨false,12035427936335⟩⟩, [
        ⟨⟨false,11965405364027⟩,⟨false,11978203890301⟩⟩,
        ⟨⟨true,1156172588068⟩,⟨true,1153958637020⟩⟩,
        ⟨⟨false,114014018851⟩,⟨false,114327961757⟩⟩,
        ⟨⟨true,11536094074⟩,⟨true,11494940284⟩⟩, ⟨⟨false,1178486177⟩,⟨false,1183675577⟩⟩,
        ⟨⟨true,123142368⟩,⟨true,122501904⟩⟩, ⟨⟨false,12880233⟩,⟨false,12958353⟩⟩,
        ⟨⟨true,1376711⟩,⟨true,1367152⟩⟩, ⟨⟨false,146205⟩,⟨false,147503⟩⟩,
        ⟨⟨true,15990⟩,⟨true,15664⟩⟩, ⟨⟨false,1612⟩,⟨false,1830⟩⟩, ⟨⟨true,301⟩,⟨true,101⟩⟩], [
        ⟨⟨false,12022648026544⟩,⟨false,12035427936335⟩⟩,
        ⟨⟨true,1161947262006⟩,⟨true,1159730227110⟩⟩,
        ⟨⟨false,114605766843⟩,⟨false,114920528289⟩⟩,
        ⟨⟨true,11597745314⟩,⟨true,11556454524⟩⟩, ⟨⟨false,1184954275⟩,⟨false,1190163517⟩⟩,
        ⟨⟨true,123831665⟩,⟨true,123188511⟩⟩, ⟨⟨false,12953700⟩,⟨false,13032170⟩⟩,
        ⟨⟨true,1384668⟩,⟨true,1375070⟩⟩, ⟨⟨false,147067⟩,⟨false,148368⟩⟩,
        ⟨⟨true,16082⟩,⟨true,15760⟩⟩, ⟨⟨false,1623⟩,⟨false,1841⟩⟩, ⟨⟨true,302⟩,⟨true,101⟩⟩,
        ⟨⟨true,57⟩,⟨false,141⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12828145907295⟩,⟨false,12841417802683⟩⟩, [
        ⟨⟨false,12769766863608⟩,⟨false,12783059108626⟩⟩,
        ⟨⟨true,1198814399329⟩,⟨true,1196519983163⟩⟩,
        ⟨⟨false,116279776741⟩,⟨false,116600986901⟩⟩,
        ⟨⟨true,11657976487⟩,⟨true,11616268831⟩⟩, ⟨⟨false,1185019987⟩,⟨false,1190248381⟩⟩,
        ⟨⟨true,123498772⟩,⟨true,122855657⟩⟩, ⟨⟨false,12899471⟩,⟨false,12977794⟩⟩,
        ⟨⟨true,1377798⟩,⟨true,1368183⟩⟩, ⟨⟨false,146238⟩,⟨false,147586⟩⟩,
        ⟨⟨true,16022⟩,⟨true,15648⟩⟩, ⟨⟨false,1596⟩,⟨false,1862⟩⟩, ⟨⟨true,333⟩,⟨true,85⟩⟩], [
        ⟨⟨false,12828145907295⟩,⟨false,12841417802683⟩⟩,
        ⟨⟨true,1204649915383⟩,⟨true,1202352425181⟩⟩,
        ⟨⟨false,116874801756⟩,⟨false,117196834526⟩⟩,
        ⟨⟨true,11719805636⟩,⟨true,11677960504⟩⟩, ⟨⟨false,1191497741⟩,⟨false,1196746015⟩⟩,
        ⟨⟨true,124188599⟩,⟨true,123542793⟩⟩, ⟨⟨false,12972964⟩,⟨false,13051639⟩⟩,
        ⟨⟨true,1385756⟩,⟨true,1376101⟩⟩, ⟨⟨false,147100⟩,⟨false,148451⟩⟩,
        ⟨⟨true,16114⟩,⟨true,15744⟩⟩, ⟨⟨false,1607⟩,⟨false,1873⟩⟩, ⟨⟨true,334⟩,⟨true,85⟩⟩,
        ⟨⟨true,73⟩,⟨false,173⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13320909177501⟩,⟨false,13334408999500⟩⟩, [
        ⟨⟨false,13262160792230⟩,⟨false,13275681786992⟩⟩,
        ⟨⟨true,1217783476192⟩,⟨true,1215448909165⟩⟩,
        ⟨⟨false,117015933293⟩,⟨false,117339974007⟩⟩,
        ⟨⟨true,11687085109⟩,⟨true,11645214272⟩⟩, ⟨⟨false,1186169846⟩,⟨false,1191406898⟩⟩,
        ⟨⟨true,123545340⟩,⟨true,122901758⟩⟩, ⟨⟨false,12901316⟩,⟨false,12979703⟩⟩,
        ⟨⟨true,1377899⟩,⟨true,1368235⟩⟩, ⟨⟨false,146222⟩,⟨false,147618⟩⟩,
        ⟨⟨true,16054⟩,⟨true,15632⟩⟩, ⟨⟨false,1580⟩,⟨false,1894⟩⟩, ⟨⟨true,365⟩,⟨true,69⟩⟩], [
        ⟨⟨false,13320909177501⟩,⟨false,13334408999500⟩⟩,
        ⟨⟨true,1223633508533⟩,⟨true,1221295873431⟩⟩,
        ⟨⟨false,117611535209⟩,⟨false,117936399382⟩⟩,
        ⟨⟨true,11748937473⟩,⟨true,11706929078⟩⟩, ⟨⟨false,1192648536⟩,⟨false,1197905473⟩⟩,
        ⟨⟨true,124235205⟩,⟨true,123588932⟩⟩, ⟨⟨false,12974810⟩,⟨false,13053549⟩⟩,
        ⟨⟨true,1385857⟩,⟨true,1376153⟩⟩, ⟨⟨false,147084⟩,⟨false,148483⟩⟩,
        ⟨⟨true,16146⟩,⟨true,15728⟩⟩, ⟨⟨false,1591⟩,⟨false,1905⟩⟩, ⟨⟨true,366⟩,⟨true,69⟩⟩,
        ⟨⟨true,89⟩,⟨false,205⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13619778847556⟩,⟨false,13633372628682⟩⟩, [
        ⟨⟨false,13560942187551⟩,⟨false,13574557452247⟩⟩,
        ⟨⟨true,1224941626938⟩,⟨true,1222586949148⟩⟩,
        ⟨⟨false,117191665016⟩,⟨false,117516661993⟩⟩,
        ⟨⟨true,11691564397⟩,⟨true,11649657149⟩⟩, ⟨⟨false,1186284762⟩,⟨false,1191523118⟩⟩,
        ⟨⟨true,123548434⟩,⟨true,122904770⟩⟩, ⟨⟨false,12901374⟩,⟨false,12979810⟩⟩,
        ⟨⟨true,1377931⟩,⟨true,1368219⟩⟩, ⟨⟨false,146206⟩,⟨false,147650⟩⟩,
        ⟨⟨true,16086⟩,⟨true,15616⟩⟩, ⟨⟨false,1564⟩,⟨false,1926⟩⟩, ⟨⟨true,397⟩,⟨true,53⟩⟩], [
        ⟨⟨false,13619778847556⟩,⟨false,13633372628682⟩⟩,
        ⟨⟨true,1230793889476⟩,⟨true,1228436145040⟩⟩,
        ⟨⟨false,117787324659⟩,⟨false,118113145231⟩⟩,
        ⟨⟨true,11753418291⟩,⟨true,11711373477⟩⟩, ⟨⟨false,1192763493⟩,⟨false,1198021731⟩⟩,
        ⟨⟨true,124238301⟩,⟨true,123591944⟩⟩, ⟨⟨false,12974868⟩,⟨false,13053656⟩⟩,
        ⟨⟨true,1385889⟩,⟨true,1376137⟩⟩, ⟨⟨false,147068⟩,⟨false,148515⟩⟩,
        ⟨⟨true,16178⟩,⟨true,15712⟩⟩, ⟨⟨false,1575⟩,⟨false,1937⟩⟩, ⟨⟨true,398⟩,⟨true,53⟩⟩,
        ⟨⟨true,105⟩,⟨false,237⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13799498242218⟩,⟨false,13813121908096⟩⟩, [
        ⟨⟨false,13740652214729⟩,⟨false,13754297428004⟩⟩,
        ⟨⟨true,1226615544976⟩,⟨true,1224250557976⟩⟩,
        ⟨⟨false,117210226605⟩,⟨false,117535441235⟩⟩,
        ⟨⟨true,11691796328⟩,⟨true,11649885064⟩⟩, ⟨⟨false,1186287701⟩,⟨false,1191526164⟩⟩,
        ⟨⟨true,123548501⟩,⟨true,122904789⟩⟩, ⟨⟨false,12901358⟩,⟨false,12979842⟩⟩,
        ⟨⟨true,1377963⟩,⟨true,1368203⟩⟩, ⟨⟨false,146190⟩,⟨false,147682⟩⟩,
        ⟨⟨true,16118⟩,⟨true,15600⟩⟩, ⟨⟨false,1548⟩,⟨false,1958⟩⟩, ⟨⟨true,429⟩,⟨true,37⟩⟩], [
        ⟨⟨false,13799498242218⟩,⟨false,13813121908096⟩⟩,
        ⟨⟨true,1232467922483⟩,⟨true,1230099868827⟩⟩,
        ⟨⟨false,117805887741⟩,⟨false,118131925973⟩⟩,
        ⟨⟨true,11753650241⟩,⟨true,11711601412⟩⟩, ⟨⟨false,1192766432⟩,⟨false,1198024777⟩⟩,
        ⟨⟨true,124238368⟩,⟨true,123591963⟩⟩, ⟨⟨false,12974852⟩,⟨false,13053688⟩⟩,
        ⟨⟨true,1385921⟩,⟨true,1376121⟩⟩, ⟨⟨false,147052⟩,⟨false,148547⟩⟩,
        ⟨⟨true,16210⟩,⟨true,15696⟩⟩, ⟨⟨false,1559⟩,⟨false,1969⟩⟩, ⟨⟨true,430⟩,⟨true,37⟩⟩,
        ⟨⟨true,121⟩,⟨false,269⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13906637225252⟩,⟨false,13920277707597⟩⟩, [
        ⟨⟨false,13847788648010⟩,⟨false,13861450703618⟩⟩,
        ⟨⟨true,1226036617930⟩,⟨true,1223665683706⟩⟩,
        ⟨⟨false,117215263965⟩,⟨false,117540550941⟩⟩,
        ⟨⟨true,11691747029⟩,⟨true,11649834726⟩⟩, ⟨⟨false,1186288200⟩,⟨false,1191526723⟩⟩,
        ⟨⟨true,123548516⟩,⟨true,122904756⟩⟩, ⟨⟨false,12901342⟩,⟨false,12979874⟩⟩,
        ⟨⟨true,1377980⟩,⟨true,1368172⟩⟩, ⟨⟨false,146174⟩,⟨false,147714⟩⟩,
        ⟨⟨true,16135⟩,⟨true,15569⟩⟩, ⟨⟨false,1532⟩,⟨false,1990⟩⟩, ⟨⟨true,446⟩,⟨true,6⟩⟩], [
        ⟨⟨false,13906637225252⟩,⟨false,13920277707597⟩⟩,
        ⟨⟨true,1231888970413⟩,⟨true,1229514969760⟩⟩,
        ⟨⟨false,117810925363⟩,⟨false,118137035944⟩⟩,
        ⟨⟨true,11753600939⟩,⟨true,11711551069⟩⟩, ⟨⟨false,1192766931⟩,⟨false,1198025336⟩⟩,
        ⟨⟨true,124238383⟩,⟨true,123591930⟩⟩, ⟨⟨false,12974836⟩,⟨false,13053720⟩⟩,
        ⟨⟨true,1385938⟩,⟨true,1376090⟩⟩, ⟨⟨false,147036⟩,⟨false,148579⟩⟩,
        ⟨⟨true,16227⟩,⟨true,15665⟩⟩, ⟨⟨false,1543⟩,⟨false,2001⟩⟩, ⟨⟨true,447⟩,⟨true,6⟩⟩,
        ⟨⟨true,137⟩,⟨false,301⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13969956117457⟩,⟨false,13983616557917⟩⟩, [
        ⟨⟨false,13911093980867⟩,⟨false,13924776062455⟩⟩,
        ⟨⟨true,1224757899624⟩,⟨true,1222383003666⟩⟩,
        ⟨⟨false,117242236808⟩,⟨false,117567673042⟩⟩,
        ⟨⟨true,11691155247⟩,⟨true,11649238074⟩⟩, ⟨⟨false,1186301622⟩,⟨false,1191540326⟩⟩,
        ⟨⟨true,123548225⟩,⟨true,122904414⟩⟩, ⟨⟨false,12901328⟩,⟨false,12979909⟩⟩,
        ⟨⟨true,1377996⟩,⟨true,1368140⟩⟩, ⟨⟨false,146158⟩,⟨false,147746⟩⟩,
        ⟨⟨true,16151⟩,⟨true,15537⟩⟩, ⟨⟨false,1516⟩,⟨false,2022⟩⟩, ⟨⟨true,462⟩,⟨false,26⟩⟩], [
        ⟨⟨false,13969956117457⟩,⟨false,13983616557917⟩⟩,
        ⟨⟨true,1230609954572⟩,⟨true,1228231992965⟩⟩,
        ⟨⟨false,117837904965⟩,⟨false,118164164807⟩⟩,
        ⟨⟨true,11753009000⟩,⟨true,11710954256⟩⟩, ⟨⟨false,1192780357⟩,⟨false,1198038945⟩⟩,
        ⟨⟨true,124238092⟩,⟨true,123591588⟩⟩, ⟨⟨false,12974822⟩,⟨false,13053755⟩⟩,
        ⟨⟨true,1385954⟩,⟨true,1376058⟩⟩, ⟨⟨false,147020⟩,⟨false,148611⟩⟩,
        ⟨⟨true,16243⟩,⟨true,15633⟩⟩, ⟨⟨false,1527⟩,⟨false,2033⟩⟩, ⟨⟨true,463⟩,⟨false,26⟩⟩,
        ⟨⟨true,153⟩,⟨false,333⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14007057297181⟩,⟨false,14020735469823⟩⟩, [
        ⟨⟨false,13948171930203⟩,⟨false,13961871813243⟩⟩,
        ⟨⟨true,1223457403880⟩,⟨true,1221079751976⟩⟩,
        ⟨⟨false,117288525254⟩,⟨false,117614136957⟩⟩,
        ⟨⟨true,11689483765⟩,⟨true,11647557619⟩⟩, ⟨⟨false,1186362800⟩,⟨false,1191601972⟩⟩,
        ⟨⟨true,123545978⟩,⟨true,122902100⟩⟩, ⟨⟨false,12901388⟩,⟨false,12980018⟩⟩,
        ⟨⟨true,1378012⟩,⟨true,1368108⟩⟩, ⟨⟨false,146142⟩,⟨false,147778⟩⟩,
        ⟨⟨true,16167⟩,⟨true,15505⟩⟩, ⟨⟨false,1500⟩,⟨false,2054⟩⟩, ⟨⟨true,478⟩,⟨false,58⟩⟩], [
        ⟨⟨false,14007057297181⟩,⟨false,14020735469823⟩⟩,
        ⟨⟨true,1229308620044⟩,⟨true,1226927903531⟩⟩,
        ⟨⟨false,117884224129⟩,⟨false,118210659434⟩⟩,
        ⟨⟨true,11751336380⟩,⟨true,11709272660⟩⟩, ⟨⟨false,1192841577⟩,⟨false,1198100637⟩⟩,
        ⟨⟨true,124235843⟩,⟨true,123589273⟩⟩, ⟨⟨false,12974882⟩,⟨false,13053864⟩⟩,
        ⟨⟨true,1385970⟩,⟨true,1376026⟩⟩, ⟨⟨false,147004⟩,⟨false,148643⟩⟩,
        ⟨⟨true,16259⟩,⟨true,15601⟩⟩, ⟨⟨false,1511⟩,⟨false,2065⟩⟩, ⟨⟨true,479⟩,⟨false,58⟩⟩,
        ⟨⟨true,169⟩,⟨false,365⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14028610447219⟩,⟨false,14042302525637⟩⟩, [
        ⟨⟨false,13969697858141⟩,⟨false,13983411700923⟩⟩,
        ⟨⟨true,1222380476820⟩,⟨true,1220000865662⟩⟩,
        ⟨⟨false,117342795795⟩,⟨false,117668576306⟩⟩,
        ⟨⟨true,11686728800⟩,⟨true,11644790679⟩⟩, ⟨⟨false,1186503644⟩,⟨false,1191743636⟩⟩,
        ⟨⟨true,123538748⟩,⟨true,122894775⟩⟩, ⟨⟨false,12901742⟩,⟨false,12980421⟩⟩,
        ⟨⟨true,1378017⟩,⟨true,1368065⟩⟩, ⟨⟨false,146126⟩,⟨false,147810⟩⟩,
        ⟨⟨true,16183⟩,⟨true,15473⟩⟩, ⟨⟨false,1484⟩,⟨false,2086⟩⟩, ⟨⟨true,494⟩,⟨false,90⟩⟩], [
        ⟨⟨false,14028610447219⟩,⟨false,14042302525637⟩⟩,
        ⟨⟨true,1228230311153⟩,⟨true,1225847636283⟩⟩,
        ⟨⟨false,117938565323⟩,⟨false,118265169471⟩⟩,
        ⟨⟨true,11748577777⟩,⟨true,11706502076⟩⟩, ⟨⟨false,1192982610⟩,⟨false,1198242489⟩⟩,
        ⟨⟨true,124228605⟩,⟨true,123581937⟩⟩, ⟨⟨false,12975236⟩,⟨false,13054268⟩⟩,
        ⟨⟨true,1385975⟩,⟨true,1375982⟩⟩, ⟨⟨false,146988⟩,⟨false,148675⟩⟩,
        ⟨⟨true,16275⟩,⟨true,15569⟩⟩, ⟨⟨false,1495⟩,⟨false,2097⟩⟩, ⟨⟨true,495⟩,⟨false,90⟩⟩,
        ⟨⟨true,185⟩,⟨false,397⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14041024180366⟩,⟨false,14054726400000⟩⟩, [
        ⟨⟨false,13982085176468⟩,⟨false,13995809195917⟩⟩,
        ⟨⟨true,1221574537579⟩,⟨true,1219193505568⟩⟩,
        ⟨⟨false,117395459052⟩,⟨false,117721387231⟩⟩,
        ⟨⟨true,11683272469⟩,⟨true,11641321067⟩⟩, ⟨⟨false,1186731465⟩,⟨false,1191972592⟩⟩,
        ⟨⟨true,123523688⟩,⟨true,122879580⟩⟩, ⟨⟨false,12902722⟩,⟨false,12981454⟩⟩,
        ⟨⟨true,1377974⟩,⟨true,1367973⟩⟩, ⟨⟨false,146110⟩,⟨false,147842⟩⟩,
        ⟨⟨true,16199⟩,⟨true,15441⟩⟩, ⟨⟨false,1468⟩,⟨false,2118⟩⟩, ⟨⟨true,510⟩,⟨false,122⟩⟩], [
        ⟨⟨false,14041024180366⟩,⟨false,14054726400000⟩⟩,
        ⟨⟨true,1227422638245⟩,⟨true,1225038543107⟩⟩,
        ⟨⟨false,117991342853⟩,⟨false,118318094761⟩⟩,
        ⟨⟨true,11745113880⟩,⟨true,11703024885⟩⟩, ⟨⟨false,1193210932⟩,⟨false,1198471951⟩⟩,
        ⟨⟨true,124213512⟩,⟨true,123566709⟩⟩, ⟨⟨false,12976219⟩,⟨false,13055303⟩⟩,
        ⟨⟨true,1385932⟩,⟨true,1375890⟩⟩, ⟨⟨false,146972⟩,⟨false,148707⟩⟩,
        ⟨⟨true,16291⟩,⟨true,15537⟩⟩, ⟨⟨false,1479⟩,⟨false,2129⟩⟩, ⟨⟨true,511⟩,⟨false,122⟩⟩,
        ⟨⟨true,201⟩,⟨false,429⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14048112816390⟩,⟨false,14061822076408⟩⟩, [
        ⟨⟨false,13989150961830⟩,⟨false,14002882041448⟩⟩,
        ⟨⟨true,1221008065201⟩,⟨true,1218626007294⟩⟩,
        ⟨⟨false,117441005259⟩,⟨false,117767055176⟩⟩,
        ⟨⟨true,11679599783⟩,⟨true,11637635225⟩⟩, ⟨⟨false,1187028474⟩,⟨false,1192270954⟩⟩,
        ⟨⟨true,123499620⟩,⟨true,122855336⟩⟩, ⟨⟨false,12904659⟩,⟨false,12983449⟩⟩,
        ⟨⟨true,1377837⟩,⟨true,1367788⟩⟩, ⟨⟨false,146098⟩,⟨false,147878⟩⟩,
        ⟨⟨true,16215⟩,⟨true,15409⟩⟩, ⟨⟨false,1452⟩,⟨false,2150⟩⟩, ⟨⟨true,526⟩,⟨false,154⟩⟩], [
        ⟨⟨false,14048112816390⟩,⟨false,14061822076408⟩⟩,
        ⟨⟨true,1226854323204⟩,⟨true,1224469202191⟩⟩,
        ⟨⟨false,118037038078⟩,⟨false,118363911863⟩⟩,
        ⟨⟨true,11741429107⟩,⟨true,11699326933⟩⟩, ⟨⟨false,1193508922⟩,⟨false,1198771299⟩⟩,
        ⟨⟨true,124189367⟩,⟨true,123542386⟩⟩, ⟨⟨false,12978161⟩,⟨false,13057305⟩⟩,
        ⟨⟨true,1385795⟩,⟨true,1375705⟩⟩, ⟨⟨false,146960⟩,⟨false,148743⟩⟩,
        ⟨⟨true,16307⟩,⟨true,15505⟩⟩, ⟨⟨false,1463⟩,⟨false,2161⟩⟩, ⟨⟨true,527⟩,⟨false,154⟩⟩,
        ⟨⟨true,217⟩,⟨false,461⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14052126023448⟩,⟨false,14065839994818⟩⟩, [
        ⟨⟨false,13993145897604⟩,⟨false,14006881697391⟩⟩,
        ⟨⟨true,1220627117666⟩,⟨true,1218244333170⟩⟩,
        ⟨⟨false,117477406859⟩,⟨false,117803553302⟩⟩,
        ⟨⟨true,11676114266⟩,⟨true,11634137629⟩⟩, ⟨⟨false,1187362906⟩,⟨false,1192606839⟩⟩,
        ⟨⟨true,123467486⟩,⟨true,122822993⟩⟩, ⟨⟨false,12907735⟩,⟨false,12986590⟩⟩,
        ⟨⟨true,1377562⟩,⟨true,1367463⟩⟩, ⟨⟨false,146103⟩,⟨false,147932⟩⟩,
        ⟨⟨true,16231⟩,⟨true,15377⟩⟩, ⟨⟨false,1436⟩,⟨false,2182⟩⟩, ⟨⟨true,542⟩,⟨false,186⟩⟩], [
        ⟨⟨false,14052126023448⟩,⟨false,14065839994818⟩⟩,
        ⟨⟨true,1226471626094⟩,⟨true,1224085778017⟩⟩,
        ⟨⟨false,118073607557⟩,⟨false,118400578046⟩⟩,
        ⟨⟨true,11737927443⟩,⟨true,11695813167⟩⟩, ⟨⟨false,1193844908⟩,⟨false,1199108744⟩⟩,
        ⟨⟨true,124157081⟩,⟨true,123509892⟩⟩, ⟨⟨false,12981250⟩,⟨false,13060459⟩⟩,
        ⟨⟨true,1385519⟩,⟨true,1375378⟩⟩, ⟨⟨false,146965⟩,⟨false,148797⟩⟩,
        ⟨⟨true,16323⟩,⟨true,15473⟩⟩, ⟨⟨false,1447⟩,⟨false,2193⟩⟩, ⟨⟨true,543⟩,⟨false,186⟩⟩,
        ⟨⟨true,233⟩,⟨false,493⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14054378649347⟩,⟨false,14068095682596⟩⟩, [
        ⟨⟨false,13995384741911⟩,⟨false,14009123605655⟩⟩,
        ⟨⟨true,1220379456272⟩,⟨true,1217996168325⟩⟩,
        ⟨⟨false,117504845851⟩,⟨false,117831066665⟩⟩,
        ⟨⟨true,11673069533⟩,⟨true,11631082447⟩⟩, ⟨⟨false,1187701276⟩,⟨false,1192946647⟩⟩,
        ⟨⟨true,123429840⟩,⟨true,122785118⟩⟩, ⟨⟨false,12911911⟩,⟨false,12990838⟩⟩,
        ⟨⟨true,1377117⟩,⟨true,1366967⟩⟩, ⟨⟨false,146131⟩,⟨false,148009⟩⟩,
        ⟨⟨true,16247⟩,⟨true,15345⟩⟩, ⟨⟨false,1420⟩,⟨false,2214⟩⟩, ⟨⟨true,558⟩,⟨false,218⟩⟩], [
        ⟨⟨false,14054378649347⟩,⟨false,14068095682596⟩⟩,
        ⟨⟨true,1226222435405⟩,⟨true,1223836083056⟩⟩,
        ⟨⟨false,118101216513⟩,⟨false,118428261589⟩⟩,
        ⟨⟨true,11734863792⟩,⟨true,11692739029⟩⟩, ⟨⟨false,1194185386⟩,⟨false,1199450667⟩⟩,
        ⟨⟨true,124119202⟩,⟨true,123471783⟩⟩, ⟨⟨false,12985452⟩,⟨false,13064733⟩⟩,
        ⟨⟨true,1385071⟩,⟨true,1374879⟩⟩, ⟨⟨false,146994⟩,⟨false,148874⟩⟩,
        ⟨⟨true,16339⟩,⟨true,15441⟩⟩, ⟨⟨false,1431⟩,⟨false,2225⟩⟩, ⟨⟨true,559⟩,⟨false,218⟩⟩,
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
        (hz : (⟨⟨false,196341362103⟩,⟨false,206158430208⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,196341362103⟩,⟨false,206158430208⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z66B0
