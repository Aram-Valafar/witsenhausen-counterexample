import Discharge.CalEarly.P3Z49D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z49B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z49D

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

private def midA : Iv := ⟨⟨false,22536134360994⟩,⟨false,22538171646991⟩⟩
private def halfA : Iv := ⟨⟨false,4010483358009⟩,⟨false,4010546464267⟩⟩
private def midB : Iv := ⟨⟨false,30659336473709⟩,⟨false,30660386669838⟩⟩
private def halfB : Iv := ⟨⟨false,4111668558578⟩,⟨false,4112718754707⟩⟩
private def midDiff : Iv := ⟨⟨true,8123202112718⟩,⟨true,8122215022844⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136862932395⟩,⟨true,4136810477537⟩⟩,
    ⟨⟨false,131980693114⟩,⟨false,131981613224⟩⟩, ⟨⟨false,1173118706⟩,⟨false,1173209491⟩⟩,
    ⟨⟨true,13621350⟩,⟨true,13621230⟩⟩, ⟨⟨true,1041492⟩,⟨true,1041400⟩⟩,
    ⟨⟨false,10947⟩,⟨false,10951⟩⟩, ⟨⟨false,1348⟩,⟨false,1351⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136809987483⟩,⟨false,4136863458352⟩⟩,
    ⟨⟨false,130702327769⟩,⟨false,130738314480⟩⟩, ⟨⟨false,1435106049⟩,⟨false,1435772487⟩⟩,
    ⟨⟨true,12042370⟩,⟨true,12030074⟩⟩, ⟨⟨true,1268561⟩,⟨true,1267324⟩⟩,
    ⟨⟨false,5095⟩,⟨false,5117⟩⟩, ⟨⟨false,1915⟩,⟨false,1923⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1801758962813⟩,⟨false,1802349707179⟩⟩, [
        ⟨⟨false,1790450876521⟩,⟨false,1791046965659⟩⟩,
        ⟨⟨true,200844899543⟩,⟨true,200685745110⟩⟩,
        ⟨⟨false,22525138228⟩,⟨false,22553595890⟩⟩, ⟨⟨true,2536103964⟩,⟨true,2531688706⟩⟩,
        ⟨⟨false,284930663⟩,⟨false,285567511⟩⟩, ⟨⟨true,32198416⟩,⟨true,32110513⟩⟩,
        ⟨⟨false,3623475⟩,⟨false,3635284⟩⟩, ⟨⟨true,410984⟩,⟨true,409406⟩⟩,
        ⟨⟨false,46304⟩,⟨false,46535⟩⟩, ⟨⟨true,5295⟩,⟨true,5223⟩⟩,
        ⟨⟨false,571⟩,⟨false,623⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1801758962813⟩,⟨false,1802349707179⟩⟩,
        ⟨⟨true,202115880440⟩,⟨true,201956715472⟩⟩,
        ⟨⟨false,22668181620⟩,⟨false,22696710722⟩⟩, ⟨⟨true,2552240631⟩,⟨true,2547809251⟩⟩,
        ⟨⟨false,286749794⟩,⟨false,287389390⟩⟩, ⟨⟨true,32404380⟩,⟨true,32316060⟩⟩,
        ⟨⟨false,3646730⟩,⟨false,3658597⟩⟩, ⟨⟨true,413623⟩,⟨true,412042⟩⟩,
        ⟨⟨false,46602⟩,⟨false,46836⟩⟩, ⟨⟨true,5329⟩,⟨true,5259⟩⟩,
        ⟨⟨false,576⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3116160178712⟩,⟨false,3117132019331⟩⟩, [
        ⟨⟨false,3098592793627⟩,⟨false,3099573879894⟩⟩,
        ⟨⟨true,328584977511⟩,⟨true,328320852874⟩⟩,
        ⟨⟨false,35001279555⟩,⟨false,35046753073⟩⟩, ⟨⟨true,3760183266⟩,⟨true,3753423744⟩⟩,
        ⟨⟨false,404784107⟩,⟨false,405719088⟩⟩, ⟨⟨true,44013074⟩,⟨true,43888985⟩⟩,
        ⟨⟨false,4782985⟩,⟨false,4799080⟩⟩, ⟨⟨true,525834⟩,⟨true,523733⟩⟩,
        ⟨⟨false,57578⟩,⟨false,57905⟩⟩, ⟨⟨true,6442⟩,⟨true,6317⟩⟩,
        ⟨⟨false,659⟩,⟨false,760⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3116160178712⟩,⟨false,3117132019331⟩⟩,
        ⟨⟨true,330468868043⟩,⟨true,330204774231⟩⟩,
        ⟨⟨false,35204454533⟩,⟨false,35250029641⟩⟩, ⟨⟨true,3782235760⟩,⟨true,3775453712⟩⟩,
        ⟨⟨false,407184987⟩,⟨false,408123701⟩⟩, ⟨⟨true,44276536⟩,⟨true,44151901⟩⟩,
        ⟨⟨false,4811904⟩,⟨false,4828078⟩⟩, ⟨⟨true,529037⟩,⟨true,526929⟩⟩,
        ⟨⟨false,57931⟩,⟨false,58262⟩⟩, ⟨⟨true,6483⟩,⟨true,6358⟩⟩,
        ⟨⟨false,664⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4067094169130⟩,⟨false,4068305696471⟩⟩, [
        ⟨⟨false,4046246046398⟩,⟨false,4047469487092⟩⟩,
        ⟨⟨true,407293166312⟩,⟨true,406960126901⟩⟩,
        ⟨⟨false,41543696151⟩,⟨false,41599081764⟩⟩, ⟨⟨true,4307039088⟩,⟨true,4299094320⟩⟩,
        ⟨⟨false,450408634⟩,⟨false,451473563⟩⟩, ⟨⟨true,47850665⟩,⟨true,47713000⟩⟩,
        ⟨⟨false,5104244⟩,⟨false,5121738⟩⟩, ⟨⟨true,553039⟩,⟨true,550771⟩⟩,
        ⟨⟨false,59837⟩,⟨false,60224⟩⟩, ⟨⟨true,6662⟩,⟨true,6486⟩⟩,
        ⟨⟨false,651⟩,⟨false,801⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4067094169130⟩,⟨false,4068305696471⟩⟩,
        ⟨⟨true,409450646633⟩,⟨true,409117680246⟩⟩,
        ⟨⟨false,41769750171⟩,⟨false,41825249337⟩⟩, ⟨⟨true,4331011543⟩,⟨true,4323041909⟩⟩,
        ⟨⟨false,452970626⟩,⟨false,454039594⟩⟩, ⟨⟨true,48127728⟩,⟨true,47989485⟩⟩,
        ⟨⟨false,5134307⟩,⟨false,5151886⟩⟩, ⟨⟨true,556339⟩,⟨true,554065⟩⟩,
        ⟨⟨false,60198⟩,⟨false,60589⟩⟩, ⟨⟨true,6703⟩,⟨true,6527⟩⟩,
        ⟨⟨false,656⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4749376222018⟩,⟨false,4750733904967⟩⟩, [
        ⟨⟨false,4726928981527⟩,⟨false,4728300285598⟩⟩,
        ⟨⟨true,453847497334⟩,⟨true,453469290698⟩⟩,
        ⟨⟨false,44733628665⟩,⟨false,44794599832⟩⟩, ⟨⟨true,4527205985⟩,⟨true,4518699660⟩⟩,
        ⟨⟨false,465582113⟩,⟨false,466698504⟩⟩, ⟨⟨true,48907275⟩,⟨true,48765107⟩⟩,
        ⟨⟨false,5177434⟩,⟨false,5195334⟩⟩, ⟨⟨true,558203⟩,⟨true,555860⟩⟩,
        ⟨⟨false,60170⟩,⟨false,60610⟩⟩, ⟨⟨true,6711⟩,⟨true,6487⟩⟩,
        ⟨⟨false,635⟩,⟨false,833⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4749376222018⟩,⟨false,4750733904967⟩⟩,
        ⟨⟨true,456115038377⟩,⟨true,455736933112⟩⟩,
        ⟨⟨false,44967289261⟩,⟨false,45028378382⟩⟩, ⟨⟨true,4551706639⟩,⟨true,4543174689⟩⟩,
        ⟨⟨false,468180806⟩,⟨false,469301318⟩⟩, ⟨⟨true,49186906⟩,⟨true,49044156⟩⟩,
        ⟨⟨false,5207676⟩,⟨false,5225663⟩⟩, ⟨⟨true,561514⟩,⟨true,559167⟩⟩,
        ⟨⟨false,60532⟩,⟨false,60975⟩⟩, ⟨⟨true,6752⟩,⟨true,6528⟩⟩,
        ⟨⟨false,640⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5234853245303⟩,⟨false,5236296578331⟩⟩, [
        ⟨⟨false,5211703457523⟩,⟨false,5213161421427⟩⟩,
        ⟨⟨true,479862122213⟩,⟨true,479454291648⟩⟩,
        ⟨⟨false,46135172658⟩,⟨false,46199144805⟩⟩, ⟨⟨true,4603500956⟩,⟨true,4594752567⟩⟩,
        ⟨⟨false,469733153⟩,⟨false,470867280⟩⟩, ⟨⟨true,49136357⟩,⟨true,48992930⟩⟩,
        ⟨⟨false,5189990⟩,⟨false,5208005⟩⟩, ⟨⟨true,558929⟩,⟨true,556533⟩⟩,
        ⟨⟨false,60185⟩,⟨false,60673⟩⟩, ⟨⟨true,6743⟩,⟨true,6471⟩⟩,
        ⟨⟨false,619⟩,⟨false,865⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5234853245303⟩,⟨false,5236296578331⟩⟩,
        ⟨⟨true,482167771426⟩,⟨true,481760056901⟩⟩,
        ⟨⟨false,46370914050⟩,⟨false,46435005616⟩⟩, ⟨⟨true,4628116028⟩,⟨true,4619341807⟩⟩,
        ⟨⟨false,472338151⟩,⟨false,473476415⟩⟩, ⟨⟨true,49416342⟩,⟨true,49272330⟩⟩,
        ⟨⟨false,5220249⟩,⟨false,5238355⟩⟩, ⟨⟨true,562241⟩,⟨true,559841⟩⟩,
        ⟨⟨false,60547⟩,⟨false,61038⟩⟩, ⟨⟨true,6784⟩,⟨true,6512⟩⟩,
        ⟨⟨false,624⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5577435267970⟩,⟨false,5578926110324⟩⟩, [
        ⟨⟨false,5554023852613⟩,⟨false,5555529860260⟩⟩,
        ⟨⟨true,493166635172⟩,⟨true,492739298414⟩⟩,
        ⟨⟨false,46656937616⟩,⟨false,46722404058⟩⟩, ⟨⟨true,4624316887⟩,⟨true,4615478782⟩⟩,
        ⟨⟨false,470565283⟩,⟨false,471704318⟩⟩, ⟨⟨true,49170367⟩,⟨true,49026657⟩⟩,
        ⟨⟨false,5191349⟩,⟨false,5209422⟩⟩, ⟨⟨true,559010⟩,⟨true,556565⟩⟩,
        ⟨⟨false,60169⟩,⟨false,60705⟩⟩, ⟨⟨true,6775⟩,⟨true,6455⟩⟩,
        ⟨⟨false,603⟩,⟨false,897⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5577435267970⟩,⟨false,5578926110324⟩⟩,
        ⟨⟨true,495482671309⟩,⟨true,495055456254⟩⟩,
        ⟨⟨false,46893096260⟩,⟨false,46958682545⟩⟩, ⟨⟨true,4648948923⟩,⟨true,4640084943⟩⟩,
        ⟨⟨false,473170973⟩,⟨false,474314144⟩⟩, ⟨⟨true,49450381⟩,⟨true,49306086⟩⟩,
        ⟨⟨false,5221608⟩,⟨false,5239773⟩⟩, ⟨⟨true,562322⟩,⟨true,559873⟩⟩,
        ⟨⟨false,60531⟩,⟨false,61070⟩⟩, ⟨⟨true,6816⟩,⟨true,6496⟩⟩,
        ⟨⟨false,608⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5817181402205⟩,⟨false,5818696454730⟩⟩, [
        ⟨⟨false,5793698790010⟩,⟨false,5795229239825⟩⟩,
        ⟨⟨true,498919066157⟩,⟨true,498478791192⟩⟩,
        ⟨⟨false,46798754413⟩,⟨false,46864863538⟩⟩, ⟨⟨true,4627945002⟩,⟨true,4619081884⟩⟩,
        ⟨⟨false,470659042⟩,⟨false,471799000⟩⟩, ⟨⟨true,49172909⟩,⟨true,49029128⟩⟩,
        ⟨⟨false,5191392⟩,⟨false,5209513⟩⟩, ⟨⟨true,559042⟩,⟨true,556549⟩⟩,
        ⟨⟨false,60153⟩,⟨false,60737⟩⟩, ⟨⟨true,6807⟩,⟨true,6439⟩⟩,
        ⟨⟨false,587⟩,⟨false,929⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5817181402205⟩,⟨false,5818696454730⟩⟩,
        ⟨⟨true,501236909765⟩,⟨true,500796757784⟩⟩,
        ⟨⟨false,47034960127⟩,⟨false,47101189192⟩⟩, ⟨⟨true,4652578295⟩,⟨true,4643689295⟩⟩,
        ⟨⟨false,473264770⟩,⟨false,474408858⟩⟩, ⟨⟨true,49452924⟩,⟨true,49308557⟩⟩,
        ⟨⟨false,5221651⟩,⟨false,5239865⟩⟩, ⟨⟨true,562354⟩,⟨true,559857⟩⟩,
        ⟨⟨false,60515⟩,⟨false,61102⟩⟩, ⟨⟨true,6848⟩,⟨true,6480⟩⟩,
        ⟨⟨false,592⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5983572394428⟩,⟨false,5985097984786⟩⟩, [
        ⟨⟨false,5960081413109⟩,⟨false,5961622455376⟩⟩,
        ⟨⟨true,500428112981⟩,⟨true,499979167085⟩⟩,
        ⟨⟨false,46815346713⟩,⟨false,46881637209⟩⟩, ⟨⟨true,4628151446⟩,⟨true,4619284985⟩⟩,
        ⟨⟨false,470661658⟩,⟨false,471801711⟩⟩, ⟨⟨true,49172972⟩,⟨true,49029143⟩⟩,
        ⟨⟨false,5191376⟩,⟨false,5209545⟩⟩, ⟨⟨true,559074⟩,⟨true,556533⟩⟩,
        ⟨⟨false,60137⟩,⟨false,60769⟩⟩, ⟨⟨true,6839⟩,⟨true,6423⟩⟩,
        ⟨⟨false,571⟩,⟨false,961⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,5983572394428⟩,⟨false,5985097984786⟩⟩,
        ⟨⟨true,502746058985⟩,⟨true,502297236063⟩⟩,
        ⟨⟨false,47051553755⟩,⟨false,47117964197⟩⟩, ⟨⟨true,4652784758⟩,⟨true,4643892412⟩⟩,
        ⟨⟨false,473267386⟩,⟨false,474411569⟩⟩, ⟨⟨true,49452987⟩,⟨true,49308572⟩⟩,
        ⟨⟨false,5221635⟩,⟨false,5239897⟩⟩, ⟨⟨true,562386⟩,⟨true,559841⟩⟩,
        ⟨⟨false,60499⟩,⟨false,61134⟩⟩, ⟨⟨true,6880⟩,⟨true,6464⟩⟩,
        ⟨⟨false,576⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6098094962326⟩,⟨false,6099627763799⟩⟩, [
        ⟨⟨false,6074600870397⟩,⟨false,6076149151255⟩⟩,
        ⟨⟨true,499749294368⟩,⟨true,499294451753⟩⟩,
        ⟨⟨false,46821500647⟩,⟨false,46887870451⟩⟩, ⟨⟨true,4628088532⟩,⟨true,4619220865⟩⟩,
        ⟨⟨false,470662329⟩,⟨false,471802443⟩⟩, ⟨⟨true,49172985⟩,⟨true,49029108⟩⟩,
        ⟨⟨false,5191360⟩,⟨false,5209577⟩⟩, ⟨⟨true,559091⟩,⟨true,556502⟩⟩,
        ⟨⟨false,60121⟩,⟨false,60801⟩⟩, ⟨⟨true,6856⟩,⟨true,6392⟩⟩,
        ⟨⟨false,555⟩,⟨false,993⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6098094962326⟩,⟨false,6099627763799⟩⟩,
        ⟨⟨true,502067208476⟩,⟨true,501612489108⟩⟩,
        ⟨⟨false,47057708037⟩,⟨false,47124197789⟩⟩, ⟨⟨true,4652721837⟩,⟨true,4643828288⟩⟩,
        ⟨⟨false,473268057⟩,⟨false,474412301⟩⟩, ⟨⟨true,49453000⟩,⟨true,49308537⟩⟩,
        ⟨⟨false,5221619⟩,⟨false,5239929⟩⟩, ⟨⟨true,562403⟩,⟨true,559810⟩⟩,
        ⟨⟨false,60483⟩,⟨false,61166⟩⟩, ⟨⟨true,6897⟩,⟨true,6433⟩⟩,
        ⟨⟨false,560⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6176263917155⟩,⟨false,6177804924526⟩⟩, [
        ⟨⟨false,6152751789653⟩,⟨false,6154308354004⟩⟩,
        ⟨⟨true,498108814650⟩,⟨true,497649897115⟩⟩,
        ⟨⟨false,46857408213⟩,⟨false,46923940358⟩⟩, ⟨⟨true,4627272396⟩,⟨true,4618399055⟩⟩,
        ⟨⟨false,470681489⟩,⟨false,471821810⟩⟩, ⟨⟨true,49172544⟩,⟨true,49028616⟩⟩,
        ⟨⟨false,5191350⟩,⟨false,5209615⟩⟩, ⟨⟨true,559107⟩,⟨true,556470⟩⟩,
        ⟨⟨false,60105⟩,⟨false,60833⟩⟩, ⟨⟨true,6872⟩,⟨true,6360⟩⟩,
        ⟨⟨false,539⟩,⟨false,1025⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6176263917155⟩,⟨false,6177804924526⟩⟩,
        ⟨⟨true,500426318701⟩,⟨true,499967525445⟩⟩,
        ⟨⟨false,47093625238⟩,⟨false,47160277328⟩⟩, ⟨⟨true,4651905468⟩,⟨true,4643006248⟩⟩,
        ⟨⟨false,473287221⟩,⟨false,474431673⟩⟩, ⟨⟨true,49452559⟩,⟨true,49308045⟩⟩,
        ⟨⟨false,5221609⟩,⟨false,5239967⟩⟩, ⟨⟨true,562419⟩,⟨true,559778⟩⟩,
        ⟨⟨false,60467⟩,⟨false,61198⟩⟩, ⟨⟨true,6913⟩,⟨true,6401⟩⟩,
        ⟨⟨false,544⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6229177677742⟩,⟨false,6230726479096⟩⟩, [
        ⟨⟨false,6205630446797⟩,⟨false,6207194895493⟩⟩,
        ⟨⟨true,496198794952⟩,⟨true,495737024036⟩⟩,
        ⟨⟨false,46927402631⟩,⟨false,46994129872⟩⟩, ⟨⟨true,4624671151⟩,⟨true,4615787174⟩⟩,
        ⟨⟨false,470779442⟩,⟨false,471920346⟩⟩, ⟨⟨true,49168829⟩,⟨true,49024831⟩⟩,
        ⟨⟨false,5191471⟩,⟨false,5209784⟩⟩, ⟨⟨true,559123⟩,⟨true,556438⟩⟩,
        ⟨⟨false,60089⟩,⟨false,60865⟩⟩, ⟨⟨true,6888⟩,⟨true,6328⟩⟩,
        ⟨⟨false,523⟩,⟨false,1057⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6229177677742⟩,⟨false,6230726479096⟩⟩,
        ⟨⟨true,498514994426⟩,⟨true,498053349447⟩⟩,
        ⟨⟨false,47163668801⟩,⟨false,47230515975⟩⟩, ⟨⟨true,4649302350⟩,⟨true,4640392489⟩⟩,
        ⟨⟨false,473385245⟩,⟨false,474530281⟩⟩, ⟨⟨true,49448841⟩,⟨true,49304256⟩⟩,
        ⟨⟨false,5221730⟩,⟨false,5240136⟩⟩, ⟨⟨true,562435⟩,⟨true,559746⟩⟩,
        ⟨⟨false,60451⟩,⟨false,61230⟩⟩, ⟨⟨true,6929⟩,⟨true,6369⟩⟩,
        ⟨⟨false,528⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6264699402517⟩,⟨false,6266254950353⟩⟩, [
        ⟨⟨false,6241105003525⟩,⟨false,6242676282169⟩⟩,
        ⟨⟨true,494378391025⟩,⟨true,493914599264⟩⟩,
        ⟨⟨false,47021493989⟩,⟨false,47088415081⟩⟩, ⟨⟨true,4619772775⟩,⟨true,4610874326⟩⟩,
        ⟨⟨false,471036228⟩,⟨false,472178163⟩⟩, ⟨⟨true,49155296⟩,⟨true,49011184⟩⟩,
        ⟨⟨false,5192168⟩,⟨false,5210533⟩⟩, ⟨⟨true,559108⟩,⟨true,556375⟩⟩,
        ⟨⟨false,60073⟩,⟨false,60897⟩⟩, ⟨⟨true,6904⟩,⟨true,6296⟩⟩,
        ⟨⟨false,507⟩,⟨false,1089⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6264699402517⟩,⟨false,6266254950353⟩⟩,
        ⟨⟨true,496692135042⟩,⟨true,496228471125⟩⟩,
        ⟨⟨false,47257888900⟩,⟨false,47324929926⟩⟩, ⟨⟨true,4644397178⟩,⟨true,4635472836⟩⟩,
        ⟨⟨false,473642392⟩,⟨false,474788459⟩⟩, ⟨⟨true,49435289⟩,⟨true,49290593⟩⟩,
        ⟨⟨false,5222427⟩,⟨false,5240885⟩⟩, ⟨⟨true,562420⟩,⟨true,559683⟩⟩,
        ⟨⟨false,60435⟩,⟨false,61262⟩⟩, ⟨⟨true,6945⟩,⟨true,6337⟩⟩,
        ⟨⟨false,512⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6288348281305⟩,⟨false,6289909336149⟩⟩, [
        ⟨⟨false,6264701226859⟩,⟨false,6266278080780⟩⟩,
        ⟨⟨true,492807464477⟩,⟨true,492342229218⟩⟩,
        ⟨⟨false,47126529859⟩,⟨false,47193626123⟩⟩, ⟨⟨true,4612719303⟩,⟨true,4603804045⟩⟩,
        ⟨⟨false,471511911⟩,⟨false,472655344⟩⟩, ⟨⟨true,49123102⟩,⟨true,48978822⟩⟩,
        ⟨⟨false,5194335⟩,⟨false,5212760⟩⟩, ⟨⟨true,558981⟩,⟨true,556200⟩⟩,
        ⟨⟨false,60059⟩,⟨false,60931⟩⟩, ⟨⟨true,6920⟩,⟨true,6264⟩⟩,
        ⟨⟨false,491⟩,⟨false,1121⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6288348281305⟩,⟨false,6289909336149⟩⟩,
        ⟨⟨true,495117672615⟩,⟨true,494652567008⟩⟩,
        ⟨⟨false,47363163239⟩,⟨false,47430379482⟩⟩, ⟨⟨true,4637327557⟩,⟨true,4628386390⟩⟩,
        ⟨⟨false,474119173⟩,⟨false,475266739⟩⟩, ⟨⟨true,49403019⟩,⟨true,49258155⟩⟩,
        ⟨⟨false,5224597⟩,⟨false,5243112⟩⟩, ⟨⟨true,562293⟩,⟨true,559508⟩⟩,
        ⟨⟨false,60421⟩,⟨false,61296⟩⟩, ⟨⟨true,6961⟩,⟨true,6305⟩⟩,
        ⟨⟨false,496⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6303962424515⟩,⟨false,6305527790663⟩⟩, [
        ⟨⟨false,6280262879689⟩,⟨false,6281844096239⟩⟩,
        ⟨⟨true,491532988983⟩,⟨true,491066707380⟩⟩,
        ⟨⟨false,47231205907⟩,⟨false,47298451962⟩⟩, ⟨⟨true,4604097057⟩,⟨true,4595164322⟩⟩,
        ⟨⟨false,472224173⟩,⟨false,473369484⟩⟩, ⟨⟨true,49064118⟩,⟨true,48919604⟩⟩,
        ⟨⟨false,5199214⟩,⟨false,5217702⟩⟩, ⟨⟨true,558595⟩,⟨true,555765⟩⟩,
        ⟨⟨false,60069⟩,⟨false,60990⟩⟩, ⟨⟨true,6936⟩,⟨true,6232⟩⟩,
        ⟨⟨false,475⟩,⟨false,1153⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6303962424515⟩,⟨false,6305527790663⟩⟩,
        ⟨⟨true,493838873397⟩,⟨true,493372723124⟩⟩,
        ⟨⟨false,47468196462⟩,⟨false,47535562577⟩⟩, ⟨⟨true,4628675719⟩,⟨true,4619717056⟩⟩,
        ⟨⟨false,474833893⟩,⟨false,475983339⟩⟩, ⟨⟨true,49343829⟩,⟨true,49198732⟩⟩,
        ⟨⟨false,5229492⟩,⟨false,5248073⟩⟩, ⟨⟨true,561906⟩,⟨true,559072⟩⟩,
        ⟨⟨false,60431⟩,⟨false,61355⟩⟩, ⟨⟨true,6977⟩,⟨true,6273⟩⟩,
        ⟨⟨false,480⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6314186330633⟩,⟨false,6315754965120⟩⟩, [
        ⟨⟨false,6290438371481⟩,⟨false,6292022892373⟩⟩,
        ⟨⟨true,490543076404⟩,⟨true,490076022718⟩⟩,
        ⟨⟨false,47327705502⟩,⟨false,47395075059⟩⟩, ⟨⟨true,4594670588⟩,⟨true,4585720965⟩⟩,
        ⟨⟨false,473146890⟩,⟨false,474294326⟩⟩, ⟨⟨true,48973633⟩,⟨true,48828824⟩⟩,
        ⟨⟨false,5208085⟩,⟨false,5226653⟩⟩, ⟨⟨true,557742⟩,⟨true,554863⟩⟩,
        ⟨⟨false,60131⟩,⟨false,61100⟩⟩, ⟨⟨true,6952⟩,⟨true,6200⟩⟩,
        ⟨⟨false,459⟩,⟨false,1185⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6314186330633⟩,⟨false,6315754965120⟩⟩,
        ⟨⟨true,492844231407⟩,⟨true,492377310272⟩⟩,
        ⟨⟨false,47565158998⟩,⟨false,47632648742⟩⟩, ⟨⟨true,4619203839⟩,⟨true,4610228259⟩⟩,
        ⟨⟨false,475761074⟩,⟨false,476912648⟩⟩, ⟨⟨true,49252902⟩,⟨true,49107510⟩⟩,
        ⟨⟨false,5238407⟩,⟨false,5257065⟩⟩, ⟨⟨true,561051⟩,⟨true,558165⟩⟩,
        ⟨⟨false,60494⟩,⟨false,61466⟩⟩, ⟨⟨true,6993⟩,⟨true,6241⟩⟩,
        ⟨⟨false,464⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6320825391314⟩,⟨false,6322396439416⟩⟩, [
        ⟨⟨false,6297035278050⟩,⟨false,6298622236166⟩⟩,
        ⟨⟨true,489799396018⟩,⟨true,489331775137⟩⟩,
        ⟨⟨false,47411670908⟩,⟨false,47479139531⟩⟩, ⟨⟨true,4585175876⟩,⟨true,4576210790⟩⟩,
        ⟨⟨false,474222197⟩,⟨false,475371891⟩⟩, ⟨⟨true,48851680⟩,⟨true,48706523⟩⟩,
        ⟨⟨false,5221920⟩,⟨false,5240573⟩⟩, ⟨⟨true,556188⟩,⟨true,553258⟩⟩,
        ⟨⟨false,60287⟩,⟨false,61304⟩⟩, ⟨⟨true,6956⟩,⟨true,6155⟩⟩,
        ⟨⟨false,443⟩,⟨false,1217⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6320825391314⟩,⟨false,6322396439416⟩⟩,
        ⟨⟨true,492095784155⟩,⟨true,491628296520⟩⟩,
        ⟨⟨false,47649664274⟩,⟨false,47717253258⟩⟩, ⟨⟨true,4609647886⟩,⟨true,4600656800⟩⟩,
        ⟨⟨false,476843338⟩,⟨false,477997175⟩⟩, ⟨⟨true,49130156⟩,⟨true,48984417⟩⟩,
        ⟨⟨false,5252332⟩,⟨false,5271077⟩⟩, ⟨⟨true,559488⟩,⟨true,556547⟩⟩,
        ⟨⟨false,60650⟩,⟨false,61671⟩⟩, ⟨⟨true,6996⟩,⟨true,6196⟩⟩,
        ⟨⟨false,448⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5409072397156⟩,⟨false,5415590802333⟩⟩, [
        ⟨⟨false,5375801185882⟩,⟨false,5382324405114⟩⟩,
        ⟨⟨true,597514624110⟩,⟨true,596336653924⟩⟩,
        ⟨⟨false,66240638279⟩,⟨false,66422657341⟩⟩, ⟨⟨true,7393791390⟩,⟨true,7367775234⟩⟩,
        ⟨⟨false,820578982⟩,⟨false,824128123⟩⟩, ⟨⟨true,91979594⟩,⟨true,91510096⟩⟩,
        ⟨⟨false,10218180⟩,⟨false,10278976⟩⟩, ⟨⟨true,1150178⟩,⟨true,1142405⟩⟩,
        ⟨⟨false,127867⟩,⟨false,128878⟩⟩, ⟨⟨true,14475⟩,⟨true,14311⟩⟩,
        ⟨⟨false,1583⟩,⟨false,1649⟩⟩, ⟨⟨true,209⟩,⟨true,155⟩⟩], [
        ⟨⟨false,5409072397156⟩,⟨false,5415590802333⟩⟩,
        ⟨⟨true,601217681181⟩,⟨true,600037354196⟩⟩,
        ⟨⟨false,66652803555⟩,⟨false,66835411574⟩⟩, ⟨⟨true,7439858585⟩,⟨true,7413739838⟩⟩,
        ⟨⟨false,825711522⟩,⟨false,829276294⟩⟩, ⟨⟨true,92555651⟩,⟨true,92083934⟩⟩,
        ⟨⟨false,10282415⟩,⟨false,10343514⟩⟩, ⟨⟨true,1157424⟩,⟨true,1149601⟩⟩,
        ⟨⟨false,128673⟩,⟨false,129687⟩⟩, ⟨⟨true,14566⟩,⟨true,14403⟩⟩,
        ⟨⟨false,1592⟩,⟨false,1661⟩⟩, ⟨⟨true,210⟩,⟨true,155⟩⟩, ⟨⟨true,7⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8824248683140⟩,⟨false,8834375742446⟩⟩, [
        ⟨⟨false,8775005750049⟩,⟨false,8785143992574⟩⟩,
        ⟨⟨true,926714194534⟩,⟨true,924913983039⟩⟩,
        ⟨⟨false,98058907759⟩,⟨false,98328037812⟩⟩, ⟨⟨true,10491519937⟩,⟨true,10454405094⟩⟩,
        ⟨⟨false,1120530094⟩,⟨false,1125419375⟩⟩, ⟨⟨true,121334534⟩,⟨true,120708674⟩⟩,
        ⟨⟨false,13065277⟩,⟨false,13143918⟩⟩, ⟨⟨true,1430268⟩,⟨true,1420466⟩⟩,
        ⟨⟨false,155053⟩,⟨false,156320⟩⟩, ⟨⟨true,17190⟩,⟨true,16950⟩⟩,
        ⟨⟨false,1821⟩,⟨false,1938⟩⟩, ⟨⟨true,261⟩,⟨true,156⟩⟩], [
        ⟨⟨false,8824248683140⟩,⟨false,8834375742446⟩⟩,
        ⟨⟨true,931967359023⟩,⟨true,930164081614⟩⟩,
        ⟨⟨false,98621640936⟩,⟨false,98891559867⟩⟩, ⟨⟨true,10552276622⟩,⟨true,10515026773⟩⟩,
        ⟨⟨false,1127091834⟩,⟨false,1132001196⟩⟩, ⟨⟨true,122050746⟩,⟨true,121422098⟩⟩,
        ⟨⟨false,13143169⟩,⟨false,13222179⟩⟩, ⟨⟨true,1438861⟩,⟨true,1428997⟩⟩,
        ⟨⟨false,155989⟩,⟨false,157259⟩⟩, ⟨⟨true,17294⟩,⟨true,17057⟩⟩,
        ⟨⟨false,1831⟩,⟨false,1951⟩⟩, ⟨⟨true,262⟩,⟨true,156⟩⟩, ⟨⟨true,23⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10961764928608⟩,⟨false,10973833471031⟩⟩, [
        ⟨⟨false,10905262353637⟩,⟨false,10917347106775⟩⟩,
        ⟨⟨true,1102382629666⟩,⟨true,1100260047025⟩⟩,
        ⟨⟨false,112528150001⟩,⟨false,112837529557⟩⟩,
        ⟨⟨true,11692917704⟩,⟨true,11651321938⟩⟩, ⟨⟨false,1219780101⟩,⟨false,1225138331⟩⟩,
        ⟨⟨true,129631192⟩,⟨true,128958073⟩⟩, ⟨⟨false,13752517⟩,⟨false,13835823⟩⟩,
        ⟨⟨true,1488115⟩,⟨true,1477831⟩⟩, ⟨⟨false,159833⟩,⟨false,161187⟩⟩,
        ⟨⟨true,17622⟩,⟨true,17326⟩⟩, ⟨⟨false,1829⟩,⟨false,1995⟩⟩, ⟨⟨true,293⟩,⟨true,140⟩⟩], [
        ⟨⟨false,10961764928608⟩,⟨false,10973833471031⟩⟩,
        ⟨⟨true,1108236487936⟩,⟨true,1106110678006⟩⟩,
        ⟨⟨false,113140680527⟩,⟨false,113450911119⟩⟩,
        ⟨⟨true,11757822750⟩,⟨true,11716082679⟩⟩, ⟨⟨false,1226686663⟩,⟨false,1232066103⟩⟩,
        ⟨⟨true,130376321⟩,⟨true,129700289⟩⟩, ⟨⟨false,13832816⟩,⟨false,13916504⟩⟩,
        ⟨⟨true,1496911⟩,⟨true,1486565⟩⟩, ⟨⟨false,160787⟩,⟨false,162144⟩⟩,
        ⟨⟨true,17727⟩,⟨true,17436⟩⟩, ⟨⟨false,1839⟩,⟨false,2008⟩⟩, ⟨⟨true,294⟩,⟨true,140⟩⟩,
        ⟨⟨true,39⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12287973061522⟩,⟨false,12301049519926⟩⟩, [
        ⟨⟨false,12228401374224⟩,⟨false,12241497285451⟩⟩,
        ⟨⟨true,1192358197232⟩,⟨true,1190071328803⟩⟩,
        ⟨⟨false,118646999664⟩,⟨false,118974249428⟩⟩,
        ⟨⟨true,12113003317⟩,⟨true,12069717885⟩⟩, ⟨⟨false,1248490769⟩,⟨false,1253997846⟩⟩,
        ⟨⟨true,131620711⟩,⟨true,130934991⟩⟩, ⟨⟨false,13889078⟩,⟨false,13973450⟩⟩,
        ⟨⟨true,1497682⟩,⟨true,1487276⟩⟩, ⟨⟨false,160467⟩,⟨false,161873⟩⟩,
        ⟨⟨true,17693⟩,⟨true,17346⟩⟩, ⟨⟨false,1813⟩,⟨false,2027⟩⟩, ⟨⟨true,325⟩,⟨true,124⟩⟩], [
        ⟨⟨false,12287973061522⟩,⟨false,12301049519926⟩⟩,
        ⟨⟨true,1198421930216⟩,⟨true,1196131821353⟩⟩,
        ⟨⟨false,119273931150⟩,⟨false,119602049346⟩⟩,
        ⟨⟨true,12178902338⟩,⟨true,12135470241⟩⟩, ⟨⟨false,1255465838⟩,⟨false,1260994371⟩⟩,
        ⟨⟨true,132370608⟩,⟨true,131681956⟩⟩, ⟨⟨false,13969707⟩,⟨false,14054464⟩⟩,
        ⟨⟨true,1506503⟩,⟨true,1496034⟩⟩, ⟨⟨false,161425⟩,⟨false,162834⟩⟩,
        ⟨⟨true,17798⟩,⟨true,17456⟩⟩, ⟨⟨false,1823⟩,⟨false,2040⟩⟩, ⟨⟨true,326⟩,⟨true,124⟩⟩,
        ⟨⟨true,55⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13103653248527⟩,⟨false,13117228723321⟩⟩, [
        ⟨⟨false,13042911329326⟩,⟨false,13056508051813⟩⟩,
        ⟨⟨true,1235902251529⟩,⟨true,1233532901736⟩⟩,
        ⟨⟨false,120980196126⟩,⟨false,121314960664⟩⟩,
        ⟨⟨true,12239575240⟩,⟨true,12195712183⟩⟩, ⟨⟨false,1255333136⟩,⟨false,1260881224⟩⟩,
        ⟨⟨true,131997112⟩,⟨true,131308581⟩⟩, ⟨⟨false,13909567⟩,⟨false,13994153⟩⟩,
        ⟨⟨true,1498848⟩,⟨true,1488385⟩⟩, ⟨⟨false,160505⟩,⟨false,161959⟩⟩,
        ⟨⟨true,17725⟩,⟨true,17330⟩⟩, ⟨⟨false,1797⟩,⟨false,2059⟩⟩, ⟨⟨true,357⟩,⟨true,108⟩⟩], [
        ⟨⟨false,13103653248527⟩,⟨false,13117228723321⟩⟩,
        ⟨⟨true,1242029167669⟩,⟨true,1239656587780⟩⟩,
        ⟨⟨false,121610559477⟩,⟨false,121946196718⟩⟩,
        ⟨⟨true,12305662150⟩,⟨true,12261651931⟩⟩, ⟨⟨false,1262318490⟩,⟨false,1267888076⟩⟩,
        ⟨⟨true,132747576⟩,⟨true,132056113⟩⟩, ⟨⟨false,13990226⟩,⟨false,14075200⟩⟩,
        ⟨⟨true,1507669⟩,⟨true,1497145⟩⟩, ⟨⟨false,161463⟩,⟨false,162920⟩⟩,
        ⟨⟨true,17830⟩,⟨true,17440⟩⟩, ⟨⟨false,1807⟩,⟨false,2072⟩⟩, ⟨⟨true,358⟩,⟨true,108⟩⟩,
        ⟨⟨true,71⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13600971161474⟩,⟨false,13614777209050⟩⟩, [
        ⟨⟨false,13539850341063⟩,⟨false,13553678486157⟩⟩,
        ⟨⟨true,1255203521881⟩,⟨true,1252793107905⟩⟩,
        ⟨⟨false,121735388513⟩,⟨false,122073072375⟩⟩,
        ⟨⟨true,12269683182⟩,⟨true,12225650441⟩⟩, ⟨⟨false,1256532237⟩,⟨false,1262089397⟩⟩,
        ⟨⟨true,132046077⟩,⟨true,131357055⟩⟩, ⟨⟨false,13911523⟩,⟨false,13996176⟩⟩,
        ⟨⟨true,1498954⟩,⟨true,1488442⟩⟩, ⟨⟨false,160489⟩,⟨false,161991⟩⟩,
        ⟨⟨true,17757⟩,⟨true,17314⟩⟩, ⟨⟨false,1781⟩,⟨false,2091⟩⟩, ⟨⟨true,389⟩,⟨true,92⟩⟩], [
        ⟨⟨false,13600971161474⟩,⟨false,13614777209050⟩⟩,
        ⟨⟨true,1261345452506⟩,⟨true,1258931814661⟩⟩,
        ⟨⟨false,122366353484⟩,⟨false,122704910943⟩⟩,
        ⟨⟨true,12335794506⟩,⟨true,12291614517⟩⟩, ⟨⟨false,1263518584⟩,⟨false,1269097245⟩⟩,
        ⟨⟨true,132796580⟩,⟨true,132104624⟩⟩, ⟨⟨false,13992183⟩,⟨false,14077226⟩⟩,
        ⟨⟨true,1507775⟩,⟨true,1497202⟩⟩, ⟨⟨false,161447⟩,⟨false,162952⟩⟩,
        ⟨⟨true,17862⟩,⟨true,17424⟩⟩, ⟨⟨false,1791⟩,⟨false,2104⟩⟩, ⟨⟨true,390⟩,⟨true,92⟩⟩,
        ⟨⟨true,87⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13901547128411⟩,⟨false,13915448025058⟩⟩, [
        ⟨⟨false,13840336155302⟩,⟨false,13854259469327⟩⟩,
        ⟨⟨true,1262457741727⟩,⟨true,1260026804207⟩⟩,
        ⟨⟨false,121914852504⟩,⟨false,122253519705⟩⟩,
        ⟨⟨true,12274293504⟩,⟨true,12230223028⟩⟩, ⟨⟨false,1256651436⟩,⟨false,1262209955⟩⟩,
        ⟨⟨true,132049309⟩,⟨true,131360204⟩⟩, ⟨⟨false,13911584⟩,⟨false,13996287⟩⟩,
        ⟨⟨true,1498986⟩,⟨true,1488426⟩⟩, ⟨⟨false,160473⟩,⟨false,162023⟩⟩,
        ⟨⟨true,17789⟩,⟨true,17298⟩⟩, ⟨⟨false,1765⟩,⟨false,2123⟩⟩, ⟨⟨true,421⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13901547128411⟩,⟨false,13915448025058⟩⟩,
        ⟨⟨true,1268601967724⟩,⟨true,1266167807819⟩⟩,
        ⟨⟨false,122545877353⟩,⟨false,122885418293⟩⟩,
        ⟨⟨true,12340406423⟩,⟨true,12296188699⟩⟩, ⟨⟨false,1263637825⟩,⟨false,1269217846⟩⟩,
        ⟨⟨true,132799815⟩,⟨true,132107775⟩⟩, ⟨⟨false,13992244⟩,⟨false,14077337⟩⟩,
        ⟨⟨true,1507807⟩,⟨true,1497186⟩⟩, ⟨⟨false,161431⟩,⟨false,162984⟩⟩,
        ⟨⟨true,17894⟩,⟨true,17408⟩⟩, ⟨⟨false,1775⟩,⟨false,2136⟩⟩, ⟨⟨true,422⟩,⟨true,76⟩⟩,
        ⟨⟨true,103⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14081633299150⟩,⟨false,14095564370086⟩⟩, [
        ⟨⟨false,14020412826294⟩,⟨false,14034366379989⟩⟩,
        ⟨⟨true,1264144126778⟩,⟨true,1261702691758⟩⟩,
        ⟨⟨false,121933674516⟩,⟨false,122272564446⟩⟩,
        ⟨⟨true,12274530309⟩,⟨true,12230455695⟩⟩, ⟨⟨false,1256654456⟩,⟨false,1262213087⟩⟩,
        ⟨⟨true,132049378⟩,⟨true,131360224⟩⟩, ⟨⟨false,13911568⟩,⟨false,13996319⟩⟩,
        ⟨⟨true,1499018⟩,⟨true,1488410⟩⟩, ⟨⟨false,160457⟩,⟨false,162055⟩⟩,
        ⟨⟨true,17821⟩,⟨true,17282⟩⟩, ⟨⟨false,1749⟩,⟨false,2155⟩⟩, ⟨⟨true,453⟩,⟨true,60⟩⟩], [
        ⟨⟨false,14081633299150⟩,⟨false,14095564370086⟩⟩,
        ⟨⟨true,1270288470149⟩,⟨true,1267843812737⟩⟩,
        ⟨⟨false,122564700896⟩,⟨false,122904464577⟩⟩,
        ⟨⟨true,12340643249⟩,⟨true,12296421388⟩⟩, ⟨⟨false,1263640845⟩,⟨false,1269220978⟩⟩,
        ⟨⟨true,132799884⟩,⟨true,132107795⟩⟩, ⟨⟨false,13992228⟩,⟨false,14077369⟩⟩,
        ⟨⟨true,1507839⟩,⟨true,1497170⟩⟩, ⟨⟨false,161415⟩,⟨false,163016⟩⟩,
        ⟨⟨true,17926⟩,⟨true,17392⟩⟩, ⟨⟨false,1759⟩,⟨false,2168⟩⟩, ⟨⟨true,454⟩,⟨true,60⟩⟩,
        ⟨⟨true,119⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14188583681163⟩,⟨false,14202531673104⟩⟩, [
        ⟨⟨false,14127360595439⟩,⟨false,14141331096835⟩⟩,
        ⟨⟨true,1263557180414⟩,⟨true,1261109712309⟩⟩,
        ⟨⟨false,121938836323⟩,⟨false,122277800491⟩⟩,
        ⟨⟨true,12274479187⟩,⟨true,12230403493⟩⟩, ⟨⟨false,1256654981⟩,⟨false,1262213671⟩⟩,
        ⟨⟨true,132049392⟩,⟨true,131360189⟩⟩, ⟨⟨false,13911552⟩,⟨false,13996351⟩⟩,
        ⟨⟨true,1499035⟩,⟨true,1488379⟩⟩, ⟨⟨false,160441⟩,⟨false,162087⟩⟩,
        ⟨⟨true,17838⟩,⟨true,17251⟩⟩, ⟨⟨false,1733⟩,⟨false,2187⟩⟩, ⟨⟨true,470⟩,⟨true,29⟩⟩], [
        ⟨⟨false,14188583681163⟩,⟨false,14202531673104⟩⟩,
        ⟨⟨true,1269701497838⟩,⟨true,1267250807573⟩⟩,
        ⟨⟨false,122569862980⟩,⟨false,122909700900⟩⟩,
        ⟨⟨true,12340592122⟩,⟨true,12296369182⟩⟩, ⟨⟨false,1263641370⟩,⟨false,1269221562⟩⟩,
        ⟨⟨true,132799898⟩,⟨true,132107760⟩⟩, ⟨⟨false,13992212⟩,⟨false,14077401⟩⟩,
        ⟨⟨true,1507856⟩,⟨true,1497139⟩⟩, ⟨⟨false,161399⟩,⟨false,163048⟩⟩,
        ⟨⟨true,17943⟩,⟨true,17361⟩⟩, ⟨⟨false,1743⟩,⟨false,2200⟩⟩, ⟨⟨true,471⟩,⟨true,29⟩⟩,
        ⟨⟨true,135⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14251542110258⟩,⟨false,14265510031131⟩⟩, [
        ⟨⟨false,14190305248166⟩,⟨false,14204295747772⟩⟩,
        ⟨⟨true,1262271865725⟩,⟨true,1259820400844⟩⟩,
        ⟨⟨false,121966240149⟩,⟨false,122305356608⟩⟩,
        ⟨⟨true,12273871543⟩,⟨true,12229790832⟩⟩, ⟨⟨false,1256668911⟩,⟨false,1262227789⟩⟩,
        ⟨⟨true,132049086⟩,⟨true,131359832⟩⟩, ⟨⟨false,13911539⟩,⟨false,13996386⟩⟩,
        ⟨⟨true,1499051⟩,⟨true,1488347⟩⟩, ⟨⟨false,160425⟩,⟨false,162119⟩⟩,
        ⟨⟨true,17854⟩,⟨true,17219⟩⟩, ⟨⟨false,1717⟩,⟨false,2219⟩⟩, ⟨⟨true,486⟩,⟨false,3⟩⟩], [
        ⟨⟨false,14251542110258⟩,⟨false,14265510031131⟩⟩,
        ⟨⟨true,1268415877632⟩,⟨true,1265961191392⟩⟩,
        ⟨⟨false,122597273819⟩,⟨false,122937264027⟩⟩,
        ⟨⟨true,12339984313⟩,⟨true,12295756353⟩⟩, ⟨⟨false,1263655303⟩,⟨false,1269235682⟩⟩,
        ⟨⟨true,132799592⟩,⟨true,132107403⟩⟩, ⟨⟨false,13992199⟩,⟨false,14077436⟩⟩,
        ⟨⟨true,1507872⟩,⟨true,1497107⟩⟩, ⟨⟨false,161383⟩,⟨false,163080⟩⟩,
        ⟨⟨true,17959⟩,⟨true,17329⟩⟩, ⟨⟨false,1727⟩,⟨false,2232⟩⟩, ⟨⟨true,487⟩,⟨false,3⟩⟩,
        ⟨⟨true,151⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14288281371022⟩,⟨false,14302266904981⟩⟩, [
        ⟨⟨false,14227021034018⟩,⟨false,14241029217025⟩⟩,
        ⟨⟨true,1260970936054⟩,⟨true,1258516706396⟩⟩,
        ⟨⟨false,122013014881⟩,⟨false,122352309277⟩⟩,
        ⟨⟨true,12272165370⟩,⟨true,12228075469⟩⟩, ⟨⟨false,1256731991⟩,⟨false,1262291350⟩⟩,
        ⟨⟨true,132046745⟩,⟨true,131357422⟩⟩, ⟨⟨false,13911606⟩,⟨false,13996501⟩⟩,
        ⟨⟨true,1499067⟩,⟨true,1488315⟩⟩, ⟨⟨false,160409⟩,⟨false,162151⟩⟩,
        ⟨⟨true,17870⟩,⟨true,17187⟩⟩, ⟨⟨false,1701⟩,⟨false,2251⟩⟩, ⟨⟨true,502⟩,⟨false,35⟩⟩], [
        ⟨⟨false,14288281371022⟩,⟨false,14302266904981⟩⟩,
        ⟨⟨true,1267114091747⟩,⟨true,1264656641800⟩⟩,
        ⟨⟨false,122644080219⟩,⟨false,122984248374⟩⟩,
        ⟨⟨true,12338276952⟩,⟨true,12294039801⟩⟩, ⟨⟨false,1263718427⟩,⟨false,1269299288⟩⟩,
        ⟨⟨true,132797248⟩,⟨true,132104992⟩⟩, ⟨⟨false,13992266⟩,⟨false,14077551⟩⟩,
        ⟨⟨true,1507888⟩,⟨true,1497075⟩⟩, ⟨⟨false,161367⟩,⟨false,163112⟩⟩,
        ⟨⟨true,17975⟩,⟨true,17297⟩⟩, ⟨⟨false,1711⟩,⟨false,2264⟩⟩, ⟨⟨true,503⟩,⟨false,35⟩⟩,
        ⟨⟨true,167⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14309533964240⟩,⟨false,14323533244718⟩⟩, [
        ⟨⟨false,14248246250042⟩,⟨false,14262268234055⟩⟩,
        ⟨⟨true,1259898520411⟩,⟨true,1257442335646⟩⟩,
        ⟨⟨false,122067593475⟩,⟨false,122407058089⟩⟩,
        ⟨⟨true,12269367346⟩,⟨true,12225265247⟩⟩, ⟨⟨false,1256876452⟩,⟨false,1262436650⟩⟩,
        ⟨⟨true,132039255⟩,⟨true,131349836⟩⟩, ⟨⟨false,13911975⟩,⟨false,13996921⟩⟩,
        ⟨⟨true,1499071⟩,⟨true,1488271⟩⟩, ⟨⟨false,160393⟩,⟨false,162183⟩⟩,
        ⟨⟨true,17886⟩,⟨true,17155⟩⟩, ⟨⟨false,1685⟩,⟨false,2283⟩⟩, ⟨⟨true,518⟩,⟨false,67⟩⟩], [
        ⟨⟨false,14309533964240⟩,⟨false,14323533244718⟩⟩,
        ⟨⟨true,1266040272646⟩,⟨true,1263580868506⟩⟩,
        ⟨⟨false,122698731281⟩,⟨false,123039069695⟩⟩,
        ⟨⟨true,12335475159⟩,⟨true,12291225804⟩⟩, ⟨⟨false,1263863082⟩,⟨false,1269444786⟩⟩,
        ⟨⟨true,132789750⟩,⟨true,132097394⟩⟩, ⟨⟨false,13992635⟩,⟨false,14077971⟩⟩,
        ⟨⟨true,1507892⟩,⟨true,1497031⟩⟩, ⟨⟨false,161351⟩,⟨false,163144⟩⟩,
        ⟨⟨true,17991⟩,⟨true,17265⟩⟩, ⟨⟨false,1695⟩,⟨false,2296⟩⟩, ⟨⟨true,519⟩,⟨false,67⟩⟩,
        ⟨⟨true,183⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14321721009678⟩,⟨false,14335730268536⟩⟩, [
        ⟨⟨false,14260406854220⟩,⟨false,14274438852216⟩⟩,
        ⟨⟨true,1259099599444⟩,⟨true,1256642003041⟩⟩,
        ⟨⟨false,122120308061⟩,⟨false,122459920771⟩⟩,
        ⟨⟨true,12265873877⟩,⟨true,12221758315⟩⟩, ⟨⟨false,1257108969⟩,⟨false,1262670328⟩⟩,
        ⟨⟨true,132023735⟩,⟨true,131334177⟩⟩, ⟨⟨false,13912994⟩,⟨false,13997995⟩⟩,
        ⟨⟨true,1499025⟩,⟨true,1488176⟩⟩, ⟨⟨false,160377⟩,⟨false,162215⟩⟩,
        ⟨⟨true,17902⟩,⟨true,17123⟩⟩, ⟨⟨false,1669⟩,⟨false,2315⟩⟩, ⟨⟨true,534⟩,⟨false,99⟩⟩], [
        ⟨⟨false,14321721009678⟩,⟨false,14335730268536⟩⟩,
        ⟨⟨true,1265239599334⟩,⟨true,1262778784150⟩⟩,
        ⟨⟨false,122751562504⟩,⟨false,123092049104⟩⟩,
        ⟨⟨true,12331973893⟩,⟨true,12287711061⟩⟩, ⟨⟨false,1264096122⟩,⟨false,1269678989⟩⟩,
        ⟨⟨true,132774195⟩,⟨true,132081697⟩⟩, ⟨⟨false,13993657⟩,⟨false,14079047⟩⟩,
        ⟨⟨true,1507845⟩,⟨true,1496936⟩⟩, ⟨⟨false,161335⟩,⟨false,163176⟩⟩,
        ⟨⟨true,18007⟩,⟨true,17233⟩⟩, ⟨⟨false,1679⟩,⟨false,2328⟩⟩, ⟨⟨true,535⟩,⟨false,99⟩⟩,
        ⟨⟨true,199⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14328648723106⟩,⟨false,14342664876902⟩⟩, [
        ⟨⟨false,14267311801673⟩,⟨false,14281350714370⟩⟩,
        ⟨⟨true,1258540659238⟩,⟨true,1256082048671⟩⟩,
        ⟨⟨false,122165683888⟩,⟨false,122505418037⟩⟩,
        ⟨⟨true,12262179507⟩,⟨true,12218050690⟩⟩, ⟨⟨false,1257410621⟩,⟨false,1262973358⟩⟩,
        ⟨⟨true,131999053⟩,⟨true,131309318⟩⟩, ⟨⟨false,13915000⟩,⟨false,14000060⟩⟩,
        ⟨⟨true,1498880⟩,⟨true,1487983⟩⟩, ⟨⟨false,160366⟩,⟨false,162252⟩⟩,
        ⟨⟨true,17918⟩,⟨true,17091⟩⟩, ⟨⟨false,1653⟩,⟨false,2347⟩⟩, ⟨⟨true,550⟩,⟨false,131⟩⟩], [
        ⟨⟨false,14328648723106⟩,⟨false,14342664876902⟩⟩,
        ⟨⟨true,1264678805521⟩,⟨true,1262216976196⟩⟩,
        ⟨⟨false,122797089685⟩,⟨false,123137697866⟩⟩,
        ⟨⟨true,12328267127⟩,⟨true,12283991018⟩⟩, ⟨⟨false,1264398796⟩,⟨false,1269983040⟩⟩,
        ⟨⟨true,132749429⟩,⟨true,132056753⟩⟩, ⟨⟨false,13995668⟩,⟨false,14081119⟩⟩,
        ⟨⟨true,1507700⟩,⟨true,1496743⟩⟩, ⟨⟨false,161324⟩,⟨false,163213⟩⟩,
        ⟨⟨true,18023⟩,⟨true,17201⟩⟩, ⟨⟨false,1663⟩,⟨false,2360⟩⟩, ⟨⟨true,551⟩,⟨false,131⟩⟩,
        ⟨⟨true,215⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14332552512498⟩,⟨false,14346573258398⟩⟩, [
        ⟨⟨false,14271197474679⟩,⟨false,14285240988238⟩⟩,
        ⟨⟨true,1258166561728⟩,⟨true,1255707236471⟩⟩,
        ⟨⟨false,122201775201⟩,⟨false,122541605174⟩⟩,
        ⟨⟨true,12258690419⟩,⟨true,12214549503⟩⟩, ⟨⟨false,1257748617⟩,⟨false,1263312828⟩⟩,
        ⟨⟨true,131966261⟩,⟨true,131276316⟩⟩, ⟨⟨false,13918168⟩,⟨false,14003296⟩⟩,
        ⟨⟨true,1498593⟩,⟨true,1487646⟩⟩, ⟨⟨false,160373⟩,⟨false,162307⟩⟩,
        ⟨⟨true,17934⟩,⟨true,17059⟩⟩, ⟨⟨false,1637⟩,⟨false,2379⟩⟩, ⟨⟨true,566⟩,⟨false,163⟩⟩], [
        ⟨⟨false,14332552512498⟩,⟨false,14346573258398⟩⟩,
        ⟨⟨true,1264302956569⟩,⟨true,1261840412073⟩⟩,
        ⟨⟨false,122833350677⟩,⟨false,123174054858⟩⟩,
        ⟨⟨true,12324761571⟩,⟨true,12280473328⟩⟩, ⟨⟨false,1264738395⟩,⟨false,1270324113⟩⟩,
        ⟨⟨true,132716483⟩,⟨true,132023593⟩⟩, ⟨⟨false,13998852⟩,⟨false,14084369⟩⟩,
        ⟨⟨true,1507411⟩,⟨true,1496406⟩⟩, ⟨⟨false,161331⟩,⟨false,163268⟩⟩,
        ⟨⟨true,18039⟩,⟨true,17169⟩⟩, ⟨⟨false,1647⟩,⟨false,2392⟩⟩, ⟨⟨true,567⟩,⟨false,163⟩⟩,
        ⟨⟨true,231⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14334733171830⟩,⟨false,14348756887624⟩⟩, [
        ⟨⟨false,14273364536241⟩,⟨false,14287411021730⟩⟩,
        ⟨⟨true,1257924540585⟩,⟨true,1255464722614⟩⟩,
        ⟨⟨false,122228846577⟩,⟨false,122568750009⟩⟩,
        ⟨⟨true,12255657658⟩,⟨true,12211506328⟩⟩, ⟨⟨false,1258088887⟩,⟨false,1263654547⟩⟩,
        ⟨⟨true,131928041⟩,⟨true,131237863⟩⟩, ⟨⟨false,13922448⟩,⟨false,14007650⟩⟩,
        ⟨⟨true,1498132⟩,⟨true,1487133⟩⟩, ⟨⟨false,160404⟩,⟨false,162386⟩⟩,
        ⟨⟨true,17950⟩,⟨true,17027⟩⟩, ⟨⟨false,1621⟩,⟨false,2411⟩⟩, ⟨⟨true,582⟩,⟨false,195⟩⟩], [
        ⟨⟨false,14334733171830⟩,⟨false,14348756887624⟩⟩,
        ⟨⟨true,1264059412054⟩,⟨true,1261596374024⟩⟩,
        ⟨⟨false,122860592984⟩,⟨false,123201370838⟩⟩,
        ⟨⟨true,12321709601⟩,⟨true,12277410904⟩⟩, ⟨⟨false,1265080830⟩,⟨false,1270668000⟩⟩,
        ⟨⟨true,132678021⟩,⟨true,131984896⟩⟩, ⟨⟨false,14003160⟩,⟨false,14088747⟩⟩,
        ⟨⟨true,1506946⟩,⟨true,1495890⟩⟩, ⟨⟨false,161362⟩,⟨false,163347⟩⟩,
        ⟨⟨true,18055⟩,⟨true,17137⟩⟩, ⟨⟨false,1631⟩,⟨false,2424⟩⟩, ⟨⟨true,583⟩,⟨false,195⟩⟩,
        ⟨⟨true,247⟩,⟨false,528⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,127621885367⟩,⟨true,117804817262⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,127621885367⟩,⟨true,117804817262⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z49B1
