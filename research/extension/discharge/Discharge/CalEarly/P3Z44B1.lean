import Discharge.CalEarly.P3Z44D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z44B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z44D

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

private def midA : Iv := ⟨⟨false,22515770869894⟩,⟨false,22517808473476⟩⟩
private def halfA : Iv := ⟨⟨false,4009853521214⟩,⟨false,4009916669022⟩⟩
private def midB : Iv := ⟨⟨false,30648839809762⟩,⟨false,30649890185457⟩⟩
private def halfB : Iv := ⟨⟨false,4122165042959⟩,⟨false,4123215418654⟩⟩
private def midDiff : Iv := ⟨⟨true,8133068939870⟩,⟨true,8132081711978⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136338396050⟩,⟨true,4136285975921⟩⟩,
    ⟨⟨false,131971531305⟩,⟨false,131972452745⟩⟩, ⟨⟨false,1172211561⟩,⟨false,1172302367⟩⟩,
    ⟨⟨true,13622504⟩,⟨true,13622380⟩⟩, ⟨⟨true,1040630⟩,⟨true,1040538⟩⟩,
    ⟨⟨false,10954⟩,⟨false,10958⟩⟩, ⟨⟨false,1346⟩,⟨false,1349⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136285092096⟩,⟨false,4136339315780⟩⟩,
    ⟨⟨false,131062222890⟩,⟨false,131098215909⟩⟩, ⟨⟨false,1441774803⟩,⟨false,1442442248⟩⟩,
    ⟨⟨true,12165644⟩,⟨true,12153259⟩⟩, ⟨⟨true,1280919⟩,⟨true,1279672⟩⟩,
    ⟨⟨false,5246⟩,⟨false,5268⟩⟩, ⟨⟨false,1944⟩,⟨false,1952⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1796524760416⟩,⟨false,1797113628406⟩⟩, [
        ⟨⟨false,1785251063647⟩,⟨false,1785845256440⟩⟩,
        ⟨⟨true,200247864560⟩,⟨true,200089256540⟩⟩,
        ⟨⟨false,22456656676⟩,⟨false,22485013449⟩⟩, ⟨⟨true,2528219157⟩,⟨true,2523819932⟩⟩,
        ⟨⟨false,284025752⟩,⟨false,284660237⟩⟩, ⟨⟨true,32093930⟩,⟨true,32006363⟩⟩,
        ⟨⟨false,3611478⟩,⟨false,3623238⟩⟩, ⟨⟨true,409593⟩,⟨true,408021⟩⟩,
        ⟨⟨false,46144⟩,⟨false,46377⟩⟩, ⟨⟨true,5276⟩,⟨true,5205⟩⟩,
        ⟨⟨false,570⟩,⟨false,622⟩⟩, ⟨⟨true,92⟩,⟨true,42⟩⟩], [
        ⟨⟨false,1796524760416⟩,⟨false,1797113628406⟩⟩,
        ⟨⟨true,201514894016⟩,⟨true,201356275411⟩⟩,
        ⟨⟨false,22599245650⟩,⟨false,22627673595⟩⟩, ⟨⟨true,2544303465⟩,⟨true,2539888168⟩⟩,
        ⟨⟨false,285838855⟩,⟨false,286476081⟩⟩, ⟨⟨true,32299199⟩,⟨true,32211212⟩⟩,
        ⟨⟨false,3634652⟩,⟨false,3646473⟩⟩, ⟨⟨true,412226⟩,⟨true,410647⟩⟩,
        ⟨⟨false,46443⟩,⟨false,46674⟩⟩, ⟨⟨true,5311⟩,⟨true,5240⟩⟩,
        ⟨⟨false,574⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3107602823309⟩,⟨false,3108571705528⟩⟩, [
        ⟨⟨false,3090086546285⟩,⟨false,3091064641315⟩⟩,
        ⟨⟨true,327655907591⟩,⟨true,327392654213⟩⟩,
        ⟨⟨false,34899485517⟩,⟨false,34944803712⟩⟩, ⟨⟨true,3748941779⟩,⟨true,3742205980⟩⟩,
        ⟨⟨false,403542150⟩,⟨false,404473774⟩⟩, ⟨⟨true,43874508⟩,⟨true,43750879⟩⟩,
        ⟨⟨false,4767564⟩,⟨false,4783591⟩⟩, ⟨⟨true,524093⟩,⟨true,522002⟩⟩,
        ⟨⟨false,57382⟩,⟨false,57711⟩⟩, ⟨⟨true,6420⟩,⟨true,6295⟩⟩,
        ⟨⟨false,658⟩,⟨false,759⟩⟩, ⟨⟨true,128⟩,⟨true,29⟩⟩], [
        ⟨⟨false,3107602823309⟩,⟨false,3108571705528⟩⟩,
        ⟨⟨true,329534166086⟩,⟨true,329270943323⟩⟩,
        ⟨⟨false,35102036922⟩,⟨false,35147456343⟩⟩, ⟨⟨true,3770924851⟩,⟨true,3764166596⟩⟩,
        ⟨⟨false,405935291⟩,⟨false,406870626⟩⟩, ⟨⟨true,44137101⟩,⟨true,44012921⟩⟩,
        ⟨⟨false,4796384⟩,⟨false,4812497⟩⟩, ⟨⟨true,527290⟩,⟨true,525187⟩⟩,
        ⟨⟨false,57737⟩,⟨false,58064⟩⟩, ⟨⟨true,6461⟩,⟨true,6336⟩⟩,
        ⟨⟨false,662⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4056493511889⟩,⟨false,4057701478917⟩⟩, [
        ⟨⟨false,4035704040526⟩,⟨false,4036923880380⟩⟩,
        ⟨⟨true,406189063015⟩,⟨true,405857084587⟩⟩,
        ⟨⟨false,41426865300⟩,⟨false,41482067363⟩⟩, ⟨⟨true,4294499158⟩,⟨true,4286581581⟩⟩,
        ⟨⟨false,449054996⟩,⟨false,450116178⟩⟩, ⟨⟨true,47702414⟩,⟨true,47565247⟩⟩,
        ⟨⟨false,5087988⟩,⟨false,5105410⟩⟩, ⟨⟨true,551225⟩,⟨true,548968⟩⟩,
        ⟨⟨false,59635⟩,⟨false,60024⟩⟩, ⟨⟨true,6638⟩,⟨true,6463⟩⟩,
        ⟨⟨false,650⟩,⟨false,800⟩⟩, ⟨⟨true,160⟩,⟨true,13⟩⟩], [
        ⟨⟨false,4056493511889⟩,⟨false,4057701478917⟩⟩,
        ⟨⟨true,408340261801⟩,⟨true,408008356055⟩⟩,
        ⟨⟨false,41652239728⟩,⟨false,41707554934⟩⟩, ⟨⟨true,4318397347⟩,⟨true,4310454984⟩⟩,
        ⟨⟨false,451608829⟩,⟨false,452674031⟩⟩, ⟨⟨true,47978572⟩,⟨true,47840819⟩⟩,
        ⟨⟨false,5117951⟩,⟨false,5135461⟩⟩, ⟨⟨true,554517⟩,⟨true,552249⟩⟩,
        ⟨⟨false,59998⟩,⟨false,60385⟩⟩, ⟨⟨true,6680⟩,⟨true,6505⟩⟩,
        ⟨⟨false,654⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4737570346661⟩,⟨false,4738924148018⟩⟩, [
        ⟨⟨false,4715184838615⟩,⟨false,4716552216300⟩⟩,
        ⟨⟨true,452657427755⟩,⟨true,452280390777⟩⟩,
        ⟨⟨false,44610654798⟩,⟨false,44671428499⟩⟩, ⟨⟨true,4514224260⟩,⟨true,4505746570⟩⟩,
        ⟨⟨false,464196846⟩,⟨false,465309357⟩⟩, ⟨⟨true,48756734⟩,⟨true,48615079⟩⟩,
        ⟨⟨false,5161012⟩,⟨false,5178841⟩⟩, ⟨⟨true,556375⟩,⟨true,554044⟩⟩,
        ⟨⟨false,59967⟩,⟨false,60408⟩⟩, ⟨⟨true,6687⟩,⟨true,6464⟩⟩,
        ⟨⟨false,634⟩,⟨false,832⟩⟩, ⟨⟨true,192⟩,⟨false,3⟩⟩], [
        ⟨⟨false,4737570346661⟩,⟨false,4738924148018⟩⟩,
        ⟨⟨true,454918466477⟩,⟨true,454541530452⟩⟩,
        ⟨⟨false,44843619938⟩,⟨false,44904511178⟩⟩, ⟨⟨true,4538649506⟩,⟨true,4530146274⟩⟩,
        ⟨⟨false,466787299⟩,⟨false,467903907⟩⟩, ⟨⟨true,49035456⟩,⟨true,48893206⟩⟩,
        ⟨⟨false,5191156⟩,⟨false,5209073⟩⟩, ⟨⟨true,559680⟩,⟨true,557338⟩⟩,
        ⟨⟨false,60331⟩,⟨false,60771⟩⟩, ⟨⟨true,6729⟩,⟨true,6506⟩⟩,
        ⟨⟨false,638⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5222376722061⟩,⟨false,5223816009648⟩⟩, [
        ⟨⟨false,5199289759155⟩,⟨false,5200743630712⟩⟩,
        ⟨⟨true,478633853254⟩,⟨true,478227253133⟩⟩,
        ⟨⟨false,46010021051⟩,⟨false,46073789341⟩⟩, ⟨⟨true,4590394014⟩,⟨true,4581674792⟩⟩,
        ⟨⟨false,468340728⟩,⟨false,469470934⟩⟩, ⟨⟨true,48985404⟩,⟨true,48842492⟩⟩,
        ⟨⟨false,5173544⟩,⟨false,5191488⟩⟩, ⟨⟨true,557099⟩,⟨true,554715⟩⟩,
        ⟨⟨false,59982⟩,⟨false,60471⟩⟩, ⟨⟨true,6719⟩,⟨true,6448⟩⟩,
        ⟨⟨false,618⟩,⟨false,864⟩⟩, ⟨⟨true,224⟩,⟨false,19⟩⟩], [
        ⟨⟨false,5222376722061⟩,⟨false,5223816009648⟩⟩,
        ⟨⟨true,480932937636⟩,⟨true,480526453109⟩⟩,
        ⟨⟨false,46245063393⟩,⟨false,46308950688⟩⟩, ⟨⟨true,4614933471⟩,⟨true,4606188505⟩⟩,
        ⟨⟨false,470937473⟩,⟨false,472071794⟩⟩, ⟨⟨true,49264477⟩,⟨true,49120967⟩⟩,
        ⟨⟨false,5203706⟩,⟨false,5221741⟩⟩, ⟨⟨true,560406⟩,⟨true,558011⟩⟩,
        ⟨⟨false,60346⟩,⟨false,60834⟩⟩, ⟨⟨true,6761⟩,⟨true,6490⟩⟩,
        ⟨⟨false,622⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5564618343046⟩,⟨false,5566105060159⟩⟩, [
        ⟨⟨false,5541270063328⟩,⟨false,5542771897909⟩⟩,
        ⟨⟨true,491923846731⟩,⟨true,491497773321⟩⟩,
        ⟨⟨false,46531166996⟩,⟨false,46596426955⟩⟩, ⟨⟨true,4611183223⟩,⟨true,4602374453⟩⟩,
        ⟨⟨false,469171712⟩,⟨false,470306817⟩⟩, ⟨⟨true,49019364⟩,⟨true,48876172⟩⟩,
        ⟨⟨false,5174900⟩,⟨false,5192903⟩⟩, ⟨⟨true,557180⟩,⟨true,554747⟩⟩,
        ⟨⟨false,59966⟩,⟨false,60503⟩⟩, ⟨⟨true,6751⟩,⟨true,6432⟩⟩,
        ⟨⟨false,602⟩,⟨false,896⟩⟩, ⟨⟨true,256⟩,⟨false,35⟩⟩], [
        ⟨⟨false,5564618343046⟩,⟨false,5566105060159⟩⟩,
        ⟨⟨true,494233304715⟩,⟨true,493807352558⟩⟩,
        ⟨⟨false,46766626018⟩,⟨false,46832005402⟩⟩, ⟨⟨true,4635739623⟩,⟨true,4626905061⟩⟩,
        ⟨⟨false,471769153⟩,⟨false,472908371⟩⟩, ⟨⟨true,49298466⟩,⟨true,49154673⟩⟩,
        ⟨⟨false,5205065⟩,⟨false,5223157⟩⟩, ⟨⟨true,560487⟩,⟨true,558043⟩⟩,
        ⟨⟨false,60330⟩,⟨false,60866⟩⟩, ⟨⟨true,6793⟩,⟨true,6474⟩⟩,
        ⟨⟨false,606⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5804219887912⟩,⟨false,5805730777474⟩⟩, [
        ⟨⟨false,5780800471023⟩,⟨false,5782326709735⟩⟩,
        ⟨⟨true,497672120378⟩,⟨true,497233125704⟩⟩,
        ⟨⟨false,46672865236⟩,⟨false,46738766992⟩⟩, ⟨⟨true,4614807888⟩,⟨true,4605974143⟩⟩,
        ⟨⟨false,469265374⟩,⟨false,470401399⟩⟩, ⟨⟨true,49021901⟩,⟨true,48878640⟩⟩,
        ⟨⟨false,5174943⟩,⟨false,5192994⟩⟩, ⟨⟨true,557212⟩,⟨true,554731⟩⟩,
        ⟨⟨false,59950⟩,⟨false,60535⟩⟩, ⟨⟨true,6783⟩,⟨true,6416⟩⟩,
        ⟨⟨false,586⟩,⟨false,928⟩⟩, ⟨⟨true,288⟩,⟨false,51⟩⟩], [
        ⟨⟨false,5804219887912⟩,⟨false,5805730777474⟩⟩,
        ⟨⟨true,499983384125⟩,⟨true,499544511969⟩⟩,
        ⟨⟨false,46908371280⟩,⟨false,46974392556⟩⟩, ⟨⟨true,4639365546⟩,⟨true,4630506001⟩⟩,
        ⟨⟨false,471862850⟩,⟨false,473002986⟩⟩, ⟨⟨true,49301004⟩,⟨true,49157142⟩⟩,
        ⟨⟨false,5205108⟩,⟨false,5223248⟩⟩, ⟨⟨true,560519⟩,⟨true,558027⟩⟩,
        ⟨⟨false,60314⟩,⟨false,60898⟩⟩, ⟨⟨true,6825⟩,⟨true,6458⟩⟩,
        ⟨⟨false,590⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5970575972711⟩,⟨false,5972097381618⟩⟩, [
        ⟨⟨false,5947148191484⟩,⟨false,5948685004098⟩⟩,
        ⟨⟨true,499180536088⟩,⟨true,498732878413⟩⟩,
        ⟨⟨false,46689448124⟩,⟨false,46755531063⟩⟩, ⟨⟨true,4615014185⟩,⟨true,4606177100⟩⟩,
        ⟨⟨false,469267988⟩,⟨false,470404106⟩⟩, ⟨⟨true,49021964⟩,⟨true,48878655⟩⟩,
        ⟨⟨false,5174927⟩,⟨false,5193026⟩⟩, ⟨⟨true,557244⟩,⟨true,554715⟩⟩,
        ⟨⟨false,59934⟩,⟨false,60567⟩⟩, ⟨⟨true,6815⟩,⟨true,6400⟩⟩,
        ⟨⟨false,570⟩,⟨false,960⟩⟩, ⟨⟨true,320⟩,⟨false,67⟩⟩], [
        ⟨⟨false,5970575972711⟩,⟨false,5972097381618⟩⟩,
        ⟨⟨true,501491902160⟩,⟨true,501044366986⟩⟩,
        ⟨⟨false,46924955495⟩,⟨false,46991157960⟩⟩, ⟨⟨true,4639571861⟩,⟨true,4630708975⟩⟩,
        ⟨⟨false,471865464⟩,⟨false,473005694⟩⟩, ⟨⟨true,49301067⟩,⟨true,49157157⟩⟩,
        ⟨⟨false,5205092⟩,⟨false,5223280⟩⟩, ⟨⟨true,560551⟩,⟨true,558011⟩⟩,
        ⟨⟨false,60298⟩,⟨false,60930⟩⟩, ⟨⟨true,6857⟩,⟨true,6442⟩⟩,
        ⟨⟨false,574⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6085119873093⟩,⟨false,6086648483232⟩⟩, [
        ⟨⟨false,6061688980248⟩,⟨false,6063233021556⟩⟩,
        ⟨⟨true,498501492989⟩,⟨true,498047941535⟩⟩,
        ⟨⟨false,46695604094⟩,⟨false,46761766323⟩⟩, ⟨⟨true,4614951249⟩,⟨true,4606112962⟩⟩,
        ⟨⟨false,469268659⟩,⟨false,470404838⟩⟩, ⟨⟨true,49021977⟩,⟨true,48878620⟩⟩,
        ⟨⟨false,5174911⟩,⟨false,5193058⟩⟩, ⟨⟨true,557261⟩,⟨true,554684⟩⟩,
        ⟨⟨false,59918⟩,⟨false,60599⟩⟩, ⟨⟨true,6832⟩,⟨true,6369⟩⟩,
        ⟨⟨false,554⟩,⟨false,992⟩⟩, ⟨⟨true,337⟩,⟨false,98⟩⟩], [
        ⟨⟨false,6085119873093⟩,⟨false,6086648483232⟩⟩,
        ⟨⟨true,500812827152⟩,⟨true,500359398477⟩⟩,
        ⟨⟨false,46931111814⟩,⟨false,46997393571⟩⟩, ⟨⟨true,4639508921⟩,⟨true,4630644832⟩⟩,
        ⟨⟨false,471866135⟩,⟨false,473006426⟩⟩, ⟨⟨true,49301080⟩,⟨true,49157122⟩⟩,
        ⟨⟨false,5205076⟩,⟨false,5223312⟩⟩, ⟨⟨true,560568⟩,⟨true,557980⟩⟩,
        ⟨⟨false,60282⟩,⟨false,60962⟩⟩, ⟨⟨true,6874⟩,⟨true,6411⟩⟩,
        ⟨⟨false,558⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6163334565077⟩,⟨false,6164871377922⟩⟩, [
        ⟨⟨false,6139885626637⟩,⟨false,6141437948236⟩⟩,
        ⟨⟨true,496860071457⟩,⟨true,496402445329⟩⟩,
        ⟨⟨false,46731531717⟩,⟨false,46797856274⟩⟩, ⟨⟨true,4614134673⟩,⟨true,4605290713⟩⟩,
        ⟨⟨false,469287828⟩,⟨false,470424217⟩⟩, ⟨⟨true,49021536⟩,⟨true,48878128⟩⟩,
        ⟨⟨false,5174901⟩,⟨false,5193096⟩⟩, ⟨⟨true,557277⟩,⟨true,554652⟩⟩,
        ⟨⟨false,59902⟩,⟨false,60631⟩⟩, ⟨⟨true,6848⟩,⟨true,6337⟩⟩,
        ⟨⟨false,538⟩,⟨false,1024⟩⟩, ⟨⟨true,353⟩,⟨false,130⟩⟩], [
        ⟨⟨false,6163334565077⟩,⟨false,6164871377922⟩⟩,
        ⟨⟨true,499170995342⟩,⟨true,498713493025⟩⟩,
        ⟨⟨false,46967049074⟩,⟨false,47033493163⟩⟩, ⟨⟨true,4638692113⟩,⟨true,4629822349⟩⟩,
        ⟨⟨false,471885311⟩,⟨false,473025808⟩⟩, ⟨⟨true,49300638⟩,⟨true,49156630⟩⟩,
        ⟨⟨false,5205066⟩,⟨false,5223350⟩⟩, ⟨⟨true,560584⟩,⟨true,557948⟩⟩,
        ⟨⟨false,60266⟩,⟨false,60994⟩⟩, ⟨⟨true,6890⟩,⟨true,6379⟩⟩,
        ⟨⟨false,542⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6216300536151⟩,⟨false,6217845145040⟩⟩, [
        ⟨⟨false,6192816462388⟩,⟨false,6194376670409⟩⟩,
        ⟨⟨true,494948239512⟩,⟨true,494487758889⟩⟩,
        ⟨⟨false,46801589837⟩,⟨false,46868109539⟩⟩, ⟨⟨true,4611531165⟩,⟨true,4602676565⟩⟩,
        ⟨⟨false,469385861⟩,⟨false,470522834⟩⟩, ⟨⟨true,49017818⟩,⟨true,48874339⟩⟩,
        ⟨⟨false,5175022⟩,⟨false,5193265⟩⟩, ⟨⟨true,557293⟩,⟨true,554620⟩⟩,
        ⟨⟨false,59886⟩,⟨false,60663⟩⟩, ⟨⟨true,6864⟩,⟨true,6305⟩⟩,
        ⟨⟨false,522⟩,⟨false,1056⟩⟩, ⟨⟨true,369⟩,⟨false,162⟩⟩], [
        ⟨⟨false,6216300536151⟩,⟨false,6217845145040⟩⟩,
        ⟨⟨true,497257857687⟩,⟨true,496797502536⟩⟩,
        ⟨⟨false,47037156376⟩,⟨false,47103795606⟩⟩, ⟨⟨true,4636086730⟩,⟨true,4627206322⟩⟩,
        ⟨⟨false,471983416⟩,⟨false,473124499⟩⟩, ⟨⟨true,49296917⟩,⟨true,49152838⟩⟩,
        ⟨⟨false,5205187⟩,⟨false,5223519⟩⟩, ⟨⟨true,560600⟩,⟨true,557916⟩⟩,
        ⟨⟨false,60250⟩,⟨false,61026⟩⟩, ⟨⟨true,6906⟩,⟨true,6347⟩⟩,
        ⟨⟨false,526⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6251871674655⟩,⟨false,6253423035483⟩⟩, [
        ⟨⟨false,6228340372007⟩,⟨false,6229907415483⟩⟩,
        ⟨⟨true,493125393941⟩,⟨true,492662890749⟩⟩,
        ⟨⟨false,46895802678⟩,⟨false,46962516364⟩⟩, ⟨⟨true,4606626713⟩,⟨true,4597757631⟩⟩,
        ⟨⟨false,469642953⟩,⟨false,470780955⟩⟩, ⟨⟨true,49004271⟩,⟨true,48860679⟩⟩,
        ⟨⟨false,5175719⟩,⟨false,5194014⟩⟩, ⟨⟨true,557278⟩,⟨true,554557⟩⟩,
        ⟨⟨false,59870⟩,⟨false,60695⟩⟩, ⟨⟨true,6880⟩,⟨true,6273⟩⟩,
        ⟨⟨false,506⟩,⟨false,1088⟩⟩, ⟨⟨true,385⟩,⟨false,194⟩⟩], [
        ⟨⟨false,6251871674655⟩,⟨false,6253423035483⟩⟩,
        ⟨⟨true,495432553612⟩,⟨true,494970177807⟩⟩,
        ⟨⟨false,47131498107⟩,⟨false,47198331327⟩⟩, ⟨⟨true,4631175473⟩,⟨true,4622280579⟩⟩,
        ⟨⟨false,472240869⟩,⟨false,473382986⟩⟩, ⟨⟨true,49283348⟩,⟨true,49139159⟩⟩,
        ⟨⟨false,5205884⟩,⟨false,5224268⟩⟩, ⟨⟨true,560585⟩,⟨true,557853⟩⟩,
        ⟨⟨false,60234⟩,⟨false,61058⟩⟩, ⟨⟨true,6922⟩,⟨true,6315⟩⟩,
        ⟨⟨false,510⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6275563079721⟩,⟨false,6277119954741⟩⟩, [
        ⟨⟨false,6251979032994⟩,⟨false,6253551659006⟩⟩,
        ⟨⟨true,491551731969⟩,⟨true,491087783369⟩⟩,
        ⟨⟨false,47001015434⟩,⟨false,47067904492⟩⟩, ⟨⟨true,4599561769⟩,⟨true,4590675860⟩⟩,
        ⟨⟨false,470119382⟩,⟨false,471258885⟩⟩, ⟨⟨true,48972027⟩,⟨true,48828268⟩⟩,
        ⟨⟨false,5177888⟩,⟨false,5196241⟩⟩, ⟨⟨true,557151⟩,⟨true,554382⟩⟩,
        ⟨⟨false,59856⟩,⟨false,60729⟩⟩, ⟨⟨true,6896⟩,⟨true,6241⟩⟩,
        ⟨⟨false,490⟩,⟨false,1120⟩⟩, ⟨⟨true,401⟩,⟨false,226⟩⟩], [
        ⟨⟨false,6275563079721⟩,⟨false,6277119954741⟩⟩,
        ⟨⟨true,493855350014⟩,⟨true,493391530613⟩⟩,
        ⟨⟨false,47236949705⟩,⟨false,47303958340⟩⟩, ⟨⟨true,4624094353⟩,⟨true,4615182620⟩⟩,
        ⟨⟨false,472718397⟩,⟨false,473862017⟩⟩, ⟨⟨true,49251029⟩,⟨true,49106671⟩⟩,
        ⟨⟨false,5208062⟩,⟨false,5226499⟩⟩, ⟨⟨true,560458⟩,⟨true,557678⟩⟩,
        ⟨⟨false,60220⟩,⟨false,61092⟩⟩, ⟨⟨true,6938⟩,⟨true,6283⟩⟩,
        ⟨⟨false,494⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6291211701570⟩,⟨false,6292772895568⟩⟩, [
        ⟨⟨false,6267575055124⟩,⟨false,6269152051510⟩⟩,
        ⟨⟨true,490274521088⟩,⟨true,489809524405⟩⟩,
        ⟨⟨false,47105909618⟩,⟨false,47172948707⟩⟩, ⟨⟨true,4590922093⟩,⟨true,4582018681⟩⟩,
        ⟨⟨false,470833038⟩,⟨false,471974423⟩⟩, ⟨⟨true,48912929⟩,⟨true,48768936⟩⟩,
        ⟨⟨false,5182776⟩,⟨false,5201196⟩⟩, ⟨⟨true,556764⟩,⟨true,553946⟩⟩,
        ⟨⟨false,59866⟩,⟨false,60788⟩⟩, ⟨⟨true,6912⟩,⟨true,6209⟩⟩,
        ⟨⟨false,474⟩,⟨false,1152⟩⟩, ⟨⟨true,417⟩,⟨false,258⟩⟩], [
        ⟨⟨false,6291211701570⟩,⟨false,6292772895568⟩⟩,
        ⟨⟨true,492573806672⟩,⟨true,492108940868⟩⟩,
        ⟨⟨false,47342201762⟩,⟨false,47409360510⟩⟩, ⟨⟨true,4615425030⟩,⟨true,4606495772⟩⟩,
        ⟨⟨false,473434517⟩,⟨false,474580022⟩⟩, ⟨⟨true,49191728⟩,⟨true,49047133⟩⟩,
        ⟨⟨false,5212966⟩,⟨false,5231471⟩⟩, ⟨⟨true,560070⟩,⟨true,557241⟩⟩,
        ⟨⟨false,60231⟩,⟨false,61151⟩⟩, ⟨⟨true,6954⟩,⟨true,6251⟩⟩,
        ⟨⟨false,478⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6301462403324⟩,⟨false,6303026872977⟩⟩, [
        ⟨⟨false,6277777222099⟩,⟨false,6279357530207⟩⟩,
        ⟨⟨true,489282079078⟩,⟨true,488816308708⟩⟩,
        ⟨⟨false,47202649383⟩,⟨false,47269812226⟩⟩, ⟨⟨true,4581472785⟩,⟨true,4572552461⟩⟩,
        ⟨⟨false,471757931⟩,⟨false,472901442⟩⟩, ⟨⟨true,48822234⟩,⟨true,48677945⟩⟩,
        ⟨⟨false,5191667⟩,⟨false,5210166⟩⟩, ⟨⟨true,555910⟩,⟨true,553043⟩⟩,
        ⟨⟨false,59928⟩,⟨false,60899⟩⟩, ⟨⟨true,6928⟩,⟨true,6177⟩⟩,
        ⟨⟨false,458⟩,⟨false,1184⟩⟩, ⟨⟨true,433⟩,⟨false,290⟩⟩], [
        ⟨⟨false,6301462403324⟩,⟨false,6303026872977⟩⟩,
        ⟨⟨true,491576623801⟩,⟨true,491110985527⟩⟩,
        ⟨⟨false,47439405559⟩,⟨false,47506688189⟩⟩, ⟨⟨true,4605930211⟩,⟨true,4596984002⟩⟩,
        ⟨⟨false,474363881⟩,⟨false,475511521⟩⟩, ⟨⟨true,49100597⟩,⟨true,48955703⟩⟩,
        ⟨⟨false,5221902⟩,⟨false,5240484⟩⟩, ⟨⟨true,559213⟩,⟨true,556332⟩⟩,
        ⟨⟨false,60294⟩,⟨false,61262⟩⟩, ⟨⟨true,6970⟩,⟨true,6219⟩⟩,
        ⟨⟨false,462⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6308121622716⟩,⟨false,6309688512474⟩⟩, [
        ⟨⟨false,6284394165257⟩,⟨false,6285976917131⟩⟩,
        ⟨⟨true,488536191734⟩,⟨true,488069852738⟩⟩,
        ⟨⟨false,47286858108⟩,⟨false,47354120267⟩⟩, ⟨⟨true,4571951218⟩,⟨true,4563015396⟩⟩,
        ⟨⟨false,472836202⟩,⟨false,473981978⟩⟩, ⟨⟨true,48699953⟩,⟨true,48555316⟩⟩,
        ⟨⟨false,5205536⟩,⟨false,5224126⟩⟩, ⟨⟨true,554353⟩,⟨true,551435⟩⟩,
        ⟨⟨false,60084⟩,⟨false,61103⟩⟩, ⟨⟨true,6931⟩,⟨true,6132⟩⟩,
        ⟨⟨false,442⟩,⟨false,1216⟩⟩, ⟨⟨true,449⟩,⟨false,322⟩⟩], [
        ⟨⟨false,6308121622716⟩,⟨false,6309688512474⟩⟩,
        ⟨⟨true,490825956116⟩,⟨true,490359749907⟩⟩,
        ⟨⟨false,47524155638⟩,⟨false,47591537767⟩⟩, ⟨⟨true,4596347242⟩,⟨true,4587385489⟩⟩,
        ⟨⟨false,475449129⟩,⟨false,476599041⟩⟩, ⟨⟨true,48977522⟩,⟨true,48832279⟩⟩,
        ⟨⟨false,5235863⟩,⟨false,5254531⟩⟩, ⟨⟨true,557647⟩,⟨true,554711⟩⟩,
        ⟨⟨false,60451⟩,⟨false,61468⟩⟩, ⟨⟨true,6973⟩,⟨true,6174⟩⟩,
        ⟨⟨false,446⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5449315045250⟩,⟨false,5455884341654⟩⟩, [
        ⟨⟨false,5415612483658⟩,⟨false,5422186921353⟩⟩,
        ⟨⟨true,603593410151⟩,⟨true,602400538209⟩⟩,
        ⟨⟨false,67097711865⟩,⟨false,67282700746⟩⟩, ⟨⟨true,7510095527⟩,⟨true,7483569738⟩⟩,
        ⟨⟨false,835760716⟩,⟨false,839390357⟩⟩, ⟨⟨true,93940219⟩,⟨true,93458670⟩⟩,
        ⟨⟨false,10464368⟩,⟨false,10526900⟩⟩, ⟨⟨true,1181154⟩,⟨true,1173137⟩⟩,
        ⟨⟨false,131665⟩,⟨false,132711⟩⟩, ⟨⟨true,14948⟩,⟨true,14777⟩⟩,
        ⟨⟨false,1640⟩,⟨false,1705⟩⟩, ⟨⟨true,215⟩,⟨true,161⟩⟩], [
        ⟨⟨false,5449315045250⟩,⟨false,5455884341654⟩⟩,
        ⟨⟨true,607354748601⟩,⟨true,606159496136⟩⟩,
        ⟨⟨false,67517513462⟩,⟨false,67703102528⟩⟩, ⟨⟨true,7557145089⟩,⟨true,7530514297⟩⟩,
        ⟨⟨false,841017048⟩,⟨false,844662748⟩⟩, ⟨⟨true,94531797⟩,⟨true,94047957⟩⟩,
        ⟨⟨false,10530513⟩,⟨false,10593363⟩⟩, ⟨⟨true,1188629⟩,⟨true,1180570⟩⟩,
        ⟨⟨false,132502⟩,⟨false,133554⟩⟩, ⟨⟨true,15039⟩,⟨true,14871⟩⟩,
        ⟨⟨false,1653⟩,⟨false,1719⟩⟩, ⟨⟨true,217⟩,⟨true,162⟩⟩, ⟨⟨true,6⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8887021375049⟩,⟨false,8897224619399⟩⟩, [
        ⟨⟨false,8837153122775⟩,⟨false,8847368105076⟩⟩,
        ⟨⟨true,935870368561⟩,⟨true,934047592517⟩⟩,
        ⟨⟨false,99301659084⟩,⟨false,99575156994⟩⟩, ⟨⟨true,10654052060⟩,⟨true,10616213071⟩⟩,
        ⟨⟨false,1141021182⟩,⟨false,1146021000⟩⟩, ⟨⟨true,123897743⟩,⟨true,123255860⟩⟩,
        ⟨⟨false,13377831⟩,⟨false,13458711⟩⟩, ⟨⟨true,1468571⟩,⟨true,1458459⟩⟩,
        ⟨⟨false,159639⟩,⟨false,160948⟩⟩, ⟨⟨true,17745⟩,⟨true,17502⟩⟩,
        ⟨⟨false,1886⟩,⟨false,2003⟩⟩, ⟨⟨true,267⟩,⟨true,162⟩⟩], [
        ⟨⟨false,8887021375049⟩,⟨false,8897224619399⟩⟩,
        ⟨⟨true,941204951928⟩,⟨true,939379082336⟩⟩,
        ⟨⟨false,99874697270⟩,⟨false,100148998951⟩⟩,
        ⟨⟨true,10716092701⟩,⟨true,10678115539⟩⟩, ⟨⟨false,1147740062⟩,⟨false,1152760505⟩⟩,
        ⟨⟨true,124633141⟩,⟨true,123988385⟩⟩, ⟨⟨false,13458026⟩,⟨false,13539297⟩⟩,
        ⟨⟨true,1477433⟩,⟨true,1467276⟩⟩, ⟨⟨false,160610⟩,⟨false,161928⟩⟩,
        ⟨⟨true,17852⟩,⟨true,17608⟩⟩, ⟨⟨false,1899⟩,⟨false,2018⟩⟩, ⟨⟨true,269⟩,⟨true,163⟩⟩,
        ⟨⟨true,22⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11036742958847⟩,⟨false,11048899689099⟩⟩, [
        ⟨⟨false,10979533152731⟩,⟨false,10991706787562⟩⟩,
        ⟨⟨true,1113028348756⟩,⟨true,1110879309535⟩⟩,
        ⟨⟨false,113933847115⟩,⟨false,114248232280⟩⟩,
        ⟨⟨true,11872361169⟩,⟨true,11829955654⟩⟩, ⟨⟨false,1241944624⟩,⟨false,1247423784⟩⟩,
        ⟨⟨true,132357864⟩,⟨true,131667533⟩⟩, ⟨⟨false,14080523⟩,⟨false,14166201⟩⟩,
        ⟨⟨true,1527887⟩,⟨true,1517280⟩⟩, ⟨⟨false,164556⟩,⟨false,165952⟩⟩,
        ⟨⟨true,18189⟩,⟨true,17894⟩⟩, ⟨⟨false,1895⟩,⟨false,2064⟩⟩, ⟨⟨true,299⟩,⟨true,146⟩⟩], [
        ⟨⟨false,11036742958847⟩,⟨false,11048899689099⟩⟩,
        ⟨⟨true,1118972080099⟩,⟨true,1116819786844⟩⟩,
        ⟨⟨false,114557523358⟩,⟨false,114872775544⟩⟩,
        ⟨⟨true,11938631891⟩,⟨true,11896078698⟩⟩, ⟨⟨false,1249016094⟩,⟨false,1254517032⟩⟩,
        ⟨⟨true,133122910⟩,⟨true,132429579⟩⟩, ⟨⟨false,14163194⟩,⟨false,14249280⟩⟩,
        ⟨⟨true,1536955⟩,⟨true,1526303⟩⟩, ⟨⟨false,165542⟩,⟨false,166950⟩⟩,
        ⟨⟨true,18297⟩,⟨true,18001⟩⟩, ⟨⟨false,1908⟩,⟨false,2079⟩⟩, ⟨⟨true,301⟩,⟨true,147⟩⟩,
        ⟨⟨true,38⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12369289066575⟩,⟨false,12382459090308⟩⟩, [
        ⟨⟨false,12308978280646⟩,⟨false,12322168527987⟩⟩,
        ⟨⟨true,1203684892076⟩,⟨true,1201369603006⟩⟩,
        ⟨⟨false,120116099407⟩,⟨false,120448635375⟩⟩,
        ⟨⟨true,12297989108⟩,⟨true,12253861989⟩⟩, ⟨⟨false,1271114252⟩,⟨false,1276745515⟩⟩,
        ⟨⟨true,134384877⟩,⟨true,133681632⟩⟩, ⟨⟨false,14220042⟩,⟨false,14306813⟩⟩,
        ⟨⟨true,1537689⟩,⟨true,1526960⟩⟩, ⟨⟨false,165205⟩,⟨false,166659⟩⟩,
        ⟨⟨true,18262⟩,⟨true,17916⟩⟩, ⟨⟨false,1879⟩,⟨false,2096⟩⟩, ⟨⟨true,331⟩,⟨true,130⟩⟩], [
        ⟨⟨false,12369289066575⟩,⟨false,12382459090308⟩⟩,
        ⟨⟨true,1209841265372⟩,⟨true,1207522710324⟩⟩,
        ⟨⟨false,120754407133⟩,⟨false,121087827803⟩⟩,
        ⟨⟨true,12365272530⟩,⟨true,12320995319⟩⟩, ⟨⟨false,1278255716⟩,⟨false,1283909007⟩⟩,
        ⟨⟨true,135154809⟩,⟨true,134448545⟩⟩, ⟨⟨false,14303051⟩,⟨false,14390233⟩⟩,
        ⟨⟨true,1546783⟩,⟨true,1536007⟩⟩, ⟨⟨false,166196⟩,⟨false,167660⟩⟩,
        ⟨⟨true,18370⟩,⟨true,18024⟩⟩, ⟨⟨false,1892⟩,⟨false,2111⟩⟩, ⟨⟨true,333⟩,⟨true,131⟩⟩,
        ⟨⟨true,54⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13188072142108⟩,⟨false,13201743420689⟩⟩, [
        ⟨⟨false,13126580065388⟩,⟨false,13140273400825⟩⟩,
        ⟨⟨true,1247517137311⟩,⟨true,1245118376467⟩⟩,
        ⟨⟨false,122471290652⟩,⟨false,122811458863⟩⟩,
        ⟨⟨true,12426115539⟩,⟨true,12381399981⟩⟩, ⟨⟨false,1278059825⟩,⟨false,1283732989⟩⟩,
        ⟨⟨true,134768040⟩,⟨true,134061918⟩⟩, ⟨⟨false,14240957⟩,⟨false,14327948⟩⟩,
        ⟨⟨true,1538883⟩,⟨true,1528093⟩⟩, ⟨⟨false,165244⟩,⟨false,166748⟩⟩,
        ⟨⟨true,18294⟩,⟨true,17900⟩⟩, ⟨⟨false,1863⟩,⟨false,2128⟩⟩, ⟨⟨true,363⟩,⟨true,114⟩⟩], [
        ⟨⟨false,13188072142108⟩,⟨false,13201743420689⟩⟩,
        ⟨⟨true,1253737468813⟩,⟨true,1251335453006⟩⟩,
        ⟨⟨false,123113082088⟩,⟨false,123454139340⟩⟩,
        ⟨⟨true,12493590224⟩,⟨true,12448724063⟩⟩, ⟨⟨false,1285211791⟩,⟨false,1290907023⟩⟩,
        ⟨⟨true,135538555⟩,⟨true,134829412⟩⟩, ⟨⟨false,14323998⟩,⟨false,14411401⟩⟩,
        ⟨⟨true,1547979⟩,⟨true,1537143⟩⟩, ⟨⟨false,166235⟩,⟨false,167750⟩⟩,
        ⟨⟨true,18402⟩,⟨true,18008⟩⟩, ⟨⟨false,1876⟩,⟨false,2143⟩⟩, ⟨⟨true,365⟩,⟨true,115⟩⟩,
        ⟨⟨true,70⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13686775223723⟩,⟨false,13700677922148⟩⟩, [
        ⟨⟨false,13624901026327⟩,⟨false,13638826648397⟩⟩,
        ⟨⟨true,1266927190562⟩,⟨true,1264486862416⟩⟩,
        ⟨⟨false,123232877964⟩,⟨false,123576011080⟩⟩,
        ⟨⟨true,12456565494⟩,⟨true,12411677103⟩⟩, ⟨⟨false,1279275927⟩,⟨false,1284958349⟩⟩,
        ⟨⟨true,134817840⟩,⟨true,134111216⟩⟩, ⟨⟨false,14242953⟩,⟨false,14330008⟩⟩,
        ⟨⟨true,1538992⟩,⟨true,1528152⟩⟩, ⟨⟨false,165228⟩,⟨false,166780⟩⟩,
        ⟨⟨true,18326⟩,⟨true,17884⟩⟩, ⟨⟨false,1847⟩,⟨false,2160⟩⟩, ⟨⟨true,395⟩,⟨true,98⟩⟩], [
        ⟨⟨false,13686775223723⟩,⟨false,13700677922148⟩⟩,
        ⟨⟨true,1273162706746⟩,⟨true,1270719130115⟩⟩,
        ⟨⟨false,123875279564⟩,⟨false,124219302623⟩⟩,
        ⟨⟨true,12524065009⟩,⟨true,12479025924⟩⟩, ⟨⟨false,1286428902⟩,⟨false,1292133403⟩⟩,
        ⟨⟨true,135588398⟩,⟨true,134878749⟩⟩, ⟨⟨false,14325995⟩,⟨false,14413464⟩⟩,
        ⟨⟨true,1548088⟩,⟨true,1537202⟩⟩, ⟨⟨false,166219⟩,⟨false,167782⟩⟩,
        ⟨⟨true,18434⟩,⟨true,17992⟩⟩, ⟨⟨false,1860⟩,⟨false,2175⟩⟩, ⟨⟨true,397⟩,⟨true,99⟩⟩,
        ⟨⟨true,86⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13987869034346⟩,⟨false,14001866867658⟩⟩, [
        ⟨⟨false,13925904002244⟩,⟨false,13939925085201⟩⟩,
        ⟨⟨true,1274215108586⟩,⟨true,1271753997423⟩⟩,
        ⟨⟨false,123413691790⟩,⟨false,123757823528⟩⟩,
        ⟨⟨true,12461224136⟩,⟨true,12416297328⟩⟩, ⟨⟨false,1279396711⟩,⟨false,1285080524⟩⟩,
        ⟨⟨true,134821124⟩,⟨true,134114418⟩⟩, ⟨⟨false,14243016⟩,⟨false,14330121⟩⟩,
        ⟨⟨true,1539024⟩,⟨true,1528136⟩⟩, ⟨⟨false,165212⟩,⟨false,166812⟩⟩,
        ⟨⟨true,18358⟩,⟨true,17868⟩⟩, ⟨⟨false,1831⟩,⟨false,2192⟩⟩, ⟨⟨true,427⟩,⟨true,82⟩⟩], [
        ⟨⟨false,13987869034346⟩,⟨false,14001866867658⟩⟩,
        ⟨⟨true,1280452944106⟩,⟨true,1277988586008⟩⟩,
        ⟨⟨false,124056154068⟩,⟨false,124401175892⟩⟩,
        ⟨⟨true,12528725279⟩,⟨true,12483647768⟩⟩, ⟨⟨false,1286549732⟩,⟨false,1292255623⟩⟩,
        ⟨⟨true,135591684⟩,⟨true,134881952⟩⟩, ⟨⟨false,14326058⟩,⟨false,14413577⟩⟩,
        ⟨⟨true,1548120⟩,⟨true,1537186⟩⟩, ⟨⟨false,166203⟩,⟨false,167814⟩⟩,
        ⟨⟨true,18466⟩,⟨true,17976⟩⟩, ⟨⟨false,1844⟩,⟨false,2207⟩⟩, ⟨⟨true,429⟩,⟨true,83⟩⟩,
        ⟨⟨true,102⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14168066295044⟩,⟨false,14182094393863⟩⟩, [
        ⟨⟨false,14106091697946⟩,⟨false,14120143113128⟩⟩,
        ⟨⟨true,1275907936596⟩,⟨true,1273436191513⟩⟩,
        ⟨⟨false,123432641290⟩,⟨false,123776999089⟩⟩,
        ⟨⟨true,12461463278⟩,⟨true,12416532266⟩⟩, ⟨⟨false,1279399771⟩,⟨false,1285083695⟩⟩,
        ⟨⟨true,134821194⟩,⟨true,134114439⟩⟩, ⟨⟨false,14243000⟩,⟨false,14330153⟩⟩,
        ⟨⟨true,1539056⟩,⟨true,1528120⟩⟩, ⟨⟨false,165196⟩,⟨false,166844⟩⟩,
        ⟨⟨true,18390⟩,⟨true,17852⟩⟩, ⟨⟨false,1815⟩,⟨false,2224⟩⟩, ⟨⟨true,459⟩,⟨true,66⟩⟩], [
        ⟨⟨false,14168066295044⟩,⟨false,14182094393863⟩⟩,
        ⟨⟨true,1282145890641⟩,⟨true,1279670898619⟩⟩,
        ⟨⟨false,124075105122⟩,⟨false,124420353013⟩⟩,
        ⟨⟨true,12528964442⟩,⟨true,12483882725⟩⟩, ⟨⟨false,1286552793⟩,⟨false,1292258794⟩⟩,
        ⟨⟨true,135591754⟩,⟨true,134881973⟩⟩, ⟨⟨false,14326042⟩,⟨false,14413609⟩⟩,
        ⟨⟨true,1548152⟩,⟨true,1537170⟩⟩, ⟨⟨false,166187⟩,⟨false,167846⟩⟩,
        ⟨⟨true,18498⟩,⟨true,17960⟩⟩, ⟨⟨false,1828⟩,⟨false,2239⟩⟩, ⟨⟨true,461⟩,⟨true,67⟩⟩,
        ⟨⟨true,118⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14274959728762⟩,⟨false,14289004781910⟩⟩, [
        ⟨⟨false,14212982508012⟩,⟨false,14227050904672⟩⟩,
        ⟨⟨true,1275320140611⟩,⟨true,1272842289736⟩⟩,
        ⟨⟨false,123437823716⟩,⟨false,123782256731⟩⟩,
        ⟨⟨true,12461411824⟩,⟨true,12416479712⟩⟩, ⟨⟨false,1279400301⟩,⟨false,1285084285⟩⟩,
        ⟨⟨true,134821207⟩,⟨true,134114404⟩⟩, ⟨⟨false,14242984⟩,⟨false,14330185⟩⟩,
        ⟨⟨true,1539073⟩,⟨true,1528089⟩⟩, ⟨⟨false,165180⟩,⟨false,166876⟩⟩,
        ⟨⟨true,18407⟩,⟨true,17821⟩⟩, ⟨⟨false,1799⟩,⟨false,2256⟩⟩, ⟨⟨true,476⟩,⟨true,35⟩⟩], [
        ⟨⟨false,14274959728762⟩,⟨false,14289004781910⟩⟩,
        ⟨⟨true,1281558068535⟩,⟨true,1279076970957⟩⟩,
        ⟨⟨false,124080287825⟩,⟨false,124425610937⟩⟩,
        ⟨⟨true,12528912984⟩,⟨true,12483830168⟩⟩, ⟨⟨false,1286553323⟩,⟨false,1292259384⟩⟩,
        ⟨⟨true,135591767⟩,⟨true,134881938⟩⟩, ⟨⟨false,14326026⟩,⟨false,14413641⟩⟩,
        ⟨⟨true,1548169⟩,⟨true,1537139⟩⟩, ⟨⟨false,166171⟩,⟨false,167878⟩⟩,
        ⟨⟨true,18515⟩,⟨true,17929⟩⟩, ⟨⟨false,1812⟩,⟨false,2271⟩⟩, ⟨⟨true,478⟩,⟨true,36⟩⟩,
        ⟨⟨true,134⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14337809549549⟩,⟨false,14351874525881⟩⟩, [
        ⟨⟨false,14275818504998⟩,⟨false,14289906895068⟩⟩,
        ⟨⟨true,1274033770371⟩,⟨true,1271551884735⟩⟩,
        ⟨⟨false,123465320459⟩,⟨false,123809907699⟩⟩,
        ⟨⟨true,12460800545⟩,⟨true,12415863340⟩⟩, ⟨⟨false,1279414351⟩,⟨false,1285098527⟩⟩,
        ⟨⟨true,134820900⟩,⟨true,134114041⟩⟩, ⟨⟨false,14242971⟩,⟨false,14330220⟩⟩,
        ⟨⟨true,1539089⟩,⟨true,1528057⟩⟩, ⟨⟨false,165164⟩,⟨false,166908⟩⟩,
        ⟨⟨true,18423⟩,⟨true,17789⟩⟩, ⟨⟨false,1783⟩,⟨false,2288⟩⟩, ⟨⟨true,492⟩,⟨true,3⟩⟩], [
        ⟨⟨false,14337809549549⟩,⟨false,14351874525881⟩⟩,
        ⟨⟨true,1280271390935⟩,⟨true,1277786259412⟩⟩,
        ⟨⟨false,124107791640⟩,⟨false,124453268982⟩⟩,
        ⟨⟨true,12528301536⟩,⟨true,12483213625⟩⟩, ⟨⟨false,1286567378⟩,⟨false,1292273629⟩⟩,
        ⟨⟨true,135591459⟩,⟨true,134881575⟩⟩, ⟨⟨false,14326013⟩,⟨false,14413676⟩⟩,
        ⟨⟨true,1548185⟩,⟨true,1537107⟩⟩, ⟨⟨false,166155⟩,⟨false,167910⟩⟩,
        ⟨⟨true,18531⟩,⟨true,17897⟩⟩, ⟨⟨false,1796⟩,⟨false,2303⟩⟩, ⟨⟨true,494⟩,⟨true,4⟩⟩,
        ⟨⟨true,150⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14374440034127⟩,⟨false,14388522590734⟩⟩, [
        ⟨⟨false,14312425459474⟩,⟨false,14326531500991⟩⟩,
        ⟨⟨true,1272733266159⟩,⟨true,1270248597127⟩⟩,
        ⟨⟨false,123512203689⟩,⟨false,123856970679⟩⟩,
        ⟨⟨true,12459085880⟩,⟨true,12414139364⟩⟩, ⟨⟨false,1279477915⟩,⟨false,1285162579⟩⟩,
        ⟨⟨true,134818533⟩,⟨true,134111607⟩⟩, ⟨⟨false,14243038⟩,⟨false,14330335⟩⟩,
        ⟨⟨true,1539105⟩,⟨true,1528025⟩⟩, ⟨⟨false,165148⟩,⟨false,166940⟩⟩,
        ⟨⟨true,18439⟩,⟨true,17757⟩⟩, ⟨⟨false,1767⟩,⟨false,2320⟩⟩, ⟨⟨true,508⟩,⟨false,29⟩⟩], [
        ⟨⟨false,14374440034127⟩,⟨false,14388522590734⟩⟩,
        ⟨⟨true,1278970026223⟩,⟨true,1276482112385⟩⟩,
        ⟨⟨false,124154706778⟩,⟨false,124500363883⟩⟩,
        ⟨⟨true,12526585674⟩,⟨true,12481488447⟩⟩, ⟨⟨false,1286630987⟩,⟨false,1292337725⟩⟩,
        ⟨⟨true,135589090⟩,⟨true,134879140⟩⟩, ⟨⟨false,14326080⟩,⟨false,14413791⟩⟩,
        ⟨⟨true,1548201⟩,⟨true,1537075⟩⟩, ⟨⟨false,166139⟩,⟨false,167942⟩⟩,
        ⟨⟨true,18547⟩,⟨true,17865⟩⟩, ⟨⟨false,1780⟩,⟨false,2335⟩⟩, ⟨⟨true,510⟩,⟨false,28⟩⟩,
        ⟨⟨true,166⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14395602530048⟩,⟨false,14409698787866⟩⟩, [
        ⟨⟨false,14333560547160⟩,⟨false,14347680344987⟩⟩,
        ⟨⟨true,1271662536453⟩,⟨true,1269175904323⟩⟩,
        ⟨⟨false,123566842861⟩,⟨false,123911781381⟩⟩,
        ⟨⟨true,12456277222⟩,⟨true,12411318375⟩⟩, ⟨⟨false,1279623314⟩,⟨false,1285308831⟩⟩,
        ⟨⟨true,134810976⟩,⟨true,134103949⟩⟩, ⟨⟨false,14243412⟩,⟨false,14330761⟩⟩,
        ⟨⟨true,1539109⟩,⟨true,1527980⟩⟩, ⟨⟨false,165132⟩,⟨false,166972⟩⟩,
        ⟨⟨true,18455⟩,⟨true,17725⟩⟩, ⟨⟨false,1751⟩,⟨false,2352⟩⟩, ⟨⟨true,524⟩,⟨false,61⟩⟩], [
        ⟨⟨false,14395602530048⟩,⟨false,14409698787866⟩⟩,
        ⟨⟨true,1277897887686⟩,⟨true,1275408011693⟩⟩,
        ⟨⟨false,124209418890⟩,⟨false,124555247568⟩⟩,
        ⟨⟨true,12523773217⟩,⟨true,12478663649⟩⟩, ⟨⟨false,1286776586⟩,⟨false,1292484174⟩⟩,
        ⟨⟨true,135581522⟩,⟨true,134871471⟩⟩, ⟨⟨false,14326454⟩,⟨false,14414219⟩⟩,
        ⟨⟨true,1548204⟩,⟨true,1537030⟩⟩, ⟨⟨false,166123⟩,⟨false,167974⟩⟩,
        ⟨⟨true,18563⟩,⟨true,17833⟩⟩, ⟨⟨false,1764⟩,⟨false,2367⟩⟩, ⟨⟨true,526⟩,⟨false,60⟩⟩,
        ⟨⟨true,182⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14407721807070⟩,⟨false,14421827996389⟩⟩, [
        ⟨⟨false,14345653387010⟩,⟨false,14359783152330⟩⟩,
        ⟨⟨true,1270865914791⟩,⟨true,1268377868500⟩⟩,
        ⟨⟨false,123619548180⟩,⟨false,123964635595⟩⟩,
        ⟨⟨true,12452774900⟩,⟨true,12407802472⟩⟩, ⟨⟨false,1279857051⟩,⟨false,1285543742⟩⟩,
        ⟨⟨true,134795330⟩,⟨true,134088166⟩⟩, ⟨⟨false,14244445⟩,⟨false,14331847⟩⟩,
        ⟨⟨true,1539062⟩,⟨true,1527885⟩⟩, ⟨⟨false,165116⟩,⟨false,167004⟩⟩,
        ⟨⟨true,18471⟩,⟨true,17693⟩⟩, ⟨⟨false,1735⟩,⟨false,2384⟩⟩, ⟨⟨true,540⟩,⟨false,93⟩⟩], [
        ⟨⟨false,14407721807070⟩,⟨false,14421827996389⟩⟩,
        ⟨⟨true,1277099509200⟩,⟨true,1274608219657⟩⟩,
        ⟨⟨false,124262241462⟩,⟨false,124608219120⟩⟩,
        ⟨⟨true,12520263036⟩,⟨true,12475139875⟩⟩, ⟨⟨false,1287010852⟩,⟨false,1292719617⟩⟩,
        ⟨⟨true,135565839⟩,⟨true,134855648⟩⟩, ⟨⟨false,14327488⟩,⟨false,14415307⟩⟩,
        ⟨⟨true,1548157⟩,⟨true,1536935⟩⟩, ⟨⟨false,166107⟩,⟨false,168006⟩⟩,
        ⟨⟨true,18579⟩,⟨true,17801⟩⟩, ⟨⟨false,1748⟩,⟨false,2399⟩⟩, ⟨⟨true,542⟩,⟨false,92⟩⟩,
        ⟨⟨true,198⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14414601548858⟩,⟨false,14428714591015⟩⟩, [
        ⟨⟨false,14352510396953⟩,⟨false,14366647035106⟩⟩,
        ⟨⟨true,1270309341773⟩,⟨true,1267820281807⟩⟩,
        ⟨⟨false,123664855035⟩,⟨false,124010064270⟩⟩,
        ⟨⟨true,12449076089⟩,⟨true,12404090317⟩⟩, ⟨⟨false,1280159892⟩,⟨false,1285847970⟩⟩,
        ⟨⟨true,134770484⟩,⟨true,134063142⟩⟩, ⟨⟨false,14246470⟩,⟨false,14333932⟩⟩,
        ⟨⟨true,1538917⟩,⟨true,1527691⟩⟩, ⟨⟨false,165105⟩,⟨false,167041⟩⟩,
        ⟨⟨true,18487⟩,⟨true,17661⟩⟩, ⟨⟨false,1719⟩,⟨false,2416⟩⟩, ⟨⟨true,556⟩,⟨false,125⟩⟩], [
        ⟨⟨false,14414601548858⟩,⟨false,14428714591015⟩⟩,
        ⟨⟨true,1276541080308⟩,⟨true,1274048777121⟩⟩,
        ⟨⟨false,124307700270⟩,⟨false,124653799889⟩⟩,
        ⟨⟨true,12516551746⟩,⟨true,12471415222⟩⟩, ⟨⟨false,1287314720⟩,⟨false,1293024876⟩⟩,
        ⟨⟨true,135540908⟩,⟨true,134830536⟩⟩, ⟨⟨false,14329520⟩,⟨false,14417399⟩⟩,
        ⟨⟨true,1548012⟩,⟨true,1536741⟩⟩, ⟨⟨false,166096⟩,⟨false,168043⟩⟩,
        ⟨⟨true,18595⟩,⟨true,17769⟩⟩, ⟨⟨false,1732⟩,⟨false,2431⟩⟩, ⟨⟨true,558⟩,⟨false,124⟩⟩,
        ⟨⟨true,214⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14418472816196⟩,⟨false,14432590415849⟩⟩, [
        ⟨⟨false,14356363600327⟩,⟨false,14370504804872⟩⟩,
        ⟨⟨true,1269937354196⟩,⟨true,1267447581377⟩⟩,
        ⟨⟨false,123700841100⟩,⟨false,124046146257⟩⟩,
        ⟨⟨true,12445587649⟩,⟨true,12400589724⟩⟩, ⟨⟨false,1280498754⟩,⟨false,1286188309⟩⟩,
        ⟨⟨true,134737520⟩,⟨true,134029964⟩⟩, ⟨⟨false,14249664⟩,⟨false,14337193⟩⟩,
        ⟨⟨true,1538628⟩,⟨true,1527349⟩⟩, ⟨⟨false,165112⟩,⟨false,167096⟩⟩,
        ⟨⟨true,18503⟩,⟨true,17629⟩⟩, ⟨⟨false,1703⟩,⟨false,2448⟩⟩, ⟨⟨true,572⟩,⟨false,157⟩⟩], [
        ⟨⟨false,14418472816196⟩,⟨false,14432590415849⟩⟩,
        ⟨⟨true,1276167341568⟩,⟨true,1273674325059⟩⟩,
        ⟨⟨false,124343856447⟩,⟨false,124690052172⟩⟩,
        ⟨⟨true,12513046743⟩,⟨true,12467898037⟩⟩, ⟨⟨false,1287655196⟩,⟨false,1293366838⟩⟩,
        ⟨⟨true,135507786⟩,⟨true,134797200⟩⟩, ⟨⟨false,14332729⟩,⟨false,14420676⟩⟩,
        ⟨⟨true,1547720⟩,⟨true,1536399⟩⟩, ⟨⟨false,166103⟩,⟨false,168098⟩⟩,
        ⟨⟨true,18611⟩,⟨true,17737⟩⟩, ⟨⟨false,1716⟩,⟨false,2463⟩⟩, ⟨⟨true,574⟩,⟨false,156⟩⟩,
        ⟨⟨true,230⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14420632150006⟩,⟨false,14434752692839⟩⟩, [
        ⟨⟨false,14358509395315⟩,⟨false,14372653545168⟩⟩,
        ⟨⟨true,1269697049245⟩,⟨true,1267206785936⟩⟩,
        ⟨⟨false,123727794417⟩,⟨false,124073172968⟩⟩,
        ⟨⟨true,12442559811⟩,⟨true,12397551446⟩⟩, ⟨⟨false,1280839407⟩,⟨false,1286530417⟩⟩,
        ⟨⟨true,134699151⟩,⟨true,133991362⟩⟩, ⟨⟨false,14253973⟩,⟨false,14341573⟩⟩,
        ⟨⟨true,1538162⟩,⟨true,1526831⟩⟩, ⟨⟨false,165143⟩,⟨false,167175⟩⟩,
        ⟨⟨true,18519⟩,⟨true,17597⟩⟩, ⟨⟨false,1687⟩,⟨false,2480⟩⟩, ⟨⟨true,588⟩,⟨false,189⟩⟩], [
        ⟨⟨false,14420632150006⟩,⟨false,14434752692839⟩⟩,
        ⟨⟨true,1275925515673⟩,⟨true,1273432007866⟩⟩,
        ⟨⟨false,124370980892⟩,⟨false,124717250222⟩⟩,
        ⟨⟨true,12509999621⟩,⟨true,12464840437⟩⟩, ⟨⟨false,1287998023⟩,⟨false,1293711129⟩⟩,
        ⟨⟨true,135469172⟩,⟨true,134758353⟩⟩, ⟨⟨false,14337066⟩,⟨false,14425085⟩⟩,
        ⟨⟨true,1547250⟩,⟨true,1535879⟩⟩, ⟨⟨false,166134⟩,⟨false,168179⟩⟩,
        ⟨⟨true,18627⟩,⟨true,17705⟩⟩, ⟨⟨false,1700⟩,⟨false,2495⟩⟩, ⟨⟨true,590⟩,⟨false,188⟩⟩,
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
        (hz : (⟨⟨true,225792566418⟩,⟨true,215975498313⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,225792566418⟩,⟨true,215975498313⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z44B1
