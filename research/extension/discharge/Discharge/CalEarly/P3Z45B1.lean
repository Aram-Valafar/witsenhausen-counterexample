import Discharge.CalEarly.P3Z45D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z45B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z45D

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

private def midA : Iv := ⟨⟨false,22519843313934⟩,⟨false,22521880853995⟩⟩
private def halfA : Iv := ⟨⟨false,4009979455282⟩,⟨false,4010042594779⟩⟩
private def midB : Iv := ⟨⟨false,30650938998816⟩,⟨false,30651989338595⟩⟩
private def halfB : Iv := ⟨⟨false,4120065889821⟩,⟨false,4121116229600⟩⟩
private def midDiff : Iv := ⟨⟨true,8131095684885⟩,⟨true,8130108484598⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136443275651⟩,⟨true,4136390848565⟩⟩,
    ⟨⟨false,131973362603⟩,⟨false,131974283777⟩⟩, ⟨⟨false,1172392974⟩,⟨false,1172483775⟩⟩,
    ⟨⟨true,13622272⟩,⟨true,13622149⟩⟩, ⟨⟨true,1040802⟩,⟨true,1040710⟩⟩,
    ⟨⟨false,10953⟩,⟨false,10957⟩⟩, ⟨⟨false,1346⟩,⟨false,1350⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136390043514⟩,⟨false,4136444116611⟩⟩,
    ⟨⟨false,130990238844⟩,⟨false,131026230599⟩⟩, ⟨⟨false,1440440254⟩,⟨false,1441107498⟩⟩,
    ⟨⟨true,12140918⟩,⟨true,12128551⟩⟩, ⟨⟨true,1278442⟩,⟨true,1277196⟩⟩,
    ⟨⟨false,5216⟩,⟨false,5237⟩⟩, ⟨⟨false,1938⟩,⟨false,1946⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1797570176220⟩,⟨false,1798159418967⟩⟩, [
        ⟨⟨false,1786289611401⟩,⟨false,1786884182932⟩⟩,
        ⟨⟨true,200367104826⟩,⟨true,200208387668⟩⟩,
        ⟨⟨false,22470333373⟩,⟨false,22498710297⟩⟩, ⟨⟨true,2529793805⟩,⟨true,2525391380⟩⟩,
        ⟨⟨false,284206459⟩,⟨false,284841420⟩⟩, ⟨⟨true,32114793⟩,⟨true,32027160⟩⟩,
        ⟨⟨false,3613876⟩,⟨false,3625643⟩⟩, ⟨⟨true,409872⟩,⟨true,408299⟩⟩,
        ⟨⟨false,46176⟩,⟨false,46407⟩⟩, ⟨⟨true,5281⟩,⟨true,5208⟩⟩,
        ⟨⟨false,570⟩,⟨false,622⟩⟩, ⟨⟨true,92⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1797570176220⟩,⟨false,1798159418967⟩⟩,
        ⟨⟨true,201634923410⟩,⟨true,201476195679⟩⟩,
        ⟨⟨false,22613013093⟩,⟨false,22641461244⟩⟩, ⟨⟨true,2545888571⟩,⟨true,2541470062⟩⟩,
        ⟨⟨false,286020771⟩,⟨false,286658466⟩⟩, ⟨⟨true,32320205⟩,⟨true,32232146⟩⟩,
        ⟨⟨false,3637065⟩,⟨false,3648895⟩⟩, ⟨⟨true,412507⟩,⟨true,410924⟩⟩,
        ⟨⟨false,46473⟩,⟨false,46708⟩⟩, ⟨⟨true,5315⟩,⟨true,5242⟩⟩,
        ⟨⟨false,574⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3109312065107⟩,⟨false,3110281538249⟩⟩, [
        ⟨⟨false,3091785580637⟩,⟨false,3092764273123⟩⟩,
        ⟨⟨true,327841471944⟩,⟨true,327578044533⟩⟩,
        ⟨⟨false,34919816143⟩,⟨false,34965165362⟩⟩, ⟨⟨true,3751186874⟩,⟨true,3744446339⟩⟩,
        ⟨⟨false,403790174⟩,⟨false,404722473⟩⟩, ⟨⟨true,43902176⟩,⟨true,43778456⟩⟩,
        ⟨⟨false,4770647⟩,⟨false,4786683⟩⟩, ⟨⟨true,524443⟩,⟨true,522348⟩⟩,
        ⟨⟨false,57421⟩,⟨false,57751⟩⟩, ⟨⟨true,6426⟩,⟨true,6300⟩⟩,
        ⟨⟨false,658⟩,⟨false,759⟩⟩, ⟨⟨true,128⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3109312065107⟩,⟨false,3110281538249⟩⟩,
        ⟨⟨true,329720855246⟩,⟨true,329457458486⟩⟩,
        ⟨⟨false,35122492078⟩,⟨false,35167942600⟩⟩, ⟨⟨true,3773183812⟩,⟨true,3766420806⟩⟩,
        ⟨⟨false,406184865⟩,⟨false,407120872⟩⟩, ⟨⟨true,44164952⟩,⟨true,44040669⟩⟩,
        ⟨⟨false,4799486⟩,⟨false,4815609⟩⟩, ⟨⟨true,527640⟩,⟨true,525531⟩⟩,
        ⟨⟨false,57773⟩,⟨false,58105⟩⟩, ⟨⟨true,6465⟩,⟨true,6338⟩⟩,
        ⟨⟨false,662⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4058610981186⟩,⟨false,4059819659416⟩⟩, [
        ⟨⟨false,4037809795441⟩,⟨false,4039030354540⟩⟩,
        ⟨⟨true,406409595541⟩,⟨true,406077405173⟩⟩,
        ⟨⟨false,41450199858⟩,⟨false,41505438583⟩⟩, ⟨⟨true,4297003637⟩,⟨true,4289080627⟩⟩,
        ⟨⟨false,449325332⟩,⟨false,450387262⟩⟩, ⟨⟨true,47732015⟩,⟨true,47594750⟩⟩,
        ⟨⟨false,5091238⟩,⟨false,5108670⟩⟩, ⟨⟨true,551589⟩,⟨true,549330⟩⟩,
        ⟨⟨false,59676⟩,⟨false,60065⟩⟩, ⟨⟨true,6644⟩,⟨true,6469⟩⟩,
        ⟨⟨false,650⟩,⟨false,800⟩⟩, ⟨⟨true,160⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4058610981186⟩,⟨false,4059819659416⟩⟩,
        ⟨⟨true,408562048877⟩,⟨true,408229931257⟩⟩,
        ⟨⟨false,41675710008⟩,⟨false,41731061963⟩⟩, ⟨⟨true,4320916655⟩,⟨true,4312968850⟩⟩,
        ⟨⟨false,451880794⟩,⟨false,452946748⟩⟩, ⟨⟨true,48008364⟩,⟨true,47870503⟩⟩,
        ⟨⟨false,5121219⟩,⟨false,5138741⟩⟩, ⟨⟨true,554885⟩,⟨true,552610⟩⟩,
        ⟨⟨false,60037⟩,⟨false,60428⟩⟩, ⟨⟨true,6685⟩,⟨true,6507⟩⟩,
        ⟨⟨false,654⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4739928640959⟩,⟨false,4741283217677⟩⟩, [
        ⟨⟨false,4717530802931⟩,⟨false,4718898964874⟩⟩,
        ⟨⟨true,452895137178⟩,⟨true,452517866545⟩⟩,
        ⟨⟨false,44635216732⟩,⟨false,44696029885⟩⟩, ⟨⟨true,4516817008⟩,⟨true,4508333594⟩⟩,
        ⟨⟨false,464473502⟩,⟨false,465586787⟩⟩, ⟨⟨true,48786795⟩,⟨true,48645037⟩⟩,
        ⟨⟨false,5164297⟩,⟨false,5182134⟩⟩, ⟨⟨true,556743⟩,⟨true,554411⟩⟩,
        ⟨⟨false,60008⟩,⟨false,60449⟩⟩, ⟨⟨true,6693⟩,⟨true,6470⟩⟩,
        ⟨⟨false,634⟩,⟨false,832⟩⟩, ⟨⟨true,192⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4739928640959⟩,⟨false,4741283217677⟩⟩,
        ⟨⟨true,455157474562⟩,⟨true,454780304961⟩⟩,
        ⟨⟨false,44868320769⟩,⟨false,44929251537⟩⟩, ⟨⟨true,4541257307⟩,⟨true,4532748347⟩⟩,
        ⟨⟨false,467065600⟩,⟨false,468182986⟩⟩, ⟨⟨true,49065708⟩,⟨true,48923346⟩⟩,
        ⟨⟨false,5194454⟩,⟨false,5212386⟩⟩, ⟨⟨true,560050⟩,⟨true,557699⟩⟩,
        ⟨⟨false,60371⟩,⟨false,60814⟩⟩, ⟨⟨true,6734⟩,⟨true,6508⟩⟩,
        ⟨⟨false,638⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5224869044787⟩,⟨false,5226309140459⟩⟩, [
        ⟨⟨false,5201769533599⟩,⟨false,5203224222551⟩⟩,
        ⟨⟨true,478879196414⟩,⟨true,478472350485⟩⟩,
        ⟨⟨false,46035018159⟩,⟨false,46098827183⟩⟩, ⟨⟨true,4593011782⟩,⟨true,4584286735⟩⟩,
        ⟨⟨false,468618814⟩,⟨false,469749801⟩⟩, ⟨⟨true,49015549⟩,⟨true,48872530⟩⟩,
        ⟨⟨false,5176832⟩,⟨false,5194785⟩⟩, ⟨⟨true,557467⟩,⟨true,555083⟩⟩,
        ⟨⟨false,60023⟩,⟨false,60512⟩⟩, ⟨⟨true,6725⟩,⟨true,6454⟩⟩,
        ⟨⟨false,618⟩,⟨false,864⟩⟩, ⟨⟨true,224⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5224869044787⟩,⟨false,5226309140459⟩⟩,
        ⟨⟨true,481179591948⟩,⟨true,480772861699⟩⟩,
        ⟨⟨false,46270200119⟩,⟨false,46334128219⟩⟩, ⟨⟨true,4617566336⟩,⟨true,4608815532⟩⟩,
        ⟨⟨false,471217205⟩,⟨false,472352310⟩⟩, ⟨⟨true,49294809⟩,⟨true,49151188⟩⟩,
        ⟨⟨false,5207010⟩,⟨false,5225057⟩⟩, ⟨⟨true,560776⟩,⟨true,558372⟩⟩,
        ⟨⟨false,60386⟩,⟨false,60877⟩⟩, ⟨⟨true,6766⟩,⟨true,6492⟩⟩,
        ⟨⟨false,622⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5567178705213⟩,⟨false,5568666246338⟩⟩, [
        ⟨⟨false,5543817815104⟩,⟨false,5545320483194⟩⟩,
        ⟨⟨true,492172091876⟩,⟨true,491745766083⟩⟩,
        ⟨⟨false,46556287819⟩,⟨false,46621589036⟩⟩, ⟨⟨true,4613806332⟩,⟨true,4604991704⟩⟩,
        ⟨⟨false,469450028⟩,⟨false,470585915⟩⟩, ⟨⟨true,49049518⟩,⟨true,48906218⟩⟩,
        ⟨⟨false,5178189⟩,⟨false,5196200⟩⟩, ⟨⟨true,557548⟩,⟨true,555115⟩⟩,
        ⟨⟨false,60007⟩,⟨false,60544⟩⟩, ⟨⟨true,6757⟩,⟨true,6438⟩⟩,
        ⟨⟨false,602⟩,⟨false,896⟩⟩, ⟨⟨true,256⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5567178705213⟩,⟨false,5568666246338⟩⟩,
        ⟨⟨true,494482863676⟩,⟨true,494056659219⟩⟩,
        ⟨⟨false,46791886573⟩,⟨false,46857307288⟩⟩, ⟨⟨true,4638377829⟩,⟨true,4629537403⟩⟩,
        ⟨⟨false,472049114⟩,⟨false,473189119⟩⟩, ⟨⟨true,49328809⟩,⟨true,49184905⟩⟩,
        ⟨⟨false,5208369⟩,⟨false,5226474⟩⟩, ⟨⟨true,560857⟩,⟨true,558404⟩⟩,
        ⟨⟨false,60370⟩,⟨false,60909⟩⟩, ⟨⟨true,6798⟩,⟨true,6476⟩⟩,
        ⟨⟨false,606⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5806809154992⟩,⟨false,5808320876103⟩⟩, [
        ⟨⟨false,5783377115786⟩,⟨false,5784904195608⟩⟩,
        ⟨⟨true,497921196563⟩,⟨true,497481946115⟩⟩,
        ⟨⟨false,46698009754⟩,⟨false,46763952950⟩⟩, ⟨⟨true,4617431690⟩,⟨true,4608592076⟩⟩,
        ⟨⟨false,469543710⟩,⟨false,470680516⟩⟩, ⟨⟨true,49052056⟩,⟨true,48908687⟩⟩,
        ⟨⟨false,5178232⟩,⟨false,5196291⟩⟩, ⟨⟨true,557580⟩,⟨true,555099⟩⟩,
        ⟨⟨false,59991⟩,⟨false,60576⟩⟩, ⟨⟨true,6789⟩,⟨true,6422⟩⟩,
        ⟨⟨false,586⟩,⟨false,928⟩⟩, ⟨⟨true,288⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5806809154992⟩,⟨false,5808320876103⟩⟩,
        ⟨⟨true,500233774466⟩,⟨true,499794646624⟩⟩,
        ⟨⟨false,46933655540⟩,⟨false,46999718327⟩⟩, ⟨⟨true,4642004441⟩,⟨true,4633139023⟩⟩,
        ⟨⟨false,472142832⟩,⟨false,473283755⟩⟩, ⟨⟨true,49331349⟩,⟨true,49187375⟩⟩,
        ⟨⟨false,5208412⟩,⟨false,5226565⟩⟩, ⟨⟨true,560889⟩,⟨true,558388⟩⟩,
        ⟨⟨false,60354⟩,⟨false,60941⟩⟩, ⟨⟨true,6830⟩,⟨true,6460⟩⟩,
        ⟨⟨false,590⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5973172219134⟩,⟨false,5974694463281⟩⟩, [
        ⟨⟨false,5949731814627⟩,⟨false,5951269472058⟩⟩,
        ⟨⟨true,499429738452⟩,⟨true,498981823412⟩⟩,
        ⟨⟨false,46714594526⟩,⟨false,46780718938⟩⟩, ⟨⟨true,4617638016⟩,⟨true,4608795062⟩⟩,
        ⟨⟨false,469546324⟩,⟨false,470683225⟩⟩, ⟨⟨true,49052119⟩,⟨true,48908702⟩⟩,
        ⟨⟨false,5178216⟩,⟨false,5196323⟩⟩, ⟨⟨true,557612⟩,⟨true,555083⟩⟩,
        ⟨⟨false,59975⟩,⟨false,60608⟩⟩, ⟨⟨true,6821⟩,⟨true,6406⟩⟩,
        ⟨⟨false,570⟩,⟨false,960⟩⟩, ⟨⟨true,320⟩,⟨false,66⟩⟩], [
        ⟨⟨false,5973172219134⟩,⟨false,5974694463281⟩⟩,
        ⟨⟨true,501742418692⟩,⟨true,501294626247⟩⟩,
        ⟨⟨false,46950241634⟩,⟨false,47016485652⟩⟩, ⟨⟨true,4642210786⟩,⟨true,4633342026⟩⟩,
        ⟨⟨false,472145447⟩,⟨false,473286464⟩⟩, ⟨⟨true,49331412⟩,⟨true,49187390⟩⟩,
        ⟨⟨false,5208396⟩,⟨false,5226597⟩⟩, ⟨⟨true,560921⟩,⟨true,558372⟩⟩,
        ⟨⟨false,60338⟩,⟨false,60973⟩⟩, ⟨⟨true,6862⟩,⟨true,6444⟩⟩,
        ⟨⟨false,574⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6087711853435⟩,⟨false,6089241300792⟩⟩, [
        ⟨⟨false,6064268337518⟩,⟨false,6065813225615⟩⟩,
        ⟨⟨true,498750740252⟩,⟨true,498296930846⟩⟩,
        ⟨⟨false,46720750089⟩,⟨false,46786953798⟩⟩, ⟨⟨true,4617575083⟩,⟨true,4608730926⟩⟩,
        ⟨⟨false,469546995⟩,⟨false,470683957⟩⟩, ⟨⟨true,49052132⟩,⟨true,48908667⟩⟩,
        ⟨⟨false,5178200⟩,⟨false,5196355⟩⟩, ⟨⟨true,557629⟩,⟨true,555052⟩⟩,
        ⟨⟨false,59959⟩,⟨false,60640⟩⟩, ⟨⟨true,6838⟩,⟨true,6375⟩⟩,
        ⟨⟨false,554⟩,⟨false,992⟩⟩, ⟨⟨true,337⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6087711853435⟩,⟨false,6089241300792⟩⟩,
        ⟨⟨true,501063388587⟩,⟨true,500609702051⟩⟩,
        ⟨⟨false,46956397546⟩,⟨false,47022720860⟩⟩, ⟨⟨true,4642147848⟩,⟨true,4633277887⟩⟩,
        ⟨⟨false,472146118⟩,⟨false,473287196⟩⟩, ⟨⟨true,49331425⟩,⟨true,49187355⟩⟩,
        ⟨⟨false,5208380⟩,⟨false,5226629⟩⟩, ⟨⟨true,560938⟩,⟨true,558341⟩⟩,
        ⟨⟨false,60322⟩,⟨false,61005⟩⟩, ⟨⟨true,6879⟩,⟨true,6413⟩⟩,
        ⟨⟨false,558⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6165917397596⟩,⟨false,6167455048292⟩⟩, [
        ⟨⟨false,6142455838086⟩,⟨false,6144009007118⟩⟩,
        ⟨⟨true,497109507100⟩,⟨true,496651622972⟩⟩,
        ⟨⟨false,46756673699⟩,⟨false,46823039741⟩⟩, ⟨⟨true,4616758595⟩,⟨true,4607908767⟩⟩,
        ⟨⟨false,469566164⟩,⟨false,470703331⟩⟩, ⟨⟨true,49051691⟩,⟨true,48908175⟩⟩,
        ⟨⟨false,5178190⟩,⟨false,5196393⟩⟩, ⟨⟨true,557645⟩,⟨true,555020⟩⟩,
        ⟨⟨false,59943⟩,⟨false,60672⟩⟩, ⟨⟨true,6854⟩,⟨true,6343⟩⟩,
        ⟨⟨false,538⟩,⟨false,1024⟩⟩, ⟨⟨true,353⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6165917397596⟩,⟨false,6167455048292⟩⟩,
        ⟨⟨true,499421745200⟩,⟨true,498963984974⟩⟩,
        ⟨⟨false,46992330794⟩,⟨false,47058816440⟩⟩, ⟨⟨true,4641331128⟩,⟨true,4632455492⟩⟩,
        ⟨⟨false,472165293⟩,⟨false,473306578⟩⟩, ⟨⟨true,49330983⟩,⟨true,49186863⟩⟩,
        ⟨⟨false,5208370⟩,⟨false,5226667⟩⟩, ⟨⟨true,560954⟩,⟨true,558309⟩⟩,
        ⟨⟨false,60306⟩,⟨false,61037⟩⟩, ⟨⟨true,6895⟩,⟨true,6381⟩⟩,
        ⟨⟨false,542⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6218872924494⟩,⟨false,6220418370817⟩⟩, [
        ⟨⟨false,6195376236032⟩,⟨false,6196937291074⟩⟩,
        ⟨⟨true,495198037680⟩,⟨true,494737299283⟩⟩,
        ⟨⟨false,46826719072⟩,⟨false,46893280255⟩⟩, ⟨⟨true,4614155541⟩,⟨true,4605295071⟩⟩,
        ⟨⟨false,469664183⟩,⟨false,470801930⟩⟩, ⟨⟨true,49047973⟩,⟨true,48904386⟩⟩,
        ⟨⟨false,5178311⟩,⟨false,5196562⟩⟩, ⟨⟨true,557661⟩,⟨true,554988⟩⟩,
        ⟨⟨false,59927⟩,⟨false,60704⟩⟩, ⟨⟨true,6870⟩,⟨true,6311⟩⟩,
        ⟨⟨false,522⟩,⟨false,1056⟩⟩, ⟨⟨true,369⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6218872924494⟩,⟨false,6220418370817⟩⟩,
        ⟨⟨true,497508970299⟩,⟨true,497048357459⟩⟩,
        ⟨⟨false,47062425344⟩,⟨false,47129106124⟩⟩, ⟨⟨true,4638726198⟩,⟨true,4629839920⟩⟩,
        ⟨⟨false,472263384⟩,⟨false,473405251⟩⟩, ⟨⟨true,49327263⟩,⟨true,49183071⟩⟩,
        ⟨⟨false,5208491⟩,⟨false,5226836⟩⟩, ⟨⟨true,560970⟩,⟨true,558277⟩⟩,
        ⟨⟨false,60290⟩,⟨false,61069⟩⟩, ⟨⟨true,6911⟩,⟨true,6349⟩⟩,
        ⟨⟨false,526⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6254434176700⟩,⟨false,6255986373876⟩⟩, [
        ⟨⟨false,6230890271526⟩,⟨false,6232458160926⟩⟩,
        ⟨⟨true,493375680613⟩,⟨true,492912919990⟩⟩,
        ⟨⟨false,46920907608⟩,⟨false,46987662749⟩⟩, ⟨⟨true,4609252305⟩,⟨true,4600377352⟩⟩,
        ⟨⟨false,469921215⟩,⟨false,471059989⟩⟩, ⟨⟨true,49034429⟩,⟨true,48890730⟩⟩,
        ⟨⟨false,5179008⟩,⟨false,5197311⟩⟩, ⟨⟨true,557646⟩,⟨true,554925⟩⟩,
        ⟨⟨false,59911⟩,⟨false,60736⟩⟩, ⟨⟨true,6886⟩,⟨true,6279⟩⟩,
        ⟨⟨false,506⟩,⟨false,1088⟩⟩, ⟨⟨true,385⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6254434176700⟩,⟨false,6255986373876⟩⟩,
        ⟨⟨true,495684155340⟩,⟨true,495221522189⟩⟩,
        ⟨⟨false,47156742742⟩,⟨false,47223617483⟩⟩, ⟨⟨true,4633816158⟩,⟨true,4624915392⟩⟩,
        ⟨⟨false,472520778⟩,⟨false,473663675⟩⟩, ⟨⟨true,49313698⟩,⟨true,49169394⟩⟩,
        ⟨⟨false,5209188⟩,⟨false,5227585⟩⟩, ⟨⟨true,560955⟩,⟨true,558214⟩⟩,
        ⟨⟨false,60274⟩,⟨false,61101⟩⟩, ⟨⟨true,6927⟩,⟨true,6317⟩⟩,
        ⟨⟨false,510⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6278117072085⟩,⟨false,6279674782014⟩⟩, [
        ⟨⟨false,6254520440563⟩,⟨false,6256093911050⟩⟩,
        ⟨⟨true,491802566003⟩,⟨true,491338360357⟩⟩,
        ⟨⟨false,47026084969⟩,⟨false,47093015442⟩⟩, ⟨⟨true,4602189656⟩,⟨true,4593297880⟩⟩,
        ⟨⟨false,470397495⟩,⟨false,471537765⟩⟩, ⟨⟨true,49002195⟩,⟨true,48858329⟩⟩,
        ⟨⟨false,5181176⟩,⟨false,5199538⟩⟩, ⟨⟨true,557519⟩,⟨true,554750⟩⟩,
        ⟨⟨false,59897⟩,⟨false,60770⟩⟩, ⟨⟨true,6902⟩,⟨true,6247⟩⟩,
        ⟨⟨false,490⟩,⟨false,1120⟩⟩, ⟨⟨true,401⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6278117072085⟩,⟨false,6279674782014⟩⟩,
        ⟨⟨true,494107500255⟩,⟨true,493643423891⟩⟩,
        ⟨⟨false,47262158871⟩,⟨false,47329208988⟩⟩, ⟨⟨true,4626737339⟩,⟨true,4617819736⟩⟩,
        ⟨⟨false,472998157⟩,⟨false,474142555⟩⟩, ⟨⟨true,49281389⟩,⟨true,49136916⟩⟩,
        ⟨⟨false,5211365⟩,⟨false,5229816⟩⟩, ⟨⟨true,560828⟩,⟨true,558039⟩⟩,
        ⟨⟨false,60260⟩,⟨false,61135⟩⟩, ⟨⟨true,6943⟩,⟨true,6285⟩⟩,
        ⟨⟨false,494⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6293758793493⟩,⟨false,6295320820864⟩⟩, [
        ⟨⟨false,6270109584137⟩,⟨false,6271687423443⟩⟩,
        ⟨⟨true,490525902566⟩,⟨true,490060649187⟩⟩,
        ⟨⟨false,47130935498⟩,⟨false,47198015950⟩⟩, ⟨⟨true,4593553471⟩,⟨true,4584644194⟩⟩,
        ⟨⟨false,471110874⟩,⟨false,472253021⟩⟩, ⟨⟨true,48943122⟩,⟨true,48799021⟩⟩,
        ⟨⟨false,5186063⟩,⟨false,5204490⟩⟩, ⟨⟨true,557133⟩,⟨true,554314⟩⟩,
        ⟨⟨false,59907⟩,⟨false,60829⟩⟩, ⟨⟨true,6918⟩,⟨true,6215⟩⟩,
        ⟨⟨false,474⟩,⟨false,1152⟩⟩, ⟨⟨true,417⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6293758793493⟩,⟨false,6295320820864⟩⟩,
        ⟨⟨true,492826506105⟩,⟨true,492361383684⟩⟩,
        ⟨⟨false,47367367134⟩,⟨false,47434567315⟩⟩, ⟨⟨true,4618071517⟩,⟨true,4609136393⟩⟩,
        ⟨⟨false,473713997⟩,⟨false,474860276⟩⟩, ⟨⟨true,49222110⟩,⟨true,49077402⟩⟩,
        ⟨⟨false,5216266⟩,⟨false,5234782⟩⟩, ⟨⟨true,560440⟩,⟨true,557602⟩⟩,
        ⟨⟨false,60270⟩,⟨false,61194⟩⟩, ⟨⟨true,6959⟩,⟨true,6253⟩⟩,
        ⟨⟨false,478⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6304004131583⟩,⟨false,6305569433139⟩⟩, [
        ⟨⟨false,6280306411556⟩,⟨false,6281887561104⟩⟩,
        ⟨⟨true,489533966866⟩,⟨true,489067940116⟩⟩,
        ⟨⟨false,47227627191⟩,⟨false,47294831343⟩⟩, ⟨⟨true,4584108736⟩,⟨true,4575182547⟩⟩,
        ⟨⟨false,472035331⟩,⟨false,473179603⟩⟩, ⟨⟨true,48852469⟩,⟨true,48708073⟩⟩,
        ⟨⟨false,5194951⟩,⟨false,5213454⟩⟩, ⟨⟨true,556279⟩,⟨true,553411⟩⟩,
        ⟨⟨false,59969⟩,⟨false,60940⟩⟩, ⟨⟨true,6934⟩,⟨true,6183⟩⟩,
        ⟨⟨false,458⟩,⟨false,1184⟩⟩, ⟨⟨true,433⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6304004131583⟩,⟨false,6305569433139⟩⟩,
        ⟨⟨true,491829831831⟩,⟨true,491363937265⟩⟩,
        ⟨⟨false,47464522639⟩,⟨false,47531846651⟩⟩, ⟨⟨true,4608581287⟩,⟨true,4599629223⟩⟩,
        ⟨⟨false,474642924⟩,⟨false,475791336⟩⟩, ⟨⟨true,49131019⟩,⟨true,48986012⟩⟩,
        ⟨⟨false,5225198⟩,⟨false,5243790⟩⟩, ⟨⟨true,559583⟩,⟨true,556694⟩⟩,
        ⟨⟨false,60333⟩,⟨false,61305⟩⟩, ⟨⟨true,6975⟩,⟨true,6221⟩⟩,
        ⟨⟨false,462⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6310659315150⟩,⟨false,6312227035514⟩⟩, [
        ⟨⟨false,6286919343342⟩,⟨false,6288502935342⟩⟩,
        ⟨⟨true,488788521347⟩,⟨true,488321926265⟩⟩,
        ⟨⟨false,47311787209⟩,⟨false,47379090623⟩⟩, ⟨⟨true,4574592548⟩,⟨true,4565650869⟩⟩,
        ⟨⟨false,473113011⟩,⟨false,474259544⟩⟩, ⟨⟨true,48730254⟩,⟨true,48585512⟩⟩,
        ⟨⟨false,5208813⟩,⟨false,5227402⟩⟩, ⟨⟨true,554723⟩,⟨true,551803⟩⟩,
        ⟨⟨false,60125⟩,⟨false,61144⟩⟩, ⟨⟨true,6937⟩,⟨true,6138⟩⟩,
        ⟨⟨false,442⟩,⟨false,1216⟩⟩, ⟨⟨true,449⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6310659315150⟩,⟨false,6312227035514⟩⟩,
        ⟨⟨true,491079608674⟩,⟨true,490613146459⟩⟩,
        ⟨⟨false,47549223711⟩,⟨false,47616647170⟩⟩, ⟨⟨true,4599003725⟩,⟨true,4590036127⟩⟩,
        ⟨⟨false,475727575⟩,⟨false,476878255⟩⟩, ⟨⟨true,49008009⟩,⟨true,48862653⟩⟩,
        ⟨⟨false,5239150⟩,⟨false,5257832⟩⟩, ⟨⟨true,558017⟩,⟨true,555073⟩⟩,
        ⟨⟨false,60489⟩,⟨false,61511⟩⟩, ⟨⟨true,6978⟩,⟨true,6176⟩⟩,
        ⟨⟨false,446⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5441247564367⟩,⟨false,5447806656775⟩⟩, [
        ⟨⟨false,5407631649174⟩,⟨false,5414195816969⟩⟩,
        ⟨⟨true,602373617123⟩,⟨true,601183737210⟩⟩,
        ⟨⟨false,66925551269⟩,⟨false,67109943100⟩⟩, ⟨⟨true,7486708813⟩,⟨true,7460285606⟩⟩,
        ⟨⟨false,832704705⟩,⟨false,836318123⟩⟩, ⟨⟨true,93545131⟩,⟨true,93066009⟩⟩,
        ⟨⟨false,10414704⟩,⟨false,10476889⟩⟩, ⟨⟨true,1174900⟩,⟨true,1166930⟩⟩,
        ⟨⟨false,130897⟩,⟨false,131935⟩⟩, ⟨⟨true,14849⟩,⟨true,14685⟩⟩,
        ⟨⟨false,1629⟩,⟨false,1694⟩⟩, ⟨⟨true,215⟩,⟨true,159⟩⟩], [
        ⟨⟨false,5441247564367⟩,⟨false,5447806656775⟩⟩,
        ⟨⟨true,606123236144⟩,⟨true,604930980478⟩⟩,
        ⟨⟨false,67343815700⟩,⟨false,67528805443⟩⟩, ⟨⟨true,7533560415⟩,⟨true,7507032693⟩⟩,
        ⟨⟨false,837936062⟩,⟨false,841565455⟩⟩, ⟨⟨true,94133573⟩,⟨true,93652176⟩⟩,
        ⟨⟨false,10480461⟩,⟨false,10542959⟩⟩, ⟨⟨true,1182326⟩,⟨true,1174317⟩⟩,
        ⟨⟨false,131726⟩,⟨false,132772⟩⟩, ⟨⟨true,14943⟩,⟨true,14779⟩⟩,
        ⟨⟨false,1639⟩,⟨false,1705⟩⟩, ⟨⟨true,216⟩,⟨true,161⟩⟩, ⟨⟨true,6⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8874438625120⟩,⟨false,8884626595296⟩⟩, [
        ⟨⟨false,8824695970021⟩,⟨false,8834895566454⟩⟩,
        ⟨⟨true,934033246473⟩,⟨true,932215000621⟩⟩,
        ⟨⟨false,99052051618⟩,⟨false,99324671485⟩⟩, ⟨⟨true,10621372617⟩,⟨true,10583679382⟩⟩,
        ⟨⟨false,1136896754⟩,⟨false,1141874299⟩⟩, ⟨⟨true,123381264⟩,⟨true,122742608⟩⟩,
        ⟨⟨false,13314782⟩,⟨false,13395214⟩⟩, ⟨⟨true,1460838⟩,⟨true,1450786⟩⟩,
        ⟨⟨false,158711⟩,⟨false,160011⟩⟩, ⟨⟨true,17631⟩,⟨true,17395⟩⟩,
        ⟨⟨false,1873⟩,⟨false,1989⟩⟩, ⟨⟨true,267⟩,⟨true,160⟩⟩], [
        ⟨⟨false,8874438625120⟩,⟨false,8884626595296⟩⟩,
        ⟨⟨true,939351459305⟩,⟨true,937530125449⟩⟩,
        ⟨⟨false,99623015608⟩,⟨false,99896436237⟩⟩, ⟨⟨true,10683154540⟩,⟨true,10645323772⟩⟩,
        ⟨⟨false,1143583938⟩,⟨false,1148581997⟩⟩, ⟨⟨true,124112787⟩,⟨true,123471279⟩⟩,
        ⟨⟨false,13394510⟩,⟨false,13475326⟩⟩, ⟨⟨true,1469644⟩,⟨true,1459546⟩⟩,
        ⟨⟨false,159675⟩,⟨false,160980⟩⟩, ⟨⟨true,17739⟩,⟨true,17501⟩⟩,
        ⟨⟨false,1885⟩,⟨false,2001⟩⟩, ⟨⟨true,268⟩,⟨true,162⟩⟩, ⟨⟨true,22⟩,⟨false,81⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11021714902513⟩,⟨false,11033853953352⟩⟩, [
        ⟨⟨false,10964647136750⟩,⟨false,10976802952466⟩⟩,
        ⟨⟨true,1110892521254⟩,⟨true,1108748793236⟩⟩,
        ⟨⟨false,113651529977⟩,⟨false,113964908959⟩⟩,
        ⟨⟨true,11836283351⟩,⟨true,11794040815⟩⟩, ⟨⟨false,1237483557⟩,⟨false,1242938352⟩⟩,
        ⟨⟨true,131808466⟩,⟨true,131121602⟩⟩, ⟨⟨false,14014355⟩,⟨false,14099565⟩⟩,
        ⟨⟨true,1519858⟩,⟨true,1509312⟩⟩, ⟨⟨false,163596⟩,⟨false,164985⟩⟩,
        ⟨⟨true,18072⟩,⟨true,17783⟩⟩, ⟨⟨false,1882⟩,⟨false,2049⟩⟩, ⟨⟨true,299⟩,⟨true,144⟩⟩], [
        ⟨⟨false,11021714902513⟩,⟨false,11033853953352⟩⟩,
        ⟨⟨true,1116818183166⟩,⟨true,1114671206473⟩⟩,
        ⟨⟨false,114272962903⟩,⟨false,114587205671⟩⟩,
        ⟨⟨true,11902278897⟩,⟨true,11859889358⟩⟩, ⟨⟨false,1244521763⟩,⟨false,1249998224⟩⟩,
        ⟨⟨true,132569490⟩,⟨true,131879648⟩⟩, ⟨⟨false,14096550⟩,⟨false,14182154⟩⟩,
        ⟨⟨true,1528870⟩,⟨true,1518278⟩⟩, ⟨⟨false,164580⟩,⟨false,165973⟩⟩,
        ⟨⟨true,18181⟩,⟨true,17890⟩⟩, ⟨⟨false,1894⟩,⟨false,2061⟩⟩, ⟨⟨true,300⟩,⟨true,146⟩⟩,
        ⟨⟨true,38⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12352991641916⟩,⟨false,12366142908967⟩⟩, [
        ⟨⟨false,12292829291111⟩,⟨false,12306000626642⟩⟩,
        ⟨⟨true,1201412554302⟩,⟨true,1199102970424⟩⟩,
        ⟨⟨false,119821059434⟩,⟨false,120152532859⟩⟩,
        ⟨⟨true,12260797941⟩,⟨true,12216840224⟩⟩, ⟨⟨false,1266560888⟩,⟨false,1272167133⟩⟩,
        ⟨⟨true,133827930⟩,⟨true,133128216⟩⟩, ⟨⟨false,14153278⟩,⟨false,14239577⟩⟩,
        ⟨⟨true,1529614⟩,⟨true,1518945⟩⟩, ⟨⟨false,164243⟩,⟨false,165689⟩⟩,
        ⟨⟨true,18145⟩,⟨true,17805⟩⟩, ⟨⟨false,1866⟩,⟨false,2081⟩⟩, ⟨⟨true,331⟩,⟨true,128⟩⟩], [
        ⟨⟨false,12352991641916⟩,⟨false,12366142908967⟩⟩,
        ⟨⟨true,1207550302284⟩,⟨true,1205237457541⟩⟩,
        ⟨⟨false,120457077490⟩,⟨false,120789432316⟩⟩,
        ⟨⟨true,12327802418⟩,⟨true,12283695295⟩⟩, ⟨⟨false,1273668792⟩,⟨false,1279296947⟩⟩,
        ⟨⟨true,134593818⟩,⟨true,133891102⟩⟩, ⟨⟨false,14235809⟩,⟨false,14322504⟩⟩,
        ⟨⟨true,1538648⟩,⟨true,1527935⟩⟩, ⟨⟨false,165228⟩,⟨false,166679⟩⟩,
        ⟨⟨true,18254⟩,⟨true,17912⟩⟩, ⟨⟨false,1878⟩,⟨false,2093⟩⟩, ⟨⟨true,332⟩,⟨true,130⟩⟩,
        ⟨⟨true,54⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13171153492360⟩,⟨false,13184805565961⟩⟩, [
        ⟨⟨false,13109812069069⟩,⟨false,13123486036710⟩⟩,
        ⟨⟨true,1245187050265⟩,⟨true,1242794193203⟩⟩,
        ⟨⟨false,122171838742⟩,⟨false,122510920820⟩⟩,
        ⟨⟨true,12388612218⟩,⟨true,12344068241⟩⟩, ⟨⟨false,1273485719⟩,⟨false,1279133676⟩⟩,
        ⟨⟨true,134209732⟩,⟨true,133507153⟩⟩, ⟨⟨false,14174107⟩,⟨false,14260624⟩⟩,
        ⟨⟨true,1530801⟩,⟨true,1520073⟩⟩, ⟨⟨false,164282⟩,⟨false,165778⟩⟩,
        ⟨⟨true,18177⟩,⟨true,17789⟩⟩, ⟨⟨false,1850⟩,⟨false,2113⟩⟩, ⟨⟨true,363⟩,⟨true,112⟩⟩], [
        ⟨⟨false,13171153492360⟩,⟨false,13184805565961⟩⟩,
        ⟨⟨true,1251388600821⟩,⟨true,1248992493770⟩⟩,
        ⟨⟨false,122811330080⟩,⟨false,123151297891⟩⟩,
        ⟨⟨true,12455807280⟩,⟨true,12411113384⟩⟩, ⟨⟨false,1280604073⟩,⟨false,1286273994⟩⟩,
        ⟨⟨true,134976202⟩,⟨true,134270617⟩⟩, ⟨⟨false,14256668⟩,⟨false,14343581⟩⟩,
        ⟨⟨true,1539838⟩,⟨true,1529064⟩⟩, ⟨⟨false,165267⟩,⟨false,166768⟩⟩,
        ⟨⟨true,18286⟩,⟨true,17896⟩⟩, ⟨⟨false,1862⟩,⟨false,2125⟩⟩, ⟨⟨true,364⟩,⟨true,114⟩⟩,
        ⟨⟨true,70⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13669579354601⟩,⟨false,13683462678460⟩⟩, [
        ⟨⟨false,13607856456170⟩,⟨false,13621762537448⟩⟩,
        ⟨⟨true,1264575314073⟩,⟨true,1262140990534⟩⟩,
        ⟨⟨false,122932143813⟩,⟨false,123274181652⟩⟩,
        ⟨⟨true,12418993523⟩,⟨true,12374277343⟩⟩, ⟨⟨false,1274698403⟩,⟨false,1280355582⟩⟩,
        ⟨⟨true,134259364⟩,⟨true,133556283⟩⟩, ⟨⟨false,14176095⟩,⟨false,14262681⟩⟩,
        ⟨⟨true,1530909⟩,⟨true,1520131⟩⟩, ⟨⟨false,164266⟩,⟨false,165810⟩⟩,
        ⟨⟨true,18209⟩,⟨true,17773⟩⟩, ⟨⟨false,1834⟩,⟨false,2145⟩⟩, ⟨⟨true,395⟩,⟨true,96⟩⟩], [
        ⟨⟨false,13669579354601⟩,⟨false,13683462678460⟩⟩,
        ⟨⟨true,1270792015146⟩,⟨true,1268354448048⟩⟩,
        ⟨⟨false,123572243600⟩,⟨false,123915168069⟩⟩,
        ⟨⟨true,12486213324⟩,⟨true,12441347147⟩⟩, ⟨⟨false,1281817769⟩,⟨false,1287496915⟩⟩,
        ⟨⟨true,135025877⟩,⟨true,134319791⟩⟩, ⟨⟨false,14258658⟩,⟨false,14345639⟩⟩,
        ⟨⟨true,1539946⟩,⟨true,1529122⟩⟩, ⟨⟨false,165251⟩,⟨false,166800⟩⟩,
        ⟨⟨true,18318⟩,⟨true,17880⟩⟩, ⟨⟨false,1846⟩,⟨false,2157⟩⟩, ⟨⟨true,396⟩,⟨true,98⟩⟩,
        ⟨⟨true,86⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13970569567159⟩,⟨false,13984547968690⟩⟩, [
        ⟨⟨false,13908755970704⟩,⟨false,13922757454437⟩⟩,
        ⟨⟨true,1271856485309⟩,⟨true,1269401430719⟩⟩,
        ⟨⟨false,123112687096⟩,⟨false,123455720494⟩⟩,
        ⟨⟨true,12423642468⟩,⟨true,12378888011⟩⟩, ⟨⟨false,1274818871⟩,⟨false,1280477431⟩⟩,
        ⟨⟨true,134262636⟩,⟨true,133559474⟩⟩, ⟨⟨false,14176158⟩,⟨false,14262793⟩⟩,
        ⟨⟨true,1530941⟩,⟨true,1520115⟩⟩, ⟨⟨false,164250⟩,⟨false,165842⟩⟩,
        ⟨⟨true,18241⟩,⟨true,17757⟩⟩, ⟨⟨false,1818⟩,⟨false,2177⟩⟩, ⟨⟨true,427⟩,⟨true,80⟩⟩], [
        ⟨⟨false,13970569567159⟩,⟨false,13984547968690⟩⟩,
        ⟨⟨true,1278075500909⟩,⟨true,1275617204296⟩⟩,
        ⟨⟨false,123752847407⟩,⟨false,124096767569⟩⟩,
        ⟨⟨true,12490863888⟩,⟨true,12445959430⟩⟩, ⟨⟨false,1281938279⟩,⟨false,1287618810⟩⟩,
        ⟨⟨true,135029152⟩,⟨true,134322984⟩⟩, ⟨⟨false,14258721⟩,⟨false,14345751⟩⟩,
        ⟨⟨true,1539978⟩,⟨true,1529106⟩⟩, ⟨⟨false,165235⟩,⟨false,166832⟩⟩,
        ⟨⟨true,18350⟩,⟨true,17864⟩⟩, ⟨⟨false,1830⟩,⟨false,2189⟩⟩, ⟨⟨true,428⟩,⟨true,82⟩⟩,
        ⟨⟨true,102⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14150744611839⟩,⟨false,14164753260623⟩⟩, [
        ⟨⟨false,14088921463467⟩,⟨false,14102953260892⟩⟩,
        ⟨⟨true,1273548023938⟩,⟨true,1271082362725⟩⟩,
        ⟨⟨false,123131611052⟩,⟨false,123474869845⟩⟩,
        ⟨⟨true,12423881140⟩,⟨true,12379122494⟩⟩, ⟨⟨false,1274821924⟩,⟨false,1280480593⟩⟩,
        ⟨⟨true,134262706⟩,⟨true,133559495⟩⟩, ⟨⟨false,14176142⟩,⟨false,14262825⟩⟩,
        ⟨⟨true,1530973⟩,⟨true,1520099⟩⟩, ⟨⟨false,164234⟩,⟨false,165874⟩⟩,
        ⟨⟨true,18273⟩,⟨true,17741⟩⟩, ⟨⟨false,1802⟩,⟨false,2209⟩⟩, ⟨⟨true,459⟩,⟨true,64⟩⟩], [
        ⟨⟨false,14150744611839⟩,⟨false,14164753260623⟩⟩,
        ⟨⟨true,1279767157830⟩,⟨true,1277298254591⟩⟩,
        ⟨⟨false,123771772915⟩,⟨false,124115918478⟩⟩,
        ⟨⟨true,12491102582⟩,⟨true,12446193934⟩⟩, ⟨⟨false,1281941332⟩,⟨false,1287621973⟩⟩,
        ⟨⟨true,135029222⟩,⟨true,134323005⟩⟩, ⟨⟨false,14258705⟩,⟨false,14345783⟩⟩,
        ⟨⟨true,1540010⟩,⟨true,1529090⟩⟩, ⟨⟨false,165219⟩,⟨false,166864⟩⟩,
        ⟨⟨true,18382⟩,⟨true,17848⟩⟩, ⟨⟨false,1814⟩,⟨false,2221⟩⟩, ⟨⟨true,460⟩,⟨true,66⟩⟩,
        ⟨⟨true,118⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14257649427628⟩,⟨false,14271675024077⟩⟩, [
        ⟨⟨false,14195823657763⟩,⟨false,14209872429913⟩⟩,
        ⟨⟨true,1272960397713⟩,⟨true,1270488645247⟩⟩,
        ⟨⟨false,123136789349⟩,⟨false,123480123169⟩⟩,
        ⟨⟨true,12423829753⟩,⟨true,12379070008⟩⟩, ⟨⟨false,1274822453⟩,⟨false,1280481182⟩⟩,
        ⟨⟨true,134262719⟩,⟨true,133559460⟩⟩, ⟨⟨false,14176126⟩,⟨false,14262857⟩⟩,
        ⟨⟨true,1530990⟩,⟨true,1520068⟩⟩, ⟨⟨false,164218⟩,⟨false,165906⟩⟩,
        ⟨⟨true,18290⟩,⟨true,17710⟩⟩, ⟨⟨false,1786⟩,⟨false,2241⟩⟩, ⟨⟨true,476⟩,⟨true,33⟩⟩], [
        ⟨⟨false,14257649427628⟩,⟨false,14271675024077⟩⟩,
        ⟨⟨true,1279179505519⟩,⟨true,1276704511264⟩⟩,
        ⟨⟨false,123776951492⟩,⟨false,124121172081⟩⟩,
        ⟨⟨true,12491051192⟩,⟨true,12446141445⟩⟩, ⟨⟨false,1281941861⟩,⟨false,1287622562⟩⟩,
        ⟨⟨true,135029235⟩,⟨true,134322970⟩⟩, ⟨⟨false,14258689⟩,⟨false,14345815⟩⟩,
        ⟨⟨true,1540027⟩,⟨true,1529059⟩⟩, ⟨⟨false,165203⟩,⟨false,166896⟩⟩,
        ⟨⟨true,18399⟩,⟨true,17817⟩⟩, ⟨⟨false,1798⟩,⟨false,2253⟩⟩, ⟨⟨true,477⟩,⟨true,35⟩⟩,
        ⟨⟨true,134⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14320520946941⟩,⟨false,14334566467719⟩⟩, [
        ⟨⟨false,14258681362759⟩,⟨false,14272750129282⟩⟩,
        ⟨⟨true,1271674238126⟩,⟨true,1269198458491⟩⟩,
        ⟨⟨false,123164267507⟩,⟨false,123507755168⟩⟩,
        ⟨⟨true,12423219201⟩,⟨true,12378454379⟩⟩, ⟨⟨false,1274836480⟩,⟨false,1280495397⟩⟩,
        ⟨⟨true,134262413⟩,⟨true,133559097⟩⟩, ⟨⟨false,14176113⟩,⟨false,14262892⟩⟩,
        ⟨⟨true,1531006⟩,⟨true,1520036⟩⟩, ⟨⟨false,164202⟩,⟨false,165938⟩⟩,
        ⟨⟨true,18306⟩,⟨true,17678⟩⟩, ⟨⟨false,1770⟩,⟨false,2273⟩⟩, ⟨⟨true,492⟩,⟨true,1⟩⟩], [
        ⟨⟨false,14320520946941⟩,⟨false,14334566467719⟩⟩,
        ⟨⟨true,1277893038941⟩,⟨true,1275414018326⟩⟩,
        ⟨⟨false,123804436712⟩,⟨false,124148811139⟩⟩,
        ⟨⟨true,12490440472⟩,⟨true,12445525645⟩⟩, ⟨⟨false,1281955892⟩,⟨false,1287636781⟩⟩,
        ⟨⟨true,135028929⟩,⟨true,134322607⟩⟩, ⟨⟨false,14258676⟩,⟨false,14345850⟩⟩,
        ⟨⟨true,1540043⟩,⟨true,1529027⟩⟩, ⟨⟨false,165187⟩,⟨false,166928⟩⟩,
        ⟨⟨true,18415⟩,⟨true,17785⟩⟩, ⟨⟨false,1782⟩,⟨false,2285⟩⟩, ⟨⟨true,493⟩,⟨true,3⟩⟩,
        ⟨⟨true,150⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14357173153552⟩,⟨false,14371236261155⟩⟩, [
        ⟨⟨false,14295310050295⟩,⟨false,14309396474647⟩⟩,
        ⟨⟨true,1270373648377⟩,⟨true,1267895089060⟩⟩,
        ⟨⟨false,123211129058⟩,⟨false,123554796110⟩⟩,
        ⟨⟨true,12421506236⟩,⟨true,12376732126⟩⟩, ⟨⟨false,1274899947⟩,⟨false,1280559350⟩⟩,
        ⟨⟨true,134260052⟩,⟨true,133556669⟩⟩, ⟨⟨false,14176180⟩,⟨false,14263007⟩⟩,
        ⟨⟨true,1531022⟩,⟨true,1520004⟩⟩, ⟨⟨false,164186⟩,⟨false,165970⟩⟩,
        ⟨⟨true,18322⟩,⟨true,17646⟩⟩, ⟨⟨false,1754⟩,⟨false,2305⟩⟩, ⟨⟨true,508⟩,⟨false,31⟩⟩], [
        ⟨⟨false,14357173153552⟩,⟨false,14371236261155⟩⟩,
        ⟨⟨true,1276591589553⟩,⟨true,1274109790336⟩⟩,
        ⟨⟨false,123851330125⟩,⟨false,124195883952⟩⟩,
        ⟨⟨true,12488726311⟩,⟨true,12443802193⟩⟩, ⟨⟨false,1282019403⟩,⟨false,1287700780⟩⟩,
        ⟨⟨true,135026566⟩,⟨true,134320178⟩⟩, ⟨⟨false,14258743⟩,⟨false,14345965⟩⟩,
        ⟨⟨true,1540059⟩,⟨true,1528995⟩⟩, ⟨⟨false,165171⟩,⟨false,166960⟩⟩,
        ⟨⟨true,18431⟩,⟨true,17753⟩⟩, ⟨⟨false,1766⟩,⟨false,2317⟩⟩, ⟨⟨true,509⟩,⟨false,29⟩⟩,
        ⟨⟨true,166⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14378353632679⟩,⟨false,14392430450542⟩⟩, [
        ⟨⟨false,14316463127378⟩,⟨false,14330563316962⟩⟩,
        ⟨⟨true,1269302581383⟩,⟨true,1266822060556⟩⟩,
        ⟨⟨false,123265756155⟩,⟨false,123609594476⟩⟩,
        ⟨⟨true,12418699706⟩,⟨true,12373913291⟩⟩, ⟨⟨false,1275045159⟩,⟨false,1280705410⟩⟩,
        ⟨⟨true,134252508⟩,⟨true,133549025⟩⟩, ⟨⟨false,14176552⟩,⟨false,14263430⟩⟩,
        ⟨⟨true,1531026⟩,⟨true,1519959⟩⟩, ⟨⟨false,164170⟩,⟨false,166002⟩⟩,
        ⟨⟨true,18338⟩,⟨true,17614⟩⟩, ⟨⟨false,1738⟩,⟨false,2337⟩⟩, ⟨⟨true,524⟩,⟨false,63⟩⟩], [
        ⟨⟨false,14378353632679⟩,⟨false,14392430450542⟩⟩,
        ⟨⟨true,1275519114806⟩,⟨true,1273035355012⟩⟩,
        ⟨⟨false,123906030069⟩,⟨false,124250755204⟩⟩,
        ⟨⟨true,12485915987⟩,⟨true,12440979553⟩⟩, ⟨⟨false,1282164814⟩,⟨false,1287847042⟩⟩,
        ⟨⟨true,135019010⟩,⟨true,134312525⟩⟩, ⟨⟨false,14259116⟩,⟨false,14346390⟩⟩,
        ⟨⟨true,1540063⟩,⟨true,1528950⟩⟩, ⟨⟨false,165155⟩,⟨false,166992⟩⟩,
        ⟨⟨true,18447⟩,⟨true,17721⟩⟩, ⟨⟨false,1750⟩,⟨false,2349⟩⟩, ⟨⟨true,525⟩,⟨false,61⟩⟩,
        ⟨⟨true,182⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14390486429262⟩,⟨false,14404573187977⟩⟩, [
        ⟨⟨false,14328569485949⟩,⟨false,14342679652302⟩⟩,
        ⟨⟨true,1268505500196⟩,⟨true,1266023565711⟩⟩,
        ⟨⟨false,123318463371⟩,⟨false,123662450423⟩⟩,
        ⟨⟨true,12415199152⟩,⟨true,12370399182⟩⟩, ⟨⟨false,1275278653⟩,⟨false,1280940075⟩⟩,
        ⟨⟨true,134236887⟩,⟨true,133533266⟩⟩, ⟨⟨false,14177580⟩,⟨false,14264513⟩⟩,
        ⟨⟨true,1530979⟩,⟨true,1519864⟩⟩, ⟨⟨false,164154⟩,⟨false,166034⟩⟩,
        ⟨⟨true,18354⟩,⟨true,17582⟩⟩, ⟨⟨false,1722⟩,⟨false,2369⟩⟩, ⟨⟨true,540⟩,⟨false,95⟩⟩], [
        ⟨⟨false,14390486429262⟩,⟨false,14404573187977⟩⟩,
        ⟨⟨true,1274720277690⟩,⟨true,1272235104842⟩⟩,
        ⟨⟨false,123958854413⟩,⟨false,124303728368⟩⟩,
        ⟨⟨true,12482407586⟩,⟨true,12437457582⟩⟩, ⟨⟨false,1282398834⟩,⟨false,1288082235⟩⟩,
        ⟨⟨true,135003356⟩,⟨true,134296729⟩⟩, ⟨⟨false,14260149⟩,⟨false,14347477⟩⟩,
        ⟨⟨true,1540016⟩,⟨true,1528855⟩⟩, ⟨⟨false,165139⟩,⟨false,167024⟩⟩,
        ⟨⟨true,18463⟩,⟨true,17689⟩⟩, ⟨⟨false,1734⟩,⟨false,2381⟩⟩, ⟨⟨true,541⟩,⟨false,93⟩⟩,
        ⟨⟨true,198⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14397375736183⟩,⟨false,14411469356134⟩⟩, [
        ⟨⟨false,14335436054184⟩,⟨false,14349553101723⟩⟩,
        ⟨⟨true,1267948454431⟩,⟨true,1265465506175⟩⟩,
        ⟨⟨false,123363784045⟩,⟨false,123707892844⟩⟩,
        ⟨⟨true,12411501225⟩,⟨true,12366687929⟩⟩, ⟨⟨false,1275581255⟩,⟨false,1281244064⟩⟩,
        ⟨⟨true,134212073⟩,⟨true,133508274⟩⟩, ⟨⟨false,14179600⟩,⟨false,14266593⟩⟩,
        ⟨⟨true,1530834⟩,⟨true,1519670⟩⟩, ⟨⟨false,164143⟩,⟨false,166071⟩⟩,
        ⟨⟨true,18370⟩,⟨true,17550⟩⟩, ⟨⟨false,1706⟩,⟨false,2401⟩⟩, ⟨⟨true,556⟩,⟨false,127⟩⟩], [
        ⟨⟨false,14397375736183⟩,⟨false,14411469356134⟩⟩,
        ⟨⟨true,1274161376500⟩,⟨true,1271675189912⟩⟩,
        ⟨⟨false,124004326922⟩,⟨false,124349322761⟩⟩,
        ⟨⟨true,12478697197⟩,⟨true,12433733845⟩⟩, ⟨⟨false,1282702463⟩,⟨false,1288387251⟩⟩,
        ⟨⟨true,134978458⟩,⟨true,134271651⟩⟩, ⟨⟨false,14262177⟩,⟨false,14349564⟩⟩,
        ⟨⟨true,1539871⟩,⟨true,1528661⟩⟩, ⟨⟨false,165128⟩,⟨false,167061⟩⟩,
        ⟨⟨true,18479⟩,⟨true,17657⟩⟩, ⟨⟨false,1718⟩,⟨false,2413⟩⟩, ⟨⟨true,557⟩,⟨false,125⟩⟩,
        ⟨⟨true,214⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14401253484598⟩,⟨false,14415351668946⟩⟩, [
        ⟨⟨false,14339295728152⟩,⟨false,14353417348955⟩⟩,
        ⟨⟨true,1267576045761⟩,⟨true,1265092384284⟩⟩,
        ⟨⟨false,123399791162⟩,⟨false,123743995864⟩⟩,
        ⟨⟨true,12408012651⟩,⟨true,12363187212⟩⟩, ⟨⟨false,1275919943⟩,⟨false,1281584230⟩⟩,
        ⟨⟨true,134179141⟩,⟨true,133475131⟩⟩, ⟨⟨false,14182788⟩,⟨false,14269848⟩⟩,
        ⟨⟨true,1530545⟩,⟨true,1519330⟩⟩, ⟨⟨false,164150⟩,⟨false,166126⟩⟩,
        ⟨⟨true,18386⟩,⟨true,17518⟩⟩, ⟨⟨false,1690⟩,⟨false,2433⟩⟩, ⟨⟨true,572⟩,⟨false,159⟩⟩], [
        ⟨⟨false,14401253484598⟩,⟨false,14415351668946⟩⟩,
        ⟨⟨true,1273787216611⟩,⟨true,1271300316325⟩⟩,
        ⟨⟨false,124040504061⟩,⟨false,124385595989⟩⟩,
        ⟨⟨true,12475192079⟩,⟨true,12430216554⟩⟩, ⟨⟨false,1283042764⟩,⟨false,1288729032⟩⟩,
        ⟨⟨true,134945370⟩,⟨true,134238349⟩⟩, ⟨⟨false,14265380⟩,⟨false,14352835⟩⟩,
        ⟨⟨true,1539580⟩,⟨true,1528319⟩⟩, ⟨⟨false,165135⟩,⟨false,167116⟩⟩,
        ⟨⟨true,18495⟩,⟨true,17625⟩⟩, ⟨⟨false,1702⟩,⟨false,2445⟩⟩, ⟨⟨true,573⟩,⟨false,157⟩⟩,
        ⟨⟨true,230⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14403417065813⟩,⟨false,14417518198664⟩⟩, [
        ⟨⟨false,14341445758767⟩,⟨false,14355570330186⟩⟩,
        ⟨⟨true,1267335398513⟩,⟨true,1264851246106⟩⟩,
        ⟨⟨false,123426768068⟩,⟨false,123771046178⟩⟩,
        ⟨⟨true,12404983826⟩,⟨true,12360147952⟩⟩, ⟨⟨false,1276260519⟩,⟨false,1281926262⟩⟩,
        ⟨⟨true,134140804⟩,⟨true,133436560⟩⟩, ⟨⟨false,14187091⟩,⟨false,14274223⟩⟩,
        ⟨⟨true,1530080⟩,⟨true,1518814⟩⟩, ⟨⟨false,164181⟩,⟨false,166205⟩⟩,
        ⟨⟨true,18402⟩,⟨true,17486⟩⟩, ⟨⟨false,1674⟩,⟨false,2465⟩⟩, ⟨⟨true,588⟩,⟨false,191⟩⟩], [
        ⟨⟨false,14403417065813⟩,⟨false,14417518198664⟩⟩,
        ⟨⟨true,1273545047934⟩,⟨true,1271057655903⟩⟩,
        ⟨⟨false,124067652057⟩,⟨false,124412817603⟩⟩,
        ⟨⟨true,12472143981⟩,⟨true,12427157986⟩⟩, ⟨⟨false,1283385513⟩,⟨false,1289073243⟩⟩,
        ⟨⟨true,134906788⟩,⟨true,134199531⟩⟩, ⟨⟨false,14269710⟩,⟨false,14357239⟩⟩,
        ⟨⟨true,1539112⟩,⟨true,1527800⟩⟩, ⟨⟨false,165166⟩,⟨false,167197⟩⟩,
        ⟨⟨true,18511⟩,⟨true,17593⟩⟩, ⟨⟨false,1686⟩,⟨false,2477⟩⟩, ⟨⟨true,589⟩,⟨false,189⟩⟩,
        ⟨⟨true,246⟩,⟨false,529⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,206158430208⟩,⟨true,196341362103⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,206158430208⟩,⟨true,196341362103⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z45B1
