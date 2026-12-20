import Discharge.CalEarly.P3Z2D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z2B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z2D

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

private def midA : Iv := ⟨⟨false,22342809608312⟩,⟨false,22344849914941⟩⟩
private def halfA : Iv := ⟨⟨false,4004516769666⟩,⟨false,4004580272263⟩⟩
private def midB : Iv := ⟨⟨false,30559690803197⟩,⟨false,30560742707810⟩⟩
private def halfB : Iv := ⟨⟨false,4211312520606⟩,⟨false,4212364425219⟩⟩
private def midDiff : Iv := ⟨⟨true,8216881194889⟩,⟨true,8215892792866⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4131893909579⟩,⟨true,4131841752650⟩⟩,
    ⟨⟨false,131894194247⟩,⟨false,131895127019⟩⟩, ⟨⟨false,1164509003⟩,⟨false,1164599987⟩⟩,
    ⟨⟨true,13633069⟩,⟨true,13632929⟩⟩, ⟨⟨true,1033358⟩,⟨true,1033264⟩⟩,
    ⟨⟨false,11015⟩,⟨false,11020⟩⟩, ⟨⟨false,1329⟩,⟨false,1333⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4131837547644⟩,⟨false,4131898150677⟩⟩,
    ⟨⟨false,134123850781⟩,⟨false,134159897827⟩⟩, ⟨⟨false,1498856809⟩,⟨false,1499532962⟩⟩,
    ⟨⟨true,13249839⟩,⟨true,13236689⟩⟩, ⟨⟨true,1389261⟩,⟨true,1387944⟩⟩,
    ⟨⟨false,6647⟩,⟨false,6672⟩⟩, ⟨⟨false,2211⟩,⟨false,2220⟩⟩, ⟨⟨false,20⟩,⟨false,25⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1752745163664⟩,⟨false,1753318362535⟩⟩, [
        ⟨⟨false,1741768114433⟩,⟨false,1742346476107⟩⟩,
        ⟨⟨true,195174719692⟩,⟨true,195020647919⟩⟩,
        ⟨⟨false,21865958130⟩,⟨false,21893470082⟩⟩, ⟨⟨true,2459250492⟩,⟨true,2454986903⟩⟩,
        ⟨⟨false,276004881⟩,⟨false,276619175⟩⟩, ⟨⟨true,31156354⟩,⟨true,31071655⟩⟩,
        ⟨⟨false,3502538⟩,⟨false,3513905⟩⟩, ⟨⟨true,396840⟩,⟨true,395322⟩⟩,
        ⟨⟨false,44663⟩,⟨false,44886⟩⟩, ⟨⟨true,5103⟩,⟨true,5035⟩⟩,
        ⟨⟨false,546⟩,⟨false,600⟩⟩, ⟨⟨true,90⟩,⟨true,40⟩⟩], [
        ⟨⟨false,1752745163664⟩,⟨false,1753318362535⟩⟩,
        ⟨⟨true,196407181408⟩,⟨true,196253099155⟩⟩,
        ⟨⟨false,22004519071⟩,⟨false,22032099951⟩⟩, ⟨⟨true,2474864872⟩,⟨true,2470585741⟩⟩,
        ⟨⟨false,277763269⟩,⟨false,278380220⟩⟩, ⟨⟨true,31355234⟩,⟨true,31270128⟩⟩,
        ⟨⟨false,3524971⟩,⟨false,3536391⟩⟩, ⟨⟨true,399387⟩,⟨true,397861⟩⟩,
        ⟨⟨false,44951⟩,⟨false,45177⟩⟩, ⟨⟨true,5138⟩,⟨true,5066⟩⟩,
        ⟨⟨false,552⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3035978490911⟩,⟨false,3036922655151⟩⟩, [
        ⟨⟨false,3018904725577⟩,⟨false,3019857835519⟩⟩,
        ⟨⟨true,319741903129⟩,⟨true,319485881999⟩⟩,
        ⟨⟨false,34018155880⟩,⟨false,34062171983⟩⟩, ⟨⟨true,3650159078⟩,⟨true,3643624433⟩⟩,
        ⟨⟨false,392477016⟩,⟨false,393379809⟩⟩, ⟨⟨true,42624349⟩,⟨true,42504672⟩⟩,
        ⟨⟨false,4626751⟩,⟨false,4642255⟩⟩, ⟨⟨true,508066⟩,⟨true,506042⟩⟩,
        ⟨⟨false,55567⟩,⟨false,55887⟩⟩, ⟨⟨true,6215⟩,⟨true,6091⟩⟩,
        ⟨⟨false,627⟩,⟨false,731⟩⟩, ⟨⟨true,126⟩,⟨true,27⟩⟩], [
        ⟨⟨false,3035978490911⟩,⟨false,3036922655151⟩⟩,
        ⟨⟨true,321570664763⟩,⟨true,321314673185⟩⟩,
        ⟨⟨false,34215151397⟩,⟨false,34259265617⟩⟩, ⟨⟨true,3671515699⟩,⟨true,3664959314⟩⟩,
        ⟨⟨false,394799442⟩,⟨false,395705834⟩⟩, ⟨⟨true,42878913⟩,⟨true,42758705⟩⟩,
        ⟨⟨false,4654667⟩,⟨false,4670237⟩⟩, ⟨⟨true,511155⟩,⟨true,509120⟩⟩,
        ⟨⟨false,55909⟩,⟨false,56231⟩⟩, ⟨⟨true,6253⟩,⟨true,6129⟩⟩,
        ⟨⟨false,633⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3967717682792⟩,⟨false,3968895890960⟩⟩, [
        ⟨⟨false,3947437632050⟩,⟨false,3948627382597⟩⟩,
        ⟨⟨true,396762812740⟩,⟨true,396439639562⟩⟩,
        ⟨⟨false,40412160148⟩,⟨false,40465821906⟩⟩, ⟨⟨true,4183923802⟩,⟨true,4176237205⟩⟩,
        ⟨⟨false,436953218⟩,⟨false,437982153⟩⟩, ⟨⟨true,46360563⟩,⟨true,46227725⟩⟩,
        ⟨⟨false,4939133⟩,⟨false,4955992⟩⟩, ⟨⟨true,534486⟩,⟨true,532300⟩⟩,
        ⟨⟨false,57761⟩,⟨false,58137⟩⟩, ⟨⟨true,6426⟩,⟨true,6253⟩⟩,
        ⟨⟨false,618⟩,⟨false,771⟩⟩, ⟨⟨true,158⟩,⟨true,11⟩⟩], [
        ⟨⟨false,3967717682792⟩,⟨false,3968895890960⟩⟩,
        ⟨⟨true,398858614853⟩,⟨true,398535512278⟩⟩,
        ⟨⟨false,40631458655⟩,⟨false,40685230141⟩⟩, ⟨⟨true,4207149664⟩,⟨true,4199439066⟩⟩,
        ⟨⟨false,439432299⟩,⟨false,440465131⟩⟩, ⟨⟨true,46628337⟩,⟨true,46494931⟩⟩,
        ⟨⟨false,4968159⟩,⟨false,4985086⟩⟩, ⟨⟨true,537668⟩,⟨true,535472⟩⟩,
        ⟨⟨false,58108⟩,⟨false,58489⟩⟩, ⟨⟨true,6465⟩,⟨true,6291⟩⟩,
        ⟨⟨false,624⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4638659679775⟩,⟨false,4639981027282⟩⟩, [
        ⟨⟨false,4616811641678⟩,⟨false,4618146199841⟩⟩,
        ⟨⟨true,442477068048⟩,⟨true,442109735574⟩⟩,
        ⟨⟨false,43540022129⟩,⟨false,43599137293⟩⟩, ⟨⟨true,4399494366⟩,⟨true,4391260236⟩⟩,
        ⟨⟨false,451788868⟩,⟨false,452867908⟩⟩, ⟨⟨true,47392165⟩,⟨true,47254944⟩⟩,
        ⟨⟨false,5010489⟩,⟨false,5027745⟩⟩, ⟨⟨true,539515⟩,⟨true,537255⟩⟩,
        ⟨⟨false,58084⟩,⟨false,58512⟩⟩, ⟨⟨true,6475⟩,⟨true,6253⟩⟩,
        ⟨⟨false,602⟩,⟨false,803⟩⟩, ⟨⟨true,190⟩,⟨false,5⟩⟩], [
        ⟨⟨false,4638659679775⟩,⟨false,4639981027282⟩⟩,
        ⟨⟨true,444680633445⟩,⟨true,444313399234⟩⟩,
        ⟨⟨false,43766757791⟩,⟨false,43825986962⟩⟩, ⟨⟨true,4423235926⟩,⟨true,4414977057⟩⟩,
        ⟨⟨false,454303725⟩,⟨false,455386752⟩⟩, ⟨⟨true,47662441⟩,⟨true,47524644⟩⟩,
        ⟨⟨false,5039691⟩,⟨false,5057013⟩⟩, ⟨⟨true,542706⟩,⟨true,540438⟩⟩,
        ⟨⟨false,58431⟩,⟨false,58864⟩⟩, ⟨⟨true,6514⟩,⟨true,6291⟩⟩,
        ⟨⟨false,608⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5117816274220⟩,⟨false,5119221731843⟩⟩, [
        ⟨⟨false,5095277188912⟩,⟨false,5096696847008⟩⟩,
        ⟨⟨true,468109258032⟩,⟨true,467712863576⟩⟩,
        ⟨⟨false,44918637047⟩,⟨false,44980691859⟩⟩, ⟨⟨true,4474414597⟩,⟨true,4465943713⟩⟩,
        ⟨⟨false,455858401⟩,⟨false,456954758⟩⟩, ⟨⟨true,47616377⟩,⟨true,47477928⟩⟩,
        ⟨⟨false,5022755⟩,⟨false,5040128⟩⟩, ⟨⟨true,540225⟩,⟨true,537911⟩⟩,
        ⟨⟨false,58098⟩,⟨false,58574⟩⟩, ⟨⟨true,6507⟩,⟨true,6237⟩⟩,
        ⟨⟨false,586⟩,⟨false,835⟩⟩, ⟨⟨true,222⟩,⟨false,21⟩⟩], [
        ⟨⟨false,5117816274220⟩,⟨false,5119221731843⟩⟩,
        ⟨⟨true,470350245104⟩,⟨true,469953963273⟩⟩,
        ⟨⟨false,45147412622⟩,⟨false,45209582881⟩⟩, ⟨⟨true,4498268143⟩,⟨true,4489772315⟩⟩,
        ⟨⟨false,458379417⟩,⟨false,459479779⟩⟩, ⟨⟨true,47886994⟩,⟨true,47747970⟩⟩,
        ⟨⟨false,5051978⟩,⟨false,5069414⟩⟩, ⟨⟨true,543416⟩,⟨true,541097⟩⟩,
        ⟨⟨false,58445⟩,⟨false,58926⟩⟩, ⟨⟨true,6546⟩,⟨true,6275⟩⟩,
        ⟨⟨false,592⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5457185017901⟩,⟨false,5458637234236⟩⟩, [
        ⟨⟨false,5434387858756⟩,⟨false,5435854801071⟩⟩,
        ⟨⟨true,481260742220⟩,⟨true,480845144169⟩⟩,
        ⟨⟨false,45433320009⟩,⟨false,45496843310⟩⟩, ⟨⟨true,4494905292⟩,⟨true,4486346404⟩⟩,
        ⟨⟨false,456675877⟩,⟨false,457777043⟩⟩, ⟨⟨true,47649722⟩,⟨true,47510996⟩⟩,
        ⟨⟨false,5024085⟩,⟨false,5041513⟩⟩, ⟨⟨true,540304⟩,⟨true,537942⟩⟩,
        ⟨⟨false,58082⟩,⟨false,58606⟩⟩, ⟨⟨true,6539⟩,⟨true,6221⟩⟩,
        ⟨⟨false,570⟩,⟨false,867⟩⟩, ⟨⟨true,254⟩,⟨false,37⟩⟩], [
        ⟨⟨false,5457185017901⟩,⟨false,5458637234236⟩⟩,
        ⟨⟨true,483511953994⟩,⟨true,483096474128⟩⟩,
        ⟨⟨false,45662505492⟩,⟨false,45726144644⟩⟩, ⟨⟨true,4518775470⟩,⟨true,4510191596⟩⟩,
        ⟨⟨false,459197571⟩,⟨false,460302742⟩⟩, ⟨⟨true,47920368⟩,⟨true,47781063⟩⟩,
        ⟨⟨false,5053309⟩,⟨false,5070799⟩⟩, ⟨⟨true,543495⟩,⟨true,541128⟩⟩,
        ⟨⟨false,58429⟩,⟨false,58958⟩⟩, ⟨⟨true,6578⟩,⟨true,6259⟩⟩,
        ⟨⟨false,576⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5695564070667⟩,⟨false,5697040141990⟩⟩, [
        ⟨⟨false,5672696548573⟩,⟨false,5674187574563⟩⟩,
        ⟨⟨true,486962603516⟩,⟨true,486534221464⟩⟩,
        ⟨⟨false,45573477372⟩,⟨false,45637634090⟩⟩, ⟨⟨true,4498480814⟩,⟨true,4489897340⟩⟩,
        ⟨⟨false,456768030⟩,⟨false,457870101⟩⟩, ⟨⟨true,47652215⟩,⟨true,47513416⟩⟩,
        ⟨⟨false,5024127⟩,⟨false,5041603⟩⟩, ⟨⟨true,540336⟩,⟨true,537926⟩⟩,
        ⟨⟨false,58066⟩,⟨false,58638⟩⟩, ⟨⟨true,6571⟩,⟨true,6205⟩⟩,
        ⟨⟨false,554⟩,⟨false,899⟩⟩, ⟨⟨true,286⟩,⟨false,53⟩⟩], [
        ⟨⟨false,5695564070667⟩,⟨false,5697040141990⟩⟩,
        ⟨⟨true,489215596581⟩,⟨true,488787333962⟩⟩,
        ⟨⟨false,45802709122⟩,⟨false,45866981779⟩⟩, ⟨⟨true,4522352221⟩,⟨true,4513743757⟩⟩,
        ⟨⟨false,459289757⟩,⟨false,460395833⟩⟩, ⟨⟨true,47922861⟩,⟨true,47783484⟩⟩,
        ⟨⟨false,5053351⟩,⟨false,5070890⟩⟩, ⟨⟨true,543527⟩,⟨true,541112⟩⟩,
        ⟨⟨false,58413⟩,⟨false,58990⟩⟩, ⟨⟨true,6610⟩,⟨true,6243⟩⟩,
        ⟨⟨false,560⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5861624522720⟩,⟨false,5863110957604⟩⟩, [
        ⟨⟨false,5838748747769⟩,⟨false,5840250191033⟩⟩,
        ⟨⟨true,488457807020⟩,⟨true,488020824818⟩⟩,
        ⟨⟨false,45589839289⟩,⟨false,45654174915⟩⟩, ⟨⟨true,4498683513⟩,⟨true,4490096753⟩⟩,
        ⟨⟨false,456770588⟩,⟨false,457872753⟩⟩, ⟨⟨true,47652278⟩,⟨true,47513429⟩⟩,
        ⟨⟨false,5024111⟩,⟨false,5041635⟩⟩, ⟨⟨true,540368⟩,⟨true,537910⟩⟩,
        ⟨⟨false,58050⟩,⟨false,58670⟩⟩, ⟨⟨true,6603⟩,⟨true,6189⟩⟩,
        ⟨⟨false,538⟩,⟨false,931⟩⟩, ⟨⟨true,318⟩,⟨false,69⟩⟩], [
        ⟨⟨false,5861624522720⟩,⟨false,5863110957604⟩⟩,
        ⟨⟨true,490710900623⟩,⟨true,490274037838⟩⟩,
        ⟨⟨false,45819072337⟩,⟨false,45883523909⟩⟩, ⟨⟨true,4522554939⟩,⟨true,4513943187⟩⟩,
        ⟨⟨false,459292316⟩,⟨false,460398485⟩⟩, ⟨⟨true,47922924⟩,⟨true,47783497⟩⟩,
        ⟨⟨false,5053335⟩,⟨false,5070922⟩⟩, ⟨⟨true,543559⟩,⟨true,541096⟩⟩,
        ⟨⟨false,58397⟩,⟨false,59022⟩⟩, ⟨⟨true,6642⟩,⟨true,6227⟩⟩,
        ⟨⟨false,544⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,5976349539457⟩,⟨false,5977843092125⟩⟩, [
        ⟨⟨false,5953470611632⟩,⟨false,5954979200274⟩⟩,
        ⟨⟨true,487771416130⟩,⟨true,487328561965⟩⟩,
        ⟨⟨false,45596077502⟩,⟨false,45660492694⟩⟩, ⟨⟨true,4498619514⟩,⟨true,4490031539⟩⟩,
        ⟨⟨false,456771275⟩,⟨false,457873498⟩⟩, ⟨⟨true,47652291⟩,⟨true,47513394⟩⟩,
        ⟨⟨false,5024095⟩,⟨false,5041667⟩⟩, ⟨⟨true,540385⟩,⟨true,537879⟩⟩,
        ⟨⟨false,58034⟩,⟨false,58702⟩⟩, ⟨⟨true,6620⟩,⟨true,6158⟩⟩,
        ⟨⟨false,522⟩,⟨false,963⟩⟩, ⟨⟨true,335⟩,⟨false,100⟩⟩], [
        ⟨⟨false,5976349539457⟩,⟨false,5977843092125⟩⟩,
        ⟨⟨true,490024477292⟩,⟨true,489581742821⟩⟩,
        ⟨⟨false,45825310906⟩,⟨false,45889842047⟩⟩, ⟨⟨true,4522490934⟩,⟨true,4513877968⟩⟩,
        ⟨⟨false,459293003⟩,⟨false,460399230⟩⟩, ⟨⟨true,47922937⟩,⟨true,47783462⟩⟩,
        ⟨⟨false,5053319⟩,⟨false,5070954⟩⟩, ⟨⟨true,543576⟩,⟨true,541065⟩⟩,
        ⟨⟨false,58381⟩,⟨false,59054⟩⟩, ⟨⟨true,6659⟩,⟨true,6196⟩⟩,
        ⟨⟨false,528⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6054953193673⟩,⟨false,6056454922035⟩⟩, [
        ⟨⟨false,6032056056415⟩,⟨false,6033572898473⟩⟩,
        ⟨⟨true,486118256495⟩,⟨true,485671327542⟩⟩,
        ⟨⟨false,45632332422⟩,⟨false,45696910309⟩⟩, ⟨⟨true,4497794052⟩,⟨true,4489200382⟩⟩,
        ⟨⟨false,456790686⟩,⟨false,457893115⟩⟩, ⟨⟨true,47651846⟩,⟨true,47512895⟩⟩,
        ⟨⟨false,5024085⟩,⟨false,5041705⟩⟩, ⟨⟨true,540401⟩,⟨true,537847⟩⟩,
        ⟨⟨false,58018⟩,⟨false,58734⟩⟩, ⟨⟨true,6636⟩,⟨true,6126⟩⟩,
        ⟨⟨false,506⟩,⟨false,995⟩⟩, ⟨⟨true,351⟩,⟨false,132⟩⟩], [
        ⟨⟨false,6054953193673⟩,⟨false,6056454922035⟩⟩,
        ⟨⟨true,488370902921⟩,⟨true,487924094709⟩⟩,
        ⟨⟨false,45861575584⟩,⟨false,45926269422⟩⟩, ⟨⟨true,4521665239⟩,⟨true,4513046572⟩⟩,
        ⟨⟨false,459312420⟩,⟨false,460418854⟩⟩, ⟨⟨true,47922491⟩,⟨true,47782963⟩⟩,
        ⟨⟨false,5053309⟩,⟨false,5070992⟩⟩, ⟨⟨true,543592⟩,⟨true,541033⟩⟩,
        ⟨⟨false,58365⟩,⟨false,59086⟩⟩, ⟨⟨true,6675⟩,⟨true,6164⟩⟩,
        ⟨⟨false,512⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6108364003242⟩,⟨false,6109873545176⟩⟩, [
        ⟨⟨false,6085431367287⟩,⟨false,6086956113660⟩⟩,
        ⟨⟨true,484188454207⟩,⟨true,483738659691⟩⟩,
        ⟨⟨false,45703116195⟩,⟨false,45767890088⟩⟩, ⟨⟨true,4495161199⟩,⟨true,4486556829⟩⟩,
        ⟨⟨false,456889909⟩,⟨false,457992929⟩⟩, ⟨⟨true,47648081⟩,⟨true,47509057⟩⟩,
        ⟨⟨false,5024206⟩,⟨false,5041876⟩⟩, ⟨⟨true,540417⟩,⟨true,537815⟩⟩,
        ⟨⟨false,58002⟩,⟨false,58766⟩⟩, ⟨⟨true,6652⟩,⟨true,6094⟩⟩,
        ⟨⟨false,490⟩,⟨false,1027⟩⟩, ⟨⟨true,367⟩,⟨false,164⟩⟩], [
        ⟨⟨false,6108364003242⟩,⟨false,6109873545176⟩⟩,
        ⟨⟨true,486439780223⟩,⟨true,485990108118⟩⟩,
        ⟨⟨false,45932409139⟩,⟨false,45997298973⟩⟩, ⟨⟨true,4519030487⟩,⟨true,4510401115⟩⟩,
        ⟨⟨false,459411716⟩,⟨false,460518742⟩⟩, ⟨⟨true,47918725⟩,⟨true,47779122⟩⟩,
        ⟨⟨false,5053431⟩,⟨false,5071163⟩⟩, ⟨⟨true,543608⟩,⟨true,541001⟩⟩,
        ⟨⟨false,58349⟩,⟨false,59118⟩⟩, ⟨⟨true,6691⟩,⟨true,6132⟩⟩,
        ⟨⟨false,496⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6144356949818⟩,⟨false,6145873290224⟩⟩, [
        ⟨⟨false,6121376478046⟩,⟨false,6122908106976⟩⟩,
        ⟨⟨true,482343066498⟩,⟨true,481891233611⟩⟩,
        ⟨⟨false,45798540704⟩,⟨false,45863510068⟩⟩, ⟨⟨true,4490191326⟩,⟨true,4481572357⟩⟩,
        ⟨⟨false,457150548⟩,⟨false,458254609⟩⟩, ⟨⟨true,47634339⟩,⟨true,47495203⟩⟩,
        ⟨⟨false,5024914⟩,⟨false,5042635⟩⟩, ⟨⟨true,540402⟩,⟨true,537752⟩⟩,
        ⟨⟨false,57986⟩,⟨false,58798⟩⟩, ⟨⟨true,6668⟩,⟨true,6062⟩⟩,
        ⟨⟨false,474⟩,⟨false,1059⟩⟩, ⟨⟨true,383⟩,⟨false,196⟩⟩], [
        ⟨⟨false,6144356949818⟩,⟨false,6145873290224⟩⟩,
        ⟨⟨true,484591901241⟩,⟨true,484140192691⟩⟩,
        ⟨⟨false,46027964315⟩,⟨false,46093049626⟩⟩, ⟨⟨true,4514053713⟩,⟨true,4505409738⟩⟩,
        ⟨⟨false,459672722⟩,⟨false,460780790⟩⟩, ⟨⟨true,47904962⟩,⟨true,47765249⟩⟩,
        ⟨⟨false,5054140⟩,⟨false,5071923⟩⟩, ⟨⟨true,543593⟩,⟨true,540938⟩⟩,
        ⟨⟨false,58333⟩,⟨false,59150⟩⟩, ⟨⟨true,6707⟩,⟨true,6100⟩⟩,
        ⟨⟨false,480⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6168412065997⟩,⟨false,6169933982037⟩⟩, [
        ⟨⟨false,6145378016507⟩,⟨false,6146915290090⟩⟩,
        ⟨⟨true,480744878821⟩,⟨true,480291583472⟩⟩,
        ⟨⟨false,45905417145⟩,⟨false,45970563844⟩⟩, ⟨⟨true,4483013115⟩,⟨true,4474377134⟩⟩,
        ⟨⟨false,457634716⟩,⟨false,458740295⟩⟩, ⟨⟨true,47601565⟩,⟨true,47462261⟩⟩,
        ⟨⟨false,5027120⟩,⟨false,5044901⟩⟩, ⟨⟨true,540274⟩,⟨true,537575⟩⟩,
        ⟨⟨false,57972⟩,⟨false,58832⟩⟩, ⟨⟨true,6684⟩,⟨true,6030⟩⟩,
        ⟨⟨false,458⟩,⟨false,1091⟩⟩, ⟨⟨true,399⟩,⟨false,228⟩⟩], [
        ⟨⟨false,6168412065997⟩,⟨false,6169933982037⟩⟩,
        ⟨⟨true,482990115186⟩,⟨true,482536946000⟩⟩,
        ⟨⟨false,46135083477⟩,⟨false,46200346166⟩⟩, ⟨⟨true,4506859062⟩,⟨true,4498198058⟩⟩,
        ⟨⟨false,460158008⟩,⟨false,461267595⟩⟩, ⟨⟨true,47872113⟩,⟨true,47732227⟩⟩,
        ⟨⟨false,5056351⟩,⟨false,5074194⟩⟩, ⟨⟨true,543465⟩,⟨true,540760⟩⟩,
        ⟨⟨false,58319⟩,⟨false,59184⟩⟩, ⟨⟨true,6723⟩,⟨true,6068⟩⟩,
        ⟨⟨false,464⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6184356141072⟩,⟨false,6185882441730⟩⟩, [
        ⟨⟨false,6161268493469⟩,⟨false,6162810203734⟩⟩,
        ⟨⟨true,479443483368⟩,⟨true,478989124373⟩⟩,
        ⟨⟨false,46012302927⟩,⟨false,46077601888⟩⟩, ⟨⟨true,4474208995⟩,⟨true,4465555252⟩⟩,
        ⟨⟨false,458361986⟩,⟨false,459469471⟩⟩, ⟨⟨true,47541339⟩,⟨true,47401798⟩⟩,
        ⟨⟨false,5032101⟩,⟨false,5049949⟩⟩, ⟨⟨true,539881⟩,⟨true,537134⟩⟩,
        ⟨⟨false,57983⟩,⟨false,58892⟩⟩, ⟨⟨true,6700⟩,⟨true,5998⟩⟩,
        ⟨⟨false,442⟩,⟨false,1123⟩⟩, ⟨⟨true,415⟩,⟨false,260⟩⟩], [
        ⟨⟨false,6184356141072⟩,⟨false,6185882441730⟩⟩,
        ⟨⟨true,481684304841⟩,⟨true,481230073691⟩⟩,
        ⟨⟨false,46242333959⟩,⟨false,46307748991⟩⟩, ⟨⟨true,4498024728⟩,⟨true,4489345940⟩⟩,
        ⟨⟨false,460887790⟩,⟨false,461999286⟩⟩, ⟨⟨true,47811677⟩,⟨true,47671554⟩⟩,
        ⟨⟨false,5061351⟩,⟨false,5079259⟩⟩, ⟨⟨true,543072⟩,⟨true,540316⟩⟩,
        ⟨⟨false,58331⟩,⟨false,59244⟩⟩, ⟨⟨true,6739⟩,⟨true,6036⟩⟩,
        ⟨⟨false,448⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6194836906883⟩,⟨false,6196366545923⟩⟩, [
        ⟨⟨false,6171699642579⟩,⟨false,6173244727878⟩⟩,
        ⟨⟨true,478428838516⟩,⟨true,477973691591⟩⟩,
        ⟨⟨false,46111199666⟩,⟨false,46176624683⟩⟩, ⟨⟨true,4464549732⟩,⟨true,4455878767⟩⟩,
        ⟨⟨false,459307355⟩,⟨false,460417003⟩⟩, ⟨⟨true,47448644⟩,⟨true,47308803⟩⟩,
        ⟨⟨false,5041187⟩,⟨false,5059114⟩⟩, ⟨⟨true,539008⟩,⟨true,536210⟩⟩,
        ⟨⟨false,58048⟩,⟨false,59005⟩⟩, ⟨⟨true,6716⟩,⟨true,5966⟩⟩,
        ⟨⟨false,426⟩,⟨false,1155⟩⟩, ⟨⟨true,431⟩,⟨false,292⟩⟩], [
        ⟨⟨false,6194836906883⟩,⟨false,6196366545923⟩⟩,
        ⟨⟨true,480664813812⟩,⟨true,480209795967⟩⟩,
        ⟨⟨false,46341704996⟩,⟨false,46407246224⟩⟩, ⟨⟨true,4488318949⟩,⟨true,4479622904⟩⟩,
        ⟨⟨false,461837729⟩,⟨false,462951397⟩⟩, ⟨⟨true,47718533⟩,⟨true,47578108⟩⟩,
        ⟨⟨false,5070483⟩,⟨false,5088469⟩⟩, ⟨⟨true,542196⟩,⟨true,539388⟩⟩,
        ⟨⟨false,58396⟩,⟨false,59357⟩⟩, ⟨⟨true,6755⟩,⟨true,6004⟩⟩,
        ⟨⟨false,432⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6201669546524⟩,⟨false,6203201661450⟩⟩, [
        ⟨⟨false,6178488919605⟩,⟨false,6180036504903⟩⟩,
        ⟨⟨true,477663651925⟩,⟨true,477207923759⟩⟩,
        ⟨⟨false,46197572731⟩,⟨false,46263099299⟩⟩, ⟨⟨true,4454785091⟩,⟨true,4446098292⟩⟩,
        ⟨⟨false,460412966⟩,⟨false,461524928⟩⟩, ⟨⟨true,47323283⟩,⟨true,47183089⟩⟩,
        ⟨⟨false,5055404⟩,⟨false,5073420⟩⟩, ⟨⟨true,537411⟩,⟨true,534562⟩⟩,
        ⟨⟨false,58210⟩,⟨false,59215⟩⟩, ⟨⟨true,6719⟩,⟨true,5921⟩⟩,
        ⟨⟨false,410⟩,⟨false,1187⟩⟩, ⟨⟨true,447⟩,⟨false,324⟩⟩], [
        ⟨⟨false,6201669546524⟩,⟨false,6203201661450⟩⟩,
        ⟨⟨true,479894724872⟩,⟨true,479439126476⟩⟩,
        ⟨⟨false,46428633142⟩,⟨false,46494276099⟩⟩, ⟨⟨true,4478491357⟩,⟨true,4469779433⟩⟩,
        ⟨⟨false,462950491⟩,⟨false,464066476⟩⟩, ⟨⟨true,47592357⟩,⟨true,47451579⟩⟩,
        ⟨⟨false,5084794⟩,⟨false,5102866⟩⟩, ⟨⟨true,540590⟩,⟨true,537727⟩⟩,
        ⟨⟨false,58558⟩,⟨false,59567⟩⟩, ⟨⟨true,6758⟩,⟨true,5959⟩⟩,
        ⟨⟨false,416⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5801043299607⟩,⟨false,5808058257479⟩⟩, [
        ⟨⟨false,5763448270140⟩,⟨false,5770471370931⟩⟩,
        ⟨⟨true,657606443340⟩,⟨true,656280731023⟩⟩,
        ⟨⟨false,74830746505⟩,⟨false,75042670327⟩⟩, ⟨⟨true,8574960355⟩,⟨true,8543735552⟩⟩,
        ⟨⟨false,976756015⟩,⟨false,981139847⟩⟩, ⟨⟨true,112408006⟩,⟨true,111811740⟩⟩,
        ⟨⟨false,12815722⟩,⟨false,12895058⟩⟩, ⟨⟨true,1481169⟩,⟨true,1470753⟩⟩,
        ⟨⟨false,168982⟩,⟨false,170357⟩⟩, ⟨⟨true,19633⟩,⟨true,19422⟩⟩,
        ⟨⟨false,2212⟩,⟨false,2286⟩⟩, ⟨⟨true,289⟩,⟨true,231⟩⟩], [
        ⟨⟨false,5801043299607⟩,⟨false,5808058257479⟩⟩,
        ⟨⟨true,661901452661⟩,⟨true,660573146235⟩⟩,
        ⟨⟨false,75321477655⟩,⟨false,75534106044⟩⟩, ⟨⟨true,8631264032⟩,⟨true,8599911265⟩⟩,
        ⟨⟨false,983194868⟩,⟨false,987598851⟩⟩, ⟨⟨true,113149904⟩,⟨true,112550688⟩⟩,
        ⟨⟨false,12900632⟩,⟨false,12980381⟩⟩, ⟨⟨true,1490992⟩,⟨true,1480523⟩⟩,
        ⟨⟨false,170105⟩,⟨false,171492⟩⟩, ⟨⟨true,19764⟩,⟨true,19554⟩⟩,
        ⟨⟨false,2229⟩,⟨false,2303⟩⟩, ⟨⟨true,290⟩,⟨true,232⟩⟩, ⟨⟨false,3⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9434968810182⟩,⟨false,9445838494625⟩⟩, [
        ⟨⟨false,9379461248744⟩,⟨false,9390347742033⟩⟩,
        ⟨⟨true,1017160342184⟩,⟨true,1015136640197⟩⟩,
        ⟨⟨false,110507618145⟩,⟨false,110820697085⟩⟩,
        ⟨⟨true,12141452469⟩,⟨true,12096940784⟩⟩, ⟨⟨false,1331250545⟩,⟨false,1337285449⟩⟩,
        ⟨⟨true,148033679⟩,⟨true,147239349⟩⟩, ⟨⟨false,16362237⟩,⟨false,16464790⟩⟩,
        ⟨⟨true,1839471⟩,⟨true,1826349⟩⟩, ⟨⟨false,204681⟩,⟨false,206394⟩⟩,
        ⟨⟨true,23283⟩,⟨true,22991⟩⟩, ⟨⟨false,2548⟩,⟨false,2678⟩⟩, ⟨⟨true,353⟩,⟨true,240⟩⟩], [
        ⟨⟨false,9434968810182⟩,⟨false,9445838494625⟩⟩,
        ⟨⟨true,1023240094996⟩,⟨true,1021213051750⟩⟩,
        ⟨⟨false,111176335651⟩,⟨false,111490356760⟩⟩,
        ⟨⟨true,12215584250⟩,⟨true,12170904325⟩⟩, ⟨⟨false,1339470088⟩,⟨false,1345530858⟩⟩,
        ⟨⟨true,148954872⟩,⟨true,148156853⟩⟩, ⟨⟨false,16465080⟩,⟨false,16568138⟩⟩,
        ⟨⟨true,1851107⟩,⟨true,1837924⟩⟩, ⟨⟨false,205986⟩,⟨false,207710⟩⟩,
        ⟨⟨true,23432⟩,⟨true,23142⟩⟩, ⟨⟨false,2566⟩,⟨false,2695⟩⟩, ⟨⟨true,354⟩,⟨true,241⟩⟩,
        ⟨⟨true,13⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11690588829682⟩,⟨false,11703516409403⟩⟩, [
        ⟨⟨false,11627003156584⟩,⟨false,11639953968525⟩⟩,
        ⟨⟨true,1207492743009⟩,⟨true,1205108328094⟩⟩,
        ⟨⟨false,126604896573⟩,⟨false,126964614832⟩⟩,
        ⟨⟨true,13514159669⟩,⟨true,13464295548⟩⟩, ⟨⟨false,1447677906⟩,⟨false,1454289185⟩⟩,
        ⟨⟨true,158030284⟩,⟨true,157176248⟩⟩, ⟨⟨false,17212276⟩,⟨false,17320875⟩⟩,
        ⟨⟨true,1912965⟩,⟨true,1899213⟩⟩, ⟨⟨false,210921⟩,⟨false,212736⟩⟩,
        ⟨⟨true,23855⟩,⟨true,23504⟩⟩, ⟨⟨false,2569⟩,⟨false,2752⟩⟩, ⟨⟨true,385⟩,⟨true,224⟩⟩], [
        ⟨⟨false,11690588829682⟩,⟨false,11703516409403⟩⟩,
        ⟨⟨true,1214258833496⟩,⟨true,1211870925461⟩⟩,
        ⟨⟨false,127332041783⟩,⟨false,127692775588⟩⟩,
        ⟨⟨true,13593289722⟩,⟨true,13543245850⟩⟩, ⟨⟨false,1456324040⟩,⟨false,1462962635⟩⟩,
        ⟨⟨true,158988215⟩,⟨true,158130327⟩⟩, ⟨⟨false,17318260⟩,⟨false,17427384⟩⟩,
        ⟨⟨true,1924872⟩,⟨true,1911058⟩⟩, ⟨⟨false,212251⟩,⟨false,214075⟩⟩,
        ⟨⟨true,24005⟩,⟨true,23658⟩⟩, ⟨⟨false,2587⟩,⟨false,2769⟩⟩, ⟨⟨true,386⟩,⟨true,225⟩⟩,
        ⟨⟨true,29⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,13077906330686⟩,⟨false,13091893819183⟩⟩, [
        ⟨⟨false,13010933269724⟩,⟨false,13024948000808⟩⟩,
        ⟨⟨true,1304163725647⟩,⟨true,1301595755321⟩⟩,
        ⟨⟨false,133356944673⟩,⟨false,133737336407⟩⟩,
        ⟨⟨true,13990387222⟩,⟨true,13938508902⟩⟩, ⟨⟨false,1481100857⟩,⟨false,1487894646⟩⟩,
        ⟨⟨true,160409895⟩,⟨true,159539995⟩⟩, ⟨⟨false,17379984⟩,⟨false,17489954⟩⟩,
        ⟨⟨true,1925032⟩,⟨true,1911134⟩⟩, ⟨⟨false,211749⟩,⟨false,213622⟩⟩,
        ⟨⟨true,23942⟩,⟨true,23540⟩⟩, ⟨⟨false,2553⟩,⟨false,2784⟩⟩, ⟨⟨true,417⟩,⟨true,208⟩⟩], [
        ⟨⟨false,13077906330686⟩,⟨false,13091893819183⟩⟩,
        ⟨⟨true,1311167723014⟩,⟨true,1308596258798⟩⟩,
        ⟨⟨false,134100857812⟩,⟨false,134482285475⟩⟩,
        ⟨⟨true,14070706068⟩,⟨true,14018645083⟩⟩, ⟨⟨false,1489831140⟩,⟨false,1496652554⟩⟩,
        ⟨⟨true,161373849⟩,⟨true,160500061⟩⟩, ⟨⟨false,17486397⟩,⟨false,17596893⟩⟩,
        ⟨⟨true,1936972⟩,⟨true,1923011⟩⟩, ⟨⟨false,213081⟩,⟨false,214961⟩⟩,
        ⟨⟨true,24092⟩,⟨true,23696⟩⟩, ⟨⟨false,2571⟩,⟨false,2801⟩⟩, ⟨⟨true,418⟩,⟨true,209⟩⟩,
        ⟨⟨true,45⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13923391108331⟩,⟨false,13937899189913⟩⟩, [
        ⟨⟨false,13855137205053⟩,⟨false,13869674705943⟩⟩,
        ⟨⟨true,1350542053518⟩,⟨true,1347881933447⟩⟩,
        ⟨⟨false,135910128480⟩,⟨false,136299205065⟩⟩,
        ⟨⟨true,14132737581⟩,⟨true,14080171903⟩⟩, ⟨⟨false,1489005400⟩,⟨false,1495849354⟩⟩,
        ⟨⟨true,160856846⟩,⟨true,159983421⟩⟩, ⟨⟨false,17404972⟩,⟨false,17515210⟩⟩,
        ⟨⟨true,1926487⟩,⟨true,1912527⟩⟩, ⟨⟨false,211805⟩,⟨false,213731⟩⟩,
        ⟨⟨true,23974⟩,⟨true,23524⟩⟩, ⟨⟨false,2537⟩,⟨false,2816⟩⟩, ⟨⟨true,449⟩,⟨true,192⟩⟩], [
        ⟨⟨false,13923391108331⟩,⟨false,13937899189913⟩⟩,
        ⟨⟨true,1357617101160⟩,⟨true,1354953504360⟩⟩,
        ⟨⟨false,136658007074⟩,⟨false,137048124556⟩⟩,
        ⟨⟨true,14213279508⟩,⟨true,14160530545⟩⟩, ⟨⟨false,1497748227⟩,⟨false,1504619861⟩⟩,
        ⟨⟨true,161821514⟩,⟨true,160944199⟩⟩, ⟨⟨false,17511426⟩,⟨false,17622190⟩⟩,
        ⟨⟨true,1938430⟩,⟨true,1924407⟩⟩, ⟨⟨false,213137⟩,⟨false,215070⟩⟩,
        ⟨⟨true,24124⟩,⟨true,23680⟩⟩, ⟨⟨false,2555⟩,⟨false,2833⟩⟩, ⟨⟨true,450⟩,⟨true,193⟩⟩,
        ⟨⟨true,61⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14433961613611⟩,⟨false,14448708409806⟩⟩, [
        ⟨⟨false,14365296419741⟩,⟨false,14380073652908⟩⟩,
        ⟨⟨true,1370917596769⟩,⟨true,1368211531521⟩⟩,
        ⟨⟨false,136729661229⟩,⟨false,137122109864⟩⟩,
        ⟨⟨true,14166339609⟩,⟨true,14113572343⟩⟩, ⟨⟨false,1490380635⟩,⟨false,1497235651⟩⟩,
        ⟨⟨true,160914603⟩,⟨true,160040572⟩⟩, ⟨⟨false,17407348⟩,⟨false,17517658⟩⟩,
        ⟨⟨true,1926614⟩,⟨true,1912605⟩⟩, ⟨⟨false,211789⟩,⟨false,213763⟩⟩,
        ⟨⟨true,24006⟩,⟨true,23508⟩⟩, ⟨⟨false,2521⟩,⟨false,2848⟩⟩, ⟨⟨true,481⟩,⟨true,176⟩⟩], [
        ⟨⟨false,14433961613611⟩,⟨false,14448708409806⟩⟩,
        ⟨⟨true,1378009397759⟩,⟨true,1375299864574⟩⟩,
        ⟨⟨false,137478229991⟩,⟨false,137871720550⟩⟩,
        ⟨⟨true,14246910324⟩,⟨true,14193959676⟩⟩, ⟨⟨false,1499124662⟩,⟨false,1506007369⟩⟩,
        ⟨⟨true,161879320⟩,⟨true,161001396⟩⟩, ⟨⟨false,17513805⟩,⟨false,17624639⟩⟩,
        ⟨⟨true,1938557⟩,⟨true,1924485⟩⟩, ⟨⟨false,213121⟩,⟨false,215102⟩⟩,
        ⟨⟨true,24156⟩,⟨true,23664⟩⟩, ⟨⟨false,2539⟩,⟨false,2865⟩⟩, ⟨⟨true,482⟩,⟨true,177⟩⟩,
        ⟨⟨true,77⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14739471770687⟩,⟨false,14754316157082⟩⟩, [
        ⟨⟨false,14670709437313⟩,⟨false,14685584641380⟩⟩,
        ⟨⟨true,1378510040599⟩,⟨true,1375780953766⟩⟩,
        ⟨⟨false,136922957937⟩,⟨false,137316541607⟩⟩,
        ⟨⟨true,14171452742⟩,⟨true,14118640754⟩⟩, ⟨⟨false,1490516584⟩,⟨false,1497373249⟩⟩,
        ⟨⟨true,160918397⟩,⟨true,160044274⟩⟩, ⟨⟨false,17407428⟩,⟨false,17517788⟩⟩,
        ⟨⟨true,1926646⟩,⟨true,1912589⟩⟩, ⟨⟨false,211773⟩,⟨false,213795⟩⟩,
        ⟨⟨true,24038⟩,⟨true,23492⟩⟩, ⟨⟨false,2505⟩,⟨false,2880⟩⟩, ⟨⟨true,513⟩,⟨true,160⟩⟩], [
        ⟨⟨false,14739471770687⟩,⟨false,14754316157082⟩⟩,
        ⟨⟨true,1385604386376⟩,⟨true,1382871833705⟩⟩,
        ⟨⟨false,137671595015⟩,⟨false,138066220772⟩⟩,
        ⟨⟨true,14252025335⟩,⟨true,14199029957⟩⟩, ⟨⟨false,1499260664⟩,⟨false,1506145022⟩⟩,
        ⟨⟨true,161883114⟩,⟨true,161005100⟩⟩, ⟨⟨false,17513885⟩,⟨false,17624769⟩⟩,
        ⟨⟨true,1938589⟩,⟨true,1924469⟩⟩, ⟨⟨false,213105⟩,⟨false,215134⟩⟩,
        ⟨⟨true,24188⟩,⟨true,23648⟩⟩, ⟨⟨false,2523⟩,⟨false,2897⟩⟩, ⟨⟨true,514⟩,⟨true,161⟩⟩,
        ⟨⟨true,93⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14920612279554⟩,⟨false,14935487713302⟩⟩, [
        ⟨⟨false,14851839731772⟩,⟨false,14866746061944⟩⟩,
        ⟨⟨true,1380266619781⟩,⟨true,1377525734138⟩⟩,
        ⟨⟨false,136943179023⟩,⟨false,137337018955⟩⟩,
        ⟨⟨true,14171715370⟩,⟨true,14118898508⟩⟩, ⟨⟨false,1490520035⟩,⟨false,1497376827⟩⟩,
        ⟨⟨true,160918473⟩,⟨true,160044302⟩⟩, ⟨⟨false,17407412⟩,⟨false,17517820⟩⟩,
        ⟨⟨true,1926678⟩,⟨true,1912573⟩⟩, ⟨⟨false,211757⟩,⟨false,213827⟩⟩,
        ⟨⟨true,24070⟩,⟨true,23476⟩⟩, ⟨⟨false,2489⟩,⟨false,2912⟩⟩, ⟨⟨true,545⟩,⟨true,144⟩⟩], [
        ⟨⟨false,14920612279554⟩,⟨false,14935487713302⟩⟩,
        ⟨⟨true,1387361095636⟩,⟨true,1384616744196⟩⟩,
        ⟨⟨false,137691817849⟩,⟨false,138086699881⟩⟩,
        ⟨⟨true,14252287988⟩,⟨true,14199287735⟩⟩, ⟨⟨false,1499264115⟩,⟨false,1506148601⟩⟩,
        ⟨⟨true,161883190⟩,⟨true,161005128⟩⟩, ⟨⟨false,17513869⟩,⟨false,17624801⟩⟩,
        ⟨⟨true,1938621⟩,⟨true,1924453⟩⟩, ⟨⟨false,213089⟩,⟨false,215166⟩⟩,
        ⟨⟨true,24220⟩,⟨true,23632⟩⟩, ⟨⟨false,2507⟩,⟨false,2929⟩⟩, ⟨⟨true,546⟩,⟨true,145⟩⟩,
        ⟨⟨true,109⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,15027025460547⟩,⟨false,15041918132989⟩⟩, [
        ⟨⟨false,14958250225430⟩,⟨false,14973173825018⟩⟩,
        ⟨⟨true,1379676727928⟩,⟨true,1376929123097⟩⟩,
        ⟨⟨false,136948481243⟩,⟨false,137342404380⟩⟩,
        ⟨⟨true,14171661800⟩,⟨true,14118843718⟩⟩, ⟨⟨false,1490520599⟩,⟨false,1497377450⟩⟩,
        ⟨⟨true,160918486⟩,⟨true,160044267⟩⟩, ⟨⟨false,17407396⟩,⟨false,17517852⟩⟩,
        ⟨⟨true,1926695⟩,⟨true,1912542⟩⟩, ⟨⟨false,211741⟩,⟨false,213859⟩⟩,
        ⟨⟨true,24087⟩,⟨true,23445⟩⟩, ⟨⟨false,2473⟩,⟨false,2944⟩⟩, ⟨⟨true,562⟩,⟨true,113⟩⟩], [
        ⟨⟨false,15027025460547⟩,⟨false,15041918132989⟩⟩,
        ⟨⟨true,1386771176562⟩,⟨true,1384020106196⟩⟩,
        ⟨⟨false,137697120367⟩,⟨false,138092085601⟩⟩,
        ⟨⟨true,14252234414⟩,⟨true,14199232941⟩⟩, ⟨⟨false,1499264679⟩,⟨false,1506149225⟩⟩,
        ⟨⟨true,161883203⟩,⟨true,161005093⟩⟩, ⟨⟨false,17513853⟩,⟨false,17624833⟩⟩,
        ⟨⟨true,1938638⟩,⟨true,1924422⟩⟩, ⟨⟨false,213073⟩,⟨false,215198⟩⟩,
        ⟨⟨true,24237⟩,⟨true,23601⟩⟩, ⟨⟨false,2491⟩,⟨false,2961⟩⟩, ⟨⟨true,563⟩,⟨true,114⟩⟩,
        ⟨⟨true,125⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,15088963682979⟩,⟨false,15103876231096⟩⟩, [
        ⟨⟨false,15020174282637⟩,⟨false,15035117836026⟩⟩,
        ⟨⟨true,1378384547046⟩,⟨true,1375632591487⟩⟩,
        ⟨⟨false,136976644646⟩,⟨false,137370738123⟩⟩,
        ⟨⟨true,14171023213⟩,⟨true,14118199413⟩⟩, ⟨⟨false,1490535573⟩,⟨false,1497392639⟩⟩,
        ⟨⟨true,160918146⟩,⟨true,160043875⟩⟩, ⟨⟨false,17407383⟩,⟨false,17517888⟩⟩,
        ⟨⟨true,1926711⟩,⟨true,1912510⟩⟩, ⟨⟨false,211725⟩,⟨false,213891⟩⟩,
        ⟨⟨true,24103⟩,⟨true,23413⟩⟩, ⟨⟨false,2457⟩,⟨false,2976⟩⟩, ⟨⟨true,578⟩,⟨true,81⟩⟩], [
        ⟨⟨false,15088963682979⟩,⟨false,15103876231096⟩⟩,
        ⟨⟨true,1385478674455⟩,⟨true,1382723254277⟩⟩,
        ⟨⟨false,137725291314⟩,⟨false,138120426881⟩⟩,
        ⟨⟨true,14251595644⟩,⟨true,14198588454⟩⟩, ⟨⟨false,1499279658⟩,⟨false,1506164417⟩⟩,
        ⟨⟨true,161882863⟩,⟨true,161004701⟩⟩, ⟨⟨false,17513840⟩,⟨false,17624869⟩⟩,
        ⟨⟨true,1938654⟩,⟨true,1924390⟩⟩, ⟨⟨false,213057⟩,⟨false,215230⟩⟩,
        ⟨⟨true,24253⟩,⟨true,23569⟩⟩, ⟨⟨false,2475⟩,⟨false,2993⟩⟩, ⟨⟨true,579⟩,⟨true,82⟩⟩,
        ⟨⟨true,141⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,15124686117565⟩,⟨false,15139615971507⟩⟩, [
        ⟨⟨false,15055872785141⟩,⟨false,15070833722680⟩⟩,
        ⟨⟨true,1377089567150⟩,⟨true,1374334676078⟩⟩,
        ⟨⟨false,137024316200⟩,⟨false,137418604462⟩⟩,
        ⟨⟨true,14169242719⟩,⟨true,14116408589⟩⟩, ⟨⟨false,1490602983⟩,⟨false,1497460598⟩⟩,
        ⟨⟨true,160915582⟩,⟨true,160041241⟩⟩, ⟨⟨false,17407459⟩,⟨false,17518014⟩⟩,
        ⟨⟨true,1926727⟩,⟨true,1912478⟩⟩, ⟨⟨false,211709⟩,⟨false,213923⟩⟩,
        ⟨⟨true,24119⟩,⟨true,23381⟩⟩, ⟨⟨false,2441⟩,⟨false,3008⟩⟩, ⟨⟨true,594⟩,⟨true,49⟩⟩], [
        ⟨⟨false,15124686117565⟩,⟨false,15139615971507⟩⟩,
        ⟨⟨true,1384182800792⟩,⟨true,1381424446329⟩⟩,
        ⟨⟨false,137772996724⟩,⟨false,138168327075⟩⟩,
        ⟨⟨true,14249813848⟩,⟨true,14196796329⟩⟩, ⟨⟨false,1499347120⟩,⟨false,1506232427⟩⟩,
        ⟨⟨true,161880299⟩,⟨true,161002064⟩⟩, ⟨⟨false,17513916⟩,⟨false,17624995⟩⟩,
        ⟨⟨true,1938670⟩,⟨true,1924358⟩⟩, ⟨⟨false,213041⟩,⟨false,215262⟩⟩,
        ⟨⟨true,24269⟩,⟨true,23537⟩⟩, ⟨⟨false,2459⟩,⟨false,3025⟩⟩, ⟨⟨true,595⟩,⟨true,50⟩⟩,
        ⟨⟨true,157⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,15145100787415⟩,⟨false,15160043965456⟩⟩, [
        ⟨⟨false,15076259843350⟩,⟨false,15091234165150⟩⟩,
        ⟨⟨true,1376034176575⟩,⟨true,1373277258992⟩⟩,
        ⟨⟨false,137079349850⟩,⟨false,137473820396⟩⟩,
        ⟨⟨true,14166351882⟩,⟨true,14113504310⟩⟩, ⟨⟨false,1490755918⟩,⟨false,1497614476⟩⟩,
        ⟨⟨true,160907456⟩,⟨true,160033008⟩⟩, ⟨⟨false,17407872⟩,⟨false,17518479⟩⟩,
        ⟨⟨true,1926728⟩,⟨true,1912431⟩⟩, ⟨⟨false,211693⟩,⟨false,213955⟩⟩,
        ⟨⟨true,24135⟩,⟨true,23349⟩⟩, ⟨⟨false,2425⟩,⟨false,3040⟩⟩, ⟨⟨true,610⟩,⟨true,17⟩⟩], [
        ⟨⟨false,15145100787415⟩,⟨false,15160043965456⟩⟩,
        ⟨⟨true,1383125959870⟩,⟨true,1380365579995⟩⟩,
        ⟨⟨false,137828107112⟩,⟨false,138223619787⟩⟩,
        ⟨⟨true,14246918922⟩,⟨true,14193887953⟩⟩, ⟨⟨false,1499500274⟩,⟨false,1506386526⟩⟩,
        ⟨⟨true,161872160⟩,⟨true,160993819⟩⟩, ⟨⟨false,17514329⟩,⟨false,17625460⟩⟩,
        ⟨⟨true,1938671⟩,⟨true,1924311⟩⟩, ⟨⟨false,213025⟩,⟨false,215294⟩⟩,
        ⟨⟨true,24285⟩,⟨true,23505⟩⟩, ⟨⟨false,2443⟩,⟨false,3057⟩⟩, ⟨⟨true,611⟩,⟨true,18⟩⟩,
        ⟨⟨true,173⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,15156660916125⟩,⟨false,15171613637721⟩⟩, [
        ⟨⟨false,15087793617002⟩,⟨false,15102777521537⟩⟩,
        ⟨⟨true,1375257469366⟩,⟨true,1372499119322⟩⟩,
        ⟨⟨false,137131882131⟩,⟨false,137526507911⟩⟩,
        ⟨⟨true,14162783279⟩,⟨true,14109921175⟩⟩, ⟨⟨false,1490999389⟩,⟨false,1497859231⟩⟩,
        ⟨⟨true,160890797⟩,⟨true,160016196⟩⟩, ⟨⟨false,17408994⟩,⟨false,17519662⟩⟩,
        ⟨⟨true,1926673⟩,⟨true,1912326⟩⟩, ⟨⟨false,211677⟩,⟨false,213987⟩⟩,
        ⟨⟨true,24151⟩,⟨true,23317⟩⟩, ⟨⟨false,2409⟩,⟨false,3072⟩⟩, ⟨⟨true,626⟩,⟨false,15⟩⟩], [
        ⟨⟨false,15156660916125⟩,⟨false,15171613637721⟩⟩,
        ⟨⟨true,1382347462271⟩,⟨true,1379585650667⟩⟩,
        ⟨⟨false,137880761547⟩,⟨false,138276429551⟩⟩,
        ⟨⟨true,14243341948⟩,⟨true,14190296433⟩⟩, ⟨⟨false,1499744321⟩,⟨false,1506631857⟩⟩,
        ⟨⟨true,161855460⟩,⟨true,160976968⟩⟩, ⟨⟨false,17515455⟩,⟨false,17626643⟩⟩,
        ⟨⟨true,1938615⟩,⟨true,1924206⟩⟩, ⟨⟨false,213009⟩,⟨false,215326⟩⟩,
        ⟨⟨true,24301⟩,⟨true,23473⟩⟩, ⟨⟨false,2427⟩,⟨false,3089⟩⟩, ⟨⟨true,627⟩,⟨false,14⟩⟩,
        ⟨⟨true,189⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,15163147289940⟩,⟨false,15178106518095⟩⟩, [
        ⟨⟨false,15094257580911⟩,⟨false,15109248013898⟩⟩,
        ⟨⟨true,1374720972656⟩,⟨true,1371961614877⟩⟩,
        ⟨⟨false,137176539431⟩,⟨false,137571289910⟩⟩,
        ⟨⟨true,14159055279⟩,⟨true,14106179152⟩⟩, ⟨⟨false,1491311506⟩,⟨false,1498172839⟩⟩,
        ⟨⟨true,160864610⟩,⟨true,159989816⟩⟩, ⟨⟨false,17411179⟩,⟨false,17521908⟩⟩,
        ⟨⟨true,1926511⟩,⟨true,1912115⟩⟩, ⟨⟨false,211668⟩,⟨false,214027⟩⟩,
        ⟨⟨true,24167⟩,⟨true,23285⟩⟩, ⟨⟨false,2393⟩,⟨false,3104⟩⟩, ⟨⟨true,642⟩,⟨false,47⟩⟩], [
        ⟨⟨false,15163147289940⟩,⟨false,15178106518095⟩⟩,
        ⟨⟨true,1381809094707⟩,⟨true,1379046275491⟩⟩,
        ⟨⟨false,137925575481⟩,⟨false,138321368332⟩⟩,
        ⟨⟨true,14239600794⟩,⟨true,14186541232⟩⟩, ⟨⟨false,1500057544⟩,⟨false,1506946578⟩⟩,
        ⟨⟨true,161829180⟩,⟨true,160950493⟩⟩, ⟨⟨false,17517647⟩,⟨false,17628897⟩⟩,
        ⟨⟨true,1938453⟩,⟨true,1923994⟩⟩, ⟨⟨false,213000⟩,⟨false,215366⟩⟩,
        ⟨⟨true,24317⟩,⟨true,23441⟩⟩, ⟨⟨false,2411⟩,⟨false,3121⟩⟩, ⟨⟨true,643⟩,⟨false,46⟩⟩,
        ⟨⟨true,205⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,15166753576822⟩,⟨false,15181717079645⟩⟩, [
        ⟨⟨false,15097846266482⟩,⟨false,15112840984162⟩⟩,
        ⟨⟨true,1374366641947⟩,⟨true,1371606587670⟩⟩,
        ⟨⟨false,137211597104⟩,⟨false,137606444153⟩⟩,
        ⟨⟨true,14155579518⟩,⟨true,14102690836⟩⟩, ⟨⟨false,1491656816⟩,⟨false,1498519716⟩⟩,
        ⟨⟨true,160830251⟩,⟨true,159955231⟩⟩, ⟨⟨false,17414585⟩,⟨false,17525383⟩⟩,
        ⟨⟨true,1926192⟩,⟨true,1911746⟩⟩, ⟨⟨false,211677⟩,⟨false,214085⟩⟩,
        ⟨⟨true,24183⟩,⟨true,23253⟩⟩, ⟨⟨false,2377⟩,⟨false,3136⟩⟩, ⟨⟨true,658⟩,⟨false,79⟩⟩], [
        ⟨⟨false,15166753576822⟩,⟨false,15181717079645⟩⟩,
        ⟨⟨true,1381453018864⟩,⟨true,1378689502748⟩⟩,
        ⟨⟨false,137960806543⟩,⟨false,138356696141⟩⟩,
        ⟨⟨true,14236107766⟩,⟨true,14183035620⟩⟩, ⟨⟨false,1500404578⟩,⟨false,1507295183⟩⟩,
        ⟨⟨true,161794652⟩,⟨true,160915732⟩⟩, ⟨⟨false,17521069⟩,⟨false,17632388⟩⟩,
        ⟨⟨true,1938132⟩,⟨true,1923623⟩⟩, ⟨⟨false,213010⟩,⟨false,215424⟩⟩,
        ⟨⟨true,24333⟩,⟨true,23409⟩⟩, ⟨⟨false,2395⟩,⟨false,3153⟩⟩, ⟨⟨true,659⟩,⟨false,78⟩⟩,
        ⟨⟨true,221⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,15168740300931⟩,⟨false,15183706530014⟩⟩, [
        ⟨⟨false,15099819957904⟩,⟨false,15114817404709⟩⟩,
        ⟨⟨true,1374140548897⟩,⟨true,1371380023163⟩⟩,
        ⟨⟨false,137237537166⟩,⟨false,137632456874⟩⟩,
        ⟨⟨true,14152598756⟩,⟨true,14099699470⟩⟩, ⟨⟨false,1491999854⟩,⟨false,1498864271⟩⟩,
        ⟨⟨true,160790731⟩,⟨true,159915464⟩⟩, ⟨⟨false,17419127⟩,⟨false,17529999⟩⟩,
        ⟨⟨true,1925688⟩,⟨true,1911190⟩⟩, ⟨⟨false,211714⟩,⟨false,214171⟩⟩,
        ⟨⟨true,24199⟩,⟨true,23221⟩⟩, ⟨⟨false,2361⟩,⟨false,3168⟩⟩, ⟨⟨true,674⟩,⟨false,111⟩⟩], [
        ⟨⟨false,15168740300931⟩,⟨false,15183706530014⟩⟩,
        ⟨⟨true,1381225428200⟩,⟨true,1378461439863⟩⟩,
        ⟨⟨false,137986918968⟩,⟨false,138382881442⟩⟩,
        ⟨⟨true,14233107135⟩,⟨true,14180024347⟩⟩, ⟨⟨false,1500749911⟩,⟨false,1507642038⟩⟩,
        ⟨⟨true,161754866⟩,⟨true,160875699⟩⟩, ⟨⟨false,17525642⟩,⟨false,17637034⟩⟩,
        ⟨⟨true,1937624⟩,⟨true,1923063⟩⟩, ⟨⟨false,213048⟩,⟨false,215511⟩⟩,
        ⟨⟨true,24349⟩,⟨true,23377⟩⟩, ⟨⟨false,2379⟩,⟨false,3185⟩⟩, ⟨⟨true,675⟩,⟨false,110⟩⟩,
        ⟨⟨true,237⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,1060243355355⟩,⟨true,1050426287250⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,1060243355355⟩,⟨true,1050426287250⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z2B0
