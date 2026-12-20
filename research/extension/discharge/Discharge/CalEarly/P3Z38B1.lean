import Discharge.CalEarly.P3Z38D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z38B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z38D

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

private def midA : Iv := ⟨⟨false,22491338875260⟩,⟨false,22493376859992⟩⟩
private def halfA : Iv := ⟨⟨false,4009098266680⟩,⟨false,4009161464369⟩⟩
private def midB : Iv := ⟨⟨false,30636246185178⟩,⟨false,30637296776389⟩⟩
private def halfB : Iv := ⟨⟨false,4134758452027⟩,⟨false,4135809043238⟩⟩
private def midDiff : Iv := ⟨⟨true,8144907309920⟩,⟨true,8143919916394⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4135709409412⟩,⟨true,4135657031163⟩⟩,
    ⟨⟨false,131960554705⟩,⟨false,131961477740⟩⟩, ⟨⟨false,1171123257⟩,⟨false,1171214088⟩⟩,
    ⟨⟨true,13623913⟩,⟨true,13623788⟩⟩, ⟨⟨true,1039598⟩,⟨true,1039505⟩⟩,
    ⟨⟨false,10963⟩,⟨false,10967⟩⟩, ⟨⟨false,1343⟩,⟨false,1347⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135655674526⟩,⟨false,4135710801962⟩⟩,
    ⟨⟨false,131494179818⟩,⟨false,131530180415⟩⟩, ⟨⟨false,1449790446⟩,⟨false,1450459107⟩⟩,
    ⟨⟨true,12314750⟩,⟨true,12302258⟩⟩, ⟨⟨true,1295855⟩,⟨true,1294598⟩⟩,
    ⟨⟨false,5431⟩,⟨false,5454⟩⟩, ⟨⟨false,1981⟩,⟨false,1989⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1790267182160⟩,⟨false,1790853807703⟩⟩, [
        ⟨⟨false,1779034590592⟩,⟨false,1779626516964⟩⟩,
        ⟨⟨true,199534168585⟩,⟨true,199376213831⟩⟩,
        ⟨⟨false,22374801800⟩,⟨false,22403037941⟩⟩, ⟨⟨true,2518795486⟩,⟨true,2514415419⟩⟩,
        ⟨⟨false,282944332⟩,⟨false,283575998⟩⟩, ⟨⟨true,31969074⟩,⟨true,31881901⟩⟩,
        ⟨⟨false,3597143⟩,⟨false,3608849⟩⟩, ⟨⟨true,407934⟩,⟨true,406368⟩⟩,
        ⟨⟨false,45952⟩,⟨false,46183⟩⟩, ⟨⟨true,5255⟩,⟨true,5184⟩⟩,
        ⟨⟨false,566⟩,⟨false,619⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1790267182160⟩,⟨false,1790853807703⟩⟩,
        ⟨⟨true,200796475413⟩,⟨true,200638510015⟩⟩,
        ⟨⟨false,22516847712⟩,⟨false,22545154724⟩⟩, ⟨⟨true,2534817221⟩,⟨true,2530421158⟩⟩,
        ⟨⟨false,284750235⟩,⟨false,285384629⟩⟩, ⟨⟨true,32173511⟩,⟨true,32085928⟩⟩,
        ⟨⟨false,3620222⟩,⟨false,3631988⟩⟩, ⟨⟨true,410555⟩,⟨true,408984⟩⟩,
        ⟨⟨false,46249⟩,⟨false,46481⟩⟩, ⟨⟨true,5290⟩,⟨true,5219⟩⟩,
        ⟨⟨false,571⟩,⟨false,622⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3097370715734⟩,⟨false,3098336062125⟩⟩, [
        ⟨⟨false,3079915535339⟩,⟨false,3080890055180⟩⟩,
        ⟨⟨true,326545135309⟩,⟨true,326282923752⟩⟩,
        ⟨⟨false,34777796809⟩,⟨false,34822929262⟩⟩, ⟨⟨true,3735504721⟩,⟨true,3728797276⟩⟩,
        ⟨⟨false,402057787⟩,⟨false,402985397⟩⟩, ⟨⟨true,43708910⟩,⟨true,43585825⟩⟩,
        ⟨⟨false,4749138⟩,⟨false,4765092⟩⟩, ⟨⟨true,522020⟩,⟨true,519936⟩⟩,
        ⟨⟨false,57151⟩,⟨false,57477⟩⟩, ⟨⟨true,6397⟩,⟨true,6270⟩⟩,
        ⟨⟨false,652⟩,⟨false,756⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3097370715734⟩,⟨false,3098336062125⟩⟩,
        ⟨⟨true,328416661787⟩,⟨true,328154480592⟩⟩,
        ⟨⟨false,34979602929⟩,⟨false,35024836189⟩⟩, ⟨⟨true,3757404820⟩,⟨true,3750675025⟩⟩,
        ⟨⟨false,404441672⟩,⟨false,405372979⟩⟩, ⟨⟨true,43970466⟩,⟨true,43846838⟩⟩,
        ⟨⟨false,4777841⟩,⟨false,4793879⟩⟩, ⟨⟨true,525198⟩,⟨true,523109⟩⟩,
        ⟨⟨false,57502⟩,⟨false,57830⟩⟩, ⟨⟨true,6436⟩,⟨true,6311⟩⟩,
        ⟨⟨false,658⟩,⟨false,759⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4043816574668⟩,⟨false,4045020286155⟩⟩, [
        ⟨⟨false,4023097223591⟩,⟨false,4024312759299⟩⟩,
        ⟨⟨true,404868885116⟩,⟨true,404538175577⟩⟩,
        ⟨⟨false,41287188924⟩,⟨false,41342171459⟩⟩, ⟨⟨true,4279509015⟩,⟨true,4271623943⟩⟩,
        ⟨⟨false,447437064⟩,⟨false,448493768⟩⟩, ⟨⟨true,47525228⟩,⟨true,47388661⟩⟩,
        ⟨⟨false,5068565⟩,⟨false,5085908⟩⟩, ⟨⟨true,549065⟩,⟨true,546817⟩⟩,
        ⟨⟨false,59398⟩,⟨false,59782⟩⟩, ⟨⟨true,6614⟩,⟨true,6436⟩⟩,
        ⟨⟨false,644⟩,⟨false,797⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4043816574668⟩,⟨false,4045020286155⟩⟩,
        ⟨⟨true,407012575016⟩,⟨true,406681937744⟩⟩,
        ⟨⟨false,41511751062⟩,⟨false,41566846281⟩⟩, ⟨⟨true,4303318439⟩,⟨true,4295408691⟩⟩,
        ⟨⟨false,449981139⟩,⟨false,451041849⟩⟩, ⟨⟨true,47800310⟩,⟨true,47663160⟩⟩,
        ⟨⟨false,5098404⟩,⟨false,5115838⟩⟩, ⟨⟨true,552339⟩,⟨true,550088⟩⟩,
        ⟨⟨false,59756⟩,⟨false,60144⟩⟩, ⟨⟨true,6654⟩,⟨true,6480⟩⟩,
        ⟨⟨false,650⟩,⟨false,800⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4723450751111⟩,⟨false,4724799912504⟩⟩, [
        ⟨⟨false,4701139050538⟩,⟨false,4702501734591⟩⟩,
        ⟨⟨true,451234359901⟩,⟨true,450858721966⟩⟩,
        ⟨⟨false,44463626955⟩,⟨false,44524164468⟩⟩, ⟨⟨true,4498705479⟩,⟨true,4490262018⟩⟩,
        ⟨⟨false,462541078⟩,⟨false,463648945⟩⟩, ⟨⟨true,48576812⟩,⟨true,48435769⟩⟩,
        ⟨⟨false,5141394⟩,⟨false,5159142⟩⟩, ⟨⟨true,554203⟩,⟨true,551876⟩⟩,
        ⟨⟨false,59729⟩,⟨false,60165⟩⟩, ⟨⟨true,6663⟩,⟨true,6437⟩⟩,
        ⟨⟨false,628⟩,⟨false,829⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4723450751111⟩,⟨false,4724799912504⟩⟩,
        ⟨⟨true,453487625550⟩,⟨true,453112088068⟩⟩,
        ⟨⟨false,44695760831⟩,⟨false,44756415401⟩⟩, ⟨⟨true,4523040589⟩,⟨true,4514571700⟩⟩,
        ⟨⟨false,465121670⟩,⟨false,466233625⟩⟩, ⟨⟨true,48854452⟩,⟨true,48712818⟩⟩,
        ⟨⟨false,5171413⟩,⟨false,5189251⟩⟩, ⟨⟨true,557488⟩,⟨true,555163⟩⟩,
        ⟨⟨false,60088⟩,⟨false,60528⟩⟩, ⟨⟨true,6703⟩,⟨true,6481⟩⟩,
        ⟨⟨false,634⟩,⟨false,832⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5207454016424⟩,⟨false,5208888467931⟩⟩, [
        ⟨⟨false,5184442168825⟩,⟨false,5185891148108⟩⟩,
        ⟨⟨true,477165047327⟩,⟨true,476759919101⟩⟩,
        ⟨⟨false,45860386030⟩,⟨false,45923910481⟩⟩, ⟨⟨true,4574725342⟩,⟨true,4566040993⟩⟩,
        ⟨⟨false,466676393⟩,⟨false,467801906⟩⟩, ⟨⟨true,48804984⟩,⟨true,48662687⟩⟩,
        ⟨⟨false,5153895⟩,⟨false,5171761⟩⟩, ⟨⟨true,554926⟩,⟨true,552545⟩⟩,
        ⟨⟨false,59743⟩,⟨false,60228⟩⟩, ⟨⟨true,6695⟩,⟨true,6421⟩⟩,
        ⟨⟨false,612⟩,⟨false,861⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5207454016424⟩,⟨false,5208888467931⟩⟩,
        ⟨⟨true,479456283815⟩,⟨true,479051270632⟩⟩,
        ⟨⟨false,46094592813⟩,⟨false,46158235782⟩⟩, ⟨⟨true,4599174417⟩,⟨true,4590464428⟩⟩,
        ⟨⟨false,469263260⟩,⟨false,470392878⟩⟩, ⟨⟨true,49082974⟩,⟨true,48940085⟩⟩,
        ⟨⟨false,5183937⟩,⟨false,5201889⟩⟩, ⟨⟨true,558212⟩,⟨true,555834⟩⟩,
        ⟨⟨false,60102⟩,⟨false,60591⟩⟩, ⟨⟨true,6735⟩,⟨true,6465⟩⟩,
        ⟨⟨false,618⟩,⟨false,864⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5549287829767⟩,⟨false,5550769615277⟩⟩, [
        ⟨⟨false,5526015037549⟩,⟨false,5527511883228⟩⟩,
        ⟨⟨true,490437648903⟩,⟨true,490013086865⟩⟩,
        ⟨⟨false,46380790615⟩,⟨false,46445803583⟩⟩, ⟨⟨true,4595482560⟩,⟨true,4586708857⟩⟩,
        ⟨⟨false,467506009⟩,⟨false,468636409⟩⟩, ⟨⟨true,48838883⟩,⟨true,48696304⟩⟩,
        ⟨⟨false,5155248⟩,⟨false,5173173⟩⟩, ⟨⟨true,555007⟩,⟨true,552577⟩⟩,
        ⟨⟨false,59727⟩,⟨false,60260⟩⟩, ⟨⟨true,6727⟩,⟨true,6405⟩⟩,
        ⟨⟨false,596⟩,⟨false,893⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5549287829767⟩,⟨false,5550769615277⟩⟩,
        ⟨⟨true,492739243043⟩,⟨true,492314801692⟩⟩,
        ⟨⟨false,46615413391⟩,⟨false,46680545297⟩⟩, ⟨⟨true,4619948541⟩,⟨true,4611149156⟩⟩,
        ⟨⟨false,470093566⟩,⟨false,471228074⟩⟩, ⟨⟨true,49116903⟩,⟨true,48973732⟩⟩,
        ⟨⟨false,5185291⟩,⟨false,5203302⟩⟩, ⟨⟨true,558293⟩,⟨true,555866⟩⟩,
        ⟨⟨false,60086⟩,⟨false,60623⟩⟩, ⟨⟨true,6767⟩,⟨true,6449⟩⟩,
        ⟨⟨false,602⟩,⟨false,896⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5788716081168⟩,⟨false,5790221993954⟩⟩, [
        ⟨⟨false,5765372223266⟩,⟨false,5766893427531⟩⟩,
        ⟨⟨true,496180940825⟩,⟨true,495743477856⟩⟩,
        ⟨⟨false,46522346813⟩,⟨false,46588000519⟩⟩, ⟨⟨true,4599103095⟩,⟨true,4590304462⟩⟩,
        ⟨⟨false,467599550⟩,⟨false,468730869⟩⟩, ⟨⟨true,48841418⟩,⟨true,48698768⟩⟩,
        ⟨⟨false,5155291⟩,⟨false,5173264⟩⟩, ⟨⟨true,555039⟩,⟨true,552561⟩⟩,
        ⟨⟨false,59711⟩,⟨false,60292⟩⟩, ⟨⟨true,6759⟩,⟨true,6389⟩⟩,
        ⟨⟨false,580⟩,⟨false,925⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5788716081168⟩,⟨false,5790221993954⟩⟩,
        ⟨⟨true,498484338673⟩,⟨true,498046997656⟩⟩,
        ⟨⟨false,46757016555⟩,⟨false,46822789289⟩⟩, ⟨⟨true,4623570326⟩,⟨true,4614746010⟩⟩,
        ⟨⟨false,470187145⟩,⟨false,471322569⟩⟩, ⟨⟨true,49119440⟩,⟨true,48976199⟩⟩,
        ⟨⟨false,5185334⟩,⟨false,5203393⟩⟩, ⟨⟨true,558325⟩,⟨true,555850⟩⟩,
        ⟨⟨false,60070⟩,⟨false,60655⟩⟩, ⟨⟨true,6799⟩,⟨true,6433⟩⟩,
        ⟨⟨false,586⟩,⟨false,928⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5955030312446⟩,⟨false,5956546722436⟩⟩, [
        ⟨⟨false,5931678095935⟩,⟨false,5933209851891⟩⟩,
        ⟨⟨true,497688599957⟩,⟨true,497242483523⟩⟩,
        ⟨⟨false,46538918422⟩,⟨false,46604753092⟩⟩, ⟨⟨true,4599309217⟩,⟨true,4590507249⟩⟩,
        ⟨⟨false,467602161⟩,⟨false,468733576⟩⟩, ⟨⟨true,48841481⟩,⟨true,48698783⟩⟩,
        ⟨⟨false,5155275⟩,⟨false,5173296⟩⟩, ⟨⟨true,555071⟩,⟨true,552545⟩⟩,
        ⟨⟨false,59695⟩,⟨false,60324⟩⟩, ⟨⟨true,6791⟩,⟨true,6373⟩⟩,
        ⟨⟨false,564⟩,⟨false,957⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5955030312446⟩,⟨false,5956546722436⟩⟩,
        ⟨⟨true,499992100039⟩,⟨true,499546105546⟩⟩,
        ⟨⟨false,46773589487⟩,⟨false,46839543195⟩⟩, ⟨⟨true,4623776469⟩,⟨true,4614948814⟩⟩,
        ⟨⟨false,470189756⟩,⟨false,471325276⟩⟩, ⟨⟨true,49119503⟩,⟨true,48976214⟩⟩,
        ⟨⟨false,5185318⟩,⟨false,5203425⟩⟩, ⟨⟨true,558357⟩,⟨true,555834⟩⟩,
        ⟨⟨false,60054⟩,⟨false,60687⟩⟩, ⟨⟨true,6831⟩,⟨true,6417⟩⟩,
        ⟨⟨false,570⟩,⟨false,960⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6069599804964⟩,⟨false,6071123404343⟩⟩, [
        ⟨⟨false,6046244475627⟩,⟨false,6047783448420⟩⟩,
        ⟨⟨true,497009287419⟩,⟨true,496557280752⟩⟩,
        ⟨⟨false,46545076838⟩,⟨false,46610990776⟩⟩, ⟨⟨true,4599246255⟩,⟨true,4590443084⟩⟩,
        ⟨⟨false,467602832⟩,⟨false,468734309⟩⟩, ⟨⟨true,48841494⟩,⟨true,48698748⟩⟩,
        ⟨⟨false,5155259⟩,⟨false,5173328⟩⟩, ⟨⟨true,555088⟩,⟨true,552514⟩⟩,
        ⟨⟨false,59679⟩,⟨false,60356⟩⟩, ⟨⟨true,6808⟩,⟨true,6342⟩⟩,
        ⟨⟨false,548⟩,⟨false,989⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6069599804964⟩,⟨false,6071123404343⟩⟩,
        ⟨⟨true,499312755580⟩,⟨true,498860871132⟩⟩,
        ⟨⟨false,46779748254⟩,⟨false,46845781229⟩⟩, ⟨⟨true,4623713501⟩,⟨true,4614884643⟩⟩,
        ⟨⟨false,470190427⟩,⟨false,471326009⟩⟩, ⟨⟨true,49119516⟩,⟨true,48976179⟩⟩,
        ⟨⟨false,5185302⟩,⟨false,5203457⟩⟩, ⟨⟨true,558374⟩,⟨true,555803⟩⟩,
        ⟨⟨false,60038⟩,⟨false,60719⟩⟩, ⟨⟨true,6848⟩,⟨true,6386⟩⟩,
        ⟨⟨false,554⟩,⟨false,992⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6147869388011⟩,⟨false,6149401186262⟩⟩, [
        ⟨⟨false,6124496001046⟩,⟨false,6126043250289⟩⟩,
        ⟨⟨true,495366735405⟩,⟨true,494910654387⟩⟩,
        ⟨⟨false,46581028536⟩,⟨false,46647104796⟩⟩, ⟨⟨true,4598429152⟩,⟨true,4589620308⟩⟩,
        ⟨⟨false,467622012⟩,⟨false,468753696⟩⟩, ⟨⟨true,48841052⟩,⟨true,48698256⟩⟩,
        ⟨⟨false,5155249⟩,⟨false,5173366⟩⟩, ⟨⟨true,555104⟩,⟨true,552482⟩⟩,
        ⟨⟨false,59663⟩,⟨false,60388⟩⟩, ⟨⟨true,6824⟩,⟨true,6310⟩⟩,
        ⟨⟨false,532⟩,⟨false,1021⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6147869388011⟩,⟨false,6149401186262⟩⟩,
        ⟨⟨true,497669793027⟩,⟨true,497213835257⟩⟩,
        ⟨⟨false,46815709595⟩,⟨false,46881904889⟩⟩, ⟨⟨true,4622896166⟩,⟨true,4614061634⟩⟩,
        ⟨⟨false,470209617⟩,⟨false,471345404⟩⟩, ⟨⟨true,49119074⟩,⟨true,48975687⟩⟩,
        ⟨⟨false,5185292⟩,⟨false,5203495⟩⟩, ⟨⟨true,558390⟩,⟨true,555771⟩⟩,
        ⟨⟨false,60022⟩,⟨false,60751⟩⟩, ⟨⟨true,6864⟩,⟨true,6354⟩⟩,
        ⟨⟨false,538⟩,⟨false,1024⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6200898046041⟩,⟨false,6202437642805⟩⟩, [
        ⟨⟨false,6177489485464⟩,⟨false,6179044623628⟩⟩,
        ⟨⟨true,493452727471⟩,⟨true,492993790641⟩⟩,
        ⟨⟨false,46651163143⟩,⟨false,46717434619⟩⟩, ⟨⟨true,4595822926⟩,⟨true,4587003437⟩⟩,
        ⟨⟨false,467720144⟩,⟨false,468852412⟩⟩, ⟨⟨true,48837331⟩,⟨true,48694464⟩⟩,
        ⟨⟨false,5155370⟩,⟨false,5173535⟩⟩, ⟨⟨true,555120⟩,⟨true,552450⟩⟩,
        ⟨⟨false,59647⟩,⟨false,60420⟩⟩, ⟨⟨true,6840⟩,⟨true,6278⟩⟩,
        ⟨⟨false,516⟩,⟨false,1053⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6200898046041⟩,⟨false,6202437642805⟩⟩,
        ⟨⟨true,495754478023⟩,⟨true,495295666096⟩⟩,
        ⟨⟨false,46885893434⟩,⟨false,46952283937⟩⟩, ⟨⟨true,4620288066⟩,⟨true,4611442885⟩⟩,
        ⟨⟨false,470307821⟩,⟨false,471444193⟩⟩, ⟨⟨true,49115351⟩,⟨true,48971892⟩⟩,
        ⟨⟨false,5185413⟩,⟨false,5203664⟩⟩, ⟨⟨true,558406⟩,⟨true,555739⟩⟩,
        ⟨⟨false,60006⟩,⟨false,60783⟩⟩, ⟨⟨true,6880⟩,⟨true,6322⟩⟩,
        ⟨⟨false,522⟩,⟨false,1056⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6236528539583⟩,⟨false,6238074894840⟩⟩, [
        ⟨⟨false,6213072677039⟩,⟨false,6214634657277⟩⟩,
        ⟨⟨true,491626949025⟩,⟨true,491165987571⟩⟩,
        ⟨⟨false,46745521910⟩,⟨false,46811987534⟩⟩, ⟨⟨true,4590911176⟩,⟨true,4582077192⟩⟩,
        ⟨⟨false,467977601⟩,⟨false,469110903⟩⟩, ⟨⟨true,48823764⟩,⟨true,48680786⟩⟩,
        ⟨⟨false,5156067⟩,⟨false,5174284⟩⟩, ⟨⟨true,555105⟩,⟨true,552387⟩⟩,
        ⟨⟨false,59631⟩,⟨false,60452⟩⟩, ⟨⟨true,6856⟩,⟨true,6246⟩⟩,
        ⟨⟨false,500⟩,⟨false,1085⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6236528539583⟩,⟨false,6238074894840⟩⟩,
        ⟨⟨true,493926237418⟩,⟨true,493465402783⟩⟩,
        ⟨⟨false,46980381274⟩,⟨false,47046965934⟩⟩, ⟨⟨true,4615369500⟩,⟨true,4606509823⟩⟩,
        ⟨⟨false,470565643⟩,⟨false,471703046⟩⟩, ⟨⟨true,49101765⟩,⟨true,48958194⟩⟩,
        ⟨⟨false,5186112⟩,⟨false,5204413⟩⟩, ⟨⟨true,558391⟩,⟨true,555676⟩⟩,
        ⟨⟨false,59990⟩,⟨false,60815⟩⟩, ⟨⟨true,6896⟩,⟨true,6290⟩⟩,
        ⟨⟨false,506⟩,⟨false,1088⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6260271049242⟩,⟨false,6261822927335⟩⟩, [
        ⟨⟨false,6236762336126⟩,⟨false,6238329907626⟩⟩,
        ⟨⟨true,490049999905⟩,⟨true,489587590767⟩⟩,
        ⟨⟨false,46850947223⟩,⟨false,46917588460⟩⟩, ⟨⟨true,4583832445⟩,⟨true,4574981613⟩⟩,
        ⟨⟨false,468454927⟩,⟨false,469589732⟩⟩, ⟨⟨true,48791462⟩,⟨true,48648314⟩⟩,
        ⟨⟨false,5158243⟩,⟨false,5176515⟩⟩, ⟨⟨true,554978⟩,⟨true,552212⟩⟩,
        ⟨⟨false,59617⟩,⟨false,60486⟩⟩, ⟨⟨true,6872⟩,⟨true,6214⟩⟩,
        ⟨⟨false,484⟩,⟨false,1117⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6260271049242⟩,⟨false,6261822927335⟩⟩,
        ⟨⟨true,492345739768⟩,⟨true,491883459257⟩⟩,
        ⟨⟨false,47086045877⟩,⟨false,47152806198⟩⟩, ⟨⟨true,4608274566⟩,⟨true,4599398025⟩⟩,
        ⟨⟨false,471044070⟩,⟨false,472182977⟩⟩, ⟨⟨true,49069388⟩,⟨true,48925649⟩⟩,
        ⟨⟨false,5188291⟩,⟨false,5206651⟩⟩, ⟨⟨true,558264⟩,⟨true,555501⟩⟩,
        ⟨⟨false,59976⟩,⟨false,60849⟩⟩, ⟨⟨true,6912⟩,⟨true,6258⟩⟩,
        ⟨⟨false,490⟩,⟨false,1120⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6275961123236⟩,⟨false,6277517329520⟩⟩, [
        ⟨⟨false,6252399678956⟩,⟨false,6253971630137⟩⟩,
        ⟨⟨true,488769500506⟩,⟨true,488306041198⟩⟩,
        ⟨⟨false,46956103642⟩,⟨false,47022895199⟩⟩, ⟨⟨true,4575171820⟩,⟨true,4566303451⟩⟩,
        ⟨⟨false,469170262⟩,⟨false,470306951⟩⟩, ⟨⟨true,48732230⟩,⟨true,48588847⟩⟩,
        ⟨⟨false,5163140⟩,⟨false,5181479⟩⟩, ⟨⟨true,554591⟩,⟨true,551776⟩⟩,
        ⟨⟨false,59627⟩,⟨false,60545⟩⟩, ⟨⟨true,6888⟩,⟨true,6182⟩⟩,
        ⟨⟨false,468⟩,⟨false,1149⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6275961123236⟩,⟨false,6277517329520⟩⟩,
        ⟨⟨true,491060897406⟩,⟨true,490597568406⟩⟩,
        ⟨⟨false,47191561009⟩,⟨false,47258471732⟩⟩, ⟨⟨true,4599584223⟩,⟨true,4590690125⟩⟩,
        ⟨⟨false,471761872⟩,⟨false,472902666⟩⟩, ⟨⟨true,49009950⟩,⟨true,48865978⟩⟩,
        ⟨⟨false,5193204⟩,⟨false,5211631⟩⟩, ⟨⟨true,557876⟩,⟨true,555064⟩⟩,
        ⟨⟨false,59987⟩,⟨false,60908⟩⟩, ⟨⟨true,6928⟩,⟨true,6226⟩⟩,
        ⟨⟨false,474⟩,⟨false,1152⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6286244054724⟩,⟨false,6287803545454⟩⟩, [
        ⟨⟨false,6262633930797⟩,⟨false,6264209202571⟩⟩,
        ⟨⟨true,487774016248⟩,⟨true,487309781321⟩⟩,
        ⟨⟨false,47053132258⟩,⟨false,47120047868⟩⟩, ⟨⟨true,4565695053⟩,⟨true,4556809728⟩⟩,
        ⟨⟨false,470097768⟩,⟨false,471236588⟩⟩, ⟨⟨true,48641287⟩,⟨true,48497608⟩⟩,
        ⟨⟨false,5172055⟩,⟨false,5190472⟩⟩, ⟨⟨true,553736⟩,⟨true,550869⟩⟩,
        ⟨⟨false,59690⟩,⟨false,60656⟩⟩, ⟨⟨true,6904⟩,⟨true,6150⟩⟩,
        ⟨⟨false,452⟩,⟨false,1181⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6286244054724⟩,⟨false,6287803545454⟩⟩,
        ⟨⟨true,490060658510⟩,⟨true,489596555112⟩⟩,
        ⟨⟨false,47289054966⟩,⟨false,47356089875⟩⟩, ⟨⟨true,4590061816⟩,⟨true,4581150728⟩⟩,
        ⟨⟨false,472693864⟩,⟨false,473836794⟩⟩, ⟨⟨true,48918564⟩,⟨true,48774296⟩⟩,
        ⟨⟨false,5202162⟩,⟨false,5220666⟩⟩, ⟨⟨true,557017⟩,⟨true,554150⟩⟩,
        ⟨⟨false,60050⟩,⟨false,61019⟩⟩, ⟨⟨true,6944⟩,⟨true,6194⟩⟩,
        ⟨⟨false,458⟩,⟨false,1184⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6292927531973⟩,⟨false,6294489450620⟩⟩, [
        ⟨⟨false,6269274984879⟩,⟨false,6270852708285⟩⟩,
        ⟨⟨true,487025473317⟩,⟨true,486560668040⟩⟩,
        ⟨⟨false,47137633755⟩,⟨false,47204648978⟩⟩, ⟨⟨true,4556141179⟩,⟨true,4547240316⟩⟩,
        ⟨⟨false,471179612⟩,⟨false,472320699⟩⟩, ⟨⟨true,48518609⟩,⟨true,48374584⟩⟩,
        ⟨⟨false,5185969⟩,⟨false,5204474⟩⟩, ⟨⟨true,552176⟩,⟨true,549253⟩⟩,
        ⟨⟨false,59846⟩,⟨false,60860⟩⟩, ⟨⟨true,6907⟩,⟨true,6105⟩⟩,
        ⟨⟨false,436⟩,⟨false,1213⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6292927531973⟩,⟨false,6294489450620⟩⟩,
        ⟨⟨true,489307319023⟩,⟨true,488842645967⟩⟩,
        ⟨⟨false,47374099610⟩,⟨false,47441234311⟩⟩, ⟨⟨true,4580446339⟩,⟨true,4571519667⟩⟩,
        ⟨⟨false,473782702⟩,⟨false,474927908⟩⟩, ⟨⟨true,48795091⟩,⟨true,48650473⟩⟩,
        ⟨⟨false,5216167⟩,⟨false,5234757⟩⟩, ⟨⟨true,555444⟩,⟨true,552525⟩⟩,
        ⟨⟨false,60208⟩,⟨false,61226⟩⟩, ⟨⟨true,6947⟩,⟨true,6149⟩⟩,
        ⟨⟨false,442⟩,⟨false,1216⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5497919456279⟩,⟨false,5504550245229⟩⟩, [
        ⟨⟨false,5463693038001⟩,⟨false,5470329368759⟩⟩,
        ⟨⟨true,610954735471⟩,⟨true,609743788406⟩⟩,
        ⟨⟨false,68138557302⟩,⟨false,68327161102⟩⟩, ⟨⟨true,7651748602⟩,⟨true,7624600376⟩⟩,
        ⟨⟨false,854305378⟩,⟨false,858033670⟩⟩, ⟨⟨true,96342274⟩,⟨true,95845901⟩⟩,
        ⟨⟨false,10766870⟩,⟨false,10831551⟩⟩, ⟨⟨true,1219328⟩,⟨true,1211010⟩⟩,
        ⟨⟨false,136360⟩,⟨false,137448⟩⟩, ⟨⟨true,15530⟩,⟨true,15356⟩⟩,
        ⟨⟨false,1709⟩,⟨false,1780⟩⟩, ⟨⟨true,225⟩,⟨true,170⟩⟩], [
        ⟨⟨false,5497919456279⟩,⟨false,5504550245229⟩⟩,
        ⟨⟨true,614787059189⟩,⟨true,613573702889⟩⟩,
        ⟨⟨false,68567687056⟩,⟨false,68756904753⟩⟩, ⟨⟨true,7700001732⟩,⟨true,7672745536⟩⟩,
        ⟨⟨false,859713829⟩,⟨false,863458696⟩⟩, ⟨⟨true,96952981⟩,⟨true,96454229⟩⟩,
        ⟨⟨false,10835379⟩,⟨false,10900388⟩⟩, ⟨⟨true,1227097⟩,⟨true,1218735⟩⟩,
        ⟨⟨false,137233⟩,⟨false,138330⟩⟩, ⟨⟨true,15628⟩,⟨true,15455⟩⟩,
        ⟨⟨false,1719⟩,⟨false,1787⟩⟩, ⟨⟨true,227⟩,⟨true,172⟩⟩, ⟨⟨true,5⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8962814844454⟩,⟨false,8973110121220⟩⟩, [
        ⟨⟨false,8912187373085⟩,⟨false,8922495066257⟩⟩,
        ⟨⟨true,946955185905⟩,⟨true,945105046927⟩⟩,
        ⟨⟨false,100810473729⟩,⟨false,101089287124⟩⟩,
        ⟨⟨true,10851960230⟩,⟨true,10813236986⟩⟩, ⟨⟨false,1166045728⟩,⟨false,1171180982⟩⟩,
        ⟨⟨true,127037429⟩,⟨true,126375840⟩⟩, ⟨⟨false,13761810⟩,⟨false,13845462⟩⟩,
        ⟨⟨true,1515766⟩,⟨true,1505281⟩⟩, ⟨⟨false,165305⟩,⟨false,166666⟩⟩,
        ⟨⟨true,18435⟩,⟨true,18189⟩⟩, ⟨⟨false,1967⟩,⟨false,2088⟩⟩, ⟨⟨true,280⟩,⟨true,171⟩⟩], [
        ⟨⟨false,8962814844454⟩,⟨false,8973110121220⟩⟩,
        ⟨⟨true,952388910973⟩,⟨true,950535645094⟩⟩,
        ⟨⟨false,101396097209⟩,⟨false,101675732557⟩⟩,
        ⟨⟨true,10915573620⟩,⟨true,10876708306⟩⟩, ⟨⟨false,1172957675⟩,⟨false,1178114208⟩⟩,
        ⟨⟨true,127796470⟩,⟨true,127131903⟩⟩, ⟨⟨false,13844858⟩,⟨false,13928910⟩⟩,
        ⟨⟨true,1524978⟩,⟨true,1514438⟩⟩, ⟨⟨false,166320⟩,⟨false,167690⟩⟩,
        ⟨⟨true,18550⟩,⟨true,18298⟩⟩, ⟨⟨false,1977⟩,⟨false,2097⟩⟩, ⟨⟨true,282⟩,⟨true,173⟩⟩,
        ⟨⟨true,21⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11127252846497⟩,⟨false,11139516089777⟩⟩, [
        ⟨⟨false,11069184521631⟩,⟨false,11081465517414⟩⟩,
        ⟨⟨true,1125913789460⟩,⟨true,1123732673891⟩⟩,
        ⟨⟨false,115640191808⟩,⟨false,115960667611⟩⟩,
        ⟨⟨true,12090829919⟩,⟨true,12047435745⟩⟩, ⟨⟨false,1269009680⟩,⟨false,1274636991⟩⟩,
        ⟨⟨true,135697467⟩,⟨true,134985976⟩⟩, ⟨⟨false,14483460⟩,⟨false,14572070⟩⟩,
        ⟨⟨true,1576883⟩,⟨true,1565886⟩⟩, ⟨⟨false,170387⟩,⟨false,171839⟩⟩,
        ⟨⟨true,18893⟩,⟨true,18593⟩⟩, ⟨⟨false,1978⟩,⟨false,2150⟩⟩, ⟨⟨true,312⟩,⟨true,155⟩⟩], [
        ⟨⟨false,11127252846497⟩,⟨false,11139516089777⟩⟩,
        ⟨⟨true,1131966941045⟩,⟨true,1129782539200⟩⟩,
        ⟨⟨false,116277478489⟩,⟨false,116598840832⟩⟩,
        ⟨⟨true,12158773343⟩,⟨true,12115227326⟩⟩, ⟨⟨false,1276283731⟩,⟨false,1281933521⟩⟩,
        ⟨⟨true,136487063⟩,⟨true,135772454⟩⟩, ⟨⟨false,14569069⟩,⟨false,14658096⟩⟩,
        ⟨⟨true,1586311⟩,⟨true,1575260⟩⟩, ⟨⟨false,171418⟩,⟨false,172881⟩⟩,
        ⟨⟨true,19010⟩,⟨true,18704⟩⟩, ⟨⟨false,1988⟩,⟨false,2159⟩⟩, ⟨⟨true,314⟩,⟨true,157⟩⟩,
        ⟨⟨true,37⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12467433803218⟩,⟨false,12480716822365⟩⟩, [
        ⟨⟨false,12406225904681⟩,⟨false,12419530089024⟩⟩,
        ⟨⟨true,1217392712416⟩,⟨true,1215042970738⟩⟩,
        ⟨⟨false,121899227389⟩,⟨false,122238194736⟩⟩,
        ⟨⟨true,12523189561⟩,⟨true,12478034857⟩⟩, ⟨⟨false,1298738399⟩,⟨false,1304521803⟩⟩,
        ⟨⟨true,137770292⟩,⟨true,137045506⟩⟩, ⟨⟨false,14626601⟩,⟨false,14716338⟩⟩,
        ⟨⟨true,1586973⟩,⟨true,1575848⟩⟩, ⟨⟨false,171061⟩,⟨false,172568⟩⟩,
        ⟨⟨true,18967⟩,⟨true,18618⟩⟩, ⟨⟨false,1962⟩,⟨false,2182⟩⟩, ⟨⟨true,344⟩,⟨true,139⟩⟩], [
        ⟨⟨false,12467433803218⟩,⟨false,12480716822365⟩⟩,
        ⟨⟨true,1223661867026⟩,⟨true,1221308828621⟩⟩,
        ⟨⟨false,122551426375⟩,⟨false,122891298291⟩⟩,
        ⟨⟨true,12592168560⟩,⟨true,12546859537⟩⟩, ⟨⟨false,1306084260⟩,⟨false,1311890402⟩⟩,
        ⟨⟨true,138564919⟩,⟨true,137836992⟩⟩, ⟨⟨false,14712560⟩,⟨false,14802717⟩⟩,
        ⟨⟨true,1596427⟩,⟨true,1585250⟩⟩, ⟨⟨false,172095⟩,⟨false,173612⟩⟩,
        ⟨⟨true,19084⟩,⟨true,18729⟩⟩, ⟨⟨false,1972⟩,⟨false,2191⟩⟩, ⟨⟨true,346⟩,⟨true,141⟩⟩,
        ⟨⟨true,53⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13289951029101⟩,⟨false,13303737999365⟩⟩, [
        ⟨⟨false,13227548460817⟩,⟨false,13241358476150⟩⟩,
        ⟨⟨true,1261572622128⟩,⟨true,1259138211817⟩⟩,
        ⟨⟨false,124281027123⟩,⟨false,124627769226⟩⟩,
        ⟨⟨true,12653202153⟩,⟨true,12607445834⟩⟩, ⟨⟨false,1305809571⟩,⟨false,1311635958⟩⟩,
        ⟨⟨true,138161710⟩,⟨true,137433961⟩⟩, ⟨⟨false,14648038⟩,⟨false,14737999⟩⟩,
        ⟨⟨true,1588199⟩,⟨true,1577017⟩⟩, ⟨⟨false,171102⟩,⟨false,172659⟩⟩,
        ⟨⟨true,18999⟩,⟨true,18602⟩⟩, ⟨⟨false,1946⟩,⟨false,2214⟩⟩, ⟨⟨true,376⟩,⟨true,123⟩⟩], [
        ⟨⟨false,13289951029101⟩,⟨false,13303737999365⟩⟩,
        ⟨⟨true,1267906675348⟩,⟨true,1265468980138⟩⟩,
        ⟨⟨false,124936772918⟩,⟨false,125284424002⟩⟩,
        ⟨⟨true,12722376531⟩,⟨true,12676465367⟩⟩, ⟨⟨false,1313166194⟩,⟨false,1319015365⟩⟩,
        ⟨⟨true,138956939⟩,⟨true,138226044⟩⟩, ⟨⟨false,14734029⟩,⟨false,14824412⟩⟩,
        ⟨⟨true,1597654⟩,⟨true,1586420⟩⟩, ⟨⟨false,172136⟩,⟨false,173703⟩⟩,
        ⟨⟨true,19116⟩,⟨true,18713⟩⟩, ⟨⟨false,1956⟩,⟨false,2223⟩⟩, ⟨⟨true,378⟩,⟨true,125⟩⟩,
        ⟨⟨true,69⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13790319375144⟩,⟨false,13804338784823⟩⟩, [
        ⟨⟨false,13727530795670⟩,⟨false,13741574137719⟩⟩,
        ⟨⟨true,1281113757643⟩,⟨true,1278637172891⟩⟩,
        ⟨⟨false,125050342141⟩,⟨false,125400104371⟩⟩,
        ⟨⟨true,12684066642⟩,⟨true,12638133662⟩⟩, ⟨⟨false,1307046334⟩,⟨false,1312882219⟩⟩,
        ⟨⟨true,138212533⟩,⟨true,137484266⟩⟩, ⟨⟨false,14650081⟩,⟨false,14740111⟩⟩,
        ⟨⟨true,1588309⟩,⟨true,1577078⟩⟩, ⟨⟨false,171086⟩,⟨false,172691⟩⟩,
        ⟨⟨true,19031⟩,⟨true,18586⟩⟩, ⟨⟨false,1930⟩,⟨false,2246⟩⟩, ⟨⟨true,408⟩,⟨true,107⟩⟩], [
        ⟨⟨false,13790319375144⟩,⟨false,13804338784823⟩⟩,
        ⟨⟨true,1287463201827⟩,⟨true,1284983338959⟩⟩,
        ⟨⟨false,125706708487⟩,⟨false,126057380625⟩⟩,
        ⟨⟨true,12753266353⟩,⟨true,12707178444⟩⟩, ⟨⟨false,1314403996⟩,⟨false,1320262664⟩⟩,
        ⟨⟨true,139007808⟩,⟨true,138276392⟩⟩, ⟨⟨false,14736075⟩,⟨false,14826526⟩⟩,
        ⟨⟨true,1597765⟩,⟨true,1586481⟩⟩, ⟨⟨false,172120⟩,⟨false,173735⟩⟩,
        ⟨⟨true,19148⟩,⟨true,18697⟩⟩, ⟨⟨false,1940⟩,⟨false,2255⟩⟩, ⟨⟨true,410⟩,⟨true,109⟩⟩,
        ⟨⟨true,85⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14092035081466⟩,⟨false,14106149969863⟩⟩, [
        ⟨⟨false,14029154844055⟩,⟨false,14043293998264⟩⟩,
        ⟨⟨true,1288442231543⟩,⟨true,1285944551193⟩⟩,
        ⟨⟨false,125232785247⟩,⟨false,125583564592⟩⟩,
        ⟨⟨true,12688783794⟩,⟨true,12642811563⟩⟩, ⟨⟨false,1307169046⟩,⟨false,1313006355⟩⟩,
        ⟨⟨true,138215884⟩,⟨true,137487529⟩⟩, ⟨⟨false,14650146⟩,⟨false,14740225⟩⟩,
        ⟨⟨true,1588341⟩,⟨true,1577062⟩⟩, ⟨⟨false,171070⟩,⟨false,172723⟩⟩,
        ⟨⟨true,19063⟩,⟨true,18570⟩⟩, ⟨⟨false,1914⟩,⟨false,2278⟩⟩, ⟨⟨true,440⟩,⟨true,91⟩⟩], [
        ⟨⟨false,14092035081466⟩,⟨false,14106149969863⟩⟩,
        ⟨⟨true,1294794024079⟩,⟨true,1292293067237⟩⟩,
        ⟨⟨false,125889213244⟩,⟨false,126240902638⟩⟩,
        ⟨⟨true,12757985163⟩,⟨true,12711857995⟩⟩, ⟨⟨false,1314526753⟩,⟨false,1320386843⟩⟩,
        ⟨⟨true,139011159⟩,⟨true,138279657⟩⟩, ⟨⟨false,14736140⟩,⟨false,14826640⟩⟩,
        ⟨⟨true,1597797⟩,⟨true,1586465⟩⟩, ⟨⟨false,172104⟩,⟨false,173767⟩⟩,
        ⟨⟨true,19180⟩,⟨true,18681⟩⟩, ⟨⟨false,1924⟩,⟨false,2287⟩⟩, ⟨⟨true,442⟩,⟨true,93⟩⟩,
        ⟨⟨true,101⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14272365617353⟩,⟨false,14286510880936⟩⟩, [
        ⟨⟨false,14209475736267⟩,⟨false,14223645333980⟩⟩,
        ⟨⟨true,1290142804177⟩,⟨true,1287634325909⟩⟩,
        ⟨⟨false,125251888475⟩,⟨false,125602897911⟩⟩,
        ⟨⟨true,12689025767⟩,⟨true,12643049243⟩⟩, ⟨⟨false,1307172154⟩,⟨false,1313009574⟩⟩,
        ⟨⟨true,138215954⟩,⟨true,137487551⟩⟩, ⟨⟨false,14650130⟩,⟨false,14740257⟩⟩,
        ⟨⟨true,1588373⟩,⟨true,1577046⟩⟩, ⟨⟨false,171054⟩,⟨false,172755⟩⟩,
        ⟨⟨true,19095⟩,⟨true,18554⟩⟩, ⟨⟨false,1898⟩,⟨false,2310⟩⟩, ⟨⟨true,472⟩,⟨true,75⟩⟩], [
        ⟨⟨false,14272365617353⟩,⟨false,14286510880936⟩⟩,
        ⟨⟨true,1296494716631⟩,⟨true,1293982961868⟩⟩,
        ⟨⟨false,125908318047⟩,⟨false,126260237542⟩⟩,
        ⟨⟨true,12758227159⟩,⟨true,12712095695⟩⟩, ⟨⟨false,1314529861⟩,⟨false,1320390062⟩⟩,
        ⟨⟨true,139011229⟩,⟨true,138279679⟩⟩, ⟨⟨false,14736124⟩,⟨false,14826672⟩⟩,
        ⟨⟨true,1597829⟩,⟨true,1586449⟩⟩, ⟨⟨false,172088⟩,⟨false,173799⟩⟩,
        ⟨⟨true,19212⟩,⟨true,18665⟩⟩, ⟨⟨false,1908⟩,⟨false,2319⟩⟩, ⟨⟨true,474⟩,⟨true,77⟩⟩,
        ⟨⟨true,117⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14379190838145⟩,⟨false,14393353096089⟩⟩, [
        ⟨⟨false,14316298320460⟩,⟨false,14330484940219⟩⟩,
        ⟨⟨true,1289553991333⟩,⟨true,1287039320083⟩⟩,
        ⟨⟨false,125257095666⟩,⟨false,125608181502⟩⟩,
        ⟨⟨true,12688973912⟩,⟨true,12642996269⟩⟩, ⟨⟨false,1307172690⟩,⟨false,1313010169⟩⟩,
        ⟨⟨true,138215967⟩,⟨true,137487516⟩⟩, ⟨⟨false,14650114⟩,⟨false,14740289⟩⟩,
        ⟨⟨true,1588390⟩,⟨true,1577015⟩⟩, ⟨⟨false,171038⟩,⟨false,172787⟩⟩,
        ⟨⟨true,19112⟩,⟨true,18523⟩⟩, ⟨⟨false,1882⟩,⟨false,2342⟩⟩, ⟨⟨true,489⟩,⟨true,44⟩⟩], [
        ⟨⟨false,14379190838145⟩,⟨false,14393353096089⟩⟩,
        ⟨⟨true,1295905877457⟩,⟨true,1293387929955⟩⟩,
        ⟨⟨false,125913525520⟩,⟨false,126265521415⟩⟩,
        ⟨⟨true,12758175301⟩,⟨true,12712042718⟩⟩, ⟨⟨false,1314530397⟩,⟨false,1320390657⟩⟩,
        ⟨⟨true,139011242⟩,⟨true,138279644⟩⟩, ⟨⟨false,14736108⟩,⟨false,14826704⟩⟩,
        ⟨⟨true,1597846⟩,⟨true,1586418⟩⟩, ⟨⟨false,172072⟩,⟨false,173831⟩⟩,
        ⟨⟨true,19229⟩,⟨true,18634⟩⟩, ⟨⟨false,1892⟩,⟨false,2351⟩⟩, ⟨⟨true,491⟩,⟨true,46⟩⟩,
        ⟨⟨true,133⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14441910710160⟩,⟨false,14456092884437⟩⟩, [
        ⟨⟨false,14379004311762⟩,⟨false,14393210919218⟩⟩,
        ⟨⟨true,1288266361951⟩,⟨true,1285747610518⟩⟩,
        ⟨⟨false,125284703893⟩,⟨false,125635946282⟩⟩,
        ⟨⟨true,12688358257⟩,⟨true,12642375429⟩⟩, ⟨⟨false,1307186884⟩,⟨false,1313024558⟩⟩,
        ⟨⟨true,138215652⟩,⟨true,137487150⟩⟩, ⟨⟨false,14650101⟩,⟨false,14740324⟩⟩,
        ⟨⟨true,1588406⟩,⟨true,1576983⟩⟩, ⟨⟨false,171022⟩,⟨false,172819⟩⟩,
        ⟨⟨true,19128⟩,⟨true,18491⟩⟩, ⟨⟨false,1866⟩,⟨false,2374⟩⟩, ⟨⟨true,505⟩,⟨true,12⟩⟩], [
        ⟨⟨false,14441910710160⟩,⟨false,14456092884437⟩⟩,
        ⟨⟨true,1294617938496⟩,⟨true,1292095911644⟩⟩,
        ⟨⟨false,125941140896⟩,⟨false,126293293341⟩⟩,
        ⟨⟨true,12757559475⟩,⟨true,12711421708⟩⟩, ⟨⟨false,1314544597⟩,⟨false,1320405050⟩⟩,
        ⟨⟨true,139010927⟩,⟨true,138279277⟩⟩, ⟨⟨false,14736095⟩,⟨false,14826739⟩⟩,
        ⟨⟨true,1597862⟩,⟨true,1586386⟩⟩, ⟨⟨false,172056⟩,⟨false,173863⟩⟩,
        ⟨⟨true,19245⟩,⟨true,18602⟩⟩, ⟨⟨false,1876⟩,⟨false,2383⟩⟩, ⟨⟨true,507⟩,⟨true,14⟩⟩,
        ⟨⟨true,149⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14478411210081⟩,⟨false,14492610925397⟩⟩, [
        ⟨⟨false,14415481215534⟩,⟨false,14429705436233⟩⟩,
        ⟨⟨true,1286966375572⟩,⟨true,1284444818543⟩⟩,
        ⟨⟨false,125331716953⟩,⟨false,125683141270⟩⟩,
        ⟨⟨true,12686633391⟩,⟨true,12640641102⟩⟩, ⟨⟨false,1307251031⟩,⟨false,1313089200⟩⟩,
        ⟨⟨true,138213258⟩,⟨true,137484687⟩⟩, ⟨⟨false,14650168⟩,⟨false,14740440⟩⟩,
        ⟨⟨true,1588422⟩,⟨true,1576951⟩⟩, ⟨⟨false,171006⟩,⟨false,172851⟩⟩,
        ⟨⟨true,19144⟩,⟨true,18459⟩⟩, ⟨⟨false,1850⟩,⟨false,2406⟩⟩, ⟨⟨true,521⟩,⟨false,20⟩⟩], [
        ⟨⟨false,14478411210081⟩,⟨false,14492610925397⟩⟩,
        ⟨⟨true,1293317086467⟩,⟨true,1290792255122⟩⟩,
        ⟨⟨false,125988186159⟩,⟨false,126340520539⟩⟩,
        ⟨⟨true,12755833392⟩,⟨true,12709686165⟩⟩, ⟨⟨false,1314608788⟩,⟨false,1320469738⟩⟩,
        ⟨⟨true,139008533⟩,⟨true,138276814⟩⟩, ⟨⟨false,14736162⟩,⟨false,14826855⟩⟩,
        ⟨⟨true,1597878⟩,⟨true,1586354⟩⟩, ⟨⟨false,172040⟩,⟨false,173895⟩⟩,
        ⟨⟨true,19261⟩,⟨true,18570⟩⟩, ⟨⟨false,1860⟩,⟨false,2415⟩⟩, ⟨⟨true,523⟩,⟨false,18⟩⟩,
        ⟨⟨true,165⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14499466185821⟩,⟨false,14513679548243⟩⟩, [
        ⟨⟨false,14436508746131⟩,⟨false,14450746669764⟩⟩,
        ⟨⟨true,1285897670611⟩,⟨true,1283374141017⟩⟩,
        ⟨⟨false,125386428137⟩,⟨false,125738025564⟩⟩,
        ⟨⟨true,12683811988⟩,⟨true,12637807205⟩⟩, ⟨⟨false,1307397560⟩,⟨false,1313236594⟩⟩,
        ⟨⟨true,138205618⟩,⟨true,137476943⟩⟩, ⟨⟨false,14650548⟩,⟨false,14740871⟩⟩,
        ⟨⟨true,1588425⟩,⟨true,1576906⟩⟩, ⟨⟨false,170990⟩,⟨false,172883⟩⟩,
        ⟨⟨true,19160⟩,⟨true,18427⟩⟩, ⟨⟨false,1834⟩,⟨false,2438⟩⟩, ⟨⟨true,537⟩,⟨false,52⟩⟩], [
        ⟨⟨false,14499466185821⟩,⟨false,14513679548243⟩⟩,
        ⟨⟨true,1292246966240⟩,⟨true,1289720163291⟩⟩,
        ⟨⟨false,126042970854⟩,⟨false,126395478382⟩⟩,
        ⟨⟨true,12753008143⟩,⟨true,12706848416⟩⟩, ⟨⟨false,1314755518⟩,⟨false,1320617337⟩⟩,
        ⟨⟨true,139000880⟩,⟨true,138269063⟩⟩, ⟨⟨false,14736542⟩,⟨false,14827287⟩⟩,
        ⟨⟨true,1597881⟩,⟨true,1586309⟩⟩, ⟨⟨false,172024⟩,⟨false,173927⟩⟩,
        ⟨⟨true,19277⟩,⟨true,18538⟩⟩, ⟨⟨false,1844⟩,⟨false,2447⟩⟩, ⟨⟨true,539⟩,⟨false,50⟩⟩,
        ⟨⟨true,181⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14511504701984⟩,⟨false,14525727939995⟩⟩, [
        ⟨⟨false,14448520830371⟩,⟨false,14462768666056⟩⟩,
        ⟨⟨true,1285103802517⟩,⟨true,1282578855818⟩⟩,
        ⟨⟨false,125439121645⟩,⟨false,125790868914⟩⟩,
        ⟨⟨true,12680299092⟩,⟨true,12634280590⟩⟩, ⟨⟨false,1307632766⟩,⟨false,1313472987⟩⟩,
        ⟨⟨true,138189823⟩,⟨true,137461010⟩⟩, ⟨⟨false,14651592⟩,⟨false,14741971⟩⟩,
        ⟨⟨true,1588377⟩,⟨true,1576809⟩⟩, ⟨⟨false,170974⟩,⟨false,172915⟩⟩,
        ⟨⟨true,19176⟩,⟨true,18395⟩⟩, ⟨⟨false,1818⟩,⟨false,2470⟩⟩, ⟨⟨true,553⟩,⟨false,84⟩⟩], [
        ⟨⟨false,14511504701984⟩,⟨false,14525727939995⟩⟩,
        ⟨⟨true,1291451335972⟩,⟨true,1288923116547⟩⟩,
        ⟨⟨false,126095782353⟩,⟨false,126448439809⟩⟩,
        ⟨⟨true,12749487312⟩,⟨true,12703313853⟩⟩, ⟨⟨false,1314991257⟩,⟨false,1320854267⟩⟩,
        ⟨⟨true,138985049⟩,⟨true,138253091⟩⟩, ⟨⟨false,14737588⟩,⟨false,14828391⟩⟩,
        ⟨⟨true,1597833⟩,⟨true,1586212⟩⟩, ⟨⟨false,172008⟩,⟨false,173959⟩⟩,
        ⟨⟨true,19293⟩,⟨true,18506⟩⟩, ⟨⟨false,1828⟩,⟨false,2479⟩⟩, ⟨⟨true,555⟩,⟨false,82⟩⟩,
        ⟨⟨true,197⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14518327357682⟩,⟨false,14532557398398⟩⟩, [
        ⟨⟨false,14455320795385⟩,⟨false,14469575454055⟩⟩,
        ⟨⟨true,1284550058686⟩,⟨true,1282024098951⟩⟩,
        ⟨⟨false,125484345306⟩,⟨false,125836214842⟩⟩,
        ⟨⟨true,12676595025⟩,⟨true,12630563080⟩⟩, ⟨⟨false,1307937027⟩,⟨false,1313778650⟩⟩,
        ⟨⟨true,138164780⟩,⟨true,137435785⟩⟩, ⟨⟨false,14653640⟩,⟨false,14744080⟩⟩,
        ⟨⟨true,1588230⟩,⟨true,1576612⟩⟩, ⟨⟨false,170964⟩,⟨false,172953⟩⟩,
        ⟨⟨true,19192⟩,⟨true,18363⟩⟩, ⟨⟨false,1802⟩,⟨false,2502⟩⟩, ⟨⟨true,569⟩,⟨false,116⟩⟩], [
        ⟨⟨false,14518327357682⟩,⟨false,14532557398398⟩⟩,
        ⟨⟨true,1290895733582⟩,⟨true,1288366501164⟩⟩,
        ⟨⟨false,126141158683⟩,⟨false,126493938552⟩⟩,
        ⟨⟨true,12745770664⟩,⟨true,12699583740⟩⟩, ⟨⟨false,1315296558⟩,⟨false,1321160973⟩⟩,
        ⟨⟨true,138959917⟩,⟨true,138227779⟩⟩, ⟨⟨false,14739642⟩,⟨false,14830506⟩⟩,
        ⟨⟨true,1597686⟩,⟨true,1586015⟩⟩, ⟨⟨false,171998⟩,⟨false,173997⟩⟩,
        ⟨⟨true,19309⟩,⟨true,18474⟩⟩, ⟨⟨false,1812⟩,⟨false,2511⟩⟩, ⟨⟨true,571⟩,⟨false,114⟩⟩,
        ⟨⟨true,213⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14522159981814⟩,⟨false,14536394538881⟩⟩, [
        ⟨⟨false,14459135418469⟩,⟨false,14473394602561⟩⟩,
        ⟨⟨true,1284180588309⟩,⟨true,1281653917942⟩⟩,
        ⟨⟨false,125520205044⟩,⟨false,125872170622⟩⟩,
        ⟨⟨true,12673107432⟩,⟨true,12627063274⟩⟩, ⟨⟨false,1308276916⟩,⟨false,1314120032⟩⟩,
        ⟨⟨true,138131608⟩,⟨true,137402396⟩⟩, ⟨⟨false,14656865⟩,⟨false,14747371⟩⟩,
        ⟨⟨true,1587936⟩,⟨true,1576268⟩⟩, ⟨⟨false,170971⟩,⟨false,173008⟩⟩,
        ⟨⟨true,19208⟩,⟨true,18331⟩⟩, ⟨⟨false,1786⟩,⟨false,2534⟩⟩, ⟨⟨true,585⟩,⟨false,148⟩⟩], [
        ⟨⟨false,14522159981814⟩,⟨false,14536394538881⟩⟩,
        ⟨⟨true,1290524512423⟩,⟨true,1287994568909⟩⟩,
        ⟨⟨false,126177189059⟩,⟨false,126530065146⟩⟩,
        ⟨⟨true,12742266406⟩,⟨true,12696067239⟩⟩, ⟨⟨false,1315638080⟩,⟨false,1321503992⟩⟩,
        ⟨⟨true,138926582⟩,⟨true,138194229⟩⟩, ⟨⟨false,14742882⟩,⟨false,14833814⟩⟩,
        ⟨⟨true,1597390⟩,⟨true,1585668⟩⟩, ⟨⟨false,172005⟩,⟨false,174053⟩⟩,
        ⟨⟨true,19325⟩,⟨true,18442⟩⟩, ⟨⟨false,1796⟩,⟨false,2543⟩⟩, ⟨⟨true,587⟩,⟨false,146⟩⟩,
        ⟨⟨true,229⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14524294015550⟩,⟨false,14538531484082⟩⟩, [
        ⟨⟨false,14461255983944⟩,⟨false,14475518081744⟩⟩,
        ⟨⟨true,1283942327263⟩,⟨true,1281415169073⟩⟩,
        ⟨⟨false,125547017057⟩,⟨false,125899055946⟩⟩,
        ⟨⟨true,12670085556⟩,⟨true,12624030927⟩⟩, ⟨⟨false,1308618018⟩,⟨false,1314462599⟩⟩,
        ⟨⟨true,138093066⟩,⟨true,137363617⟩⟩, ⟨⟨false,14661209⟩,⟨false,14751788⟩⟩,
        ⟨⟨true,1587464⟩,⟨true,1575746⟩⟩, ⟨⟨false,171004⟩,⟨false,173089⟩⟩,
        ⟨⟨true,19224⟩,⟨true,18299⟩⟩, ⟨⟨false,1770⟩,⟨false,2566⟩⟩, ⟨⟨true,601⟩,⟨false,180⟩⟩], [
        ⟨⟨false,14524294015550⟩,⟨false,14538531484082⟩⟩,
        ⟨⟨true,1290284733382⟩,⟨true,1287754301243⟩⟩,
        ⟨⟨false,126204172435⟩,⟨false,126557122041⟩⟩,
        ⟨⟨true,12739225155⟩,⟨true,12693015481⟩⟩, ⟨⟨false,1315981378⟩,⟨false,1321848759⟩⟩,
        ⟨⟨true,138887789⟩,⟨true,138155198⟩⟩, ⟨⟨false,14747254⟩,⟨false,14838257⟩⟩,
        ⟨⟨true,1596916⟩,⟨true,1585143⟩⟩, ⟨⟨false,172038⟩,⟨false,174134⟩⟩,
        ⟨⟨true,19341⟩,⟨true,18410⟩⟩, ⟨⟨false,1780⟩,⟨false,2575⟩⟩, ⟨⟨true,603⟩,⟨false,178⟩⟩,
        ⟨⟨true,245⟩,⟨false,529⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,343597383680⟩,⟨true,333780315575⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,343597383680⟩,⟨true,333780315575⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z38B1
