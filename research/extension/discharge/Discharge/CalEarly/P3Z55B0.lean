import Discharge.CalEarly.P3Z55D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z55B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z55D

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

private def midA : Iv := ⟨⟨false,22558537870109⟩,⟨false,22560574806807⟩⟩
private def halfA : Iv := ⟨⟨false,4011176658743⟩,⟨false,4011239719317⟩⟩
private def midB : Iv := ⟨⟨false,30670884878634⟩,⟨false,30671934877271⟩⟩
private def halfB : Iv := ⟨⟨false,4100120351145⟩,⟨false,4101170349782⟩⟩
private def midDiff : Iv := ⟨⟨true,8112347008527⟩,⟨true,8111360070460⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137440339176⟩,⟨true,4137387810403⟩⟩,
    ⟨⟨false,131990786462⟩,⟨false,131991705110⟩⟩, ⟨⟨false,1174116803⟩,⟨false,1174207564⟩⟩,
    ⟨⟨true,13620103⟩,⟨true,13619984⟩⟩, ⟨⟨true,1042442⟩,⟨true,1042351⟩⟩,
    ⟨⟨false,10939⟩,⟨false,10943⟩⟩, ⟨⟨false,1350⟩,⟨false,1353⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137387789130⟩,⟨false,4137440396342⟩⟩,
    ⟨⟨false,130306515737⟩,⟨false,130342495511⟩⟩, ⟨⟨false,1427781974⟩,⟨false,1428447305⟩⟩,
    ⟨⟨true,11907794⟩,⟨true,11895596⟩⟩, ⟨⟨true,1255062⟩,⟨true,1253833⟩⟩,
    ⟨⟨false,4933⟩,⟨false,4954⟩⟩, ⟨⟨false,1883⟩,⟨false,1891⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1807537203091⟩,⟨false,1808130019480⟩⟩, [
        ⟨⟨false,1796200759816⟩,⟨false,1796798948911⟩⟩,
        ⟨⟨true,201419354694⟩,⟨true,201259565833⟩⟩,
        ⟨⟨false,22581640125⟩,⟨false,22610207252⟩⟩, ⟨⟨true,2541584893⟩,⟨true,2537153792⟩⟩,
        ⟨⟨false,285446423⟩,⟨false,286085359⟩⟩, ⟨⟨true,32245648⟩,⟨true,32157479⟩⟩,
        ⟨⟨false,3627523⟩,⟨false,3639359⟩⟩, ⟨⟨true,411301⟩,⟨true,409722⟩⟩,
        ⟨⟨false,46324⟩,⟨false,46557⟩⟩, ⟨⟨true,5296⟩,⟨true,5224⟩⟩,
        ⟨⟨false,572⟩,⟨false,623⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1807537203091⟩,⟨false,1808130019480⟩⟩,
        ⟨⟨true,202693077698⟩,⟨true,202533278883⟩⟩,
        ⟨⟨false,22724942345⟩,⟨false,22753581073⟩⟩, ⟨⟨true,2557745172⟩,⟨true,2553297900⟩⟩,
        ⟨⟨false,287267579⟩,⟨false,287909275⟩⟩, ⟨⟨true,32451769⟩,⟨true,32363186⟩⟩,
        ⟨⟨false,3650786⟩,⟨false,3662682⟩⟩, ⟨⟨true,413944⟩,⟨true,412355⟩⟩,
        ⟨⟨false,46621⟩,⟨false,46855⟩⟩, ⟨⟨true,5329⟩,⟨true,5260⟩⟩,
        ⟨⟨false,574⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3125605528677⟩,⟨false,3126580635688⟩⟩, [
        ⟨⟨false,3107997446142⟩,⟨false,3108981844093⟩⟩,
        ⟨⟨true,329463826932⟩,⟨true,329198684437⟩⟩,
        ⟨⟨false,35082381075⟩,⟨false,35128022508⟩⟩, ⟨⟨true,3767581525⟩,⟨true,3760798884⟩⟩,
        ⟨⟨false,405438508⟩,⟨false,406376404⟩⟩, ⟨⟨true,44069248⟩,⟨true,43944809⟩⟩,
        ⟨⟨false,4787437⟩,⟨false,4803566⟩⟩, ⟨⟨true,526145⟩,⟨true,524042⟩⟩,
        ⟨⟨false,57591⟩,⟨false,57922⟩⟩, ⟨⟨true,6443⟩,⟨true,6316⟩⟩,
        ⟨⟨false,659⟩,⟨false,760⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3125605528677⟩,⟨false,3126580635688⟩⟩,
        ⟨⟨true,331351417316⟩,⟨true,331086306643⟩⟩,
        ⟨⟨false,35285884426⟩,⟨false,35331627671⟩⟩, ⟨⟨true,3789662086⟩,⟨true,3782856854⟩⟩,
        ⟨⟨false,407841625⟩,⟨false,408783254⟩⟩, ⟨⟨true,44332863⟩,⟨true,44207880⟩⟩,
        ⟨⟨false,4816363⟩,⟨false,4832575⟩⟩, ⟨⟨true,529353⟩,⟨true,527235⟩⟩,
        ⟨⟨false,57945⟩,⟨false,58275⟩⟩, ⟨⟨true,6481⟩,⟨true,6358⟩⟩,
        ⟨⟨false,663⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4078793412947⟩,⟨false,4080008870928⟩⟩, [
        ⟨⟨false,4057900034699⟩,⟨false,4059127461310⟩⟩,
        ⟨⟨true,408320064365⟩,⟨true,407985778141⟩⟩,
        ⟨⟨false,41633884220⟩,⟨false,41689467471⟩⟩, ⟨⟨true,4314932013⟩,⟨true,4306961078⟩⟩,
        ⟨⟨false,451082009⟩,⟨false,452150126⟩⟩, ⟨⟨true,47906604⟩,⟨true,47768571⟩⟩,
        ⟨⟨false,5108521⟩,⟨false,5126050⟩⟩, ⟨⟨true,553321⟩,⟨true,551053⟩⟩,
        ⟨⟨false,59847⟩,⟨false,60237⟩⟩, ⟨⟨true,6662⟩,⟨true,6485⟩⟩,
        ⟨⟨false,651⟩,⟨false,801⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4078793412947⟩,⟨false,4080008870928⟩⟩,
        ⟨⟨true,410481490957⟩,⟨true,410147278990⟩⟩,
        ⟨⟨false,41860276140⟩,⟨false,41915973176⟩⟩, ⟨⟨true,4338932412⟩,⟨true,4330936546⟩⟩,
        ⟨⟨false,453646147⟩,⟨false,454718308⟩⟩, ⟨⟨true,48183806⟩,⟨true,48045195⟩⟩,
        ⟨⟨false,5138585⟩,⟨false,5156207⟩⟩, ⟨⟨true,556627⟩,⟨true,554343⟩⟩,
        ⟨⟨false,60211⟩,⟨false,60600⟩⟩, ⟨⟨true,6701⟩,⟨true,6527⟩⟩,
        ⟨⟨false,655⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4762404367776⟩,⟨false,4763766335908⟩⟩, [
        ⟨⟨false,4739910699348⟩,⟨false,4741286349068⟩⟩,
        ⟨⟨true,454936782373⟩,⟨true,454557193809⟩⟩,
        ⟨⟨false,44826151141⟩,⟨false,44887334022⟩⟩, ⟨⟨true,4535128634⟩,⟨true,4526595040⟩⟩,
        ⟨⟨false,466248414⟩,⟨false,467368063⟩⟩, ⟨⟨true,48962103⟩,⟨true,48819567⟩⟩,
        ⟨⟨false,5181589⟩,⟨false,5199525⟩⟩, ⟨⟨true,558473⟩,⟨true,556130⟩⟩,
        ⟨⟨false,60179⟩,⟨false,60620⟩⟩, ⟨⟨true,6711⟩,⟨true,6486⟩⟩,
        ⟨⟨false,635⟩,⟨false,833⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4762404367776⟩,⟨false,4763766335908⟩⟩,
        ⟨⟨true,457208284080⟩,⟨true,456828798219⟩⟩,
        ⟨⟨false,45060146102⟩,⟨false,45121447175⟩⟩, ⟨⟨true,4559656671⟩,⟨true,4551097393⟩⟩,
        ⟨⟨false,468849192⟩,⟨false,469972967⟩⟩, ⟨⟨true,49241871⟩,⟨true,49098745⟩⟩,
        ⟨⟨false,5211830⟩,⟨false,5229863⟩⟩, ⟨⟨true,561790⟩,⟨true,559432⟩⟩,
        ⟨⟨false,60544⟩,⟨false,60985⟩⟩, ⟨⟨true,6750⟩,⟨true,6528⟩⟩,
        ⟨⟨false,639⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5248620566223⟩,⟨false,5250068365181⟩⟩, [
        ⟨⟨false,5225424389210⟩,⟨false,5226886881890⟩⟩,
        ⟨⟨true,480970400542⟩,⟨true,480561109336⟩⟩,
        ⟨⟨false,46227614068⟩,⟨false,46291803840⟩⟩, ⟨⟨true,4611360547⟩,⟨true,4602584594⟩⟩,
        ⟨⟨false,470392820⟩,⟨false,471530211⟩⟩, ⟨⟨true,49190651⟩,⟨true,49046852⟩⟩,
        ⟨⟨false,5194105⟩,⟨false,5212157⟩⟩, ⟨⟨true,559197⟩,⟨true,556799⟩⟩,
        ⟨⟨false,60193⟩,⟨false,60683⟩⟩, ⟨⟨true,6743⟩,⟨true,6470⟩⟩,
        ⟨⟨false,619⟩,⟨false,865⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5248620566223⟩,⟨false,5250068365181⟩⟩,
        ⟨⟨true,483279978738⟩,⟨true,482870804932⟩⟩,
        ⟨⟨false,46463686507⟩,⟨false,46527995934⟩⟩, ⟨⟨true,4636002732⟩,⟨true,4627200891⟩⟩,
        ⟨⟨false,472999881⟩,⟨false,474141417⟩⟩, ⟨⟨true,49470768⟩,⟨true,49326381⟩⟩,
        ⟨⟨false,5224365⟩,⟨false,5242514⟩⟩, ⟨⟨true,562514⟩,⟨true,560104⟩⟩,
        ⟨⟨false,60559⟩,⟨false,61048⟩⟩, ⟨⟨true,6782⟩,⟨true,6512⟩⟩,
        ⟨⟨false,623⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5591577621943⟩,⟨false,5593073018216⟩⟩, [
        ⟨⟨false,5568120110237⟩,⟨false,5569630735455⟩⟩,
        ⟨⟨true,494274575392⟩,⟨true,493845732860⟩⟩,
        ⟨⟨false,46748792178⟩,⟨false,46814478143⟩⟩, ⟨⟨true,4632131020⟩,⟨true,4623265336⟩⟩,
        ⟨⟨false,471222253⟩,⟨false,472364547⟩⟩, ⟨⟨true,49224516⟩,⟨true,49080436⟩⟩,
        ⟨⟨false,5195455⟩,⟨false,5213566⟩⟩, ⟨⟨true,559278⟩,⟨true,556831⟩⟩,
        ⟨⟨false,60177⟩,⟨false,60715⟩⟩, ⟨⟨true,6775⟩,⟨true,6454⟩⟩,
        ⟨⟨false,603⟩,⟨false,897⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5591577621943⟩,⟨false,5593073018216⟩⟩,
        ⟨⟨true,496594517756⟩,⟨true,496165798293⟩⟩,
        ⟨⟨false,46985280519⟩,⟨false,47051086563⟩⟩, ⟨⟨true,4656790098⟩,⟨true,4647898480⟩⟩,
        ⟨⟨false,473830004⟩,⟨false,474976443⟩⟩, ⟨⟨true,49504664⟩,⟨true,49359993⟩⟩,
        ⟨⟨false,5225716⟩,⟨false,5243923⟩⟩, ⟨⟨true,562595⟩,⟨true,560136⟩⟩,
        ⟨⟨false,60543⟩,⟨false,61080⟩⟩, ⟨⟨true,6814⟩,⟨true,6496⟩⟩,
        ⟨⟨false,607⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5831482991795⟩,⟨false,5833002639828⟩⟩, [
        ⟨⟨false,5807954491999⟩,⟨false,5809489601035⟩⟩,
        ⟨⟨true,500020141902⟩,⟨true,499578335883⟩⟩,
        ⟨⟨false,46890191501⟩,⟨false,46956520268⟩⟩, ⟨⟨true,4635742557⟩,⟨true,4626851899⟩⟩,
        ⟨⟨false,471315435⟩,⟨false,472458646⟩⟩, ⟨⟨true,49227038⟩,⟨true,49082888⟩⟩,
        ⟨⟨false,5195498⟩,⟨false,5213657⟩⟩, ⟨⟨true,559310⟩,⟨true,556815⟩⟩,
        ⟨⟨false,60161⟩,⟨false,60747⟩⟩, ⟨⟨true,6807⟩,⟨true,6438⟩⟩,
        ⟨⟨false,587⟩,⟨false,929⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5831482991795⟩,⟨false,5833002639828⟩⟩,
        ⟨⟨true,502341883459⟩,⟨true,501900201781⟩⟩,
        ⟨⟨false,47126726622⟩,⟨false,47193175563⟩⟩, ⟨⟨true,4660402884⟩,⟨true,4651486281⟩⟩,
        ⟨⟨false,473923221⟩,⟨false,475070577⟩⟩, ⟨⟨true,49507186⟩,⟨true,49362446⟩⟩,
        ⟨⟨false,5225759⟩,⟨false,5244014⟩⟩, ⟨⟨true,562627⟩,⟨true,560120⟩⟩,
        ⟨⟨false,60527⟩,⟨false,61112⟩⟩, ⟨⟨true,6846⟩,⟨true,6480⟩⟩,
        ⟨⟨false,591⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5997912413185⟩,⟨false,5999442619426⟩⟩, [
        ⟨⟨false,5974375610850⟩,⟨false,5975921332483⟩⟩,
        ⟨⟨true,501521939186⟩,⟨true,501071448614⟩⟩,
        ⟨⟨false,46906651141⟩,⟨false,46973160747⟩⟩, ⟨⟨true,4635946769⟩,⟨true,4627052788⟩⟩,
        ⟨⟨false,471318016⟩,⟨false,472461320⟩⟩, ⟨⟨true,49227101⟩,⟨true,49082902⟩⟩,
        ⟨⟨false,5195482⟩,⟨false,5213689⟩⟩, ⟨⟨true,559342⟩,⟨true,556799⟩⟩,
        ⟨⟨false,60145⟩,⟨false,60779⟩⟩, ⟨⟨true,6839⟩,⟨true,6422⟩⟩,
        ⟨⟨false,571⟩,⟨false,961⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩], [
        ⟨⟨false,5997912413185⟩,⟨false,5999442619426⟩⟩,
        ⟨⟨true,503843782031⟩,⟨true,503393415777⟩⟩,
        ⟨⟨false,47143187571⟩,⟨false,47209817361⟩⟩, ⟨⟨true,4660607114⟩,⟨true,4651687187⟩⟩,
        ⟨⟨false,473925802⟩,⟨false,475073251⟩⟩, ⟨⟨true,49507249⟩,⟨true,49362460⟩⟩,
        ⟨⟨false,5225743⟩,⟨false,5244046⟩⟩, ⟨⟨true,562659⟩,⟨true,560104⟩⟩,
        ⟨⟨false,60511⟩,⟨false,61144⟩⟩, ⟨⟨true,6878⟩,⟨true,6464⟩⟩,
        ⟨⟨false,575⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6112411509366⟩,⟨false,6113948937610⟩⟩, [
        ⟨⟨false,6088871564716⟩,⟨false,6090424536112⟩⟩,
        ⟨⟨true,500837901635⟩,⟨true,500381507531⟩⟩,
        ⟨⟨false,46912867955⟩,⟨false,46979457354⟩⟩, ⟨⟨true,4635882990⟩,⟨true,4626987795⟩⟩,
        ⟨⟨false,471318699⟩,⟨false,472462063⟩⟩, ⟨⟨true,49227114⟩,⟨true,49082867⟩⟩,
        ⟨⟨false,5195466⟩,⟨false,5213721⟩⟩, ⟨⟨true,559359⟩,⟨true,556768⟩⟩,
        ⟨⟨false,60129⟩,⟨false,60811⟩⟩, ⟨⟨true,6856⟩,⟨true,6391⟩⟩,
        ⟨⟨false,555⟩,⟨false,993⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6112411509366⟩,⟨false,6113948937610⟩⟩,
        ⟨⟨true,503159712144⟩,⟨true,502703442641⟩⟩,
        ⟨⟨false,47149404740⟩,⟨false,47216114324⟩⟩, ⟨⟨true,4660543331⟩,⟨true,4651622190⟩⟩,
        ⟨⟨false,473926485⟩,⟨false,475073994⟩⟩, ⟨⟨true,49507262⟩,⟨true,49362425⟩⟩,
        ⟨⟨false,5225727⟩,⟨false,5244078⟩⟩, ⟨⟨true,562676⟩,⟨true,560073⟩⟩,
        ⟨⟨false,60495⟩,⟨false,61176⟩⟩, ⟨⟨true,6895⟩,⟨true,6433⟩⟩,
        ⟨⟨false,559⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6190530159011⟩,⟨false,6192075796673⟩⟩, [
        ⟨⟨false,6166972111208⟩,⟨false,6168533369871⟩⟩,
        ⟨⟨true,499194730789⟩,⟨true,498734258904⟩⟩,
        ⟨⟨false,46948910151⟩,⟨false,47015662370⟩⟩, ⟨⟨true,4635062186⟩,⟨true,4626161293⟩⟩,
        ⟨⟨false,471338005⟩,⟨false,472481577⟩⟩, ⟨⟨true,49226670⟩,⟨true,49082372⟩⟩,
        ⟨⟨false,5195456⟩,⟨false,5213759⟩⟩, ⟨⟨true,559375⟩,⟨true,556736⟩⟩,
        ⟨⟨false,60113⟩,⟨false,60843⟩⟩, ⟨⟨true,6872⟩,⟨true,6359⟩⟩,
        ⟨⟨false,539⟩,⟨false,1025⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6190530159011⟩,⟨false,6192075796673⟩⟩,
        ⟨⟨true,501516128893⟩,⟨true,501055782651⟩⟩,
        ⟨⟨false,47185456641⟩,⟨false,47252329049⟩⟩, ⟨⟨true,4659722294⟩,⟨true,4650795451⟩⟩,
        ⟨⟨false,473945798⟩,⟨false,475093513⟩⟩, ⟨⟨true,49506818⟩,⟨true,49361930⟩⟩,
        ⟨⟨false,5225717⟩,⟨false,5244116⟩⟩, ⟨⟨true,562692⟩,⟨true,560041⟩⟩,
        ⟨⟨false,60479⟩,⟨false,61208⟩⟩, ⟨⟨true,6911⟩,⟨true,6401⟩⟩,
        ⟨⟨false,543⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6243386518141⟩,⟨false,6244939947529⟩⟩, [
        ⟨⟨false,6219793310615⟩,⟨false,6221362451516⟩⟩,
        ⟨⟨true,497284185052⟩,⟨true,496820859160⟩⟩,
        ⟨⟨false,47019016711⟩,⟨false,47085964357⟩⟩, ⟨⟨true,4632453407⟩,⟨true,4623541847⟩⟩,
        ⟨⟨false,471436366⟩,⟨false,472580523⟩⟩, ⟨⟨true,49222935⟩,⟨true,49078566⟩⟩,
        ⟨⟨false,5195577⟩,⟨false,5213928⟩⟩, ⟨⟨true,559391⟩,⟨true,556704⟩⟩,
        ⟨⟨false,60097⟩,⟨false,60875⟩⟩, ⟨⟨true,6888⟩,⟨true,6327⟩⟩,
        ⟨⟨false,523⟩,⟨false,1057⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6243386518141⟩,⟨false,6244939947529⟩⟩,
        ⟨⟨true,499604274804⟩,⟨true,499141076209⟩⟩,
        ⟨⟨false,47255612550⟩,⟨false,47322680379⟩⟩, ⟨⟨true,4657111630⟩,⟨true,4648174118⟩⟩,
        ⟨⟨false,474044231⟩,⟨false,475192534⟩⟩, ⟨⟨true,49503081⟩,⟨true,49358122⟩⟩,
        ⟨⟨false,5225838⟩,⟨false,5244286⟩⟩, ⟨⟨true,562708⟩,⟨true,560009⟩⟩,
        ⟨⟨false,60463⟩,⟨false,61240⟩⟩, ⟨⟨true,6927⟩,⟨true,6369⟩⟩,
        ⟨⟨false,527⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6278853939056⟩,⟨false,6280414108929⟩⟩, [
        ⟨⟨false,6255213543391⟩,⟨false,6256789508305⟩⟩,
        ⟨⟨true,495464777895⟩,⟨true,494999431743⟩⟩,
        ⟨⟨false,47113147968⟩,⟨false,47180289616⟩⟩, ⟨⟨true,4627548253⟩,⟨true,4618622193⟩⟩,
        ⟨⟨false,471693750⟩,⟨false,472838940⟩⟩, ⟨⟨true,49209360⟩,⟨true,49064877⟩⟩,
        ⟨⟨false,5196276⟩,⟨false,5214677⟩⟩, ⟨⟨true,559376⟩,⟨true,556641⟩⟩,
        ⟨⟨false,60081⟩,⟨false,60907⟩⟩, ⟨⟨true,6904⟩,⟨true,6295⟩⟩,
        ⟨⟨false,507⟩,⟨false,1089⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6278853939056⟩,⟨false,6280414108929⟩⟩,
        ⟨⟨true,497782408784⟩,⟨true,497317191845⟩⟩,
        ⟨⟨false,47349872843⟩,⟨false,47417134682⟩⟩, ⟨⟨true,4652199657⟩,⟨true,4643247640⟩⟩,
        ⟨⟨false,474301979⟩,⟨false,475451315⟩⟩, ⟨⟨true,49489483⟩,⟨true,49344414⟩⟩,
        ⟨⟨false,5226539⟩,⟨false,5245039⟩⟩, ⟨⟨true,562693⟩,⟨true,559946⟩⟩,
        ⟨⟨false,60447⟩,⟨false,61272⟩⟩, ⟨⟨true,6943⟩,⟨true,6337⟩⟩,
        ⟨⟨false,511⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6302456102842⟩,⟨false,6304021771815⟩⟩, [
        ⟨⟨false,6278763074095⟩,⟨false,6280344606391⟩⟩,
        ⟨⟨true,493895737002⟩,⟨true,493428948529⟩⟩,
        ⟨⟨false,47218138942⟩,⟨false,47285455781⟩⟩, ⟨⟨true,4620492383⟩,⟨true,4611549498⟩⟩,
        ⟨⟨false,472169957⟩,⟨false,473316648⟩⟩, ⟨⟨true,49177106⟩,⟨true,49032454⟩⟩,
        ⟨⟨false,5198448⟩,⟨false,5216905⟩⟩, ⟨⟨true,559249⟩,⟨true,556466⟩⟩,
        ⟨⟨false,60067⟩,⟨false,60941⟩⟩, ⟨⟨true,6920⟩,⟨true,6263⟩⟩,
        ⟨⟨false,491⟩,⟨false,1121⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6302456102842⟩,⟨false,6304021771815⟩⟩,
        ⟨⟨true,496209830801⟩,⟨true,495743173349⟩⟩,
        ⟨⟨false,47455102550⟩,⟨false,47522539621⟩⟩, ⟨⟨true,4645127605⟩,⟨true,4636158748⟩⟩,
        ⟨⟨false,474779287⟩,⟨false,475930126⟩⟩, ⟨⟨true,49457154⟩,⟨true,49311914⟩⟩,
        ⟨⟨false,5228718⟩,⟨false,5247277⟩⟩, ⟨⟨true,562566⟩,⟨true,559771⟩⟩,
        ⟨⟨false,60433⟩,⟨false,61306⟩⟩, ⟨⟨true,6959⟩,⟨true,6305⟩⟩,
        ⟨⟨false,495⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6318032387532⟩,⟨false,6319602359384⟩⟩, [
        ⟨⟨false,6294286927674⟩,⟨false,6295872814163⟩⟩,
        ⟨⟨true,492623529047⟩,⟨true,492155695435⟩⟩,
        ⟨⟨false,47322696481⟩,⟨false,47390163024⟩⟩, ⟨⟨true,4611874346⟩,⟨true,4602913981⟩⟩,
        ⟨⟨false,472882327⟩,⟨false,474030900⟩⟩, ⟨⟨true,49118076⟩,⟨true,48973186⟩⟩,
        ⟨⟨false,5203333⟩,⟨false,5221857⟩⟩, ⟨⟨true,558862⟩,⟨true,556030⟩⟩,
        ⟨⟨false,60077⟩,⟨false,61000⟩⟩, ⟨⟨true,6936⟩,⟨true,6231⟩⟩,
        ⟨⟨false,475⟩,⟨false,1153⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6318032387532⟩,⟨false,6319602359384⟩⟩,
        ⟨⟨true,494933301216⟩,⟨true,494465600308⟩⟩,
        ⟨⟨false,47560017316⟩,⟨false,47627604176⟩⟩, ⟨⟨true,4636479952⟩,⟨true,4627493596⟩⟩,
        ⟨⟨false,475494119⟩,⟨false,476646841⟩⟩, ⟨⟨true,49397915⟩,⟨true,49252444⟩⟩,
        ⟨⟨false,5233621⟩,⟨false,5252245⟩⟩, ⟨⟨true,562178⟩,⟨true,559334⟩⟩,
        ⟨⟨false,60444⟩,⟨false,61365⟩⟩, ⟨⟨true,6975⟩,⟨true,6273⟩⟩,
        ⟨⟨false,479⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6328226883941⟩,⟨false,6329800116100⟩⟩, [
        ⟨⟨false,6304433094781⟩,⟨false,6306022277553⟩⟩,
        ⟨⟨true,491635913014⟩,⟨true,491167308603⟩⟩,
        ⟨⟨false,47419026278⟩,⟨false,47486616174⟩⟩, ⟨⟨true,4602459194⟩,⟨true,4593481954⟩⟩,
        ⟨⟨false,473804450⟩,⟨false,474955148⟩⟩, ⟨⟨true,49027598⟩,⟨true,48882414⟩⟩,
        ⟨⟨false,5212209⟩,⟨false,5230809⟩⟩, ⟨⟨true,558009⟩,⟨true,555127⟩⟩,
        ⟨⟨false,60139⟩,⟨false,61111⟩⟩, ⟨⟨true,6952⟩,⟨true,6199⟩⟩,
        ⟨⟨false,459⟩,⟨false,1185⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6328226883941⟩,⟨false,6329800116100⟩⟩,
        ⟨⟨true,493940961436⟩,⟨true,493472490946⟩⟩,
        ⟨⟨false,47656809756⟩,⟨false,47724520103⟩⟩, ⟨⟨true,4627019397⟩,⟨true,4618016129⟩⟩,
        ⟨⟨false,476420707⟩,⟨false,477575558⟩⟩, ⟨⟨true,49306998⟩,⟨true,49161228⟩⟩,
        ⟨⟨false,5242539⟩,⟨false,5261241⟩⟩, ⟨⟨true,561323⟩,⟨true,558426⟩⟩,
        ⟨⟨false,60507⟩,⟨false,61476⟩⟩, ⟨⟨true,6991⟩,⟨true,6241⟩⟩,
        ⟨⟨false,463⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6334843828898⟩,⟨false,6336419467548⟩⟩, [
        ⟨⟨false,6311007984186⟩,⟨false,6312599597025⟩⟩,
        ⟨⟨true,490894344085⟩,⟨true,490425173726⟩⟩,
        ⟨⟨false,47502795050⟩,⟨false,47570483837⟩⟩, ⟨⟨true,4592982003⟩,⟨true,4583989320⟩⟩,
        ⟨⟨false,474878305⟩,⟨false,476031258⟩⟩, ⟨⟨true,48905752⟩,⟨true,48760218⟩⟩,
        ⟨⟨false,5226039⟩,⟨false,5244727⟩⟩, ⟨⟨true,556455⟩,⟨true,553522⟩⟩,
        ⟨⟨false,60295⟩,⟨false,61315⟩⟩, ⟨⟨true,6955⟩,⟨true,6154⟩⟩,
        ⟨⟨false,443⟩,⟨false,1217⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6334843828898⟩,⟨false,6336419467548⟩⟩,
        ⟨⟨true,493194634421⟩,⟨true,492725598671⟩⟩,
        ⟨⟨false,47741117668⟩,⟨false,47808927087⟩⟩, ⟨⟨true,4617481023⟩,⟨true,4608462263⟩⟩,
        ⟨⟨false,477501517⟩,⟨false,478658630⟩⟩, ⟨⟨true,49184357⟩,⟨true,49038237⟩⟩,
        ⟨⟨false,5256457⟩,⟨false,5275247⟩⟩, ⟨⟨true,559760⟩,⟨true,556808⟩⟩,
        ⟨⟨false,60663⟩,⟨false,61681⟩⟩, ⟨⟨true,6994⟩,⟨true,6196⟩⟩,
        ⟨⟨false,447⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5365078461439⟩,⟨false,5371541256098⟩⟩, [
        ⟨⟨false,5332248151824⟩,⟨false,5338715373271⟩⟩,
        ⟨⟨true,591137736180⟩,⟨true,589975861764⟩⟩,
        ⟨⟨false,65364576310⟩,⟨false,65543444287⟩⟩, ⟨⟨true,7277005600⟩,⟨true,7251521575⟩⟩,
        ⟨⟨false,805540986⟩,⟨false,809007230⟩⟩, ⟨⟨true,90057723⟩,⟨true,89600498⟩⟩,
        ⟨⟨false,9979037⟩,⟨false,10038082⟩⟩, ⟨⟨true,1120308⟩,⟨true,1112778⟩⟩,
        ⟨⟨false,124228⟩,⟨false,125206⟩⟩, ⟨⟨true,14029⟩,⟨true,13868⟩⟩,
        ⟨⟨false,1528⟩,⟨false,1595⟩⟩, ⟨⟨true,203⟩,⟨true,148⟩⟩], [
        ⟨⟨false,5365078461439⟩,⟨false,5371541256098⟩⟩,
        ⟨⟨true,594782282942⟩,⟨true,593618072732⟩⟩,
        ⟨⟨false,65769177401⟩,⟨false,65948623154⟩⟩, ⟨⟨true,7322109981⟩,⟨true,7296525809⟩⟩,
        ⟨⟨false,810553273⟩,⟨false,814034719⟩⟩, ⟨⟨true,90618818⟩,⟨true,90159434⟩⟩,
        ⟨⟨false,10041445⟩,⟨false,10100782⟩⟩, ⟨⟨true,1127323⟩,⟨true,1119758⟩⟩,
        ⟨⟨false,125008⟩,⟨false,125993⟩⟩, ⟨⟨true,14115⟩,⟨true,13954⟩⟩,
        ⟨⟨false,1538⟩,⟨false,1605⟩⟩, ⟨⟨true,204⟩,⟨true,149⟩⟩, ⟨⟨true,7⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8755605139853⟩,⟨false,8765648928393⟩⟩, [
        ⟨⟨false,8706998677590⟩,⟨false,8717053000169⟩⟩,
        ⟨⟨true,917138591743⟩,⟨true,915362766553⟩⟩,
        ⟨⟨false,96794007783⟩,⟨false,97058505714⟩⟩, ⟨⟨true,10329056399⟩,⟨true,10292696711⟩⟩,
        ⟨⟨false,1100324842⟩,⟨false,1105100502⟩⟩, ⟨⟨true,118832789⟩,⟨true,118223203⟩⟩,
        ⟨⟨false,12762890⟩,⟨false,12839279⟩⟩, ⟨⟨true,1393468⟩,⟨true,1383970⟩⟩,
        ⟨⟨false,150675⟩,⟨false,151901⟩⟩, ⟨⟨true,16662⟩,⟨true,16429⟩⟩,
        ⟨⟨false,1754⟩,⟨false,1877⟩⟩, ⟨⟨true,254⟩,⟨true,146⟩⟩], [
        ⟨⟨false,8755605139853⟩,⟨false,8765648928393⟩⟩,
        ⟨⟨true,922310389306⟩,⟨true,920531521552⟩⟩,
        ⟨⟨false,97346579324⟩,⟨false,97611851356⟩⟩, ⟨⟨true,10388560100⟩,⟨true,10352068589⟩⟩,
        ⟨⟨false,1106734553⟩,⟨false,1111529739⟩⟩, ⟨⟨true,119530569⟩,⟨true,118918281⟩⟩,
        ⟨⟨false,12838584⟩,⟨false,12915328⟩⟩, ⟨⟨true,1401789⟩,⟨true,1392248⟩⟩,
        ⟨⟨false,151582⟩,⟨false,152816⟩⟩, ⟨⟨true,16762⟩,⟨true,16531⟩⟩,
        ⟨⟨false,1765⟩,⟨false,1887⟩⟩, ⟨⟨true,255⟩,⟨true,147⟩⟩, ⟨⟨true,23⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10879756622321⟩,⟨false,10891728758465⟩⟩, [
        ⟨⟨false,10823971445785⟩,⟨false,10835958986055⟩⟩,
        ⟨⟨true,1091280460672⟩,⟨true,1089186486168⟩⟩,
        ⟨⟨false,111102288041⟩,⟨false,111406361373⟩⟩,
        ⟨⟨true,11514131772⟩,⟨true,11473379620⟩⟩, ⟨⟨false,1197987057⟩,⟨false,1203221127⟩⟩,
        ⟨⟨true,126976242⟩,⟨true,126320572⟩⟩, ⟨⟨false,13435792⟩,⟨false,13516725⟩⟩,
        ⟨⟨true,1449966⟩,⟨true,1440001⟩⟩, ⟨⟨false,155331⟩,⟨false,156641⟩⟩,
        ⟨⟨true,17081⟩,⟨true,16797⟩⟩, ⟨⟨false,1761⟩,⟨false,1934⟩⟩, ⟨⟨true,286⟩,⟨true,130⟩⟩], [
        ⟨⟨false,10879756622321⟩,⟨false,10891728758465⟩⟩,
        ⟨⟨true,1097044794665⟩,⟨true,1094947614587⟩⟩,
        ⟨⟨false,111703859126⟩,⟨false,112008767665⟩⟩,
        ⟨⟨true,11577707253⟩,⟨true,11536814188⟩⟩, ⟨⟨false,1204734390⟩,⟨false,1209989088⟩⟩,
        ⟨⟨true,127702259⟩,⟨true,127043777⟩⟩, ⟨⟨false,13513835⟩,⟨false,13595133⟩⟩,
        ⟨⟨true,1458485⟩,⟨true,1448477⟩⟩, ⟨⟨false,156255⟩,⟨false,157575⟩⟩,
        ⟨⟨true,17182⟩,⟨true,16900⟩⟩, ⟨⟨false,1773⟩,⟨false,1944⟩⟩, ⟨⟨true,287⟩,⟨true,131⟩⟩,
        ⟨⟨true,39⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12199018562296⟩,⟨false,12211992724913⟩⟩, [
        ⟨⟨false,12140194763494⟩,⟨false,12153187486512⟩⟩,
        ⟨⟨true,1180574086368⟩,⟨true,1178317965121⟩⟩,
        ⟨⟨false,117160496321⟩,⟨false,117482144331⟩⟩,
        ⟨⟨true,11929059120⟩,⟨true,11886649998⟩⟩, ⟨⟨false,1226278874⟩,⟨false,1231658526⟩⟩,
        ⟨⟨true,128931991⟩,⟨true,128264034⟩⟩, ⟨⟨false,13569727⟩,⟨false,13651693⟩⟩,
        ⟨⟨true,1459329⟩,⟨true,1449243⟩⟩, ⟨⟨false,155950⟩,⟨false,157313⟩⟩,
        ⟨⟨true,17150⟩,⟨true,16816⟩⟩, ⟨⟨false,1745⟩,⟨false,1966⟩⟩, ⟨⟨true,318⟩,⟨true,114⟩⟩], [
        ⟨⟨false,12199018562296⟩,⟨false,12211992724913⟩⟩,
        ⟨⟨true,1186545720680⟩,⟨true,1184286379194⟩⟩,
        ⟨⟨false,117776257936⟩,⟨false,118098758267⟩⟩,
        ⟨⟨true,11993611716⟩,⟨true,11951059377⟩⟩, ⟨⟨false,1233093394⟩,⟨false,1238493912⟩⟩,
        ⟨⟨true,129662678⟩,⟨true,128991882⟩⟩, ⟨⟨false,13648086⟩,⟨false,13730428⟩⟩,
        ⟨⟨true,1467869⟩,⟨true,1457742⟩⟩, ⟨⟨false,156876⟩,⟨false,158248⟩⟩,
        ⟨⟨true,17251⟩,⟨true,16919⟩⟩, ⟨⟨false,1757⟩,⟨false,1976⟩⟩, ⟨⟨true,319⟩,⟨true,115⟩⟩,
        ⟨⟨true,55⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13011294915669⟩,⟨false,13024765641176⟩⟩, [
        ⟨⟨false,12951310892488⟩,⟨false,12964801931028⟩⟩,
        ⟨⟨true,1223841366198⟩,⟨true,1221503848596⟩⟩,
        ⟨⟨false,119473803626⟩,⟨false,119802843471⟩⟩,
        ⟨⟨true,12054270822⟩,⟨true,12011294980⟩⟩, ⟨⟨false,1233032990⟩,⟨false,1238452789⟩⟩,
        ⟨⟨true,129302689⟩,⟨true,128631987⟩⟩, ⟨⟨false,13589861⟩,⟨false,13672038⟩⟩,
        ⟨⟨true,1460474⟩,⟨true,1450327⟩⟩, ⟨⟨false,155987⟩,⟨false,157398⟩⟩,
        ⟨⟨true,17182⟩,⟨true,16800⟩⟩, ⟨⟨false,1729⟩,⟨false,1998⟩⟩, ⟨⟨true,350⟩,⟨true,98⟩⟩], [
        ⟨⟨false,13011294915669⟩,⟨false,13024765641176⟩⟩,
        ⟨⟨true,1229875505963⟩,⟨true,1227534777686⟩⟩,
        ⟨⟨false,120092952750⟩,⟨false,120422849125⟩⟩,
        ⟨⟨true,12119008463⟩,⟨true,12075888918⟩⟩, ⟨⟨false,1239857619⟩,⟨false,1245298323⟩⟩,
        ⟨⟨true,130033934⟩,⟨true,129360389⟩⟩, ⟨⟨false,13668251⟩,⟨false,13750803⟩⟩,
        ⟨⟨true,1469014⟩,⟨true,1458827⟩⟩, ⟨⟨false,156913⟩,⟨false,158334⟩⟩,
        ⟨⟨true,17283⟩,⟨true,16903⟩⟩, ⟨⟨false,1741⟩,⟨false,2008⟩⟩, ⟨⟨true,351⟩,⟨true,99⟩⟩,
        ⟨⟨true,71⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13507091824516⟩,⟨false,13520792193737⟩⟩, [
        ⟨⟨false,13446731502142⟩,⟨false,13460453015955⟩⟩,
        ⟨⟨true,1243047075157⟩,⟨true,1240669049069⟩⟩,
        ⟨⟨false,120223836989⟩,⟨false,120555749104⟩⟩,
        ⟨⟨true,12084113773⟩,⟨true,12040971324⟩⟩, ⟨⟨false,1234219285⟩,⟨false,1239647971⟩⟩,
        ⟨⟨true,129351033⟩,⟨true,128679848⟩⟩, ⟨⟨false,13591787⟩,⟨false,13674031⟩⟩,
        ⟨⟨true,1460579⟩,⟨true,1450383⟩⟩, ⟨⟨false,155971⟩,⟨false,157430⟩⟩,
        ⟨⟨true,17214⟩,⟨true,16784⟩⟩, ⟨⟨false,1713⟩,⟨false,2030⟩⟩, ⟨⟨true,382⟩,⟨true,82⟩⟩], [
        ⟨⟨false,13507091824516⟩,⟨false,13520792193737⟩⟩,
        ⟨⟨true,1249096097744⟩,⟨true,1246714866929⟩⟩,
        ⟨⟨false,120843581286⟩,⟨false,121176350810⟩⟩,
        ⟨⟨true,12148875515⟩,⟨true,12105589282⟩⟩, ⟨⟨false,1241044891⟩,⟨false,1246494491⟩⟩,
        ⟨⟨true,130082314⟩,⟨true,129408289⟩⟩, ⟨⟨false,13670180⟩,⟨false,13752797⟩⟩,
        ⟨⟨true,1469119⟩,⟨true,1458883⟩⟩, ⟨⟨false,156897⟩,⟨false,158366⟩⟩,
        ⟨⟨true,17315⟩,⟨true,16887⟩⟩, ⟨⟨false,1725⟩,⟨false,2040⟩⟩, ⟨⟨true,383⟩,⟨true,83⟩⟩,
        ⟨⟨true,87⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13807098587657⟩,⟨false,13820893492255⟩⟩, [
        ⟨⟨false,13746648513898⟩,⟨false,13760464876623⟩⟩,
        ⟨⟨true,1250278643841⟩,⟨true,1247880383858⟩⟩,
        ⟨⟨false,120402512514⟩,⟨false,120735392749⟩⟩,
        ⟨⟨true,12088697058⟩,⟨true,12045517506⟩⟩, ⟨⟨false,1234337623⟩,⟨false,1239767645⟩⟩,
        ⟨⟨true,129354237⟩,⟨true,128682971⟩⟩, ⟨⟨false,13591848⟩,⟨false,13674140⟩⟩,
        ⟨⟨true,1460611⟩,⟨true,1450367⟩⟩, ⟨⟨false,155955⟩,⟨false,157462⟩⟩,
        ⟨⟨true,17246⟩,⟨true,16768⟩⟩, ⟨⟨false,1697⟩,⟨false,2062⟩⟩, ⟨⟨true,414⟩,⟨true,66⟩⟩], [
        ⟨⟨false,13807098587657⟩,⟨false,13820893492255⟩⟩,
        ⟨⟨true,1256329948465⟩,⟨true,1253928485181⟩⟩,
        ⟨⟨false,121022316256⟩,⟨false,121356054035⟩⟩,
        ⟨⟨true,12153460387⟩,⟨true,12110137043⟩⟩, ⟨⟨false,1241163272⟩,⟨false,1246614211⟩⟩,
        ⟨⟨true,130085521⟩,⟨true,129411414⟩⟩, ⟨⟨false,13670241⟩,⟨false,13752906⟩⟩,
        ⟨⟨true,1469151⟩,⟨true,1458867⟩⟩, ⟨⟨false,156881⟩,⟨false,158398⟩⟩,
        ⟨⟨true,17347⟩,⟨true,16871⟩⟩, ⟨⟨false,1709⟩,⟨false,2072⟩⟩, ⟨⟨true,415⟩,⟨true,67⟩⟩,
        ⟨⟨true,103⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13987062530981⟩,⟨false,14000887509724⟩⟩, [
        ⟨⟨false,13926602948598⟩,⟨false,13940449449712⟩⟩,
        ⟨⟨true,1251966544399⟩,⟨true,1249557941165⟩⟩,
        ⟨⟨false,120421354792⟩,⟨false,120754454997⟩⟩,
        ⟨⟨true,12088934026⟩,⟨true,12045750385⟩⟩, ⟨⟨false,1234340647⟩,⟨false,1239770778⟩⟩,
        ⟨⟨true,129354306⟩,⟨true,128682992⟩⟩, ⟨⟨false,13591832⟩,⟨false,13674172⟩⟩,
        ⟨⟨true,1460643⟩,⟨true,1450351⟩⟩, ⟨⟨false,155939⟩,⟨false,157494⟩⟩,
        ⟨⟨true,17278⟩,⟨true,16752⟩⟩, ⟨⟨false,1681⟩,⟨false,2094⟩⟩, ⟨⟨true,446⟩,⟨true,50⟩⟩], [
        ⟨⟨false,13987062530981⟩,⟨false,14000887509724⟩⟩,
        ⟨⟨true,1258017966496⟩,⟨true,1255606159945⟩⟩,
        ⟨⟨false,121041160069⟩,⟨false,121375117824⟩⟩,
        ⟨⟨true,12153697376⟩,⟨true,12110369944⟩⟩, ⟨⟨false,1241166296⟩,⟨false,1246617344⟩⟩,
        ⟨⟨true,130085590⟩,⟨true,129411435⟩⟩, ⟨⟨false,13670225⟩,⟨false,13752938⟩⟩,
        ⟨⟨true,1469183⟩,⟨true,1458851⟩⟩, ⟨⟨false,156865⟩,⟨false,158430⟩⟩,
        ⟨⟨true,17379⟩,⟨true,16855⟩⟩, ⟨⟨false,1693⟩,⟨false,2104⟩⟩, ⟨⟨true,447⟩,⟨true,51⟩⟩,
        ⟨⟨true,119⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14094075665736⟩,⟨false,14107917528863⟩⟩, [
        ⟨⟨false,14033613510457⟩,⟨false,14047476921912⟩⟩,
        ⟨⟨true,1251385643722⟩,⟨true,1248971090835⟩⟩,
        ⟨⟨false,120426438157⟩,⟨false,120759611088⟩⟩,
        ⟨⟨true,12088883997⟩,⟨true,12045699304⟩⟩, ⟨⟨false,1234341158⟩,⟨false,1239771348⟩⟩,
        ⟨⟨true,129354321⟩,⟨true,128682959⟩⟩, ⟨⟨false,13591816⟩,⟨false,13674204⟩⟩,
        ⟨⟨true,1460660⟩,⟨true,1450320⟩⟩, ⟨⟨false,155923⟩,⟨false,157526⟩⟩,
        ⟨⟨true,17295⟩,⟨true,16721⟩⟩, ⟨⟨false,1665⟩,⟨false,2126⟩⟩, ⟨⟨true,463⟩,⟨true,19⟩⟩], [
        ⟨⟨false,14094075665736⟩,⟨false,14107917528863⟩⟩,
        ⟨⟨true,1257437040427⟩,⟨true,1255019284451⟩⟩,
        ⟨⟨false,121046243701⟩,⟨false,121380274182⟩⟩,
        ⟨⟨true,12153647343⟩,⟨true,12110318860⟩⟩, ⟨⟨false,1241166807⟩,⟨false,1246617914⟩⟩,
        ⟨⟨true,130085605⟩,⟨true,129411402⟩⟩, ⟨⟨false,13670209⟩,⟨false,13752970⟩⟩,
        ⟨⟨true,1469200⟩,⟨true,1458820⟩⟩, ⟨⟨false,156849⟩,⟨false,158462⟩⟩,
        ⟨⟨true,17396⟩,⟨true,16824⟩⟩, ⟨⟨false,1677⟩,⟨false,2136⟩⟩, ⟨⟨true,464⟩,⟨true,20⟩⟩,
        ⟨⟨true,135⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14157153898670⟩,⟨false,14171015697083⟩⟩, [
        ⟨⟨false,14096678080643⟩,⟨false,14110561495431⟩⟩,
        ⟨⟨true,1250104506339⟩,⟨true,1247686001068⟩⟩,
        ⟨⟨false,120453617324⟩,⟨false,120786939962⟩⟩,
        ⟨⟨true,12088284242⟩,⟨true,12045094637⟩⟩, ⟨⟨false,1234354841⟩,⟨false,1239785215⟩⟩,
        ⟨⟨true,129354022⟩,⟨true,128682610⟩⟩, ⟨⟨false,13591803⟩,⟨false,13674239⟩⟩,
        ⟨⟨true,1460676⟩,⟨true,1450288⟩⟩, ⟨⟨false,155907⟩,⟨false,157558⟩⟩,
        ⟨⟨true,17311⟩,⟨true,16689⟩⟩, ⟨⟨false,1649⟩,⟨false,2158⟩⟩, ⟨⟨true,479⟩,⟨false,13⟩⟩], [
        ⟨⟨false,14157153898670⟩,⟨false,14171015697083⟩⟩,
        ⟨⟨true,1256155601507⟩,⟨true,1253733893935⟩⟩,
        ⟨⟨false,121073429757⟩,⟨false,121407609946⟩⟩,
        ⟨⟨true,12153047427⟩,⟨true,12109714029⟩⟩, ⟨⟨false,1241180495⟩,⟨false,1246631786⟩⟩,
        ⟨⟨true,130085306⟩,⟨true,129411053⟩⟩, ⟨⟨false,13670196⟩,⟨false,13753005⟩⟩,
        ⟨⟨true,1469216⟩,⟨true,1458788⟩⟩, ⟨⟨false,156833⟩,⟨false,158494⟩⟩,
        ⟨⟨true,17412⟩,⟨true,16792⟩⟩, ⟨⟨false,1661⟩,⟨false,2168⟩⟩, ⟨⟨true,480⟩,⟨false,12⟩⟩,
        ⟨⟨true,151⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14194013293959⟩,⟨false,14207892741691⟩⟩, [
        ⟨⟨false,14133514124125⟩,⟨false,14147415257480⟩⟩,
        ⟨⟨true,1248804871530⟩,⟨true,1246383623834⟩⟩,
        ⟨⟨false,120500148301⟩,⟨false,120833646537⟩⟩,
        ⟨⟨true,12086594068⟩,⟨true,12043395431⟩⟩, ⟨⟨false,1234417068⟩,⟨false,1239847914⟩⟩,
        ⟨⟨true,129351721⟩,⟨true,128680243⟩⟩, ⟨⟨false,13591869⟩,⟨false,13674353⟩⟩,
        ⟨⟨true,1460692⟩,⟨true,1450256⟩⟩, ⟨⟨false,155891⟩,⟨false,157590⟩⟩,
        ⟨⟨true,17327⟩,⟨true,16657⟩⟩, ⟨⟨false,1633⟩,⟨false,2190⟩⟩, ⟨⟨true,495⟩,⟨false,45⟩⟩], [
        ⟨⟨false,14194013293959⟩,⟨false,14207892741691⟩⟩,
        ⟨⟨true,1254855118543⟩,⟨true,1252430669589⟩⟩,
        ⟨⟨false,121119991973⟩,⟨false,121454347767⟩⟩,
        ⟨⟨true,12151356085⟩,⟨true,12108013657⟩⟩, ⟨⟨false,1241242767⟩,⟨false,1246694529⟩⟩,
        ⟨⟨true,130083003⟩,⟨true,129408685⟩⟩, ⟨⟨false,13670262⟩,⟨false,13753119⟩⟩,
        ⟨⟨true,1469232⟩,⟨true,1458756⟩⟩, ⟨⟨false,156817⟩,⟨false,158526⟩⟩,
        ⟨⟨true,17428⟩,⟨true,16760⟩⟩, ⟨⟨false,1645⟩,⟨false,2200⟩⟩, ⟨⟨true,496⟩,⟨false,44⟩⟩,
        ⟨⟨true,167⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14215365519445⟩,⟨false,14229258763774⟩⟩, [
        ⟨⟨false,14154839058223⟩,⟨false,14168754041910⟩⟩,
        ⟨⟨true,1247731618349⟩,⟨true,1245308425626⟩⟩,
        ⟨⟨false,120554557279⟩,⟨false,120888224027⟩⟩,
        ⟨⟨true,12083815543⟩,⟨true,12040604886⟩⟩, ⟨⟨false,1234559966⟩,⟨false,1239991640⟩⟩,
        ⟨⟨true,129344340⟩,⟨true,128672766⟩⟩, ⟨⟨false,13592232⟩,⟨false,13674767⟩⟩,
        ⟨⟨true,1460696⟩,⟨true,1450212⟩⟩, ⟨⟨false,155875⟩,⟨false,157622⟩⟩,
        ⟨⟨true,17343⟩,⟨true,16625⟩⟩, ⟨⟨false,1617⟩,⟨false,2222⟩⟩, ⟨⟨true,511⟩,⟨false,77⟩⟩], [
        ⟨⟨false,14215365519445⟩,⟨false,14229258763774⟩⟩,
        ⟨⟨true,1253780471719⟩,⟨true,1251354078637⟩⟩,
        ⟨⟨false,121174472637⟩,⟨false,121508996981⟩⟩,
        ⟨⟨true,12148573848⟩,⟨true,12105219389⟩⟩, ⟨⟨false,1241385856⟩,⟨false,1246838449⟩⟩,
        ⟨⟨true,130075614⟩,⟨true,129401197⟩⟩, ⟨⟨false,13670626⟩,⟨false,13753533⟩⟩,
        ⟨⟨true,1469236⟩,⟨true,1458712⟩⟩, ⟨⟨false,156801⟩,⟨false,158558⟩⟩,
        ⟨⟨true,17444⟩,⟨true,16728⟩⟩, ⟨⟨false,1629⟩,⟨false,2232⟩⟩, ⟨⟨true,512⟩,⟨false,76⟩⟩,
        ⟨⟨true,183⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14227627604960⟩,⟨false,14241530879542⟩⟩, [
        ⟨⟨false,14167074736603⟩,⟨false,14180999785678⟩⟩,
        ⟨⟨true,1246930744886⟩,⟨true,1244506144246⟩⟩,
        ⟨⟨false,120607205121⟩,⟨false,120941018901⟩⟩,
        ⟨⟨true,12080339386⟩,⟨true,12037115426⟩⟩, ⟨⟨false,1234790474⟩,⟨false,1240223293⟩⟩,
        ⟨⟨true,129329010⟩,⟨true,128657301⟩⟩, ⟨⟨false,13593235⟩,⟨false,13675824⟩⟩,
        ⟨⟨true,1460651⟩,⟨true,1450119⟩⟩, ⟨⟨false,155859⟩,⟨false,157654⟩⟩,
        ⟨⟨true,17359⟩,⟨true,16593⟩⟩, ⟨⟨false,1601⟩,⟨false,2254⟩⟩, ⟨⟨true,527⟩,⟨false,109⟩⟩], [
        ⟨⟨false,14227627604960⟩,⟨false,14241530879542⟩⟩,
        ⟨⟨true,1252977854640⟩,⟨true,1250550054218⟩⟩,
        ⟨⟨false,121227236106⟩,⟨false,121561907564⟩⟩,
        ⟨⟨true,12145089990⟩,⟨true,12101722214⟩⟩, ⟨⟨false,1241616880⟩,⟨false,1247070618⟩⟩,
        ⟨⟨true,130060249⟩,⟨true,129385696⟩⟩, ⟨⟨false,13671631⟩,⟨false,13754593⟩⟩,
        ⟨⟨true,1469191⟩,⟨true,1458619⟩⟩, ⟨⟨false,156785⟩,⟨false,158590⟩⟩,
        ⟨⟨true,17460⟩,⟨true,16696⟩⟩, ⟨⟨false,1613⟩,⟨false,2264⟩⟩, ⟨⟨true,528⟩,⟨false,108⟩⟩,
        ⟨⟨true,199⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14234608510877⟩,⟨false,14248518727045⟩⟩, [
        ⟨⟨false,14174032866047⟩,⟨false,14187964876194⟩⟩,
        ⟨⟨true,1246369520760⟩,⟨true,1243943906016⟩⟩,
        ⟨⟨false,120652603014⟩,⟨false,120986537676⟩⟩,
        ⟨⟨true,12076656458⟩,⟨true,12033419358⟩⟩, ⟨⟨false,1235090116⟩,⟨false,1240524294⟩⟩,
        ⟨⟨true,129304581⟩,⟨true,128632697⟩⟩, ⟨⟨false,13595211⟩,⟨false,13677862⟩⟩,
        ⟨⟨true,1460513⟩,⟨true,1449930⟩⟩, ⟨⟨false,155848⟩,⟨false,157691⟩⟩,
        ⟨⟨true,17375⟩,⟨true,16561⟩⟩, ⟨⟨false,1585⟩,⟨false,2286⟩⟩, ⟨⟨true,543⟩,⟨false,141⟩⟩], [
        ⟨⟨false,14234608510877⟩,⟨false,14248518727045⟩⟩,
        ⟨⟨true,1252414782699⟩,⟨true,1249985968177⟩⟩,
        ⟨⟨false,121272784339⟩,⟨false,121607576822⟩⟩,
        ⟨⟨true,12141394794⟩,⟨true,12098013857⟩⟩, ⟨⟨false,1241917528⟩,⟨false,1247372626⟩⟩,
        ⟨⟨true,130035739⟩,⟨true,129361007⟩⟩, ⟨⟨false,13673615⟩,⟨false,13756636⟩⟩,
        ⟨⟨true,1469051⟩,⟨true,1458428⟩⟩, ⟨⟨false,156774⟩,⟨false,158627⟩⟩,
        ⟨⟨true,17476⟩,⟨true,16664⟩⟩, ⟨⟨false,1597⟩,⟨false,2296⟩⟩, ⟨⟨true,544⟩,⟨false,140⟩⟩,
        ⟨⟨true,215⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14238548413416⟩,⟨false,14252463260084⟩⟩, [
        ⟨⟨false,14177954612551⟩,⟨false,14191891261784⟩⟩,
        ⟨⟨true,1245993274887⟩,⟨true,1243566943794⟩⟩,
        ⟨⟨false,120688774310⟩,⟨false,121022804585⟩⟩,
        ⟨⟨true,12073171893⟩,⟨true,12029922771⟩⟩, ⟨⟨false,1235426494⟩,⟨false,1240862125⟩⟩,
        ⟨⟨true,129272061⟩,⟨true,128599969⟩⟩, ⟨⟨false,13598341⟩,⟨false,13681059⟩⟩,
        ⟨⟨true,1460230⟩,⟨true,1449597⟩⟩, ⟨⟨false,155854⟩,⟨false,157745⟩⟩,
        ⟨⟨true,17391⟩,⟨true,16529⟩⟩, ⟨⟨false,1569⟩,⟨false,2318⟩⟩, ⟨⟨true,559⟩,⟨false,173⟩⟩], [
        ⟨⟨false,14238548413416⟩,⟨false,14252463260084⟩⟩,
        ⟨⟨true,1252036787698⟩,⟨true,1249607256341⟩⟩,
        ⟨⟨false,121309124495⟩,⟨false,121644012767⟩⟩,
        ⟨⟨true,12137893896⟩,⟨true,12094500901⟩⟩, ⟨⟨false,1242255487⟩,⟨false,1247712048⟩⟩,
        ⟨⟨true,130003065⟩,⟨true,129328123⟩⟩, ⟨⟨false,13676760⟩,⟨false,13759847⟩⟩,
        ⟨⟨true,1468767⟩,⟨true,1458095⟩⟩, ⟨⟨false,156780⟩,⟨false,158681⟩⟩,
        ⟨⟨true,17492⟩,⟨true,16632⟩⟩, ⟨⟨false,1581⟩,⟨false,2328⟩⟩, ⟨⟨true,560⟩,⟨false,172⟩⟩,
        ⟨⟨true,231⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14240752788127⟩,⟨false,14254670634372⟩⟩, [
        ⟨⟨false,14180145336142⟩,⟨false,14194084986889⟩⟩,
        ⟨⟨true,1245749455545⟩,⟨true,1243322629504⟩⟩,
        ⟨⟨false,120715952728⟩,⟨false,121050056477⟩⟩,
        ⟨⟨true,12070137642⟩,⟨true,12026878142⟩⟩, ⟨⟨false,1235765760⟩,⟨false,1241202828⟩⟩,
        ⟨⟨true,129234086⟩,⟨true,128561764⟩⟩, ⟨⟨false,13602579⟩,⟨false,13685369⟩⟩,
        ⟨⟨true,1459775⟩,⟨true,1449092⟩⟩, ⟨⟨false,155883⟩,⟨false,157823⟩⟩,
        ⟨⟨true,17407⟩,⟨true,16497⟩⟩, ⟨⟨false,1553⟩,⟨false,2350⟩⟩, ⟨⟨true,575⟩,⟨false,205⟩⟩], [
        ⟨⟨false,14240752788127⟩,⟨false,14254670634372⟩⟩,
        ⟨⟨true,1251791444284⟩,⟨true,1249361417148⟩⟩,
        ⟨⟨false,121336473335⟩,⟨false,121671435291⟩⟩,
        ⟨⟨true,12134840560⟩,⟨true,12091437151⟩⟩, ⟨⟨false,1242596892⟩,⟨false,1248054898⟩⟩,
        ⟨⟨true,129964850⟩,⟨true,129289676⟩⟩, ⟨⟨false,13681024⟩,⟨false,13764185⟩⟩,
        ⟨⟨true,1468309⟩,⟨true,1457587⟩⟩, ⟨⟨false,156810⟩,⟨false,158760⟩⟩,
        ⟨⟨true,17508⟩,⟨true,16600⟩⟩, ⟨⟨false,1565⟩,⟨false,2360⟩⟩, ⟨⟨true,576⟩,⟨false,204⟩⟩,
        ⟨⟨true,247⟩,⟨false,526⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,19634136210⟩,⟨true,9817068105⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,19634136210⟩,⟨true,9817068105⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z55B0
