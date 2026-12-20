import Discharge.CalEarly.P3Z75D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z75B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z75D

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

private def midA : Iv := ⟨⟨false,22642074441157⟩,⟨false,22644112584720⟩⟩
private def halfA : Iv := ⟨⟨false,4013765036759⟩,⟨false,4013828255241⟩⟩
private def midB : Iv := ⟨⟨false,30713947353166⟩,⟨false,30714998034188⟩⟩
private def halfB : Iv := ⟨⟨false,4057057194228⟩,⟨false,4058107875250⟩⟩
private def midDiff : Iv := ⟨⟨true,8071872912012⟩,⟨true,8070885449467⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139597352114⟩,⟨true,4139542155804⟩⟩,
    ⟨⟨false,132028543407⟩,⟨false,132029467107⟩⟩, ⟨⟨false,1177839101⟩,⟨false,1177929941⟩⟩,
    ⟨⟨true,13615662⟩,⟨true,13615535⟩⟩, ⟨⟨true,1045995⟩,⟨true,1045903⟩⟩,
    ⟨⟨false,10909⟩,⟨false,10913⟩⟩, ⟨⟨false,1358⟩,⟨false,1362⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139543437619⟩,⟨false,4139596106167⟩⟩,
    ⟨⟨false,128831864320⟩,⟨false,128867868075⟩⟩, ⟨⟨false,1400586757⟩,⟨false,1401255922⟩⟩,
    ⟨⟨true,11415931⟩,⟨true,11403395⟩⟩, ⟨⟨true,1205636⟩,⟨true,1204376⟩⟩,
    ⟨⟨false,4353⟩,⟨false,4376⟩⟩, ⟨⟨false,1768⟩,⟨false,1776⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1829265577960⟩,⟨false,1829867189202⟩⟩, [
        ⟨⟨false,1817776430318⟩,⟨false,1818383962234⟩⟩,
        ⟨⟨true,203985550793⟩,⟨true,203819105038⟩⟩,
        ⟨⟨false,22884739274⟩,⟨false,22914700142⟩⟩, ⟨⟨true,2577656340⟩,⟨true,2572993961⟩⟩,
        ⟨⟨false,289679269⟩,⟨false,290352870⟩⟩, ⟨⟨true,32749973⟩,⟨true,32656906⟩⟩,
        ⟨⟨false,3686404⟩,⟨false,3698905⟩⟩, ⟨⟨true,418326⟩,⟨true,416662⟩⟩,
        ⟨⟨false,47141⟩,⟨false,47385⟩⟩, ⟨⟨true,5393⟩,⟨true,5319⟩⟩,
        ⟨⟨false,582⟩,⟨false,634⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1829265577960⟩,⟨false,1829867189202⟩⟩,
        ⟨⟨true,205277301724⟩,⟨true,205110871644⟩⟩,
        ⟨⟨false,23030173352⟩,⟨false,23060207107⟩⟩, ⟨⟨true,2594068743⟩,⟨true,2589389568⟩⟩,
        ⟨⟨false,291530075⟩,⟨false,292206556⟩⟩, ⟨⟨true,32959614⟩,⟨true,32866103⟩⟩,
        ⟨⟨false,3710078⟩,⟨false,3722647⟩⟩, ⟨⟨true,421019⟩,⟨true,419339⟩⟩,
        ⟨⟨false,47444⟩,⟨false,47692⟩⟩, ⟨⟨true,5429⟩,⟨true,5356⟩⟩,
        ⟨⟨false,584⟩,⟨false,638⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3161110112850⟩,⟨false,3162099135260⟩⟩, [
        ⟨⟨false,3143273707257⟩,⟨false,3144272918429⟩⟩,
        ⟨⟨true,333470628899⟩,⟨true,333194316495⟩⟩,
        ⟨⟨false,35535537576⟩,⟨false,35583414368⟩⟩, ⟨⟨true,3819415570⟩,⟨true,3812278857⟩⟩,
        ⟨⟨false,411298106⟩,⟨false,412286791⟩⟩, ⟨⟨true,44744498⟩,⟨true,44613163⟩⟩,
        ⟨⟨false,4863840⟩,⟨false,4880871⟩⟩, ⟨⟨true,535014⟩,⟨true,532798⟩⟩,
        ⟨⟨false,58600⟩,⟨false,58942⟩⟩, ⟨⟨true,6560⟩,⟨true,6429⟩⟩,
        ⟨⟨false,671⟩,⟨false,771⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3161110112850⟩,⟨false,3162099135260⟩⟩,
        ⟨⟨true,335384111620⟩,⟨true,335107871566⟩⟩,
        ⟨⟨false,35741992151⟩,⟨false,35789972542⟩⟩, ⟨⟨true,3841833573⟩,⟨true,3834673394⟩⟩,
        ⟨⟨false,413739692⟩,⟨false,414732280⟩⟩, ⟨⟨true,45012558⟩,⟨true,44880637⟩⟩,
        ⟨⟨false,4893272⟩,⟨false,4910388⟩⟩, ⟨⟨true,538278⟩,⟨true,536045⟩⟩,
        ⟨⟨false,58956⟩,⟨false,59305⟩⟩, ⟨⟨true,6601⟩,⟨true,6473⟩⟩,
        ⟨⟨false,673⟩,⟨false,775⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4122756838161⟩,⟨false,4123989091851⟩⟩, [
        ⟨⟨false,4101600028440⟩,⟨false,4102845363581⟩⟩,
        ⟨⟨true,413097943228⟩,⟨true,412749433871⟩⟩,
        ⟨⟨false,42156653189⟩,⟨false,42214966112⟩⟩, ⟨⟨true,4373108849⟩,⟨true,4364721911⟩⟩,
        ⟨⟨false,457506301⟩,⟨false,458632176⟩⟩, ⟨⟨true,48633228⟩,⟨true,48487551⟩⟩,
        ⟨⟨false,5189451⟩,⟨false,5207962⟩⟩, ⟨⟨true,562604⟩,⟨true,560215⟩⟩,
        ⟨⟨false,60892⟩,⟨false,61295⟩⟩, ⟨⟨true,6781⟩,⟨true,6601⟩⟩,
        ⟨⟨false,663⟩,⟨false,812⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4122756838161⟩,⟨false,4123989091851⟩⟩,
        ⟨⟨true,415288420414⟩,⟨true,414940033897⟩⟩,
        ⟨⟨false,42386280903⟩,⟨false,42444709577⟩⟩, ⟨⟨true,4397472287⟩,⟨true,4389059453⟩⟩,
        ⟨⟨false,460111188⟩,⟨false,461241292⟩⟩, ⟨⟨true,48915079⟩,⟨true,48768785⟩⟩,
        ⟨⟨false,5220042⟩,⟨false,5238645⟩⟩, ⟨⟨true,565966⟩,⟨true,563560⟩⟩,
        ⟨⟨false,61259⟩,⟨false,61667⟩⟩, ⟨⟨true,6825⟩,⟨true,6645⟩⟩,
        ⟨⟨false,665⟩,⟨false,816⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4811350203289⟩,⟨false,4812730523751⟩⟩, [
        ⟨⟨false,4788578075370⟩,⟨false,4789973316426⟩⟩,
        ⟨⟨true,460103427658⟩,⟨true,459707554222⟩⟩,
        ⟨⟨false,45378666694⟩,⟨false,45442859123⟩⟩, ⟨⟨true,4595603015⟩,⟨true,4586624262⟩⟩,
        ⟨⟨false,472844581⟩,⟨false,474024716⟩⟩, ⟨⟨true,49701928⟩,⟨true,49551507⟩⟩,
        ⟨⟨false,5263494⟩,⟨false,5282432⟩⟩, ⟨⟨true,567830⟩,⟨true,565366⟩⟩,
        ⟨⟨false,61231⟩,⟨false,61684⟩⟩, ⟨⟨true,6830⟩,⟨true,6602⟩⟩,
        ⟨⟨false,647⟩,⟨false,844⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4811350203289⟩,⟨false,4812730523751⟩⟩,
        ⟨⟨true,462405121070⟩,⟨true,462009402926⟩⟩,
        ⟨⟨false,45615984167⟩,⟨false,45680296800⟩⟩, ⟨⟨true,4620500661⟩,⟨true,4611495221⟩⟩,
        ⟨⟨false,475486598⟩,⟨false,476671048⟩⟩, ⟨⟨true,49986380⟩,⟨true,49835333⟩⟩,
        ⟨⟨false,5294266⟩,⟨false,5313298⟩⟩, ⟨⟨true,571205⟩,⟨true,568724⟩⟩,
        ⟨⟨false,61599⟩,⟨false,62058⟩⟩, ⟨⟨true,6874⟩,⟨true,6646⟩⟩,
        ⟨⟨false,649⟩,⟨false,848⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5300335006796⟩,⟨false,5301801961069⟩⟩, [
        ⟨⟨false,5276854582804⟩,⟨false,5278337539464⟩⟩,
        ⟨⟨true,486318507403⟩,⟨true,485891542220⟩⟩,
        ⟨⟨false,46791548687⟩,⟨false,46858898367⟩⟩, ⟨⟨true,4672558639⟩,⟨true,4663325097⟩⟩,
        ⟨⟨false,477032761⟩,⟨false,478231560⟩⟩, ⟨⟨true,49933212⟩,⟨true,49781466⟩⟩,
        ⟨⟨false,5276174⟩,⟨false,5295232⟩⟩, ⟨⟨true,568563⟩,⟨true,566048⟩⟩,
        ⟨⟨false,61246⟩,⟨false,61747⟩⟩, ⟨⟨true,6862⟩,⟨true,6586⟩⟩,
        ⟨⟨false,631⟩,⟨false,876⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5300335006796⟩,⟨false,5301801961069⟩⟩,
        ⟨⟨true,488658635493⟩,⟨true,488231842083⟩⟩,
        ⟨⟨false,47030965760⟩,⟨false,47098437137⟩⟩, ⟨⟨true,4697571788⟩,⟨true,4688311349⟩⟩,
        ⟨⟨false,479681141⟩,⟨false,480884276⟩⟩, ⟨⟨true,50218017⟩,⟨true,50065644⟩⟩,
        ⟨⟨false,5306965⟩,⟨false,5326117⟩⟩, ⟨⟨true,571938⟩,⟨true,569406⟩⟩,
        ⟨⟨false,61614⟩,⟨false,62121⟩⟩, ⟨⟨true,6906⟩,⟨true,6630⟩⟩,
        ⟨⟨false,633⟩,⟨false,880⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5644695358278⟩,⟨false,5646210302855⟩⟩, [
        ⟨⟨false,5620951666193⟩,⟨false,5622483183516⟩⟩,
        ⟨⟨true,499699311405⟩,⟨true,499251861642⟩⟩,
        ⟨⟨false,47316519103⟩,⟨false,47385439345⟩⟩, ⟨⟨true,4693516176⟩,⟨true,4684188379⟩⟩,
        ⟨⟨false,477870781⟩,⟨false,479074729⟩⟩, ⟨⟨true,49967488⟩,⟨true,49815451⟩⟩,
        ⟨⟨false,5277544⟩,⟨false,5296661⟩⟩, ⟨⟨true,568646⟩,⟨true,566081⟩⟩,
        ⟨⟨false,61230⟩,⟨false,61779⟩⟩, ⟨⟨true,6894⟩,⟨true,6570⟩⟩,
        ⟨⟨false,615⟩,⟨false,908⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5644695358278⟩,⟨false,5646210302855⟩⟩,
        ⟨⟨true,502049895786⟩,⟨true,501602624125⟩⟩,
        ⟨⟨false,47556356434⟩,⟨false,47625398797⟩⟩, ⟨⟨true,4718546426⟩,⟨true,4709191677⟩⟩,
        ⟨⟨false,480519859⟩,⟨false,481728145⟩⟩, ⟨⟨true,50252322⟩,⟨true,50099654⟩⟩,
        ⟨⟨false,5308335⟩,⟨false,5327546⟩⟩, ⟨⟨true,572021⟩,⟨true,569439⟩⟩,
        ⟨⟨false,61598⟩,⟨false,62153⟩⟩, ⟨⟨true,6938⟩,⟨true,6614⟩⟩,
        ⟨⟨false,617⟩,⟨false,912⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5885195963085⟩,⟨false,5886735341940⟩⟩, [
        ⟨⟨false,5861380755746⟩,⟨false,5862936954446⟩⟩,
        ⟨⟨true,505473728233⟩,⟨true,505012690377⟩⟩,
        ⟨⟨false,47458941717⟩,⟨false,47528536207⟩⟩, ⟨⟨true,4697162810⟩,⟨true,4687808811⟩⟩,
        ⟨⟨false,477965042⟩,⟨false,479169953⟩⟩, ⟨⟨true,49970047⟩,⟨true,49817937⟩⟩,
        ⟨⟨false,5277587⟩,⟨false,5296753⟩⟩, ⟨⟨true,568678⟩,⟨true,566065⟩⟩,
        ⟨⟨false,61214⟩,⟨false,61811⟩⟩, ⟨⟨true,6926⟩,⟨true,6554⟩⟩,
        ⟨⟨false,599⟩,⟨false,940⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5885195963085⟩,⟨false,5886735341940⟩⟩,
        ⟨⟨true,507826128964⟩,⟨true,507365270655⟩⟩,
        ⟨⟨false,47698826382⟩,⟨false,47768543083⟩⟩, ⟨⟨true,4722194324⟩,⟨true,4712813367⟩⟩,
        ⟨⟨false,480614153⟩,⟨false,481823403⟩⟩, ⟨⟨true,50254882⟩,⟨true,50102140⟩⟩,
        ⟨⟨false,5308378⟩,⟨false,5327638⟩⟩, ⟨⟨true,572053⟩,⟨true,569423⟩⟩,
        ⟨⟨false,61582⟩,⟨false,62185⟩⟩, ⟨⟨true,6970⟩,⟨true,6598⟩⟩,
        ⟨⟨false,601⟩,⟨false,944⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6051768903846⟩,⟨false,6053318923624⟩⟩, [
        ⟨⟨false,6027945300656⟩,⟨false,6029512198748⟩⟩,
        ⟨⟨true,506986260398⟩,⟨true,506516122103⟩⟩,
        ⟨⟨false,47475579627⟩,⟨false,47545363473⟩⟩, ⟨⟨true,4697370078⟩,⟨true,4688012597⟩⟩,
        ⟨⟨false,477967670⟩,⟨false,479172678⟩⟩, ⟨⟨true,49970111⟩,⟨true,49817952⟩⟩,
        ⟨⟨false,5277571⟩,⟨false,5296785⟩⟩, ⟨⟨true,568710⟩,⟨true,566049⟩⟩,
        ⟨⟨false,61198⟩,⟨false,61843⟩⟩, ⟨⟨true,6958⟩,⟨true,6538⟩⟩,
        ⟨⟨false,583⟩,⟨false,972⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6051768903846⟩,⟨false,6053318923624⟩⟩,
        ⟨⟨true,509338763887⟩,⟨true,508868805153⟩⟩,
        ⟨⟨false,47715465623⟩,⟨false,47785371690⟩⟩, ⟨⟨true,4722401607⟩,⟨true,4713017172⟩⟩,
        ⟨⟨false,480616781⟩,⟨false,481826128⟩⟩, ⟨⟨true,50254946⟩,⟨true,50102155⟩⟩,
        ⟨⟨false,5308362⟩,⟨false,5327670⟩⟩, ⟨⟨true,572085⟩,⟨true,569407⟩⟩,
        ⟨⟨false,61566⟩,⟨false,62217⟩⟩, ⟨⟨true,7002⟩,⟨true,6582⟩⟩,
        ⟨⟨false,585⟩,⟨false,976⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6166180457398⟩,⟨false,6167737743789⟩⟩, [
        ⟨⟨false,6142353748018⟩,⟨false,6143927941884⟩⟩,
        ⟨⟨true,506308741858⟩,⟨true,505832424985⟩⟩,
        ⟨⟨false,47481721381⟩,⟨false,47551587863⟩⟩, ⟨⟨true,4697307295⟩,⟨true,4687948565⟩⟩,
        ⟨⟨false,477968339⟩,⟨false,479173409⟩⟩, ⟨⟨true,49970124⟩,⟨true,49817917⟩⟩,
        ⟨⟨false,5277555⟩,⟨false,5296817⟩⟩, ⟨⟨true,568727⟩,⟨true,566018⟩⟩,
        ⟨⟨false,61182⟩,⟨false,61875⟩⟩, ⟨⟨true,6975⟩,⟨true,6507⟩⟩,
        ⟨⟨false,567⟩,⟨false,1004⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6166180457398⟩,⟨false,6167737743789⟩⟩,
        ⟨⟨true,508661213500⟩,⟨true,508185076472⟩⟩,
        ⟨⟨false,47721607725⟩,⟨false,47791596432⟩⟩, ⟨⟨true,4722338817⟩,⟨true,4712953136⟩⟩,
        ⟨⟨false,480617450⟩,⟨false,481826859⟩⟩, ⟨⟨true,50254959⟩,⟨true,50102120⟩⟩,
        ⟨⟨false,5308346⟩,⟨false,5327702⟩⟩, ⟨⟨true,572102⟩,⟨true,569376⟩⟩,
        ⟨⟨false,61550⟩,⟨false,62249⟩⟩, ⟨⟨true,7019⟩,⟨true,6551⟩⟩,
        ⟨⟨false,569⟩,⟨false,1008⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6244111654592⟩,⟨false,6245677171943⟩⟩, [
        ⟨⟨false,6220266959774⟩,⟨false,6221849466080⟩⟩,
        ⟨⟨true,504673246975⟩,⟨true,504192672034⟩⟩,
        ⟨⟨false,47517520958⟩,⟨false,47587557478⟩⟩, ⟨⟨true,4696493564⟩,⟨true,4687128911⟩⟩,
        ⟨⟨false,477987443⟩,⟨false,479192729⟩⟩, ⟨⟨true,49969684⟩,⟨true,49817426⟩⟩,
        ⟨⟨false,5277545⟩,⟨false,5296855⟩⟩, ⟨⟨true,568743⟩,⟨true,565986⟩⟩,
        ⟨⟨false,61166⟩,⟨false,61907⟩⟩, ⟨⟨true,6991⟩,⟨true,6475⟩⟩,
        ⟨⟨false,551⟩,⟨false,1036⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6244111654592⟩,⟨false,6245677171943⟩⟩,
        ⟨⟨true,507025309675⟩,⟨true,506544915657⟩⟩,
        ⟨⟨false,47757416908⟩,⟨false,47827575653⟩⟩, ⟨⟨true,4721524856⟩,⟨true,4712133250⟩⟩,
        ⟨⟨false,480636559⟩,⟨false,481846185⟩⟩, ⟨⟨true,50254519⟩,⟨true,50101628⟩⟩,
        ⟨⟨false,5308336⟩,⟨false,5327740⟩⟩, ⟨⟨true,572118⟩,⟨true,569344⟩⟩,
        ⟨⟨false,61534⟩,⟨false,62281⟩⟩, ⟨⟨true,7035⟩,⟨true,6519⟩⟩,
        ⟨⟨false,553⟩,⟨false,1040⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6296754336134⟩,⟨false,6298327646412⟩⟩, [
        ⟨⟨false,6272874701162⟩,⟨false,6274465095074⟩⟩,
        ⟨⟨true,502772696897⟩,⟨true,502289151180⟩⟩,
        ⟨⟨false,47587180288⟩,⟨false,47657420503⟩⟩, ⟨⟨true,4693904310⟩,⟨true,4684528548⟩⟩,
        ⟨⟨false,478084965⟩,⟨false,479290854⟩⟩, ⟨⟨true,49965986⟩,⟨true,49813655⟩⟩,
        ⟨⟨false,5277665⟩,⟨false,5297024⟩⟩, ⟨⟨true,568759⟩,⟨true,565954⟩⟩,
        ⟨⟨false,61150⟩,⟨false,61939⟩⟩, ⟨⟨true,7007⟩,⟨true,6443⟩⟩,
        ⟨⟨false,535⟩,⟨false,1068⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6296754336134⟩,⟨false,6298327646412⟩⟩,
        ⟨⟨true,505123460867⟩,⟨true,504640097801⟩⟩,
        ⟨⟨false,47827125173⟩,⟨false,47897487600⟩⟩, ⟨⟨true,4718933737⟩,⟨true,4709531018⟩⟩,
        ⟨⟨false,480734150⟩,⟨false,481944381⟩⟩, ⟨⟨true,50250817⟩,⟨true,50097855⟩⟩,
        ⟨⟨false,5308457⟩,⟨false,5327909⟩⟩, ⟨⟨true,572134⟩,⟨true,569312⟩⟩,
        ⟨⟨false,61518⟩,⟨false,62313⟩⟩, ⟨⟨true,7051⟩,⟨true,6487⟩⟩,
        ⟨⟨false,537⟩,⟨false,1072⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6332019820104⟩,⟨false,6333599857683⟩⟩, [
        ⟨⟨false,6308093330474⟩,⟨false,6309690539076⟩⟩,
        ⟨⟨true,500964995624⟩,⟨true,500479355139⟩⟩,
        ⟨⟨false,47680637471⟩,⟨false,47751079288⟩⟩, ⟨⟨true,4689037769⟩,⟨true,4679646928⟩⟩,
        ⟨⟨false,478340145⟩,⟨false,479547106⟩⟩, ⟨⟨true,49952535⟩,⟨true,49800089⟩⟩,
        ⟨⟨false,5278359⟩,⟨false,5297769⟩⟩, ⟨⟨true,568744⟩,⟨true,565891⟩⟩,
        ⟨⟨false,61134⟩,⟨false,61971⟩⟩, ⟨⟨true,7023⟩,⟨true,6411⟩⟩,
        ⟨⟨false,519⟩,⟨false,1100⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6332019820104⟩,⟨false,6333599857683⟩⟩,
        ⟨⟨true,503313319859⟩,⟨true,502827864045⟩⟩,
        ⟨⟨false,47920710304⟩,⟨false,47991274331⟩⟩, ⟨⟨true,4714060443⟩,⟨true,4704642638⟩⟩,
        ⟨⟨false,480989689⟩,⟨false,482200994⟩⟩, ⟨⟨true,50237345⟩,⟨true,50084271⟩⟩,
        ⟨⟨false,5309152⟩,⟨false,5328654⟩⟩, ⟨⟨true,572119⟩,⟨true,569249⟩⟩,
        ⟨⟨false,61502⟩,⟨false,62345⟩⟩, ⟨⟨true,7067⟩,⟨true,6455⟩⟩,
        ⟨⟨false,521⟩,⟨false,1104⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6355448449456⟩,⟨false,6357033964636⟩⟩, [
        ⟨⟨false,6331469761589⟩,⟨false,6333072519315⟩⟩,
        ⟨⟨true,499408264536⟩,⟨true,498921135089⟩⟩,
        ⟨⟨false,47784753483⟩,⟨false,47855376743⟩⟩, ⟨⟨true,4682044095⟩,⟨true,4672635801⟩⟩,
        ⟨⟨false,478811930⟩,⟨false,480020446⟩⟩, ⟨⟨true,49920596⟩,⟨true,49767976⟩⟩,
        ⟨⟨false,5280508⟩,⟨false,5299979⟩⟩, ⟨⟨true,568621⟩,⟨true,565719⟩⟩,
        ⟨⟨false,61120⟩,⟨false,62005⟩⟩, ⟨⟨true,7039⟩,⟨true,6379⟩⟩,
        ⟨⟨false,503⟩,⟨false,1132⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6355448449456⟩,⟨false,6357033964636⟩⟩,
        ⟨⟨true,501753082609⟩,⟨true,501266139753⟩⟩,
        ⟨⟨false,48025062853⟩,⟨false,48095808357⟩⟩, ⟨⟨true,4707050743⟩,⟨true,4697615475⟩⟩,
        ⟨⟨false,481462563⟩,⟨false,482675424⟩⟩, ⟨⟨true,50205332⟩,⟨true,50052085⟩⟩,
        ⟨⟨false,5311308⟩,⟨false,5330868⟩⟩, ⟨⟨true,571995⟩,⟨true,569074⟩⟩,
        ⟨⟨false,61488⟩,⟨false,62379⟩⟩, ⟨⟨true,7083⟩,⟨true,6423⟩⟩,
        ⟨⟨false,505⟩,⟨false,1136⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6370884248031⟩,⟨false,6372474041227⟩⟩, [
        ⟨⟨false,6346853633990⟩,⟨false,6348460723606⟩⟩,
        ⟨⟨true,498147957688⟩,⟨true,497659754216⟩⟩,
        ⟨⟨false,47888298023⟩,⟨false,47959075781⟩⟩, ⟨⟨true,4673512391⟩,⟨true,4664086032⟩⟩,
        ⟨⟨false,479516932⟩,⟨false,480727392⟩⟩, ⟨⟨true,49862195⟩,⟨true,49709333⟩⟩,
        ⟨⟨false,5285340⟩,⟨false,5304879⟩⟩, ⟨⟨true,568241⟩,⟨true,565289⟩⟩,
        ⟨⟨false,61130⟩,⟨false,62063⟩⟩, ⟨⟨true,7055⟩,⟨true,6347⟩⟩,
        ⟨⟨false,487⟩,⟨false,1164⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6370884248031⟩,⟨false,6372474041227⟩⟩,
        ⟨⟨true,500488497183⟩,⟨true,500000482083⟩⟩,
        ⟨⟨false,48128960950⟩,⟨false,48199861030⟩⟩, ⟨⟨true,4698489739⟩,⟨true,4689036382⟩⟩,
        ⟨⟨false,482169997⟩,⟨false,483384811⟩⟩, ⟨⟨true,50146728⟩,⟨true,49993239⟩⟩,
        ⟨⟨false,5316156⟩,⟨false,5335782⟩⟩, ⟨⟨true,571614⟩,⟨true,568640⟩⟩,
        ⟨⟨false,61498⟩,⟨false,62437⟩⟩, ⟨⟨true,7099⟩,⟨true,6391⟩⟩,
        ⟨⟨false,489⟩,⟨false,1168⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6380969726594⟩,⟨false,6382562755305⟩⟩, [
        ⟨⟨false,6356891319512⟩,⟨false,6358501682575⟩⟩,
        ⟨⟨true,497171125812⟩,⟨true,496682134426⟩⟩,
        ⟨⟨false,47983554273⟩,⟨false,48054458854⟩⟩, ⟨⟨true,4664204266⟩,⟨true,4654760516⟩⟩,
        ⟨⟨false,480428369⟩,⟨false,481641020⟩⟩, ⟨⟨true,49772786⟩,⟨true,49619621⟩⟩,
        ⟨⟨false,5294109⟩,⟨false,5313726⟩⟩, ⟨⟨true,567397⟩,⟨true,564393⟩⟩,
        ⟨⟨false,61191⟩,⟨false,62172⟩⟩, ⟨⟨true,7071⟩,⟨true,6315⟩⟩,
        ⟨⟨false,471⟩,⟨false,1196⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6380969726594⟩,⟨false,6382562755305⟩⟩,
        ⟨⟨true,499506995029⟩,⟨true,499018193328⟩⟩,
        ⟨⟨false,48224674507⟩,⟨false,48295701535⟩⟩, ⟨⟨true,4689136744⟩,⟨true,4679665959⟩⟩,
        ⟨⟨false,483085847⟩,⟨false,484302856⟩⟩, ⟨⟨true,50056883⟩,⟨true,49903089⟩⟩,
        ⟨⟨false,5324967⟩,⟨false,5344671⟩⟩, ⟨⟨true,570766⟩,⟨true,567742⟩⟩,
        ⟨⟨false,61559⟩,⟨false,62547⟩⟩, ⟨⟨true,7115⟩,⟨true,6359⟩⟩,
        ⟨⟨false,473⟩,⟨false,1200⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6387504779445⟩,⟨false,6389100192023⟩⟩, [
        ⟨⟨false,6363384847660⟩,⟨false,6364997619630⟩⟩,
        ⟨⟨true,496438841538⟩,⟨true,495949274572⟩⟩,
        ⟨⟨false,48066262168⟩,⟨false,48137268024⟩⟩, ⟨⟨true,4654848453⟩,⟨true,4645388843⟩⟩,
        ⟨⟨false,481488319⟩,⟨false,482703291⟩⟩, ⟨⟨true,49652531⟩,⟨true,49499009⟩⟩,
        ⟨⟨false,5307754⟩,⟨false,5327461⟩⟩, ⟨⟨true,565863⟩,⟨true,562808⟩⟩,
        ⟨⟨false,61345⟩,⟨false,62374⟩⟩, ⟨⟨true,7075⟩,⟨true,6271⟩⟩,
        ⟨⟨false,455⟩,⟨false,1228⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6387504779445⟩,⟨false,6389100192023⟩⟩,
        ⟨⟨true,498770013413⟩,⟨true,498280636903⟩⟩,
        ⟨⟨false,48307914581⟩,⟨false,48379043062⟩⟩, ⟨⟨true,4679720545⟩,⟨true,4670233851⟩⟩,
        ⟨⟨false,484152662⟩,⟨false,485371996⟩⟩, ⟨⟨true,49935849⟩,⟨true,49781696⟩⟩,
        ⟨⟨false,5338701⟩,⟨false,5358495⟩⟩, ⟨⟨true,569225⟩,⟨true,566147⟩⟩,
        ⟨⟨false,61713⟩,⟨false,62750⟩⟩, ⟨⟨true,7119⟩,⟨true,6315⟩⟩,
        ⟨⟨false,457⟩,⟨false,1232⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5203597360812⟩,⟨false,5209864256565⟩⟩, [
        ⟨⟨false,5172493846014⟩,⟨false,5178765529562⟩⟩,
        ⟨⟨true,566716170608⟩,⟨true,565597442852⟩⟩,
        ⟨⟨false,61929872039⟩,⟨false,62100428051⟩⟩, ⟨⟨true,6814083306⟩,⟨true,6790041010⟩⟩,
        ⟨⟨false,745448090⟩,⟨false,748682215⟩⟩, ⟨⟨true,82367800⟩,⟨true,81945983⟩⟩,
        ⟨⟨false,9019745⟩,⟨false,9073605⟩⟩, ⟨⟨true,1000834⟩,⟨true,994038⟩⟩,
        ⟨⟨false,109671⟩,⟨false,110545⟩⟩, ⟨⟨true,12243⟩,⟨true,12098⟩⟩,
        ⟨⟨false,1314⟩,⟨false,1379⟩⟩, ⟨⟨true,175⟩,⟨true,120⟩⟩], [
        ⟨⟨false,5203597360812⟩,⟨false,5209864256565⟩⟩,
        ⟨⟨true,570128563682⟩,⟨true,569007683486⟩⟩,
        ⟨⟨false,62304269936⟩,⟨false,62475360156⟩⟩, ⟨⟨true,6855332544⟩,⟨true,6831198332⟩⟩,
        ⟨⟨false,749978297⟩,⟨false,753226237⟩⟩, ⟨⟨true,82869003⟩,⟨true,82445255⟩⟩,
        ⟨⟨false,9074838⟩,⟨false,9128955⟩⟩, ⟨⟨true,1006953⟩,⟨true,1000122⟩⟩,
        ⟨⟨false,110345⟩,⟨false,111225⟩⟩, ⟨⟨true,12320⟩,⟨true,12170⟩⟩,
        ⟨⟨false,1325⟩,⟨false,1387⟩⟩, ⟨⟨true,177⟩,⟨true,123⟩⟩, ⟨⟨true,10⟩,⟨false,43⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8503469953203⟩,⟨false,8513220643332⟩⟩, [
        ⟨⟨false,8457371788616⟩,⟨false,8467133387123⟩⟩,
        ⟨⟨true,880287300393⟩,⟨true,878575143165⟩⟩,
        ⟨⟨false,91803433927⟩,⟨false,92055948540⟩⟩, ⟨⟨true,9680855991⟩,⟨true,9646516351⟩⟩,
        ⟨⟨false,1019058573⟩,⟨false,1023518608⟩⟩, ⟨⟨true,108761948⟩,⟨true,108199115⟩⟩,
        ⟨⟨false,11542993⟩,⟨false,11612716⟩⟩, ⟨⟨true,1245516⟩,⟨true,1236941⟩⟩,
        ⟨⟨false,133077⟩,⟨false,134176⟩⟩, ⟨⟨true,14550⟩,⟨true,14335⟩⟩,
        ⟨⟨false,1507⟩,⟨false,1627⟩⟩, ⟨⟨true,221⟩,⟨true,115⟩⟩], [
        ⟨⟨false,8503469953203⟩,⟨false,8513220643332⟩⟩,
        ⟨⟨true,885134122814⟩,⟨true,883419165511⟩⟩,
        ⟨⟨false,92315169152⟩,⟨false,92568399974⟩⟩, ⟨⟨true,9735312113⟩,⟨true,9700851403⟩⟩,
        ⟨⟨false,1024855338⟩,⟨false,1029333131⟩⟩, ⟨⟨true,109385579⟩,⟨true,108820318⟩⟩,
        ⟨⟨false,11609840⟩,⟨false,11679886⟩⟩, ⟨⟨true,1252779⟩,⟨true,1244161⟩⟩,
        ⟨⟨false,133862⟩,⟨false,134967⟩⟩, ⟨⟨true,14639⟩,⟨true,14419⟩⟩,
        ⟨⟨false,1518⟩,⟨false,1636⟩⟩, ⟨⟨true,224⟩,⟨true,118⟩⟩, ⟨⟨true,26⟩,⟨false,75⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10578367508438⟩,⟨false,10590000550885⟩⟩, [
        ⟨⟨false,10525423346542⟩,⟨false,10537072104399⟩⟩,
        ⟨⟨true,1048372149326⟩,⟨true,1046351197107⟩⟩,
        ⟨⟨false,105448805770⟩,⟨false,105739350379⟩⟩,
        ⟨⟨true,10797557057⟩,⟨true,10759042889⟩⟩, ⟨⟨false,1109983928⟩,⟨false,1114874655⟩⟩,
        ⟨⟨true,116253533⟩,⟨true,115647909⟩⟩, ⟨⟨false,12154608⟩,⟨false,12228503⟩⟩,
        ⟨⟨true,1296260⟩,⟨true,1287260⟩⟩, ⟨⟨false,137205⟩,⟨false,138388⟩⟩,
        ⟨⟨true,14920⟩,⟨true,14655⟩⟩, ⟨⟨false,1511⟩,⟨false,1680⟩⟩, ⟨⟨true,253⟩,⟨true,99⟩⟩], [
        ⟨⟨false,10578367508438⟩,⟨false,10590000550885⟩⟩,
        ⟨⟨true,1053777285866⟩,⟨true,1051753387133⟩⟩,
        ⟨⟨false,106006159643⟩,⟨false,106297477256⟩⟩,
        ⟨⟨true,10855758784⟩,⟨true,10817115153⟩⟩, ⟨⟨false,1116087558⟩,⟨false,1120997052⟩⟩,
        ⟨⟨true,116902528⟩,⟨true,116294365⟩⟩, ⟨⟨false,12223540⟩,⟨false,12297768⟩⟩,
        ⟨⟨true,1303696⟩,⟨true,1294651⟩⟩, ⟨⟨false,138005⟩,⟨false,139192⟩⟩,
        ⟨⟨true,15011⟩,⟨true,14739⟩⟩, ⟨⟨false,1522⟩,⟨false,1689⟩⟩, ⟨⟨true,256⟩,⟨true,102⟩⟩,
        ⟨⟨true,42⟩,⟨false,107⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11871973874667⟩,⟨false,11884588426129⟩⟩, [
        ⟨⟨false,11816121948498⟩,⟨false,11828755316403⟩⟩,
        ⟨⟨true,1134871543779⟩,⟨true,1132692501199⟩⟩,
        ⟨⟨false,111246130049⟩,⟨false,111553634257⟩⟩,
        ⟨⟨true,11189814384⟩,⟨true,11149719347⟩⟩, ⟨⟨false,1136404789⟩,⟨false,1141432787⟩⟩,
        ⟨⟨true,118057936⟩,⟨true,117440861⟩⟩, ⟨⟨false,12276673⟩,⟨false,12351522⟩⟩,
        ⟨⟨true,1304691⟩,⟨true,1295579⟩⟩, ⟨⟨false,137753⟩,⟨false,138990⟩⟩,
        ⟨⟨true,14983⟩,⟨true,14669⟩⟩, ⟨⟨false,1495⟩,⟨false,1712⟩⟩, ⟨⟨true,285⟩,⟨true,83⟩⟩], [
        ⟨⟨false,11871973874667⟩,⟨false,11884588426129⟩⟩,
        ⟨⟨true,1140472643903⟩,⟨true,1138290643893⟩⟩,
        ⟨⟨false,111816735989⟩,⟨false,112125029152⟩⟩,
        ⟨⟨true,11248917566⟩,⟨true,11208690924⟩⟩, ⟨⟨false,1142569651⟩,⟨false,1147616639⟩⟩,
        ⟨⟨true,118711131⟩,⟨true,118091499⟩⟩, ⟨⟨false,12345888⟩,⟨false,12421076⟩⟩,
        ⟨⟨true,1312149⟩,⟨true,1302988⟩⟩, ⟨⟨false,138553⟩,⟨false,139795⟩⟩,
        ⟨⟨true,15075⟩,⟨true,14753⟩⟩, ⟨⟨false,1506⟩,⟨false,1721⟩⟩, ⟨⟨true,288⟩,⟨true,86⟩⟩,
        ⟨⟨true,58⟩,⟨false,139⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12671649073027⟩,⟨false,12684751701542⟩⟩, [
        ⟨⟨false,12614683057183⟩,⟨false,12627806222825⟩⟩,
        ⟨⟨true,1176940414960⟩,⟨true,1174681625047⟩⟩,
        ⟨⟨false,113467421103⟩,⟨false,113782089470⟩⟩,
        ⟨⟨true,11308560906⟩,⟨true,11267923086⟩⟩, ⟨⟨false,1142730600⟩,⟨false,1147796582⟩⟩,
        ⟨⟨true,118400861⟩,⟨true,117781220⟩⟩, ⟨⟨false,12295066⟩,⟨false,12370113⟩⟩,
        ⟨⟨true,1305725⟩,⟨true,1296557⟩⟩, ⟨⟨false,137782⟩,⟨false,139069⟩⟩,
        ⟨⟨true,15015⟩,⟨true,14653⟩⟩, ⟨⟨false,1479⟩,⟨false,1744⟩⟩, ⟨⟨true,317⟩,⟨true,67⟩⟩], [
        ⟨⟨false,12671649073027⟩,⟨false,12684751701542⟩⟩,
        ⟨⟨true,1182600790180⟩,⟨true,1180339052985⟩⟩,
        ⟨⟨false,114041199779⟩,⟨false,114356661036⟩⟩,
        ⟨⟨true,11367835265⟩,⟨true,11327065375⟩⟩, ⟨⟨false,1148904694⟩,⟨false,1153989706⟩⟩,
        ⟨⟨true,119054558⟩,⟨true,118432359⟩⟩, ⟨⟨false,12364307⟩,⟨false,12439693⟩⟩,
        ⟨⟨true,1313185⟩,⟨true,1303966⟩⟩, ⟨⟨false,138582⟩,⟨false,139874⟩⟩,
        ⟨⟨true,15107⟩,⟨true,14737⟩⟩, ⟨⟨false,1490⟩,⟨false,1753⟩⟩, ⟨⟨true,320⟩,⟨true,70⟩⟩,
        ⟨⟨true,74⟩,⟨false,171⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13161801441579⟩,⟨false,13175130529815⟩⟩, [
        ⟨⟨false,13104472910892⟩,⟨false,13117823353602⟩⟩,
        ⟨⟨true,1195683314944⟩,⟨true,1193384629179⟩⟩,
        ⟨⟨false,114189956387⟩,⟨false,114507420612⟩⟩,
        ⟨⟨true,11336942977⟩,⟨true,11296145009⟩⟩, ⟨⟨false,1143844337⟩,⟨false,1148918754⟩⟩,
        ⟨⟨true,118445673⟩,⟨true,117825578⟩⟩, ⟨⟨false,12296827⟩,⟨false,12371939⟩⟩,
        ⟨⟨true,1305822⟩,⟨true,1296605⟩⟩, ⟨⟨false,137766⟩,⟨false,139101⟩⟩,
        ⟨⟨true,15047⟩,⟨true,14637⟩⟩, ⟨⟨false,1463⟩,⟨false,1776⟩⟩, ⟨⟨true,349⟩,⟨true,51⟩⟩], [
        ⟨⟨false,13161801441579⟩,⟨false,13175130529815⟩⟩,
        ⟨⟨true,1201357843698⟩,⟨true,1199056216648⟩⟩,
        ⟨⟨false,114764293851⟩,⟨false,115082551785⟩⟩,
        ⟨⟨true,11396239675⟩,⟨true,11355309561⟩⟩, ⟨⟨false,1150019326⟩,⟨false,1155112776⟩⟩,
        ⟨⟨true,119099406⟩,⟨true,118476753⟩⟩, ⟨⟨false,12366069⟩,⟨false,12441520⟩⟩,
        ⟨⟨true,1313282⟩,⟨true,1304014⟩⟩, ⟨⟨false,138566⟩,⟨false,139906⟩⟩,
        ⟨⟨true,15139⟩,⟨true,14721⟩⟩, ⟨⟨false,1474⟩,⟨false,1785⟩⟩, ⟨⟨true,352⟩,⟨true,54⟩⟩,
        ⟨⟨true,90⟩,⟨false,203⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13459690519234⟩,⟨false,13473113074148⟩⟩, [
        ⟨⟨false,13402275313950⟩,⟨false,13415719532102⟩⟩,
        ⟨⟨true,1202764167966⟩,⟨true,1200445443876⟩⟩,
        ⟨⟨false,114362495959⟩,⟨false,114680906179⟩⟩,
        ⟨⟨true,11341309011⟩,⟨true,11300475284⟩⟩, ⟨⟨false,1143955533⟩,⟨false,1149031221⟩⟩,
        ⟨⟨true,118448644⟩,⟨true,117828470⟩⟩, ⟨⟨false,12296881⟩,⟨false,12372041⟩⟩,
        ⟨⟨true,1305854⟩,⟨true,1296589⟩⟩, ⟨⟨false,137750⟩,⟨false,139133⟩⟩,
        ⟨⟨true,15079⟩,⟨true,14621⟩⟩, ⟨⟨false,1447⟩,⟨false,1808⟩⟩, ⟨⟨true,381⟩,⟨true,35⟩⟩], [
        ⟨⟨false,13459690519234⟩,⟨false,13473113074148⟩⟩,
        ⟨⟨true,1208440870437⟩,⟨true,1206119206496⟩⟩,
        ⟨⟨false,114936889281⟩,⟨false,115256093342⟩⟩,
        ⟨⟨true,11400607179⟩,⟨true,11359641300⟩⟩, ⟨⟨false,1150130558⟩,⟨false,1155225282⟩⟩,
        ⟨⟨true,119102378⟩,⟨true,118479646⟩⟩, ⟨⟨false,12366123⟩,⟨false,12441622⟩⟩,
        ⟨⟨true,1313314⟩,⟨true,1303998⟩⟩, ⟨⟨false,138550⟩,⟨false,139938⟩⟩,
        ⟨⟨true,15171⟩,⟨true,14705⟩⟩, ⟨⟨false,1458⟩,⟨false,1817⟩⟩, ⟨⟨true,384⟩,⟨true,38⟩⟩,
        ⟨⟨true,106⟩,⟨false,235⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13639198618336⟩,⟨false,13652650895694⟩⟩, [
        ⟨⟨false,13581774245574⟩,⟨false,13595248249458⟩⟩,
        ⟨⟨true,1204417464327⟩,⟨true,1202088439012⟩⟩,
        ⟨⟨false,114380659385⟩,⟨false,114699284711⟩⟩,
        ⟨⟨true,11341534008⟩,⟨true,11300696348⟩⟩, ⟨⟨false,1143958357⟩,⟨false,1149034151⟩⟩,
        ⟨⟨true,118448710⟩,⟨true,117828488⟩⟩, ⟨⟨false,12296865⟩,⟨false,12372073⟩⟩,
        ⟨⟨true,1305886⟩,⟨true,1296573⟩⟩, ⟨⟨false,137734⟩,⟨false,139165⟩⟩,
        ⟨⟨true,15111⟩,⟨true,14605⟩⟩, ⟨⟨false,1431⟩,⟨false,1840⟩⟩, ⟨⟨true,413⟩,⟨true,19⟩⟩], [
        ⟨⟨false,13639198618336⟩,⟨false,13652650895694⟩⟩,
        ⟨⟨true,1210094278319⟩,⟨true,1207762313148⟩⟩,
        ⟨⟨false,114955054139⟩,⟨false,115274473321⟩⟩,
        ⟨⟨true,11400832197⟩,⟨true,11359862383⟩⟩, ⟨⟨false,1150133382⟩,⟨false,1155228213⟩⟩,
        ⟨⟨true,119102444⟩,⟨true,118479664⟩⟩, ⟨⟨false,12366107⟩,⟨false,12441654⟩⟩,
        ⟨⟨true,1313346⟩,⟨true,1303982⟩⟩, ⟨⟨false,138534⟩,⟨false,139970⟩⟩,
        ⟨⟨true,15203⟩,⟨true,14689⟩⟩, ⟨⟨false,1442⟩,⟨false,1849⟩⟩, ⟨⟨true,416⟩,⟨true,22⟩⟩,
        ⟨⟨true,122⟩,⟨false,267⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13746446660124⟩,⟨false,13759915695752⟩⟩, [
        ⟨⟨false,13689019729488⟩,⟨false,13702510517747⟩⟩,
        ⟨⟨true,1203835121334⟩,⟨true,1201500137357⟩⟩,
        ⟨⟨false,114385712625⟩,⟨false,114704410531⟩⟩,
        ⟨⟨true,11341484614⟩,⟨true,11300645909⟩⟩, ⟨⟨false,1143958856⟩,⟨false,1149034709⟩⟩,
        ⟨⟨true,118448725⟩,⟨true,117828455⟩⟩, ⟨⟨false,12296849⟩,⟨false,12372105⟩⟩,
        ⟨⟨true,1305903⟩,⟨true,1296542⟩⟩, ⟨⟨false,137718⟩,⟨false,139197⟩⟩,
        ⟨⟨true,15128⟩,⟨true,14574⟩⟩, ⟨⟨false,1415⟩,⟨false,1872⟩⟩, ⟨⟨true,430⟩,⟨false,12⟩⟩], [
        ⟨⟨false,13746446660124⟩,⟨false,13759915695752⟩⟩,
        ⟨⟨true,1209511910251⟩,⟨true,1207173986650⟩⟩,
        ⟨⟨false,114960107644⟩,⟨false,115279599404⟩⟩,
        ⟨⟨true,11400782800⟩,⟨true,11359811941⟩⟩, ⟨⟨false,1150133881⟩,⟨false,1155228771⟩⟩,
        ⟨⟨true,119102459⟩,⟨true,118479631⟩⟩, ⟨⟨false,12366091⟩,⟨false,12441686⟩⟩,
        ⟨⟨true,1313363⟩,⟨true,1303951⟩⟩, ⟨⟨false,138518⟩,⟨false,140002⟩⟩,
        ⟨⟨true,15220⟩,⟨true,14658⟩⟩, ⟨⟨false,1426⟩,⟨false,1881⟩⟩, ⟨⟨true,433⟩,⟨false,9⟩⟩,
        ⟨⟨true,138⟩,⟨false,299⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13809974533950⟩,⟨false,13823463548229⟩⟩, [
        ⟨⟨false,13752534071816⟩,⟨false,13766044906763⟩⟩,
        ⟨⟨true,1202555479050⟩,⟨true,1200216516732⟩⟩,
        ⟨⟨false,114412629464⟩,⟨false,114731476931⟩⟩,
        ⟨⟨true,11340895826⟩,⟨true,11300052252⟩⟩, ⟨⟨false,1143972168⟩,⟨false,1149048205⟩⟩,
        ⟨⟨true,118448439⟩,⟨true,117828115⟩⟩, ⟨⟨false,12296835⟩,⟨false,12372139⟩⟩,
        ⟨⟨true,1305919⟩,⟨true,1296510⟩⟩, ⟨⟨false,137702⟩,⟨false,139229⟩⟩,
        ⟨⟨true,15144⟩,⟨true,14542⟩⟩, ⟨⟨false,1399⟩,⟨false,1904⟩⟩, ⟨⟨true,446⟩,⟨false,44⟩⟩], [
        ⟨⟨false,13809974533950⟩,⟨false,13823463548229⟩⟩,
        ⟨⟨true,1208231971931⟩,⟨true,1205890070767⟩⟩,
        ⟨⟨false,114987031188⟩,⟨false,115306672507⟩⟩,
        ⟨⟨true,11400193857⟩,⟨true,11359218126⟩⟩, ⟨⟨false,1150147201⟩,⟨false,1155242271⟩⟩,
        ⟨⟨true,119102173⟩,⟨true,118479291⟩⟩, ⟨⟨false,12366077⟩,⟨false,12441720⟩⟩,
        ⟨⟨true,1313379⟩,⟨true,1303919⟩⟩, ⟨⟨false,138502⟩,⟨false,140034⟩⟩,
        ⟨⟨true,15236⟩,⟨true,14626⟩⟩, ⟨⟨false,1410⟩,⟨false,1913⟩⟩, ⟨⟨true,449⟩,⟨false,41⟩⟩,
        ⟨⟨true,154⟩,⟨false,331⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13847286170949⟩,⟨false,13860792990161⟩⟩, [
        ⟨⟨false,13789822521286⟩,⟨false,13803351230708⟩⟩,
        ⟨⟨true,1201252481442⟩,⟨true,1198910746136⟩⟩,
        ⟨⟨false,114458831830⟩,⟨false,114777855237⟩⟩,
        ⟨⟨true,11339233825⟩,⟨true,11298381286⟩⟩, ⟨⟨false,1144032766⟩,⟨false,1149109268⟩⟩,
        ⟨⟨true,118446221⟩,⟨true,117825834⟩⟩, ⟨⟨false,12296893⟩,⟨false,12372247⟩⟩,
        ⟨⟨true,1305935⟩,⟨true,1296478⟩⟩, ⟨⟨false,137686⟩,⟨false,139261⟩⟩,
        ⟨⟨true,15160⟩,⟨true,14510⟩⟩, ⟨⟨false,1383⟩,⟨false,1936⟩⟩, ⟨⟨true,462⟩,⟨false,76⟩⟩], [
        ⟨⟨false,13847286170949⟩,⟨false,13860792990161⟩⟩,
        ⟨⟨true,1206928140282⟩,⟨true,1204583467174⟩⟩,
        ⟨⟨false,115033263974⟩,⟨false,115353081243⟩⟩,
        ⟨⟨true,11398530732⟩,⟨true,11357546035⟩⟩, ⟨⟨false,1150207839⟩,⟨false,1155303374⟩⟩,
        ⟨⟨true,119099954⟩,⟨true,118477008⟩⟩, ⟨⟨false,12366135⟩,⟨false,12441828⟩⟩,
        ⟨⟨true,1313395⟩,⟨true,1303887⟩⟩, ⟨⟨false,138486⟩,⟨false,140066⟩⟩,
        ⟨⟨true,15252⟩,⟨true,14594⟩⟩, ⟨⟨false,1394⟩,⟨false,1945⟩⟩, ⟨⟨true,465⟩,⟨false,73⟩⟩,
        ⟨⟨true,170⟩,⟨false,363⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13869014649583⟩,⟨false,13882535470317⟩⟩, [
        ⟨⟨false,13811523786805⟩,⟨false,13825066552076⟩⟩,
        ⟨⟨true,1200171352310⟩,⟨true,1197827642017⟩⟩,
        ⟨⟨false,114513083995⟩,⟨false,114832276923⟩⟩,
        ⟨⟨true,11336491472⟩,⟨true,11295626950⟩⟩, ⟨⟨false,1144172365⟩,⟨false,1149249685⟩⟩,
        ⟨⟨true,118439086⟩,⟨true,117818603⟩⟩, ⟨⟨false,12297238⟩,⟨false,12372642⟩⟩,
        ⟨⟨true,1305941⟩,⟨true,1296435⟩⟩, ⟨⟨false,137670⟩,⟨false,139293⟩⟩,
        ⟨⟨true,15176⟩,⟨true,14478⟩⟩, ⟨⟨false,1367⟩,⟨false,1968⟩⟩, ⟨⟨true,478⟩,⟨false,108⟩⟩], [
        ⟨⟨false,13869014649583⟩,⟨false,13882535470317⟩⟩,
        ⟨⟨true,1205845635635⟩,⟨true,1203498988441⟩⟩,
        ⟨⟨false,115087586171⟩,⟨false,115407572997⟩⟩,
        ⟨⟨true,11395784787⟩,⟨true,11354788105⟩⟩, ⟨⟨false,1150347626⟩,⟨false,1155443978⟩⟩,
        ⟨⟨true,119092809⟩,⟨true,118469769⟩⟩, ⟨⟨false,12366480⟩,⟨false,12442224⟩⟩,
        ⟨⟨true,1313401⟩,⟨true,1303844⟩⟩, ⟨⟨false,138470⟩,⟨false,140098⟩⟩,
        ⟨⟨true,15268⟩,⟨true,14562⟩⟩, ⟨⟨false,1378⟩,⟨false,1977⟩⟩, ⟨⟨true,481⟩,⟨false,105⟩⟩,
        ⟨⟨true,186⟩,⟨false,395⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13881561056431⟩,⟨false,13895092115797⟩⟩, [
        ⟨⟨false,13824043734354⟩,⟨false,13837596774083⟩⟩,
        ⟨⟨true,1199360426204⟩,⟨true,1197015281655⟩⟩,
        ⟨⟨false,114565835801⟩,⟨false,114885177293⟩⟩,
        ⟨⟨true,11333044860⟩,⟨true,11292167031⟩⟩, ⟨⟨false,1144398523⟩,⟨false,1149476977⟩⟩,
        ⟨⟨true,118424203⟩,⟨true,117803586⟩⟩, ⟨⟨false,12298201⟩,⟨false,12373658⟩⟩,
        ⟨⟨true,1305900⟩,⟨true,1296346⟩⟩, ⟨⟨false,137654⟩,⟨false,139325⟩⟩,
        ⟨⟨true,15192⟩,⟨true,14446⟩⟩, ⟨⟨false,1351⟩,⟨false,2000⟩⟩, ⟨⟨true,494⟩,⟨false,140⟩⟩], [
        ⟨⟨false,13881561056431⟩,⟨false,13895092115797⟩⟩,
        ⟨⟨true,1205032980734⟩,⟨true,1202684899873⟩⟩,
        ⟨⟨false,115140451422⟩,⟨false,115460586896⟩⟩,
        ⟨⟨true,11392330700⟩,⟨true,11351320695⟩⟩, ⟨⟨false,1150574279⟩,⟨false,1155671767⟩⟩,
        ⟨⟨true,119077892⟩,⟨true,118454719⟩⟩, ⟨⟨false,12367444⟩,⟨false,12443243⟩⟩,
        ⟨⟨true,1313360⟩,⟨true,1303754⟩⟩, ⟨⟨false,138454⟩,⟨false,140130⟩⟩,
        ⟨⟨true,15284⟩,⟨true,14530⟩⟩, ⟨⟨false,1362⟩,⟨false,2009⟩⟩, ⟨⟨true,497⟩,⟨false,137⟩⟩,
        ⟨⟨true,202⟩,⟨false,427⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13888744198301⟩,⟨false,13902282384942⟩⟩, [
        ⟨⟨false,13831203934758⟩,⟨false,13844764121875⟩⟩,
        ⟨⟨true,1198789047449⟩,⟨true,1196442865413⟩⟩,
        ⟨⟨false,114611563191⟩,⟨false,114931027400⟩⟩,
        ⟨⟨true,11329374697⟩,⟨true,11288483661⟩⟩, ⟨⟨false,1144693947⟩,⟨false,1149773757⟩⟩,
        ⟨⟨true,118400375⟩,⟨true,117779583⟩⟩, ⟨⟨false,12300106⟩,⟨false,12375625⟩⟩,
        ⟨⟨true,1305768⟩,⟨true,1296165⟩⟩, ⟨⟨false,137642⟩,⟨false,139361⟩⟩,
        ⟨⟨true,15208⟩,⟨true,14414⟩⟩, ⟨⟨false,1335⟩,⟨false,2032⟩⟩, ⟨⟨true,510⟩,⟨false,172⟩⟩], [
        ⟨⟨false,13888744198301⟩,⟨false,13902282384942⟩⟩,
        ⟨⟨true,1204459760592⟩,⟨true,1202110642275⟩⟩,
        ⟨⟨false,115186327036⟩,⟨false,115506585363⟩⟩,
        ⟨⟨true,11388648567⟩,⟨true,11347625336⟩⟩, ⟨⟨false,1150870670⟩,⟨false,1155969514⟩⟩,
        ⟨⟨true,119053986⟩,⟨true,118430639⟩⟩, ⟨⟨false,12369359⟩,⟨false,12445215⟩⟩,
        ⟨⟨true,1313227⟩,⟨true,1303572⟩⟩, ⟨⟨false,138442⟩,⟨false,140166⟩⟩,
        ⟨⟨true,15300⟩,⟨true,14498⟩⟩, ⟨⟨false,1346⟩,⟨false,2041⟩⟩, ⟨⟨true,513⟩,⟨false,169⟩⟩,
        ⟨⟨true,218⟩,⟨false,459⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13892821891531⟩,⟨false,13906364860795⟩⟩, [
        ⟨⟨false,13835263238773⟩,⟨false,13848828217568⟩⟩,
        ⟨⟨true,1198403803087⟩,⟨true,1196056884720⟩⟩,
        ⟨⟨false,114648200191⟩,⟨false,114967761888⟩⟩,
        ⟨⟨true,11325883340⟩,⟨true,11284980158⟩⟩, ⟨⟨false,1145027345⟩,⟨false,1150108607⟩⟩,
        ⟨⟨true,118368492⟩,⟨true,117747493⟩⟩, ⟨⟨false,12303142⟩,⟨false,12378727⟩⟩,
        ⟨⟨true,1305498⟩,⟨true,1295845⟩⟩, ⟨⟨false,137647⟩,⟨false,139414⟩⟩,
        ⟨⟨true,15224⟩,⟨true,14382⟩⟩, ⟨⟨false,1319⟩,⟨false,2064⟩⟩, ⟨⟨true,526⟩,⟨false,204⟩⟩], [
        ⟨⟨false,13892821891531⟩,⟨false,13906364860795⟩⟩,
        ⟨⟨true,1204072763749⟩,⟨true,1201722908628⟩⟩,
        ⟨⟨false,115223131390⟩,⟨false,115543487390⟩⟩,
        ⟨⟨true,11385141194⟩,⟨true,11344105789⟩⟩, ⟨⟨false,1151205601⟩,⟨false,1156305904⟩⟩,
        ⟨⟨true,119021957⟩,⟨true,118398399⟩⟩, ⟨⟨false,12372410⟩,⟨false,12448331⟩⟩,
        ⟨⟨true,1312956⟩,⟨true,1303250⟩⟩, ⟨⟨false,138447⟩,⟨false,140219⟩⟩,
        ⟨⟨true,15316⟩,⟨true,14466⟩⟩, ⟨⟨false,1330⟩,⟨false,2073⟩⟩, ⟨⟨true,529⟩,⟨false,201⟩⟩,
        ⟨⟨true,234⟩,⟨false,491⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13895117087030⟩,⟨false,13908663173217⟩⟩, [
        ⟨⟨false,13837544527439⟩,⟨false,13851112625393⟩⟩,
        ⟨⟨true,1198152668942⟩,⟨true,1195805239200⟩⟩,
        ⟨⟨false,114675889113⟩,⟨false,114995526086⟩⟩,
        ⟨⟨true,11322825767⟩,⟨true,11281912052⟩⟩, ⟨⟨false,1145365495⟩,⟨false,1150448199⟩⟩,
        ⟨⟨true,118331056⟩,⟨true,117709828⟩⟩, ⟨⟨false,12307275⟩,⟨false,12382929⟩⟩,
        ⟨⟨true,1305060⟩,⟨true,1295357⟩⟩, ⟨⟨false,137674⟩,⟨false,139489⟩⟩,
        ⟨⟨true,15240⟩,⟨true,14350⟩⟩, ⟨⟨false,1303⟩,⟨false,2096⟩⟩, ⟨⟨true,542⟩,⟨false,236⟩⟩], [
        ⟨⟨false,13895117087030⟩,⟨false,13908663173217⟩⟩,
        ⟨⟨true,1203820093885⟩,⟨true,1201469726583⟩⟩,
        ⟨⟨false,115250990162⟩,⟨false,115571421651⟩⟩,
        ⟨⟨true,11382064805⟩,⟨true,11341018832⟩⟩, ⟨⟨false,1151545836⟩,⟨false,1156647591⟩⟩,
        ⟨⟨true,118984289⟩,⟨true,118360502⟩⟩, ⟨⟨false,12376566⟩,⟨false,12452560⟩⟩,
        ⟨⟨true,1312516⟩,⟨true,1302758⟩⟩, ⟨⟨false,138474⟩,⟨false,140294⟩⟩,
        ⟨⟨true,15332⟩,⟨true,14434⟩⟩, ⟨⟨false,1314⟩,⟨false,2105⟩⟩, ⟨⟨true,545⟩,⟨false,233⟩⟩,
        ⟨⟨true,250⟩,⟨false,523⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,382865656100⟩,⟨false,392682724206⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,382865656100⟩,⟨false,392682724206⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z75B1
