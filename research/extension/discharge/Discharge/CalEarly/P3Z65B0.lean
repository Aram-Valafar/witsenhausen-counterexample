import Discharge.CalEarly.P3Z65D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z65B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z65D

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

private def midA : Iv := ⟨⟨false,22599280778077⟩,⟨false,22601318254620⟩⟩
private def halfA : Iv := ⟨⟨false,4012438415535⟩,⟨false,4012501546721⟩⟩
private def midB : Iv := ⟨⟨false,30691887211014⟩,⟨false,30692937514879⟩⟩
private def halfB : Iv := ⟨⟨false,4079117713537⟩,⟨false,4080168017402⟩⟩
private def midDiff : Iv := ⟨⟨true,8092606432939⟩,⟨true,8091619260256⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138491804460⟩,⟨true,4138438006503⟩⟩,
    ⟨⟨false,132009176726⟩,⟨false,132010097634⟩⟩, ⟨⟨false,1175932123⟩,⟨false,1176022920⟩⟩,
    ⟨⟨true,13617896⟩,⟨true,13617775⟩⟩, ⟨⟨true,1044172⟩,⟨true,1044080⟩⟩,
    ⟨⟨false,10925⟩,⟨false,10928⟩⟩, ⟨⟨false,1354⟩,⟨false,1357⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138438644121⟩,⟨false,4138491202725⟩⟩,
    ⟨⟨false,129587041234⟩,⟨false,129623031728⟩⟩, ⟨⟨false,1414494803⟩,⟨false,1415161846⟩⟩,
    ⟨⟨true,11666012⟩,⟨true,11653664⟩⟩, ⟨⟨true,1230782⟩,⟨true,1229539⟩⟩,
    ⟨⟨false,4644⟩,⟨false,4666⟩⟩, ⟨⟨false,1827⟩,⟨false,1835⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1818098489442⟩,⟨false,1818695558343⟩⟩, [
        ⟨⟨false,1806692583878⟩,⟨false,1807295284965⟩⟩,
        ⟨⟨true,202624746141⟩,⟨true,202461797328⟩⟩,
        ⟨⟨false,22719519685⟩,⟨false,22748742991⟩⟩, ⟨⟨true,2557519646⟩,⟨true,2552980493⟩⟩,
        ⟨⟨false,287264704⟩,⟨false,287919719⟩⟩, ⟨⟨true,32456983⟩,⟨true,32366563⟩⟩,
        ⟨⟨false,3651586⟩,⟨false,3663726⟩⟩, ⟨⟨true,414114⟩,⟨true,412494⟩⟩,
        ⟨⟨false,46645⟩,⟨false,46880⟩⟩, ⟨⟨true,5334⟩,⟨true,5262⟩⟩,
        ⟨⟨false,576⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1818098489442⟩,⟨false,1818695558343⟩⟩,
        ⟨⟨true,203906429730⟩,⟨true,203743483149⟩⟩,
        ⟨⟨false,22863737811⟩,⟨false,22893033291⟩⟩, ⟨⟨true,2573785524⟩,⟨true,2569229914⟩⟩,
        ⟨⟨false,289097982⟩,⟨false,289755808⟩⟩, ⟨⟨true,32664515⟩,⟨true,32573663⟩⟩,
        ⟨⟨false,3675012⟩,⟨false,3687215⟩⟩, ⟨⟨true,416774⟩,⟨true,415145⟩⟩,
        ⟨⟨false,46947⟩,⟨false,47183⟩⟩, ⟨⟨true,5367⟩,⟨true,5296⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3142865532353⟩,⟨false,3143847367799⟩⟩, [
        ⟨⟨false,3125154239611⟩,⟨false,3126145790960⟩⟩,
        ⟨⟨true,331339051042⟩,⟨true,331068606959⟩⟩,
        ⟨⟨false,35287222957⟩,⟨false,35333916291⟩⟩, ⟨⟨true,3790296613⟩,⟨true,3783348691⟩⟩,
        ⟨⟨false,407932561⟩,⟨false,408893979⟩⟩, ⟨⟨true,44349500⟩,⟨true,44221892⟩⟩,
        ⟨⟨false,4818351⟩,⟨false,4834895⟩⟩, ⟨⟨true,529660⟩,⟨true,527504⟩⟩,
        ⟨⟨false,57981⟩,⟨false,58316⟩⟩, ⟨⟨true,6489⟩,⟨true,6363⟩⟩,
        ⟨⟨false,665⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3142865532353⟩,⟨false,3143847367799⟩⟩,
        ⟨⟨true,333237982912⟩,⟨true,332967589890⟩⟩,
        ⟨⟨false,35491982722⟩,⟨false,35538778648⟩⟩, ⟨⟨true,3812517144⟩,⟨true,3805546238⟩⟩,
        ⟨⟨false,410351246⟩,⟨false,411316475⟩⟩, ⟨⟨true,44614879⟩,⟨true,44486705⟩⟩,
        ⟨⟨false,4847474⟩,⟨false,4864098⟩⟩, ⟨⟨true,532888⟩,⟨true,530719⟩⟩,
        ⟨⟨false,58341⟩,⟨false,58677⟩⟩, ⟨⟨true,6525⟩,⟨true,6401⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4100168192219⟩,⟨false,4101391771208⟩⟩, [
        ⟨⟨false,4079156383519⟩,⟨false,4080392457624⟩⟩,
        ⟨⟨true,410548149379⟩,⟨true,410207112872⟩⟩,
        ⟨⟨false,41868892746⟩,⟨false,41925759929⟩⟩, ⟨⟨true,4340269330⟩,⟨true,4332104346⟩⟩,
        ⟨⟨false,453799362⟩,⟨false,454894197⟩⟩, ⟨⟨true,48206447⟩,⟨true,48064909⟩⟩,
        ⟨⟨false,5141096⟩,⟨false,5159077⟩⟩, ⟨⟨true,556984⟩,⟨true,554661⟩⟩,
        ⟨⟨false,60250⟩,⟨false,60646⟩⟩, ⟨⟨true,6709⟩,⟨true,6532⟩⟩,
        ⟨⟨false,657⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4100168192219⟩,⟨false,4101391771208⟩⟩,
        ⟨⟨true,412722221906⟩,⟨true,412381282695⟩⟩,
        ⟨⟨false,42096653705⟩,⟨false,42153635524⟩⟩, ⟨⟨true,4364419446⟩,⟨true,4356229104⟩⟩,
        ⟨⟨false,456379903⟩,⟨false,457478870⟩⟩, ⟨⟨true,48485489⟩,⟨true,48343344⟩⟩,
        ⟨⟨false,5171367⟩,⟨false,5189436⟩⟩, ⟨⟨true,560310⟩,⟨true,557973⟩⟩,
        ⟨⟨false,60618⟩,⟨false,61017⟩⟩, ⟨⟨true,6746⟩,⟨true,6572⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4786203797303⟩,⟨false,4787574638975⟩⟩, [
        ⟨⟨false,4763585481970⟩,⟨false,4764970591149⟩⟩,
        ⟨⟨true,457338089968⟩,⟨true,456950772832⟩⟩,
        ⟨⟨false,45073451703⟩,⟨false,45136049573⟩⟩, ⟨⟨true,4561358440⟩,⟨true,4552617327⟩⟩,
        ⟨⟨false,469028757⟩,⟨false,470176369⟩⟩, ⟨⟨true,49266579⟩,⟨true,49120428⟩⟩,
        ⟨⟨false,5214489⟩,⟨false,5232889⟩⟩, ⟨⟨true,562159⟩,⟨true,559763⟩⟩,
        ⟨⟨false,60584⟩,⟨false,61032⟩⟩, ⟨⟨true,6758⟩,⟨true,6533⟩⟩,
        ⟨⟨false,641⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4786203797303⟩,⟨false,4787574638975⟩⟩,
        ⟨⟨true,459622680116⟩,⟨true,459235490603⟩⟩,
        ⟨⟨false,45308847540⟩,⟨false,45371564471⟩⟩, ⟨⟨true,4586038496⟩,⟨true,4577271251⟩⟩,
        ⟨⟨false,471646103⟩,⟨false,472797930⟩⟩, ⟨⟨true,49548196⟩,⟨true,49401432⟩⟩,
        ⟨⟨false,5244939⟩,⟨false,5263428⟩⟩, ⟨⟨true,565499⟩,⟨true,563087⟩⟩,
        ⟨⟨false,60954⟩,⟨false,61404⟩⟩, ⟨⟨true,6795⟩,⟨true,6573⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5273767858690⟩,⟨false,5275224919360⟩⟩, [
        ⟨⟨false,5250444828861⟩,⟨false,5251917201853⟩⟩,
        ⟨⟨true,483448681532⟩,⟨true,483031002496⟩⟩,
        ⟨⟨false,46479255106⟩,⟨false,46544930019⟩⟩, ⟨⟨true,4637843676⟩,⟨true,4628854508⟩⟩,
        ⟨⟨false,473187334⟩,⟨false,474353102⟩⟩, ⟨⟨true,49495968⟩,⟨true,49348530⟩⟩,
        ⟨⟨false,5227052⟩,⟨false,5245570⟩⟩, ⟨⟨true,562885⟩,⟨true,560436⟩⟩,
        ⟨⟨false,60599⟩,⟨false,61095⟩⟩, ⟨⟨true,6790⟩,⟨true,6517⟩⟩,
        ⟨⟨false,625⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5273767858690⟩,⟨false,5275224919360⟩⟩,
        ⟨⟨true,485771473094⟩,⟨true,485353937203⟩⟩,
        ⟨⟨false,46716735611⟩,⟨false,46782531054⟩⟩, ⟨⟨true,4662638300⟩,⟨true,4653622786⟩⟩,
        ⟨⟨false,475810988⟩,⟨false,476980990⟩⟩, ⟨⟨true,49777938⟩,⟨true,49629881⟩⟩,
        ⟨⟨false,5257523⟩,⟨false,5276128⟩⟩, ⟨⟨true,566227⟩,⟨true,563761⟩⟩,
        ⟨⟨false,60969⟩,⟨false,61467⟩⟩, ⟨⟨true,6827⟩,⟨true,6557⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5617408368668⟩,⟨false,5618913216625⟩⟩, [
        ⟨⟨false,5593823374683⟩,⟨false,5595344086562⟩⟩,
        ⟨⟨true,496782154407⟩,⟨true,496344480964⟩⟩,
        ⟨⟨false,47001657963⟩,⟨false,47068863533⟩⟩, ⟨⟨true,4658668435⟩,⟨true,4649587492⟩⟩,
        ⟨⟨false,474019010⟩,⟨false,475189785⟩⟩, ⟨⟨true,49529935⟩,⟨true,49382211⟩⟩,
        ⟨⟨false,5228406⟩,⟨false,5246985⟩⟩, ⟨⟨true,562966⟩,⟨true,560468⟩⟩,
        ⟨⟨false,60583⟩,⟨false,61127⟩⟩, ⟨⟨true,6822⟩,⟨true,6501⟩⟩,
        ⟨⟨false,609⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5617408368668⟩,⟨false,5618913216625⟩⟩,
        ⟨⟨true,499115336627⟩,⟨true,498677812308⟩⟩,
        ⟨⟨false,47239555520⟩,⟨false,47306882040⟩⟩, ⟨⟨true,4683480003⟩,⟨true,4674372664⟩⟩,
        ⟨⟨false,476643355⟩,⟨false,477818367⟩⟩, ⟨⟨true,49811932⟩,⟨true,49663592⟩⟩,
        ⟨⟨false,5258880⟩,⟨false,5277544⟩⟩, ⟨⟨true,566308⟩,⟨true,563793⟩⟩,
        ⟨⟨false,60953⟩,⟨false,61499⟩⟩, ⟨⟨true,6859⟩,⟨true,6541⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5857603755304⟩,⟨false,5859132943343⟩⟩, [
        ⟨⟨false,5833947651055⟩,⟨false,5835492941981⟩⟩,
        ⟨⟨true,502536166133⟩,⟨true,502085232508⟩⟩,
        ⟨⟨false,47143287499⟩,⟨false,47211150223⟩⟩, ⟨⟨true,4662287070⟩,⟨true,4653180612⟩⟩,
        ⟨⟨false,474112381⟩,⟨false,475284092⟩⟩, ⟨⟨true,49532464⟩,⟨true,49384669⟩⟩,
        ⟨⟨false,5228449⟩,⟨false,5247076⟩⟩, ⟨⟨true,562998⟩,⟨true,560452⟩⟩,
        ⟨⟨false,60567⟩,⟨false,61159⟩⟩, ⟨⟨true,6854⟩,⟨true,6485⟩⟩,
        ⟨⟨false,593⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5857603755304⟩,⟨false,5859132943343⟩⟩,
        ⟨⟨true,504871150921⟩,⟨true,504420367768⟩⟩,
        ⟨⟨false,47381231938⟩,⟨false,47449215705⟩⟩, ⟨⟨true,4687099886⟩,⟨true,4677967026⟩⟩,
        ⟨⟨false,476736761⟩,⟨false,477912707⟩⟩, ⟨⟨true,49814461⟩,⟨true,49666050⟩⟩,
        ⟨⟨false,5258923⟩,⟨false,5277635⟩⟩, ⟨⟨true,566340⟩,⟨true,563777⟩⟩,
        ⟨⟨false,60937⟩,⟨false,61531⟩⟩, ⟨⟨true,6891⟩,⟨true,6525⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6024103129700⟩,⟨false,6025642916101⟩⟩, [
        ⟨⟨false,6000438712641⟩,⟨false,6001994658091⟩⟩,
        ⟨⟨true,504039305835⟩,⟨true,503579489984⟩⟩,
        ⟨⟨false,47159764080⟩,⟨false,47227811283⟩⟩, ⟨⟨true,4662491598⟩,⟨true,4653381754⟩⟩,
        ⟨⟨false,474114965⟩,⟨false,475286772⟩⟩, ⟨⟨true,49532527⟩,⟨true,49384683⟩⟩,
        ⟨⟨false,5228433⟩,⟨false,5247108⟩⟩, ⟨⟨true,563030⟩,⟨true,560436⟩⟩,
        ⟨⟨false,60551⟩,⟨false,61191⟩⟩, ⟨⟨true,6886⟩,⟨true,6469⟩⟩,
        ⟨⟨false,577⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6024103129700⟩,⟨false,6025642916101⟩⟩,
        ⟨⟨true,506374392045⟩,⟨true,505914726664⟩⟩,
        ⟨⟨false,47397709826⟩,⟨false,47465878087⟩⟩, ⟨⟨true,4687304432⟩,⟨true,4678168185⟩⟩,
        ⟨⟨false,476739346⟩,⟨false,477915387⟩⟩, ⟨⟨true,49814524⟩,⟨true,49666064⟩⟩,
        ⟨⟨false,5258907⟩,⟨false,5277667⟩⟩, ⟨⟨true,566372⟩,⟨true,563761⟩⟩,
        ⟨⟨false,60921⟩,⟨false,61563⟩⟩, ⟨⟨true,6923⟩,⟨true,6509⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6138559533058⟩,⟨false,6140106563122⟩⟩, [
        ⟨⟨false,6114891975295⟩,⟨false,6116455192950⟩⟩,
        ⟨⟨true,503355774429⟩,⟨true,502889924229⟩⟩,
        ⟨⟨false,47165976113⟩,⟨false,47234104667⟩⟩, ⟨⟨true,4662427871⟩,⟨true,4653316792⟩⟩,
        ⟨⟨false,474115648⟩,⟨false,475287515⟩⟩, ⟨⟨true,49532540⟩,⟨true,49384648⟩⟩,
        ⟨⟨false,5228417⟩,⟨false,5247140⟩⟩, ⟨⟨true,563047⟩,⟨true,560405⟩⟩,
        ⟨⟨false,60535⟩,⟨false,61223⟩⟩, ⟨⟨true,6903⟩,⟨true,6438⟩⟩,
        ⟨⟨false,561⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6138559533058⟩,⟨false,6140106563122⟩⟩,
        ⟨⟨true,505690828326⟩,⟨true,505225128881⟩⟩,
        ⟨⟨false,47403922213⟩,⟨false,47472171827⟩⟩, ⟨⟨true,4687240703⟩,⟨true,4678103220⟩⟩,
        ⟨⟨false,476740029⟩,⟨false,477916130⟩⟩, ⟨⟨true,49814537⟩,⟨true,49666029⟩⟩,
        ⟨⟨false,5258891⟩,⟨false,5277699⟩⟩, ⟨⟨true,566389⟩,⟨true,563730⟩⟩,
        ⟨⟨false,60905⟩,⟨false,61595⟩⟩, ⟨⟨true,6940⟩,⟨true,6478⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6216586732109⟩,⟨false,6218141981933⟩⟩, [
        ⟨⟨false,6192901090304⟩,⟨false,6194472607388⟩⟩,
        ⟨⟨true,501714528215⟩,⟨true,501244514430⟩⟩,
        ⟨⟨false,47201976467⟩,⟨false,47270271455⟩⟩, ⟨⟨true,4661608003⟩,⟨true,4652491105⟩⟩,
        ⟨⟨false,474134932⟩,⟨false,475307009⟩⟩, ⟨⟨true,49532096⟩,⟨true,49384153⟩⟩,
        ⟨⟨false,5228407⟩,⟨false,5247178⟩⟩, ⟨⟨true,563063⟩,⟨true,560373⟩⟩,
        ⟨⟨false,60519⟩,⟨false,61255⟩⟩, ⟨⟨true,6919⟩,⟨true,6406⟩⟩,
        ⟨⟨false,545⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6216586732109⟩,⟨false,6218141981933⟩⟩,
        ⟨⟨true,504049170137⟩,⟨true,503579308166⟩⟩,
        ⟨⟨false,47439932261⟩,⟨false,47508348313⟩⟩, ⟨⟨true,4686420602⟩,⟨true,4677277298⟩⟩,
        ⟨⟨false,476759319⟩,⟨false,477935631⟩⟩, ⟨⟨true,49814093⟩,⟨true,49665534⟩⟩,
        ⟨⟨false,5258881⟩,⟨false,5277737⟩⟩, ⟨⟨true,566405⟩,⟨true,563698⟩⟩,
        ⟨⟨false,60889⟩,⟨false,61627⟩⟩, ⟨⟨true,6956⟩,⟨true,6446⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6269338803540⟩,⟨false,6270901845490⟩⟩, [
        ⟨⟨false,6245618064693⟩,⟨false,6247197466460⟩⟩,
        ⟨⟨true,499807632515⟩,⟨true,499334709121⟩⟩,
        ⟨⟨false,47271953624⟩,⟨false,47340448108⟩⟩, ⟨⟨true,4659003863⟩,⟨true,4649876072⟩⟩,
        ⟨⟨false,474233127⟩,⟨false,475405798⟩⟩, ⟨⟨true,49528368⟩,⟨true,49380353⟩⟩,
        ⟨⟨false,5228528⟩,⟨false,5247347⟩⟩, ⟨⟨true,563079⟩,⟨true,560341⟩⟩,
        ⟨⟨false,60503⟩,⟨false,61287⟩⟩, ⟨⟨true,6935⟩,⟨true,6374⟩⟩,
        ⟨⟨false,529⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6269338803540⟩,⟨false,6270901845490⟩⟩,
        ⟨⟨true,502140968327⟩,⟨true,501668198445⟩⟩,
        ⟨⟨false,47509958686⟩,⟨false,47578574225⟩⟩, ⟨⟨true,4683814580⟩,⟨true,4674660384⟩⟩,
        ⟨⟨false,476857584⟩,⟨false,478034492⟩⟩, ⟨⟨true,49810362⟩,⟨true,49661730⟩⟩,
        ⟨⟨false,5259002⟩,⟨false,5277906⟩⟩, ⟨⟨true,566421⟩,⟨true,563666⟩⟩,
        ⟨⟨false,60873⟩,⟨false,61659⟩⟩, ⟨⟨true,6972⟩,⟨true,6414⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6304707625550⟩,⟨false,6306277401376⟩⟩, [
        ⟨⟨false,6280939819087⟩,⟨false,6282526040138⟩⟩,
        ⟨⟨true,497993119203⟩,⟨true,497518140057⟩⟩,
        ⟨⟨false,47365840255⟩,⟨false,47434532449⟩⟩, ⟨⟨true,4654111004⟩,⟨true,4644968425⟩⟩,
        ⟨⟨false,474489892⟩,⟨false,475663616⟩⟩, ⟨⟨true,49514821⟩,⟨true,49366695⟩⟩,
        ⟨⟨false,5229225⟩,⟨false,5248096⟩⟩, ⟨⟨true,563064⟩,⟨true,560278⟩⟩,
        ⟨⟨false,60487⟩,⟨false,61319⟩⟩, ⟨⟨true,6951⟩,⟨true,6342⟩⟩,
        ⟨⟨false,513⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6304707625550⟩,⟨false,6306277401376⟩⟩,
        ⟨⟨true,500324002210⟩,⟨true,499849178535⟩⟩,
        ⟨⟨false,47603974049⟩,⟨false,47672787305⟩⟩, ⟨⟨true,4678914918⟩,⟨true,4669745929⟩⟩,
        ⟨⟨false,477114711⟩,⟨false,478292672⟩⟩, ⟨⟨true,49796798⟩,⟨true,49648051⟩⟩,
        ⟨⟨false,5259700⟩,⟨false,5278655⟩⟩, ⟨⟨true,566406⟩,⟨true,563603⟩⟩,
        ⟨⟨false,60857⟩,⟨false,61691⟩⟩, ⟨⟨true,6988⟩,⟨true,6382⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6328225022483⟩,⟨false,6329800286765⟩⟩, [
        ⟨⟨false,6304404758905⟩,⟨false,6305996538259⟩⟩,
        ⟨⟨true,496429546525⟩,⟨true,495953102837⟩⟩,
        ⟨⟨false,47470476574⟩,⟨false,47539347002⟩⟩, ⟨⟨true,4647078210⟩,⟨true,4637918495⟩⟩,
        ⟨⟨false,474964593⟩,⟨false,476139845⟩⟩, ⟨⟨true,49482665⟩,⟨true,49334366⟩⟩,
        ⟨⟨false,5231392⟩,⟨false,5250321⟩⟩, ⟨⟨true,562937⟩,⟨true,560103⟩⟩,
        ⟨⟨false,60473⟩,⟨false,61353⟩⟩, ⟨⟨true,6967⟩,⟨true,6310⟩⟩,
        ⟨⟨false,497⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6328225022483⟩,⟨false,6329800286765⟩⟩,
        ⟨⟨true,498756903887⟩,⟨true,498280617534⟩⟩,
        ⟨⟨false,47708848358⟩,⟨false,47777839883⟩⟩, ⟨⟨true,4671865990⟩,⟨true,4662679852⟩⟩,
        ⟨⟨false,477590509⟩,⟨false,478770002⟩⟩, ⟨⟨true,49764568⟩,⟨true,49615647⟩⟩,
        ⟨⟨false,5261870⟩,⟨false,5280883⟩⟩, ⟨⟨true,566279⟩,⟨true,563428⟩⟩,
        ⟨⟨false,60843⟩,⟨false,61725⟩⟩, ⟨⟨true,7004⟩,⟨true,6350⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6343732654200⟩,⟨false,6345312209095⟩⟩, [
        ⟨⟨false,6319860176748⟩,⟨false,6321456299259⟩⟩,
        ⟨⟨true,495162796470⟩,⟨true,494685293849⟩⟩,
        ⟨⟨false,47574597941⟩,⟨false,47643620395⟩⟩, ⟨⟨true,4638495100⟩,⟨true,4629317615⟩⟩,
        ⟨⟨false,475674162⟩,⟨false,476851325⟩⟩, ⟨⟨true,49423859⟩,⟨true,49275322⟩⟩,
        ⟨⟨false,5236258⟩,⟨false,5255255⟩⟩, ⟨⟨true,562551⟩,⟨true,559668⟩⟩,
        ⟨⟨false,60483⟩,⟨false,61412⟩⟩, ⟨⟨true,6983⟩,⟨true,6278⟩⟩,
        ⟨⟨false,481⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6343732654200⟩,⟨false,6345312209095⟩⟩,
        ⟨⟨true,497485849598⟩,⟨true,497008506040⟩⟩,
        ⟨⟨false,47813325558⟩,⟨false,47882469196⟩⟩, ⟨⟨true,4663253375⟩,⟨true,4654049449⟩⟩,
        ⟨⟨false,478302531⟩,⟨false,479483938⟩⟩, ⟨⟨true,49705558⟩,⟨true,49556400⟩⟩,
        ⟨⟨false,5266754⟩,⟨false,5285834⟩⟩, ⟨⟨true,565892⟩,⟨true,562992⟩⟩,
        ⟨⟨false,60853⟩,⟨false,61784⟩⟩, ⟨⟨true,7020⟩,⟨true,6318⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6353873852672⟩,⟨false,6355456655663⟩⟩, [
        ⟨⟨false,6329953285195⟩,⟨false,6331552692720⟩⟩,
        ⟨⟨true,494180219621⟩,⟨true,493701938024⟩⟩,
        ⟨⟨false,47670448488⟩,⟨false,47739595974⟩⟩, ⟨⟨true,4629125593⟩,⟨true,4619930976⟩⟩,
        ⟨⟨false,476591932⟩,⟨false,477771252⟩⟩, ⟨⟨true,49333795⟩,⟨true,49184959⟩⟩,
        ⟨⟨false,5245095⟩,⟨false,5264169⟩⟩, ⟨⟨true,561702⟩,⟨true,558767⟩⟩,
        ⟨⟨false,60544⟩,⟨false,61522⟩⟩, ⟨⟨true,6999⟩,⟨true,6246⟩⟩,
        ⟨⟨false,465⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6353873852672⟩,⟨false,6355456655663⟩⟩,
        ⟨⟨true,496498571786⟩,⟨true,496020450519⟩⟩,
        ⟨⟨false,47909636576⟩,⟨false,47978905377⟩⟩, ⟨⟨true,4653838668⟩,⟨true,4644617578⟩⟩,
        ⟨⟨false,479224748⟩,⟨false,480408319⟩⟩, ⟨⟨true,49615057⟩,⟨true,49465599⟩⟩,
        ⟨⟨false,5275631⟩,⟨false,5294789⟩⟩, ⟨⟨true,565038⟩,⟨true,562089⟩⟩,
        ⟨⟨false,60915⟩,⟨false,61895⟩⟩, ⟨⟨true,7036⟩,⟨true,6286⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6360450743903⟩,⟨false,6362035942251⟩⟩, [
        ⟨⟨false,6336488363335⟩,⟨false,6338090190497⟩⟩,
        ⟨⟨true,493443041400⟩,⟨true,492964189260⟩⟩,
        ⟨⟨false,47753732535⟩,⟨false,47822980071⟩⟩, ⟨⟨true,4619701969⟩,⟨true,4610491706⟩⟩,
        ⟨⟨false,477659861⟩,⟨false,478841470⟩⟩, ⟨⟨true,49212602⟩,⟨true,49063414⟩⟩,
        ⟨⟨false,5258851⟩,⟨false,5278013⟩⟩, ⟨⟨true,560158⟩,⟨true,557168⟩⟩,
        ⟨⟨false,60698⟩,⟨false,61726⟩⟩, ⟨⟨true,7003⟩,⟨true,6201⟩⟩,
        ⟨⟨false,449⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6360450743903⟩,⟨false,6362035942251⟩⟩,
        ⟨⟨true,495756662274⟩,⟨true,495277971191⟩⟩,
        ⟨⟨false,47993456800⟩,⟨false,48062825827⟩⟩, ⟨⟨true,4644354186⟩,⟨true,4635117404⟩⟩,
        ⟨⟨false,480299596⟩,⟨false,481485462⟩⟩, ⟨⟨true,49493075⟩,⟨true,49343266⟩⟩,
        ⟨⟨false,5289475⟩,⟨false,5308723⟩⟩, ⟨⟨true,563484⟩,⟨true,560482⟩⟩,
        ⟨⟨false,61071⟩,⟨false,62099⟩⟩, ⟨⟨true,7039⟩,⟨true,6241⟩⟩,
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
    ⟨true, ⟨⟨false,5285816574944⟩,⟨false,5292183050675⟩⟩, [
        ⟨⟨false,5253824959313⟩,⟨false,5260195994927⟩⟩,
        ⟨⟨true,579240613726⟩,⟨true,578100212094⟩⟩,
        ⟨⟨false,63696445706⟩,⟨false,63871183926⟩⟩, ⟨⟨true,7052352857⟩,⟨true,7027583084⟩⟩,
        ⟨⟨false,776370146⟩,⟨false,779721631⟩⟩, ⟨⟨true,86320562⟩,⟨true,85880818⟩⟩,
        ⟨⟨false,9512161⟩,⟨false,9568648⟩⟩, ⟨⟨true,1062047⟩,⟨true,1054881⟩⟩,
        ⟨⟨false,117114⟩,⟨false,118043⟩⟩, ⟨⟨true,13154⟩,⟨true,12999⟩⟩,
        ⟨⟨false,1424⟩,⟨false,1488⟩⟩, ⟨⟨true,189⟩,⟨true,135⟩⟩], [
        ⟨⟨false,5285816574944⟩,⟨false,5292183050675⟩⟩,
        ⟨⟨true,582772502050⟩,⟨true,581629851576⟩⟩,
        ⟨⟨false,64086384637⟩,⟨false,64261679435⟩⟩, ⟨⟨true,7095583736⟩,⟨true,7070717852⟩⟩,
        ⟨⟨false,781147797⟩,⟨false,784513810⟩⟩, ⟨⟨true,86852451⟩,⟨true,86410667⟩⟩,
        ⟨⟨false,9570993⟩,⟨false,9627756⟩⟩, ⟨⟨true,1068625⟩,⟨true,1061424⟩⟩,
        ⟨⟨false,117844⟩,⟨false,118775⟩⟩, ⟨⟨true,13235⟩,⟨true,13082⟩⟩,
        ⟨⟨false,1434⟩,⟨false,1496⟩⟩, ⟨⟨true,190⟩,⟨true,135⟩⟩, ⟨⟨true,9⟩,⟨false,45⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8631881421262⟩,⟨false,8641781126494⟩⟩, [
        ⟨⟨false,8584491563353⟩,⟨false,8594401918614⟩⟩,
        ⟨⟨true,899206583446⟩,⟨true,897462483031⟩⟩,
        ⟨⟨false,94373553281⟩,⟨false,94632094571⟩⟩, ⟨⟨true,10014925974⟩,⟨true,9979566913⟩⟩,
        ⟨⟨false,1060928428⟩,⟨false,1065548117⟩⟩, ⟨⟨true,113944604⟩,⟨true,113358084⟩⟩,
        ⟨⟨false,12169856⟩,⟨false,12242961⟩⟩, ⟨⟨true,1321396⟩,⟨true,1312351⟩⟩,
        ⟨⟨false,142083⟩,⟨false,143248⟩⟩, ⟨⟨true,15632⟩,⟨true,15404⟩⟩,
        ⟨⟨false,1635⟩,⟨false,1752⟩⟩, ⟨⟨true,238⟩,⟨true,133⟩⟩], [
        ⟨⟨false,8631881421262⟩,⟨false,8641781126494⟩⟩,
        ⟨⟨true,904220897766⟩,⟨true,902473869324⟩⟩,
        ⟨⟨false,94906327202⟩,⟨false,95165614456⟩⟩, ⟨⟨true,10071979717⟩,⟨true,10036494106⟩⟩,
        ⟨⟨false,1067040144⟩,⟨false,1071678503⟩⟩, ⟨⟨true,114606259⟩,⟨true,114017183⟩⟩,
        ⟨⟨false,12241232⟩,⟨false,12314669⟩⟩, ⟨⟨true,1329200⟩,⟨true,1320113⟩⟩,
        ⟨⟨false,142932⟩,⟨false,144103⟩⟩, ⟨⟨true,15723⟩,⟨true,15497⟩⟩,
        ⟨⟨false,1647⟩,⟨false,1760⟩⟩, ⟨⟨true,239⟩,⟨true,133⟩⟩, ⟨⟨true,25⟩,⟨false,77⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10731896288047⟩,⟨false,10743701750250⟩⟩, [
        ⟨⟨false,10677487649663⟩,⟨false,10689308589144⟩⟩,
        ⟨⟨true,1070421234552⟩,⟨true,1068363688071⟩⟩,
        ⟨⟨false,108363204591⟩,⟨false,108660550600⟩⟩,
        ⟨⟨true,11167196476⟩,⟨true,11127552779⟩⟩, ⟨⟨false,1155359323⟩,⟨false,1160423786⟩⟩,
        ⟨⟨true,121775103⟩,⟨true,121144120⟩⟩, ⟨⟨false,12813298⟩,⟨false,12890763⟩⟩,
        ⟨⟨true,1375124⟩,⟨true,1365631⟩⟩, ⟨⟨false,146484⟩,⟨false,147733⟩⟩,
        ⟨⟨true,16029⟩,⟨true,15748⟩⟩, ⟨⟨false,1640⟩,⟨false,1808⟩⟩, ⟨⟨true,270⟩,⟨true,117⟩⟩], [
        ⟨⟨false,10731896288047⟩,⟨false,10743701750250⟩⟩,
        ⟨⟨true,1076011667014⟩,⟨true,1073951037011⟩⟩,
        ⟨⟨false,108943356323⟩,⟨false,109241507333⟩⟩,
        ⟨⟨true,11228165413⟩,⟨true,11188386418⟩⟩, ⟨⟨false,1161793878⟩,⟨false,1166878063⟩⟩,
        ⟨⟨true,122463614⟩,⟨true,121829960⟩⟩, ⟨⟨false,12886896⟩,⟨false,12964705⟩⟩,
        ⟨⟨true,1383114⟩,⟨true,1373578⟩⟩, ⟨⟨false,147347⟩,⟨false,148604⟩⟩,
        ⟨⟨true,16121⟩,⟨true,15843⟩⟩, ⟨⟨false,1652⟩,⟨false,1817⟩⟩, ⟨⟨true,271⟩,⟨true,117⟩⟩,
        ⟨⟨true,41⟩,⟨false,109⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12038597022916⟩,⟨false,12051394439075⟩⟩, [
        ⟨⟨false,11981212124882⟩,⟨false,11994028141707⟩⟩,
        ⟨⟨true,1158373662867⟩,⟨true,1156156031710⟩⟩,
        ⟨⟨false,114297097236⟩,⟨false,114611710339⟩⟩,
        ⟨⟨true,11571347879⟩,⟨true,11530084787⟩⟩, ⟨⟨false,1182762341⟩,⟨false,1187968309⟩⟩,
        ⟨⟨true,123658895⟩,⟨true,123016031⟩⟩, ⟨⟨false,12941577⟩,⟨false,13020043⟩⟩,
        ⟨⟨true,1384040⟩,⟨true,1374434⟩⟩, ⟨⟨false,147067⟩,⟨false,148372⟩⟩,
        ⟨⟨true,16096⟩,⟨true,15766⟩⟩, ⟨⟨false,1624⟩,⟨false,1840⟩⟩, ⟨⟨true,302⟩,⟨true,101⟩⟩], [
        ⟨⟨false,12038597022916⟩,⟨false,12051394439075⟩⟩,
        ⟨⟨true,1164166007298⟩,⟨true,1161945279548⟩⟩,
        ⟨⟨false,114890993648⟩,⟨false,115206428312⟩⟩,
        ⟨⟨true,11633257960⟩,⟨true,11591857347⟩⟩, ⟨⟨false,1189261245⟩,⟨false,1194487171⟩⟩,
        ⟨⟨true,124351858⟩,⟨true,123706295⟩⟩, ⟨⟨false,13015484⟩,⟨false,13094292⟩⟩,
        ⟨⟨true,1392053⟩,⟨true,1382402⟩⟩, ⟨⟨false,147931⟩,⟨false,149244⟩⟩,
        ⟨⟨true,16188⟩,⟨true,15861⟩⟩, ⟨⟨false,1636⟩,⟨false,1849⟩⟩, ⟨⟨true,303⟩,⟨true,101⟩⟩,
        ⟨⟨true,57⟩,⟨false,141⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12844709513323⟩,⟨false,12857999327916⟩⟩, [
        ⟨⟨false,12786186082845⟩,⟨false,12799496232574⟩⟩,
        ⟨⟨true,1201072056091⟩,⟨true,1198773883616⟩⟩,
        ⟨⟨false,116567146205⟩,⟨false,116889036964⟩⟩,
        ⟨⟨true,11693529869⟩,⟨true,11651711826⟩⟩, ⟨⟨false,1189315924⟩,⟨false,1194560981⟩⟩,
        ⟨⟨true,124016578⟩,⟨true,123371052⟩⟩, ⟨⟨false,12960893⟩,⟨false,13039565⟩⟩,
        ⟨⟨true,1385129⟩,⟨true,1375469⟩⟩, ⟨⟨false,147101⟩,⟨false,148455⟩⟩,
        ⟨⟨true,16128⟩,⟨true,15750⟩⟩, ⟨⟨false,1608⟩,⟨false,1872⟩⟩, ⟨⟨true,334⟩,⟨true,85⟩⟩], [
        ⟨⟨false,12844709513323⟩,⟨false,12857999327916⟩⟩,
        ⟨⟨true,1206925392331⟩,⟨true,1204624133043⟩⟩,
        ⟨⟨false,117164329561⟩,⟨false,117487045960⟩⟩,
        ⟨⟨true,11755618496⟩,⟨true,11713662449⟩⟩, ⟨⟨false,1195824521⟩,⟨false,1201089583⟩⟩,
        ⟨⟨true,124710074⟩,⟨true,124061849⟩⟩, ⟨⟨false,13034831⟩,⟨false,13113842⟩⟩,
        ⟨⟨true,1393148⟩,⟨true,1383440⟩⟩, ⟨⟨false,147965⟩,⟨false,149327⟩⟩,
        ⟨⟨true,16220⟩,⟨true,15845⟩⟩, ⟨⟨false,1620⟩,⟨false,1881⟩⟩, ⟨⟨true,335⟩,⟨true,85⟩⟩,
        ⟨⟨true,73⟩,⟨false,173⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13337748104157⟩,⟨false,13351266000163⟩⟩, [
        ⟨⟨false,13278854703726⟩,⟨false,13292393758576⟩⟩,
        ⟨⟨true,1220062561031⟩,⟨true,1217724210204⟩⟩,
        ⟨⟨false,117304556415⟩,⟨false,117629281121⟩⟩,
        ⟨⟨true,11722704630⟩,⟨true,11680723118⟩⟩, ⟨⟨false,1190469058⟩,⟨false,1195722789⟩⟩,
        ⟨⟨true,124063302⟩,⟨true,123417309⟩⟩, ⟨⟨false,12962744⟩,⟨false,13041482⟩⟩,
        ⟨⟨true,1385230⟩,⟨true,1375521⟩⟩, ⟨⟨false,147085⟩,⟨false,148487⟩⟩,
        ⟨⟨true,16160⟩,⟨true,15734⟩⟩, ⟨⟨false,1592⟩,⟨false,1904⟩⟩, ⟨⟨true,366⟩,⟨true,69⟩⟩], [
        ⟨⟨false,13337748104157⟩,⟨false,13351266000163⟩⟩,
        ⟨⟨true,1225930446578⟩,⟨true,1223589014895⟩⟩,
        ⟨⟨false,117902318315⟩,⟨false,118227869508⟩⟩,
        ⟨⟨true,11784816552⟩,⟨true,11742696956⟩⟩, ⟨⟨false,1196978593⟩,⟨false,1202252338⟩⟩,
        ⟨⟨true,124756839⟩,⟨true,124108145⟩⟩, ⟨⟨false,13036684⟩,⟨false,13115760⟩⟩,
        ⟨⟨true,1393249⟩,⟨true,1383493⟩⟩, ⟨⟨false,147949⟩,⟨false,149359⟩⟩,
        ⟨⟨true,16252⟩,⟨true,15829⟩⟩, ⟨⟨false,1604⟩,⟨false,1913⟩⟩, ⟨⟨true,367⟩,⟨true,69⟩⟩,
        ⟨⟨true,89⟩,⟨false,205⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13636721072470⟩,⟨false,13650332979556⟩⟩, [
        ⟨⟨false,13577739263815⟩,⟨false,13591372640737⟩⟩,
        ⟨⟨true,1227227366905⟩,⟨true,1224868897102⟩⟩,
        ⟨⟨false,117480554399⟩,⟨false,117806236301⟩⟩,
        ⟨⟨true,11727193298⟩,⟨true,11685175308⟩⟩, ⟨⟨false,1190584285⟩,⟨false,1195839317⟩⟩,
        ⟨⟨true,124066405⟩,⟨true,123420333⟩⟩, ⟨⟨false,12962803⟩,⟨false,13041590⟩⟩,
        ⟨⟨true,1385262⟩,⟨true,1375505⟩⟩, ⟨⟨false,147069⟩,⟨false,148519⟩⟩,
        ⟨⟨true,16192⟩,⟨true,15718⟩⟩, ⟨⟨false,1576⟩,⟨false,1936⟩⟩, ⟨⟨true,398⟩,⟨true,53⟩⟩], [
        ⟨⟨false,13636721072470⟩,⟨false,13650332979556⟩⟩,
        ⟨⟨true,1233097487322⟩,⟨true,1230735938096⟩⟩,
        ⟨⟨false,118078374176⟩,⟨false,118404882702⟩⟩,
        ⟨⟨true,11789306753⟩,⟨true,11747150675⟩⟩, ⟨⟨false,1197093859⟩,⟨false,1202368909⟩⟩,
        ⟨⟨true,124759945⟩,⟨true,124111169⟩⟩, ⟨⟨false,13036743⟩,⟨false,13115868⟩⟩,
        ⟨⟨true,1393281⟩,⟨true,1383477⟩⟩, ⟨⟨false,147933⟩,⟨false,149391⟩⟩,
        ⟨⟨true,16284⟩,⟨true,15813⟩⟩, ⟨⟨false,1588⟩,⟨false,1945⟩⟩, ⟨⟨true,399⟩,⟨true,53⟩⟩,
        ⟨⟨true,105⟩,⟨false,237⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13816462703713⟩,⟨false,13830104512671⟩⟩, [
        ⟨⟨false,13757471514813⟩,⟨false,13771134857453⟩⟩,
        ⟨⟨true,1228902553233⟩,⟨true,1226533772901⟩⟩,
        ⟨⟨false,117499141404⟩,⟨false,117825041142⟩⟩,
        ⟨⟨true,11727425685⟩,⟨true,11685403671⟩⟩, ⟨⟨false,1190587230⟩,⟨false,1195842373⟩⟩,
        ⟨⟨true,124066472⟩,⟨true,123420352⟩⟩, ⟨⟨false,12962787⟩,⟨false,13041622⟩⟩,
        ⟨⟨true,1385294⟩,⟨true,1375489⟩⟩, ⟨⟨false,147053⟩,⟨false,148551⟩⟩,
        ⟨⟨true,16224⟩,⟨true,15702⟩⟩, ⟨⟨false,1560⟩,⟨false,1968⟩⟩, ⟨⟨true,430⟩,⟨true,37⟩⟩], [
        ⟨⟨false,13816462703713⟩,⟨false,13830104512671⟩⟩,
        ⟨⟨true,1234772788846⟩,⟨true,1232400929081⟩⟩,
        ⟨⟨false,118096962679⟩,⟨false,118423689048⟩⟩,
        ⟨⟨true,11789539159⟩,⟨true,11747379058⟩⟩, ⟨⟨false,1197096804⟩,⟨false,1202371965⟩⟩,
        ⟨⟨true,124760012⟩,⟨true,124111188⟩⟩, ⟨⟨false,13036727⟩,⟨false,13115900⟩⟩,
        ⟨⟨true,1393313⟩,⟨true,1383461⟩⟩, ⟨⟨false,147917⟩,⟨false,149423⟩⟩,
        ⟨⟨true,16316⟩,⟨true,15797⟩⟩, ⟨⟨false,1572⟩,⟨false,1977⟩⟩, ⟨⟨true,431⟩,⟨true,37⟩⟩,
        ⟨⟨true,121⟩,⟨false,269⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13923590226947⟩,⟨false,13937248858505⟩⟩, [
        ⟨⟨false,13864596486196⟩,⟨false,13878276677306⟩⟩,
        ⟨⟨true,1228323445820⟩,⟨true,1225948719098⟩⟩,
        ⟨⟨false,117504182947⟩,⟨false,117830155055⟩⟩,
        ⟨⟨true,11727376318⟩,⟨true,11685353265⟩⟩, ⟨⟨false,1190587729⟩,⟨false,1195842932⟩⟩,
        ⟨⟨true,124066487⟩,⟨true,123420319⟩⟩, ⟨⟨false,12962771⟩,⟨false,13041654⟩⟩,
        ⟨⟨true,1385311⟩,⟨true,1375458⟩⟩, ⟨⟨false,147037⟩,⟨false,148583⟩⟩,
        ⟨⟨true,16241⟩,⟨true,15671⟩⟩, ⟨⟨false,1544⟩,⟨false,2000⟩⟩, ⟨⟨true,447⟩,⟨true,6⟩⟩], [
        ⟨⟨false,13923590226947⟩,⟨false,13937248858505⟩⟩,
        ⟨⟨true,1234193656375⟩,⟨true,1231815850450⟩⟩,
        ⟨⟨false,118102004483⟩,⟨false,118428803228⟩⟩,
        ⟨⟨true,11789489790⟩,⟨true,11747328650⟩⟩, ⟨⟨false,1197097303⟩,⟨false,1202372524⟩⟩,
        ⟨⟨true,124760027⟩,⟨true,124111155⟩⟩, ⟨⟨false,13036711⟩,⟨false,13115932⟩⟩,
        ⟨⟨true,1393330⟩,⟨true,1383430⟩⟩, ⟨⟨false,147901⟩,⟨false,149455⟩⟩,
        ⟨⟨true,16333⟩,⟨true,15766⟩⟩, ⟨⟨false,1556⟩,⟨false,2009⟩⟩, ⟨⟨true,448⟩,⟨true,6⟩⟩,
        ⟨⟨true,137⟩,⟨false,301⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13986887182668⟩,⟨false,14000565770186⟩⟩, [
        ⟨⟨false,13927879873174⟩,⟨false,13941580088110⟩⟩,
        ⟨⟨true,1227044506108⟩,⟨true,1224665819131⟩⟩,
        ⟨⟨false,117531174560⟩,⟨false,117857295944⟩⟩,
        ⟨⟨true,11726783814⟩,⟨true,11684755886⟩⟩, ⟨⟨false,1190601176⟩,⟨false,1195856560⟩⟩,
        ⟨⟨true,124066195⟩,⟨true,123419977⟩⟩, ⟨⟨false,12962757⟩,⟨false,13041689⟩⟩,
        ⟨⟨true,1385327⟩,⟨true,1375426⟩⟩, ⟨⟨false,147021⟩,⟨false,148615⟩⟩,
        ⟨⟨true,16257⟩,⟨true,15639⟩⟩, ⟨⟨false,1528⟩,⟨false,2032⟩⟩, ⟨⟨true,463⟩,⟨false,26⟩⟩], [
        ⟨⟨false,13986887182668⟩,⟨false,14000565770186⟩⟩,
        ⟨⟨true,1232914418761⟩,⟨true,1230532653369⟩⟩,
        ⟨⟨false,118129002868⟩,⟨false,118455950887⟩⟩,
        ⟨⟨true,11788897128⟩,⟨true,11746731109⟩⟩, ⟨⟨false,1197110754⟩,⟨false,1202386156⟩⟩,
        ⟨⟨true,124759735⟩,⟨true,124110813⟩⟩, ⟨⟨false,13036697⟩,⟨false,13115967⟩⟩,
        ⟨⟨true,1393346⟩,⟨true,1383398⟩⟩, ⟨⟨false,147885⟩,⟨false,149487⟩⟩,
        ⟨⟨true,16349⟩,⟨true,15734⟩⟩, ⟨⟨false,1540⟩,⟨false,2041⟩⟩, ⟨⟨true,464⟩,⟨false,26⟩⟩,
        ⟨⟨true,153⟩,⟨false,333⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14023966297877⟩,⟨false,14037662609951⟩⟩, [
        ⟨⟨false,13964935746934⟩,⟨false,13978653755686⟩⟩,
        ⟨⟨true,1225744087288⟩,⟨true,1223362645969⟩⟩,
        ⟨⟨false,117577485121⟩,⟨false,117903781959⟩⟩,
        ⟨⟨true,11725110635⟩,⟨true,11683073730⟩⟩, ⟨⟨false,1190662447⟩,⟨false,1195918299⟩⟩,
        ⟨⟨true,124063943⟩,⟨true,123417658⟩⟩, ⟨⟨false,12962818⟩,⟨false,13041799⟩⟩,
        ⟨⟨true,1385343⟩,⟨true,1375394⟩⟩, ⟨⟨false,147005⟩,⟨false,148647⟩⟩,
        ⟨⟨true,16273⟩,⟨true,15607⟩⟩, ⟨⟨false,1512⟩,⟨false,2064⟩⟩, ⟨⟨true,479⟩,⟨false,58⟩⟩], [
        ⟨⟨false,14023966297877⟩,⟨false,14037662609951⟩⟩,
        ⟨⟨true,1231613160305⟩,⟨true,1229228641610⟩⟩,
        ⟨⟨false,118175344196⟩,⟨false,118502467667⟩⟩,
        ⟨⟨true,11787222809⟩,⟨true,11745047809⟩⟩, ⟨⟨false,1197172069⟩,⟨false,1202447941⟩⟩,
        ⟨⟨true,124757481⟩,⟨true,124108492⟩⟩, ⟨⟨false,13036758⟩,⟨false,13116077⟩⟩,
        ⟨⟨true,1393362⟩,⟨true,1383366⟩⟩, ⟨⟨false,147869⟩,⟨false,149519⟩⟩,
        ⟨⟨true,16365⟩,⟨true,15702⟩⟩, ⟨⟨false,1524⟩,⟨false,2073⟩⟩, ⟨⟨true,480⟩,⟨false,58⟩⟩,
        ⟨⟨true,169⟩,⟨false,365⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14045501089855⟩,⟨false,14059211297676⟩⟩, [
        ⟨⟨false,13986443310467⟩,⟨false,14000175268894⟩⟩,
        ⟨⟨true,1224667493811⟩,⟨true,1222284094748⟩⟩,
        ⟨⟨false,117631768360⟩,⟨false,117958233959⟩⟩,
        ⟨⟨true,11722353528⟩,⟨true,11680304645⟩⟩, ⟨⟨false,1190803476⟩,⟨false,1196060148⟩⟩,
        ⟨⟨true,124056700⟩,⟨true,123410319⟩⟩, ⟨⟨false,12963172⟩,⟨false,13042203⟩⟩,
        ⟨⟨true,1385348⟩,⟨true,1375350⟩⟩, ⟨⟨false,146989⟩,⟨false,148679⟩⟩,
        ⟨⟨true,16289⟩,⟨true,15575⟩⟩, ⟨⟨false,1496⟩,⟨false,2096⟩⟩, ⟨⟨true,495⟩,⟨false,90⟩⟩], [
        ⟨⟨false,14045501089855⟩,⟨false,14059211297676⟩⟩,
        ⟨⟨true,1230535183920⟩,⟨true,1228148708383⟩⟩,
        ⟨⟨false,118229698182⟩,⟨false,118556990455⟩⟩,
        ⟨⟨true,11784462054⟩,⟨true,11742275071⟩⟩, ⟨⟨false,1197313286⟩,⟨false,1202589982⟩⟩,
        ⟨⟨true,124750230⟩,⟨true,124101145⟩⟩, ⟨⟨false,13037112⟩,⟨false,13116481⟩⟩,
        ⟨⟨true,1393367⟩,⟨true,1383322⟩⟩, ⟨⟨false,147853⟩,⟨false,149551⟩⟩,
        ⟨⟨true,16381⟩,⟨true,15670⟩⟩, ⟨⟨false,1508⟩,⟨false,2105⟩⟩, ⟨⟨true,496⟩,⟨false,90⟩⟩,
        ⟨⟨true,185⟩,⟨false,397⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14057900949726⟩,⟨false,14071621288568⟩⟩, [
        ⟨⟨false,13998816756161⟩,⟨false,14012558881034⟩⟩,
        ⟨⟨true,1223862015843⟩,⟨true,1221477197236⟩⟩,
        ⟨⟨false,117684430331⟩,⟨false,118011043524⟩⟩,
        ⟨⟨true,11718895385⟩,⟨true,11676833224⟩⟩, ⟨⟨false,1191031538⟩,⟨false,1196289349⟩⟩,
        ⟨⟨true,124041616⟩,⟨true,123395098⟩⟩, ⟨⟨false,12964154⟩,⟨false,13043238⟩⟩,
        ⟨⟨true,1385305⟩,⟨true,1375258⟩⟩, ⟨⟨false,146973⟩,⟨false,148711⟩⟩,
        ⟨⟨true,16305⟩,⟨true,15543⟩⟩, ⟨⟨false,1480⟩,⟨false,2128⟩⟩, ⟨⟨true,511⟩,⟨false,122⟩⟩], [
        ⟨⟨false,14057900949726⟩,⟨false,14071621288568⟩⟩,
        ⟨⟨true,1229727971379⟩,⟨true,1227340076879⟩⟩,
        ⟨⟨false,118282474553⟩,⟨false,118609914507⟩⟩,
        ⟨⟨true,11780996332⟩,⟨true,11738796060⟩⟩, ⟨⟨false,1197541853⟩,⟨false,1202819688⟩⟩,
        ⟨⟨true,124735110⟩,⟨true,124085891⟩⟩, ⟨⟨false,13038095⟩,⟨false,13117518⟩⟩,
        ⟨⟨true,1393324⟩,⟨true,1383230⟩⟩, ⟨⟨false,147837⟩,⟨false,149583⟩⟩,
        ⟨⟨true,16397⟩,⟨true,15638⟩⟩, ⟨⟨false,1492⟩,⟨false,2137⟩⟩, ⟨⟨true,512⟩,⟨false,122⟩⟩,
        ⟨⟨true,201⟩,⟨false,429⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14064979717257⟩,⟨false,14078707087409⟩⟩, [
        ⟨⟨false,14005872679742⟩,⟨false,14019621855673⟩⟩,
        ⟨⟨true,1223296022272⟩,⟨true,1220910178915⟩⟩,
        ⟨⟨false,117729963129⟩,⟨false,118056697973⟩⟩,
        ⟨⟨true,11715221753⟩,⟨true,11673146441⟩⟩, ⟨⟨false,1191328785⟩,⟨false,1196587950⟩⟩,
        ⟨⟨true,124017516⟩,⟨true,123370823⟩⟩, ⟨⟨false,12966093⟩,⟨false,13045239⟩⟩,
        ⟨⟨true,1385168⟩,⟨true,1375073⟩⟩, ⟨⟨false,146961⟩,⟨false,148747⟩⟩,
        ⟨⟨true,16321⟩,⟨true,15511⟩⟩, ⟨⟨false,1464⟩,⟨false,2160⟩⟩, ⟨⟨true,527⟩,⟨false,154⟩⟩], [
        ⟨⟨false,14064979717257⟩,⟨false,14078707087409⟩⟩,
        ⟨⟨true,1229160134670⟩,⟨true,1226771215440⟩⟩,
        ⟨⟨false,118328156491⟩,⟨false,118655718233⟩⟩,
        ⟨⟨true,11777310599⟩,⟨true,11735097153⟩⟩, ⟨⟨false,1197840086⟩,⟨false,1203119278⟩⟩,
        ⟨⟨true,124710931⟩,⟨true,124061535⟩⟩, ⟨⟨false,13040040⟩,⟨false,13119523⟩⟩,
        ⟨⟨true,1393187⟩,⟨true,1383044⟩⟩, ⟨⟨false,147825⟩,⟨false,149619⟩⟩,
        ⟨⟨true,16413⟩,⟨true,15606⟩⟩, ⟨⟨false,1476⟩,⟨false,2169⟩⟩, ⟨⟨true,528⟩,⟨false,154⟩⟩,
        ⟨⟨true,217⟩,⟨false,461⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14068986200202⟩,⟨false,14082718274275⟩⟩, [
        ⟨⟨false,14009860901876⟩,⟨false,14023614790524⟩⟩,
        ⟨⟨true,1222915504386⟩,⟨true,1220528935426⟩⟩,
        ⟨⟨false,117766343804⟩,⟨false,118093175085⟩⟩,
        ⟨⟨true,11711736307⟩,⟨true,11669648926⟩⟩, ⟨⟨false,1191663395⟩,⟨false,1196924012⟩⟩,
        ⟨⟨true,123985345⟩,⟨true,123338445⟩⟩, ⟨⟨false,12969171⟩,⟨false,13048385⟩⟩,
        ⟨⟨true,1384893⟩,⟨true,1374746⟩⟩, ⟨⟨false,146966⟩,⟨false,148801⟩⟩,
        ⟨⟨true,16337⟩,⟨true,15479⟩⟩, ⟨⟨false,1448⟩,⟨false,2192⟩⟩, ⟨⟨true,543⟩,⟨false,186⟩⟩], [
        ⟨⟨false,14068986200202⟩,⟨false,14082718274275⟩⟩,
        ⟨⟨true,1228777867251⟩,⟨true,1226388221929⟩⟩,
        ⟨⟨false,118364705136⟩,⟨false,118692363490⟩⟩,
        ⟨⟨true,11773808993⟩,⟨true,11731583449⟩⟩, ⟨⟨false,1198176253⟩,⟨false,1203456902⟩⟩,
        ⟨⟨true,124678610⟩,⟨true,124029005⟩⟩, ⟨⟨false,13043136⟩,⟨false,13122684⟩⟩,
        ⟨⟨true,1392910⟩,⟨true,1382717⟩⟩, ⟨⟨false,147831⟩,⟨false,149673⟩⟩,
        ⟨⟨true,16429⟩,⟨true,15574⟩⟩, ⟨⟨false,1460⟩,⟨false,2201⟩⟩, ⟨⟨true,544⟩,⟨false,186⟩⟩,
        ⟨⟨true,233⟩,⟨false,493⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14071234393868⟩,⟨false,14084969524084⟩⟩, [
        ⟨⟨false,14012095325838⟩,⟨false,14025852272696⟩⟩,
        ⟨⟨true,1222668194651⟩,⟨true,1220281123044⟩⟩,
        ⟨⟨false,117793759055⟩,⟨false,118120664625⟩⟩,
        ⟨⟨true,11708692518⟩,⟨true,11666594697⟩⟩, ⟨⟨false,1192001847⟩,⟨false,1197263903⟩⟩,
        ⟨⟨true,123947670⟩,⟨true,123300541⟩⟩, ⟨⟨false,12973353⟩,⟨false,13052635⟩⟩,
        ⟨⟨true,1384447⟩,⟨true,1374249⟩⟩, ⟨⟨false,146994⟩,⟨false,148878⟩⟩,
        ⟨⟨true,16353⟩,⟨true,15447⟩⟩, ⟨⟨false,1432⟩,⟨false,2224⟩⟩, ⟨⟨true,559⟩,⟨false,218⟩⟩], [
        ⟨⟨false,14071234393868⟩,⟨false,14084969524084⟩⟩,
        ⟨⟨true,1228529028694⟩,⟨true,1226138879902⟩⟩,
        ⟨⟨false,118392290396⟩,⟨false,118720023248⟩⟩,
        ⟨⟨true,11770746271⟩,⟨true,11728510243⟩⟩, ⟨⟨false,1198516816⟩,⟨false,1203798911⟩⟩,
        ⟨⟨true,124640700⟩,⟨true,123990864⟩⟩, ⟨⟨false,13047344⟩,⟨false,13126963⟩⟩,
        ⟨⟨true,1392461⟩,⟨true,1382217⟩⟩, ⟨⟨false,147860⟩,⟨false,149750⟩⟩,
        ⟨⟨true,16445⟩,⟨true,15542⟩⟩, ⟨⟨false,1444⟩,⟨false,2233⟩⟩, ⟨⟨true,560⟩,⟨false,218⟩⟩,
        ⟨⟨true,249⟩,⟨false,525⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,176707225893⟩,⟨false,186524293998⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,176707225893⟩,⟨false,186524293998⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z65B0
