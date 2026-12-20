import Discharge.CalEarly.P3Z62D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z62B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z62D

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

private def midA : Iv := ⟨⟨false,22587056586884⟩,⟨false,22589093872881⟩⟩
private def halfA : Iv := ⟨⟨false,4012059716205⟩,⟨false,4012122822463⟩⟩
private def midB : Iv := ⟨⟨false,30685585765752⟩,⟨false,30686635961880⟩⟩
private def halfB : Iv := ⟨⟨false,4085419266536⟩,⟨false,4086469462664⟩⟩
private def midDiff : Iv := ⟨⟨true,8098529178872⟩,⟨true,8097542088998⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138176205975⟩,⟨true,4138122817910⟩⟩,
    ⟨⟨false,132003654130⟩,⟨false,132004574240⟩⟩, ⟨⟨false,1175387441⟩,⟨false,1175478226⟩⟩,
    ⟨⟨true,13618550⟩,⟨true,13618430⟩⟩, ⟨⟨true,1043652⟩,⟨true,1043560⟩⟩,
    ⟨⟨false,10929⟩,⟨false,10933⟩⟩, ⟨⟨false,1353⟩,⟨false,1356⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138123261055⟩,⟨false,4138175798715⟩⟩,
    ⟨⟨false,129802857349⟩,⟨false,129838844060⟩⟩, ⟨⟨false,1418476758⟩,⟨false,1419143196⟩⟩,
    ⟨⟨true,11738174⟩,⟨true,11725878⟩⟩, ⟨⟨true,1238032⟩,⟨true,1236795⟩⟩,
    ⟨⟨false,4730⟩,⟨false,4752⟩⟩, ⟨⟨false,1844⟩,⟨false,1852⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1814922548971⟩,⟨false,1815518327352⟩⟩, [
        ⟨⟨false,1803537537151⟩,⟨false,1804138864208⟩⟩,
        ⟨⟨true,202262217855⟩,⟨true,202100270286⟩⟩,
        ⟨⟨false,22678057567⟩,⟨false,22707072317⟩⟩, ⟨⟨true,2552725985⟩,⟨true,2548221209⟩⟩,
        ⟨⟨false,286717924⟩,⟨false,287367818⟩⟩, ⟨⟨true,32393392⟩,⟨true,32303690⟩⟩,
        ⟨⟨false,3644350⟩,⟨false,3656394⟩⟩, ⟨⟨true,413267⟩,⟨true,411660⟩⟩,
        ⟨⟨false,46548⟩,⟨false,46784⟩⟩, ⟨⟨true,5322⟩,⟨true,5249⟩⟩,
        ⟨⟨false,574⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1814922548971⟩,⟨false,1815518327352⟩⟩,
        ⟨⟨true,203541507276⟩,⟨true,203379557969⟩⟩,
        ⟨⟨false,22822000200⟩,⟨false,22851086949⟩⟩, ⟨⟨true,2568960095⟩,⟨true,2564438951⟩⟩,
        ⟨⟨false,288547557⟩,⟨false,289200250⟩⟩, ⟨⟨true,32600498⟩,⟨true,32510367⟩⟩,
        ⟨⟨false,3667731⟩,⟨false,3679828⟩⟩, ⟨⟨true,415925⟩,⟨true,414305⟩⟩,
        ⟨⟨false,46849⟩,⟨false,47082⟩⟩, ⟨⟨true,5357⟩,⟨true,5283⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3137675715249⟩,⟨false,3138655508330⟩⟩, [
        ⟨⟨false,3119995465183⟩,⟨false,3120984837448⟩⟩,
        ⟨⟨true,330775114773⟩,⟨true,330506352526⟩⟩,
        ⟨⟨false,35225630375⟩,⟨false,35271989106⟩⟩, ⟨⟨true,3783463617⟩,⟨true,3776568308⟩⟩,
        ⟨⟨false,407182635⟩,⟨false,408136556⟩⟩, ⟨⟨true,44265175⟩,⟨true,44138577⟩⟩,
        ⟨⟨false,4809058⟩,⟨false,4825469⟩⟩, ⟨⟨true,528603⟩,⟨true,526462⟩⟩,
        ⟨⟨false,57867⟩,⟨false,58198⟩⟩, ⟨⟨true,6474⟩,⟨true,6347⟩⟩,
        ⟨⟨false,663⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3137675715249⟩,⟨false,3138655508330⟩⟩,
        ⟨⟨true,332670635932⟩,⟨true,332401918498⟩⟩,
        ⟨⟨false,35430012251⟩,⟨false,35476473342⟩⟩, ⟨⟨true,3805642043⟩,⟨true,3798723873⟩⟩,
        ⟨⟨false,409596642⟩,⟨false,410554352⟩⟩, ⟨⟨true,44530024⟩,⟨true,44402861⟩⟩,
        ⟨⟨false,4838127⟩,⟨false,4854607⟩⟩, ⟨⟨true,531826⟩,⟨true,529670⟩⟩,
        ⟨⟨false,58223⟩,⟨false,58554⟩⟩, ⟨⟨true,6514⟩,⟨true,6387⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4093741652446⟩,⟨false,4094962765972⟩⟩, [
        ⟨⟨false,4072765462687⟩,⟨false,4073998901972⟩⟩,
        ⟨⟨true,409878137571⟩,⟨true,409539244588⟩⟩,
        ⟨⟨false,41798234236⟩,⟨false,41854692752⟩⟩, ⟨⟨true,4332647769⟩,⟨true,4324544583⟩⟩,
        ⟨⟨false,452982330⟩,⟨false,454068651⟩⟩, ⟨⟨true,48116227⟩,⟨true,47975807⟩⟩,
        ⟨⟨false,5131301⟩,⟨false,5149139⟩⟩, ⟨⟨true,555884⟩,⟨true,553573⟩⟩,
        ⟨⟨false,60133⟩,⟨false,60523⟩⟩, ⟨⟨true,6694⟩,⟨true,6516⟩⟩,
        ⟨⟨false,655⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4093741652446⟩,⟨false,4094962765972⟩⟩,
        ⟨⟨true,412048407285⟩,⟨true,411709604125⟩⟩,
        ⟨⟨false,42025583443⟩,⟨false,42082156347⟩⟩, ⟨⟨true,4356752846⟩,⟨true,4348624439⟩⟩,
        ⟨⟨false,455557943⟩,⟨false,456648372⟩⟩, ⟨⟨true,48394722⟩,⟨true,48253692⟩⟩,
        ⟨⟨false,5161518⟩,⟨false,5179431⟩⟩, ⟨⟨true,559204⟩,⟨true,556879⟩⟩,
        ⟨⟨false,60497⟩,⟨false,60887⟩⟩, ⟨⟨true,6735⟩,⟨true,6556⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4779048707265⟩,⟨false,4780416854682⟩⟩, [
        ⟨⟨false,4756467879671⟩,⟨false,4757850106164⟩⟩,
        ⟨⟨true,456616015384⟩,⟨true,456231154371⟩⟩,
        ⟨⟨false,44999100410⟩,⟨false,45061247702⟩⟩, ⟨⟨true,4553468516⟩,⟨true,4544793507⟩⟩,
        ⟨⟨false,468192805⟩,⟨false,469331503⟩⟩, ⟨⟨true,49174965⟩,⟨true,49029967⟩⟩,
        ⟨⟨false,5204597⟩,⟨false,5222848⟩⟩, ⟨⟨true,561053⟩,⟨true,558666⟩⟩,
        ⟨⟨false,60466⟩,⟨false,60909⟩⟩, ⟨⟨true,6743⟩,⟨true,6517⟩⟩,
        ⟨⟨false,639⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4779048707265⟩,⟨false,4780416854682⟩⟩,
        ⟨⟨true,458896669748⟩,⟨true,458511928280⟩⟩,
        ⟨⟨false,45234074927⟩,⟨false,45296341024⟩⟩, ⟨⟨true,4578102844⟩,⟨true,4569401841⟩⟩,
        ⟨⟨false,470805172⟩,⟨false,471948065⟩⟩, ⟨⟨true,49456033⟩,⟨true,49310416⟩⟩,
        ⟨⟨false,5234992⟩,⟨false,5253322⟩⟩, ⟨⟨true,564384⟩,⟨true,561986⟩⟩,
        ⟨⟨false,60831⟩,⟨false,61274⟩⟩, ⟨⟨true,6784⟩,⟨true,6557⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5266207876090⟩,⟨false,5267662124417⟩⟩, [
        ⟨⟨false,5242922997107⟩,⟨false,5244392358809⟩⟩,
        ⟨⟨true,482703475831⟩,⟨true,482288464095⟩⟩,
        ⟨⟨false,46403600430⟩,⟨false,46468802280⟩⟩, ⟨⟨true,4629877579⟩,⟨true,4620956340⟩⟩,
        ⟨⟨false,472347130⟩,⟨false,473503851⟩⟩, ⟨⟨true,49404101⟩,⟨true,49257825⟩⟩,
        ⟨⟨false,5217146⟩,⟨false,5235515⟩⟩, ⟨⟨true,561778⟩,⟨true,559339⟩⟩,
        ⟨⟨false,60481⟩,⟨false,60972⟩⟩, ⟨⟨true,6775⟩,⟨true,6501⟩⟩,
        ⟨⟨false,623⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5266207876090⟩,⟨false,5267662124417⟩⟩,
        ⟨⟨true,485022294079⟩,⟨true,484607417148⟩⟩,
        ⟨⟨false,46640657450⟩,⟨false,46705979579⟩⟩, ⟨⟨true,4654626347⟩,⟨true,4645678904⟩⟩,
        ⟨⟨false,474965793⟩,⟨false,476126729⟩⟩, ⟨⟨true,49685520⟩,⟨true,49538623⟩⟩,
        ⟨⟨false,5247560⟩,⟨false,5266007⟩⟩, ⟨⟨true,565111⟩,⟨true,562659⟩⟩,
        ⟨⟨false,60846⟩,⟨false,61337⟩⟩, ⟨⟨true,6816⟩,⟨true,6541⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5609643134336⟩,⟨false,5611145112137⟩⟩, [
        ⟨⟨false,5586096480458⟩,⟨false,5587614117946⟩⟩,
        ⟨⟨true,496028144565⟩,⟨true,495593280678⟩⟩,
        ⟨⟨false,46925635759⟩,⟨false,46992357200⟩⟩, ⟨⟨true,4650686012⟩,⟨true,4641673649⟩⟩,
        ⟨⟨false,473178133⟩,⟨false,474339828⟩⟩, ⟨⟨true,49438038⟩,⟨true,49291477⟩⟩,
        ⟨⟨false,5218499⟩,⟨false,5236927⟩⟩, ⟨⟨true,561859⟩,⟨true,559371⟩⟩,
        ⟨⟨false,60465⟩,⟨false,61004⟩⟩, ⟨⟨true,6807⟩,⟨true,6485⟩⟩,
        ⟨⟨false,607⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5609643134336⟩,⟨false,5611145112137⟩⟩,
        ⟨⟨true,498357345519⟩,⟨true,497922622313⟩⟩,
        ⟨⟨false,47163109486⟩,⟨false,47229951628⟩⟩, ⟨⟨true,4675451708⟩,⟨true,4666413096⟩⟩,
        ⟨⟨false,475797489⟩,⟨false,476963398⟩⟩, ⟨⟨true,49719486⟩,⟨true,49572302⟩⟩,
        ⟨⟨false,5248914⟩,⟨false,5267422⟩⟩, ⟨⟨true,565192⟩,⟨true,562691⟩⟩,
        ⟨⟨false,60830⟩,⟨false,61369⟩⟩, ⟨⟨true,6848⟩,⟨true,6525⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5849751447774⟩,⟨false,5851277738825⟩⟩, [
        ⟨⟨false,5826133720403⟩,⟨false,5827675907875⟩⟩,
        ⟨⟨true,501779617236⟩,⟨true,501331588628⟩⟩,
        ⟨⟨false,47067196315⟩,⟨false,47134570293⟩⟩, ⟨⟨true,4654302508⟩,⟨true,4645264806⟩⟩,
        ⟨⟨false,473271449⟩,⟨false,474434072⟩⟩, ⟨⟨true,49440565⟩,⟨true,49293934⟩⟩,
        ⟨⟨false,5218542⟩,⟨false,5237018⟩⟩, ⟨⟨true,561891⟩,⟨true,559355⟩⟩,
        ⟨⟨false,60449⟩,⟨false,61036⟩⟩, ⟨⟨true,6839⟩,⟨true,6469⟩⟩,
        ⟨⟨false,591⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5849751447774⟩,⟨false,5851277738825⟩⟩,
        ⟨⟨true,504110619743⟩,⟨true,503662733141⟩⟩,
        ⟨⟨false,47304716896⟩,⟨false,47372211663⟩⟩, ⟨⟨true,4679069455⟩,⟨true,4670005496⟩⟩,
        ⟨⟨false,475890839⟩,⟨false,477057677⟩⟩, ⟨⟨true,49722014⟩,⟨true,49574759⟩⟩,
        ⟨⟨false,5248957⟩,⟨false,5267513⟩⟩, ⟨⟨true,565224⟩,⟨true,562675⟩⟩,
        ⟨⟨false,60814⟩,⟨false,61401⟩⟩, ⟨⟨true,6880⟩,⟨true,6509⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6016229825018⟩,⟨false,6017766702287⟩⟩, [
        ⟨⟨false,5992603787938⟩,⟨false,5994156617224⟩⟩,
        ⟨⟨true,503282351748⟩,⟨true,502825504648⟩⟩,
        ⟨⟨false,47083667846⟩,⟨false,47151225135⟩⟩, ⟨⟨true,4654506938⟩,⟨true,4645465872⟩⟩,
        ⟨⟨false,473274033⟩,⟨false,474436751⟩⟩, ⟨⟨true,49440628⟩,⟨true,49293948⟩⟩,
        ⟨⟨false,5218526⟩,⟨false,5237050⟩⟩, ⟨⟨true,561923⟩,⟨true,559339⟩⟩,
        ⟨⟨false,60433⟩,⟨false,61068⟩⟩, ⟨⟨true,6871⟩,⟨true,6453⟩⟩,
        ⟨⟨false,575⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6016229825018⟩,⟨false,6017766702287⟩⟩,
        ⟨⟨true,505613455634⟩,⟨true,505156750536⟩⟩,
        ⟨⟨false,47321189739⟩,⟨false,47388867825⟩⟩, ⟨⟨true,4679273903⟩,⟨true,4670206580⟩⟩,
        ⟨⟨false,475893423⟩,⟨false,477060356⟩⟩, ⟨⟨true,49722077⟩,⟨true,49574773⟩⟩,
        ⟨⟨false,5248941⟩,⟨false,5267545⟩⟩, ⟨⟨true,565256⟩,⟨true,562659⟩⟩,
        ⟨⟨false,60798⟩,⟨false,61433⟩⟩, ⟨⟨true,6912⟩,⟨true,6493⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6130699038426⟩,⟨false,6132243152799⟩⟩, [
        ⟨⟨false,6107069860169⟩,⟨false,6108629954851⟩⟩,
        ⟨⟨true,502598666997⟩,⟨true,502135827819⟩⟩,
        ⟨⟨false,47089881331⟩,⟨false,47157519469⟩⟩, ⟨⟨true,4654443197⟩,⟨true,4645400900⟩⟩,
        ⟨⟨false,473274716⟩,⟨false,474437494⟩⟩, ⟨⟨true,49440641⟩,⟨true,49293913⟩⟩,
        ⟨⟨false,5218510⟩,⟨false,5237082⟩⟩, ⟨⟨true,561940⟩,⟨true,559308⟩⟩,
        ⟨⟨false,60417⟩,⟨false,61100⟩⟩, ⟨⟨true,6888⟩,⟨true,6422⟩⟩,
        ⟨⟨false,559⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6130699038426⟩,⟨false,6132243152799⟩⟩,
        ⟨⟨true,504929738564⟩,⟨true,504467041665⟩⟩,
        ⟨⟨false,47327403578⟩,⟨false,47395162512⟩⟩, ⟨⟨true,4679210157⟩,⟨true,4670141604⟩⟩,
        ⟨⟨false,475894106⟩,⟨false,477061099⟩⟩, ⟨⟨true,49722090⟩,⟨true,49574738⟩⟩,
        ⟨⟨false,5248925⟩,⟨false,5267577⟩⟩, ⟨⟨true,565273⟩,⟨true,562628⟩⟩,
        ⟨⟨false,60782⟩,⟨false,61465⟩⟩, ⟨⟨true,6929⟩,⟨true,6462⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6208753670620⟩,⟨false,6210306001554⟩⟩, [
        ⟨⟨false,6185106402607⟩,⟨false,6186674792936⟩⟩,
        ⟨⟨true,500956842458⟩,⟨true,500489867488⟩⟩,
        ⟨⟨false,47125894276⟩,⟨false,47193697683⟩⟩, ⟨⟨true,4653623048⟩,⟨true,4644574971⟩⟩,
        ⟨⟨false,473294008⟩,⟨false,474456995⟩⟩, ⟨⟨true,49440197⟩,⟨true,49293418⟩⟩,
        ⟨⟨false,5218500⟩,⟨false,5237120⟩⟩, ⟨⟨true,561956⟩,⟨true,559276⟩⟩,
        ⟨⟨false,60401⟩,⟨false,61132⟩⟩, ⟨⟨true,6904⟩,⟨true,6390⟩⟩,
        ⟨⟨false,543⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6208753670620⟩,⟨false,6210306001554⟩⟩,
        ⟨⟨true,503287501922⟩,⟨true,502820670280⟩⟩,
        ⟨⟨false,47363426222⟩,⟨false,47431350422⟩⟩, ⟨⟨true,4678389774⟩,⟨true,4669315438⟩⟩,
        ⟨⟨false,475913404⟩,⟨false,477080604⟩⟩, ⟨⟨true,49721646⟩,⟨true,49574243⟩⟩,
        ⟨⟨false,5248915⟩,⟨false,5267615⟩⟩, ⟨⟨true,565289⟩,⟨true,562596⟩⟩,
        ⟨⟨false,60766⟩,⟨false,61497⟩⟩, ⟨⟨true,6945⟩,⟨true,6430⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6261537017452⟩,⟨false,6263097140290⟩⟩, [
        ⟨⟨false,6237854633628⟩,⟨false,6239430907753⟩⟩,
        ⟨⟨true,499048851464⟩,⟨true,498578984945⟩⟩,
        ⟨⟨false,47195910289⟩,⟨false,47263911869⟩⟩, ⟨⟨true,4651017515⟩,⟨true,4641958618⟩⟩,
        ⟨⟨false,473392254⟩,⟨false,474555828⟩⟩, ⟨⟨true,49436467⟩,⟨true,49289615⟩⟩,
        ⟨⟨false,5218621⟩,⟨false,5237289⟩⟩, ⟨⟨true,561972⟩,⟨true,559244⟩⟩,
        ⟨⟨false,60385⟩,⟨false,61164⟩⟩, ⟨⟨true,6920⟩,⟨true,6358⟩⟩,
        ⟨⟨false,527⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6261537017452⟩,⟨false,6263097140290⟩⟩,
        ⟨⟨true,501378204145⟩,⟨true,500908482637⟩⟩,
        ⟨⟨false,47433491528⟩,⟨false,47501613893⟩⟩, ⟨⟨true,4675782359⟩,⟨true,4666697202⟩⟩,
        ⟨⟨false,476011718⟩,⟨false,477179515⟩⟩, ⟨⟨true,49717913⟩,⟨true,49570438⟩⟩,
        ⟨⟨false,5249036⟩,⟨false,5267784⟩⟩, ⟨⟨true,565305⟩,⟨true,562564⟩⟩,
        ⟨⟨false,60750⟩,⟨false,61529⟩⟩, ⟨⟨true,6961⟩,⟨true,6398⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6296935400552⟩,⟨false,6298502259142⟩⟩, [
        ⟨⟨false,6273205912996⟩,⟨false,6274789007681⟩⟩,
        ⟨⟨true,497232870455⟩,⟨true,496760959757⟩⟩,
        ⟨⟨false,47289870309⟩,⟨false,47358068389⟩⟩, ⟨⟨true,4646120965⟩,⟨true,4637047374⟩⟩,
        ⟨⟨false,473649204⟩,⟨false,474813824⟩⟩, ⟨⟨true,49422913⟩,⟨true,49275949⟩⟩,
        ⟨⟨false,5219319⟩,⟨false,5238038⟩⟩, ⟨⟨true,561957⟩,⟨true,559181⟩⟩,
        ⟨⟨false,60369⟩,⟨false,61196⟩⟩, ⟨⟨true,6936⟩,⟨true,6326⟩⟩,
        ⟨⟨false,511⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6296935400552⟩,⟨false,6298502259142⟩⟩,
        ⟨⟨true,499559768519⟩,⟨true,499088004774⟩⟩,
        ⟨⟨false,47527580372⟩,⟨false,47595899247⟩⟩, ⟨⟨true,4670879003⟩,⟨true,4661779145⟩⟩,
        ⟨⟨false,476269030⟩,⟨false,477437874⟩⟩, ⟨⟨true,49704339⟩,⟨true,49556749⟩⟩,
        ⟨⟨false,5249734⟩,⟨false,5268533⟩⟩, ⟨⟨true,565290⟩,⟨true,562501⟩⟩,
        ⟨⟨false,60734⟩,⟨false,61561⟩⟩, ⟨⟨true,6977⟩,⟨true,6366⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6320478204374⟩,⟨false,6322050554528⟩⟩, [
        ⟨⟨false,6296696206982⟩,⟨false,6298284862568⟩⟩,
        ⟨⟨true,495667658478⟩,⟨true,495194290513⟩⟩,
        ⟨⟨false,47394612974⟩,⟨false,47462988289⟩⟩, ⟨⟨true,4639081250⟩,⟨true,4629990624⟩⟩,
        ⟨⟨false,474124357⟩,⟨false,475290496⟩⟩, ⟨⟨true,49390727⟩,⟨true,49243594⟩⟩,
        ⟨⟨false,5221487⟩,⟨false,5240265⟩⟩, ⟨⟨true,561830⟩,⟨true,559006⟩⟩,
        ⟨⟨false,60355⟩,⟨false,61230⟩⟩, ⟨⟨true,6952⟩,⟨true,6294⟩⟩,
        ⟨⟨false,495⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6320478204374⟩,⟨false,6322050554528⟩⟩,
        ⟨⟨true,497991027465⟩,⟨true,497517808304⟩⟩,
        ⟨⟨false,47632561246⟩,⟨false,47701057400⟩⟩, ⟨⟨true,4663823139⟩,⟨true,4654706233⟩⟩,
        ⟨⟨false,476745282⟩,⟨false,477915649⟩⟩, ⟨⟨true,49672078⟩,⟨true,49524317⟩⟩,
        ⟨⟨false,5251908⟩,⟨false,5270763⟩⟩, ⟨⟨true,565163⟩,⟨true,562326⟩⟩,
        ⟨⟨false,60720⟩,⟨false,61595⟩⟩, ⟨⟨true,6993⟩,⟨true,6334⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6336006407352⟩,⟨false,6337583051723⟩⟩, [
        ⟨⟨false,6312172131006⟩,⟨false,6313765132953⟩⟩,
        ⟨⟨true,494399272768⟩,⟨true,493924850415⟩⟩,
        ⟨⟨false,47498865074⟩,⟨false,47567391658⟩⟩, ⟨⟨true,4630487669⟩,⟨true,4621379367⟩⟩,
        ⟨⟨false,474834766⟩,⟨false,476002806⟩⟩, ⟨⟨true,49331853⟩,⟨true,49184483⟩⟩,
        ⟨⟨false,5226360⟩,⟨false,5245203⟩⟩, ⟨⟨true,561444⟩,⟨true,558571⟩⟩,
        ⟨⟨false,60365⟩,⟨false,61289⟩⟩, ⟨⟨true,6968⟩,⟨true,6262⟩⟩,
        ⟨⟨false,479⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6336006407352⟩,⟨false,6337583051723⟩⟩,
        ⟨⟨true,496718332315⟩,⟨true,496244060470⟩⟩,
        ⟨⟨false,47737169600⟩,⟨false,47805817101⟩⟩, ⟨⟨true,4655200019⟩,⟨true,4646065421⟩⟩,
        ⟨⟨false,477458148⟩,⟨false,478630416⟩⟩, ⟨⟨true,49612999⟩,⟨true,49465000⟩⟩,
        ⟨⟨false,5256797⟩,⟨false,5275720⟩⟩, ⟨⟨true,564776⟩,⟨true,561890⟩⟩,
        ⟨⟨false,60730⟩,⟨false,61654⟩⟩, ⟨⟨true,7009⟩,⟨true,6302⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6346163571494⟩,⟨false,6347743467562⟩⟩, [
        ⟨⟨false,6322281133455⟩,⟨false,6323877423709⟩⟩,
        ⟨⟨true,493415186226⟩,⟨true,492939987617⟩⟩,
        ⟨⟨false,47594859219⟩,⟨false,47663510276⟩⟩, ⟨⟨true,4621104485⟩,⟨true,4611979135⟩⟩,
        ⟨⟨false,475753842⟩,⟨false,476924028⟩⟩, ⟨⟨true,49241667⟩,⟨true,49093997⟩⟩,
        ⟨⟨false,5235209⟩,⟨false,5254128⟩⟩, ⟨⟨true,560594⟩,⟨true,557670⟩⟩,
        ⟨⟨false,60427⟩,⟨false,61399⟩⟩, ⟨⟨true,6984⟩,⟨true,6230⟩⟩,
        ⟨⟨false,463⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6346163571494⟩,⟨false,6347743467562⟩⟩,
        ⟨⟨true,495729537987⟩,⟨true,495254491135⟩⟩,
        ⟨⟨false,47833624862⟩,⟨false,47902396973⟩⟩, ⟨⟨true,4645771574⟩,⟨true,4636619895⟩⟩,
        ⟨⟨false,478381675⟩,⟨false,479556095⟩⟩, ⟨⟨true,49522373⟩,⟨true,49374076⟩⟩,
        ⟨⟨false,5265687⟩,⟨false,5284690⟩⟩, ⟨⟨true,563922⟩,⟨true,560985⟩⟩,
        ⟨⟨false,60792⟩,⟨false,61765⟩⟩, ⟨⟨true,7025⟩,⟨true,6270⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6352752457548⟩,⟨false,6354334752267⟩⟩, [
        ⟨⟨false,6328828133813⟩,⟨false,6330426846769⟩⟩,
        ⟨⟨true,492676692996⟩,⟨true,492200925396⟩⟩,
        ⟨⟨false,47678288455⟩,⟨false,47747039177⟩⟩, ⟨⟨true,4611664817⟩,⟨true,4602523884⟩⟩,
        ⟨⟨false,476823545⟩,⟨false,477996007⟩⟩, ⟨⟨true,49120276⟩,⟨true,48972258⟩⟩,
        ⟨⟨false,5248986⟩,⟨false,5267994⟩⟩, ⟨⟨true,559047⟩,⟨true,556068⟩⟩,
        ⟨⟨false,60582⟩,⟨false,61603⟩⟩, ⟨⟨true,6988⟩,⟨true,6185⟩⟩,
        ⟨⟨false,447⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6352752457548⟩,⟨false,6354334752267⟩⟩,
        ⟨⟨true,494986305442⟩,⟨true,494510690313⟩⟩,
        ⟨⟨false,47917591163⟩,⟨false,47986463115⟩⟩, ⟨⟨true,4636270945⟩,⟨true,4627103642⟩⟩,
        ⟨⟨false,479458311⟩,⟨false,480635014⟩⟩, ⟨⟨true,49400194⟩,⟨true,49251547⟩⟩,
        ⟨⟨false,5279554⟩,⟨false,5298648⟩⟩, ⟨⟨true,562365⟩,⟨true,559375⟩⟩,
        ⟨⟨false,60948⟩,⟨false,61969⟩⟩, ⟨⟨true,7028⟩,⟨true,6225⟩⟩,
        ⟨⟨false,450⟩,⟨false,1224⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5309496719179⟩,⟨false,5315891876450⟩⟩, [
        ⟨⟨false,5277255431540⟩,⟨false,5283655091022⟩⟩,
        ⟨⟨true,582788846025⟩,⟨true,581642223455⟩⟩,
        ⟨⟨false,64193079411⟩,⟨false,64369008316⟩⟩, ⟨⟨true,7119105710⟩,⟨true,7094129997⟩⟩,
        ⟨⟨false,785022403⟩,⟨false,788407008⟩⟩, ⟨⟨true,87426795⟩,⟨true,86981999⟩⟩,
        ⟨⟨false,9650112⟩,⟨false,9707338⟩⟩, ⟨⟨true,1079231⟩,⟨true,1071954⟩⟩,
        ⟨⟨false,119209⟩,⟨false,120149⟩⟩, ⟨⟨true,13411⟩,⟨true,13257⟩⟩,
        ⟨⟨false,1453⟩,⟨false,1519⟩⟩, ⟨⟨true,192⟩,⟨true,136⟩⟩], [
        ⟨⟨false,5309496719179⟩,⟨false,5315891876450⟩⟩,
        ⟨⟨true,586354210967⟩,⟨true,585205312773⟩⟩,
        ⟨⟨false,64587366942⟩,⟨false,64763858704⟩⟩, ⟨⟨true,7162891180⟩,⟨true,7137818173⟩⟩,
        ⟨⟨false,789869380⟩,⟨false,793268707⟩⟩, ⟨⟨true,87967298⟩,⟨true,87520427⟩⟩,
        ⟨⟨false,9709999⟩,⟨false,9767503⟩⟩, ⟨⟨true,1085937⟩,⟨true,1078621⟩⟩,
        ⟨⟨false,119952⟩,⟨false,120898⟩⟩, ⟨⟨true,13494⟩,⟨true,13338⟩⟩,
        ⟨⟨false,1465⟩,⟨false,1527⟩⟩, ⟨⟨true,193⟩,⟨true,138⟩⟩, ⟨⟨true,8⟩,⟨false,45⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8668851934838⟩,⟨false,8678794546920⟩⟩, [
        ⟨⟨false,8621099842000⟩,⟨false,8631053041496⟩⟩,
        ⟨⟨true,904555658602⟩,⟨true,902802392173⟩⟩,
        ⟨⟨false,95094294680⟩,⟨false,95354549594⟩⟩, ⟨⟨true,10108280597⟩,⟨true,10072633472⟩⟩,
        ⟨⟨false,1072615363⟩,⟨false,1077280022⟩⟩, ⟨⟨true,115391730⟩,⟨true,114798557⟩⟩,
        ⟨⟨false,12345104⟩,⟨false,12419155⟩⟩, ⟨⟨true,1342653⟩,⟨true,1333473⟩⟩,
        ⟨⟨false,144613⟩,⟨false,145793⟩⟩, ⟨⟨true,15933⟩,⟨true,15707⟩⟩,
        ⟨⟨false,1669⟩,⟨false,1788⟩⟩, ⟨⟨true,241⟩,⟨true,134⟩⟩], [
        ⟨⟨false,8668851934838⟩,⟨false,8678794546920⟩⟩,
        ⟨⟨true,909616776813⟩,⟨true,907860546906⟩⟩,
        ⟨⟨false,95632941150⟩,⟨false,95893950371⟩⟩, ⟨⟨true,10166059668⟩,⟨true,10130284446⟩⟩,
        ⟨⟨false,1078815137⟩,⟨false,1083498711⟩⟩, ⟨⟨true,116064046⟩,⟨true,115468267⟩⟩,
        ⟨⟨false,12417753⟩,⟨false,12492145⟩⟩, ⟨⟨true,1350612⟩,⟨true,1341383⟩⟩,
        ⟨⟨false,145479⟩,⟨false,146664⟩⟩, ⟨⟨true,16027⟩,⟨true,15801⟩⟩,
        ⟨⟨false,1681⟩,⟨false,1797⟩⟩, ⟨⟨true,242⟩,⟨true,136⟩⟩, ⟨⟨true,24⟩,⟨false,77⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10776085687664⟩,⟨false,10787940785230⟩⟩, [
        ⟨⟨false,10721267149106⟩,⟨false,10733137668683⟩⟩,
        ⟨⟨true,1076644316689⟩,⟨true,1074576270605⟩⟩,
        ⟨⟨false,109178919331⟩,⟨false,109478197382⟩⟩,
        ⟨⟨true,11270309675⟩,⟨true,11230347210⟩⟩, ⟨⟨false,1168005804⟩,⟨false,1173119140⟩⟩,
        ⟨⟨true,123314966⟩,⟨true,122676870⟩⟩, ⟨⟨false,12997258⟩,⟨false,13075726⟩⟩,
        ⟨⟨true,1397198⟩,⟨true,1387566⟩⟩, ⟨⟨false,149090⟩,⟨false,150353⟩⟩,
        ⟨⟨true,16335⟩,⟨true,16058⟩⟩, ⟨⟨false,1674⟩,⟨false,1845⟩⟩, ⟨⟨true,273⟩,⟨true,118⟩⟩], [
        ⟨⟨false,10776085687664⟩,⟨false,10787940785230⟩⟩,
        ⟨⟨true,1082286437448⟩,⟨true,1080215269940⟩⟩,
        ⟨⟨false,109765425152⟩,⟨false,110065517157⟩⟩,
        ⟨⟨true,11332050346⟩,⟨true,11291950932⟩⟩, ⟨⟨false,1174532794⟩,⟨false,1179666105⟩⟩,
        ⟨⟨true,124014549⟩,⟨true,123373726⟩⟩, ⟨⟨false,13072165⟩,⟨false,13150987⟩⟩,
        ⟨⟨true,1405347⟩,⟨true,1395665⟩⟩, ⟨⟨false,149972⟩,⟨false,151241⟩⟩,
        ⟨⟨true,16430⟩,⟨true,16154⟩⟩, ⟨⟨false,1686⟩,⟨false,1854⟩⟩, ⟨⟨true,274⟩,⟨true,120⟩⟩,
        ⟨⟨true,40⟩,⟨false,109⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12086545518289⟩,⟨false,12099395569524⟩⟩, [
        ⟨⟨false,12028732122493⟩,⟨false,12041600726164⟩⟩,
        ⟨⟨true,1164997447617⟩,⟨true,1162768744324⟩⟩,
        ⟨⟨false,115149890903⟩,⟨false,115466522022⟩⟩,
        ⟨⟨true,11677668595⟩,⟨true,11636076130⟩⟩, ⟨⟨false,1195672920⟩,⟨false,1200928926⟩⟩,
        ⟨⟨true,125220095⟩,⟨true,124570001⟩⟩, ⟨⟨false,13127211⟩,⟨false,13206691⟩⟩,
        ⟨⟨true,1406247⟩,⟨true,1396498⟩⟩, ⟨⟨false,149683⟩,⟨false,151003⟩⟩,
        ⟨⟨true,16402⟩,⟨true,16076⟩⟩, ⟨⟨false,1658⟩,⟨false,1877⟩⟩, ⟨⟨true,305⟩,⟨true,102⟩⟩], [
        ⟨⟨false,12086545518289⟩,⟨false,12099395569524⟩⟩,
        ⟨⟨true,1170843084392⟩,⟨true,1168611246043⟩⟩,
        ⟨⟨false,115750273876⟩,⟨false,116067735663⟩⟩,
        ⟨⟨true,11740361076⟩,⟨true,11698629414⟩⟩, ⟨⟨false,1202265102⟩,⟨false,1207541314⟩⟩,
        ⟨⟨true,125924189⟩,⟨true,125271346⟩⟩, ⟨⟨false,13202429⟩,⟨false,13282264⟩⟩,
        ⟨⟨true,1414418⟩,⟨true,1404617⟩⟩, ⟨⟨false,150567⟩,⟨false,151893⟩⟩,
        ⟨⟨true,16497⟩,⟨true,16172⟩⟩, ⟨⟨false,1670⟩,⟨false,1886⟩⟩, ⟨⟨true,306⟩,⟨true,104⟩⟩,
        ⟨⟨true,56⟩,⟨false,141⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12894503776610⟩,⟨false,12907847466183⟩⟩, [
        ⟨⟨false,12835545375256⟩,⟨false,12848909355798⟩⟩,
        ⟨⟨true,1207865915981⟩,⟨true,1205556442369⟩⟩,
        ⟨⟨false,117432851445⟩,⟨false,117756791508⟩⟩,
        ⟨⟨true,11800752963⟩,⟨true,11758602265⟩⟩, ⟨⟨false,1202286132⟩,⟨false,1207581526⟩⟩,
        ⟨⟨true,125581641⟩,⟨true,124928860⟩⟩, ⟨⟨false,13146770⟩,⟨false,13226456⟩⟩,
        ⟨⟨true,1407354⟩,⟨true,1397548⟩⟩, ⟨⟨false,149718⟩,⟨false,151088⟩⟩,
        ⟨⟨true,16434⟩,⟨true,16060⟩⟩, ⟨⟨false,1642⟩,⟨false,1909⟩⟩, ⟨⟨true,337⟩,⟨true,86⟩⟩], [
        ⟨⟨false,12894503776610⟩,⟨false,12907847466183⟩⟩,
        ⟨⟨true,1213772995470⟩,⟨true,1211460396474⟩⟩,
        ⟨⟨false,118036551258⟩,⟨false,118361326110⟩⟩,
        ⟨⟨true,11863625922⟩,⟨true,11821335543⟩⟩, ⟨⟨false,1208888129⟩,⟨false,1214203774⟩⟩,
        ⟨⟨true,126286276⟩,⟨true,125630743⟩⟩, ⟨⟨false,13222018⟩,⟨false,13302058⟩⟩,
        ⟨⟨true,1415528⟩,⟨true,1405667⟩⟩, ⟨⟨false,150602⟩,⟨false,151978⟩⟩,
        ⟨⟨true,16529⟩,⟨true,16156⟩⟩, ⟨⟨false,1654⟩,⟨false,1918⟩⟩, ⟨⟨true,338⟩,⟨true,88⟩⟩,
        ⟨⟨true,72⟩,⟨false,173⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13388368887669⟩,⟨false,13401941123595⟩⟩, [
        ⟨⟨false,13329038626404⟩,⟨false,13342631978745⟩⟩,
        ⟨⟨true,1226920802841⟩,⟨true,1224571068268⟩⟩,
        ⟨⟨false,118174032277⟩,⟨false,118500816496⟩⟩,
        ⟨⟨true,11830126869⟩,⟨true,11787811837⟩⟩, ⟨⟨false,1203449134⟩,⟨false,1208753263⟩⟩,
        ⟨⟨true,125628846⟩,⟨true,124975594⟩⟩, ⟨⟨false,13148642⟩,⟨false,13228397⟩⟩,
        ⟨⟨true,1407456⟩,⟨true,1397601⟩⟩, ⟨⟨false,149702⟩,⟨false,151120⟩⟩,
        ⟨⟨true,16466⟩,⟨true,16044⟩⟩, ⟨⟨false,1626⟩,⟨false,1941⟩⟩, ⟨⟨true,369⟩,⟨true,70⟩⟩], [
        ⟨⟨false,13388368887669⟩,⟨false,13401941123595⟩⟩,
        ⟨⟨true,1232842531054⟩,⟨true,1230489677042⟩⟩,
        ⟨⟨false,118778315579⟩,⟨false,119105935447⟩⟩,
        ⟨⟨true,11893023363⟩,⟨true,11850568565⟩⟩, ⟨⟨false,1210052081⟩,⟨false,1215376466⟩⟩,
        ⟨⟨true,126333522⟩,⟨true,125677515⟩⟩, ⟨⟨false,13223892⟩,⟨false,13304000⟩⟩,
        ⟨⟨true,1415630⟩,⟨true,1405720⟩⟩, ⟨⟨false,150586⟩,⟨false,152010⟩⟩,
        ⟨⟨true,16561⟩,⟨true,16140⟩⟩, ⟨⟨false,1638⟩,⟨false,1950⟩⟩, ⟨⟨true,370⟩,⟨true,72⟩⟩,
        ⟨⟨true,88⟩,⟨false,205⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13687651839686⟩,⟨false,13701318242678⟩⟩, [
        ⟨⟨false,13628232768873⟩,⟨false,13641920599798⟩⟩,
        ⟨⟨true,1234105595391⟩,⟨true,1231735717180⟩⟩,
        ⟨⟨false,118350830752⟩,⟨false,118678574965⟩⟩,
        ⟨⟨true,11834643750⟩,⟨true,11792292076⟩⟩, ⟨⟨false,1203565288⟩,⟨false,1208870728⟩⟩,
        ⟨⟨true,125631978⟩,⟨true,124978645⟩⟩, ⟨⟨false,13148701⟩,⟨false,13228505⟩⟩,
        ⟨⟨true,1407488⟩,⟨true,1397585⟩⟩, ⟨⟨false,149686⟩,⟨false,151152⟩⟩,
        ⟨⟨true,16498⟩,⟨true,16028⟩⟩, ⟨⟨false,1610⟩,⟨false,1973⟩⟩, ⟨⟨true,401⟩,⟨true,54⟩⟩], [
        ⟨⟨false,13687651839686⟩,⟨false,13701318242678⟩⟩,
        ⟨⟨true,1240029572545⟩,⟨true,1237656576321⟩⟩,
        ⟨⟨false,118955172400⟩,⟨false,119283752398⟩⟩,
        ⟨⟨true,11897541793⟩,⟨true,11855050346⟩⟩, ⟨⟨false,1210168276⟩,⟨false,1215493972⟩⟩,
        ⟨⟨true,126336656⟩,⟨true,125680567⟩⟩, ⟨⟨false,13223951⟩,⟨false,13304108⟩⟩,
        ⟨⟨true,1415662⟩,⟨true,1405704⟩⟩, ⟨⟨false,150570⟩,⟨false,152042⟩⟩,
        ⟨⟨true,16593⟩,⟨true,16124⟩⟩, ⟨⟨false,1622⟩,⟨false,1982⟩⟩, ⟨⟨true,402⟩,⟨true,56⟩⟩,
        ⟨⟨true,104⟩,⟨false,237⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13867460174886⟩,⟨false,13881156531129⟩⟩, [
        ⟨⟨false,13808031685453⟩,⟨false,13821749533551⟩⟩,
        ⟨⟨true,1235784588950⟩,⟨true,1233404396240⟩⟩,
        ⟨⟨false,118369494158⟩,⟨false,118697456733⟩⟩,
        ⟨⟨true,11834877502⟩,⟨true,11792521788⟩⟩, ⟨⟨false,1203568257⟩,⟨false,1208873807⟩⟩,
        ⟨⟨true,125632047⟩,⟨true,124978664⟩⟩, ⟨⟨false,13148685⟩,⟨false,13228537⟩⟩,
        ⟨⟨true,1407520⟩,⟨true,1397569⟩⟩, ⟨⟨false,149670⟩,⟨false,151184⟩⟩,
        ⟨⟨true,16530⟩,⟨true,16012⟩⟩, ⟨⟨false,1594⟩,⟨false,2005⟩⟩, ⟨⟨true,433⟩,⟨true,38⟩⟩], [
        ⟨⟨false,13867460174886⟩,⟨false,13881156531129⟩⟩,
        ⟨⟨true,1241708681978⟩,⟨true,1239325371245⟩⟩,
        ⟨⟨false,118973837310⟩,⟨false,119302635682⟩⟩,
        ⟨⟨true,11897775568⟩,⟨true,11855280079⟩⟩, ⟨⟨false,1210171245⟩,⟨false,1215497051⟩⟩,
        ⟨⟨true,126336725⟩,⟨true,125680586⟩⟩, ⟨⟨false,13223935⟩,⟨false,13304140⟩⟩,
        ⟨⟨true,1415694⟩,⟨true,1405688⟩⟩, ⟨⟨false,150554⟩,⟨false,152074⟩⟩,
        ⟨⟨true,16625⟩,⟨true,16108⟩⟩, ⟨⟨false,1606⟩,⟨false,2014⟩⟩, ⟨⟨true,434⟩,⟨true,40⟩⟩,
        ⟨⟨true,120⟩,⟨false,269⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13974553341613⟩,⟨false,13988266538865⟩⟩, [
        ⟨⟨false,13915122294027⟩,⟨false,13928857009010⟩⟩,
        ⟨⟨true,1235204940944⟩,⟨true,1232818804341⟩⟩,
        ⟨⟨false,118374548256⟩,⟨false,118702583268⟩⟩,
        ⟨⟨true,11834827937⟩,⟨true,11792471179⟩⟩, ⟨⟨false,1203568760⟩,⟨false,1208874368⟩⟩,
        ⟨⟨true,125632062⟩,⟨true,124978631⟩⟩, ⟨⟨false,13148669⟩,⟨false,13228569⟩⟩,
        ⟨⟨true,1407537⟩,⟨true,1397538⟩⟩, ⟨⟨false,149654⟩,⟨false,151216⟩⟩,
        ⟨⟨true,16547⟩,⟨true,15981⟩⟩, ⟨⟨false,1578⟩,⟨false,2037⟩⟩, ⟨⟨true,450⟩,⟨true,7⟩⟩], [
        ⟨⟨false,13974553341613⟩,⟨false,13988266538865⟩⟩,
        ⟨⟨true,1241129008814⟩,⟨true,1238739754415⟩⟩,
        ⟨⟨false,118978891675⟩,⟨false,119307762485⟩⟩,
        ⟨⟨true,11897726000⟩,⟨true,11855229469⟩⟩, ⟨⟨false,1210171748⟩,⟨false,1215497612⟩⟩,
        ⟨⟨true,126336740⟩,⟨true,125680553⟩⟩, ⟨⟨false,13223919⟩,⟨false,13304172⟩⟩,
        ⟨⟨true,1415711⟩,⟨true,1405657⟩⟩, ⟨⟨false,150538⟩,⟨false,152106⟩⟩,
        ⟨⟨true,16642⟩,⟨true,16077⟩⟩, ⟨⟨false,1590⟩,⟨false,2046⟩⟩, ⟨⟨true,451⟩,⟨true,9⟩⟩,
        ⟨⟨true,136⟩,⟨false,301⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14037784558067⟩,⟨false,14051517704841⟩⟩, [
        ⟨⟨false,13978339913556⟩,⟨false,13992094645937⟩⟩,
        ⟨⟨true,1233925338432⟩,⟨true,1231535246001⟩⟩,
        ⟨⟨false,118401596176⟩,⟨false,118729780516⟩⟩,
        ⟨⟨true,11834233261⟩,⟨true,11791871617⟩⟩, ⟨⟨false,1203582276⟩,⟨false,1208888070⟩⟩,
        ⟨⟨true,125631768⟩,⟨true,124978286⟩⟩, ⟨⟨false,13148656⟩,⟨false,13228604⟩⟩,
        ⟨⟨true,1407553⟩,⟨true,1397506⟩⟩, ⟨⟨false,149638⟩,⟨false,151248⟩⟩,
        ⟨⟨true,16563⟩,⟨true,15949⟩⟩, ⟨⟨false,1562⟩,⟨false,2069⟩⟩, ⟨⟨true,466⟩,⟨false,25⟩⟩], [
        ⟨⟨false,14037784558067⟩,⟨false,14051517704841⟩⟩,
        ⟨⟨true,1239849107311⟩,⟨true,1237455897872⟩⟩,
        ⟨⟨false,119005946406⟩,⟨false,119334966537⟩⟩,
        ⟨⟨true,11897131166⟩,⟨true,11854629749⟩⟩, ⟨⟨false,1210185268⟩,⟨false,1215511318⟩⟩,
        ⟨⟨true,126336446⟩,⟨true,125680208⟩⟩, ⟨⟨false,13223906⟩,⟨false,13304207⟩⟩,
        ⟨⟨true,1415727⟩,⟨true,1405625⟩⟩, ⟨⟨false,150522⟩,⟨false,152138⟩⟩,
        ⟨⟨true,16658⟩,⟨true,16045⟩⟩, ⟨⟨false,1574⟩,⟨false,2078⟩⟩, ⟨⟨true,467⟩,⟨false,23⟩⟩,
        ⟨⟨true,152⟩,⟨false,333⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14074797580911⟩,⟨false,14088548429393⟩⟩, [
        ⟨⟨false,14015329661805⟩,⟨false,14029102165109⟩⟩,
        ⟨⟨true,1232625151783⟩,⟨true,1230232309801⟩⟩,
        ⟨⟨false,118447973022⟩,⟨false,118776332770⟩⟩,
        ⟨⟨true,11832554987⟩,⟨true,11790184351⟩⟩, ⟨⟨false,1203643834⟩,⟨false,1208950098⟩⟩,
        ⟨⟨true,125629503⟩,⟨true,124975953⟩⟩, ⟨⟨false,13148717⟩,⟨false,13228717⟩⟩,
        ⟨⟨true,1407569⟩,⟨true,1397474⟩⟩, ⟨⟨false,149622⟩,⟨false,151280⟩⟩,
        ⟨⟨true,16579⟩,⟨true,15917⟩⟩, ⟨⟨false,1546⟩,⟨false,2101⟩⟩, ⟨⟨true,482⟩,⟨false,57⟩⟩], [
        ⟨⟨false,14074797580911⟩,⟨false,14088548429393⟩⟩,
        ⟨⟨true,1238548078470⟩,⟨true,1236152120522⟩⟩,
        ⟨⟨false,119052354159⟩,⟨false,119381549702⟩⟩,
        ⟨⟨true,11895451742⟩,⟨true,11852941332⟩⟩, ⟨⟨false,1210246870⟩,⟨false,1215573390⟩⟩,
        ⟨⟨true,126334180⟩,⟨true,125677875⟩⟩, ⟨⟨false,13223967⟩,⟨false,13304320⟩⟩,
        ⟨⟨true,1415743⟩,⟨true,1405593⟩⟩, ⟨⟨false,150506⟩,⟨false,152170⟩⟩,
        ⟨⟨true,16674⟩,⟨true,16013⟩⟩, ⟨⟨false,1558⟩,⟨false,2110⟩⟩, ⟨⟨true,483⟩,⟨false,55⟩⟩,
        ⟨⟨true,168⟩,⟨false,365⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14096277409656⟩,⟨false,14110042123865⟩⟩, [
        ⟨⟨false,14036782243134⟩,⟨false,14050568665998⟩⟩,
        ⟨⟨true,1231549559412⟩,⟨true,1229154764224⟩⟩,
        ⟨⟨false,118502294238⟩,⟨false,118830822601⟩⟩,
        ⟨⟨true,11829791450⟩,⟨true,11787408827⟩⟩, ⟨⟨false,1203785421⟩,⟨false,1209092510⟩⟩,
        ⟨⟨true,125622219⟩,⟨true,124968572⟩⟩, ⟨⟨false,13149073⟩,⟨false,13229123⟩⟩,
        ⟨⟨true,1407573⟩,⟨true,1397430⟩⟩, ⟨⟨false,149606⟩,⟨false,151312⟩⟩,
        ⟨⟨true,16595⟩,⟨true,15885⟩⟩, ⟨⟨false,1530⟩,⟨false,2133⟩⟩, ⟨⟨true,498⟩,⟨false,89⟩⟩], [
        ⟨⟨false,14096277409656⟩,⟨false,14110042123865⟩⟩,
        ⟨⟨true,1237471099972⟩,⟨true,1235073189714⟩⟩,
        ⟨⟨false,119106746406⟩,⟨false,119436110596⟩⟩,
        ⟨⟨true,11892684537⟩,⟨true,11850162134⟩⟩, ⟨⟨false,1210388649⟩,⟨false,1215715993⟩⟩,
        ⟨⟨true,126326884⟩,⟨true,125670484⟩⟩, ⟨⟨false,13224323⟩,⟨false,13304726⟩⟩,
        ⟨⟨true,1415747⟩,⟨true,1405549⟩⟩, ⟨⟨false,150490⟩,⟨false,152202⟩⟩,
        ⟨⟨true,16690⟩,⟨true,15981⟩⟩, ⟨⟨false,1542⟩,⟨false,2142⟩⟩, ⟨⟨true,499⟩,⟨false,87⟩⟩,
        ⟨⟨true,184⟩,⟨false,397⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14108635754609⟩,⟨false,14122410569346⟩⟩, [
        ⟨⟨false,14049114175927⟩,⟨false,14062910734624⟩⟩,
        ⟨⟨true,1230745464300⟩,⟨true,1228349253477⟩⟩,
        ⟨⟨false,118554952224⟩,⟨false,118883627958⟩⟩,
        ⟨⟨true,11826327883⟩,⟨true,11783931981⟩⟩, ⟨⟨false,1204014220⟩,⟨false,1209322446⟩⟩,
        ⟨⟨true,125607062⟩,⟨true,124953280⟩⟩, ⟨⟨false,13150059⟩,⟨false,13230169⟩⟩,
        ⟨⟨true,1407529⟩,⟨true,1397337⟩⟩, ⟨⟨false,149590⟩,⟨false,151344⟩⟩,
        ⟨⟨true,16611⟩,⟨true,15853⟩⟩, ⟨⟨false,1514⟩,⟨false,2165⟩⟩, ⟨⟨true,514⟩,⟨false,121⟩⟩], [
        ⟨⟨false,14108635754609⟩,⟨false,14122410569346⟩⟩,
        ⟨⟨true,1236665267565⟩,⟨true,1234265942253⟩⟩,
        ⟨⟨false,119159519160⟩,⟨false,119489030810⟩⟩,
        ⟨⟨true,11889213357⟩,⟨true,11846677661⟩⟩, ⟨⟨false,1210617955⟩,⟨false,1215946440⟩⟩,
        ⟨⟨true,126311693⟩,⟨true,125655159⟩⟩, ⟨⟨false,13225311⟩,⟨false,13305772⟩⟩,
        ⟨⟨true,1415703⟩,⟨true,1405456⟩⟩, ⟨⟨false,150474⟩,⟨false,152234⟩⟩,
        ⟨⟨true,16706⟩,⟨true,15949⟩⟩, ⟨⟨false,1526⟩,⟨false,2174⟩⟩, ⟨⟨true,515⟩,⟨false,119⟩⟩,
        ⟨⟨true,200⟩,⟨false,429⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14115685006838⟩,⟨false,14129466825736⟩⟩, [
        ⟨⟨false,14056140604386⟩,⟨false,14069944186894⟩⟩,
        ⟨⟨true,1230180905067⟩,⟨true,1227783672937⟩⟩,
        ⟨⟨false,118600444714⟩,⟨false,118929241830⟩⟩,
        ⟨⟨true,11822651438⟩,⟨true,11780242392⟩⟩, ⟨⟨false,1204312188⟩,⟨false,1209621770⟩⟩,
        ⟨⟨true,125582864⟩,⟨true,124928907⟩⟩, ⟨⟨false,13152012⟩,⟨false,13232179⟩⟩,
        ⟨⟨true,1407392⟩,⟨true,1397151⟩⟩, ⟨⟨false,149578⟩,⟨false,151380⟩⟩,
        ⟨⟨true,16627⟩,⟨true,15821⟩⟩, ⟨⟨false,1498⟩,⟨false,2197⟩⟩, ⟨⟨true,530⟩,⟨false,153⟩⟩], [
        ⟨⟨false,14115685006838⟩,⟨false,14129466825736⟩⟩,
        ⟨⟨true,1236098863776⟩,⟨true,1233698517178⟩⟩,
        ⟨⟨false,119205161147⟩,⟨false,119534794323⟩⟩,
        ⟨⟨true,11885524758⟩,⟨true,11842975898⟩⟩, ⟨⟨false,1210916916⟩,⟨false,1216246755⟩⟩,
        ⟨⟨true,126287412⟩,⟨true,125630703⟩⟩, ⟨⟨false,13227268⟩,⟨false,13307792⟩⟩,
        ⟨⟨true,1415565⟩,⟨true,1405270⟩⟩, ⟨⟨false,150462⟩,⟨false,152270⟩⟩,
        ⟨⟨true,16722⟩,⟨true,15917⟩⟩, ⟨⟨false,1510⟩,⟨false,2206⟩⟩, ⟨⟨true,531⟩,⟨false,151⟩⟩,
        ⟨⟨true,216⟩,⟨false,461⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14119671389855⟩,⟨false,14133457890451⟩⟩, [
        ⟨⟨false,14060108758027⟩,⟨false,14073917030949⟩⟩,
        ⟨⟨true,1229801673442⟩,⟨true,1227403718632⟩⟩,
        ⟨⟨false,118636762608⟩,⟨false,118965655880⟩⟩,
        ⟨⟨true,11819166231⟩,⟨true,11776745132⟩⟩, ⟨⟨false,1204647330⟩,⟨false,1209958365⟩⟩,
        ⟨⟨true,125550588⟩,⟨true,124896424⟩⟩, ⟨⟨false,13155105⟩,⟨false,13235341⟩⟩,
        ⟨⟨true,1407113⟩,⟨true,1396824⟩⟩, ⟨⟨false,149584⟩,⟨false,151434⟩⟩,
        ⟨⟨true,16643⟩,⟨true,15789⟩⟩, ⟨⟨false,1482⟩,⟨false,2229⟩⟩, ⟨⟨true,546⟩,⟨false,185⟩⟩], [
        ⟨⟨false,14119671389855⟩,⟨false,14133457890451⟩⟩,
        ⟨⟨true,1235717882724⟩,⟨true,1233316812965⟩⟩,
        ⟨⟨false,119241647275⟩,⟨false,119571376791⟩⟩,
        ⟨⟨true,11882023339⟩,⟨true,11839462399⟩⟩, ⟨⟨false,1211253623⟩,⟨false,1216584921⟩⟩,
        ⟨⟨true,126254986⟩,⟨true,125598068⟩⟩, ⟨⟨false,13230379⟩,⟨false,13310968⟩⟩,
        ⟨⟨true,1415286⟩,⟨true,1404941⟩⟩, ⟨⟨false,150468⟩,⟨false,152324⟩⟩,
        ⟨⟨true,16738⟩,⟨true,15885⟩⟩, ⟨⟨false,1494⟩,⟨false,2238⟩⟩, ⟨⟨true,547⟩,⟨false,183⟩⟩,
        ⟨⟨true,232⟩,⟨false,493⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14121906342024⟩,⟨false,14135695881629⟩⟩, [
        ⟨⟨false,14062329976128⟩,⟨false,14076141290079⟩⟩,
        ⟨⟨true,1229555415815⟩,⟨true,1227156960755⟩⟩,
        ⟨⟨false,118664106707⟩,⟨false,118993074004⟩⟩,
        ⟨⟨true,11816125284⟩,⟨true,11773693767⟩⟩, ⟨⟨false,1204986029⟩,⟨false,1210298504⟩⟩,
        ⟨⟨true,125512825⟩,⟨true,124858429⟩⟩, ⟨⟨false,13159304⟩,⟨false,13239609⟩⟩,
        ⟨⟨true,1406664⟩,⟨true,1396325⟩⟩, ⟨⟨false,149613⟩,⟨false,151511⟩⟩,
        ⟨⟨true,16659⟩,⟨true,15757⟩⟩, ⟨⟨false,1466⟩,⟨false,2261⟩⟩, ⟨⟨true,562⟩,⟨false,217⟩⟩], [
        ⟨⟨false,14121906342024⟩,⟨false,14135695881629⟩⟩,
        ⟨⟨true,1235470097684⟩,⟨true,1233068526858⟩⟩,
        ⟨⟨false,119269161506⟩,⟨false,119598965260⟩⟩,
        ⟨⟨true,11878963412⟩,⟨true,11836392015⟩⟩, ⟨⟨false,1211594442⟩,⟨false,1216927184⟩⟩,
        ⟨⟨true,126216986⟩,⟨true,125559835⟩⟩, ⟨⟨false,13234604⟩,⟨false,13315264⟩⟩,
        ⟨⟨true,1414835⟩,⟨true,1404438⟩⟩, ⟨⟨false,150497⟩,⟨false,152401⟩⟩,
        ⟨⟨true,16754⟩,⟨true,15853⟩⟩, ⟨⟨false,1478⟩,⟨false,2270⟩⟩, ⟨⟨true,563⟩,⟨false,215⟩⟩,
        ⟨⟨true,248⟩,⟨false,525⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,117804817262⟩,⟨false,127621885367⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,117804817262⟩,⟨false,127621885367⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z62B0
