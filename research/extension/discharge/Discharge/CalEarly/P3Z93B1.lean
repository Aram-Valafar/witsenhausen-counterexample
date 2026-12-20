import Discharge.CalEarly.P3Z93D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z93B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z93D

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

private def midA : Iv := ⟨⟨false,22715467530813⟩,⟨false,22717506818226⟩⟩
private def halfA : Iv := ⟨⟨false,4016043480500⟩,⟨false,4016106848806⟩⟩
private def midB : Iv := ⟨⟨false,30751783119864⟩,⟨false,30752834447724⟩⟩
private def halfB : Iv := ⟨⟨false,4019220780692⟩,⟨false,4020272108552⟩⟩
private def midDiff : Iv := ⟨⟨true,8036315589054⟩,⟨true,8035327629496⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141496103166⟩,⟨true,4141438449889⟩⟩,
    ⟨⟨false,132061879281⟩,⟨false,132062807772⟩⟩, ⟨⟨false,1181110356⟩,⟨false,1181201270⟩⟩,
    ⟨⟨true,13612022⟩,⟨true,13611889⟩⟩, ⟨⟨true,1049135⟩,⟨true,1049043⟩⟩,
    ⟨⟨false,10883⟩,⟨false,10887⟩⟩, ⟨⟨false,1365⟩,⟨false,1369⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141440895158⟩,⟨false,4141493693739⟩⟩,
    ⟨⟨false,127537927673⟩,⟨false,127573954200⟩⟩, ⟨⟨false,1376849554⟩,⟨false,1377522368⟩⟩,
    ⟨⟨true,10996121⟩,⟨true,10983264⟩⟩, ⟨⟨true,1163349⟩,⟨true,1162058⟩⟩,
    ⟨⟨false,3879⟩,⟨false,3904⟩⟩, ⟨⟨false,1672⟩,⟨false,1680⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1848596299490⟩,⟨false,1849205788815⟩⟩, [
        ⟨⟨false,1836979753810⟩,⟨false,1837595676111⟩⟩,
        ⟨⟨true,206194074759⟩,⟨true,206021493466⟩⟩,
        ⟨⟨false,23137542781⟩,⟨false,23168783126⟩⟩, ⟨⟨true,2606910883⟩,⟨true,2602037401⟩⟩,
        ⟨⟨false,293018846⟩,⟨false,293723882⟩⟩, ⟨⟨true,33138732⟩,⟨true,33041247⟩⟩,
        ⟨⟨false,3730672⟩,⟨false,3743777⟩⟩, ⟨⟨true,423513⟩,⟨true,421761⟩⟩,
        ⟨⟨false,47731⟩,⟨false,47984⟩⟩, ⟨⟨true,5462⟩,⟨true,5389⟩⟩,
        ⟨⟨false,587⟩,⟨false,643⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1848596299490⟩,⟨false,1849205788815⟩⟩,
        ⟨⟨true,207500436393⟩,⟨true,207327895139⟩⟩,
        ⟨⟨false,23284659558⟩,⟨false,23315973839⟩⟩, ⟨⟨true,2623517483⟩,⟨true,2618626652⟩⟩,
        ⟨⟨false,294891958⟩,⟨false,295599983⟩⟩, ⟨⟨true,33350963⟩,⟨true,33253013⟩⟩,
        ⟨⟨false,3754647⟩,⟨false,3767813⟩⟩, ⟨⟨true,426238⟩,⟨true,424479⟩⟩,
        ⟨⟨false,48037⟩,⟨false,48295⟩⟩, ⟨⟨true,5500⟩,⟨true,5425⟩⟩,
        ⟨⟨false,594⟩,⟨false,648⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3192679110416⟩,⟨false,3193680593134⟩⟩, [
        ⟨⟨false,3174653508593⟩,⟨false,3175666018120⟩⟩,
        ⟨⟨true,336904328841⟩,⟨true,336617720357⟩⟩,
        ⟨⟨false,35910913859⟩,⟨false,35960841518⟩⟩, ⟨⟨true,3861100060⟩,⟨true,3853640496⟩⟩,
        ⟨⟨false,415877012⟩,⟨false,416911691⟩⟩, ⟨⟨true,45259877⟩,⟨true,45122332⟩⟩,
        ⟨⟨false,4920697⟩,⟨false,4938539⟩⟩, ⟨⟨true,541495⟩,⟨true,539167⟩⟩,
        ⟨⟨false,59317⟩,⟨false,59670⟩⟩, ⟨⟨true,6644⟩,⟨true,6513⟩⟩,
        ⟨⟨false,676⟩,⟨false,782⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3192679110416⟩,⟨false,3193680593134⟩⟩,
        ⟨⟨true,338838618001⟩,⟨true,338552120283⟩⟩,
        ⟨⟨false,36119675822⟩,⟨false,36169708525⟩⟩, ⟨⟨true,3883775386⟩,⟨true,3876291593⟩⟩,
        ⟨⟨false,418347244⟩,⟨false,419385977⟩⟩, ⟨⟨true,45531168⟩,⟨true,45393020⟩⟩,
        ⟨⟨false,4950494⟩,⟨false,4968420⟩⟩, ⟨⟨true,544799⟩,⟨true,542461⟩⟩,
        ⟨⟨false,59679⟩,⟨false,60039⟩⟩, ⟨⟨true,6684⟩,⟨true,6557⟩⟩,
        ⟨⟨false,683⟩,⟨false,788⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4161829390604⟩,⟨false,4163076679752⟩⟩, [
        ⟨⟨false,4140455555139⟩,⟨false,4141716963067⟩⟩,
        ⟨⟨true,417175979483⟩,⟨true,416814358997⟩⟩,
        ⟨⟨false,42587160065⟩,⟨false,42647975944⟩⟩, ⟨⟨true,4419594196⟩,⟨true,4410828275⟩⟩,
        ⟨⟨false,462494159⟩,⟨false,463672284⟩⟩, ⟨⟨true,49184562⟩,⟨true,49032024⟩⟩,
        ⟨⟨false,5249360⟩,⟨false,5268745⟩⟩, ⟨⟨true,569356⟩,⟨true,566846⟩⟩,
        ⟨⟨false,61632⟩,⟨false,62047⟩⟩, ⟨⟨true,6870⟩,⟨true,6687⟩⟩,
        ⟨⟨false,668⟩,⟨false,823⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4161829390604⟩,⟨false,4163076679752⟩⟩,
        ⟨⟨true,419389650180⟩,⟨true,419028198492⟩⟩,
        ⟨⟨false,42819301521⟩,⟨false,42880234737⟩⟩, ⟨⟨true,4444232842⟩,⟨true,4435440189⟩⟩,
        ⟨⟨false,465129234⟩,⟨false,466311748⟩⟩, ⟨⟨true,49469783⟩,⟨true,49316601⟩⟩,
        ⟨⟨false,5280333⟩,⟨false,5299802⟩⟩, ⟨⟨true,572759⟩,⟨true,570238⟩⟩,
        ⟨⟨false,62004⟩,⟨false,62425⟩⟩, ⟨⟨true,6910⟩,⟨true,6731⟩⟩,
        ⟨⟨false,676⟩,⟨false,829⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4854835996537⟩,⟨false,4856232743008⟩⟩, [
        ⟨⟨false,4831835491295⟩,⟨false,4833248312020⟩⟩,
        ⟨⟨true,464497275233⟩,⟨true,464086389880⟩⟩,
        ⟨⟨false,45831603664⟩,⟨false,45898554241⟩⟩, ⟨⟨true,4643720622⟩,⟨true,4634336612⟩⟩,
        ⟨⟨false,477947668⟩,⟨false,479182473⟩⟩, ⟨⟨true,50261758⟩,⟨true,50104265⟩⟩,
        ⟨⟨false,5323999⟩,⟨false,5343833⟩⟩, ⟨⟨true,574627⟩,⟨true,572039⟩⟩,
        ⟨⟨false,61975⟩,⟨false,62440⟩⟩, ⟨⟨true,6919⟩,⟨true,6688⟩⟩,
        ⟨⟨false,652⟩,⟨false,855⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4854835996537⟩,⟨false,4856232743008⟩⟩,
        ⟨⟨true,466822970908⟩,⟨true,466412290513⟩⟩,
        ⟨⟨false,46071493146⟩,⟨false,46138565567⟩⟩, ⟨⟨true,4668897685⟩,⟨true,4659486134⟩⟩,
        ⟨⟨false,480620174⟩,⟨false,481859460⟩⟩, ⟨⟨true,50549602⟩,⟨true,50391458⟩⟩,
        ⟨⟨false,5355153⟩,⟨false,5375071⟩⟩, ⟨⟨true,578043⟩,⟨true,575446⟩⟩,
        ⟨⟨false,62348⟩,⟨false,62819⟩⟩, ⟨⟨true,6959⟩,⟨true,6732⟩⟩,
        ⟨⟨false,660⟩,⟨false,861⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5346269513119⟩,⟨false,5347753610107⟩⟩, [
        ⟨⟨false,5322556687601⟩,⟨false,5324058004488⟩⟩,
        ⟨⟨true,490852493400⟩,⟨true,490409235938⟩⟩,
        ⟨⟨false,47252395397⟩,⟨false,47322639729⟩⟩, ⟨⟨true,4721139273⟩,⟨true,4711489370⟩⟩,
        ⟨⟨false,482161751⟩,⟨false,483416029⟩⟩, ⟨⟨true,50494587⟩,⟨true,50335712⟩⟩,
        ⟨⟨false,5336764⟩,⟨false,5356723⟩⟩, ⟨⟨true,575364⟩,⟨true,572724⟩⟩,
        ⟨⟨false,61990⟩,⟨false,62504⟩⟩, ⟨⟨true,6951⟩,⟨true,6672⟩⟩,
        ⟨⟨false,636⟩,⟨false,887⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5346269513119⟩,⟨false,5347753610107⟩⟩,
        ⟨⟨true,493216851862⟩,⟨true,492773817465⟩⟩,
        ⟨⟨false,47494397639⟩,⟨false,47564765312⟩⟩, ⟨⟨true,4746432607⟩,⟨true,4736754938⟩⟩,
        ⟨⟨false,484840661⟩,⟨false,486099442⟩⟩, ⟨⟨true,50782789⟩,⟨true,50623262⟩⟩,
        ⟨⟨false,5367938⟩,⟨false,5387980⟩⟩, ⟨⟨true,578782⟩,⟨true,576131⟩⟩,
        ⟨⟨false,62363⟩,⟨false,62883⟩⟩, ⟨⟨true,6991⟩,⟨true,6716⟩⟩,
        ⟨⟨false,644⟩,⟨false,893⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5691869183688⟩,⟨false,5693401621379⟩⟩, [
        ⟨⟨false,5667891941963⟩,⟨false,5669442201854⟩⟩,
        ⟨⟨true,504286587258⟩,⟨true,503821985352⟩⟩,
        ⟨⟨false,47779595558⟩,⟨false,47851477451⟩⟩, ⟨⟨true,4742196088⟩,⟨true,4732447936⟩⟩,
        ⟨⟨false,483003863⟩,⟨false,484263506⟩⟩, ⟨⟨true,50529051⟩,⟨true,50369872⟩⟩,
        ⟨⟨false,5338140⟩,⟨false,5358158⟩⟩, ⟨⟨true,575448⟩,⟨true,572759⟩⟩,
        ⟨⟨false,61974⟩,⟨false,62536⟩⟩, ⟨⟨true,6983⟩,⟨true,6656⟩⟩,
        ⟨⟨false,620⟩,⟨false,919⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5691869183688⟩,⟨false,5693401621379⟩⟩,
        ⟨⟨true,506661450367⟩,⟨true,506197078458⟩⟩,
        ⟨⟨false,48022020160⟩,⟨false,48094025819⟩⟩, ⟨⟨true,4767506606⟩,⟨true,4757730644⟩⟩,
        ⟨⟨false,485683475⟩,⟨false,486947625⟩⟩, ⟨⟨true,50817280⟩,⟨true,50657450⟩⟩,
        ⟨⟨false,5369316⟩,⟨false,5389416⟩⟩, ⟨⟨true,578866⟩,⟨true,576166⟩⟩,
        ⟨⟨false,62347⟩,⟨false,62915⟩⟩, ⟨⟨true,7023⟩,⟨true,6700⟩⟩,
        ⟨⟨false,628⟩,⟨false,925⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5932894696187⟩,⟨false,5934451730612⟩⟩, [
        ⟨⟨false,5908845715888⟩,⟨false,5910420833066⟩⟩,
        ⟨⟨true,510076373350⟩,⟨true,509597608157⟩⟩,
        ⟨⟨false,47922437330⟩,⟨false,47995021350⟩⟩, ⟨⟨true,4745855742⟩,⟨true,4736080340⟩⟩,
        ⟨⟨false,483098465⟩,⟨false,484359110⟩⟩, ⟨⟨true,50531619⟩,⟨true,50372368⟩⟩,
        ⟨⟨false,5338183⟩,⟨false,5358250⟩⟩, ⟨⟨true,575480⟩,⟨true,572743⟩⟩,
        ⟨⟨false,61958⟩,⟨false,62568⟩⟩, ⟨⟨true,7015⟩,⟨true,6640⟩⟩,
        ⟨⟨false,604⟩,⟨false,951⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5932894696187⟩,⟨false,5934451730612⟩⟩,
        ⟨⟨true,512453058976⟩,⟨true,511974525391⟩⟩,
        ⟨⟨false,48164909445⟩,⟨false,48237617325⟩⟩, ⟨⟨true,4771167530⟩,⟨true,4761364312⟩⟩,
        ⟨⟨false,485778114⟩,⟨false,487043264⟩⟩, ⟨⟨true,50819849⟩,⟨true,50659946⟩⟩,
        ⟨⟨false,5369359⟩,⟨false,5389508⟩⟩, ⟨⟨true,578898⟩,⟨true,576150⟩⟩,
        ⟨⟨false,62331⟩,⟨false,62947⟩⟩, ⟨⟨true,7055⟩,⟨true,6684⟩⟩,
        ⟨⟨false,612⟩,⟨false,957⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6099594027371⟩,⟨false,6101161776074⟩⟩, [
        ⟨⟨false,6075536632244⟩,⟨false,6077122525608⟩⟩,
        ⟨⟨true,511591370402⟩,⟨true,511103122033⟩⟩,
        ⟨⟨false,47939106208⟩,⟨false,48011886676⟩⟩, ⟨⟨true,4746063594⟩,⟨true,4736284591⟩⟩,
        ⟨⟨false,483101099⟩,⟨false,484361842⟩⟩, ⟨⟨true,50531683⟩,⟨true,50372383⟩⟩,
        ⟨⟨false,5338167⟩,⟨false,5358282⟩⟩, ⟨⟨true,575512⟩,⟨true,572727⟩⟩,
        ⟨⟨false,61942⟩,⟨false,62600⟩⟩, ⟨⟨true,7047⟩,⟨true,6624⟩⟩,
        ⟨⟨false,588⟩,⟨false,983⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6099594027371⟩,⟨false,6101161776074⟩⟩,
        ⟨⟨true,513968159045⟩,⟨true,513480142309⟩⟩,
        ⟨⟨false,48181579660⟩,⟨false,48254483994⟩⟩, ⟨⟨true,4771375400⟩,⟨true,4761568584⟩⟩,
        ⟨⟨false,485780748⟩,⟨false,487045996⟩⟩, ⟨⟨true,50819913⟩,⟨true,50659961⟩⟩,
        ⟨⟨false,5369343⟩,⟨false,5389540⟩⟩, ⟨⟨true,578930⟩,⟨true,576134⟩⟩,
        ⟨⟨false,62315⟩,⟨false,62979⟩⟩, ⟨⟨true,7087⟩,⟨true,6668⟩⟩,
        ⟨⟨false,596⟩,⟨false,989⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6213928642535⟩,⟨false,6215503697351⟩⟩, [
        ⟨⟨false,6189868144095⟩,⟨false,6191461374238⟩⟩,
        ⟨⟨true,510914780301⟩,⟨true,510420100387⟩⟩,
        ⟨⟨false,47945239196⟩,⟨false,48018105302⟩⟩, ⟨⟨true,4746000904⟩,⟨true,4736220612⟩⟩,
        ⟨⟨false,483101768⟩,⟨false,484362573⟩⟩, ⟨⟨true,50531696⟩,⟨true,50372348⟩⟩,
        ⟨⟨false,5338151⟩,⟨false,5358314⟩⟩, ⟨⟨true,575529⟩,⟨true,572696⟩⟩,
        ⟨⟨false,61926⟩,⟨false,62632⟩⟩, ⟨⟨true,7064⟩,⟨true,6593⟩⟩,
        ⟨⟨false,572⟩,⟨false,1015⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6213928642535⟩,⟨false,6215503697351⟩⟩,
        ⟨⟨true,513291537133⟩,⟨true,512797089140⟩⟩,
        ⟨⟨false,48187712996⟩,⟨false,48260702970⟩⟩, ⟨⟨true,4771312707⟩,⟨true,4761504603⟩⟩,
        ⟨⟨false,485781417⟩,⟨false,487046727⟩⟩, ⟨⟨true,50819926⟩,⟨true,50659926⟩⟩,
        ⟨⟨false,5369327⟩,⟨false,5389572⟩⟩, ⟨⟨true,578947⟩,⟨true,576103⟩⟩,
        ⟨⟨false,62299⟩,⟨false,63011⟩⟩, ⟨⟨true,7104⟩,⟨true,6637⟩⟩,
        ⟨⟨false,580⟩,⟨false,1021⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6291695316649⟩,⟨false,6293278621665⟩⟩, [
        ⟨⟨false,6267616867019⟩,⟨false,6269218432339⟩⟩,
        ⟨⟨true,509282752445⟩,⟨true,508783648744⟩⟩,
        ⟨⟨false,47980963305⟩,⟨false,48054006413⟩⟩, ⟨⟨true,4745188865⟩,⟨true,4735402419⟩⟩,
        ⟨⟨false,483120835⟩,⟨false,484381860⟩⟩, ⟨⟨true,50531258⟩,⟨true,50371858⟩⟩,
        ⟨⟨false,5338141⟩,⟨false,5358352⟩⟩, ⟨⟨true,575545⟩,⟨true,572664⟩⟩,
        ⟨⟨false,61910⟩,⟨false,62664⟩⟩, ⟨⟨true,7080⟩,⟨true,6561⟩⟩,
        ⟨⟨false,556⟩,⟨false,1047⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6291695316649⟩,⟨false,6293278621665⟩⟩,
        ⟨⟨true,511659101104⟩,⟨true,511160230436⟩⟩,
        ⟨⟨false,48223446698⟩,⟨false,48296613673⟩⟩, ⟨⟨true,4770500433⟩,⟨true,4760686176⟩⟩,
        ⟨⟨false,485800490⟩,⟨false,487066019⟩⟩, ⟨⟨true,50819487⟩,⟨true,50659436⟩⟩,
        ⟨⟨false,5369317⟩,⟨false,5389610⟩⟩, ⟨⟨true,578963⟩,⟨true,576071⟩⟩,
        ⟨⟨false,62283⟩,⟨false,63043⟩⟩, ⟨⟨true,7120⟩,⟨true,6605⟩⟩,
        ⟨⟨false,564⟩,⟨false,1053⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6344150740983⟩,⟨false,6345741840287⟩⟩, [
        ⟨⟨false,6320037463490⟩,⟨false,6321646921697⟩⟩,
        ⟨⟨true,507388755888⟩,⟨true,506886574105⟩⟩,
        ⟨⟨false,48050390292⟩,⟨false,48123644928⟩⟩, ⟨⟨true,4742607940⟩,⟨true,4732809957⟩⟩,
        ⟨⟨false,483218056⟩,⟨false,484479702⟩⟩, ⟨⟨true,50527570⟩,⟨true,50368095⟩⟩,
        ⟨⟨false,5338261⟩,⟨false,5358521⟩⟩, ⟨⟨true,575561⟩,⟨true,572632⟩⟩,
        ⟨⟨false,61894⟩,⟨false,62696⟩⟩, ⟨⟨true,7096⟩,⟨true,6529⟩⟩,
        ⟨⟨false,540⟩,⟨false,1079⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6344150740983⟩,⟨false,6345741840287⟩⟩,
        ⟨⟨true,509763809834⟩,⟨true,509261862892⟩⟩,
        ⟨⟨false,48292922475⟩,⟨false,48366300967⟩⟩, ⟨⟨true,4767917648⟩,⟨true,4758091854⟩⟩,
        ⟨⟨false,485897783⟩,⟨false,487163935⟩⟩, ⟨⟨true,50815798⟩,⟨true,50655672⟩⟩,
        ⟨⟨false,5369437⟩,⟨false,5389779⟩⟩, ⟨⟨true,578979⟩,⟨true,576039⟩⟩,
        ⟨⟨false,62267⟩,⟨false,63075⟩⟩, ⟨⟨true,7136⟩,⟨true,6573⟩⟩,
        ⟨⟨false,548⟩,⟨false,1085⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6379239529201⟩,⟨false,6380837344509⟩⟩, [
        ⟨⟨false,6355079612699⟩,⟨false,6356695877901⟩⟩,
        ⟨⟨true,505589822709⟩,⟨true,505085477694⟩⟩,
        ⟨⟨false,48143409277⟩,⟨false,48216872652⟩⟩, ⟨⟨true,4737763421⟩,⟨true,4727949801⟩⟩,
        ⟨⟨false,483472124⟩,⟨false,484734879⟩⟩, ⟨⟨true,50514176⟩,⟨true,50354584⟩⟩,
        ⟨⟨false,5338951⟩,⟨false,5359264⟩⟩, ⟨⟨true,575546⟩,⟨true,572569⟩⟩,
        ⟨⟨false,61878⟩,⟨false,62728⟩⟩, ⟨⟨true,7112⟩,⟨true,6497⟩⟩,
        ⟨⟨false,524⟩,⟨false,1111⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6379239529201⟩,⟨false,6380837344509⟩⟩,
        ⟨⟨true,507962447751⟩,⟨true,507458339690⟩⟩,
        ⟨⟨false,48386068863⟩,⟨false,48459656091⟩⟩, ⟨⟨true,4763066401⟩,⟨true,4753224963⟩⟩,
        ⟨⟨false,486152207⟩,⟨false,487419471⟩⟩, ⟨⟨true,50802384⟩,⟨true,50642140⟩⟩,
        ⟨⟨false,5370129⟩,⟨false,5390523⟩⟩, ⟨⟨true,578964⟩,⟨true,575976⟩⟩,
        ⟨⟨false,62251⟩,⟨false,63107⟩⟩, ⟨⟨true,7152⟩,⟨true,6541⟩⟩,
        ⟨⟨false,532⟩,⟨false,1117⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6402516551455⟩,⟨false,6404119825770⟩⟩, [
        ⟨⟨false,6378304751112⟩,⟨false,6379926549846⟩⟩,
        ⟨⟨true,504042869614⟩,⟨true,503536992750⟩⟩,
        ⟨⟨false,48246891235⟩,⟨false,48320541904⟩⟩, ⟨⟨true,4730810994⟩,⟨true,4720979326⟩⟩,
        ⟨⟨false,483941217⟩,⟨false,485205582⟩⟩, ⟨⟨true,50482411⟩,⟨true,50322643⟩⟩,
        ⟨⟨false,5341091⟩,⟨false,5361461⟩⟩, ⟨⟨true,575423⟩,⟨true,572398⟩⟩,
        ⟨⟨false,61864⟩,⟨false,62762⟩⟩, ⟨⟨true,7128⟩,⟨true,6465⟩⟩,
        ⟨⟨false,508⟩,⟨false,1143⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6402516551455⟩,⟨false,6404119825770⟩⟩,
        ⟨⟨true,506412008939⟩,⟨true,505906371045⟩⟩,
        ⟨⟨false,48489786022⟩,⟨false,48563560583⟩⟩, ⟨⟨true,4756098037⟩,⟨true,4746238538⟩⟩,
        ⟨⟨false,486622382⟩,⟨false,487891258⟩⟩, ⟨⟨true,50770549⟩,⟨true,50610124⟩⟩,
        ⟨⟨false,5372273⟩,⟨false,5392725⟩⟩, ⟨⟨true,578841⟩,⟨true,575804⟩⟩,
        ⟨⟨false,62237⟩,⟨false,63141⟩⟩, ⟨⟨true,7168⟩,⟨true,6509⟩⟩,
        ⟨⟨false,516⟩,⟨false,1149⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6417829807993⟩,⟨false,6419437338767⟩⟩, [
        ⟨⟨false,6393566468959⟩,⟨false,6395192580384⟩⟩,
        ⟨⟨true,502792303375⟩,⟨true,502285325832⟩⟩,
        ⟨⟨false,48349657468⟩,⟨false,48423467101⟩⟩, ⟨⟨true,4722341609⟩,⟨true,4712491313⟩⟩,
        ⟨⟨false,484641220⟩,⟨false,485907592⟩⟩, ⟨⟨true,50424412⟩,⟨true,50264398⟩⟩,
        ⟨⟨false,5345889⟩,⟨false,5366326⟩⟩, ⟨⟨true,575046⟩,⟨true,571971⟩⟩,
        ⟨⟨false,61874⟩,⟨false,62820⟩⟩, ⟨⟨true,7144⟩,⟨true,6433⟩⟩,
        ⟨⟨false,492⟩,⟨false,1175⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6417829807993⟩,⟨false,6419437338767⟩⟩,
        ⟨⟨true,505157195135⟩,⟨true,504650458452⟩⟩,
        ⟨⟨false,48592903320⟩,⟨false,48666836929⟩⟩, ⟨⟨true,4747599551⟩,⟨true,4737721399⟩⟩,
        ⟨⟨false,487324804⟩,⟨false,488595690⟩⟩, ⟨⟨true,50712346⟩,⟨true,50551673⟩⟩,
        ⟨⟨false,5377088⟩,⟨false,5397606⟩⟩, ⟨⟨true,578463⟩,⟨true,575375⟩⟩,
        ⟨⟨false,62247⟩,⟨false,63199⟩⟩, ⟨⟨true,7184⟩,⟨true,6477⟩⟩,
        ⟨⟨false,500⟩,⟨false,1181⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6427820343756⟩,⟨false,6429431088551⟩⟩, [
        ⟨⟨false,6403509637727⟩,⟨false,6405139002895⟩⟩,
        ⟨⟨true,501824447255⟩,⟨true,501316665954⟩⟩,
        ⟨⟨false,48444060162⟩,⟨false,48517999844⟩⟩, ⟨⟨true,4713114772⟩,⟨true,4703246596⟩⟩,
        ⟨⟨false,485544906⟩,⟨false,486813536⟩⟩, ⟨⟨true,50335744⟩,⟨true,50175418⟩⟩,
        ⟨⟨false,5354588⟩,⟨false,5375102⟩⟩, ⟨⟨true,574212⟩,⟨true,571084⟩⟩,
        ⟨⟨false,61935⟩,⟨false,62929⟩⟩, ⟨⟨true,7160⟩,⟨true,6401⟩⟩,
        ⟨⟨false,476⟩,⟨false,1207⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6427820343756⟩,⟨false,6429431088551⟩⟩,
        ⟨⟨true,504184709303⟩,⟨true,503677170270⟩⟩,
        ⟨⟨false,48687759449⟩,⟨false,48761823240⟩⟩, ⟨⟨true,4738328211⟩,⟨true,4728432141⟩⟩,
        ⟨⟨false,488232867⟩,⟨false,489506017⟩⟩, ⟨⟨true,50623245⟩,⟨true,50462260⟩⟩,
        ⟨⟨false,5385830⟩,⟨false,5406427⟩⟩, ⟨⟨true,577624⟩,⟨true,574481⟩⟩,
        ⟨⟨false,62308⟩,⟨false,63308⟩⟩, ⟨⟨true,7200⟩,⟨true,6445⟩⟩,
        ⟨⟨false,484⟩,⟨false,1213⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6434284190973⟩,⟨false,6435897300028⟩⟩, [
        ⟨⟨false,6409932391158⟩,⟨false,6411564146951⟩⟩,
        ⟨⟨true,501099968250⟩,⟨true,500591602397⟩⟩,
        ⟨⟨false,48525906408⟩,⟨false,48599949594⟩⟩, ⟨⟨true,4703854172⟩,⟨true,4693969746⟩⟩,
        ⟨⟨false,486594326⟩,⟨false,487865332⟩⟩, ⟨⟨true,50216652⟩,⟨true,50055965⟩⟩,
        ⟨⟨false,5368104⟩,⟨false,5388709⟩⟩, ⟨⟨true,572694⟩,⟨true,569514⟩⟩,
        ⟨⟨false,62086⟩,⟨false,63131⟩⟩, ⟨⟨true,7164⟩,⟨true,6357⟩⟩,
        ⟨⟨false,460⟩,⟨false,1239⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6434284190973⟩,⟨false,6435897300028⟩⟩,
        ⟨⟨true,503455580571⟩,⟨true,502947457837⟩⟩,
        ⟨⟨false,48770132610⟩,⟨false,48844300084⟩⟩, ⟨⟨true,4729007808⟩,⟨true,4719095437⟩⟩,
        ⟨⟨false,489289084⟩,⟨false,490564622⟩⟩, ⟨⟨true,50503384⟩,⟨true,50342032⟩⟩,
        ⟨⟨false,5399434⟩,⟨false,5420122⟩⟩, ⟨⟨true,576097⟩,⟨true,572898⟩⟩,
        ⟨⟨false,62462⟩,⟨false,63510⟩⟩, ⟨⟨true,7204⟩,⟨true,6401⟩⟩,
        ⟨⟨false,468⟩,⟨false,1245⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5065024590331⟩,⟨false,5071123669939⟩⟩, [
        ⟨⟨false,5035350508929⟩,⟨false,5041454686239⟩⟩,
        ⟨⟨true,546168949227⟩,⟨true,545086353621⟩⟩,
        ⟨⟨false,59086275962⟩,⟨false,59249977204⟩⟩, ⟨⟨true,6436261073⟩,⟨true,6413392627⟩⟩,
        ⟨⟨false,697047342⟩,⟨false,700094697⟩⟩, ⟨⟨true,76251827⟩,⟨true,75858184⟩⟩,
        ⟨⟨false,8266076⟩,⟨false,8315848⟩⟩, ⟨⟨true,908077⟩,⟨true,901859⟩⟩,
        ⟨⟨false,98502⟩,⟨false,99300⟩⟩, ⟨⟨true,10890⟩,⟨true,10752⟩⟩,
        ⟨⟨false,1154⟩,⟨false,1219⟩⟩, ⟨⟨true,157⟩,⟨true,104⟩⟩], [
        ⟨⟨false,5065024590331⟩,⟨false,5071123669939⟩⟩,
        ⟨⟨true,549391885153⟩,⟨true,548307287137⟩⟩,
        ⟨⟨false,59436349678⟩,⟨false,59600550031⟩⟩, ⟨⟨true,6474444508⟩,⟨true,6451490700⟩⟩,
        ⟨⟨false,701198833⟩,⟨false,704258919⟩⟩, ⟨⟨true,76706547⟩,⟨true,76311135⟩⟩,
        ⟨⟨false,8315558⟩,⟨false,8365564⟩⟩, ⟨⟨true,913520⟩,⟨true,907269⟩⟩,
        ⟨⟨false,99093⟩,⟨false,99894⟩⟩, ⟨⟨true,10954⟩,⟨true,10820⟩⟩,
        ⟨⟨false,1162⟩,⟨false,1224⟩⟩, ⟨⟨true,159⟩,⟨true,104⟩⟩, ⟨⟨true,12⟩,⟨false,41⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8286875631095⟩,⟨false,8296375029876⟩⟩, [
        ⟨⟨false,8242853475650⟩,⟨false,8252364111142⟩⟩,
        ⟨⟨true,849277384881⟩,⟨true,847618522099⟩⟩,
        ⟨⟨false,87672451891⟩,⟨false,87915090369⟩⟩, ⟨⟨true,9151983993⟩,⟨true,9119288016⟩⟩,
        ⟨⟨false,953628832⟩,⟨false,957835064⟩⟩, ⟨⟨true,100755572⟩,⟨true,100229917⟩⟩,
        ⟨⟨false,10584953⟩,⟨false,10649439⟩⟩, ⟨⟨true,1130700⟩,⟨true,1122841⟩⟩,
        ⟨⟨false,119581⟩,⟨false,120586⟩⟩, ⟨⟨true,12950⟩,⟨true,12744⟩⟩,
        ⟨⟨false,1321⟩,⟨false,1439⟩⟩, ⟨⟨true,201⟩,⟨true,97⟩⟩], [
        ⟨⟨false,8286875631095⟩,⟨false,8296375029876⟩⟩,
        ⟨⟨true,853859082358⟩,⟨true,852197618037⟩⟩,
        ⟨⟨false,88151311784⟩,⟨false,88394619859⟩⟩, ⟨⟨true,9202427609⟩,⟨true,9169619111⟩⟩,
        ⟨⟨false,958944266⟩,⟨false,963166871⟩⟩, ⟨⟨true,101321675⟩,⟨true,100793793⟩⟩,
        ⟨⟨false,10645024⟩,⟨false,10709794⟩⟩, ⟨⟨true,1137161⟩,⟨true,1129264⟩⟩,
        ⟨⟨false,120271⟩,⟨false,121277⟩⟩, ⟨⟨true,13023⟩,⟨true,12823⟩⟩,
        ⟨⟨false,1330⟩,⟨false,1445⟩⟩, ⟨⟨true,203⟩,⟨true,97⟩⟩, ⟨⟨true,28⟩,⟨false,73⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10319250798315⟩,⟨false,10330592947571⟩⟩, [
        ⟨⟨false,10268657402842⟩,⟨false,10280015548496⟩⟩,
        ⟨⟨true,1012266425505⟩,⟨true,1010306566239⟩⟩,
        ⟨⟨false,100770345022⟩,⟨false,101049746733⟩⟩,
        ⟨⟨true,10213086111⟩,⟨true,10176391935⟩⟩, ⟨⟨false,1039152118⟩,⟨false,1043766889⟩⟩,
        ⟨⟨true,107731274⟩,⟨true,107165424⟩⟩, ⟨⟨false,11148673⟩,⟨false,11217040⟩⟩,
        ⟨⟨true,1177003⟩,⟨true,1168750⟩⟩, ⟨⟨false,123309⟩,⟨false,124393⟩⟩,
        ⟨⟨true,13287⟩,⟨true,13025⟩⟩, ⟨⟨false,1321⟩,⟨false,1488⟩⟩, ⟨⟨true,233⟩,⟨true,81⟩⟩], [
        ⟨⟨false,10319250798315⟩,⟨false,10330592947571⟩⟩,
        ⟨⟨true,1017378610485⟩,⟨true,1015416016897⟩⟩,
        ⟨⟨false,101292112706⟩,⟨false,101572237364⟩⟩,
        ⟨⟨true,10267017209⟩,⟨true,10230202671⟩⟩, ⟨⟨false,1044750391⟩,⟨false,1049382461⟩⟩,
        ⟨⟨true,108320514⟩,⟨true,107752344⟩⟩, ⟨⟨false,11210627⟩,⟨false,11279287⟩⟩,
        ⟨⟨true,1183618⟩,⟨true,1175329⟩⟩, ⟨⟨false,124011⟩,⟨false,125094⟩⟩,
        ⟨⟨true,13360⟩,⟨true,13104⟩⟩, ⟨⟨false,1330⟩,⟨false,1494⟩⟩, ⟨⟨true,235⟩,⟨true,81⟩⟩,
        ⟨⟨true,44⟩,⟨false,105⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11590635040801⟩,⟨false,11602940989176⟩⟩, [
        ⟨⟨false,11537241481567⟩,⟨false,11549566484876⟩⟩,
        ⟨⟨true,1096420722646⟩,⟨true,1094306133072⟩⟩,
        ⟨⟨false,106353135130⟩,⟨false,106648995830⟩⟩,
        ⟨⟨true,10587003992⟩,⟨true,10548790091⟩⟩, ⟨⟨false,1064081135⟩,⟨false,1068826578⟩⟩,
        ⟨⟨true,109416610⟩,⟨true,108839962⟩⟩, ⟨⟨false,11261517⟩,⟨false,11330779⟩⟩,
        ⟨⟨true,1184721⟩,⟨true,1176361⟩⟩, ⟨⟨false,123804⟩,⟨false,124939⟩⟩,
        ⟨⟨true,13347⟩,⟨true,13035⟩⟩, ⟨⟨false,1305⟩,⟨false,1520⟩⟩, ⟨⟨true,265⟩,⟨true,65⟩⟩], [
        ⟨⟨false,11590635040801⟩,⟨false,11602940989176⟩⟩,
        ⟨⟨true,1101719700360⟩,⟨true,1099602368678⟩⟩,
        ⟨⟨false,106887406618⟩,⟨false,107184005285⟩⟩,
        ⟨⟨true,10641777017⟩,⟨true,10603440750⟩⟩, ⟨⟨false,1069736016⟩,⟨false,1074498967⟩⟩,
        ⟨⟨true,110009695⟩,⟨true,109430712⟩⟩, ⟨⟨false,11323729⟩,⟨false,11393288⟩⟩,
        ⟨⟨true,1191354⟩,⟨true,1182956⟩⟩, ⟨⟨false,124507⟩,⟨false,125642⟩⟩,
        ⟨⟨true,13420⟩,⟨true,13114⟩⟩, ⟨⟨false,1314⟩,⟨false,1526⟩⟩, ⟨⟨true,267⟩,⟨true,65⟩⟩,
        ⟨⟨true,60⟩,⟨false,137⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12379357650384⟩,⟨false,12392144334054⟩⟩, [
        ⟨⟨false,12324887599271⟩,⟨false,12337695034254⟩⟩,
        ⟨⟨true,1137490191285⟩,⟨true,1135297202991⟩⟩,
        ⟨⟨false,108499431107⟩,⟨false,108802273000⟩⟩,
        ⟨⟨true,10700572271⟩,⟨true,10661834589⟩⟩, ⟨⟨false,1070068981⟩,⟨false,1074850716⟩⟩,
        ⟨⟨true,109737920⟩,⟨true,109158842⟩⟩, ⟨⟨false,11278572⟩,⟨false,11348023⟩⟩,
        ⟨⟨true,1185673⟩,⟨true,1177257⟩⟩, ⟨⟨false,123828⟩,⟨false,125013⟩⟩,
        ⟨⟨true,13379⟩,⟨true,13019⟩⟩, ⟨⟨false,1289⟩,⟨false,1552⟩⟩, ⟨⟨true,297⟩,⟨true,49⟩⟩], [
        ⟨⟨false,12379357650384⟩,⟨false,12392144334054⟩⟩,
        ⟨⟨true,1142845856764⟩,⟨true,1140650137047⟩⟩,
        ⟨⟨false,109036705870⟩,⟨false,109340289442⟩⟩,
        ⟨⟨true,10755505673⟩,⟨true,10716645195⟩⟩, ⟨⟨false,1075732429⟩,⟨false,1080531703⟩⟩,
        ⟨⟨true,110331467⟩,⟨true,109750053⟩⟩, ⟨⟨false,11340808⟩,⟨false,11410555⟩⟩,
        ⟨⟨true,1192307⟩,⟨true,1183853⟩⟩, ⟨⟨false,124531⟩,⟨false,125716⟩⟩,
        ⟨⟨true,13452⟩,⟨true,13098⟩⟩, ⟨⟨false,1298⟩,⟨false,1558⟩⟩, ⟨⟨true,299⟩,⟨true,49⟩⟩,
        ⟨⟨true,76⟩,⟨false,169⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12864586123035⟩,⟨false,12877596506498⟩⟩, [
        ⟨⟨false,12809764578664⟩,⟨false,12822796520353⟩⟩,
        ⟨⟨true,1155853109288⟩,⟨true,1153620712949⟩⟩,
        ⟨⟨false,109199977712⟩,⟨false,109505555483⟩⟩,
        ⟨⟨true,10727807522⟩,⟨true,10688914709⟩⟩, ⟨⟨false,1071126619⟩,⟨false,1075916445⟩⟩,
        ⟨⟨true,109780040⟩,⟨true,109200532⟩⟩, ⟨⟨false,11280210⟩,⟨false,11349723⟩⟩,
        ⟨⟨true,1185765⟩,⟨true,1177297⟩⟩, ⟨⟨false,123812⟩,⟨false,125045⟩⟩,
        ⟨⟨true,13411⟩,⟨true,13003⟩⟩, ⟨⟨false,1273⟩,⟨false,1584⟩⟩, ⟨⟨true,329⟩,⟨true,33⟩⟩], [
        ⟨⟨false,12864586123035⟩,⟨false,12877596506498⟩⟩,
        ⟨⟨true,1161222355783⟩,⟨true,1158987234075⟩⟩,
        ⟨⟨false,109737783132⟩,⟨false,110044103364⟩⟩,
        ⟨⟨true,10782761918⟩,⟨true,10743746242⟩⟩, ⟨⟨false,1076790899⟩,⟨false,1081598269⟩⟩,
        ⟨⟨true,110373620⟩,⟨true,109791777⟩⟩, ⟨⟨false,11342447⟩,⟨false,11412257⟩⟩,
        ⟨⟨true,1192399⟩,⟨true,1183893⟩⟩, ⟨⟨false,124515⟩,⟨false,125748⟩⟩,
        ⟨⟨true,13484⟩,⟨true,13082⟩⟩, ⟨⟨false,1282⟩,⟨false,1590⟩⟩, ⟨⟨true,331⟩,⟨true,33⟩⟩,
        ⟨⟨true,92⟩,⟨false,201⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13160620933626⟩,⟨false,13173723856218⟩⟩, [
        ⟨⟨false,13105715063998⟩,⟨false,13118839850401⟩⟩,
        ⟨⟨true,1162815437380⟩,⟨true,1160563148346⟩⟩,
        ⟨⟨false,109367831365⟩,⟨false,109674338612⟩⟩,
        ⟨⟨true,10732010592⟩,⟨true,10693083025⟩⟩, ⟨⟨false,1071232532⟩,⟨false,1076023583⟩⟩,
        ⟨⟨true,109782844⟩,⟨true,109203257⟩⟩, ⟨⟨false,11280257⟩,⟨false,11349821⟩⟩,
        ⟨⟨true,1185797⟩,⟨true,1177281⟩⟩, ⟨⟨false,123796⟩,⟨false,125077⟩⟩,
        ⟨⟨true,13443⟩,⟨true,12987⟩⟩, ⟨⟨false,1257⟩,⟨false,1616⟩⟩, ⟨⟨true,361⟩,⟨true,17⟩⟩], [
        ⟨⟨false,13160620933626⟩,⟨false,13173723856218⟩⟩,
        ⟨⟨true,1168186776331⟩,⟨true,1165931763377⟩⟩,
        ⟨⟨false,109905689994⟩,⟨false,110212939823⟩⟩,
        ⟨⟨true,10786966381⟩,⟨true,10747915933⟩⟩, ⟨⟨false,1076896847⟩,⟨false,1081705443⟩⟩,
        ⟨⟨true,110376425⟩,⟨true,109794503⟩⟩, ⟨⟨false,11342494⟩,⟨false,11412355⟩⟩,
        ⟨⟨true,1192431⟩,⟨true,1183877⟩⟩, ⟨⟨false,124499⟩,⟨false,125780⟩⟩,
        ⟨⟨true,13516⟩,⟨true,13066⟩⟩, ⟨⟨false,1266⟩,⟨false,1622⟩⟩, ⟨⟨true,363⟩,⟨true,17⟩⟩,
        ⟨⟨true,108⟩,⟨false,233⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13339728447858⟩,⟨false,13352860786899⟩⟩, [
        ⟨⟨false,13284813635774⟩,⟨false,13297967901503⟩⟩,
        ⟨⟨true,1164446038438⟩,⟨true,1162183471086⟩⟩,
        ⟨⟨false,109385546756⟩,⟨false,109692265968⟩⟩,
        ⟨⟨true,10732227696⟩,⟨true,10693296297⟩⟩, ⟨⟨false,1071235227⟩,⟨false,1076026380⟩⟩,
        ⟨⟨true,109782908⟩,⟨true,109203272⟩⟩, ⟨⟨false,11280241⟩,⟨false,11349853⟩⟩,
        ⟨⟨true,1185829⟩,⟨true,1177265⟩⟩, ⟨⟨false,123780⟩,⟨false,125109⟩⟩,
        ⟨⟨true,13475⟩,⟨true,12971⟩⟩, ⟨⟨false,1241⟩,⟨false,1648⟩⟩, ⟨⟨true,393⟩,⟨true,1⟩⟩], [
        ⟨⟨false,13339728447858⟩,⟨false,13352860786899⟩⟩,
        ⟨⟨true,1169817484984⟩,⟨true,1167552193713⟩⟩,
        ⟨⟨false,109923406759⟩,⟨false,110230868557⟩⟩,
        ⟨⟨true,10787183505⟩,⟨true,10748129221⟩⟩, ⟨⟨false,1076899543⟩,⟨false,1081708241⟩⟩,
        ⟨⟨true,110376489⟩,⟨true,109794518⟩⟩, ⟨⟨false,11342478⟩,⟨false,11412387⟩⟩,
        ⟨⟨true,1192463⟩,⟨true,1183861⟩⟩, ⟨⟨false,124483⟩,⟨false,125812⟩⟩,
        ⟨⟨true,13548⟩,⟨true,13050⟩⟩, ⟨⟨false,1250⟩,⟨false,1654⟩⟩, ⟨⟨true,395⟩,⟨true,1⟩⟩,
        ⟨⟨true,124⟩,⟨false,265⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13447184076572⟩,⟨false,13460333063943⟩⟩, [
        ⟨⟨false,13392266744333⟩,⟨false,13405437684450⟩⟩,
        ⟨⟨true,1163866949350⟩,⟨true,1161598407743⟩⟩,
        ⟨⟨false,109390524812⟩,⟨false,109697316204⟩⟩,
        ⟨⟨true,10732179481⟩,⟨true,10693247055⟩⟩, ⟨⟨false,1071235709⟩,⟨false,1076026921⟩⟩,
        ⟨⟨true,109782923⟩,⟨true,109203239⟩⟩, ⟨⟨false,11280225⟩,⟨false,11349885⟩⟩,
        ⟨⟨true,1185846⟩,⟨true,1177234⟩⟩, ⟨⟨false,123764⟩,⟨false,125141⟩⟩,
        ⟨⟨true,13492⟩,⟨true,12940⟩⟩, ⟨⟨false,1225⟩,⟨false,1680⟩⟩, ⟨⟨true,410⟩,⟨false,30⟩⟩], [
        ⟨⟨false,13447184076572⟩,⟨false,13460333063943⟩⟩,
        ⟨⟨true,1169238371419⟩,⟨true,1166967106117⟩⟩,
        ⟨⟨false,109928385072⟩,⟨false,110235919049⟩⟩,
        ⟨⟨true,10787135289⟩,⟨true,10748079977⟩⟩, ⟨⟨false,1076900025⟩,⟨false,1081708782⟩⟩,
        ⟨⟨true,110376504⟩,⟨true,109794485⟩⟩, ⟨⟨false,11342462⟩,⟨false,11412419⟩⟩,
        ⟨⟨true,1192480⟩,⟨true,1183830⟩⟩, ⟨⟨false,124467⟩,⟨false,125844⟩⟩,
        ⟨⟨true,13565⟩,⟨true,13019⟩⟩, ⟨⟨false,1234⟩,⟨false,1686⟩⟩, ⟨⟨true,412⟩,⟨false,30⟩⟩,
        ⟨⟨true,140⟩,⟨false,297⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13511110835979⟩,⟨false,13524279841444⟩⟩, [
        ⟨⟨false,13456180141447⟩,⟨false,13469371167616⟩⟩,
        ⟨⟨true,1162591348036⟩,⟨true,1160318800947⟩⟩,
        ⟨⟨false,109417103570⟩,⟨false,109724044243⟩⟩,
        ⟨⟨true,10731603609⟩,⟨true,10692666362⟩⟩, ⟨⟨false,1071248606⟩,⟨false,1076039996⟩⟩,
        ⟨⟨true,109782648⟩,⟨true,109202912⟩⟩, ⟨⟨false,11280211⟩,⟨false,11349919⟩⟩,
        ⟨⟨true,1185862⟩,⟨true,1177202⟩⟩, ⟨⟨false,123748⟩,⟨false,125173⟩⟩,
        ⟨⟨true,13508⟩,⟨true,12908⟩⟩, ⟨⟨false,1209⟩,⟨false,1712⟩⟩, ⟨⟨true,426⟩,⟨false,62⟩⟩], [
        ⟨⟨false,13511110835979⟩,⟨false,13524279841444⟩⟩,
        ⟨⟨true,1167962480536⟩,⟨true,1165687210536⟩⟩,
        ⟨⟨false,109954970324⟩,⟨false,110262653582⟩⟩,
        ⟨⟨true,10786559265⟩,⟨true,10747499132⟩⟩, ⟨⟨false,1076912924⟩,⟨false,1081721860⟩⟩,
        ⟨⟨true,110376229⟩,⟨true,109794158⟩⟩, ⟨⟨false,11342448⟩,⟨false,11412453⟩⟩,
        ⟨⟨true,1192496⟩,⟨true,1183798⟩⟩, ⟨⟨false,124451⟩,⟨false,125876⟩⟩,
        ⟨⟨true,13581⟩,⟨true,12987⟩⟩, ⟨⟨false,1218⟩,⟨false,1718⟩⟩, ⟨⟨true,428⟩,⟨false,62⟩⟩,
        ⟨⟨true,156⟩,⟨false,329⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13548825459460⟩,⟨false,13562012409137⟩⟩, [
        ⟨⟨false,13493871778144⟩,⟨false,13507080818346⟩⟩,
        ⟨⟨true,1161287023722⟩,⟨true,1159011674257⟩⟩,
        ⟨⟨false,109462904461⟩,⟨false,109770021325⟩⟩,
        ⟨⟨true,10729972048⟩,⟨true,10691025905⟩⟩, ⟨⟨false,1071307512⟩,⟨false,1076099362⟩⟩,
        ⟨⟨true,109780515⟩,⟨true,109200714⟩⟩, ⟨⟨false,11280268⟩,⟨false,11350024⟩⟩,
        ⟨⟨true,1185878⟩,⟨true,1177170⟩⟩, ⟨⟨false,123732⟩,⟨false,125205⟩⟩,
        ⟨⟨true,13524⟩,⟨true,12876⟩⟩, ⟨⟨false,1193⟩,⟨false,1744⟩⟩, ⟨⟨true,442⟩,⟨false,94⟩⟩], [
        ⟨⟨false,13548825459460⟩,⟨false,13562012409137⟩⟩,
        ⟨⟨true,1166657337428⟩,⟨true,1164379266095⟩⟩,
        ⟨⟨false,110000800793⟩,⟨false,110308660243⟩⟩,
        ⟨⟨true,10784926623⟩,⟨true,10745857590⟩⟩, ⟨⟨false,1076971870⟩,⟨false,1081781266⟩⟩,
        ⟨⟨true,110374094⟩,⟨true,109791957⟩⟩, ⟨⟨false,11342505⟩,⟨false,11412558⟩⟩,
        ⟨⟨true,1192512⟩,⟨true,1183766⟩⟩, ⟨⟨false,124435⟩,⟨false,125908⟩⟩,
        ⟨⟨true,13597⟩,⟨true,12955⟩⟩, ⟨⟨false,1202⟩,⟨false,1750⟩⟩, ⟨⟨true,444⟩,⟨false,94⟩⟩,
        ⟨⟨true,172⟩,⟨false,361⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13570890789542⟩,⟨false,13584091924553⟩⟩, [
        ⟨⟨false,13515910012517⟩,⟨false,13529133292950⟩⟩,
        ⟨⟨true,1160199894362⟩,⟨true,1157922541971⟩⟩,
        ⟨⟨false,109516921630⟩,⟨false,109824208899⟩⟩,
        ⟨⟨true,10727268416⟩,⟨true,10688310342⟩⟩, ⟨⟨false,1071443787⟩,⟨false,1076236445⟩⟩,
        ⟨⟨true,109773619⟩,⟨true,109193724⟩⟩, ⟨⟨false,11280598⟩,⟨false,11350404⟩⟩,
        ⟨⟨true,1185884⟩,⟨true,1177128⟩⟩, ⟨⟨false,123716⟩,⟨false,125237⟩⟩,
        ⟨⟨true,13540⟩,⟨true,12844⟩⟩, ⟨⟨false,1177⟩,⟨false,1776⟩⟩, ⟨⟨true,458⟩,⟨false,126⟩⟩], [
        ⟨⟨false,13570890789542⟩,⟨false,13584091924553⟩⟩,
        ⟨⟨true,1165568851950⟩,⟨true,1163288778598⟩⟩,
        ⟨⟨false,110054886330⟩,⟨false,110362916219⟩⟩,
        ⟨⟨true,10782219520⟩,⟨true,10743138551⟩⟩, ⟨⟨false,1077108323⟩,⟨false,1081918527⟩⟩,
        ⟨⟨true,110367193⟩,⟨true,109784958⟩⟩, ⟨⟨false,11342835⟩,⟨false,11412938⟩⟩,
        ⟨⟨true,1192518⟩,⟨true,1183724⟩⟩, ⟨⟨false,124419⟩,⟨false,125940⟩⟩,
        ⟨⟨true,13613⟩,⟨true,12923⟩⟩, ⟨⟨false,1186⟩,⟨false,1782⟩⟩, ⟨⟨true,460⟩,⟨false,126⟩⟩,
        ⟨⟨true,188⟩,⟨false,393⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13583692990642⟩,⟨false,13596904551934⟩⟩, [
        ⟨⟨false,13528685745937⟩,⟨false,13541919489142⟩⟩,
        ⟨⟨true,1159380597452⟩,⟨true,1157101786688⟩⟩,
        ⟨⟨false,109569689958⟩,⟨false,109877127149⟩⟩,
        ⟨⟨true,10723854885⟩,⟨true,10684883502⟩⟩, ⟨⟨false,1071665555⟩,⟨false,1076459336⟩⟩,
        ⟨⟨true,109759172⟩,⟨true,109179143⟩⟩, ⟨⟨false,11281523⟩,⟨false,11351383⟩⟩,
        ⟨⟨true,1185846⟩,⟨true,1177040⟩⟩, ⟨⟨false,123700⟩,⟨false,125269⟩⟩,
        ⟨⟨true,13556⟩,⟨true,12812⟩⟩, ⟨⟨false,1161⟩,⟨false,1808⟩⟩, ⟨⟨true,474⟩,⟨false,158⟩⟩], [
        ⟨⟨false,13583692990642⟩,⟨false,13596904551934⟩⟩,
        ⟨⟨true,1164747842830⟩,⟨true,1162466311716⟩⟩,
        ⟨⟨false,110107765902⟩,⟨false,110415945794⟩⟩,
        ⟨⟨true,10778798732⟩,⟨true,10739704441⟩⟩, ⟨⟨false,1077330566⟩,⟨false,1082141895⟩⟩,
        ⟨⟨true,110352714⟩,⟨true,109770347⟩⟩, ⟨⟨false,11343763⟩,⟨false,11413918⟩⟩,
        ⟨⟨true,1192480⟩,⟨true,1183636⟩⟩, ⟨⟨false,124403⟩,⟨false,125972⟩⟩,
        ⟨⟨true,13629⟩,⟨true,12891⟩⟩, ⟨⟨false,1170⟩,⟨false,1814⟩⟩, ⟨⟨true,476⟩,⟨false,158⟩⟩,
        ⟨⟨true,204⟩,⟨false,425⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13591059002682⟩,⟨false,13604277859229⟩⟩, [
        ⟨⟨false,13536028697667⟩,⟨false,13549269756832⟩⟩,
        ⟨⟨true,1158800472647⟩,⟨true,1156520603125⟩⟩,
        ⟨⟨false,109615654722⟩,⟨false,109923216257⟩⟩,
        ⟨⟨true,10720202426⟩,⟨true,10681217785⟩⟩, ⟨⟨false,1071956623⟩,⟨false,1076751752⟩⟩,
        ⟨⟨true,109735931⟩,⟨true,109155728⟩⟩, ⟨⟨false,11283364⟩,⟨false,11353283⟩⟩,
        ⟨⟨true,1185720⟩,⟨true,1176866⟩⟩, ⟨⟨false,123687⟩,⟨false,125304⟩⟩,
        ⟨⟨true,13572⟩,⟨true,12780⟩⟩, ⟨⟨false,1145⟩,⟨false,1840⟩⟩, ⟨⟨true,490⟩,⟨false,190⟩⟩], [
        ⟨⟨false,13591059002682⟩,⟨false,13604277859229⟩⟩,
        ⟨⟨true,1164165885536⟩,⟨true,1161883295717⟩⟩,
        ⟨⟨false,110153876705⟩,⟨false,110462181074⟩⟩,
        ⟨⟨true,10775134600⟩,⟨true,10736027033⟩⟩, ⟨⟨false,1077622570⟩,⟨false,1082435246⟩⟩,
        ⟨⟨true,110329398⟩,⟨true,109746857⟩⟩, ⟨⟨false,11345611⟩,⟨false,11415824⟩⟩,
        ⟨⟨true,1192354⟩,⟨true,1183461⟩⟩, ⟨⟨false,124390⟩,⟨false,126007⟩⟩,
        ⟨⟨true,13645⟩,⟨true,12859⟩⟩, ⟨⟨false,1154⟩,⟨false,1846⟩⟩, ⟨⟨true,492⟩,⟨false,190⟩⟩,
        ⟨⟨true,220⟩,⟨false,457⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13595261948254⟩,⟨false,13608485725710⟩⟩, [
        ⟨⟨false,13540213065404⟩,⟨false,13553459054996⟩⟩,
        ⟨⟨true,1158407332618⟩,⟨true,1156126708607⟩⟩,
        ⟨⟨false,109652668489⟩,⟨false,109960329190⟩⟩,
        ⟨⟨true,10716710461⟩,⟨true,10677713572⟩⟩, ⟨⟨false,1072286740⟩,⟨false,1077083321⟩⟩,
        ⟨⟨true,109704677⟩,⟨true,109124271⟩⟩, ⟨⟨false,11286309⟩,⟨false,11356293⟩⟩,
        ⟨⟨true,1185462⟩,⟨true,1176558⟩⟩, ⟨⟨false,123691⟩,⟨false,125356⟩⟩,
        ⟨⟨true,13588⟩,⟨true,12748⟩⟩, ⟨⟨false,1129⟩,⟨false,1872⟩⟩, ⟨⟨true,506⟩,⟨false,222⟩⟩], [
        ⟨⟨false,13595261948254⟩,⟨false,13608485725710⟩⟩,
        ⟨⟨true,1163770992768⟩,⟨true,1161487648008⟩⟩,
        ⟨⟨false,110191056175⟩,⟨false,110499459891⟩⟩,
        ⟨⟨true,10771626935⟩,⟨true,10732507093⟩⟩, ⟨⟨false,1077954179⟩,⟨false,1082768308⟩⟩,
        ⟨⟨true,110298003⟩,⟨true,109715255⟩⟩, ⟨⟨false,11348570⟩,⟨false,11418848⟩⟩,
        ⟨⟨true,1192094⟩,⟨true,1183151⟩⟩, ⟨⟨false,124394⟩,⟨false,126059⟩⟩,
        ⟨⟨true,13661⟩,⟨true,12827⟩⟩, ⟨⟨false,1138⟩,⟨false,1878⟩⟩, ⟨⟨true,508⟩,⟨false,222⟩⟩,
        ⟨⟨true,236⟩,⟨false,489⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13597640149858⟩,⟨false,13610867151461⟩⟩, [
        ⟨⟨false,13542577144081⟩,⟨false,13555826360349⟩⟩,
        ⟨⟨true,1158149697839⟩,⟨true,1155868547506⟩⟩,
        ⟨⟨false,109680788901⟩,⟨false,109988526492⟩⟩,
        ⟨⟨true,10713636426⟩,⟨true,10674628867⟩⟩, ⟨⟨false,1072623294⟩,⟨false,1077421327⟩⟩,
        ⟨⟨true,109667792⟩,⟨true,109087158⟩⟩, ⟨⟨false,11290336⟩,⟨false,11360394⟩⟩,
        ⟨⟨true,1185041⟩,⟨true,1176083⟩⟩, ⟨⟨false,123716⟩,⟨false,125429⟩⟩,
        ⟨⟨true,13604⟩,⟨true,12716⟩⟩, ⟨⟨false,1113⟩,⟨false,1904⟩⟩, ⟨⟨true,522⟩,⟨false,254⟩⟩], [
        ⟨⟨false,13597640149858⟩,⟨false,13610867151461⟩⟩,
        ⟨⟨true,1163511814073⟩,⟨true,1161227942187⟩⟩,
        ⟨⟨false,110219345633⟩,⟨false,110527826447⟩⟩,
        ⟨⟨true,10768534362⟩,⟨true,10729403815⟩⟩, ⟨⟨false,1078292769⟩,⟨false,1083108352⟩⟩,
        ⟨⟨true,110260895⟩,⟨true,109677917⟩⟩, ⟨⟨false,11352625⟩,⟨false,11422972⟩⟩,
        ⟨⟨true,1191668⟩,⟨true,1182676⟩⟩, ⟨⟨false,124419⟩,⟨false,126132⟩⟩,
        ⟨⟨true,13677⟩,⟨true,12795⟩⟩, ⟨⟨false,1122⟩,⟨false,1910⟩⟩, ⟨⟨true,524⟩,⟨false,254⟩⟩,
        ⟨⟨true,252⟩,⟨false,521⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,736280107886⟩,⟨false,746097175991⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,736280107886⟩,⟨false,746097175991⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z93B1
