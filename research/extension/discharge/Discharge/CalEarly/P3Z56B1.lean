import Discharge.CalEarly.P3Z56D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z56B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z56D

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

private def midA : Iv := ⟨⟨false,22564648537303⟩,⟨false,22566685474002⟩⟩
private def halfA : Iv := ⟨⟨false,4011365821766⟩,⟨false,4011428882340⟩⟩
private def midB : Iv := ⟨⟨false,30674034793742⟩,⟨false,30675084792379⟩⟩
private def halfB : Iv := ⟨⟨false,4096970436037⟩,⟨false,4098020434674⟩⟩
private def midDiff : Iv := ⟨⟨true,8109386256442⟩,⟨true,8108399318375⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137597911967⟩,⟨true,4137545311409⟩⟩,
    ⟨⟨false,131993541784⟩,⟨false,131994460432⟩⟩, ⟨⟨false,1174389051⟩,⟨false,1174479812⟩⟩,
    ⟨⟨true,13619768⟩,⟨true,13619649⟩⟩, ⟨⟨true,1042700⟩,⟨true,1042609⟩⟩,
    ⟨⟨false,10937⟩,⟨false,10941⟩⟩, ⟨⟨false,1351⟩,⟨false,1354⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137545361920⟩,⟨false,4137597897347⟩⟩,
    ⟨⟨false,130198579276⟩,⟨false,130234559050⟩⟩, ⟨⟨false,1425786454⟩,⟨false,1426451785⟩⟩,
    ⟨⟨true,11871291⟩,⟨true,11859093⟩⟩, ⟨⟨true,1251398⟩,⟨true,1250169⟩⟩,
    ⟨⟨false,4890⟩,⟨false,4911⟩⟩, ⟨⟨false,1876⟩,⟨false,1884⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1809116828206⟩,⟨false,1809710248535⟩⟩, [
        ⟨⟨false,1797760380298⟩,⟨false,1798359191222⟩⟩,
        ⟨⟨true,201684342808⟩,⟨true,201524254308⟩⟩,
        ⟨⟨false,22621407170⟩,⟨false,22650043196⟩⟩, ⟨⟨true,2547194467⟩,⟨true,2542750567⟩⟩,
        ⟨⟨false,286202811⟩,⟨false,286843890⟩⟩, ⟨⟨true,32345436⟩,⟨true,32256940⟩⟩,
        ⟨⟨false,3640347⟩,⟨false,3652231⟩⟩, ⟨⟨true,412938⟩,⟨true,411351⟩⟩,
        ⟨⟨false,46528⟩,⟨false,46760⟩⟩, ⟨⟨true,5322⟩,⟨true,5251⟩⟩,
        ⟨⟨false,574⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1809116828206⟩,⟨false,1809710248535⟩⟩,
        ⟨⟨true,202960879658⟩,⟨true,202800781659⟩⟩,
        ⟨⟨false,22765089632⟩,⟨false,22793797456⟩⟩, ⟨⟨true,2563404790⟩,⟨true,2558944667⟩⟩,
        ⟨⟨false,288030410⟩,⟨false,288674262⟩⟩, ⟨⟨true,32552379⟩,⟨true,32463462⟩⟩,
        ⟨⟨false,3663712⟩,⟨false,3675659⟩⟩, ⟨⟨true,415592⟩,⟨true,414000⟩⟩,
        ⟨⟨false,46829⟩,⟨false,47063⟩⟩, ⟨⟨true,5358⟩,⟨true,5283⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3128187385199⟩,⟨false,3129163446258⟩⟩, [
        ⟨⟨false,3110548136323⟩,⟨false,3111533518253⟩⟩,
        ⟨⟨true,329891075097⟩,⟨true,329625439990⟩⟩,
        ⟨⟨false,35144354856⟩,⟨false,35190106309⟩⟩, ⟨⟨true,3775993508⟩,⟨true,3769191174⟩⟩,
        ⟨⟨false,406529826⟩,⟨false,407470886⟩⟩, ⟨⟨true,44208039⟩,⟨true,44083123⟩⟩,
        ⟨⟨false,4804667⟩,⟨false,4820870⟩⟩, ⟨⟨true,528277⟩,⟨true,526161⟩⟩,
        ⟨⟨false,57849⟩,⟨false,58180⟩⟩, ⟨⟨true,6475⟩,⟨true,6350⟩⟩,
        ⟨⟨false,662⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3128187385199⟩,⟨false,3129163446258⟩⟩,
        ⟨⟨true,331782883509⟩,⟨true,331517281036⟩⟩,
        ⟨⟨false,35348406680⟩,⟨false,35394260228⟩⟩, ⟨⟨true,3798143653⟩,⟨true,3791318652⟩⟩,
        ⟨⟨false,408941593⟩,⟨false,409886414⟩⟩, ⟨⟨true,44472725⟩,⟨true,44347255⟩⟩,
        ⟨⟨false,4833727⟩,⟨false,4850003⟩⟩, ⟨⟨true,531498⟩,⟨true,529374⟩⟩,
        ⟨⟨false,58207⟩,⟨false,58539⟩⟩, ⟨⟨true,6516⟩,⟨true,6387⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4081991101819⟩,⟨false,4083207709827⟩⟩, [
        ⟨⟨false,4061060514993⟩,⟨false,4062289129326⟩⟩,
        ⟨⟨true,408845164210⟩,⟨true,408510261770⟩⟩,
        ⟨⟨false,41707888105⟩,⟨false,41763605457⟩⟩, ⟨⟨true,4324674478⟩,⟨true,4316680265⟩⟩,
        ⟨⟨false,452311180⟩,⟨false,453382930⟩⟩, ⟨⟨true,48059250⟩,⟨true,47920683⟩⟩,
        ⟨⟨false,5127094⟩,⟨false,5144707⟩⟩, ⟨⟨true,555583⟩,⟨true,553302⟩⟩,
        ⟨⟨false,60117⟩,⟨false,60510⟩⟩, ⟨⟨true,6695⟩,⟨true,6519⟩⟩,
        ⟨⟨false,654⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4081991101819⟩,⟨false,4083207709827⟩⟩,
        ⟨⟨true,411011474787⟩,⟨true,410676647652⟩⟩,
        ⟨⟨false,41934897698⟩,⟨false,41990729151⟩⟩, ⟨⟨true,4348751395⟩,⟨true,4340732169⟩⟩,
        ⟨⟨false,454884646⟩,⟨false,455960470⟩⟩, ⟨⟨true,48337591⟩,⟨true,48198432⟩⟩,
        ⟨⟨false,5157303⟩,⟨false,5174996⟩⟩, ⟨⟨true,558902⟩,⟨true,556611⟩⟩,
        ⟨⟨false,60484⟩,⟨false,60878⟩⟩, ⟨⟨true,6736⟩,⟨true,6557⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4765965056329⟩,⟨false,4767328279846⟩⟩, [
        ⟨⟨false,4743431023290⟩,⟨false,4744807970948⟩⟩,
        ⟨⟨true,455520222973⟩,⟨true,455139939402⟩⟩,
        ⟨⟨false,44906442408⟩,⟨false,44967773186⟩⟩, ⟨⟨true,4545462244⟩,⟨true,4536903593⟩⟩,
        ⟨⟨false,467529040⟩,⟨false,468652521⟩⟩, ⟨⟨true,49119076⟩,⟨true,48975987⟩⟩,
        ⟨⟨false,5200512⟩,⟨false,5218538⟩⟩, ⟨⟨true,560761⟩,⟨true,558407⟩⟩,
        ⟨⟨false,60452⟩,⟨false,60897⟩⟩, ⟨⟨true,6744⟩,⟨true,6520⟩⟩,
        ⟨⟨false,638⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4765965056329⟩,⟨false,4767328279846⟩⟩,
        ⟨⟨true,457796904263⟩,⟨true,457416724584⟩⟩,
        ⟨⟨false,45141080857⟩,⟨false,45202530151⟩⟩, ⟨⟨true,4570068963⟩,⟨true,4561484545⟩⟩,
        ⟨⟨false,470139322⟩,⟨false,471266960⟩⟩, ⟨⟨true,49399997⟩,⟨true,49256305⟩⟩,
        ⟨⟨false,5230903⟩,⟨false,5249006⟩⟩, ⟨⟨true,564093⟩,⟨true,561728⟩⟩,
        ⟨⟨false,60820⟩,⟨false,61265⟩⟩, ⟨⟨true,6785⟩,⟨true,6558⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5252383112021⟩,⟨false,5253832220471⟩⟩, [
        ⟨⟨false,5229144997244⟩,⟨false,5230608844853⟩⟩,
        ⟨⟨true,481588477851⟩,⟨true,481178441676⟩⟩,
        ⟨⟨false,46311040733⟩,⟨false,46375386088⟩⟩, ⟨⟨true,4621933179⟩,⟨true,4613131339⟩⟩,
        ⟨⟨false,471690118⟩,⟨false,472831418⟩⟩, ⟨⟨true,49348744⟩,⟨true,49204391⟩⟩,
        ⟨⟨false,5213099⟩,⟨false,5231242⟩⟩, ⟨⟨true,561490⟩,⟨true,559081⟩⟩,
        ⟨⟨false,60467⟩,⟨false,60960⟩⟩, ⟨⟨true,6776⟩,⟨true,6504⟩⟩,
        ⟨⟨false,622⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5252383112021⟩,⟨false,5253832220471⟩⟩,
        ⟨⟨true,483903355036⟩,⟨true,483493437525⟩⟩,
        ⟨⟨false,46547765020⟩,⟨false,46612230361⟩⟩, ⟨⟨true,4646654606⟩,⟨true,4637826794⟩⟩,
        ⟨⟨false,474306721⟩,⟨false,475452194⟩⟩, ⟨⟨true,49630015⟩,⟨true,49485058⟩⟩,
        ⟨⟨false,5243511⟩,⟨false,5261730⟩⟩, ⟨⟨true,564823⟩,⟨true,562404⟩⟩,
        ⟨⟨false,60835⟩,⟨false,61328⟩⟩, ⟨⟨true,6817⟩,⟨true,6542⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5595442555938⟩,⟨false,5596939288127⟩⟩, [
        ⟨⟨false,5571942376993⟩,⟨false,5573454385217⟩⟩,
        ⟨⟨true,494913373504⟩,⟨true,494483754509⟩⟩,
        ⟨⟨false,46833672982⟩,⟨false,46899518681⟩⟩, ⟨⟨true,4642786668⟩,⟨true,4633894751⟩⟩,
        ⟨⟨false,472523852⟩,⟨false,473670077⟩⟩, ⟨⟨true,49382826⟩,⟨true,49238188⟩⟩,
        ⟨⟨false,5214460⟩,⟨false,5232660⟩⟩, ⟨⟨true,561572⟩,⟨true,559113⟩⟩,
        ⟨⟨false,60451⟩,⟨false,60992⟩⟩, ⟨⟨true,6808⟩,⟨true,6488⟩⟩,
        ⟨⟨false,606⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5595442555938⟩,⟨false,5596939288127⟩⟩,
        ⟨⟨true,497238656288⟩,⟨true,496809161661⟩⟩,
        ⟨⟨false,47070815330⟩,⟨false,47136781436⟩⟩, ⟨⟨true,4667525098⟩,⟨true,4658607155⟩⟩,
        ⟨⟨false,475141150⟩,⟨false,476291547⟩⟩, ⟨⟨true,49664125⟩,⟨true,49518882⟩⟩,
        ⟨⟨false,5244872⟩,⟨false,5263149⟩⟩, ⟨⟨true,564905⟩,⟨true,562436⟩⟩,
        ⟨⟨false,60819⟩,⟨false,61360⟩⟩, ⟨⟨true,6849⟩,⟨true,6526⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5835391387283⟩,⟨false,5836912383601⟩⟩, [
        ⟨⟨false,5811819927558⟩,⟨false,5813356432866⟩⟩,
        ⟨⟨true,500671644421⟩,⟨true,500229042242⟩⟩,
        ⟨⟨false,46975655533⟩,⟨false,47042146185⟩⟩, ⟨⟨true,4646419635⟩,⟨true,4637502621⟩⟩,
        ⟨⟨false,472617751⟩,⟨false,473764897⟩⟩, ⟨⟨true,49385370⟩,⟨true,49240662⟩⟩,
        ⟨⟨false,5214503⟩,⟨false,5232752⟩⟩, ⟨⟨true,561604⟩,⟨true,559097⟩⟩,
        ⟨⟨false,60435⟩,⟨false,61024⟩⟩, ⟨⟨true,6840⟩,⟨true,6472⟩⟩,
        ⟨⟨false,590⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5835391387283⟩,⟨false,5836912383601⟩⟩,
        ⟨⟨true,502998737083⟩,⟨true,502556260552⟩⟩,
        ⟨⟨false,47212845024⟩,⟨false,47279456176⟩⟩, ⟨⟨true,4671159327⟩,⟨true,4662216275⟩⟩,
        ⟨⟨false,475235080⟩,⟨false,476386405⟩⟩, ⟨⟨true,49666671⟩,⟨true,49521356⟩⟩,
        ⟨⟨false,5244915⟩,⟨false,5263241⟩⟩, ⟨⟨true,564937⟩,⟨true,562420⟩⟩,
        ⟨⟨false,60803⟩,⟨false,61392⟩⟩, ⟨⟨true,6881⟩,⟨true,6510⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6001831294876⟩,⟨false,6003362855214⟩⟩, [
        ⟨⟨false,5978251459253⟩,⟨false,5979798583421⟩⟩,
        ⟨⟨true,502181583141⟩,⟨true,501730284221⟩⟩,
        ⟨⟨false,46992260895⟩,⟨false,47058933440⟩⟩, ⟨⟨true,4646626288⟩,⟨true,4637705918⟩⟩,
        ⟨⟨false,472620369⟩,⟨false,473767613⟩⟩, ⟨⟨true,49385433⟩,⟨true,49240677⟩⟩,
        ⟨⟨false,5214487⟩,⟨false,5232784⟩⟩, ⟨⟨true,561636⟩,⟨true,559081⟩⟩,
        ⟨⟨false,60419⟩,⟨false,61056⟩⟩, ⟨⟨true,6872⟩,⟨true,6456⟩⟩,
        ⟨⟨false,574⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6001831294876⟩,⟨false,6003362855214⟩⟩,
        ⟨⟨true,504508778300⟩,⟨true,504057605014⟩⟩,
        ⟨⟨false,47229451715⟩,⟨false,47296244765⟩⟩, ⟨⟨true,4671365997⟩,⟨true,4662419589⟩⟩,
        ⟨⟨false,475237699⟩,⟨false,476389121⟩⟩, ⟨⟨true,49666734⟩,⟨true,49521371⟩⟩,
        ⟨⟨false,5244899⟩,⟨false,5263273⟩⟩, ⟨⟨true,564969⟩,⟨true,562404⟩⟩,
        ⟨⟨false,60787⟩,⟨false,61424⟩⟩, ⟨⟨true,6913⟩,⟨true,6494⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6116323988519⟩,⟨false,6117862773978⟩⟩, [
        ⟨⟨false,6092741043662⟩,⟨false,6094295420510⟩⟩,
        ⟨⟨true,501503083806⟩,⟨true,501045873946⟩⟩,
        ⟨⟨false,46998411920⟩,⟨false,47065163921⟩⟩, ⟨⟨true,4646563402⟩,⟨true,4637641826⟩⟩,
        ⟨⟨false,472621039⟩,⟨false,473768344⟩⟩, ⟨⟨true,49385446⟩,⟨true,49240642⟩⟩,
        ⟨⟨false,5214471⟩,⟨false,5232816⟩⟩, ⟨⟨true,561653⟩,⟨true,559050⟩⟩,
        ⟨⟨false,60403⟩,⟨false,61088⟩⟩, ⟨⟨true,6889⟩,⟨true,6425⟩⟩,
        ⟨⟨false,558⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6116323988519⟩,⟨false,6117862773978⟩⟩,
        ⟨⟨true,503830247080⟩,⟨true,503373163135⟩⟩,
        ⟨⟨false,47235603089⟩,⟨false,47302475597⟩⟩, ⟨⟨true,4671303108⟩,⟨true,4662355493⟩⟩,
        ⟨⟨false,475238369⟩,⟨false,476389852⟩⟩, ⟨⟨true,49666747⟩,⟨true,49521336⟩⟩,
        ⟨⟨false,5244883⟩,⟨false,5263305⟩⟩, ⟨⟨true,564986⟩,⟨true,562373⟩⟩,
        ⟨⟨false,60771⟩,⟨false,61456⟩⟩, ⟨⟨true,6930⟩,⟨true,6463⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6194428919446⟩,⟨false,6195975915603⟩⟩, [
        ⟨⟨false,6170827952964⟩,⟨false,6172390618273⟩⟩,
        ⟨⟨true,499863925714⟩,⟨true,499402633686⟩⟩,
        ⟨⟨false,47034291272⟩,⟨false,47101205924⟩⟩, ⟨⟨true,4645747885⟩,⟨true,4636820627⟩⟩,
        ⟨⟨false,472640185⟩,⟨false,473787698⟩⟩, ⟨⟨true,49385005⟩,⟨true,49240150⟩⟩,
        ⟨⟨false,5214461⟩,⟨false,5232854⟩⟩, ⟨⟨true,561669⟩,⟨true,559018⟩⟩,
        ⟨⟨false,60387⟩,⟨false,61120⟩⟩, ⟨⟨true,6905⟩,⟨true,6393⟩⟩,
        ⟨⟨false,542⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6194428919446⟩,⟨false,6195975915603⟩⟩,
        ⟨⟨true,502190679240⟩,⟨true,501729514151⟩⟩,
        ⟨⟨false,47271492072⟩,⟨false,47338527224⟩⟩, ⟨⟨true,4670487360⟩,⟨true,4661534059⟩⟩,
        ⟨⟨false,475257523⟩,⟨false,476409211⟩⟩, ⟨⟨true,49666306⟩,⟨true,49520844⟩⟩,
        ⟨⟨false,5244873⟩,⟨false,5263343⟩⟩, ⟨⟨true,565002⟩,⟨true,562341⟩⟩,
        ⟨⟨false,60755⟩,⟨false,61488⟩⟩, ⟨⟨true,6946⟩,⟨true,6431⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6247269628925⟩,⟨false,6248824416558⟩⟩, [
        ⟨⟨false,6223633603524⟩,⟨false,6225204150809⟩⟩,
        ⟨⟨true,497956443876⟩,⟨true,497492295339⟩⟩,
        ⟨⟨false,47104196401⟩,⟨false,47171306411⟩⟩, ⟨⟨true,4643149814⟩,⟨true,4634211909⟩⟩,
        ⟨⟨false,472738024⟩,⟨false,473886120⟩⟩, ⟨⟨true,49381297⟩,⟨true,49236368⟩⟩,
        ⟨⟨false,5214582⟩,⟨false,5233023⟩⟩, ⟨⟨true,561685⟩,⟨true,558986⟩⟩,
        ⟨⟨false,60371⟩,⟨false,61152⟩⟩, ⟨⟨true,6921⟩,⟨true,6361⟩⟩,
        ⟨⟨false,526⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6247269628925⟩,⟨false,6248824416558⟩⟩,
        ⟨⟨true,500281894408⟩,⟨true,499817874468⟩⟩,
        ⟨⟨false,47341446295⟩,⟨false,47408676785⟩⟩, ⟨⟨true,4667887421⟩,⟨true,4658923463⟩⟩,
        ⟨⟨false,475355436⟩,⟨false,476507706⟩⟩, ⟨⟨true,49662595⟩,⟨true,49517060⟩⟩,
        ⟨⟨false,5244994⟩,⟨false,5263512⟩⟩, ⟨⟨true,565018⟩,⟨true,562309⟩⟩,
        ⟨⟨false,60739⟩,⟨false,61520⟩⟩, ⟨⟨true,6962⟩,⟨true,6399⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6282722248836⟩,⟨false,6284283775670⟩⟩, [
        ⟨⟨false,6259039140396⟩,⟨false,6260616510427⟩⟩,
        ⟨⟨true,496139456150⟩,⟨true,495673286017⟩⟩,
        ⟨⟨false,47198117708⟩,⟨false,47265421693⟩⟩, ⟨⟨true,4638259948⟩,⟨true,4629307561⟩⟩,
        ⟨⟨false,472994383⟩,⟨false,474143510⟩⟩, ⟨⟨true,49367786⟩,⟨true,49222745⟩⟩,
        ⟨⟨false,5215279⟩,⟨false,5233769⟩⟩, ⟨⟨true,561670⟩,⟨true,558923⟩⟩,
        ⟨⟨false,60355⟩,⟨false,61184⟩⟩, ⟨⟨true,6937⟩,⟨true,6329⟩⟩,
        ⟨⟨false,510⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6282722248836⟩,⟨false,6284283775670⟩⟩,
        ⟨⟨true,498462455476⟩,⟨true,497996415855⟩⟩,
        ⟨⟨false,47435496130⟩,⟨false,47502920595⟩⟩, ⟨⟨true,4662990771⟩,⟨true,4654012322⟩⟩,
        ⟨⟨false,475612155⟩,⟨false,476765456⟩⟩, ⟨⟨true,49649065⟩,⟨true,49503419⟩⟩,
        ⟨⟨false,5245691⟩,⟨false,5264261⟩⟩, ⟨⟨true,565003⟩,⟨true,562246⟩⟩,
        ⟨⟨false,60723⟩,⟨false,61552⟩⟩, ⟨⟨true,6978⟩,⟨true,6367⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6306311683628⟩,⟨false,6307878707712⟩⟩, [
        ⟨⟨false,6282576043544⟩,⟨false,6284158979134⟩⟩,
        ⟨⟨true,494572354372⟩,⟨true,494104741290⟩⟩,
        ⟨⟨false,47302906178⟩,⟨false,47370385330⟩⟩, ⟨⟨true,4631222530⟩,⟨true,4622253327⟩⟩,
        ⟨⟨false,473469021⟩,⟨false,474619646⟩⟩, ⟨⟨true,49335659⟩,⟨true,49190450⟩⟩,
        ⟨⟨false,5217442⟩,⟨false,5235989⟩⟩, ⟨⟨true,561545⟩,⟨true,558748⟩⟩,
        ⟨⟨false,60341⟩,⟨false,61218⟩⟩, ⟨⟨true,6953⟩,⟨true,6297⟩⟩,
        ⟨⟨false,494⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6306311683628⟩,⟨false,6307878707712⟩⟩,
        ⟨⟨true,496891825851⟩,⟨true,496424345095⟩⟩,
        ⟨⟨false,47540522547⟩,⟨false,47608122221⟩⟩, ⟨⟨true,4655937237⟩,⟨true,4646941958⟩⟩,
        ⟨⟨false,476087889⟩,⟨false,477242690⟩⟩, ⟨⟨true,49616864⟩,⟨true,49471048⟩⟩,
        ⟨⟨false,5247859⟩,⟨false,5266488⟩⟩, ⟨⟨true,564876⟩,⟨true,562071⟩⟩,
        ⟨⟨false,60709⟩,⟨false,61586⟩⟩, ⟨⟨true,6994⟩,⟨true,6335⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6321877655490⟩,⟨false,6323448980410⟩⟩, [
        ⟨⟨false,6298089677742⟩,⟨false,6299676965504⟩⟩,
        ⟨⟨true,493301701428⟩,⟨true,492833043035⟩⟩,
        ⟨⟨false,47407277330⟩,⟨false,47474906159⟩⟩, ⟨⟨true,4622624653⟩,⟨true,4613637981⟩⟩,
        ⟨⟨false,474179329⟩,⟨false,475331834⟩⟩, ⟨⟨true,49276829⟩,⟨true,49131386⟩⟩,
        ⟨⟨false,5222308⟩,⟨false,5240920⟩⟩, ⟨⟨true,561161⟩,⟨true,558313⟩⟩,
        ⟨⟨false,60351⟩,⟨false,61276⟩⟩, ⟨⟨true,6969⟩,⟨true,6265⟩⟩,
        ⟨⟨false,478⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6321877655490⟩,⟨false,6323448980410⟩⟩,
        ⟨⟨true,495616861390⟩,⟨true,495148336997⟩⟩,
        ⟨⟨false,47645249894⟩,⟨false,47712999328⟩⟩, ⟨⟨true,4647309841⟩,⟨true,4638297080⟩⟩,
        ⟨⟨false,476800651⟩,⟨false,477957333⟩⟩, ⟨⟨true,49557831⟩,⟨true,49411782⟩⟩,
        ⟨⟨false,5252742⟩,⟨false,5271437⟩⟩, ⟨⟨true,564490⟩,⟨true,561635⟩⟩,
        ⟨⟨false,60719⟩,⟨false,61645⟩⟩, ⟨⟨true,7010⟩,⟨true,6303⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6332064142870⟩,⟨false,6333638726099⟩⟩, [
        ⟨⟨false,6308227918974⟩,⟨false,6309818501047⟩⟩,
        ⟨⟨true,492315321695⟩,⟨true,491845892549⟩⟩,
        ⟨⟨false,47503441421⟩,⟨false,47571193569⟩⟩, ⟨⟨true,4613230086⟩,⟨true,4604226550⟩⟩,
        ⟨⟨false,475099007⟩,⟨false,476253634⟩⟩, ⟨⟨true,49186632⟩,⟨true,49040894⟩⟩,
        ⟨⟨false,5231152⟩,⟨false,5249841⟩⟩, ⟨⟨true,560312⟩,⟨true,557412⟩⟩,
        ⟨⟨false,60412⟩,⟨false,61386⟩⟩, ⟨⟨true,6985⟩,⟨true,6233⟩⟩,
        ⟨⟨false,462⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6332064142870⟩,⟨false,6333638726099⟩⟩,
        ⟨⟨true,494625768241⟩,⟨true,494156474312⟩⟩,
        ⟨⟨false,47741875400⟩,⟨false,47809748287⟩⟩, ⟨⟨true,4637870012⟩,⟨true,4628840354⟩⟩,
        ⟨⟨false,477724782⟩,⟨false,478883589⟩⟩, ⟨⟨true,49467198⟩,⟨true,49320851⟩⟩,
        ⟨⟨false,5261630⟩,⟨false,5280400⟩⟩, ⟨⟨true,563636⟩,⟨true,560732⟩⟩,
        ⟨⟨false,60781⟩,⟨false,61756⟩⟩, ⟨⟨true,7026⟩,⟨true,6271⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6338675066879⟩,⟨false,6340252054807⟩⟩, [
        ⟨⟨false,6314796859307⟩,⟨false,6316389869681⟩⟩,
        ⟨⟨true,491574722162⟩,⟨true,491104727220⟩⟩,
        ⟨⟨false,47587067103⟩,⟨false,47654918103⟩⟩, ⟨⟨true,4603772871⟩,⟨true,4594753900⟩⟩,
        ⟨⟨false,476170171⟩,⟨false,477327052⟩⟩, ⟨⟨true,49065138⟩,⟨true,48919051⟩⟩,
        ⟨⟨false,5244936⟩,⟨false,5263710⟩⟩, ⟨⟨true,558765⟩,⟨true,555810⟩⟩,
        ⟨⟨false,60566⟩,⟨false,61590⟩⟩, ⟨⟨true,6989⟩,⟨true,6188⟩⟩,
        ⟨⟨false,446⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6338675066879⟩,⟨false,6340252054807⟩⟩,
        ⟨⟨true,493880420656⟩,⟨true,493410561621⟩⟩,
        ⟨⟨false,47826038870⟩,⟨false,47894010787⟩⟩, ⟨⟨true,4628351787⟩,⟨true,4619306651⟩⟩,
        ⟨⟨false,478802878⟩,⟨false,479963947⟩⟩, ⟨⟨true,49344912⟩,⟨true,49198217⟩⟩,
        ⟨⟨false,5275502⟩,⟨false,5294362⟩⟩, ⟨⟨true,562079⟩,⟨true,559121⟩⟩,
        ⟨⟨false,60937⟩,⟨false,61960⟩⟩, ⟨⟨true,7029⟩,⟨true,6226⟩⟩,
        ⟨⟨false,450⟩,⟨false,1224⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5353129445944⟩,⟨false,5359577453146⟩⟩, [
        ⟨⟨false,5320454239396⟩,⟨false,5326906674902⟩⟩,
        ⟨⟨true,589089005918⟩,⟨true,587931031746⟩⟩,
        ⟨⟨false,65056232506⟩,⟨false,65234291249⟩⟩, ⟨⟨true,7233598295⟩,⟨true,7208260143⟩⟩,
        ⟨⟨false,799731720⟩,⟨false,803173915⟩⟩, ⟨⟨true,89296448⟩,⟨true,88842953⟩⟩,
        ⟨⟨false,9882292⟩,⟨false,9940783⟩⟩, ⟨⟨true,1108066⟩,⟨true,1100613⟩⟩,
        ⟨⟨false,122715⟩,⟨false,123684⟩⟩, ⟨⟨true,13838⟩,⟨true,13681⟩⟩,
        ⟨⟨false,1506⟩,⟨false,1572⟩⟩, ⟨⟨true,201⟩,⟨true,142⟩⟩], [
        ⟨⟨false,5353129445944⟩,⟨false,5359577453146⟩⟩,
        ⟨⟨true,592711782707⟩,⟨true,591551487997⟩⟩,
        ⟨⟨false,65457912884⟩,⟨false,65636545226⟩⟩, ⟨⟨true,7278321030⟩,⟨true,7252883555⟩⟩,
        ⟨⟨false,804695374⟩,⟨false,808152631⟩⟩, ⟨⟨true,89851406⟩,⟨true,89395776⟩⟩,
        ⟨⟨false,9943939⟩,⟨false,10002718⟩⟩, ⟨⟨true,1114985⟩,⟨true,1107493⟩⟩,
        ⟨⟨false,123483⟩,⟨false,124455⟩⟩, ⟨⟨true,13927⟩,⟨true,13768⟩⟩,
        ⟨⟨false,1516⟩,⟨false,1582⟩⟩, ⟨⟨true,202⟩,⟨true,146⟩⟩, ⟨⟨true,8⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8736957622157⟩,⟨false,8746979280482⟩⟩, [
        ⟨⟨false,8688578955838⟩,⟨false,8698611133612⟩⟩,
        ⟨⟨true,914019151535⟩,⟨true,912249160650⟩⟩,
        ⟨⟨false,96341016456⟩,⟨false,96604330347⟩⟩, ⟨⟨true,10267594993⟩,⟨true,10231442519⟩⟩,
        ⟨⟨false,1092385194⟩,⟨false,1097127743⟩⟩, ⟨⟨true,117825998⟩,⟨true,117221391⟩⟩,
        ⟨⟨false,12638761⟩,⟨false,12714428⟩⟩, ⟨⟨true,1378183⟩,⟨true,1368785⟩⟩,
        ⟨⟨false,148832⟩,⟨false,150048⟩⟩, ⟨⟨true,16438⟩,⟨true,16209⟩⟩,
        ⟨⟨false,1731⟩,⟨false,1848⟩⟩, ⟨⟨true,251⟩,⟨true,140⟩⟩], [
        ⟨⟨false,8736957622157⟩,⟨false,8746979280482⟩⟩,
        ⟨⟨true,919160134364⟩,⟨true,917387120942⟩⟩,
        ⟨⟨false,96889597098⟩,⟨false,97153679491⟩⟩, ⟨⟨true,10326594089⟩,⟨true,10290310883⟩⟩,
        ⟨⟨false,1098732516⟩,⟨false,1103494411⟩⟩, ⟨⟨true,118516116⟩,⟨true,117908840⟩⟩,
        ⟨⟨false,12713530⟩,⟨false,12789548⟩⟩, ⟨⟨true,1386390⟩,⟨true,1376944⟩⟩,
        ⟨⟨false,149725⟩,⟨false,150943⟩⟩, ⟨⟨true,16537⟩,⟨true,16306⟩⟩,
        ⟨⟨false,1741⟩,⟨false,1858⟩⟩, ⟨⟨true,252⟩,⟨true,144⟩⟩, ⟨⟨true,24⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10857475214459⟩,⟨false,10869421741310⟩⟩, [
        ⟨⟨false,10801950305229⟩,⟨false,10813912205937⟩⟩,
        ⟨⟨true,1087619009874⟩,⟨true,1085531803744⟩⟩,
        ⟨⟨false,110584632845⟩,⟨false,110887354215⟩⟩,
        ⟨⟨true,11445655066⟩,⟨true,11405134690⟩⟩, ⟨⟨false,1189332749⟩,⟨false,1194530520⟩⟩,
        ⟨⟨true,125898537⟩,⟨true,125248237⟩⟩, ⟨⟨false,13304871⟩,⟨false,13385032⟩⟩,
        ⟨⟨true,1434031⟩,⟨true,1424172⟩⟩, ⟨⟨false,153427⟩,⟨false,154727⟩⟩,
        ⟨⟨true,16854⟩,⟨true,16569⟩⟩, ⟨⟨false,1737⟩,⟨false,1905⟩⟩, ⟨⟨true,283⟩,⟨true,124⟩⟩], [
        ⟨⟨false,10857475214459⟩,⟨false,10869421741310⟩⟩,
        ⟨⟨true,1093349018177⟩,⟨true,1091258627703⟩⟩,
        ⟨⟨false,111181854275⟩,⟨false,111485404805⟩⟩,
        ⟨⟨true,11508690463⟩,⟨true,11468030342⟩⟩, ⟨⟨false,1196014284⟩,⟨false,1201232490⟩⟩,
        ⟨⟨true,126616570⟩,⟨true,125963486⟩⟩, ⟨⟨false,13381957⟩,⟨false,13462486⟩⟩,
        ⟨⟨true,1442435⟩,⟨true,1432526⟩⟩, ⟨⟨false,154336⟩,⟨false,155640⟩⟩,
        ⟨⟨true,16953⟩,⟨true,16669⟩⟩, ⟨⟨false,1748⟩,⟨false,1915⟩⟩, ⟨⟨true,284⟩,⟨true,128⟩⟩,
        ⟨⟨true,40⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12174847360479⟩,⟨false,12187794358642⟩⟩, [
        ⟨⟨false,12116297503141⟩,⟨false,12129263020612⟩⟩,
        ⟨⟨true,1176647883389⟩,⟨true,1174398970260⟩⟩,
        ⟨⟨false,116615593415⟩,⟨false,116935816813⟩⟩,
        ⟨⟨true,11858084298⟩,⟨true,11815916241⟩⟩, ⟨⟨false,1217411259⟩,⟨false,1222753577⟩⟩,
        ⟨⟨true,127836595⟩,⟨true,127174109⟩⟩, ⟨⟨false,13437389⟩,⟨false,13518577⟩⟩,
        ⟨⟨true,1443280⟩,⟨true,1433302⟩⟩, ⟨⟨false,154036⟩,⟨false,155391⟩⟩,
        ⟨⟨true,16923⟩,⟨true,16588⟩⟩, ⟨⟨false,1721⟩,⟨false,1937⟩⟩, ⟨⟨true,315⟩,⟨true,108⟩⟩], [
        ⟨⟨false,12174847360479⟩,⟨false,12187794358642⟩⟩,
        ⟨⟨true,1182583942981⟩,⟨true,1180331831025⟩⟩,
        ⟨⟨false,117226898347⟩,⟨false,117547967898⟩⟩,
        ⟨⟨true,11922087969⟩,⟨true,11879777875⟩⟩, ⟨⟨false,1224159271⟩,⟨false,1229522264⟩⟩,
        ⟨⟨true,128559238⟩,⟨true,127893949⟩⟩, ⟨⟨false,13514797⟩,⟨false,13596351⟩⟩,
        ⟨⟨true,1451706⟩,⟨true,1441678⟩⟩, ⟨⟨false,154948⟩,⟨false,156306⟩⟩,
        ⟨⟨true,17022⟩,⟨true,16688⟩⟩, ⟨⟨false,1732⟩,⟨false,1947⟩⟩, ⟨⟨true,316⟩,⟨true,112⟩⟩,
        ⟨⟨true,56⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12986197082659⟩,⟨false,12999639998457⟩⟩, [
        ⟨⟨false,12926492336705⟩,⟨false,12939955518187⟩⟩,
        ⟨⟨true,1219790842713⟩,⟨true,1217460734971⟩⟩,
        ⟨⟨false,118918264054⟩,⟨false,119245849130⟩⟩,
        ⟨⟨true,11982506442⟩,⟨true,11939774912⟩⟩, ⟨⟨false,1224111307⟩,⟨false,1229493469⟩⟩,
        ⟨⟨true,128203702⟩,⟨true,127538494⟩⟩, ⟨⟨false,13457294⟩,⟨false,13538690⟩⟩,
        ⟨⟨true,1444410⟩,⟨true,1434372⟩⟩, ⟨⟨false,154073⟩,⟨false,155476⟩⟩,
        ⟨⟨true,16955⟩,⟨true,16572⟩⟩, ⟨⟨false,1705⟩,⟨false,1969⟩⟩, ⟨⟨true,347⟩,⟨true,92⟩⟩], [
        ⟨⟨false,12986197082659⟩,⟨false,12999639998457⟩⟩,
        ⟨⟨true,1225789013357⟩,⟨true,1223455716328⟩⟩,
        ⟨⟨false,119532929372⟩,⟨false,119861364779⟩⟩,
        ⟨⟨true,12046693366⟩,⟨true,12003819310⟩⟩, ⟨⟨false,1230869311⟩,⟨false,1236272187⟩⟩,
        ⟨⟨true,128926899⟩,⟨true,128258883⟩⟩, ⟨⟨false,13534735⟩,⟨false,13616494⟩⟩,
        ⟨⟨true,1452837⟩,⟨true,1442750⟩⟩, ⟨⟨false,154985⟩,⟨false,156391⟩⟩,
        ⟨⟨true,17054⟩,⟨true,16672⟩⟩, ⟨⟨false,1716⟩,⟨false,1979⟩⟩, ⟨⟨true,348⟩,⟨true,96⟩⟩,
        ⟨⟨true,72⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13481579655121⟩,⟨false,13495251971503⟩⟩, [
        ⟨⟨false,13421500479772⟩,⟨false,13435193890267⟩⟩,
        ⟨⟨true,1238940533240⟩,⟨true,1236570007383⟩⟩,
        ⟨⟨false,119664569579⟩,⟨false,119995015014⟩⟩,
        ⟨⟨true,12012140896⟩,⟨true,11969243775⟩⟩, ⟨⟨false,1225286943⟩,⟨false,1230677922⟩⟩,
        ⟨⟨true,128251514⟩,⟨true,127585827⟩⟩, ⟨⟨false,13459196⟩,⟨false,13540657⟩⟩,
        ⟨⟨true,1444513⟩,⟨true,1434426⟩⟩, ⟨⟨false,154057⟩,⟨false,155508⟩⟩,
        ⟨⟨true,16987⟩,⟨true,16556⟩⟩, ⟨⟨false,1689⟩,⟨false,2001⟩⟩, ⟨⟨true,379⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13481579655121⟩,⟨false,13495251971503⟩⟩,
        ⟨⟨true,1244953482661⟩,⟨true,1242579773436⟩⟩,
        ⟨⟨false,120279824726⟩,⟨false,120611121357⟩⟩,
        ⟨⟨true,12076351658⟩,⟨true,12033311930⟩⟩, ⟨⟨false,1232045913⟩,⟨false,1237457610⟩⟩,
        ⟨⟨true,128974752⟩,⟨true,128306258⟩⟩, ⟨⟨false,13536637⟩,⟨false,13618463⟩⟩,
        ⟨⟨true,1452940⟩,⟨true,1442804⟩⟩, ⟨⟨false,154969⟩,⟨false,156423⟩⟩,
        ⟨⟨true,17086⟩,⟨true,16656⟩⟩, ⟨⟨false,1700⟩,⟨false,2011⟩⟩, ⟨⟨true,380⟩,⟨true,80⟩⟩,
        ⟨⟨true,88⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13781431256379⟩,⟨false,13795198026306⟩⟩, [
        ⟨⟨false,13721262876657⟩,⟨false,13735051052814⟩⟩,
        ⟨⟨true,1246147741989⟩,⟨true,1243757021859⟩⟩,
        ⟨⟨false,119842155042⟩,⟨false,120173564160⟩⟩,
        ⟨⟨true,12016684247⟩,⟨true,11973750288⟩⟩, ⟨⟨false,1225403947⟩,⟨false,1230796251⟩⟩,
        ⟨⟨true,128254675⟩,⟨true,127588908⟩⟩, ⟨⟨false,13459255⟩,⟨false,13540766⟩⟩,
        ⟨⟨true,1444545⟩,⟨true,1434410⟩⟩, ⟨⟨false,154041⟩,⟨false,155540⟩⟩,
        ⟨⟨true,17019⟩,⟨true,16540⟩⟩, ⟨⟨false,1673⟩,⟨false,2033⟩⟩, ⟨⟨true,411⟩,⟨true,60⟩⟩], [
        ⟨⟨false,13781431256379⟩,⟨false,13795198026306⟩⟩,
        ⟨⟨true,1252162953548⟩,⟨true,1249769051463⟩⟩,
        ⟨⟨false,120457468962⟩,⟨false,120789729419⟩⟩,
        ⟨⟨true,12080896572⟩,⟨true,12037819999⟩⟩, ⟨⟨false,1232162960⟩,⟨false,1237575980⟩⟩,
        ⟨⟨true,128977914⟩,⟨true,128309339⟩⟩, ⟨⟨false,13536696⟩,⟨false,13618572⟩⟩,
        ⟨⟨true,1452972⟩,⟨true,1442788⟩⟩, ⟨⟨false,154953⟩,⟨false,156455⟩⟩,
        ⟨⟨true,17118⟩,⟨true,16640⟩⟩, ⟨⟨false,1684⟩,⟨false,2043⟩⟩, ⟨⟨true,412⟩,⟨true,64⟩⟩,
        ⟨⟨true,104⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13961361859427⟩,⟨false,13975158676977⟩⟩, [
        ⟨⟨false,13901184070722⟩,⟨false,13915002358217⟩⟩,
        ⟨⟨true,1247825133244⟩,⟨true,1245424086839⟩⟩,
        ⟨⟨false,119860799330⟩,⟨false,120192426912⟩⟩,
        ⟨⟨true,12016917807⟩,⟨true,11973979806⟩⟩, ⟨⟨false,1225406915⟩,⟨false,1230799326⟩⟩,
        ⟨⟨true,128254744⟩,⟨true,127588927⟩⟩, ⟨⟨false,13459239⟩,⟨false,13540798⟩⟩,
        ⟨⟨true,1444577⟩,⟨true,1434394⟩⟩, ⟨⟨false,154025⟩,⟨false,155572⟩⟩,
        ⟨⟨true,17051⟩,⟨true,16524⟩⟩, ⟨⟨false,1657⟩,⟨false,2065⟩⟩, ⟨⟨true,443⟩,⟨true,44⟩⟩], [
        ⟨⟨false,13961361859427⟩,⟨false,13975158676977⟩⟩,
        ⟨⟨true,1253840460587⟩,⟨true,1251436232208⟩⟩,
        ⟨⟨false,120476114757⟩,⟨false,120808593687⟩⟩,
        ⟨⟨true,12081130154⟩,⟨true,12038049538⟩⟩, ⟨⟨false,1232165928⟩,⟨false,1237579056⟩⟩,
        ⟨⟨true,128977983⟩,⟨true,128309358⟩⟩, ⟨⟨false,13536680⟩,⟨false,13618604⟩⟩,
        ⟨⟨true,1453004⟩,⟨true,1442772⟩⟩, ⟨⟨false,154937⟩,⟨false,156487⟩⟩,
        ⟨⟨true,17150⟩,⟨true,16624⟩⟩, ⟨⟨false,1668⟩,⟨false,2075⟩⟩, ⟨⟨true,444⟩,⟨true,48⟩⟩,
        ⟨⟨true,120⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14068392128333⟩,⟨false,14082205820671⟩⟩, [
        ⟨⟨false,14008211741796⟩,⟨false,14022046930219⟩⟩,
        ⟨⟨true,1247239385558⟩,⟨true,1244832396389⟩⟩,
        ⟨⟨false,119865932243⟩,⟨false,120197632827⟩⟩,
        ⟨⟨true,12016867144⟩,⟨true,11973928086⟩⟩, ⟨⟨false,1225407433⟩,⟨false,1230799903⟩⟩,
        ⟨⟨true,128254759⟩,⟨true,127588892⟩⟩, ⟨⟨false,13459223⟩,⟨false,13540830⟩⟩,
        ⟨⟨true,1444594⟩,⟨true,1434363⟩⟩, ⟨⟨false,154009⟩,⟨false,155604⟩⟩,
        ⟨⟨true,17068⟩,⟨true,16493⟩⟩, ⟨⟨false,1641⟩,⟨false,2097⟩⟩, ⟨⟨true,460⟩,⟨true,13⟩⟩], [
        ⟨⟨false,14068392128333⟩,⟨false,14082205820671⟩⟩,
        ⟨⟨true,1253254687190⟩,⟨true,1250844516280⟩⟩,
        ⟨⟨false,120481247943⟩,⟨false,120813799875⟩⟩,
        ⟨⟨true,12081079488⟩,⟨true,12037997815⟩⟩, ⟨⟨false,1232166446⟩,⟨false,1237579633⟩⟩,
        ⟨⟨true,128977998⟩,⟨true,128309323⟩⟩, ⟨⟨false,13536664⟩,⟨false,13618636⟩⟩,
        ⟨⟨true,1453021⟩,⟨true,1442741⟩⟩, ⟨⟨false,154921⟩,⟨false,156519⟩⟩,
        ⟨⟨true,17167⟩,⟨true,16593⟩⟩, ⟨⟨false,1652⟩,⟨false,2107⟩⟩, ⟨⟨true,461⟩,⟨true,17⟩⟩,
        ⟨⟨true,136⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14131503095681⟩,⟨false,14145336725775⟩⟩, [
        ⟨⟨false,14071308999109⟩,⟨false,14085164193397⟩⟩,
        ⟨⟨true,1245955561688⟩,⟨true,1243544622288⟩⟩,
        ⟨⟨false,119893205825⟩,⟨false,120225056275⟩⟩,
        ⟨⟨true,12016264580⟩,⟨true,11973320598⟩⟩, ⟨⟨false,1225421195⟩,⟨false,1230813849⟩⟩,
        ⟨⟨true,128254459⟩,⟨true,127588539⟩⟩, ⟨⟨false,13459210⟩,⟨false,13540865⟩⟩,
        ⟨⟨true,1444610⟩,⟨true,1434331⟩⟩, ⟨⟨false,153993⟩,⟨false,155636⟩⟩,
        ⟨⟨true,17084⟩,⟨true,16461⟩⟩, ⟨⟨false,1625⟩,⟨false,2129⟩⟩, ⟨⟨true,476⟩,⟨false,19⟩⟩], [
        ⟨⟨false,14131503095681⟩,⟨false,14145336725775⟩⟩,
        ⟨⟨true,1251970560373⟩,⟨true,1249556440024⟩⟩,
        ⟨⟨false,120508528459⟩,⟨false,120841230248⟩⟩,
        ⟨⟨true,12080476760⟩,⟨true,12037390160⟩⟩, ⟨⟨false,1232180212⟩,⟨false,1237593587⟩⟩,
        ⟨⟨true,128977698⟩,⟨true,128308970⟩⟩, ⟨⟨false,13536651⟩,⟨false,13618671⟩⟩,
        ⟨⟨true,1453037⟩,⟨true,1442709⟩⟩, ⟨⟨false,154905⟩,⟨false,156551⟩⟩,
        ⟨⟨true,17183⟩,⟨true,16561⟩⟩, ⟨⟨false,1636⟩,⟨false,2139⟩⟩, ⟨⟨true,477⟩,⟨false,15⟩⟩,
        ⟨⟨true,152⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14168395342283⟩,⟨false,14182246632322⟩⟩, [
        ⟨⟨false,14108177848228⟩,⟨false,14122050771719⟩⟩,
        ⟨⟨true,1244654047750⟩,⟨true,1242240365831⟩⟩,
        ⟨⟨false,119939828054⟩,⟨false,120271854187⟩⟩,
        ⟨⟨true,12014570283⟩,⟨true,11971617266⟩⟩, ⟨⟨false,1225483602⟩,⟨false,1230876729⟩⟩,
        ⟨⟨true,128252153⟩,⟨true,127586164⟩⟩, ⟨⟨false,13459276⟩,⟨false,13540979⟩⟩,
        ⟨⟨true,1444626⟩,⟨true,1434299⟩⟩, ⟨⟨false,153977⟩,⟨false,155668⟩⟩,
        ⟨⟨true,17100⟩,⟨true,16429⟩⟩, ⟨⟨false,1609⟩,⟨false,2161⟩⟩, ⟨⟨true,492⟩,⟨false,51⟩⟩], [
        ⟨⟨false,14168395342283⟩,⟨false,14182246632322⟩⟩,
        ⟨⟨true,1250668196215⟩,⟨true,1248251334393⟩⟩,
        ⟨⟨false,120555182018⟩,⟨false,120888059497⟩⟩,
        ⟨⟨true,12078781295⟩,⟨true,12035685654⟩⟩, ⟨⟨false,1232242666⟩,⟨false,1237656513⟩⟩,
        ⟨⟨true,128975391⟩,⟨true,128306594⟩⟩, ⟨⟨false,13536717⟩,⟨false,13618785⟩⟩,
        ⟨⟨true,1453053⟩,⟨true,1442677⟩⟩, ⟨⟨false,154889⟩,⟨false,156583⟩⟩,
        ⟨⟨true,17199⟩,⟨true,16529⟩⟩, ⟨⟨false,1620⟩,⟨false,2171⟩⟩, ⟨⟨true,493⟩,⟨false,47⟩⟩,
        ⟨⟨true,168⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14189774835833⟩,⟨false,14203639936776⟩⟩, [
        ⟨⟨false,14129530008422⟩,⟨false,14143416796552⟩⟩,
        ⟨⟨true,1243579275145⟩,⟨true,1241163647105⟩⟩,
        ⟨⟨false,119994320857⟩,⟨false,120326515597⟩⟩,
        ⟨⟨true,12011787173⟩,⟨true,11968822123⟩⟩, ⟨⟨false,1225626749⟩,⟨false,1231020702⟩⟩,
        ⟨⟨true,128244762⟩,⟨true,127578673⟩⟩, ⟨⟨false,13459641⟩,⟨false,13541393⟩⟩,
        ⟨⟨true,1444630⟩,⟨true,1434255⟩⟩, ⟨⟨false,153961⟩,⟨false,155700⟩⟩,
        ⟨⟨true,17116⟩,⟨true,16397⟩⟩, ⟨⟨false,1593⟩,⟨false,2193⟩⟩, ⟨⟨true,508⟩,⟨false,83⟩⟩], [
        ⟨⟨false,14189774835833⟩,⟨false,14203639936776⟩⟩,
        ⟨⟨true,1249592027673⟩,⟨true,1247173220624⟩⟩,
        ⟨⟨false,120609746636⟩,⟨false,120942792755⟩⟩,
        ⟨⟨true,12075994461⟩,⟨true,12032886785⟩⟩, ⟨⟨false,1232386009⟩,⟨false,1237800685⟩⟩,
        ⟨⟨true,128967988⟩,⟨true,128299092⟩⟩, ⟨⟨false,13537083⟩,⟨false,13619200⟩⟩,
        ⟨⟨true,1453057⟩,⟨true,1442633⟩⟩, ⟨⟨false,154873⟩,⟨false,156615⟩⟩,
        ⟨⟨true,17215⟩,⟨true,16497⟩⟩, ⟨⟨false,1604⟩,⟨false,2203⟩⟩, ⟨⟨true,509⟩,⟨false,79⟩⟩,
        ⟨⟨true,184⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14202057477063⟩,⟨false,14215932622910⟩⟩, [
        ⟨⟨false,14141786203075⟩,⟨false,14155683071254⟩⟩,
        ⟨⟨true,1242777128777⟩,⟨true,1240360091361⟩⟩,
        ⟨⟨false,120047047440⟩,⟨false,120379389332⟩⟩,
        ⟨⟨true,12008306166⟩,⟨true,11965327802⟩⟩, ⟨⟨false,1225857555⟩,⟨false,1231252653⟩⟩,
        ⟨⟨true,128229412⟩,⟨true,127563189⟩⟩, ⟨⟨false,13460644⟩,⟨false,13542451⟩⟩,
        ⟨⟨true,1444585⟩,⟨true,1434162⟩⟩, ⟨⟨false,153945⟩,⟨false,155732⟩⟩,
        ⟨⟨true,17132⟩,⟨true,16365⟩⟩, ⟨⟨false,1577⟩,⟨false,2225⟩⟩, ⟨⟨true,524⟩,⟨false,115⟩⟩], [
        ⟨⟨false,14202057477063⟩,⟨false,14215932622910⟩⟩,
        ⟨⟨true,1248788135260⟩,⟨true,1246367919408⟩⟩,
        ⟨⟨false,120662588994⟩,⟨false,120995782350⟩⟩,
        ⟨⟨true,12072505741⟩,⟨true,12029384743⟩⟩, ⟨⟨false,1232617331⟩,⟨false,1238033155⟩⟩,
        ⟨⟨true,128952606⟩,⟨true,128283572⟩⟩, ⟨⟨false,13538089⟩,⟨false,13620263⟩⟩,
        ⟨⟨true,1453012⟩,⟨true,1442540⟩⟩, ⟨⟨false,154857⟩,⟨false,156647⟩⟩,
        ⟨⟨true,17231⟩,⟨true,16465⟩⟩, ⟨⟨false,1588⟩,⟨false,2235⟩⟩, ⟨⟨true,525⟩,⟨false,111⟩⟩,
        ⟨⟨true,200⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14209052967406⟩,⟨false,14222935067938⟩⟩, [
        ⟨⟨false,14148758879921⟩,⟨false,14162662722282⟩⟩,
        ⟨⟨true,1242214860339⟩,⟨true,1239796807339⟩⟩,
        ⟨⟨false,120092519212⟩,⟨false,120424982127⟩⟩,
        ⟨⟨true,12004618117⟩,⟨true,11961626602⟩⟩, ⟨⟨false,1226157543⟩,⟨false,1231553999⟩⟩,
        ⟨⟨true,128204961⟩,⟨true,127538560⟩⟩, ⟨⟨false,13462622⟩,⟨false,13544490⟩⟩,
        ⟨⟨true,1444446⟩,⟨true,1433973⟩⟩, ⟨⟨false,153934⟩,⟨false,155769⟩⟩,
        ⟨⟨true,17148⟩,⟨true,16333⟩⟩, ⟨⟨false,1561⟩,⟨false,2257⟩⟩, ⟨⟨true,540⟩,⟨false,147⟩⟩], [
        ⟨⟨false,14209052967406⟩,⟨false,14222935067938⟩⟩,
        ⟨⟨true,1248224016438⟩,⟨true,1245802785010⟩⟩,
        ⟨⟨false,120708211281⟩,⟨false,121041525800⟩⟩,
        ⟨⟨true,12068805411⟩,⟨true,12025671246⟩⟩, ⟨⟨false,1232918324⟩,⟨false,1238335510⟩⟩,
        ⟨⟨true,128928072⟩,⟨true,128258864⟩⟩, ⟨⟨false,13540074⟩,⟨false,13622308⟩⟩,
        ⟨⟨true,1452872⟩,⟨true,1442349⟩⟩, ⟨⟨false,154846⟩,⟨false,156684⟩⟩,
        ⟨⟨true,17247⟩,⟨true,16433⟩⟩, ⟨⟨false,1572⟩,⟨false,2267⟩⟩, ⟨⟨true,541⟩,⟨false,143⟩⟩,
        ⟨⟨true,216⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14213002780961⟩,⟨false,14226889522745⟩⟩, [
        ⟨⟨false,14152690503711⟩,⟨false,14166598995913⟩⟩,
        ⟨⟨true,1241837790339⟩,⟨true,1239419019648⟩⟩,
        ⟨⟨false,120128757794⟩,⟨false,120461316465⟩⟩,
        ⟨⟨true,12001128229⟩,⟨true,11958124674⟩⟩, ⟨⟨false,1226494321⟩,⟨false,1231892235⟩⟩,
        ⟨⟨true,128172412⟩,⟨true,127505805⟩⟩, ⟨⟨false,13465753⟩,⟨false,13547688⟩⟩,
        ⟨⟨true,1444162⟩,⟨true,1433640⟩⟩, ⟨⟨false,153940⟩,⟨false,155823⟩⟩,
        ⟨⟨true,17164⟩,⟨true,16301⟩⟩, ⟨⟨false,1545⟩,⟨false,2289⟩⟩, ⟨⟨true,556⟩,⟨false,179⟩⟩], [
        ⟨⟨false,14213002780961⟩,⟨false,14226889522745⟩⟩,
        ⟨⟨true,1247845194643⟩,⟨true,1245423245033⟩⟩,
        ⟨⟨false,120744618925⟩,⟨false,121078029375⟩⟩,
        ⟨⟨true,12065299175⟩,⟨true,12022152940⟩⟩, ⟨⟨false,1233256686⟩,⟨false,1238675331⟩⟩,
        ⟨⟨true,128895371⟩,⟨true,128225954⟩⟩, ⟨⟨false,13543223⟩,⟨false,13625522⟩⟩,
        ⟨⟨true,1452588⟩,⟨true,1442016⟩⟩, ⟨⟨false,154852⟩,⟨false,156738⟩⟩,
        ⟨⟨true,17263⟩,⟨true,16401⟩⟩, ⟨⟨false,1556⟩,⟨false,2299⟩⟩, ⟨⟨true,557⟩,⟨false,175⟩⟩,
        ⟨⟨true,232⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14215213670627⟩,⟨false,14229103420275⟩⟩, [
        ⟨⟨false,14154887712829⟩,⟨false,14168799214831⟩⟩,
        ⟨⟨true,1241593346763⟩,⟨true,1239174079981⟩⟩,
        ⟨⟨false,120155994884⟩,⟨false,120488627168⟩⟩,
        ⟨⟨true,11998088647⟩,⟨true,11955074702⟩⟩, ⟨⟨false,1226834044⟩,⟨false,1232233399⟩⟩,
        ⟨⟨true,128134404⟩,⟨true,127467565⟩⟩, ⟨⟨false,13469995⟩,⟨false,13552000⟩⟩,
        ⟨⟨true,1443707⟩,⟨true,1433135⟩⟩, ⟨⟨false,153969⟩,⟨false,155901⟩⟩,
        ⟨⟨true,17180⟩,⟨true,16269⟩⟩, ⟨⟨false,1529⟩,⟨false,2321⟩⟩, ⟨⟨true,572⟩,⟨false,211⟩⟩], [
        ⟨⟨false,14215213670627⟩,⟨false,14229103420275⟩⟩,
        ⟨⟨true,1247599224317⟩,⟨true,1245176777792⟩⟩,
        ⟨⟨false,120772026671⟩,⟨false,121105510938⟩⟩,
        ⟨⟨true,12062240490⟩,⟨true,12019083825⟩⟩, ⟨⟨false,1233598552⟩,⟨false,1239018641⟩⟩,
        ⟨⟨true,128857121⟩,⟨true,128187472⟩⟩, ⟨⟨false,13547490⟩,⟨false,13629862⟩⟩,
        ⟨⟨true,1452130⟩,⟨true,1441508⟩⟩, ⟨⟨false,154882⟩,⟨false,156817⟩⟩,
        ⟨⟨true,17279⟩,⟨true,16369⟩⟩, ⟨⟨false,1540⟩,⟨false,2331⟩⟩, ⟨⟨true,573⟩,⟨false,207⟩⟩,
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
        (hz : (⟨⟨false,9817068105⟩,⟨false,19634136210⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,9817068105⟩,⟨false,19634136210⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z56B1
