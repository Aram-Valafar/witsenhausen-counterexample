import Discharge.CalEarly.P3Z23D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z23B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z23D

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

private def midA : Iv := ⟨⟨false,22430278921083⟩,⟨false,22432317858933⟩⟩
private def halfA : Iv := ⟨⟨false,4007212759137⟩,⟨false,4007276081640⟩⟩
private def midB : Iv := ⟨⟨false,30604773454318⟩,⟨false,30605824584495⟩⟩
private def halfB : Iv := ⟨⟨false,4166230643921⟩,⟨false,4167281774098⟩⟩
private def midDiff : Iv := ⟨⟨true,8174494533238⟩,⟨true,8173506725559⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134139132337⟩,⟨true,4134086859763⟩⟩,
    ⟨⟨false,131933197156⟩,⟨false,131934124183⟩⟩, ⟨⟨false,1168403776⟩,⟨false,1168494668⟩⟩,
    ⟨⟨true,13627555⟩,⟨true,13627423⟩⟩, ⟨⟨true,1037025⟩,⟨true,1036933⟩⟩,
    ⟨⟨false,10985⟩,⟨false,10989⟩⟩, ⟨⟨false,1337⟩,⟨false,1341⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134084319702⟩,⟨false,4134141708331⟩⟩,
    ⟨⟨false,132574465846⟩,⟨false,132610485409⟩⟩, ⟨⟨false,1469891796⟩,⟨false,1470563493⟩⟩,
    ⟨⟨true,12693174⟩,⟨true,12680416⟩⟩, ⟨⟨true,1333711⟩,⟨true,1332431⟩⟩,
    ⟨⟨false,5911⟩,⟨false,5934⟩⟩, ⟨⟨false,2072⟩,⟨false,2081⟩⟩, ⟨⟨false,22⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1774734491238⟩,⟨false,1775315554160⟩⟩, [
        ⟨⟨false,1763603893906⟩,⟨false,1764190198116⟩⟩,
        ⟨⟨true,197762946524⟩,⟨true,197606613414⟩⟩,
        ⟨⟨false,22171695500⟩,⟨false,22199632211⟩⟩, ⟨⟨true,2495416828⟩,⟨true,2491084326⟩⟩,
        ⟨⟨false,280261989⟩,⟨false,280886659⟩⟩, ⟨⟨true,31659445⟩,⟨true,31573254⟩⟩,
        ⟨⟨false,3561598⟩,⟨false,3573172⟩⟩, ⟨⟨true,403817⟩,⟨true,402273⟩⟩,
        ⟨⟨false,45482⟩,⟨false,45709⟩⟩, ⟨⟨true,5200⟩,⟨true,5128⟩⟩,
        ⟨⟨false,557⟩,⟨false,613⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1774734491238⟩,⟨false,1775315554160⟩⟩,
        ⟨⟨true,199013537264⟩,⟨true,198857193366⟩⟩,
        ⟨⟨false,22312394415⟩,⟨false,22340401229⟩⟩, ⟨⟨true,2511283394⟩,⟨true,2506935062⟩⟩,
        ⟨⟨false,282050043⟩,⟨false,282677409⟩⟩, ⟨⟨true,31861825⟩,⟨true,31775216⟩⟩,
        ⟨⟨false,3584442⟩,⟨false,3596069⟩⟩, ⟨⟨true,406413⟩,⟨true,404861⟩⟩,
        ⟨⟨false,45775⟩,⟨false,46004⟩⟩, ⟨⟨true,5234⟩,⟨true,5161⟩⟩,
        ⟨⟨false,564⟩,⟨false,617⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3071964587648⟩,⟨false,3072921160577⟩⟩, [
        ⟨⟨false,3054661044121⟩,⟨false,3055626692520⟩⟩,
        ⟨⟨true,323787700592⟩,⟨true,323528076205⟩⟩,
        ⟨⟨false,34475775407⟩,⟨false,34520446632⟩⟩, ⟨⟨true,3702161975⟩,⟨true,3695524943⟩⟩,
        ⟨⟨false,398375247⟩,⟨false,399292893⟩⟩, ⟨⟨true,43298177⟩,⟨true,43176438⟩⟩,
        ⟨⟨false,4703435⟩,⟨false,4719212⟩⟩, ⟨⟨true,516874⟩,⟨true,514817⟩⟩,
        ⟨⟨false,56575⟩,⟨false,56899⟩⟩, ⟨⟨true,6329⟩,⟨true,6202⟩⟩,
        ⟨⟨false,642⟩,⟨false,749⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3071964587648⟩,⟨false,3072921160577⟩⟩,
        ⟨⟨true,325642522265⟩,⟨true,325382927594⟩⟩,
        ⟨⟨false,34675732560⟩,⟨false,34720503533⟩⟩, ⟨⟨true,3723856280⟩,⟨true,3717197131⟩⟩,
        ⟨⟨false,400736184⟩,⟨false,401657485⟩⟩, ⟨⟨true,43557158⟩,⟨true,43434874⟩⟩,
        ⟨⟨false,4731857⟩,⟨false,4747705⟩⟩, ⟨⟨true,520022⟩,⟨true,517954⟩⟩,
        ⟨⟨false,56923⟩,⟨false,57251⟩⟩, ⟨⟨true,6370⟩,⟨true,6242⟩⟩,
        ⟨⟨false,649⟩,⟨false,753⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4012332236430⟩,⟨false,4013525386631⟩⟩, [
        ⟨⟨false,3991786946778⟩,⟨false,3992991800272⟩⟩,
        ⟨⟨true,401590947988⟩,⟨true,401263390449⟩⟩,
        ⟨⟨false,40940466552⟩,⟨false,40994903813⟩⟩, ⟨⟨true,4242307509⟩,⟨true,4234503169⟩⟩,
        ⟨⟨false,443422733⟩,⟨false,444468315⟩⟩, ⟨⟨true,47085725⟩,⟨true,46950628⟩⟩,
        ⟨⟨false,5020386⟩,⟨false,5037537⟩⟩, ⟨⟨true,543703⟩,⟨true,541480⟩⟩,
        ⟨⟨false,58803⟩,⟨false,59185⟩⟩, ⟨⟨true,6544⟩,⟨true,6366⟩⟩,
        ⟨⟨false,634⟩,⟨false,789⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4012332236430⟩,⟨false,4013525386631⟩⟩,
        ⟨⟨true,403716002884⟩,⟨true,403388516577⟩⟩,
        ⟨⟨false,41163013279⟩,⟨false,41217562060⟩⟩, ⟨⟨true,4265896745⟩,⟨true,4258067986⟩⟩,
        ⟨⟨false,445942618⟩,⟨false,446992158⟩⟩, ⟨⟨true,47358123⟩,⟨true,47222445⟩⟩,
        ⟨⟨false,5049935⟩,⟨false,5067162⟩⟩, ⟨⟨true,546948⟩,⟨true,544714⟩⟩,
        ⟨⟨false,59159⟩,⟨false,59547⟩⟩, ⟨⟨true,6587⟩,⟨true,6408⟩⟩,
        ⟨⟨false,641⟩,⟨false,794⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4688376886790⟩,⟨false,4689714531487⟩⟩, [
        ⟨⟨false,4666248417622⟩,⟨false,4667599451375⟩⟩,
        ⟨⟨true,447700478462⟩,⟨true,447328316683⟩⟩,
        ⟨⟨false,44098621640⟩,⟨false,44158572375⟩⟩, ⟨⟨true,4460189544⟩,⟨true,4451831108⟩⟩,
        ⟨⟨false,458432683⟩,⟨false,459529018⟩⟩, ⟨⟨true,48130508⟩,⟨true,47990968⟩⟩,
        ⟨⟨false,5092726⟩,⟨false,5110281⟩⟩, ⟨⟨true,548804⟩,⟨true,546508⟩⟩,
        ⟨⟨false,59131⟩,⟨false,59564⟩⟩, ⟨⟨true,6593⟩,⟨true,6367⟩⟩,
        ⟨⟨false,618⟩,⟨false,821⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4688376886790⟩,⟨false,4689714531487⟩⟩,
        ⟨⟨true,449934452231⟩,⟨true,449562389642⟩⟩,
        ⟨⟨false,44328692926⟩,⟨false,44388759525⟩⟩, ⟨⟨true,4484301066⟩,⟨true,4475917465⟩⟩,
        ⟨⟨false,460988839⟩,⟨false,462089221⟩⟩, ⟨⟨true,48405443⟩,⟨true,48265318⟩⟩,
        ⟨⟨false,5122452⟩,⟨false,5140083⟩⟩, ⟨⟨true,552062⟩,⟨true,549754⟩⟩,
        ⟨⟨false,59489⟩,⟨false,59928⟩⟩, ⟨⟨true,6636⟩,⟨true,6409⟩⟩,
        ⟨⟨false,625⟩,⟨false,826⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5170380304241⟩,⟨false,5171802751400⟩⟩, [
        ⟨⟨false,5147554943094⟩,⟨false,5148991778090⟩⟩,
        ⟨⟨true,473517301711⟩,⟨true,473115831323⟩⟩,
        ⟨⟨false,45488891857⟩,⟨false,45551810448⟩⟩, ⟨⟨true,4535836443⟩,⟨true,4527238711⟩⟩,
        ⟨⟨false,462546686⟩,⟨false,463660541⟩⟩, ⟨⟨true,48357444⟩,⟨true,48216659⟩⟩,
        ⟨⟨false,5105156⟩,⟨false,5122830⟩⟩, ⟨⟨true,549521⟩,⟨true,547174⟩⟩,
        ⟨⟨false,59145⟩,⟨false,59627⟩⟩, ⟨⟨true,6625⟩,⟨true,6351⟩⟩,
        ⟨⟨false,602⟩,⟨false,853⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5170380304241⟩,⟨false,5171802751400⟩⟩,
        ⟨⟨true,475789060127⟩,⟨true,475387703428⟩⟩,
        ⟨⟨false,45721025359⟩,⟨false,45784061261⟩⟩, ⟨⟨true,4560061316⟩,⟨true,4551438207⟩⟩,
        ⟨⟨false,465109080⟩,⟨false,466227005⟩⟩, ⟨⟨true,48632728⟩,⟨true,48491357⟩⟩,
        ⟨⟨false,5134903⟩,⟨false,5152648⟩⟩, ⟨⟨true,552781⟩,⟨true,550421⟩⟩,
        ⟨⟨false,59503⟩,⟨false,59991⟩⟩, ⟨⟨true,6668⟩,⟨true,6393⟩⟩,
        ⟨⟨false,609⟩,⟨false,858⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5511197806954⟩,⟨false,5512667350493⟩⟩, [
        ⟨⟨false,5488112428202⟩,⟨false,5489596889216⟩⟩,
        ⟨⟨true,486746573265⟩,⟨true,486325767696⟩⟩,
        ⟨⟨false,46007449968⟩,⟨false,46071849207⟩⟩, ⟨⟨true,4556513989⟩,⟨true,4547827395⟩⟩,
        ⟨⟨false,463372890⟩,⟨false,464491605⟩⟩, ⟨⟨true,48391194⟩,⟨true,48250131⟩⟩,
        ⟨⟨false,5106502⟩,⟨false,5124236⟩⟩, ⟨⟨true,549601⟩,⟨true,547205⟩⟩,
        ⟨⟨false,59129⟩,⟨false,59659⟩⟩, ⟨⟨true,6657⟩,⟨true,6335⟩⟩,
        ⟨⟨false,586⟩,⟨false,885⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5511197806954⟩,⟨false,5512667350493⟩⟩,
        ⟨⟨true,489028649624⟩,⟨true,488607963347⟩⟩,
        ⟨⟨false,46239997752⟩,⟨false,46304514716⟩⟩, ⟨⟨true,4580755700⟩,⟨true,4572043679⟩⟩,
        ⟨⟨false,465935973⟩,⟨false,467058760⟩⟩, ⟨⟨true,48666508⟩,⟨true,48524857⟩⟩,
        ⟨⟨false,5136252⟩,⟨false,5154055⟩⟩, ⟨⟨true,552861⟩,⟨true,550452⟩⟩,
        ⟨⟨false,59487⟩,⟨false,60023⟩⟩, ⟨⟨true,6700⟩,⟨true,6377⟩⟩,
        ⟨⟨false,593⟩,⟨false,890⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5750193842623⟩,⟨false,5751687401008⟩⟩, [
        ⟨⟨false,5727037576382⟩,⟨false,5728546282584⟩⟩,
        ⟨⟨true,492477444543⟩,⟨true,492043788960⟩⟩,
        ⟨⟨false,46148652156⟩,⟨false,46213689465⟩⟩, ⟨⟨true,4560124229⟩,⟨true,4551412817⟩⟩,
        ⟨⟨false,463466138⟩,⟨false,464585768⟩⟩, ⟨⟨true,48393721⟩,⟨true,48252587⟩⟩,
        ⟨⟨false,5106545⟩,⟨false,5124327⟩⟩, ⟨⟨true,549633⟩,⟨true,547189⟩⟩,
        ⟨⟨false,59113⟩,⟨false,59691⟩⟩, ⟨⟨true,6689⟩,⟨true,6319⟩⟩,
        ⟨⟨false,570⟩,⟨false,917⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5750193842623⟩,⟨false,5751687401008⟩⟩,
        ⟨⟨true,494761319495⟩,⟨true,494327784464⟩⟩,
        ⟨⟨false,46381246763⟩,⟨false,46446401874⟩⟩, ⟨⟨true,4584367192⟩,⟨true,4575630345⟩⟩,
        ⟨⟨false,466029256⟩,⟨false,467152956⟩⟩, ⟨⟨true,48669036⟩,⟨true,48527313⟩⟩,
        ⟨⟨false,5136295⟩,⟨false,5154146⟩⟩, ⟨⟨true,552893⟩,⟨true,550436⟩⟩,
        ⟨⟨false,59471⟩,⟨false,60055⟩⟩, ⟨⟨true,6732⟩,⟨true,6361⟩⟩,
        ⟨⟨false,577⟩,⟨false,922⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5916403608790⟩,⟨false,5917907609238⟩⟩, [
        ⟨⟨false,5893238998249⟩,⟨false,5894758200792⟩⟩,
        ⟨⟨true,493983215830⟩,⟨true,493540930741⟩⟩,
        ⟨⟨false,46165195634⟩,⟨false,46230413348⟩⟩, ⟨⟨true,4560329916⟩,⟨true,4551615176⟩⟩,
        ⟨⟨false,463468744⟩,⟨false,464588466⟩⟩, ⟨⟨true,48393784⟩,⟨true,48252602⟩⟩,
        ⟨⟨false,5106529⟩,⟨false,5124359⟩⟩, ⟨⟨true,549665⟩,⟨true,547173⟩⟩,
        ⟨⟨false,59097⟩,⟨false,59723⟩⟩, ⟨⟨true,6721⟩,⟨true,6303⟩⟩,
        ⟨⟨false,554⟩,⟨false,949⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5916403608790⟩,⟨false,5917907609238⟩⟩,
        ⟨⟨true,496267192799⟩,⟨true,495825028252⟩⟩,
        ⟨⟨false,46397791560⟩,⟨false,46463127092⟩⟩, ⟨⟨true,4584572896⟩,⟨true,4575832721⟩⟩,
        ⟨⟨false,466031862⟩,⟨false,467155655⟩⟩, ⟨⟨true,48669099⟩,⟨true,48527328⟩⟩,
        ⟨⟨false,5136279⟩,⟨false,5154178⟩⟩, ⟨⟨true,552925⟩,⟨true,550420⟩⟩,
        ⟨⟨false,59455⟩,⟨false,60087⟩⟩, ⟨⟨true,6764⟩,⟨true,6345⟩⟩,
        ⟨⟨false,561⟩,⟨false,954⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6031037048915⟩,⟨false,6032548209246⟩⟩, [
        ⟨⟨false,6007869322535⟩,⟨false,6009395712350⟩⟩,
        ⟨⟨true,493303229417⟩,⟨true,492855063085⟩⟩,
        ⟨⟨false,46171360169⟩,⟨false,46236657089⟩⟩, ⟨⟨true,4560266889⟩,⟨true,4551550947⟩⟩,
        ⟨⟨false,463469415⟩,⟨false,464589200⟩⟩, ⟨⟨true,48393797⟩,⟨true,48252567⟩⟩,
        ⟨⟨false,5106513⟩,⟨false,5124391⟩⟩, ⟨⟨true,549682⟩,⟨true,547142⟩⟩,
        ⟨⟨false,59081⟩,⟨false,59755⟩⟩, ⟨⟨true,6738⟩,⟨true,6272⟩⟩,
        ⟨⟨false,538⟩,⟨false,981⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6031037048915⟩,⟨false,6032548209246⟩⟩,
        ⟨⟨true,495587174440⟩,⟨true,495139128918⟩⟩,
        ⟨⟨false,46403956446⟩,⟨false,46469371184⟩⟩, ⟨⟨true,4584509866⟩,⟨true,4575768488⟩⟩,
        ⟨⟨false,466032533⟩,⟨false,467156389⟩⟩, ⟨⟨true,48669112⟩,⟨true,48527293⟩⟩,
        ⟨⟨false,5136263⟩,⟨false,5154210⟩⟩, ⟨⟨true,552942⟩,⟨true,550389⟩⟩,
        ⟨⟨false,59439⟩,⟨false,60119⟩⟩, ⟨⟨true,6781⟩,⟨true,6314⟩⟩,
        ⟨⟨false,545⟩,⟨false,986⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6109443890340⟩,⟨false,6110963239994⟩⟩, [
        ⟨⟨false,6086258076243⟩,⟨false,6087792732910⟩⟩,
        ⟨⟨true,491657849781⟩,⟨true,491205609976⟩⟩,
        ⟨⟨false,46207372106⟩,⟨false,46272831308⟩⟩, ⟨⟨true,4559448468⟩,⟨true,4550726852⟩⟩,
        ⟨⟨false,463488627⟩,⟨false,464608617⟩⟩, ⟨⟨true,48393355⟩,⟨true,48252074⟩⟩,
        ⟨⟨false,5106503⟩,⟨false,5124429⟩⟩, ⟨⟨true,549698⟩,⟨true,547110⟩⟩,
        ⟨⟨false,59065⟩,⟨false,59787⟩⟩, ⟨⟨true,6754⟩,⟨true,6240⟩⟩,
        ⟨⟨false,522⟩,⟨false,1013⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6109443890340⟩,⟨false,6110963239994⟩⟩,
        ⟨⟨true,493941383601⟩,⟨true,493489265640⟩⟩,
        ⟨⟨false,46439978043⟩,⟨false,46505555061⟩⟩, ⟨⟨true,4583691210⟩,⟨true,4574944158⟩⟩,
        ⟨⟨false,466051751⟩,⟨false,467175813⟩⟩, ⟨⟨true,48668670⟩,⟨true,48526800⟩⟩,
        ⟨⟨false,5136253⟩,⟨false,5154248⟩⟩, ⟨⟨true,552958⟩,⟨true,550357⟩⟩,
        ⟨⟨false,59423⟩,⟨false,60151⟩⟩, ⟨⟨true,6797⟩,⟨true,6282⟩⟩,
        ⟨⟨false,529⟩,⟨false,1018⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6162629429567⟩,⟨false,6164156583904⟩⟩, [
        ⟨⟨false,6139408346029⟩,⟨false,6140950897850⟩⟩,
        ⟨⟨true,489738395737⟩,⟨true,489283296863⟩⟩,
        ⟨⟨false,46277698168⟩,⟨false,46343352748⟩⟩, ⟨⟨true,4556835439⟩,⟨true,4548103169⟩⟩,
        ⟨⟨false,463587001⟩,⟨false,464707579⟩⟩, ⟨⟨true,48389624⟩,⟨true,48248270⟩⟩,
        ⟨⟨false,5106624⟩,⟨false,5124598⟩⟩, ⟨⟨true,549714⟩,⟨true,547078⟩⟩,
        ⟨⟨false,59049⟩,⟨false,59819⟩⟩, ⟨⟨true,6770⟩,⟨true,6208⟩⟩,
        ⟨⟨false,506⟩,⟨false,1045⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6162629429567⟩,⟨false,6164156583904⟩⟩,
        ⟨⟨true,492020619079⟩,⟨true,491565643715⟩⟩,
        ⟨⟨false,46510353461⟩,⟨false,46576125844⟩⟩, ⟨⟨true,4581076296⟩,⟨true,4572318592⟩⟩,
        ⟨⟨false,466150198⟩,⟨false,467274846⟩⟩, ⟨⟨true,48664937⟩,⟨true,48522993⟩⟩,
        ⟨⟨false,5136374⟩,⟨false,5154417⟩⟩, ⟨⟨true,552974⟩,⟨true,550325⟩⟩,
        ⟨⟨false,59407⟩,⟨false,60183⟩⟩, ⟨⟨true,6813⟩,⟨true,6250⟩⟩,
        ⟨⟨false,513⟩,⟨false,1050⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6198408590225⟩,⟨false,6199942519461⟩⟩, [
        ⟨⟨false,6175140021679⟩,⟨false,6176689432130⟩⟩,
        ⟨⟨true,487905271260⟩,⟨true,487448142655⟩⟩,
        ⟨⟨false,46372422433⟩,⟨false,46438271577⟩⟩, ⟨⟨true,4551905406⟩,⟨true,4543158613⟩⟩,
        ⟨⟨false,463845378⟩,⟨false,464966990⟩⟩, ⟨⟨true,48376012⟩,⟨true,48234545⟩⟩,
        ⟨⟨false,5107324⟩,⟨false,5125351⟩⟩, ⟨⟨true,549699⟩,⟨true,547015⟩⟩,
        ⟨⟨false,59033⟩,⟨false,59851⟩⟩, ⟨⟨true,6786⟩,⟨true,6176⟩⟩,
        ⟨⟨false,490⟩,⟨false,1077⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6198408590225⟩,⟨false,6199942519461⟩⟩,
        ⟨⟨true,490185023287⟩,⟨true,489728020112⟩⟩,
        ⟨⟨false,46605207262⟩,⟨false,46671174217⟩⟩, ⟨⟨true,4576139424⟩,⟨true,4567367196⟩⟩,
        ⟨⟨false,466408937⟩,⟨false,467534619⟩⟩, ⟨⟨true,48651305⟩,⟨true,48509248⟩⟩,
        ⟨⟨false,5137075⟩,⟨false,5155171⟩⟩, ⟨⟨true,552959⟩,⟨true,550262⟩⟩,
        ⟨⟨false,59391⟩,⟨false,60215⟩⟩, ⟨⟨true,6829⟩,⟨true,6218⟩⟩,
        ⟨⟨false,497⟩,⟨false,1082⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6222279210420⟩,⟨false,6223818684139⟩⟩, [
        ⟨⟨false,6198957524366⟩,⟨false,6200512547929⟩⟩,
        ⟨⟨true,486320082154⟩,⟨true,485861500180⟩⟩,
        ⟨⟨false,46478380544⟩,⟨false,46544405914⟩⟩, ⟨⟨true,4544792117⟩,⟨true,4536028425⟩⟩,
        ⟨⟨false,464324951⟩,⟨false,465448069⟩⟩, ⟨⟨true,48343565⟩,⟨true,48201929⟩⟩,
        ⟨⟨false,5109506⟩,⟨false,5127592⟩⟩, ⟨⟨true,549572⟩,⟨true,546840⟩⟩,
        ⟨⟨false,59019⟩,⟨false,59885⟩⟩, ⟨⟨true,6802⟩,⟨true,6144⟩⟩,
        ⟨⟨false,474⟩,⟨false,1109⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6222279210420⟩,⟨false,6223818684139⟩⟩,
        ⟨⟨true,488596268333⟩,⟨true,488137813610⟩⟩,
        ⟨⟨false,46711405792⟩,⟨false,46777549014⟩⟩, ⟨⟨true,4569009859⟩,⟨true,4560220715⟩⟩,
        ⟨⟨false,466889617⟩,⟨false,468016807⟩⟩, ⟨⟨true,48618780⟩,⟨true,48476556⟩⟩,
        ⟨⟨false,5139264⟩,⟨false,5157419⟩⟩, ⟨⟨true,552832⟩,⟨true,550087⟩⟩,
        ⟨⟨false,59377⟩,⟨false,60249⟩⟩, ⟨⟨true,6845⟩,⟨true,6186⟩⟩,
        ⟨⟨false,481⟩,⟨false,1114⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6238073286631⟩,⟨false,6239617111661⟩⟩, [
        ⟨⟨false,6214698539674⟩,⟨false,6216257966243⟩⟩,
        ⟨⟨true,485031332522⟩,⟨true,484571695154⟩⟩,
        ⟨⟨false,46584194817⟩,⟨false,46650371226⟩⟩, ⟨⟨true,4536078933⟩,⟨true,4527297622⟩⟩,
        ⟨⟨false,465044493⟩,⟨false,466169500⟩⟩, ⟨⟨true,48283995⟩,⟨true,48142126⟩⟩,
        ⟨⟨false,5114433⟩,⟨false,5132583⟩⟩, ⟨⟨true,549183⟩,⟨true,546402⟩⟩,
        ⟨⟨false,59030⟩,⟨false,59944⟩⟩, ⟨⟨true,6818⟩,⟨true,6112⟩⟩,
        ⟨⟨false,458⟩,⟨false,1141⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6238073286631⟩,⟨false,6239617111661⟩⟩,
        ⟨⟨true,487303149402⟩,⟨true,486843640954⟩⟩,
        ⟨⟨false,46817580887⟩,⟨false,46883875232⟩⟩, ⟨⟨true,4560266792⟩,⟨true,4551460005⟩⟩,
        ⟨⟨false,467611640⟩,⟨false,468740725⟩⟩, ⟨⟨true,48559004⟩,⟨true,48416545⟩⟩,
        ⟨⟨false,5144206⟩,⟨false,5162428⟩⟩, ⟨⟨true,552443⟩,⟨true,549647⟩⟩,
        ⟨⟨false,59388⟩,⟨false,60308⟩⟩, ⟨⟨true,6861⟩,⟨true,6154⟩⟩,
        ⟨⟨false,465⟩,⟨false,1146⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6248437151152⟩,⟨false,6249984282705⟩⟩, [
        ⟨⟨false,6225013360833⟩,⟨false,6226576130267⟩⟩,
        ⟨⟨true,484028209448⟩,⟨true,483567791616⟩⟩,
        ⟨⟨false,46681948643⟩,⟨false,46748249872⟩⟩, ⟨⟨true,4526533222⟩,⟨true,4517734857⟩⟩,
        ⟨⟨false,465978564⟩,⟨false,467105711⟩⟩, ⟨⟨true,48192428⟩,⟨true,48050259⟩⟩,
        ⟨⟨false,5123406⟩,⟨false,5141633⟩⟩, ⟨⟨true,548321⟩,⟨true,545486⟩⟩,
        ⟨⟨false,59093⟩,⟨false,60055⟩⟩, ⟨⟨true,6834⟩,⟨true,6080⟩⟩,
        ⟨⟨false,442⟩,⟨false,1173⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6248437151152⟩,⟨false,6249984282705⟩⟩,
        ⟨⟨true,486295237109⟩,⟨true,485834949433⟩⟩,
        ⟨⟨false,46915803343⟩,⟨false,46982222642⟩⟩, ⟨⟨true,4550675128⟩,⟨true,4541851252⟩⟩,
        ⟨⟨false,468550221⟩,⟨false,469681458⟩⟩, ⟨⟨true,48466993⟩,⟨true,48324232⟩⟩,
        ⟨⟨false,5153226⟩,⟨false,5171525⟩⟩, ⟨⟨true,551574⟩,⟨true,548729⟩⟩,
        ⟨⟨false,59451⟩,⟨false,60420⟩⟩, ⟨⟨true,6877⟩,⟨true,6122⟩⟩,
        ⟨⟨false,449⟩,⟨false,1178⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6255181595803⟩,⟨false,6256731174891⟩⟩, [
        ⟨⟨false,6231715013097⟩,⟨false,6233280253936⟩⟩,
        ⟨⟨true,483272992894⟩,⟨true,482812000400⟩⟩,
        ⟨⟨false,46767185808⟩,⟨false,46833587396⟩⟩, ⟨⟨true,4516898171⟩,⟨true,4508084156⟩⟩,
        ⟨⟨false,467069371⟩,⟨false,468198803⟩⟩, ⟨⟨true,48068761⟩,⟨true,47926242⟩⟩,
        ⟨⟨false,5137430⟩,⟨false,5155743⟩⟩, ⟨⟨true,546748⟩,⟨true,543860⟩⟩,
        ⟨⟨false,59251⟩,⟨false,60262⟩⟩, ⟨⟨true,6837⟩,⟨true,6035⟩⟩,
        ⟨⟨false,426⟩,⟨false,1205⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6255181595803⟩,⟨false,6256731174891⟩⟩,
        ⟨⟨true,485535183261⟩,⟨true,485074321612⟩⟩,
        ⟨⟨false,47001588155⟩,⟨false,47068107993⟩⟩, ⟨⟨true,4540977978⟩,⟨true,4532138406⟩⟩,
        ⟨⟨false,469648082⟩,⟨false,470781611⟩⟩, ⟨⟨true,48342525⟩,⟨true,48199411⟩⟩,
        ⟨⟨false,5167340⟩,⟨false,5185730⟩⟩, ⟨⟨true,549991⟩,⟨true,547089⟩⟩,
        ⟨⟨false,59612⟩,⟨false,60629⟩⟩, ⟨⟨true,6880⟩,⟨true,6077⟩⟩,
        ⟨⟨false,433⟩,⟨false,1210⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5620934905467⟩,⟨false,5627721460265⟩⟩, [
        ⟨⟨false,5585368626769⟩,⟨false,5592161764581⟩⟩,
        ⟨⟨true,629680181763⟩,⟨true,628423113918⟩⟩,
        ⟨⟨false,70800542598⟩,⟨false,70998432121⟩⟩, ⟨⟨true,8016044252⟩,⟨true,7987286862⟩⟩,
        ⟨⟨false,902263784⟩,⟨false,906248719⟩⟩, ⟨⟨true,102589575⟩,⟨true,102054406⟩⟩,
        ⟨⟨false,11558068⟩,⟨false,11628398⟩⟩, ⟨⟨true,1319753⟩,⟨true,1310631⟩⟩,
        ⟨⟨false,148789⟩,⟨false,149985⟩⟩, ⟨⟨true,17082⟩,⟨true,16897⟩⟩,
        ⟨⟨false,1902⟩,⟨false,1968⟩⟩, ⟨⟨true,250⟩,⟨true,193⟩⟩], [
        ⟨⟨false,5620934905467⟩,⟨false,5627721460265⟩⟩,
        ⟨⟨true,633695067574⟩,⟨true,632435517752⟩⟩,
        ⟨⟨false,71253797405⟩,⟨false,71452336331⟩⟩, ⟨⟨true,8067427749⟩,⟨true,8038554608⟩⟩,
        ⟨⟨false,908070120⟩,⟨false,912073008⟩⟩, ⟨⟨true,103250599⟩,⟨true,102712827⟩⟩,
        ⟨⟨false,11632825⟩,⟨false,11703513⟩⟩, ⟨⟨true,1328300⟩,⟨true,1319131⟩⟩,
        ⟨⟨false,149756⟩,⟨false,150960⟩⟩, ⟨⟨true,17196⟩,⟨true,17008⟩⟩,
        ⟨⟨false,1914⟩,⟨false,1981⟩⟩, ⟨⟨true,251⟩,⟨true,195⟩⟩, ⟨⟨true,2⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9154536961549⟩,⟨false,9165065252987⟩⟩, [
        ⟨⟨false,9101968642950⟩,⟨false,9112511109867⟩⟩,
        ⟨⟨true,975136915776⟩,⟨true,973216990328⟩⟩,
        ⟨⟨false,104667331604⟩,⟨false,104959793279⟩⟩,
        ⟨⟨true,11360692380⟩,⟨true,11319683919⟩⟩, ⟨⟨false,1230734429⟩,⟨false,1236221902⟩⟩,
        ⟨⟨true,135200074⟩,⟨true,134486934⟩⟩, ⟨⟨false,14765771⟩,⟨false,14856707⟩⟩,
        ⟨⟨true,1639888⟩,⟨true,1628395⟩⟩, ⟨⟨false,180303⟩,⟨false,181796⟩⟩,
        ⟨⟨true,20270⟩,⟨true,20009⟩⟩, ⟨⟨false,2188⟩,⟨false,2310⟩⟩, ⟨⟨true,308⟩,⟨true,198⟩⟩], [
        ⟨⟨false,9154536961549⟩,⟨false,9165065252987⟩⟩,
        ⟨⟨true,980825496843⟩,⟨true,978902360300⟩⟩,
        ⟨⟨false,105285490123⟩,⟨false,105578820817⟩⟩,
        ⟨⟨true,11428394776⟩,⟨true,11387234062⟩⟩, ⟨⟨false,1238151177⟩,⟨false,1243661702⟩⟩,
        ⟨⟨true,136021297⟩,⟨true,135304898⟩⟩, ⟨⟨false,14856360⟩,⟨false,14947732⟩⟩,
        ⟨⟨true,1650017⟩,⟨true,1638469⟩⟩, ⟨⟨false,181428⟩,⟨false,182929⟩⟩,
        ⟨⟨true,20399⟩,⟨true,20134⟩⟩, ⟨⟨false,2201⟩,⟨false,2323⟩⟩, ⟨⟨true,309⟩,⟨true,200⟩⟩,
        ⟨⟨true,18⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11356101451860⟩,⟨false,11368634282627⟩⟩, [
        ⟨⟨false,11295839172004⟩,⟨false,11308391950528⟩⟩,
        ⟨⟨true,1158660441575⟩,⟨true,1156397548655⟩⟩,
        ⟨⟨false,120000515750⟩,⟨false,120336625462⟩⟩,
        ⟨⟨true,12652259405⟩,⟨true,12606310782⟩⟩, ⟨⟨false,1338957556⟩,⟨false,1344970094⟩⟩,
        ⟨⟨true,144378333⟩,⟨true,143611485⟩⟩, ⟨⟨false,15536844⟩,⟨false,15633158⟩⟩,
        ⟨⟨true,1705737⟩,⟨true,1693686⟩⟩, ⟨⟨false,185825⟩,⟨false,187412⟩⟩,
        ⟨⟨true,20770⟩,⟨true,20456⟩⟩, ⟨⟨false,2202⟩,⟨false,2376⟩⟩, ⟨⟨true,340⟩,⟨true,182⟩⟩], [
        ⟨⟨false,11356101451860⟩,⟨false,11368634282627⟩⟩,
        ⟨⟨true,1164994793545⟩,⟨true,1162728533242⟩⟩,
        ⟨⟨false,120672979800⟩,⟨false,121010026546⟩⟩,
        ⟨⟨true,12724550917⟩,⟨true,12678439599⟩⟩, ⟨⟨false,1346761233⟩,⟨false,1352798117⟩⟩,
        ⟨⟨true,145232474⟩,⟨true,144462220⟩⟩, ⟨⟨false,15630214⟩,⟨false,15726982⟩⟩,
        ⟨⟨true,1716103⟩,⟨true,1703996⟩⟩, ⟨⟨false,186970⟩,⟨false,188566⟩⟩,
        ⟨⟨true,20904⟩,⟨true,20582⟩⟩, ⟨⟨false,2215⟩,⟨false,2389⟩⟩, ⟨⟨true,341⟩,⟨true,184⟩⟩,
        ⟨⟨true,34⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12715509613524⟩,⟨false,12729078567211⟩⟩, [
        ⟨⟨false,12652009573452⟩,⟨false,12665602127582⟩⟩,
        ⟨⟨true,1252220339069⟩,⟨true,1249782786113⟩⟩,
        ⟨⟨false,126454887699⟩,⟨false,126810360319⟩⟩,
        ⟨⟨true,13101840426⟩,⟨true,13054031064⟩⟩, ⟨⟨false,1370124619⟩,⟨false,1376303580⟩⟩,
        ⟨⟨true,146569698⟩,⟨true,145788558⟩⟩, ⟨⟨false,15689405⟩,⟨false,15786945⟩⟩,
        ⟨⟨true,1716580⟩,⟨true,1704393⟩⟩, ⟨⟨false,186557⟩,⟨false,188202⟩⟩,
        ⟨⟨true,20851⟩,⟨true,20485⟩⟩, ⟨⟨false,2186⟩,⟨false,2408⟩⟩, ⟨⟨true,372⟩,⟨true,166⟩⟩], [
        ⟨⟨false,12715509613524⟩,⟨false,12729078567211⟩⟩,
        ⟨⟨true,1258779292506⟩,⟨true,1256338365596⟩⟩,
        ⟨⟨false,127142986529⟩,⟨false,127499415132⟩⟩,
        ⟨⟨true,13175226714⟩,⟨true,13127252010⟩⟩, ⟨⟨false,1378004836⟩,⟨false,1384208425⟩⟩,
        ⟨⟨true,147429245⟩,⟨true,146644677⟩⟩, ⟨⟨false,15783156⟩,⟨false,15881151⟩⟩,
        ⟨⟨true,1726974⟩,⟨true,1714733⟩⟩, ⟨⟨false,187704⟩,⟨false,189357⟩⟩,
        ⟨⟨true,20985⟩,⟨true,20611⟩⟩, ⟨⟨false,2199⟩,⟨false,2421⟩⟩, ⟨⟨true,373⟩,⟨true,168⟩⟩,
        ⟨⟨true,50⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13547413247811⟩,⟨false,13561492941769⟩⟩, [
        ⟨⟨false,13482684569091⟩,⟨false,13496789862671⟩⟩,
        ⟨⟨true,1297278213968⟩,⟨true,1294752959962⟩⟩,
        ⟨⟨false,128904243136⟩,⟨false,129267854232⟩⟩,
        ⟨⟨true,13236668792⟩,⟨true,13188223977⟩⟩, ⟨⟨false,1377518288⟩,⟨false,1383743033⟩⟩,
        ⟨⟨true,146982439⟩,⟨true,146198122⟩⟩, ⟨⟨false,15712196⟩,⟨false,15809977⟩⟩,
        ⟨⟨true,1717892⟩,⟨true,1705647⟩⟩, ⟨⟨false,186605⟩,⟨false,188299⟩⟩,
        ⟨⟨true,20883⟩,⟨true,20469⟩⟩, ⟨⟨false,2170⟩,⟨false,2440⟩⟩, ⟨⟨true,404⟩,⟨true,150⟩⟩], [
        ⟨⟨false,13547413247811⟩,⟨false,13561492941769⟩⟩,
        ⟨⟨true,1303904467018⟩,⟨true,1301375853019⟩⟩,
        ⟨⟨false,129596050783⟩,⟨false,129960622495⟩⟩,
        ⟨⟨true,13310261099⟩,⟨true,13261650376⟩⟩, ⟨⟨false,1385409945⟩,⟨false,1391659366⟩⟩,
        ⟨⟨true,147842628⟩,⟨true,147054881⟩⟩, ⟨⟨false,15805981⟩,⟨false,15904219⟩⟩,
        ⟨⟨true,1728292⟩,⟨true,1715991⟩⟩, ⟨⟨false,187752⟩,⟨false,189454⟩⟩,
        ⟨⟨true,21017⟩,⟨true,20595⟩⟩, ⟨⟨false,2183⟩,⟨false,2453⟩⟩, ⟨⟨true,405⟩,⟨true,152⟩⟩,
        ⟨⟨true,66⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14051959350805⟩,⟨false,14066274047819⟩⟩, [
        ⟨⟨false,13986834803951⟩,⟨false,14001176040234⟩⟩,
        ⟨⟨true,1317149654242⟩,⟨true,1314580691700⟩⟩,
        ⟨⟨false,129693136083⟩,⟨false,130059907947⟩⟩,
        ⟨⟨true,13268589510⟩,⟨true,13219958224⟩⟩, ⟨⟨false,1378807999⟩,⟨false,1385042847⟩⟩,
        ⟨⟨true,147035892⟩,⟨true,146251024⟩⟩, ⟨⟨false,15714365⟩,⟨false,15812215⟩⟩,
        ⟨⟨true,1718009⟩,⟨true,1705712⟩⟩, ⟨⟨false,186589⟩,⟨false,188331⟩⟩,
        ⟨⟨true,20915⟩,⟨true,20453⟩⟩, ⟨⟨false,2154⟩,⟨false,2472⟩⟩, ⟨⟨true,436⟩,⟨true,134⟩⟩], [
        ⟨⟨false,14051959350805⟩,⟨false,14066274047819⟩⟩,
        ⟨⟨true,1323791823838⟩,⟨true,1321219508890⟩⟩,
        ⟨⟨false,130385590906⟩,⟨false,130753324340⟩⟩,
        ⟨⟨true,13342208462⟩,⟨true,13293411173⟩⟩, ⟨⟨false,1386700758⟩,⟨false,1392960285⟩⟩,
        ⟨⟨true,147896126⟩,⟨true,147107829⟩⟩, ⟨⟨false,15808151⟩,⟨false,15906460⟩⟩,
        ⟨⟨true,1728409⟩,⟨true,1716056⟩⟩, ⟨⟨false,187736⟩,⟨false,189486⟩⟩,
        ⟨⟨true,21049⟩,⟨true,20579⟩⟩, ⟨⟨false,2167⟩,⟨false,2485⟩⟩, ⟨⟨true,437⟩,⟨true,136⟩⟩,
        ⟨⟨true,82⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14355232091058⟩,⟨false,14369643130387⟩⟩, [
        ⟨⟨false,14290013805117⟩,⟨false,14304451736061⟩⟩,
        ⟨⟨true,1324580082043⟩,⟨true,1321989236693⟩⟩,
        ⟨⟨false,129879697874⟩,⟨false,130247533824⟩⟩,
        ⟨⟨true,13273455443⟩,⟨true,13224782771⟩⟩, ⟨⟨false,1378935642⟩,⟨false,1385171999⟩⟩,
        ⟨⟨true,147039405⟩,⟨true,146254450⟩⟩, ⟨⟨false,15714436⟩,⟨false,15812335⟩⟩,
        ⟨⟨true,1718041⟩,⟨true,1705696⟩⟩, ⟨⟨false,186573⟩,⟨false,188363⟩⟩,
        ⟨⟨true,20947⟩,⟨true,20437⟩⟩, ⟨⟨false,2138⟩,⟨false,2504⟩⟩, ⟨⟨true,468⟩,⟨true,118⟩⟩], [
        ⟨⟨false,14355232091058⟩,⟨false,14369643130387⟩⟩,
        ⟨⟨true,1331224673768⟩,⟨true,1328630477830⟩⟩,
        ⟨⟨false,130572216832⟩,⟨false,130941014502⟩⟩,
        ⟨⟨true,13347076134⟩,⟨true,13298237450⟩⟩, ⟨⟨false,1386828448⟩,⟨false,1393089483⟩⟩,
        ⟨⟨true,147899642⟩,⟨true,147111255⟩⟩, ⟨⟨false,15808222⟩,⟨false,15906580⟩⟩,
        ⟨⟨true,1728441⟩,⟨true,1716040⟩⟩, ⟨⟨false,187720⟩,⟨false,189518⟩⟩,
        ⟨⟨true,21081⟩,⟨true,20563⟩⟩, ⟨⟨false,2151⟩,⟨false,2517⟩⟩, ⟨⟨true,469⟩,⟨true,120⟩⟩,
        ⟨⟨true,98⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14535895657003⟩,⟨false,14550337346711⟩⟩, [
        ⟨⟨false,14470667528843⟩,⟨false,14485136182564⟩⟩,
        ⟨⟨true,1326300078539⟩,⟨true,1323698023881⟩⟩,
        ⟨⟨false,129899188984⟩,⟨false,130267265220⟩⟩,
        ⟨⟨true,13273704597⟩,⟨true,13225027412⟩⟩, ⟨⟨false,1378938869⟩,⟨false,1385175342⟩⟩,
        ⟨⟨true,147039478⟩,⟨true,146254475⟩⟩, ⟨⟨false,15714420⟩,⟨false,15812367⟩⟩,
        ⟨⟨true,1718073⟩,⟨true,1705680⟩⟩, ⟨⟨false,186557⟩,⟨false,188395⟩⟩,
        ⟨⟨true,20979⟩,⟨true,20421⟩⟩, ⟨⟨false,2122⟩,⟨false,2536⟩⟩, ⟨⟨true,500⟩,⟨true,102⟩⟩], [
        ⟨⟨false,14535895657003⟩,⟨false,14550337346711⟩⟩,
        ⟨⟨true,1332944793709⟩,⟨true,1330339388479⟩⟩,
        ⟨⟨false,130591709579⟩,⟨false,130960747546⟩⟩,
        ⟨⟨true,13347325311⟩,⟨true,13298482112⟩⟩, ⟨⟨false,1386831675⟩,⟨false,1393092826⟩⟩,
        ⟨⟨true,147899715⟩,⟨true,147111280⟩⟩, ⟨⟨false,15808206⟩,⟨false,15906612⟩⟩,
        ⟨⟨true,1728473⟩,⟨true,1716024⟩⟩, ⟨⟨false,187704⟩,⟨false,189550⟩⟩,
        ⟨⟨true,21113⟩,⟨true,20547⟩⟩, ⟨⟨false,2135⟩,⟨false,2549⟩⟩, ⟨⟨true,501⟩,⟨true,104⟩⟩,
        ⟨⟨true,114⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14642550940389⟩,⟨false,14657009724696⟩⟩, [
        ⟨⟨false,14577320143187⟩,⟨false,14591805920549⟩⟩,
        ⟨⟨true,1325708736281⟩,⟨true,1323100270931⟩⟩,
        ⟨⟨false,129904458219⟩,⟨false,130272613827⟩⟩,
        ⟨⟨true,13273651733⟩,⟨true,13224973383⟩⟩, ⟨⟨false,1378939419⟩,⟨false,1385175952⟩⟩,
        ⟨⟨true,147039491⟩,⟨true,146254440⟩⟩, ⟨⟨false,15714404⟩,⟨false,15812399⟩⟩,
        ⟨⟨true,1718090⟩,⟨true,1705649⟩⟩, ⟨⟨false,186541⟩,⟨false,188427⟩⟩,
        ⟨⟨true,20996⟩,⟨true,20390⟩⟩, ⟨⟨false,2106⟩,⟨false,2568⟩⟩, ⟨⟨true,517⟩,⟨true,71⟩⟩], [
        ⟨⟨false,14642550940389⟩,⟨false,14657009724696⟩⟩,
        ⟨⟨true,1332353424601⟩,⟨true,1329741608936⟩⟩,
        ⟨⟨false,130596979103⟩,⟨false,130966096446⟩⟩,
        ⟨⟨true,13347272443⟩,⟨true,13298428080⟩⟩, ⟨⟨false,1386832225⟩,⟨false,1393093436⟩⟩,
        ⟨⟨true,147899728⟩,⟨true,147111245⟩⟩, ⟨⟨false,15808190⟩,⟨false,15906644⟩⟩,
        ⟨⟨true,1728490⟩,⟨true,1715993⟩⟩, ⟨⟨false,187688⟩,⟨false,189582⟩⟩,
        ⟨⟨true,21130⟩,⟨true,20516⟩⟩, ⟨⟨false,2119⟩,⟨false,2581⟩⟩, ⟨⟨true,518⟩,⟨true,73⟩⟩,
        ⟨⟨true,130⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14704947750076⟩,⟨false,14719426433791⟩⟩, [
        ⟨⟨false,14639702929910⟩,⟨false,14654208680906⟩⟩,
        ⟨⟨true,1324417994620⟩,⟨true,1321805336264⟩⟩,
        ⟨⟨false,129932345080⟩,⟨false,130300663082⟩⟩,
        ⟨⟨true,13273025069⟩,⟨true,13224341308⟩⟩, ⟨⟨false,1378953981⟩,⟨false,1385190712⟩⟩,
        ⟨⟨true,147039166⟩,⟨true,146254063⟩⟩, ⟨⟨false,15714391⟩,⟨false,15812434⟩⟩,
        ⟨⟨true,1718106⟩,⟨true,1705617⟩⟩, ⟨⟨false,186525⟩,⟨false,188459⟩⟩,
        ⟨⟨true,21012⟩,⟨true,20358⟩⟩, ⟨⟨false,2090⟩,⟨false,2600⟩⟩, ⟨⟨true,533⟩,⟨true,39⟩⟩], [
        ⟨⟨false,14704947750076⟩,⟨false,14719426433791⟩⟩,
        ⟨⟨true,1331062367780⟩,⟨true,1328446359980⟩⟩,
        ⟨⟨false,130624873296⟩,⟨false,130994153029⟩⟩,
        ⟨⟨true,13346645606⟩,⟨true,13297795830⟩⟩, ⟨⟨false,1386846790⟩,⟨false,1393108201⟩⟩,
        ⟨⟨true,147899403⟩,⟨true,147110868⟩⟩, ⟨⟨false,15808177⟩,⟨false,15906679⟩⟩,
        ⟨⟨true,1728506⟩,⟨true,1715961⟩⟩, ⟨⟨false,187672⟩,⟨false,189614⟩⟩,
        ⟨⟨true,21146⟩,⟨true,20484⟩⟩, ⟨⟨false,2103⟩,⟨false,2613⟩⟩, ⟨⟨true,534⟩,⟨true,41⟩⟩,
        ⟨⟨true,146⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14741125878205⟩,⟨false,14755622005574⟩⟩, [
        ⟨⟨false,14675857297637⟩,⟨false,14690380567068⟩⟩,
        ⟨⟨true,1323119337013⟩,⟨true,1320503818319⟩⟩,
        ⟨⟨false,129979680981⟩,⟨false,130348186345⟩⟩,
        ⟨⟨true,13271274621⟩,⟨true,13222581035⟩⟩, ⟨⟨false,1379019594⟩,⟨false,1385256842⟩⟩,
        ⟨⟨true,147036698⟩,⟨true,146251523⟩⟩, ⟨⟨false,15714463⟩,⟨false,15812557⟩⟩,
        ⟨⟨true,1718122⟩,⟨true,1705585⟩⟩, ⟨⟨false,186509⟩,⟨false,188491⟩⟩,
        ⟨⟨true,21028⟩,⟨true,20326⟩⟩, ⟨⟨false,2074⟩,⟨false,2632⟩⟩, ⟨⟨true,549⟩,⟨true,7⟩⟩], [
        ⟨⟨false,14741125878205⟩,⟨false,14755622005574⟩⟩,
        ⟨⟨true,1329762831605⟩,⟨true,1327143964621⟩⟩,
        ⟨⟨false,130672242139⟩,⟨false,131041709247⟩⟩,
        ⟨⟨true,13344893906⟩,⟨true,13296034302⟩⟩, ⟨⟨false,1386912448⟩,⟨false,1393174378⟩⟩,
        ⟨⟨true,147896932⟩,⟨true,147108327⟩⟩, ⟨⟨false,15808249⟩,⟨false,15906802⟩⟩,
        ⟨⟨true,1728522⟩,⟨true,1715929⟩⟩, ⟨⟨false,187656⟩,⟨false,189646⟩⟩,
        ⟨⟨true,21162⟩,⟨true,20452⟩⟩, ⟨⟨false,2087⟩,⟨false,2645⟩⟩, ⟨⟨true,550⟩,⟨true,9⟩⟩,
        ⟨⟨true,162⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14761914873205⟩,⟨false,14776424513665⟩⟩, [
        ⟨⟨false,14696618756829⟩,⟨false,14711155597001⟩⟩,
        ⟨⟨true,1322055701128⟩,⟨true,1319438186728⟩⟩,
        ⟨⟨false,130034569009⟩,⟨false,130403251383⟩⟩,
        ⟨⟨true,13268421406⟩,⟨true,13219714923⟩⟩, ⟨⟨false,1379168963⟩,⟨false,1385407112⟩⟩,
        ⟨⟨true,147028843⟩,⟨true,146243569⟩⟩, ⟨⟨false,15714860⟩,⟨false,15813002⟩⟩,
        ⟨⟨true,1718124⟩,⟨true,1705539⟩⟩, ⟨⟨false,186493⟩,⟨false,188523⟩⟩,
        ⟨⟨true,21044⟩,⟨true,20294⟩⟩, ⟨⟨false,2058⟩,⟨false,2664⟩⟩, ⟨⟨true,565⟩,⟨false,25⟩⟩], [
        ⟨⟨false,14761914873205⟩,⟨false,14776424513665⟩⟩,
        ⟨⟨true,1328697764392⟩,⟨true,1326076902726⟩⟩,
        ⟨⟨false,130727205110⟩,⟨false,131096849267⟩⟩,
        ⟨⟨true,13342036740⟩,⟨true,13293164235⟩⟩, ⟨⟨false,1387062028⟩,⟨false,1393324859⟩⟩,
        ⟨⟨true,147889068⟩,⟨true,147100359⟩⟩, ⟨⟨false,15808646⟩,⟨false,15907248⟩⟩,
        ⟨⟨true,1728524⟩,⟨true,1715883⟩⟩, ⟨⟨false,187640⟩,⟨false,189678⟩⟩,
        ⟨⟨true,21178⟩,⟨true,20420⟩⟩, ⟨⟨false,2071⟩,⟨false,2677⟩⟩, ⟨⟨true,566⟩,⟨false,23⟩⟩,
        ⟨⟨true,178⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14773754134085⟩,⟨false,14788273512026⟩⟩, [
        ⟨⟨false,14708431600565⟩,⟨false,14722978215823⟩⟩,
        ⟨⟨true,1321268689944⟩,⟨true,1318649751443⟩⟩,
        ⟨⟨false,130087229734⟩,⟨false,130456064267⟩⟩,
        ⟨⟨true,13264882309⟩,⟨true,13216161760⟩⟩, ⟨⟨false,1379407839⟩,⟨false,1385647218⟩⟩,
        ⟨⟨true,147012671⟩,⟨true,146227253⟩⟩, ⟨⟨false,15715939⟩,⟨false,15814135⟩⟩,
        ⟨⟨true,1718072⟩,⟨true,1705439⟩⟩, ⟨⟨false,186477⟩,⟨false,188555⟩⟩,
        ⟨⟨true,21060⟩,⟨true,20262⟩⟩, ⟨⟨false,2042⟩,⟨false,2696⟩⟩, ⟨⟨true,581⟩,⟨false,57⟩⟩], [
        ⟨⟨false,14773754134085⟩,⟨false,14788273512026⟩⟩,
        ⟨⟨true,1327908977778⟩,⟨true,1325286692682⟩⟩,
        ⟨⟨false,130779985669⟩,⟨false,131149782080⟩⟩,
        ⟨⟨true,13338489519⟩,⟨true,13289602932⟩⟩, ⟨⟨false,1387301456⟩,⟨false,1393565519⟩⟩,
        ⟨⟨true,147872857⟩,⟨true,147084005⟩⟩, ⟨⟨false,15809727⟩,⟨false,15908384⟩⟩,
        ⟨⟨true,1728472⟩,⟨true,1715783⟩⟩, ⟨⟨false,187624⟩,⟨false,189710⟩⟩,
        ⟨⟨true,21194⟩,⟨true,20388⟩⟩, ⟨⟨false,2055⟩,⟨false,2709⟩⟩, ⟨⟨true,582⟩,⟨false,55⟩⟩,
        ⟨⟨true,194⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14780436332669⟩,⟨false,14794962389792⟩⟩, [
        ⟨⟨false,14715091212393⟩,⟨false,14729644527797⟩⟩,
        ⟨⟨true,1320721964587⟩,⟨true,1318102014833⟩⟩,
        ⟨⟨false,130132243423⟩,⟨false,130501201309⟩⟩,
        ⟨⟨true,13261165447⟩,⟨true,13212431205⟩⟩, ⟨⟨false,1379715632⟩,⟨false,1385956456⟩⟩,
        ⟨⟨true,146987129⟩,⟨true,146201525⟩⟩, ⟨⟨false,15718045⟩,⟨false,15816301⟩⟩,
        ⟨⟨true,1717919⟩,⟨true,1705236⟩⟩, ⟨⟨false,186467⟩,⟨false,188593⟩⟩,
        ⟨⟨true,21076⟩,⟨true,20230⟩⟩, ⟨⟨false,2026⟩,⟨false,2728⟩⟩, ⟨⟨true,597⟩,⟨false,89⟩⟩], [
        ⟨⟨false,14780436332669⟩,⟨false,14794962389792⟩⟩,
        ⟨⟨true,1327360387323⟩,⟨true,1324737091048⟩⟩,
        ⟨⟨false,130825153811⟩,⟨false,131195073719⟩⟩,
        ⟨⟨true,13334759828⟩,⟨true,13285859522⟩⟩, ⟨⟨false,1387610319⟩,⟨false,1393875827⟩⟩,
        ⟨⟨true,147847226⟩,⟨true,147058186⟩⟩, ⟨⟨false,15811839⟩,⟨false,15910559⟩⟩,
        ⟨⟨true,1728318⟩,⟨true,1715580⟩⟩, ⟨⟨false,187614⟩,⟨false,189749⟩⟩,
        ⟨⟨true,21210⟩,⟨true,20356⟩⟩, ⟨⟨false,2039⟩,⟨false,2741⟩⟩, ⟨⟨true,598⟩,⟨false,87⟩⟩,
        ⟨⟨true,210⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14784174148126⟩,⟨false,14798704620509⟩⟩, [
        ⟨⟨false,14718811184156⟩,⟨false,14733368924291⟩⟩,
        ⟨⟨true,1320358717434⟩,⟨true,1317738062666⟩⟩,
        ⟨⟨false,130167787276⟩,⟨false,130536841481⟩⟩,
        ⟨⟨true,13257680322⟩,⟨true,13208933718⟩⟩, ⟨⟨false,1380058057⟩,⟨false,1386300405⟩⟩,
        ⟨⟨true,146953435⟩,⟨true,146167610⟩⟩, ⟨⟨false,15721348⟩,⟨false,15819671⟩⟩,
        ⟨⟨true,1717615⟩,⟨true,1704881⟩⟩, ⟨⟨false,186475⟩,⟨false,188649⟩⟩,
        ⟨⟨true,21092⟩,⟨true,20198⟩⟩, ⟨⟨false,2010⟩,⟨false,2760⟩⟩, ⟨⟨true,613⟩,⟨false,121⟩⟩], [
        ⟨⟨false,14784174148126⟩,⟨false,14798704620509⟩⟩,
        ⟨⟨true,1326995390508⟩,⟨true,1324371388779⟩⟩,
        ⟨⟨false,130860869586⟩,⟨false,131230885992⟩⟩,
        ⟨⟨true,13331257775⟩,⟨true,13282345074⟩⟩, ⟨⟨false,1387954414⟩,⟨false,1394221449⟩⟩,
        ⟨⟨true,147813366⟩,⟨true,147024106⟩⟩, ⟨⟨false,15815159⟩,⟨false,15913946⟩⟩,
        ⟨⟨true,1728013⟩,⟨true,1715223⟩⟩, ⟨⟨false,187622⟩,⟨false,189805⟩⟩,
        ⟨⟨true,21226⟩,⟨true,20324⟩⟩, ⟨⟨false,2023⟩,⟨false,2773⟩⟩, ⟨⟨true,614⟩,⟨false,119⟩⟩,
        ⟨⟨true,226⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14786246292551⟩,⟨false,14800779598701⟩⟩, [
        ⟨⟨false,14720870035833⟩,⟨false,14735430612247⟩⟩,
        ⟨⟨true,1320125492811⟩,⟨true,1317504356887⟩⟩,
        ⟨⟨false,130194247826⟩,⟨false,130563375115⟩⟩,
        ⟨⟨true,13254673589⟩,⟨true,13205916457⟩⟩, ⟨⟨false,1380400232⟩,⟨false,1386644070⟩⟩,
        ⟨⟨true,146914450⟩,⟨true,146128387⟩⟩, ⟨⟨false,15725777⟩,⟨false,15824173⟩⟩,
        ⟨⟨true,1717129⟩,⟨true,1704344⟩⟩, ⟨⟨false,186510⟩,⟨false,188732⟩⟩,
        ⟨⟨true,21108⟩,⟨true,20166⟩⟩, ⟨⟨false,1994⟩,⟨false,2792⟩⟩, ⟨⟨true,629⟩,⟨false,153⟩⟩], [
        ⟨⟨false,14786246292551⟩,⟨false,14800779598701⟩⟩,
        ⟨⟨true,1326760655379⟩,⟨true,1324136171713⟩⟩,
        ⟨⟨false,130887502051⟩,⟨false,131257591751⟩⟩,
        ⟨⟨true,13328231445⟩,⟨true,13279308176⟩⟩, ⟨⟨false,1388298827⟩,⟨false,1394567356⟩⟩,
        ⟨⟨true,147774129⟩,⟨true,146984627⟩⟩, ⟨⟨false,15819617⟩,⟨false,15918479⟩⟩,
        ⟨⟨true,1727525⟩,⟨true,1714683⟩⟩, ⟨⟨false,187657⟩,⟨false,189888⟩⟩,
        ⟨⟨true,21242⟩,⟨true,20292⟩⟩, ⟨⟨false,2007⟩,⟨false,2805⟩⟩, ⟨⟨true,630⟩,⟨false,151⟩⟩,
        ⟨⟨true,242⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,638109426834⟩,⟨true,628292358729⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,638109426834⟩,⟨true,628292358729⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z23B1
