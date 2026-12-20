import Discharge.CalEarly.P3Z12D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z12B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z12D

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

private def midA : Iv := ⟨⟨false,22383485684660⟩,⟨false,22385525353999⟩⟩
private def halfA : Iv := ⟨⟨false,4005769753261⟩,⟨false,4005833171801⟩⟩
private def midB : Iv := ⟨⟨false,30580655333169⟩,⟨false,30581706877108⟩⟩
private def halfB : Iv := ⟨⟨false,4190348351308⟩,⟨false,4191399895247⟩⟩
private def midDiff : Iv := ⟨⟨true,8197169648512⟩,⟨true,8196181523108⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4132937399931⟩,⟨true,4132885172692⟩⟩,
    ⟨⟨false,131912304385⟩,⟨false,131913234478⟩⟩, ⟨⟨false,1166320068⟩,⟨false,1166411007⟩⟩,
    ⟨⟨true,13630461⟩,⟨true,13630327⟩⟩, ⟨⟨true,1035061⟩,⟨true,1034968⟩⟩,
    ⟨⟨false,11000⟩,⟨false,11005⟩⟩, ⟨⟨false,1333⟩,⟨false,1337⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4132881759755⟩,⟨false,4132940848936⟩⟩,
    ⟨⟨false,133403064289⟩,⟨false,133439098480⟩⟩, ⟨⟨false,1485362459⟩,⟨false,1486036514⟩⟩,
    ⟨⟨true,12988820⟩,⟨true,12975856⟩⟩, ⟨⟨true,1363234⟩,⟨true,1361935⟩⟩,
    ⟨⟨false,6297⟩,⟨false,6321⟩⟩, ⟨⟨false,2145⟩,⟨false,2153⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,6⟩,⟨true,3⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1762932845727⟩,⟨false,1763509686312⟩⟩, [
        ⟨⟨false,1751889024483⟩,⟨false,1752471066865⟩⟩,
        ⟨⟨true,196335361494⟩,⟨true,196180228629⟩⟩,
        ⟨⟨false,21998925581⟩,⟨false,22026633304⟩⟩, ⟨⟨true,2474541665⟩,⟨true,2470247007⟩⟩,
        ⟨⟨false,277757712⟩,⟨false,278376576⟩⟩, ⟨⟨true,31358510⟩,⟨true,31273163⟩⟩,
        ⟨⟨false,3525727⟩,⟨false,3537175⟩⟩, ⟨⟨true,399521⟩,⟨true,397994⟩⟩,
        ⟨⟨false,44972⟩,⟨false,45194⟩⟩, ⟨⟨true,5140⟩,⟨true,5069⟩⟩,
        ⟨⟨false,553⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1762932845727⟩,⟨false,1763509686312⟩⟩,
        ⟨⟨true,197575486251⟩,⟨true,197420343016⟩⟩,
        ⟨⟨false,22138366741⟩,⟨false,22166143891⟩⟩, ⟨⟨true,2490257354⟩,⟨true,2485947034⟩⟩,
        ⟨⟨false,279527746⟩,⟨false,280149286⟩⟩, ⟨⟨true,31558731⟩,⟨true,31472977⟩⟩,
        ⟨⟨false,3548308⟩,⟨false,3559820⟩⟩, ⟨⟨true,402088⟩,⟨true,400550⟩⟩,
        ⟨⟨false,45262⟩,⟨false,45489⟩⟩, ⟨⟨true,5173⟩,⟨true,5099⟩⟩,
        ⟨⟨false,557⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3052653697908⟩,⟨false,3053603609197⟩⟩, [
        ⟨⟨false,3035480610266⟩,⟨false,3036439531418⟩⟩,
        ⟨⟨true,321549875235⟩,⟨true,321292160127⟩⟩,
        ⟨⟨false,34215981649⟩,⟨false,34260299489⟩⟩, ⟨⟨true,3671976941⟩,⟨true,3665396268⟩⟩,
        ⟨⟨false,394884331⟩,⟨false,395793636⟩⟩, ⟨⟨true,42892599⟩,⟨true,42772032⟩⟩,
        ⟨⟨false,4656572⟩,⟨false,4672187⟩⟩, ⟨⟨true,511418⟩,⟨true,509382⟩⟩,
        ⟨⟨false,55943⟩,⟨false,56263⟩⟩, ⟨⟨true,6256⟩,⟨true,6133⟩⟩,
        ⟨⟨false,636⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3052653697908⟩,⟨false,3053603609197⟩⟩,
        ⟨⟨true,323389567609⟩,⟨true,323131882493⟩⟩,
        ⟨⟨false,34414185851⟩,⟨false,34458602491⟩⟩, ⟨⟨true,3693467958⟩,⟨true,3686865392⟩⟩,
        ⟨⟨false,397221733⟩,⟨false,398134665⟩⟩, ⟨⟨true,43148841⟩,⟨true,43027739⟩⟩,
        ⟨⟨false,4684671⟩,⟨false,4700362⟩⟩, ⟨⟨true,514534⟩,⟨true,512482⟩⟩,
        ⟨⟨false,56287⟩,⟨false,56612⟩⟩, ⟨⟨true,6295⟩,⟨true,6167⟩⟩,
        ⟨⟨false,640⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,3988393933455⟩,⟨false,3989579062627⟩⟩, [
        ⟨⟨false,3967999834757⟩,⟨false,3969196585587⟩⟩,
        ⟨⟨true,398912996022⟩,⟨true,398587757964⟩⟩,
        ⟨⟨false,40639340062⟩,⟨false,40693358697⟩⟩, ⟨⟨true,4208272646⟩,⟨true,4200533260⟩⟩,
        ⟨⟨false,439577906⟩,⟨false,440614110⟩⟩, ⟨⟨true,46647640⟩,⟨true,46513827⟩⟩,
        ⟨⟨false,4970571⟩,⟨false,4987551⟩⟩, ⟨⟨true,537979⟩,⟨true,535781⟩⟩,
        ⟨⟨false,58147⟩,⟨false,58526⟩⟩, ⟨⟨true,6468⟩,⟨true,6296⟩⟩,
        ⟨⟨false,627⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,3988393933455⟩,⟨false,3989579062627⟩⟩,
        ⟨⟨true,401020994895⟩,⟨true,400695828136⟩⟩,
        ⟨⟨false,40859956305⟩,⟨false,40914085408⟩⟩, ⟨⟨true,4231642325⟩,⟨true,4223878767⟩⟩,
        ⟨⟨false,442072773⟩,⟨false,443112912⟩⟩, ⟨⟨true,46917166⟩,⟨true,46782779⟩⟩,
        ⟨⟨false,4999787⟩,⟨false,5016847⟩⟩, ⟨⟨true,541189⟩,⟨true,538974⟩⟩,
        ⟨⟨false,58499⟩,⟨false,58882⟩⟩, ⟨⟨true,6508⟩,⟨true,6330⟩⟩,
        ⟨⟨false,631⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4661703082569⟩,⟨false,4663031979262⟩⟩, [
        ⟨⟨false,4639734966614⟩,⟨false,4641077161557⟩⟩,
        ⟨⟨true,444795792008⟩,⟨true,444426181395⟩⟩,
        ⟨⟨false,43779224420⟩,⟨false,43838723732⟩⟩, ⟨⟨true,4424706349⟩,⟨true,4416416608⟩⟩,
        ⟨⟨false,454475243⟩,⟨false,455561816⟩⟩, ⟨⟨true,47683698⟩,⟨true,47545477⟩⟩,
        ⟨⟨false,5042244⟩,⟨false,5059625⟩⟩, ⟨⟨true,543031⟩,⟨true,540757⟩⟩,
        ⟨⟨false,58472⟩,⟨false,58901⟩⟩, ⟨⟨true,6517⟩,⟨true,6296⟩⟩,
        ⟨⟨false,611⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4661703082569⟩,⟨false,4663031979262⟩⟩,
        ⟨⟨true,447011985508⟩,⟨true,446642474007⟩⟩,
        ⟨⟨false,44007308756⟩,⟨false,44066922837⟩⟩, ⟨⟨true,4448593954⟩,⟨true,4440279300⟩⟩,
        ⟨⟨false,457006046⟩,⟨false,458096642⟩⟩, ⟨⟨true,47955738⟩,⟨true,47816936⟩⟩,
        ⟨⟨false,5071638⟩,⟨false,5089097⟩⟩, ⟨⟨true,546252⟩,⟨true,543963⟩⟩,
        ⟨⟨false,58826⟩,⟨false,59258⟩⟩, ⟨⟨true,6557⟩,⟨true,6330⟩⟩,
        ⟨⟨false,615⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5142180915990⟩,⟨false,5143594243832⟩⟩, [
        ⟨⟨false,5119519610040⟩,⟨false,5120947230122⟩⟩,
        ⟨⟨true,470503070660⟩,⟨true,470104278306⟩⟩,
        ⟨⟨false,45162110923⟩,⟨false,45224562455⟩⟩, ⟨⟨true,4499871686⟩,⟨true,4491344139⟩⟩,
        ⟨⟨false,458558759⟩,⟨false,459662734⟩⟩, ⟨⟨true,47908720⟩,⟨true,47769265⟩⟩,
        ⟨⟨false,5054560⟩,⟨false,5072054⟩⟩, ⟨⟨true,543742⟩,⟨true,541417⟩⟩,
        ⟨⟨false,58486⟩,⟨false,58963⟩⟩, ⟨⟨true,6549⟩,⟨true,6280⟩⟩,
        ⟨⟨false,595⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5142180915990⟩,⟨false,5143594243832⟩⟩,
        ⟨⟨true,472756808194⟩,⟨true,472358129380⟩⟩,
        ⟨⟨false,45392242194⟩,⟨false,45454809930⟩⟩, ⟨⟨true,4523871680⟩,⟨true,4515319020⟩⟩,
        ⟨⟨false,461095741⟩,⟨false,462203757⟩⟩, ⟨⟨true,48181101⟩,⟨true,48041066⟩⟩,
        ⟨⟨false,5083971⟩,⟨false,5101546⟩⟩, ⟨⟨true,546963⟩,⟨true,544625⟩⟩,
        ⟨⟨false,58840⟩,⟨false,59320⟩⟩, ⟨⟨true,6589⟩,⟨true,6314⟩⟩,
        ⟨⟨false,599⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5482222339325⟩,⟨false,5483682582495⟩⟩, [
        ⟨⟨false,5459302348983⟩,⟨false,5460777411731⟩⟩,
        ⟨⟨true,483683160958⟩,⟨true,483265099867⟩⟩,
        ⟨⟨false,45678010018⟩,⟨false,45741935220⟩⟩, ⟨⟨true,4520414736⟩,⟨true,4511798863⟩⟩,
        ⟨⟨false,459378471⟩,⟨false,460487276⟩⟩, ⟨⟨true,47942162⟩,⟨true,47802428⟩⟩,
        ⟨⟨false,5055893⟩,⟨false,5073445⟩⟩, ⟨⟨true,543821⟩,⟨true,541448⟩⟩,
        ⟨⟨false,58470⟩,⟨false,58995⟩⟩, ⟨⟨true,6581⟩,⟨true,6264⟩⟩,
        ⟨⟨false,579⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5482222339325⟩,⟨false,5483682582495⟩⟩,
        ⟨⟨true,485947149292⟩,⟨true,485529207323⟩⟩,
        ⟨⟨false,45908552308⟩,⟨false,45972594137⟩⟩, ⟨⟨true,4544431410⟩,⟨true,4535790381⟩⟩,
        ⟨⟨false,461916132⟩,⟨false,463028977⟩⟩, ⟨⟨true,48214572⟩,⟨true,48074257⟩⟩,
        ⟨⟨false,5085305⟩,⟨false,5102939⟩⟩, ⟨⟨true,547042⟩,⟨true,544656⟩⟩,
        ⟨⟨false,58824⟩,⟨false,59352⟩⟩, ⟨⟨true,6621⟩,⟨true,6298⟩⟩,
        ⟨⟨false,583⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5720887991542⟩,⟨false,5722372163863⟩⟩, [
        ⟨⟨false,5697897521031⟩,⟨false,5699396742260⟩⟩,
        ⟨⟨true,489393222583⟩,⟨true,488962343778⟩⟩,
        ⟨⟨false,45818400246⟩,⟨false,45882960629⟩⟩, ⟨⟨true,4523997004⟩,⟨true,4515356475⟩⟩,
        ⟨⟨false,459470816⟩,⟨false,460580531⟩⟩, ⟨⟨true,47944659⟩,⟨true,47804856⟩⟩,
        ⟨⟨false,5055935⟩,⟨false,5073536⟩⟩, ⟨⟨true,543853⟩,⟨true,541432⟩⟩,
        ⟨⟨false,58454⟩,⟨false,59027⟩⟩, ⟨⟨true,6613⟩,⟨true,6248⟩⟩,
        ⟨⟨false,563⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5720887991542⟩,⟨false,5722372163863⟩⟩,
        ⟨⟨true,491658995562⟩,⟨true,491228237131⟩⟩,
        ⟨⟨false,46048988896⟩,⟨false,46113665997⟩⟩, ⟨⟨true,4548014912⟩,⟨true,4539349220⟩⟩,
        ⟨⟨false,462008509⟩,⟨false,463122264⟩⟩, ⟨⟨true,48217070⟩,⟨true,48076685⟩⟩,
        ⟨⟨false,5085347⟩,⟨false,5103030⟩⟩, ⟨⟨true,547074⟩,⟨true,544640⟩⟩,
        ⟨⟨false,58808⟩,⟨false,59384⟩⟩, ⟨⟨true,6653⟩,⟨true,6282⟩⟩,
        ⟨⟨false,567⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5887017830680⟩,⟨false,5888512402990⟩⟩, [
        ⟨⟨false,5864019097984⟩,⟨false,5865528773042⟩⟩,
        ⟨⟨true,490889665131⟩,⟨true,490450170264⟩⟩,
        ⟨⟨false,45834780515⟩,⟨false,45899520161⟩⟩, ⟨⟨true,4524199986⟩,⟨true,4515556164⟩⟩,
        ⟨⟨false,459473380⟩,⟨false,460583186⟩⟩, ⟨⟨true,47944722⟩,⟨true,47804870⟩⟩,
        ⟨⟨false,5055919⟩,⟨false,5073568⟩⟩, ⟨⟨true,543885⟩,⟨true,541416⟩⟩,
        ⟨⟨false,58438⟩,⟨false,59059⟩⟩, ⟨⟨true,6645⟩,⟨true,6232⟩⟩,
        ⟨⟨false,547⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5887017830680⟩,⟨false,5888512402990⟩⟩,
        ⟨⟨true,493155538785⟩,⟨true,492716164283⟩⟩,
        ⟨⟨false,46065370462⟩,⟨false,46130226838⟩⟩, ⟨⟨true,4548217912⟩,⟨true,4539548927⟩⟩,
        ⟨⟨false,462011073⟩,⟨false,463124921⟩⟩, ⟨⟨true,48217133⟩,⟨true,48076699⟩⟩,
        ⟨⟨false,5085331⟩,⟨false,5103062⟩⟩, ⟨⟨true,547106⟩,⟨true,544624⟩⟩,
        ⟨⟨false,58792⟩,⟨false,59416⟩⟩, ⟨⟨true,6685⟩,⟨true,6266⟩⟩,
        ⟨⟨false,551⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6001700265626⟩,⟨false,6003201975259⟩⟩, [
        ⟨⟨false,5978698382046⟩,⟨false,5980215222062⟩⟩,
        ⟨⟨true,490203718497⟩,⟨true,489758345682⟩⟩,
        ⟨⟨false,45841014687⟩,⟨false,45905833935⟩⟩, ⟨⟨true,4524136027⟩,⟨true,4515490990⟩⟩,
        ⟨⟨false,459474067⟩,⟨false,460583931⟩⟩, ⟨⟨true,47944735⟩,⟨true,47804835⟩⟩,
        ⟨⟨false,5055903⟩,⟨false,5073600⟩⟩, ⟨⟨true,543902⟩,⟨true,541385⟩⟩,
        ⟨⟨false,58422⟩,⟨false,59091⟩⟩, ⟨⟨true,6662⟩,⟨true,6201⟩⟩,
        ⟨⟨false,531⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6001700265626⟩,⟨false,6003201975259⟩⟩,
        ⟨⟨true,492469559727⟩,⟨true,492024307560⟩⟩,
        ⟨⟨false,46071604988⟩,⟨false,46136540970⟩⟩, ⟨⟨true,4548153949⟩,⟨true,4539483749⟩⟩,
        ⟨⟨false,462011760⟩,⟨false,463125666⟩⟩, ⟨⟨true,48217146⟩,⟨true,48076664⟩⟩,
        ⟨⟨false,5085315⟩,⟨false,5103094⟩⟩, ⟨⟨true,547123⟩,⟨true,544593⟩⟩,
        ⟨⟨false,58776⟩,⟨false,59448⟩⟩, ⟨⟨true,6702⟩,⟨true,6235⟩⟩,
        ⟨⟨false,535⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6080212367974⟩,⟨false,6081722259631⟩⟩, [
        ⟨⟨false,6057192295043⟩,⟨false,6058717394828⟩⟩,
        ⟨⟨true,488552445378⟩,⟨true,488102997175⟩⟩,
        ⟨⟨false,45877229412⟩,⟨false,45942211377⟩⟩, ⟨⟨true,4523311447⟩,⟨true,4514660711⟩⟩,
        ⟨⟨false,459493456⟩,⟨false,460603529⟩⟩, ⟨⟨true,47944290⟩,⟨true,47804337⟩⟩,
        ⟨⟨false,5055893⟩,⟨false,5073638⟩⟩, ⟨⟨true,543918⟩,⟨true,541353⟩⟩,
        ⟨⟨false,58406⟩,⟨false,59123⟩⟩, ⟨⟨true,6678⟩,⟨true,6169⟩⟩,
        ⟨⟨false,515⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6080212367974⟩,⟨false,6081722259631⟩⟩,
        ⟨⟨true,490817872315⟩,⟨true,490368545799⟩⟩,
        ⟨⟨false,46107829459⟩,⟨false,46172928162⟩⟩, ⟨⟨true,4547329132⟩,⟨true,4538653232⟩⟩,
        ⟨⟨false,462031157⟩,⟨false,463145271⟩⟩, ⟨⟨true,48216701⟩,⟨true,48076165⟩⟩,
        ⟨⟨false,5085305⟩,⟨false,5103132⟩⟩, ⟨⟨true,547139⟩,⟨true,544561⟩⟩,
        ⟨⟨false,58760⟩,⟨false,59480⟩⟩, ⟨⟨true,6718⟩,⟨true,6203⟩⟩,
        ⟨⟨false,519⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6133518341022⟩,⟨false,6135036042110⟩⟩, [
        ⟨⟨false,6110462833508⟩,⟨false,6111995833424⟩⟩,
        ⟨⟨true,486626284713⟩,⟨true,486173973105⟩⟩,
        ⟨⟨false,45947885094⟩,⟨false,46013062957⟩⟩, ⟨⟨true,4520683149⟩,⟨true,4512021719⟩⟩,
        ⟨⟨false,459592514⟩,⟨false,460703179⟩⟩, ⟨⟨true,47940530⟩,⟨true,47800505⟩⟩,
        ⟨⟨false,5056014⟩,⟨false,5073809⟩⟩, ⟨⟨true,543934⟩,⟨true,541321⟩⟩,
        ⟨⟨false,58390⟩,⟨false,59155⟩⟩, ⟨⟨true,6694⟩,⟨true,6137⟩⟩,
        ⟨⟨false,499⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6133518341022⟩,⟨false,6135036042110⟩⟩,
        ⟨⟨true,488890393523⟩,⟨true,488438205265⟩⟩,
        ⟨⟨false,46178534843⟩,⟨false,46243829432⟩⟩, ⟨⟨true,4544698936⟩,⟨true,4536012338⟩⟩,
        ⟨⟨false,462130288⟩,⟨false,463244994⟩⟩, ⟨⟨true,48212937⟩,⟨true,48072329⟩⟩,
        ⟨⟨false,5085426⟩,⟨false,5103303⟩⟩, ⟨⟨true,547155⟩,⟨true,544529⟩⟩,
        ⟨⟨false,58744⟩,⟨false,59512⟩⟩, ⟨⟨true,6734⟩,⟨true,6171⟩⟩,
        ⟨⟨false,503⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6169411750238⟩,⟨false,6170936238818⟩⟩, [
        ⟨⟨false,6146308529578⟩,⟨false,6147848400974⟩⟩,
        ⟨⟨true,484785817855⟩,⟨true,484331471283⟩⟩,
        ⟨⟨false,46043064652⟩,⟨false,46108437707⟩⟩, ⟨⟨true,4515725535⟩,⟨true,4507049525⟩⟩,
        ⟨⟨false,459852536⟩,⟨false,460964240⟩⟩, ⟨⟨true,47926817⟩,⟨true,47786683⟩⟩,
        ⟨⟨false,5056721⟩,⟨false,5074567⟩⟩, ⟨⟨true,543919⟩,⟨true,541258⟩⟩,
        ⟨⟨false,58374⟩,⟨false,59187⟩⟩, ⟨⟨true,6710⟩,⟨true,6105⟩⟩,
        ⟨⟨false,483⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6169411750238⟩,⟨false,6170936238818⟩⟩,
        ⟨⟨true,487047441532⟩,⟨true,486593220233⟩⟩,
        ⟨⟨false,46273844756⟩,⟨false,46339334552⟩⟩, ⟨⟨true,4539734434⟩,⟨true,4531033254⟩⟩,
        ⟨⟨false,462390677⟩,⟨false,463506421⟩⟩, ⟨⟨true,48199207⟩,⟨true,48058487⟩⟩,
        ⟨⟨false,5086134⟩,⟨false,5104061⟩⟩, ⟨⟨true,547140⟩,⟨true,544466⟩⟩,
        ⟨⟨false,58728⟩,⟨false,59544⟩⟩, ⟨⟨true,6750⟩,⟨true,6139⟩⟩,
        ⟨⟨false,487⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6193380926592⟩,⟨false,6194910976296⟩⟩, [
        ⟨⟨false,6170224307404⟩,⟨false,6171769808815⟩⟩,
        ⟨⟨true,483193159797⟩,⟨true,482737354564⟩⟩,
        ⟨⟨false,46149583414⟩,⟨false,46215133406⟩⟩, ⟨⟨true,4508570531⟩,⟨true,4499877542⟩⟩,
        ⟨⟨false,460335195⟩,⟨false,461448411⟩⟩, ⟨⟨true,47894142⟩,⟨true,47753837⟩⟩,
        ⟨⟨false,5058922⟩,⟨false,5076825⟩⟩, ⟨⟨true,543792⟩,⟨true,541082⟩⟩,
        ⟨⟨false,58360⟩,⟨false,59221⟩⟩, ⟨⟨true,6726⟩,⟨true,6073⟩⟩,
        ⟨⟨false,467⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6193380926592⟩,⟨false,6194910976296⟩⟩,
        ⟨⟨true,485451196722⟩,⟨true,484995518584⟩⟩,
        ⟨⟨false,46380605487⟩,⟨false,46446272252⟩⟩, ⟨⟨true,4532563038⟩,⟨true,4523844866⟩⟩,
        ⟨⟨false,462874452⟩,⟨false,463991711⟩⟩, ⟨⟨true,48166456⟩,⟨true,48025563⟩⟩,
        ⟨⟨false,5088339⟩,⟨false,5106325⟩⟩, ⟨⟨true,547012⟩,⟨true,544289⟩⟩,
        ⟨⟨false,58714⟩,⟨false,59578⟩⟩, ⟨⟨true,6766⟩,⟨true,6107⟩⟩,
        ⟨⟨false,471⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6209255098374⟩,⟨false,6210789517175⟩⟩, [
        ⟨⟨false,6186045102811⟩,⟨false,6187595025248⟩⟩,
        ⟨⟨true,481897311014⟩,⟨true,481440445654⟩⟩,
        ⟨⟨false,46256026805⟩,⟨false,46321728577⟩⟩, ⟨⟨true,4499801764⟩,⟨true,4491091063⟩⟩,
        ⟨⟨false,461059635⟩,⟨false,462174753⟩⟩, ⟨⟨true,47834143⟩,⟨true,47693600⟩⟩,
        ⟨⟨false,5063885⟩,⟨false,5081855⟩⟩, ⟨⟨true,543400⟩,⟨true,540641⟩⟩,
        ⟨⟨false,58371⟩,⟨false,59280⟩⟩, ⟨⟨true,6742⟩,⟨true,6041⟩⟩,
        ⟨⟨false,451⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6209255098374⟩,⟨false,6210789517175⟩⟩,
        ⟨⟨true,484150950771⟩,⟨true,483694214179⟩⟩,
        ⟨⟨false,46487412159⟩,⟨false,46553230785⟩⟩, ⟨⟨true,4523764170⟩,⟨true,4515028265⟩⟩,
        ⟨⟨false,463601394⟩,⟨false,464720556⟩⟩, ⟨⟨true,48106247⟩,⟨true,47965118⟩⟩,
        ⟨⟨false,5093320⟩,⟨false,5111372⟩⟩, ⟨⟨true,546619⟩,⟨true,543847⟩⟩,
        ⟨⟨false,58725⟩,⟨false,59638⟩⟩, ⟨⟨true,6782⟩,⟨true,6075⟩⟩,
        ⟨⟨false,455⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6219681359666⟩,⟨false,6221219102000⟩⟩, [
        ⟨⟨false,6196421992428⟩,⟨false,6197975274926⟩⟩,
        ⟨⟨true,480887811416⟩,⟨true,480430161376⟩⟩,
        ⟨⟨false,46354434982⟩,⟨false,46420262295⟩⟩, ⟨⟨true,4490188955⟩,⟨true,4481461098⟩⟩,
        ⟨⟨false,462000579⟩,⟨false,463117853⟩⟩, ⟨⟨true,47741871⟩,⟨true,47601028⟩⟩,
        ⟨⟨false,5072933⟩,⟨false,5090979⟩⟩, ⟨⟨true,542530⟩,⟨true,539722⟩⟩,
        ⟨⟨false,58435⟩,⟨false,59393⟩⟩, ⟨⟨true,6758⟩,⟨true,6009⟩⟩,
        ⟨⟨false,435⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6219681359666⟩,⟨false,6221219102000⟩⟩,
        ⟨⟨true,483136628291⟩,⟨true,482679108256⟩⟩,
        ⟨⟨false,46586292420⟩,⟨false,46652236721⟩⟩, ⟨⟨true,4514105055⟩,⟨true,4505351957⟩⟩,
        ⟨⟨false,464546891⟩,⟨false,465668214⟩⟩, ⟨⟨true,48013525⟩,⟨true,47872097⟩⟩,
        ⟨⟨false,5102412⟩,⟨false,5120542⟩⟩, ⟨⟨true,545744⟩,⟨true,542923⟩⟩,
        ⟨⟨false,58790⟩,⟨false,59751⟩⟩, ⟨⟨true,6798⟩,⟨true,6043⟩⟩,
        ⟨⟨false,439⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6226472859527⟩,⟨false,6228013064527⟩⟩, [
        ⟨⟨false,6203170378872⟩,⟨false,6204726148041⟩⟩,
        ⟨⟨true,480127128518⟩,⟨true,479668900145⟩⟩,
        ⟨⟨false,46440311533⟩,⟨false,46506239888⟩⟩, ⟨⟨true,4480479106⟩,⟨true,4471735489⟩⟩,
        ⟨⟨false,463100138⟩,⟨false,464219712⟩⟩, ⟨⟨true,47617180⟩,⟨true,47475985⟩⟩,
        ⟨⟨false,5087076⟩,⟨false,5105210⟩⟩, ⟨⟨true,540940⟩,⟨true,538081⟩⟩,
        ⟨⟨false,58596⟩,⟨false,59602⟩⟩, ⟨⟨true,6761⟩,⟨true,5964⟩⟩,
        ⟨⟨false,419⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6226472859527⟩,⟨false,6228013064527⟩⟩,
        ⟨⟨true,482371070543⟩,⟨true,481912972866⟩⟩,
        ⟨⟨false,46672721013⟩,⟨false,46738766537⟩⟩, ⟨⟨true,4504332592⟩,⟨true,4495563689⟩⟩,
        ⟨⟨false,465653564⟩,⟨false,466777194⟩⟩, ⟨⟨true,47888026⟩,⟨true,47746242⟩⟩,
        ⟨⟨false,5116645⟩,⟨false,5134865⟩⟩, ⟨⟨true,544146⟩,⟨true,541272⟩⟩,
        ⟨⟨false,58952⟩,⟨false,59961⟩⟩, ⟨⟨true,6801⟩,⟨true,5998⟩⟩,
        ⟨⟨false,423⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5716713609190⟩,⟨false,5723621573686⟩⟩, [
        ⟨⟨false,5680059760768⟩,⟨false,5686975109946⟩⟩,
        ⟨⟨true,644618615786⟩,⟨true,643325129286⟩⟩,
        ⟨⟨false,72961123424⟩,⟨false,73166458795⟩⟩, ⟨⟨true,8315781791⟩,⟨true,8285715690⟩⟩,
        ⟨⟨false,942191863⟩,⟨false,946388220⟩⟩, ⟨⟨true,107845828⟩,⟨true,107278308⟩⟩,
        ⟨⟨false,12230354⟩,⟨false,12305448⟩⟩, ⟨⟨true,1405872⟩,⟨true,1396073⟩⟩,
        ⟨⟨false,159543⟩,⟨false,160833⟩⟩, ⟨⟨true,18439⟩,⟨true,18240⟩⟩,
        ⟨⟨false,2068⟩,⟨false,2137⟩⟩, ⟨⟨true,271⟩,⟨true,212⟩⟩], [
        ⟨⟨false,5716713609190⟩,⟨false,5723621573686⟩⟩,
        ⟨⟨true,648783730722⟩,⟨true,647487700164⟩⟩,
        ⟨⟨false,73434464871⟩,⟨false,73640479158⟩⟩, ⟨⟨true,8369799314⟩,⟨true,8339610972⟩⟩,
        ⟨⟨false,948336297⟩,⟨false,952551783⟩⟩, ⟨⟨true,108550002⟩,⟨true,107979701⟩⟩,
        ⟨⟨false,12310517⟩,⟨false,12385998⟩⟩, ⟨⟨true,1415100⟩,⟨true,1405243⟩⟩,
        ⟨⟨false,160592⟩,⟨false,161892⟩⟩, ⟨⟨true,18561⟩,⟨true,18359⟩⟩,
        ⟨⟨false,2081⟩,⟨false,2154⟩⟩, ⟨⟨true,273⟩,⟨true,214⟩⟩, ⟨⟨false,0⟩,⟨false,56⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9303705449018⟩,⟨false,9314415251757⟩⟩, [
        ⟨⟨false,9249559687146⟩,⟨false,9260285024187⟩⟩,
        ⟨⟨true,997637555059⟩,⟨true,995662564253⟩⟩,
        ⟨⟨false,107801835750⟩,⟨false,108105239658⟩⟩,
        ⟨⟨true,11779880865⟩,⟨true,11737013407⟩⟩, ⟨⟨false,1284670788⟩,⟨false,1290448567⟩⟩,
        ⟨⟨true,142077526⟩,⟨true,141321373⟩⟩, ⟨⟨false,15619979⟩,⟨false,15717062⟩⟩,
        ⟨⟨true,1746459⟩,⟨true,1734116⟩⟩, ⟨⟨false,193296⟩,⟨false,194903⟩⟩,
        ⟨⟨true,21873⟩,⟨true,21597⟩⟩, ⟨⟨false,2381⟩,⟨false,2505⟩⟩, ⟨⟨true,332⟩,⟨true,220⟩⟩], [
        ⟨⟨false,9303705449018⟩,⟨false,9314415251757⟩⟩,
        ⟨⟨true,1003536160785⟩,⟨true,1001557886088⟩⟩,
        ⟨⟨false,108447122797⟩,⟨false,108751434888⟩⟩,
        ⟨⟨true,11851028773⟩,⟨true,11808000557⟩⟩, ⟨⟨false,1292517057⟩,⟨false,1298319392⟩⟩,
        ⟨⟨true,142952131⟩,⟨true,142192500⟩⟩, ⟨⟨false,15717096⟩,⟨false,15814652⟩⟩,
        ⟨⟨true,1757397⟩,⟨true,1744987⟩⟩, ⟨⟨false,194514⟩,⟨false,196135⟩⟩,
        ⟨⟨true,22013⟩,⟨true,21732⟩⟩, ⟨⟨false,2396⟩,⟨false,2524⟩⟩, ⟨⟨true,334⟩,⟨true,222⟩⟩,
        ⟨⟨true,16⟩,⟨false,88⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11534059660366⟩,⟨false,11546802403632⟩⟩, [
        ⟨⟨false,11472012240028⟩,⟨false,11484776630121⟩⟩,
        ⟨⟨true,1184827616729⟩,⟨true,1182500236984⟩⟩,
        ⟨⟨false,123548163715⟩,⟨false,123896806517⟩⟩,
        ⟨⟨true,13115371588⟩,⟨true,13067344489⟩⟩, ⟨⟨false,1397334926⟩,⟨false,1403665097⟩⟩,
        ⟨⟨true,151698305⟩,⟨true,150885252⟩⟩, ⟨⟨false,16433697⟩,⟨false,16536514⟩⟩,
        ⟨⟨true,1816427⟩,⟨true,1803490⟩⟩, ⟨⟨false,199206⟩,⟨false,200908⟩⟩,
        ⟨⟨true,22410⟩,⟨true,22081⟩⟩, ⟨⟨false,2400⟩,⟨false,2573⟩⟩, ⟨⟨true,364⟩,⟨true,204⟩⟩], [
        ⟨⟨false,11534059660366⟩,⟨false,11546802403632⟩⟩,
        ⟨⟨true,1191393954527⟩,⟨true,1189063136506⟩⟩,
        ⟨⟨false,124249987542⟩,⟨false,124599609426⟩⟩,
        ⟨⟨true,13191329872⟩,⟨true,13143131000⟩⟩, ⟨⟨false,1405589551⟩,⟨false,1411945643⟩⟩,
        ⟨⟨true,152607887⟩,⟨true,151791202⟩⟩, ⟨⟨false,16533787⟩,⟨false,16637099⟩⟩,
        ⟨⟨true,1827622⟩,⟨true,1814614⟩⟩, ⟨⟨false,200442⟩,⟨false,202166⟩⟩,
        ⟨⟨true,22553⟩,⟨true,22218⟩⟩, ⟨⟨false,2415⟩,⟨false,2592⟩⟩, ⟨⟨true,366⟩,⟨true,206⟩⟩,
        ⟨⟨true,32⟩,⟨false,120⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12908344609429⟩,⟨false,12922136145831⟩⟩, [
        ⟨⟨false,12842977967700⟩,⟨false,12856794991414⟩⟩,
        ⟨⟨true,1280072150634⟩,⟨true,1277565387442⟩⟩,
        ⟨⟨false,130164612247⟩,⟨false,130533316165⟩⟩,
        ⟨⟨true,13579485216⟩,⟨true,13529515450⟩⟩, ⟨⟨false,1429732602⟩,⟨false,1436237792⟩⟩,
        ⟨⟨true,153992261⟩,⟨true,153164075⟩⟩, ⟨⟨false,16594504⟩,⟨false,16698623⟩⟩,
        ⟨⟨true,1827935⟩,⟨true,1814858⟩⟩, ⟨⟨false,199990⟩,⟨false,201748⟩⟩,
        ⟨⟨true,22492⟩,⟨true,22114⟩⟩, ⟨⟨false,2384⟩,⟨false,2605⟩⟩, ⟨⟨true,396⟩,⟨true,188⟩⟩], [
        ⟨⟨false,12908344609429⟩,⟨false,12922136145831⟩⟩,
        ⟨⟨true,1286870347017⟩,⟨true,1284360141904⟩⟩,
        ⟨⟨false,130882688953⟩,⟨false,131252391684⟩⟩,
        ⟨⟨true,13656589511⟩,⟨true,13606445188⟩⟩, ⟨⟨false,1438067910⟩,⟨false,1444599313⟩⟩,
        ⟨⟨true,154907586⟩,⟨true,154075737⟩⟩, ⟨⟨false,16695000⟩,⟨false,16799614⟩⟩,
        ⟨⟨true,1839159⟩,⟨true,1826010⟩⟩, ⟨⟨false,201228⟩,⟨false,203008⟩⟩,
        ⟨⟨true,22635⟩,⟨true,22251⟩⟩, ⟨⟨false,2399⟩,⟨false,2624⟩⟩, ⟨⟨true,398⟩,⟨true,190⟩⟩,
        ⟨⟨true,48⟩,⟨false,152⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13747493908842⟩,⟨false,13761801437614⟩⟩, [
        ⟨⟨false,13680869904747⟩,⟨false,13695205013763⟩⟩,
        ⟨⟨true,1325851380890⟩,⟨true,1323254554582⟩⟩,
        ⟨⟨false,132671104665⟩,⟨false,133048238873⟩⟩,
        ⟨⟨true,13718461922⟩,⟨true,13667828874⟩⟩, ⟨⟨false,1437408149⟩,⟨false,1443961482⟩⟩,
        ⟨⟨true,154423859⟩,⟨true,153592306⟩⟩, ⟨⟨false,16618505⟩,⟨false,16722879⟩⟩,
        ⟨⟨true,1829327⟩,⟨true,1816187⟩⟩, ⟨⟨false,200042⟩,⟨false,201850⟩⟩,
        ⟨⟨true,22524⟩,⟨true,22098⟩⟩, ⟨⟨false,2368⟩,⟨false,2637⟩⟩, ⟨⟨true,428⟩,⟨true,172⟩⟩], [
        ⟨⟨false,13747493908842⟩,⟨false,13761801437614⟩⟩,
        ⟨⟨true,1332718945609⟩,⟨true,1330118693000⟩⟩,
        ⟨⟨false,133393031770⟩,⟨false,133771169613⟩⟩,
        ⟨⟨true,13795781640⟩,⟨true,13744973444⟩⟩, ⟨⟨false,1445755506⟩,⟨false,1452335103⟩⟩,
        ⟨⟨true,155339867⟩,⟨true,154504645⟩⟩, ⟨⟨false,16719041⟩,⟨false,16823909⟩⟩,
        ⟨⟨true,1840553⟩,⟨true,1827340⟩⟩, ⟨⟨false,201280⟩,⟨false,203110⟩⟩,
        ⟨⟨true,22667⟩,⟨true,22235⟩⟩, ⟨⟨false,2383⟩,⟨false,2656⟩⟩, ⟨⟨true,430⟩,⟨true,174⟩⟩,
        ⟨⟨true,64⟩,⟨false,184⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14255257056646⟩,⟨false,14269801568256⟩⟩, [
        ⟨⟨false,14188228544476⟩,⟨false,14202801617453⟩⟩,
        ⟨⟨true,1346002635430⟩,⟨true,1343360913409⟩⟩,
        ⟨⟨false,133477167289⟩,⟨false,133857575588⟩⟩,
        ⟨⟨true,13751327009⟩,⟨true,13700499332⟩⟩, ⟨⟨false,1438745924⟩,⟨false,1445309883⟩⟩,
        ⟨⟨true,154479728⟩,⟨true,153647590⟩⟩, ⟨⟨false,16620790⟩,⟨false,16725234⟩⟩,
        ⟨⟨true,1829449⟩,⟨true,1816261⟩⟩, ⟨⟨false,200026⟩,⟨false,201882⟩⟩,
        ⟨⟨true,22556⟩,⟨true,22082⟩⟩, ⟨⟨false,2352⟩,⟨false,2669⟩⟩, ⟨⟨true,460⟩,⟨true,156⟩⟩], [
        ⟨⟨false,14255257056646⟩,⟨false,14269801568256⟩⟩,
        ⟨⟨true,1352886586822⟩,⟨true,1350241446717⟩⟩,
        ⟨⟨false,134199765729⟩,⟨false,134581178656⟩⟩,
        ⟨⟨true,13828674578⟩,⟨true,13777671653⟩⟩, ⟨⟨false,1447094437⟩,⟨false,1453684667⟩⟩,
        ⟨⟨true,155395787⟩,⟨true,154559978⟩⟩, ⟨⟨false,16721326⟩,⟨false,16826267⟩⟩,
        ⟨⟨true,1840675⟩,⟨true,1827414⟩⟩, ⟨⟨false,201264⟩,⟨false,203142⟩⟩,
        ⟨⟨true,22699⟩,⟨true,22219⟩⟩, ⟨⟨false,2367⟩,⟨false,2688⟩⟩, ⟨⟨true,462⟩,⟨true,158⟩⟩,
        ⟨⟨true,80⟩,⟨false,216⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14559725728577⟩,⟨false,14574367248467⟩⟩, [
        ⟨⟨false,14492601502689⟩,⟨false,14507271951531⟩⟩,
        ⟨⟨true,1353526217882⟩,⟨true,1350862008940⟩⟩,
        ⟨⟨false,133667642698⟩,⟨false,134049153482⟩⟩,
        ⟨⟨true,13756336686⟩,⟨true,13705465802⟩⟩, ⟨⟨false,1438878399⟩,⟨false,1445443940⟩⟩,
        ⟨⟨true,154483404⟩,⟨true,153651175⟩⟩, ⟨⟨false,16620866⟩,⟨false,16725359⟩⟩,
        ⟨⟨true,1829481⟩,⟨true,1816245⟩⟩, ⟨⟨false,200010⟩,⟨false,201914⟩⟩,
        ⟨⟨true,22588⟩,⟨true,22066⟩⟩, ⟨⟨false,2336⟩,⟨false,2701⟩⟩, ⟨⟨true,492⟩,⟨true,140⟩⟩], [
        ⟨⟨false,14559725728577⟩,⟨false,14574367248467⟩⟩,
        ⟨⟨true,1360412662763⟩,⟨true,1357745037708⟩⟩,
        ⟨⟨false,134390307706⟩,⟨false,134772823273⟩⟩,
        ⟨⟨true,13833686074⟩,⟨true,13782639932⟩⟩, ⟨⟨false,1447226962⟩,⟨false,1453818772⟩⟩,
        ⟨⟨true,155399464⟩,⟨true,154563564⟩⟩, ⟨⟨false,16721402⟩,⟨false,16826392⟩⟩,
        ⟨⟨true,1840707⟩,⟨true,1827398⟩⟩, ⟨⟨false,201248⟩,⟨false,203174⟩⟩,
        ⟨⟨true,22731⟩,⟨true,22203⟩⟩, ⟨⟨false,2351⟩,⟨false,2720⟩⟩, ⟨⟨true,494⟩,⟨true,142⟩⟩,
        ⟨⟨true,96⟩,⟨false,248⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14740644462779⟩,⟨false,14755316845012⟩⟩, [
        ⟨⟨false,14673510158172⟩,⟨false,14688211545299⟩⟩,
        ⟨⟨true,1355269753891⟩,⟨true,1352594023142⟩⟩,
        ⟨⟨false,133687598756⟩,⟨false,134069358762⟩⟩,
        ⟨⟨true,13756594319⟩,⟨true,13705718718⟩⟩, ⟨⟨false,1438881767⟩,⟨false,1445447429⟩⟩,
        ⟨⟨true,154483479⟩,⟨true,153651201⟩⟩, ⟨⟨false,16620850⟩,⟨false,16725391⟩⟩,
        ⟨⟨true,1829513⟩,⟨true,1816229⟩⟩, ⟨⟨false,199994⟩,⟨false,201946⟩⟩,
        ⟨⟨true,22620⟩,⟨true,22050⟩⟩, ⟨⟨false,2320⟩,⟨false,2733⟩⟩, ⟨⟨true,524⟩,⟨true,124⟩⟩], [
        ⟨⟨false,14740644462779⟩,⟨false,14755316845012⟩⟩,
        ⟨⟨true,1362156326400⟩,⟨true,1359477179565⟩⟩,
        ⟨⟨false,134410265471⟩,⟨false,134793030274⟩⟩,
        ⟨⟨true,13833943729⟩,⟨true,13782892871⟩⟩, ⟨⟨false,1447230331⟩,⟨false,1453822261⟩⟩,
        ⟨⟨true,155399539⟩,⟨true,154563591⟩⟩, ⟨⟨false,16721386⟩,⟨false,16826424⟩⟩,
        ⟨⟨true,1840739⟩,⟨true,1827382⟩⟩, ⟨⟨false,201232⟩,⟨false,203206⟩⟩,
        ⟨⟨true,22763⟩,⟨true,22187⟩⟩, ⟨⟨false,2335⟩,⟨false,2752⟩⟩, ⟨⟨true,526⟩,⟨true,126⟩⟩,
        ⟨⟨true,112⟩,⟨false,280⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14847170034134⟩,⟨false,14861859587972⟩⟩, [
        ⟨⟨false,14780033063890⟩,⟨false,14794751652429⟩⟩,
        ⟨⟨true,1354681541144⟩,⟨true,1351999236320⟩⟩,
        ⟨⟨false,133692859510⟩,⟨false,134074700709⟩⟩,
        ⟨⟨true,13756541430⟩,⟨true,13705664636⟩⟩, ⟨⟨false,1438882321⟩,⟨false,1445448042⟩⟩,
        ⟨⟨true,154483492⟩,⟨true,153651166⟩⟩, ⟨⟨false,16620834⟩,⟨false,16725423⟩⟩,
        ⟨⟨true,1829530⟩,⟨true,1816198⟩⟩, ⟨⟨false,199978⟩,⟨false,201978⟩⟩,
        ⟨⟨true,22637⟩,⟨true,22019⟩⟩, ⟨⟨false,2304⟩,⟨false,2765⟩⟩, ⟨⟨true,541⟩,⟨true,93⟩⟩], [
        ⟨⟨false,14847170034134⟩,⟨false,14861859587972⟩⟩,
        ⟨⟨true,1361568086785⟩,⟨true,1358882366130⟩⟩,
        ⟨⟨false,134415526519⟩,⟨false,134798372512⟩⟩,
        ⟨⟨true,13833890837⟩,⟨true,13782838787⟩⟩, ⟨⟨false,1447230885⟩,⟨false,1453822874⟩⟩,
        ⟨⟨true,155399552⟩,⟨true,154563556⟩⟩, ⟨⟨false,16721370⟩,⟨false,16826456⟩⟩,
        ⟨⟨true,1840756⟩,⟨true,1827351⟩⟩, ⟨⟨false,201216⟩,⟨false,203238⟩⟩,
        ⟨⟨true,22780⟩,⟨true,22156⟩⟩, ⟨⟨false,2319⟩,⟨false,2784⟩⟩, ⟨⟨true,543⟩,⟨true,95⟩⟩,
        ⟨⟨true,128⟩,⟨false,312⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14909320901685⟩,⟨false,14924030342153⟩⟩, [
        ⟨⟨false,14842169860983⟩,⟨false,14856908412363⟩⟩,
        ⟨⟨true,1353391395798⟩,⟨true,1350704814565⟩⟩,
        ⟨⟨false,133720837314⟩,⟨false,134102844928⟩⟩,
        ⟨⟨true,13755910257⟩,⟨true,13705027902⟩⟩, ⟨⟨false,1438897048⟩,⟨false,1445462974⟩⟩,
        ⟨⟨true,154483162⟩,⟨true,153650781⟩⟩, ⟨⟨false,16620821⟩,⟨false,16725458⟩⟩,
        ⟨⟨true,1829546⟩,⟨true,1816166⟩⟩, ⟨⟨false,199962⟩,⟨false,202010⟩⟩,
        ⟨⟨true,22653⟩,⟨true,21987⟩⟩, ⟨⟨false,2288⟩,⟨false,2797⟩⟩, ⟨⟨true,557⟩,⟨true,61⟩⟩], [
        ⟨⟨false,14909320901685⟩,⟨false,14924030342153⟩⟩,
        ⟨⟨true,1360277623977⟩,⟨true,1357587627801⟩⟩,
        ⟨⟨false,134443511741⟩,⟨false,134826524143⟩⟩,
        ⟨⟨true,13833259485⟩,⟨true,13782201875⟩⟩, ⟨⟨false,1447245618⟩,⟨false,1453837811⟩⟩,
        ⟨⟨true,155399222⟩,⟨true,154563171⟩⟩, ⟨⟨false,16721357⟩,⟨false,16826491⟩⟩,
        ⟨⟨true,1840772⟩,⟨true,1827319⟩⟩, ⟨⟨false,201200⟩,⟨false,203270⟩⟩,
        ⟨⟨true,22796⟩,⟨true,22124⟩⟩, ⟨⟨false,2303⟩,⟨false,2816⟩⟩, ⟨⟨true,559⟩,⟨true,63⟩⟩,
        ⟨⟨true,144⟩,⟨false,344⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14945254360065⟩,⟨false,14959981170216⟩⟩, [
        ⟨⟨false,14878079495591⟩,⟨false,14892835493258⟩⟩,
        ⟨⟨true,1352095491762⟩,⟨true,1349406010551⟩⟩,
        ⟨⟨false,133768296027⟩,⟨false,134150494805⟩⟩,
        ⟨⟨true,13754146895⟩,⟨true,13703254465⟩⟩, ⟨⟨false,1438963464⟩,⟨false,1445529922⟩⟩,
        ⟨⟨true,154480651⟩,⟨true,153648197⟩⟩, ⟨⟨false,16620896⟩,⟨false,16725582⟩⟩,
        ⟨⟨true,1829562⟩,⟨true,1816134⟩⟩, ⟨⟨false,199946⟩,⟨false,202042⟩⟩,
        ⟨⟨true,22669⟩,⟨true,21955⟩⟩, ⟨⟨false,2272⟩,⟨false,2829⟩⟩, ⟨⟨true,573⟩,⟨true,29⟩⟩], [
        ⟨⟨false,14945254360065⟩,⟨false,14959981170216⟩⟩,
        ⟨⟨true,1358980834830⟩,⟨true,1356287939867⟩⟩,
        ⟨⟨false,134491003804⟩,⟨false,134874207377⟩⟩,
        ⟨⟨true,13831494850⟩,⟨true,13780427159⟩⟩, ⟨⟨false,1447312082⟩,⟨false,1453904809⟩⟩,
        ⟨⟨true,155396707⟩,⟨true,154560587⟩⟩, ⟨⟨false,16721432⟩,⟨false,16826615⟩⟩,
        ⟨⟨true,1840788⟩,⟨true,1827287⟩⟩, ⟨⟨false,201184⟩,⟨false,203302⟩⟩,
        ⟨⟨true,22812⟩,⟨true,22092⟩⟩, ⟨⟨false,2287⟩,⟨false,2848⟩⟩, ⟨⟨true,575⟩,⟨true,31⟩⟩,
        ⟨⟨true,160⟩,⟨false,376⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14965842131466⟩,⟨false,14980582353166⟩⟩, [
        ⟨⟨false,14898639713597⟩,⟨false,14913409181781⟩⟩,
        ⟨⟨true,1351036721874⟩,⟨true,1348345228855⟩⟩,
        ⟨⟨false,133823216144⟩,⟨false,134205594637⟩⟩,
        ⟨⟨true,13751277169⟩,⟨true,13700371567⟩⟩, ⟨⟨false,1439114482⟩,⟨false,1445681863⟩⟩,
        ⟨⟨true,154472668⟩,⟨true,153640111⟩⟩, ⟨⟨false,16621298⟩,⟨false,16726037⟩⟩,
        ⟨⟨true,1829563⟩,⟨true,1816087⟩⟩, ⟨⟨false,199930⟩,⟨false,202074⟩⟩,
        ⟨⟨true,22685⟩,⟨true,21923⟩⟩, ⟨⟨false,2256⟩,⟨false,2861⟩⟩, ⟨⟨true,589⟩,⟨false,3⟩⟩], [
        ⟨⟨false,14965842131466⟩,⟨false,14980582353166⟩⟩,
        ⟨⟨true,1357920625257⟩,⟨true,1355225719542⟩⟩,
        ⟨⟨false,134545999691⟩,⟨false,134929383023⟩⟩,
        ⟨⟨true,13828621109⟩,⟨true,13777540234⟩⟩, ⟨⟨false,1447463315⟩,⟨false,1454056965⟩⟩,
        ⟨⟨true,155388714⟩,⟨true,154552489⟩⟩, ⟨⟨false,16721834⟩,⟨false,16827071⟩⟩,
        ⟨⟨true,1840789⟩,⟨true,1827240⟩⟩, ⟨⟨false,201168⟩,⟨false,203334⟩⟩,
        ⟨⟨true,22828⟩,⟨true,22060⟩⟩, ⟨⟨false,2271⟩,⟨false,2880⟩⟩, ⟨⟨true,591⟩,⟨false,1⟩⟩,
        ⟨⟨true,176⟩,⟨false,408⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14977531152860⟩,⟨false,14992281007718⟩⟩, [
        ⟨⟨false,14910302367898⟩,⟨false,14925081507682⟩⟩,
        ⟨⟨true,1350255492240⟩,⟨true,1347562570932⟩⟩,
        ⟨⟨false,133875774603⟩,⟨false,134258306827⟩⟩,
        ⟨⟨true,13747725688⟩,⟨true,13696805786⟩⟩, ⟨⟨false,1439355502⟩,⟨false,1445924139⟩⟩,
        ⟨⟨true,154456263⟩,⟨true,153623559⟩⟩, ⟨⟨false,16622397⟩,⟨false,16727193⟩⟩,
        ⟨⟨true,1829511⟩,⟨true,1815984⟩⟩, ⟨⟨false,199914⟩,⟨false,202106⟩⟩,
        ⟨⟨true,22701⟩,⟨true,21891⟩⟩, ⟨⟨false,2240⟩,⟨false,2893⟩⟩, ⟨⟨true,605⟩,⟨false,35⟩⟩], [
        ⟨⟨false,14977531152860⟩,⟨false,14992281007718⟩⟩,
        ⟨⟨true,1357137613897⟩,⟨true,1354441280600⟩⟩,
        ⟨⟨false,134598679067⟩,⟨false,134982216224⟩⟩,
        ⟨⟨true,13825061385⟩,⟨true,13773966195⟩⟩, ⟨⟨false,1447704899⟩,⟨false,1454299808⟩⟩,
        ⟨⟨true,155372269⟩,⟨true,154535895⟩⟩, ⟨⟨false,16722938⟩,⟨false,16828231⟩⟩,
        ⟨⟨true,1840737⟩,⟨true,1827137⟩⟩, ⟨⟨false,201152⟩,⟨false,203366⟩⟩,
        ⟨⟨true,22844⟩,⟨true,22028⟩⟩, ⟨⟨false,2255⟩,⟨false,2912⟩⟩, ⟨⟨true,607⟩,⟨false,33⟩⟩,
        ⟨⟨true,192⟩,⟨false,440⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14984107813971⟩,⟨false,14998864255042⟩⟩, [
        ⟨⟨false,14916856548612⟩,⟨false,14931642296060⟩⟩,
        ⟨⟨true,1349714404050⟩,⟨true,1347020473558⟩⟩,
        ⟨⟨false,133920574255⟩,⟨false,134303230498⟩⟩,
        ⟨⟨true,13744005720⟩,⟨true,13693071958⟩⟩, ⟨⟨false,1439665285⟩,⟨false,1446235392⟩⟩,
        ⟨⟨true,154430412⟩,⟨true,153597516⟩⟩, ⟨⟨false,16624541⟩,⟨false,16729399⟩⟩,
        ⟨⟨true,1829352⟩,⟨true,1815776⟩⟩, ⟨⟨false,199905⟩,⟨false,202145⟩⟩,
        ⟨⟨true,22717⟩,⟨true,21859⟩⟩, ⟨⟨false,2224⟩,⟨false,2925⟩⟩, ⟨⟨true,621⟩,⟨false,67⟩⟩], [
        ⟨⟨false,14984107813971⟩,⟨false,14998864255042⟩⟩,
        ⟨⟨true,1356594658962⟩,⟨true,1353897316584⟩⟩,
        ⟨⟨false,134643634175⟩,⟨false,135027295500⟩⟩,
        ⟨⟨true,13821328432⟩,⟨true,13770219356⟩⟩, ⟨⟨false,1448015773⟩,⟨false,1454612153⟩⟩,
        ⟨⟨true,155346326⟩,⟨true,154509761⟩⟩, ⟨⟨false,16725090⟩,⟨false,16830445⟩⟩,
        ⟨⟨true,1840577⟩,⟨true,1826928⟩⟩, ⟨⟨false,201143⟩,⟨false,203405⟩⟩,
        ⟨⟨true,22860⟩,⟨true,21996⟩⟩, ⟨⟨false,2239⟩,⟨false,2944⟩⟩, ⟨⟨true,623⟩,⟨false,65⟩⟩,
        ⟨⟨true,208⟩,⟨false,472⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14987774648118⟩,⟨false,15002535428624⟩⟩, [
        ⟨⟨false,14920505676757⟩,⟨false,14935295773411⟩⟩,
        ⟨⟨true,1349356032618⟩,⟨true,1346661401803⟩⟩,
        ⟨⟨false,133955842059⟩,⟨false,134338594720⟩⟩,
        ⟨⟨true,13740527826⟩,⟨true,13689581608⟩⟩, ⟨⟨false,1440008960⟩,⟨false,1446580612⟩⟩,
        ⟨⟨true,154396400⟩,⟨true,153563282⟩⟩, ⟨⟨false,16627895⟩,⟨false,16732820⟩⟩,
        ⟨⟨true,1829040⟩,⟨true,1815413⟩⟩, ⟨⟨false,199914⟩,⟨false,202202⟩⟩,
        ⟨⟨true,22733⟩,⟨true,21827⟩⟩, ⟨⟨false,2208⟩,⟨false,2957⟩⟩, ⟨⟨true,637⟩,⟨false,99⟩⟩], [
        ⟨⟨false,14987774648118⟩,⟨false,15002535428624⟩⟩,
        ⟨⟨true,1356234541412⟩,⟨true,1353536498290⟩⟩,
        ⟨⟨false,134679074535⟩,⟨false,135062832462⟩⟩,
        ⟨⟨true,13817833452⟩,⟨true,13766711888⟩⟩, ⟨⟨false,1448361143⟩,⟨false,1454959075⟩⟩,
        ⟨⟨true,155312146⟩,⟨true,154475357⟩⟩, ⟨⟨false,16728460⟩,⟨false,16833884⟩⟩,
        ⟨⟨true,1840263⟩,⟨true,1826564⟩⟩, ⟨⟨false,201152⟩,⟨false,203462⟩⟩,
        ⟨⟨true,22876⟩,⟨true,21964⟩⟩, ⟨⟨false,2223⟩,⟨false,2976⟩⟩, ⟨⟨true,639⟩,⟨false,97⟩⟩,
        ⟨⟨true,224⟩,⟨false,504⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14989800630018⟩,⟨false,15004564186231⟩⟩, [
        ⟨⟨false,14922518510511⟩,⟨false,14937311385577⟩⟩,
        ⟨⟨true,1349126693512⟩,⟨true,1346431586836⟩⟩,
        ⟨⟨false,133982013285⟩,⟨false,134364838778⟩⟩,
        ⟨⟨true,13737536645⟩,⟨true,13686579867⟩⟩, ⟨⟨false,1440351351⟩,⟨false,1446924500⟩⟩,
        ⟨⟨true,154357163⟩,⟨true,153523803⟩⟩, ⟨⟨false,16632380⟩,⟨false,16737378⟩⟩,
        ⟨⟨true,1828546⟩,⟨true,1814867⟩⟩, ⟨⟨false,199950⟩,⟨false,202287⟩⟩,
        ⟨⟨true,22749⟩,⟨true,21795⟩⟩, ⟨⟨false,2192⟩,⟨false,2989⟩⟩, ⟨⟨true,653⟩,⟨false,131⟩⟩], [
        ⟨⟨false,14989800630018⟩,⟨false,15004564186231⟩⟩,
        ⟨⟨true,1356003699535⟩,⟨true,1353305179779⟩⟩,
        ⟨⟨false,134705417792⟩,⟨false,135089248762⟩⟩,
        ⟨⟨true,13814822550⟩,⟨true,13763690383⟩⟩, ⟨⟨false,1448705796⟩,⟨false,1455305238⟩⟩,
        ⟨⟨true,155272650⟩,⟨true,154435617⟩⟩, ⟨⟨false,16732976⟩,⟨false,16838473⟩⟩,
        ⟨⟨true,1839765⟩,⟨true,1826016⟩⟩, ⟨⟨false,201189⟩,⟨false,203547⟩⟩,
        ⟨⟨true,22892⟩,⟨true,21932⟩⟩, ⟨⟨false,2207⟩,⟨false,3008⟩⟩, ⟨⟨true,655⟩,⟨false,129⟩⟩,
        ⟨⟨true,240⟩,⟨false,536⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,863901993253⟩,⟨true,854084925148⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,863901993253⟩,⟨true,854084925148⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z12B0
