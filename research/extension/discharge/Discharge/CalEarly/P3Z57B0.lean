import Discharge.CalEarly.P3Z57D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z57B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z57D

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

private def midA : Iv := ⟨⟨false,22566685473993⟩,⟨false,22568722442445⟩⟩
private def halfA : Iv := ⟨⟨false,4011428882334⟩,⟨false,4011491947060⟩⟩
private def midB : Iv := ⟨⟨false,30675084792372⟩,⟨false,30676134808960⟩⟩
private def halfB : Iv := ⟨⟨false,4095920419456⟩,⟨false,4096970436044⟩⟩
private def midDiff : Iv := ⟨⟨true,8108399318381⟩,⟨true,8107412366514⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137650483267⟩,⟨true,4137597778482⟩⟩,
    ⟨⟨false,131994460424⟩,⟨false,131995379205⟩⟩, ⟨⟨false,1174479804⟩,⟨false,1174570566⟩⟩,
    ⟨⟨true,13619656⟩,⟨true,13619537⟩⟩, ⟨⟨true,1042787⟩,⟨true,1042695⟩⟩,
    ⟨⟨false,10936⟩,⟨false,10940⟩⟩, ⟨⟨false,1351⟩,⟨false,1354⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137597897327⟩,⟨false,4137650400315⟩⟩,
    ⟨⟨false,130162601401⟩,⟨false,130198581805⟩⟩, ⟨⟨false,1425121433⟩,⟨false,1425786863⟩⟩,
    ⟨⟨true,11859145⟩,⟨true,11846938⟩⟩, ⟨⟨true,1250179⟩,⟨true,1248949⟩⟩,
    ⟨⟨false,4875⟩,⟨false,4896⟩⟩, ⟨⟨false,1873⟩,⟨false,1881⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1809643722446⟩,⟨false,1810237356763⟩⟩, [
        ⟨⟨false,1798293433667⟩,⟨false,1798892478233⟩⟩,
        ⟨⟨true,201659692486⟩,⟨true,201499406972⟩⟩,
        ⟨⟨false,22609151706⟩,⟨false,22637820301⟩⟩, ⟨⟨true,2544760027⟩,⟨true,2540312294⟩⟩,
        ⟨⟨false,285809349⟩,⟨false,286450762⟩⟩, ⟨⟨true,32287730⟩,⟨true,32199220⟩⟩,
        ⟨⟨false,3632327⟩,⟨false,3644210⟩⟩, ⟨⟨true,411863⟩,⟨true,410276⟩⟩,
        ⟨⟨false,46387⟩,⟨false,46620⟩⟩, ⟨⟨true,5304⟩,⟨true,5231⟩⟩,
        ⟨⟨false,572⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1809643722446⟩,⟨false,1810237356763⟩⟩,
        ⟨⟨true,202935003321⟩,⟨true,202774709500⟩⟩,
        ⟨⟨false,22752636554⟩,⟨false,22781376872⟩⟩, ⟨⟨true,2560941356⟩,⟨true,2556477409⟩⟩,
        ⟨⟨false,287632928⟩,⟨false,288277102⟩⟩, ⟨⟨true,32494138⟩,⟨true,32405202⟩⟩,
        ⟨⟨false,3655624⟩,⟨false,3667566⟩⟩, ⟨⟨true,414505⟩,⟨true,412914⟩⟩,
        ⟨⟨false,46686⟩,⟨false,46920⟩⟩, ⟨⟨true,5339⟩,⟨true,5265⟩⟩,
        ⟨⟨false,576⟩,⟨false,627⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3129048555106⟩,⟨false,3130024954868⟩⟩, [
        ⟨⟨false,3111419899376⟩,⟨false,3112405651596⟩⟩,
        ⟨⟨true,329837748275⟩,⟨true,329571778375⟩⟩,
        ⟨⟨false,35123259926⟩,⟨false,35169063203⟩⟩, ⟨⟨true,3772107778⟩,⟨true,3765299798⟩⟩,
        ⟨⟨false,405936402⟩,⟨false,406877899⟩⟩, ⟨⟨true,44125053⟩,⟨true,44000132⟩⟩,
        ⟨⟨false,4793609⟩,⟨false,4809806⟩⟩, ⟨⟨true,526847⟩,⟨true,524733⟩⟩,
        ⟨⟨false,57670⟩,⟨false,57999⟩⟩, ⟨⟨true,6452⟩,⟨true,6325⟩⟩,
        ⟨⟨false,660⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3129048555106⟩,⟨false,3130024954868⟩⟩,
        ⟨⟨true,331727601097⟩,⟨true,331461665638⟩⟩,
        ⟨⟨false,35327013823⟩,⟨false,35372919077⟩⟩, ⟨⟨true,3794216245⟩,⟨true,3787385613⟩⟩,
        ⟨⟨false,408342625⟩,⟨false,409287867⟩⟩, ⟨⟨true,44389029⟩,⟨true,44263549⟩⟩,
        ⟨⟨false,4822579⟩,⟨false,4838847⟩⟩, ⟨⟨true,530053⟩,⟨true,527933⟩⟩,
        ⟨⟨false,58024⟩,⟨false,58357⟩⟩, ⟨⟨true,6493⟩,⟨true,6364⟩⟩,
        ⟨⟨false,665⟩,⟨false,764⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4083057655677⟩,⟨false,4084274672582⟩⟩, [
        ⟨⟨false,4062140669936⟩,⟨false,4063369731633⟩⟩,
        ⟨⟨true,408764367908⟩,⟨true,408429034385⟩⟩,
        ⟨⟨false,41680788312⟩,⟨false,41736568337⟩⟩, ⟨⟨true,4319980764⟩,⟨true,4311980166⟩⟩,
        ⟨⟨false,451624530⟩,⟨false,452696731⟩⟩, ⟨⟨true,47966311⟩,⟨true,47827741⟩⟩,
        ⟨⟨false,5115027⟩,⟨false,5132627⟩⟩, ⟨⟨true,554053⟩,⟨true,551774⟩⟩,
        ⟨⟨false,59929⟩,⟨false,60317⟩⟩, ⟨⟨true,6671⟩,⟨true,6494⟩⟩,
        ⟨⟨false,652⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4083057655677⟩,⟨false,4084274672582⟩⟩,
        ⟨⟨true,410928317324⟩,⟨true,410593061209⟩⟩,
        ⟨⟨false,41907453246⟩,⟨false,41963347241⟩⟩, ⟨⟨true,4344011012⟩,⟨true,4335985416⟩⟩,
        ⟨⟨false,454191942⟩,⟨false,455268202⟩⟩, ⟨⟨true,48243890⟩,⟨true,48104728⟩⟩,
        ⟨⟨false,5145134⟩,⟨false,5162819⟩⟩, ⟨⟨true,557355⟩,⟨true,555069⟩⟩,
        ⟨⟨false,60291⟩,⟨false,60684⟩⟩, ⟨⟨true,6713⟩,⟨true,6533⟩⟩,
        ⟨⟨false,657⟩,⟨false,805⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4767152663614⟩,⟨false,4768516333989⟩⟩, [
        ⟨⟨false,4744634148515⟩,⟨false,4746011585228⟩⟩,
        ⟨⟨true,455415639806⟩,⟨true,455034857928⟩⟩,
        ⟨⟨false,44875512083⟩,⟨false,44936911215⟩⟩, ⟨⟨true,4540355164⟩,⟨true,4531789913⟩⟩,
        ⟨⟨false,466803538⟩,⟨false,467927457⟩⟩, ⟨⟨true,49022730⟩,⟨true,48879642⟩⟩,
        ⟨⟨false,5188160⟩,⟨false,5206171⟩⟩, ⟨⟨true,559209⟩,⟨true,556856⟩⟩,
        ⟨⟨false,60262⟩,⟨false,60701⟩⟩, ⟨⟨true,6720⟩,⟨true,6495⟩⟩,
        ⟨⟨false,636⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4767152663614⟩,⟨false,4768516333989⟩⟩,
        ⟨⟨true,457689752708⟩,⟨true,457309076952⟩⟩,
        ⟨⟨false,45109786414⟩,⟨false,45171303921⟩⟩, ⟨⟨true,4564913516⟩,⟨true,4556322497⟩⟩,
        ⟨⟨false,469407618⟩,⟨false,470535685⟩⟩, ⟨⟨true,49302879⟩,⟨true,49159187⟩⟩,
        ⟨⟨false,5218445⟩,⟨false,5236543⟩⟩, ⟨⟨true,562523⟩,⟨true,560162⟩⟩,
        ⟨⟨false,60624⟩,⟨false,61070⟩⟩, ⟨⟨true,6762⟩,⟨true,6534⟩⟩,
        ⟨⟨false,641⟩,⟨false,837⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5253638029686⟩,⟨false,5255087604573⟩⟩, [
        ⟨⟨false,5230416566501⟩,⟨false,5231880924531⟩⟩,
        ⟨⟨true,481464610469⟩,⟨true,481054029136⟩⟩,
        ⟨⟨false,46277843488⟩,⟨false,46342259791⟩⟩, ⟨⟨true,4616637500⟩,⟨true,4607829056⟩⟩,
        ⟨⟨false,470950783⟩,⟨false,472092504⟩⟩, ⟨⟨true,49251445⟩,⟨true,49107090⟩⟩,
        ⟨⟨false,5200686⟩,⟨false,5218812⟩⟩, ⟨⟨true,559933⟩,⟨true,557527⟩⟩,
        ⟨⟨false,60277⟩,⟨false,60764⟩⟩, ⟨⟨true,6752⟩,⟨true,6479⟩⟩,
        ⟨⟨false,620⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5253638029686⟩,⟨false,5255087604573⟩⟩,
        ⟨⟨true,483776824821⟩,⟨true,483366364425⟩⟩,
        ⟨⟨false,46514196725⟩,⟨false,46578732879⟩⟩, ⟨⟨true,4641310085⟩,⟨true,4632475660⟩⟩,
        ⟨⟨false,473561154⟩,⟨false,474707040⟩⟩, ⟨⟨true,49531945⟩,⟨true,49386986⟩⟩,
        ⟨⟨false,5230989⟩,⟨false,5249206⟩⟩, ⟨⟨true,563248⟩,⟨true,560835⟩⟩,
        ⟨⟨false,60639⟩,⟨false,61133⟩⟩, ⟨⟨true,6794⟩,⟨true,6518⟩⟩,
        ⟨⟨false,625⟩,⟨false,869⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5596731612863⟩,⟨false,5598228821097⟩⟩, [
        ⟨⟨false,5573248689744⟩,⟨false,5574761218665⟩⟩,
        ⟨⟨true,494774624978⟩,⟨true,494344428261⟩⟩,
        ⟨⟨false,46799267144⟩,⟨false,46865184630⟩⟩, ⟨⟨true,4637418760⟩,⟨true,4628520285⟩⟩,
        ⟨⟨false,471780668⟩,⟨false,472927307⟩⟩, ⟨⟨true,49285332⟩,⟨true,49140695⟩⟩,
        ⟨⟨false,5202037⟩,⟨false,5220221⟩⟩, ⟨⟨true,560014⟩,⟨true,557559⟩⟩,
        ⟨⟨false,60261⟩,⟨false,60796⟩⟩, ⟨⟨true,6784⟩,⟨true,6463⟩⟩,
        ⟨⟨false,604⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5596731612863⟩,⟨false,5598228821097⟩⟩,
        ⟨⟨true,497097208802⟩,⟨true,496667138728⟩⟩,
        ⟨⟨false,47036036514⟩,⟨false,47102074271⟩⟩, ⟨⟨true,4662108247⟩,⟨true,4653183748⟩⟩,
        ⟨⟨false,474391729⟩,⟨false,475542537⟩⟩, ⟨⟨true,49565859⟩,⟨true,49420617⟩⟩,
        ⟨⟨false,5232342⟩,⟨false,5250617⟩⟩, ⟨⟨true,563329⟩,⟨true,560867⟩⟩,
        ⟨⟨false,60623⟩,⟨false,61165⟩⟩, ⟨⟨true,6826⟩,⟨true,6502⟩⟩,
        ⟨⟨false,609⟩,⟨false,901⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5836694934450⟩,⟨false,5838216411273⟩⟩, [
        ⟨⟨false,5813140999043⟩,⟨false,5814678029577⟩⟩,
        ⟨⟨true,500521870262⟩,⟨true,500078667804⟩⟩,
        ⟨⟨false,46940712860⟩,⟨false,47007275205⟩⟩, ⟨⟨true,4641031698⟩,⟨true,4632108173⟩⟩,
        ⟨⟨false,471873889⟩,⟨false,473021448⟩⟩, ⟨⟨true,49287854⟩,⟨true,49143148⟩⟩,
        ⟨⟨false,5202080⟩,⟨false,5220312⟩⟩, ⟨⟨true,560046⟩,⟨true,557543⟩⟩,
        ⟨⟨false,60245⟩,⟨false,60828⟩⟩, ⟨⟨true,6816⟩,⟨true,6447⟩⟩,
        ⟨⟨false,588⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5836694934450⟩,⟨false,5838216411273⟩⟩,
        ⟨⟨true,502846253954⟩,⟨true,502403179426⟩⟩,
        ⟨⟨false,47177529037⟩,⟨false,47244211736⟩⟩, ⟨⟨true,4665722433⟩,⟨true,4656772877⟩⟩,
        ⟨⟨false,474484985⟩,⟨false,475636713⟩⟩, ⟨⟨true,49568382⟩,⟨true,49423071⟩⟩,
        ⟨⟨false,5232385⟩,⟨false,5250708⟩⟩, ⟨⟨true,563361⟩,⟨true,560851⟩⟩,
        ⟨⟨false,60607⟩,⟨false,61197⟩⟩, ⟨⟨true,6858⟩,⟨true,6486⟩⟩,
        ⟨⟨false,593⟩,⟨false,933⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6003138337938⟩,⟨false,6004670380792⟩⟩, [
        ⟨⟨false,5979576097988⟩,⟨false,5981123749198⟩⟩,
        ⟨⟨true,502023929939⟩,⟨true,501572015194⟩⟩,
        ⟨⟨false,46957175994⟩,⟨false,47023919689⟩⟩, ⟨⟨true,4641235971⟩,⟨true,4632309112⟩⟩,
        ⟨⟨false,471876470⟩,⟨false,473024123⟩⟩, ⟨⟨true,49287917⟩,⟨true,49143162⟩⟩,
        ⟨⟨false,5202064⟩,⟨false,5220344⟩⟩, ⟨⟨true,560078⟩,⟨true,557527⟩⟩,
        ⟨⟨false,60229⟩,⟨false,60860⟩⟩, ⟨⟨true,6848⟩,⟨true,6431⟩⟩,
        ⟨⟨false,572⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩], [
        ⟨⟨false,6003138337938⟩,⟨false,6004670380792⟩⟩,
        ⟨⟨true,504348414942⟩,⟨true,503896628117⟩⟩,
        ⟨⟨false,47193993479⟩,⟨false,47260857540⟩⟩, ⟨⟨true,4665926724⟩,⟨true,4656973835⟩⟩,
        ⟨⟨false,474487566⟩,⟨false,475639388⟩⟩, ⟨⟨true,49568445⟩,⟨true,49423085⟩⟩,
        ⟨⟨false,5232369⟩,⟨false,5250740⟩⟩, ⟨⟨true,563393⟩,⟨true,560835⟩⟩,
        ⟨⟨false,60591⟩,⟨false,61229⟩⟩, ⟨⟨true,6890⟩,⟨true,6470⟩⟩,
        ⟨⟨false,577⟩,⟨false,965⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6117628897271⟩,⟨false,6119168166333⟩⟩, [
        ⟨⟨false,6094063515354⟩,⟨false,6095618420636⟩⟩,
        ⟨⟨true,501339989571⟩,⟨true,500882153238⟩⟩,
        ⟨⟨false,46963391902⟩,⟨false,47030215598⟩⟩, ⟨⟨true,4641172203⟩,⟨true,4632244126⟩⟩,
        ⟨⟨false,471877153⟩,⟨false,473024866⟩⟩, ⟨⟨true,49287930⟩,⟨true,49143127⟩⟩,
        ⟨⟨false,5202048⟩,⟨false,5220376⟩⟩, ⟨⟨true,560095⟩,⟨true,557496⟩⟩,
        ⟨⟨false,60213⟩,⟨false,60892⟩⟩, ⟨⟨true,6865⟩,⟨true,6400⟩⟩,
        ⟨⟨false,556⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6117628897271⟩,⟨false,6119168166333⟩⟩,
        ⟨⟨true,503664442250⟩,⟨true,503206734104⟩⟩,
        ⟨⟨false,47200209739⟩,⟨false,47267153810⟩⟩, ⟨⟨true,4665862952⟩,⟨true,4656908844⟩⟩,
        ⟨⟨false,474488249⟩,⟨false,475640131⟩⟩, ⟨⟨true,49568458⟩,⟨true,49423050⟩⟩,
        ⟨⟨false,5232353⟩,⟨false,5250772⟩⟩, ⟨⟨true,563410⟩,⟨true,560804⟩⟩,
        ⟨⟨false,60575⟩,⟨false,61261⟩⟩, ⟨⟨true,6907⟩,⟨true,6439⟩⟩,
        ⟨⟨false,561⟩,⟨false,997⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6195729255338⟩,⟨false,6197276735633⟩⟩, [
        ⟨⟨false,6172145774152⟩,⟨false,6173708968759⟩⟩,
        ⟨⟨true,499697200958⟩,⟨true,499235275205⟩⟩,
        ⟨⟨false,46999425842⟩,⟨false,47066412852⟩⟩, ⟨⟨true,4640351584⟩,⟨true,4631417791⟩⟩,
        ⟨⟨false,471896455⟩,⟨false,473044377⟩⟩, ⟨⟨true,49287486⟩,⟨true,49142632⟩⟩,
        ⟨⟨false,5202038⟩,⟨false,5220414⟩⟩, ⟨⟨true,560111⟩,⟨true,557464⟩⟩,
        ⟨⟨false,60197⟩,⟨false,60924⟩⟩, ⟨⟨true,6881⟩,⟨true,6368⟩⟩,
        ⟨⟨false,540⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6195729255338⟩,⟨false,6197276735633⟩⟩,
        ⟨⟨true,502021241321⟩,⟨true,501559444799⟩⟩,
        ⟨⟨false,47236253383⟩,⟨false,47303360767⟩⟩, ⟨⟨true,4665042098⟩,⟨true,4656082272⟩⟩,
        ⟨⟨false,474507557⟩,⟨false,475659645⟩⟩, ⟨⟨true,49568014⟩,⟨true,49422555⟩⟩,
        ⟨⟨false,5232343⟩,⟨false,5250810⟩⟩, ⟨⟨true,563426⟩,⟨true,560772⟩⟩,
        ⟨⟨false,60559⟩,⟨false,61293⟩⟩, ⟨⟨true,6923⟩,⟨true,6407⟩⟩,
        ⟨⟨false,545⟩,⟨false,1029⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6248564748726⟩,⟨false,6250120020537⟩⟩, [
        ⟨⟨false,6224946120428⟩,⟨false,6226517197336⟩⟩,
        ⟨⟨true,497787383669⟩,⟨true,497322596524⟩⟩,
        ⟨⟨false,47069506648⟩,⟨false,47136689626⟩⟩, ⟨⟨true,4637743725⟩,⟨true,4628799237⟩⟩,
        ⟨⟨false,471994781⟩,⟨false,473143289⟩⟩, ⟨⟨true,49283752⟩,⟨true,49138827⟩⟩,
        ⟨⟨false,5202159⟩,⟨false,5220583⟩⟩, ⟨⟨true,560127⟩,⟨true,557432⟩⟩,
        ⟨⟨false,60181⟩,⟨false,60956⟩⟩, ⟨⟨true,6897⟩,⟨true,6336⟩⟩,
        ⟨⟨false,524⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6248564748726⟩,⟨false,6250120020537⟩⟩,
        ⟨⟨true,500110116123⟩,⟨true,499645459882⟩⟩,
        ⟨⟨false,47306383515⟩,⟨false,47373686870⟩⟩, ⟨⟨true,4662432354⟩,⟨true,4653461830⟩⟩,
        ⟨⟨false,474605954⟩,⟨false,475758633⟩⟩, ⟨⟨true,49564278⟩,⟨true,49418748⟩⟩,
        ⟨⟨false,5232464⟩,⟨false,5250980⟩⟩, ⟨⟨true,563442⟩,⟨true,560740⟩⟩,
        ⟨⟨false,60543⟩,⟨false,61325⟩⟩, ⟨⟨true,6939⟩,⟨true,6375⟩⟩,
        ⟨⟨false,529⟩,⟨false,1061⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6284012435800⟩,⟨false,6285574446498⟩⟩, [
        ⟨⟨false,6260346643548⟩,⟨false,6261924543123⟩⟩,
        ⟨⟨true,495968954729⟩,⟨true,495502142733⟩⟩,
        ⟨⟨false,47163589071⟩,⟨false,47230966537⟩⟩, ⟨⟨true,4632841020⟩,⟨true,4623882000⟩⟩,
        ⟨⟨false,472252042⟩,⟨false,473401587⟩⟩, ⟨⟨true,49270180⟩,⟨true,49125144⟩⟩,
        ⟨⟨false,5202857⟩,⟨false,5221332⟩⟩, ⟨⟨true,560112⟩,⟨true,557369⟩⟩,
        ⟨⟨false,60165⟩,⟨false,60988⟩⟩, ⟨⟨true,6913⟩,⟨true,6304⟩⟩,
        ⟨⟨false,508⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6284012435800⟩,⟨false,6285574446498⟩⟩,
        ⟨⟨true,498289229533⟩,⟨true,497822550365⟩⟩,
        ⟨⟨false,47400594917⟩,⟨false,47468092763⟩⟩, ⟨⟨true,4657522835⟩,⟨true,4648537770⟩⟩,
        ⟨⟨false,474863576⟩,⟨false,476017291⟩⟩, ⟨⟨true,49550689⟩,⟨true,49405047⟩⟩,
        ⟨⟨false,5233164⟩,⟨false,5251731⟩⟩, ⟨⟨true,563427⟩,⟨true,560677⟩⟩,
        ⟨⟨false,60527⟩,⟨false,61357⟩⟩, ⟨⟨true,6955⟩,⟨true,6343⟩⟩,
        ⟨⟨false,513⟩,⟨false,1093⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6307597628653⟩,⟨false,6309165136079⟩⟩, [
        ⟨⟨false,6283879238599⟩,⟨false,6285462703394⟩⟩,
        ⟨⟨true,494401007762⟩,⟨true,493932750673⟩⟩,
        ⟨⟨false,47268509154⟩,⟨false,47336062195⟩⟩, ⟨⟨true,4625789760⟩,⟨true,4616813873⟩⟩,
        ⟨⟨false,472727948⟩,⟨false,473878998⟩⟩, ⟨⟨true,49237945⟩,⟨true,49092740⟩⟩,
        ⟨⟨false,5205027⟩,⟨false,5223560⟩⟩, ⟨⟨true,559985⟩,⟨true,557194⟩⟩,
        ⟨⟨false,60151⟩,⟨false,61022⟩⟩, ⟨⟨true,6929⟩,⟨true,6272⟩⟩,
        ⟨⟨false,492⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6307597628653⟩,⟨false,6309165136079⟩⟩,
        ⟨⟨true,496717747768⟩,⟨true,496249625327⟩⟩,
        ⟨⟨false,47505753585⟩,⟨false,47573427046⟩⟩, ⟨⟨true,4650455401⟩,⟨true,4641453458⟩⟩,
        ⟨⟨false,475340582⟩,⟨false,476495805⟩⟩, ⟨⟨true,49518379⟩,⟨true,49372565⟩⟩,
        ⟨⟨false,5235343⟩,⟨false,5253964⟩⟩, ⟨⟨true,563300⟩,⟨true,560502⟩⟩,
        ⟨⟨false,60513⟩,⟨false,61391⟩⟩, ⟨⟨true,6971⟩,⟨true,6311⟩⟩,
        ⟨⟨false,497⟩,⟨false,1125⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6323160164047⟩,⟨false,6324731971699⟩⟩, [
        ⟨⟨false,6299389386430⟩,⟨false,6300977202925⟩⟩,
        ⟨⟨true,493129892291⟩,⟨true,492660588422⟩⟩,
        ⟨⟨false,47372979434⟩,⟨false,47440682462⟩⟩, ⟨⟨true,4617178704⟩,⟨true,4608185302⟩⟩,
        ⟨⟨false,473439760⟩,⟨false,474592691⟩⟩, ⟨⟨true,49178958⟩,⟨true,49033519⟩⟩,
        ⟨⟨false,5209909⟩,⟨false,5228509⟩⟩, ⟨⟨true,559599⟩,⟨true,556758⟩⟩,
        ⟨⟨false,60161⟩,⟨false,61081⟩⟩, ⟨⟨true,6945⟩,⟨true,6240⟩⟩,
        ⟨⟨false,476⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6323160164047⟩,⟨false,6324731971699⟩⟩,
        ⟨⟨true,495442314156⟩,⟨true,494973146614⟩⟩,
        ⟨⟨false,47610580814⟩,⟨false,47678404345⟩⟩, ⟨⟨true,4641814755⟩,⟨true,4632795277⟩⟩,
        ⟨⟨false,476054854⟩,⟨false,477211963⟩⟩, ⟨⟨true,49459189⟩,⟨true,49313137⟩⟩,
        ⟨⟨false,5240242⟩,⟨false,5258928⟩⟩, ⟨⟨true,562912⟩,⟨true,560065⟩⟩,
        ⟨⟨false,60524⟩,⟨false,61450⟩⟩, ⟨⟨true,6987⟩,⟨true,6279⟩⟩,
        ⟨⟨false,481⟩,⟨false,1157⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6333343982845⟩,⟨false,6334919048209⟩⟩, [
        ⟨⟨false,6309524923896⟩,⟨false,6311116034197⟩⟩,
        ⟨⟨true,492143285404⟩,⟨true,491673209829⟩⟩,
        ⟨⟨false,47469213297⟩,⟨false,47537039869⟩⟩, ⟨⟨true,4607772686⟩,⟨true,4598762379⟩⟩,
        ⟨⟨false,474361013⟩,⟨false,475516072⟩⟩, ⟨⟨true,49088564⟩,⟨true,48942830⟩⟩,
        ⟨⟨false,5218777⟩,⟨false,5237455⟩⟩, ⟨⟨true,558747⟩,⟨true,555856⟩⟩,
        ⟨⟨false,60223⟩,⟨false,61192⟩⟩, ⟨⟨true,6961⟩,⟨true,6208⟩⟩,
        ⟨⟨false,460⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6333343982845⟩,⟨false,6334919048209⟩⟩,
        ⟨⟨true,494450988086⟩,⟨true,493981050067⟩⟩,
        ⟨⟨false,47707276881⟩,⟨false,47775224097⟩⟩, ⟨⟨true,4632363371⟩,⟨true,4623326955⟩⟩,
        ⟨⟨false,476980566⟩,⟨false,478139812⟩⟩, ⟨⟨true,49368354⟩,⟨true,49222004⟩⟩,
        ⟨⟨false,5249154⟩,⟨false,5267917⟩⟩, ⟨⟨true,562057⟩,⟨true,559157⟩⟩,
        ⟨⟨false,60587⟩,⟨false,61561⟩⟩, ⟨⟨true,7003⟩,⟨true,6247⟩⟩,
        ⟨⟨false,465⟩,⟨false,1189⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6339952900866⟩,⟨false,6341530370372⟩⟩, [
        ⟨⟨false,6316091834972⟩,⟨false,6317685373087⟩⟩,
        ⟨⟨true,491402596122⟩,⟨true,490931954159⟩⟩,
        ⟨⟨false,47552884988⟩,⟨false,47620810577⟩⟩, ⟨⟨true,4598306222⟩,⟨true,4589280448⟩⟩,
        ⟨⟨false,475433681⟩,⟨false,476591000⟩⟩, ⟨⟨true,48966846⟩,⟨true,48820765⟩⟩,
        ⟨⟨false,5232592⟩,⟨false,5251359⟩⟩, ⟨⟨true,557193⟩,⟨true,554252⟩⟩,
        ⟨⟨false,60379⟩,⟨false,61396⟩⟩, ⟨⟨true,6965⟩,⟨true,6163⟩⟩,
        ⟨⟨false,444⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6339952900866⟩,⟨false,6341530370372⟩⟩,
        ⟨⟨true,493705546089⟩,⟨true,493235042379⟩⟩,
        ⟨⟨false,47791487119⟩,⟨false,47859533530⟩⟩, ⟨⟨true,4622835786⟩,⟨true,4613783857⟩⟩,
        ⟨⟨false,478060184⟩,⟨false,479221695⟩⟩, ⟨⟨true,49245846⟩,⟨true,49099147⟩⟩,
        ⟨⟨false,5263057⟩,⟨false,5281908⟩⟩, ⟨⟨true,560497⟩,⟨true,557541⟩⟩,
        ⟨⟨false,60743⟩,⟨false,61766⟩⟩, ⟨⟨true,7006⟩,⟨true,6202⟩⟩,
        ⟨⟨false,449⟩,⟨false,1221⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5349151092907⟩,⟨false,5355594281626⟩⟩, [
        ⟨⟨false,5316490019577⟩,⟨false,5322937612168⟩⟩,
        ⟨⟨true,588742173269⟩,⟨true,587585118474⟩⟩,
        ⟨⟨false,65028080381⟩,⟨false,65206009298⟩⟩, ⟨⟨true,7231577035⟩,⟨true,7206254765⟩⟩,
        ⟨⟨false,799631960⟩,⟨false,803072403⟩⟩, ⟨⟨true,89298736⟩,⟨true,88845409⟩⟩,
        ⟨⟨false,9884059⟩,⟨false,9942538⟩⟩, ⟨⟨true,1108426⟩,⟨true,1100976⟩⟩,
        ⟨⟨false,122773⟩,⟨false,123741⟩⟩, ⟨⟨true,13848⟩,⟨true,13691⟩⟩,
        ⟨⟨false,1505⟩,⟨false,1572⟩⟩, ⟨⟨true,201⟩,⟨true,142⟩⟩], [
        ⟨⟨false,5349151092907⟩,⟨false,5355594281626⟩⟩,
        ⟨⟨true,592363943884⟩,⟨true,591204568207⟩⟩,
        ⟨⟨false,65429710735⟩,⟨false,65608213106⟩⟩, ⟨⟨true,7276300985⟩,⟨true,7250879422⟩⟩,
        ⟨⟨false,804596506⟩,⟨false,808052009⟩⟩, ⟨⟨true,89853877⟩,⟨true,89398418⟩⟩,
        ⟨⟨false,9945734⟩,⟨false,10004502⟩⟩, ⟨⟨true,1115353⟩,⟨true,1107861⟩⟩,
        ⟨⟨false,123543⟩,⟨false,124516⟩⟩, ⟨⟨true,13934⟩,⟨true,13776⟩⟩,
        ⟨⟨false,1517⟩,⟨false,1583⟩⟩, ⟨⟨true,201⟩,⟨true,145⟩⟩, ⟨⟨true,8⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8730748708176⟩,⟨false,8740763160386⟩⟩, [
        ⟨⟨false,8682387693160⟩,⟨false,8692412625507⟩⟩,
        ⟨⟨true,913528595828⟩,⟨true,911759961542⟩⟩,
        ⟨⟨false,96305853568⟩,⟨false,96568986294⟩⟩, ⟨⟨true,10265544630⟩,⟨true,10229412838⟩⟩,
        ⟨⟨false,1092345837⟩,⟨false,1097086291⟩⟩, ⟨⟨true,117840171⟩,⟨true,117235748⟩⟩,
        ⟨⟨false,12642266⟩,⟨false,12717923⟩⟩, ⟨⟨true,1378768⟩,⟨true,1369376⟩⟩,
        ⟨⟨false,148919⟩,⟨false,150133⟩⟩, ⟨⟨true,16448⟩,⟨true,16221⟩⟩,
        ⟨⟨false,1730⟩,⟨false,1849⟩⟩, ⟨⟨true,251⟩,⟨true,140⟩⟩], [
        ⟨⟨false,8730748708176⟩,⟨false,8740763160386⟩⟩,
        ⟨⟨true,918668560870⟩,⟨true,916896903210⟩⟩,
        ⟨⟨false,96854414511⟩,⟨false,97118315609⟩⟩, ⟨⟨true,10324550916⟩,⟨true,10288288419⟩⟩,
        ⟨⟨false,1098694923⟩,⟨false,1103454721⟩⟩, ⟨⟨true,118530586⟩,⟨true,117923496⟩⟩,
        ⟨⟨false,12717076⟩,⟨false,12793086⟩⟩, ⟨⟨true,1386986⟩,⟨true,1377538⟩⟩,
        ⟨⟨false,149813⟩,⟨false,151033⟩⟩, ⟨⟨true,16547⟩,⟨true,16317⟩⟩,
        ⟨⟨false,1743⟩,⟨false,1860⟩⟩, ⟨⟨true,251⟩,⟨true,143⟩⟩, ⟨⟨true,24⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10850056043714⟩,⟨false,10861994236117⟩⟩, [
        ⟨⟨false,10794548546878⟩,⟨false,10806502066127⟩⟩,
        ⟨⟨true,1087081779646⟩,⟨true,1084996132232⟩⟩,
        ⟨⟨false,110549949061⟩,⟨false,110852471292⟩⟩,
        ⟨⟨true,11443994324⟩,⟨true,11403495582⟩⟩, ⟨⟨false,1189354400⟩,⟨false,1194550097⟩⟩,
        ⟨⟨true,125920139⟩,⟨true,125270007⟩⟩, ⟨⟨false,13309186⟩,⟨false,13389341⟩⟩,
        ⟨⟨true,1434700⟩,⟨true,1424848⟩⟩, ⟨⟨false,153523⟩,⟨false,154822⟩⟩,
        ⟨⟨true,16863⟩,⟨true,16582⟩⟩, ⟨⟨false,1736⟩,⟨false,1906⟩⟩, ⟨⟨true,283⟩,⟨true,124⟩⟩], [
        ⟨⟨false,10850056043714⟩,⟨false,10861994236117⟩⟩,
        ⟨⟨true,1092810966283⟩,⟨true,1090722133408⟩⟩,
        ⟨⟨false,111147181394⟩,⟨false,111450532674⟩⟩,
        ⟨⟨true,11507040630⟩,⟨true,11466402171⟩⟩, ⟨⟨false,1196038106⟩,⟨false,1201254235⟩⟩,
        ⟨⟨true,126638508⟩,⟨true,125985595⟩⟩, ⟨⟨false,13386315⟩,⟨false,13466839⟩⟩,
        ⟨⟨true,1443113⟩,⟨true,1433202⟩⟩, ⟨⟨false,154433⟩,⟨false,155739⟩⟩,
        ⟨⟨true,16963⟩,⟨true,16681⟩⟩, ⟨⟨false,1749⟩,⟨false,1917⟩⟩, ⟨⟨true,283⟩,⟨true,127⟩⟩,
        ⟨⟨true,40⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12166798692864⟩,⟨false,12179736854001⟩⟩, [
        ⟨⟨false,12108265133911⟩,⟨false,12121221763958⟩⟩,
        ⟨⟨true,1176105860188⟩,⟨true,1173858597320⟩⟩,
        ⟨⟨false,116583135067⟩,⟨false,116903154451⟩⟩,
        ⟨⟨true,11856746605⟩,⟨true,11814600057⟩⟩, ⟨⟨false,1217466565⟩,⟨false,1222806880⟩⟩,
        ⟨⟨true,127861304⟩,⟨true,127198971⟩⟩, ⟨⟨false,13441973⟩,⟨false,13523154⟩⟩,
        ⟨⟨true,1443971⟩,⟨true,1434000⟩⟩, ⟨⟨false,154135⟩,⟨false,155488⟩⟩,
        ⟨⟨true,16932⟩,⟨true,16601⟩⟩, ⟨⟨false,1720⟩,⟨false,1938⟩⟩, ⟨⟨true,315⟩,⟨true,108⟩⟩], [
        ⟨⟨false,12166798692864⟩,⟨false,12179736854001⟩⟩,
        ⟨⟨true,1182041260049⟩,⟨true,1179790797126⟩⟩,
        ⟨⟨false,117194467777⟩,⟨false,117515333208⟩⟩,
        ⟨⟨true,11920762735⟩,⟨true,11878474181⟩⟩, ⟨⟨false,1224216879⟩,⟨false,1229577869⟩⟩,
        ⟨⟨true,128584293⟩,⟨true,127919164⟩⟩, ⟨⟨false,13519422⟩,⟨false,13600973⟩⟩,
        ⟨⟨true,1452407⟩,⟨true,1442377⟩⟩, ⟨⟨false,155047⟩,⟨false,156406⟩⟩,
        ⟨⟨true,17032⟩,⟨true,16700⟩⟩, ⟨⟨false,1733⟩,⟨false,1949⟩⟩, ⟨⟨true,315⟩,⟨true,111⟩⟩,
        ⟨⟨true,56⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12977839695990⟩,⟨false,12991273567232⟩⟩, [
        ⟨⟨false,12918150278674⟩,⟨false,12931604364112⟩⟩,
        ⟨⟨true,1219258886577⟩,⟨true,1216930470352⟩⟩,
        ⟨⟨false,118887743074⟩,⟨false,119215123806⟩⟩,
        ⟨⟨true,11981347158⟩,⟨true,11938636865⟩⟩, ⟨⟨false,1224180187⟩,⟨false,1229560387⟩⟩,
        ⟨⟨true,128229363⟩,⟨true,127564305⟩⟩, ⟨⟨false,13461942⟩,⟨false,13543331⟩⟩,
        ⟨⟨true,1445104⟩,⟨true,1435075⟩⟩, ⟨⟨false,154172⟩,⟨false,155573⟩⟩,
        ⟨⟨true,16964⟩,⟨true,16585⟩⟩, ⟨⟨false,1704⟩,⟨false,1970⟩⟩, ⟨⟨true,347⟩,⟨true,92⟩⟩], [
        ⟨⟨false,12977839695990⟩,⟨false,12991273567232⟩⟩,
        ⟨⟨true,1225256486760⟩,⟨true,1222924879985⟩⟩,
        ⟨⟨false,119502442975⟩,⟨false,119830673933⟩⟩,
        ⟨⟨true,12045547017⟩,⟨true,12002694230⟩⟩, ⟨⟨false,1230940523⟩,⟨false,1236341440⟩⟩,
        ⟨⟨true,128952910⟩,⟨true,128285047⟩⟩, ⟨⟨false,13539422⟩,⟨false,13621180⟩⟩,
        ⟨⟨true,1453540⟩,⟨true,1443454⟩⟩, ⟨⟨false,155084⟩,⟨false,156491⟩⟩,
        ⟨⟨true,17064⟩,⟨true,16684⟩⟩, ⟨⟨false,1717⟩,⟨false,1981⟩⟩, ⟨⟨true,347⟩,⟨true,95⟩⟩,
        ⟨⟨true,72⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13473084201194⟩,⟨false,13486747395247⟩⟩, [
        ⟨⟨false,13413019757825⟩,⟨false,13426703994428⟩⟩,
        ⟨⟨true,1238421402605⟩,⟨true,1236052587318⟩⟩,
        ⟨⟨false,119635240539⟩,⟨false,119965482519⟩⟩,
        ⟨⟨true,12011055396⟩,⟨true,11968179325⟩⟩, ⟨⟨false,1225359791⟩,⟨false,1230748827⟩⟩,
        ⟨⟨true,128277379⟩,⟨true,127611843⟩⟩, ⟨⟨false,13463855⟩,⟨false,13545308⟩⟩,
        ⟨⟨true,1445209⟩,⟨true,1435129⟩⟩, ⟨⟨false,154156⟩,⟨false,155605⟩⟩,
        ⟨⟨true,16996⟩,⟨true,16569⟩⟩, ⟨⟨false,1688⟩,⟨false,2002⟩⟩, ⟨⟨true,379⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13473084201194⟩,⟨false,13486747395247⟩⟩,
        ⟨⟨true,1244433818435⟩,⟨true,1242061818520⟩⟩,
        ⟨⟨false,120250532252⟩,⟨false,120581625331⟩⟩,
        ⟨⟨true,12075279196⟩,⟨true,12032260545⟩⟩, ⟨⟨false,1232121099⟩,⟨false,1237530854⟩⟩,
        ⟨⟨true,129000964⟩,⟨true,128332623⟩⟩, ⟨⟨false,13541336⟩,⟨false,13623157⟩⟩,
        ⟨⟨true,1453645⟩,⟨true,1443508⟩⟩, ⟨⟨false,155068⟩,⟨false,156523⟩⟩,
        ⟨⟨true,17096⟩,⟨true,16668⟩⟩, ⟨⟨false,1701⟩,⟨false,2013⟩⟩, ⟨⟨true,379⟩,⟨true,79⟩⟩,
        ⟨⟨true,88⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13772884088599⟩,⟨false,13786641710126⟩⟩, [
        ⟨⟨false,13712730163935⟩,⟨false,13726509140413⟩⟩,
        ⟨⟨true,1245639577306⟩,⟨true,1243250577149⟩⟩,
        ⟨⟨false,119813378887⟩,⟨false,120144585545⟩⟩,
        ⟨⟨true,12015619613⟩,⟨true,11972706612⟩⟩, ⟨⟨false,1225477498⟩,⟨false,1230867867⟩⟩,
        ⟨⟨true,128280561⟩,⟨true,127614944⟩⟩, ⟨⟨false,13463916⟩,⟨false,13545417⟩⟩,
        ⟨⟨true,1445241⟩,⟨true,1435113⟩⟩, ⟨⟨false,154140⟩,⟨false,155637⟩⟩,
        ⟨⟨true,17028⟩,⟨true,16553⟩⟩, ⟨⟨false,1672⟩,⟨false,2034⟩⟩, ⟨⟨true,411⟩,⟨true,60⟩⟩], [
        ⟨⟨false,13772884088599⟩,⟨false,13786641710126⟩⟩,
        ⟨⟨true,1251654265686⟩,⟨true,1249262082319⟩⟩,
        ⟨⟨false,120428729725⟩,⟨false,120760787627⟩⟩,
        ⟨⟨true,12079844987⟩,⟨true,12036789399⟩⟩, ⟨⟨false,1232238847⟩,⟨false,1237649938⟩⟩,
        ⟨⟨true,129004147⟩,⟨true,128335726⟩⟩, ⟨⟨false,13541397⟩,⟨false,13623266⟩⟩,
        ⟨⟨true,1453677⟩,⟨true,1443492⟩⟩, ⟨⟨false,155052⟩,⟨false,156555⟩⟩,
        ⟨⟨true,17128⟩,⟨true,16652⟩⟩, ⟨⟨false,1685⟩,⟨false,2045⟩⟩, ⟨⟨true,411⟩,⟨true,63⟩⟩,
        ⟨⟨true,104⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13952803577607⟩,⟨false,13966591238165⟩⟩, [
        ⟨⟨false,13892640170158⟩,⟨false,13906449249693⟩⟩,
        ⟨⟨true,1247324924115⟩,⟨true,1244925602788⟩⟩,
        ⟨⟨false,119832170077⟩,⟨false,120163595981⟩⟩,
        ⟨⟨true,12015855658⟩,⟨true,11972938587⟩⟩, ⟨⟨false,1225480508⟩,⟨false,1230870985⟩⟩,
        ⟨⟨true,128280630⟩,⟨true,127614964⟩⟩, ⟨⟨false,13463900⟩,⟨false,13545449⟩⟩,
        ⟨⟨true,1445273⟩,⟨true,1435097⟩⟩, ⟨⟨false,154124⟩,⟨false,155669⟩⟩,
        ⟨⟨true,17060⟩,⟨true,16537⟩⟩, ⟨⟨false,1656⟩,⟨false,2066⟩⟩, ⟨⟨true,443⟩,⟨true,44⟩⟩], [
        ⟨⟨false,13952803577607⟩,⟨false,13966591238165⟩⟩,
        ⟨⟨true,1253339729508⟩,⟨true,1250937224961⟩⟩,
        ⟨⟨false,120447522435⟩,⟨false,120779799600⟩⟩,
        ⟨⟨true,12080081053⟩,⟨true,12037021395⟩⟩, ⟨⟨false,1232241857⟩,⟨false,1237653056⟩⟩,
        ⟨⟨true,129004216⟩,⟨true,128335746⟩⟩, ⟨⟨false,13541381⟩,⟨false,13623298⟩⟩,
        ⟨⟨true,1453709⟩,⟨true,1443476⟩⟩, ⟨⟨false,155036⟩,⟨false,156587⟩⟩,
        ⟨⟨true,17160⟩,⟨true,16636⟩⟩, ⟨⟨false,1669⟩,⟨false,2077⟩⟩, ⟨⟨true,443⟩,⟨true,47⟩⟩,
        ⟨⟨true,120⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14059839559742⟩,⟨false,14073644092009⟩⟩, [
        ⟨⟨false,13999673583633⟩,⟨false,14013499560766⟩⟩,
        ⟨⟨true,1246744376804⟩,⟨true,1244339115714⟩⟩,
        ⟨⟨false,119837245122⟩,⟨false,120168743573⟩⟩,
        ⟨⟨true,12015805762⟩,⟨true,11972887642⟩⟩, ⟨⟨false,1225481017⟩,⟨false,1230871552⟩⟩,
        ⟨⟨true,128280645⟩,⟨true,127614931⟩⟩, ⟨⟨false,13463884⟩,⟨false,13545481⟩⟩,
        ⟨⟨true,1445290⟩,⟨true,1435066⟩⟩, ⟨⟨false,154108⟩,⟨false,155701⟩⟩,
        ⟨⟨true,17077⟩,⟨true,16506⟩⟩, ⟨⟨false,1640⟩,⟨false,2098⟩⟩, ⟨⟨true,460⟩,⟨true,13⟩⟩], [
        ⟨⟨false,14059839559742⟩,⟨false,14073644092009⟩⟩,
        ⟨⟨true,1252759156874⟩,⟨true,1250350712793⟩⟩,
        ⟨⟨false,120452597748⟩,⟨false,120784947462⟩⟩,
        ⟨⟨true,12080031154⟩,⟨true,12036970446⟩⟩, ⟨⟨false,1232242366⟩,⟨false,1237653623⟩⟩,
        ⟨⟨true,129004231⟩,⟨true,128335713⟩⟩, ⟨⟨false,13541365⟩,⟨false,13623330⟩⟩,
        ⟨⟨true,1453726⟩,⟨true,1443445⟩⟩, ⟨⟨false,155020⟩,⟨false,156619⟩⟩,
        ⟨⟨true,17177⟩,⟨true,16605⟩⟩, ⟨⟨false,1653⟩,⟨false,2109⟩⟩, ⟨⟨true,460⟩,⟨true,16⟩⟩,
        ⟨⟨true,136⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14122961444258⟩,⟨false,14136785915348⟩⟩, [
        ⟨⟨false,14062781824257⟩,⟨false,14076627808111⟩⟩,
        ⟨⟨true,1245463674344⟩,⟨true,1243054464769⟩⟩,
        ⟨⟨false,119864386887⟩,⟨false,120196034748⟩⟩,
        ⟨⟨true,12015207456⟩,⟨true,11972284439⟩⟩, ⟨⟨false,1225494652⟩,⟨false,1230885373⟩⟩,
        ⟨⟨true,128280349⟩,⟨true,127614583⟩⟩, ⟨⟨false,13463871⟩,⟨false,13545516⟩⟩,
        ⟨⟨true,1445306⟩,⟨true,1435034⟩⟩, ⟨⟨false,154092⟩,⟨false,155733⟩⟩,
        ⟨⟨true,17093⟩,⟨true,16474⟩⟩, ⟨⟨false,1624⟩,⟨false,2130⟩⟩, ⟨⟨true,476⟩,⟨false,19⟩⟩], [
        ⟨⟨false,14122961444258⟩,⟨false,14136785915348⟩⟩,
        ⟨⟨true,1251478153607⟩,⟨true,1249065761825⟩⟩,
        ⟨⟨false,120479746382⟩,⟨false,120812245496⟩⟩,
        ⟨⟨true,12079432687⟩,⟨true,12036367081⟩⟩, ⟨⟨false,1232256006⟩,⟨false,1237667447⟩⟩,
        ⟨⟨true,129003935⟩,⟨true,128335365⟩⟩, ⟨⟨false,13541352⟩,⟨false,13623365⟩⟩,
        ⟨⟨true,1453742⟩,⟨true,1443413⟩⟩, ⟨⟨false,155004⟩,⟨false,156651⟩⟩,
        ⟨⟨true,17193⟩,⟨true,16573⟩⟩, ⟨⟨false,1637⟩,⟨false,2141⟩⟩, ⟨⟨true,476⟩,⟨false,16⟩⟩,
        ⟨⟨true,152⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14159864649545⟩,⟨false,14173706784373⟩⟩, [
        ⟨⟨false,14099661699818⟩,⟨false,14113525416549⟩⟩,
        ⟨⟨true,1244163879282⟩,⟨true,1241751928118⟩⟩,
        ⟨⟨false,119910873982⟩,⟨false,120242697184⟩⟩,
        ⟨⟨true,12013520677⟩,⟨true,11970588654⟩⟩, ⟨⟨false,1225556689⟩,⟨false,1230947881⟩⟩,
        ⟨⟨true,128278060⟩,⟨true,127612227⟩⟩, ⟨⟨false,13463936⟩,⟨false,13545630⟩⟩,
        ⟨⟨true,1445322⟩,⟨true,1435002⟩⟩, ⟨⟨false,154076⟩,⟨false,155765⟩⟩,
        ⟨⟨true,17109⟩,⟨true,16442⟩⟩, ⟨⟨false,1608⟩,⟨false,2162⟩⟩, ⟨⟨true,492⟩,⟨false,51⟩⟩], [
        ⟨⟨false,14159864649545⟩,⟨false,14173706784373⟩⟩,
        ⟨⟨true,1250177512096⟩,⟨true,1247762379763⟩⟩,
        ⟨⟨false,120526264621⟩,⟨false,120858939086⟩⟩,
        ⟨⟨true,12077744748⟩,⟨true,12034670133⟩⟩, ⟨⟨false,1232318089⟩,⟨false,1237730000⟩⟩,
        ⟨⟨true,129001645⟩,⟨true,128333006⟩⟩, ⟨⟨false,13541417⟩,⟨false,13623479⟩⟩,
        ⟨⟨true,1453758⟩,⟨true,1443381⟩⟩, ⟨⟨false,154988⟩,⟨false,156683⟩⟩,
        ⟨⟨true,17209⟩,⟨true,16541⟩⟩, ⟨⟨false,1621⟩,⟨false,2173⟩⟩, ⟨⟨true,492⟩,⟨false,48⟩⟩,
        ⟨⟨true,168⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14181253241516⟩,⟨false,14195109192214⟩⟩, [
        ⟨⟨false,14121023012950⟩,⟨false,14134900599238⟩⟩,
        ⟨⟨true,1243089956631⟩,⟨true,1240676059785⟩⟩,
        ⟨⟨false,119965258074⟩,⟨false,120297249649⟩⟩,
        ⟨⟨true,12010746427⟩,⟨true,11967802403⟩⟩, ⟨⟨false,1225699212⟩,⟨false,1231091230⟩⟩,
        ⟨⟨true,128270709⟩,⟨true,127604778⟩⟩, ⟨⟨false,13464295⟩,⟨false,13546043⟩⟩,
        ⟨⟨true,1445326⟩,⟨true,1434958⟩⟩, ⟨⟨false,154060⟩,⟨false,155797⟩⟩,
        ⟨⟨true,17125⟩,⟨true,16410⟩⟩, ⟨⟨false,1592⟩,⟨false,2194⟩⟩, ⟨⟨true,508⟩,⟨false,83⟩⟩], [
        ⟨⟨false,14181253241516⟩,⟨false,14195109192214⟩⟩,
        ⟨⟨true,1249102197948⟩,⟨true,1246685120831⟩⟩,
        ⟨⟨false,120580720211⟩,⟨false,120913563083⟩⟩,
        ⟨⟨true,12074966797⟩,⟨true,12031880176⟩⟩, ⟨⟨false,1232460804⟩,⟨false,1237873544⟩⟩,
        ⟨⟨true,128994284⟩,⟨true,128325546⟩⟩, ⟨⟨false,13541777⟩,⟨false,13623893⟩⟩,
        ⟨⟨true,1453762⟩,⟨true,1443337⟩⟩, ⟨⟨false,154972⟩,⟨false,156715⟩⟩,
        ⟨⟨true,17225⟩,⟨true,16509⟩⟩, ⟨⟨false,1605⟩,⟨false,2205⟩⟩, ⟨⟨true,508⟩,⟨false,80⟩⟩,
        ⟨⟨true,184⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14193542743219⟩,⟨false,14207408743862⟩⟩, [
        ⟨⟨false,14133286106060⟩,⟨false,14147173777421⟩⟩,
        ⟨⟨true,1242288163026⟩,⟨true,1239872857040⟩⟩,
        ⟨⟨false,120017908983⟩,⟨false,120350047563⟩⟩,
        ⟨⟨true,12007273851⟩,⟨true,11964316546⟩⟩, ⟨⟨false,1225929231⟩,⟨false,1231322392⟩⟩,
        ⟨⟨true,128255430⟩,⟨true,127589361⟩⟩, ⟨⟨false,13465293⟩,⟨false,13547095⟩⟩,
        ⟨⟨true,1445281⟩,⟨true,1434865⟩⟩, ⟨⟨false,154044⟩,⟨false,155829⟩⟩,
        ⟨⟨true,17141⟩,⟨true,16378⟩⟩, ⟨⟨false,1576⟩,⟨false,2226⟩⟩, ⟨⟨true,524⟩,⟨false,115⟩⟩], [
        ⟨⟨false,14193542743219⟩,⟨false,14207408743862⟩⟩,
        ⟨⟨true,1248298662528⟩,⟨true,1245880176850⟩⟩,
        ⟨⟨false,120633486502⟩,⟨false,120966476463⟩⟩,
        ⟨⟨true,12071486544⟩,⟨true,12028386633⟩⟩, ⟨⟨false,1232691335⟩,⟨false,1238105220⟩⟩,
        ⟨⟨true,128978969⟩,⟨true,128310094⟩⟩, ⟨⟨false,13542778⟩,⟨false,13624948⟩⟩,
        ⟨⟨true,1453717⟩,⟨true,1443244⟩⟩, ⟨⟨false,154956⟩,⟨false,156747⟩⟩,
        ⟨⟨true,17241⟩,⟨true,16477⟩⟩, ⟨⟨false,1589⟩,⟨false,2237⟩⟩, ⟨⟨true,524⟩,⟨false,112⟩⟩,
        ⟨⟨true,200⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14200543102397⟩,⟨false,14214416062211⟩⟩, [
        ⟨⟨false,14140263675232⟩,⟨false,14154158325261⟩⟩,
        ⟨⟨true,1241725987458⟩,⟨true,1239309665875⟩⟩,
        ⟨⟨false,120063334015⟩,⟨false,120395593533⟩⟩,
        ⟨⟨true,12003592759⟩,⟨true,11960622323⟩⟩, ⟨⟨false,1226228397⟩,⟨false,1231622912⟩⟩,
        ⟨⟨true,128231066⟩,⟨true,127564824⟩⟩, ⟨⟨false,13467263⟩,⟨false,13549123⟩⟩,
        ⟨⟨true,1445143⟩,⟨true,1434677⟩⟩, ⟨⟨false,154032⟩,⟨false,155866⟩⟩,
        ⟨⟨true,17157⟩,⟨true,16346⟩⟩, ⟨⟨false,1560⟩,⟨false,2258⟩⟩, ⟨⟨true,540⟩,⟨false,147⟩⟩], [
        ⟨⟨false,14200543102397⟩,⟨false,14214416062211⟩⟩,
        ⟨⟨true,1247734640066⟩,⟨true,1245315138808⟩⟩,
        ⟨⟨false,120679061635⟩,⟨false,121012172675⟩⟩,
        ⟨⟨true,12067793217⟩,⟨true,12024680153⟩⟩, ⟨⟨false,1232991501⟩,⟨false,1238406744⟩⟩,
        ⟨⟨true,128954524⟩,⟨true,128285472⟩⟩, ⟨⟨false,13544755⟩,⟨false,13626986⟩⟩,
        ⟨⟨true,1453579⟩,⟨true,1443056⟩⟩, ⟨⟨false,154945⟩,⟨false,156784⟩⟩,
        ⟨⟨true,17257⟩,⟨true,16445⟩⟩, ⟨⟨false,1573⟩,⟨false,2269⟩⟩, ⟨⟨true,540⟩,⟨false,144⟩⟩,
        ⟨⟨true,216⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14204496225533⟩,⟨false,14218373830254⟩⟩, [
        ⟨⟨false,14144198621384⟩,⟨false,14158097924924⟩⟩,
        ⟨⟨true,1241348890594⟩,⟨true,1238931851186⟩⟩,
        ⟨⟨false,120099547236⟩,⟨false,120431902458⟩⟩,
        ⟨⟨true,12000107996⟩,⟨true,11957125536⟩⟩, ⟨⟨false,1226564423⟩,⟨false,1231960390⟩⟩,
        ⟨⟨true,128198615⟩,⟨true,127532167⟩⟩, ⟨⟨false,13470384⟩,⟨false,13552309⟩⟩,
        ⟨⟨true,1444862⟩,⟨true,1434345⟩⟩, ⟨⟨false,154038⟩,⟨false,155920⟩⟩,
        ⟨⟨true,17173⟩,⟨true,16314⟩⟩, ⟨⟨false,1544⟩,⟨false,2290⟩⟩, ⟨⟨true,556⟩,⟨false,179⟩⟩], [
        ⟨⟨false,14204496225533⟩,⟨false,14218373830254⟩⟩,
        ⟨⟨true,1247355793984⟩,⟨true,1244935574419⟩⟩,
        ⟨⟨false,120715443537⟩,⟨false,121048650459⟩⟩,
        ⟨⟨true,12064292154⟩,⟨true,12021167033⟩⟩, ⟨⟨false,1233329104⟩,⟨false,1238745805⟩⟩,
        ⟨⟨true,128921920⟩,⟨true,128252661⟩⟩, ⟨⟨false,13547890⟩,⟨false,13630189⟩⟩,
        ⟨⟨true,1453295⟩,⟨true,1442723⟩⟩, ⟨⟨false,154951⟩,⟨false,156838⟩⟩,
        ⟨⟨true,17273⟩,⟨true,16413⟩⟩, ⟨⟨false,1557⟩,⟨false,2301⟩⟩, ⟨⟨true,556⟩,⟨false,176⟩⟩,
        ⟨⟨true,232⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14206709291344⟩,⟨false,14220589906750⟩⟩, [
        ⟨⟨false,14146398012410⟩,⟨false,14160300328574⟩⟩,
        ⟨⟨true,1241104376894⟩,⟨true,1238686841212⟩⟩,
        ⟨⟨false,120126772959⟩,⟨false,120459201770⟩⟩,
        ⟨⟨true,11997071818⟩,⟨true,11954078977⟩⟩, ⟨⟨false,1226903529⟩,⟨false,1232300932⟩⟩,
        ⟨⟨true,128160701⟩,⟨true,127494023⟩⟩, ⟨⟨false,13474612⟩,⟨false,13556606⟩⟩,
        ⟨⟨true,1444409⟩,⟨true,1433841⟩⟩, ⟨⟨false,154067⟩,⟨false,155997⟩⟩,
        ⟨⟨true,17189⟩,⟨true,16282⟩⟩, ⟨⟨false,1528⟩,⟨false,2322⟩⟩, ⟨⟨true,572⟩,⟨false,211⟩⟩], [
        ⟨⟨false,14206709291344⟩,⟨false,14220589906750⟩⟩,
        ⟨⟨true,1247109755248⟩,⟨true,1244689038588⟩⟩,
        ⟨⟨false,120742839601⟩,⟨false,121076120320⟩⟩,
        ⟨⟨true,12061236922⟩,⟨true,12018101381⟩⟩, ⟨⟨false,1233670342⟩,⟨false,1239088488⟩⟩,
        ⟨⟨true,128883768⟩,⟨true,128214275⟩⟩, ⟨⟨false,13552143⟩,⟨false,13634514⟩⟩,
        ⟨⟨true,1452839⟩,⟨true,1442217⟩⟩, ⟨⟨false,154980⟩,⟨false,156916⟩⟩,
        ⟨⟨true,17289⟩,⟨true,16381⟩⟩, ⟨⟨false,1541⟩,⟨false,2333⟩⟩, ⟨⟨true,572⟩,⟨false,208⟩⟩,
        ⟨⟨true,248⟩,⟨false,526⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,19634136210⟩,⟨false,29451204316⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,19634136210⟩,⟨false,29451204316⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z57B0
