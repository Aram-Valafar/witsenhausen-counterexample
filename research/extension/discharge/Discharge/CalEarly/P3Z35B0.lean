import Discharge.CalEarly.P3Z35D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z35B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z35D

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

private def midA : Iv := ⟨⟨false,22477088992348⟩,⟨false,22479127199443⟩⟩
private def halfA : Iv := ⟨⟨false,4008657978756⟩,⟨false,4008721205554⟩⟩
private def midB : Iv := ⟨⟨false,30628901099760⟩,⟨false,30629951816707⟩⟩
private def halfB : Iv := ⟨⟨false,4142103411709⟩,⟨false,4143154128656⟩⟩
private def midDiff : Iv := ⟨⟨true,8151812107414⟩,⟨true,8150824617261⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135342749248⟩,⟨true,4135290359559⟩⟩,
    ⟨⟨false,131954160544⟩,⟨false,131955084509⟩⟩, ⟨⟨false,1170488549⟩,⟨false,1170579393⟩⟩,
    ⟨⟨true,13624748⟩,⟨true,13624621⟩⟩, ⟨⟨true,1038996⟩,⟨true,1038904⟩⟩,
    ⟨⟨false,10968⟩,⟨false,10972⟩⟩, ⟨⟨false,1342⟩,⟨false,1345⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135288762940⟩,⟨false,4135344381783⟩⟩,
    ⟨⟨false,131746196318⟩,⟨false,131782201334⟩⟩, ⟨⟨false,1454472830⟩,⟨false,1455142197⟩⟩,
    ⟨⟨true,12402323⟩,⟨true,12389771⟩⟩, ⟨⟨true,1304623⟩,⟨true,1303360⟩⟩,
    ⟨⟨false,5541⟩,⟨false,5563⟩⟩, ⟨⟨false,2002⟩,⟨false,2010⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1786628706021⟩,⟨false,1787214028120⟩⟩, [
        ⟨⟨false,1775429486329⟩,⟨false,1776020101122⟩⟩,
        ⟨⟨true,199035727534⟩,⟨true,198878121507⟩⟩,
        ⟨⟨false,22308379411⟩,⟨false,22336543613⟩⟩, ⟨⟨true,2510139068⟩,⟨true,2505771948⟩⟩,
        ⟨⟨false,281839406⟩,⟨false,282468934⟩⟩, ⟨⟨true,31829379⟩,⟨true,31742540⟩⟩,
        ⟨⟨false,3579748⟩,⟨false,3591401⟩⟩, ⟨⟨true,405773⟩,⟨true,404215⟩⟩,
        ⟨⟨false,45689⟩,⟨false,45916⟩⟩, ⟨⟨true,5222⟩,⟨true,5152⟩⟩,
        ⟨⟨false,562⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1786628706021⟩,⟨false,1787214028120⟩⟩,
        ⟨⟨true,200293691646⟩,⟨true,200136075485⟩⟩,
        ⟨⟨false,22449870283⟩,⟨false,22478105068⟩⟩, ⟨⟨true,2526090737⟩,⟨true,2521707685⟩⟩,
        ⟨⟨false,283636570⟩,⟨false,284268817⟩⟩, ⟨⟨true,32032731⟩,⟨true,31945480⟩⟩,
        ⟨⟨false,3602694⟩,⟨false,3614409⟩⟩, ⟨⟨true,408378⟩,⟨true,406812⟩⟩,
        ⟨⟨false,45984⟩,⟨false,46213⟩⟩, ⟨⟨true,5255⟩,⟨true,5185⟩⟩,
        ⟨⟨false,565⟩,⟨false,620⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3091420419595⟩,⟨false,3092383710368⟩⟩, [
        ⟨⟨false,3074016270120⟩,⟨false,3074988720294⟩⟩,
        ⟨⟨true,325754494881⟩,⟨true,325492833178⟩⟩,
        ⟨⟨false,34676198442⟩,⟨false,34721219549⟩⟩, ⟨⟨true,3722750314⟩,⟨true,3716062346⟩⟩,
        ⟨⟨false,400488299⟩,⟨false,401412793⟩⟩, ⟨⟨true,43517241⟩,⟨true,43394623⟩⟩,
        ⟨⟨false,4726034⟩,⟨false,4741916⟩⟩, ⟨⟨true,519236⟩,⟨true,517159⟩⟩,
        ⟨⟨false,56818⟩,⟨false,57143⟩⟩, ⟨⟨true,6355⟩,⟨true,6229⟩⟩,
        ⟨⟨false,646⟩,⟨false,750⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3091420419595⟩,⟨false,3092383710368⟩⟩,
        ⟨⟨true,327619624725⟩,⟨true,327357994004⟩⟩,
        ⟨⟨false,34877216338⟩,⟨false,34922337846⟩⟩, ⟨⟨true,3744554301⟩,⟨true,3737844074⟩⟩,
        ⟨⟨false,402860579⟩,⟨false,403788755⟩⟩, ⟨⟨true,43777397⟩,⟨true,43654240⟩⟩,
        ⟨⟨false,4754572⟩,⟨false,4770535⟩⟩, ⟨⟨true,522395⟩,⟨true,520312⟩⟩,
        ⟨⟨false,57169⟩,⟨false,57495⟩⟩, ⟨⟨true,6394⟩,⟨true,6267⟩⟩,
        ⟨⟨false,649⟩,⟨false,756⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4036443710767⟩,⟨false,4037644947964⟩⟩, [
        ⟨⟨false,4015784361389⟩,⟨false,4016997404912⟩⟩,
        ⟨⟨true,403911868359⟩,⟨true,403581821154⟩⟩,
        ⟨⟨false,41167708644⟩,⟨false,41222558808⟩⟩, ⟨⟨true,4264924172⟩,⟨true,4257061749⟩⟩,
        ⟨⟨false,445686875⟩,⟨false,446740041⟩⟩, ⟨⟨true,47316034⟩,⟨true,47179984⟩⟩,
        ⟨⟨false,5043796⟩,⟨false,5061065⟩⟩, ⟨⟨true,546126⟩,⟨true,543883⟩⟩,
        ⟨⟨false,59049⟩,⟨false,59436⟩⟩, ⟨⟨true,6571⟩,⟨true,6394⟩⟩,
        ⟨⟨false,637⟩,⟨false,791⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4036443710767⟩,⟨false,4037644947964⟩⟩,
        ⟨⟨true,406048245001⟩,⟨true,405718270694⟩⟩,
        ⟨⟨false,41391391913⟩,⟨false,41446354314⟩⟩, ⟨⟨true,4288628705⟩,⟨true,4280741714⟩⟩,
        ⟨⟨false,448218512⟩,⟨false,449275662⟩⟩, ⟨⟨true,47589636⟩,⟨true,47453009⟩⟩,
        ⟨⟨false,5073467⟩,⟨false,5090817⟩⟩, ⟨⟨true,549380⟩,⟨true,547131⟩⟩,
        ⟨⟨false,59408⟩,⟨false,59796⟩⟩, ⟨⟨true,6611⟩,⟨true,6434⟩⟩,
        ⟨⟨false,640⟩,⟨false,797⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4715238147265⟩,⟨false,4716584610681⟩⟩, [
        ⟨⟨false,4692990797551⟩,⟨false,4694350763317⟩⟩,
        ⟨⟨true,450185360091⟩,⟨true,449810444974⟩⟩,
        ⟨⟨false,44335472147⟩,⟨false,44395866355⟩⟩, ⟨⟨true,4483360153⟩,⟨true,4474940830⟩⟩,
        ⟨⟨false,460727356⟩,⟨false,461831510⟩⟩, ⟨⟨true,48362430⟩,⟨true,48221923⟩⟩,
        ⟨⟨false,5116212⟩,⟨false,5133888⟩⟩, ⟨⟨true,551230⟩,⟨true,548911⟩⟩,
        ⟨⟨false,59377⟩,⟨false,59815⟩⟩, ⟨⟨true,6620⟩,⟨true,6395⟩⟩,
        ⟨⟨false,621⟩,⟨false,823⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4715238147265⟩,⟨false,4716584610681⟩⟩,
        ⟨⟨true,452430931984⟩,⟨true,452056117915⟩⟩,
        ⟨⟨false,44566695300⟩,⟨false,44627206103⟩⟩, ⟨⟨true,4507587783⟩,⟨true,4499143136⟩⟩,
        ⟨⟨false,463295303⟩,⟨false,464403526⟩⟩, ⟨⟨true,48638575⟩,⟨true,48497482⟩⟩,
        ⟨⟨false,5146059⟩,⟨false,5163816⟩⟩, ⟨⟨true,554497⟩,⟨true,552173⟩⟩,
        ⟨⟨false,59737⟩,⟨false,60177⟩⟩, ⟨⟨true,6660⟩,⟨true,6435⟩⟩,
        ⟨⟨false,624⟩,⟨false,829⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5198773769897⟩,⟨false,5200205409289⟩⟩, [
        ⟨⟨false,5175828267053⟩,⟨false,5177274412469⟩⟩,
        ⟨⟨true,476066491081⟩,⟨true,475662116360⟩⟩,
        ⟨⟨false,45728252527⟩,⟨false,45791628113⟩⟩, ⟨⟨true,4559093421⟩,⟨true,4550433870⟩⟩,
        ⟨⟨false,464843290⟩,⟨false,465965023⟩⟩, ⟨⟨true,48589326⟩,⟨true,48447574⟩⟩,
        ⟨⟨false,5128635⟩,⟨false,5146425⟩⟩, ⟨⟨true,551947⟩,⟨true,549576⟩⟩,
        ⟨⟨false,59391⟩,⟨false,59877⟩⟩, ⟨⟨true,6652⟩,⟨true,6379⟩⟩,
        ⟨⟨false,605⟩,⟨false,855⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5198773769897⟩,⟨false,5200205409289⟩⟩,
        ⟨⟨true,478349890530⟩,⟨true,477945631429⟩⟩,
        ⟨⟨false,45961538872⟩,⟨false,46025032505⟩⟩, ⟨⟨true,4583434382⟩,⟨true,4574749293⟩⟩,
        ⟨⟨false,467417467⟩,⟨false,468543293⟩⟩, ⟨⟨true,48865820⟩,⟨true,48723476⟩⟩,
        ⟨⟨false,5158500⟩,⟨false,5176372⟩⟩, ⟨⟨true,555215⟩,⟨true,552839⟩⟩,
        ⟨⟨false,59751⟩,⟨false,60240⟩⟩, ⟨⟨true,6692⟩,⟨true,6419⟩⟩,
        ⟨⟨false,608⟩,⟨false,861⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5540370034585⟩,⟨false,5541848952374⟩⟩, [
        ⟨⟨false,5517164434798⟩,⟨false,5518658390151⟩⟩,
        ⟨⟨true,489312733799⟩,⟨true,488888939374⟩⟩,
        ⟨⟨false,46246965200⟩,⟨false,46311826484⟩⟩, ⟨⟨true,4579757653⟩,⟨true,4571009024⟩⟩,
        ⟨⟨false,465668182⟩,⟨false,466794781⟩⟩, ⟨⟨true,48622993⟩,⟨true,48480960⟩⟩,
        ⟨⟨false,5129979⟩,⟨false,5147825⟩⟩, ⟨⟨true,552027⟩,⟨true,549607⟩⟩,
        ⟨⟨false,59375⟩,⟨false,59909⟩⟩, ⟨⟨true,6684⟩,⟨true,6363⟩⟩,
        ⟨⟨false,589⟩,⟨false,887⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5540370034585⟩,⟨false,5541848952374⟩⟩,
        ⟨⟨true,491606444460⟩,⟨true,491182771279⟩⟩,
        ⟨⟨false,46480665168⟩,⟨false,46545644921⟩⟩, ⟨⟨true,4604115404⟩,⟨true,4595341195⟩⟩,
        ⟨⟨false,468243042⟩,⟨false,469373740⟩⟩, ⟨⟨true,48899514⟩,⟨true,48756893⟩⟩,
        ⟨⟨false,5159845⟩,⟨false,5177773⟩⟩, ⟨⟨true,555295⟩,⟨true,552870⟩⟩,
        ⟨⟨false,59735⟩,⟨false,60272⟩⟩, ⟨⟨true,6724⟩,⟨true,6403⟩⟩,
        ⟨⟨false,592⟩,⟨false,893⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5779697305696⟩,⟨false,5781200324463⟩⟩, [
        ⟨⟨false,5756420954852⟩,⟨false,5757939241975⟩⟩,
        ⟨⟨true,495041737220⟩,⟨true,494605047055⟩⟩,
        ⟨⟨false,46387893598⟩,⟨false,46453394136⟩⟩, ⟨⟨true,4583355529⟩,⟨true,4574582071⟩⟩,
        ⟨⟨false,465760974⟩,⟨false,466888486⟩⟩, ⟨⟨true,48625502⟩,⟨true,48483402⟩⟩,
        ⟨⟨false,5130021⟩,⟨false,5147916⟩⟩, ⟨⟨true,552059⟩,⟨true,549591⟩⟩,
        ⟨⟨false,59359⟩,⟨false,59941⟩⟩, ⟨⟨true,6716⟩,⟨true,6347⟩⟩,
        ⟨⟨false,573⟩,⟨false,919⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5779697305696⟩,⟨false,5781200324463⟩⟩,
        ⟨⟨true,497337240286⟩,⟨true,496900672624⟩⟩,
        ⟨⟨false,46621640150⟩,⟨false,46687259251⟩⟩, ⟨⟨true,4607714518⟩,⟨true,4598915477⟩⟩,
        ⟨⟨false,468335866⟩,⟨false,469467478⟩⟩, ⟨⟨true,48902024⟩,⟨true,48759335⟩⟩,
        ⟨⟨false,5159887⟩,⟨false,5177864⟩⟩, ⟨⟨true,555327⟩,⟨true,552854⟩⟩,
        ⟨⟨false,59719⟩,⟨false,60304⟩⟩, ⟨⟨true,6756⟩,⟨true,6387⟩⟩,
        ⟨⟨false,576⟩,⟨false,925⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5945987140240⟩,⟨false,5947500643323⟩⟩, [
        ⟨⟨false,5922702505677⟩,⟨false,5924231331245⟩⟩,
        ⟨⟨true,496541038573⟩,⟨true,496095695581⟩⟩,
        ⟨⟨false,46404316217⟩,⟨false,46469996869⟩⟩, ⟨⟨true,4583559169⟩,⟨true,4574782399⟩⟩,
        ⟨⟨false,465763546⟩,⟨false,466891151⟩⟩, ⟨⟨true,48625565⟩,⟨true,48483416⟩⟩,
        ⟨⟨false,5130005⟩,⟨false,5147948⟩⟩, ⟨⟨true,552091⟩,⟨true,549575⟩⟩,
        ⟨⟨false,59343⟩,⟨false,59973⟩⟩, ⟨⟨true,6748⟩,⟨true,6331⟩⟩,
        ⟨⟨false,557⟩,⟨false,951⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5945987140240⟩,⟨false,5947500643323⟩⟩,
        ⟨⟨true,498836642641⟩,⟨true,498391422137⟩⟩,
        ⟨⟨false,46638064073⟩,⟨false,46703863298⟩⟩, ⟨⟨true,4607918176⟩,⟨true,4599115821⟩⟩,
        ⟨⟨false,468338438⟩,⟨false,469470143⟩⟩, ⟨⟨true,48902087⟩,⟨true,48759349⟩⟩,
        ⟨⟨false,5159871⟩,⟨false,5177896⟩⟩, ⟨⟨true,555359⟩,⟨true,552838⟩⟩,
        ⟨⟨false,59703⟩,⟨false,60336⟩⟩, ⟨⟨true,6788⟩,⟨true,6371⟩⟩,
        ⟨⟨false,560⟩,⟨false,957⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6060571558048⟩,⟨false,6062092243625⟩⟩, [
        ⟨⟨false,6037283777193⟩,⟨false,6038819812949⟩⟩,
        ⟨⟨true,495856113369⟩,⟨true,495404878613⟩⟩,
        ⟨⟨false,46410541095⟩,⟨false,46476301456⟩⟩, ⟨⟨true,4583495307⟩,⟨true,4574717321⟩⟩,
        ⟨⟨false,465764231⟩,⟨false,466891895⟩⟩, ⟨⟨true,48625578⟩,⟨true,48483381⟩⟩,
        ⟨⟨false,5129989⟩,⟨false,5147980⟩⟩, ⟨⟨true,552108⟩,⟨true,549544⟩⟩,
        ⟨⟨false,59327⟩,⟨false,60005⟩⟩, ⟨⟨true,6765⟩,⟨true,6300⟩⟩,
        ⟨⟨false,541⟩,⟨false,983⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6060571558048⟩,⟨false,6062092243625⟩⟩,
        ⟨⟨true,498151685065⟩,⟨true,497700573069⟩⟩,
        ⟨⟨false,46644289307⟩,⟨false,46710168239⟩⟩, ⟨⟨true,4607854310⟩,⟨true,4599050740⟩⟩,
        ⟨⟨false,468339123⟩,⟨false,469470887⟩⟩, ⟨⟨true,48902100⟩,⟨true,48759314⟩⟩,
        ⟨⟨false,5159855⟩,⟨false,5177928⟩⟩, ⟨⟨true,555376⟩,⟨true,552807⟩⟩,
        ⟨⟨false,59687⟩,⟨false,60368⟩⟩, ⟨⟨true,6805⟩,⟨true,6340⟩⟩,
        ⟨⟨false,544⟩,⟨false,989⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6138873164137⟩,⟨false,6140402046351⟩⟩, [
        ⟨⟨false,6115567240065⟩,⟨false,6117111550262⟩⟩,
        ⟨⟨true,494209176022⟩,⟨true,493753864491⟩⟩,
        ⟨⟨false,46446663472⟩,⟨false,46512586610⟩⟩, ⟨⟨true,4582672751⟩,⟨true,4573889062⟩⟩,
        ⟨⟨false,465783577⟩,⟨false,466911446⟩⟩, ⟨⟨true,48625134⟩,⟨true,48482885⟩⟩,
        ⟨⟨false,5129979⟩,⟨false,5148018⟩⟩, ⟨⟨true,552124⟩,⟨true,549512⟩⟩,
        ⟨⟨false,59311⟩,⟨false,60037⟩⟩, ⟨⟨true,6781⟩,⟨true,6268⟩⟩,
        ⟨⟨false,525⟩,⟨false,1015⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6138873164137⟩,⟨false,6140402046351⟩⟩,
        ⟨⟨true,496504334440⟩,⟨true,496049146708⟩⟩,
        ⟨⟨false,46680421407⟩,⟨false,46746463121⟩⟩, ⟨⟨true,4607031520⟩,⟨true,4598222244⟩⟩,
        ⟨⟨false,468358474⟩,⟨false,469490446⟩⟩, ⟨⟨true,48901656⟩,⟨true,48758818⟩⟩,
        ⟨⟨false,5159845⟩,⟨false,5177966⟩⟩, ⟨⟨true,555392⟩,⟨true,552775⟩⟩,
        ⟨⟨false,59671⟩,⟨false,60400⟩⟩, ⟨⟨true,6821⟩,⟨true,6308⟩⟩,
        ⟨⟨false,528⟩,⟨false,1021⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6191938406855⟩,⟨false,6193475089025⟩⟩, [
        ⟨⟨false,6168597195386⟩,⟨false,6170149396135⟩⟩,
        ⟨⟨true,492291376449⟩,⟨true,491833206462⟩⟩,
        ⟨⟨false,46517025100⟩,⟨false,46583143888⟩⟩, ⟨⟨true,4580054907⟩,⟨true,4571260539⟩⟩,
        ⟨⟨false,465882262⟩,⟨false,467010719⟩⟩, ⟨⟨true,48621388⟩,⟨true,48479067⟩⟩,
        ⟨⟨false,5130100⟩,⟨false,5148188⟩⟩, ⟨⟨true,552140⟩,⟨true,549480⟩⟩,
        ⟨⟨false,59295⟩,⟨false,60069⟩⟩, ⟨⟨true,6797⟩,⟨true,6236⟩⟩,
        ⟨⟨false,509⟩,⟨false,1047⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6191938406855⟩,⟨false,6193475089025⟩⟩,
        ⟨⟨true,494585221970⟩,⟨true,494127177450⟩⟩,
        ⟨⟨false,46750832548⟩,⟨false,46817069902⟩⟩, ⟨⟨true,4604411783⟩,⟨true,4595591825⟩⟩,
        ⟨⟨false,468457231⟩,⟨false,469589792⟩⟩, ⟨⟨true,48897909⟩,⟨true,48754996⟩⟩,
        ⟨⟨false,5159966⟩,⟨false,5178136⟩⟩, ⟨⟨true,555408⟩,⟨true,552743⟩⟩,
        ⟨⟨false,59655⟩,⟨false,60432⟩⟩, ⟨⟨true,6837⟩,⟨true,6276⟩⟩,
        ⟨⟨false,512⟩,⟨false,1053⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6227603553671⟩,⟨false,6229146998162⟩⟩, [
        ⟨⟨false,6204214910375⟩,⟨false,6205773957191⟩⟩,
        ⟨⟨true,490462194267⟩,⟨true,490001997131⟩⟩,
        ⟨⟨false,46611642929⟩,⟨false,46677956279⟩⟩, ⟨⟨true,4575125404⟩,⟨true,4566316499⟩⟩,
        ⟨⟨false,466140872⟩,⟨false,467270364⟩⟩, ⟨⟨true,48607750⟩,⟨true,48465316⟩⟩,
        ⟨⟨false,5130801⟩,⟨false,5148944⟩⟩, ⟨⟨true,552125⟩,⟨true,549417⟩⟩,
        ⟨⟨false,59279⟩,⟨false,60101⟩⟩, ⟨⟨true,6813⟩,⟨true,6204⟩⟩,
        ⟨⟨false,493⟩,⟨false,1079⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6227603553671⟩,⟨false,6229146998162⟩⟩,
        ⟨⟨true,492753568728⟩,⟨true,492293498984⟩⟩,
        ⟨⟨false,46845580026⟩,⟨false,46912011952⟩⟩, ⟨⟨true,4599475430⟩,⟨true,4590640931⟩⟩,
        ⟨⟨false,468716207⟩,⟨false,469849803⟩⟩, ⟨⟨true,48884252⟩,⟨true,48741226⟩⟩,
        ⟨⟨false,5160667⟩,⟨false,5178892⟩⟩, ⟨⟨true,555393⟩,⟨true,552680⟩⟩,
        ⟨⟨false,59639⟩,⟨false,60464⟩⟩, ⟨⟨true,6853⟩,⟨true,6244⟩⟩,
        ⟨⟨false,496⟩,⟨false,1085⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6251375911173⟩,⟨false,6252924883545⟩⟩, [
        ⟨⟨false,6227934279801⟩,⟨false,6229498923070⟩⟩,
        ⟨⟨true,488882200948⟩,⟨true,488420553869⟩⟩,
        ⟨⟨false,46717342443⟩,⟨false,46783831796⟩⟩, ⟨⟨true,4568023558⟩,⟨true,4559197755⟩⟩,
        ⟨⟨false,466620073⟩,⟨false,467751070⟩⟩, ⟨⟨true,48575302⟩,⟨true,48432696⟩⟩,
        ⟨⟨false,5132985⟩,⟨false,5151187⟩⟩, ⟨⟨true,551998⟩,⟨true,549241⟩⟩,
        ⟨⟨false,59265⟩,⟨false,60135⟩⟩, ⟨⟨true,6829⟩,⟨true,6172⟩⟩,
        ⟨⟨false,477⟩,⟨false,1111⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6251375911173⟩,⟨false,6252924883545⟩⟩,
        ⟨⟨true,491170015283⟩,⟨true,490708497417⟩⟩,
        ⟨⟨false,46951519776⟩,⟨false,47018127738⟩⟩, ⟨⟨true,4592357304⟩,⟨true,4583505896⟩⟩,
        ⟨⟨false,469196513⟩,⟨false,470331618⟩⟩, ⟨⟨true,48851726⟩,⟨true,48708531⟩⟩,
        ⟨⟨false,5162859⟩,⟨false,5181141⟩⟩, ⟨⟨true,555266⟩,⟨true,552504⟩⟩,
        ⟨⟨false,59625⟩,⟨false,60498⟩⟩, ⟨⟨true,6869⟩,⟨true,6212⟩⟩,
        ⟨⟨false,480⟩,⟨false,1117⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6267090204809⟩,⟨false,6268643510753⟩⟩, [
        ⟨⟨false,6243595704321⟩,⟨false,6245164732768⟩⟩,
        ⟨⟨true,487599039528⟩,⟨true,487136340351⟩⟩,
        ⟨⟨false,46822773815⟩,⟨false,46889413835⟩⟩, ⟨⟨true,4559335673⟩,⟨true,4550492284⟩⟩,
        ⟨⟨false,467338037⟩,⟨false,468470923⟩⟩, ⟨⟨true,48515821⟩,⟨true,48372981⟩⟩,
        ⟨⟨false,5137903⟩,⟨false,5156176⟩⟩, ⟨⟨true,551609⟩,⟨true,548803⟩⟩,
        ⟨⟨false,59276⟩,⟨false,60194⟩⟩, ⟨⟨true,6845⟩,⟨true,6140⟩⟩,
        ⟨⟨false,461⟩,⟨false,1143⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6267090204809⟩,⟨false,6268643510753⟩⟩,
        ⟨⟨true,489882497227⟩,⟨true,489419928945⟩⟩,
        ⟨⟨false,47057311180⟩,⟨false,47124069893⟩⟩, ⟨⟨true,4583639581⟩,⟨true,4574770564⟩⟩,
        ⟨⟨false,469916955⟩,⟨false,471053956⟩⟩, ⟨⟨true,48792038⟩,⟨true,48648609⟩⟩,
        ⟨⟨false,5167797⟩,⟨false,5186146⟩⟩, ⟨⟨true,554877⟩,⟨true,552064⟩⟩,
        ⟨⟨false,59636⟩,⟨false,60557⟩⟩, ⟨⟨true,6885⟩,⟨true,6180⟩⟩,
        ⟨⟨false,464⟩,⟨false,1149⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6277391974793⟩,⟨false,6278948570326⟩⟩, [
        ⟨⟨false,6253848662439⟩,⟨false,6255421016717⟩⟩,
        ⟨⟨true,486601293587⟩,⟨true,486137817168⟩⟩,
        ⟨⟨false,46920065788⟩,⟨false,46986830179⟩⟩, ⟨⟨true,4549829012⟩,⟨true,4540968614⟩⟩,
        ⟨⟨false,468268878⟩,⟨false,469403901⟩⟩, ⟨⟨true,48424510⟩,⟨true,48281374⟩⟩,
        ⟨⟨false,5146857⟩,⟨false,5165209⟩⟩, ⟨⟨true,550749⟩,⟨true,547889⟩⟩,
        ⟨⟨false,59339⟩,⟨false,60305⟩⟩, ⟨⟨true,6861⟩,⟨true,6108⟩⟩,
        ⟨⟨false,445⟩,⟨false,1175⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6277391974793⟩,⟨false,6278948570326⟩⟩,
        ⟨⟨true,488879981641⟩,⟨true,488416637341⟩⟩,
        ⟨⟨false,47155070163⟩,⟨false,47221953386⟩⟩, ⟨⟨true,4574087096⟩,⟨true,4565201036⟩⟩,
        ⟨⟨false,470852299⟩,⟨false,471991446⟩⟩, ⟨⟨true,48700284⟩,⟨true,48556559⟩⟩,
        ⟨⟨false,5176797⟩,⟨false,5195221⟩⟩, ⟨⟨true,554010⟩,⟨true,551147⟩⟩,
        ⟨⟨false,59699⟩,⟨false,60669⟩⟩, ⟨⟨true,6901⟩,⟨true,6148⟩⟩,
        ⟨⟨false,448⟩,⟨false,1181⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6284089636479⟩,⟨false,6285648664495⟩⟩, [
        ⟨⟨false,6260503779284⟩,⟨false,6262078589826⟩⟩,
        ⟨⟨true,485850885075⟩,⟨true,485386836970⟩⟩,
        ⟨⟨false,47004809448⟩,⟨false,47071673730⟩⟩, ⟨⟨true,4540244202⟩,⟨true,4531368215⟩⟩,
        ⟨⟨false,469354623⟩,⟨false,470491922⟩⟩, ⟨⟨true,48301347⟩,⟨true,48157861⟩⟩,
        ⟨⟨false,5160831⟩,⟨false,5179270⟩⟩, ⟨⟨true,549178⟩,⟨true,546268⟩⟩,
        ⟨⟨false,59496⟩,⟨false,60511⟩⟩, ⟨⟨true,6864⟩,⟨true,6063⟩⟩,
        ⟨⟨false,429⟩,⟨false,1207⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6284089636479⟩,⟨false,6285648664495⟩⟩,
        ⟨⟨true,488124761036⟩,⟨true,487660845734⟩⟩,
        ⟨⟨false,47240358933⟩,⟨false,47307342224⟩⟩, ⟨⟨true,4564440440⟩,⟨true,4555538742⟩⟩,
        ⟨⟨false,471945074⟩,⟨false,473086501⟩⟩, ⟨⟨true,48576319⟩,⟨true,48432245⟩⟩,
        ⟨⟨false,5190862⟩,⟨false,5209374⟩⟩, ⟨⟨true,552432⟩,⟨true,549515⟩⟩,
        ⟨⟨false,59859⟩,⟨false,60878⟩⟩, ⟨⟨true,6904⟩,⟨true,6103⟩⟩,
        ⟨⟨false,432⟩,⟨false,1213⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5526430389047⟩,⟨false,5533097262643⟩⟩, [
        ⟨⟨false,5491865954481⟩,⟨false,5498538572633⟩⟩,
        ⟨⟨true,615541202818⟩,⟨true,614319482528⟩⟩,
        ⟨⟨false,68810154172⟩,⟨false,69000967814⟩⟩, ⟨⟨true,7745253453⟩,⟨true,7717716249⟩⟩,
        ⟨⟨false,866755135⟩,⟨false,870546227⟩⟩, ⟨⟨true,97975257⟩,⟨true,97469297⟩⟩,
        ⟨⟨false,10974740⟩,⟨false,11040827⟩⟩, ⟨⟨true,1245785⟩,⟨true,1237262⟩⟩,
        ⟨⟨false,139644⟩,⟨false,140756⟩⟩, ⟨⟨true,15938⟩,⟨true,15764⟩⟩,
        ⟨⟨false,1762⟩,⟨false,1831⟩⟩, ⟨⟨true,231⟩,⟨true,177⟩⟩], [
        ⟨⟨false,5526430389047⟩,⟨false,5533097262643⟩⟩,
        ⟨⟨true,619420396658⟩,⟨true,618196245192⟩⟩,
        ⟨⟨false,69245546066⟩,⟨false,69436982725⟩⟩, ⟨⟨true,7794324961⟩,⟨true,7766677820⟩⟩,
        ⟨⟨false,872268115⟩,⟨false,876076129⟩⟩, ⟨⟨true,98599216⟩,⟨true,98090828⟩⟩,
        ⟨⟨false,11044896⟩,⟨false,11111321⟩⟩, ⟨⟨true,1253761⟩,⟨true,1245190⟩⟩,
        ⟨⟨false,140542⟩,⟨false,141662⟩⟩, ⟨⟨true,16041⟩,⟨true,15864⟩⟩,
        ⟨⟨false,1771⟩,⟨false,1839⟩⟩, ⟨⟨true,233⟩,⟨true,178⟩⟩, ⟨⟨true,4⟩,⟨false,51⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9007263365635⟩,⟨false,9017612636800⟩⟩, [
        ⟨⟨false,8956143175451⟩,⟨false,8966505213992⟩⟩,
        ⟨⟨true,953892746616⟩,⟨true,952026310292⟩⟩,
        ⟨⟨false,101789689122⟩,⟨false,102071754875⟩⟩,
        ⟨⟨true,10983384672⟩,⟨true,10944107730⟩⟩, ⟨⟨false,1182943828⟩,⟨false,1188165524⟩⟩,
        ⟨⟨true,129183521⟩,⟨true,128509156⟩⟩, ⟨⟨false,14026999⟩,⟨false,14112474⟩⟩,
        ⟨⟨true,1548624⟩,⟨true,1537884⟩⟩, ⟨⟨false,169285⟩,⟨false,170676⟩⟩,
        ⟨⟨true,18920⟩,⟨true,18669⟩⟩, ⟨⟨false,2024⟩,⟨false,2152⟩⟩, ⟨⟨true,286⟩,⟨true,179⟩⟩], [
        ⟨⟨false,9007263365635⟩,⟨false,9017612636800⟩⟩,
        ⟨⟨true,959392326833⟩,⟨true,957522736907⟩⟩,
        ⟨⟨false,102383810502⟩,⟨false,102666710366⟩⟩,
        ⟨⟨true,11048073303⟩,⟨true,11008651710⟩⟩, ⟨⟨false,1189989107⟩,⟨false,1195232527⟩⟩,
        ⟨⟨true,129959022⟩,⟨true,129281610⟩⟩, ⟨⟨false,14112047⟩,⟨false,14197928⟩⟩,
        ⟨⟨true,1558082⟩,⟨true,1547281⟩⟩, ⟨⟨false,170329⟩,⟨false,171729⟩⟩,
        ⟨⟨true,19037⟩,⟨true,18786⟩⟩, ⟨⟨false,2035⟩,⟨false,2161⟩⟩, ⟨⟨true,288⟩,⟨true,180⟩⟩,
        ⟨⟨true,20⟩,⟨false,83⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11180321292632⟩,⟨false,11192647016566⟩⟩, [
        ⟨⟨false,11121693248979⟩,⟨false,11134037169958⟩⟩,
        ⟨⟨true,1134010866680⟩,⟨true,1131810660194⟩⟩,
        ⟨⟨false,116752712619⟩,⟨false,117076917821⟩⟩,
        ⟨⟨true,12236520904⟩,⟨true,12192506733⟩⟩, ⟨⟨false,1287351886⟩,⟨false,1293073923⟩⟩,
        ⟨⟨true,137987012⟩,⟨true,137261775⟩⟩, ⟨⟨false,14762417⟩,⟨false,14852957⟩⟩,
        ⟨⟨true,1611063⟩,⟨true,1599801⟩⟩, ⟨⟨false,174489⟩,⟨false,175971⟩⟩,
        ⟨⟨true,19391⟩,⟨true,19087⟩⟩, ⟨⟨false,2036⟩,⟨false,2214⟩⟩, ⟨⟨true,318⟩,⟨true,163⟩⟩], [
        ⟨⟨false,11180321292632⟩,⟨false,11192647016566⟩⟩,
        ⟨⟨true,1140137008007⟩,⟨true,1137933488511⟩⟩,
        ⟨⟨false,117399222592⟩,⟨false,117724327410⟩⟩,
        ⟨⟨true,12305611305⟩,⟨true,12261442536⟩⟩, ⟨⟨false,1294766187⟩,⟨false,1300511165⟩⟩,
        ⟨⟨true,138793724⟩,⟨true,138065307⟩⟩, ⟨⟨false,14850086⟩,⟨false,14941047⟩⟩,
        ⟨⟨true,1620745⟩,⟨true,1609419⟩⟩, ⟨⟨false,175552⟩,⟨false,177043⟩⟩,
        ⟨⟨true,19511⟩,⟨true,19205⟩⟩, ⟨⟨false,2047⟩,⟨false,2223⟩⟩, ⟨⟨true,320⟩,⟨true,164⟩⟩,
        ⟨⟨true,36⟩,⟨false,115⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12524970681947⟩,⟨false,12538319978050⟩⟩, [
        ⟨⟨false,12463175996415⟩,⟨false,12476546955259⟩⟩,
        ⟨⟨true,1226035764361⟩,⟨true,1223665531292⟩⟩,
        ⟨⟨false,123065622483⟩,⟨false,123408530163⟩⟩,
        ⟨⟨true,12673750811⟩,⟨true,12627951059⟩⟩, ⟨⟨false,1317493794⟩,⟨false,1323374571⟩⟩,
        ⟨⟨true,140094175⟩,⟨true,139355386⟩⟩, ⟨⟨false,14908306⟩,⟨false,14999998⟩⟩,
        ⟨⟨true,1621373⟩,⟨true,1609981⟩⟩, ⟨⟨false,175181⟩,⟨false,176717⟩⟩,
        ⟨⟨true,19466⟩,⟨true,19113⟩⟩, ⟨⟨false,2020⟩,⟨false,2246⟩⟩, ⟨⟨true,350⟩,⟨true,147⟩⟩], [
        ⟨⟨false,12524970681947⟩,⟨false,12538319978050⟩⟩,
        ⟨⟨true,1232380341525⟩,⟨true,1230006785657⟩⟩,
        ⟨⟨false,123727252233⟩,⟨false,124071077817⟩⟩,
        ⟨⟨true,12743893943⟩,⟨true,12697937072⟩⟩, ⟨⟨false,1324981285⟩,⟨false,1330885267⟩⟩,
        ⟨⟨true,140906027⟩,⟨true,140164035⟩⟩, ⟨⟨false,14996333⟩,⟨false,15088447⟩⟩,
        ⟨⟨true,1631081⟩,⟨true,1619627⟩⟩, ⟨⟨false,176245⟩,⟨false,177791⟩⟩,
        ⟨⟨true,19586⟩,⟨true,19231⟩⟩, ⟨⟨false,2031⟩,⟨false,2255⟩⟩, ⟨⟨true,352⟩,⟨true,148⟩⟩,
        ⟨⟨true,52⟩,⟨false,147⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13349671547077⟩,⟨false,13363526372272⟩⟩, [
        ⟨⟨false,13286672219936⟩,⟨false,13300550614850⟩⟩,
        ⟨⟨true,1270458524101⟩,⟨true,1268002922950⟩⟩,
        ⟨⟨false,125467269442⟩,⟨false,125818040992⟩⟩,
        ⟨⟨true,12805217717⟩,⟨true,12758807691⟩⟩, ⟨⟨false,1324664011⟩,⟨false,1330588511⟩⟩,
        ⟨⟨true,140492195⟩,⟨true,139750385⟩⟩, ⟨⟨false,14930163⟩,⟨false,15022085⟩⟩,
        ⟨⟨true,1622626⟩,⟨true,1611173⟩⟩, ⟨⟨false,175225⟩,⟨false,176811⟩⟩,
        ⟨⟨true,19498⟩,⟨true,19097⟩⟩, ⟨⟨false,2004⟩,⟨false,2278⟩⟩, ⟨⟨true,382⟩,⟨true,131⟩⟩], [
        ⟨⟨false,13349671547077⟩,⟨false,13363526372272⟩⟩,
        ⟨⟨true,1276868725459⟩,⟨true,1274409813785⟩⟩,
        ⟨⟨false,126132495721⟩,⟨false,126484189665⟩⟩,
        ⟨⟨true,12875559526⟩,⟨true,12828991841⟩⟩, ⟨⟨false,1332162472⟩,⟨false,1338110227⟩⟩,
        ⟨⟨true,141304662⟩,⟨true,140559645⟩⟩, ⟨⟨false,15018225⟩,⟨false,15110568⟩⟩,
        ⟨⟨true,1632336⟩,⟨true,1620821⟩⟩, ⟨⟨false,176289⟩,⟨false,177885⟩⟩,
        ⟨⟨true,19618⟩,⟨true,19215⟩⟩, ⟨⟨false,2015⟩,⟨false,2287⟩⟩, ⟨⟨true,384⟩,⟨true,132⟩⟩,
        ⟨⟨true,68⟩,⟨false,179⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13851012838929⟩,⟨false,13865100699863⟩⟩, [
        ⟨⟨false,13787624283306⟩,⟨false,13801736613618⟩⟩,
        ⟨⟨true,1290100224043⟩,⟨true,1287602097888⟩⟩,
        ⟨⟨false,126242984511⟩,⟨false,126596811438⟩⟩,
        ⟨⟨true,12836437147⟩,⟨true,12789847846⟩⟩, ⟨⟨false,1325918863⟩,⟨false,1331853034⟩⟩,
        ⟨⟨true,140543922⟩,⟨true,139801586⟩⟩, ⟨⟨false,14932251⟩,⟨false,15024240⟩⟩,
        ⟨⟨true,1622738⟩,⟨true,1611236⟩⟩, ⟨⟨false,175209⟩,⟨false,176843⟩⟩,
        ⟨⟨true,19530⟩,⟨true,19081⟩⟩, ⟨⟨false,1988⟩,⟨false,2310⟩⟩, ⟨⟨true,414⟩,⟨true,115⟩⟩], [
        ⟨⟨false,13851012838929⟩,⟨false,13865100699863⟩⟩,
        ⟨⟨true,1296525993201⟩,⟨true,1294024563493⟩⟩,
        ⟨⟨false,126908840428⟩,⟨false,127263590680⟩⟩,
        ⟨⟨true,12906804743⟩,⟨true,12860057694⟩⟩, ⟨⟨false,1333418385⟩,⟨false,1339375810⟩⟩,
        ⟨⟨true,141356430⟩,⟨true,140610887⟩⟩, ⟨⟨false,15020313⟩,⟨false,15112724⟩⟩,
        ⟨⟨true,1632448⟩,⟨true,1620884⟩⟩, ⟨⟨false,176273⟩,⟨false,177917⟩⟩,
        ⟨⟨true,19650⟩,⟨true,19199⟩⟩, ⟨⟨false,1999⟩,⟨false,2319⟩⟩, ⟨⟨true,416⟩,⟨true,116⟩⟩,
        ⟨⟨true,84⟩,⟨false,211⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14153091560503⟩,⟨false,14167275101157⟩⟩, [
        ⟨⟨false,14089610514081⟩,⟨false,14103818862336⟩⟩,
        ⟨⟨true,1297466789227⟩,⟨true,1294947389851⟩⟩,
        ⟨⟨false,126427081848⟩,⟨false,126781938300⟩⟩,
        ⟨⟨true,12841215080⟩,⟨true,12794585905⟩⟩, ⟨⟨false,1326043612⟩,⟨false,1331979233⟩⟩,
        ⟨⟨true,140547340⟩,⟨true,139804917⟩⟩, ⟨⟨false,14932317⟩,⟨false,15024356⟩⟩,
        ⟨⟨true,1622770⟩,⟨true,1611220⟩⟩, ⟨⟨false,175193⟩,⟨false,176875⟩⟩,
        ⟨⟨true,19562⟩,⟨true,19065⟩⟩, ⟨⟨false,1972⟩,⟨false,2342⟩⟩, ⟨⟨true,446⟩,⟨true,99⟩⟩], [
        ⟨⟨false,14153091560503⟩,⟨false,14167275101157⟩⟩,
        ⟨⟨true,1303894936953⟩,⟨true,1301372235704⟩⟩,
        ⟨⟨false,127093000440⟩,⟨false,127448780365⟩⟩,
        ⟨⟨true,12911584369⟩,⟨true,12864797439⟩⟩, ⟨⟨false,1333543181⟩,⟨false,1339502056⟩⟩,
        ⟨⟨true,141359850⟩,⟨true,140614220⟩⟩, ⟨⟨false,15020379⟩,⟨false,15112840⟩⟩,
        ⟨⟨true,1632480⟩,⟨true,1620868⟩⟩, ⟨⟨false,176257⟩,⟨false,177949⟩⟩,
        ⟨⟨true,19682⟩,⟨true,19183⟩⟩, ⟨⟨false,1983⟩,⟨false,2351⟩⟩, ⟨⟨true,448⟩,⟨true,100⟩⟩,
        ⟨⟨true,100⟩,⟨false,243⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14333499823660⟩,⟨false,14347713803585⟩⟩, [
        ⟨⟨false,14270009006142⟩,⟨false,14284247863273⟩⟩,
        ⟨⟨true,1299180475919⟩,⟨true,1296650187271⟩⟩,
        ⟨⟨false,126446436967⟩,⟨false,126801526796⟩⟩,
        ⟨⟨true,12841461498⟩,⟨true,12794827949⟩⟩, ⟨⟨false,1326046791⟩,⟨false,1331982526⟩⟩,
        ⟨⟨true,140547413⟩,⟨true,139804939⟩⟩, ⟨⟨false,14932301⟩,⟨false,15024388⟩⟩,
        ⟨⟨true,1622802⟩,⟨true,1611204⟩⟩, ⟨⟨false,175177⟩,⟨false,176907⟩⟩,
        ⟨⟨true,19594⟩,⟨true,19049⟩⟩, ⟨⟨false,1956⟩,⟨false,2374⟩⟩, ⟨⟨true,478⟩,⟨true,83⟩⟩], [
        ⟨⟨false,14333499823660⟩,⟨false,14347713803585⟩⟩,
        ⟨⟨true,1305608745763⟩,⟨true,1303075155243⟩⟩,
        ⟨⟨false,127112357173⟩,⟨false,127468370482⟩⟩,
        ⟨⟨true,12911830808⟩,⟨true,12865039507⟩⟩, ⟨⟨false,1333546360⟩,⟨false,1339505349⟩⟩,
        ⟨⟨true,141359923⟩,⟨true,140614242⟩⟩, ⟨⟨false,15020363⟩,⟨false,15112872⟩⟩,
        ⟨⟨true,1632512⟩,⟨true,1620852⟩⟩, ⟨⟨false,176241⟩,⟨false,177981⟩⟩,
        ⟨⟨true,19714⟩,⟨true,19167⟩⟩, ⟨⟨false,1967⟩,⟨false,2383⟩⟩, ⟨⟨true,480⟩,⟨true,84⟩⟩,
        ⟨⟨true,116⟩,⟨false,275⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14440285316460⟩,⟨false,14454516314114⟩⟩, [
        ⟨⟨false,14376791883018⟩,⟨false,14391047785609⟩⟩,
        ⟨⟨true,1298596155674⟩,⟨true,1296059626619⟩⟩,
        ⟨⟨false,126451602648⟩,⟨false,126806769113⟩⟩,
        ⟨⟨true,12841410152⟩,⟨true,12794775484⟩⟩, ⟨⟨false,1326047322⟩,⟨false,1331983115⟩⟩,
        ⟨⟨true,140547426⟩,⟨true,139804904⟩⟩, ⟨⟨false,14932285⟩,⟨false,15024420⟩⟩,
        ⟨⟨true,1622819⟩,⟨true,1611173⟩⟩, ⟨⟨false,175161⟩,⟨false,176939⟩⟩,
        ⟨⟨true,19611⟩,⟨true,19018⟩⟩, ⟨⟨false,1940⟩,⟨false,2406⟩⟩, ⟨⟨true,495⟩,⟨true,52⟩⟩], [
        ⟨⟨false,14440285316460⟩,⟨false,14454516314114⟩⟩,
        ⟨⟨true,1305024399446⟩,⟨true,1302484568752⟩⟩,
        ⟨⟨false,127117523133⟩,⟨false,127473613078⟩⟩,
        ⟨⟨true,12911779460⟩,⟨true,12864987038⟩⟩, ⟨⟨false,1333546891⟩,⟨false,1339505938⟩⟩,
        ⟨⟨true,141359936⟩,⟨true,140614207⟩⟩, ⟨⟨false,15020347⟩,⟨false,15112904⟩⟩,
        ⟨⟨true,1632529⟩,⟨true,1620821⟩⟩, ⟨⟨false,176225⟩,⟨false,178013⟩⟩,
        ⟨⟨true,19731⟩,⟨true,19136⟩⟩, ⟨⟨false,1951⟩,⟨false,2415⟩⟩, ⟨⟨true,497⟩,⟨true,53⟩⟩,
        ⟨⟨true,132⟩,⟨false,307⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14502929576498⟩,⟨false,14517180486502⟩⟩, [
        ⟨⟨false,14439422290638⟩,⟨false,14453698177409⟩⟩,
        ⟨⟨true,1297310776519⟩,⟨true,1294770143315⟩⟩,
        ⟨⟨false,126479153382⟩,⟨false,126834477295⟩⟩,
        ⟨⟨true,12840795880⟩,⟨true,12794156000⟩⟩, ⟨⟨false,1326061484⟩,⟨false,1331997471⟩⟩,
        ⟨⟨true,140547113⟩,⟨true,139804539⟩⟩, ⟨⟨false,14932272⟩,⟨false,15024455⟩⟩,
        ⟨⟨true,1622835⟩,⟨true,1611141⟩⟩, ⟨⟨false,175145⟩,⟨false,176971⟩⟩,
        ⟨⟨true,19627⟩,⟨true,18986⟩⟩, ⟨⟨false,1924⟩,⟨false,2438⟩⟩, ⟨⟨true,511⟩,⟨true,20⟩⟩], [
        ⟨⟨false,14502929576498⟩,⟨false,14517180486502⟩⟩,
        ⟨⟨true,1303738711391⟩,⟨true,1301194777388⟩⟩,
        ⟨⟨false,127145080997⟩,⟨false,127501328391⟩⟩,
        ⟨⟨true,12911165018⟩,⟨true,12864367382⟩⟩, ⟨⟨false,1333561057⟩,⟨false,1339520298⟩⟩,
        ⟨⟨true,141359623⟩,⟨true,140613842⟩⟩, ⟨⟨false,15020334⟩,⟨false,15112939⟩⟩,
        ⟨⟨true,1632545⟩,⟨true,1620789⟩⟩, ⟨⟨false,176209⟩,⟨false,178045⟩⟩,
        ⟨⟨true,19747⟩,⟨true,19104⟩⟩, ⟨⟨false,1935⟩,⟨false,2447⟩⟩, ⟨⟨true,513⟩,⟨true,21⟩⟩,
        ⟨⟨true,148⟩,⟨false,339⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14539354526324⟩,⟨false,14553622954559⟩⟩, [
        ⟨⟨false,14475823667870⟩,⟨false,14490117145548⟩⟩,
        ⟨⟨true,1296012826927⟩,⟨true,1293469376964⟩⟩,
        ⟨⟨false,126526118395⟩,⟨false,126881625152⟩⟩,
        ⟨⟨true,12839071765⟩,⟨true,12792422371⟩⟩, ⟨⟨false,1326125639⟩,⟨false,1332062127⟩⟩,
        ⟨⟨true,140544719⟩,⟨true,139802077⟩⟩, ⟨⟨false,14932339⟩,⟨false,15024571⟩⟩,
        ⟨⟨true,1622851⟩,⟨true,1611109⟩⟩, ⟨⟨false,175129⟩,⟨false,177003⟩⟩,
        ⟨⟨true,19643⟩,⟨true,18954⟩⟩, ⟨⟨false,1908⟩,⟨false,2470⟩⟩, ⟨⟨true,527⟩,⟨false,12⟩⟩], [
        ⟨⟨false,14539354526324⟩,⟨false,14553622954559⟩⟩,
        ⟨⟨true,1302439896511⟩,⟨true,1299893146853⟩⟩,
        ⟨⟨false,127192078222⟩,⟨false,127548508462⟩⟩,
        ⟨⟨true,12909439689⟩,⟨true,12862632538⟩⟩, ⟨⟨false,1333625260⟩,⟨false,1339585001⟩⟩,
        ⟨⟨true,141357225⟩,⟨true,140611377⟩⟩, ⟨⟨false,15020401⟩,⟨false,15113055⟩⟩,
        ⟨⟨true,1632561⟩,⟨true,1620757⟩⟩, ⟨⟨false,176193⟩,⟨false,178077⟩⟩,
        ⟨⟨true,19763⟩,⟨true,19072⟩⟩, ⟨⟨false,1919⟩,⟨false,2479⟩⟩, ⟨⟨true,529⟩,⟨false,11⟩⟩,
        ⟨⟨true,164⟩,⟨false,371⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14560347080879⟩,⟨false,14574629124789⟩⟩, [
        ⟨⟨false,14496788806821⟩,⟨false,14511095956365⟩⟩,
        ⟨⟨true,1294946299531⟩,⟨true,1292400872710⟩⟩,
        ⟨⟨false,126580769779⟩,⟨false,126936450299⟩⟩,
        ⟨⟨true,12836250735⟩,⟨true,12789588785⟩⟩, ⟨⟨false,1326272290⟩,⟨false,1332209651⟩⟩,
        ⟨⟨true,140537063⟩,⟨true,139794321⟩⟩, ⟨⟨false,14932719⟩,⟨false,15025004⟩⟩,
        ⟨⟨true,1622854⟩,⟨true,1611064⟩⟩, ⟨⟨false,175113⟩,⟨false,177035⟩⟩,
        ⟨⟨true,19659⟩,⟨true,18922⟩⟩, ⟨⟨false,1892⟩,⟨false,2502⟩⟩, ⟨⟨true,543⟩,⟨false,44⟩⟩], [
        ⟨⟨false,14560347080879⟩,⟨false,14574629124789⟩⟩,
        ⟨⟨true,1301371954017⟩,⟨true,1298823228473⟩⟩,
        ⟨⟨false,127246803182⟩,⟨false,127603407223⟩⟩,
        ⟨⟨true,12906614810⟩,⟨true,12859795093⟩⟩, ⟨⟨false,1333772118⟩,⟨false,1339732731⟩⟩,
        ⟨⟨true,141349558⟩,⟨true,140603612⟩⟩, ⟨⟨false,15020783⟩,⟨false,15113488⟩⟩,
        ⟨⟨true,1632564⟩,⟨true,1620712⟩⟩, ⟨⟨false,176177⟩,⟨false,178109⟩⟩,
        ⟨⟨true,19779⟩,⟨true,19040⟩⟩, ⟨⟨false,1903⟩,⟨false,2511⟩⟩, ⟨⟨true,545⟩,⟨false,43⟩⟩,
        ⟨⟨true,180⟩,⟨false,403⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14572338767404⟩,⟨false,14586630654467⟩⟩, [
        ⟨⟨false,14508754102433⟩,⟨false,14523071131829⟩⟩,
        ⟨⟨true,1294154602038⟩,⟨true,1291607757295⟩⟩,
        ⟨⟨false,126633380801⟩,⟨false,126989211525⟩⟩,
        ⟨⟨true,12832739205⟩,⟨true,12786063479⟩⟩, ⟨⟨false,1326507681⟩,⟨false,1332446237⟩⟩,
        ⟨⟨true,140521238⟩,⟨true,139778352⟩⟩, ⟨⟨false,14933765⟩,⟨false,15026108⟩⟩,
        ⟨⟨true,1622806⟩,⟨true,1610967⟩⟩, ⟨⟨false,175097⟩,⟨false,177067⟩⟩,
        ⟨⟨true,19675⟩,⟨true,18890⟩⟩, ⟨⟨false,1876⟩,⟨false,2534⟩⟩, ⟨⟨true,559⟩,⟨false,76⟩⟩], [
        ⟨⟨false,14572338767404⟩,⟨false,14586630654467⟩⟩,
        ⟨⟨true,1300578495012⟩,⟨true,1298028352179⟩⟩,
        ⟨⟨false,127299532288⟩,⟨false,127656286620⟩⟩,
        ⟨⟨true,12903095329⟩,⟨true,12856261826⟩⟩, ⟨⟨false,1334008047⟩,⟨false,1339969856⟩⟩,
        ⟨⟨true,141333697⟩,⟨true,140587608⟩⟩, ⟨⟨false,15021832⟩,⟨false,15114593⟩⟩,
        ⟨⟨true,1632515⟩,⟨true,1620615⟩⟩, ⟨⟨false,176161⟩,⟨false,178141⟩⟩,
        ⟨⟨true,19795⟩,⟨true,19008⟩⟩, ⟨⟨false,1887⟩,⟨false,2543⟩⟩, ⟨⟨true,561⟩,⟨false,75⟩⟩,
        ⟨⟨true,196⟩,⟨false,435⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14579128362734⟩,⟨false,14593427023450⟩⟩, [
        ⟨⟨false,14515521057524⟩,⟨false,14529844880993⟩⟩,
        ⟨⟨true,1293602822850⟩,⟨true,1291054966007⟩⟩,
        ⟨⟨false,126678503337⟩,⟨false,127034456456⟩⟩,
        ⟨⟨true,12829038540⟩,⟨true,12782349334⟩⟩, ⟨⟨false,1326812063⟩,⟨false,1332752030⟩⟩,
        ⟨⟨true,140496151⟩,⟨true,139753080⟩⟩, ⟨⟨false,14935819⟩,⟨false,15028223⟩⟩,
        ⟨⟨true,1622658⟩,⟨true,1610770⟩⟩, ⟨⟨false,175087⟩,⟨false,177105⟩⟩,
        ⟨⟨true,19691⟩,⟨true,18858⟩⟩, ⟨⟨false,1860⟩,⟨false,2566⟩⟩, ⟨⟨true,575⟩,⟨false,108⟩⟩], [
        ⟨⟨false,14579128362734⟩,⟨false,14593427023450⟩⟩,
        ⟨⟨true,1300024858947⟩,⟨true,1297473704069⟩⟩,
        ⟨⟨false,127344807557⟩,⟨false,127701684424⟩⟩,
        ⟨⟨true,12899382063⟩,⟨true,12852535063⟩⟩, ⟨⟨false,1334313471⟩,⟨false,1340276695⟩⟩,
        ⟨⟨true,141308525⟩,⟨true,140562249⟩⟩, ⟨⟨false,15023893⟩,⟨false,15116714⟩⟩,
        ⟨⟨true,1632366⟩,⟨true,1620415⟩⟩, ⟨⟨false,176151⟩,⟨false,178179⟩⟩,
        ⟨⟨true,19811⟩,⟨true,18976⟩⟩, ⟨⟨false,1871⟩,⟨false,2575⟩⟩, ⟨⟨true,577⟩,⟨false,107⟩⟩,
        ⟨⟨true,212⟩,⟨false,467⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14582938636309⟩,⟨false,14597241789567⟩⟩, [
        ⟨⟨false,14519313384308⟩,⟨false,14533641709472⟩⟩,
        ⟨⟨true,1293234992314⟩,⟨true,1290686426472⟩⟩,
        ⟨⟨false,126714254507⟩,⟨false,127070303645⟩⟩,
        ⟨⟨true,12825556569⟩,⟨true,12778855133⟩⟩, ⟨⟨false,1327151885⟩,⟨false,1333093349⟩⟩,
        ⟨⟨true,140462936⟩,⟨true,139719650⟩⟩, ⟨⟨false,14939054⟩,⟨false,15031524⟩⟩,
        ⟨⟨true,1622362⟩,⟨true,1610423⟩⟩, ⟨⟨false,175094⟩,⟨false,177161⟩⟩,
        ⟨⟨true,19707⟩,⟨true,18826⟩⟩, ⟨⟨false,1844⟩,⟨false,2598⟩⟩, ⟨⟨true,591⟩,⟨false,140⟩⟩], [
        ⟨⟨false,14582938636309⟩,⟨false,14597241789567⟩⟩,
        ⟨⟨true,1299655280424⟩,⟨true,1297103416098⟩⟩,
        ⟨⟨false,127380729328⟩,⟨false,127737702397⟩⟩,
        ⟨⟨true,12895883408⟩,⟨true,12849024144⟩⟩, ⟨⟨false,1334654930⟩,⟨false,1340619654⟩⟩,
        ⟨⟨true,141275151⟩,⟨true,140528657⟩⟩, ⟨⟨false,15027142⟩,⟨false,15120031⟩⟩,
        ⟨⟨true,1632067⟩,⟨true,1620067⟩⟩, ⟨⟨false,176158⟩,⟨false,178235⟩⟩,
        ⟨⟨true,19827⟩,⟨true,18944⟩⟩, ⟨⟨false,1855⟩,⟨false,2607⟩⟩, ⟨⟨true,593⟩,⟨false,139⟩⟩,
        ⟨⟨true,228⟩,⟨false,499⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14585058056518⟩,⟨false,14599364102907⟩⟩, [
        ⟨⟨false,14521419388624⟩,⟨false,14535750609220⟩⟩,
        ⟨⟨true,1292998014762⟩,⟨true,1290448962869⟩⟩,
        ⟨⟨false,126740961858⟩,⟨false,127097084191⟩⟩,
        ⟨⟨true,12822541994⟩,⟨true,12775830089⟩⟩, ⟨⟨false,1327492670⟩,⟨false,1333435603⟩⟩,
        ⟨⟨true,140424371⟩,⟨true,139680847⟩⟩, ⟨⟨false,14943407⟩,⟨false,15035949⟩⟩,
        ⟨⟨true,1621889⟩,⟨true,1609899⟩⟩, ⟨⟨false,175127⟩,⟨false,177242⟩⟩,
        ⟨⟨true,19723⟩,⟨true,18794⟩⟩, ⟨⟨false,1828⟩,⟨false,2630⟩⟩, ⟨⟨true,607⟩,⟨false,172⟩⟩], [
        ⟨⟨false,14585058056518⟩,⟨false,14599364102907⟩⟩,
        ⟨⟨true,1299416788524⟩,⟨true,1296864437344⟩⟩,
        ⟨⟨false,127407607879⟩,⟨false,127764654358⟩⟩,
        ⟨⟨true,12892849449⟩,⟨true,12845979676⟩⟩, ⟨⟨false,1334997916⟩,⟨false,1340964112⟩⟩,
        ⟨⟨true,141236337⟩,⟨true,140489604⟩⟩, ⟨⟨false,15031523⟩,⟨false,15124484⟩⟩,
        ⟨⟨true,1631591⟩,⟨true,1619539⟩⟩, ⟨⟨false,176191⟩,⟨false,178316⟩⟩,
        ⟨⟨true,19843⟩,⟨true,18912⟩⟩, ⟨⟨false,1839⟩,⟨false,2639⟩⟩, ⟨⟨true,609⟩,⟨false,171⟩⟩,
        ⟨⟨true,244⟩,⟨false,531⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,412316860416⟩,⟨true,402499792311⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,412316860416⟩,⟨true,402499792311⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z35B0
