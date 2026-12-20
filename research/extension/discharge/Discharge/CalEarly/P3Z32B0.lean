import Discharge.CalEarly.P3Z32D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z32B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z32D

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

private def midA : Iv := ⟨⟨false,22464876047126⟩,⟨false,22466914444834⟩⟩
private def halfA : Iv := ⟨⟨false,4008280751856⟩,⟨false,4008344003612⟩⟩
private def midB : Iv := ⟨⟨false,30622606013699⟩,⟨false,30623656838431⟩⟩
private def halfB : Iv := ⟨⟨false,4148398389985⟩,⟨false,4149449214717⟩⟩
private def midDiff : Iv := ⟨⟨true,8157729966576⟩,⟨true,8156742393595⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135028589258⟩,⟨true,4134976220648⟩⟩,
    ⟨⟨false,131948685033⟩,⟨false,131949609798⟩⟩, ⟨⟨false,1169944592⟩,⟨false,1170035449⟩⟩,
    ⟨⟨true,13625471⟩,⟨true,13625344⟩⟩, ⟨⟨true,1038481⟩,⟨true,1038389⟩⟩,
    ⟨⟨false,10972⟩,⟨false,10977⟩⟩, ⟨⟨false,1341⟩,⟨false,1344⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134974387420⟩,⟨false,4135030458408⟩⟩,
    ⟨⟨false,131962234829⟩,⟨false,131998243638⟩⟩, ⟨⟨false,1458490155⟩,⟨false,1459160129⟩⟩,
    ⟨⟨true,12477739⟩,⟨true,12465131⟩⟩, ⟨⟨true,1312170⟩,⟨true,1310903⟩⟩,
    ⟨⟨false,5635⟩,⟨false,5659⟩⟩, ⟨⟨false,2020⟩,⟨false,2028⟩⟩, ⟨⟨false,21⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1783516897618⟩,⟨false,1784101105020⟩⟩, [
        ⟨⟨false,1772338092509⟩,⟨false,1772927580673⟩⟩,
        ⟨⟨true,198681045059⟩,⟨true,198523763951⟩⟩,
        ⟨⟨false,22267726694⟩,⟨false,22295830922⟩⟩, ⟨⟨true,2505461847⟩,⟨true,2501104246⟩⟩,
        ⟨⟨false,281303013⟩,⟨false,281931134⟩⟩, ⟨⟨true,31767490⟩,⟨true,31680846⟩⟩,
        ⟨⟨false,3572649⟩,⟨false,3584276⟩⟩, ⟨⟨true,404950⟩,⟨true,403399⟩⟩,
        ⟨⟨false,45594⟩,⟨false,45823⟩⟩, ⟨⟨true,5210⟩,⟨true,5140⟩⟩,
        ⟨⟨false,559⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1783516897618⟩,⟨false,1784101105020⟩⟩,
        ⟨⟨true,199936665224⟩,⟨true,199779373942⟩⟩,
        ⟨⟨false,22408948204⟩,⟨false,22437122866⟩⟩, ⟨⟨true,2521382501⟩,⟨true,2517009000⟩⟩,
        ⟨⟨false,283096610⟩,⟨false,283727448⟩⟩, ⟨⟨true,31970431⟩,⟨true,31883374⟩⟩,
        ⟨⟨false,3595546⟩,⟨false,3607230⟩⟩, ⟨⟨true,407551⟩,⟨true,405989⟩⟩,
        ⟨⟨false,45888⟩,⟨false,46116⟩⟩, ⟨⟨true,5244⟩,⟨true,5174⟩⟩,
        ⟨⟨false,565⟩,⟨false,619⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3086330943140⟩,⟨false,3087292476011⟩⟩, [
        ⟨⟨false,3068957140850⟩,⟨false,3069927813582⟩⟩,
        ⟨⟨true,325202380053⟩,⟨true,324941236650⟩⟩,
        ⟨⟨false,34615754464⟩,⟨false,34660683202⟩⟩, ⟨⟨true,3716080512⟩,⟨true,3709406639⟩⟩,
        ⟨⟨false,399751998⟩,⟨false,400674489⟩⟩, ⟨⟨true,43435152⟩,⟨true,43312807⟩⟩,
        ⟨⟨false,4716905⟩,⟨false,4732753⟩⟩, ⟨⟨true,518204⟩,⟨true,516138⟩⟩,
        ⟨⟨false,56701⟩,⟨false,57028⟩⟩, ⟨⟨true,6340⟩,⟨true,6216⟩⟩,
        ⟨⟨false,643⟩,⟨false,749⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3086330943140⟩,⟨false,3087292476011⟩⟩,
        ⟨⟨true,327064168326⟩,⟨true,326803055778⟩⟩,
        ⟨⟨false,34816402671⟩,⟨false,34861431601⟩⟩, ⟨⟨true,3737843370⟩,⟨true,3731147285⟩⟩,
        ⟨⟨false,402119691⟩,⟨false,403045865⟩⟩, ⟨⟨true,43694798⟩,⟨true,43571909⟩⟩,
        ⟨⟨false,4745386⟩,⟨false,4761308⟩⟩, ⟨⟨true,521359⟩,⟨true,519281⟩⟩,
        ⟨⟨false,57052⟩,⟨false,57376⟩⟩, ⟨⟨true,6381⟩,⟨true,6255⟩⟩,
        ⟨⟨false,649⟩,⟨false,755⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4030136986349⟩,⟨false,4031336107563⟩⟩, [
        ⟨⟨false,4009512469005⟩,⟨false,4010723372382⟩⟩,
        ⟨⟨true,403255585324⟩,⟨true,402926169527⟩⟩,
        ⟨⟨false,41098324589⟩,⟨false,41153065564⟩⟩, ⟨⟨true,4257483127⟩,⟨true,4249636867⟩⟩,
        ⟨⟨false,444884304⟩,⟨false,445935232⟩⟩, ⟨⟨true,47228204⟩,⟨true,47092450⟩⟩,
        ⟨⟨false,5034175⟩,⟨false,5051404⟩⟩, ⟨⟨true,545049⟩,⟨true,542819⟩⟩,
        ⟨⟨false,58929⟩,⟨false,59314⟩⟩, ⟨⟨true,6555⟩,⟨true,6381⟩⟩,
        ⟨⟨false,634⟩,⟨false,790⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4030136986349⟩,⟨false,4031336107563⟩⟩,
        ⟨⟨true,405388234620⟩,⟨true,405058891505⟩⟩,
        ⟨⟨false,41321604925⟩,⟨false,41376457906⟩⟩, ⟨⟨true,4281143659⟩,⟨true,4273272882⟩⟩,
        ⟨⟨false,447411103⟩,⟨false,448466022⟩⟩, ⟨⟨true,47501272⟩,⟨true,47364939⟩⟩,
        ⟨⟨false,5063786⟩,⟨false,5081091⟩⟩, ⟨⟨true,548300⟩,⟨true,546057⟩⟩,
        ⟨⟨false,59288⟩,⟨false,59672⟩⟩, ⟨⟨true,6597⟩,⟨true,6420⟩⟩,
        ⟨⟨false,640⟩,⟨false,796⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4708212705307⟩,⟨false,4709556861433⟩⟩, [
        ⟨⟨false,4686002020585⟩,⟨false,4687359652357⟩⟩,
        ⟨⟨true,449477874205⟩,⟨true,449103655379⟩⟩,
        ⟨⟨false,44262433575⟩,⟨false,44322710292⟩⟩, ⟨⟨true,4475656589⟩,⟨true,4467254283⟩⟩,
        ⟨⟨false,459906011⟩,⟨false,461007850⟩⟩, ⟨⟨true,48273247⟩,⟨true,48133041⟩⟩,
        ⟨⟨false,5106494⟩,⟨false,5124126⟩⟩, ⟨⟨true,550146⟩,⟨true,547841⟩⟩,
        ⟨⟨false,59257⟩,⟨false,59693⟩⟩, ⟨⟨true,6604⟩,⟨true,6382⟩⟩,
        ⟨⟨false,618⟩,⟨false,822⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4708212705307⟩,⟨false,4709556861433⟩⟩,
        ⟨⟨true,451719587553⟩,⟨true,451345469522⟩⟩,
        ⟨⟨false,44493244379⟩,⟨false,44553637455⟩⟩, ⟨⟨true,4499839536⟩,⟨true,4491411962⟩⟩,
        ⟨⟨false,462469071⟩,⟨false,463574986⟩⟩, ⟨⟨true,48548849⟩,⟨true,48408059⟩⟩,
        ⟨⟨false,5136282⟩,⟨false,5153993⟩⟩, ⟨⟨true,553407⟩,⟨true,551091⟩⟩,
        ⟨⟨false,59617⟩,⟨false,60052⟩⟩, ⟨⟨true,6646⟩,⟨true,6421⟩⟩,
        ⟨⟨false,624⟩,⟨false,828⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5191347982019⟩,⟨false,5192777216488⟩⟩, [
        ⟨⟨false,5168439794294⟩,⟨false,5169883506806⟩⟩,
        ⟨⟨true,475336237642⟩,⟨true,474932595568⟩⟩,
        ⟨⟨false,45653917951⟩,⟨false,45717172225⟩⟩, ⟨⟨true,4551315448⟩,⟨true,4542673229⟩⟩,
        ⟨⟨false,464017696⟩,⟨false,465137089⟩⟩, ⟨⟨true,48499897⟩,⟨true,48358446⟩⟩,
        ⟨⟨false,5118901⟩,⟨false,5136648⟩⟩, ⟨⟨true,550863⟩,⟨true,548504⟩⟩,
        ⟨⟨false,59271⟩,⟨false,59755⟩⟩, ⟨⟨true,6636⟩,⟨true,6366⟩⟩,
        ⟨⟨false,602⟩,⟨false,854⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5191347982019⟩,⟨false,5192777216488⟩⟩,
        ⟨⟨true,477615741396⟩,⟨true,477212214669⟩⟩,
        ⟨⟨false,45886789815⟩,⟨false,45950161900⟩⟩, ⟨⟨true,4575611597⟩,⟨true,4566943906⟩⟩,
        ⟨⟨false,466586985⟩,⟨false,467710473⟩⟩, ⟨⟨true,48775850⟩,⟨true,48633809⟩⟩,
        ⟨⟨false,5148710⟩,⟨false,5166536⟩⟩, ⟨⟨true,554124⟩,⟨true,551756⟩⟩,
        ⟨⟨false,59631⟩,⟨false,60115⟩⟩, ⟨⟨true,6678⟩,⟨true,6405⟩⟩,
        ⟨⟨false,608⟩,⟨false,860⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5532740832171⟩,⟨false,5534217297465⟩⟩, [
        ⟨⟨false,5509572732399⟩,⟨false,5511064206737⟩⟩,
        ⟨⟨true,488573823378⟩,⟨true,488150781326⟩⟩,
        ⟨⟨false,46172262327⟩,⟨false,46237000725⟩⟩, ⟨⟨true,4571963813⟩,⟨true,4563232619⟩⟩,
        ⟨⟨false,464841910⟩,⟨false,465966162⟩⟩, ⟨⟨true,48533535⟩,⟨true,48391805⟩⟩,
        ⟨⟨false,5120243⟩,⟨false,5138047⟩⟩, ⟨⟨true,550943⟩,⟨true,548535⟩⟩,
        ⟨⟨false,59255⟩,⟨false,59787⟩⟩, ⟨⟨true,6668⟩,⟨true,6350⟩⟩,
        ⟨⟨false,586⟩,⟨false,886⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5532740832171⟩,⟨false,5534217297465⟩⟩,
        ⟨⟨true,490863630430⟩,⟨true,490440709351⟩⟩,
        ⟨⟨false,46405547475⟩,⟨false,46470404103⟩⟩, ⟨⟨true,4596276740⟩,⟨true,4587520024⟩⟩,
        ⟨⟨false,467411881⟩,⟨false,468540236⟩⟩, ⟨⟨true,48809515⟩,⟨true,48667195⟩⟩,
        ⟨⟨false,5150054⟩,⟨false,5167936⟩⟩, ⟨⟨true,554204⟩,⟨true,551787⟩⟩,
        ⟨⟨false,59615⟩,⟨false,60147⟩⟩, ⟨⟨true,6710⟩,⟨true,6389⟩⟩,
        ⟨⟨false,592⟩,⟨false,892⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5771981611753⟩,⟨false,5773482155516⟩⟩, [
        ⟨⟨false,5748742796366⟩,⟨false,5750258579763⟩⟩,
        ⟨⟨true,494300349725⟩,⟨true,493864422112⟩⟩,
        ⟨⟨false,46313120322⟩,⟨false,46378497447⟩⟩, ⟨⟨true,4575559645⟩,⟨true,4566803647⟩⟩,
        ⟨⟨false,464934642⟩,⟨false,466059809⟩⟩, ⟨⟨true,48536043⟩,⟨true,48394245⟩⟩,
        ⟨⟨false,5120285⟩,⟨false,5138138⟩⟩, ⟨⟨true,550975⟩,⟨true,548519⟩⟩,
        ⟨⟨false,59239⟩,⟨false,59819⟩⟩, ⟨⟨true,6700⟩,⟨true,6334⟩⟩,
        ⟨⟨false,570⟩,⟨false,918⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5771981611753⟩,⟨false,5773482155516⟩⟩,
        ⟨⟨true,496591948165⟩,⟨true,496156142786⟩⟩,
        ⟨⟨false,46546452028⟩,⟨false,46611947469⟩⟩, ⟨⟨true,4599873813⟩,⟨true,4591092283⟩⟩,
        ⟨⟨false,467504646⟩,⟨false,468633917⟩⟩, ⟨⟨true,48812024⟩,⟨true,48669637⟩⟩,
        ⟨⟨false,5150096⟩,⟨false,5168027⟩⟩, ⟨⟨true,554236⟩,⟨true,551771⟩⟩,
        ⟨⟨false,59599⟩,⟨false,60179⟩⟩, ⟨⟨true,6742⟩,⟨true,6373⟩⟩,
        ⟨⟨false,576⟩,⟨false,924⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5938250545252⟩,⟨false,5939761562289⟩⟩, [
        ⟨⟨false,5915003448959⟩,⟨false,5916529759727⟩⟩,
        ⟨⟨true,495799277491⟩,⟨true,495354701833⟩⟩,
        ⟨⟨false,46329537407⟩,⟨false,46395094531⟩⟩, ⟨⟨true,4575763197⟩,⟨true,4567003891⟩⟩,
        ⟨⟨false,464937213⟩,⟨false,466062474⟩⟩, ⟨⟨true,48536106⟩,⟨true,48394259⟩⟩,
        ⟨⟨false,5120269⟩,⟨false,5138170⟩⟩, ⟨⟨true,551007⟩,⟨true,548503⟩⟩,
        ⟨⟨false,59223⟩,⟨false,59851⟩⟩, ⟨⟨true,6732⟩,⟨true,6318⟩⟩,
        ⟨⟨false,554⟩,⟨false,950⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5938250545252⟩,⟨false,5939761562289⟩⟩,
        ⟨⟨true,498090976888⟩,⟨true,497646523456⟩⟩,
        ⟨⟨false,46562870415⟩,⟨false,46628545867⟩⟩, ⟨⟨true,4600077384⟩,⟨true,4591292545⟩⟩,
        ⟨⟨false,467507217⟩,⟨false,468636582⟩⟩, ⟨⟨true,48812087⟩,⟨true,48669651⟩⟩,
        ⟨⟨false,5150080⟩,⟨false,5168059⟩⟩, ⟨⟨true,554268⟩,⟨true,551755⟩⟩,
        ⟨⟨false,59583⟩,⟨false,60211⟩⟩, ⟨⟨true,6774⟩,⟨true,6357⟩⟩,
        ⟨⟨false,560⟩,⟨false,956⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6052847754140⟩,⟨false,6054365947768⟩⟩, [
        ⟨⟨false,6029597510958⟩,⟨false,6031131025999⟩⟩,
        ⟨⟨true,495114219094⟩,⟨true,494663753458⟩⟩,
        ⟨⟨false,46335763494⟩,⟨false,46401400315⟩⟩, ⟨⟨true,4575699323⟩,⟨true,4566938803⟩⟩,
        ⟨⟨false,464937899⟩,⟨false,466063218⟩⟩, ⟨⟨true,48536119⟩,⟨true,48394224⟩⟩,
        ⟨⟨false,5120253⟩,⟨false,5138202⟩⟩, ⟨⟨true,551024⟩,⟨true,548472⟩⟩,
        ⟨⟨false,59207⟩,⟨false,59883⟩⟩, ⟨⟨true,6749⟩,⟨true,6287⟩⟩,
        ⟨⟨false,538⟩,⟨false,982⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6052847754140⟩,⟨false,6054365947768⟩⟩,
        ⟨⟨true,497405886111⟩,⟨true,496955542982⟩⟩,
        ⟨⟨false,46569096858⟩,⟨false,46634852008⟩⟩, ⟨⟨true,4600013507⟩,⟨true,4591227452⟩⟩,
        ⟨⟨false,467507903⟩,⟨false,468637326⟩⟩, ⟨⟨true,48812100⟩,⟨true,48669616⟩⟩,
        ⟨⟨false,5150064⟩,⟨false,5168091⟩⟩, ⟨⟨true,554285⟩,⟨true,551724⟩⟩,
        ⟨⟨false,59567⟩,⟨false,60243⟩⟩, ⟨⟨true,6791⟩,⟨true,6326⟩⟩,
        ⟨⟨false,544⟩,⟨false,988⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6131176810443⟩,⟨false,6132703198806⟩⟩, [
        ⟨⟨false,6107908418035⟩,⟨false,6109450205602⟩⟩,
        ⟨⟨true,493466716472⟩,⟨true,493012174230⟩⟩,
        ⟨⟨false,46371897908⟩,⟨false,46437697500⟩⟩, ⟨⟨true,4574876503⟩,⟨true,4566110278⟩⟩,
        ⟨⟨false,464957249⟩,⟨false,466082776⟩⟩, ⟨⟨true,48535675⟩,⟨true,48393728⟩⟩,
        ⟨⟨false,5120243⟩,⟨false,5138240⟩⟩, ⟨⟨true,551040⟩,⟨true,548440⟩⟩,
        ⟨⟨false,59191⟩,⟨false,59915⟩⟩, ⟨⟨true,6765⟩,⟨true,6255⟩⟩,
        ⟨⟨false,522⟩,⟨false,1014⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6131176810443⟩,⟨false,6132703198806⟩⟩,
        ⟨⟨true,495757970079⟩,⟨true,495303551380⟩⟩,
        ⟨⟨false,46605241001⟩,⟨false,46671158919⟩⟩, ⟨⟨true,4599190451⟩,⟨true,4590398693⟩⟩,
        ⟨⟨false,467527257⟩,⟨false,468656888⟩⟩, ⟨⟨true,48811656⟩,⟨true,48669119⟩⟩,
        ⟨⟨false,5150054⟩,⟨false,5168129⟩⟩, ⟨⟨true,554301⟩,⟨true,551692⟩⟩,
        ⟨⟨false,59551⟩,⟨false,60275⟩⟩, ⟨⟨true,6807⟩,⟨true,6294⟩⟩,
        ⟨⟨false,528⟩,⟨false,1020⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6184273421608⟩,⟨false,6185807611156⟩⟩, [
        ⟨⟨false,6160969722625⟩,⟨false,6162519401995⟩⟩,
        ⟨⟨true,491547827483⟩,⟨true,491090426132⟩⟩,
        ⟨⟨false,46442297846⟩,⟨false,46508293124⟩⟩, ⟨⟨true,4572257296⟩,⟨true,4563480389⟩⟩,
        ⟨⟨false,465055982⟩,⟨false,466182098⟩⟩, ⟨⟨true,48531928⟩,⟨true,48389908⟩⟩,
        ⟨⟨false,5120364⟩,⟨false,5138410⟩⟩, ⟨⟨true,551056⟩,⟨true,548408⟩⟩,
        ⟨⟨false,59175⟩,⟨false,59947⟩⟩, ⟨⟨true,6781⟩,⟨true,6223⟩⟩,
        ⟨⟨false,506⟩,⟨false,1046⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6184273421608⟩,⟨false,6185807611156⟩⟩,
        ⟨⟨true,493837767513⟩,⟨true,493380491368⟩⟩,
        ⟨⟨false,46675690474⟩,⟨false,46741804071⟩⟩, ⟨⟨true,4596569353⟩,⟨true,4587766909⟩⟩,
        ⟨⟨false,467626065⟩,⟨false,468756282⟩⟩, ⟨⟨true,48807905⟩,⟨true,48665297⟩⟩,
        ⟨⟨false,5150175⟩,⟨false,5168299⟩⟩, ⟨⟨true,554317⟩,⟨true,551660⟩⟩,
        ⟨⟨false,59535⟩,⟨false,60307⟩⟩, ⟨⟨true,6823⟩,⟨true,6262⟩⟩,
        ⟨⟨false,512⟩,⟨false,1052⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6219968288542⟩,⟨false,6221509243687⟩⟩, [
        ⟨⟨false,6196617121101⟩,⟨false,6198173649846⟩⟩,
        ⟨⟨true,489717176017⟩,⟨true,489257746497⟩⟩,
        ⟨⟨false,46536988812⟩,⟨false,46603178735⟩⟩, ⟨⟨true,4567324132⟩,⟨true,4558532685⟩⟩,
        ⟨⟨false,465314777⟩,⟨false,466441928⟩⟩, ⟨⟨true,48518282⟩,⟨true,48376149⟩⟩,
        ⟨⟨false,5121065⟩,⟨false,5139166⟩⟩, ⟨⟨true,551041⟩,⟨true,548345⟩⟩,
        ⟨⟨false,59159⟩,⟨false,59979⟩⟩, ⟨⟨true,6797⟩,⟨true,6191⟩⟩,
        ⟨⟨false,490⟩,⟨false,1078⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6219968288542⟩,⟨false,6221509243687⟩⟩,
        ⟨⟨true,492004643157⟩,⟨true,491545340766⟩⟩,
        ⟨⟨false,46770511181⟩,⟨false,46836819433⟩⟩, ⟨⟨true,4591629337⟩,⟨true,4582812343⟩⟩,
        ⟨⟨false,467885221⟩,⟨false,469016476⟩⟩, ⟨⟨true,48794238⟩,⟨true,48651517⟩⟩,
        ⟨⟨false,5150879⟩,⟨false,5169055⟩⟩, ⟨⟨true,554302⟩,⟨true,551597⟩⟩,
        ⟨⟨false,59519⟩,⟨false,60339⟩⟩, ⟨⟨true,6839⟩,⟨true,6230⟩⟩,
        ⟨⟨false,496⟩,⟨false,1084⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6243766251515⟩,⟨false,6245312738873⟩⟩, [
        ⟨⟨false,6220362042598⟩,⟨false,6221924172161⟩⟩,
        ⟨⟨true,488135534992⟩,⟨true,487674654393⟩⟩,
        ⟨⟨false,46642794916⟩,⟨false,46709160964⟩⟩, ⟨⟨true,4560215368⟩,⟨true,4551407016⟩⟩,
        ⟨⟨false,465794427⟩,⟨false,466923084⟩⟩, ⟨⟨true,48485801⟩,⟨true,48343501⟩⟩,
        ⟨⟨false,5123253⟩,⟨false,5141411⟩⟩, ⟨⟨true,550914⟩,⟨true,548169⟩⟩,
        ⟨⟨false,59145⟩,⟨false,60013⟩⟩, ⟨⟨true,6813⟩,⟨true,6159⟩⟩,
        ⟨⟨false,474⟩,⟨false,1110⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6243766251515⟩,⟨false,6245312738873⟩⟩,
        ⟨⟨true,490419438545⟩,⟨true,489958686886⟩⟩,
        ⟨⟨false,46876557743⟩,⟨false,46943042158⟩⟩, ⟨⟨true,4584504278⟩,⟨true,4575670366⟩⟩,
        ⟨⟨false,468365977⟩,⟨false,469498743⟩⟩, ⟨⟨true,48761686⟩,⟨true,48618795⟩⟩,
        ⟨⟨false,5153072⟩,⟨false,5171305⟩⟩, ⟨⟨true,554175⟩,⟨true,551421⟩⟩,
        ⟨⟨false,59505⟩,⟨false,60373⟩⟩, ⟨⟨true,6855⟩,⟨true,6198⟩⟩,
        ⟨⟨false,480⟩,⟨false,1116⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6259501327857⟩,⟨false,6261052153420⟩⟩, [
        ⟨⟨false,6236044183882⟩,⟨false,6237610703285⟩⟩,
        ⟨⟨true,486850724220⟩,⟨true,486388790476⟩⟩,
        ⟨⟨false,46748357859⟩,⟨false,46814874717⟩⟩, ⟨⟨true,4551516967⟩,⟨true,4542691011⟩⟩,
        ⟨⟨false,466513234⟩,⟨false,467643780⟩⟩, ⟨⟨true,48426253⟩,⟨true,48283719⟩⟩,
        ⟨⟨false,5128182⟩,⟨false,5146404⟩⟩, ⟨⟨true,550525⟩,⟨true,547729⟩⟩,
        ⟨⟨false,59156⟩,⟨false,60072⟩⟩, ⟨⟨true,6829⟩,⟨true,6127⟩⟩,
        ⟨⟨false,458⟩,⟨false,1142⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6259501327857⟩,⟨false,6261052153420⟩⟩,
        ⟨⟨true,489130265867⟩,⟨true,488668462745⟩⟩,
        ⟨⟨false,46982481140⟩,⟨false,47049116450⟩⟩, ⟨⟨true,4575776003⟩,⟨true,4566924467⟩⟩,
        ⟨⟨false,469087266⟩,⟨false,470221927⟩⟩, ⟨⟨true,48701931⟩,⟨true,48558806⟩⟩,
        ⟨⟨false,5158015⟩,⟨false,5176316⟩⟩, ⟨⟨true,553785⟩,⟨true,550981⟩⟩,
        ⟨⟨false,59516⟩,⟨false,60432⟩⟩, ⟨⟨true,6871⟩,⟨true,6166⟩⟩,
        ⟨⟨false,464⟩,⟨false,1148⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6269819267334⟩,⟨false,6271373386896⟩⟩, [
        ⟨⟨false,6246313238769⟩,⟨false,6247883088447⟩⟩,
        ⟨⟨true,485851451533⟩,⟨true,485388739579⟩⟩,
        ⟨⟨false,46845794834⟩,⟨false,46912436214⟩⟩, ⟨⟨true,4541996514⟩,⟨true,4533153530⟩⟩,
        ⟨⟨false,467445386⟩,⟨false,468578071⟩⟩, ⟨⟨true,48334818⟩,⟨true,48191986⟩⟩,
        ⟨⟨false,5137150⟩,⟨false,5155451⟩⟩, ⟨⟨true,549663⟩,⟨true,546815⟩⟩,
        ⟨⟨false,59219⟩,⟨false,60183⟩⟩, ⟨⟨true,6845⟩,⟨true,6095⟩⟩,
        ⟨⟨false,442⟩,⟨false,1174⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6269819267334⟩,⟨false,6271373386896⟩⟩,
        ⟨⟨true,488126216619⟩,⟨true,487663636513⟩⟩,
        ⟨⟨false,47080385785⟩,⟨false,47147145753⟩⟩, ⟨⟨true,4566209662⟩,⟨true,4557341065⟩⟩,
        ⟨⟨false,470023928⟩,⟨false,471160738⟩⟩, ⟨⟨true,48610052⟩,⟨true,48466628⟩⟩,
        ⟨⟨false,5167025⟩,⟨false,5185405⟩⟩, ⟨⟨true,552917⟩,⟨true,550063⟩⟩,
        ⟨⟨false,59579⟩,⟨false,60544⟩⟩, ⟨⟨true,6887⟩,⟨true,6134⟩⟩,
        ⟨⟨false,448⟩,⟨false,1180⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6276529107090⟩,⟨false,6278085663055⟩⟩, [
        ⟨⟨false,6252980459883⟩,⟨false,6254552769771⟩⟩,
        ⟨⟨true,485099709510⟩,⟨true,484636425004⟩⟩,
        ⟨⟨false,46930685545⟩,⟨false,46997426966⟩⟩, ⟨⟨true,4532395470⟩,⟨true,4523536876⟩⟩,
        ⟨⟨false,468532926⟩,⟨false,469667891⟩⟩, ⟨⟨true,48211455⟩,⟨true,48068270⟩⟩,
        ⟨⟨false,5151145⟩,⟨false,5169535⟩⟩, ⟨⟨true,548090⟩,⟨true,545190⟩⟩,
        ⟨⟨false,59377⟩,⟨false,60390⟩⟩, ⟨⟨true,6848⟩,⟨true,6050⟩⟩,
        ⟨⟨false,426⟩,⟨false,1206⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6276529107090⟩,⟨false,6278085663055⟩⟩,
        ⟨⟨true,487369654354⟩,⟨true,486906502385⟩⟩,
        ⟨⟨false,47165822504⟩,⟨false,47232682693⟩⟩, ⟨⟨true,4556546674⟩,⟨true,4547662419⟩⟩,
        ⟨⟨false,471118507⟩,⟨false,472257603⟩⟩, ⟨⟨true,48485888⟩,⟨true,48342112⟩⟩,
        ⟨⟨false,5181114⟩,⟨false,5199579⟩⟩, ⟨⟨true,551337⟩,⟨true,548426⟩⟩,
        ⟨⟨false,59740⟩,⟨false,60753⟩⟩, ⟨⟨true,6890⟩,⟨true,6089⟩⟩,
        ⟨⟨false,432⟩,⟨false,1212⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5550961484723⟩,⟨false,5557659413855⟩⟩, [
        ⟨⟨false,5516130368470⟩,⟨false,5522834248545⟩⟩,
        ⟨⟨true,619271851953⟩,⟨true,618040951872⟩⟩,
        ⟨⟨false,69339994140⟩,⟨false,69532653494⟩⟩, ⟨⟨true,7817692670⟩,⟨true,7789836012⟩⟩,
        ⟨⟨false,876282418⟩,⟨false,880124404⟩⟩, ⟨⟨true,99215110⟩,⟨true,98701467⟩⟩,
        ⟨⟨false,11131611⟩,⟨false,11198816⟩⟩, ⟨⟨true,1265676⟩,⟨true,1256996⟩⟩,
        ⟨⟨false,142103⟩,⟨false,143241⟩⟩, ⟨⟨true,16246⟩,⟨true,16070⟩⟩,
        ⟨⟨false,1797⟩,⟨false,1866⟩⟩, ⟨⟨true,236⟩,⟨true,181⟩⟩], [
        ⟨⟨false,5550961484723⟩,⟨false,5557659413855⟩⟩,
        ⟨⟨true,623187347634⟩,⟨true,621954001878⟩⟩,
        ⟨⟨false,69780178590⟩,⟨false,69973468017⟩⟩, ⟨⟨true,7867385441⟩,⟨true,7839417299⟩⟩,
        ⟨⟨false,881874281⟩,⟨false,885733469⟩⟩, ⟨⟨true,99849036⟩,⟨true,99332922⟩⟩,
        ⟨⟨false,11203004⟩,⟨false,11270554⟩⟩, ⟨⟨true,1273805⟩,⟨true,1265078⟩⟩,
        ⟨⟨false,143019⟩,⟨false,144161⟩⟩, ⟨⟨true,16350⟩,⟨true,16175⟩⟩,
        ⟨⟨false,1809⟩,⟨false,1879⟩⟩, ⟨⟨true,237⟩,⟨true,182⟩⟩, ⟨⟨true,3⟩,⟨false,51⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9045500700090⟩,⟨false,9055896433557⟩⟩, [
        ⟨⟨false,8993994153175⟩,⟨false,9004403003024⟩⟩,
        ⟨⟨true,959508144779⟩,⟨true,957627816745⟩⟩,
        ⟨⟨false,102557467526⟩,⟨false,102842246437⟩⟩,
        ⟨⟨true,11084559728⟩,⟨true,11044829076⟩⟩, ⟨⟨false,1195796636⟩,⟨false,1201088175⟩⟩,
        ⟨⟨true,130803737⟩,⟨true,130119162⟩⟩, ⟨⟨false,14226087⟩,⟨false,14312998⟩⟩,
        ⟨⟨true,1573215⟩,⟨true,1562273⟩⟩, ⟨⟨false,172255⟩,⟨false,173674⟩⟩,
        ⟨⟨true,19284⟩,⟨true,19033⟩⟩, ⟨⟨false,2068⟩,⟨false,2191⟩⟩, ⟨⟨true,292⟩,⟨true,184⟩⟩], [
        ⟨⟨false,9045500700090⟩,⟨false,9055896433557⟩⟩,
        ⟨⟨true,965058409789⟩,⟨true,963174911373⟩⟩,
        ⟨⟨false,103158053124⟩,⟨false,103443675490⟩⟩,
        ⟨⟨true,11150059991⟩,⟨true,11110182672⟩⟩, ⟨⟨false,1202942005⟩,⟨false,1208255640⟩⟩,
        ⟨⟨true,131591558⟩,⟨true,130903882⟩⟩, ⟨⟨false,14312623⟩,⟨false,14399954⟩⟩,
        ⟨⟨true,1582851⟩,⟨true,1571856⟩⟩, ⟨⟨false,173318⟩,⟨false,174745⟩⟩,
        ⟨⟨true,19405⟩,⟨true,19152⟩⟩, ⟨⟨false,2081⟩,⟨false,2206⟩⟩, ⟨⟨true,293⟩,⟨true,186⟩⟩,
        ⟨⟨true,19⟩,⟨false,83⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11225967902721⟩,⟨false,11238347385805⟩⟩, [
        ⟨⟨false,11166903074583⟩,⟨false,11179301190265⟩⟩,
        ⟨⟨true,1140536517637⟩,⟨true,1138320031174⟩⟩,
        ⟨⟨false,117620799809⟩,⟨false,117948113153⟩⟩,
        ⟨⟨true,12348186366⟩,⟨true,12303664995⟩⟩, ⟨⟨false,1301250767⟩,⟨false,1307049205⟩⟩,
        ⟨⟨true,139710214⟩,⟨true,138974020⟩⟩, ⟨⟨false,14971315⟩,⟨false,15063377⟩⟩,
        ⟨⟨true,1636591⟩,⟨true,1625118⟩⟩, ⟨⟨false,177546⟩,⟨false,179058⟩⟩,
        ⟨⟨true,19762⟩,⟨true,19459⟩⟩, ⟨⟨false,2081⟩,⟨false,2253⟩⟩, ⟨⟨true,324⟩,⟨true,168⟩⟩], [
        ⟨⟨false,11225967902721⟩,⟨false,11238347385805⟩⟩,
        ⟨⟨true,1146718588133⟩,⟨true,1144498772455⟩⟩,
        ⟨⟨false,118274299572⟩,⟨false,118602522550⟩⟩,
        ⟨⟨true,12418139889⟩,⟨true,12373461766⟩⟩, ⟨⟨false,1308770089⟩,⟨false,1314591855⟩⟩,
        ⟨⟨true,140529717⟩,⟨true,139790284⟩⟩, ⟨⟨false,15060520⟩,⟨false,15153016⟩⟩,
        ⟨⟨true,1646454⟩,⟨true,1634927⟩⟩, ⟨⟨false,178630⟩,⟨false,180147⟩⟩,
        ⟨⟨true,19888⟩,⟨true,19580⟩⟩, ⟨⟨false,2094⟩,⟨false,2268⟩⟩, ⟨⟨true,325⟩,⟨true,170⟩⟩,
        ⟨⟨true,35⟩,⟨false,115⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12574456049735⟩,⟨false,12587862367631⟩⟩, [
        ⟨⟨false,12512205006185⟩,⟨false,12525633470014⟩⟩,
        ⟨⟨true,1232976566996⟩,⟨true,1230588851636⟩⟩,
        ⟨⟨false,123972650484⟩,⟨false,124318839716⟩⟩,
        ⟨⟨true,12788846858⟩,⟨true,12742519983⟩⟩, ⟨⟨false,1331678995⟩,⟨false,1337638222⟩⟩,
        ⟨⟨true,141840955⟩,⟨true,141091012⟩⟩, ⟨⟨false,15119073⟩,⟨false,15212311⟩⟩,
        ⟨⟨true,1647050⟩,⟨true,1635449⟩⟩, ⟨⟨false,178247⟩,⟨false,179818⟩⟩,
        ⟨⟨true,19837⟩,⟨true,19485⟩⟩, ⟨⟨false,2065⟩,⟨false,2285⟩⟩, ⟨⟨true,356⟩,⟨true,152⟩⟩], [
        ⟨⟨false,12574456049735⟩,⟨false,12587862367631⟩⟩,
        ⟨⟨true,1239378786192⟩,⟨true,1236987732596⟩⟩,
        ⟨⟨false,124641413835⟩,⟨false,124988531176⟩⟩,
        ⟨⟨true,12859864889⟩,⟨true,12813378705⟩⟩, ⟨⟨false,1339272448⟩,⟨false,1345255271⟩⟩,
        ⟨⟨true,142665675⟩,⟨true,141912464⟩⟩, ⟨⟨false,15208644⟩,⟨false,15302316⟩⟩,
        ⟨⟨true,1656941⟩,⟨true,1645282⟩⟩, ⟨⟨false,179333⟩,⟨false,180909⟩⟩,
        ⟨⟨true,19963⟩,⟨true,19606⟩⟩, ⟨⟨false,2078⟩,⟨false,2300⟩⟩, ⟨⟨true,357⟩,⟨true,154⟩⟩,
        ⟨⟨true,51⟩,⟨false,147⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13401031764946⟩,⟨false,13414944967439⟩⟩, [
        ⟨⟨false,13337569303506⟩,⟨false,13351506582689⟩⟩,
        ⟨⟨true,1277574571600⟩,⟨true,1275100883607⟩⟩,
        ⟨⟨false,126387773865⟩,⟨false,126741899402⟩⟩,
        ⟨⟨true,12921273878⟩,⟨true,12874329999⟩⟩, ⟨⟨false,1338913472⟩,⟨false,1344916976⟩⟩,
        ⟨⟨true,142243222⟩,⟨true,141490214⟩⟩, ⟨⟨false,15141202⟩,⟨false,15234673⟩⟩,
        ⟨⟨true,1648322⟩,⟨true,1636658⟩⟩, ⟨⟨false,178293⟩,⟨false,179914⟩⟩,
        ⟨⟨true,19869⟩,⟨true,19469⟩⟩, ⟨⟨false,2049⟩,⟨false,2317⟩⟩, ⟨⟨true,388⟩,⟨true,136⟩⟩], [
        ⟨⟨false,13401031764946⟩,⟨false,13414944967439⟩⟩,
        ⟨⟨true,1284042893681⟩,⟨true,1281565880154⟩⟩,
        ⟨⟨false,127060166032⟩,⟨false,127415224201⟩⟩,
        ⟨⟨true,12992492704⟩,⟨true,12945388968⟩⟩, ⟨⟨false,1346518030⟩,⟨false,1352545182⟩⟩,
        ⟨⟨true,143068563⟩,⟨true,142312283⟩⟩, ⟨⟨false,15230807⟩,⟨false,15324711⟩⟩,
        ⟨⟨true,1658213⟩,⟨true,1646496⟩⟩, ⟨⟨false,179379⟩,⟨false,181005⟩⟩,
        ⟨⟨true,19995⟩,⟨true,19590⟩⟩, ⟨⟨false,2062⟩,⟨false,2332⟩⟩, ⟨⟨true,389⟩,⟨true,138⟩⟩,
        ⟨⟨true,67⟩,⟨false,179⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13903207913863⟩,⟨false,13917354664080⟩⟩, [
        ⟨⟨false,13839354256052⟩,⟨false,13853525993047⟩⟩,
        ⟨⟨true,1297282238387⟩,⟨true,1294765719351⟩⟩,
        ⟨⟨false,127167397628⟩,⟨false,127524606569⟩⟩,
        ⟨⟨true,12952704114⟩,⟨true,12905579009⟩⟩, ⟨⟨false,1340178890⟩,⟨false,1346192183⟩⟩,
        ⟨⟨true,142295474⟩,⟨true,141541931⟩⟩, ⟨⟨false,15143312⟩,⟨false,15236852⟩⟩,
        ⟨⟨true,1648436⟩,⟨true,1636722⟩⟩, ⟨⟨false,178277⟩,⟨false,179946⟩⟩,
        ⟨⟨true,19901⟩,⟨true,19453⟩⟩, ⟨⟨false,2033⟩,⟨false,2349⟩⟩, ⟨⟨true,420⟩,⟨true,120⟩⟩], [
        ⟨⟨false,13903207913863⟩,⟨false,13917354664080⟩⟩,
        ⟨⟨true,1303766233164⟩,⟨true,1301246395727⟩⟩,
        ⟨⟨false,127840424746⟩,⟨false,128198567261⟩⟩,
        ⟨⟨true,13023948988⟩,⟨true,12976663939⟩⟩, ⟨⟨false,1347784518⟩,⟨false,1353821465⟩⟩,
        ⟨⟨true,143120857⟩,⟨true,142364041⟩⟩, ⟨⟨false,15232921⟩,⟨false,15326894⟩⟩,
        ⟨⟨true,1658327⟩,⟨true,1646560⟩⟩, ⟨⟨false,179363⟩,⟨false,181037⟩⟩,
        ⟨⟨true,20027⟩,⟨true,19574⟩⟩, ⟨⟨false,2046⟩,⟨false,2364⟩⟩, ⟨⟨true,421⟩,⟨true,122⟩⟩,
        ⟨⟨true,83⟩,⟨false,211⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14205597933405⟩,⟨false,14219840535872⟩⟩, [
        ⟨⟨false,14141651368844⟩,⟨false,14155919300075⟩⟩,
        ⟨⟨true,1304669176489⟩,⟨true,1302131227070⟩⟩,
        ⟨⟨false,127352318172⟩,⟨false,127710566013⟩⟩,
        ⟨⟨true,12957511789⟩,⟨true,12910346389⟩⟩, ⟨⟨false,1340304626⟩,⟨false,1346319383⟩⟩,
        ⟨⟨true,142298923⟩,⟨true,141545294⟩⟩, ⟨⟨false,15143380⟩,⟨false,15236971⟩⟩,
        ⟨⟨true,1648468⟩,⟨true,1636706⟩⟩, ⟨⟨false,178261⟩,⟨false,179978⟩⟩,
        ⟨⟨true,19933⟩,⟨true,19437⟩⟩, ⟨⟨false,2017⟩,⟨false,2381⟩⟩, ⟨⟨true,452⟩,⟨true,104⟩⟩], [
        ⟨⟨false,14205597933405⟩,⟨false,14219840535872⟩⟩,
        ⟨⟨true,1311155564582⟩,⟨true,1308614298480⟩⟩,
        ⟨⟨false,128025408458⟩,⟨false,128384590023⟩⟩,
        ⟨⟨true,13028758371⟩,⟨true,12981433020⟩⟩, ⟨⟨false,1347910299⟩,⟨false,1353948712⟩⟩,
        ⟨⟨true,143124307⟩,⟨true,142367405⟩⟩, ⟨⟨false,15232989⟩,⟨false,15327013⟩⟩,
        ⟨⟨true,1658359⟩,⟨true,1646544⟩⟩, ⟨⟨false,179347⟩,⟨false,181069⟩⟩,
        ⟨⟨true,20059⟩,⟨true,19558⟩⟩, ⟨⟨false,2030⟩,⟨false,2396⟩⟩, ⟨⟨true,453⟩,⟨true,106⟩⟩,
        ⟨⟨true,99⟩,⟨false,243⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14386072810154⟩,⟨false,14400345906882⟩⟩, [
        ⟨⟨false,14322116434721⟩,⟨false,14336414930641⟩⟩,
        ⟨⟨true,1306386744735⟩,⟨true,1303837823827⟩⟩,
        ⟨⟨false,127371750994⟩,⟨false,127730234253⟩⟩,
        ⟨⟨true,12957759651⟩,⟨true,12910589828⟩⟩, ⟨⟨false,1340307832⟩,⟨false,1346322702⟩⟩,
        ⟨⟨true,142298996⟩,⟨true,141545319⟩⟩, ⟨⟨false,15143364⟩,⟨false,15237003⟩⟩,
        ⟨⟨true,1648500⟩,⟨true,1636690⟩⟩, ⟨⟨false,178245⟩,⟨false,180010⟩⟩,
        ⟨⟨true,19965⟩,⟨true,19421⟩⟩, ⟨⟨false,2001⟩,⟨false,2413⟩⟩, ⟨⟨true,484⟩,⟨true,88⟩⟩], [
        ⟨⟨false,14386072810154⟩,⟨false,14400345906882⟩⟩,
        ⟨⟨true,1312873255654⟩,⟨true,1310321018071⟩⟩,
        ⟨⟨false,128044842902⟩,⟨false,128404259902⟩⟩,
        ⟨⟨true,13029006256⟩,⟨true,12981676483⟩⟩, ⟨⟨false,1347913505⟩,⟨false,1353952031⟩⟩,
        ⟨⟨true,143124380⟩,⟨true,142367430⟩⟩, ⟨⟨false,15232973⟩,⟨false,15327045⟩⟩,
        ⟨⟨true,1658391⟩,⟨true,1646528⟩⟩, ⟨⟨false,179331⟩,⟨false,181101⟩⟩,
        ⟨⟨true,20091⟩,⟨true,19542⟩⟩, ⟨⟨false,2014⟩,⟨false,2428⟩⟩, ⟨⟨true,485⟩,⟨true,90⟩⟩,
        ⟨⟨true,115⟩,⟨false,275⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14492824287210⟩,⟨false,14507114421714⟩⟩, [
        ⟨⟨false,14428865289386⟩,⟨false,14443180851078⟩⟩,
        ⟨⟨true,1305801914357⟩,⟨true,1303246709486⟩⟩,
        ⟨⟨false,127376929051⟩,⟨false,127735489539⟩⟩,
        ⟨⟨true,12957708107⟩,⟨true,12910537152⟩⟩, ⟨⟨false,1340308365⟩,⟨false,1346323294⟩⟩,
        ⟨⟨true,142299009⟩,⟨true,141545284⟩⟩, ⟨⟨false,15143348⟩,⟨false,15237035⟩⟩,
        ⟨⟨true,1648517⟩,⟨true,1636659⟩⟩, ⟨⟨false,178229⟩,⟨false,180042⟩⟩,
        ⟨⟨true,19982⟩,⟨true,19390⟩⟩, ⟨⟨false,1985⟩,⟨false,2445⟩⟩, ⟨⟨true,501⟩,⟨true,57⟩⟩], [
        ⟨⟨false,14492824287210⟩,⟨false,14507114421714⟩⟩,
        ⟨⟨true,1312288399099⟩,⟨true,1309729877796⟩⟩,
        ⟨⟨false,128050021239⟩,⟨false,128409515467⟩⟩,
        ⟨⟨true,13028954706⟩,⟨true,12981623803⟩⟩, ⟨⟨false,1347914038⟩,⟨false,1353952623⟩⟩,
        ⟨⟨true,143124393⟩,⟨true,142367395⟩⟩, ⟨⟨false,15232957⟩,⟨false,15327077⟩⟩,
        ⟨⟨true,1658408⟩,⟨true,1646497⟩⟩, ⟨⟨false,179315⟩,⟨false,181133⟩⟩,
        ⟨⟨true,20108⟩,⟨true,19511⟩⟩, ⟨⟨false,1998⟩,⟨false,2460⟩⟩, ⟨⟨true,502⟩,⟨true,59⟩⟩,
        ⟨⟨true,131⟩,⟨false,307⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14555403848974⟩,⟨false,14569713892436⟩⟩, [
        ⟨⟨false,14491430970292⟩,⟨false,14505766513338⟩⟩,
        ⟨⟨true,1304515906788⟩,⟨true,1301956575171⟩⟩,
        ⟨⟨false,127404535502⟩,⟨false,127763254607⟩⟩,
        ⟨⟨true,12957091642⟩,⟨true,12909915432⟩⟩, ⟨⟨false,1340322602⟩,⟨false,1346337725⟩⟩,
        ⟨⟨true,142298694⟩,⟨true,141544915⟩⟩, ⟨⟨false,15143335⟩,⟨false,15237070⟩⟩,
        ⟨⟨true,1648533⟩,⟨true,1636627⟩⟩, ⟨⟨false,178213⟩,⟨false,180074⟩⟩,
        ⟨⟨true,19998⟩,⟨true,19358⟩⟩, ⟨⟨false,1969⟩,⟨false,2477⟩⟩, ⟨⟨true,517⟩,⟨true,25⟩⟩], [
        ⟨⟨false,14555403848974⟩,⟨false,14569713892436⟩⟩,
        ⟨⟨true,1311002081523⟩,⟨true,1308439434318⟩⟩,
        ⟨⟨false,128077634859⟩,⟨false,128437287704⟩⟩,
        ⟨⟨true,13028338071⟩,⟨true,12981001909⟩⟩, ⟨⟨false,1347928278⟩,⟨false,1353967057⟩⟩,
        ⟨⟨true,143124078⟩,⟨true,142367026⟩⟩, ⟨⟨false,15232944⟩,⟨false,15327112⟩⟩,
        ⟨⟨true,1658424⟩,⟨true,1646465⟩⟩, ⟨⟨false,179299⟩,⟨false,181165⟩⟩,
        ⟨⟨true,20124⟩,⟨true,19479⟩⟩, ⟨⟨false,1982⟩,⟨false,2492⟩⟩, ⟨⟨true,518⟩,⟨true,27⟩⟩,
        ⟨⟨true,147⟩,⟨false,339⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14591764201852⟩,⟨false,14606091744037⟩⟩, [
        ⟨⟨false,14527767717651⟩,⟨false,14542120832609⟩⟩,
        ⟨⟨true,1303218217580⟩,⟨true,1300656058210⟩⟩,
        ⟨⟨false,127451565241⟩,⟨false,127810468276⟩⟩,
        ⟨⟨true,12955362419⟩,⟨true,12908176625⟩⟩, ⟨⟨false,1340387050⟩,⟨false,1346402678⟩⟩,
        ⟨⟨true,142296281⟩,⟨true,141542434⟩⟩, ⟨⟨false,15143402⟩,⟨false,15237186⟩⟩,
        ⟨⟨true,1648549⟩,⟨true,1636595⟩⟩, ⟨⟨false,178197⟩,⟨false,180106⟩⟩,
        ⟨⟨true,20014⟩,⟨true,19326⟩⟩, ⟨⟨false,1953⟩,⟨false,2509⟩⟩, ⟨⟨true,533⟩,⟨false,7⟩⟩], [
        ⟨⟨false,14591764201852⟩,⟨false,14606091744037⟩⟩,
        ⟨⟨true,1309703524441⟩,⟨true,1307138050606⟩⟩,
        ⟨⟨false,128124696952⟩,⟨false,128484533739⟩⟩,
        ⟨⟨true,13026607628⟩,⟨true,12979261879⟩⟩, ⟨⟨false,1347992774⟩,⟨false,1354032058⟩⟩,
        ⟨⟨true,143121664⟩,⟨true,142364543⟩⟩, ⟨⟨false,15233012⟩,⟨false,15327228⟩⟩,
        ⟨⟨true,1658440⟩,⟨true,1646433⟩⟩, ⟨⟨false,179283⟩,⟨false,181197⟩⟩,
        ⟨⟨true,20140⟩,⟨true,19447⟩⟩, ⟨⟨false,1966⟩,⟨false,2524⟩⟩, ⟨⟨true,534⟩,⟨false,5⟩⟩,
        ⟨⟨true,163⟩,⟨false,371⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14612703427016⟩,⟨false,14627044558017⟩⟩, [
        ⟨⟨false,14548679508940⟩,⟨false,14563046269260⟩⟩,
        ⟨⟨true,1302152700737⟩,⟨true,1299588559857⟩⟩,
        ⟨⟨false,127506252282⟩,⟨false,127865329861⟩⟩,
        ⟨⟨true,12952535032⟩,⟨true,12905336596⟩⟩, ⟨⟨false,1340534267⟩,⟨false,1346550774⟩⟩,
        ⟨⟨true,142288583⟩,⟨true,141534635⟩⟩, ⟨⟨false,15143786⟩,⟨false,15237620⟩⟩,
        ⟨⟨true,1648552⟩,⟨true,1636549⟩⟩, ⟨⟨false,178181⟩,⟨false,180138⟩⟩,
        ⟨⟨true,20030⟩,⟨true,19294⟩⟩, ⟨⟨false,1937⟩,⟨false,2541⟩⟩, ⟨⟨true,549⟩,⟨false,39⟩⟩], [
        ⟨⟨false,14612703427016⟩,⟨false,14627044558017⟩⟩,
        ⟨⟨true,1308636589285⟩,⟨true,1306069134927⟩⟩,
        ⟨⟨false,128179457852⟩,⟨false,128539469226⟩⟩,
        ⟨⟨true,13023776365⟩,⟨true,12976417972⟩⟩, ⟨⟨false,1348140196⟩,⟨false,1354180359⟩⟩,
        ⟨⟨true,143113956⟩,⟨true,142356734⟩⟩, ⟨⟨false,15233397⟩,⟨false,15327663⟩⟩,
        ⟨⟨true,1658443⟩,⟨true,1646387⟩⟩, ⟨⟨false,179267⟩,⟨false,181229⟩⟩,
        ⟨⟨true,20156⟩,⟨true,19415⟩⟩, ⟨⟨false,1950⟩,⟨false,2556⟩⟩, ⟨⟨true,550⟩,⟨false,37⟩⟩,
        ⟨⟨true,179⟩,⟨false,403⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14624655137627⟩,⟨false,14639006084084⟩⟩, [
        ⟨⟨false,14560604831440⟩,⟨false,14574981444141⟩⟩,
        ⟨⟨true,1301362373794⟩,⟨true,1298796813571⟩⟩,
        ⟨⟨false,127558857065⟩,⟨false,127918085311⟩⟩,
        ⟨⟨true,12949018247⟩,⟨true,12901805970⟩⟩, ⟨⟨false,1340770393⟩,⟨false,1346788102⟩⟩,
        ⟨⟨true,142272683⟩,⟨true,141518592⟩⟩, ⟨⟨false,15144842⟩,⟨false,15238729⟩⟩,
        ⟨⟨true,1648503⟩,⟨true,1636451⟩⟩, ⟨⟨false,178165⟩,⟨false,180170⟩⟩,
        ⟨⟨true,20046⟩,⟨true,19262⟩⟩, ⟨⟨false,1921⟩,⟨false,2573⟩⟩, ⟨⟨true,565⟩,⟨false,71⟩⟩], [
        ⟨⟨false,14624655137627⟩,⟨false,14639006084084⟩⟩,
        ⟨⟨true,1307844498169⟩,⟨true,1305275625118⟩⟩,
        ⟨⟨false,128232181083⟩,⟨false,128592343220⟩⟩,
        ⟨⟨true,13020251589⟩,⟨true,12972879342⟩⟩, ⟨⟨false,1348376860⟩,⟨false,1354418229⟩⟩,
        ⟨⟨true,143098019⟩,⟨true,142340653⟩⟩, ⟨⟨false,15234453⟩,⟨false,15328774⟩⟩,
        ⟨⟨true,1658394⟩,⟨true,1646289⟩⟩, ⟨⟨false,179251⟩,⟨false,181261⟩⟩,
        ⟨⟨true,20172⟩,⟨true,19383⟩⟩, ⟨⟨false,1934⟩,⟨false,2588⟩⟩, ⟨⟨true,566⟩,⟨false,69⟩⟩,
        ⟨⟨true,195⟩,⟨false,435⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14631416535206⟩,⟨false,14645774230525⟩⟩, [
        ⟨⟨false,14567343609442⟩,⟨false,14581726991563⟩⟩,
        ⟨⟨true,1300811999427⟩,⟨true,1298245427447⟩⟩,
        ⟨⟨false,127603937854⟩,⟨false,127963288711⟩⟩,
        ⟨⟨true,12945314998⟩,⟨true,12898089189⟩⟩, ⟨⟨false,1341075484⟩,⟨false,1347094610⟩⟩,
        ⟨⟨true,142247497⟩,⟨true,141493220⟩⟩, ⟨⟨false,15146907⟩,⟨false,15240854⟩⟩,
        ⟨⟨true,1648354⟩,⟨true,1636251⟩⟩, ⟨⟨false,178155⟩,⟨false,180208⟩⟩,
        ⟨⟨true,20062⟩,⟨true,19230⟩⟩, ⟨⟨false,1905⟩,⟨false,2605⟩⟩, ⟨⟨true,581⟩,⟨false,103⟩⟩], [
        ⟨⟨false,14631416535206⟩,⟨false,14645774230525⟩⟩,
        ⟨⟨true,1307292265605⟩,⟨true,1304722380859⟩⟩,
        ⟨⟨false,128277414964⟩,⟨false,128637699855⟩⟩,
        ⟨⟨true,13016535689⟩,⟨true,12969149891⟩⟩, ⟨⟨false,1348682998⟩,⟨false,1354725788⟩⟩,
        ⟨⟨true,143072745⟩,⟨true,142315195⟩⟩, ⟨⟨false,15236525⟩,⟨false,15330909⟩⟩,
        ⟨⟨true,1658242⟩,⟨true,1646089⟩⟩, ⟨⟨false,179241⟩,⟨false,181299⟩⟩,
        ⟨⟨true,20188⟩,⟨true,19351⟩⟩, ⟨⟨false,1918⟩,⟨false,2620⟩⟩, ⟨⟨true,582⟩,⟨false,101⟩⟩,
        ⟨⟨true,211⟩,⟨false,467⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14635207762480⟩,⟨false,14649569930030⟩⟩, [
        ⟨⟨false,14571116921324⟩,⟨false,14585504784920⟩⟩,
        ⟨⟨true,1300445415869⟩,⟨true,1297878136010⟩⟩,
        ⟨⟨false,127639625980⟩,⟨false,127999072913⟩⟩,
        ⟨⟨true,12941833494⟩,⟨true,12894595426⟩⟩, ⟨⟨false,1341415816⟩,⟨false,1347436442⟩⟩,
        ⟨⟨true,142214178⟩,⟨true,141459684⟩⟩, ⟨⟨false,15150157⟩,⟨false,15244171⟩⟩,
        ⟨⟨true,1648055⟩,⟨true,1635903⟩⟩, ⟨⟨false,178163⟩,⟨false,180264⟩⟩,
        ⟨⟨true,20078⟩,⟨true,19198⟩⟩, ⟨⟨false,1889⟩,⟨false,2637⟩⟩, ⟨⟨true,597⟩,⟨false,135⟩⟩], [
        ⟨⟨false,14635207762480⟩,⟨false,14649569930030⟩⟩,
        ⟨⟨true,1306923934270⟩,⟨true,1304353341197⟩⟩,
        ⟨⟨false,128313273951⟩,⟨false,128673655101⟩⟩,
        ⟨⟨true,13013037449⟩,⟨true,12965639356⟩⟩, ⟨⟨false,1349024974⟩,⟨false,1355069273⟩⟩,
        ⟨⟨true,143039263⟩,⟨true,142281497⟩⟩, ⟨⟨false,15239791⟩,⟨false,15334241⟩⟩,
        ⟨⟨true,1657942⟩,⟨true,1645740⟩⟩, ⟨⟨false,179249⟩,⟨false,181355⟩⟩,
        ⟨⟨true,20204⟩,⟨true,19319⟩⟩, ⟨⟨false,1902⟩,⟨false,2652⟩⟩, ⟨⟨true,598⟩,⟨false,133⟩⟩,
        ⟨⟨true,227⟩,⟨false,499⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14637314740984⟩,⟨false,14651679786053⟩⟩, [
        ⟨⟨false,14573210519025⟩,⟨false,14587601262499⟩⟩,
        ⟨⟨true,1300209448443⟩,⟨true,1297641683859⟩⟩,
        ⟨⟨false,127666263053⟩,⟨false,128025783142⟩⟩,
        ⟨⟨true,12938821922⟩,⟨true,12891573374⟩⟩, ⟨⟨false,1341756819⟩,⟨false,1347778919⟩⟩,
        ⟨⟨true,142175525⟩,⟨true,141420791⟩⟩, ⟨⟨false,15154528⟩,⟨false,15248612⟩⟩,
        ⟨⟨true,1647579⟩,⟨true,1635376⟩⟩, ⟨⟨false,178196⟩,⟨false,180345⟩⟩,
        ⟨⟨true,20094⟩,⟨true,19166⟩⟩, ⟨⟨false,1873⟩,⟨false,2669⟩⟩, ⟨⟨true,613⟩,⟨false,167⟩⟩], [
        ⟨⟨false,14637314740984⟩,⟨false,14651679786053⟩⟩,
        ⟨⟨true,1306686453982⟩,⟨true,1304115375387⟩⟩,
        ⟨⟨false,128340082340⟩,⟨false,128700536854⟩⟩,
        ⟨⟨true,13010006451⟩,⟨true,12962597837⟩⟩, ⟨⟨false,1349368184⟩,⟨false,1355413961⟩⟩,
        ⟨⟨true,143000357⟩,⟨true,142242353⟩⟩, ⟨⟨false,15244189⟩,⟨false,15338711⟩⟩,
        ⟨⟨true,1657463⟩,⟨true,1645209⟩⟩, ⟨⟨false,179282⟩,⟨false,181437⟩⟩,
        ⟨⟨true,20220⟩,⟨true,19287⟩⟩, ⟨⟨false,1886⟩,⟨false,2684⟩⟩, ⟨⟨true,614⟩,⟨false,165⟩⟩,
        ⟨⟨true,243⟩,⟨false,531⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,471219269047⟩,⟨true,461402200942⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,471219269047⟩,⟨true,461402200942⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z32B0
