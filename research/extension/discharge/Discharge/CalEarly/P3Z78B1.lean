import Discharge.CalEarly.P3Z78D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z78B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z78D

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

private def midA : Iv := ⟨⟨false,22654303770694⟩,⟨false,22656342104864⟩⟩
private def halfA : Iv := ⟨⟨false,4014144406235⟩,⟨false,4014207649672⟩⟩
private def midB : Iv := ⟨⟨false,30720251702673⟩,⟨false,30721302491476⟩⟩
private def halfB : Iv := ⟨⟨false,4050752736940⟩,⟨false,4051803525743⟩⟩
private def midDiff : Iv := ⟨⟨true,8065947931981⟩,⟨true,8064960386611⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139913504651⟩,⟨true,4139857898701⟩⟩,
    ⟨⟨false,132034087479⟩,⟨false,132035011977⟩⟩, ⟨⟨false,1178384122⟩,⟨false,1178474975⟩⟩,
    ⟨⟨true,13615039⟩,⟨true,13614911⟩⟩, ⟨⟨true,1046518⟩,⟨true,1046425⟩⟩,
    ⟨⟨false,10905⟩,⟨false,10909⟩⟩, ⟨⟨false,1359⟩,⟨false,1363⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139859374629⟩,⟨false,4139912064582⟩⟩,
    ⟨⟨false,128616150888⟩,⟨false,128652158431⟩⟩, ⟨⟨false,1396621299⟩,⟨false,1397291070⟩⟩,
    ⟨⟨true,11345186⟩,⟨true,11332596⟩⟩, ⟨⟨true,1198518⟩,⟨true,1197252⟩⟩,
    ⟨⟨false,4271⟩,⟨false,4294⟩⟩, ⟨⟨false,1751⟩,⟨false,1760⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1832470892705⟩,⟨false,1833073808916⟩⟩, [
        ⟨⟨false,1820960626361⟩,⟨false,1821569547938⟩⟩,
        ⟨⟨true,204351706020⟩,⟨true,204184245357⟩⟩,
        ⟨⟨false,22926646806⟩,⟨false,22956819264⟩⟩, ⟨⟨true,2582505181⟩,⟨true,2577807904⟩⟩,
        ⟨⟨false,290232736⟩,⟨false,290911526⟩⟩, ⟨⟨true,32814393⟩,⟨true,32720595⟩⟩,
        ⟨⟨false,3693738⟩,⟨false,3706340⟩⟩, ⟨⟨true,419187⟩,⟨true,417503⟩⟩,
        ⟨⟨false,47236⟩,⟨false,47485⟩⟩, ⟨⟨true,5405⟩,⟨true,5332⟩⟩,
        ⟨⟨false,583⟩,⟨false,635⟩⟩, ⟨⟨true,95⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1832470892705⟩,⟨false,1833073808916⟩⟩,
        ⟨⟨true,205645878657⟩,⟨true,205478437698⟩⟩,
        ⟨⟨false,23072359753⟩,⟨false,23102605269⟩⟩, ⟨⟨true,2598949767⟩,⟨true,2594235597⟩⟩,
        ⟨⟨false,292087231⟩,⟨false,292768928⟩⟩, ⟨⟨true,33024458⟩,⟨true,32930220⟩⟩,
        ⟨⟨false,3717462⟩,⟨false,3730131⟩⟩, ⟨⟨true,421886⟩,⟨true,420192⟩⟩,
        ⟨⟨false,47540⟩,⟨false,47790⟩⟩, ⟨⟨true,5440⟩,⟨true,5366⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3166345863272⟩,⟨false,3167336950043⟩⟩, [
        ⟨⟨false,3148478089121⟩,⟨false,3149479503241⟩⟩,
        ⟨⟨true,334040021714⟩,⟨true,333762005597⟩⟩,
        ⟨⟨false,35597775336⟩,⟨false,35645991399⟩⟩, ⟨⟨true,3826325753⟩,⟨true,3819135645⟩⟩,
        ⟨⟨false,412057078⟩,⟨false,413053357⟩⟩, ⟨⟨true,44829910⟩,⟨true,44697547⟩⟩,
        ⟨⟨false,4873261⟩,⟨false,4890428⟩⟩, ⟨⟨true,536090⟩,⟨true,533846⟩⟩,
        ⟨⟨false,58714⟩,⟨false,59064⟩⟩, ⟨⟨true,6574⟩,⟨true,6445⟩⟩,
        ⟨⟨false,672⟩,⟨false,772⟩⟩, ⟨⟨true,131⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3166345863272⟩,⟨false,3167336950043⟩⟩,
        ⟨⟨true,335956953633⟩,⟨true,335679016220⟩⟩,
        ⟨⟨false,35804612362⟩,⟨false,35852932261⟩⟩, ⟨⟨true,3848786404⟩,⟨true,3841572701⟩⟩,
        ⟨⟨false,414503402⟩,⟨false,415503619⟩⟩, ⟨⟨true,45098502⟩,⟨true,44965558⟩⟩,
        ⟨⟨false,4902753⟩,⟨false,4920004⟩⟩, ⟨⟨true,539363⟩,⟨true,537110⟩⟩,
        ⟨⟨false,59075⟩,⟨false,59424⟩⟩, ⟨⟨true,6613⟩,⟨true,6485⟩⟩,
        ⟨⟨false,675⟩,⟨false,778⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4129238203895⟩,⟨false,4130472948922⟩⟩, [
        ⟨⟨false,4108045407284⟩,⟨false,4109293405351⟩⟩,
        ⟨⟨true,413774281239⟩,⟨true,413423601688⟩⟩,
        ⟨⟨false,42228040085⟩,⟨false,42286767173⟩⟩, ⟨⟨true,4380815622⟩,⟨true,4372365987⟩⟩,
        ⟨⟨false,458333117⟩,⟨false,459467623⟩⟩, ⟨⟨true,48724604⟩,⟨true,48577794⟩⟩,
        ⟨⟨false,5199377⟩,⟨false,5218034⟩⟩, ⟨⟨true,563723⟩,⟨true,561306⟩⟩,
        ⟨⟨false,61008⟩,⟨false,61419⟩⟩, ⟨⟨true,6797⟩,⟨true,6617⟩⟩,
        ⟨⟨false,664⟩,⟨false,813⟩⟩, ⟨⟨true,163⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4129238203895⟩,⟨false,4130472948922⟩⟩,
        ⟨⟨true,415968603702⟩,⟨true,415618054598⟩⟩,
        ⟨⟨false,42458084484⟩,⟨false,42516927591⟩⟩, ⟨⟨true,4405224672⟩,⟨true,4396749004⟩⟩,
        ⟨⟨false,460943004⟩,⟨false,462081771⟩⟩, ⟨⟨true,49007011⟩,⟨true,48859583⟩⟩,
        ⟨⟨false,5230035⟩,⟨false,5248779⟩⟩, ⟨⟨true,567093⟩,⟨true,564669⟩⟩,
        ⟨⟨false,61381⟩,⟨false,61787⟩⟩, ⟨⟨true,6837⟩,⟨true,6657⟩⟩,
        ⟨⟨false,667⟩,⟨false,819⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4818564602431⟩,⟨false,4819947644954⟩⟩, [
        ⟨⟨false,4795754602751⟩,⟨false,4797152756794⟩⟩,
        ⟨⟨true,460832212544⟩,⟨true,460433853618⟩⟩,
        ⟨⟨false,45453777993⟩,⟨false,45518426905⟩⟩, ⟨⟨true,4603580767⟩,⟨true,4594534962⟩⟩,
        ⟨⟨false,473690525⟩,⟨false,474879690⟩⟩, ⟨⟨true,49794715⟩,⟨true,49643127⟩⟩,
        ⟨⟨false,5273517⟩,⟨false,5292608⟩⟩, ⟨⟨true,568956⟩,⟨true,566464⟩⟩,
        ⟨⟨false,61347⟩,⟨false,61808⟩⟩, ⟨⟨true,6846⟩,⟨true,6618⟩⟩,
        ⟨⟨false,648⟩,⟨false,845⟩⟩, ⟨⟨true,195⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4818564602431⟩,⟨false,4819947644954⟩⟩,
        ⟨⟨true,463137885498⟩,⟨true,462739690091⟩⟩,
        ⟨⟨false,45691521818⟩,⟨false,45756291218⟩⟩, ⟨⟨true,4628524723⟩,⟨true,4619452094⟩⟩,
        ⟨⟨false,476337592⟩,⟨false,477531107⟩⟩, ⟨⟨true,50079728⟩,⟨true,49927509⟩⟩,
        ⟨⟨false,5304356⟩,⟨false,5323536⟩⟩, ⟨⟨true,572339⟩,⟨true,569837⟩⟩,
        ⟨⟨false,61722⟩,⟨false,62178⟩⟩, ⟨⟨true,6886⟩,⟨true,6658⟩⟩,
        ⟨⟨false,651⟩,⟨false,851⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5307956368507⟩,⟨false,5309426163810⟩⟩, [
        ⟨⟨false,5284437404212⟩,⟨false,5285923403425⟩⟩,
        ⟨⟨true,487070578102⟩,⟨true,486640914835⟩⟩,
        ⟨⟨false,46867974066⟩,⟨false,46935802894⟩⟩, ⟨⟨true,4680613298⟩,⟨true,4671310867⟩⟩,
        ⟨⟨false,477883006⟩,⟨false,479090969⟩⟩, ⟨⟨true,50026257⟩,⟨true,49873334⟩⟩,
        ⟨⟨false,5286209⟩,⟨false,5305422⟩⟩, ⟨⟨true,569689⟩,⟨true,567146⟩⟩,
        ⟨⟨false,61362⟩,⟨false,61871⟩⟩, ⟨⟨true,6878⟩,⟨true,6602⟩⟩,
        ⟨⟨false,632⟩,⟨false,877⟩⟩, ⟨⟨true,227⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5307956368507⟩,⟨false,5309426163810⟩⟩,
        ⟨⟨true,489414723628⟩,⟨true,488985240622⟩⟩,
        ⟨⟨false,47107819677⟩,⟨false,47175770483⟩⟩, ⟨⟨true,4705672889⟩,⟨true,4696343414⟩⟩,
        ⟨⟨false,480536446⟩,⟨false,481748779⟩⟩, ⟨⟨true,50311625⟩,⟨true,50158071⟩⟩,
        ⟨⟨false,5317068⟩,⟨false,5336370⟩⟩, ⟨⟨true,573074⟩,⟨true,570519⟩⟩,
        ⟨⟨false,61737⟩,⟨false,62241⟩⟩, ⟨⟨true,6918⟩,⟨true,6642⟩⟩,
        ⟨⟨false,635⟩,⟨false,883⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5652522807064⟩,⟨false,5654040650847⟩⟩, [
        ⟨⟨false,5628740383840⟩,⟨false,5630275007202⟩⟩,
        ⟨⟨true,500460241790⟩,⟨true,500009951014⟩⟩,
        ⟨⟨false,47393315113⟩,⟨false,47462725638⟩⟩, ⟨⟨true,4701587339⟩,⟨true,4692189984⟩⟩,
        ⟨⟨false,478721708⟩,⟨false,479934853⟩⟩, ⟨⟨true,50060565⟩,⟨true,49907343⟩⟩,
        ⟨⟨false,5287579⟩,⟨false,5306851⟩⟩, ⟨⟨true,569772⟩,⟨true,567179⟩⟩,
        ⟨⟨false,61346⟩,⟨false,61903⟩⟩, ⟨⟨true,6910⟩,⟨true,6586⟩⟩,
        ⟨⟨false,616⟩,⟨false,909⟩⟩, ⟨⟨true,259⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5652522807064⟩,⟨false,5654040650847⟩⟩,
        ⟨⟨true,502814851643⟩,⟨true,502364747552⟩⟩,
        ⟨⟨false,47633581331⟩,⟨false,47703114260⟩⟩, ⟨⟨true,4726664037⟩,⟨true,4717239596⟩⟩,
        ⟨⟨false,481375844⟩,⟨false,482593367⟩⟩, ⟨⟨true,50345963⟩,⟨true,50192111⟩⟩,
        ⟨⟨false,5318439⟩,⟨false,5337801⟩⟩, ⟨⟨true,573157⟩,⟨true,570552⟩⟩,
        ⟨⟨false,61721⟩,⟨false,62273⟩⟩, ⟨⟨true,6950⟩,⟨true,6626⟩⟩,
        ⟨⟨false,619⟩,⟨false,915⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5893110749237⟩,⟨false,5894653054304⟩⟩, [
        ⟨⟨false,5869256773620⟩,⟨false,5870816107607⟩⟩,
        ⟨⟨true,506237215213⟩,⟨true,505773240617⟩⟩,
        ⟨⟨false,47535807431⟩,⟨false,47605896846⟩⟩, ⟨⟨true,4705236140⟩,⟨true,4695812406⟩⟩,
        ⟨⟨false,478816026⟩,⟨false,480030142⟩⟩, ⟨⟨true,50063127⟩,⟨true,49909830⟩⟩,
        ⟨⟨false,5287622⟩,⟨false,5306943⟩⟩, ⟨⟨true,569804⟩,⟨true,567163⟩⟩,
        ⟨⟨false,61330⟩,⟨false,61935⟩⟩, ⟨⟨true,6942⟩,⟨true,6570⟩⟩,
        ⟨⟨false,600⟩,⟨false,941⟩⟩, ⟨⟨true,291⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5893110749237⟩,⟨false,5894653054304⟩⟩,
        ⟨⟨true,508593642439⟩,⟨true,508129856009⟩⟩,
        ⟨⟨false,47776121014⟩,⟨false,47846332920⟩⟩, ⟨⟨true,4730314101⟩,⟨true,4720863277⟩⟩,
        ⟨⟨false,481470194⟩,⟨false,482688688⟩⟩, ⟨⟨true,50348525⟩,⟨true,50194599⟩⟩,
        ⟨⟨false,5318482⟩,⟨false,5337893⟩⟩, ⟨⟨true,573189⟩,⟨true,570536⟩⟩,
        ⟨⟨false,61705⟩,⟨false,62305⟩⟩, ⟨⟨true,6982⟩,⟨true,6610⟩⟩,
        ⟨⟨false,603⟩,⟨false,947⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6059704730787⟩,⟨false,6061257688964⟩⟩, [
        ⟨⟨false,6035842356158⟩,⟨false,6037412402302⟩⟩,
        ⟨⟨true,507750157656⟩,⟨true,507277018852⟩⟩,
        ⟨⟨false,47552450491⟩,⟨false,47622730446⟩⟩, ⟨⟨true,4705443504⟩,⟨true,4696016270⟩⟩,
        ⟨⟨false,478818654⟩,⟨false,480032868⟩⟩, ⟨⟨true,50063191⟩,⟨true,49909845⟩⟩,
        ⟨⟨false,5287606⟩,⟨false,5306975⟩⟩, ⟨⟨true,569836⟩,⟨true,567147⟩⟩,
        ⟨⟨false,61314⟩,⟨false,61967⟩⟩, ⟨⟨true,6974⟩,⟨true,6554⟩⟩,
        ⟨⟨false,584⟩,⟨false,973⟩⟩, ⟨⟨true,323⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6059704730787⟩,⟨false,6061257688964⟩⟩,
        ⟨⟨true,510106687684⟩,⟨true,509633737062⟩⟩,
        ⟨⟨false,47792765406⟩,⟨false,47863167861⟩⟩, ⟨⟨true,4730521484⟩,⟨true,4721067158⟩⟩,
        ⟨⟨false,481472822⟩,⟨false,482691415⟩⟩, ⟨⟨true,50348589⟩,⟨true,50194614⟩⟩,
        ⟨⟨false,5318466⟩,⟨false,5337925⟩⟩, ⟨⟨true,573221⟩,⟨true,570520⟩⟩,
        ⟨⟨false,61689⟩,⟨false,62337⟩⟩, ⟨⟨true,7014⟩,⟨true,6594⟩⟩,
        ⟨⟨false,587⟩,⟨false,979⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6174103465921⟩,⟨false,6175663697284⟩⟩, [
        ⟨⟨false,6150237985584⟩,⟨false,6151815334318⟩⟩,
        ⟨⟨true,507072793904⟩,⟨true,506593434325⟩⟩,
        ⟨⟨false,47558590783⟩,⟨false,47628953873⟩⟩, ⟨⟨true,4705380737⟩,⟨true,4695952246⟩⟩,
        ⟨⟨false,478819323⟩,⟨false,480033599⟩⟩, ⟨⟨true,50063204⟩,⟨true,49909810⟩⟩,
        ⟨⟨false,5287590⟩,⟨false,5307007⟩⟩, ⟨⟨true,569853⟩,⟨true,567116⟩⟩,
        ⟨⟨false,61298⟩,⟨false,61999⟩⟩, ⟨⟨true,6991⟩,⟨true,6523⟩⟩,
        ⟨⟨false,568⟩,⟨false,1005⟩⟩, ⟨⟨true,340⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6174103465921⟩,⟨false,6175663697284⟩⟩,
        ⟨⟨true,509429292095⟩,⟨true,508950120977⟩⟩,
        ⟨⟨false,47798906046⟩,⟨false,47869391639⟩⟩, ⟨⟨true,4730458713⟩,⟨true,4721003132⟩⟩,
        ⟨⟨false,481473491⟩,⟨false,482692146⟩⟩, ⟨⟨true,50348602⟩,⟨true,50194579⟩⟩,
        ⟨⟨false,5318450⟩,⟨false,5337957⟩⟩, ⟨⟨true,573238⟩,⟨true,570489⟩⟩,
        ⟨⟨false,61673⟩,⟨false,62369⟩⟩, ⟨⟨true,7031⟩,⟨true,6563⟩⟩,
        ⟨⟨false,571⟩,⟨false,1011⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6252007238067⟩,⟨false,6253575703595⟩⟩, [
        ⟨⟨false,6228123778001⟩,⟨false,6229709442968⟩⟩,
        ⟨⟨true,505437877087⟩,⟨true,504954231757⟩⟩,
        ⟨⟨false,47594377774⟩,⟨false,47664912062⟩⟩, ⟨⟨true,4704567291⟩,⟨true,4695132836⟩⟩,
        ⟨⟨false,478838421⟩,⟨false,480052912⟩⟩, ⟨⟨true,50062764⟩,⟨true,49909319⟩⟩,
        ⟨⟨false,5287580⟩,⟨false,5307045⟩⟩, ⟨⟨true,569869⟩,⟨true,567084⟩⟩,
        ⟨⟨false,61282⟩,⟨false,62031⟩⟩, ⟨⟨true,7007⟩,⟨true,6491⟩⟩,
        ⟨⟨false,552⟩,⟨false,1037⟩⟩, ⟨⟨true,356⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6252007238067⟩,⟨false,6253575703595⟩⟩,
        ⟨⟨true,507793966463⟩,⟨true,507310510682⟩⟩,
        ⟨⟨false,47834702640⟩,⟨false,47905359438⟩⟩, ⟨⟨true,4729645033⟩,⟨true,4720183487⟩⟩,
        ⟨⟨false,481492594⟩,⟨false,482711466⟩⟩, ⟨⟨true,50348162⟩,⟨true,50194088⟩⟩,
        ⟨⟨false,5318440⟩,⟨false,5337995⟩⟩, ⟨⟨true,573254⟩,⟨true,570457⟩⟩,
        ⟨⟨false,61657⟩,⟨false,62401⟩⟩, ⟨⟨true,7047⟩,⟨true,6531⟩⟩,
        ⟨⟨false,555⟩,⟨false,1043⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6304618686523⟩,⟨false,6306194945208⟩⟩, [
        ⟨⟨false,6280700305034⟩,⟨false,6282293858492⟩⟩,
        ⟨⟨true,503538420173⟩,⟨true,503051786116⟩⟩,
        ⟨⟨false,47663998344⟩,⟨false,47734737639⟩⟩, ⟨⟨true,4701979426⟩,⟨true,4692533791⟩⟩,
        ⟨⟨false,478935892⟩,⟨false,480150989⟩⟩, ⟨⟨true,50059069⟩,⟨true,49905548⟩⟩,
        ⟨⟨false,5287700⟩,⟨false,5307214⟩⟩, ⟨⟨true,569885⟩,⟨true,567052⟩⟩,
        ⟨⟨false,61266⟩,⟨false,62063⟩⟩, ⟨⟨true,7023⟩,⟨true,6459⟩⟩,
        ⟨⟨false,536⟩,⟨false,1069⟩⟩, ⟨⟨true,372⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6304618686523⟩,⟨false,6306194945208⟩⟩,
        ⟨⟨true,505893211485⟩,⟨true,505406768722⟩⟩,
        ⟨⟨false,47904372120⟩,⟨false,47975233911⟩⟩, ⟨⟨true,4727055301⟩,⟨true,4717582575⟩⟩,
        ⟨⟨false,481590138⟩,⟨false,482809615⟩⟩, ⟨⟨true,50344462⟩,⟨true,50190317⟩⟩,
        ⟨⟨false,5318561⟩,⟨false,5338164⟩⟩, ⟨⟨true,573270⟩,⟨true,570425⟩⟩,
        ⟨⟨false,61641⟩,⟨false,62433⟩⟩, ⟨⟨true,7063⟩,⟨true,6499⟩⟩,
        ⟨⟨false,539⟩,⟨false,1075⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6339854681277⟩,⟨false,6341437665375⟩⟩, [
        ⟨⟨false,6315889481118⟩,⟨false,6317489847984⟩⟩,
        ⟨⟨true,501732182246⟩,⟨true,501243441957⟩⟩,
        ⟨⟨false,47757382395⟩,⟨false,47828324483⟩⟩, ⟨⟨true,4697116562⟩,⟨true,4687655753⟩⟩,
        ⟨⟨false,479190886⟩,⟨false,480407061⟩⟩, ⟨⟨true,50045626⟩,⟨true,49891992⟩⟩,
        ⟨⟨false,5288394⟩,⟨false,5307959⟩⟩, ⟨⟨true,569870⟩,⟨true,566989⟩⟩,
        ⟨⟨false,61250⟩,⟨false,62095⟩⟩, ⟨⟨true,7039⟩,⟨true,6427⟩⟩,
        ⟨⟨false,520⟩,⟨false,1101⟩⟩, ⟨⟨true,388⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6339854681277⟩,⟨false,6341437665375⟩⟩,
        ⟨⟨true,504084535633⟩,⟨true,503595988666⟩⟩,
        ⟨⟨false,47997884025⟩,⟨false,48068948613⟩⟩, ⟨⟨true,4722185686⟩,⟨true,4712697782⟩⟩,
        ⟨⟨false,481845489⟩,⟨false,483066049⟩⟩, ⟨⟨true,50331001⟩,⟨true,50176742⟩⟩,
        ⟨⟨false,5319256⟩,⟨false,5338909⟩⟩, ⟨⟨true,573255⟩,⟨true,570362⟩⟩,
        ⟨⟨false,61625⟩,⟨false,62465⟩⟩, ⟨⟨true,7079⟩,⟨true,6467⟩⟩,
        ⟨⟨false,523⟩,⟨false,1107⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6363257993162⟩,⟨false,6364846451760⟩⟩, [
        ⟨⟨false,6339240647264⟩,⟨false,6340846560656⟩⟩,
        ⟨⟨true,500177083992⟩,⟨true,499686847540⟩⟩,
        ⟨⟨false,47861392531⟩,⟨false,47932517040⟩⟩, ⟨⟨true,4690129777⟩,⟨true,4680651416⟩⟩,
        ⟨⟨false,479662223⟩,⟨false,480879964⟩⟩, ⟨⟨true,50013716⟩,⟨true,49859908⟩⟩,
        ⟨⟨false,5290543⟩,⟨false,5310167⟩⟩, ⟨⟨true,569747⟩,⟨true,566817⟩⟩,
        ⟨⟨false,61236⟩,⟨false,62129⟩⟩, ⟨⟨true,7055⟩,⟨true,6395⟩⟩,
        ⟨⟨false,504⟩,⟨false,1133⟩⟩, ⟨⟨true,404⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6363257993162⟩,⟨false,6364846451760⟩⟩,
        ⟨⟨true,502525934626⟩,⟨true,502035893437⟩⟩,
        ⟨⟨false,48102130473⟩,⟨false,48173377520⟩⟩, ⟨⟨true,4715182888⟩,⟨true,4705677421⟩⟩,
        ⟨⟨false,482317911⟩,⟨false,483540039⟩⟩, ⟨⟨true,50299016⟩,⟨true,50144584⟩⟩,
        ⟨⟨false,5321409⟩,⟨false,5341121⟩⟩, ⟨⟨true,573131⟩,⟨true,570188⟩⟩,
        ⟨⟨false,61611⟩,⟨false,62499⟩⟩, ⟨⟨true,7095⟩,⟨true,6435⟩⟩,
        ⟨⟨false,507⟩,⟨false,1139⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6378673315440⟩,⟨false,6380266048450⟩⟩, [
        ⟨⟨false,6354604108109⟩,⟨false,6356214350183⟩⟩,
        ⟨⟨true,498918404694⟩,⟨true,498427089733⟩⟩,
        ⟨⟨false,47964807035⟩,⟨false,48036086783⟩⟩, ⟨⟨true,4681608485⟩,⟨true,4672111965⟩⟩,
        ⟨⟨false,480366389⟩,⟨false,481586086⟩⟩, ⟨⟨true,49955382⟩,⟨true,49801332⟩⟩,
        ⟨⟨false,5295371⟩,⟨false,5315058⟩⟩, ⟨⟨true,569367⟩,⟨true,566388⟩⟩,
        ⟨⟨false,61246⟩,⟨false,62187⟩⟩, ⟨⟨true,7071⟩,⟨true,6363⟩⟩,
        ⟨⟨false,488⟩,⟨false,1165⟩⟩, ⟨⟨true,420⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6378673315440⟩,⟨false,6380266048450⟩⟩,
        ⟨⟨true,501262981927⟩,⟨true,500771864035⟩⟩,
        ⟨⟨false,48205898111⟩,⟨false,48277300491⟩⟩, ⟨⟨true,4706632329⟩,⟨true,4697108678⟩⟩,
        ⟨⟨false,483024507⟩,⟨false,484248599⟩⟩, ⟨⟨true,50240476⟩,⟨true,50085803⟩⟩,
        ⟨⟨false,5326251⟩,⟨false,5346032⟩⟩, ⟨⟨true,572750⟩,⟨true,569755⟩⟩,
        ⟨⟨false,61621⟩,⟨false,62557⟩⟩, ⟨⟨true,7111⟩,⟨true,6403⟩⟩,
        ⟨⟨false,491⟩,⟨false,1171⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6388742919652⟩,⟨false,6390338884586⟩⟩, [
        ⟨⟨false,6364625990503⟩,⟨false,6366239502736⟩⟩,
        ⟨⟨true,497943073467⟩,⟨true,497450967926⟩⟩,
        ⟨⟨false,48059920590⟩,⟨false,48131327703⟩⟩, ⟨⟨true,4672313951⟩,⟨true,4662799955⟩⟩,
        ⟨⟨false,481276530⟩,⟨false,482498430⟩⟩, ⟨⟨true,49866095⟩,⟨true,49711741⟩⟩,
        ⟨⟨false,5304129⟩,⟨false,5323895⟩⟩, ⟨⟨true,568526⟩,⟨true,565494⟩⟩,
        ⟨⟨false,61307⟩,⟨false,62296⟩⟩, ⟨⟨true,7087⟩,⟨true,6331⟩⟩,
        ⟨⟨false,472⟩,⟨false,1197⟩⟩, ⟨⟨true,436⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6388742919652⟩,⟨false,6390338884586⟩⟩,
        ⟨⟨true,500282987204⟩,⟨true,499791080064⟩⟩,
        ⟨⟨false,48301468321⟩,⟨false,48372998195⟩⟩, ⟨⟨true,4697292982⟩,⟨true,4687751823⟩⟩,
        ⟨⟨false,483939057⟩,⟨false,485165355⟩⟩, ⟨⟨true,50150756⟩,⟨true,49995777⟩⟩,
        ⟨⟨false,5335050⟩,⟨false,5354909⟩⟩, ⟨⟨true,571903⟩,⟨true,568858⟩⟩,
        ⟨⟨false,61682⟩,⟨false,62666⟩⟩, ⟨⟨true,7127⟩,⟨true,6371⟩⟩,
        ⟨⟨false,475⟩,⟨false,1203⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6395266059599⟩,⟨false,6396864405122⟩⟩, [
        ⟨⟨false,6371107677826⟩,⟨false,6372723595914⟩⟩,
        ⟨⟨true,497212094947⟩,⟨true,496719412308⟩⟩,
        ⟨⟨false,48142484345⟩,⟨false,48213993114⟩⟩, ⟨⟨true,4662974063⟩,⟨true,4653444143⟩⟩,
        ⟨⟨false,482334719⟩,⟨false,483558948⟩⟩, ⟨⟨true,49746035⟩,⟨true,49591325⟩⟩,
        ⟨⟨false,5317751⟩,⟨false,5337609⟩⟩, ⟨⟨true,566996⟩,⟨true,563911⟩⟩,
        ⟨⟨false,61461⟩,⟨false,62498⟩⟩, ⟨⟨true,7091⟩,⟨true,6287⟩⟩,
        ⟨⟨false,456⟩,⟨false,1229⟩⟩, ⟨⟨true,452⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6395266059599⟩,⟨false,6396864405122⟩⟩,
        ⟨⟨true,499547319303⟩,⟨true,499054835854⟩⟩,
        ⟨⟨false,48384563378⟩,⟨false,48456195081⟩⟩, ⟨⟨true,4687892807⟩,⟨true,4678335673⟩⟩,
        ⟨⟨false,485004096⟩,⟨false,486232730⟩⟩, ⟨⟨true,50029918⟩,⟨true,49874578⟩⟩,
        ⟨⟨false,5348761⟩,⟨false,5368710⟩⟩, ⟨⟨true,570364⟩,⟨true,567266⟩⟩,
        ⟨⟨false,61836⟩,⟨false,62868⟩⟩, ⟨⟨true,7131⟩,⟨true,6327⟩⟩,
        ⟨⟨false,459⟩,⟨false,1235⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5180294320756⟩,⟨false,5186532994212⟩⟩, [
        ⟨⟨false,5149433015397⟩,⟨false,5155676530298⟩⟩,
        ⟨⟨true,563248245018⟩,⟨true,562135609560⟩⟩,
        ⟨⟨false,61448055091⟩,⟨false,61617451738⟩⟩, ⟨⟨true,6749809983⟩,⟨true,6725966913⟩⟩,
        ⟨⟨false,737181077⟩,⟨false,740383386⟩⟩, ⟨⟨true,81318940⟩,⟨true,80901948⟩⟩,
        ⟨⟨false,8889969⟩,⟨false,8943123⟩⟩, ⟨⟨true,984797⟩,⟨true,978100⟩⟩,
        ⟨⟨false,107733⟩,⟨false,108596⟩⟩, ⟨⟨true,12006⟩,⟨true,11863⟩⟩,
        ⟨⟨false,1288⟩,⟨false,1351⟩⟩, ⟨⟨true,173⟩,⟨true,118⟩⟩], [
        ⟨⟨false,5180294320756⟩,⟨false,5186532994212⟩⟩,
        ⟨⟨true,566628407323⟩,⟨true,565513645039⟩⟩,
        ⟨⟨false,61818298225⟩,⟨false,61988223084⟩⟩, ⟨⟨true,6790533435⟩,⟨true,6766599569⟩⟩,
        ⟨⟨false,741646072⟩,⟨false,744862012⟩⟩, ⟨⟨true,81812113⟩,⟨true,81393209⟩⟩,
        ⟨⟨false,8944090⟩,⟨false,8997494⟩⟩, ⟨⟨true,990796⟩,⟨true,984069⟩⟩,
        ⟨⟨false,108391⟩,⟨false,109257⟩⟩, ⟨⟨true,12079⟩,⟨true,11937⟩⟩,
        ⟨⟨false,1295⟩,⟨false,1359⟩⟩, ⟨⟨true,174⟩,⟨true,121⟩⟩, ⟨⟨true,11⟩,⟨false,43⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8467061397409⟩,⟨false,8476769841700⟩⟩, [
        ⟨⟨false,8421314869182⟩,⟨false,8431034279139⟩⟩,
        ⟨⟨true,875055588903⟩,⟨true,873352414311⟩⟩,
        ⟨⟨false,91103743662⟩,⟨false,91354588551⟩⟩, ⟨⟨true,9590917342⟩,⟨true,9556856567⟩⟩,
        ⟨⟨false,1007886369⟩,⟨false,1012303186⟩⟩, ⟨⟨true,107389271⟩,⟨true,106832799⟩⟩,
        ⟨⟨false,11378064⟩,⟨false,11446890⟩⟩, ⟨⟨true,1225672⟩,⟨true,1217214⟩⟩,
        ⟨⟨false,130738⟩,⟨false,131819⟩⟩, ⟨⟨true,14271⟩,⟨true,14059⟩⟩,
        ⟨⟨false,1477⟩,⟨false,1592⟩⟩, ⟨⟨true,219⟩,⟨true,113⟩⟩], [
        ⟨⟨false,8467061397409⟩,⟨false,8476769841700⟩⟩,
        ⟨⟨true,879857323218⟩,⟨true,878151382444⟩⟩,
        ⟨⟨false,91609865246⟩,⟨false,91861418391⟩⟩, ⟨⟨true,9644685512⟩,⟨true,9610505121⟩⟩,
        ⟨⟨false,1013600273⟩,⟨false,1018034612⟩⟩, ⟨⟨true,108002962⟩,⟨true,107444096⟩⟩,
        ⟨⟨false,11443739⟩,⟨false,11512873⟩⟩, ⟨⟨true,1232792⟩,⟨true,1224299⟩⟩,
        ⟨⟨false,131502⟩,⟨false,132592⟩⟩, ⟨⟨true,14353⟩,⟨true,14144⟩⟩,
        ⟨⟨false,1485⟩,⟨false,1602⟩⟩, ⟨⟨true,220⟩,⟨true,116⟩⟩, ⟨⟨true,27⟩,⟨false,75⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10534824981326⟩,⟨false,10546409132047⟩⟩, [
        ⟨⟨false,10482278896150⟩,⟨false,10493878811788⟩⟩,
        ⟨⟨true,1042282485315⟩,⟨true,1040271827483⟩⟩,
        ⟨⟨false,104656580308⟩,⟨false,104945241503⟩⟩,
        ⟨⟨true,10698183404⟩,⟨true,10659977946⟩⟩, ⟨⟨false,1097891266⟩,⟨false,1102735019⟩⟩,
        ⟨⟨true,114792595⟩,⟨true,114193777⟩⟩, ⟨⟨false,11981450⟩,⟨false,12054402⟩⟩,
        ⟨⟨true,1275652⟩,⟨true,1266769⟩⟩, ⟨⟨false,134798⟩,⟨false,135958⟩⟩,
        ⟨⟨true,14639⟩,⟨true,14369⟩⟩, ⟨⟨false,1478⟩,⟨false,1645⟩⟩, ⟨⟨true,251⟩,⟨true,97⟩⟩], [
        ⟨⟨false,10534824981326⟩,⟨false,10546409132047⟩⟩,
        ⟨⟨true,1047637811524⟩,⟨true,1045624243398⟩⟩,
        ⟨⟨false,105207858631⟩,⟨false,105497284297⟩⟩,
        ⟨⟨true,10755653015⟩,⟨true,10717319641⟩⟩, ⟨⟨false,1103907913⟩,⟨false,1108770175⟩⟩,
        ⟨⟨true,115431267⟩,⟨true,114829947⟩⟩, ⟨⟨false,12049177⟩,⟨false,12122442⟩⟩,
        ⟨⟨true,1282942⟩,⟨true,1274026⟩⟩, ⟨⟨false,135576⟩,⟨false,136746⟩⟩,
        ⟨⟨true,14721⟩,⟨true,14455⟩⟩, ⟨⟨false,1488⟩,⟨false,1655⟩⟩, ⟨⟨true,252⟩,⟨true,100⟩⟩,
        ⟨⟨true,43⟩,⟨false,107⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11824707917901⟩,⟨false,11837270608863⟩⟩, [
        ⟨⟨false,11769272230468⟩,⟨false,11781853780292⟩⟩,
        ⟨⟨true,1128387587154⟩,⟨true,1126219403416⟩⟩,
        ⟨⟨false,110417693370⟩,⟨false,110723229843⟩⟩,
        ⟨⟨true,11087332763⟩,⟨true,11047556767⟩⟩, ⟨⟨false,1124058270⟩,⟨false,1129038175⟩⟩,
        ⟨⟨true,116576655⟩,⟨true,115966494⟩⟩, ⟨⟨false,12101930⟩,⟨false,12175832⟩⟩,
        ⟨⟨true,1283960⟩,⟨true,1274965⟩⟩, ⟨⟨false,135336⟩,⟨false,136549⟩⟩,
        ⟨⟨true,14702⟩,⟨true,14383⟩⟩, ⟨⟨false,1462⟩,⟨false,1677⟩⟩, ⟨⟨true,283⟩,⟨true,81⟩⟩], [
        ⟨⟨false,11824707917901⟩,⟨false,11837270608863⟩⟩,
        ⟨⟨true,1133937322744⟩,⟨true,1131766218332⟩⟩,
        ⟨⟨false,110982096434⟩,⟨false,111288413170⟩⟩,
        ⟨⟨true,11145693656⟩,⟨true,11105787631⟩⟩, ⟨⟨false,1130135355⟩,⟨false,1135133989⟩⟩,
        ⟨⟨true,117219470⟩,⟨true,116606782⟩⟩, ⟨⟨false,12169941⟩,⟨false,12244154⟩⟩,
        ⟨⟨true,1291270⟩,⟨true,1282243⟩⟩, ⟨⟨false,136116⟩,⟨false,137338⟩⟩,
        ⟨⟨true,14784⟩,⟨true,14469⟩⟩, ⟨⟨false,1472⟩,⟨false,1687⟩⟩, ⟨⟨true,284⟩,⟨true,84⟩⟩,
        ⟨⟨true,59⟩,⟨false,139⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12622550427881⟩,⟨false,12635599966402⟩⟩, [
        ⟨⟨false,12566006987699⟩,⟨false,12579077101751⟩⟩,
        ⟨⟨true,1170288669939⟩,⟨true,1168040965151⟩⟩,
        ⟨⟨false,112626344389⟩,⟨false,112939014249⟩⟩,
        ⟨⟨true,11205202981⟩,⟨true,11164887408⟩⟩, ⟨⟨false,1130326651⟩,⟨false,1135344254⟩⟩,
        ⟨⟨true,116915890⟩,⟨true,116303188⟩⟩, ⟨⟨false,12120094⟩,⟨false,12194194⟩⟩,
        ⟨⟨true,1284980⟩,⟨true,1275928⟩⟩, ⟨⟨false,135365⟩,⟨false,136628⟩⟩,
        ⟨⟨true,14734⟩,⟨true,14367⟩⟩, ⟨⟨false,1446⟩,⟨false,1709⟩⟩, ⟨⟨true,315⟩,⟨true,65⟩⟩], [
        ⟨⟨false,12622550427881⟩,⟨false,12635599966402⟩⟩,
        ⟨⟨true,1175897242771⟩,⟨true,1173646627546⟩⟩,
        ⟨⟨false,113193891395⟩,⟨false,113507345412⟩⟩,
        ⟨⟨true,11263733204⟩,⟨true,11223287149⟩⟩, ⟨⟨false,1136412856⟩,⟨false,1141449221⟩⟩,
        ⟨⟨true,117559207⟩,⟨true,116943969⟩⟩, ⟨⟨false,12188131⟩,⟨false,12262539⟩⟩,
        ⟨⟨true,1292293⟩,⟨true,1283207⟩⟩, ⟨⟨false,136145⟩,⟨false,137417⟩⟩,
        ⟨⟨true,14816⟩,⟨true,14453⟩⟩, ⟨⟨false,1456⟩,⟨false,1719⟩⟩, ⟨⟨true,316⟩,⟨true,68⟩⟩,
        ⟨⟨true,75⟩,⟨false,171⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13111880048184⟩,⟨false,13125155584682⟩⟩, [
        ⟨⟨false,13054975947937⟩,⟨false,13068272875583⟩⟩,
        ⟨⟨true,1188967875871⟩,⟨true,1186680357009⟩⟩,
        ⟨⟨false,113345179279⟩,⟨false,113660634922⟩⟩,
        ⟨⟨true,11233391264⟩,⟨true,11192916387⟩⟩, ⟨⟨false,1131430867⟩,⟨false,1136456847⟩⟩,
        ⟨⟨true,116960243⟩,⟨true,116347091⟩⟩, ⟨⟨false,12121832⟩,⟨false,12195998⟩⟩,
        ⟨⟨true,1285076⟩,⟨true,1275974⟩⟩, ⟨⟨false,135349⟩,⟨false,136660⟩⟩,
        ⟨⟨true,14766⟩,⟨true,14351⟩⟩, ⟨⟨false,1430⟩,⟨false,1741⟩⟩, ⟨⟨true,347⟩,⟨true,49⟩⟩], [
        ⟨⟨false,13111880048184⟩,⟨false,13125155584682⟩⟩,
        ⟨⟨true,1194590505494⟩,⟨true,1192300082198⟩⟩,
        ⟨⟨false,113913280297⟩,⟨false,114229520914⟩⟩,
        ⟨⟨true,11291943600⟩,⟨true,11251338164⟩⟩, ⟨⟨false,1137517959⟩,⟨false,1142562703⟩⟩,
        ⟨⟨true,117603597⟩,⟨true,116987909⟩⟩, ⟨⟨false,12189872⟩,⟨false,12264346⟩⟩,
        ⟨⟨true,1292389⟩,⟨true,1283253⟩⟩, ⟨⟨false,136129⟩,⟨false,137449⟩⟩,
        ⟨⟨true,14848⟩,⟨true,14437⟩⟩, ⟨⟨false,1440⟩,⟨false,1751⟩⟩, ⟨⟨true,348⟩,⟨true,52⟩⟩,
        ⟨⟨true,91⟩,⟨false,203⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13409459744391⟩,⟨false,13422828592491⟩⟩, [
        ⟨⟨false,13352469364286⟩,⟨false,13365859911755⟩⟩,
        ⟨⟨true,1196028895070⟩,⟨true,1193721362302⟩⟩,
        ⟨⟨false,113516931516⟩,⟨false,113833330385⟩⟩,
        ⟨⟨true,11237729799⟩,⟨true,11197219335⟩⟩, ⟨⟨false,1131541167⟩,⟨false,1136568410⟩⟩,
        ⟨⟨true,116963186⟩,⟨true,116349954⟩⟩, ⟨⟨false,12121886⟩,⟨false,12196100⟩⟩,
        ⟨⟨true,1285108⟩,⟨true,1275958⟩⟩, ⟨⟨false,135333⟩,⟨false,136692⟩⟩,
        ⟨⟨true,14798⟩,⟨true,14335⟩⟩, ⟨⟨false,1414⟩,⟨false,1773⟩⟩, ⟨⟨true,379⟩,⟨true,33⟩⟩], [
        ⟨⟨false,13409459744391⟩,⟨false,13422828592491⟩⟩,
        ⟨⟨true,1201653684701⟩,⟨true,1199343248931⟩⟩,
        ⟨⟨false,114085087943⟩,⟨false,114402271917⟩⟩,
        ⟨⟨true,11296283594⟩,⟨true,11255642558⟩⟩, ⟨⟨false,1137628298⟩,⟨false,1142674305⟩⟩,
        ⟨⟨true,117606542⟩,⟨true,116990773⟩⟩, ⟨⟨false,12189926⟩,⟨false,12264448⟩⟩,
        ⟨⟨true,1292421⟩,⟨true,1283237⟩⟩, ⟨⟨false,136113⟩,⟨false,137481⟩⟩,
        ⟨⟨true,14880⟩,⟨true,14421⟩⟩, ⟨⟨false,1424⟩,⟨false,1783⟩⟩, ⟨⟨true,380⟩,⟨true,36⟩⟩,
        ⟨⟨true,107⟩,⟨false,235⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13588901100634⟩,⟨false,13602299620043⟩⟩, [
        ⟨⟨false,13531901590805⟩,⟨false,13545321872803⟩⟩,
        ⟨⟨true,1197678399991⟩,⟨true,1195360569871⟩⟩,
        ⟨⟨false,113535019762⟩,⟨false,113851633214⟩⟩,
        ⟨⟨true,11237953467⟩,⟨true,11197439086⟩⟩, ⟨⟨false,1131543969⟩,⟨false,1136571317⟩⟩,
        ⟨⟨true,116963252⟩,⟨true,116349971⟩⟩, ⟨⟨false,12121870⟩,⟨false,12196132⟩⟩,
        ⟨⟨true,1285140⟩,⟨true,1275942⟩⟩, ⟨⟨false,135317⟩,⟨false,136724⟩⟩,
        ⟨⟨true,14830⟩,⟨true,14319⟩⟩, ⟨⟨false,1398⟩,⟨false,1805⟩⟩, ⟨⟨true,411⟩,⟨true,17⟩⟩], [
        ⟨⟨false,13588901100634⟩,⟨false,13602299620043⟩⟩,
        ⟨⟨true,1203303300485⟩,⟨true,1200982567353⟩⟩,
        ⟨⟨false,114103177615⟩,⟨false,114420576177⟩⟩,
        ⟨⟨true,11296507281⟩,⟨true,11255862328⟩⟩, ⟨⟨false,1137631100⟩,⟨false,1142677212⟩⟩,
        ⟨⟨true,117606608⟩,⟨true,116990791⟩⟩, ⟨⟨false,12189910⟩,⟨false,12264480⟩⟩,
        ⟨⟨true,1292453⟩,⟨true,1283221⟩⟩, ⟨⟨false,136097⟩,⟨false,137513⟩⟩,
        ⟨⟨true,14912⟩,⟨true,14405⟩⟩, ⟨⟨false,1408⟩,⟨false,1815⟩⟩, ⟨⟨true,412⟩,⟨true,20⟩⟩,
        ⟨⟨true,123⟩,⟨false,267⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13696183653813⟩,⟨false,13709598913141⟩⟩, [
        ⟨⟨false,13639181592413⟩,⟨false,13652618640419⟩⟩,
        ⟨⟨true,1197096597383⟩,⟨true,1194772806041⟩⟩,
        ⟨⟨false,113540060453⟩,⟨false,113856746415⟩⟩,
        ⟨⟨true,11237904269⟩,⟨true,11197388845⟩⟩, ⟨⟨false,1131544466⟩,⟨false,1136571871⟩⟩,
        ⟨⟨true,116963267⟩,⟨true,116349938⟩⟩, ⟨⟨false,12121854⟩,⟨false,12196164⟩⟩,
        ⟨⟨true,1285157⟩,⟨true,1275911⟩⟩, ⟨⟨false,135301⟩,⟨false,136756⟩⟩,
        ⟨⟨true,14847⟩,⟨true,14288⟩⟩, ⟨⟨false,1382⟩,⟨false,1837⟩⟩, ⟨⟨true,428⟩,⟨false,14⟩⟩], [
        ⟨⟨false,13696183653813⟩,⟨false,13709598913141⟩⟩,
        ⟨⟨true,1202721472905⟩,⟨true,1200394778778⟩⟩,
        ⟨⟨false,114108218566⟩,⟨false,114425689643⟩⟩,
        ⟨⟨true,11296458080⟩,⟨true,11255812085⟩⟩, ⟨⟨false,1137631597⟩,⟨false,1142677766⟩⟩,
        ⟨⟨true,117606623⟩,⟨true,116990758⟩⟩, ⟨⟨false,12189894⟩,⟨false,12264512⟩⟩,
        ⟨⟨true,1292470⟩,⟨true,1283190⟩⟩, ⟨⟨false,136081⟩,⟨false,137545⟩⟩,
        ⟨⟨true,14929⟩,⟨true,14374⟩⟩, ⟨⟨false,1392⟩,⟨false,1847⟩⟩, ⟨⟨true,429⟩,⟨false,11⟩⟩,
        ⟨⟨true,139⟩,⟨false,299⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13759777742388⟩,⟨false,13773212986896⟩⟩, [
        ⟨⟨false,13702762177690⟩,⟨false,13716219278895⟩⟩,
        ⟨⟨true,1195817623185⟩,⟨true,1193489849011⟩⟩,
        ⟨⟨false,113566920950⟩,⟨false,113883756433⟩⟩,
        ⟨⟨true,11237317646⟩,⟨true,11196797358⟩⟩, ⟨⟨false,1131557710⟩,⟨false,1136585296⟩⟩,
        ⟨⟨true,116962983⟩,⟨true,116349602⟩⟩, ⟨⟨false,12121840⟩,⟨false,12196198⟩⟩,
        ⟨⟨true,1285173⟩,⟨true,1275879⟩⟩, ⟨⟨false,135285⟩,⟨false,136788⟩⟩,
        ⟨⟨true,14863⟩,⟨true,14256⟩⟩, ⟨⟨false,1366⟩,⟨false,1869⟩⟩, ⟨⟨true,444⟩,⟨false,46⟩⟩], [
        ⟨⟨false,13759777742388⟩,⟨false,13773212986896⟩⟩,
        ⟨⟨true,1201442203752⟩,⟨true,1199111527574⟩⟩,
        ⟨⟨false,114135085735⟩,⟨false,114452706326⟩⟩,
        ⟨⟨true,11295871300⟩,⟨true,11255220444⟩⟩, ⟨⟨false,1137644842⟩,⟨false,1142691193⟩⟩,
        ⟨⟨true,117606339⟩,⟨true,116990422⟩⟩, ⟨⟨false,12189880⟩,⟨false,12264546⟩⟩,
        ⟨⟨true,1292486⟩,⟨true,1283158⟩⟩, ⟨⟨false,136065⟩,⟨false,137577⟩⟩,
        ⟨⟨true,14945⟩,⟨true,14342⟩⟩, ⟨⟨false,1376⟩,⟨false,1879⟩⟩, ⟨⟨true,445⟩,⟨false,43⟩⟩,
        ⟨⟨true,155⟩,⟨false,331⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13797156158274⟩,⟨false,13810609230798⟩⟩, [
        ⟨⟨false,13740117439377⟩,⟨false,13753592438190⟩⟩,
        ⟨⟨true,1194514399060⟩,⟨true,1192183847034⟩⟩,
        ⟨⟨false,113613056657⟩,⟨false,113930068117⟩⟩,
        ⟨⟨true,11235660730⟩,⟨true,11195131487⟩⟩, ⟨⟨false,1131618023⟩,⟨false,1136646074⟩⟩,
        ⟨⟨true,116960781⟩,⟨true,116347333⟩⟩, ⟨⟨false,12121897⟩,⟨false,12196304⟩⟩,
        ⟨⟨true,1285189⟩,⟨true,1275847⟩⟩, ⟨⟨false,135269⟩,⟨false,136820⟩⟩,
        ⟨⟨true,14879⟩,⟨true,14224⟩⟩, ⟨⟨false,1350⟩,⟨false,1901⟩⟩, ⟨⟨true,460⟩,⟨false,78⟩⟩], [
        ⟨⟨false,13797156158274⟩,⟨false,13810609230798⟩⟩,
        ⟨⟨true,1200138148129⟩,⟨true,1197804695144⟩⟩,
        ⟨⟨false,114181251718⟩,⟨false,114499048300⟩⟩,
        ⟨⟨true,11294213267⟩,⟨true,11253553455⟩⟩, ⟨⟨false,1137705196⟩,⟨false,1142752012⟩⟩,
        ⟨⟨true,117604136⟩,⟨true,116988151⟩⟩, ⟨⟨false,12189937⟩,⟨false,12264652⟩⟩,
        ⟨⟨true,1292502⟩,⟨true,1283126⟩⟩, ⟨⟨false,136049⟩,⟨false,137609⟩⟩,
        ⟨⟨true,14961⟩,⟨true,14310⟩⟩, ⟨⟨false,1360⟩,⟨false,1911⟩⟩, ⟨⟨true,461⟩,⟨false,75⟩⟩,
        ⟨⟨true,171⟩,⟨false,363⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13818940354108⟩,⟨false,13832407458575⟩⟩, [
        ⟨⟨false,13761874441426⟩,⟨false,13775363526600⟩⟩,
        ⟨⟨true,1193432268350⟩,⟨true,1191099736719⟩⟩,
        ⟨⟨false,113667270131⟩,⟨false,113984451263⟩⟩,
        ⟨⟨true,11232924823⟩,⟨true,11192383605⟩⟩, ⟨⟨false,1131757068⟩,⟨false,1136785935⟩⟩,
        ⟨⟨true,116953688⟩,⟨true,116340143⟩⟩, ⟨⟨false,12122239⟩,⟨false,12196697⟩⟩,
        ⟨⟨true,1285195⟩,⟨true,1275805⟩⟩, ⟨⟨false,135253⟩,⟨false,136852⟩⟩,
        ⟨⟨true,14895⟩,⟨true,14192⟩⟩, ⟨⟨false,1334⟩,⟨false,1933⟩⟩, ⟨⟨true,476⟩,⟨false,110⟩⟩], [
        ⟨⟨false,13818940354108⟩,⟨false,13832407458575⟩⟩,
        ⟨⟨true,1199054645130⟩,⟨true,1196719213441⟩⟩,
        ⟨⟨false,114235534948⟩,⟨false,114553501233⟩⟩,
        ⟨⟨true,11291473788⟩,⟨true,11250802000⟩⟩, ⟨⟨false,1137844423⟩,⟨false,1142892057⟩⟩,
        ⟨⟨true,117597035⟩,⟨true,116980953⟩⟩, ⟨⟨false,12190279⟩,⟨false,12265045⟩⟩,
        ⟨⟨true,1292508⟩,⟨true,1283084⟩⟩, ⟨⟨false,136033⟩,⟨false,137641⟩⟩,
        ⟨⟨true,14977⟩,⟨true,14278⟩⟩, ⟨⟨false,1344⟩,⟨false,1943⟩⟩, ⟨⟨true,477⟩,⟨false,107⟩⟩,
        ⟨⟨true,187⟩,⟨false,395⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13831528989885⟩,⟨false,13845006363975⟩⟩, [
        ⟨⟨false,13774436616255⟩,⟨false,13787936006991⟩⟩,
        ⟨⟨true,1192619950660⟩,⟨true,1190285980786⟩⟩,
        ⟨⟨false,113720025194⟩,⟨false,114037355116⟩⟩,
        ⟨⟨true,11229483692⟩,⟨true,11188929166⟩⟩, ⟨⟨false,1131982496⟩,⟨false,1137012490⟩⟩,
        ⟨⟨true,116938878⟩,⟨true,116325197⟩⟩, ⟨⟨false,12123195⟩,⟨false,12197708⟩⟩,
        ⟨⟨true,1285154⟩,⟨true,1275716⟩⟩, ⟨⟨false,135237⟩,⟨false,136884⟩⟩,
        ⟨⟨true,14911⟩,⟨true,14160⟩⟩, ⟨⟨false,1318⟩,⟨false,1965⟩⟩, ⟨⟨true,492⟩,⟨false,142⟩⟩], [
        ⟨⟨false,13831528989885⟩,⟨false,13845006363975⟩⟩,
        ⟨⟨true,1198240601390⟩,⟨true,1195903732057⟩⟩,
        ⟨⟨false,114288403086⟩,⟨false,114606518249⟩⟩,
        ⟨⟨true,11288025216⟩,⟨true,11247340109⟩⟩, ⟨⟨false,1138070338⟩,⟨false,1143119109⟩⟩,
        ⟨⟨true,117582194⟩,⟨true,116965975⟩⟩, ⟨⟨false,12191237⟩,⟨false,12266057⟩⟩,
        ⟨⟨true,1292467⟩,⟨true,1282995⟩⟩, ⟨⟨false,136017⟩,⟨false,137673⟩⟩,
        ⟨⟨true,14993⟩,⟨true,14246⟩⟩, ⟨⟨false,1328⟩,⟨false,1975⟩⟩, ⟨⟨true,493⟩,⟨false,139⟩⟩,
        ⟨⟨true,203⟩,⟨false,427⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13838742261703⟩,⟨false,13852226790761⟩⟩, [
        ⟨⟨false,13781626926633⟩,⟨false,13795133492553⟩⟩,
        ⟨⟨true,1192047122017⟩,⟨true,1189712111147⟩⟩,
        ⟨⟨false,113765792478⟩,⟨false,114083245386⟩⟩,
        ⟨⟨true,11225816428⟩,⟨true,11185248689⟩⟩, ⟨⟨false,1132277195⟩,⟨false,1137308541⟩⟩,
        ⟨⟨true,116915148⟩,⟨true,116301292⟩⟩, ⟨⟨false,12125093⟩,⟨false,12199662⟩⟩,
        ⟨⟨true,1285023⟩,⟨true,1275536⟩⟩, ⟨⟨false,135224⟩,⟨false,136920⟩⟩,
        ⟨⟨true,14927⟩,⟨true,14128⟩⟩, ⟨⟨false,1302⟩,⟨false,1997⟩⟩, ⟨⟨true,508⟩,⟨false,174⟩⟩], [
        ⟨⟨false,13838742261703⟩,⟨false,13852226790761⟩⟩,
        ⟨⟨true,1197665932820⟩,⟨true,1195328022521⟩⟩,
        ⟨⟨false,114334318228⟩,⟨false,114652556516⟩⟩,
        ⟨⟨true,11284346037⟩,⟨true,11243647691⟩⟩, ⟨⟨false,1138366001⟩,⟨false,1143416126⟩⟩,
        ⟨⟨true,117558385⟩,⟨true,116941993⟩⟩, ⟨⟨false,12193138⟩,⟨false,12268022⟩⟩,
        ⟨⟨true,1292336⟩,⟨true,1282814⟩⟩, ⟨⟨false,136004⟩,⟨false,137709⟩⟩,
        ⟨⟨true,15009⟩,⟨true,14214⟩⟩, ⟨⟨false,1312⟩,⟨false,2007⟩⟩, ⟨⟨true,509⟩,⟨false,171⟩⟩,
        ⟨⟨true,219⟩,⟨false,459⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13842840549192⟩,⟨false,13856329883620⟩⟩, [
        ⟨⟨false,13785706793444⟩,⟨false,13799218173870⟩⟩,
        ⟨⟨true,1191660572001⟩,⟨true,1189324821810⟩⟩,
        ⟨⟨false,113802492325⟩,⟨false,114120043001⟩⟩,
        ⟨⟨true,11222324916⟩,⟨true,11181745015⟩⟩, ⟨⟨false,1132610049⟩,⟨false,1137642850⟩⟩,
        ⟨⟨true,116883369⟩,⟨true,116269306⟩⟩, ⟨⟨false,12128114⟩,⟨false,12202749⟩⟩,
        ⟨⟨true,1284756⟩,⟨true,1275218⟩⟩, ⟨⟨false,135229⟩,⟨false,136973⟩⟩,
        ⟨⟨true,14943⟩,⟨true,14096⟩⟩, ⟨⟨false,1286⟩,⟨false,2029⟩⟩, ⟨⟨true,524⟩,⟨false,206⟩⟩], [
        ⟨⟨false,13842840549192⟩,⟨false,13856329883620⟩⟩,
        ⟨⟨true,1197277630253⟩,⟨true,1194938980166⟩⟩,
        ⟨⟨false,114371185159⟩,⟨false,114689521392⟩⟩,
        ⟨⟨true,11280838561⟩,⟨true,11240128023⟩⟩, ⟨⟨false,1138700384⟩,⟨false,1143751968⟩⟩,
        ⟨⟨true,117526460⟩,⟨true,116909860⟩⟩, ⟨⟨false,12196173⟩,⟨false,12271123⟩⟩,
        ⟨⟨true,1292067⟩,⟨true,1282495⟩⟩, ⟨⟨false,136009⟩,⟨false,137762⟩⟩,
        ⟨⟨true,15025⟩,⟨true,14182⟩⟩, ⟨⟨false,1296⟩,⟨false,2039⟩⟩, ⟨⟨true,525⟩,⟨false,203⟩⟩,
        ⟨⟨true,235⟩,⟨false,491⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13845149363653⟩,⟨false,13858641832603⟩⟩, [
        ⟨⟨false,13788001665174⟩,⟨false,13801516182400⟩⟩,
        ⟨⟨true,1191408365466⟩,⟨true,1189072101446⟩⟩,
        ⟨⟨false,113830252935⟩,⟨false,114147879153⟩⟩,
        ⟨⟨true,11219264559⟩,⟨true,11178674103⟩⟩, ⟨⟨false,1132947938⟩,⟨false,1137982183⟩⟩,
        ⟨⟨true,116846024⟩,⟨true,116231732⟩⟩, ⟨⟨false,12132231⟩,⟨false,12206935⟩⟩,
        ⟨⟨true,1284321⟩,⟨true,1274732⟩⟩, ⟨⟨false,135255⟩,⟨false,137048⟩⟩,
        ⟨⟨true,14959⟩,⟨true,14064⟩⟩, ⟨⟨false,1270⟩,⟨false,2061⟩⟩, ⟨⟨true,540⟩,⟨false,238⟩⟩], [
        ⟨⟨false,13845149363653⟩,⟨false,13858641832603⟩⟩,
        ⟨⟨true,1197023886618⟩,⟨true,1194684721887⟩⟩,
        ⟨⟨false,114399115490⟩,⟨false,114717527472⟩⟩,
        ⟨⟨true,11277759436⟩,⟨true,11237038305⟩⟩, ⟨⟨false,1139040351⟩,⟨false,1144093386⟩⟩,
        ⟨⟨true,117488885⟩,⟨true,116872054⟩⟩, ⟨⟨false,12200313⟩,⟨false,12275336⟩⟩,
        ⟨⟨true,1291629⟩,⟨true,1282006⟩⟩, ⟨⟨false,136036⟩,⟨false,137837⟩⟩,
        ⟨⟨true,15041⟩,⟨true,14150⟩⟩, ⟨⟨false,1280⟩,⟨false,2071⟩⟩, ⟨⟨true,541⟩,⟨false,235⟩⟩,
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
        (hz : (⟨⟨false,441768064732⟩,⟨false,451585132837⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,441768064732⟩,⟨false,451585132837⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z78B1
