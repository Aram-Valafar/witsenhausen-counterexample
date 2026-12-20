import Discharge.CalEarly.P3Z42D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z42B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z42D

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

private def midA : Iv := ⟨⟨false,22505590315917⟩,⟨false,22507628078305⟩⟩
private def halfA : Iv := ⟨⟨false,4009538758913⟩,⟨false,4009601927502⟩⟩
private def midB : Iv := ⟨⟨false,30643592151623⟩,⟨false,30644642617112⟩⟩
private def halfB : Iv := ⟨⟨false,4127412611304⟩,⟨false,4128463076793⟩⟩
private def midDiff : Iv := ⟨⟨true,8138001835708⟩,⟨true,8137014538804⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136076275604⟩,⟨true,4136023836953⟩⟩,
    ⟨⟨false,131966955393⟩,⟨false,131967877496⟩⟩, ⟨⟨false,1171758066⟩,⟨false,1171848881⟩⟩,
    ⟨⟨true,13623088⟩,⟨true,13622964⟩⟩, ⟨⟨true,1040200⟩,⟨true,1040107⟩⟩,
    ⟨⟨false,10958⟩,⟨false,10962⟩⟩, ⟨⟨false,1345⟩,⟨false,1348⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136022792109⟩,⟨false,4136077356359⟩⟩,
    ⟨⟨false,131242193980⟩,⟨false,131278190155⟩⟩, ⟨⟨false,1445112915⟩,⟨false,1445780867⟩⟩,
    ⟨⟨true,12227615⟩,⟨true,12215186⟩⟩, ⟨⟨true,1287128⟩,⟨true,1285877⟩⟩,
    ⟨⟨false,5322⟩,⟨false,5345⟩⟩, ⟨⟨false,1959⟩,⟨false,1967⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1793914331238⟩,⟨false,1794502263623⟩⟩, [
        ⟨⟨false,1782667306672⟩,⟨false,1783260559700⟩⟩,
        ⟨⟨true,199866213217⟩,⟨true,199707846554⟩⟩,
        ⟨⟨false,22403575841⟩,⟨false,22431880442⟩⟩, ⟨⟨true,2521092670⟩,⟨true,2516703259⟩⟩,
        ⟨⟨false,283095704⟩,⟨false,283728512⟩⟩, ⟨⟨true,31974344⟩,⟨true,31887043⟩⟩,
        ⟨⟨false,3596383⟩,⟨false,3608102⟩⟩, ⟨⟨true,407698⟩,⟨true,406131⟩⟩,
        ⟨⟨false,45909⟩,⟨false,46140⟩⟩, ⟨⟨true,5248⟩,⟨true,5177⟩⟩,
        ⟨⟨false,565⟩,⟨false,619⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1793914331238⟩,⟨false,1794502263623⟩⟩,
        ⟨⟨true,201129666658⟩,⟨true,200971289923⟩⟩,
        ⟨⟨false,22545697589⟩,⟨false,22574073138⟩⟩, ⟨⟨true,2537116987⟩,⟨true,2532711561⟩⟩,
        ⟨⟨false,284901227⟩,⟨false,285536758⟩⟩, ⟨⟨true,32178662⟩,⟨true,32090946⟩⟩,
        ⟨⟨false,3619439⟩,⟨false,3631219⟩⟩, ⟨⟨true,410318⟩,⟨true,408747⟩⟩,
        ⟨⟨false,46206⟩,⟨false,46438⟩⟩, ⟨⟨true,5281⟩,⟨true,5209⟩⟩,
        ⟨⟨false,570⟩,⟨false,622⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3103334586036⟩,⟨false,3104301993085⟩⟩, [
        ⟨⟨false,3085859380888⟩,⟨false,3086835993292⟩⟩,
        ⟨⟨true,327047095670⟩,⟨true,326784220766⟩⟩,
        ⟨⟨false,34817723168⟩,⟨false,34862960480⟩⟩, ⟨⟨true,3738368664⟩,⟨true,3731647706⟩⟩,
        ⟨⟨false,402212637⟩,⟨false,403141804⟩⟩, ⟨⟨true,43709497⟩,⟨true,43586250⟩⟩,
        ⟨⟨false,4747415⟩,⟨false,4763386⟩⟩, ⟨⟨true,521643⟩,⟨true,519556⟩⟩,
        ⟨⟨false,57087⟩,⟨false,57415⟩⟩, ⟨⟨true,6385⟩,⟨true,6259⟩⟩,
        ⟨⟨false,650⟩,⟨false,755⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3103334586036⟩,⟨false,3104301993085⟩⟩,
        ⟨⟨true,328920050336⟩,⟨true,328657206707⟩⟩,
        ⟨⟨false,35019606841⟩,⟨false,35064945050⟩⟩, ⟨⟨true,3760268978⟩,⟨true,3753525649⟩⟩,
        ⟨⟨false,404595659⟩,⟨false,405528518⟩⟩, ⟨⟨true,43970861⟩,⟨true,43847068⟩⟩,
        ⟨⟨false,4776089⟩,⟨false,4792141⟩⟩, ⟨⟨true,524821⟩,⟨true,522731⟩⟩,
        ⟨⟨false,57439⟩,⟨false,57768⟩⟩, ⟨⟨true,6425⟩,⟨true,6298⟩⟩,
        ⟨⟨false,657⟩,⟨false,759⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4051205651459⟩,⟨false,4052411843125⟩⟩, [
        ⟨⟨false,4030464751896⟩,⟨false,4031682806578⟩⟩,
        ⟨⟨true,405448197449⟩,⟨true,405116672487⟩⟩,
        ⟨⟨false,41330153096⟩,⟨false,41385258813⟩⟩, ⟨⟨true,4282347397⟩,⟨true,4274447157⟩⟩,
        ⟨⟨false,447566319⟩,⟨false,448624697⟩⟩, ⟨⟨true,47521733⟩,⟨true,47384997⟩⟩,
        ⟨⟨false,5066336⟩,⟨false,5083694⟩⟩, ⟨⟨true,548631⟩,⟨true,546381⟩⟩,
        ⟨⟨false,59326⟩,⟨false,59716⟩⟩, ⟨⟨true,6602⟩,⟨true,6425⟩⟩,
        ⟨⟨false,641⟩,⟨false,796⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4051205651459⟩,⟨false,4052411843125⟩⟩,
        ⟨⟨true,407593301735⟩,⟨true,407261850142⟩⟩,
        ⟨⟨false,41554779954⟩,⟨false,41609998448⟩⟩, ⟨⟨true,4306154980⟩,⟨true,4298230054⟩⟩,
        ⟨⟨false,450109280⟩,⟨false,451171655⟩⟩, ⟨⟨true,47796592⟩,⟨true,47659271⟩⟩,
        ⟨⟨false,5096145⟩,⟨false,5113592⟩⟩, ⟨⟨true,551906⟩,⟨true,549651⟩⟩,
        ⟨⟨false,59689⟩,⟨false,60076⟩⟩, ⟨⟨true,6642⟩,⟨true,6466⟩⟩,
        ⟨⟨false,648⟩,⟨false,800⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4731680901520⟩,⟨false,4733032767164⟩⟩, [
        ⟨⟨false,4709347714080⟩,⟨false,4710713144674⟩⟩,
        ⟨⟨true,451841447000⟩,⟨true,451464902430⟩⟩,
        ⟨⟨false,44506465049⟩,⟨false,44567134223⟩⟩, ⟨⟨true,4501397526⟩,⟨true,4492938375⟩⟩,
        ⟨⟨false,462650717⟩,⟨false,463760275⟩⟩, ⟨⟨true,48571307⟩,⟨true,48430095⟩⟩,
        ⟨⟨false,5138980⟩,⟨false,5156743⟩⟩, ⟨⟨true,553751⟩,⟨true,551428⟩⟩,
        ⟨⟨false,59656⟩,⟨false,60097⟩⟩, ⟨⟨true,6651⟩,⟨true,6426⟩⟩,
        ⟨⟨false,625⟩,⟨false,828⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4731680901520⟩,⟨false,4733032767164⟩⟩,
        ⟨⟨true,454096053449⟩,⟨true,453719610503⟩⟩,
        ⟨⟨false,44738653820⟩,⟨false,44799440141⟩⟩, ⟨⟨true,4525729789⟩,⟨true,4517245194⟩⟩,
        ⟨⟨false,465230102⟩,⟨false,466343743⟩⟩, ⟨⟨true,48848712⟩,⟨true,48706910⟩⟩,
        ⟨⟨false,5168966⟩,⟨false,5186817⟩⟩, ⟨⟨true,557039⟩,⟨true,554709⟩⟩,
        ⟨⟨false,60019⟩,⟨false,60458⟩⟩, ⟨⟨true,6691⟩,⟨true,6467⟩⟩,
        ⟨⟨false,632⟩,⟨false,832⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5216152426931⟩,⟨false,5217589697007⟩⟩, [
        ⟨⟨false,5193119566168⟩,⟨false,5194571407831⟩⟩,
        ⟨⟨true,477775809127⟩,⟨true,477369720015⟩⟩,
        ⟨⟨false,45902275905⟩,⟨false,45965935364⟩⟩, ⟨⟨true,4577304812⟩,⟨true,4568604686⟩⟩,
        ⟨⟨false,466776582⟩,⟨false,467903781⟩⟩, ⟨⟨true,48798782⟩,⟨true,48656316⟩⟩,
        ⟨⟨false,5151431⟩,⟨false,5169315⟩⟩, ⟨⟨true,554470⟩,⟨true,552095⟩⟩,
        ⟨⟨false,59670⟩,⟨false,60160⟩⟩, ⟨⟨true,6683⟩,⟨true,6410⟩⟩,
        ⟨⟨false,609⟩,⟨false,860⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5216152426931⟩,⟨false,5217589697007⟩⟩,
        ⟨⟨true,480068330003⟩,⟨true,479662357129⟩⟩,
        ⟨⟨false,46136532848⟩,⟨false,46200310919⟩⟩, ⟨⟨true,4601750689⟩,⟨true,4593024910⟩⟩,
        ⟨⟨false,469362221⟩,⟨false,470493520⟩⟩, ⟨⟨true,49076534⟩,⟨true,48933476⟩⟩,
        ⟨⟨false,5181440⟩,⟨false,5199408⟩⟩, ⟨⟨true,557760⟩,⟨true,555377⟩⟩,
        ⟨⟨false,60033⟩,⟨false,60521⟩⟩, ⟨⟨true,6723⟩,⟨true,6451⟩⟩,
        ⟨⟨false,616⟩,⟨false,864⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5558224038748⟩,⟨false,5559708698513⟩⟩, [
        ⟨⟨false,5534930648838⟩,⟨false,5536430413013⟩⟩,
        ⟨⟨true,491042284734⟩,⟨true,490616729873⟩⟩,
        ⟨⟨false,46421849481⟩,⟨false,46486998304⟩⟩, ⟨⟨true,4598006137⟩,⟨true,4589216702⟩⟩,
        ⟨⟨false,467603056⟩,⟨false,468735139⟩⟩, ⟨⟨true,48832518⟩,⟨true,48689773⟩⟩,
        ⟨⟨false,5152776⟩,⟨false,5170718⟩⟩, ⟨⟨true,554550⟩,⟨true,552126⟩⟩,
        ⟨⟨false,59654⟩,⟨false,60192⟩⟩, ⟨⟨true,6715⟩,⟨true,6394⟩⟩,
        ⟨⟨false,593⟩,⟨false,892⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5558224038748⟩,⟨false,5559708698513⟩⟩,
        ⟨⟨true,493345135310⟩,⟨true,492919702326⟩⟩,
        ⟨⟨false,46656520841⟩,⟨false,46721788699⟩⟩, ⟨⟨true,4622468840⟩,⟨true,4613653710⟩⟩,
        ⟨⟨false,470189385⟩,⟨false,471325566⟩⟩, ⟨⟨true,49110300⟩,⟨true,48966958⟩⟩,
        ⟨⟨false,5182785⟩,⟨false,5200813⟩⟩, ⟨⟨true,557840⟩,⟨true,555408⟩⟩,
        ⟨⟨false,60017⟩,⟨false,60553⟩⟩, ⟨⟨true,6755⟩,⟨true,6435⟩⟩,
        ⟨⟨false,600⟩,⟨false,896⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5797753349686⟩,⟨false,5799262163054⟩⟩, [
        ⟨⟨false,5774389125915⟩,⟨false,5775913274925⟩⟩,
        ⟨⟨true,496777075484⟩,⟨true,496338601151⟩⟩,
        ⟨⟨false,46562942389⟩,⟨false,46628731708⟩⟩, ⟨⟨true,4601608782⟩,⟨true,4592794469⟩⟩,
        ⟨⟨false,467695984⟩,⟨false,468828982⟩⟩, ⟨⟨true,48835033⟩,⟨true,48692218⟩⟩,
        ⟨⟨false,5152818⟩,⟨false,5170809⟩⟩, ⟨⟨true,554582⟩,⟨true,552110⟩⟩,
        ⟨⟨false,59638⟩,⟨false,60224⟩⟩, ⟨⟨true,6747⟩,⟨true,6378⟩⟩,
        ⟨⟨false,577⟩,⟨false,924⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5797753349686⟩,⟨false,5799262163054⟩⟩,
        ⟨⟨true,499081720837⟩,⟨true,498643369639⟩⟩,
        ⟨⟨false,46797660401⟩,⟨false,46863568852⟩⟩, ⟨⟨true,4626072727⟩,⟨true,4617232713⟩⟩,
        ⟨⟨false,470282347⟩,⟨false,471419444⟩⟩, ⟨⟨true,49112816⟩,⟨true,48969406⟩⟩,
        ⟨⟨false,5182827⟩,⟨false,5200904⟩⟩, ⟨⟨true,557872⟩,⟨true,555392⟩⟩,
        ⟨⟨false,60001⟩,⟨false,60585⟩⟩, ⟨⟨true,6787⟩,⟨true,6419⟩⟩,
        ⟨⟨false,584⟩,⟨false,928⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5964091990829⟩,⟨false,5965611314316⟩⟩, [
        ⟨⟨false,5940719476759⟩,⟨false,5942254190116⟩⟩,
        ⟨⟨true,498277249355⟩,⟨true,497830111057⟩⟩,
        ⟨⟨false,46579377947⟩,⟨false,46645347630⟩⟩, ⟨⟨true,4601812620⟩,⟨true,4592994995⟩⟩,
        ⟨⟨false,467698559⟩,⟨false,468831651⟩⟩, ⟨⟨true,48835096⟩,⟨true,48692232⟩⟩,
        ⟨⟨false,5152802⟩,⟨false,5170841⟩⟩, ⟨⟨true,554614⟩,⟨true,552094⟩⟩,
        ⟨⟨false,59622⟩,⟨false,60256⟩⟩, ⟨⟨true,6779⟩,⟨true,6362⟩⟩,
        ⟨⟨false,561⟩,⟨false,956⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5964091990829⟩,⟨false,5965611314316⟩⟩,
        ⟨⟨true,500581995810⟩,⟨true,500134980628⟩⟩,
        ⟨⟨false,46814097267⟩,⟨false,46880186090⟩⟩, ⟨⟨true,4626276583⟩,⟨true,4617433256⟩⟩,
        ⟨⟨false,470284922⟩,⟨false,471422113⟩⟩, ⟨⟨true,49112879⟩,⟨true,48969420⟩⟩,
        ⟨⟨false,5182811⟩,⟨false,5200936⟩⟩, ⟨⟨true,557904⟩,⟨true,555376⟩⟩,
        ⟨⟨false,59985⟩,⟨false,60617⟩⟩, ⟨⟨true,6819⟩,⟨true,6403⟩⟩,
        ⟨⟨false,568⟩,⟨false,960⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6078646555506⟩,⟨false,6080173075295⟩⟩, [
        ⟨⟨false,6055270896543⟩,⟨false,6056812833915⟩⟩,
        ⟨⟨true,497592634888⟩,⟨true,497139600676⟩⟩,
        ⟨⟨false,46585600001⟩,⟨false,46651649420⟩⟩, ⟨⟨true,4601748789⟩,⟨true,4592929948⟩⟩,
        ⟨⟨false,467699243⟩,⟨false,468832394⟩⟩, ⟨⟨true,48835109⟩,⟨true,48692197⟩⟩,
        ⟨⟨false,5152786⟩,⟨false,5170873⟩⟩, ⟨⟨true,554631⟩,⟨true,552063⟩⟩,
        ⟨⟨false,59606⟩,⟨false,60288⟩⟩, ⟨⟨true,6796⟩,⟨true,6331⟩⟩,
        ⟨⟨false,545⟩,⟨false,988⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6078646555506⟩,⟨false,6080173075295⟩⟩,
        ⟨⟨true,499897348987⟩,⟨true,499444438163⟩⟩,
        ⟨⟨false,46820319679⟩,⟨false,46886488237⟩⟩, ⟨⟨true,4626212747⟩,⟨true,4617368203⟩⟩,
        ⟨⟨false,470285606⟩,⟨false,471422856⟩⟩, ⟨⟨true,49112892⟩,⟨true,48969385⟩⟩,
        ⟨⟨false,5182795⟩,⟨false,5200968⟩⟩, ⟨⟨true,557921⟩,⟨true,555345⟩⟩,
        ⟨⟨false,59969⟩,⟨false,60649⟩⟩, ⟨⟨true,6836⟩,⟨true,6372⟩⟩,
        ⟨⟨false,552⟩,⟨false,992⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6156884117911⟩,⟨false,6158418838804⟩⟩, [
        ⟨⟨false,6133490329760⟩,⟨false,6135040546056⟩⟩,
        ⟨⟨true,495947016217⟩,⟨true,495489904848⟩⟩,
        ⟨⟨false,46621694300⟩,⟨false,46687906515⟩⟩, ⟨⟨true,4600926846⟩,⟨true,4592102308⟩⟩,
        ⟨⟨false,467718577⟩,⟨false,468851935⟩⟩, ⟨⟨true,48834665⟩,⟨true,48691701⟩⟩,
        ⟨⟨false,5152776⟩,⟨false,5170911⟩⟩, ⟨⟨true,554647⟩,⟨true,552031⟩⟩,
        ⟨⟨false,59590⟩,⟨false,60320⟩⟩, ⟨⟨true,6812⟩,⟨true,6299⟩⟩,
        ⟨⟨false,529⟩,⟨false,1020⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6156884117911⟩,⟨false,6158418838804⟩⟩,
        ⟨⟨true,498251317344⟩,⟨true,497794330401⟩⟩,
        ⟨⟨false,46856423697⟩,⟨false,46922755049⟩⟩, ⟨⟨true,4625390571⟩,⟨true,4616540323⟩⟩,
        ⟨⟨false,470304944⟩,⟨false,471442400⟩⟩, ⟨⟨true,49112448⟩,⟨true,48968889⟩⟩,
        ⟨⟨false,5182785⟩,⟨false,5201006⟩⟩, ⟨⟨true,557937⟩,⟨true,555313⟩⟩,
        ⟨⟨false,59953⟩,⟨false,60681⟩⟩, ⟨⟨true,6852⟩,⟨true,6340⟩⟩,
        ⟨⟨false,536⟩,⟨false,1024⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6209876203998⟩,⟨false,6211418721959⟩⟩, [
        ⟨⟨false,6186447173164⟩,⟨false,6188005277104⟩⟩,
        ⟨⟨true,494031757254⟩,⟨true,493571788966⟩⟩,
        ⟨⟨false,46691966588⟩,⟨false,46758374378⟩⟩, ⟨⟨true,4598312178⟩,⟨true,4589476964⟩⟩,
        ⟨⟨false,467817148⟩,⟨false,468951094⟩⟩, ⟨⟨true,48830923⟩,⟨true,48687887⟩⟩,
        ⟨⟨false,5152897⟩,⟨false,5171081⟩⟩, ⟨⟨true,554663⟩,⟨true,551999⟩⟩,
        ⟨⟨false,59574⟩,⟨false,60352⟩⟩, ⟨⟨true,6828⟩,⟨true,6267⟩⟩,
        ⟨⟨false,513⟩,⟨false,1052⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6209876203998⟩,⟨false,6211418721959⟩⟩,
        ⟨⟨true,496334747075⟩,⟨true,495874904877⟩⟩,
        ⟨⟨false,46926745440⟩,⟨false,46993272355⟩⟩, ⟨⟨true,4622774015⟩,⟨true,4613913085⟩⟩,
        ⟨⟨false,470403587⟩,⟨false,471541631⟩⟩, ⟨⟨true,49108704⟩,⟨true,48965071⟩⟩,
        ⟨⟨false,5182906⟩,⟨false,5201176⟩⟩, ⟨⟨true,557953⟩,⟨true,555281⟩⟩,
        ⟨⟨false,59937⟩,⟨false,60713⟩⟩, ⟨⟨true,6868⟩,⟨true,6308⟩⟩,
        ⟨⟨false,520⟩,⟨false,1056⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6245472066004⟩,⟨false,6247021338634⟩⟩, [
        ⟨⟨false,6221995688729⟩,⟨false,6223560631015⟩⟩,
        ⟨⟨true,492206000321⟩,⟨true,491744007284⟩⟩,
        ⟨⟨false,46786413915⟩,⟨false,46853016075⟩⟩, ⟨⟨true,4593391205⟩,⟨true,4584541470⟩⟩,
        ⟨⟨false,468075330⟩,⟨false,469210309⟩⟩, ⟨⟨true,48817307⟩,⟨true,48674157⟩⟩,
        ⟨⟨false,5153598⟩,⟨false,5171834⟩⟩, ⟨⟨true,554648⟩,⟨true,551936⟩⟩,
        ⟨⟨false,59558⟩,⟨false,60384⟩⟩, ⟨⟨true,6844⟩,⟨true,6235⟩⟩,
        ⟨⟨false,497⟩,⟨false,1084⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6245472066004⟩,⟨false,6247021338634⟩⟩,
        ⟨⟨true,494506523357⟩,⟨true,494044658334⟩⟩,
        ⟨⟨false,47021322206⟩,⟨false,47088043492⟩⟩, ⟨⟨true,4617846207⟩,⟨true,4608970745⟩⟩,
        ⟨⟨false,470662129⟩,⟨false,471801209⟩⟩, ⟨⟨true,49095067⟩,⟨true,48951323⟩⟩,
        ⟨⟨false,5183607⟩,⟨false,5201932⟩⟩, ⟨⟨true,557938⟩,⟨true,555218⟩⟩,
        ⟨⟨false,59921⟩,⟨false,60745⟩⟩, ⟨⟨true,6884⟩,⟨true,6276⟩⟩,
        ⟨⟨false,504⟩,⟨false,1088⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6269184754960⟩,⟨false,6270739545385⟩⟩, [
        ⟨⟨false,6245655514061⟩,⟨false,6247226042606⟩⟩,
        ⟨⟨true,490629846730⟩,⟨true,490166406419⟩⟩,
        ⟨⟨false,46891865034⟩,⟨false,46958642912⟩⟩, ⟨⟨true,4586305476⟩,⟨true,4577438871⟩⟩,
        ⟨⟨false,468553479⟩,⟨false,469689963⟩⟩, ⟨⟨true,48784927⟩,⟨true,48641606⟩⟩,
        ⟨⟨false,5155777⟩,⟨false,5174074⟩⟩, ⟨⟨true,554521⟩,⟨true,551761⟩⟩,
        ⟨⟨false,59544⟩,⟨false,60418⟩⟩, ⟨⟨true,6860⟩,⟨true,6203⟩⟩,
        ⟨⟨false,481⟩,⟨false,1116⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6269184754960⟩,⟨false,6270739545385⟩⟩,
        ⟨⟨true,492926817718⟩,⟨true,492463507231⟩⟩,
        ⟨⟨false,47127013032⟩,⟨false,47193910075⟩⟩, ⟨⟨true,4610744235⟩,⟨true,4601851887⟩⟩,
        ⟨⟨false,471141384⟩,⟨false,472281971⟩⟩, ⟨⟨true,49062612⟩,⟨true,48918696⟩⟩,
        ⟨⟨false,5185793⟩,⟨false,5204176⟩⟩, ⟨⟨true,557811⟩,⟨true,555042⟩⟩,
        ⟨⟨false,59907⟩,⟨false,60779⟩⟩, ⟨⟨true,6900⟩,⟨true,6244⟩⟩,
        ⟨⟨false,488⟩,⟨false,1120⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6284850638217⟩,⟨false,6286409751461⟩⟩, [
        ⟨⟨false,6261268681835⟩,⟨false,6262843584692⟩⟩,
        ⟨⟨true,489350527368⟩,⟨true,488886037394⟩⟩,
        ⟨⟨false,46996989910⟩,⟨false,47063918118⟩⟩, ⟨⟨true,4577642089⟩,⟨true,4568757935⟩⟩,
        ⟨⟨false,469269484⟩,⟨false,470407851⟩⟩, ⟨⟨true,48725603⟩,⟨true,48582047⟩⟩,
        ⟨⟨false,5160687⟩,⟨false,5179050⟩⟩, ⟨⟨true,554133⟩,⟨true,551324⟩⟩,
        ⟨⟨false,59555⟩,⟨false,60477⟩⟩, ⟨⟨true,6876⟩,⟨true,6171⟩⟩,
        ⟨⟨false,465⟩,⟨false,1148⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6284850638217⟩,⟨false,6286409751461⟩⟩,
        ⟨⟨true,491643153999⟩,⟨true,491178795528⟩⟩,
        ⟨⟨false,47232496957⟩,⟨false,47299544417⟩⟩, ⟨⟨true,4602051090⟩,⟨true,4593141166⟩⟩,
        ⟨⟨false,471859859⟩,⟨false,473002338⟩⟩, ⟨⟨true,49003082⟩,⟨true,48858931⟩⟩,
        ⟨⟨false,5190722⟩,⟨false,5209167⟩⟩, ⟨⟨true,557422⟩,⟨true,554603⟩⟩,
        ⟨⟨false,59918⟩,⟨false,60838⟩⟩, ⟨⟨true,6916⟩,⟨true,6212⟩⟩,
        ⟨⟨false,472⟩,⟨false,1152⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6295114759079⟩,⟨false,6296677151642⟩⟩, [
        ⟨⟨false,6271484160175⟩,⟨false,6273062378496⟩⟩,
        ⟨⟨true,488356336461⟩,⟨true,487891071499⟩⟩,
        ⟨⟨false,47093944230⟩,⟨false,47160996454⟩⟩, ⟨⟨true,4568167539⟩,⟨true,4559266423⟩⟩,
        ⟨⟨false,470197265⟩,⟨false,471337766⟩⟩, ⟨⟨true,48634585⟩,⟨true,48490734⟩⟩,
        ⟨⟨false,5169615⟩,⟨false,5188055⟩⟩, ⟨⟨true,553276⟩,⟨true,550416⟩⟩,
        ⟨⟨false,59618⟩,⟨false,60588⟩⟩, ⟨⟨true,6892⟩,⟨true,6139⟩⟩,
        ⟨⟨false,449⟩,⟨false,1180⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6295114759079⟩,⟨false,6296677151642⟩⟩,
        ⟨⟨true,490644209554⟩,⟨true,490179077318⟩⟩,
        ⟨⟨false,47329916763⟩,⟨false,47397088364⟩⟩, ⟨⟨true,4592530863⟩,⟨true,4583603943⟩⟩,
        ⟨⟨false,472792132⟩,⟨false,473936751⟩⟩, ⟨⟨true,48911621⟩,⟨true,48767174⟩⟩,
        ⟨⟨false,5199694⟩,⟨false,5218215⟩⟩, ⟨⟨true,556560⟩,⟨true,553687⟩⟩,
        ⟨⟨false,59981⟩,⟨false,60949⟩⟩, ⟨⟨true,6932⟩,⟨true,6180⟩⟩,
        ⟨⟨false,456⟩,⟨false,1184⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6301784076965⟩,⟨false,6303348892888⟩⟩, [
        ⟨⟨false,6278111105013⟩,⟨false,6279691770403⟩⟩,
        ⟨⟨true,487609031785⟩,⟨true,487143197150⟩⟩,
        ⟨⟨false,47178345601⟩,⟨false,47245497363⟩⟩, ⟨⟨true,4558620511⟩,⟨true,4549703857⟩⟩,
        ⟨⟨false,471278837⟩,⟨false,472421604⟩⟩, ⟨⟨true,48511882⟩,⟨true,48367683⟩⟩,
        ⟨⟨false,5183537⟩,⟨false,5202066⟩⟩, ⟨⟨true,551713⟩,⟨true,548798⟩⟩,
        ⟨⟨false,59774⟩,⟨false,60793⟩⟩, ⟨⟨true,6895⟩,⟨true,6094⟩⟩,
        ⟨⟨false,433⟩,⟨false,1212⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6301784076965⟩,⟨false,6303348892888⟩⟩,
        ⟨⟨true,489892111746⟩,⟨true,489426410522⟩⟩,
        ⟨⟨false,47414861144⟩,⟨false,47482132470⟩⟩, ⟨⟨true,4582922222⟩,⟨true,4573979718⟩⟩,
        ⟨⟨false,473880707⟩,⟨false,475027601⟩⟩, ⟨⟨true,48788122⟩,⟨true,48643324⟩⟩,
        ⟨⟨false,5213706⟩,⟨false,5232319⟩⟩, ⟨⟨true,554987⟩,⟨true,552061⟩⟩,
        ⟨⟨false,60139⟩,⟨false,61157⟩⟩, ⟨⟨true,6935⟩,⟨true,6135⟩⟩,
        ⟨⟨false,440⟩,⟨false,1216⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5469525280459⟩,⟨false,5476120142186⟩⟩, [
        ⟨⟨false,5435576394858⟩,⟨false,5442176528540⟩⟩,
        ⟨⟨true,606907877683⟩,⟨true,605707369764⟩⟩,
        ⟨⟨false,67587151823⟩,⟨false,67773713919⟩⟩, ⟨⟨true,7578484383⟩,⟨true,7551680802⟩⟩,
        ⟨⟨false,844879177⟩,⟨false,848553753⟩⟩, ⟨⟨true,95136002⟩,⟨true,94647586⟩⟩,
        ⟨⟨false,10616458⟩,⟨false,10680004⟩⟩, ⟨⟨true,1200478⟩,⟨true,1192315⟩⟩,
        ⟨⟨false,134058⟩,⟨false,135122⟩⟩, ⟨⟨true,15246⟩,⟨true,15074⟩⟩,
        ⟨⟨false,1676⟩,⟨false,1744⟩⟩, ⟨⟨true,223⟩,⟨true,164⟩⟩], [
        ⟨⟨false,5469525280459⟩,⟨false,5476120142186⟩⟩,
        ⟨⟨true,610703498985⟩,⟨true,609500593542⟩⟩,
        ⟨⟨false,68011539664⟩,⟨false,68198708606⟩⟩, ⟨⟨true,7626133244⟩,⟨true,7599223236⟩⟩,
        ⟨⟨false,850211983⟩,⟨false,853902867⟩⟩, ⟨⟨true,95737264⟩,⟨true,95246518⟩⟩,
        ⟨⟨false,10683807⟩,⟨false,10747672⟩⟩, ⟨⟨true,1208104⟩,⟨true,1199898⟩⟩,
        ⟨⟨false,134911⟩,⟨false,135983⟩⟩, ⟨⟨true,15342⟩,⟨true,15172⟩⟩,
        ⟨⟨false,1687⟩,⟨false,1753⟩⟩, ⟨⟨true,224⟩,⟨true,164⟩⟩, ⟨⟨true,6⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8918540069335⟩,⟨false,8928781579195⟩⟩, [
        ⟨⟨false,8868311876160⟩,⟨false,8878565353906⟩⟩,
        ⟨⟨true,940894438875⟩,⟨true,939060110204⟩⟩,
        ⟨⟨false,100017036478⟩,⟨false,100292851334⟩⟩,
        ⟨⟨true,10750408648⟩,⟨true,10712173836⟩⟩, ⟨⟨false,1153426107⟩,⟨false,1158487844⟩⟩,
        ⟨⟨true,125472567⟩,⟨true,124821525⟩⟩, ⟨⟨false,13572235⟩,⟨false,13654424⟩⟩,
        ⟨⟨true,1492610⟩,⟨true,1482322⟩⟩, ⟨⟨false,162544⟩,⟨false,163876⟩⟩,
        ⟨⟨true,18102⟩,⟨true,17855⟩⟩, ⟨⟨false,1925⟩,⟨false,2049⟩⟩, ⟨⟨true,276⟩,⟨true,165⟩⟩], [
        ⟨⟨false,8918540069335⟩,⟨false,8928781579195⟩⟩,
        ⟨⟨true,946277308733⟩,⟨true,944439865558⟩⟩,
        ⟨⟨false,100596312591⟩,⟨false,100872940100⟩⟩,
        ⟨⟨true,10813238344⟩,⟨true,10774863491⟩⟩, ⟨⟨false,1160242722⟩,⟨false,1165325405⟩⟩,
        ⟨⟨true,126220015⟩,⟨true,125566043⟩⟩, ⟨⟨false,13653892⟩,⟨false,13736471⟩⟩,
        ⟨⟨true,1501655⟩,⟨true,1491311⟩⟩, ⟨⟨false,163537⟩,⟨false,164876⟩⟩,
        ⟨⟨true,18212⟩,⟨true,17967⟩⟩, ⟨⟨false,1938⟩,⟨false,2060⟩⟩, ⟨⟨true,277⟩,⟨true,165⟩⟩,
        ⟨⟨true,22⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11074384201763⟩,⟨false,11086585220876⟩⟩, [
        ⟨⟨false,11016764740936⟩,⟨false,11028982958322⟩⟩,
        ⟨⟨true,1118902707749⟩,⟨true,1116740135513⟩⟩,
        ⟨⟨false,114748147017⟩,⟨false,115065190307⟩⟩,
        ⟨⟨true,11979355024⟩,⟨true,11936505978⟩⟩, ⟨⟨false,1255428386⟩,⟨false,1260975447⟩⟩,
        ⟨⟨true,134039846⟩,⟨true,133339654⟩⟩, ⟨⟨false,14285202⟩,⟨false,14372268⟩⟩,
        ⟨⟨true,1552907⟩,⟨true,1542118⟩⟩, ⟨⟨false,167549⟩,⟨false,168972⟩⟩,
        ⟨⟨true,18554⟩,⟨true,18256⟩⟩, ⟨⟨false,1934⟩,⟨false,2110⟩⟩, ⟨⟨true,308⟩,⟨true,149⟩⟩], [
        ⟨⟨false,11074384201763⟩,⟨false,11086585220876⟩⟩,
        ⟨⟨true,1124900045779⟩,⟨true,1122734198288⟩⟩,
        ⟨⟨false,115378603047⟩,⟨false,115696522928⟩⟩,
        ⟨⟨true,12046468392⟩,⟨true,12003469666⟩⟩, ⟨⟨false,1262602750⟩,⟨false,1268171932⟩⟩,
        ⟨⟨true,134817433⟩,⟨true,134114185⟩⟩, ⟨⟨false,14369383⟩,⟨false,14456850⟩⟩,
        ⟨⟨true,1562166⟩,⟨true,1551318⟩⟩, ⟨⟨false,168561⟩,⟨false,169989⟩⟩,
        ⟨⟨true,18664⟩,⟨true,18369⟩⟩, ⟨⟨false,1948⟩,⟨false,2122⟩⟩, ⟨⟨true,309⟩,⟨true,149⟩⟩,
        ⟨⟨true,38⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12410107612099⟩,⟨false,12423324621775⟩⟩, [
        ⟨⟨false,12349366802981⟩,⟨false,12362604366575⟩⟩,
        ⟨⟨true,1209964476589⟩,⟨true,1207634662446⟩⟩,
        ⟨⟨false,120970945285⟩,⟨false,121306290757⟩⟩,
        ⟨⟨true,12408667330⟩,⟨true,12364078540⟩⟩, ⟨⟨false,1284911236⟩,⟨false,1290612332⟩⟩,
        ⟨⟨true,136092881⟩,⟨true,135379591⟩⟩, ⟨⟨false,14426802⟩,⟨false,14514978⟩⟩,
        ⟨⟨true,1562876⟩,⟨true,1551960⟩⟩, ⟨⟨false,168215⟩,⟨false,169693⟩⟩,
        ⟨⟨true,18628⟩,⟨true,18280⟩⟩, ⟨⟨false,1918⟩,⟨false,2142⟩⟩, ⟨⟨true,340⟩,⟨true,133⟩⟩], [
        ⟨⟨false,12410107612099⟩,⟨false,12423324621775⟩⟩,
        ⟨⟨true,1216176297264⟩,⟨true,1213843196319⟩⟩,
        ⟨⟨false,121616190060⟩,⟨false,121952429991⟩⟩,
        ⟨⟨true,12476806397⟩,⟨true,12432065486⟩⟩, ⟨⟨false,1292156639⟩,⟨false,1297880105⟩⟩,
        ⟨⟨true,136875439⟩,⟨true,136159069⟩⟩, ⟨⟨false,14511327⟩,⟨false,14599909⟩⟩,
        ⟨⟨true,1572161⟩,⟨true,1561185⟩⟩, ⟨⟨false,169228⟩,⟨false,170710⟩⟩,
        ⟨⟨true,18738⟩,⟨true,18393⟩⟩, ⟨⟨false,1932⟩,⟨false,2154⟩⟩, ⟨⟨true,341⟩,⟨true,133⟩⟩,
        ⟨⟨true,54⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13230445166837⟩,⟨false,13244164553460⟩⟩, [
        ⟨⟨false,13168515411483⟩,⟨false,13182257204269⟩⟩,
        ⟨⟨true,1253980287323⟩,⟨true,1251566506752⟩⟩,
        ⟨⟨false,123341377049⟩,⟨false,123684419048⟩⟩,
        ⟨⟨true,12537916268⟩,⟨true,12492732708⟩⟩, ⟨⟨false,1291933399⟩,⟨false,1297676939⟩⟩,
        ⟨⟨true,136481142⟩,⟨true,135764934⟩⟩, ⟨⟨false,14448041⟩,⟨false,14536442⟩⟩,
        ⟨⟨true,1564091⟩,⟨true,1553113⟩⟩, ⟨⟨false,168256⟩,⟨false,169783⟩⟩,
        ⟨⟨true,18660⟩,⟨true,18264⟩⟩, ⟨⟨false,1902⟩,⟨false,2174⟩⟩, ⟨⟨true,372⟩,⟨true,117⟩⟩], [
        ⟨⟨false,13230445166837⟩,⟨false,13244164553460⟩⟩,
        ⟨⟨true,1260256626362⟩,⟨true,1257839570295⟩⟩,
        ⟨⟨false,123990143985⟩,⟨false,124334084832⟩⟩,
        ⟨⟨true,12606249146⟩,⟨true,12560912941⟩⟩, ⟨⟨false,1299189469⟩,⟨false,1304955418⟩⟩,
        ⟨⟨true,137264296⟩,⟨true,136545004⟩⟩, ⟨⟨false,14532601⟩,⟨false,14621406⟩⟩,
        ⟨⟨true,1573379⟩,⟨true,1562341⟩⟩, ⟨⟨false,169269⟩,⟨false,170800⟩⟩,
        ⟨⟨true,18770⟩,⟨true,18377⟩⟩, ⟨⟨false,1916⟩,⟨false,2186⟩⟩, ⟨⟨true,373⟩,⟨true,117⟩⟩,
        ⟨⟨true,70⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13729841702817⟩,⟨false,13743792933706⟩⟩, [
        ⟨⟨false,13667527281724⟩,⟨false,13681501794324⟩⟩,
        ⟨⟨true,1273468642023⟩,⟨true,1271013046897⟩⟩,
        ⟨⟨false,124108029296⟩,⟨false,124454061850⟩⟩,
        ⟨⟨true,12568648240⟩,⟨true,12523289909⟩⟩, ⟨⟨false,1293163889⟩,⟨false,1298916818⟩⟩,
        ⟨⟨true,136531660⟩,⟨true,135814942⟩⟩, ⟨⟨false,14450072⟩,⟨false,14538538⟩⟩,
        ⟨⟨true,1564201⟩,⟨true,1553174⟩⟩, ⟨⟨false,168240⟩,⟨false,169815⟩⟩,
        ⟨⟨true,18692⟩,⟨true,18248⟩⟩, ⟨⟨false,1886⟩,⟨false,2206⟩⟩, ⟨⟨true,404⟩,⟨true,101⟩⟩], [
        ⟨⟨false,13729841702817⟩,⟨false,13743792933706⟩⟩,
        ⟨⟨true,1279760306289⟩,⟨true,1277301442281⟩⟩,
        ⟨⟨false,124757413623⟩,⟨false,125104345940⟩⟩,
        ⟨⟨true,12637006305⟩,⟨true,12591495241⟩⟩, ⟨⟨false,1300420989⟩,⟨false,1306196329⟩⟩,
        ⟨⟨true,137314857⟩,⟨true,136595053⟩⟩, ⟨⟨false,14534633⟩,⟨false,14623504⟩⟩,
        ⟨⟨true,1573489⟩,⟨true,1562402⟩⟩, ⟨⟨false,169253⟩,⟨false,170832⟩⟩,
        ⟨⟨true,18802⟩,⟨true,18361⟩⟩, ⟨⟨false,1900⟩,⟨false,2218⟩⟩, ⟨⟨true,405⟩,⟨true,101⟩⟩,
        ⟨⟨true,86⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14031194572672⟩,⟨false,14045241081595⟩⟩, [
        ⟨⟨false,13968788626211⟩,⟨false,13982858746330⟩⟩,
        ⟨⟨true,1280787795713⟩,⟨true,1278311292798⟩⟩,
        ⟨⟨false,124290215921⟩,⟨false,124637256303⟩⟩,
        ⟨⟨true,12573357328⟩,⟨true,12527960106⟩⟩, ⟨⟨false,1293286362⟩,⟨false,1299040699⟩⟩,
        ⟨⟨true,136534999⟩,⟨true,135818199⟩⟩, ⟨⟨false,14450137⟩,⟨false,14538651⟩⟩,
        ⟨⟨true,1564233⟩,⟨true,1553158⟩⟩, ⟨⟨false,168224⟩,⟨false,169847⟩⟩,
        ⟨⟨true,18724⟩,⟨true,18232⟩⟩, ⟨⟨false,1870⟩,⟨false,2238⟩⟩, ⟨⟨true,436⟩,⟨true,85⟩⟩], [
        ⟨⟨false,14031194572672⟩,⟨false,14045241081595⟩⟩,
        ⟨⟨true,1287081804407⟩,⟨true,1284602034193⟩⟩,
        ⟨⟨false,124939661778⟩,⟨false,125287602063⟩⟩,
        ⟨⟨true,12641717045⟩,⟨true,12596167086⟩⟩, ⟨⟨false,1300543507⟩,⟨false,1306320257⟩⟩,
        ⟨⟨true,137318200⟩,⟨true,136598312⟩⟩, ⟨⟨false,14534698⟩,⟨false,14623617⟩⟩,
        ⟨⟨true,1573521⟩,⟨true,1562386⟩⟩, ⟨⟨false,169237⟩,⟨false,170864⟩⟩,
        ⟨⟨true,18834⟩,⟨true,18345⟩⟩, ⟨⟨false,1884⟩,⟨false,2250⟩⟩, ⟨⟨true,437⟩,⟨true,85⟩⟩,
        ⟨⟨true,102⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14211447369058⟩,⟨false,14225524189155⟩⟩, [
        ⟨⟨false,14149031743899⟩,⟨false,14163132242904⟩⟩,
        ⟨⟨true,1282492439276⟩,⟨true,1280005238597⟩⟩,
        ⟨⟨false,124309390521⟩,⟨false,124656659551⟩⟩,
        ⟨⟨true,12573600407⟩,⟨true,12528198915⟩⟩, ⟨⟨false,1293289487⟩,⟨false,1299043937⟩⟩,
        ⟨⟨true,136535069⟩,⟨true,135818221⟩⟩, ⟨⟨false,14450121⟩,⟨false,14538683⟩⟩,
        ⟨⟨true,1564265⟩,⟨true,1553142⟩⟩, ⟨⟨false,168208⟩,⟨false,169879⟩⟩,
        ⟨⟨true,18756⟩,⟨true,18216⟩⟩, ⟨⟨false,1854⟩,⟨false,2270⟩⟩, ⟨⟨true,468⟩,⟨true,69⟩⟩], [
        ⟨⟨false,14211447369058⟩,⟨false,14225524189155⟩⟩,
        ⟨⟨true,1288786568447⟩,⟨true,1286296100467⟩⟩,
        ⟨⟨false,124958837963⟩,⟨false,125307006905⟩⟩,
        ⟨⟨true,12641960146⟩,⟨true,12596405916⟩⟩, ⟨⟨false,1300546632⟩,⟨false,1306323495⟩⟩,
        ⟨⟨true,137318270⟩,⟨true,136598334⟩⟩, ⟨⟨false,14534682⟩,⟨false,14623649⟩⟩,
        ⟨⟨true,1573553⟩,⟨true,1562370⟩⟩, ⟨⟨false,169221⟩,⟨false,170896⟩⟩,
        ⟨⟨true,18866⟩,⟨true,18329⟩⟩, ⟨⟨false,1868⟩,⟨false,2282⟩⟩, ⟨⟨true,469⟩,⟨true,69⟩⟩,
        ⟨⟨true,118⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14318312364160⟩,⟨false,14332406155266⟩⟩, [
        ⟨⟨false,14255894138158⟩,⟨false,14270011635280⟩⟩,
        ⟨⟨true,1281909312172⟩,⟨true,1279415972771⟩⟩,
        ⟨⟨false,124314527354⟩,⟨false,124661871643⟩⟩,
        ⟨⟨true,12573549526⟩,⟨true,12528146934⟩⟩, ⟨⟨false,1293290010⟩,⟨false,1299044518⟩⟩,
        ⟨⟨true,136535083⟩,⟨true,135818186⟩⟩, ⟨⟨false,14450105⟩,⟨false,14538715⟩⟩,
        ⟨⟨true,1564282⟩,⟨true,1553111⟩⟩, ⟨⟨false,168192⟩,⟨false,169911⟩⟩,
        ⟨⟨true,18773⟩,⟨true,18185⟩⟩, ⟨⟨false,1838⟩,⟨false,2302⟩⟩, ⟨⟨true,485⟩,⟨true,38⟩⟩], [
        ⟨⟨false,14318312364160⟩,⟨false,14332406155266⟩⟩,
        ⟨⟨true,1288203415512⟩,⟨true,1285706809043⟩⟩,
        ⟨⟨false,124963975071⟩,⟨false,125312219275⟩⟩,
        ⟨⟨true,12641909264⟩,⟨true,12596353933⟩⟩, ⟨⟨false,1300547155⟩,⟨false,1306324076⟩⟩,
        ⟨⟨true,137318284⟩,⟨true,136598299⟩⟩, ⟨⟨false,14534666⟩,⟨false,14623681⟩⟩,
        ⟨⟨true,1573570⟩,⟨true,1562339⟩⟩, ⟨⟨false,169205⟩,⟨false,170928⟩⟩,
        ⟨⟨true,18883⟩,⟨true,18298⟩⟩, ⟨⟨false,1852⟩,⟨false,2314⟩⟩, ⟨⟨true,486⟩,⟨true,38⟩⟩,
        ⟨⟨true,134⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14381107989165⟩,⟨false,14395221700591⟩⟩, [
        ⟨⟨false,14318675977128⟩,⟨false,14332813465071⟩⟩,
        ⟨⟨true,1280625407235⟩,⟨true,1278128016599⟩⟩,
        ⟨⟨false,124341948058⟩,⟨false,124689447083⟩⟩,
        ⟨⟨true,12572940353⟩,⟨true,12527532656⟩⟩, ⟨⟨false,1293304003⟩,⟨false,1299058701⟩⟩,
        ⟨⟨true,136534777⟩,⟨true,135817827⟩⟩, ⟨⟨false,14450092⟩,⟨false,14538750⟩⟩,
        ⟨⟨true,1564298⟩,⟨true,1553079⟩⟩, ⟨⟨false,168176⟩,⟨false,169943⟩⟩,
        ⟨⟨true,18789⟩,⟨true,18153⟩⟩, ⟨⟨false,1822⟩,⟨false,2334⟩⟩, ⟨⟨true,501⟩,⟨true,6⟩⟩], [
        ⟨⟨false,14381107989165⟩,⟨false,14395221700591⟩⟩,
        ⟨⟨true,1286919204266⟩,⟨true,1284418547371⟩⟩,
        ⟨⟨false,124991402817⟩,⟨false,125339801762⟩⟩,
        ⟨⟨true,12641299925⟩,⟨true,12595739485⟩⟩, ⟨⟨false,1300561154⟩,⟨false,1306338265⟩⟩,
        ⟨⟨true,137317978⟩,⟨true,136597939⟩⟩, ⟨⟨false,14534653⟩,⟨false,14623716⟩⟩,
        ⟨⟨true,1573586⟩,⟨true,1562307⟩⟩, ⟨⟨false,169189⟩,⟨false,170960⟩⟩,
        ⟨⟨true,18899⟩,⟨true,18266⟩⟩, ⟨⟨false,1836⟩,⟨false,2346⟩⟩, ⟨⟨true,502⟩,⟨true,6⟩⟩,
        ⟨⟨true,150⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14417684241142⟩,⟨false,14431815516474⟩⟩, [
        ⟨⟨false,14355228733536⟩,⟨false,14369383856861⟩⟩,
        ⟨⟨true,1279326857740⟩,⟨true,1276826676145⟩⟩,
        ⟨⟨false,124388761660⟩,⟨false,124736440993⟩⟩,
        ⟨⟨true,12571228137⟩,⟨true,12525811100⟩⟩, ⟨⟨false,1293367481⟩,⟨false,1299122670⟩⟩,
        ⟨⟨true,136532416⟩,⟨true,135815397⟩⟩, ⟨⟨false,14450159⟩,⟨false,14538865⟩⟩,
        ⟨⟨true,1564314⟩,⟨true,1553047⟩⟩, ⟨⟨false,168160⟩,⟨false,169975⟩⟩,
        ⟨⟨true,18805⟩,⟨true,18121⟩⟩, ⟨⟨false,1806⟩,⟨false,2366⟩⟩, ⟨⟨true,517⟩,⟨false,26⟩⟩], [
        ⟨⟨false,14417684241142⟩,⟨false,14431815516474⟩⟩,
        ⟨⟨true,1285619795485⟩,⟨true,1283116348719⟩⟩,
        ⟨⟨false,125038248291⟩,⟨false,125386827548⟩⟩,
        ⟨⟨true,12639586510⟩,⟨true,12594016727⟩⟩, ⟨⟨false,1300624677⟩,⟨false,1306402278⟩⟩,
        ⟨⟨true,137315611⟩,⟨true,136595507⟩⟩, ⟨⟨false,14534720⟩,⟨false,14623831⟩⟩,
        ⟨⟨true,1573602⟩,⟨true,1562275⟩⟩, ⟨⟨false,169173⟩,⟨false,170992⟩⟩,
        ⟨⟨true,18915⟩,⟨true,18234⟩⟩, ⟨⟨false,1820⟩,⟨false,2378⟩⟩, ⟨⟨true,518⟩,⟨false,26⟩⟩,
        ⟨⟨true,166⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14438801858117⟩,⟨false,14452946812083⟩⟩, [
        ⟨⟨false,14376318977915⟩,⟨false,14390487835211⟩⟩,
        ⟨⟨true,1278257974034⟩,⟨true,1275755826560⟩⟩,
        ⟨⟨false,124443329129⟩,⟨false,124791180401⟩⟩,
        ⟨⟨true,12568421971⟩,⟨true,12522992563⟩⟩, ⟨⟨false,1293512813⟩,⟨false,1299268860⟩⟩,
        ⟨⟨true,136524858⟩,⟨true,135807738⟩⟩, ⟨⟨false,14450533⟩,⟨false,14539292⟩⟩,
        ⟨⟨true,1564317⟩,⟨true,1553002⟩⟩, ⟨⟨false,168144⟩,⟨false,170007⟩⟩,
        ⟨⟨true,18821⟩,⟨true,18089⟩⟩, ⟨⟨false,1790⟩,⟨false,2398⟩⟩, ⟨⟨true,533⟩,⟨false,58⟩⟩], [
        ⟨⟨false,14438801858117⟩,⟨false,14452946812083⟩⟩,
        ⟨⟨true,1284549504183⟩,⟨true,1282044092485⟩⟩,
        ⟨⟨false,125092888676⟩,⟨false,125441639903⟩⟩,
        ⟨⟨true,12636776540⟩,⟨true,12591194377⟩⟩, ⟨⟨false,1300770209⟩,⟨false,1306548668⟩⟩,
        ⟨⟨true,137308044⟩,⟨true,136587838⟩⟩, ⟨⟨false,14535094⟩,⟨false,14624259⟩⟩,
        ⟨⟨true,1573605⟩,⟨true,1562230⟩⟩, ⟨⟨false,169157⟩,⟨false,171024⟩⟩,
        ⟨⟨true,18931⟩,⟨true,18202⟩⟩, ⟨⟨false,1804⟩,⟨false,2410⟩⟩, ⟨⟨true,534⟩,⟨false,58⟩⟩,
        ⟨⟨true,182⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14450887410631⟩,⟨false,14465042272752⟩⟩, [
        ⟨⟨false,14388378133357⟩,⟨false,14402556934967⟩⟩,
        ⟨⟨true,1277463072622⟩,⟨true,1274959510619⟩⟩,
        ⟨⟨false,124495953995⟩,⟨false,124843954369⟩⟩,
        ⟨⟨true,12564922756⟩,⟨true,12519479733⟩⟩, ⟨⟨false,1293746494⟩,⟨false,1299503718⟩⟩,
        ⟨⟨true,136509208⟩,⟨true,135791947⟩⟩, ⟨⟨false,14451567⟩,⟨false,14540379⟩⟩,
        ⟨⟨true,1564270⟩,⟨true,1552907⟩⟩, ⟨⟨false,168128⟩,⟨false,170039⟩⟩,
        ⟨⟨true,18837⟩,⟨true,18057⟩⟩, ⟨⟨false,1774⟩,⟨false,2430⟩⟩, ⟨⟨true,549⟩,⟨false,90⟩⟩], [
        ⟨⟨false,14450887410631⟩,⟨false,14465042272752⟩⟩,
        ⟨⟨true,1283752847488⟩,⟨true,1281246021879⟩⟩,
        ⟨⟨false,125145630766⟩,⟨false,125494531182⟩⟩,
        ⟨⟨true,12633269462⟩,⟨true,12587673673⟩⟩, ⟨⟨false,1301004420⟩,⟨false,1306784060⟩⟩,
        ⟨⟨true,137292357⟩,⟨true,136572013⟩⟩, ⟨⟨false,14536129⟩,⟨false,14625349⟩⟩,
        ⟨⟨true,1573558⟩,⟨true,1562135⟩⟩, ⟨⟨false,169141⟩,⟨false,171056⟩⟩,
        ⟨⟨true,18947⟩,⟨true,18170⟩⟩, ⟨⟨false,1788⟩,⟨false,2442⟩⟩, ⟨⟨true,550⟩,⟨false,90⟩⟩,
        ⟨⟨true,198⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14457743303186⟩,⟨false,14471904997209⟩⟩, [
        ⟨⟨false,14395211337694⟩,⟨false,14409396991301⟩⟩,
        ⟨⟨true,1276908003438⟩,⟨true,1274403428567⟩⟩,
        ⟨⟨false,124541173495⟩,⟨false,124889295747⟩⟩,
        ⟨⟨true,12561228198⟩,⟨true,12515771813⟩⟩, ⟨⟨false,1294049222⟩,⟨false,1299807839⟩⟩,
        ⟨⟨true,136484351⟩,⟨true,135766909⟩⟩, ⟨⟨false,14453594⟩,⟨false,14542466⟩⟩,
        ⟨⟨true,1564125⟩,⟨true,1552713⟩⟩, ⟨⟨false,168117⟩,⟨false,170076⟩⟩,
        ⟨⟨true,18853⟩,⟨true,18025⟩⟩, ⟨⟨false,1758⟩,⟨false,2462⟩⟩, ⟨⟨true,565⟩,⟨false,122⟩⟩], [
        ⟨⟨false,14457743303186⟩,⟨false,14471904997209⟩⟩,
        ⟨⟨true,1283195924540⟩,⟨true,1280688086111⟩⟩,
        ⟨⟨false,125191002166⟩,⟨false,125540024602⟩⟩,
        ⟨⟨true,12629562422⟩,⟨true,12583953247⟩⟩, ⟨⟨false,1301308177⟩,⟨false,1307089211⟩⟩,
        ⟨⟨true,137267415⟩,⟨true,136546892⟩⟩, ⟨⟨false,14538162⟩,⟨false,14627445⟩⟩,
        ⟨⟨true,1573412⟩,⟨true,1561940⟩⟩, ⟨⟨false,169130⟩,⟨false,171093⟩⟩,
        ⟨⟨true,18963⟩,⟨true,18138⟩⟩, ⟨⟨false,1772⟩,⟨false,2474⟩⟩, ⟨⟨true,566⟩,⟨false,122⟩⟩,
        ⟨⟨true,214⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14461598418616⟩,⟨false,14475764652945⟩⟩, [
        ⟨⟨false,14399048433074⟩,⟨false,14413238635947⟩⟩,
        ⟨⟨true,1276537247792⟩,⟨true,1274031961331⟩⟩,
        ⟨⟨false,124577071749⟩,⟨false,124925289879⟩⟩,
        ⟨⟨true,12557745218⟩,⟨true,12512276674⟩⟩, ⟨⟨false,1294387849⟩,⟨false,1300147948⟩⟩,
        ⟨⟨true,136451381⟩,⟨true,135733724⟩⟩, ⟨⟨false,14456792⟩,⟨false,14545731⟩⟩,
        ⟨⟨true,1563835⟩,⟨true,1552371⟩⟩, ⟨⟨false,168124⟩,⟨false,170131⟩⟩,
        ⟨⟨true,18869⟩,⟨true,17993⟩⟩, ⟨⟨false,1742⟩,⟨false,2494⟩⟩, ⟨⟨true,581⟩,⟨false,154⟩⟩], [
        ⟨⟨false,14461598418616⟩,⟨false,14475764652945⟩⟩,
        ⟨⟨true,1282823420456⟩,⟨true,1280314869975⟩⟩,
        ⟨⟨false,125227070415⟩,⟨false,125576188912⟩⟩,
        ⟨⟨true,12626062879⟩,⟨true,12580441515⟩⟩, ⟨⟨false,1301648421⟩,⟨false,1307430943⟩⟩,
        ⟨⟨true,137234285⟩,⟨true,136513548⟩⟩, ⟨⟨false,14541375⟩,⟨false,14630725⟩⟩,
        ⟨⟨true,1573118⟩,⟨true,1561598⟩⟩, ⟨⟨false,169137⟩,⟨false,171148⟩⟩,
        ⟨⟨true,18979⟩,⟨true,18106⟩⟩, ⟨⟨false,1756⟩,⟨false,2506⟩⟩, ⟨⟨true,582⟩,⟨false,154⟩⟩,
        ⟨⟨true,230⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14463747172418⟩,⟨false,14477916336668⟩⟩, [
        ⟨⟨false,14401183688903⟩,⟨false,14415376823870⟩⟩,
        ⟨⟨true,1276297896993⟩,⟨true,1273792121367⟩⟩,
        ⟨⟨false,124603943465⟩,⟨false,124952234895⟩⟩,
        ⟨⟨true,12554723684⟩,⟨true,12509244702⟩⟩, ⟨⟨false,1294728115⟩,⟨false,1300489674⟩⟩,
        ⟨⟨true,136413022⟩,⟨true,135695130⟩⟩, ⟨⟨false,14461104⟩,⟨false,14550117⟩⟩,
        ⟨⟨true,1563368⟩,⟨true,1551853⟩⟩, ⟨⟨false,168155⟩,⟨false,170211⟩⟩,
        ⟨⟨true,18885⟩,⟨true,17961⟩⟩, ⟨⟨false,1726⟩,⟨false,2526⟩⟩, ⟨⟨true,597⟩,⟨false,186⟩⟩], [
        ⟨⟨false,14463747172418⟩,⟨false,14477916336668⟩⟩,
        ⟨⟨true,1282582551867⟩,⟨true,1280073511415⟩⟩,
        ⟨⟨false,125254113069⟩,⟨false,125603305074⟩⟩,
        ⟨⟨true,12623022063⟩,⟨true,12577390224⟩⟩, ⟨⟨false,1301990867⟩,⟨false,1307774850⟩⟩,
        ⟨⟨true,137195679⟩,⟨true,136474707⟩⟩, ⟨⟨false,14545715⟩,⟨false,14635137⟩⟩,
        ⟨⟨true,1572648⟩,⟨true,1561077⟩⟩, ⟨⟨false,169168⟩,⟨false,171229⟩⟩,
        ⟨⟨true,18995⟩,⟨true,18074⟩⟩, ⟨⟨false,1740⟩,⟨false,2538⟩⟩, ⟨⟨true,598⟩,⟨false,186⟩⟩,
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
        (hz : (⟨⟨true,274877906944⟩,⟨true,265060838839⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,274877906944⟩,⟨true,265060838839⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z42B0
