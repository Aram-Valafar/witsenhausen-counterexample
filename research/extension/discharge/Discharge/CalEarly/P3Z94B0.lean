import Discharge.CalEarly.P3Z94D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z94B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z94D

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

private def midA : Iv := ⟨⟨false,22717506813783⟩,⟨false,22719546132976⟩⟩
private def halfA : Iv := ⟨⟨false,4016106846794⟩,⟨false,4016170219266⟩⟩
private def midB : Iv := ⟨⟨false,30752834444497⟩,⟨false,30753885790329⟩⟩
private def halfB : Iv := ⟨⟨false,4018169438087⟩,⟨false,4019220783919⟩⟩
private def midDiff : Iv := ⟨⟨true,8035327630716⟩,⟨true,8034339657350⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141548926852⟩,⟨true,4141491169617⟩⟩,
    ⟨⟨false,132062807724⟩,⟨false,132063736347⟩⟩, ⟨⟨false,1181201263⟩,⟨false,1181292180⟩⟩,
    ⟨⟨true,13611924⟩,⟨true,13611791⟩⟩, ⟨⟨true,1049222⟩,⟨true,1049130⟩⟩,
    ⟨⟨false,10882⟩,⟨false,10887⟩⟩, ⟨⟨false,1365⟩,⟨false,1369⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141493682903⟩,⟨false,4141546449412⟩⟩,
    ⟨⟨false,127501996797⟩,⟨false,127538023957⟩⟩, ⟨⟨false,1376192099⟩,⟨false,1376865015⟩⟩,
    ⟨⟨true,10984620⟩,⟨true,10971754⟩⟩, ⟨⟨true,1162189⟩,⟨true,1160897⟩⟩,
    ⟨⟨false,3867⟩,⟨false,3891⟩⟩, ⟨⟨false,1670⟩,⟨false,1677⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1849136663411⟩,⟨false,1849746373152⟩⟩, [
        ⟨⟨false,1837526445957⟩,⟨false,1838142608636⟩⟩,
        ⟨⟨true,206168737711⟩,⟨true,205995953039⟩⟩,
        ⟨⟨false,23124951386⟩,⟨false,23156224633⟩⟩, ⟨⟨true,2604408572⟩,⟨true,2599531379⟩⟩,
        ⟨⟨false,292614276⟩,⟨false,293319601⟩⟩, ⟨⟨true,33079364⟩,⟨true,32981869⟩⟩,
        ⟨⟨false,3722421⟩,⟨false,3735520⟩⟩, ⟨⟨true,422402⟩,⟨true,420654⟩⟩,
        ⟨⟨false,47585⟩,⟨false,47836⟩⟩, ⟨⟨true,5444⟩,⟨true,5369⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1849136663411⟩,⟨false,1849746373152⟩⟩,
        ⟨⟨true,207473839215⟩,⟨true,207301095786⟩⟩,
        ⟨⟨false,23271864961⟩,⟨false,23303212055⟩⟩, ⟨⟨true,2620985340⟩,⟨true,2616090811⟩⟩,
        ⟨⟨false,294483240⟩,⟨false,295191557⟩⟩, ⟨⟨true,33291032⟩,⟨true,33193083⟩⟩,
        ⟨⟨false,3746321⟩,⟨false,3759485⟩⟩, ⟨⟨true,425121⟩,⟨true,423362⟩⟩,
        ⟨⟨false,47892⟩,⟨false,48149⟩⟩, ⟨⟨true,5479⟩,⟨true,5406⟩⟩,
        ⟨⟨false,590⟩,⟨false,644⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3193561340154⟩,⟨false,3194563171436⟩⟩, [
        ⟨⟨false,3175546609395⟩,⟨false,3176559499402⟩⟩,
        ⟨⟨true,336849617642⟩,⟨true,336562664164⟩⟩,
        ⟨⟨false,35889266704⟩,⟨false,35939246512⟩⟩, ⟨⟨true,3857110143⟩,⟨true,3849645171⟩⟩,
        ⟨⟨false,415267400⟩,⟨false,416302443⟩⟩, ⟨⟨true,45174569⟩,⟨true,45037029⟩⟩,
        ⟨⟨false,4909325⟩,⟨false,4927160⟩⟩, ⟨⟨true,540021⟩,⟨true,537698⟩⟩,
        ⟨⟨false,59128⟩,⟨false,59481⟩⟩, ⟨⟨true,6617⟩,⟨true,6489⟩⟩,
        ⟨⟨false,675⟩,⟨false,780⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3193561340154⟩,⟨false,3194563171436⟩⟩,
        ⟨⟨true,338781898888⟩,⟨true,338495057979⟩⟩,
        ⟨⟨false,36097722593⟩,⟨false,36147807315⟩⟩, ⟨⟨true,3879742622⟩,⟨true,3872253441⟩⟩,
        ⟨⟨false,417731921⟩,⟨false,418771018⟩⟩, ⟨⟨true,45445121⟩,⟨true,45306980⟩⟩,
        ⟨⟨false,4939027⟩,⟨false,4956948⟩⟩, ⟨⟨true,543316⟩,⟨true,540978⟩⟩,
        ⟨⟨false,59493⟩,⟨false,59853⟩⟩, ⟨⟨true,6661⟩,⟨true,6530⟩⟩,
        ⟨⟨false,679⟩,⟨false,784⟩⟩, ⟨⟨true,131⟩,⟨true,33⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4162921078763⟩,⟨false,4164168788445⟩⟩, [
        ⟨⟨false,4141561187350⟩,⟨false,4142823054561⟩⟩,
        ⟨⟨true,417093216794⟩,⟨true,416731152786⟩⟩,
        ⟨⟨false,42559378625⟩,⟨false,42620257357⟩⟩, ⟨⟨true,4414778374⟩,⟨true,4406006394⟩⟩,
        ⟨⟨false,461789215⟩,⟨false,462967701⟩⟩, ⟨⟨true,49089068⟩,⟨true,48936539⟩⟩,
        ⟨⟨false,5236950⟩,⟨false,5256326⟩⟩, ⟨⟨true,567776⟩,⟨true,565275⟩⟩,
        ⟨⟨false,61434⟩,⟨false,61847⟩⟩, ⟨⟨true,6840⟩,⟨true,6661⟩⟩,
        ⟨⟨false,667⟩,⟨false,821⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4162921078763⟩,⟨false,4164168788445⟩⟩,
        ⟨⟨true,419304465051⟩,⟨true,418942571914⟩⟩,
        ⟨⟨false,42791166224⟩,⟨false,42852162134⟩⟩, ⟨⟨true,4439369069⟩,⟨true,4430570371⟩⟩,
        ⟨⟨false,464418058⟩,⟨false,465600936⟩⟩, ⟨⟨true,49373496⟩,⟨true,49220331⟩⟩,
        ⟨⟨false,5267819⟩,⟨false,5287288⟩⟩, ⟨⟨true,571172⟩,⟨true,568653⟩⟩,
        ⟨⟨false,61806⟩,⟨false,62230⟩⟩, ⟨⟨true,6887⟩,⟨true,6703⟩⟩,
        ⟨⟨false,672⟩,⟨false,825⟩⟩, ⟨⟨true,163⟩,⟨true,17⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4856050791411⟩,⟨false,4857447997256⟩⟩, [
        ⟨⟨false,4833066182979⟩,⟨false,4834479505478⟩⟩,
        ⟨⟨true,464390293552⟩,⟨true,463978896197⟩⟩,
        ⟨⟨false,45799920247⟩,⟨false,45866939168⟩⟩, ⟨⟨true,4638483437⟩,⟨true,4629093204⟩⟩,
        ⟨⟨false,477203103⟩,⟨false,478438249⟩⟩, ⟨⟨true,50162790⟩,⟨true,50005309⟩⟩,
        ⟨⟨false,5311297⟩,⟨false,5331119⟩⟩, ⟨⟨true,573023⟩,⟨true,570442⟩⟩,
        ⟨⟨false,61773⟩,⟨false,62238⟩⟩, ⟨⟨true,6889⟩,⟨true,6662⟩⟩,
        ⟨⟨false,651⟩,⟨false,853⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4856050791411⟩,⟨false,4857447997256⟩⟩,
        ⟨⟨true,466713355573⟩,⟨true,466302165364⟩⟩,
        ⟨⟨false,46039436024⟩,⟨false,46106576619⟩⟩, ⟨⟨true,4663610813⟩,⟨true,4654193048⟩⟩,
        ⟨⟨false,479869231⟩,⟨false,481108861⟩⟩, ⟨⟨true,50449828⟩,⟨true,50291706⟩⟩,
        ⟨⟨false,5342349⟩,⟨false,5362263⟩⟩, ⟨⟨true,576432⟩,⟨true,573836⟩⟩,
        ⟨⟨false,62147⟩,⟨false,62622⟩⟩, ⟨⟨true,6936⟩,⟨true,6704⟩⟩,
        ⟨⟨false,656⟩,⟨false,857⟩⟩, ⟨⟨true,195⟩,⟨true,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5347552566028⟩,⟨false,5349037142392⟩⟩, [
        ⟨⟨false,5323856788958⟩,⟨false,5325358629326⟩⟩,
        ⟨⟨true,490725934473⟩,⟨true,490282117506⟩⟩,
        ⟨⟨false,47218409322⟩,⟨false,47288724419⟩⟩, ⟨⟨true,4715710371⟩,⟨true,4706054267⟩⟩,
        ⟨⟨false,481403117⟩,⟨false,482657720⟩⟩, ⟨⟨true,50394649⟩,⟨true,50235789⟩⟩,
        ⟨⟨false,5323997⟩,⟨false,5343942⟩⟩, ⟨⟨true,573756⟩,⟨true,571124⟩⟩,
        ⟨⟨false,61788⟩,⟨false,62301⟩⟩, ⟨⟨true,6921⟩,⟨true,6646⟩⟩,
        ⟨⟨false,635⟩,⟨false,885⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5347552566028⟩,⟨false,5349037142392⟩⟩,
        ⟨⟨true,493087563291⟩,⟨true,492643971612⟩⟩,
        ⟨⟨false,47460030813⟩,⟨false,47530469078⟩⟩, ⟨⟨true,4740953527⟩,⟨true,4731269678⟩⟩,
        ⟨⟨false,484075623⟩,⟨false,485334728⟩⟩, ⟨⟨true,50682041⟩,⟨true,50522538⟩⟩,
        ⟨⟨false,5355069⟩,⟨false,5375108⟩⟩, ⟨⟨true,577166⟩,⟨true,574518⟩⟩,
        ⟨⟨false,62162⟩,⟨false,62685⟩⟩, ⟨⟨true,6968⟩,⟨true,6688⟩⟩,
        ⟨⟨false,640⟩,⟨false,889⟩⟩, ⟨⟨true,227⟩,⟨false,15⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5693186758124⟩,⟨false,5694719684958⟩⟩, [
        ⟨⟨false,5669227176962⟩,⟨false,5670777970681⟩⟩,
        ⟨⟨true,504144964947⟩,⟨true,503679770670⟩⟩,
        ⟨⟨false,47744385303⟩,⟨false,47816338652⟩⟩, ⟨⟨true,4736693952⟩,⟨true,4726939679⟩⟩,
        ⟨⟨false,482241329⟩,⟨false,483501285⟩⟩, ⟨⟨true,50428915⟩,⟨true,50269753⟩⟩,
        ⟨⟨false,5325363⟩,⟨false,5345368⟩⟩, ⟨⟨true,573839⟩,⟨true,571157⟩⟩,
        ⟨⟨false,61772⟩,⟨false,62333⟩⟩, ⟨⟨true,6953⟩,⟨true,6630⟩⟩,
        ⟨⟨false,619⟩,⟨false,917⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5693186758124⟩,⟨false,5694719684958⟩⟩,
        ⟨⟨true,506517061792⟩,⟨true,506052099735⟩⟩,
        ⟨⟨false,47986427199⟩,⟨false,48058504140⟩⟩, ⟨⟨true,4761954200⟩,⟨true,4752172126⟩⟩,
        ⟨⟨false,484914529⟩,⟨false,486178993⟩⟩, ⟨⟨true,50716337⟩,⟨true,50556529⟩⟩,
        ⟨⟨false,5356436⟩,⟨false,5376535⟩⟩, ⟨⟨true,577249⟩,⟨true,574551⟩⟩,
        ⟨⟨false,62146⟩,⟨false,62717⟩⟩, ⟨⟨true,7000⟩,⟨true,6672⟩⟩,
        ⟨⟨false,624⟩,⟨false,921⟩⟩, ⟨⟨true,259⟩,⟨false,31⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5934226881699⟩,⟨false,5935784409813⟩⟩, [
        ⟨⟨false,5910195833214⟩,⟨false,5911771488795⟩⟩,
        ⟨⟨true,509923622773⟩,⟨true,509444242556⟩⟩,
        ⟨⟨false,47886684822⟩,⟨false,47959340092⟩⟩, ⟨⟨true,4740333352⟩,⟨true,4730551883⟩⟩,
        ⟨⟨false,482335250⟩,⟨false,483596202⟩⟩, ⟨⟨true,50431459⟩,⟨true,50272224⟩⟩,
        ⟨⟨false,5325406⟩,⟨false,5345460⟩⟩, ⟨⟨true,573871⟩,⟨true,571141⟩⟩,
        ⟨⟨false,61756⟩,⟨false,62365⟩⟩, ⟨⟨true,6985⟩,⟨true,6614⟩⟩,
        ⟨⟨false,603⟩,⟨false,949⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5934226881699⟩,⟨false,5935784409813⟩⟩,
        ⟨⟨true,512297532020⟩,⟨true,511818385631⟩⟩,
        ⟨⟨false,48128773888⟩,⟨false,48201552845⟩⟩, ⟨⟨true,4765594855⟩,⟨true,4755785583⟩⟩,
        ⟨⟨false,485008482⟩,⟨false,486273944⟩⟩, ⟨⟨true,50718883⟩,⟨true,50559001⟩⟩,
        ⟨⟨false,5356479⟩,⟨false,5376627⟩⟩, ⟨⟨true,577281⟩,⟨true,574535⟩⟩,
        ⟨⟨false,62130⟩,⟨false,62749⟩⟩, ⟨⟨true,7032⟩,⟨true,6656⟩⟩,
        ⟨⟨false,608⟩,⟨false,953⟩⟩, ⟨⟨true,291⟩,⟨false,47⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6100929728731⟩,⟨false,6102497973154⟩⟩, [
        ⟨⟨false,6076890337354⟩,⟨false,6078476770914⟩⟩,
        ⟨⟨true,511430690541⟩,⟨true,510941811614⟩⟩,
        ⟨⟨false,47903210380⟩,⟨false,47976061483⟩⟩, ⟨⟨true,4740538805⟩,⟨true,4730753756⟩⟩,
        ⟨⟨false,482337846⟩,⟨false,483598896⟩⟩, ⟨⟨true,50431522⟩,⟨true,50272239⟩⟩,
        ⟨⟨false,5325390⟩,⟨false,5345492⟩⟩, ⟨⟨true,573903⟩,⟨true,571125⟩⟩,
        ⟨⟨false,61740⟩,⟨false,62397⟩⟩, ⟨⟨true,7017⟩,⟨true,6598⟩⟩,
        ⟨⟨false,587⟩,⟨false,981⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6100929728731⟩,⟨false,6102497973154⟩⟩,
        ⟨⟨true,513804701610⟩,⟨true,513316056535⟩⟩,
        ⟨⟨false,48145300762⟩,⟨false,48218275561⟩⟩, ⟨⟨true,4765800324⟩,⟨true,4755987474⟩⟩,
        ⟨⟨false,485011078⟩,⟨false,486276638⟩⟩, ⟨⟨true,50718946⟩,⟨true,50559016⟩⟩,
        ⟨⟨false,5356463⟩,⟨false,5376659⟩⟩, ⟨⟨true,577313⟩,⟨true,574519⟩⟩,
        ⟨⟨false,62114⟩,⟨false,62781⟩⟩, ⟨⟨true,7064⟩,⟨true,6640⟩⟩,
        ⟨⟨false,592⟩,⟨false,985⟩⟩, ⟨⟨true,323⟩,⟨false,63⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6215262205768⟩,⟨false,6216837757392⟩⟩, [
        ⟨⟨false,6191219678252⟩,⟨false,6192813450015⟩⟩,
        ⟨⟨true,510748640649⟩,⟨true,510253319583⟩⟩,
        ⟨⟨false,47909408389⟩,⟨false,47982345718⟩⟩, ⟨⟨true,4740475231⟩,⟨true,4730688880⟩⟩,
        ⟨⟨false,482338528⟩,⟨false,483599636⟩⟩, ⟨⟨true,50431535⟩,⟨true,50272204⟩⟩,
        ⟨⟨false,5325374⟩,⟨false,5345524⟩⟩, ⟨⟨true,573920⟩,⟨true,571094⟩⟩,
        ⟨⟨false,61724⟩,⟨false,62429⟩⟩, ⟨⟨true,7034⟩,⟨true,6567⟩⟩,
        ⟨⟨false,571⟩,⟨false,1013⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6215262205768⟩,⟨false,6216837757392⟩⟩,
        ⟨⟨true,513122619460⟩,⟨true,512627532536⟩⟩,
        ⟨⟨false,48151499124⟩,⟨false,48224560150⟩⟩, ⟨⟨true,4765736745⟩,⟨true,4755922595⟩⟩,
        ⟨⟨false,485011760⟩,⟨false,486277378⟩⟩, ⟨⟨true,50718959⟩,⟨true,50558981⟩⟩,
        ⟨⟨false,5356447⟩,⟨false,5376691⟩⟩, ⟨⟨true,577330⟩,⟨true,574488⟩⟩,
        ⟨⟨false,62098⟩,⟨false,62813⟩⟩, ⟨⟨true,7081⟩,⟨true,6609⟩⟩,
        ⟨⟨false,576⟩,⟨false,1017⟩⟩, ⟨⟨true,340⟩,⟨false,94⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6293024310732⟩,⟨false,6294608113089⟩⟩, [
        ⟨⟨false,6268963754328⟩,⟨false,6270565862151⟩⟩,
        ⟨⟨true,509112980371⟩,⟨true,508613228345⟩⟩,
        ⟨⟨false,47945287158⟩,⟨false,48018402189⟩⟩, ⟨⟨true,4739658085⟩,⟨true,4729865545⟩⟩,
        ⟨⟨false,482357751⟩,⟨false,483619082⟩⟩, ⟨⟨true,50431093⟩,⟨true,50271711⟩⟩,
        ⟨⟨false,5325364⟩,⟨false,5345562⟩⟩, ⟨⟨true,573936⟩,⟨true,571062⟩⟩,
        ⟨⟨false,61708⟩,⟨false,62461⟩⟩, ⟨⟨true,7050⟩,⟨true,6535⟩⟩,
        ⟨⟨false,555⟩,⟨false,1045⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6293024310732⟩,⟨false,6294608113089⟩⟩,
        ⟨⟨true,511486548446⟩,⟨true,510987031681⟩⟩,
        ⟨⟨false,48187387564⟩,⟨false,48260626288⟩⟩, ⟨⟨true,4764919364⟩,⟨true,4755099024⟩⟩,
        ⟨⟨false,485030987⟩,⟨false,486296829⟩⟩, ⟨⟨true,50718517⟩,⟨true,50558488⟩⟩,
        ⟨⟨false,5356437⟩,⟨false,5376729⟩⟩, ⟨⟨true,577346⟩,⟨true,574456⟩⟩,
        ⟨⟨false,62082⟩,⟨false,62845⟩⟩, ⟨⟨true,7097⟩,⟨true,6577⟩⟩,
        ⟨⟨false,560⟩,⟨false,1049⟩⟩, ⟨⟨true,356⟩,⟨false,126⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6345474538328⟩,⟨false,6347066135005⟩⟩, [
        ⟨⟨false,6321379066043⟩,⟨false,6322989067090⟩⟩,
        ⟨⟨true,507216653956⟩,⟨true,506713819039⟩⟩,
        ⟨⟨false,48014889428⟩,⟨false,48088216626⟩⟩, ⟨⟨true,4737067391⟩,⟨true,4727263267⟩⟩,
        ⟨⟨false,482455458⟩,⟨false,483717413⟩⟩, ⟨⟨true,50427381⟩,⟨true,50267926⟩⟩,
        ⟨⟨false,5325485⟩,⟨false,5345731⟩⟩, ⟨⟨true,573952⟩,⟨true,571030⟩⟩,
        ⟨⟨false,61692⟩,⟨false,62493⟩⟩, ⟨⟨true,7066⟩,⟨true,6503⟩⟩,
        ⟨⟨false,539⟩,⟨false,1077⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6345474538328⟩,⟨false,6347066135005⟩⟩,
        ⟨⟨true,509588922415⟩,⟨true,509086324573⟩⟩,
        ⟨⟨false,48257038867⟩,⟨false,48330489745⟩⟩, ⟨⟨true,4762326798⟩,⟨true,4752494868⟩⟩,
        ⟨⟨false,485128766⟩,⟨false,486395235⟩⟩, ⟨⟨true,50714803⟩,⟨true,50554700⟩⟩,
        ⟨⟨false,5356558⟩,⟨false,5376898⟩⟩, ⟨⟨true,577362⟩,⟨true,574424⟩⟩,
        ⟨⟨false,62066⟩,⟨false,62877⟩⟩, ⟨⟨true,7113⟩,⟨true,6545⟩⟩,
        ⟨⟨false,544⟩,⟨false,1081⟩⟩, ⟨⟨true,372⟩,⟨false,158⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6380558426541⟩,⟨false,6382156738902⟩⟩, [
        ⟨⟨false,6356416234728⟩,⟨false,6358033042699⟩⟩,
        ⟨⟨true,505416287196⟩,⟨true,504911285861⟩⟩,
        ⟨⟨false,48108068718⟩,⟨false,48181605169⟩⟩, ⟨⟨true,4732210096⟩,⟨true,4722390280⟩⟩,
        ⟨⟨false,482710423⟩,⟨false,483973495⟩⟩, ⟨⟨true,50413928⟩,⟨true,50254355⟩⟩,
        ⟨⟨false,5326180⟩,⟨false,5346476⟩⟩, ⟨⟨true,573937⟩,⟨true,570967⟩⟩,
        ⟨⟨false,61676⟩,⟨false,62525⟩⟩, ⟨⟨true,7082⟩,⟨true,6471⟩⟩,
        ⟨⟨false,523⟩,⟨false,1109⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6380558426541⟩,⟨false,6382156738902⟩⟩,
        ⟨⟨true,507786120339⟩,⟨true,507281358197⟩⟩,
        ⟨⟨false,48350346005⟩,⟨false,48424006144⟩⟩, ⟨⟨true,4757462747⟩,⟨true,4747615116⟩⟩,
        ⟨⟨false,485384092⟩,⟨false,486651678⟩⟩, ⟨⟨true,50701330⟩,⟨true,50541109⟩⟩,
        ⟨⟨false,5357253⟩,⟨false,5377645⟩⟩, ⟨⟨true,577347⟩,⟨true,574361⟩⟩,
        ⟨⟨false,62050⟩,⟨false,62909⟩⟩, ⟨⟨true,7129⟩,⟨true,6513⟩⟩,
        ⟨⟨false,528⟩,⟨false,1113⟩⟩, ⟨⟨true,388⟩,⟨false,190⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6403831247679⟩,⟨false,6405435018530⟩⟩, [
        ⟨⟨false,6379637106389⟩,⟨false,6381259447557⟩⟩,
        ⟨⟨true,503868495820⟩,⟨true,503361960547⟩⟩,
        ⟨⟨false,48211681248⟩,⟨false,48285405400⟩⟩, ⟨⟨true,4725243931⟩,⟨true,4715406015⟩⟩,
        ⟨⟨false,483180774⟩,⟨false,484445461⟩⟩, ⟨⟨true,50382057⟩,⟨true,50222307⟩⟩,
        ⟨⟨false,5328328⟩,⟨false,5348684⟩⟩, ⟨⟨true,573814⟩,⟨true,570794⟩⟩,
        ⟨⟨false,61662⟩,⟨false,62559⟩⟩, ⟨⟨true,7098⟩,⟨true,6439⟩⟩,
        ⟨⟨false,507⟩,⟨false,1141⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6403831247679⟩,⟨false,6405435018530⟩⟩,
        ⟨⟨true,506234836343⟩,⟨true,505728542296⟩⟩,
        ⟨⟨false,48454194367⟩,⟨false,48528042251⟩⟩, ⟨⟨true,4750480591⟩,⟨true,4740614843⟩⟩,
        ⟨⟨false,485855532⟩,⟨false,487124736⟩⟩, ⟨⟨true,50669385⟩,⟨true,50508984⟩⟩,
        ⟨⟨false,5359403⟩,⟨false,5379856⟩⟩, ⟨⟨true,577223⟩,⟨true,574186⟩⟩,
        ⟨⟨false,62036⟩,⟨false,62943⟩⟩, ⟨⟨true,7145⟩,⟨true,6481⟩⟩,
        ⟨⟨false,512⟩,⟨false,1145⟩⟩, ⟨⟨true,404⟩,⟨false,222⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6419141111083⟩,⟨false,6420749137790⟩⟩, [
        ⟨⟨false,6394895381737⟩,⟨false,6396522035136⟩⟩,
        ⟨⟨true,502617472138⟩,⟨true,502109834757⟩⟩,
        ⟨⟨false,48314545536⟩,⟨false,48388428963⟩⟩, ⟨⟨true,4716761509⟩,⟨true,4706904913⟩⟩,
        ⟨⟨false,483882261⟩,⟨false,485148961⟩⟩, ⟨⟨true,50323899⟩,⟨true,50163902⟩⟩,
        ⟨⟨false,5333141⟩,⟨false,5353566⟩⟩, ⟨⟨true,573435⟩,⟨true,570365⟩⟩,
        ⟨⟨false,61672⟩,⟨false,62617⟩⟩, ⟨⟨true,7114⟩,⟨true,6407⟩⟩,
        ⟨⟨false,491⟩,⟨false,1173⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6419141111083⟩,⟨false,6420749137790⟩⟩,
        ⟨⟨true,504979558540⟩,⟨true,504472164280⟩⟩,
        ⟨⟨false,48557410467⟩,⟨false,48631417709⟩⟩, ⟨⟨true,4741968989⟩,⟨true,4732084539⟩⟩,
        ⟨⟨false,486559447⟩,⟨false,487830668⟩⟩, ⟨⟨true,50611027⟩,⟨true,50450376⟩⟩,
        ⟨⟨false,5364234⟩,⟨false,5384757⟩⟩, ⟨⟨true,576842⟩,⟨true,573755⟩⟩,
        ⟨⟨false,62046⟩,⟨false,63001⟩⟩, ⟨⟨true,7161⟩,⟨true,6449⟩⟩,
        ⟨⟨false,496⟩,⟨false,1177⟩⟩, ⟨⟨true,420⟩,⟨false,254⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6429129019923⟩,⟨false,6430740260058⟩⟩, [
        ⟨⟨false,6404835888877⟩,⟨false,6406465795513⟩⟩,
        ⟨⟨true,501649391963⟩,⟨true,501140949908⟩⟩,
        ⟨⟨false,48409017041⟩,⟨false,48483030747⟩⟩, ⟨⟨true,4707523373⟩,⟨true,4697648855⟩⟩,
        ⟨⟨false,484787500⟩,⟨false,486056465⟩⟩, ⟨⟨true,50235033⟩,⟨true,50074722⟩⟩,
        ⟨⟨false,5341862⟩,⟨false,5362367⟩⟩, ⟨⟨true,572597⟩,⟨true,569473⟩⟩,
        ⟨⟨false,61733⟩,⟨false,62726⟩⟩, ⟨⟨true,7130⟩,⟨true,6375⟩⟩,
        ⟨⟨false,475⟩,⟨false,1205⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6429129019923⟩,⟨false,6430740260058⟩⟩,
        ⟨⟨true,504006842965⟩,⟨true,503498645445⟩⟩,
        ⟨⟨false,48652336190⟩,⟨false,48726473841⟩⟩, ⟨⟨true,4732686252⟩,⟨true,4722783845⟩⟩,
        ⟨⟨false,487469074⟩,⟨false,488742565⟩⟩, ⟨⟨true,50521729⟩,⟨true,50360762⟩⟩,
        ⟨⟨false,5372998⟩,⟨false,5393600⟩⟩, ⟨⟨true,575997⟩,⟨true,572859⟩⟩,
        ⟨⟨false,62107⟩,⟨false,63110⟩⟩, ⟨⟨true,7177⟩,⟨true,6417⟩⟩,
        ⟨⟨false,480⟩,⟨false,1209⟩⟩, ⟨⟨true,436⟩,⟨false,286⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6435590898497⟩,⟨false,6437204502350⟩⟩, [
        ⟨⟨false,6411256650784⟩,⟨false,6412888947570⟩⟩,
        ⟨⟨true,500924824635⟩,⟨true,500415797448⟩⟩,
        ⟨⟨false,48490908534⟩,⟨false,48565025907⟩⟩, ⟨⟨true,4698253676⟩,⟨true,4688362871⟩⟩,
        ⟨⟨false,485838402⟩,⟨false,487109750⟩⟩, ⟨⟨true,50115724⟩,⟨true,49955047⟩⟩,
        ⟨⟨false,5355410⟩,⟨false,5376003⟩⟩, ⟨⟨true,571076⟩,⟨true,567899⟩⟩,
        ⟨⟨false,61887⟩,⟨false,62928⟩⟩, ⟨⟨true,7134⟩,⟨true,6331⟩⟩,
        ⟨⟨false,459⟩,⟨false,1237⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6435590898497⟩,⟨false,6437204502350⟩⟩,
        ⟨⟨true,503277621314⟩,⟨true,502768839527⟩⟩,
        ⟨⟨false,48734755343⟩,⟨false,48808996835⟩⟩, ⟨⟨true,4723356640⟩,⟨true,4713437898⟩⟩,
        ⟨⟨false,488526789⟩,⟨false,489802672⟩⟩, ⟨⟨true,50401645⟩,⟨true,50240312⟩⟩,
        ⟨⟨false,5386632⟩,⟨false,5407325⟩⟩, ⟨⟨true,574463⟩,⟨true,571273⟩⟩,
        ⟨⟨false,62261⟩,⟨false,63312⟩⟩, ⟨⟨true,7181⟩,⟨true,6373⟩⟩,
        ⟨⟨false,464⟩,⟨false,1241⟩⟩, ⟨⟨true,452⟩,⟨false,318⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5061217848457⟩,⟨false,5067312318391⟩⟩, [
        ⟨⟨false,5031556513075⟩,⟨false,5037656057825⟩⟩,
        ⟨⟨true,545845925586⟩,⟨true,544764195775⟩⟩,
        ⟨⟨false,59060885834⟩,⟨false,59224467657⟩⟩, ⟨⟨true,6434518290⟩,⟨true,6411664060⟩⟩,
        ⟨⟨false,696970366⟩,⟨false,700016208⟩⟩, ⟨⟨true,76255294⟩,⟨true,75861792⟩⟩,
        ⟨⟨false,8267766⟩,⟨false,8317530⟩⟩, ⟨⟨true,908400⟩,⟨true,902184⟩⟩,
        ⟨⟨false,98552⟩,⟨false,99352⟩⟩, ⟨⟨true,10897⟩,⟨true,10763⟩⟩,
        ⟨⟨false,1156⟩,⟨false,1218⟩⟩, ⟨⟨true,157⟩,⟨true,104⟩⟩], [
        ⟨⟨false,5061217848457⟩,⟨false,5067312318391⟩⟩,
        ⟨⟨true,549067994299⟩,⟨true,547984261741⟩⟩,
        ⟨⟨false,59410920954⟩,⟨false,59575001767⟩⟩, ⟨⟨true,6472703529⟩,⟨true,6449763952⟩⟩,
        ⟨⟨false,701122708⟩,⟨false,704181273⟩⟩, ⟨⟨true,76710180⟩,⟨true,76314910⟩⟩,
        ⟨⟨false,8317271⟩,⟨false,8367272⟩⟩, ⟨⟨true,913848⟩,⟨true,907599⟩⟩,
        ⟨⟨false,99146⟩,⟨false,99950⟩⟩, ⟨⟨true,10963⟩,⟨true,10826⟩⟩,
        ⟨⟨false,1164⟩,⟨false,1224⟩⟩, ⟨⟨true,159⟩,⟨true,104⟩⟩, ⟨⟨true,12⟩,⟨false,41⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8280922507701⟩,⟨false,8290415001000⟩⟩, [
        ⟨⟨false,8236916202230⟩,⟨false,8246419895401⟩⟩,
        ⟨⟨true,848820404491⟩,⟨true,847162821492⟩⟩,
        ⟨⟨false,87640876732⟩,⟨false,87883348496⟩⟩, ⟨⟨true,9150255861⟩,⟨true,9117578360⟩⟩,
        ⟨⟨false,953610529⟩,⟨false,957814965⟩⟩, ⟨⟨true,100769970⟩,⟨true,100244460⟩⟩,
        ⟨⟨false,10588191⟩,⟨false,10652670⟩⟩, ⟨⟨true,1131220⟩,⟨true,1123363⟩⟩,
        ⟨⟨false,119654⟩,⟨false,120662⟩⟩, ⟨⟨true,12961⟩,⟨true,12757⟩⟩,
        ⟨⟨false,1323⟩,⟨false,1439⟩⟩, ⟨⟨true,201⟩,⟨true,97⟩⟩], [
        ⟨⟨false,8280922507701⟩,⟨false,8290415001000⟩⟩,
        ⟨⟨true,853401244752⟩,⟨true,851741059407⟩⟩,
        ⟨⟨false,88119727482⟩,⟨false,88362868738⟩⟩, ⟨⟨true,9200706774⟩,⟨true,9167916764⟩⟩,
        ⟨⟨false,958927591⟩,⟨false,963148393⟩⟩, ⟨⟨true,101336336⟩,⟨true,100808605⟩⟩,
        ⟨⟨false,10648296⟩,⟨false,10713066⟩⟩, ⟨⟨true,1137684⟩,⟨true,1129791⟩⟩,
        ⟨⟨false,120346⟩,⟨false,121357⟩⟩, ⟨⟨true,13035⟩,⟨true,12831⟩⟩,
        ⟨⟨false,1333⟩,⟨false,1447⟩⟩, ⟨⟨true,203⟩,⟨true,97⟩⟩, ⟨⟨true,28⟩,⟨false,73⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10312126115985⟩,⟨false,10323460268971⟩⟩, [
        ⟨⟨false,10261548262059⟩,⟨false,10272898367367⟩⟩,
        ⟨⟨true,1011766267038⟩,⟨true,1009807880031⟩⟩,
        ⟨⟨false,100739387936⟩,⟨false,101018606427⟩⟩,
        ⟨⟨true,10211733331⟩,⟨true,10175058439⟩⟩, ⟨⟨false,1039190416⟩,⟨false,1043803418⟩⟩,
        ⟨⟨true,107752379⟩,⟨true,107186662⟩⟩, ⟨⟨false,11152628⟩,⟨false,11220988⟩⟩,
        ⟨⟨true,1177596⟩,⟨true,1169345⟩⟩, ⟨⟨false,123386⟩,⟨false,124474⟩⟩,
        ⟨⟨true,13298⟩,⟨true,13038⟩⟩, ⟨⟨false,1323⟩,⟨false,1488⟩⟩, ⟨⟨true,233⟩,⟨true,81⟩⟩], [
        ⟨⟨false,10312126115985⟩,⟨false,10323460268971⟩⟩,
        ⟨⟨true,1016877783656⟩,⟨true,1014916661254⟩⟩,
        ⟨⟨false,101261174866⟩,⟨false,101541116213⟩⟩,
        ⟨⟨true,10265675091⟩,⟨true,10228879840⟩⟩, ⟨⟨false,1044790673⟩,⟨false,1049420970⟩⟩,
        ⟨⟨true,108341921⟩,⟨true,107773885⟩⟩, ⟨⟨false,11214615⟩,⟨false,11283279⟩⟩,
        ⟨⟨true,1184216⟩,⟨true,1175928⟩⟩, ⟨⟨false,124093⟩,⟨false,125182⟩⟩,
        ⟨⟨true,13372⟩,⟨true,13113⟩⟩, ⟨⟨false,1333⟩,⟨false,1496⟩⟩, ⟨⟨true,235⟩,⟨true,81⟩⟩,
        ⟨⟨true,44⟩,⟨false,105⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11582897129082⟩,⟨false,11595194592812⟩⟩, [
        ⟨⟨false,11529518020798⟩,⟨false,11541834492178⟩⟩,
        ⟨⟨true,1095916743740⟩,⟨true,1093803714128⟩⟩,
        ⟨⟨false,106324356833⟩,⟨false,106620029919⟩⟩,
        ⟨⟨true,10585956752⟩,⟨true,10547761987⟩⟩, ⟨⟨false,1064150476⟩,⟨false,1068894211⟩⟩,
        ⟨⟨true,109440513⟩,⟨true,108863993⟩⟩, ⟨⟨false,11265707⟩,⟨false,11334963⟩⟩,
        ⟨⟨true,1185333⟩,⟨true,1176974⟩⟩, ⟨⟨false,123882⟩,⟨false,125022⟩⟩,
        ⟨⟨true,13358⟩,⟨true,13048⟩⟩, ⟨⟨false,1307⟩,⟨false,1520⟩⟩, ⟨⟨true,265⟩,⟨true,65⟩⟩], [
        ⟨⟨false,11582897129082⟩,⟨false,11595194592812⟩⟩,
        ⟨⟨true,1101215206231⟩,⟨true,1099099433327⟩⟩,
        ⟨⟨false,106858663128⟩,⟨false,107155074100⟩⟩,
        ⟨⟨true,10640741839⟩,⟨true,10602424708⟩⟩, ⟨⟨false,1069807458⟩,⟨false,1074568697⟩⟩,
        ⟨⟨true,110033909⟩,⟨true,109455054⟩⟩, ⟨⟨false,11327955⟩,⟨false,11397517⟩⟩,
        ⟨⟨true,1191971⟩,⟨true,1183575⟩⟩, ⟨⟨false,124589⟩,⟨false,125731⟩⟩,
        ⟨⟨true,13432⟩,⟨true,13123⟩⟩, ⟨⟨false,1317⟩,⟨false,1528⟩⟩, ⟨⟨true,267⟩,⟨true,65⟩⟩,
        ⟨⟨true,60⟩,⟨false,137⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12371316990934⟩,⟨false,12384094987191⟩⟩, [
        ⟨⟨false,12316860451951⟩,⟨false,12329659151249⟩⟩,
        ⟨⟨true,1136996398771⟩,⟨true,1134805010205⟩⟩,
        ⟨⟨false,108472528388⟩,⟨false,108775182473⟩⟩,
        ⟨⟨true,10699693541⟩,⟨true,10660974721⟩⟩, ⟨⟨false,1070150861⟩,⟨false,1074930920⟩⟩,
        ⟨⟨true,109762683⟩,⟨true,109183733⟩⟩, ⟨⟨false,11282819⟩,⟨false,11352260⟩⟩,
        ⟨⟨true,1186287⟩,⟨true,1177871⟩⟩, ⟨⟨false,123907⟩,⟨false,125096⟩⟩,
        ⟨⟨true,13390⟩,⟨true,13032⟩⟩, ⟨⟨false,1291⟩,⟨false,1552⟩⟩, ⟨⟨true,297⟩,⟨true,49⟩⟩], [
        ⟨⟨false,12371316990934⟩,⟨false,12384094987191⟩⟩,
        ⟨⟨true,1142351633336⟩,⟨true,1140157512135⟩⟩,
        ⟨⟨false,109009844234⟩,⟨false,109313239931⟩⟩,
        ⟨⟨true,10754639441⟩,⟨true,10715797816⟩⟩, ⟨⟨false,1075816434⟩,⟨false,1080614033⟩⟩,
        ⟨⟨true,110356544⟩,⟨true,109775256⟩⟩, ⟨⟨false,11345090⟩,⟨false,11414842⟩⟩,
        ⟨⟨true,1192928⟩,⟨true,1184474⟩⟩, ⟨⟨false,124615⟩,⟨false,125805⟩⟩,
        ⟨⟨true,13464⟩,⟨true,13107⟩⟩, ⟨⟨false,1301⟩,⟨false,1560⟩⟩, ⟨⟨true,299⟩,⟨true,49⟩⟩,
        ⟨⟨true,76⟩,⟨false,169⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12856409120449⟩,⟨false,12869410740171⟩⟩, [
        ⟨⟨false,12801600510108⟩,⟨false,12814623639736⟩⟩,
        ⟨⟨true,1155372071646⟩,⟨true,1153141293527⟩⟩,
        ⟨⟨false,109174229841⟩,⟨false,109479620737⟩⟩,
        ⟨⟨true,10726998697⟩,⟨true,10688124561⟩⟩, ⟨⟨false,1071212178⟩,⟨false,1076000346⟩⟩,
        ⟨⟨true,109804986⟩,⟨true,109225604⟩⟩, ⟨⟨false,11284464⟩,⟨false,11353971⟩⟩,
        ⟨⟨true,1186379⟩,⟨true,1177914⟩⟩, ⟨⟨false,123891⟩,⟨false,125128⟩⟩,
        ⟨⟨true,13422⟩,⟨true,13016⟩⟩, ⟨⟨false,1275⟩,⟨false,1584⟩⟩, ⟨⟨true,329⟩,⟨true,33⟩⟩], [
        ⟨⟨false,12856409120449⟩,⟨false,12869410740171⟩⟩,
        ⟨⟨true,1160740922154⟩,⟨true,1158507417456⟩⟩,
        ⟨⟨false,109712078189⟩,⟨false,110018211479⟩⟩,
        ⟨⟨true,10781965686⟩,⟨true,10742968672⟩⟩, ⟨⟨false,1076878585⟩,⟨false,1081684299⟩⟩,
        ⟨⟨true,110398880⟩,⟨true,109817161⟩⟩, ⟨⟨false,11346736⟩,⟨false,11416554⟩⟩,
        ⟨⟨true,1193020⟩,⟨true,1184517⟩⟩, ⟨⟨false,124599⟩,⟨false,125837⟩⟩,
        ⟨⟨true,13496⟩,⟨true,13091⟩⟩, ⟨⟨false,1285⟩,⟨false,1592⟩⟩, ⟨⟨true,331⟩,⟨true,33⟩⟩,
        ⟨⟨true,92⟩,⟨false,201⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13152392493093⟩,⟨false,13165486626276⟩⟩, [
        ⟨⟨false,13097499288032⟩,⟨false,13110615237000⟩⟩,
        ⟨⟨true,1162345317591⟩,⟨true,1160094655973⟩⟩,
        ⟨⟨false,109342621454⟩,⟨false,109648942828⟩⟩,
        ⟨⟨true,10731221630⟩,⟨true,10692312648⟩⟩, ⟨⟨false,1071318749⟩,⟨false,1076108143⟩⟩,
        ⟨⟨true,109807810⟩,⟨true,109228351⟩⟩, ⟨⟨false,11284514⟩,⟨false,11354070⟩⟩,
        ⟨⟨true,1186411⟩,⟨true,1177898⟩⟩, ⟨⟨false,123875⟩,⟨false,125160⟩⟩,
        ⟨⟨true,13454⟩,⟨true,13000⟩⟩, ⟨⟨false,1259⟩,⟨false,1616⟩⟩, ⟨⟨true,361⟩,⟨true,17⟩⟩], [
        ⟨⟨false,13152392493093⟩,⟨false,13165486626276⟩⟩,
        ⟨⟨true,1167716270465⟩,⟨true,1165462883718⟩⟩,
        ⟨⟨false,109880523343⟩,⟨false,110187587233⟩⟩,
        ⟨⟨true,10786190018⟩,⟨true,10747158148⟩⟩, ⟨⟨false,1076985192⟩,⟨false,1081792134⟩⟩,
        ⟨⟨true,110401706⟩,⟨true,109819909⟩⟩, ⟨⟨false,11346786⟩,⟨false,11416653⟩⟩,
        ⟨⟨true,1193052⟩,⟨true,1184501⟩⟩, ⟨⟨false,124583⟩,⟨false,125869⟩⟩,
        ⟨⟨true,13528⟩,⟨true,13075⟩⟩, ⟨⟨false,1269⟩,⟨false,1624⟩⟩, ⟨⟨true,363⟩,⟨true,17⟩⟩,
        ⟨⟨true,108⟩,⟨false,233⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13331488875617⟩,⟨false,13344612416782⟩⟩, [
        ⟨⟨false,13276586655941⟩,⟨false,13289732076091⟩⟩,
        ⟨⟨true,1163983883375⟩,⟨true,1161722948474⟩⟩,
        ⟨⟨false,109360480441⟩,⟨false,109667014578⟩⟩,
        ⟨⟨true,10731441108⟩,⟨true,10692528270⟩⟩, ⟨⟨false,1071321483⟩,⟨false,1076110979⟩⟩,
        ⟨⟨true,109807874⟩,⟨true,109228366⟩⟩, ⟨⟨false,11284498⟩,⟨false,11354102⟩⟩,
        ⟨⟨true,1186443⟩,⟨true,1177882⟩⟩, ⟨⟨false,123859⟩,⟨false,125192⟩⟩,
        ⟨⟨true,13486⟩,⟨true,12984⟩⟩, ⟨⟨false,1243⟩,⟨false,1648⟩⟩, ⟨⟨true,393⟩,⟨true,1⟩⟩], [
        ⟨⟨false,13331488875617⟩,⟨false,13344612416782⟩⟩,
        ⟨⟨true,1169354945028⟩,⟨true,1167091284999⟩⟩,
        ⟨⟨false,109898383720⟩,⟨false,110205660378⟩⟩,
        ⟨⟨true,10786409514⟩,⟨true,10747373787⟩⟩, ⟨⟨false,1076987926⟩,⟨false,1081794971⟩⟩,
        ⟨⟨true,110401770⟩,⟨true,109819924⟩⟩, ⟨⟨false,11346770⟩,⟨false,11416685⟩⟩,
        ⟨⟨true,1193084⟩,⟨true,1184485⟩⟩, ⟨⟨false,124567⟩,⟨false,125901⟩⟩,
        ⟨⟨true,13560⟩,⟨true,13059⟩⟩, ⟨⟨false,1253⟩,⟨false,1656⟩⟩, ⟨⟨true,395⟩,⟨true,1⟩⟩,
        ⟨⟨true,124⟩,⟨false,265⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13438950288433⟩,⟨false,13452090474880⟩⟩, [
        ⟨⟨false,13384045577588⟩,⟨false,13397207668818⟩⟩,
        ⟨⟨true,1163410041238⟩,⟨true,1161143135067⟩⟩,
        ⟨⟨false,109365401016⟩,⟨false,109672006879⟩⟩,
        ⟨⟨true,10731393639⟩,⟨true,10692479785⟩⟩, ⟨⟨false,1071321958⟩,⟨false,1076111509⟩⟩,
        ⟨⟨true,109807889⟩,⟨true,109228333⟩⟩, ⟨⟨false,11284482⟩,⟨false,11354134⟩⟩,
        ⟨⟨true,1186460⟩,⟨true,1177851⟩⟩, ⟨⟨false,123843⟩,⟨false,125224⟩⟩,
        ⟨⟨true,13503⟩,⟨true,12953⟩⟩, ⟨⟨false,1227⟩,⟨false,1680⟩⟩, ⟨⟨true,410⟩,⟨false,30⟩⟩], [
        ⟨⟨false,13438950288433⟩,⟨false,13452090474880⟩⟩,
        ⟨⟨true,1168781078793⟩,⟨true,1166511447712⟩⟩,
        ⟨⟨false,109903304545⟩,⟨false,110210652930⟩⟩,
        ⟨⟨true,10786362043⟩,⟨true,10747325298⟩⟩, ⟨⟨false,1076988401⟩,⟨false,1081795501⟩⟩,
        ⟨⟨true,110401785⟩,⟨true,109819891⟩⟩, ⟨⟨false,11346754⟩,⟨false,11416717⟩⟩,
        ⟨⟨true,1193101⟩,⟨true,1184454⟩⟩, ⟨⟨false,124551⟩,⟨false,125933⟩⟩,
        ⟨⟨true,13577⟩,⟨true,13028⟩⟩, ⟨⟨false,1237⟩,⟨false,1688⟩⟩, ⟨⟨true,412⟩,⟨false,30⟩⟩,
        ⟨⟨true,140⟩,⟨false,297⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13502888182886⟩,⟨false,13516048388531⟩⟩, [
        ⟨⟨false,13447970175798⟩,⟨false,13461152353968⟩⟩,
        ⟨⟨true,1162137619433⟩,⟨true,1159866709538⟩⟩,
        ⟨⟨false,109391848153⟩,⟨false,109698602830⟩⟩,
        ⟨⟨true,10730821938⟩,⟨true,10691903291⟩⟩, ⟨⟨false,1071334732⟩,⟨false,1076124463⟩⟩,
        ⟨⟨true,109807618⟩,⟨true,109228009⟩⟩, ⟨⟨false,11284468⟩,⟨false,11354168⟩⟩,
        ⟨⟨true,1186476⟩,⟨true,1177819⟩⟩, ⟨⟨false,123827⟩,⟨false,125256⟩⟩,
        ⟨⟨true,13519⟩,⟨true,12921⟩⟩, ⟨⟨false,1211⟩,⟨false,1712⟩⟩, ⟨⟨true,426⟩,⟨false,62⟩⟩], [
        ⟨⟨false,13502888182886⟩,⟨false,13516048388531⟩⟩,
        ⟨⟨true,1167508369521⟩,⟨true,1165234735485⟩⟩,
        ⟨⟨false,109929758118⟩,⟨false,110237255315⟩⟩,
        ⟨⟨true,10785790196⟩,⟨true,10746748657⟩⟩, ⟨⟨false,1077001182⟩,⟨false,1081808457⟩⟩,
        ⟨⟨true,110401514⟩,⟨true,109819567⟩⟩, ⟨⟨false,11346740⟩,⟨false,11416751⟩⟩,
        ⟨⟨true,1193117⟩,⟨true,1184422⟩⟩, ⟨⟨false,124535⟩,⟨false,125965⟩⟩,
        ⟨⟨true,13593⟩,⟨true,12996⟩⟩, ⟨⟨false,1221⟩,⟨false,1720⟩⟩, ⟨⟨true,428⟩,⟨false,62⟩⟩,
        ⟨⟨true,156⟩,⟨false,329⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13540614080042⟩,⟨false,13553792233797⟩⟩, [
        ⟨⟨false,13485673154465⟩,⟨false,13498873350449⟩⟩,
        ⟨⟨true,1160835066369⟩,⟨true,1158561355039⟩⟩,
        ⟨⟨false,109437512840⟩,⟨false,109744443356⟩⟩,
        ⟨⟨true,10729197801⟩,⟨true,10690270288⟩⟩, ⟨⟨false,1071393281⟩,⟨false,1076183465⟩⟩,
        ⟨⟨true,109805503⟩,⟨true,109225825⟩⟩, ⟨⟨false,11284524⟩,⟨false,11354273⟩⟩,
        ⟨⟨true,1186492⟩,⟨true,1177787⟩⟩, ⟨⟨false,123811⟩,⟨false,125288⟩⟩,
        ⟨⟨true,13535⟩,⟨true,12889⟩⟩, ⟨⟨false,1195⟩,⟨false,1744⟩⟩, ⟨⟨true,442⟩,⟨false,94⟩⟩], [
        ⟨⟨false,13540614080042⟩,⟨false,13553792233797⟩⟩,
        ⟨⟨true,1166205001387⟩,⟨true,1163928566954⟩⟩,
        ⟨⟨false,109975452200⟩,⟨false,110283125240⟩⟩,
        ⟨⟨true,10784164987⟩,⟨true,10745114578⟩⟩, ⟨⟨false,1077059772⟩,⟨false,1081867503⟩⟩,
        ⟨⟨true,110399397⟩,⟨true,109817382⟩⟩, ⟨⟨false,11346796⟩,⟨false,11416856⟩⟩,
        ⟨⟨true,1193133⟩,⟨true,1184390⟩⟩, ⟨⟨false,124519⟩,⟨false,125997⟩⟩,
        ⟨⟨true,13609⟩,⟨true,12964⟩⟩, ⟨⟨false,1205⟩,⟨false,1752⟩⟩, ⟨⟨true,444⟩,⟨false,94⟩⟩,
        ⟨⟨true,172⟩,⟨false,361⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13562688854916⟩,⟨false,13575881199161⟩⟩, [
        ⟨⟨false,13507720889192⟩,⟨false,13520935330502⟩⟩,
        ⟨⟨true,1159748826025⟩,⟨true,1157473112212⟩⟩,
        ⟨⟨false,109491419228⟩,⟨false,109798519906⟩⟩,
        ⟨⟨true,10726503007⟩,⟨true,10687563592⟩⟩, ⟨⟨false,1071528947⟩,⟨false,1076319934⟩⟩,
        ⟨⟨true,109798645⟩,⟨true,109218876⟩⟩, ⟨⟨false,11284852⟩,⟨false,11354651⟩⟩,
        ⟨⟨true,1186498⟩,⟨true,1177745⟩⟩, ⟨⟨false,123795⟩,⟨false,125320⟩⟩,
        ⟨⟨true,13551⟩,⟨true,12857⟩⟩, ⟨⟨false,1179⟩,⟨false,1776⟩⟩, ⟨⟨true,458⟩,⟨false,126⟩⟩], [
        ⟨⟨false,13562688854916⟩,⟨false,13575881199161⟩⟩,
        ⟨⟨true,1165117409359⟩,⟨true,1162838973345⟩⟩,
        ⟨⟨false,110029426649⟩,⟨false,110337269884⟩⟩,
        ⟨⟨true,10781466744⟩,⟨true,10742404427⟩⟩, ⟨⟨false,1077195614⟩,⟨false,1082004149⟩⟩,
        ⟨⟨true,110392532⟩,⟨true,109810420⟩⟩, ⟨⟨false,11347124⟩,⟨false,11417234⟩⟩,
        ⟨⟨true,1193139⟩,⟨true,1184348⟩⟩, ⟨⟨false,124503⟩,⟨false,126029⟩⟩,
        ⟨⟨true,13625⟩,⟨true,12932⟩⟩, ⟨⟨false,1189⟩,⟨false,1784⟩⟩, ⟨⟨true,460⟩,⟨false,126⟩⟩,
        ⟨⟨true,188⟩,⟨false,393⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13575498244939⟩,⟨false,13588701020736⟩⟩, [
        ⟨⟨false,13520503850728⟩,⟨false,13533728760061⟩⟩,
        ⟨⟨true,1158929906670⟩,⟨true,1156652734730⟩⟩,
        ⟨⟨false,109544109465⟩,⟨false,109851359905⟩⟩,
        ⟨⟨true,10723097980⟩,⟨true,10684145286⟩⟩, ⟨⟨false,1071749939⟩,⟨false,1076542046⟩⟩,
        ⟨⟨true,109784262⟩,⟨true,109204359⟩⟩, ⟨⟨false,11285770⟩,⟨false,11355625⟩⟩,
        ⟨⟨true,1186461⟩,⟨true,1177659⟩⟩, ⟨⟨false,123779⟩,⟨false,125352⟩⟩,
        ⟨⟨true,13567⟩,⟨true,12825⟩⟩, ⟨⟨false,1163⟩,⟨false,1808⟩⟩, ⟨⟨true,474⟩,⟨false,158⟩⟩], [
        ⟨⟨false,13575498244939⟩,⟨false,13588701020736⟩⟩,
        ⟨⟨true,1164296782067⟩,⟨true,1162016888523⟩⟩,
        ⟨⟨false,110082227734⟩,⟨false,110390220821⟩⟩,
        ⟨⟨true,10778054494⟩,⟨true,10738978881⟩⟩, ⟨⟨false,1077417080⟩,⟨false,1082226736⟩⟩,
        ⟨⟨true,110378120⟩,⟨true,109795871⟩⟩, ⟨⟨false,11348044⟩,⟨false,11418211⟩⟩,
        ⟨⟨true,1193101⟩,⟨true,1184262⟩⟩, ⟨⟨false,124487⟩,⟨false,126061⟩⟩,
        ⟨⟨true,13641⟩,⟨true,12900⟩⟩, ⟨⟨false,1173⟩,⟨false,1816⟩⟩, ⟨⟨true,476⟩,⟨false,158⟩⟩,
        ⟨⟨true,204⟩,⟨false,425⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13582869408934⟩,⟨false,13596079484716⟩⟩, [
        ⟨⟨false,13527851979029⟩,⟨false,13541084209052⟩⟩,
        ⟨⟨true,1158349887678⟩,⟨true,1156071656970⟩⟩,
        ⟨⟨false,109590025253⟩,⟨false,109897399944⟩⟩,
        ⟨⟨true,10719452625⟩,⟨true,10680486693⟩⟩, ⟨⟨false,1072040186⟩,⟨false,1076833636⟩⟩,
        ⟨⟨true,109761107⟩,⟨true,109181032⟩⟩, ⟨⟨false,11287602⟩,⟨false,11357518⟩⟩,
        ⟨⟨true,1186337⟩,⟨true,1177485⟩⟩, ⟨⟨false,123765⟩,⟨false,125387⟩⟩,
        ⟨⟨true,13583⟩,⟨true,12793⟩⟩, ⟨⟨false,1147⟩,⟨false,1840⟩⟩, ⟨⟨true,490⟩,⟨false,190⟩⟩], [
        ⟨⟨false,13582869408934⟩,⟨false,13596079484716⟩⟩,
        ⟨⟨true,1163714934157⟩,⟨true,1161433981895⟩⟩,
        ⟨⟨false,110128289144⟩,⟨false,110436406620⟩⟩,
        ⟨⟨true,10774397511⟩,⟨true,10735308637⟩⟩, ⟨⟨false,1077708259⟩,⟨false,1082519261⟩⟩,
        ⟨⟨true,110354888⟩,⟨true,109772468⟩⟩, ⟨⟨false,11349881⟩,⟨false,11420108⟩⟩,
        ⟨⟨true,1192975⟩,⟨true,1184088⟩⟩, ⟨⟨false,124473⟩,⟨false,126096⟩⟩,
        ⟨⟨true,13657⟩,⟨true,12868⟩⟩, ⟨⟨false,1157⟩,⟨false,1848⟩⟩, ⟨⟨true,492⟩,⟨false,190⟩⟩,
        ⟨⟨true,220⟩,⟨false,457⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13587075892100⟩,⟨false,13600290892693⟩⟩, [
        ⟨⟨false,13532039898020⟩,⟨false,13545277062382⟩⟩,
        ⟨⟨true,1157956725363⟩,⟨true,1155677740027⟩⟩,
        ⟨⟨false,109627011903⟩,⟨false,109934485710⟩⟩,
        ⟨⟨true,10715965964⟩,⟨true,10676987802⟩⟩, ⟨⟨false,1072369542⟩,⟨false,1077164442⟩⟩,
        ⟨⟨true,109729950⟩,⟨true,109149672⟩⟩, ⟨⟨false,11290535⟩,⟨false,11360517⟩⟩,
        ⟨⟨true,1186080⟩,⟨true,1177178⟩⟩, ⟨⟨false,123768⟩,⟨false,125439⟩⟩,
        ⟨⟨true,13599⟩,⟨true,12761⟩⟩, ⟨⟨false,1131⟩,⟨false,1872⟩⟩, ⟨⟨true,506⟩,⟨false,222⟩⟩], [
        ⟨⟨false,13587075892100⟩,⟨false,13600290892693⟩⟩,
        ⟨⟨true,1163320021773⟩,⟨true,1161038314423⟩⟩,
        ⟨⟨false,110165441114⟩,⟨false,110473657890⟩⟩,
        ⟨⟨true,10770895199⟩,⟨true,10731794067⟩⟩, ⟨⟨false,1078039100⟩,⟨false,1082851557⟩⟩,
        ⟨⟨true,110323592⟩,⟨true,109740965⟩⟩, ⟨⟨false,11352828⟩,⟨false,11423122⟩⟩,
        ⟨⟨true,1192717⟩,⟨true,1183780⟩⟩, ⟨⟨false,124477⟩,⟨false,126148⟩⟩,
        ⟨⟨true,13673⟩,⟨true,12836⟩⟩, ⟨⟨false,1141⟩,⟨false,1880⟩⟩, ⟨⟨true,508⟩,⟨false,222⟩⟩,
        ⟨⟨true,236⟩,⟨false,489⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13589456444204⟩,⟨false,13602674671983⟩⟩, [
        ⟨⟨false,13534406333560⟩,⟨false,13547646727640⟩⟩,
        ⟨⟨true,1157699019915⟩,⟨true,1155419508070⟩⟩,
        ⟨⟨false,109655119762⟩,⟨false,109962670433⟩⟩,
        ⟨⟨true,10712895509⟩,⟨true,10673906689⟩⟩, ⟨⟨false,1072705465⟩,⟨false,1077501810⟩⟩,
        ⟨⟨true,109693160⟩,⟨true,109112655⟩⟩, ⟨⟨false,11294551⟩,⟨false,11364605⟩⟩,
        ⟨⟨true,1185659⟩,⟨true,1176709⟩⟩, ⟨⟨false,123792⟩,⟨false,125512⟩⟩,
        ⟨⟨true,13615⟩,⟨true,12729⟩⟩, ⟨⟨false,1115⟩,⟨false,1904⟩⟩, ⟨⟨true,522⟩,⟨false,254⟩⟩], [
        ⟨⟨false,13589456444204⟩,⟨false,13602674671983⟩⟩,
        ⟨⟨true,1163060774218⟩,⟨true,1160778539552⟩⟩,
        ⟨⟨false,110193717694⟩,⟨false,110502011551⟩⟩,
        ⟨⟨true,10767806256⟩,⟨true,10728694430⟩⟩, ⟨⟨false,1078377050⟩,⟨false,1083190960⟩⟩,
        ⟨⟨true,110286581⟩,⟨true,109703723⟩⟩, ⟨⟨false,11356869⟩,⟨false,11427233⟩⟩,
        ⟨⟨true,1192295⟩,⟨true,1183305⟩⟩, ⟨⟨false,124502⟩,⟨false,126221⟩⟩,
        ⟨⟨true,13689⟩,⟨true,12804⟩⟩, ⟨⟨false,1125⟩,⟨false,1912⟩⟩, ⟨⟨true,524⟩,⟨false,254⟩⟩,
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
        (hz : (⟨⟨false,746097175991⟩,⟨false,755914244096⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,746097175991⟩,⟨false,755914244096⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z94B0
