import Discharge.CalEarly.P3Z79D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z79B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z79D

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

private def midA : Iv := ⟨⟨false,22656342103237⟩,⟨false,22658380469175⟩⟩
private def halfA : Iv := ⟨⟨false,4014207648932⟩,⟨false,4014270896529⟩⟩
private def midB : Iv := ⟨⟨false,30721302490292⟩,⟨false,30722353297060⟩⟩
private def halfB : Iv := ⟨⟨false,4049701931356⟩,⟨false,4050752738124⟩⟩
private def midDiff : Iv := ⟨⟨true,8064960387058⟩,⟨true,8063972827883⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139966226567⟩,⟨true,4139910516550⟩⟩,
    ⟨⟨false,132035011954⟩,⟨false,132035936585⟩⟩, ⟨⟨false,1178474966⟩,⟨false,1178565820⟩⟩,
    ⟨⟨true,13614935⟩,⟨true,13614808⟩⟩, ⟨⟨true,1046604⟩,⟨true,1046512⟩⟩,
    ⟨⟨false,10904⟩,⟨false,10908⟩⟩, ⟨⟨false,1360⟩,⟨false,1363⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139912060623⟩,⟨false,4139964718353⟩⟩,
    ⟨⟨false,128580200873⟩,⟨false,128616209050⟩⟩, ⟨⟨false,1395960746⟩,⟨false,1396630619⟩⟩,
    ⟨⟨true,11333424⟩,⟨true,11320826⟩⟩, ⟨⟨true,1197334⟩,⟨true,1196068⟩⟩,
    ⟨⟨false,4258⟩,⟨false,4280⟩⟩, ⟨⟨false,1750⟩,⟨false,1757⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1833005749980⟩,⟨false,1833608884028⟩⟩, [
        ⟨⟨false,1821501742866⟩,⟨false,1822110902110⟩⟩,
        ⟨⟨true,204326648756⟩,⟨true,204158987323⟩⟩,
        ⟨⟨false,22914192571⟩,⟨false,22944397795⟩⟩, ⟨⟨true,2580030597⟩,⟨true,2575329556⟩⟩,
        ⟨⟨false,289832703⟩,⟨false,290511804⟩⟩, ⟨⟨true,32755702⟩,⟨true,32661897⟩⟩,
        ⟨⟨false,3685581⟩,⟨false,3698178⟩⟩, ⟨⟨true,418090⟩,⟨true,416409⟩⟩,
        ⟨⟨false,47096⟩,⟨false,47339⟩⟩, ⟨⟨true,5387⟩,⟨true,5314⟩⟩,
        ⟨⟨false,578⟩,⟨false,632⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1833005749980⟩,⟨false,1833608884028⟩⟩,
        ⟨⟨true,205619575192⟩,⟨true,205451934660⟩⟩,
        ⟨⟨false,23059704597⟩,⟨false,23089982795⟩⟩, ⟨⟨true,2596445691⟩,⟨true,2591727769⟩⟩,
        ⟨⟨false,291683107⟩,⟨false,292365105⟩⟩, ⟨⟨true,32965215⟩,⟨true,32870973⟩⟩,
        ⟨⟨false,3709234⟩,⟨false,3721896⟩⟩, ⟨⟨true,420778⟩,⟨true,419088⟩⟩,
        ⟨⟨false,47399⟩,⟨false,47647⟩⟩, ⟨⟨true,5421⟩,⟨true,5346⟩⟩,
        ⟨⟨false,584⟩,⟨false,636⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3167219486039⟩,⟨false,3168210917462⟩⟩, [
        ⟨⟨false,3149362469490⟩,⟨false,3150364260123⟩⟩,
        ⟨⟨true,333985874579⟩,⟨true,333707517628⟩⟩,
        ⟨⟨false,35576353577⟩,⟨false,35624621661⟩⟩, ⟨⟨true,3822378384⟩,⟨true,3815182767⟩⟩,
        ⟨⟨false,411454073⟩,⟨false,412450756⟩⟩, ⟨⟨true,44745554⟩,⟨true,44613191⟩⟩,
        ⟨⟨false,4862015⟩,⟨false,4879174⟩⟩, ⟨⟨true,534630⟩,⟨true,532394⟩⟩,
        ⟨⟨false,58532⟩,⟨false,58876⟩⟩, ⟨⟨true,6551⟩,⟨true,6424⟩⟩,
        ⟨⟨false,667⟩,⟨false,769⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3167219486039⟩,⟨false,3168210917462⟩⟩,
        ⟨⟨true,335900819938⟩,⟨true,335622543516⟩⟩,
        ⟨⟨false,35782887857⟩,⟨false,35831259644⟩⟩, ⟨⟨true,3844796665⟩,⟨true,3837577470⟩⟩,
        ⟨⟨false,413894761⟩,⟨false,414895368⟩⟩, ⟨⟨true,45013409⟩,⟨true,44880472⟩⟩,
        ⟨⟨false,4891419⟩,⟨false,4908661⟩⟩, ⟨⟨true,537891⟩,⟨true,535642⟩⟩,
        ⟨⟨false,58891⟩,⟨false,59240⟩⟩, ⟨⟨true,6593⟩,⟨true,6460⟩⟩,
        ⟨⟨false,673⟩,⟨false,773⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4130319622205⟩,⟨false,4131554783117⟩⟩, [
        ⟨⟨false,4109140629652⟩,⟨false,4110389082336⟩⟩,
        ⟨⟨true,413692319629⟩,⟨true,413341201634⟩⟩,
        ⟨⟨false,42200536789⟩,⟨false,42259326663⟩⟩, ⟨⟨true,4376049657⟩,⟨true,4367593821⟩⟩,
        ⟨⟨false,457635640⟩,⟨false,458770555⟩⟩, ⟨⟨true,48630155⟩,⟨true,48483351⟩⟩,
        ⟨⟨false,5187103⟩,⟨false,5205753⟩⟩, ⟨⟨true,562163⟩,⟨true,559752⟩⟩,
        ⟨⟨false,60819⟩,⟨false,61226⟩⟩, ⟨⟨true,6772⟩,⟨true,6596⟩⟩,
        ⟨⟨false,659⟩,⟨false,810⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4130319622205⟩,⟨false,4131554783117⟩⟩,
        ⟨⟨true,415884244657⟩,⟨true,415533259217⟩⟩,
        ⟨⟨false,42430231085⟩,⟨false,42489136825⟩⟩, ⟨⟨true,4400411278⟩,⟨true,4391929427⟩⟩,
        ⟨⟨false,460239371⟩,⟨false,461378534⟩⟩, ⟨⟨true,48911773⟩,⟨true,48764364⟩⟩,
        ⟨⟨false,5217666⟩,⟨false,5236400⟩⟩, ⟨⟨true,565520⟩,⟨true,563100⟩⟩,
        ⟨⟨false,61185⟩,⟨false,61595⟩⟩, ⟨⟨true,6814⟩,⟨true,6632⟩⟩,
        ⟨⟨false,665⟩,⟨false,814⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4819768290189⟩,⟨false,4821151787110⟩⟩, [
        ⟨⟨false,4796974032734⟩,⟨false,4798372683526⟩⟩,
        ⟨⟨true,460726207776⟩,⟨true,460327342444⟩⟩,
        ⟨⟨false,45422401808⟩,⟨false,45487119079⟩⟩, ⟨⟨true,4598396701⟩,⟨true,4589344505⟩⟩,
        ⟨⟨false,472953739⟩,⟨false,474143295⟩⟩, ⟨⟨true,49696819⟩,⟨true,49545242⟩⟩,
        ⟨⟨false,5260955⟩,⟨false,5280036⟩⟩, ⟨⟨true,567375⟩,⟨true,564885⟩⟩,
        ⟨⟨false,61157⟩,⟨false,61615⟩⟩, ⟨⟨true,6821⟩,⟨true,6597⟩⟩,
        ⟨⟨false,643⟩,⟨false,842⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4819768290189⟩,⟨false,4821151787110⟩⟩,
        ⟨⟨true,463029273708⟩,⟨true,462630574112⟩⟩,
        ⟨⟨false,45659775839⟩,⟨false,45724613439⟩⟩, ⟨⟨true,4623291502⟩,⟨true,4614212498⟩⟩,
        ⟨⟨false,475594507⟩,⟨false,476788397⟩⟩, ⟨⟨true,49981031⟩,⟨true,49828840⟩⟩,
        ⟨⟨false,5291698⟩,⟨false,5310866⟩⟩, ⟨⟨true,570743⟩,⟨true,568246⟩⟩,
        ⟨⟨false,61523⟩,⟨false,61984⟩⟩, ⟨⟨true,6863⟩,⟨true,6633⟩⟩,
        ⟨⟨false,649⟩,⟨false,846⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5309227928229⟩,⟨false,5310698197788⟩⟩, [
        ⟨⟨false,5285725850481⟩,⟨false,5287212368042⟩⟩,
        ⟨⟨true,486945115203⟩,⟨true,486514898291⟩⟩,
        ⟨⟨false,46834309759⟩,⟨false,46902209437⟩⟩, ⟨⟨true,4675238785⟩,⟨true,4665929971⟩⟩,
        ⟨⟨false,477132252⟩,⟨false,478340588⟩⟩, ⟨⟨true,49927395⟩,⟨true,49774487⟩⟩,
        ⟨⟨false,5273586⟩,⟨false,5292789⟩⟩, ⟨⟨true,568105⟩,⟨true,565561⟩⟩,
        ⟨⟨false,61172⟩,⟨false,61678⟩⟩, ⟨⟨true,6853⟩,⟨true,6581⟩⟩,
        ⟨⟨false,627⟩,⟨false,874⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5309227928229⟩,⟨false,5310698197788⟩⟩,
        ⟨⟨true,489286558348⟩,⟨true,488856523952⟩⟩,
        ⟨⟨false,47073778580⟩,⟨false,47141800071⟩⟩, ⟨⟨true,4700248739⟩,⟨true,4690912899⟩⟩,
        ⟨⟨false,479779356⟩,⟨false,480992047⟩⟩, ⟨⟨true,50211961⟩,⟨true,50058436⟩⟩,
        ⟨⟨false,5304347⟩,⟨false,5323636⟩⟩, ⟨⟨true,571473⟩,⟨true,568924⟩⟩,
        ⟨⟨false,61538⟩,⟨false,62047⟩⟩, ⟨⟨true,6895⟩,⟨true,6617⟩⟩,
        ⟨⟨false,633⟩,⟨false,878⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5653828732723⟩,⟨false,5655347060479⟩⟩, [
        ⟨⟨false,5630063804957⟩,⟨false,5631598956998⟩⟩,
        ⟨⟨true,500319789492⟩,⟨true,499868912324⟩⟩,
        ⟨⟨false,47358432958⟩,⟨false,47427915085⟩⟩, ⟨⟨true,4696140000⟩,⟨true,4686736327⟩⟩,
        ⟨⟨false,477967070⟩,⟨false,479180582⟩⟩, ⟨⟨true,49961507⟩,⟨true,49808301⟩⟩,
        ⟨⟨false,5274947⟩,⟨false,5294208⟩⟩, ⟨⟨true,568187⟩,⟨true,565593⟩⟩,
        ⟨⟨false,61156⟩,⟨false,61710⟩⟩, ⟨⟨true,6885⟩,⟨true,6565⟩⟩,
        ⟨⟨false,611⟩,⟨false,906⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5653828732723⟩,⟨false,5655347060479⟩⟩,
        ⟨⟨true,502671660540⟩,⟨true,502220972321⟩⟩,
        ⟨⟨false,47598320441⟩,⟨false,47667924806⟩⟩, ⟨⟨true,4721166967⟩,⟨true,4711736221⟩⟩,
        ⟨⟨false,480614870⟩,⟨false,481832740⟩⟩, ⟨⟨true,50246101⟩,⟨true,50092280⟩⟩,
        ⟨⟨false,5305708⟩,⟨false,5325058⟩⟩, ⟨⟨true,571555⟩,⟨true,568956⟩⟩,
        ⟨⟨false,61522⟩,⟨false,62079⟩⟩, ⟨⟨true,6927⟩,⟨true,6601⟩⟩,
        ⟨⟨false,617⟩,⟨false,910⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5894431236851⟩,⟨false,5895974030377⟩⟩, [
        ⟨⟨false,5870595026819⟩,⟨false,5872154894009⟩⟩,
        ⟨⟨true,506085676246⟩,⟨true,505621092639⟩⟩,
        ⟨⟨false,47500385224⟩,⟨false,47570546076⟩⟩, ⟨⟨true,4699768634⟩,⟨true,4690338638⟩⟩,
        ⟨⟨false,478060704⟩,⟨false,479275183⟩⟩, ⟨⟨true,49964044⟩,⟨true,49810765⟩⟩,
        ⟨⟨false,5274990⟩,⟨false,5294299⟩⟩, ⟨⟨true,568219⟩,⟨true,565577⟩⟩,
        ⟨⟨false,61140⟩,⟨false,61742⟩⟩, ⟨⟨true,6917⟩,⟨true,6549⟩⟩,
        ⟨⟨false,595⟩,⟨false,938⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5894431236851⟩,⟨false,5895974030377⟩⟩,
        ⟨⟨true,508439354592⟩,⟨true,507974961420⟩⟩,
        ⟨⟨false,47740319730⟩,⟨false,47810602911⟩⟩, ⟨⟨true,4724796856⟩,⟨true,4715339781⟩⟩,
        ⟨⟨false,480708538⟩,⟨false,481927374⟩⟩, ⟨⟨true,50248639⟩,⟨true,50094745⟩⟩,
        ⟨⟨false,5305751⟩,⟨false,5325149⟩⟩, ⟨⟨true,571587⟩,⟨true,568940⟩⟩,
        ⟨⟨false,61506⟩,⟨false,62111⟩⟩, ⟨⟨true,6959⟩,⟨true,6585⟩⟩,
        ⟨⟨false,601⟩,⟨false,942⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6061028726140⟩,⟨false,6062582174817⟩⟩, [
        ⟨⟨false,6037184188800⟩,⟨false,6038754769959⟩⟩,
        ⟨⟨true,507590709711⟩,⟨true,507116946359⟩⟩,
        ⟨⟨false,47516885406⟩,⟨false,47587236212⟩⟩, ⟨⟨true,4699973607⟩,⟨true,4690540130⟩⟩,
        ⟨⟨false,478063294⟩,⟨false,479277871⟩⟩, ⟨⟨true,49964107⟩,⟨true,49810779⟩⟩,
        ⟨⟨false,5274974⟩,⟨false,5294331⟩⟩, ⟨⟨true,568251⟩,⟨true,565561⟩⟩,
        ⟨⟨false,61124⟩,⟨false,61774⟩⟩, ⟨⟨true,6949⟩,⟨true,6533⟩⟩,
        ⟨⟨false,579⟩,⟨false,970⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6061028726140⟩,⟨false,6062582174817⟩⟩,
        ⟨⟨true,509944489675⟩,⟨true,509470916760⟩⟩,
        ⟨⟨false,47756821227⟩,⟨false,47827294369⟩⟩, ⟨⟨true,4725001846⟩,⟨true,4715541291⟩⟩,
        ⟨⟨false,480711128⟩,⟨false,481930062⟩⟩, ⟨⟨true,50248702⟩,⟨true,50094759⟩⟩,
        ⟨⟨false,5305735⟩,⟨false,5325181⟩⟩, ⟨⟨true,571619⟩,⟨true,568924⟩⟩,
        ⟨⟨false,61490⟩,⟨false,62143⟩⟩, ⟨⟨true,6991⟩,⟨true,6569⟩⟩,
        ⟨⟨false,585⟩,⟨false,974⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6175425324693⟩,⟨false,6176986047646⟩⟩, [
        ⟨⟨false,6151577648854⟩,⟨false,6153155534021⟩⟩,
        ⟨⟨true,506907893706⟩,⟨true,506427898957⟩⟩,
        ⟨⟨false,47523090665⟩,⟨false,47593525177⟩⟩, ⟨⟨true,4699909954⟩,⟨true,4690475208⟩⟩,
        ⟨⟨false,478063976⟩,⟨false,479278613⟩⟩, ⟨⟨true,49964120⟩,⟨true,49810744⟩⟩,
        ⟨⟨false,5274958⟩,⟨false,5294363⟩⟩, ⟨⟨true,568268⟩,⟨true,565530⟩⟩,
        ⟨⟨false,61108⟩,⟨false,61806⟩⟩, ⟨⟨true,6966⟩,⟨true,6502⟩⟩,
        ⟨⟨false,563⟩,⟨false,1002⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6175425324693⟩,⟨false,6176986047646⟩⟩,
        ⟨⟨true,509261641384⟩,⟨true,508781837361⟩⟩,
        ⟨⟨false,47763026839⟩,⟨false,47833583686⟩⟩, ⟨⟨true,4724938189⟩,⟨true,4715476365⟩⟩,
        ⟨⟨false,480711810⟩,⟨false,481930804⟩⟩, ⟨⟨true,50248715⟩,⟨true,50094724⟩⟩,
        ⟨⟨false,5305719⟩,⟨false,5325213⟩⟩, ⟨⟨true,571636⟩,⟨true,568893⟩⟩,
        ⟨⟨false,61474⟩,⟨false,62175⟩⟩, ⟨⟨true,7008⟩,⟨true,6538⟩⟩,
        ⟨⟨false,569⟩,⟨false,1006⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6253324526175⟩,⟨false,6254893483826⟩⟩, [
        ⟨⟨false,6229458792931⟩,⟨false,6231044995201⟩⟩,
        ⟨⟨true,505269345183⟩,⟨true,504785057480⟩⟩,
        ⟨⟨false,47559032286⟩,⟨false,47629638689⟩⟩, ⟨⟨true,4699091402⟩,⟨true,4689650658⟩⟩,
        ⟨⟨false,478083232⟩,⟨false,479298083⟩⟩, ⟨⟨true,49963678⟩,⟨true,49810250⟩⟩,
        ⟨⟨false,5274948⟩,⟨false,5294401⟩⟩, ⟨⟨true,568284⟩,⟨true,565498⟩⟩,
        ⟨⟨false,61092⟩,⟨false,61838⟩⟩, ⟨⟨true,6982⟩,⟨true,6470⟩⟩,
        ⟨⟨false,547⟩,⟨false,1034⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6253324526175⟩,⟨false,6254893483826⟩⟩,
        ⟨⟨true,507622681481⟩,⟨true,507138585595⟩⟩,
        ⟨⟨false,47798978148⟩,⟨false,47869706876⟩⟩, ⟨⟨true,4724119401⟩,⟨true,4714651579⟩⟩,
        ⟨⟨false,480731070⟩,⟨false,481950281⟩⟩, ⟨⟨true,50248273⟩,⟨true,50094230⟩⟩,
        ⟨⟨false,5305709⟩,⟨false,5325251⟩⟩, ⟨⟨true,571652⟩,⟨true,568861⟩⟩,
        ⟨⟨false,61458⟩,⟨false,62207⟩⟩, ⟨⟨true,7024⟩,⟨true,6506⟩⟩,
        ⟨⟨false,553⟩,⟨false,1038⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6305930770032⟩,⟨false,6307507520882⟩⟩, [
        ⟨⟨false,6282030027277⟩,⟨false,6283624118371⟩⟩,
        ⟨⟨true,503367556099⟩,⟨true,502880274839⟩⟩,
        ⟨⟨false,47628828303⟩,⟨false,47699640336⟩⟩, ⟨⟨true,4696493760⟩,⟨true,4687041788⟩⟩,
        ⟨⟨false,478181190⟩,⟨false,479396651⟩⟩, ⟨⟨true,49959959⟩,⟨true,49806456⟩⟩,
        ⟨⟨false,5275069⟩,⟨false,5294570⟩⟩, ⟨⟨true,568300⟩,⟨true,565466⟩⟩,
        ⟨⟨false,61076⟩,⟨false,61870⟩⟩, ⟨⟨true,6998⟩,⟨true,6438⟩⟩,
        ⟨⟨false,531⟩,⟨false,1066⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6305930770032⟩,⟨false,6307507520882⟩⟩,
        ⟨⟨true,505719589426⟩,⟨true,505232501734⟩⟩,
        ⟨⟨false,47868823318⟩,⟨false,47939757669⟩⟩, ⟨⟨true,4721519883⟩,⟨true,4712040829⟩⟩,
        ⟨⟨false,480829103⟩,⟨false,482048922⟩⟩, ⟨⟨true,50244550⟩,⟨true,50090433⟩⟩,
        ⟨⟨false,5305830⟩,⟨false,5325420⟩⟩, ⟨⟨true,571668⟩,⟨true,568829⟩⟩,
        ⟨⟨false,61442⟩,⟨false,62239⟩⟩, ⟨⟨true,7040⟩,⟨true,6474⟩⟩,
        ⟨⟨false,537⟩,⟨false,1070⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6341161851472⟩,⟨false,6342745327421⟩⟩, [
        ⟨⟨false,6317214209367⟩,⟨false,6318815113793⟩⟩,
        ⟨⟨true,501559881473⟩,⟨true,501070490766⟩⟩,
        ⟨⟨false,47722372988⟩,⟨false,47793388331⟩⟩, ⟨⟨true,4691618095⟩,⟨true,4682150896⟩⟩,
        ⟨⟨false,478437087⟩,⟨false,479653630⟩⟩, ⟨⟨true,49946456⟩,⟨true,49792840⟩⟩,
        ⟨⟨false,5275766⟩,⟨false,5295318⟩⟩, ⟨⟨true,568285⟩,⟨true,565403⟩⟩,
        ⟨⟨false,61060⟩,⟨false,61902⟩⟩, ⟨⟨true,7014⟩,⟨true,6406⟩⟩,
        ⟨⟨false,515⟩,⟨false,1098⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6341161851472⟩,⟨false,6342745327421⟩⟩,
        ⟨⟨true,503909470451⟩,⟨true,503420275347⟩⟩,
        ⟨⟨false,47962496306⟩,⟨false,48033633978⟩⟩, ⟨⟨true,4716637437⟩,⟨true,4707143147⟩⟩,
        ⟨⟨false,481085359⟩,⟨false,482306261⟩⟩, ⟨⟨true,50231030⟩,⟨true,50076798⟩⟩,
        ⟨⟨false,5306527⟩,⟨false,5326168⟩⟩, ⟨⟨true,571653⟩,⟨true,568766⟩⟩,
        ⟨⟨false,61426⟩,⟨false,62271⟩⟩, ⟨⟨true,7056⟩,⟨true,6442⟩⟩,
        ⟨⟨false,521⟩,⟨false,1102⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6364560945709⟩,⟨false,6366149895644⟩⟩, [
        ⟨⟨false,6340561092017⟩,⟨false,6342167542638⟩⟩,
        ⟨⟨true,500003942120⟩,⟨true,499513053148⟩⟩,
        ⟨⟨false,47826514113⟩,⟨false,47897712291⟩⟩, ⟨⟨true,4684617528⟩,⟨true,4675132724⟩⟩,
        ⟨⟨false,478909684⟩,⟨false,480127798⟩⟩, ⟨⟨true,49914438⟩,⟨true,49760646⟩⟩,
        ⟨⟨false,5277925⟩,⟨false,5297533⟩⟩, ⟨⟨true,568161⟩,⟨true,565228⟩⟩,
        ⟨⟨false,61046⟩,⟨false,61936⟩⟩, ⟨⟨true,7030⟩,⟨true,6374⟩⟩,
        ⟨⟨false,499⟩,⟨false,1130⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6364560945709⟩,⟨false,6366149895644⟩⟩,
        ⟨⟨true,502350021425⟩,⟨true,501859330006⟩⟩,
        ⟨⟨false,48066874383⟩,⟨false,48138194921⟩⟩, ⟨⟨true,4709620804⟩,⟨true,4700108898⟩⟩,
        ⟨⟨false,481559051⟩,⟨false,482781525⟩⟩, ⟨⟨true,50198937⟩,⟨true,50044528⟩⟩,
        ⟨⟨false,5308690⟩,⟨false,5328389⟩⟩, ⟨⟨true,571527⟩,⟨true,568591⟩⟩,
        ⟨⟨false,61412⟩,⟨false,62305⟩⟩, ⟨⟨true,7072⟩,⟨true,6410⟩⟩,
        ⟨⟨false,505⟩,⟨false,1134⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6379972857318⟩,⟨false,6381566081067⟩⟩, [
        ⟨⟨false,6355921092617⟩,⟨false,6357531871453⟩⟩,
        ⟨⟨true,498744803308⟩,⟨true,498252834385⟩⟩,
        ⟨⟨false,47930027106⟩,⟨false,48001380838⟩⟩, ⟨⟨true,4676083141⟩,⟨true,4666580132⟩⟩,
        ⟨⟨false,479615342⟩,⟨false,480835416⟩⟩, ⟨⟨true,49855944⟩,⟨true,49701912⟩⟩,
        ⟨⟨false,5282768⟩,⟨false,5302441⟩⟩, ⟨⟨true,567780⟩,⟨true,564795⟩⟩,
        ⟨⟨false,61056⟩,⟨false,61994⟩⟩, ⟨⟨true,7046⟩,⟨true,6342⟩⟩,
        ⟨⟨false,483⟩,⟨false,1162⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6379972857318⟩,⟨false,6381566081067⟩⟩,
        ⟨⟨true,501086602631⟩,⟨true,500594833073⟩⟩,
        ⟨⟨false,48170741261⟩,⟨false,48242217442⟩⟩, ⟨⟨true,4701057073⟩,⟨true,4691526936⟩⟩,
        ⟨⟨false,482267150⟩,⟨false,483491586⟩⟩, ⟨⟨true,50140239⟩,⟨true,49985589⟩⟩,
        ⟨⟨false,5313548⟩,⟨false,5333317⟩⟩, ⟨⟨true,571143⟩,⟨true,568156⟩⟩,
        ⟨⟨false,61422⟩,⟨false,62363⟩⟩, ⟨⟨true,7088⟩,⟨true,6378⟩⟩,
        ⟨⟨false,489⟩,⟨false,1166⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6390039817772⟩,⟨false,6391636272852⟩⟩, [
        ⟨⟨false,6365940296356⟩,⟨false,6367554344844⟩⟩,
        ⟨⟨true,497769246766⟩,⟨true,497276486334⟩⟩,
        ⟨⟨false,48025209861⟩,⟨false,48096691188⟩⟩, ⟨⟨true,4666777246⟩,⟨true,4657256723⟩⟩,
        ⟨⟨false,480527045⟩,⟨false,481749327⟩⟩, ⟨⟨true,49766461⟩,⟨true,49612122⟩⟩,
        ⟨⟨false,5291547⟩,⟨false,5311301⟩⟩, ⟨⟨true,566934⟩,⟨true,563899⟩⟩,
        ⟨⟨false,61117⟩,⟨false,62103⟩⟩, ⟨⟨true,7062⟩,⟨true,6310⟩⟩,
        ⟨⟨false,467⟩,⟨false,1194⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6390039817772⟩,⟨false,6391636272852⟩⟩,
        ⟨⟨true,500106376873⟩,⟨true,499613817143⟩⟩,
        ⟨⟨false,48266381460⟩,⟨false,48337985362⟩⟩, ⟨⟨true,4691706268⟩,⟨true,4682158582⟩⟩,
        ⟨⟨false,483183271⟩,⟨false,484409921⟩⟩, ⟨⟨true,50050321⟩,⟨true,49895366⟩⟩,
        ⟨⟨false,5322371⟩,⟨false,5342219⟩⟩, ⟨⟨true,570294⟩,⟨true,567258⟩⟩,
        ⟨⟨false,61483⟩,⟨false,62473⟩⟩, ⟨⟨true,7104⟩,⟨true,6346⟩⟩,
        ⟨⟨false,473⟩,⟨false,1198⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6396560973996⟩,⟨false,6398159809125⟩⟩, [
        ⟨⟨false,6372419976925⟩,⟨false,6374036430781⟩⟩,
        ⟨⟨true,497038179336⟩,⟨true,496544841230⟩⟩,
        ⟨⟨false,48107819173⟩,⟨false,48179402316⟩⟩, ⟨⟨true,4657428199⟩,⟨true,4647891715⟩⟩,
        ⟨⟨false,481586724⟩,⟨false,482811341⟩⟩, ⟨⟨true,49646181⟩,⟨true,49491484⟩⟩,
        ⟨⟨false,5305201⟩,⟨false,5325047⟩⟩, ⟨⟨true,565399⟩,⟨true,562313⟩⟩,
        ⟨⟨false,61271⟩,⟨false,62305⟩⟩, ⟨⟨true,7066⟩,⟨true,6266⟩⟩,
        ⟨⟨false,451⟩,⟨false,1226⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6396560973996⟩,⟨false,6398159809125⟩⟩,
        ⟨⟨true,499370615449⟩,⟨true,498877478830⟩⟩,
        ⟨⟨false,48349522826⟩,⟨false,48421228717⟩⟩, ⟨⟨true,4682296817⟩,⟨true,4672733126⟩⟩,
        ⟨⟨false,484249820⟩,⟨false,485478810⟩⟩, ⟨⟨true,49929261⟩,⟨true,49773944⟩⟩,
        ⟨⟨false,5336115⟩,⟨false,5356053⟩⟩, ⟨⟨true,568751⟩,⟨true,565659⟩⟩,
        ⟨⟨false,61637⟩,⟨false,62676⟩⟩, ⟨⟨true,7108⟩,⟨true,6301⟩⟩,
        ⟨⟨false,457⟩,⟨false,1230⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5176418582648⟩,⟨false,5182652562387⟩⟩, [
        ⟨⟨false,5145570572029⟩,⟨false,5151809369974⟩⟩,
        ⟨⟨true,562915718745⟩,⟨true,561803970491⟩⟩,
        ⟨⟨false,61421572009⟩,⟨false,61590845095⟩⟩, ⟨⟨true,6747958163⟩,⟨true,6724129964⟩⟩,
        ⟨⟨false,737095327⟩,⟨false,740296027⟩⟩, ⟨⟨true,81321978⟩,⟨true,80905132⟩⟩,
        ⟨⟨false,8891695⟩,⟨false,8944836⟩⟩, ⟨⟨true,985135⟩,⟨true,978440⟩⟩,
        ⟨⟨false,107788⟩,⟨false,108647⟩⟩, ⟨⟨true,12013⟩,⟨true,11869⟩⟩,
        ⟨⟨false,1288⟩,⟨false,1352⟩⟩, ⟨⟨true,172⟩,⟨true,118⟩⟩], [
        ⟨⟨false,5176418582648⟩,⟨false,5182652562387⟩⟩,
        ⟨⟨true,566294959423⟩,⟨true,565181084020⟩⟩,
        ⟨⟨false,61791772140⟩,⟨false,61961573319⟩⟩, ⟨⟨true,6788683197⟩,⟨true,6764764233⟩⟩,
        ⟨⟨false,741561185⟩,⟨false,744775517⟩⟩, ⟨⟨true,81815318⟩,⟨true,81396567⟩⟩,
        ⟨⟨false,8945841⟩,⟨false,8999236⟩⟩, ⟨⟨true,991142⟩,⟨true,984414⟩⟩,
        ⟨⟨false,108446⟩,⟨false,109310⟩⟩, ⟨⟨true,12089⟩,⟨true,11942⟩⟩,
        ⟨⟨false,1295⟩,⟨false,1360⟩⟩, ⟨⟨true,174⟩,⟨true,119⟩⟩, ⟨⟨true,11⟩,⟨false,43⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8461005382286⟩,⟨false,8470706799840⟩⟩, [
        ⟨⟨false,8415275416268⟩,⟨false,8424987761981⟩⟩,
        ⟨⟨true,874585204670⟩,⟨true,872883340585⟩⟩,
        ⟨⟨false,91070749395⟩,⟨false,91321421821⟩⟩, ⟨⟨true,9589063331⟩,⟨true,9555021892⟩⟩,
        ⟨⟨false,1007860048⟩,⟨false,1012274944⟩⟩, ⟨⟨true,107403625⟩,⟨true,106847306⟩⟩,
        ⟨⟨false,11381414⟩,⟨false,11450226⟩⟩, ⟨⟨true,1226218⟩,⟨true,1217766⟩⟩,
        ⟨⟨false,130818⟩,⟨false,131894⟩⟩, ⟨⟨true,14281⟩,⟨true,14068⟩⟩,
        ⟨⟨false,1477⟩,⟨false,1593⟩⟩, ⟨⟨true,218⟩,⟨true,113⟩⟩], [
        ⟨⟨false,8461005382286⟩,⟨false,8470706799840⟩⟩,
        ⟨⟨true,879386019034⟩,⟨true,877681387982⟩⟩,
        ⟨⟨false,91576857813⟩,⟨false,91828238382⟩⟩, ⟨⟨true,9642838764⟩,⟨true,9608677744⟩⟩,
        ⟨⟨false,1013575628⟩,⟨false,1018008051⟩⟩, ⟨⟨true,108017587⟩,⟨true,107458880⟩⟩,
        ⟨⟨false,11447126⟩,⟨false,11516253⟩⟩, ⟨⟨true,1233347⟩,⟨true,1224853⟩⟩,
        ⟨⟨false,131584⟩,⟨false,132669⟩⟩, ⟨⟨true,14366⟩,⟨true,14151⟩⟩,
        ⟨⟨false,1485⟩,⟨false,1603⟩⟩, ⟨⟨true,220⟩,⟨true,114⟩⟩, ⟨⟨true,27⟩,⟨false,75⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10527581799331⟩,⟨false,10539157817543⟩⟩, [
        ⟨⟨false,10475051995115⟩,⟨false,10486643733284⟩⟩,
        ⟨⟨true,1041767525934⟩,⟨true,1039758374943⟩⟩,
        ⟨⟨false,104624150006⟩,⟨false,104912621651⟩⟩,
        ⟨⟨true,10696710610⟩,⟨true,10658525354⟩⟩, ⟨⟨false,1097923312⟩,⟨false,1102765165⟩⟩,
        ⟨⟨true,114813943⟩,⟨true,114215263⟩⟩, ⟨⟨false,11985553⟩,⟨false,12058491⟩⟩,
        ⟨⟨true,1276276⟩,⟨true,1267399⟩⟩, ⟨⟨false,134884⟩,⟨false,136043⟩⟩,
        ⟨⟨true,14648⟩,⟨true,14378⟩⟩, ⟨⟨false,1478⟩,⟨false,1646⟩⟩, ⟨⟨true,250⟩,⟨true,97⟩⟩], [
        ⟨⟨false,10527581799331⟩,⟨false,10539157817543⟩⟩,
        ⟨⟨true,1047122124030⟩,⟨true,1045110061683⟩⟩,
        ⟨⟨false,105175444440⟩,⟨false,105464680460⟩⟩,
        ⟨⟨true,10754190989⟩,⟨true,10715877851⟩⟩, ⟨⟨false,1103942012⟩,⟨false,1108802378⟩⟩,
        ⟨⟨true,115452921⟩,⟨true,114851747⟩⟩, ⟨⟨false,12053316⟩,⟨false,12126579⟩⟩,
        ⟨⟨true,1283573⟩,⟨true,1274658⟩⟩, ⟨⟨false,135665⟩,⟨false,136833⟩⟩,
        ⟨⟨true,14734⟩,⟨true,14463⟩⟩, ⟨⟨false,1488⟩,⟨false,1656⟩⟩, ⟨⟨true,252⟩,⟨true,98⟩⟩,
        ⟨⟨true,43⟩,⟨false,107⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11816844933177⟩,⟨false,11829398997519⟩⟩, [
        ⟨⟨false,11761424426451⟩,⟨false,11773997301450⟩⟩,
        ⟨⟨true,1127868419432⟩,⟨true,1125701831784⟩⟩,
        ⟨⟨false,110387461138⟩,⟨false,110692803469⟩⟩,
        ⟨⟨true,11086172551⟩,⟨true,11046416619⟩⟩, ⟨⟨false,1124122398⟩,⟨false,1129100468⟩⟩,
        ⟨⟨true,116600922⟩,⟨true,115990892⟩⟩, ⟨⟨false,12106282⟩,⟨false,12180169⟩⟩,
        ⟨⟨true,1284606⟩,⟨true,1275617⟩⟩, ⟨⟨false,135424⟩,⟨false,136636⟩⟩,
        ⟨⟨true,14711⟩,⟨true,14392⟩⟩, ⟨⟨false,1462⟩,⟨false,1678⟩⟩, ⟨⟨true,282⟩,⟨true,81⟩⟩], [
        ⟨⟨false,11816844933177⟩,⟨false,11829398997519⟩⟩,
        ⟨⟨true,1133417583584⟩,⟨true,1131248074086⟩⟩,
        ⟨⟨false,110951896395⟩,⟨false,111258018908⟩⟩,
        ⟨⟨true,11144545672⟩,⟨true,11104659741⟩⟩, ⟨⟨false,1130201662⟩,⟨false,1135198461⟩⟩,
        ⟨⟨true,117244054⟩,⟨true,116631506⟩⟩, ⟨⟨false,12174327⟩,⟨false,12248538⟩⟩,
        ⟨⟨true,1291921⟩,⟨true,1282895⟩⟩, ⟨⟨false,136206⟩,⟨false,137427⟩⟩,
        ⟨⟨true,14797⟩,⟨true,14477⟩⟩, ⟨⟨false,1472⟩,⟨false,1688⟩⟩, ⟨⟨true,284⟩,⟨true,82⟩⟩,
        ⟨⟨true,59⟩,⟨false,139⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12614382277408⟩,⟨false,12627422984691⟩⟩, [
        ⟨⟨false,12557853066588⟩,⟨false,12570914300148⟩⟩,
        ⟨⟨true,1169779642075⟩,⟨true,1167533573735⟩⟩,
        ⟨⟨false,112598012764⟩,⟨false,112910488238⟩⟩,
        ⟨⟨true,11204215252⟩,⟨true,11163919468⟩⟩, ⟨⟨false,1130403728⟩,⟨false,1135419536⟩⟩,
        ⟨⟨true,116941058⟩,⟨true,116328479⟩⟩, ⟨⟨false,12124506⟩,⟨false,12198587⟩⟩,
        ⟨⟨true,1285632⟩,⟨true,1276584⟩⟩, ⟨⟨false,135453⟩,⟨false,136715⟩⟩,
        ⟨⟨true,14743⟩,⟨true,14376⟩⟩, ⟨⟨false,1446⟩,⟨false,1710⟩⟩, ⟨⟨true,314⟩,⟨true,65⟩⟩], [
        ⟨⟨false,12614382277408⟩,⟨false,12627422984691⟩⟩,
        ⟨⟨true,1175387729761⟩,⟨true,1173138749791⟩⟩,
        ⟨⟨false,113165598449⟩,⟨false,113478858006⟩⟩,
        ⟨⟨true,11262758151⟩,⟨true,11222331916⟩⟩, ⟨⟨false,1136492138⟩,⟨false,1141526711⟩⟩,
        ⟨⟨true,117584687⟩,⟨true,116969592⟩⟩, ⟨⟨false,12192577⟩,⟨false,12266983⟩⟩,
        ⟨⟨true,1292947⟩,⟨true,1283865⟩⟩, ⟨⟨false,136235⟩,⟨false,137506⟩⟩,
        ⟨⟨true,14829⟩,⟨true,14461⟩⟩, ⟨⟨false,1456⟩,⟨false,1720⟩⟩, ⟨⟨true,316⟩,⟨true,66⟩⟩,
        ⟨⟨true,75⟩,⟨false,171⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13103574854574⟩,⟨false,13116841482932⟩⟩, [
        ⟨⟨false,13046684398087⟩,⟨false,13059972368293⟩⟩,
        ⟨⟨true,1188471632120⟩,⟨true,1186185768423⟩⟩,
        ⟨⟨false,113318017504⟩,⟨false,113633279680⟩⟩,
        ⟨⟨true,11232474999⟩,⟨true,11192019721⟩⟩, ⟨⟨false,1131511742⟩,⟨false,1136535938⟩⟩,
        ⟨⟨true,116985601⟩,⟨true,116372571⟩⟩, ⟨⟨false,12126254⟩,⟨false,12200399⟩⟩,
        ⟨⟨true,1285728⟩,⟨true,1276630⟩⟩, ⟨⟨false,135437⟩,⟨false,136747⟩⟩,
        ⟨⟨true,14775⟩,⟨true,14360⟩⟩, ⟨⟨false,1430⟩,⟨false,1742⟩⟩, ⟨⟨true,346⟩,⟨true,49⟩⟩], [
        ⟨⟨false,13103574854574⟩,⟨false,13116841482932⟩⟩,
        ⟨⟨true,1194093812301⟩,⟨true,1191805042984⟩⟩,
        ⟨⟨false,113886159102⟩,⟨false,114202206179⟩⟩,
        ⟨⟨true,11291040102⟩,⟨true,11250454304⟩⟩, ⟨⟨false,1137601039⟩,⟨false,1142644008⟩⟩,
        ⟨⟨true,117629269⟩,⟨true,117013721⟩⟩, ⟨⟨false,12194328⟩,⟨false,12268798⟩⟩,
        ⟨⟨true,1293043⟩,⟨true,1283912⟩⟩, ⟨⟨false,136219⟩,⟨false,137538⟩⟩,
        ⟨⟨true,14861⟩,⟨true,14445⟩⟩, ⟨⟨false,1440⟩,⟨false,1752⟩⟩, ⟨⟨true,348⟩,⟨true,50⟩⟩,
        ⟨⟨true,91⟩,⟨false,203⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13401103000277⟩,⟨false,13414462914391⟩⟩, [
        ⟨⟨false,13344125991448⟩,⟨false,13357507555931⟩⟩,
        ⟨⟨true,1195543588963⟩,⟨true,1193237720639⟩⟩,
        ⟨⟨false,113490313748⟩,⟨false,113806520145⟩⟩,
        ⟨⟨true,11236833802⟩,⟨true,11196342841⟩⟩, ⟨⟨false,1131622720⟩,⟨false,1136648184⟩⟩,
        ⟨⟨true,116988567⟩,⟨true,116375456⟩⟩, ⟨⟨false,12126308⟩,⟨false,12200501⟩⟩,
        ⟨⟨true,1285760⟩,⟨true,1276614⟩⟩, ⟨⟨false,135421⟩,⟨false,136779⟩⟩,
        ⟨⟨true,14807⟩,⟨true,14344⟩⟩, ⟨⟨false,1414⟩,⟨false,1774⟩⟩, ⟨⟨true,378⟩,⟨true,33⟩⟩], [
        ⟨⟨false,13401103000277⟩,⟨false,13414462914391⟩⟩,
        ⟨⟨true,1201167939257⟩,⟨true,1198859166755⟩⟩,
        ⟨⟨false,114058511098⟩,⟨false,114375502519⟩⟩,
        ⟨⟨true,11295400374⟩,⟨true,11254778885⟩⟩, ⟨⟨false,1137712053⟩,⟨false,1142756294⟩⟩,
        ⟨⟨true,117632236⟩,⟨true,117016606⟩⟩, ⟨⟨false,12194382⟩,⟨false,12268900⟩⟩,
        ⟨⟨true,1293075⟩,⟨true,1283896⟩⟩, ⟨⟨false,136203⟩,⟨false,137570⟩⟩,
        ⟨⟨true,14893⟩,⟨true,14429⟩⟩, ⟨⟨false,1424⟩,⟨false,1784⟩⟩, ⟨⟨true,380⟩,⟨true,34⟩⟩,
        ⟨⟨true,107⟩,⟨false,235⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13580533231875⟩,⟨false,13593922808777⟩⟩, [
        ⟨⟨false,13523547020498⟩,⟨false,13536958311307⟩⟩,
        ⟨⟨true,1197201055028⟩,⟨true,1194884894419⟩⟩,
        ⟨⟨false,113508546933⟩,⟨false,113824968699⟩⟩,
        ⟨⟨true,11237059887⟩,⟨true,11196564983⟩⟩, ⟨⟨false,1131625561⟩,⟨false,1136651132⟩⟩,
        ⟨⟨true,116988633⟩,⟨true,116375474⟩⟩, ⟨⟨false,12126292⟩,⟨false,12200533⟩⟩,
        ⟨⟨true,1285792⟩,⟨true,1276598⟩⟩, ⟨⟨false,135405⟩,⟨false,136811⟩⟩,
        ⟨⟨true,14839⟩,⟨true,14328⟩⟩, ⟨⟨false,1398⟩,⟨false,1806⟩⟩, ⟨⟨true,410⟩,⟨true,17⟩⟩], [
        ⟨⟨false,13580533231875⟩,⟨false,13593922808777⟩⟩,
        ⟨⟨true,1202825517386⟩,⟨true,1200506452592⟩⟩,
        ⟨⟨false,114076745728⟩,⟨false,114393952523⟩⟩,
        ⟨⟨true,11295626480⟩,⟨true,11255001046⟩⟩, ⟨⟨false,1137714894⟩,⟨false,1142759242⟩⟩,
        ⟨⟨true,117632302⟩,⟨true,117016624⟩⟩, ⟨⟨false,12194366⟩,⟨false,12268932⟩⟩,
        ⟨⟨true,1293107⟩,⟨true,1283880⟩⟩, ⟨⟨false,136187⟩,⟨false,137602⟩⟩,
        ⟨⟨true,14925⟩,⟨true,14413⟩⟩, ⟨⟨false,1408⟩,⟨false,1816⟩⟩, ⟨⟨true,412⟩,⟨true,18⟩⟩,
        ⟨⟨true,123⟩,⟨false,267⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13687821540306⟩,⟨false,13701227854071⟩⟩, [
        ⟨⟨false,13630832806417⟩,⟨false,13644260859926⟩⟩,
        ⟨⟨true,1196624480483⟩,⟨true,1194302361641⟩⟩,
        ⟨⟨false,113513529987⟩,⟨false,113830023805⟩⟩,
        ⟨⟨true,11237011439⟩,⟨true,11196515509⟩⟩, ⟨⟨false,1131626049⟩,⟨false,1136651677⟩⟩,
        ⟨⟨true,116988648⟩,⟨true,116375441⟩⟩, ⟨⟨false,12126276⟩,⟨false,12200565⟩⟩,
        ⟨⟨true,1285809⟩,⟨true,1276567⟩⟩, ⟨⟨false,135389⟩,⟨false,136843⟩⟩,
        ⟨⟨true,14856⟩,⟨true,14297⟩⟩, ⟨⟨false,1382⟩,⟨false,1838⟩⟩, ⟨⟨true,427⟩,⟨false,14⟩⟩], [
        ⟨⟨false,13687821540306⟩,⟨false,13701227854071⟩⟩,
        ⟨⟨true,1202248918251⟩,⟨true,1199923895450⟩⟩,
        ⟨⟨false,114081729035⟩,⟨false,114399007891⟩⟩,
        ⟨⟨true,11295578029⟩,⟨true,11254951571⟩⟩, ⟨⟨false,1137715382⟩,⟨false,1142759787⟩⟩,
        ⟨⟨true,117632317⟩,⟨true,117016591⟩⟩, ⟨⟨false,12194350⟩,⟨false,12268964⟩⟩,
        ⟨⟨true,1293124⟩,⟨true,1283849⟩⟩, ⟨⟨false,136171⟩,⟨false,137634⟩⟩,
        ⟨⟨true,14942⟩,⟨true,14382⟩⟩, ⟨⟨false,1392⟩,⟨false,1848⟩⟩, ⟨⟨true,429⟩,⟨false,13⟩⟩,
        ⟨⟨true,139⟩,⟨false,299⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13751426674992⟩,⟨false,13764852975024⟩⟩, [
        ⟨⟨false,13694424503892⟩,⟨false,13707872611484⟩⟩,
        ⟨⟨true,1195348662112⟩,⟨true,1193022562190⟩⟩,
        ⟨⟨false,113540258781⟩,⟨false,113856901651⟩⟩,
        ⟨⟨true,11236429023⟩,⟨true,11195928257⟩⟩, ⟨⟨false,1131639166⟩,⟨false,1136664977⟩⟩,
        ⟨⟨true,116988365⟩,⟨true,116375109⟩⟩, ⟨⟨false,12126262⟩,⟨false,12200599⟩⟩,
        ⟨⟨true,1285825⟩,⟨true,1276535⟩⟩, ⟨⟨false,135373⟩,⟨false,136875⟩⟩,
        ⟨⟨true,14872⟩,⟨true,14265⟩⟩, ⟨⟨false,1366⟩,⟨false,1870⟩⟩, ⟨⟨true,443⟩,⟨false,46⟩⟩], [
        ⟨⟨false,13751426674992⟩,⟨false,13764852975024⟩⟩,
        ⟨⟨true,1200972807036⟩,⟨true,1198643803936⟩⟩,
        ⟨⟨false,114108464435⟩,⟨false,114425892341⟩⟩,
        ⟨⟨true,11294995458⟩,⟨true,11254364165⟩⟩, ⟨⟨false,1137728505⟩,⟨false,1142773093⟩⟩,
        ⟨⟨true,117632033⟩,⟨true,117016259⟩⟩, ⟨⟨false,12194336⟩,⟨false,12268998⟩⟩,
        ⟨⟨true,1293140⟩,⟨true,1283817⟩⟩, ⟨⟨false,136155⟩,⟨false,137666⟩⟩,
        ⟨⟨true,14958⟩,⟨true,14350⟩⟩, ⟨⟨false,1376⟩,⟨false,1880⟩⟩, ⟨⟨true,445⟩,⟨false,45⟩⟩,
        ⟨⟨true,155⟩,⟨false,331⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13788816235619⟩,⟨false,13802260367524⟩⟩, [
        ⟨⟨false,13731790978402⟩,⟨false,13745256987335⟩⟩,
        ⟨⟨true,1194047187805⟩,⟨true,1191718310971⟩⟩,
        ⟨⟨false,113586258710⟩,⟨false,113903077216⟩⟩,
        ⟨⟨true,11234779567⟩,⟨true,11194269880⟩⟩, ⟨⟨false,1131699116⟩,⟨false,1136725385⟩⟩,
        ⟨⟨true,116986182⟩,⟨true,116372858⟩⟩, ⟨⟨false,12126319⟩,⟨false,12200704⟩⟩,
        ⟨⟨true,1285841⟩,⟨true,1276503⟩⟩, ⟨⟨false,135357⟩,⟨false,136907⟩⟩,
        ⟨⟨true,14888⟩,⟨true,14233⟩⟩, ⟨⟨false,1350⟩,⟨false,1902⟩⟩, ⟨⟨true,459⟩,⟨false,78⟩⟩], [
        ⟨⟨false,13788816235619⟩,⟨false,13802260367524⟩⟩,
        ⟨⟨true,1199670504977⟩,⟨true,1197338726008⟩⟩,
        ⟨⟨false,114154494460⟩,⟨false,114472098011⟩⟩,
        ⟨⟨true,11293344896⟩,⟨true,11252704678⟩⟩, ⟨⟨false,1137788495⟩,⟨false,1142833544⟩⟩,
        ⟨⟨true,117629849⟩,⟨true,117014006⟩⟩, ⟨⟨false,12194393⟩,⟨false,12269103⟩⟩,
        ⟨⟨true,1293156⟩,⟨true,1283785⟩⟩, ⟨⟨false,136139⟩,⟨false,137698⟩⟩,
        ⟨⟨true,14974⟩,⟨true,14318⟩⟩, ⟨⟨false,1360⟩,⟨false,1912⟩⟩, ⟨⟨true,461⟩,⟨false,77⟩⟩,
        ⟨⟨true,171⟩,⟨false,363⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13810609734082⟩,⟨false,13824067903001⟩⟩, [
        ⟨⟨false,13753557338217⟩,⟨false,13767037438529⟩⟩,
        ⟨⟨true,1192965930065⟩,⟨true,1190635074062⟩⟩,
        ⟨⟨false,113640362241⟩,⟨false,113957350181⟩⟩,
        ⟨⟨true,11232052507⟩,⟨true,11191530880⟩⟩, ⟨⟨false,1131837547⟩,⟨false,1136864627⟩⟩,
        ⟨⟨true,116979127⟩,⟨true,116365709⟩⟩, ⟨⟨false,12126659⟩,⟨false,12201094⟩⟩,
        ⟨⟨true,1285847⟩,⟨true,1276461⟩⟩, ⟨⟨false,135341⟩,⟨false,136939⟩⟩,
        ⟨⟨true,14904⟩,⟨true,14201⟩⟩, ⟨⟨false,1334⟩,⟨false,1934⟩⟩, ⟨⟨true,475⟩,⟨false,110⟩⟩], [
        ⟨⟨false,13810609734082⟩,⟨false,13824067903001⟩⟩,
        ⟨⟨true,1198587879385⟩,⟨true,1196254122150⟩⟩,
        ⟨⟨false,114208667433⟩,⟨false,114526440457⟩⟩,
        ⟨⟨true,11290614286⟩,⟨true,11249962121⟩⟩, ⟨⟨false,1137927107⟩,⟨false,1142972969⟩⟩,
        ⟨⟨true,117622786⟩,⟨true,117006844⟩⟩, ⟨⟨false,12194734⟩,⟨false,12269493⟩⟩,
        ⟨⟨true,1293162⟩,⟨true,1283743⟩⟩, ⟨⟨false,136123⟩,⟨false,137730⟩⟩,
        ⟨⟨true,14990⟩,⟨true,14286⟩⟩, ⟨⟨false,1344⟩,⟨false,1944⟩⟩, ⟨⟨true,477⟩,⟨false,109⟩⟩,
        ⟨⟨true,187⟩,⟨false,395⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13823205423598⟩,⟨false,13836673867319⟩⟩, [
        ⟨⟨false,13766126605484⟩,⟨false,13779617016515⟩⟩,
        ⟨⟨true,1192153979691⟩,⟨true,1189821685690⟩⟩,
        ⟨⟨false,113693040199⟩,⟨false,114010176779⟩⟩,
        ⟨⟨true,11228619852⟩,⟨true,11188084944⟩⟩, ⟨⟨false,1132062193⟩,⟨false,1137090403⟩⟩,
        ⟨⟨true,116964386⟩,⟨true,116350830⟩⟩, ⟨⟨false,12127610⟩,⟨false,12202100⟩⟩,
        ⟨⟨true,1285806⟩,⟨true,1276372⟩⟩, ⟨⟨false,135325⟩,⟨false,136971⟩⟩,
        ⟨⟨true,14920⟩,⟨true,14169⟩⟩, ⟨⟨false,1318⟩,⟨false,1966⟩⟩, ⟨⟨true,491⟩,⟨false,142⟩⟩], [
        ⟨⟨false,13823205423598⟩,⟨false,13836673867319⟩⟩,
        ⟨⟨true,1197774207216⟩,⟨true,1195439012579⟩⟩,
        ⟨⟨false,114261458076⟩,⟨false,114579379825⟩⟩,
        ⟨⟨true,11287174225⟩,⟨true,11246508765⟩⟩, ⟨⟨false,1138152240⟩,⟨false,1143199234⟩⟩,
        ⟨⟨true,117608008⟩,⟨true,116991935⟩⟩, ⟨⟨false,12195686⟩,⟨false,12270502⟩⟩,
        ⟨⟨true,1293121⟩,⟨true,1283654⟩⟩, ⟨⟨false,136107⟩,⟨false,137762⟩⟩,
        ⟨⟨true,15006⟩,⟨true,14254⟩⟩, ⟨⟨false,1328⟩,⟨false,1976⟩⟩, ⟨⟨true,493⟩,⟨false,141⟩⟩,
        ⟨⟨true,203⟩,⟨false,427⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13830423730518⟩,⟨false,13843899333833⟩⟩, [
        ⟨⟨false,13773321975122⟩,⟨false,13786819565957⟩⟩,
        ⟨⟨true,1191581251478⟩,⟨true,1189247916472⟩⟩,
        ⟨⟨false,113738759423⟩,⟨false,114056018899⟩⟩,
        ⟨⟨true,11224959631⟩,⟨true,11184411530⟩⟩, ⟨⟨false,1132356071⟩,⟨false,1137385628⟩⟩,
        ⟨⟨true,116940743⟩,⟨true,116327016⟩⟩, ⟨⟨false,12129496⟩,⟨false,12204048⟩⟩,
        ⟨⟨true,1285675⟩,⟨true,1276193⟩⟩, ⟨⟨false,135312⟩,⟨false,137006⟩⟩,
        ⟨⟨true,14936⟩,⟨true,14137⟩⟩, ⟨⟨false,1302⟩,⟨false,1998⟩⟩, ⟨⟨true,507⟩,⟨false,174⟩⟩], [
        ⟨⟨false,13830423730518⟩,⟨false,13843899333833⟩⟩,
        ⟨⟨true,1197199642609⟩,⟨true,1194863407005⟩⟩,
        ⟨⟨false,114307324746⟩,⟨false,114625369530⟩⟩,
        ⟨⟨true,11283502130⟩,⟨true,11242823456⟩⟩, ⟨⟨false,1138447075⟩,⟨false,1143495423⟩⟩,
        ⟨⟨true,117584288⟩,⟨true,116968041⟩⟩, ⟨⟨false,12197579⟩,⟨false,12272453⟩⟩,
        ⟨⟨true,1292990⟩,⟨true,1283475⟩⟩, ⟨⟨false,136094⟩,⟨false,137797⟩⟩,
        ⟨⟨true,15022⟩,⟨true,14222⟩⟩, ⟨⟨false,1312⟩,⟨false,2008⟩⟩, ⟨⟨true,509⟩,⟨false,173⟩⟩,
        ⟨⟨true,219⟩,⟨false,459⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13834525461215⟩,⟨false,13848005873709⟩⟩, [
        ⟨⟨false,13777405298443⟩,⟨false,13790907707594⟩⟩,
        ⟨⟨true,1191194677236⟩,⟨true,1188860602777⟩⟩,
        ⟨⟨false,113775432878⟩,⟨false,114092790068⟩⟩,
        ⟨⟨true,11221473348⟩,⟨true,11180913102⟩⟩, ⟨⟨false,1132688167⟩,⟨false,1137719175⟩⟩,
        ⟨⟨true,116909062⟩,⟨true,116295129⟩⟩, ⟨⟨false,12132503⟩,⟨false,12207121⟩⟩,
        ⟨⟨true,1285408⟩,⟨true,1275877⟩⟩, ⟨⟨false,135316⟩,⟨false,137059⟩⟩,
        ⟨⟨true,14952⟩,⟨true,14105⟩⟩, ⟨⟨false,1286⟩,⟨false,2030⟩⟩, ⟨⟨true,523⟩,⟨false,206⟩⟩], [
        ⟨⟨false,13834525461215⟩,⟨false,13848005873709⟩⟩,
        ⟨⟨true,1196811318446⟩,⟨true,1194474342922⟩⟩,
        ⟨⟨false,114344164901⟩,⟨false,114662307583⟩⟩,
        ⟨⟨true,11279999935⟩,⟨true,11239309083⟩⟩, ⟨⟨false,1138780694⟩,⟨false,1143830497⟩⟩,
        ⟨⟨true,117552461⟩,⟨true,116936005⟩⟩, ⟨⟨false,12200602⟩,⟨false,12275541⟩⟩,
        ⟨⟨true,1292722⟩,⟨true,1283157⟩⟩, ⟨⟨false,136099⟩,⟨false,137850⟩⟩,
        ⟨⟨true,15038⟩,⟨true,14190⟩⟩, ⟨⟨false,1296⟩,⟨false,2040⟩⟩, ⟨⟨true,525⟩,⟨false,205⟩⟩,
        ⟨⟨true,235⟩,⟨false,491⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13836836553788⟩,⟨false,13850320103752⟩⟩, [
        ⟨⟨false,13779702454400⟩,⟨false,13793208003304⟩⟩,
        ⟨⟨true,1190942400221⟩,⟨true,1188607811740⟩⟩,
        ⟨⟨false,113803181425⟩,⟨false,114120614135⟩⟩,
        ⟨⟨true,11218416502⟩,⟨true,11177845708⟩⟩, ⟨⟨false,1133025427⟩,⟨false,1138057878⟩⟩,
        ⟨⟨true,116871812⟩,⟨true,116257652⟩⟩, ⟨⟨false,12136605⟩,⟨false,12211291⟩⟩,
        ⟨⟨true,1284975⟩,⟨true,1275392⟩⟩, ⟨⟨false,135342⟩,⟨false,137133⟩⟩,
        ⟨⟨true,14968⟩,⟨true,14073⟩⟩, ⟨⟨false,1270⟩,⟨false,2062⟩⟩, ⟨⟨true,539⟩,⟨false,238⟩⟩], [
        ⟨⟨false,13836836553788⟩,⟨false,13850320103752⟩⟩,
        ⟨⟨true,1196557506096⟩,⟨true,1194220015743⟩⟩,
        ⟨⟨false,114372082851⟩,⟨false,114690301264⟩⟩,
        ⟨⟨true,11276924367⟩,⟨true,11236222932⟩⟩, ⟨⟨false,1139120028⟩,⟨false,1144171279⟩⟩,
        ⟨⟨true,117514981⟩,⟨true,116898295⟩⟩, ⟨⟨false,12204728⟩,⟨false,12279740⟩⟩,
        ⟨⟨true,1292286⟩,⟨true,1282670⟩⟩, ⟨⟨false,136125⟩,⟨false,137925⟩⟩,
        ⟨⟨true,15054⟩,⟨true,14158⟩⟩, ⟨⟨false,1280⟩,⟨false,2072⟩⟩, ⟨⟨true,541⟩,⟨false,237⟩⟩,
        ⟨⟨true,251⟩,⟨false,523⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,451585132837⟩,⟨false,461402200942⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,451585132837⟩,⟨false,461402200942⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z79B0
