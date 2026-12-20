import Discharge.CalEarly.P3Z88D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z88B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z88D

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

private def midA : Iv := ⟨⟨false,22695076442816⟩,⟨false,22697115412443⟩⟩
private def halfA : Iv := ⟨⟨false,4015410043814⟩,⟨false,4015473370480⟩⟩
private def midB : Iv := ⟨⟨false,30741270857523⟩,⟨false,30742322005669⟩⟩
private def halfB : Iv := ⟨⟨false,4029733222747⟩,⟨false,4030784370893⟩⟩
private def midDiff : Iv := ⟨⟨true,8046194414709⟩,⟨true,8045206593224⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140968231089⟩,⟨true,4140911260088⟩⟩,
    ⟨⟨false,132052602124⟩,⟨false,132053529285⟩⟩, ⟨⟨false,1180201400⟩,⟨false,1180292293⟩⟩,
    ⟨⟨true,13613009⟩,⟨true,13612878⟩⟩, ⟨⟨true,1048261⟩,⟨true,1048168⟩⟩,
    ⟨⟨false,10890⟩,⟨false,10894⟩⟩, ⟨⟨false,1363⟩,⟨false,1367⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140913382476⟩,⟨false,4140966144552⟩⟩,
    ⟨⟨false,127897271604⟩,⟨false,127933291801⟩⟩, ⟨⟨false,1383429808⟩,⟨false,1384101607⟩⟩,
    ⟨⟨true,11111614⟩,⟨true,11098847⟩⟩, ⟨⟨true,1174992⟩,⟨true,1173711⟩⟩,
    ⟨⟨false,4007⟩,⟨false,4031⟩⟩, ⟨⟨false,1699⟩,⟨false,1706⟩⟩, ⟨⟨false,18⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1843202800795⟩,⟨false,1843810090098⟩⟩, [
        ⟨⟨false,1831621809104⟩,⟨false,1832235388037⟩⟩,
        ⟨⟨true,205577797792⟩,⟨true,205406931939⟩⟩,
        ⟨⟨false,23066991710⟩,⟨false,23097874246⟩⟩, ⟨⟨true,2598745642⟩,⟨true,2593931206⟩⟩,
        ⟨⟨false,292086649⟩,⟨false,292782889⟩⟩, ⟨⟨true,33030201⟩,⟨true,32933950⟩⟩,
        ⟨⟨false,3718313⟩,⟨false,3731249⟩⟩, ⟨⟨true,422065⟩,⟨true,420335⟩⟩,
        ⟨⟨false,47565⟩,⟨false,47818⟩⟩, ⟨⟨true,5444⟩,⟨true,5369⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1843202800795⟩,⟨false,1843810090098⟩⟩,
        ⟨⟨true,206880081464⟩,⟨true,206709248835⟩⟩,
        ⟨⟨false,23213638783⟩,⟨false,23244594960⟩⟩, ⟨⟨true,2615298028⟩,⟨true,2610466394⟩⟩,
        ⟨⟨false,293953532⟩,⟨false,294652731⟩⟩, ⟨⟨true,33241702⟩,⟨true,33145003⟩⟩,
        ⟨⟨false,3742202⟩,⟨false,3755205⟩⟩, ⟨⟨true,424780⟩,⟨true,423044⟩⟩,
        ⟨⟨false,47873⟩,⟨false,48125⟩⟩, ⟨⟨true,5477⟩,⟨true,5406⟩⟩,
        ⟨⟨false,591⟩,⟨false,645⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3183872659834⟩,⟨false,3184870663513⟩⟩, [
        ⟨⟨false,3165899850358⟩,⟨false,3166908646453⟩⟩,
        ⟨⟨true,335946337603⟩,⟨true,335662606944⟩⟩,
        ⟨⟨false,35806172074⟩,⟨false,35855526369⟩⟩, ⟨⟨true,3849467121⟩,⟨true,3842097826⟩⟩,
        ⟨⟨false,414599035⟩,⟨false,415620845⟩⟩, ⟨⟨true,45116011⟩,⟨true,44980204⟩⟩,
        ⟨⟨false,4904825⟩,⟨false,4922441⟩⟩, ⟨⟨true,539686⟩,⟨true,537385⟩⟩,
        ⟨⟨false,59116⟩,⟨false,59470⟩⟩, ⟨⟨true,6619⟩,⟨true,6490⟩⟩,
        ⟨⟨false,675⟩,⟨false,778⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3183872659834⟩,⟨false,3184870663513⟩⟩,
        ⟨⟨true,337874820331⟩,⟨true,337591189694⟩⟩,
        ⟨⟨false,36014290039⟩,⟨false,36063748968⟩⟩, ⟨⟨true,3872070616⟩,⟨true,3864677308⟩⟩,
        ⟨⟨false,417061268⟩,⟨false,418087092⟩⟩, ⟨⟨true,45386399⟩,⟨true,45249993⟩⟩,
        ⟨⟨false,4934517⟩,⟨false,4952222⟩⟩, ⟨⟨true,542978⟩,⟨true,540672⟩⟩,
        ⟨⟨false,59479⟩,⟨false,59835⟩⟩, ⟨⟨true,6660⟩,⟨true,6531⟩⟩,
        ⟨⟨false,680⟩,⟨false,784⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4150931415394⟩,⟨false,4152174507038⟩⟩, [
        ⟨⟨false,4129618131507⟩,⟨false,4130875051883⟩⟩,
        ⟨⟨true,416038362985⟩,⟨true,415680406179⟩⟩,
        ⟨⟨false,42467047342⟩,⟨false,42527163626⟩⟩, ⟨⟨true,4406622541⟩,⟨true,4397962565⟩⟩,
        ⟨⟨false,461102132⟩,⟨false,462265643⟩⟩, ⟨⟨true,49030667⟩,⟨true,48880050⟩⟩,
        ⟨⟨false,5232636⟩,⟨false,5251778⟩⟩, ⟨⟨true,567471⟩,⟨true,564991⟩⟩,
        ⟨⟨false,61423⟩,⟨false,61842⟩⟩, ⟨⟨true,6844⟩,⟨true,6664⟩⟩,
        ⟨⟨false,667⟩,⟨false,819⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4150931415394⟩,⟨false,4152174507038⟩⟩,
        ⟨⟨true,418245561624⟩,⟨true,417887760764⟩⟩,
        ⟨⟨false,42698487253⟩,⟨false,42758720422⟩⟩, ⟨⟨true,4431184364⟩,⟨true,4422497894⟩⟩,
        ⟨⟨false,463728780⟩,⟨false,464896632⟩⟩, ⟨⟨true,49314947⟩,⟨true,49163693⟩⟩,
        ⟨⟨false,5263499⟩,⟨false,5282735⟩⟩, ⟨⟨true,570861⟩,⟨true,568377⟩⟩,
        ⟨⟨false,61795⟩,⟨false,62214⟩⟩, ⟨⟨true,6886⟩,⟨true,6705⟩⟩,
        ⟨⟨false,673⟩,⟨false,825⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4842708493892⟩,⟨false,4844100655095⟩⟩, [
        ⟨⟨false,4819771703689⟩,⟨false,4821179616655⟩⟩,
        ⟨⟨true,463271660815⟩,⟨true,462864969311⟩⟩,
        ⟨⟨false,45705240175⟩,⟨false,45771419964⟩⟩, ⟨⟨true,4630294021⟩,⟨true,4621023291⟩⟩,
        ⟨⟨false,476523521⟩,⟨false,477743038⟩⟩, ⟨⟨true,50105498⟩,⟨true,49949982⟩⟩,
        ⟨⟨false,5307109⟩,⟨false,5326693⟩⟩, ⟨⟨true,572730⟩,⟨true,570172⟩⟩,
        ⟨⟨false,61764⟩,⟨false,62235⟩⟩, ⟨⟨true,6893⟩,⟨true,6665⟩⟩,
        ⟨⟨false,651⟩,⟨false,851⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4842708493892⟩,⟨false,4844100655095⟩⟩,
        ⟨⟨true,465590659018⟩,⟨true,465184158587⟩⟩,
        ⟨⟨false,45944411870⟩,⟨false,46010713033⟩⟩, ⟨⟨true,4655393088⟩,⟨true,4646095056⟩⟩,
        ⟨⟨false,479187513⟩,⟨false,480411466⟩⟩, ⟨⟨true,50392392⟩,⟨true,50236232⟩⟩,
        ⟨⟨false,5338156⟩,⟨false,5357834⟩⟩, ⟨⟨true,576133⟩,⟨true,573571⟩⟩,
        ⟨⟨false,62138⟩,⟨false,62607⟩⟩, ⟨⟨true,6935⟩,⟨true,6706⟩⟩,
        ⟨⟨false,657⟩,⟨false,857⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5333460139755⟩,⟨false,5334939451703⟩⟩, [
        ⟨⟨false,5309812150216⟩,⟨false,5311308341782⟩⟩,
        ⟨⟨true,489587849524⟩,⟨true,489149142711⟩⟩,
        ⟨⟨false,47123828669⟩,⟨false,47193264168⟩⟩, ⟨⟨true,4707583676⟩,⟨true,4698050148⟩⟩,
        ⟨⟨false,480730386⟩,⟨false,481969151⟩⟩, ⟨⟨true,50337897⟩,⟨true,50181013⟩⟩,
        ⟨⟨false,5319851⟩,⟨false,5339556⟩⟩, ⟨⟨true,573467⟩,⟨true,570855⟩⟩,
        ⟨⟨false,61779⟩,⟨false,62299⟩⟩, ⟨⟨true,6925⟩,⟨true,6649⟩⟩,
        ⟨⟨false,635⟩,⟨false,883⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5333460139755⟩,⟨false,5334939451703⟩⟩,
        ⟨⟨true,491945446966⟩,⟨true,491506948882⟩⟩,
        ⟨⟨false,47365109458⟩,⟨false,47434667826⟩⟩, ⟨⟨true,4732798800⟩,⟨true,4723237749⟩⟩,
        ⟨⟨false,483400773⟩,⟨false,484643995⟩⟩, ⟨⟨true,50625148⟩,⟨true,50467619⟩⟩,
        ⟨⟨false,5350915⟩,⟨false,5370717⟩⟩, ⟨⟨true,576870⟩,⟨true,574256⟩⟩,
        ⟨⟨false,62153⟩,⟨false,62671⟩⟩, ⟨⟨true,6967⟩,⟨true,6690⟩⟩,
        ⟨⟨false,641⟩,⟨false,889⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5678714880947⟩,⟨false,5680242435957⟩⟩, [
        ⟨⟨false,5654802794858⟩,⟨false,5656347822905⟩⟩,
        ⟨⟨true,503007108892⟩,⟨true,502547297029⟩⟩,
        ⟨⟨false,47650408020⟩,⟨false,47721462426⟩⟩, ⟨⟨true,4728612844⟩,⟨true,4718982181⟩⟩,
        ⟨⟨false,481571360⟩,⟨false,482815428⟩⟩, ⟨⟨true,50372306⟩,⟨true,50215125⟩⟩,
        ⟨⟨false,5321227⟩,⟨false,5340989⟩⟩, ⟨⟨true,573551⟩,⟨true,570888⟩⟩,
        ⟨⟨false,61763⟩,⟨false,62331⟩⟩, ⟨⟨true,6957⟩,⟨true,6633⟩⟩,
        ⟨⟨false,619⟩,⟨false,915⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5678714880947⟩,⟨false,5680242435957⟩⟩,
        ⟨⟨true,505375197515⟩,⟨true,504915601145⟩⟩,
        ⟨⟨false,47892110583⟩,⟨false,47963288284⟩⟩, ⟨⟨true,4753845131⟩,⟨true,4744186895⟩⟩,
        ⟨⟨false,484242447⟩,⟨false,485490977⟩⟩, ⟨⟨true,50659589⟩,⟨true,50501758⟩⟩,
        ⟨⟨false,5352291⟩,⟨false,5372152⟩⟩, ⟨⟨true,576954⟩,⟨true,574290⟩⟩,
        ⟨⟨false,62137⟩,⟨false,62703⟩⟩, ⟨⟨true,6999⟩,⟨true,6674⟩⟩,
        ⟨⟨false,625⟩,⟨false,921⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5919594372882⟩,⟨false,5921146479381⟩⟩, [
        ⟨⟨false,5895610610365⟩,⟨false,5897180446719⟩⟩,
        ⟨⟨true,508792618585⟩,⟨true,508318803418⟩⟩,
        ⟨⟨false,47793133138⟩,⟨false,47864881915⟩⟩, ⟨⟨true,4732268875⟩,⟨true,4722611255⟩⟩,
        ⟨⟨false,481665870⟩,⟨false,482910926⟩⟩, ⟨⟨true,50374871⟩,⟨true,50217618⟩⟩,
        ⟨⟨false,5321270⟩,⟨false,5341081⟩⟩, ⟨⟨true,573583⟩,⟨true,570872⟩⟩,
        ⟨⟨false,61747⟩,⟨false,62363⟩⟩, ⟨⟨true,6989⟩,⟨true,6617⟩⟩,
        ⟨⟨false,603⟩,⟨false,947⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5919594372882⟩,⟨false,5921146479381⟩⟩,
        ⟨⟨true,511162528010⟩,⟨true,510688929904⟩⟩,
        ⟨⟨false,48034883165⟩,⟨false,48106755328⟩⟩, ⟨⟨true,4757502430⟩,⟨true,4747817229⟩⟩,
        ⟨⟨false,484336991⟩,⟨false,485586512⟩⟩, ⟨⟨true,50662155⟩,⟨true,50504252⟩⟩,
        ⟨⟨false,5352334⟩,⟨false,5372244⟩⟩, ⟨⟨true,576986⟩,⟨true,574274⟩⟩,
        ⟨⟨false,62121⟩,⟨false,62735⟩⟩, ⟨⟨true,7031⟩,⟨true,6658⟩⟩,
        ⟨⟨false,609⟩,⟨false,953⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6086258560524⟩,⟨false,6087821360866⟩⟩, [
        ⟨⟨false,6062266388453⟩,⟨false,6063846979609⟩⟩,
        ⟨⟨true,510306930170⟩,⟨true,509823738171⟩⟩,
        ⟨⟨false,47809793399⟩,⟨false,47881736653⟩⟩, ⟨⟨true,4732476564⟩,⟨true,4722815378⟩⟩,
        ⟨⟨false,481668502⟩,⟨false,482913657⟩⟩, ⟨⟨true,50374935⟩,⟨true,50217633⟩⟩,
        ⟨⟨false,5321254⟩,⟨false,5341113⟩⟩, ⟨⟨true,573615⟩,⟨true,570856⟩⟩,
        ⟨⟨false,61731⟩,⟨false,62395⟩⟩, ⟨⟨true,7021⟩,⟨true,6601⟩⟩,
        ⟨⟨false,587⟩,⟨false,979⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6086258560524⟩,⟨false,6087821360866⟩⟩,
        ⟨⟨true,512676942537⟩,⟨true,512193967626⟩⟩,
        ⟨⟨false,48051544761⟩,⟨false,48123611412⟩⟩, ⟨⟨true,4757710139⟩,⟨true,4748021367⟩⟩,
        ⟨⟨false,484339623⟩,⟨false,485589243⟩⟩, ⟨⟨true,50662219⟩,⟨true,50504267⟩⟩,
        ⟨⟨false,5352318⟩,⟨false,5372276⟩⟩, ⟨⟨true,577018⟩,⟨true,574258⟩⟩,
        ⟨⟨false,62105⟩,⟨false,62767⟩⟩, ⟨⟨true,7063⟩,⟨true,6642⟩⟩,
        ⟨⟨false,593⟩,⟨false,985⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6200614554174⟩,⟨false,6202184649630⟩⟩, [
        ⟨⟨false,6176619277988⟩,⟨false,6178207194513⟩⟩,
        ⟨⟨true,509630082240⟩,⟨true,509140528906⟩⟩,
        ⟨⟨false,47815928824⟩,⟨false,47887956876⟩⟩, ⟨⟨true,4732413850⟩,⟨true,4722751386⟩⟩,
        ⟨⟨false,481669171⟩,⟨false,482914388⟩⟩, ⟨⟨true,50374948⟩,⟨true,50217598⟩⟩,
        ⟨⟨false,5321238⟩,⟨false,5341145⟩⟩, ⟨⟨true,573632⟩,⟨true,570825⟩⟩,
        ⟨⟨false,61715⟩,⟨false,62427⟩⟩, ⟨⟨true,7038⟩,⟨true,6570⟩⟩,
        ⟨⟨false,571⟩,⟨false,1011⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6200614554174⟩,⟨false,6202184649630⟩⟩,
        ⟨⟨true,512000062785⟩,⟨true,511510726831⟩⟩,
        ⟨⟨false,48057680530⟩,⟨false,48129831988⟩⟩, ⟨⟨true,4757647419⟩,⟨true,4747957370⟩⟩,
        ⟨⟨false,484340292⟩,⟨false,485589974⟩⟩, ⟨⟨true,50662232⟩,⟨true,50504232⟩⟩,
        ⟨⟨false,5352302⟩,⟨false,5372308⟩⟩, ⟨⟨true,577035⟩,⟨true,574227⟩⟩,
        ⟨⟨false,62089⟩,⟨false,62799⟩⟩, ⟨⟨true,7080⟩,⟨true,6611⟩⟩,
        ⟨⟨false,577⟩,⟨false,1017⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6278426922581⟩,⟨false,6280005262885⟩⟩, [
        ⟨⟨false,6254413685695⟩,⟨false,6256009931078⟩⟩,
        ⟨⟨true,507997091648⟩,⟨true,507503160475⟩⟩,
        ⟨⟨false,47851673885⟩,⟨false,47923877008⟩⟩, ⟨⟨true,4731601340⟩,⟨true,4721932785⟩⟩,
        ⟨⟨false,481688248⟩,⟨false,482933684⟩⟩, ⟨⟨true,50374508⟩,⟨true,50217108⟩⟩,
        ⟨⟨false,5321228⟩,⟨false,5341183⟩⟩, ⟨⟨true,573648⟩,⟨true,570793⟩⟩,
        ⟨⟨false,61699⟩,⟨false,62459⟩⟩, ⟨⟨true,7054⟩,⟨true,6538⟩⟩,
        ⟨⟨false,555⟩,⟨false,1043⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6278426922581⟩,⟨false,6280005262885⟩⟩,
        ⟨⟨true,510366663809⟩,⟨true,509872951117⟩⟩,
        ⟨⟨false,48093435186⟩,⟨false,48165761715⟩⟩, ⟨⟨true,4756834677⟩,⟨true,4747138539⟩⟩,
        ⟨⟨false,484359374⟩,⟨false,485609276⟩⟩, ⟨⟨true,50661792⟩,⟨true,50503742⟩⟩,
        ⟨⟨false,5352292⟩,⟨false,5372346⟩⟩, ⟨⟨true,577051⟩,⟨true,574195⟩⟩,
        ⟨⟨false,62073⟩,⟨false,62831⟩⟩, ⟨⟨true,7096⟩,⟨true,6579⟩⟩,
        ⟨⟨false,561⟩,⟨false,1049⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6330934328774⟩,⟨false,6332520462992⟩⟩, [
        ⟨⟨false,6306886232854⟩,⟨false,6308490369662⟩⟩,
        ⟨⟨true,506101275974⟩,⟨true,505604296441⟩⟩,
        ⟨⟨false,47921165363⟩,⟨false,47993577842⟩⟩, ⟨⟨true,4729018104⟩,⟨true,4719338131⟩⟩,
        ⟨⟨false,481785551⟩,⟨false,483031604⟩⟩, ⟨⟨true,50370819⟩,⟨true,50213344⟩⟩,
        ⟨⟨false,5321348⟩,⟨false,5341352⟩⟩, ⟨⟨true,573664⟩,⟨true,570761⟩⟩,
        ⟨⟨false,61683⟩,⟨false,62491⟩⟩, ⟨⟨true,7070⟩,⟨true,6506⟩⟩,
        ⟨⟨false,539⟩,⟨false,1075⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6330934328774⟩,⟨false,6332520462992⟩⟩,
        ⟨⟨true,508469552313⟩,⟨true,507972793037⟩⟩,
        ⟨⟨false,48162975491⟩,⟨false,48235511370⟩⟩, ⟨⟨true,4754249578⟩,⟨true,4744542018⟩⟩,
        ⟨⟨false,484456750⟩,⟨false,485707270⟩⟩, ⟨⟨true,50658099⟩,⟨true,50499975⟩⟩,
        ⟨⟨false,5352412⟩,⟨false,5372515⟩⟩, ⟨⟨true,577067⟩,⟨true,574163⟩⟩,
        ⟨⟨false,62057⟩,⟨false,62863⟩⟩, ⟨⟨true,7112⟩,⟨true,6547⟩⟩,
        ⟨⟨false,545⟩,⟨false,1081⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6366072141475⟩,⟨false,6367664994837⟩⟩, [
        ⟨⟨false,6341977346710⟩,⟨false,6343588292661⟩⟩,
        ⟨⟨true,504299910102⟩,⟨true,503800786269⟩⟩,
        ⟨⟨false,48014305928⟩,⟨false,48086925166⟩⟩, ⟨⟨true,4724167478⟩,⟨true,4714472019⟩⟩,
        ⟨⟨false,482039928⟩,⟨false,483287082⟩⟩, ⟨⟨true,50357408⟩,⟨true,50199818⟩⟩,
        ⟨⟨false,5322038⟩,⟨false,5342095⟩⟩, ⟨⟨true,573649⟩,⟨true,570698⟩⟩,
        ⟨⟨false,61667⟩,⟨false,62523⟩⟩, ⟨⟨true,7086⟩,⟨true,6474⟩⟩,
        ⟨⟨false,523⟩,⟨false,1107⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6366072141475⟩,⟨false,6367664994837⟩⟩,
        ⟨⟨true,506665754533⟩,⟨true,506166853041⟩⟩,
        ⟨⟨false,48256243603⟩,⟨false,48328986247⟩⟩, ⟨⟨true,4749392216⟩,⟨true,4739669166⟩⟩,
        ⟨⟨false,484711484⟩,⟨false,485963104⟩⟩, ⟨⟨true,50644668⟩,⟨true,50486429⟩⟩,
        ⟨⟨false,5353106⟩,⟨false,5373260⟩⟩, ⟨⟨true,577052⟩,⟨true,574100⟩⟩,
        ⟨⟨false,62041⟩,⟨false,62895⟩⟩, ⟨⟨true,7128⟩,⟨true,6515⟩⟩,
        ⟨⟨false,529⟩,⟨false,1113⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6389391205168⟩,⟨false,6390989522705⟩⟩, [
        ⟨⟨false,6365244439373⟩,⟨false,6366860923191⟩⟩,
        ⟨⟨true,502750245467⟩,⟨true,502249601630⟩⟩,
        ⟨⟨false,48117963723⟩,⟨false,48190768632⟩⟩, ⟨⟨true,4717203612⟩,⟨true,4707490269⟩⟩,
        ⟨⟨false,482509767⟩,⟨false,483758515⟩⟩, ⟨⟨true,50325596⟩,⟨true,50167831⟩⟩,
        ⟨⟨false,5324180⟩,⟨false,5344292⟩⟩, ⟨⟨true,573526⟩,⟨true,570526⟩⟩,
        ⟨⟨false,61653⟩,⟨false,62557⟩⟩, ⟨⟨true,7102⟩,⟨true,6442⟩⟩,
        ⟨⟨false,507⟩,⟨false,1139⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6389391205168⟩,⟨false,6390989522705⟩⟩,
        ⟨⟨true,505112598509⟩,⟨true,504612179003⟩⟩,
        ⟨⟨false,48360136965⟩,⟨false,48433065325⟩⟩, ⟨⟨true,4742412387⟩,⟨true,4732671443⟩⟩,
        ⟨⟨false,485182410⟩,⟨false,486435627⟩⟩, ⟨⟨true,50612781⟩,⟨true,50454367⟩⟩,
        ⟨⟨false,5355252⟩,⟨false,5375467⟩⟩, ⟨⟨true,576929⟩,⟨true,573928⟩⟩,
        ⟨⟨false,62027⟩,⟨false,62929⟩⟩, ⟨⟨true,7144⟩,⟨true,6483⟩⟩,
        ⟨⟨false,513⟩,⟨false,1145⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6404738425197⟩,⟨false,6406341005172⟩⟩, [
        ⟨⟨false,6380540013306⟩,⟨false,6382160815144⟩⟩,
        ⟨⟨true,501496979443⟩,⟨true,500995242274⟩⟩,
        ⟨⟨false,48220945685⟩,⟨false,48293908326⟩⟩, ⟨⟨true,4708716952⟩,⟨true,4698985138⟩⟩,
        ⟨⟨false,483211157⟩,⟨false,484461892⟩⟩, ⟨⟨true,50267483⟩,⟨true,50109473⟩⟩,
        ⟨⟨false,5328990⟩,⟨false,5349169⟩⟩, ⟨⟨true,573148⟩,⟨true,570097⟩⟩,
        ⟨⟨false,61663⟩,⟨false,62615⟩⟩, ⟨⟨true,7118⟩,⟨true,6410⟩⟩,
        ⟨⟨false,491⟩,⟨false,1171⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6404738425197⟩,⟨false,6406341005172⟩⟩,
        ⟨⟨true,503855076318⟩,⟨true,503353565346⟩⟩,
        ⟨⟨false,48463470685⟩,⟨false,48536556860⟩⟩, ⟨⟨true,4733896574⟩,⟨true,4724137132⟩⟩,
        ⟨⟨false,485886221⟩,⟨false,487141432⟩⟩, ⟨⟨true,50554467⟩,⟨true,50395808⟩⟩,
        ⟨⟨false,5360079⟩,⟨false,5380358⟩⟩, ⟨⟨true,576549⟩,⟨true,573499⟩⟩,
        ⟨⟨false,62037⟩,⟨false,62987⟩⟩, ⟨⟨true,7160⟩,⟨true,6451⟩⟩,
        ⟨⟨false,497⟩,⟨false,1177⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6414755261011⟩,⟨false,6416361060972⟩⟩, [
        ⟨⟨false,6390509364091⟩,⟨false,6392133425140⟩⟩,
        ⟨⟨true,500526636827⟩,⟨true,500024100258⟩⟩,
        ⟨⟨false,48315584848⟩,⟨false,48388676646⟩⟩, ⟨⟨true,4699467593⟩,⟨true,4689718037⟩⟩,
        ⟨⟨false,484116991⟩,⟨false,485369964⟩⟩, ⟨⟨true,50178610⟩,⟨true,50020288⟩⟩,
        ⟨⟨false,5337707⟩,⟨false,5357966⟩⟩, ⟨⟨true,572312⟩,⟨true,569208⟩⟩,
        ⟨⟨false,61724⟩,⟨false,62724⟩⟩, ⟨⟨true,7134⟩,⟨true,6378⟩⟩,
        ⟨⟨false,475⟩,⟨false,1203⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6414755261011⟩,⟨false,6416361060972⟩⟩,
        ⟨⟨true,502880092750⟩,⟨true,502377783765⟩⟩,
        ⟨⟨false,48558564348⟩,⟨false,48631779823⟩⟩, ⟨⟨true,4724602612⟩,⟨true,4714825387⟩⟩,
        ⟨⟨false,486796441⟩,⟨false,488053896⟩⟩, ⟨⟨true,50465160⟩,⟨true,50306190⟩⟩,
        ⟨⟨false,5368840⟩,⟨false,5389199⟩⟩, ⟨⟨true,575708⟩,⟨true,572605⟩⟩,
        ⟨⟨false,62098⟩,⟨false,63096⟩⟩, ⟨⟨true,7176⟩,⟨true,6419⟩⟩,
        ⟨⟨false,481⟩,⟨false,1209⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6421238822218⟩,⟨false,6422846991877⟩⟩, [
        ⟨⟨false,6396951712194⟩,⟨false,6398578168935⟩⟩,
        ⟨⟨true,499799996726⟩,⟨true,499296878060⟩⟩,
        ⟨⟨false,48397669680⟩,⟨false,48470864367⟩⟩, ⟨⟨true,4690180630⟩,⟨true,4680414927⟩⟩,
        ⟨⟨false,485169326⟩,⟨false,486424662⟩⟩, ⟨⟨true,50059199⟩,⟨true,49900515⟩⟩,
        ⟨⟨false,5351260⟩,⟨false,5371609⟩⟩, ⟨⟨true,570791⟩,⟨true,567634⟩⟩,
        ⟨⟨false,61878⟩,⟨false,62926⟩⟩, ⟨⟨true,7138⟩,⟨true,6334⟩⟩,
        ⟨⟨false,459⟩,⟨false,1235⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6421238822218⟩,⟨false,6422846991877⟩⟩,
        ⟨⟨true,502148789732⟩,⟨true,501645899491⟩⟩,
        ⟨⟨false,48641177554⟩,⟨false,48714496094⟩⟩, ⟨⟨true,4715255680⟩,⟨true,4705462265⟩⟩,
        ⟨⟨false,487855593⟩,⟨false,489115416⟩⟩, ⟨⟨true,50344973⟩,⟨true,50185638⟩⟩,
        ⟨⟨false,5382479⟩,⟨false,5402931⟩⟩, ⟨⟨true,574174⟩,⟨true,571020⟩⟩,
        ⟨⟨false,62252⟩,⟨false,63298⟩⟩, ⟨⟨true,7180⟩,⟨true,6375⟩⟩,
        ⟨⟨false,465⟩,⟨false,1241⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5103217948342⟩,⟨false,5109363279156⟩⟩, [
        ⟨⟨false,5073152503256⟩,⟨false,5079302848571⟩⟩,
        ⟨⟨true,551814100517⟩,⟨true,550721569294⟩⟩,
        ⟨⟨false,59864842657⟩,⟨false,60030423720⟩⟩, ⟨⟨true,6539344056⟩,⟨true,6516154682⟩⟩,
        ⟨⟨false,710205515⟩,⟨false,713303766⟩⟩, ⟨⟨true,77908538⟩,⟨true,77507243⟩⟩,
        ⟨⟨false,8469489⟩,⟨false,8520367⟩⟩, ⟨⟨true,933024⟩,⟨true,926644⟩⟩,
        ⟨⟨false,101494⟩,⟨false,102312⟩⟩, ⟨⟨true,11250⟩,⟨true,11112⟩⟩,
        ⟨⟨false,1196⟩,⟨false,1258⟩⟩, ⟨⟨true,163⟩,⟨true,108⟩⟩], [
        ⟨⟨false,5103217948342⟩,⟨false,5109363279156⟩⟩,
        ⟨⟨true,555088725190⟩,⟨true,553994150747⟩⟩,
        ⟨⟨false,60221528958⟩,⟨false,60387618673⟩⟩, ⟨⟨true,6578357936⟩,⟨true,6555081425⟩⟩,
        ⟨⟨false,714459218⟩,⟨false,717570492⟩⟩, ⟨⟨true,78375760⟩,⟨true,77972650⟩⟩,
        ⟨⟨false,8520471⟩,⟨false,8571596⟩⟩, ⟨⟨true,938647⟩,⟨true,932238⟩⟩,
        ⟨⟨false,102112⟩,⟨false,102932⟩⟩, ⟨⟨true,11319⟩,⟨true,11180⟩⟩,
        ⟨⟨false,1205⟩,⟨false,1268⟩⟩, ⟨⟨true,164⟩,⟨true,108⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8346594723607⟩,⟨false,8356163401298⟩⟩, [
        ⟨⟨false,8302003991141⟩,⟨false,8311583818105⟩⟩,
        ⟨⟨true,857800053319⟩,⟨true,856126530702⟩⟩,
        ⟨⟨false,88803872003⟩,⟨false,89049219800⟩⟩, ⟨⟨true,9296322002⟩,⟨true,9263176505⟩⟩,
        ⟨⟨false,971421328⟩,⟨false,975696749⟩⟩, ⟨⟨true,102924892⟩,⟨true,102389133⟩⟩,
        ⟨⟨false,10843582⟩,⟨false,10909484⟩⟩, ⟨⟨true,1161587⟩,⟨true,1153528⟩⟩,
        ⟨⟨false,123199⟩,⟨false,124228⟩⟩, ⟨⟨true,13377⟩,⟨true,13169⟩⟩,
        ⟨⟨false,1370⟩,⟨false,1485⟩⟩, ⟨⟨true,207⟩,⟨true,101⟩⟩], [
        ⟨⟨false,8346594723607⟩,⟨false,8356163401298⟩⟩,
        ⟨⟨true,862454105521⟩,⟨true,860777927367⟩⟩,
        ⟨⟨false,89291671579⟩,⟨false,89537701650⟩⟩, ⟨⟨true,9347852773⟩,⟨true,9314592434⟩⟩,
        ⟨⟨false,976866700⟩,⟨false,981158867⟩⟩, ⟨⟨true,103506467⟩,⟨true,102968432⟩⟩,
        ⟨⟨false,10905467⟩,⟨false,10971669⟩⟩, ⟨⟨true,1168262⟩,⟨true,1160167⟩⟩,
        ⟨⟨false,123916⟩,⟨false,124949⟩⟩, ⟨⟨true,13456⟩,⟨true,13247⟩⟩,
        ⟨⟨false,1379⟩,⟨false,1497⟩⟩, ⟨⟨true,208⟩,⟨true,101⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10390714017192⟩,⟨false,10402136380174⟩⟩, [
        ⟨⟨false,10339476653921⟩,⟨false,10350914939178⟩⟩,
        ⟨⟨true,1022192140009⟩,⟨true,1020215471924⟩⟩,
        ⟨⟨false,102051990088⟩,⟨false,102334449315⟩⟩,
        ⟨⟨true,10372626469⟩,⟨true,10335434448⟩⟩, ⟨⟨false,1058416382⟩,⟨false,1063106396⟩⟩,
        ⟨⟨true,110040637⟩,⟨true,109463975⟩⟩, ⟨⟨false,11420258⟩,⟨false,11490119⟩⟩,
        ⟨⟨true,1209087⟩,⟨true,1200627⟩⟩, ⟨⟨false,127035⟩,⟨false,128143⟩⟩,
        ⟨⟨true,13723⟩,⟨true,13461⟩⟩, ⟨⟨false,1370⟩,⟨false,1535⟩⟩, ⟨⟨true,239⟩,⟨true,85⟩⟩], [
        ⟨⟨false,10390714017192⟩,⟨false,10402136380174⟩⟩,
        ⟨⟨true,1027384288148⟩,⟨true,1025404828026⟩⟩,
        ⟨⟨false,102583436011⟩,⟨false,102866631797⟩⟩,
        ⟨⟨true,10427714789⟩,⟨true,10390399936⟩⟩, ⟨⟨false,1064151095⟩,⟨false,1068858799⟩⟩,
        ⟨⟨true,110645948⟩,⟨true,110066915⟩⟩, ⟨⟨false,11484081⟩,⟨false,11554250⟩⟩,
        ⟨⟨true,1215921⟩,⟨true,1207423⟩⟩, ⟨⟨false,127761⟩,⟨false,128879⟩⟩,
        ⟨⟨true,13802⟩,⟨true,13541⟩⟩, ⟨⟨false,1379⟩,⟨false,1547⟩⟩, ⟨⟨true,240⟩,⟨true,85⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11668242583731⟩,⟨false,11680633640601⟩⟩, [
        ⟨⟨false,11614175496479⟩,⟨false,11626585545997⟩⟩,
        ⟨⟨true,1106992892784⟩,⟨true,1104860567452⟩⟩,
        ⟨⟨false,107693717858⟩,⟨false,107992773855⟩⟩,
        ⟨⟨true,10751564851⟩,⟨true,10712836325⟩⟩, ⟨⟨false,1083752326⟩,⟨false,1088574811⟩⟩,
        ⟨⟨true,111758333⟩,⟨true,111170694⟩⟩, ⟨⟨false,11535599⟩,⟨false,11606372⟩⟩,
        ⟨⟨true,1216998⟩,⟨true,1208429⟩⟩, ⟨⟨false,127545⟩,⟨false,128703⟩⟩,
        ⟨⟨true,13784⟩,⟨true,13473⟩⟩, ⟨⟨false,1354⟩,⟨false,1567⟩⟩, ⟨⟨true,271⟩,⟨true,69⟩⟩], [
        ⟨⟨false,11668242583731⟩,⟨false,11680633640601⟩⟩,
        ⟨⟨true,1112374344172⟩,⟨true,1110239218173⟩⟩,
        ⟨⟨false,108237871687⟩,⟨false,108537679514⟩⟩,
        ⟨⟨true,10807511276⟩,⟨true,10768657878⟩⟩, ⟨⟨false,1089544895⟩,⟨false,1094385288⟩⟩,
        ⟨⟨true,112367584⟩,⟨true,111777558⟩⟩, ⟨⟨false,11599687⟩,⟨false,11670773⟩⟩,
        ⟨⟨true,1223849⟩,⟨true,1215245⟩⟩, ⟨⟨false,128271⟩,⟨false,129441⟩⟩,
        ⟨⟨true,13863⟩,⟨true,13553⟩⟩, ⟨⟨false,1363⟩,⟨false,1579⟩⟩, ⟨⟨true,272⟩,⟨true,69⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12459997100658⟩,⟨false,12472870923805⟩⟩, [
        ⟨⟨false,12404843179347⟩,⟨false,12417737698267⟩⟩,
        ⟨⟨true,1148338212651⟩,⟨true,1146127116167⟩⟩,
        ⟨⟨false,109860643081⟩,⟨false,110166730695⟩⟩,
        ⟨⟨true,10866552473⟩,⟨true,10827294945⟩⟩, ⟨⟨false,1089832476⟩,⟨false,1094691710⟩⟩,
        ⟨⟨true,112085523⟩,⟨true,111495418⟩⟩, ⟨⟨false,11553016⟩,⟨false,11623979⟩⟩,
        ⟨⟨true,1217972⟩,⟨true,1209347⟩⟩, ⟨⟨false,127571⟩,⟨false,128779⟩⟩,
        ⟨⟨true,13816⟩,⟨true,13457⟩⟩, ⟨⟨false,1338⟩,⟨false,1599⟩⟩, ⟨⟨true,303⟩,⟨true,53⟩⟩], [
        ⟨⟨false,12459997100658⟩,⟨false,12472870923805⟩⟩,
        ⟨⟨true,1153777060972⟩,⟨true,1151563174365⟩⟩,
        ⟨⟨false,110407846460⟩,⟨false,110714689682⟩⟩,
        ⟨⟨true,10922662217⟩,⟨true,10883279372⟩⟩, ⟨⟨false,1095633786⟩,⟨false,1100510966⟩⟩,
        ⟨⟨true,112695249⟩,⟨true,112102754⟩⟩, ⟨⟨false,11617130⟩,⟨false,11688407⟩⟩,
        ⟨⟨true,1224824⟩,⟨true,1216163⟩⟩, ⟨⟨false,128297⟩,⟨false,129517⟩⟩,
        ⟨⟨true,13895⟩,⟨true,13537⟩⟩, ⟨⟨false,1347⟩,⟨false,1611⟩⟩, ⟨⟨true,304⟩,⟨true,53⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12946590289083⟩,⟨false,12959688576099⟩⟩, [
        ⟨⟨false,12891081838663⟩,⟨false,12904201631280⟩⟩,
        ⟨⟨true,1166806156523⟩,⟨true,1164555517167⟩⟩,
        ⟨⟨false,110567246360⟩,⟨false,110876086402⟩⟩,
        ⟨⟨true,10894102472⟩,⟨true,10854688437⟩⟩, ⟨⟨false,1090905457⟩,⟨false,1095772872⟩⟩,
        ⟨⟨true,112128379⟩,⟨true,111537833⟩⟩, ⟨⟨false,11554686⟩,⟨false,11625714⟩⟩,
        ⟨⟨true,1218065⟩,⟨true,1209391⟩⟩, ⟨⟨false,127555⟩,⟨false,128811⟩⟩,
        ⟨⟨true,13848⟩,⟨true,13441⟩⟩, ⟨⟨false,1322⟩,⟨false,1631⟩⟩, ⟨⟨true,335⟩,⟨true,37⟩⟩], [
        ⟨⟨false,12946590289083⟩,⟨false,12959688576099⟩⟩,
        ⟨⟨true,1172258742984⟩,⟨true,1170005319550⟩⟩,
        ⟨⟨false,111114988089⟩,⟨false,111424584531⟩⟩,
        ⟨⟨true,10950233580⟩,⟨true,10910694152⟩⟩, ⟨⟨false,1096707615⟩,⟨false,1101592982⟩⟩,
        ⟨⟨true,112738138⟩,⟨true,112145205⟩⟩, ⟨⟨false,11618802⟩,⟨false,11690143⟩⟩,
        ⟨⟨true,1224918⟩,⟨true,1216207⟩⟩, ⟨⟨false,128281⟩,⟨false,129549⟩⟩,
        ⟨⟨true,13927⟩,⟨true,13521⟩⟩, ⟨⟨false,1331⟩,⟨false,1643⟩⟩, ⟨⟨true,336⟩,⟨true,37⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13243139686273⟩,⟨false,13256330769342⟩⟩, [
        ⟨⟨false,13187546262584⟩,⟨false,13200759157722⟩⟩,
        ⟨⟨true,1173801293195⟩,⟨true,1171530720900⟩⟩,
        ⟨⟨false,110736392509⟩,⟨false,111046166591⟩⟩,
        ⟨⟨true,10898350329⟩,⟨true,10858901257⟩⟩, ⟨⟨false,1091012815⟩,⟨false,1095881469⟩⟩,
        ⟨⟨true,112131231⟩,⟨true,111540605⟩⟩, ⟨⟨false,11554736⟩,⟨false,11625815⟩⟩,
        ⟨⟨true,1218097⟩,⟨true,1209375⟩⟩, ⟨⟨false,127539⟩,⟨false,128843⟩⟩,
        ⟨⟨true,13880⟩,⟨true,13425⟩⟩, ⟨⟨false,1306⟩,⟨false,1663⟩⟩, ⟨⟨true,367⟩,⟨true,21⟩⟩], [
        ⟨⟨false,13243139686273⟩,⟨false,13256330769342⟩⟩,
        ⟨⟨true,1179255994441⟩,⟨true,1176982639511⟩⟩,
        ⟨⟨false,111284188173⟩,⟨false,111594718778⟩⟩,
        ⟨⟨true,10954482845⟩,⟨true,10914908374⟩⟩, ⟨⟨false,1096815010⟩,⟨false,1101701617⟩⟩,
        ⟨⟨true,112740992⟩,⟨true,112147977⟩⟩, ⟨⟨false,11618852⟩,⟨false,11690244⟩⟩,
        ⟨⟨true,1224950⟩,⟨true,1216191⟩⟩, ⟨⟨false,128265⟩,⟨false,129581⟩⟩,
        ⟨⟨true,13959⟩,⟨true,13505⟩⟩, ⟨⟨false,1315⟩,⟨false,1675⟩⟩, ⟨⟨true,368⟩,⟨true,21⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13422358504700⟩,⟨false,13435579089005⟩⟩, [
        ⟨⟨false,13366756076411⟩,⟨false,13379998535784⟩⟩,
        ⟨⟨true,1175438185655⟩,⟨true,1173157328761⟩⟩,
        ⟨⟨false,110754231625⟩,⟨false,111064218540⟩⟩,
        ⟨⟨true,10898569604⟩,⟨true,10859116674⟩⟩, ⟨⟨false,1091015546⟩,⟨false,1095884303⟩⟩,
        ⟨⟨true,112131295⟩,⟨true,111540620⟩⟩, ⟨⟨false,11554720⟩,⟨false,11625847⟩⟩,
        ⟨⟨true,1218129⟩,⟨true,1209359⟩⟩, ⟨⟨false,127523⟩,⟨false,128875⟩⟩,
        ⟨⟨true,13912⟩,⟨true,13409⟩⟩, ⟨⟨false,1290⟩,⟨false,1695⟩⟩, ⟨⟨true,399⟩,⟨true,5⟩⟩], [
        ⟨⟨false,13422358504700⟩,⟨false,13435579089005⟩⟩,
        ⟨⟨true,1180892995576⟩,⟨true,1178609356045⟩⟩,
        ⟨⟨false,111302028678⟩,⟨false,111612772122⟩⟩,
        ⟨⟨true,10954702138⟩,⟨true,10915123811⟩⟩, ⟨⟨false,1096817742⟩,⟨false,1101704451⟩⟩,
        ⟨⟨true,112741056⟩,⟨true,112147992⟩⟩, ⟨⟨false,11618836⟩,⟨false,11690276⟩⟩,
        ⟨⟨true,1224982⟩,⟨true,1216175⟩⟩, ⟨⟨false,128249⟩,⟨false,129613⟩⟩,
        ⟨⟨true,13991⟩,⟨true,13489⟩⟩, ⟨⟨false,1299⟩,⟨false,1707⟩⟩, ⟨⟨true,400⟩,⟨true,5⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13529756345387⟩,⟨false,13542993608519⟩⟩, [
        ⟨⟨false,13474151386481⟩,⟨false,13487410550749⟩⟩,
        ⟨⟨true,1174858189907⟩,⟨true,1172571363141⟩⟩,
        ⟨⟨false,110759230538⟩,⟨false,111069289744⟩⟩,
        ⟨⟨true,10898521063⟩,⟨true,10859067099⟩⟩, ⟨⟨false,1091016033⟩,⟨false,1095884848⟩⟩,
        ⟨⟨true,112131310⟩,⟨true,111540587⟩⟩, ⟨⟨false,11554704⟩,⟨false,11625879⟩⟩,
        ⟨⟨true,1218146⟩,⟨true,1209328⟩⟩, ⟨⟨false,127507⟩,⟨false,128907⟩⟩,
        ⟨⟨true,13929⟩,⟨true,13378⟩⟩, ⟨⟨false,1274⟩,⟨false,1727⟩⟩, ⟨⟨true,416⟩,⟨false,26⟩⟩], [
        ⟨⟨false,13529756345387⟩,⟨false,13542993608519⟩⟩,
        ⟨⟨true,1180312975185⟩,⟨true,1178023366012⟩⟩,
        ⟨⟨false,111307027847⟩,⟨false,111617843582⟩⟩,
        ⟨⟨true,10954653597⟩,⟨true,10915074234⟩⟩, ⟨⟨false,1096818229⟩,⟨false,1101704996⟩⟩,
        ⟨⟨true,112741071⟩,⟨true,112147959⟩⟩, ⟨⟨false,11618820⟩,⟨false,11690308⟩⟩,
        ⟨⟨true,1224999⟩,⟨true,1216144⟩⟩, ⟨⟨false,128233⟩,⟨false,129645⟩⟩,
        ⟨⟨true,14008⟩,⟨true,13458⟩⟩, ⟨⟨false,1283⟩,⟨false,1739⟩⟩, ⟨⟨true,417⟩,⟨false,26⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13593571917959⟩,⟨false,13606829188159⟩⟩, [
        ⟨⟨false,13537953549757⟩,⟨false,13551232789067⟩⟩,
        ⟨⟨true,1173581458257⟩,⟨true,1171290633600⟩⟩,
        ⟨⟨false,110785903215⟩,⟨false,111096111784⟩⟩,
        ⟨⟨true,10897941615⟩,⟨true,10858482820⟩⟩, ⟨⟨false,1091029045⟩,⟨false,1095898039⟩⟩,
        ⟨⟨true,112131031⟩,⟨true,111540256⟩⟩, ⟨⟨false,11554690⟩,⟨false,11625913⟩⟩,
        ⟨⟨true,1218162⟩,⟨true,1209296⟩⟩, ⟨⟨false,127491⟩,⟨false,128939⟩⟩,
        ⟨⟨true,13945⟩,⟨true,13346⟩⟩, ⟨⟨false,1258⟩,⟨false,1759⟩⟩, ⟨⟨true,432⟩,⟨false,58⟩⟩], [
        ⟨⟨false,13593571917959⟩,⟨false,13606829188159⟩⟩,
        ⟨⟨true,1179035952181⟩,⟨true,1176742345893⟩⟩,
        ⟨⟨false,111333707078⟩,⟨false,111644672173⟩⟩,
        ⟨⟨true,10954073999⟩,⟨true,10914489803⟩⟩, ⟨⟨false,1096831242⟩,⟨false,1101718190⟩⟩,
        ⟨⟨true,112740792⟩,⟨true,112147628⟩⟩, ⟨⟨false,11618806⟩,⟨false,11690342⟩⟩,
        ⟨⟨true,1225015⟩,⟨true,1216112⟩⟩, ⟨⟨false,128217⟩,⟨false,129677⟩⟩,
        ⟨⟨true,14024⟩,⟨true,13426⟩⟩, ⟨⟨false,1267⟩,⟨false,1771⟩⟩, ⟨⟨true,433⟩,⟨false,58⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13631174042244⟩,⟨false,13644449217779⟩⟩, [
        ⟨⟨false,13575532631317⟩,⟨false,13588829845703⟩⟩,
        ⟨⟨true,1172277494622⟩,⟨true,1169983875807⟩⟩,
        ⟨⟨false,110831815990⟩,⟨false,111142200677⟩⟩,
        ⟨⟨true,10896301614⟩,⟨true,10856833901⟩⟩, ⟨⟨false,1091088418⟩,⟨false,1095957871⟩⟩,
        ⟨⟨true,112128876⟩,⟨true,111538034⟩⟩, ⟨⟨false,11554747⟩,⟨false,11626018⟩⟩,
        ⟨⟨true,1218178⟩,⟨true,1209264⟩⟩, ⟨⟨false,127475⟩,⟨false,128971⟩⟩,
        ⟨⟨true,13961⟩,⟨true,13314⟩⟩, ⟨⟨false,1242⟩,⟨false,1791⟩⟩, ⟨⟨true,448⟩,⟨false,90⟩⟩], [
        ⟨⟨false,13631174042244⟩,⟨false,13644449217779⟩⟩,
        ⟨⟨true,1177731165528⟩,⟨true,1175434766116⟩⟩,
        ⟨⟨false,111379649663⟩,⟨false,111690790881⟩⟩,
        ⟨⟨true,10952432907⟩,⟨true,10912839791⟩⟩, ⟨⟨false,1096890656⟩,⟨false,1101778062⟩⟩,
        ⟨⟨true,112738635⟩,⟨true,112145404⟩⟩, ⟨⟨false,11618863⟩,⟨false,11690447⟩⟩,
        ⟨⟨true,1225031⟩,⟨true,1216080⟩⟩, ⟨⟨false,128201⟩,⟨false,129709⟩⟩,
        ⟨⟨true,14040⟩,⟨true,13394⟩⟩, ⟨⟨false,1251⟩,⟨false,1803⟩⟩, ⟨⟨true,449⟩,⟨false,90⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13653145186699⟩,⟨false,13666434496192⟩⟩, [
        ⟨⟨false,13597476647108⟩,⟨false,13610788050189⟩⟩,
        ⟨⟨true,1171192029719⟩,⟨true,1168896415787⟩⟩,
        ⟨⟨false,110885899126⟩,⟨false,111196453975⟩⟩,
        ⟨⟨true,10893587214⟩,⟨true,10854107558⟩⟩, ⟨⟨false,1091225614⟩,⟨false,1096095877⟩⟩,
        ⟨⟨true,112121915⟩,⟨true,111530974⟩⟩, ⟨⟨false,11555081⟩,⟨false,11626405⟩⟩,
        ⟨⟨true,1218184⟩,⟨true,1209222⟩⟩, ⟨⟨false,127459⟩,⟨false,129003⟩⟩,
        ⟨⟨true,13977⟩,⟨true,13282⟩⟩, ⟨⟨false,1226⟩,⟨false,1823⟩⟩, ⟨⟨true,464⟩,⟨false,122⟩⟩], [
        ⟨⟨false,13653145186699⟩,⟨false,13666434496192⟩⟩,
        ⟨⟨true,1176644339110⟩,⟨true,1174345945492⟩⟩,
        ⟨⟨false,111433801625⟩,⟨false,111745113041⟩⟩,
        ⟨⟨true,10949715005⟩,⟨true,10910109938⟩⟩, ⟨⟨false,1097028031⟩,⟨false,1101916247⟩⟩,
        ⟨⟨true,112731664⟩,⟨true,112138337⟩⟩, ⟨⟨false,11619197⟩,⟨false,11690834⟩⟩,
        ⟨⟨true,1225037⟩,⟨true,1216038⟩⟩, ⟨⟨false,128185⟩,⟨false,129741⟩⟩,
        ⟨⟨true,14056⟩,⟨true,13362⟩⟩, ⟨⟨false,1235⟩,⟨false,1835⟩⟩, ⟨⟨true,465⟩,⟨false,122⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13665875748392⟩,⟨false,13679175431629⟩⟩, [
        ⟨⟨false,13610180743081⟩,⟨false,13623502556213⟩⟩,
        ⟨⟨true,1170375063124⟩,⟨true,1168077997577⟩⟩,
        ⟨⟨false,110938663596⟩,⟨false,111249367990⟩⟩,
        ⟨⟨true,10890164448⟩,⟨true,10850671482⟩⟩, ⟨⟨false,1091448600⟩,⟨false,1096319989⟩⟩,
        ⟨⟨true,112107346⟩,⟨true,111516271⟩⟩, ⟨⟨false,11556015⟩,⟨false,11627394⟩⟩,
        ⟨⟨true,1218144⟩,⟨true,1209134⟩⟩, ⟨⟨false,127443⟩,⟨false,129035⟩⟩,
        ⟨⟨true,13993⟩,⟨true,13250⟩⟩, ⟨⟨false,1210⟩,⟨false,1855⟩⟩, ⟨⟨true,480⟩,⟨false,154⟩⟩], [
        ⟨⟨false,13665875748392⟩,⟨false,13679175431629⟩⟩,
        ⟨⟨true,1175825655676⟩,⟨true,1173525811043⟩⟩,
        ⟨⟨false,111486677950⟩,⟨false,111798138992⟩⟩,
        ⟨⟨true,10946284917⟩,⟨true,10906666531⟩⟩, ⟨⟨false,1097251496⟩,⟨false,1102140840⟩⟩,
        ⟨⟨true,112717064⟩,⟨true,112123604⟩⟩, ⟨⟨false,11620134⟩,⟨false,11691828⟩⟩,
        ⟨⟨true,1224997⟩,⟨true,1215949⟩⟩, ⟨⟨false,128169⟩,⟨false,129773⟩⟩,
        ⟨⟨true,14072⟩,⟨true,13330⟩⟩, ⟨⟨false,1219⟩,⟨false,1867⟩⟩, ⟨⟨true,481⟩,⟨false,154⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13673190457136⟩,⟨false,13686497388522⟩⟩, [
        ⟨⟨false,13617472424289⟩,⟨false,13630801506114⟩⟩,
        ⟨⟨true,1169797379029⟩,⟨true,1167499260683⟩⟩,
        ⟨⟨false,110984562902⟩,⟨false,111295391191⟩⟩,
        ⟨⟨true,10886506995⟩,⟨true,10847000785⟩⟩, ⟨⟨false,1091740881⟩,⟨false,1096613619⟩⟩,
        ⟨⟨true,112083941⟩,⟨true,111492694⟩⟩, ⟨⟨false,11557876⟩,⟨false,11629313⟩⟩,
        ⟨⟨true,1218017⟩,⟨true,1208956⟩⟩, ⟨⟨false,127430⟩,⟨false,129070⟩⟩,
        ⟨⟨true,14009⟩,⟨true,13218⟩⟩, ⟨⟨false,1194⟩,⟨false,1887⟩⟩, ⟨⟨true,496⟩,⟨false,186⟩⟩], [
        ⟨⟨false,13673190457136⟩,⟨false,13686497388522⟩⟩,
        ⟨⟨true,1175246136585⟩,⟨true,1172945239199⟩⟩,
        ⟨⟨false,111532723902⟩,⟨false,111844308974⟩⟩,
        ⟨⟨true,10942615712⟩,⟨true,10902984063⟩⟩, ⟨⟨false,1097544723⟩,⟨false,1102435417⟩⟩,
        ⟨⟨true,112693584⟩,⟨true,112099951⟩⟩, ⟨⟨false,11621999⟩,⟨false,11693755⟩⟩,
        ⟨⟨true,1224868⟩,⟨true,1215771⟩⟩, ⟨⟨false,128156⟩,⟨false,129808⟩⟩,
        ⟨⟨true,14088⟩,⟨true,13298⟩⟩, ⟨⟨false,1203⟩,⟨false,1899⟩⟩, ⟨⟨true,497⟩,⟨false,186⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13677358201722⟩,⟨false,13690670015169⟩⟩, [
        ⟨⟨false,13621621643391⟩,⟨false,13634955616667⟩⟩,
        ⟨⟨true,1169406447142⟩,⟨true,1167107579400⟩⟩,
        ⟨⟨false,111021472090⟩,⟨false,111332399082⟩⟩,
        ⟨⟨true,10883015119⟩,⟨true,10843496693⟩⟩, ⟨⟨false,1092071917⟩,⟨false,1096946108⟩⟩,
        ⟨⟨true,112052515⟩,⟨true,111461060⟩⟩, ⟨⟨false,11560847⟩,⟨false,11632350⟩⟩,
        ⟨⟨true,1217755⟩,⟨true,1208645⟩⟩, ⟨⟨false,127434⟩,⟨false,129122⟩⟩,
        ⟨⟨true,14025⟩,⟨true,13186⟩⟩, ⟨⟨false,1178⟩,⟨false,1919⟩⟩, ⟨⟨true,512⟩,⟨false,218⟩⟩], [
        ⟨⟨false,13677358201722⟩,⟨false,13690670015169⟩⟩,
        ⟨⟨true,1174853451991⟩,⟨true,1172551804751⟩⟩,
        ⟨⟨false,111569799260⟩,⟨false,111881483208⟩⟩,
        ⟨⟨true,10939108049⟩,⟨true,10899464155⟩⟩, ⟨⟨false,1097877262⟩,⟨false,1102769411⟩⟩,
        ⟨⟨true,112662013⟩,⟨true,112068171⟩⟩, ⟨⟨false,11624983⟩,⟨false,11696803⟩⟩,
        ⟨⟨true,1224605⟩,⟨true,1215458⟩⟩, ⟨⟨false,128160⟩,⟨false,129860⟩⟩,
        ⟨⟨true,14104⟩,⟨true,13266⟩⟩, ⟨⟨false,1187⟩,⟨false,1931⟩⟩, ⟨⟨true,513⟩,⟨false,218⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13679713032679⟩,⟨false,13693028040098⟩⟩, [
        ⟨⟨false,13623962411615⟩,⟨false,13637299581307⟩⟩,
        ⟨⟨true,1169150634119⟩,⟨true,1166851244256⟩⟩,
        ⟨⟨false,111049472317⟩,⟨false,111360475747⟩⟩,
        ⟨⟨true,10879945598⟩,⟨true,10840416541⟩⟩, ⟨⟨false,1092408923⟩,⟨false,1097284562⟩⟩,
        ⟨⟨true,112015478⟩,⟨true,111423792⟩⟩, ⟨⟨false,11564904⟩,⟨false,11636480⟩⟩,
        ⟨⟨true,1217328⟩,⟨true,1208168⟩⟩, ⟨⟨false,127459⟩,⟨false,129195⟩⟩,
        ⟨⟨true,14041⟩,⟨true,13154⟩⟩, ⟨⟨false,1162⟩,⟨false,1951⟩⟩, ⟨⟨true,528⟩,⟨false,250⟩⟩], [
        ⟨⟨false,13679713032679⟩,⟨false,13693028040098⟩⟩,
        ⟨⟨true,1174596097302⟩,⟨true,1172293927133⟩⟩,
        ⟨⟨false,111597968761⟩,⟨false,111909729355⟩⟩,
        ⟨⟨true,10936019913⟩,⟨true,10896365352⟩⟩, ⟨⟨false,1098216318⟩,⟨false,1103109922⟩⟩,
        ⟨⟨true,112624747⟩,⟨true,112030676⟩⟩, ⟨⟨false,11629067⟩,⟨false,11700957⟩⟩,
        ⟨⟨true,1224176⟩,⟨true,1214978⟩⟩, ⟨⟨false,128185⟩,⟨false,129933⟩⟩,
        ⟨⟨true,14120⟩,⟨true,13234⟩⟩, ⟨⟨false,1171⟩,⟨false,1963⟩⟩, ⟨⟨true,529⟩,⟨false,250⟩⟩,
        ⟨⟨true,252⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,638109426834⟩,⟨false,647926494939⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,638109426834⟩,⟨false,647926494939⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z88B1
