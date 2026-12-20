import Discharge.CalEarly.P3Z52D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z52B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z52D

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

private def midA : Iv := ⟨⟨false,22548353980485⟩,⟨false,22550391075949⟩⟩
private def halfA : Iv := ⟨⟨false,4010861459715⟩,⟨false,4010924541052⟩⟩
private def midB : Iv := ⟨⟨false,30665635334308⟩,⟨false,30666685422709⟩⟩
private def halfB : Iv := ⟨⟨false,4105369805707⟩,⟨false,4106419894108⟩⟩
private def midDiff : Iv := ⟨⟨true,8117281353826⟩,⟨true,8116294346757⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137177820023⟩,⟨true,4137125344404⟩⟩,
    ⟨⟨false,131986196583⟩,⟨false,131987115895⟩⟩, ⟨⟨false,1173663092⟩,⟨false,1173753863⟩⟩,
    ⟨⟨true,13620667⟩,⟨true,13620548⟩⟩, ⟨⟨true,1042010⟩,⟨true,1041918⟩⟩,
    ⟨⟨false,10943⟩,⟨false,10947⟩⟩, ⟨⟨false,1349⟩,⟨false,1352⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137125090503⟩,⟨false,4137178109822⟩⟩,
    ⟨⟨false,130486420858⟩,⟨false,130522403784⟩⟩, ⟨⟨false,1431109596⟩,⟨false,1431775428⟩⟩,
    ⟨⟨true,11968832⟩,⟨true,11956590⟩⟩, ⟨⟨true,1261185⟩,⟨true,1259953⟩⟩,
    ⟨⟨false,5007⟩,⟨false,5027⟩⟩, ⟨⟨false,1898⟩,⟨false,1906⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1804908047152⟩,⟨false,1805499920694⟩⟩, [
        ⟨⟨false,1793579267962⟩,⟨false,1794176498310⟩⟩,
        ⟨⟨true,201204122714⟩,⟨true,201044639548⟩⟩,
        ⟨⟨false,22566345042⟩,⟨false,22594863407⟩⟩, ⟨⟨true,2540848750⟩,⟨true,2536423851⟩⟩,
        ⟨⟨false,285475248⟩,⟨false,286113511⟩⟩, ⟨⟨true,32261303⟩,⟨true,32173200⟩⟩,
        ⟨⟨false,3630699⟩,⟨false,3642531⟩⟩, ⟨⟨true,411817⟩,⟨true,410240⟩⟩,
        ⟨⟨false,46399⟩,⟨false,46632⟩⟩, ⟨⟨true,5307⟩,⟨true,5234⟩⟩,
        ⟨⟨false,574⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1804908047152⟩,⟨false,1805499920694⟩⟩,
        ⟨⟨true,202477481448⟩,⟨true,202317987770⟩⟩,
        ⟨⟨false,22709661910⟩,⟨false,22738251864⟩⟩, ⟨⟨true,2557016939⟩,⟨true,2552575870⟩⟩,
        ⟨⟨false,287298000⟩,⟨false,287939024⟩⟩, ⟨⟨true,32467684⟩,⟨true,32379163⟩⟩,
        ⟨⟨false,3654003⟩,⟨false,3665896⟩⟩, ⟨⟨true,414466⟩,⟨true,412878⟩⟩,
        ⟨⟨false,46701⟩,⟨false,46932⟩⟩, ⟨⟨true,5341⟩,⟨true,5269⟩⟩,
        ⟨⟨false,576⟩,⟨false,626⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3121307990069⟩,⟨false,3122281610815⟩⟩, [
        ⟨⟨false,3103709855107⟩,⟨false,3104692741318⟩⟩,
        ⟨⟨true,329143919860⟩,⟨true,328879271134⟩⟩,
        ⟨⟨false,35062525361⟩,⟨false,35108092318⟩⟩, ⟨⟨true,3766947398⟩,⟨true,3760173613⟩⟩,
        ⟨⟨false,405531466⟩,⟨false,406468467⟩⟩, ⟨⟨true,44096466⟩,⟨true,43972102⟩⟩,
        ⟨⟨false,4792272⟩,⟨false,4808394⟩⟩, ⟨⟨true,526873⟩,⟨true,524774⟩⟩,
        ⟨⟨false,57694⟩,⟨false,58023⟩⟩, ⟨⟨true,6457⟩,⟨true,6330⟩⟩,
        ⟨⟨false,662⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3121307990069⟩,⟨false,3122281610815⟩⟩,
        ⟨⟨true,331031199255⟩,⟨true,330766581477⟩⟩,
        ⟨⟨false,35266075578⟩,⟨false,35311744338⟩⟩, ⟨⟨true,3789041681⟩,⟨true,3782245309⟩⟩,
        ⟨⟨false,407937006⟩,⟨false,408877749⟩⟩, ⟨⟨true,44360451⟩,⟨true,44235540⟩⟩,
        ⟨⟨false,4821251⟩,⟨false,4837458⟩⟩, ⟨⟨true,530090⟩,⟨true,527973⟩⟩,
        ⟨⟨false,58051⟩,⟨false,58382⟩⟩, ⟨⟨true,6498⟩,⟨true,6371⟩⟩,
        ⟨⟨false,665⟩,⟨false,763⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4073470562582⟩,⟨false,4074684232043⟩⟩, [
        ⟨⟨false,4052587153657⟩,⟨false,4053812760904⟩⟩,
        ⟨⟨true,407957360056⟩,⟨true,407623682512⟩⟩,
        ⟨⟨false,41613984652⟩,⟨false,41669480679⟩⟩, ⟨⟨true,4314584126⟩,⟨true,4306623009⟩⟩,
        ⟨⟨false,451223165⟩,⟨false,452290344⟩⟩, ⟨⟨true,47939883⟩,⟨true,47801918⟩⟩,
        ⟨⟨false,5114030⟩,⟨false,5131556⟩⟩, ⟨⟨true,554121⟩,⟨true,551856⟩⟩,
        ⟨⟨false,59959⟩,⟨false,60347⟩⟩, ⟨⟨true,6677⟩,⟨true,6499⟩⟩,
        ⟨⟨false,654⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4073470562582⟩,⟨false,4074684232043⟩⟩,
        ⟨⟨true,410118619862⟩,⟨true,409785015536⟩⟩,
        ⟨⟨false,41840447613⟩,⟨false,41896057417⟩⟩, ⟨⟨true,4338601283⟩,⟨true,4330615242⟩⟩,
        ⟨⟨false,453790066⟩,⟨false,454861302⟩⟩, ⟨⟨true,48217492⟩,⟨true,48078948⟩⟩,
        ⟨⟨false,5144158⟩,⟨false,5161772⟩⟩, ⟨⟨true,557439⟩,⟨true,555153⟩⟩,
        ⟨⟨false,60322⟩,⟨false,60714⟩⟩, ⟨⟨true,6718⟩,⟨true,6540⟩⟩,
        ⟨⟨false,657⟩,⟨false,804⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4756477059804⟩,⟨false,4757837078163⟩⟩, [
        ⟨⟨false,4733992680804⟩,⟨false,4735366347257⟩⟩,
        ⟨⟨true,454563369128⟩,⟨true,454184459058⟩⟩,
        ⟨⟨false,44807610320⟩,⟨false,44868700268⟩⟩, ⟨⟨true,4535016650⟩,⟨true,4526493108⟩⟩,
        ⟨⟨false,466415663⟩,⟨false,467534382⟩⟩, ⟨⟨true,48997867⟩,⟨true,48855395⟩⟩,
        ⟨⟨false,5187317⟩,⟨false,5205252⟩⟩, ⟨⟨true,559292⟩,⟨true,556952⟩⟩,
        ⟨⟨false,60293⟩,⟨false,60733⟩⟩, ⟨⟨true,6726⟩,⟨true,6500⟩⟩,
        ⟨⟨false,638⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4756477059804⟩,⟨false,4757837078163⟩⟩,
        ⟨⟨true,456834822400⟩,⟨true,456456013936⟩⟩,
        ⟨⟨false,45041689397⟩,⟨false,45102897529⟩⟩, ⟨⟨true,4559562693⟩,⟨true,4551013470⟩⟩,
        ⟨⟨false,469019310⟩,⟨false,470142176⟩⟩, ⟨⟨true,49278052⟩,⟨true,49134990⟩⟩,
        ⟨⟨false,5217625⟩,⟨false,5235649⟩⟩, ⟨⟨true,562621⟩,⟨true,560262⟩⟩,
        ⟨⟨false,60657⟩,⟨false,61101⟩⟩, ⟨⟨true,6767⟩,⟨true,6541⟩⟩,
        ⟨⟨false,641⟩,⟨false,836⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5242357079370⟩,⟨false,5243802846325⟩⟩, [
        ⟨⟨false,5219169496510⟩,⟨false,5220629922586⟩⟩,
        ⟨⟨true,480600950502⟩,⟨true,480192380005⟩⟩,
        ⟨⟨false,46210463193⟩,⟨false,46274557955⟩⟩, ⟨⟨true,4611386886⟩,⟨true,4602620961⟩⟩,
        ⟨⟨false,470571008⟩,⟨false,471707485⟩⟩, ⟨⟨true,49227202⟩,⟨true,49083469⟩⟩,
        ⟨⟨false,5199887⟩,⟨false,5217940⟩⟩, ⟨⟨true,560019⟩,⟨true,557626⟩⟩,
        ⟨⟨false,60308⟩,⟨false,60796⟩⟩, ⟨⟨true,6758⟩,⟨true,6484⟩⟩,
        ⟨⟨false,622⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5242357079370⟩,⟨false,5243802846325⟩⟩,
        ⟨⟨true,482910549523⟩,⟨true,482502095318⟩⟩,
        ⟨⟨false,46446625220⟩,⟨false,46510839637⟩⟩, ⟨⟨true,4636047472⟩,⟨true,4627255656⟩⟩,
        ⟨⟨false,473180967⟩,⟨false,474321608⟩⟩, ⟨⟨true,49507735⟩,⟨true,49363412⟩⟩,
        ⟨⟨false,5230213⟩,⟨false,5248355⟩⟩, ⟨⟨true,563350⟩,⟨true,560937⟩⟩,
        ⟨⟨false,60672⟩,⟨false,61164⟩⟩, ⟨⟨true,6799⟩,⟨true,6525⟩⟩,
        ⟨⟨false,625⟩,⟨false,868⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5585143588658⟩,⟨false,5586636912901⟩⟩, [
        ⟨⟨false,5561694191506⟩,⟨false,5563202709819⟩⟩,
        ⟨⟨true,493914186617⟩,⟨true,493486090175⟩⟩,
        ⟨⟨false,46732600088⟩,⟨false,46798190726⟩⟩, ⟨⟨true,4632218874⟩,⟨true,4623363134⟩⟩,
        ⟨⟨false,471403827⟩,⟨false,472545214⟩⟩, ⟨⟨true,49261243⟩,⟨true,49117225⟩⟩,
        ⟨⟨false,5201247⟩,⟨false,5219358⟩⟩, ⟨⟨true,560101⟩,⟨true,557658⟩⟩,
        ⟨⟨false,60292⟩,⟨false,60828⟩⟩, ⟨⟨true,6790⟩,⟨true,6468⟩⟩,
        ⟨⟨false,606⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5585143588658⟩,⟨false,5586636912901⟩⟩,
        ⟨⟨true,496234180563⟩,⟨true,495806206085⟩⟩,
        ⟨⟨false,46969179714⟩,⟨false,47034890428⟩⟩, ⟨⟨true,4656896437⟩,⟨true,4648014764⟩⟩,
        ⟨⟨false,474014480⟩,⟨false,475160032⟩⟩, ⟨⟨true,49541802⟩,⟨true,49397198⟩⟩,
        ⟨⟨false,5231574⟩,⟨false,5249773⟩⟩, ⟨⟨true,563432⟩,⟨true,560969⟩⟩,
        ⟨⟨false,60656⟩,⟨false,61196⟩⟩, ⟨⟨true,6831⟩,⟨true,6509⟩⟩,
        ⟨⟨false,609⟩,⟨false,900⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5824976554345⟩,⟨false,5826494111424⟩⟩, [
        ⟨⟨false,5801455924506⟩,⟨false,5802988907842⟩⟩,
        ⟨⟨true,499669114580⟩,⟨true,499228069778⟩⟩,
        ⟨⟨false,46874488096⟩,⟨false,46940721959⟩⟩, ⟨⟨true,4635849059⟩,⟨true,4626968286⟩⟩,
        ⟨⟨false,471497647⟩,⟨false,472639956⟩⟩, ⟨⟨true,49263786⟩,⟨true,49119697⟩⟩,
        ⟨⟨false,5201290⟩,⟨false,5219450⟩⟩, ⟨⟨true,560133⟩,⟨true,557642⟩⟩,
        ⟨⟨false,60276⟩,⟨false,60860⟩⟩, ⟨⟨true,6822⟩,⟨true,6452⟩⟩,
        ⟨⟨false,590⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5824976554345⟩,⟨false,5826494111424⟩⟩,
        ⟨⟨true,501990917027⟩,⟨true,501549995468⟩⟩,
        ⟨⟨false,47111114826⟩,⟨false,47177468853⟩⟩, ⟨⟨true,4660527879⟩,⟨true,4651621167⟩⟩,
        ⟨⟨false,474108333⟩,⟨false,475254809⟩⟩, ⟨⟨true,49544346⟩,⟨true,49399672⟩⟩,
        ⟨⟨false,5231617⟩,⟨false,5249865⟩⟩, ⟨⟨true,563464⟩,⟨true,560953⟩⟩,
        ⟨⟨false,60640⟩,⟨false,61228⟩⟩, ⟨⟨true,6863⟩,⟨true,6493⟩⟩,
        ⟨⟨false,593⟩,⟨false,932⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5991388503905⟩,⟨false,5992916609930⟩⟩, [
        ⟨⟨false,5967859502072⟩,⟨false,5969403089014⟩⟩,
        ⟨⟨true,501178540347⟩,⟨true,500728819870⟩⟩,
        ⟨⟨false,46891086047⟩,⟨false,46957501394⟩⟩, ⟨⟨true,4636055590⟩,⟨true,4627171471⟩⟩,
        ⟨⟨false,471500263⟩,⟨false,472642668⟩⟩, ⟨⟨true,49263849⟩,⟨true,49119712⟩⟩,
        ⟨⟨false,5201274⟩,⟨false,5219482⟩⟩, ⟨⟨true,560165⟩,⟨true,557626⟩⟩,
        ⟨⟨false,60260⟩,⟨false,60892⟩⟩, ⟨⟨true,6854⟩,⟨true,6436⟩⟩,
        ⟨⟨false,574⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,5991388503905⟩,⟨false,5992916609930⟩⟩,
        ⟨⟨true,503500445233⟩,⟨true,503050847986⟩⟩,
        ⟨⟨false,47127714105⟩,⟨false,47194249624⟩⟩, ⟨⟨true,4660734427⟩,⟨true,4651824368⟩⟩,
        ⟨⟨false,474110949⟩,⟨false,475257521⟩⟩, ⟨⟨true,49544409⟩,⟨true,49399687⟩⟩,
        ⟨⟨false,5231601⟩,⟨false,5249897⟩⟩, ⟨⟨true,563496⟩,⟨true,560937⟩⟩,
        ⟨⟨false,60624⟩,⟨false,61260⟩⟩, ⟨⟨true,6895⟩,⟨true,6477⟩⟩,
        ⟨⟨false,577⟩,⟨false,964⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6105898269824⟩,⟨false,6107433592904⟩⟩, [
        ⟨⟨false,6082366157987⟩,⟨false,6083916989466⟩⟩,
        ⟨⟨true,500499856404⟩,⟨true,500044237456⟩⟩,
        ⟨⟨false,46897238760⟩,⟨false,46963733429⟩⟩, ⟨⟨true,4635992686⟩,⟨true,4627107365⟩⟩,
        ⟨⟨false,471500934⟩,⟨false,472643400⟩⟩, ⟨⟨true,49263862⟩,⟨true,49119677⟩⟩,
        ⟨⟨false,5201258⟩,⟨false,5219514⟩⟩, ⟨⟨true,560182⟩,⟨true,557595⟩⟩,
        ⟨⟨false,60244⟩,⟨false,60924⟩⟩, ⟨⟨true,6871⟩,⟨true,6405⟩⟩,
        ⟨⟨false,558⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6105898269824⟩,⟨false,6107433592904⟩⟩,
        ⟨⟨true,502821729397⟩,⟨true,502366233960⟩⟩,
        ⟨⟨false,47133867166⟩,⟨false,47200482009⟩⟩, ⟨⟨true,4660671519⟩,⟨true,4651760257⟩⟩,
        ⟨⟨false,474111620⟩,⟨false,475258253⟩⟩, ⟨⟨true,49544422⟩,⟨true,49399652⟩⟩,
        ⟨⟨false,5231585⟩,⟨false,5249929⟩⟩, ⟨⟨true,563513⟩,⟨true,560906⟩⟩,
        ⟨⟨false,60608⟩,⟨false,61292⟩⟩, ⟨⟨true,6912⟩,⟨true,6446⟩⟩,
        ⟨⟨false,561⟩,⟨false,996⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6184039784722⟩,⟨false,6185583315621⟩⟩, [
        ⟨⟨false,6160489643323⟩,⟨false,6162048760223⟩⟩,
        ⟨⟨true,498859941666⟩,⟨true,498400247659⟩⟩,
        ⟨⟨false,46933134297⟩,⟨false,46999791312⟩⟩, ⟨⟨true,4635176811⟩,⟨true,4626285820⟩⟩,
        ⟨⟨false,471520088⟩,⟨false,472662762⟩⟩, ⟨⟨true,49263421⟩,⟨true,49119185⟩⟩,
        ⟨⟨false,5201248⟩,⟨false,5219552⟩⟩, ⟨⟨true,560198⟩,⟨true,557563⟩⟩,
        ⟨⟨false,60228⟩,⟨false,60956⟩⟩, ⟨⟨true,6887⟩,⟨true,6373⟩⟩,
        ⟨⟨false,542⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6184039784722⟩,⟨false,6185583315621⟩⟩,
        ⟨⟨true,501181404735⟩,⟨true,500721835267⟩⟩,
        ⟨⟨false,47169772336⟩,⟨false,47236549523⟩⟩, ⟨⟨true,4659855413⟩,⟨true,4650938478⟩⟩,
        ⟨⟨false,474130779⟩,⟨false,475277620⟩⟩, ⟨⟨true,49543981⟩,⟨true,49399160⟩⟩,
        ⟨⟨false,5231575⟩,⟨false,5249967⟩⟩, ⟨⟨true,563529⟩,⟨true,560874⟩⟩,
        ⟨⟨false,60592⟩,⟨false,61324⟩⟩, ⟨⟨true,6928⟩,⟨true,6414⟩⟩,
        ⟨⟨false,545⟩,⟨false,1028⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6236922231508⟩,⟨false,6238473555167⟩⟩, [
        ⟨⟨false,6213337005794⟩,⟨false,6214904005797⟩⟩,
        ⟨⟨true,496951008849⟩,⟨true,496488462132⟩⟩,
        ⟨⟨false,47003090512⟩,⟨false,47069942588⟩⟩, ⟨⟨true,4632576924⟩,⟨true,4623675296⟩⟩,
        ⟨⟨false,471617991⟩,⟨false,472761248⟩⟩, ⟨⟨true,49259711⟩,⟨true,49115401⟩⟩,
        ⟨⟨false,5201369⟩,⟨false,5219721⟩⟩, ⟨⟨true,560214⟩,⟨true,557531⟩⟩,
        ⟨⟨false,60212⟩,⟨false,60988⟩⟩, ⟨⟨true,6903⟩,⟨true,6341⟩⟩,
        ⟨⟨false,526⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6236922231508⟩,⟨false,6238473555167⟩⟩,
        ⟨⟨true,499271168022⟩,⟨true,498808747499⟩⟩,
        ⟨⟨false,47239777673⟩,⟨false,47306749908⟩⟩, ⟨⟨true,4657253654⟩,⟨true,4648326080⟩⟩,
        ⟨⟨false,474228755⟩,⟨false,475376180⟩⟩, ⟨⟨true,49540265⟩,⟨true,49395374⟩⟩,
        ⟨⟨false,5231696⟩,⟨false,5250136⟩⟩, ⟨⟨true,563545⟩,⟨true,560842⟩⟩,
        ⟨⟨false,60576⟩,⟨false,61356⟩⟩, ⟨⟨true,6944⟩,⟨true,6382⟩⟩,
        ⟨⟨false,529⟩,⟨false,1060⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6272414329338⟩,⟨false,6273972396210⟩⟩, [
        ⟨⟨false,6248781972061⟩,⟨false,6250355798701⟩⟩,
        ⟨⟨true,495132068854⟩,⟨true,494667502328⟩⟩,
        ⟨⟨false,47097109035⟩,⟨false,47164154873⟩⟩, ⟨⟨true,4627682190⟩,⟨true,4618766098⟩⟩,
        ⟨⟨false,471874594⟩,⟨false,473018881⟩⟩, ⟨⟨true,49246188⟩,⟨true,49101768⟩⟩,
        ⟨⟨false,5202066⟩,⟨false,5220469⟩⟩, ⟨⟨true,560199⟩,⟨true,557468⟩⟩,
        ⟨⟨false,60196⟩,⟨false,61020⟩⟩, ⟨⟨true,6919⟩,⟨true,6309⟩⟩,
        ⟨⟨false,510⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6272414329338⟩,⟨false,6273972396210⟩⟩,
        ⟨⟨true,497449774395⟩,⟨true,496985335971⟩⟩,
        ⟨⟨false,47333924843⟩,⟨false,47401090846⟩⟩, ⟨⟨true,4652352130⟩,⟨true,4643410083⟩⟩,
        ⟨⟨false,474485718⟩,⟨false,475634172⟩⟩, ⟨⟨true,49526722⟩,⟨true,49381721⟩⟩,
        ⟨⟨false,5232393⟩,⟨false,5250885⟩⟩, ⟨⟨true,563530⟩,⟨true,560779⟩⟩,
        ⟨⟨false,60560⟩,⟨false,61388⟩⟩, ⟨⟨true,6960⟩,⟨true,6350⟩⟩,
        ⟨⟨false,513⟩,⟨false,1092⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6296037718925⟩,⟨false,6297601288485⟩⟩, [
        ⟨⟨false,6272352759306⟩,⟨false,6273932156868⟩⟩,
        ⟨⟨true,493562781880⟩,⟨true,493096772997⟩⟩,
        ⟨⟨false,47202038882⟩,⟨false,47269259772⟩⟩, ⟨⟨true,4620635595⟩,⟨true,4611702706⟩⟩,
        ⟨⟨false,472349829⟩,⟨false,473495614⟩⟩, ⟨⟨true,49214022⟩,⟨true,49069434⟩⟩,
        ⟨⟨false,5204232⟩,⟨false,5222693⟩⟩, ⟨⟨true,560073⟩,⟨true,557293⟩⟩,
        ⟨⟨false,60182⟩,⟨false,61054⟩⟩, ⟨⟨true,6935⟩,⟨true,6277⟩⟩,
        ⟨⟨false,494⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6296037718925⟩,⟨false,6297601288485⟩⟩,
        ⟨⟨true,495876954990⟩,⟨true,495411076015⟩⟩,
        ⟨⟨false,47439092936⟩,⟨false,47506434031⟩⟩, ⟨⟨true,4645289400⟩,⟨true,4636330539⟩⟩,
        ⟨⟨false,474962048⟩,⟨false,476112003⟩⟩, ⟨⟨true,49494481⟩,⟨true,49349312⟩⟩,
        ⟨⟨false,5234562⟩,⟨false,5253112⟩⟩, ⟨⟨true,563403⟩,⟨true,560604⟩⟩,
        ⟨⟨false,60546⟩,⟨false,61422⟩⟩, ⟨⟨true,6976⟩,⟨true,6318⟩⟩,
        ⟨⟨false,497⟩,⟨false,1124⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6311631203210⟩,⟨false,6313199079475⟩⟩, [
        ⟨⟨false,6287893818726⟩,⟨false,6289477574278⟩⟩,
        ⟨⟨true,492289945416⟩,⟨true,491822891241⟩⟩,
        ⟨⟨false,47306584225⟩,⟨false,47373954757⟩⟩, ⟨⟨true,4612023794⟩,⟨true,4603073442⟩⟩,
        ⟨⟨false,473061254⟩,⟨false,474208914⟩⟩, ⟨⟨true,49155103⟩,⟨true,49010280⟩⟩,
        ⟨⟨false,5209106⟩,⟨false,5227631⟩⟩, ⟨⟨true,559687⟩,⟨true,556858⟩⟩,
        ⟨⟨false,60192⟩,⟨false,61112⟩⟩, ⟨⟨true,6951⟩,⟨true,6245⟩⟩,
        ⟨⟨false,478⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6311631203210⟩,⟨false,6313199079475⟩⟩,
        ⟨⟨true,494599800041⟩,⟨true,494132877441⟩⟩,
        ⟨⟨false,47543995030⟩,⟨false,47611485856⟩⟩, ⟨⟨true,4636648038⟩,⟨true,4627671699⟩⟩,
        ⟨⟨false,475675930⟩,⟨false,476827765⟩⟩, ⟨⟨true,49435360⟩,⟨true,49289955⟩⟩,
        ⟨⟨false,5239453⟩,⟨false,5258070⟩⟩, ⟨⟨true,563016⟩,⟨true,560168⟩⟩,
        ⟨⟨false,60556⟩,⟨false,61481⟩⟩, ⟨⟨true,6992⟩,⟨true,6286⟩⟩,
        ⟨⟨false,481⟩,⟨false,1156⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6321839059170⟩,⟨false,6323410199389⟩⟩, [
        ⟨⟨false,6298053332512⟩,⟨false,6299640387987⟩⟩,
        ⟨⟨true,491301547971⟩,⟨true,490833722684⟩⟩,
        ⟨⟨false,47402939950⟩,⟨false,47470433835⟩⟩, ⟨⟨true,4602611003⟩,⟨true,4593643786⟩⟩,
        ⟨⟨false,473982670⟩,⟨false,475132450⟩⟩, ⟨⟨true,49064740⟩,⟨true,48919622⟩⟩,
        ⟨⟨false,5217966⟩,⟨false,5236566⟩⟩, ⟨⟨true,558837⟩,⟨true,555956⟩⟩,
        ⟨⟨false,60254⟩,⟨false,61222⟩⟩, ⟨⟨true,6967⟩,⟨true,6213⟩⟩,
        ⟨⟨false,462⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6321839059170⟩,⟨false,6323410199389⟩⟩,
        ⟨⟨true,493606680046⟩,⟨true,493138987552⟩⟩,
        ⟨⟨false,47640813044⟩,⟨false,47708427348⟩⟩, ⟨⟨true,4627189900⟩,⟨true,4618196663⟩⟩,
        ⟨⟨false,476601803⟩,⟨false,477755764⟩⟩, ⟨⟨true,49344561⟩,⟨true,49198859⟩⟩,
        ⟨⟨false,5248357⟩,⟨false,5267049⟩⟩, ⟨⟨true,562162⟩,⟨true,559263⟩⟩,
        ⟨⟨false,60618⟩,⟨false,61592⟩⟩, ⟨⟨true,7008⟩,⟨true,6254⟩⟩,
        ⟨⟨false,465⟩,⟨false,1188⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6328466049094⟩,⟨false,6330039599037⟩⟩, [
        ⟨⟨false,6304638241452⟩,⟨false,6306227730233⟩⟩,
        ⟨⟨true,490559189128⟩,⟨true,490090797512⟩⟩,
        ⟨⟨false,47486759647⟩,⟨false,47554352447⟩⟩, ⟨⟨true,4593132371⟩,⟨true,4584149716⟩⟩,
        ⟨⟨false,475056201⟩,⟨false,476208233⟩⟩, ⟨⟨true,48942983⟩,⟨true,48797518⟩⟩,
        ⟨⟨false,5231778⟩,⟨false,5250468⟩⟩, ⟨⟨true,557284⟩,⟨true,554352⟩⟩,
        ⟨⟨false,60409⟩,⟨false,61426⟩⟩, ⟨⟨true,6971⟩,⟨true,6168⟩⟩,
        ⟨⟨false,446⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6328466049094⟩,⟨false,6330039599037⟩⟩,
        ⟨⟨true,492859562411⟩,⟨true,492391304273⟩⟩,
        ⟨⟨false,47725171716⟩,⟨false,47792885117⟩⟩, ⟨⟨true,4617650129⟩,⟨true,4608641406⟩⟩,
        ⟨⟨false,477682280⟩,⟨false,478838504⟩⟩, ⟨⟨true,49222014⟩,⟨true,49075964⟩⟩,
        ⟨⟨false,5262258⟩,⟨false,5281039⟩⟩, ⟨⟨true,560603⟩,⟨true,557649⟩⟩,
        ⟨⟨false,60774⟩,⟨false,61796⟩⟩, ⟨⟨true,7011⟩,⟨true,6209⟩⟩,
        ⟨⟨false,449⟩,⟨false,1220⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5385040322809⟩,⟨false,5391528347047⟩⟩, [
        ⟨⟨false,5352025672198⟩,⟨false,5358518317188⟩⟩,
        ⟨⟨true,593891497987⟩,⟨true,592722399068⟩⟩,
        ⟨⟨false,65730851250⟩,⟨false,65911106841⟩⟩, ⟨⟨true,7324760245⟩,⟨true,7299045956⟩⟩,
        ⟨⟨false,811587171⟩,⟨false,815088734⟩⟩, ⟨⟨true,90820867⟩,⟨true,90358485⟩⟩,
        ⟨⟨false,10072997⟩,⟨false,10132767⟩⟩, ⟨⟨true,1131951⟩,⟨true,1124321⟩⟩,
        ⟨⟨false,125636⟩,⟨false,126626⟩⟩, ⟨⟨true,14198⟩,⟨true,14040⟩⟩,
        ⟨⟨false,1548⟩,⟨false,1616⟩⟩, ⟨⟨true,205⟩,⟨true,150⟩⟩], [
        ⟨⟨false,5385040322809⟩,⟨false,5391528347047⟩⟩,
        ⟨⟨true,597559963165⟩,⟨true,596388521629⟩⟩,
        ⟨⟨false,66138493796⟩,⟨false,66319331711⟩⟩, ⟨⟨true,7370246859⟩,⟨true,7344431421⟩⟩,
        ⟨⟨false,816646703⟩,⟨false,820163651⟩⟩, ⟨⟨true,91387794⟩,⟨true,90923229⟩⟩,
        ⟨⟨false,10136110⟩,⟨false,10196178⟩⟩, ⟨⟨true,1139053⟩,⟨true,1131382⟩⟩,
        ⟨⟨false,126425⟩,⟨false,127421⟩⟩, ⟨⟨true,14289⟩,⟨true,14128⟩⟩,
        ⟨⟨false,1558⟩,⟨false,1624⟩⟩, ⟨⟨true,205⟩,⟨true,151⟩⟩, ⟨⟨true,7⟩,⟨false,47⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8786754066263⟩,⟨false,8796835635912⟩⟩, [
        ⟨⟨false,8737883136860⟩,⟨false,8747975561578⟩⟩,
        ⟨⟨true,921255715981⟩,⟨true,919468940091⟩⟩,
        ⟨⟨false,97319575064⟩,⟨false,97586111071⟩⟩, ⟨⟨true,10395033396⟩,⟨true,10358347539⟩⟩,
        ⟨⟨false,1108391700⟩,⟨false,1113215651⟩⟩, ⟨⟨true,119819466⟩,⟨true,119203058⟩⟩,
        ⟨⟨false,12880936⟩,⟨false,12958249⟩⟩, ⟨⟨true,1407727⟩,⟨true,1398102⟩⟩,
        ⟨⟨false,152360⟩,⟨false,153600⟩⟩, ⟨⟨true,16863⟩,⟨true,16631⟩⟩,
        ⟨⟨false,1777⟩,⟨false,1902⟩⟩, ⟨⟨true,256⟩,⟨true,148⟩⟩], [
        ⟨⟨false,8786754066263⟩,⟨false,8796835635912⟩⟩,
        ⟨⟨true,926460547034⟩,⟨true,924670721750⟩⟩,
        ⟨⟨false,97876203947⟩,⟨false,98143520030⟩⟩, ⟨⟨true,10455031154⟩,⟨true,10418212177⟩⟩,
        ⟨⟨false,1114860757⟩,⟨false,1119704466⟩⟩, ⟨⟨true,120524381⟩,⟨true,119905246⟩⟩,
        ⟨⟨false,12957474⟩,⟨false,13035149⟩⟩, ⟨⟨true,1416147⟩,⟨true,1406477⟩⟩,
        ⟨⟨false,153278⟩,⟨false,154526⟩⟩, ⟨⟨true,16965⟩,⟨true,16733⟩⟩,
        ⟨⟨false,1790⟩,⟨false,1911⟩⟩, ⟨⟨true,256⟩,⟨true,150⟩⟩, ⟨⟨true,23⟩,⟨false,79⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10916972514286⟩,⟨false,10928988393453⟩⟩, [
        ⟨⟨false,10860890727020⟩,⟨false,10872922406245⟩⟩,
        ⟨⟨true,1096035192023⟩,⟨true,1093928364646⟩⟩,
        ⟨⟨false,111691770480⟩,⟨false,111998176899⟩⟩,
        ⟨⟨true,11586380559⟩,⟨true,11545264534⟩⟩, ⟨⟨false,1206649287⟩,⟨false,1211936043⟩⟩,
        ⟨⟨true,128019396⟩,⟨true,127356431⟩⟩, ⟨⟨false,13559048⟩,⟨false,13640953⟩⟩,
        ⟨⟨true,1464710⟩,⟨true,1454614⟩⟩, ⟨⟨false,157059⟩,⟨false,158386⟩⟩,
        ⟨⟨true,17287⟩,⟨true,17001⟩⟩, ⟨⟨false,1785⟩,⟨false,1959⟩⟩, ⟨⟨true,288⟩,⟨true,132⟩⟩], [
        ⟨⟨false,10916972514286⟩,⟨false,10928988393453⟩⟩,
        ⟨⟨true,1101835692446⟩,⟨true,1099725653791⟩⟩,
        ⟨⟨false,112297698142⟩,⟨false,112604946146⟩⟩,
        ⟨⟨true,11650478316⟩,⟨true,11609220002⟩⟩, ⟨⟨false,1213458588⟩,⟨false,1218766206⟩⟩,
        ⟨⟨true,128752791⟩,⟨true,128086981⟩⟩, ⟨⟨false,13637956⟩,⟨false,13720232⟩⟩,
        ⟨⟨true,1473327⟩,⟨true,1463185⟩⟩, ⟨⟨false,157994⟩,⟨false,159331⟩⟩,
        ⟨⟨true,17389⟩,⟨true,17105⟩⟩, ⟨⟨false,1798⟩,⟨false,1968⟩⟩, ⟨⟨true,288⟩,⟨true,134⟩⟩,
        ⟨⟨true,39⟩,⟨false,111⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12239388495289⟩,⟨false,12252409074648⟩⟩, [
        ⟨⟨false,12180256588709⟩,⟨false,12193296164500⟩⟩,
        ⟨⟨true,1185604061451⟩,⟨true,1183334119708⟩⟩,
        ⟨⟨false,117772831658⟩,⟨false,118096941400⟩⟩,
        ⟨⟨true,12003169957⟩,⟨true,11960383211⟩⟩, ⟨⟨false,1235087582⟩,⟨false,1240521251⟩⟩,
        ⟨⟨true,129986711⟩,⟨true,129311331⟩⟩, ⟨⟨false,13693863⟩,⟨false,13776818⟩⟩,
        ⟨⟨true,1474139⟩,⟨true,1463922⟩⟩, ⟨⟨false,157681⟩,⟨false,159066⟩⟩,
        ⟨⟨true,17356⟩,⟨true,17021⟩⟩, ⟨⟨false,1769⟩,⟨false,1991⟩⟩, ⟨⟨true,320⟩,⟨true,116⟩⟩], [
        ⟨⟨false,12239388495289⟩,⟨false,12252409074648⟩⟩,
        ⟨⟨true,1191612790813⟩,⟨true,1189339623929⟩⟩,
        ⟨⟨false,118393023485⟩,⟨false,118717992022⟩⟩,
        ⟨⟨true,12068250596⟩,⟨true,12025319240⟩⟩, ⟨⟨false,1241964513⟩,⟨false,1247419287⟩⟩,
        ⟨⟨true,130724806⟩,⟨true,130046564⟩⟩, ⟨⟨false,13773097⟩,⟨false,13856423⟩⟩,
        ⟨⟨true,1482781⟩,⟨true,1472519⟩⟩, ⟨⟨false,158617⟩,⟨false,160011⟩⟩,
        ⟨⟨true,17458⟩,⟨true,17125⟩⟩, ⟨⟨false,1782⟩,⟨false,2000⟩⟩, ⟨⟨true,320⟩,⟨true,118⟩⟩,
        ⟨⟨true,55⟩,⟨false,143⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13053210832607⟩,⟨false,13066729088942⟩⟩, [
        ⟨⟨false,12992915290337⟩,⟨false,13006454315083⟩⟩,
        ⟨⟨true,1228975866771⟩,⟨true,1226624034876⟩⟩,
        ⟨⟨false,120092908954⟩,⟨false,120424463549⟩⟩,
        ⟨⟨true,12128816665⟩,⟨true,12085458716⟩⟩, ⟨⟨false,1241868652⟩,⟨false,1247342809⟩⟩,
        ⟨⟨true,130359101⟩,⟨true,129680952⟩⟩, ⟨⟨false,13714100⟩,⟨false,13797267⟩⟩,
        ⟨⟨true,1475289⟩,⟨true,1465015⟩⟩, ⟨⟨false,157718⟩,⟨false,159152⟩⟩,
        ⟨⟨true,17388⟩,⟨true,17005⟩⟩, ⟨⟨false,1753⟩,⟨false,2023⟩⟩, ⟨⟨true,352⟩,⟨true,100⟩⟩], [
        ⟨⟨false,13053210832607⟩,⟨false,13066729088942⟩⟩,
        ⟨⟨true,1235047317989⟩,⟨true,1232692270888⟩⟩,
        ⟨⟨false,120716501856⟩,⟨false,121048919475⟩⟩,
        ⟨⟨true,12194083191⟩,⟨true,12150580142⟩⟩, ⟨⟨false,1248755743⟩,⟨false,1254251044⟩⟩,
        ⟨⟨true,131097757⟩,⟨true,130416745⟩⟩, ⟨⟨false,13793363⟩,⟨false,13876905⟩⟩,
        ⟨⟨true,1483933⟩,⟨true,1473614⟩⟩, ⟨⟨false,158654⟩,⟨false,160097⟩⟩,
        ⟨⟨true,17490⟩,⟨true,17109⟩⟩, ⟨⟨false,1766⟩,⟨false,2032⟩⟩, ⟨⟨true,352⟩,⟨true,102⟩⟩,
        ⟨⟨true,71⟩,⟨false,175⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13549698758587⟩,⟨false,13563447080592⟩⟩, [
        ⟨⟨false,13489026236946⟩,⟨false,13502796167102⟩⟩,
        ⟨⟨true,1248212064407⟩,⟨true,1245819468972⟩⟩,
        ⟨⟨false,120844283865⟩,⟨false,121178730640⟩⟩,
        ⟨⟨true,12158720894⟩,⟨true,12115195126⟩⟩, ⟨⟨false,1243057648⟩,⟨false,1248540769⟩⟩,
        ⟨⟨true,130407567⟩,⟨true,129728933⟩⟩, ⟨⟨false,13716031⟩,⟨false,13799267⟩⟩,
        ⟨⟨true,1475395⟩,⟨true,1465072⟩⟩, ⟨⟨false,157702⟩,⟨false,159184⟩⟩,
        ⟨⟨true,17420⟩,⟨true,16989⟩⟩, ⟨⟨false,1737⟩,⟨false,2055⟩⟩, ⟨⟨true,384⟩,⟨true,84⟩⟩], [
        ⟨⟨false,13549698758587⟩,⟨false,13563447080592⟩⟩,
        ⟨⟨true,1254298428732⟩,⟨true,1251902624169⟩⟩,
        ⟨⟨false,121468473312⟩,⟨false,121803783985⟩⟩,
        ⟨⟨true,12224011582⟩,⟨true,12180340634⟩⟩, ⟨⟨false,1249945722⟩,⟨false,1255449989⟩⟩,
        ⟨⟨true,131146265⟩,⟨true,130464766⟩⟩, ⟨⟨false,13795295⟩,⟨false,13878905⟩⟩,
        ⟨⟨true,1484039⟩,⟨true,1473671⟩⟩, ⟨⟨false,158638⟩,⟨false,160129⟩⟩,
        ⟨⟨true,17522⟩,⟨true,17093⟩⟩, ⟨⟨false,1750⟩,⟨false,2064⟩⟩, ⟨⟨true,384⟩,⟨true,86⟩⟩,
        ⟨⟨true,87⟩,⟨false,207⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13849964195537⟩,⟨false,13863807195406⟩⟩, [
        ⟨⟨false,13789201928653⟩,⟨false,13803066852889⟩⟩,
        ⟨⟨true,1255446108246⟩,⟨true,1253033144516⟩⟩,
        ⟨⟨false,121022941390⟩,⟨false,121358362387⟩⟩,
        ⟨⟨true,12163302406⟩,⟨true,12119739315⟩⟩, ⟨⟨false,1243175902⟩,⟨false,1248660366⟩⟩,
        ⟨⟨true,130410769⟩,⟨true,129732053⟩⟩, ⟨⟨false,13716092⟩,⟨false,13799376⟩⟩,
        ⟨⟨true,1475427⟩,⟨true,1465056⟩⟩, ⟨⟨false,157686⟩,⟨false,159216⟩⟩,
        ⟨⟨true,17452⟩,⟨true,16973⟩⟩, ⟨⟨false,1721⟩,⟨false,2087⟩⟩, ⟨⟨true,416⟩,⟨true,68⟩⟩], [
        ⟨⟨false,13849964195537⟩,⟨false,13863807195406⟩⟩,
        ⟨⟨true,1261534753655⟩,⟨true,1259118582246⟩⟩,
        ⟨⟨false,121647190242⟩,⟨false,121983475274⟩⟩,
        ⟨⟨true,12228594679⟩,⟨true,12184886399⟩⟩, ⟨⟨false,1250064017⟩,⟨false,1255569631⟩⟩,
        ⟨⟨true,131149468⟩,⟨true,130467887⟩⟩, ⟨⟨false,13795356⟩,⟨false,13879014⟩⟩,
        ⟨⟨true,1484071⟩,⟨true,1473655⟩⟩, ⟨⟨false,158622⟩,⟨false,160161⟩⟩,
        ⟨⟨true,17554⟩,⟨true,17077⟩⟩, ⟨⟨false,1734⟩,⟨false,2096⟩⟩, ⟨⟨true,416⟩,⟨true,70⟩⟩,
        ⟨⟨true,103⟩,⟨false,239⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14029983700460⟩,⟨false,14043856819970⟩⟩, [
        ⟨⟨false,13969211972840⟩,⟨false,13983107081302⟩⟩,
        ⟨⟨true,1257128632276⟩,⟨true,1254705252796⟩⟩,
        ⟨⟨false,121041687177⟩,⟨false,121377328917⟩⟩,
        ⟨⟨true,12163537815⟩,⟨true,12119970631⟩⟩, ⟨⟨false,1243178900⟩,⟨false,1248663473⟩⟩,
        ⟨⟨true,130410838⟩,⟨true,129732073⟩⟩, ⟨⟨false,13716076⟩,⟨false,13799408⟩⟩,
        ⟨⟨true,1475459⟩,⟨true,1465040⟩⟩, ⟨⟨false,157670⟩,⟨false,159248⟩⟩,
        ⟨⟨true,17484⟩,⟨true,16957⟩⟩, ⟨⟨false,1705⟩,⟨false,2119⟩⟩, ⟨⟨true,448⟩,⟨true,52⟩⟩], [
        ⟨⟨false,14029983700460⟩,⟨false,14043856819970⟩⟩,
        ⟨⟨true,1263217394372⟩,⟨true,1260790807205⟩⟩,
        ⟨⟨false,121665937550⟩,⟨false,122002443334⟩⟩,
        ⟨⟨true,12228830111⟩,⟨true,12185117736⟩⟩, ⟨⟨false,1250067015⟩,⟨false,1255572738⟩⟩,
        ⟨⟨true,131149537⟩,⟨true,130467907⟩⟩, ⟨⟨false,13795340⟩,⟨false,13879046⟩⟩,
        ⟨⟨true,1484103⟩,⟨true,1473639⟩⟩, ⟨⟨false,158606⟩,⟨false,160193⟩⟩,
        ⟨⟨true,17586⟩,⟨true,17061⟩⟩, ⟨⟨false,1718⟩,⟨false,2128⟩⟩, ⟨⟨true,448⟩,⟨true,54⟩⟩,
        ⟨⟨true,119⟩,⟨false,271⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14136968296989⟩,⟨false,14150858317528⟩⟩, [
        ⟨⟨false,14076193962960⟩,⟨false,14090105998883⟩⟩,
        ⟨⟨true,1256542196672⟩,⟨true,1254112827740⟩⟩,
        ⟨⟨false,121046836626⟩,⟨false,121382552013⟩⟩,
        ⟨⟨true,12163486889⟩,⟨true,12119918635⟩⟩, ⟨⟨false,1243179423⟩,⟨false,1248664053⟩⟩,
        ⟨⟨true,130410853⟩,⟨true,129732038⟩⟩, ⟨⟨false,13716060⟩,⟨false,13799440⟩⟩,
        ⟨⟨true,1475476⟩,⟨true,1465009⟩⟩, ⟨⟨false,157654⟩,⟨false,159280⟩⟩,
        ⟨⟨true,17501⟩,⟨true,16926⟩⟩, ⟨⟨false,1689⟩,⟨false,2151⟩⟩, ⟨⟨true,465⟩,⟨true,21⟩⟩], [
        ⟨⟨false,14136968296989⟩,⟨false,14150858317528⟩⟩,
        ⟨⟨true,1262630932917⟩,⟨true,1260198356542⟩⟩,
        ⟨⟨false,121671087274⟩,⟨false,122007666705⟩⟩,
        ⟨⟨true,12228779184⟩,⟨true,12185065738⟩⟩, ⟨⟨false,1250067538⟩,⟨false,1255573318⟩⟩,
        ⟨⟨true,131149552⟩,⟨true,130467872⟩⟩, ⟨⟨false,13795324⟩,⟨false,13879078⟩⟩,
        ⟨⟨true,1484120⟩,⟨true,1473608⟩⟩, ⟨⟨false,158590⟩,⟨false,160225⟩⟩,
        ⟨⟨true,17603⟩,⟨true,17030⟩⟩, ⟨⟨false,1702⟩,⟨false,2160⟩⟩, ⟨⟨true,465⟩,⟨true,23⟩⟩,
        ⟨⟨true,135⟩,⟨false,303⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14199992030092⟩,⟨false,14213901983023⟩⟩, [
        ⟨⟨false,14139203948151⟩,⟨false,14153135985183⟩⟩,
        ⟨⟨true,1255257518061⟩,⟨true,1252824175204⟩⟩,
        ⟨⟨false,121074184698⟩,⟨false,121410051213⟩⟩,
        ⟨⟨true,12162881424⟩,⟨true,12119308193⟩⟩, ⟨⟨false,1243193280⟩,⟨false,1248678099⟩⟩,
        ⟨⟨true,130410550⟩,⟨true,129731684⟩⟩, ⟨⟨false,13716047⟩,⟨false,13799475⟩⟩,
        ⟨⟨true,1475492⟩,⟨true,1464977⟩⟩, ⟨⟨false,157638⟩,⟨false,159312⟩⟩,
        ⟨⟨true,17517⟩,⟨true,16894⟩⟩, ⟨⟨false,1673⟩,⟨false,2183⟩⟩, ⟨⟨true,481⟩,⟨false,11⟩⟩], [
        ⟨⟨false,14199992030092⟩,⟨false,14213901983023⟩⟩,
        ⟨⟨true,1261345949896⟩,⟨true,1258909400383⟩⟩,
        ⟨⟨false,121698442323⟩,⟨false,122035172881⟩⟩,
        ⟨⟨true,12228173553⟩,⟨true,12184455133⟩⟩, ⟨⟨false,1250081401⟩,⟨false,1255587365⟩⟩,
        ⟨⟨true,131149249⟩,⟨true,130467518⟩⟩, ⟨⟨false,13795311⟩,⟨false,13879113⟩⟩,
        ⟨⟨true,1484136⟩,⟨true,1473576⟩⟩, ⟨⟨false,158574⟩,⟨false,160257⟩⟩,
        ⟨⟨true,17619⟩,⟨true,16998⟩⟩, ⟨⟨false,1686⟩,⟨false,2192⟩⟩, ⟨⟨true,481⟩,⟨false,9⟩⟩,
        ⟨⟨true,151⟩,⟨false,335⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14236796756202⟩,⟨false,14250724341962⟩⟩, [
        ⟨⟨false,14175985232532⟩,⟨false,14189934972196⟩⟩,
        ⟨⟨true,1253956335784⟩,⟨true,1251520239386⟩⟩,
        ⟨⟨false,121120894198⟩,⟨false,121456937564⟩⟩,
        ⟨⟨true,12161180341⟩,⟨true,12117597990⟩⟩, ⟨⟨false,1243256071⟩,⟨false,1248741368⟩⟩,
        ⟨⟨true,130408222⟩,⟨true,129729291⟩⟩, ⟨⟨false,13716113⟩,⟨false,13799590⟩⟩,
        ⟨⟨true,1475508⟩,⟨true,1464945⟩⟩, ⟨⟨false,157622⟩,⟨false,159344⟩⟩,
        ⟨⟨true,17533⟩,⟨true,16862⟩⟩, ⟨⟨false,1657⟩,⟨false,2215⟩⟩, ⟨⟨true,497⟩,⟨false,43⟩⟩], [
        ⟨⟨false,14236796756202⟩,⟨false,14250724341962⟩⟩,
        ⟨⟨true,1260043913975⟩,⟨true,1257604611975⟩⟩,
        ⟨⟨false,121745183349⟩,⟨false,122082090760⟩⟩,
        ⟨⟨true,12226471291⟩,⟨true,12182743747⟩⟩, ⟨⟨false,1250144238⟩,⟨false,1255650677⟩⟩,
        ⟨⟨true,131146920⟩,⟨true,130465123⟩⟩, ⟨⟨false,13795377⟩,⟨false,13879228⟩⟩,
        ⟨⟨true,1484152⟩,⟨true,1473544⟩⟩, ⟨⟨false,158558⟩,⟨false,160289⟩⟩,
        ⟨⟨true,17635⟩,⟨true,16966⟩⟩, ⟨⟨false,1670⟩,⟨false,2224⟩⟩, ⟨⟨true,497⟩,⟨false,41⟩⟩,
        ⟨⟨true,167⟩,⟨false,367⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14258103625874⟩,⟨false,14272044985443⟩⟩, [
        ⟨⟨false,14197264743761⟩,⟨false,14211228311346⟩⟩,
        ⟨⟨true,1252882909197⟩,⟨true,1250444862523⟩⟩,
        ⟨⟨false,121175436196⟩,⟨false,121511648992⟩⟩,
        ⟨⟨true,12158388701⟩,⟨true,12114794231⟩⟩, ⟨⟨false,1243399971⟩,⟨false,1248886099⟩⟩,
        ⟨⟨true,130400776⟩,⟨true,129721745⟩⟩, ⟨⟨false,13716480⟩,⟨false,13800007⟩⟩,
        ⟨⟨true,1475512⟩,⟨true,1464901⟩⟩, ⟨⟨false,157606⟩,⟨false,159376⟩⟩,
        ⟨⟨true,17549⟩,⟨true,16830⟩⟩, ⟨⟨false,1641⟩,⟨false,2247⟩⟩, ⟨⟨true,513⟩,⟨false,75⟩⟩], [
        ⟨⟨false,14258103625874⟩,⟨false,14272044985443⟩⟩,
        ⟨⟨true,1258969087150⟩,⟨true,1256527835783⟩⟩,
        ⟨⟨false,121799797535⟩,⟨false,122136874415⟩⟩,
        ⟨⟨true,12223675904⟩,⟨true,12179936236⟩⟩, ⟨⟨false,1250288331⟩,⟨false,1255795605⟩⟩,
        ⟨⟨true,131139460⟩,⟨true,130457567⟩⟩, ⟨⟨false,13795744⟩,⟨false,13879646⟩⟩,
        ⟨⟨true,1484156⟩,⟨true,1473500⟩⟩, ⟨⟨false,158542⟩,⟨false,160321⟩⟩,
        ⟨⟨true,17651⟩,⟨true,16934⟩⟩, ⟨⟨false,1654⟩,⟨false,2256⟩⟩, ⟨⟨true,513⟩,⟨false,73⟩⟩,
        ⟨⟨true,183⟩,⟨false,399⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14270331537762⟩,⟨false,14284282903965⟩⟩, [
        ⟨⟨false,14209466212066⟩,⟨false,14223439821655⟩⟩,
        ⟨⟨true,1252082606629⟩,⟨true,1249643149854⟩⟩,
        ⟨⟨false,121228156087⟩,⟨false,121564516503⟩⟩,
        ⟨⟨true,12154900559⟩,⟨true,12111292698⟩⟩, ⟨⟨false,1243631754⟩,⟨false,1249119035⟩⟩,
        ⟨⟨true,130385330⟩,⟨true,129706163⟩⟩, ⟨⟨false,13717495⟩,⟨false,13801074⟩⟩,
        ⟨⟨true,1475467⟩,⟨true,1464807⟩⟩, ⟨⟨false,157590⟩,⟨false,159408⟩⟩,
        ⟨⟨true,17565⟩,⟨true,16798⟩⟩, ⟨⟨false,1625⟩,⟨false,2279⟩⟩, ⟨⟨true,529⟩,⟨false,107⟩⟩], [
        ⟨⟨false,14270331537762⟩,⟨false,14284282903965⟩⟩,
        ⟨⟨true,1258167034934⟩,⟨true,1255724374051⟩⟩,
        ⟨⟨false,121852633694⟩,⟨false,122189858278⟩⟩,
        ⟨⟨true,12220180004⟩,⟨true,12176426932⟩⟩, ⟨⟨false,1250520635⟩,⟨false,1256029064⟩⟩,
        ⟨⟨true,131123977⟩,⟨true,130441946⟩⟩, ⟨⟨false,13796761⟩,⟨false,13880716⟩⟩,
        ⟨⟨true,1484111⟩,⟨true,1473406⟩⟩, ⟨⟨false,158526⟩,⟨false,160353⟩⟩,
        ⟨⟨true,17667⟩,⟨true,16902⟩⟩, ⟨⟨false,1638⟩,⟨false,2288⟩⟩, ⟨⟨true,529⟩,⟨false,105⟩⟩,
        ⟨⟨true,199⟩,⟨false,431⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14277288210008⟩,⟨false,14291246496549⟩⟩, [
        ⟨⟨false,14216400097943⟩,⟨false,14230380647494⟩⟩,
        ⟨⟨true,1251522241954⟩,⟨true,1249081770730⟩⟩,
        ⟨⟨false,121273573140⟩,⟨false,121610054764⟩⟩,
        ⟨⟨true,12151208881⟩,⟨true,12107587815⟩⟩, ⟨⟨false,1243932693⟩,⟨false,1249421345⟩⟩,
        ⟨⟨true,130360746⟩,⟨true,129681402⟩⟩, ⟨⟨false,13719489⟩,⟨false,13803129⟩⟩,
        ⟨⟨true,1475324⟩,⟨true,1464614⟩⟩, ⟨⟨false,157579⟩,⟨false,159445⟩⟩,
        ⟨⟨true,17581⟩,⟨true,16766⟩⟩, ⟨⟨false,1609⟩,⟨false,2311⟩⟩, ⟨⟨true,545⟩,⟨false,139⟩⟩], [
        ⟨⟨false,14277288210008⟩,⟨false,14291246496549⟩⟩,
        ⟨⟨true,1257604818025⟩,⟨true,1255161142711⟩⟩,
        ⟨⟨false,121898201742⟩,⟨false,122235547675⟩⟩,
        ⟨⟨true,12216475982⟩,⟨true,12172709682⟩⟩, ⟨⟨false,1250822588⟩,⟨false,1256332388⟩⟩,
        ⟨⟨true,131099311⟩,⟨true,130417102⟩⟩, ⟨⟨false,13798761⟩,⟨false,13882777⟩⟩,
        ⟨⟨true,1483966⟩,⟨true,1473213⟩⟩, ⟨⟨false,158515⟩,⟨false,160390⟩⟩,
        ⟨⟨true,17683⟩,⟨true,16870⟩⟩, ⟨⟨false,1622⟩,⟨false,2320⟩⟩, ⟨⟨true,545⟩,⟨false,137⟩⟩,
        ⟨⟨true,215⟩,⟨false,463⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14281211653247⟩,⟨false,14295174552786⟩⟩, [
        ⟨⟨false,14220305393352⟩,⟨false,14234290564572⟩⟩,
        ⟨⟨true,1251146873116⟩,⟨true,1248705686109⟩⟩,
        ⟨⟨false,121309727596⟩,⟨false,121646304976⟩⟩,
        ⟨⟨true,12147719436⟩,⟨true,12104086302⟩⟩, ⟨⟨false,1244270168⟩,⟨false,1249760284⟩⟩,
        ⟨⟨true,130328062⟩,⟨true,129648506⟩⟩, ⟨⟨false,13722641⟩,⟨false,13806348⟩⟩,
        ⟨⟨true,1475039⟩,⟨true,1464279⟩⟩, ⟨⟨false,157585⟩,⟨false,159500⟩⟩,
        ⟨⟨true,17597⟩,⟨true,16734⟩⟩, ⟨⟨false,1593⟩,⟨false,2343⟩⟩, ⟨⟨true,561⟩,⟨false,171⟩⟩], [
        ⟨⟨false,14281211653247⟩,⟨false,14295174552786⟩⟩,
        ⟨⟨true,1257227697587⟩,⟨true,1254783305998⟩⟩,
        ⟨⟨false,121934525607⟩,⟨false,122271967479⟩⟩,
        ⟨⟨true,12212970116⟩,⟨true,12169191718⟩⟩, ⟨⟨false,1251161660⟩,⟨false,1256672924⟩⟩,
        ⟨⟨true,131066468⟩,⟨true,130384051⟩⟩, ⟨⟨false,13801929⟩,⟨false,13886012⟩⟩,
        ⟨⟨true,1483680⟩,⟨true,1472876⟩⟩, ⟨⟨false,158521⟩,⟨false,160445⟩⟩,
        ⟨⟨true,17699⟩,⟨true,16838⟩⟩, ⟨⟨false,1606⟩,⟨false,2352⟩⟩, ⟨⟨true,561⟩,⟨false,169⟩⟩,
        ⟨⟨true,231⟩,⟨false,495⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14283405214632⟩,⟨false,14297371100216⟩⟩, [
        ⟨⟨false,14222485321526⟩,⟨false,14236473480774⟩⟩,
        ⟨⟨true,1250903816585⟩,⟨true,1248462135528⟩⟩,
        ⟨⟨false,121336869941⟩,⟨false,121673520820⟩⟩,
        ⟨⟨true,12144683740⟩,⟨true,12101040206⟩⟩, ⟨⟨false,1244610204⟩,⟨false,1250101767⟩⟩,
        ⟨⟨true,130289933⟩,⟨true,129610143⟩⟩, ⟨⟨false,13726905⟩,⟨false,13810684⟩⟩,
        ⟨⟨true,1474581⟩,⟨true,1463770⟩⟩, ⟨⟨false,157615⟩,⟨false,159579⟩⟩,
        ⟨⟨true,17613⟩,⟨true,16702⟩⟩, ⟨⟨false,1577⟩,⟨false,2375⟩⟩, ⟨⟨true,577⟩,⟨false,203⟩⟩], [
        ⟨⟨false,14283405214632⟩,⟨false,14297371100216⟩⟩,
        ⟨⟨true,1256983116230⟩,⟨true,1254538229769⟩⟩,
        ⟨⟨false,121961838764⟩,⟨false,122299354348⟩⟩,
        ⟨⟨true,12209915256⟩,⟨true,12166126418⟩⟩, ⟨⟨false,1251503850⟩,⟨false,1257016568⟩⟩,
        ⟨⟨true,131028098⟩,⟨true,130345447⟩⟩, ⟨⟨false,13806221⟩,⟨false,13890373⟩⟩,
        ⟨⟨true,1483219⟩,⟨true,1472363⟩⟩, ⟨⟨false,158552⟩,⟨false,160524⟩⟩,
        ⟨⟨true,17715⟩,⟨true,16806⟩⟩, ⟨⟨false,1590⟩,⟨false,2384⟩⟩, ⟨⟨true,577⟩,⟨false,201⟩⟩,
        ⟨⟨true,247⟩,⟨false,527⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,68719476736⟩,⟨true,58902408631⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,68719476736⟩,⟨true,58902408631⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z52B1
