import Discharge.CalEarly.P3Z67D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z67B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z67D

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

private def midA : Iv := ⟨⟨false,22609468476665⟩,⟨false,22611506112007⟩⟩
private def halfA : Iv := ⟨⟨false,4012754112225⟩,⟨false,4012817264189⟩⟩
private def midB : Iv := ⟨⟨false,30697138908653⟩,⟨false,30698189302306⟩⟩
private def halfB : Iv := ⟨⟨false,4073865926110⟩,⟨false,4074916319763⟩⟩
private def midDiff : Iv := ⟨⟨true,8087670431991⟩,⟨true,8086683190297⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138754879571⟩,⟨true,4138700775929⟩⟩,
    ⟨⟨false,132013782536⟩,⟨false,132014704109⟩⟩, ⟨⟨false,1176386083⟩,⟨false,1176476890⟩⟩,
    ⟨⟨true,13617358⟩,⟨true,13617234⟩⟩, ⟨⟨true,1044605⟩,⟨true,1044513⟩⟩,
    ⟨⟨false,10921⟩,⟨false,10925⟩⟩, ⟨⟨false,1355⟩,⟨false,1358⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138701539696⟩,⟨false,4138754151678⟩⟩,
    ⟨⟨false,129407211863⟩,⟨false,129443205512⟩⟩, ⟨⟨false,1411179294⟩,⟨false,1411846841⟩⟩,
    ⟨⟨true,11606120⟩,⟨true,11593726⟩⟩, ⟨⟨true,1224764⟩,⟨true,1223516⟩⟩,
    ⟨⟨false,4575⟩,⟨false,4596⟩⟩, ⟨⟨false,1813⟩,⟨false,1821⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1820750072196⟩,⟨false,1821348219176⟩⟩, [
        ⟨⟨false,1809317018924⟩,⟨false,1809920862022⟩⟩,
        ⟨⟨true,203012889699⟩,⟨true,202849135477⟩⟩,
        ⟨⟨false,22773425506⟩,⟨false,22802825353⟩⟩, ⟨⟨true,2564778343⟩,⟨true,2560208495⟩⟩,
        ⟨⟨false,288209451⟩,⟨false,288869278⟩⟩, ⟨⟨true,32578919⟩,⟨true,32487785⟩⟩,
        ⟨⟨false,3666927⟩,⟨false,3679169⟩⟩, ⟨⟨true,416048⟩,⟨true,414415⟩⟩,
        ⟨⟨false,46882⟩,⟨false,47121⟩⟩, ⟨⟨true,5365⟩,⟨true,5291⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1820750072196⟩,⟨false,1821348219176⟩⟩,
        ⟨⟨true,204298208804⟩,⟨true,204134459595⟩⟩,
        ⟨⟨false,22918119010⟩,⟨false,22947591282⟩⟩, ⟨⟨true,2581105302⟩,⟨true,2576518894⟩⟩,
        ⟨⟨false,290050443⟩,⟨false,290713102⟩⟩, ⟨⟨true,32787416⟩,⟨true,32695855⟩⟩,
        ⟨⟨false,3690470⟩,⟨false,3702776⟩⟩, ⟨⟨true,418725⟩,⟨true,417080⟩⟩,
        ⟨⟨false,47182⟩,⟨false,47425⟩⟩, ⟨⟨true,5401⟩,⟨true,5323⟩⟩,
        ⟨⟨false,582⟩,⟨false,635⟩⟩, ⟨⟨true,95⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3147198146148⟩,⟨false,3148181687404⟩⟩, [
        ⟨⟨false,3129445071004⟩,⟨false,3130438433516⟩⟩,
        ⟨⟨true,331957863700⟩,⟨true,331686070700⟩⟩,
        ⟨⟨false,35370201424⟩,⟨false,35417178437⟩⟩, ⟨⟨true,3801060717⟩,⟨true,3794065579⟩⟩,
        ⟨⟨false,409282328⟩,⟨false,410250847⟩⟩, ⟨⟨true,44517684⟩,⟨true,44389063⟩⟩,
        ⟨⟨false,4838818⟩,⟨false,4855499⟩⟩, ⟨⟨true,532165⟩,⟨true,529989⟩⟩,
        ⟨⟨false,58284⟩,⟨false,58621⟩⟩, ⟨⟨true,6523⟩,⟨true,6397⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3147198146148⟩,⟨false,3148181687404⟩⟩,
        ⟨⟨true,333862184582⟩,⟨true,333590447122⟩⟩,
        ⟨⟨false,35575640239⟩,⟨false,35622720206⟩⟩, ⟨⟨true,3823365467⟩,⟨true,3816347205⟩⟩,
        ⟨⟨false,411711307⟩,⟨false,412683663⟩⟩, ⟨⟨true,44784312⟩,⟨true,44655133⟩⟩,
        ⟨⟨false,4868092⟩,⟨false,4884853⟩⟩, ⟨⟨true,535410⟩,⟨true,533223⟩⟩,
        ⟨⟨false,58639⟩,⟨false,58979⟩⟩, ⟨⟨true,6568⟩,⟨true,6433⟩⟩,
        ⟨⟨false,671⟩,⟨false,772⟩⟩, ⟨⟨true,131⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4105532912824⟩,⟨false,4106758550870⟩⟩, [
        ⟨⟨false,4084471710440⟩,⟨false,4085709974792⟩⟩,
        ⟨⟨true,411300854786⟩,⟨true,410958103565⟩⟩,
        ⟨⟨false,41966995771⟩,⟨false,42024210049⟩⟩, ⟨⟨true,4352636674⟩,⟨true,4344415989⟩⟩,
        ⟨⟨false,455310197⟩,⟨false,456413156⟩⟩, ⟨⟨true,48390562⟩,⟨true,48247893⟩⟩,
        ⟨⟨false,5163083⟩,⟨false,5181214⟩⟩, ⟨⟨true,559635⟩,⟨true,557289⟩⟩,
        ⟨⟨false,60567⟩,⟨false,60962⟩⟩, ⟨⟨true,6743⟩,⟨true,6569⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4105532912824⟩,⟨false,4106758550870⟩⟩,
        ⟨⟨true,413481117335⟩,⟨true,413138468840⟩⟩,
        ⟨⟨false,42195516739⟩,⟨false,42252846061⟩⟩, ⟨⟨true,4376878971⟩,⟨true,4368632769⟩⟩,
        ⟨⟨false,457901801⟩,⟨false,459008918⟩⟩, ⟨⟨true,48670924⟩,⟨true,48527660⟩⟩,
        ⟨⟨false,5193513⟩,⟨false,5211730⟩⟩, ⟨⟨true,562977⟩,⟨true,560621⟩⟩,
        ⟨⟨false,60931⟩,⟨false,61331⟩⟩, ⟨⟨true,6789⟩,⟨true,6605⟩⟩,
        ⟨⟨false,663⟩,⟨false,813⟩⟩, ⟨⟨true,163⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4792176401975⟩,⟨false,4793549493706⟩⟩, [
        ⟨⟨false,4769504893854⟩,⟨false,4770892399764⟩⟩,
        ⟨⟨true,458166847492⟩,⟨true,457777570039⟩⟩,
        ⟨⟨false,45179104688⟩,⟨false,45242086023⟩⟩, ⟨⟨true,4574410296⟩,⟨true,4565609369⟩⟩,
        ⟨⟨false,470597627⟩,⟨false,471753773⟩⟩, ⟨⟨true,49455517⟩,⟨true,49308194⟩⟩,
        ⟨⟨false,5236862⟩,⟨false,5255414⟩⟩, ⟨⟨true,564842⟩,⟨true,562420⟩⟩,
        ⟨⟨false,60904⟩,⟨false,61351⟩⟩, ⟨⟨true,6792⟩,⟨true,6570⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4792176401975⟩,⟨false,4793549493706⟩⟩,
        ⟨⟨true,460457969247⟩,⟨true,460068825334⟩⟩,
        ⟨⟨false,45415289692⟩,⟨false,45478390519⟩⟩, ⟨⟨true,4599184939⟩,⟨true,4590357717⟩⟩,
        ⟨⟨false,473226223⟩,⟨false,474386622⟩⟩, ⟨⟨true,49738467⟩,⟨true,49590546⟩⟩,
        ⟨⟨false,5267474⟩,⟨false,5286111⟩⟩, ⟨⟨true,568195⟩,⟨true,565765⟩⟩,
        ⟨⟨false,61269⟩,⟨false,61720⟩⟩, ⟨⟨true,6838⟩,⟨true,6606⟩⟩,
        ⟨⟨false,647⟩,⟨false,845⟩⟩, ⟨⟨true,195⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5280078224389⟩,⟨false,5281537633682⟩⟩, [
        ⟨⟨false,5256700198824⟩,⟨false,5258175075894⟩⟩,
        ⟨⟨true,484319969218⟩,⟨true,483900165413⟩⟩,
        ⟨⟨false,46588490652⟩,⟨false,46654568995⟩⟩, ⟨⟨true,4651161332⟩,⟨true,4642110520⟩⟩,
        ⟨⟨false,474774369⟩,⟨false,475948816⟩⟩, ⟨⟨true,49686118⟩,⟨true,49537496⟩⟩,
        ⟨⟨false,5249502⟩,⟨false,5268172⟩⟩, ⟨⟨true,565573⟩,⟨true,563099⟩⟩,
        ⟨⟨false,60919⟩,⟨false,61414⟩⟩, ⟨⟨true,6824⟩,⟨true,6554⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5280078224389⟩,⟨false,5281537633682⟩⟩,
        ⟨⟨true,486649424861⟩,⟨true,486229770355⟩⟩,
        ⟨⟨false,46826769447⟩,⟨false,46892968763⟩⟩, ⟨⟨true,4676051143⟩,⟨true,4666973827⟩⟩,
        ⟨⟨false,477409309⟩,⟨false,478588030⟩⟩, ⟨⟨true,49969424⟩,⟨true,49820196⟩⟩,
        ⟨⟨false,5280136⟩,⟨false,5298891⟩⟩, ⟨⟨true,568927⟩,⟨true,566445⟩⟩,
        ⟨⟨false,61284⟩,⟨false,61783⟩⟩, ⟨⟨true,6870⟩,⟨true,6590⟩⟩,
        ⟨⟨false,631⟩,⟨false,877⟩⟩, ⟨⟨true,227⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5623889919007⟩,⟨false,5625397163864⟩⟩, [
        ⟨⟨false,5600249133259⟩,⟨false,5601772402131⟩⟩,
        ⟨⟨true,497677190181⟩,⟨true,497237282225⟩⟩,
        ⟨⟨false,47112474647⟩,⟨false,47180093924⟩⟩, ⟨⟨true,4672074969⟩,⟨true,4662931662⟩⟩,
        ⟨⟨false,475610580⟩,⟨false,476790084⟩⟩, ⟨⟨true,49720313⟩,⟨true,49571400⟩⟩,
        ⟨⟨false,5250869⟩,⟨false,5269596⟩⟩, ⟨⟨true,565656⟩,⟨true,563131⟩⟩,
        ⟨⟨false,60903⟩,⟨false,61446⟩⟩, ⟨⟨true,6856⟩,⟨true,6538⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5623889919007⟩,⟨false,5625397163864⟩⟩,
        ⟨⟨true,500017080726⟩,⟨true,499577328133⟩⟩,
        ⟨⟨false,47351172774⟩,⟨false,47418913448⟩⟩, ⟨⟨true,4696981836⟩,⟨true,4687811976⟩⟩,
        ⟨⟨false,478246213⟩,⟨false,479429997⟩⟩, ⟨⟨true,50003647⟩,⟨true,49854129⟩⟩,
        ⟨⟨false,5281504⟩,⟨false,5300315⟩⟩, ⟨⟨true,569010⟩,⟨true,566478⟩⟩,
        ⟨⟨false,61268⟩,⟨false,61815⟩⟩, ⟨⟨true,6902⟩,⟨true,6574⟩⟩,
        ⟨⟨false,615⟩,⟨false,909⟩⟩, ⟨⟨true,259⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5864157911439⟩,⟨false,5865689518752⟩⟩, [
        ⟨⟨false,5840445709315⟩,⟨false,5841993581789⟩⟩,
        ⟨⟨true,503444799091⟩,⟨true,502991558016⟩⟩,
        ⟨⟨false,47254711677⟩,⟨false,47322992845⟩⟩, ⟨⟨true,4675715838⟩,⟨true,4666546797⟩⟩,
        ⟨⟨false,475704686⟩,⟨false,476885139⟩⟩, ⟨⟨true,49722867⟩,⟨true,49573881⟩⟩,
        ⟨⟨false,5250912⟩,⟨false,5269688⟩⟩, ⟨⟨true,565688⟩,⟨true,563115⟩⟩,
        ⟨⟨false,60887⟩,⟨false,61478⟩⟩, ⟨⟨true,6888⟩,⟨true,6522⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5864157911439⟩,⟨false,5865689518752⟩⟩,
        ⟨⟨true,505786503256⟩,⟨true,505333418925⟩⟩,
        ⟨⟨false,47493457052⟩,⟨false,47561859714⟩⟩, ⟨⟨true,4700623970⟩,⟨true,4691428363⟩⟩,
        ⟨⟨false,478340355⟩,⟨false,479525088⟩⟩, ⟨⟨true,50006202⟩,⟨true,49856610⟩⟩,
        ⟨⟨false,5281547⟩,⟨false,5300407⟩⟩, ⟨⟨true,569042⟩,⟨true,566462⟩⟩,
        ⟨⟨false,61252⟩,⟨false,61847⟩⟩, ⟨⟨true,6934⟩,⟨true,6558⟩⟩,
        ⟨⟨false,599⟩,⟨false,941⟩⟩, ⟨⟨true,291⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6030674790869⟩,⟨false,6032217006655⟩⟩, [
        ⟨⟨false,6006954201307⟩,⟨false,6008512739201⟩⟩,
        ⟨⟨true,504956238229⟩,⟨true,504494066737⟩⟩,
        ⟨⟨false,47271335865⟩,⟨false,47339803244⟩⟩, ⟨⟨true,4675922847⟩,⟨true,4666750376⟩⟩,
        ⟨⟨false,475707309⟩,⟨false,476887861⟩⟩, ⟨⟨true,49722930⟩,⟨true,49573896⟩⟩,
        ⟨⟨false,5250896⟩,⟨false,5269720⟩⟩, ⟨⟨true,565720⟩,⟨true,563099⟩⟩,
        ⟨⟨false,60871⟩,⟨false,61510⟩⟩, ⟨⟨true,6920⟩,⟨true,6506⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6030674790869⟩,⟨false,6032217006655⟩⟩,
        ⟨⟨true,507298045048⟩,⟨true,506836030288⟩⟩,
        ⟨⟨false,47510082570⟩,⟨false,47578671455⟩⟩, ⟨⟨true,4700830995⟩,⟨true,4691631961⟩⟩,
        ⟨⟨false,478342978⟩,⟨false,479527810⟩⟩, ⟨⟨true,50006265⟩,⟨true,49856625⟩⟩,
        ⟨⟨false,5281531⟩,⟨false,5300439⟩⟩, ⟨⟨true,569074⟩,⟨true,566446⟩⟩,
        ⟨⟨false,61236⟩,⟨false,61879⟩⟩, ⟨⟨true,6966⟩,⟨true,6542⟩⟩,
        ⟨⟨false,583⟩,⟨false,973⟩⟩, ⟨⟨true,323⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6145120517774⟩,⟨false,6146669982677⟩⟩, [
        ⟨⟨false,6121396820737⟩,⟨false,6122962636239⟩⟩,
        ⟨⟨true,504278306820⟩,⟨true,503810069364⟩⟩,
        ⟨⟨false,47277481519⟩,⟨false,47346030201⟩⟩, ⟨⟨true,4675860020⟩,⟨true,4666686317⟩⟩,
        ⟨⟨false,475707978⟩,⟨false,476888592⟩⟩, ⟨⟨true,49722943⟩,⟨true,49573861⟩⟩,
        ⟨⟨false,5250880⟩,⟨false,5269752⟩⟩, ⟨⟨true,565737⟩,⟨true,563068⟩⟩,
        ⟨⟨false,60855⟩,⟨false,61542⟩⟩, ⟨⟨true,6937⟩,⟨true,6475⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6145120517774⟩,⟨false,6146669982677⟩⟩,
        ⟨⟨true,506620081777⟩,⟨true,506152001332⟩⟩,
        ⟨⟨false,47516228572⟩,⟨false,47584898760⟩⟩, ⟨⟨true,4700768165⟩,⟨true,4691567898⟩⟩,
        ⟨⟨false,478343647⟩,⟨false,479528541⟩⟩, ⟨⟨true,50006278⟩,⟨true,49856590⟩⟩,
        ⟨⟨false,5281515⟩,⟨false,5300471⟩⟩, ⟨⟨true,569091⟩,⟨true,566415⟩⟩,
        ⟨⟨false,61220⟩,⟨false,61911⟩⟩, ⟨⟨true,6983⟩,⟨true,6511⟩⟩,
        ⟨⟨false,567⟩,⟨false,1005⟩⟩, ⟨⟨true,340⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6223124857246⟩,⟨false,6224682544573⟩⟩, [
        ⟨⟨false,6199383159539⟩,⟨false,6200957277383⟩⟩,
        ⟨⟨true,502641269980⟩,⟨true,502168848395⟩⟩,
        ⟨⟨false,47313314674⟩,⟨false,47382030284⟩⟩, ⟨⟨true,4675045539⟩,⟨true,4665866011⟩⟩,
        ⟨⟨false,475727099⟩,⟨false,476907926⟩⟩, ⟨⟨true,49722503⟩,⟨true,49573369⟩⟩,
        ⟨⟨false,5250870⟩,⟨false,5269790⟩⟩, ⟨⟨true,565753⟩,⟨true,563036⟩⟩,
        ⟨⟨false,60839⟩,⟨false,61574⟩⟩, ⟨⟨true,6953⟩,⟨true,6443⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6223124857246⟩,⟨false,6224682544573⟩⟩,
        ⟨⟨true,504982635654⟩,⟨true,504510372142⟩⟩,
        ⟨⟨false,47552071342⟩,⟨false,47620908455⟩⟩, ⟨⟨true,4699953452⟩,⟨true,4690747360⟩⟩,
        ⟨⟨false,478362776⟩,⟨false,479547881⟩⟩, ⟨⟨true,50005838⟩,⟨true,49856098⟩⟩,
        ⟨⟨false,5281505⟩,⟨false,5300509⟩⟩, ⟨⟨true,569107⟩,⟨true,566383⟩⟩,
        ⟨⟨false,61204⟩,⟨false,61943⟩⟩, ⟨⟨true,6999⟩,⟨true,6479⟩⟩,
        ⟨⟨false,551⟩,⟨false,1037⟩⟩, ⟨⟨true,356⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6275850873016⟩,⟨false,6277416352662⟩⟩, [
        ⟨⟨false,6252074185182⟩,⟨false,6253656188266⟩⟩,
        ⟨⟨true,500737803040⟩,⟨true,500262458666⟩⟩,
        ⟨⟨false,47383077432⟩,⟨false,47451993229⟩⟩, ⟨⟨true,4672452576⟩,⟨true,4663262132⟩⟩,
        ⟨⟨false,475824754⟩,⟨false,477006175⟩⟩, ⟨⟨true,49718798⟩,⟨true,49569595⟩⟩,
        ⟨⟨false,5250991⟩,⟨false,5269959⟩⟩, ⟨⟨true,565769⟩,⟨true,563004⟩⟩,
        ⟨⟨false,60823⟩,⟨false,61606⟩⟩, ⟨⟨true,6969⟩,⟨true,6411⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6275850873016⟩,⟨false,6277416352662⟩⟩,
        ⟨⟨true,503077868188⟩,⟨true,502602683587⟩⟩,
        ⟨⟨false,47621883097⟩,⟨false,47690920395⟩⟩, ⟨⟨true,4697358620⟩,⟨true,4688141609⟩⟩,
        ⟨⟨false,478460505⟩,⟨false,479646201⟩⟩, ⟨⟨true,50002132⟩,⟨true,49852320⟩⟩,
        ⟨⟨false,5281626⟩,⟨false,5300678⟩⟩, ⟨⟨true,569123⟩,⟨true,566351⟩⟩,
        ⟨⟨false,61188⟩,⟨false,61975⟩⟩, ⟨⟨true,7015⟩,⟨true,6447⟩⟩,
        ⟨⟨false,535⟩,⟨false,1069⟩⟩, ⟨⟨true,372⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6311195072985⟩,⟨false,6312767284942⟩⟩, [
        ⟨⟨false,6287371434425⟩,⟨false,6288960255600⟩⟩,
        ⟨⟨true,498926195596⟩,⟨true,498448787148⟩⟩,
        ⟨⟨false,47476729839⟩,⟨false,47545844037⟩⟩, ⟨⟨true,4667576224⟩,⟨true,4658370952⟩⟩,
        ⟨⟨false,476080430⟩,⟨false,477262907⟩⟩, ⟨⟨true,49705322⟩,⟨true,49556007⟩⟩,
        ⟨⟨false,5251686⟩,⟨false,5270704⟩⟩, ⟨⟨true,565754⟩,⟨true,562941⟩⟩,
        ⟨⟨false,60807⟩,⟨false,61638⟩⟩, ⟨⟨true,6985⟩,⟨true,6379⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6311195072985⟩,⟨false,6312767284942⟩⟩,
        ⟨⟨true,501263816184⟩,⟨true,500786569481⟩⟩,
        ⟨⟨false,47715663691⟩,⟨false,47784899393⟩⟩, ⟨⟨true,4692475502⟩,⟨true,4683243654⟩⟩,
        ⟨⟨false,478716542⟩,⟨false,479903292⟩⟩, ⟨⟨true,49988637⟩,⟨true,49838710⟩⟩,
        ⟨⟨false,5282323⟩,⟨false,5301424⟩⟩, ⟨⟨true,569108⟩,⟨true,566288⟩⟩,
        ⟨⟨false,61172⟩,⟨false,62007⟩⟩, ⟨⟨true,7031⟩,⟨true,6415⟩⟩,
        ⟨⟨false,519⟩,⟨false,1101⟩⟩, ⟨⟨true,388⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6334691312698⟩,⟨false,6336269010524⟩⟩, [
        ⟨⟨false,6310815335711⟩,⟨false,6312409712936⟩⟩,
        ⟨⟨true,497365104102⟩,⟨true,496886225974⟩⟩,
        ⟨⟨false,47581128589⟩,⟨false,47650421603⟩⟩, ⟨⟨true,4660564156⟩,⟨true,4651341699⟩⟩,
        ⟨⟨false,476553414⟩,⟨false,477737422⟩⟩, ⟨⟨true,49673303⟩,⟨true,49523819⟩⟩,
        ⟨⟨false,5253842⟩,⟨false,5272918⟩⟩, ⟨⟨true,565630⟩,⟨true,562766⟩⟩,
        ⟨⟨false,60793⟩,⟨false,61672⟩⟩, ⟨⟨true,7001⟩,⟨true,6347⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6334691312698⟩,⟨false,6336269010524⟩⟩,
        ⟨⟨true,499699209414⟩,⟨true,499220494900⟩⟩,
        ⟨⟨false,47820299574⟩,⟨false,47889714130⟩⟩, ⟨⟨true,4685447369⟩,⟨true,4676198328⟩⟩,
        ⟨⟨false,479190619⟩,⟨false,480378900⟩⟩, ⟨⟨true,49956544⟩,⟨true,49806444⟩⟩,
        ⟨⟨false,5284485⟩,⟨false,5303642⟩⟩, ⟨⟨true,568984⟩,⟨true,566113⟩⟩,
        ⟨⟨false,61158⟩,⟨false,62041⟩⟩, ⟨⟨true,7047⟩,⟨true,6383⟩⟩,
        ⟨⟨false,503⟩,⟨false,1133⟩⟩, ⟨⟨true,404⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6350181817832⟩,⟨false,6351763803273⟩⟩, [
        ⟨⟨false,6326253741727⟩,⟨false,6327852459372⟩⟩,
        ⟨⟨true,496100449075⟩,⟨true,495620508937⟩⟩,
        ⟨⟨false,47685020544⟩,⟨false,47754466032⟩⟩, ⟨⟨true,4652004636⟩,⟨true,4642764371⟩⟩,
        ⟨⟨false,477260646⟩,⟨false,478446569⟩⟩, ⟨⟨true,49614724⟩,⟨true,49465000⟩⟩,
        ⟨⟨false,5258687⟩,⟨false,5277831⟩⟩, ⟨⟨true,565249⟩,⟨true,562333⟩⟩,
        ⟨⟨false,60803⟩,⟨false,61730⟩⟩, ⟨⟨true,7017⟩,⟨true,6315⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6350181817832⟩,⟨false,6351763803273⟩⟩,
        ⟨⟨true,498430261962⟩,⟨true,497950487176⟩⟩,
        ⟨⟨false,47924546190⟩,⟨false,47994113311⟩⟩, ⟨⟨true,4676858462⟩,⟨true,4667591586⟩⟩,
        ⟨⟨false,479900292⟩,⟨false,481090496⟩⟩, ⟨⟨true,49897758⟩,⟨true,49747420⟩⟩,
        ⟨⟨false,5289349⟩,⟨false,5308572⟩⟩, ⟨⟨true,568600⟩,⟨true,565679⟩⟩,
        ⟨⟨false,61168⟩,⟨false,62099⟩⟩, ⟨⟨true,7063⟩,⟨true,6351⟩⟩,
        ⟨⟨false,487⟩,⟨false,1165⟩⟩, ⟨⟨true,420⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6360309727104⟩,⟨false,6361894957647⟩⟩, [
        ⟨⟨false,6336333667600⟩,⟨false,6337935667473⟩⟩,
        ⟨⟨true,495119606269⟩,⟨true,494638885383⟩⟩,
        ⟨⟨false,47780658183⟩,⟨false,47850229025⟩⟩, ⟨⟨true,4642660197⟩,⟨true,4633402761⟩⟩,
        ⟨⟨false,478175544⟩,⟨false,479363632⟩⟩, ⟨⟨true,49524987⟩,⟨true,49374959⟩⟩,
        ⟨⟨false,5267485⟩,⟨false,5286709⟩⟩, ⟨⟨true,564402⟩,⟨true,561436⟩⟩,
        ⟨⟨false,60864⟩,⟨false,61839⟩⟩, ⟨⟨true,7033⟩,⟨true,6283⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6360309727104⟩,⟨false,6361894957647⟩⟩,
        ⟨⟨true,497444730751⟩,⟨true,496964176496⟩⟩,
        ⟨⟨false,48020642863⟩,⟨false,48090335469⟩⟩, ⟨⟨true,4667468985⟩,⟨true,4658184903⟩⟩,
        ⟨⟨false,480819619⟩,⟨false,482011992⟩⟩, ⟨⟨true,49807581⟩,⟨true,49656942⟩⟩,
        ⟨⟨false,5298193⟩,⟨false,5317492⟩⟩, ⟨⟨true,567750⟩,⟨true,564778⟩⟩,
        ⟨⟨false,61230⟩,⟨false,62209⟩⟩, ⟨⟨true,7079⟩,⟨true,6319⟩⟩,
        ⟨⟨false,471⟩,⟨false,1197⟩⟩, ⟨⟨true,436⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6366876636582⟩,⟨false,6368464259745⟩⟩, [
        ⟨⟨false,6342858859640⟩,⟨false,6344463276572⟩⟩,
        ⟨⟨true,494383830421⟩,⟨true,493902538041⟩⟩,
        ⟨⟨false,47863751474⟩,⟨false,47933422582⟩⟩, ⟨⟨true,4633261801⟩,⟨true,4623988685⟩⟩,
        ⟨⟨false,479240205⟩,⟨false,480430584⟩⟩, ⟨⟨true,49404211⟩,⟨true,49253831⟩⟩,
        ⟨⟨false,5281189⟩,⟨false,5300499⟩⟩, ⟨⟨true,562863⟩,⟨true,559845⟩⟩,
        ⟨⟨false,61018⟩,⟨false,62041⟩⟩, ⟨⟨true,7037⟩,⟨true,6239⟩⟩,
        ⟨⟨false,450⟩,⟨false,1224⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6366876636582⟩,⟨false,6368464259745⟩⟩,
        ⟨⟨true,496704236270⟩,⟨true,496223111249⟩⟩,
        ⟨⟨false,48104270692⟩,⟨false,48174063738⟩⟩, ⟨⟨true,4658009941⟩,⟨true,4648710132⟩⟩,
        ⟨⟨false,481891172⟩,⟨false,483085842⟩⟩, ⟨⟨true,49686021⟩,⟨true,49535029⟩⟩,
        ⟨⟨false,5311986⟩,⟨false,5331375⟩⟩, ⟨⟨true,566202⟩,⟨true,563176⟩⟩,
        ⟨⟨false,61384⟩,⟨false,62413⟩⟩, ⟨⟨true,7083⟩,⟨true,6274⟩⟩,
        ⟨⟨false,455⟩,⟨false,1229⟩⟩, ⟨⟨true,452⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5266147395367⟩,⟨false,5272490048210⟩⟩, [
        ⟨⟨false,5234390103615⟩,⟨false,5240737397242⟩⟩,
        ⟨⟨true,576049747723⟩,⟨true,574914635109⟩⟩,
        ⟨⟨false,63230373762⟩,⟨false,63404054920⟩⟩, ⟨⟨true,6988077992⟩,⟨true,6963497312⟩⟩,
        ⟨⟨false,767894709⟩,⟨false,771215037⟩⟩, ⟨⟨true,85224191⟩,⟨true,84789292⟩⟩,
        ⟨⟨false,9374250⟩,⟨false,9430014⟩⟩, ⟨⟨true,1044770⟩,⟨true,1037705⟩⟩,
        ⟨⟨false,114998⟩,⟨false,115912⟩⟩, ⟨⟨true,12894⟩,⟨true,12743⟩⟩,
        ⟨⟨false,1392⟩,⟨false,1456⟩⟩, ⟨⟨true,185⟩,⟨true,132⟩⟩], [
        ⟨⟨false,5266147395367⟩,⟨false,5272490048210⟩⟩,
        ⟨⟨true,579549395371⟩,⟨true,578412060805⟩⟩,
        ⟨⟨false,63616052913⟩,⟨false,63790284553⟩⟩, ⟨⟨true,7030759169⟩,⟨true,7006083519⟩⟩,
        ⟨⟨false,772603054⟩,⟨false,775937718⟩⟩, ⟨⟨true,85747422⟩,⟨true,85310504⟩⟩,
        ⟨⟨false,9432020⟩,⟨false,9488057⟩⟩, ⟨⟨true,1051216⟩,⟨true,1044114⟩⟩,
        ⟨⟨false,115710⟩,⟨false,116630⟩⟩, ⟨⟨true,12972⟩,⟨true,12820⟩⟩,
        ⟨⟨false,1403⟩,⟨false,1467⟩⟩, ⟨⟨true,185⟩,⟨true,133⟩⟩, ⟨⟨true,9⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8601168417490⟩,⟨false,8611032479607⟩⟩, [
        ⟨⟨false,8554121369957⟩,⟨false,8563996182184⟩⟩,
        ⟨⟨true,894363802980⟩,⟨true,892627494260⟩⟩,
        ⟨⟨false,93691493655⟩,⟨false,93948507828⟩⟩, ⟨⟨true,9924268441⟩,⟨true,9889175424⟩⟩,
        ⟨⟨false,1049386498⟩,⟨false,1053963611⟩⟩, ⟨⟨true,112499440⟩,⟨true,111919355⟩⟩,
        ⟨⟨false,11993434⟩,⟨false,12065605⟩⟩, ⟨⟨true,1299885⟩,⟨true,1290969⟩⟩,
        ⟨⟨false,139513⟩,⟨false,140661⟩⟩, ⟨⟨true,15320⟩,⟨true,15100⟩⟩,
        ⟨⟨false,1600⟩,⟨false,1715⟩⟩, ⟨⟨true,234⟩,⟨true,128⟩⟩], [
        ⟨⟨false,8601168417490⟩,⟨false,8611032479607⟩⟩,
        ⟨⟨true,899332656425⟩,⟨true,897593455625⟩⟩,
        ⟨⟨false,94218467879⟩,⟨false,94476219879⟩⟩, ⟨⟨true,9980597777⟩,⟨true,9945379704⟩⟩,
        ⟨⟨false,1055409574⟩,⟨false,1060005106⟩⟩, ⟨⟨true,113150322⟩,⟨true,112567702⟩⟩,
        ⟨⟨false,12063521⟩,⟨false,12136020⟩⟩, ⟨⟨true,1307531⟩,⟨true,1298573⟩⟩,
        ⟨⟨false,140340⟩,⟨false,141496⟩⟩, ⟨⟨true,15409⟩,⟨true,15186⟩⟩,
        ⟨⟨false,1611⟩,⟨false,1727⟩⟩, ⟨⟨true,234⟩,⟨true,129⟩⟩, ⟨⟨true,25⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10695181996443⟩,⟨false,10706946222652⟩⟩, [
        ⟨⟨false,10641163828467⟩,⟨false,10652943632057⟩⟩,
        ⟨⟨true,1064753583570⟩,⟨true,1062704958276⟩⟩,
        ⟨⟨false,107586178308⟩,⟨false,107881797359⟩⟩,
        ⟨⟨true,11066464758⟩,⟨true,11027116711⟩⟩, ⟨⟨false,1142806578⟩,⟨false,1147824573⟩⟩,
        ⟨⟨true,120230960⟩,⟨true,119606883⟩⟩, ⟨⟨false,12627488⟩,⟨false,12703961⟩⟩,
        ⟨⟨true,1352725⟩,⟨true,1343369⟩⟩, ⟨⟨false,143832⟩,⟨false,145066⟩⟩,
        ⟨⟨true,15709⟩,⟨true,15436⟩⟩, ⟨⟨false,1604⟩,⟨false,1769⟩⟩, ⟨⟨true,266⟩,⟨true,112⟩⟩], [
        ⟨⟨false,10695181996443⟩,⟨false,10706946222652⟩⟩,
        ⟨⟨true,1070293511757⟩,⟨true,1068241841591⟩⟩,
        ⟨⟨false,108160023106⟩,⟨false,108456438382⟩⟩,
        ⟨⟨true,11126659748⟩,⟨true,11087178006⟩⟩, ⟨⟨false,1149147784⟩,⟨false,1154185234⟩⟩,
        ⟨⟨true,120908250⟩,⟨true,120281527⟩⟩, ⟨⟨false,12699752⟩,⟨false,12776570⟩⟩,
        ⟨⟨true,1360552⟩,⟨true,1351153⟩⟩, ⟨⟨false,144675⟩,⟨false,145914⟩⟩,
        ⟨⟨true,15798⟩,⟨true,15525⟩⟩, ⟨⟨false,1615⟩,⟨false,1781⟩⟩, ⟨⟨true,266⟩,⟨true,113⟩⟩,
        ⟨⟨true,41⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11998756215613⟩,⟨false,12011509901266⟩⟩, [
        ⟨⟨false,11941781399157⟩,⟨false,11954553781987⟩⟩,
        ⟨⟨true,1152311203969⟩,⟨true,1150102974327⟩⟩,
        ⟨⟨false,113480966557⟩,⟨false,113793771830⟩⟩,
        ⟨⟨true,11467112088⟩,⟨true,11426155321⟩⟩, ⟨⟨false,1169914806⟩,⟨false,1175073097⟩⟩,
        ⟨⟨true,122090617⟩,⟨true,121454778⟩⟩, ⟨⟨false,12753860⟩,⟨false,12831321⟩⟩,
        ⟨⟨true,1361492⟩,⟨true,1352021⟩⟩, ⟨⟨false,144407⟩,⟨false,145691⟩⟩,
        ⟨⟨true,15776⟩,⟨true,15453⟩⟩, ⟨⟨false,1588⟩,⟨false,1801⟩⟩, ⟨⟨true,298⟩,⟨true,96⟩⟩], [
        ⟨⟨false,11998756215613⟩,⟨false,12011509901266⟩⟩,
        ⟨⟨true,1158051291405⟩,⟨true,1155840004502⟩⟩,
        ⟨⟨false,114068408191⟩,⟨false,114382026063⟩⟩,
        ⟨⟨true,11528236150⟩,⟨true,11487143496⟩⟩, ⟨⟨false,1176319405⟩,⟨false,1181497379⟩⟩,
        ⟨⟨true,122772277⟩,⟨true,122133774⟩⟩, ⟨⟨false,12826423⟩,⟨false,12904231⟩⟩,
        ⟨⟨true,1369338⟩,⟨true,1359826⟩⟩, ⟨⟨false,145250⟩,⟨false,146541⟩⟩,
        ⟨⟨true,15865⟩,⟨true,15543⟩⟩, ⟨⟨false,1599⟩,⟨false,1813⟩⟩, ⟨⟨true,298⟩,⟨true,97⟩⟩,
        ⟨⟨true,57⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12803332787603⟩,⟨false,12816577840201⟩⟩, [
        ⟨⟨false,12745226843532⟩,⟨false,12758492324801⟩⟩,
        ⟨⟨true,1194829911595⟩,⟨true,1192541328224⟩⟩,
        ⟨⟨false,115736242427⟩,⟨false,116056294471⟩⟩,
        ⟨⟨true,11588221731⟩,⟨true,11546713549⟩⟩, ⟨⟨false,1176395959⟩,⟨false,1181593007⟩⟩,
        ⟨⟨true,122443548⟩,⟨true,121805076⟩⟩, ⟨⟨false,12772875⟩,⟨false,12850539⟩⟩,
        ⟨⟨true,1362567⟩,⟨true,1353036⟩⟩, ⟨⟨false,144439⟩,⟨false,145772⟩⟩,
        ⟨⟨true,15808⟩,⟨true,15437⟩⟩, ⟨⟨false,1572⟩,⟨false,1833⟩⟩, ⟨⟨true,330⟩,⟨true,80⟩⟩], [
        ⟨⟨false,12803332787603⟩,⟨false,12816577840201⟩⟩,
        ⟨⟨true,1200630454898⟩,⟨true,1198338824170⟩⟩,
        ⟨⟨false,116326934684⟩,⟨false,116647803370⟩⟩,
        ⟨⟨true,11649521969⟩,⟨true,11607877425⟩⟩, ⟨⟨false,1182810105⟩,⟨false,1188026874⟩⟩,
        ⟨⟨true,123125731⟩,⟨true,122484595⟩⟩, ⟨⟨false,12845470⟩,⟨false,12923480⟩⟩,
        ⟨⟨true,1370413⟩,⟨true,1360843⟩⟩, ⟨⟨false,145282⟩,⟨false,146623⟩⟩,
        ⟨⟨true,15897⟩,⟨true,15527⟩⟩, ⟨⟨false,1583⟩,⟨false,1845⟩⟩, ⟨⟨true,330⟩,⟨true,81⟩⟩,
        ⟨⟨true,73⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13295683251411⟩,⟨false,13309155998522⟩⟩, [
        ⟨⟨false,13237209811233⟩,⟨false,13250703809031⟩⟩,
        ⟨⟨true,1213743376071⟩,⟨true,1211414677877⟩⟩,
        ⟨⟨false,116468715613⟩,⟨false,116791590509⟩⟩,
        ⟨⟨true,11617125818⟩,⟨true,11575455216⟩⟩, ⟨⟨false,1177535416⟩,⟨false,1182741061⟩⟩,
        ⟨⟨true,122489602⟩,⟨true,121850667⟩⟩, ⟨⟨false,12774693⟩,⟨false,12852425⟩⟩,
        ⟨⟨true,1362667⟩,⟨true,1353086⟩⟩, ⟨⟨false,144423⟩,⟨false,145804⟩⟩,
        ⟨⟨true,15840⟩,⟨true,15421⟩⟩, ⟨⟨false,1556⟩,⟨false,1865⟩⟩, ⟨⟨true,362⟩,⟨true,64⟩⟩], [
        ⟨⟨false,13295683251411⟩,⟨false,13309155998522⟩⟩,
        ⟨⟨true,1219558333521⟩,⟨true,1217226593934⟩⟩,
        ⟨⟨false,117059979553⟩,⟨false,117383671939⟩⟩,
        ⟨⟨true,11678449015⟩,⟨true,11636641973⟩⟩, ⟨⟨false,1183950486⟩,⟨false,1189175853⟩⟩,
        ⟨⟨true,123171824⟩,⟨true,122530223⟩⟩, ⟨⟨false,12847291⟩,⟨false,12925366⟩⟩,
        ⟨⟨true,1370513⟩,⟨true,1360895⟩⟩, ⟨⟨false,145266⟩,⟨false,146655⟩⟩,
        ⟨⟨true,15929⟩,⟨true,15511⟩⟩, ⟨⟨false,1567⟩,⟨false,1877⟩⟩, ⟨⟨true,362⟩,⟨true,65⟩⟩,
        ⟨⟨true,89⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13594398001896⟩,⟨false,13607964630245⟩⟩, [
        ⟨⟨false,13535836828229⟩,⟨false,13549425017451⟩⟩,
        ⟨⟨true,1220877275306⟩,⟨true,1218528473407⟩⟩,
        ⟨⟨false,116643367227⟩,⟨false,116967195537⟩⟩,
        ⟨⟨true,11621565837⟩,⟨true,11579859031⟩⟩, ⟨⟨false,1177649028⟩,⟨false,1182855964⟩⟩,
        ⟨⟨true,122492652⟩,⟨true,121853638⟩⟩, ⟨⟨false,12774749⟩,⟨false,12852531⟩⟩,
        ⟨⟨true,1362699⟩,⟨true,1353070⟩⟩, ⟨⟨false,144407⟩,⟨false,145836⟩⟩,
        ⟨⟨true,15872⟩,⟨true,15405⟩⟩, ⟨⟨false,1540⟩,⟨false,1897⟩⟩, ⟨⟨true,394⟩,⟨true,48⟩⟩], [
        ⟨⟨false,13594398001896⟩,⟨false,13607964630245⟩⟩,
        ⟨⟨true,1226694443366⟩,⟨true,1224342601499⟩⟩,
        ⟨⟨false,117234688240⟩,⟨false,117559334173⟩⟩,
        ⟨⟨true,11682890546⟩,⟨true,11641047290⟩⟩, ⟨⟨false,1184064137⟩,⟨false,1189290798⟩⟩,
        ⟨⟨true,123174876⟩,⟨true,122533195⟩⟩, ⟨⟨false,12847347⟩,⟨false,12925472⟩⟩,
        ⟨⟨true,1370545⟩,⟨true,1360879⟩⟩, ⟨⟨false,145250⟩,⟨false,146687⟩⟩,
        ⟨⟨true,15961⟩,⟨true,15495⟩⟩, ⟨⟨false,1551⟩,⟨false,1909⟩⟩, ⟨⟨true,394⟩,⟨true,49⟩⟩,
        ⟨⟨true,105⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13774084039867⟩,⟨false,13787680527300⟩⟩, [
        ⟨⟨false,13715513597533⟩,⟨false,13729131709315⟩⟩,
        ⟨⟨true,1222540699541⟩,⟨true,1220181585978⟩⟩,
        ⟨⟨false,116661732126⟩,⟨false,116985776951⟩⟩,
        ⟨⟨true,11621794414⟩,⟨true,11580083622⟩⟩, ⟨⟨false,1177651912⟩,⟨false,1182858955⟩⟩,
        ⟨⟨true,122492719⟩,⟨true,121853656⟩⟩, ⟨⟨false,12774733⟩,⟨false,12852563⟩⟩,
        ⟨⟨true,1362731⟩,⟨true,1353054⟩⟩, ⟨⟨false,144391⟩,⟨false,145868⟩⟩,
        ⟨⟨true,15904⟩,⟨true,15389⟩⟩, ⟨⟨false,1524⟩,⟨false,1929⟩⟩, ⟨⟨true,426⟩,⟨true,32⟩⟩], [
        ⟨⟨false,13774084039867⟩,⟨false,13787680527300⟩⟩,
        ⟨⟨true,1228357980903⟩,⟨true,1225995827356⟩⟩,
        ⟨⟨false,117253054604⟩,⟨false,117577917060⟩⟩,
        ⟨⟨true,11683119144⟩,⟨true,11641271902⟩⟩, ⟨⟨false,1184067021⟩,⟨false,1189293789⟩⟩,
        ⟨⟨true,123174943⟩,⟨true,122533213⟩⟩, ⟨⟨false,12847331⟩,⟨false,12925504⟩⟩,
        ⟨⟨true,1370577⟩,⟨true,1360863⟩⟩, ⟨⟨false,145234⟩,⟨false,146719⟩⟩,
        ⟨⟨true,15993⟩,⟨true,15479⟩⟩, ⟨⟨false,1535⟩,⟨false,1941⟩⟩, ⟨⟨true,426⟩,⟨true,33⟩⟩,
        ⟨⟨true,121⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13881240219762⟩,⟨false,13894853514465⟩⟩, [
        ⟨⟨false,13822667202746⟩,⟨false,13836302147920⟩⟩,
        ⟨⟨true,1221956919264⟩,⟨true,1219591853808⟩⟩,
        ⟨⟨false,116666818875⟩,⟨false,116990936454⟩⟩,
        ⟨⟨true,11621744486⟩,⟨true,11580032644⟩⟩, ⟨⟨false,1177652419⟩,⟨false,1182859521⟩⟩,
        ⟨⟨true,122492734⟩,⟨true,121853623⟩⟩, ⟨⟨false,12774717⟩,⟨false,12852595⟩⟩,
        ⟨⟨true,1362748⟩,⟨true,1353023⟩⟩, ⟨⟨false,144375⟩,⟨false,145900⟩⟩,
        ⟨⟨true,15921⟩,⟨true,15358⟩⟩, ⟨⟨false,1508⟩,⟨false,1961⟩⟩, ⟨⟨true,443⟩,⟨true,1⟩⟩], [
        ⟨⟨false,13881240219762⟩,⟨false,13894853514465⟩⟩,
        ⟨⟨true,1227774175288⟩,⟨true,1225406070075⟩⟩,
        ⟨⟨false,117258141620⟩,⟨false,117583076831⟩⟩,
        ⟨⟨true,11683069214⟩,⟨true,11641220921⟩⟩, ⟨⟨false,1184067528⟩,⟨false,1189294355⟩⟩,
        ⟨⟨true,123174958⟩,⟨true,122533180⟩⟩, ⟨⟨false,12847315⟩,⟨false,12925536⟩⟩,
        ⟨⟨true,1370594⟩,⟨true,1360832⟩⟩, ⟨⟨false,145218⟩,⟨false,146751⟩⟩,
        ⟨⟨true,16010⟩,⟨true,15448⟩⟩, ⟨⟨false,1519⟩,⟨false,1973⟩⟩, ⟨⟨true,443⟩,⟨true,2⟩⟩,
        ⟨⟨true,137⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13944592038650⟩,⟨false,13958225294698⟩⟩, [
        ⟨⟨false,13886005414957⟩,⟨false,13899660389537⟩⟩,
        ⟨⟨true,1220675505909⟩,⟨true,1218306474014⟩⟩,
        ⟨⟨false,116693885937⟩,⟨false,117018153208⟩⟩,
        ⟨⟨true,11621149914⟩,⟨true,11579433182⟩⟩, ⟨⟨false,1177665922⟩,⟨false,1182873204⟩⟩,
        ⟨⟨true,122492440⟩,⟨true,121853279⟩⟩, ⟨⟨false,12774704⟩,⟨false,12852630⟩⟩,
        ⟨⟨true,1362764⟩,⟨true,1352991⟩⟩, ⟨⟨false,144359⟩,⟨false,145932⟩⟩,
        ⟨⟨true,15937⟩,⟨true,15326⟩⟩, ⟨⟨false,1492⟩,⟨false,1993⟩⟩, ⟨⟨true,459⟩,⟨false,31⟩⟩], [
        ⟨⟨false,13944592038650⟩,⟨false,13958225294698⟩⟩,
        ⟨⟨true,1226492462996⟩,⟨true,1224120392127⟩⟩,
        ⟨⟨false,117285215481⟩,⟨false,117610300380⟩⟩,
        ⟨⟨true,11682474485⟩,⟨true,11640621301⟩⟩, ⟨⟨false,1184081035⟩,⟨false,1189308042⟩⟩,
        ⟨⟨true,123174664⟩,⟨true,122532835⟩⟩, ⟨⟨false,12847302⟩,⟨false,12925571⟩⟩,
        ⟨⟨true,1370610⟩,⟨true,1360800⟩⟩, ⟨⟨false,145202⟩,⟨false,146783⟩⟩,
        ⟨⟨true,16026⟩,⟨true,15416⟩⟩, ⟨⟨false,1503⟩,⟨false,2005⟩⟩, ⟨⟨true,459⟩,⟨false,30⟩⟩,
        ⟨⟨true,153⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13981726346815⟩,⟨false,13995377346497⟩⟩, [
        ⟨⟨false,13923116446950⟩,⟨false,13936789234585⟩⟩,
        ⟨⟨true,1219373122742⟩,⟨true,1217001330764⟩⟩,
        ⟨⟨false,116740265576⟩,⟨false,117064708678⟩⟩,
        ⟨⟨true,11619474339⟩,⟨true,11577748608⟩⟩, ⟨⟨false,1177727276⟩,⟨false,1182935026⟩⟩,
        ⟨⟨true,122490185⟩,⟨true,121850957⟩⟩, ⟨⟨false,12774765⟩,⟨false,12852740⟩⟩,
        ⟨⟨true,1362780⟩,⟨true,1352959⟩⟩, ⟨⟨false,144343⟩,⟨false,145964⟩⟩,
        ⟨⟨true,15953⟩,⟨true,15294⟩⟩, ⟨⟨false,1476⟩,⟨false,2025⟩⟩, ⟨⟨true,475⟩,⟨false,63⟩⟩], [
        ⟨⟨false,13981726346815⟩,⟨false,13995377346497⟩⟩,
        ⟨⟨true,1225189238990⟩,⟨true,1222814409075⟩⟩,
        ⟨⟨false,117331625925⟩,⟨false,117656886659⟩⟩,
        ⟨⟨true,11680797763⟩,⟨true,11638935582⟩⟩, ⟨⟨false,1184142430⟩,⟨false,1189369907⟩⟩,
        ⟨⟨true,123172409⟩,⟨true,122530512⟩⟩, ⟨⟨false,12847363⟩,⟨false,12925681⟩⟩,
        ⟨⟨true,1370626⟩,⟨true,1360768⟩⟩, ⟨⟨false,145186⟩,⟨false,146815⟩⟩,
        ⟨⟨true,16042⟩,⟨true,15384⟩⟩, ⟨⟨false,1487⟩,⟨false,2037⟩⟩, ⟨⟨true,475⟩,⟨false,62⟩⟩,
        ⟨⟨true,169⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14003307068689⟩,⟨false,14016971989207⟩⟩, [
        ⟨⟨false,13944669904620⟩,⟨false,13958356667171⟩⟩,
        ⟨⟨true,1218294667331⟩,⟨true,1215920912615⟩⟩,
        ⟨⟨false,116794619982⟩,⟨false,117119232224⟩⟩,
        ⟨⟨true,11616714808⟩,⟨true,11574977077⟩⟩, ⟨⟨false,1177868365⟩,⟨false,1183076940⟩⟩,
        ⟨⟨true,122482941⟩,⟨true,121843618⟩⟩, ⟨⟨false,12775119⟩,⟨false,12853144⟩⟩,
        ⟨⟨true,1362785⟩,⟨true,1352915⟩⟩, ⟨⟨false,144327⟩,⟨false,145996⟩⟩,
        ⟨⟨true,15969⟩,⟨true,15262⟩⟩, ⟨⟨false,1460⟩,⟨false,2057⟩⟩, ⟨⟨true,491⟩,⟨false,95⟩⟩], [
        ⟨⟨false,14003307068689⟩,⟨false,14016971989207⟩⟩,
        ⟨⟨true,1224109399456⟩,⟨true,1221732607700⟩⟩,
        ⟨⟨false,117386051109⟩,⟨false,117711481020⟩⟩,
        ⟨⟨true,11678034585⟩,⟨true,11636160401⟩⟩, ⟨⟨false,1184283708⟩,⟨false,1189512008⟩⟩,
        ⟨⟨true,123165158⟩,⟨true,122523165⟩⟩, ⟨⟨false,12847717⟩,⟨false,12926085⟩⟩,
        ⟨⟨true,1370631⟩,⟨true,1360724⟩⟩, ⟨⟨false,145170⟩,⟨false,146847⟩⟩,
        ⟨⟨true,16058⟩,⟨true,15352⟩⟩, ⟨⟨false,1471⟩,⟨false,2069⟩⟩, ⟨⟨true,491⟩,⟨false,94⟩⟩,
        ⟨⟨true,185⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14015741644622⟩,⟨false,14029416721664⟩⟩, [
        ⟨⟨false,13957078026132⟩,⟨false,13970774980746⟩⟩,
        ⟨⟨true,1217487445084⟩,⟨true,1215112266659⟩⟩,
        ⟨⟨false,116847362129⟩,⟨false,117172122339⟩⟩,
        ⟨⟨true,11613253647⟩,⟨true,11571502609⟩⟩, ⟨⟨false,1178096477⟩,⟨false,1183306192⟩⟩,
        ⟨⟨true,122467862⟩,⟨true,121828403⟩⟩, ⟨⟨false,12776100⟩,⟨false,12854178⟩⟩,
        ⟨⟨true,1362742⟩,⟨true,1352823⟩⟩, ⟨⟨false,144311⟩,⟨false,146028⟩⟩,
        ⟨⟨true,15985⟩,⟨true,15230⟩⟩, ⟨⟨false,1444⟩,⟨false,2089⟩⟩, ⟨⟨true,507⟩,⟨false,127⟩⟩], [
        ⟨⟨false,14015741644622⟩,⟨false,14029416721664⟩⟩,
        ⟨⟨true,1223300441116⟩,⟨true,1220922226236⟩⟩,
        ⟨⟨false,117438907681⟩,⟨false,117764485645⟩⟩,
        ⟨⟨true,11674565849⟩,⟨true,11632678346⟩⟩, ⟨⟨false,1184512324⟩,⟨false,1189741765⟩⟩,
        ⟨⟨true,123150048⟩,⟨true,122507917⟩⟩, ⟨⟨false,12848700⟩,⟨false,12927121⟩⟩,
        ⟨⟨true,1370588⟩,⟨true,1360632⟩⟩, ⟨⟨false,145154⟩,⟨false,146879⟩⟩,
        ⟨⟨true,16074⟩,⟨true,15320⟩⟩, ⟨⟨false,1455⟩,⟨false,2101⟩⟩, ⟨⟨true,507⟩,⟨false,126⟩⟩,
        ⟨⟨true,201⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14022845111650⟩,⟨false,14036527242718⟩⟩, [
        ⟨⟨false,13964158605271⟩,⟨false,13977862633758⟩⟩,
        ⟨⟨true,1216919917468⟩,⟨true,1214543710847⟩⟩,
        ⟨⟨false,116892982507⟩,⟨false,117217864720⟩⟩,
        ⟨⟨true,11609575853⟩,⟨true,11567811632⟩⟩, ⟨⟨false,1178393827⟩,⟨false,1183604898⟩⟩,
        ⟨⟨true,122443772⟩,⟨true,121804137⟩⟩, ⟨⟨false,12778037⟩,⟨false,12856177⟩⟩,
        ⟨⟨true,1362605⟩,⟨true,1352638⟩⟩, ⟨⟨false,144299⟩,⟨false,146064⟩⟩,
        ⟨⟨true,16001⟩,⟨true,15198⟩⟩, ⟨⟨false,1428⟩,⟨false,2121⟩⟩, ⟨⟨true,523⟩,⟨false,159⟩⟩], [
        ⟨⟨false,14022845111650⟩,⟨false,14036527242718⟩⟩,
        ⟨⟨true,1222731068275⟩,⟨true,1220351825221⟩⟩,
        ⟨⟨false,117484677247⟩,⟨false,117810377354⟩⟩,
        ⟨⟨true,11670875954⟩,⟨true,11628975250⟩⟩, ⟨⟨false,1184810656⟩,⟨false,1190041455⟩⟩,
        ⟨⟨true,123125877⟩,⟨true,122483572⟩⟩, ⟨⟨false,12850642⟩,⟨false,12929126⟩⟩,
        ⟨⟨true,1370451⟩,⟨true,1360446⟩⟩, ⟨⟨false,145142⟩,⟨false,146915⟩⟩,
        ⟨⟨true,16090⟩,⟨true,15288⟩⟩, ⟨⟨false,1439⟩,⟨false,2133⟩⟩, ⟨⟨true,523⟩,⟨false,158⟩⟩,
        ⟨⟨true,217⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14026868427583⟩,⟨false,14040555281178⟩⟩, [
        ⟨⟨false,13968163615932⟩,⟨false,13981872375806⟩⟩,
        ⟨⟨true,1216538134841⟩,⟨true,1214161199808⟩⟩,
        ⟨⟨false,116929451827⟩,⟨false,117254430794⟩⟩,
        ⟨⟨true,11606085010⟩,⟨true,11564308691⟩⟩, ⟨⟨false,1178728658⟩,⟨false,1183941182⟩⟩,
        ⟨⟨true,122411610⟩,⟨true,121771764⟩⟩, ⟨⟨false,12781114⟩,⟨false,12859318⟩⟩,
        ⟨⟨true,1362330⟩,⟨true,1352313⟩⟩, ⟨⟨false,144304⟩,⟨false,146118⟩⟩,
        ⟨⟨true,16017⟩,⟨true,15166⟩⟩, ⟨⟨false,1412⟩,⟨false,2153⟩⟩, ⟨⟨true,539⟩,⟨false,191⟩⟩], [
        ⟨⟨false,14026868427583⟩,⟨false,14040555281178⟩⟩,
        ⟨⟨true,1222347533405⟩,⟨true,1219967561457⟩⟩,
        ⟨⟨false,117521314646⟩,⟨false,117847111686⟩⟩,
        ⟨⟨true,11667368957⟩,⟨true,11625456121⟩⟩, ⟨⟨false,1185147042⟩,⟨false,1190379300⟩⟩,
        ⟨⟨true,123093564⟩,⟨true,122451051⟩⟩, ⟨⟨false,12853733⟩,⟨false,12932283⟩⟩,
        ⟨⟨true,1370175⟩,⟨true,1360119⟩⟩, ⟨⟨false,145147⟩,⟨false,146969⟩⟩,
        ⟨⟨true,16106⟩,⟨true,15256⟩⟩, ⟨⟨false,1423⟩,⟨false,2165⟩⟩, ⟨⟨true,539⟩,⟨false,190⟩⟩,
        ⟨⟨true,233⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14029127719149⟩,⟨false,14042817643245⟩⟩, [
        ⟨⟨false,13970409096179⟩,⟨false,13984120928654⟩⟩,
        ⟨⟨true,1216289838994⟩,⟨true,1213912399084⟩⟩,
        ⟨⟨false,116956950042⟩,⟨false,117282003578⟩⟩,
        ⟨⟨true,11603034938⟩,⟨true,11561248147⟩⟩, ⟨⟨false,1179067482⟩,⟨false,1184281449⟩⟩,
        ⟨⟨true,122373930⟩,⟨true,121733856⟩⟩, ⟨⟨false,12785292⟩,⟨false,12863567⟩⟩,
        ⟨⟨true,1361885⟩,⟨true,1351817⟩⟩, ⟨⟨false,144332⟩,⟨false,146195⟩⟩,
        ⟨⟨true,16033⟩,⟨true,15134⟩⟩, ⟨⟨false,1396⟩,⟨false,2185⟩⟩, ⟨⟨true,555⟩,⟨false,223⟩⟩], [
        ⟨⟨false,14029127719149⟩,⟨false,14042817643245⟩⟩,
        ⟨⟨true,1222097705581⟩,⟨true,1219717227939⟩⟩,
        ⟨⟨false,117548983055⟩,⟨false,117874854878⟩⟩,
        ⟨⟨true,11664299948⟩,⟨true,11622376601⟩⟩, ⟨⟨false,1185487977⟩,⟨false,1190721683⟩⟩,
        ⟨⟨true,123055650⟩,⟨true,122412903⟩⟩, ⟨⟨false,12857936⟩,⟨false,12936559⟩⟩,
        ⟨⟨true,1369727⟩,⟨true,1359620⟩⟩, ⟨⟨false,145176⟩,⟨false,147046⟩⟩,
        ⟨⟨true,16122⟩,⟨true,15224⟩⟩, ⟨⟨false,1407⟩,⟨false,2197⟩⟩, ⟨⟨true,555⟩,⟨false,222⟩⟩,
        ⟨⟨true,249⟩,⟨false,524⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,225792566418⟩,⟨false,235609634523⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,225792566418⟩,⟨false,235609634523⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z67B1
