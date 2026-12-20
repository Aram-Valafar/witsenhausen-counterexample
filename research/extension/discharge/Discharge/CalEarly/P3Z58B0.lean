import Discharge.CalEarly.P3Z58D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z58B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z58D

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

private def midA : Iv := ⟨⟨false,22570759442619⟩,⟨false,22572796474576⟩⟩
private def halfA : Iv := ⟨⟨false,4011555015921⟩,⟨false,4011618088952⟩⟩
private def midB : Iv := ⟨⟨false,30677184843478⟩,⟨false,30678234895972⟩⟩
private def halfB : Iv := ⟨⟨false,4093820332444⟩,⟨false,4094870384938⟩⟩
private def midDiff : Iv := ⟨⟨true,8106425400861⟩,⟨true,8105438421394⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137755600301⟩,⟨true,4137702758847⟩⟩,
    ⟨⟨false,131996298103⟩,⟨false,131997217150⟩⟩, ⟨⟨false,1174661314⟩,⟨false,1174752081⟩⟩,
    ⟨⟨true,13619433⟩,⟨true,13619314⟩⟩, ⟨⟨true,1042960⟩,⟨true,1042868⟩⟩,
    ⟨⟨false,10935⟩,⟨false,10939⟩⟩, ⟨⟨false,1351⟩,⟨false,1355⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137702942571⟩,⟨false,4137755452471⟩⟩,
    ⟨⟨false,130090647543⟩,⟨false,130126629208⟩⟩, ⟨⟨false,1423791691⟩,⟨false,1424457323⟩⟩,
    ⟨⟨true,11834881⟩,⟨true,11822655⟩⟩, ⟨⟨true,1247743⟩,⟨true,1246512⟩⟩,
    ⟨⟨false,4846⟩,⟨false,4867⟩⟩, ⟨⟨false,1867⟩,⟨false,1875⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1810698049577⟩,⟨false,1811292112009⟩⟩, [
        ⟨⟨false,1799340826157⟩,⟨false,1799940326459⟩⟩,
        ⟨⟨true,201780029023⟩,⟨true,201619411768⟩⟩,
        ⟨⟨false,22622913147⟩,⟨false,22651650830⟩⟩, ⟨⟨true,2546350876⟩,⟨true,2541891760⟩⟩,
        ⟨⟨false,285990793⟩,⟨false,286633899⟩⟩, ⟨⟨true,32308830⟩,⟨true,32220080⟩⟩,
        ⟨⟨false,3634727⟩,⟨false,3646645⟩⟩, ⟨⟨true,412142⟩,⟨true,410551⟩⟩,
        ⟨⟨false,46420⟩,⟨false,46653⟩⟩, ⟨⟨true,5308⟩,⟨true,5235⟩⟩,
        ⟨⟨false,574⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1810698049577⟩,⟨false,1811292112009⟩⟩,
        ⟨⟨true,203056134408⟩,⟨true,202895510156⟩⟩,
        ⟨⟨false,22766489413⟩,⟨false,22795298877⟩⟩, ⟨⟨true,2562542744⟩,⟨true,2558067382⟩⟩,
        ⟨⟨false,287815576⟩,⟨false,288461456⟩⟩, ⟨⟨true,32515374⟩,⟨true,32426207⟩⟩,
        ⟨⟨false,3658041⟩,⟨false,3670016⟩⟩, ⟨⟨true,414788⟩,⟨true,413193⟩⟩,
        ⟨⟨false,46719⟩,⟨false,46953⟩⟩, ⟨⟨true,5343⟩,⟨true,5270⟩⟩,
        ⟨⟨false,576⟩,⟨false,627⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3130771737479⟩,⟨false,3131748814867⟩⟩, [
        ⟨⟨false,3113132777182⟩,⟨false,3114119252286⟩⟩,
        ⟨⟨true,330024969289⟩,⟨true,329758441988⟩⟩,
        ⟨⟨false,35143705681⟩,⟨false,35189619826⟩⟩, ⟨⟨true,3774375705⟩,⟨true,3767550297⟩⟩,
        ⟨⟨false,406185288⟩,⟨false,407129264⟩⟩, ⟨⟨true,44153033⟩,⟨true,44027780⟩⟩,
        ⟨⟨false,4796694⟩,⟨false,4812935⟩⟩, ⟨⟨true,527196⟩,⟨true,525078⟩⟩,
        ⟨⟨false,57708⟩,⟨false,58041⟩⟩, ⟨⟨true,6458⟩,⟨true,6330⟩⟩,
        ⟨⟨false,662⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3130771737479⟩,⟨false,3131748814867⟩⟩,
        ⟨⟨true,331915954165⟩,⟨true,331649463375⟩⟩,
        ⟨⟨false,35347584984⟩,⟨false,35393601194⟩⟩, ⟨⟨true,3796498136⟩,⟨true,3789650038⟩⟩,
        ⟨⟨false,408593058⟩,⟨false,409540798⟩⟩, ⟨⟨true,44417181⟩,⟨true,44291374⟩⟩,
        ⟨⟨false,4825681⟩,⟨false,4841996⟩⟩, ⟨⟨true,530406⟩,⟨true,528282⟩⟩,
        ⟨⟨false,58064⟩,⟨false,58395⟩⟩, ⟨⟨true,6498⟩,⟨true,6372⟩⟩,
        ⟨⟨false,665⟩,⟨false,764⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4085191769205⟩,⟨false,4086409604172⟩⟩, [
        ⟨⟨false,4064262958688⟩,⟨false,4065492894536⟩⟩,
        ⟨⟨true,408986830665⟩,⟨true,408650786558⟩⟩,
        ⟨⟨false,41704245725⟩,⟨false,41760161187⟩⟩, ⟨⟨true,4322510616⟩,⟨true,4314489541⟩⟩,
        ⟨⟨false,451895703⟩,⟨false,452970722⟩⟩, ⟨⟨true,47996247⟩,⟨true,47857313⟩⟩,
        ⟨⟨false,5118276⟩,⟨false,5135925⟩⟩, ⟨⟨true,554417⟩,⟨true,552134⟩⟩,
        ⟨⟨false,59968⟩,⟨false,60360⟩⟩, ⟨⟨true,6678⟩,⟨true,6499⟩⟩,
        ⟨⟨false,654⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4085191769205⟩,⟨false,4086409604172⟩⟩,
        ⟨⟨true,411152042377⟩,⟨true,410816078152⟩⟩,
        ⟨⟨false,41931047315⟩,⟨false,41987076833⟩⟩, ⟨⟨true,4346555800⟩,⟨true,4338509691⟩⟩,
        ⟨⟨false,454464746⟩,⟨false,455543841⟩⟩, ⟨⟨true,48274005⟩,⟨true,48134480⟩⟩,
        ⟨⟨false,5148406⟩,⟨false,5166138⟩⟩, ⟨⟨true,557726⟩,⟨true,555434⟩⟩,
        ⟨⟨false,60333⟩,⟨false,60724⟩⟩, ⟨⟨true,6718⟩,⟨true,6541⟩⟩,
        ⟨⟨false,657⟩,⟨false,805⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4769528966430⟩,⟨false,4770893530888⟩⟩, [
        ⟨⟨false,4746998005491⟩,⟨false,4748376398709⟩⟩,
        ⟨⟨true,455655407231⟩,⟨true,455273810964⟩⟩,
        ⟨⟨false,44900196753⟩,⟨false,44961745240⟩⟩, ⟨⟨true,4542974194⟩,⟨true,4534387035⟩⟩,
        ⟨⟨false,467080997⟩,⟨false,468207867⟩⟩, ⟨⟨true,49053132⟩,⟨true,48909666⟩⟩,
        ⟨⟨false,5191440⟩,⟨false,5209502⟩⟩, ⟨⟨true,559575⟩,⟨true,557220⟩⟩,
        ⟨⟨false,60301⟩,⟨false,60744⟩⟩, ⟨⟨true,6727⟩,⟨true,6500⟩⟩,
        ⟨⟨false,638⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4769528966430⟩,⟨false,4770893530888⟩⟩,
        ⟨⟨true,457930826618⟩,⟨true,457549339142⟩⟩,
        ⟨⟨false,45134610919⟩,⟨false,45196277868⟩⟩, ⟨⟨true,4567547708⟩,⟨true,4558934745⟩⟩,
        ⟨⟨false,469686727⟩,⟨false,470817757⟩⟩, ⟨⟨true,49333458⟩,⟨true,49189390⟩⟩,
        ⟨⟨false,5221749⟩,⟨false,5239894⟩⟩, ⟨⟨true,562900⟩,⟨true,560529⟩⟩,
        ⟨⟨false,60666⟩,⟨false,61110⟩⟩, ⟨⟨true,6767⟩,⟨true,6542⟩⟩,
        ⟨⟨false,641⟩,⟨false,837⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5256148991333⟩,⟨false,5257599499538⟩⟩, [
        ⟨⟨false,5232914861837⟩,⟨false,5234380219110⟩⟩,
        ⟨⟨true,481712069651⟩,⟨true,481300603740⟩⟩,
        ⟨⟨false,46302961510⟩,⟨false,46367534640⟩⟩, ⟨⟨true,4619281852⟩,⟨true,4610450894⟩⟩,
        ⟨⟨false,471229658⟩,⟨false,472374372⟩⟩, ⟨⟨true,49281931⟩,⟨true,49137197⟩⟩,
        ⟨⟨false,5203971⟩,⟨false,5222148⟩⟩, ⟨⟨true,560299⟩,⟨true,557891⟩⟩,
        ⟨⟨false,60316⟩,⟨false,60807⟩⟩, ⟨⟨true,6759⟩,⟨true,6484⟩⟩,
        ⟨⟨false,622⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5256148991333⟩,⟨false,5257599499538⟩⟩,
        ⟨⟨true,484025602963⟩,⟨true,483614260750⟩⟩,
        ⟨⟨false,46539455303⟩,⟨false,46604148368⟩⟩, ⟨⟨true,4643969643⟩,⟨true,4635112666⟩⟩,
        ⟨⟨false,473841678⟩,⟨false,474990572⟩⟩, ⟨⟨true,49562607⟩,⟨true,49417270⟩⟩,
        ⟨⟨false,5234299⟩,⟨false,5252562⟩⟩, ⟨⟨true,563625⟩,⟨true,561202⟩⟩,
        ⟨⟨false,60681⟩,⟨false,61173⟩⟩, ⟨⟨true,6799⟩,⟨true,6526⟩⟩,
        ⟨⟨false,625⟩,⟨false,869⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5599310868431⟩,⟨false,5600809029185⟩⟩, [
        ⟨⟨false,5575815216051⟩,⟨false,5577328765178⟩⟩,
        ⟨⟨true,495025013071⟩,⟨true,494593884454⟩⟩,
        ⟨⟨false,46824507415⟩,⟨false,46890585405⟩⟩, ⟨⟨true,4640068541⟩,⟨true,4631147335⟩⟩,
        ⟨⟨false,472059767⟩,⟨false,473209410⟩⟩, ⟨⟨true,49315827⟩,⟨true,49170811⟩⟩,
        ⟨⟨false,5205322⟩,⟨false,5223557⟩⟩, ⟨⟨true,560380⟩,⟨true,557923⟩⟩,
        ⟨⟨false,60300⟩,⟨false,60839⟩⟩, ⟨⟨true,6791⟩,⟨true,6468⟩⟩,
        ⟨⟨false,606⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5599310868431⟩,⟨false,5600809029185⟩⟩,
        ⟨⟨true,497348918499⟩,⟨true,496917919324⟩⟩,
        ⟨⟨false,47061417452⟩,⟨false,47127615801⟩⟩, ⟨⟨true,4664773239⟩,⟨true,4655825969⟩⟩,
        ⟨⟨false,474672477⟩,⟨false,475826302⟩⟩, ⟨⟨true,49596533⟩,⟨true,49450911⟩⟩,
        ⟨⟨false,5235652⟩,⟨false,5253973⟩⟩, ⟨⟨true,563706⟩,⟨true,561234⟩⟩,
        ⟨⟨false,60665⟩,⟨false,61205⟩⟩, ⟨⟨true,6831⟩,⟨true,6510⟩⟩,
        ⟨⟨false,609⟩,⟨false,901⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5839303175381⟩,⟨false,5840825613643⟩⟩, [
        ⟨⟨false,5815736498471⟩,⟨false,5817274558882⟩⟩,
        ⟨⟨true,500773103396⟩,⟨true,500328937253⟩⟩,
        ⟨⟨false,46965976089⟩,⟨false,47032700464⟩⟩, ⟨⟨true,4643682189⟩,⟨true,4634735876⟩⟩,
        ⟨⟨false,472153008⟩,⟨false,473303573⟩⟩, ⟨⟨true,49318349⟩,⟨true,49173264⟩⟩,
        ⟨⟨false,5205365⟩,⟨false,5223648⟩⟩, ⟨⟨true,560412⟩,⟨true,557907⟩⟩,
        ⟨⟨false,60284⟩,⟨false,60871⟩⟩, ⟨⟨true,6823⟩,⟨true,6452⟩⟩,
        ⟨⟨false,590⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5839303175381⟩,⟨false,5840825613643⟩⟩,
        ⟨⟨true,503098809029⟩,⟨true,502654773625⟩⟩,
        ⟨⟨false,47202932939⟩,⟨false,47269777765⟩⟩, ⟨⟨true,4668388135⟩,⟨true,4659415753⟩⟩,
        ⟨⟨false,474765748⟩,⟨false,475920498⟩⟩, ⟨⟨true,49599059⟩,⟨true,49453367⟩⟩,
        ⟨⟨false,5235695⟩,⟨false,5254064⟩⟩, ⟨⟨true,563738⟩,⟨true,561218⟩⟩,
        ⟨⟨false,60649⟩,⟨false,61237⟩⟩, ⟨⟨true,6863⟩,⟨true,6494⟩⟩,
        ⟨⟨false,593⟩,⟨false,933⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6005753571466⟩,⟨false,6007286579798⟩⟩, [
        ⟨⟨false,5982178588980⟩,⟨false,5983727274298⟩⟩,
        ⟨⟨true,502275297989⟩,⟨true,501822398324⟩⟩,
        ⟨⟨false,46982440898⟩,⟨false,47049347020⟩⟩, ⟨⟨true,4643886495⟩,⟨true,4634936842⟩⟩,
        ⟨⟨false,472155589⟩,⟨false,473306249⟩⟩, ⟨⟨true,49318412⟩,⟨true,49173278⟩⟩,
        ⟨⟨false,5205349⟩,⟨false,5223680⟩⟩, ⟨⟨true,560444⟩,⟨true,557891⟩⟩,
        ⟨⟨false,60268⟩,⟨false,60903⟩⟩, ⟨⟨true,6855⟩,⟨true,6436⟩⟩,
        ⟨⟨false,574⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6005753571466⟩,⟨false,6007286579798⟩⟩,
        ⟨⟨true,504601104951⟩,⟨true,504148336004⟩⟩,
        ⟨⟨false,47219399058⟩,⟨false,47286425641⟩⟩, ⟨⟨true,4668592460⟩,⟨true,4659616736⟩⟩,
        ⟨⟨false,474768329⟩,⟨false,475923175⟩⟩, ⟨⟨true,49599122⟩,⟨true,49453381⟩⟩,
        ⟨⟨false,5235679⟩,⟨false,5254096⟩⟩, ⟨⟨true,563770⟩,⟨true,561202⟩⟩,
        ⟨⟨false,60633⟩,⟨false,61269⟩⟩, ⟨⟨true,6895⟩,⟨true,6478⟩⟩,
        ⟨⟨false,577⟩,⟨false,965⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6120239862028⟩,⟨false,6121780098751⟩⟩, [
        ⟨⟨false,6096661737736⟩,⟨false,6098217679393⟩⟩,
        ⟨⟨true,501591408749⟩,⟨true,501132573391⟩⟩,
        ⟨⟨false,46988656322⟩,⟨false,47055642616⟩⟩, ⟨⟨true,4643822731⟩,⟨true,4634871861⟩⟩,
        ⟨⟨false,472156272⟩,⟨false,473306992⟩⟩, ⟨⟨true,49318425⟩,⟨true,49173243⟩⟩,
        ⟨⟨false,5205333⟩,⟨false,5223712⟩⟩, ⟨⟨true,560461⟩,⟨true,557860⟩⟩,
        ⟨⟨false,60252⟩,⟨false,60935⟩⟩, ⟨⟨true,6872⟩,⟨true,6405⟩⟩,
        ⟨⟨false,558⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6120239862028⟩,⟨false,6121780098751⟩⟩,
        ⟨⟨true,503917183385⟩,⟨true,503458479021⟩⟩,
        ⟨⟨false,47225614839⟩,⟨false,47292721591⟩⟩, ⟨⟨true,4668528691⟩,⟨true,4659551749⟩⟩,
        ⟨⟨false,474769012⟩,⟨false,475923918⟩⟩, ⟨⟨true,49599135⟩,⟨true,49453346⟩⟩,
        ⟨⟨false,5235663⟩,⟨false,5254128⟩⟩, ⟨⟨true,563787⟩,⟨true,561171⟩⟩,
        ⟨⟨false,60617⟩,⟨false,61301⟩⟩, ⟨⟨true,6912⟩,⟨true,6447⟩⟩,
        ⟨⟨false,561⟩,⟨false,997⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6198331074528⟩,⟨false,6199879523544⟩⟩, [
        ⟨⟨false,6174734852866⟩,⟨false,6176299085114⟩⟩,
        ⟨⟨true,499948812969⟩,⟨true,499485878916⟩⟩,
        ⟨⟨false,47024686065⟩,⟨false,47091836059⟩⟩, ⟨⟨true,4643002205⟩,⟨true,4634045608⟩⟩,
        ⟨⟨false,472175572⟩,⟨false,473326497⟩⟩, ⟨⟨true,49317981⟩,⟨true,49172748⟩⟩,
        ⟨⟨false,5205323⟩,⟨false,5223750⟩⟩, ⟨⟨true,560477⟩,⟨true,557828⟩⟩,
        ⟨⟨false,60236⟩,⟨false,60967⟩⟩, ⟨⟨true,6888⟩,⟨true,6373⟩⟩,
        ⟨⟨false,542⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6198331074528⟩,⟨false,6199879523544⟩⟩,
        ⟨⟨true,502274175331⟩,⟨true,501811373315⟩⟩,
        ⟨⟨false,47261654284⟩,⟨false,47328924736⟩⟩, ⟨⟨true,4667707933⟩,⟨true,4658725258⟩⟩,
        ⟨⟨false,474788319⟩,⟨false,475943432⟩⟩, ⟨⟨true,49598691⟩,⟨true,49452851⟩⟩,
        ⟨⟨false,5235653⟩,⟨false,5254166⟩⟩, ⟨⟨true,563803⟩,⟨true,561139⟩⟩,
        ⟨⟨false,60601⟩,⟨false,61333⟩⟩, ⟨⟨true,6928⟩,⟨true,6415⟩⟩,
        ⟨⟨false,545⟩,⟨false,1029⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6251156136519⟩,⟨false,6252712377125⟩⟩, [
        ⟨⟨false,6227524774006⟩,⟨false,6229096888854⟩⟩,
        ⟨⟨true,498039361015⟩,⟨true,497573559543⟩⟩,
        ⟨⟨false,47094753909⟩,⟨false,47162100312⟩⟩, ⟨⟨true,4640394811⟩,⟨true,4631427493⟩⟩,
        ⟨⟨false,472273884⟩,⟨false,473425395⟩⟩, ⟨⟨true,49314248⟩,⟨true,49168943⟩⟩,
        ⟨⟨false,5205444⟩,⟨false,5223919⟩⟩, ⟨⟨true,560493⟩,⟨true,557796⟩⟩,
        ⟨⟨false,60220⟩,⟨false,60999⟩⟩, ⟨⟨true,6904⟩,⟨true,6341⟩⟩,
        ⟨⟨false,526⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6251156136519⟩,⟨false,6252712377125⟩⟩,
        ⟨⟨true,500363415700⟩,⟨true,499897747923⟩⟩,
        ⟨⟨false,47331771448⟩,⟨false,47399238308⟩⟩, ⟨⟨true,4665098656⟩,⟨true,4656105258⟩⟩,
        ⟨⟨false,474886701⟩,⟨false,476042401⟩⟩, ⟨⟨true,49594955⟩,⟨true,49449044⟩⟩,
        ⟨⟨false,5235774⟩,⟨false,5254336⟩⟩, ⟨⟨true,563819⟩,⟨true,561107⟩⟩,
        ⟨⟨false,60585⟩,⟨false,61365⟩⟩, ⟨⟨true,6944⟩,⟨true,6383⟩⟩,
        ⟨⟨false,529⟩,⟨false,1061⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6286593959253⟩,⟨false,6288156938111⟩⟩, [
        ⟨⟨false,6262915444827⟩,⟨false,6264494381924⟩⟩,
        ⟨⟨true,496221421836⟩,⟨true,495753591647⟩⟩,
        ⟨⟨false,47188811844⟩,⟨false,47256353136⟩⟩, ⟨⟨true,4635493337⟩,⟨true,4626511453⟩⟩,
        ⟨⟨false,472531083⟩,⟨false,473683632⟩⟩, ⟨⟨true,49300680⟩,⟨true,49155261⟩⟩,
        ⟨⟨false,5206142⟩,⟨false,5224668⟩⟩, ⟨⟨true,560478⟩,⟨true,557733⟩⟩,
        ⟨⟨false,60204⟩,⟨false,61031⟩⟩, ⟨⟨true,6920⟩,⟨true,6309⟩⟩,
        ⟨⟨false,510⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6286593959253⟩,⟨false,6288156938111⟩⟩,
        ⟨⟨true,498543019476⟩,⟨true,498075324909⟩⟩,
        ⟨⟨false,47425958328⟩,⟨false,47493620085⟩⟩, ⟨⟨true,4660190371⟩,⟨true,4651182397⟩⟩,
        ⟨⟨false,475144264⟩,⟨false,476301002⟩⟩, ⟨⟨true,49581369⟩,⟨true,49435344⟩⟩,
        ⟨⟨false,5236474⟩,⟨false,5255085⟩⟩, ⟨⟨true,563804⟩,⟨true,561044⟩⟩,
        ⟨⟨false,60569⟩,⟨false,61397⟩⟩, ⟨⟨true,6960⟩,⟨true,6351⟩⟩,
        ⟨⟨false,513⟩,⟨false,1093⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6310170669878⟩,⟨false,6311739144428⟩⟩, [
        ⟨⟨false,6286439575252⟩,⟨false,6288024076701⟩⟩,
        ⟨⟨true,494654022145⟩,⟨true,494184744431⟩⟩,
        ⟨⟨false,47293696425⟩,⟨false,47361413626⟩⟩, ⟨⟨true,4628444386⟩,⟨true,4619445602⟩⟩,
        ⟨⟨false,473006838⟩,⟨false,474160894⟩⟩, ⟨⟨true,49268457⟩,⟨true,49122866⟩⟩,
        ⟨⟨false,5208312⟩,⟨false,5226896⟩⟩, ⟨⟨true,560351⟩,⟨true,557558⟩⟩,
        ⟨⟨false,60190⟩,⟨false,61065⟩⟩, ⟨⟨true,6936⟩,⟨true,6277⟩⟩,
        ⟨⟨false,494⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6310170669878⟩,⟨false,6311739144428⟩⟩,
        ⟨⟨true,496972086134⟩,⟨true,496502945865⟩⟩,
        ⟨⟨false,47531081421⟩,⟨false,47598919123⟩⟩, ⟨⟨true,4653125253⟩,⟨true,4644100367⟩⟩,
        ⟨⟨false,475621119⟩,⟨false,476779368⟩⟩, ⟨⟨true,49549070⟩,⟨true,49402875⟩⟩,
        ⟨⟨false,5238653⟩,⟨false,5257318⟩⟩, ⟨⟨true,563677⟩,⟨true,560869⟩⟩,
        ⟨⟨false,60555⟩,⟨false,61431⟩⟩, ⟨⟨true,6976⟩,⟨true,6319⟩⟩,
        ⟨⟨false,497⟩,⟨false,1125⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6325726334088⟩,⟨false,6327299107664⟩⟩, [
        ⟨⟨false,6301942873638⟩,⟨false,6303531725715⟩⟩,
        ⟨⟨true,493383452992⟩,⟨true,492913126975⟩⟩,
        ⟨⟨false,47398123042⟩,⟨false,47465990486⟩⟩, ⟨⟨true,4619836827⟩,⟨true,4610820495⟩⟩,
        ⟨⟨false,473718369⟩,⟨false,474874309⟩⟩, ⟨⟨true,49209492⟩,⟨true,49063668⟩⟩,
        ⟨⟨false,5213193⟩,⟨false,5231841⟩⟩, ⟨⟨true,559965⟩,⟨true,557122⟩⟩,
        ⟨⟨false,60200⟩,⟨false,61124⟩⟩, ⟨⟨true,6952⟩,⟨true,6245⟩⟩,
        ⟨⟨false,478⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6325726334088⟩,⟨false,6327299107664⟩⟩,
        ⟨⟨true,495697200583⟩,⟨true,495227013695⟩⟩,
        ⟨⟨false,47635864847⟩,⟨false,47703852873⟩⟩, ⟨⟨true,4644488113⟩,⟨true,4635445659⟩⟩,
        ⟨⟨false,476335107⟩,⟨false,477495247⟩⟩, ⟨⟨true,49489900⟩,⟨true,49343469⟩⟩,
        ⟨⟨false,5243549⟩,⟨false,5262280⟩⟩, ⟨⟨true,563289⟩,⟨true,560433⟩⟩,
        ⟨⟨false,60566⟩,⟨false,61490⟩⟩, ⟨⟨true,6992⟩,⟨true,6287⟩⟩,
        ⟨⟨false,481⟩,⟨false,1157⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6335904817435⟩,⟨false,6337480847514⟩⟩, [
        ⟨⟨false,6312073099596⟩,⟨false,6313665244380⟩⟩,
        ⟨⟨true,492397350590⟩,⟨true,491926251960⟩⟩,
        ⟨⟨false,47494308921⟩,⟨false,47562300098⟩⟩, ⟨⟨true,4610435380⟩,⟨true,4601402114⟩⟩,
        ⟨⟨false,474639185⟩,⟨false,475797258⟩⟩, ⟨⟨true,49119139⟩,⟨true,48973018⟩⟩,
        ⟨⟨false,5222057⟩,⟨false,5240782⟩⟩, ⟨⟨true,559114⟩,⟨true,556220⟩⟩,
        ⟨⟨false,60262⟩,⟨false,61234⟩⟩, ⟨⟨true,6968⟩,⟨true,6213⟩⟩,
        ⟨⟨false,462⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6335904817435⟩,⟨false,6337480847514⟩⟩,
        ⟨⟨true,494706381284⟩,⟨true,494235423010⟩⟩,
        ⟨⟨false,47732512714⟩,⟨false,47800624610⟩⟩, ⟨⟨true,4635041321⟩,⟨true,4625981900⟩⟩,
        ⟨⟨false,477260385⟩,⟨false,478422660⟩⟩, ⟨⟨true,49399106⟩,⟨true,49252379⟩⟩,
        ⟨⟨false,5252455⟩,⟨false,5271262⟩⟩, ⟨⟨true,562434⟩,⟨true,559526⟩⟩,
        ⟨⟨false,60629⟩,⟨false,61601⟩⟩, ⟨⟨true,7008⟩,⟨true,6255⟩⟩,
        ⟨⟨false,465⟩,⟨false,1189⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6342509724997⟩,⟨false,6344088158125⟩⟩, [
        ⟨⟨false,6318636024489⟩,⟨false,6320230596065⟩⟩,
        ⟨⟨true,491657100957⟩,⟨true,491185435413⟩⟩,
        ⟨⟨false,47577932072⟩,⟨false,47646022396⟩⟩, ⟨⟨true,4600974280⟩,⟨true,4591925524⟩⟩,
        ⟨⟨false,475711261⟩,⟨false,476871597⟩⟩, ⟨⟨true,48997488⟩,⟨true,48851019⟩⟩,
        ⟨⟨false,5235863⟩,⟨false,5254677⟩⟩, ⟨⟨true,557562⟩,⟨true,554617⟩⟩,
        ⟨⟨false,60417⟩,⟨false,61438⟩⟩, ⟨⟨true,6972⟩,⟨true,6168⟩⟩,
        ⟨⟨false,446⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6342509724997⟩,⟨false,6344088158125⟩⟩,
        ⟨⟨true,493961381620⟩,⟨true,493489857130⟩⟩,
        ⟨⟨false,47816674119⟩,⟨false,47884885337⟩⟩, ⟨⟨true,4625519132⟩,⟨true,4616444176⟩⟩,
        ⟨⟨false,478339404⟩,⟨false,479503950⟩⟩, ⟨⟨true,49276662⟩,⟨true,49129587⟩⟩,
        ⟨⟨false,5266352⟩,⟨false,5285247⟩⟩, ⟨⟨true,560874⟩,⟨true,557912⟩⟩,
        ⟨⟨false,60785⟩,⟨false,61805⟩⟩, ⟨⟨true,7011⟩,⟨true,6210⟩⟩,
        ⟨⟨false,449⟩,⟨false,1221⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5341201438833⟩,⟨false,5347634998523⟩⟩, [
        ⟨⟨false,5308624690697⟩,⟨false,5315062674168⟩⟩,
        ⟨⟨true,587547535680⟩,⟨true,586392573713⟩⟩,
        ⟨⟨false,64860349387⟩,⟨false,65037876740⟩⟩, ⟨⟨true,7208960463⟩,⟨true,7183707841⟩⟩,
        ⟨⟨false,796691010⟩,⟨false,800120223⟩⟩, ⟨⟨true,88921506⟩,⟨true,88469894⟩⟩,
        ⟨⟨false,9836862⟩,⟨false,9895090⟩⟩, ⟨⟨true,1102528⟩,⟨true,1095114⟩⟩,
        ⟨⟨false,122052⟩,⟨false,123016⟩⟩, ⟨⟨true,13760⟩,⟨true,13603⟩⟩,
        ⟨⟨false,1497⟩,⟨false,1564⟩⟩, ⟨⟨true,200⟩,⟨true,142⟩⟩], [
        ⟨⟨false,5341201438833⟩,⟨false,5347634998523⟩⟩,
        ⟨⟨true,591157963700⟩,⟨true,590000689976⟩⟩,
        ⟨⟨false,65260501596⟩,⟨false,65438600278⟩⟩, ⟨⟨true,7253495297⟩,⟨true,7228143777⟩⟩,
        ⟨⟨false,801631838⟩,⟨false,805076039⟩⟩, ⟨⟨true,89473684⟩,⟨true,89019961⟩⟩,
        ⟨⟨false,9898178⟩,⟨false,9956690⟩⟩, ⟨⟨true,1109408⟩,⟨true,1101957⟩⟩,
        ⟨⟨false,122818⟩,⟨false,123784⟩⟩, ⟨⟨true,13847⟩,⟨true,13689⟩⟩,
        ⟨⟨false,1506⟩,⟨false,1571⟩⟩, ⟨⟨true,201⟩,⟨true,142⟩⟩, ⟨⟨true,8⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8718341382844⟩,⟨false,8728341434128⟩⟩, [
        ⟨⟨false,8670102673985⟩,⟨false,8680113227167⟩⟩,
        ⟨⟨true,911728211028⟩,⟨true,909962659443⟩⟩,
        ⟨⟨false,96062505332⟩,⟨false,96325060313⟩⟩, ⟨⟨true,10233923647⟩,⟨true,10197889250⟩⟩,
        ⟨⟨false,1088374354⟩,⟨false,1093099563⟩⟩, ⟨⟨true,117346801⟩,⟨true,116744640⟩⟩,
        ⟨⟨false,12582320⟩,⟨false,12657653⟩⟩, ⟨⟨true,1371473⟩,⟨true,1362123⟩⟩,
        ⟨⟨false,148047⟩,⟨false,149258⟩⟩, ⟨⟨true,16345⟩,⟨true,16117⟩⟩,
        ⟨⟨false,1720⟩,⟨false,1840⟩⟩, ⟨⟨true,250⟩,⟨true,140⟩⟩], [
        ⟨⟨false,8718341382844⟩,⟨false,8728341434128⟩⟩,
        ⟨⟨true,916852322238⟩,⟨true,915083759341⟩⟩,
        ⟨⟨false,96609070614⟩,⟨false,96872391136⟩⟩, ⟨⟨true,10292682650⟩,⟨true,10256518065⟩⟩,
        ⟨⟨false,1094693323⟩,⟨false,1099437780⟩⟩, ⟨⟨true,118033553⟩,⟨true,117428747⟩⟩,
        ⟨⟨false,12656696⟩,⟨false,12732376⟩⟩, ⟨⟨true,1379634⟩,⟨true,1370241⟩⟩,
        ⟨⟨false,148938⟩,⟨false,150150⟩⟩, ⟨⟨true,16447⟩,⟨true,16216⟩⟩,
        ⟨⟨false,1729⟩,⟨false,1847⟩⟩, ⟨⟨true,251⟩,⟨true,140⟩⟩, ⟨⟨true,24⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10835229786756⟩,⟨false,10847151323205⟩⟩, [
        ⟨⟨false,10779860662908⟩,⟨false,10791797545551⟩⟩,
        ⟨⟨true,1084987703222⟩,⟨true,1082905586291⟩⟩,
        ⟨⟨false,110274588067⟩,⟨false,110576459038⟩⟩,
        ⟨⟨true,11409073515⟩,⟨true,11368682533⟩⟩, ⟨⟨false,1185057394⟩,⟨false,1190236526⟩⟩,
        ⟨⟨true,125395206⟩,⟨true,124747489⟩⟩, ⟨⟨false,13246264⟩,⟨false,13326076⟩⟩,
        ⟨⟨true,1427123⟩,⟨true,1417315⟩⟩, ⟨⟨false,152625⟩,⟨false,153923⟩⟩,
        ⟨⟨true,16759⟩,⟨true,16475⟩⟩, ⟨⟨false,1726⟩,⟨false,1897⟩⟩, ⟨⟨true,282⟩,⟨true,124⟩⟩], [
        ⟨⟨false,10835229786756⟩,⟨false,10847151323205⟩⟩,
        ⟨⟨true,1090699384349⟩,⟨true,1088614094850⟩⟩,
        ⟨⟨false,110869661374⟩,⟨false,111172358361⟩⟩,
        ⟨⟨true,11471856744⟩,⟨true,11431326596⟩⟩, ⟨⟨false,1191709494⟩,⟨false,1196908950⟩⟩,
        ⟨⟨true,126109771⟩,⟨true,125459302⟩⟩, ⟨⟨false,13322948⟩,⟨false,13403122⟩⟩,
        ⟨⟨true,1435481⟩,⟨true,1425625⟩⟩, ⟨⟨false,153532⟩,⟨false,154828⟩⟩,
        ⟨⟨true,16861⟩,⟨true,16576⟩⟩, ⟨⟨false,1735⟩,⟨false,1904⟩⟩, ⟨⟨true,283⟩,⟨true,124⟩⟩,
        ⟨⟨true,40⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12150714105078⟩,⟨false,12163634605699⟩⟩, [
        ⟨⟨false,12092325181075⟩,⟨false,12105264167614⟩⟩,
        ⟨⟨true,1173877282084⟩,⟨true,1171633741756⟩⟩,
        ⟨⟨false,116295289443⟩,⟨false,116614628669⟩⟩,
        ⟨⟨true,11820742355⟩,⟨true,11778707139⟩⟩, ⟨⟨false,1213080057⟩,⟨false,1218403419⟩⟩,
        ⟨⟨true,127329115⟩,⟨true,126669241⟩⟩, ⟨⟨false,13378480⟩,⟨false,13459314⟩⟩,
        ⟨⟨true,1436350⟩,⟨true,1426423⟩⟩, ⟨⟨false,153234⟩,⟨false,154586⟩⟩,
        ⟨⟨true,16828⟩,⟨true,16494⟩⟩, ⟨⟨false,1710⟩,⟨false,1929⟩⟩, ⟨⟨true,314⟩,⟨true,108⟩⟩], [
        ⟨⟨false,12150714105078⟩,⟨false,12163634605699⟩⟩,
        ⟨⟨true,1179794634606⟩,⟨true,1177547907298⟩⟩,
        ⟨⟨false,116904418237⟩,⟨false,117224600420⟩⟩,
        ⟨⟨true,11884491784⟩,⟨true,11842315121⟩⟩, ⟨⟨false,1219798483⟩,⟨false,1225142403⟩⟩,
        ⟨⟨true,128048282⟩,⟨true,127385632⟩⟩, ⟨⟨false,13455481⟩,⟨false,13536680⟩⟩,
        ⟨⟨true,1444729⟩,⟨true,1434755⟩⟩, ⟨⟨false,154141⟩,⟨false,155492⟩⟩,
        ⟨⟨true,16930⟩,⟨true,16595⟩⟩, ⟨⟨false,1719⟩,⟨false,1936⟩⟩, ⟨⟨true,315⟩,⟨true,108⟩⟩,
        ⟨⟨true,56⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12961137912604⟩,⟨false,12974553708472⟩⟩, [
        ⟨⟨false,12901595307236⟩,⟨false,12915031332947⟩⟩,
        ⟨⟨true,1216973286772⟩,⟨true,1214648669828⟩⟩,
        ⟨⟨false,118595555107⟩,⟨false,118922245175⟩⟩,
        ⟨⟨true,11945038445⟩,⟨true,11902440590⟩⟩, ⟨⟨false,1219773490⟩,⟨false,1225136643⟩⟩,
        ⟨⟨true,127695866⟩,⟨true,127033272⟩⟩, ⟨⟨false,13398367⟩,⟨false,13479408⟩⟩,
        ⟨⟨true,1437478⟩,⟨true,1427492⟩⟩, ⟨⟨false,153271⟩,⟨false,154671⟩⟩,
        ⟨⟨true,16860⟩,⟨true,16478⟩⟩, ⟨⟨false,1694⟩,⟨false,1961⟩⟩, ⟨⟨true,346⟩,⟨true,92⟩⟩], [
        ⟨⟨false,12961137912604⟩,⟨false,12974553708472⟩⟩,
        ⟨⟨true,1222952687481⟩,⟨true,1220624893099⟩⟩,
        ⟨⟨false,119208040969⟩,⟨false,119535578162⟩⟩,
        ⟨⟨true,12008970954⟩,⟨true,11966231158⟩⟩, ⟨⟨false,1226501902⟩,⟨false,1231885647⟩⟩,
        ⟨⟨true,128415584⟩,⟨true,127750212⟩⟩, ⟨⟨false,13475398⟩,⟨false,13556806⟩⟩,
        ⟨⟨true,1445859⟩,⟨true,1435826⟩⟩, ⟨⟨false,154178⟩,⟨false,155577⟩⟩,
        ⟨⟨true,16962⟩,⟨true,16579⟩⟩, ⟨⟨false,1703⟩,⟨false,1968⟩⟩, ⟨⟨true,347⟩,⟨true,92⟩⟩,
        ⟨⟨true,72⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13456106352994⟩,⟨false,13469751316252⟩⟩, [
        ⟨⟨false,13396189356424⟩,⟨false,13409855377306⟩⟩,
        ⟨⟨true,1236114244340⟩,⟨true,1233749255996⟩⟩,
        ⟨⟨false,119341786014⟩,⟨false,119671333902⟩⟩,
        ⟨⟨true,11974679572⟩,⟨true,11931916230⟩⟩, ⟨⟨false,1220949761⟩,⟨false,1226321726⟩⟩,
        ⟨⟨true,127743719⟩,⟨true,127080646⟩⟩, ⟨⟨false,13400271⟩,⟨false,13481376⟩⟩,
        ⟨⟨true,1437581⟩,⟨true,1427546⟩⟩, ⟨⟨false,153255⟩,⟨false,154703⟩⟩,
        ⟨⟨true,16892⟩,⟨true,16462⟩⟩, ⟨⟨false,1678⟩,⟨false,1993⟩⟩, ⟨⟨true,378⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13456106352994⟩,⟨false,13469751316252⟩⟩,
        ⟨⟨true,1242108427188⟩,⟨true,1239740267334⟩⟩,
        ⟨⟨false,119954862016⟩,⟨false,120285257901⟩⟩,
        ⟨⟨true,12038635941⟩,⟨true,11995730572⟩⟩, ⟨⟨false,1227679135⟩,⟨false,1233071702⟩⟩,
        ⟨⟨true,128463475⟩,⟨true,127797626⟩⟩, ⟨⟨false,13477303⟩,⟨false,13558776⟩⟩,
        ⟨⟨true,1445963⟩,⟨true,1435880⟩⟩, ⟨⟨false,154162⟩,⟨false,155609⟩⟩,
        ⟨⟨true,16994⟩,⟨true,16563⟩⟩, ⟨⟨false,1687⟩,⟨false,2000⟩⟩, ⟨⟨true,379⟩,⟨true,76⟩⟩,
        ⟨⟨true,88⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13755802823784⟩,⟨false,13769542162379⟩⟩, [
        ⟨⟨false,13695796480547⟩,⟨false,13709557189001⟩⟩,
        ⟨⟨true,1243325735511⟩,⟨true,1240940570550⟩⟩,
        ⟨⟨false,119519655816⟩,⟨false,119850167441⟩⟩,
        ⟨⟨true,11979234287⟩,⟨true,11936434078⟩⟩, ⟨⟨false,1221067160⟩,⟨false,1226440450⟩⟩,
        ⟨⟨true,127746893⟩,⟨true,127083738⟩⟩, ⟨⟨false,13400332⟩,⟨false,13481485⟩⟩,
        ⟨⟨true,1437613⟩,⟨true,1427530⟩⟩, ⟨⟨false,153239⟩,⟨false,154735⟩⟩,
        ⟨⟨true,16924⟩,⟨true,16446⟩⟩, ⟨⟨false,1662⟩,⟨false,2025⟩⟩, ⟨⟨true,410⟩,⟨true,60⟩⟩], [
        ⟨⟨false,13755802823784⟩,⟨false,13769542162379⟩⟩,
        ⟨⟨true,1249322186163⟩,⟨true,1246933851122⟩⟩,
        ⟨⟨false,120132790787⟩,⟨false,120464150552⟩⟩,
        ⟨⟨true,12043192228⟩,⟨true,12000249980⟩⟩, ⟨⟨false,1227796575⟩,⟨false,1233190469⟩⟩,
        ⟨⟨true,128466650⟩,⟨true,127800719⟩⟩, ⟨⟨false,13477364⟩,⟨false,13558885⟩⟩,
        ⟨⟨true,1445995⟩,⟨true,1435864⟩⟩, ⟨⟨false,154146⟩,⟨false,155641⟩⟩,
        ⟨⟨true,17026⟩,⟨true,16547⟩⟩, ⟨⟨false,1671⟩,⟨false,2032⟩⟩, ⟨⟨true,411⟩,⟨true,60⟩⟩,
        ⟨⟨true,104⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13935700083977⟩,⟨false,13949469444435⟩⟩, [
        ⟨⟨false,13875684270810⟩,⟨false,13889475065133⟩⟩,
        ⟨⟨true,1245009810885⟩,⟨true,1242614326093⟩⟩,
        ⟨⟨false,119538421404⟩,⟨false,119869152098⟩⟩,
        ⟨⟨true,11979469873⟩,⟨true,11936665598⟩⟩, ⟨⟨false,1221070161⟩,⟨false,1226443557⟩⟩,
        ⟨⟨true,127746962⟩,⟨true,127083758⟩⟩, ⟨⟨false,13400316⟩,⟨false,13481517⟩⟩,
        ⟨⟨true,1437645⟩,⟨true,1427514⟩⟩, ⟨⟨false,153223⟩,⟨false,154767⟩⟩,
        ⟨⟨true,16956⟩,⟨true,16430⟩⟩, ⟨⟨false,1646⟩,⟨false,2057⟩⟩, ⟨⟨true,442⟩,⟨true,44⟩⟩], [
        ⟨⟨false,13935700083977⟩,⟨false,13949469444435⟩⟩,
        ⟨⟨true,1251006378325⟩,⟨true,1248607723439⟩⟩,
        ⟨⟨false,120151557893⟩,⟨false,120483136743⟩⟩,
        ⟨⟨true,12043427834⟩,⟨true,12000481521⟩⟩, ⟨⟨false,1227799576⟩,⟨false,1233193577⟩⟩,
        ⟨⟨true,128466719⟩,⟨true,127800739⟩⟩, ⟨⟨false,13477348⟩,⟨false,13558917⟩⟩,
        ⟨⟨true,1446027⟩,⟨true,1435848⟩⟩, ⟨⟨false,154130⟩,⟨false,155673⟩⟩,
        ⟨⟨true,17058⟩,⟨true,16531⟩⟩, ⟨⟨false,1655⟩,⟨false,2064⟩⟩, ⟨⟨true,443⟩,⟨true,44⟩⟩,
        ⟨⟨true,120⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14042747495409⟩,⟨false,14056533721437⟩⟩, [
        ⟨⟨false,13982729115684⟩,⟨false,13996536801468⟩⟩,
        ⟨⟨true,1244429443269⟩,⟨true,1242028017889⟩⟩,
        ⟨⟨false,119543492253⟩,⟨false,119874295484⟩⟩,
        ⟨⟨true,11979420043⟩,⟨true,11936614721⟩⟩, ⟨⟨false,1221070668⟩,⟨false,1226444122⟩⟩,
        ⟨⟨true,127746977⟩,⟨true,127083725⟩⟩, ⟨⟨false,13400300⟩,⟨false,13481549⟩⟩,
        ⟨⟨true,1437662⟩,⟨true,1427483⟩⟩, ⟨⟨false,153207⟩,⟨false,154799⟩⟩,
        ⟨⟨true,16973⟩,⟨true,16399⟩⟩, ⟨⟨false,1630⟩,⟨false,2089⟩⟩, ⟨⟨true,459⟩,⟨true,13⟩⟩], [
        ⟨⟨false,14042747495409⟩,⟨false,14056533721437⟩⟩,
        ⟨⟨true,1250425985414⟩,⟨true,1248021390175⟩⟩,
        ⟨⟨false,120156629009⟩,⟨false,120488280395⟩⟩,
        ⟨⟨true,12043378002⟩,⟨true,12000430642⟩⟩, ⟨⟨false,1227800083⟩,⟨false,1233194143⟩⟩,
        ⟨⟨true,128466734⟩,⟨true,127800706⟩⟩, ⟨⟨false,13477332⟩,⟨false,13558949⟩⟩,
        ⟨⟨true,1446044⟩,⟨true,1435817⟩⟩, ⟨⟨false,154114⟩,⟨false,155705⟩⟩,
        ⟨⟨true,17075⟩,⟨true,16500⟩⟩, ⟨⟨false,1639⟩,⟨false,2096⟩⟩, ⟨⟨true,460⟩,⟨true,13⟩⟩,
        ⟨⟨true,136⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14105891222992⟩,⟨false,14119697389980⟩⟩, [
        ⟨⟨false,14045859208768⟩,⟨false,14059686903408⟩⟩,
        ⟨⟨true,1243148960329⟩,⟨true,1240743584997⟩⟩,
        ⟨⟨false,119570615251⟩,⟨false,119901567875⟩⟩,
        ⟨⟨true,11978822463⟩,⟨true,11936012247⟩⟩, ⟨⟨false,1221084280⟩,⟨false,1226457918⟩⟩,
        ⟨⟨true,127746681⟩,⟨true,127083377⟩⟩, ⟨⟨false,13400287⟩,⟨false,13481584⟩⟩,
        ⟨⟨true,1437678⟩,⟨true,1427451⟩⟩, ⟨⟨false,153191⟩,⟨false,154831⟩⟩,
        ⟨⟨true,16989⟩,⟨true,16367⟩⟩, ⟨⟨false,1614⟩,⟨false,2121⟩⟩, ⟨⟨true,475⟩,⟨false,19⟩⟩], [
        ⟨⟨false,14105891222992⟩,⟨false,14119697389980⟩⟩,
        ⟨⟨true,1249145202028⟩,⟨true,1246736657624⟩⟩,
        ⟨⟨false,120183758862⟩,⟨false,120515559635⟩⟩,
        ⟨⟨true,12042780263⟩,⟨true,11999828006⟩⟩, ⟨⟨false,1227813698⟩,⟨false,1233207943⟩⟩,
        ⟨⟨true,128466438⟩,⟨true,127800358⟩⟩, ⟨⟨false,13477319⟩,⟨false,13558984⟩⟩,
        ⟨⟨true,1446060⟩,⟨true,1435785⟩⟩, ⟨⟨false,154098⟩,⟨false,155737⟩⟩,
        ⟨⟨true,17091⟩,⟨true,16468⟩⟩, ⟨⟨false,1623⟩,⟨false,2128⟩⟩, ⟨⟨true,476⟩,⟨false,19⟩⟩,
        ⟨⟨true,152⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14142816358223⟩,⟨false,14156640196527⟩⟩, [
        ⟨⟨false,14082761025292⟩,⟨false,14096606460398⟩⟩,
        ⟨⟨true,1241849086484⟩,⟨true,1239440967979⟩⟩,
        ⟨⟨false,119617080320⟩,⟨false,119948208299⟩⟩,
        ⟨⟨true,11977137385⟩,⟨true,11934318166⟩⟩, ⟨⟨false,1221146221⟩,⟨false,1226520330⟩⟩,
        ⟨⟨true,127744397⟩,⟨true,127081024⟩⟩, ⟨⟨false,13400352⟩,⟨false,13481698⟩⟩,
        ⟨⟨true,1437694⟩,⟨true,1427419⟩⟩, ⟨⟨false,153175⟩,⟨false,154863⟩⟩,
        ⟨⟨true,17005⟩,⟨true,16335⟩⟩, ⟨⟨false,1598⟩,⟨false,2153⟩⟩, ⟨⟨true,491⟩,⟨false,51⟩⟩], [
        ⟨⟨false,14142816358223⟩,⟨false,14156640196527⟩⟩,
        ⟨⟨true,1247844482589⟩,⟨true,1245433196052⟩⟩,
        ⟨⟨false,120230255027⟩,⟨false,120562231158⟩⟩,
        ⟨⟨true,12041094028⟩,⟨true,11998132765⟩⟩, ⟨⟨false,1227875682⟩,⟨false,1233270400⟩⟩,
        ⟨⟨true,128464153⟩,⟨true,127798005⟩⟩, ⟨⟨false,13477384⟩,⟨false,13559098⟩⟩,
        ⟨⟨true,1446076⟩,⟨true,1435753⟩⟩, ⟨⟨false,154082⟩,⟨false,155769⟩⟩,
        ⟨⟨true,17107⟩,⟨true,16436⟩⟩, ⟨⟨false,1607⟩,⟨false,2160⟩⟩, ⟨⟨true,492⟩,⟨false,51⟩⟩,
        ⟨⟨true,168⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14164223160786⟩,⟨false,14178060824912⟩⟩, [
        ⟨⟨false,14104140555276⟩,⟨false,14117999869923⟩⟩,
        ⟨⟨true,1240774829769⟩,⟨true,1238364764083⟩⟩,
        ⟨⟨false,119671451881⟩,⟨false,120002748276⟩⟩,
        ⟨⟨true,11974365278⟩,⟨true,11931534060⟩⟩, ⟨⟨false,1221288558⟩,⟨false,1226663493⟩⟩,
        ⟨⟨true,127737059⟩,⟨true,127073589⟩⟩, ⟨⟨false,13400710⟩,⟨false,13482109⟩⟩,
        ⟨⟨true,1437698⟩,⟨true,1427375⟩⟩, ⟨⟨false,153159⟩,⟨false,154895⟩⟩,
        ⟨⟨true,17021⟩,⟨true,16303⟩⟩, ⟨⟨false,1582⟩,⟨false,2185⟩⟩, ⟨⟨true,507⟩,⟨false,83⟩⟩], [
        ⟨⟨false,14164223160786⟩,⟨false,14178060824912⟩⟩,
        ⟨⟨true,1246768835453⟩,⟨true,1244355602630⟩⟩,
        ⟨⟨false,120284697991⟩,⟨false,120616842577⟩⟩,
        ⟨⟨true,12038318227⟩,⟨true,11995344960⟩⟩, ⟨⟨false,1228018210⟩,⟨false,1233413755⟩⟩,
        ⟨⟨true,128456805⟩,⟨true,127790559⟩⟩, ⟨⟨false,13477742⟩,⟨false,13559511⟩⟩,
        ⟨⟨true,1446080⟩,⟨true,1435709⟩⟩, ⟨⟨false,154066⟩,⟨false,155801⟩⟩,
        ⟨⟨true,17123⟩,⟨true,16404⟩⟩, ⟨⟨false,1591⟩,⟨false,2192⟩⟩, ⟨⟨true,508⟩,⟨false,83⟩⟩,
        ⟨⟨true,184⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14176526396422⟩,⟨false,14190374120592⟩⟩, [
        ⟨⟨false,14116417381585⟩,⟨false,14130286791430⟩⟩,
        ⟨⟨true,1239972576190⟩,⟨true,1237561100066⟩⟩,
        ⟨⟨false,119724104252⟩,⟨false,120055547722⟩⟩,
        ⟨⟨true,11970894501⟩,⟨true,11928050005⟩⟩, ⟨⟨false,1221518333⟩,⟨false,1226894409⟩⟩,
        ⟨⟨true,127721804⟩,⟨true,127058198⟩⟩, ⟨⟨false,13401708⟩,⟨false,13483160⟩⟩,
        ⟨⟨true,1437653⟩,⟨true,1427282⟩⟩, ⟨⟨false,153143⟩,⟨false,154927⟩⟩,
        ⟨⟨true,17037⟩,⟨true,16271⟩⟩, ⟨⟨false,1566⟩,⟨false,2217⟩⟩, ⟨⟨true,523⟩,⟨false,115⟩⟩], [
        ⟨⟨false,14176526396422⟩,⟨false,14190374120592⟩⟩,
        ⟨⟨true,1245964840962⟩,⟨true,1243550198278⟩⟩,
        ⟨⟨false,120337465619⟩,⟨false,120669757367⟩⟩,
        ⟨⟨true,12034839787⟩,⟨true,11991853227⟩⟩, ⟨⟨false,1228248497⟩,⟨false,1233645185⟩⟩,
        ⟨⟨true,128441515⟩,⟨true,127775133⟩⟩, ⟨⟨false,13478740⟩,⟨false,13560564⟩⟩,
        ⟨⟨true,1446035⟩,⟨true,1435616⟩⟩, ⟨⟨false,154050⟩,⟨false,155833⟩⟩,
        ⟨⟨true,17139⟩,⟨true,16372⟩⟩, ⟨⟨false,1575⟩,⟨false,2224⟩⟩, ⟨⟨true,524⟩,⟨false,115⟩⟩,
        ⟨⟨true,200⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14183536504413⟩,⟨false,14197391196723⟩⟩, [
        ⟨⟨false,14123404692804⟩,⟨false,14137281090318⟩⟩,
        ⟨⟨true,1239409924579⟩,⟨true,1236997431719⟩⟩,
        ⟨⟨false,119769542804⟩,⟨false,120101107299⟩⟩,
        ⟨⟨true,11967214332⟩,⟨true,11924356704⟩⟩, ⟨⟨false,1221817259⟩,⟨false,1227194691⟩⟩,
        ⟨⟨true,127697472⟩,⟨true,127033693⟩⟩, ⟨⟨false,13403675⟩,⟨false,13485186⟩⟩,
        ⟨⟨true,1437515⟩,⟨true,1427096⟩⟩, ⟨⟨false,153131⟩,⟨false,154964⟩⟩,
        ⟨⟨true,17053⟩,⟨true,16239⟩⟩, ⟨⟨false,1550⟩,⟨false,2249⟩⟩, ⟨⟨true,539⟩,⟨false,147⟩⟩], [
        ⟨⟨false,14183536504413⟩,⟨false,14197391196723⟩⟩,
        ⟨⟨true,1245400342925⟩,⟨true,1242984683513⟩⟩,
        ⟨⟨false,120383054151⟩,⟨false,120715467068⟩⟩,
        ⟨⟨true,12031147400⟩,⟨true,11988147687⟩⟩, ⟨⟨false,1228548422⟩,⟨false,1233946468⟩⟩,
        ⟨⟨true,128417103⟩,⟨true,127750546⟩⟩, ⟨⟨false,13480713⟩,⟨false,13562596⟩⟩,
        ⟨⟨true,1445897⟩,⟨true,1435428⟩⟩, ⟨⟨false,154038⟩,⟨false,155870⟩⟩,
        ⟨⟨true,17155⟩,⟨true,16340⟩⟩, ⟨⟨false,1559⟩,⟨false,2256⟩⟩, ⟨⟨true,540⟩,⟨false,147⟩⟩,
        ⟨⟨true,216⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14187496255632⟩,⟨false,14201355600185⟩⟩, [
        ⟨⟨false,14127346256563⟩,⟨false,14141227314938⟩⟩,
        ⟨⟨true,1239032401661⟩,⟨true,1236619190009⟩⟩,
        ⟨⟨false,119805776961⟩,⟨false,120137437253⟩⟩,
        ⟨⟨true,11963729477⟩,⟨true,11920859819⟩⟩, ⟨⟨false,1222153110⟩,⟨false,1227531993⟩⟩,
        ⟨⟨true,127665059⟩,⟨true,127001068⟩⟩, ⟨⟨false,13406790⟩,⟨false,13488367⟩⟩,
        ⟨⟨true,1437234⟩,⟨true,1426764⟩⟩, ⟨⟨false,153137⟩,⟨false,155018⟩⟩,
        ⟨⟨true,17069⟩,⟨true,16207⟩⟩, ⟨⟨false,1534⟩,⟨false,2281⟩⟩, ⟨⟨true,555⟩,⟨false,179⟩⟩], [
        ⟨⟨false,14187496255632⟩,⟨false,14201355600185⟩⟩,
        ⟨⟨true,1245021070745⟩,⟨true,1242604692055⟩⟩,
        ⟨⟨false,120419456901⟩,⟨false,120751965794⟩⟩,
        ⟨⟨true,12027646261⟩,⟨true,11984634489⟩⟩, ⟨⟨false,1228885845⟩,⟨false,1234285351⟩⟩,
        ⟨⟨true,128384537⟩,⟨true,127717769⟩⟩, ⟨⟨false,13483842⟩,⟨false,13565793⟩⟩,
        ⟨⟨true,1445616⟩,⟨true,1435096⟩⟩, ⟨⟨false,154044⟩,⟨false,155924⟩⟩,
        ⟨⟨true,17171⟩,⟨true,16308⟩⟩, ⟨⟨false,1543⟩,⟨false,2288⟩⟩, ⟨⟨true,556⟩,⟨false,179⟩⟩,
        ⟨⟨true,232⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14189713680527⟩,⟨false,14203576041405⟩⟩, [
        ⟨⟨false,14129549994828⟩,⟨false,14143434071489⟩⟩,
        ⟨⟨true,1238787540129⟩,⟨true,1236373831413⟩⟩,
        ⟨⟨false,119833026341⟩,⟨false,120164760305⟩⟩,
        ⟨⟨true,11960692343⟩,⟨true,11917812295⟩⟩, ⟨⟨false,1222492136⟩,⟨false,1227872453⟩⟩,
        ⟨⟨true,127627176⟩,⟨true,126962954⟩⟩, ⟨⟨false,13411008⟩,⟨false,13492660⟩⟩,
        ⟨⟨true,1436782⟩,⟨true,1426261⟩⟩, ⟨⟨false,153166⟩,⟨false,155095⟩⟩,
        ⟨⟨true,17085⟩,⟨true,16175⟩⟩, ⟨⟨false,1518⟩,⟨false,2313⟩⟩, ⟨⟨true,571⟩,⟨false,211⟩⟩], [
        ⟨⟨false,14189713680527⟩,⟨false,14203576041405⟩⟩,
        ⟨⟨true,1244774683703⟩,⟨true,1242357807126⟩⟩,
        ⟨⟨false,120446876579⟩,⟨false,120779459356⟩⟩,
        ⟨⟨true,12024590085⟩,⟨true,11981567888⟩⟩, ⟨⟨false,1229227002⟩,⟨false,1234627951⟩⟩,
        ⟨⟨true,128346413⟩,⟨true,127679414⟩⟩, ⟨⟨false,13488089⟩,⟨false,13570113⟩⟩,
        ⟨⟨true,1445160⟩,⟨true,1434590⟩⟩, ⟨⟨false,154073⟩,⟨false,156002⟩⟩,
        ⟨⟨true,17187⟩,⟨true,16276⟩⟩, ⟨⟨false,1527⟩,⟨false,2320⟩⟩, ⟨⟨true,572⟩,⟨false,211⟩⟩,
        ⟨⟨true,248⟩,⟨false,526⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,39268272421⟩,⟨false,49085340526⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,39268272421⟩,⟨false,49085340526⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z58B0
