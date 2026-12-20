import Discharge.CalEarly.P3Z46D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z46B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z46D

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

private def midA : Iv := ⟨⟨false,22521879583616⟩,⟨false,22523917091918⟩⟩
private def halfA : Iv := ⟨⟨false,4010042428560⟩,⟨false,4010105563902⟩⟩
private def midB : Iv := ⟨⟨false,30651988620296⟩,⟨false,30653038942118⟩⟩
private def halfB : Iv := ⟨⟨false,4119016286298⟩,⟨false,4120066608120⟩⟩
private def midDiff : Iv := ⟨⟨true,8130109036682⟩,⟨true,8129121850197⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136495738609⟩,⟨true,4136443272114⟩⟩,
    ⟨⟨false,131974278452⟩,⟨false,131975199492⟩⟩, ⟨⟨false,1172483683⟩,⟨false,1172574482⟩⟩,
    ⟨⟨true,13622156⟩,⟨true,13622033⟩⟩, ⟨⟨true,1040888⟩,⟨true,1040797⟩⟩,
    ⟨⟨false,10952⟩,⟨false,10956⟩⟩, ⟨⟨false,1346⟩,⟨false,1350⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136442542377⟩,⟨false,4136496504253⟩⟩,
    ⟨⟨false,130954247762⟩,⟨false,130990238888⟩⟩, ⟨⟨false,1439773129⟩,⟨false,1440440273⟩⟩,
    ⟨⟨true,12128569⟩,⟨true,12116210⟩⟩, ⟨⟨true,1277203⟩,⟨true,1275958⟩⟩,
    ⟨⟨false,5200⟩,⟨false,5223⟩⟩, ⟨⟨false,1935⟩,⟨false,1943⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1798093151061⟩,⟨false,1798682581246⟩⟩, [
        ⟨⟨false,1786818701699⟩,⟨false,1787413468474⟩⟩,
        ⟨⟨true,200342601732⟩,⟨true,200183798792⟩⟩,
        ⟨⟨false,22458188358⟩,⟨false,22486573499⟩⟩, ⟨⟨true,2527377161⟩,⟨true,2522974966⟩⟩,
        ⟨⟨false,283816556⟩,⟨false,284451245⟩⟩, ⟨⟨true,32057534⟩,⟨true,31969968⟩⟩,
        ⟨⟨false,3605930⟩,⟨false,3617687⟩⟩, ⟨⟨true,408805⟩,⟨true,407232⟩⟩,
        ⟨⟨false,46038⟩,⟨false,46267⟩⟩, ⟨⟨true,5264⟩,⟨true,5190⟩⟩,
        ⟨⟨false,568⟩,⟨false,620⟩⟩, ⟨⟨true,91⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1798093151061⟩,⟨false,1798682581246⟩⟩,
        ⟨⟨true,201609204615⟩,⟨true,201450391628⟩⟩,
        ⟨⟨false,22600672105⟩,⟨false,22629128386⟩⟩, ⟨⟨true,2543443172⟩,⟨true,2539024903⟩⟩,
        ⟨⟨false,285626873⟩,⟨false,286264297⟩⟩, ⟨⟨true,32262405⟩,⟨true,32174424⟩⟩,
        ⟨⟨false,3629050⟩,⟨false,3640865⟩⟩, ⟨⟨true,411426⟩,⟨true,409850⟩⟩,
        ⟨⟨false,46332⟩,⟨false,46564⟩⟩, ⟨⟨true,5296⟩,⟨true,5226⟩⟩,
        ⟨⟨false,571⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3110167103696⟩,⟨false,3111136872356⟩⟩, [
        ⟨⟨false,3092651140532⟩,⟨false,3093630140766⟩⟩,
        ⟨⟨true,327788457832⟩,⟨true,327524887192⟩⟩,
        ⟨⟨false,34898902780⟩,⟨false,34944264085⟩⟩, ⟨⟨true,3747328443⟩,⟨true,3740588565⟩⟩,
        ⟨⟨false,403201946⟩,⟨false,404133785⟩⟩, ⟨⟨true,43819816⟩,⟨true,43696205⟩⟩,
        ⟨⟨false,4759687⟩,⟨false,4775709⟩⟩, ⟨⟨true,523024⟩,⟨true,520930⟩⟩,
        ⟨⟨false,57245⟩,⟨false,57570⟩⟩, ⟨⟨true,6406⟩,⟨true,6276⟩⟩,
        ⟨⟨false,654⟩,⟨false,756⟩⟩, ⟨⟨true,127⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3110167103696⟩,⟨false,3111136872356⟩⟩,
        ⟨⟨true,329665901370⟩,⟨true,329402362173⟩⟩,
        ⟨⟨false,35101283177⟩,⟨false,35146745656⟩⟩, ⟨⟨true,3769284034⟩,⟨true,3762521708⟩⟩,
        ⟨⟨false,405591128⟩,⟨false,406526678⟩⟩, ⟨⟨true,44081872⟩,⟨true,43957712⟩⟩,
        ⟨⟨false,4788439⟩,⟨false,4804538⟩⟩, ⟨⟨true,526204⟩,⟨true,524105⟩⟩,
        ⟨⟨false,57594⟩,⟨false,57923⟩⟩, ⟨⟨true,6443⟩,⟨true,6318⟩⟩,
        ⟨⟨false,659⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4059670214607⟩,⟨false,4060879248518⟩⟩, [
        ⟨⟨false,4038882541332⟩,⟨false,4040103470620⟩⟩,
        ⟨⟨true,406329254767⟩,⟨true,405996882497⟩⟩,
        ⟨⟨false,41423324383⟩,⟨false,41478576633⟩⟩, ⟨⟨true,4292341885⟩,⟨true,4284419961⟩⟩,
        ⟨⟨false,448644558⟩,⟨false,449705919⟩⟩, ⟨⟨true,47639760⟩,⟨true,47502626⟩⟩,
        ⟨⟨false,5079271⟩,⟨false,5096687⟩⟩, ⟨⟨true,550071⟩,⟨true,547810⟩⟩,
        ⟨⟨false,59491⟩,⟨false,59873⟩⟩, ⟨⟨true,6623⟩,⟨true,6443⟩⟩,
        ⟨⟨false,645⟩,⟨false,797⟩⟩, ⟨⟨true,159⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4059670214607⟩,⟨false,4060879248518⟩⟩,
        ⟨⟨true,408479365498⟩,⟨true,408147066865⟩⟩,
        ⟨⟨false,41648492577⟩,⟨false,41703857911⟩⟩, ⟨⟨true,4316208603⟩,⟨true,4308261901⟩⟩,
        ⟨⟨false,451194008⟩,⟨false,452259392⟩⟩, ⟨⟨true,47915341⟩,⟨true,47777622⟩⟩,
        ⟨⟨false,5109161⟩,⟨false,5126657⟩⟩, ⟨⟨true,553346⟩,⟨true,551084⟩⟩,
        ⟨⟨false,59847⟩,⟨false,60237⟩⟩, ⟨⟨true,6661⟩,⟨true,6486⟩⟩,
        ⟨⟨false,650⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4741108327786⟩,⟨false,4742463292362⟩⟩, [
        ⟨⟨false,4718725909900⟩,⟨false,4720094475176⟩⟩,
        ⟨⟨true,452791116631⟩,⟨true,452413637897⟩⟩,
        ⟨⟨false,44604534560⟩,⟨false,44665361378⟩⟩, ⟨⟨true,4511743959⟩,⟨true,4503261968⟩⟩,
        ⟨⟨false,463754128⟩,⟨false,464866779⟩⟩, ⟨⟨true,48691151⟩,⟨true,48549534⟩⟩,
        ⟨⟨false,5152044⟩,⟨false,5169867⟩⟩, ⟨⟨true,555201⟩,⟨true,552867⟩⟩,
        ⟨⟨false,59821⟩,⟨false,60255⟩⟩, ⟨⟨true,6672⟩,⟨true,6444⟩⟩,
        ⟨⟨false,629⟩,⟨false,829⟩⟩, ⟨⟨true,191⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4741108327786⟩,⟨false,4742463292362⟩⟩,
        ⟨⟨true,455050905406⟩,⟨true,454673528623⟩⟩,
        ⟨⟨false,44837277294⟩,⟨false,44898221574⟩⟩, ⟨⟨true,4536136266⟩,⟨true,4527628744⟩⟩,
        ⟨⟨false,466340068⟩,⟨false,467456826⟩⟩, ⟨⟨true,48969285⟩,⟨true,48827076⟩⟩,
        ⟨⟨false,5182114⟩,⟨false,5200014⟩⟩, ⟨⟨true,558489⟩,⟨true,556154⟩⟩,
        ⟨⟨false,60179⟩,⟨false,60620⟩⟩, ⟨⟨true,6710⟩,⟨true,6487⟩⟩,
        ⟨⟨false,634⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5226115764783⟩,⟨false,5227556264676⟩⟩, [
        ⟨⟨false,5203032802853⟩,⟨false,5204487911786⟩⟩,
        ⟨⟨true,478755963849⟩,⟨true,478348891973⟩⟩,
        ⟨⟨false,46002081179⟩,⟨false,46065903385⟩⟩, ⟨⟨true,4587750929⟩,⟨true,4579027536⟩⟩,
        ⟨⟨false,467885687⟩,⟨false,469016009⟩⟩, ⟨⟨true,48918954⟩,⟨true,48776080⟩⟩,
        ⟨⟨false,5164517⟩,⟨false,5182456⟩⟩, ⟨⟨true,555922⟩,⟨true,553535⟩⟩,
        ⟨⟨false,59835⟩,⟨false,60318⟩⟩, ⟨⟨true,6704⟩,⟨true,6428⟩⟩,
        ⟨⟨false,613⟩,⟨false,861⟩⟩, ⟨⟨true,223⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5226115764783⟩,⟨false,5227556264676⟩⟩,
        ⟨⟨true,481053716808⟩,⟨true,480646761532⟩⟩,
        ⟨⟨false,46236894942⟩,⟨false,46300836073⟩⟩, ⟨⟨true,4612257013⟩,⟨true,4603507883⟩⟩,
        ⟨⟨false,470477889⟩,⟨false,471612336⟩⟩, ⟨⟨true,49197437⟩,⟨true,49053971⟩⟩,
        ⟨⟨false,5194607⟩,⟨false,5212622⟩⟩, ⟨⟨true,559211⟩,⟨true,556823⟩⟩,
        ⟨⟨false,60193⟩,⟨false,60683⟩⟩, ⟨⟨true,6742⟩,⟨true,6471⟩⟩,
        ⟨⟨false,618⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5568459452589⟩,⟨false,5569947405926⟩⟩, [
        ⟨⟨false,5545115714047⟩,⟨false,5546618809982⟩⟩,
        ⟨⟨true,492034022046⟩,⟨true,491607458096⟩⟩,
        ⟨⟨false,46522147660⟩,⟨false,46587461338⟩⟩, ⟨⟨true,4608473493⟩,⟨true,4599660664⟩⟩,
        ⟨⟨false,468713071⟩,⟨false,469848281⟩⟩, ⟨⟨true,48952730⟩,⟨true,48809573⟩⟩,
        ⟨⟨false,5165865⟩,⟨false,5183863⟩⟩, ⟨⟨true,556002⟩,⟨true,553566⟩⟩,
        ⟨⟨false,59819⟩,⟨false,60350⟩⟩, ⟨⟨true,6736⟩,⟨true,6412⟩⟩,
        ⟨⟨false,597⟩,⟨false,893⟩⟩, ⟨⟨true,255⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5568459452589⟩,⟨false,5569947405926⟩⟩,
        ⟨⟨true,494342115292⟩,⟨true,493915673593⟩⟩,
        ⟨⟨false,46757376300⟩,⟨false,46822809321⟩⟩, ⟨⟨true,4632996425⟩,⟨true,4624157815⟩⟩,
        ⟨⟨false,471305962⟩,⟨false,472445297⟩⟩, ⟨⟨true,49231241⟩,⟨true,49087494⟩⟩,
        ⟨⟨false,5195955⟩,⟨false,5214029⟩⟩, ⟨⟨true,559291⟩,⟨true,556854⟩⟩,
        ⟨⟨false,60177⟩,⟨false,60715⟩⟩, ⟨⟨true,6774⟩,⟨true,6455⟩⟩,
        ⟨⟨false,602⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5808104357253⟩,⟨false,5809616494339⟩⟩, [
        ⟨⟨false,5784689737458⟩,⟨false,5786217248628⟩⟩,
        ⟨⟨true,497772124551⟩,⟨true,497332627577⟩⟩,
        ⟨⟨false,46663334724⟩,⟨false,46729289611⟩⟩, ⟨⟨true,4612078870⟩,⟨true,4603241133⟩⟩,
        ⟨⟨false,468806077⟩,⟨false,469942204⟩⟩, ⟨⟨true,48955247⟩,⟨true,48812022⟩⟩,
        ⟨⟨false,5165908⟩,⟨false,5183954⟩⟩, ⟨⟨true,556034⟩,⟨true,553550⟩⟩,
        ⟨⟨false,59803⟩,⟨false,60382⟩⟩, ⟨⟨true,6768⟩,⟨true,6396⟩⟩,
        ⟨⟨false,581⟩,⟨false,925⟩⟩, ⟨⟨true,287⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5808104357253⟩,⟨false,5809616494339⟩⟩,
        ⟨⟨true,500082013931⟩,⟨true,499642640470⟩⟩,
        ⟨⟨false,46898610062⟩,⟨false,46964684375⟩⟩, ⟨⟨true,4636603045⟩,⟨true,4627739526⟩⟩,
        ⟨⟨false,471399001⟩,⟨false,472539253⟩⟩, ⟨⟨true,49233759⟩,⟨true,49089943⟩⟩,
        ⟨⟨false,5195998⟩,⟨false,5214120⟩⟩, ⟨⟨true,559323⟩,⟨true,556838⟩⟩,
        ⟨⟨false,60161⟩,⟨false,60747⟩⟩, ⟨⟨true,6806⟩,⟨true,6439⟩⟩,
        ⟨⟨false,586⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5974470911460⟩,⟨false,5975993573441⟩⟩, [
        ⟨⟨false,5951047997603⟩,⟨false,5952586087942⟩⟩,
        ⟨⟨true,499272797518⟩,⟨true,498824630225⟩⟩,
        ⟨⟨false,46679777681⟩,⟨false,46745913086⟩⟩, ⟨⟨true,4612282823⟩,⟨true,4603441769⟩⟩,
        ⟨⟨false,468808654⟩,⟨false,469944875⟩⟩, ⟨⟨true,48955310⟩,⟨true,48812036⟩⟩,
        ⟨⟨false,5165892⟩,⟨false,5183986⟩⟩, ⟨⟨true,556066⟩,⟨true,553534⟩⟩,
        ⟨⟨false,59787⟩,⟨false,60414⟩⟩, ⟨⟨true,6800⟩,⟨true,6380⟩⟩,
        ⟨⟨false,565⟩,⟨false,957⟩⟩, ⟨⟨true,319⟩,⟨false,67⟩⟩], [
        ⟨⟨false,5974470911460⟩,⟨false,5975993573441⟩⟩,
        ⟨⟨true,501582788054⟩,⟨true,501134744261⟩⟩,
        ⟨⟨false,46915054328⟩,⟨false,46981309165⟩⟩, ⟨⟨true,4636807017⟩,⟨true,4627940179⟩⟩,
        ⟨⟨false,471401578⟩,⟨false,472541924⟩⟩, ⟨⟨true,49233822⟩,⟨true,49089957⟩⟩,
        ⟨⟨false,5195982⟩,⟨false,5214152⟩⟩, ⟨⟨true,559355⟩,⟨true,556822⟩⟩,
        ⟨⟨false,60145⟩,⟨false,60779⟩⟩, ⟨⟨true,6838⟩,⟨true,6423⟩⟩,
        ⟨⟨false,570⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6089008412642⟩,⟨false,6090538278819⟩⟩, [
        ⟨⟨false,6065582354684⟩,⟨false,6067127676947⟩⟩,
        ⟨⟨true,498588360591⟩,⟨true,498134295019⟩⟩,
        ⟨⟨false,46685998122⟩,⟨false,46752213281⟩⟩, ⟨⟨true,4612219008⟩,⟨true,4603376738⟩⟩,
        ⟨⟨false,468809338⟩,⟨false,469945618⟩⟩, ⟨⟨true,48955323⟩,⟨true,48812001⟩⟩,
        ⟨⟨false,5165876⟩,⟨false,5184018⟩⟩, ⟨⟨true,556083⟩,⟨true,553503⟩⟩,
        ⟨⟨false,59771⟩,⟨false,60446⟩⟩, ⟨⟨true,6817⟩,⟨true,6349⟩⟩,
        ⟨⟨false,549⟩,⟨false,989⟩⟩, ⟨⟨true,336⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6089008412642⟩,⟨false,6090538278819⟩⟩,
        ⟨⟨true,500898318770⟩,⟨true,500444376986⟩⟩,
        ⟨⟨false,46921275126⟩,⟨false,46987609716⟩⟩, ⟨⟨true,4636743199⟩,⟨true,4627875144⟩⟩,
        ⟨⟨false,471402262⟩,⟨false,472542667⟩⟩, ⟨⟨true,49233835⟩,⟨true,49089922⟩⟩,
        ⟨⟨false,5195966⟩,⟨false,5214184⟩⟩, ⟨⟨true,559372⟩,⟨true,556791⟩⟩,
        ⟨⟨false,60129⟩,⟨false,60811⟩⟩, ⟨⟨true,6855⟩,⟨true,6392⟩⟩,
        ⟨⟨false,554⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6167209382965⟩,⟨false,6168747452802⟩⟩, [
        ⟨⟨false,6143765203829⟩,⟨false,6145318807586⟩⟩,
        ⟨⟨true,496943495255⟩,⟨true,496485352321⟩⟩,
        ⟨⟨false,46722076383⟩,⟨false,46788454348⟩⟩, ⟨⟨true,4611397413⟩,⟨true,4602549447⟩⟩,
        ⟨⟨false,468828660⟩,⟨false,469965149⟩⟩, ⟨⟨true,48954879⟩,⟨true,48811506⟩⟩,
        ⟨⟨false,5165866⟩,⟨false,5184056⟩⟩, ⟨⟨true,556099⟩,⟨true,553471⟩⟩,
        ⟨⟨false,59755⟩,⟨false,60478⟩⟩, ⟨⟨true,6833⟩,⟨true,6317⟩⟩,
        ⟨⟨false,533⟩,⟨false,1021⟩⟩, ⟨⟨true,352⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6167209382965⟩,⟨false,6168747452802⟩⟩,
        ⟨⟨true,499253040636⟩,⟨true,498795022535⟩⟩,
        ⟨⟨false,46957363104⟩,⟨false,47023860498⟩⟩, ⟨⟨true,4635921371⟩,⟨true,4627047617⟩⟩,
        ⟨⟨false,471421594⟩,⟨false,472562204⟩⟩, ⟨⟨true,49233391⟩,⟨true,49089426⟩⟩,
        ⟨⟨false,5195956⟩,⟨false,5214222⟩⟩, ⟨⟨true,559388⟩,⟨true,556759⟩⟩,
        ⟨⟨false,60113⟩,⟨false,60843⟩⟩, ⟨⟨true,6871⟩,⟨true,6360⟩⟩,
        ⟨⟨false,538⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6220159688158⟩,⟨false,6221705553422⟩⟩, [
        ⟨⟨false,6196680291881⟩,⟨false,6198241781617⟩⟩,
        ⟨⟨true,495029687211⟩,⟨true,494568688249⟩⟩,
        ⟨⟨false,46792297648⟩,⟨false,46858871148⟩⟩, ⟨⟨true,4608784560⟩,⟨true,4599925917⟩⟩,
        ⟨⟨false,468927166⟩,⟨false,470064240⟩⟩, ⟨⟨true,48951141⟩,⟨true,48807697⟩⟩,
        ⟨⟨false,5165987⟩,⟨false,5184226⟩⟩, ⟨⟨true,556115⟩,⟨true,553439⟩⟩,
        ⟨⟨false,59739⟩,⟨false,60510⟩⟩, ⟨⟨true,6849⟩,⟨true,6285⟩⟩,
        ⟨⟨false,517⟩,⟨false,1053⟩⟩, ⟨⟨true,368⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6220159688158⟩,⟨false,6221705553422⟩⟩,
        ⟨⟨true,497337922195⟩,⟨true,496877049728⟩⟩,
        ⟨⟨false,47027633797⟩,⟨false,47094326709⟩⟩, ⟨⟨true,4633306628⟩,⟨true,4624422197⟩⟩,
        ⟨⟨false,471520174⟩,⟨false,472661371⟩⟩, ⟨⟨true,49229649⟩,⟨true,49085612⟩⟩,
        ⟨⟨false,5196077⟩,⟨false,5214392⟩⟩, ⟨⟨true,559404⟩,⟨true,556727⟩⟩,
        ⟨⟨false,60097⟩,⟨false,60875⟩⟩, ⟨⟨true,6887⟩,⟨true,6328⟩⟩,
        ⟨⟨false,522⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6255715997885⟩,⟨false,6257268613451⟩⟩, [
        ⟨⟨false,6232189303914⟩,⟨false,6233757627583⟩⟩,
        ⟨⟨true,493205885635⟩,⟨true,492742863300⟩⟩,
        ⟨⟨false,46886647642⟩,⟨false,46953415402⟩⟩, ⟨⟨true,4603868459⟩,⟨true,4594995300⟩⟩,
        ⟨⟨false,469185100⟩,⟨false,470323209⟩⟩, ⟨⟨true,48937537⟩,⟨true,48793980⟩⟩,
        ⟨⟨false,5166688⟩,⟨false,5184979⟩⟩, ⟨⟨true,556100⟩,⟨true,553376⟩⟩,
        ⟨⟨false,59723⟩,⟨false,60542⟩⟩, ⟨⟨true,6865⟩,⟨true,6253⟩⟩,
        ⟨⟨false,501⟩,⟨false,1085⟩⟩, ⟨⟨true,384⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6255715997885⟩,⟨false,6257268613451⟩⟩,
        ⟨⟨true,495511656272⟩,⟨true,495048762352⟩⟩,
        ⟨⟨false,47122113107⟩,⟨false,47189000279⟩⟩, ⟨⟨true,4628383695⟩,⟨true,4619484742⟩⟩,
        ⟨⟨false,471778474⟩,⟨false,472920705⟩⟩, ⟨⟨true,49216025⟩,⟨true,49071878⟩⟩,
        ⟨⟨false,5196778⟩,⟨false,5215147⟩⟩, ⟨⟨true,559389⟩,⟨true,556664⟩⟩,
        ⟨⟨false,60081⟩,⟨false,60907⟩⟩, ⟨⟨true,6903⟩,⟨true,6296⟩⟩,
        ⟨⟨false,506⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6279394639257⟩,⟨false,6280952766862⟩⟩, [
        ⟨⟨false,6255815152679⟩,⟨false,6257389056795⟩⟩,
        ⟨⟨true,491631923089⟩,⟨true,491167455001⟩⟩,
        ⟨⟨false,46991957017⟩,⟨false,47058900330⟩⟩, ⟨⟨true,4596791928⟩,⟨true,4587901909⟩⟩,
        ⟨⟨false,469662652⟩,⟨false,470802265⟩⟩, ⟨⟨true,48905198⟩,⟨true,48761470⟩⟩,
        ⟨⟨false,5168867⟩,⟨false,5187218⟩⟩, ⟨⟨true,555973⟩,⟨true,553201⟩⟩,
        ⟨⟨false,59709⟩,⟨false,60576⟩⟩, ⟨⟨true,6881⟩,⟨true,6221⟩⟩,
        ⟨⟨false,485⟩,⟨false,1117⟩⟩, ⟨⟨true,400⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6279394639257⟩,⟨false,6280952766862⟩⟩,
        ⟨⟨true,493934146286⟩,⟨true,493469808424⟩⟩,
        ⟨⟨false,47227661889⟩,⟨false,47294724655⟩⟩, ⟨⟨true,4621290937⟩,⟨true,4612375115⟩⟩,
        ⟨⟨false,472257127⟩,⟨false,473400866⟩⟩, ⟨⟨true,49183608⟩,⟨true,49039292⟩⟩,
        ⟨⟨false,5198961⟩,⟨false,5217389⟩⟩, ⟨⟨true,559262⟩,⟨true,556489⟩⟩,
        ⟨⟨false,60067⟩,⟨false,60941⟩⟩, ⟨⟨true,6919⟩,⟨true,6264⟩⟩,
        ⟨⟨false,490⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6295032911329⟩,⟨false,6296595355606⟩⟩, [
        ⟨⟨false,6271400796893⟩,⟨false,6272979069128⟩⟩,
        ⟨⟨true,490354795151⟩,⟨true,489889278796⟩⟩,
        ⟨⟨false,47096907067⟩,⟨false,47164000522⟩⟩, ⟨⟨true,4588142516⟩,⟨true,4579234966⟩⟩,
        ⟨⟨false,470377535⟩,⟨false,471519033⟩⟩, ⟨⟨true,48845962⟩,⟨true,48702003⟩⟩,
        ⟨⟨false,5173769⟩,⟨false,5192186⟩⟩, ⟨⟨true,555585⟩,⟨true,552764⟩⟩,
        ⟨⟨false,59720⟩,⟨false,60635⟩⟩, ⟨⟨true,6897⟩,⟨true,6189⟩⟩,
        ⟨⟨false,469⟩,⟨false,1149⟩⟩, ⟨⟨true,416⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6295032911329⟩,⟨false,6296595355606⟩⟩,
        ⟨⟨true,492652680995⟩,⟨true,492187296543⟩⟩,
        ⟨⟨false,47332970429⟩,⟨false,47400183417⟩⟩, ⟨⟨true,4612611810⟩,⟨true,4603678434⟩⟩,
        ⟨⟨false,472974479⟩,⟨false,474120105⟩⟩, ⟨⟨true,49124168⟩,⟨true,48979619⟩⟩,
        ⟨⟨false,5203878⟩,⟨false,5222375⟩⟩, ⟨⟨true,558873⟩,⟨true,556051⟩⟩,
        ⟨⟨false,60078⟩,⟨false,61000⟩⟩, ⟨⟨true,6935⟩,⟨true,6232⟩⟩,
        ⟨⟨false,474⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6305275568432⟩,⟨false,6306841286166⟩⟩, [
        ⟨⟨false,6281594908027⟩,⟨false,6283176489810⟩⟩,
        ⟨⟨true,489362631062⟩,⟨true,488896341009⟩⟩,
        ⟨⟨false,47193668875⟩,⟨false,47260886143⟩⟩, ⟨⟨true,4578686273⟩,⟨true,4569761792⟩⟩,
        ⟨⟨false,471303570⟩,⟨false,472447202⟩⟩, ⟨⟨true,48755109⟩,⟨true,48610857⟩⟩,
        ⟨⟨false,5182681⟩,⟨false,5201176⟩⟩, ⟨⟨true,554730⟩,⟨true,551856⟩⟩,
        ⟨⟨false,59783⟩,⟨false,60746⟩⟩, ⟨⟨true,6913⟩,⟨true,6157⟩⟩,
        ⟨⟨false,453⟩,⟨false,1181⟩⟩, ⟨⟨true,432⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6305275568432⟩,⟨false,6306841286166⟩⟩,
        ⟨⟨true,491655772550⟩,⟨true,491189615621⟩⟩,
        ⟨⟨false,47430196843⟩,⟨false,47497533774⟩⟩, ⟨⟨true,4603109977⟩,⟨true,4594159633⟩⟩,
        ⟨⟨false,473905000⟩,⟨false,475052763⟩⟩, ⟨⟨true,49032876⟩,⟨true,48888027⟩⟩,
        ⟨⟨false,5212833⟩,⟨false,5231407⟩⟩, ⟨⟨true,558013⟩,⟨true,555137⟩⟩,
        ⟨⟨false,60141⟩,⟨false,61111⟩⟩, ⟨⟨true,6951⟩,⟨true,6200⟩⟩,
        ⟨⟨false,458⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6311928734852⟩,⟨false,6313496870746⟩⟩, [
        ⟨⟨false,6288205799301⟩,⟨false,6289789822915⟩⟩,
        ⟨⟨true,488617095174⟩,⟨true,488150236594⟩⟩,
        ⟨⟨false,47277875174⟩,⟨false,47345191783⟩⟩, ⟨⟨true,4569160781⟩,⟨true,4560220792⟩⟩,
        ⟨⟨false,472382763⟩,⟨false,473528659⟩⟩, ⟨⟨true,48632669⟩,⟨true,48488069⟩⟩,
        ⟨⟨false,5196577⟩,⟨false,5215156⟩⟩, ⟨⟨true,553171⟩,⟨true,550243⟩⟩,
        ⟨⟨false,59939⟩,⟨false,60950⟩⟩, ⟨⟨true,6916⟩,⟨true,6112⟩⟩,
        ⟨⟨false,437⟩,⟨false,1213⟩⟩, ⟨⟨true,448⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6311928734852⟩,⟨false,6313496870746⟩⟩,
        ⟨⟨true,490905454336⟩,⟨true,490438729566⟩⟩,
        ⟨⟨false,47514944959⟩,⟨false,47582381413⟩⟩, ⟨⟨true,4593522998⟩,⟨true,4584557103⟩⟩,
        ⟨⟨false,474991182⟩,⟨false,476141216⟩⟩, ⟨⟨true,48909641⟩,⟨true,48764442⟩⟩,
        ⟨⟨false,5226818⟩,⟨false,5245479⟩⟩, ⟨⟨true,556441⟩,⟨true,553513⟩⟩,
        ⟨⟨false,60299⟩,⟨false,61318⟩⟩, ⟨⟨true,6954⟩,⟨true,6155⟩⟩,
        ⟨⟨false,442⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5437217379972⟩,⟨false,5443771375591⟩⟩, [
        ⟨⟨false,5403616053928⟩,⟨false,5410175057089⟩⟩,
        ⟨⟨true,602019250522⟩,⟨true,600830734592⟩⟩,
        ⟨⟨false,66896580311⟩,⟨false,67080747285⟩⟩, ⟨⟨true,7484590860⟩,⟨true,7458199174⟩⟩,
        ⟨⟨false,832598515⟩,⟨false,836207887⟩⟩, ⟨⟨true,93546836⟩,⟨true,93068207⟩⟩,
        ⟨⟨false,10416512⟩,⟨false,10478641⟩⟩, ⟨⟨true,1175269⟩,⟨true,1167307⟩⟩,
        ⟨⟨false,130958⟩,⟨false,131994⟩⟩, ⟨⟨true,14857⟩,⟨true,14693⟩⟩,
        ⟨⟨false,1630⟩,⟨false,1697⟩⟩, ⟨⟨true,214⟩,⟨true,159⟩⟩], [
        ⟨⟨false,5437217379972⟩,⟨false,5443771375591⟩⟩,
        ⟨⟨true,605767820029⟩,⟨true,604576925690⟩⟩,
        ⟨⟨false,67314790934⟩,⟨false,67499555670⟩⟩, ⟨⟨true,7531443454⟩,⟨true,7504947312⟩⟩,
        ⟨⟨false,837830778⟩,⟨false,841456110⟩⟩, ⟨⟨true,94135464⟩,⟨true,93654563⟩⟩,
        ⟨⟨false,10482304⟩,⟨false,10544744⟩⟩, ⟨⟨true,1182700⟩,⟨true,1174698⟩⟩,
        ⟨⟨false,131790⟩,⟨false,132830⟩⟩, ⟨⟨true,14954⟩,⟨true,14788⟩⟩,
        ⟨⟨false,1640⟩,⟨false,1706⟩⟩, ⟨⟨true,216⟩,⟨true,160⟩⟩, ⟨⟨true,6⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8868152543873⟩,⟨false,8878332884377⟩⟩, [
        ⟨⟨false,8818428137969⟩,⟨false,8828619998099⟩⟩,
        ⟨⟨true,933532027147⟩,⟨true,931715854512⟩⟩,
        ⟨⟨false,99015835291⟩,⟨false,99288127895⟩⟩, ⟨⟨true,10619207502⟩,⟨true,10581557912⟩⟩,
        ⟨⟨false,1136851860⟩,⟨false,1141824069⟩⟩, ⟨⟨true,123395089⟩,⟨true,122757054⟩⟩,
        ⟨⟨false,13318396⟩,⟨false,13398760⟩⟩, ⟨⟨true,1461439⟩,⟨true,1451399⟩⟩,
        ⟨⟨false,158803⟩,⟨false,160100⟩⟩, ⟨⟨true,17643⟩,⟨true,17406⟩⟩,
        ⟨⟨false,1873⟩,⟨false,1994⟩⟩, ⟨⟨true,266⟩,⟨true,160⟩⟩], [
        ⟨⟨false,8868152543873⟩,⟨false,8878332884377⟩⟩,
        ⟨⟨true,938849172255⟩,⟨true,937029907342⟩⟩,
        ⟨⟨false,99586776020⟩,⟨false,99859869240⟩⟩, ⟨⟨true,10680996533⟩,⟨true,10643209481⟩⟩,
        ⟨⟨false,1143540850⟩,⟨false,1148533560⟩⟩, ⟨⟨true,124126915⟩,⟨true,123486031⟩⟩,
        ⟨⟨false,13398173⟩,⟨false,13478918⟩⟩, ⟨⟨true,1470253⟩,⟨true,1460162⟩⟩,
        ⟨⟨false,159769⟩,⟨false,161072⟩⟩, ⟨⟨true,17752⟩,⟨true,17512⟩⟩,
        ⟨⟨false,1886⟩,⟨false,2004⟩⟩, ⟨⟨true,268⟩,⟨true,161⟩⟩, ⟨⟨true,22⟩,⟨false,81⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11014206963215⟩,⟨false,11026337182682⟩⟩, [
        ⟨⟨false,10957157236608⟩,⟨false,10969304093764⟩⟩,
        ⟨⟨true,1110343473649⟩,⟨true,1108202186741⟩⟩,
        ⟨⟨false,113615760895⟩,⟨false,113928767966⟩⟩,
        ⟨⟨true,11834510346⟩,⟨true,11792315672⟩⟩, ⟨⟨false,1237501196⟩,⟨false,1242950320⟩⟩,
        ⟨⟨true,131829924⟩,⟨true,131143704⟩⟩, ⟨⟨false,14018812⟩,⟨false,14103952⟩⟩,
        ⟨⟨true,1520544⟩,⟨true,1510012⟩⟩, ⟨⟨false,163699⟩,⟨false,165084⟩⟩,
        ⟨⟨true,18086⟩,⟨true,17795⟩⟩, ⟨⟨false,1882⟩,⟨false,2055⟩⟩, ⟨⟨true,298⟩,⟨true,144⟩⟩], [
        ⟨⟨false,11014206963215⟩,⟨false,11026337182682⟩⟩,
        ⟨⟨true,1116268266316⟩,⟨true,1114123725646⟩⟩,
        ⟨⟨false,114237201835⟩,⟨false,114551072574⟩⟩,
        ⟨⟨true,11900516837⟩,⟨true,11858175229⟩⟩, ⟨⟨false,1244541629⟩,⟨false,1250012405⟩⟩,
        ⟨⟨true,132591293⟩,⟨true,131902097⟩⟩, ⟨⟨false,14101059⟩,⟨false,14186590⟩⟩,
        ⟨⟨true,1529564⟩,⟨true,1518983⟩⟩, ⟨⟨false,164685⟩,⟨false,166075⟩⟩,
        ⟨⟨true,18196⟩,⟨true,17902⟩⟩, ⟨⟨false,1895⟩,⟨false,2065⟩⟩, ⟨⟨true,300⟩,⟨true,145⟩⟩,
        ⟨⟨true,38⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12344849351123⟩,⟨false,12357991248448⟩⟩, [
        ⟨⟨false,12284703922052⟩,⟨false,12297865750730⟩⟩,
        ⟨⟨true,1200858364561⟩,⟨true,1198551414034⟩⟩,
        ⟨⟨false,119787535680⟩,⟨false,120118618903⟩⟩,
        ⟨⟨true,12259352603⟩,⟨true,12215443983⟩⟩, ⟨⟨false,1266613056⟩,⟨false,1272213570⟩⟩,
        ⟨⟨true,133852582⟩,⟨true,133153516⟩⟩, ⟨⟨false,14158012⟩,⟨false,14244239⟩⟩,
        ⟨⟨true,1530321⟩,⟨true,1519669⟩⟩, ⟨⟨false,164346⟩,⟨false,165791⟩⟩,
        ⟨⟨true,18159⟩,⟨true,17817⟩⟩, ⟨⟨false,1866⟩,⟨false,2087⟩⟩, ⟨⟨true,330⟩,⟨true,128⟩⟩], [
        ⟨⟨false,12344849351123⟩,⟨false,12357991248448⟩⟩,
        ⟨⟨true,1206995408010⟩,⟨true,1204685191192⟩⟩,
        ⟨⟨false,120423579028⟩,⟨false,120755543545⟩⟩,
        ⟨⟨true,12326369623⟩,⟨true,12282311669⟩⟩, ⟨⟨false,1273723318⟩,⟨false,1279345739⟩⟩,
        ⟨⟨true,134618827⟩,⟨true,133916760⟩⟩, ⟨⟨false,14240596⟩,⟨false,14327219⟩⟩,
        ⟨⟨true,1539366⟩,⟨true,1528663⟩⟩, ⟨⟨false,165335⟩,⟨false,166782⟩⟩,
        ⟨⟨true,18269⟩,⟨true,17924⟩⟩, ⟨⟨false,1879⟩,⟨false,2097⟩⟩, ⟨⟨true,332⟩,⟨true,129⟩⟩,
        ⟨⟨true,54⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13162700710415⟩,⟨false,13176343190256⟩⟩, [
        ⟨⟨false,13101375231474⟩,⟨false,13115039463958⟩⟩,
        ⟨⟨true,1244642858947⟩,⟨true,1242252737338⟩⟩,
        ⟨⟨false,122140273921⟩,⟨false,122478959086⟩⟩,
        ⟨⟨true,12387348046⟩,⟨true,12342853393⟩⟩, ⟨⟨false,1273551800⟩,⟨false,1279194034⟩⟩,
        ⟨⟨true,134235364⟩,⟨true,133533433⟩⟩, ⟨⟨false,14178903⟩,⟨false,14265353⟩⟩,
        ⟨⟨true,1531514⟩,⟨true,1520801⟩⟩, ⟨⟨false,164385⟩,⟨false,165880⟩⟩,
        ⟨⟨true,18191⟩,⟨true,17801⟩⟩, ⟨⟨false,1850⟩,⟨false,2119⟩⟩, ⟨⟨true,362⟩,⟨true,112⟩⟩], [
        ⟨⟨false,13162700710415⟩,⟨false,13176343190256⟩⟩,
        ⟨⟨true,1250843795793⟩,⟨true,1248450418653⟩⟩,
        ⟨⟨false,122779797520⟩,⟨false,123119368310⟩⟩,
        ⟨⟨true,12454556142⟩,⟨true,12409911642⟩⟩, ⟨⟨false,1280672548⟩,⟨false,1286336738⟩⟩,
        ⟨⟨true,135002193⟩,⟨true,134297257⟩⟩, ⟨⟨false,14261523⟩,⟨false,14348366⟩⟩,
        ⟨⟨true,1540562⟩,⟨true,1529798⟩⟩, ⟨⟨false,165375⟩,⟨false,166871⟩⟩,
        ⟨⟨true,18301⟩,⟨true,17908⟩⟩, ⟨⟨false,1863⟩,⟨false,2129⟩⟩, ⟨⟨true,364⟩,⟨true,113⟩⟩,
        ⟨⟨true,70⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13660987997771⟩,⟨false,13674861643079⟩⟩, [
        ⟨⟨false,13599280442196⟩,⟨false,13613176702054⟩⟩,
        ⟨⟨true,1264043950069⟩,⟨true,1261612417622⟩⟩,
        ⟨⟨false,122901783398⟩,⟨false,123243422429⟩⟩,
        ⟨⟨true,12417804231⟩,⟨true,12373137354⟩⟩, ⟨⟨false,1274768549⟩,⟨false,1280420008⟩⟩,
        ⟨⟨true,134285204⟩,⟨true,133582770⟩⟩, ⟨⟨false,14180899⟩,⟨false,14267417⟩⟩,
        ⟨⟨true,1531623⟩,⟨true,1520860⟩⟩, ⟨⟨false,164369⟩,⟨false,165912⟩⟩,
        ⟨⟨true,18223⟩,⟨true,17785⟩⟩, ⟨⟨false,1834⟩,⟨false,2151⟩⟩, ⟨⟨true,394⟩,⟨true,96⟩⟩], [
        ⟨⟨false,13660987997771⟩,⟨false,13674861643079⟩⟩,
        ⟨⟨true,1270260074901⟩,⟨true,1267825293335⟩⟩,
        ⟨⟨false,123541917475⟩,⟨false,123884443038⟩⟩,
        ⟨⟨true,12485037182⟩,⟨true,12440220360⟩⟩, ⟨⟨false,1281890310⟩,⟨false,1287563734⟩⟩,
        ⟨⟨true,135052076⟩,⟨true,134346636⟩⟩, ⟨⟨false,14263522⟩,⟨false,14350432⟩⟩,
        ⟨⟨true,1540671⟩,⟨true,1529857⟩⟩, ⟨⟨false,165359⟩,⟨false,166903⟩⟩,
        ⟨⟨true,18333⟩,⟨true,17892⟩⟩, ⟨⟨false,1847⟩,⟨false,2161⟩⟩, ⟨⟨true,396⟩,⟨true,97⟩⟩,
        ⟨⟨true,86⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13961926416788⟩,⟨false,13975895111177⟩⟩, [
        ⟨⟨false,13900127884310⟩,⟨false,13914119517793⟩⟩,
        ⟨⟨true,1271336090192⟩,⟨true,1268883857964⟩⟩,
        ⟨⟨false,123082884526⟩,⟨false,123425519080⟩⟩,
        ⟨⟨true,12422474328⟩,⟨true,12377769118⟩⟩, ⟨⟨false,1274889738⟩,⟨false,1280542583⟩⟩,
        ⟨⟨true,134288502⟩,⟨true,133585986⟩⟩, ⟨⟨false,14180963⟩,⟨false,14267530⟩⟩,
        ⟨⟨true,1531655⟩,⟨true,1520844⟩⟩, ⟨⟨false,164353⟩,⟨false,165944⟩⟩,
        ⟨⟨true,18255⟩,⟨true,17769⟩⟩, ⟨⟨false,1818⟩,⟨false,2183⟩⟩, ⟨⟨true,426⟩,⟨true,80⟩⟩], [
        ⟨⟨false,13961926416788⟩,⟨false,13975895111177⟩⟩,
        ⟨⟨true,1277554540117⟩,⟨true,1275099060304⟩⟩,
        ⟨⟨false,123723079485⟩,⟨false,124066600709⟩⟩,
        ⟨⟨true,12489708912⟩,⟨true,12444853748⟩⟩, ⟨⟨false,1282011541⟩,⟨false,1287686354⟩⟩,
        ⟨⟨true,135055375⟩,⟨true,134349854⟩⟩, ⟨⟨false,14263586⟩,⟨false,14350545⟩⟩,
        ⟨⟨true,1540703⟩,⟨true,1529841⟩⟩, ⟨⟨false,165343⟩,⟨false,166935⟩⟩,
        ⟨⟨true,18365⟩,⟨true,17876⟩⟩, ⟨⟨false,1831⟩,⟨false,2193⟩⟩, ⟨⟨true,428⟩,⟨true,81⟩⟩,
        ⟨⟨true,102⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14142090353092⟩,⟨false,14156089285607⟩⟩, [
        ⟨⟨false,14080282194451⟩,⟨false,14094304132711⟩⟩,
        ⟨⟨true,1273035574944⟩,⟨true,1270572754190⟩⟩,
        ⟨⟨false,123101956471⟩,⟨false,123444816980⟩⟩,
        ⟨⟨true,12422715515⟩,⟨true,12378006091⟩⟩, ⟨⟨false,1274892832⟩,⟨false,1280545787⟩⟩,
        ⟨⟨true,134288572⟩,⟨true,133586007⟩⟩, ⟨⟨false,14180947⟩,⟨false,14267562⟩⟩,
        ⟨⟨true,1531687⟩,⟨true,1520828⟩⟩, ⟨⟨false,164337⟩,⟨false,165976⟩⟩,
        ⟨⟨true,18287⟩,⟨true,17753⟩⟩, ⟨⟨false,1802⟩,⟨false,2215⟩⟩, ⟨⟨true,458⟩,⟨true,64⟩⟩], [
        ⟨⟨false,14142090353092⟩,⟨false,14156089285607⟩⟩,
        ⟨⟨true,1279254144416⟩,⟨true,1276788076069⟩⟩,
        ⟨⟨false,123742152996⟩,⟨false,124085900191⟩⟩,
        ⟨⟨true,12489950120⟩,⟨true,12445090744⟩⟩, ⟨⟨false,1282014635⟩,⟨false,1287689558⟩⟩,
        ⟨⟨true,135055445⟩,⟨true,134349875⟩⟩, ⟨⟨false,14263570⟩,⟨false,14350577⟩⟩,
        ⟨⟨true,1540735⟩,⟨true,1529825⟩⟩, ⟨⟨false,165327⟩,⟨false,166967⟩⟩,
        ⟨⟨true,18397⟩,⟨true,17860⟩⟩, ⟨⟨false,1815⟩,⟨false,2225⟩⟩, ⟨⟨true,460⟩,⟨true,65⟩⟩,
        ⟨⟨true,118⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14249000861340⟩,⟨false,14263016738188⟩⟩, [
        ⟨⟨false,14187190110467⟩,⟨false,14201229019810⟩⟩,
        ⟨⟨true,1272453131425⟩,⟨true,1269984230093⟩⟩,
        ⟨⟨false,123107076839⟩,⟨false,123450011823⟩⟩,
        ⟨⟨true,12422664897⟩,⟨true,12377954391⟩⟩, ⟨⟨false,1274893351⟩,⟨false,1280546366⟩⟩,
        ⟨⟨true,134288587⟩,⟨true,133585972⟩⟩, ⟨⟨false,14180931⟩,⟨false,14267594⟩⟩,
        ⟨⟨true,1531704⟩,⟨true,1520797⟩⟩, ⟨⟨false,164321⟩,⟨false,166008⟩⟩,
        ⟨⟨true,18304⟩,⟨true,17722⟩⟩, ⟨⟨false,1786⟩,⟨false,2247⟩⟩, ⟨⟨true,475⟩,⟨true,33⟩⟩], [
        ⟨⟨false,14249000861340⟩,⟨false,14263016738188⟩⟩,
        ⟨⟨true,1278671675196⟩,⟨true,1276199526514⟩⟩,
        ⟨⟨false,123747273637⟩,⟨false,124091095308⟩⟩,
        ⟨⟨true,12489899498⟩,⟨true,12445039041⟩⟩, ⟨⟨false,1282015154⟩,⟨false,1287690137⟩⟩,
        ⟨⟨true,135055460⟩,⟨true,134349840⟩⟩, ⟨⟨false,14263554⟩,⟨false,14350609⟩⟩,
        ⟨⟨true,1540752⟩,⟨true,1529794⟩⟩, ⟨⟨false,165311⟩,⟨false,166999⟩⟩,
        ⟨⟨true,18414⟩,⟨true,17829⟩⟩, ⟨⟨false,1799⟩,⟨false,2257⟩⟩, ⟨⟨true,477⟩,⟨true,34⟩⟩,
        ⟨⟨true,134⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14311883234253⟩,⟨false,14325919036002⟩⟩, [
        ⟨⟨false,14250058735277⟩,⟨false,14264117639259⟩⟩,
        ⟨⟨true,1271170073920⟩,⟨true,1268697151674⟩⟩,
        ⟨⟨false,123134423230⟩,⟨false,123477511402⟩⟩,
        ⟨⟨true,12422058629⟩,⟨true,12377343078⟩⟩, ⟨⟨false,1274907250⟩,⟨false,1280560451⟩⟩,
        ⟨⟨true,134288281⟩,⟨true,133585617⟩⟩, ⟨⟨false,14180918⟩,⟨false,14267629⟩⟩,
        ⟨⟨true,1531720⟩,⟨true,1520765⟩⟩, ⟨⟨false,164305⟩,⟨false,166040⟩⟩,
        ⟨⟨true,18320⟩,⟨true,17690⟩⟩, ⟨⟨false,1770⟩,⟨false,2279⟩⟩, ⟨⟨true,491⟩,⟨true,1⟩⟩], [
        ⟨⟨false,14311883234253⟩,⟨false,14325919036002⟩⟩,
        ⟨⟨true,1277388312851⟩,⟨true,1274912144062⟩⟩,
        ⟨⟨false,123774627026⟩,⟨false,124118601882⟩⟩,
        ⟨⟨true,12489293065⟩,⟨true,12444427564⟩⟩, ⟨⟨false,1282029056⟩,⟨false,1287704226⟩⟩,
        ⟨⟨true,135055154⟩,⟨true,134349485⟩⟩, ⟨⟨false,14263541⟩,⟨false,14350644⟩⟩,
        ⟨⟨true,1540768⟩,⟨true,1529762⟩⟩, ⟨⟨false,165295⟩,⟨false,167031⟩⟩,
        ⟨⟨true,18430⟩,⟨true,17797⟩⟩, ⟨⟨false,1783⟩,⟨false,2289⟩⟩, ⟨⟨true,493⟩,⟨true,2⟩⟩,
        ⟨⟨true,150⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14348546308098⟩,⟨false,14362599699951⟩⟩, [
        ⟨⟨false,14286698357687⟩,⟨false,14300774922567⟩⟩,
        ⟨⟨true,1269871186470⟩,⟨true,1267395488109⟩⟩,
        ⟨⟨false,123181150067⟩,⟨false,123524417101⟩⟩,
        ⟨⟨true,12420353204⟩,⟨true,12375628405⟩⟩, ⟨⟨false,1274970341⟩,⟨false,1280624028⟩⟩,
        ⟨⟨true,134285938⟩,⟨true,133583206⟩⟩, ⟨⟨false,14180985⟩,⟨false,14267744⟩⟩,
        ⟨⟨true,1531736⟩,⟨true,1520733⟩⟩, ⟨⟨false,164289⟩,⟨false,166072⟩⟩,
        ⟨⟨true,18336⟩,⟨true,17658⟩⟩, ⟨⟨false,1754⟩,⟨false,2311⟩⟩, ⟨⟨true,507⟩,⟨false,31⟩⟩], [
        ⟨⟨false,14348546308098⟩,⟨false,14362599699951⟩⟩,
        ⟨⟨true,1276088569539⟩,⟨true,1273609625719⟩⟩,
        ⟨⟨false,123821385543⟩,⟨false,124165539261⟩⟩,
        ⟨⟨true,12487586451⟩,⟨true,12442711702⟩⟩, ⟨⟨false,1282092194⟩,⟨false,1287767849⟩⟩,
        ⟨⟨true,135052808⟩,⟨true,134347070⟩⟩, ⟨⟨false,14263608⟩,⟨false,14350759⟩⟩,
        ⟨⟨true,1540784⟩,⟨true,1529730⟩⟩, ⟨⟨false,165279⟩,⟨false,167063⟩⟩,
        ⟨⟨true,18446⟩,⟨true,17765⟩⟩, ⟨⟨false,1767⟩,⟨false,2321⟩⟩, ⟨⟨true,509⟩,⟨false,30⟩⟩,
        ⟨⟨true,166⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14369735785618⟩,⟨false,14383802892257⟩⟩, [
        ⟨⟨false,14307860487411⟩,⟨false,14321950821921⟩⟩,
        ⟨⟨true,1268800957383⟩,⟨true,1266323299490⟩⟩,
        ⟨⟨false,123235669142⟩,⟨false,123579107061⟩⟩,
        ⟨⟨true,12417555538⟩,⟨true,12372818474⟩⟩, ⟨⟨false,1275114922⟩,⟨false,1280769460⟩⟩,
        ⟨⟨true,134278435⟩,⟨true,133575602⟩⟩, ⟨⟨false,14181355⟩,⟨false,14268165⟩⟩,
        ⟨⟨true,1531740⟩,⟨true,1520689⟩⟩, ⟨⟨false,164273⟩,⟨false,166104⟩⟩,
        ⟨⟨true,18352⟩,⟨true,17626⟩⟩, ⟨⟨false,1738⟩,⟨false,2343⟩⟩, ⟨⟨true,523⟩,⟨false,63⟩⟩], [
        ⟨⟨false,14369735785618⟩,⟨false,14383802892257⟩⟩,
        ⟨⟨true,1275016937140⟩,⟨true,1272536034725⟩⟩,
        ⟨⟨false,123875977148⟩,⟨false,124220301790⟩⟩,
        ⟨⟨true,12484785007⟩,⟨true,12439897992⟩⟩, ⟨⟨false,1282236974⟩,⟨false,1287913477⟩⟩,
        ⟨⟨true,135045294⟩,⟨true,134339459⟩⟩, ⟨⟨false,14263978⟩,⟨false,14351181⟩⟩,
        ⟨⟨true,1540788⟩,⟨true,1529685⟩⟩, ⟨⟨false,165263⟩,⟨false,167095⟩⟩,
        ⟨⟨true,18462⟩,⟨true,17733⟩⟩, ⟨⟨false,1751⟩,⟨false,2353⟩⟩, ⟨⟨true,525⟩,⟨false,62⟩⟩,
        ⟨⟨true,182⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14381875348367⟩,⟨false,14395952400540⟩⟩, [
        ⟨⟨false,14319973649803⟩,⟨false,14334073965686⟩⟩,
        ⟨⟨true,1268004221437⟩,⟨true,1265525151006⟩⟩,
        ⟨⟨false,123288301458⟩,⟨false,123631887845⟩⟩,
        ⟨⟨true,12414063391⟩,⟨true,12369312811⟩⟩, ⟨⟨false,1275347625⟩,⟨false,1281003331⟩⟩,
        ⟨⟨true,134262884⟩,⟨true,133559909⟩⟩, ⟨⟨false,14182377⟩,⟨false,14269245⟩⟩,
        ⟨⟨true,1531693⟩,⟨true,1520594⟩⟩, ⟨⟨false,164257⟩,⟨false,166136⟩⟩,
        ⟨⟨true,18368⟩,⟨true,17594⟩⟩, ⟨⟨false,1722⟩,⟨false,2375⟩⟩, ⟨⟨true,539⟩,⟨false,95⟩⟩], [
        ⟨⟨false,14381875348367⟩,⟨false,14395952400540⟩⟩,
        ⟨⟨true,1274218449489⟩,⟨true,1271736135139⟩⟩,
        ⟨⟨false,123928726197⟩,⟨false,124273199393⟩⟩,
        ⟨⟨true,12481285049⟩,⟨true,12436384498⟩⟩, ⟨⟨false,1282470205⟩,⟨false,1288147875⟩⟩,
        ⟨⟨true,135029706⟩,⟨true,134323731⟩⟩, ⟨⟨false,14265003⟩,⟨false,14352263⟩⟩,
        ⟨⟨true,1540741⟩,⟨true,1529590⟩⟩, ⟨⟨false,165247⟩,⟨false,167127⟩⟩,
        ⟨⟨true,18478⟩,⟨true,17701⟩⟩, ⟨⟨false,1735⟩,⟨false,2385⟩⟩, ⟨⟨true,541⟩,⟨false,94⟩⟩,
        ⟨⟨true,198⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14388769443319⟩,⟨false,14402853360928⟩⟩, [
        ⟨⟨false,14326845029260⟩,⟨false,14340952230490⟩⟩,
        ⟨⟨true,1267447264647⟩,⟨true,1264967180947⟩⟩,
        ⟨⟨false,123333576086⟩,⟨false,123677284048⟩⟩,
        ⟨⟨true,12410372369⟩,⟨true,12365608501⟩⟩, ⟨⟨false,1275649406⟩,⟨false,1281306493⟩⟩,
        ⟨⟨true,134238159⟩,⟨true,133535007⟩⟩, ⟨⟨false,14184388⟩,⟨false,14271316⟩⟩,
        ⟨⟨true,1531548⟩,⟨true,1520401⟩⟩, ⟨⟨false,164246⟩,⟨false,166173⟩⟩,
        ⟨⟨true,18384⟩,⟨true,17562⟩⟩, ⟨⟨false,1706⟩,⟨false,2407⟩⟩, ⟨⟨true,555⟩,⟨false,127⟩⟩], [
        ⟨⟨false,14388769443319⟩,⟨false,14402853360928⟩⟩,
        ⟨⟨true,1273659640750⟩,⟨true,1271176313160⟩⟩,
        ⟨⟨false,123974152246⟩,⟨false,124318747156⟩⟩,
        ⟨⟨true,12477581614⟩,⟨true,12432667746⟩⟩, ⟨⟨false,1282773009⟩,⟨false,1288452061⟩⟩,
        ⟨⟨true,135004895⟩,⟨true,134298742⟩⟩, ⟨⟨false,14267020⟩,⟨false,14354343⟩⟩,
        ⟨⟨true,1540596⟩,⟨true,1529397⟩⟩, ⟨⟨false,165236⟩,⟨false,167164⟩⟩,
        ⟨⟨true,18494⟩,⟨true,17669⟩⟩, ⟨⟨false,1719⟩,⟨false,2417⟩⟩, ⟨⟨true,557⟩,⟨false,126⟩⟩,
        ⟨⟨true,214⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14392650436640⟩,⟨false,14406738922099⟩⟩, [
        ⟨⟨false,14330707960678⟩,⟨false,14344819738609⟩⟩,
        ⟨⟨true,1267074827733⟩,⟨true,1264594030973⟩⟩,
        ⟨⟨false,123369558368⟩,⟨false,123713362133⟩⟩,
        ⟨⟨true,12406888860⟩,⟨true,12362112875⟩⟩, ⟨⟨false,1275987346⟩,⟨false,1281645905⟩⟩,
        ⟨⟨true,134205325⟩,⟨true,133501962⟩⟩, ⟨⟨false,14187564⟩,⟨false,14274559⟩⟩,
        ⟨⟨true,1531259⟩,⟨true,1520064⟩⟩, ⟨⟨false,164253⟩,⟨false,166228⟩⟩,
        ⟨⟨true,18400⟩,⟨true,17530⟩⟩, ⟨⟨false,1690⟩,⟨false,2439⟩⟩, ⟨⟨true,571⟩,⟨false,159⟩⟩], [
        ⟨⟨false,14392650436640⟩,⟨false,14406738922099⟩⟩,
        ⟨⟨true,1273285455172⟩,⟨true,1270801414046⟩⟩,
        ⟨⟨false,124010304180⟩,⟨false,124354995070⟩⟩,
        ⟨⟨true,12474081614⟩,⟨true,12429155596⟩⟩, ⟨⟨false,1283112554⟩,⟨false,1288793083⟩⟩,
        ⟨⟨true,134971905⟩,⟨true,134265541⟩⟩, ⟨⟨false,14270213⟩,⟨false,14357601⟩⟩,
        ⟨⟨true,1540307⟩,⟨true,1529057⟩⟩, ⟨⟨false,165243⟩,⟨false,167219⟩⟩,
        ⟨⟨true,18510⟩,⟨true,17637⟩⟩, ⟨⟨false,1703⟩,⟨false,2449⟩⟩, ⟨⟨true,573⟩,⟨false,158⟩⟩,
        ⟨⟨true,230⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14394816144870⟩,⟨false,14408907581495⟩⟩, [
        ⟨⟨false,14332860123908⟩,⟨false,14346974855109⟩⟩,
        ⟨⟨true,1266834110494⟩,⟨true,1264352822789⟩⟩,
        ⟨⟨false,123396524256⟩,⟨false,123740401371⟩⟩,
        ⟨⟨true,12403863384⟩,⟨true,12359076980⟩⟩, ⟨⟨false,1276327309⟩,⟨false,1281987319⟩⟩,
        ⟨⟨true,134167084⟩,⟨true,133463487⟩⟩, ⟨⟨false,14191855⟩,⟨false,14278920⟩⟩,
        ⟨⟨true,1530796⟩,⟨true,1519550⟩⟩, ⟨⟨false,164284⟩,⟨false,166307⟩⟩,
        ⟨⟨true,18416⟩,⟨true,17498⟩⟩, ⟨⟨false,1674⟩,⟨false,2471⟩⟩, ⟨⟨true,587⟩,⟨false,191⟩⟩], [
        ⟨⟨false,14394816144870⟩,⟨false,14408907581495⟩⟩,
        ⟨⟨true,1273043218194⟩,⟨true,1270558685309⟩⟩,
        ⟨⟨false,124037440847⟩,⟨false,124382205304⟩⟩,
        ⟨⟨true,12471036916⟩,⟨true,12426100439⟩⟩, ⟨⟨false,1283454684⟩,⟨false,1289136672⟩⟩,
        ⟨⟨true,134933419⟩,⟨true,134226822⟩⟩, ⟨⟨false,14274529⟩,⟨false,14361990⟩⟩,
        ⟨⟨true,1539842⟩,⟨true,1528539⟩⟩, ⟨⟨false,165274⟩,⟨false,167298⟩⟩,
        ⟨⟨true,18526⟩,⟨true,17605⟩⟩, ⟨⟨false,1687⟩,⟨false,2481⟩⟩, ⟨⟨true,589⟩,⟨false,190⟩⟩,
        ⟨⟨true,246⟩,⟨false,529⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,196341362103⟩,⟨true,186524293998⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,196341362103⟩,⟨true,186524293998⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z46B0
