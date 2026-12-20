import Discharge.CalEarly.P3Z70D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z70B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z70D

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

private def midA : Iv := ⟨⟨false,22621694761868⟩,⟨false,22623732587781⟩⟩
private def halfA : Iv := ⟨⟨false,4013133084853⟩,⟨false,4013196261756⟩⟩
private def midB : Iv := ⟨⟨false,30703441537568⟩,⟨false,30704492038977⟩⟩
private def halfB : Iv := ⟨⟨false,4067563189439⟩,⟨false,4068613690848⟩⟩
private def midDiff : Iv := ⟨⟨true,8081746775704⟩,⟨true,8080759451194⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139070704217⟩,⟨true,4139016190775⟩⟩,
    ⟨⟨false,132019313886⟩,⟨false,132020236258⟩⟩, ⟨⟨false,1176930902⟩,⟨false,1177021722⟩⟩,
    ⟨⟨true,13616717⟩,⟨true,13616591⟩⟩, ⟨⟨true,1045127⟩,⟨true,1045034⟩⟩,
    ⟨⟨false,10917⟩,⟨false,10921⟩⟩, ⟨⟨false,1356⟩,⟨false,1360⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139017148880⟩,⟨false,4139069781987⟩⟩,
    ⟨⟨false,129191437512⟩,⟨false,129227434950⟩⟩, ⟨⟨false,1407204035⟩,⟨false,1407872189⟩⟩,
    ⟨⟨true,11534537⟩,⟨true,11522090⟩⟩, ⟨⟨true,1217567⟩,⟨true,1216315⟩⟩,
    ⟨⟨false,4491⟩,⟨false,4514⟩⟩, ⟨⟨false,1796⟩,⟨false,1804⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1823937943383⟩,⟨false,1824537386857⟩⟩, [
        ⟨⟨false,1812483892484⟩,⟨false,1813089116070⟩⟩,
        ⟨⟨true,203376999260⟩,⟨true,203212238232⟩⟩,
        ⟨⟨false,22815093382⟩,⟨false,22844703073⟩⟩, ⟨⟨true,2569598703⟩,⟨true,2564994249⟩⟩,
        ⟨⟨false,288759599⟩,⟨false,289424572⟩⟩, ⟨⟨true,32642939⟩,⟨true,32551087⟩⟩,
        ⟨⟨false,3674217⟩,⟨false,3686555⟩⟩, ⟨⟨true,416902⟩,⟨true,415253⟩⟩,
        ⟨⟨false,46978⟩,⟨false,47218⟩⟩, ⟨⟨true,5376⟩,⟨true,5300⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1823937943383⟩,⟨false,1824537386857⟩⟩,
        ⟨⟨true,204664725865⟩,⟨true,204499973842⟩⟩,
        ⟨⟨false,22960064082⟩,⟨false,22989746365⟩⟩, ⟨⟨true,2585957642⟩,⟨true,2581336543⟩⟩,
        ⟨⟨false,290604264⟩,⟨false,291272092⟩⟩, ⟨⟨true,32851864⟩,⟨true,32759577⟩⟩,
        ⟨⟨false,3697808⟩,⟨false,3710213⟩⟩, ⟨⟨true,419585⟩,⟨true,417924⟩⟩,
        ⟨⟨false,47280⟩,⟨false,47524⟩⟩, ⟨⟨true,5409⟩,⟨true,5338⟩⟩,
        ⟨⟨false,582⟩,⟨false,636⟩⟩, ⟨⟨true,95⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3152406621767⟩,⟨false,3153392214464⟩⟩, [
        ⟨⟨false,3134622351930⟩,⟨false,3135617903332⟩⟩,
        ⟨⟨true,332524195367⟩,⟨true,332250711630⟩⟩,
        ⟨⟨false,35432095104⟩,⟨false,35479408707⟩⟩, ⟨⟨true,3807931490⟩,⟨true,3800883396⟩⟩,
        ⟨⟨false,410036869⟩,⟨false,411012915⟩⟩, ⟨⟨true,44602578⟩,⟨true,44472947⟩⟩,
        ⟨⟨false,4848184⟩,⟨false,4864994⟩⟩, ⟨⟨true,533232⟩,⟨true,531040⟩⟩,
        ⟨⟨false,58401⟩,⟨false,58739⟩⟩, ⟨⟨true,6540⟩,⟨true,6408⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3152406621767⟩,⟨false,3153392214464⟩⟩,
        ⟨⟨true,334431945810⟩,⟨true,334158523904⟩⟩,
        ⟨⟨false,35637914133⟩,⟨false,35685330924⟩⟩, ⟨⟨true,3830278630⟩,⟨true,3823207288⟩⟩,
        ⟨⟨false,412470562⟩,⟨false,413450482⟩⟩, ⟨⟨true,44869743⟩,⟨true,44739538⟩⟩,
        ⟨⟨false,4877516⟩,⟨false,4894411⟩⟩, ⟨⟨true,536484⟩,⟨true,534275⟩⟩,
        ⟨⟨false,58756⟩,⟨false,59101⟩⟩, ⟨⟨true,6577⟩,⟨true,6451⟩⟩,
        ⟨⟨false,671⟩,⟨false,773⟩⟩, ⟨⟨true,131⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4111981725256⟩,⟨false,4113209839447⟩⟩, [
        ⟨⟨false,4090884730935⟩,⟨false,4092125641662⟩⟩,
        ⟨⟨true,411973660651⟩,⟨true,411628755057⟩⟩,
        ⟨⟨false,42037996921⟩,⟨false,42095622216⟩⟩, ⟨⟨true,4360300265⟩,⟨true,4352017390⟩⟩,
        ⟨⟨false,456132257⟩,⟨false,457243771⟩⟩, ⟨⟨true,48481391⟩,⟨true,48337599⟩⟩,
        ⟨⟨false,5172954⟩,⟨false,5191224⟩⟩, ⟨⟨true,560748⟩,⟨true,558384⟩⟩,
        ⟨⟨false,60688⟩,⟨false,61087⟩⟩, ⟨⟨true,6761⟩,⟨true,6580⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4111981725256⟩,⟨false,4113209839447⟩⟩,
        ⟨⟨true,414157746980⟩,⟨true,413812951636⟩⟩,
        ⟨⟨false,42266932170⟩,⟨false,42324672767⟩⟩, ⟨⟨true,4384587906⟩,⟨true,4376279379⟩⟩,
        ⟨⟨false,458728827⟩,⟨false,459844540⟩⟩, ⟨⟨true,48762311⟩,⟨true,48617912⟩⟩,
        ⟨⟨false,5203443⟩,⟨false,5221805⟩⟩, ⟨⟨true,564096⟩,⟨true,561716⟩⟩,
        ⟨⟨false,61049⟩,⟨false,61455⟩⟩, ⟨⟨true,6800⟩,⟨true,6623⟩⟩,
        ⟨⟨false,663⟩,⟨false,814⟩⟩, ⟨⟨true,163⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4799355587281⟩,⟨false,4800731384713⟩⟩, [
        ⟨⟨false,4776646409907⟩,⟨false,4778036810932⟩⟩,
        ⟨⟨true,458891900353⟩,⟨true,458500154835⟩⟩,
        ⟨⟨false,45253815438⟩,⟨false,45317249888⟩⟩, ⟨⟨true,4582343741⟩,⟨true,4573476288⟩⟩,
        ⟨⟨false,471438731⟩,⟨false,472603832⟩⟩, ⟨⟨true,49547747⟩,⟨true,49399268⟩⟩,
        ⟨⟨false,5246829⟩,⟨false,5265523⟩⟩, ⟨⟨true,565962⟩,⟨true,563522⟩⟩,
        ⟨⟨false,61026⟩,⟨false,61476⟩⟩, ⟨⟨true,6810⟩,⟨true,6581⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4799355587281⟩,⟨false,4800731384713⟩⟩,
        ⟨⟨true,461186979601⟩,⟨true,460795375755⟩⟩,
        ⟨⟨false,45490424356⟩,⟨false,45553978556⟩⟩, ⟨⟨true,4607164423⟩,⟨true,4598270543⟩⟩,
        ⟨⟨false,474072348⟩,⟨false,475241733⟩⟩, ⟨⟨true,49831263⟩,⟨true,49682171⟩⟩,
        ⟨⟨false,5277500⟩,⟨false,5296290⟩⟩, ⟨⟨true,569323⟩,⟨true,566866⟩⟩,
        ⟨⟨false,61387⟩,⟨false,61844⟩⟩, ⟨⟨true,6849⟩,⟨true,6624⟩⟩,
        ⟨⟨false,647⟩,⟨false,846⟩⟩, ⟨⟨true,195⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5287663144099⟩,⟨false,5289125377550⟩⟩, [
        ⟨⟨false,5264246783010⟩,⟨false,5265724684215⟩⟩,
        ⟨⟨true,485068232929⟩,⟨true,484645749295⟩⟩,
        ⟨⟨false,46664511017⟩,⟨false,46731065039⟩⟩, ⟨⟨true,4659171409⟩,⟨true,4650052236⟩⟩,
        ⟨⟨false,475619757⟩,⟨false,476803297⟩⟩, ⟨⟨true,49778604⟩,⟨true,49628817⟩⟩,
        ⟨⟨false,5259483⟩,⟨false,5278296⟩⟩, ⟨⟨true,566694⟩,⟨true,564201⟩⟩,
        ⟨⟨false,61041⟩,⟨false,61539⟩⟩, ⟨⟨true,6842⟩,⟨true,6565⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5287663144099⟩,⟨false,5289125377550⟩⟩,
        ⟨⟨true,487401683820⟩,⟨true,486979357887⟩⟩,
        ⟨⟨false,46903215905⟩,⟨false,46969891156⟩⟩, ⟨⟨true,4684107391⟩,⟨true,4674961574⟩⟩,
        ⟨⟨false,478259729⟩,⟨false,479447568⟩⟩, ⟨⟨true,50062476⟩,⟨true,49912070⟩⟩,
        ⟨⟨false,5290176⟩,⟨false,5309085⟩⟩, ⟨⟨true,570055⟩,⟨true,567548⟩⟩,
        ⟨⟨false,61402⟩,⟨false,61907⟩⟩, ⟨⟨true,6881⟩,⟨true,6608⟩⟩,
        ⟨⟨false,631⟩,⟨false,878⟩⟩, ⟨⟨true,227⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5631680430299⟩,⟨false,5633190557249⟩⟩, [
        ⟨⟨false,5608001118733⟩,⟨false,5609527474972⟩⟩,
        ⟨⟨true,498434290245⟩,⟨true,497991559920⟩⟩,
        ⟨⟨false,47188864594⟩,⟨false,47256970644⟩⟩, ⟨⟨true,4680101495⟩,⟨true,4670889164⟩⟩,
        ⟨⟨false,476456644⟩,⟨false,477645277⟩⟩, ⟨⟨true,49812830⟩,⟨true,49662750⟩⟩,
        ⟨⟨false,5260851⟩,⟨false,5279721⟩⟩, ⟨⟨true,566777⟩,⟨true,564233⟩⟩,
        ⟨⟨false,61025⟩,⟨false,61571⟩⟩, ⟨⟨true,6874⟩,⟨true,6549⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5631680430299⟩,⟨false,5633190557249⟩⟩,
        ⟨⟨true,500778184052⟩,⟨true,500335617588⟩⟩,
        ⟨⟨false,47427989156⟩,⟨false,47496216869⟩⟩, ⟨⟨true,4705054547⟩,⟨true,4695815529⟩⟩,
        ⟨⟨false,479097313⟩,⟨false,480290249⟩⟩, ⟨⟨true,50096730⟩,⟨true,49946032⟩⟩,
        ⟨⟨false,5291544⟩,⟨false,5310511⟩⟩, ⟨⟨true,570138⟩,⟨true,567581⟩⟩,
        ⟨⟨false,61386⟩,⟨false,61939⟩⟩, ⟨⟨true,6913⟩,⟨true,6592⟩⟩,
        ⟨⟨false,615⟩,⟨false,910⟩⟩, ⟨⟨true,259⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5872035603427⟩,⟨false,5873570119747⟩⟩, [
        ⟨⟨false,5848284838428⟩,⟨false,5849835827413⟩⟩,
        ⟨⟨true,504204450481⟩,⟨true,503748291465⟩⟩,
        ⟨⟨false,47331171164⟩,⟨false,47399943740⟩⟩, ⟨⟨true,4683744526⟩,⟨true,4674506283⟩⟩,
        ⟨⟨false,476550808⟩,⟨false,477740395⟩⟩, ⟨⟨true,49815385⟩,⟨true,49665233⟩⟩,
        ⟨⟨false,5260894⟩,⟨false,5279813⟩⟩, ⟨⟨true,566809⟩,⟨true,564217⟩⟩,
        ⟨⟨false,61009⟩,⟨false,61603⟩⟩, ⟨⟨true,6906⟩,⟨true,6533⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5872035603427⟩,⟨false,5873570119747⟩⟩,
        ⟨⟨true,506550158929⟩,⟨true,506094165183⟩⟩,
        ⟨⟨false,47570343009⟩,⟨false,47639237341⟩⟩, ⟨⟨true,4708698841⟩,⟨true,4699433904⟩⟩,
        ⟨⟨false,479191511⟩,⟨false,480385401⟩⟩, ⟨⟨true,50099285⟩,⟨true,49948517⟩⟩,
        ⟨⟨false,5291587⟩,⟨false,5310603⟩⟩, ⟨⟨true,570170⟩,⟨true,567565⟩⟩,
        ⟨⟨false,61370⟩,⟨false,61971⟩⟩, ⟨⟨true,6945⟩,⟨true,6576⟩⟩,
        ⟨⟨false,599⟩,⟨false,942⟩⟩, ⟨⟨true,291⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6038573497774⟩,⟨false,6040118634738⟩⟩, [
        ⟨⟨false,6014814342187⟩,⟨false,6016376009321⟩⟩,
        ⟨⟨true,505716299323⟩,⟨true,505251146142⟩⟩,
        ⟨⟨false,47347800496⟩,⟨false,47416760462⟩⟩, ⟨⟨true,4683951630⟩,⟨true,4674709942⟩⟩,
        ⟨⟨false,476553432⟩,⟨false,477743118⟩⟩, ⟨⟨true,49815449⟩,⟨true,49665248⟩⟩,
        ⟨⟨false,5260878⟩,⟨false,5279845⟩⟩, ⟨⟨true,566841⟩,⟨true,564201⟩⟩,
        ⟨⟨false,60993⟩,⟨false,61635⟩⟩, ⟨⟨true,6938⟩,⟨true,6517⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6038573497774⟩,⟨false,6040118634738⟩⟩,
        ⟨⟨true,508062110465⟩,⟨true,507597122553⟩⟩,
        ⟨⟨false,47586973668⟩,⟨false,47656055404⟩⟩, ⟨⟨true,4708905964⟩,⟨true,4699637578⟩⟩,
        ⟨⟨false,479194135⟩,⟨false,480388124⟩⟩, ⟨⟨true,50099349⟩,⟨true,49948532⟩⟩,
        ⟨⟨false,5291571⟩,⟨false,5310635⟩⟩, ⟨⟨true,570202⟩,⟨true,567549⟩⟩,
        ⟨⟨false,61354⟩,⟨false,62003⟩⟩, ⟨⟨true,6977⟩,⟨true,6560⟩⟩,
        ⟨⟨false,583⟩,⟨false,974⟩⟩, ⟨⟨true,323⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6153006411220⟩,⟨false,6154558803862⟩⟩, [
        ⟨⟨false,6129244148644⟩,⟨false,6130813100187⟩⟩,
        ⟨⟨true,505038522758⟩,⟨true,504567261365⟩⟩,
        ⟨⟨false,47353944684⟩,⟨false,47422986455⟩⟩, ⟨⟨true,4683888819⟩,⟨true,4674645895⟩⟩,
        ⟨⟨false,476554101⟩,⟨false,477743849⟩⟩, ⟨⟨true,49815462⟩,⟨true,49665213⟩⟩,
        ⟨⟨false,5260862⟩,⟨false,5279877⟩⟩, ⟨⟨true,566858⟩,⟨true,564170⟩⟩,
        ⟨⟨false,60977⟩,⟨false,61667⟩⟩, ⟨⟨true,6955⟩,⟨true,6486⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6153006411220⟩,⟨false,6154558803862⟩⟩,
        ⟨⟨true,507384302042⟩,⟨true,506913206204⟩⟩,
        ⟨⟨false,47593118208⟩,⟨false,47662281748⟩⟩, ⟨⟨true,4708843148⟩,⟨true,4699573527⟩⟩,
        ⟨⟨false,479194804⟩,⟨false,480388855⟩⟩, ⟨⟨true,50099362⟩,⟨true,49948497⟩⟩,
        ⟨⟨false,5291555⟩,⟨false,5310667⟩⟩, ⟨⟨true,570219⟩,⟨true,567518⟩⟩,
        ⟨⟨false,61338⟩,⟨false,62035⟩⟩, ⟨⟨true,6994⟩,⟨true,6529⟩⟩,
        ⟨⟨false,567⟩,⟨false,1006⟩⟩, ⟨⟨true,340⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6230983320838⟩,⟨false,6232543939102⟩⟩, [
        ⟨⟨false,6207203063304⟩,⟨false,6208780320973⟩⟩,
        ⟨⟨true,503402064226⟩,⟨true,502926590961⟩⟩,
        ⟨⟨false,47389765242⟩,⟨false,47458975108⟩⟩, ⟨⟨true,4683074622⟩,⟨true,4673825833⟩⟩,
        ⟨⟨false,476573218⟩,⟨false,477763179⟩⟩, ⟨⟨true,49815022⟩,⟨true,49664721⟩⟩,
        ⟨⟨false,5260852⟩,⟨false,5279915⟩⟩, ⟨⟨true,566874⟩,⟨true,564138⟩⟩,
        ⟨⟨false,60961⟩,⟨false,61699⟩⟩, ⟨⟨true,6971⟩,⟨true,6454⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6230983320838⟩,⟨false,6232543939102⟩⟩,
        ⟨⟨true,505747434358⟩,⟨true,505272127709⟩⟩,
        ⟨⟨false,47628948381⟩,⟨false,47698280011⟩⟩, ⟨⟨true,4708028717⟩,⟨true,4698753232⟩⟩,
        ⟨⟨false,479213926⟩,⟨false,480408189⟩⟩, ⟨⟨true,50098922⟩,⟨true,49948005⟩⟩,
        ⟨⟨false,5291545⟩,⟨false,5310705⟩⟩, ⟨⟨true,570235⟩,⟨true,567486⟩⟩,
        ⟨⟨false,61322⟩,⟨false,62067⟩⟩, ⟨⟨true,7010⟩,⟨true,6497⟩⟩,
        ⟨⟨false,551⟩,⟨false,1038⟩⟩, ⟨⟨true,356⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6283678078432⟩,⟨false,6285246489247⟩⟩, [
        ⟨⟨false,6259862849515⟩,⟨false,6261447993316⟩⟩,
        ⟨⟨true,501499691413⟩,⟨true,501021277341⟩⟩,
        ⟨⟨false,47459489205⟩,⟨false,47528900573⟩⟩, ⟨⟨true,4680483050⟩,⟨true,4671223275⟩⟩,
        ⟨⟨false,476670824⟩,⟨false,477861380⟩⟩, ⟨⟨true,49811320⟩,⟨true,49660948⟩⟩,
        ⟨⟨false,5260973⟩,⟨false,5280084⟩⟩, ⟨⟨true,566890⟩,⟨true,564106⟩⟩,
        ⟨⟨false,60945⟩,⟨false,61731⟩⟩, ⟨⟨true,6987⟩,⟨true,6422⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6283678078432⟩,⟨false,6285246489247⟩⟩,
        ⟨⟨true,503843761690⟩,⟨true,503365515949⟩⟩,
        ⟨⟨false,47698721314⟩,⟨false,47768254444⟩⟩, ⟨⟨true,4705435280⟩,⟨true,4696148800⟩⟩,
        ⟨⟨false,479311604⟩,⟨false,480506464⟩⟩, ⟨⟨true,50095216⟩,⟨true,49944228⟩⟩,
        ⟨⟨false,5291666⟩,⟨false,5310874⟩⟩, ⟨⟨true,570251⟩,⟨true,567454⟩⟩,
        ⟨⟨false,61306⟩,⟨false,62099⟩⟩, ⟨⟨true,7026⟩,⟨true,6465⟩⟩,
        ⟨⟨false,535⟩,⟨false,1070⟩⟩, ⟨⟨true,372⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6318992746594⟩,⟨false,6320567887840⟩⟩, [
        ⟨⟨false,6295130602990⟩,⟨false,6296722563609⟩⟩,
        ⟨⟨true,499689549450⟩,⟨true,499209059773⟩⟩,
        ⟨⟨false,47553068371⟩,⟨false,47622679341⟩⟩, ⟨⟨true,4675610379⟩,⟨true,4666335682⟩⟩,
        ⟨⟨false,476926313⟩,⟨false,478117930⟩⟩, ⟨⟨true,49797853⟩,⟨true,49647368⟩⟩,
        ⟨⟨false,5261668⟩,⟨false,5280829⟩⟩, ⟨⟨true,566875⟩,⟨true,564043⟩⟩,
        ⟨⟨false,60929⟩,⟨false,61763⟩⟩, ⟨⟨true,7003⟩,⟨true,6390⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6318992746594⟩,⟨false,6320567887840⟩⟩,
        ⟨⟨true,502031176978⟩,⟨true,501550857620⟩⟩,
        ⟨⟨false,47792428577⟩,⟨false,47862161313⟩⟩, ⟨⟨true,4700555848⟩,⟨true,4691254437⟩⟩,
        ⟨⟨false,479567454⟩,⟨false,480763376⟩⟩, ⟨⟨true,50081730⟩,⟨true,49930628⟩⟩,
        ⟨⟨false,5292362⟩,⟨false,5311619⟩⟩, ⟨⟨true,570236⟩,⟨true,567391⟩⟩,
        ⟨⟨false,61290⟩,⟨false,62131⟩⟩, ⟨⟨true,7042⟩,⟨true,6433⟩⟩,
        ⟨⟨false,519⟩,⟨false,1102⟩⟩, ⟨⟨true,388⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6342463615863⟩,⟨false,6344044239875⟩⟩, [
        ⟨⟨false,6318549186433⟩,⟨false,6320146700508⟩⟩,
        ⟨⟨true,498130094164⟩,⟨true,497648127562⟩⟩,
        ⟨⟨false,47657361026⟩,⟨false,47727151802⟩⟩, ⟨⟨true,4668605212⟩,⟨true,4659313230⟩⟩,
        ⟨⟨false,477398848⟩,⟨false,478592006⟩⟩, ⟨⟨true,49765866⟩,⟨true,49615205⟩⟩,
        ⟨⟨false,5263821⟩,⟨false,5283041⟩⟩, ⟨⟨true,566751⟩,⟨true,563869⟩⟩,
        ⟨⟨false,60915⟩,⟨false,61797⟩⟩, ⟨⟨true,7019⟩,⟨true,6358⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6342463615863⟩,⟨false,6344044239875⟩⟩,
        ⟨⟨true,500468209837⟩,⟨true,499986415439⟩⟩,
        ⟨⟨false,47896958143⟩,⟨false,47966870711⟩⟩, ⟨⟨true,4693534633⟩,⟨true,4684215926⟩⟩,
        ⟨⟨false,480041079⟩,⟨false,481238545⟩⟩, ⟨⟨true,50049667⟩,⟨true,49898393⟩⟩,
        ⟨⟨false,5294520⟩,⟨false,5313835⟩⟩, ⟨⟨true,570112⟩,⟨true,567216⟩⟩,
        ⟨⟨false,61276⟩,⟨false,62165⟩⟩, ⟨⟨true,7058⟩,⟨true,6401⟩⟩,
        ⟨⟨false,503⟩,⟨false,1134⟩⟩, ⟨⟨true,404⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6357933588457⟩,⟨false,6359518496478⟩⟩, [
        ⟨⟨false,6333967124813⟩,⟨false,6335568976111⟩⟩,
        ⟨⟨true,496867071079⟩,⟨true,496384037951⟩⟩,
        ⟨⟨false,47761122595⟩,⟨false,47831066604⟩⟩, ⟨⟨true,4660056133⟩,⟨true,4650746243⟩⟩,
        ⟨⟨false,478105243⟩,⟨false,479300327⟩⟩, ⟨⟨true,49707354⟩,⟨true,49556450⟩⟩,
        ⟨⟨false,5268662⟩,⟨false,5287948⟩⟩, ⟨⟨true,566370⟩,⟨true,563436⟩⟩,
        ⟨⟨false,60925⟩,⟨false,61855⟩⟩, ⟨⟨true,7035⟩,⟨true,6326⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6357933588457⟩,⟨false,6359518496478⟩⟩,
        ⟨⟨true,499200899523⟩,⟨true,498718040352⟩⟩,
        ⟨⟨false,48001073957⟩,⟨false,48071139843⟩⟩, ⟨⟨true,4684956198⟩,⟨true,4675619560⟩⟩,
        ⟨⟨false,480749916⟩,⟨false,481949310⟩⟩, ⟨⟨true,49990950⟩,⟨true,49839437⟩⟩,
        ⟨⟨false,5299378⟩,⟨false,5318759⟩⟩, ⟨⟨true,569729⟩,⟨true,566782⟩⟩,
        ⟨⟨false,61286⟩,⟨false,62223⟩⟩, ⟨⟨true,7074⟩,⟨true,6369⟩⟩,
        ⟨⟨false,487⟩,⟨false,1166⟩⟩, ⟨⟨true,420⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6368045569307⟩,⟨false,6369633718830⟩⟩, [
        ⟨⟨false,6344031193722⟩,⟨false,6345636323950⟩⟩,
        ⟨⟨true,495887733937⟩,⟨true,495403917370⟩⟩,
        ⟨⟨false,47856617069⟩,⟨false,47926686983⟩⟩, ⟨⟨true,4650725326⟩,⟨true,4641398181⟩⟩,
        ⟨⟨false,479018844⟩,⟨false,480216100⟩⟩, ⟨⟨true,49617738⟩,⟨true,49466530⟩⟩,
        ⟨⟨false,5277451⟩,⟨false,5296814⟩⟩, ⟨⟨true,565524⟩,⟨true,562540⟩⟩,
        ⟨⟨false,60986⟩,⟨false,61964⟩⟩, ⟨⟨true,7051⟩,⟨true,6294⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6368045569307⟩,⟨false,6369633718830⟩⟩,
        ⟨⟨true,498216880782⟩,⟨true,497733239464⟩⟩,
        ⟨⟨false,48097026815⟩,⟨false,48167218735⟩⟩, ⟨⟨true,4675580417⟩,⟨true,4666226486⟩⟩,
        ⟨⟨false,481667935⟩,⟨false,482869511⟩⟩, ⟨⟨true,49900897⟩,⟨true,49749081⟩⟩,
        ⟨⟨false,5308210⟩,⟨false,5327668⟩⟩, ⟨⟨true,568880⟩,⟨true,565883⟩⟩,
        ⟨⟨false,61347⟩,⟨false,62333⟩⟩, ⟨⟨true,7090⟩,⟨true,6337⟩⟩,
        ⟨⟨false,471⟩,⟨false,1198⟩⟩, ⟨⟨true,436⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6374600517385⟩,⟨false,6376191056240⟩⟩, [
        ⟨⟨false,6350544496724⟩,⟨false,6352152040954⟩⟩,
        ⟨⟨true,495153269064⟩,⟨true,494668879458⟩⟩,
        ⟨⟨false,47939565662⟩,⟨false,48009736217⟩⟩, ⟨⟨true,4641342917⟩,⟨true,4632000023⟩⟩,
        ⟨⟨false,480081736⟩,⟨false,481281292⟩⟩, ⟨⟨true,49497159⟩,⟨true,49345597⟩⟩,
        ⟨⟨false,5291134⟩,⟨false,5310584⟩⟩, ⟨⟨true,563989⟩,⟨true,560952⟩⟩,
        ⟨⟨false,61140⟩,⟨false,62166⟩⟩, ⟨⟨true,7055⟩,⟨true,6250⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6374600517385⟩,⟨false,6376191056240⟩⟩,
        ⟨⟨true,497477705263⟩,⟨true,496993491660⟩⟩,
        ⟨⟨false,48180509059⟩,⟨false,48250801800⟩⟩, ⟨⟨true,4666137460⟩,⟨true,4656767733⟩⟩,
        ⟨⟨false,482737710⟩,⟨false,483941592⟩⟩, ⟨⟨true,49779536⟩,⟨true,49627362⟩⟩,
        ⟨⟨false,5321979⟩,⟨false,5341528⟩⟩, ⟨⟨true,567335⟩,⟨true,564281⟩⟩,
        ⟨⟨false,61501⟩,⟨false,62537⟩⟩, ⟨⟨true,7094⟩,⟨true,6292⟩⟩,
        ⟨⟨false,455⟩,⟨false,1230⟩⟩, ⟨⟨true,452⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5242621346276⟩,⟨false,5248935505304⟩⟩, [
        ⟨⟨false,5211110571266⟩,⟨false,5217429427051⟩⟩,
        ⟨⟨true,572534986750⟩,⟨true,571406042147⟩⟩,
        ⟨⟨false,62740004297⟩,⟨false,62912507798⟩⟩, ⟨⟨true,6922384234⟩,⟨true,6898006664⟩⟩,
        ⟨⟨false,759408309⟩,⟨false,762696082⟩⟩, ⟨⟨true,84142820⟩,⟨true,83712866⟩⟩,
        ⟨⟨false,9239860⟩,⟨false,9294903⟩⟩, ⟨⟨true,1028091⟩,⟨true,1021130⟩⟩,
        ⟨⟨false,112974⟩,⟨false,113873⟩⟩, ⟨⟨true,12644⟩,⟨true,12497⟩⟩,
        ⟨⟨false,1364⟩,⟨false,1427⟩⟩, ⟨⟨true,184⟩,⟨true,128⟩⟩], [
        ⟨⟨false,5242621346276⟩,⟨false,5248935505304⟩⟩,
        ⟨⟨true,576001689964⟩,⟨true,574870549699⟩⟩,
        ⟨⟨false,63121418305⟩,⟨false,63294466130⟩⟩, ⟨⟨true,6964523299⟩,⟨true,6940051919⟩⟩,
        ⟨⟨false,764049128⟩,⟨false,767351036⟩⟩, ⟨⟨true,84657691⟩,⟨true,84225751⟩⟩,
        ⟨⟨false,9296612⟩,⟨false,9351923⟩⟩, ⟨⟨true,1034413⟩,⟨true,1027417⟩⟩,
        ⟨⟨false,113672⟩,⟨false,114573⟩⟩, ⟨⟨true,12724⟩,⟨true,12575⟩⟩,
        ⟨⟨false,1372⟩,⟨false,1435⟩⟩, ⟨⟨true,185⟩,⟨true,128⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8564427494139⟩,⟨false,8574248919750⟩⟩, [
        ⟨⟨false,8517738193215⟩,⟨false,8527570429310⟩⟩,
        ⟨⟨true,889063692723⟩,⟨true,887336474578⟩⟩,
        ⟨⟨false,92979666501⟩,⟨false,93234985305⟩⟩, ⟨⟨true,9832375549⟩,⟨true,9797566722⟩⟩,
        ⟨⟨false,1037921580⟩,⟨false,1042454481⟩⟩, ⟨⟨true,111084634⟩,⟨true,110511069⟩⟩,
        ⟨⟨false,11822687⟩,⟨false,11893933⟩⟩, ⟨⟨true,1279247⟩,⟨true,1270461⟩⟩,
        ⟨⟨false,137066⟩,⟨false,138197⟩⟩, ⟨⟨true,15026⟩,⟨true,14809⟩⟩,
        ⟨⟨false,1565⟩,⟨false,1681⟩⟩, ⟨⟨true,232⟩,⟨true,124⟩⟩], [
        ⟨⟨false,8564427494139⟩,⟨false,8574248919750⟩⟩,
        ⟨⟨true,893986476531⟩,⟨true,892256401097⟩⟩,
        ⟨⟨false,93500879854⟩,⟨false,93756928308⟩⟩, ⟨⟨true,9887995781⟩,⟨true,9853063409⟩⟩,
        ⟨⟨false,1043858876⟩,⟨false,1048409942⟩⟩, ⟨⟨true,111725173⟩,⟨true,111149115⟩⟩,
        ⟨⟨false,11891541⟩,⟨false,11963117⟩⟩, ⟨⟨true,1286749⟩,⟨true,1277921⟩⟩,
        ⟨⟨false,137878⟩,⟨false,139013⟩⟩, ⟨⟨true,15113⟩,⟨true,14896⟩⟩,
        ⟨⟨false,1574⟩,⟨false,1692⟩⟩, ⟨⟨true,233⟩,⟨true,124⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10651256845865⟩,⟨false,10662971740939⟩⟩, [
        ⟨⟨false,10597643565143⟩,⟨false,10609374090416⟩⟩,
        ⟨⟨true,1058586208902⟩,⟨true,1056547998811⟩⟩,
        ⟨⟨false,106780422116⟩,⟨false,107074129347⟩⟩,
        ⟨⟨true,10964953702⟩,⟨true,10925920193⟩⟩, ⟨⟨false,1130399239⟩,⟨false,1135369180⟩⟩,
        ⟨⟨true,118725390⟩,⟨true,118108288⟩⟩, ⟨⟨false,12448242⟩,⟨false,12523741⟩⟩,
        ⟨⟨true,1331292⟩,⟨true,1322071⟩⟩, ⟨⟨false,141315⟩,⟨false,142526⟩⟩,
        ⟨⟨true,15409⟩,⟨true,15136⟩⟩, ⟨⟨false,1569⟩,⟨false,1734⟩⟩, ⟨⟨true,264⟩,⟨true,108⟩⟩], [
        ⟨⟨false,10651256845865⟩,⟨false,10662971740939⟩⟩,
        ⟨⟨true,1064075253425⟩,⟨true,1062034035652⟩⟩,
        ⟨⟨false,107348033108⟩,⟨false,107642527781⟩⟩,
        ⟨⟨true,11024394178⟩,⟨true,10985228571⟩⟩, ⟨⟨false,1136650401⟩,⟨false,1141639530⟩⟩,
        ⟨⟨true,119391945⟩,⟨true,118772237⟩⟩, ⟨⟨false,12519238⟩,⟨false,12595078⟩⟩,
        ⟨⟨true,1338972⟩,⟨true,1329709⟩⟩, ⟨⟨false,142140⟩,⟨false,143359⟩⟩,
        ⟨⟨true,15496⟩,⟨true,15225⟩⟩, ⟨⟨false,1578⟩,⟨false,1745⟩⟩, ⟨⟨true,265⟩,⟨true,108⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11951086517121⟩,⟨false,11963787884542⟩⟩, [
        ⟨⟨false,11894534996820⟩,⟨false,11907255107155⟩⟩,
        ⟨⟨true,1145745836652⟩,⟨true,1143548591456⟩⟩,
        ⟨⟨false,112638507320⟩,⟨false,112949315487⟩⟩,
        ⟨⟨true,11362437298⟩,⟨true,11321805565⟩⟩, ⟨⟨false,1157247918⟩,⟨false,1162357016⟩⟩,
        ⟨⟨true,120564156⟩,⟨true,119935409⟩⟩, ⟨⟨false,12572982⟩,⟨false,12649458⟩⟩,
        ⟨⟨true,1339930⟩,⟨true,1330597⟩⟩, ⟨⟨false,141879⟩,⟨false,143143⟩⟩,
        ⟨⟨true,15475⟩,⟨true,15151⟩⟩, ⟨⟨false,1553⟩,⟨false,1766⟩⟩, ⟨⟨true,296⟩,⟨true,92⟩⟩], [
        ⟨⟨false,11951086517121⟩,⟨false,11963787884542⟩⟩,
        ⟨⟨true,1151433458303⟩,⟨true,1149233193582⟩⟩,
        ⟨⟨false,113219584960⟩,⟨false,113531196789⟩⟩,
        ⟨⟨true,11422796403⟩,⟨true,11382030394⟩⟩, ⟨⟨false,1163561654⟩,⟨false,1168690166⟩⟩,
        ⟨⟨true,121235017⟩,⟨true,120603644⟩⟩, ⟨⟨false,12644273⟩,⟨false,12721091⟩⟩,
        ⟨⟨true,1347631⟩,⟨true,1338254⟩⟩, ⟨⟨false,142705⟩,⟨false,143979⟩⟩,
        ⟨⟨true,15562⟩,⟨true,15240⟩⟩, ⟨⟨false,1562⟩,⟨false,1777⟩⟩, ⟨⟨true,297⟩,⟨true,92⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12753822652114⟩,⟨false,12767014150810⟩⟩, [
        ⟨⟨false,12696146417259⟩,⟨false,12709358386325⟩⟩,
        ⟨⟨true,1188095445748⟩,⟨true,1185818074731⟩⟩,
        ⟨⟨false,114880991348⟩,⟨false,115199015218⟩⟩,
        ⟨⟨true,11482656268⟩,⟨true,11441476368⟩⟩, ⟨⟨false,1163670440⟩,⟨false,1168818006⟩⟩,
        ⟨⟨true,120913306⟩,⟨true,120281950⟩⟩, ⟨⟨false,12591763⟩,⟨false,12668439⟩⟩,
        ⟨⟨true,1340988⟩,⟨true,1331599⟩⟩, ⟨⟨false,141911⟩,⟨false,143224⟩⟩,
        ⟨⟨true,15507⟩,⟨true,15135⟩⟩, ⟨⟨false,1537⟩,⟨false,1798⟩⟩, ⟨⟨true,328⟩,⟨true,76⟩⟩], [
        ⟨⟨false,12753822652114⟩,⟨false,12767014150810⟩⟩,
        ⟨⟨true,1193843078224⟩,⟨true,1191562697678⟩⟩,
        ⟨⟨false,115465290220⟩,⟨false,115784121746⟩⟩,
        ⟨⟨true,11543189657⟩,⟨true,11501875016⟩⟩, ⟨⟨false,1169993602⟩,⟨false,1175160623⟩⟩,
        ⟨⟨true,121584682⟩,⟨true,120950700⟩⟩, ⟨⟨false,12663078⟩,⟨false,12740100⟩⟩,
        ⟨⟨true,1348689⟩,⟨true,1339256⟩⟩, ⟨⟨false,142737⟩,⟨false,144060⟩⟩,
        ⟨⟨true,15594⟩,⟨true,15224⟩⟩, ⟨⟨false,1546⟩,⟨false,1809⟩⟩, ⟨⟨true,329⟩,⟨true,76⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13245348131593⟩,⟨false,13258766861180⟩⟩, [
        ⟨⟨false,13187306274618⟩,⟨false,13200746294839⟩⟩,
        ⟨⟨true,1206944826761⟩,⟨true,1204627423192⟩⟩,
        ⟨⟨false,115609725830⟩,⟨false,115930562407⟩⟩,
        ⟨⟨true,11511363702⟩,⟨true,11470022235⟩⟩, ⟨⟨false,1164800194⟩,⟨false,1169956295⟩⟩,
        ⟨⟨true,120958889⟩,⟨true,120327074⟩⟩, ⟨⟨false,12593559⟩,⟨false,12670301⟩⟩,
        ⟨⟨true,1341088⟩,⟨true,1331649⟩⟩, ⟨⟨false,141895⟩,⟨false,143256⟩⟩,
        ⟨⟨true,15539⟩,⟨true,15119⟩⟩, ⟨⟨false,1521⟩,⟨false,1830⟩⟩, ⟨⟨true,360⟩,⟨true,60⟩⟩], [
        ⟨⟨false,13245348131593⟩,⟨false,13258766861180⟩⟩,
        ⟨⟨true,1212706775202⟩,⟨true,1210386368087⟩⟩,
        ⟨⟨false,116194591522⟩,⟨false,116516236590⟩⟩,
        ⟨⟨true,11571919818⟩,⟨true,11530443532⟩⟩, ⟨⟨false,1171124265⟩,⟨false,1176299833⟩⟩,
        ⟨⟨true,121630307⟩,⟨true,120995862⟩⟩, ⟨⟨false,12664877⟩,⟨false,12741963⟩⟩,
        ⟨⟨true,1348789⟩,⟨true,1339306⟩⟩, ⟨⟨false,142721⟩,⟨false,144092⟩⟩,
        ⟨⟨true,15626⟩,⟨true,15208⟩⟩, ⟨⟨false,1530⟩,⟨false,1841⟩⟩, ⟨⟨true,361⟩,⟨true,60⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13543753143164⟩,⟨false,13557265598378⟩⟩, [
        ⟨⟨false,13485623950859⟩,⟨false,13499158006348⟩⟩,
        ⟨⟨true,1214058807063⟩,⟨true,1211721324353⟩⟩,
        ⟨⟨false,115783583298⟩,⟨false,116105370499⟩⟩,
        ⟨⟨true,11515775867⟩,⟨true,11474398357⟩⟩, ⟨⟨false,1164912893⟩,⟨false,1170070279⟩⟩,
        ⟨⟨true,120961912⟩,⟨true,120330014⟩⟩, ⟨⟨false,12593614⟩,⟨false,12670406⟩⟩,
        ⟨⟨true,1341120⟩,⟨true,1331633⟩⟩, ⟨⟨false,141879⟩,⟨false,143288⟩⟩,
        ⟨⟨true,15571⟩,⟨true,15103⟩⟩, ⟨⟨false,1505⟩,⟨false,1862⟩⟩, ⟨⟨true,392⟩,⟨true,44⟩⟩], [
        ⟨⟨false,13543753143164⟩,⟨false,13557265598378⟩⟩,
        ⟨⟨true,1219822952221⟩,⟨true,1217482467395⟩⟩,
        ⟨⟨false,116368505602⟩,⟨false,116691101430⟩⟩,
        ⟨⟨true,11576333477⟩,⟨true,11534821140⟩⟩, ⟨⟨false,1171237005⟩,⟨false,1176413860⟩⟩,
        ⟨⟨true,121633331⟩,⟨true,120998803⟩⟩, ⟨⟨false,12664932⟩,⟨false,12742068⟩⟩,
        ⟨⟨true,1348821⟩,⟨true,1339290⟩⟩, ⟨⟨false,142705⟩,⟨false,144124⟩⟩,
        ⟨⟨true,15658⟩,⟨true,15192⟩⟩, ⟨⟨false,1514⟩,⟨false,1873⟩⟩, ⟨⟨true,393⟩,⟨true,44⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13723372461259⟩,⟨false,13736914724273⟩⟩, [
        ⟨⟨false,13665234038321⟩,⟨false,13678797965010⟩⟩,
        ⟨⟨true,1215718430387⟩,⟨true,1213370639948⟩⟩,
        ⟨⟨false,115801872476⟩,⟨false,116123875659⟩⟩,
        ⟨⟨true,11516003096⟩,⟨true,11474621623⟩⟩, ⟨⟨false,1164915754⟩,⟨false,1170073248⟩⟩,
        ⟨⟨true,120961978⟩,⟨true,120330032⟩⟩, ⟨⟨false,12593598⟩,⟨false,12670438⟩⟩,
        ⟨⟨true,1341152⟩,⟨true,1331617⟩⟩, ⟨⟨false,141863⟩,⟨false,143320⟩⟩,
        ⟨⟨true,15603⟩,⟨true,15087⟩⟩, ⟨⟨false,1489⟩,⟨false,1894⟩⟩, ⟨⟨true,424⟩,⟨true,28⟩⟩], [
        ⟨⟨false,13723372461259⟩,⟨false,13736914724273⟩⟩,
        ⟨⟨true,1221482688173⟩,⟨true,1219131895611⟩⟩,
        ⟨⟨false,116386796234⟩,⟨false,116709608052⟩⟩,
        ⟨⟨true,11576560727⟩,⟨true,11535044425⟩⟩, ⟨⟨false,1171239867⟩,⟨false,1176416829⟩⟩,
        ⟨⟨true,121633397⟩,⟨true,120998821⟩⟩, ⟨⟨false,12664916⟩,⟨false,12742100⟩⟩,
        ⟨⟨true,1348853⟩,⟨true,1339274⟩⟩, ⟨⟨false,142689⟩,⟨false,144156⟩⟩,
        ⟨⟨true,15690⟩,⟨true,15176⟩⟩, ⟨⟨false,1498⟩,⟨false,1905⟩⟩, ⟨⟨true,425⟩,⟨true,28⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13830563060670⟩,⟨false,13844122112570⟩⟩, [
        ⟨⟨false,13772422069362⟩,⟨false,13786002811050⟩⟩,
        ⟨⟨true,1215135188454⟩,⟨true,1212781443597⟩⟩,
        ⟨⟨false,115806946657⟩,⟨false,116129022522⟩⟩,
        ⟨⟨true,11515953368⟩,⟨true,11474570848⟩⟩, ⟨⟨false,1164916259⟩,⟨false,1170073811⟩⟩,
        ⟨⟨true,120961993⟩,⟨true,120329999⟩⟩, ⟨⟨false,12593582⟩,⟨false,12670470⟩⟩,
        ⟨⟨true,1341169⟩,⟨true,1331586⟩⟩, ⟨⟨false,141847⟩,⟨false,143352⟩⟩,
        ⟨⟨true,15620⟩,⟨true,15056⟩⟩, ⟨⟨false,1473⟩,⟨false,1926⟩⟩, ⟨⟨true,441⟩,⟨false,3⟩⟩], [
        ⟨⟨false,13830563060670⟩,⟨false,13844122112570⟩⟩,
        ⟨⟨true,1220899421001⟩,⟨true,1218542674247⟩⟩,
        ⟨⟨false,116391870679⟩,⟨false,116714755183⟩⟩,
        ⟨⟨true,11576510997⟩,⟨true,11534993647⟩⟩, ⟨⟨false,1171240372⟩,⟨false,1176417392⟩⟩,
        ⟨⟨true,121633412⟩,⟨true,120998788⟩⟩, ⟨⟨false,12664900⟩,⟨false,12742132⟩⟩,
        ⟨⟨true,1348870⟩,⟨true,1339243⟩⟩, ⟨⟨false,142673⟩,⟨false,144188⟩⟩,
        ⟨⟨true,15707⟩,⟨true,15145⟩⟩, ⟨⟨false,1482⟩,⟨false,1937⟩⟩, ⟨⟨true,442⟩,⟨false,3⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13893980812054⟩,⟨false,13907559831775⟩⟩, [
        ⟨⟨false,13835826242266⟩,⟨false,13849427019821⟩⟩,
        ⟨⟨true,1213854437468⟩,⟨true,1211496721722⟩⟩,
        ⟨⟨false,115833957390⟩,⟨false,116156182897⟩⟩,
        ⟨⟨true,11515360969⟩,⟨true,11473973566⟩⟩, ⟨⟨false,1164929690⟩,⟨false,1170087423⟩⟩,
        ⟨⟨true,120961701⟩,⟨true,120329657⟩⟩, ⟨⟨false,12593568⟩,⟨false,12670505⟩⟩,
        ⟨⟨true,1341185⟩,⟨true,1331554⟩⟩, ⟨⟨false,141831⟩,⟨false,143384⟩⟩,
        ⟨⟨true,15636⟩,⟨true,15024⟩⟩, ⟨⟨false,1457⟩,⟨false,1958⟩⟩, ⟨⟨true,457⟩,⟨false,35⟩⟩], [
        ⟨⟨false,13893980812054⟩,⟨false,13907559831775⟩⟩,
        ⟨⟨true,1219618372167⟩,⟨true,1217257655306⟩⟩,
        ⟨⟨false,116418888178⟩,⟨false,116741922315⟩⟩,
        ⟨⟨true,11575918441⟩,⟨true,11534396209⟩⟩, ⟨⟨false,1171253805⟩,⟨false,1176431010⟩⟩,
        ⟨⟨true,121633120⟩,⟨true,120998446⟩⟩, ⟨⟨false,12664886⟩,⟨false,12742167⟩⟩,
        ⟨⟨true,1348886⟩,⟨true,1339211⟩⟩, ⟨⟨false,142657⟩,⟨false,144220⟩⟩,
        ⟨⟨true,15723⟩,⟨true,15113⟩⟩, ⟨⟨false,1466⟩,⟨false,1969⟩⟩, ⟨⟨true,458⟩,⟨false,35⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13931181491295⟩,⟨false,13944778277593⟩⟩, [
        ⟨⟨false,13873003678534⟩,⟨false,13886622292134⟩⟩,
        ⟨⟨true,1212551822125⟩,⟨true,1210191341466⟩⟩,
        ⟨⟨false,115880270636⟩,⟨false,116202672017⟩⟩,
        ⟨⟨true,11513690486⟩,⟨true,11472294099⟩⟩, ⟨⟨false,1164990759⟩,⟨false,1170148959⟩⟩,
        ⟨⟨true,120959462⟩,⟨true,120327352⟩⟩, ⟨⟨false,12593628⟩,⟨false,12670614⟩⟩,
        ⟨⟨true,1341201⟩,⟨true,1331522⟩⟩, ⟨⟨false,141815⟩,⟨false,143416⟩⟩,
        ⟨⟨true,15652⟩,⟨true,14992⟩⟩, ⟨⟨false,1441⟩,⟨false,1990⟩⟩, ⟨⟨true,473⟩,⟨false,67⟩⟩], [
        ⟨⟨false,13931181491295⟩,⟨false,13944778277593⟩⟩,
        ⟨⟨true,1218314918532⟩,⟨true,1215951437801⟩⟩,
        ⟨⟨false,116465232080⟩,⟨false,116788442099⟩⟩,
        ⟨⟨true,11574246822⟩,⟨true,11532715603⟩⟩, ⟨⟨false,1171314915⟩,⟨false,1176492590⟩⟩,
        ⟨⟨true,121630880⟩,⟨true,120996140⟩⟩, ⟨⟨false,12664946⟩,⟨false,12742276⟩⟩,
        ⟨⟨true,1348902⟩,⟨true,1339179⟩⟩, ⟨⟨false,142641⟩,⟨false,144252⟩⟩,
        ⟨⟨true,15739⟩,⟨true,15081⟩⟩, ⟨⟨false,1450⟩,⟨false,2001⟩⟩, ⟨⟨true,474⟩,⟨false,67⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13952817482187⟩,⟨false,13966428219504⟩⟩, [
        ⟨⟨false,13894612424301⟩,⟨false,13908245043095⟩⟩,
        ⟨⟨true,1211472363589⟩,⟨true,1209109915621⟩⟩,
        ⟨⟨false,115934586860⟩,⟨false,116257157522⟩⟩,
        ⟨⟨true,11510937394⟩,⟨true,11469529014⟩⟩, ⟨⟨false,1165131291⟩,⟨false,1170290310⟩⟩,
        ⟨⟨true,120952260⟩,⟨true,120320055⟩⟩, ⟨⟨false,12593979⟩,⟨false,12671016⟩⟩,
        ⟨⟨true,1341206⟩,⟨true,1331479⟩⟩, ⟨⟨false,141799⟩,⟨false,143448⟩⟩,
        ⟨⟨true,15668⟩,⟨true,14960⟩⟩, ⟨⟨false,1425⟩,⟨false,2022⟩⟩, ⟨⟨true,489⟩,⟨false,99⟩⟩], [
        ⟨⟨false,13952817482187⟩,⟨false,13966428219504⟩⟩,
        ⟨⟨true,1217234079101⟩,⟨true,1214868631956⟩⟩,
        ⟨⟨false,116519618800⟩,⟨false,116842998140⟩⟩,
        ⟨⟨true,11571490107⟩,⟨true,11529946889⟩⟩, ⟨⟨false,1171455633⟩,⟨false,1176634127⟩⟩,
        ⟨⟨true,121623668⟩,⟨true,120988830⟩⟩, ⟨⟨false,12665298⟩,⟨false,12742678⟩⟩,
        ⟨⟨true,1348907⟩,⟨true,1339136⟩⟩, ⟨⟨false,142625⟩,⟨false,144284⟩⟩,
        ⟨⟨true,15755⟩,⟨true,15049⟩⟩, ⟨⟨false,1434⟩,⟨false,2033⟩⟩, ⟨⟨true,490⟩,⟨false,99⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13965293862324⟩,⟨false,13978914786862⟩⟩, [
        ⟨⟨false,13907062348102⟩,⟨false,13920705189768⟩⟩,
        ⟨⟨true,1210663753601⟩,⟨true,1208299877982⟩⟩,
        ⟨⟨false,115987332795⟩,⟨false,116310051651⟩⟩,
        ⟨⟨true,11507481678⟩,⟨true,11466059989⟩⟩, ⟨⟨false,1165358670⟩,⟨false,1170518826⟩⟩,
        ⟨⟨true,120937256⟩,⟨true,120304916⟩⟩, ⟨⟨false,12594951⟩,⟨false,12672045⟩⟩,
        ⟨⟨true,1341164⟩,⟨true,1331388⟩⟩, ⟨⟨false,141783⟩,⟨false,143480⟩⟩,
        ⟨⟨true,15684⟩,⟨true,14928⟩⟩, ⟨⟨false,1409⟩,⟨false,2054⟩⟩, ⟨⟨true,505⟩,⟨false,131⟩⟩], [
        ⟨⟨false,13965293862324⟩,⟨false,13978914786862⟩⟩,
        ⟨⟨true,1216423735753⟩,⟨true,1214056861540⟩⟩,
        ⟨⟨false,116572478790⟩,⟨false,116896006408⟩⟩,
        ⟨⟨true,11568026853⟩,⟨true,11526470316⟩⟩, ⟨⟨false,1171683514⟩,⟨false,1176863144⟩⟩,
        ⟨⟨true,121608630⟩,⟨true,120973658⟩⟩, ⟨⟨false,12666274⟩,⟨false,12743709⟩⟩,
        ⟨⟨true,1348864⟩,⟨true,1339045⟩⟩, ⟨⟨false,142609⟩,⟨false,144316⟩⟩,
        ⟨⟨true,15771⟩,⟨true,15017⟩⟩, ⟨⟨false,1418⟩,⟨false,2065⟩⟩, ⟨⟨true,506⟩,⟨false,131⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13972427093425⟩,⟨false,13986055099357⟩⟩, [
        ⟨⟨false,13914172671169⟩,⟨false,13927822614174⟩⟩,
        ⟨⟨true,1210094784407⟩,⟨true,1207729877114⟩⟩,
        ⟨⟨false,116032993408⟩,⟨false,116355834535⟩⟩,
        ⟨⟨true,11503806728⟩,⟨true,11462371848⟩⟩, ⟨⟨false,1165655298⟩,⟨false,1170816809⟩⟩,
        ⟨⟨true,120913265⟩,⟨true,120280752⟩⟩, ⟨⟨false,12596876⟩,⟨false,12674030⟩⟩,
        ⟨⟨true,1341029⟩,⟨true,1331203⟩⟩, ⟨⟨false,141771⟩,⟨false,143516⟩⟩,
        ⟨⟨true,15700⟩,⟨true,14896⟩⟩, ⟨⟨false,1393⟩,⟨false,2086⟩⟩, ⟨⟨true,521⟩,⟨false,163⟩⟩], [
        ⟨⟨false,13972427093425⟩,⟨false,13986055099357⟩⟩,
        ⟨⟨true,1215852922758⟩,⟨true,1213485016906⟩⟩,
        ⟨⟨false,116618288233⟩,⟨false,116941938260⟩⟩,
        ⟨⟨true,11564339854⟩,⟨true,11522770103⟩⟩, ⟨⟨false,1171981120⟩,⟨false,1177162107⟩⟩,
        ⟨⟨true,121584560⟩,⟨true,120949410⟩⟩, ⟨⟨false,12668207⟩,⟨false,12745699⟩⟩,
        ⟨⟨true,1348727⟩,⟨true,1338860⟩⟩, ⟨⟨false,142597⟩,⟨false,144352⟩⟩,
        ⟨⟨true,15787⟩,⟨true,14985⟩⟩, ⟨⟨false,1402⟩,⟨false,2097⟩⟩, ⟨⟨true,522⟩,⟨false,163⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13976470709144⟩,⟨false,13990103460041⟩⟩, [
        ⟨⟨false,13918197950127⟩,⟨false,13931852647035⟩⟩,
        ⟨⟨true,1209711707032⟩,⟨true,1207346068367⟩⟩,
        ⟨⟨false,116069525621⟩,⟨false,116392463782⟩⟩,
        ⟨⟨true,11500315674⟩,⟨true,11458868677⟩⟩, ⟨⟨false,1165989592⟩,⟨false,1171152559⟩⟩,
        ⟨⟨true,120881207⟩,⟨true,120248487⟩⟩, ⟨⟨false,12599937⟩,⟨false,12677155⟩⟩,
        ⟨⟨true,1340755⟩,⟨true,1330880⟩⟩, ⟨⟨false,141776⟩,⟨false,143569⟩⟩,
        ⟨⟨true,15716⟩,⟨true,14864⟩⟩, ⟨⟨false,1377⟩,⟨false,2118⟩⟩, ⟨⟨true,537⟩,⟨false,195⟩⟩], [
        ⟨⟨false,13976470709144⟩,⟨false,13990103460041⟩⟩,
        ⟨⟨true,1215468093041⟩,⟨true,1213099455344⟩⟩,
        ⟨⟨false,116654988255⟩,⟨false,116978735490⟩⟩,
        ⟨⟨true,11560832698⟩,⟨true,11519250801⟩⟩, ⟨⟨false,1172316963⟩,⟨false,1177499409⟩⟩,
        ⟨⟨true,121552354⟩,⟨true,120916994⟩⟩, ⟨⟨false,12671282⟩,⟨false,12748840⟩⟩,
        ⟨⟨true,1348452⟩,⟨true,1338536⟩⟩, ⟨⟨false,142602⟩,⟨false,144405⟩⟩,
        ⟨⟨true,15803⟩,⟨true,14953⟩⟩, ⟨⟨false,1386⟩,⟨false,2129⟩⟩, ⟨⟨true,538⟩,⟨false,195⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13978743394645⟩,⟨false,13992379233367⟩⟩, [
        ⟨⟨false,13920456788532⟩,⟨false,13934114575413⟩⟩,
        ⟨⟨true,1209462350460⟩,⟨true,1207096204493⟩⟩,
        ⟨⟨false,116097095271⟩,⟨false,116420108267⟩⟩,
        ⟨⟨true,11497262775⟩,⟨true,11455805284⟩⟩, ⟨⟨false,1166328164⟩,⟨false,1171492577⟩⟩,
        ⟨⟨true,120843619⟩,⟨true,120210669⟩⟩, ⟨⟨false,12604099⟩,⟨false,12681387⟩⟩,
        ⟨⟨true,1340312⟩,⟨true,1330387⟩⟩, ⟨⟨false,141803⟩,⟨false,143645⟩⟩,
        ⟨⟨true,15732⟩,⟨true,14832⟩⟩, ⟨⟨false,1361⟩,⟨false,2150⟩⟩, ⟨⟨true,553⟩,⟨false,227⟩⟩], [
        ⟨⟨false,13978743394645⟩,⟨false,13992379233367⟩⟩,
        ⟨⟨true,1215217203085⟩,⟨true,1212848057265⟩⟩,
        ⟨⟨false,116682727976⟩,⟨false,117006550249⟩⟩,
        ⟨⟨true,11557760909⟩,⟨true,11516168477⟩⟩, ⟨⟨false,1172657636⟩,⟨false,1177841533⟩⟩,
        ⟨⟨true,121514532⟩,⟨true,120878942⟩⟩, ⟨⟨false,12675468⟩,⟨false,12753099⟩⟩,
        ⟨⟨true,1348007⟩,⟨true,1338040⟩⟩, ⟨⟨false,142629⟩,⟨false,144481⟩⟩,
        ⟨⟨true,15819⟩,⟨true,14921⟩⟩, ⟨⟨false,1370⟩,⟨false,2161⟩⟩, ⟨⟨true,554⟩,⟨false,227⟩⟩,
        ⟨⟨true,250⟩,⟨false,524⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,284694975049⟩,⟨false,294512043154⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,284694975049⟩,⟨false,294512043154⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z70B1
