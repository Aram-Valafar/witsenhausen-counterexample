import Discharge.CalEarly.P3Z80D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z80B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z80D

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

private def midA : Iv := ⟨⟨false,22662457291047⟩,⟨false,22664495752297⟩⟩
private def halfA : Iv := ⟨⟨false,4014397401787⟩,⟨false,4014460661864⟩⟩
private def midB : Iv := ⟨⟨false,30724454960626⟩,⟨false,30725505821288⟩⟩
private def halfB : Iv := ⟨⟨false,4046549407128⟩,⟨false,4047600267790⟩⟩
private def midDiff : Iv := ⟨⟨true,8061997669581⟩,⟨true,8061010068990⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140124341147⟩,⟨true,4140068462135⟩⟩,
    ⟨⟨false,132037786175⟩,⟨false,132038711204⟩⟩, ⟨⟨false,1178747511⟩,⟨false,1178838371⟩⟩,
    ⟨⟨true,13614626⟩,⟨true,13614499⟩⟩, ⟨⟨true,1046865⟩,⟨true,1046774⟩⟩,
    ⟨⟨false,10902⟩,⟨false,10906⟩⟩, ⟨⟨false,1360⟩,⟨false,1364⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140070067429⟩,⟨false,4140122771712⟩⟩,
    ⟨⟨false,128472354647⟩,⟨false,128508364722⟩⟩, ⟨⟨false,1393979708⟩,⟨false,1394649885⟩⟩,
    ⟨⟨true,11298194⟩,⟨true,11285569⟩⟩, ⟨⟨true,1193787⟩,⟨true,1192518⟩⟩,
    ⟨⟨false,4217⟩,⟨false,4240⟩⟩, ⟨⟨false,1741⟩,⟨false,1749⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1834611417523⟩,⟨false,1835215205504⟩⟩, [
        ⟨⟨false,1823087046805⟩,⟨false,1823696896770⟩⟩,
        ⟨⟨true,204596237407⟩,⟨true,204428098442⟩⟩,
        ⟨⟨false,22954635296⟩,⟨false,22984949177⟩⟩, ⟨⟨true,2585743704⟩,⟨true,2581023096⟩⟩,
        ⟨⟨false,290602406⟩,⟨false,291284670⟩⟩, ⟨⟨true,32857422⟩,⟨true,32763136⟩⟩,
        ⟨⟨false,3698637⟩,⟨false,3711308⟩⟩, ⟨⟨true,419758⟩,⟨true,418067⟩⟩,
        ⟨⟨false,47302⟩,⟨false,47550⟩⟩, ⟨⟨true,5413⟩,⟨true,5339⟩⟩,
        ⟨⟨false,583⟩,⟨false,636⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1834611417523⟩,⟨false,1835215205504⟩⟩,
        ⟨⟨true,205892027478⟩,⟨true,205723910904⟩⟩,
        ⟨⟨false,23100534509⟩,⟨false,23130921562⟩⟩, ⟨⟨true,2602209783⟩,⟨true,2597472223⟩⟩,
        ⟨⟨false,292459371⟩,⟨false,293144555⟩⟩, ⟨⟨true,33067776⟩,⟨true,32973041⟩⟩,
        ⟨⟨false,3722395⟩,⟨false,3735130⟩⟩, ⟨⟨true,422463⟩,⟨true,420760⟩⟩,
        ⟨⟨false,47608⟩,⟨false,47859⟩⟩, ⟨⟨true,5449⟩,⟨true,5374⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3169842067324⟩,⟨false,3170834533091⟩⟩, [
        ⟨⟨false,3151953344510⟩,⟨false,3152956230307⟩⟩,
        ⟨⟨true,334420257156⟩,⟨true,334141102516⟩⟩,
        ⟨⟨false,35639339146⟩,⟨false,35687781949⟩⟩, ⟨⟨true,3830940789⟩,⟨true,3823714992⟩⟩,
        ⟨⟨false,412563982⟩,⟨false,413565346⟩⟩, ⟨⟨true,44886962⟩,⟨true,44753912⟩⟩,
        ⟨⟨false,4879551⟩,⟨false,4896811⟩⟩, ⟨⟨true,536804⟩,⟨true,534555⟩⟩,
        ⟨⟨false,58793⟩,⟨false,59142⟩⟩, ⟨⟨true,6584⟩,⟨true,6454⟩⟩,
        ⟨⟨false,672⟩,⟨false,773⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3169842067324⟩,⟨false,3170834533091⟩⟩,
        ⟨⟨true,336339492637⟩,⟨true,336060420943⟩⟩,
        ⟨⟨false,35846431607⟩,⟨false,35894978405⟩⟩, ⟨⟨true,3853429924⟩,⟨true,3846180451⟩⟩,
        ⟨⟨false,415013479⟩,⟨false,416018798⟩⟩, ⟨⟨true,45155907⟩,⟨true,45022274⟩⟩,
        ⟨⟨false,4909088⟩,⟨false,4926426⟩⟩, ⟨⟨true,540082⟩,⟨true,537818⟩⟩,
        ⟨⟨false,59155⟩,⟨false,59507⟩⟩, ⟨⟨true,6624⟩,⟨true,6495⟩⟩,
        ⟨⟨false,675⟩,⟨false,779⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4133565921271⟩,⟨false,4134802330486⟩⟩, [
        ⟨⟨false,4112349092656⟩,⟨false,4113598869669⟩⟩,
        ⟨⟨true,414225911915⟩,⟨true,413873782258⟩⟩,
        ⟨⟨false,42275712023⟩,⟨false,42334715890⟩⟩, ⟨⟨true,4385962504⟩,⟨true,4377470969⟩⟩,
        ⟨⟨false,458885324⟩,⟨false,460025607⟩⟩, ⟨⟨true,48785638⟩,⟨true,48638069⟩⟩,
        ⟨⟨false,5206007⟩,⟨false,5224765⟩⟩, ⟨⟨true,564469⟩,⟨true,562044⟩⟩,
        ⟨⟨false,61095⟩,⟨false,61501⟩⟩, ⟨⟨true,6808⟩,⟨true,6626⟩⟩,
        ⟨⟨false,664⟩,⟨false,814⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4133565921271⟩,⟨false,4134802330486⟩⟩,
        ⟨⟨true,416422802387⟩,⟨true,416070808256⟩⟩,
        ⟨⟨false,42506034720⟩,⟨false,42565154768⟩⟩, ⟨⟨true,4410402020⟩,⟨true,4401884363⟩⟩,
        ⟨⟨false,461498550⟩,⟨false,462643115⟩⟩, ⟨⟨true,49068414⟩,⟨true,48920224⟩⟩,
        ⟨⟨false,5236708⟩,⟨false,5255547⟩⟩, ⟨⟨true,567847⟩,⟨true,565406⟩⟩,
        ⟨⟨false,61462⟩,⟨false,61875⟩⟩, ⟨⟨true,6849⟩,⟨true,6668⟩⟩,
        ⟨⟨false,667⟩,⟨false,820⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4823381564524⟩,⟨false,4824766425269⟩⟩, [
        ⟨⟨false,4800546274710⟩,⟨false,4801946374600⟩⟩,
        ⟨⟨true,461318849555⟩,⟨true,460918829998⟩⟩,
        ⟨⟨false,45503935957⟩,⟨false,45568889906⟩⟩, ⟨⟨true,4608908541⟩,⟨true,4599817921⟩⟩,
        ⟨⟨false,474255500⟩,⟨false,475450711⟩⟩, ⟨⟨true,49856691⟩,⟨true,49704318⟩⟩,
        ⟨⟨false,5280215⟩,⟨false,5299407⟩⟩, ⟨⟨true,569708⟩,⟨true,567208⟩⟩,
        ⟨⟨false,61435⟩,⟨false,61892⟩⟩, ⟨⟨true,6857⟩,⟨true,6627⟩⟩,
        ⟨⟨false,648⟩,⟨false,846⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4823381564524⟩,⟨false,4824766425269⟩⟩,
        ⟨⟨true,463627180148⟩,⟨true,463227329593⟩⟩,
        ⟨⟨false,45741964541⟩,⟨false,45807039140⟩⟩, ⟨⟨true,4633883427⟩,⟨true,4624765895⟩⟩,
        ⟨⟨false,476905940⟩,⟨false,478105522⟩⟩, ⟨⟨true,50142074⟩,⟨true,49989071⟩⟩,
        ⟨⟨false,5311099⟩,⟨false,5330372⟩⟩, ⟨⟨true,573099⟩,⟨true,570581⟩⟩,
        ⟨⟨false,61803⟩,⟨false,62267⟩⟩, ⟨⟨true,6898⟩,⟨true,6669⟩⟩,
        ⟨⟨false,651⟩,⟨false,852⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5313044895454⟩,⟨false,5314516588393⟩⟩, [
        ⟨⟨false,5289500194856⟩,⟨false,5290988226397⟩⟩,
        ⟨⟨true,487572754648⟩,⟨true,487141288835⟩⟩,
        ⟨⟨false,46919009020⟩,⟨false,46987158007⟩⟩, ⟨⟨true,4685992405⟩,⟨true,4676643926⟩⟩,
        ⟨⟨false,478450852⟩,⟨false,479664952⟩⟩, ⟨⟨true,50088406⟩,⟨true,49934689⟩⟩,
        ⟨⟨false,5292920⟩,⟨false,5312231⟩⟩, ⟨⟨true,570441⟩,⟨true,567890⟩⟩,
        ⟨⟨false,61450⟩,⟨false,61955⟩⟩, ⟨⟨true,6889⟩,⟨true,6611⟩⟩,
        ⟨⟨false,632⟩,⟨false,878⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5313044895454⟩,⟨false,5314516588393⟩⟩,
        ⟨⟨true,489919583094⟩,⟨true,489488303221⟩⟩,
        ⟨⟨false,47159140845⟩,⟨false,47227411981⟩⟩, ⟨⟨true,4711083009⟩,⟨true,4701707402⟩⟩,
        ⟨⟨false,481107669⟩,⟨false,482326157⟩⟩, ⟨⟨true,50374143⟩,⟨true,50219792⟩⟩,
        ⟨⟨false,5323822⟩,⟨false,5343216⟩⟩, ⟨⟨true,573834⟩,⟨true,571263⟩⟩,
        ⟨⟨false,61818⟩,⟨false,62330⟩⟩, ⟨⟨true,6930⟩,⟨true,6653⟩⟩,
        ⟨⟨false,635⟩,⟨false,884⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5657748828802⟩,⟨false,5659268609066⟩⟩, [
        ⟨⟨false,5633940541933⟩,⟨false,5635477240005⟩⟩,
        ⟨⟨true,500968329666⟩,⟨true,500516140969⟩⟩,
        ⟨⟨false,47444597378⟩,⟨false,47514335488⟩⟩, ⟨⟨true,4706977452⟩,⟨true,4697533609⟩⟩,
        ⟨⟨false,479290006⟩,⟨false,480509317⟩⟩, ⟨⟨true,50122734⟩,⟨true,49968721⟩⟩,
        ⟨⟨false,5294291⟩,⟨false,5313661⟩⟩, ⟨⟨true,570524⟩,⟨true,567923⟩⟩,
        ⟨⟨false,61434⟩,⟨false,61987⟩⟩, ⟨⟨true,6921⟩,⟨true,6595⟩⟩,
        ⟨⟨false,616⟩,⟨false,910⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5657748828802⟩,⟨false,5659268609066⟩⟩,
        ⟨⟨true,503325627801⟩,⟨true,502873631539⟩⟩,
        ⟨⟨false,47685150041⟩,⟨false,47755010730⟩⟩, ⟨⟨true,4732085177⟩,⟨true,4722614158⟩⟩,
        ⟨⟨false,481947522⟩,⟨false,483171219⟩⟩, ⟨⟨true,50408501⟩,⟨true,50253852⟩⟩,
        ⟨⟨false,5325194⟩,⟨false,5344648⟩⟩, ⟨⟨true,573917⟩,⟨true,571296⟩⟩,
        ⟨⟨false,61802⟩,⟨false,62362⟩⟩, ⟨⟨true,6962⟩,⟨true,6637⟩⟩,
        ⟨⟨false,619⟩,⟨false,916⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5898395028585⟩,⟨false,5899939288129⟩⟩, [
        ⟨⟨false,5874515164538⟩,⟨false,5876076592734⟩⟩,
        ⟨⟨true,506747008581⟩,⟨true,506281072219⟩⟩,
        ⟨⟨false,47587136203⟩,⟨false,47657556293⟩⟩, ⟨⟨true,4710627694⟩,⟨true,4701157362⟩⟩,
        ⟨⟨false,479384361⟩,⟨false,480604646⟩⟩, ⟨⟨true,50125296⟩,⟨true,49971209⟩⟩,
        ⟨⟨false,5294334⟩,⟨false,5313753⟩⟩, ⟨⟨true,570556⟩,⟨true,567907⟩⟩,
        ⟨⟨false,61418⟩,⟨false,62019⟩⟩, ⟨⟨true,6953⟩,⟨true,6579⟩⟩,
        ⟨⟨false,600⟩,⟨false,942⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5898395028585⟩,⟨false,5899939288129⟩⟩,
        ⟨⟨true,509106124776⟩,⟨true,508640382344⟩⟩,
        ⟨⟨false,47827736250⟩,⟨false,47898279010⟩⟩, ⟨⟨true,4735736687⟩,⟨true,4726239169⟩⟩,
        ⟨⟨false,482041911⟩,⟨false,483266583⟩⟩, ⟨⟨true,50411064⟩,⟨true,50256342⟩⟩,
        ⟨⟨false,5325237⟩,⟨false,5344740⟩⟩, ⟨⟨true,573949⟩,⟨true,571280⟩⟩,
        ⟨⟨false,61786⟩,⟨false,62394⟩⟩, ⟨⟨true,6994⟩,⟨true,6621⟩⟩,
        ⟨⟨false,603⟩,⟨false,948⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6065003042718⟩,⟨false,6066557963504⟩⟩, [
        ⟨⟨false,6041114777556⟩,⟨false,6042686926418⟩⟩,
        ⟨⟨true,508260224658⟩,⟨true,507785081577⟩⟩,
        ⟨⟨false,47603782702⟩,⟨false,47674394115⟩⟩, ⟨⟨true,4710835123⟩,⟨true,4701361277⟩⟩,
        ⟨⟨false,479386989⟩,⟨false,480607373⟩⟩, ⟨⟨true,50125360⟩,⟨true,49971224⟩⟩,
        ⟨⟨false,5294318⟩,⟨false,5313785⟩⟩, ⟨⟨true,570588⟩,⟨true,567891⟩⟩,
        ⟨⟨false,61402⟩,⟨false,62051⟩⟩, ⟨⟨true,6985⟩,⟨true,6563⟩⟩,
        ⟨⟨false,584⟩,⟨false,974⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6065003042718⟩,⟨false,6066557963504⟩⟩,
        ⟨⟨true,510619443685⟩,⟨true,510144494545⟩⟩,
        ⟨⟨false,47844384084⟩,⟨false,47915118175⟩⟩, ⟨⟨true,4735944134⟩,⟨true,4726443103⟩⟩,
        ⟨⟨false,482044540⟩,⟨false,483269310⟩⟩, ⟨⟨true,50411128⟩,⟨true,50256357⟩⟩,
        ⟨⟨false,5325221⟩,⟨false,5344772⟩⟩, ⟨⟨true,573981⟩,⟨true,571264⟩⟩,
        ⟨⟨false,61770⟩,⟨false,62426⟩⟩, ⟨⟨true,7026⟩,⟨true,6605⟩⟩,
        ⟨⟨false,587⟩,⟨false,980⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6179393231205⟩,⟨false,6180955429556⟩⟩, [
        ⟨⟨false,6155501860648⟩,⟨false,6157081316661⟩⟩,
        ⟨⟨true,507582964086⟩,⟨true,507101572107⟩⟩,
        ⟨⟨false,47609922020⟩,⟨false,47680616903⟩⟩, ⟨⟨true,4710772367⟩,⟨true,4701297262⟩⟩,
        ⟨⟨false,479387658⟩,⟨false,480608104⟩⟩, ⟨⟨true,50125373⟩,⟨true,49971189⟩⟩,
        ⟨⟨false,5294302⟩,⟨false,5313817⟩⟩, ⟨⟨true,570605⟩,⟨true,567860⟩⟩,
        ⟨⟨false,61386⟩,⟨false,62083⟩⟩, ⟨⟨true,7002⟩,⟨true,6532⟩⟩,
        ⟨⟨false,568⟩,⟨false,1006⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6179393231205⟩,⟨false,6180955429556⟩⟩,
        ⟨⟨true,509942151281⟩,⟨true,509460953520⟩⟩,
        ⟨⟨false,47850523750⟩,⟨false,47921341313⟩⟩, ⟨⟨true,4735881373⟩,⟨true,4726379082⟩⟩,
        ⟨⟨false,482045209⟩,⟨false,483270041⟩⟩, ⟨⟨true,50411141⟩,⟨true,50256322⟩⟩,
        ⟨⟨false,5325205⟩,⟨false,5344804⟩⟩, ⟨⟨true,573998⟩,⟨true,571233⟩⟩,
        ⟨⟨false,61754⟩,⟨false,62458⟩⟩, ⟨⟨true,7043⟩,⟨true,6574⟩⟩,
        ⟨⟨false,571⟩,⟨false,1012⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6257278720991⟩,⟨false,6258849155645⟩⟩, [
        ⟨⟨false,6233369374513⟩,⟨false,6234957149282⟩⟩,
        ⟨⟨true,505948432593⟩,⟨true,505462736429⟩⟩,
        ⟨⟨false,47645700626⟩,⟨false,47716567478⟩⟩, ⟨⟨true,4709959109⟩,⟨true,4700478013⟩⟩,
        ⟨⟨false,479406756⟩,⟨false,480627412⟩⟩, ⟨⟨true,50124933⟩,⟨true,49970698⟩⟩,
        ⟨⟨false,5294292⟩,⟨false,5313855⟩⟩, ⟨⟨true,570621⟩,⟨true,567828⟩⟩,
        ⟨⟨false,61370⟩,⟨false,62115⟩⟩, ⟨⟨true,7018⟩,⟨true,6500⟩⟩,
        ⟨⟨false,552⟩,⟨false,1038⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6257278720991⟩,⟨false,6258849155645⟩⟩,
        ⟨⟨true,508307211064⟩,⟨true,507821710197⟩⟩,
        ⟨⟨false,47886311955⟩,⟨false,47957301494⟩⟩, ⟨⟨true,4735067880⟩,⟨true,4725559601⟩⟩,
        ⟨⟨false,482064308⟩,⟨false,483289355⟩⟩, ⟨⟨true,50410701⟩,⟨true,50255831⟩⟩,
        ⟨⟨false,5325195⟩,⟨false,5344842⟩⟩, ⟨⟨true,574014⟩,⟨true,571201⟩⟩,
        ⟨⟨false,61738⟩,⟨false,62490⟩⟩, ⟨⟨true,7059⟩,⟨true,6542⟩⟩,
        ⟨⟨false,555⟩,⟨false,1044⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6309869352620⟩,⟨false,6311447580587⟩⟩, [
        ⟨⟨false,6285925097202⟩,⟨false,6287520761053⟩⟩,
        ⟨⟨true,504049704249⟩,⟨true,503561007408⟩⟩,
        ⟨⟨false,47715295365⟩,⟨false,47786368094⟩⟩, ⟨⟨true,4707372171⟩,⟨true,4697879849⟩⟩,
        ⟨⟨false,479504195⟩,⟨false,480725457⟩⟩, ⟨⟨true,50121238⟩,⟨true,49966928⟩⟩,
        ⟨⟨false,5294412⟩,⟨false,5314024⟩⟩, ⟨⟨true,570637⟩,⟨true,567796⟩⟩,
        ⟨⟨false,61354⟩,⟨false,62147⟩⟩, ⟨⟨true,7034⟩,⟨true,6468⟩⟩,
        ⟨⟨false,536⟩,⟨false,1070⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6309869352620⟩,⟨false,6311447580587⟩⟩,
        ⟨⟨true,506407185103⟩,⟨true,505918685313⟩⟩,
        ⟨⟨false,47955955591⟩,⟨false,48027150992⟩⟩, ⟨⟨true,4732479077⟩,⟨true,4722959568⟩⟩,
        ⟨⟨false,482161817⟩,⟨false,483387472⟩⟩, ⟨⟨true,50407004⟩,⟨true,50252060⟩⟩,
        ⟨⟨false,5325315⟩,⟨false,5345011⟩⟩, ⟨⟨true,574030⟩,⟨true,571169⟩⟩,
        ⟨⟨false,61722⟩,⟨false,62522⟩⟩, ⟨⟨true,7075⟩,⟨true,6510⟩⟩,
        ⟨⟨false,539⟩,⟨false,1076⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6345085696764⟩,⟨false,6346670648897⟩⟩, [
        ⟨⟨false,6321094646659⟩,⟨false,6322697123072⟩⟩,
        ⟨⟨true,502244441444⟩,⟨true,501753630733⟩⟩,
        ⟨⟨false,47808630681⟩,⟨false,47879907000⟩⟩, ⟨⟨true,4702511757⟩,⟨true,4693004199⟩⟩,
        ⟨⟨false,479759066⟩,⟨false,480981411⟩⟩, ⟨⟨true,50107803⟩,⟨true,49953376⟩⟩,
        ⟨⟨false,5295106⟩,⟨false,5314769⟩⟩, ⟨⟨true,570622⟩,⟨true,567733⟩⟩,
        ⟨⟨false,61338⟩,⟨false,62179⟩⟩, ⟨⟨true,7050⟩,⟨true,6436⟩⟩,
        ⟨⟨false,520⟩,⟨false,1102⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6345085696764⟩,⟨false,6346670648897⟩⟩,
        ⟨⟨true,504599485581⟩,⟨true,504108873958⟩⟩,
        ⟨⟨false,48049418703⟩,⟨false,48120817695⟩⟩, ⟨⟨true,4727611913⟩,⟨true,4718077163⟩⟩,
        ⟨⟨false,482417047⟩,⟨false,483643785⟩⟩, ⟨⟨true,50393551⟩,⟨true,50238490⟩⟩,
        ⟨⟨false,5326010⟩,⟨false,5345756⟩⟩, ⟨⟨true,574015⟩,⟨true,571106⟩⟩,
        ⟨⟨false,61706⟩,⟨false,62554⟩⟩, ⟨⟨true,7091⟩,⟨true,6478⟩⟩,
        ⟨⟨false,523⟩,⟨false,1108⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6368472141372⟩,⟨false,6370062565937⟩⟩, [
        ⟨⟨false,6344428980505⟩,⟨false,6346037001712⟩⟩,
        ⟨⟨true,500690431035⟩,⟨true,500198119381⟩⟩,
        ⟨⟨false,47912570277⟩,⟨false,47984029667⟩⟩, ⟨⟨true,4695529558⟩,⟨true,4686004383⟩⟩,
        ⟨⟨false,480230103⟩,⟨false,481454018⟩⟩, ⟨⟨true,50075913⟩,⟨true,49921309⟩⟩,
        ⟨⟨false,5297252⟩,⟨false,5316976⟩⟩, ⟨⟨true,570499⟩,⟨true,567561⟩⟩,
        ⟨⟨false,61324⟩,⟨false,62213⟩⟩, ⟨⟨true,7066⟩,⟨true,6404⟩⟩,
        ⟨⟨false,504⟩,⟨false,1134⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6368472141372⟩,⟨false,6370062565937⟩⟩,
        ⟨⟨true,503041974698⟩,⟨true,502549864080⟩⟩,
        ⟨⟨false,48153594460⟩,⟨false,48225176565⟩⟩, ⟨⟨true,4720613715⟩,⟨true,4711061333⟩⟩,
        ⟨⟨false,482889168⟩,⟨false,484117483⟩⟩, ⟨⟨true,50361586⟩,⟨true,50206351⟩⟩,
        ⟨⟨false,5328161⟩,⟨false,5347967⟩⟩, ⟨⟨true,573891⟩,⟨true,570932⟩⟩,
        ⟨⟨false,61692⟩,⟨false,62588⟩⟩, ⟨⟨true,7107⟩,⟨true,6446⟩⟩,
        ⟨⟨false,507⟩,⟨false,1140⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6383873824489⟩,⟨false,6385468521071⟩⟩, [
        ⟨⟨false,6359778845308⟩,⟨false,6361391193071⟩⟩,
        ⟨⟨true,499432835853⟩,⟨true,498939442716⟩⟩,
        ⟨⟨false,48015898157⟩,⟨false,48087513288⟩⟩, ⟨⟨true,4687015204⟩,⟨true,4677471805⟩⟩,
        ⟨⟨false,480933714⟩,⟨false,482159589⟩⟩, ⟨⟨true,50017623⟩,⟨true,49862777⟩⟩,
        ⟨⟨false,5302075⟩,⟨false,5321867⟩⟩, ⟨⟨true,570120⟩,⟨true,567132⟩⟩,
        ⟨⟨false,61334⟩,⟨false,62271⟩⟩, ⟨⟨true,7082⟩,⟨true,6372⟩⟩,
        ⟨⟨false,488⟩,⟨false,1166⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6383873824489⟩,⟨false,6385468521071⟩⟩,
        ⟨⟨true,501780109570⟩,⟨true,501286919277⟩⟩,
        ⟨⟨false,48257275199⟩,⟨false,48329013135⟩⟩, ⟨⟨true,4712070116⟩,⟨true,4702499487⟩⟩,
        ⟨⟨false,483595208⟩,⟨false,484825488⟩⟩, ⟨⟨true,50303095⟩,⟨true,50147616⟩⟩,
        ⟨⟨false,5333001⟩,⟨false,5352873⟩⟩, ⟨⟨true,573510⟩,⟨true,570499⟩⟩,
        ⟨⟨false,61702⟩,⟨false,62646⟩⟩, ⟨⟨true,7123⟩,⟨true,6414⟩⟩,
        ⟨⟨false,491⟩,⟨false,1172⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6393932857046⟩,⟨false,6395530783165⟩⟩, [
        ⟨⟨false,6369790203486⟩,⟨false,6371405819213⟩⟩,
        ⟨⟨true,498458504016⟩,⟨true,497964318525⟩⟩,
        ⟨⟨false,48110916676⟩,⟨false,48182659534⟩⟩, ⟨⟨true,4677729717⟩,⟨true,4668168790⟩⟩,
        ⟨⟨false,481842993⟩,⟨false,483071078⟩⟩, ⟨⟨true,49928419⟩,⟨true,49773268⟩⟩,
        ⟨⟨false,5310825⟩,⟨false,5330693⟩⟩, ⟨⟨true,569280⟩,⟨true,566238⟩⟩,
        ⟨⟨false,61395⟩,⟨false,62380⟩⟩, ⟨⟨true,7098⟩,⟨true,6340⟩⟩,
        ⟨⟨false,472⟩,⟨false,1198⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6393932857046⟩,⟨false,6395530783165⟩⟩,
        ⟨⟨true,500801118753⟩,⟨true,500307137449⟩⟩,
        ⟨⟨false,48352749945⟩,⟨false,48424615738⟩⟩, ⟨⟨true,4702739863⟩,⟨true,4693151669⟩⟩,
        ⟨⟨false,484508891⟩,⟨false,485741383⟩⟩, ⟨⟨true,50213458⟩,⟨true,50057670⟩⟩,
        ⟨⟨false,5341796⟩,⟨false,5361744⟩⟩, ⟨⟨true,572664⟩,⟨true,569602⟩⟩,
        ⟨⟨false,61763⟩,⟨false,62755⟩⟩, ⟨⟨true,7139⟩,⟨true,6382⟩⟩,
        ⟨⟨false,475⟩,⟨false,1204⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6400448065139⟩,⟨false,6402048369666⟩⟩, [
        ⟨⟨false,6376264006955⟩,⟨false,6377882026498⟩⟩,
        ⟨⟨true,497728394912⟩,⟨true,497233631318⟩⟩,
        ⟨⟨false,48193384458⟩,⟨false,48265229221⟩⟩, ⟨⟨true,4668400434⟩,⟨true,4658823535⟩⟩,
        ⟨⟨false,482900007⟩,⟨false,484130430⟩⟩, ⟨⟨true,49808488⟩,⟨true,49652978⟩⟩,
        ⟨⟨false,5324433⟩,⟨false,5344391⟩⟩, ⟨⟨true,567753⟩,⟨true,564655⟩⟩,
        ⟨⟨false,61549⟩,⟨false,62582⟩⟩, ⟨⟨true,7102⟩,⟨true,6296⟩⟩,
        ⟨⟨false,456⟩,⟨false,1230⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6400448065139⟩,⟨false,6402048369666⟩⟩,
        ⟨⟨true,500066325573⟩,⟨true,499571766961⟩⟩,
        ⟨⟨false,48435748443⟩,⟨false,48507716312⟩⟩, ⟨⟨true,4693350355⟩,⟨true,4683746143⟩⟩,
        ⟨⟨false,485572751⟩,⟨false,486807587⟩⟩, ⟨⟨true,50092748⟩,⟨true,49936600⟩⟩,
        ⟨⟨false,5355493⟩,⟨false,5375532⟩⟩, ⟨⟨true,571126⟩,⟨true,568011⟩⟩,
        ⟨⟨false,61917⟩,⟨false,62957⟩⟩, ⟨⟨true,7143⟩,⟨true,6338⟩⟩,
        ⟨⟨false,459⟩,⟨false,1236⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5164805240528⟩,⟨false,5171025155469⟩⟩, [
        ⟨⟨false,5134104518811⟩,⟨false,5140329310714⟩⟩,
        ⟨⟨true,560945989098⟩,⟨true,559837399445⟩⟩,
        ⟨⟨false,61128609337⟩,⟨false,61297236867⟩⟩, ⟨⟨true,6707253537⟩,⟨true,6683542481⟩⟩,
        ⟨⟨false,731714782⟩,⟨false,734896031⟩⟩, ⟨⟨true,80626364⟩,⟨true,80212550⟩⟩,
        ⟨⟨false,8804390⟩,⟨false,8857087⟩⟩, ⟨⟨true,974234⟩,⟨true,967606⟩⟩,
        ⟨⟨false,106459⟩,⟨false,107311⟩⟩, ⟨⟨true,11853⟩,⟨true,11710⟩⟩,
        ⟨⟨false,1270⟩,⟨false,1333⟩⟩, ⟨⟨true,170⟩,⟨true,117⟩⟩], [
        ⟨⟨false,5164805240528⟩,⟨false,5171025155469⟩⟩,
        ⟨⟨true,564304811136⟩,⟨true,563194111611⟩⟩,
        ⟨⟨false,61496105294⟩,⟨false,61665257063⟩⟩, ⟨⟨true,6747629804⟩,⟨true,6723828696⟩⟩,
        ⟨⟨false,736136769⟩,⟨false,739331528⟩⟩, ⟨⟨true,81114243⟩,⟨true,80698540⟩⟩,
        ⟨⟨false,8857869⟩,⟨false,8910813⟩⟩, ⟨⟨true,980158⟩,⟨true,973497⟩⟩,
        ⟨⟨false,107106⟩,⟨false,107963⟩⟩, ⟨⟨true,11926⟩,⟨true,11782⟩⟩,
        ⟨⟨false,1279⟩,⟨false,1339⟩⟩, ⟨⟨true,171⟩,⟨true,118⟩⟩, ⟨⟨true,11⟩,⟨false,43⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8442858017257⟩,⟨false,8452538378652⟩⟩, [
        ⟨⟨false,8397344651490⟩,⟨false,8407036016495⟩⟩,
        ⟨⟨true,871581942417⟩,⟨true,869884733818⟩⟩,
        ⟨⟨false,90639789541⟩,⟨false,90889526600⟩⟩, ⟨⟨true,9531360666⟩,⟨true,9497484696⟩⟩,
        ⟨⟨false,1000498351⟩,⟨false,1004886553⟩⟩, ⟨⟨true,106482787⟩,⟨true,105930514⟩⟩,
        ⟨⟨false,11269300⟩,⟨false,11337531⟩⟩, ⟨⟨true,1212597⟩,⟨true,1204229⟩⟩,
        ⟨⟨false,129197⟩,⟨false,130269⟩⟩, ⟨⟨true,14090⟩,⟨true,13877⟩⟩,
        ⟨⟨false,1456⟩,⟨false,1572⟩⟩, ⟨⟨true,216⟩,⟨true,112⟩⟩], [
        ⟨⟨false,8442858017257⟩,⟨false,8452538378652⟩⟩,
        ⟨⟨true,876353820081⟩,⟨true,874653867743⟩⟩,
        ⟨⟨false,91142198938⟩,⟨false,91392638973⟩⟩, ⟨⟨true,9584674524⟩,⟨true,9550679909⟩⟩,
        ⟨⟨false,1006157603⟩,⟨false,1010563176⟩⟩, ⟨⟨true,107089929⟩,⟨true,106535286⟩⟩,
        ⟨⟨false,11334197⟩,⟨false,11402738⟩⟩, ⟨⟨true,1219631⟩,⟨true,1211221⟩⟩,
        ⟨⟨false,129949⟩,⟨false,131028⟩⟩, ⟨⟨true,14173⟩,⟨true,13959⟩⟩,
        ⟨⟨false,1466⟩,⟨false,1578⟩⟩, ⟨⟨true,217⟩,⟨true,113⟩⟩, ⟨⟨true,27⟩,⟨false,75⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10505876065266⟩,⟨false,10517427712691⟩⟩, [
        ⟨⟨false,10453593957947⟩,⟨false,10465161403092⟩⟩,
        ⟨⟨true,1038238800947⟩,⟨true,1036234980913⟩⟩,
        ⟨⟨false,104131224256⟩,⟨false,104418635735⟩⟩,
        ⟨⟨true,10632374492⟩,⟨true,10594373637⟩⟩, ⟨⟨false,1089894129⟩,⟨false,1094706774⟩⟩,
        ⟨⟨true,113827785⟩,⟨true,113233459⟩⟩, ⟨⟨false,11867257⟩,⟨false,11939578⟩⟩,
        ⟨⟨true,1262072⟩,⟨true,1253287⟩⟩, ⟨⟨false,133207⟩,⟨false,134364⟩⟩,
        ⟨⟨true,14448⟩,⟨true,14185⟩⟩, ⟨⟨false,1457⟩,⟨false,1625⟩⟩, ⟨⟨true,248⟩,⟨true,96⟩⟩], [
        ⟨⟨false,10505876065266⟩,⟨false,10517427712691⟩⟩,
        ⟨⟨true,1043561141287⟩,⟨true,1041554434946⟩⟩,
        ⟨⟨false,104678484723⟩,⟨false,104966655004⟩⟩,
        ⟨⟨true,10689360612⟩,⟨true,10651232869⟩⟩, ⟨⟨false,1095853398⟩,⟨false,1100684395⟩⟩,
        ⟨⟨true,114459655⟩,⟨true,113862851⟩⟩, ⟨⟨false,11934178⟩,⟨false,12006824⟩⟩,
        ⟨⟨true,1269275⟩,⟨true,1260445⟩⟩, ⟨⟨false,133978⟩,⟨false,135136⟩⟩,
        ⟨⟨true,14532⟩,⟨true,14267⟩⟩, ⟨⟨false,1469⟩,⟨false,1631⟩⟩, ⟨⟨true,249⟩,⟨true,97⟩⟩,
        ⟨⟨true,43⟩,⟨false,107⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11793281108347⟩,⟨false,11805809320606⟩⟩, [
        ⟨⟨false,11738121455697⟩,⟨false,11750668554972⟩⟩,
        ⟨⟨true,1124081808772⟩,⟨true,1121920838151⟩⟩,
        ⟨⟨false,109868298300⟩,⟨false,110172529038⟩⟩,
        ⟨⟨true,11019463383⟩,⟨true,10979898849⟩⟩, ⟨⟨false,1115893066⟩,⟨false,1120841119⟩⟩,
        ⟨⟨true,115598394⟩,⟨true,114992797⟩⟩, ⟨⟨false,11986695⟩,⟨false,12059957⟩⟩,
        ⟨⟨true,1270299⟩,⟨true,1261405⟩⟩, ⟨⟨false,133738⟩,⟨false,134950⟩⟩,
        ⟨⟨true,14511⟩,⟨true,14198⟩⟩, ⟨⟨false,1441⟩,⟨false,1657⟩⟩, ⟨⟨true,280⟩,⟨true,80⟩⟩], [
        ⟨⟨false,11793281108347⟩,⟨false,11805809320606⟩⟩,
        ⟨⟨true,1129597528122⟩,⟨true,1127433661161⟩⟩,
        ⟨⟨false,110428599209⟩,⟨false,110733604434⟩⟩,
        ⟨⟨true,11077334061⟩,⟨true,11037640537⟩⟩, ⟨⟨false,1121912251⟩,⟨false,1126878870⟩⟩,
        ⟨⟨true,116234366⟩,⟨true,115626273⟩⟩, ⟨⟨false,12053893⟩,⟨false,12127483⟩⟩,
        ⟨⟨true,1277522⟩,⟨true,1268581⟩⟩, ⟨⟨false,134510⟩,⟨false,135723⟩⟩,
        ⟨⟨true,14595⟩,⟨true,14280⟩⟩, ⟨⟨false,1453⟩,⟨false,1663⟩⟩, ⟨⟨true,281⟩,⟨true,81⟩⟩,
        ⟨⟨true,59⟩,⟨false,139⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12589903439467⟩,⟨false,12602917680954⟩⟩, [
        ⟨⟨false,12533640242920⟩,⟨false,12546675085345⟩⟩,
        ⟨⟨true,1165871304734⟩,⟨true,1163630963576⟩⟩,
        ⟨⟨false,112068554080⟩,⟨false,112379897748⟩⟩,
        ⟨⟨true,11136752363⟩,⟨true,11096650383⟩⟩, ⟨⟨false,1122123412⟩,⟨false,1127108967⟩⟩,
        ⟨⟨true,115935192⟩,⟨true,115327063⟩⟩, ⟨⟨false,12004706⟩,⟨false,12078162⟩⟩,
        ⟨⟨true,1271310⟩,⟨true,1262358⟩⟩, ⟨⟨false,133766⟩,⟨false,135028⟩⟩,
        ⟨⟨true,14543⟩,⟨true,14182⟩⟩, ⟨⟨false,1425⟩,⟨false,1689⟩⟩, ⟨⟨true,312⟩,⟨true,64⟩⟩], [
        ⟨⟨false,12589903439467⟩,⟨false,12602917680954⟩⟩,
        ⟨⟨true,1171445570901⟩,⟨true,1169202343712⟩⟩,
        ⟨⟨false,112631979853⟩,⟨false,112944101886⟩⟩,
        ⟨⟨true,11194791155⟩,⟨true,11154559731⟩⟩, ⟨⟨false,1128151637⟩,⟨false,1133155798⟩⟩,
        ⟨⟨true,116571656⟩,⟨true,115961031⟩⟩, ⟨⟨false,12071934⟩,⟨false,12145715⟩⟩,
        ⟨⟨true,1278534⟩,⟨true,1269535⟩⟩, ⟨⟨false,134538⟩,⟨false,135801⟩⟩,
        ⟨⟨true,14627⟩,⟨true,14264⟩⟩, ⟨⟨false,1437⟩,⟨false,1695⟩⟩, ⟨⟨true,313⟩,⟨true,65⟩⟩,
        ⟨⟨true,75⟩,⟨false,171⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13078685027104⟩,⟨false,13091924959103⟩⟩, [
        ⟨⟨false,13022062403023⟩,⟨false,13035323750407⟩⟩,
        ⟨⟨true,1184508128934⟩,⟨true,1182228028105⟩⟩,
        ⟨⟨false,112784929983⟩,⟨false,113099052740⟩⟩,
        ⟨⟨true,11164812045⟩,⟨true,11124551326⟩⟩, ⟨⟨false,1123221319⟩,⟨false,1128215216⟩⟩,
        ⟨⟨true,115979240⟩,⟨true,115370666⟩⟩, ⟨⟨false,12006431⟩,⟨false,12079953⟩⟩,
        ⟨⟨true,1271404⟩,⟨true,1262404⟩⟩, ⟨⟨false,133750⟩,⟨false,135060⟩⟩,
        ⟨⟨true,14575⟩,⟨true,14166⟩⟩, ⟨⟨false,1409⟩,⟨false,1721⟩⟩, ⟨⟨true,344⟩,⟨true,48⟩⟩], [
        ⟨⟨false,13078685027104⟩,⟨false,13091924959103⟩⟩,
        ⟨⟨true,1190096387686⟩,⟨true,1187813406846⟩⟩,
        ⟨⟨false,113348906607⟩,⟨false,113663808539⟩⟩,
        ⟨⟨true,11222872796⟩,⟨true,11182482559⟩⟩, ⟨⟨false,1129250422⟩,⟨false,1134262929⟩⟩,
        ⟨⟨true,116615740⟩,⟨true,116004666⟩⟩, ⟨⟨false,12073659⟩,⟨false,12147510⟩⟩,
        ⟨⟨true,1278628⟩,⟨true,1269581⟩⟩, ⟨⟨false,134522⟩,⟨false,135833⟩⟩,
        ⟨⟨true,14659⟩,⟨true,14248⟩⟩, ⟨⟨false,1421⟩,⟨false,1727⟩⟩, ⟨⟨true,345⟩,⟨true,49⟩⟩,
        ⟨⟨true,91⟩,⟨false,203⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13376058543714⟩,⟨false,13389391684023⟩⟩, [
        ⟨⟨false,13319349902218⟩,⟨false,13332704765785⟩⟩,
        ⟨⟨true,1191555943300⟩,⟨true,1189255844810⟩⟩,
        ⟨⟨false,112956158746⟩,⟨false,113271222884⟩⟩,
        ⟨⟨true,11169132325⟩,⟨true,11128836129⟩⟩, ⟨⟨false,1123331025⟩,⟨false,1128326180⟩⟩,
        ⟨⟨true,115982163⟩,⟨true,115373511⟩⟩, ⟨⟨false,12006485⟩,⟨false,12080055⟩⟩,
        ⟨⟨true,1271436⟩,⟨true,1262388⟩⟩, ⟨⟨false,133734⟩,⟨false,135092⟩⟩,
        ⟨⟨true,14607⟩,⟨true,14150⟩⟩, ⟨⟨false,1393⟩,⟨false,1753⟩⟩, ⟨⟨true,376⟩,⟨true,32⟩⟩], [
        ⟨⟨false,13376058543714⟩,⟨false,13389391684023⟩⟩,
        ⟨⟨true,1197146352951⟩,⟨true,1194843375891⟩⟩,
        ⟨⟨false,113520190482⟩,⟨false,113836033924⟩⟩,
        ⟨⟨true,11227194522⟩,⟨true,11186768802⟩⟩, ⟨⟨false,1129360165⟩,⟨false,1134373935⟩⟩,
        ⟨⟨true,116618664⟩,⟨true,116007513⟩⟩, ⟨⟨false,12073713⟩,⟨false,12147612⟩⟩,
        ⟨⟨true,1278660⟩,⟨true,1269565⟩⟩, ⟨⟨false,134506⟩,⟨false,135865⟩⟩,
        ⟨⟨true,14691⟩,⟨true,14232⟩⟩, ⟨⟨false,1405⟩,⟨false,1759⟩⟩, ⟨⟨true,377⟩,⟨true,33⟩⟩,
        ⟨⟨true,107⟩,⟨false,235⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13555455399962⟩,⟨false,13568818177511⟩⟩, [
        ⟨⟨false,13498737653860⟩,⟨false,13512122217842⟩⟩,
        ⟨⟨true,1193202922567⟩,⟨true,1190892529295⟩⟩,
        ⟨⟨false,112974196986⟩,⟨false,113289475356⟩⟩,
        ⟨⟨true,11169355109⟩,⟨true,11129055007⟩⟩, ⟨⟨false,1123333812⟩,⟨false,1128329075⟩⟩,
        ⟨⟨true,115982229⟩,⟨true,115373527⟩⟩, ⟨⟨false,12006469⟩,⟨false,12080087⟩⟩,
        ⟨⟨true,1271468⟩,⟨true,1262372⟩⟩, ⟨⟨false,133718⟩,⟨false,135124⟩⟩,
        ⟨⟨true,14639⟩,⟨true,14134⟩⟩, ⟨⟨false,1377⟩,⟨false,1785⟩⟩, ⟨⟨true,408⟩,⟨true,16⟩⟩], [
        ⟨⟨false,13555455399962⟩,⟨false,13568818177511⟩⟩,
        ⟨⟨true,1198793442639⟩,⟨true,1196480170792⟩⟩,
        ⟨⟨false,113538230139⟩,⟨false,113854287821⟩⟩,
        ⟨⟨true,11227417325⟩,⟨true,11186987701⟩⟩, ⟨⟨false,1129362952⟩,⟨false,1134376830⟩⟩,
        ⟨⟨true,116618730⟩,⟨true,116007529⟩⟩, ⟨⟨false,12073697⟩,⟨false,12147644⟩⟩,
        ⟨⟨true,1278692⟩,⟨true,1269549⟩⟩, ⟨⟨false,134490⟩,⟨false,135897⟩⟩,
        ⟨⟨true,14723⟩,⟨true,14216⟩⟩, ⟨⟨false,1389⟩,⟨false,1791⟩⟩, ⟨⟨true,409⟩,⟨true,17⟩⟩,
        ⟨⟨true,123⟩,⟨false,267⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13662760979916⟩,⟨false,13676140485149⟩⟩, [
        ⟨⟨false,13606040686429⟩,⟨false,13619442004195⟩⟩,
        ⟨⟨true,1192621480645⟩,⟨true,1190305124434⟩⟩,
        ⟨⟨false,112979229317⟩,⟨false,113294580150⟩⟩,
        ⟨⟨true,11169306043⟩,⟨true,11129004903⟩⟩, ⟨⟨false,1123334307⟩,⟨false,1128329629⟩⟩,
        ⟨⟨true,115982244⟩,⟨true,115373494⟩⟩, ⟨⟨false,12006453⟩,⟨false,12080119⟩⟩,
        ⟨⟨true,1271485⟩,⟨true,1262341⟩⟩, ⟨⟨false,133702⟩,⟨false,135156⟩⟩,
        ⟨⟨true,14656⟩,⟨true,14103⟩⟩, ⟨⟨false,1361⟩,⟨false,1817⟩⟩, ⟨⟨true,425⟩,⟨false,15⟩⟩], [
        ⟨⟨false,13662760979916⟩,⟨false,13676140485149⟩⟩,
        ⟨⟨true,1198211975808⟩,⟨true,1195892741254⟩⟩,
        ⟨⟨false,113543262729⟩,⟨false,113859392876⟩⟩,
        ⟨⟨true,11227368255⟩,⟨true,11186937594⟩⟩, ⟨⟨false,1129363447⟩,⟨false,1134377384⟩⟩,
        ⟨⟨true,116618745⟩,⟨true,116007496⟩⟩, ⟨⟨false,12073681⟩,⟨false,12147676⟩⟩,
        ⟨⟨true,1278709⟩,⟨true,1269518⟩⟩, ⟨⟨false,134474⟩,⟨false,135929⟩⟩,
        ⟨⟨true,14740⟩,⟨true,14185⟩⟩, ⟨⟨false,1373⟩,⟨false,1823⟩⟩, ⟨⟨true,426⟩,⟨false,14⟩⟩,
        ⟨⟨true,139⟩,⟨false,299⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13726399270647⟩,⟨false,13739798765423⟩⟩, [
        ⟨⟨false,13669665492663⟩,⟨false,13683086867977⟩⟩,
        ⟨⟨true,1191342953031⟩,⟨true,1189022610990⟩⟩,
        ⟨⟨false,113006052255⟩,⟨false,113321552572⟩⟩,
        ⟨⟨true,11168720857⟩,⟨true,11128414863⟩⟩, ⟨⟨false,1123347504⟩,⟨false,1128343006⟩⟩,
        ⟨⟨true,115981960⟩,⟨true,115373160⟩⟩, ⟨⟨false,12006439⟩,⟨false,12080153⟩⟩,
        ⟨⟨true,1271501⟩,⟨true,1262309⟩⟩, ⟨⟨false,133686⟩,⟨false,135188⟩⟩,
        ⟨⟨true,14672⟩,⟨true,14071⟩⟩, ⟨⟨false,1345⟩,⟨false,1849⟩⟩, ⟨⟨true,441⟩,⟨false,47⟩⟩], [
        ⟨⟨false,13726399270647⟩,⟨false,13739798765423⟩⟩,
        ⟨⟨true,1196933153960⟩,⟨true,1194609934359⟩⟩,
        ⟨⟨false,113570092312⟩,⟨false,113886371941⟩⟩,
        ⟨⟨true,11226782915⟩,⟨true,11186347395⟩⟩, ⟨⟨false,1129376647⟩,⟨false,1134390767⟩⟩,
        ⟨⟨true,116618461⟩,⟨true,116007162⟩⟩, ⟨⟨false,12073667⟩,⟨false,12147710⟩⟩,
        ⟨⟨true,1278725⟩,⟨true,1269486⟩⟩, ⟨⟨false,134458⟩,⟨false,135961⟩⟩,
        ⟨⟨true,14756⟩,⟨true,14153⟩⟩, ⟨⟨false,1357⟩,⟨false,1855⟩⟩, ⟨⟨true,442⟩,⟨false,46⟩⟩,
        ⟨⟨true,155⟩,⟨false,331⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13763822291140⟩,⟨false,13777239629347⟩⟩, [
        ⟨⟨false,13707065381208⟩,⟨false,13720504669571⟩⟩,
        ⟨⟨true,1190039579083⟩,⟨true,1187716455942⟩⟩,
        ⟨⟨false,113052143463⟩,⟨false,113367819788⟩⟩,
        ⟨⟨true,11167067328⟩,⟨true,11126752387⟩⟩, ⟨⟨false,1123407629⟩,⟨false,1128403593⟩⟩,
        ⟨⟨true,115979765⟩,⟨true,115370900⟩⟩, ⟨⟨false,12006496⟩,⟨false,12080259⟩⟩,
        ⟨⟨true,1271517⟩,⟨true,1262277⟩⟩, ⟨⟨false,133670⟩,⟨false,135220⟩⟩,
        ⟨⟨true,14688⟩,⟨true,14039⟩⟩, ⟨⟨false,1329⟩,⟨false,1881⟩⟩, ⟨⟨true,457⟩,⟨false,79⟩⟩], [
        ⟨⟨false,13763822291140⟩,⟨false,13777239629347⟩⟩,
        ⟨⟨true,1195628950212⟩,⟨true,1193302950554⟩⟩,
        ⟨⟨false,113616213705⟩,⟨false,113932669348⟩⟩,
        ⟨⟨true,11225128275⟩,⟨true,11184683807⟩⟩, ⟨⟨false,1129436813⟩,⟨false,1134451395⟩⟩,
        ⟨⟨true,116616266⟩,⟨true,116004901⟩⟩, ⟨⟨false,12073724⟩,⟨false,12147816⟩⟩,
        ⟨⟨true,1278741⟩,⟨true,1269454⟩⟩, ⟨⟨false,134442⟩,⟨false,135993⟩⟩,
        ⟨⟨true,14772⟩,⟨true,14121⟩⟩, ⟨⟨false,1341⟩,⟨false,1887⟩⟩, ⟨⟨true,458⟩,⟨false,78⟩⟩,
        ⟨⟨true,171⟩,⟨false,363⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13785643725693⟩,⟨false,13799075116168⟩⟩, [
        ⟨⟨false,13728859634914⟩,⟨false,13742313030029⟩⟩,
        ⟨⟨true,1188956780984⟩,⟨true,1186631675152⟩⟩,
        ⟨⟨false,113106331039⟩,⟨false,113422177129⟩⟩,
        ⟨⟨true,11164335721⟩,⟨true,11124008813⟩⟩, ⟨⟨false,1123546302⟩,⟨false,1128543082⟩⟩,
        ⟨⟨true,115972697⟩,⟨true,115363737⟩⟩, ⟨⟨false,12006836⟩,⟨false,12080650⟩⟩,
        ⟨⟨true,1271523⟩,⟨true,1262235⟩⟩, ⟨⟨false,133654⟩,⟨false,135252⟩⟩,
        ⟨⟨true,14704⟩,⟨true,14007⟩⟩, ⟨⟨false,1313⟩,⟨false,1913⟩⟩, ⟨⟨true,473⟩,⟨false,111⟩⟩], [
        ⟨⟨false,13785643725693⟩,⟨false,13799075116168⟩⟩,
        ⟨⟨true,1194544781979⟩,⟨true,1192216800533⟩⟩,
        ⟨⟨false,113670470849⟩,⟨false,113987096297⟩⟩,
        ⟨⟨true,11222393109⟩,⟨true,11181936668⟩⟩, ⟨⟨false,1129575668⟩,⟨false,1134591067⟩⟩,
        ⟨⟨true,116609190⟩,⟨true,115997728⟩⟩, ⟨⟨false,12074065⟩,⟨false,12148208⟩⟩,
        ⟨⟨true,1278747⟩,⟨true,1269412⟩⟩, ⟨⟨false,134426⟩,⟨false,136025⟩⟩,
        ⟨⟨true,14788⟩,⟨true,14089⟩⟩, ⟨⟨false,1325⟩,⟨false,1919⟩⟩, ⟨⟨true,474⟩,⟨false,110⟩⟩,
        ⟨⟨true,187⟩,⟨false,395⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13798260603208⟩,⟨false,13811702284027⟩⟩, [
        ⟨⟨false,13741450050432⟩,⟨false,13754913771912⟩⟩,
        ⟨⟨true,1188143534768⟩,⟨true,1185816988042⟩⟩,
        ⟨⟨false,113159088166⟩,⟨false,113475083194⟩⟩,
        ⟨⟨true,11160898251⟩,⟨true,11120558035⟩⟩, ⟨⟨false,1123771238⟩,⟨false,1128769151⟩⟩,
        ⟨⟨true,115957938⟩,⟨true,115348841⟩⟩, ⟨⟨false,12007787⟩,⟨false,12081657⟩⟩,
        ⟨⟨true,1271482⟩,⟨true,1262146⟩⟩, ⟨⟨false,133638⟩,⟨false,135284⟩⟩,
        ⟨⟨true,14720⟩,⟨true,13975⟩⟩, ⟨⟨false,1297⟩,⟨false,1945⟩⟩, ⟨⟨true,489⟩,⟨false,143⟩⟩], [
        ⟨⟨false,13798260603208⟩,⟨false,13811702284027⟩⟩,
        ⟨⟨true,1193729811553⟩,⟨true,1191400389802⟩⟩,
        ⟨⟨false,113723340805⟩,⟨false,114040115278⟩⟩,
        ⟨⟨true,11218948221⟩,⟨true,11178478463⟩⟩, ⟨⟨false,1129801094⟩,⟨false,1134817624⟩⟩,
        ⟨⟨true,116594395⟩,⟨true,115982799⟩⟩, ⟨⟨false,12075018⟩,⟨false,12149219⟩⟩,
        ⟨⟨true,1278706⟩,⟨true,1269323⟩⟩, ⟨⟨false,134410⟩,⟨false,136057⟩⟩,
        ⟨⟨true,14804⟩,⟨true,14057⟩⟩, ⟨⟨false,1309⟩,⟨false,1951⟩⟩, ⟨⟨true,490⟩,⟨false,142⟩⟩,
        ⟨⟨true,203⟩,⟨false,427⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13805494038536⟩,⟨false,13818942892848⟩⟩, [
        ⟨⟨false,13748660511041⟩,⟨false,13762131426293⟩⟩,
        ⟨⟨true,1187569737805⟩,⟨true,1185242147732⟩⟩,
        ⟨⟨false,113204881973⟩,⟨false,113521000165⟩⟩,
        ⟨⟨true,11157232931⟩,⟨true,11116879494⟩⟩, ⟨⟨false,1124065455⟩,⟨false,1129064720⟩⟩,
        ⟨⟨true,115934275⟩,⟨true,115325001⟩⟩, ⟨⟨false,12009675⟩,⟨false,12083605⟩⟩,
        ⟨⟨true,1271351⟩,⟨true,1261967⟩⟩, ⟨⟨false,133625⟩,⟨false,135319⟩⟩,
        ⟨⟨true,14736⟩,⟨true,13943⟩⟩, ⟨⟨false,1281⟩,⟨false,1977⟩⟩, ⟨⟨true,505⟩,⟨false,175⟩⟩], [
        ⟨⟨false,13805494038536⟩,⟨false,13818942892848⟩⟩,
        ⟨⟨true,1193154175636⟩,⟨true,1190823710580⟩⟩,
        ⟨⟨false,113769282226⟩,⟨false,114086180006⟩⟩,
        ⟨⟨true,11215271016⟩,⟨true,11174788017⟩⟩, ⟨⟨false,1130096270⟩,⟨false,1135114152⟩⟩,
        ⟨⟨true,116570652⟩,⟨true,115958883⟩⟩, ⟨⟨false,12076916⟩,⟨false,12151173⟩⟩,
        ⟨⟨true,1278575⟩,⟨true,1269144⟩⟩, ⟨⟨false,134397⟩,⟨false,136092⟩⟩,
        ⟨⟨true,14820⟩,⟨true,14025⟩⟩, ⟨⟨false,1293⟩,⟨false,1983⟩⟩, ⟨⟨true,506⟩,⟨false,174⟩⟩,
        ⟨⟨true,219⟩,⟨false,459⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13809606117488⟩,⟨false,13823059792405⟩⟩, [
        ⟨⟨false,13752754148345⟩,⟨false,13766229893384⟩⟩,
        ⟨⟨true,1187182315074⟩,⟨true,1184853983679⟩⟩,
        ⟨⟨false,113241623709⟩,⟨false,113557839850⟩⟩,
        ⟨⟨true,11153741327⟩,⟨true,11113375718⟩⟩, ⟨⟨false,1124397947⟩,⟨false,1129398667⟩⟩,
        ⟨⟨true,115902567⟩,⟨true,115293087⟩⟩, ⟨⟨false,12012683⟩,⟨false,12086681⟩⟩,
        ⟨⟨true,1271084⟩,⟨true,1261650⟩⟩, ⟨⟨false,133629⟩,⟨false,135372⟩⟩,
        ⟨⟨true,14752⟩,⟨true,13911⟩⟩, ⟨⟨false,1265⟩,⟨false,2009⟩⟩, ⟨⟨true,521⟩,⟨false,207⟩⟩], [
        ⟨⟨false,13809606117488⟩,⟨false,13823059792405⟩⟩,
        ⟨⟨true,1192765000314⟩,⟨true,1190433793466⟩⟩,
        ⟨⟨false,113806190862⟩,⟨false,114123186774⟩⟩,
        ⟨⟨true,11211763483⟩,⟨true,11171268282⟩⟩, ⟨⟨false,1130430285⟩,⟨false,1135449626⟩⟩,
        ⟨⟨true,116538799⟩,⟨true,115926823⟩⟩, ⟨⟨false,12079940⟩,⟨false,12154264⟩⟩,
        ⟨⟨true,1278307⟩,⟨true,1268826⟩⟩, ⟨⟨false,134402⟩,⟨false,136145⟩⟩,
        ⟨⟨true,14836⟩,⟨true,13993⟩⟩, ⟨⟨false,1277⟩,⟨false,2015⟩⟩, ⟨⟨true,522⟩,⟨false,206⟩⟩,
        ⟨⟨true,235⟩,⟨false,491⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13811924058666⟩,⟨false,13825380879901⟩⟩, [
        ⟨⟨false,13755058122831⟩,⟨false,13768537016501⟩⟩,
        ⟨⟨true,1186929391174⟩,⟨true,1184600544299⟩⟩,
        ⟨⟨false,113269432160⟩,⟨false,113585724023⟩⟩,
        ⟨⟨true,11150679123⟩,⟨true,11110302946⟩⟩, ⟨⟨false,1124735661⟩,⟨false,1129737827⟩⟩,
        ⟨⟨true,115865282⟩,⟨true,115255573⟩⟩, ⟨⟨false,12016787⟩,⟨false,12090856⟩⟩,
        ⟨⟨true,1270651⟩,⟨true,1261165⟩⟩, ⟨⟨false,133655⟩,⟨false,135446⟩⟩,
        ⟨⟨true,14768⟩,⟨true,13879⟩⟩, ⟨⟨false,1249⟩,⟨false,2041⟩⟩, ⟨⟨true,537⟩,⟨false,239⟩⟩], [
        ⟨⟨false,13811924058666⟩,⟨false,13825380879901⟩⟩,
        ⟨⟨true,1192510538390⟩,⟨true,1190178815255⟩⟩,
        ⟨⟨false,113834168948⟩,⟨false,114151240788⟩⟩,
        ⟨⟨true,11208682541⟩,⟨true,11168176731⟩⟩, ⟨⟨false,1130770072⟩,⟨false,1135790865⟩⟩,
        ⟨⟨true,116501285⟩,⟨true,115889079⟩⟩, ⟨⟨false,12084069⟩,⟨false,12158464⟩⟩,
        ⟨⟨true,1277871⟩,⟨true,1268339⟩⟩, ⟨⟨false,134428⟩,⟨false,136220⟩⟩,
        ⟨⟨true,14852⟩,⟨true,13961⟩⟩, ⟨⟨false,1261⟩,⟨false,2047⟩⟩, ⟨⟨true,538⟩,⟨false,238⟩⟩,
        ⟨⟨true,251⟩,⟨false,523⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,481036337152⟩,⟨false,490853405257⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,481036337152⟩,⟨false,490853405257⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z80B1
