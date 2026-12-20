import Discharge.CalEarly.P3Z102D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z102B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z102D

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

private def midA : Iv := ⟨⟨false,22750139646186⟩,⟨false,22752179474802⟩⟩
private def halfA : Iv := ⟨⟨false,4017121266143⟩,⟨false,4017184705677⟩⟩
private def midB : Iv := ⟨⟨false,30769658070373⟩,⟨false,30770709704447⟩⟩
private def halfB : Iv := ⟨⟨false,4001345523969⟩,⟨false,4002397158043⟩⟩
private def midDiff : Iv := ⟨⟨true,8019518424188⟩,⟨true,8018530229642⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142394279509⟩,⟨true,4142335430136⟩⟩,
    ⟨⟨false,132077680749⟩,⟨false,132078611510⟩⟩, ⟨⟨false,1182656066⟩,⟨false,1182747016⟩⟩,
    ⟨⟨true,13610386⟩,⟨true,13610251⟩⟩, ⟨⟨true,1050624⟩,⟨true,1050531⟩⟩,
    ⟨⟨false,10869⟩,⟨false,10874⟩⟩, ⟨⟨false,1370⟩,⟨false,1374⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142338458792⟩,⟨false,4142391286561⟩⟩,
    ⟨⟨false,126927189831⟩,⟨false,126963227233⟩⟩, ⟨⟨false,1365686957⟩,⟨false,1366361536⟩⟩,
    ⟨⟨true,10801746⟩,⟨true,10788736⟩⟩, ⟨⟨true,1143734⟩,⟨true,1142431⟩⟩,
    ⟨⟨false,3668⟩,⟨false,3691⟩⟩, ⟨⟨false,1627⟩,⟨false,1636⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1857807642981⟩,⟨false,1858420893753⟩⟩, [
        ⟨⟨false,1846140309398⟩,⟨false,1846760244258⟩⟩,
        ⟨⟨true,207159139080⟩,⟨true,206983588721⟩⟩,
        ⟨⟨false,23238287463⟩,⟨false,23270137512⟩⟩, ⟨⟨true,2617520896⟩,⟨true,2612548548⟩⟩,
        ⟨⟨false,294110666⟩,⟨false,294830153⟩⟩, ⟨⟨true,33253520⟩,⟨true,33154038⟩⟩,
        ⟨⟨false,3742247⟩,⟨false,3755617⟩⟩, ⟨⟨true,424723⟩,⟨true,422941⟩⟩,
        ⟨⟨false,47849⟩,⟨false,48106⟩⟩, ⟨⟨true,5475⟩,⟨true,5399⟩⟩,
        ⟨⟨false,589⟩,⟨false,644⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1857807642981⟩,⟨false,1858420893753⟩⟩,
        ⟨⟨true,208470789130⟩,⟨true,208295291018⟩⟩,
        ⟨⟨false,23385955040⟩,⟨false,23417879404⟩⟩, ⟨⟨true,2634184659⟩,⟨true,2629194722⟩⟩,
        ⟨⟨false,295989618⟩,⟨false,296712151⟩⟩, ⟨⟨true,33466350⟩,⟨true,33366400⟩⟩,
        ⟨⟨false,3766283⟩,⟨false,3779714⟩⟩, ⟨⟨true,427454⟩,⟨true,425662⟩⟩,
        ⟨⟨false,48157⟩,⟨false,48415⟩⟩, ⟨⟨true,5511⟩,⟨true,5434⟩⟩,
        ⟨⟨false,594⟩,⟨false,650⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3207716326327⟩,⟨false,3208723756334⟩⟩, [
        ⟨⟨false,3189616805693⟩,⟨false,3190635672327⟩⟩,
        ⟨⟨true,338388843826⟩,⟨true,338097252062⟩⟩,
        ⟨⟨false,36057490236⟩,⟨false,36108394019⟩⟩, ⟨⟨true,3875786906⟩,⟨true,3868176493⟩⟩,
        ⟨⟨false,417318378⟩,⟨false,418374138⟩⟩, ⟨⟨true,45405377⟩,⟨true,45265034⟩⟩,
        ⟨⟨false,4934779⟩,⟨false,4952983⟩⟩, ⟨⟨true,542921⟩,⟨true,540551⟩⟩,
        ⟨⟨false,59450⟩,⟨false,59812⟩⟩, ⟨⟨true,6658⟩,⟨true,6524⟩⟩,
        ⟨⟨false,678⟩,⟨false,784⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3207716326327⟩,⟨false,3208723756334⟩⟩,
        ⟨⟨true,340330447140⟩,⟨true,340038985277⟩⟩,
        ⟨⟨false,36266979676⟩,⟨false,36317989027⟩⟩, ⟨⟨true,3898534623⟩,⟨true,3890899650⟩⟩,
        ⟨⟨false,419795722⟩,⟨false,420855607⟩⟩, ⟨⟨true,45677374⟩,⟨true,45536422⟩⟩,
        ⟨⟨false,4964649⟩,⟨false,4982930⟩⟩, ⟨⟨true,546231⟩,⟨true,543849⟩⟩,
        ⟨⟨false,59814⟩,⟨false,60176⟩⟩, ⟨⟨true,6697⟩,⟨true,6566⟩⟩,
        ⟨⟨false,683⟩,⟨false,790⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4180434984046⟩,⟨false,4181689447823⟩⟩, [
        ⟨⟨false,4158977855827⟩,⟨false,4160246944624⟩⟩,
        ⟨⟨true,418920751129⟩,⟨true,418552783873⟩⟩,
        ⟨⟨false,42752258835⟩,⟨false,42814264652⟩⟩, ⟨⟨true,4435601458⟩,⟨true,4426658812⟩⟩,
        ⟨⟨false,464022934⟩,⟨false,465224946⟩⟩, ⟨⟨true,49335935⟩,⟨true,49180316⟩⟩,
        ⟨⟨false,5263766⟩,⟨false,5283542⟩⟩, ⟨⟨true,570799⟩,⟨true,568246⟩⟩,
        ⟨⟨false,61765⟩,⟨false,62189⟩⟩, ⟨⟨true,6883⟩,⟨true,6697⟩⟩,
        ⟨⟨false,671⟩,⟨false,825⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4180434984046⟩,⟨false,4181689447823⟩⟩,
        ⟨⟨true,421142388596⟩,⟨true,420774612938⟩⟩,
        ⟨⟨false,42985172192⟩,⟨false,43047295917⟩⟩, ⟨⟨true,4460315372⟩,⟨true,4451345639⟩⟩,
        ⟨⟨false,466665289⟩,⟨false,467871765⟩⟩, ⟨⟨true,49621874⟩,⟨true,49465599⟩⟩,
        ⟨⟨false,5294812⟩,⟨false,5314667⟩⟩, ⟨⟨true,574207⟩,⟨true,571644⟩⟩,
        ⟨⟨false,62137⟩,⟨false,62562⟩⟩, ⟨⟨true,6923⟩,⟨true,6741⟩⟩,
        ⟨⟨false,676⟩,⟨false,832⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4875538219737⟩,⟨false,4876942802981⟩⟩, [
        ⟨⟨false,4852451304270⟩,⟨false,4853872523840⟩⟩,
        ⟨⟨true,466358968880⟩,⟨true,465940815635⟩⟩,
        ⟨⟨false,46002818514⟩,⟨false,46071078961⟩⟩, ⟨⟨true,4660035169⟩,⟨true,4650462487⟩⟩,
        ⟨⟨false,479488225⟩,⟨false,480747984⟩⟩, ⟨⟨true,50413441⟩,⟨true,50252782⟩⟩,
        ⟨⟨false,5338378⟩,⟨false,5358611⟩⟩, ⟨⟨true,576066⟩,⟨true,573435⟩⟩,
        ⟨⟨false,62106⟩,⟨false,62582⟩⟩, ⟨⟨true,6932⟩,⟨true,6698⟩⟩,
        ⟨⟨false,655⟩,⟨false,857⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4875538219737⟩,⟨false,4876942802981⟩⟩,
        ⟨⟨true,468692781122⟩,⟨true,468274857410⟩⟩,
        ⟨⟨false,46243486050⟩,⟨false,46311868920⟩⟩, ⟨⟨true,4685287635⟩,⟨true,4675687049⟩⟩,
        ⟨⟨false,482167997⟩,⟨false,483432316⟩⟩, ⟨⟨true,50702007⟩,⟨true,50540676⟩⟩,
        ⟨⟨false,5369607⟩,⟨false,5389919⟩⟩, ⟨⟨true,579486⟩,⟨true,576846⟩⟩,
        ⟨⟨false,62480⟩,⟨false,62956⟩⟩, ⟨⟨true,6972⟩,⟨true,6742⟩⟩,
        ⟨⟨false,660⟩,⟨false,864⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5368133880897⟩,⟨false,5369626155686⟩⟩, [
        ⟨⟨false,5344334002180⟩,⟨false,5345844089223⟩⟩,
        ⟨⟨true,492757157490⟩,⟨true,492306011343⟩⟩,
        ⟨⟨false,47424834757⟩,⟨false,47496452462⟩⟩, ⟨⟨true,4737468425⟩,⟨true,4727624905⟩⟩,
        ⟨⟨false,483699772⟩,⟨false,484979348⟩⟩, ⟨⟨true,50645987⟩,⟨true,50483925⟩⟩,
        ⟨⟨false,5351115⟩,⟨false,5371476⟩⟩, ⟨⟨true,576803⟩,⟨true,574117⟩⟩,
        ⟨⟨false,62121⟩,⟨false,62645⟩⟩, ⟨⟨true,6964⟩,⟨true,6682⟩⟩,
        ⟨⟨false,639⟩,⟨false,889⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5368133880897⟩,⟨false,5369626155686⟩⟩,
        ⟨⟨true,495129638172⟩,⟨true,494678740421⟩⟩,
        ⟨⟨false,47667613866⟩,⟨false,47739355494⟩⟩, ⟨⟨true,4762837013⟩,⟨true,4752965367⟩⟩,
        ⟨⟨false,486385939⟩,⟨false,487670096⟩⟩, ⟨⟨true,50934910⟩,⟨true,50772173⟩⟩,
        ⟨⟨false,5382365⟩,⟨false,5402804⟩⟩, ⟨⟨true,580223⟩,⟨true,577530⟩⟩,
        ⟨⟨false,62495⟩,⟨false,63019⟩⟩, ⟨⟨true,7004⟩,⟨true,6726⟩⟩,
        ⟨⟨false,644⟩,⟨false,896⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5714321125147⟩,⟨false,5715861907200⟩⟩, [
        ⟨⟨false,5690256931389⟩,⟨false,5691816142849⟩⟩,
        ⟨⟨true,506199934753⟩,⟨true,505727027037⟩⟩,
        ⟨⟨false,47951802940⟩,⟨false,48025088819⟩⟩, ⟨⟨true,4758496132⟩,⟨true,4748552663⟩⟩,
        ⟨⟨false,484539800⟩,⟨false,485824824⟩⟩, ⟨⟨true,50680337⟩,⟨true,50517965⟩⟩,
        ⟨⟨false,5352487⟩,⟨false,5372905⟩⟩, ⟨⟨true,576886⟩,⟨true,574150⟩⟩,
        ⟨⟨false,62105⟩,⟨false,62677⟩⟩, ⟨⟨true,6996⟩,⟨true,6666⟩⟩,
        ⟨⟨false,623⟩,⟨false,921⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5714321125147⟩,⟨false,5715861907200⟩⟩,
        ⟨⟨true,508582904956⟩,⟨true,508110252836⟩⟩,
        ⟨⟨false,48195003383⟩,⟨false,48268413614⟩⟩, ⟨⟨true,4783881849⟩,⟨true,4773910204⟩⟩,
        ⟨⟨false,487226664⟩,⟨false,488516273⟩⟩, ⟨⟨true,50969288⟩,⟨true,50806242⟩⟩,
        ⟨⟨false,5383738⟩,⟨false,5404236⟩⟩, ⟨⟨true,580306⟩,⟨true,577563⟩⟩,
        ⟨⟨false,62479⟩,⟨false,63051⟩⟩, ⟨⟨true,7036⟩,⟨true,6710⟩⟩,
        ⟨⟨false,628⟩,⟨false,928⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5955595249275⟩,⟨false,5957160705248⟩⟩, [
        ⟨⟨false,5931459489162⟩,⟨false,5933043641110⟩⟩,
        ⟨⟨true,511985424228⟩,⟨true,511498074049⟩⟩,
        ⟨⟨false,48094288283⟩,⟨false,48168288497⟩⟩, ⟨⟨true,4762141291⟩,⟨true,4752170165⟩⟩,
        ⟨⟨false,484633872⟩,⟨false,485919908⟩⟩, ⟨⟨true,50682888⟩,⟨true,50520442⟩⟩,
        ⟨⟨false,5352530⟩,⟨false,5372997⟩⟩, ⟨⟨true,576918⟩,⟨true,574134⟩⟩,
        ⟨⟨false,62089⟩,⟨false,62709⟩⟩, ⟨⟨true,7028⟩,⟨true,6650⟩⟩,
        ⟨⟨false,607⟩,⟨false,953⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5955595249275⟩,⟨false,5957160705248⟩⟩,
        ⟨⟨true,514370209560⟩,⟨true,513883116661⟩⟩,
        ⟨⟨false,48337535977⟩,⟨false,48411660636⟩⟩, ⟨⟨true,4787528272⟩,⟨true,4777528962⟩⟩,
        ⟨⟨false,487320770⟩,⟨false,488611391⟩⟩, ⟨⟨true,50971840⟩,⟨true,50808719⟩⟩,
        ⟨⟨false,5383781⟩,⟨false,5404328⟩⟩, ⟨⟨true,580338⟩,⟨true,577547⟩⟩,
        ⟨⟨false,62463⟩,⟨false,63083⟩⟩, ⟨⟨true,7068⟩,⟨true,6694⟩⟩,
        ⟨⟨false,612⟩,⟨false,960⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6122354386553⟩,⟨false,6123930591599⟩⟩, [
        ⟨⟨false,6098210275218⟩,⟨false,6099805239434⟩⟩,
        ⟨⟨true,513493579263⟩,⟨true,512996560044⟩⟩,
        ⟨⟨false,48110827411⟩,⟨false,48185026600⟩⟩, ⟨⟨true,4762347001⟩,⟨true,4752372243⟩⟩,
        ⟨⟨false,484636471⟩,⟨false,485922606⟩⟩, ⟨⟨true,50682951⟩,⟨true,50520457⟩⟩,
        ⟨⟨false,5352514⟩,⟨false,5373029⟩⟩, ⟨⟨true,576950⟩,⟨true,574118⟩⟩,
        ⟨⟨false,62073⟩,⟨false,62741⟩⟩, ⟨⟨true,7060⟩,⟨true,6634⟩⟩,
        ⟨⟨false,591⟩,⟨false,985⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6122354386553⟩,⟨false,6123930591599⟩⟩,
        ⟨⟨true,515878466528⟩,⟨true,515381704620⟩⟩,
        ⟨⟨false,48354076426⟩,⟨false,48428400064⟩⟩, ⟨⟨true,4787734000⟩,⟨true,4777731057⟩⟩,
        ⟨⟨false,487323370⟩,⟨false,488614089⟩⟩, ⟨⟨true,50971903⟩,⟨true,50808734⟩⟩,
        ⟨⟨false,5383765⟩,⟨false,5404360⟩⟩, ⟨⟨true,580370⟩,⟨true,577531⟩⟩,
        ⟨⟨false,62447⟩,⟨false,63115⟩⟩, ⟨⟨true,7100⟩,⟨true,6678⟩⟩,
        ⟨⟨false,596⟩,⟨false,992⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6236652646474⟩,⟨false,6238236176338⟩⟩, [
        ⟨⟨false,6212505400260⟩,⟨false,6214107720965⟩⟩,
        ⟨⟨true,512811937851⟩,⟨true,512308364158⟩⟩,
        ⟨⟨false,48117021559⟩,⟨false,48191308310⟩⟩, ⟨⟨true,4762283470⟩,⟨true,4752307390⟩⟩,
        ⟨⟨false,484637151⟩,⟨false,485923346⟩⟩, ⟨⟨true,50682964⟩,⟨true,50520422⟩⟩,
        ⟨⟨false,5352498⟩,⟨false,5373061⟩⟩, ⟨⟨true,576967⟩,⟨true,574087⟩⟩,
        ⟨⟨false,62057⟩,⟨false,62773⟩⟩, ⟨⟨true,7077⟩,⟨true,6603⟩⟩,
        ⟨⟨false,575⟩,⟨false,1017⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6236652646474⟩,⟨false,6238236176338⟩⟩,
        ⟨⟨true,515196792872⟩,⟨true,514693476789⟩⟩,
        ⟨⟨false,48360270924⟩,⟨false,48434682131⟩⟩, ⟨⟨true,4787670463⟩,⟨true,4777666200⟩⟩,
        ⟨⟨false,487324050⟩,⟨false,488614829⟩⟩, ⟨⟨true,50971916⟩,⟨true,50808699⟩⟩,
        ⟨⟨false,5383749⟩,⟨false,5404392⟩⟩, ⟨⟨true,580387⟩,⟨true,577500⟩⟩,
        ⟨⟨false,62431⟩,⟨false,63147⟩⟩, ⟨⟨true,7117⟩,⟨true,6647⟩⟩,
        ⟨⟨false,580⟩,⟨false,1024⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6314341651955⟩,⟨false,6315933441113⟩⟩, [
        ⟨⟨false,6290176392048⟩,⟨false,6291787058932⟩⟩,
        ⟨⟨true,511177817108⟩,⟨true,510669739035⟩⟩,
        ⟨⟨false,48152866840⟩,⟨false,48227334382⟩⟩, ⟨⟨true,4761467071⟩,⟨true,4751484702⟩⟩,
        ⟨⟨false,484656357⟩,⟨false,485942776⟩⟩, ⟨⟨true,50682522⟩,⟨true,50519929⟩⟩,
        ⟨⟨false,5352488⟩,⟨false,5373099⟩⟩, ⟨⟨true,576983⟩,⟨true,574055⟩⟩,
        ⟨⟨false,62041⟩,⟨false,62805⟩⟩, ⟨⟨true,7093⟩,⟨true,6571⟩⟩,
        ⟨⟨false,559⟩,⟨false,1049⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6314341651955⟩,⟨false,6315933441113⟩⟩,
        ⟨⟨true,513562261735⟩,⟨true,513054442404⟩⟩,
        ⟨⟨false,48396125860⟩,⟨false,48470717864⟩⟩, ⟨⟨true,4786853833⟩,⟨true,4776843279⟩⟩,
        ⟨⟨false,487343261⟩,⟨false,488634264⟩⟩, ⟨⟨true,50971474⟩,⟨true,50808206⟩⟩,
        ⟨⟨false,5383739⟩,⟨false,5404430⟩⟩, ⟨⟨true,580403⟩,⟨true,577468⟩⟩,
        ⟨⟨false,62415⟩,⟨false,63179⟩⟩, ⟨⟨true,7133⟩,⟨true,6615⟩⟩,
        ⟨⟨false,564⟩,⟨false,1056⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6366708767285⟩,⟨false,6368308351370⟩⟩, [
        ⟨⟨false,6342508641377⟩,⟨false,6344127203823⟩⟩,
        ⟨⟨true,509284400449⟩,⟨true,508773192070⟩⟩,
        ⟨⟨false,48222365926⟩,⟨false,48297049095⟩⟩, ⟨⟨true,4758880077⟩,⟨true,4748885932⟩⟩,
        ⟨⟨false,484753931⟩,⟨false,486040984⟩⟩, ⟨⟨true,50678816⟩,⟨true,50516148⟩⟩,
        ⟨⟨false,5352609⟩,⟨false,5373268⟩⟩, ⟨⟨true,576999⟩,⟨true,574023⟩⟩,
        ⟨⟨false,62025⟩,⟨false,62837⟩⟩, ⟨⟨true,7109⟩,⟨true,6539⟩⟩,
        ⟨⟨false,543⟩,⟨false,1081⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6366708767285⟩,⟨false,6368308351370⟩⟩,
        ⟨⟨true,511667547249⟩,⟨true,511156599452⟩⟩,
        ⟨⟨false,48465673910⟩,⟨false,48540481538⟩⟩, ⟨⟨true,4784264968⟩,⟨true,4774242635⟩⟩,
        ⟨⟨false,487440908⟩,⟨false,488732546⟩⟩, ⟨⟨true,50967767⟩,⟨true,50804422⟩⟩,
        ⟨⟨false,5383860⟩,⟨false,5404599⟩⟩, ⟨⟨true,580419⟩,⟨true,577436⟩⟩,
        ⟨⟨false,62399⟩,⟨false,63211⟩⟩, ⟨⟨true,7149⟩,⟨true,6583⟩⟩,
        ⟨⟨false,548⟩,⟨false,1088⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6401714315689⟩,⟨false,6403320610439⟩⟩, [
        ⟨⟨false,6377467565969⟩,⟨false,6379092931903⟩⟩,
        ⟨⟨true,507487923075⟩,⟨true,506974518101⟩⟩,
        ⟨⟨false,48315350749⟩,⟨false,48390246321⟩⟩, ⟨⟨true,4754032560⟩,⟨true,4744022477⟩⟩,
        ⟨⟨false,485008405⟩,⟨false,486296591⟩⟩, ⟨⟨true,50665389⟩,⟨true,50502603⟩⟩,
        ⟨⟨false,5353302⟩,⟨false,5374013⟩⟩, ⟨⟨true,576984⟩,⟨true,573960⟩⟩,
        ⟨⟨false,62009⟩,⟨false,62869⟩⟩, ⟨⟨true,7125⟩,⟨true,6507⟩⟩,
        ⟨⟨false,527⟩,⟨false,1113⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6401714315689⟩,⟨false,6403320610439⟩⟩,
        ⟨⟨true,509868639374⟩,⟨true,509355497134⟩⟩,
        ⟨⟨false,48558786336⟩,⟨false,48633806373⟩⟩, ⟨⟨true,4779410705⟩,⟨true,4769372427⟩⟩,
        ⟨⟨false,487695739⟩,⟨false,488988511⟩⟩, ⟨⟨true,50954320⟩,⟨true,50790854⟩⟩,
        ⟨⟨false,5384555⟩,⟨false,5405344⟩⟩, ⟨⟨true,580404⟩,⟨true,577373⟩⟩,
        ⟨⟨false,62383⟩,⟨false,63243⟩⟩, ⟨⟨true,7165⟩,⟨true,6551⟩⟩,
        ⟨⟨false,532⟩,⟨false,1120⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6424919993842⟩,⟨false,6426531738837⟩⟩, [
        ⟨⟨false,6400621434037⟩,⟨false,6402252326237⟩⟩,
        ⟨⟨true,505944464378⟩,⟨true,505429506615⟩⟩,
        ⟨⟨false,48418682189⟩,⟨false,48493768036⟩⟩, ⟨⟨true,4747084691⟩,⟨true,4737056243⟩⟩,
        ⟨⟨false,485477562⟩,⟨false,486767388⟩⟩, ⟨⟨true,50633597⟩,⟨true,50470630⟩⟩,
        ⟨⟨false,5355444⟩,⟨false,5376213⟩⟩, ⟨⟨true,576861⟩,⟨true,573788⟩⟩,
        ⟨⟨false,61995⟩,⟨false,62903⟩⟩, ⟨⟨true,7141⟩,⟨true,6475⟩⟩,
        ⟨⟨false,511⟩,⟨false,1145⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6424919993842⟩,⟨false,6426531738837⟩⟩,
        ⟨⟨true,508321697130⟩,⟨true,507807004174⟩⟩,
        ⟨⟨false,48662353015⟩,⟨false,48737563368⟩⟩, ⟨⟨true,4772446879⟩,⟨true,4762390226⟩⟩,
        ⟨⟨false,488165983⟩,⟨false,489460396⟩⟩, ⟨⟨true,50922450⟩,⟨true,50758805⟩⟩,
        ⟨⟨false,5386702⟩,⟨false,5407552⟩⟩, ⟨⟨true,580281⟩,⟨true,577200⟩⟩,
        ⟨⟨false,62369⟩,⟨false,63277⟩⟩, ⟨⟨true,7181⟩,⟨true,6519⟩⟩,
        ⟨⟨false,516⟩,⟨false,1152⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6440175646319⟩,⟨false,6441791637616⟩⟩, [
        ⟨⟨false,6415825670056⟩,⟨false,6417460865967⟩⟩,
        ⟨⟨true,504697751997⟩,⟨true,504181680434⟩⟩,
        ⟨⟨false,48521201819⟩,⟨false,48596448902⟩⟩, ⟨⟨true,4738629878⟩,⟨true,4728582506⟩⟩,
        ⟨⟨false,486176832⟩,⟨false,487468700⟩⟩, ⟨⟨true,50575617⟩,⟨true,50412401⟩⟩,
        ⟨⟨false,5360242⟩,⟨false,5381082⟩⟩, ⟨⟨true,576483⟩,⟨true,573360⟩⟩,
        ⟨⟨false,62005⟩,⟨false,62961⟩⟩, ⟨⟨true,7157⟩,⟨true,6443⟩⟩,
        ⟨⟨false,495⟩,⟨false,1177⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6440175646319⟩,⟨false,6441791637616⟩⟩,
        ⟨⟨true,507070744369⟩,⟨true,506554939560⟩⟩,
        ⟨⟨false,48765223353⟩,⟨false,48840595027⟩⟩, ⟨⟨true,4763962975⟩,⟨true,4753887374⟩⟩,
        ⟨⟨false,488867674⟩,⟨false,490164134⟩⟩, ⟨⟨true,50864270⟩,⟨true,50700374⟩⟩,
        ⟨⟨false,5391519⟩,⟨false,5412438⟩⟩, ⟨⟨true,579902⟩,⟨true,576771⟩⟩,
        ⟨⟨false,62379⟩,⟨false,63335⟩⟩, ⟨⟨true,7197⟩,⟨true,6487⟩⟩,
        ⟨⟨false,500⟩,⟨false,1184⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6450121600446⟩,⟨false,6451740795651⟩⟩, [
        ⟨⟨false,6425724410937⟩,⟨false,6427362851355⟩⟩,
        ⟨⟨true,503733640093⟩,⟨true,503216756936⟩⟩,
        ⟨⟨false,48615295774⟩,⟨false,48690674553⟩⟩, ⟨⟨true,4729427713⟩,⟨true,4719362207⟩⟩,
        ⟨⟨false,487078640⟩,⟨false,488372798⟩⟩, ⟨⟨true,50487079⟩,⟨true,50323545⟩⟩,
        ⟨⟨false,5368931⟩,⟨false,5389852⟩⟩, ⟨⟨true,575648⟩,⟨true,572473⟩⟩,
        ⟨⟨false,62066⟩,⟨false,63070⟩⟩, ⟨⟨true,7173⟩,⟨true,6411⟩⟩,
        ⟨⟨false,479⟩,⟨false,1209⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6450121600446⟩,⟨false,6451740795651⟩⟩,
        ⟨⟨true,506102015015⟩,⟨true,505585400071⟩⟩,
        ⟨⟨false,48859769813⟩,⟨false,48935273313⟩⟩, ⟨⟨true,4754716370⟩,⟨true,4744622598⟩⟩,
        ⟨⟨false,489773854⟩,⟨false,491072613⟩⟩, ⟨⟨true,50775301⟩,⟨true,50611087⟩⟩,
        ⟨⟨false,5400253⟩,⟨false,5421252⟩⟩, ⟨⟨true,579062⟩,⟨true,575877⟩⟩,
        ⟨⟨false,62440⟩,⟨false,63444⟩⟩, ⟨⟨true,7213⟩,⟨true,6455⟩⟩,
        ⟨⟨false,484⟩,⟨false,1216⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6456552048856⟩,⟨false,6458173599110⟩⟩, [
        ⟨⟨false,6432113933073⟩,⟨false,6433754755543⟩⟩,
        ⟨⟨true,503012519615⟩,⟨true,502495047438⟩⟩,
        ⟨⟨false,48696806579⟩,⟨false,48772289999⟩⟩, ⟨⟨true,4720200103⟩,⟨true,4710118138⟩⟩,
        ⟨⟨false,488124883⟩,⟨false,489421453⟩⟩, ⟨⟨true,50368286⟩,⟨true,50204384⟩⟩,
        ⟨⟨false,5382420⟩,⟨false,5403432⟩⟩, ⟨⟨true,574130⟩,⟨true,570904⟩⟩,
        ⟨⟨false,62216⟩,⟨false,63272⟩⟩, ⟨⟨true,7177⟩,⟨true,6367⟩⟩,
        ⟨⟨false,463⟩,⟨false,1241⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6456552048856⟩,⟨false,6458173599110⟩⟩,
        ⟨⟨true,505376261270⟩,⟨true,504859058195⟩⟩,
        ⟨⟨false,48941805954⟩,⟨false,49017414264⟩⟩, ⟨⟨true,4745429103⟩,⟨true,4735318824⟩⟩,
        ⟨⟨false,490826881⟩,⟨false,492128058⟩⟩, ⟨⟨true,50655738⟩,⟨true,50491154⟩⟩,
        ⟨⟨false,5413833⟩,⟨false,5434921⟩⟩, ⟨⟨true,577538⟩,⟨true,574296⟩⟩,
        ⟨⟨false,62594⟩,⟨false,63646⟩⟩, ⟨⟨true,7217⟩,⟨true,6411⟩⟩,
        ⟨⟨false,468⟩,⟨false,1248⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5000620321759⟩,⟨false,5006641417019⟩⟩, [
        ⟨⟨false,4971575901017⟩,⟨false,4977602200665⟩⟩,
        ⟨⟨true,536917443569⟩,⟨true,535851428649⟩⟩,
        ⟨⟨false,57833582231⟩,⟨false,57994199074⟩⟩, ⟨⟨true,6272570698⟩,⟨true,6250221176⟩⟩,
        ⟨⟨false,676368892⟩,⟨false,679334938⟩⟩, ⟨⟨true,73670291⟩,⟨true,73288744⟩⟩,
        ⟨⟨false,7951471⟩,⟨false,7999509⟩⟩, ⟨⟨true,869754⟩,⟨true,863767⟩⟩,
        ⟨⟨false,93933⟩,⟨false,94698⟩⟩, ⟨⟨true,10341⟩,⟨true,10209⟩⟩,
        ⟨⟨false,1089⟩,⟨false,1151⟩⟩, ⟨⟨true,150⟩,⟨true,95⟩⟩], [
        ⟨⟨false,5000620321759⟩,⟨false,5006641417019⟩⟩,
        ⟨⟨true,540058309599⟩,⟨true,538990355862⟩⟩,
        ⟨⟨false,58173264399⟩,⟨false,58334365314⟩⟩, ⟨⟨true,6309460210⟩,⟨true,6287028122⟩⟩,
        ⟨⟨false,680362304⟩,⟨false,683340619⟩⟩, ⟨⟨true,74105807⟩,⟨true,73722562⟩⟩,
        ⟨⟨false,7998656⟩,⟨false,8046922⟩⟩, ⟨⟨true,874921⟩,⟨true,868910⟩⟩,
        ⟨⟨false,94495⟩,⟨false,95261⟩⟩, ⟨⟨true,10403⟩,⟨true,10270⟩⟩,
        ⟨⟨false,1098⟩,⟨false,1158⟩⟩, ⟨⟨true,151⟩,⟨true,95⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8186135553162⟩,⟨false,8195518104158⟩⟩, [
        ⟨⟨false,8143025847021⟩,⟨false,8152419733798⟩⟩,
        ⟨⟨true,835335561376⟩,⟨true,833701172013⟩⟩,
        ⟨⟨false,85856675513⟩,⟨false,86094872618⟩⟩, ⟨⟨true,8923413151⟩,⟨true,8891442818⟩⟩,
        ⟨⟨false,925743665⟩,⟨false,929839599⟩⟩, ⟨⟨true,97384047⟩,⟨true,96874318⟩⟩,
        ⟨⟨false,10185920⟩,⟨false,10248182⟩⟩, ⟨⟨true,1083357⟩,⟨true,1075789⟩⟩,
        ⟨⟨false,114070⟩,⟨false,115036⟩⟩, ⟨⟨true,12303⟩,⟨true,12103⟩⟩,
        ⟨⟨false,1248⟩,⟨false,1362⟩⟩, ⟨⟨true,194⟩,⟨true,86⟩⟩], [
        ⟨⟨false,8186135553162⟩,⟨false,8195518104158⟩⟩,
        ⟨⟨true,839802691618⟩,⟨true,838165784550⟩⟩,
        ⟨⟨false,86321525104⟩,⟨false,86560371869⟩⟩, ⟨⟨true,8972167262⟩,⟨true,8940088046⟩⟩,
        ⟨⟨false,930858626⟩,⟨false,934970352⟩⟩, ⟨⟨true,97926424⟩,⟨true,97414564⟩⟩,
        ⟨⟨false,10243220⟩,⟨false,10305764⟩⟩, ⟨⟨true,1089492⟩,⟨true,1081895⟩⟩,
        ⟨⟨false,114723⟩,⟨false,115692⟩⟩, ⟨⟨true,12373⟩,⟨true,12171⟩⟩,
        ⟨⟨false,1257⟩,⟨false,1369⟩⟩, ⟨⟨true,195⟩,⟨true,86⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10198664631745⟩,⟨false,10209871460399⟩⟩, [
        ⟨⟨false,10149102518197⟩,⟨false,10160325413832⟩⟩,
        ⟨⟨true,996057050746⟩,⟨true,994125262151⟩⟩,
        ⟨⟨false,98717780584⟩,⟨false,98992174082⟩⟩, ⟨⟨true,9960944001⟩,⟨true,9925052452⟩⟩,
        ⟨⟨false,1009012876⟩,⟨false,1013507863⟩⟩, ⟨⟨true,104147315⟩,⟨true,103598491⟩⟩,
        ⟨⟨false,10730154⟩,⟨false,10796173⟩⟩, ⟨⟨true,1127873⟩,⟨true,1119922⟩⟩,
        ⟨⟨false,117636⟩,⟨false,118680⟩⟩, ⟨⟨true,12622⟩,⟨true,12370⟩⟩,
        ⟨⟨false,1247⟩,⟨false,1411⟩⟩, ⟨⟨true,226⟩,⟨true,70⟩⟩], [
        ⟨⟨false,10198664631745⟩,⟨false,10209871460399⟩⟩,
        ⟨⟨true,1001042872818⟩,⟨true,999108439293⟩⟩,
        ⟨⟨false,99224406838⟩,⟨false,99499501892⟩⟩, ⟨⟨true,10013079317⟩,⟨true,9977071266⟩⟩,
        ⟨⟨false,1014400892⟩,⟨false,1018912569⟩⟩, ⟨⟨true,104711940⟩,⟨true,104160884⟩⟩,
        ⟨⟨false,10789254⟩,⟨false,10855568⟩⟩, ⟨⟨true,1134153⟩,⟨true,1126178⟩⟩,
        ⟨⟨false,118302⟩,⟨false,119350⟩⟩, ⟨⟨true,12692⟩,⟨true,12438⟩⟩,
        ⟨⟨false,1256⟩,⟨false,1418⟩⟩, ⟨⟨true,227⟩,⟨true,70⟩⟩, ⟨⟨true,45⟩,⟨false,104⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11459653680682⟩,⟨false,11471816031547⟩⟩, [
        ⟨⟨false,11407337094043⟩,⟨false,11419518548463⟩⟩,
        ⟨⟨true,1079181285480⟩,⟨true,1077096323780⟩⟩,
        ⟨⟨false,104209475191⟩,⟨false,104500105301⟩⟩,
        ⟨⟨true,10327247143⟩,⟨true,10289862202⟩⟩, ⟨⟨false,1033333038⟩,⟨false,1037955913⟩⟩,
        ⟨⟨true,105784726⟩,⟨true,105225379⟩⟩, ⟨⟨false,10839330⟩,⟨false,10906224⟩⟩,
        ⟨⟨true,1135311⟩,⟨true,1127254⟩⟩, ⟨⟨false,118107⟩,⟨false,119208⟩⟩,
        ⟨⟨true,12680⟩,⟨true,12379⟩⟩, ⟨⟨false,1231⟩,⟨false,1443⟩⟩, ⟨⟨true,258⟩,⟨true,54⟩⟩], [
        ⟨⟨false,11459653680682⟩,⟨false,11471816031547⟩⟩,
        ⟨⟨true,1084350092909⟩,⟨true,1082262479724⟩⟩,
        ⟨⟨false,104728299855⟩,⟨false,105019646161⟩⟩,
        ⟨⟨true,10380200432⟩,⟨true,10342697032⟩⟩, ⟨⟨false,1038775821⟩,⟨false,1043415589⟩⟩,
        ⟨⟨true,106353059⟩,⟨true,105791456⟩⟩, ⟨⟨false,10898682⟩,⟨false,10965867⟩⟩,
        ⟨⟨true,1141610⟩,⟨true,1133528⟩⟩, ⟨⟨false,118775⟩,⟨false,119879⟩⟩,
        ⟨⟨true,12750⟩,⟨true,12447⟩⟩, ⟨⟨false,1240⟩,⟨false,1450⟩⟩, ⟨⟨true,259⟩,⟨true,54⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12243240527851⟩,⟨false,12255880176362⟩⟩, [
        ⟨⟨false,12189862903522⟩,⟨false,12202523340268⟩⟩,
        ⟨⟨true,1119822405461⟩,⟨true,1117659675321⟩⟩,
        ⟨⟨false,106324947827⟩,⟨false,106622479091⟩⟩,
        ⟨⟨true,10438740967⟩,⟨true,10400840221⟩⟩, ⟨⟨false,1039188015⟩,⟨false,1043846483⟩⟩,
        ⟨⟨true,106097660⟩,⟨true,105535938⟩⟩, ⟨⟨false,10855871⟩,⟨false,10922948⟩⟩,
        ⟨⟨true,1136234⟩,⟨true,1128118⟩⟩, ⟨⟨false,118130⟩,⟨false,119280⟩⟩,
        ⟨⟨true,12712⟩,⟨true,12363⟩⟩, ⟨⟨false,1215⟩,⟨false,1475⟩⟩, ⟨⟨true,290⟩,⟨true,38⟩⟩], [
        ⟨⟨false,12243240527851⟩,⟨false,12255880176362⟩⟩,
        ⟨⟨true,1125046864280⟩,⟨true,1122881493538⟩⟩,
        ⟨⟨false,106846709132⟩,⟨false,107144960222⟩⟩,
        ⟨⟨true,10491850450⟩,⟨true,10453830828⟩⟩, ⟨⟨false,1044639105⟩,⟨false,1049314496⟩⟩,
        ⟨⟨true,106666440⟩,⟨true,106102460⟩⟩, ⟨⟨false,10915251⟩,⟨false,10982616⟩⟩,
        ⟨⟨true,1142533⟩,⟨true,1134392⟩⟩, ⟨⟨false,118798⟩,⟨false,119951⟩⟩,
        ⟨⟨true,12782⟩,⟨true,12431⟩⟩, ⟨⟨false,1224⟩,⟨false,1482⟩⟩, ⟨⟨true,291⟩,⟨true,38⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12726154344267⟩,⟨false,12739016398166⟩⟩, [
        ⟨⟨false,12672429469107⟩,⟨false,12685313113505⟩⟩,
        ⟨⟨true,1138030858145⟩,⟨true,1135828951994⟩⟩,
        ⟨⟨false,107017032031⟩,⟨false,107317273881⟩⟩,
        ⟨⟨true,10465547730⟩,⟨true,10427493851⟩⟩, ⟨⟨false,1040225110⟩,⟨false,1044891537⟩⟩,
        ⟨⟨true,106138808⟩,⟨true,105576662⟩⟩, ⟨⟨false,10857463⟩,⟨false,10924604⟩⟩,
        ⟨⟨true,1136322⟩,⟨true,1128158⟩⟩, ⟨⟨false,118114⟩,⟨false,119312⟩⟩,
        ⟨⟨true,12744⟩,⟨true,12347⟩⟩, ⟨⟨false,1199⟩,⟨false,1507⟩⟩, ⟨⟨true,322⟩,⟨true,22⟩⟩], [
        ⟨⟨false,12726154344267⟩,⟨false,12739016398166⟩⟩,
        ⟨⟨true,1143268684101⟩,⟨true,1141064143430⟩⟩,
        ⟨⟨false,107539313691⟩,⟨false,107840276132⟩⟩,
        ⟨⟨true,10518677725⟩,⟨true,10480504900⟩⟩, ⟨⟨false,1045677009⟩,⟨false,1050360364⟩⟩,
        ⟨⟨true,106707623⟩,⟨true,106143220⟩⟩, ⟨⟨false,10916844⟩,⟨false,10984273⟩⟩,
        ⟨⟨true,1142621⟩,⟨true,1134432⟩⟩, ⟨⟨false,118782⟩,⟨false,119983⟩⟩,
        ⟨⟨true,12814⟩,⟨true,12415⟩⟩, ⟨⟨false,1208⟩,⟨false,1514⟩⟩, ⟨⟨true,323⟩,⟨true,22⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13021315222725⟩,⟨false,13034269380270⟩⟩, [
        ⟨⟨false,12967506783979⟩,⟨false,12980482836496⟩⟩,
        ⟨⟨true,1144951783710⟩,⟨true,1142730057485⟩⟩,
        ⟨⟨false,107183366978⟩,⟨false,107484532067⟩⟩,
        ⟨⟨true,10469699565⟩,⟨true,10431611276⟩⟩, ⟨⟨false,1040329387⟩,⟨false,1044997025⟩⟩,
        ⟨⟨true,106141559⟩,⟨true,105579339⟩⟩, ⟨⟨false,10857509⟩,⟨false,10924698⟩⟩,
        ⟨⟨true,1136354⟩,⟨true,1128142⟩⟩, ⟨⟨false,118098⟩,⟨false,119344⟩⟩,
        ⟨⟨true,12776⟩,⟨true,12331⟩⟩, ⟨⟨false,1183⟩,⟨false,1539⟩⟩, ⟨⟨true,354⟩,⟨true,6⟩⟩], [
        ⟨⟨false,13021315222725⟩,⟨false,13034269380270⟩⟩,
        ⟨⟨true,1150191676580⟩,⟨true,1147967317292⟩⟩,
        ⟨⟨false,107705701024⟩,⟨false,108007586830⟩⟩,
        ⟨⟨true,10522830917⟩,⟨true,10484623679⟩⟩, ⟨⟨false,1045781324⟩,⟨false,1050465888⟩⟩,
        ⟨⟨true,106710375⟩,⟨true,106145897⟩⟩, ⟨⟨false,10916890⟩,⟨false,10984367⟩⟩,
        ⟨⟨true,1142653⟩,⟨true,1134416⟩⟩, ⟨⟨false,118766⟩,⟨false,120015⟩⟩,
        ⟨⟨true,12846⟩,⟨true,12399⟩⟩, ⟨⟨false,1192⟩,⟨false,1546⟩⟩, ⟨⟨true,355⟩,⟨true,6⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13200233466379⟩,⟨false,13213216896601⟩⟩, [
        ⟨⟨false,13146416112216⟩,⟨false,13159421500431⟩⟩,
        ⟨⟨true,1146580305849⟩,⟨true,1144348315893⟩⟩,
        ⟨⟨false,107201028457⟩,⟨false,107502404925⟩⟩,
        ⟨⟨true,10469915581⟩,⟨true,10431823474⟩⟩, ⟨⟨false,1040332063⟩,⟨false,1044999803⟩⟩,
        ⟨⟨true,106141622⟩,⟨true,105579354⟩⟩, ⟨⟨false,10857493⟩,⟨false,10924730⟩⟩,
        ⟨⟨true,1136386⟩,⟨true,1128126⟩⟩, ⟨⟨false,118082⟩,⟨false,119376⟩⟩,
        ⟨⟨true,12808⟩,⟨true,12315⟩⟩, ⟨⟨false,1167⟩,⟨false,1571⟩⟩, ⟨⟨true,386⟩,⟨false,10⟩⟩], [
        ⟨⟨false,13200233466379⟩,⟨false,13213216896601⟩⟩,
        ⟨⟨true,1151820305774⟩,⟨true,1149585682758⟩⟩,
        ⟨⟨false,107723363860⟩,⟨false,108025461058⟩⟩,
        ⟨⟨true,10523046950⟩,⟨true,10484835896⟩⟩, ⟨⟨false,1045784000⟩,⟨false,1050468666⟩⟩,
        ⟨⟨true,106710438⟩,⟨true,106145912⟩⟩, ⟨⟨false,10916874⟩,⟨false,10984399⟩⟩,
        ⟨⟨true,1142685⟩,⟨true,1134400⟩⟩, ⟨⟨false,118750⟩,⟨false,120047⟩⟩,
        ⟨⟨true,12878⟩,⟨true,12383⟩⟩, ⟨⟨false,1176⟩,⟨false,1578⟩⟩, ⟨⟨true,387⟩,⟨false,10⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13307787556091⟩,⟨false,13320787582882⟩⟩, [
        ⟨⟨false,13253967727429⟩,⟨false,13266989737998⟩⟩,
        ⟨⟨true,1146007929070⟩,⟨true,1143769960517⟩⟩,
        ⟨⟨false,107205915796⟩,⟨false,107507363815⟩⟩,
        ⟨⟨true,10469868629⟩,⟨true,10431775512⟩⟩, ⟨⟨false,1040332529⟩,⟨false,1045000327⟩⟩,
        ⟨⟨true,106141637⟩,⟨true,105579321⟩⟩, ⟨⟨false,10857477⟩,⟨false,10924762⟩⟩,
        ⟨⟨true,1136403⟩,⟨true,1128095⟩⟩, ⟨⟨false,118066⟩,⟨false,119408⟩⟩,
        ⟨⟨true,12825⟩,⟨true,12284⟩⟩, ⟨⟨false,1151⟩,⟨false,1603⟩⟩, ⟨⟨true,403⟩,⟨false,41⟩⟩], [
        ⟨⟨false,13307787556091⟩,⟨false,13320787582882⟩⟩,
        ⟨⟨true,1151247905159⟩,⟨true,1149007303766⟩⟩,
        ⟨⟨false,107728251444⟩,⟨false,108030420193⟩⟩,
        ⟨⟨true,10522999996⟩,⟨true,10484787931⟩⟩, ⟨⟨false,1045784466⟩,⟨false,1050469190⟩⟩,
        ⟨⟨true,106710453⟩,⟨true,106145879⟩⟩, ⟨⟨false,10916858⟩,⟨false,10984431⟩⟩,
        ⟨⟨true,1142702⟩,⟨true,1134369⟩⟩, ⟨⟨false,118734⟩,⟨false,120079⟩⟩,
        ⟨⟨true,12895⟩,⟨true,12352⟩⟩, ⟨⟨false,1160⟩,⟨false,1610⟩⟩, ⟨⟨true,404⟩,⟨false,41⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13371904017053⟩,⟨false,13384924080805⟩⟩, [
        ⟨⟨false,13318070967334⟩,⟨false,13331113082585⟩⟩,
        ⟨⟨true,1144737341230⟩,⟨true,1142495356602⟩⟩,
        ⟨⟨false,107232212687⟩,⟨false,107533809402⟩⟩,
        ⟨⟨true,10469302605⟩,⟨true,10431204716⟩⟩, ⟨⟨false,1040345122⟩,⟨false,1045013097⟩⟩,
        ⟨⟨true,106141371⟩,⟨true,105579004⟩⟩, ⟨⟨false,10857463⟩,⟨false,10924796⟩⟩,
        ⟨⟨true,1136419⟩,⟨true,1128063⟩⟩, ⟨⟨false,118050⟩,⟨false,119440⟩⟩,
        ⟨⟨true,12841⟩,⟨true,12252⟩⟩, ⟨⟨false,1135⟩,⟨false,1635⟩⟩, ⟨⟨true,419⟩,⟨false,73⟩⟩], [
        ⟨⟨false,13371904017053⟩,⟨false,13384924080805⟩⟩,
        ⟨⟨true,1149977032695⟩,⟨true,1147732415992⟩⟩,
        ⟨⟨false,107754554679⟩,⟨false,108056872122⟩⟩,
        ⟨⟨true,10522433824⟩,⟨true,10484216991⟩⟩, ⟨⟨false,1045797063⟩,⟨false,1050481963⟩⟩,
        ⟨⟨true,106710187⟩,⟨true,106145562⟩⟩, ⟨⟨false,10916844⟩,⟨false,10984465⟩⟩,
        ⟨⟨true,1142718⟩,⟨true,1134337⟩⟩, ⟨⟨false,118718⟩,⟨false,120111⟩⟩,
        ⟨⟨true,12911⟩,⟨true,12320⟩⟩, ⟨⟨false,1144⟩,⟨false,1642⟩⟩, ⟨⟨true,420⟩,⟨false,73⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13409810882824⟩,⟨false,13422848957222⟩⟩, [
        ⟨⟨false,13355955004525⟩,⟨false,13369015200255⟩⟩,
        ⟨⟨true,1143434235412⟩,⟨true,1141189436054⟩⟩,
        ⟨⟨false,107277697555⟩,⟨false,107579470219⟩⟩,
        ⟨⟨true,10467691928⟩,⟨true,10429585203⟩⟩, ⟨⟨false,1040402929⟩,⟨false,1045071358⟩⟩,
        ⟨⟨true,106139291⟩,⟨true,105576860⟩⟩, ⟨⟨false,10857517⟩,⟨false,10924899⟩⟩,
        ⟨⟨true,1136435⟩,⟨true,1128031⟩⟩, ⟨⟨false,118034⟩,⟨false,119472⟩⟩,
        ⟨⟨true,12857⟩,⟨true,12220⟩⟩, ⟨⟨false,1119⟩,⟨false,1667⟩⟩, ⟨⟨true,435⟩,⟨false,105⟩⟩], [
        ⟨⟨false,13409810882824⟩,⟨false,13422848957222⟩⟩,
        ⟨⟨true,1148673118551⟩,⟨true,1146425688149⟩⟩,
        ⟨⟨false,107800068565⟩,⟨false,108102561969⟩⟩,
        ⟨⟨true,10520822091⟩,⟨true,10482596419⟩⟩, ⟨⟨false,1045854911⟩,⟨false,1050540262⟩⟩,
        ⟨⟨true,106708106⟩,⟨true,106143416⟩⟩, ⟨⟨false,10916898⟩,⟨false,10984568⟩⟩,
        ⟨⟨true,1142734⟩,⟨true,1134305⟩⟩, ⟨⟨false,118702⟩,⟨false,120143⟩⟩,
        ⟨⟨true,12927⟩,⟨true,12288⟩⟩, ⟨⟨false,1128⟩,⟨false,1674⟩⟩, ⟨⟨true,436⟩,⟨false,105⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13432037426447⟩,⟨false,13445089774108⟩⟩, [
        ⟨⟨false,13378154561516⟩,⟨false,13391229085591⟩⟩,
        ⟨⟨true,1142345344491⟩,⟨true,1140098530014⟩⟩,
        ⟨⟨false,107331496839⟩,⟨false,107633440052⟩⟩,
        ⟨⟨true,10465014370⟩,⟨true,10426895767⟩⟩, ⟨⟨false,1040537131⟩,⟨false,1045206357⟩⟩,
        ⟨⟨true,106132539⟩,⟨true,105570014⟩⟩, ⟨⟨false,10857835⟩,⟨false,10925271⟩⟩,
        ⟨⟨true,1136443⟩,⟨true,1127991⟩⟩, ⟨⟨false,118018⟩,⟨false,119504⟩⟩,
        ⟨⟨true,12873⟩,⟨true,12188⟩⟩, ⟨⟨false,1103⟩,⟨false,1699⟩⟩, ⟨⟨true,451⟩,⟨false,137⟩⟩], [
        ⟨⟨false,13432037426447⟩,⟨false,13445089774108⟩⟩,
        ⟨⟨true,1147582884581⟩,⟨true,1145333439970⟩⟩,
        ⟨⟨false,107853935173⟩,⟨false,108156599163⟩⟩,
        ⟨⟨true,10518141134⟩,⟨true,10479903580⟩⟩, ⟨⟨false,1045989286⟩,⟨false,1050675437⟩⟩,
        ⟨⟨true,106701344⟩,⟨true,106136559⟩⟩, ⟨⟨false,10917217⟩,⟨false,10984941⟩⟩,
        ⟨⟨true,1142742⟩,⟨true,1134264⟩⟩, ⟨⟨false,118686⟩,⟨false,120175⟩⟩,
        ⟨⟨true,12943⟩,⟨true,12256⟩⟩, ⟨⟨false,1112⟩,⟨false,1706⟩⟩, ⟨⟨true,452⟩,⟨false,137⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13444962460799⟩,⟨false,13458025324781⟩⟩, [
        ⟨⟨false,13391053165092⟩,⟨false,13404138242264⟩⟩,
        ⟨⟨true,1141522694183⟩,⟨true,1139274410663⟩⟩,
        ⟨⟨false,107384191529⟩,⟨false,107686285115⟩⟩,
        ⟨⟨true,10461624216⟩,⟨true,10423492332⟩⟩, ⟨⟨false,1040756177⟩,⟨false,1045426520⟩⟩,
        ⟨⟨true,106118348⟩,⟨true,105555689⟩⟩, ⟨⟨false,10858737⟩,⟨false,10926226⟩⟩,
        ⟨⟨true,1136406⟩,⟨true,1127906⟩⟩, ⟨⟨false,118002⟩,⟨false,119536⟩⟩,
        ⟨⟨true,12889⟩,⟨true,12156⟩⟩, ⟨⟨false,1087⟩,⟨false,1731⟩⟩, ⟨⟨true,467⟩,⟨false,169⟩⟩], [
        ⟨⟨false,13444962460799⟩,⟨false,13458025324781⟩⟩,
        ⟨⟨true,1146758533791⟩,⟨true,1144507620749⟩⟩,
        ⟨⟨false,107906739742⟩,⟨false,108209554185⟩⟩,
        ⟨⟨true,10514743851⟩,⟨true,10476493001⟩⟩, ⟨⟨false,1046208797⟩,⟨false,1050896064⟩⟩,
        ⟨⟨true,106687120⟩,⟨true,106122206⟩⟩, ⟨⟨false,10918122⟩,⟨false,10985902⟩⟩,
        ⟨⟨true,1142705⟩,⟨true,1134179⟩⟩, ⟨⟨false,118670⟩,⟨false,120207⟩⟩,
        ⟨⟨true,12959⟩,⟨true,12224⟩⟩, ⟨⟨false,1096⟩,⟨false,1738⟩⟩, ⟨⟨true,468⟩,⟨false,169⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13452416594832⟩,⟨false,13465486834947⟩⟩, [
        ⟨⟨false,13398484211631⟩,⟨false,13411576685919⟩⟩,
        ⟨⟨true,1140938755014⟩,⟨true,1138689403090⟩⟩,
        ⟨⟨false,107430210757⟩,⟨false,107732429326⟩⟩,
        ⟨⟨true,10457986998⟩,⟨true,10419841859⟩⟩, ⟨⟨false,1041044480⟩,⟨false,1045716164⟩⟩,
        ⟨⟨true,106095451⟩,⟨true,105532619⟩⟩, ⟨⟨false,10860539⟩,⟨false,10928089⟩⟩,
        ⟨⟨true,1136283⟩,⟨true,1127734⟩⟩, ⟨⟨false,117988⟩,⟨false,119570⟩⟩,
        ⟨⟨true,12905⟩,⟨true,12124⟩⟩, ⟨⟨false,1071⟩,⟨false,1763⟩⟩, ⟨⟨true,483⟩,⟨false,201⟩⟩], [
        ⟨⟨false,13452416594832⟩,⟨false,13465486834947⟩⟩,
        ⟨⟨true,1146172769792⟩,⟨true,1143920788408⟩⟩,
        ⟨⟨false,107952903620⟩,⟨false,108255843178⟩⟩,
        ⟨⟨true,10511095133⟩,⟨true,10472831006⟩⟩, ⟨⟨false,1046498017⟩,⟨false,1051186627⟩⟩,
        ⟨⟨true,106664148⟩,⟨true,106099063⟩⟩, ⟨⟨false,10919934⟩,⟨false,10987769⟩⟩,
        ⟨⟨true,1142581⟩,⟨true,1134007⟩⟩, ⟨⟨false,118656⟩,⟨false,120241⟩⟩,
        ⟨⟨true,12975⟩,⟨true,12192⟩⟩, ⟨⟨false,1080⟩,⟨false,1770⟩⟩, ⟨⟨true,484⟩,⟨false,201⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13456680115824⟩,⟨false,13469755343667⟩⟩, [
        ⟨⟨false,13402729084954⟩,⟨false,13415826556704⟩⟩,
        ⟨⟨true,1140542036779⟩,⟨true,1138291921983⟩⟩,
        ⟨⟨false,107467364190⟩,⟨false,107769682635⟩⟩,
        ⟨⟨true,10454500356⟩,⟨true,10416342942⟩⟩, ⟨⟨false,1041372353⟩,⟨false,1046045488⟩⟩,
        ⟨⟨true,106064574⟩,⟨true,105501538⟩⟩, ⟨⟨false,10863433⟩,⟨false,10931048⟩⟩,
        ⟨⟨true,1136030⟩,⟨true,1127432⟩⟩, ⟨⟨false,117991⟩,⟨false,119621⟩⟩,
        ⟨⟨true,12921⟩,⟨true,12092⟩⟩, ⟨⟨false,1055⟩,⟨false,1795⟩⟩, ⟨⟨true,499⟩,⟨false,233⟩⟩], [
        ⟨⟨false,13456680115824⟩,⟨false,13469755343667⟩⟩,
        ⟨⟨true,1145774301519⟩,⟨true,1143521556812⟩⟩,
        ⟨⟨false,107990221630⟩,⟨false,108293261239⟩⟩,
        ⟨⟨true,10507592984⟩,⟨true,10469316550⟩⟩, ⟨⟨false,1046827356⟩,⟨false,1051517420⟩⟩,
        ⟨⟨true,106633132⟩,⟨true,106067842⟩⟩, ⟨⟨false,10922842⟩,⟨false,10990741⟩⟩,
        ⟨⟨true,1142328⟩,⟨true,1133703⟩⟩, ⟨⟨false,118659⟩,⟨false,120292⟩⟩,
        ⟨⟨true,12991⟩,⟨true,12160⟩⟩, ⟨⟨false,1064⟩,⟨false,1802⟩⟩, ⟨⟨true,500⟩,⟨false,233⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13459098611575⟩,⟨false,13472177115569⟩⟩, [
        ⟨⟨false,13405133367712⟩,⟨false,13418234118285⟩⟩,
        ⟨⟨true,1140281390552⟩,⟨true,1138030742445⟩⟩,
        ⟨⟨false,107495664586⟩,⟨false,107798060629⟩⟩,
        ⟨⟨true,10451422815⟩,⟨true,10413254681⟩⟩, ⟨⟨false,1041707531⟩,⟨false,1046382115⟩⟩,
        ⟨⟨true,106028031⟩,⟨true,105464767⟩⟩, ⟨⟨false,10867406⟩,⟨false,10935089⟩⟩,
        ⟨⟨true,1135618⟩,⟨true,1126968⟩⟩, ⟨⟨false,118015⟩,⟨false,119693⟩⟩,
        ⟨⟨true,12937⟩,⟨true,12060⟩⟩, ⟨⟨false,1039⟩,⟨false,1827⟩⟩, ⟨⟨true,515⟩,⟨false,265⟩⟩], [
        ⟨⟨false,13459098611575⟩,⟨false,13472177115569⟩⟩,
        ⟨⟨true,1145512109655⟩,⟨true,1143258830833⟩⟩,
        ⟨⟨false,108018690375⟩,⟨false,108321807787⟩⟩,
        ⟨⟨true,10504497076⟩,⟨true,10466209887⟩⟩, ⟨⟨false,1047164540⟩,⟨false,1051856058⟩⟩,
        ⟨⟨true,106596370⟩,⟨true,106030850⟩⟩, ⟨⟨false,10926837⟩,⟨false,10994808⟩⟩,
        ⟨⟨true,1141912⟩,⟨true,1133237⟩⟩, ⟨⟨false,118683⟩,⟨false,120364⟩⟩,
        ⟨⟨true,13007⟩,⟨true,12128⟩⟩, ⟨⟨false,1048⟩,⟨false,1834⟩⟩, ⟨⟨true,516⟩,⟨false,265⟩⟩,
        ⟨⟨true,253⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,903170265673⟩,⟨false,912987333778⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,903170265673⟩,⟨false,912987333778⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z102B0
