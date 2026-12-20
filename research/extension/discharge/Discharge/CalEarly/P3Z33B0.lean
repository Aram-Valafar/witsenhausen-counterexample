import Discharge.CalEarly.P3Z33D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z33B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z33D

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

private def midA : Iv := ⟨⟨false,22468946901656⟩,⟨false,22470985235826⟩⟩
private def halfA : Iv := ⟨⟨false,4008406477455⟩,⟨false,4008469720892⟩⟩
private def midB : Iv := ⟨⟨false,30624704303764⟩,⟨false,30625755092567⟩⟩
private def halfB : Iv := ⟨⟨false,4146300135849⟩,⟨false,4147350924652⟩⟩
private def midDiff : Iv := ⟨⟨true,8155757402109⟩,⟨true,8154769856739⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135133295340⟩,⟨true,4135080919697⟩⟩,
    ⟨⟨false,131950509670⟩,⟨false,131951434168⟩⟩, ⟨⟨false,1170125903⟩,⟨false,1170216756⟩⟩,
    ⟨⟨true,13625230⟩,⟨true,13625102⟩⟩, ⟨⟨true,1038653⟩,⟨true,1038560⟩⟩,
    ⟨⟨false,10971⟩,⟨false,10975⟩⟩, ⟨⟨false,1341⟩,⟨false,1345⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135079165347⟩,⟨false,4135135085608⟩⟩,
    ⟨⟨false,131890219496⟩,⟨false,131926227039⟩⟩, ⟨⟨false,1457150653⟩,⟨false,1457820424⟩⟩,
    ⟨⟨true,12452564⟩,⟨true,12439974⟩⟩, ⟨⟨true,1309651⟩,⟨true,1308385⟩⟩,
    ⟨⟨false,5603⟩,⟨false,5626⟩⟩, ⟨⟨false,2013⟩,⟨false,2022⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1784553461847⟩,⟨false,1785138040502⟩⟩, [
        ⟨⟨false,1773367856759⟩,⟨false,1773957720116⟩⟩,
        ⟨⟨true,198799190072⟩,⟨true,198641800733⟩⟩,
        ⟨⟨false,22281267904⟩,⟨false,22309392112⟩⟩, ⟨⟨true,2507019776⟩,⟨true,2502659009⟩⟩,
        ⟨⟨false,281481677⟩,⟨false,282110267⟩⟩, ⟨⟨true,31788105⟩,⟨true,31701391⟩⟩,
        ⟨⟨false,3575013⟩,⟨false,3586649⟩⟩, ⟨⟨true,405224⟩,⟨true,403673⟩⟩,
        ⟨⟨false,45628⟩,⟨false,45853⟩⟩, ⟨⟨true,5215⟩,⟨true,5145⟩⟩,
        ⟨⟨false,560⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1784553461847⟩,⟨false,1785138040502⟩⟩,
        ⟨⟨true,200055590982⟩,⟨true,199898191481⟩⟩,
        ⟨⟨false,22422579135⟩,⟨false,22450773827⟩⟩, ⟨⟨true,2522950763⟩,⟨true,2518574079⟩⟩,
        ⟨⟨false,283276463⟩,⟨false,283907767⟩⟩, ⟨⟨true,31991183⟩,⟨true,31904059⟩⟩,
        ⟨⟨false,3597924⟩,⟨false,3609622⟩⟩, ⟨⟨true,407827⟩,⟨true,406262⟩⟩,
        ⟨⟨false,45921⟩,⟨false,46148⟩⟩, ⟨⟨true,5251⟩,⟨true,5176⟩⟩,
        ⟨⟨false,565⟩,⟨false,619⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3088026331335⟩,⟨false,3088988449736⟩⟩, [
        ⟨⟨false,3070642420332⟩,⟨false,3071613685053⟩⟩,
        ⟨⟨true,325386294807⟩,⟨true,325124978746⟩⟩,
        ⟨⟨false,34635888521⟩,⟨false,34680848031⟩⟩, ⟨⟨true,3718302193⟩,⟨true,3711623636⟩⟩,
        ⟨⟨false,399997251⟩,⟨false,400920413⟩⟩, ⟨⟨true,43462499⟩,⟨true,43340055⟩⟩,
        ⟨⟨false,4719946⟩,⟨false,4735806⟩⟩, ⟨⟨true,518546⟩,⟨true,516480⟩⟩,
        ⟨⟨false,56745⟩,⟨false,57064⟩⟩, ⟨⟨true,6346⟩,⟨true,6221⟩⟩,
        ⟨⟨false,644⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3088026331335⟩,⟨false,3088988449736⟩⟩,
        ⟨⟨true,327249196145⟩,⟨true,326987910980⟩⟩,
        ⟨⟨false,34836659871⟩,⟨false,34881719642⟩⟩, ⟨⟨true,3740078759⟩,⟨true,3733377958⟩⟩,
        ⟨⟨false,402366477⟩,⟨false,403293314⟩⟩, ⟨⟨true,43722313⟩,⟨true,43599327⟩⟩,
        ⟨⟨false,4748443⟩,⟨false,4764386⟩⟩, ⟨⟨true,521706⟩,⟨true,519624⟩⟩,
        ⟨⟨false,57090⟩,⟨false,57415⟩⟩, ⟨⟨true,6388⟩,⟨true,6258⟩⟩,
        ⟨⟨false,649⟩,⟨false,755⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4032237909152⟩,⟨false,4033437735192⟩⟩, [
        ⟨⟨false,4011601788985⟩,⟨false,4012813405190⟩⟩,
        ⟨⟨true,403474203732⟩,⟨true,403144577589⟩⟩,
        ⟨⟨false,41121436973⟩,⟨false,41176214323⟩⟩, ⟨⟨true,4259961736⟩,⟨true,4252110103⟩⟩,
        ⟨⟨false,445151631⟩,⟨false,446203309⟩⟩, ⟨⟨true,47257465⟩,⟨true,47121604⟩⟩,
        ⟨⟨false,5037382⟩,⟨false,5054620⟩⟩, ⟨⟨true,545408⟩,⟨true,543174⟩⟩,
        ⟨⟨false,58974⟩,⟨false,59351⟩⟩, ⟨⟨true,6561⟩,⟨true,6386⟩⟩,
        ⟨⟨false,635⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4032237909152⟩,⟨false,4033437735192⟩⟩,
        ⟨⟨true,405608094612⟩,⟨true,405278541220⟩⟩,
        ⟨⟨false,41344851527⟩,⟨false,41399740961⟩⟩, ⟨⟨true,4283636934⟩,⟨true,4275760750⟩⟩,
        ⟨⟨false,447680051⟩,⟨false,448735707⟩⟩, ⟨⟨true,47530706⟩,⟨true,47394272⟩⟩,
        ⟨⟨false,5067007⟩,⟨false,5084335⟩⟩, ⟨⟨true,548663⟩,⟨true,546413⟩⟩,
        ⟨⟨false,59327⟩,⟨false,59711⟩⟩, ⟨⟨true,6605⟩,⟨true,6424⟩⟩,
        ⟨⟨false,640⟩,⟨false,796⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4710553092041⟩,⟨false,4711898016738⟩⟩, [
        ⟨⟨false,4688330193820⟩,⟨false,4689688603020⟩⟩,
        ⟨⟨true,449713552117⟩,⟨true,449339101323⟩⟩,
        ⟨⟨false,44286763524⟩,⟨false,44347079383⟩⟩, ⟨⟨true,4478222662⟩,⟨true,4469814693⟩⟩,
        ⟨⟨false,460179591⟩,⟨false,461282208⟩⟩, ⟨⟨true,48302958⟩,⟨true,48162641⟩⟩,
        ⟨⟨false,5109733⟩,⟨false,5127373⟩⟩, ⟨⟨true,550508⟩,⟨true,548201⟩⟩,
        ⟨⟨false,59302⟩,⟨false,59730⟩⟩, ⟨⟨true,6610⟩,⟨true,6387⟩⟩,
        ⟨⟨false,619⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4710553092041⟩,⟨false,4711898016738⟩⟩,
        ⟨⟨true,451956550758⟩,⟨true,451582200841⟩⟩,
        ⟨⟨false,44517711687⟩,⟨false,44578143979⟩⟩, ⟨⟨true,4502420501⟩,⟨true,4493987231⟩⟩,
        ⟨⟨false,462744289⟩,⟨false,463850969⟩⟩, ⟨⟨true,48578738⟩,⟨true,48437843⟩⟩,
        ⟨⟨false,5139535⟩,⟨false,5157267⟩⟩, ⟨⟨true,553773⟩,⟨true,551449⟩⟩,
        ⟨⟨false,59656⟩,⟨false,60091⟩⟩, ⟨⟨true,6654⟩,⟨true,6425⟩⟩,
        ⟨⟨false,624⟩,⟨false,828⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5193821767093⟩,⟨false,5195251802683⟩⟩, [
        ⟨⟨false,5170901149240⟩,⟨false,5172345672183⟩⟩,
        ⟨⟨true,475579501696⟩,⟨true,475175615530⟩⟩,
        ⟨⟨false,45678679716⟩,⟨false,45741974408⟩⟩, ⟨⟨true,4553906311⟩,⟨true,4545258326⟩⟩,
        ⟨⟨false,464292693⟩,⟨false,465412869⟩⟩, ⟨⟨true,48529692⟩,⟨true,48388128⟩⟩,
        ⟨⟨false,5122144⟩,⟨false,5139901⟩⟩, ⟨⟨true,551225⟩,⟨true,548866⟩⟩,
        ⟨⟨false,59316⟩,⟨false,59792⟩⟩, ⟨⟨true,6642⟩,⟨true,6371⟩⟩,
        ⟨⟨false,603⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5193821767093⟩,⟨false,5195251802683⟩⟩,
        ⟨⟨true,477860303119⟩,⟨true,477456532390⟩⟩,
        ⟨⟨false,45911689652⟩,⟨false,45975102225⟩⟩, ⟨⟨true,4578217396⟩,⟨true,4569543901⟩⟩,
        ⟨⟨false,466863621⟩,⟨false,467987883⟩⟩, ⟨⟨true,48805822⟩,⟨true,48663676⟩⟩,
        ⟨⟨false,5151966⟩,⟨false,5169814⟩⟩, ⟨⟨true,554490⟩,⟨true,552115⟩⟩,
        ⟨⟨false,59670⟩,⟨false,60154⟩⟩, ⟨⟨true,6686⟩,⟨true,6409⟩⟩,
        ⟨⟨false,608⟩,⟨false,860⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5535282401721⟩,⟨false,5536759684000⟩⟩, [
        ⟨⟨false,5512101810210⟩,⟨false,5513594111022⟩⟩,
        ⟨⟨true,488819972146⟩,⟨true,488396679424⟩⟩,
        ⟨⟨false,46197146812⟩,⟨false,46261926157⟩⟩, ⟨⟨true,4574559962⟩,⟨true,4565822966⟩⟩,
        ⟨⟨false,465117132⟩,⟨false,466242171⟩⟩, ⟨⟨true,48563340⟩,⟨true,48421499⟩⟩,
        ⟨⟨false,5123486⟩,⟨false,5141301⟩⟩, ⟨⟨true,551305⟩,⟨true,548897⟩⟩,
        ⟨⟨false,59300⟩,⟨false,59824⟩⟩, ⟨⟨true,6674⟩,⟨true,6355⟩⟩,
        ⟨⟨false,587⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5535282401721⟩,⟨false,5536759684000⟩⟩,
        ⟨⟨true,491111079503⟩,⟨true,490687907844⟩⟩,
        ⟨⟨false,46430570144⟩,⟨false,46495467787⟩⟩, ⟨⟨true,4598887830⟩,⟨true,4590125281⟩⟩,
        ⟨⟨false,467688746⟩,⟨false,468817871⟩⟩, ⟨⟨true,48839500⟩,⟨true,48697071⟩⟩,
        ⟨⟨false,5153310⟩,⟨false,5171214⟩⟩, ⟨⟨true,554570⟩,⟨true,552146⟩⟩,
        ⟨⟨false,59654⟩,⟨false,60186⟩⟩, ⟨⟨true,6718⟩,⟨true,6393⟩⟩,
        ⟨⟨false,592⟩,⟨false,892⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5774552005355⟩,⟨false,5776053373598⟩⟩, [
        ⟨⟨false,5751300686419⟩,⟨false,5752817303853⟩⟩,
        ⟨⟨true,494547323973⟩,⟨true,494111142295⟩⟩,
        ⟨⟨false,46338028265⟩,⟨false,46403446516⟩⟩, ⟨⟨true,4578156475⟩,⟨true,4569394665⟩⟩,
        ⟨⟨false,465209884⟩,⟨false,466335836⟩⟩, ⟨⟨true,48565849⟩,⟨true,48423940⟩⟩,
        ⟨⟨false,5123528⟩,⟨false,5141392⟩⟩, ⟨⟨true,551337⟩,⟨true,548881⟩⟩,
        ⟨⟨false,59284⟩,⟨false,59856⟩⟩, ⟨⟨true,6706⟩,⟨true,6339⟩⟩,
        ⟨⟨false,571⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5774552005355⟩,⟨false,5776053373598⟩⟩,
        ⟨⟨true,496840223054⟩,⟨true,496404163700⟩⟩,
        ⟨⟨false,46571498166⟩,⟨false,46637034804⟩⟩, ⟨⟨true,4602485584⟩,⟨true,4593698212⟩⟩,
        ⟨⟨false,467781532⟩,⟨false,468911571⟩⟩, ⟨⟨true,48842009⟩,⟨true,48699513⟩⟩,
        ⟨⟨false,5153352⟩,⟨false,5171305⟩⟩, ⟨⟨true,554602⟩,⟨true,552130⟩⟩,
        ⟨⟨false,59638⟩,⟨false,60218⟩⟩, ⟨⟨true,6750⟩,⟨true,6377⟩⟩,
        ⟨⟨false,576⟩,⟨false,924⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5940827904799⟩,⟨false,5942339749999⟩⟩, [
        ⟨⟨false,5917568304017⟩,⟨false,5919095452514⟩⟩,
        ⟨⟨true,496046376246⟩,⟨true,495601544929⟩⟩,
        ⟨⟨false,46354447196⟩,⟨false,46420045480⟩⟩, ⟨⟨true,4578360056⟩,⟨true,4569594938⟩⟩,
        ⟨⟨false,465212455⟩,⟨false,466338501⟩⟩, ⟨⟨true,48565912⟩,⟨true,48423954⟩⟩,
        ⟨⟨false,5123512⟩,⟨false,5141424⟩⟩, ⟨⟨true,551369⟩,⟨true,548865⟩⟩,
        ⟨⟨false,59268⟩,⟨false,59888⟩⟩, ⟨⟨true,6738⟩,⟨true,6323⟩⟩,
        ⟨⟨false,555⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5940827904799⟩,⟨false,5942339749999⟩⟩,
        ⟨⟨true,498339376301⟩,⟨true,497894667291⟩⟩,
        ⟨⟨false,46587918398⟩,⟨false,46653635084⟩⟩, ⟨⟨true,4602689184⟩,⟨true,4593898502⟩⟩,
        ⟨⟨false,467784103⟩,⟨false,468914236⟩⟩, ⟨⟨true,48842072⟩,⟨true,48699527⟩⟩,
        ⟨⟨false,5153336⟩,⟨false,5171337⟩⟩, ⟨⟨true,554634⟩,⟨true,552114⟩⟩,
        ⟨⟨false,59622⟩,⟨false,60250⟩⟩, ⟨⟨true,6782⟩,⟨true,6361⟩⟩,
        ⟨⟨false,560⟩,⟨false,956⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6055420850196⟩,⟨false,6056939873961⟩⟩, [
        ⟨⟨false,6032158102728⟩,⟨false,6033692457468⟩⟩,
        ⟨⟨true,495361362247⟩,⟨true,494910640361⟩⟩,
        ⟨⟨false,46360672880⟩,⟨false,46426350864⟩⟩, ⟨⟨true,4578296186⟩,⟨true,4569529851⟩⟩,
        ⟨⟨false,465213141⟩,⟨false,466339245⟩⟩, ⟨⟨true,48565925⟩,⟨true,48423919⟩⟩,
        ⟨⟨false,5123496⟩,⟨false,5141456⟩⟩, ⟨⟨true,551386⟩,⟨true,548834⟩⟩,
        ⟨⟨false,59252⟩,⟨false,59920⟩⟩, ⟨⟨true,6755⟩,⟨true,6292⟩⟩,
        ⟨⟨false,539⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6055420850196⟩,⟨false,6056939873961⟩⟩,
        ⟨⟨true,497654329923⟩,⟨true,497203730619⟩⟩,
        ⟨⟨false,46594144437⟩,⟨false,46659940826⟩⟩, ⟨⟨true,4602625311⟩,⟨true,4593833414⟩⟩,
        ⟨⟨false,467784789⟩,⟨false,468914980⟩⟩, ⟨⟨true,48842085⟩,⟨true,48699492⟩⟩,
        ⟨⟨false,5153320⟩,⟨false,5171369⟩⟩, ⟨⟨true,554651⟩,⟨true,552083⟩⟩,
        ⟨⟨false,59606⟩,⟨false,60282⟩⟩, ⟨⟨true,6799⟩,⟨true,6330⟩⟩,
        ⟨⟨false,544⟩,⟨false,988⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6133740756232⟩,⟨false,6135267975362⟩⟩, [
        ⟨⟨false,6110459861541⟩,⟨false,6112002489446⟩⟩,
        ⟨⟨true,493714048062⟩,⟨true,493259249509⟩⟩,
        ⟨⟨false,46396803279⟩,⟨false,46462644038⟩⟩, ⟨⟨true,4577473452⟩,⟨true,4568701417⟩⟩,
        ⟨⟨false,465232490⟩,⟨false,466358801⟩⟩, ⟨⟨true,48565481⟩,⟨true,48423423⟩⟩,
        ⟨⟨false,5123486⟩,⟨false,5141494⟩⟩, ⟨⟨true,551402⟩,⟨true,548802⟩⟩,
        ⟨⟨false,59236⟩,⟨false,59952⟩⟩, ⟨⟨true,6771⟩,⟨true,6260⟩⟩,
        ⟨⟨false,523⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6133740756232⟩,⟨false,6135267975362⟩⟩,
        ⟨⟨true,496006602372⟩,⟨true,495551927438⟩⟩,
        ⟨⟨false,46630284567⟩,⟨false,46696243725⟩⟩, ⟨⟨true,4601802341⟩,⟨true,4593004744⟩⟩,
        ⟨⟨false,467804143⟩,⟨false,468934540⟩⟩, ⟨⟨true,48841641⟩,⟨true,48698996⟩⟩,
        ⟨⟨false,5153310⟩,⟨false,5171407⟩⟩, ⟨⟨true,554667⟩,⟨true,552051⟩⟩,
        ⟨⟨false,59590⟩,⟨false,60314⟩⟩, ⟨⟨true,6815⟩,⟨true,6298⟩⟩,
        ⟨⟨false,528⟩,⟨false,1020⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6186826910207⟩,⟨false,6188361930116⟩⟩, [
        ⟨⟨false,6163510715334⟩,⟨false,6165061234628⟩⟩,
        ⟨⟨true,491795522248⟩,⟨true,491337864807⟩⟩,
        ⟨⟨false,46467190445⟩,⟨false,46533226879⟩⟩, ⟨⟨true,4574854701⟩,⟨true,4566071985⟩⟩,
        ⟨⟨false,465331207⟩,⟨false,466458106⟩⟩, ⟨⟨true,48561734⟩,⟨true,48419604⟩⟩,
        ⟨⟨false,5123607⟩,⟨false,5141664⟩⟩, ⟨⟨true,551418⟩,⟨true,548770⟩⟩,
        ⟨⟨false,59220⟩,⟨false,59984⟩⟩, ⟨⟨true,6787⟩,⟨true,6228⟩⟩,
        ⟨⟨false,507⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6186826910207⟩,⟨false,6188361930116⟩⟩,
        ⟨⟨true,494086763214⟩,⟨true,493629231050⟩⟩,
        ⟨⟨false,46700721261⟩,⟨false,46766876086⟩⟩, ⟨⟨true,4599181698⟩,⟨true,4590373413⟩⟩,
        ⟨⟨false,467902933⟩,⟨false,469033918⟩⟩, ⟨⟨true,48837890⟩,⟨true,48695174⟩⟩,
        ⟨⟨false,5153431⟩,⟨false,5171577⟩⟩, ⟨⟨true,554683⟩,⟨true,552019⟩⟩,
        ⟨⟨false,59574⟩,⟨false,60346⟩⟩, ⟨⟨true,6831⟩,⟨true,6266⟩⟩,
        ⟨⟨false,512⟩,⟨false,1052⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6222511868659⟩,⟨false,6224053653075⟩⟩, [
        ⟨⟨false,6199148217538⟩,⟨false,6200705585111⟩⟩,
        ⟨⟨true,489965360629⟩,⟨true,489505675360⟩⟩,
        ⟨⟨false,46561857029⟩,⟨false,46628088079⟩⟩, ⟨⟨true,4569922757⟩,⟨true,4561125501⟩⟩,
        ⟨⟨false,465589940⟩,⟨false,466717875⟩⟩, ⟨⟨true,48548092⟩,⟨true,48405846⟩⟩,
        ⟨⟨false,5124308⟩,⟨false,5142420⟩⟩, ⟨⟨true,551403⟩,⟨true,548707⟩⟩,
        ⟨⟨false,59204⟩,⟨false,60016⟩⟩, ⟨⟨true,6803⟩,⟨true,6196⟩⟩,
        ⟨⟨false,491⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6222511868659⟩,⟨false,6224053653075⟩⟩,
        ⟨⟨true,492254129320⟩,⟨true,491794571247⟩⟩,
        ⟨⟨false,46795517554⟩,⟨false,46861867007⟩⟩, ⟨⟨true,4594242901⟩,⟨true,4585420071⟩⟩,
        ⟨⟨false,468162033⟩,⟨false,469294051⟩⟩, ⟨⟨true,48824224⟩,⟨true,48681397⟩⟩,
        ⟨⟨false,5154133⟩,⟨false,5172333⟩⟩, ⟨⟨true,554668⟩,⟨true,551956⟩⟩,
        ⟨⟨false,59558⟩,⟨false,60378⟩⟩, ⟨⟨true,6847⟩,⟨true,6234⟩⟩,
        ⟨⟨false,496⟩,⟨false,1084⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6246301294258⟩,⟨false,6247848609443⟩⟩, [
        ⟨⟨false,6222884619465⟩,⟨false,6224447586401⟩⟩,
        ⟨⟨true,488384268976⟩,⟨true,487923133010⟩⟩,
        ⟨⟨false,46667627592⟩,⟨false,46734034726⟩⟩, ⟨⟨true,4562816300⟩,⟨true,4554002141⟩⟩,
        ⟨⟨false,466069439⟩,⟨false,467198880⟩⟩, ⟨⟨true,48515624⟩,⟨true,48373208⟩⟩,
        ⟨⟨false,5126495⟩,⟨false,5144665⟩⟩, ⟨⟨true,551276⟩,⟨true,548531⟩⟩,
        ⟨⟨false,59190⟩,⟨false,60050⟩⟩, ⟨⟨true,6819⟩,⟨true,6164⟩⟩,
        ⟨⟨false,475⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6246301294258⟩,⟨false,6247848609443⟩⟩,
        ⟨⟨true,490669475236⟩,⟨true,490208468280⟩⟩,
        ⟨⟨false,46901528504⟩,⟨false,46968054075⟩⟩, ⟨⟨true,4587120153⟩,⟨true,4578280405⟩⟩,
        ⟨⟨false,468642642⟩,⟨false,469776167⟩⟩, ⟨⟨true,48791677⟩,⟨true,48648681⟩⟩,
        ⟨⟨false,5156325⟩,⟨false,5174583⟩⟩, ⟨⟨true,554541⟩,⟨true,551780⟩⟩,
        ⟨⟨false,59544⟩,⟨false,60412⟩⟩, ⟨⟨true,6863⟩,⟨true,6202⟩⟩,
        ⟨⟨false,480⟩,⟨false,1116⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6262029440671⟩,⟨false,6263581092511⟩⟩, [
        ⟨⟨false,6238559852804⟩,⟨false,6240127208027⟩⟩,
        ⟨⟨true,487100008171⟩,⟨true,486637819413⟩⟩,
        ⟨⟨false,46773146662⟩,⟨false,46839704561⟩⟩, ⟨⟨true,4554121407⟩,⟨true,4545289648⟩⟩,
        ⟨⟨false,466787966⟩,⟨false,467919295⟩⟩, ⟨⟨true,48456097⟩,⟨true,48313447⟩⟩,
        ⟨⟨false,5131424⟩,⟨false,5149656⟩⟩, ⟨⟨true,550887⟩,⟨true,548093⟩⟩,
        ⟨⟨false,59201⟩,⟨false,60109⟩⟩, ⟨⟨true,6835⟩,⟨true,6132⟩⟩,
        ⟨⟨false,459⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6262029440671⟩,⟨false,6263581092511⟩⟩,
        ⟨⟨true,489380854280⟩,⟨true,488918796215⟩⟩,
        ⟨⟨false,47007407888⟩,⟨false,47074084307⟩⟩, ⟨⟨true,4578395397⟩,⟨true,4569538029⟩⟩,
        ⟨⟨false,469363649⟩,⟨false,470499069⟩⟩, ⟨⟨true,48731945⟩,⟨true,48588712⟩⟩,
        ⟨⟨false,5161267⟩,⟨false,5179592⟩⟩, ⟨⟨true,554151⟩,⟨true,551340⟩⟩,
        ⟨⟨false,59555⟩,⟨false,60471⟩⟩, ⟨⟨true,6879⟩,⟨true,6170⟩⟩,
        ⟨⟨false,464⟩,⟨false,1148⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6272341988040⟩,⟨false,6273896932409⟩⟩, [
        ⟨⟨false,6248823539836⟩,⟨false,6250394223842⟩⟩,
        ⟨⟨true,486101244613⟩,⟨true,485638277961⟩⟩,
        ⟨⟨false,46870535281⟩,⟨false,46937217654⟩⟩, ⟨⟨true,4544605551⟩,⟨true,4535756774⟩⟩,
        ⟨⟨false,467719681⟩,⟨false,468853150⟩⟩, ⟨⟨true,48364705⟩,⟨true,48221757⟩⟩,
        ⟨⟨false,5140389⟩,⟨false,5158694⟩⟩, ⟨⟨true,550027⟩,⟨true,547179⟩⟩,
        ⟨⟨false,59264⟩,⟨false,60220⟩⟩, ⟨⟨true,6851⟩,⟨true,6100⟩⟩,
        ⟨⟨false,443⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6272341988040⟩,⟨false,6273896932409⟩⟩,
        ⟨⟨true,488377316464⟩,⟨true,487914481737⟩⟩,
        ⟨⟨false,47105263958⟩,⟨false,47172064988⟩⟩, ⟨⟨true,4568833677⟩,⟨true,4559959255⟩⟩,
        ⟨⟨false,470299873⟩,⟨false,471437438⟩⟩, ⟨⟨true,48640109⟩,⟨true,48496578⟩⟩,
        ⟨⟨false,5170274⟩,⟨false,5188679⟩⟩, ⟨⟨true,553283⟩,⟨true,550422⟩⟩,
        ⟨⟨false,59618⟩,⟨false,60583⟩⟩, ⟨⟨true,6895⟩,⟨true,6138⟩⟩,
        ⟨⟨false,448⟩,⟨false,1180⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6279047766389⟩,⟨false,6280605145853⟩⟩, [
        ⟨⟨false,6255486724154⟩,⟨false,6257059867054⟩⟩,
        ⟨⟨true,485349947317⟩,⟨true,484886408398⟩⟩,
        ⟨⟨false,46955376951⟩,⟨false,47022159316⟩⟩, ⟨⟨true,4535009920⟩,⟨true,4526145541⟩⟩,
        ⟨⟨false,468806622⟩,⟨false,469942369⟩⟩, ⟨⟨true,48241407⟩,⟨true,48098108⟩⟩,
        ⟨⟨false,5154380⟩,⟨false,5172771⟩⟩, ⟨⟨true,548454⟩,⟨true,545555⟩⟩,
        ⟨⟨false,59422⟩,⟨false,60427⟩⟩, ⟨⟨true,6854⟩,⟨true,6055⟩⟩,
        ⟨⟨false,427⟩,⟨false,1206⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6279047766389⟩,⟨false,6280605145853⟩⟩,
        ⟨⟨true,487621201640⟩,⟨true,487157795337⟩⟩,
        ⟨⟨false,47190651336⟩,⟨false,47257552536⟩⟩, ⟨⟨true,4559176134⟩,⟨true,4550286064⟩⟩,
        ⟨⟨false,471393849⟩,⟨false,472533702⟩⟩, ⟨⟨true,48516011⟩,⟨true,48372130⟩⟩,
        ⟨⟨false,5184353⟩,⟨false,5202848⟩⟩, ⟨⟨true,551704⟩,⟨true,548788⟩⟩,
        ⟨⟨false,59779⟩,⟨false,60792⟩⟩, ⟨⟨true,6898⟩,⟨true,6093⟩⟩,
        ⟨⟨false,432⟩,⟨false,1212⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5542774886006⟩,⟨false,5549462450233⟩⟩, [
        ⟨⟨false,5508032856519⟩,⟨false,5514726302362⟩⟩,
        ⟨⟨true,618026251227⟩,⟨true,616798417073⟩⟩,
        ⟨⟨false,69162999107⟩,⟨false,69355041632⟩⟩, ⟨⟨true,7793481381⟩,⟨true,7765731545⟩⟩,
        ⟨⟨false,873096455⟩,⟨false,876921399⟩⟩, ⟨⟨true,98800276⟩,⟨true,98289204⟩⟩,
        ⟨⟨false,11079100⟩,⟨false,11145930⟩⟩, ⟨⟨true,1259015⟩,⟨true,1250387⟩⟩,
        ⟨⟨false,141280⟩,⟨false,142406⟩⟩, ⟨⟨true,16143⟩,⟨true,15967⟩⟩,
        ⟨⟨false,1785⟩,⟨false,1855⟩⟩, ⟨⟨true,233⟩,⟨true,180⟩⟩], [
        ⟨⟨false,5542774886006⟩,⟨false,5549462450233⟩⟩,
        ⟨⟨true,621929613747⟩,⟨true,620699338723⟩⟩,
        ⟨⟨false,69601580890⟩,⟨false,69794251133⟩⟩, ⟨⟨true,7842966279⟩,⟨true,7815105481⟩⟩,
        ⟨⟨false,878661904⟩,⟨false,882503969⟩⟩, ⟨⟨true,99430864⟩,⟨true,98917333⟩⟩,
        ⟨⟨false,11150078⟩,⟨false,11217247⟩⟩, ⟨⟨true,1267088⟩,⟨true,1258420⟩⟩,
        ⟨⟨false,142188⟩,⟨false,143324⟩⟩, ⟨⟨true,16247⟩,⟨true,16067⟩⟩,
        ⟨⟨false,1796⟩,⟨false,1865⟩⟩, ⟨⟨true,235⟩,⟨true,180⟩⟩, ⟨⟨true,3⟩,⟨false,51⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9032740688698⟩,⟨false,9043120915981⟩⟩, [
        ⟨⟨false,8981363200461⟩,⟨false,8991756427126⟩⟩,
        ⟨⟨true,957633355205⟩,⟨true,955757666576⟩⟩,
        ⟨⟨false,102301000660⟩,⟨false,102584872884⟩⟩,
        ⟨⟨true,11050745579⟩,⟨true,11011166637⟩⟩, ⟨⟨false,1191498770⟩,⟨false,1196766931⟩⟩,
        ⟨⟨true,130261660⟩,⟨true,129580502⟩⟩, ⟨⟨false,14159448⟩,⟨false,14245872⟩⟩,
        ⟨⟨true,1564981⟩,⟨true,1554104⟩⟩, ⟨⟨false,171257⟩,⟨false,172668⟩⟩,
        ⟨⟨true,19163⟩,⟨true,18912⟩⟩, ⟨⟨false,2054⟩,⟨false,2179⟩⟩, ⟨⟨true,289⟩,⟨true,183⟩⟩], [
        ⟨⟨false,9032740688698⟩,⟨false,9043120915981⟩⟩,
        ⟨⟨true,963166680582⟩,⟨true,961287827141⟩⟩,
        ⟨⟨false,102899424663⟩,⟨false,103184137220⟩⟩,
        ⟨⟨true,11115974287⟩,⟨true,11076249353⟩⟩, ⟨⟨false,1198610628⟩,⟨false,1203900771⟩⟩,
        ⟨⟨true,131045354⟩,⟨true,130361109⟩⟩, ⟨⟨false,14245484⟩,⟨false,14332326⟩⟩,
        ⟨⟨true,1574552⟩,⟨true,1563627⟩⟩, ⟨⟨false,172314⟩,⟨false,173737⟩⟩,
        ⟨⟨true,19282⟩,⟨true,19025⟩⟩, ⟨⟨false,2065⟩,⟨false,2190⟩⟩, ⟨⟨true,291⟩,⟨true,184⟩⟩,
        ⟨⟨true,19⟩,⟨false,83⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11210736001001⟩,⟨false,11223097543115⟩⟩, [
        ⟨⟨false,11151817071760⟩,⟨false,11164197100473⟩⟩,
        ⟨⟨true,1138357907276⟩,⟨true,1136146857645⟩⟩,
        ⟨⟨false,117330835252⟩,⟨false,117657109941⟩⟩,
        ⟨⟨true,12310867148⟩,⟨true,12266515366⟩⟩, ⟨⟨false,1296603203⟩,⟨false,1302376065⟩⟩,
        ⟨⟨true,139133692⟩,⟨true,138401161⟩⟩, ⟨⟨false,14901396⟩,⟨false,14992939⟩⟩,
        ⟨⟨true,1628045⟩,⟨true,1616637⟩⟩, ⟨⟨false,176520⟩,⟨false,178021⟩⟩,
        ⟨⟨true,19639⟩,⟨true,19335⟩⟩, ⟨⟨false,2067⟩,⟨false,2241⟩⟩, ⟨⟨true,321⟩,⟨true,167⟩⟩], [
        ⟨⟨false,11210736001001⟩,⟨false,11223097543115⟩⟩,
        ⟨⟨true,1144521285882⟩,⟨true,1142306912406⟩⟩,
        ⟨⟨false,117981997719⟩,⟨false,118309178698⟩⟩,
        ⟨⟨true,12380531890⟩,⟨true,12336024080⟩⟩, ⟨⟨false,1304087358⟩,⟨false,1309883438⟩⟩,
        ⟨⟨true,139948911⟩,⟨true,139213154⟩⟩, ⟨⟨false,14990080⟩,⟨false,15082062⟩⟩,
        ⟨⟨true,1637841⟩,⟨true,1626385⟩⟩, ⟨⟨false,177597⟩,⟨false,179109⟩⟩,
        ⟨⟨true,19758⟩,⟨true,19450⟩⟩, ⟨⟨false,2078⟩,⟨false,2252⟩⟩, ⟨⟨true,323⟩,⟨true,168⟩⟩,
        ⟨⟨true,35⟩,⟨false,115⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12557943672178⟩,⟨false,12571330960612⟩⟩, [
        ⟨⟨false,12495845062909⟩,⟨false,12509254335356⟩⟩,
        ⟨⟨true,1230659413570⟩,⟨true,1228277536407⟩⟩,
        ⟨⟨false,123669684136⟩,⟨false,124014776792⟩⟩,
        ⟨⟨true,12750381611⟩,⟨true,12704230983⟩⟩, ⟨⟨false,1326935734⟩,⟨false,1332868699⟩⟩,
        ⟨⟨true,141256548⟩,⟨true,140510334⟩⟩, ⟨⟨false,15048528⟩,⟨false,15141238⟩⟩,
        ⟨⟨true,1638453⟩,⟨true,1626918⟩⟩, ⟨⟨false,177220⟩,⟨false,178777⟩⟩,
        ⟨⟨true,19714⟩,⟨true,19361⟩⟩, ⟨⟨false,2051⟩,⟨false,2273⟩⟩, ⟨⟨true,353⟩,⟨true,151⟩⟩], [
        ⟨⟨false,12557943672178⟩,⟨false,12571330960612⟩⟩,
        ⟨⟨true,1237042368672⟩,⟨true,1234657158384⟩⟩,
        ⟨⟨false,124336062125⟩,⟨false,124682079482⟩⟩,
        ⟨⟨true,12821106919⟩,⟨true,12774797722⟩⟩, ⟨⟨false,1334493703⟩,⟨false,1340450151⟩⟩,
        ⟨⟨true,142076959⟩,⟨true,141327493⟩⟩, ⟨⟨false,15137577⟩,⟨false,15230728⟩⟩,
        ⟨⟨true,1648277⟩,⟨true,1636692⟩⟩, ⟨⟨false,178297⟩,⟨false,179868⟩⟩,
        ⟨⟨true,19833⟩,⟨true,19476⟩⟩, ⟨⟨false,2062⟩,⟨false,2284⟩⟩, ⟨⟨true,355⟩,⟨true,152⟩⟩,
        ⟨⟨true,51⟩,⟨false,147⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13383894113276⟩,⟨false,13397787834166⟩⟩, [
        ⟨⟨false,13320586348214⟩,⟨false,13334503975925⟩⟩,
        ⟨⟨true,1275198947241⟩,⟨true,1272731299226⟩⟩,
        ⟨⟨false,126080308795⟩,⟨false,126433313554⟩⟩,
        ⟨⟨true,12882487956⟩,⟨true,12835722567⟩⟩, ⟨⟨false,1334148734⟩,⟨false,1340125796⟩⟩,
        ⟨⟨true,141657394⟩,⟨true,140908130⟩⟩, ⟨⟨false,15070567⟩,⟨false,15163507⟩⟩,
        ⟨⟨true,1639717⟩,⟨true,1628123⟩⟩, ⟨⟨false,177266⟩,⟨false,178873⟩⟩,
        ⟨⟨true,19746⟩,⟨true,19345⟩⟩, ⟨⟨false,2035⟩,⟨false,2305⟩⟩, ⟨⟨true,385⟩,⟨true,135⟩⟩], [
        ⟨⟨false,13383894113276⟩,⟨false,13397787834166⟩⟩,
        ⟨⟨true,1281647845351⟩,⟨true,1279176876760⟩⟩,
        ⟨⟨false,126750304808⟩,⟨false,127104238785⟩⟩,
        ⟨⟨true,12953413349⟩,⟨true,12906488851⟩⟩, ⟨⟨false,1341717765⟩,⟨false,1347718358⟩⟩,
        ⟨⟨true,142478426⟩,⟨true,141725905⟩⟩, ⟨⟨false,15159647⟩,⟨false,15253032⟩⟩,
        ⟨⟨true,1649543⟩,⟨true,1637899⟩⟩, ⟨⟨false,178343⟩,⟨false,179964⟩⟩,
        ⟨⟨true,19865⟩,⟨true,19460⟩⟩, ⟨⟨false,2046⟩,⟨false,2316⟩⟩, ⟨⟨true,387⟩,⟨true,136⟩⟩,
        ⟨⟨true,67⟩,⟨false,179⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13885791883863⟩,⟨false,13899918981724⟩⟩, [
        ⟨⟨false,13822093579235⟩,⟨false,13836245490513⟩⟩,
        ⟨⟨true,1294884608563⟩,⟨true,1292374231625⟩⟩,
        ⟨⟨false,126858628012⟩,⟨false,127214706819⟩⟩,
        ⟨⟨true,12913847798⟩,⟨true,12866901830⟩⟩, ⟨⟨false,1335410620⟩,⟨false,1341397430⟩⟩,
        ⟨⟨true,141709469⟩,⟨true,140959676⟩⟩, ⟨⟨false,15072672⟩,⟨false,15165679⟩⟩,
        ⟨⟨true,1639830⟩,⟨true,1628187⟩⟩, ⟨⟨false,177250⟩,⟨false,178905⟩⟩,
        ⟨⟨true,19778⟩,⟨true,19329⟩⟩, ⟨⟨false,2019⟩,⟨false,2337⟩⟩, ⟨⟨true,417⟩,⟨true,119⟩⟩], [
        ⟨⟨false,13885791883863⟩,⟨false,13899918981724⟩⟩,
        ⟨⟨true,1301349144339⟩,⟨true,1298835453907⟩⟩,
        ⟨⟨false,127529257203⟩,⟨false,127886266167⟩⟩,
        ⟨⟨true,12984799149⟩,⟨true,12937693989⟩⟩, ⟨⟨false,1342980716⟩,⟨false,1348991068⟩⟩,
        ⟨⟨true,142530547⟩,⟨true,141777493⟩⟩, ⟨⟨false,15161754⟩,⟨false,15255206⟩⟩,
        ⟨⟨true,1649657⟩,⟨true,1637963⟩⟩, ⟨⟨false,178327⟩,⟨false,179996⟩⟩,
        ⟨⟨true,19897⟩,⟨true,19444⟩⟩, ⟨⟨false,2030⟩,⟨false,2348⟩⟩, ⟨⟨true,419⟩,⟨true,120⟩⟩,
        ⟨⟨true,83⟩,⟨false,211⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14188078122866⟩,⟨false,14202301015442⟩⟩, [
        ⟨⟨false,14124287050282⟩,⟨false,14138535097008⟩⟩,
        ⟨⟨true,1302264752105⟩,⟨true,1299732997219⟩⟩,
        ⟨⟨false,127043273864⟩,⟨false,127400388442⟩⟩,
        ⟨⟨true,12918645545⟩,⟨true,12871659420⟩⟩, ⟨⟨false,1335536023⟩,⟨false,1341524296⟩⟩,
        ⟨⟨true,141712906⟩,⟨true,140963030⟩⟩, ⟨⟨false,15072739⟩,⟨false,15165797⟩⟩,
        ⟨⟨true,1639862⟩,⟨true,1628171⟩⟩, ⟨⟨false,177234⟩,⟨false,178937⟩⟩,
        ⟨⟨true,19810⟩,⟨true,19313⟩⟩, ⟨⟨false,2003⟩,⟨false,2369⟩⟩, ⟨⟨true,449⟩,⟨true,103⟩⟩], [
        ⟨⟨false,14188078122866⟩,⟨false,14202301015442⟩⟩,
        ⟨⟨true,1308731676280⟩,⟨true,1306196609591⟩⟩,
        ⟨⟨false,127713966060⟩,⟨false,128072010939⟩⟩,
        ⟨⟨true,12989598596⟩,⟨true,12942453274⟩⟩, ⟨⟨false,1343106167⟩,⟨false,1349117980⟩⟩,
        ⟨⟨true,142533985⟩,⟨true,141780848⟩⟩, ⟨⟨false,15161821⟩,⟨false,15255324⟩⟩,
        ⟨⟨true,1649689⟩,⟨true,1637947⟩⟩, ⟨⟨false,178311⟩,⟨false,180028⟩⟩,
        ⟨⟨true,19929⟩,⟨true,19428⟩⟩, ⟨⟨false,2014⟩,⟨false,2380⟩⟩, ⟨⟨true,451⟩,⟨true,104⟩⟩,
        ⟨⟨true,99⟩,⟨false,243⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14368530796085⟩,⟨false,14382784164593⟩⟩, [
        ⟨⟨false,14304729925905⟩,⟨false,14319008518703⟩⟩,
        ⟨⟨true,1303981026107⟩,⟨true,1301438327143⟩⟩,
        ⟨⟨false,127062680762⟩,⟨false,127420030078⟩⟩,
        ⟨⟨true,12918892927⟩,⟨true,12871902392⟩⟩, ⟨⟨false,1335539221⟩,⟨false,1341527605⟩⟩,
        ⟨⟨true,141712979⟩,⟨true,140963055⟩⟩, ⟨⟨false,15072723⟩,⟨false,15165829⟩⟩,
        ⟨⟨true,1639894⟩,⟨true,1628155⟩⟩, ⟨⟨false,177218⟩,⟨false,178969⟩⟩,
        ⟨⟨true,19842⟩,⟨true,19297⟩⟩, ⟨⟨false,1987⟩,⟨false,2401⟩⟩, ⟨⟨true,481⟩,⟨true,87⟩⟩], [
        ⟨⟨false,14368530796085⟩,⟨false,14382784164593⟩⟩,
        ⟨⟨true,1310448072867⟩,⟨true,1307902062114⟩⟩,
        ⟨⟨false,127733374579⟩,⟨false,128091654207⟩⟩,
        ⟨⟨true,12989846000⟩,⟨true,12942696269⟩⟩, ⟨⟨false,1343109366⟩,⟨false,1349121291⟩⟩,
        ⟨⟨true,142534058⟩,⟨true,141780873⟩⟩, ⟨⟨false,15161805⟩,⟨false,15255356⟩⟩,
        ⟨⟨true,1649721⟩,⟨true,1637931⟩⟩, ⟨⟨false,178295⟩,⟨false,180060⟩⟩,
        ⟨⟨true,19961⟩,⟨true,19412⟩⟩, ⟨⟨false,1998⟩,⟨false,2412⟩⟩, ⟨⟨true,483⟩,⟨true,88⟩⟩,
        ⟨⟨true,115⟩,⟨false,275⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14475293607952⟩,⟨false,14489564007547⟩⟩, [
        ⟨⟨false,14411490117535⟩,⟨false,14425785769331⟩⟩,
        ⟨⟨true,1303396365697⟩,⟨true,1300847397281⟩⟩,
        ⟨⟨false,127067854695⟩,⟨false,127425281040⟩⟩,
        ⟨⟨true,12918841448⟩,⟨true,12871849787⟩⟩, ⟨⟨false,1335539752⟩,⟨false,1341528196⟩⟩,
        ⟨⟨true,141712992⟩,⟨true,140963020⟩⟩, ⟨⟨false,15072707⟩,⟨false,15165861⟩⟩,
        ⟨⟨true,1639911⟩,⟨true,1628124⟩⟩, ⟨⟨false,177202⟩,⟨false,179001⟩⟩,
        ⟨⟨true,19859⟩,⟨true,19266⟩⟩, ⟨⟨false,1971⟩,⟨false,2433⟩⟩, ⟨⟨true,498⟩,⟨true,56⟩⟩], [
        ⟨⟨false,14475293607952⟩,⟨false,14489564007547⟩⟩,
        ⟨⟨true,1309863386314⟩,⟨true,1307311106355⟩⟩,
        ⟨⟨false,127738548792⟩,⟨false,128096905451⟩⟩,
        ⟨⟨true,12989794518⟩,⟨true,12942643661⟩⟩, ⟨⟨false,1343109897⟩,⟨false,1349121882⟩⟩,
        ⟨⟨true,142534071⟩,⟨true,141780838⟩⟩, ⟨⟨false,15161789⟩,⟨false,15255388⟩⟩,
        ⟨⟨true,1649738⟩,⟨true,1637900⟩⟩, ⟨⟨false,178279⟩,⟨false,180092⟩⟩,
        ⟨⟨true,19978⟩,⟨true,19381⟩⟩, ⟨⟨false,1982⟩,⟨false,2444⟩⟩, ⟨⟨true,500⟩,⟨true,57⟩⟩,
        ⟨⟨true,131⟩,⟨false,307⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14537894724333⟩,⟨false,14552185034018⟩⟩, [
        ⟨⟨false,14474077362538⟩,⟨false,14488392996630⟩⟩,
        ⟨⟨true,1302110567373⟩,⟨true,1299557479741⟩⟩,
        ⟨⟨false,127095442573⟩,⟨false,127453027147⟩⟩,
        ⟨⟨true,12918225715⟩,⟨true,12871228813⟩⟩, ⟨⟨false,1335553962⟩,⟨false,1341542603⟩⟩,
        ⟨⟨true,141712677⟩,⟨true,140962651⟩⟩, ⟨⟨false,15072694⟩,⟨false,15165896⟩⟩,
        ⟨⟨true,1639927⟩,⟨true,1628092⟩⟩, ⟨⟨false,177186⟩,⟨false,179033⟩⟩,
        ⟨⟨true,19875⟩,⟨true,19234⟩⟩, ⟨⟨false,1955⟩,⟨false,2465⟩⟩, ⟨⟨true,514⟩,⟨true,24⟩⟩], [
        ⟨⟨false,14537894724333⟩,⟨false,14552185034018⟩⟩,
        ⟨⟨true,1308577278354⟩,⟨true,1306020880017⟩⟩,
        ⟨⟨false,127766143827⟩,⟨false,128124658713⟩⟩,
        ⟨⟨true,12989178615⟩,⟨true,12942022514⟩⟩, ⟨⟨false,1343124112⟩,⟨false,1349136290⟩⟩,
        ⟨⟨true,142533756⟩,⟨true,141780469⟩⟩, ⟨⟨false,15161776⟩,⟨false,15255423⟩⟩,
        ⟨⟨true,1649754⟩,⟨true,1637868⟩⟩, ⟨⟨false,178263⟩,⟨false,180124⟩⟩,
        ⟨⟨true,19994⟩,⟨true,19349⟩⟩, ⟨⟨false,1966⟩,⟨false,2476⟩⟩, ⟨⟨true,516⟩,⟨true,25⟩⟩,
        ⟨⟨true,147⟩,⟨false,339⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14574276593115⟩,⟨false,14588584408017⟩⟩, [
        ⟨⟨false,14510435636772⟩,⟨false,14524768849101⟩⟩,
        ⟨⟨true,1300812791151⟩,⟨true,1298256879429⟩⟩,
        ⟨⟨false,127142450744⟩,⟨false,127500218891⟩⟩,
        ⟨⟨true,12916498196⟩,⟨true,12869491733⟩⟩, ⟨⟨false,1335618312⟩,⟨false,1341607456⟩⟩,
        ⟨⟨true,141710270⟩,⟨true,140960175⟩⟩, ⟨⟨false,15072761⟩,⟨false,15166012⟩⟩,
        ⟨⟨true,1639943⟩,⟨true,1628060⟩⟩, ⟨⟨false,177170⟩,⟨false,179065⟩⟩,
        ⟨⟨true,19891⟩,⟨true,19202⟩⟩, ⟨⟨false,1939⟩,⟨false,2497⟩⟩, ⟨⟨true,530⟩,⟨false,8⟩⟩], [
        ⟨⟨false,14574276593115⟩,⟨false,14588584408017⟩⟩,
        ⟨⟨true,1307278635120⟩,⟨true,1304719413811⟩⟩,
        ⟨⟨false,127813184308⟩,⟨false,128171882775⟩⟩,
        ⟨⟨true,12987449878⟩,⟨true,12940284213⟩⟩, ⟨⟨false,1343188512⟩,⟨false,1349201192⟩⟩,
        ⟨⟨true,142531347⟩,⟨true,141777991⟩⟩, ⟨⟨false,15161843⟩,⟨false,15255539⟩⟩,
        ⟨⟨true,1649770⟩,⟨true,1637836⟩⟩, ⟨⟨false,178247⟩,⟨false,180156⟩⟩,
        ⟨⟨true,20010⟩,⟨true,19317⟩⟩, ⟨⟨false,1950⟩,⟨false,2508⟩⟩, ⟨⟨true,532⟩,⟨false,7⟩⟩,
        ⟨⟨true,163⟩,⟨false,371⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14595233576888⟩,⟨false,14609554989545⟩⟩, [
        ⟨⟨false,14531365192744⟩,⟨false,14545712059265⟩⟩,
        ⟨⟨true,1299746937408⟩,⟨true,1297189045731⟩⟩,
        ⟨⟨false,127197125920⟩,⟨false,127555068353⟩⟩,
        ⟨⟨true,12913672927⟩,⟨true,12866653853⟩⟩, ⟨⟨false,1335765340⟩,⟨false,1341755362⟩⟩,
        ⟨⟨true,141702587⟩,⟨true,140952390⟩⟩, ⟨⟨false,15073144⟩,⟨false,15166446⟩⟩,
        ⟨⟨true,1639946⟩,⟨true,1628015⟩⟩, ⟨⟨false,177154⟩,⟨false,179097⟩⟩,
        ⟨⟨true,19907⟩,⟨true,19170⟩⟩, ⟨⟨false,1923⟩,⟨false,2529⟩⟩, ⟨⟨true,546⟩,⟨false,40⟩⟩], [
        ⟨⟨false,14595233576888⟩,⟨false,14609554989545⟩⟩,
        ⟨⟨true,1306211364138⟩,⟨true,1303650163848⟩⟩,
        ⟨⟨false,127867933247⟩,⟨false,128226806038⟩⟩,
        ⟨⟨true,12984620741⟩,⟨true,12937442461⟩⟩, ⟨⟨false,1343335747⟩,⟨false,1349349301⟩⟩,
        ⟨⟨true,142523651⟩,⟨true,141770196⟩⟩, ⟨⟨false,15162226⟩,⟨false,15255973⟩⟩,
        ⟨⟨true,1649773⟩,⟨true,1637790⟩⟩, ⟨⟨false,178231⟩,⟨false,180188⟩⟩,
        ⟨⟨true,20026⟩,⟨true,19285⟩⟩, ⟨⟨false,1934⟩,⟨false,2540⟩⟩, ⟨⟨true,548⟩,⟨false,39⟩⟩,
        ⟨⟨true,179⟩,⟨false,403⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14607198596049⟩,⟨false,14621529833383⟩⟩, [
        ⟨⟨false,14543303822850⟩,⟨false,14557660550896⟩⟩,
        ⟨⟨true,1298956153783⟩,⟨true,1296396843240⟩⟩,
        ⟨⟨false,127249732801⟩,⟨false,127607825750⟩⟩,
        ⟨⟨true,12910157890⟩,⟨true,12863124996⟩⟩, ⟨⟨false,1336001219⟩,⟨false,1341992443⟩⟩,
        ⟨⟨true,141686711⟩,⟨true,140936373⟩⟩, ⟨⟨false,15074198⟩,⟨false,15167553⟩⟩,
        ⟨⟨true,1639897⟩,⟨true,1627917⟩⟩, ⟨⟨false,177138⟩,⟨false,179129⟩⟩,
        ⟨⟨true,19923⟩,⟨true,19138⟩⟩, ⟨⟨false,1907⟩,⟨false,2561⟩⟩, ⟨⟨true,562⟩,⟨false,72⟩⟩], [
        ⟨⟨false,14607198596049⟩,⟨false,14621529833383⟩⟩,
        ⟨⟨true,1305418817226⟩,⟨true,1302856198715⟩⟩,
        ⟨⟨false,127920658459⟩,⟨false,128279681855⟩⟩,
        ⟨⟨true,12981097731⟩,⟨true,12933905615⟩⟩, ⟨⟨false,1343572165⟩,⟨false,1349586922⟩⟩,
        ⟨⟨true,142507737⟩,⟨true,141754142⟩⟩, ⟨⟨false,15163282⟩,⟨false,15257082⟩⟩,
        ⟨⟨true,1649724⟩,⟨true,1637692⟩⟩, ⟨⟨false,178215⟩,⟨false,180220⟩⟩,
        ⟨⟨true,20042⟩,⟨true,19253⟩⟩, ⟨⟨false,1918⟩,⟨false,2572⟩⟩, ⟨⟨true,564⟩,⟨false,71⟩⟩,
        ⟨⟨true,195⟩,⟨false,435⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14613969378589⟩,⟨false,14628307373041⟩⟩, [
        ⟨⟨false,14550051978924⟩,⟨false,14564415484593⟩⟩,
        ⟨⟨true,1298405311490⟩,⟨true,1295844989072⟩⟩,
        ⟨⟨false,127294827519⟩,⟨false,127653043006⟩⟩,
        ⟨⟨true,12906455503⟩,⟨true,12859409094⟩⟩, ⟨⟨false,1336306073⟩,⟨false,1342298713⟩⟩,
        ⟨⟨true,141661559⟩,⟨true,140911035⟩⟩, ⟨⟨false,15076259⟩,⟨false,15169674⟩⟩,
        ⟨⟨true,1639748⟩,⟨true,1627717⟩⟩, ⟨⟨false,177128⟩,⟨false,179167⟩⟩,
        ⟨⟨true,19939⟩,⟨true,19106⟩⟩, ⟨⟨false,1891⟩,⟨false,2593⟩⟩, ⟨⟨true,578⟩,⟨false,104⟩⟩], [
        ⟨⟨false,14613969378589⟩,⟨false,14628307373041⟩⟩,
        ⟨⟨true,1304866117173⟩,⟨true,1302302486847⟩⟩,
        ⟨⟨false,127965906147⟩,⟨false,128325052229⟩⟩,
        ⟨⟨true,12977382709⟩,⟨true,12930177057⟩⟩, ⟨⟨false,1343878066⟩,⟨false,1349894241⟩⟩,
        ⟨⟨true,142482497⟩,⟨true,141728720⟩⟩, ⟨⟨false,15165351⟩,⟨false,15259210⟩⟩,
        ⟨⟨true,1649573⟩,⟨true,1637492⟩⟩, ⟨⟨false,178205⟩,⟨false,180258⟩⟩,
        ⟨⟨true,20058⟩,⟨true,19221⟩⟩, ⟨⟨false,1902⟩,⟨false,2604⟩⟩, ⟨⟨true,580⟩,⟨false,103⟩⟩,
        ⟨⟨true,211⟩,⟨false,467⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14617766943248⟩,⟨false,14632109416698⟩⟩, [
        ⟨⟨false,14553831617731⟩,⟨false,14568199611601⟩⟩,
        ⟨⟨true,1298038312712⟩,⟨true,1295477282044⟩⟩,
        ⟨⟨false,127330536659⟩,⟨false,127688848203⟩⟩,
        ⟨⟨true,12902973842⟩,⟨true,12855915184⟩⟩, ⟨⟨false,1336646238⟩,⟨false,1342640378⟩⟩,
        ⟨⟨true,141628276⟩,⟨true,140877534⟩⟩, ⟨⟨false,15079503⟩,⟨false,15172986⟩⟩,
        ⟨⟨true,1639450⟩,⟨true,1627369⟩⟩, ⟨⟨false,177135⟩,⟨false,179223⟩⟩,
        ⟨⟨true,19955⟩,⟨true,19074⟩⟩, ⟨⟨false,1875⟩,⟨false,2625⟩⟩, ⟨⟨true,594⟩,⟨false,136⟩⟩], [
        ⟨⟨false,14617766943248⟩,⟨false,14632109416698⟩⟩,
        ⟨⟨true,1304497370552⟩,⟨true,1301933031519⟩⟩,
        ⟨⟨false,128001786060⟩,⟨false,128361028388⟩⟩,
        ⟨⟨true,12973884330⟩,⟨true,12926666391⟩⟩, ⟨⟨false,1344219870⟩,⟨false,1350237551⟩⟩,
        ⟨⟨true,142449051⟩,⟨true,141695057⟩⟩, ⟨⟨false,15168611⟩,⟨false,15262537⟩⟩,
        ⟨⟨true,1649274⟩,⟨true,1637143⟩⟩, ⟨⟨false,178213⟩,⟨false,180314⟩⟩,
        ⟨⟨true,20074⟩,⟨true,19189⟩⟩, ⟨⟨false,1886⟩,⟨false,2636⟩⟩, ⟨⟨true,596⟩,⟨false,135⟩⟩,
        ⟨⟨true,227⟩,⟨false,499⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14619878060387⟩,⟨false,14634223416553⟩⟩, [
        ⟨⟨false,14555929342377⟩,⟨false,14570300221301⟩⟩,
        ⟨⟨true,1297802009042⟩,⟨true,1295240493204⟩⟩,
        ⟨⟨false,127357197147⟩,⟨false,127715581859⟩⟩,
        ⟨⟨true,12899961268⟩,⟨true,12852892134⟩⟩, ⟨⟨false,1336987169⟩,⟨false,1342982778⟩⟩,
        ⟨⟨true,141589650⟩,⟨true,140838670⟩⟩, ⟨⟨false,15083865⟩,⟨false,15177423⟩⟩,
        ⟨⟨true,1638976⟩,⟨true,1626843⟩⟩, ⟨⟨false,177168⟩,⟨false,179304⟩⟩,
        ⟨⟨true,19971⟩,⟨true,19042⟩⟩, ⟨⟨false,1859⟩,⟨false,2657⟩⟩, ⟨⟨true,610⟩,⟨false,168⟩⟩], [
        ⟨⟨false,14619878060387⟩,⟨false,14634223416553⟩⟩,
        ⟨⟨true,1304259553523⟩,⟨true,1301694728524⟩⟩,
        ⟨⟨false,128028617825⟩,⟨false,128387933535⟩⟩,
        ⟨⟨true,12970852342⟩,⟨true,12923623887⟩⟩, ⟨⟨false,1344563007⟩,⟨false,1350582163⟩⟩,
        ⟨⟨true,142410176⟩,⟨true,141655945⟩⟩, ⟨⟨false,15173002⟩,⟨false,15267004⟩⟩,
        ⟨⟨true,1648796⟩,⟨true,1636613⟩⟩, ⟨⟨false,178246⟩,⟨false,180395⟩⟩,
        ⟨⟨true,20090⟩,⟨true,19157⟩⟩, ⟨⟨false,1870⟩,⟨false,2668⟩⟩, ⟨⟨true,612⟩,⟨false,167⟩⟩,
        ⟨⟨true,243⟩,⟨false,531⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,451585132837⟩,⟨true,441768064732⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,451585132837⟩,⟨true,441768064732⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z33B0
