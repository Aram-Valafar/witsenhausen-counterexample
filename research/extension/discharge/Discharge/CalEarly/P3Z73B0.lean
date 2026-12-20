import Discharge.CalEarly.P3Z73D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z73B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z73D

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

private def midA : Iv := ⟨⟨false,22631884205116⟩,⟨false,22633922189848⟩⟩
private def halfA : Iv := ⟨⟨false,4013449009134⟩,⟨false,4013512206823⟩⟩
private def midB : Iv := ⟨⟨false,30708694221332⟩,⟨false,30709744812544⟩⟩
private def halfB : Iv := ⟨⟨false,4062310415872⟩,⟨false,4063361007084⟩⟩
private def midDiff : Iv := ⟨⟨true,8076810016221⟩,⟨true,8075822622694⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139334003384⟩,⟨true,4139279112664⟩⟩,
    ⟨⟨false,132023926990⟩,⟨false,132024850025⟩⟩, ⟨⟨false,1177384975⟩,⟨false,1177475806⟩⟩,
    ⟨⟨true,13616186⟩,⟨true,13616061⟩⟩, ⟨⟨true,1045561⟩,⟨true,1045468⟩⟩,
    ⟨⟨false,10913⟩,⟨false,10917⟩⟩, ⟨⟨false,1357⟩,⟨false,1361⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139280268477⟩,⟨false,4139332883442⟩⟩,
    ⟨⟨false,129011642983⟩,⟨false,129047643580⟩⟩, ⟨⟨false,1403894119⟩,⟨false,1404562780⟩⟩,
    ⟨⟨true,11475125⟩,⟨true,11462633⟩⟩, ⟨⟨true,1211592⟩,⟨true,1210335⟩⟩,
    ⟨⟨false,4421⟩,⟨false,4444⟩⟩, ⟨⟨false,1782⟩,⟨false,1790⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1826599489415⟩,⟨false,1827200015569⟩⟩, [
        ⟨⟨false,1815137646647⟩,⟨false,1815744028861⟩⟩,
        ⟨⟨true,203595218310⟩,⟨true,203429584675⟩⟩,
        ⟨⟨false,22830522046⟩,⟨false,22860304692⟩⟩, ⟨⟨true,2570354619⟩,⟨true,2565723257⟩⟩,
        ⟨⟨false,288728825⟩,⟨false,289397558⟩⟩, ⟨⟨true,32627284⟩,⟨true,32534937⟩⟩,
        ⟨⟨false,3670966⟩,⟨false,3683367⟩⟩, ⟨⟨true,416380⟩,⟨true,414724⟩⟩,
        ⟨⟨false,46901⟩,⟨false,47141⟩⟩, ⟨⟨true,5365⟩,⟨true,5293⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1826599489415⟩,⟨false,1827200015569⟩⟩,
        ⟨⟨true,204883312217⟩,⟨true,204717691448⟩⟩,
        ⟨⟨false,22975477872⟩,⟨false,23005333154⟩⟩, ⟨⟨true,2586705566⟩,⟨true,2582057505⟩⟩,
        ⟨⟨false,290571863⟩,⟨false,291243461⟩⟩, ⟨⟨true,32835946⟩,⟨true,32743161⟩⟩,
        ⟨⟨false,3694518⟩,⟨false,3706987⟩⟩, ⟨⟨true,419057⟩,⟨true,417392⟩⟩,
        ⟨⟨false,47205⟩,⟨false,47446⟩⟩, ⟨⟨true,5401⟩,⟨true,5324⟩⟩,
        ⟨⟨false,582⟩,⟨false,633⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3156754815879⟩,⟨false,3157742121620⟩⟩, [
        ⟨⟨false,3138960425913⟩,⟨false,3139957814050⟩⟩,
        ⟨⟨true,332848463573⟩,⟨true,332573510832⟩⟩,
        ⟨⟨false,35452096915⟩,⟨false,35499687410⟩⟩, ⟨⟨true,3808589722⟩,⟨true,3801500697⟩⟩,
        ⟨⟨false,409940435⟩,⟨false,410921942⟩⟩, ⟨⟨true,44575304⟩,⟨true,44444988⟩⟩,
        ⟨⟨false,4843245⟩,⟨false,4860140⟩⟩, ⟨⟨true,532495⟩,⟨true,530290⟩⟩,
        ⟨⟨false,58293⟩,⟨false,58636⟩⟩, ⟨⟨true,6523⟩,⟨true,6399⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3156754815879⟩,⟨false,3157742121620⟩⟩,
        ⟨⟨true,334756526418⟩,⟨true,334481641527⟩⟩,
        ⟨⟨false,35657868451⟩,⟨false,35705562185⟩⟩, ⟨⟨true,3830922994⟩,⟨true,3823810650⟩⟩,
        ⟨⟨false,412371657⟩,⟨false,413357048⟩⟩, ⟨⟨true,44842097⟩,⟨true,44711205⟩⟩,
        ⟨⟨false,4872527⟩,⟨false,4889504⟩⟩, ⟨⟨true,535740⟩,⟨true,533525⟩⟩,
        ⟨⟨false,58655⟩,⟨false,58995⟩⟩, ⟨⟨true,6566⟩,⟨true,6434⟩⟩,
        ⟨⟨false,671⟩,⟨false,770⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4117365042975⟩,⟨false,4118595224810⟩⟩, [
        ⟨⟨false,4096257895227⟩,⟨false,4097501026061⟩⟩,
        ⟨⟨true,412341289537⟩,⟨true,411994508003⟩⟩,
        ⟨⟨false,42058018496⟩,⟨false,42115981194⟩⟩, ⟨⟨true,4360672139⟩,⟨true,4352341453⟩⟩,
        ⟨⟨false,455986772⟩,⟨false,457104442⟩⟩, ⟨⟨true,48448024⟩,⟨true,48303486⟩⟩,
        ⟨⟨false,5167326⟩,⟨false,5185689⟩⟩, ⟨⟨true,559938⟩,⟨true,557559⟩⟩,
        ⟨⟨false,60571⟩,⟨false,60976⟩⟩, ⟨⟨true,6744⟩,⟨true,6570⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4117365042975⟩,⟨false,4118595224810⟩⟩,
        ⟨⟨true,414525542042⟩,⟨true,414178877894⟩⟩,
        ⟨⟨false,42286881818⟩,⟨false,42344959861⟩⟩, ⟨⟨true,4384942843⟩,⟨true,4376586427⟩⟩,
        ⟨⟨false,458580528⟩,⟨false,459702407⟩⟩, ⟨⟨true,48728540⟩,⟨true,48583388⟩⟩,
        ⟨⟨false,5197763⟩,⟨false,5216209⟩⟩, ⟨⟨true,563281⟩,⟨true,560893⟩⟩,
        ⟨⟨false,60945⟩,⟨false,61345⟩⟩, ⟨⟨true,6787⟩,⟨true,6606⟩⟩,
        ⟨⟨false,663⟩,⟨false,811⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4805348310133⟩,⟨false,4806726366827⟩⟩, [
        ⟨⟨false,4782629658532⟩,⟨false,4784022487774⟩⟩,
        ⟨⟨true,459270429084⟩,⟨true,458876530397⟩⟩,
        ⟨⟨false,45272451859⟩,⟨false,45336257427⟩⟩, ⟨⟨true,4582478945⟩,⟨true,4573560589⟩⟩,
        ⟨⟨false,471266774⟩,⟨false,472438282⟩⟩, ⟨⟨true,49511882⟩,⟨true,49362638⟩⟩,
        ⟨⟨false,5240980⟩,⟨false,5259770⟩⟩, ⟨⟨true,565133⟩,⟨true,562678⟩⟩,
        ⟨⟨false,60907⟩,⟨false,61364⟩⟩, ⟨⟨true,6793⟩,⟨true,6571⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4805348310133⟩,⟨false,4806726366827⟩⟩,
        ⟨⟨true,461565554817⟩,⟨true,461171805473⟩⟩,
        ⟨⟨false,45508975652⟩,⟨false,45572901009⟩⟩, ⟨⟨true,4607281436⟩,⟨true,4598336571⟩⟩,
        ⟨⟨false,473897466⟩,⟨false,475073271⟩⟩, ⟨⟨true,49794982⟩,⟨true,49645120⟩⟩,
        ⟨⟨false,5271598⟩,⟨false,5290472⟩⟩, ⟨⟨true,568489⟩,⟨true,566024⟩⟩,
        ⟨⟨false,61283⟩,⟨false,61734⟩⟩, ⟨⟨true,6836⟩,⟨true,6607⟩⟩,
        ⟨⟨false,647⟩,⟨false,843⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5293994330382⟩,⟨false,5295458921933⟩⟩, [
        ⟨⟨false,5270569191826⟩,⟨false,5272049628859⟩⟩,
        ⟨⟨true,485442840553⟩,⟨true,485018015273⟩⟩,
        ⟨⟨false,46681739116⟩,⟨false,46748681837⟩⟩, ⟨⟨true,4659167818⟩,⟨true,4649996521⟩⟩,
        ⟨⟨false,475436728⟩,⟨false,476626746⟩⟩, ⟨⟨true,49741950⟩,⟨true,49591393⟩⟩,
        ⟨⟨false,5253580⟩,⟨false,5272493⟩⟩, ⟨⟨true,565863⟩,⟨true,563353⟩⟩,
        ⟨⟨false,60922⟩,⟨false,61427⟩⟩, ⟨⟨true,6825⟩,⟨true,6555⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5293994330382⟩,⟨false,5295458921933⟩⟩,
        ⟨⟨true,487776268016⟩,⟨true,487351608325⟩⟩,
        ⟨⟨false,46920353354⟩,⟨false,46987417343⟩⟩, ⟨⟨true,4684085213⟩,⟨true,4674887188⟩⟩,
        ⟨⟨false,478073745⟩,⟨false,479268081⟩⟩, ⟨⟨true,50025402⟩,⟨true,49874223⟩⟩,
        ⟨⟨false,5284217⟩,⟨false,5303212⟩⟩, ⟨⟨true,569219⟩,⟨true,566700⟩⟩,
        ⟨⟨false,61298⟩,⟨false,61797⟩⟩, ⟨⟨true,6868⟩,⟨true,6591⟩⟩,
        ⟨⟨false,631⟩,⟨false,875⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5638183084710⟩,⟨false,5639695618132⟩⟩, [
        ⟨⟨false,5614495476341⟩,⟨false,5616024420930⟩⟩,
        ⟨⟨true,498799833782⟩,⟨true,498354634011⟩⟩,
        ⟨⟨false,47205123978⟩,⟨false,47273626909⟩⟩, ⟨⟨true,4680036216⟩,⟨true,4670771383⟩⟩,
        ⟨⟨false,476270197⟩,⟨false,477465320⟩⟩, ⟨⟨true,49775999⟩,⟨true,49625151⟩⟩,
        ⟨⟨false,5254938⟩,⟨false,5273911⟩⟩, ⟨⟨true,565944⟩,⟨true,563385⟩⟩,
        ⟨⟨false,60906⟩,⟨false,61459⟩⟩, ⟨⟨true,6857⟩,⟨true,6539⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5638183084710⟩,⟨false,5639695618132⟩⟩,
        ⟨⟨true,501143673161⟩,⟨true,500698645217⟩⟩,
        ⟨⟨false,47444156181⟩,⟨false,47512780811⟩⟩, ⟨⟨true,4704970593⟩,⟨true,4695678986⟩⟩,
        ⟨⟨false,478907907⟩,⟨false,480107353⟩⟩, ⟨⟨true,50059478⟩,⟨true,49908011⟩⟩,
        ⟨⟨false,5285577⟩,⟨false,5304630⟩⟩, ⟨⟨true,569301⟩,⟨true,566732⟩⟩,
        ⟨⟨false,61282⟩,⟨false,61829⟩⟩, ⟨⟨true,6900⟩,⟨true,6575⟩⟩,
        ⟨⟨false,615⟩,⟨false,907⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5878610953274⟩,⟨false,5880147898510⟩⟩, [
        ⟨⟨false,5854852136441⟩,⟨false,5856405737760⟩⟩,
        ⟨⟨true,504560625970⟩,⟨true,504101911165⟩⟩,
        ⟨⟨false,47346937772⟩,⟨false,47416110170⟩⟩, ⟨⟨true,4683660559⟩,⟨true,4674369752⟩⟩,
        ⟨⟨false,476363717⟩,⟨false,477559797⟩⟩, ⟨⟨true,49778533⟩,⟨true,49627612⟩⟩,
        ⟨⟨false,5254981⟩,⟨false,5274002⟩⟩, ⟨⟨true,565976⟩,⟨true,563369⟩⟩,
        ⟨⟨false,60890⟩,⟨false,61491⟩⟩, ⟨⟨true,6889⟩,⟨true,6523⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5878610953274⟩,⟨false,5880147898510⟩⟩,
        ⟨⟨true,506906270622⟩,⟨true,506447729063⟩⟩,
        ⟨⟨false,47586016936⟩,⟨false,47655311125⟩⟩, ⟨⟨true,4708596186⟩,⟨true,4699278601⟩⟩,
        ⟨⟨false,479001461⟩,⟨false,480201862⟩⟩, ⟨⟨true,50062013⟩,⟨true,49910473⟩⟩,
        ⟨⟨false,5285620⟩,⟨false,5304721⟩⟩, ⟨⟨true,569333⟩,⟨true,566716⟩⟩,
        ⟨⟨false,61266⟩,⟨false,61861⟩⟩, ⟨⟨true,6932⟩,⟨true,6559⟩⟩,
        ⟨⟨false,599⟩,⟨false,939⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6045166367461⟩,⟨false,6046713943471⟩⟩, [
        ⟨⟨false,6021399229539⟩,⟨false,6022963519310⟩⟩,
        ⟨⟨true,506064847243⟩,⟨true,505597080219⟩⟩,
        ⟨⟨false,47363427828⟩,⟨false,47432787834⟩⟩, ⟨⟨true,4683865340⟩,⟨true,4674571094⟩⟩,
        ⟨⟨false,476366305⟩,⟨false,477562481⟩⟩, ⟨⟨true,49778596⟩,⟨true,49627626⟩⟩,
        ⟨⟨false,5254965⟩,⟨false,5274034⟩⟩, ⟨⟨true,566008⟩,⟨true,563353⟩⟩,
        ⟨⟨false,60874⟩,⟨false,61523⟩⟩, ⟨⟨true,6921⟩,⟨true,6507⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6045166367461⟩,⟨false,6046713943471⟩⟩,
        ⟨⟨true,508410593426⟩,⟨true,507942999653⟩⟩,
        ⟨⟨false,47602508308⟩,⟨false,47671990108⟩⟩, ⟨⟨true,4708800984⟩,⟨true,4699479960⟩⟩,
        ⟨⟨false,479004049⟩,⟨false,480204546⟩⟩, ⟨⟨true,50062076⟩,⟨true,49910487⟩⟩,
        ⟨⟨false,5285604⟩,⟨false,5304753⟩⟩, ⟨⟨true,569365⟩,⟨true,566700⟩⟩,
        ⟨⟨false,61250⟩,⟨false,61893⟩⟩, ⟨⟨true,6964⟩,⟨true,6543⟩⟩,
        ⟨⟨false,583⟩,⟨false,971⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6159588601607⟩,⟨false,6161143438759⟩⟩, [
        ⟨⟨false,6135818324244⟩,⟨false,6137389904378⟩⟩,
        ⟨⟨true,505381724681⟩,⟨true,504907810668⟩⟩,
        ⟨⟨false,47369635989⟩,⟨false,47439078693⟩⟩, ⟨⟨true,4683801657⟩,⟨true,4674506155⟩⟩,
        ⟨⟨false,476366988⟩,⟨false,477563224⟩⟩, ⟨⟨true,49778609⟩,⟨true,49627591⟩⟩,
        ⟨⟨false,5254949⟩,⟨false,5274066⟩⟩, ⟨⟨true,566025⟩,⟨true,563322⟩⟩,
        ⟨⟨false,60858⟩,⟨false,61555⟩⟩, ⟨⟨true,6938⟩,⟨true,6476⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6159588601607⟩,⟨false,6161143438759⟩⟩,
        ⟨⟨true,507727438568⟩,⟨true,507253698089⟩⟩,
        ⟨⟨false,47608716822⟩,⟨false,47678281321⟩⟩, ⟨⟨true,4708737296⟩,⟨true,4699415018⟩⟩,
        ⟨⟨false,479004732⟩,⟨false,480205289⟩⟩, ⟨⟨true,50062089⟩,⟨true,49910452⟩⟩,
        ⟨⟨false,5285588⟩,⟨false,5304785⟩⟩, ⟨⟨true,569382⟩,⟨true,566669⟩⟩,
        ⟨⟨false,61234⟩,⟨false,61925⟩⟩, ⟨⟨true,6981⟩,⟨true,6512⟩⟩,
        ⟨⟨false,567⟩,⟨false,1003⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6237542654385⟩,⟨false,6239105719831⟩⟩, [
        ⟨⟨false,6213754308203⟩,⟨false,6215334197869⟩⟩,
        ⟨⟨true,503742020240⟩,⟨true,503263868652⟩⟩,
        ⟨⟨false,47405602775⟩,⟨false,47475215028⟩⟩, ⟨⟨true,4682982542⟩,⟨true,4673681118⟩⟩,
        ⟨⟨false,476386253⟩,⟨false,477582706⟩⟩, ⟨⟨true,49778166⟩,⟨true,49627097⟩⟩,
        ⟨⟨false,5254939⟩,⟨false,5274104⟩⟩, ⟨⟨true,566041⟩,⟨true,563290⟩⟩,
        ⟨⟨false,60842⟩,⟨false,61587⟩⟩, ⟨⟨true,6954⟩,⟨true,6444⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6237542654385⟩,⟨false,6239105719831⟩⟩,
        ⟨⟨true,506087322489⟩,⟨true,505609345520⟩⟩,
        ⟨⟨false,47644693296⟩,⟨false,47714427344⟩⟩, ⟨⟨true,4707917945⟩,⟨true,4698589746⟩⟩,
        ⟨⟨false,479024002⟩,⟨false,480224777⟩⟩, ⟨⟨true,50061646⟩,⟨true,49909957⟩⟩,
        ⟨⟨false,5285578⟩,⟨false,5304823⟩⟩, ⟨⟨true,569398⟩,⟨true,566637⟩⟩,
        ⟨⟨false,61218⟩,⟨false,61957⟩⟩, ⟨⟨true,6997⟩,⟨true,6480⟩⟩,
        ⟨⟨false,551⟩,⟨false,1035⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6290211370687⟩,⟨false,6291782228870⟩⟩, [
        ⟨⟨false,6266387977496⟩,⟨false,6267975754216⟩⟩,
        ⟨⟨true,501838043570⟩,⟨true,501356934332⟩⟩,
        ⟨⟨false,47475476384⟩,⟨false,47545291644⟩⟩, ⟨⟨true,4680382117⟩,⟨true,4671069610⟩⟩,
        ⟨⟨false,476484315⟩,⟨false,477681368⟩⟩, ⟨⟨true,49774443⟩,⟨true,49623300⟩⟩,
        ⟨⟨false,5255060⟩,⟨false,5274273⟩⟩, ⟨⟨true,566057⟩,⟨true,563258⟩⟩,
        ⟨⟨false,60826⟩,⟨false,61619⟩⟩, ⟨⟨true,6970⟩,⟨true,6412⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6290211370687⟩,⟨false,6291782228870⟩⟩,
        ⟨⟨true,504182041504⟩,⟨true,503701108610⟩⟩,
        ⟨⟨false,47714616108⟩,⟨false,47784553153⟩⟩, ⟨⟨true,4705315642⟩,⟨true,4695976355⟩⟩,
        ⟨⟨false,479122134⟩,⟨false,480323512⟩⟩, ⟨⟨true,50057921⟩,⟨true,49906157⟩⟩,
        ⟨⟨false,5285699⟩,⟨false,5304992⟩⟩, ⟨⟨true,569414⟩,⟨true,566605⟩⟩,
        ⟨⟨false,61202⟩,⟨false,61989⟩⟩, ⟨⟨true,7013⟩,⟨true,6448⟩⟩,
        ⟨⟨false,535⟩,⟨false,1067⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6325501441208⟩,⟨false,6327079028256⟩⟩, [
        ⟨⟨false,6301631076605⟩,⟨false,6303225669212⟩⟩,
        ⟨⟨true,500027440208⟩,⟨true,499544244473⟩⟩,
        ⟨⟨false,47569167512⟩,⟨false,47639183686⟩⟩, ⟨⟨true,4675499089⟩,⟨true,4666171541⟩⟩,
        ⟨⟨false,476740582⟩,⟨false,477938705⟩⟩, ⟨⟨true,49760923⟩,⟨true,49609666⟩⟩,
        ⟨⟨false,5255757⟩,⟨false,5275021⟩⟩, ⟨⟨true,566042⟩,⟨true,563195⟩⟩,
        ⟨⟨false,60810⟩,⟨false,61651⟩⟩, ⟨⟨true,6986⟩,⟨true,6380⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6325501441208⟩,⟨false,6327079028256⟩⟩,
        ⟨⟨true,502368990171⟩,⟨true,501885972785⟩⟩,
        ⟨⟨false,47808435721⟩,⟨false,47878573692⟩⟩, ⟨⟨true,4700425820⟩,⟨true,4691071488⟩⟩,
        ⟨⟨false,479378762⟩,⟨false,480581212⟩⟩, ⟨⟨true,50044384⟩,⟨true,49892502⟩⟩,
        ⟨⟨false,5286396⟩,⟨false,5305741⟩⟩, ⟨⟨true,569399⟩,⟨true,566542⟩⟩,
        ⟨⟨false,61186⟩,⟨false,62021⟩⟩, ⟨⟨true,7029⟩,⟨true,6416⟩⟩,
        ⟨⟨false,519⟩,⟨false,1099⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6348951183621⟩,⟨false,6350534250850⟩⟩, [
        ⟨⟨false,6325028502306⟩,⟨false,6326628646301⟩⟩,
        ⟨⟨true,498468232808⟩,⟨true,497983553209⟩⟩,
        ⟨⟨false,47673520649⟩,⟨false,47743717688⟩⟩, ⟨⟨true,4668484722⟩,⟨true,4659139770⟩⟩,
        ⟨⟨false,477214080⟩,⟨false,478413756⟩⟩, ⟨⟨true,49728845⟩,⟨true,49577417⟩⟩,
        ⟨⟨false,5257920⟩,⟨false,5277238⟩⟩, ⟨⟨true,565917⟩,⟨true,563020⟩⟩,
        ⟨⟨false,60796⟩,⟨false,61685⟩⟩, ⟨⟨true,7002⟩,⟨true,6348⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6348951183621⟩,⟨false,6350534250850⟩⟩,
        ⟨⟨true,500806266264⟩,⟨true,500321766922⟩⟩,
        ⟨⟨false,47913026251⟩,⟨false,47983345123⟩⟩, ⟨⟨true,4693395362⟩,⟨true,4684023612⟩⟩,
        ⟨⟨false,479853356⟩,⟨false,481057361⟩⟩, ⟨⟨true,50012233⟩,⟨true,49860177⟩⟩,
        ⟨⟨false,5288562⟩,⟨false,5307967⟩⟩, ⟨⟨true,569272⟩,⟨true,566367⟩⟩,
        ⟨⟨false,61172⟩,⟨false,62055⟩⟩, ⟨⟨true,7045⟩,⟨true,6384⟩⟩,
        ⟨⟨false,503⟩,⟨false,1131⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6364404061883⟩,⟨false,6365991410121⟩⟩, [
        ⟨⟨false,6340429339931⟩,⟨false,6342033818541⟩⟩,
        ⟨⟨true,497205836434⟩,⟨true,496720085847⟩⟩,
        ⟨⟨false,47777294026⟩,⟨false,47847645117⟩⟩, ⟨⟨true,4659929482⟩,⟨true,4650566508⟩⟩,
        ⟨⟨false,477921412⟩,⟨false,479123028⟩⟩, ⟨⟨true,49670218⟩,⟨true,49518548⟩⟩,
        ⟨⟨false,5262775⟩,⟨false,5282158⟩⟩, ⟨⟨true,565535⟩,⟨true,562586⟩⟩,
        ⟨⟨false,60806⟩,⟨false,61743⟩⟩, ⟨⟨true,7018⟩,⟨true,6316⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6364404061883⟩,⟨false,6365991410121⟩⟩,
        ⟨⟨true,499539579524⟩,⟨true,499054010975⟩⟩,
        ⟨⟨false,48017154349⟩,⟨false,48087627355⟩⟩, ⟨⟨true,4684810707⟩,⟨true,4675420915⟩⟩,
        ⟨⟨false,480563135⟩,⟨false,481769081⟩⟩, ⟨⟨true,49953404⟩,⟨true,49801105⟩⟩,
        ⟨⟨false,5293431⟩,⟨false,5312904⟩⟩, ⟨⟨true,568886⟩,⟨true,565932⟩⟩,
        ⟨⟨false,61182⟩,⟨false,62114⟩⟩, ⟨⟨true,7061⟩,⟨true,6352⟩⟩,
        ⟨⟨false,487⟩,⟨false,1163⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6374502784548⟩,⟨false,6376093371296⟩⟩, [
        ⟨⟨false,6350480163267⟩,⟨false,6352087918107⟩⟩,
        ⟨⟨true,496227276210⟩,⟨true,495740739451⟩⟩,
        ⟨⟨false,47872762509⟩,⟨false,47943240101⟩⟩, ⟨⟨true,4650596367⟩,⟨true,4641216042⟩⟩,
        ⟨⟨false,478835711⟩,⟨false,480039515⟩⟩, ⟨⟨true,49580487⟩,⟨true,49428515⟩⟩,
        ⟨⟨false,5271579⟩,⟨false,5291040⟩⟩, ⟨⟨true,564687⟩,⟨true,561689⟩⟩,
        ⟨⟨false,60867⟩,⟨false,61853⟩⟩, ⟨⟨true,7034⟩,⟨true,6284⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6374502784548⟩,⟨false,6376093371296⟩⟩,
        ⟨⟨true,498556336499⟩,⟨true,498069983086⟩⟩,
        ⟨⟨false,48113081574⟩,⟨false,48183681208⟩⟩, ⟨⟨true,4675432559⟩,⟨true,4666025382⟩⟩,
        ⟨⟨false,481481864⟩,⟨false,482690001⟩⟩, ⟨⟨true,49863236⟩,⟨true,49710633⟩⟩,
        ⟨⟨false,5302279⟩,⟨false,5321829⟩⟩, ⟨⟨true,568036⟩,⟨true,565030⟩⟩,
        ⟨⟨false,61244⟩,⟨false,62224⟩⟩, ⟨⟨true,7077⟩,⟨true,6320⟩⟩,
        ⟨⟨false,471⟩,⟨false,1195⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6381047778698⟩,⟨false,6382640752045⟩⟩, [
        ⟨⟨false,6356983537425⟩,⟨false,6358593703744⟩⟩,
        ⟨⟨true,495493595088⟩,⟨true,495006483693⟩⟩,
        ⟨⟨false,47955660429⟩,⟨false,48026239082⟩⟩, ⟨⟨true,4641215418⟩,⟨true,4631819267⟩⟩,
        ⟨⟨false,479898920⟩,⟨false,481105038⟩⟩, ⟨⟨true,49459815⟩,⟨true,49307488⟩⟩,
        ⟨⟨false,5285279⟩,⟨false,5304827⟩⟩, ⟨⟨true,563149⟩,⟨true,560098⟩⟩,
        ⟨⟨false,61021⟩,⟨false,62055⟩⟩, ⟨⟨true,7038⟩,⟨true,6240⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6381047778698⟩,⟨false,6382640752045⟩⟩,
        ⟨⟨true,497817945428⟩,⟨true,497331018141⟩⟩,
        ⟨⟨false,48196513313⟩,⟨false,48267214179⟩⟩, ⟨⟨true,4665991014⟩,⟨true,4656567965⟩⟩,
        ⟨⟨false,482551963⟩,⟨false,483762421⟩⟩, ⟨⟨true,49741781⟩,⟨true,49588820⟩⟩,
        ⟨⟨false,5316065⟩,⟨false,5335707⟩⟩, ⟨⟨true,566487⟩,⟨true,563428⟩⟩,
        ⟨⟨false,61399⟩,⟨false,62428⟩⟩, ⟨⟨true,7081⟩,⟨true,6275⟩⟩,
        ⟨⟨false,455⟩,⟨false,1227⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5223080315799⟩,⟨false,5229370807829⟩⟩, [
        ⟨⟨false,5191746503021⟩,⟨false,5198041704732⟩⟩,
        ⟨⟨true,569865220377⟩,⟨true,568741267904⟩⟩,
        ⟨⟨false,62387951614⟩,⟨false,62559548581⟩⟩, ⟨⟨true,6876989350⟩,⟨true,6852761524⟩⟩,
        ⟨⟨false,753707352⟩,⟨false,756971923⟩⟩, ⟨⟨true,83431588⟩,⟨true,83005065⟩⟩,
        ⟨⟨false,9152974⟩,⟨false,9207528⟩⟩, ⟨⟨true,1017452⟩,⟨true,1010555⟩⟩,
        ⟨⟨false,111696⟩,⟨false,112586⟩⟩, ⟨⟨true,12490⟩,⟨true,12343⟩⟩,
        ⟨⟨false,1344⟩,⟨false,1409⟩⟩, ⟨⟨true,181⟩,⟨true,125⟩⟩], [
        ⟨⟨false,5223080315799⟩,⟨false,5229370807829⟩⟩,
        ⟨⟨true,573309166195⟩,⟨true,572183035082⟩⟩,
        ⟨⟨false,62766500521⟩,⟨false,62938637631⟩⟩, ⟨⟨true,6918771937⟩,⟨true,6894451084⟩⟩,
        ⟨⟨false,758304509⟩,⟨false,761583085⟩⟩, ⟨⟨true,83941128⟩,⟨true,83512640⟩⟩,
        ⟨⟨false,9209087⟩,⟨false,9263900⟩⟩, ⟨⟨true,1023695⟩,⟨true,1016769⟩⟩,
        ⟨⟨false,112384⟩,⟨false,113280⟩⟩, ⟨⟨true,12569⟩,⟨true,12421⟩⟩,
        ⟨⟨false,1354⟩,⟨false,1417⟩⟩, ⟨⟨true,184⟩,⟨true,127⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8533905446539⟩,⟨false,8543691453529⟩⟩, [
        ⟨⟨false,8487470218249⟩,⟨false,8497267036977⟩⟩,
        ⟨⟨true,885068759404⟩,⟨true,883348902116⟩⟩,
        ⟨⟨false,92474080620⟩,⟨false,92728099740⟩⟩, ⟨⟨true,9769617195⟩,⟨true,9735016417⟩⟩,
        ⟨⟨false,1030310044⟩,⟨false,1034811705⟩⟩, ⟨⟨true,110164601⟩,⟨true,109595519⟩⟩,
        ⟨⟨false,11713476⟩,⟨false,11784095⟩⟩, ⟨⟨true,1266215⟩,⟨true,1257508⟩⟩,
        ⟨⟨false,135539⟩,⟨false,136658⟩⟩, ⟨⟨true,14846⟩,⟨true,14628⟩⟩,
        ⟨⟨false,1542⟩,⟨false,1661⟩⟩, ⟨⟨true,228⟩,⟨true,120⟩⟩], [
        ⟨⟨false,8533905446539⟩,⟨false,8543691453529⟩⟩,
        ⟨⟨true,889960090013⟩,⟨true,888237397606⟩⟩,
        ⟨⟨false,92991469436⟩,⟨false,93246212697⟩⟩, ⟨⟨true,9824776399⟩,⟨true,9790053085⟩⟩,
        ⟨⟨false,1036192466⟩,⟨false,1040712129⟩⟩, ⟨⟨true,110798611⟩,⟨true,110227061⟩⟩,
        ⟨⟨false,11781566⟩,⟨false,11852504⟩⟩, ⟨⟨true,1273625⟩,⟨true,1264881⟩⟩,
        ⟨⟨false,136339⟩,⟨false,137464⟩⟩, ⟨⟨true,14935⟩,⟨true,14716⟩⟩,
        ⟨⟨false,1553⟩,⟨false,1670⟩⟩, ⟨⟨true,231⟩,⟨true,122⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10614762356214⟩,⟨false,10626436267775⟩⟩, [
        ⟨⟨false,10561434158686⟩,⟨false,10573123688969⟩⟩,
        ⟨⟨true,1053969902742⟩,⟨true,1051940131816⟩⟩,
        ⟨⟨false,106213049936⟩,⟨false,106505296436⟩⟩,
        ⟨⟨true,10896205146⟩,⟨true,10857400698⟩⟩, ⟨⟨false,1122223117⟩,⟨false,1127159290⟩⟩,
        ⟨⟨true,117752487⟩,⟨true,117140153⟩⟩, ⟨⟨false,12334186⟩,⟨false,12409033⟩⟩,
        ⟨⟨true,1317815⟩,⟨true,1308678⟩⟩, ⟨⟨false,139746⟩,⟨false,140948⟩⟩,
        ⟨⟨true,15226⟩,⟨true,14953⟩⟩, ⟨⟨false,1546⟩,⟨false,1714⟩⟩, ⟨⟨true,260⟩,⟨true,104⟩⟩], [
        ⟨⟨false,10614762356214⟩,⟨false,10626436267775⟩⟩,
        ⟨⟨true,1059424496975⟩,⟨true,1057391741837⟩⟩,
        ⟨⟨false,106776553045⟩,⟨false,107069581105⟩⟩,
        ⟨⟨true,10955158145⟩,⟨true,10916222666⟩⟩, ⟨⟨false,1128416972⟩,⟨false,1133372164⟩⟩,
        ⟨⟨true,118412284⟩,⟨true,117797373⟩⟩, ⟨⟨false,12404401⟩,⟨false,12479574⟩⟩,
        ⟨⟨true,1325403⟩,⟨true,1316225⟩⟩, ⟨⟨false,140563⟩,⟨false,141770⟩⟩,
        ⟨⟨true,15316⟩,⟨true,15042⟩⟩, ⟨⟨false,1557⟩,⟨false,1723⟩⟩, ⟨⟨true,263⟩,⟨true,106⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11911477625121⟩,⟨false,11924135525006⟩⟩, [
        ⟨⟨false,11855222304900⟩,⟨false,11867898928291⟩⟩,
        ⟨⟨true,1140860608678⟩,⟨true,1138672271008⟩⟩,
        ⟨⟨false,112048974914⟩,⟨false,112358261035⟩⟩,
        ⟨⟨true,11291906679⟩,⟨true,11251510834⟩⟩, ⟨⟨false,1148932461⟩,⟨false,1154007106⟩⟩,
        ⟨⟨true,119580407⟩,⟨true,118956499⟩⟩, ⟨⟨false,12458101⟩,⟨false,12533918⟩⟩,
        ⟨⟨true,1326392⟩,⟨true,1317141⟩⟩, ⟨⟨false,140303⟩,⟨false,141562⟩⟩,
        ⟨⟨true,15291⟩,⟨true,14968⟩⟩, ⟨⟨false,1530⟩,⟨false,1746⟩⟩, ⟨⟨true,292⟩,⟨true,88⟩⟩], [
        ⟨⟨false,11911477625121⟩,⟨false,11924135525006⟩⟩,
        ⟨⟨true,1146512889236⟩,⟨true,1144321555772⟩⟩,
        ⟨⟨false,112625874781⟩,⟨false,112935958582⟩⟩,
        ⟨⟨true,11351772890⟩,⟨true,11311243850⟩⟩, ⟨⟨false,1155188482⟩,⟨false,1160282360⟩⟩,
        ⟨⟨true,120244483⟩,⟨true,119617970⟩⟩, ⟨⟨false,12528606⟩,⟨false,12604752⟩⟩,
        ⟨⟨true,1334002⟩,⟨true,1324710⟩⟩, ⟨⟨false,141122⟩,⟨false,142384⟩⟩,
        ⟨⟨true,15381⟩,⟨true,15057⟩⟩, ⟨⟨false,1541⟩,⟨false,1755⟩⟩, ⟨⟨true,295⟩,⟨true,90⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12712682282889⟩,⟨false,12725829286064⟩⟩, [
        ⟨⟨false,12655305551235⟩,⟨false,12668473001581⟩⟩,
        ⟨⟨true,1183107879365⟩,⟨true,1180839608073⟩⟩,
        ⟨⟨false,114284873404⟩,⟨false,114601354297⟩⟩,
        ⟨⟨true,11411708957⟩,⟨true,11370766833⟩⟩, ⟨⟨false,1155329265⟩,⟨false,1160442222⟩⟩,
        ⟨⟨true,119927968⟩,⟨true,119301464⟩⟩, ⟨⟨false,12476785⟩,⟨false,12552805⟩⟩,
        ⟨⟨true,1327444⟩,⟨true,1318137⟩⟩, ⟨⟨false,140333⟩,⟨false,141642⟩⟩,
        ⟨⟨true,15323⟩,⟨true,14952⟩⟩, ⟨⟨false,1514⟩,⟨false,1778⟩⟩, ⟨⟨true,324⟩,⟨true,72⟩⟩], [
        ⟨⟨false,12712682282889⟩,⟨false,12725829286064⟩⟩,
        ⟨⟨true,1188819962658⟩,⟨true,1186548705607⟩⟩,
        ⟨⟨false,114864981597⟩,⟨false,115182264155⟩⟩,
        ⟨⟨true,11471748661⟩,⟨true,11430672876⟩⟩, ⟨⟨false,1161594667⟩,⟨false,1166726897⟩⟩,
        ⟨⟨true,120592557⟩,⟨true,119963444⟩⟩, ⟨⟨false,12547317⟩,⟨false,12623663⟩⟩,
        ⟨⟨true,1335054⟩,⟨true,1325706⟩⟩, ⟨⟨false,141152⟩,⟨false,142464⟩⟩,
        ⟨⟨true,15413⟩,⟨true,15041⟩⟩, ⟨⟨false,1525⟩,⟨false,1787⟩⟩, ⟨⟨true,327⟩,⟨true,74⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13203520915742⟩,⟨false,13216894763993⟩⟩, [
        ⟨⟨false,13145779218662⟩,⟨false,13159174333135⟩⟩,
        ⟨⟨true,1201927414862⟩,⟨true,1199619184573⟩⟩,
        ⟨⟨false,115012299281⟩,⟨false,115331587040⟩⟩,
        ⟨⟨true,11440357978⟩,⟨true,11399254671⟩⟩, ⟨⟨false,1156456433⟩,⟨false,1161577899⟩⟩,
        ⟨⟨true,119973436⟩,⟨true,119346474⟩⟩, ⟨⟨false,12478576⟩,⟨false,12554663⟩⟩,
        ⟨⟨true,1327544⟩,⟨true,1318187⟩⟩, ⟨⟨false,140317⟩,⟨false,141674⟩⟩,
        ⟨⟨true,15355⟩,⟨true,14936⟩⟩, ⟨⟨false,1498⟩,⟨false,1810⟩⟩, ⟨⟨true,356⟩,⟨true,56⟩⟩], [
        ⟨⟨false,13203520915742⟩,⟨false,13216894763993⟩⟩,
        ⟨⟨true,1207653784993⟩,⟨true,1205342574931⟩⟩,
        ⟨⟨false,115592972996⟩,⟨false,115913063248⟩⟩,
        ⟨⟨true,11500420352⟩,⟨true,11459183302⟩⟩, ⟨⟨false,1162722742⟩,⟨false,1167863491⟩⟩,
        ⟨⟨true,120638062⟩,⟨true,120008490⟩⟩, ⟨⟨false,12549110⟩,⟨false,12625523⟩⟩,
        ⟨⟨true,1335154⟩,⟨true,1325756⟩⟩, ⟨⟨false,141136⟩,⟨false,142496⟩⟩,
        ⟨⟨true,15445⟩,⟨true,15025⟩⟩, ⟨⟨false,1509⟩,⟨false,1819⟩⟩, ⟨⟨true,359⟩,⟨true,58⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13501667913808⟩,⟨false,13515135358143⟩⟩, [
        ⟨⟨false,13443838872424⟩,⟨false,13457327892565⟩⟩,
        ⟨⟨true,1209039079061⟩,⟨true,1206710795293⟩⟩,
        ⟨⟨false,115186175165⟩,⟨false,115506412689⟩⟩,
        ⟨⟨true,11444772069⟩,⟨true,11403632749⟩⟩, ⟨⟨false,1156569212⟩,⟨false,1161691966⟩⟩,
        ⟨⟨true,119976462⟩,⟨true,119349419⟩⟩, ⟨⟨false,12478631⟩,⟨false,12554768⟩⟩,
        ⟨⟨true,1327576⟩,⟨true,1318171⟩⟩, ⟨⟨false,140301⟩,⟨false,141706⟩⟩,
        ⟨⟨true,15387⟩,⟨true,14920⟩⟩, ⟨⟨false,1482⟩,⟨false,1842⟩⟩, ⟨⟨true,388⟩,⟨true,40⟩⟩], [
        ⟨⟨false,13501667913808⟩,⟨false,13515135358143⟩⟩,
        ⟨⟨true,1214767646879⟩,⟨true,1212436384770⟩⟩,
        ⟨⟨false,115766905539⟩,⟨false,116087945680⟩⟩,
        ⟨⟨true,11504835944⟩,⟨true,11463562864⟩⟩, ⟨⟨false,1162835562⟩,⟨false,1167977597⟩⟩,
        ⟨⟨true,120641089⟩,⟨true,120011435⟩⟩, ⟨⟨false,12549165⟩,⟨false,12625628⟩⟩,
        ⟨⟨true,1335186⟩,⟨true,1325740⟩⟩, ⟨⟨false,141120⟩,⟨false,142528⟩⟩,
        ⟨⟨true,15477⟩,⟨true,15009⟩⟩, ⟨⟨false,1493⟩,⟨false,1851⟩⟩, ⟨⟨true,391⟩,⟨true,42⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13681231625399⟩,⟨false,13694728834836⟩⟩, [
        ⟨⟨false,13623393305583⟩,⟨false,13636912154495⟩⟩,
        ⟨⟨true,1210704130078⟩,⟨true,1208365546263⟩⟩,
        ⟨⟨false,115204559442⟩,⟨false,115525013394⟩⟩,
        ⟨⟨true,11445000840⟩,⟨true,11403857542⟩⟩, ⟨⟨false,1156572099⟩,⟨false,1161694959⟩⟩,
        ⟨⟨true,119976529⟩,⟨true,119349437⟩⟩, ⟨⟨false,12478615⟩,⟨false,12554800⟩⟩,
        ⟨⟨true,1327608⟩,⟨true,1318155⟩⟩, ⟨⟨false,140285⟩,⟨false,141738⟩⟩,
        ⟨⟨true,15419⟩,⟨true,14904⟩⟩, ⟨⟨false,1466⟩,⟨false,1874⟩⟩, ⟨⟨true,420⟩,⟨true,24⟩⟩], [
        ⟨⟨false,13681231625399⟩,⟨false,13694728834836⟩⟩,
        ⟨⟨true,1216432811292⟩,⟨true,1214091249130⟩⟩,
        ⟨⟨false,115785291285⟩,⟨false,116106547859⟩⟩,
        ⟨⟨true,11505064736⟩,⟨true,11463787675⟩⟩, ⟨⟨false,1162838449⟩,⟨false,1167980590⟩⟩,
        ⟨⟨true,120641156⟩,⟨true,120011453⟩⟩, ⟨⟨false,12549149⟩,⟨false,12625660⟩⟩,
        ⟨⟨true,1335218⟩,⟨true,1325724⟩⟩, ⟨⟨false,141104⟩,⟨false,142560⟩⟩,
        ⟨⟨true,15509⟩,⟨true,14993⟩⟩, ⟨⟨false,1477⟩,⟨false,1883⟩⟩, ⟨⟨true,423⟩,⟨true,26⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13788450934034⟩,⟨false,13801964917050⟩⟩, [
        ⟨⟨false,13730610079143⟩,⟨false,13744145727477⟩⟩,
        ⟨⟨true,1210126467975⟩,⟨true,1207781931044⟩⟩,
        ⟨⟨false,115209567537⟩,⟨false,115530093684⟩⟩,
        ⟨⟨true,11444952000⟩,⟨true,11403807669⟩⟩, ⟨⟨false,1156572592⟩,⟨false,1161695511⟩⟩,
        ⟨⟨true,119976544⟩,⟨true,119349404⟩⟩, ⟨⟨false,12478599⟩,⟨false,12554832⟩⟩,
        ⟨⟨true,1327625⟩,⟨true,1318124⟩⟩, ⟨⟨false,140269⟩,⟨false,141770⟩⟩,
        ⟨⟨true,15436⟩,⟨true,14873⟩⟩, ⟨⟨false,1450⟩,⟨false,1906⟩⟩, ⟨⟨true,437⟩,⟨false,7⟩⟩], [
        ⟨⟨false,13788450934034⟩,⟨false,13801964917050⟩⟩,
        ⟨⟨true,1215855124398⟩,⟨true,1213507609344⟩⟩,
        ⟨⟨false,115790299637⟩,⟨false,116111628411⟩⟩,
        ⟨⟨true,11505015894⟩,⟨true,11463737800⟩⟩, ⟨⟨false,1162838942⟩,⟨false,1167981142⟩⟩,
        ⟨⟨true,120641171⟩,⟨true,120011420⟩⟩, ⟨⟨false,12549133⟩,⟨false,12625692⟩⟩,
        ⟨⟨true,1335235⟩,⟨true,1325693⟩⟩, ⟨⟨false,141088⟩,⟨false,142592⟩⟩,
        ⟨⟨true,15526⟩,⟨true,14962⟩⟩, ⟨⟨false,1461⟩,⟨false,1915⟩⟩, ⟨⟨true,440⟩,⟨false,5⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13851923709888⟩,⟨false,13865457666135⟩⟩, [
        ⟨⟨false,13794069361416⟩,⟨false,13807625050816⟩⟩,
        ⟨⟨true,1208849306161⟩,⟨true,1206500797112⟩⟩,
        ⟨⟨false,115236408973⟩,⟨false,115557084271⟩⟩,
        ⟨⟨true,11444365270⟩,⟨true,11403216085⟩⟩, ⟨⟨false,1156585852⟩,⟨false,1161708952⟩⟩,
        ⟨⟨true,119976260⟩,⟨true,119349067⟩⟩, ⟨⟨false,12478585⟩,⟨false,12554866⟩⟩,
        ⟨⟨true,1327641⟩,⟨true,1318092⟩⟩, ⟨⟨false,140253⟩,⟨false,141802⟩⟩,
        ⟨⟨true,15452⟩,⟨true,14841⟩⟩, ⟨⟨false,1434⟩,⟨false,1938⟩⟩, ⟨⟨true,453⟩,⟨false,39⟩⟩], [
        ⟨⟨false,13851923709888⟩,⟨false,13865457666135⟩⟩,
        ⟨⟨true,1214577667581⟩,⟨true,1212226181187⟩⟩,
        ⟨⟨false,115817147749⟩,⟨false,116138625672⟩⟩,
        ⟨⟨true,11504429008⟩,⟨true,11463146063⟩⟩, ⟨⟨false,1162852205⟩,⟨false,1167994586⟩⟩,
        ⟨⟨true,120640887⟩,⟨true,120011083⟩⟩, ⟨⟨false,12549119⟩,⟨false,12625726⟩⟩,
        ⟨⟨true,1335251⟩,⟨true,1325661⟩⟩, ⟨⟨false,141072⟩,⟨false,142624⟩⟩,
        ⟨⟨true,15542⟩,⟨true,14930⟩⟩, ⟨⟨false,1445⟩,⟨false,1947⟩⟩, ⟨⟨true,456⟩,⟨false,37⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13889179814906⟩,⟨false,13902731556894⟩⟩, [
        ⟨⟨false,13831302313617⟩,⟨false,13844875858132⟩⟩,
        ⟨⟨true,1207548278528⟩,⟨true,1205197002278⟩⟩,
        ⟨⟨false,115282542298⟩,⟨false,115603393151⟩⟩,
        ⟨⟨true,11442705658⟩,⟨true,11401547529⟩⟩, ⟨⟨false,1156646366⟩,⟨false,1161769932⟩⟩,
        ⟨⟨true,119974048⟩,⟨true,119346786⟩⟩, ⟨⟨false,12478643⟩,⟨false,12554973⟩⟩,
        ⟨⟨true,1327657⟩,⟨true,1318060⟩⟩, ⟨⟨false,140237⟩,⟨false,141834⟩⟩,
        ⟨⟨true,15468⟩,⟨true,14809⟩⟩, ⟨⟨false,1418⟩,⟨false,1970⟩⟩, ⟨⟨true,469⟩,⟨false,71⟩⟩], [
        ⟨⟨false,13889179814906⟩,⟨false,13902731556894⟩⟩,
        ⟨⟨true,1213275807106⟩,⟨true,1210921554553⟩⟩,
        ⟨⟨false,115863311455⟩,⟨false,116184964939⟩⟩,
        ⟨⟨true,11502768274⟩,⟨true,11461476382⟩⟩, ⟨⟨false,1162912762⟩,⟨false,1168055607⟩⟩,
        ⟨⟨true,120638671⟩,⟨true,120008801⟩⟩, ⟨⟨false,12549177⟩,⟨false,12625834⟩⟩,
        ⟨⟨true,1335267⟩,⟨true,1325629⟩⟩, ⟨⟨false,141056⟩,⟨false,142656⟩⟩,
        ⟨⟨true,15558⟩,⟨true,14898⟩⟩, ⟨⟨false,1429⟩,⟨false,1979⟩⟩, ⟨⟨true,472⟩,⟨false,69⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13910861991311⟩,⟨false,13924427709542⟩⟩, [
        ⟨⟨false,13852957312635⟩,⟨false,13866544887576⟩⟩,
        ⟨⟨true,1206469018197⟩,⟨true,1204115772000⟩⟩,
        ⟨⟨false,115336723353⟩,⟨false,115657743348⟩⟩,
        ⟨⟨true,11439965714⟩,⟨true,11398795625⟩⟩, ⟨⟨false,1156785908⟩,⟨false,1161910287⟩⟩,
        ⟨⟨true,119966915⟩,⟨true,119339554⟩⟩, ⟨⟨false,12478988⟩,⟨false,12555368⟩⟩,
        ⟨⟨true,1327663⟩,⟨true,1318017⟩⟩, ⟨⟨false,140221⟩,⟨false,141866⟩⟩,
        ⟨⟨true,15484⟩,⟨true,14777⟩⟩, ⟨⟨false,1402⟩,⟨false,2002⟩⟩, ⟨⟨true,485⟩,⟨false,103⟩⟩], [
        ⟨⟨false,13910861991311⟩,⟨false,13924427709542⟩⟩,
        ⟨⟨true,1212195172470⟩,⟨true,1209838950866⟩⟩,
        ⟨⟨false,115917562514⟩,⟨false,116239385172⟩⟩,
        ⟨⟨true,11500024737⟩,⟨true,11458720882⟩⟩, ⟨⟨false,1163052488⟩,⟨false,1168196149⟩⟩,
        ⟨⟨true,120631526⟩,⟨true,120001562⟩⟩, ⟨⟨false,12549522⟩,⟨false,12626230⟩⟩,
        ⟨⟨true,1335273⟩,⟨true,1325586⟩⟩, ⟨⟨false,141040⟩,⟨false,142688⟩⟩,
        ⟨⟨true,15574⟩,⟨true,14866⟩⟩, ⟨⟨false,1413⟩,⟨false,2011⟩⟩, ⟨⟨true,488⟩,⟨false,101⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13923373329501⟩,⟨false,13936949260623⟩⟩, [
        ⟨⟨false,13865442231776⟩,⟨false,13879040055303⟩⟩,
        ⟨⟨true,1205659845542⟩,⟨true,1203305169289⟩⟩,
        ⟨⟨false,115389394988⟩,⟨false,115710563176⟩⟩,
        ⟨⟨true,11436522102⟩,⟨true,11395338730⟩⟩, ⟨⟨false,1157012017⟩,⟨false,1162137526⟩⟩,
        ⟨⟨true,119952027⟩,⟨true,119324529⟩⟩, ⟨⟨false,12479951⟩,⟨false,12556387⟩⟩,
        ⟨⟨true,1327622⟩,⟨true,1317927⟩⟩, ⟨⟨false,140205⟩,⟨false,141898⟩⟩,
        ⟨⟨true,15500⟩,⟨true,14745⟩⟩, ⟨⟨false,1386⟩,⟨false,2034⟩⟩, ⟨⟨true,501⟩,⟨false,135⟩⟩], [
        ⟨⟨false,13923373329501⟩,⟨false,13936949260623⟩⟩,
        ⟨⟨true,1211384272524⟩,⟨true,1209026621457⟩⟩,
        ⟨⟨false,115970347568⟩,⟨false,116292318501⟩⟩,
        ⟨⟨true,11496573644⟩,⟨true,11455256495⟩⟩, ⟨⟨false,1163279093⟩,⟨false,1168423887⟩⟩,
        ⟨⟨true,120616605⟩,⟨true,119986505⟩⟩, ⟨⟨false,12550488⟩,⟨false,12627249⟩⟩,
        ⟨⟨true,1335232⟩,⟨true,1325496⟩⟩, ⟨⟨false,141024⟩,⟨false,142720⟩⟩,
        ⟨⟨true,15590⟩,⟨true,14834⟩⟩, ⟨⟨false,1397⟩,⟨false,2043⟩⟩, ⟨⟨true,504⟩,⟨false,133⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13930531468349⟩,⟨false,13944114503758⟩⟩, [
        ⟨⟨false,13872577473164⟩,⟨false,13886182421000⟩⟩,
        ⟨⟨true,1205090011884⟩,⟨true,1202734301633⟩⟩,
        ⟨⟨false,115435034658⟩,⟨false,115756325207⟩⟩,
        ⟨⟨true,11432856077⟩,⟨true,11391659532⟩⟩, ⟨⟨false,1157307338⟩,⟨false,1162434202⟩⟩,
        ⟨⟨true,119928188⟩,⟨true,119300515⟩⟩, ⟨⟨false,12481861⟩,⟨false,12558355⟩⟩,
        ⟨⟨true,1327489⟩,⟨true,1317746⟩⟩, ⟨⟨false,140193⟩,⟨false,141934⟩⟩,
        ⟨⟨true,15516⟩,⟨true,14713⟩⟩, ⟨⟨false,1370⟩,⟨false,2066⟩⟩, ⟨⟨true,517⟩,⟨false,167⟩⟩], [
        ⟨⟨false,13930531468349⟩,⟨false,13944114503758⟩⟩,
        ⟨⟨true,1210812599557⟩,⟨true,1208453914519⟩⟩,
        ⟨⟨false,116016135412⟩,⟨false,116338228843⟩⟩,
        ⟨⟨true,11492895649⟩,⟨true,11451565303⟩⟩, ⟨⟨false,1163575389⟩,⟨false,1168721536⟩⟩,
        ⟨⟨true,120592687⟩,⟨true,119962411⟩⟩, ⟨⟨false,12552405⟩,⟨false,12629224⟩⟩,
        ⟨⟨true,1335099⟩,⟨true,1325313⟩⟩, ⟨⟨false,141012⟩,⟨false,142756⟩⟩,
        ⟨⟨true,15606⟩,⟨true,14802⟩⟩, ⟨⟨false,1381⟩,⟨false,2075⟩⟩, ⟨⟨true,520⟩,⟨false,165⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13934592084479⟩,⟨false,13948179883645⟩⟩, [
        ⟨⟨false,13876619744711⟩,⟨false,13890229465289⟩⟩,
        ⟨⟨true,1204706044111⟩,⟨true,1202349600377⟩⟩,
        ⟨⟨false,115471582683⟩,⟨false,115792970395⟩⟩,
        ⟨⟨true,11429370098⟩,⟨true,11388161440⟩⟩, ⟨⟨false,1157640516⟩,⟨false,1162768833⟩⟩,
        ⟨⟨true,119896298⟩,⟨true,119268416⟩⟩, ⟨⟨false,12484901⟩,⟨false,12561460⟩⟩,
        ⟨⟨true,1327218⟩,⟨true,1317425⟩⟩, ⟨⟨false,140198⟩,⟨false,141987⟩⟩,
        ⟨⟨true,15532⟩,⟨true,14681⟩⟩, ⟨⟨false,1354⟩,⟨false,2098⟩⟩, ⟨⟨true,533⟩,⟨false,199⟩⟩], [
        ⟨⟨false,13934592084479⟩,⟨false,13948179883645⟩⟩,
        ⟨⟨true,1210426881998⟩,⟨true,1208067463004⟩⟩,
        ⟨⟨false,116052850683⟩,⟨false,116375041457⟩⟩,
        ⟨⟨true,11489393652⟩,⟨true,11448051161⟩⟩, ⟨⟨false,1163910106⟩,⟨false,1169057709⟩⟩,
        ⟨⟨true,120560646⟩,⟨true,119930165⟩⟩, ⟨⟨false,12555458⟩,⟨false,12632344⟩⟩,
        ⟨⟨true,1334827⟩,⟨true,1324990⟩⟩, ⟨⟨false,141017⟩,⟨false,142809⟩⟩,
        ⟨⟨true,15622⟩,⟨true,14770⟩⟩, ⟨⟨false,1365⟩,⟨false,2107⟩⟩, ⟨⟨true,536⟩,⟨false,197⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13936875995679⟩,⟨false,13950466897180⟩⟩, [
        ⟨⟨false,13878889790955⟩,⟨false,13892502616057⟩⟩,
        ⟨⟨true,1204455907567⟩,⟨true,1202098954726⟩⟩,
        ⟨⟨false,115499188141⟩,⟨false,115820650841⟩⟩,
        ⟨⟨true,11426318806⟩,⟨true,11385099648⟩⟩, ⟨⟨false,1157978295⟩,⟨false,1163108054⟩⟩,
        ⟨⟨true,119858867⟩,⟨true,119230756⟩⟩, ⟨⟨false,12489036⟩,⟨false,12565667⟩⟩,
        ⟨⟨true,1326779⟩,⟨true,1316936⟩⟩, ⟨⟨false,140225⟩,⟨false,142062⟩⟩,
        ⟨⟨true,15548⟩,⟨true,14649⟩⟩, ⟨⟨false,1338⟩,⟨false,2130⟩⟩, ⟨⟨true,549⟩,⟨false,231⟩⟩], [
        ⟨⟨false,13936875995679⟩,⟨false,13950466897180⟩⟩,
        ⟨⟨true,1210175212894⟩,⟨true,1207815283975⟩⟩,
        ⟨⟨false,116080625810⟩,⟨false,116402891781⟩⟩,
        ⟨⟨true,11486323547⟩,⟨true,11444970518⟩⟩, ⟨⟨false,1164249975⟩,⟨false,1169399025⟩⟩,
        ⟨⟨true,120522981⟩,⟨true,119892272⟩⟩, ⟨⟨false,12559620⟩,⟨false,12636576⟩⟩,
        ⟨⟨true,1334386⟩,⟨true,1324497⟩⟩, ⟨⟨false,141044⟩,⟨false,142884⟩⟩,
        ⟨⟨true,15638⟩,⟨true,14738⟩⟩, ⟨⟨false,1349⟩,⟨false,2139⟩⟩, ⟨⟨true,552⟩,⟨false,229⟩⟩,
        ⟨⟨true,250⟩,⟨false,524⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,333780315575⟩,⟨false,343597383680⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,333780315575⟩,⟨false,343597383680⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z73B0
